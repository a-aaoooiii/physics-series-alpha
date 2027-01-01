"""問題集 第30巻の目次案（/tmp/plans/p30.md）と読み物の目次案（/tmp/plans/r30.md）に書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。
単位：とくに断らないところは、質量・運動量・エネルギーを MeV（c = 1）で扱う。"""
import math
import random
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp

pi = math.pi
c = 3.0e8
e = 1.60e-19
eps0 = 8.85e-12
me = 9.11e-31
mp = 1.67e-27
sT = 6.65e-29
YR = 3.16e7
ME, MP, MPI, MPI0, MMU = 0.511, 938.3, 139.6, 135.0, 105.7
ng = 0


def check(name, cond):
    global ng
    ok = bool(cond)
    print(("OK " if ok else "NG ") + name)
    if not ok:
        ng += 1


def rel(a, b, tol=0.01):
    return abs(a - b) <= tol * abs(b)


def zero(x):
    return sp.simplify(x) == 0


def dot(a, b):
    return -a[0] * b[0] + a[1] * b[1] + a[2] * b[2] + a[3] * b[3]


def boost(a, bt):
    g = 1 / math.sqrt(1 - bt * bt)
    return (g * (a[0] - bt * a[1]), g * (a[1] - bt * a[0]), a[2], a[3])


def gam(b):
    return 1 / math.sqrt(1 - b * b)


deg = math.degrees
random.seed(30)

# ───────── 基本1：三角形のいちばん長い辺
A, B = (5, 4, 0, 0), (5, -3, 0, 0)
S = tuple(x + y for x, y in zip(A, B))
check("基本1 A・A = −9、B・B = −16（長さ 3 と 4）", dot(A, A) == -9 and dot(B, B) == -16)
check("基本1 A + B = (10, 1)、長さ √99 ≈ 9.95 > 7", S[:2] == (10, 1) and dot(S, S) == -99 and rel(math.sqrt(99), 9.95, 1e-3))
check("基本1 定規で測ると √41 ≈ 6.40、√34 ≈ 5.83、√101 ≈ 10.05",
      rel(math.sqrt(41), 6.40, 1e-3) and rel(math.sqrt(34), 5.83, 1e-3) and rel(math.sqrt(101), 10.05, 1e-3))
ok = True
for _ in range(2000):
    v1, v2 = [[random.uniform(-3, 3) for _ in range(3)] for _ in range(2)]
    a, b = random.uniform(0.1, 5), random.uniform(0.1, 5)
    P1 = (math.sqrt(a * a + sum(x * x for x in v1)), *v1)
    P2 = (math.sqrt(b * b + sum(x * x for x in v2)), *v2)
    ok &= dot(P1, P2) <= -a * b + 1e-9
    T = tuple(x + y for x, y in zip(P1, P2))
    ok &= math.sqrt(-dot(T, T)) >= a + b - 1e-9
check("基本1 未来向きの時間的な2本では A・B ≦ −ab、長さの和 ≦ 和の長さ（乱数2000組）", ok)
check("基本1 質量 3・4、速さ 0.8c・0.6c（逆向き）と読むと、組の不変質量は 9.95、増えた分 2.95",
      rel(4 / 5, 0.8) and rel(3 / 5, 0.6) and rel(math.sqrt(99) - 7, 2.95, 2e-3))

# ───────── 基本2：エネルギーの保存だけから
check("基本2 反例 A = (0,1,0,0) → β = 0.6 で (−0.75, 1.25, 0, 0)", np.allclose(boost((0, 1, 0, 0), 0.6), (-0.75, 1.25, 0, 0)))
D0, D1, bt = sp.symbols("D0 D1 beta", real=True)
gs = 1 / sp.sqrt(1 - bt**2)
check("基本2 Δ'^0 = γ(Δ^0 − βΔ^1)：Δ^0 = Δ'^0 = 0 なら Δ^1 = 0", sp.solve([(gs * (D0 - bt * D1)).subs(bt, sp.Rational(3, 5)), D0], [D0, D1]) == {D0: 0, D1: 0})
check("基本2 逆：Δ^1 = Δ'^1 = 0 なら Δ^0 = 0", sp.solve([(gs * (D1 - bt * D0)).subs(bt, sp.Rational(3, 5)), D1], [D0, D1]) == {D0: 0, D1: 0})
mA, mB, u1, u2, V = sp.symbols("m_A m_B u1 u2 V")
check("基本2 ガリレイ変換では Σmu' = Σmu − VΣm", zero(mA * (u1 - V) + mB * (u2 - V) - (mA * u1 + mB * u2 - V * (mA + mB))))
rng = np.random.default_rng(1)
T4 = rng.normal(size=(4, 4))
T4 = T4 + T4.T
L = np.array([[1.25, -0.75, 0, 0], [-0.75, 1.25, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]])
T4b = L @ T4 @ L.T
check("基本2 対称な4元テンソルは、変換しても対称", np.allclose(T4b, T4b.T))

# ───────── 基本3：光との競走
x = sp.symbols("x", positive=True)
check("基本3 1 − u/c ≈ (mc²/E)²/2", sp.series(1 - sp.sqrt(1 - x**2), x, 0, 4).removeO() == x**2 / 2)
r_ = 0.511 / 5110
check("基本3 5.11 GeV の電子：mc²/E = 1.0e-4、3.0 km で 5.0e-14 s、15 μm", rel(r_, 1e-4) and rel(3000 / (2 * c) * r_**2, 5.0e-14) and rel(3000 / 2 * r_**2, 15e-6))
Lc = 1.6e5 * YR
check("基本3 16万光年を光が進む時間 ≈ 5.1e12 s", rel(Lc, 5.1e12))
coef = Lc / 2 * (1 / 10**2 - 1 / 30**2)
check("基本3 到着の差 = 2.2e10 s × (mc²/MeV)²", rel(coef, 2.2e10, 0.03))
check("基本3 差が 10 s 以内なら mc² ≦ 2.1e-5 MeV = 21 eV", rel(math.sqrt(10 / coef), 2.1e-5))
check("基本3 上限は電子の約2万4千分の1", rel(0.511 / math.sqrt(10 / coef), 2.4e4, 0.02))

# ───────── 基本4：E と p のグラフの傾き
for pc_, E_ in ((sp.Rational(3, 4), sp.Rational(5, 4)), (sp.Rational(4, 3), sp.Rational(5, 3)), (sp.Rational(12, 5), sp.Rational(13, 5))):
    check(f"基本4 pc = {pc_} mc² で E = {E_} mc²、傾き u/c = {pc_/E_}", sp.sqrt(1 + pc_**2) == E_)
P_, m_, c_ = sp.symbols("p m c", positive=True)
Es = sp.sqrt((P_ * c_) ** 2 + (m_ * c_**2) ** 2)
check("基本4 dE/dp = pc²/E = u", zero(sp.diff(Es, P_) - P_ * c_**2 / Es))
check("基本4 ニュートン力学の放物線：1.28、1.89、3.88", rel(1 + (3 / 4) ** 2 / 2, 1.28, 3e-3) and rel(1 + (4 / 3) ** 2 / 2, 1.89, 3e-3) and rel(1 + 2.4**2 / 2, 3.88, 3e-3))
check("基本4 放物線の傾きは pc > mc² で1をこえる", sp.solve(sp.Eq(sp.diff(1 + x**2 / 2, x), 1), x) == [1])
check("基本4 直角三角形：sinα = u/c、cosα = 1/γ（3:4:5 で 0.6、0.8 = 1/1.25）", rel(1 / gam(0.6), 0.8, 1e-9))

# ───────── 基本5：走ると重くなるのは、何の質量か
N, Ep = 3.0e14, 7.0e12
Etot = N * Ep * e
check("基本5 ビームの全エネルギー 3.4e8 J", rel(Etot, 3.4e8, 0.02))
check("基本5 輪をまわる集まりの質量 3.7e-9 kg", rel(Etot / c**2, 3.7e-9))
check("基本5 陽子の質量の和 5.0e-13 kg", rel(N * mp, 5.0e-13))
check("基本5 比は γ ≈ 7.5e3（Etot/c² ÷ Nm と、7.0 TeV ÷ 0.938 GeV）", rel(7.0e6 / MP, 7.5e3) and rel(Etot / c**2 / (N * mp), 7.5e3, 0.01))
p1 = (gam(0.6), gam(0.6) * 0.6, 0, 0)
Pn = tuple(5 * k for k in p1)
check("基本5 同じ向きに同じ速さで走る5個の不変質量は 5m", rel(math.sqrt(-dot(Pn, Pn)), 5, 1e-9))

# ───────── 基本6：3つの光のうち、兄弟はどれか
E1, E2, E3 = 250.0, 153.0, 380.0
c12, c13, c23 = 0.238, 1.965, 1.904
M12, M13, M23 = (math.sqrt(2 * a * b * k) for a, b, k in ((E1, E2, c12), (E1, E3, c13), (E2, E3, c23)))
check("基本6 組の不変質量 135、611、471 MeV/c²", rel(M12, 135, 3e-3) and rel(M13, 611, 2e-3) and rel(M23, 471, 2e-3))
check("基本6 M123² = M12² + M13² + M23²、783 = エネルギーの和", rel(math.sqrt(M12**2 + M13**2 + M23**2), 783, 1e-3) and E1 + E2 + E3 == 783)
a12, a13, a23 = (deg(math.acos(1 - k)) for k in (c12, c13, c23))
check("基本6 3つの角の和は 360°（運動量の和が0）", abs(a12 + a13 + a23 - 360) < 0.3)
check("基本6 角はおよそ 40°、165°、155°", rel(a12, 40.4, 5e-3) and rel(a13, 165, 5e-3) and rel(a23, 155, 5e-3))
check("基本6 運動量の三角形がとじる", abs(E1**2 + E2**2 + 2 * E1 * E2 * (1 - c12) - E3**2) < 0.005 * E3**2)
check("基本6 E1 を1%大きく測ると M12 は0.5%ずれる", rel(math.sqrt(1.01) - 1, 0.005))

# ───────── 基本7：止まるまでの距離と時間
be = sp.symbols("b", positive=True)
g_ = 1 / sp.sqrt(1 - be**2)
check("基本7 D/T = K/p = γu/(γ+1)", zero((g_ - 1) / (g_ * be) - g_ * be / (g_ + 1)))
check("基本7 遅いとき u/2、速いとき u に近づく", sp.limit((g_ / (g_ + 1)), be, 0) == sp.Rational(1, 2) and sp.limit(g_ / (g_ + 1), be, 1, "-") == 1)
us = [q / math.sqrt(1 + q * q) for q in (2.4, 1.8, 1.2, 0.6)]
check("基本7 t/T = 0, 1/4, 1/2, 3/4 で u/c = 0.92, 0.87, 0.77, 0.51", all(rel(a, b, 0.01) for a, b in zip(us, (0.92, 0.87, 0.77, 0.51))))
check("基本7 12c/13（γ = 13/5）で平均の速さは 2c/3、ニュートン力学なら 0.46c", rel(gam(12 / 13), 2.6, 1e-9) and rel(2.6 * 12 / 13 / 3.6, 2 / 3, 1e-9) and rel(6 / 13, 0.46))
avg = quad(lambda s: 2.4 * (1 - s) / math.sqrt(1 + (2.4 * (1 - s)) ** 2), 0, 1)[0]
check("基本7 平均の速さを u-t グラフの面積でも確かめる", rel(avg, 2 / 3, 1e-6))
ua, ub = (math.sqrt(1 - (0.938 / E) ** 2) for E in (10, 20))
check("基本7 10 GeV と 20 GeV の陽子：速さの差 0.3%、止まる距離は 2.1 倍", rel(ub / ua - 1, 0.0033, 0.05) and rel((20 - 0.938) / (10 - 0.938), 2.1))

# ───────── 基本8：押した向きには、加速しない
check("基本8 tanθ_a = γ² tanα：45°で押すと、0.6c で 57°、0.8c で 70°", rel(deg(math.atan(25 / 16)), 57.4, 2e-3) and rel(deg(math.atan(25 / 9)), 70.2, 2e-3))
F = np.array([math.cos(pi / 4), math.sin(pi / 4)])
for b_, want in ((0.6, 57.4), (0.8, 70.2)):
    h = 1e-6
    p0 = np.array([gam(b_) * b_, 0.0])
    p2 = p0 + F * h
    du = p2 / math.sqrt(1 + p2 @ p2) - np.array([b_, 0])
    check(f"基本8 dp/dt = F を直接差分にしても {want}°（{b_}c）", rel(deg(math.atan2(du[1], du[0])), want, 3e-3))
check("基本8 ずれの角がいちばん大きいのは tanα = 1/γ。0.8c で α = 31°、ずれ 28°（もう一歩）",
      rel(deg(math.atan(0.6)), 31.0, 5e-3) and rel(deg(math.atan(8 / 15)), 28.1, 3e-3)
      and rel(max(math.atan(25 / 9 * math.tan(a)) - a for a in np.linspace(0.01, 1.5, 3000)), math.atan(8 / 15), 1e-4))

# ───────── 基本9：真後ろに返る光の上限


def Eb(E, th=pi):
    return 1 / (1 / E + (1 - math.cos(th)) / 511)


check("基本9 上限 mc²/(1−cosθ)：180°で 256 keV、90°で 511 keV、60°で 1022 keV",
      rel(511 / 2, 256, 3e-3) and rel(Eb(1e12, pi / 2), 511, 1e-6) and rel(Eb(1e12, pi / 3), 1022, 1e-6))
check("基本9 180°：E = 256, 511, 1022, 5110 keV → 128, 170, 204, 243 keV", all(rel(Eb(a), b, 4e-3) for a, b in ((255.5, 128), (511, 170), (1022, 204), (5110, 243))))
check("基本9 90°：→ 170, 256, 341, 465 keV", all(rel(Eb(a, pi / 2), b, 4e-3) for a, b in ((255.5, 170), (511, 256), (1022, 341), (5110, 465))))
check("基本9 線源 1.17、1.33、2.61 MeV の真後ろの光は 210、214、233 keV", all(rel(Eb(a), b, 3e-3) for a, b in ((1170, 210), (1330, 214), (2610, 233))))
check("基本9 線源のエネルギーは 2.2 倍ちがうのに、返る光は 11% しか違わない", rel(2610 / 1170, 2.2, 0.02) and rel(Eb(2610) / Eb(1170) - 1, 0.11, 0.02))
check("基本9 波長では λ' ≧ 2h/(mc) = 4.86 pm（1240/0.00486 ≈ 255 keV）", rel(2 * 2.43, 4.86, 1e-9) and rel(1240 / 0.00486 / 1e3, 255, 2e-3))
check("基本9 可視光（2.5 eV）が失う割合は 2E/mc² ≈ 1.0e-5", rel(1 - Eb(2.5e-3) / 2.5e-3, 1.0e-5, 0.03))

# ───────── 標準1：だれが測ったエネルギーか
pt = (math.sqrt(1 + 0.3**2 + 0.7**2), 0.3, 0.7, 0)
Uo = tuple(gam(0.6) * k for k in (1, 0.6, 0, 0))
check("標準1 −p·U は、その観測者の系の p^0 c に等しい", rel(-dot(pt, Uo), boost(pt, 0.6)[0], 1e-12))
s3 = math.sqrt(3)
UA = tuple(gam(0.8) * k for k in (1, 0.8, 0, 0))
UB = tuple(gam(0.8) * k for k in (1, -0.4, 0.4 * s3, 0))
UC = tuple(gam(0.8) * k for k in (1, -0.4, -0.4 * s3, 0))
check("標準1 120° ずつに 0.80c で離れる3そう：どの2そうも γ_相対 = (25/9)×1.32 = 11/3",
      all(rel(-dot(a, b), 11 / 3, 1e-12) for a, b in ((UA, UB), (UB, UC), (UC, UA))) and rel(25 / 9 * 1.32, 11 / 3, 1e-12))
check("標準1 相対の速さ 4√7/11 c = 0.96c、引き算なら 0.80√3 = 1.39c",
      rel(math.sqrt(1 - 9 / 121), 4 * math.sqrt(7) / 11, 1e-12) and rel(4 * math.sqrt(7) / 11, 0.96, 3e-3) and rel(0.8 * s3, 1.39, 4e-3))
Bp = boost(UB, 0.8)
check("標準1 速度の合成でも (−10/11, 2√3/11)c で同じ", rel(Bp[1] / Bp[0], -10 / 11, 1e-12) and rel(Bp[2] / Bp[0], 2 * s3 / 11, 1e-12) and rel(math.hypot(10 / 11, 2 * s3 / 11), 4 * math.sqrt(7) / 11, 1e-12))
k = (1, 0, 1, 0)
kp = boost(k, 0.6)
check("標準1 S で真横に来る光：0.60c の観測者は 1.25 倍に測る。向きは cosθ' = −0.60（前から来る）", rel(kp[0], 1.25, 1e-12) and rel(kp[1] / kp[0], -0.6, 1e-12))
k2 = (1, 0.6, 0.8, 0)
kp2 = boost(k2, 0.6)
check("標準1 観測者の系で真横になるのは S で cosθ = β の光で、測る値は 1/γ = 0.80 倍", abs(kp2[1]) < 1e-12 and rel(kp2[0], 0.8, 1e-12))

# ───────── 標準2：光が運ぶ質量
X = sp.symbols("X0:4")
Pm = sp.symbols("P0:4")
lam, M_ = sp.symbols("lambda M", positive=True)
Ltens = lambda xx: sp.Matrix(4, 4, lambda i, j: xx[i] * Pm[j] - xx[j] * Pm[i])
check("標準2 x^μ p^ν − x^ν p^μ は、x を p の向きに動かしても変わらない", sp.simplify(Ltens([a + lam * b for a, b in zip(X, Pm)]) - Ltens(X)) == sp.zeros(4, 4))
ep, Mx = 0.05, 1.0  # ε = 0.05 Mc²
EA, EB = Mx - ep, Mx + ep
mAa, mBa = math.sqrt(EA**2 - ep**2), math.sqrt(EB**2 - ep**2)
check("標準2 M_A = M√(1 − 2ε/Mc²)、M_B = M√(1 + 2ε/Mc²)", rel(mAa, math.sqrt(1 - 2 * ep), 1e-12) and rel(mBa, math.sqrt(1 + 2 * ep), 1e-12))
D = 1.0
ok = True
for t in (0.3, 0.99, 1.0, 3.0, 10.0):
    if t < 1:
        XE = (EA * (-ep / EA * t) + Mx * D + ep * t) / (2 * Mx)
    else:
        XE = (EA * (-ep / EA * t) + EB * (D + ep / EB * (t - D))) / (2 * Mx)
    ok &= abs(XE - D / 2) < 1e-12
check("標準2 エネルギーの中心は、光が飛んでいるあいだも、届いたあとも D/2 のまま", ok)
xs = sp.symbols("x", positive=True)
check("標準2 ε ≪ Mc² なら M_A ≈ M − ε/c²、M_B ≈ M + ε/c²", sp.series(sp.sqrt(1 - 2 * xs), xs, 0, 2).removeO() == 1 - xs and sp.series(sp.sqrt(1 + 2 * xs), xs, 0, 2).removeO() == 1 + xs)
check("標準2 質量が変わらないとすると、重心は εD/(2Mc²) だけ後ろにずれたまま（1.0 MJ、300 m、1.0 kg で 1.7e-9 m）",
      rel(1e6 * 300 / (2 * c**2), 1.7e-9, 0.02) and rel(2 * 1.0 * 1e6 * 300 / (2 * c**2), 1e6 / c**2 * 300, 1e-12))
check("標準2 1.0 MJ の光は 1.1e-11 kg を運び、1.0 kg の A は 3.3 mm/s で後ろへ動く", rel(1e6 / c**2, 1.1e-11, 0.02) and rel(1e6 / c, 3.3e-3, 0.02))

# ───────── 標準3：重い粒子にはじかれた電子
Ms, ms, bb = sp.symbols("M m beta", positive=True)
G = 1 / sp.sqrt(1 - bb**2)
w = 2 * bb / (1 + bb**2)
check("標準3 w = 2u/(1+β²) の γ は (1+β²)/(1−β²)、運動エネルギーは 2γ²β²mc²", zero(sp.simplify(1 / (1 - w**2) - ((1 + bb**2) / (1 - bb**2)) ** 2)) and zero((1 + bb**2) / (1 - bb**2) - 1 - 2 * G**2 * bb**2))
ok = True
for _ in range(200):
    Mv, mv, b_ = random.uniform(0.2, 50), 1.0, random.uniform(0.05, 0.99)
    g = gam(b_)
    K = 2 * g * g * b_ * b_ * Mv**2 * mv / (Mv**2 + mv**2 + 2 * g * Mv * mv)
    pe = math.sqrt(K * K + 2 * K * mv)
    EM, pM = g * Mv - K, g * Mv * b_ - pe
    ok &= abs(EM**2 - pM**2 - Mv**2) < 1e-6 * EM**2
check("標準3 正確な式 K = 2γ²β²mc²/(1 + 2γm/M + m²/M²) は、エネルギー・運動量・M の質量をすべて満たす", ok)
g = g100 = 1 + 100 / MP
bpr = math.sqrt(1 - 1 / g**2)
Kx = 2 * (g * g - 1) * ME
check("標準3 100 MeV の陽子：γ = 1.107、K_max = 0.230 MeV", rel(g, 1.107, 1e-3) and rel(Kx, 0.230, 3e-3))
check("標準3 ニュートン力学の 2mu² では 0.187 MeV", rel(2 * ME * bpr**2, 0.187, 3e-3))
check("標準3 重さの補正は 0.12% しかない", rel(2 * g * ME / MP + (ME / MP) ** 2, 0.0012, 0.02))
check("標準3 止まるまでに少なくとも 100/0.230 ≈ 435 回の衝突が要る", rel(100 / Kx, 435, 5e-3))
Gm = sp.symbols("Gamma", positive=True)
check("標準3 M = m なら K = (γ−1)mc²（すべて渡る）", zero(2 * (Gm**2 - 1) / (2 + 2 * Gm) - (Gm - 1)))

# ───────── 標準4：3つに分かれるとき
Emu = (MMU**2 + ME**2) / (2 * MMU)
check("標準4 μ → e＋質量ほぼ0の2つ：電子のエネルギーの上限 52.9 MeV", rel(Emu, 52.9, 2e-3))
MK = 493.7
E1m = (MK**2 + MPI**2 - (2 * MPI) ** 2) / (2 * MK)
check("標準4 K → 3π：1つがもてる上限 187.6 MeV、運動エネルギー 48.0 MeV", rel(E1m, 187.6, 1e-3) and rel(E1m - MPI, 48.0, 2e-3))
Q = MK - 3 * MPI
check("標準4 分け合う運動エネルギーは 74.9 MeV、上限はその 64%", rel(Q, 74.9, 1e-3) and rel((E1m - MPI) / Q, 0.64, 5e-3))
pmax = math.sqrt(E1m**2 - MPI**2)
check("標準4 そのときの運動量は 125 と、残り2つが 63 ずつ（MeV/c）", rel(pmax, 125, 5e-3) and rel(pmax / 2, 63, 6e-3) and rel(E1m + 2 * math.sqrt((pmax / 2) ** 2 + MPI**2), MK, 1e-9))
Eh = (MK - MPI) / 2
check("標準4 1つが止まるとき、残りは 109 MeV/c ずつで逆向き", rel(math.sqrt(Eh**2 - MPI**2), 109, 2e-3))
check("標準4 3つが等しいとき 25.0 MeV ずつ、87 MeV/c で 120°", rel(Q / 3, 25.0, 2e-3) and rel(math.sqrt((MK / 3) ** 2 - MPI**2), 87, 3e-3))
ok, hi = True, 0
for _ in range(3000):
    M23s = random.uniform(2 * MPI, MK - MPI)
    E1r = (MK**2 + MPI**2 - M23s**2) / (2 * MK)
    ok &= MPI - 1e-9 <= E1r <= E1m + 1e-9
check("標準4 E1 = (M² + m1² − M23²)c²/2M は、m1c² と上限のあいだ（M23 は m2+m3 から M−m1）", ok)

# ───────── 標準5：宇宙を満たす弱い光と、速すぎる陽子
eps = 6.3e-4  # eV
Eth = MPI0 * (2 * MP + MPI0) * 1e12 / (4 * eps)
check("標準5 限界のエネルギー 1.1e20 eV", rel(Eth, 1.08e20, 5e-3))
gp = Eth / (MP * 1e6)
check("標準5 陽子の γ は 1.15e11、陽子から見た光子は 2γε = 145 MeV", rel(gp, 1.15e11, 5e-3) and rel(2 * gp * eps / 1e6, 145, 3e-3))
check("標準5 止まった陽子に当てる光子の限界 135(1 + 135/(2×938.3)) = 145 MeV と同じ", rel(MPI0 * (1 + MPI0 / (2 * MP)), 145, 3e-3))
check("標準5 不変質量で直接確かめる（head-on、c = 1、eV）", rel((MP * 1e6) ** 2 + 4 * eps * Eth, ((MP + MPI0) * 1e6) ** 2, 1e-9))
check("標準5 17 J（0.15 kg のボールなら 15 m/s）", rel(Eth * e, 17, 0.02) and rel(math.sqrt(2 * Eth * e / 0.15), 15, 0.02))
dist = 1 / (4.1e8 * 1e-32)
check("標準5 1回ぶつかるまで平均 2.4e23 m = 2.6e7 光年", rel(dist, 2.4e23, 0.02) and rel(dist / (c * YR), 2.6e7, 0.02))
fr = MPI0 / (MP + MPI0)
check("標準5 1回で失う割合 13%", rel(fr, 0.126, 2e-3))
kT = 1.381e-23 * 2.725
nph = 2 * 1.2020569 / pi**2 * (kT / (1.0546e-34 * 2.998e8)) ** 3
uph = pi**2 / 15 * kT**4 / (1.0546e-34 * 2.998e8) ** 3
check("標準5・発展5 弱い光の値：4.1e8 個/m³、平均 6.3e-4 eV、4.2e-14 J/m³（2.725 K の熱放射の式で確かめ）",
      rel(nph, 4.1e8, 5e-3) and rel(uph / nph / 1.602e-19, 6.3e-4, 0.01) and rel(uph, 4.2e-14, 0.01))
nn = math.log(3) / -math.log(1 - fr)
check("標準5 エネルギーが 1/3 になるまで約8回、約 2 億光年", rel(nn, 8.2, 0.01) and rel(8.2 * dist / (c * YR), 2.1e8, 0.03))

# ───────── 標準6：横へ押すと、前への速さが減る（mc² = 1、F = 1、c = 1）
E0, p0 = 1.25, 0.75


def rhs(t, y):
    E = math.sqrt(1 + p0**2 + t * t)
    return [p0 / E, t / E]


sol = solve_ivp(rhs, (0, 6), [0, 0], rtol=1e-10, atol=1e-12, dense_output=True)
ok = True
for t in (0.5, 1.7, 4.0, 6.0):
    xx, yy = sol.sol(t)
    ok &= rel(xx, p0 * math.asinh(t / E0), 1e-6) and rel(yy, E0 * (math.cosh(xx / p0) - 1), 1e-6)
check("標準6 x = (p0c/F) arcsinh(cFt/E0)、y = (E0/F)[cosh(Fx/p0c) − 1]（数値積分と一致）", ok)
th = math.sqrt(3) * E0
check("標準6 E = 2E0 になるとき u = (0.30c, 0.87c)、速さ 0.92c", rel(p0 / (2 * E0), 0.30, 1e-9) and rel(th / (2 * E0), 0.87, 5e-3) and rel(math.hypot(0.3, math.sqrt(3) / 2), 0.92, 5e-3))
check("標準6 そのとき x = 0.99 mc²/F、y = 1.25 mc²/F。前への速さが変わらないとすると x = 1.30 mc²/F", rel(sol.sol(th)[0], 0.99, 5e-3) and rel(sol.sol(th)[1], 1.25, 1e-6) and rel(0.6 * th, 1.30, 2e-3))
check("標準6 グラフの点：φ = 0, 1, 2 で (0,0)、(0.75,0.68)、(1.5,3.45)", rel(1.25 * (math.cosh(1) - 1), 0.68, 5e-3) and rel(1.25 * (math.cosh(2) - 1), 3.45, 2e-3))
check("標準6 放物線 0.625φ² なら 0.63、2.5", rel(0.625, 0.63, 0.01) and 0.625 * 4 == 2.5)
E0s, p0s, Fs, u0s, ms_ = sp.symbols("E0 p0 F u0 m", positive=True)
g0 = sp.symbols("gamma0", positive=True)
lead = sp.series(E0s / Fs * (sp.cosh(Fs * xs / (p0s * c_)) - 1), xs, 0, 3).removeO()
check("標準6 はじめは放物線 y ≈ F x²/(2γ0 m u0²)", zero(lead.subs({E0s: g0 * ms_ * c_**2, p0s: g0 * ms_ * u0s}) - Fs * xs**2 / (2 * g0 * ms_ * u0s**2)))

# ───────── 標準7：双曲線は、時空の円（c = 1、R = c²/g）
R = 1.0
ok = True
for phi in np.linspace(0, 2, 9):
    Xv = (R * math.sinh(phi), R * math.cosh(phi), 0, 0)
    Uv = (math.cosh(phi), math.sinh(phi), 0, 0)
    ok &= abs(dot(Xv, Uv)) < 1e-12 and abs(dot(Xv, Xv) - R * R) < 1e-9
check("標準7 点 O(−c²/g) から見た矢印 X は、X·X = (c²/g)²、X·U = 0", ok)
Lth = 0.25
ok = True
for phi in np.linspace(0, 2, 9):
    a_ = np.array([math.sinh(phi), math.cosh(phi)])
    d = (R + Lth) * a_ - R * a_
    ok &= rel(math.sqrt(d[1] ** 2 - d[0] ** 2), Lth, 1e-9)
check("標準7 前の船を同じ点 O の双曲線にのせると、船の系の距離はいつも L", ok)
check("標準7 前の船の加速度 g/(1 + gL/c²)：L = c²/(4g) なら 0.80g", rel(1 / (1 + Lth), 0.80, 1e-12))
check("標準7 同時の線の傾き tanh：0, 0.46, 0.76", rel(math.tanh(0.5), 0.46, 6e-3) and rel(math.tanh(1), 0.76, 3e-3))
psi_ = 1 + math.asinh(Lth * math.sinh(1))
Bv = (math.sinh(psi_), Lth + math.cosh(psi_))  # A と同じ g で、L だけ前から同時に出た船
Av = (math.sinh(1), math.cosh(1))
dv = (Bv[0] - Av[0], Bv[1] - Av[1])
check("注意 標準7 同じ g で同時に出ると、A の系の間隔は gτ/c = 1 で約1.7倍に開く",
      abs(-dv[0] * math.cosh(1) + dv[1] * math.sinh(1)) < 1e-12 and rel(math.sqrt(dv[1] ** 2 - dv[0] ** 2) / Lth, 1.7, 0.02))
check("標準7 L = 100 m では g の差の割合は 1.1e-14", rel(9.8 * 100 / c**2, 1.1e-14, 0.02))

h = 1e-6
Uh = lambda ta: np.array([math.cosh(ta), math.sinh(ta)])
check("標準7 dU/dτ = (g²/c²)X（c = g = 1）", np.allclose((Uh(0.7 + h) - Uh(0.7 - h)) / (2 * h), [math.sinh(0.7), math.cosh(0.7)], atol=1e-8))

# ───────── 標準8：同じ拍子で加速し続けると
mc2, qV = 938.0, 0.10
K0 = math.sqrt(2 * qV * mc2 / pi)
check("標準8 K_max = √(2qVmc²/π) = 7.7 MeV、進めて始めると √2 倍の 10.9 MeV", rel(K0, 7.7, 5e-3) and rel(K0 * math.sqrt(2), 10.9, 5e-3))


def laps(phi0):
    K, ph, n, best = 0.0, phi0, 0, 0.0
    while n < 400:
        K += qV * math.cos(ph)
        ph += pi * K / mc2
        K += qV * math.cos(ph)
        ph += pi * K / mc2
        n += 1
        best = max(best, K)
        if ph > pi / 2:
            return best, n
    return best, n


ka, na = laps(0.0)
kb, nb = laps(-pi / 2 + 1e-3)
check("標準8 すき間を1回ずつ通る計算でも 7.7 MeV（約50周）", rel(ka, 7.7, 0.02) and rel(na, 51, 0.04))
check("標準8 位相 −90° から始めると約 10.9 MeV", rel(kb, 10.9, 0.02))
Iint = quad(lambda u: 2 * u / math.sqrt(math.sin(u * u)), 0, math.sqrt(pi / 2))[0]
check("標準8 ∫dφ/√sinφ = 2.62、周の数 2.62 mc²/(2πK_max) ≈ 51", rel(Iint, 2.62, 2e-3) and rel(Iint * mc2 / (2 * pi * K0), 51, 0.01))
check("標準8 そのときの角振動数の下がりは 0.8%、1周の遅れは 3°", rel(K0 / mc2, 0.0082, 0.01) and rel(360 * K0 / mc2, 3.0, 0.02))
check("標準8 電子（同じ電圧）では 0.18 MeV", rel(math.sqrt(2 * qV * 0.511 / pi), 0.18, 5e-3))

# ───────── 標準9：光の帆：吸うか、はね返すか（M = c = 1）
b = sp.symbols("b", positive=True)
for W in (0.01, 0.3, 1.5, 20.0):
    # 吸う：E = 1 + W、P = W
    Ea, Pa = 1 + W, W
    ba, Ma = Pa / Ea, math.sqrt(Ea**2 - Pa**2)
    okA = rel((1 + ba) / (1 - ba), 1 + 2 * W, 1e-9) and rel(Ma, math.sqrt(1 + 2 * W), 1e-9)
    # はね返す：少しずつ光を当てる計算（帆の系で同じエネルギーではね返る）と比べる
    ph_, n = 0.0, 40000
    dW, Wout = W / n, 0.0
    for _ in range(n):
        D_ = math.exp(-ph_)
        ph_ += 2 * dW * D_ * (1 - dW * D_)  # 帆の系でもらう運動量 2 dW D（中点の補正つき）
        Wout += dW * math.exp(-2 * ph_)
    okB = rel(math.exp(ph_), 1 + 2 * W, 2e-3) and rel(Wout, (1 - 1 / (1 + 2 * W)) / 2, 3e-3) and Wout < 0.5
    check(f"標準9 W = {W} Mc²：吸う帆と、はね返す帆の式（1個ずつ当てる計算と一致）、返る光は Mc²/2 未満", okA and okB)
check("標準9 W = 1.5Mc²：黒い帆 0.60c・質量 2M、鏡の帆 15/17 c = 0.88c", rel(1.5 / 2.5, 0.60, 1e-12) and rel(math.sqrt(1 + 3), 2, 1e-12) and rel((16 - 1) / (16 + 1), 15 / 17, 1e-12) and rel(15 / 17, 0.88, 5e-3))
check("標準9 エネルギーの行き先：黒い帆 0.5 + 1.0、鏡の帆 1.125 + 0.375", rel((1.25 - 1) * 2, 0.5, 1e-12) and rel((4 + 0.25) / 2 - 1, 1.125, 1e-12) and rel((1 - 0.25) / 2, 0.375, 1e-12) and 1.125 + 0.375 == 1.5)
Wd = sp.symbols("W", positive=True)
bA = sp.solve(sp.Eq((1 + b) / (1 - b), 1 + 2 * Wd), b)[0]
bB = ((1 + 2 * Wd) ** 2 - 1) / ((1 + 2 * Wd) ** 2 + 1)
check("標準9 W が小さいとき β ≈ W、2W（Mc² 単位）", sp.limit(bA / Wd, Wd, 0) == 1 and sp.limit(bB / Wd, Wd, 0) == 2)

# ───────── 書き手への注意と、問題文で与える値
check("標準8 K_max は √V に比例：電圧4倍でエネルギー2倍", rel(math.sqrt(2 * 4 * qV * mc2 / pi) / K0, 2, 1e-12))
check("注意 標準3 γ_u m/M = 6e-4", rel(g100 * ME / MP, 6e-4, 0.01))
check("注意 与える値：√7 ≈ 2.65、ln10 = 2.30、ln3 = 1.10、ln0.874 = −0.134、sinh⁻¹√3 = 1.32",
      rel(math.sqrt(7), 2.65, 3e-3) and rel(math.log(10), 2.30, 2e-3) and rel(math.log(3), 1.10, 2e-3) and rel(math.log(0.874), -0.134, 6e-3)
      and rel(1 - fr, 0.874, 1e-3) and rel(math.asinh(math.sqrt(3)), 1.32, 3e-3))
check("注意 γ = 5/4, 5/3, 13/5 は 0.6c, 0.8c, 12c/13", rel(gam(0.6), 5 / 4, 1e-12) and rel(gam(0.8), 5 / 3, 1e-12) and rel(gam(12 / 13), 13 / 5, 1e-12))

# ───────── 発展1：2つの光に分かれる粒子は、楕円をえがく（Mc = 1）
ok1 = ok2 = ok3 = True
for bt in (0.3, 0.8, 0.95):
    g = gam(bt)
    a_, cf, b_ = g / 2, g * bt / 2, 0.5
    for al in np.linspace(0.01, pi - 0.01, 25):
        px, py = g * (0.5 * math.cos(al) + bt * 0.5), 0.5 * math.sin(al)
        q = math.hypot(px, py)
        q2 = math.hypot(2 * cf - px, py)
        ok1 &= rel(q + q2, 2 * a_, 1e-12) and rel(((px - cf) / a_) ** 2 + (py / b_) ** 2, 1, 1e-9)
        ok2 &= rel(q, 1 / (2 * g * (1 - bt * px / q)), 1e-9)
        ok3 &= rel(q, g / 2 * (1 + bt * math.cos(al)), 1e-12)
check("発展1 運動量の先は、O と O'（間隔 P）を焦点とし、長い半径 E/2c・短い半径 Mc/2 の楕円の上", ok1)
check("発展1 楕円の極方程式は Mc/[2γ(1−βcosθ)]（ドップラー効果と同じ形、離心率 β）", ok2)
check("発展1 光子のエネルギーは (E/2)(1 + βcosα)。cosα が一様なので、エネルギーも一様", ok3)
E, bt = 225.0, 0.8
check("発展1 Mc² = 135 MeV、E = 225 MeV：P = 180 MeV/c、半径 112.5 と 67.5、端は 22.5 と 202.5 MeV",
      rel(math.sqrt(E**2 - 135**2), 180, 1e-9) and rel(180 / 225, bt, 1e-9) and rel(E / 2 * (1 - bt), 22.5, 1e-9) and rel(E / 2 * (1 + bt), 202.5, 1e-9))


def psi(al):
    g = gam(bt)
    a1 = math.atan2(0.5 * math.sin(al), g * (0.5 * math.cos(al) + bt * 0.5))
    a2 = math.atan2(0.5 * math.sin(al), g * (-0.5 * math.cos(al) + bt * 0.5))
    return a1 + a2


mn = min(psi(a) for a in np.linspace(0.01, pi - 0.01, 2001))
check("発展1 開く角の最小は sin(ψ/2) = Mc²/E、73.7°", rel(deg(mn), 73.7, 1e-3) and rel(2 * deg(math.asin(135 / 225)), 73.7, 1e-3))
check("発展1 半分の光子は cosθ > β（36.9° の中）", rel(deg(math.acos(bt)), 36.9, 1e-3) and rel(math.atan2(0.5, gam(bt) * bt * 0.5), math.acos(bt), 1e-9))
check("発展1 分布の両端の積から質量が読める：2√(22.5 × 202.5) = 135", rel(2 * math.sqrt(22.5 * 202.5), 135, 1e-9))
ps = (MPI**2 - MMU**2) / (2 * MPI)
Es_ = (MPI**2 + MMU**2) / (2 * MPI)
check("発展1 π → μν：p* = 29.8 MeV/c、μ の速さ 0.271c", rel(ps, 29.8, 1e-3) and rel(ps / Es_, 0.271, 2e-3))
gb = 200 / MPI
g = math.sqrt(1 + gb * gb)
mx = max(math.atan2(ps * math.sin(a), g * ps * math.cos(a) + gb * Es_) for a in np.linspace(0, pi, 20001))
check("発展1 200 MeV/c の π では、μ は最大 11.3°。sinθ_max = p*/(m_μ c γβ)", rel(deg(mx), 11.3, 5e-3) and rel(math.sin(mx), ps / (MMU * gb), 1e-6))

# ───────── 発展2：速すぎる振り子の時計（ω = 1、c = 1、β0 = ωA/c）


def Trel(b0):  # T/T0
    # x = A sin s、ε = b0² cos² s / 2、u = c√(1−1/(1+ε)²)
    def h(s):
        ep = b0 * b0 * math.cos(s) ** 2 / 2
        return (1 + ep) / math.sqrt(1 + ep / 2)  # A cos s/u ÷ (1/ω)
    return 4 * quad(h, 0, pi / 2)[0] / (2 * pi)


check("発展2 T/T0 ≈ 1 + (3/16)(ωA/c)²：0.20 で 1.0075", rel(Trel(0.2), 1.0075, 1e-4))
check("発展2 係数 3/16 を小さい振れで確かめる", rel((Trel(0.01) - 1) / 1e-4, 3 / 16, 1e-3))


def Tode(b0):
    ev = lambda t, y: y[0]
    ev.terminal, ev.direction = True, -1
    s = solve_ivp(lambda t, y: [y[1] / math.sqrt(1 + y[1] ** 2), -y[0]], (0, 100), [b0, 0], events=ev, rtol=1e-10, atol=1e-12)
    return 4 * s.t_events[0][0] / (2 * pi)


check("発展2 運動方程式の数値計算でも同じ（0.2 と 3.0）", rel(Tode(0.2), Trel(0.2), 1e-6) and rel(Tode(3.0), Trel(3.0), 1e-6))
check("発展2 とても大きい振れでは T → 4A/c", rel(Trel(100) * 2 * pi / 400, 1, 0.01))
check("発展2 いつでも T > T0 で、T > 4A/c", all(Trel(q) > 1 and Trel(q) * 2 * pi > 4 * q for q in (0.1, 0.5, 1, 2, 5, 20, 100)))
check("発展2 グラフの点：ωA/c = 1, 2, 5 で T/T0 = 1.17, 1.60, 3.32（4A/c の線は 0.64, 1.27, 3.18）",
      rel(Trel(1), 1.17, 5e-3) and rel(Trel(2), 1.60, 5e-3) and rel(Trel(5), 3.32, 5e-3)
      and rel(2 / pi, 0.64, 6e-3) and rel(4 / pi, 1.27, 3e-3) and rel(10 / pi, 3.18, 2e-3))
check("発展2 中心と表面の静電ポテンシャルの差 10 kV：kA²/2 = 10 keV、T は (3/8)(10/511) = 0.73% 長い",
      rel(3 / 8 * 10 / 511, 0.0073, 6e-3) and rel(Trel(math.sqrt(2 * 10 / 511)) - 1, 0.0073, 0.01))
check("発展2 T > T0 のもとの不等式 (1+ε)²/[ε(2+ε)] > 1/(2ε)", all((1 + q) ** 2 / (q * (2 + q)) > 1 / (2 * q) for q in (1e-4, 0.1, 1, 10, 1e4)))
check("発展2 よくある誤り：m を最大の γm に置きかえた T0√γ では 1 + (1/4)(ωA/c)² になる", rel((math.sqrt(1 + 1e-4 / 2) - 1) / 1e-4, 0.25, 1e-3))

# ───────── 発展3：輪を回る電子が失う光
gE = 100e3 / 0.511
r = 3000.0
W = e * gE**4 / (3 * eps0 * r)
check("発展3 100 GeV の電子、半径 3.0 km：γ = 1.96e5、1周で 2.9 GeV（エネルギーの 2.9%）", rel(gE, 1.96e5, 2e-3) and rel(W, 2.9e9, 0.02) and rel(W / 100e9, 0.029, 0.02))
gP = 7.0e6 / 938.3
Wp = e * gP**4 / (3 * eps0 * r)
check("発展3 7.0 TeV の陽子、同じ輪：1周で 6.2 keV", rel(Wp, 6.2e3, 0.01))
check("発展3 同じエネルギー・同じ輪なら、電子は陽子の (1836)^4 = 1.1e13 倍", rel((938.3 / 0.511) ** 4, 1.1e13, 0.04))
bv = 0.6
gv = gam(bv)
h = 1e-5
U = lambda t: np.array([gv, gv * bv * math.cos(bv * t), gv * bv * math.sin(bv * t)])
dU = (U(h) - U(-h)) / (2 * h) * gv
check("発展3 円運動の止まって見える系の加速度は γ²u²/r", rel(math.sqrt(-dU[0] ** 2 + dU[1] ** 2 + dU[2] ** 2), gv**2 * bv**2, 1e-6))
Ff = 1.6e-12
Pl = e**2 * Ff**2 / (6 * pi * eps0 * me**2 * c**3)
check("発展3 まっすぐ 1.6e-12 N（10 MV/m）で押すと、光は 1.8e-17 W、もらうエネルギーは 4.8e-4 W", rel(Pl, 1.75e-17, 0.01) and rel(Ff * c, 4.8e-4, 1e-3))
check("発展3 比は 3.6e-14", rel(Pl / (Ff * c), 3.6e-14, 0.02))
check("発展3 200 GeV に上げて1周の損の割合を保つには、半径は 8 倍（W/E ∝ E³/r）", 2**3 == 8)
Ws = 4 * pi / 3 * 2.82e-15 / r * gE**4 * 0.511e6
check("発展3 r_e で書いた (4π/3)(r_e/r)γ⁴mc² でも同じ", rel(Ws, W, 0.01))

# ───────── 発展4：加速し続けるロケットの燃料
ok = True
for wv in (0.1, 0.5, 1.0):
    # 船の系で、少しずつ質量を後ろへ捨てる：エネルギー dε、運動量 dε w
    Mr, phi, n = 1.0, 0.0, 20000
    target = 0.2
    dM = (1 - target) / n
    Pmu = np.array([1.0, 0.0])
    for _ in range(n):
        g_, bb_ = math.cosh(phi), math.sinh(phi)
        dE = dM
        out = np.array([g_ * dE - bb_ * dE * wv, bb_ * dE - g_ * dE * wv])
        Pmu = Pmu - out
        phi = math.atanh(Pmu[1] / Pmu[0])
    Mn = math.sqrt(Pmu[0] ** 2 - Pmu[1] ** 2)
    ok &= rel(phi, wv * math.log(1 / Mn), 2e-3)
check("発展4 φ = (w/c) ln(M0/M1)、つまり M0/M1 = [(1+β)/(1−β)]^(c/2w)（4元運動量を少しずつ捨てる計算と一致）", ok)
f = math.log(10)
check("発展4 e^φ = 10：cosh 5.05、sinh 4.95、D = 8.1c²/g = 7.9 光年、最大の速さ 0.98c", rel(math.cosh(f), 5.05, 1e-9) and rel(math.sinh(f), 4.95, 1e-9) and rel(2 * 4.05 * 0.97, 7.9, 6e-3) and rel(math.tanh(f), 0.98, 1e-3))
check("発展4 船の時計 4.5 年、地球の時計 9.6 年", rel(2 * f * 0.97, 4.5, 0.01) and rel(2 * 4.95 * 0.97, 9.6, 5e-3))
check("発展4 質量の比：w = c で 100、w = 0.1c で 1e20。1 t を運ぶのに 1e23 kg（月 7.3e22 kg より重い）", rel(math.exp(2 * f), 100, 1e-9) and rel(math.exp(2 * f / 0.1), 1e20, 1e-6) and 1e3 * 1e20 > 7.3e22)
check("発展4 1 t の船を g で押す光の出力 Mgc = 2.9e12 W", rel(1e3 * 9.8 * c, 2.9e12, 0.02))
Rm = sp.symbols("R", positive=True)
check("発展4 w = c で加速だけなら、運動エネルギー/使った静止エネルギー = (1 − M1/M0)/2 < 1/2。比10で45%", zero(((Rm + 1 / Rm) / 2 - 1) / (Rm - 1) - (1 - 1 / Rm) / 2) and rel((1 - 0.1) / 2, 0.45, 1e-9))
ph, wsy = sp.symbols("phi w", positive=True)
check("発展4 遅いとき e^(u/w)：[(1+β)/(1−β)]^(c/2w) の指数は β → 0 で βc/w", sp.limit(sp.log((1 + b) / (1 - b)) / (2 * b), b, 0) == 1)

# ───────── 発展5：弱い光を、速い電子がガンマ線に変える
g, ee_ = 1.0e4, 1.25  # eV
check("発展5 5.11 GeV の電子は γ = 1.0e4", rel(5110 / 0.511, 1e4, 1e-9))
bt = math.sqrt(1 - 1 / g**2)
ob = 1 / (g * g * (1 + bt))  # 1 − β
Ex = ee_ * (1 + bt) / (ob + 2 * ee_ / (g * 0.511e6))
check("発展5 E'max = 4γ²ε/(1 + 4γε/mc²) = 455 MeV（1.25 eV の光、正面）", rel(Ex, 455e6, 2e-3) and rel(4 * g * g * ee_ / (1 + 4 * g * ee_ / 0.511e6), 455e6, 2e-3))
check("発展5 4γε/mc² = 0.098、4γ²ε = 500 MeV、電子から見た光子 2γε = 25 keV", rel(4 * g * ee_ / 0.511e6, 0.098, 3e-3) and rel(4 * g * g * ee_, 5e8, 1e-9) and rel(2 * g * ee_, 25e3, 1e-9))
gq, eq = 3.0, 0.01  # 保存則を数で：mc² = 1
bq = math.sqrt(1 - 1 / gq**2)
Eq = eq * (1 + bq) / ((1 - bq) + 2 * eq / gq)
Pe = (gq + eq - Eq, gq * bq - eq - Eq)
check("発展5 正確な式 ε(1+β)/[(1−β) + 2ε/(γmc²)] は、散乱後の電子の質量も満たす", rel(Pe[0] ** 2 - Pe[1] ** 2, 1, 1e-9))
ok = True
for bt in (0.1, 0.6, 0.99):
    g = gam(bt)
    gain = 0.5 * quad(lambda mu: g * g * (1 - bt * mu) ** 2, -1, 1)[0]
    loss = 0.5 * quad(lambda mu: 1 - bt * mu, -1, 1)[0]
    ok &= rel(gain - loss, 4 / 3 * g * g * bt * bt, 1e-9)
check("発展5 平均すると −dE/dt = (4/3)σ_T c w γ²β²", ok)
wd = 4.2e-14
Pc = 4 / 3 * sT * c * wd * 1e8
check("発展5 宇宙を満たす弱い光の中の 5.11 GeV の電子：1.1e-25 W、E/(−dE/dt) = 7.3e15 s = 2.3 億年", rel(Pc, 1.1e-25, 0.02) and rel(5.11e9 * e / Pc, 7.3e15, 0.01) and rel(5.11e9 * e / Pc / YR, 2.3e8, 0.01))
check("発展5 はじめの光子の平均 6.3e-4 eV でも 4γε/mc² ≪ 1", 4 * 1e4 * 6.3e-4 / 0.511e6 < 1e-4)

# ───────── 総合1：体の中をガンマ線で見る
pcK = math.sqrt(11**2 + 2 * 11 * MP)
check("総合1 (1) 11 MeV の陽子：pc = 144 MeV、2.0 T で半径 0.24 m、角振動数は 1.2% 低い", rel(pcK, 144, 1e-3) and rel(pcK * 1e6 / (c * 2.0), 0.24, 3e-3) and rel(1 - 1 / (1 + 11 / MP), 0.012, 0.04))
pcp = math.sqrt(0.511**2 + 2 * 0.511 * 0.511)
check("総合1 (2) K = 0.511 MeV の陽電子：γ = 2、0.87c、pc = 0.885 MeV。0.20 MeV/mm で止まる距離 2.6 mm、時間 1.5e-11 s",
      rel(math.sqrt(3) / 2, 0.87, 5e-3) and rel(pcp, 0.885, 1e-3) and rel(0.511 / 0.20, 2.6, 0.02) and rel(pcp / 0.20 * 1e-3 / c, 1.5e-11, 0.02))
check("総合1 (3) 3つの光子に分かれるときの1つの上限は mc² = 511 keV", rel((4 - 0) / (2 * 2), 1, 1e-12))
qc = math.sqrt(2 * 511e3 * 13.6)
check("総合1 (4) 13.6 eV の電子の運動量 3.7 keV/c。横向きなら 180° から 7.3e-3 rad = 0.42°、縦向きなら ±1.9 keV", rel(qc, 3.73e3, 1e-3) and rel(qc / 511e3, 7.3e-3, 2e-3) and rel(deg(qc / 511e3), 0.42, 5e-3) and rel(qc / 2, 1.9e3, 0.02))
Etot2 = 2 * 511e3
half = math.asin((qc / 2) / (Etot2 / 2))
check("総合1 (4) 横向きの正確な角と、輪（半径 0.40 m）の中心からのずれ 1.5 mm", rel(2 * half, qc / 511e3, 1e-3) and rel(0.40 * math.sin(half), 1.46e-3, 3e-3))
check("総合1 (5) 511 keV の散乱光 511/(2−cosθ)：450 keV 以上だけ残すと、30° まで", rel(deg(math.acos(2 - 511 / 450)), 30, 0.01) and rel(511 / (2 - math.cos(pi / 6)), 451, 2e-3))
check("総合1 (6) 時間の差 0.20 ns は、線の上の 3.0 cm", rel(c * 0.20e-9 / 2, 0.030, 1e-9))
hiE, loE = (3 + math.sqrt(3)) / 2 * 511, (3 - math.sqrt(3)) / 2 * 511
check("総合1 (7) 走ったまま（γ = 2）出会うと、不変質量 √6 m、前後の光子は 1209 keV と 324 keV", rel(hiE, 1209, 1e-3) and rel(loE, 324, 1e-3) and rel(2 * math.sqrt(hiE * loE) / 511, math.sqrt(6), 1e-12) and rel(hiE + loE, 3 * 511, 1e-12))
check("総合1 (8) 1.0e12 組で 1.8e-18 kg の質量が 0.16 J の光になる", rel(2 * me * 1e12, 1.8e-18, 0.02) and rel(1.022e6 * e * 1e12, 0.16, 0.03))

# ───────── 読み物 第30巻
check("読み物 図1：矢印 (5, 3) は β = 0.6 で (4, 0)。25 − 9 = 16 = 4²", np.allclose(boost((5, 3, 0, 0), 0.6), (4, 0, 0, 0)))
check("読み物 棒の影：長さ5の棒は、軸を回すと (3,4)、(5,0) と影が変わっても 3²+4² = 5²", 3**2 + 4**2 == 25)
w6 = 1.2 / 1.36
check("読み物 第2章：0.6c どうしの衝突。相手から見た速さ 0.88c、mu の和は 0.88 mc と 1.2 mc", rel(w6, 0.88, 5e-3) and rel(2 * 0.6, 1.2, 1e-12))
check("読み物 第2章：γ を付けると 1.875 mc でそろう（くっついた質量 2.5m）", rel(gam(w6) * w6, 1.875, 1e-9) and rel(1.25 * 2.5 * 0.6, 1.875, 1e-9))
check("読み物 第2章：p/(mc) は 0.6c で 0.75、0.8c で 1.33、0.99c で 7.0", rel(gam(0.6) * 0.6, 0.75, 1e-9) and rel(gam(0.8) * 0.8, 1.33, 3e-3) and rel(gam(0.99) * 0.99, 7.0, 3e-3))
check("読み物 第3章：1 kg の静止エネルギー 9.0e16 J。0.10c でのずれは 0.75%", rel(c**2, 9.0e16, 1e-9) and rel((gam(0.1) - 1) / 0.005 - 1, 0.0075, 0.02))
check("読み物 第3章：水 1 kg を 0℃ から 100℃ にすると 4.7e-12 kg 増える", rel(4.2e3 * 100 / c**2, 4.7e-12, 0.01))
check("読み物 第3章：三角形 3:4:5 で mc² = 4、pc = 3、E = 5、u = 0.6c", 3**2 + 4**2 == 5**2 and rel(3 / 5, 0.6))
check("読み物 第4章：反陽子を作る運動エネルギーは 6mc² = 5.6 GeV、できる静止エネルギーの3倍", rel(6 * 0.938, 5.6, 6e-3) and 6 / 2 == 3)
check("読み物 第4章：正面衝突なら、陽子1つの運動エネルギーは mc² = 0.94 GeV で足りる", rel((4 - 2) / 2, 1, 1e-12))
check("読み物 第4章：π → μν の不変質量 139.6、質量の和は 105.7", rel(math.sqrt((Es_ + ps) ** 2), 139.6, 1e-9))
gt = [t / math.sqrt(1 + t * t) for t in (1, 2, 5)]
check("読み物 第5章：gt = c, 2c, 5c のとき u = 0.71c, 0.89c, 0.98c", all(rel(a, b, 6e-3) for a, b in zip(gt, (0.71, 0.89, 0.98))))
check("読み物 第5章：光が追いつけなくなる出発の遅れ c/g = 0.97 年", rel(c / 9.8 / YR, 0.97, 3e-3))
check("読み物 第5章：船の時計 1, 2, 3 年で、地球の時計 1.2, 3.8, 10.7 年（c/g = 0.97 年）", all(rel(0.97 * math.sinh(t / 0.97), v, 0.02) for t, v in ((1, 1.2), (2, 3.75), (3, 10.7))))
check("読み物 第6章：X線 71.1 pm は90°で 73.5 pm。可視光 500 nm のずれは 5e-6 倍", rel(71.1 + 2.43, 73.5, 1e-3) and rel(2.43e-12 / 500e-9, 5e-6, 0.03))
check("読み物 第6章：真後ろのずれは 4.9 pm", rel(2 * 2.43, 4.9, 0.01))

check("読み物 第5章：遅れて出た光は、c/g より後なら追いつけない（x = ct − ct_e と双曲線の交点）",
      all((lambda te: any(math.sqrt(1 + t * t) - 1 <= t - te for t in np.linspace(0, 5000, 200001)))(te) == want for te, want in ((0.5, True), (0.9, True), (1.0, False), (1.2, False))))
check("読み物 第6章：500 nm の光のずれは真横で約20万分の1、真後ろでその2倍", rel(500e-9 / 2.43e-12, 2.06e5, 5e-3))
check("読み物 第4章：π の矢印 = μ の矢印 + ν の矢印（109.8 + 29.8 = 139.6）", rel(Es_ + ps, 139.6, 1e-9) and rel(Es_, 109.8, 1e-3))
check("読み物 図6.2：のび 0、2.4、4.9 pm", rel(2.43, 2.4, 0.02) and rel(4.86, 4.9, 0.01))
check("読み物 第5章：前へ押すと F = γ³ma（0.8c で差分）", rel((math.sqrt(1 / (1 + 1 / (gam(0.8) * 0.8 + 1e-6) ** 2)) - 0.8) / 1e-6, 1 / gam(0.8) ** 3, 1e-4))

print("NG の数:", ng)
sys.exit(1 if ng else 0)
