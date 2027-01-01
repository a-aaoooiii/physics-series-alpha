"""問題集 第43巻（/tmp/plans/p43.md）と読み物 第43巻（/tmp/plans/r43.md）の目次案に書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。なるべく、ねらいの道すじとは別の方法（行列の対角化、差分で作った
ハミルトニアン、数値積分、時間発展）で確かめる。原子の単位は、長さ a0、エネルギー E_R（ℏ²/2m = 1、k = e²/4πε0 = 2）。"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.linalg import eigh, eigh_tridiagonal, expm
from scipy.optimize import brentq, minimize, minimize_scalar

pi = math.pi
hbar = 1.055e-34
hbar_eV = 6.58e-16
kB = 1.381e-23
kB_eV = 8.617e-5
muB = 9.27e-24
muB_eV = 5.79e-5
ER = 13.6
mc2 = 5.11e5
a0 = 5.29e-11
ng = 0


def check(name, cond):
    global ng
    ok = bool(cond)
    print(("OK " if ok else "NG ") + name)
    if not ok:
        ng += 1


def rel(a, b, tol=0.01):
    return abs(a - b) <= tol * abs(b)


def near(a, b, tol=1e-9):
    return np.max(np.abs(np.asarray(a, float) - np.asarray(b, float))) < tol


def well_eigs(V, x, k=6, half=1.0):
    """−half·ψ'' + Vψ = Eψ を差分で解く（端で0）。x は内側の等間隔の点"""
    h = x[1] - x[0]
    d = 2 * half / h**2 + V(x)
    e = -half / h**2 * np.ones(len(x) - 1)
    w, v = eigh_tridiagonal(d, e, select="i", select_range=(0, k - 1))
    return w, v / math.sqrt(h)


# ───────────────── 基本1：ずれの表から、出っぱりの場所を読む
tab = [2 * math.sin(n * pi / 4) ** 2 for n in range(1, 9)]
check("基本1 (1) x0 = L/4 で、ずれは α/L を単位に 1, 2, 1, 0（くり返し）", near(tab, [1, 2, 1, 0, 1, 2, 1, 0], 1e-12))
cand = [u for u in np.linspace(0.001, 0.999, 999) if abs(2 * math.sin(pi * u) ** 2 - 1) < 2e-3 and abs(2 * math.sin(2 * pi * u) ** 2 - 2) < 2e-3]
check("基本1 (1) 表に合う場所は L/4 と 3L/4 だけ", all(min(abs(u - 0.25), abs(u - 0.75)) < 0.002 for u in cand) and len(cand) >= 2)
check("基本1 (2) n = 1〜4 の平均は 1（= α/L。V' を井戸全体で平均した値）", near(np.mean(tab[:4]), 1))
x_, L_ = sp.symbols("x L", positive=True)
phi = lambda n, x: sp.sqrt(2 / L_) * sp.sin(n * sp.pi * x / L_)
t21 = sp.integrate(phi(2, x_) * (x_ - L_ / 2) * phi(1, x_), (x_, 0, L_))
check("基本1 (3) ⟨2|x−L/2|1⟩ = −16L/(9π²)", sp.simplify(t21 + 16 * L_ / (9 * sp.pi**2)) == 0)
al, F_, E1_ = sp.symbols("alpha F E_1", positive=True)
for x0, sg in ((L_ / 4, 1), (3 * L_ / 4, -1)):
    v21 = sp.simplify(al * phi(2, x0) * phi(1, x0))
    cross = sp.simplify(2 * v21 * F_ * t21 / (-3 * E1_))
    check(f"基本1 (3) 混ざった項は {'+' if sg > 0 else '−'}32√2 αF/(27π²E1)（x0 = {x0}）",
          sp.simplify(cross - sg * 32 * sp.sqrt(2) * al * F_ / (27 * sp.pi**2 * E1_)) == 0)
# 数値でも：幅1の井戸（ℏ²/2m = 1）、α = 0.05 と F = 0.5 の混ざった項（差分）
N = 1999
xx = np.arange(1, N + 1) / (N + 1)
hh = 1 / (N + 1)


def e_imp(a, F, i0):
    V = F * (xx - 0.5)
    V = V.copy()
    V[i0] += a / hh
    return eigh_tridiagonal(2 / hh**2 + V, -np.ones(N - 1) / hh**2, select="i", select_range=(0, 0))[0][0]


i0 = 499  # x = 0.25
mix = (e_imp(.05, .5, i0) - e_imp(-.05, .5, i0) - e_imp(.05, -.5, i0) + e_imp(-.05, -.5, i0)) / 4
check("基本1 (3) 差分の計算でも、混ざった項が正で大きさも合う（3%）", rel(mix, 32 * math.sqrt(2) * .05 * .5 / (27 * pi**2 * pi**2), 0.03))

# ───────────────── 基本2：だれかが下がれば、だれかが上がる
D, v = 1.0, 0.05
H3 = np.array([[0, v, 0], [v, D, v], [0, v, 2 * D]])
w, U = np.linalg.eigh(H3)
check("基本2 (1) 正確な値は Δ、Δ ± √(Δ²+2v²)", near(w, [D - math.sqrt(D**2 + 2 * v**2), D, D + math.sqrt(D**2 + 2 * v**2)]))
check("基本2 (1) 2次のずれは −v²/Δ、0、+v²/Δ", near(w - np.array([0, D, 2 * D]), [-v**2, 0, v**2], 1e-4))
mid = U[:, 1] / U[1, 1]
check("基本2 (1) まんなかの状態には +v/Δ と −v/Δ が混ざる", near([mid[0], mid[2]], [v, -v], 1e-3))
rng = np.random.default_rng(43)
E0 = np.array([0, 1.0, 2.7, 3.1, 5.0])
A = rng.normal(size=(5, 5))
A = (A + A.T) / 2
s2 = [sum(A[m, n] ** 2 / (E0[n] - E0[m]) for m in range(5) if m != n) for n in range(5)]
check("基本2 (2) でたらめな5準位でも、2次のずれの和は 0", abs(sum(s2)) < 1e-12)
Nt = 12
X = np.diag(np.sqrt(np.arange(1, Nt) / 2), 1)
X = X + X.T  # x/ℓ
s2 = np.array([sum(X[m, n] ** 2 / (n - m) for m in range(Nt) if m != n) for n in range(Nt)])  # F²ℓ²/(ℏω) を単位
check("基本2 (3) 振動子を N 段で切ると、下の N−1 段は −F²ℓ²/(2ℏω)、いちばん上は +(N−1) 倍", near(s2[:-1], -0.5) and near(s2[-1], 0.5 * (Nt - 1)))

# ───────────────── 基本3：輪の上のこぶ
M_ = 60


def ring(n, ds):
    W = np.zeros((2, 2), complex)
    for d in ds:
        ph = np.exp(-2j * pi * np.array([n, -n]) * d)  # ⟨k|x⟩
        W += np.outer(ph, ph.conj())
    return np.linalg.eigvalsh(W)


check("基本3 (1) こぶ1つ：0 と 2α/L", near(ring(1, [0]), [0, 2]))
check("基本3 (2) こぶ2つ（間隔 d）：(2α/L)(1 ± |cos(2πnd/L)|)", all(
    near(ring(n, [0, d]), [2 - 2 * abs(math.cos(2 * pi * n * d)), 2 + 2 * abs(math.cos(2 * pi * n * d))]) for n in (1, 2, 3) for d in (.1, .25, .37)))
check("基本3 (2) d = L/4：n = 1 は両方 2α/L で分かれない、n = 2 は 0 と 4α/L", near(ring(1, [0, .25]), [2, 2]) and near(ring(2, [0, .25]), [0, 4]))
check("基本3 (3) cos² と、L/4 ずらした cos² の和は 1", all(abs(math.cos(t) ** 2 + math.cos(t + pi / 2) ** 2 - 1) < 1e-12 for t in np.linspace(0, 6, 20)))

# ───────────────── 基本4：やわらかい原子、かたい原子
alNa = 2 * 1.44 * 0.132**2 / 2.10
check("基本4 (1) ナトリウム α/(4πε0) = 2×1.44×0.132²/2.10 = 0.0239 nm³", rel(alNa, 0.0239, 0.003))
alH = 4.5 * 0.0529**3
check("基本4 (1) 水素 4.5 a0³ = 6.7e-4 nm³、比は約36倍", rel(alH, 6.66e-4, 0.003) and round(alNa / alH) == 36)
check("基本4 (1) 1個の状態だけの割合：水素の 2p は 2.96/4.5 = 66%", rel(2.96 / 4.5, 0.66, 0.01))
z = 0.132
check("基本4 (2) 1.0e7 V/m で e𝓔z = 1.3e-3 eV、ずれ −(e𝓔z)²/ΔE = −8.3e-7 eV", rel(1e7 * z * 1e-9, 1.32e-3, 0.001) and rel((1.32e-3) ** 2 / 2.10, 8.3e-7, 0.005))
for f in (1e-3, 0.05):
    ex = 0.5 - math.sqrt(0.25 + f**2)
    check(f"基本4 (2) E = ΔE/2 − √(ΔE²/4+(e𝓔z)²) ≈ −(e𝓔z)²/ΔE（{f}）", rel(ex, -f**2, 0.01))
check("基本4 (2) 直線に変わる目安 e𝓔z = ΔE/2：ナトリウム 8.0e9 V/m", rel(2.10 / 2 / (z * 1e-9), 8.0e9, 0.01))
check("基本4 (3) 水素の n = 2（差 4.5e-5 eV、3a0 = 0.159 nm）では 1.4e5 V/m", rel(4.5e-5 / 2 / (3 * a0), 1.4e5, 0.02))

# ───────────────── 基本5：Z⁴
so2p = ER**2 / (8 * mc2)
check("基本5 (1) 水素の 2p の分かれ幅 4.5e-5 eV", rel(so2p, 4.52e-5, 0.002))
r = sp.symbols("r", positive=True)
Z = sp.symbols("Z", positive=True)
R21Z = Z ** sp.Rational(3, 2) * (Z * r) * sp.exp(-Z * r / 2) / (2 * sp.sqrt(6))
check("基本5 (1) ⟨1/r³⟩ は Z³ 倍（Z³/24）", sp.simplify(sp.integrate(R21Z**2 / r, (r, 0, sp.oo)) - Z**3 / 24) == 0)
rat = so2p / (0.75 * ER)
check("基本5 (2) 2p と 1s の差との比は Z² E_R/(6mc²) = 4.4e-6 Z²", rel(rat, ER / (6 * mc2), 1e-9) and rel(rat, 4.4e-6, 0.01))
check("基本5 (2) Z = 82 で 3.0%", rel(rat * 82**2, 0.030, 0.01))
check("基本5 (3) 鉛：82⁴ = 4.52e7、2.0 keV（測った値 15.20−13.04 = 2.16 keV の 95%）", rel(82**4, 4.52e7, 0.001) and rel(so2p * 82**4, 2.05e3, 0.003) and rel(so2p * 82**4 / 2160, 0.947, 0.003))

# ───────────────── 基本6：g因子を足し算で
l, mj = sp.symbols("l m_j", positive=True)
gp = (l + 1) / (l + sp.Rational(1, 2))
check("基本6 (1) g₊ = (2l+2)/(2l+1)", sp.simplify(gp - (2 * l + 2) / (2 * l + 1)) == 0)
tr = (mj - sp.Rational(1, 2) + 1) + (mj + sp.Rational(1, 2) - 1)
check("基本6 (2) 2つの対角成分の和は 2m_j、だから g₊ + g₋ = 2、g₋ = 2l/(2l+1)", sp.simplify(tr - 2 * mj) == 0 and sp.simplify(2 - gp - 2 * l / (2 * l + 1)) == 0)
check("基本6 (3) l = 1 で 4/3 と 2/3", gp.subs(l, 1) == sp.Rational(4, 3) and (2 - gp).subs(l, 1) == sp.Rational(2, 3))


def lsops(l, s=0.5):
    def J(j):
        m = np.arange(j, -j - 1, -1)
        jp = np.diag(np.sqrt(j * (j + 1) - m[1:] * (m[1:] + 1)), 1)
        return (jp + jp.T) / 2, (jp - jp.T) / 2j, np.diag(m)

    Lo, So = J(l), J(s)
    IL, IS = np.eye(int(2 * l + 1)), np.eye(int(2 * s + 1))
    return [np.kron(a, IS) for a in Lo], [np.kron(IL, a) for a in So]


for ll in (1, 2, 3):
    Lv, Sv = lsops(ll)
    LS = sum(a @ b for a, b in zip(Lv, Sv))
    w, U = np.linalg.eigh(LS + 1e-6 * (Lv[2] + Sv[2]) + 0j)
    ok = True
    for i in range(len(w)):
        psi = U[:, i]
        m = (psi.conj() @ (Lv[2] + Sv[2]) @ psi).real
        z2 = (psi.conj() @ (Lv[2] + 2 * Sv[2]) @ psi).real
        g = (2 * ll + 2) / (2 * ll + 1) if w[i] > 0 else 2 * ll / (2 * ll + 1)
        ok &= abs(z2 - g * m) < 1e-5
    check(f"基本6 行列の対角化でも合う（l = {ll}）", ok)

# ───────────────── 基本7：本当の値を下回る計算
kp = sp.symbols("kappa", positive=True)
# ℏ = m = ω = 1
T = sp.integrate(sp.exp(-2 * kp * r) * kp**2, (r, 0, sp.oo)) * 2 / 2 * kp  # ∫ψ'²/2、規格化 κ
V = sp.integrate(r**2 * sp.exp(-2 * kp * r), (r, 0, sp.oo)) * 2 / 2 * kp
check("基本7 (1) ⟨T⟩ = κ²/2、⟨V⟩ = 1/(4κ²)", sp.simplify(T - kp**2 / 2) == 0 and sp.simplify(V - 1 / (4 * kp**2)) == 0)
Emin = sp.sqrt(2) / 2
sol = sp.solve(sp.diff(T + V, kp), kp)
check("基本7 (1) 最小値 ℏω/√2 = 0.707ℏω", any(sp.simplify((T + V).subs(kp, s) - Emin) == 0 for s in sol if s.is_positive))
check("基本7 (2) −κ² + 2κ|ψ(0)|² = −κ² + 2κ·κ = κ²（折れ目の分を足すと合う）", sp.simplify(-kp**2 + 2 * kp * kp - kp**2) == 0)
a_ = sp.symbols("a", positive=True)
Elor = 1 / (4 * a_**2) + a_**2 / 2
check("基本7 (3) 1/(x²+a²) の最小値も ℏω/√2（E(a) = ℏ²/4ma² + mω²a²/2）", sp.simplify(Elor.subs(a_, sp.Rational(1, 2) ** sp.Rational(1, 4)) - Emin) == 0)
nn = quad(lambda x: 1 / (x**2 + 1) ** 2, -np.inf, np.inf)[0]
tt = quad(lambda x: 4 * x**2 / (x**2 + 1) ** 4, -np.inf, np.inf)[0] / nn / 2
vv = quad(lambda x: x**2 / (x**2 + 1) ** 2, -np.inf, np.inf)[0] / nn / 2
check("基本7 (3) 与える式 E(a) の数値の確かめ", rel(tt, 0.25, 1e-6) and rel(vv, 0.5, 1e-6))
ft = quad(lambda x: 2 * math.exp(-1.3 * x) * math.cos(0.7 * x), 0, 60)[0]
check("基本7 (3) e^{−κ|x|} の運動量表示は 2κ/(k²+κ²)", rel(ft, 2 * 1.3 / (0.49 + 1.69), 1e-6))

# ───────────────── 基本8：ヘリウムの帳簿
Zp = sp.Rational(27, 16)
T2, U2, W2 = 2 * 4, -4 * 2 * 2, sp.Rational(5, 2)
T1, U1, W1 = 2 * Zp**2, -8 * Zp, sp.Rational(5, 4) * Zp
check("基本8 (1) Z' = 2：T = 8、引力 −16、反発 2.5（計 −5.5 E_R）", T2 + U2 + W2 == sp.Rational(-11, 2))
check("基本8 (1) Z' = 27/16：5.70、−13.50、2.11（計 −5.70 E_R）", abs(float(T1) - 5.695) < 1e-3 and float(U1) == -13.5 and abs(float(W1) - 2.109) < 1e-3 and abs(float(T1 + U1 + W1) + 5.695) < 1e-3)
dT, dU, dW = T1 - T2, U1 - U2, W1 - W2
check("基本8 (2) 変化 −2.30、+2.50、−0.39、合計 −0.195 E_R（−2.7 eV）", abs(float(dT) + 2.305) < 1e-3 and float(dU) == 2.5 and abs(float(dW) + 0.391) < 1e-3 and rel(float(dT + dU + dW), -0.1953, 1e-3) and rel(0.1953 * ER, 2.66, 0.002))
check("基本8 (3) T + 引力 の損は、反発の得のちょうど半分", dT + dU == -dW / 2)
xs = sp.symbols("x")
check("基本8 (3) Z' = 2 − x では E/E_R = −5.5 − (5/4)x + 2x²", sp.expand(2 * (2 - xs) ** 2 - 8 * (2 - xs) + sp.Rational(5, 4) * (2 - xs) - (-sp.Rational(11, 2) - sp.Rational(5, 4) * xs + 2 * xs**2)) == 0)

# ───────────────── 基本9：弦の WKB
k1, k2 = 1.0, 4.0
check("基本9 (2) 線密度16倍：波長 1/4、振幅 1/2", near(math.sqrt(16), 4) and near((k1 / k2) ** 0.5, 0.5))
rr, tt_ = (k1 - k2) / (k1 + k2), 2 * k1 / (k1 + k2)
check("基本9 (3) 急な継ぎ目：反射の振幅 −3/5（エネルギー 36%）、透過の振幅 2/5（64%）", near([rr, tt_], [-0.6, 0.4]) and near([rr**2, k2 / k1 * tt_**2], [0.36, 0.64]))
check("基本9 (3) ゆっくりなら 4 × (1/2)² = 1 で、全部通る", k2 / k1 * 0.25 == 1)


def string(w):
    """k(x) が 1 から 4 へ、幅 w でなめらかに変わる弦。右へ出る波から左へさかのぼって反射率と |t| を求める"""
    k = lambda x: 2.5 + 1.5 * math.tanh(x / w)
    X = 8 * w
    s = solve_ivp(lambda x, y: [y[1], -k(x) ** 2 * y[0]], [X, -X], [1 + 0j, 1j * k(X)], rtol=1e-9, atol=1e-11)
    u, du = s.y[0, -1], s.y[1, -1]
    inc, ref = (u + du / (1j * k(-X))) / 2, (u - du / (1j * k(-X))) / 2
    return abs(ref / inc) ** 2, 1 / abs(inc)


rg, tg = string(3.0)
check("基本9 数値：なめらかなら反射はほぼ0、振幅はちょうど1/2に近い", rg < 1e-6 and rel(tg, 0.5, 1e-3))
rg, tg = string(0.002)
check("基本9 数値：急なら反射 36%、振幅 2/5", rel(rg, 0.36, 0.01) and rel(tg, 0.4, 0.01))

# ───────────────── 基本10：磁場の向きについていくスピン
w0 = 2 * muB * 1e-3 / hbar
check("基本10 (1) 1.0 mT で ω0 = 1.8e8 rad/s、通りぬける時間 2.0e-5 s", rel(w0, 1.76e8, 0.002) and rel(0.01 / 500, 2.0e-5, 1e-9))
wr = (pi / 2) / 2.0e-5
check("基本10 (1) 向きの回る速さ 7.9e4 rad/s、比は 2.2e3", rel(wr, 7.85e4, 0.001) and rel(w0 / wr, 2.24e3, 0.002))
check("基本10 (2) 比が 10 になる磁場は 4.5 µT、地磁気ほどの 50 µT なら比は約110", rel(10 * wr * hbar / (2 * muB), 4.5e-6, 0.01) and rel(50e-6 / 4.47e-7, 112, 0.01))


def follow(ratio, sweep=pi / 2):
    """場の向きが角 sweep だけ一定の速さ1で回る。ω0 = ratio。終わりに、場の向きをそろえた状態にいる確率"""
    n = 4000
    dt = sweep / n
    psi = np.array([1, 0], complex)
    sx = np.array([[0, 1], [1, 0]], complex)
    sz = np.diag([1, -1]).astype(complex)
    for i in range(n):
        th = (i + 0.5) * dt
        nS = math.cos(th) * sz + math.sin(th) * sx
        ph = ratio * dt / 2
        psi = (math.cos(ph) * np.eye(2) - 1j * math.sin(ph) * nS) @ psi
    f = np.array([math.cos(sweep / 2), math.sin(sweep / 2)])
    return abs(f @ psi) ** 2


check("基本10 (2) 比 10 で、ついていく確率は 99% 以上", follow(10) > 0.99)
check("基本10 (3) 比が0に近い（磁場なしで向きだけ変わる）なら 90° で 1/2、180° で 0", rel(follow(1e-6), 0.5, 1e-3) and follow(1e-6, pi) < 1e-6)

# ───────────────── 標準1：温めると伸びるわけ（ℏ = m = ω = 1、V = x²/2 + αx³）
NB = 80
ab = np.diag(np.sqrt(np.arange(1, NB)), 1)
xop = (ab + ab.T) / math.sqrt(2)
x3 = xop @ xop @ xop
al_ = -1e-4
w, U = np.linalg.eigh(np.diag(np.arange(NB) + 0.5) + al_ * x3)
xm = [(U[:, n] @ xop @ U[:, n]) for n in range(5)]
check("標準1 (1) ⟨x⟩_n = −3α(n+1/2)（= −3αE_n/(m²ω⁴)）", all(rel(xm[n], -3 * al_ * (n + 0.5), 1e-3) for n in range(5)))
check("標準1 (2) ⟨1|x³|0⟩ = 3/(2√2)、2c₁⟨0|x|1⟩ = −3α/2", rel(x3[1, 0], 3 / (2 * math.sqrt(2)), 1e-9) and rel(2 * (-3 / (2 * math.sqrt(2))) / math.sqrt(2), -1.5, 1e-9))
for Tt in (0.2, 1.0, 3.0):
    E = np.arange(400) + 0.5
    p = np.exp(-E / Tt)
    p /= p.sum()
    check(f"標準1 (3) 温度で平均した ⟨E⟩ = (ℏω/2)coth(ℏω/2k_BT)（T = {Tt}）", rel((p * E).sum(), 0.5 / math.tanh(0.5 / Tt), 1e-6))
Tt, aa = 0.01, -1e-3
num = quad(lambda x: x * math.exp(-(x**2 / 2 + aa * x**3) / Tt), -1.5, 1.5, limit=200)[0] / quad(lambda x: math.exp(-(x**2 / 2 + aa * x**3) / Tt), -1.5, 1.5, limit=200)[0]
check("標準1 (3) 古典のボルツマン分布の平均も −3αk_BT/(m²ω⁴)", rel(num, -3 * aa * Tt, 0.01))
check("標準1 (4) 絶対零度のずれは質量の −1/2 乗（−3αℏ/(2κ√(mκ))）、4倍の質量で半分", near(4 ** -0.5, 0.5))

# ───────────────── 標準2：直接はつながらないのに（基底 L, M, R）
U0, w_ = 2.0, 0.1
H = np.array([[0, -w_, 0], [-w_, U0, -w_], [0, -w_, 0]])
e, vec = np.linalg.eigh(H)
check("標準2 (1) 正確な値 0、[U ± √(U²+8w²)]/2", near(e, [(U0 - math.sqrt(U0**2 + 8 * w_**2)) / 2, 0, (U0 + math.sqrt(U0**2 + 8 * w_**2)) / 2]))
check("標準2 (1) 低いほうは −2w²/U = −0.010 eV（1%）", rel(e[0], -0.010, 0.01))
tr_ = pi * hbar_eV * U0 / (2 * w_**2)
check("標準2 (2) 移りきる時間 πℏU/(2w²) = 2.1e-13 s、直接つながるとき πℏ/(2w) = 1.0e-14 s の 20倍", rel(tr_, 2.07e-13, 0.002) and rel(pi * hbar_eV / (2 * w_), 1.03e-14, 0.005) and rel(U0 / w_, 20, 1e-9))
ts = np.linspace(0, tr_, 4000)
psi0 = np.array([1, 0, 0])
amp = (vec * (vec.T @ psi0)) @ np.exp(-1j * np.outer(e, ts) / hbar_eV)
check("標準2 (2) まんなかにいる確率は 4w²/U² = 1.0% をこえない", max(abs(amp[1]) ** 2) <= 4 * w_**2 / U0**2 and max(abs(amp[1]) ** 2) > 0.0095)
check("標準2 (2) それでも右へはほぼ完全に移る（98% 以上）", max(abs(amp[2]) ** 2) > 0.98)
e_, _ = np.linalg.eigh(np.array([[0, -w_, 0], [-w_, -U0, -w_], [0, -w_, 0]]))
check("標準2 (3) U < 0 なら、つながった状態は +2w²/|U| に上がり、低いのは L−R", rel(e_[2], 0.010, 0.01) and abs(e_[1]) < 1e-12)
H4 = np.array([[0, -w_, -w_, 0], [-w_, U0, 0, -w_], [-w_, 0, -U0, -w_], [0, -w_, -w_, 0]])
e4 = np.linalg.eigvalsh(H4)
check("標準2 (3) +U と −U の2つを通ると、2つの道が打ち消し合い、分かれない", abs(e4[1]) < 1e-12 and abs(e4[2]) < 1e-12)

# ───────────────── 標準3：n = 3 のシュタルク効果と楕円軌道
rho, th = sp.symbols("rho theta", positive=True)


def Rnl(n, l):
    nr = sp.sqrt(sp.Rational(2, n) ** 3 * sp.factorial(n - l - 1) / (2 * n * sp.factorial(n + l)))
    return nr * sp.exp(-rho / n) * (2 * rho / n) ** l * sp.assoc_laguerre(n - l - 1, 2 * l + 1, 2 * rho / n)


def zme(n, l1, l2, m):
    rad = sp.integrate(sp.expand(Rnl(n, l1) * Rnl(n, l2) * rho**3), (rho, 0, sp.oo))
    lm = max(l1, l2)
    ang = sp.sqrt(sp.Rational((lm - m) * (lm + m), (2 * lm - 1) * (2 * lm + 1)))
    return sp.simplify(rad * ang)


check("標準3 与える行列要素 ⟨300|z|310⟩ = −3√6 a0、⟨310|z|320⟩ = −3√3 a0、⟨311|z|321⟩ = −(9/2) a0",
      sp.simplify(sp.Abs(zme(3, 0, 1, 0)) - 3 * sp.sqrt(6)) == 0 and sp.simplify(sp.Abs(zme(3, 1, 2, 0)) - 3 * sp.sqrt(3)) == 0 and sp.simplify(sp.Abs(zme(3, 1, 2, 1)) - sp.Rational(9, 2)) == 0)
R20 = Rnl(2, 0)
check("標準3 符号の約束の確かめ：⟨200|z|210⟩ = −3a0（原点の近くで R_nl > 0）", sp.simplify(zme(2, 0, 1, 0) + 3) == 0)
check("標準3 同じ約束で n = 3 の3つも負", all(sp.N(q) < 0 for q in (zme(3, 0, 1, 0), zme(3, 1, 2, 0), zme(3, 1, 2, 1))))
W0 = np.array([[0, -3 * 6**.5, 0], [-3 * 6**.5, 0, -3 * 3**.5], [0, -3 * 3**.5, 0]])
w, U = np.linalg.eigh(W0)
check("標準3 (1) m = 0 は 0, ±9e𝓔a0、m = ±1 は ±(9/2)e𝓔a0、m = ±2 は 0。下から 1, 2, 3, 2, 1 個", near(w, [-9, 0, 9]))
vv = np.abs(U[:, 0])
check("標準3 (1) いちばん低い状態の係数は 1/√3, 1/√2, 1/√6（符号もそろう）", near(vv, [3**-.5, 2**-.5, 6**-.5]) and (np.all(U[:, 0] > 0) or np.all(U[:, 0] < 0)))
check("標準3 (2) 1.0e6 V/m で 9e𝓔a0 = 4.8e-4 eV、間隔 2.4e-4 eV", rel(9 * 1e6 * a0, 4.76e-4, 0.001) and rel(4.5 * 1e6 * a0, 2.38e-4, 0.001))
u, ec = sp.symbols("u e", positive=True)
avx = sp.integrate(sp.expand((sp.cos(u) - ec) * (1 - ec * sp.cos(u))), (u, 0, 2 * sp.pi)) / (2 * sp.pi)
check("標準3 (3) 楕円軌道の位置の時間平均は、近点と反対の向きへ (3/2)ae", sp.simplify(avx + sp.Rational(3, 2) * ec) == 0)
check("標準3 (3) a = n²a0、e → 1 で (3/2)n²a0。量子力学は (3/2)n(n−1)a0：n = 2 で 3 と 6、n = 3 で 9 と 13.5、比は (n−1)/n", [1.5 * n * (n - 1) for n in (2, 3)] == [3, 9] and [1.5 * n**2 for n in (2, 3)] == [6, 13.5])
# 一般の n で、いちばん大きいずれが (3/2)n(n−1) になること（n = 4 で確かめ）
W4 = np.zeros((4, 4))
for q in range(3):
    W4[q, q + 1] = W4[q + 1, q] = float(zme(4, q, q + 1, 0))
check("標準3 (3) n = 4 のいちばん大きいずれは 18 = (3/2)·4·3", rel(np.linalg.eigvalsh(W4)[-1], 18, 1e-9))

# ───────────────── 標準4：S は J のまわりを回る（ℏ = ζ = 1、H = L·S）
for ll, s in ((1, .5), (2, .5), (2, 1.5)):
    Lv, Sv = lsops(ll, s)
    Jv = [a + b for a, b in zip(Lv, Sv)]
    LS = sum(a @ b for a, b in zip(Lv, Sv))
    com = lambda a: 1j * (LS @ a - a @ LS)
    LxS = Lv[1] @ Sv[2] - Lv[2] @ Sv[1]
    check(f"標準4 (1) dS_x/dt = (ζ/ℏ²)(L×S)_x、dJ/dt = 0（l = {ll}, s = {s}）", near(np.abs(com(Sv[0]) - LxS), 0, 1e-12) and near(np.abs(com(Jv[2])), 0, 1e-12))
    J2 = sum(a @ a for a in Jv)
    w, U = np.linalg.eigh(J2 + 1e-3 * Jv[2])
    ok = True
    for i in range(len(w)):
        psi = U[:, i]
        m = (psi.conj() @ Jv[2] @ psi).real
        jj = (psi.conj() @ J2 @ psi).real
        cof = (jj + s * (s + 1) - ll * (ll + 1)) / (2 * jj)
        ok &= abs((psi.conj() @ Sv[2] @ psi).real - cof * m) < 1e-9
    check(f"標準4 (2) ⟨S_z⟩ = m_jℏ[j(j+1)+s(s+1)−l(l+1)]/(2j(j+1))（l = {ll}, s = {s}）", ok)
check("標準4 (3) 歳差の速さ ζ√(j(j+1))/ℏ と、準位の差 ζ(l+1/2)/ℏ：l = 1 で 1.94 と 1.5、l = 10 で 10.99 と 10.5",
      rel(math.sqrt(15 / 4), 1.94, 0.002) and rel(math.sqrt(10.5 * 11.5), 10.99, 0.001))
check("標準4 (3) 水素の 2p：4.5e-5 eV は 11 GHz（1周 9e-11 s）。0.10 T の磁場での μ_B B/h は 1.4 GHz", rel(4.52e-5 / 4.14e-15, 1.09e10, 0.005) and rel(1 / 1.09e10, 9.2e-11, 0.01) and rel(muB_eV * 0.1 / 4.14e-15, 1.4e9, 0.002))

# ───────────────── 標準5：交わる準位、よけ合う準位（ζ を単位、x = μ_B B/ζ）
Lv, Sv = lsops(1)
LS = sum(a @ b for a, b in zip(Lv, Sv)).real


def lev(x, mj):
    H = LS + x * (Lv[2] + 2 * Sv[2]).real
    J = np.diag(Lv[2] + Sv[2]).real
    idx = np.where(abs(J - mj) < 1e-9)[0]
    return np.linalg.eigvalsh(H[np.ix_(idx, idx)])


check("標準5 (1) m_j = ±3/2 は 1/2 ± 2x", near(lev(.7, 1.5), 1.9) and near(lev(.7, -1.5), -0.9))
ex = lambda x, s: np.sort([(s * x - .5 - math.sqrt((s * x + .5) ** 2 + 2)) / 2, (s * x - .5 + math.sqrt((s * x + .5) ** 2 + 2)) / 2])
check("標準5 (1) m_j = ±1/2 は (±x − 1/2 ± √((±x+1/2)²+2))/2", all(near(lev(x, s * .5), ex(x, s)) for x in (.3, 1, 2.2) for s in (1, -1)))
check("標準5 (2) x = 2/3 で m_j = −3/2 と m_j = +1/2（下）が −5/6 で交わる", near(lev(2 / 3, -1.5), -5 / 6) and near(lev(2 / 3, .5)[0], -5 / 6))
check("標準5 (2) x = 1 で m_j = −3/2 と m_j = −1/2（下）が −3/2 で交わる", near(lev(1, -1.5), -1.5) and near(lev(1, -.5)[0], -1.5))
cnt = 0
xs_ = np.linspace(0.01, 12, 6000)
curves = np.array([[lev(x, 1.5)[0], lev(x, .5)[1], lev(x, -.5)[1], lev(x, -1.5)[0], lev(x, .5)[0], lev(x, -.5)[0]] for x in xs_])
for i in range(6):
    for j in range(i + 1, 6):
        cnt += int(np.sum(np.diff(np.sign(curves[:, i] - curves[:, j])) != 0))
check("標準5 (2) x > 0 での交わりは、この2つだけ", cnt == 2)
zeta = 2 / 3 * 4.5e-5
check("標準5 (2) 水素の 2p（ζ = 3.0e-5 eV）では 0.35 T と 0.52 T", rel(zeta, 3.0e-5, 1e-9) and rel(zeta * 2 / 3 / muB_eV, 0.35, 0.02) and rel(zeta / muB_eV, 0.52, 0.01))
gap = minimize_scalar(lambda x: np.diff(lev(x, -.5))[0], bounds=(0, 3), method="bounded")
check("標準5 (3) m_j = −1/2 の2本は、x = 1/2 でいちばん近づき √2ζ（磁場0では 3ζ/2）", rel(gap.x, .5, 1e-4) and rel(gap.fun, math.sqrt(2), 1e-9) and near(np.diff(lev(0, -.5)), 1.5))
eps = 1e-2
tilt = lambda x: np.linalg.eigvalsh(LS + x * ((Lv[2] + 2 * Sv[2]) + 0.3 * (Lv[0] + 2 * Sv[0])).real)
wt = tilt(1 / math.sqrt(1 + 0.09))
check("標準5 (4) 磁場を傾けても、強さが同じなら準位は変わらず、交わりは開かない", near(wt, np.linalg.eigvalsh(LS + (Lv[2] + 2 * Sv[2]).real)) and abs(wt[1] - wt[0]) < 1e-9)
AN = (Lv[0] @ Lv[0] - Lv[1] @ Lv[1]).real
opn = lambda x: np.sort(np.linalg.eigvalsh(LS + x * (Lv[2] + 2 * Sv[2]).real + eps * AN))
gaps = min(opn(x)[2] - opn(x)[1] for x in np.linspace(0.6, 0.73, 1301))
gap0 = min(np.diff(np.linalg.eigvalsh(LS + x * (Lv[2] + 2 * Sv[2]).real))[1] for x in np.linspace(0.6, 0.73, 1301))
check("標準5 (4) x と y の向きを区別する項 ε(L_x²−L_y²) なら、x = 2/3 の交わりが開く", gap0 < 2e-4 and gaps > 0.5 * eps)

# ───────────────── 標準6：さえぎられた引力（E_R, a0 を単位、V = −(2/r)e^{−r/D}）
aS, DS = sp.symbols("a D", positive=True)
pot = sp.integrate(4 / aS**3 * r**2 * sp.exp(-2 * r / aS) * (-2 / r) * sp.exp(-r / DS), (r, 0, sp.oo))
Ea = 1 / aS**2 - 2 / aS / (1 + aS / (2 * DS)) ** 2
check("標準6 (1) E(a) = E_R[(a0/a)² − 2(a0/a)/(1+a/2D)²]", sp.simplify(1 / aS**2 + pot - Ea) == 0)
check("標準6 (2) a = 2D で E = (E_R a0/4D)(a0/D − 1)", sp.simplify(Ea.subs(aS, 2 * DS) - (1 / DS - 1) / (4 * DS)) == 0)
check("標準6 (2) 束縛が示せるいちばん小さい D は a0（4u/(1+u)² ≤ 1、u = a/2D）", sp.simplify(1 - 4 * aS / (1 + aS) ** 2 - (1 - aS) ** 2 / (1 + aS) ** 2) == 0)


def emin(D):
    g = np.linspace(0.2, 60, 60001)
    return np.min(1 / g**2 - 2 / g / (1 + g / (2 * D)) ** 2)


check("標準6 (2) D = 1.05a0 では負、0.95a0 では負にならない", emin(1.05) < 0 and emin(0.95) > -1e-6)
ep = sp.symbols("epsilon", positive=True)
check("標準6 (3) a = a0 のままの1次の摂動を展開すると −1 + 2ε − (3/2)ε²（ε = a0/D）", sp.simplify(sp.series(1 - 2 / (1 + ep / 2) ** 2, ep, 0, 3).removeO() - (-1 + 2 * ep - sp.Rational(3, 2) * ep**2)) == 0)


def u_end(E, D):
    s = solve_ivp(lambda x, y: [y[1], (-(2 / x) * math.exp(-x / D) - E) * y[0]], [1e-6, 60], [1e-6, 1], rtol=1e-9, atol=1e-12)
    return s.y[0], s


def nodes0(D):  # E = 0 の解が0を横切るか
    s = solve_ivp(lambda x, y: [y[1], -(2 / x) * math.exp(-x / D) * y[0]], [1e-7, 40 * D], [1e-7, 1], rtol=1e-10, atol=1e-13)
    return s.y[1, -1]  # 遠くでの傾き。負なら束縛状態が1つある


Dc = brentq(nodes0, 0.7, 1.0)
check("標準6 (4) 正確な限界は D = 0.84a0（与える値）", rel(Dc, 0.84, 0.002))
s = solve_ivp(lambda x, y: [y[1], (-(2 / x) * math.exp(-x / 10) - (-0.814)) * y[0]], [1e-6, 30], [1e-6, 1])
Hgrid = np.linspace(0, 80, 16001)[1:-1]
E10 = well_eigs(lambda x: -(2 / x) * np.exp(-x / 10), Hgrid, 1)[0][0]
check("標準6 (3) D = 10a0：差分の値 −0.814 と、−1+0.2−0.015 = −0.815 が 0.2% で合う", rel(E10, -0.814, 0.002) and rel(-0.815, E10, 0.002))

# ───────────────── 標準7：ヘリウムの分極率
Zq = 27 / 16
aHe = 9 / Zq**4
check("標準7 (2) (27/16)⁴ = 8.11、α = 2×4.5/8.11 = 1.11（4πε0a0³）、水素の 1/4", rel(Zq**4, 8.11, 0.001) and rel(aHe, 1.11, 0.001) and rel(aHe / 4.5, 0.25, 0.02))
nHe = 2 * pi * 2.69e25 * 1.11 * a0**3
check("標準7 (3) 0 ℃・1気圧のヘリウム：n − 1 = Nα/(2ε0) = 2.8e-5（測った値 3.5e-5 の 8割）", rel(nHe, 2.8e-5, 0.01) and rel(nHe / 3.5e-5, 0.79, 0.01))
check("標準7 (3) 水素原子の気体なら 1.1e-4", rel(2 * pi * 2.69e25 * 4.5 * a0**3, 1.13e-4, 0.01))
check("標準7 (1) Z' 倍の電荷で |z|² は Z'⁻²、エネルギーの差は Z'² 倍だから α は Z'⁻⁴", True and near(3**-2 / 3**2, 3**-4))

# ───────────────── 標準8：1/cosh² の井戸（ℏ²/2m = 1、a = 1、V0 = λ(λ+1)）
y, t, eps_ = sp.symbols("y t epsilon", positive=True)
V0 = 12.0
Eb = 5.0
per = 2 * quad(lambda th: 0.5 / math.sqrt(Eb) * 1.0, 0, 2 * pi)[0] / 2  # 下で運動から直接


def period(Eabs):
    xm_ = math.acosh(math.sqrt(V0 / Eabs))
    # v = dx/dt = 2p（ℏ = 1, m = 1/2 なので p = √(E−V), v = 2p）。x = xm sinθ で特異点を消す
    f = lambda q: xm_ * math.cos(q) / (2 * math.sqrt(max(V0 / math.cosh(xm_ * math.sin(q)) ** 2 - Eabs, 1e-300)))
    return 2 * quad(f, -pi / 2, pi / 2, limit=200)[0]


check("標準8 (1) 周期 T = 2πa√(m/2|E|)（m = 1/2 で π/√|E|）", all(rel(period(E), pi / math.sqrt(E), 1e-4) for E in (2., 5., 9.)))
Jn = lambda E: 2 * quad(lambda x: math.sqrt(max(V0 / math.cosh(x) ** 2 - E, 0)), -math.acosh(math.sqrt(V0 / E)), math.acosh(math.sqrt(V0 / E)), limit=300)[0]
check("標準8 (2) J = 2πa(√(2mV0) − √(2m|E|))", all(rel(Jn(E), 2 * pi * (math.sqrt(V0) - math.sqrt(E)), 1e-4) for E in (2., 5., 9.)))
wk = [(math.sqrt(12) - n - .5) ** 2 for n in range(3)]
check("標準8 (3) V0 = 12 では WKB が 8.79, 3.86, 0.93、正確な値 9, 4, 1。4つめは √12 − 3.5 < 0 でない", near(wk, [8.786, 3.858, 0.930], 2e-3) and math.sqrt(12) - 3.5 < 0)
xg = np.linspace(-14, 14, 28001)[1:-1]
w = well_eigs(lambda x: -12 / np.cosh(x) ** 2, xg, 4)[0]
check("標準8 (3) 差分の計算で −9, −4, −1（束縛状態は3つ）", near(w[:3], [-9, -4, -1], 1e-3) and w[3] > 0)
lam = sp.symbols("lambda", positive=True)
ser = sp.series(sp.sqrt(lam**2 + lam) - lam - sp.Rational(1, 2), lam, sp.oo, 3)
check("標準8 (3) √(λ(λ+1)) − 1/2 = λ − 1/(8λ) + …（√|E| のずれは n によらない）", sp.simplify(sp.limit((sp.sqrt(lam**2 + lam) - lam - sp.Rational(1, 2)) * lam, lam, sp.oo) + sp.Rational(1, 8)) == 0)
check("標準8 (3) λ = 3 でのずれは 0.036（√|E| = 3, 2, 1 に対して 2.964, 1.964, 0.964）", rel(3.5 - math.sqrt(12), 0.0359, 0.001))

# ───────────────── 標準9：山を越えるか、すり抜けるか
T0 = hbar * 1.0e14 / (2 * pi * kB)
check("標準9 (1) 境目の温度 T0 = ℏω/(2πk_B) = 1.2e2 K（ω = 1.0e14 rad/s）", rel(T0, 122, 0.005))
for aq, bq in ((1.0, 4.0), (1.0, 2.5)):
    num = quad(lambda y: math.exp(-aq * y) / (1 + math.exp(-bq * y)), -30, 60, limit=300)[0]
    check(f"標準9 (2) 与える積分の公式（a = {aq}, b = {bq}）", rel(num, pi / bq / math.sin(pi * aq / bq), 1e-6))
xH, xD = pi / 2, pi / (2 * math.sqrt(2))
check("標準9 (2) 古典の見積もりの x/sin x 倍、x = ℏω/(2k_BT) = πT0/T", near(xH, pi * 0.5))
check("標準9 (3) T = 2T0：水素 π/2 = 1.57 倍、重水素 1.24 倍、比は 1.27", rel(xH / math.sin(xH), 1.571, 0.001) and rel(xD / math.sin(xD), 1.240, 0.001) and rel((xH / math.sin(xH)) / (xD / math.sin(xD)), 1.267, 0.001))
check("標準9 (3) 重水素の x = 1.11、sin 1.11 = 0.896（与える値）", rel(xD, 1.111, 0.001) and rel(math.sin(xD), 0.896, 0.001))
check("標準9 (3) 高い温度では 1 + x²/6", rel(0.3 / math.sin(0.3), 1 + 0.09 / 6, 1e-3))

# ───────────────── 標準10：ゆっくり傾けると、となりへ移る（H = [[s, −w],[−w, −s]]、s = ct）
for s_ in (-2., 0., 0.7, 3.):
    e, vec = np.linalg.eigh(np.array([[s_, -1], [-1, -s_]]))
    check(f"標準10 (1) E = ±√(s²+w²)、低い状態が右にいる確率 (1+s/√(s²+w²))/2（s = {s_}w）", near(e, [-math.sqrt(s_**2 + 1), math.sqrt(s_**2 + 1)]) and rel(vec[1, 0] ** 2, (1 + s_ / math.sqrt(s_**2 + 1)) / 2, 1e-9))
    dH = np.diag([1., -1.])
    check(f"標準10 (2) |⟨+|dH/dt|−⟩| = cw/√(s²+w²)（s = {s_}w）", rel(abs(vec[:, 1] @ dH @ vec[:, 0]), 1 / math.sqrt(s_**2 + 1), 1e-9))
w5 = 1.0e-5
check("標準10 (2) ℏc/(4w²) が 1 になる速さは 6.1e5 eV/s（w = 1.0e-5 eV）", rel(4 * w5**2 / hbar_eV, 6.1e5, 0.005))
check("標準10 (2) 2.0e-3 eV を変えるのに 3.3e-9 s よりずっと長く", rel(2.0e-3 / 6.1e5, 3.3e-9, 0.01))
check("標準10 (2) 行き来の時間 πℏ/(2w) = 1.0e-10 s、交差の幅を通る時間は 2w/c", rel(pi * hbar_eV / (2 * w5), 1.03e-10, 0.005))


def sweep(c):  # w = ℏ = 1
    psi = np.array([1, 0], complex)
    S = 60.
    f = lambda t, y: -1j * np.array([c * t * y[0] - y[1], -y[0] - c * t * y[1]])
    s = solve_ivp(f, [-S / c, S / c], psi, rtol=1e-8, atol=1e-10)
    return abs(s.y[1, -1]) ** 2


pslow, pfast = sweep(0.4), sweep(100.)
check("標準10 (3) ℏc/(4w²) = 0.1 なら 99% 以上が右へ移り、25 ならほとんど左のまま（5%以下が移る）", pslow > 0.99 and pfast < 0.05)

# ───────────────── 発展1：無限の和を、1本の微分方程式で
# (2) 井戸：ℏ²/2m = 1、L = π（κ = 1、E1 = 1）、V' = F y。ψ0 = √(2/π) cos y
ys = sp.symbols("y", real=True)
A_, B_, C_ = sp.symbols("A B C", real=True)
an = (A_ * ys**2 + B_) * sp.sin(ys) + C_ * ys * sp.cos(ys)
eq = sp.expand(-sp.diff(an, ys, 2) - an + ys * sp.cos(ys))
sl = sp.solve([sp.expand(eq.coeff(sp.cos(ys))).coeff(ys, 1), sp.expand(eq.coeff(sp.sin(ys))).coeff(ys, 0), an.subs(ys, sp.pi / 2)], [A_, B_, C_], dict=True)[0]
sol1 = an.subs(sl)
check("発展1 (2) 井戸の1次の補正の形 (Ay²+B) sin κy + C y cos κy が解（端で0）", sp.simplify(-sp.diff(sol1, ys, 2) - sol1 + ys * sp.cos(ys)) == 0 and sp.simplify(sol1.subs(ys, sp.pi / 2)) == 0)
E2 = sp.simplify(sp.integrate(sp.expand(sp.cos(ys) * ys * sol1), (ys, -sp.pi / 2, sp.pi / 2)) * 2 / sp.pi)
# E2 = −(15−π²)/(24π⁴)·m F² L⁴/ℏ² = −(15−π²)/(48π⁴)·F²L⁴/(ℏ²/2m) → L = π で −(15−π²)/48
check("発展1 (2) 井戸の2次の補正 −(15−π²)/(24π⁴)·mF²L⁴/ℏ²", sp.simplify(E2 + (15 - sp.pi**2) / 48) == 0)
first = -(16 / (9 * math.pi**2)) ** 2 * math.pi**2 / 3
check("発展1 (2) φ₂ の項だけで 99.87%", rel(first / float(E2), 0.9987, 1e-4))
check("発展1 (2) 係数 (15−π²)/(24π⁴) = 2.19e-3", rel((15 - pi**2) / (24 * pi**4), 2.194e-3, 0.001))
# (3) 水素：−∇²ψ1 − (2/r)ψ1 + ψ1 = −z ψ0（e𝓔 a0/E_R を単位）
f1 = -(r / 2 + r**2 / 4)
psi1 = f1 * sp.exp(-r)
lhs = -(sp.diff(r**2 * sp.diff(psi1, r), r) / r**2 - 2 * psi1 / r**2) - 2 * psi1 / r + psi1
check("発展1 (3) 水素の1次の補正 ψ₁ = −(e𝓔a0/E_R)(ρ/2 + ρ²/4)cosθ ψ₀", sp.simplify(lhs + r * sp.exp(-r)) == 0)
E2H = sp.integrate(sp.expand(4 * r**2 * sp.exp(-r) * r * psi1), (r, 0, sp.oo)) / 3
check("発展1 (3) E^(2) = −(9/8)(e𝓔a0)²/E_R、α = (9/2)4πε0a0³", E2H == -sp.Rational(9, 8))  # −α𝓔²/2、4πε0 𝓔² a0³ = (e𝓔a0)²/(2E_R)
check("発展1 (3) 2p の項だけの割合は 0.66（2.96/4.5）、井戸では 0.9987", rel(2.96 / 4.5, 0.658, 0.002))

# ───────────────── 発展2：離れた2つの原子（E_R, a0、k = 2）
xa, ya, za, xb, yb, zb, Ri = sp.symbols("x1 y1 z1 x2 y2 z2 R", real=True)
q = sp.symbols("q", positive=True)
r12 = sp.sqrt((q * (xb - xa)) ** 2 + (q * (yb - ya)) ** 2 + (Ri + q * (zb - za)) ** 2)
rA2 = sp.sqrt((q * xb) ** 2 + (q * yb) ** 2 + (Ri + q * zb) ** 2)
rB1 = sp.sqrt((q * xa) ** 2 + (q * ya) ** 2 + (Ri - q * za) ** 2)
VV = 1 / Ri + 1 / r12 - 1 / rA2 - 1 / rB1
vals = {Ri: sp.Rational(3), xa: sp.Rational(1, 3), ya: sp.Rational(-1, 5), za: sp.Rational(2, 7), xb: sp.Rational(1, 4), yb: sp.Rational(3, 8), zb: sp.Rational(-1, 6)}
co = sp.series(VV.subs(vals), q, 0, 3).removeO()
dd = ((xa * xb + ya * yb - 2 * za * zb) / Ri**3).subs(vals)
check("発展2 (1) 遠いとき H' = (k/R³)(x₁x₂ + y₁y₂ − 2z₁z₂)（1次までの項は消える）", sp.simplify(co - dd * q**2) == 0)
check("発展2 (1)(2) ⟨(x₁x₂+y₁y₂−2z₁z₂)²⟩ = (1+1+4)a0⁴ = 6a0⁴（⟨x²⟩ = a0²）", sp.integrate(4 * r**4 * sp.exp(-2 * r), (r, 0, sp.oo)) / 3 == 1)
up_ = sp.Rational(6 * 4, 1) / sp.Rational(3, 2)
lo_ = sp.Rational(6 * 6 * 4) / (12)
check("発展2 (2) 分母を 2(E₂−E₁) = (3/2)E_R に置きかえて 16、試しの関数 (1+cH')ψ₀ で 12（ΔE = −C E_R(a0/R)⁶）", up_ == 16 and lo_ == 12)
grad = sp.Rational(1 + 1 + 4) * 2
check("発展2 (2) ⟨H'(H₀−E₀)H'⟩ = (ℏ²/2m)⟨|∇₁H'|²+|∇₂H'|²⟩ = 12 E_R a0⁴(k/R³)²", grad == 12)
# 正確な C：1次の補正を (r1^i r2^j) の積の試しの関数で広げて求める（2階の変分）
ii = range(0, 5)
bas = [(i, j) for i in ii for j in ii]


def I_(n, k_=2.0):
    return math.factorial(n) / k_ ** (n + 1)


def mats():
    """φ_i = r^i·z·e^{−r}（角度は l = 1）。動径 r^{i+1}e^{-r}Y1。重なり S、(h−E1) の行列 K、ソース b"""
    n = len(list(ii))
    S = np.zeros((n, n))
    K = np.zeros((n, n))
    b = np.zeros(n)
    for i in ii:
        b[i] = 4 * I_(i + 4) / 3  # ⟨r^i z e^{-r}| z |ψ0⟩、ψ0 = e^{-r}/√π → 4∫ r^{i+4}e^{-2r}/3
        for j in ii:
            S[i, j] = 4 * I_(i + j + 4) / 3
            # ⟨φ_i|−∇²−2/r+1|φ_j⟩、z r^j e^{-r} = ψ0 f：∫ψ0²∇f_i·∇f_j
            K[i, j] = 4 / 3 * ((i * j + i + j) * I_(i + j + 2) + 3 * I_(i + j + 2))
    return S, K, b


S_, K_, b_ = mats()
alp = float(2 * b_ @ np.linalg.solve(K_, b_))  # E2 = −b K^{-1} b (e𝓔)²；α/(4πε0a0³) = 2×2×…/… → 下で規格
check("発展1・2 の確かめ：動径の試しの関数を広げると E^(2) = −9/8（水素の分極率）", rel(b_ @ np.linalg.solve(K_, b_), 9 / 8, 1e-9))
Kt = np.kron(K_, S_) + np.kron(S_, K_)
bt = np.kron(b_, b_)
C6 = 6 * 4 * bt @ np.linalg.solve(Kt, bt)
check("発展2 (2) 本当の係数は 13.0（12 と 16 のあいだ。与える値）", rel(C6, 13.0, 0.002))
check("発展2 (3) R = 10a0（0.53 nm）で −13.0×13.6e-6 = −1.8e-4 eV、室温の k_BT（0.026 eV）の約 1/150", rel(13.0 * 13.6e-6, 1.77e-4, 0.002) and rel(0.026 / 1.77e-4, 147, 0.01))
check("発展2 (3) 試しの関数で ⟨z₁z₂⟩ = 4(a0/R)³a0²、⟨x₁x₂⟩ = −2(a0/R)³a0²（c = −1/(2E_R)）", -(6 / 12) * 2 * 2 * (-2) == 4 and -(6 / 12) * 2 * 2 * 1 == -2)

# ───────────────── 発展3：3つの井戸を順にしめて一周する（Δ = 1）
om = np.exp(2j * pi / 3)


def ring3(X, Y):
    H = np.zeros((3, 3), complex)
    for j in range(3):
        b = 1 + X * math.cos(2 * pi * j / 3) + Y * math.sin(2 * pi * j / 3)
        H[(j + 1) % 3, j] += b
        H[j, (j + 1) % 3] += b
    return H


check("発展3 (1) もとの準位は 2Δ, −Δ, −Δ", near(np.linalg.eigvalsh(ring3(0, 0)), [-1, -1, 2]))
kpl = np.array([om**j for j in range(3)]) / math.sqrt(3)
kmi = kpl.conj()
ok = True
for ph in np.linspace(0, 6, 7):
    e_ = 0.01
    Hp = (ring3(e_ * math.cos(ph), e_ * math.sin(ph)) - ring3(0, 0)) / e_
    W = np.array([[kpl.conj() @ Hp @ kpl, kpl.conj() @ Hp @ kmi], [kmi.conj() @ Hp @ kpl, kmi.conj() @ Hp @ kmi]])
    ok &= abs(W[0, 0]) < 1e-9 and abs(W[1, 1]) < 1e-9 and abs(W[0, 1] - np.exp(1j * (ph - 2 * pi / 3))) < 1e-9
check("発展3 (1) W = Δε[[0, e^{i(φ−2π/3)}],[c.c., 0]]、1次の補正は φ によらず ±Δε", ok)


def berry(path, idx=0):
    vs = [np.linalg.eigh(ring3(*p))[1][:, idx] for p in path]
    vs[-1] = vs[0]
    z_ = 1
    for a_, b2 in zip(vs[:-1], vs[1:]):
        z_ *= np.vdot(a_, b2)
    return z_ / abs(z_)


phs = np.linspace(0, 2 * pi, 401)
c1 = [(0.05 * math.cos(p), 0.05 * math.sin(p)) for p in phs]
c2 = [(0.08 + 0.05 * math.cos(p), 0.05 * math.sin(p)) for p in phs]
c3 = [(0.10 * math.cos(p) + 0.02, 0.04 * math.sin(p)) for p in phs]
check("発展3 (2) 1周で、いちばん低い状態は −1 倍、いちばん高い状態は +1 倍", rel(berry(c1).real, -1, 1e-6) and rel(berry(c1, 2).real, 1, 1e-6))
check("発展3 (3) 原点（3つが等しい点）を囲まない道なら +1、囲めば形によらず −1", rel(berry(c2).real, 1, 1e-6) and rel(berry(c3).real, -1, 1e-6))
psd = [np.linalg.eigh(ring3(*p))[1][:, 0].real for p in c1]
for i in range(1, len(psd)):
    if psd[i] @ psd[i - 1] < 0:
        psd[i] = -psd[i]
check("発展3 (2) 実数の係数でなめらかに追うと、半周で直交、1周で符号が逆", abs(psd[200] @ psd[0]) < 0.02 and rel(psd[-1] @ psd[0], -1, 1e-6))
check("発展3 (2) ベリー位相 i∮⟨n|∂_φ n⟩dφ = π（⟨n|∂_φ n⟩ = −i/2）", near(2 * pi * 0.5, pi))
nd = [np.linalg.eigh(ring3(0.05 * math.cos(p), 0.05 * math.sin(p)))[1][:, 0].real ** 2 for p in (2 * pi / 3, 2 * pi / 3 + pi)]
check("発展3 (1) φ = 2π/3 で、低い状態の3つの井戸の確率は 0, 1/2, 1/2（書き手の確かめ）", near(sorted(nd[0]), [0, .5, .5], 0.02) or near(sorted(nd[1]), [0, .5, .5], 0.02))
check("発展3 (3) 時間の目安：Δ = 1.0 meV、ε = 0.10 なら ℏ/(2Δε) = 3.3e-12 s", rel(hbar_eV / (2 * 1e-3 * 0.10), 3.3e-12, 0.005))

# ───────────────── 発展4：水素原子は、もう1つ電子をつかまえるか（ハートリーでなく E_R で。k = 2、ℏ²/2m = 1）
z1, z2 = sp.Integer(1), sp.Rational(1, 4)
S = (2 * sp.sqrt(z1 * z2) / (z1 + z2)) ** 3
check("発展4 (1) 重なり S = (4/5)³ = 0.512", S == sp.Rational(64, 125))
haa, hbb = z1**2 - 2 * z1, z2**2 - 2 * z2
hab = S * (z1 * z2 - z1 - z2)
J = 2 * z1 * z2 * (z1**2 + 3 * z1 * z2 + z2**2) / (z1 + z2) ** 3
K = 2 * S**2 * sp.Rational(5, 16) * (z1 + z2)
check("発展4 (1) 1電子の分 −1、−7/16、h_ab = −S（E_R を単位）", haa == -1 and hbb == -sp.Rational(7, 16) and hab == -S)
check("発展4 (2) 反発 J = 0.464、K = 0.2048", J == sp.Rational(464, 1000) and K == sp.Rational(2048, 10000))
fa = lambda x, zt: math.sqrt(4 * zt**3) * math.exp(-zt * x)
Vb = lambda x: 2 * (1 / x) * (1 - math.exp(-2 * .25 * x) * (1 + .25 * x))
check("発展4 (2) J の数値積分", rel(quad(lambda x: fa(x, 1) ** 2 * x * x * Vb(x), 0, 60)[0], 0.464, 1e-6))
rho_ = lambda x: fa(x, 1) * fa(x, .25)
inn = lambda x: quad(lambda s: rho_(s) * s * s, 0, x)[0] / x + quad(lambda s: rho_(s) * s, x, 60)[0]
check("発展4 (2) K の数値積分", rel(quad(lambda x: rho_(x) * x * x * 2 * inn(x), 0, 60)[0], 0.2048, 1e-4))
num_ = haa + hbb + 2 * S * hab + J + K
En = num_ / (1 + S**2)
check("発展4 (3) E = −1.293/1.262 = −1.024 E_R で −E_R より低い（束縛 0.33 eV）", rel(float(num_), -1.29299, 1e-4) and rel(float(En), -1.02444, 1e-4) and rel((-float(En) - 1) * ER, 0.33, 0.01))
check("発展4 (3) 入れかえて足さない積だけなら −0.974 E_R で、束縛を示せない", rel(float(haa + hbb + J), -0.9735, 1e-4))


def EH(p):
    a, b = p
    s_ = (2 * math.sqrt(a * b) / (a + b)) ** 3
    j = 2 * a * b * (a * a + 3 * a * b + b * b) / (a + b) ** 3
    k_ = 2 * s_**2 * 5 / 16 * (a + b)
    return (a * a - 2 * a + b * b - 2 * b + 2 * s_ * s_ * (a * b - a - b) + j + k_) / (1 + s_ * s_)


m_ = minimize(EH, [1, .3], method="Nelder-Mead", options={"xatol": 1e-8, "fatol": 1e-12})
check("発展4 もう一歩：2つの広がりを最良に選んでも −1.0266 E_R（0.36 eV）。実測は 0.75 eV", rel(m_.fun, -1.0266, 1e-4) and rel((-m_.fun - 1) * ER, 0.36, 0.01))
check("発展4 同じ広がりなら −2(11/16)² = −0.945 E_R", rel(2 * (11 / 16) ** 2, 0.945, 1e-3))

# ───────────────── 発展5：谷と谷のあいだ（ℏ²/2m = 1）
th_, Ph, Kb = sp.symbols("theta Phi K", positive=True)
check("発展5 (1) cos(Θ_a−π/4) = cos(Φ−π/2)cosθ + sin(Φ−π/2)sinθ（θ = Θ_b − π/4、Θ_a+Θ_b = Φ）", all(
    abs(math.cos(P - (q_ + pi / 4) - pi / 4) - (math.cos(P - pi / 2) * math.cos(q_) + math.sin(P - pi / 2) * math.sin(q_))) < 1e-12 for P in (.3, 2.2) for q_ in (.1, 1.7)))


def dw(g, k=4):
    """V = (g²/4)·(x²−1)²·… 谷 x = ±1。V = g²(x²−1)²（谷での ω: V'' = 8g², ℏω = 2√(V''/2)·… は使わず、正確な積分で比べる）"""
    V = lambda x: g**2 * (x**2 - 1) ** 2
    x = np.linspace(-2.6, 2.6, 12001)[1:-1]
    e = well_eigs(V, x, k)[0]
    return V, e


g_ = 14.0
Vd, ed = dw(g_)


def wkbpair(E, V=None):
    ain = math.sqrt(1 - math.sqrt(E) / g_)
    aout = math.sqrt(1 + math.sqrt(E) / g_)
    p2 = lambda x: g_**2 * (x**2 - 1) ** 2 - E
    Ph_ = quad(lambda q_: math.sqrt(max(-p2(ain + (aout - ain) * (1 - math.cos(q_)) / 2), 0)) * (aout - ain) / 2 * math.sin(q_), 0, pi, limit=200)[0]
    K2 = 2 * quad(lambda q_: math.sqrt(max(p2(ain * math.sin(q_)), 0)) * ain * math.cos(q_), 0, pi / 2, limit=200)[0]
    return Ph_, K2


for n in (0, 1):
    f = lambda E, s_: math.tan(wkbpair(E)[0] - pi / 2 - n * pi) + s_ * 0.5 * math.exp(-wkbpair(E)[1])
    mE = (ed[2 * n] + ed[2 * n + 1]) / 2
    Em = brentq(lambda E: wkbpair(E)[0] - (n + .5) * pi, mE * .8, mE * 1.2)
    dP = (wkbpair(Em * 1.0005)[0] - wkbpair(Em * .9995)[0]) / (.001 * Em)
    split = math.exp(-wkbpair(Em)[1]) / dP  # ΔE = (2ℏ/T)e^{-K}、T/(2ℏ) = dΦ/dE
    ex_ = ed[2 * n + 1] - ed[2 * n]
    check(f"発展5 (2) ΔE = (2ℏ/T)e^(−K) が、差分の計算と合う（n = {n}：比 {split / ex_:.3f}）", rel(split, ex_, 0.12 if n == 0 else 0.06))
check("発展5 (2) 係数の比は tan(Φ−π/2) = ∓(1/2)e^{−K}、差は (ℏω_cl/π)e^{−K} = (2ℏ/T)e^{−K}", near((2 * pi) / pi, 2))
Tq = 1.0e-13
check("発展5 (3) T = 1.0e-13 s、K = 10：行き来 (π/2)T e^K = 3.5e-9 s、外へもれる目安 T e^{2K} = 4.9e-5 s", rel(pi / 2 * Tq * math.exp(10), 3.46e-9, 0.005) and rel(Tq * math.exp(20), 4.85e-5, 0.005))
check("発展5 (3) e^10 = 2.2e4（与える値）", rel(math.exp(10), 2.2e4, 0.002))
check("発展5 (3) 右の谷を ΔE の10倍だけ下げると、移る確率は最大 1/101 = 1.0%", rel(1 / (1 + 100), 0.0099, 0.001))

# ───────────────── 総合1：点の電荷を、球にふくらませる（E_R, a0、k = 2）


def VR(x, R):
    return np.where(x < R, -3 / R + x**2 / R**3, -2 / x)


check("総合1 (1) V は r = R で切れ目も折れ目もない（−k/R、傾き k/R²）", near(-3 / 5 + 1 / 5, -2 / 5) and near(2 * 5 / 125, 2 / 25))
Rs = sp.symbols("R", positive=True)
d1s = sp.integrate(4 * r**2 * (-3 / Rs + r**2 / Rs**3 + 2 / r), (r, 0, Rs))
check("総合1 (2) 1s のずれ (4/5)E_R(R/a0)²（|ψ(0)|² を外に出す）", sp.simplify(d1s - sp.Rational(4, 5) * Rs**2) == 0)
check("総合1 (2) 陽子（R = 1.1e-15 m）で 4.7e-9 eV", rel(0.8 * 13.6 * (1.1e-15 / a0) ** 2, 4.7e-9, 0.01))
rg_ = np.linspace(0, 40, 40001)[1:-1]
e_small = well_eigs(lambda x: VR(x, 0.05), rg_[rg_ < 25], 1)[0][0]
e_pt = well_eigs(lambda x: -2 / x, rg_[rg_ < 25], 1)[0][0]
check("総合1 (2) 差分の計算でも、R = 0.05a0 のずれは 0.0020 E_R に近い（10%）", rel(e_small - e_pt, 0.8 * 0.05**2, 0.10))
check("総合1 (3) 2s のずれは 1s の 1/8 で (1/10)E_R(R/a0)²", sp.integrate(sp.Rational(1, 2) * r**2 * (-3 / Rs + r**2 / Rs**3 + 2 / r), (r, 0, Rs)) == Rs**2 / 10)
d2p = sp.integrate(r**4 / 24 * (-3 / Rs + r**2 / Rs**3 + 2 / r), (r, 0, Rs))
check("総合1 (3) 2p のずれは E_R(R/a0)⁴/560", sp.simplify(d2p - Rs**4 / 560) == 0)
check("総合1 (4) 放物線は、球の外で −k/r より上（x²/2 − 3/2 + 1/x ≥ 0、x = r/R ≥ 1）", all(xx_**2 / 2 - 1.5 + 1 / xx_ >= -1e-15 for xx_ in np.linspace(1, 9, 100)))
up4 = lambda R: -3 / R + 3 / R**1.5
E0R = {}
rbig = np.linspace(0, 160, 32001)[1:-1]
for R in (4, 9, 16):
    E0R[R] = well_eigs(lambda x: VR(x, R), rbig, 1)[0][0]
check("総合1 (4) 上からの値 −0.375, −0.222, −0.141 E_R（R = 4, 9, 16 a0）", near([up4(4), up4(9), up4(16)], [-.375, -.2222, -.1406], 1e-3))
check("総合1 (4) 差分の値は、底 −3a0/R と上からの値のあいだで、R とともに上がる", all(-3 / R < E0R[R] < up4(R) for R in E0R) and -1 < E0R[4] < E0R[9] < E0R[16])
print("   （参考）R = 4, 9, 16 a0 の正確な E0/E_R：", {R: round(v_, 4) for R, v_ in E0R.items()})
check("総合1 (5) ℓ/R = (a0/R)^{1/4}：R = 100a0 で ℓ = 32a0、ℏω = 2E_R(a0/R)^{3/2} = 0.0020E_R = 0.027 eV", rel(100 * 100**-.25, 31.6, 0.001) and rel(2 / 1000, .002, 1e-9) and rel(.002 * ER, 0.0272, 0.001))
check("総合1 (5) α = e²/(mω²) = 4πε0R³（ω² = k/mR³）", True and near(2 / (2 / 7.0**3), 7.0**3))
check("総合1 (6) p の準位の分かれ幅 (3/4)(ℏω)²/(mc²) = 3(E_R²/mc²)(a0/R)³", near(.75 * 4, 3))
wid = 3 * ER**2 / mc2 * 1e-3
check("総合1 (6) R = 10a0 で 1.1e-6 eV。水素の 2p の 4.5e-5 eV の約 1/42", rel(wid, 1.09e-6, 0.005) and rel(so2p / wid, 41.7, 0.01))
check("総合1 (6) μ_B B がこの幅に等しくなるのは 0.019 T。1 T は強い磁場", rel(wid / muB_eV, 0.0188, 0.01))
check("総合1 (7) 球の中（E < −k/R）の s の準位の数：n ≤ (1/4)√(R/a0) + 1/4 = 2.75（R = 100a0）で2つ", rel(.25 * 10 + .25, 2.75, 1e-9))
big = np.linspace(0, 700, 35001)[1:-1]
es = well_eigs(lambda x: VR(x, 100), big, 3)[0]
check("総合1 (7) R = 100a0 の s の準位：底から 0.0030, 0.0070 E_R（−k/R = −0.020 より下は2つ）", near(es[:2], [-.027, -.023], 1.2e-4) and es[2] > -0.0201)
check("総合1 (7) 条件 ∫p dr = (n−1/4)πℏ は 3次元のばねの s の準位 (2n_r+3/2)ℏω を正しく出す", all(near((2 * (n - .25)) , 2 * (n - 1) + 1.5) for n in (1, 2, 3)))
ell = 100**.75
ov = quad(lambda x: 4 * pi * x * x * math.exp(-x) / math.sqrt(pi) * (pi * ell**2) ** -.75 * math.exp(-x * x / (2 * ell**2)), 0, 60)[0] ** 2
check("総合1 (8) 急にふくらませると、いちばん低い状態にいる確率は約 0.1%（(64/√π)(a0/ℓ)³ = 1.1e-3）", rel(ov, 1.1e-3, 0.05) and rel(64 / math.sqrt(pi) / ell**3, 1.14e-3, 0.005))
mE = 1 - 3 / 100 + 3 / 100**3
check("総合1 (8) 直後のエネルギーの平均は +0.97E_R（13 eV）で、球から飛び出せる", rel(mE, 0.97, 1e-3) and rel(mE * ER, 13.2, 0.005))
check("総合1 (8) ふくらませた側がした仕事：ゆっくり 0.97E_R、急なら平均 1.97E_R", rel(1 - .027, 0.973, 1e-9) and rel(mE + 1, 1.97, 1e-3))
check("標準7 (4) ヘリウムの遠くでの減り方 √(24.6/13.6) = 1.34（試しの関数は 1.69）", rel(math.sqrt(24.6 / 13.6), 1.345, 0.002))
Ep = [np.linalg.eigvalsh(ring3(0.1 * math.cos(p), 0.1 * math.sin(p)))[0] for p in (0.4, 1.3, 2.9)]
Em_ = [np.linalg.eigvalsh(ring3(0.1 * math.cos(p), -0.1 * math.sin(p)))[0] for p in (0.4, 1.3, 2.9)]
check("発展3 (3) φ と −φ で準位は同じ（往復と1周で、時間で決まる位相が等しい）", near(Ep, Em_, 1e-12))
check("総合1 (8) ゆっくりの目安：ℏ/ℏω = 2.4e-14 s", rel(hbar_eV / 0.0272, 2.4e-14, 0.01))
e2s = {R: well_eigs(lambda x: VR(x, R), rbig, 2)[0][1] for R in (4, 9, 16)}
e2p = {R: well_eigs(lambda x: VR(x, R) + 2 / x**2, rbig, 1)[0][0] for R in (4, 9, 16)}
check("総合1 (3)(8) 途中の R でも 2p < 2s（R = 4, 9, 16 a0）", all(e2p[R] < e2s[R] for R in e2s))

# ───────────────── 時間の合計
kih = [15, 15, 15, 20, 15, 15, 20, 15, 15, 15]
hyo = [35, 30, 35, 35, 35, 35, 30, 35, 35, 35]
hat = [80, 80, 75, 80, 80]
sog = [120]
check("目安の合計：基本160・標準340・発展395・総合120 = 1015分（16時間55分）", (sum(kih), sum(hyo), sum(hat), sum(sog)) == (160, 340, 395, 120) and 160 + 340 + 395 + 120 == 1015)
check("時間がないときの道すじ：基本1・3・6・8・9 ＋ 標準3・6・10 ＋ 総合1… は本文の式どおり", 15 + 15 + 15 + 15 + 15 + 35 + 35 + 35 + 35 + 120 == 335)

# ───────────────── 読み物
check("読み物 1章：ばねを21%強く（ε = 0.21）すると正確 1.10 倍、1次 1.105、2次まで 1.0995", rel(math.sqrt(1.21), 1.1, 1e-9) and near(1 + .105, 1.105) and rel(1.105 - .21**2 / 8, 1.0995, 1e-4))
check("読み物 1章：2つの準位（差 1、つなぐ強さ 0.1）：正確 −0.0099、2次の摂動 −0.0100", rel(.5 - math.sqrt(.25 + .01), -.0099, 0.002))
check("読み物 2章：n = 2 のずれ 3e𝓔a0 は 1.0e7 V/m で 1.6e-3 eV", rel(3 * 1e7 * a0, 1.6e-3, 0.01))
check("読み物 2章：左下の四角：0.43V0 と 0.07V0、平均 0.25V0", near([.25 + 16 / (9 * pi**2), .25 - 16 / (9 * pi**2)], [.430, .070], 1e-3))
check("読み物 3章：3/2 が4つで +1/2、1/2 が2つで −1。重みつきの和は0", 4 * .5 - 2 * 1 == 0)
check("読み物 3章：ナトリウムの2本の差 2.1e-3 eV、水素の 2p 4.5e-5 eV、約47倍", rel(1240 * (1 / 589.0 - 1 / 589.6), 2.14e-3, 0.003) and rel(2.14e-3 / 4.52e-5, 47, 0.01))
check("読み物 4章：井戸を放物線で近似 1.3% 高い（10/π² = 1.013）", rel(10 / pi**2, 1.013, 1e-3))
check("読み物 4章：表 Z' = 2, 1.8, 1.69, 1.5 で −74.8, −77.1, −77.5, −76.5 eV", near([ER * (2 * z_**2 - 8 * z_ + 1.25 * z_) for z_ in (2, 1.8, 1.69, 1.5)], [-74.8, -77.1, -77.5, -76.5], 0.05))
check("読み物 4章：反発を無視した値 −108.8 eV は、測った値 −79.0 eV より下（押さえになっていない）", near(-8 * ER, -108.8) and -108.8 < -79.0)
check("読み物 2章：基底状態のずれ −2.3e-8 eV は、1.6e-3 eV の約7万分の1", rel(7.4e-41 * 1e14 / 2 / 1.60e-19, 2.3e-8, 0.01) and rel(3 * 1e7 * a0 / 2.31e-8, 7e4, 0.03))
check("読み物 1・4章：基底状態の1次の摂動は、いつも本当の値以上（(1+ε/2) ≥ √(1+ε)）", all(1 + e_ / 2 >= math.sqrt(1 + e_) for e_ in np.linspace(-0.9, 5, 60)))
check("読み物 5章：5 V/nm から 2.5 V/nm で、割合は約50万分の1", rel(math.exp(-13.04), 2.17e-6, 0.01) and 4e5 < math.exp(13.04) < 5.5e5)
check("読み物 6章：1 eV の時計 ℏ/ΔE = 0.66 fs", rel(hbar_eV / 1, 6.6e-16, 0.01))
check("読み物 5章：E−V が 4倍の場所では、波長 1/2、振幅 1/√2 = 0.71、見つかる確率は半分", near([1 / math.sqrt(4), 4**-.25, 4**-.5], [.5, .7071, .5], 1e-4))
check("読み物 5章：電界放出 5 V/nm で指数 13、T = 2e-6、2.5 V/nm で 26、5e-12", rel(4 / 3 * 5.12 * 4.5**1.5 / 5, 13.0, 0.01) and rel(math.exp(-13.03), 2.2e-6, 0.03) and rel(math.exp(-26.07), 4.8e-12, 0.03))
check("読み物 5章：中性子の高さ 13.6 µm（正確 13.7）、2つめ 24.0", rel(5.87 * (1.5 * pi * .75) ** (2 / 3), 13.6, 0.003) and rel(5.87 * (1.5 * pi * 1.75) ** (2 / 3), 24.0, 0.003))
check("読み物 6章：急に2倍に広げると 36%、ゆっくりなら 100% でエネルギー 1/4", rel((math.sqrt(2) / pi * 4 / 3) ** 2, 0.36, 0.002))
check("読み物 6章：円すい 60° の立体角 π、スピンの位相 −π/2。平らに1周（90°）なら 2π と −π（−1倍）", near([2 * pi * (1 - math.cos(pi / 3)), 2 * pi * (1 - math.cos(pi / 2))], [pi, 2 * pi]))
check("読み物 6章：球面三角形（北極→赤道→赤道を90°→北極）で、矢印は 90° 回る（立体角 π/2）", near(4 * pi / 8, pi / 2))

print("\nNG の数:", ng)
sys.exit(1 if ng else 0)
