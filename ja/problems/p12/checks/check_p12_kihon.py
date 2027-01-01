#!/usr/bin/env python3
"""問題集 第12巻「解析力学Ⅰ」基本1〜10 の検算（甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の中の式と数値を、SymPy（式）と数値（運動を細かい刻みで追う計算、
数値積分、最も低い点の探索）で確かめる。≈ の値は、丸める前の値を四捨五入して比べる。
使い方: python3 -B ja/problems/p12/checks/check_p12_kihon.py   （各行が OK か NG で始まる）"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp

ok_all = True
G = 9.8
R_ = sp.Rational


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


def close(a, b, tol=1e-6):
    return abs(float(a) - float(b)) <= tol * max(1.0, abs(float(b)))


def shown(exact, text):
    """解説に書いた丸めた値 text が、丸める前の値 exact を同じけた数で四捨五入したものか（指数の形 "3.1e-3" も可）"""
    v = Decimal(repr(float(sp.N(sp.sympify(exact), 30))))
    if "e" in text:
        man, ex = text.split("e")
        v = v.scaleb(-int(ex))
        text = man
    return v.quantize(Decimal(text), rounding=ROUND_HALF_UP) == Decimal(text)


def rk4(f, y, t1, n):
    h = t1 / n
    y = np.array(y, dtype=float)
    out = [y.copy()]
    for _ in range(n):
        k1 = f(y); k2 = f(y + h / 2 * k1); k3 = f(y + h / 2 * k2); k4 = f(y + h * k3)
        y = y + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        out.append(y.copy())
    return np.array(out)


def lag(L, q, var):
    """d/dvar(∂L/∂q') − ∂L/∂q"""
    qd = sp.diff(q, var)
    Q, V = sp.symbols("Q_ V_")
    Ls = L.subs(qd, V).subs(q, Q)
    back = {V: qd, Q: q}
    return sp.diff(sp.diff(Ls, V).subs(back), var) - sp.diff(Ls, Q).subs(back)


t, x, eps, c = sp.symbols("t x epsilon c", real=True)
m, g, a, b, r, k = sp.symbols("m g a b r k", positive=True)
pi = sp.pi

# ── 基本1　クランクとピストン ─────────────────────────────
th = sp.Function("theta")(t)
thd = sp.diff(th, t)
W, Q = sp.symbols("W Q", real=True)
xP = a * sp.cos(th) + sp.sqrt(b**2 - a**2 * sp.sin(th)**2)
check("基本1(1) x = a cosθ + √(b² − a² sin²θ) は棒の長さの条件を満たす", zero((xP - a * sp.cos(th))**2 + a**2 * sp.sin(th)**2 - b**2))
con = lambda q: np.array([q[0]**2 + q[1]**2 - 9, (q[2] - q[0])**2 + (q[3] - q[1])**2 - 25, q[3]])
q0 = np.array([3 * math.cos(0.7), 3 * math.sin(0.7), 3 * math.cos(0.7) + math.sqrt(25 - 9 * math.sin(0.7)**2), 0.0])
jac = np.array([(con(q0 + 1e-6 * e) - con(q0 - 1e-6 * e)) / 2e-6 for e in np.eye(4)]).T
check("基本1(1) 拘束3本は独立（勾配の階数3）で、自由度 4 − 3 = 1", np.linalg.matrix_rank(jac, tol=1e-6) == 3 and np.allclose(con(q0), 0))
X = lambda d, aa=3.0, bb=5.0: aa * math.cos(math.radians(d)) + math.sqrt(bb**2 - (aa * math.sin(math.radians(d)))**2)
check("基本1(1) θ = 0, 90, 180° で x = 8.0, 4.0, 2.0 cm", close(X(0), 8) and close(X(90), 4) and close(X(180), 2))
check("基本1(1) b > a なら根号の値は a|cosθ| より大きい（負の符号では x < 0）", all(math.sqrt(bb**2 - math.sin(q)**2) > abs(math.cos(q)) for bb in (1.01, 1.5, 4) for q in np.linspace(0, 2 * math.pi, 73)))
form = -a * thd * sp.sin(th) * (1 + a * sp.cos(th) / sp.sqrt(b**2 - a**2 * sp.sin(th)**2))
check("基本1(2) ẋ = −aθ̇ sinθ (1 + a cosθ/√(…))、途中の式も同じ", zero(sp.diff(xP, t) - form) and zero(form - (-a * thd * sp.sin(th) - a**2 * thd * sp.sin(th) * sp.cos(th) / sp.sqrt(b**2 - a**2 * sp.sin(th)**2))))
check("基本1(2) θ = 90° で ẋ = −aθ̇（b によらない）", zero(form.subs(thd, W).subs(th, pi / 2) + a * W))
dq = 1e-6
for bb in (3.5, 5.0, 20.0):  # 速度の、棒に沿った成分が等しい（数値微分で）
    d0 = math.radians(90)
    P = lambda q: np.array([X(math.degrees(q), 3, bb), 0.0])
    Qp = lambda q: 3 * np.array([math.cos(q), math.sin(q)])
    vP, vQ = (P(d0 + dq) - P(d0 - dq)) / (2 * dq), (Qp(d0 + dq) - Qp(d0 - dq)) / (2 * dq)
    e = (P(d0) - Qp(d0)) / bb
    check(f"基本1(2) b = {bb}：棒に沿った成分が等しく、どちらの速度も水平で −aθ̇", abs(vP @ e - vQ @ e) < 1e-6 and np.allclose(vP, vQ, atol=1e-6) and close(vP[0], -3, 1e-6))
check("基本1(3) θ と −θ で同じ x、θ = 0, 180° で dx/dθ = 0", close(X(60), X(-60)) and zero(form.subs(thd, W).subs(th, 0)) and zero(form.subs(thd, W).subs(th, pi)))
check("基本1(3) 0 < θ < 180° で x は減り続ける、180° < θ < 360° では増え続ける", all(X(i + 1) < X(i) for i in range(180)) and all(X(i + 1) > X(i) for i in range(180, 360)))
check("基本1 確かめ：最大と最小の差 6 cm = 2a、b が大きいと x − b → a cosθ", close(X(0) - X(180), 6) and abs(X(50, 3, 3e5) - 3e5 - 3 * math.cos(math.radians(50))) < 1e-4)
V1 = lambda d: 3 * math.sin(math.radians(d)) * (1 + 3 * math.cos(math.radians(d)) / math.sqrt(25 - 9 * math.sin(math.radians(d))**2))
check("基本1 誤り：θ = 60° で正しい値 3.5、誤った値 2.6（90° では同じ 3）", shown(V1(60), "3.5") and shown(3 * math.sin(math.pi / 3), "2.6") and close(V1(90), 3))
check("基本1 誤り：x = a cosθ + b は 0°, 180° で正しく、90° で 5", (3 + 5, -3 + 5, 0 + 5) == (8, 2, 5))
dd = np.arange(0, 180, 0.001)
vv = np.array([V1(d) for d in dd[::50]])
check("基本1 もう一歩：いちばん速いのは約 65°、速さ約 3.5、90° の 3.0 より2割近く（18%）速い", shown(dd[::50][vv.argmax()], "65") and shown(vv.max(), "3.5") and 0.17 < vv.max() / 3 - 1 < 0.19)

# ── 基本2　端が動けるときの、いちばん短い道 ───────────────────
for eta in (x * (1 + 2 * x), sp.sin(x), x**3):  # η(0) = 0、η(b) ≠ 0
    integ = sp.diff(sp.sqrt(1 + (c + eps * sp.diff(eta, x))**2), eps).subs(eps, 0)
    dJ = sp.integrate(sp.simplify(integ), (x, 0, b))
    check(f"基本2(1) η = {eta}：δJ/ε = c/√(1+c²)·η(b)", zero(dJ - c / sp.sqrt(1 + c**2) * eta.subs(x, b)))
Yy = sp.symbols("Y", positive=True)
check("基本2(2) 確かめ：√(b²+Y²) の微分は Y/√(b²+Y²) = sinψ = c/√(1+c²)（Y = cb）", zero(sp.diff(sp.sqrt(b**2 + Yy**2), Yy) - Yy / sp.sqrt(b**2 + Yy**2)) and zero((Yy / sp.sqrt(b**2 + Yy**2)).subs(Yy, k * b) - k / sp.sqrt(1 + k**2)))
# 図の作図：AR = AP（1次）、RP' = h sinψ（1次）
for h_ in (1e-2, 1e-3):
    b_, y_ = 5.0, 2.2
    A2 = math.hypot(b_, y_ + h_)
    AR = (b_ * b_ + y_ * (y_ + h_)) / A2
    AP = math.hypot(b_, y_)
    check(f"基本2(2) h = {h_}：AP − AR は h の2次、P′R − h sinψ も2次", abs(AP - AR) < 0.2 * h_**2 and abs((A2 - AR) - h_ * y_ / AP) < 0.2 * h_**2)
check("基本2(3) 端の項 c/√(1+c²) が0になるのは c = 0 だけ", sp.solve(sp.Eq(c / sp.sqrt(1 + c**2), 0), c) == [0])
check("基本2 確かめ：b = 4.0 m, 高さ 3.0 m → 5.0 m、sinψ = 0.60。0.10 m 上げると 5.061 m、のび 0.061 m（近似 0.060 m）", close(math.hypot(4, 3), 5) and shown(math.hypot(4, 3.1), "5.061") and shown(math.hypot(4, 3.1) - 5, "0.061") and close(0.1 * 0.6, 0.06))
check("基本2 誤り：h cosψ なら 0.080 m。c → ∞ で c/√(1+c²) → 1", close(0.1 * 0.8, 0.08) and sp.limit(c / sp.sqrt(1 + c**2), c, sp.oo) == 1)
al = sp.symbols("alpha", real=True)  # もう一歩：斜めの壁 (b,0) + s(sinα, cosα)
s = sp.symbols("s", real=True)
P2 = sp.Matrix([b + s * sp.sin(al), s * sp.cos(al)])
ds = sp.simplify(sp.diff(P2.dot(P2), s))
s0 = sp.solve(ds, s)[0]
check("基本2 もう一歩：斜めの壁でも、いちばん短い線分は壁に垂直", zero(P2.subs(s, s0).dot(sp.Matrix([sp.sin(al), sp.cos(al)]))))

# ── 基本3　足しても、方程式が変わらないもの ───────────────────
y = sp.Function("y")(x)
yp = sp.diff(y, x)
f1 = yp**2 / 2
f2 = yp**2 / 2 + 2 * x * y * yp + y**2
check("基本3(1) f1, f2 のオイラー-ラグランジュ方程式はどちらも y'' = 0", zero(lag(f1, y, x) - sp.diff(y, x, 2)) and zero(lag(f2, y, x) - sp.diff(y, x, 2)))
check("基本3(1) d/dx(2xy) = 2y + 2xy'", zero(sp.diff(2 * x * y, x) - 2 * y - 2 * x * yp))
check("基本3(2) f2 − f1 = d(xy²)/dx", zero(f2 - f1 - sp.diff(x * y**2, x)))
JJ = lambda f, e: sp.integrate(sp.expand(f.subs(y, e).doit()), (x, 0, 1))
check("基本3(2) y = x：1/2, 3/2。y = x³：9/10, 19/10", [JJ(f1, x), JJ(f2, x), JJ(f1, x**3), JJ(f2, x**3)] == [R_(1, 2), R_(3, 2), R_(9, 10), R_(19, 10)])
check("基本3 確かめ：y = x² で J1 = 2/3、差は1", JJ(f1, x**2) == R_(2, 3) and JJ(f2, x**2) - JJ(f1, x**2) == 1)
check("基本3(2) 差は、両端が同じならほかの関数でも1", all(JJ(f2 - f1, e) == 1 for e in (x + 3 * x * (1 - x), sp.sin(pi * x / 2))))
bad3 = (sp.diff(y, x, 2) + 2 * y) - sp.diff(f2.subs(yp, W).subs(y, Q), Q).subs({W: yp, Q: y})  # d/dx(2xy) を 2y だけにした誤り
check("基本3 誤り：2xy' を落とすと y'' − 2xy' = 0 で、y = x が解でなくなる", zero(bad3 - (sp.diff(y, x, 2) - 2 * x * yp)) and not zero(bad3.subs(y, x).doit()))
Xf = sp.Function("X")(t)
Xd = sp.diff(Xf, t)
Vv = sp.symbols("V", positive=True)
U = sp.Function("U")
Lt = m * (Xd + Vv)**2 / 2 - U(Xf)
L0 = m * Xd**2 / 2 - U(Xf)
check("基本3(3) L − L0 = mVẊ + mV²/2 = d/dt(mVX + mV²t/2)", zero(Lt - L0 - (m * Vv * Xd + m * Vv**2 / 2)) and zero(Lt - L0 - sp.diff(m * Vv * Xf + m * Vv**2 * t / 2, t)))
Ls = Lt.subs(U(Xf), k * Xf**2 / 2)
check("基本3(3) ばね U = kX²/2 で、方程式は mẌ = −kX（V によらない）", zero(lag(Ls, Xf, t) - (m * sp.diff(Xf, t, 2) + k * Xf)))
Vt = sp.Function("V")(t)
La = m * (Xd + Vt)**2 / 2 - k * Xf**2 / 2
check("基本3 もう一歩：速度が変わると mẌ = −dU/dX − mV̇", zero(lag(La, Xf, t) - (m * sp.diff(Xf, t, 2) + k * Xf + m * sp.diff(Vt, t))))

# ── 基本4　第一積分は、力のつり合い ─────────────────────────
C = sp.symbols("C", positive=True)
yc = C * sp.cosh(x / C)
pts = [{x: 0.3, C: 0.7}, {x: -1.1, C: 1.3}, {x: 0.9, C: 1.0}]
num0 = lambda e: all(abs(float(sp.N(e.subs(p)))) < 1e-10 for p in pts)
psi = sp.atan(sp.diff(yc, x))
check("基本4(1) cosψ = 1/√(1+y'²)（tanψ = y'）", num0(sp.cos(psi) - 1 / sp.sqrt(1 + sp.diff(yc, x)**2)))
n = 720  # 切り口の1周で力のベクトルを足す（軸の向き・軸に垂直な2成分）
ph = np.arange(n) * 2 * math.pi / n
yv, ps, tau = 1.7, 0.4, 0.05
fx = np.full(n, tau * math.cos(ps)) * yv * 2 * math.pi / n
fr = tau * math.sin(ps) * yv * 2 * math.pi / n
check("基本4(1) 1周分を足すと 2πτy cosψ、軸に垂直な成分は0", close(fx.sum(), 2 * math.pi * tau * yv * math.cos(ps)) and abs((fr * np.cos(ph)).sum()) < 1e-12 and abs((fr * np.sin(ph)).sum()) < 1e-12)
check("基本4(2) cosh の膜で y/√(1+y'²) = c、yy'' = 1 + y'²", num0(yc / sp.sqrt(1 + sp.diff(yc, x)**2) - C) and num0(yc * sp.diff(yc, x, 2) - 1 - sp.diff(yc, x)**2))
check("基本4(2) 2πτc ≈ 3.1×10⁻³ N、誤って2倍なら 6.3×10⁻³ N", shown(2 * math.pi * 0.050 * 0.010, "3.1e-3") and shown(4 * math.pi * 0.050 * 0.010, "6.3e-3"))
fm = y * sp.sqrt(1 + yp**2)
Y2 = sp.symbols("Y2")
elm = lag(fm, y, x).subs(sp.diff(y, x, 2), Y2)
check("基本4(3) オイラー-ラグランジュ方程式 ⇔ yy'' = 1 + y'²（左辺 = (yy'' − 1 − y'²)/(1+y'²)^{3/2}）", zero(elm - (y * Y2 - 1 - yp**2) / (1 + yp**2)**R_(3, 2)))
r0 = sp.symbols("r_0", positive=True)
check("基本4(3) 円筒：y/√(1+y'²) は一定だが、yy'' = 0 で 1 + y'² = 1 と違う（方程式の左辺は −1）", zero(sp.diff((y / sp.sqrt(1 + yp**2)).subs(y, r0).doit(), x)) and zero(lag(fm, y, x).subs(y, r0).doit() + 1))
# 膜の小さな部分の合力：軸のまわりの向きは内向き τ/(y√(1+y'²))、断面の向きは外向き τ y''/(1+y'²)^{3/2}（単位面積あたり）
Hoop, Mer = 1 / (yc * sp.sqrt(1 + sp.diff(yc, x)**2)), sp.diff(yc, x, 2) / (1 + sp.diff(yc, x)**2)**R_(3, 2)
check("基本4(3) cosh の膜では、内向きと外向きの合力が打ち消し合う", num0(Hoop - Mer))
# 円環（2つの切り口のあいだ）にはたらく力の合計が膜に垂直：d(2πy τ t)/ds の接線成分は0
xs = sp.symbols("xs", real=True)
yy = 1 + xs**2 / 3  # つり合っていない形の例
W2 = sp.sqrt(1 + sp.diff(yy, xs)**2)
# 角 Δφ の帯：力 = d(yτ t)/dx − （軸のまわりの引き）τ W e_r、t = (1, y')/W
Fx = sp.diff(yy / W2, xs)
Fr = sp.diff(yy * sp.diff(yy, xs) / W2, xs) - W2
check("基本4(3) (a) の合力だけでは、傾いた膜に垂直でない（接線の成分が残る）", not zero(-W2 * sp.diff(yy, xs)))
check("基本4(3) つり合っていない形でも、(a) と (b) を合わせた力は膜に垂直（接線の成分は0）", zero(Fx * 1 + Fr * sp.diff(yy, xs)) and not zero(Fx))
check("基本4 確かめ（極限）：輪が近い（a → 0）と c → r0", all(abs(C_ * math.cosh(1e-3 / C_) / C_ - 1) < 1e-5 for C_ in (0.5, 1.0)))
p = sp.symbols("p", positive=True)
fp = r0 * sp.sqrt(1 + yp**2) * y / r0 - (p / 2) * y**2  # τ = 1 として
check("基本4 もう一歩：圧力差 p = τ/r0 なら円筒がつり合う", zero(lag(fp, y, x).subs(y, r0).doit().subs(p, 1 / r0)))
check("基本4 もう一歩：τ/r0 = 5.0 N/m²、大気圧の約2万分の1", close(0.05 / 0.01, 5.0) and round(101325 / 5.0, -4) == 20000)

# ── 基本5　ボールは、なぜその高さまで上がるのか ──────────────────
T0, h = sp.symbols("tau h", positive=True)
act = lambda z, lo, hi: sp.integrate(sp.expand(m * sp.diff(z, t)**2 / 2 - m * g * z), (t, lo, hi))
zh = 4 * h * t * (T0 - t) / T0**2
S = act(zh, 0, T0)
check("基本5(1) ∫(τ−2t)² = τ³/3、∫t(τ−t) = τ³/6", zero(sp.integrate((T0 - 2 * t)**2, (t, 0, T0)) - T0**3 / 3) and zero(sp.integrate(sp.expand(t * (T0 - t)), (t, 0, T0)) - T0**3 / 6))
check("基本5(1) S(h) = 8mh²/(3τ) − (2/3)mghτ、最高の高さは h", zero(S - (8 * m * h**2 / (3 * T0) - R_(2, 3) * m * g * h * T0)) and zero(zh.subs(t, T0 / 2) - h))
v5 = {m: 0.2, T0: 1, g: G}
check("基本5(1) 数値：係数 0.533 と 1.307、S = 0 は h = 0 と 2.45 m", shown(0.2 * 8 / 3, "0.533") and shown(0.2 * 2 / 3 * G, "1.307") and close(max(sp.solve(S.subs(v5), h) or [0]), 2.45))
hs = sp.solve(sp.diff(S, h), h)[0]
check("基本5(2) h = gτ²/8、S = −mg²τ³/24", zero(hs - g * T0**2 / 8) and zero(S.subs(h, hs) + m * g**2 * T0**3 / 24))
check("基本5(2) 1.2 m（図の 1.225）、−0.80 J·s", shown(G / 8, "1.2") and shown(G / 8, "1.225") and shown(S.subs(h, hs).subs(v5), "-0.80"))
check("基本5(2)(3) 運動方程式の動き (g/2)t(τ−t) と一致し、z̈ = −8h/τ² = −g", zero(sp.diff(zh, t, 2) + 8 * h / T0**2) and zero(zh.subs(h, hs) - g * t * (T0 - t) / 2) and zero(sp.diff(zh.subs(h, hs), t, 2) + g))
St = act(2 * h * t / T0, 0, T0 / 2) + act(2 * h * (T0 - t) / T0, T0 / 2, T0)
ht = sp.solve(sp.diff(St, h), h)[0]
check("基本5(3) 三角形：S = 2mh²/τ − mghτ/2、停留は同じ h、S = −mg²τ³/32 ≈ −0.60 J·s", zero(St - (2 * m * h**2 / T0 - m * g * h * T0 / 2)) and zero(ht - hs) and zero(St.subs(h, ht) + m * g**2 * T0**3 / 32) and shown(St.subs(h, ht).subs(v5), "-0.60"))
sm = sp.symbols("s", real=True)  # 三角形から実際の動きへ、割合 s だけ近づける
z0 = zh.subs(h, hs)
mix = act((1 - sm) * 2 * hs * t / T0 + sm * z0, 0, T0 / 2) + act((1 - sm) * 2 * hs * (T0 - t) / T0 + sm * z0, T0 / 2, T0)
K = m * g**2 * T0**3 * (R_(1, 24) - R_(1, 32))
check("基本5(3) 混ぜた動きの作用 = −mg²τ³/24 + K(1−s)²（−0.80 + 0.20(1−s)²）、s = 0 の傾き −0.40", zero(mix - (-m * g**2 * T0**3 / 24 + K * (1 - sm)**2)) and shown(K.subs(v5), "0.20") and shown(sp.diff(mix, sm).subs(sm, 0).subs(v5), "-0.40"))
check("基本5 確かめ：はじめの速さ gτ/2 = 4.9 m/s、4.9²/19.6 = 1.225 m", close(G / 2, 4.9) and close(4.9**2 / 19.6, 1.225) and zero(sp.diff(z0, t).subs(t, 0) - g * T0 / 2))
Sw = 8 * m * h**2 / (3 * T0) + R_(2, 3) * m * g * h * T0
hw = sp.symbols("hw", real=True)
check("基本5 誤り：L = T + U なら停留は h = −gτ²/8", zero(sp.solve(sp.diff(Sw.subs(h, hw), hw), hw)[0] + g * T0**2 / 8))
b1 = sp.symbols("b_1", positive=True)
Ss = act(b1 * sp.sin(pi * t / T0), 0, T0)
bs = sp.solve(sp.diff(Ss, b1), b1)[0]
check("基本5 もう一歩：sin の候補は b1 = 4gτ²/π³ ≈ 1.26 m、S ≈ −0.79 J·s", zero(bs - 4 * g * T0**2 / pi**3) and shown(bs.subs(v5), "1.26") and shown(Ss.subs(b1, bs).subs(v5), "-0.79"))

# ── 基本6　溝の底で転がる玉 ────────────────────────────────
wd = sp.symbols("w", real=True)
T6 = m * (r * wd)**2 / 2 + R_(1, 2) * R_(2, 5) * m * a**2 * (r * wd / a)**2
check("基本6(1) T = (7/10) m r² θ̇²（a は消える）", zero(T6 - R_(7, 10) * m * r**2 * wd**2))
L6 = R_(7, 10) * m * r**2 * thd**2 + m * g * r * sp.cos(th)
check("基本6(1) θ̈ = −(5g/7r) sinθ", zero(lag(L6, th, t) - R_(7, 5) * m * r**2 * (sp.diff(th, t, 2) + 5 * g / (7 * r) * sp.sin(th))))
# 接点の速度：玉の上の点 = 中心 + a(sinβ, −cosβ)、β は床から見た回転の角。すべらない条件を数値で確かめる
Rr, ar = 0.30, 0.05
rr = Rr - ar
def contact_speed(spin):  # θ̇ = 1、玉は床から見て −spin で回る（中心が右へ動くと時計回りとは逆の転がり）
    q = 0.4
    vc = rr * np.array([math.cos(q), math.sin(q)])
    arm = ar * np.array([math.sin(q), -math.cos(q)])
    w = -spin
    return np.linalg.norm(vc + w * np.array([-arm[1], arm[0]]))
check("基本6(1) ω = rθ̇/a なら接点の速度は0、Rθ̇/a では0にならない", contact_speed(rr / ar) < 1e-12 and contact_speed(Rr / ar) > 0.04)
check("基本6 誤り：床から見た回転の角 (R/a − 1)θ = rθ/a", close(Rr / ar - 1, rr / ar))
Ts = 2 * math.pi * math.sqrt(0.25 / G)
check("基本6(2) √(0.25/9.8) ≈ 0.160、√1.4 ≈ 1.18、すべる玉 1.0 s、転がる玉 1.2 s", shown(math.sqrt(0.25 / G), "0.160") and shown(math.sqrt(1.4), "1.18") and shown(Ts, "1.0") and shown(Ts * math.sqrt(1.4), "1.2") and shown(1.0 * 1.18, "1.2"))
tr = rk4(lambda q: np.array([q[1], -5 * G / (7 * 0.25) * math.sin(q[0])]), [0.02, 0.0], 2.0, 20000)
i0 = np.where((tr[:-1, 1] < 0) & (tr[1:, 1] >= 0))[0][0]
check("基本6(2) 数値で追った周期も 2π√(7r/5g)", close(2 * (i0 + 1) * 1e-4, 2 * math.pi * math.sqrt(7 * 0.25 / (5 * G)) , 1e-3))
fr6, ac = sp.symbols("f A", real=True)
so = sp.solve([m * r * ac + m * g * sp.sin(k) - fr6, R_(2, 5) * m * a**2 * (r * ac / a) + fr6 * a], [ac, fr6], dict=True)[0]
check("基本6 確かめ：力とトルクで解いても θ̈ = −(5g/7r) sinθ、摩擦力は (2/7)mg sinθ", zero(so[ac] + 5 * g * sp.sin(k) / (7 * r)) and zero(so[fr6] - R_(2, 7) * m * g * sp.sin(k)))
check("基本6 もう一歩：薄い球殻は √(5/3) ≈ 1.29 倍", shown(math.sqrt(1 + 2 / 3), "1.29"))

# ── 基本7　つり合っているのに動き出す滑車 ─────────────────────
qx, qy = sp.Function("qx")(t), sp.Function("qy")(t)
xd, yd = sp.diff(qx, t), sp.diff(qy, t)
def Lpul(MA, MB, MC):
    return (MA * xd**2 + MB * (yd - xd)**2 + MC * (-yd - xd)**2) / 2 + g * (MA * qx + MB * (qy - qx) + MC * (-qy - qx))
L7 = Lpul(4 * m, 3 * m, m)
check("基本7(1) L = m(4ẋ² − 2ẋẏ + 2ẏ²) + 2mgy", zero(L7 - (m * (4 * xd**2 - 2 * xd * yd + 2 * yd**2) + 2 * m * g * qy)))
px = m * (8 * xd - 2 * yd)
check("基本7(1) p_x = m(8ẋ − 2ẏ) で dp_x/dt = 0", zero(lag(L7, qx, t) - sp.diff(px, t)))
A1, A2 = sp.symbols("A1 A2", real=True)
acc = lambda L: sp.solve([lag(L, q, t).subs({sp.diff(qx, t, 2): A1, sp.diff(qy, t, 2): A2}) for q in (qx, qy)], [A1, A2], dict=True)[0]
s7 = acc(L7)
check("基本7(2) ẍ = g/7、ÿ = 4g/7、ẏ = 4ẋ で p_x = 0", zero(s7[A1] - g / 7) and zero(s7[A2] - 4 * g / 7) and zero(px.subs({yd: 4 * xd})))
pA, pBC = 4 * m * xd, 3 * m * (yd - xd) + m * (-yd - xd)
check("基本7(3) p_x = A の運動量 − (B と C の和)、和は 2mẏ − 4mẋ、全体の和は 2mẏ（1秒に 8mg/7 ずつ増える）", zero(px - (pA - pBC)) and zero(pBC - (2 * m * yd - 4 * m * xd)) and zero(pA + pBC - 2 * m * yd) and zero(2 * m * s7[A2] - R_(8, 7) * m * g))
N1 = m * g - m * (-s7[A1] - s7[A2])
N1b = 3 * m * g - 3 * m * (s7[A2] - s7[A1])
N2 = 4 * m * g - 4 * m * s7[A1]
check("基本7(4) N1 = 12mg/7（B でも C でも同じ）、N2 = 24mg/7 = 2N1 < 4mg", zero(N1 - R_(12, 7) * m * g) and zero(N1b - N1) and zero(N2 - 2 * N1) and R_(24, 7) < 4)
check("基本7(4) 天井の力 2N2 と重力 8mg の差が、運動量の和の増え方 8mg/7", zero(8 * m * g - 2 * N2 - R_(8, 7) * m * g))
check("基本7(4) 加速度 B は 3g/7、C は −5g/7、B と C の重心は g/7", zero(s7[A2] - s7[A1] - 3 * g / 7) and zero(-s7[A1] - s7[A2] + 5 * g / 7) and zero((3 * (s7[A2] - s7[A1]) + (-s7[A1] - s7[A2])) / 4 - g / 7))
s7b = acc(Lpul(4 * m, 2 * m, 2 * m))
check("基本7 確かめ：B も C も 2m なら動かない", zero(s7b[A1]) and zero(s7b[A2]))
Tt = m * (4 * (g * t / 7)**2 - 2 * (g * t / 7) * (4 * g * t / 7) + 2 * (4 * g * t / 7)**2)
check("基本7 確かめ：T = (4/7)mg²t² = 2mgy（y = (2/7)gt²）、28/49 = 4/7", zero(Tt - R_(4, 7) * m * g**2 * t**2) and zero(2 * m * g * R_(2, 7) * g * t**2 - Tt))
Lw = m * (4 * xd**2 + 3 * yd**2 + yd**2) / 2 + 2 * m * g * qy
check("基本7 誤り：B, C の速度を ẏ, −ẏ とすると p_x = 4mẋ で A は動かない", zero(sp.diff(Lw.subs(xd, W), W) - 4 * m * W) and zero(acc(Lw)[A1]))
Lsub = m * (4 * (yd / 4)**2 - 2 * (yd / 4) * yd + 2 * yd**2) + 2 * m * g * qy
aw = acc(Lw)[A2]
check("基本7 誤り：そのまま進むと ÿ = g/2、下の糸 (3/2)mg（B でも C でも）、上の糸 3mg < 4mg", zero(aw - g / 2) and zero(3 * m * (g - aw) - R_(3, 2) * m * g) and zero(m * (g + aw) - R_(3, 2) * m * g))
check("基本7 誤り：先に ẋ = ẏ/4 を入れても、この問題では ÿ = 4g/7（気づけない）", zero(sp.solve(lag(Lsub, qy, t).subs(sp.diff(qy, t, 2), A2), A2)[0] - 4 * g / 7))
Mm = sp.symbols("M", positive=True)
s7c = acc(Lpul(Mm, 3 * m, m))
check("基本7 もう一歩：A が止まったままなのは M = 3m", sp.solve(s7c[A1], Mm) == [3 * m] and s7c[A2].subs(Mm, 3 * m) != 0)

# ── 基本8　ひもの上をすべる輪 ───────────────────────────────
xx, yy_ = sp.symbols("xx yy", real=True)
r1 = sp.sqrt(xx**2 + yy_**2)
check("基本8(1) ∇r1 = (x/r1, y/r1)、長さ1", zero(sp.diff(r1, xx) - xx / r1) and zero(sp.diff(r1, yy_) - yy_ / r1) and zero((xx / r1)**2 + (yy_ / r1)**2 - 1))
f12 = lambda px_, py_: math.hypot(px_, py_) + math.hypot(px_ - 3, py_ - 2)
def low(px_, sign=-1):  # x を決めたときの、条件を満たす下側（上側）の点の y
    mid = 2 * px_ / 3
    lo, hi = mid, mid + sign * 6
    for _ in range(80):
        c_ = (lo + hi) / 2
        lo, hi = (c_, hi) if f12(px_, c_) < 5 else (lo, c_)
    return lo
gx = np.linspace(-0.4, 3.4, 38001)
yl = np.array([low(q) for q in gx[::20]])
i8 = yl.argmin()
check("基本8(2) 数値で最も低い点は (0.75, −1.0) m", abs(gx[::20][i8] - 0.75) < 3e-3 and abs(yl[i8] + 1) < 1e-6)
check("基本8(1)(2) sinβ = 0.60、cosβ = 0.80、r1 = 1.25、r2 = 3.75、r2 − r1 = 2.5", close(math.hypot(0.75, 1), 1.25) and close(math.hypot(2.25, 3), 3.75) and close(0.75 / 1.25, 0.6) and close(2.25 / 3.75, 0.6) and close(0.8 * 2.5, 2.0))
lam = -R_(5, 8)
e1, e2 = sp.Matrix([R_(3, 5), -R_(4, 5)]), sp.Matrix([-R_(3, 5), -R_(4, 5)])
check("基本8(3) λ(e1 + e2) = (0, mg) で λ = −(5/8)mg、N = 0.625·1.6·9.8 = 9.8 N", lam * (e1 + e2) == sp.Matrix([0, 1]) and close(0.625 * 1.6 * 9.8, 9.8) and close(1 / (2 * 0.8), 0.625))
check("基本8 確かめ（極限）：ℓ → ∞ で mg/(2cosβ) → mg/2", close(1 / (2 * math.sqrt(1 - (3 / 3000)**2)), 0.5, 1e-5))
check("基本8 誤り：x = 1.5 m の下側の点は y ≈ −0.89 m", shown(low(1.5), "-0.89"))
yt = np.array([low(q, 1) for q in gx[::20]])
check("基本8 もう一歩：いちばん高い点は (2.25, 3.0) m で、sinβ = 0.60、λ = +(5/8)mg", abs(gx[::20][yt.argmax()] - 2.25) < 3e-3 and abs(yt.max() - 3) < 1e-6 and close(2.25 / math.hypot(2.25, 3), 0.6) and close(0.75 / math.hypot(0.75, 1), 0.6) and close(1 / (0.8 + 0.8), 0.625))
E8 = lambda q: (1.5 + 2.5 * math.cos(q) * 3 / 13**.5 - 3**.5 * math.sin(q) * 2 / 13**.5, 1 + 2.5 * math.cos(q) * 2 / 13**.5 + 3**.5 * math.sin(q) * 3 / 13**.5)
check("基本8 図1：描いた楕円の上で r1 + r2 = 5", all(close(f12(*E8(q)), 5) for q in np.linspace(0, 6.28, 40)))

# ── 基本9　回る星は、赤道でどれだけふくらむか ───────────────────
Xf2, Yf2, Zf2 = (sp.Function(n_)(t) for n_ in ("X", "Y", "Z"))
Om, GM = sp.symbols("Omega GM", positive=True)
dX, dY, dZ = (sp.diff(q, t) for q in (Xf2, Yf2, Zf2))
rad = sp.sqrt(Xf2**2 + Yf2**2 + Zf2**2)
L9 = m * (dX**2 + dY**2 + dZ**2) / 2 + m * Om * (Xf2 * dY - Yf2 * dX) + m * Om**2 * (Xf2**2 + Yf2**2) / 2 + GM * m / rad
X0, Y0, Z0 = sp.symbols("X0 Y0 Z0", positive=True)
Ue = -GM * m / sp.sqrt(X0**2 + Y0**2 + Z0**2) - m * Om**2 * (X0**2 + Y0**2) / 2
ok9 = True
for q, q0_, dq_ in ((Xf2, X0, dX), (Yf2, Y0, dY), (Zf2, Z0, dZ)):
    acc9 = m * sp.diff(q, t, 2) - lag(L9, q, t)  # = 合力
    val = acc9.subs({dX: 0, dY: 0, dZ: 0}).subs({Xf2: X0, Yf2: Y0, Zf2: Z0})
    ok9 &= zero(val + sp.diff(Ue, q0_))
check("基本9(1) 速度0のとき、合力は −∇U_eff（3成分）", ok9)
Rs, Hh = sp.symbols("R H", positive=True)
check("基本9(2) 1/(R+H) − 1/R = −H/(R(R+H))", zero(1 / (Rs + Hh) - 1 / Rs + Hh / (Rs * (Rs + Hh))))
Om9, R9 = 7.3e-5, 6.4e6
H9 = Om9**2 * R9**2 / (2 * G)
check("基本9(3) ΩR ≈ 467 m/s、H ≈ 1.1×10⁴ m = 11 km、6378 − 6357 = 21 km の約半分", shown(Om9 * R9, "467") and shown(H9, "1.1e4") and 6378 - 6357 == 21 and 0.45 < H9 / 21e3 < 0.6)
lo, hi = 0.0, 1e5
GMn = G * R9**2
for _ in range(100):
    mid = (lo + hi) / 2
    lo, hi = (mid, hi) if GMn * (1 / R9 - 1 / (R9 + mid)) < Om9**2 * (R9 + mid)**2 / 2 else (lo, mid)
check("基本9(3) 近似しないで解いた H との差は1%以内（落とした項の割合 H/R ≈ 0.002）", abs(lo / H9 - 1) < 0.01 and shown(H9 / R9, "0.002"))
check("基本9 確かめ：Ω²R/g ≈ 0.0035、H/R ≈ 0.0017", shown(Om9**2 * R9 / G, "0.0035") and shown(H9 / R9, "0.0017"))
check("基本9 誤り：1/2 を落とすと約 22 km", shown(2 * H9 / 1e3, "22"))
# もう一歩：一様な流体の回転楕円体（つり合いの式 Ω²/(πGρ)）。ふくらみの割合を小さい離心率で数値で比べる
def uniform_H_over_R(q):  # q = Ω²R/g、g = (4/3)πGρR、体積の同じ球の半径 R
    from mpmath import mp, mpf, sqrt, asin, findroot
    mp.dps = 40
    F = lambda e: 2 * sqrt(1 - e**2) / e**3 * (3 - 2 * e**2) * asin(e) - 6 * (1 - e**2) / e**2
    e = findroot(lambda e: F(e) - mpf(4) / 3 * mpf(q), mpf("0.09"))
    a_ = (1 - e**2) ** (-mpf(1) / 6)
    return float(a_ - a_ * sqrt(1 - e**2))
ratio = uniform_H_over_R(Om9**2 * R9 / G) / (H9 / R9)
check("基本9 もう一歩：一様な流体では (2) の 5/2 倍、地球なら約 28 km", abs(ratio - 2.5) < 0.02 and shown(2.5 * H9 / 1e3, "28"))

# ── 基本10　先に近似してから微分する ─────────────────────────
l1, l2, m1, m2 = sp.symbols("ell_1 ell_2 m_1 m_2", positive=True)
q1, q2 = sp.Function("theta1")(t), sp.Function("theta2")(t)
d1, d2 = sp.diff(q1, t), sp.diff(q2, t)
T10 = (m1 + m2) * l1**2 * d1**2 / 2 + m2 * l2**2 * d2**2 / 2 + m2 * l1 * l2 * d1 * d2 * sp.cos(q1 - q2)
U10 = -(m1 + m2) * g * l1 * sp.cos(q1) - m2 * g * l2 * sp.cos(q2)
E1 = (m1 + m2) * l1 * sp.diff(d1, t) + m2 * l2 * sp.diff(d2, t) * sp.cos(q1 - q2) + m2 * l2 * d2**2 * sp.sin(q1 - q2) + (m1 + m2) * g * sp.sin(q1)
E2 = l2 * sp.diff(d2, t) + l1 * sp.diff(d1, t) * sp.cos(q1 - q2) - l1 * d1**2 * sp.sin(q1 - q2) + g * sp.sin(q2)
check("基本10 問題文の2本は、T − U のラグランジュ方程式と同じ", zero(sp.expand_trig(lag(T10 - U10, q1, t) - l1 * E1)) and zero(sp.expand_trig(lag(T10 - U10, q2, t) - m2 * l2 * E2)))
s1, s2, w1, w2, z1, z2 = sp.symbols("s1 s2 w1 w2 z1 z2", real=True)
def order(e, n_):  # 小さい量に eps をかけて、n_ 次まで残す
    e = e.subs({sp.diff(d1, t): eps * z1, sp.diff(d2, t): eps * z2}).subs({d1: eps * w1, d2: eps * w2}).subs({q1: eps * s1, q2: eps * s2})
    return sp.expand(sp.series(e, eps, 0, n_ + 1).removeO().subs(eps, 1))
T2 = (m1 + m2) * l1**2 * d1**2 / 2 + m2 * l2**2 * d2**2 / 2 + m2 * l1 * l2 * d1 * d2
U2 = -(m1 + m2) * g * l1 - m2 * g * l2 + (m1 + m2) * g * l1 * q1**2 / 2 + m2 * g * l2 * q2**2 / 2
check("基本10(1) T と U を2次まで残した式", zero(order(T10, 2) - order(T2, 2)) and zero(order(U10, 2) - order(U2, 2)) and zero(order(T10, 3) - order(T2, 3)))
F1 = (m1 + m2) * l1 * sp.diff(d1, t) + m2 * l2 * sp.diff(d2, t) + (m1 + m2) * g * q1
F2 = l2 * sp.diff(d2, t) + l1 * sp.diff(d1, t) + g * q2
check("基本10(2) 近似した L から出る2本", zero(lag(T2 - U2, q1, t) - l1 * F1) and zero(lag(T2 - U2, q2, t) - m2 * l2 * F2))
check("基本10(2) 近似しない2本を1次まで残したものと一致", zero(order(E1, 1) - order(F1, 1)) and zero(order(E2, 1) - order(F2, 1)))
check("基本10(2) 落とした θ̇² sin(θ1 − θ2) は3次", zero(order(d2**2 * sp.sin(q1 - q2), 2)) and not zero(order(d2**2 * sp.sin(q1 - q2), 3)))
sol = sp.solve([(m1 + m2) * l1 * z1 + m2 * l2 * z2, l2 * z2 + l1 * z1], [z1, z2], dict=True)
check("基本10(3) U の cos を1にすると θ̈1 = θ̈2 = 0。1本目 − m2×2本目 = m1ℓ1θ̈1", sol == [{z1: 0, z2: 0}] and zero((m1 + m2) * l1 * z1 + m2 * l2 * z2 - m2 * (l2 * z2 + l1 * z1) - m1 * l1 * z1))
w0 = sp.symbols("omega_0", positive=True)
zz, ss = sp.symbols("zz ss", real=True)
sub = {sp.diff(d1, t): zz, sp.diff(d2, t): zz}
e1_ = (F1.subs(sub).subs({q1: ss, q2: ss}).subs({m1: m, m2: m, l1: b, l2: b, g: w0**2 * b}) / (m * b))
e2_ = (F2.subs(sub).subs({q1: ss, q2: ss}).subs({l1: b, l2: b, g: w0**2 * b}) / b)
check("基本10(4) 3θ̈ + 2ω0²θ = 0 と 2θ̈ + ω0²θ = 0 で、θ = 0 だけ", zero(e1_ - (3 * zz + 2 * w0**2 * ss)) and zero(e2_ - (2 * zz + w0**2 * ss)) and sp.solve([e1_, e2_], [zz, ss], dict=True) == [{zz: 0, ss: 0}])
check("基本10 確かめ：θ = 0.10 で 1 − cosθ = 0.004996、θ²/2 = 0.005000、ずれ 0.1% 未満、θ⁴/24 ≈ 4×10⁻⁶", shown(1 - math.cos(0.1), "0.004996") and close(0.1**2 / 2, 0.005) and abs((1 - math.cos(0.1)) / 0.005 - 1) < 1e-3 and shown(0.1**4 / 24, "4e-6"))
T4 = T10.subs(sp.cos(q1 - q2), 1 - (q1 - q2)**2 / 2)
check("基本10 誤り：T に2次の cos まで残しても、方程式の1次の部分は同じ（3次の項が加わる）", zero(order(lag(T4 - U2, q1, t), 1) - order(l1 * F1, 1)) and not zero(order(lag(T4 - U2, q1, t), 3) - order(l1 * F1, 3)))
g1 = F1.subs(sub).subs({q1: ss, q2: ss})
g2 = F2.subs(sub).subs({q1: ss, q2: ss})
det = sp.factor(sp.Matrix([[sp.diff(g1, zz), sp.diff(g1, ss)], [sp.diff(g2, zz), sp.diff(g2, ss)]]).det())
check("基本10 もう一歩：まっすぐ並んだまま振れるのは m1ℓ2 = 0、つまり m1 = 0 のときだけ", zero(det + g * m1 * l2) or zero(det - g * m1 * l2))

sys.exit(0 if ok_all else 1)
