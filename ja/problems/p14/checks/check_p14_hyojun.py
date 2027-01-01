#!/usr/bin/env python3
"""問題集 第14巻「解析力学Ⅲ」標準1〜9 の検算（乙）。
問題文の答え・解説の要になる途中の結果・「よくある誤り」の値・確かめとヒントの中の数値・図の中の数値を、
解説の式をなぞらずに確かめる。式は SymPy で、値は数値（小さな時間の刻みで運動を追う計算、数値積分、乱数）で確かめる。
使い方: python3 -B ja/problems/p14/checks/check_p14_hyojun.py   （各行が OK なら合格）"""
import math
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


def close(a, b, rel=1e-6, abs_=1e-9):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def shown(val, txt):
    """原稿に書いた小数 txt（文字列）が、丸める前の値 val を、その桁で四捨五入したものになっているか。"""
    d = Decimal(str(sp.N(val, 30)))
    return d.quantize(Decimal(txt), rounding=ROUND_HALF_UP) == Decimal(txt)


def pb(f, g, qs, ps):
    """ポアソン括弧（本編 第4節の符号）"""
    return sum(sp.diff(f, a_) * sp.diff(g, b_) - sp.diff(f, b_) * sp.diff(g, a_) for a_, b_ in zip(qs, ps))


R_ = sp.Rational
m, w, k, g, t, E, al, Om, a, b, U0, eps = sp.symbols("m omega k g t E alpha Omega a b U_0 epsilon", positive=True)
q, p, x, y, px, py, Q, P, v = sp.symbols("q p x y p_x p_y Q P v", real=True)
rng = np.random.default_rng(14)

# ── 標準1　ルジャンドル変換は「いちばん大きいすきま」 ─────────────
f1 = lambda s: 0.3 * s * s + 0.25  # noqa: E731  図1の関数
xs = np.linspace(-1, 5, 600001)
gap = 1.2 * xs - f1(xs)
check("標準1(1) 図1：f = 0.3x²+0.25、p = 1.2 で、すきまの最大は x = 2（f' = p）、最大値 0.95 = g(p)", abs(xs[gap.argmax()] - 2) < 1e-5 and close(gap.max(), 0.95, 1e-9) and close(0.6 * 2, 1.2))
check("標準1(1) 図1：傾き p の接線 y = 1.2x − 0.95 は (2, f(2)) で接し、縦軸と −g(p) で交わる", close(1.2 * 2 - 0.95, f1(2)) and np.all(f1(xs) - (1.2 * xs - 0.95) >= -1e-12))
okm = True
for name_f in (lambda s: np.exp(s), lambda s: s**4 / 4 + s**2, lambda s: np.cosh(s)):
    X = rng.uniform(-1.5, 1.5, 300)
    grid = np.linspace(-3, 3, 60001)
    fg = name_f(grid)
    for xx in X[:40]:
        h_ = 1e-6
        pp = float((name_f(xx + h_) - name_f(xx - h_)) / (2 * h_))
        gp = float((pp * grid - fg).max())
        okm &= abs(gp - (pp * xx - name_f(xx))) < 1e-6 and np.all(pp * X <= name_f(X) + gp + 1e-7)
check("標準1(1) e^x、x⁴/4+x²、cosh x でも、すきまの最大値 = px − f（f' = p の点）で、px ≤ f + g（乱数の x、p）", okm)
xp, pp_, A_ = sp.symbols("x_p p_p A", positive=True)
okg = all(close(pv * pv ** (1 / (av - 1)) - (pv ** (1 / (av - 1))) ** av / av, pv ** (av / (av - 1)) / (av / (av - 1)), 1e-12) for av in (1.3, 2, 3, 4.5) for pv in (0.2, 1, 3.7))
check("標準1(2) f = x^a/a → g = p^b/b、b = a/(a−1)、1/a + 1/b = 1", okg and zero(1 / A_ + (A_ - 1) / A_ - 1) and zero(1 + 1 / (A_ - 1) - A_ / (A_ - 1)))
g3 = lambda s: R_(2, 3) * s ** R_(3, 2)  # noqa: E731
check("標準1(2) a = 3：(2,1) で 2 と 10/3 ≈ 3.3、(2,4) で 8 = 8", R_(8, 3) + g3(1) == R_(10, 3) and shown(R_(10, 3), "3.3") and R_(8, 3) + g3(4) == 8)
Xr, Yr = rng.uniform(0.01, 4, 5000), rng.uniform(0.01, 12, 5000)
check("標準1(2) xy ≤ x³/3 + (2/3)y^(3/2)（乱数）、等号は y = x²", np.all(Xr**3 / 3 + 2 / 3 * Yr**1.5 - Xr * Yr > -1e-12) and close(1.7**3 / 3 + 2 / 3 * (1.7**2) ** 1.5, 1.7 * 1.7**2))
for (X_, Y_) in ((2, 1), (2, 4), (1, 3)):
    fa = quad(lambda s: s * s, 0, X_)[0]
    ga = quad(lambda s: math.sqrt(s), 0, Y_)[0]
    check(f"標準1(3) 図2 (x,p) = ({X_},{Y_})：曲線の下 f = x³/3、左 g = (2/3)p^(3/2)、和 − xp = {fa + ga - X_ * Y_:.3f} ≥ 0", close(fa, X_**3 / 3) and close(ga, 2 / 3 * Y_**1.5) and fa + ga - X_ * Y_ >= -1e-9)
U_ = sp.symbols("U", real=True)
check("標準1(4) pv − mv²/2 + U = p²/2m + U − (m/2)(v − p/m)²", zero(p * v - m * v**2 / 2 + U_ - (p**2 / (2 * m) + U_ - m / 2 * (v - p / m) ** 2)))
check("標準1(4) v = 1.1p/m で、H より p²/2m の 1% だけ小さい", zero((p * v - m * v**2 / 2 + U_).subs(v, R_(11, 10) * p / m) - (p**2 / (2 * m) + U_) + R_(1, 100) * p**2 / (2 * m)))
D3 = lambda s: s - s**3 / 3  # noqa: E731
check("標準1 確かめ a = 3、p = 1：D(0.9) = 0.657、D(1) = 0.667、D(1.1) = 0.656、最大値 2/3 = g(1)", shown(D3(R_(9, 10)), "0.657") and shown(D3(R_(1)), "0.667") and shown(D3(R_(11, 10)), "0.656") and D3(R_(1)) == g3(1))
check("標準1 確かめ a = 2：x²/2 + y²/2 − xy = (x−y)²/2", zero(x**2 / 2 + y**2 / 2 - x * y - (x - y) ** 2 / 2))
check("標準1 誤り1 y^(3/2)/3 とすると (2,4) で 16/3 ≈ 5.3 < 8（破れる）、(2,1) では 3 ≥ 2（気づけない）", R_(8, 3) + R_(8, 3) == R_(16, 3) and shown(R_(16, 3), "5.3") and R_(16, 3) < 8 and R_(8, 3) + R_(1, 3) == 3)
check("標準1 誤り3 f = x³/3、x = 2 で、下 8/3、左 16/3", g3(4) == R_(16, 3) and R_(2) ** 3 / 3 == R_(8, 3))

# ── 標準2　回る座標のハミルトニアン ─────────────────────
X, Y, pX, pY, VX, VY = sp.symbols("X Y p_X p_Y V_X V_Y", real=True)
Uf = sp.Function("U")(X, Y)
L2 = m / 2 * ((VX - Om * Y) ** 2 + (VY + Om * X) ** 2) - Uf
sub = {pX: sp.diff(L2, VX), pY: sp.diff(L2, VY)}
lz = X * pY - Y * pX
H2 = (pX**2 + pY**2) / (2 * m) - Om * lz + Uf
check("標準2(1) p_X = m(Ẋ−ΩY)、p_Y = m(Ẏ+ΩX)、pẊ+pẎ−L = H", zero(sub[pX] - m * (VX - Om * Y)) and zero(sub[pY] - m * (VY + Om * X)) and zero((sub[pX] * VX + sub[pY] * VY - L2) - H2.subs(sub)))
check("標準2(2) 正準方程式4本", zero(sp.diff(H2, pX) - (pX / m + Om * Y)) and zero(sp.diff(H2, pY) - (pY / m - Om * X)) and zero(-sp.diff(H2, X) - (Om * pY - sp.diff(Uf, X))) and zero(-sp.diff(H2, Y) - (-Om * pX - sp.diff(Uf, Y))))
check("標準2(2) mẌ = −∂U/∂X + mΩ²X + 2mΩẎ", zero((-sp.diff(H2, X) + m * Om * VY).subs(sub) - (-sp.diff(Uf, X) + m * Om**2 * X + 2 * m * Om * VY)))
G2 = -Om * lz
check("標準2(3) {X, −Ωℓz} = ΩY、{Y, −Ωℓz} = −ΩX（(R,0) での速度は (0, −ΩR)：時計回り）", zero(pb(X, G2, [X, Y], [pX, pY]) - Om * Y) and zero(pb(Y, G2, [X, Y], [pX, pY]) + Om * X))
Hv = H2.subs(Uf, 0).subs(sub)
check("標準2(4) U = 0 で H = m(Ẋ²+Ẏ²)/2 − mΩ²(X²+Y²)/2", zero(Hv - m / 2 * (VX**2 + VY**2) + m / 2 * Om**2 * (X**2 + Y**2)))
check("標準2(4) 運動エネルギーの部分と Ωℓz を速度で書いた式", zero(((pX**2 + pY**2) / (2 * m)).subs(sub) - m / 2 * (VX**2 + VY**2) - m * Om * (X * VY - Y * VX) - m / 2 * Om**2 * (X**2 + Y**2)) and zero((Om * lz).subs(sub) - m * Om * (X * VY - Y * VX) - m * Om**2 * (X**2 + Y**2)))
# 慣性系の直線運動 (b, Ωbt) を回る座標に直し、任意の時刻で H を計算
xi, yi = b, Om * b * t
Xr_ = xi * sp.cos(Om * t) + yi * sp.sin(Om * t)
Yr_ = -xi * sp.sin(Om * t) + yi * sp.cos(Om * t)
Vx_, Vy_ = sp.diff(Xr_, t), sp.diff(Yr_, t)
check("標準2(4) 直線の上を速さ Ωb で進む物体の H = −mΩ²b²/2（どの時刻でも）", zero(Hv.subs({VX: Vx_, VY: Vy_, X: Xr_, Y: Yr_}, simultaneous=True) + m * Om**2 * b**2 / 2))
check("標準2(4) いちばん近づいた瞬間（t = 0）、回る座標系から見た速度は0", Vx_.subs(t, 0) == 0 and sp.simplify(Vy_.subs(t, 0)) == 0)
check("標準2 図1(b) R = b√(1+τ²)、角 = arctan τ − τ", all(close(math.hypot(1 * math.cos(u) + u * math.sin(u), -math.sin(u) + u * math.cos(u)), math.sqrt(1 + u * u)) and close(math.atan2(-math.sin(u) + u * math.cos(u), math.cos(u) + u * math.sin(u)), math.atan(u) - u, 1e-9, 1e-9) for u in (-1.5, -0.7, 0.3, 1.2)))
check("標準2 確かめ 慣性系で静止：(Ẋ, Ẏ) = (ΩY, −ΩX) で H = 0", zero(Hv.subs({VX: Om * Y, VY: -Om * X}, simultaneous=True)))
Hbad = (pX**2 + pY**2) / (2 * m) - m / 2 * Om**2 * (X**2 + Y**2) + Uf
check("標準2 誤り1 Ẋ を p_X/m とすると mẌ = −∂U/∂X + mΩ²X（コリオリ力が消える）", zero(-sp.diff(Hbad, X) + sp.diff(Uf, X) - m * Om**2 * X) and zero(sp.diff(Hbad, pX) - pX / m))
mXs = (-sp.diff(H2, X) + m * Om * VY).subs(sub).subs(Om, -Om)
check("標準2 誤り2 符号を落とす（Ω → −Ω）と 2mΩẎ が −2mΩẎ に、mΩ²X はそのまま", zero(mXs - (-sp.diff(Uf, X) + m * Om**2 * X - 2 * m * Om * VY)))
check("標準2 誤り3 H を mV²/2（V = Ωb）とすると +mΩ²b²/2 で、正しい値と符号だけが逆", zero(m * (Om * b) ** 2 / 2 + (-m * Om**2 * b**2 / 2)))
# もう一歩：回る棒の形の U のもとで、E' − Ωℓz が一定で、E' と ℓz は変わる
Oq = 0.7
def rhs2(s, z):
    X_, Y_, pX_, pY_ = z
    r3 = (X_**2 + 4 * Y_**2 + 0.3) ** 1.5
    return [pX_ + Oq * Y_, pY_ - Oq * X_, Oq * pY_ - X_ / r3, -Oq * pX_ - 4 * Y_ / r3]
so = solve_ivp(rhs2, (0, 20), [1.0, 0.2, 0.1, 0.9], rtol=1e-11, atol=1e-12, dense_output=True)
Z = so.sol(np.linspace(0, 20, 400))
lzn = Z[0] * Z[3] - Z[1] * Z[2]
En = (Z[2] ** 2 + Z[3] ** 2) / 2 - 1 / np.sqrt(Z[0] ** 2 + 4 * Z[1] ** 2 + 0.3)
check("標準2 もう一歩 回る棒：E' と ℓz は変わるが、ΔE' = ΩΔℓz（数値）", np.ptp(lzn) > 0.05 and np.ptp(En) > 0.03 and np.ptp(En - Oq * lzn) < 1e-8)

# ── 標準3　真上まで、あと1° ─────────────────────────
W3 = math.sqrt(9.8 / 0.20)
check("標準3 ω = 7.0 rad/s", close(W3, 7.0))
th = sp.symbols("theta", real=True)
check("標準3(1) H = mgℓ → θ̇² = 2ω²(1+cos θ) = 4ω² cos²(θ/2)", sp.simplify(2 * (1 + sp.cos(th)) - 4 * sp.cos(th / 2) ** 2) == 0)
check("標準3(1) ṡ = ω(1−s²) の解は tanh ωt、部分分数の積分 (1/2)ln((1+s)/(1−s))", zero(sp.simplify(sp.diff(sp.tanh(w * t), t) - w * (1 - sp.tanh(w * t) ** 2))) and sp.simplify(sp.diff(sp.log((1 + x) / (1 - x)) / 2, x) - 1 / (1 - x**2)) == 0)
so = solve_ivp(lambda s, z: [z[1], -49 * math.sin(z[0])], (0, 0.9), [0, 14.0], rtol=1e-12, atol=1e-13, dense_output=True)
check("標準3(1) 運動方程式を数値で解いた θ(t) と 2 arcsin(tanh ωt) が一致（0.1、0.3、0.6 s）", all(abs(so.sol(s)[0] - 2 * math.asin(math.tanh(7 * s))) < 1e-6 for s in (0.1, 0.3, 0.6)))
tl = lambda deg: math.atanh(math.cos(math.radians(deg) / 2)) / 7  # noqa: E731  近似なしの時刻
check("標準3(2) sin(δ/2) = 1/cosh ωt（近似なし）", all(close(math.sin(math.radians(d) / 2), 1 / math.cosh(7 * tl(d)), 1e-9) for d in (10, 1, 0.1)))
check("標準3(2) 残り 10°、1°、0.1° の時刻は、近似なしの値でも 0.45、0.78、1.1 s", shown(tl(10), "0.45") and shown(tl(1), "0.78") and shown(tl(0.1), "1.1"))
check("標準3(2) 与えた値での計算 3.13/7、5.43/7、7.73/7 → 0.45、0.78、1.1", shown((2.30 + 0.83) / 7, "0.45") and shown((4.60 + 0.83) / 7, "0.78") and shown((6.90 + 0.83) / 7, "1.1"))
check("標準3(2) 与えた値：1° = 0.01745 rad、4/0.01745 ≈ 229、ln10 ≈ 2.30、ln2.29 ≈ 0.83、ln(1+√2) ≈ 0.88", shown(math.radians(1), "0.01745") and shown(4 / 0.01745, "229") and shown(math.log(10), "2.30") and shown(math.log(2.29), "0.83") and shown(math.log(1 + math.sqrt(2)), "0.88"))
check("標準3(3) 1/10 ごとに ln10/ω ≈ 0.33 s（近似なしの差でも 0.33 s）", shown(math.log(10) / 7, "0.33") and shown(tl(1) - tl(10), "0.33") and shown(tl(0.1) - tl(1), "0.33"))
check("標準3(3) 水平（90°）は ln(1+√2)/ω ≈ 0.13 s", shown(math.atanh(math.sin(math.pi / 4)) / 7, "0.13") and close(math.atanh(1 / math.sqrt(2)), math.log(1 + math.sqrt(2))) and shown(0.88 / 7, "0.13"))
check("標準3 図2の点：0.126 s で 90°、0.447 s で 170°、0.776 s で 179°、1.104 s で 179.9°", all(abs(math.degrees(2 * math.asin(math.tanh(7 * s))) - d) < 0.1 for s, d in ((0.126, 90), (0.447, 170), (0.776, 179), (1.104, 179.9))))
check("標準3(3) 0.4 s を過ぎると残りは 14° より小さい", 180 - math.degrees(2 * math.asin(math.tanh(2.8))) < 14.1)
check("標準3 確かめ はじめの速さ 2.8 m/s で届く高さ 0.40 m = 2ℓ、残り10° の近似なしは 0.447 s、差は 0.001 s 未満", close(2 * 7 * 0.2, 2.8) and close(2.8**2 / 19.6, 0.40) and shown(tl(10), "0.447") and abs(tl(10) - math.log(4 / math.radians(10)) / 7) < 1e-3)
check("標準3 誤り1 度のまま入れると 10° で約 −0.13 s、1° で約 0.20 s（< 0.45 s）", shown(math.log(0.4) / 7, "-0.13") and shown(math.log(4) / 7, "0.20"))
check("標準3 誤り2 1/2 を忘れると時刻が半分、1° で約 0.39 s", shown(tl(1) / 2, "0.39"))
check("標準3 誤り3 π/14 ≈ 0.22 s、そのとき約 133°", shown(math.pi / 14, "0.22") and shown(math.degrees(2 * math.asin(math.tanh(math.pi / 2))), "133"))

# ── 標準4　拡大しても形の変わらない力 ────────────────────
qs, ps0, q0 = sp.symbols("q_s p_0 q_0", real=True)
n = sp.symbols("n", positive=True)
qq = sp.symbols("q", positive=True)
H4 = p**2 / (2 * m) + al / qq**2
check("標準4(1) {qp, H} = 2H", zero(pb(qq * p, H4, [qq], [p]) - 2 * H4))
E4 = ps0**2 / (2 * m) + al / q0**2
q2 = q0**2 + 2 * q0 * ps0 * t / m + 2 * E4 * t**2 / m
tm = -q0 * ps0 / (2 * E4)
check("標準4(2) q² の最小値は t = −q0p0/(2E) で α/E", zero(sp.diff(q2, t).subs(t, tm)) and zero(q2.subs(t, tm) - al / E4))
so = solve_ivp(lambda s, z: [z[1] / 1.5, 2 * 0.8 / z[0] ** 3], (0, 4), [2.0, -1.8], rtol=1e-11, atol=1e-12, dense_output=True)
e4 = 1.8**2 / 3 + 0.8 / 4
Zq = so.sol(np.linspace(0, 4, 200001))
check("標準4(1)(2) 数値で追った運動と一致（qp の直線、q² の放物線、最短距離 √(α/E)）", close(Zq[0, -1] ** 2, 4 + 2 * 2 * (-1.8) / 1.5 * 4 + 2 * e4 / 1.5 * 16, 1e-7) and close(Zq[0, -1] * Zq[1, -1], -3.6 + 2 * e4 * 4, 1e-7) and abs(Zq[0].min() - math.sqrt(0.8 / e4)) < 1e-6)
check("標準4(2) 静かに放して2倍の距離まで √(3m/2α) q0²", zero(q2.subs(ps0, 0).subs(t, sp.sqrt(3 * m / (2 * al)) * q0**2) - 4 * q0**2))
Hn = p**2 / (2 * m) + al / qq**n
check("標準4(3) δq = εq、δp = −εp、{qp, H} = 2·p²/2m + n·α/qⁿ、{H, qp} = −2H（n = 2）", zero(pb(qq, qq * p, [qq], [p]) - qq) and zero(pb(p, qq * p, [qq], [p]) + p) and sp.simplify(pb(qq * p, Hn, [qq], [p]) - (2 * p**2 / (2 * m) + n * al / qq**n)) == 0 and zero(pb(H4, qq * p, [qq], [p]) + 2 * H4))
check("標準4(3) (1−ε)² ≈ 1−2ε、(1+ε)^(−n) ≈ 1−nε", sp.series((1 - eps) ** 2, eps, 0, 2).removeO() == 1 - 2 * eps and sp.simplify(sp.diff((1 + eps) ** (-n), eps).subs(eps, 0) + n) == 0)
pph, V = sp.symbols("p_phi V", positive=True)
Csw = al + pph**2 / (2 * m)
check("標準4(4) 回る角 πpφ/(m b V)、b² = C/E、V² = 2E/m → πpφ/√(pφ²+2mα)（E によらない）、α → 0 で π", zero((sp.pi * pph / (m * sp.sqrt(Csw / E) * sp.sqrt(2 * E / m))) ** 2 - (sp.pi * pph) ** 2 / (pph**2 + 2 * m * al)) and sp.limit(sp.pi * pph / sp.sqrt(pph**2 + 2 * m * al), al, 0) == sp.pi)


def swept(E_, pf, a_, m_=1.3):
    """xy 平面で運動を追い、遠く（±4000）から遠くまでに回る角と、r² の式からのずれの割合を返す。"""
    v_ = math.sqrt(2 * E_ / m_)
    s_ = solve_ivp(lambda s, z: [z[2], z[3], 2 * a_ * z[0] / m_ / (z[0] ** 2 + z[1] ** 2) ** 2, 2 * a_ * z[1] / m_ / (z[0] ** 2 + z[1] ** 2) ** 2], (0, 8000 / v_), [-4000.0, pf / (m_ * v_), v_, 0.0], rtol=1e-11, atol=1e-11)
    an = np.unwrap(np.arctan2(s_.y[1], s_.y[0]))
    r2_ = s_.y[0] ** 2 + s_.y[1] ** 2
    k_ = r2_.argmin()
    t0_ = s_.t[k_] - (s_.y[0, k_] * s_.y[2, k_] + s_.y[1, k_] * s_.y[3, k_]) / v_**2
    return abs(an[-1] - an[0]), (np.abs(r2_ - ((a_ + pf**2 / (2 * m_)) / E_ + v_**2 * (s_.t - t0_) ** 2)) / r2_).max()


sw = [(swept(e_, pf_, a_), math.pi * pf_ / math.sqrt(pf_**2 + 2 * 1.3 * a_)) for e_, pf_, a_ in ((1.0, 0.9, 0.8), (3.0, 0.9, 0.8), (1.0, 2.0, 0.8), (1.0, 0.9, 0.0))]
check("標準4(4) 数値で追った運動でも、r² = b² + V²(t−t0)² と、回る角（E を3倍にしても同じ。α = 0 で 180°）", all(abs(s_[0] - th_) < 2e-3 and s_[1] < 1e-5 for s_, th_ in sw) and abs(sw[0][0][0] - sw[1][0][0]) < 2e-3)
check("標準4 確かめ m = α = q0 = 1：t = 1 で q² = 3、qp = 2、p²/2 = 2/3、α/q² = 1/3", q2.subs({ps0: 0, q0: 1, m: 1, al: 1, t: 1}) == 3 and R_(4, 3) / 2 == R_(2, 3) and R_(2, 3) + R_(1, 3) == 1)
check("標準4 確かめ t → ∞ で q/t → √(2E/m)", sp.simplify(sp.limit(q2 / t**2, t, sp.oo) - 2 * E4 / m) == 0)
check("標準4 誤り1 符号を落とすと {qp,H} = p²/m − 2α/q²（p = 0 で負）", (-2 * al / q0**2).subs({al: 1, q0: 1}) < 0)
check("標準4 誤り2 4Et²/m とすると2倍の時間は √(3m/4α) q0²、遠くの速さ √(4E/m)", zero((q0**2 + 4 * al / (m * q0**2) * t**2).subs(t, sp.sqrt(3 * m / (4 * al)) * q0**2) - 4 * q0**2))
r3, pr3 = sp.symbols("r p_r", positive=True)
Hk = (pr3**2 + pph**2 / r3**2) / (2 * m) - al / r3
check("標準4 もう一歩 U = −α/r：{r·p, H} = 2T + U（r·p = r p_r）", zero(pb(r3 * pr3, Hk, [r3], [pr3]) - (2 * (pr3**2 + pph**2 / r3**2) / (2 * m) - al / r3)))

# ── 標準5　ばねの谷から、箱の谷へ ─────────────────────
f = sp.Function("f")(q)
check("標準5(1) Q = f(q)、P = p/f' で {Q,P} = 1", sp.simplify(pb(f, p / sp.diff(f, q), [q], [p]) - 1) == 0)
Qf = sp.sin(sp.pi * q / a)
Pf = a * p / (sp.pi * sp.cos(sp.pi * q / a))
check("標準5(1) F2 = sin(πq/a) P から p = ∂F2/∂q、P = ap/(π cos(πq/a))", sp.simplify(sp.diff(Qf * P, q).subs(P, Pf) - p) == 0 and sp.simplify(pb(Qf, Pf, [q], [p]) - 1) == 0)
H5 = p**2 / (2 * m) + U0 * sp.tan(sp.pi * q / a) ** 2
K5 = sp.pi**2 / (2 * m * a**2) * (1 - Q**2) * P**2 + U0 * Q**2 / (1 - Q**2)
vals = {m: 1.3, a: 0.8, U0: 2.1, q: 0.17, p: 0.9}
check("標準5(2) K(Q,P) = H（数値を入れて）", close(K5.subs({Q: Qf, P: Pf}, simultaneous=True).subs(vals), H5.subs(vals), 1e-12))
Qd = sp.diff(K5, P)
P2 = sp.solve(sp.Eq(K5, E), P**2)[0]
check("標準5(2) Q̇² = (2π²/ma²)[E − (E+U0)Q²]", sp.simplify((Qd**2 / P**2 * P2) - 2 * sp.pi**2 / (m * a**2) * (E - (E + U0) * Q**2)) == 0)
w5 = lambda e, u, mm, aa: math.pi / aa * math.sqrt(2 * (e + u) / mm)  # noqa: E731
def run5(e, u, T_, u2=None, mm=1.0, aa=1.0, ev=None, dense=False):
    uf = (lambda s: u) if u2 is None else (lambda s: u + (u2 - u) * min(s / T_, 1))
    def rhs(s, z):
        c_ = math.cos(math.pi * z[0] / aa)
        return [z[1] / mm, -uf(s) * 2 * math.pi / aa * math.tan(math.pi * z[0] / aa) / c_**2]
    return solve_ivp(rhs, (0, T_), [0.0, math.sqrt(2 * mm * e)], rtol=1e-9, atol=1e-11, events=ev, dense_output=dense)
okT = True
for e, u in ((0.1, 1.0), (3.0, 1.0), (40.0, 1.0)):
    T_ = 1.0 * math.sqrt(2 / (e + u))
    so = run5(e, u, T_)
    okT &= abs(so.y[0, -1]) < 1e-6 and abs(so.y[1, -1] - math.sqrt(2 * e)) < 1e-5
    s_ = 0.37 * T_
    so2 = run5(e, u, s_)
    okT &= abs(math.sin(math.pi * so2.y[0, -1]) - math.sqrt(e / (e + u)) * math.sin(w5(e, u, 1, 1) * s_)) < 1e-7
check("標準5(2)(3) 数値で追うと、sin(πq/a) は角振動数 (π/a)√(2(E+U0)/m) の単振動、周期 a√(2m/(E+U0))（E/U0 = 0.1、3、40）", okT)
J5 = 2 * a * sp.sqrt(2 * m) * (sp.sqrt(E + U0) - sp.sqrt(U0))
check("標準5(3) dJ/dE = a√(2m/(E+U0))、J(0) = 0", sp.simplify(sp.diff(J5, E) - a * sp.sqrt(2 * m / (E + U0))) == 0 and J5.subs(E, 0) == 0)
def Jnum(e, u):
    qm = math.atan(math.sqrt(e / u)) / math.pi
    return 4 * quad(lambda r: math.sqrt(max(0, 2 * (e - u * math.tan(math.pi * qm * math.sin(r)) ** 2))) * qm * math.cos(r), 0, math.pi / 2, epsabs=1e-12, epsrel=1e-12)[0]
check("標準5(3) 軌道の囲む面積を数値積分した値と J(E) が一致（m = a = 1）", all(close(Jnum(e, u), 2 * math.sqrt(2) * (math.sqrt(e + u) - math.sqrt(u)), 1e-7) for e, u in ((0.3, 1), (3, 1), (15, 1), (2, 0.5))))
check("標準5(3) E ≪ U0 で J ≈ aE√(2m/U0) = 2πE/ω0、E ≫ U0 で 2a√(2mE)", sp.simplify(sp.diff(J5, E).subs(E, 0) - a * sp.sqrt(2 * m / U0)) == 0 and sp.simplify(2 * sp.pi / (sp.pi / a * sp.sqrt(2 * U0 / m)) - a * sp.sqrt(2 * m / U0)) == 0 and sp.limit(J5 / sp.sqrt(E), E, sp.oo) == 2 * a * sp.sqrt(2 * m))
s5 = lambda e, u: math.sqrt(e + u) - math.sqrt(u)  # noqa: E731
check("標準5(4) √(E+u) − √u が一定：3U0 → u = 4U0 で 5U0、u → 0 で U0", close(s5(3, 1), 1) and close(s5(5, 4), 1) and close(s5(1, 0), 1))
so = run5(3.0, 1.0, 500.0, 4.0)
e_up = so.y[1, -1] ** 2 / 2 + 4 * math.tan(math.pi * so.y[0, -1]) ** 2
so = run5(3.0, 1.0, 500.0, 0.01)
e_dn = so.y[1, -1] ** 2 / 2 + 0.01 * math.tan(math.pi * so.y[0, -1]) ** 2
check(f"標準5(4) 係数をゆっくり変える計算：4倍で E = {e_up:.3f} U0、1/100 で {e_dn:.3f} U0（J の式の値は {(1 + 0.1) ** 2 - 0.01:.3f}）", abs(e_up - 5) < 0.02 and abs(e_dn - ((1 + 0.1) ** 2 - 0.01)) < 0.02)
check("標準5 確かめ ばね定数 U''(0) = 2π²U0/a²、√(k/m) = (π/a)√(2U0/m)", sp.simplify(sp.diff(U0 * sp.tan(sp.pi * q / a) ** 2, q, 2).subs(q, 0) - 2 * sp.pi**2 * U0 / a**2) == 0)
check("標準5 確かめ E = 3U0 の折り返しは Q² = 3/4（πq/a = 60°）で U = 3U0、q = ±a/4 で U0", R_(3) / (3 + 1) == R_(3, 4) and sp.sin(sp.pi / 3) ** 2 == R_(3, 4) and sp.tan(sp.pi / 3) ** 2 == 3 and sp.tan(sp.pi / 4) ** 2 == 1)
check("標準5 誤り1 {sin(πq/a), p} = (π/a)cos(πq/a)", zero(pb(Qf, p, [q], [p]) - sp.pi / a * sp.cos(sp.pi * q / a)))
eb = sp.symbols("e_b", positive=True)
bad = [r_ for r_ in sp.solve(sp.Eq(eb**2 / (eb + 4), R_(9, 4)), eb)]
check("標準5 誤り2・3 定数を忘れると E' = 4U0 − 4U0 = 0。J = TE とすると約 4.3U0、係数0で 2.25U0、箱の J は半分", (3 + 1) - 4 == 0 and len(bad) == 1 and shown(bad[0], "4.3") and R_(9) / 4 == R_(225, 100) and sp.limit(E * a * sp.sqrt(2 * m / (E + U0)) / (2 * a * sp.sqrt(2 * m * E)), E, sp.oo) == R_(1, 2))
hP = sp.symbols("h", positive=True)
check("標準5 もう一歩 2a√(2mE) = nh → E = n²h²/(8ma²)", sp.simplify(sp.solve(sp.Eq(2 * a * sp.sqrt(2 * m * E), n * hP), E)[0] - n**2 * hP**2 / (8 * m * a**2)) == 0)

# ── 標準6　広げてからひと押しすると、速さがそろう ─────────────
p0, kap = sp.symbols("p_0k kappa", real=True)
q1 = q + p0 * t / m
p2 = p0 - kap * q1
check("標準6(1) p2 = (1 − κt/m)p0 − κq0、κ = m/t で −(m/t)q0", zero(p2 - ((1 - kap * t / m) * p0 - kap * q)) and zero(p2.subs(kap, m / t) + m / t * q))
check("標準6(2) 2つの写像のヤコビアンは 1（続けた写像も1）", sp.Matrix([[1, t / m], [0, 1]]).det() == 1 and sp.Matrix([[1, 0], [-kap, 1]]).det() == 1 and zero(sp.diff(q1, q) * sp.diff(p2, p0) - sp.diff(q1, p0) * sp.diff(p2, q) - 1))
cor = [(-0.1, -10.0), (0.1, -10.0), (0.1, 10.0), (-0.1, 10.0)]
fly = [(c0 + 0.1 * v0, v0) for c0, v0 in cor]
kick = [(c0, v0 - c0 / 0.1) for c0, v0 in fly]
area = lambda pt: abs(sum(pt[i][0] * pt[(i + 1) % 4][1] - pt[(i + 1) % 4][0] * pt[i][1] for i in range(4))) / 2  # noqa: E731
same = lambda A1, B1: all(close(u1, v1, 1e-9, 1e-9) for A2, B2 in zip(A1, B1) for u1, v1 in zip(A2, B2))  # noqa: E731
check("標準6 図1の角の座標（b）（c）と、3つの面積 4.0 mm·mm/s", same(fly, [(-1.1, -10), (-0.9, -10), (1.1, 10), (0.9, 10)]) and same(kick, [(-1.1, 1), (-0.9, -1), (1.1, -1), (0.9, 1)]) and all(close(area(z), 4.0) for z in (cor, fly, kick)))
check("標準6(2) 押したあとの平行四辺形：横の辺 2(b/m)t、高さ 2(m/t)a の積は 4ab", zero(2 * b / m * t * 2 * m / t * a - 4 * a * b))
q_, v_ = rng.uniform(-0.1, 0.1, 100000), rng.uniform(-10, 10, 100000)
qf = q_ + v_ * 0.1
vf = v_ - qf / 0.1
check("標準6(3) 乱数の粒子：速度 ±1.0 mm/s、位置 ±1.1 mm（1/10 と 11倍）", 0.999 < abs(vf).max() <= 1.0 + 1e-9 and 1.095 < abs(qf).max() <= 1.1 + 1e-9 and close(1.1 / 0.1, 11))
check("標準6(3) 1/100 にするには t = 1.0 s、位置 ±10.1 mm、κ は 1/10", close(0.1 / 1.0, 10 / 100) and close(0.1 + 10 * 1.0, 10.1))
check("標準6(4) a'b' ≥ ab：1.1×1.0 = 1.1 ≥ 0.10×10 = 1.0", 1.1 * 1.0 >= 0.10 * 10)
check("標準6(4) 抵抗力 −γp：ヤコビアン 1 − γε、N 回で e^(−γt)", close((1 - 0.8 * 2 / 1e6) ** 1e6, math.exp(-1.6), 1e-5) and sp.Matrix([[1, eps / m], [-eps * k, 1 - eps * 2]]).det().expand().coeff(eps, 1) == -2)
wid = lambda K_, G_, T_: (np.linalg.matrix_power(np.eye(2) + np.array([[0, 1.0], [-K_, -G_]]) * T_ / 2**20, 2**20) @ np.diag([0.10, 10.0]))  # noqa: E731
wd = [np.abs(wid(0, 3.0, T_)).sum(axis=1) for T_ in (0.1, 1, 5)]
check("標準6(4) 抵抗力だけでは位置の範囲は a + b(1−e^(−γt))/(mγ) と広がる一方。ばねの力も加えると、位置も運動量も小さくなる", all(close(w_[0], 0.10 + 10 * (1 - math.exp(-3.0 * T_)) / 3.0, 1e-4) and w_[1] < 10 for w_, T_ in zip(wd, (0.1, 1, 5))) and wd[0][0] < wd[1][0] < wd[2][0] and np.all(np.abs(wid(400.0, 3.0, 6)).sum(axis=1) < [0.10, 10.0]))
check("標準6 確かめ はじめよりそろうのは t > ma/b = 0.010 s", close(0.10 / 10, 0.010))
check("標準6 誤り2 符号を逆にすると p2 = 2p0 + (m/t)q0、21 mm/s", zero((p0 + kap * q1).subs(kap, m / t) - 2 * p0 - m / t * q) and close(2 * 10 + 0.1 / 0.1, 21))
check("標準6 誤り3 長方形とみると 2.2×2.0 = 4.4、はじめは 0.20×20 = 4.0", close(2.2 * 2.0, 4.4) and close(0.2 * 20, 4.0))

# ── 標準7　段差で曲がる粒子と、W 一定の線 ─────────────────
py0 = sp.symbols("p_y0", positive=True)
Uv = sp.symbols("U_v", real=True)
Xp = sp.sqrt(2 * m * (E - Uv) - py0**2)
check("標準7(1) X' と p_y がハミルトン-ヤコビ方程式を満たす", zero((Xp**2 + py0**2) / (2 * m) + Uv - E))
check("標準7(1) U0 = 2E/3、30° → sinθ2 = √3/2、60°", sp.sqrt(3) * sp.sin(sp.pi / 6) == sp.sin(sp.pi / 3))
def step7(th1, wd=1e-2):
    """なめらかな層（幅 wd）をこえる運動を数値で追う（m = 1、E = 1、U0 = 2/3）。最後の (px, py) を返す"""
    dU = lambda s: (2 / 3) * 0.5 / wd / math.cosh(s / wd) ** 2 if abs(s) < 40 * wd else 0.0  # noqa: E731
    vv = math.sqrt(2)
    so_ = solve_ivp(lambda s, z: [z[2], z[3], -dU(z[0]), 0.0], (0, 8), [-1.0, 0.0, vv * math.cos(th1), vv * math.sin(th1)], rtol=1e-10, atol=1e-12, max_step=2e-3)
    return so_.y[2, -1], so_.y[3, -1]
pa, pb_ = step7(math.radians(30))
check("標準7(1) 層をこえる運動を数値で追うと、30° で入って 60° で出る", abs(math.degrees(math.atan2(pb_, pa)) - 60) < 0.01)
check("標準7(2) 間隔の比 d2/d1 = √3 ≈ 1.7（遅い側が広い）", shown(math.sqrt(3), "1.7") and close(1 / math.sqrt(1 / 3), math.sqrt(3)))
W1 = lambda X_, Y_: math.cos(math.radians(30)) * X_ + 0.5 * Y_  # noqa: E731
W2 = lambda X_, Y_: (math.cos(math.radians(60)) * X_ + math.sin(math.radians(60)) * Y_) / math.sqrt(3)  # noqa: E731
check("標準7 図2：W は境目でつながり、線は左で (−sin30°, cos30°)、右で (sin60°, −cos60°) の向き", all(close(W1(0, Y_), W2(0, Y_)) for Y_ in (-2, 0.3, 1.7)) and close(W1(-0.5, math.cos(math.radians(30))), 0, abs_=1e-12) and close(W2(math.sin(math.radians(60)), -0.5), 0, abs_=1e-12))
check("標準7(3) 境目で切る長さ h は両側で同じ：d1/sin30° = d2/sin60°", close(0.5 / 0.5, 0.5 * math.sqrt(3) / math.sin(math.radians(60))))
check("標準7(4) p_x² = 2mE(1/3 − sin²θ1)、境は sinθ1 = 1/√3 ≈ 35°", zero((2 * m * (E - 2 * E / 3) - 2 * m * E * sp.sin(th) ** 2) - 2 * m * E * (R_(1, 3) - sp.sin(th) ** 2)) and shown(math.degrees(math.asin(1 / math.sqrt(3))), "35"))
pa2, pb2 = step7(math.radians(36.5))
pa3, _ = step7(math.radians(34))
check("標準7(4) 数値で追うと、34° は通りぬけ、36.5° は同じ角ではね返る", pa3 > 0 and pa2 < 0 and abs(math.degrees(math.atan2(pb2, -pa2)) - 36.5) < 0.01)
check("標準7 確かめ θ2 = 90° で sinθ1 = 1/√3、x の向きの分 3E/4 − 2E/3 = E/12 = (E/3)cos²60°", R_(3, 4) - R_(2, 3) == R_(1, 12) and R_(1, 3) * R_(1, 4) == R_(1, 12) and close(math.sqrt(1 / 3), 1 / math.sqrt(3)))
check("標準7 誤り1 平方根をとらないと sinθ2 = 3/2", R_(1, 2) / R_(1, 3) == R_(3, 2))

# ── 標準8　雪が積もるそり、砂がこぼれるそり ──────────────────
mt = sp.Function("m_t", positive=True)(t)
Hs = p**2 / (2 * mt) + k * q**2 / 2
check("標準8(1) 正準方程式は q̇ = p/m(t)、ṗ = −kq", zero(sp.diff(Hs, p) - p / mt) and zero(-sp.diff(Hs, q) + k * q))
check("標準8(1) J = πa²√(km)、4^(−1/4) = 1/√2 ≈ 0.71、エネルギー 1/2", sp.simplify(2 * sp.pi * (k * a**2 / 2) / sp.sqrt(k / m) - sp.pi * a**2 * sp.sqrt(k * m)) == 0 and sp.simplify(R_(4) ** R_(-1, 4) - 1 / sp.sqrt(2)) == 0 and shown(1 / math.sqrt(2), "0.71"))
def grains(kind, m0, m1, N=20000, T_=2000.0):
    """1粒ずつ乗せる（または落とす）計算。あいだは質量一定の単振動をぴったり進める。k = 1。エネルギーの収支も返す"""
    q_1, v_1, mass, lost = 1.0, 0.0, m0, 0.0
    dm = (m1 - m0) / N
    dt = T_ / N
    for _ in range(N):
        w_ = math.sqrt(1 / mass)
        c_, s_ = math.cos(w_ * dt), math.sin(w_ * dt)
        q_1, v_1 = q_1 * c_ + v_1 / w_ * s_, -w_ * q_1 * s_ + v_1 * c_
        if kind == "snow":
            v_n = mass * v_1 / (mass + dm)                 # 運動量が変わらない（くっつく）
            lost += mass * v_1**2 / 2 - (mass + dm) * v_n**2 / 2
            v_1 = v_n
        else:
            lost += -dm * v_1**2 / 2                       # 砂がもち去る運動エネルギー（速度は変わらない）
        mass += dm
    return q_1**2 + mass * v_1**2, lost
As, Ls = grains("snow", 1.0, 4.0)
Al, Ll = grains("sand", 4.0, 1.0)
check(f"標準8(1) 雪を1粒ずつ乗せる計算：a² は {As:.4f} 倍（1/2）、失った分は衝突の損失 {Ls:.4f}", abs(As - 0.5) < 5e-3 and close(0.5 - As / 2, Ls, 1e-6))
check(f"標準8(2) 砂を1粒ずつ落とす計算：a² は {Al:.4f} 倍（1/2）、失った分は砂の運動エネルギー {Ll:.4f}", abs(Al - 0.5) < 5e-3 and close(0.5 - Al / 2, Ll, 1e-6))
hh = v**2 / 2 + k / mt * q**2 / 2
check("標準8(2) h の正準方程式：q̇ = v、v̇ = −ω²q", zero(sp.diff(hh, v) - v) and zero(-sp.diff(hh, q) + k / mt * q))
mu, dqd, qd, kq = sp.symbols("mu dqd qd kq", real=True)
check("標準8(2) 運動量の出入り (m−μ)(q̇+dq̇) + μq̇ − mq̇ = m dq̇ − μ dq̇", zero((m - mu) * (qd + dqd) + mu * qd - m * qd - (m * dqd - mu * dqd)))
check("標準8(2) (1/4)^(1/4) = 1/√2", sp.simplify(R_(1, 4) ** R_(1, 4) - 1 / sp.sqrt(2)) == 0)
Am = sp.Matrix([[0, 1 / mt], [-k, sp.diff(mt, t) / mt]])
check("標準8(3) tr A = ṁ/m（ṗ = ṁq̇ + mq̈）", zero(Am.trace() - sp.diff(mt, t) / mt))
def sand_map(m0, m1, T_):
    mf = lambda s: m0 + (m1 - m0) * s / T_  # noqa: E731
    cols = [solve_ivp(lambda s, z: [z[1] / mf(s), -z[0] + (m1 - m0) / T_ / mf(s) * z[1]], (0, T_), z0, rtol=1e-11, atol=1e-13).y[:, -1] for z0 in ([1, 0], [0, 1])]
    return cols[0][0] * cols[1][1] - cols[1][0] * cols[0][1]
check("標準8(3) 砂の写像のヤコビアンは m の比 1/4（変え方が速くてもゆっくりでも）", close(sand_map(4, 1, 3.0), 0.25, 1e-7) and close(sand_map(4, 1, 60.0), 0.25, 1e-7))
check("標準8(3) πa²√(km) ∝ m → a² ∝ √m → a ∝ m^(1/4)", sp.simplify(sp.sqrt(m) * sp.sqrt(m) - m) == 0)
check("標準8 確かめ ⟨運動エネルギー⟩ = E/2 から E ∝ m^(−1/2)（雪）、m^(1/2)（砂）で、どちらも 1/2 倍", R_(4) ** R_(-1, 2) == R_(1, 2) and R_(1, 4) ** R_(1, 2) == R_(1, 2) and zero(sp.diff(Hs, mt) + p**2 / (2 * mt**2)))
check("標準8 誤り1 砂で J = πa²√(km) を使うと a は √2 倍、エネルギー2倍", sp.simplify(R_(1, 4) ** R_(-1, 4) - sp.sqrt(2)) == 0)
check("標準8 誤り2 雪で a ∝ m^(1/4) とすると √2 倍", sp.simplify(R_(4) ** R_(1, 4) - sp.sqrt(2)) == 0)
check("標準8 もう一歩 つり合いの位置で急に積もる：p が同じで E = p²/2m は m に反比例、折り返しでは変わらない", zero((p**2 / (2 * 4 * m)) / (p**2 / (2 * m)) - R_(1, 4)))

# ── 標準9　2つの中心をもつ力はあるか ───────────────────
S2 = ([x, y], [px, py])
l1, l2 = x * py - y * px, (x - a) * py - y * px
check("標準9(1) ℓz − ℓz' = a p_y、{ℓz, p_y} = −p_x", zero(l1 - l2 - a * py) and zero(pb(l1, py, *S2) + px))
UU = sp.Function("U")(x, y)
H9 = (px**2 + py**2) / (2 * m) + UU
check("標準9(2) {p_x, H} = −∂U/∂x、{p_y, H} = −∂U/∂y", zero(pb(px, H9, *S2) + sp.diff(UU, x)) and zero(pb(py, H9, *S2) + sp.diff(UU, y)))
rO, rA = sp.Matrix([-y, x]), sp.Matrix([-y, x - a])
check("標準9(3) ε(−y, x) − ε(−y, x−a) = (0, εa)", rO - rA == sp.Matrix([0, a]))
def turn(Pt, C, tt):
    dx_, dy_ = Pt[0] - C[0], Pt[1] - C[1]
    return (C[0] + dx_ * math.cos(tt) - dy_ * math.sin(tt), C[1] + dx_ * math.sin(tt) + dy_ * math.cos(tt))
def two(Pt, tt, aa=1.0):
    return turn(turn(Pt, (0, 0), tt), (aa, 0), -tt)
sh = [(two(Pt, 0.49)[0] - Pt[0], two(Pt, 0.49)[1] - Pt[1]) for Pt in ((0, 0), (1.3, -2), (4, 0.5))]
check("標準9(3) 有限の角でも、どの点も同じだけずれる：(a(1−cos ε), a sin ε)", all(close(s1[0], 1 - math.cos(0.49), 1e-9, 1e-9) and close(s1[1], math.sin(0.49), 1e-9, 1e-9) for s1 in sh))
check("標準9 確かめ 90° と −90°：(0,0) → (a,a)、(a,0) → (0,a) → (2a,a)", same([two((0, 0), math.pi / 2), turn((1, 0), (0, 0), math.pi / 2), two((1, 0), math.pi / 2)], [(1, 1), (0, 1), (2, 1)]))
# (4) 中心力 U = r²/2 + r⁴/4 で、x 軸の上の運動と、そうでない運動
def cen(z0):
    so_ = solve_ivp(lambda s, z: [z[2], z[3], -z[0] * (1 + z[0] ** 2 + z[1] ** 2), -z[1] * (1 + z[0] ** 2 + z[1] ** 2)], (0, 12), z0, rtol=1e-10, atol=1e-12, dense_output=True)
    z = so_.sol(np.linspace(0, 12, 300))
    return np.ptp(z[0] * z[3] - z[1] * z[2]), np.ptp((z[0] - 1) * z[3] - z[1] * z[2]), np.ptp(z[2])
l_on, l_off = cen([1.2, 0, 0.3, 0]), cen([1.2, 0, 0.3, 0.8])
check("標準9(4) 中心力：x 軸の上の運動では ℓz、ℓz' が両方一定で p_x は変わる。ずれた運動では ℓz' は変わる", l_on[0] < 1e-8 and l_on[1] < 1e-8 and l_on[2] > 0.5 and l_off[0] < 1e-6 and l_off[1] > 0.5)

print("すべて OK" if ok_all else "NG あり")
raise SystemExit(0 if ok_all else 1)
