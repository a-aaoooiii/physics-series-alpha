#!/usr/bin/env python3
"""問題集 第1巻「変化を数える」発展1〜5・総合1〜2 の検算（係 P3）。
問題文の答え・解説の要になる途中の結果・確かめとヒントの中の数値を、解説の式をなぞらずに確かめる。
式は SymPy で、値は数値（小さな時間の刻みで運動を追う計算、数値積分、乱数の抜き取り）で確かめる。
使い方: python3 -B ja/problems/p01/checks/check_p01_hatten.py   （各行が OK なら合格）"""
import math
import random

import sympy as sp

random.seed(20261224)
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(a - b)) == 0


def close(a, b, rel=1e-6, abs_=1e-9):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def rk4(f, y0, t0, t1, n):
    """y' = f(t, y)（y はタプル）を、刻み (t1 − t0)/n の4次のルンゲ-クッタで追う。"""
    h = (t1 - t0) / n
    y, t = list(y0), t0
    for _ in range(n):
        k1 = f(t, y)
        k2 = f(t + h / 2, [yi + h / 2 * ki for yi, ki in zip(y, k1)])
        k3 = f(t + h / 2, [yi + h / 2 * ki for yi, ki in zip(y, k2)])
        k4 = f(t + h, [yi + h * ki for yi, ki in zip(y, k3)])
        y = [yi + h / 6 * (a + 2 * b + 2 * c + d) for yi, a, b, c, d in zip(y, k1, k2, k3, k4)]
        t += h
    return y


def simpson(f, a, b, n=2000):
    """[a, b] の数値積分（シンプソンの公式、n は偶数）。"""
    h = (b - a) / n
    s = f(a) + f(b)
    for i in range(1, n):
        s += (4 if i % 2 else 2) * f(a + i * h)
    return s * h / 3


t, s, x, u, w = sp.symbols("t s x u w", real=True)
m, P, Fm, T, H, D, A, V, L, k, g, al, be, eps, x0 = sp.symbols("m P F_m T H D A V L k g alpha beta epsilon x_0", positive=True)

# ══ 発展1　エンジンの限界で加速する車 ══════════════════════════════
v1 = P / Fm
t1 = m * P / Fm**2
check("発展1 境目の速さ v1 = P/F_max で、F_max·v1 = P", eq(Fm * v1, P))
check("発展1 境目の時刻 t1 = m P/F_max²（一定の加速度 F_max/m で v1 まで）", eq(v1 / (Fm / m), t1))
check("発展1 x1 = m P²/(2 F_max³)", eq((Fm / m) * t1**2 / 2, m * P**2 / (2 * Fm**3)))
vt = sp.sqrt(v1**2 + 2 * P * (t - t1) / m)
check("発展1 第2の区間 v(t) は m v dv/dt = P を満たす（K が時間に比例）", eq(sp.simplify(m * vt * sp.diff(vt, t)), P))
check("発展1 v(t1) = v1（速度はつながる）", eq(vt.subs(t, t1), v1))
check("発展1 加速度も t1 でつながる：P/(m v1) = F_max/m", eq(P / (m * v1), Fm / m))
xt2 = m * P**2 / (2 * Fm**3) + m / (3 * P) * ((v1**2 + 2 * P * (t - t1) / m) ** sp.Rational(3, 2) - v1**3)
check("発展1 第2の区間 x(t) を微分すると v(t)", eq(sp.simplify(sp.diff(xt2, t) - vt), 0))
check("発展1 x(t1) = x1（位置はつながる）", eq(xt2.subs(t, t1), m * P**2 / (2 * Fm**3)))
vv = sp.symbols("vv", positive=True)
check("発展1 時刻を消すと x − x1 = m (v³ − v1³)/(3P)（dx = m v² dv/P の積分と一致）",
      eq(sp.integrate(m * vv**2 / P, (vv, v1, vv)), m * (vv**3 - v1**3) / (3 * P)))
# 数値：m = 1200 kg、F_max = 6000 N、P = 6.0×10^4 J/s、100 km/h ≈ 27.8 m/s
mn, Fn, Pn, vT = 1200.0, 6000.0, 6.0e4, 27.8
check("発展1 数値 v1 = 10 m/s、t1 = 2 s、x1 = 10 m", Pn / Fn == 10 and mn * Pn / Fn**2 == 2 and 0.5 * (Fn / mn) * 2**2 == 10)
check("発展1 数値 27.8² = 772.84、27.8³ ≈ 21485、m/(2P) = 0.01、m/(3P) = 1/150",
      close(vT**2, 772.84) and round(vT**3) == 21485 and close(mn / (2 * Pn), 0.01) and close(mn / (3 * Pn), 1 / 150))
tA = 2 + mn * (vT**2 - 100) / (2 * Pn)
xA = 10 + mn * (vT**3 - 1000) / (3 * Pn)
check("発展1 (2) 100 km/h までの時間 8.73 s（2 + 6.73）", round(tA, 2) == 8.73 and round(tA - 2, 2) == 6.73)
check("発展1 (2) 進む距離 147 m（10 + 136.6）", round(xA) == 147 and round(xA - 10, 1) == 136.6)
check("発展1 (2) 正確な 100/3.6 m/s でも 8.7 s", abs(2 + mn * ((100 / 3.6) ** 2 - 100) / (2 * Pn) - 8.716) < 0.01)


def car(tt, y, f_res=lambda v: 0.0):
    v = y[1]
    F = min(Fn, Pn / v) if v > 0 else Fn
    return [v, (F - f_res(v)) / mn]


def time_to(vtarget, f_res=lambda v: 0.0, dt=1e-3):
    y, tt = [0.0, 0.0], 0.0
    while y[1] < vtarget:
        y = rk4(lambda a, b: car(a, b, f_res), y, tt, tt + dt, 1)
        tt += dt
    return tt, y[0]


tn, xn = time_to(vT)
check("発展1 (2) 運動方程式を小さな刻みで追っても 8.73 s・147 m", abs(tn - tA) < 0.01 and abs(xn - xA) < 0.5)
# (3) さまたげる力 0 ≤ f ≤ 500 N のときの上限
fmax = 500.0
t_up1 = mn * 10 / (Fn - fmax)
dK = 0.5 * mn * (vT**2 - 100)
t_up2 = dK / (Pn - fmax * vT)
lo1, lo2 = mn * 10 / Fn, dK / Pn  # 下限（f = 0）
check("発展1 (3) 前の区間 2 s 以上 2.19 s 以下（12000/5500 = 2.181… を切り上げ）", lo1 == 2 and 2.18 < t_up1 <= 2.19)
check("発展1 (3) 運動エネルギーの増え ΔK = 403704 J", close(dK, 403704))
check("発展1 (3) 1秒あたりの増えは 60000 − 500×27.8 = 46100 J/s 以上", close(Pn - fmax * vT, 46100))
check("発展1 (3) 後の区間 6.72 s 以上（切り捨て）8.76 s 以下（切り上げ）", 6.72 <= lo2 < 6.73 and 8.75 < t_up2 <= 8.76)
check("発展1 (3) 合わせて 8.72 s 以上 10.95 s 以下、答えの 8.7 s 以上 11 s 以下はその外側", 8.7 <= 8.72 <= lo1 + lo2 and t_up1 + t_up2 <= 10.95 <= 11 and close(2.19 + 8.76, 10.95))
check("発展1 (3) 27.8 m/s までの F は 60000/27.8 ≈ 2158 N 以上で、500 N より大きい（速くなり続ける）", round(Pn / vT) == 2158 and Pn / vT > fmax)
# はさみうちが本当にはさむか：いろいろな f で運動を追う（丸める前の上下の値とも比べる）
t500 = None
for name, fr in (("0", lambda v: 0.0), ("一定 500 N", lambda v: fmax), ("c v²", lambda v: fmax * (v / vT) ** 2), ("100 + 0.3 c v²", lambda v: 100 + 0.3 * fmax * (v / vT) ** 2), ("500 sin²v", lambda v: fmax * math.sin(v) ** 2)):
    tr, _ = time_to(vT, fr)
    if name == "一定 500 N":
        t500 = tr
    check(f"発展1 (3) さまたげる力 {name} のとき {tr:.3f} s は 8.72 s 以上 10.95 s 以下", lo1 + lo2 - 2e-3 <= tr <= t_up1 + t_up2 and 8.72 <= tr <= 10.95)

check("発展1 誤り1 出発から F = P/v なら v = √(2Pt/m)、加速度は √(P/(2mt))", eq(sp.diff(sp.sqrt(2 * P * w / m), w).subs(w, 1), sp.sqrt(P / (2 * m))) and eq(sp.simplify((sp.diff(sp.sqrt(2 * P * w / m), w) ** 2 - P / (2 * m * w)) * w), 0))
check("発展1 誤り1 そのとき 100 km/h まで約 7.7 s で、正しい値より 1 s 短い", round(mn * vT**2 / (2 * Pn), 1) == 7.7 and close(tA - mn * vT**2 / (2 * Pn), 1.0))
check("発展1 誤り2 一定の加速度 5 m/s² のままなら約 5.6 s、そのとき Fv = 6000×27.8 ≈ 1.7×10^5 J/s > P", round(vT / 5, 1) == 5.6 and round(Fn * vT / 1e5, 1) == 1.7 and Fn * vT > Pn)
bad3 = t_up1 + dK / (Pn - fmax * 10)
check(f"発展1 誤り3 fv ≤ 5000 とすると約 9.5 s（{bad3:.3f}）で、f = 500 N 一定の本当の時間 約 10.3 s（{t500:.3f}）より短い", round(bad3, 1) == 9.5 and round(t500, 1) == 10.3 and bad3 < t500)
check("発展1 確かめ 後の区間の平均の速さ ≈ 20.3 m/s", round((xA - 10) / (tA - 2), 1) == 20.3)

# ══ 発展2　時間を位置の積分で求める ════════════════════════════════
X0 = sp.symbols("X0", positive=True)
Ux = -sp.integrate(-al / s**2, (s, sp.oo, x))
check("発展2 U(x) = −∫_∞^x (−α/s²) ds = −α/x", eq(Ux, -al / x))
Vx = -sp.sqrt(2 * al / (m * x))
check("発展2 E = 0 から (1/2) m V² = α/x", eq(sp.Rational(1, 2) * m * Vx**2 + Ux, 0))
Tx0 = sp.integrate(sp.sqrt(m * x / (2 * al)), (x, 0, X0))
check("発展2 (2) T(x0) = (2/3) √(m/(2α)) x0^(3/2)", eq(Tx0, sp.Rational(2, 3) * sp.sqrt(m / (2 * al)) * X0 ** sp.Rational(3, 2)))
check("発展2 T(x0) = (2/3) x0/|V(x0)|（はじめの速さのまま進む時間の 2/3）", eq(Tx0, sp.Rational(2, 3) * X0 / sp.sqrt(2 * al / (m * X0))))
ratio = sp.nsimplify(1 - Tx0.subs(X0, X0 / 2) / Tx0)
check("発展2 (2) x0 → x0/2 は T の 1 − √2/4 ≈ 0.646 倍", eq(ratio, 1 - sp.sqrt(2) / 4) and abs(float(ratio) - 0.646) < 0.001)
c2 = sp.Rational(3, 2) * sp.sqrt(2 * al / m)
xt = (X0 ** sp.Rational(3, 2) - c2 * t) ** sp.Rational(2, 3)
check("発展2 (3) x(0) = x0", eq(xt.subs(t, 0), X0))
check("発展2 (3) dx/dt = −√(2α/m)/√x", eq(sp.simplify(sp.diff(xt, t) + sp.sqrt(2 * al / m) / sp.sqrt(xt)), 0))
check("発展2 (3) m d²x/dt² = −α/x²（運動方程式）", eq(sp.simplify(m * sp.diff(xt, t, 2) + al / xt**2), 0))
check("発展2 (3) x(t) = 0 になる時刻は T(x0)", eq(sp.solve(sp.Eq(X0 ** sp.Rational(3, 2), c2 * t), t)[0], Tx0))
check("発展2 (2) x0 を4倍にすると T は8倍", eq(Tx0.subs(X0, 4 * X0) / Tx0, 8))
check("発展2 確かめ a = V dV/dx = −α/(m x²)", eq(sp.simplify(Vx * sp.diff(Vx, x)), -al / (m * x**2)))
# 数値：α/m = 1、x0 = 1 で、運動方程式を小さな刻みで追う（遠くで止まっていた → x0 での速さ √2）
y = rk4(lambda tt, y: [y[1], -1.0 / y[0] ** 2], [1.0, -math.sqrt(2.0)], 0.0, 0.3, 30000)
xa = (1.0 - 1.5 * math.sqrt(2.0) * 0.3) ** (2 / 3)
check("発展2 数値 α/m = 1、x0 = 1 で、t = 0.3 の位置が式と一致", close(y[0], xa, rel=1e-7))
# (3) 静かに離した場合：E = −α/x0
Vr2 = 2 * al / m * (1 / x - 1 / X0)
check("発展2 (3) 静かに離した場合 1/V² = (m x0/(2α)) · x/(x0 − x)", eq(sp.simplify(1 / Vr2 - m * X0 / (2 * al) * x / (X0 - x)), 0))
wp, hp = sp.symbols("w_p h_p", positive=True)
xw = X0 * (1 - wp**2)
check("発展2 (3) x = x0(1 − w²) とおくと x/(x0 − x) = (1 − w²)/w²、dx = −2x0 w dw", eq(sp.simplify(xw / (X0 - xw) - (1 - wp**2) / wp**2), 0) and eq(sp.diff(xw, wp), -2 * X0 * wp))
check("発展2 (3) ∫_0^1 √(1 − w²) dw = π/4（円の面積の4分の1。数値積分は w = 1 − z² と置換）",
      abs(simpson(lambda z: math.sqrt(max(0.0, 1 - (1 - z * z) ** 2)) * 2 * z, 0.0, 1.0, 20000) - math.pi / 4) < 1e-6 and eq(sp.integrate(sp.sqrt(1 - wp**2), (wp, 0, 1)), sp.pi / 4))
for hh in (0.3, 0.1, 0.01):
    lhs = simpson(lambda z: math.sqrt((1 - hh**2) * z * z / (1 - (1 - hh**2) * z * z)) * (1 - hh**2) * 2 * z, 0.0, 1.0, 200000)
    rhs = 2 * simpson(lambda q: math.sqrt(1 - q * q) if q < 1 else 0.0, hh, 1.0, 200000)
    check(f"発展2 (3) h = {hh}：∫_0^(x0(1−h²)) √(x/(x0 − x)) dx = 2x0 ∫_h^1 √(1 − w²) dw（数値）", abs(lhs - rhs) < 1e-5)
Trel = sp.sqrt(m * X0 / (2 * al)) * 2 * X0 * sp.pi / 4
check("発展2 (3) T静 = (π/2) √(m/(2α)) x0^(3/2)、T(x0) の 3π/4 ≈ 2.36 倍", eq(Trel, sp.pi / 2 * sp.sqrt(m / (2 * al)) * X0 ** sp.Rational(3, 2)) and eq(sp.simplify(Trel / Tx0), 3 * sp.pi / 4) and round(3 * math.pi / 4, 2) == 2.36)
# 運動方程式を直接追う（α/m = x0 = 1）。x = 0.0001 まで
y, tt = [1.0, 0.0], 0.0
while y[0] > 1e-3:
    dt_ = 2e-4 * y[0] ** 1.5
    y = rk4(lambda a_, b_: [b_[1], -1.0 / b_[0] ** 2], y, tt, tt + dt_, 1)
    tt += dt_
T1 = 2 / 3 / math.sqrt(2)
tt += T1 * y[0] ** 1.5  # 残りの短い区間（速さはほぼ √(2/x)）
check(f"発展2 (3) 静かに離した物体を小さな刻みで追うと、時間は T の {tt / T1:.4f} 倍（3π/4 = {3 * math.pi / 4:.4f}）", abs(tt / T1 - 3 * math.pi / 4) < 1e-3)
check("発展2 図2 離した場合の t = 3T ∫_0^w √(1 − s²) ds = (3/2)T (w√(1 − w²) + arcsin w)", all(abs(3 * simpson(lambda q: math.sqrt(1 - q * q), 0, ww, 2000) - 1.5 * (ww * math.sqrt(1 - ww * ww) + math.asin(ww))) < 1e-9 for ww in (0.2, 0.5, 0.9)))
check("発展2 確かめ x0 での力がずっと続くと √(2m/α) x0^(3/2) = 3T（2.36 倍は 1 倍と 3 倍のあいだ）", eq(sp.sqrt(2 * X0 * m * X0**2 / al), 3 * Tx0) and 1 < 3 * math.pi / 4 < 3)
check("発展2 図1 x0 での速さのまま進むと 1.5T", eq(X0 / sp.sqrt(2 * al / (m * X0)) / Tx0, sp.Rational(3, 2)))
check("発展2 誤り1 V を正のまま ∫_{x0}^0 dx/V を計算すると −T（負）", eq(sp.integrate(sp.sqrt(m * x / (2 * al)), (x, X0, 0)), -Tx0))
check("発展2 誤り2 x0 を基準にした U で E = 0 とすると、x0 で速さ0の、静かに離した場合の V² になる", eq(-2 / m * (-al / x + al / X0), Vr2) and eq(Vr2.subs(x, X0), 0))
check("発展2 誤り3 −c をかけ忘れると dx/dt = (2/3)w^(−1/3) > 0", (sp.Rational(2, 3) * wp ** sp.Rational(-1, 3)).is_positive)
Tsun = 2 / 3 * math.sqrt((1.496e11) ** 3 / (2 * 1.327e20)) / 86400
check(f"発展2 もう一歩 遠くで止まっていた場合 {Tsun:.2f} 日（約27日）、その場で止まった場合 {Tsun * 3 * math.pi / 4:.2f} 日（約65日）", round(Tsun) == 27 and round(Tsun * 3 * math.pi / 4) == 65)

# ══ 発展3　エレベーターの動きを設計する ════════════════════════════
c1_, c2_, c3_ = sp.symbols("c1 c2 c3")
a3 = c1_ * t + c2_ * t**2 + c3_ * t**3
v3 = sp.integrate(a3.subs(t, s), (s, 0, t))
x3T = sp.integrate((T - s) * a3.subs(t, s), (s, 0, T))
sol = sp.solve([a3.subs(t, T), v3.subs(t, T), x3T - H], [c1_, c2_, c3_], dict=True)[0]
check("発展3 (1) 係数 c1 = 60H/T³、c2 = −180H/T⁴、c3 = 120H/T⁵", eq(sol[c1_], 60 * H / T**3) and eq(sol[c2_], -180 * H / T**4) and eq(sol[c3_], 120 * H / T**5))
aT = (60 * H / T**5) * t * (T - t) * (T - 2 * t)
check("発展3 (1) a(t) = (60H/T⁵) t (T − t)(T − 2t)", eq(a3.subs(sol), aT))
qa, qb = sp.symbols("qa qb")
sol2 = sp.solve([(qa * t + qb * t**2).subs(t, T), sp.integrate(qa * s + qb * s**2, (s, 0, T))], [qa, qb], dict=True)
check("発展3 (1) 2次式では a ≡ 0 しかなく、x(T) = H にできない", sol2 == [{qa: 0, qb: 0}])
vT3 = sp.integrate(aT.subs(t, s), (s, 0, t))
check("発展3 v(t) = (30H/T⁵) t²(T − t)²", eq(vT3, 30 * H / T**5 * t**2 * (T - t) ** 2))
xT3 = sp.integrate(vT3.subs(t, s), (s, 0, t))
check("発展3 x(t) = (H/T⁵)(10T²t³ − 15T t⁴ + 6t⁵)、x(T) = H", eq(xT3, H / T**5 * (10 * T**2 * t**3 - 15 * T * t**4 + 6 * t**5)) and eq(xT3.subs(t, T), H))
check("発展3 x(T) は ∫_0^T (T − s) a(s) ds とも一致", eq(sp.integrate((T - s) * aT.subs(t, s), (s, 0, T)), H))
check("発展3 (2) 速さの最大 v(T/2) = 15H/(8T)", eq(vT3.subs(t, T / 2), sp.Rational(15, 8) * H / T))
crit = sp.solve(sp.diff(aT, t), t)
check("発展3 (2) da/dt = 0 は t = (3 ∓ √3)T/6", set(sp.simplify(c - r) for c in crit for r in [(3 - sp.sqrt(3)) * T / 6, (3 + sp.sqrt(3)) * T / 6]) >= {0})
amax = sp.simplify(aT.subs(t, (3 - sp.sqrt(3)) * T / 6))
check("発展3 (2) 加速度の最大 10√3 H/(3T²) = (10/√3) H/T² ≈ 5.77 H/T²", eq(amax, 10 * sp.sqrt(3) * H / (3 * T**2)) and abs(float(amax.subs({H: 1, T: 1})) - 5.7735) < 1e-4)
check("発展3 (2) 最小は t = (3 + √3)T/6 で −10√3 H/(3T²)（a(T − t) = −a(t)）", eq(aT.subs(t, (3 + sp.sqrt(3)) * T / 6), -amax) and eq(aT.subs(t, T - t), -aT))
check("発展3 (2) 一定の加速と減速：4H/T²・2H/T、比は 5√3/6 ≈ 1.44 と 15/16", eq(amax / (4 * H / T**2), 5 * sp.sqrt(3) / 6) and abs(float(5 * sp.sqrt(3) / 6) - 1.443) < 1e-3)
# 乱数の抜き取り：[0, T] で a の値が最大値をこえない
ok = True
for _ in range(2000):
    tt = random.random()
    ok &= float(aT.subs({H: 1, T: 1, t: tt})) <= float(amax.subs({H: 1, T: 1})) + 1e-12
check("発展3 (2) 乱数 2000 点で a(t) ≤ a_max", ok)
# (3) 数値 H = 64 m、T = 16 s、60 kg、g = 9.8。丸める前の値（√3 そのまま）と、問題文の √3 = 1.732 の両方で、書いた桁まで合うか
amax_n = 10 * math.sqrt(3) * 64 / (3 * 16**2)
check("発展3 (3) 速さの最大 7.5 m/s", float(sp.Rational(15, 8) * 64 / 16) == 7.5)
check("発展3 (3) 加速度の最大 1.443 m/s²", round(amax_n, 3) == 1.443 and round(10 * 1.732 / 12, 3) == 1.443)
check(f"発展3 (3) 体重計の最大 675 N・最小 501 N（丸める前 {60 * (9.8 + amax_n):.2f}・{60 * (9.8 - amax_n):.2f}）", all((round(60 * (9.8 + am)), round(60 * (9.8 - am))) == (675, 501) for am in (amax_n, 1.443)))
check("発展3 (3) 最大・最小の時刻 3.4 s・12.6 s", round((3 - math.sqrt(3)) * 16 / 6, 1) == 3.4 and round((3 + math.sqrt(3)) * 16 / 6, 1) == 12.6 and round((3 - 1.732) * 16 / 6, 1) == 3.4)
check("発展3 (3) 15 s では 256/225 ≈ 1.14 倍で 1.64 m/s² > 1.5（上がれない）", round(256 / 225, 2) == 1.14 and round(amax_n * 256 / 225, 2) == 1.64 and amax_n * 256 / 225 > 1.5)
check("発展3 (3) 1.5 m/s² 以下にできる最短は T² ≥ 246.3、約 15.7 s", round(10 * math.sqrt(3) * 64 / 4.5, 1) == 246.3 and round(math.sqrt(10 * math.sqrt(3) * 64 / 4.5), 1) == 15.7)
check("発展3 もう一歩 加速度の変わる割合も両端で0：x = H(35τ⁴ − 84τ⁵ + 70τ⁶ − 20τ⁷)、最大の速さ 35H/(16T)",
      (lambda X: eq(X.subs(t, T), H) and all(eq(sp.diff(X, t, n).subs(t, 0), 0) and eq(sp.diff(X, t, n).subs(t, T), 0) for n in (1, 2, 3)) and eq(sp.diff(X, t).subs(t, T / 2), sp.Rational(35, 16) * H / T))(
          H * (35 * (t / T) ** 4 - 84 * (t / T) ** 5 + 70 * (t / T) ** 6 - 20 * (t / T) ** 7)))

qs = sp.symbols("q1 q2 q3")
arev = sum(q * t ** (i + 1) for i, q in enumerate(qs))
solr = sp.solve([arev.subs(t, T), sp.integrate(arev, (t, 0, T)), sp.integrate(t * arev, (t, 0, T)) - H], qs, dict=True)[0]
arev = sp.expand(arev.subs(solr))
check("発展3 誤り1 重みを逆にすると a の符号がすべて反対になり、x(T) = −H", eq(arev, -aT) and eq(sp.integrate((T - t) * arev, (t, 0, T)), -H))
check("発展3 誤り2 a(T/4) = (45/8) H/T² ≈ 5.6 H/T² は最大（約 5.8 H/T²）より小さく、そこでの導関数は −7.5 H/T³", eq(aT.subs(t, T / 4), sp.Rational(45, 8) * H / T**2) and round(45 / 8, 1) == 5.6 and round(10 / math.sqrt(3), 1) == 5.8 and eq(sp.diff(aT, t).subs(t, T / 4), -sp.Rational(15, 2) * H / T**3))
check("発展3 誤り3 N = m(g − a) とすると、動き出し（a > 0）で N が 588 N より小さくなる", float(aT.subs({H: 64, T: 16, t: 1})) > 0 and 60 * (9.8 - float(aT.subs({H: 64, T: 16, t: 1}))) < 588 < 60 * (9.8 + float(aT.subs({H: 64, T: 16, t: 1}))))
check("発展3 確かめ 速さの最大は平均 H/T の 1.875 倍、止まっているとき 588 N", float(sp.Rational(15, 8)) == 1.875 and abs(60 * 9.8 - 588) < 1e-9)

# ══ 発展4　加速度の上限と、いちばん早く着く走り方 ══════════════
check("発展4 (1) 半分加速・半分減速：D = A (T0/2)² → T0 = 2√(D/A)", eq(A * (2 * sp.sqrt(D / A) / 2) ** 2, D))
gmin = sp.Piecewise((A * t, t <= T / 2), (A * (T - t), True))
check("発展4 (2) ∫_0^T A min(t, T − t) dt = A T²/4", eq(sp.integrate(A * t, (t, 0, T / 2)) + sp.integrate(A * (T - t), (t, T / 2, T)), A * T**2 / 4))
# 乱数の抜き取り：|a| ≤ A、v(0) = v(T) = 0 の走り方をたくさん作り、D ≤ A T²/4 を確かめる
ok = True
for _ in range(300):
    n = 400
    acc = [random.uniform(-1, 1) for _ in range(n)]
    mean = sum(acc) / n
    acc = [ai - mean for ai in acc]  # v(T) = 0
    sc = max(abs(ai) for ai in acc)
    acc = [ai / sc for ai in acc]  # |a| ≤ 1
    dt_ = 1.0 / n
    vcur, dist = 0.0, 0.0
    for ai in acc:
        dist += vcur * dt_ + ai * dt_**2 / 2
        vcur += ai * dt_
    ok &= dist <= 0.25 + 1e-12 and abs(vcur) < 1e-9
check("発展4 (2) 乱数で作った 300 通りの走り方で、どれも D ≤ A T²/4（A = T = 1）", ok)
check("発展4 (3) 台形の面積 V (T − V/A)、D ≤ V T − V²/A → T ≥ D/V + V/A",
      eq(sp.integrate(A * t, (t, 0, V / A)) + V * (T - 2 * V / A) + sp.integrate(A * (T - t), (t, T - V / A, T)), V * (T - V / A)))
check("発展4 (3) D = V²/A のとき D/V + V/A = 2√(D/A)（2つの式がつながる）", eq((D / V + V / A).subs(D, V**2 / A), 2 * sp.sqrt((V**2 / A) / A)))
check("発展4 (3) 2√(D/A) ≤ D/V + V/A（相加平均と相乗平均）", eq((D / V + V / A) - 2 * sp.sqrt(D / A), (sp.sqrt(D / V) - sp.sqrt(V / A)) ** 2))
check("発展4 (3) 数値 D = 1600 m、A = 1、V = 20：T0 = 80 s（最高 40 m/s）、上限ありで 100 s", 2 * math.sqrt(1600 / 1) == 80 and math.sqrt(1 * 1600) == 40 and 1600 / 20 + 20 / 1 == 100 and 20**2 / 1 <= 1600)
check("発展4 誤り2 v ≤ At だけなら T ≥ √(2D/A) = √3200 ≈ 57 s（< 80 s）で、時刻 T の速さも約 57 m/s", round(math.sqrt(2 * 1600 / 1.0)) == 57 and eq(A * sp.sqrt(2 * D / A), sp.sqrt(2 * A * D)))
check("発展4 誤り3 A = 1、V = 20、T = 30：平らな部分 −10 s、台形の式 200 m、屋根の面積 225 m", 30 - 2 * 20 == -10 and 20 * 30 - 20**2 == 200 and 30**2 / 4 == 225)
check("発展4 (3) T < 2V/A では、台形の式と屋根の面積の差は A(T/2 − V/A)² で、いつも小さく出る", eq(A * T**2 / 4 - (V * T - V**2 / A), A * (T / 2 - V / A) ** 2))
check("発展4 確かめ 台形は 200 + 1200 + 200 = 1600 m、三角形は 800 × 2 = 1600 m", 0.5 * 20 * 20 + 20 * 60 + 0.5 * 20 * 20 == 1600 and 2 * 0.5 * 40 * 40 == 1600)
def dmax_ab(TT, AA, BB, n=20000):  # 屋根 min(At, B(T − t)) の面積（数値）
    hh_ = TT / n
    return sum(min(AA * (i + 0.5) * hh_, BB * (TT - (i + 0.5) * hh_)) for i in range(n)) * hh_
check("発展4 もう一歩 A = 1、B = 3、D = 100 で T = √(2D(1/A + 1/B)) のとき屋根の面積がちょうど D", abs(dmax_ab(math.sqrt(200 * (1 + 1 / 3)), 1, 3) - 100) < 1e-4)
check("発展4 もう一歩 加速 A・減速 B なら T ≥ √(2D(1/A + 1/B))（A = B で 2√(D/A)）", eq(sp.sqrt(2 * D * (1 / A + 1 / A)), 2 * sp.sqrt(D / A)))

# ══ 発展5　山の頂上には着かない ════════════════════════════════════
U5 = x**3 - 3 * x**2
check("発展5 (1) E = (1/2)·2·2² + U(2) = 0", sp.Rational(1, 2) * 2 * 4 + U5.subs(x, 2) == 0)
check("発展5 (1) U' = 3x(x − 2)：頂上 x = 0（U = 0）、谷 x = 2（U = −4）", eq(sp.diff(U5, x), 3 * x * (x - 2)) and U5.subs(x, 0) == 0 and U5.subs(x, 2) == -4)
check("発展5 (1) E − U = x²(3 − x)、折り返し点 x = 3（U'(3) = 9 ≠ 0）", eq(0 - U5, x**2 * (3 - x)) and sp.diff(U5, x).subs(x, 3) == 9)
check("発展5 (1) (1/2)·2·V² = E − U → |V| = |x|√(3 − x)", eq(sp.Rational(1, 2) * 2 * (x * sp.sqrt(3 - x)) ** 2, x**2 * (3 - x)))
check("発展5 (1) x = 2 で |V| = 2 m/s", (2 * sp.sqrt(3 - 2)) == 2)
check("発展5 (1) x ≤ 3 なら U(x) ≤ 0（動ける範囲は x ≤ 3）", all(float(U5.subs(x, xx)) <= 1e-12 for xx in [-5, -1, -0.1, 0, 0.5, 1, 2, 2.9, 3]))
t23 = simpson(lambda z: 2 / (3 - z * z), 0.0, 1.0)  # x = 3 − w² と置換すると ∫_0^1 2 dw/(3 − w²)
check("発展5 (2) 置換した積分は (1/√3)·(2 + √3 の自然対数)", abs(t23 - math.log(2 + math.sqrt(3)) / math.sqrt(3)) < 1e-9)
check("発展5 (2) x = 2 → 3 の時間 = (1/√3)·(2 + √3 の自然対数) ≈ 0.760 s で、2/3 と 1 のあいだ", abs(float(t23) - 0.7603) < 1e-4 and 2 / 3 < float(t23) < 1)
check("発展5 (2) ∫_2^(3−δ) dx/√(3 − x) = 2 − 2√δ", eq(sp.integrate(1 / sp.sqrt(3 - x), (x, 2, 3 - sp.Symbol("delta", positive=True))), 2 - 2 * sp.sqrt(sp.Symbol("delta", positive=True))))
f5 = lambda z: 1 / (z * math.sqrt(3 - z))  # noqa: E731
ok = True
for n in range(1, 9):
    tn5 = simpson(f5, 2.0 ** (1 - n), 2.0, 4000 * n)
    ok &= n / (2 * math.sqrt(3)) <= tn5 <= n
check("発展5 (3) n = 1〜8 で n/(2√3) ≤ t_n ≤ n（数値積分）", ok)
check("発展5 (3) 半分ずつの区間で ∫ dx/x ≥ 1/2（長さ ÷ 右端）、≤ 1（長さ ÷ 左端）", all(sp.Rational(1, 2) <= sp.integrate(1 / x, (x, sp.Rational(1, 2**kk), sp.Rational(2, 2**kk))) <= 1 for kk in range(6)))
gap = simpson(f5, 2.0**-12, 2.0**-11, 4000)
check("発展5 もう一歩 頂上の近くで半分になる時間 → (2 の自然対数)/√3 ≈ 0.40 s", abs(gap - math.log(2) / math.sqrt(3)) < 1e-3 and abs(math.log(2) / math.sqrt(3) - 0.400) < 1e-3)
# 運動を小さな刻みで追う：x = 2 から左へ、速さ 2。頂上の左（x < 0）には入らない
y, tt, ok5 = [2.0, -2.0], 0.0, True
for _ in range(200):
    y = rk4(lambda a, b: [b[1], -(3 * b[0] ** 2 - 6 * b[0]) / 2], y, tt, tt + 0.05, 50)
    tt += 0.05
    ok5 &= y[0] > 0
check(f"発展5 運動を 10 s 追っても x > 0（頂上に着かない、10 s 後 x ≈ {y[0]:.1e}）", ok5)
y = rk4(lambda a, b: [b[1], -(3 * b[0] ** 2 - 6 * b[0]) / 2], [2.0, 2.0], 0.0, float(t23), 200000)
check("発展5 (2) x = 2 から右へ 0.760 s 進むと x ≈ 3、速さ ≈ 0（折り返し点に着く）", abs(y[0] - 3) < 1e-6 and abs(y[1]) < 1e-2)

check("発展5 確かめ x = 1 で運動エネルギー (1/2)·2·(√2)² = 2 J = E − U(1)", 0 - U5.subs(x, 1) == 2)
check("発展5 (3) 半分にかかる時間の下限 1/(2√3) ≈ 0.29 s", abs(1 / (2 * math.sqrt(3)) - 0.2887) < 1e-4)

check("発展5 (3) 折り返し点の近く (E − U)/d → 9、頂上の近く (E − U)/d² → 3", sp.limit((x**2 * (3 - x)) / (3 - x), x, 3) == 9 and sp.limit((x**2 * (3 - x)) / x**2, x, 0) == 3)
check("発展5 確かめ 2/(3 − w²) は 0 ≤ w ≤ 1 で 2/3 以上1以下", sp.Rational(2, 3) == (2 / (3 - w**2)).subs(w, 0) and (2 / (3 - w**2)).subs(w, 1) == 1 and all(2 / 3 <= 2 / (3 - (i / 50) ** 2) <= 1 for i in range(51)))
dd_ = sp.Symbol("delta", positive=True)
check("発展5 誤り2 ∫_δ^1 dd/√d = 2 − 2√δ → 2、∫ dd/d は δ を半分にするたびに 1/2 以上増える", eq(sp.integrate(1 / sp.sqrt(x), (x, dd_, 1)), 2 - 2 * sp.sqrt(dd_)) and sp.integrate(1 / x, (x, dd_ / 2, dd_)).simplify() >= sp.Rational(1, 2))
one = [simpson(f5, 2.0**-kk, 2.0 ** (1 - kk), 4000) for kk in range(0, 14)]
check(f"発展5 誤り3 左の端の値だと1つの区間に 1/√3 ≈ 0.58 s 以上となるが、本当の値は {one[0]:.3f} s、頂上の近くで {one[-1]:.3f} s", round(1 / math.sqrt(3), 2) == 0.58 and round(one[-1], 2) == 0.40 and all(o < 1 / math.sqrt(3) for o in one))

# ══ 総合1　バンジージャンプを設計する ══════════════════════════════
kap = sp.symbols("kappa", positive=True)
gn, mn1, Ln = 9.8, 60.0, 20.0
check("総合1 (1) ひもが張る時刻 √(2L/g) ≈ 2.02 s、速さ √(2gL) ≈ 19.8 m/s", abs(math.sqrt(2 * Ln / gn) - 2.020) < 1e-3 and abs(math.sqrt(2 * gn * Ln) - 19.80) < 0.01)
Uin = -m * g * x
Uout = -m * g * x + k * (x - L) ** 2 / 2
check("総合1 (2) U = −∫_0^x F：x > L で −mgx + k(x − L)²/2", eq(-(sp.integrate(m * g, (s, 0, L)) + sp.integrate(m * g - k * (s - L), (s, L, x))), Uout))
check("総合1 (2) x = L で値も傾きもつながる", eq(Uin.subs(x, L), Uout.subs(x, L)) and eq(sp.diff(Uin, x).subs(x, L), sp.diff(Uout, x).subs(x, L)))
smax = sp.solve(sp.Eq(Uout, 0), x)
xmax_formula = L * (1 + (1 + sp.sqrt(1 + 2 * kap)) / kap)
check("総合1 (3) U(x_max) = 0 の解の1つが L(1 + (1 + √(1 + 2κ))/κ)（κ = kL/(mg)）", any(eq(sp.simplify(r.subs(k, kap * m * g / L)), xmax_formula) for r in smax))
check("総合1 (3) もう1つの解は L より小さい（ひもがたるんだ範囲なので使わない）", any(sp.simplify(r.subs(k, kap * m * g / L) - L).subs({kap: 4, L: 1}) < 0 for r in smax))
xe = L + m * g / k
check("総合1 (4) F = 0 の位置 L + mg/k", eq(sp.solve(sp.Eq(m * g - k * (x - L), 0), x)[0], xe))
vmax2 = sp.simplify(-2 * Uout.subs(x, xe) / m)
check("総合1 (4) v_max² = 2gL + m g²/k = gL(2 + 1/κ)", eq(vmax2, 2 * g * L + m * g**2 / k) and eq(vmax2.subs(k, kap * m * g / L), g * L * (2 + 1 / kap)))
amin = sp.simplify((m * g - k * (xmax_formula.subs(kap, k * L / (m * g)) - L)) / m)
check("総合1 (5) いちばん下の加速度 = −g√(1 + 2κ)", eq(sp.simplify(amin.subs(k, kap * m * g / L)), -g * sp.sqrt(1 + 2 * kap)))
check("総合1 (6) √(1 + 2κ) ≤ 3 ⇔ κ ≤ 4 → k ≤ 4mg/L = 117.6 N/m", sp.solve(sp.sqrt(1 + 2 * kap) - 3, kap) == [4] and abs(4 * mn1 * gn / Ln - 117.6) < 1e-9)
check("総合1 (6) κ = 4：x_max = 2L = 40 m、速さ最大の位置 5L/4 = 25 m", eq(xmax_formula.subs(kap, 4), 2 * L) and eq(xe.subs(k, 4 * m * g / L), sp.Rational(5, 4) * L))
check("総合1 (6) κ = 4：v_max = (3/2)√(gL) = 21 m/s（√(9.8×20) = 14）", eq(sp.sqrt(g * L * (2 + sp.Rational(1, 4))), sp.Rational(3, 2) * sp.sqrt(g * L)) and abs(1.5 * math.sqrt(gn * Ln) - 21.0) < 1e-9)
# (7) a-x グラフの面積
a_in, a_out = g, g - 4 * g / L * (x - L)
area = sp.integrate(a_in, (x, 0, L)) + sp.integrate(a_out, (x, L, x))
check("総合1 (7) a-x グラフの 0 から x までの面積 = V(x)²/2（x > L）", eq(area, sp.simplify(-Uout.subs(k, 4 * m * g / L) / m)))
check("総合1 (7) a = 0 の位置 5L/4、そこまでの面積 9gL/8、2L までの面積 0", eq(sp.solve(a_out, x)[0], sp.Rational(5, 4) * L) and eq(area.subs(x, sp.Rational(5, 4) * L), sp.Rational(9, 8) * g * L) and eq(area.subs(x, 2 * L), 0))
check("総合1 (7) 長方形 gL ＋ 三角形 gL/8 − 三角形 9gL/8 = 0", eq(g * L + g * L / 8 - sp.Rational(1, 2) * sp.Rational(3, 4) * L * 3 * g, 0))
check("総合1 (8) 金具が受ける力の最大 k(x_max − L) = mg(1 + √(1 + 2κ))、κ = 4 で 4mg = 2352 N ≈ 2.4×10³ N",
      eq(kap * m * g / L * (xmax_formula - L), m * g * (1 + sp.sqrt(1 + 2 * kap))) and eq((1 + sp.sqrt(1 + 2 * kap)).subs(kap, 4), 4) and close(4 * mn1 * gn, 2352))
check("総合1 (8) κ → 0 で最大の力は 2mg に近づき、κ > 0 ではいつも 2mg より大きい", sp.limit(1 + sp.sqrt(1 + 2 * kap), kap, 0) == 2 and all(1 + math.sqrt(1 + 2 * q) > 2 for q in (1e-6, 0.01, 0.5, 4, 100)))
check("総合1 (8) (1/2)ks² = mg(L + s) → ks/2 = mg(L + s)/s > mg", all(close(0.5 * q * sq, (1 + sq) / sq) and (1 + sq) / sq > 1 for q in (0.05, 0.5, 4, 30) for sq in [(1 + math.sqrt(1 + 2 * q)) / q]))
# 運動を小さな刻みで追う（κ = 4）
kn = 4 * mn1 * gn / Ln


def bungee(tt, y):
    xx, vv_ = y
    f = mn1 * gn - (kn * (xx - Ln) if xx > Ln else 0.0)
    return [vv_, f / mn1]


y, tt, vbest, xbest, xlow, amax_n, tlow = [0.0, 0.0], 0.0, 0.0, 0.0, 0.0, 0.0, 0.0
dt = 1e-4
while True:
    yn = rk4(bungee, y, tt, tt + dt, 1)
    tt += dt
    if yn[1] > vbest:
        vbest, xbest = yn[1], yn[0]
    if yn[1] < 0:
        xlow, tlow = yn[0], tt
        break
    y = yn
check(f"総合1 数値 κ = 4 で追うと、最大の速さ {vbest:.3f} m/s（x = {xbest:.2f} m）、いちばん下 {xlow:.3f} m", abs(vbest - 21) < 1e-3 and abs(xbest - 25) < 0.01 and abs(xlow - 40) < 1e-2)
for kq in (0.05, 0.5, 12.0):  # κ をいろいろに変えて運動を追い、最大の力・最大の速さ・いちばん下を式と比べる
    kk_ = kq * mn1 * gn / Ln
    yq, vb = [0.0, 0.0], 0.0
    dq = 2e-3 / math.sqrt(1 + kq)
    while yq[1] >= 0:
        vb = max(vb, yq[1])
        yl = yq
        yq = rk4(lambda a_, b_: [b_[1], gn - (kk_ / mn1 * (b_[0] - Ln) if b_[0] > Ln else 0.0)], yq, 0, dq, 1)
    fq = kk_ * (max(yl[0], yq[0]) - Ln)
    R_ = math.sqrt(1 + 2 * kq)
    check(f"総合1 (3)(4)(8) κ = {kq} で追うと、最大の力 {fq / (mn1 * gn):.4f} mg（式 {1 + R_:.4f}）、最大の速さも式と一致",
          abs(fq / (mn1 * gn) - (1 + R_)) < 1e-3 and fq > 2 * mn1 * gn and abs(vb - math.sqrt(gn * Ln * (2 + 1 / kq))) < 1e-2)
check("総合1 誤り1 κ = 4 で、x = L の速さ 19.8 m/s は最大の 21 m/s より小さく、x = L での合力は mg（0でない）", round(math.sqrt(2 * gn * Ln), 1) == 19.8 and 19.8 < 21 and eq((m * g - k * (x - L)).subs(x, L), m * g))
check("総合1 誤り2 U = −mgx + (1/2)kx² とすると x = L の傾きは −mg + kL（κ = 4 で +3mg）", eq(sp.diff(-m * g * x + k * x**2 / 2, x).subs(x, L).subs(k, 4 * m * g / L), 3 * m * g))
check("総合1 誤り3 U の傾きの大きさは x_max でいちばん大きい（κ = 4 で 3mg、出発では mg）", eq(sp.diff(Uout, x).subs(x, 2 * L).subs(k, 4 * m * g / L), 3 * m * g))
check(f"総合1 もう一歩 張ってからいちばん下まで ≈ 1.4 s（数値 {tlow - math.sqrt(2 * Ln / gn):.3f} s）、全体で ≈ 3.4 s", abs(tlow - math.sqrt(2 * Ln / gn) - (math.pi - math.acos(1 / 3)) / 1.4) < 1e-3 and abs(tlow - 3.39) < 0.01)

# ══ 総合2　近づくと押し返し、離れると引き寄せる力 ════════════════
U2 = al / x**4 - be / x**2
F2 = sp.simplify(-sp.diff(U2, x))
check("総合2 (1) F = 4α/x⁵ − 2β/x³", eq(F2, 4 * al / x**5 - 2 * be / x**3))
xs0 = sp.sqrt(2 * al / be)
check("総合2 (1) F = 0 の位置 x0 = √(2α/β)", eq(F2.subs(x, xs0), 0))
check("総合2 (1) x < x0 で押し返し、x > x0 で引き寄せる（F = (2/x⁵)(2α − βx²)）", eq(F2, 2 * (2 * al - be * x**2) / x**5))
check("総合2 (2) U(x0) = −β²/(4α)", eq(U2.subs(x, xs0), -be**2 / (4 * al)))
check("総合2 (2) U(x) − U(x0) = β²(x² − x0²)²/(4α x⁴) ≥ 0（x0 でいちばん小さい）", eq(U2 - U2.subs(x, xs0), be**2 * (x**2 - xs0**2) ** 2 / (4 * al * x**4)))
check("総合2 (2) U = 0 の位置 √(α/β) = x0/√2", eq(U2.subs(x, sp.sqrt(al / be)), 0) and eq(sp.sqrt(al / be), xs0 / sp.sqrt(2)))
Ue = eps * ((x0 / x) ** 4 - 2 * (x0 / x) ** 2)
check("総合2 (3) α = ε x0⁴、β = 2ε x0² とおくと同じ U（ε = β²/(4α)、x0 = √(2α/β)）",
      eq(Ue.subs({eps: be**2 / (4 * al), x0: xs0}), U2))
ee_ = sp.symbols("e", real=True)
uin = 1 / (1 + sp.sqrt(1 + ee_))
uout = 1 / (1 - sp.sqrt(1 + ee_))
check("総合2 (4) e u² + 2u − 1 = 0 の解 u = 1/(1 ± √(1 + e))", eq(sp.simplify(ee_ * uin**2 + 2 * uin - 1), 0) and eq(sp.simplify(ee_ * uout**2 + 2 * uout - 1), 0))
Eg = sp.symbols("E", real=True)
check("総合2 (4) E x⁴ + β x² − α = 0 を x² について解いた形と一致",
      eq(sp.simplify((sp.Rational(1, 1) / (1 + sp.sqrt(1 + Eg * 4 * al / be**2))) * 2 * al / be - (-be + sp.sqrt(be**2 + 4 * al * Eg)) / (2 * Eg)), 0))
check("総合2 (4) E = −3ε/4：x² = (2/3) x0²、2 x0²", eq(uin.subs(ee_, sp.Rational(-3, 4)), sp.Rational(2, 3)) and eq(uout.subs(ee_, sp.Rational(-3, 4)), 2))
check("総合2 (4) E = −3ε/4 の2つの位置で U = E", eq(Ue.subs(x, x0 * sp.sqrt(sp.Rational(2, 3))), -sp.Rational(3, 4) * eps) and eq(Ue.subs(x, x0 * sp.sqrt(2)), -sp.Rational(3, 4) * eps))
check("総合2 (4) E = 0 の内側の折り返し点 x0/√2、E = 3ε で x0/√3", eq(uin.subs(ee_, 0), sp.Rational(1, 2)) and eq(uin.subs(ee_, 3), sp.Rational(1, 3)))
check("総合2 (4) E → −ε で2つの位置は x0 に寄る", eq(uin.subs(ee_, -1), 1) and eq(uout.subs(ee_, -1), 1))
Jmin = sp.sqrt(2 * m * eps)
check("総合2 (5) 逃げる条件 J²/(2m) ≥ ε → J ≥ √(2mε) = β√(m/(2α))", eq(Jmin.subs(eps, be**2 / (4 * al)), be * sp.sqrt(m / (2 * al))))
check("総合2 (6) J/2 なら運動エネルギー ε/4、E = −3ε/4", eq((Jmin / 2) ** 2 / (2 * m) - eps, -sp.Rational(3, 4) * eps))
check("総合2 (6) 内側へ x0 − x0√(2/3) ≈ 0.18 x0、外側へ x0√2 − x0 ≈ 0.41 x0", abs(1 - math.sqrt(2 / 3) - 0.1835) < 1e-4 and abs(math.sqrt(2) - 1 - 0.4142) < 1e-4)
Fe = sp.simplify(-sp.diff(Ue, x))
x1s = sp.solve(sp.diff(Fe, x), x)
check("総合2 (7) 引き寄せる力がいちばん強い位置 x1 = x0√(5/3)", any(eq(r, x0 * sp.sqrt(sp.Rational(5, 3))) for r in x1s))
Fmax_attr = sp.simplify(-Fe.subs(x, x0 * sp.sqrt(sp.Rational(5, 3))))
check("総合2 (7) その大きさ (24√15/125) ε/x0 ≈ 0.74 ε/x0", eq(Fmax_attr, 24 * sp.sqrt(15) / 125 * eps / x0) and abs(float(24 * sp.sqrt(15) / 125) - 0.7436) < 1e-4)
check("総合2 (7) 0.74（書いた桁）、x1 ≈ 1.29 x0", round(24 * math.sqrt(15) / 125, 2) == 0.74 and round(math.sqrt(5 / 3), 2) == 1.29)
check("総合2 (7) α・β で書くと (4β/5)·(3β/(10α))^(3/2)", eq(Fmax_attr.subs({eps: be**2 / (4 * al), x0: xs0}), sp.Rational(4, 5) * be * (3 * be / (10 * al)) ** sp.Rational(3, 2)))
ok = True
for _ in range(2000):
    xx = random.uniform(0.3, 6.0)
    ok &= float(-Fe.subs({eps: 1, x0: 1, x: xx})) <= float(Fmax_attr.subs({eps: 1, x0: 1})) + 1e-12
check("総合2 (7) 乱数 2000 点で、引き寄せる力はどこでもその大きさ以下", ok)
check("総合2 (7) ゆっくり引いて x0 から遠くまで運ぶ仕事 = ∫_x0^∞ (−F) dx = ε", eq(sp.integrate(-Fe, (x, x0, sp.oo)), eps))
# (8) 数値 ε = 4.5e-19 J、x0 = 1.0e-10 m、m = 2.5e-26 kg、√15 ≈ 3.87
en, xn0, mm = 4.5e-19, 1.0e-10, 2.5e-26
check("総合2 (8) J = √(2mε) = 1.5×10^-22 N·s、そのときの速さ 6.0×10^3 m/s", close(math.sqrt(2 * mm * en), 1.5e-22) and close(math.sqrt(2 * en / mm), 6.0e3))
check("総合2 (8) 切るのに要る力 3.3×10^-9 N（丸める前の値でも、√15 = 3.87 の 0.743 でも）", round(24 * 3.87 / 125, 3) == 0.743 and all(round(q * en / xn0 * 1e9, 1) == 3.3 for q in (24 * math.sqrt(15) / 125, 0.743)))
# 運動を小さな刻みで追う（ε = x0 = m = 1、J/2 で押す → 0.8165 と 1.4142 のあいだを行き来）
v0 = math.sqrt(2.0) / 2
y, lo, hi = [1.0, v0], 1.0, 1.0
for _ in range(400):
    y = rk4(lambda a, b: [b[1], 4 * (b[0] ** -5 - b[0] ** -3)], y, 0.0, 0.02, 40)
    lo, hi = min(lo, y[0]), max(hi, y[0])
check(f"総合2 数値 J/2 で押すと {lo:.4f} x0 〜 {hi:.4f} x0 を行き来（√(2/3) = 0.8165、√2 = 1.4142）", abs(lo - math.sqrt(2 / 3)) < 1e-3 and abs(hi - math.sqrt(2)) < 1e-3)

# (4) E ≥ 0 で、はじめ内向き：内側で1回だけ折り返して遠ざかる。はじめ外向き：折り返さない
for Eq_ in (0.0, 0.5, 3.0):
    for sgn in (-1, 1):
        y, turns, prev, lo_ = [1.0, sgn * math.sqrt(2 * (Eq_ + 1))], 0, sgn, 1.0
        for _ in range(3000):
            y = rk4(lambda a, b: [b[1], 4 * (b[0] ** -5 - b[0] ** -3)], y, 0.0, 0.02, 10)
            lo_ = min(lo_, y[0])
            now = 1 if y[1] > 0 else -1
            turns += now != prev
            prev = now
        want = 1 / math.sqrt(1 + math.sqrt(1 + Eq_))
        check(f"総合2 (4) E = {Eq_}ε、はじめ{'外' if sgn > 0 else '内'}向き：折り返し {turns} 回、最後は x = {y[0]:.1f} x0 で外向き",
              turns == (0 if sgn > 0 else 1) and y[1] > 0 and y[0] > 8 and (sgn > 0 or abs(lo_ - want) < 1e-2))
wrongF = -(4 * al / x**5 + 2 * be / x**3)
check("総合2 誤り1 α/x⁴ の導関数の符号を落とすと F はどこでも負（つり合いの位置がない）", all(float(wrongF.subs({al: 1, be: 2, x: q})) < 0 for q in (0.1, 0.5, 1, 2, 10)))
check("総合2 誤り2 U(2x0) = ε(1/16 − 1/2) = −7ε/16 ≠ −3ε/4", eq(Ue.subs(x, 2 * x0), -sp.Rational(7, 16) * eps))
check("総合2 誤り3 ε/x0 は、要る力 0.74 ε/x0 より大きい", 24 * math.sqrt(15) / 125 < 1)
check("総合2 (6) 外側の幅は内側の幅の2倍以上", (math.sqrt(2) - 1) / (1 - math.sqrt(2 / 3)) > 2)
check("総合2 確かめ 3.3×10^-9 N × x0 = 3.3×10^-19 J は ε = 4.5×10^-19 J と同じくらい、K = ε", close(0.5 * mm * 6.0e3**2, en) and 0.5 < 3.3e-19 / en < 2)

print("すべて OK" if ok_all else "NG があります")
