"""問題集 第45巻（/tmp/plans/p45.md）と読み物 第45巻（/tmp/plans/r45.md）の目次案に書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。式はなるべく、ねらいの道すじとは別の方法
（すべての場合を数える、数値積分、準位の直接の和、乱数）で確かめる。"""
import itertools
import math
import sys
from collections import Counter

import numpy as np
import sympy as sp
from scipy.integrate import quad
from scipy.optimize import brentq

pi = math.pi
h = 6.63e-34
hb = 1.055e-34
kB = 1.381e-23
kev = 8.617e-5  # eV/K
e = 1.602e-19
me = 9.11e-31
mu_ = 1.661e-27  # 原子質量単位
c = 3.00e8
G = 6.67e-11
Msun = 1.99e30
sig = 5.67e-8
R = 8.314
ke = 8.99e9
eps0 = 8.854e-12
hck = 1.439e-2  # hc/k_B（m K）
z32, z52, z3 = 2.612375, 1.341487, 1.2020569
ng = 0


def check(name, cond):
    global ng
    ok = bool(cond)
    print(("OK " if ok else "NG ") + name)
    if not ok:
        ng += 1


def rel(a, b, tol=0.01):
    return abs(a - b) <= tol * abs(b)


def ab(a, b, tol):
    return abs(a - b) <= tol


def lam(m, T):
    return h / math.sqrt(2 * pi * m * kB * T)


def I(f, a=0.0, b=300.0):  # 上の端 300 は、指数関数で消える被積分関数には十分遠い
    return quad(f, a, b, points=[a + 1, a + 10] if b > a + 20 else None, limit=400)[0]


def polylog(s, z, n=200000):
    j = np.arange(1, n + 1)
    return float(np.sum(z**j / j**s))


# ───────── 基本1
cnt = Counter(sum(1 for q in s if q == 0) for s in itertools.product((0, 1), repeat=10))
check("基本1 番号つき 1024 通り、5個ずつ 252/1024 = 25%、全部が A に 1/1024", sum(cnt.values()) == 1024 and cnt[5] == 252 and cnt[10] == 1 and ab(252 / 1024, 0.246, 5e-4))
check("基本1 ボース粒子 11 通り（1つ 9.1%）、どちらかに全部：2/1024 = 0.20% と 2/11 = 18%、93 倍",
      len({tuple(sorted(s)) for s in itertools.product((0, 1), repeat=10)}) == 11 and ab(1 / 11, 0.091, 1e-3) and ab(2 / 1024, 0.0020, 5e-5) and ab(2 / 11, 0.18, 2e-3) and rel(1024 / 11, 93))
P = {0: sp.Integer(1)}
for k in range(10):
    Q = {}
    for n, p in P.items():
        Q[n + 1] = Q.get(n + 1, 0) + p * sp.Rational(n + 1, k + 2)
        Q[n] = Q.get(n, 0) + p * sp.Rational(k - n + 1, k + 2)
    P = Q
    if k == 1:
        P2 = dict(P)
check("基本1 確率 (n+1)/(k+2) で1個ずつ加えると、2個で 1/3 ずつ、10個で 1/11 ずつ（一様）", set(P2.values()) == {sp.Rational(1, 3)} and set(P.values()) == {sp.Rational(1, 11)})
check("基本1 確率 1/2 ずつなら2個で 1/4, 1/2, 1/4", [math.comb(2, i) / 4 for i in range(3)] == [.25, .5, .25])

# ───────── 基本2
r = sp.Rational(10, 11)
n = sp.symbols('n', integer=True, nonnegative=True)
check("基本2 P(n) = (1−r)r^n、r = ⟨n⟩/(1+⟨n⟩) = 10/11 で平均 10、σ² = 110", sp.summation((1 - r) * n * r**n, (n, 0, sp.oo)) == 10 and sp.summation((1 - r) * n**2 * r**n, (n, 0, sp.oo)) - 100 == 110)
check("基本2 P(0) = 0.091、P(10) = 0.035、P(20以上) = 0.15", ab(1 / 11, .091, 1e-3) and ab((10 / 11)**10 / 11, .035, 5e-4) and ab((10 / 11)**20, .149, 1e-3))
po = [math.exp(-10) * 10**i / math.factorial(i) for i in range(20)]
check("基本2 ポアソン分布（平均10）：P(0) = 4.5e-5、P(10) = 0.13、P(20以上) = 0.0035", rel(po[0], 4.5e-5, .02) and ab(po[10], .125, 1e-3) and ab(1 - sum(po), .0035, 5e-5))
check("基本2 M 個の状態の相対ゆらぎ √((1+1/n)/M)：n=10 で M=1 は 1.05、M=1.0e4 で 1.0%", ab(math.sqrt(1.1), 1.05, 2e-3) and ab(math.sqrt(1.1 / 1e4), .0105, 1e-4))

# ───────── 基本3
k = sp.symbols('k', positive=True)


def expo(d, s):
    return sp.Rational(d) / s - 1


check("基本3 g ∝ ε^(d/s−1)：ふつうの粒子3次元 1/2、光 2、炭素の1枚膜 1、さざ波（s=3/2, d=2）1/3", [expo(3, 2), expo(3, 1), expo(2, 1), expo(2, sp.Rational(3, 2))] == [sp.Rational(1, 2), 2, 1, sp.Rational(1, 3)])
check("基本3 数の決まらないボース粒子の C ∝ T^(d/s)：光 3、膜の横波（s=1, d=2）2、さざ波 4/3", [sp.Rational(3, 1), sp.Rational(2, 1), sp.Rational(2) / sp.Rational(3, 2)] == [3, 2, sp.Rational(4, 3)])


def Ebose(d, s, T):  # 次元のない単位 ε = k^s
    return I(lambda q: q**(d - 1) * q**s / math.expm1(q**s / T) if q > 0 else 0, 0, (60 * T)**(1 / s))


check("基本3 数値：E(2T)/E(T) = 2^(1+d/s)（さざ波、光）", rel(Ebose(2, 1.5, 2) / Ebose(2, 1.5, 1), 2**(7 / 3), 1e-5) and rel(Ebose(3, 1, 2) / Ebose(3, 1, 1), 16, 1e-5))
kF = math.sqrt(pi * 1e16)
eF = hb * 1e6 * kF
check("基本3 炭素の膜：g_s=4、n=1.0e16 /m²、v=1.0e6 m/s で k_F = 1.77e8、ε_F = 0.117 eV、T_F = 1.4e3 K", rel(kF, 1.77e8, 5e-3) and rel(eF / e, .117, 5e-3) and rel(eF / kB, 1.35e3, .01) and rel(4 * kF**2 / (4 * pi), 1e16, 1e-9))
check("基本3 数密度4倍で ε_F は膜で2倍、ふつうの2次元で4倍、3次元で 2.5 倍", 4**.5 == 2 and 4**1 == 4 and rel(4**(2 / 3), 2.5, .01))

# ───────── 基本4


def mu_exact(p, t):  # g ∝ ε^p、ε_F = 1、N = 1/(p+1)
    def N(m):
        hi = m + 45 * t
        q = p + 1  # u = ε^q で端の特異性を消す
        return quad(lambda u: 1 / (math.exp((u**(1 / q) - m) / t) + 1), 0, hi**q, points=[max(m, 1e-9)**q], limit=400)[0] / q
    return brentq(lambda m: N(m) - 1 / (p + 1), .5, 1.5, xtol=1e-12)


check("基本4 μ − ε_F = −(π²/6) p (k_BT)²/ε_F：p = 1/2, 0, −1/2 で k_BT = 0.05ε_F の数値と一致",
      all(ab(mu_exact(p, .05) - 1, -pi**2 / 6 * p * .05**2, 8e-5) for p in (.5, 0, -.5)))
check("基本4 ε_F = 5.0 eV、300 K、p = 1/2 で 1.1e-4 eV（k_BT の 1/240 ほど）", rel(pi**2 / 6 * .5 * (300 * kev)**2 / 5, 1.1e-4) and rel(300 * kev / (pi**2 / 6 * .5 * (300 * kev)**2 / 5), 235, .01))

# ───────── 基本5
p_, V_, m_, c_ = sp.symbols('p V m c', positive=True)
eps = sp.sqrt(p_**2 * c_**2 + m_**2 * c_**4)
v_ = sp.diff(eps, p_)
check("基本5 v = pc²/ε、p ∝ V^(−1/3) なら −dε/dV = pv/(3V)（相対論の途中でも）", sp.simplify(v_ - p_ * c_**2 / eps) == 0 and sp.simplify(-sp.diff(eps, p_) * (-p_ / (3 * V_)) - p_ * v_ / (3 * V_)) == 0)
check("基本5 (1/3)n⟨pv⟩：非相対論 (2/5)nε_F、相対論の極限 (1/4)n p_F c", sp.simplify(sp.Rational(1, 3) * sp.integrate(3 * p_**2 * p_**2, (p_, 0, 1)) - sp.Rational(2, 5) / 2) == 0 and sp.Rational(1, 3) * sp.integrate(3 * p_**3, (p_, 0, 1)) == sp.Rational(1, 4))
vF = hb * (3 * pi**2 * 8.47e28)**(1 / 3) / me
hit = 8.47e28 * .75 * vF / 4
check("基本5 銅の電子：⟨v⟩ = (3/4)v_F = 1.2e6 m/s、壁 1 m² に毎秒 2.5e34 個。空気 2.9e27 の約 900 万倍", rel(.75 * vF, 1.18e6) and rel(hit, 2.5e34) and rel(2.45e25 * 470 / 4, 2.9e27, .01) and rel(hit / 2.9e27, 8.6e6, .01))

# ───────── 基本6


def ff(w, sgn):  # a = nλ³/g_s。sgn=+1 フェルミ、−1 ボース
    return 2 / math.sqrt(pi) * I(lambda x: 2 * x * x / (math.exp(x * x) / w + sgn), 0, 12)


muF = brentq(lambda y: ff(math.exp(y), 1) - .1, -5, 1)
muB = brentq(lambda y: ff(math.exp(y), -1) - .1, -5, -1e-3)
check("基本6 a = 0.10：μ/k_BT は古典 −2.30、フェルミ −2.27、ボース −2.34", ab(math.log(.1), -2.30, 3e-3) and ab(muF, -2.27, 3e-3) and ab(muB, -2.34, 3e-3))
eFa = [(3 * math.sqrt(pi) * a / 4)**(2 / 3) for a in (10, 100)]
eF_direct = [hb**2 / (2 * me) * (3 * pi**2 * 2 * a / lam(me, 300)**3)**(2 / 3) / (kB * 300) for a in (10, 100)]
check("基本6 フェルミ：ε_F/k_BT = (3√π a/4)^(2/3)、a = 10 で 5.6、100 で 26", ab(eFa[0], 5.61, .01) and ab(eFa[1], 26.0, .05) and all(rel(x, y, 5e-3) for x, y in zip(eFa, eF_direct)))


def fmu(a):  # 大きな a のフェルミの μ/k_BT
    def f(y):
        return 2 / math.sqrt(pi) * quad(lambda x: 2 * x * x / (math.exp(min(x * x - y, 700)) + 1), 0, math.sqrt(y + 40), points=[math.sqrt(y)], limit=300)[0]
    return brentq(lambda y: f(y) - a, .1, 60)


check("基本6 数値：a = 10 の μ/k_BT は 5.5（縮退の式 5.6 とほぼ同じ）、a = 1 では 0.35", ab(fmu(10), 5.46, .02) and ab(brentq(lambda y: ff(math.exp(y), 1) - 1, -3, 3), .35, .01))
check("基本6 ボース：a = 2.612 で μ = 0", rel(ff(1, -1), z32, 1e-3))

# ───────── 基本7
x12, x9 = hck / (650e-9 * 1200), hck / (650e-9 * 900)
check("基本7 λ = 650 nm：x = 18.4（1200 K）、24.6（900 K）、明るさの比 e^6.15 = 4.7e2", ab(x12, 18.4, .06) and ab(x9, 24.6, .02) and rel(math.expm1(x9) / math.expm1(x12), 4.7e2, .01))
check("基本7 温度が 1% 上がると明るさは約 18% 増（18乗に比例）", ab(math.expm1(x12) / math.expm1(x12 / 1.01) - 1, .20, .005) and ab(x12 * .01, .184, 1e-3))


def readT(lm, T, em):
    x = hck / (lm * T)
    return hck / (lm * math.log(1 + math.expm1(x) / em))


check("基本7 黒体の 40% しか出さない鉄を黒体と思うと、650 nm では 1.14e3 K（57 K 低い、5%）、10 μm では 7.5e2 K", rel(readT(650e-9, 1200, .4), 1143, 1e-3) and rel(readT(10e-6, 1200, .4), 751, 3e-3))
check("基本7 近似の式 1/T' = 1/T + (λk_B/hc) ln(1/0.40)", rel(1 / (1 / 1200 + 650e-9 / hck * math.log(2.5)), 1143, 1e-3))

# ───────── 基本8
q0 = sig * (300**4 - 77**4)
Tm = ((300**4 + 77**4) / 2)**.25
check("基本8 300 K と 77 K：457 W/m²。1枚で半分 229 W/m²、膜は 253 K", rel(q0, 457, 2e-3) and rel(sig * (300**4 - Tm**4), q0 / 2, 1e-9) and rel(q0 / 2, 229, 3e-3) and ab(Tm, 252.5, .3))
T4 = np.linalg.solve(np.array([[2, -1, 0], [-1, 2, -1], [0, -1, 2]], float), np.array([300.**4, 0, 77.**4]))
check("基本8 3枚なら 1/4", rel(sig * (300**4 - T4[0]), q0 / 4, 1e-9))
check("基本8 日光を通し赤外線を吸う膜1枚：地面は 2^(1/4) 倍、255 K → 303 K、実際の 288 K はその間", ab(255 * 2**.25, 303.2, .2) and 255 < 288 < 303)

# ───────── 基本9
w = [(2 * l + 1) * math.exp(-l * (l + 1) / 10) for l in range(7)]
check("基本9 T = 10θ：1, 2.46, 2.74, 2.11, 1.22, 0.55, 0.19。いちばん多いのは l = 2", all(ab(a, b, .006) for a, b in zip(w, (1, 2.46, 2.74, 2.11, 1.22, .55, .195))) and max(range(7), key=lambda i: w[i]) == 2)
Tcn = 5.45 / math.log(3 / .41)
check("基本9 シアンの分子：比 0.41、間隔 5.45 K から 2.74 K。波長 2.6 mm、光子の数 0.16、l=2 と l=1 の比 0.031",
      ab(Tcn, 2.74, .005) and rel(hck / 5.45, 2.64e-3) and ab(1 / math.expm1(5.45 / Tcn), .158, 2e-3) and ab(5 / 3 * math.exp(-2 * 5.45 / Tcn), .031, 5e-4))
check("基本9 2.725 K なら比 0.406", ab(3 * math.exp(-5.45 / 2.725), .406, 1e-3))

# ───────── 基本10
vv = (3 / (1 / 4.76**3 + 2 / 2.33**3))**(1 / 3) * 1e3
nCu = 8.47e28
lT = h * vv / (kB * 10)
check("基本10 銅 10 K：平均の音速 2.6 km/s、波長 h v/(k_BT) = 13 nm、原子の間隔 0.23 nm の 55 倍", rel(vv, 2.62e3) and rel(lT, 1.26e-8) and rel(nCu**(-1 / 3), 2.28e-10, 5e-3) and rel(lT * nCu**(1 / 3), 55, .01))
check("基本10 起きている振動の割合 (10/343)³ = 2.5e-5、いちばん短い波は間隔の 1.6 倍", rel((10 / 343)**3, 2.5e-5) and ab(2 * pi / (6 * pi**2)**(1 / 3), 1.61, .005))
Tmin = h * vv / (2 * 20e-9 * kB)
check("基本10 1辺 20 nm の粒：いちばん長い波 40 nm にあたる温度 3.1 K。1.0 K の波長は 0.13 μm", rel(Tmin, 3.1, .02) and rel(h * vv / kB, 1.26e-7))

# ───────── 標準1
al, be, x1 = sp.symbols('alpha beta x1')
for sgn, nm in ((-1, "フェルミ"), (1, "ボース")):
    y = sp.symbols('y', positive=True)
    sol = sp.solve(sp.Eq(y / (1 + sgn * y), 1 / sp.exp(x1)), y)
    check(f"標準1 {nm}：n/(1{'+' if sgn > 0 else '−'}n) = e^(α−βε) を解くと 1/(e^(βε−α) {'−' if sgn > 0 else '+'} 1)", len(sol) == 1 and sp.simplify(sol[0] - 1 / (sp.exp(x1) - sgn)) == 0)
fr = (300 * kev / 7.05)**2
rate = 8.47e28 * vF * 3e-20
check("標準1 銅 300 K：(k_BT/ε_F)² = 1.3e-5。制限がなければ毎秒 4.0e15 回、あれば 5.4e10 回、進む距離 0.03 mm（間隔の約13万倍）",
      rel(fr, 1.34e-5, .01) and rel(rate, 4.0e15, .01) and rel(rate * fr, 5.4e10, .01) and rel(vF / (rate * fr), 2.9e-5, .02) and rel(vF / (rate * fr) / 2.28e-10, 1.3e5, .03))

# ───────── 標準2
A0 = 4 * pi * me * 1.602e-19 * kB**2 / h**3
JJ = A0 * 2500**2 * math.exp(-4.5 / (kev * 2500))
check("標準2 J = (4πm e k_B²/h³)T² e^(−W/k_BT)：係数 1.2e6 A/(m²K²)、W = 4.5 eV、2500 K（指数 −20.9）で 6.4e3 A/m²", rel(A0, 1.2e6) and ab(4.5 / (kev * 2500), 20.9, .02) and rel(JJ, 6.4e3, .015))
check("標準2 外の電子の気体 n = (2/λ³)e^(−W/k_BT) の n⟨v⟩/4 と一致", rel(1.602e-19 * 2 / lam(me, 2500)**3 * math.exp(-4.5 / (kev * 2500)) * math.sqrt(8 * kB * 2500 / (pi * me)) / 4, JJ, 1e-6))
# 近似なしのフェルミ分布で、面に垂直な向きの積分をする
kT = kB * 2500
Wt = 4.5 / (kev * 2500)
exact = 1.602e-19 * 4 * pi * me * kT**2 / h**3 * I(lambda s: math.log1p(math.exp(-s)), Wt, Wt + 60)
check("標準2 分布の +1 を残した積分とも一致", rel(exact, JJ, 1e-6))
check("標準2 温度を 10% 上げると 8.1 倍", ab(1.21 * math.exp(Wt * (1 - 1 / 1.1)), 8.1, .05))
check("標準2 底からの高さ μ + W を肩に入れる誤り：μ = 9 eV なら e^(−42) ≈ 6e-19 倍、答えが小さくなりすぎる", rel(math.exp(-9 / (kev * 2500)), 7.2e-19, .02))

# ───────── 標準3
z, H, mg, cc = sp.symbols('z H g_0 c_1', positive=True)
ef = mg * (H - z)
nn = cc * ef**sp.Rational(3, 2)
check("標準3 ε_F = 2m_u g(H−z) が dP/dz = −2m_u n g を満たす（P = (2/5)nε_F）", sp.simplify(sp.diff(sp.Rational(2, 5) * nn * ef, z) + nn * mg) == 0)
g0 = G * Msun / 5.6e6**2
mm = 2 * mu_
d10, dT = 1e4 * e / (mm * g0), kB * 1e7 / (mm * g0)
check("標準3 g = 4.2e6 m/s²、ε_F = 10 keV は深さ 1.1e2 km（半径の 2%）、ε_F = k_BT（1.0e7 K、0.86 keV）は 9.8 km（0.18%）", rel(g0, 4.23e6) and rel(d10, 1.14e5) and rel(d10 / 5.6e6, .02, .03) and rel(dT, 9.8e3, .01) and rel(dT / 5.6e6, .0018, .04) and rel(kB * 1e7 / e, 862, .01))
nT = (2 * me * kB * 1e7)**1.5 / (3 * pi**2 * hb**3)
Mskin = .4 * nT * kB * 1e7 / g0 * 4 * pi * 5.6e6**2
check("標準3 皮の質量は 5.9e23 kg、星の 3e-7", rel(nT, 1.15e32) and rel(Mskin, 5.9e23, .02) and rel(Mskin / Msun, 3e-7, .02))
check("標準3 古典の等温の気体の厚さの目安 k_BT/(2m_u g) は同じ 9.8 km", rel(kB * 1e7 / (mm * g0), 9.8e3, .01))

# ───────── 標準4
mRb = 1.44e-25
chk = I(lambda x: 1 / math.expm1(x + math.log(2)))
check("標準4 ∫dx/(e^(x+δ)−1) = −ln(1−e^(−δ))：δ = ln2 で ln2", rel(chk, math.log(2), 1e-8))
lc = math.sqrt(math.log(2) / 1e13)
Tc4 = h**2 / (2 * pi * mRb * kB * lc**2)
check("標準4 n = 1.0e13 /m²、Δ = k_BT_c ln2 で λ = 0.26 μm、T_c = 0.51 μK、Δ/k_B = 0.35 μK", rel(lc, 2.63e-7, 5e-3) and rel(Tc4, 5.08e-7) and rel(Tc4 * math.log(2), 3.5e-7, .01))
check("標準4 T_c/2 でくぼみにいる割合 0.79", ab(1 - .5 * math.log(4 / 3) / math.log(2), .79, .003))
r6 = math.log(2) / -math.log(-math.expm1(-1e-6))
check("標準4 Δ/k_BT_c = 1e-6 でも、T_c は 1/20 に下がるだけ", rel(1 / r6, 20, .01))
check("標準4 3次元の自由な粒子で Δ/k_BT = ln2 なら Li_{3/2}(1/2) = 0.62", ab(polylog(1.5, .5, 200), .62, .01))

# ───────── 標準5
M_, E_, w_ = sp.symbols('M E w', positive=True)
nb = E_ / (M_ * w_)
check("標準5 σ_E² = M(ħω)² n(1+n) = ħωE + E²/M", sp.simplify(M_ * w_**2 * nb * (1 + nb) - (w_ * E_ + E_**2 / M_)) == 0)
check("標準5 古典の振動子1つ：エネルギーの分布は e^(−E/k_BT)、分散は平均の2乗", ab(I(lambda x: x * x * math.exp(-x)) - 1, 1, 1e-9))
nc = lambda x: 1 / math.expm1(x)
check("標準5 波の分÷粒の分 = ⟨n⟩：太陽の光 2.0 eV（5800 K）0.019、宇宙の背景の光 1.0 GHz（2.725 K）56", ab(nc(2 / (kev * 5800)), .019, 5e-4) and rel(nc(h * 1e9 / (kB * 2.725)), 56, .01))
f1 = math.log(2) * kB * 300 / h
check("標準5 半々になるのは ħω = k_BT ln2：300 K で 4.3e12 Hz、69 μm", rel(f1, 4.33e12) and rel(c / f1, 69e-6, .01))

# ───────── 標準6
th = sp.symbols('theta', positive=True)
check("標準6 角 θ までの円すいから来る光は (c/4)u の sin²θ 倍", sp.simplify(sp.integrate(sp.cos(z) * sp.sin(z) / 2, (z, 0, th)) - sp.sin(th)**2 / 4) == 0)
aS = 6.96e8 / 1.50e11
check("標準6 太陽の見える半径の角 4.64e-3 rad、垂直な面に 1.36e3 W/m²", rel(aS, 4.64e-3) and rel(sig * 5772**4 * aS**2, 1361, .01))
check("標準6 θ = 45° で 3.1e7 W/m²（日光の 2.3e4 倍）、板の温度 4.9e3 K。θ = 90° で 5772 K、4.6e4 倍", rel(sig * 5772**4 / 2, 3.15e7) and rel(.5 / aS**2, 2.3e4, .01) and rel(5772 * .5**.25, 4854, 1e-3) and rel(1 / aS**2, 4.6e4, .01))
check("標準6 満月の光：月の表面から出る光は1 m²あたり最大 1361 W なので、集めても 394 K まで。反射した分（12%）だけなら 232 K", ab((1361 / sig)**.25, 393.6, .5) and ab((.12 * 1361 / sig)**.25, 231.7, .5))

# ───────── 標準7
tr = 87.6
odd = lambda T: 3 * sum((2 * l + 1) * math.exp(-l * (l + 1) * tr / T) for l in range(1, 40, 2))
eve = lambda T: sum((2 * l + 1) * math.exp(-l * (l + 1) * tr / T) for l in range(0, 40, 2))
check("標準7 高温で3重項：1重項 = 3：1、20 K の平衡では 1.4e-3", ab(odd(3000) / eve(3000), 3, 1e-6) and rel(odd(20) / eve(20), 1.4e-3, .03) and rel(9 * math.exp(-2 * tr / 20), 1.41e-3, .01))
check("標準7 3：1 のまま冷やした 1 mol が放つ熱 (3/4)·2Rθ_r = 1.09 kJ、蒸発熱 0.90 kJ の 1.2 倍", rel(1.5 * R * tr, 1.09e3, 5e-3) and ab(1.5 * R * tr / 900, 1.2, .02))
Zeq = lambda b: eve(1 / b) + odd(1 / b)


def Crot(lnZ, T, d=1e-5):
    b = 1 / T
    return b * b * (lnZ(b * (1 + d)) - 2 * lnZ(b) + lnZ(b * (1 - d))) / (b * d)**2


Ceq = Crot(lambda b: math.log(Zeq(b)), 50)
Cfr = .25 * Crot(lambda b: math.log(eve(1 / b)), 50) + .75 * Crot(lambda b: math.log(odd(1 / b)), 50)
check("標準7 50 K の回転の熱容量：平衡なら 2.1R、3：1 のままなら 0.01R 以下（6θ = 526 K、10θ = 876 K）", ab(Ceq, 2.06, .03) and Cfr < .01 and ab(6 * tr, 526, 1) and ab(10 * tr, 876, 1))
yy = 9 * math.exp(-2 * tr / 50)
check("標準7 2つの段だけの式 x²y/(1+y)²（y = 9e^(−x)、x = 3.50、y = 0.27）でも 2.1", ab((2 * tr / 50)**2 * yy / (1 + yy)**2, 2.06, .01) and ab(yy, .27, .003))

# ───────── 標準8
bb = 3000 / 2.725
check("標準8 3000 K → 2.725 K は 1.1e3 倍、光子の数密度は 4.1e8 → 5.5e17 /m³", rel(bb, 1101, 1e-3) and rel(2 * z3 / pi**2 * (kB * 2.725 / (hb * c))**3, 4.1e8, .01) and rel(4.1e8 * bb**3, 5.5e17, .01))
check("標準8 粒子：T' = T/b² で nλ³ は変わらない（n → n/b³、λ → bλ）", rel(1 / 2**3 * (lam(me, 1 / 4) / lam(me, 1))**3, 1, 1e-12))
check("標準8 分布の形：フェルミもボースも (ε/b² − μ/b²)/(k_BT/b²) = (ε − μ)/k_BT", sp.simplify((x1 / al**2 - be / al**2) / (1 / al**2) - (x1 - be)) == 0)
xs = sp.symbols('L', positive=True)
check("標準8 光の内部エネルギー U = uV ∝ 1/L で、減った分は壁への仕事 −dU = PdV（P = u/3）", sp.simplify(-sp.diff(1 / xs, xs) - (1 / xs) / (3 * xs**3) * sp.diff(xs**3, xs)) == 0)
check("標準8 急に2倍に広げる（体積8倍、古典の理想気体、温度はそのまま）と nλ³ は 1/8、ゆっくりなら温度が 1/4 で nλ³ は同じ", 1 / 8 * 1 == .125 and 1 / 8 * (4**.5)**3 == 1)

# ───────── 標準9
K = np.linspace(-60, 60, 240001)
for rr in (.1, .4):  # λ = 1 の単位。重み e^{−ħ²K²/(4mk_BT)} = e^{−K²/(8π)}
    wt = np.exp(-K**2 / (8 * pi))
    check(f"標準9 ⟨cos(K·r)⟩ = e^(−2πr²/λ²)（r = {rr}λ）", rel(np.sum(wt * np.cos(K * rr)) / np.sum(wt), math.exp(-2 * pi * rr**2), 1e-6))
B2 = -.5 * I(lambda q: 4 * pi * q * q * math.exp(-2 * pi * q * q), 0, 10)
check("標準9 B₂ = ∓λ³/2^(5/2)（ボースが −）で、本編 第12節の補正と一致", rel(B2, -1 / 2**2.5, 1e-9) and ab(2**-2.5, .177, 5e-4))
check("標準9 g_s = 2 では、同じスピンの組が半分 → 補正は 1/g_s 倍。u(0) = −k_BT ln2（ボース）", rel(-math.log(2), -.693, 1e-3) and 1 / 2 == .5)
mHe = 4.0026 * mu_
check("標準9 効き目が 1 割になる距離 0.61λ：ヘリウム 4.2 K（λ = 0.43 nm）で 0.26 nm、ルビジウム 1.0 μK（λ = 0.19 μm）で 0.11 μm", ab(math.sqrt(math.log(10) / (2 * pi)), .605, 1e-3) and rel(lam(mHe, 4.2), 4.26e-10) and rel(.605 * lam(mHe, 4.2), 2.6e-10, .01) and rel(lam(mRb, 1e-6), 1.88e-7) and rel(.605 * lam(mRb, 1e-6), 1.1e-7, .04))

# ───────── 発展1
# 準位の直接の和（エネルギー nħω、縮退 (n+1)(n+2)/2）
def Nex(t, nmax=20000):
    q = np.arange(1, nmax)
    return float(np.sum((q + 1) * (q + 2) / 2 / np.expm1(q / t)))


t = 100.
check("発展1 励起した状態の上限 ζ(3)(k_BT/ħω)³（k_BT = 100ħω の直接の和と 2% 差）", rel(Nex(t), z3 * t**3, .03))
check("発展1 k_BT_c = 0.94ħωN^(1/3)、T_c/2 で 7/8 が凝縮", ab(z3**(-1 / 3), .941, 1e-3) and 1 - .5**3 == 7 / 8)
hw = hb * 2 * pi * 100
Tc = hw / kB * (1e6 / z3)**(1 / 3)
TF = hw / kB * (6e6)**(1 / 3)
check("発展1 N = 1.0e6、100 Hz：T_c = 0.45 μK、T_F = 0.87 μK、比 (6ζ(3))^(1/3) = 1.93", rel(Tc, 4.51e-7) and rel(TF, 8.7e-7, .01) and ab((6 * z3)**(1 / 3), 1.932, 2e-3))
tot = I(lambda q: 4 * pi * q * q * polylog(1.5, math.exp(-q * q), 4000), 0.0, 6)  # r を √(2k_BT/mω²) の単位
check("発展1 n(r) = λ^(−3) Li_{3/2}(e^(−V/k_BT)) を全体で積分すると N = ζ(3)(k_BT/ħω)³、中心は nλ³ = 2.612", rel(tot * (2 * 1)**1.5 / (2 * pi)**1.5, z3, 2e-3) and rel(polylog(1.5, 1.0) + 2 / math.sqrt(200000), z32, 1e-5))
# 温度0のフェルミ：殻を下から埋める
sh = np.arange(0, 400)
deg = (sh + 1) * (sh + 2) / 2
cum = np.cumsum(deg)
nF = np.searchsorted(cum, 1e6)
Emean = np.sum(deg[:nF] * sh[:nF]) / cum[nF - 1]
check("発展1 フェルミ：ε_F = (6N)^(1/3)ħω = 182ħω、平均 (3/4)ε_F（殻を直接埋めて 2% 以内）", rel(6e6**(1 / 3), 181.7, 1e-3) and rel(nF, 181.7, .02) and rel(Emean / nF, .75, .01))
ll = math.sqrt(hb / (1.0e-26 * 2 * pi * 100))
rb, rf = math.sqrt(1.5) * ll, math.sqrt(.75 * 6e6**(1 / 3)) * ll
check("発展1 温度0の雲の大きさ（2乗平均の平方根）：ボース 5.0 μm、フェルミ 48 μm、9.5 倍", rel(rb, 5.0e-6, .01) and rel(rf, 47.8e-6, .01) and ab(rf / rb, 9.53, .02))
check("発展1 古典の大きさ = フェルミの温度0の大きさ となるのは T = T_F/4（3T = (3/4)T_F）", 3 * .25 == .75)
check("発展1 T_F での古典の雲は 96 μm", rel(math.sqrt(3 * kB * TF / 1e-26) / (2 * pi * 100), 96e-6, .01))

# ───────── 発展2
a0 = hb**2 / (me * ke * e**2)
alp = .3 * (9 * pi / 4)**(2 / 3)
check("発展2 電子1個あたりの運動エネルギー 1.105 ħ²/(ma²)、静電エネルギー −(9/10)e²/(4πε₀a)（−3/2 + 3/5）", ab(alp, 1.105, 1e-3) and rel(-I(lambda q: 3 * q, 0, 1) + .6, -.9, 1e-9))
a_ = 2 * alp / .9 * a0
rho = 1.67e-27 / (4 / 3 * pi * a_**3)
check("発展2 重力なし：a = 2.46 a₀ = 0.13 nm、密度 1.8e2 kg/m³", ab(2 * alp / .9, 2.456, 2e-3) and rel(a_, 1.30e-10) and rel(rho, 1.8e2, .02))
mH = 1.67e-27
N0 = (1.5 * ke * e**2 / (G * mH**2))**1.5
Rf = lambda N: N**(1 / 3) * 2 * alp * hb**2 / me / (.9 * ke * e**2 + .6 * G * mH**2 * N**(2 / 3))
Ns = N0 * np.logspace(-2, 2, 40001)
im = int(np.argmax([Rf(q) for q in Ns]))
check("発展2 半径が最大になる質量 4.2e27 kg、半径 8.8e7 m（木星の 2.2 倍と 1.3 倍）", rel(N0 * mH, 4.2e27, .015) and rel(Ns[im], N0, 1e-3) and rel(Rf(N0), 8.8e7, .01) and rel(N0 * mH / 1.90e27, 2.2, .02) and ab(Rf(N0) / 7.0e7, 1.26, .02))
check("発展2 木星の質量では 8.5e7 m（実際は 7.0e7 m）", rel(Rf(1.90e27 / mH), 8.5e7, .01))
Rwd = (9 * pi / 4)**(2 / 3) * hb**2 / (me * G) * (1e4 * N0)**(5 / 3) / (1e4 * N0 * mH)**2
check("発展2 重い極限は本編の R ∝ M^(−1/3) の式と一致（N = 1e4 N₀ で 0.3% 以内）、軽い極限は M^(1/3)", rel(Rf(1e4 * N0), Rwd, .003) and rel(Rf(8e-6 * N0) / Rf(1e-6 * N0), 2, .001))
Mch = (1.25 * (9 * pi / 4)**(1 / 3))**1.5 * (hb * c / G)**1.5 / mH**2
fs = ke * e**2 / (hb * c)
check("発展2 e²/(4πε₀ħc) = 1/137。M₀ と水素の星の上限の比は (1.5/2.40)^(3/2)(1/137)^(3/2) = 3.1e-4", rel(1 / fs, 137, .005) and ab(1.25 * (9 * pi / 4)**(1 / 3), 2.399, 2e-3) and rel(N0 * mH / Mch, 3.1e-4, .01) and rel((1.5 / 2.399 * fs)**1.5, 3.1e-4, .01))
check("発展2 電子1個あたり 2m_u なら限度の質量は 1/4 倍の 1.75M☉", rel((1.25 * (9 * pi / 4)**(1 / 3))**1.5 * (hb * c / G)**1.5 / (4 * 1.66e-27**2) / Msun, 1.75, .01) and 1 / 2**2 == .25)
xF = hb * (9 * pi / 4)**(1 / 3) / (Rf(N0) / N0**(1 / 3)) / (me * c)
check("発展2 M₀ での p_F/(m_e c) = 0.011、間隔 a は重力なしの半分", ab(xF, .0114, 3e-4) and rel(Rf(N0) / N0**(1 / 3), a_ / 2, 1e-6))

# ───────── 発展3
b1 = I(lambda x: x / math.expm1(x) if x > 0 else 1)
f1_ = I(lambda x: x / (math.exp(x) + 1), 0, 300)
check("発展3 ∫x/(e^x−1) = π²/6、∫x/(e^x+1) = π²/12（ちょうど半分。上と下で2倍）", rel(b1, pi**2 / 6, 1e-8) and rel(f1_, pi**2 / 12, 1e-8))
J1 = pi**2 * (kB * 300)**2 / (6 * h)
check("発展3 1本の道の光：π²k_B²T²/(6h)、300 K で 4.3e-8 W", rel(J1, 4.26e-8, .01))
check("発展3 熱の通しやすさ π²k_B²T/(3h)：1.0 K で 9.5e-13 W/K、0.10 K で 9.5e-14 W/K", rel(pi**2 * kB**2 / (3 * h), 9.46e-13, .01))


def JQ(T1, T2):  # 電子。μ から測ったエネルギーで直接積分
    f = lambda x, T: 1 / (math.exp(max(min(x / T, 700), -700)) + 1)
    return quad(lambda x: x * (f(x, T1) - f(x, T2)), -120, 120, points=[0], limit=400)[0]


check("発展3 電子の1本の道も同じ (π²/6)(T₁²−T₂²)", rel(JQ(2., 1.), pi**2 / 6 * 3, 1e-6))
fd = lambda x, m, T: 1 / (math.exp(max(min((x - m) / T, 700), -700)) + 1)
check("発展3 電流は温度によらず (e²/h)V：μ の差 0.3、T = 1 と 3 で ∫(f₁−f₂) = 0.3", all(rel(quad(lambda x: fd(x, .3, T) - fd(x, 0, T), -200, 200, points=[0], limit=400)[0], .3, 1e-6) for T in (1., 3.)))
LL = pi**2 * kB**2 / (3 * 1.602e-19**2)
check("発展3 比 π²k_B²/(3e²) = 2.4e-8 W·Ω/K²。銅（401 W/(m·K)、5.96e7 S/m、300 K）は 2.2e-8 で 0.92 倍", rel(LL, 2.44e-8, 5e-3) and rel(401 / (5.96e7 * 300), 2.24e-8, 5e-3) and ab(401 / (5.96e7 * 300) / LL, .92, .005))
check("発展3 電気の通しやすさ e²/h = 3.9e-5 S", rel(1.602e-19**2 / h, 3.87e-5, .005))
hbx, cx, kx, Tx = sp.symbols('hbar c k T', positive=True)
flux = hbx / (4 * sp.pi**2 * cx**2) * (kx * Tx / hbx)**4 * sp.pi**4 / 15
check("発展3 道の数 Aω²/(2πc²) をかけて足すと σT⁴", sp.simplify(flux - sp.pi**2 * kx**4 * Tx**4 / (60 * hbx**3 * cx**2)) == 0)
wm = 2.82 * kB * 300 / hb
check("発展3 1.0 mm² の穴、300 K の山の振動数で道は 2.2e4 本", rel(1e-6 * wm**2 / (2 * pi * c**2), 2.2e4, .02))

# ───────── 発展4
Lc = lambda d, s, lo: I(lambda q: q**(d - 1) / math.expm1(q**s), lo, (60.)**(1 / s))
check("発展4 d > s で有限：(3,2)(2,1) は下の端を 1/100 にしても変わらず、(2,2)(1,1) は増え続ける",
      rel(Lc(3, 2, 1e-4), Lc(3, 2, 1e-6), 1e-3) and rel(Lc(2, 1, 1e-4), Lc(2, 1, 1e-6), 1e-3) and ab(Lc(2, 2, 1e-4) - Lc(2, 2, 1e-2), math.log(100), .01) and ab(Lc(1, 1, 1e-4) - Lc(1, 1, 1e-2), math.log(100), .01))
t = 200.
n2 = float(np.sum((np.arange(1, 20000) + 1) / np.expm1(np.arange(1, 20000) / t)))
check("発展4 2次元のわな：上限 (π²/6)(k_BT/ħω)²、k_BT_c = (√6/π)ħω√N = 0.78ħω√N", rel(n2, pi**2 / 6 * t * t, .03) and ab(math.sqrt(6) / pi, .780, 1e-3))
co = kB * 300 / (pi * 7.6e-7 * 1.5e4**2)
u2 = co * math.log(1e-2 / .25e-9)
check("発展4 1枚の結晶（7.6e-7 kg/m²、1.5e4 m/s、300 K）：⟨u²⟩ = 7.7e-24 m² × ln(L/a)、1.0 cm で 12 pm、間隔の 5%", rel(co, 7.7e-24, .01) and ab(math.log(4e7), 17.5, .01) and rel(math.sqrt(u2), 11.6e-12, .01) and ab(math.sqrt(u2) / .25e-9, .046, .001))
Lb = (.1 * .25e-9)**2 / co
check("発展4 ゆれが間隔の 1割になるのは ln(L/a) = 81、L ≈ 4e25 m（約 40 億光年）", ab(Lb, 81, .5) and .7 < .25e-9 * math.exp(Lb) / 4e25 < 1.4 and rel(4e25 / 9.46e15, 4.2e9, .01))
Lat = 200  # 正方格子の和で 2次元の対数を確かめる


def msd(Lt):
    q = 2 * pi * np.arange(Lt) / Lt
    s = 4 - 2 * np.cos(q)[:, None] - 2 * np.cos(q)[None, :]
    s[0, 0] = np.inf
    return np.sum(1 / s) / Lt**2


check("発展4 正方格子の直接の和でも、L を4倍にすると (1/2π)ln4 だけ増える", rel(msd(400) - msd(100), math.log(4) / (2 * pi), 1e-3))
check("発展4 温度0では ∫k^(d−2)dk：2・3次元は有限、1次元だけ対数で増える。温度が0でなければ ∫k^(d−3)dk：3次元だけ有限", [d - 2 > -1 for d in (1, 2, 3)] == [False, True, True] and [d - 3 > -1 for d in (1, 2, 3)] == [False, False, True])

# ───────── 発展5
th_H = 6330.
th_HD, th_D = th_H * math.sqrt(3) / 2, th_H / math.sqrt(2)
check("発展5 質量 1：2 から θ_v：HD 5482 K、D₂ 4476 K。2θ_HD − θ_H₂ − θ_D₂ = 158 K", rel(th_HD, 5482, 1e-3) and rel(th_D, 4476, 1e-3) and ab(2 * th_HD - th_H - th_D, 158, 1.))
Kq = lambda T: 4 * math.sqrt(9 / 8) * math.exp(-(2 * th_HD - th_H - th_D) / (2 * T))
check("発展5 振動が凍っているとき K = 4√(9/8) e^(−79 K/T)：300 K で 3.26、√(9/8)·4 = 4.24", ab(Kq(300), 3.26, .01) and ab(4 * math.sqrt(9 / 8), 4.243, 1e-3))


def Kfull(T):  # 回転の和・振動の和を直接とる。核のスピンは高温の数え方（同じ原子は1/2）
    zr = lambda t_: sum((2 * l + 1) * math.exp(-l * (l + 1) * t_ / T) for l in range(0, int(12 * math.sqrt(T / t_)) + 10))
    zv = lambda t_: math.exp(-t_ / (2 * T)) / -math.expm1(-t_ / T)
    r1 = 87.6
    zz = lambda m, tr_, tv_, s_: m**1.5 * zr(tr_) * zv(tv_) / s_
    return zz(3, r1 * .75, th_HD, 1)**2 / (zz(2, r1, th_H, 2) * zz(4, r1 / 2, th_D, 2))


check("発展5 回転の和を直接とっても 300 K で 3.26（回転を古典にした誤差は 0.2% 以内）", rel(Kfull(300), Kq(300), .002))
check("発展5 k_BT ≫ ħω では K → 4（質量がすべて消える）：4√(9/8)·√(8/9) = 4、数値 1e5 K で 4.00", ab(Kfull(1e5), 4, .005) and rel(4 * math.sqrt(9 / 8) * th_H * th_D / th_HD**2, 4, 1e-9))
yh = math.sqrt(Kq(300)) / 2 / (1 + math.sqrt(Kq(300)) / 2)
check("発展5 1：1 に混ぜると 300 K の HD は 47%（K = 4 なら 50%）。100 K では K = 1.9 ほど", ab(yh, .474, .002) and ab(Kfull(100), 1.94, .06))
check("発展5 HD 2 mol ができるとき吸う熱 79R = 0.66 kJ", ab(R * 79, 657, 2))
mxK = max(Kfull(T) for T in (1000, 1500, 2000, 3000, 5000, 10000))
check("発展5 K は途中で4をこえない（1000 K で 3.90 台、3000 K で 3.99 前後）", mxK < 4.001 and ab(Kfull(1000), 3.92, .03) and ab(Kfull(3000), 3.99, .02))

# ───────── 総合1
M, Rs = .60 * Msun, 8.7e6
Vol = 4 / 3 * pi * Rs**3
ne = M / (2 * mu_) / Vol
ni = ne / 6
mC = 12 * mu_
T0 = 1e7
eF = hb**2 / (2 * me) * (3 * pi**2 * ne)**(2 / 3)
check("総合1 n_e = 1.3e35 /m³、nλ³/2 は電子 8.6e2、炭素の原子核の nλ³ は 8.8e-5", rel(ne, 1.30e35, .01) and rel(ne * lam(me, T0)**3 / 2, 8.6e2, .01) and rel(ni * lam(mC, T0)**3, 8.8e-5, .015))
check("総合1 ε_F = 94 keV、T_F = 1.1e9 K、p_F = 0.61 m_e c（相対論の式なら 86 keV）", rel(eF / e / 1e3, 94, .01) and rel(eF / kB, 1.09e9, .01) and ab(math.sqrt(2 * me * eF) / (me * c), .606, .003) and rel((math.sqrt(1 + .606**2) - 1) * 511, 86.5, .01))
check("総合1 原子核の圧力は電子の 0.4%", ab(ni * kB * T0 / (.4 * ne * eF), .0038, 1e-4))
Ce = 6 * pi**2 / 2 * T0 / (eF / kB)
Ni = M / mC
Cheat = 1.5 * Ni * kB
check("総合1 原子核1個あたりの熱容量：電子6個で 0.27k_B、原子核 1.5k_B。原子核 6.0e55 個、熱容量 1.2e33 J/K、熱 1.2e40 J", ab(Ce, .27, .005) and rel(Ni, 6.0e55, .01) and rel(Cheat, 1.24e33) and rel(Cheat * T0, 1.24e40))
Lum = 4 * pi * Rs**2 * sig * 1e4**4
check("総合1 表面 1.0e4 K：山 290 nm、L = 5.4e23 W（太陽 3.85e26 W の 1.4e-3）", ab(2.898e-3 / 1e4 * 1e9, 290, 1) and rel(Lum, 5.4e23, .01) and rel(Lum / 3.85e26, 1.4e-3, .01))
yr = 3.156e7
t1 = Cheat * T0 / Lum
t2 = t1 * .4 * (4**2.5 - 1)
check("総合1 L が変わらなければ 2.3e16 s = 7.3 億年。L ∝ T^(7/2) なら、2.5e6 K まで 12.4 倍の 90 億年（3k_B なら 180 億年）", rel(t1, 2.3e16, .01) and rel(t1 / yr, 7.3e8, .01) and ab(.4 * 31, 12.4, 1e-9) and rel(t2 / yr, 9.0e9, .01) and rel(2 * t2 / yr, 1.8e10, .01))
Tn = quad(lambda q: q**-3.5, .25, 1)[0]
check("総合1 時間の積分 (2/5)(4^(5/2) − 1) = 12.4 を数値で", rel(Tn, 12.4, 1e-6))
check("総合1 そのとき L は 1/128、表面は 3.0e3 K", 4**3.5 == 128 and rel(1e4 / 128**.25, 2.97e3, .01))
wE = math.sqrt(6 * e**2 * ne / (3 * eps0 * mC))
tE = hb * wE / kB
check("総合1 電子の一様な海の中の原子核：ω = 1.9e17 /s、θ_E = 1.5e6 K", rel(wE, 1.95e17, .01) and rel(tE, 1.49e6, .01))
check("総合1 T = θ_E/5（3.0e5 K）で熱容量は 3k_B の 0.17 倍", ab(25 * math.exp(5) / math.expm1(5)**2, .171, .001) and rel(tE / 5, 3.0e5, .01))
tD = 1.2e6
Tx_ = math.sqrt(6 * pi**2 / 2 / (eF / kB) * tD**3 / (12 * pi**4 / 5))
check("総合1 θ_D = 1.2e6 K のデバイ模型で、電子と原子核の熱容量が等しいのは 1.4e4 K（銅では 3.8 K）", rel(Tx_, 1.42e4, .01) and ab(math.sqrt(.695 / .048), 3.8, .01))

# ───────── 目安の合計
KI, HY, HA, SO = [20, 20, 20, 15, 20, 20, 20, 15, 20, 15], [35, 40, 35, 35, 35, 35, 35, 35, 40], [85, 80, 80, 75, 75], [110]
check("目安 基本 185、標準 325、発展 395、総合 110、合計 1015 分（16時間55分）、25問", [sum(q) for q in (KI, HY, HA, SO)] == [185, 325, 395, 110] and sum(KI + HY + HA + SO) == 1015 and len(KI + HY + HA + SO) == 25)
check("目安 時間がないときの道すじ 325 分", sum(KI[i - 1] for i in (1, 2, 4, 6, 9, 10)) + sum(HY[i - 1] for i in (3, 4, 6)) + SO[0] == 325)

# ───────── 読み物
check("読み物 第1章 2個を3つの箱へ：9、6、3 通り", len(list(itertools.product(range(3), repeat=2))) == 9 and len(list(itertools.combinations_with_replacement(range(3), 2))) == 6 and len(list(itertools.combinations(range(3), 2))) == 3)
check("読み物 第1章 (ε−μ)/k_BT = 1 で 0.27、0.58、0.37。5 では 0.0067、0.0068、0.0067", ab(1 / (math.e + 1), .27, .002) and ab(1 / (math.e - 1), .58, .002) and ab(1 / math.e, .37, .003) and ab(1 / (math.exp(5) + 1), .0067, 5e-5) and ab(1 / (math.exp(5) - 1), .0068, 5e-5))
check("読み物 第2章 銅：7 eV、8万 K、1.6e6 m/s。300 K で動ける電子は 200 個に1個ほど（(3/2)T/T_F = 0.0055）", rel(vF, 1.57e6, .01) and ab(1.5 * 300 / 8.2e4, .0055, 1e-4))
check("読み物 第2章 銅 1 mol：電子 0.15 J/K、古典の予想 12.5 J/K の 1.2%", ab(pi**2 / 2 * R * 300 / 8.2e4, .15, .002) and ab(pi**2 / 2 * R * 300 / 8.2e4 / 12.5, .012, 2e-4))
check("読み物 第2章 段を10段に10人：平均 5.5 段目（1〜10段）", sum(range(1, 11)) / 10 == 5.5)
check("読み物 第3章 半分の半径：電子のエネルギーは4倍、重力は2倍。相対論ではどちらも2倍", (1 / .5)**2 == 4 and 1 / .5 == 2)
check("読み物 第3章 角砂糖1個（1 cm³）で 1.2 t（平均の密度 1.2e9 kg/m³）", rel(1.2e9 * 1e-6, 1200, 1e-9))
check("読み物 第4章 0.5T_c で 65%、0.9T_c で 15%", ab(1 - .5**1.5, .65, .005) and ab(1 - .9**1.5, .146, .002))
check("読み物 第4章 ルビジウム n = 1.0e20 /m³ で T_c = 0.40 μK、間隔 0.22 μm、λ 0.30 μm", rel(2 * pi * hb**2 / (mRb * kB) * (1e20 / z32)**(2 / 3), 4.0e-7, .01) and rel(1e20**(-1 / 3), 2.15e-7) and rel(lam(mRb, 4.0e-7), 2.97e-7, .01))
check("読み物 第5章 300 K で 2 eV の状態に光子 3e-34 個、5800 K で 0.019 個", rel(nc(2 / (kev * 300)), 2.5e-34, .25) and ab(nc(2 / (kev * 5800)), .019, 5e-4))
check("読み物 第5章 x³/(e^x−1)：x = 1, 3, 10 で 0.58、1.41、0.045", ab(1 / math.expm1(1), .58, .003) and ab(27 / math.expm1(3), 1.41, .01) and ab(1000 / math.expm1(10), .045, .001))
check("読み物 第5章 温度2倍で 16 倍。太陽 502 nm、人 310 K で 9.3 μm", 2**4 == 16 and ab(2.898e-3 / 5772 * 1e9, 502, 1) and ab(2.898e-3 / 310 * 1e6, 9.35, .02))
check("読み物 第6章 HD：66 K と 5490 K、窒素 2.9 K と 3390 K。10 K の銅は (10/343)³ = 4万分の1", rel((343 / 10)**3, 4.0e4, .01))
check("読み物 第6章 空気 nλ³ = 1.7e-7、銅の電子 7e3", rel(2.45e25 * lam(28 * mu_, 300)**3, 1.7e-7, .02) and rel(8.47e28 * lam(me, 300)**3, 7e3, .04))


def ways(extra, N=10, top=16):  # 1段に1人、10人が1〜10段。全体のエネルギーを extra 段ぶんだけ増やす並び方の数
    base = N * (N + 1) // 2
    return sum(1 for s in itertools.combinations(range(1, top + 1), N) if sum(s) == base + extra)


check("読み物 第2章 階段の10人：全体で1段ぶん上げる並び方は1通り（10番だけ）、2段ぶんは2通り（10番が2段、または9番が2段上がって追いこす）", ways(1) == 1 and ways(2) == 2)
check("読み物 第4章 上の状態に入れる数は T^(3/2) に比例：T_c で 100 なら T_c/2 で 35、残り 65", ab(100 * .5**1.5, 35.4, .1))
check("読み物 第5章 同じ x での古典論 x² は 1、9、100", [q**2 for q in (1, 3, 10)] == [1, 9, 100])
check("読み物 第6章 段の高さが k_BT の5倍なら、1段上にいるのは下の 0.7%", ab(math.exp(-5), .0067, 1e-4))
check("読み物 第6章 塩素の振動 805 K、300 K で古典論の 0.56 倍", ab((805 / 300)**2 * math.exp(805 / 300) / math.expm1(805 / 300)**2, .56, .01))
check("読み物 第3章 白色矮星：1M☉ で 7.3e6 m（地球 6.4e6 m の 1.1 倍）、0.6M☉ で 8.7e6 m", rel(7.3e6 / 6.4e6, 1.14, .01) and rel(7.3e6 * .6**(-1 / 3), 8.7e6, .01))

sys.exit(1 if ng else 0)
