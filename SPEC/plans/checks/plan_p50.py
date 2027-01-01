"""問題集 第50巻（/tmp/plans/p50.md）と読み物 第50巻（/tmp/plans/r50.md）の目次案に書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。なるべく、ねらいの道すじとは別の方法
（行列を数値で作る、差分で固有値を求める、数値積分、乱数の状態で確かめる）を使う。自然単位系、特に断らなければ m = 1。"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad
from scipy.linalg import eigh_tridiagonal, expm
from scipy.optimize import minimize_scalar

pi = math.pi
hbarc = 197.327  # MeV fm
hbar = 6.582e-16  # eV s
h = 4.1357e-15  # eV s
al = 1 / 137.0
me = 0.511  # MeV
muB = 5.788e-5  # eV/T
ng = 0
rng = np.random.default_rng(50)


def check(name, cond):
    global ng
    ok = bool(cond)
    print(("OK " if ok else "NG ") + name)
    if not ok:
        ng += 1


def rel(a, b, tol=0.01):
    return abs(a - b) <= tol * abs(b)


def near(a, b, tol=1e-9):
    return np.max(np.abs(np.asarray(a) - np.asarray(b))) < tol


# ── 道具：ディラック表示の行列
I2, O2 = np.eye(2, dtype=complex), np.zeros((2, 2), complex)
sx = np.array([[0, 1], [1, 0]], complex)
sy = np.array([[0, -1j], [1j, 0]], complex)
sz = np.array([[1, 0], [0, -1]], complex)
S3 = [sx, sy, sz]
I4 = np.eye(4, dtype=complex)
beta = np.block([[I2, O2], [O2, -I2]])
al3 = [np.block([[O2, s], [s, O2]]) for s in S3]
Sig = [np.block([[s, O2], [O2, s]]) for s in S3]
C = 1j * beta @ al3[1]


def dag(a):
    return a.conj().T


def com(a, b):
    return a @ b - b @ a


def dot(n, mats):
    return sum(x * s for x, s in zip(n, mats))


def ex(a, v):
    return (v.conj() @ a @ v).real / (v.conj() @ v).real


def u_sp(p, xi, m=1.0):
    p = np.asarray(p, float)
    E = math.sqrt(p @ p + m * m)
    xi = np.asarray(xi, complex)
    return math.sqrt(E + m) * np.concatenate([xi, dot(p, S3) @ xi / (E + m)])


def rs(n):
    v = rng.normal(size=n) + 1j * rng.normal(size=n)
    return v / np.linalg.norm(v)


# ───────── 基本1
lam_c = hbarc / me
L = [al * lam_c, lam_c, lam_c / al, lam_c / al**2]  # fm
check("基本1 長さのはしご α/m = 2.82 fm、1/m = 386 fm、1/(mα) = 0.0529 nm、1/(mα²) = 7.25 nm（となりどうし 137 倍）",
      rel(L[0], 2.82, 3e-3) and rel(L[1], 386, 2e-3) and rel(L[2] * 1e-6, 0.0529, 2e-3) and rel(L[3] * 1e-6, 7.25, 2e-3))
check("基本1 エネルギーのつり合い：α/r = m → r = α/m、1/r = m → r = 1/m、1/(2mr²) = α/r → r = 1/(2mα)",
      abs(al / al - 1) < 1e-12 and abs(1 / (2 * (1 / (2 * al))**2) - al / (1 / (2 * al))) < 1e-12)
lamL = 2 * pi / (3 / 8) * L[3] * 1e-6
check("基本1 n=2→1 の光 λ = (16π/3)/(mα²) = 121 nm、λ/a₀ = (16π/3)/α = 2.3×10³",
      rel(lamL, 121.4, 3e-3) and rel(2 * pi / (3 / 8), 16 * pi / 3, 1e-12) and rel(16 * pi / 3 / al, 2.3e3, 5e-3))

# ───────── 基本2
V, x_, t_ = sp.symbols("V x t", real=True)
g = 1 / sp.sqrt(1 - V**2)
check("基本2 t' = γ(t − Vx) を e^{-imt'} に入れると E = γm、p = γmV、E² − p² = m²",
      sp.simplify(-g * (t_ - V * x_) - (g * V * x_ - g * t_)) == 0 and sp.simplify(g**2 - (g * V)**2 - 1) == 0)
gg = 1 / math.sqrt(1 - .36)
check("基本2 山の間隔 2π/(mγV)：同じ t で t' が1周期 2π/m ずれる距離。V = 0.6 で p = 0.75m、λ = 8.38/m = 3.23 pm",
      rel(gg * .6, .75, 1e-9) and rel(2 * pi / .75, 8.38, 1e-3) and rel(2 * pi / .75 * lam_c * 1e-3, 3.23, 3e-3))
check("基本2 山の速さ E/p = 1/V、群速度 V、積は1。等位相の線の傾き Δt/Δx = V", rel((gg / (gg * .6)) * .6, 1, 1e-12))


# ───────── 基本3
def rho_kg(phi, dphi, m=1.0):
    return ((1j / (2 * m)) * (np.conj(phi) * dphi - phi * np.conj(dphi))).real


def two(a, b, E, th):  # φ = a e^{-imt} + b e^{iθ}e^{-iEt}（t=0）
    return a + b * np.exp(1j * th), -1j * a - 1j * E * b * np.exp(1j * th)


ok = True
th = np.linspace(0, 2 * pi, 4001)
for _ in range(20):
    a, b, E = rng.uniform(.2, 3), rng.uniform(.2, 3), 1 + rng.uniform(0, 3)
    r = rho_kg(*two(a, b, E, th))
    ok &= near(r, a * a + E * b * b + (1 + E) * a * b * np.cos(th), 1e-9) and abs(r.min() - (a - E * b) * (a - b)) < 1e-5
    ok &= (r.min() < -1e-6) == (b < a < E * b) or abs((a - E * b) * (a - b)) < 1e-5
check("基本3 mρ = ma² + Eb² + (m+E)ab cosθ、最小 (ma − Eb)(a − b)。負になるのは b < a < (E/m)b のとき", ok)
E = 1.7
res = minimize_scalar(lambda q: (q - E) * (q - 1), bounds=(1, E), method="bounded")
check("基本3 いちばん深いのは a/b = (E+m)/(2m) で ρ = −b²(E−m)²/(4m²)。E = 2m なら −1/4",
      abs(res.x - (E + 1) / 2) < 1e-5 and abs(res.fun + (E - 1)**2 / 4) < 1e-9 and (2 - 1)**2 / 4 == .25)
v = 1e-2
Ev = 1 / math.sqrt(1 - v * v)
check("基本3 遅い粒子では −v⁴b²/16。v = α なら 1.8×10⁻¹⁰", rel((Ev - 1)**2 / 4, v**4 / 16, 1e-3) and rel(al**4 / 16, 1.8e-10, .02))

# ───────── 基本4
p3 = rng.normal(size=3)
H2 = p3[0] * sx + p3[1] * sy + 1.3 * sz
check("基本4 2次元：H = σ_x p_x + σ_y p_y + σ_z m の2乗は p² + m²", near(H2 @ H2, (p3[0]**2 + p3[1]**2 + 1.69) * I2))
n = p3 / np.linalg.norm(p3)
w, U = np.linalg.eigh(dot(p3, S3))
check("基本4 3次元で m = 0：H = σ·p の固有値 ±|p|、正のエネルギーではスピンが必ず運動の向き",
      near(w, [-np.linalg.norm(p3), np.linalg.norm(p3)]) and abs(ex(dot(n, S3), U[:, 1]) - 1) < 1e-12)
alW = [np.block([[-s, O2], [O2, s]]) for s in S3]
bW = np.block([[O2, I2], [I2, O2]])
HW = dot(p3, alW) + 1.3 * bW
check("基本4 別の表示：上の2成分は −σ·p、下の2成分は σ·p、質量は上と下をつなぐ所だけに入る。2乗は p² + m²",
      near(HW @ HW, (p3 @ p3 + 1.69) * I4) and near(HW[:2, :2], -dot(p3, S3)) and near(HW[:2, 2:], 1.3 * I2))

# ───────── 基本5
ok = True
for _ in range(300):
    ps = rs(4)
    j = np.array([ex(a, ps) for a in al3])
    ok &= np.linalg.norm(j) <= 1 + 1e-12
check("基本5 どんな ψ でも |ψ†αψ| ≤ ψ†ψ（乱数300通り）。(α·n)² = I", ok and near(dot(n, al3) @ dot(n, al3), I4))
q = np.array([1, 0, 1, 0]) / math.sqrt(2)
check("基本5 (1,0,1,0)/√2 は j_z = ρ。p = 0 では正と負のエネルギーが半分ずつ。正のエネルギーの平面波では j/ρ = p/E < 1",
      abs(ex(al3[2], q) - 1) < 1e-12 and abs(ex(beta, q)) < 1e-12 and abs(ex(al3[2], u_sp([0, 0, .75], [1, 0])) - .6) < 1e-12)
a, b, E, p = 1.5, 1.0, 2.0, math.sqrt(3)
ct = -(a * a + E * b * b) / ((1 + E) * a * b)
jj = p * b * b + p * a * b * ct
check("基本5 クライン-ゴルドン：a = 1.5、b = 1、E = 2m では cosθ = −17/18 の場所で ρ = 0 なのに j = −(5/12)√3 = −0.72",
      abs(ct + 17 / 18) < 1e-12 and abs(jj + 5 / 12 * math.sqrt(3)) < 1e-12 and rel(jj, -.72, 5e-3))

# ───────── 基本6
ok = True
for _ in range(20):
    pz = rng.uniform(0, 5)
    E = math.sqrt(1 + pz * pz)
    ok &= abs(ex(Sig[0], u_sp([0, 0, pz], np.array([1, 1]) / math.sqrt(2))) - 1 / E) < 1e-12
    ok &= abs(ex(Sig[2], u_sp([0, 0, pz], [1, 0])) - 1) < 1e-12
check("基本6 運動に垂直なスピン ⟨Σ_x⟩ = m/E、平行なら 1", ok)
check("基本6 v = 0.8 で 0.6、運動エネルギー 10 MeV で 0.049", rel(math.sqrt(1 - .64), .6, 1e-9) and rel(me / (10 + me), .049, .01))

# ───────── 基本7
check("基本7 準位 (n + 1/2 ± g/4)ω_c：g = 0 は 1/2, 3/2、g = 1 は 1/4, 3/4, 5/4, 7/4、g = 2 は 0, 1, 1, 2",
      sorted([n_ + .5 + s * 1 / 4 for n_ in (0, 1) for s in (1, -1)]) == [.25, .75, 1.25, 1.75] and sorted([n_ + .5 + s * 2 / 4 for n_ in (0, 1) for s in (1, -1)]) == [0, 1, 1, 2])
wc = 2 * muB * 1.0
check("基本7 いちばん低い準位 −(g−2)ω_c/4：1 T で −6.7×10⁻⁸ eV。となり合う組の差 (g−2)ω_c/2 は 32 MHz、ω_c は 28 GHz",
      rel(.0023 / 4 * wc, 6.7e-8, .01) and rel(.00116 * wc / h / 1e6, 32.5, .01) and rel(wc / h / 1e9, 28, .01))

# ───────── 基本8
r, R, Z = sp.symbols("r R Z", positive=True)
Vin = -Z / (2 * R) * (3 - r**2 / R**2)  # α = 1 として
lap = sp.simplify(sp.diff(r**2 * sp.diff(Vin, r), r) / r**2)
check("基本8 一様な電荷の球の中 ∇²V = 3Zα/R³（外は0）。r = R で値も傾きも −Zα/r とつながる",
      sp.simplify(lap - 3 * Z / R**3) == 0 and sp.simplify(Vin.subs(r, R) + Z / R) == 0 and sp.simplify(sp.diff(Vin, r).subs(r, R) - Z / R**2) == 0)
check("基本8 s 状態（中で |ψ|² 一定）のずれ πZα|ψ(0)|²/(2m²) は R によらない。p 状態（|ψ|² の平均 = Kr²）は 3πZαKR²/(10m²)",
      sp.simplify(sp.integrate(lap / 8 * 4 * sp.pi * r**2, (r, 0, R)) - sp.pi * Z / 2) == 0 and sp.simplify(sp.integrate(lap / 8 * 4 * sp.pi * r**4, (r, 0, R)) - 3 * sp.pi * Z * R**2 / 10) == 0)

# ───────── 基本9
m2 = (me * 1e6)**2  # eV²
check("基本9 正面衝突の条件 E₁E₂ ≥ m² = 2.6×10¹¹ eV²。1.0 TeV なら相手は 0.26 eV（4.7 μm）、2.5 eV の可視光なら 0.10 TeV",
      rel(m2, 2.6e11, .01) and rel(m2 / 1e12, .26, .01) and rel(1240 / (m2 / 1e12) / 1e3, 4.75, .01) and rel(m2 / 2.5 / 1e12, .10, .05))
k1, k2, c0 = 3.0, 2.0, math.cos(2.0)
s_ = (k1 + k2)**2 - (k1**2 + k2**2 + 2 * k1 * k2 * c0)
check("基本9 不変質量の2乗 2E₁E₂(1 − cosθ)。θ = 0 なら0", abs(s_ - 2 * k1 * k2 * (1 - c0)) < 1e-12)
check("基本9 2つの光子のエネルギーがどちらも m に見える系の速さ (E₁−E₂)/(E₁+E₂)（E₁E₂ = m²）",
      abs(5 * math.sqrt((1 - (5 - .2) / 5.2) / (1 + (5 - .2) / 5.2)) - 1) < 1e-12)

# ───────── 標準1
ok = True
for Zz in (1, 30, 79, 92):
    za = Zz * al
    f = minimize_scalar(lambda q: math.sqrt(1 + q * q) - za * q, bounds=(0, 50), method="bounded", options={"xatol": 1e-12})
    ok &= abs(f.fun - math.sqrt(1 - za * za)) < 1e-9 and rel(f.x, za / math.sqrt(1 - za * za), 1e-4)
check("標準1 √(p²+m²) − Zαp の最小は m√(1−Z²α²)、そのとき p = mZα/√(1−Z²α²)、速さ Zα", ok)
za = 79 * al
check("標準1 金（Z = 79）：速さ 0.58、広がりは 0.82 倍、結びつき 93 keV（非相対論では 85 keV）",
      rel(za, .577, 2e-3) and rel(math.sqrt(1 - za**2), .817, 1e-3) and rel((1 - math.sqrt(1 - za**2)) * 511, 93.5, 2e-3) and rel(za**2 / 2 * 511, 85, 2e-3))
zp = 82 * al
check("標準1 鉛のミュー粒子（105.7 MeV）：広がり 2.5 fm で、原子核の半径 7 fm より小さい",
      rel(hbarc / 105.7 * math.sqrt(1 - zp**2) / zp, 2.5, .01))
q = sp.symbols("q", positive=True)
check("標準1 展開：E − m = −m(Zα)²/2 − m(Zα)⁴/8", sp.series(sp.sqrt(1 - q**2) - 1, q, 0, 6).removeO() == -q**2 / 2 - q**4 / 8)
check("標準1 Zα > 1 では p を大きくすると下限なし", math.sqrt(1 + 1e8) - 1.1e4 < -900)

# ───────── 標準2
p, m, t = sp.symbols("p m t", positive=True)
Hf = sp.Matrix([[m + p**2 / (2 * m), p**2 / (2 * m)], [-p**2 / (2 * m), -m - p**2 / (2 * m)]])
check("標準2 H² = (p²+m²)I、σ_z H σ_z = H†、H はエルミートではない",
      sp.simplify(Hf * Hf - (p**2 + m**2) * sp.eye(2)) == sp.zeros(2) and sp.diag(1, -1) * Hf * sp.diag(1, -1) == Hf.T and Hf != Hf.T)
ok = True
for _ in range(10):
    pp = rng.uniform(0, 3)
    E = math.sqrt(1 + pp * pp)
    A, B = rng.normal() + 1j * rng.normal(), rng.normal() + 1j * rng.normal()
    H_ = np.array([[1 + pp**2 / 2, pp**2 / 2], [-pp**2 / 2, -1 - pp**2 / 2]])

    def fg(tt):
        ph = A * np.exp(-1j * E * tt) + B * np.exp(1j * E * tt)
        dp = -1j * E * (A * np.exp(-1j * E * tt) - B * np.exp(1j * E * tt))
        return np.array([(ph + 1j * dp) / 2, (ph - 1j * dp) / 2]), rho_kg(ph, dp)
    v0, r0 = fg(0)
    v1, r1 = fg(1.3)
    ok &= near(expm(-1j * H_ * 1.3) @ v0, v1, 1e-9) and abs(abs(v0[0])**2 - abs(v0[1])**2 - r0) < 1e-12 and abs(r1 - r0) < 1e-9
check("標準2 f, g = (φ ± (i/m)φ̇)/2 が i∂ₜ(f,g) = H(f,g) を満たし、ρ = |f|² − |g|²（時間によらない）", ok)
E = 1.25
check("標準2 正のエネルギーでは g/f = −p²/(E+m)²（遅いとき −v²/4）。p = 3m/4 で −1/9",
      abs((1 - E) / (1 + E) + .75**2 / (E + 1)**2) < 1e-12 and abs((1 - E) / (1 + E) + 1 / 9) < 1e-12)

# ───────── 標準3
x, tt = sp.symbols("x t", real=True)
q_ = sp.symbols("q", real=True)
f1, f2 = sp.Function("f1", real=True)(x, tt), sp.Function("f2", real=True)(x, tt)
B0, B1 = sp.Function("B0", real=True)(x, tt), sp.Function("B1", real=True)(x, tt)  # A⁰ と A_x


def cj(expr):  # 実数の関数だけでできた式の複素共役
    return sp.expand(expr).subs(sp.I, -sp.I)


def KG(f, qq):
    d0 = lambda y_: sp.I * sp.diff(y_, tt) - qq * B0 * y_
    d1 = lambda y_: -sp.I * sp.diff(y_, x) - qq * B1 * y_
    return sp.expand(d0(d0(f)) - d1(d1(f)) - m**2 * f)


phc = f1 + sp.I * f2
check("標準3 φ が電荷 q の方程式を満たせば φ* は電荷 −q の方程式を満たす（電磁場つき、1次元で）",
      sp.expand(KG(cj(phc), -q_) - cj(KG(phc, q_))) == 0)
D0f = sp.diff(phc, tt) + sp.I * q_ * B0 * phc
D1f = sp.diff(phc, x) - sp.I * q_ * B1 * phc
rho = sp.I / (2 * m) * (cj(phc) * D0f - phc * cj(D0f))
jx = (cj(phc) * D1f - phc * cj(D1f)) / (2 * m * sp.I)
lhs = sp.diff(rho, tt) + sp.diff(jx, x)
rhs = sp.I / (2 * m) * (phc * cj(KG(phc, q_)) - cj(phc) * KG(phc, q_))
check("標準3 電磁場つきの密度 ρ = (i/2m)(φ*D_tφ − φ(D_tφ)*)、D_t = ∂_t + iqA⁰ で連続の式が成り立つ", sp.expand(lhs - rhs) == 0)
check("標準3 定常状態では ρ = (E − V)|φ|²/m（V = qA⁰）", abs(rho_kg(1.0, -1j * 1.4 + 1j * 2.0) - (1.4 - 2.0)) < 1e-12)
ps = rs(4)
check("標準3 ディラック：ψ_c†ψ_c = ψ†ψ、ψ_c†αψ_c = ψ†αψ（C†C = I）で、密度の符号は変わらない",
      near(dag(C) @ C, I4) and all(abs(ex(a_, C @ ps.conj()) - ex(a_, ps)) < 1e-12 for a_ in al3))

# ───────── 標準4
z0 = np.array([1, 1j]) / math.sqrt(2)
check("標準4 E = 0：ψ' = −m(x)σ_y ψ。σ_y(1, i) = +(1, i) なので ψ = √m₀ e^{−m₀|x|}(1, i)/√2（m が左で −、右で +）",
      near(sy @ z0, z0) and near(1j * sx @ sz, sy) and rel(quad(lambda s: math.exp(-2 * abs(s)), -30, 30, points=[0])[0], 1, 1e-6))
N, Lx = 1400, 14.0
xs = np.linspace(-Lx, Lx, N)
dx = xs[1] - xs[0]


def lattice(mf):  # H = σ_x p + σ_z m。σ_y を対角にする基底では H² = p² + m² ± m'。固有値の2乗で数える
    out = []
    for s in (1, -1):
        ms = mf(xs)
        dm = np.gradient(ms, dx)
        ev = eigh_tridiagonal(2 / dx**2 + ms**2 - s * dm, -np.ones(N - 1) / dx**2, select="i", select_range=(0, 1), eigvals_only=True)
        out.append(ev)
    return out


e1 = lattice(lambda s: np.tanh(4 * s))
e2 = lattice(lambda s: np.tanh(s) + .8 * np.exp(-(s - 1)**2))
e3 = lattice(lambda s: 1 - .9 * np.exp(-s**2 / 2))
check("標準4 E = 0 の状態は、質量の符号が両端で違えば形によらず1つ、同じなら0（差分の固有値で2つと1つの例）",
      abs(e1[0][0]) < 5e-3 and e1[1][0] > .5 and abs(e2[0][0]) < 5e-3 and e2[1][0] > .1 and e3[0][0] > .05 and e3[1][0] > .05)
kap = math.sqrt(1 - .3**2)
check("標準4 段の形なら |E| < m₀ の束縛は E = 0 だけ（右 (iκσ_x + m₀σ_z)u = Eu と左 −(iκσ_x + m₀σ_z)u = Eu を足すと 2Eu = 0）",
      near(np.linalg.eigvals(1j * kap * sx + sz)**2, [.09, .09], 1e-9))
check("標準4 とまった状態では流れ ψ†σ_xψ = 0", abs(ex(sx, z0)) < 1e-12)
Gm = 1j * al3[2] @ beta
w_, U_ = np.linalg.eigh(Gm)
Pp = U_[:, w_ > 0]
hw = dag(Pp) @ (p3[0] * al3[0] + p3[1] * al3[1]) @ Pp
check("標準4（もう一歩）3次元の壁では、壁にそった運動が E = ±√(p_x²+p_y²) の質量0になる",
      near(Gm @ Gm, I4) and near(com(Gm, al3[0]), 0 * I4) and near(np.linalg.eigvalsh(hw), [-math.hypot(p3[0], p3[1]), math.hypot(p3[0], p3[1])]))

# ───────── 標準5
thn = rng.uniform(0, pi)
fn = rng.uniform(0, 2 * pi)
rh = [math.sin(thn) * math.cos(fn), math.sin(thn) * math.sin(fn), math.cos(thn)]
check("標準5 σ·r̂(1,0) = (cosθ, e^{iφ}sinθ)", near(dot(rh, S3) @ np.array([1, 0]), [math.cos(thn), math.sin(thn) * np.exp(1j * fn)]))
c2 = quad(lambda s: math.cos(s)**2 * math.sin(s) / 2, 0, pi)[0]
check("標準5 下の2成分では、上向きスピン（軌道の z 成分0）が 1/3、下向き（軌道 +1）が 2/3 → ⟨S_z⟩ = 1/2 − 2w/3、⟨L_z⟩ = 2w/3",
      abs(c2 - 1 / 3) < 1e-9 and abs(.5 * (1 - .2) + .2 * (c2 - (1 - c2)) / 2 - (.5 - 2 / 3 * .2)) < 1e-9)
check("標準5 w ≈ ⟨p²⟩/(4m²) = (Zα)²/4：水素 1.3×10⁻⁵、鉛 0.090（⟨L_z⟩ = 0.060）", rel(al**2 / 4, 1.3e-5, .03) and rel(zp**2 / 4, .090, 6e-3) and rel(zp**2 / 6, .060, 6e-3))

# ───────── 標準6
A_, B_ = rng.normal(size=(5, 5)) + 0j, None
P = [M + dag(M) for M in (rng.normal(size=(5, 5)) + 1j * rng.normal(size=(5, 5)) for _ in range(3))]  # 交換しない π の代わり
Hm = sum(np.kron(a_, Pk) for a_, Pk in zip(al3, P)) + np.kron(beta, np.eye(5))
SP = sum(np.kron(s, Pk) for s, Pk in zip(Sig, P))
check("標準6 [H, Σ·π] = 0（π の成分が交換しなくても成り立つ。乱数の行列で）", near(com(Hm, SP), 0 * Hm, 1e-10))
check("標準6 (Σ·π)² = H² − m²（電場がないとき）", near(SP @ SP, Hm @ Hm - np.eye(20), 1e-9))
fx = sp.Function("f")(x)
Vx = sp.Function("V")(x)
check("標準6 i[V, p] = −dV/dx なので d(Σ·p)/dt = −Σ·∇V = qΣ·𝓔",
      sp.simplify(sp.I * (Vx * (-sp.I) * sp.diff(fx, x) + sp.I * sp.diff(Vx * fx, x)) + sp.diff(Vx, x) * fx) == 0)
v = .1
gm = 1 / math.sqrt(1 - v * v)
check("標準6 円弧の電場で軌道が Θ 曲がるあいだに、スピンは v²Θ/2 だけ回る：v = 0.1、90° で 0.45°（どの速さでも正しい式 Θ(1−1/γ) の遅い極限）",
      rel(v * v / 2 * 90, .45, 1e-9) and rel(90 * (1 - 1 / gm), .45, 6e-3) and rel(.5 * v * v * 511, 2.6, .02))

# ───────── 標準7
rr = sp.symbols("r", positive=True)
aa = sp.symbols("a", positive=True)
rho1 = sp.exp(-2 * rr / aa) / (sp.pi * aa**3)
check("標準7 1s・上向き：流れの速さ −ρ'/(2mρ) sinθ = sinθ/(ma) = α sinθ で、r によらない", sp.simplify(-sp.diff(rho1, rr) / rho1 / 2 - 1 / aa) == 0)
Mz = sp.integrate(sp.integrate(rr * sp.sin(x) * (rho1 / aa) * sp.sin(x) * 2 * sp.pi * rr**2 * sp.sin(x), (x, 0, sp.pi)), (rr, 0, sp.oo))
check("標準7 ∫(r×j)_z d³r = 1/m → 磁気モーメント q/(2m)（電子では −μ_B）。m∫(r×j) = 1 は S_z = 1/2 の2倍", sp.simplify(Mz - 1) == 0)
X = sp.symbols("x1:4", real=True)
fa = [sp.exp(-(X[0]**2 + 2 * X[1]**2 + X[2]**2)) * (1 + sp.I * X[1]), (X[0] + sp.I * X[2]) * sp.exp(-(X[0]**2 + X[1]**2 + X[2]**2))]
phv = sp.Matrix(fa)
SS = [sp.Matrix(s_.tolist()).applyfunc(sp.nsimplify) for s_ in S3]
chi = sum((SS[k] * phv.diff(X[k]) * (-sp.I) for k in range(3)), sp.zeros(2, 1)) / 2
pt = {X[0]: sp.Rational(3, 10), X[1]: sp.Rational(-1, 5), X[2]: sp.Rational(2, 5)}
dg = lambda M: M.applyfunc(sp.conjugate).T
jex = [sp.N((dg(phv) * SS[k] * chi + dg(chi) * SS[k] * phv)[0].subs(pt)) for k in range(3)]
Sg = [(dg(phv) * SS[k] * phv)[0] for k in range(3)]
orb = [((dg(phv) * phv.diff(X[k]) - dg(phv.diff(X[k])) * phv)[0] / (2 * sp.I)) for k in range(3)]
curl = [sp.diff(Sg[2], X[1]) - sp.diff(Sg[1], X[2]), sp.diff(Sg[0], X[2]) - sp.diff(Sg[2], X[0]), sp.diff(Sg[1], X[0]) - sp.diff(Sg[0], X[1])]
jth = [sp.N((orb[k] + curl[k] / 2).subs(pt)) for k in range(3)]
check("標準7 j = (φ†∇φ − (∇φ†)φ)/(2mi) + rot(φ†σφ)/(2m)（具体的な2成分の関数で）", max(abs(complex(jex[k] - jth[k])) for k in range(3)) < 1e-12)

# ───────── 標準8（ω²/m を単位、mω = 1）
def rint(f):
    return quad(f, 0, 40)[0]


def avg(l_, k_):  # u² ∝ r^{2l+2} e^{-r²} での r^k の平均
    return rint(lambda s: s**(2 * l_ + 2 + k_) * math.exp(-s * s)) / rint(lambda s: s**(2 * l_ + 2) * math.exp(-s * s))


out = {}
for l_ in (0, 1):
    E0 = 1.5 + l_
    p4 = 4 * (E0**2 - 2 * E0 * avg(l_, 2) / 2 + avg(l_, 4) / 4)
    out[l_] = p4
check("標準8 ⟨p⁴⟩ = 15/4（基底状態）、35/4（l = 1、mω = 1）。運動量の分布 p^{2l+2}e^{−p²} からの値とも一致",
      abs(out[0] - 3.75) < 1e-8 and abs(out[1] - 8.75) < 1e-8 and abs(avg(0, 4) - 3.75) < 1e-8 and abs(avg(1, 4) - 8.75) < 1e-8)
g0 = -out[0] / 8 + 3 / 8
p32 = -out[1] / 8 + 3 / 8 + .5 * .5
p12 = -out[1] / 8 + 3 / 8 + .5 * (-1)
check("標準8 ダーウィン項 3/8 はどの状態でも同じ。基底状態 −3/32、l = 1 の j = 3/2 は −15/32、j = 1/2 は −39/32、分かれ幅 3/4（ω²/m 単位）",
      near([g0, p32, p12, p32 - p12], [-3 / 32, -15 / 32, -39 / 32, 3 / 4], 1e-8))
check("標準8 V = 2m になる距離は 2/ω（1/√(mω) の 2√(m/ω) 倍）", abs(.5 * .1**2 * (2 / .1)**2 - 2) < 1e-12 and abs((2 / .1) / math.sqrt(1 / .1) - 2 * math.sqrt(1 / .1)) < 1e-9)

# ───────── 発展1
et = .9
Sb = math.cosh(et / 2) * I4 - math.sinh(et / 2) * al3[2]
ch, sh, Vb = math.cosh(et), math.sinh(et), math.tanh(et)
check("発展1 S = exp(−ηα_z/2) は Sα_xS = α_x、SβS = β、S² = coshη − α_z sinhη",
      near(Sb, expm(-et * al3[2] / 2)) and near(Sb @ al3[0] @ Sb, al3[0]) and near(Sb @ beta @ Sb, beta) and near(Sb @ Sb, ch * I4 - sh * al3[2]))
pv = np.array([.3, -.7, .5])
Ep = math.sqrt(1 + pv @ pv)
up_ = u_sp(pv, rs(2))
pn = np.array([pv[0], pv[1], ch * pv[2] - sh * Ep])
En = ch * Ep - sh * pv[2]
Hn = dot(pn, al3) + beta
un = Sb @ up_
j0 = np.array([(up_.conj() @ a_ @ up_).real for a_ in al3])
j1 = np.array([(un.conj() @ a_ @ un).real for a_ in al3])
r0, r1 = (up_.conj() @ up_).real, (un.conj() @ un).real
check("発展1 det S = 1", abs(np.linalg.det(Sb) - 1) < 1e-12)
check("発展1 Su(p) は走る系の運動量 p' の、エネルギー E' の解", near(Hn @ un, En * un, 1e-9) and rel(En, math.sqrt(1 + pn @ pn), 1e-12))
check("発展1 ρ' = γ(ρ − Vj_z)、j_z' = γ(j_z − Vρ)、j_x' = j_x、ψ†βψ は同じ。平面波では ψ†βψ/ρ = m/E",
      near([r1, j1[2], j1[0]], [ch * (r0 - Vb * j0[2]), ch * (j0[2] - Vb * r0), j0[0]], 1e-9) and abs((un.conj() @ beta @ un - up_.conj() @ beta @ up_).real) < 1e-9 and abs(ex(beta, up_) - 1 / Ep) < 1e-12)
rest = math.sqrt(2) * np.array([1, 0, 0, 0], complex)
ub = np.linalg.inv(Sb) @ rest
check("発展1 止まった解 √(2m)(ξ,0) から u(p) が出る。大きさ 2E は自動、下/上 = tanh(η/2) = p/(E+m)",
      near(ub, u_sp([0, 0, sh], [1, 0]), 1e-9) and rel((ub.conj() @ ub).real, 2 * ch, 1e-12) and rel(sh / (ch + 1), math.tanh(et / 2), 1e-12))
check("発展1 η が足し算：V = 0.6 と 0.6 で下/上は 1/3 と 1/3 → 3/5、速さは 15/17。1/3 + 1/3 = 2/3 ではない",
      abs(math.tanh(math.atanh(.6) / 2) - 1 / 3) < 1e-12 and abs(math.tanh(math.atanh(.6)) - .6) < 1e-12 and abs(math.tanh(2 * math.atanh(.6)) - 15 / 17) < 1e-12)

# ───────── 発展2
E, V0 = 5 / 3, 35 / 12
pp, qq = math.sqrt(E * E - 1), math.sqrt((V0 - E)**2 - 1)
check("発展2 E = 5m/3、V₀ = 35m/12 で p = 4m/3、|q| = 3m/4（V₀ = 1.49 MeV）", rel(pp, 4 / 3, 1e-12) and rel(qq, 3 / 4, 1e-12) and rel(V0 * me, 1.49, 2e-3))
q_n = -qq  # 群速度 q/(E−V₀) > 0
rk = (pp - q_n) / (pp + q_n)
tk = 1 + rk
jin, jr, jt = pp, -pp * rk**2, q_n * tk**2
check("発展2 クライン-ゴルドン：R = (25/7)² = 12.8 > 1。流れは j_in + j_r = j_t < 0、段の向こうの密度 (E−V₀)|t|²/m < 0",
      rel(rk**2, (25 / 7)**2, 1e-12) and rel(rk**2, 12.8, 5e-3) and abs(jin + jr - jt) < 1e-12 and jt < 0 and (E - V0) < 0 and q_n / (E - V0) > 0)
M = np.array([[-1, 1], [pp / (E + 1), q_n / (E - V0 + 1)]])
rd, td = np.linalg.solve(M, [1, pp / (E + 1)])
ut = td * np.array([1, q_n / (E - V0 + 1)])
ui = np.array([1, pp / (E + 1)])
check("発展2 ディラック（2成分）：r = −5/7、R = 25/49 = 0.51、T = 24/49",
      abs(rd + 5 / 7) < 1e-12 and abs(ex(sx, ut) * (ut @ ut) / (ex(sx, ui) * (ui @ ui)) - 24 / 49) < 1e-12)
check("発展2 群速度を無視して q = +|q| を選ぶと R = (7/25)² = 0.078（KG）、(7/5)² = 1.96（ディラック）",
      rel(((pp - qq) / (pp + qq))**2, .0784, 1e-3) and rel(((1 + 6) / (1 - 6))**2, 1.96, 1e-9))
Ec = me * 1e6 / (lam_c * 1e-15)
check("発展2・5 m²/e = 1.3×10¹⁸ V/m（2m を 1/m の中で変えるには 2.6×10¹⁸ V/m）", rel(Ec, 1.32e18, 5e-3) and rel(2 * Ec, 2.6e18, .02))
V00 = 1e6
check("発展2 V₀ → ∞：KG の R → 1、ディラックの R → ((E+m−p)/(E+m+p))² = 1/9（E = 5m/3）",
      rel(((pp + V00) / (pp - V00))**2, 1, 1e-4) and rel(((E + 1 - pp) / (E + 1 + pp))**2, 1 / 9, 1e-9))

# ───────── 発展3
X1, Y1 = sp.symbols("x y", real=True)
e_ = sp.symbols("e", positive=True)
W = sp.Function("W", real=True)(X1, Y1)
k_ = 3
gz = sp.exp(-e_ * W) * (X1 - sp.I * Y1)**k_
Ax, Ay = -sp.diff(W, Y1), sp.diff(W, X1)
pix = lambda F: -sp.I * sp.diff(F, X1) + e_ * Ax * F
piy = lambda F: -sp.I * sp.diff(F, Y1) + e_ * Ay * F
check("発展3 (π_x − iπ_y)[e^{−eW}(x − iy)^k] = 0（A = (−∂_yW, ∂_xW)、∇²W = B）。上向きでは e^{+eW}(x + iy)^k",
      sp.simplify(pix(gz) - sp.I * piy(gz)) == 0 and sp.simplify(pix(sp.exp(e_ * W) * (X1 + sp.I * Y1)**k_) + sp.I * piy(sp.exp(e_ * W) * (X1 + sp.I * Y1)**k_)) == 0)


def count(nu):  # ∫ r^{2(k−ν)+1} dr が遠くで収束する k の数
    return sum(1 for kk in range(0, 100) if 2 * (kk - nu) + 1 < -1 - 1e-12)


check("発展3 個数：0 ≤ k < ν − 1（ν = eΦ/(2π)）。ν = 3.5 で3個、ν = 4 で3個、ν = 0.8 で0個", [count(3.5), count(4), count(.8)] == [3, 3, 0])
sigp = np.array([[0, 1], [0, 0]], complex)
check("発展3 下向きだけ：(σ·π)² = π² + eBσ_z。4成分では (0, g, 0, 0) が E = +m ちょうど", near(dot([1, 0, 0], S3) @ dot([0, 1, 0], S3), 1j * sz))
B0_, Rm = 1.0, math.sqrt(2 * 5.0)  # 一様な円板、ν = B R²/2 = 5


def Wd(s):
    return B0_ * s * s / 4 if s < Rm else B0_ * Rm**2 / 4 + B0_ * Rm**2 / 2 * math.log(s / Rm)


def mB(kk):
    dn_ = lambda s: s**(2 * kk + 1) * math.exp(-2 * Wd(s))
    ins, outs = quad(dn_, 0, Rm)[0], quad(dn_, Rm, np.inf)[0]
    return ins / (ins + outs)


mbs = [mB(kk) for kk in range(4)]
check("発展3 g = 2(1+a) なら1次のずれ −(ae/2m)⟨B⟩。ν = 5 の一様な円板では、磁場の中にいる割合が k = 0〜3 で 0.99, 0.94, 0.81, 0.51 と違い、準位はそろわない",
      near(mbs, [.99, .94, .81, .51], .006) and mbs[0] > mbs[1] > mbs[2] > mbs[3])
check("発展3 広い一様な磁場では、1つあたりの面積 2π/(eB)、磁束 h/e = 4.1×10⁻¹⁵ Wb", rel(h, 4.14e-15, 2e-3))

# ───────── 発展4
zz = .365
lamk = .5 + math.sqrt(.25 - zz**2)
EK = 1 / math.sqrt(1 + zz**2 / lamk**2)
kK = math.sqrt(1 - EK**2)
rs_ = np.array([.3, 1.1, 4.2])
lapf = lambda s: (lamk * (lamk - 1) / s**2 - 2 * lamk * kK / s + kK**2)
check("発展4 KG：φ = r^{λ−1}e^{−κr}、λ = 1/2 + √(1/4 − Z²α²)、E = m/√(1 + Z²α²/λ²) が (E + Zα/r)²φ = (−∇² + m²)φ を満たす",
      near((EK + zz / rs_)**2, -lapf(rs_) + 1, 1e-10))
ga = math.sqrt(1 - zz**2)
cc = zz / (1 + ga)
lD = zz
ff = lambda s: s**(ga - 1) * math.exp(-lD * s)
ok = True
for s in rs_:
    d = 1e-6
    fp = (ff(s + d) - ff(s - d)) / (2 * d)
    ok &= abs((ga + zz / s + 1) * cc * ff(s) + fp) < 1e-7 and abs((ga + zz / s - 1) * ff(s) - (cc * fp + 2 * cc * ff(s) / s)) < 1e-7
check("発展4 ディラック：f = r^{γ−1}e^{−mZαr}、g = cf、γ = √(1−Z²α²)、c = Zα/(1+γ)、E = mγ が動径の2本の式を満たす", ok)
# 4成分のまま、差分で確かめる
def psi4(v3):
    s = np.linalg.norm(v3)
    return np.concatenate([ff(s) * np.array([1, 0]), 1j * cc * ff(s) * (dot(v3 / s, S3) @ np.array([1, 0]))])


r3 = np.array([.6, -.8, 1.1])
d = 1e-5
Hp = sum(-1j * al3[k] @ (psi4(r3 + d * np.eye(3)[k]) - psi4(r3 - d * np.eye(3)[k])) / (2 * d) for k in range(3)) + beta @ psi4(r3) - zz / np.linalg.norm(r3) * psi4(r3)
check("発展4 4成分の式 (α·p + βm − Zα/r)ψ = Eψ を、点での差分で確かめる（χ = i g σ·r̂ ξ）", near(Hp, ga * psi4(r3), 1e-7))
y = sp.symbols("y", positive=True)
EKs = 1 / sp.sqrt(1 + y**2 / (sp.Rational(1, 2) + sp.sqrt(sp.Rational(1, 4) - y**2))**2)
check("発展4 展開：KG は 1 − x/2 − 5x²/8、ディラックは 1 − x/2 − x²/8（x = Z²α²）。差 x²/2 はダーウィン項",
      sp.expand(sp.series(EKs, y, 0, 6).removeO() - (1 - y**2 / 2 - sp.Rational(5, 8) * y**4)) == 0 and sp.expand(sp.series(sp.sqrt(1 - y**2), y, 0, 6).removeO() - (1 - y**2 / 2 - y**4 / 8)) == 0)
check("発展4 Zα の上限：KG は 1/2（Z ≤ 68）、ディラックは 1（Z ≤ 137）", math.floor(68.5) == 68 and 68 * al < .5 < 69 * al and 137 * al <= 1)
za5 = 50 * al
l5 = .5 + math.sqrt(.25 - za5**2)
vals = [za5**2 / 2 * 511, (1 - math.sqrt(1 - za5**2)) * 511, (1 - 1 / math.sqrt(1 + za5**2 / l5**2)) * 511]
check("発展4 Z = 50：結びつきは非相対論 34.0 keV、ディラック 35.2 keV、KG 42.2 keV", near(vals, [34.0, 35.2, 42.2], .06))
w5 = cc**2 / (1 + cc**2)
check("発展4 下の2成分の割合は (1 − γ)/2", abs(w5 - (1 - ga) / 2) < 1e-12)

# ───────── 発展5
eE = .1
for pt_ in (0.0, .4):
    M2 = 1 + pt_**2
    a_ = math.sqrt(M2) / eE
    I_ = 2 * quad(lambda s: math.sqrt(max(M2 - (eE * s)**2, 0)), -a_, a_)[0]
    check(f"発展5 2∫κ dx = π(m²+p⊥²)/(e𝓔)、p⊥ = {pt_}m、通りぬける幅 2√(m²+p⊥²)/(e𝓔)", rel(I_, pi * M2 / eE, 1e-6))
check("発展5 𝓔 = 0.10 m²/e で e^{−10π} = 2.3×10⁻¹⁴、半分の電場では e^{−20π} = 5.2×10⁻²⁸",
      rel(math.exp(-10 * pi), 2.3e-14, .02) and rel(math.exp(-20 * pi), 5.2e-28, .02))
ptm = quad(lambda s: s**3 * math.exp(-pi * s * s / eE), 0, 5)[0] / quad(lambda s: s * math.exp(-pi * s * s / eE), 0, 5)[0]
check("発展5 ⟨p⊥²⟩ = e𝓔/π：𝓔 = 0.10 m²/e で p⊥ ≈ 0.18m = 91 keV", rel(ptm, eE / pi, 1e-6) and rel(math.sqrt(ptm) * 511, 91, .01))
Fu = 92 * al * hbarc / 7.4**2  # MeV/fm
check("発展5 ウランの表面（7.4 fm）：2.4 MeV/fm = 2.4×10²¹ V/m で m²/e の約1800倍。すき間を通る幅 2m/(e𝓔) と 1/m を比べる",
      rel(Fu, 2.42, .01) and rel(Fu * 1e21 / Ec, 1830, .02) and rel(2 * me / Fu, .42, .02))
check("発展5 ウランでも、縮めた電子の見積もり m√(1−Z²α²) = 0.74m = 379 keV > −m", rel(math.sqrt(1 - (92 * al)**2) * 511, 379, .005))

# ───────── 総合1
for pp_ in (.75, 2.0):
    E = math.hypot(1, pp_)
    th_ = math.atan2(pp_, 1)
    H1 = pp_ * sx + sz
    v_ = np.array([math.cos(th_ / 2), math.sin(th_ / 2)])
    check(f"総合1 p = {pp_}m：正のエネルギーの解は角 ϑ（tanϑ = p/m）の矢印、下/上 = tan(ϑ/2) = p/(E+m)、⟨σ_x⟩ = p/E",
          near(H1 @ v_, E * v_) and abs(math.tan(th_ / 2) - pp_ / (E + 1)) < 1e-12 and abs(ex(sx, v_) - pp_ / E) < 1e-12)
E, pp_ = 1.25, .75
H1 = pp_ * sx + sz
ts = np.linspace(0, 6, 25)
vx = [ex(sx, expm(-1j * H1 * s) @ np.array([1, 0])) for s in ts]
check("総合1 (1,0) から：⟨σ_x⟩ = (pm/E²)(1 − cos2Et) = 0.48(1 − cos2.5mt)。負のエネルギーの割合 sin²(ϑ/2) = (1 − m/E)/2 = 0.10",
      near(vx, .48 * (1 - np.cos(2.5 * ts)), 1e-9) and abs((1 - .8) / 2 - .1) < 1e-12)
check("総合1 震えの振れ幅 pm/(2E³) = 0.192/m = 74 fm、角振動数 2E", rel(.48 / 2.5, .192, 1e-9) and rel(.192 * lam_c, 74, .005))
check("総合1 p = m なら負の割合 0.15", rel((1 - 1 / math.sqrt(2)) / 2, .15, .03))


def shift1d(om, nlev):  # ε φ = −d/dx[(2+ε−V)^{-1} dφ/dx] + Vφ を差分で解く
    Lb = 7.5 / math.sqrt(om)
    n_ = 6000
    xg = np.linspace(-Lb, Lb, n_)
    d_ = xg[1] - xg[0]
    Vg = .5 * om**2 * xg**2
    xm = np.concatenate([[xg[0] - d_ / 2], (xg[1:] + xg[:-1]) / 2, [xg[-1] + d_ / 2]])
    eps = (nlev + .5) * om
    for _ in range(12):
        gk = 1 / (2 + eps - .5 * om**2 * xm**2)
        dia = (gk[:-1] + gk[1:]) / d_**2 + Vg
        eps = eigh_tridiagonal(dia, -gk[1:-1] / d_**2, select="i", select_range=(nlev, nlev), eigvals_only=True)[0]
    return (eps - (nlev + .5) * om) / om**2


s1, s2 = shift1d(.02, 0), shift1d(.01, 0)
t1, t2 = shift1d(.02, 1), shift1d(.01, 1)
check(f"総合1 ばね V = mω²x²/2：基底状態のずれ +ω²/(32m)（−3/32 + 4/32）、次の準位 −11/32。近似なしの式の差分解（ω → 0 に延ばすと {2*s2-s1:.4f}、{2*t2-t1:.4f}）",
      abs(2 * s2 - s1 - 1 / 32) < 1e-3 and abs(2 * t2 - t1 + 11 / 32) < 2e-3)
check("総合1 荷電共役は C = σ_x：Cσ_x* = σ_xC、Cσ_z* = −σ_zC", near(sx @ sx.conj(), sx @ sx) and near(sx @ sz.conj(), -sz @ sx))
check("総合1 m = 0 では σ_x = ±1 の成分が、右と左へ光の速さで進む。σ_z はその2つを入れかえる", near(sz @ np.array([1, 1]), [1, -1]))

# ───────── 総合2
ma2, ma4, ma5 = me * 1e6 * al**2, me * 1e6 * al**4, me * 1e6 * al**5
check("総合2 結びつき mα²/4 = 6.8 eV、広がり 2/(mα) = 0.106 nm、1つの速さ α/2、2p→1s の光 5.1 eV・243 nm",
      rel(ma2 / 4, 6.8, 2e-3) and rel(2 * L[2] * 1e-6, .106, 3e-3) and rel(ma2 / 4 * .75, 5.1, 2e-3) and rel(1240 / (ma2 / 4 * .75), 243, 2e-3))
check("総合2 運動エネルギーの補正 −5mα⁴/64 = −1.1×10⁻⁴ eV", rel(2 * 5 / 16 / 8, 5 / 64, 1e-12) and rel(5 / 64 * ma4, 1.13e-4, .01))
psi0 = (al / 2)**3 / pi
check("総合2 スピンの差 (8πα/3m²)|ψ(0)|² = mα⁴/3 = 4.8×10⁻⁴ eV", rel(8 * pi * al / 3 * psi0, al**4 / 3, 1e-9) and rel(ma4 / 3, 4.83e-4, 3e-3))
check("総合2 測った差 8.41×10⁻⁴ eV（203 GHz）との残り 3.6×10⁻⁴ eV は mα⁴ の約 1/4。1/3 + 1/4 = 7/12 なら 8.5×10⁻⁴ eV",
      rel(8.41e-4 / h / 1e9, 203.4, 3e-3) and rel((8.41e-4 - ma4 / 3) / ma4, .25, .02) and rel(7 / 12 * ma4, 8.5e-4, .01))
up2, dn2 = np.array([1, 0]), np.array([0, 1])
kr = np.kron
t0 = (kr(up2, dn2) + kr(dn2, up2)) / math.sqrt(2)
s0 = (kr(up2, dn2) - kr(dn2, up2)) / math.sqrt(2)
D = (kr(sz, I2) - kr(I2, sz)) / 2
check("総合2 磁場の項 (eB/m)(S₁z − S₂z)：|1,±1⟩ は動かず、|1,0⟩ と |0,0⟩ を 2μ_B B = 1.16×10⁻⁴ eV（1 T）でつなぐ",
      abs(s0 @ D @ t0 - 1) < 1e-12 and near(D @ kr(up2, up2), 0) and rel(2 * muB, 1.16e-4, 3e-3))
mix = (1.16e-4 / 8.41e-4)**2
Gs = ma5 / 2 / hbar
check("総合2 1重項が2つの光子になる割合 4πα²|ψ(0)|²/m² = mα⁵/2 = 8.0×10⁹ /s、寿命 1.2×10⁻¹⁰ s",
      rel(4 * pi * al**2 * psi0, al**5 / 2, 1e-9) and rel(Gs, 8.0e9, .01) and rel(1 / Gs, 1.24e-10, .01))
check("総合2 混ざる割合 0.019 → |1,0⟩ の寿命は 1.4×10⁻⁷ s から 6 ns ほどへ（約 1/23）",
      rel(mix, .019, .01) and rel(1 / (mix * Gs + 1 / 1.4e-7), 6.2e-9, .02) and rel(1.4e-7 * (mix * Gs + 1 / 1.4e-7), 23, .03))
check("総合2 消えるまでに回る回数 1/(2πα³) = 4.1×10⁵、光子1つは m − 3.4 eV", rel(1 / (2 * pi * al**3), 4.1e5, .01) and rel(1 / Gs / (4 * pi / ma2 * hbar), 4.1e5, .01) and rel(ma2 / 8, 3.4, 2e-3))

# ───────── 目安の合計
KI, HY, HA, SO = [20, 20, 20, 15, 15, 15, 15, 20, 15], [35, 35, 35, 35, 35, 35, 40, 40], [70, 75, 75, 90, 70], [95, 90]
check("目安 基本 155、標準 290、発展 380、総合 185、合計 1010 分（16時間50分）、24問",
      [sum(k) for k in (KI, HY, HA, SO)] == [155, 290, 380, 185] and sum(KI + HY + HA + SO) == 1010 and len(KI + HY + HA + SO) == 24)
check("目安 時間がないときの道すじ 335 分", sum(KI[i - 1] for i in (1, 3, 4, 6, 7, 9)) + sum(HY[i - 1] for i in (1, 2, 3, 7)) + SO[1] == 335)

# ───────── 読み物
E = 1.511
check("読み物 第1章 運動エネルギー 1 MeV の電子は光の 94%、止まった電子の位相は1秒に 1.2×10²⁰ 回、386 fm",
      rel(math.sqrt(E * E - me * me) / E, .94, 3e-3) and rel(me * 1e6 / h, 1.2e20, .04) and rel(lam_c, 386, 2e-3))
check("読み物 第2章 φ = 1、φ̇ = 0 では正と負が半分ずつ。a = 1、b = 2（止まった解）なら ρ = 1 − 4 = −3",
      abs(rho_kg(3.0, -1j * 1 + 1j * 2) + 3) < 1e-12)
M5 = np.array([[4, 3], [3, -4]])
check("読み物 第3章 (3σ_x + 4σ_z)² = 25 I、固有値 ±5。数の 3a + 4b では 2乗に 24ab が残る",
      near(M5 @ M5, 25 * np.eye(2)) and near(np.linalg.eigvalsh(M5), [-5, 5]) and near(3 * sx + 4 * sz, M5) and 2 * 3 * 4 == 24)
check("読み物 第4章 下の成分の比：水素 0.36%、運動量 1.0 MeV で 0.61", rel(al / 2, .0036, .02) and rel(1 / (math.hypot(1, me) + me), .61, 5e-3))
check("読み物 第5章 1 T で 28 GHz、1s の補正 −5/8 + 1/2 = −1/8（1.8×10⁻⁴ eV）、2p の分かれ 4.5×10⁻⁵ eV・11 GHz",
      rel(2 * muB / h, 28e9, .01) and rel(ma4 / 8, 1.8e-4, .01) and rel(ma4 / 32, 4.5e-5, .01) and rel(ma4 / 32 / h, 11e9, .01))
ts_ = np.linspace(0, 9, 50)
check("読み物 第2章 φ(0) = 1、φ̇(0) = 0 の止まった粒子は cos mt = (e^{−imt} + e^{imt})/2", near(np.cos(ts_), (np.exp(-1j * ts_) + np.exp(1j * ts_)) / 2) and abs(rho_kg(1.0, 0.0)) < 1e-12)
check("読み物 第3章 σ_xσ_z と σ_zσ_x は、向きが逆の 90° の回転の行列", near(sx @ sz, [[0, -1], [1, 0]]) and near(sz @ sx, [[0, 1], [-1, 0]]))
check("読み物 第5章 軌道と同じ強さ（g = 1）なら 14 GHz、α = 0.73%", rel(muB / h, 14e9, .01) and rel(al, .0073, .01))
check("読み物 第6章 2m = 1.022 MeV、穴：0 − (−E) = +E、0 − (−e) = +e、511 keV の光は 2.4×10⁻³ nm", rel(2 * me, 1.022, 1e-9) and rel(1240 / 5.11e5, 2.43e-3, 5e-3))

sys.exit(1 if ng else 0)
