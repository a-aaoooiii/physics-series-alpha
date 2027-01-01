#!/usr/bin/env python3
"""問題集 第12巻「解析力学Ⅰ」の目次案（/tmp/plans/p12.md）の検算。
「ねらい」に書いた答えの式と数値を、1つずつ SymPy か数値で確かめる。
読み物の目次案（/tmp/plans/r12.md）に書いた数値も、最後にまとめて確かめる。
使い方: python3 /tmp/plans/checks/plan_p12.py   （各行が OK なら合格。1つでも NG なら終了コード 1）"""
import math
import sys

import numpy as np
import sympy as sp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK " if good else "NG ") + name)


def close(p, q, rel=5e-3, abs_=1e-12):
    return abs(float(p) - float(q)) <= max(abs_, rel * abs(float(q)))


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


def zero_num(e, subs_list, tol=1e-9):
    """式 e が、いくつかの数値の組で 0 になるか"""
    return all(abs(complex(sp.N(e.subs(s)))) < tol for s in subs_list)


def simpson(f, a, b, n=2000):
    h = (b - a) / n
    s = f(a) + f(b)
    for i in range(1, n):
        s += (4 if i % 2 else 2) * f(a + i * h)
    return s * h / 3


def rk4(f, y, t0, t1, n):
    h = (t1 - t0) / n
    t = t0
    y = np.array(y, dtype=float)
    out = [y.copy()]
    for _ in range(n):
        k1 = f(t, y)
        k2 = f(t + h / 2, y + h / 2 * k1)
        k3 = f(t + h / 2, y + h / 2 * k2)
        k4 = f(t + h, y + h * k3)
        y = y + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        t += h
        out.append(y.copy())
    return np.array(out)


def lagrange(L, q, t):
    """d/dt(∂L/∂q̇) − ∂L/∂q（q は Function(t)）"""
    qd = sp.diff(q, t)
    Q, V = sp.symbols("Q_ V_")
    Ls = L.subs(qd, V).subs(q, Q)
    back = {V: qd, Q: q}
    p = sp.diff(Ls, V).subs(back)
    return sp.diff(p, t) - sp.diff(Ls, Q).subs(back)


t, x, y, s, u, eps, tau = sp.symbols("t x y s u epsilon tau", real=True)
m, M, l, g, a, b, c, k, R, A, w, Om, d, r0, rho = sp.symbols("m M ell g a b c k R A omega Omega d r_0 rho", positive=True)
Rat = sp.Rational
pi = sp.pi
G = 9.8

# ══ 基本1　クランクとピストン ══
th = sp.Function("theta")(t)
xP = a * sp.cos(th) + sp.sqrt(b**2 - a**2 * sp.sin(th) ** 2)
thd = sp.diff(th, t)
xPd = sp.diff(xP, t)
form = -a * sp.sin(th) * thd * (1 + a * sp.cos(th) / sp.sqrt(b**2 - a**2 * sp.sin(th) ** 2))
check("基本1 x = a cosθ + √(b²−a² sin²θ) が |QP| = b を満たす", zero((xP - a * sp.cos(th)) ** 2 + (a * sp.sin(th)) ** 2 - b**2))
check("基本1 ẋ = −a sinθ θ̇ (1 + a cosθ/√(b²−a² sin²θ))", zero(xPd - form))
q, v = sp.symbols("q v", real=True)
check("基本1 θ = 90° で ẋ = −a θ̇（b によらない）", zero(form.subs(thd, v).subs(th, pi / 2) + a * v))
X = lambda deg: 3 * math.cos(math.radians(deg)) + math.sqrt(25 - 9 * math.sin(math.radians(deg)) ** 2)
check("基本1 a=3 cm, b=5 cm：θ = 0, 90, 180° で x = 8, 4, 2 cm（真ん中は 5 cm）", close(X(0), 8) and close(X(90), 4) and close(X(180), 2))
check("基本1 0 < θ < 180° で x は減り続ける（θ と x が1対1）", all(X(i + 1) < X(i) for i in range(0, 180)))
xq, yq, xp_, yp_ = sp.symbols("x_Q y_Q x_P y_P", real=True)
con = sp.Matrix([xq**2 + yq**2 - a**2, (xp_ - xq) ** 2 + (yp_ - yq) ** 2 - b**2, yp_])
rk = con.jacobian([xq, yq, xp_, yp_]).subs({xq: 3, yq: 0, xp_: 8, yp_: 0}).rank(), con.jacobian([xq, yq, xp_, yp_]).subs({xq: 0, yq: 3, xp_: 4, yp_: 0}).rank()
check("基本1 座標4つに独立な拘束3本で、自由度 1（θ = 90° で拘束の勾配が1次独立）", rk[1] == 3 and 4 - rk[1] == 1)

# ══ 基本2　端が動けるときの、いちばん短い道 ══
eta = x * (1 + 2 * x)  # η(0)=0, η(b)≠0 の例
J = sp.integrate(sp.series(sp.sqrt(1 + (c + eps * sp.diff(eta, x)) ** 2), eps, 0, 2).removeO(), (x, 0, b))
dJ = sp.diff(J, eps).subs(eps, 0)
check("基本2 線分 y = cx の変分 δJ = ε c/√(1+c²) η(b)（例の η で）", zero(dJ - c / sp.sqrt(1 + c**2) * eta.subs(x, b)))
Y = sp.symbols("Y", positive=True)
check("基本2 幾何：√(b²+Y²) を Y で微分すると Y/√(b²+Y²) = sinψ = c/√(1+c²)（Y = cb）", zero(sp.diff(sp.sqrt(b**2 + Y**2), Y).subs(Y, c * b) - c / sp.sqrt(1 + c**2)))
check("基本2 η(b) も自由なら停留は c = 0（長さ b の水平な線分）", sp.solve(sp.Eq(q / sp.sqrt(1 + q**2), 0), q) == [0])

# ══ 基本3　足しても、方程式が変わらないもの ══
yf = sp.Function("y")(x)


def el(f_, yy=yf, xx=x):
    P, Q = sp.symbols("P_ Q_")
    yp = sp.diff(yy, xx)
    fs = f_.subs(yp, P).subs(yy, Q)
    bk = {P: yp, Q: yy}
    return sp.diff(sp.diff(fs, P).subs(bk), xx) - sp.diff(fs, Q).subs(bk)


yp = sp.diff(yf, x)
f1 = yp**2 / 2
f2 = yp**2 / 2 + 2 * x * yf * yp + yf**2
check("基本3 f₁ = y'²/2 も f₂ = y'²/2 + 2xyy' + y² も y'' = 0", zero(el(f1) - sp.diff(yf, x, 2)) and zero(el(f2) - sp.diff(yf, x, 2)))
check("基本3 f₂ − f₁ = d(xy²)/dx", zero(f2 - f1 - sp.diff(x * yf**2, x)))
J1 = lambda e: sp.integrate(sp.expand(f1.subs(yf, e).doit()), (x, 0, 1))
J2 = lambda e: sp.integrate(sp.expand(f2.subs(yf, e).doit()), (x, 0, 1))
check("基本3 y = x で J₁ = 1/2, J₂ = 3/2。y = x² で J₁ = 2/3, J₂ = 5/3（差はどちらも 1）", [J1(x), J2(x), J1(x**2), J2(x**2)] == [Rat(1, 2), Rat(3, 2), Rat(2, 3), Rat(5, 3)])
Xf = sp.Function("X")(t)
V = sp.symbols("V", positive=True)
U = sp.Function("U")
Xd = sp.diff(Xf, t)
Lg = m * (Xd + V) ** 2 / 2 - U(Xf)
L0 = m * Xd**2 / 2 - U(Xf)
check("基本3 電車の座標：差は d(mVX + mV²t/2)/dt", zero(Lg - L0 - sp.diff(m * V * Xf + m * V**2 * t / 2, t)))
check("基本3 電車の座標でも mẌ = −dU/dX", zero(sp.diff(m * (Xd + V), t) - m * sp.diff(Xf, t, 2)))

# ══ 基本4　第一積分は、力のつり合い ══
yc = c * sp.cosh(x / c)
check("基本4 y cosψ = y/√(1+y'²) = c（y = c cosh(x/c)）", zero_num(yc / sp.sqrt(1 + sp.diff(yc, x) ** 2) - c, [{x: 0.3, c: 0.7}, {x: -1.1, c: 1.3}]))
check("基本4 y y'' = 1 + y'²（cosh で成り立つ）", zero_num(yc * sp.diff(yc, x, 2) - 1 - sp.diff(yc, x) ** 2, [{x: 0.3, c: 0.7}, {x: -1.1, c: 1.3}]))
fy = yf * sp.sqrt(1 + yp**2)
Y2 = sp.symbols("Y2")
e4 = el(fy).subs(sp.diff(yf, x, 2), Y2)
check("基本4 オイラー-ラグランジュ方程式 ⇔ y y'' = 1 + y'²", sp.simplify(e4.subs(Y2, (1 + yp**2) / yf)) == 0)
cyl = el(fy).subs(yf, r0).doit()
check("基本4 円筒 y = r₀ をオイラー-ラグランジュ方程式に入れると −1（0 にならない）", zero(cyl + 1))
check("基本4 引く力 2πτc = 3.1×10⁻³ N（τ = 0.050 N/m, c = 1.0 cm）", close(2 * math.pi * 0.050 * 0.010, 3.14e-3, 2e-3))

# ══ 基本5　ボールはなぜ、その高さまで上がるのか ══
T0, h = sp.symbols("T_0 h", positive=True)
zf = 4 * h * t * (T0 - t) / T0**2
S = sp.integrate(sp.expand(m * sp.diff(zf, t) ** 2 / 2 - m * g * zf), (t, 0, T0))
check("基本5 S(h) = 8mh²/(3τ) − (2/3)mghτ", zero(S - (8 * m * h**2 / (3 * T0) - Rat(2, 3) * m * g * h * T0)))
hs = sp.solve(sp.diff(S, h), h)[0]
check("基本5 停留は h = gτ²/8（実際の高さ）、S = −mg²τ³/24", zero(hs - g * T0**2 / 8) and zero(S.subs(h, hs) + m * g**2 * T0**3 / 24))
Str = 2 * sp.integrate(m * (2 * h / T0) ** 2 / 2 - m * g * 2 * h * t / T0, (t, 0, T0 / 2))
htr = sp.solve(sp.diff(Str, h), h)[0]
check("基本5 三角形の動き：S = 2mh²/τ − mghτ/2、停留は同じ h = gτ²/8、S = −mg²τ³/32", zero(Str - (2 * m * h**2 / T0 - m * g * h * T0 / 2)) and zero(htr - hs) and zero(Str.subs(h, htr) + m * g**2 * T0**3 / 32))
check("基本5 数値：m=0.20 kg, τ=1.0 s で h ≈ 1.2 m, S ≈ −0.80 J·s, 三角形は −0.60 J·s", close(G / 8, 1.225) and close(-0.2 * G**2 / 24, -0.80, 1e-2) and close(-0.2 * G**2 / 32, -0.60, 1e-2))

# ══ 基本6　溝の底で転がる玉 ══
rr, aa = sp.symbols("r a_b", positive=True)
wd = sp.symbols("thetadot", real=True)
Troll = m * (rr * wd) ** 2 / 2 + Rat(1, 2) * Rat(2, 5) * m * aa**2 * (rr * wd / aa) ** 2
check("基本6 T = (7/10) m r² θ̇²（r = R − a）", zero(Troll - Rat(7, 10) * m * rr**2 * wd**2))
Lr = Rat(7, 10) * m * rr**2 * thd**2 + m * g * rr * sp.cos(th)
check("基本6 θ̈ = −(5g/7r) sinθ", zero(lagrange(Lr, th, t) - Rat(7, 5) * m * rr**2 * (sp.diff(th, t, 2) + 5 * g / (7 * rr) * sp.sin(th))))
check("基本6 周期：r = 0.25 m で転がる玉 1.2 s、すべる玉 1.0 s、比 √(7/5) ≈ 1.18", close(2 * math.pi * math.sqrt(7 * 0.25 / (5 * G)), 1.19, 1e-2) and close(2 * math.pi * math.sqrt(0.25 / G), 1.00, 1e-2) and close(math.sqrt(1.4), 1.18, 5e-3))

# ══ 基本7　つり合っているのに動き出す滑車 ══
qx, qy = sp.Function("qx")(t), sp.Function("qy")(t)
qxd, qyd = sp.diff(qx, t), sp.diff(qy, t)
# 下向きの変位：A（4m）は x、B（3m）は −x + y、C（m）は −x − y
Lp = m / 2 * (4 * qxd**2 + 3 * (qyd - qxd) ** 2 + (qxd + qyd) ** 2) + m * g * (4 * qx + 3 * (qy - qx) - (qx + qy))
check("基本7 L = m(4ẋ² − 2ẋẏ + 2ẏ²) + 2mgy（x が入っていない）", zero(Lp - (m * (4 * qxd**2 - 2 * qxd * qyd + 2 * qyd**2) + 2 * m * g * qy)))
px_ = m * (8 * qxd - 2 * qyd)
check("基本7 p_x = m(8ẋ − 2ẏ) = 4mẋ − {3m(ẏ − ẋ) − m(ẋ + ẏ)}（A の下向きの運動量 − B と C の下向きの運動量の和）", zero(px_ - (4 * m * qxd - (3 * m * (qyd - qxd) - m * (qxd + qyd)))) and zero(lagrange(Lp, qx, t) - sp.diff(px_, t)))
ax_, ay_ = sp.symbols("ax ay", real=True)
E7 = [lagrange(Lp, z_, t).subs({sp.diff(qx, t, 2): ax_, sp.diff(qy, t, 2): ay_}) for z_ in (qx, qy)]
s7 = sp.solve(E7, [ax_, ay_], dict=True)[0]
check("基本7 静かにはなすと ẏ = 4ẋ、ẍ = g/7（A が下がる）、ÿ = 4g/7", zero(s7[ax_] - g / 7) and zero(s7[ay_] - 4 * g / 7) and zero(px_.subs({qxd: 1, qyd: 4})))
Nq = 3 * m * (g - (s7[ay_] - s7[ax_]))
check("基本7 下の糸の張力 12mg/7、上の糸の張力 24mg/7（4mg より小さい）", zero(Nq - Rat(12, 7) * m * g) and zero(m * (g + s7[ax_] + s7[ay_]) - Rat(12, 7) * m * g) and zero(4 * m * (g - s7[ax_]) - Rat(24, 7) * m * g))
check("基本7 下向きの運動量の和は 2mẏ で、一定ではない", zero(4 * qxd + 3 * (qyd - qxd) - (qxd + qyd) - 2 * qyd))

# ══ 基本8　糸の上をすべる輪 ══
# 数値で、r1 + r2 = 5 の点のうち最も低い点を探す（A(0,0), B(3,2)）
best = None
for i in range(1, 200000):
    # A から測った角 α（鉛直下向きから右へ）で r1 を決める
    al_ = -1.5 + 3.0 * i / 200000
    ex, ey = math.sin(al_), -math.cos(al_)
    # |P − B| = 5 − r1, P = r1 (ex, ey)：r1² − 2 r1 P·B + |B|² = 25 − 10 r1 + r1²
    r1 = (25 - 13) / (10 - 2 * (ex * 3 + ey * 2))
    if best is None or r1 * ey < best[1]:
        best = (r1 * ex, r1 * ey, r1)
check("基本8 輪が止まる点は (0.75, −1.0) m、A まで 1.25 m、B まで 3.75 m（数値で最も低い点）", close(best[0], 0.75, 2e-3) and close(best[1], -1.0, 1e-4) and close(best[2], 1.25, 2e-3))
check("基本8 sinβ = d/ℓ = 0.60：両側の角が等しい", close(0.75 / 1.25, 0.6) and close((3 - 0.75) / 3.75, 0.6))
check("基本8 張力 mg/(2cosβ) = 0.625 mg、m = 1.6 kg で 9.8 N", close(1 / (2 * 0.8), 0.625) and close(1.6 * G * 0.625, 9.8))
lam = sp.symbols("lambda", real=True)
e1 = sp.Matrix([Rat(3, 5), -Rat(4, 5)])
e2 = sp.Matrix([-Rat(3, 5), -Rat(4, 5)])
sol = sp.solve([lam * (e1 + e2)[0], lam * (e1 + e2)[1] - m * g], [lam], dict=True)
check("基本8 ∇(mgy) = λ∇(r₁+r₂) から λ = −5mg/8（負＝張力は引く向き）", sol and zero(sol[0][lam] + Rat(5, 8) * m * g))

# ══ 基本9　回る星は、赤道でどれだけふくらむか ══
check("基本9 Ω²R²/(2g)：Ω=7.3×10⁻⁵, R=6.4×10⁶ m で 1.1×10⁴ m = 11 km", close((7.3e-5 * 6.4e6) ** 2 / (2 * G), 1.11e4, 1e-2))
# 正確な等しい U_eff の条件で確かめる
GM = G * 6.4e6**2
Re = 6.4e6
Rp = 1 / (1 / Re + (7.3e-5 * Re) ** 2 / (2 * GM))
check("基本9 1次の近似と、近似しない値（11 km）が1%で一致", close(Re - Rp, 1.11e4, 1e-2))
check("基本9 Ω²R/g ≈ 0.0035（ふくらみ/R はその半分）", close((7.3e-5) ** 2 * 6.4e6 / G, 0.0035, 1e-2))

# ══ 基本10　先に近似してから微分する ══
l1, l2, m1, m2 = sp.symbols("ell_1 ell_2 m_1 m_2", positive=True)
q1, q2 = sp.Function("theta1")(t), sp.Function("theta2")(t)
q1d, q2d = sp.diff(q1, t), sp.diff(q2, t)
L2 = (m1 + m2) * l1**2 * q1d**2 / 2 + m2 * l2**2 * q2d**2 / 2 + m2 * l1 * l2 * q1d * q2d - (m1 + m2) * g * l1 * q1**2 / 2 - m2 * g * l2 * q2**2 / 2
E1 = (m1 + m2) * l1 * sp.diff(q1, t, 2) + m2 * l2 * sp.diff(q2, t, 2) + (m1 + m2) * g * q1
E2 = l2 * sp.diff(q2, t, 2) + l1 * sp.diff(q1, t, 2) + g * q2
check("基本10 2次まで残した L から、本編 第10節の1次の方程式2本が出る", zero(lagrange(L2, q1, t) - l1 * E1) and zero(lagrange(L2, q2, t) - m2 * l2 * E2))
check("基本10 θ₁ = θ₂ = θ とすると 3θ̈ + 2ω₀²θ = 0 と 2θ̈ + ω₀²θ = 0 で、θ = 0 しかない", sp.Matrix([[3, 2], [2, 1]]).det() != 0)

# ══ 標準1　サイクロイドの上の振り子 ══
ph = sp.symbols("phi", real=True)
xc = R * (ph + sp.sin(ph))
yc2 = R * (1 - sp.cos(ph))
ds2 = sp.diff(xc, ph) ** 2 + sp.diff(yc2, ph) ** 2
check("標準1 (dx/dφ)² + (dy/dφ)² = 4R² cos²(φ/2)", sp.simplify(ds2 - 4 * R**2 * sp.cos(ph / 2) ** 2) == 0)
sf = 4 * R * sp.sin(ph / 2)
check("標準1 s = 4R sin(φ/2)、高さ y = s²/(8R)", zero(sp.diff(sf, ph) - 2 * R * sp.cos(ph / 2)) and sp.simplify(sf**2 / (8 * R) - yc2) == 0)
check("標準1 ω = √(g/4R)：周期 4π√(R/g)、最下点まで π√(R/g)", zero(2 * pi / sp.sqrt(g / (4 * R)) - 4 * pi * sp.sqrt(R / g)) and zero(2 * pi / sp.sqrt(g / (4 * R)) / 4 - pi * sp.sqrt(R / g)))
check("標準1 R = 0.25 m で周期 2.0 s", close(4 * math.pi * math.sqrt(0.25 / G), 2.0, 1e-2))


def time_from(ph0, n=20000):
    """φ0 で静かにはなしたビーズが最下点に着く時間（R = g = 1）を、角の置きかえで数値積分"""
    # s = s0 sinα とおかず、直接 ∫ ds/√(2(y0 − y)) を中点則で
    tot = 0
    for i in range(n):
        # φ = φ0 (1 − z²) で端の特異性を消す
        zz = (i + 0.5) / n
        p = ph0 * (1 - zz**2)
        dphi = 2 * ph0 * zz / n
        tot += 2 * math.cos(p / 2) * dphi / math.sqrt(2 * (math.cos(p) - math.cos(ph0)))
    return tot


check("標準1 はなす位置 φ₀ = 0.5, 1.5, 3.0 のどれでも時間は π（√(R/g) 単位、数値積分）", all(close(time_from(p0), math.pi, 1e-3) for p0 in (0.5, 1.5, 3.0)))
check("標準1 円（長さ 4R の振り子）の高さは s²/(8R) 以下（0 < s ≤ 4R）", all(4 * (1 - math.cos(ss / 4)) < ss**2 / 8 for ss in np.linspace(0.01, 4, 200)))

# ══ 標準2　層を重ねる ══
v1, v2 = 4.0, 3.0
Tt = lambda uu: math.sqrt(9 + uu**2) / v1 + math.sqrt(16 + (7 - uu) ** 2) / v2
us = np.linspace(0, 7, 70001)
um = us[int(np.argmin([Tt(z_) for z_ in us]))]
check("標準2 A(0,3) から B(7,−4)、速さ 4.0 と 3.0 m/s：境目を u = 4 m で横切る（数値で最小）", close(um, 4.0, 1e-3))
check("標準2 sinψ₁ = 4/5, sinψ₂ = 3/5 で sinψ/v = 0.20 s/m が等しい", close(0.8 / 4, 0.2) and close(0.6 / 3, 0.2))
check("標準2 時間 35/12 = 2.92 s、線分（u = 3 m）は 2.95 s", close(Tt(4), 35 / 12, 1e-9) and close(35 / 12, 2.92, 2e-3) and close(Tt(3), 2.95, 2e-3))
uu = sp.symbols("u", real=True)
T2 = sp.sqrt(a**2 + uu**2) / V
check("標準2 T'' > 0：(√(a²+u²)/v)'' = a²/(v(a²+u²)^{3/2})", sp.simplify(sp.diff(T2, uu, 2) - a**2 / (V * (a**2 + uu**2) ** Rat(3, 2))) == 0)
vf = sp.Function("v")
fv = sp.sqrt(1 + yp**2) / vf(yf)
Pp = sp.symbols("P_p", real=True)
Hv = Pp * sp.diff(sp.sqrt(1 + Pp**2) / V, Pp) - sp.sqrt(1 + Pp**2) / V
check("標準2 第一積分 H = −1/(v√(1+y'²)) = −sinψ/v（ψ は鉛直から測る、tanψ = 1/|y'|）", zero(Hv + 1 / (V * sp.sqrt(1 + Pp**2))) and close(math.sin(math.atan(1 / 0.7)), 1 / math.sqrt(1 + 0.49), 1e-12))
check("標準2 最速降下線：sinψ/√(2gy) = 1/√(4gR)（サイクロイドで一定、θ = 1 と 2）", all(close(1 / math.sqrt(1 + (math.sin(q_) / (1 - math.cos(q_))) ** 2) / math.sqrt(2 * (1 - math.cos(q_))), 0.5, 1e-9) for q_ in (1.0, 2.0)))

# ══ 標準3　壁まで、いちばん早く着く坂 ══
tk = sp.sqrt(2 * b * (1 + k**2) / (g * k))
check("標準3 まっすぐな坂の最短は傾き 1 で 2√(b/g)", sp.solve(sp.diff((1 + k**2) / k, k), k) == [1] and zero(tk.subs(k, 1) - 2 * sp.sqrt(b / g)))
check("標準3 時間 π√(R/g)（R = b/π）= √(πb/g)、比 √π/2 ≈ 0.886（11%早い）", zero(pi * sp.sqrt(b / pi / g) - sp.sqrt(pi * b / g)) and close(math.sqrt(math.pi) / 2, 0.886, 1e-3))
ff = lambda q_: q_ / math.sqrt(q_ - math.sin(q_))
qs = np.linspace(1.0, 6.0, 50001)
qm = qs[int(np.argmin([ff(z_) for z_ in qs]))]
check("標準3 別の道：サイクロイドを θ で変えると、時間 θ/√(θ − sinθ) は θ = π で最小", close(qm, math.pi, 1e-3) and close(ff(math.pi), math.sqrt(math.pi), 1e-12))
check("標準3 b = 2.0 m で 0.80 s、坂 45° は 0.90 s、壁での深さ 2b/π ≈ 1.3 m", close(math.sqrt(math.pi * 2 / G), 0.80, 1e-2) and close(2 * math.sqrt(2 / G), 0.90, 1e-2) and close(4 / math.pi, 1.27, 1e-2))
check("標準3 自由な端の条件 ∂f/∂y' = 0 ⇔ y' = 0", sp.solve(sp.Eq(sp.diff(sp.sqrt(1 + Pp**2) / V, Pp), 0), Pp) == [0])

# ══ 標準4　作用は、ほんとうに最小か ══
t2, B1, B2, B3 = sp.symbols("t_2 b_1 b_2 b_3", positive=True)
et = sum(Bn * sp.sin(n * pi * t / t2) for n, Bn in ((1, B1), (2, B2), (3, B3)))
I2 = sp.integrate(sp.expand(m / 2 * (sp.diff(et, t) ** 2 - w**2 * et**2)), (t, 0, t2))
I2f = m * t2 / 4 * sum(Bn**2 * ((n * pi / t2) ** 2 - w**2) for n, Bn in ((1, B1), (2, B2), (3, B3)))
check("標準4 S の増え = ε²(m t₂/4) Σ bₙ²((nπ/t₂)² − ω²)（n = 1〜3 の和で）", zero(I2 - I2f))
x0 = sp.Symbol("C1") * sp.cos(w * t) + sp.Symbol("C2") * sp.sin(w * t)
et1 = t * (t2 - t)
S1 = sp.integrate(sp.expand((m * sp.diff(x0, t) * sp.diff(et1, t) - m * w**2 * x0 * et1).rewrite(sp.exp)), (t, 0, t2))
check("標準4 1次の項は 0（実際の動き x₀ = C₁cosωt + C₂sinωt、η = t(t₂−t)、数値で）", abs(complex(sp.N(S1.subs({sp.Symbol("C1"): 0.7, sp.Symbol("C2"): -0.4, w: 1.3, t2: 2.1, m: 1})))) < 1e-9)
check("標準4 ω = 2.0 rad/s, t₂ = 2.0 s：n = 1 だけ負（2.47 < 4.0 < 9.87）", close((math.pi / 2) ** 2, 2.47, 1e-2) and (math.pi / 2) ** 2 < 4 < math.pi**2 and close(math.pi**2, 9.87, 1e-2))
check("標準4 t₂ = π/ω：A sinωt の作用は A によらず 0", zero(sp.integrate(m / 2 * w**2 * A**2 * (sp.cos(w * t) ** 2 - sp.sin(w * t) ** 2), (t, 0, pi / w))))

# ══ 標準5　2重振り子をたたく ══
v1_ = l1 * q1d
v2_ = l1 * q1d + l2 * q2d
a1, a2 = sp.symbols("a_1 a_2", real=True)
L2v = L2.subs({q1d: a1, q2d: a2})
check("標準5 鉛直の近く：p₁ = ℓ₁(m₁v₁ + m₂v₂)、p₂ = ℓ₂m₂v₂", zero(sp.diff(L2v, a1) - l1 * (m1 * l1 * a1 + m2 * (l1 * a1 + l2 * a2))) and zero(sp.diff(L2v, a2) - l2 * m2 * (l1 * a1 + l2 * a2)))
Jm = sp.symbols("J", positive=True)
s1 = sp.solve([sp.diff(L2v, a1) - Jm * l1, sp.diff(L2v, a2) - Jm * l2], [a1, a2], dict=True)[0]
s2 = sp.solve([sp.diff(L2v, a1) - Jm * l1, sp.diff(L2v, a2)], [a1, a2], dict=True)[0]
check("標準5 下をたたくと θ̇₁ = 0, θ̇₂ = J/(m₂ℓ₂)（上は動き出さない）", zero(s1[a1]) and zero(s1[a2] - Jm / (m2 * l2)))
check("標準5 上をたたくと v₁ = J/m₁, v₂ = 0（下は動き出さない）", zero(l1 * s2[a1] - Jm / m1) and zero(l1 * s2[a1] + l2 * s2[a2]))
w0, W = sp.symbols("omega_0 w", positive=True)
o1 = sp.sqrt(2 - sp.sqrt(2)) * w0
o2 = sp.sqrt(2 + sp.sqrt(2)) * w0
T1 = W / (2 * sp.sqrt(2)) * (sp.sin(o1 * t) / o1 - sp.sin(o2 * t) / o2)
T2_ = W / 2 * (sp.sin(o1 * t) / o1 + sp.sin(o2 * t) / o2)
smp = [{t: 0.7, w0: 1.3, W: 0.4}, {t: 2.9, w0: 0.8, W: 1.1}]
check("標準5 θ₁, θ₂ が2本の方程式を満たす", zero_num(2 * sp.diff(T1, t, 2) + sp.diff(T2_, t, 2) + 2 * w0**2 * T1, smp) and zero_num(sp.diff(T1, t, 2) + sp.diff(T2_, t, 2) + w0**2 * T2_, smp))
check("標準5 初期条件 θ̇₁(0) = 0, θ̇₂(0) = u/ℓ（W = u/ℓ、u = J/m）", zero(sp.diff(T1, t).subs(t, 0)) and zero(sp.diff(T2_, t).subs(t, 0) - W))
check("標準5 動き出しは θ₁ ≈ (u/ℓ)ω₀²t³/6", sp.simplify(sp.diff(T1, t, 3).subs(t, 0) - W * w0**2) == 0 and sp.simplify(sp.diff(T1, t, 2).subs(t, 0)) == 0)

# ══ 標準6　壁に立てかけた棒は、いつ壁を離れるか ══
Lr_, c0 = sp.symbols("L_r c_0", positive=True)
Thh = sp.symbols("vartheta", real=True)
lm1, lm2, thdd, thd2 = sp.symbols("lambda1 lambda2 thetadd thetad2", real=True)
# x = (L/2) sinθ, y = (L/2) cosθ を2回微分（thd2 = θ̇²）
xddr = Lr_ / 2 * (sp.cos(Thh) * thdd - sp.sin(Thh) * thd2)
yddr = -Lr_ / 2 * (sp.sin(Thh) * thdd + sp.cos(Thh) * thd2)
Irod = m * Lr_**2 / 12
s6 = sp.solve([m * xddr - lm2, m * yddr + m * g - lm1, Irod * thdd - lm1 * Lr_ / 2 * sp.sin(Thh) + lm2 * Lr_ / 2 * sp.cos(Thh)], [thdd, lm1, lm2], dict=True)[0]
check("標準6 θ̈ = (3g/2L) sinθ", sp.simplify(s6[thdd] - 3 * g / (2 * Lr_) * sp.sin(Thh)) == 0)
en = 3 * g / Lr_ * (c0 - sp.cos(Thh))
check("標準6 エネルギー：T = mL²θ̇²/6、θ̇² = (3g/L)(cosθ₀ − cosθ)", zero(m * Lr_**2 / 8 + Irod / 2 - m * Lr_**2 / 6) and zero(m * Lr_**2 / 6 * en - m * g * Lr_ / 2 * (c0 - sp.cos(Thh))))
Nw = sp.simplify(s6[lm2].subs(thd2, en))
Nf = sp.simplify(s6[lm1].subs(thd2, en))
check("標準6 壁の垂直抗力 λ₂ = (3mg/4) sinθ (3cosθ − 2cosθ₀)", sp.simplify(Nw - Rat(3, 4) * m * g * sp.sin(Thh) * (3 * sp.cos(Thh) - 2 * c0)) == 0)
check("標準6 床の垂直抗力 λ₁ = (mg/4)(1 − 6cosθ₀cosθ + 9cos²θ)、離れるとき（cosθ = (2/3)cosθ₀）ちょうど mg/4", sp.simplify(Nf - m * g / 4 * (1 - 6 * c0 * sp.cos(Thh) + 9 * sp.cos(Thh) ** 2)) == 0 and zero((m * g / 4 * (1 - 6 * c0 * y + 9 * y**2)).subs(y, 2 * c0 / 3) - m * g / 4))
check("標準6 離れるまで床の力は正（cosθ₀ = 0.5〜1 で確かめる）", all(1 - 6 * c_ * z_ + 9 * z_**2 > 0 for c_ in (0.5, 0.7, 0.9, 0.99) for z_ in np.linspace(2 * c_ / 3, c_, 50)))
vx2 = (Lr_ / 2 * 2 * c0 / 3) ** 2 * en.subs(sp.cos(Thh), 2 * c0 / 3)
check("標準6 離れるときの重心の水平の速さ (cosθ₀/3)√(gL cosθ₀)", zero(vx2 - c0**2 / 9 * g * Lr_ * c0))
check("標準6 ほぼ真っすぐ立てた棒（cosθ₀ ≈ 1）：48° で離れ、√(gL)/3 は L = 2.5 m で 1.6 m/s", close(math.degrees(math.acos(2 / 3)), 48.2, 2e-3) and close(math.sqrt(G * 2.5) / 3, 1.65, 3e-3))
# 数値で運動を追って、離れる角を確かめる（L = g = m = 1、θ0 = 20°）
trr = rk4(lambda tt, yy: np.array([yy[1], 1.5 * math.sin(yy[0])]), [math.radians(20), 0.0], 0, 3.0, 6000)
nwall = 0.5 * (np.cos(trr[:, 0]) * 1.5 * np.sin(trr[:, 0]) - np.sin(trr[:, 0]) * trr[:, 1] ** 2)
i6 = int(np.argmax(nwall < 0))
check("標準6 数値：θ₀ = 20° から動かすと、cosθ = (2/3)cos20° で壁の力が0になる", close(math.cos(trr[i6, 0]), 2 / 3 * math.cos(math.radians(20)), 1e-3))

# ══ 標準7　電線は、なぜぴんと張れないのか ══
check("標準7 y' = sinh(x/c) = ρg s/N₀、N₀ = ρgc、張力 ρgc cosh(x/c)", zero_num(sp.sqrt((rho * g * c) ** 2 + (rho * g * c * sp.sinh(x / c)) ** 2) - rho * g * c * sp.cosh(x / c), [{rho: 1.5, g: 9.8, c: 3, x: 2}]))
aL, dL, rL = 100.0, 4.0, 1.5
cL = aL**2 / (2 * dL)
check("標準7 c ≈ a²/(2d) = 1250 m、N₀ = ρgc = 1.8×10⁴ N、電線の重さ 2.9×10³ N の約6倍", close(cL, 1250) and close(rL * G * cL, 1.84e4, 5e-3) and close(rL * G * 200, 2.94e3, 1e-3) and close(cL / 200, 6.25, 1e-9))
eL = 4 * dL**2 / (3 * aL)
check("標準7 余分な長さ e = 4d²/(3a) = 0.21 m", close(eL, 0.213, 5e-3))
# 近似しない懸垂線で確かめる
lo, hi = 100.0, 5000.0
for _ in range(200):
    mid = (lo + hi) / 2
    if mid * (math.cosh(aL / mid) - 1) > dL:
        lo = mid
    else:
        hi = mid
check("標準7 懸垂線で正確に解いた c と e も1%で一致", close(lo, 1250, 1e-2) and close(2 * lo * math.sinh(aL / lo) - 200, eL, 1e-2))
e_new = 0.213 + 0.072
d_new = math.sqrt(3 * aL * e_new / 4)
check("標準7 7.2 cm のびると d = 4.6 m（+0.6 m）、N₀ = 1.6×10⁴ N", close(d_new, 4.62, 5e-3) and close(rL * G * aL**2 / (2 * d_new), 1.6e4, 1e-2))
check("標準7 a/c = 0.080 で小さい、z→0 の近似 cosh z − 1 ≈ z²/2, sinh z − z ≈ z³/6", close(aL / cL, 0.08, 1e-9) and close(math.cosh(0.08) - 1, 0.08**2 / 2, 1e-3) and close(math.sinh(0.08) - 0.08, 0.08**3 / 6, 1e-3))
check("標準7 のびる前後：d は 4.0 → 4.6 m、N₀ は 1.8×10⁴ → 1.6×10⁴ N（約13%減）", close(1 - 4.0 / d_new, 0.135, 5e-3))
check("標準7 1.2×10⁻⁵ /K × 30 K × 200 m = 0.072 m", close(1.2e-5 * 30 * 200, 0.072, 1e-9))

# ══ 標準8　回るへこんだ皿 ══
Xs, Ys = sp.Function("X_")(t), sp.Function("Y_")(t)
Xsd, Ysd = sp.diff(Xs, t), sp.diff(Ys, t)
Ldish = m / 2 * (Xsd**2 + Ysd**2) + m * Om * (Xs * Ysd - Ys * Xsd) + m / 2 * Om**2 * (Xs**2 + Ys**2) - m * g * (Xs**2 + Ys**2) / (2 * a)
Lflat = Ldish.subs(g, a * Om**2)
check("標準8 Ω² = g/a なら Ẍ = 2ΩẎ, Ÿ = −2ΩẊ", zero(lagrange(Lflat, Xs, t) - m * (sp.diff(Xs, t, 2) - 2 * Om * Ysd)) and zero(lagrange(Lflat, Ys, t) - m * (sp.diff(Ys, t, 2) + 2 * Om * Xsd)))
Xc = V / (2 * Om) * sp.sin(2 * Om * t)
Yc = V / (2 * Om) * (sp.cos(2 * Om * t) - 1)
check("標準8 半径 V/(2Ω) の円を角速度 2Ω で時計回りに回る解", zero(sp.diff(Xc, t, 2) - 2 * Om * sp.diff(Yc, t)) and zero(sp.diff(Yc, t, 2) + 2 * Om * sp.diff(Xc, t)) and zero(sp.diff(Xc, t) ** 2 + sp.diff(Yc, t) ** 2 - V**2) and zero(Xc**2 + (Yc + V / (2 * Om)) ** 2 - (V / (2 * Om)) ** 2))
xi0 = sp.symbols("x_0", positive=True)
xin = xi0 * sp.cos(Om * t)
Xr, Yr = xin * sp.cos(Om * t), -xin * sp.sin(Om * t)
check("標準8 慣性系の往復 x = x₀cosΩt は、回る系で中心 (x₀/2, 0)・半径 x₀/2 の円", sp.simplify((Xr - xi0 / 2) ** 2 + Yr**2 - xi0**2 / 4) == 0 and sp.simplify(Xr - xi0 / 2 * (1 + sp.cos(2 * Om * t))) == 0)
check("標準8 a = 2.45 m で Ω = 2.0 rad/s、V = 0.20 m/s で半径 0.050 m、周期 1.6 s（皿の周期 3.1 s の半分）", close(math.sqrt(G / 2.45), 2.0, 1e-9) and close(0.2 / 4, 0.05, 1e-9) and close(math.pi / 2, 1.57, 1e-2) and close(math.pi, 3.14, 1e-2))

# ══ 発展1　地球の中を通る、いちばん早いトンネル ══
r = sp.symbols("r", positive=True)
# f = √(r'² + r²)/v,  v = √(g(R²−r²)/R)。第一積分 r'∂f/∂r' − f = −r²/(v√(r'²+r²))
rp = sp.symbols("r_p", real=True)
vv = sp.symbols("v_", positive=True)
fT = sp.sqrt(rp**2 + r**2) / vv
check("発展1 第一積分 −r²/(v√(r'²+r²))", zero(rp * sp.diff(fT, rp) - fT + r**2 / (vv * sp.sqrt(rp**2 + r**2))))
check("発展1 球の中の速さ √(g(R²−r²)/R)（力 mgr/R の仕事から）", zero(sp.integrate(g * u / R, (u, r, R)) - (g * (R**2 - r**2) / R) / 2))
rp2 = R**2 * r**2 * (r**2 - b**2) / (b**2 * (R**2 - r**2))
Hb = r**4 / ((R**2 - r**2) * (rp2 + r**2))
check("発展1 r'² = R²r²(r²−b²)/(b²(R²−r²)) で r⁴/((R²−r²)(r'²+r²)) = b²/(R²−b²)（一定）", sp.simplify(Hb - b**2 / (R**2 - b**2)) == 0)


def tun(bb, n=20000):
    """R = g = 1。r² = b² cos²α + sin²α とおいて、かかる時間と角の広がりを数値積分（片道の2倍）"""
    T_, P_ = 0.0, 0.0
    for i in range(n):
        al_ = (i + 0.5) / n * math.pi / 2
        r2 = bb**2 * math.cos(al_) ** 2 + math.sin(al_) ** 2
        # r dr = (1 − b²) sinα cosα dα、R²−r² = (1−b²)cos²α、r²−b² = (1−b²) sin²α
        # dφ = dr/r' = b√(1−r²)/(r√(r²−b²)) dr = b cosα/ (r² sinα) · r dr = b(1−b²)cos²α/r² dα
        dP = bb * (1 - bb**2) * math.cos(al_) ** 2 / r2
        rpv = math.sqrt(r2 * (r2 - bb**2) / (bb**2 * (1 - r2)))
        dT = math.sqrt(rpv**2 + r2) / math.sqrt(1 - r2) * dP
        T_ += dT
        P_ += dP
    f_ = math.pi / 2 / n * 2
    return T_ * f_, P_ * f_


ok = True
for bb in (0.2, 0.6, 0.98):
    T_, P_ = tun(bb)
    ok &= close(T_, math.pi * math.sqrt(1 - bb**2), 1e-5) and close(P_, math.pi * (1 - bb), 1e-5)
check("発展1 時間 π√((R²−b²)/(gR))、角の広がり π(1 − b/R)（b/R = 0.2, 0.6, 0.98 で数値積分）", ok)
gi = simpson(lambda al_: 0.6 * 0.64 * math.cos(al_) ** 2 / (0.36 * math.cos(al_) ** 2 + math.sin(al_) ** 2) / 0.6, 0, math.pi / 2)
check("発展1 与える積分 ∫_b^R √((R²−r²)/(r²−b²)) dr/r = (π/2)(R/b − 1)（b = 0.6R で）", close(gi, math.pi / 2 * (1 / 0.6 - 1), 1e-8))
D = sp.symbols("D", positive=True)
bD = R - D / pi
check("発展1 b = R − D/π から 時間 = √(D(2πR − D)/(gR))", zero(pi**2 * (R**2 - bD**2) / (g * R) - D * (2 * pi * R - D) / (g * R)))
RE, DD = 6.4e6, 4.0e5
Tb = math.sqrt(DD * (2 * math.pi * RE - DD) / (G * RE))
check("発展1 D = 400 km：深さ D/π = 127 km、時間 504 s = 8.4 分", close(DD / math.pi, 1.27e5, 5e-3) and close(Tb, 504, 5e-3) and close(Tb / 60, 8.4, 5e-3))
check("発展1 まっすぐなトンネル：π√(R/g) = 2539 s = 42 分、深さ 3.1 km", close(math.pi * math.sqrt(RE / G), 2539, 1e-3) and close(math.pi * math.sqrt(RE / G) / 60, 42.3, 5e-3) and close(RE * (1 - math.cos(DD / RE / 2)), 3.1e3, 1e-2))
check("発展1 いちばん深いところの速さ √(g(R²−b²)/R) ≈ 1.6 km/s", close(math.sqrt(G * (RE**2 - (RE - DD / math.pi) ** 2) / RE), 1.57e3, 1e-2))
xx_, dd_ = sp.symbols("xx dd", positive=True)
check("発展1 まっすぐなトンネル：弦に沿った加速度は、弦の中心からの距離 x について −gx/R（弦の位置によらない）", zero(-(g * sp.sqrt(xx_**2 + dd_**2) / R) * xx_ / sp.sqrt(xx_**2 + dd_**2) + g * xx_ / R))
check("発展1 D が小さいとき √(2πD/g)（平らな地面のサイクロイド1つ分 2π√(R_c/g), 2πR_c = D）", zero(sp.limit(sp.sqrt(D * (2 * pi * R - D) / (g * R)) / sp.sqrt(2 * pi * D / g), D, 0) - 1) and zero(2 * pi * sp.sqrt(D / (2 * pi) / g) - sp.sqrt(2 * pi * D / g)))
check("発展1 D = πR（反対側）なら π√(R/g)", zero(sp.sqrt(pi * R * (2 * pi * R - pi * R) / (g * R)) - pi * sp.sqrt(R / g)))

# ══ 発展2　輪をどこまで離せるか ══
up = sp.symbols("u", positive=True)
Afilm = 2 * pi * sp.integrate((c * (sp.cosh(2 * x / c) + 1) / 2), (x, -c * up, c * up))
check("発展2 A = πc²(sinh 2u + 2u)", sp.simplify((Afilm - pi * c**2 * (sp.sinh(2 * up) + 2 * up)).rewrite(sp.exp)) == 0)
ratio = sp.tanh(up) + up / sp.cosh(up) ** 2
check("発展2 A/(2πr₀²) = tanh u + u/cosh²u（r₀ = c cosh u）", zero_num(pi * (sp.sinh(2 * up) + 2 * up) / (2 * pi * sp.cosh(up) ** 2) - ratio, [{up: 0.4}, {up: 1.3}]))
check("発展2 (u/cosh u)' = 0 ⇔ u tanh u = 1", sp.simplify((sp.diff(up / sp.cosh(up), up) - (1 - up * sp.tanh(up)) / sp.cosh(up)).rewrite(sp.exp)) == 0)
ust = 1.2
for _ in range(50):
    ust = ust - (ust * math.tanh(ust) - 1) / (math.tanh(ust) + ust / math.cosh(ust) ** 2)
rat = lambda z_: math.tanh(z_) + z_ / math.cosh(z_) ** 2
check("発展2 u ≈ 1.20、a/r₀ ≈ 0.66、そこで A/(2πr₀²) = u ≈ 1.20", close(ust, 1.1997, 1e-4) and close(ust / math.cosh(ust), 0.6627, 1e-3) and close(rat(ust), ust, 1e-9))
check("発展2 tanh u = 1/u, 1/cosh²u = 1 − 1/u² を入れると tanh u + u/cosh²u = u", zero(1 / up + up * (1 - 1 / up**2) - up))
# dA/da = 4πc（r0 固定）
As = pi * r0**2 * (sp.sinh(2 * up) + 2 * up) / sp.cosh(up) ** 2
as_ = r0 * up / sp.cosh(up)
check("発展2 r₀ を止めて dA/da = 4πc（c = r₀/cosh u）", zero_num(sp.diff(As, up) / sp.diff(as_, up) - 4 * pi * r0 / sp.cosh(up), [{up: 0.4, r0: 1.0}, {up: 0.9, r0: 2.0}, {up: 2.0, r0: 1.5}], 1e-8))
lo, hi = 0.3, 1.0
for _ in range(100):
    mid = (lo + hi) / 2
    lo, hi = (mid, hi) if rat(mid) < 1 else (lo, mid)
check("発展2 平らな膜2枚と面積が等しいのは u ≈ 0.64, a/r₀ ≈ 0.53", close(lo, 0.639, 2e-3) and close(lo / math.cosh(lo), 0.528, 2e-3))
check("発展2 与える値 tanh 0.64 ≈ 0.565, cosh 0.64 ≈ 1.21, cosh 1.2 ≈ 1.81", close(math.tanh(0.64), 0.565, 1e-3) and close(math.cosh(0.64), 1.21, 2e-3) and close(math.cosh(1.2), 1.81, 1e-3))
ok = True
for ar in (0.3, 0.5, 0.6):
    f_ = lambda z_: z_ / math.cosh(z_) - ar
    l_, h_ = 0.0, ust
    for _ in range(100):
        md = (l_ + h_) / 2
        l_, h_ = (md, h_) if f_(md) < 0 else (l_, md)
    L_, H_ = ust, 20.0
    for _ in range(200):
        md = (L_ + H_) / 2
        L_, H_ = (md, H_) if f_(md) > 0 else (L_, md)
    ok &= rat(L_) > rat(l_)
check("発展2 同じ間隔では、くびれの細いほうが面積が大きい（a/r₀ = 0.3, 0.5, 0.6）", ok)

# ══ 発展3　支点を速く揺らす ══
be = sp.symbols("beta", real=True)
xs = A * sp.cos(w * t) * sp.sin(be) + l * sp.sin(th)
ys = A * sp.cos(w * t) * sp.cos(be) - l * sp.cos(th)
Lk = m / 2 * (sp.diff(xs, t) ** 2 + sp.diff(ys, t) ** 2) - m * g * ys
eqk = lagrange(sp.expand(Lk), th, t)
target = m * l * (l * sp.diff(th, t, 2) + g * sp.sin(th) - A * w**2 * sp.cos(w * t) * sp.sin(th + be))
check("発展3 ℓθ̈ = −g sinθ + Aω² cosωt sin(θ + β)", sp.simplify(sp.expand(sp.expand_trig(eqk - target))) == 0)
Th = sp.symbols("Theta", real=True)
xi = -(A / l) * sp.cos(w * t) * sp.sin(Th + be)
avg = sp.integrate(sp.expand(A * w**2 / l * sp.cos(w * t) * sp.cos(Th + be) * xi), (t, 0, 2 * pi / w)) * w / (2 * pi)
Uv = m * A**2 * w**2 / 4 * sp.sin(Th + be) ** 2
check("発展3 平均した力 = −(1/mℓ²) d/dΘ[(mA²ω²/4) sin²(Θ+β)]", sp.simplify(avg + sp.diff(Uv, Th) / (m * l**2)) == 0)
check("発展3 横（β = 90°）は、回る輪で Ω² = A²ω²/(2ℓ²) としたものと同じ（定数を除く）", sp.simplify(sp.diff(Uv.subs(be, pi / 2) + m * l**2 / 2 * (A**2 * w**2 / (2 * l**2)) * sp.sin(Th) ** 2, Th)) == 0)
wc = math.sqrt(2 * G * 0.20) / 0.010
check("発展3 境は Aω = √(2gℓ)：ℓ = 0.20 m, A = 1.0 cm で ω ≈ 2.0×10² rad/s（約 32 Hz）", close(wc, 198, 2e-3) and close(wc / (2 * math.pi), 31.5, 5e-3))
Ueff = -m * g * l * sp.cos(Th) + Uv
c2 = sp.simplify(sp.diff(Ueff.subs(be, 0), Th, 2).subs(Th, pi))
check("発展3 縦：真上での U_eff'' = m(A²ω²/2 − gℓ)", zero(c2 - m * (A**2 * w**2 / 2 - g * l)))
check("発展3 横：cosΘ₀ = 2gℓ/(A²ω²)、Aω = 2√(gℓ) なら 60°", zero(sp.diff(Ueff.subs(be, pi / 2), Th).subs(Th, sp.acos(2 * g * l / (A**2 * w**2)))) and close(math.degrees(math.acos(2 / 4)), 60, 1e-9))


def kap(beta, wm, th0, T_):
    W_ = wc * wm
    f_ = lambda tt, yy: np.array([yy[1], (-G * math.sin(yy[0]) + 0.010 * W_**2 * math.cos(W_ * tt) * math.sin(yy[0] + beta)) / 0.20])
    n = int(T_ * W_ / (2 * math.pi) * 40)
    return rk4(f_, [th0, 0.0], 0, T_, n)[:, 0]


up_ok = kap(0.0, 1.5, math.pi - 0.1, 3.0)
up_ng = kap(0.0, 0.8, math.pi - 0.1, 3.0)
check("発展3 数値：縦に境の1.5倍で揺らすと真上の近くにとどまり、0.8倍では倒れる", np.max(np.abs(up_ok - math.pi)) < 0.25 and np.max(np.abs(up_ng - math.pi)) > 1.0)
hz = kap(math.pi / 2, math.sqrt(2), math.radians(62), 4.0)
check("発展3 数値：横に境の√2倍で揺らすと、60° のまわりにとどまる（平均 57〜63°）", 57 < math.degrees(np.mean(hz)) < 63 and np.max(np.abs(hz - math.radians(60))) < 0.25)

# ══ 発展4　回し続ける輪、放した輪 ══
In, p = sp.symbols("I p", positive=True)
phf = sp.Function("phi")(t)
Ueff4 = p**2 / (2 * (In + m * R**2 * sp.sin(Th) ** 2)) - m * g * R * sp.cos(Th)
Wd = sp.symbols("Omega_0", positive=True)
dU = sp.diff(Ueff4, Th).subs(p, Wd * (In + m * R**2 * sp.sin(Th) ** 2))
check("発展4 つり合い：sinθ(g − RΩ₀²cosθ) = 0（回し続ける輪と同じ形）", sp.simplify(dU - m * R * sp.sin(Th) * (g - R * Wd**2 * sp.cos(Th))) == 0)
d2 = sp.diff(Ueff4, Th, 2).subs(p, Wd * (In + m * R**2 * sp.sin(Th) ** 2)).subs(g, R * Wd**2 * sp.cos(Th))
w2 = d2 / (m * R**2)
wt = Wd**2 * sp.sin(Th) ** 2 * (1 + 4 * m * R**2 * sp.cos(Th) ** 2 / (In + m * R**2 * sp.sin(Th) ** 2))
check("発展4 小さな振動 ω² = Ω₀² sin²θ₀ [1 + 4mR²cos²θ₀/(I + mR²sin²θ₀)]", sp.simplify(w2 - wt) == 0)
check("発展4 I → ∞ で Ω₀²sin²θ₀、I → 0 で Ω₀²(1 + 3cos²θ₀)", sp.simplify(sp.limit(wt, In, sp.oo) - Wd**2 * sp.sin(Th) ** 2) == 0 and sp.simplify(wt.subs(In, 0) - Wd**2 * (1 + 3 * sp.cos(Th) ** 2)) == 0)
wn = wt.subs({Th: pi / 3, In: m * R**2 / 4})
check("発展4 θ₀ = 60°, I = mR²/4：ω² = (3/2)Ω₀²、回し続ける輪の (3/4)Ω₀² の2倍（振動は √2 倍速い）", sp.simplify(wn - Rat(3, 2) * Wd**2) == 0 and sp.simplify((Wd**2 * sp.sin(Th) ** 2).subs(Th, pi / 3) - Rat(3, 4) * Wd**2) == 0)
check("発展4 最下点の境：d²U_eff/dθ²(0) = mR²(g/R − (p/I)²)", sp.simplify(sp.diff(Ueff4, Th, 2).subs(Th, 0) - m * R**2 * (g / R - (p / In) ** 2)) == 0)
Lw = m / 2 * R**2 * sp.Symbol("vt") ** 2 + p**2 / (2 * (In + m * R**2 * sp.sin(Th) ** 2)) + m * g * R * sp.cos(Th)
right = -sp.diff(p**2 / (2 * (In + m * R**2 * sp.sin(Th) ** 2)), Th)
wrong = sp.diff(p**2 / (2 * (In + m * R**2 * sp.sin(Th) ** 2)), Th)
corr = m * R**2 * sp.sin(Th) * sp.cos(Th) * (p / (In + m * R**2 * sp.sin(Th) ** 2)) ** 2
check("発展4 φ̇ をあとで消すと mR²φ̇²sinθcosθ = −dU/dθ の向き、先に L に入れると符号が逆", zero(right - corr) and zero(wrong + corr) and zero(sp.diff(Lw, Th) - wrong + m * g * R * sp.sin(Th)))
# 数値で運動を追って確かめる（R = g = m = 1、I = 1/4、θ0 = 60°、Ω0² = 2）
pn = math.sqrt(2) * (0.25 + 0.75)
f4 = lambda tt, yy: np.array([yy[1], pn**2 * math.sin(yy[0]) * math.cos(yy[0]) / (0.25 + math.sin(yy[0]) ** 2) ** 2 - math.sin(yy[0])])
tr = rk4(f4, [math.pi / 3 + 0.005, 0.0], 0, 20, 8000)[:, 0] - math.pi / 3
cr = [i for i in range(1, len(tr)) if tr[i - 1] > 0 >= tr[i]]
per = (cr[-1] - cr[0]) / (len(cr) - 1) * 20 / 8000
check("発展4 数値：周期から出した ω² ≈ (3/2)Ω₀² = 3.0", close((2 * math.pi / per) ** 2, 3.0, 1e-2))

# ══ 発展5　軽いおもりに、動きが乗り移る ══
mu = sp.symbols("mu", positive=True)
for sg in (1, -1):
    o = w0**2 / (1 + sg * sp.sqrt(mu))
    # (m1+m2)(ω0²−ω²)a1 − m2ω²a2 = 0 を m1+m2 で割る。−ω²a1 + (ω0²−ω²)a2 = 0
    ra = o / (w0**2 - o)
    check(f"発展5 ω² = ω₀²/(1 {'+' if sg > 0 else '−'} √μ) で行列式 0、形 a₂/a₁ = {'+' if sg > 0 else '−'}1/√μ", zero((w0**2 - o) ** 2 - mu * o**2) and zero(ra - sg / sp.sqrt(mu)))
check("発展5 μ = 1/2 なら ω² = (2 ∓ √2)ω₀²（本編 第10節）", zero(1 / (1 + 1 / sp.sqrt(2)) - (2 - sp.sqrt(2))) and zero(1 / (1 - 1 / sp.sqrt(2)) - (2 + sp.sqrt(2))))
oa = w0 / sp.sqrt(1 + sp.sqrt(mu))
ob = w0 / sp.sqrt(1 - sp.sqrt(mu))
t0_ = sp.symbols("theta_0", positive=True)
Q1 = t0_ / 2 * (sp.cos(oa * t) + sp.cos(ob * t))
Q2 = t0_ / (2 * sp.sqrt(mu)) * (sp.cos(oa * t) - sp.cos(ob * t))
smp = [{t: 0.7, w0: 1.3, mu: 0.2, t0_: 0.1}, {t: 3.1, w0: 0.6, mu: 0.05, t0_: 0.02}]
check("発展5 θ₁ = (θ₀/2)(cosω₋t + cosω₊t), θ₂ = (θ₀/2√μ)(cosω₋t − cosω₊t) が方程式を満たす", zero_num(sp.diff(Q1, t, 2) + mu * sp.diff(Q2, t, 2) + w0**2 * Q1, smp) and zero_num(sp.diff(Q1, t, 2) + sp.diff(Q2, t, 2) + w0**2 * Q2, smp))
muN, wN = 0.01, math.sqrt(G)
dwN = wN / math.sqrt(0.9) - wN / math.sqrt(1.1)
check("発展5 m₁ = 0.99 kg, m₂ = 0.010 kg, ℓ = 1.0 m：μ = 0.010、乗り移る時間 π/(√μ ω₀) = 10 s（正確な差で 9.97 s）", close(math.pi / (0.1 * wN), 10.0, 5e-3) and close(math.pi / dwN, 9.97, 2e-3) and close(0.010 / 1.0, muN, 1e-12))
check("発展5 θ₀ = 0.020 rad なら下の振れ θ₀/√μ = 0.20 rad", close(0.02 / 0.1, 0.20, 1e-9))
check("発展5 振れのエネルギー (m₁+m₂)gℓθ₀²/2 = m₂gℓ(θ₀/√μ)²/2", zero(1 - mu * (1 / sp.sqrt(mu)) ** 2))
check("発展5 振り子の周期 2.0 s の約5倍で乗り移る", close(2 * math.pi / wN, 2.0, 5e-3) and close(math.pi / (0.1 * wN) / (2 * math.pi / wN), 5.0, 1e-9))
f5 = lambda tt, yy: np.array([yy[2], yy[3], *np.linalg.solve(np.array([[1.0, muN * math.cos(yy[0] - yy[1])], [math.cos(yy[0] - yy[1]), 1.0]]), np.array([-muN * yy[3] ** 2 * math.sin(yy[0] - yy[1]) - G * math.sin(yy[0]), yy[2] ** 2 * math.sin(yy[0] - yy[1]) - G * math.sin(yy[1])]))])
tr5 = rk4(f5, [0.02, 0.0, 0.0, 0.0], 0, 11.5, 6000)
tt5 = np.linspace(0, 11.5, 6001)
win = (tt5 > 8.8) & (tt5 < 11.2)
w1 = (tt5 > 9.5) & (tt5 < 10.5)
check("発展5 数値（近似しない方程式）：10 s のころ、下の振れは 0.20 rad、上の振れは 0.001 rad 以下（はじめの 1/20 以下）", close(np.max(np.abs(tr5[win, 1])), 0.20, 1e-2) and np.max(np.abs(tr5[w1, 0])) < 0.001)

# ══ 総合1　回る軸につるした2重振り子 ══
s_1, s_2 = sp.sin(q1), sp.sin(q2)
x1, y1 = l * s_1, -l * sp.cos(q1)
x2, y2 = l * (s_1 + s_2), -l * (sp.cos(q1) + sp.cos(q2))
ang = Om * t
P1 = sp.Matrix([x1 * sp.cos(ang), x1 * sp.sin(ang), y1])
P2 = sp.Matrix([x2 * sp.cos(ang), x2 * sp.sin(ang), y2])
T3 = m / 2 * (sp.diff(P1, t).dot(sp.diff(P1, t)) + sp.diff(P2, t).dot(sp.diff(P2, t)))
Lf = m * l**2 * q1d**2 + m * l**2 * q2d**2 / 2 + m * l**2 * q1d * q2d * sp.cos(q1 - q2) + m * l**2 * Om**2 / 2 * (s_1**2 + (s_1 + s_2) ** 2) + m * g * l * (2 * sp.cos(q1) + sp.cos(q2))
check("総合1 L = mℓ²[θ̇₁² + θ̇₂²/2 + θ̇₁θ̇₂cos(θ₁−θ₂)] + (mℓ²Ω²/2)[sin²θ₁ + (sinθ₁+sinθ₂)²] + mgℓ(2cosθ₁ + cosθ₂)", sp.simplify(sp.expand(sp.expand_trig(T3 - m * g * (y1 + y2) - Lf))) == 0)
Lq = m * l**2 * (q1d**2 + q2d**2 / 2 + q1d * q2d) + m * l**2 * Om**2 * (q1**2 + q2**2 / 2 + q1 * q2) - m * g * l * (q1**2 + q2**2 / 2)
ql1, ql2 = sp.symbols("ql1 ql2", real=True)
cen = (sp.sin(ql1) ** 2 + (sp.sin(ql1) + sp.sin(ql2)) ** 2) / 2
e_ = sp.symbols("e_")
check("総合1 遠心力の項の2次の部分は θ₁² + θ₂²/2 + θ₁θ₂ で、T と同じ形", zero(sp.series(cen.subs({ql1: e_ * ql1, ql2: e_ * ql2}), e_, 0, 3).removeO() - e_**2 * (ql1**2 + ql2**2 / 2 + ql1 * ql2)))
o2v = sp.symbols("o2")
Mx = sp.Matrix([[2, 1], [1, 1]])
Kx = sp.Matrix([[2, 0], [0, 1]])
det = (w0**2 * Kx - (o2v + Om**2) * Mx).det()
rts = [sp.simplify(z_) for z_ in sp.solve(det, o2v)]
check("総合1 ω² = (2 ∓ √2)ω₀² − Ω²（形は回さないときと同じ）", all(any(sp.simplify(z_ - ((2 + sg * sp.sqrt(2)) * w0**2 - Om**2)) == 0 for z_ in rts) for sg in (1, -1)))
wcN = math.sqrt((2 - math.sqrt(2)) * G / 0.50)
check("総合1 境 Ω_c = √(2−√2) ω₀ ≈ 0.77ω₀、ℓ = 0.50 m で 3.4 rad/s（1分に約32回転）", close(math.sqrt(2 - math.sqrt(2)), 0.765, 1e-3) and close(wcN, 3.39, 2e-3) and close(wcN * 60 / (2 * math.pi), 32.4, 5e-3))
kap_ = sp.symbols("kappa", positive=True)
V1 = -(kap_ / 2) * (sp.sin(ql1) ** 2 + (sp.sin(ql1) + sp.sin(ql2)) ** 2) - 2 * sp.cos(ql1) - sp.cos(ql2)
check("総合1 傾いたつり合い：2tanθ₁ = κ(2sinθ₁ + sinθ₂), tanθ₂ = κ(sinθ₁ + sinθ₂)（κ = Ω²ℓ/g）", sp.simplify(sp.diff(V1, ql1) - (2 * sp.sin(ql1) - kap_ * sp.cos(ql1) * (2 * sp.sin(ql1) + sp.sin(ql2)))) == 0 and sp.simplify(sp.diff(V1, ql2) - (sp.sin(ql2) - kap_ * sp.cos(ql2) * (sp.sin(ql1) + sp.sin(ql2)))) == 0)
check("総合1 境のすぐ上では θ₂/θ₁ → √2（κ = 2 − √2 で 2(1/κ − 1) = √2）", zero(sp.radsimp(2 * (1 / (2 - sp.sqrt(2)) - 1)) - sp.sqrt(2)))
# κ = 1 で数値的に解き、張力を力のつり合いで確かめる
z1, z2 = 0.6, 0.9
for _ in range(500):
    z1 = math.atan(1.0 * (2 * math.sin(z1) + math.sin(z2)) / 2)
    z2 = math.atan(1.0 * (math.sin(z1) + math.sin(z2)))
F2h, F1h = math.sin(z1) + math.sin(z2), math.sin(z1)  # mℓΩ² = mg = 1（κ = 1）
S2n, S1n = 1 / math.cos(z2), 2 / math.cos(z1)
check("総合1 張力 N₂ = mg/cosθ₂, N₁ = 2mg/cosθ₁（κ = 1 のつり合いで、水平の遠心力ともつり合う）", 0 < z1 < z2 and close(S2n * math.sin(z2), F2h, 1e-9) and close(S1n * math.sin(z1), F1h + F2h, 1e-9))
xj = sp.Function("xj")(t)
check("総合1 軸のトルク：d/dt(mΩx²) = x·(2mΩẋ)（コリオリ力のモーメント）", zero(sp.diff(m * Om * xj**2, t) - xj * 2 * m * Om * sp.diff(xj, t)))

lamv = [2 - sp.sqrt(2), 2 + sp.sqrt(2)]
check("総合1 形 a₂/a₁ = λ/(1 − λ)（λ = (ω² + Ω²)/ω₀² = 2 ∓ √2）は ±√2", zero(sp.radsimp(lamv[0] / (1 - lamv[0])) - sp.sqrt(2)) and zero(sp.radsimp(lamv[1] / (1 - lamv[1])) + sp.sqrt(2)))

# ══ 総合2　回る縄の形 ══
S0s = sp.symbols("S_0", positive=True)
frope = (S0s - rho * Om**2 * y**2 / 2) * sp.sqrt(1 + Pp**2)
check("総合2 第一積分 (N₀ − ρΩ²y²/2)/√(1+y'²) = 一定", zero(Pp * sp.diff(frope, Pp) - frope + (S0s - rho * Om**2 * y**2 / 2) / sp.sqrt(1 + Pp**2)))
Nm_, yy1, yy2 = sp.symbols("N_m yp1 yp2", real=True)
# N = N_m√(1+y'²) と N' = −ρΩ²yy' から、軸に垂直な向きの式 (N_m y')' = −ρΩ²y√(1+y'²) が出る
ypp = sp.solve(Nm_ * yy1 * yy2 / sp.sqrt(1 + yy1**2) + rho * Om**2 * y * yy1, yy2)[0]
check("総合2 張力 N(y) = N₀ − ρΩ²y²/2 で、軸に垂直な向きの力もつり合う", zero(Nm_ * ypp + rho * Om**2 * y * sp.sqrt(1 + yy1**2)))
ser = sp.series(frope.subs({y: e_ * y, Pp: e_ * Pp}), e_, 0, 3).removeO()
check("総合2 2次まで：f ≈ N₀ + N₀y'²/2 − ρΩ²y²/2", zero(ser - S0s - e_**2 * (S0s * Pp**2 / 2 - rho * Om**2 * y**2 / 2)))
yr = h * sp.cos(pi * x / (2 * a))
check("総合2 y = h cos(πx/2a) は N₀y'' = −ρΩ²y を N₀ = ρΩ²(2a/π)² で満たし、両端で 0", zero((S0s * sp.diff(yr, x, 2) + rho * Om**2 * yr).subs(S0s, rho * Om**2 * (2 * a / pi) ** 2)) and yr.subs(x, a) == 0)
check("総合2 余分な長さ e ≈ π²h²/(8a)", zero(sp.integrate(sp.diff(yr, x) ** 2 / 2, (x, -a, a)) - pi**2 * h**2 / (8 * a)))
check("総合2 まっすぐな縄をずらしたときの増え (aε²/2)(N₀(π/2a)² − ρΩ²)", zero(sp.integrate(S0s * sp.diff(yr, x) ** 2 / 2 - rho * Om**2 * yr**2 / 2, (x, -a, a)) - a * h**2 / 2 * (S0s * (pi / (2 * a)) ** 2 - rho * Om**2)))
check("総合2 a = 1.0 m, e = 5.0 cm で h ≈ 0.20 m", close(2 / math.pi * math.sqrt(2 * 1.0 * 0.050), 0.20, 1e-2))
check("総合2 ρ = 0.10 kg/m, 1秒に4回転（Ω = 8π ≈ 25 rad/s）で N₀ = 25.6 N ≈ 26 N", close(0.10 * (8 * math.pi) ** 2 * (2 / math.pi) ** 2, 25.6, 1e-9) and close(8 * math.pi, 25, 1e-2))
check("総合2 Ω²h ≈ 1.3×10² m/s² で g の約13倍（重力を無視）", close((8 * math.pi) ** 2 * 0.20, 126, 1e-2) and close((8 * math.pi) ** 2 * 0.20 / G, 13, 2e-2))
check("総合2 張った弦の基本振動 (π/2a)√(N₀/ρ) = Ω", zero(pi / (2 * a) * sp.sqrt(rho * Om**2 * (2 * a / pi) ** 2 / rho) - Om))
check("総合2 傾きの最大 πh/(2a) = 0.31（h = 0.20 m, a = 1.0 m）", close(math.pi * 0.2 / 2, 0.31, 2e-2))
# 近似しない方程式で、h/a = 0.2 のときの e と N₀ のずれを見る（N₀ と S_m の関係から長さを数値積分）
# 頂点 y = h（y' = 0）で S_m = N₀ − ρΩ²h²/2。x の長さ 2a = 2∫ dy/√((S/S_m)² − 1)
kk = 0.10 * (8 * math.pi) ** 2  # ρΩ²
hh = 0.20


def rope(S0n, n=4000):
    Sm = S0n - kk * hh**2 / 2
    xx, ss = 0.0, 0.0
    for i in range(n):
        al_ = (i + 0.5) / n * math.pi / 2
        yy = hh * math.sin(al_)
        Sy = S0n - kk * yy**2 / 2
        # (S² − S_m²) = (S − S_m)(S + S_m), S − S_m = kk(h² − y²)/2 = kk h² cos²α/2
        den = math.sqrt(kk / 2 * (Sy + Sm))
        xx += Sm / den
        ss += Sy / den
    f_ = math.pi / 2 / n * 2
    return xx * f_, ss * f_


lo, hi = 5.0, 80.0
for _ in range(80):
    mid = (lo + hi) / 2
    if rope(mid)[0] < 2.0:
        lo = mid
    else:
        hi = mid
xx, ss = rope(lo)
check("総合2 近似しない式で h = 0.20 m のとき、軸のところの張力は 27 N（近似の 26 N より6%大きい）、余分な長さは 4.9 cm（近似の 4.93 cm と2%で一致）", close(lo, 27.2, 5e-3) and close(lo / 25.6, 1.06, 5e-3) and close(ss - xx, math.pi**2 * 0.04 / 8, 2e-2))

# ══ 読み物 r12 に書いた数値 ══
check("読み物 第3章：R = 1.0 m のサイクロイド 1.00 s、線分 1.19 s", close(math.pi * math.sqrt(1 / G), 1.00, 5e-3) and close(math.sqrt(math.pi**2 + 4) * math.sqrt(1 / G), 1.19, 5e-3))
frac = [i / 4 for i in range(5)]
check("読み物 図3.1：サイクロイドの時刻は θ に比例（t = θ√(R/g)）、線分の道のりは t² に比例", all(close(2 * math.sqrt(1) * math.sin(q_ * math.pi / 2), math.sqrt(2 * (1 - math.cos(q_ * math.pi))), 1e-9, 1e-9) for q_ in frac))
check("読み物 図3.2：輪の間隔の半分が半径の 0.66 倍をこえると膜は張れない", close(ust / math.cosh(ust), 0.66, 5e-3))
mb, tb = 0.20, 1.0
check("読み物 第4章：0.20 kg、1.0 s のボール。作用は −0.80 J·s、sin の形に 0.10 m ずらすと 0.0049 J·s 増える", close(-mb * G**2 * tb**3 / 24, -0.80, 2e-3) and close(mb * math.pi**2 / (4 * tb) * 0.1**2, 0.0049, 1e-2))
check("読み物 図4.2：m = 1.0 kg, ω = 2.0 rad/s。t₂ = 1.0 s で係数 +1.5、t₂ = 2.0 s で −0.77（kg/s）", close(0.25 * (math.pi**2 - 4), 1.47, 5e-3) and close(0.5 * (math.pi**2 / 4 - 4), -0.77, 1e-2))
check("読み物 第5章：x + 2y = 5 の上で原点に最も近い点は (1, 2)、λ = 2", sp.solve([2 * x - lam, 2 * y - 2 * lam, x + 2 * y - 5], [x, y, lam]) == {x: 1, y: 2, lam: 2})
check("読み物 図5.3：間隔 2.0 m、c = 1.0 m の鎖は長さ 2.35 m、たるみ 0.54 m", close(2 * math.sinh(1), 2.35, 2e-3) and close(math.cosh(1) - 1, 0.54, 1e-2))
check("読み物 第6章：R = 0.20 m の輪の境は 7.0 rad/s、10 rad/s では約 61°", close(math.sqrt(G / 0.2), 7.0, 1e-9) and close(math.degrees(math.acos(G / (0.2 * 100))), 60.7, 5e-3))
check("読み物 図6.2：2つの基準振動は 0.77ω₀ と 1.85ω₀、下の角は上の √2 倍", close(math.sqrt(2 - math.sqrt(2)), 0.765, 1e-3) and close(math.sqrt(2 + math.sqrt(2)), 1.848, 1e-3))


def dbl(d0):
    def f_(tt, yy):
        a_, b_, va, vb = yy
        cd, sd = math.cos(a_ - b_), math.sin(a_ - b_)
        A_ = np.array([[2.0, cd], [cd, 1.0]])
        B_ = np.array([-vb**2 * sd - 2 * math.sin(a_), va**2 * sd - math.sin(b_)])
        return np.array([va, vb, *np.linalg.solve(A_, B_)])

    return rk4(f_, [2.2, 2.2 + d0, 0, 0], 0, 20, 8000)


D0, D1 = dbl(0.0), dbl(0.001)
df = np.abs(D0[:, 0] - D1[:, 0])
tts = np.linspace(0, 20, 8001)
i1 = int(np.argmax(df > 0.1))
check("読み物 図6.3：2.2 rad からはなし、下だけ 0.001 rad ずらすと、√(ℓ/g) の約12倍で差が 0.1 rad をこえる", 11 < tts[i1] < 13.5)
check("読み物 第6章：ℓ = 0.50 m なら √(ℓ/g) ≈ 0.23 s で、18倍は約4秒", close(math.sqrt(0.5 / G), 0.226, 5e-3) and close(18 * math.sqrt(0.5 / G), 4.07, 5e-3))

print("すべて OK" if ok_all else "NG あり")
sys.exit(0 if ok_all else 1)
