"""問題集 第39巻の目次案（/tmp/plans/p39.md）と読み物の目次案（/tmp/plans/r39.md）に書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。"""
import cmath
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.linalg import eigh_tridiagonal
from scipy.optimize import brentq

pi = math.pi
hb, me, ev, kB = 1.055e-34, 9.11e-31, 1.60e-19, 1.381e-23
C = 0.0381  # ħ²/(2m)（電子、eV·nm²）
ng = 0


def check(name, cond):
    global ng
    ok = bool(cond)
    print(("OK " if ok else "NG ") + name)
    if not ok:
        ng += 1


def rel(a, b, tol=0.02):
    return abs(a - b) <= tol * abs(b)


def zero(e):
    return sp.simplify(e) == 0


def levels(V, x, n):
    """V(x)（ħ²/2m = 1）の低い準位と固有関数。両端で0。"""
    h = x[1] - x[0]
    return eigh_tridiagonal(2 / h**2 + V(x), -np.ones(len(x) - 1) / h**2, select="i", select_range=(0, n - 1))


check("定数 電子の ħ²/(2m) = 0.0381 eV·nm²（本編の m、ħ から 0.0382。差は 0.3%）", rel(hb**2 / (2 * me) / ev * 1e18, C, 0.003))

# ───────── 基本1：はね返りの割合から、段を言い当てる
for q, V0, r0, d0 in ((2 / 3, 5 / 9, 1 / 5, 1.44), (3 / 2, -5 / 4, -1 / 5, 0.64)):
    r = (1 - q) / (1 + q)
    check(f"基本1 k'/k = {q:.3f}：R = 1/25、V0 = {V0:.3f}E、r = {r0}、x=0 と段の上の密度 {d0}、(k'/k)|t|² = 24/25",
          abs(r * r - 1 / 25) < 1e-12 and abs(1 - q * q - V0) < 1e-12 and abs(r - r0) < 1e-12 and abs((1 + r) ** 2 - d0) < 1e-12 and abs(q * d0 - 24 / 25) < 1e-12)
check("基本1 来る側の密度の山と谷は 1.44 と 0.64（どちらの段でも同じ）", abs(1.2**2 - 1.44) < 1e-12 and abs(0.8**2 - 0.64) < 1e-12)

# ───────── 基本2：すき間を変えて、壁の高さを測る
ka = math.log(10) / 0.20
check("基本2 κ = ln10/(2×0.10 nm) = 11.5 /nm、V0−E = 5.0 eV", rel(ka, 11.5, 0.005) and rel(C * ka**2, 5.0, 0.015))
check("基本2 電流が 10% 変わる距離 = ln1.1/(2κ) = 0.0041 nm", rel(math.log(1.1) / (2 * ka), 0.0041, 0.02))
check("基本2 0.20 nm 奥の原子の電流は 1/100", rel(math.exp(-2 * ka * 0.20), 0.01, 1e-6))

# ───────── 基本3：次の束縛状態が生まれる瞬間
E1 = C * pi**2 / 0.80**2
check("基本3 幅 0.80 nm の無限井戸 E1, E2, E3 = 0.59, 2.35, 5.29 eV", rel(E1, 0.59, 0.01) and rel(4 * E1, 2.35, 0.01) and rel(9 * E1, 5.29, 0.01))
R = math.sqrt(3.0 / C) * 0.40
check("基本3 V0 = 3.0 eV なら束縛状態は3つ（2R/π = 2.26）", rel(2 * R / pi, 2.26, 0.005) and math.ceil(2 * R / pi) == 3)
for j in (1, 2, 3):
    f = (lambda x: math.sin(j * pi * x / 2)) if j % 2 else (lambda x: math.cos(j * pi * x / 2))
    d = (f(1 + 1e-6) - f(1 - 1e-6)) / 2e-6
    check(f"基本3 境目の深さ（ξ = {j}π/2）では井戸の端で傾き0、V0 = 無限井戸の E_{j}", abs(d) < 1e-6 and abs((j * pi / 2) ** 2 - j**2 * pi**2 / 4) < 1e-12)

# ───────── 基本4：まんなかが平らな波動関数（b = c = a、単位 ε = ħ²/(2ma²)、箱は |x| < 2a）
xs = np.linspace(-2, 2, 4003)[1:-1]
mid = np.abs(xs) < 1


def plateau(V1, n=2):
    return levels(lambda z: np.where(np.abs(z) < 1, V1, 0.0), xs, n)


w, v = plateau(pi**2 / 4)
g = v[:, 0] / v[:, 0][len(xs) // 2]
check("基本4 V1 = π²ε/4 = 2.47ε のとき、基底状態の準位がちょうど V1 で、まんなかは平ら", rel(w[0], pi**2 / 4, 0.002) and rel(pi**2 / 4, 2.47, 0.002) and np.ptp(g[np.abs(xs) < 0.98]) < 0.005)
check("基本4 そのとき、まんなかに見つかる確率は 2b/(2b+c) = 2/3", rel(np.sum(v[mid, 0] ** 2), 2 / 3, 0.002))
check("基本4 V1 は b によらない（b = 2c でも、c = a なら同じ 2.47ε）", rel(eigh_tridiagonal(2 / (6 / 6001) ** 2 + np.where(np.abs(np.linspace(-3, 3, 6002)[1:-1]) < 2, pi**2 / 4, 0.0), -np.ones(5999) / (6 / 6001) ** 2, select="i", select_range=(0, 0))[0][0], pi**2 / 4, 0.002))
w0, v0 = plateau(0.0)
w1, v1 = plateau(1.0)
w6, v6 = plateau(6.0)
check(f"基本4 V1 = 0 で 0.62ε、V1 = 1ε で {w1[0]:.2f}ε（まんなかは山）、V1 = 6ε で {w6[0]:.2f}ε（まんなかはへこむ）", rel(w0[0], pi**2 / 16, 0.002) and rel(pi**2 / 16, 0.62, 0.006) and w1[0] > 1.0 and w6[0] < 6.0 and rel(w1[0], 1.41, 0.005) and rel(w6[0], 4.29, 0.005))
i0, i1 = len(xs) // 2, int(np.argmin(np.abs(xs - 1.0)))
check("基本4 V1 = 1ε では中心が境目より高く、6ε では低い（2つの山）", abs(v1[i0, 0]) > abs(v1[i1, 0]) and abs(v6[i0, 0]) < abs(v6[i1, 0]))
x1 = brentq(lambda y: math.sin(y) + y * math.cos(y), 1.6, 3.1)
check("基本4 奇の状態の準位が V1 に等しくなるのは tan kc = −kb（b = c で kc = 2.03、V1 = 4.12ε）で、下から2番目", rel(x1, 2.03, 0.001) and rel(x1**2, 4.12, 0.002) and rel(plateau(x1**2)[0][1], x1**2, 0.002))

# ───────── 基本5：重い水素の分子は、切れにくい
wH, De = 0.54, 4.75
wD = wH / math.sqrt(2)
check("基本5 零点エネルギー 0.27 eV と 0.19 eV、切るのに要るエネルギー 4.48 eV と 4.56 eV", rel(wH / 2, 0.27, 0.001) and rel(wD / 2, 0.19, 0.01) and rel(De - wH / 2, 4.48, 0.001) and rel(De - wD / 2, 4.56, 0.001))
dE = (wH - wD) / 2
check("基本5 差 0.079 eV、300 K（kBT = 0.0259 eV）で e^3.05 ≈ 20 倍", rel(dE, 0.079, 0.005) and rel(dE / 0.0259, 3.05, 0.005) and rel(math.exp(dE / 0.0259), 21, 0.02))

# ───────── 基本6：直交と節だけで、上の状態を作る（ℓ = 1）
x, b, l = sp.symbols("x b ell", positive=True)
G2 = lambda f: sp.integrate(sp.expand(f) * sp.exp(-x**2), (x, -sp.oo, sp.oo))
c1 = sp.symbols("c1")
s2_ = sp.solve(G2(x**2 - c1), c1)[0]
s3_ = sp.solve(G2(x * (x**3 - c1 * x)), c1)[0]
check("基本6 φ0 との直交で (x²−c) の c = ℓ²/2、φ1 との直交で (x³−cx) の c = 3ℓ²/2", s2_ == sp.Rational(1, 2) and s3_ == sp.Rational(3, 2))
check("基本6 節は ±0.71ℓ と 0、±1.22ℓ で、交互に並ぶ", rel(math.sqrt(0.5), 0.71, 0.005) and rel(math.sqrt(1.5), 1.22, 0.005))
for nm, poly, En in (("n=2", x**2 - sp.Rational(1, 2), sp.Rational(5, 2)), ("n=3", x**3 - sp.Rational(3, 2) * x, sp.Rational(7, 2))):
    f = poly * sp.exp(-x**2 / 2)
    check(f"基本6 {nm}：エネルギー固有関数で E = {En}ħω、x=0 の近くの φ''/φ からも同じ値", zero(-sp.diff(f, x, 2) / 2 + x**2 / 2 * f - En * f) and sp.limit(-sp.diff(f, x, 2) / f / 2, x, 0) == En)

# ───────── 基本7：縞の位置で、井戸か壁かを見分ける（E = Eα、λ = 1）
for bt, name, mx, mn in ((1.0, "引力", -5 / 16, -1 / 16), (-1.0, "斥力", -3 / 16, -7 / 16)):
    t = 1 / (1 - 1j * bt)
    r = t - 1
    dens = lambda s: abs(cmath.exp(2j * pi * s) + r * cmath.exp(-2j * pi * s)) ** 2
    ss = np.linspace(-0.4999, 0, 200001)
    vals = np.abs(np.exp(2j * pi * ss) + r * np.exp(-2j * pi * ss)) ** 2
    check(f"基本7 {name}：R = 1/2、山 {mx}λ・谷 {mn}λ、山 2.91・谷 0.086、x=0 で 0.5", rel(abs(r) ** 2, 0.5, 1e-9) and abs(ss[vals.argmax()] - mx) < 1e-4 and abs(ss[vals.argmin()] - mn) < 1e-4 and rel(vals.max(), 2.91, 0.002) and rel(vals.min(), 0.086, 0.01) and rel(dens(0), 0.5, 1e-9))
    s = (dens(0) - dens(-1e-6)) / 1e-6
    check(f"基本7 {name}：左から x=0 に近づくとき、密度は{'増える' if bt > 0 else '減る'}（右では一定）", (s > 0) == (bt > 0))

check("基本7 左の密度 = 3/2 + √2cos(2kx ∓ 135°)、r = (−1±i)/2", all(abs(abs(cmath.exp(2j * pi * z) + (-1 + sg * 1j) / 2 * cmath.exp(-2j * pi * z)) ** 2 - (1.5 + math.sqrt(2) * math.cos(4 * pi * z - sg * 3 * pi / 4))) < 1e-12 for z in (-0.1, -0.37, -0.8) for sg in (1, -1)))

# ───────── 基本8：帯の端の波を描く
P = 3.0
F = lambda y, p=P: math.cos(y) + p * math.sin(y) / y
yb = brentq(lambda y: y / 2 * math.tan(y / 2) - P / 2, 0.1, 3.1)
check("基本8 K=0 の端：(ka/2)tan(ka/2) = P/2。P=3 で ka = 1.98、E = 3.9E0（右辺もちょうど1）", rel(yb, 1.98, 0.003) and rel(yb**2, 3.9, 0.005) and abs(F(yb) - 1) < 1e-12)
check("基本8 Ka=π の端：ka = π、E = π²E0（P によらない）", all(abs(F(pi, p) + 1) < 1e-12 for p in (0.1, 3, 50)))
y0 = brentq(lambda y: y / 2 * math.tan(y / 2) - 0.01 / 2, 1e-4, 3.1)
check("基本8 弱い壁では E ≈ 2P E0 = λ/a（ポテンシャルの平均）、強い壁では ka → π", rel(y0**2, 0.02, 0.01) and brentq(lambda y: y / 2 * math.tan(y / 2) - 500, 0.1, 3.1415) > 3.13)
g0 = P / yb
f0, d0 = math.cos(yb / 2), yb * math.sin(yb / 2)
check("基本8 cos k(x−a/2) は壁で傾きのとび 2gk φ を満たす", abs(2 * d0 - 2 * g0 * yb * f0) < 1e-9)

# ───────── 基本9：狭い通路に入れない粒子
Ew = lambda W: C * pi**2 / W**2
check("基本9 横の向きの最低のエネルギー：幅 1.0 nm で 0.38 eV、0.50 nm で 1.5 eV（差 1.13 eV の段と同じ）", rel(Ew(1.0), 0.38, 0.015) and rel(Ew(0.5), 1.5, 0.005) and rel(Ew(0.5) - Ew(1.0), 1.13, 0.003))
check("基本9 不確定性関係だけの下限 ħ²/(2mW²) は 0.038 eV と 0.15 eV", rel(C, 0.038, 0.005) and rel(C / 0.25, 0.15, 0.02))
check("基本9 全エネルギー 1.0 eV：広い所で進む向きに 0.62 eV、狭い所へのしみ出し 1/(2κ) = 0.14 nm", rel(1 - Ew(1.0), 0.62, 0.01) and rel(1 / (2 * math.sqrt((Ew(0.5) - 1.0) / C)), 0.14, 0.02))
check("基本9 入れるいちばん狭い幅は π√(0.0381/1.0) = 0.61 nm", rel(pi * math.sqrt(C), 0.61, 0.01))

# ───────── 標準1：はね返るまでの、わずかな遅れ
k, k0 = sp.symbols("k k0", positive=True)
dl = sp.acos(k / k0)
check("標準1 dδ/dk = −1/κ", zero(sp.diff(dl, k) + 1 / sp.sqrt(k0**2 - k**2)))
hbe = 6.59e-16
for E in (1.0, 4.0, 6.0):
    kk, kp = math.sqrt(E / C), math.sqrt((8 - E) / C)
    v = math.sqrt(2 * E * ev / me)
    check(f"標準1 E = {E} eV：2/(κv) = ħ/√(E(V0−E))", rel(2 / (kp * 1e9 * v), hbe / math.sqrt(E * (8 - E)), 0.005))
check("標準1 V0 = 8.0 eV の最小は E = 4.0 eV で 2ħ/V0 = 1.6×10⁻¹⁶ s、1/κ = 0.098 nm", rel(2 * hbe / 8, 1.65e-16, 0.005) and rel(1 / math.sqrt(4 / C), 0.098, 0.005))
# 波束で確かめる（ħ = 2m = 1、V0 = 1、中心 k = 0.6）
kk = np.linspace(0.45, 0.75, 6001)
amp = np.exp(-((kk - 0.6) ** 2) / (4 * 0.01**2))
kap = np.sqrt(1 - kk**2)
T0 = 2000.0
phase = np.exp(-1j * kk**2 * T0) * (kk - 1j * kap) / (kk + 1j * kap)
X = np.linspace(-2700, -2100, 1201)
psi = np.array([np.sum(amp * phase * np.exp(-1j * kk * s)) for s in X])
mean = np.sum(X * np.abs(psi) ** 2) / np.sum(np.abs(psi) ** 2)
check("標準1 数値の波束でも、はね返った山は −vt + 2/κ にいる", abs(mean - (-2 * 0.6 * T0 + 2 / 0.8)) < 0.1)

# ───────── 標準2：急な段と、ゆるやかな坂
def ramp(E, V0_, wd):
    """0<x<wd で 0 から V0_ へ直線で上がる坂の反射率（微分方程式を数値で解く）。"""
    k1, k2 = math.sqrt(E / C), math.sqrt((E - V0_) / C)
    s = solve_ivp(lambda z, y: [y[1], (V0_ * z / wd - E) / C * y[0]], (wd, 0), [1 + 0j, 1j * k2], rtol=1e-11, atol=1e-13, max_step=0.05 / k1)
    y0, y1 = s.y[:, -1]
    return abs((y0 - y1 / (1j * k1)) / (y0 + y1 / (1j * k1))) ** 2


check("標準2 小さな段 ΔV では r ≈ ΔV/(4E)", rel((1 - math.sqrt(1 - 0.001)) / (1 + math.sqrt(1 - 0.001)), 0.001 / 4, 0.001))
z_, w2, k2_ = sp.symbols("z w k", positive=True)
check("標準2 (1/w)∫e^{2ikx}dx = e^{ikw} sin(kw)/(kw)", zero(sp.integrate(sp.exp(2 * sp.I * k2_ * z_), (z_, 0, w2)) / w2 - sp.exp(sp.I * k2_ * w2) * sp.sin(k2_ * w2).rewrite(sp.exp) / (k2_ * w2)))
kk2 = math.sqrt(100 / C)
check("標準2 E = 100 eV の電子：k = 51 /nm、波長 0.12 nm、急な段 V0 = 4.0 eV で R = (V0/4E)² = 1.0×10⁻⁴", rel(kk2, 51, 0.006) and rel(2 * pi / kk2, 0.12, 0.03) and rel((4 / 400) ** 2, 1.0e-4, 1e-9) and rel(((1 - math.sqrt(0.96)) / (1 + math.sqrt(0.96))) ** 2, 1.0e-4, 0.05))
check("標準2 幅 0.30 nm の坂：kw = 15、R は 4×10⁻⁷ 以下（急な段の 1/240 以下）", rel(kk2 * 0.30, 15, 0.03) and rel(1e-4 / (kk2 * 0.30) ** 2, 4.2e-7, 0.02) and rel((kk2 * 0.30) ** 2, 240, 0.02))
wq = [z * pi / kk2 for z in (0.5, 1.0, 1.5)]
f2 = [(0.01 * math.sin(kk2 * z) / (kk2 * z)) ** 2 for z in wq]
n2_ = [ramp(100, 4.0, z) for z in wq]
check(f"標準2 数値で解いた坂の R と、式 (V0/4E)²(sin kw/kw)² の差は 1割以内（kw = π/2、3π/2）、kw = π ではほぼ0", rel(n2_[0], f2[0], 0.10) and rel(n2_[2], f2[2], 0.10) and n2_[1] < 0.01 * n2_[0])

# ───────── 標準3：段を2つに分けると、はね返りが消える
def refl(E, V1, V2, d):
    k1, k2, k3 = (cmath.sqrt((E - v) / C) for v in (0, V1, V2))
    c, s = cmath.cos(k2 * d), cmath.sin(k2 * d)
    m = np.array([[-1, 1, 0, 0], [1j * k1, 0, k2, 0], [0, c, s, -1], [0, -k2 * s, k2 * c, -1j * k3]], dtype=complex)
    return abs(np.linalg.solve(m, np.array([1, 1j * k1, 0, 0]))[0]) ** 2


d4 = pi / 2 / math.sqrt(6 / C)
check("標準3 E = 9.0、V2 = 5.0 eV の1つの段では R = 1/25", rel(((3 - 2) / (3 + 2)) ** 2, 0.04, 1e-9))
check("標準3 k2² = k1k3 から V1 = 3.0 eV、厚さ（4分の1波長）0.125 nm で R = 0", rel(9 - math.sqrt(9 * 4), 3.0, 1e-9) and rel(d4, 0.125, 0.005) and refl(9, 3, 5, d4) < 1e-20)
check("標準3 厚さが半波長 0.25 nm なら R = 1/25 に戻る、薄くても（0.05 nm）0 と 1/25 のあいだ", rel(refl(9, 3, 5, 2 * d4), 0.04, 1e-6) and 0 < refl(9, 3, 5, 0.05) < 0.04)
check("標準3 k1 = k3 なら k2d = nπ で R = 0（四角い壁がすべて通す条件）、k2² = k1k3 で k2d = π/2 でなければ R ≠ 0", refl(9, 3, 0, 2 * d4) < 1e-20 and refl(9, 3, 5, 1.5 * d4) > 1e-3)
check("標準3 V1 を 3.0 からずらすと、4分の1波長でも R ≠ 0", refl(9, 2.0, 5, pi / 2 / math.sqrt(7 / C)) > 1e-3)

# ───────── 標準4：一方通行の壁は作れるか（でたらめな形の壁で数値的に）
def scatter(V, E, x0, xe, V2):
    k1, k2 = math.sqrt(E), math.sqrt(E - V2)
    f = lambda s, y: [y[1], (V(s) - E) * y[0]]
    s1 = solve_ivp(f, (xe, x0), [1 + 0j, 1j * k2], rtol=1e-10, atol=1e-12, max_step=0.01).y[:, -1]
    inc, ref = (s1[0] + s1[1] / (1j * k1)) / 2, (s1[0] - s1[1] / (1j * k1)) / 2
    s2 = solve_ivp(f, (x0, xe), [1 + 0j, -1j * k1], rtol=1e-10, atol=1e-12, max_step=0.01).y[:, -1]
    inc2, ref2 = (s2[0] - s2[1] / (1j * k2)) / 2, (s2[0] + s2[1] / (1j * k2)) / 2
    return k2 / k1 / abs(inc) ** 2, abs(ref / inc) ** 2, k1 / k2 / abs(inc2) ** 2, abs(ref2 / inc2) ** 2


Vw = lambda s: 0.0 if s < 0 else (0.7 if s > 2 else 3.0 * s * math.exp(-s) - 1.1 * math.sin(3 * s) + 0.35 * s)
TL, RL, TR, RR = scatter(Vw, 1.6, 0.0, 2.0, 0.7)
check(f"標準4 左右非対称の壁（右の端は V2 = 0.7）でも T左 = T右 = {TL:.3f}、R も等しく、R+T = 1", abs(TL - TR) < 1e-6 and abs(RL - RR) < 1e-6 and abs(TL + RL - 1) < 1e-6 and 0.05 < TL < 0.95)
r1, t1, r2, t2, q1, q2, s_ = sp.symbols("r1 t1 r2 t2 q1 q2 s")
fL, fR = sp.exp(sp.I * q1 * s_) + r1 * sp.exp(-sp.I * q1 * s_), t2 * sp.exp(-sp.I * q1 * s_)
W1 = sp.simplify(sp.expand(fL * sp.diff(fR, s_) - fR * sp.diff(fL, s_)))
gL, gR = t1 * sp.exp(sp.I * q2 * s_), sp.exp(-sp.I * q2 * s_) + r2 * sp.exp(sp.I * q2 * s_)
W2 = sp.simplify(sp.expand(gL * sp.diff(gR, s_) - gR * sp.diff(gL, s_)))
check("標準4 W = −2ik1 t右 = −2ik2 t左 から k1 t右 = k2 t左", zero(W1 + 2 * sp.I * q1 * t2) and zero(W2 + 2 * sp.I * q2 * t1))

# ───────── 標準5：もれ出すのに、何秒かかるか
beff = 1.10
E1 = C * (pi / beff) ** 2
V0 = 4.12
check("標準5 E1 = 0.31 eV、V0−E1 = 3.81 eV、κ = 10.0 /nm（1/κ = 0.10 nm でつじつまが合う）", rel(E1, 0.31, 0.005) and rel(V0 - E1, 3.81, 0.001) and rel(math.sqrt((V0 - E1) / C), 10.0, 0.001))
v = math.sqrt(2 * E1 * ev / me)
nu = v / (2 * beff * 1e-9)
pre = 16 * E1 * (V0 - E1) / V0**2
check("標準5 v = 3.3×10⁵ m/s、壁に当たる回数 1.5×10¹⁴ 回/s、係数 1.1", rel(v, 3.3e5, 0.005) and rel(nu, 1.5e14, 0.005) and rel(pre, 1.1, 0.02))
for d, tgt in ((1.0, 2.9e-6), (2.0, 1.4e3), (3.0, 6.8e11)):
    check(f"標準5 厚さ {d} nm：1/e になる時間 {tgt:.1e} s", rel(1 / (nu * pre * math.exp(-20 * d)), tgt, 0.02))
check("標準5 1.4×10³ s = 23 分、6.8×10¹¹ s = 2.2万年", rel(1405 / 60, 23, 0.02) and rel(6.8e11 / 3.15e7, 2.2e4, 0.02))
check("標準5 壁の高さ（V0−E）を 5% 上げると、2.0 nm の壁で時間は約 2.7 倍", rel(math.exp(40 * (math.sqrt(1.05) - 1)), 2.7, 0.01))


def leak(d):  # もれ出すエネルギーの虚部（正確な式。外に出る波だけの解）
    def f(E):
        kk, q = cmath.sqrt(E / C), cmath.sqrt((V0 - E) / C)
        a_, b_ = cmath.sin(kk * 1.0), kk * cmath.cos(kk * 1.0)
        ch, sh = cmath.cosh(q * d), cmath.sinh(q * d)
        return (a_ * q * sh + b_ * ch) - 1j * kk * (a_ * ch + b_ / q * sh)
    z0, z1 = 0.311 - 1e-4j, 0.312 - 2e-4j
    for _ in range(100):
        f0_, f1_ = f(z0), f(z1)
        if abs(z1 - z0) < 1e-15 or f1_ == f0_:
            break
        z0, z1 = z1, z1 - f1_ * (z1 - z0) / (f1_ - f0_)
    return -2 * z1.imag / (hb / ev)


check(f"標準5 正確な計算（厚さ 0.5 nm）と、当たる回数×T の差は 1% ほど（{leak(0.5):.3g} と {nu * pre * math.exp(-10):.3g} /s）", rel(leak(0.5), nu * pre * math.exp(-10), 0.02))

# ───────── 標準6：しみ出す確率は、1本の式で書ける
xi, eta, a = sp.symbols("xi eta a", positive=True)
for nm, inn, edge in (("偶", sp.cos(xi * x / a), sp.cos(xi)), ("奇", sp.sin(xi * x / a), sp.sin(xi))):
    Nin = 2 * sp.integrate(inn**2, (x, 0, a))
    Nout = 2 * edge**2 * a / (2 * eta)
    et = xi * sp.tan(xi) if nm == "偶" else -xi / sp.tan(xi)
    f = sp.lambdify(xi, ((Nin + Nout) / a - (1 + 1 / eta)).subs(eta, et))
    g = sp.lambdify(xi, (Nout / (Nin + Nout) - xi**2 / ((xi**2 + eta**2) * (1 + eta))).subs(eta, et))
    pts = (0.4, 1.0, 1.4, 3.5) if nm == "偶" else (1.7, 2.4, 3.0, 5.0)
    check(f"標準6 {nm}関数：∫φ² = a + 1/κ、P外 = (E/V0)/(1+κa)", all(abs(f(p)) < 1e-10 and abs(g(p)) < 1e-10 for p in pts))
for xi0, et0, tgt in ((1.2524, 3.7989, 0.020), (2.4746, 3.1427, 0.092), (3.5953, 1.7532, 0.29)):
    check(f"標準6 R = 4 の井戸：P外 = {tgt}", rel((xi0 / 4) ** 2 / (1 + et0), tgt, 0.03))


def lowxi(Rr):
    return brentq(lambda y: y * math.tan(y) - math.sqrt(max(Rr * Rr - y * y, 0)), 1e-9, min(Rr, pi / 2) - 1e-12)


for V in (3.0, 9.0):
    h = 1e-4
    Ef = lambda u: lowxi(math.sqrt(u)) ** 2  # ħ²/2ma² = 1、R² = V0
    y = lowxi(math.sqrt(V))
    check(f"標準6 dE/dV0 = P外（V0 = {V}）", rel((Ef(V + h) - Ef(V - h)) / (2 * h), y**2 / (V * (1 + y * math.tan(y))), 1e-5))
y = lowxi(0.05)
check("標準6 浅い井戸（R→0）では P外 → 1、深い井戸では → 0", y**2 / 0.0025 / (1 + y * math.tan(y)) > 0.99 and lowxi(50) ** 2 / 2500 / 51 < 1e-4)

# ───────── 標準7：束縛状態を、相空間の面積で数える
Rs = sp.symbols("R", positive=True)
check("標準7 井戸：面積 2a·2√(2mV0) を h で割ると 2R/π", zero((2 * a * 2 * Rs / a) / (2 * sp.pi) - 2 * Rs / sp.pi))
for Rr in (0.5, 1.5, 1.6, 4.0, 10.0):
    n = 0
    for j in range(20):
        lo = j * pi / 2
        if Rr > lo:
            n += 1
    check(f"標準7 R = {Rr}：束縛状態の数 = 2R/π 以上の最小の整数 {math.ceil(2 * Rr / pi)}", n == math.ceil(2 * Rr / pi))
check("標準7 振動子：E_n の楕円の面積は (n+1/2)h、となりとの差はちょうど h", zero(2 * sp.pi * (sp.Symbol("n") + sp.Rational(3, 2)) - 2 * sp.pi * (sp.Symbol("n") + sp.Rational(1, 2)) - 2 * sp.pi))
check("標準7 V字の谷：面積 (8/3)b√(2mV0)、÷h で 4·15/(3π) = 6.4", rel(4 * quad(lambda s: math.sqrt(1 - s), 0, 1)[0], 8 / 3, 1e-6) and rel(4 * 15 / (3 * pi), 6.4, 0.01) and rel(math.sqrt(3.81 / C) * 1.5, 15, 1e-3))


def nodes_top(E):
    kk = math.sqrt((3.81 - E) / C)
    s = solve_ivp(lambda s, y: [y[1], (3.81 * min(abs(s) / 1.5, 1.0) - E) / C * y[0]], (-1.5, 1.5), [1.0, kk], rtol=1e-8, atol=1e-10, max_step=0.02)
    return int(np.sum(s.y[0][:-1] * s.y[0][1:] < 0)), s.y[1][-1] + kk * s.y[0][-1], s.y[0][-1]


n, sl, ye = nodes_top(3.81 - 1e-7)
check(f"標準7 V字の谷（3.81 eV、b = 1.5 nm）を数値で解くと束縛状態は7つ（節 {n} 個＋外で0に向かう）", n + (1 if sl * ye < 0 else 0) == 7)
check("標準7 デルタ関数：2aV0 = α のまま a→0 で、面積÷h = (2/π)√(mαa)/ħ → 0 なのに状態は1つ", math.ceil(2 * math.sqrt(1e-6) / pi) == 1 and 2 * math.sqrt(1e-6) / pi < 0.001)

# ───────── 標準8：箱の中に、引力の点を置く（箱は |x| < L/2。L = 1、E1 = π²）
xi, eta, a = sp.symbols("xi eta a", positive=True)


def center(kap0):
    """V = −αδ(x)（κ0 = mα/ħ²）のときの偶の準位。負の準位（なければ None）と、正の準位を E1 単位で。"""
    neg = None
    if kap0 / 2 > 1:
        z = brentq(lambda q: math.tanh(q / 2) - q / kap0, 1e-6, kap0)
        neg = -(z / pi) ** 2
    f = lambda q: q * math.cos(q / 2) - kap0 * math.sin(q / 2)
    qs = np.linspace(1e-4, 7 * pi, 20001)
    vv = [f(q) for q in qs]
    pos = [(brentq(f, qs[i], qs[i + 1]) / pi) ** 2 for i in range(20000) if vv[i] * vv[i + 1] < 0]
    return neg, pos


xg = np.linspace(-0.5, 0.5, 4001)[1:-1]
hh = xg[1] - xg[0]
Vd = np.zeros_like(xg)
Vd[len(xg) // 2] = -2 * 5.12 / hh
wn, _ = eigh_tridiagonal(2 / hh**2 + Vd, -np.ones(len(xg) - 1) / hh**2, select="i", select_range=(0, 3))
ng_, ps_ = center(5.12)
check("標準8 κ0L = 5.12 の準位（条件式と、格子で数値的に解いた値が一致。2番目は 4E1 のまま）", rel(wn[0] / pi**2, ng_, 0.005) and rel(wn[1] / pi**2, 4, 0.002) and rel(wn[2] / pi**2, ps_[0], 0.005))
check("標準8 いちばん低い準位が0になるのは κ0L/2 = 1、α = 2ħ²/(mL)。L = 1.0 nm で 0.15 eV·nm", center(1.999)[0] is None and center(2.02)[0] is not None and center(2.02)[0] > -0.02 and rel(4 * C, 0.15, 0.02))
check("標準8 L = 1.0 nm、Eα = 1.0 eV：いちばん低い準位 −0.97 eV、3番目 2.6 eV = 7.0E1（E1 = 0.38 eV）", rel(ng_ * pi**2 * C, -0.97, 0.01) and rel(ps_[0] * pi**2 * C, 2.6, 0.02) and rel(ps_[0], 7.0, 0.01))
check("標準8 値を代入：κ = 5.06 で tanh 2.53 = 0.987 = κ/κ0、kL/2 = 4.16 で tan = 1.62 = k/κ0", rel(math.tanh(2.53), 5.06 / 5.12, 0.003) and rel(math.tan(4.16), 8.32 / 5.12, 0.02))
ng_, ps_ = center(4000)
check("標準8 強い極限：偶の準位は 9E1 → 4E1、25E1 → 16E1（上から近づく）、いちばん低い準位は −Eα", rel(ps_[0], 4, 0.002) and ps_[0] > 4 and rel(ps_[1], 16, 0.002) and ps_[1] > 16 and rel(ng_, -(4000 / pi) ** 2, 1e-9))
check("標準8 弱い極限：1E1、9E1、25E1", all(rel(p, q, 0.002) for p, q in zip(center(0.001)[1], (1, 9, 25))))
q3 = math.sqrt(center(200)[1][0]) * pi
check("標準8 3番目の状態の節 ±(L/2 − π/k) は、引力を強くすると中心に寄る", 0 < 0.5 - pi / q3 < 0.006 and 0.5 - pi / (3 * pi) > 0.16)

# ───────── 標準9：冷やしても残るゆれ
q = sp.symbols("q", positive=True)
N_ = sp.symbols("n", integer=True, nonnegative=True)
check("標準9 Σ n q^n (1−q) = q/(1−q)、⟨x²⟩ = (ℓ²/2)(1+q)/(1−q)", all(abs(sum((n + 0.5) * z**n for n in range(4000)) * (1 - z) - (1 + z) / (1 - z) / 2) < 1e-9 for z in (0.1, 0.5, 0.95)))
fcoth = lambda u: 0.5 * (1 + math.exp(-u)) / (1 - math.exp(-u))
check("標準9 高温で kBT/(mω²)、低温で ℓ²/2", rel(fcoth(0.01), 100, 1e-4) and rel(fcoth(40), 0.5, 1e-9))
for nm, mm, aa, Th, s_nm, frac in (("ネオン", 20, 0.32, 60, 0.014, 0.044), ("ヘリウム", 4, 0.36, 25, 0.049, 0.14)):
    s0 = math.sqrt(hb**2 / (mm * 1.66e-27 * kB * Th) / 2) * 1e9
    check(f"標準9 {nm}：0 K のゆれ {s_nm} nm、間隔の {frac:.1%}", rel(s0, s_nm, 0.02) and rel(s0 / aa, frac, 0.025))
check("標準9 kBT = ħω で ⟨x²⟩ は 0 K の約 2.2 倍", rel(2 * fcoth(1.0), 2.16, 0.005))

# ───────── 標準10：壁を2つずつ寄せると、帯のまんなかが割れる
kk_, gg, a1, a2, aa_, bb_ = sp.symbols("k g a1 a2 a b", real=True)
Mk = lambda s: sp.Matrix([[(1 - sp.I * gg) * sp.exp(sp.I * kk_ * s), -sp.I * gg * sp.exp(-sp.I * kk_ * s)], [sp.I * gg * sp.exp(sp.I * kk_ * s), (1 + sp.I * gg) * sp.exp(-sp.I * kk_ * s)]])
tr = (Mk(aa_ + bb_) * Mk(aa_ - bb_)).trace() / 2
Fz = sp.cos(kk_ * aa_) + gg * sp.sin(kk_ * aa_)
dif = sp.lambdify((kk_, gg, aa_, bb_), tr - (2 * Fz**2 - 1 - 2 * gg**2 * sp.sin(kk_ * bb_) ** 2))
check("標準10 cos2Ka = 2F² − 1 − 2g²sin²kb（F = cos ka + g sin ka）", all(abs(dif(*p)) < 1e-12 for p in ((1.1, 0.7, 1.3, 0.2), (2.3, -1.4, 0.9, 0.5), (0.4, 3.1, 2.0, 1.1))))
yf = brentq(F, 2, 3)
gf = P / yf
dF = -math.sin(yf) + P * (math.cos(yf) / yf - math.sin(yf) / yf**2)
check("標準10 P = 3：F = 0 は ka = 2.46、g = 1.22、dF/d(ka) = −1.89", rel(yf, 2.46, 0.003) and rel(gf, 1.22, 0.002) and rel(dF, -1.89, 0.003))
rhs = lambda y: 2 * F(y) ** 2 - 1 - 2 * (P / y) ** 2 * math.sin(0.05 * y) ** 2
lo = brentq(lambda y: rhs(y) + 1, 2.0, yf - 1e-6)
hi = brentq(lambda y: rhs(y) + 1, yf + 1e-6, 3.1)
check("標準10 b = 0.05a：新しい禁制帯は ka = 2.38〜2.54、幅 0.16、エネルギーで 0.78E0（近似 2Pb/a÷1.89 = 0.16、0.78E0）", rel(lo, 2.38, 0.003) and rel(hi, 2.54, 0.003) and rel(hi - lo, 0.16, 0.02) and rel(hi**2 - lo**2, 0.78, 0.005) and rel(0.3 / 1.89, 0.16, 0.01) and rel(2 * yf * 0.3 / 1.894, 0.78, 0.005))
yg = brentq(lambda y: F(y) + 1, pi + 0.01, 6.2)
check("標準10 もとの1番目の禁制帯は 9.9E0〜18.9E0（幅 9.0E0）", rel(yg**2 - pi**2, 9.0, 0.01))

# ───────── 標準11：原子はなぜつぶれないのか（ħ²/2m = 0.0381、e²/4πε0 = 1.44）
r0 = 2 * C / 1.44
check("標準11 r0 = 0.053 nm、E = −13.6 eV", rel(r0, 0.053, 0.002) and rel(C / r0**2 - 1.44 / r0, -13.6, 0.002))
check("標準11 E = −(静電の半分)、運動エネルギーは 13.6 eV", rel(C / r0**2, 13.6, 0.002))
GN, mp_ = 6.67e-11, 1.67e-27
ratio = 1.44 * ev * 1e-9 / (GN * me * mp_)
check("標準11 電気の引力は重力の 2.3×10³⁹ 倍、重力だけの原子の大きさは 1.2×10²⁹ m（ħ²/(G m² M) と一致）", rel(ratio, 2.3e39, 0.02) and rel(r0 * 1e-9 * ratio, 1.2e29, 0.02) and rel(hb**2 / (GN * me**2 * mp_), 1.2e29, 0.02))
B, Cc, r_ = sp.symbols("B C_ r", positive=True)
check("標準11 最小の r は 2(ħ²/2m)/C で、引力の強さ C に反比例", zero(sp.solve(sp.diff(B / r_**2 - Cc / r_, r_), r_)[0] - 2 * B / Cc))
check("標準11 運動量を ħ/(2r) と見積もると −54 eV（4倍）：見積もりで分かるのは大きさの程度まで", rel(-1.44**2 / (4 * C / 4), -54, 0.01))

# ───────── 発展1：どんなに浅い井戸にも、束縛状態が1つ（ħ²/2m = 1）
def bound(Vf, lo, hi, V2=0.0, brk=None):
    """V→0（左）、V→V2（右）。いちばん低い束縛状態の κ左（なければ None）。"""
    def g(q):
        kr = math.sqrt(q * q + V2)
        s = solve_ivp(lambda s, y: [y[1], (Vf(s) + q * q) * y[0]], (lo, hi), [1.0, q], rtol=1e-10, atol=1e-13, max_step=(hi - lo) / 200)
        return s.y[1][-1] + kr * s.y[0][-1]
    if g(1e-9) >= 0:
        return None
    return brentq(g, 1e-9, 50)


shape = lambda s: 0.0 if abs(s) > 1 else (1 - abs(s)) * (1 + 0.8 * s)  # 左右非対称の谷
S = quad(lambda s: shape(s), -1, 1)[0]
for e in (0.2, 0.05, 0.01):
    kap = bound(lambda s: -e * shape(s), -1, 1)
    check(f"発展1 左右非対称の浅い谷（深さ {e}）：κ/(m∫|V|dx/ħ²) = {kap / (e * S / 2):.3f}", abs(kap / (e * S / 2) - 1) < 1.2 * e + 0.002)
kap = lowxi(0.1) * math.tan(lowxi(0.1))
check("発展1 有限井戸 R = 0.1：κa と (m/ħ²)∫|V|dx·a = R² が一致していく", rel(kap, 0.01, 0.01))
ks = sp.symbols("kappa0", positive=True)
V1s = sp.symbols("V1", positive=True)
kL = ks * (1 - V1s / (4 * ks**2))
kR = 2 * ks - kL
check("発展1 段のふもとのデルタ関数：κ左 + κ右 = 2κ0、κ右² − κ左² = 2mV1/ħ² の解は κ左 = κ0(1 − V1/4Eα)", zero(kR**2 - kL**2 - V1s))
check("発展1 束縛状態は V1 < 4Eα のときだけ、E = −Eα(1 − V1/4Eα)²。V1 = 2Eα で −Eα/4、V1 = 4Eα で 0", zero(kL.subs(V1s, 4 * ks**2)) and zero(kL.subs(V1s, 2 * ks**2) ** 2 - ks**2 / 4))
nar = lambda s: -2.0 / 0.002 if abs(s) < 0.001 else 0.0  # α に当たる面積 2 → κ0 = 1
def bstep(V1):
    def g(qq):
        kr = math.sqrt(qq * qq + V1)
        kin = math.sqrt(1000 - qq * qq)
        th = kin * 0.002
        y0, y1 = math.cos(th) + qq / kin * math.sin(th), -kin * math.sin(th) + qq * math.cos(th)
        return y1 + kr * y0
    return None if g(1e-9) >= 0 else brentq(g, 1e-9, 3)
check("発展1 細い四角い井戸で数値的に：V1 = 2Eα で κ左 ≈ 0.5κ0、V1 = 5Eα では束縛状態なし", abs(bstep(2.0) - 0.5) < 0.01 and bstep(5.0) is None)
f0 = solve_ivp(lambda s, y: [y[1], -0.05 * shape(s) * y[0]], (-1, 200), [1.0, 0.0], rtol=1e-9, atol=1e-12, max_step=0.5)
check("発展1 E = 0 の解（左で1）は右のどこかで0を横切る（傾き −(2m/ħ²)∫|V|dx 程度）", f0.y[0][-1] < 0 and rel(f0.y[1][-1], -0.05 * S, 0.03))

# ───────── 発展2：1個の電子が、2つの引力の中心を結びつける（κ0 = 1、Eα = 1）
def yp(s):
    return brentq(lambda y: y - 1 - math.exp(-y * s), 1, 2.0000001)


def ym(s):
    return brentq(lambda y: y - 1 + math.exp(-y * s), 1e-9 + 1e-3 * (s > 1.01), 1.0) if s > 1 else None


check("発展2 κ0d = 2：κ/κ0 = 1.109（偶）、0.797（奇）、E = −1.23Eα、−0.635Eα", rel(yp(2), 1.109, 0.001) and rel(ym(2), 0.797, 0.001) and rel(yp(2) ** 2, 1.23, 0.002) and rel(ym(2) ** 2, 0.635, 0.002))
def twodelta(y, s):  # つなぎの条件を使わず、x = 0 から x = s へ解をつないで、右で減る解になっているかを見る
    f, d = 1.0, y - 2.0
    f, d = f * math.cosh(y * s) + d * math.sinh(y * s) / y, f * y * math.sinh(y * s) + d * math.cosh(y * s)
    return (d - 2 * f) + y * f


check("発展2 κ = κ0(1 ± e^{-κd}) の解は、2つのデルタ関数の束縛状態になっている", all(abs(twodelta(y, s)) < 1e-6 for s in (2, 3) for y in (yp(s), ym(s))))
check("発展2 d → 0 で E → −4Eα（強さ2倍のデルタ関数）、d → ∞ で −Eα", rel(yp(1e-6) ** 2, 4, 1e-4) and rel(yp(40) ** 2, 1, 1e-6))
check("発展2 奇関数の束縛状態は κ0d > 1 のときだけ", min(y - 1 + math.exp(-y * 0.98) for y in np.linspace(1e-3, 1, 500)) > 0 and min(y - 1 + math.exp(-y * 1.02) for y in np.linspace(1e-3, 1, 500)) < 0)
check("発展2 κ0d = 6：差は 4Eα e^{-κ0d} = 0.0099Eα", rel(yp(6) ** 2 - ym(6) ** 2, 4 * math.exp(-6), 0.001) and rel(4 * math.exp(-6), 0.0099, 0.002))
kk0 = 1 / math.sqrt(C)
check("発展2 遠いときの周期 (πħ/2Eα)e^{κ0d}（κ0d = 6）", rel(pi * 6.59e-16 / 2 * math.exp(6), 4.2e-13, 0.01))
check("発展2 Eα = 1.0 eV：κ0 = 5.12 /nm、κ0d = 2 は d = 0.39 nm", rel(kk0, 5.12, 0.001) and rel(2 / kk0, 0.39, 0.002))
Fd = lambda s, yf_: -(-yf_(s + 1e-5) ** 2 + yf_(s - 1e-5) ** 2) / 2e-5 * kk0
y = yp(2)
check("発展2 偶の状態の力は引力で、2Eακ0 y²(y−1)/(1+s(y−1)) = 1.13 eV/nm = 1.8×10⁻¹⁰ N", rel(-Fd(2, yp), 2 * kk0 * y * y * (y - 1) / (1 + 2 * (y - 1)), 1e-4) and rel(-Fd(2, yp), 1.13, 0.005) and rel(1.13 * ev / 1e-9, 1.8e-10, 0.01))
check("発展2 奇の状態では反発する", Fd(2, ym) > 0 and Fd(5, ym) > 0 and Fd(5, yp) < 0)
check("発展2 往復の周期 2πħ/ΔE：κ0d = 2 で 7.0×10⁻¹⁵ s、6（d = 1.17 nm）で 4.2×10⁻¹³ s", rel(4.14e-15 / (yp(2) ** 2 - ym(2) ** 2), 7.0e-15, 0.01) and rel(4.14e-15 / (4 * math.exp(-6)), 4.2e-13, 0.01) and rel(6 / kk0, 1.17, 0.002))

# ───────── 発展3：壁を N 枚並べると
def Mn(P_, y):
    g = P_ / y
    return np.array([[(1 - 1j * g) * cmath.exp(1j * y), -1j * g * cmath.exp(-1j * y)], [1j * g * cmath.exp(1j * y), (1 + 1j * g) * cmath.exp(-1j * y)]])


def TN(P_, y, N):
    return 1 / abs(np.linalg.matrix_power(Mn(P_, y), N)[1, 1]) ** 2


def TNf(P_, y, N):
    Ka = cmath.acos(math.cos(y) + P_ / y * math.sin(y))
    return 1 / (1 + (P_ / y) ** 2 * abs(cmath.sin(N * Ka) / cmath.sin(Ka)) ** 2)


check("発展3 1/T_N = 1 + g²(sin NKa/sin Ka)²（帯の中でも禁制帯でも）", all(rel(TN(3, y, N), TNf(3, y, N), 1e-8) for y in (2.2, 4.0, 5.0, 7.3) for N in (1, 2, 5, 9)))
check("発展3 N = 1 はデルタ関数の透過率 1/(1+g²)", rel(TN(3, 5.0, 1), 1 / (1 + 0.36), 1e-12))
check("発展3 ka = 4.0（禁制帯。右辺 −1.22）：1枚 0.64、5枚 0.0051、10枚 7×10⁻⁶", rel(F(4.0), -1.22, 0.002) and rel(TN(3, 4.0, 1), 0.64, 1e-6) and rel(TN(3, 4.0, 5), 0.0051, 0.01) and rel(TN(3, 4.0, 10), 7.4e-6, 0.01))
check("発展3 sin5θ/sinθ = 16c⁴−12c²+1 を手で使っても同じ値（c = −1.22、−0.29）", all(rel(1 / (1 + (3 / y) ** 2 * (16 * cc_**4 - 12 * cc_**2 + 1) ** 2), TN(3, y, 5), tol) for y, cc_, tol in ((4.0, -1.22, 0.02), (5.0, -0.29, 0.001))))
check("発展3 1枚の透過率を5回かけると 0.11 と 0.21（正しくない見積もり）", rel(0.64**5, 0.11, 0.03) and rel(0.7353**5, 0.21, 0.03))
check("発展3 ka = 5.0（許容帯。右辺 −0.29）：1枚 0.74、5枚 0.997、10枚 0.99", rel(F(5.0), -0.29, 0.01) and rel(TN(3, 5.0, 1), 0.74, 0.01) and rel(TN(3, 5.0, 5), 0.997, 0.001) and rel(TN(3, 5.0, 10), 0.99, 0.005))
qa = math.acosh(1.22125)
check("発展3 禁制帯では T_N ≈ (4 sinh²qa/g²)e^{-2Nqa}（ka = 4.0 で qa = 0.65）", rel(qa, 0.65, 0.01) and rel(TN(3, 4.0, 10), 4 * math.sinh(qa) ** 2 / 0.5625 * math.exp(-20 * qa), 0.01))
ys = np.linspace(1.9766, pi - 1e-4, 60001)
tv = np.array([TNf(3, y, 5) for y in ys])
pk = [i for i in range(1, len(ys) - 1) if tv[i] > tv[i - 1] and tv[i] > tv[i + 1] and tv[i] > 0.99999]
check("発展3 1つの帯に T = 1 の山は N−1 個（N = 5 で4個）", len(pk) == 4)
y2 = brentq(F, 2, 3)
check("発展3 2枚の壁は、1枚では 40% しか通さない ka = 2.46（tan ka = −1/g）で、すべて通す", rel(TN(3, y2, 2), 1.0, 1e-9) and rel(TN(3, y2, 1), 0.40, 0.01) and rel(math.tan(y2), -y2 / 3, 1e-9))

# ───────── 発展4：節が1つあると、下限はどこまで上がるか
u, cc, L_ = sp.symbols("u c Lambda", positive=True)
psi = u * sp.exp(-u**2) * (1 + 0.7 * u**2)  # 奇関数の例
I0 = 2 * sp.integrate(sp.expand(psi**2), (u, 0, sp.oo))
X2 = 2 * sp.integrate(sp.expand(u**2 * psi**2), (u, 0, sp.oo)) / I0
P2 = 2 * sp.integrate(sp.expand(sp.diff(psi, u) ** 2), (u, 0, sp.oo)) / I0
Jc = 2 * sp.integrate(sp.expand(sp.expand(sp.diff(psi, u) + cc * u * psi - psi / u) ** 2), (u, 0, sp.oo)) / I0
check("発展4 奇関数では ∫|ψ' + cxψ − ψ/x|² dx = ⟨p²⟩/ħ² + c²⟨x²⟩ − 3c（例で確かめ）", abs(float(sp.N((Jc - (P2 + cc**2 * X2 - 3 * cc)).subs(cc, 1.37)))) < 1e-12)
check("発展4 判別式 9 − 4σx²σp²/ħ² ≤ 0 から σxσp ≥ 3ħ/2（例の値は 3/2 以上）", float(sp.N(sp.sqrt(X2 * P2))) >= 1.5)
ph1 = u * sp.exp(-u**2 / 2)
check("発展4 等号は x e^{-cx²/2}（振動子の n = 1）で、σxσp = 3ħ/2", zero(sp.diff(ph1, u) + u * ph1 - ph1 / u))
sw = math.sqrt(1 / 12 - 1 / (8 * pi**2)) * 2 * pi
check("発展4 無限井戸の n = 2 は 1.67ħ ≥ 1.5ħ、n = 1 は 0.57ħ ≥ 0.5ħ", rel(sw, 1.67, 0.002) and rel(math.sqrt(1 / 12 - 1 / (2 * pi**2)) * pi, 0.568, 0.002))
Lb = lambda A: 3 * (A / 2) ** (2 / 3)
check("発展4 V = λx⁴：下限は 0.75 と 3.24（(ħ²/2m)^{2/3}λ^{1/3} 単位）", rel(Lb(1 / 4), 0.75, 1e-9) and rel(Lb(9 / 4), 3.24, 0.002))
g4 = np.linspace(-6, 6, 6001)
e4, _ = levels(lambda s: s**4, g4, 2)
check("発展4 数値で解いた値は 1.06 と 3.80（下限の 1.41 倍と 1.17 倍）", rel(e4[0], 1.06, 0.002) and rel(e4[1], 3.80, 0.002) and rel(e4[0] / 0.75, 1.41, 0.005) and rel(e4[1] / Lb(9 / 4), 1.17, 0.005))

# ───────── 発展5：とても遅い粒子は、井戸の前で引き返す（V0 = 3.81 eV、√(2mV0)/ħ = 10 /nm）
def Tw(E, L):
    kp = math.sqrt((E + 3.81) / C)
    return 1 / (1 + 3.81**2 * math.sin(kp * L) ** 2 / (4 * E * (E + 3.81)))


Es = 3.81 * math.sin(2.5) ** 2 / 4
check("発展5 L = 0.25 nm：θ0 = 2.5、E* = V0 sin²θ0/4 = 0.34 eV、E = 0.0038 eV で T = 0.011", rel(Es, 0.34, 0.005) and rel(Tw(0.00381, 0.25), 0.011, 0.01) and rel(Tw(0.00381, 0.25), 0.00381 / (0.00381 + Es), 0.01))
check("発展5 θ0 = π（L = 0.314 nm）では、E = 0.0038 eV でも T = 0.9994（1 − π²E/16V0）", rel(Tw(0.00381, 0.1 * pi), 0.9994, 1e-4) and rel(1 - Tw(0.00381, 0.1 * pi), pi**2 / 16 * 0.001, 0.01))
check("発展5 T(E→0)：L = 0.25 nm で 0、θ0 = π で 1、浅い井戸の E* は Eα = mα²/2ħ²", Tw(1e-7, 0.25) < 1e-5 and Tw(1e-7, 0.1 * pi) > 0.999999 and rel(3.81 * math.sin(0.02) ** 2 / 4, (3.81 * 0.002) ** 2 / (4 * C), 0.001))
check("発展5 θ0 = nπ は、有限井戸（幅 L = 2a、R = θ0/2 = nπ/2）で次の束縛状態が生まれる深さ", math.ceil(2 * (pi / 2 * 0.999) / pi) == 1 and math.ceil(2 * (pi / 2 * 1.001) / pi) == 2)
check("発展5 もう少し速い電子（E = 0.38 eV）では、0.25 nm の井戸も 64% 通す", rel(Tw(0.381, 0.25), 0.64, 0.005))

# ───────── 総合1：原子を1つずつ並べて、電子の帯をのぞく
check("総合1 (1) 3.81 eV の深さ → κ = 10.0 /nm、密度が 1/e になる深さ 0.050 nm", rel(math.sqrt(3.81 / C), 10.0, 1e-9))
check("総合1 (2) 0.10 nm 遠ざけると e^{-2} = 0.14 倍、電流 2% は 1.0 pm", rel(math.exp(-2), 0.14, 0.04) and rel(math.log(1.02) / 20 * 1000, 1.0, 0.02))
M, w = 1.0e-25, 1.0e13
ls = math.sqrt(hb / (M * w))
check("総合1 (3) σ = 7.3 pm、ħω = 6.6 meV、5 K で e^{-15} ≈ 2×10⁻⁷、σ = 1.0 pm なら運動エネルギーは 0.087 eV 以上", rel(ls / math.sqrt(2), 7.3e-12, 0.01) and rel(hb * w / ev, 6.6e-3, 0.005) and rel(hb * w / (kB * 5), 15.3, 0.01) and rel(math.exp(-15.3), 2.3e-7, 0.02) and rel(hb**2 / (8 * M * 1e-24) / ev, 0.087, 0.005))
al = 1.905 * 0.10
k1 = al / (2 * C)
check("総合1 (4) R² = 0.125（束縛状態1つ）、α = 0.1905 eV·nm、κ0 = 2.5 /nm、E = −0.24 eV", rel(1.905 * 0.05**2 / C, 0.125, 1e-9) and rel(k1, 2.5, 1e-9) and rel(C * k1**2, 0.24, 0.01))
y = lowxi(math.sqrt(0.125))
check("総合1 (4) 正確に解くと −0.20 eV（デルタ関数とみなす誤差は 0.03 eV ほど）", rel(C * (y * math.tan(y) / 0.05) ** 2, 0.205, 0.005))
yB = brentq(lambda z: z * math.tanh(z / 2) - 0.75, 0.1, 5)
yT = brentq(lambda z: z / math.tan(z / 2) - 0.75, 1, 3.1)
fc = lambda z: math.cosh(z) - 0.75 * math.sinh(z) / z
check("総合1 (5) 帯の底 x tanh(x/2) = 0.75 → x = 1.31、E = −0.72 eV（右辺ちょうど1）", rel(yB, 1.31, 0.003) and abs(fc(yB) - 1) < 1e-10 and rel(C * (yB / 0.3) ** 2, 0.72, 0.005))
check("総合1 (6) 帯の上の端 x cot(x/2) = 0.75 → x = 2.57、E = 2.8 eV（右辺ちょうど −1）", rel(yT, 2.57, 0.003) and abs(math.cos(yT) - 0.75 * math.sin(yT) / yT + 1) < 1e-10 and rel(C * (yT / 0.3) ** 2, 2.8, 0.005))


def chain(N, a_=0.3):
    G = 2 * k1

    def g(E):
        q = math.sqrt(-E / C)
        f, d = 1.0, q
        for j in range(N):
            d -= G * f
            if j < N - 1:
                c, s = math.cosh(q * a_), math.sinh(q * a_)
                f, d = f * c + d * s / q, f * q * s + d * c
        return d + q * f
    Es_ = np.linspace(-0.9, -1e-4, 3000)
    vv = [g(E) for E in Es_]
    return [brentq(g, Es_[i], Es_[i + 1]) for i in range(2999) if vv[i] * vv[i + 1] < 0]


ch = chain(20)
check(f"総合1 (7) 20個の列の下から3番目は、いちばん下より 0.070 eV 上（{ch[2] - ch[0]:.4f}）", rel(ch[2] - ch[0], 0.070, 0.01))
Leff = math.sqrt(8 * C * pi**2 / 0.070)
check("総合1 (7) E3 − E1 = 8·π²ħ²/2mL² から L = 6.6 nm、列 6.0 nm ＋ しみ出し 0.23 nm × 2 = 6.5 nm", rel(Leff, 6.6, 0.01) and rel(1 / math.sqrt(0.72 / C), 0.23, 0.01) and rel(6.0 + 2 * 0.23, 6.5, 0.01))
fk = lambda E: math.cosh(math.sqrt(-E / C) * 0.3) - 0.75 * math.sinh(math.sqrt(-E / C) * 0.3) / (math.sqrt(-E / C) * 0.3)
Ek = brentq(lambda E: fk(E) - math.cos(0.5 * 0.3), -0.75, -0.6)
check("総合1 (7) 帯の底の近くの E−K は、自由な電子と 1.5% しか違わない", rel((Ek + C * (yB / 0.3) ** 2) / (C * 0.25), 0.985, 0.002))
check("総合1 (8) 電子を σ = 0.15 nm に閉じこめると運動エネルギーは 0.42 eV 以上", rel(C / (4 * 0.15**2), 0.42, 0.01))
check("総合1 (8) 1個の原子 −0.24 eV → 列の底 −0.72 eV（0.48 eV 下がる）", rel(C * (yB / 0.3) ** 2 - C * k1**2, 0.48, 0.02))

# ───────── 読み物（r39.md）で使う数値
check("読み物 1章 波数が 0.6 倍になる段（V0 = 0.64E）：r = 1/4、R = 1/16 = 6%", rel(1 - 0.36, 0.64, 1e-9) and rel((1 - 0.6) / (1 + 0.6), 0.25, 1e-9) and rel(1 / 16, 0.06, 0.05))
check("読み物 1章 E = 10V0 では R = 0.07%", rel(((1 - math.sqrt(0.9)) / (1 + math.sqrt(0.9))) ** 2, 7e-4, 0.02))
check("読み物 2章 κ = 10 /nm なら 0.10 nm 厚くするごとに約 1/7", rel(math.exp(2), 7.4, 0.005))
check("読み物 2章 κ = 10 /nm、厚さ 0.50 nm：電子は e^{-10} = 4.5×10⁻⁵、陽子（κ は 43 倍）は 10^{-186}", rel(math.exp(-10), 4.5e-5, 0.01) and rel(math.sqrt(1836), 43, 0.005) and rel(10 * math.sqrt(1836) / math.log(10), 186, 0.002))
check("読み物 3章 R = 4 の井戸の3つの準位は、無限井戸（0.154, 0.617, 1.39）より低い 0.098, 0.383, 0.808", all(rel((z / 4) ** 2, e, 0.005) for z, e in ((1.2524, 0.098), (2.4746, 0.383), (3.5953, 0.808))) and all(rel((n * pi / 2) ** 2 / 16, e, 0.005) for n, e in ((1, 0.154), (2, 0.617), (3, 1.39))))
sg = np.linspace(0.3, 2, 100001)
ee = 1 / (8 * sg**2) + sg**2 / 2
check("読み物 4章 1/(8s²) + s²/2 は s = 1/√2 で最小 1/2。s = 1/2 と 1 では、どちらも 0.625", rel(sg[ee.argmin()], 1 / math.sqrt(2), 1e-4) and rel(ee.min(), 0.5, 1e-6) and 1 / (8 * 0.25) + 0.125 == 0.625 and 1 / 8 + 0.5 == 0.625)
check("読み物 5章 P = 3：ka = π/2 の右辺 6/π = 1.91（とれない）、3π/2 の右辺 −0.64（とれる）", rel(F(pi / 2), 1.91, 0.001) and rel(F(3 * pi / 2), -0.64, 0.01))
check("読み物 6章 1 mg のちりを 1 μm に決めても、速さの広がりの下限は 5×10⁻²³ m/s。電子を 0.1 nm に決めると 6×10⁵ m/s", rel(hb / (2 * 1e-6 * 1e-6), 5e-23, 0.06) and rel(hb / (2 * 1e-10 * me), 5.8e5, 0.01))
check("読み物 図2.3 の式：1/T = 1 + sin²(3√(ε−1))/(4ε(ε−1)) は ε = 1 + π²/9 = 2.1 で T = 1", rel(1 + pi**2 / 9, 2.1, 0.005) and abs(math.sin(3 * math.sqrt(pi**2 / 9))) < 1e-12)


def shoot(e, X=3.5):
    """R = 4 の有限井戸（a = 1、V0 = 16）で、左の遠くから 0 に近づく解を x = X までのばした値。"""
    kk_s, q_s = math.sqrt(16 * e), math.sqrt(16 * (1 - e))
    f_, d_ = 1.0, q_s
    f_, d_ = f_ * math.cos(2 * kk_s) + d_ * math.sin(2 * kk_s) / kk_s, -f_ * kk_s * math.sin(2 * kk_s) + d_ * math.cos(2 * kk_s)
    return f_ * math.cosh(q_s * (X - 1)) + d_ / q_s * math.sinh(q_s * (X - 1))


e1 = (brentq(lambda y: y * math.tan(y) - math.sqrt(16 - y * y), 0.5, 1.5) / 4) ** 2
check("読み物 図3.1 R = 4 の井戸で、E が E1 より低いと上へ、高いと下へはずれる", rel(e1, 0.098, 0.005) and shoot(e1 * 0.98) > 1 and shoot(e1 * 1.02) < -1 and abs(shoot(e1)) < 0.01)
mu_ = 6 / pi + math.sqrt((6 / pi) ** 2 - 1)
check("読み物 図5.2 P = 3、ka = π/2 の倍率は 3.5（積は 1）", rel(mu_, 3.5, 0.015) and rel(max(abs(np.linalg.eigvals(Mn(3, pi / 2)))), mu_, 1e-9) and rel(abs(np.linalg.eigvals(Mn(3, 3 * pi / 2))[0]), 1.0, 1e-9))
check("読み物 6章 積（ħ 単位）：ガウス型 0.5、点の井戸 1/√2 = 0.71、箱のいちばん下 0.57", rel(1 / math.sqrt(2), 0.71, 0.005) and rel(math.sqrt(1 / 12 - 1 / (2 * pi**2)) * pi, 0.57, 0.005))
check("読み物 4章 窒素の振動：300 K で n = 1 の割合 e^{-3390/300} ≈ 1×10⁻⁵（10万個に1個）", rel(math.exp(-11.3), 1.24e-5, 0.01))

print("OK 合計" if ng == 0 else "NG 合計", ng, "件の NG")
sys.exit(1 if ng else 0)
