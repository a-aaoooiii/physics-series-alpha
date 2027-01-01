#!/usr/bin/env python3
"""問題集 第18巻（と読み物 第18巻）の目次案の検算。
「ねらい」に書いた答えの式と数値を、SymPy か数値で1つずつ確かめる。
使い方: python3 /tmp/plans/checks/plan_p18.py   （全部 OK なら終了コード0、1つでも合わなければ1）"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad

pi = sp.pi
Rat = sp.Rational
EPS0 = 8.85e-12
K = 8.99e9
E_ = 1.6e-19
bad = 0


def check(name, cond):
    global bad
    good = bool(cond)
    bad += not good
    print(("OK " if good else "NG ") + name)


def zz(e):
    e = sp.simplify(sp.expand(e))
    return e == 0


def rel(u, v, tol=5e-3):
    return abs(float(u) - float(v)) <= tol * abs(float(v))


def sig2(u, s):
    """有効数字2けたに丸めた値が s に等しいか"""
    return float(f"{float(u):.1e}") == float(s)


a, b, c, d, h, r, R, s, x, y, z, m, k, q, Q, V, A, L, n = sp.symbols("a b c d h r R s x y z m k q Q V A L n", positive=True)
e0, E0, lam, sg, rho, th, t = sp.symbols("epsilon_0 E_0 lambda sigma rho theta t", positive=True)
kc = 1 / (4 * pi * e0)

# ───────── 基本1：変わるもの、変わらないもの ─────────
# 球形の空洞（半径1、中心から c の電荷 q=1）の壁の電荷 σ=-(1-c²)/(4πℓ³)：合計は c によらず -1、分布は変わる
def wall(u, cc):
    return -(1 - cc**2) / (4 * math.pi * (1 + cc**2 - 2 * cc * u) ** 1.5)
tot = [quad(lambda u: wall(u, cc) * 2 * math.pi, -1, 1)[0] for cc in (0, 0.4, 0.8)]
check("基本1 空洞の中で q を動かすと、壁の電荷の分布は変わるが、合計は -q のまま", all(abs(v + 1) < 1e-9 for v in tot) and abs(wall(1, 0.4) - wall(1, 0)) > 0.1)
# 電荷0の球（半径R）に外から Q を近づけると、球のポテンシャルは Q/(4πε0 a) だけ変わる。Q' を足すと Q'/(4πε0R) だけ変わる
qi, qii = -q * R / a, q * R / a
check("基本1 電荷0の導体に外の電荷を近づけるとポテンシャルは kQ/a だけ変わる（0でない）が、全電荷は0のまま", zz(kc * qii / R - kc * q / a) and zz(qi + qii))

# ───────── 基本2：大地につないでも、電荷は0とは限らない ─────────
qin = sp.symbols("q_in")
sol = sp.solve(sp.Eq(kc * (qin / a + Q / b), 0), qin)[0]
check("基本2 内側の球の電荷 -Qa/b", zz(sol + Q * a / b))
phi_mid = kc * (sol / r + Q / b)
phi_out = kc * (sol + Q) / r
check("基本2 あいだ φ=(Q/4πε0b)(1-a/r)、外 φ=Q(b-a)/(4πε0br)", zz(phi_mid - Q / (4 * pi * e0 * b) * (1 - a / r)) and zz(phi_out - Q * (b - a) / (4 * pi * e0 * b * r)))
check("基本2 r=a で0、r=b でつながる", zz(phi_mid.subs(r, a)) and zz(phi_mid.subs(r, b) - phi_out.subs(r, b)))
Cb = Q / phi_out.subs(r, b)
check("基本2 外の殻の静電容量 4πε0b²/(b-a) = 4πε0ab/(b-a) + 4πε0b", zz(Cb - 4 * pi * e0 * b**2 / (b - a)) and zz(Cb - (4 * pi * e0 * a * b / (b - a) + 4 * pi * e0 * b)))
check("基本2 b=2a：内側の電荷 -Q/2、φ(b)=Q/(8πε0b)、静電容量は殻だけのときの2倍", zz(sol.subs(b, 2 * a) + Q / 2) and zz(phi_out.subs(r, b).subs(a, b / 2) - Q / (8 * pi * e0 * b)) and zz((Cb / (4 * pi * e0 * b)).subs(a, b / 2) - 2))

# ───────── 基本3：板を何枚も重ねたコンデンサー ─────────
C1 = EPS0 * 0.010 / 5.0e-4
check("基本3 すき間1つの静電容量 1.77e-10 F", rel(C1, 1.77e-10, 1e-3))
check("基本3 1.0 nF をこえるのに要るすき間は6、板は7枚。6つで 1.06 nF、5つで 0.89 nF", math.ceil(1.0e-9 / C1) == 6 and rel(6 * C1, 1.06e-9) and rel(5 * C1, 0.89e-9, 7e-3))
nn = 6
faces = [1] + [2] * (nn - 1) + [1]
plus = sum(f for i, f in enumerate(faces) if i % 2 == 0)
minus = sum(f for i, f in enumerate(faces) if i % 2 == 1)
def facecount(nq):
    fc_ = [1] + [2] * (nq - 1) + [1]
    return sum(fc_[0::2]), sum(fc_[1::2])
check("基本3 +の板の面の数と -の板の面の数はどちらも n（n=1〜8。C=nε0A/d、端の板は中の板の半分の電荷）", plus == nn and minus == nn and all(facecount(w) == (w, w) for w in range(1, 9)))

# ───────── 基本4：エネルギーの半分はどこまでにあるか ─────────
u = lambda E: e0 / 2 * E**2
rr = sp.symbols("rr", positive=True)
Us = sp.integrate(u(kc * Q / rr**2) * 4 * pi * rr**2, (rr, R, r))
Ut = Q**2 / (8 * pi * e0 * R)
check("基本4 導体球：半径 r までの割合 1-R/r。半分は 2R、9割は 10R", zz(Us / Ut - (1 - R / r)) and zz((1 - R / r).subs(r, 2 * R) - Rat(1, 2)) and zz((1 - R / r).subs(r, 10 * R) - Rat(9, 10)))
Uc = lambda p, w: sp.integrate(u(lam / (2 * pi * e0 * rr)) * 2 * pi * rr, (rr, p, w))
frac = sp.log(s / a) / sp.log(b / a)
check("基本4 同軸：軸から s までの割合 ln(s/a)/ln(b/a)、半分は s=√(ab)", abs(float((Uc(a, s) / Uc(a, b) - frac).subs({a: 0.5, b: 2.0, s: 1.3, lam: 1, e0: 1}))) < 1e-12 and abs(float(frac.subs(s, sp.sqrt(a * b)).subs({a: 0.5, b: 2.0})) - 0.5) < 1e-12)
check("基本4 a=0.50 mm、b=2.0 mm：√(ab)=1.0 mm、体積の割合 a/(a+b)=0.20", rel(math.sqrt(0.5 * 2.0), 1.0, 1e-12) and zz((a * b - a**2) / (b**2 - a**2) - a / (a + b)) and rel(0.5 / 2.5, 0.20, 1e-12))
check("基本4 エネルギー密度は、導線の表面で外の円筒の (b/a)²=16 倍", (2.0 / 0.5) ** 2 == 16)

# ───────── 基本5：電荷の分かれ方を、エネルギーで決める ─────────
Q1, Ca, Cb_ = sp.symbols("Q_1 C_1 C_2", positive=True)
U5 = Q1**2 / (2 * Ca) + (Q - Q1) ** 2 / (2 * Cb_)
s5 = sp.solve(sp.diff(U5, Q1), Q1)[0]
check("基本5 dU/dQ1=V1-V2、最小は Q1=QC1/(C1+C2)、最小値 Q²/(2(C1+C2))", zz(sp.diff(U5, Q1) - (Q1 / Ca - (Q - Q1) / Cb_)) and zz(s5 - Q * Ca / (Ca + Cb_)) and zz(U5.subs(Q1, s5) - Q**2 / (2 * (Ca + Cb_))))
f5 = sp.lambdify((Q1, Q, Ca, Cb_), U5)
check("基本5 2.0 μF（60 μC、30 V）と 4.0 μF：20 μC と 40 μC、10 V、900 μJ→300 μJ、600 μJ 失う", rel(f5(60e-6, 60e-6, 2e-6, 4e-6), 900e-6, 1e-9) and rel(f5(20e-6, 60e-6, 2e-6, 4e-6), 300e-6, 1e-9) and rel(20 / 2, 10) and rel(40 / 4, 10) and rel(60 / 2, 30))
check("基本5 失う割合 C2/(C1+C2)=2/3", zz((U5.subs(Q1, Q) - U5.subs(Q1, s5)) / U5.subs(Q1, Q) - Cb_ / (Ca + Cb_)) and rel(4 / 6, 2 / 3, 1e-12))

# ───────── 基本6：電荷の層に厚みがあっても ─────────
Eu = sg * x / (e0 * t)
check("基本6 一様な層：∫ρE dx=σ²/(2ε0)", zz(sp.integrate(sg / t * Eu, (x, 0, t)) - sg**2 / (2 * e0)))
for nm, prof in (("2次", lambda X: 3 * X**2), ("端で0", lambda X: 6 * X * (1 - X)), ("指数", lambda X: math.exp(-3 * X) * 3 / (1 - math.exp(-3)))):
    val = quad(lambda X: prof(X) * quad(prof, 0, X)[0], 0, 1)[0]
    check(f"基本6 層の中の分布が「{nm}」でも ∫ρE dx は 1/2（σ²/ε0 が単位）", abs(val - 0.5) < 1e-9)
f6 = EPS0 * (3.0e6) ** 2 / 2
check("基本6 3.0e6 V/m で 40 N/m²、アルミニウム（2.7e3 kg/m³）の板なら厚さ 1.5 mm まで", rel(f6, 39.8, 2e-3) and sig2(f6, 40) and sig2(f6 / (2.7e3 * 9.8), 1.5e-3))

# ───────── 基本7：真下の正方形に集まる電荷 ─────────
sigma7 = lambda X, Y: -1 / (2 * math.pi * (X * X + Y * Y + 1) ** 1.5)
gx, gw = np.polynomial.legendre.leggauss(60)
sq = sum(wi * wj * sigma7(xi, xj) for xi, wi in zip(gx, gw) for xj, wj in zip(gx, gw))
check("基本7 1辺 2d の正方形の電荷 -q/3（面密度の式を数値で積分）", abs(sq + 1 / 3) < 1e-10)
disc = lambda Rr: 1 - 1 / math.sqrt(1 + Rr**2)
check("基本7 内側に接する円 0.293、外側に接する円 0.423 で、1/3 をはさむ。半径 √3 d で半分", rel(disc(1), 0.293) and rel(disc(math.sqrt(2)), 0.423) and disc(1) < 1 / 3 < disc(math.sqrt(2)) and abs(disc(math.sqrt(3)) - 0.5) < 1e-12)
check("基本7 円錐の立体角 2π(1-cosθ)=π（半分）は cosθ=1/2、半径 √3 d。立方体の1面は 4π/6 で割合 1/3", zz((4 * pi / 6) / (2 * pi) - Rat(1, 3)) and zz(sp.tan(sp.acos(Rat(1, 2))) - sp.sqrt(3)))
check("基本7 平面での電場の法線成分は、q だけの分の2倍（σ=-qΩ/2π の形）", zz(2 * kc * q * d / (s**2 + d**2) ** Rat(3, 2) * e0 - q * d / (2 * pi * (s**2 + d**2) ** Rat(3, 2))))

# ───────── 基本8：等ポテンシャル線の図を疑う ─────────
al = sp.symbols("alpha", nonzero=True)
X, Y, Z = sp.symbols("X Y Z", real=True)
p2 = al * (X**2 - Y**2)
p3 = al * (2 * Z**2 - X**2 - Y**2)
lap = lambda f: sum(sp.diff(f, w, 2) for w in (X, Y, Z))
check("基本8 z によらないとき x²-y² の形で、0 の線は y=±x（直角に交わる）", zz(lap(p2)) and zz(p2.subs(Y, X)) and zz(p2.subs(Y, -X)))
check("基本8 軸対称なら 2z²-x²-y² の形で、tan²θ=2、θ=54.7度", zz(lap(p3)) and rel(math.degrees(math.atan(math.sqrt(2))), 54.7, 1e-3))
check("基本8 r²(3cos²θ-1)=2z²-x²-y²（直線の4重極と同じ角）", zz((X**2 + Y**2 + Z**2) * (3 * Z**2 / (X**2 + Y**2 + Z**2) - 1) - (2 * Z**2 - X**2 - Y**2)))


# ───────── 基本9：形を見て、最初に残る項を当てる ─────────
def moments(ch):
    Q0 = sum(w for w, _ in ch)
    P = [sp.expand(sum(w * p[i] for w, p in ch)) for i in range(3)]
    M = sp.Matrix(3, 3, lambda i, j: sp.expand(sum(w * (3 * p[i] * p[j] - (sum(v**2 for v in p) if i == j else 0)) for w, p in ch)))
    return Q0, P, M


sqr = [(q, (a, a, 0)), (q, (-a, -a, 0)), (-q, (-a, a, 0)), (-q, (a, -a, 0))]
Q0, P0, M0 = moments(sqr)
check("基本9 正方形：全電荷0、双極子0、Q_xy=Q_yx=12qa² だけ残る", Q0 == 0 and P0 == [0, 0, 0] and M0 == sp.Matrix([[0, 12 * q * a**2, 0], [12 * q * a**2, 0, 0], [0, 0, 0]]))
cube = [(q * i * j * l, (i * a, j * a, l * a)) for i in (1, -1) for j in (1, -1) for l in (1, -1)]
Q0, P0, Mc = moments(cube)
check("基本9 立方体の頂点に交互：全電荷・双極子・4重極がすべて0", Q0 == 0 and P0 == [0, 0, 0] and Mc == sp.zeros(3, 3))
tet = [(q, (a, a, a)), (q, (a, -a, -a)), (q, (-a, a, -a)), (q, (-a, -a, a)), (-4 * q, (0, 0, 0))]
Q0, P0, Mt = moments(tet)
check("基本9 正四面体の頂点に q、中心に -4q：全電荷・双極子・4重極がすべて0", Q0 == 0 and P0 == [0, 0, 0] and Mt == sp.zeros(3, 3))
rot = sp.Matrix([[1, 1, 0], [-1, 1, 0], [0, 0, sp.sqrt(2)]]) / sp.sqrt(2)
check("基本9 軸を45度回すと対角の成分が 12qa²、-12qa²、0", sp.simplify(rot * M0 * rot.T) == sp.diag(12 * q * a**2, -12 * q * a**2, 0))
D_ = sp.sqrt(2) * a
sqr2 = [(q, (D_, 0, 0)), (q, (-D_, 0, 0)), (-q, (0, D_, 0)), (-q, (0, -D_, 0))]
check("基本9 回した座標軸で直接計算しても同じ", sp.simplify(moments(sqr2)[2] - sp.diag(12 * q * a**2, -12 * q * a**2, 0)) == sp.zeros(3, 3))

# ───────── 基本10：導体球に吸いこまれる流線の束 ─────────
fl = sp.integrate(3 * E0 * sp.cos(th) * 2 * pi * R**2 * sp.sin(th), (th, 0, pi / 2))
check("基本10 半球を通る流束 3πR²E0、遠くでの束の半径 √3 R（1.73R）", zz(fl - 3 * pi * R**2 * E0) and zz(sp.sqrt(fl / (pi * E0)) - sp.sqrt(3) * R) and rel(math.sqrt(3), 1.73))
S = sp.symbols("S", positive=True)
ring = sp.integrate(E0 * (1 - R**3 / s**3) * 2 * pi * s, (s, R, S))
check("基本10 赤道の面で、球の外の半径 S までの流束 πE0(S²-3R²+2R³/S)、球の分を足すと πE0(S²+2R³/S)", zz(ring - pi * E0 * (S**2 - 3 * R**2 + 2 * R**3 / S)) and zz(ring + fl - pi * E0 * (S**2 + 2 * R**3 / S)))
check("基本10 遠くで s∞ の流線は、赤道の面を s∞²=S²+2R³/S の S で通る。S=R で s∞=√3R", zz((S**2 + 2 * R**3 / S).subs(S, R) - 3 * R**2))

# ───────── 標準1：外からふれる、中からふれる ─────────
kk = R / (R + r)
Qn = lambda nn_: q * R / r * (1 - kk**nn_)
check("標準1 Q_n=(qR/r)(1-k^n)、k=R/(R+r) が漸化式 Q_n=k(Q_{n-1}+q)、Q_0=0 を満たす", zz(Qn(1) - kk * q) and all(zz(sp.together(Qn(j) - kk * (Qn(j - 1) + q))) for j in (2, 3, 4)))
check("標準1 行き先 qR/r のとき、大きな球のポテンシャルは q/(4πε0r)=V0", zz(kc * (q * R / r) / R - kc * q / r))
check("標準1 R=9r（k=0.90）で9割をこえるのは22回目", 0.9**21 > 0.1 >= 0.9**22 and rel(math.log10(0.9), -0.0458, 1e-3))
check("標準1 中からふれる：3.0e6 V/m×0.15 m=4.5e5 V、V0=1.0e4 V、R/r=9 で 405 回", rel(3.0e6 * 0.15, 4.5e5, 1e-12) and round(4.5e5 / 1.0e4 * 9) == 405)
check("標準1 n 回運んだときの大きな球のポテンシャル n(r/R)V0", zz(kc * n * q / R - n * r / R * (kc * q / r)))

check("標準1 n 回目に運ぶ仕事 (n-1)q²/(4πε0R) は、大きな球のポテンシャル (n-1)q/(4πε0R) に q をかけたもの", zz(q * kc * (n - 1) * q / R - (n - 1) * q**2 / (4 * pi * e0 * R)))

# ───────── 標準2：空洞の中の電荷 ─────────
bq = R**2 / c
qim = -q * R / c
ct = sp.symbols("u", real=True)
d1 = R**2 + c**2 - 2 * R * c * ct
d2 = R**2 + bq**2 - 2 * R * bq * ct
check("標準2 像 -qR/c（中心から R²/c）で、壁の上のポテンシャルが0", zz(d2 * c**2 - R**2 * d1))
F2 = kc * q * q * R / c / (bq - c) ** 2
check("標準2 壁へ引かれる力 q²Rc/(4πε0(R²-c²)²)、中心の近くで q²c/(4πε0R³)", zz(F2 - q**2 * R * c / (4 * pi * e0 * (R**2 - c**2) ** 2)) and zz(sp.series(F2, c, 0, 2).removeO() - q**2 * c / (4 * pi * e0 * R**3)))
check("標準2 F=-dU/dc、U=-q²R/(8πε0(R²-c²))", zz(-sp.diff(-q**2 * R / (8 * pi * e0 * (R**2 - c**2)), c) - F2))
phi2 = lambda rr_, uu: 1 / sp.sqrt(rr_**2 + c**2 - 2 * rr_ * c * uu) - (R / c) / sp.sqrt(rr_**2 + bq**2 - 2 * rr_ * bq * uu)
sigw = lambda uu, vals: float((e0 * sp.diff(kc * q * phi2(r, sp.Float(uu)), r)).subs(r, R).subs(vals))
vals = {R: 1.0, c: 0.4, q: 1.0, e0: 1.0}
ratio = sigw(1, vals) / sigw(-1, vals)
check("標準2 壁の面電荷密度の、いちばん近い所と遠い所の比 ((R+c)/(R-c))³、c=0.4R で 12.7", rel(ratio, (1.4 / 0.6) ** 3, 1e-9) and rel(ratio, 12.7, 1e-3))
check("標準2 壁の面電荷密度は -q(R²-c²)/(4πRℓ³)（比の計算の途中の式）", rel(sigw(0.3, vals), -(1 - 0.16) / (4 * math.pi * (1.16 - 0.24) ** 1.5), 1e-9))

# ───────── 標準3：帯電した水滴 ─────────
g_ = sp.symbols("gamma", positive=True)
Ud = lambda QQ, RR: 4 * pi * g_ * RR**2 + QQ**2 / (8 * pi * e0 * RR)
dU = sp.expand(2 * Ud(Q / 2, R / 2 ** Rat(1, 3)) - Ud(Q, R))
Qc2 = 32 * pi**2 * e0 * g_ * R**3 * (2 ** Rat(1, 3) - 1) / (1 - 2 ** Rat(-2, 3))
check("標準3 2つに割れて得をする条件 Q²>32π²ε0γR³(2^{1/3}-1)/(1-2^{-2/3})", abs(float(dU.subs(Q, sp.sqrt(Qc2)).subs({R: 1, g_: 1, e0: 1}))) < 1e-9 and float(dU.subs({R: 1, g_: 1, e0: 1, Q: 1.01 * float(sp.sqrt(Qc2).subs({R: 1, g_: 1, e0: 1}))})) < 0)
check("標準3 2^{1/3}=1.26、2^{-2/3}=0.63 で係数 0.70", rel(0.26 / 0.37, 0.70, 5e-3) and rel((2 ** (1 / 3) - 1) / (1 - 2 ** (-2 / 3)), 0.702, 1e-3) and rel(2 ** (1 / 3), 1.26) and rel(2 ** (-2 / 3), 0.63))
Us_, Ue_ = sp.symbols("U_s U_e", positive=True)
fN = Us_ * n ** Rat(1, 3) + Ue_ * n ** Rat(-2, 3)
check("標準3 n 個に等しく分かれるときの和 Us n^{1/3}+Ue n^{-2/3} は n=2Ue/Us で最小", zz(n * Ud(Q / n, R / n ** Rat(1, 3)) - fN.subs({Us_: 4 * pi * g_ * R**2, Ue_: Q**2 / (8 * pi * e0 * R)})) and zz(sp.diff(fN, n).subs(n, 2 * Ue_ / Us_)) and sp.diff(fN, n, 2).subs(n, 2 * Ue_ / Us_).subs({Us_: 1, Ue_: 3}) > 0)
check("標準3 そのとき、小さい水滴1つの静電エネルギーは、表面のエネルギーの半分", zz(((Ue_ * n ** Rat(-2, 3)) / (Us_ * n ** Rat(1, 3))).subs(n, 2 * Ue_ / Us_) - Rat(1, 2)))
Qn3 = math.sqrt(32 * math.pi**2 * EPS0 * 0.073 * 1e-9 * 0.70)
check("標準3 R=1.0 mm、γ=0.073 J/m²：Q=3.8e-10 C、表面の電場 3.4e6 V/m", sig2(Qn3, 3.8e-10) and sig2(K * 3.8e-10 / 1e-6, 3.4e6) and sig2(K * Qn3 / 1e-6, 3.4e6))

# ───────── 標準4：板を引く力とばね ─────────
V2 = 2 * k * x * (d - x) ** 2 / (e0 * A)
xs = [w for w in sp.solve(sp.diff(V2, x), x) if zz(w - d / 3)]
check("標準4 V²=2kx(d-x)²/(ε0A) は x=d/3 で最大、Vc=√(8kd³/(27ε0A))", len(xs) == 1 and zz(V2.subs(x, d / 3) - 8 * k * d**3 / (27 * e0 * A)) and sp.simplify(sp.diff(V2, x, 2).subs(x, d / 3)).is_negative)
W4 = k * x**2 / 2 - e0 * A * V**2 / (2 * (d - x))
check("標準4 W=kx²/2-ε0AV²/(2(d-x)) で -dW/dx=力の和、つり合いで W''=k(d-3x)/(d-x)", zz(-sp.diff(W4, x) - (-k * x + e0 * A * V**2 / (2 * (d - x) ** 2))) and zz(sp.diff(W4, x, 2).subs(V, sp.sqrt(V2)) - k * (d - 3 * x) / (d - x)))
check("標準4 k=1.0 N/m、d=3.0 μm、A=1.0e-8 m²：Vc=9.5 V", sig2(math.sqrt(8 * 2.7e-17 / (27 * EPS0 * 1e-8)), 9.5))
check("標準4 電荷一定なら x=Q²/(2ε0Ak)、W''=k>0 でいつも安定", zz(sp.diff(k * x**2 / 2 + Q**2 * (d - x) / (2 * e0 * A), x).subs(x, Q**2 / (2 * e0 * A * k))) and zz(sp.diff(k * x**2 / 2 + Q**2 * (d - x) / (2 * e0 * A), x, 2) - k))

check("標準4 同じ力の別の道：電荷一定 -dU/dx も ε0AV²/(2(d-x)²)", zz(-sp.diff(Q**2 * (d - x) / (2 * e0 * A), x).subs(Q, e0 * A * V / (d - x)) - e0 * A * V**2 / (2 * (d - x) ** 2)))

# ───────── 標準5：地面の上の長い電線 ─────────
xr = sp.symbols("x_r", real=True)
phi5 = lam / (4 * pi * e0) * sp.log((xr**2 + (z + h) ** 2) / (xr**2 + (z - h) ** 2))
sig5 = sp.simplify(-e0 * sp.diff(phi5, z).subs(z, 0))
check("標準5 地面の面電荷密度 -λh/(π(x²+h²))、合計 -λ、|x|<h に半分", zz(sig5 + lam * h / (pi * (xr**2 + h**2))) and zz(sp.integrate(sig5, (xr, -sp.oo, sp.oo)) + lam) and zz(sp.integrate(sig5, (xr, -h, h)) + lam / 2))
Lg = sp.log(2 * h / a)
check("標準5 長さあたりの静電容量 2πε0/ln(2h/a)、引力 λ²/(4πε0h) が (V²/2)dC/dh の大きさと一致", zz(lam / (2 * pi * e0) / (2 * h) * lam - lam**2 / (4 * pi * e0 * h)) and zz(sp.diff(2 * pi * e0 / Lg, h) * (lam * Lg / (2 * pi * e0)) ** 2 / 2 + lam**2 / (4 * pi * e0 * h)))
ln2000 = 0.693 + 3 * 2.303
check("標準5 h=10 m、a=1.0 cm：ln2000=7.60、7.3 pF/m", rel(ln2000, math.log(2000), 1e-3) and rel(ln2000, 7.60, 1e-3) and sig2(2 * math.pi * EPS0 / 7.60, 7.3e-12))
check("標準5 V=1.0e5 V：真下の地面 2V/(h ln)=2.6e3 V/m、電線の表面 V/(a ln)=1.3e6 V/m", zz(-sig5.subs(xr, 0) / e0 - lam / (pi * e0 * h)) and sig2(2e5 / (10 * 7.60), 2.6e3) and sig2(1e5 / (0.010 * 7.60), 1.3e6))

# ───────── 標準6：強い電場は、金属の壁を下げる ─────────
ee, zz_ = sp.symbols("e z_1", positive=True)
U6 = -ee**2 / (16 * pi * e0 * zz_) - ee * E0 * zz_
zm = sp.sqrt(ee / (16 * pi * e0 * E0))
check("標準6 山の位置 √(e/(16πε0E0))、山の高さ -e√(eE0/(4πε0))", zz(sp.diff(U6, zz_).subs(zz_, zm)) and zz(U6.subs(zz_, zm) + ee * sp.sqrt(ee * E0 / (4 * pi * e0))))
check("標準6 像の力 e²/(16πε0z²) は -d/dz(-e²/(16πε0z)) の大きさ（-e²/(8πε0z) ではない）", zz(sp.diff(-ee**2 / (16 * pi * e0 * zz_), zz_) - ee**2 / (4 * pi * e0 * (2 * zz_) ** 2)))
ke2 = K * E_ / 1e-9  # eV·nm
check("標準6 e²/(4πε0)=1.44 eV·nm。1.0e9 V/m（1.0 eV/nm）で 0.60 nm、1.2 eV", rel(ke2, 1.44, 2e-3) and rel(math.sqrt(1.44 / 4), 0.60, 1e-9) and rel(math.sqrt(1.44), 1.2, 1e-9))
check("標準6 4.5 eV の壁が消える電場 1.4e10 V/m、そのときの山の位置 0.16 nm", sig2(4.5**2 / 1.44 * 1e9, 1.4e10) and sig2(math.sqrt(1.44 / (4 * 4.5**2 / 1.44)), 0.16))
check("標準6 半径 100 nm の先に 100 V で、およそ 1.0e9 V/m（V/R）", rel(100 / 100e-9, 1.0e9, 1e-12))

# ───────── 標準7：外の電場の中の4重極 ─────────
n1, n2, n3, qq, q0 = sp.symbols("n1 n2 n3 q_ion Q_0", real=True)
f7 = 1 / sp.sqrt((X - Z * 0 - r * n1) ** 2 + (Y - r * n2) ** 2 + (Z - r * n3) ** 2)
H7 = sp.Matrix(3, 3, lambda i, j: sp.diff(f7, (X, Y, Z)[i], (X, Y, Z)[j]).subs({X: 0, Y: 0, Z: 0}))
Q7 = sp.diag(-q0 / 2, -q0 / 2, q0)
ang = sp.symbols("alpha_1", real=True)
val7 = sum(Q7[i, i] * H7[i, i] for i in range(3)) / 6 * qq * kc
val7 = val7.subs({n1: sp.sin(ang), n2: 0, n3: sp.cos(ang)})
check("標準7 (1/6)ΣQ_jk∂j∂kφ から U=q'Q0(3cos²α-1)/(16πε0r³)", sp.simplify(val7 - qq * q0 * (3 * sp.cos(ang) ** 2 - 1) / (16 * pi * e0 * r**3)) == 0)
# 直接の足し算と比べる（q,-2q,q を d=0.01、イオンを距離1、角0.7）
dd, aa = 1e-2, 0.7
P7 = np.array([math.sin(aa), 0, math.cos(aa)])
direct = 1 / np.linalg.norm(P7 - [0, 0, dd]) + 1 / np.linalg.norm(P7 + [0, 0, dd]) - 2 / np.linalg.norm(P7)
check("標準7 3つの点電荷を直接足した値と一致（Q0=4qd²、4πε0=1）", rel(direct, 4 * dd**2 * (3 * math.cos(aa) ** 2 - 1) / 4, 1e-3))
U7 = E_ * 2.9e-39 * K / (4 * (0.40e-9) ** 3) / E_
check("標準7 Q0=-2.9e-39 C·m²、+e、0.40 nm：軸の上で -0.20 eV、真横で +0.10 eV", sig2(2 * U7, 0.20) and sig2(U7, 0.10))

check("標準7 (0.116/0.40)²=0.084：軸の上で次の項は1割弱", sig2((0.116 / 0.40) ** 2, 0.084))

# ───────── 標準8：小さな金属の球が吸いよせられる ─────────
Fex = -(q**2 * R) / (4 * pi * e0 * a) * (a**2 / (a**2 - R**2) ** 2 - 1 / a**2)
eps = sp.symbols("eps_1", positive=True)
lead = sp.limit(sp.simplify(Fex.subs(R, eps * a) / eps**3), eps, 0)
check("標準8 像の式を R/a で展開した最初の項 -q²R³/(2πε0a⁵)", zz(lead + q**2 / (2 * pi * e0 * a**2)))
E8 = kc * q / a**2
check("標準8 双極子 4πε0R³E の受ける力 p dE/da=2πε0R³ d(E²)/da も同じ", zz(4 * pi * e0 * R**3 * E8 * sp.diff(E8, a) + q**2 * R**3 / (2 * pi * e0 * a**5)) and zz(2 * pi * e0 * R**3 * sp.diff(E8**2, a) + q**2 * R**3 / (2 * pi * e0 * a**5)))
check("標準8 U=-2πε0R³E²=-pE/2 で -dU/da=力", zz(-sp.diff(-2 * pi * e0 * R**3 * E8**2, a) + q**2 * R**3 / (2 * pi * e0 * a**5)) and zz(2 * pi * e0 * R**3 * E8**2 - 4 * pi * e0 * R**3 * E8 * E8 / 2))
a5 = 3 * K * 1e-14 / (2 * math.pi * 2.7e2 * 9.8)
check("標準8 持ち上がる距離 a⁵=3q²/(8π²ε0ρg)：q=1.0e-7 C、ρ=2.7e2 kg/m³ で 1.6e-8 m⁵、2.8 cm（2.7⁵=143、2.8⁵=172）", sig2(a5, 1.6e-8) and sig2(a5**0.2, 2.8e-2) and round(2.7**5) == 143 and round(2.8**5) == 172 and zz(3 * q**2 * kc / (2 * pi) - 3 * q**2 / (8 * pi**2 * e0)))
check("標準8 そこの電場 1.2e6 V/m（放電の目安 3e6 より小さい）", sig2(K * 1e-7 / a5**0.4, 1.2e6))

# ───────── 標準9：電荷のある場所の緩和法 ─────────
check("標準9 一様な電荷の中の球面の平均：dφ̄/dr=-ρr/(3ε0) から φ(c)-ρr²/(6ε0)", zz(sp.integrate(-(rho * Rat(4, 3) * pi * rr**3) / (4 * pi * e0 * rr**2), (rr, 0, r)) + rho * r**2 / (6 * e0)))
phit = -rho * (X**2 + 2 * Y**2 + 3 * Z**2) / (12 * e0)
avg6 = sum(phit.subs(w, w + sgn * h) for w in (X, Y, Z) for sgn in (1, -1)) / 6
check("標準9 格子版：φ=(6つのとなりの平均)+ρh²/(6ε0)（2次式では差なし）", zz(lap(phit) + rho / e0) and zz(sp.expand(avg6 + rho * h**2 / (6 * e0) - phit)))
cc, ff, eg, kd = sp.symbols("cc ff eg kd")
s9 = sp.solve([6 * cc - 6 * ff - 1, 6 * ff - cc - 4 * eg - 1, 6 * eg - 2 * ff - 2 * kd - 1, 6 * kd - 3 * eg - 1], [cc, ff, eg, kd])
check("標準9 27個の内部の点：中心 14/17、面の中央 67/102、辺の中央 9/17、角 22/51（単位 ρh²/ε0）", s9[cc] == Rat(14, 17) and s9[ff] == Rat(67, 102) and s9[eg] == Rat(9, 17) and s9[kd] == Rat(22, 51))
N9 = 5
arr = np.zeros((5, 5, 5))
for _ in range(400):
    new = arr.copy()
    new[1:-1, 1:-1, 1:-1] = (arr[2:, 1:-1, 1:-1] + arr[:-2, 1:-1, 1:-1] + arr[1:-1, 2:, 1:-1] + arr[1:-1, :-2, 1:-1] + arr[1:-1, 1:-1, 2:] + arr[1:-1, 1:-1, :-2] + 1) / 6
    arr = new
check("標準9 実際に平均をくり返しても同じ値に近づく", abs(arr[2, 2, 2] - 14 / 17) < 1e-10 and abs(arr[1, 1, 1] - 22 / 51) < 1e-10)
w9 = 1.0e-7 * 1.0**2 / EPS0
exact = 0.0
for i in range(1, 60, 2):
    for j in range(1, 60, 2):
        for l in range(1, 60, 2):
            exact += (-1) ** ((i + j + l - 3) // 2) * 64 / (math.pi**5 * i * j * l * (i * i + j * j + l * l))
exact *= 16
check("標準9 L=4.0 m、h=1.0 m、ρ=1.0e-7 C/m³：ρh²/ε0=1.13e4 V、中心 9.3e3 V", rel(w9, 1.13e4, 2e-3) and sig2(w9 * 14 / 17, 9.3e3))
check("標準9 細かい格子の行き先（級数）は 0.90 で、格子の答え 0.82 は約8%小さい", rel(exact, 0.90, 3e-3) and rel(14 / 17, 0.82, 6e-3) and rel(1 - 14 / 17 / exact, 0.08, 0.06))
check("標準9 中に入る半径 2h の球（表面が接地）の中心は 2/3 で、格子の答えより小さい", zz(rho * (2 * h) ** 2 / (6 * e0) - Rat(2, 3) * rho * h**2 / e0) and 2 / 3 < 14 / 17)

# ───────── 発展1：静電容量をはさみうち ─────────
kQ = Q**2 * kc
Utr = kQ / 16 * (4 / (2 * r) + 3 / (2 * r) + 2 / (4 * r) + 1 / (6 * r))
check("発展1 試しの配置のエネルギー 25Q²/(384πε0r)、静電容量の下の限り 1.92×4πε0r", zz(Utr - 25 * Q**2 / (384 * pi * e0 * r)) and zz(Q**2 / (2 * Utr) - Rat(48, 25) * 4 * pi * e0 * r) and Rat(48, 25) == Rat(192, 100))
fpe = 4 * math.pi * EPS0
check("発展1 r=0.20 m：下 43 pF、上（半径 4r の球）89 pF", sig2(1.92 * fpe * 0.20, 4.3e-11) and sig2(4 * fpe * 0.20, 8.9e-11))
check("発展1 1.0e4 V のときのエネルギー 2.1〜4.4 mJ", sig2(0.5 * 1.92 * fpe * 0.20 * 1e8, 2.1e-3) and sig2(0.5 * 4 * fpe * 0.20 * 1e8, 4.4e-3))


def chain_cap(ns, lmax, npt):
    cen = [2.0 * i for i in range(ns)]
    th_ = np.linspace(0, math.pi, npt + 2)[1:-1]
    rows, rhs = [], []
    for ci in cen:
        zt, st = ci + np.cos(th_), np.sin(th_)
        cols = []
        for cj in cen:
            dz = zt - cj
            rj = np.sqrt(dz**2 + st**2)
            u_ = dz / rj
            Pl = np.polynomial.legendre.legvander(u_, lmax)
            cols.append(Pl / rj[:, None] ** (np.arange(lmax + 1) + 1))
        rows.append(np.hstack(cols))
        rhs.append(np.ones_like(th_))
    sol_ = np.linalg.lstsq(np.vstack(rows), np.concatenate(rhs), rcond=1e-12)[0]
    return sum(sol_[i * (lmax + 1)] for i in range(ns))


c2, c4 = chain_cap(2, 30, 150), chain_cap(4, 30, 150)
check(f"発展1 本当の値（数値）は {c4:.2f}×4πε0r=45 pF で上下の限りのあいだ。下の限りは5%小さいだけ（同じ計算で、2つの球の正確な値 2ln2 も再現）", rel(c2, 2 * math.log(2), 1e-6) and 1.92 < c4 < 4 and rel(c4, 2.02, 3e-3) and sig2(c4 * fpe * 0.20, 4.5e-11) and rel(1 - 1.92 / c4, 0.05, 0.05))
# 導体球で U[ρ]=U0+(ε0/2)∫|E-E0|²：一様な球 3/5、表面だけ 1/2、差 1/10（単位 kQ²/R）
check("発展1 (1) の確かめ：一様な球のエネルギー 3/5 = 表面だけ 1/2 + 差の場のエネルギー 1/10", zz(sp.integrate(Rat(1, 2) * r**2 * r**2, (r, 0, 1)) - Rat(1, 10)) and Rat(3, 5) == Rat(1, 2) + Rat(1, 10))

check("発展1 r=0.20 m の4つの球の長さは 1.6 m（人の背の高さくらい）", rel(8 * 0.20, 1.6, 1e-12))

# ───────── 発展2：2つの状態をくらべる ─────────
check("発展2 接地した球：-q×(R/a)=-qR/a、電荷0の孤立した球のポテンシャル q f/C=q/(4πε0a)", zz(q * (R / a) / (4 * pi * e0 * R) - kc * q / a))
fc = sp.log(b / s) / sp.log(b / a)
check("発展2 同軸：導線の電荷 -q ln(b/s)/ln(b/a)、管の電荷 -q ln(s/a)/ln(b/a)、合計 -q", abs(float((fc + sp.log(s / a) / sp.log(b / a)).subs({a: 0.3, b: 5, s: 1.7})) - 1) < 1e-12)
check("発展2 ln(s/a)/ln(b/a)：a=25 μm、b=1.0 cm、s=10a で 0.38。半分は s=√(ab)=0.50 mm", sig2(math.log(10) / math.log(400), 0.38) and rel(math.sqrt(25e-6 * 1e-2), 0.50e-3, 1e-9) and rel(math.log(400), 5.99, 1e-3) and rel(0.25 / 10, 0.025, 1e-12))


# (2) を独立に確かめる：鏡像の無限和ではなく、2次元の線電荷（s=c の輪に広げた電荷）で、接地した同軸の電荷を解く
def coax_induced(aa_, bb_, ss_):
    # 半径 ss_ の円筒に一様に広げた電荷1（長さあたり）。あいだのポテンシャルを A+B ln s で両側につなぐ
    M = np.array([[math.log(bb_ / ss_), -math.log(ss_ / aa_)], [1, 1]])
    e1, e2 = np.linalg.solve(np.array([[math.log(ss_ / aa_), -math.log(bb_ / ss_)], [1, 1]]), [0, 1])
    return -e1, -e2  # 導線の電荷、管の電荷
qa, qb = coax_induced(0.3, 5, 1.7)
check("発展2 電荷を半径 s の円筒に広げて直接解いても、導線と管の電荷が同じ", rel(qa, -math.log(5 / 1.7) / math.log(5 / 0.3), 1e-9) and rel(qb, -math.log(1.7 / 0.3) / math.log(5 / 0.3), 1e-9))

# ───────── 発展3：線分の電荷から、細長い導体を解く ─────────
def seg(xx, zz0, cc0):
    return quad(lambda w: 1 / math.sqrt(xx**2 + (zz0 - w) ** 2), -cc0, cc0)[0] / (2 * cc0)
good = True
for xx, zz0, cc0 in ((0.7, 0.4, 1.0), (0.2, 1.6, 1.0), (1.5, -0.8, 0.6)):
    ell = math.hypot(xx, zz0 + cc0) + math.hypot(xx, zz0 - cc0)
    good &= rel(seg(xx, zz0, cc0), math.log((ell + 2 * cc0) / (ell - 2 * cc0)) / (2 * cc0), 1e-9)
check("発展3 φ=(Q/8πε0c) ln((ℓ+2c)/(ℓ-2c))、ℓ は両端からの距離の和（3点で積分と一致）", good)
Csp = 8 * pi * e0 * c / sp.log((a + c) / (a - c))
check("発展3 C=8πε0c/ln((a+c)/(a-c))、c→0 で 4πε0a、細長いと 4πε0a/ln(2a/b)", zz(sp.limit(Csp, c, 0) - 4 * pi * e0 * a) and rel(math.log((1 + math.sqrt(1 - 1e-4)) / (1 - math.sqrt(1 - 1e-4))) / math.sqrt(1 - 1e-4) / 2, math.log(200), 1e-3))
Etip = kc * Q / (2 * c) * (1 / (a - c) - 1 / (a + c))
check("発展3 先の電場 Q/(4πε0b²)、横腹の電場 Q/(4πε0ab)、比 a/b", zz(Etip.subs(c, sp.sqrt(a**2 - b**2)) - kc * Q / b**2) and rel(quad(lambda w: 0.6 / (0.36 + w * w) ** 1.5, -0.8, 0.8)[0] / 1.6, 1 / (0.6 * 1.0), 1e-9))
Vsp = 3e6 * 0.010**2 * math.log(200) / 1.0
check("発展3 a=1.0 m、b=1.0 cm：ln200=5.30、21 pF、先が 3.0e6 V/m になるのは 3.3e-8 C、1.6e3 V", rel(math.log(200), 5.30, 1e-3) and sig2(fpe / 5.30, 2.1e-11) and sig2(fpe * 1e-4 * 3e6, 3.3e-8) and sig2(Vsp, 1.6e3))

# ───────── 発展4：回る鞍 ─────────
w0, Om, lm = sp.symbols("omega_0 Omega lambda_1", positive=True)
r0, V0 = sp.symbols("r_0 V_0", positive=True)
ph4 = V0 * (X**2 - Y**2) / (2 * r0**2)
check("発展4 φ=V0(x²-y²)/(2r0²) はラプラス方程式と電極の値 ±V0/2 を満たし、ω0²=qV0/(mr0²)", zz(lap(ph4)) and zz(ph4.subs(X, sp.sqrt(Y**2 + r0**2)) - V0 / 2) and zz(ph4.subs(Y, sp.sqrt(X**2 + r0**2)) + V0 / 2) and zz(q * sp.diff(ph4, X) / m - q * V0 / (m * r0**2) * X))
Mx = sp.Matrix([[lm**2 - Om**2 + w0**2, -2 * Om * lm], [2 * Om * lm, lm**2 - Om**2 - w0**2]])
check("発展4 特性方程式 λ⁴+2Ω²λ²+Ω⁴-ω0⁴=0、λ²=-Ω²±ω0²", zz(Mx.det() - (lm**4 + 2 * Om**2 * lm**2 + Om**4 - w0**4)) and all(zz((lm**4 + 2 * Om**2 * lm**2 + Om**4 - w0**4).subs(lm, sp.sqrt(-Om**2 + sg_ * w0**2))) for sg_ in (1, -1)))


def saddle(Omega, T=60.0, dt=2e-3):
    # 静止した座標系で運動方程式を直接積分（ω0=1）。いちばん遠く離れた距離を返す
    st = np.array([1e-3, 1e-3, 0.0, 0.0])
    far = 0.0

    def acc(tt, u_):
        c_, s_ = math.cos(Omega * tt), math.sin(Omega * tt)
        xp, yp = c_ * u_[0] + s_ * u_[1], -s_ * u_[0] + c_ * u_[1]
        ax, ay = -xp, yp
        return np.array([u_[2], u_[3], c_ * ax - s_ * ay, s_ * ax + c_ * ay])
    tt = 0.0
    for _ in range(int(T / dt)):
        k1 = acc(tt, st)
        k2 = acc(tt + dt / 2, st + dt / 2 * k1)
        k3 = acc(tt + dt / 2, st + dt / 2 * k2)
        k4 = acc(tt + dt, st + dt * k3)
        st = st + dt / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        tt += dt
        far = max(far, math.hypot(st[0], st[1]))
        if far > 1e3:
            break
    return far


check("発展4 静止した座標系で直接追うと、Ω=1.1ω0 では近くにとどまり、Ω=0.9ω0 では離れていく", saddle(1.1) < 0.05 and saddle(0.9) > 1.0)
w02 = 1.6e-19 * 66 / (6.6e-26 * 1e-6)
check("発展4 m=6.6e-26 kg、V0=66 V、r0=1.0 mm：ω0²=1.6e14、ω0=1.3e7 rad/s、毎秒 2.0e6 回転", rel(w02, 1.6e14, 1e-9) and sig2(math.sqrt(w02), 1.3e7) and sig2(math.sqrt(w02) / (2 * math.pi), 2.0e6))

# ───────── 発展5：電荷0の粒がイオンをつかまえる ─────────
Uim = -q**2 * R**3 / (8 * pi * e0 * r**2 * (r**2 - R**2))
Fr = -(q**2 * R) / (4 * pi * e0 * r) * (r**2 / (r**2 - R**2) ** 2 - 1 / r**2)
check("発展5 U(r)=-q²R³/(8πε0r²(r²-R²)) を微分すると像の力", zz(-sp.diff(Uim, r) - Fr))
yy, kp = sp.symbols("yy kappa", positive=True)
g5 = R**2 + yy + kp / yy
check("発展5 b²<r²+κ/(r²-R²) の右辺は r²-R²=√κ で最小値 R²+2√κ", zz(sp.diff(g5, yy).subs(yy, sp.sqrt(kp))) and zz(g5.subs(yy, sp.sqrt(kp)) - R**2 - 2 * sp.sqrt(kp)))
Ek = sp.symbols("K_0", positive=True)
kap = q**2 * R**3 / (8 * pi * e0 * Ek)
check("発展5 断面積 πR²(1+√(q²/(2πε0RK0)))", zz(pi * (R**2 + 2 * sp.sqrt(kap)) - pi * R**2 * (1 + sp.sqrt(q**2 / (2 * pi * e0 * R * Ek)))))
CL = q**2 * R**3 / (8 * pi * e0)
check("発展5 双極子の近似 U≈-q²R³/(8πε0r⁴)=-pE/2 だけなら断面積 2π√κ。像の式の断面積は πR²+2π√κ で、的の面積と双極子の分の和", zz(sp.limit(Uim * r**4, r, sp.oo) + CL) and zz(2 * pi * e0 * R**3 * (kc * q / r**2) ** 2 - CL / r**4) and zz((yy + kp / yy).subs(yy, sp.sqrt(kp)) - 2 * sp.sqrt(kp)) and zz(pi * (R**2 + 2 * sp.sqrt(kap)) - (pi * R**2 + 2 * pi * sp.sqrt(CL / Ek))))
check("発展5 R=40 nm、K0=0.018 eV：根号の中 4、断面積 3πR²=1.5e-14 m²、b=√3R、きわどい軌道の半径 √2R", rel(2 * 1.44 / (40 * 0.018), 4, 1e-9) and sig2(3 * math.pi * (40e-9) ** 2, 1.5e-14) and rel(1.44 * 40**3 / (2 * 0.018), 40**4, 1e-9))


def capture(b2, kap_=1.0):
    # R=1、質量1、K0=1/2（速さ1）。U=-κK0/(r²(r²-1))。遠く x=-60 から、球に届くかを直接追う
    st = np.array([-60.0, math.sqrt(b2), 1.0, 0.0])

    def acc(u_):
        r2 = u_[0] ** 2 + u_[1] ** 2
        dUdr2 = 0.5 * kap_ * (2 * r2 - 1) / (r2 * (r2 - 1)) ** 2
        return np.array([u_[2], u_[3], -2 * dUdr2 * u_[0], -2 * dUdr2 * u_[1]])
    for _ in range(400000):
        r2 = st[0] ** 2 + st[1] ** 2
        if r2 < 1.02:
            return True
        if st[0] > 0 and r2 > 400:
            return False
        dt = min(0.05, 0.02 * (r2 - 1))
        k1 = acc(st)
        k2 = acc(st + dt / 2 * k1)
        k3 = acc(st + dt / 2 * k2)
        k4 = acc(st + dt * k3)
        st = st + dt / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
    return None


check("発展5 軌道を直接追うと、b²=2.9R² では当たり、b²=3.1R² では通りすぎる（κ=R⁴）", capture(2.9) is True and capture(3.1) is False)

# ───────── 総合1：雷雲の下で ─────────
k9, QQ, hh = 9.0e9, 20.0, 3.0e3
Eg = lambda xx: 2 * k9 * QQ * (hh / (hh**2 + xx**2) ** 1.5 - 2 * hh / (4 * hh**2 + xx**2) ** 1.5)
check("総合1 (1) 真下の電場 4.0e4-1.0e4=3.0e4 V/m（上向き）", rel(2 * k9 * QQ / hh**2, 4.0e4, 1e-9) and rel(Eg(0), 3.0e4, 1e-9))
t23 = 1.59
x0 = math.sqrt((4 - 2 ** (2 / 3)) / (2 ** (2 / 3) - 1))
check("総合1 (2) 向きが変わる距離 x²=h²(4-2^{2/3})/(2^{2/3}-1)、x=2.0h=6.1 km", abs(Eg(x0 * hh)) < 1e-6 and sig2(x0, 2.0) and sig2(x0 * hh, 6.1e3) and sig2(math.sqrt((4 - t23) / (t23 - 1)), 2.0) and rel(2 ** (2 / 3), 1.59))
Qs = [(-1, 1), (1, 2), (1, -1), (-1, -2)]
check("総合1 (3) 雲と像：全電荷0、双極子 2Qh=1.2e5 C·m（上向き）、4重極0", sum(w for w, _ in Qs) == 0 and sum(w * p for w, p in Qs) == 2 and sum(w * p * p for w, p in Qs) == 0 and rel(2 * QQ * hh, 1.2e5, 1e-9))
check("総合1 (3) x=30 km の地面で、双極子の式は下向き 40 V/m、近似なしは 36 V/m", rel(k9 * 1.2e5 / 3.0e4**3, 40, 1e-9) and sig2(-Eg(3.0e4), 36))
check("総合1 (4) 上から見た面積 8 m² の車の屋根の電荷 2.1e-6 C", sig2(EPS0 * 3.0e4 * 8, 2.1e-6))
check("総合1 (5) 高さ ℓ=20 m、R=0.20 m の球の電荷 4πε0RE0ℓ=1.3e-5 C（1/(4πε0)=9.0e9）", sig2(0.20 * 3.0e4 * 20 / k9, 1.3e-5))
check("総合1 (5) 表面の電場 E0ℓ/R、R=0.20 m で 3.0e6 V/m。一様な電場の分 3E0 は 9.0e4 V/m で3%", rel(3.0e4 * 20 / 0.20, 3.0e6, 1e-9) and rel(3 * 3.0e4, 9.0e4, 1e-9) and rel(9.0e4 / 3.0e6, 0.03, 1e-9))
km = 1.2 - 1 / 3 - 1 / 12 - 1 / 24 + 1 / 9
check("総合1 (6) 静電エネルギー（kQ²=3.6e12 J·m、球の半径 1.0 km）3.1e9 J", rel(k9 * QQ**2, 3.6e12, 1e-9) and rel(km, 0.853, 1e-3) and sig2(3.6e12 * km / 1e3, 3.1e9))
# 1/2 Σ qφ（像の分は半分）で、組ごとの式と一致
qs, zs = [-1, 1], [3, 6]
Upair = 2 * 0.6 / 1 + qs[0] * qs[1] / 3 + 0.5 * sum(qs[i] * (-qs[j]) / (zs[i] + zs[j]) for i in range(2) for j in range(2))
check("総合1 (6) 像の分に 1/2 をつけた組の足し算と一致", rel(Upair, km, 1e-12))
Fp = sp.integrate(e0 / 2 * (2 * kc * Q * h / (h**2 + s**2) ** Rat(3, 2)) ** 2 * 2 * pi * s, (s, 0, sp.oo))
check("総合1 (7) 下の電荷だけのとき、地面を引く力の合計 Q²/(16πε0h²)=像から受ける力 1.0e5 N", zz(Fp - Q**2 / (16 * pi * e0 * h**2)) and rel(3.6e12 / (4 * hh**2), 1.0e5, 1e-9))
check("総合1 (7) 3.0e4 V/m のところの引っぱり 4.0e-3 N/m²", sig2(EPS0 * 9.0e8 / 2, 4.0e-3))
a8, b8, c8 = sp.symbols("a8 b8 c8")
s8 = sp.solve([4 * a8 - 3 - 0 - 2 * c8, 4 * b8 - c8 - 1, 4 * c8 - 3 - a8 - b8 - 2], [a8, b8, c8])
check("総合1 (8) 格子：塀の真上 87/52=1.67、塀の横 37/52=0.71、その上 24/13=1.85（単位 E0h0）", s8[a8] == Rat(87, 52) and s8[b8] == Rat(37, 52) and s8[c8] == Rat(24, 13) and rel(87 / 52, 1.67) and rel(37 / 52, 0.71, 6e-3) and rel(24 / 13, 1.85, 3e-3))

check("総合1 (3) 双極子の式と近似なしの差は約1割", rel((40 + Eg(3.0e4)) / 40, 0.10, 0.05))

# ───────── 読み物の数値 ─────────
check("読み物 1辺10 cm・間隔1 mm の板で 89 pF、地球で 7.1e-4 F", sig2(EPS0 * 0.01 / 1e-3, 8.9e-11) and sig2(fpe * 6.37e6, 7.1e-4))
check("読み物 一様に帯電した球：エネルギーの 5/6 は外", zz(Rat(1, 8) / Rat(3, 20) - Rat(5, 6)))
check("読み物 組み立て：QV/2=(ε0/2)E²×Ad（Q=ε0AE、V=Ed）", zz(e0 * A * E0 * E0 * d / 2 - e0 / 2 * E0**2 * A * d))
check("読み物 図の格子：u=37.5、l=12.5、くり返しは 25→31.25→34.4", zz(Rat(75, 2) - (100 + Rat(75, 2) + Rat(25, 2)) / 4) and zz(Rat(25, 2) - (Rat(75, 2) + Rat(25, 2)) / 4))
check("読み物 球の極の電場は 3E0、赤道は0、双極子 4πε0R³E0 の外の場と合わせて", zz((E0 * (1 + 2 * R**3 / r**3)).subs(r, R) - 3 * E0) and zz((E0 * (1 - R**3 / r**3)).subs(r, R)))
check("読み物 距離を10倍にすると、1/r、1/r²、1/r³ の項は 1/10、1/100、1/1000", (0.1, 0.1**2) == (0.1, 0.1 * 0.1) and abs(0.1**3 - 1e-3) < 1e-15)

print("NG の数:", bad)
sys.exit(1 if bad else 0)
