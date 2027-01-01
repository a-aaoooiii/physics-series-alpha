# 問題集 第4巻・読み物 第4巻の目次案に書いた式と数値の確かめ
# 使い方：python3 /tmp/plans/checks/plan_p04.py　（1つでも合わなければ終了コード1）
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq, minimize, minimize_scalar

NG = 0


def ok(name, cond, note=""):
    global NG
    good = bool(cond)
    if not good:
        NG += 1
    print(("OK " if good else "NG ") + name + (("　" + str(note)) if note != "" else ""))


def close(a, b, tol=1e-9):
    return abs(a - b) <= tol * max(1.0, abs(b))


def rnd(x, s, d):
    """x を小数 d けたに丸めると s になるか"""
    return abs(round(float(x), d) - s) < 10 ** (-d) * 1e-6


def zero(e):
    return sp.simplify(e) == 0


def line(F, r, a, b):
    """線積分（数値）。F(p) と r(t) は numpy 配列を返す"""
    def f(t):
        h = 1e-6 * (b - a)
        dr = (r(t + h) - r(t - h)) / (2 * h)
        return float(np.dot(F(r(t)), dr))
    return quad(f, a, b, epsabs=1e-9, epsrel=1e-9)[0]


g = 9.8
t = sp.symbols("t", real=True)

# ───────────── 基本 ─────────────
# 基本1
u, D = 13.0, 600.0
air = np.array([12.0, 5.0])
w = np.array([0.0, -5.0])
gd = air + w
ok("基本1(1) 機首の向き (12, 5)、地面に対する速度 (12, 0)", close(np.hypot(*air), u) and np.allclose(gd, [12, 0]))
Tc = 2 * D / gd[0]
ok("基本1(1) 横風の往復 100 s", close(Tc, 100))
go, back = D / (u + 5), D / (u - 5)
ok("基本1(2) 追い風 33.3 s、向かい風 75 s、往復 108 s", rnd(go, 33.3, 1) and close(back, 75) and rnd(go + back, 108.3, 1))
ok("基本1(2) 風がないとき 92.3 s", rnd(2 * D / u, 92.3, 1))
U_, W_, D_ = sp.symbols("u w D", positive=True)
Tpar = D_ / (U_ + W_) + D_ / (U_ - W_)
Tperp = 2 * D_ / sp.sqrt(U_**2 - W_**2)
ok("基本1(3) 往復 2Du/(u^2-w^2)、横風 2D/sqrt(u^2-w^2)、比 u/sqrt(u^2-w^2) = 13/12",
   zero(Tpar - 2 * D_ * U_ / (U_**2 - W_**2)) and close((go + back) / Tc, 13 / 12))

# 基本2
ax, ay, az = sp.symbols("a_x a_y a_z", real=True)
nx, ny, nz = sp.symbols("n_x n_y n_z", real=True)
A = sp.Matrix([ax, ay, az])
n = sp.Matrix([nx, ny, nz])
b_ = A - 2 * A.dot(n) * n
r1 = sp.expand(b_.dot(b_) - A.dot(A))
r1 = sp.factor(r1)
ok("基本2(1) |b| = |a|（n が単位ベクトルなら）", zero(r1.subs(nz, sp.sqrt(1 - nx**2 - ny**2))))
ok("基本2(1) b・n = -a・n（なす角が等しい）", zero((b_.dot(n) + A.dot(n)).subs(nz, sp.sqrt(1 - nx**2 - ny**2))))
import itertools
E3 = [sp.Matrix([1, 0, 0]), sp.Matrix([0, 1, 0]), sp.Matrix([0, 0, 1])]
allok = True
for perm in itertools.permutations(E3):
    v = A
    for q in perm:
        v = v - 2 * v.dot(q) * q
    allok &= zero(sp.Matrix(v + A).norm() ** 2)
ok("基本2(2) 3枚の鏡で -a（順番によらない）", allok)
a0 = np.array([2, 1, 2]) / 3
out = np.array([-a0[0], -a0[1], a0[2]])
ok("基本2(3) 2枚だけだと、来た向きとの cos は 1/9（約 84°）", close(np.dot(out, -a0), 1 / 9) and rnd(math.degrees(math.acos(1 / 9)), 84, 0))

# 基本3
a, b, c = sp.symbols("a b c", positive=True)
PA, PB, PC = sp.Matrix([a, 0, 0]), sp.Matrix([0, b, 0]), sp.Matrix([0, 0, c])
S = (PB - PA).cross(PC - PA) / 2
ok("基本3(1) 面積ベクトル (bc, ca, ab)/2", S == sp.Matrix([b * c, c * a, a * b]) / 2)
ok("基本3(2) S^2 = S1^2 + S2^2 + S3^2", zero(S.dot(S) - ((b * c / 2) ** 2 + (c * a / 2) ** 2 + (a * b / 2) ** 2)))
h = PA.dot(S) / S.norm()
ok("基本3(3) 1/h^2 = 1/a^2 + 1/b^2 + 1/c^2（法線の向きの成分）", zero(1 / h**2 - 1 / a**2 - 1 / b**2 - 1 / c**2))
ok("基本3(3) 体積 abc/6 = S h/3 と一致", zero(a * b * c / 6 - S.norm() * h / 3))
sub = {a: 2, b: 3, c: 6}
ok("基本3 a=2, b=3, c=6：S = 3√14 ≈ 11.2、h = 6/√14 ≈ 1.60",
   zero(S.norm().subs(sub) - 3 * sp.sqrt(14)) and zero(h.subs(sub) - 6 / sp.sqrt(14)) and rnd(3 * 14**.5, 11.2, 1) and rnd(6 / 14**.5, 1.60, 2))

# 基本4
r = sp.Matrix([t**3 / 3 - t, t**2, 0])
v = r.diff(t)
acc = v.diff(t)
ok("基本4(1) v = (t^2-1, 2t, 0)、速さ t^2+1、a = (2t, 2, 0)",
   v == sp.Matrix([t**2 - 1, 2 * t, 0]) and zero(v.dot(v) - (t**2 + 1) ** 2) and acc == sp.Matrix([2 * t, 2, 0]))
ap = sp.simplify(acc.dot(v) / (t**2 + 1))
ok("基本4(2) 進む向きの成分 2t = d|v|/dt", zero(ap - 2 * t))
ok("基本4(2) 進む向きに垂直な成分の大きさはいつも 2", zero(acc.dot(acc) - ap**2 - 4))
s3 = sp.sqrt(3)
ok("基本4(3) t = ±√3 で同じ点 (0, 3)", r.subs(t, s3) == sp.Matrix([0, 3, 0]) and r.subs(t, -s3) == sp.Matrix([0, 3, 0]))
v1, v2 = v.subs(t, s3), v.subs(t, -s3)
ok("基本4(3) そこでの2つの速度 (2, ±2√3) のなす角 120°", zero(v1.dot(v2) / (v1.norm() * v2.norm()) + sp.Rational(1, 2)))
ok("基本4 図：t=0 で (0,0)、t=1 で (-2/3, 1)、t=2 で (2/3, 4)", r.subs(t, 1) == sp.Matrix([sp.Rational(-2, 3), 1, 0]) and r.subs(t, 2) == sp.Matrix([sp.Rational(2, 3), 4, 0]))

# 基本5
P1, P2, P3 = np.array([0, 0.0]), np.array([0.80, 0.784]), np.array([1.60, 1.176])
d2 = P3 - 2 * P2 + P1
H = math.sqrt(-d2[1] / g)
ok("基本5(2) 差の差 (0, -0.392) m から時間間隔 0.20 s", np.allclose(d2, [0, -0.392]) and close(H, 0.20))
V2 = (P3 - P1) / (2 * H)
ok("基本5(2) 2枚目の速度 (4.0, 2.94) m/s", np.allclose(V2, [4.0, 2.94]))
ok("基本5(3) 最高点は2枚目の 0.30 s あと、(2.0, 1.225) m", close(V2[1] / g, 0.30) and np.allclose([P2[0] + 4 * 0.3, P2[1] + V2[1] ** 2 / (2 * g)], [2.0, 1.225]))
ok("基本5(3) 確かめ：1枚目の速度の鉛直成分 4.9 m/s、4.9^2/(2g) = 1.225 m", close(V2[1] + g * H, 4.9) and close(4.9**2 / (2 * g), 1.225))
x0, vx, ac, hh = sp.symbols("x_0 v_x a_c h")
f = lambda s: x0 + vx * s + ac * s**2 / 2
ok("基本5(1) r(t+h)-2r(t)+r(t-h) = a h^2、(r(t+h)-r(t-h))/2h = v(t)",
   zero(f(t + hh) - 2 * f(t) + f(t - hh) - ac * hh**2) and zero((f(t + hh) - f(t - hh)) / (2 * hh) - (vx + ac * t)))

# 基本6
hf = lambda x, y: 50 + 0.30 * x + 0.10 * y + 0.004 * x * y - 0.005 * x**2
tab = {(x, y): round(hf(x, y), 6) for x in (0, 10, 20) for y in (0, 10, 20)}
want = {(0, 0): 50.0, (10, 0): 52.5, (20, 0): 54.0, (0, 10): 51.0, (10, 10): 53.9, (20, 10): 55.8, (0, 20): 52.0, (10, 20): 55.3, (20, 20): 57.6}
ok("基本6 表の9つの値", all(close(tab[k], want[k]) for k in want))
T_ = want
ok("基本6(1) 中央の傾き 東へ 0.24、北へ 0.14", close((T_[20, 10] - T_[0, 10]) / 20, 0.24) and close((T_[10, 20] - T_[10, 0]) / 20, 0.14))
ok("基本6(1) 片側の差 0.29 と 0.19 の平均が 0.24", close((T_[10, 10] - T_[0, 10]) / 10, 0.29) and close((T_[20, 10] - T_[10, 10]) / 10, 0.19))
sx0, sx20 = (T_[20, 0] - T_[0, 0]) / 20, (T_[20, 20] - T_[0, 20]) / 20
sy0, sy20 = (T_[0, 20] - T_[0, 0]) / 20, (T_[20, 20] - T_[20, 0]) / 20
ok("基本6(2) 東への傾きは y=0 で 0.20、y=20 で 0.28", close(sx0, 0.20) and close(sx20, 0.28))
ok("基本6(2) 北への傾きは x=0 で 0.10、x=20 で 0.18", close(sy0, 0.10) and close(sy20, 0.18))
dd = (T_[20, 20] - T_[20, 0] - T_[0, 20] + T_[0, 0])
ok("基本6(2) どちらの順でも 0.0040 /m（差の差 1.6 m ÷ 400 m²）", close((sx20 - sx0) / 20, 0.004) and close((sy20 - sy0) / 20, 0.004) and close(dd, 1.6))
ok("基本6(3) x での2階 -0.010 /m", close((T_[20, 10] - 2 * T_[10, 10] + T_[0, 10]) / 100, -0.010))

# 基本7
R1, R2 = sp.symbols("R_1 R_2", positive=True)
R = R1 * R2 / (R1 + R2)
ok("基本7(1) ∂R/∂R1 = (R/R1)^2、重みの和 R/R1 + R/R2 = 1", zero(R.diff(R1) - (R / R1) ** 2) and zero(R / R1 + R / R2 - 1))
Rv = 20.4 * 29.1 / (20.4 + 29.1)
ok("基本7(2) 20 Ω と 30 Ω：R = 12 Ω、重み 0.6 と 0.4、+2.0% と -3.0% で1次は0", R.subs({R1: 20, R2: 30}) == 12 and close(0.6 * 2 - 0.4 * 3, 0))
ok("基本7(2) 本当の値 11.993 Ω（-0.06%）", rnd(Rv, 11.993, 3) and rnd((Rv / 12 - 1) * 100, -0.06, 2))

# 基本8
hm = lambda x, y: 300 - 100 * ((x / 500) ** 2 - 1) ** 2 - 100 * (y / 500) ** 2
xs, ys = sp.symbols("x y", real=True)
hs = 300 - 100 * ((xs / 500) ** 2 - 1) ** 2 - 100 * (ys / 500) ** 2
G = [sp.lambdify((xs, ys), hs.diff(q)) for q in (xs, ys)]
gA = (G[0](0, -250), G[1](0, -250))
gB = (G[0](500, -100), G[1](500, -100))
gC = (G[0](250, -250), G[1](250, -250))
ok("基本8 A(0,-250)：高さ 175 m、勾配 (0, 0.20)", close(hm(0, -250), 175) and np.allclose(gA, (0, 0.20)))
ok("基本8 B(500,-100)：高さ 296 m、勾配 (0, 0.08)", close(hm(500, -100), 296) and np.allclose(gB, (0, 0.08)))
ok("基本8 C(250,-250)：高さ 219 m、勾配 (0.30, 0.20)、大きさ 0.36", rnd(hm(250, -250), 219, 0) and np.allclose(gC, (0.30, 0.20)) and rnd(np.hypot(*gC), 0.36, 2))
ya = [500 * math.sqrt((200 - q) / 100) for q in (174, 175, 176)]
yb = [500 * math.sqrt((300 - q) / 100) for q in (295, 296, 297)]
ok("基本8 1 m ごとの等高線の間隔 A で約 5 m、B で約 12.5 m", close((ya[0] - ya[2]) / 2, 5, 2e-2) and close((yb[0] - yb[2]) / 2, 12.5, 2e-2))
ok("基本8 峠 P(0,0) は高さ 200 m で勾配0、山頂 (±500,0) は 300 m", close(hm(0, 0), 200) and close(G[0](0, 0), 0) and close(G[1](0, 0), 0) and close(hm(500, 0), 300) and close(hm(-500, 0), 300))
ok("基本8(4) 傾き 0.05 の道：cosθ = 1/4、θ ≈ 76°", rnd(math.degrees(math.acos(0.05 / 0.20)), 76, 0))
def flow(p0):
    s = solve_ivp(lambda s_, p: [G[0](*p) * 1000, G[1](*p) * 1000], (0, 60), p0, rtol=1e-8, atol=1e-8)
    return s.y[:, -1]
ok("基本8(2) いちばん急な登りをたどると A→峠、少し東の点→東の山頂、C→東の山頂",
   np.allclose(flow([0, -250]), [0, 0], atol=0.5) and np.allclose(flow([1, -250]), [500, 0], atol=0.5) and np.allclose(flow([250, -250]), [500, 0], atol=0.5))

# 基本9
hgt, TT = 1.2, 50.0
r_a, r_b = math.hypot(1.6, hgt), math.hypot(0.5, hgt)
W9 = quad(lambda q: TT * q / math.hypot(q, hgt), 0.5, 1.6)[0]
ok("基本9 綱の長さ 2.0 m → 1.3 m、仕事 35 J", close(r_a, 2.0) and close(r_b, 1.3) and close(W9, 35.0) and close(TT * (r_a - r_b), 35))
ok("基本9 誤りの例 50 × 1.1 = 55 J", close(TT * 1.1, 55))
pull = np.array([0.0, 0.0, hgt])
F9 = lambda p: TT * (pull - p) / np.linalg.norm(pull - p)
path = lambda s: np.array([-1.6 + 1.1 * s, 0.7 * math.sin(math.pi * s), 0.0])
ok("基本9(3) 曲がった道でも 35 J", close(line(F9, path, 0, 1), 35.0, 1e-6))
ok("基本9 箱（20 kg）は床から浮かない：張力の上向き成分は 50 N 未満 < 196 N", TT * hgt / r_b < 20 * g and close(20 * g, 196))

lt = sp.Function("X")(t)
yt = sp.Function("Y")(t)
L9 = sp.sqrt(lt**2 + yt**2 + sp.Rational(36, 25))
ok("基本9(3) dℓ/dt = û・v（ℓ^2 の微分から）", zero(L9.diff(t) - (lt * lt.diff(t) + yt * yt.diff(t)) / L9))

# 基本10
cc, X1, X2, LL = 20.0, 0.10, 0.30, 0.50
ok("基本10(1) 1周の仕事 cL(x2-x1) = 2.0 J", close(cc * X2 * LL - cc * X1 * LL, 2.0))
q1, q2, q3, k0 = sp.symbols("x y z c")
curl = sp.diff(k0 * q1, q1) - sp.diff(sp.Integer(0), q2)
ok("基本10(3) (0, cx) は ∂Fy/∂x - ∂Fx/∂y = c で0でない", zero(curl - k0))
ok("基本10(2) (cx, cy) は U = -c(x^2+y^2)/2、(cx, 0) は U = -c x^2/2",
   zero(-(-k0 * (q1**2 + q2**2) / 2).diff(q1) - k0 * q1) and zero(-(-k0 * (q1**2 + q2**2) / 2).diff(q2) - k0 * q2) and zero(-(-k0 * q1**2 / 2).diff(q1) - k0 * q1))

# 基本11
m11, cb = 80.0, 0.25
Pg, Pa = m11 * g * 0.050 * 5.0, cb * 5.0**3
ok("基本11(2) 登り：重力に 196 W、空気に 31 W、合わせて 227 W（重力の分は約 86%）", close(Pg, 196) and rnd(Pa, 31, 0) and rnd(Pg + Pa, 227, 0) and rnd(Pg / (Pg + Pa) * 100, 86, 0))
ok("基本11(3) 平らな道で 250 W なら 10 m/s", close(cb * 10**3, 250))
ok("基本11(3) こがずに下ると 12.5 m/s", rnd(math.sqrt(m11 * g * 0.050 / cb), 12.5, 1))
ok("基本11(3) 平らな道で速さを2倍にすると仕事率は8倍", 2**3 == 8)

# ───────────── 標準 ─────────────
# 標準1
al, ga = sp.symbols("alpha gamma", real=True)
ok("標準1(1) cosα cos(γ-α) = (cosγ + cos(2α-γ))/2", zero(sp.expand_trig(sp.cos(al) * sp.cos(ga - al) - (sp.cos(ga) + sp.cos(2 * al - ga)) / 2)))
bestok = True
for gdeg in (0, 40, 90, 120, 150):
    G_ = math.radians(gdeg)
    m_ = minimize_scalar(lambda q: -math.cos(q) * math.cos(G_ - q), bounds=(0, max(G_, 1e-3)), method="bounded", options={"xatol": 1e-10})
    bestok &= abs(-m_.fun - math.cos(G_ / 2) ** 2) < 1e-8 and abs(m_.x - G_ / 2) < 2e-3
ok("標準1(1) いちばん大きいのは α = γ/2 で cos^2(γ/2)", bestok)
ok("標準1(2) γ = 120° で kw/4、α = 60°", close(math.cos(math.radians(60)) ** 2, 0.25))
m_ = minimize_scalar(lambda q: math.cos(q) * math.cos(q / 2) ** 2, bounds=(math.pi / 2, math.pi), method="bounded", options={"xatol": 1e-10})
ok("標準1(3) 風上へ近づく速さは γ = 120° で最大、kw/(8b)", abs(math.degrees(m_.x) - 120) < 1e-3 and close(-m_.fun, 1 / 8))
ok("標準1(3) kw/b = 2.0 m/s：船の速さ 0.50、風上へ 0.25 m/s、900 m に 3600 s、風下へは 450 s（8倍）",
   close(2.0 / 4, 0.5) and close(2.0 / 8, 0.25) and close(900 / 0.25, 3600) and close(900 / 2.0, 450))

# 標準2
v0, tau, d_ = 20.0, 1.0, 10.0
th = -tau * math.log(1 - d_ / (v0 * tau))
ok("標準2(2)(3) 抵抗があるとき当たる時刻 -τ ln(1 - d/(v0 τ)) = 0.69 s、ないとき 0.50 s", rnd(th, 0.69, 2) and close(d_ / v0, 0.5))
rhs = lambda s, y: [y[2], y[3], -y[2] / tau, -g - y[3] / tau]
sb = solve_ivp(rhs, (0, th), [0, 0, v0 * 0.8, v0 * 0.6], rtol=1e-10, atol=1e-12).y[:, -1]
st = solve_ivp(rhs, (0, th), [8, 6, 0, 0], rtol=1e-10, atol=1e-12).y[:, -1]
ok("標準2(3) 数値で追っても、その時刻に同じ点 (8, 4.1)", np.allclose(sb[:2], st[:2], atol=1e-7) and rnd(sb[1], 4.1, 1))
ok("標準2(3) 抵抗なし：当たる高さ 6 - g d^2/(2 v0^2) = 4.8 m", rnd(6 - g * d_**2 / (2 * v0**2), 4.8, 1))
ok("標準2(2)(3) 当たる条件は v0 τ > d（v0 = 8 m/s なら最後まで 2.0 m 残る）", close(10 - 8 * 1.0, 2.0))
tt_ = sp.symbols("tau", positive=True)
V0, DD = sp.symbols("v_0 d", positive=True)
wsol = DD - V0 * tt_ * (1 - sp.exp(-t / tt_))
ok("標準2(2) w = d - v0 τ(1-e^{-t/τ}) は w'' = -w'/τ、w(0)=d、w'(0)=-v0", zero(wsol.diff(t, 2) + wsol.diff(t) / tt_) and wsol.subs(t, 0) == DD and zero(wsol.diff(t).subs(t, 0) + V0))

# 標準3
eps, s_ = sp.symbols("epsilon s", positive=True)
c1 = sp.symbols("c1")
ser = sp.series(((1 + eps) * (1 - sp.exp(-(2 * eps + c1 * eps**2))) - (2 * eps + c1 * eps**2)), eps, 0, 4).removeO()
csol = sp.solve(sp.expand(ser).coeff(eps, 3), c1)
ok("標準3(1) 落ちる時刻 s = 2ε(1 - ε/3)（s = t/τ、ε = v0 sinα/v_t）", csol == [sp.Rational(-2, 3)])
def rng(alpha, v0_, tau_):
    vt = g * tau_
    e_ = v0_ * math.sin(alpha) / vt
    s0 = brentq(lambda q: (1 + e_) * (1 - math.exp(-q)) - q, 1e-6 + 0.5 * e_, 4 * e_ + 1)
    return v0_ * math.cos(alpha) * tau_ * (1 - math.exp(-s0)), e_
Rx, e_ = rng(math.pi / 4, 20, 20)
R0 = 400 / g
ok("標準3(2) v0 = 20 m/s、45°、τ = 20 s：抵抗なし 40.8 m、ε = 0.072", rnd(R0, 40.8, 1) and rnd(e_, 0.072, 3))
ok("標準3(2) 1次の近似 R0(1 - 4ε/3) = 36.9 m、本当の値 37.2 m（約 9% 縮む）", rnd(R0 * (1 - 4 * e_ / 3), 36.9, 1) and rnd(Rx, 37.2, 1) and rnd((1 - Rx / R0) * 100, 9, 0))
Rs, es = rng(math.pi / 4, 20, 2000)
ok("標準3 注意：数値の例で飛ぶ時間は約 2.8 s", rnd(2 * e_ * (1 - e_ / 3) * 20, 2.8, 1))
ok("標準3(1) 係数 4/3 を小さな ε の数値で確かめる", abs((1 - Rs / R0) / es - 4 / 3) < 2e-3, (1 - Rs / R0) / es)
ok("標準3 誤りの例：t^2 の項までで止めると係数は 2 になる", zero(sp.series((1 / (1 + eps)) * (1 - eps / (1 + eps)), eps, 0, 2).removeO() - (1 - 2 * eps)))
opt = minimize_scalar(lambda q: -rng(q, 20, 20)[0], bounds=(0.6, 0.9), method="bounded", options={"xatol": 1e-9})
dl = 20 / (3 * math.sqrt(2) * g * 20)
ok("標準3(3) いちばん遠くへ飛ぶ角は 45° より v0/(3√2 v_t) = 0.024 rad = 1.4° 低い（数値では 1.3°）", rnd(math.degrees(math.pi / 4 - opt.x), 1.3, 1) and rnd(dl, 0.024, 3) and rnd(math.degrees(dl), 1.4, 1) and abs((math.pi / 4 - opt.x) - dl) < 0.08 * dl)

# 標準4
Rr, be, mm, gg = sp.symbols("R beta m g", positive=True)
ph = sp.Function("phi")(t)
rh = sp.Matrix([Rr * sp.cos(ph), Rr * sp.sin(ph), -Rr * ph * sp.tan(be)])
vh, ah = rh.diff(t), rh.diff(t, 2)
sp2 = sp.simplify(vh.dot(vh) - (Rr * ph.diff(t) / sp.cos(be)) ** 2)
ok("標準4(1) 速さ v = Rφ'/cosβ", sp2 == 0)
that = sp.Matrix([-sp.sin(ph) * sp.cos(be), sp.cos(ph) * sp.cos(be), -sp.sin(be)])
inn = sp.Matrix([-sp.cos(ph), -sp.sin(ph), 0])
vv = Rr * ph.diff(t) / sp.cos(be)
ok("標準4(1) a = (dv/dt) t̂ +（軸に向かう向きに v^2 cos^2β/R）", sp.simplify(ah - vv.diff(t) * that - inn * vv**2 * sp.cos(be) ** 2 / Rr) == sp.zeros(3, 1))
Nvec = lambda v_: math.hypot(g * 0.8, v_**2 * 0.64 / 3.0)
vinf = math.sqrt(g * 3.0 / 0.8 * math.sqrt((0.75 / 0.45) ** 2 - 1))
ok("標準4(3) v∞^2 = (gR/cosβ)√(tan^2β/μ^2 - 1) = 49、v∞ = 7.0 m/s", close(vinf, 7.0) and close(g * 0.6, 0.45 * Nvec(7.0)))
sl = solve_ivp(lambda s, y: [g * 0.6 - 0.45 * Nvec(y[0])], (0, 30), [0.0], rtol=1e-9).y[0, -1]
ok("標準4(3) 数値で追っても 7.0 m/s に近づく", close(sl, 7.0, 1e-5))
H1 = 2 * math.pi * 3.0 * 0.75
ok("標準4(4) 1周で 14.1 m 下り、摩擦がなければ 16.6 m/s", rnd(H1, 14.1, 1) and rnd(math.sqrt(2 * g * H1), 16.6, 1))
ok("標準4(4) まっすぐな斜面なら加速度 g(sinβ - μ cosβ) = 2.4 m/s^2 のまま", rnd(g * (0.6 - 0.45 * 0.8), 2.4, 1))

# 標準5
Tt = -0.50
Tx, Ty = (0.10 - Tt) / 20, (-1.30 - Tt) / 20
ok("標準5(1) ∂T/∂t = -0.50 ℃/h、∇T = (0.030, -0.040) ℃/km、大きさ 0.050", close(Tx, 0.030) and close(Ty, -0.040) and close(math.hypot(Tx, Ty), 0.050))
vis = np.array([Tx, Ty]) * (-Tt) / (Tx**2 + Ty**2)
ok("標準5(3) 等温線の速度 (6.0, -8.0) km/h、10 km/h", np.allclose(vis, [6.0, -8.0]) and close(np.hypot(*vis), 10))
ok("標準5(3) 東へだけ進むなら 16.7 km/h で目盛りが変わらない", rnd(-Tt / Tx, 16.7, 1))
ok("標準5(2) 等温線の向き (0.8, 0.6) は勾配と直交", close(0.8 * Tx + 0.6 * Ty, 0))

Txyz = 15 + 0.03 * xs - 0.04 * ys - 0.5 * t
ok("標準5(1) 東へ 20 km/h の船の読みは +0.10、北へ 20 km/h の船の読みは -1.30 ℃/h", close(float(Txyz.subs({xs: 20 * t, ys: 0}).diff(t)), 0.10) and close(float(Txyz.subs({xs: 0, ys: 20 * t}).diff(t)), -1.30))

# 標準6
ok("標準6(2) 3つの単位ベクトルの和が0なら 2+2cosθ = 1、θ = 120°", close(math.degrees(math.acos(-0.5)), 120))
ok("標準6(2) おもり 3:4:5 なら1本目と2本目は 90°", close((25 - 9 - 16) / 24, 0))
holes = [np.array([-3.0, 0]), np.array([3.0, 0]), np.array([0, 4.0])]
Lsum = lambda p: sum(np.linalg.norm(np.array(p) - q) for q in holes)
mn = minimize(Lsum, [0.3, 1.0], method="Nelder-Mead", options={"xatol": 1e-9, "fatol": 1e-12})
hs6 = [np.array([-3.0, 0]), np.array([3.0, 0]), np.array([0.5, 5.0])]
wt = [3.0, 4.0, 5.0]
m6 = minimize(lambda p: sum(w_ * np.linalg.norm(np.array(p) - q) for w_, q in zip(wt, hs6)), [0.5, 2.0], method="Nelder-Mead", options={"xatol": 1e-10, "fatol": 1e-13})
e6 = [(m6.x - q) / np.linalg.norm(m6.x - q) for q in hs6]
ok("標準6(2) おもり 3:4:5 を数値で解いても、1本目と2本目は直交", abs(np.dot(e6[0], e6[1])) < 1e-4)
ok("標準6(4) 分かれ道は (0, √3)、長さの和 4 + 3√3 ≈ 9.20", np.allclose(mn.x, [0, 3**.5], atol=1e-4) and close(mn.fun, 4 + 3 * 3**.5, 1e-8) and rnd(4 + 3 * 3**.5, 9.20, 2))
ok("標準6(4) 2辺をたどると 10", close(np.linalg.norm(holes[0] - holes[2]) + np.linalg.norm(holes[1] - holes[2]), 10))
ex, ey = sp.symbols("e_x e_y", real=True)
px, py = sp.symbols("p_x p_y", real=True)
rr = sp.sqrt((px + s_ * ex) ** 2 + (py + s_ * ey) ** 2)
d2r = rr.diff(s_, 2).subs(s_, 0)
r_0 = sp.sqrt(px**2 + py**2)
ok("標準6(3) まっすぐ動くとき d^2|r-a|/ds^2 = (1 - (û・ê)^2)/|r-a| ≥ 0", zero((d2r - (1 - (px * ex + py * ey) ** 2 / r_0**2) / r_0).subs(ey, sp.sqrt(1 - ex**2))))
ok("標準6 もう一歩：角が 120° なら 2cos(60°) = 1", close(2 * math.cos(math.radians(60)), 1))

# 標準7
bb, vr, aa7, b7, ka = 2.5, 10.0, 400.0, 100.0, 0.04
def lap(wind, sign=1):
    tot = 0.0
    P = [np.array(q, float) for q in ((0, 0), (aa7, 0), (aa7, b7), (0, b7), (0, 0))]
    if sign < 0:
        P = P[::-1]
    for p, q in zip(P[:-1], P[1:]):
        L_ = np.linalg.norm(q - p)
        e = (q - p) / L_
        fn = lambda s: float(np.dot(-bb * (vr * e - wind(p + s * e)), e))
        tot += quad(fn, 0, L_)[0]
    return tot
ok("標準7(1) 一様な風なら、風によらず -bvL = -25 kJ", close(lap(lambda p: np.array([3.0, -2.0])), -25000, 1e-9) and close(lap(lambda p: np.array([0.0, 0.0])), -25000, 1e-9))
sh = lambda p: np.array([ka * p[1], 0.0])
ok("標準7(3) 奥ほど強い風：反時計回り -29 kJ、時計回り -21 kJ（差 2bκ×面積 = 8 kJ）", close(lap(sh), -29000, 1e-9) and close(lap(sh, -1), -21000, 1e-9) and close(2 * bb * ka * aa7 * b7, 8000))
ok("標準7(3) 奥の辺の風は 4.0 m/s", close(ka * b7, 4.0))
qd = lambda wind: sum(quad(lambda s: -0.25 * abs(e * 10 - wind) * (e * 10 - wind) * e, 0, 500)[0] for e in (1, -1))
ok("標準7(2) c = 0.25 kg/m、v = 10 m/s、片道 500 m：風なし -25 kJ、風 4.0 m/s で -29 kJ", close(qd(0.0), -25000, 1e-9) and close(qd(4.0), -29000, 1e-9))
cq, wq, Dq = sp.symbols("c w D", positive=True)
vq = sp.symbols("v", positive=True)
ok("標準7(2) 速さの2乗の抵抗で往復：2cD(v^2+w^2)", zero(cq * Dq * ((vq + wq) ** 2 + (vq - wq) ** 2) - 2 * cq * Dq * (vq**2 + wq**2)))

# 標準8
k8, p1, X, Y, ell = sp.symbols("k phi x y ell", positive=True)
nh = sp.Matrix([sp.cos(p1), sp.sin(p1)])
F1 = -k8 * (nh[0] * X + nh[1] * Y) * nh
ok("標準8(2) ∂Fx/∂y = ∂Fy/∂x = -k sinφ cosφ", zero(F1[0].diff(Y) - F1[1].diff(X)) and zero(F1[0].diff(Y) + k8 * sp.sin(p1) * sp.cos(p1)))
Fs = sp.zeros(2, 1)
for dg in (0, 120, 240):
    Fs += F1.subs(p1, sp.rad(dg))
ok("標準8(3) 3本（0°、120°、240°）の合力 -(3/2)k r、U = (3/4)k r^2", sp.simplify(Fs + sp.Rational(3, 2) * k8 * sp.Matrix([X, Y])) == sp.zeros(2, 1) and zero(-(sp.Rational(3, 4) * k8 * (X**2 + Y**2)).diff(X) + sp.Rational(3, 2) * k8 * X))
ok("標準8(3) k = 40 N/m、m = 0.60 kg：ω = 10 rad/s、周期 0.63 s", close(math.sqrt(3 * 40 / (2 * 0.60)), 10) and rnd(2 * math.pi / 10, 0.63, 2))
F2 = sp.simplify(F1.subs(p1, 0) + F1.subs(p1, sp.pi / 3))
ok("標準8(4) 2本（0°、60°）で x にずらすと F = -k δ(5/4, √3/4)、-x の向きから 19° それる",
   zero(F2[0].subs({X: 1, Y: 0}) + sp.Rational(5, 4) * k8) and zero(F2[1].subs({X: 1, Y: 0}) + sp.sqrt(3) / 4 * k8) and rnd(math.degrees(math.atan(3**.5 / 5)), 19, 0))
def spring(p, l0=1.0, k=1.0):
    F = np.zeros(2)
    for dg in (0, 120, 240):
        q = l0 * np.array([math.cos(math.radians(dg)), math.sin(math.radians(dg))])
        d = q - p
        L_ = np.linalg.norm(d)
        F += k * (L_ - l0) * d / L_
    return F
pt = np.array([0.6e-4, 0.8e-4])
ok("標準8(1) 本当のばねの力と 1次の近似（ずれ/長さ = 10^-4）", np.linalg.norm(spring(pt) + 1.5 * pt) < 1e-3 * np.linalg.norm(pt))
# 標準9
lam, nn = sp.symbols("lambda n", real=True)
x_, y_, z_ = sp.symbols("x y z", positive=True)
rad = sp.sqrt(x_**2 + y_**2 + z_**2)
good = True
for U9, n9 in ((k8 * rad**2 / 2, 2), (-k8 / rad, -1), (mm * gg * z_, 1), (k8 * rad, 1)):
    good &= zero(sum(q * U9.diff(q) for q in (x_, y_, z_)) - n9 * U9)
ok("標準9(1) r・∇U = nU（ばね2、逆2乗-1、重力1、一定の大きさ1）", good)
kk, rho, n9 = sp.symbols("C rho n", positive=True)
v2 = rho * (kk * rho**n9).diff(rho) / mm
ok("標準9(2) 円運動 mv^2 = R dU/dR = nU、K = nU/2", zero(mm * v2 - n9 * kk * rho**n9))
for nm9, dU9, U9n, n_9 in (("ばね", lambda q_: 3 * q_, lambda q_: 1.5 * q_**2, 2), ("一定の大きさ", lambda q_: 3.0, lambda q_: 3 * q_, 1), ("逆2乗", lambda q_: 3 / q_**2, lambda q_: -3 / q_, -1)):
    vv9 = math.sqrt(2.0 * dU9(2.0) / 0.5)
    ok("標準9(2) " + nm9 + "：円運動で K = nU/2（半径 2、質量 0.5 の数値）", close(0.5 * 0.5 * vv9**2, n_9 * U9n(2.0) / 2))
ok("標準9(2) 逆2乗なら K = -U/2、E = U/2 = -K", close(-0.5 * -1.0, 0.5))
Tn = lambda n_: 4 ** (1 - n_ / 2)
ok("標準9(3) 半径4倍で周期は n=2 で1倍、n=1 で2倍、n=-1 で8倍", close(Tn(2), 1) and close(Tn(1), 2) and close(Tn(-1), 8))

# ───────────── 発展 ─────────────
# 発展1
v0s, als, z1 = sp.symbols("v_0 alpha z", positive=True)
V0v = sp.Matrix([v0s * sp.cos(als), 0, v0s * sp.sin(als)])
Vt = V0v + sp.Matrix([0, 0, -gg * t])
ok("発展1(1) v0 × v = (0, g x, 0)（x = v0 cosα t）", sp.simplify(V0v.cross(Vt) - sp.Matrix([0, gg * v0s * sp.cos(als) * t, 0])) == sp.zeros(3, 1))
def land(alpha, v0_, h_):
    vz = v0_ * math.sin(alpha)
    return v0_ * math.cos(alpha) * (vz + math.sqrt(vz**2 + 2 * g * h_)) / g
mb = minimize_scalar(lambda q: -land(q, 14, 30), bounds=(0, 1.4), method="bounded", options={"xatol": 1e-10})
ok("発展1(3) v0 = 14 m/s、高さ 30 m：着く速さ 28 m/s、いちばん遠い距離 40 m", close(math.sqrt(196 + 2 * g * 30), 28) and close(-mb.fun, 40, 1e-8) and close(14 * 28 / g, 40))
ok("発展1(3) そのときの tanα = v0/v = 1/2（約 27°）、45° なら 36 m", abs(math.tan(mb.x) - 0.5) < 1e-5 and rnd(math.degrees(math.atan(0.5)), 27, 0) and rnd(land(math.pi / 4, 14, 30), 36, 0))
vz = 14 * math.sin(math.atan(.5))
vx1 = 14 * math.cos(math.atan(.5))
vzf = -math.sqrt(vz**2 + 2 * g * 30)
ok("発展1(2) そのとき最初と最後の速度は直交", abs(vx1**2 + vz * vzf) < 1e-9)
xx = sp.symbols("x", positive=True)
zb = v0s**2 / (2 * gg) - gg * xx**2 / (2 * v0s**2)
ok("発展1(2) 届く範囲の縁 z = v0^2/(2g) - g x^2/(2 v0^2) は g x = v0 √(v0^2-2gz) と同じ", zero(v0s**2 * (v0s**2 - 2 * gg * zb) - (gg * xx) ** 2))
Rb = v0s**2 / (gg * (1 + sp.sin(be)))
ok("発展1(3) 斜面の上でいちばん遠い点 R = v0^2/(g(1+sinβ))", zero((zb - xx * sp.tan(be)).subs(xx, Rb * sp.cos(be))))
def slope(alpha, v0_, B):
    # 斜面 z = x tanB に着く距離
    tf = 2 * v0_ * math.sin(alpha - B) / (g * math.cos(B))
    return v0_ * math.cos(alpha) * tf / math.cos(B)
B30 = math.radians(30)
ms = minimize_scalar(lambda q: -slope(q, 14, B30), bounds=(B30, math.pi / 2), method="bounded", options={"xatol": 1e-10})
ok("発展1(3) β = 30°、v0 = 14 m/s：R = 13.3 m、投げる角 60°（斜面と鉛直の二等分）", rnd(-ms.fun, 13.3, 1) and abs(math.degrees(ms.x) - 60) < 1e-3)

zS = Rb * sp.sin(be)
ok("発展1(3) 投げる角 tan^2α = v0^2/(v0^2-2gz) = (1+sinβ)/(1-sinβ) = tan^2(45°+β/2)", zero(v0s**2 / (v0s**2 - 2 * gg * zS) - (1 + sp.sin(be)) / (1 - sp.sin(be))) and all(close((1 + math.sin(q_)) / (1 - math.sin(q_)), math.tan(math.pi / 4 + q_ / 2) ** 2) for q_ in (0.2, 0.7, 1.1)))
tz = sp.symbols("z", real=True)
sa2 = v0s**2 / (2 * (v0s**2 - gg * tz))
ok("発展1(2) 直交する投げ方は本当にある：v0・v = 0 と高さ z から tan^2α = v0^2/(v0^2-2gz)", zero(sa2 / (1 - sa2) - v0s**2 / (v0s**2 - 2 * gg * tz)))

# 発展2
def chase(uu, VV, phi0, L0, T):
    f_ = lambda s, y: list(np.array([VV * math.cos(0), 0.0]) - uu * np.array(y) / math.hypot(*y))
    y0 = [L0 * math.cos(phi0), L0 * math.sin(phi0)]
    ev = lambda s, y: math.hypot(*y) - 1e-6 * L0
    ev.terminal = True
    return solve_ivp(f_, (0, T), y0, rtol=1e-10, atol=1e-12, events=ev)
s2 = chase(15.0, 12.0, math.pi / 2, 54.0, 30)
ok("発展2(2) L = 54 m、u = 15、V = 12 m/s、はじめ直角：追いつく時間 10 s、相手 120 m、追う側 150 m", close(15 * 54 / (225 - 144), 10) and abs(s2.t[-1] - 10) < 1e-3 and close(12 * 10, 120) and close(15 * 10, 150))
s2b = chase(15.0, 12.0, math.radians(60), 54.0, 30)
ok("発展2(2) 一般の角 T = L(u + V cosθ0)/(u^2-V^2)（60° の例で数値と一致）", abs(s2b.t[-1] - 54 * (15 + 6) / 81) < 1e-3)
for tt0 in (1.0, 3.0):
    a1 = chase(15.0, 12.0, math.radians(60), 54.0, tt0).y[:, -1]
    a2 = chase(15.0, 12.0, math.radians(60), 54.0, tt0 + 1e-4).y[:, -1]
    l1, l2 = math.hypot(*a1), math.hypot(*a2)
    cth = a1[0] / l1
    ok(f"発展2(1) t = {tt0:.0f} s で dℓ/dt = V cosθ - u、dq/dt = V - u cosθ", abs((l2 - l1) / 1e-4 - (12 * cth - 15)) < 1e-2 and abs((a2[0] - a1[0]) / 1e-4 - (12 - 15 * cth)) < 1e-2)
phi0 = sp.symbols("theta_0", real=True)
L_s, u_s, V_s = sp.symbols("L u V", positive=True)
Tg = L_s * (u_s + V_s * sp.cos(phi0)) / (u_s**2 - V_s**2)
ok("発展2(2) θ0 = 0 で L/(u-V)、θ0 = π で L/(u+V)", zero(Tg.subs(phi0, 0) - L_s / (u_s - V_s)) and zero(Tg.subs(phi0, sp.pi) - L_s / (u_s + V_s)))
s2c = chase(10.0, 10.0, math.pi / 2, 50.0, 200)
ok("発展2(3) u = V なら距離は L/2 に近づく", abs(math.hypot(*s2c.y[:, -1]) - 25) < 1e-4)
ok("発展2 もう一歩：正方形の4人は L/u、正三角形の3人は 2L/(3u)", close(1 / (1 - math.cos(math.pi / 2)), 1) and close(1 / (1 - math.cos(2 * math.pi / 3)), 2 / 3))

# 発展3
q = sp.symbols("x", real=True)
Lp, v00 = sp.symbols("L v_0", positive=True)
hx = -q**2 / (2 * Lp)
vx2 = (v00**2 + 2 * gg * (0 - hx)) / (1 + hx.diff(q) ** 2)
ok("発展3(3) 放物線の丘：v_x^2 = (v0^2 L^2 + g L x^2)/(L^2 + x^2)", zero(vx2 - (v00**2 * Lp**2 + gg * Lp * q**2) / (Lp**2 + q**2)))
Nn = -mm * sp.sqrt(1 + hx.diff(q) ** 2) / hx.diff(q) * vx2.diff(q) / 2
ok("発展3(3) N = m L^2 (gL - v0^2)/(L^2+x^2)^{3/2}", zero(sp.simplify(Nn.subs(q, xx) - mm * Lp**2 * (gg * Lp - v00**2) / (Lp**2 + xx**2) ** sp.Rational(3, 2))))
# 鉛直の運動方程式からも同じ N（別の道）
Nz = (mm * gg + mm * (hx.diff(q, 2) * vx2 + hx.diff(q) * vx2.diff(q) / 2)) * sp.sqrt(1 + hx.diff(q) ** 2)
ok("発展3(1) 鉛直の運動方程式から求めた N とも一致", zero(sp.simplify((Nz - Nn).subs(q, xx))))
c_ = sp.symbols("c", positive=True)
fc = (v00**2 + 2 * gg * Rr * (1 - c_)) * c_**2
sol = [q_ for q_ in sp.solve(fc.diff(c_), c_) if q_ != 0]
ok("発展3(2) 円い丘：cosθ = 2/3 + v0^2/(3gR)", len(sol) == 1 and zero(sol[0] - (sp.Rational(2, 3) + v00**2 / (3 * gg * Rr))))
ok("発展3(2) v0 → 0 なら、離れるのは頂上から R/3 だけ下", zero(1 - sol[0].subs(v00, 0) - sp.Rational(1, 3)))
ok("発展3(2) 円い丘の N = m(3g cosθ - 2g - v0^2/R) が同じ角で0", zero((3 * gg * c_ - 2 * gg - v00**2 / Rr).subs(c_, sol[0])))
ok("発展3(3) x → ∞ で v_x^2 → gL", zero(sp.limit(vx2.subs(q, xx), xx, sp.oo) - gg * Lp))

# 発展4
bt, f0, e1 = sp.symbols("beta f epsilon", positive=True)
uh = [sp.Matrix([sp.cos(bt) * sp.cos(sp.rad(d)), sp.cos(bt) * sp.sin(sp.rad(d)), -sp.sin(bt)]) for d in (0, 120, 240)]
Dt = sp.simplify(uh[0].dot(uh[1].cross(uh[2])))
ok("発展4(3) D の大きさ = (3√3/2) cos^2β sinβ", zero(sp.trigsimp(sp.Abs(1) * Dt**2 - (3 * sp.sqrt(3) / 2 * sp.cos(bt) ** 2 * sp.sin(bt)) ** 2)))
rec = [uh[1].cross(uh[2]) / Dt, uh[2].cross(uh[0]) / Dt, uh[0].cross(uh[1]) / Dt]
ok("発展4(2) δr = (ε1 û2×û3 + ε2 û3×û1 + ε3 û1×û2)/D が û_i・δr = ε_i を満たす", all(zero(uh[i].dot(rec[j]) - (1 if i == j else 0)) for i in range(3) for j in range(3)))
ok("発展4(3) 3つとも同じずれ ε なら δr = (0, 0, -ε/sinβ)", all(zero(q_) for q_ in (sum(rec, sp.zeros(3, 1)) - sp.Matrix([0, 0, -1 / sp.sin(bt)]))))
ok("発展4(3) 1つだけのずれ：水平 2ε/(3cosβ)、鉛直 -ε/(3 sinβ)", all(zero(q_) for q_ in (rec[0] - sp.Matrix([2 / (3 * sp.cos(bt)), 0, -1 / (3 * sp.sin(bt))]))))
amp = lambda B: 4 / (9 * math.cos(B) ** 2) + 1 / (9 * math.sin(B) ** 2)
ma = minimize_scalar(amp, bounds=(0.2, 1.3), method="bounded", options={"xatol": 1e-10})
ok("発展4(3) |δr|^2/ε^2 は tanβ = 1/√2（35°）で最小の1、そのとき3方向は互いに直交", close(ma.fun, 1, 1e-9) and abs(math.tan(ma.x) - 1 / 2**.5) < 1e-5 and rnd(math.degrees(ma.x), 35, 0) and zero(uh[0].dot(uh[1]).subs(bt, sp.atan(1 / sp.sqrt(2)))))
ok("発展4(3) β = 30°、ε = 3.0 m（時計のずれ 1.0×10^-8 s）で鉛直に 6.0 m", close(3.0 / math.sin(math.radians(30)), 6.0) and rnd(2.998e8 * 1e-8, 3.0, 1))
ok("発展4(1) 省いた項 |δr|^2/(2ρ)：10 m と 2.0×10^7 m で 2.5×10^-6 m", close(10**2 / (2 * 2.0e7), 2.5e-6))
dA, dB = math.hypot(3.05, 4), math.hypot(-2.95, 4)
ok("発展4(1) 平面の例：(3,4) のはずが距離 5.03 と 4.97 → ずれ (0.05, 0)", close(0.6 * 0.05, 0.03) and rnd(dA, 5.03, 2) and rnd(dB, 4.97, 2))

# 発展5
gam, om0, Om = sp.symbols("gamma omega_0 Omega", positive=True)
la = sp.symbols("lambda")
m5, k5, b5 = 0.10, 10.0, 0.020
w0, g5 = math.sqrt(k5 / m5), b5 / m5
ok("発展5 m = 0.10 kg、k = 10 N/m、b = 0.020 kg/s：ω0 = 10 rad/s、γ = 0.20 /s", close(w0, 10) and close(g5, 0.20))
root = lambda O: np.roots([1, g5, w0**2 - 1j * g5 * O])
ok("発展5(2) Ω < ω0 なら2つの λ の実部は負、Ω = ω0 で0、Ω > ω0 で一方が正",
   max(root(9.0).real) < 0 and abs(max(root(10.0).real)) < 1e-9 and max(root(11.0).real) > 0)
rt = root(15.0)
lead = rt[np.argmax(rt.real)]
ok("発展5(3) Ω = 15 rad/s：育つ割合 (γ/2)(Ω/ω0 - 1) = 0.050 /s（20 s で e 倍）、反時計回りに約 10 rad/s", rnd(lead.real, 0.050, 3) and rnd(lead.imag, 10.0, 1) and close(g5 / 2 * 0.5, 0.05), lead)
oth = rt[np.argmin(rt.real)]
ok("発展5(3) 時計回りの分は (γ/2)(Ω/ω0 + 1) = 0.25 /s で消える", rnd(-oth.real, 0.25, 2) and oth.imag < 0)
Rq, wq2 = sp.symbols("R omega", positive=True)
vx_, vy_ = -Rq * wq2 * sp.sin(wq2 * t), Rq * wq2 * sp.cos(wq2 * t)
xc, yc = Rq * sp.cos(wq2 * t), Rq * sp.sin(wq2 * t)
bs = sp.Symbol("b", positive=True)
Pw = -bs * ((vx_ + Om * yc) * vx_ + (vy_ - Om * xc) * vy_)
ok("発展5(1) 円運動での仕事率 bR^2 ω(Ω - ω)", zero(sp.simplify(Pw - bs * Rq**2 * wq2 * (Om - wq2))))
fx5, fy5 = -bs * Om * ys, bs * Om * xs
ok("発展5(1) 風が押す分 bΩ(-y, x) は保存力でない（∂Fx/∂y = -bΩ、∂Fy/∂x = bΩ）", zero(fx5.diff(ys) + bs * Om) and zero(fy5.diff(xs) - bs * Om))
p5 = gam**2 - 4 * om0**2 + 4 * sp.I * gam * Om
ok("発展5(2) √ の中 γ^2-4ω0^2+4iγΩ は、Ω = ω0 で (γ+2iω0)^2（λ = iω0 と -γ-iω0）", zero(sp.expand(p5.subs(Om, om0) - (gam + 2 * sp.I * om0) ** 2)))
re5 = [max(root(O).real) for O in np.linspace(0, 20, 81)]
ok("発展5(2) 大きいほうの実部は Ω とともに増えつづける", all(b2 > b1 for b1, b2 in zip(re5, re5[1:])))
ok("発展5(3) エネルギーの式でも同じ：(dE/dt)/E = γ(Ω-ω0)/ω0 = 0.10 /s は半径の割合 0.050 /s の2倍", close(g5 * (15 - 10) / 10, 0.10))

# ───────────── 総合1 ─────────────
Lb = 0.20
wb = math.sqrt(g / Lb)
ok("総合1(3) L = 0.20 m：ω = 7.0 rad/s、周期 0.90 s", close(wb, 7.0) and rnd(2 * math.pi / wb, 0.90, 2))
sx, sy, sL = sp.symbols("x y L", positive=True)
fz = z_ - (sx**2 + sy**2) / (2 * sL)
ntan = sp.Matrix([1, 0, sx / sL]).cross(sp.Matrix([0, 1, sy / sL]))
ok("総合1(2) ∇f = (-x/L, -y/L, 1) と、2つの接線ベクトルの外積が一致", sp.simplify(sp.Matrix([fz.diff(sx), fz.diff(sy), fz.diff(z_)]) - ntan) == sp.zeros(3, 1))
aa = sp.symbols("a", positive=True)
Nmag = mm * gg * sp.sqrt(1 + aa**2 / sL**2)
nunit = sp.Matrix([-aa / sL, 0, 1]) / sp.sqrt(1 + aa**2 / sL**2)
eq = Nmag * nunit + sp.Matrix([0, 0, -mm * gg]) - mm * sp.Matrix([-aa * gg / sL, 0, 0])
ok("総合1(3) 円運動 ω^2 = g/L、N = mg√(1+a^2/L^2) が運動方程式を満たす（a = L で √2 mg）", sp.simplify(eq) == sp.zeros(3, 1) and zero(Nmag.subs(aa, sL) - sp.sqrt(2) * mm * gg))
Kc = mm * aa**2 * gg / sL / 2
Uc = mm * gg * aa**2 / (2 * sL)
ok("総合1(4) K = U、E = mga^2/L", zero(Kc - Uc) and zero(Kc + Uc - mm * gg * aa**2 / sL))
ok("総合1(4) 縁 a から静かにはなすと、底での速さは円運動の速さ ωa と同じ（a = 0.10 m で 0.70 m/s）", zero(2 * gg * aa**2 / (2 * sL) - (gg / sL) * aa**2) and close(math.sqrt(2 * g * 0.1**2 / (2 * Lb)), 0.70))
ok("総合1(5) m = 0.010 kg、a = 0.10 m：E = 4.9 mJ、半径 0.20 m の円運動へ移すには +14.7 mJ（3倍）", close(0.010 * g * 0.1**2 / Lb * 1e3, 4.9) and close(0.010 * g * (0.2**2 - 0.1**2) / Lb * 1e3, 14.7))
ok("総合1(5) 重力の仕事 -mga^2(4-1)/(2L) = -7.35 mJ", close(0.010 * g * (0.2**2 - 0.1**2) / (2 * Lb) * 1e3, 7.35))
ok("総合1(2) a = L で面の傾きは 45°", close(math.degrees(math.atan(1.0)), 45))
spir = lambda s: np.array([(0.05 + 0.10 * s) * math.cos(5 * s), (0.05 + 0.10 * s) * math.sin(5 * s), (0.05 + 0.10 * s) ** 2 / (2 * Lb)])
ok("総合1(5) 重力の仕事は、うずまきの道でも -mg(z_B - z_A)", close(line(lambda p: np.array([0, 0, -1.0]), spir, 0, 1), -(0.15**2 - 0.05**2) / (2 * Lb), 1e-6))
bz = sp.symbols("b_z", positive=True)
wz = sp.sqrt(gg / sL)
zel = ((aa * sp.cos(wz * t)) ** 2 + (bz * sp.sin(wz * t)) ** 2) / (2 * sL)
ok("総合1(6) 楕円の運動で z'' = g (b^2-a^2) cos2ωt / L^2（g に比べて2次の小ささ）", zero(zel.diff(t, 2) - gg * (bz**2 - aa**2) * sp.cos(2 * wz * t) / sL**2))
def bowl(s, y, gm):
    X_, Y_, U1, V1 = y
    # x'' = -(x/L)(g + z'') - γx'、z'' = (x'^2+y'^2+x x''+y y'')/L（抵抗は水平成分と z 成分を入れる）
    zd = (X_ * U1 + Y_ * V1) / Lb
    # N_z/m = q とおくと x'' = -(x/L) q - γ x'、z'' = q - g - γ z'
    rho2 = X_**2 + Y_**2
    q_ = (g + gm * zd + (U1**2 + V1**2) / Lb - gm * (X_ * U1 + Y_ * V1) / Lb) / (1 + rho2 / Lb**2)
    return [U1, V1, -X_ / Lb * q_ - gm * U1, -Y_ / Lb * q_ - gm * V1]
s0 = solve_ivp(bowl, (0, 5), [0.2, 0, 0, 1.4], args=(0.0,), rtol=1e-9, atol=1e-11)
ok("総合1(3) 数値で追っても、a = 0.20 m、1.4 m/s なら半径 0.20 m のまま", np.allclose(np.hypot(s0.y[0], s0.y[1]), 0.2, atol=1e-6))
s1 = solve_ivp(bowl, (0, 2 * math.pi / 7), [0.004, 0, 0, 0.002 * 7], args=(0.0,), rtol=1e-10, atol=1e-13)
ok("総合1(6) 底の近くの小さな運動は、周期 0.90 s の楕円（(4 mm, 0) と (0, 2 mm) を通る）", np.allclose(s1.y[:2, -1], [0.004, 0], atol=2e-5))
gm = 0.010
s4 = solve_ivp(bowl, (0, 138.63), [0.2, 0, 0, 1.4], args=(gm,), rtol=1e-8, atol=1e-10)
rf = math.hypot(s4.y[0, -1], s4.y[1, -1])
ok("総合1(7) m = 0.010 kg、b = 1.0×10^-4 kg/s：半径は e^{-bt/2m} で縮み、139 s で半分", rnd(2 / gm * math.log(2), 139, 0) and abs(rf - 0.1) < 1e-3, rf)
sr = solve_ivp(bowl, (138.63, 138.63 + 2), s4.y[:, -1], args=(gm,), rtol=1e-8, atol=1e-10, dense_output=True)
ang = np.unwrap(np.arctan2(*sr.sol(np.linspace(138.63, 140.63, 400))[[1, 0]]))
ok("総合1(7) 縮んでも回る角速度は 7.0 rad/s のまま", rnd((ang[-1] - ang[0]) / 2, 7.0, 1))
ok("総合1(7) 1周（0.90 s）で半径は 0.45% だけ縮む", rnd((1 - math.exp(-gm / 2 * 2 * math.pi / 7)) * 100, 0.45, 2))
r9, Cc = sp.symbols("rho C", positive=True)
hsol = sp.integrate(wq2**2 * r9 / gg, r9)
ok("総合1(8) aω^2 = g h'(a) がどの a でも同じ ω なら h = ω^2ρ^2/(2g)（L = g/ω^2）", zero(hsol - wq2**2 * r9**2 / (2 * gg)))

ok("問題文で与える近似値：ln2 = 0.693、√14 = 3.74、cos^-1(1/4) = 76°、tan^-1(1/2) = 27°", rnd(math.log(2), 0.693, 3) and rnd(14**.5, 3.74, 2) and rnd(math.degrees(math.acos(.25)), 76, 0) and rnd(math.degrees(math.atan(.5)), 27, 0))

# ───────────── 読み物（数値の例） ─────────────
ok("読み物 第1章 力 10 N を 60° 斜め上へ：進む向きの成分 5.0 N、4.0 m で 20 J", close(10 * math.cos(math.pi / 3), 5) and close(5 * 4, 20))
ok("読み物 第2章 半径 50 m、10 m/s のカーブ：2.0 m/s^2", close(10**2 / 50, 2.0))
hh_ = lambda x, y: 100 - 0.001 * x**2 - 0.002 * y**2
ok("読み物 第3章 本編と同じ山、点 (60, 40)：東へ -0.12、北へ -0.16、勾配の大きさ 0.20、(0.8, -0.6) は平ら",
   close(-0.002 * 60, -0.12) and close(-0.004 * 40, -0.16) and close(math.hypot(.12, .16), 0.20) and close(-0.12 * 0.8 + 0.16 * 0.6, 0))
ok("読み物 第3章 東へ 1 m、北へ 1 m 動くと、合わせて約 0.28 m 下がる", rnd(hh_(61, 41) - hh_(60, 40), -0.28, 2))
ok("読み物 第4章 回る力：円弧 π/2 ≈ 1.57 と線分 1（半径 1）", rnd(math.pi / 2, 1.57, 2) and close(line(lambda p: np.array([-p[1], p[0]]), lambda s: np.array([1 - s, s]), 0, 1), 1, 1e-6) and close(line(lambda p: np.array([-p[1], p[0]]), lambda s: np.array([math.cos(s), math.sin(s)]), 0, math.pi / 2), math.pi / 2, 1e-6))
ok("読み物 第5章 高さ 2.5 m をすべり下りる：7.0 m/s", close(math.sqrt(2 * g * 2.5), 7.0))
ok("読み物 第5章 0.90 m 下がる振り子：4.2 m/s", close(math.sqrt(2 * g * 0.90), 4.2))

ok("読み物 第1章 (2, 3, 6) の長さは 7、成分の和は 11、10 N × 4.0 m = 40 J", close(math.sqrt(4 + 9 + 36), 7) and 2 + 3 + 6 == 11 and close(10 * 4.0, 40))
ok("読み物 第2章 0.5 s で 1.2 m 落ちる、0.1 s ごとの高さは 4.9 t^2", rnd(4.9 * 0.5**2, 1.2, 1) and close(4.9 * 0.1**2, 0.049))
ok("読み物 図3.2 傾きは 0.20 cosθ（勾配と単位ベクトルの内積）", all(close(-0.12 * math.cos(q_) - 0.16 * math.sin(q_), 0.20 * math.cos(q_ - math.atan2(-0.16, -0.12))) for q_ in np.linspace(0, 6, 8)))
ok("読み物 図4.3 U = (x^2+2y^2)/2 の -∇U = (-x, -2y)", zero(((xs**2 + 2 * ys**2) / 2).diff(xs) - xs) and zero(((xs**2 + 2 * ys**2) / 2).diff(ys) - 2 * ys))
phi_l = lambda s_: np.array([math.cos(math.pi / 2 * s_), math.sin(math.pi / 2 * s_)])
one = lambda p: np.array([-p[1], p[0]])
ok("読み物 第4章 円弧で行って線分で帰る1周は π/2 - 1 ≈ 0.57（0でない）", close(line(one, phi_l, 0, 1) + line(one, lambda s_: np.array([s_, 1 - s_]), 0, 1), math.pi / 2 - 1, 1e-6))

print("NG の数:", NG)
sys.exit(1 if NG else 0)
