#!/usr/bin/env python3
"""読み物 第11巻「粒子から場へ」の検算。本文の式と数値、図の曲線のもとの式と図に書いた数を、SymPy と数値で確かめる。
図の式は readers/r11/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r11/checks/check_r11.py   （各行が OK なら合格）"""
import math
import pathlib
import re

import sympy as sp

x, t, h = sp.symbols("x t h", real=True)
v, a, k, w, S, rho, m, K, L = sp.symbols("v a k omega S rho m K L", positive=True)
pi = math.pi
HERE = pathlib.Path(__file__).resolve().parent.parent
FIGS = (HERE / "figs.typ").read_text()


def check(name, cond):
    if not cond:
        raise AssertionError(name)
    print("OK  " + name)


def eq(p, q):
    return sp.simplify(sp.expand_trig(sp.expand(p - q))) == 0


def close(p, q, tol=1e-9):
    return abs(float(p) - float(q)) < tol


def rounds(val, shown):
    """本文に書いた桁（文字列）に丸めると一致するか"""
    d = len(shown.split(".")[1]) if "." in shown else 0
    return f"{val:.{d}f}" == shown


# ── はじめに・おわりに ─────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", FIGS))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])

# ── 第1章 ─────────────────────────────────────────
check("第1章 原子の間隔 3e-10 m、長さ 0.65 m なら、約2×10^9個", 1.9e9 < 0.65 / 3e-10 < 2.3e9)
check("第1章 ずれ 1、4、9：右へ 5、左へ 3、残り 2。平均 5 との差 1 の2倍", 9 - 4 == 5 and 4 - 1 == 3 and 5 - 3 == 2 == 2 * ((1 + 9) / 2 - 4))
um, u0, up = sp.symbols("u_m u_0 u_p")
check("第1章 ばね2本の力の和 k(u₊ − u) − k(u − u₋) = k(u₊ − 2u + u₋) = 2k(平均 − u)",
      eq(K * (up - u0) - K * (u0 - um), K * (up - 2 * u0 + um)) and eq(K * (up - 2 * u0 + um), 2 * K * ((up + um) / 2 - u0)))
U = lambda s: s * s
for aa, l, r, av, gap in ((1, 1, 9, 5, 1), (0.5, 2.25, 6.25, 4.25, 0.25), (0.25, 3.0625, 5.0625, 4.0625, 0.0625)):
    check(f"図1.2 間隔 {aa} cm：両隣 {l}、{r}、平均 {av}、差 {gap}、差 ÷ 間隔² = 1、差 = (曲がり方 2)/2 × 間隔²",
          close(U(2 - aa), l) and close(U(2 + aa), r) and close((l + r) / 2, av) and close(av - 4, gap) and close(gap / aa**2, 1) and close(gap, 2 / 2 * aa**2))
check("第1章 質量が半分・ばね定数が2倍で、同じ差への加速度は4倍。4分の1の差と合わせて、もとと同じ（次は16倍と16分の1）", (2 / 0.5) * 0.25 == 1 and (4 / 0.25) * 0.0625 == 1)
check("第1章 間隔 1 cm：傾き 3 → 5（2 増える）。間隔 0.5 cm：3.5 → 4.5（1 増える。1 cm あたり 2）",
      (4 - 1) / 1 == 3 and (9 - 4) / 1 == 5 and (4 - 2.25) / .5 == 3.5 and (6.25 - 4) / .5 == 4.5 and (4.5 - 3.5) / .5 == 2)
f = sp.Function("f")
check("第1章 (u₊ − 2u + u₋)/a² の行き先は ∂²u/∂x²", sp.simplify(sp.limit((sp.exp(x + h) - 2 * sp.exp(x) + sp.exp(x - h)) / h**2, h, 0) - sp.exp(x)) == 0)
check("第1章 m u'' = k(…) を a で割ると (m/a)u'' = ka(…)/a²", eq(K * h / a, (K * a) * h / a**2))
check("第1章 細かくしても m/a と ka は変わらない（a、m → 半分、k → 2倍）", eq((m / 2) / (a / 2), m / a) and eq((2 * K) * (a / 2), K * a))
F12 = 0.75 * sp.sin(0.95 * x) + 0.18 * sp.sin(1.9 * x + 0.6)
F12dd = -0.75 * 0.95 * 0.95 * sp.sin(0.95 * x) - 0.18 * 1.9 * 1.9 * sp.sin(1.9 * x + 0.6)
check("図1.3 矢印のもとの式は、曲線の2階微分", all(close(sp.diff(F12, x, 2).subs(x, q), F12dd.subs(x, q), 1e-9) for q in (0.55, 3.1, 5, 7.8)))
check("図1.3 山（x = 1.45、7.8 のあたり）で下向き、谷（x = 5.0）で上向き", F12dd.subs(x, 1.45) < 0 and F12dd.subs(x, 7.8) < 0 and F12dd.subs(x, 5.0) > 0)
check("図1.4 谷の部分の両端の傾きは −0.36 と 0.36（u = 0.62 + 0.2X²、X = ±0.9）、残る力は縦の成分の和", close(0.4 * 0.9, 0.36) and "2 * T * 0.36 / calc.sqrt(1 + 0.36 * 0.36)" in FIGS)
Sv, rv = 90, 1.0e-3
V = math.sqrt(Sv / rv)
check("第1章 張力 90 N、1.0 g/m：90 ÷ 0.0010 = 90000、v = 300 m/s", close(Sv / rv, 90000, 1e-6) and close(V, 300))
dev = lambda n: 1 - math.sin(pi / n) / (pi / n)
check("第1章 波長が間隔の10倍なら振動数の違い 1.6%、100倍なら 0.016%", rounds(100 * dev(10), "1.6") and rounds(100 * dev(100), "0.016"))
check("第1章 弦の波長 1 m くらいは、原子の間隔の約3×10^9倍", 2e9 < 1 / 3e-10 < 9e9 and 2e9 < 1.3 / 3e-10 < 9e9)

# ── 第2章 ─────────────────────────────────────────
b, hh = 0.5, 0.01
check("第2章 斜面 0.5 m を 300 m/s で通る時間は 1/600 s、点の速さ 0.01 × 600 = 6 m/s、波の50分の1", close(b / 300, 1 / 600) and close(hh * 600, 6) and close(300 / 6, 50))
check("第2章 傾き 0.01 ÷ 0.5 = 0.02、× 300 = 6 m/s", close(hh / b, 0.02) and close(hh / b * 300, 6))
g = sp.Function("g")
u = f(x - v * t)
check("第2章 f(x − vt)：点の速さは傾きの v 倍（向きは逆）、加速度は曲がり方の v² 倍", eq(sp.diff(u, t).doit(), -v * sp.diff(u, x).doit()) and sp.simplify(sp.diff(u, t, 2).doit() - v**2 * sp.diff(u, x, 2).doit()) == 0)
check("第2章 前の斜面（傾きが負）で点は上へ、後ろの斜面（傾きが正）で下へ", -300 * (-0.02) > 0 > -300 * 0.02)
c = sp.symbols("c", positive=True)
s0 = sp.symbols("s", positive=True)
# 角（傾きが s だけ変わる、幅 δ）を速さ c で通ると、加速度 v² s/δ が時間 δ/c はたらき、速度は v² s/c 変わる。これが c s に等しいのは c = v のときだけ
check("第2章 すその角で得る速度 v²s/c が、斜面の点の速さ cs と合うのは c = v のときだけ", sp.solve(sp.Eq(v**2 * s0 / c, c * s0), c) == [v])
tot = f(x - v * t) + g(x + v * t)
check("第2章 f(x − vt) + g(x + vt) は波動方程式の解", sp.simplify((sp.diff(tot, t, 2) - v**2 * sp.diff(tot, x, 2)).doit()) == 0)
gau = sp.exp(-x**2)
half = (gau.subs(x, x - v * t) + gau.subs(x, x + v * t)) / 2
check("第2章 静かにはなした山：半分ずつの和は、時刻0に形が同じで、速度は0", eq(half.subs(t, 0), gau) and sp.simplify(sp.diff(half, t).subs(t, 0)) == 0)
sm = lambda s: sp.cos(k * (x - s * v * t)) + sp.cos(3 * k * (x - s * v * t)) / 9
check("第2章 同じ向きの正弦波の和は、形のまま走る。逆向きどうしの和は、形のままではない", eq(sm(1), sm(1).subs(t, 0).subs(x, x - v * t)) and not eq((sm(1) + sm(-1)) / 2, sm(1)) and not eq((sm(1) + sm(-1)) / 2, sm(-1)))
check("図2.1 1/300 s で山は 1 m 進む（頂上 1 m → 2 m）", close(300 / 300, 1))
check("図2.2 vt = 0.25、0.5、1.0 m は 0.83、1.7、3.3 ms", rounds(0.25 / 300 * 1e3, "0.83") and rounds(0.5 / 300 * 1e3, "1.7") and rounds(1.0 / 300 * 1e3, "3.3"))
tri = lambda q: max(0, 1 - abs(q) / 0.5)
check("図2.2 3.3 ms の山の高さは半分の 0.5 cm（x = ±1 m）、まん中は 0", close(0.5 * (tri(0) + tri(2)), 0.5) and close(0.5 * (tri(-1) + tri(1)), 0))
check("第2章 300 m 先に届くのは 1 s 後", close(300 / 300, 1))
check("第2章 440 Hz の波長 0.68 m、880 Hz は 0.34 m", rounds(300 / 440, "0.68") and rounds(300 / 880, "0.34"))
fq, lam = sp.symbols("f_ lambda_", positive=True)
check("第2章 位相速度：ω/k = 2πf ÷ (2π/λ) = fλ", eq((2 * sp.pi * fq) / (2 * sp.pi / lam), fq * lam))

# ── 第3章 ─────────────────────────────────────────
A = sp.symbols("A")
right, left = A * sp.cos(k * x - w * t), -A * sp.cos(k * x + w * t)
check("第3章 a cos(kx − ωt) − a cos(kx + ωt) = 2a sin kx sin ωt", eq(right + left, 2 * A * sp.sin(k * x) * sp.sin(w * t)))
check("第3章 x = 0：a cos ωt と −a cos ωt（和は0）。x = λ/4：どちらも a sin ωt",
      eq(right.subs(x, 0), A * sp.cos(w * t)) and eq(left.subs(x, 0), -A * sp.cos(w * t)) and eq(right.subs(x, sp.pi / 2 / k), A * sp.sin(w * t)) and eq(left.subs(x, sp.pi / 2 / k), A * sp.sin(w * t)))
check("第3章 節の間隔は半波長：sin(k(x + λ/2)) = −sin kx", eq(sp.sin(k * (x + sp.pi / k)), -sp.sin(k * x)))
check("図3.1 ωt = π/6、π/2、7π/6 は 1/12、1/4、7/12 周期。和の振れ幅は 0.5、1、−0.5（× 2a）", all(close(q / (2 * pi), r) for q, r in ((pi / 6, 1 / 12), (pi / 2, 1 / 4), (7 * pi / 6, 7 / 12))) and close(math.sin(pi / 6), .5) and close(math.sin(7 * pi / 6), -.5))
Lg = 0.65
check("第3章 L = 0.65 m：波長 1.3、0.65、0.43 m、振動数 231、462、692 Hz（300 ÷ 1.3 から）",
      all(rounds(2 * Lg / n, wl) and rounds(n * 300 / (2 * Lg), fr) for n, wl, fr in ((1, "1.3", "231"), (2, "0.65", "462"), (3, "0.43", "692"))) and rounds(300 / 1.3, "231"))
check("第3章 5倍振動は 1154 Hz", rounds(5 * 300 / 1.3, "1154"))
check("図3.2 波長 1.0 m は、右端で 0 にならない（半波長が 1.3 個）", close(2 * Lg / 1.0, 1.3) and abs(math.sin(1.3 * pi)) > 0.5)
check("第3章 片方が自由な端：波長は 4L、振動数は 300/(4 × 0.65) = 115 Hz（半分）。4分の1波長が奇数個で傾き0", rounds(300 / 2.6, "115") and close(300 / 2.6 * 2, 300 / 1.3) and all(abs(math.cos((2 * n - 1) * pi / 2)) < 1e-12 for n in (1, 2, 3)))
bn = lambda n: 2 * (sp.integrate(2 * x * sp.sin(n * sp.pi * x), (x, 0, sp.Rational(1, 2))) + sp.integrate(2 * (1 - x) * sp.sin(n * sp.pi * x), (x, sp.Rational(1, 2), 1)))
b1 = sp.simplify(bn(1))
check("第3章 まん中をつまんだ三角の部品：8/π²、比は 1、0、−1/9、0、1/25", eq(b1, 8 / sp.pi**2) and [sp.simplify(bn(n) / b1) for n in (2, 3, 4, 5)] == [0, -sp.Rational(1, 9), 0, sp.Rational(1, 25)])
c0 = 8 / pi**2
check("第3章 まん中の高さ：0.81、0.90、0.93", rounds(c0, "0.81") and rounds(c0 * (1 + 1 / 9), "0.90") and rounds(c0 * (1 + 1 / 9 + 1 / 25), "0.93"))
check("第3章 1往復 2 × 0.65 = 1.3 m、1.3/300 s = 基本振動の周期（およそ231分の1秒）", close(2 * Lg, 1.3) and close(1.3 / 300, 1 / (300 / 1.3)) and rounds(300 / 1.3, "231"))
check("第3章 周期 2L/v で、どの倍振動も n 回ちょうどゆれて、もとの形に戻る", all(close(math.cos(n * pi * 300 / Lg * 1.3 / 300), 1, 1e-9) for n in (1, 3, 5)))

# ── 第4章 ─────────────────────────────────────────
kin, pot = 0.5 * 0.0010 * 6**2, 0.5 * 90 * 0.02**2
check("第4章 運動 ½ × 0.0010 × 6² = 0.018 J/m、のび ½ × 90 × 0.02² = 0.018 J/m、合わせて 0.036 J/m", close(kin, 0.018) and close(pot, 0.018) and close(kin + pot, 0.036))
check("第4章 走る波では、いつも2つが等しい（ρv² = S）", sp.simplify((rho * sp.diff(u, t)**2 / 2 - S * sp.diff(u, x)**2 / 2).doit().subs(v, sp.sqrt(S / rho))) == 0)
check("第4章 斜面は前後で 1 m：山のエネルギー 0.036 J", close(0.036 * (0.5 + 0.5), 0.036))
check("図4.1 斜面は 0.5〜1.0 m と 2.0〜2.5 m、平らな頂上は横に 1 m", close(2.0 - 1.0, 1) and "(0.5, 1.0, 2.0, 2.5)" in FIGS)
check("第4章 流れ 0.036 × 300 = 10.8 W、およそ 11 W（張力 × 傾き × 点の速さ とも同じ）", close(0.036 * 300, 10.8) and close(90 * 0.02 * 6, 10.8))
st = 2 * A * sp.sin(k * x) * sp.sin(w * t)
P = -S * sp.diff(st, x) * sp.diff(st, t)
check("第4章 定在波のエネルギーの流れは、1周期で平均すると0", sp.simplify(sp.integrate(sp.expand_trig(P), (t, 0, 2 * sp.pi / w))) == 0)
Z1 = math.sqrt(rv * Sv)
check("第4章 縦の力 90 × 0.02 = 1.8 N、6 m/s で割って 0.30 = √(ρS)、線密度4倍で Z は2倍、1/4 で半分", close(90 * .02, 1.8) and close(1.8 / 6, .30) and close(Z1, .30) and close(math.sqrt(4 * rv * Sv), 2 * Z1) and close(math.sqrt(rv / 4 * Sv), Z1 / 2))
Ba, Ca, Za, Zb = sp.symbols("B C Z_1 Z_2")
sol = sp.solve([1 + Ba - Ca, Za * (1 - Ba) - Zb * Ca], [Ba, Ca])
check("第4章 1 + B = C と Z₁(1 − B) = Z₂C から B = (Z₁ − Z₂)/(Z₁ + Z₂)", eq(sol[Ba], (Za - Zb) / (Za + Zb)) and eq(sol[Ca], 2 * Za / (Za + Zb)))
heavy = {q: e.subs({Za: 1, Zb: 2}) for q, e in sol.items()}
light = {q: e.subs({Za: 2, Zb: 1}) for q, e in sol.items()}
R = sp.Rational
check("第4章 重い弦：B = −1/3、C = 2/3、反射 1/9、透過 2 × (2/3)² = 8/9、和 1", heavy[Ba] == -R(1, 3) and heavy[Ca] == R(2, 3) and heavy[Ba]**2 == R(1, 9) and 2 * heavy[Ca]**2 == R(8, 9) and R(1, 9) + R(8, 9) == 1)
check("第4章 軽い弦：B = 1/3、C = 4/3、透過 ½ × (4/3)² = 8/9、和 1", light[Ba] == R(1, 3) and light[Ca] == R(4, 3) and light[Ca]**2 / 2 == R(8, 9) and light[Ba]**2 + light[Ca]**2 / 2 == 1)
check("第4章 Z₂ → ∞ で B/A → −1、Z₂ → 0 で +1、Z₁ = Z₂ で 0", sp.limit(sol[Ba].subs(Za, 1), Zb, sp.oo) == -1 and sol[Ba].subs({Za: 1, Zb: 0}) == 1 and sol[Ba].subs({Za: 1, Zb: 1}) == 0)
check("図4.2 重い弦では速さ半分（幅も位置も 1/2）、軽い弦では2倍", close(math.sqrt(Sv / (4 * rv)), V / 2) and close(math.sqrt(Sv / (rv / 4)), 2 * V))
m1, m2, V0, a1, a2 = sp.symbols("m1 m2 V0 a1 a2", positive=True)
col = sp.solve([m1 * V0 - m1 * a1 - m2 * a2, V0 - (a2 - a1)], [a1, a2])
check("第4章 台車の弾性衝突の速さの割合は、Z を質量に替えた形", eq(col[a1] / V0, (m1 - m2) / (m1 + m2)) and eq(col[a2] / V0, 2 * m1 / (m1 + m2)))
check("第4章 相手のほうが重い：逆向き。相手のほうが軽い：前へ進み、相手ははじめの速さより速い（同じ重さなら止まる）", (1 - 2) / 3 < 0 < (2 - 1) / 3 and 2 * 2 / 3 > 1 and col[a1].subs(m2, m1) == 0)

# ── 第5章 ─────────────────────────────────────────
G = 9.8
vp = lambda lm: math.sqrt(G * lm / (2 * pi))
kk = lambda lm: 2 * pi / lm
om = lambda lm: math.sqrt(G * kk(lm))
check("第5章 深い水：波長 10 m で 3.95 m/s、40 m で2倍の 7.9 m/s、11 m で 4.14 m/s、差 0.193 m/s（1 ÷ 0.193 = 5.2 s）", rounds(vp(10), "3.95") and rounds(vp(40), "7.9") and close(vp(40), 2 * vp(10)) and rounds(vp(11), "4.14") and rounds(vp(11) - vp(10), "0.193") and rounds(1 / 0.193, "5.2"))
T = 1 / (vp(11) - vp(10))
check("第5章 1 m 追いつくのに 5.2 s、そのあいだに山は 20.5 m、そろった場所は 10.5 m 前、速さ 2.0 m/s", rounds(T, "5.2") and rounds(vp(10) * T, "20.5") and rounds(vp(10) * T - 10, "10.5") and rounds((vp(10) * T - 10) / T, "2.0") and rounds(10.5 / 5.2, "2.0"))
check("第5章 5.2 s 後、長い波の1つ後ろの山も同じ場所に来る", close(-11 + vp(11) * T, -10 + vp(10) * T))
dk, dw = kk(10) - kk(11), om(10) - om(11)
check("第5章 山と谷が出会うのは 55 m 先、模様のくり返しは 110 m", close(2 * pi / dk, 110, 1e-6) and close(pi / dk, 55, 1e-6))
check("第5章 角振動数の差 0.115 rad/s、波数の差 0.057 rad/m、割って 2.0 m/s（追いつきの計算と同じ値）", rounds(dw, "0.115") and rounds(dk, "0.057") and rounds(dw / dk, "2.0") and rounds(0.115 / 0.057, "2.0") and close(dw / dk, (vp(10) * T - 10) / T))
vb = (om(10) + om(11)) / (kk(10) + kk(11))
check("図5.2 時刻 2T ≈ 10 s、4T ≈ 21 s。模様は 42 m、山は 84 m 進む（約2倍）", rounds(2 * T, "10") and rounds(4 * T, "21") and rounds(dw / dk * 4 * T, "42") and rounds(vb * 4 * T, "84"))
k1, k2, w1, w2 = sp.symbols("k1 k2 w1 w2")
lhs = sp.cos(k1 * x - w1 * t) + sp.cos(k2 * x - w2 * t)
rhs = 2 * sp.cos((k1 - k2) / 2 * x - (w1 - w2) / 2 * t) * sp.cos((k1 + k2) / 2 * x - (w1 + w2) / 2 * t)
check("第5章 cos の和 = 2 cos(差の半分) cos(平均)", max(abs(float((lhs - rhs).subs({k1: 1.3, k2: 1.1, w1: .7, w2: .4, x: q, t: r}))) for q in (0.3, 2.1, 7) for r in (0, 1.7, 5)) < 1e-12)
om_s = sp.sqrt(G * k)
check("図5.3 深い水では群速度は位相速度の半分：波長 10 m で 3.95 と 2.0 m/s", sp.simplify(sp.diff(om_s, k) / (om_s / k) - sp.Rational(1, 2)) == 0 and rounds(vp(10) / 2, "2.0"))
check("第5章 分散のない ω = vk では、2つの速さは同じ v", sp.diff(v * k, k) == v)
check("第5章 棒の曲げの波（ω が k² に比例）では、群速度は位相速度の2倍", sp.simplify(sp.diff(A * k**2, k) / (A * k)) == 2)
Om = sp.symbols("Omega", positive=True)
chain = 2 * Om * sp.sin(k * a / 2)
q = {k: sp.pi / (2 * a)}
check("第5章 おもりの列、波長が間隔の4倍：山の速さ 90%、かたまり 71%（長い波の aΩ と比べて）", rounds(float((chain / k).subs(q) / (a * Om)) * 100, "90") and rounds(float(sp.diff(chain, k).subs(q) / (a * Om)) * 100, "71"))

# ── 第6章 ─────────────────────────────────────────
y, z, r = sp.symbols("y z r", positive=True)
kx, ky, kz = sp.symbols("kx ky kz", real=True)
pw = sp.cos(kx * x + ky * y + kz * z - w * t)
lap = sum(sp.diff(pw, q, 2) for q in (x, y, z))
check("第6章 平面波は、ω² = v²|k|² のとき3次元の波動方程式の解", sp.simplify(sp.diff(pw, t, 2) - (w**2 / (kx**2 + ky**2 + kz**2)) * lap) == 0)
rr = sp.sqrt(x**2 + y**2 + z**2)
sw = sp.sin(rr - v * t) / rr
res = sp.diff(sw, t, 2) - v**2 * sum(sp.diff(sw, q, 2) for q in (x, y, z))
check("第6章 球面波 f(r − vt)/r は3次元の波動方程式の解", abs(float(res.subs({x: .7, y: 1.1, z: .4, t: .3, v: 1.7}))) < 1e-9)
check("第6章 距離2倍：面積4倍、強さ 1/4、振れ幅 1/2。10倍：強さ 1/100、振れ幅 1/10", (2**2, 1 / 2**2, (1 / 2**2)**.5) == (4, .25, .5) and close((1 / 100)**.5, .1))
check("図6.1 面の一辺は距離に比例（1 と 2）、面積 1 と 4", "let s = q * X" in FIGS and 2**2 == 4)
check("第6章 P：3.5 − 3.0 = 0.50 m は1波長。Q：3.25 − 3.0 = 0.25 m は半波長", close(3.5 - 3.0, .5) and close(3.25 - 3.0, .25))
for nm, py, ra, rb in (("P", 1.625, 3.0, 3.5), ("Q", 0.78125, 3.0, 3.25)):
    px = math.sqrt(9 - (py - .5)**2)
    check(f"図6.2 {nm} = ({px:.3f}, {py}) は A から {ra} m、B から {rb} m", close(math.hypot(px, py - .5), ra) and close(math.hypot(px, py + .5), rb))
hy = lambda q: 0.25 * math.sqrt(1 + q * q / (0.25 - 0.0625))
check("図6.2 赤い曲線の上では、道のりの差がちょうど1波長（P もその上）", all(close(math.hypot(q, hy(q) + .5) - math.hypot(q, hy(q) - .5), .5) for q in (0, 1, 2, 3.3)) and close(hy(math.sqrt(9 - 1.125**2)), 1.625))
check("第6章 遠くの向き：強め合う sin θ = 0.50/1.0 で 30°、弱い向き sin θ = 0.25 で約14°", close(math.degrees(math.asin(.5)), 30) and rounds(math.degrees(math.asin(.25)), "14"))
check("第6章 強め合う向きは sin θ = 0、±0.5、±1。±1 は真横（90°、差は2波長）なので、前のほうでは 0° と ±30° だけ", [n for n in range(-9, 10) if abs(n * .5 / 1.0) < 1] == [-1, 0, 1] and close(2 * .5 / 1.0, 1))
check("第6章 同じ振れ幅なら、強め合うと4倍、半波長ずれると0", (1 + 1)**2 == 4 and (1 - 1)**2 == 0)
check("第6章 B からの波の振れ幅は、P で 3.0/3.5 = 0.86、Q で 3.0/3.25 = 0.92（少し小さい）", rounds(3 / 3.5, "0.86") and rounds(3 / 3.25, "0.92"))
p1, p2 = sp.symbols("phi1 phi2", real=True)
A1, A2 = sp.symbols("A1 A2", positive=True)
tot2 = (A1 * sp.cos(w * t - p1) + A2 * sp.cos(w * t - p2))**2
avg = sp.integrate(sp.expand(sp.expand_trig(tot2)), (t, 0, 2 * sp.pi / w)) * w / (2 * sp.pi)
I1, I2 = A1**2 / 2, A2**2 / 2
check("第6章 強さ I = I₁ + I₂ + 2√(I₁I₂) cos Δφ（ずれの2乗の時間平均）", eq(avg, I1 + I2 + 2 * sp.sqrt(I1 * I2) * sp.cos(p1 - p2)))
I63 = 4 * sp.cos(sp.pi * x / sp.Rational(1, 2))**2
check("図6.3 I(0) = 4、I(0.25) = 0、I(0.50) = 4、平均は2、I = 2 になるのは 0.125 m から 0.25 m ごと", [I63.subs(x, R(n, 4)) for n in (0, 1, 2)] == [4, 0, 4] and sp.integrate(I63, (x, 0, 1)) == 2 and all(sp.simplify(I63.subs(x, R(2 * n + 1, 8)) - 2) == 0 for n in range(4)))
hill = sp.integrate(I63 - 2, (x, R(3, 8), R(5, 8)))
dale = sp.integrate(2 - I63, (x, R(1, 8), R(3, 8)))
check("図6.3 平均より上の山と、下の谷の面積は同じ", sp.simplify(hill - dale) == 0 and hill > 0)
check("第6章 440 Hz と 441 Hz：1秒に1回の強弱", 441 - 440 == 1)

check("図1.1 ばねの伸びと合力", (4-1, 9-4, (9-4)-(4-1)) == (3, 5, 2))
fixed = sp.limit(sol[Ba], Zb, sp.oo)
free = sp.limit(sol[Ba], Zb, 0, dir="+")
for name, coeff, order in (("固定端の変位", fixed, 0), ("自由端の傾き", free, 1)):
    wave = sp.cos(k*x-w*t) + coeff*sp.cos(k*x+w*t)
    boundary = sp.diff(wave, x, order).subs(x, 0)
    check(f"図4.3 {name}は常に0で、全エネルギーが反射", eq(boundary, 0) and coeff**2 == 1)
ka, kb = 2*pi/10, 2*pi/11
wa, wb = math.sqrt(9.8*ka), math.sqrt(9.8*kb)
group, phase = (wa-wb)/(ka-kb), (wa+wb)/(ka+kb)
for time in (-10, 0, 10):
    pos = (phase-group)*time
    lab_pos = pos + group*time
    actual = (math.cos(ka*lab_pos-wa*time)+math.cos(kb*lab_pos-wb*time))/2
    check(f"図5.1 船から見た山 {time} s", close(actual, math.cos((ka-kb)*pos/2)) and abs(pos) < 55 and phase > group)
