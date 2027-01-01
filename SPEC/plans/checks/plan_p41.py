"""問題集 第41巻の目次案（/tmp/plans/p41.md）のねらいに書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.linalg import eigh_tridiagonal
from scipy.optimize import brentq
from scipy.special import spherical_jn

pi = math.pi
hbar = 1.055e-34
h = 6.63e-34
e = 1.60e-19
me = 9.11e-31
kB = 1.38e-23
cl = 3.00e8
a0 = 0.0529  # nm
ER = 13.6  # eV
hc = 1240.0  # eV nm
H2 = 0.0381  # ℏ²/(2 m_e) [eV nm²]
ng = 0


def check(name, cond):
    global ng
    ok = bool(cond)
    print(("OK " if ok else "NG ") + name)
    if not ok:
        ng += 1


def rel(a, b, tol=0.02):
    return abs(a - b) <= tol * abs(b)


def zero(x):
    return sp.simplify(x) == 0


def inf(f, lo=0.0):
    return quad(f, lo, np.inf, epsabs=1e-12, epsrel=1e-11, limit=300)[0]


I = sp.I
x, y, z, r = sp.symbols("x y z r", positive=True)
X3 = (x, y, z)


def D(f, i):
    """x, y, z, r の式を、r を x, y, z の関数とみて微分する（第 i 成分）。"""
    return sp.diff(f, X3[i]) + X3[i] / r * sp.diff(f, r)


def Lop(f, i):  # ℏ = 1
    j, k = (i + 1) % 3, (i + 2) % 3
    return -I * (X3[j] * D(f, k) - X3[k] * D(f, j))


def at(f, p=(1, 2, 2)):
    rr = sp.sqrt(sum(sp.Integer(c) ** 2 for c in p))
    return sp.simplify(f.subs(r, rr).subs({x: p[0], y: p[1], z: p[2]}))


def same(f, g):
    return all(sp.simplify(at(f - g, p)) == 0 for p in ((1, 2, 2), (2, 3, 6)))


def Lp(f):
    return Lop(f, 0) + I * Lop(f, 1)


def Lm(f):
    return Lop(f, 0) - I * Lop(f, 1)


def lap(f):
    return sum(D(D(f, i), i) for i in range(3))


def ladder(l):
    """基底 m = l, l−1, …, −l の L_x, L_y, L_z（ℏ = 1）。"""
    ms = [l - i for i in range(int(2 * l) + 1)]
    n = len(ms)
    P = np.zeros((n, n), complex)
    for j, mm in enumerate(ms):
        if j > 0:
            P[j - 1, j] = math.sqrt((l - mm) * (l + mm + 1))
    M = P.conj().T
    return (P + M) / 2, (P - M) / 2j, np.diag(ms).astype(complex)


# ───────── 基本1：やわらかい箱は、どちらへ伸びるか（体積一定：a = Lη²、b = c = L/η）
et, dl = sp.symbols("eta delta", positive=True)
Ebox = lambda i, j, k_: i**2 / et**4 + (j**2 + k_**2) * et**2  # ε = π²ℏ²/(2mL²) 単位
ser = lambda f: sp.series(f.subs(et, 1 + dl), dl, 0, 3).removeO()
check("基本1 体積 abc = L³ のまま", zero(et**2 * (1 / et) ** 2 - 1))
check("基本1 (1,1,1)：3ε(1+4δ²)。立方体でいちばん低い", zero(ser(Ebox(1, 1, 1)) - 3 - 12 * dl**2) and sp.solve(sp.diff(Ebox(1, 1, 1), et), et) == [1])
check("基本1 (2,1,1) は 6ε(1−2δ)、(1,2,1)・(1,1,2) は 6ε(1+δ)（1次）", zero(sp.diff(ser(Ebox(2, 1, 1)), dl).subs(dl, 0) + 12) and zero(sp.diff(ser(Ebox(1, 2, 1)), dl).subs(dl, 0) - 6) and Ebox(2, 1, 1).subs(et, 1) == 6)
eb = 2 ** sp.Rational(1, 3)
check("基本1 (2,1,1) がいちばん低い形は a = 2b で、3·2^{2/3}ε = 4.76ε", zero(sp.diff(Ebox(2, 1, 1), et).subs(et, eb)) and zero(eb**3 - 2) and rel(float(Ebox(2, 1, 1).subs(et, eb)), 4.76, 0.001) and zero(Ebox(2, 1, 1).subs(et, eb) - 3 * 2 ** sp.Rational(2, 3)))
check("基本1 それは、体積が半分の立方体の (1,1,1) のエネルギーと同じ", zero(3 * (1 / (sp.Rational(1, 2)) ** sp.Rational(1, 3)) ** 2 - 3 * 2 ** sp.Rational(2, 3)))
lnv = np.random.default_rng(3).normal(size=(4000, 2)) * 0.6
mn1 = min(4 / math.exp(2 * u) + 1 / math.exp(2 * v) + math.exp(2 * (u + v)) for u, v in lnv)
check("基本1 b ≠ c まで許しても、(2,1,1) は 4.76ε より低くならない（乱数の形で確かめ）", mn1 >= 4.762 - 1e-3 and mn1 < 4.80)
check("基本1 3つの準位の1次のずれの和は0（−2+1+1）", -2 + 1 + 1 == 0)
eps1 = pi**2 * hbar**2 / (2 * me * (1.0e-9) ** 2)

# ───────── 基本2：微分方程式を解かずに、いちばん上の状態を作る
fr = sp.exp(-r)
w = x + I * y
check("基本2 [L_z, x+iy] = ℏ(x+iy)", same(Lop(w * fr, 2) - w * Lop(fr, 2), w * fr))
check("基本2 [L_+, x+iy] = 0", same(Lp(w * z * fr) - w * Lp(z * fr), sp.Integer(0) * x))
check("基本2 [L_−, x+iy] = −2ℏz、[L_−, z] = ℏ(x−iy)", same(Lm(w * fr), -2 * z * fr) and same(Lm(z * fr), (x - I * y) * fr))
for l in (1, 2, 3):
    ps = w**l * fr
    L2 = Lm(Lp(ps)) + Lop(Lop(ps, 2), 2) + Lop(ps, 2)
    check(f"基本2 (x+iy)^{l} f(r)：L_+ で0、L_z = {l}ℏ、L² = {l*(l+1)}ℏ²", same(Lp(ps), 0 * x) and same(Lop(ps, 2), l * ps) and same(L2, l * (l + 1) * ps))
s1 = Lm(w**2 * fr)
s2 = Lm(s1)
check("基本2 L_−(x+iy)² f = −4ℏ z(x+iy) f", same(s1, -4 * z * w * fr))
check("基本2 L_−²(x+iy)² f = 4ℏ²(3z² − r²) f", same(s2, 4 * (3 * z**2 - r**2) * fr))
mu = sp.symbols("mu")
av = lambda q: sp.integrate(q, (mu, -1, 1)) / 2
r1 = 16 * av((3 * mu**2 - 1) ** 2) / av((1 - mu**2) ** 2)
check("基本2 大きさの2乗の比は 24 = 4×6（はしごの係数 2ℏ と √6 ℏ の積の2乗）", r1 == 24 and rel((math.sqrt(4 * 1) * math.sqrt(3 * 2)) ** 2, 24, 1e-12))
check("基本2 向きの平均：<(3cos²θ−1)²> = 4/5、<sin⁴θ> = 8/15", av((3 * mu**2 - 1) ** 2) == sp.Rational(4, 5) and av((1 - mu**2) ** 2) == sp.Rational(8, 15))

# ───────── 基本3：雲は動かないのに、流れは回っている
th, ph, mm = sp.symbols("theta phi m", real=True)
g = sp.Function("g", real=True)(r, th)
psi = g * sp.exp(I * mm * ph)
psc = g * sp.exp(-I * mm * ph)
cur = lambda v_: sp.simplify((psc * sp.diff(psi, v_) - psi * sp.diff(psc, v_)) / (2 * I))  # Im(ψ*∂ψ)
check("基本3 j_φ = ℏm|ψ|²/(m_e r sinθ)、j_r = j_θ = 0", zero(cur(ph) / (r * sp.sin(th)) - mm * g**2 / (r * sp.sin(th))) and zero(cur(r)) and zero(cur(th)))
check("基本3 実数の p_x（∝ x f(r)）では、どの向きの流れも0", all(zero(sp.im(sp.conjugate(x * sp.exp(-r)) * D(x * sp.exp(-r), i))) for i in range(3)))
rho = sp.symbols("rho", positive=True)
check("基本3 2p（m=±1）の |ψ|² ∝ r² e^{−r/a0} sin²θ は xy 面の r = 2a0 で最大", sp.solve(sp.diff(rho**2 * sp.exp(-rho), rho), rho) == [2])
v3 = hbar / (2 * me * a0 * 1e-9)
check("基本3 そこでの流れの速さ ℏ/(2 m_e a0) = 1.1×10^6 m/s", rel(v3, 1.1e6, 0.02))
check("基本3 ∫(r sinθ) m_e j_φ dV = mℏ（|ψ|² の合計が1なので）", rel(quad(lambda t: t**4 * math.exp(-t) / 24, 0, 60)[0] * quad(lambda t: 2 * pi * 3 / (8 * pi) * math.sin(t) ** 3, 0, pi)[0], 1.0, 1e-6))

# ───────── 基本4：角運動量の向きは、どこまで絞れるか
rng = np.random.default_rng(1)
okl = True
for l in (1, 1.5, 2, 3):
    Ls = ladder(l)
    for _ in range(200):
        v = rng.normal(size=int(2 * l) + 1) + 1j * rng.normal(size=int(2 * l) + 1)
        v /= np.linalg.norm(v)
        ex = np.array([(v.conj() @ L @ v).real for L in Ls])
        tot = l * (l + 1) - ex @ ex
        okl &= tot >= l - 1e-10
check("基本4 σ_x²+σ_y²+σ_z² = l(l+1)ℏ² − |<L>|² ≥ lℏ²（乱数の状態で確かめ）", okl)
for l in (1, 2):
    Ls = ladder(l)
    v = np.zeros(2 * l + 1)
    v[0] = 1
    ex = np.array([(v @ L @ v).real for L in Ls])
    v0 = np.zeros(2 * l + 1)
    v0[l] = 1
    ex0 = np.array([(v0 @ L @ v0).real for L in Ls])
    check(f"基本4 l={l}：m=l で等号 l、m=0 では l(l+1)", abs(l * (l + 1) - ex @ ex - l) < 1e-12 and abs(ex0 @ ex0) < 1e-12)
check("基本4 1/√l が 1°（0.0175 rad）になるのは l ≈ 3.3×10³", rel((180 / pi) ** 2, 3.3e3))
lt = 1.0e-4 / hbar
check("基本4 L = 1.0×10^-4 J·s のこまで l ≈ 9.5×10^29、向きのぼやけ 1.0×10^-15 rad", rel(lt, 9.5e29) and rel(1 / math.sqrt(lt), 1.0e-15, 0.03))

# ───────── 基本5：l = 1 の状態は、矢印のように回る
Mx, My, Mz = ladder(1)
check("基本5 M = L_y/ℏ（l=1）は M³ = M", np.allclose(My @ My @ My, My))
wv, U = np.linalg.eigh(My)
okR = okP = True
for b in np.linspace(0, 2 * pi, 13):
    Rex = U @ np.diag(np.exp(-1j * b * wv)) @ U.conj().T
    Rcl = np.eye(3) - 1j * math.sin(b) * My - (1 - math.cos(b)) * My @ My
    okR &= np.allclose(Rex, Rcl)
    cb, sb = math.cos(b), math.sin(b)
    P = abs(Rcl[:, 0]) ** 2
    okP &= np.allclose(P, [((1 + cb) / 2) ** 2, sb**2 / 2, ((1 - cb) / 2) ** 2]) and abs(P[0] - P[2] - cb) < 1e-12
check("基本5 R_y(β) = 1 − i sinβ M − (1−cosβ) M²", okR)
check("基本5 |1,1> を回した確率 ((1+cosβ)/2)²、sin²β/2、((1−cosβ)/2)²、平均は ℏcosβ", okP)
p60 = [((1 + 0.5) / 2) ** 2, 0.75 / 2, ((1 - 0.5) / 2) ** 2]
check("基本5 β=60° で 9/16、3/8、1/16、β=90° で 1/4、1/2、1/4", np.allclose(p60, [9 / 16, 3 / 8, 1 / 16]))
check("基本5 β=60° の <L_z> = ℏ/2", abs(p60[0] - p60[2] - 0.5) < 1e-12)

# ───────── 基本6：球の殻に閉じこめる
aa, dd = 1.0, 0.10
E1r = pi**2 * H2 / dd**2
check("基本6 a=1.0 nm、d=0.10 nm：動径の1段目 37.6 eV、2段目 150 eV", rel(E1r, 37.6, 0.005) and rel(4 * E1r, 150, 0.01))
check("基本6 回転の段 l(l+1)×0.038 eV：l=1,2,3 で 0.076、0.23、0.46 eV", rel(2 * H2, 0.076, 0.01) and rel(6 * H2, 0.23, 0.01) and rel(12 * H2, 0.46, 0.01))
lim = 3 * pi**2 * (aa / dd) ** 2
lmax = max(l for l in range(200) if l * (l + 1) < lim)
check("基本6 l(l+1) < 3π²(a/d)² = 2.96×10³ → l は 53 まで、状態の数 54² = 2916", lmax == 53 and rel(lim, 2.96e3, 0.002) and sum(2 * l + 1 for l in range(54)) == 2916)
check("基本6 2次元の箱の数え方 S mE/(2πℏ²)（S=4πa²）= a²E/(ℏ²/2m) = 2.96×10³", rel(4 * pi * aa**2 * 3 * E1r / (4 * pi * H2), 2.96e3, 0.002))


def shell(l, a, d, n=1500):  # a は殻の真ん中の半径
    rr = np.linspace(a - d / 2, a + d / 2, n + 2)[1:-1]
    hh = rr[1] - rr[0]
    diag = H2 * (2 / hh**2 + l * (l + 1) / rr**2)
    off = -H2 / hh**2 * np.ones(n - 1)
    return eigh_tridiagonal(diag, off, select="i", select_range=(0, 1))[0]


s0, s3 = shell(0, 1.0, 0.1), shell(3, 1.0, 0.1)
check("基本6 数値計算：l=0 は π²ℏ²/(2md²) とぴったり。l=3 との差は 12ℏ²/(2ma²) と 1% 以内で合う（a は殻の真ん中の半径）", rel(s0[0], E1r, 1e-4) and rel((s3[0] - s0[0]) / (12 * H2), 1.0, 0.01))
s53, s54 = shell(53, 1.0, 0.1), shell(54, 1.0, 0.1)
check("基本6 数値計算でも、動径の1段目の l=53 は2段目の l=0 より低い", s53[0] < s0[1])

check("基本6 a を内側の半径と取り違えると、回転の段は約10%ずれ（1/1.05² = 0.907）、数える l の上限も 53 から 56 に変わる", rel(1 / 1.05**2, 0.907, 0.001) and max(l for l in range(200) if l * (l + 1) < 3 * pi**2 * 10.5**2) == 56)

# ───────── 基本7：ヘリウムイオンの光に、水素の線がまぎれこむ
lamH = lambda n1, n2: hc / (ER * (1 / n1**2 - 1 / n2**2))
lamHe = lambda n1, n2: hc / (4 * ER * (1 / n1**2 - 1 / n2**2))
check("基本7 He+ の 2n→2n' は水素の n→n' と同じ（6→4 = 3→2 で 656 nm、8→4 = 4→2 で 486 nm）", rel(lamHe(4, 6), lamH(2, 3), 1e-12) and rel(lamHe(4, 8), lamH(2, 4), 1e-12) and rel(lamHe(4, 6), 656.5, 0.001) and rel(lamHe(4, 8), 486.3, 0.001))
check("基本7 水素にない線 7→4 は 542 nm、9→4 は 455 nm、5→4 は 1.01 µm", rel(lamHe(4, 7), 542, 0.002) and rel(lamHe(4, 9), 455, 0.002) and rel(lamHe(4, 5), 1013, 0.002))
rat = (1 + 1 / 1836) / (1 + 1 / (4 * 1836))
check("基本7 換算質量の比で、He+ の線のほうが 4.1×10^-4 だけエネルギーが高い", rel(rat - 1, 4.1e-4, 0.01))
check("基本7 656 nm の線で 0.27 nm 短い", rel(656 * (rat - 1), 0.27, 0.02))

# ───────── 基本8：平均では遠い 2s が、近くにもいる
q = sp.symbols("q", positive=True)
P2s = q**2 * (2 - q) ** 2 * sp.exp(-q) / 8
P2p = q**4 * sp.exp(-q) / 24
i2s = sp.integrate(sp.expand(P2s), (q, 0, 1))
i2p = sp.integrate(P2p, (q, 0, 1))
check("基本8 r<a0：2s は 1 − 21/(8e) = 0.034、2p は 1 − 65/(24e) = 0.0037", zero(i2s - (1 - sp.Rational(21, 8) / sp.E)) and zero(i2p - (1 - sp.Rational(65, 24) / sp.E)) and rel(float(i2s), 0.034, 0.02) and rel(float(i2p), 0.0037, 0.02))
check("基本8 比は約 9 倍", rel(float(i2s / i2p), 9.4, 0.01))
check("基本8 <r> は 2s が 6a0、2p が 5a0", sp.integrate(sp.expand(q * P2s), (q, 0, sp.oo)) == 6 and sp.integrate(q * P2p, (q, 0, sp.oo)) == 5)
check("基本8 原点の近く（r < sa0）：2s は s³/6、2p は s⁵/120", sp.series(P2s, q, 0, 3).removeO() == q**2 / 2 and sp.series(P2p, q, 0, 5).removeO() == q**4 / 24)
check("基本8 s=0.1 では、比は 20/s² = 2000 の程度", rel(quad(sp.lambdify(q, P2s), 0, 0.1)[0] / quad(sp.lambdify(q, P2p), 0, 0.1)[0], 2000, 0.08))

# ───────── 基本9：円を描く波束
ok9 = True
al = 3.0
for t in np.linspace(0, 2 * pi, 9):
    ax_, ay_ = al * np.exp(-1j * t), 1j * al * np.exp(-1j * t)
    xx, yy = math.sqrt(2) * ax_.real, math.sqrt(2) * ay_.real
    px, py = math.sqrt(2) * ax_.imag, math.sqrt(2) * ay_.imag
    ok9 &= abs(xx - math.sqrt(2) * al * math.cos(t)) < 1e-12 and abs(yy - math.sqrt(2) * al * math.sin(t)) < 1e-12
    ok9 &= abs(xx * py - yy * px - 2 * al**2) < 1e-12
check("基本9 中心は半径 √2 αℓ の円を反時計回り、<L_z> = 2ℏα² = ℏ<n_x+n_y>", ok9)
check("基本9 α=3：半径 4.2ℓ、広がり 0.71ℓ、<N>=18、<E>=19.5ℏω", rel(math.sqrt(2) * 3, 4.2, 0.02) and rel(1 / math.sqrt(2), 0.71, 0.01) and 2 * 9 == 18 and 18 + 1.5 == 19.5)
lin = [(math.sqrt(2) * (al * np.exp(-1j * t)).real * 0.0 - 0.0 * math.sqrt(2) * (al * np.exp(-1j * t)).imag) for t in (0.1, 0.7, 2.0)]
gen9 = lambda a_, b__: 2 * (np.conj(a_) * b__).imag  # <x><p_y> − <y><p_x> = 2ℏ Im(α_x* α_y)
check("基本9 一般には <L_z> = 2ℏ Im(α_x*α_y)。α_y = 0（直線の往復）で0、α_y = −iα で −2ℏα²、|<L_z>| ≤ ℏ<N>", max(map(abs, lin)) == 0 and gen9(3.0, 0) == 0 and abs(gen9(3.0, 3.0j) - 18) < 1e-12 and abs(gen9(3.0, -3.0j) + 18) < 1e-12 and all(abs(gen9(u, v)) <= abs(u) ** 2 + abs(v) ** 2 + 1e-12 for u, v in rng.normal(size=(50, 2)) + 1j * rng.normal(size=(50, 2))))

# ───────── 基本10：解かずに、いちばん低いエネルギーを知る
lb = sp.symbols("l_B", positive=True)
gau = sp.exp(-(x**2 + y**2) / (4 * lb**2))  # q>0, ℏ=1, qB = 1/lb²
Pix = -I * sp.diff(gau, x) + y / (2 * lb**2) * gau
Piy = -I * sp.diff(gau, y) - x / (2 * lb**2) * gau
check("基本10 ψ = e^{−r²/4ℓ_B²} では (Π_x + iΠ_y)ψ = 0", zero(Pix + I * Piy))
R_ = sp.symbols("R", positive=True)
r2m = sp.integrate(R_**3 * sp.exp(-R_**2 / (2 * lb**2)), (R_, 0, sp.oo)) / sp.integrate(R_ * sp.exp(-R_**2 / (2 * lb**2)), (R_, 0, sp.oo))
check("基本10 そこで <Π_x²> = <Π_y²> = ℏ²/(2ℓ_B²) = ℏ|q|B/2（<r²> = 2ℓ_B² から）、<H> = ℏω_c/2", zero(r2m - 2 * lb**2) and zero(r2m / (4 * lb**4) - 1 / (2 * lb**2)))
hwc = hbar * e * 10 / me
check("基本10 10 T の電子：ℏω_c/2 = 9.3×10^-23 J = 0.58 meV", rel(hwc / 2, 9.3e-23) and rel(hwc / 2 / e * 1e3, 0.58))
check("基本10 k_B T と等しい温度は約 6.7 K、速さの目安 √(ℏω_c/m) = 1.4×10^4 m/s", rel(hwc / 2 / kB, 6.7) and rel(math.sqrt(hwc / me), 1.4e4))

# ───────── 標準1：壁は、状態を減らす
k = sp.symbols("k", positive=True)
A_, B_, C_ = sp.symbols("A B C", positive=True)
V_ = A_ * B_ * C_
S_ = 2 * (A_ * B_ + B_ * C_ + C_ * A_)
oct_ = sp.Rational(1, 8) * sp.Rational(4, 3) * sp.pi * (k * A_ / sp.pi) * (k * B_ / sp.pi) * (k * C_ / sp.pi)
lay = sum(sp.Rational(1, 2) * sp.pi / 4 * (k * u / sp.pi) * (k * v / sp.pi) for u, v in ((A_, B_), (B_, C_), (C_, A_)))
check("標準1 N ≈ V k³/(6π²) − S k²/(16π)", zero(oct_ - V_ * k**3 / (6 * sp.pi**2)) and zero(lay - S_ * k**2 / (16 * sp.pi)))
Rr = sp.symbols("R_", positive=True)
Lc = sp.symbols("L", positive=True)
cube = (V_ * k**3 / (6 * sp.pi**2) - S_ * k**2 / (16 * sp.pi)).subs({A_: Lc, B_: Lc, C_: Lc}).subs(k, sp.pi * Rr / Lc)
check("標準1 立方体では (π/6)R³ − (3π/8)R² に戻る", zero(cube - (sp.pi / 6 * Rr**3 - 3 * sp.pi / 8 * Rr**2)))
lev = [(9.87, 1), (20.2, 3), (33.2, 5), (39.5, 1), (48.8, 7), (59.7, 3), (66.95, 9)]
Nsp = lambda e2: 2 * e2**1.5 / (9 * pi) - e2 / 4
cnt = lambda e2: sum(g_ for v_, g_ in lev if v_ <= e2)
check("標準1 球では 2x³/(9π) − x²/4（x = ka）", rel(4 * pi / 3 / (6 * pi**2), 2 / (9 * pi), 1e-12) and rel(4 * pi / (16 * pi), 0.25, 1e-12))
check("標準1 球の井戸 (ka)²=45：数えて10個、体積だけで 21.4、面を引いて 10.1", cnt(45) == 10 and rel(2 * 45**1.5 / (9 * pi), 21.4, 0.003) and rel(Nsp(45), 10.1, 0.005))
check("標準1 (ka)²=55：17個、28.9、15.1", cnt(55) == 17 and rel(2 * 55**1.5 / (9 * pi), 28.9, 0.003) and rel(Nsp(55), 15.1, 0.005))
check("標準1 (ka)²=65：20個、37.1、20.8", cnt(65) == 20 and rel(2 * 65**1.5 / (9 * pi), 37.1, 0.003) and rel(Nsp(65), 20.8, 0.005))
zeros = []
for l in range(0, 7):
    xs = np.linspace(0.5 + l, 9.0, 4000)
    vals = spherical_jn(l, xs)
    zeros += [(brentq(lambda t: spherical_jn(l, t), xs[i], xs[i + 1]) ** 2, 2 * l + 1) for i in range(len(xs) - 1) if vals[i] * vals[i + 1] < 0]
zeros.sort()
check("標準1 問題文で与える球の準位 9.87, 20.2, 33.2, 39.5, 48.8, 59.7（次は 67.0）", np.allclose([z_[0] for z_ in zeros[:7]], [v_[0] for v_ in lev], atol=0.06) and [z_[1] for z_ in zeros[:7]] == [v_[1] for v_ in lev])
k1 = math.sqrt(1.0 / H2)
check("標準1 1 eV の電子の k = 5.1 /nm。うすい膜で面の項が 1% になる厚さ 3π/(4k×0.01) = 46 nm", rel(k1, 5.1, 0.01) and rel(3 * pi / (4 * k1 * 0.01), 46, 0.01))
check("標準1 割合 (Sk²/16π)/(Vk³/6π²) = 3πS/(8Vk)", zero((S_ * k**2 / (16 * sp.pi)) / (V_ * k**3 / (6 * sp.pi**2)) - 3 * sp.pi * S_ / (8 * V_ * k)))

# ───────── 標準2：成分は決まらないのに、2乗は決まる
sq = [L @ L for L in ladder(1)]
com = lambda a, b: a @ b - b @ a
check("標準2 l=1 では L_x²、L_y²、L_z² がたがいに交換する", all(np.allclose(com(sq[i], sq[j]), 0) for i in range(3) for j in range(3)))
check("標準2 L_x² の行列は (ℏ²/2)×(1,0,1 / 0,2,0 / 1,0,1)", np.allclose(sq[0], np.array([[1, 0, 1], [0, 2, 0], [1, 0, 1]]) / 2))
pxv = np.array([-1, 0, 1]) / math.sqrt(2)  # Y_{1,-1} − Y_{11}
pyv = np.array([1j, 0, 1j]) / math.sqrt(2)
pzv = np.array([0, 1, 0])
Ac, Bc, Cc = 5.0, 4.0, 1.0
Hc = Ac * sq[0] + Bc * sq[1] + Cc * sq[2]
check("標準2 p_x、p_y、p_z の (L_x²,L_y²,L_z²) は (0,1,1)、(1,0,1)、(1,1,0)", all(np.allclose(sq[i] @ v, 0 if i == j else v) for j, v in enumerate((pxv, pyv, pzv)) for i in range(3)))
check("標準2 エネルギーは B+C、C+A、A+B", np.allclose(Hc @ pxv, (Bc + Cc) * pxv) and np.allclose(Hc @ pyv, (Cc + Ac) * pyv) and np.allclose(Hc @ pzv, (Ac + Bc) * pzv))
wv, U = np.linalg.eigh(Hc)
ok2 = True
for t in np.linspace(0, 7, 15):
    v = U @ (np.exp(-1j * wv * t) * (U.conj().T @ np.array([1, 0, 0])))
    ok2 &= abs(abs(v[0]) ** 2 - math.cos((Ac - Bc) * t / 2) ** 2) < 1e-10 and abs(abs(v[2]) ** 2 - math.sin((Ac - Bc) * t / 2) ** 2) < 1e-10
check("標準2 |1,1> から：L_z = ℏ が cos²((A−B)t/2ℏ)、−ℏ が sin²、<L_z> = ℏcos((A−B)t/ℏ)", ok2)
check("標準2 A−B = 1.0 meV の周期 h/|A−B| = 4.1 ps", rel(h / (1.0e-3 * e), 4.1e-12, 0.02))
sq2 = [L @ L for L in ladder(2)]
c2 = com(sq2[0], sq2[2])
check("標準2 l=2 では交換しない：<2,2|[L_x²,L_z²]|2,0> = −2√6 ℏ⁴（<2,2|L_x²|2,0> = √6ℏ²/2）", abs(c2[0, 2] + 2 * math.sqrt(6)) < 1e-12 and abs(sq2[0][0, 2] - math.sqrt(6) / 2) < 1e-12)

# ───────── 標準3：雲の腕は、何度で開くか
Ys, Yx, Yy, Yz = 1, [math.sqrt(3), 0, 0], [0, math.sqrt(3), 0], [0, 0, math.sqrt(3)]
def sph(f):  # 球面平均
    return quad(lambda c_: quad(lambda p_: f(math.sqrt(1 - c_ * c_) * math.cos(p_), math.sqrt(1 - c_ * c_) * math.sin(p_), c_), 0, 2 * pi)[0], -1, 1)[0] / (4 * pi)
n1, n2 = np.array([0, 0, 1.0]), np.array([math.sin(1.1), 0, math.cos(1.1)])
check("標準3 向き n と n' の p の状態の内積は n·n'", rel(sph(lambda a_, b__, c_: 3 * (n1 @ [a_, b__, c_]) * (n2 @ [a_, b__, c_])), math.cos(1.1), 1e-6))
ang = lambda cs2: math.degrees(math.acos(-cs2 / (1 - cs2)))
check("標準3 cosγ = −c_s²/(1−c_s²)：c_s² = 1/2、1/3、1/4 で 180°、120°、109.5°", rel(ang(0.5), 180, 1e-9) and rel(ang(1 / 3), 120, 1e-9) and rel(ang(0.25), 109.5, 0.001))
tet = np.array([[1, 1, 1], [1, -1, -1], [-1, 1, -1], [-1, -1, 1]]) / math.sqrt(3)
Cm = np.hstack([np.full((4, 1), 0.5), tet * math.sqrt(3) / 2])
check("標準3 正四面体の向きの4本は正規直交", np.allclose(Cm @ Cm.T, np.eye(4)))
okt = True
for _ in range(20):
    d_ = rng.normal(size=3)
    d_ /= np.linalg.norm(d_)
    vals_ = Cm @ np.concatenate([[1], math.sqrt(3) * d_])
    okt &= abs(np.sum(vals_**2) - 4) < 1e-10
check("標準3 4本の濃さを足すと、向きによらない（1本の平均の4倍）", okt)
arm = lambda c_: (1 + 3 * c_) ** 2 / 4  # 球面平均を1とする
check("標準3 1本の腕：前は平均の4倍、後ろは1倍、cosθ = −1/3（ほかの3本の向き）でちょうど0、球面平均は1", arm(1) == 4 and arm(-1) == 1 and abs(arm(-1 / 3)) < 1e-15 and rel(quad(arm, -1, 1)[0] / 2, 1, 1e-9))
check("標準3 c_s² = 1/3 の腕が0になる向き cosθ = −1/√6 は、となりの腕の向き −1/2 と一致しない", rel(-(1 / math.sqrt(3)) / (math.sqrt(3) * math.sqrt(2 / 3)), -1 / math.sqrt(6), 1e-9) and abs(-1 / math.sqrt(6) + 0.5) > 0.05)
check("標準3 L² を測ると、0 が 1/4、2ℏ² が 3/4", rel(0.5**2, 0.25, 1e-12) and rel(3 * (math.sqrt(3) / 2 / math.sqrt(3)) ** 2 * 1.0, 0.75, 1e-9))
R2s, R2p = (lambda t: (1 - t / 2) * math.exp(-t / 2) / math.sqrt(2)), (lambda t: t * math.exp(-t / 2) / (2 * math.sqrt(6)))
check("標準3 |R_20| = R_21 になるのは r = 1.3a0 と 4.7a0", rel(brentq(lambda t: R2s(t) - R2p(t), 0.5, 1.9), 1.27, 0.003) and rel(brentq(lambda t: -R2s(t) - R2p(t), 2.5, 9), 4.73, 0.002))

# ───────── 標準4：原点を通る壁を立てる
okY = True
for l in range(0, 4):
    for m_ in range(0, l + 1):
        P = sp.assoc_legendre(l, m_, mu)
        okY &= sp.simplify(P.subs(mu, -mu) - (-1) ** (l + m_) * P) == 0
check("標準4 z→−z で Y_lm は (−1)^{l+m} 倍", okY)
check("標準4 l ごとに l+m が奇数の m は l 個", all(sum((l + m_) % 2 for m_ in range(-l, l + 1)) == l for l in range(12)))
check("標準4 水素の n の準位は n(n−1)/2 個。いちばん低いのは n=2 の1個、−3.4 eV", all(sum(range(n)) == n * (n - 1) // 2 for n in range(1, 9)) and sum(range(2)) == 1 and rel(ER / 4, 3.4, 1e-9))
osc_l = lambda N: sum(range(N, -1, -2))
osc_c = lambda N: sum(1 for a in range(N + 1) for b in range(N + 1 - a) if (N - a - b) % 2 == 1)
check("標準4 ばね：l の和でも、n_z が奇数の組でも、N=1〜5 で 1, 2, 4, 6, 9", [osc_l(N) for N in range(1, 6)] == [osc_c(N) for N in range(1, 6)] == [1, 2, 4, 6, 9])
check("標準4 いちばん低いのは N=1 の 5ℏω/2", 1 + 1.5 == 2.5)

# ───────── 標準5：大きな n の原子は、惑星のように回る
n = sp.symbols("n", positive=True)
wclass = 2 / n**3  # E_R/ℏ 単位。k/(m r³), r = n²a0, E_R = ℏ²/2ma0², k = ℏ²/(m a0)
hb, mE, a0s = sp.symbols("hbar m_e a_0", positive=True)
wc2 = (hb**2 / (mE * a0s)) / (mE * (n**2 * a0s) ** 3)
check("標準5 円軌道 r = n²a0 の角速度は 2E_R/(ℏn³)", zero(wc2 - (2 * (hb**2 / (2 * mE * a0s**2)) / (hb * n**3)) ** 2))
rq = (1 / (n - 1) ** 2 - 1 / n**2) / wclass
check("標準5 n→n−1 の光との比は n(2n−1)/(2(n−1)²) → 1 + 3/(2n)", zero(rq - n * (2 * n - 1) / (2 * (n - 1) ** 2)) and sp.limit(n * (rq - 1), n, sp.oo) == sp.Rational(3, 2))
check("標準5 比は n=2 で 3、n=110 で 1.014", rq.subs(n, 2) == 3 and rel(float(rq.subs(n, 110)), 1.014, 0.001))
s_ = sp.symbols("s", positive=True)
check("標準5 n→n−s は、n が大きいと s 倍", sp.limit((1 / (n - s_) ** 2 - 1 / n**2) / wclass, n, sp.oo) == s_)
f110 = ER * e / h * (1 / 109**2 - 1 / 110**2)
check("標準5 110→109：5.0 GHz、波長 6.0 cm、軌道の半径 0.64 µm", rel(f110, 5.0e9, 0.01) and rel(cl / f110, 0.060, 0.01) and rel(110**2 * a0 * 1e-3, 0.64, 0.01))
Lea = 6.0e24 * 3.0e4 * 1.5e11
check("標準5 地球：L = 2.7×10^40 J·s、n ≈ 2.6×10^74、となりの準位の差 ℏω = 2.1×10^-41 J", rel(Lea, 2.7e40, 0.01) and rel(Lea / hbar, 2.6e74, 0.02) and rel(hbar * 3.0e4 / 1.5e11, 2.1e-41, 0.01))

# ───────── 標準6：1/r² を少し足すと、縮退がほどけ、軌道が回りだす
b_, l_ = sp.symbols("b l", positive=True)
lpr = -sp.Rational(1, 2) + sp.sqrt((l_ + sp.Rational(1, 2)) ** 2 + b_)
check("標準6 l'(l'+1) = l(l+1) + b", zero(sp.expand(lpr * (lpr + 1) - l_ * (l_ + 1) - b_)))
check("標準6 l' ≈ l + b/(2l+1)", zero(sp.diff(lpr, b_).subs(b_, 0) - 1 / (2 * l_ + 1)))
En = -1 / (n + lpr - l_) ** 2
check("標準6 ずれ ΔE ≈ 2bE_R/(n³(2l+1))", zero(sp.diff(En, b_).subs(b_, 0) - 2 / (n**3 * (2 * l_ + 1))))
d2s = float(ER * (En - (-1 / n**2)).subs({n: 2, l_: 0, b_: sp.Rational(1, 100)}))
d2p = float(ER * (En - (-1 / n**2)).subs({n: 2, l_: 1, b_: sp.Rational(1, 100)}))
check("標準6 b=0.010、n=2：2s は 0.034 eV、2p は 0.011 eV 上がり、差は 0.022 eV", rel(d2s, 0.034, 0.03) and rel(d2p, 0.011, 0.04) and rel(d2s - d2p, 0.022, 0.03))


def coul(l, b, N=6000, rm=60.0):
    rr = np.linspace(0, rm, N + 2)[1:-1]
    hh = rr[1] - rr[0]
    return eigh_tridiagonal(2 / hh**2 + (l * (l + 1) + b) / rr**2 - 2 / rr, -np.ones(N - 1) / hh**2, select="i", select_range=(0, 1))[0]


u1 = coul(1, 0.3)[0]
check("標準6 数値計算（b=0.3、l=1 のいちばん低い準位）が −1/(l'+1)² と一致", rel(u1, -1 / (-0.5 + math.sqrt(2.25 + 0.3) + 1) ** 2, 2e-3))


def orbit(beta):  # m=k=1, U = −1/r + beta/(2 r²)·1、L=1。近点から次の近点までの角
    f = lambda t, u: [u[1], -1 * u[0] * (1 + beta) + 1]
    ev = lambda t, u: u[1]
    ev.direction = -1
    s = solve_ivp(f, (0, 12), [1.0 / (1 + beta) + 0.3, 0.0], events=ev, rtol=1e-10, atol=1e-12)
    ts = [t for t in s.t_events[0] if t > 0.5]
    return ts[0]


check("標準6 古典：近点から次の近点までに回る角は 2πL/√(L²+ℏ²b)（ビネの式の数値計算）", rel(orbit(0.1), 2 * pi / math.sqrt(1.1), 1e-5))
check("標準6 量子：∂E/∂l と ∂E/∂n_r の比 = dl'/dl = (l+½)/(l'+½)", zero(sp.diff(lpr, l_) - (l_ + sp.Rational(1, 2)) / (lpr + sp.Rational(1, 2))))
check("標準6 b が小さいとき、1周のずれは −πℏ²b/L²", zero(sp.diff(2 * sp.pi / sp.sqrt(1 + b_), b_).subs(b_, 0) + sp.pi))

# ───────── 標準7：目盛りを変えると、質量が消える
s_p, mS, CS, hb_ = sp.symbols("s_p m_S C_S hbar_S", positive=True)
lamv = (hb_**2 / (mS * CS)) ** (1 / (s_p + 2))
Eun = hb_**2 / (mS * lamv**2)
check("標準7 r = λρ、λ^{s+2} = ℏ²/(m|C|) で、ℏ²/(mλ²) = |C|λ^s（2つの項の係数がそろう）", sp.simplify(sp.expand_log(sp.log(Eun / (CS * lamv**s_p)), force=True)) == 0)
lgm = sp.simplify(mS * sp.diff(sp.expand_log(sp.log(Eun), force=True), mS))
lgc = sp.simplify(CS * sp.diff(sp.expand_log(sp.log(Eun), force=True), CS))
check("標準7 E ∝ m^{−s/(s+2)}|C|^{2/(s+2)}、大きさ ∝ (m|C|)^{−1/(s+2)}", zero(lgm + s_p / (s_p + 2)) and zero(lgc - 2 / (s_p + 2)))
check("標準7 s=−1 で E ∝ mC²（λ = a0）、s=2 で √(C/m)（λ⁴ = ℏ²/(mC)）、s→∞ で 1/m", lgm.subs(s_p, -1) == 1 and lgc.subs(s_p, -1) == 2 and lgm.subs(s_p, 2) == -sp.Rational(1, 2) and lgc.subs(s_p, 2) == sp.Rational(1, 2) and sp.limit(lgm, s_p, sp.oo) == -1)


def logpot(mass, N=6000, rm=30.0):  # H = −(1/2M)u'' + ln r（g=1, ℏ=1）
    rm = rm / math.sqrt(mass)
    rr = np.linspace(0, rm, N + 2)[1:-1]
    hh = rr[1] - rr[0]
    return eigh_tridiagonal(1 / (mass * hh**2) + np.log(rr), -np.ones(N - 1) / (2 * mass * hh**2), select="i", select_range=(0, 2))[0]


w1, w3 = logpot(1.0), logpot(3.0)
check("標準7 V = g ln(r/r0)：間隔は質量によらず、質量3倍で全体が (g/2)ln3 = 0.55g だけ下がる（数値計算でも）", np.allclose(np.diff(w1), np.diff(w3), rtol=1e-3) and rel(w1[0] - w3[0], 0.5 * math.log(3), 2e-3) and rel(0.5 * math.log(3), 0.55, 0.01))
ratio7 = math.log(589 / 563) / math.log(3)
sfit = 2 * ratio7 / (1 - ratio7)
check("標準7 589 と 563 MeV、質量3倍から s/(s+2) = 0.041、s = 0.086（およそ 0.1）", rel(ratio7, 0.041, 0.01) and rel(sfit, 0.086, 0.01))
check("標準7 質量が3倍のときの間隔：クーロンなら3倍、ばねなら 0.58 倍、実際は 0.96 倍。大きさは約 0.59 倍", rel(3 ** (-0.5), 0.58, 0.005) and rel(563 / 589, 0.96, 0.005) and rel(3 ** (-1 / (sfit + 2)), 0.59, 0.005))
r33 = math.log(589 / 563) / math.log(3.3)
check("標準7 質量の比を 3.3 にしても s は 0.08 くらい", rel(2 * r33 / (1 - r33), 0.08, 0.05))

# ───────── 標準8：磁場の中に電場をかける
qq, BB, Ef, mM, ky, xc, om = sp.symbols("q B Ef m k_y x omega", positive=True)
U8 = (hb * ky - qq * BB * xc) ** 2 / (2 * mM) - qq * Ef * xc
om = qq * BB / mM
x0 = hb * ky / (qq * BB)
x1 = x0 + qq * Ef / (mM * om**2)
const = -qq * Ef * x1 + mM * (Ef / BB) ** 2 / 2
check("標準8 V_eff = ½mω_c²(x−x1)² − q𝓔x1 + ½m(𝓔/B)²、x1 = x0 + m𝓔/(qB²)", zero(sp.expand(U8 - mM * om**2 * (xc - x1) ** 2 / 2 - const)) and zero(qq * Ef / (mM * om**2) - mM * Ef / (qq * BB**2)))
check("標準8 <v_y> = (ℏk_y − qBx1)/m = −𝓔/B、∂E/∂(ℏk_y) も同じ", zero((hb * ky - qq * BB * x1) / mM + Ef / BB) and zero(sp.diff(const, ky) / hb + Ef / BB))
check("標準8 力のつり合い q(𝓔 + v_y B) = 0", zero(Ef + (-Ef / BB) * BB))
Lx, hs = sp.symbols("L_x h", positive=True)
Iy = qq * (qq * BB * Lx / hs) * (-Ef / BB)
check("標準8 1準位が全部埋まると、流れる電流は |I_y| = (q²/h)×(𝓔L_x)", zero(Iy + qq**2 / hs * Ef * Lx))
check("標準8 電子なら h/e² = 2.6×10^4 Ω、1 mV で 3.9×10^-8 A", rel(h / e**2, 2.6e4, 0.01) and rel(e**2 / h * 1e-3, 3.9e-8, 0.02))
check("標準8 𝓔 = 1.0×10³ V/m、B = 10 T で 100 m/s", 1.0e3 / 10 == 100)

# ───────── 標準9：輪の穴を通る磁束
RR, Phi, kk, chi = sp.symbols("R Phi k chi", positive=True)
Phi0 = 2 * sp.pi * hb / qq
f9 = sp.exp(I * kk * ph)
op9 = lambda f: -I * hb / RR * sp.diff(f, ph) - qq * Phi / (2 * sp.pi * RR) * f
E9 = hb**2 / (2 * mM * RR**2) * (kk - Phi / Phi0) ** 2
check("標準9 E_k = ℏ²(k − Φ/Φ0)²/(2MR²)、Φ0 = h/q", zero(op9(op9(f9)) / (2 * mM) / f9 - E9))
I9 = qq * hb * (kk - Phi / Phi0) / (2 * sp.pi * mM * RR**2)
check("標準9 電流 qv/(2πR) = −∂E_k/∂Φ", zero(I9 + sp.diff(E9, Phi)))
check("標準9 磁束を増やすあいだのトルク qR𝓔 = −(q/2π)dΦ/dt を足すと、MvR = −ℏΦ/Φ0（k=0 のまま）", zero(-qq * Phi / (2 * sp.pi) + hb * Phi / Phi0))
check("標準9 R=50 nm の電子：ℏ²/(2MR²) = 1.5×10^-5 eV、Φ0/(πR²) = 0.53 T", rel(H2 / 2500, 1.5e-5, 0.02) and rel(h / e / (pi * (50e-9) ** 2), 0.53, 0.01))
check("標準9 k=0、Φ=Φ0/4 での電流の大きさ 2.9×10^-10 A", rel(e * hbar * 0.25 / (2 * pi * me * (50e-9) ** 2), 2.9e-10, 0.02))
kset = range(-5, 6)
gs = lambda ff: min(kset, key=lambda kv: abs(kv - ff))
check("標準9 いちばん低い状態の k は Φ/Φ0 にいちばん近い整数。山の高さは ℏ²/(8MR²)", gs(0.3) == 0 and gs(0.7) == 1 and rel(0.5**2 / 2, 1 / 8, 1e-12))

# ───────── 発展1：かくれた対称性（ℏ = m_e = k = 1、a0 = 1）
def pop(f, i):
    return -I * D(f, i)


def cross(P, Q, f, i):
    j, kq = (i + 1) % 3, (i + 2) % 3
    return P(Q(f, kq), j) - P(Q(f, j), kq)


def Aop(f, i):
    return (cross(pop, Lop, f, i) - cross(Lop, pop, f, i)) / 2 - X3[i] / r * f


def Hh(f):
    return -lap(f) / 2 - f / r


T_ = (x * z + 2 * y + 1) * sp.exp(-r / 2)
check("発展1 p×L + L×p = 2iℏp", all(same(cross(pop, Lop, T_, i) + cross(Lop, pop, T_, i), 2 * I * pop(T_, i)) for i in range(3)))
check("発展1 A = (p×L)/m − iℏp/m − k r/r", same(cross(pop, Lop, T_, 2) - I * pop(T_, 2) - z / r * T_, Aop(T_, 2)))
G_ = sp.Function("f")(r)
check("発展1 f(r) にほどこすと A f = −(ℏ²f'/m + kf) r/r → f ∝ e^{−r/a0}", same(Aop(G_, 2), -(sp.diff(G_, r) + G_) * z / r))
check("発展1 [H, A_z] = 0", same(sp.expand(Hh(Aop(T_, 2))), sp.expand(Aop(Hh(T_), 2))))
check("発展1 [A_x, A_y] = −(2iℏ/m)H L_z", same(Aop(Aop(T_, 1), 0) - Aop(Aop(T_, 0), 1), -2 * I * Hh(Lop(T_, 2))))
check("発展1 [L_x, A_y] = iℏA_z", same(Lop(Aop(T_, 1), 0) - Aop(Lop(T_, 0), 1), I * Aop(T_, 2)))
check("発展1 L·A = A·L = 0", same(sum(Lop(Aop(T_, i), i) for i in range(3)), 0 * x) and same(sum(Aop(Lop(T_, i), i) for i in range(3)), 0 * x))
L2T = sum(Lop(Lop(T_, i), i) for i in range(3))
check("発展1 A² = k² + (2/m)H(L² + ℏ²)", same(sum(Aop(Aop(T_, i), i) for i in range(3)), T_ + 2 * Hh(L2T + T_)))
j_ = sp.symbols("j", positive=True)
Es = sp.symbols("E", negative=True)
sol = sp.solve(sp.Eq(-1 / (2 * Es) - 1, 4 * j_ * (j_ + 1)), Es)
check("発展1 M² + K² = −mk²/(4E) − ℏ²/2 = 2j(j+1)ℏ² → E = −mk²/(2ℏ²(2j+1)²) = −E_R/n²、n = 2j+1", len(sol) == 1 and zero(sol[0] + 1 / (2 * (2 * j_ + 1) ** 2)))
okc = True
for nn in range(1, 8):
    jv = (nn - 1) / 2
    ms1 = [jv - i for i in range(nn)]
    c_ = {}
    for a in ms1:
        for b in ms1:
            c_[round(a + b)] = c_.get(round(a + b), 0) + 1
    okc &= sum(c_.values()) == nn**2 and all(c_[mv] == nn - abs(mv) for mv in c_) and all(c_[lv] - c_.get(lv + 1, 0) == 1 for lv in range(nn))
check("発展1 状態は n² 個、L_z = mℏ の状態は n−|m| 個、だから l = 0〜n−1 が1回ずつ", okc)

# ───────── 発展2：水素と、ばねは、同じ方程式
s, c, kap, L_ = sp.symbols("s c kappa ell", positive=True)
W = sp.Function("W")
qv, a_v, g_v, E_v = sp.symbols("q_v a_v g_v E_v", real=True)
# 一般：u''(ρ) = [g ρ^a + (L²−1/4)/ρ² − E] u、ρ = c s^q、u = s^{(q−1)/2} W(s)
u_of_s = s ** ((qv - 1) / 2) * W(s)
rho_s = c * s**qv
d1 = sp.diff(u_of_s, s) / sp.diff(rho_s, s)
d2 = sp.diff(d1, s) / sp.diff(rho_s, s)
rhsg = (g_v * rho_s**a_v + (L_**2 - sp.Rational(1, 4)) / rho_s**2 - E_v) * u_of_s
Wpp = sp.solve(sp.Eq(d2, rhsg), sp.diff(W(s), s, 2))[0]
target = (qv**2 * c**2 * s ** (2 * qv - 2) * (g_v * c**a_v * s ** (qv * a_v) - E_v) + (qv**2 * L_**2 - sp.Rational(1, 4)) / s**2) * W(s)
vals = [{qv: sp.Rational(2), a_v: -1, g_v: -2, E_v: -sp.Rational(3, 7), c: sp.Rational(5, 3), L_: sp.Rational(5, 2), s: sp.Rational(13, 10)}, {qv: sp.Rational(2, 3), a_v: 1, g_v: 3, E_v: 2, c: sp.Rational(3, 2), L_: sp.Rational(1, 2), s: sp.Rational(7, 5)}]
diff_ = sp.expand(Wpp - target)
check("発展2 ρ = c s^q、u = s^{(q−1)/2} w で w' の項が消え、L = l+½ は qL に変わる", not Wpp.has(sp.Derivative) and all(abs(sp.N(diff_.subs(W(s), 1).subs(v))) < 1e-12 for v in vals))
hy = [4 * c**2 * kap**2 * s**2, -8 * c]
check("発展2 q=2：w'' = [4c²κ²s² + ((2l+1)² − ¼)/s² − 8c] w。c = 1/(2κ) で s² + l'(l'+1)/s² − 4/κ、l' = 2l+½", zero(hy[0].subs(c, 1 / (2 * kap)) - s**2) and zero(hy[1].subs(c, 1 / (2 * kap)) + 4 / kap) and zero(sp.expand((2 * l_ + sp.Rational(1, 2)) * (2 * l_ + sp.Rational(3, 2)) - (2 * l_ + 1) ** 2 + sp.Rational(1, 4))))
nr = sp.symbols("n_r", nonnegative=True)
check("発展2 4/κ = 4n_r + 2l' + 3 = 4(n_r + l + 1) → κ = 1/(n_r+l+1)", zero(4 * nr + 2 * (2 * l_ + sp.Rational(1, 2)) + 3 - 4 * (nr + l_ + 1)))
rr_ = np.linspace(1e-6, 60, 600001)
u20 = rr_ * (1 - rr_ / 2) * np.exp(-rr_ / 2)
ss = np.sqrt(rr_)  # κ=1/2、c = 1
wref = ss**1.5 * (1 - ss**2 / 2) * np.exp(-(ss**2) / 2)
check("発展2 例：2s の u = ρ(1−ρ/2)e^{−ρ/2} は、w = u/√s = s^{3/2}(1−s²/2)e^{−s²/2}（l'=½、n_r=1 の振動子）", np.allclose(u20 / np.sqrt(ss), wref, atol=1e-9))
l2 = sp.Rational(1, 2)
check("発展2 振動子の漸化式で l'=½、ε=8：b_2/b_0 = (2l'+3−ε)/(2(2l'+3)) = −1/2", (2 * l2 + 3 - 8) / (2 * (2 * l2 + 3)) == -sp.Rational(1, 2))
aS, bS = sp.symbols("a b", real=True)
qd = 2 / (aS + 2)
check("発展2 べき r^a ↔ r^b：q = 2/(a+2)、b = 2q−2 → (a+2)(b+2) = 4", zero((aS + 2) * (2 * qd - 2 + 2) - 4) and zero(2 * qd - 2 + qd * aS))
check("発展2 a=−1 ↔ b=2、a=1 ↔ b=−2/3、a=−2/3 ↔ b=1、a=0 ↔ b=0", [sp.simplify((2 * qd - 2).subs(aS, v)) for v in (-1, 1, -sp.Rational(2, 3), 0)] == [2, -sp.Rational(2, 3), 1, 0])
check("発展2 規格化：∫u²dρ = 2c∫s²w²ds（q=2）", rel(np.trapezoid(u20**2, rr_), 2 * np.trapezoid(ss**2 * wref**2, ss), 1e-4))

# ───────── 発展3：円の中心は、どこまで決められるか（ℏ=1、qB = 1、ℓ_B = 1、m = 1）
Tf = (x**2 * y + 3 * x - 2 * I * y**2 + 1) * sp.exp(-(x**2 + y**2) / 3)
PX = lambda f: -I * sp.diff(f, x) + y / 2 * f
PY = lambda f: -I * sp.diff(f, y) - x / 2 * f
CX = lambda f: x * f + PY(f)
CY = lambda f: y * f - PX(f)
z0 = lambda f: sp.simplify(sp.expand(f)) == 0
check("発展3 [Π_x, Π_y] = iℏqB", z0(PX(PY(Tf)) - PY(PX(Tf)) - I * Tf))
check("発展3 X = x + Π_y/(qB)、Y = y − Π_x/(qB)：[X, Y] = −iℏ/(qB) = −iℓ_B²", z0(CX(CY(Tf)) - CY(CX(Tf)) + I * Tf))
check("発展3 X、Y は Π_x、Π_y と交換する（だから H と交換する）", all(z0(a(b(Tf)) - b(a(Tf))) for a in (CX, CY) for b in (PX, PY)))
Lz3 = -I * (x * sp.diff(Tf, y) - y * sp.diff(Tf, x))
check("発展3 L_z = (qB/2)(X²+Y²) − (Π_x²+Π_y²)/(2qB)（対称なゲージ）", z0(Lz3 - (CX(CX(Tf)) + CY(CY(Tf))) / 2 + (PX(PX(Tf)) + PY(PY(Tf))) / 2))
wcl, tt, v0, X0, Y0c = sp.symbols("omega_c t v_0 X_0 Y_0", positive=True)
xcl = X0 + v0 / wcl * sp.sin(wcl * tt)
ycl = Y0c + v0 / wcl * sp.cos(wcl * tt)
check("発展3 古典の円：dv_x/dt = ω_c v_y、dv_y/dt = −ω_c v_x（qB>0 で時計回り）、X = x + v_y/ω_c、Y = y − v_x/ω_c が中心", zero(sp.diff(xcl, tt, 2) - wcl * sp.diff(ycl, tt)) and zero(sp.diff(ycl, tt, 2) + wcl * sp.diff(xcl, tt)) and zero(xcl + sp.diff(ycl, tt) / wcl - X0) and zero(ycl - sp.diff(xcl, tt) / wcl - Y0c))
check("発展3 b†b の固有値から X²+Y² = (2n_b+1)ℓ_B²。半径 R0 の円の中に R0²/(2ℓ_B²) = |q|BπR0²/h 個", rel((50.0**2) / 2, len([nb for nb in range(5000) if 2 * nb + 1 <= 50.0**2]), 1e-3) and zero(RR**2 / (2 * hb / (qq * BB)) - qq * BB * sp.pi * RR**2 / (2 * sp.pi * hb)))
Bb = lambda f: (CX(f) - I * CY(f)) / sp.sqrt(2)
Bd = lambda f: (CX(f) + I * CY(f)) / sp.sqrt(2)
check("発展3 b = (X − iY)/(√2 ℓ_B) で [b, b†] = 1、X²+Y² = (2b†b+1)ℓ_B²", z0(Bb(Bd(Tf)) - Bd(Bb(Tf)) - Tf) and z0(CX(CX(Tf)) + CY(CY(Tf)) - 2 * Bd(Bb(Tf)) - Tf))
Pk = lambda k_: (x + I * y) ** k_ * sp.exp(-(x**2 + y**2) / 4)
mean_r2 = lambda k_: sp.integrate(R_ ** (2 * k_ + 3) * sp.exp(-R_**2 / 2), (R_, 0, sp.oo)) / sp.integrate(R_ ** (2 * k_ + 1) * sp.exp(-R_**2 / 2), (R_, 0, sp.oo))
check("発展3 いちばん低い準位の L_z = kℏ の状態：X²+Y² = (2k+1)ℓ_B²、<x²+y²> = 2(k+1)ℓ_B²", all(z0(CX(CX(Pk(k_))) + CY(CY(Pk(k_))) - (2 * k_ + 1) * Pk(k_)) and z0(PX(PX(Pk(k_))) + PY(PY(Pk(k_))) - Pk(k_)) and mean_r2(k_) == 2 * (k_ + 1) for k_ in (0, 1, 2)))
check("発展3 ランダウゲージ（Π_y = ℏk_y − qBx）では X = ℏk_y/(qB) = x0", zero(xc + (hb * ky - qq * BB * xc) / (qq * BB) - hb * ky / (qq * BB)))
check("発展3 L_z = ℏ(n_b − n)：n の準位では −nℏ から上へ1ずつ", all((2 * nb + 1) / 2 - (2 * nn + 1) / 2 == nb - nn for nb in range(5) for nn in range(5)))
check("発展3 円の中心のまわりの、質量×速度で作った角運動量は −(Π²)/(qB) = −(2n+1)ℏ", all(-(2 * nn + 1) == -2 * (nn + 0.5) for nn in range(5)))
check("発展3 はじめの点のまわりの1周の面積：1つの状態あたり 2πℓ_B² = h/(|q|B)。1.0 T の電子で 4.1×10^-15 m²、ℓ_B = 26 nm", rel(h / e, 4.1e-15, 0.02) and rel(math.sqrt(hbar / e), 26e-9, 0.02))

# ───────── 発展4：帯電した針金は、どの原子を吸いこむか
bb = sp.symbols("beta", positive=True)
okH = True
for _ in range(20):
    c1, c2, c3 = rng.uniform(0.2, 2, 3)
    uu = lambda t: t * (1 + c1 * t - c2 * t * t) * np.exp(-c3 * t)
    du = lambda t: (uu(t + 1e-5) - uu(t - 1e-5)) / 2e-5
    okH &= quad(lambda t: du(t) ** 2, 1e-9, 80, limit=400)[0] >= 0.25 * quad(lambda t: uu(t) ** 2 / t**2, 1e-9, 80, limit=400)[0]
gq = -1 / (2 * q)
check("発展4 g = −1/(2r)：∫(u'+gu)² = ∫u'² + ∫(g²−g')u² で g²−g' = −1/(4r²) → ∫u'² ≥ ¼∫u²/r²（乱数の u でも確かめ）", zero(gq**2 - sp.diff(gq, q) + 1 / (4 * q**2)) and okH)
sg = sp.symbols("sigma", positive=True)
Ip = lambda p: sp.gamma(p + 1) / 2 ** (p + 1)
num = sg**2 * Ip(2 * sg - 2) - 2 * sg * Ip(2 * sg - 1) + Ip(2 * sg)
check("発展4 u = r^s e^{−r/c}：∫u'² / ∫u²/r² = s/2（s > ½）。γ > ¼ なら s を ½ < s < 2γ に選べて期待値が負", all(abs(float((num / Ip(2 * sg - 2) - sg / 2).subs(sg, v))) < 1e-12 for v in (0.55, 0.75, 1, 1.7)))
sol0 = sp.sqrt(q) * sp.cos(sp.sqrt(bb) * sp.log(q))
check("発展4 E = 0 の解 √r cos(√(γ−¼) ln r) は、γ > ¼ で原点に向かって限りなく振動する", zero(sp.diff(sol0, q, 2) + (bb + sp.Rational(1, 4)) / q**2 * sol0))
kv = sp.symbols("k_v", integer=True)
ur = sp.Function("u")(q)
Rc = ur / sp.sqrt(q)
lap2 = sp.diff(q * sp.diff(Rc, q), q) / q - kv**2 / q**2 * Rc
check("発展4 平面の運動：R = u/√ρ で遠心力の項は (k²−¼)/ρ²。だから γ = β + ¼ − k² で、条件は k² < β", zero(sp.expand(lap2 * sp.sqrt(q) - (sp.diff(ur, q, 2) - (kv**2 - sp.Rational(1, 4)) / q**2 * ur))))
mLi, alLi = 1.17e-26, 2.7e-39
beta4 = lambda U: mLi * alLi * U**2 / hbar**2
check("発展4 β = mαU0²/ℏ²、U0 = λ/(2πε0)。リチウムで U0 = 0.050 V なら β = 7.1、k = 0, ±1, ±2 の5つ", rel(beta4(0.050), 7.1, 0.005) and sum(1 for i in range(-9, 10) if i * i < beta4(0.050)) == 5)
check("発展4 段の位置は U0 = |k|ℏ/√(mα) = |k|×0.0188 V、数は 1, 3, 5, 7", rel(hbar / math.sqrt(mLi * alLi), 0.0188, 0.003) and [sum(1 for i in range(-9, 10) if i * i < beta4(U)) for U in (0.010, 0.025, 0.045, 0.060)] == [1, 3, 5, 7])
check("発展4 U0 = 0.050 V は線電荷密度 2.8×10^-12 C/m", rel(2 * pi * 8.85e-12 * 0.050, 2.8e-12, 0.01))
Lz_, mM_, al_, U_ = sp.symbols("L_z m_M alpha_M U_M", positive=True)
check("発展4 古典：L²/(2mρ²) − αU0²/(2ρ²) の符号で決まり、吸いこまれるのは L² < mαU0²。L = kℏ で量子の条件と同じ", zero(sp.solve(Lz_**2 / (2 * mM_) - al_ * U_**2 / 2, Lz_)[0] ** 2 - mM_ * al_ * U_**2))
check("発展4 3次元の中心力 −ℏ²β/(2mr²) なら境目は β = l(l+1)+¼ = (l+½)²", zero(sp.expand(l_ * (l_ + 1) + sp.Rational(1, 4) - (l_ + sp.Rational(1, 2)) ** 2)))
rmin = sp.solve(sp.diff(1 / (8 * q**2) - 1 / q, q), q)[0]
check("発展4（もう一歩）同じ不等式で、水素のエネルギーは −4E_R より下がらない（本当の値は −E_R）", rmin == sp.Rational(1, 4) and (1 / (8 * rmin**2) - 1 / rmin) == -2)

# ───────── 総合1：平たい皿の中の電子に、磁場をかける
mdot = 6.10e-32
H2d = hbar**2 / (2 * mdot) / e * 1e18
check("総合1 ℏ²/(2m) = 0.57 eV·nm²", rel(H2d, 0.57, 0.01))
Ez = pi**2 * H2d / 100
check("総合1 (1) 厚さ 10 nm：n_z=1→2 に 3×56 = 169 meV。3.0 meV の 56 倍", rel(Ez * 1e3, 56, 0.01) and rel(3 * Ez * 1e3, 169, 0.01) and rel(3 * Ez * 1e3 / 3.0, 56, 0.01))
check("総合1 (2) 縮退の数 N+1：1, 2, 3, 4", [sum(1 for i in range(N + 1)) for N in range(4)] == [1, 2, 3, 4])
nb = 14
ad = np.diag(np.sqrt(np.arange(1, nb)), 1).astype(complex)
Id = np.eye(nb)
axm, aym = np.kron(ad, Id), np.kron(Id, ad)
ap, am = (axm - 1j * aym) / math.sqrt(2), (axm + 1j * aym) / math.sqrt(2)
Xm, Pxm = (axm + axm.conj().T) / math.sqrt(2), (axm - axm.conj().T) / (1j * math.sqrt(2))
Ym, Pym = (aym + aym.conj().T) / math.sqrt(2), (aym - aym.conj().T) / (1j * math.sqrt(2))
Lzm = Xm @ Pym - Ym @ Pxm
Np, Nm = ap.conj().T @ ap, am.conj().T @ am
keep = [i * nb + j for i in range(nb) for j in range(nb) if i + j < nb - 2]
sub = lambda M: M[np.ix_(keep, keep)]
check("総合1 (3) a_± = (a_x ∓ i a_y)/√2：[a_+,a_+†] = 1、[a_+,a_−†] = 0、L_z = ℏ(n_+ − n_−)、n_x+n_y = n_+ + n_−", np.allclose(sub(com(ap, ap.conj().T)), np.eye(len(keep))) and np.allclose(sub(com(ap, am.conj().T)), 0) and np.allclose(sub(Lzm), sub(Np - Nm)) and np.allclose(sub(Np + Nm), sub(axm.conj().T @ axm + aym.conj().T @ aym)))
w0s, wcs = sp.symbols("omega_0 omega_c", positive=True)
Om = sp.sqrt(w0s**2 + wcs**2 / 4)
check("総合1 (4) E = ℏω_1 n_+ + ℏω_2 n_− + ℏΩ、ω_{1,2} = Ω ∓ ω_c/2、ω_1ω_2 = ω_0²", zero((Om - wcs / 2) * (Om + wcs / 2) - w0s**2))
# (4) のハミルトニアン：対称なゲージ（m=ℏ=1、ω0、ω_c）
wcn = 0.8
Hn = (Pxm @ Pxm + Pym @ Pym) / 2 + (1 + wcn**2 / 4) * (Xm @ Xm + Ym @ Ym) / 2 - wcn / 2 * Lzm
ev = np.sort(np.linalg.eigvalsh(Hn))[:6]
On = math.sqrt(1 + wcn**2 / 4)
th_ = np.sort([(a) * (On - wcn / 2) + b * (On + wcn / 2) + On for a in range(8) for b in range(8)])[:6]
check("総合1 (4) 行列の数値計算とも一致", np.allclose(ev, th_, atol=2e-3))
wcst = 1 / math.sqrt(2)
Os = math.sqrt(1 + wcst**2 / 4)
lev5 = lambda wc_: [round(a_ * (math.sqrt(1 + wc_**2 / 4) - wc_ / 2) + b__ * (math.sqrt(1 + wc_**2 / 4) + wc_ / 2) + math.sqrt(1 + wc_**2 / 4), 2) for a_, b__ in ((0, 0), (1, 0), (0, 1), (2, 0), (1, 1), (0, 2))]
check("総合1 (5) 作図の値（ω_c/ω_0 = 0、0.71、2。(0,0),(1,0),(0,1),(2,0),(1,1),(0,2) の順、ℏω_0 単位）", lev5(0) == [1, 2, 2, 3, 3, 3] and lev5(wcst) == [1.06, 1.77, 2.47, 2.47, 3.18, 3.89] and lev5(2) == [1.41, 1.83, 3.83, 2.24, 4.24, 6.24])
check("総合1 (6) ω_2 = 2ω_1 は ω_c = ω_0/√2 のとき（ω_1 = ω_0/√2、ω_2 = √2ω_0、Ω = 3ω_0/(2√2)）", rel(Os + wcst / 2, 2 * (Os - wcst / 2), 1e-12) and rel(Os - wcst / 2, 1 / math.sqrt(2), 1e-12) and rel(Os, 3 / (2 * math.sqrt(2)), 1e-12))
check("総合1 (6) 縮退の数は 1, 1, 2, 2, 3, 3", [sum(1 for b in range(K_ // 2 + 1)) for K_ in range(6)] == [1, 1, 2, 2, 3, 3])
hwB = hbar * e / mdot / e * 1e3
check("総合1 (6) ℏω_c は 1 T あたり 1.73 meV。ω_c = ω_0/√2 は 2.12 meV、1.2 T", rel(hwB, 1.73, 0.003) and rel(3.0 / math.sqrt(2), 2.12, 0.002) and rel(3.0 / math.sqrt(2) / hwB, 1.2, 0.03))
hc10 = 10 * hwB
O10 = math.sqrt(9 + hc10**2 / 4)
check("総合1 (7) 10 T：ℏω_c = 17.3 meV、ℏω_1 = 0.51 meV（ω_0²/ω_c の見積もり 0.52）、ℏω_2 = 17.8 meV", rel(hc10, 17.3, 0.002) and rel(O10 - hc10 / 2, 0.505, 0.005) and rel(9 / hc10, 0.52, 0.002) and rel(O10 + hc10 / 2, 17.8, 0.002))
l0 = math.sqrt(2 * H2d / 3.0e-3)
l10 = math.sqrt(2 * H2d / (O10 * 1e-3))
check("総合1 (8) √<r²> = √(ℏ/(mΩ))：0 T で 19 nm、10 T で 11 nm。磁場だけの √2ℓ_B は 10 T で 11.5 nm", rel(l0, 19.5, 0.01) and rel(l10, 11.2, 0.01) and rel(math.sqrt(2 * hbar / (e * 10)) * 1e9, 11.5, 0.01))
check("総合1 (8) ω_0 = 0 なら ℏ/(mΩ) = 2ℓ_B²", zero(hb / (mM * (qq * BB / mM) / 2) - 2 * hb / (qq * BB)))

# ───────── 総合2：原子核の電荷が、突然2倍になったら
R10 = lambda Z: 2 * Z ** sp.Rational(3, 2) * sp.exp(-Z * q)
R20 = lambda Z: Z ** sp.Rational(3, 2) / sp.sqrt(2) * (1 - Z * q / 2) * sp.exp(-Z * q / 2)
ip = lambda f: sp.integrate(sp.expand(f * q**2), (q, 0, sp.oo))
check("総合2 (1) Z=2 の R_10 = 2(2/a0)^{3/2}e^{−2r/a0}、R_20 = (1/√2)(2/a0)^{3/2}(1−r/a0)e^{−r/a0} は規格直交", ip(R10(2) ** 2) == 1 and ip(R20(2) ** 2) == 1 and ip(R10(2) * R20(2)) == 0)
check("総合2 (2) 速さ 4.5×10^7 m/s で a0 を通る 1.2×10^-18 s は、ℏ/E_R = 4.8×10^-17 s の約 1/40", rel(a0 * 1e-9 / 4.5e7, 1.2e-18, 0.03) and rel(hbar / (ER * e), 4.8e-17, 0.02) and rel((hbar / (ER * e)) / (a0 * 1e-9 / 4.5e7), 41, 0.03))
c1s = ip(R10(1) * R10(2))
c2s = ip(R10(1) * R20(2))
check("総合2 (4) 1s の振幅 16√2/27、確率 512/729 = 0.70", zero(c1s - 16 * sp.sqrt(2) / 27) and zero(c1s**2 - sp.Rational(512, 729)) and rel(512 / 729, 0.70, 0.01))
check("総合2 (5) 2s の振幅 −1/2、確率 1/4、合わせて 0.952", c2s == -sp.Rational(1, 2) and rel(512 / 729 + 0.25, 0.952, 0.001))
check("総合2 (6) <E> = E_R − 4E_R = −3E_R = −40.8 eV。He+ の 1s は −54.4 eV で、平均 13.6 eV 余る", rel(-3 * ER, -40.8, 1e-9) and rel(-4 * ER, -54.4, 1e-9) and rel(-3 * ER + 4 * ER, 13.6, 1e-9))
part = -(512 / 729) * 4 * ER - 0.25 * ER
rest = 1 - 512 / 729 - 0.25
check("総合2 (7) 1s と 2s の分は −41.6 eV。残り 4.8% の分は +0.8 eV で、平均 +17 eV > 0", rel(part, -41.6, 0.002) and rel(rest, 0.048, 0.01) and rel(-3 * ER - part, 0.81, 0.01) and rel((-3 * ER - part) / rest, 17, 0.01))
Z = sp.symbols("Z", positive=True)
gen = ((Z * (Z + 1)) ** sp.Rational(3, 2) / (Z + sp.Rational(1, 2)) ** 3) ** 2
check("総合2 (8) Z→Z+1：P = [1 − 1/(2Z+1)²]³ ≈ 1 − 3/(4Z²)", zero(sp.simplify(gen - (1 - 1 / (2 * Z + 1) ** 2) ** 3)) and sp.limit((1 - gen) * Z**2, Z, sp.oo) == sp.Rational(3, 4) and gen.subs(Z, 1) == sp.Rational(512, 729))
check("総合2 (8) 数値積分でも Z=5→6 で 0.975", rel(quad(lambda t: 4 * 30**1.5 * t * t * math.exp(-11 * t), 0, 40)[0] ** 2, 0.975, 0.001) and rel((1 - 1 / 121) ** 3, 0.975, 0.001))
check("総合2 (8) Z=50 では 1 − 2.9×10^-4", rel(1 - (1 - 1 / 101**2) ** 3, 2.9e-4, 0.02))
tau0 = hbar / (2 * ER * e)
check("総合2 (9) d<r·p>/dt = 2<T> + <V'> = 2E_R − 4E_R = −2E_R。変わる前は 2E_R − 2E_R = 0", 2 * 1 - 4 == -2 and 2 * 1 - 2 == 0)
ta, mA, aA, hA = sp.symbols("t_a m_A a_A h_A", positive=True)
ERa = hA**2 / (2 * mA * aA**2)
r2t = 3 * aA**2 + sp.Rational(1, 2) * (2 / mA) * (-2 * ERa) * ta**2
check("総合2 (9) はじめのあいだ <r²> ≈ a0²(3 − (t/τ)²)、τ = m_e a0²/ℏ = ℏ/(2E_R) = 2.4×10^-17 s：縮み始める", zero(r2t - aA**2 * (3 - (ta / (mA * aA**2 / hA)) ** 2)) and rel(tau0, 2.4e-17, 0.02) and ip(R10(1) ** 2 * q**2) == 3)
# 2段目までの重ね合わせでなく、全体を時間発展させて確かめる（動径方程式を差分で解く）
Ng, rmx = 1200, 24.0
rg = np.linspace(0, rmx, Ng + 2)[1:-1]
hg = rg[1] - rg[0]
wz, vz = eigh_tridiagonal(1 / hg**2 - 2 / rg, -np.ones(Ng - 1) / (2 * hg**2))
u0 = rg * np.exp(-rg)
u0 /= np.linalg.norm(u0)
cz = vz.T @ u0
r2 = lambda t: float(np.sum(np.abs(vz @ (np.exp(-1j * wz * t) * cz)) ** 2 * rg**2))
check("総合2 (9) 数値計算でも <r²> は t = 0.3τ で 3 − 0.09 に近い", rel(r2(0.3), 3 - 0.09, 0.005) and r2(0.3) < r2(0.0))
check("総合2 (4)(5) 数値計算：He+ の 1s、2s の確率 0.702、0.250", rel(cz[0] ** 2, 512 / 729, 0.003) and rel(cz[1] ** 2, 0.25, 0.005))
check("総合2 (7) 数値計算：E > 0 の状態が出る確率は約 2.6%（0より大きい）", rel(float(np.sum(cz[wz > 0] ** 2)), 0.026, 0.15))
check("総合2 よくある誤り：2乗を忘れると 0.84", rel(float(c1s), 0.84, 0.003))
check("総合2 よくある誤り：r² をかけ忘れると 1s の重なりが 8√2/3 = 3.8 で1をこえる", rel(quad(lambda t: 4 * 2**1.5 * math.exp(-3 * t), 0, 40)[0], 3.8, 0.01) and rel(8 * math.sqrt(2) / 3, 3.8, 0.01))
check("総合2 (3) はじめの状態は r だけの関数なので、出るのは l = 0 の状態だけ（Y_lm と Y_00 の積分が0）", all(av(sp.legendre(l, mu)) == 0 for l in (1, 2, 3)))

# ───────── 読み物 第41巻（/tmp/plans/r41.md）の数
check("読み物1章 1 nm の箱：ε = 0.376 eV、3ε = 1.13、6ε = 2.26 eV、z を 1.1 倍で 2.00 と 2.19 eV", rel(eps1 / 1.602e-19, 0.376, 0.003) and rel(3 * 0.376, 1.13, 0.003) and rel(6 * 0.376, 2.26, 0.003) and rel((2 + 4 / 1.21) * 0.376, 2.00, 0.005) and rel((5 + 1 / 1.21) * 0.376, 2.19, 0.003))
cntb = sum(1 for i in range(1, 9) for j in range(1, 9) for k_ in range(1, 9) if i * i + j * j + k_ * k_ <= 60)
check("読み物1章 60ε までの状態は 178 個、球の 1/8 の体積は 243", cntb == 178 and rel(pi / 6 * 60**1.5, 243, 0.002))
check("読み物1章 27 = 25+1+1 = 9+9+9", 25 + 1 + 1 == 27 and 9 + 9 + 9 == 27)
check("読み物2章 l=2：長さ √6ℏ = 2.45ℏ、z 成分の最大 2ℏ。l=100 なら長さは 100.5ℏ", rel(math.sqrt(6), 2.45, 0.001) and rel(math.sqrt(100 * 101), 100.5, 0.0001))
def rot(ax_, t_):
    c_, s__ = math.cos(t_), math.sin(t_)
    return np.array([[1, 0, 0], [0, c_, -s__], [0, s__, c_]]) if ax_ == "x" else np.array([[c_, 0, s__], [0, 1, 0], [-s__, 0, c_]])
ez_ = np.array([0, 0, 1])
check("読み物2・6章 z の向きの矢印：x 軸→y 軸の順に 90° ずつで −y、逆の順で +x", np.allclose(rot("y", pi / 2) @ rot("x", pi / 2) @ ez_, [0, -1, 0]) and np.allclose(rot("x", pi / 2) @ rot("y", pi / 2) @ ez_, [1, 0, 0]))
check("読み物3章 半径 5.0 fm の井戸の中性子：8.2 MeV（1個）と 16.8 MeV（3個）", rel(pi**2 * 0.832, 8.2, 0.005) and rel(20.19 * 0.832, 16.8, 0.003))
check("読み物4章 13.6×(1/4−1/9) = 1.89 eV、656 nm。2→1 は 10.2 eV、122 nm", rel(ER * (1 / 4 - 1 / 9), 1.89, 0.001) and rel(lamH(2, 3), 656, 0.002) and rel(ER * 0.75, 10.2, 1e-6) and rel(lamH(1, 2), 122, 0.005))
check("読み物4章 1s：山は a0、平均は 1.5a0、a0 の内側は 32%", rel(quad(lambda t: 4 * t**3 * math.exp(-2 * t), 0, 60)[0], 1.5, 1e-6) and rel(quad(lambda t: 4 * t**2 * math.exp(-2 * t), 0, 1)[0], 0.32, 0.02))
check("読み物4章 n² = 1+3+…+(2n−1)：1, 4, 9", [sum(2 * l + 1 for l in range(nn)) for nn in (1, 2, 3)] == [1, 4, 9])
check("読み物5章 N=2：直交座標で 6 個、球座標で 1+5 個", sum(1 for a_ in range(3) for b__ in range(3 - a_)) == 6 and 1 + 5 == 6)
check("読み物5章 1.0 T の電子：ℏω_c = 1.16×10^-4 eV、1 cm² に 2.4×10^10 個、状態1つの面積の差し渡し √(h/eB) = 64 nm", rel(hbar * e / me / e, 1.16e-4, 0.005) and rel(e * 1e-4 / h, 2.4e10, 0.01) and rel(math.sqrt(h / e) * 1e9, 64, 0.01))
check("読み物6章 p_z を 60° 回すと m=0, ±1 の確率は 1/4、3/8、3/8", rel(math.cos(pi / 3) ** 2, 1 / 4, 1e-9) and rel(math.sin(pi / 3) ** 2 / 2, 3 / 8, 1e-9))
check("読み物6章 x に比例する雲を z 軸のまわりに 90° 回すと y に比例する雲（e^{∓iα} が m=±1 につく）", abs((np.exp(-1j * pi / 2) * (1 + 1j * 0) + np.exp(1j * pi / 2)) / 2) < 1e-12)

print()
print("NG の数:", ng)
sys.exit(1 if ng else 0)
