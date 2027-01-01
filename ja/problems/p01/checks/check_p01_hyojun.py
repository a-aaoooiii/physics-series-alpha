#!/usr/bin/env python3
"""問題集 第1巻「変化を数える」標準1〜10 の検算（係 P2）。
問題文の答え・解説の要になる途中の結果・確かめとヒントの中の数値・図の中の数値を、
解説の式をなぞらずに確かめる。式は SymPy で、値は数値（差分、数値積分、小さな時間の刻みで運動を追う計算）で確かめる。
使い方: python3 -B ja/problems/p01/checks/check_p01_hyojun.py   （各行が OK なら合格）"""
from fractions import Fraction as Fr

import sympy as sp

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


def shown(val, txt):
    """原稿に書いた小数 txt（文字列）が、丸める前の値 val を、その桁で四捨五入したものになっているか。"""
    from decimal import ROUND_HALF_UP, Decimal
    d = Decimal(str(sp.N(val, 30)))
    return d.quantize(Decimal(txt), rounding=ROUND_HALF_UP) == Decimal(txt)


def simpson(f, a, b, n=2000):
    """数値積分（シンプソンの方法、n は偶数）。解説の式とは別の道で積分の値を確かめるためだけに使う。"""
    h = (b - a) / n
    s = f(a) + f(b)
    for i in range(1, n):
        s += (4 if i % 2 else 2) * f(a + i * h)
    return s * h / 3


t, s, u, h, a, b, f, T, V, m, A = sp.symbols("t s u h a b f T V m A", positive=True)

# ── 標準1　レンズに近づく物体と、像の速さ ─────────────────
bb = a * f / (a - f)
check("標準1(1) 1/a + 1/b = 1/f を満たす b = af/(a−f)", eq(1 / a + 1 / bb, 1 / f))
check("標準1(1) b = f + f²/(a−f)", eq(bb, f + f**2 / (a - f)))
dbda = sp.diff(bb, a)
check("標準1(1) db/da = −f²/(a−f)²", eq(dbda, -f**2 / (a - f) ** 2))
uu = sp.symbols("u_obj", positive=True)
check("標準1(2) db/dt = (db/da)(−u) = u f²/(a−f)²", eq(dbda * (-uu), uu * f**2 / (a - f) ** 2))
B = lambda aa: Fr(10) * aa / (aa - 10)  # noqa: E731  f = 10 cm
spd = lambda aa: Fr(2) * 100 / (aa - 10) ** 2  # noqa: E731  u = 2 cm/s
check("標準1(2) a = 30, 20, 15 cm で b = 15, 20, 30 cm", [B(Fr(x)) for x in (30, 20, 15)] == [15, 20, 30])
check("標準1(2) a = 30, 20, 15 cm で像の速さ 0.5, 2, 8 cm/s", [spd(Fr(x)) for x in (30, 20, 15)] == [Fr(1, 2), 2, 8])
check("標準1(3) 速さが等しいのは a = 2f（(a−f)² = f²、a > f）", sp.solve(sp.Eq((a - f) ** 2, f**2), a) == [2 * f])
check("標準1(3) a = 11 cm で b = 110 cm、速さ 200 cm/s", B(Fr(11)) == 110 and spd(Fr(11)) == 200)
check("標準1(3) a = 10.1 cm で b = 1010 cm、速さ 20000 cm/s", B(Fr(101, 10)) == 1010 and spd(Fr(101, 10)) == 20000)
# (4) レンズの式の両辺を t で微分：−a'/a² − b'/b² = 0 → b' = −(b/a)² a'
aT = sp.Function("aT")(t)
bT = aT * f / (aT - f)
lhs = sp.diff(1 / aT + 1 / bT, t)
check("標準1(4) レンズの式を t で微分すると 0（b = af/(a−f) を入れて恒等的に）", sp.simplify(lhs) == 0)
check("標準1(4) db/dt = −(b/a)² da/dt（a(t) は任意の関数）", sp.simplify(sp.diff(bT, t) + (bT / aT) ** 2 * sp.diff(aT, t)) == 0)
check("標準1(4) (b/a)² = f²/(a−f)²（倍率の2乗が速さの比）", eq((bb / a) ** 2, f**2 / (a - f) ** 2))
check("標準1(4) 倍率 b/a = f/(a−f)、a = 2f で 1", eq(bb / a, f / (a - f)) and sp.simplify((bb / a).subs(a, 2 * f)) == 1)
# 確かめ：差分（a を 30 → 29.9、0.05 s）
db_num = (B(Fr(299, 10)) - B(Fr(30))) / Fr(5, 100)
check("標準1 確かめ 299/19.9 ≈ 15.025 cm、差 ≈ 0.025 cm、Δb/Δt ≈ 0.5 cm/s、かかる時間 0.05 s", B(Fr(299, 10)) == Fr(2990, 199) and shown(sp.Rational(2990, 199), "15.025") and shown(sp.Rational(2990, 199) - 15, "0.025") and shown(sp.Rational(db_num.numerator, db_num.denominator), "0.5") and Fr(1, 10) / 2 == Fr(5, 100))
check("標準1 確かめ a → ∞ で速さ → 0、b → f", sp.limit(f**2 / (a - f) ** 2, a, sp.oo) == 0 and sp.limit(bb, a, sp.oo) == f)

check("標準1(4) a = 15 cm で倍率 2、像の速さは物体の 4 倍の 8 cm/s", B(Fr(15)) / 15 == 2 and spd(Fr(15)) == 4 * 2 == 8)
check("標準1(4) 倍率 > 1 なら像のほうが速い（a = 10.5〜19.5 で速さ > 2、20.5〜40 で < 2）", all((B(q) / q > 1) == (spd(q) > 2) for q in [Fr(k, 2) for k in range(21, 81) if k != 40]))
check("標準1 誤り1 負の符号を落とすと db/dt = −u f²/(a−f)² < 0（a = 30 cm で −0.5 cm/s）。本当は a が 30 → 20 で b が 15 → 20 と増える", (dbda * uu).subs({f: 10, a: 30, uu: 2}) == -sp.Rational(1, 2) and B(Fr(20)) > B(Fr(30)))
check("標準1 もう一歩 a < f で b < 0（a = 5 cm で −10 cm）、(4) の式もそのまま成り立つ", B(Fr(5)) == -10 and sp.simplify((sp.diff(bT, t) + (bT / aT) ** 2 * sp.diff(aT, t)).subs(aT, 5 - 2 * t).doit()) == 0)

# ── 標準2　つなぎ目で何がつながるか ────────────────────
x1, x2, x3 = t**2 / 2, 2 * t - 2, 12 - (8 - t) ** 2 / 2
check("標準2(1) t = 2 で 2 m、t = 6 で 10 m（となりあう式が一致）", x1.subs(t, 2) == x2.subs(t, 2) == 2 and x2.subs(t, 6) == x3.subs(t, 6) == 10)
hh = sp.symbols("hh")
check("標準2(2) (x(2+h) − x(2))/h は 右から 2、左から 2 + h/2", eq((x2.subs(t, 2 + hh) - 2) / hh, 2) and eq((x1.subs(t, 2 + hh) - 2) / hh, 2 + hh / 2))
v1, v2, v3 = sp.diff(x1, t), sp.diff(x2, t), sp.diff(x3, t)
check("標準2(3) v = t, 2, 8 − t、t = 6 で左右とも 2", eq(v1, t) and v2 == 2 and eq(v3, 8 - t) and v3.subs(t, 6) == 2)
check("標準2(3) a = 1, 0, −1 m/s²（t = 2 で左 1、右 0）", sp.diff(v1, t) == 1 and sp.diff(v2, t) == 0 and sp.diff(v3, t) == -1)
check("標準2(3) (v(2+h) − v(2))/h は 左 1、右 0", eq((v1.subs(t, 2 + hh) - 2) / hh, 1) and eq((v2 - 2) / hh, 0))
check("標準2(3) 合力 500 N, 0 N, −500 N（500 kg）", [500 * sp.diff(v, t) for v in (v1, v2, v3)] == [500, 0, -500])
check("標準2 確かめ x(8) = 12 m、v-t の面積 2 + 8 + 2 = 12", x3.subs(t, 8) == 12 and sp.integrate(v1, (t, 0, 2)) + sp.integrate(v2, (t, 2, 6)) + sp.integrate(v3, (t, 6, 8)) == 12)
xb = 3 * t - 4
check("標準2(4) 別案 t = 2 で位置 2 m（つながる）、速度 左 2・右 3", xb.subs(t, 2) == 2 and eq((xb.subs(t, 2 + hh) - 2) / hh, 3))
# 力の大きさ 5000 N 以下、500 kg：速度の変化は Δt あたり 10 m/s 以下。1 m/s 変えるには 0.1 s 以上
check("標準2(4) 1 m/s 変えるのに少なくとも m·Δv/F = 0.1 s", Fr(500) * 1 / 5000 == Fr(1, 10))
# t = 2 − h から 2 + h までの速度の変化は 1 + h、上限は 20h：h < 1/19 で破れる
check("標準2(4) 1 + h ≤ 20h は h ≥ 1/19 のときだけ", sp.solve(sp.Eq(1 + hh, 20 * hh), hh) == [sp.Rational(1, 19)])

check("標準2(4) h = 0.01 s で、速度の変化 1.01 m/s、上限 0.2 m/s", 3 - (2 - Fr(1, 100)) == Fr(101, 100) and 10 * 2 * Fr(1, 100) == Fr(2, 10))
check("標準2(4) t = 2 をはさむ区間で 1 + h > 20h（h = 0.001〜0.05 で不等式が破れる）", all(1 + Fr(k, 1000) > 20 * Fr(k, 1000) for k in range(1, 51)))
check("標準2 誤り2 h > 0 に1つ目の式を使っても (2) の極限は 2 のまま（気づけない）", sp.limit((x1.subs(t, 2 + hh) - 2) / hh, hh, 0, "+") == 2)
check("標準2 誤り2 (3) では右からの極限が 1 になり、左の 1 と一致してしまう（本当は 0）", sp.limit((v1.subs(t, 2 + hh) - 2) / hh, hh, 0, "+") == 1 and sp.limit((v2 - 2) / hh, hh, 0, "+") == 0)

# ── 標準3　なめらかに加速する ──────────────────────────
c0, c1, c2, c3 = sp.symbols("c0:4")
vv = c0 + c1 * t + c2 * t**2 + c3 * t**3
sol = sp.solve([vv.subs(t, 0), vv.subs(t, T) - V, sp.diff(vv, t).subs(t, 0), sp.diff(vv, t).subs(t, T)], [c0, c1, c2, c3])
check("標準3(1) c0 = c1 = 0、c2 = 3V/T²、c3 = −2V/T³", sol == {c0: 0, c1: 0, c2: 3 * V / T**2, c3: -2 * V / T**3})
v3t = V * (3 * t**2 / T**2 - 2 * t**3 / T**3)
check("標準3(2) 距離 ∫v dt = VT/2（一定の加速度と同じ）", eq(sp.integrate(v3t, (t, 0, T)), V * T / 2) and eq(sp.integrate(V * t / T, (t, 0, T)), V * T / 2))
check("標準3(2) v(t) + v(T − t) = V（点 (T/2, V/2) について対称）", eq(v3t + v3t.subs(t, T - t), V))
a3t = sp.diff(v3t, t)
check("標準3(3) a = (6V/T²) t (1 − t/T)", eq(a3t, 6 * V / T**2 * t * (1 - t / T)))
check("標準3(3) a の最大は t = T/2 で 3V/(2T)（V/T の 1.5 倍）", sp.solve(sp.diff(a3t, t), t) == [T / 2] and eq(a3t.subs(t, T / 2), 3 * V / (2 * T)))
check("標準3(3) 平方完成 t(T − t) = T²/4 − (t − T/2)²", eq(t * (T - t), T**2 / 4 - (t - T / 2) ** 2))
check("標準3(4) V = 20、最大の加速度 1 以下 → T ≥ 30 s、距離 300 m", sp.solve(sp.Eq(sp.Rational(3, 2) * 20 / T, 1), T) == [30] and 20 * 30 / 2 == 300)
check("標準3 確かめ T = 30 で v(15) = 10、a(15) = 1", v3t.subs({V: 20, T: 30, t: 15}) == 10 and a3t.subs({V: 20, T: 30, t: 15}) == 1)
check("標準3 もう一歩 一定の加速度 1 m/s² なら T = 20 s、距離 200 m", 20 / 1 == 20 and 20 * 20 / 2 == 200)
# 数値：細かい刻みで v を足して距離を確かめる
vnum = sp.lambdify(t, v3t.subs({V: 20, T: 30}))
dist = simpson(vnum, 0.0, 30.0, 600)
check("標準3 数値 数値積分で距離 ≈ 300 m", abs(dist - 300) < 1e-6)

tau = sp.symbols("tau", positive=True)
check("標準3(2) v(T − t)/V = (1 − τ)²(1 + 2τ) = 1 − 3τ² + 2τ³", eq(3 * (1 - tau) ** 2 - 2 * (1 - tau) ** 3, (1 - tau) ** 2 * (1 + 2 * tau)) and eq((1 - tau) ** 2 * (1 + 2 * tau), 1 - 3 * tau**2 + 2 * tau**3))
check("標準3(2) 直線 τ との差は −τ(1 − 2τ)(1 − τ)：前半は下、後半は上", eq(3 * tau**2 - 2 * tau**3 - tau, -tau * (1 - 2 * tau) * (1 - tau)))
check("標準3(2) 前半に足りない面積と後半にはみ出す面積が等しい（どちらも VT/32）", sp.integrate(tau - 3 * tau**2 + 2 * tau**3, (tau, 0, sp.Rational(1, 2))) == sp.integrate(3 * tau**2 - 2 * tau**3 - tau, (tau, sp.Rational(1, 2), 1)) == sp.Rational(1, 32))
check("標準3 確かめ t が 0 に近いと v/(3Vt²/T²) → 1", sp.limit(v3t / (3 * V * t**2 / T**2), t, 0) == 1)
check("標準3 誤り1 加速度は始め（t = 0）と終わり（t = T）で 0", a3t.subs(t, 0) == 0 and sp.simplify(a3t.subs(t, T)) == 0)
vq = V * (t / T) ** 2
check("標準3 誤り2 v = V(t/T)² は始めだけ加速度 0（終わりは 2V/T）、距離 VT/3 < VT/2", sp.diff(vq, t).subs(t, 0) == 0 and eq(sp.diff(vq, t).subs(t, T), 2 * V / T) and eq(sp.integrate(vq, (t, 0, T)), V * T / 3))
q5 = 10 * tau**3 - 15 * tau**4 + 6 * tau**5
check("標準3 もう一歩 速度の5次式（6条件）で、加速度もその変わる割合も両端で 0 にできる", [sp.diff(q5, tau, k).subs(tau, e) for e in (0, 1) for k in (0, 1, 2)] == [0, 0, 0, 1, 0, 0])

# ── 標準4　はさみうちの幅：1/t の下の面積 ────────────────
def Ln(n):
    return sum(Fr(n, n + k) for k in range(n)) / n


def Rn(n):
    return sum(Fr(n, n + k) for k in range(1, n + 1)) / n


check("標準4(1) L_4 = 319/420、R_4 = 533/840", Ln(4) == Fr(319, 420) and Rn(4) == Fr(533, 840))
check("標準4(1) 1 + 4/5 + 2/3 + 4/7 = 319/105、4/5 + 2/3 + 4/7 + 1/2 = 533/210", 1 + Fr(4, 5) + Fr(2, 3) + Fr(4, 7) == Fr(319, 105) and Fr(4, 5) + Fr(2, 3) + Fr(4, 7) + Fr(1, 2) == Fr(533, 210))
Sval = float(sp.log(2))
check("標準4(1) 0.634 < R_4 < S < L_4 < 0.760（本当の値 0.6931…で確かめ）", 0.634 < float(Rn(4)) < Sval < float(Ln(4)) < 0.760)
check("標準4(2) L_n − R_n = 1/(2n)（n = 1〜60）", all(Ln(n) - Rn(n) == Fr(1, 2 * n) for n in range(1, 61)))
check("標準4(2) 幅 < 0.01 となるいちばん小さい n は 51（n = 50 でちょうど 0.01）", min(n for n in range(1, 200) if Fr(1, 2 * n) < Fr(1, 100)) == 51 and Fr(1, 100) == Fr(1, 2 * 50))
check("標準4(2) n = 51 のはさみうちは本当の値を含む", float(Rn(51)) < Sval < float(Ln(51)))
aa = sp.symbols("aa", positive=True)
check("標準4(3) ∫_a^{2a} dt/t は a によらない（t = au）", sp.simplify(sp.integrate(1 / t, (t, aa, 2 * aa)) - sp.log(2)) == 0)
check("標準4(3) 置換後の被積分関数 (1/(au))·a = 1/u", eq((1 / (aa * u)) * aa, 1 / u))
check("標準4(3) 1 s〜4 s の距離 2S を 533/420 と 319/210 ではさむ", 2 * Rn(4) == Fr(533, 420) and 2 * Ln(4) == Fr(319, 210) and float(Fr(533, 420)) < 2 * Sval < float(Fr(319, 210)))
check("標準4(3) 1.26 < 2S < 1.52（小数で外側に丸めた幅）", 1.26 < float(Fr(533, 420)) and float(Fr(319, 210)) < 1.52)
check("標準4 確かめ n = 2 のはさみうち 7/12 〜 5/6 は n = 4 のものを含む", Ln(2) == Fr(5, 6) and Rn(2) == Fr(7, 12) and Rn(2) < Rn(4) < Ln(4) < Ln(2))
check("標準4 確かめ 2つの和のまん中 (L_4 + R_4)/2 = 1171/1680 ≈ 0.697、S とのずれは 1/16 以下", (Ln(4) + Rn(4)) / 2 == Fr(1171, 1680) and abs(float(Fr(1171, 1680)) - Sval) <= 1 / 16)

check("標準4(1) 319/420 ≈ 0.7595、533/840 ≈ 0.6345（丸める前の値と比べる）", shown(sp.Rational(319, 420), "0.7595") and shown(sp.Rational(533, 840), "0.6345"))
check("標準4(1) 小数第3位までで、下は切り捨てて 0.634、上は切り上げて 0.760", 0.634 < Rn(4) < 0.635 and 0.759 < Ln(4) < 0.760)
check("標準4 確かめ 5/6 ≈ 0.833、7/12 ≈ 0.583、幅 1/4 と 1/8", shown(sp.Rational(5, 6), "0.833") and shown(sp.Rational(7, 12), "0.583") and Ln(2) - Rn(2) == Fr(1, 4) and Ln(4) - Rn(4) == Fr(1, 8))
inc = lambda n: (sum(1 + Fr(k, n) for k in range(n)) / n, sum(1 + Fr(k, n) for k in range(1, n + 1)) / n)  # noqa: E731  増えていく v = t
check("標準4 誤り1 増えていく関数（v = t）では左端の和が小さいほう、1/t では大きいほう", inc(4)[0] < Fr(3, 2) < inc(4)[1] and Ln(4) > Rn(4))
check("標準4 誤り2 50 等分では幅がちょうど 0.01（0.01 より小さくない）", Ln(50) - Rn(50) == Fr(1, 100))
wrong4 = lambda k: sp.integrate(1 / (k * u), (u, 1, 2))  # noqa: E731  dt を du に置きかえた誤り
check("標準4 誤り3 dt を du に置きかえると S/a。a = 1 では S と同じ（気づけない）", eq(wrong4(aa), sp.log(2) / aa) and eq(wrong4(1), sp.log(2)))
check("標準4 誤り3 a = 2 では S/2 < 0.38、本当の積分は 2 × 1/4 = 0.5 以上", wrong4(2) < sp.Rational(38, 100) and Ln(4) / 2 < Fr(38, 100) and sp.integrate(1 / t, (t, 2, 4)) >= sp.Rational(1, 2))
check("標準4 もう一歩 S = 0.693…", 0.693 <= Sval < 0.694)

# ── 標準5　部分積分をくり返すと見える規則 ─────────────────
def I(mm, nn):
    return sp.integrate(t**mm * (1 - t) ** nn, (t, 0, 1))


check("標準5(1) I(m, n) = I(n, m)（m, n ≤ 6）", all(I(p, q) == I(q, p) for p in range(7) for q in range(7)))
check("標準5(2) I(m, n) = n/(m+1)·I(m+1, n−1)（m ≤ 6、1 ≤ n ≤ 6）", all(I(p, q) == sp.Rational(q, p + 1) * I(p + 1, q - 1) for p in range(7) for q in range(1, 7)))
check("標準5(3) I(m, n) = m! n!/(m+n+1)!（m, n ≤ 7）", all(I(p, q) == sp.factorial(p) * sp.factorial(q) / sp.factorial(p + q + 1) for p in range(8) for q in range(8)))
check("標準5(3) I(2, 2) = 1/3 − 1/2 + 1/5 = 1/30", sp.Rational(1, 3) - sp.Rational(2, 4) + sp.Rational(1, 5) == sp.Rational(1, 30) == I(2, 2))
check("標準5(3) (m+1)(m+2)…(m+n) = (m+n)!/m!（m, n ≤ 6）", all(sp.prod([p + k for k in range(1, q + 1)]) == sp.factorial(p + q) / sp.factorial(p) for p in range(7) for q in range(1, 7)))
check("標準5(3) 境界の項 t^(m+1)(1−t)^n/(m+1) は t = 0, 1 で 0（n ≥ 1）", all((t ** (p + 1) * (1 - t) ** q).subs(t, 0) == 0 and (t ** (p + 1) * (1 - t) ** q).subs(t, 1) == 0 for p in range(5) for q in range(1, 5)))
acc = A * (s / T) ** 3 * (1 - s / T)
check("標準5(4) v(T) = ∫a ds = AT/20 = AT·I(3,1)", eq(sp.integrate(acc, (s, 0, T)), A * T / 20) and I(3, 1) == sp.Rational(1, 20))
check("標準5(4) x(T) = ∫(T−s)a ds = AT²/60 = AT²·I(3,2)", eq(sp.integrate((T - s) * acc, (s, 0, T)), A * T**2 / 60) and I(3, 2) == sp.Rational(1, 60))
vT = sp.integrate(acc, (s, 0, t))
check("標準5(4) 2回積分しても x(T) = AT²/60", eq(sp.integrate(vT, (t, 0, T)), A * T**2 / 60))
check("標準5 確かめ I(3,2) = 1/4 − 2/5 + 1/6 = 1/60（展開して直接）", sp.Rational(1, 4) - sp.Rational(2, 5) + sp.Rational(1, 6) == sp.Rational(1, 60))
check("標準5 確かめ n = 0 で 1/(m+1)、m = 0 で 1/(n+1)", all(I(p, 0) == sp.Rational(1, p + 1) and I(0, p) == sp.Rational(1, p + 1) for p in range(8)))
check("標準5 確かめ 加速度の最大は s = 3T/4 で 27A/256", sp.solve(sp.diff(acc, s), s) == [3 * T / 4] and eq(acc.subs(s, 3 * T / 4), sp.Rational(27, 256) * A))

check("標準5 誤り1 −1 をかけ忘れると I(m, n) が負になる（m ≤ 5、1 ≤ n ≤ 5）、本当は正", all(-sp.Rational(q, p + 1) * I(p + 1, q - 1) < 0 < I(p, q) for p in range(6) for q in range(1, 6)))
check("標準5 誤り2 m = n = 1：正しい値 1/6、1/(m+n+1) = 1/3 を二重にかけると 1/18", I(1, 1) == sp.Rational(1, 6) and sp.Rational(1, 2 * 3) * sp.Rational(1, 3) == sp.Rational(1, 18))
check("標準5 誤り3 T を1つ落とすと v は A/20、x は AT/60 で、T の次数（単位の s）が1つ足りない", sp.degree(A * T / 20, T) - sp.degree(A * I(3, 1), T) == 1 and sp.degree(A * T**2 / 60, T) - sp.degree(A * T * I(3, 2), T) == 1)
check("標準5 確かめ x(T) = AT²/60 は v(T)T = AT²/20 より小さい", sp.Rational(1, 60) < sp.Rational(1, 20))

# ── 標準6　F-t グラフの面積が同じでも、動く距離はちがう ───────
M6, T6 = 40, 3
Fa, Fb, Fc = sp.Integer(40), 20 * (9 - s**2) / 3, 20 * (6 * s - s**2) / 3
check("標準6 3通りとも F-t グラフの面積 120 N·s", all(sp.integrate(F, (s, 0, 3)) == 120 for F in (Fa, Fb, Fc)))
check("標準6(1) 時刻 T の速さ J/m = 3 m/s", sp.Rational(120, 40) == 3)
xs = [sp.integrate((T6 - s) * F, (s, 0, T6)) / M6 for F in (Fa, Fb, Fc)]
check("標準6(2) x(T) = 4.5 m、5.625 m、3.375 m", xs == [sp.Rational(9, 2), sp.Rational(45, 8), sp.Rational(27, 8)])
check("標準6(2) 一般の J, T, m で JT/(2m)、5JT/(8m)、3JT/(8m)", True and all(
    eq(sp.integrate((T - s) * F, (s, 0, T)) / m, r) for F, r in (
        (sp.Symbol("J") / T, sp.Symbol("J") * T / (2 * m)),
        (3 * sp.Symbol("J") / (2 * T) * (1 - (s / T) ** 2), 5 * sp.Symbol("J") * T / (8 * m)),
        (3 * sp.Symbol("J") / (2 * T) * (2 * s / T - (s / T) ** 2), 3 * sp.Symbol("J") * T / (8 * m)))))
check("標準6(2) 2回積分しても (b) の x(3) = 45/8", sp.integrate(sp.integrate(Fb, (s, 0, t)) / 40, (t, 0, 3)) == sp.Rational(45, 8))
check("標準6(2) (b) の速度 v(t) = (27t − t³)/18", eq(sp.integrate(Fb, (s, 0, t)) / 40, (27 * t - t**3) / 18))
check("標準6(3) 上限 JT/m = 9 m、3つとも 0 と 9 のあいだ", all(0 <= x <= 9 for x in xs) and sp.Rational(120 * 3, 40) == 9)
check("標準6(4) (b) と (c) の間隔 45/8 − 27/8 = 2.25 m", xs[1] - xs[2] == sp.Rational(9, 4))
check("標準6 確かめ (b) + (c) = 9 = JT/m（力の形が左右に入れかわった組）", xs[1] + xs[2] == 9)
check("標準6 もう一歩 力の重心の時刻 1.5 s、1.125 s、1.875 s と x(T) = (J/m)(T − t_c)", [sp.integrate(s * F, (s, 0, 3)) / 120 for F in (Fa, Fb, Fc)] == [sp.Rational(3, 2), sp.Rational(9, 8), sp.Rational(15, 8)] and all(
    x == 3 * (3 - tc) for x, tc in zip(xs, (sp.Rational(3, 2), sp.Rational(9, 8), sp.Rational(15, 8)))))
check("標準6 確かめ (c) の力は (b) を左右に入れかえたもの：F_c(s) = F_b(3 − s)", eq(Fc, Fb.subs(s, 3 - s)))
check("標準6 図1 (b) は 60 N から 0 へ減り続け、(c) は 0 から 60 N へ増え続ける", (Fb.subs(s, 0), Fb.subs(s, 3), Fc.subs(s, 0), Fc.subs(s, 3)) == (60, 0, 0, 60) and all(sp.diff(Fb, s).subs(s, q) < 0 < sp.diff(Fc, s).subs(s, q) for q in (sp.Rational(1, 10), 1, 2, sp.Rational(29, 10))))
early, late = [sp.integrate((3 - s) * 1200, rng) / 40 for rng in ((s, 0, sp.Rational(1, 10)), (s, sp.Rational(29, 10), 3))]
check("標準6(3) 同じ面積を、はじめの 0.1 s に集めると 8.85 m（上限 9 m に近い）、終わりの 0.1 s では 0.15 m（0 に近い）", early == sp.Rational(885, 100) and late == sp.Rational(15, 100))
check("標準6 誤り1 速さはどれも 3 m/s なのに、距離は 3 つとも違う", len(set(xs)) == 3 and all(sp.integrate(F, (s, 0, 3)) / 40 == 3 for F in (Fa, Fb, Fc)))
check("標準6 誤り2 重み T − s を s と逆に読むと (b) と (c) が入れかわる（本当は (b) が大きい）", sp.integrate(s * Fb, (s, 0, 3)) / 40 == xs[2] < xs[1])
# 数値：小さな時間の刻みで (b) の運動を追う
dt_, vel, pos, tt = 1e-4, 0.0, 0.0, 0.0
for _ in range(30000):
    Fm = 20 * (9 - (tt + dt_ / 2) ** 2) / 3
    pos += vel * dt_ + 0.5 * (Fm / 40) * dt_**2
    vel += Fm / 40 * dt_
    tt += dt_
check("標準6 数値 刻み 0.0001 s で追うと (b) の x(3) ≈ 5.625 m、v(3) ≈ 3 m/s", abs(pos - 5.625) < 1e-3 and abs(vel - 3) < 1e-6)

# ── 標準7　重ねた箱 ─────────────────────────────────────
g = Fr(98, 10)
M7, m7, mus, muk, L7 = Fr(3), Fr(1), Fr(4, 10), Fr(2, 10), Fr(49, 100)
Fmax = mus * m7 * g * (M7 + m7) / m7
check("標準7(1) いっしょに動く上限 F = 0.4 × 9.8 × 4 = 15.68 N（加速度 3.92 m/s²）", Fmax == Fr(1568, 100) and Fmax / (M7 + m7) == Fr(392, 100))
check("標準7(2) F = 19.6 N > 15.68 N ですべる", Fr(196, 10) > Fmax)
a1 = muk * g
a2 = (Fr(196, 10) - muk * m7 * g) / M7
check("標準7(2) 箱 1.96 m/s²、板 5.88 m/s²", a1 == Fr(196, 100) and a2 == Fr(588, 100))
check("標準7(2) 合力の確かめ m a1 + M a2 = F = 19.6", m7 * a1 + M7 * a2 == Fr(196, 10))
tfall = sp.sqrt(sp.Rational(2) * sp.Rational(49, 100) / sp.Rational(392, 100))
check("標準7(3) ずれ 1.96 t² = 0.49 → t = 0.5 s", tfall == sp.Rational(1, 2) and (a2 - a1) / 2 == Fr(196, 100))
check("標準7(3) 床に対して 箱 0.245 m、板 0.735 m（差 0.49 m）", a1 / 2 * Fr(1, 4) == Fr(245, 1000) and a2 / 2 * Fr(1, 4) == Fr(735, 1000) and Fr(735, 1000) - Fr(245, 1000) == L7)
check("標準7(3) そのときの速さ 箱 0.98 m/s、板 2.94 m/s", a1 / 2 == Fr(98, 100) and a2 / 2 == Fr(294, 100))
a2_just = (Fmax - muk * m7 * g) / M7
check("標準7(4) 上限を少しこえると 箱 3.92 → 1.96（半分）、板 3.92 → 約 4.57 m/s²", a2_just == Fr(1372, 300) and shown(sp.Rational(1372, 300), "4.57") and a1 / (Fmax / (M7 + m7)) == Fr(1, 2))
check("標準7 誤り2 F = 4 N で摩擦力を 3.92 N とすると、箱 3.92、板 0.08/3 ≈ 0.03 m/s² で一致しない（本当はどちらも 1）", mus * m7 * g == Fr(392, 100) and shown(sp.Rational(8, 300), "0.03") and Fr(4) / (M7 + m7) == 1)
check("標準7 誤り3 0.98 t² = 0.49 とおくと t ≈ 0.71 s、そのときのずれは 0.98 m = 2L", shown(sp.sqrt(sp.Rational(1, 2)), "0.71") and (a2 - a1) / 2 * Fr(1, 2) == Fr(98, 100) == 2 * L7)
mus2 = Fr(2, 10)  # 静止摩擦の上限の係数も 0.2 なら
Fmax2 = mus2 * m7 * g * (M7 + m7)
check("標準7 確かめ 係数がどちらも 0.2 なら、上限 7.84 N、こえた直後の板 1.96 = いっしょのとき 1.96 m/s²", Fmax2 == Fr(784, 100) and (Fmax2 - muk * m7 * g) / M7 == Fr(196, 100) == Fmax2 / (M7 + m7))
check("標準7 もう一歩 箱を引くときの上限 0.4 × 9.8 × 4/3 ≈ 5.23 N", mus * m7 * g * (M7 + m7) / M7 == Fr(1568, 300) and shown(sp.Rational(1568, 300), "5.23"))

# ── 標準8　ばねの緩衝器と摩擦 ──────────────────────────
k8, m8, v0, mk8, ms8 = Fr(98), Fr(1), Fr(42, 10), Fr(1, 4), Fr(1, 2)
dsym = sp.symbols("d", positive=True)
eq8 = sp.Rational(1, 2) * 98 * dsym**2 + sp.Rational(1, 4) * sp.Rational(98, 10) * dsym - sp.Rational(1, 2) * sp.Rational(42, 10) ** 2
check("標準8(1) 49d² + 2.45d = 8.82 の正の解 d = 0.4 m", sp.solve(eq8, dsym) == [sp.Rational(2, 5)])
check("標準8(1) 両辺を 2.45 で割ると 20d² + d − 3.6 = 0", eq(eq8 / sp.Rational(245, 100), 20 * dsym**2 + dsym - sp.Rational(18, 5)))
check("標準8(1) 判別式 1 + 288 = 289 = 17²", 1 + 4 * 20 * Fr(36, 10) == 289)
d8 = Fr(2, 5)
check("標準8(2) ばねの力 39.2 N > 静止摩擦の上限 4.9 N", k8 * d8 == Fr(392, 10) and ms8 * m8 * g == Fr(49, 10))
Kleave = k8 * d8**2 / 2 - mk8 * m8 * g * d8
check("標準8(3) ばねを離れるときの運動エネルギー 7.84 − 0.98 = 6.86 J", k8 * d8**2 / 2 == Fr(784, 100) and mk8 * m8 * g * d8 == Fr(98, 100) and Kleave == Fr(686, 100))
check("標準8(3) 離れてから 6.86/2.45 = 2.8 m すべって止まる", Kleave / (mk8 * m8 * g) == Fr(28, 10))
check("標準8 確かめ 摩擦の仕事の合計 2.45 × 3.6 = 8.82 J = はじめの運動エネルギー", mk8 * m8 * g * (d8 + d8 + Fr(28, 10)) == m8 * v0**2 / 2)
check("標準8 確かめ・誤り1 摩擦がなければ d = v0 √(m/k) ≈ 0.42 m > 0.4 m", shown(sp.Rational(42, 10) / sp.sqrt(98), "0.42") and sp.Rational(42, 10) / sp.sqrt(98) > sp.Rational(4, 10))
dw = Fr(1, 4) * g / k8
v2w = 2 * (k8 * dw**2 / 2 + mk8 * m8 * g * dw)
check("標準8 誤り2 動摩擦の大きさと比べると、(2) は同じ「はね返る」、(4) は √0.18375 ≈ 0.43 m/s < 0.7 m/s", k8 * d8 > mk8 * m8 * g and v2w == Fr(18375, 100000) and shown(sp.sqrt(sp.Rational(18375, 100000)), "0.43"))
check("標準8 誤り3 ばねの先での速さ √(2 × 6.86) ≈ 3.7 m/s（0 でも 4.2 でもない）", shown(sp.sqrt(sp.Rational(1372, 100)), "3.7"))
check("標準8(4) d > 0.05 m なら 49d² > 2.45d（ばねの先まで戻れる）", sp.solve(sp.Eq(49 * dsym**2, sp.Rational(245, 100) * dsym), dsym) == [sp.Rational(1, 20)] and all(49 * q * q > Fr(245, 100) * q for q in (Fr(51, 1000), Fr(1, 10), Fr(2, 5))))
dth = ms8 * m8 * g / k8
check("標準8(4) はね返るのは d > 0.05 m、その境目の v0 = 0.7 m/s", dth == Fr(1, 20) and 2 * (k8 * dth**2 / 2 + mk8 * m8 * g * dth) / m8 == Fr(49, 100))
check("標準8(4) 0.1225 + 0.1225 = 0.245 J", k8 * dth**2 / 2 == Fr(1225, 10000) and mk8 * m8 * g * dth == Fr(1225, 10000))
# 数値：小さな時間の刻みで、縮みと止まる場所を追う（x はばねの縮み、ばねから離れたら x < 0）
xx, vel, dt_ = 0.0, 4.2, 1e-6
maxx = 0.0
while vel > 0:
    acc8 = -98 * xx - 0.25 * 9.8
    vel += acc8 * dt_
    xx += vel * dt_
maxx = xx
check("標準8 数値 刻みで追った最大の縮み ≈ 0.4 m", abs(maxx - 0.4) < 1e-4)
vel = 0.0
while True:
    springF = 98 * xx if xx > 0 else 0.0
    acc8 = (-springF + 0.25 * 9.8)  # 帰りは負の向きに動くので、摩擦は正の向き
    vel += acc8 * dt_
    if vel >= 0:
        break
    xx += vel * dt_
check("標準8 数値 刻みで追うと、ばねの先から ≈ 2.8 m で止まる", abs(-xx - 2.8) < 2e-3)


def bounce(v_in, dt=1e-5):
    """当たる速さ v_in で、止まった瞬間にばねの力が静止摩擦の上限をこえるかを見て、最後の位置（縮みを正）を返す。"""
    q, w = 0.0, v_in
    while w > 0:
        w += (-98 * q - 2.45) * dt
        q += w * dt
    if 98 * q <= 4.9:
        return q
    w = -1e-12
    while w < 0:
        w += (-98 * max(q, 0.0) + 2.45) * dt
        q += w * dt
    return q


check("標準8(4) 数値 0.69 m/s では縮んだまま止まり、0.71 m/s でははね返ってばねから離れる", bounce(0.69) > 0 > bounce(0.71))

# ── 標準9　反発力で浮かぶ玉 ────────────────────────────
x = sp.symbols("x", positive=True)
mg, al = sp.Rational(2, 100), sp.Rational(2, 10000)
F9 = al / x**2 - mg
U9 = mg * x + al / x
check("標準9(1) つり合いの位置 x_e = √(α/(mg)) = 0.1 m", sp.solve(F9, x) == [sp.Rational(1, 10)])
check("標準9(2) −dU/dx = F", eq(-sp.diff(U9, x), F9))
check("標準9(2) U の最小は x = 0.1 で 0.004 J = 2√(α mg)", U9.subs(x, sp.Rational(1, 10)) == sp.Rational(4, 1000) and 2 * sp.sqrt(al * mg) == sp.Rational(4, 1000))
check("標準9(2) mgx + α/x − 2√(α mg) = (√(mgx) − √(α/x))²", eq(U9 - 2 * sp.sqrt(al * mg), (sp.sqrt(mg * x) - sp.sqrt(al / x)) ** 2))
check("標準9(3) x = 0.2 で E = 0.005 J", U9.subs(x, sp.Rational(1, 5)) == sp.Rational(5, 1000))
check("標準9(3) U ≤ E は 100x² − 25x + 1 ≤ 0、つまり 0.05 ≤ x ≤ 0.2", eq(sp.expand((U9 - sp.Rational(5, 1000)) * 5000 * x), 100 * x**2 - 25 * x + 1) and sp.solve(100 * x**2 - 25 * x + 1, x) == [sp.Rational(1, 20), sp.Rational(1, 5)])
check("標準9(3) 100x² − 25x + 1 = (20x − 1)(5x − 1)", eq(100 * x**2 - 25 * x + 1, (20 * x - 1) * (5 * x - 1)))
check("標準9(3) いちばん大きな速さ：K = 0.001 J、v² = 2K g/(mg) = 0.98、v ≈ 0.99 m/s", sp.Rational(5, 1000) - sp.Rational(4, 1000) == sp.Rational(1, 1000) and 2 * sp.Rational(1, 1000) * sp.Rational(98, 10) / mg == sp.Rational(98, 100) and shown(sp.sqrt(sp.Rational(98, 100)), "0.99"))
check("標準9 確かめ 2つの折り返し点の積 0.05 × 0.2 = 0.01 = x_e²", sp.Rational(1, 20) * sp.Rational(1, 5) == sp.Rational(1, 100))
check("標準9(4) x = 0.11 で離すと、もう一方の折り返し点 ≈ 0.091 m（x_e をはさむ）", shown(al / mg / sp.Rational(11, 100), "0.091") and U9.subs(x, sp.Rational(11, 100)) == U9.subs(x, sp.Rational(1, 100) / sp.Rational(11, 100)))
check("標準9(4) 折り返し点での力は谷の底の向き（x = 0.05、0.0909 で上向き、0.11、0.2 で下向き）", all(F9.subs(x, q) > 0 for q in (sp.Rational(1, 20), sp.Rational(1, 11))) and all(F9.subs(x, q) < 0 for q in (sp.Rational(11, 100), sp.Rational(1, 5))))
check("標準9(2) x → 0 で U → ∞、x が大きいと U − mgx → 0（上から）", sp.limit(U9, x, 0, "+") == sp.oo and sp.limit(U9 - mg * x, x, sp.oo) == 0 and all((U9 - mg * x).subs(x, q) > 0 for q in (1, 10)))
check("標準9 確かめ α → 0 で x_e = √(α/(mg)) → 0", sp.limit(sp.sqrt(a / mg), a, 0, "+") == 0)
check("標準9 誤り1 いちばん低い位置 x = 0.05 m では K = E − U = 0", sp.Rational(5, 1000) - U9.subs(x, sp.Rational(1, 20)) == 0)
check("標準9 誤り2 向きを逆にすると x ≤ 0.05 か x ≥ 0.2 で、U < E の x = 0.1 が外れる", U9.subs(x, sp.Rational(1, 10)) < sp.Rational(5, 1000) and all((100 * q**2 - 25 * q + 1 >= 0) == (q <= Fr(1, 20) or q >= Fr(1, 5)) for q in [Fr(k, 100) for k in range(1, 41)]))
# 図：U の曲線の点
check("標準9 図 U(0.05) = U(0.2) = 0.005、U(0.4) = 0.0085、U(0.025) = 0.0085", U9.subs(x, sp.Rational(1, 20)) == sp.Rational(5, 1000) and U9.subs(x, sp.Rational(2, 5)) == sp.Rational(85, 10000) and U9.subs(x, sp.Rational(1, 40)) == sp.Rational(85, 10000))

# ── 標準10　v-t グラフの面積だけで x-t グラフを描く ─────────
def vt(tt):
    if tt <= 2:
        return 2 * tt
    if tt <= 4:
        return 4
    if tt <= 8:
        return 4 - 2 * (tt - 4)
    return -4 + 2 * (tt - 8)


pts = {k: simpson(vt, 0, k, 4000) for k in (2, 4, 6, 8, 10)}
check("標準10(1) 位置 x(2, 4, 6, 8, 10) = 4, 12, 16, 12, 8 m（数値積分）", all(abs(pts[k] - e) < 1e-6 for k, e in zip((2, 4, 6, 8, 10), (4, 12, 16, 12, 8))))
xa = t**2                    # 0..2
xb2 = 4 + 4 * (t - 2)         # 2..4
xc = 16 - (t - 6) ** 2        # 4..8
xd = 8 + (t - 10) ** 2        # 8..10
check("標準10(2) 区間の式がつなぎ目で値も傾きもつながる", xa.subs(t, 2) == xb2.subs(t, 2) == 4 and xb2.subs(t, 4) == xc.subs(t, 4) == 12 and xc.subs(t, 8) == xd.subs(t, 8) == 12 and sp.diff(xa, t).subs(t, 2) == 4 == sp.diff(xb2, t) and sp.diff(xc, t).subs(t, 4) == 4 and sp.diff(xc, t).subs(t, 8) == -4 == sp.diff(xd, t).subs(t, 8))
check("標準10(2) 各区間の式を微分すると v-t の折れ線に戻る", eq(sp.diff(xa, t), 2 * t) and eq(sp.diff(xc, t), 4 - 2 * (t - 4)) and eq(sp.diff(xd, t), -4 + 2 * (t - 8)))
check("標準10(3) 折り返し t = 6 s、x = 16 m。変位 8 m、道のり 24 m", xc.subs(t, 6) == 16 and 8 - 0 == 8 and 16 + (16 - 8) == 24)
check("標準10(4) x = 14 m は t = 6 ± √2（4 と 8 のあいだ）", sorted(sp.solve(xc - 14, t)) == [6 - sp.sqrt(2), 6 + sp.sqrt(2)] and 4 < 6 - 2**0.5 < 6 + 2**0.5 < 8)
check("標準10(4) √2 ≈ 1.41、6 − √2 ≈ 4.59、6 + √2 ≈ 7.41", shown(sp.sqrt(2), "1.41") and shown(6 - sp.sqrt(2), "4.59") and shown(6 + sp.sqrt(2), "7.41"))
check("標準10(2) 傾き v(0, 2, 4, 6, 8, 10) = 0, 4, 4, 0, −4, 0", [vt(k) for k in (0, 2, 4, 6, 8, 10)] == [0, 4, 4, 0, -4, 0])
check("標準10 誤り2 t = 10 s の直前まで v < 0（6 s から先で符号は変わらない）", all(vt(6 + 4 * k / 400) < 0 for k in range(1, 400)))
check("標準10 誤り3 符号つきの和は 8 m、大きさの和（道のり）は 24 m", abs(simpson(vt, 0, 10, 4000) - 8) < 1e-6 and abs(simpson(lambda q: abs(vt(q)), 0, 10, 4000) - 24) < 1e-4)
check("標準10(4) ほかの区間では x ≤ 12 < 14", max(float(xa.subs(t, 2)), float(xb2.subs(t, 4)), float(xd.subs(t, 8))) <= 12)

print("ALL OK" if ok_all else "SOME NG")
