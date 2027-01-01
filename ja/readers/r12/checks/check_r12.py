#!/usr/bin/env python3
"""読み物第12巻「解析力学Ⅰ」の検算。本文と図に出した数と式を、本文とは独立に SymPy と数値で確かめる。
図の式は readers/r12/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r12/checks/check_r12.py   （各行が OK なら合格）"""
import math
import pathlib
import re

import numpy as np
import sympy as sp

ok_all = True
G = 9.8


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(a, b, tol):
    """a を丸めると本文の値 b になるか（tol は丸めの幅の半分）"""
    return abs(float(a) - float(b)) <= tol * 1.0001


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


HERE = pathlib.Path(__file__).resolve().parent.parent
FIG = (HERE / "figs.typ").read_text()
t, x, m, g, ell, eps = sp.symbols("t x m g ell epsilon", positive=True)


def euler(L, q, s=t):
    """d/ds(∂L/∂q') − ∂L/∂q（q は Function(s)）"""
    Q, V = sp.symbols("Q_ V_")
    qd = sp.diff(q, s)
    Ls = L.subs(qd, V).subs(q, Q)
    back = {V: qd, Q: q}
    return sp.diff(sp.diff(Ls, V).subs(back), s) - sp.diff(Ls, Q).subs(back)


# ── 見取り図 ─────────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(.*,\s*(\d)\)\s*$", FIG, re.M))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])

# ── 第1章 ─────────────────────────────────────
check("第1章 0.60² + 0.80² = 1.0²", near(0.6**2 + 0.8**2, 1, 1e-12))
check("第1章 sin 37° ≈ 0.60、cos 37° ≈ 0.80、図の角 asin 0.6 ≈ 37°", near(math.sin(math.radians(37)), 0.60, 5e-3) and near(math.cos(math.radians(37)), 0.80, 5e-3) and near(math.degrees(math.asin(0.6)), 37, 0.5))
th = sp.Function("theta")(t)
X, Y = ell * sp.sin(th), -ell * sp.cos(th)
check("第1章 x = ℓ sin θ、y = −ℓ cos θ なら、いつも x² + y² = ℓ²", zero(X**2 + Y**2 - ell**2))
check("第1章　速さの2乗は ℓ²(dθ/dt)²、T = (1/2)mℓ²(dθ/dt)²", zero(sp.diff(X, t) ** 2 + sp.diff(Y, t) ** 2 - ell**2 * sp.diff(th, t) ** 2))
check("第1章 ℓ = 1.0 m、2.0 rad/s、0.50 kg：速さ 2.0 m/s、T = 1.0 J", 1.0 * 2.0 == 2.0 and 0.5 * 0.5 * 2.0**2 == 1.0)
check("第1章　棒でつないだ2枚のコイン：自由度 4 − 1 = 3 = 2 + 1", 4 - 1 == 3 == 2 + 1)
check("図1.2 4 秒で1周なら 0、0.5、1.0 s の棒の角は 0°、45°、90°", [360 / 4 * k for k in (0, 0.5, 1.0)] == [0, 45, 90])
# 張力は、同じ場所でも速いほど大きい：N = mg cos θ + m v²/ℓ
N = lambda v, c, mm=0.5, l=1.0: mm * G * c + mm * v * v / l  # noqa: E731
check("第1章　同じ場所でも、速いほど張力は大きい", N(2.0, 0.8) > N(1.0, 0.8) > N(0, 0.8))

# ── 第2章 ─────────────────────────────────────
J = lambda u: math.sqrt(1 + u * u) + math.sqrt(1 + (2 - u) ** 2)  # noqa: E731
check("第2章　まっすぐ √(2² + 2²) ≈ 2.83 m、直角に曲がると 4 m", near(math.sqrt(8), 2.83, 5e-3) and 2 + 2 == 4)
check("第2章 J(1.5) = 2.921 m、J(1) = 2.828 m", near(J(1.5), 2.921, 5e-4) and near(J(1), 2.828, 5e-4))
check("第2章 1.5 から 0.1、0.2 m 下げると 3.4、6.0 cm 短い", near(100 * (J(1.5) - J(1.4)), 3.4, 0.05) and near(100 * (J(1.5) - J(1.3)), 6.0, 0.05))
check("第2章 1 から 0.1、0.2 m 上げると 0.35、1.4 cm 長い（約4倍）", near(100 * (J(1.1) - J(1)), 0.35, 0.005) and near(100 * (J(1.2) - J(1)), 1.4, 0.05) and near((J(1.2) - J(1)) / (J(1.1) - J(1)), 4, 0.05))
s1 = 100 * (math.sqrt(1 + 1.6**2) - math.sqrt(1 + 1.5**2))
s2 = 100 * (math.sqrt(1 + 0.5**2) - math.sqrt(1 + 0.4**2))
check("第2章 1.5 から 0.1 m 上げると、手前 +8.4 cm、先 −4.1 cm、差し引き +4.3 cm", near(s1, 8.4, 0.05) and near(s2, 4.1, 0.05) and near(s1 - s2, 4.3, 0.05) and near(8.4 - 4.1, 4.3, 1e-9))
y = sp.Function("y")(x)
yp = sp.diff(y, x)
F = sp.sqrt(1 + yp**2)
check("第2章　長さの f では、オイラー-ラグランジュ方程式は y''/(1 + y'²)^(3/2) = 0（まっすぐ）", zero(euler(F, y, x) - sp.diff(y, x, 2) / (1 + yp**2) ** sp.Rational(3, 2)))
p = sp.Symbol("p", real=True)
check("第2章　傾きによる長さの変化率 p/√(1+p²) は、傾きとともに増える（微分が正）", zero(sp.diff(p / sp.sqrt(1 + p**2), p) - (1 + p**2) ** sp.Rational(-3, 2)))
# 1か所の持ち上げ → 変化は (∂f/∂y − d/dx ∂f/∂y')。f = y'²/2 + y で、なめらかなこぶで数値に確かめる
ff = lambda a, b: b * b / 2 + a  # noqa: E731
xs = np.linspace(0, 1, 200001)
base, dbase = xs**3, 3 * xs**2
bump = np.where(abs(xs - 0.4) < 0.05, (1 - ((xs - 0.4) / 0.05) ** 2) ** 2, 0)
dbump = np.where(abs(xs - 0.4) < 0.05, 2 * (1 - ((xs - 0.4) / 0.05) ** 2) * (-2 * (xs - 0.4) / 0.05**2), 0)
e0 = 1e-4
num = (np.trapezoid(ff(base + e0 * bump, dbase + e0 * dbump), xs) - np.trapezoid(ff(base - e0 * bump, dbase - e0 * dbump), xs)) / (2 * e0)
the = np.trapezoid((1 - 6 * xs) * bump, xs)
check("第2章 1か所の持ち上げの、比例する変化 = ∫(∂f/∂y − d/dx ∂f/∂y')η dx", abs(num - the) < 5e-3 * abs(the))
D = lambda u: u / math.sqrt(1 + u * u) - (2 - u) / math.sqrt(1 + (2 - u) ** 2)  # noqa: E731
check("図2.2 接線の傾き：u = 1 で 0、u = 1.5 で正", abs(D(1)) < 1e-12 and near(D(1.5), (J(1.5 + 1e-6) - J(1.5 - 1e-6)) / 2e-6, 1e-6) and D(1.5) > 0.3)
check("図2.3 0.8x²、1.05 − 0.8x²、0.52 + 0.42x³ は x = 0 で傾き 0。谷・山・どちらでもない", all(sp.diff(h, x).subs(x, 0) == 0 for h in (0.8 * x**2, 1.05 - 0.8 * x**2, 0.52 + 0.42 * x**3)))

# ── 第3章（R = 1.0 m のサイクロイド）─────────────────────
R = 1.0
w = math.sqrt(G / R)
ln = math.sqrt(math.pi**2 + 4)
acc = G * 2 / ln
check("第3章　横 3.1 m、下 2.0 m、まっすぐ 3.7 m、サイクロイド 4.0 m（4R）", near(math.pi, 3.1, 0.05) and near(ln, 3.7, 0.05) and near(4 * R, 4.0, 1e-9))
check("第3章　まっすぐ 1.19 s、サイクロイド 1.00 s", near(math.sqrt(2 * ln / acc), 1.19, 5e-3) and near(math.pi / w, 1.00, 5e-3))
# サイクロイドの時刻を、∫ds/v で数値に確かめる（θ = √(g/R) t）
q = np.linspace(1e-3, math.pi, 200001)
ds = np.sqrt((1 - np.cos(q)) ** 2 + np.sin(q) ** 2)
v = np.sqrt(2 * G * (1 - np.cos(q)))
check("第3章 ∫ds/v = π√(R/g)（θ が時刻に比例）", abs(np.trapezoid(ds / v, q) - (math.pi - 1e-3) / w) < 1e-6 and np.ptp(ds / v) < 1e-6)
a5 = w * 0.5
check("第3章 0.50 s：まっすぐは 0.35 m 下りて 2.6 m/s", near(0.5 * acc * 0.25 * 2 / ln, 0.35, 5e-3) and near(acc * 0.5, 2.6, 0.05))
check("第3章 0.50 s：サイクロイドは 1.0 m 近く（0.99 m）下りて 4.4 m/s", near(1 - math.cos(a5), 0.994, 1e-3) and near(math.sqrt(2 * G * (1 - math.cos(a5))), 4.4, 0.05))
tf, th_ = math.sqrt(2 * 2 / G), math.pi / math.sqrt(4 * G)
check("第3章　落ちてから横へ：0.64 + 0.50 = 1.14 s（サイクロイドより遅い）", near(tf, 0.64, 5e-3) and near(th_, 0.50, 5e-3) and near(tf + th_, 1.14, 5e-3) and tf + th_ > math.pi / w)
check("第3章 B での速さはどの道でも √(2g × 2.0) ≈ 6.3 m/s", near(math.sqrt(4 * G), 6.3, 0.05))
f_t = sp.sqrt(1 + yp**2) / sp.sqrt(2 * g * y)
yy = sp.Symbol("yy", positive=True)
ft = sp.sqrt(1 + p**2) / sp.sqrt(2 * g * yy)
H = p * sp.diff(ft, p) - ft
check("第3章　時間の f の第一積分 = −1/√(2g y(1 + y'²))、だから y(1 + y'²) が一定", zero(H + 1 / (sp.sqrt(1 + p**2) * sp.sqrt(2 * g * yy))))
cy = lambda a: (1 - math.cos(a), math.sin(a) / (1 - math.cos(a)))  # noqa: E731
vals = [cy(a) for a in (math.pi, math.pi / 2, math.pi / 3)]
check("第3章　深さ 2.0、1.0、0.5 m で傾き 0、1（45°）、√3（60°）", all(near(d, a, 1e-9) and near(sl, b, 1e-9) for (d, sl), (a, b) in zip(vals, ((2, 0), (1, 1), (0.5, math.sqrt(3))))))
check("第3章　どこでも深さ × (1 + 傾き²) = 2.0", all(near(d * (1 + sl**2), 2, 1e-9) for d, sl in [cy(a) for a in (0.1, 0.7, math.pi / 3, 1.9, math.pi)]))
qa = np.linspace(1e-3, 2 * math.pi - 1e-3, 20001)
check("第3章 A を出て B を通るサイクロイドは1つだけ（横÷深さ = (θ − sin θ)/(1 − cos θ) は増え続ける）", bool(np.all(np.diff((qa - np.sin(qa)) / (1 - np.cos(qa))) > 0)))
# 第一積分が一定：f が x を含まなければ dH/dx = y'·(オイラー-ラグランジュの左辺)
gen = yp**2 * y + sp.exp(-y)
Vs, Ys = sp.symbols("V_s Y_s")
gs = Vs**2 * Ys + sp.exp(-Ys)
Hg = (Vs * sp.diff(gs, Vs) - gs).subs({Vs: yp, Ys: y})
check("第3章 f が x を含まないとき d/dx(y'∂f/∂y' − f) = y' × (方程式の左辺)", zero(sp.diff(Hg, x) - yp * euler(gen, y, x)))


def bis(fn, lo, hi):
    for _ in range(200):
        mid = (lo + hi) / 2
        if (fn(lo) > 0) == (fn(mid) > 0):
            lo = mid
        else:
            hi = mid
    return (lo + hi) / 2


u0 = bis(lambda u: math.cosh(u) / u - 2, 0.3, 1.19)
c0 = 5 / u0
area = math.pi * c0 * (10 + c0 * math.sinh(10 / c0))
xx = np.linspace(-5, 5, 200001)
area_n = np.trapezoid(2 * math.pi * c0 * np.cosh(xx / c0) * np.cosh(xx / c0), xx)
check("第3章　半径 10 cm・間隔 10 cm：くびれ 8.5 cm、面積 599 cm²、筒 628 cm²", near(c0, 8.5, 0.05) and near(area, 599, 0.5) and abs(area - area_n) < 1e-3 and near(2 * math.pi * 10 * 10, 628, 0.5))
us = bis(lambda u: u * math.sinh(u) - math.cosh(u), 1.0, 1.5)
lim = us / math.cosh(us)
check("第3章　限界：間隔の半分が半径の約 0.66 倍、間隔約 13 cm、くびれ 5.5 cm", near(lim, 0.66, 5e-3) and near(20 * lim, 13.25, 0.01) and near(10 / math.cosh(us), 5.5, 0.05))
check("図3.2 の c = 8.4834・5.5243、a = 6.6274", near(c0, 8.4834, 5e-5) and near(10 / math.cosh(us), 5.5243, 5e-5) and near(10 * lim, 6.6274, 5e-5))
fc = yy * sp.sqrt(1 + p**2)
check("第3章　膜の f の第一積分 = −y/√(1 + y'²)。筒（y' = 0）でも一定", zero(p * sp.diff(fc, p) - fc + yy / sp.sqrt(1 + p**2)))
cc = sp.Symbol("c", positive=True)
yc = cc * sp.cosh(x / cc)
elf = euler(y * sp.sqrt(1 + yp**2), y, x)
check("第3章 y = c cosh(x/c) は方程式を満たし、筒 y = 一定は満たさない（−1）", abs(sp.N(elf.subs(y, yc).doit().subs({x: 0.7, cc: 1.3}))) < 1e-12 and sp.simplify(elf.subs(y, sp.Integer(3)).doit()) == -1)

# ── 第4章 ─────────────────────────────────────
mb, tau = sp.Rational(1, 5), 1
gg = sp.Rational(49, 5)
z = gg / 2 * t * (tau - t)
S = lambda zz: sp.integrate(sp.expand(mb * sp.diff(zz, t) ** 2 / 2 - mb * gg * zz), (t, 0, tau))  # noqa: E731
Tavg = sp.integrate(mb * sp.diff(z, t) ** 2 / 2, (t, 0, 1))
Uavg = sp.integrate(mb * gg * z, (t, 0, 1))
check("第4章　平均：T = 0.80 J、U = 1.60 J、作用 −0.80 J·s", near(Tavg, 0.80, 5e-3) and near(Uavg, 1.60, 5e-3) and near(S(z), -0.80, 5e-3) and zero(S(z) - (Tavg - Uavg)))
check("図4.1 の式 z = 4.9 t(1 − t) は、0 s と 1.0 s で高さ 0", near(gg / 2, 4.9, 1e-12) and z.subs(t, 0) == 0 and z.subs(t, 1) == 0)
S0 = S(z)
Se = sp.simplify(S(z + eps * sp.sin(sp.pi * t)) - S0)
check("第4章 sin の形にずらすと、増える分は mπ²ε²/4 だけ（比例する分は 0）", zero(Se - mb * sp.pi**2 / 4 * eps**2))
check("第4章 0.10 m で 0.005、0.20 m で 0.020 J·s（4倍）", near(Se.subs(eps, 0.1), 0.005, 5e-4) and near(Se.subs(eps, 0.2), 0.020, 5e-4))
S1 = S0 + Se.subs(eps, sp.Rational(1, 2))
S2 = S(z + sp.Rational(3, 10) * sp.sin(2 * sp.pi * t))
check("図4.1 作用：実際 −0.80、0.50 sin(πt) で −0.68、0.30 sin(2πt) で −0.62、手に持ったまま 0", near(S1, -0.68, 5e-3) and near(S2, -0.62, 5e-3) and S(sp.Integer(0)) == 0)
check("図4.1 棒の長さ 0.8003、0.6770、0.6227", near(-S0, 0.8003, 5e-5) and near(-S1, 0.6770, 5e-5) and near(-S2, 0.6227, 5e-5))
check("図4.2 左：係数 0.4935、ε = ±0.2 m で −0.78", near(mb * sp.pi**2 / 4, 0.4935, 5e-5) and near(S0 + Se.subs(eps, 0.2), -0.78, 5e-3))
osc = lambda T2: float(sp.integrate(sp.Rational(1, 2) * sp.diff(sp.sin(sp.pi * t / T2), t) ** 2 - sp.Rational(1, 2) * 4 * sp.sin(sp.pi * t / T2) ** 2, (t, 0, T2)))  # noqa: E731
check("図4.2 右：1.0 kg・2.0 rad/s。1.0 s 間は +1.4674、2.0 s 間は −0.7663（境は半周期 π/ω ≈ 1.57 s）", near(osc(1), 1.4674, 5e-5) and near(osc(2), -0.7663, 5e-5) and 1.0 < math.pi / 2 < 2.0)
zf = sp.Function("z")(t)
check("第4章 L = (1/2)m z'² − mgz から m z'' = −mg", zero(euler(m * sp.diff(zf, t) ** 2 / 2 - m * g * zf, zf) - (m * sp.diff(zf, t, 2) + m * g)))
check("第4章 T + U で同じ計算をすると m z'' = +mg（力の向きが逆）", zero(euler(m * sp.diff(zf, t) ** 2 / 2 + m * g * zf, zf) - (m * sp.diff(zf, t, 2) - m * g)))
Lp = m * ell**2 * sp.diff(th, t) ** 2 / 2 + m * g * ell * sp.cos(th)
check("第4章　振り子：θ'' = −(g/ℓ) sin θ", zero(euler(Lp, th) / (m * ell**2) - (sp.diff(th, t, 2) + g / ell * sp.sin(th))))
check("第4章 9.8 × 0.60 ≈ 5.9 rad/s²", near(9.8 * 0.6, 5.9, 0.05))
check("図4.3 張力の向き (−0.6, 0.8) と、ずらす向き (0.8, 0.6) は直角。重力の円に沿った分は mg sin θ（戻す向き）", near(-0.6 * 0.8 + 0.8 * 0.6, 0, 1e-12) and near(0 * 0.8 + (-1) * 0.6, -0.6, 1e-12))

# 張力があるときの作用：ずらし ξ で、比例する分の中身は「両端だけで決まる項 − 張力 N·ξ」
et = sp.Function("eta")(t)
th2 = {sp.diff(th, t, 2): -g / ell * sp.sin(th)}
Nt = m * ell * sp.diff(th, t) ** 2 + m * g * sp.cos(th)
def rest(ux, uy):
    a1, a2 = et * ux, et * uy
    one = m * (sp.diff(X, t) * sp.diff(a1, t) + sp.diff(Y, t) * sp.diff(a2, t)) - m * g * a2
    return (one - sp.diff(m * (sp.diff(X, t) * a1 + sp.diff(Y, t) * a2), t)).doit().subs(th2)
check("第4章　振り子の作用の、比例する変化は −∫(張力がする仕事)：円に沿ってずらすと0、糸に沿ってずらすと0でない", zero(rest(sp.cos(th), sp.sin(th))) and zero(rest(sp.sin(th), -sp.cos(th)) - Nt * et))

# ── 第5章 ─────────────────────────────────────
r, ph = sp.Function("r")(t), sp.Function("phi")(t)
U = sp.Function("U")
xq, yq = r * sp.cos(ph), r * sp.sin(ph)
check("第5章　極座標の速さの2乗 = r'² + r²φ'²", zero(sp.diff(xq, t) ** 2 + sp.diff(yq, t) ** 2 - sp.diff(r, t) ** 2 - r**2 * sp.diff(ph, t) ** 2))
Lc = m * (sp.diff(r, t) ** 2 + r**2 * sp.diff(ph, t) ** 2) / 2 - U(r)
check("第5章 φ の方程式は d/dt(m r² φ') = 0", zero(euler(Lc, ph) - sp.diff(m * r**2 * sp.diff(ph, t), t)))
check("第5章　角運動量 m(x y' − y x') = m r² φ'", zero(xq * sp.diff(yq, t) - yq * sp.diff(xq, t) - r**2 * sp.diff(ph, t)))
check("第5章　距離が半分なら r² は 1/4、角の変わる速さは4倍", 0.5**2 == 0.25 and 1 / 0.25 == 4)
a, b, lam, k = sp.symbols("a b lambda k", real=True)
sol = sp.solve([2 * a - lam, 2 * b - 2 * lam, a + 2 * b - k], [a, b, lam])
fmin = sp.simplify((a**2 + b**2).subs(sol))
check("第5章 x + 2y = 5 でいちばん近い点は (1, 2)、λ = 2、f = 5", [sol[s].subs(k, 5) for s in (a, b, lam)] == [1, 2, 2] and fmin.subs(k, 5) == 5)
check("第5章 5.1 にずらすと f = 5.2（増え方 0.2 = λ × 0.1）、df/dk = λ", near(fmin.subs(k, 5.1), 5.2, 0.05) and sp.diff(fmin, k).subs(k, 5) == 2)
check("図5.2 道の上の点 (3, 1) は f = 10 の円の上。∇f = (2, 4) は ∇h = (1, 2) の2倍", 3 + 2 * 1 == 5 and 3**2 + 1**2 == 10 and (2 * 1, 2 * 2) == (2 * 1, 2 * 2) and np.cross([2, 4, 0], [1, 2, 0])[2] == 0)
v2 = 2 * G * 1.0 * (1 - 0.8)
check("第5章　振り子 0.50 kg：はなした瞬間 3.9 N、重力 4.9 N、真下で 6.9 N", near(N(0, 0.8), 3.9, 0.05) and near(0.5 * G, 4.9, 1e-9) and near(N(math.sqrt(v2), 1), 6.9, 0.05))
ten = [0.5 * G * (3 * cth - 2 * 0.8) for cth in np.linspace(0.8, 1, 51)]
check("第5章　張力は真下まで増え続け、途中で 5 N をこえる", all(q2 > q1 for q1, q2 in zip(ten, ten[1:])) and ten[0] < 5 < ten[-1])
# 乗数：m x'' = λ x/ℓ, m y'' = −mg + λ y/ℓ → −λ = m v²/ℓ + m g cos θ
xt, yt = X, Y
acc_ = (-g / ell) * sp.sin(th)
lamv = -(m * ell * sp.diff(th, t) ** 2 + m * g * sp.cos(th))
ex = (m * sp.diff(xt, t, 2) - lamv * xt / ell).subs(sp.diff(th, t, 2), acc_)
ey = (m * sp.diff(yt, t, 2) + m * g - lamv * yt / ell).subs(sp.diff(th, t, 2), acc_)
check("第5章 λ∇h が糸に沿った力（張力 = mv²/ℓ + mg cos θ）になる", zero(ex) and zero(ey))
chain = lambda c_: (2 * c_ * math.sinh(1 / c_), c_ * math.cosh(1 / c_) - c_)  # noqa: E731
def gap(c_):
    xs_ = np.linspace(-1, 1, 20001)
    return np.max(abs((c_ * np.cosh(xs_ / c_) - c_) - chain(c_)[1] * xs_**2))
check("第5章　図5.3：c = 0.55 m なら長さ 3.3 m、たるみ 1.2 m、放物線とのずれ 7 cm", near(chain(0.55)[0], 3.3, 0.05) and near(chain(0.55)[1], 1.2, 0.05) and near(100 * gap(0.55), 7, 0.5))
check("第5章　長さ 2.35 m（c = 1.0 m）なら、ずれは約 1 cm", near(chain(1.0)[0], 2.35, 5e-3) and near(100 * gap(1.0), 1, 0.5))
check("図5.3 紫の帯 |x| ≤ 0.58939 c は、図3.2の左の膜の a/c と同じ", near(5 / c0, 0.58939, 5e-6))
ych = sp.Symbol("Lam") + cc * sp.cosh(x / cc)
elc = euler((y - sp.Symbol("Lam")) * sp.sqrt(1 + yp**2), y, x)
check("第5章　乗数を入れた鎖の方程式は、高さの基準をずらすだけで膜と同じ。cosh が解", abs(sp.N(elc.subs(y, ych).doit().subs({x: 0.4, cc: 0.55, sp.Symbol("Lam"): 0.3}))) < 1e-12)

# ── 第6章 ─────────────────────────────────────
Rh, Om = sp.symbols("R Omega", positive=True)
bx, by, bz = Rh * sp.sin(th) * sp.cos(Om * t), Rh * sp.sin(th) * sp.sin(Om * t), -Rh * sp.cos(th)
sp2 = sum(sp.diff(q_, t) ** 2 for q_ in (bx, by, bz))
check("第6章　速さの2乗 = R²θ'² + R²Ω² sin²θ", zero(sp2 - Rh**2 * sp.diff(th, t) ** 2 - Rh**2 * Om**2 * sp.sin(th) ** 2))
Lh = m * sp2 / 2 - m * g * bz
fo = [m * sp.diff(q_, t, 2) + (m * g if q_ is bz else 0) for q_ in (bx, by, bz)]   # 輪がビーズを押す力
tq = (sp.cos(th) * sp.cos(Om * t), sp.cos(th) * sp.sin(Om * t), sp.sin(th))        # その瞬間の輪に沿った向き
th3 = {sp.diff(th, t, 2): sp.sin(th) * (Om**2 * sp.cos(th) - g / Rh)}
check("第6章　輪が押す力は、輪に沿ったずらしでは仕事をしないが、実際の動きでは T + U の変わる分の仕事をする", zero(sum(p_ * q_ for p_, q_ in zip(fo, tq)).subs(th3)) and zero(sum(p_ * sp.diff(q_, t) for p_, q_ in zip(fo, (bx, by, bz))) - sp.diff(m * sp2 / 2 + m * g * bz, t)) and not zero(sp.diff(m * sp2 / 2 + m * g * bz, t).subs(th3)))
ue = lambda q_: -m * g * Rh * sp.cos(q_) - m * Rh**2 * Om**2 * sp.sin(q_) ** 2 / 2  # noqa: E731
check("第6章 L = (1/2)mR²θ'² − Ueff", zero(Lh - m * Rh**2 * sp.diff(th, t) ** 2 / 2 + ue(th)))
al = sp.Symbol("alpha", real=True)
check("第6章 dUeff/dθ = mR sin θ (g − RΩ² cos θ)：谷の角は cos θ = g/(RΩ²)", zero(sp.diff(ue(al), al) - m * Rh * sp.sin(al) * (g - Rh * Om**2 * sp.cos(al))))
check("第6章　境 √(9.8/0.20) = 7.0 rad/s、1.1 回転/s", near(math.sqrt(9.8 / 0.2), 7.0, 1e-9) and near(7 / (2 * math.pi), 1.1, 0.05))
check("第6章 10 rad/s：9.8/(0.20 × 10²) = 0.49、約 61°。5.0 rad/s では 1.96 > 1", near(9.8 / (0.2 * 100), 0.49, 1e-9) and near(math.degrees(math.acos(0.49)), 61, 0.5) and 9.8 / (0.2 * 25) > 1)
uu = lambda q_, k_: -math.cos(q_) - k_ / 2 * math.sin(q_) ** 2  # noqa: E731
k5, k10 = 0.2 * 25 / 9.8, 0.2 * 100 / 9.8
g_ = np.linspace(-1.85, 1.85, 3701)
c5, c10 = [uu(q_, k5) for q_ in g_], [uu(q_, k10) for q_ in g_]
mins = lambda c_: [g_[i] for i in range(1, len(g_) - 1) if c_[i] < c_[i - 1] and c_[i] <= c_[i + 1]]  # noqa: E731
check("図6.1 k = 0.5102、2.0408。谷は、5.0 rad/s で 0 だけ、10 rad/s で ±60.66°", near(k5, 0.5102, 5e-5) and near(k10, 2.0408, 5e-5) and len(mins(c5)) == 1 and abs(mins(c5)[0]) < 2e-3 and len(mins(c10)) == 2 and all(near(abs(math.degrees(q_)), 60.66, 0.1) for q_ in mins(c10)))
# 回る座標：L の、場所だけの項と速度の入った項
Xr, Yr = sp.Function("X")(t), sp.Function("Y")(t)
xa, ya = Xr * sp.cos(Om * t) - Yr * sp.sin(Om * t), Xr * sp.sin(Om * t) + Yr * sp.cos(Om * t)
Tr = m * (sp.diff(xa, t) ** 2 + sp.diff(ya, t) ** 2) / 2
rhs = m * (sp.diff(Xr, t) ** 2 + sp.diff(Yr, t) ** 2) / 2 + m * Om * (Xr * sp.diff(Yr, t) - Yr * sp.diff(Xr, t)) + m * Om**2 * (Xr**2 + Yr**2) / 2
check("第6章　回る座標の T = (1/2)mV² +（速度も入った項）+（場所だけの項）", zero(Tr - rhs))
check("第6章 X の方程式から、遠心力 mΩ²X とコリオリ力 2mΩY' が出る", zero(euler(sp.expand(rhs), Xr) - (m * sp.diff(Xr, t, 2) - 2 * m * Om * sp.diff(Yr, t) - m * Om**2 * Xr)))
# ビーズの T + U は、θ が変わると変わる（mR²Ω² sin²θ の分）
check("第6章 (1/2)mR²θ'² + Ueff が一定なら、T + U は mR²Ω² sin²θ だけ変わる", zero((m * sp2 / 2 + m * g * bz) - (m * Rh**2 * sp.diff(th, t) ** 2 / 2 + ue(th)) - m * Rh**2 * Om**2 * sp.sin(th) ** 2))
ev = np.sqrt(np.sort(np.linalg.eigvals(np.linalg.solve(np.array([[2.0, 1], [1, 1]]), np.array([[2.0, 0], [0, 1]]))).real))
check("第6章 2重振り子の基準振動は 0.77 倍と 1.85 倍", near(ev[0], 0.77, 5e-3) and near(ev[1], 1.85, 5e-3))
ra = [o**2 / (1 - o**2) for o in ev]
check("第6章　下の角は上の +√2 倍・−√2 倍（約 1.4倍）", near(ra[0], math.sqrt(2), 1e-9) and near(ra[1], -math.sqrt(2), 1e-9) and near(math.sqrt(2), 1.4, 0.05))
check("第6章 2.2 rad ≈ 126°、0.001 rad × 0.50 m = 0.5 mm", near(math.degrees(2.2), 126, 0.5) and near(0.001 * 0.5 * 1000, 0.5, 1e-9))


def dbl(d0, n=100, steps=500):
    """√(ℓ/g) を単位に、0.05 ごとの θ1 を steps 個ぶん求める（RK4、1区間を n 等分）"""
    def fn(s_):
        p1, p2, w1, w2 = s_
        cd, sd = math.cos(p1 - p2), math.sin(p1 - p2)
        b1, b2 = -w2 * w2 * sd - 2 * math.sin(p1), w1 * w1 * sd - math.sin(p2)
        det = 2 - cd * cd
        return (w1, w2, (b1 - cd * b2) / det, (2 * b2 - cd * b1) / det)
    s_ = (2.2, 2.2 + d0, 0.0, 0.0)
    h, out = 0.05 / n, [2.2]
    ad = lambda s0, k_, c_: tuple(q1 + c_ * q2 for q1, q2 in zip(s0, k_))  # noqa: E731
    for _ in range(steps):
        for _ in range(n):
            k1 = fn(s_)
            k2 = fn(ad(s_, k1, h / 2))
            k3 = fn(ad(s_, k2, h / 2))
            k4 = fn(ad(s_, k3, h))
            s_ = tuple(q0 + h / 6 * (q1 + 2 * q2 + 2 * q3 + q4) for q0, q1, q2, q3, q4 in zip(s_, k1, k2, k3, k4))
        out.append(s_[0])
    en = s_[2] ** 2 + s_[3] ** 2 / 2 + s_[2] * s_[3] * math.cos(s_[0] - s_[1]) - 2 * math.cos(s_[0]) - math.cos(s_[1])
    return out, en


A, EA = dbl(0.0)
B, EB = dbl(0.001)
data = {n_: [float(q_) for q_ in re.search(r"#let dp%s = \((.*?)\)" % n_, FIG, re.S)[1].split(",")] for n_ in "AB"}
check("図6.3 計算の T + U は一定のまま", abs(EA + 3 * math.cos(2.2)) < 1e-6 and abs(EB + 2 * math.cos(2.2) + math.cos(2.201)) < 1e-6)
check(f"図6.3 のデータ（{len(data['A'])} 点ずつ）が計算と合う", len(data["A"]) == len(data["B"]) == 251 and max(abs(p_ - q_) for p_, q_ in zip(data["A"], A[::2])) < 0.02 and max(abs(p_ - q_) for p_, q_ in zip(data["B"], B[::2])) < 0.02)
un = math.sqrt(0.5 / G)
df = [abs(p_ - q_) for p_, q_ in zip(A, B)]
t01 = next(i for i, q_ in enumerate(df) if q_ > 0.1) * 0.05 * un
check(f"第6章　時刻の単位 √(ℓ/g) = 0.22588 s。差が 0.1 rad をこえるのは {t01:.2f} s（3 秒が近づくころ）", near(un, 0.22588, 5e-6) and 2.5 < t01 < 3.0)
check("第6章 2.3 s までは差が 0.025 rad より小さい（線が重なる）。4 秒をすぎると 1 rad をこえる", max(q_ for i, q_ in enumerate(df) if i * 0.05 * un < 2.3) < 0.025 and min(q_ for i, q_ in enumerate(df) if 4.05 < i * 0.05 * un < 5.2) > 1.0)

# 3本の経路の終点は (π, 2)。折れ線の角では速さを保つ。
times = (math.hypot(math.pi, 2) / math.sqrt(G), math.pi / math.sqrt(G),
         (2 + math.pi / 2) / math.sqrt(G))
check("図2.1 直線、曲線、折れ線の所要時間", [round(t, 2) for t in times] == [1.19, 1, 1.14])
for angle, depth, slope in [(math.pi, 2, 0), (math.pi/2, 1, 1), (math.pi/3, .5, math.sqrt(3))]:
    check(f"第3章　深さ{depth} mでの傾きと積", near(1-math.cos(angle), depth, 1e-10)
          and near(math.sin(angle)/depth, slope, 1e-10) and near(depth*(1+slope**2), 2, 1e-10))
check("図4.3 角度から座標を復元", near(math.cos(math.asin(.6)), .8, 1e-12))

print("すべて OK" if ok_all else "NG があります")
raise SystemExit(0 if ok_all else 1)
