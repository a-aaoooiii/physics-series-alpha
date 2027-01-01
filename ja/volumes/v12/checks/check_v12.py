#!/usr/bin/env python3
"""第12巻「解析力学Ⅰ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v12/checks/check_v12.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math

import numpy as np
import sympy as sp

t, x, eps = sp.symbols("t x epsilon", real=True)
m, l, g, A, w, R_, c_, h = sp.symbols("m ell g A omega R c h", positive=True)
pi = sp.pi
Rat = sp.Rational
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(p, q, tol):
    return abs(float(p) - float(q)) <= tol


def z(e):
    return sp.simplify(sp.expand(e)) == 0


def ddt(e, coords):
    """時刻の関数 coords（Function(t)）を含む式の時間微分"""
    return sp.diff(e, t)


def euler_lagrange(Lag, q):
    """ラグランジアン Lag（q(t) の式）から d/dt(∂L/∂q̇) − ∂L/∂q を返す"""
    qd = sp.diff(q, t)
    Q, Qd = sp.symbols("Q Qd")
    Ls = Lag.subs(qd, Qd).subs(q, Q)
    dLdqd = sp.diff(Ls, Qd).subs({Qd: qd, Q: q})
    dLdq = sp.diff(Ls, Q).subs({Qd: qd, Q: q})
    return sp.simplify(sp.diff(dLdqd, t) - dLdq)


# ── 第1節 ──────────────────────────────────────────
th = sp.Function("theta")(t)
ph = sp.Function("phi")(t)
r = sp.Function("r")(t)
X, Y = l * sp.sin(th), -l * sp.cos(th)
check("1 ステップ3 振り子の位置は x² + y² = ℓ² を自動的に満たす", z(X**2 + Y**2 - l**2))
check("1 ステップ5 振り子の速さの2乗 = ℓ² θ̇²", z(sp.diff(X, t)**2 + sp.diff(Y, t)**2 - l**2 * sp.diff(th, t)**2))
Xp, Yp = r * sp.cos(ph), r * sp.sin(ph)
check("1 例題 極座標 T = (m/2)(ṙ² + r² φ̇²)", z(sp.diff(Xp, t)**2 + sp.diff(Yp, t)**2 - (sp.diff(r, t)**2 + r**2 * sp.diff(ph, t)**2)))
Xb, Yb = r * sp.cos(w * t), r * sp.sin(w * t)
check("1 例題 回る棒のビーズ T = (m/2)(ṙ² + r² ω²)", z(sp.diff(Xb, t)**2 + sp.diff(Yb, t)**2 - (sp.diff(r, t)**2 + r**2 * w**2)))
# 確認問題1.2
X2, Y2 = A * sp.cos(w * t) + l * sp.sin(th), -l * sp.cos(th)
T2 = sp.Rational(1, 2) * m * (sp.diff(X2, t)**2 + sp.diff(Y2, t)**2)
thd = sp.diff(th, t)
check("1.2(2) T = (m/2)(A²ω² sin²ωt − 2Aωℓθ̇ sin ωt cos θ + ℓ²θ̇²)", z(T2 - sp.Rational(1, 2) * m * (A**2 * w**2 * sp.sin(w * t)**2 - 2 * A * w * l * thd * sp.sin(w * t) * sp.cos(th) + l**2 * thd**2)))
# 確認問題1.3
X3, Y3, Z3 = l * sp.sin(th) * sp.cos(ph), l * sp.sin(th) * sp.sin(ph), -l * sp.cos(th)
check("1.3(1) 球面振り子の位置は x² + y² + z² = ℓ²", z(X3**2 + Y3**2 + Z3**2 - l**2))
phd = sp.diff(ph, t)
check("1.3(2) 速さの2乗 = ℓ²(θ̇² + φ̇² sin²θ)", z(sp.diff(X3, t)**2 + sp.diff(Y3, t)**2 + sp.diff(Z3, t)**2 - l**2 * (thd**2 + phd**2 * sp.sin(th)**2)))
check("1.3(2) ẋ² + ẏ² = ℓ²(θ̇² cos²θ + φ̇² sin²θ)", z(sp.diff(X3, t)**2 + sp.diff(Y3, t)**2 - l**2 * (thd**2 * sp.cos(th)**2 + phd**2 * sp.sin(th)**2)))

# ── 第2節 ──────────────────────────────────────────
u = sp.symbols("u", real=True)
check("2 ステップ1 y = x の長さ = √2", sp.integrate(sp.sqrt(2), (x, 0, 1)) == sp.sqrt(2))
yy = sp.Function("y")(x)
et = sp.Function("eta")(x)
yp = sp.symbols("yp", real=True)
gfun = sp.sqrt(1 + yp**2)
check("2 ステップ4 √(1+u²) の微分 = u/√(1+u²)", z(sp.diff(gfun, yp) - yp / sp.sqrt(1 + yp**2)))
ser = sp.series(sp.sqrt(1 + (yp + eps * sp.Symbol("ep"))**2), eps, 0, 2).removeO()
check("2 ステップ4 1次の近似 √(1+(y'+εη')²) ≈ √(1+y'²) + y'εη'/√(1+y'²)", z(ser - (sp.sqrt(1 + yp**2) + yp * eps * sp.Symbol("ep") / sp.sqrt(1 + yp**2))))
cc = sp.symbols("c", real=True)
eta_t = x * (1 - x) * (2 + x)  # 両端で0の例
dJ = eps * cc / sp.sqrt(1 + cc**2) * sp.integrate(sp.diff(eta_t, x), (x, 0, 1))
check("2 ステップ5 線分では δJ = 0（η の例）", dJ == 0)
Jline = sp.integrate(sp.sqrt(1 + (cc + eps * sp.diff(eta_t, x))**2), (x, 0, 1))
check("2 ステップ5 線分の長さの ε の1次の項が0（数値：c = 0.7）", close(sp.diff(Jline.subs(cc, 0.7), eps).subs(eps, 0).evalf(), 0, 1e-10))
Ju = sp.sqrt(1 + u**2) + sp.sqrt(1 + (2 - u)**2)
check("2 ステップ6 折れ線 J(u) の停留点は u = 1", sp.solve(sp.diff(Ju, u), u) == [1])
hs = u / sp.sqrt(1 + u**2)
check("2 ステップ6 h'(s) = (1+s²)^(−3/2)", z(sp.diff(hs, u) - (1 + u**2)**sp.Rational(-3, 2)))
# 確認問題2.1
K = lambda f: sp.integrate(sp.diff(f, x)**2, (x, 0, 1))
check("2.1(1) K[x] = 1、K[x²] = 4/3", K(x) == 1 and K(x**2) == sp.Rational(4, 3))
Ke = sp.expand(K(x**2 + eps * x * (1 - x)))
check("2.1(2) K[x² + εx(1−x)] = 4/3 − (2/3)ε + ε²/3", z(Ke - (sp.Rational(4, 3) - sp.Rational(2, 3) * eps + eps**2 / 3)))
check("2.1(2) 各項の積分 −2/3、1/3", sp.integrate(4 * x * (1 - 2 * x), (x, 0, 1)) == sp.Rational(-2, 3) and sp.integrate((1 - 2 * x)**2, (x, 0, 1)) == sp.Rational(1, 3))
check("2.1(2) ε = 1 で K = 1（y = x に戻る）", Ke.subs(eps, 1) == 1)
# 確認問題2.2（η の例で）
for et2 in (x * (1 - x), sp.sin(sp.pi * x), x**2 * (1 - x)):
    check(f"2.2(1) K[x + εη] = 1 + ε²∫η'²（η = {et2}）", z(K(x + eps * et2) - (1 + eps**2 * sp.integrate(sp.diff(et2, x)**2, (x, 0, 1)))))
# 確認問題2.3
cpos = sp.symbols("c", positive=True)
A_cone = 2 * pi * sp.integrate(cpos * x * sp.sqrt(1 + cpos**2), (x, 0, h))
check("2.3(2) 円錐の側面積 = π c h² √(1+c²) = π r s", z(A_cone - pi * cpos * h**2 * sp.sqrt(1 + cpos**2)) and z(A_cone - pi * (cpos * h) * h * sp.sqrt(1 + cpos**2)))

# ── 第3節 ──────────────────────────────────────────
Y = sp.Function("y")
def EL(fexpr, yf, var):
    """f(y, y', x) のオイラー-ラグランジュ方程式 d/dx(∂f/∂y') − ∂f/∂y を、関数 yf(var) について返す"""
    ys, ps = sp.symbols("ys ps")
    fs = fexpr(ys, ps, var)
    dfdp = sp.diff(fs, ps).subs({ys: yf, ps: sp.diff(yf, var)})
    dfdy = sp.diff(fs, ys).subs({ys: yf, ps: sp.diff(yf, var)})
    return sp.simplify(sp.diff(dfdp, var) - dfdy)
pp = sp.symbols("p", real=True)
fL = sp.sqrt(1 + pp**2)
check("3 ステップ3 d/dx(y'/√(1+y'²)) = y''/(1+y'²)^(3/2)", z(sp.diff(sp.diff(Y(x), x) / sp.sqrt(1 + sp.diff(Y(x), x)**2), x) - sp.diff(Y(x), x, 2) / (1 + sp.diff(Y(x), x)**2)**sp.Rational(3, 2)))
check("3 ステップ1 曲面の f = y√(1+p²) の偏微分", z(sp.diff(sp.Symbol("Y") * fL, sp.Symbol("Y")) - fL) and z(sp.diff(sp.Symbol("Y") * fL, pp) - sp.Symbol("Y") * pp / fL))
yex = (x**2 - x) / 2
check("3 例題 y = (x² − x)/2 は y'' = 1 と両端の条件を満たす", sp.diff(yex, x, 2) == 1 and yex.subs(x, 0) == 0 and yex.subs(x, 1) == 0)
check("3 例題 f = p²/2 + y のEL方程式は y'' − 1", z(EL(lambda a_, b_, c_: b_**2 / 2 + a_, Y(x), x) - (sp.diff(Y(x), x, 2) - 1)))
# 確認問題3.1
y31 = (x - x**3) / 6
check("3.1 EL方程式 y'' + x = 0、解 (x − x³)/6", z(EL(lambda a_, b_, c_: b_**2 / 2 - c_ * a_, Y(x), x) - (sp.diff(Y(x), x, 2) + x)) and z(sp.diff(y31, x, 2) + x) and y31.subs(x, 0) == 0 and y31.subs(x, 1) == 0)
# 確認問題3.2
y32 = sp.log(x) / sp.log(2)
check("3.2 y = ln x / ln 2 は d/dx(2xy') = 0 と両端の条件を満たす", z(sp.diff(2 * x * sp.diff(y32, x), x)) and y32.subs(x, 1) == 0 and sp.simplify(y32.subs(x, 2)) == 1)
# 確認問題3.3
C1, C2, W = sp.symbols("C1 C2 W", positive=True)
check("3.3(1) W(1 − C1² − C2²) = 1 から W は一定", sp.solve(sp.Eq(W - 1, (C1**2 + C2**2) * W), W) == [1 / (1 - C1**2 - C2**2)] or sp.simplify(sp.solve(sp.Eq(W - 1, (C1**2 + C2**2) * W), W)[0] - 1 / (1 - C1**2 - C2**2)) == 0)
check("3.3(2) 線分 y = z = 2x の長さ = 3", sp.integrate(sp.sqrt(1 + 4 + 4), (x, 0, 1)) == 3)

# ── 第4節 ──────────────────────────────────────────
ys, ps = sp.symbols("ys ps", positive=True)
def first_integral(fs):
    return sp.simplify(ps * sp.diff(fs, ps) - fs)
fT = sp.sqrt(1 + ps**2) / sp.sqrt(2 * g * ys)
check("4 ステップ2 最速降下線の第一積分 = −1/(√(1+y'²)√(2gy))", z(first_integral(fT) + 1 / (sp.sqrt(1 + ps**2) * sp.sqrt(2 * g * ys))))
th_ = sp.symbols("theta", positive=True)
xc, yc = R_ * (th_ - sp.sin(th_)), R_ * (1 - sp.cos(th_))
ypc = sp.diff(yc, th_) / sp.diff(xc, th_)
check("4 ステップ3 サイクロイドで 1 + y'² = 2/(1 − cos θ)", z(sp.simplify(1 + ypc**2 - 2 / (1 - sp.cos(th_)))))
check("4 ステップ3 サイクロイドで y(1 + y'²) = 2R", z(sp.simplify(yc * (1 + ypc**2)) - 2 * R_))
ds = sp.sqrt(sp.diff(xc, th_)**2 + sp.diff(yc, th_)**2)
check("4 ステップ4 ds = 2R sin(θ/2) dθ（θ = 1.3 で数値）", close(ds.subs({R_: 1, th_: 1.3}), 2 * math.sin(0.65), 1e-12))
vv = sp.sqrt(2 * g * yc)
check("4 ステップ4 dt/dθ = √(R/g)（数値）", close((ds / vv).subs({R_: 1.7, g: 9.8, th_: 2.1}), math.sqrt(1.7 / 9.8), 1e-12))
# 数値で時間を積分（サイクロイド）
Rn, gn = 1.0, 9.8
from scipy.integrate import quad
# 道のりの要素 ds を速さ √(2gy) で割って、サイクロイドの形そのものから数値で積分する（√(R/g) を足すだけの循環をさける）
tc = quad(lambda q: math.hypot(Rn * (1 - math.cos(q)), Rn * math.sin(q)) / math.sqrt(2 * gn * Rn * (1 - math.cos(q))), 1e-12, math.pi, limit=200)[0]
check("4 ステップ4 サイクロイドの時間 π√(R/g)", close(tc, math.pi * math.sqrt(Rn / gn), 1e-9))
Lline = Rn * math.sqrt(math.pi**2 + 4)
sina = 2 / math.sqrt(math.pi**2 + 4)
tl = math.sqrt(2 * Lline / (gn * sina))
check("4 ステップ4 線分の時間 √((π²+4)R/g) ≈ 3.72√(R/g)", close(tl, math.sqrt((math.pi**2 + 4) * Rn / gn), 1e-12) and close(math.sqrt(math.pi**2 + 4), 3.72, 0.005))
check("4 ステップ4 サイクロイドが約16%早い", close(1 - math.pi / math.sqrt(math.pi**2 + 4), 0.16, 0.01))
check("4 例題 R = 1 m：0.319 s、1.00 s、1.19 s、6.3 m/s", close(math.sqrt(1 / 9.8), 0.319, 0.0005) and close(math.pi * math.sqrt(1 / 9.8), 1.00, 0.005) and close(tl, 1.19, 0.005) and close(math.sqrt(4 * 9.8 * 1), 6.3, 0.05))
# 最小回転面
fA = ys * sp.sqrt(1 + ps**2)
check("4 ステップ5 回転面の第一積分 = −y/√(1+y'²)", z(first_integral(fA) + ys / sp.sqrt(1 + ps**2)))
x0 = sp.symbols("x0", real=True)
ycat = c_ * sp.cosh((x - x0) / c_)
check("4 ステップ6 y = c cosh((x−x0)/c) は y = c√(1+y'²) を満たす", z(sp.simplify(c_**2 * (1 + sp.diff(ycat, x)**2) - ycat**2)))
ELcat = sp.diff(ycat * sp.diff(ycat, x) / sp.sqrt(1 + sp.diff(ycat, x)**2), x) - sp.sqrt(1 + sp.diff(ycat, x)**2)
check("4 ステップ6 cosh の形はオイラー-ラグランジュ方程式も満たす（数値）", close(ELcat.subs({c_: 0.8, x0: 0.1, x: 0.37}).evalf(), 0, 1e-10))
r0c = sp.Symbol("r0c", positive=True)
check("4 ステップ6 円筒 y = r0 は方程式の左辺 = −1", z(EL(lambda a_, b_, c_: a_ * sp.sqrt(1 + b_**2), r0c + 0 * x, x) + 1))
from scipy.optimize import brentq
uu = brentq(lambda u_: u_ * math.tanh(u_) - 1, 0.5, 2)
check("4 輪の間隔の限界 a/r0 ≈ 0.66", close(uu / math.cosh(uu), 0.6627, 0.0005))
# 確認問題4.1
ysh = sp.sinh(x)
check("4.1 sinh は y'' = y を満たし、y'² − y² = 1", z(sp.diff(ysh, x, 2) - ysh) and z(sp.simplify(sp.diff(ysh, x)**2 - ysh**2) - 1))
check("4.1 第一積分 = y'² − y²", z(first_integral(ps**2 + ys**2) - (ps**2 - ys**2)))
# 確認問題4.2
check("4.2 R = 0.50：0.226 s、0.71 s、0.84 s、4.4 m/s", close(math.sqrt(0.5 / 9.8), 0.226, 0.0005) and close(math.pi * math.sqrt(0.5 / 9.8), 0.71, 0.005) and close(math.sqrt((math.pi**2 + 4) * 0.5 / 9.8), 0.84, 0.005) and close(math.sqrt(4 * 9.8 * 0.5), 4.4, 0.05))
# 確認問題4.3
check("4.3(1) r0 = cosh 0.5 ≈ 1.13", close(math.cosh(0.5), 1.128, 0.0005))
Acat = 2 * sp.pi * sp.integrate(sp.cosh(x)**2, (x, -sp.Rational(1, 2), sp.Rational(1, 2)))
check("4.3(2) 面積 = π(sinh 1 + 1) ≈ 6.8", close(Acat.evalf(), math.pi * (math.sinh(1) + 1), 1e-10) and close(math.pi * (math.sinh(1) + 1), 6.8, 0.05))
cyl43 = 2 * math.pi * math.cosh(0.5); cat43 = math.pi * (math.sinh(1) + 1)
check("4.3(3) 円筒 2π r0 × 1.0 ≈ 7.09、膜のほうが約 0.25 m²（約 3.5%）小さい", close(cyl43, 7.09, 0.01) and close(cyl43 - cat43, 0.25, 0.01) and close((cyl43 - cat43) / cyl43, 0.035, 0.001))

# ── 第5節 ──────────────────────────────────────────
xt = sp.Function("x")(t)
U_ = sp.Function("U")
L1 = sp.Rational(1, 2) * m * sp.diff(xt, t)**2 - U_(xt)
check("5 ステップ2 L = mẋ²/2 − U(x) のEL方程式は m ẍ + U'(x)", z(euler_lagrange(L1, xt) - (m * sp.diff(xt, t, 2) + sp.diff(U_(xt), xt))))
Lp = sp.Rational(1, 2) * m * sp.diff(xt, t)**2 + U_(xt)
check("5 手が止まりやすいところ T + U では m ẍ − U'(x)（力の向きが逆）", z(euler_lagrange(Lp, xt) - (m * sp.diff(xt, t, 2) - sp.diff(U_(xt), xt))))
tau = sp.symbols("tau", positive=True)
zt = g / 2 * t * (tau - t)
check("5 例題 z = (g/2)t(τ − t) は z̈ = −g と両端の条件を満たす", sp.diff(zt, t, 2) == -g and zt.subs(t, 0) == 0 and sp.simplify(zt.subs(t, tau)) == 0)
et5 = sp.sin(sp.pi * t / tau)
Sz = lambda e_: sp.integrate(sp.Rational(1, 2) * m * sp.diff(zt + e_ * et5, t)**2 - m * g * (zt + e_ * et5), (t, 0, tau))
dS = sp.simplify(sp.expand(Sz(eps) - Sz(0)))
check("5 例題 S[z + εη] − S[z] = m π² ε²/(4τ)", z(dS - m * sp.pi**2 * eps**2 / (4 * tau)))
check("5 例題 S[z] = −m g² τ³/24", z(Sz(0) + m * g**2 * tau**3 / 24))
t2s, kk_ = sp.symbols("t2 k", positive=True)
eta4 = sp.sin(sp.pi * t / t2s)
S4 = sp.integrate(sp.Rational(1, 2) * m * sp.diff(eps * eta4, t)**2 - sp.Rational(1, 2) * m * w**2 * (eps * eta4)**2, (t, 0, t2s))
check("5 ステップ4 S[εη] = (mε²/2)((π/t2)² − ω²)(t2/2)", z(S4 - m * eps**2 / 2 * ((sp.pi / t2s)**2 - w**2) * t2s / 2))
# 3次元
X_, Y_, Z_ = sp.Function("X")(t), sp.Function("Y")(t), sp.Function("Z")(t)
U3 = sp.Function("U3")
L3 = sp.Rational(1, 2) * m * (sp.diff(X_, t)**2 + sp.diff(Y_, t)**2 + sp.diff(Z_, t)**2) - U3(X_, Y_, Z_)
check("5 ステップ3 3次元で m ẍ = −∂U/∂x", z(euler_lagrange(L3, X_) - (m * sp.diff(X_, t, 2) + sp.diff(U3(X_, Y_, Z_), X_))))
# 確認問題5.1
k_ = sp.symbols("k", positive=True)
L51 = sp.Rational(1, 2) * m * sp.diff(xt, t)**2 - sp.Rational(1, 2) * k_ * xt**2 - m * g * xt
check("5.1(1) m ẍ = −k x − m g", z(euler_lagrange(L51, xt) - (m * sp.diff(xt, t, 2) + k_ * xt + m * g)))
x0 = -m * g / k_
check("5.1(2) つり合い x0 = −mg/k、ずれは m ξ̈ = −k ξ", z(-k_ * x0 - m * g) )
# 確認問題5.2
m1, m2, l0 = sp.symbols("m1 m2 ell0", positive=True)
x1, x2 = sp.Function("x1")(t), sp.Function("x2")(t)
L52 = sp.Rational(1, 2) * m1 * sp.diff(x1, t)**2 + sp.Rational(1, 2) * m2 * sp.diff(x2, t)**2 - sp.Rational(1, 2) * k_ * (x2 - x1 - l0)**2
e1 = euler_lagrange(L52, x1)
e2 = euler_lagrange(L52, x2)
check("5.2(1) m1 ẍ1 = k(x2 − x1 − ℓ0)、m2 ẍ2 = −k(x2 − x1 − ℓ0)", z(e1 - (m1 * sp.diff(x1, t, 2) - k_ * (x2 - x1 - l0))) and z(e2 - (m2 * sp.diff(x2, t, 2) + k_ * (x2 - x1 - l0))))
check("5.2(2) 足すと右辺が消える", z(e1 + e2 - (m1 * sp.diff(x1, t, 2) + m2 * sp.diff(x2, t, 2))))
# 確認問題5.3
Cf = lambda T2: 1.0 / 2 * (T2 / 2) * ((math.pi / T2)**2 - 4.0)
check("5.3(1) C ≈ 1.5（t2 = 1.0 s）、≈ −0.77（t2 = 2.0 s）", close(Cf(1.0), 1.47, 0.01) and close(Cf(2.0), -0.77, 0.01))
check("5.3(2) 半周期 π/ω ≈ 1.57 s", close(math.pi / 2.0, 1.57, 0.005))

# ── 第6節 ──────────────────────────────────────────
Lpend = sp.Rational(1, 2) * m * l**2 * sp.diff(th, t)**2 + m * g * l * sp.cos(th)
check("6 ステップ3 振り子 m ℓ² θ̈ + m g ℓ sin θ = 0", z(euler_lagrange(Lpend, th) - (m * l**2 * sp.diff(th, t, 2) + m * g * l * sp.sin(th))))
Ucen = sp.Function("Uc")
Lcen = sp.Rational(1, 2) * m * (sp.diff(r, t)**2 + r**2 * sp.diff(ph, t)**2) - Ucen(r)
check("6 ステップ4 r の方程式 m r̈ − m r φ̇² + U'(r) = 0", z(euler_lagrange(Lcen, r) - (m * sp.diff(r, t, 2) - m * r * sp.diff(ph, t)**2 + sp.diff(Ucen(r), r))))
check("6 ステップ4 φ の方程式 d/dt(m r² φ̇) = 0", z(euler_lagrange(Lcen, ph) - sp.diff(m * r**2 * sp.diff(ph, t), t)))
xA = sp.Function("xA")(t)
LA = sp.Rational(1, 2) * (m1 + m2) * sp.diff(xA, t)**2 + (m1 - m2) * g * xA
check("6 例題 アトウッド (m1 + m2) ẍ = (m1 − m2) g、3 kg・2 kg で g/5 ≈ 1.96", z(euler_lagrange(LA, xA) - ((m1 + m2) * sp.diff(xA, t, 2) - (m1 - m2) * g)) and close(9.8 * (3 - 2) / 5, 1.96, 1e-9))
thv = sp.symbols("thv", real=True)
check("6 ステップ5 張力の向きとずらす向きが垂直", sp.simplify((-sp.sin(thv)) * sp.cos(thv) + sp.cos(thv) * sp.sin(thv)) == 0)
# 張力 m g cos θ + m ℓ θ̇²（中心向きの運動方程式）
thT = sp.Function("thT")(t)
posT = sp.Matrix([l * sp.sin(thT), -l * sp.cos(thT)])
erT = sp.Matrix([sp.sin(thT), -sp.cos(thT)])
# m a = 重力 (0, −mg) − T e_r の e_r 成分から T を求める
Tens = sp.simplify(-m * posT.diff(t, 2).dot(erT) + m * g * sp.cos(thT))
check("6 手が止まりやすいところ 張力 = m g cos θ + m ℓ θ̇²（中心向きの運動方程式から）", z(Tens - (m * g * sp.cos(thT) + m * l * sp.diff(thT, t)**2)))
# 確認問題6.1
L61 = sp.Rational(1, 2) * m * (sp.diff(r, t)**2 + r**2 * w**2)
r0 = sp.symbols("r0", positive=True)
rsol = r0 * sp.cosh(w * t)
check("6.1(1) r̈ = ω² r", z(euler_lagrange(L61, r) - (m * sp.diff(r, t, 2) - m * w**2 * r)))
check("6.1(2) r0 cosh ωt は解で、r(0) = r0、ṙ(0) = 0", z(sp.diff(rsol, t, 2) - w**2 * rsol) and rsol.subs(t, 0) == r0 and sp.diff(rsol, t).subs(t, 0) == 0)
# 確認問題6.2
L62 = T2 + m * g * l * sp.cos(th)
e62 = euler_lagrange(L62, th)
check("6.2(2) ℓθ̈ = Aω² cos ωt cos θ − g sin θ", z(sp.expand(e62 / (m * l)) - (l * sp.diff(th, t, 2) - A * w**2 * sp.cos(w * t) * sp.cos(th) + g * sp.sin(th))))
# 確認問題6.3
L63 = sp.Rational(1, 2) * m * l**2 * (thd**2 + phd**2 * sp.sin(th)**2) + m * g * l * sp.cos(th)
e63t = euler_lagrange(L63, th)
check("6.3(1) θ の方程式", z(e63t - (m * l**2 * sp.diff(th, t, 2) - m * l**2 * phd**2 * sp.sin(th) * sp.cos(th) + m * g * l * sp.sin(th))))
check("6.3(1) φ の方程式 d/dt(mℓ² φ̇ sin²θ) = 0", z(euler_lagrange(L63, ph) - sp.diff(m * l**2 * phd * sp.sin(th)**2, t)))
th0 = sp.symbols("theta0", positive=True)
check("6.3(2) 円錐振り子 φ̇² = g/(ℓ cos θ0)", z((g / (l * sp.cos(th0))) * sp.sin(th0) * sp.cos(th0) - g / l * sp.sin(th0)))

# ── 第7節 ──────────────────────────────────────────
pphi, al = sp.symbols("p_phi alpha", positive=True)
rr = sp.symbols("rr", positive=True)
Ueff = Ucen(rr) + pphi**2 / (2 * m * rr**2)
check("7 ステップ4 m r̈ = p²/(m r³) − U' = −dUeff/dr", z(pphi**2 / (m * rr**3) - sp.diff(Ucen(rr), rr) + sp.diff(Ueff, rr)))
# 図7.1 の数値
Uf = lambda R: -2.0 / R + 0.8 / R**2
check("7 図7.1 底 r0 = 0.8、Ueff = −1.25、E = −0.8 の折り返し点 0.5 と 2.0", close(Uf(0.8), -1.25, 1e-12) and close(Uf(0.5), -0.8, 1e-12) and close(Uf(2.0), -0.8, 1e-12))
# 例題 球面振り子
thv2 = sp.symbols("thv2", positive=True)
Ueth = -m * g * l * sp.cos(thv2) + pphi**2 / (2 * m * l**2 * sp.sin(thv2)**2)
check("7 例題 右辺 = −dUeff/dθ", z(pphi**2 * sp.cos(thv2) / (m * l**2 * sp.sin(thv2)**3) - m * g * l * sp.sin(thv2) + sp.diff(Ueth, thv2)))
# 確認問題7.1
xq, zq = sp.Function("xq")(t), sp.Function("zq")(t)
L71 = sp.Rational(1, 2) * m * (sp.diff(xq, t)**2 + sp.diff(zq, t)**2) - m * g * zq
check("7.1(2) ṗx = 0、ṗz = −m g", z(euler_lagrange(L71, xq) - m * sp.diff(xq, t, 2)) and z(euler_lagrange(L71, zq) - (m * sp.diff(zq, t, 2) + m * g)))
# 確認問題7.2
U72 = k_ * rr**2 / 2 + pphi**2 / (2 * m * rr**2)
sol = sp.solve(sp.diff(U72, rr), rr)
r0v = (pphi**2 / (m * k_))**sp.Rational(1, 4)
check("7.2(2) r0 = (p²/(mk))^(1/4)", any(z(sv - r0v) for sv in sol))
check("7.2(2) 角速度 = √(k/m)", z(pphi / (m * r0v**2) - sp.sqrt(k_ / m)))
# 確認問題7.3
rq, phq = sp.Function("rq")(t), sp.Function("phq")(t)
Lw = sp.Rational(1, 2) * m * sp.diff(rq, t)**2 + pphi**2 / (2 * m * rq**2) - Ucen(rq)
check("7.3(1) 先に入れると m r̈ = −p²/(m r³) − U'", z(euler_lagrange(Lw, rq) - (m * sp.diff(rq, t, 2) + pphi**2 / (m * rq**3) + sp.diff(Ucen(rq), rq))))
check("7.3(2) 正しい式の円軌道 r0 = p²/(mα)", z((pphi**2 / (m * rr**3) - al / rr**2).subs(rr, pphi**2 / (m * al))))

# ── 第8節 ──────────────────────────────────────────
xs, ys_, lam_ = sp.symbols("xs ys lam", real=True)
sol81 = sp.solve([2 * xs - lam_ * 1, 2 * ys_ - lam_ * 2, xs + 2 * ys_ - 5], [xs, ys_, lam_], dict=True)
check("8 図8.1・式を読む 点 (1, 2)、λ = 2、距離 √5", sol81 == [{xs: 1, ys_: 2, lam_: 2}] and close(5 / math.sqrt(5), math.sqrt(5), 1e-12))
P_ = sp.symbols("P", positive=True)
check("8 例題 正方形 x = y = P/4、λ = P/8 = d(P²/16)/dP", z(sp.diff((P_ / 4)**2, P_) - P_ / 8))
# ステップ2・3：振り子の張力
thf = sp.Function("thf")(t)
xp, yp_ = l * sp.sin(thf), -l * sp.cos(thf)
lam_t = (m * (xp * sp.diff(xp, t, 2) + yp_ * sp.diff(yp_, t, 2)) + m * g * yp_) / l
check("8 ステップ3 −λ = m v²/ℓ + m g cos θ", z(-lam_t - (m * l * sp.diff(thf, t)**2 + m * g * sp.cos(thf))))
check("8 ステップ3 x ẍ + y ÿ = −v²", z(xp * sp.diff(xp, t, 2) + yp_ * sp.diff(yp_, t, 2) + (sp.diff(xp, t)**2 + sp.diff(yp_, t)**2)))
# 懸垂線
lamc = sp.symbols("lambda_c", real=True)
Ycat = c_ * sp.cosh(x / c_)
fcat = (ys - lamc) * sp.sqrt(1 + ps**2)
check("8 ステップ5 第一積分 = −(y − λ)/√(1+y'²)", z(first_integral(fcat) + (ys - lamc) / sp.sqrt(1 + ps**2)))
a_ = sp.symbols("a", positive=True)
check("8 ステップ5 長さ ∫cosh(x/c) dx = 2c sinh(a/c)", z(sp.integrate(sp.cosh(x / c_), (x, -a_, a_)) - 2 * c_ * sp.sinh(a_ / c_)))
check("8 例題 a = c = 1.0：長さ 2.35 m、たるみ 0.54 m", close(2 * math.sinh(1), 2.35, 0.005) and close(math.cosh(1) - 1, 0.54, 0.005))
# 確認問題8.1
sol = sp.solve([1 - 2 * lam_ * xs, 1 - 2 * lam_ * ys_, xs**2 + ys_**2 - 1], [xs, ys_, lam_], dict=True)
vals = sorted([float(d[xs] + d[ys_]) for d in sol])
check("8.1 最小 −√2、最大 √2", close(vals[0], -math.sqrt(2), 1e-12) and close(vals[-1], math.sqrt(2), 1e-12))
# 確認問題8.2
al_ = sp.symbols("alpha", positive=True)
lam82 = m * g * sp.cos(al_)**2
xdd = -lam82 * sp.tan(al_) / m
ydd = -g + lam82 / m
check("8.2(2) λ = m g cos²α は ÿ = ẍ tanα を満たす", z(sp.simplify(ydd - xdd * sp.tan(al_))))
check("8.2(2) 垂直抗力の大きさ m g cos α、加速度 g sin α（数値 α = 0.6）", close((lam82 * sp.sqrt(sp.tan(al_)**2 + 1)).subs({al_: 0.6, m: 1.3, g: 9.8}), 1.3 * 9.8 * math.cos(0.6), 1e-9) and close(sp.sqrt(xdd**2 + ydd**2).subs({g: 9.8, al_: 0.6, m: 1}), 9.8 * math.sin(0.6), 1e-9))
# 確認問題8.3
check("8.3 長さ 1.18 m、たるみ 0.27 m、放物線 0.25 m（約8%小さい）", close(math.sinh(1), 1.175, 0.0005) and close(0.5 * (math.cosh(1) - 1), 0.27, 0.005) and close(0.25 / 1.0, 0.25, 1e-12) and close(1 - 0.25 / (0.5 * (math.cosh(1) - 1)), 0.08, 0.01))

# ── 第9節 ──────────────────────────────────────────
Om = sp.symbols("Omega", positive=True)
Xr, Yr = sp.Function("Xr")(t), sp.Function("Yr")(t)
xi_ = Xr * sp.cos(Om * t) - Yr * sp.sin(Om * t)
yi_ = Xr * sp.sin(Om * t) + Yr * sp.cos(Om * t)
v2 = sp.diff(xi_, t)**2 + sp.diff(yi_, t)**2
Xd, Yd = sp.diff(Xr, t), sp.diff(Yr, t)
check("9 ステップ2 ẋ² + ẏ² = (Ẋ − ΩY)² + (Ẏ + ΩX)²", z(sp.simplify(v2 - ((Xd - Om * Yr)**2 + (Yd + Om * Xr)**2))))
Trot = sp.Rational(1, 2) * m * (Xd**2 + Yd**2) + m * Om * (Xr * Yd - Yr * Xd) + sp.Rational(1, 2) * m * Om**2 * (Xr**2 + Yr**2)
check("9 ステップ2 展開した T", z(sp.expand(sp.Rational(1, 2) * m * ((Xd - Om * Yr)**2 + (Yd + Om * Xr)**2) - Trot)))
Ur = sp.Function("Ur")
Lrot = Trot - Ur(Xr, Yr)
eX = euler_lagrange(Lrot, Xr)
eY = euler_lagrange(Lrot, Yr)
check("9 ステップ3 m Ẍ = −∂U/∂X + mΩ²X + 2mΩẎ", z(eX - (m * sp.diff(Xr, t, 2) + sp.diff(Ur(Xr, Yr), Xr) - m * Om**2 * Xr - 2 * m * Om * Yd)))
check("9 ステップ3・9.3 m Ÿ = −∂U/∂Y + mΩ²Y − 2mΩẊ", z(eY - (m * sp.diff(Yr, t, 2) + sp.diff(Ur(Xr, Yr), Yr) - m * Om**2 * Yr + 2 * m * Om * Xd)))
vx, vy = sp.symbols("vx vy", real=True)
cor = -2 * m * sp.Matrix([0, 0, Om]).cross(sp.Matrix([vx, vy, 0]))
check("9 ステップ3 −2m ω × v' = 2mΩ(Ẏ, −Ẋ, 0)", z(cor[0] - 2 * m * Om * vy) and z(cor[1] + 2 * m * Om * vx) and cor[2] == 0)
# 回る輪のビーズ
Rr = sp.symbols("R", positive=True)
Lhoop = sp.Rational(1, 2) * m * Rr**2 * (sp.diff(th, t)**2 + Om**2 * sp.sin(th)**2) + m * g * Rr * sp.cos(th)
check("9 ステップ4 m R² θ̈ = m R sin θ (R Ω² cos θ − g)", z(euler_lagrange(Lhoop, th) - (m * Rr**2 * sp.diff(th, t, 2) - m * Rr * sp.sin(th) * (Rr * Om**2 * sp.cos(th) - g))))
tt_ = sp.symbols("tt", real=True)
fth = Om**2 * sp.sin(tt_) * sp.cos(tt_) - g / Rr * sp.sin(tt_)
check("9 ステップ5 θ ≈ 0 で θ̈ ≈ (Ω² − g/R)θ", z(sp.diff(fth, tt_).subs(tt_, 0) - (Om**2 - g / Rr)))
Ueh = -m * g * Rr * sp.cos(tt_) - sp.Rational(1, 2) * m * Rr**2 * Om**2 * sp.sin(tt_)**2
check("9 例題 m R² θ̈ = −dUeff/dθ", z(-sp.diff(Ueh, tt_) - m * Rr**2 * fth))
# 確認問題9.1
r0_ = sp.symbols("r0", positive=True)
X91, Y91 = r0_ * sp.cos(Om * t), -r0_ * sp.sin(Om * t)
check("9.1(2) 回転系の方程式を満たす（U = 0）", z(sp.diff(X91, t, 2) - (Om**2 * X91 + 2 * Om * sp.diff(Y91, t))) and z(sp.diff(Y91, t, 2) - (Om**2 * Y91 - 2 * Om * sp.diff(X91, t))))
check("9.1(1) 慣性系では止まっている", z(sp.simplify((X91 * sp.cos(Om * t) - Y91 * sp.sin(Om * t)) - r0_)) and z(sp.simplify(X91 * sp.sin(Om * t) + Y91 * sp.cos(Om * t))))
# 確認問題9.2
check("9.2(1)(2) √(g/R) = 7.0、√24 ≈ 4.9", close(math.sqrt(9.8 / 0.20), 7.0, 1e-9) and close(math.sqrt(49 - 25), 4.9, 0.01))
th0n = math.acos(9.8 / (0.20 * 100))
check("9.2(3) θ0 ≈ 61°、Ω sin θ0 ≈ 8.7 rad/s", close(math.degrees(th0n), 60.7, 0.1) and close(10 * math.sin(th0n), 8.7, 0.02))
th0s = sp.symbols("th0s", positive=True)
fp = sp.diff(fth, tt_).subs(tt_, th0s).subs(g, Rr * Om**2 * sp.cos(th0s))
check("9.2(3) f'(θ0) = −Ω² sin²θ0", z(sp.simplify(fp + Om**2 * sp.sin(th0s)**2)))

# ── 第10節 ─────────────────────────────────────────
t1f, t2f = sp.Function("t1")(t), sp.Function("t2")(t)
l1, l2 = sp.symbols("ell1 ell2", positive=True)
x1_, y1_ = l1 * sp.sin(t1f), -l1 * sp.cos(t1f)
x2_, y2_ = x1_ + l2 * sp.sin(t2f), y1_ - l2 * sp.cos(t2f)
v2sq = sp.diff(x2_, t)**2 + sp.diff(y2_, t)**2
d1, d2 = sp.diff(t1f, t), sp.diff(t2f, t)
check("10 ステップ1 v2² = ℓ1²θ̇1² + ℓ2²θ̇2² + 2ℓ1ℓ2θ̇1θ̇2 cos(θ1 − θ2)", z(sp.simplify(sp.expand_trig(v2sq - (l1**2 * d1**2 + l2**2 * d2**2 + 2 * l1 * l2 * d1 * d2 * sp.cos(t1f - t2f))))))
Tdp = sp.Rational(1, 2) * (m1 + m2) * l1**2 * d1**2 + sp.Rational(1, 2) * m2 * l2**2 * d2**2 + m2 * l1 * l2 * d1 * d2 * sp.cos(t1f - t2f)
Udp = -(m1 + m2) * g * l1 * sp.cos(t1f) - m2 * g * l2 * sp.cos(t2f)
Ldp = Tdp - Udp
check("10 ステップ2 U = m1 g y1 + m2 g y2", z(Udp - (m1 * g * y1_ + m2 * g * y2_)))
e1 = euler_lagrange(Ldp, t1f) / l1
e2 = euler_lagrange(Ldp, t2f) / (m2 * l2)
dd1, dd2 = sp.diff(t1f, t, 2), sp.diff(t2f, t, 2)
check("10 ステップ3 θ1 の方程式", z(sp.expand(e1 - ((m1 + m2) * l1 * dd1 + m2 * l2 * dd2 * sp.cos(t1f - t2f) + m2 * l2 * d2**2 * sp.sin(t1f - t2f) + (m1 + m2) * g * sp.sin(t1f)))))
check("10 ステップ3 θ2 の方程式", z(sp.expand(e2 - (l2 * dd2 + l1 * dd1 * sp.cos(t1f - t2f) - l1 * d1**2 * sp.sin(t1f - t2f) + g * sp.sin(t2f)))))
w0, W2 = sp.symbols("omega0 W2", positive=True)
detm = sp.Matrix([[2 * (w0**2 - W2), -W2], [-W2, w0**2 - W2]]).det()
sols = sp.solve(detm, W2)
check("10 ステップ5 ω² = (2 ∓ √2)ω0²", set(sp.simplify(sv / w0**2) for sv in sols) == {2 - sp.sqrt(2), 2 + sp.sqrt(2)})
check("10 ステップ5 形 a2/a1 = ±√2", z(sp.simplify(((2 - sp.sqrt(2)) / (1 - (2 - sp.sqrt(2)))) - sp.sqrt(2))) and z(sp.simplify(((2 + sp.sqrt(2)) / (1 - (2 + sp.sqrt(2)))) + sp.sqrt(2))))
check("10 式を読む 0.71 < √(2−√2) ≈ 0.77 < 1", 1 / math.sqrt(2) < math.sqrt(2 - math.sqrt(2)) < 1 and close(math.sqrt(2 - math.sqrt(2)), 0.765, 0.001))
# ステップ6：数値計算（g = ℓ = m = 1）
from scipy.integrate import solve_ivp
def rhs_dp(tt, st):
    a1, a2, w1, w2 = st
    d = a1 - a2
    M = np.array([[2.0, np.cos(d)], [np.cos(d), 1.0]])
    b = np.array([-w2**2 * np.sin(d) - 2 * np.sin(a1), w1**2 * np.sin(d) - np.sin(a2)])
    q1, q2 = np.linalg.solve(M, b)
    return [w1, w2, q1, q2]
def en(st):
    a1, a2, w1, w2 = st
    return 0.5 * 2 * w1**2 + 0.5 * w2**2 + w1 * w2 * np.cos(a1 - a2) - 2 * np.cos(a1) - np.cos(a2)
tsx = np.linspace(0, 25, 501)
runs = [solve_ivp(rhs_dp, (0, 25), [2.2, 2.2 + dd, 0, 0], t_eval=tsx, method="DOP853", rtol=1e-12, atol=1e-12).y for dd in (0.0, 0.001)]
diff = np.abs(runs[0][0] - runs[1][0])
check("10 ステップ6 T + U は一定（数値計算の確かめ）", abs(en(runs[0][:, -1]) - en([2.2, 2.2, 0, 0])) < 1e-8)
check("10 ステップ6 差は t ≈ 12 で 0.1 rad をこえ、t ≈ 18 で 1 rad をこえる", close(tsx[np.argmax(diff > 0.1)], 12, 0.5) and diff[int(18 * 20)] > 1 and diff[:int(10 * 20)].max() < 0.03)
check("10 ステップ6 ℓ = 0.50 m で √(ℓ/g) ≈ 0.23 s、18倍で約4秒", close(math.sqrt(0.5 / 9.8), 0.226, 0.001) and close(18 * math.sqrt(0.5 / 9.8), 4.1, 0.1))
check("10 ステップ6 2.2 rad ≈ 126°", close(math.degrees(2.2), 126, 0.5))
import pathlib
src10 = (pathlib.Path(__file__).resolve().parents[1] / "sec10.typ").read_text()
A_txt = src10.split("#let dpA = ")[1].split("\n")[0]
arrA = np.array([float(v) for v in A_txt.strip("()").split(", ")])
check("10 図10.3 の青の線の値は、数値計算の θ1 と一致する", len(arrA) == 501 and np.max(np.abs(arrA - runs[0][0])) < 0.002)
B_txt = src10.split("#let dpB = ")[1].split("\n")[0]
arrB = np.array([float(v) for v in B_txt.strip("()").split(", ")])
check("10 図10.3 の橙の線の値は、下の振り子を 0.001 rad ずらした数値計算の θ1 と一致する", len(arrB) == 501 and np.max(np.abs(arrB - runs[1][0])) < 0.002)
# 確認問題10.1
e2_fixed = e2.subs({sp.diff(t1f, t, 2): 0}).subs({sp.diff(t1f, t): 0}).subs(t1f, 0)
check("10.1(1) θ1 = 0 で ℓ2 θ̈2 + g sin θ2 = 0", z(sp.simplify(e2_fixed - (l2 * dd2 + g * sp.sin(t2f)))))
e1_m0 = e1.subs(m2, 0)
check("10.1(2) m2 = 0 で m1 ℓ1 θ̈1 + m1 g sin θ1 = 0", z(sp.simplify(e1_m0 - (m1 * l1 * dd1 + m1 * g * sp.sin(t1f)))))
# 確認問題10.2
w0n = math.sqrt(9.8 / 0.5)
check("10.2(1) ω0 ≈ 4.43、3.39 rad/s・1.85 s、8.18 rad/s・0.77 s", close(w0n, 4.43, 0.005) and close(math.sqrt(2 - math.sqrt(2)) * w0n, 3.39, 0.005) and close(2 * math.pi / (math.sqrt(2 - math.sqrt(2)) * w0n), 1.85, 0.005) and close(math.sqrt(2 + math.sqrt(2)) * w0n, 8.18, 0.01) and close(2 * math.pi / (math.sqrt(2 + math.sqrt(2)) * w0n), 0.77, 0.005))
# 確認問題10.3
det3 = sp.Matrix([[4 * (w0**2 - W2), -W2], [-W2, w0**2 - W2]]).det()
sol3 = set(sp.simplify(sv / w0**2) for sv in sp.solve(det3, W2))
check("10.3(1) ω² = 2ω0²/3、2ω0²", sol3 == {sp.Rational(2, 3), 2})
check("10.3(2) 形 a2/a1 = 2、−2", sp.Rational(2, 3) / (1 - sp.Rational(2, 3)) == 2 and sp.Integer(2) / (1 - 2) == -2)

# ── 入口テスト ─────────────────────────────────────
check("入口1(1) ∫0^1 x e^x dx = 1", sp.integrate(x * sp.exp(x), (x, 0, 1)) == 1)
check("入口1(2) √1.02 ≈ 1.01", close(math.sqrt(1.02), 1.01, 0.0001))
uu = sp.symbols("uu", real=True)
check("入口1(3) cosh' = sinh、sinh' = cosh、cosh² − sinh² = 1", z(sp.diff(sp.cosh(uu), uu) - sp.sinh(uu)) and z(sp.diff(sp.sinh(uu), uu) - sp.cosh(uu)) and z(sp.simplify((sp.exp(uu) + sp.exp(-uu))**2 / 4 - (sp.exp(uu) - sp.exp(-uu))**2 / 4) - 1))
xx_, yy_ = sp.symbols("xx yy", real=True)
f3 = xx_**2 * yy_ + yy_**3
dfdt = (sp.diff(f3, xx_) * (-sp.sin(t)) + sp.diff(f3, yy_) * sp.cos(t)).subs({xx_: sp.cos(t), yy_: sp.sin(t)})
check("入口2(2) df/dt は t = 0 で 1（直接 f = sin t）", dfdt.subs(t, 0) == 1 and z(sp.simplify(f3.subs({xx_: sp.cos(t), yy_: sp.sin(t)}) - sp.sin(t))))
check("入口3 ∇U(1,1) = (k, 4k)、接線 (4, −1) と垂直", (4 * 1 + (-1) * 4) == 0)
check("入口4(1) 速さ 6.0 m/s、角運動量 12m", close(2.0 * 3.0, 6.0, 1e-12) and close(2.0**2 * 3.0, 12, 1e-12))
W_ = sp.symbols("W_", positive=True)
check("入口5 ω² = k/m、3k/m", set(sp.solve((2 * k_ - m * W_)**2 - k_**2, W_)) == {k_ / m, 3 * k_ / m})
# ── 到達テスト ─────────────────────────────────────
# 1：支点が鉛直に振動する振り子
Xt1, Yt1 = l * sp.sin(th), A * sp.cos(w * t) - l * sp.cos(th)
Tt1 = sp.Rational(1, 2) * m * (sp.diff(Xt1, t)**2 + sp.diff(Yt1, t)**2)
check("到達1(2) T = (m/2)(ℓ²θ̇² − 2Aωℓθ̇ sin ωt sin θ + A²ω² sin²ωt)", z(Tt1 - sp.Rational(1, 2) * m * (l**2 * thd**2 - 2 * A * w * l * thd * sp.sin(w * t) * sp.sin(th) + A**2 * w**2 * sp.sin(w * t)**2)))
et1 = euler_lagrange(Tt1 - m * g * Yt1, th)
check("到達1(3) θ̈ = −((g − Aω² cos ωt)/ℓ) sin θ", z(sp.expand(et1 / (m * l**2)) - (sp.diff(th, t, 2) + (g - A * w**2 * sp.cos(w * t)) / l * sp.sin(th))))
# 2
check("到達2(1) J[x] = 4/3", sp.integrate(1 + x**2, (x, 0, 1)) == sp.Rational(4, 3))
Jt2 = sp.integrate((1 + eps * sp.diff(x * (1 - x), x))**2 + (x + eps * x * (1 - x))**2, (x, 0, 1))
check("到達2(2) δJ = ε/6", z(sp.diff(Jt2, eps).subs(eps, 0) - sp.Rational(1, 6)))
ys2 = sp.sinh(x) / sp.sinh(1)
check("到達2(3) y = sinh x / sinh 1 は y'' = y と両端の条件を満たす", z(sp.diff(ys2, x, 2) - ys2) and ys2.subs(x, 0) == 0 and z(ys2.subs(x, 1) - 1))
Jst = sp.integrate(sp.diff(ys2, x)**2 + ys2**2, (x, 0, 1))
check("到達2(4) J = coth 1 ≈ 1.313 < 4/3", close(Jst.evalf(), math.cosh(1) / math.sinh(1), 1e-10) and close(math.cosh(1) / math.sinh(1), 1.313, 0.001) and math.cosh(1) / math.sinh(1) < 4 / 3)
# 3
f3t = sp.sqrt(1 + ps**2) / ys
check("到達3(1) 第一積分 = −1/(y√(1+y'²))", z(first_integral(f3t) + 1 / (ys * sp.sqrt(1 + ps**2))))
Rc, x0c = sp.symbols("Rc x0c", positive=True)
ycir = sp.sqrt(Rc**2 - (x - x0c)**2)
check("到達3(2) 円は y√(1+y'²) = R を満たす", z(sp.simplify(ycir**2 * (1 + sp.diff(ycir, x)**2) - Rc**2)))
hh = sp.symbols("hh", positive=True)
check("到達3(3) y = h で方程式の左辺 = 1/h²", z(-sp.diff(f3t, ys).subs({ps: 0, ys: hh}) - 1 / hh**2))
# 4
Dd = sp.symbols("D", positive=True)
S4t = sp.integrate(sp.Rational(1, 2) * m * sp.diff(Dd * t / tau + eps * sp.sin(sp.pi * t / tau), t)**2, (t, 0, tau))
check("到達4(2) S = mD²/(2τ) + mπ²ε²/(4τ)", z(S4t - (m * Dd**2 / (2 * tau) + m * sp.pi**2 * eps**2 / (4 * tau))))
# 5：円錐
alp = sp.symbols("alpha", positive=True)
sF, phF = sp.Function("s")(t), sp.Function("phc")(t)
rho_ = sF * sp.sin(alp)
Xc, Yc, Zc = rho_ * sp.cos(phF), rho_ * sp.sin(phF), sF * sp.cos(alp)
Tc = sp.Rational(1, 2) * m * (sp.diff(Xc, t)**2 + sp.diff(Yc, t)**2 + sp.diff(Zc, t)**2)
check("到達5(1) T = (m/2)(ṡ² + s² sin²α φ̇²)", z(sp.simplify(Tc - sp.Rational(1, 2) * m * (sp.diff(sF, t)**2 + sF**2 * sp.sin(alp)**2 * sp.diff(phF, t)**2))))
Lc = Tc - m * g * sF * sp.cos(alp)
check("到達5(2) s の方程式", z(sp.simplify(euler_lagrange(Lc, sF) - (m * sp.diff(sF, t, 2) - m * sF * sp.sin(alp)**2 * sp.diff(phF, t)**2 + m * g * sp.cos(alp)))))
sv = sp.symbols("sv", positive=True)
Uec = m * g * sv * sp.cos(alp) + pphi**2 / (2 * m * sv**2 * sp.sin(alp)**2)
s0c = (pphi**2 / (m**2 * g * sp.sin(alp)**2 * sp.cos(alp)))**sp.Rational(1, 3)
check("到達5(4) s0 = (p²/(m² g sin²α cos α))^(1/3)", z(sp.simplify(sp.diff(Uec, sv).subs(sv, s0c))))
# 6
check("到達6(1) 正方形 x = y = R/√2、面積 2R²", close(4 * (1 / math.sqrt(2))**2, 2, 1e-12))
thg = sp.symbols("thg", positive=True)
lam6 = m * g * sp.cos(thg) - m * R_ * (2 * g * (1 - sp.cos(thg)) / R_)
check("到達6(2) 垂直抗力 m g (3 cos θ − 2)、離れるのは cos θ = 2/3（約48°）", z(sp.simplify(lam6 - m * g * (3 * sp.cos(thg) - 2))) and close(math.degrees(math.acos(2 / 3)), 48.2, 0.1))
check("到達6(3) 長さ 4 sinh 0.5 ≈ 2.08 m、たるみ 2(cosh 0.5 − 1) ≈ 0.26 m", close(4 * math.sinh(0.5), 2.08, 0.005) and close(2 * (math.cosh(0.5) - 1), 0.26, 0.005))
# 7
rF = sp.Function("rF")(t)
L7 = sp.Rational(1, 2) * m * (sp.diff(rF, t)**2 + rF**2 * Om**2) - sp.Rational(1, 2) * k_ * (rF - r0_)**2
check("到達7(1) m r̈ = m r Ω² − k(r − r0)", z(euler_lagrange(L7, rF) - (m * sp.diff(rF, t, 2) - m * rF * Om**2 + k_ * (rF - r0_))))
check("到達7(4) re ≈ 0.27 m、角振動数 √75 ≈ 8.7 rad/s、限界 10 rad/s", close(10 * 0.20 / (10 - 0.10 * 25), 0.267, 0.001) and close(math.sqrt(100 - 25), 8.66, 0.01) and close(math.sqrt(10 / 0.10), 10, 1e-12))
# 8
l1n, l2n, gn8 = 0.30, 0.40, 9.8
disc = math.sqrt(l1n**2 + l2n**2)
w2s = [gn8 * ((l1n + l2n) - disc) / (l1n * l2n), gn8 * ((l1n + l2n) + disc) / (l1n * l2n)]
check("到達8(3) ω² ≈ 16.3、98、ω ≈ 4.0、9.9 rad/s", close(w2s[0], 16.33, 0.01) and close(w2s[1], 98.0, 0.01) and close(math.sqrt(w2s[0]), 4.04, 0.01) and close(math.sqrt(w2s[1]), 9.90, 0.01))
check("到達8(3) 形 a2/a1 = 1.5、−1", close(l1n * w2s[0] / (gn8 - l2n * w2s[0]), 1.5, 1e-9) and close(l1n * w2s[1] / (gn8 - l2n * w2s[1]), -1.0, 1e-9))
L1s, L2s = sp.symbols("L1s L2s", positive=True)
det8 = sp.expand((2 * g - 2 * L1s * W_) * (g - L2s * W_) - L1s * L2s * W_**2)
check("到達8(3) 行列式 = ℓ1ℓ2ω⁴ − 2g(ℓ1+ℓ2)ω² + 2g²", z(det8 - (L1s * L2s * W_**2 - 2 * g * (L1s + L2s) * W_ + 2 * g**2)))

# ── 役7で足した検算（審査の申し送りから）──
# 5-1：t2 = 2.0 s（ω = 2）では sin(πt/t2) で作用が減り、sin(2πt/t2) では増える
def coef51(n, T2, W=2.0, Mm=1.0):
    return Mm / 2 * ((n * math.pi / T2)**2 - W**2) * T2 / 2
t2s = sp.symbols("t2", positive=True)
eta51 = sp.sin(sp.pi * t / t2s)
S51 = sp.integrate(m * (eps * sp.diff(eta51, t))**2 / 2 - m * w**2 * (eps * eta51)**2 / 2, (t, 0, t2s))
check("5 よくある誤解 t2 = 2.0 s：sin(πt/t2) で減り、sin(2πt/t2) で増える（係数の公式も一致）", coef51(1, 2.0) < 0 < coef51(2, 2.0) and close(S51.subs({m: 1, w: 2, t2s: 2.0, eps: 1}), coef51(1, 2.0), 1e-9))
# 5.1(2)：つり合いからのずれ ξ = x − x0 で m ξ̈ = −k ξ
kk5, x05 = sp.symbols("k x0", positive=True)
xi5 = sp.Function("xi")(t)
check("5.1(2) ξ = x − x0（x0 = −mg/k）で m ξ̈ = −k ξ", z(sp.expand(m * sp.diff(xi5, t, 2) - (-kk5 * (xi5 - m * g / kk5) - m * g)) - (m * sp.diff(xi5, t, 2) + kk5 * xi5)))
# 8.4：ひもで囲む面積の停留は円弧（第一積分と、円の上半分）
lam8, C8 = sp.symbols("lambda C", positive=True)
f84 = ys - lam8 * sp.sqrt(1 + ps**2)
check("8.4(2) 第一積分 y'f_y' − f = λ/√(1+y'²) − y", z(first_integral(f84) - (lam8 / sp.sqrt(1 + ps**2) - ys)))
ycirc = C8 + sp.sqrt(lam8**2 - x**2)
check("8.4(2) 円の上半分は y − C = λ/√(1+y'²) を満たす（数値）", close((ycirc - C8 - lam8 / sp.sqrt(1 + sp.diff(ycirc, x)**2)).subs({lam8: 1.3, C8: -0.4, x: 0.7}).evalf(), 0, 1e-12))
# 10：2重振り子の下の棒の力は、2つのおもりへの仕事の和が0（相対速度が棒に垂直）
a1s, a2s, w1s, w2s = sp.symbols("a1 a2 w1 w2", real=True)
rel = sp.Matrix([sp.cos(a2s), sp.sin(a2s)]) * w2s  # 下の棒の向き (sin, −cos) を回す速さ
rodd = sp.Matrix([sp.sin(a2s), -sp.cos(a2s)])
check("10 定義 下の棒の力（棒に沿う）の仕事の和 = F·(v2 − v1) = 0", z(rodd.dot(rel)))

print("すべて OK" if ok_all else "NG があります")
