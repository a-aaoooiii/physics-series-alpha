#!/usr/bin/env python3
"""読み物 第2巻「近似の技術」の検算。本文の式と数値、たとえの中の数値、図の曲線のもとの式と図に書いた数を、
本文とは独立に SymPy と数値で確かめる。図の式は readers/r02/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r02/checks/check_r02.py   （各行が OK なら合格）"""
import cmath
import math
import pathlib
import re

import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq

x, y, t, s, h, k, w = sp.symbols("x y t s h k omega", real=True)
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, tol=1e-9):
    return abs(a - b) < tol


def rd(v, n):
    return round(float(v), n)


def zero(e):
    return sp.simplify(e) == 0


HERE = pathlib.Path(__file__).resolve().parent.parent
FIG = (HERE / "figs.typ").read_text()

# ── 見取り図 ─────────────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", FIG))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])
used = set(re.findall(r"\bfig\d\d\b", "".join(f.read_text() for f in HERE.glob("ch[0-9].typ"))))
made = set(re.findall(r"#let (fig\d\d) =", FIG))
check(f"figs.typ の図 {len(made)} 枚が、章ですべて使われている", used == made and len(made) == 18)

# ── 第1章 ─────────────────────────────────────────
check("第1章 面積の増え (2 + h)² − 4 = 2h + 2h + h²（図1.1 の帯2本と角）", zero((2 + h) ** 2 - 4 - (2 * h + 2 * h + h**2)))
check("第1章 4h = 0.1 から h = 0.025、1辺 2.025 m", close(0.1 / 4, 0.025))
check("第1章 2.025² = 4.100625、4.1 より 0.000625 大きい = 0.025²", close(2.025**2, 4.100625) and close(2.025**2 - 4.1, 0.025**2))
check("第1章 √4.1 = 2.02485、ずれ 0.00015 m（0.2 mm もない）", rd(math.sqrt(4.1), 5) == 2.02485 and rd(2.025 - math.sqrt(4.1), 5) == 0.00015 and (2.025 - math.sqrt(4.1)) * 1000 < 0.2)
check("第1章 角は帯2本分の160分の1", close((4 * 0.025) / 0.025**2, 160))
check("第1章・図1.2 √x の x = 4 での傾きは 1/4", sp.diff(sp.sqrt(x), x).subs(x, 4) == sp.Rational(1, 4))
dev = lambda q: 2 + q / 4 - math.sqrt(4 + q)
check("図1.2 ずれ：幅 2、1、0.5 で 0.051、0.014、0.0037", rd(dev(2), 3) == 0.051 and rd(dev(1), 3) == 0.014 and rd(dev(0.5), 4) == 0.0037)
check(f"第1章 幅を半分にすると、ずれは {dev(1)/dev(2):.3f} 倍、{dev(.5)/dev(1):.3f} 倍（4分の1近く。小さい幅では {dev(.001)/dev(.002):.4f} 倍）",
      0.25 < dev(1) / dev(2) < 0.29 and 0.25 < dev(0.5) / dev(1) < 0.27 and abs(dev(0.001) / dev(0.002) - 0.25) < 1e-3)
sd = lambda q: abs(math.sin(q) - q)
check("第1章 曲がり方が0の点（sin x の x = 0）では、半分にすると約 1/8（もっと速く減る）", abs(sd(0.05) / sd(0.1) - 0.125) < 1e-3)
check("第1章 1.01³ = 1.030301（3% と、余り 0.0301%）", close(1.01**3, 1.030301) and close((1.01**3 - 1.03) * 100, 0.0301))
check("第1章 1% 増えると：2乗は 2%、1/2乗は 0.5%、−2乗は −2%", rd((1.01**2 - 1) * 100, 1) == 2.0 and rd((1.01**0.5 - 1) * 100, 1) == 0.5 and rd((1.01**-2 - 1) * 100, 0) == -2)
check("第1章 1辺を2倍にすると体積は8倍 = 700% 増し（300% 増しではない）", 2**3 == 8 and (8 - 1) * 100 == 700)
check("第1章 x² は x = 0 で傾き0、0.1 進むと 0.01", sp.diff(x**2, x).subs(x, 0) == 0 and close(0.1**2, 0.01))

# ── 第2章 ─────────────────────────────────────────
Y = lambda d: 16 * 0.5 ** (d / 8)
lam = math.log(2) / 8
check("第2章・図2.1 16 g → 8、4、2、1 g（8、16、24、32日後）", [Y(d) for d in (0, 8, 16, 24, 32)] == [16, 8, 4, 2, 1])
check("図2.1 減る勢い 1.39、0.69、0.35 g/日（16、8、4 g のとき。半分ずつ）", [rd(lam * Y(d), 2) for d in (0, 8, 16)] == [1.39, 0.69, 0.35])
check("図2.1 描いている式 16 exp(−(ln 2/8) t) は 16·(1/2)^(t/8) と同じ", all(close(16 * math.exp(-lam * d), Y(d)) for d in range(0, 36, 5)))
check("第2章 8 g から先のグラフ = はじめのグラフを縦に半分に縮めたもの", all(close(Y(8 + d), Y(d) / 2) for d in range(20)))
A = lambda a, b: quad(lambda q: 1 / q, a, b)[0]
check("図2.2 1/t の下の面積：1〜2、2〜4、4〜8 はどれも 0.693", all(rd(v, 3) == 0.693 for v in (A(1, 2), A(2, 4), A(4, 8))))
check("第2章 3倍でも同じ：∫_a^{3a} dt/t は a によらない", all(close(A(a, 3 * a), A(1, 3), 1e-8) for a in (2, 5, 7)))
a_, b_ = sp.symbols("a b", positive=True)
check("第2章 ln(ab) = ln a + ln b", zero(sp.expand_log(sp.log(a_ * b_)) - sp.log(a_) - sp.log(b_)))
check("第2章 ln 4 は ln 2 の2つ分、ln(1/2) = −0.693", close(math.log(4), 2 * math.log(2)) and rd(math.log(0.5), 3) == -0.693)
check("図2.2 面積が1になる場所は 2.718…、2になる場所は e² ≈ 7.39", close(brentq(lambda q: A(1, q) - 1, 2, 4), math.e, 1e-8) and rd(math.e, 3) == 2.718 and rd(math.e**2, 2) == 7.39)
check("第2章 面積を 0.01 増やす幅：2 では約 0.02、4 では約 0.04", rd(2 * math.exp(0.01) - 2, 2) == 0.02 and rd(4 * math.exp(0.01) - 4, 2) == 0.04)
check("第2章 (e^x)' = e^x、(e^{kt})' = k e^{kt}", sp.diff(sp.exp(x), x) == sp.exp(x) and zero(sp.diff(sp.exp(k * t), t) - k * sp.exp(k * t)))
yf = sp.Function("y")
check("第2章 dy/dt = ky なら、y と e^{kt} の比の変化の割合は 0", zero(sp.diff(yf(t) * sp.exp(-k * t), t).subs(sp.diff(yf(t), t), k * yf(t))))
check("第2章 8k = −0.693 から k = −0.0866（1日あたり）、5日後は 16 e^{−0.433} ≈ 10.4 g", rd(math.log(0.5) / 8, 4) == -0.0866 and rd(5 * 0.0866, 3) == 0.433 and rd(16 * math.exp(-0.433), 1) == 10.4 and rd(Y(5), 1) == 10.4)
R, M_air, g0 = 8.314, 0.029, 9.8
check(f"第2章 気温一定（約 0 ℃、273 K）の空気で圧力が半分になる高さ RT ln2/(Mg) = {R*273/(M_air*g0)*math.log(2)/1000:.2f} km（およそ 5.5 km）", abs(R * 273 / (M_air * g0) * math.log(2) / 1000 - 5.5) < 0.1)
check("第2章 利息：1回 2倍、半年ごと 2.25倍、毎日 2.71倍、限りなく細かく e 倍", (1 + 1) == 2 and 1.5**2 == 2.25 and rd((1 + 1 / 365) ** 365, 2) == 2.71 and sp.limit((1 + 1 / s) ** s, s, sp.oo) == sp.E)

# ── 第3章 ─────────────────────────────────────────
xs = [rd(math.cos(math.radians(30 * j)), 6) for j in range(13)]
check("図3.1 12の点の影：中央（3つ目）→ 半分（2つ目）が1つ分、半分 → 端（0）が2つ分", xs[3] == 0 and xs[2] == 0.5 and xs[0] == 1)
gaps = [xs[j] - xs[j + 1] for j in range(3)]
check("図3.1 影の間は、端で狭く中央で広い", gaps[0] < gaps[1] < gaps[2])
check("第3章 直角 π/2 ≈ 1.57", rd(math.pi / 2, 2) == 1.57)
z = sp.exp(sp.I * x)
check("図3.2 位置の矢印 (cos x, sin x) を直角に回すと (−sin x, cos x)、直交し長さ1", zero(sp.cos(x) * -sp.sin(x) + sp.sin(x) * sp.cos(x)) and zero(sp.sin(x) ** 2 + sp.cos(x) ** 2 - 1))
check("第3章 (sin x)' = cos x、(cos x)' = −sin x、2回微分で −cos x", sp.diff(sp.sin(x), x) == sp.cos(x) and sp.diff(sp.cos(x), x) == -sp.sin(x) and sp.diff(sp.cos(x), x, 2) == -sp.cos(x))
check("第3章 sin 0.1 = 0.0998、割合 0.998、幅 0.01 で 0.99998", rd(math.sin(0.1), 4) == 0.0998 and rd(math.sin(0.1) / 0.1, 3) == 0.998 and rd(math.sin(0.01) / 0.01, 5) == 0.99998)
check("第3章 sin h / h → 1", sp.limit(sp.sin(h) / h, h, 0) == 1)
check("第3章 1度 = π/180 ≈ 0.0175", rd(math.pi / 180, 4) == 0.0175)
Am = sp.Symbol("A", positive=True)
X = Am * sp.cos(w * t)
check("第3章 x = A cos ωt の加速度は −ω² x", zero(sp.diff(X, t, 2) + w**2 * X))
check("第3章 2 kg、8 N/m：a = −8x/2 = −4x、ω = 2", 8 / 2 == 4 and 2**2 == 4)
V2 = sp.diff(X, t) ** 2
check("第3章 影の速さの2乗 = ω²(A² − x²)、台車（エネルギー保存 ½·2·v² + ½·8·x² = ½·8·A²）は v² = 4(A² − x²)", zero(V2 - w**2 * (Am**2 - X**2)) and zero((8 * Am**2 / 2 - 8 * x**2 / 2) / 1 - 4 * (Am**2 - x**2)))
sol = solve_ivp(lambda _t, q: [q[1], -4 * q[0]], (0, 3), [0.1, 0], rtol=1e-10, atol=1e-12, dense_output=True)
check("第3章 運動方程式を数値で解くと x = 0.1 cos 2t に重なる", all(abs(sol.sol(q)[0] - 0.1 * math.cos(2 * q)) < 1e-8 for q in (0.5, 1, 2, 3)))
check("第3章 1往復 2π ÷ 2 ≈ 3.1 s", rd(2 * math.pi / 2, 1) == 3.1)
check("第3章 0.1 cos 2t は、t = π/4 に中央を左向きに、3π/4 に右向きに通る。右向きに通ってからの時間 s で 0.1 sin 2s", zero(sp.cos(2 * (s + 3 * sp.pi / 4)) - sp.sin(2 * s)) and zero(sp.cos(2 * (s + sp.pi / 4)) + sp.sin(2 * s)))
check("第3章 sin の値が 1/2 になる角は π/6 も 5π/6 もあるが、−π/2 から π/2 までなら π/6 だけ", sp.solveset(sp.sin(x) - sp.Rational(1, 2), x, sp.Interval(0, 2 * sp.pi)) == sp.FiniteSet(sp.pi / 6, 5 * sp.pi / 6) and sp.solveset(sp.sin(x) - sp.Rational(1, 2), x, sp.Interval(-sp.pi / 2, sp.pi / 2)) == sp.FiniteSet(sp.pi / 6))
check("第3章 arcsin(1/2) = π/6 ≈ 0.52、時刻 0.26 s、端は 0.79 s（π/2 は π/6 の3倍）", sp.asin(sp.Rational(1, 2)) == sp.pi / 6 and rd(math.pi / 6, 2) == 0.52 and rd(math.pi / 12, 2) == 0.26 and rd(math.pi / 4, 2) == 0.79)
check("第3章 5 cm は 0.1 m の半分", 0.05 * 2 == 0.1)
big = solve_ivp(lambda _t, q: [q[1], -9.8 * math.sin(q[0])], (0, 6), [2.0, 0], rtol=1e-10, atol=1e-12, dense_output=True, events=lambda _t, q: q[1])
T_big = big.t_events[0][big.t_events[0] > 0.1][1]
check("第3章 行ったり来たりでも、加速度が位置に比例しなければ、速度は −sin に重ならない（1 m の振り子を 2 rad から放すと、いちばん速いときの1割をこえてずれる）", max(abs(big.sol(T_big * j / 200)[1] + 4 * math.pi / T_big * math.sin(2 * math.pi * j / 200)) for j in range(201)) > 0.1 * 4 * math.pi / T_big)

# ── 第4章 ─────────────────────────────────────────
der = [sp.diff(sp.sin(x), x, n).subs(x, 0) if n else 0 for n in range(6)]
check("第4章 sin の x = 0 での値：微分1〜5回で 1, 0, −1, 0, 1", der[1:] == [1, 0, -1, 0, 1])
check("第4章 x³ を3回微分すると 6、x⁵ を5回微分すると 120", sp.diff(x**3, x, 3) == 6 and sp.diff(x**5, x, 5) == 120)
check("第4章 sin 1 = 0.8415、1 は2割近く大きい", rd(math.sin(1), 4) == 0.8415 and 0.15 < 1 / math.sin(1) - 1 < 0.2)
check("第4章 1 − 1/6 = 0.8333、+1/120 で 0.8417、ずれ 0.0002", rd(1 - 1 / 6, 4) == 0.8333 and rd(1 - 1 / 6 + 1 / 120, 4) == 0.8417 and rd(1 - 1 / 6 + 1 / 120 - math.sin(1), 4) == 0.0002)
check("第4章 捨てたはじめの項 1/5040 ≈ 0.0002", math.factorial(7) == 5040 and rd(1 / 5040, 4) == 0.0002)
P = lambda n, q: sum((-1) ** j * q ** (2 * j + 1) / math.factorial(2 * j + 1) for j in range((n + 1) // 2))
check("図4.1 次数を上げると重なる範囲が広がる（ずれが 0.05 をこえるのは 1次、3次、5次で順に遠い）",
      (lambda r: r[0] < r[1] < r[2])([brentq(lambda q: abs(P(n, q) - math.sin(q)) - 0.05, 0.01, 4) for n in (1, 3, 5)]))
check("図4.1 5次の式 x − x³/6 + x⁵/120 は sin の展開と同じ", sp.series(sp.sin(x), x, 0, 7).removeO() == x - x**3 / 6 + x**5 / 120)
U = x**4 - 2 * x**2
check("第4章・図4.2 U = x⁴ − 2x²：U(1) = −1、U'(1) = 0、U''(1) = 8", U.subs(x, 1) == -1 and sp.diff(U, x).subs(x, 1) == 0 and sp.diff(U, x, 2).subs(x, 1) == 8)
Q = -1 + 4 * (x - 1) ** 2
check("第4章 2次までの展開は −1 + 4(x − 1)²、力は −8(x − 1)", zero(sp.series(U, x, 1, 3).removeO() - Q) and zero(-sp.diff(Q, x) + 8 * (x - 1)))
sol2 = solve_ivp(lambda _t, q: [q[1], -(4 * q[0] ** 3 - 4 * q[0]) / 2], (0, 4), [1.02, 0], rtol=1e-10, atol=1e-12, events=lambda _t, q: q[1])
T_v = sol2.t_events[0][sol2.t_events[0] > 0.1][1]
check(f"第4章 2 kg の台車を谷の底で 2 cm だけ揺らすと1往復 {T_v:.3f} s（およそ 3.1 s）", rd(T_v, 1) == 3.1)
check("第4章 x⁴ の谷：2回微分した値は0", sp.diff(x**4, x, 2).subs(x, 0) == 0)
half = [sum(0.5**j for j in range(1, n + 1)) for n in range(1, 40)]
check("第4章・図4.3左 1/2 + 1/4 + … は1をこえず、1に近づく", all(v < 1 for v in half) and close(half[-1], 1, 1e-10))
r = sp.Symbol("r")
check("第4章 等比級数：(1 − r)(1 + r + … + r^n) = 1 − r^{n+1}、r = 1/2 で 2", zero(sp.expand((1 - r) * sum(r**j for j in range(8))) - (1 - r**8)) and 1 / (1 - 0.5) == 2)
H = sum(1 / j for j in range(1, 10**6 + 1))
check(f"第4章 1 + 1/2 + … + 1/10⁶ = {H:.3f}（14.4 ほど）", rd(H, 1) == 14.4)
check("図4.3右 棒（高さ 1/k、k 〜 k+1）は曲線 1/x より上、面積は 1〜2、2〜4、4〜8 で 0.693", all(1 / j >= 1 / (j + q / 10) for j in range(1, 9) for q in range(11)) and all(sum(1 / j for j in range(a, 2 * a)) > math.log(2) for a in (1, 2, 4, 8, 1024)))
e5 = sum(1 / math.factorial(j) for j in range(6))
check("第4章 1 + 1 + 1/2 + 1/6 + 1/24 + 1/120 = 2.717", rd(e5, 3) == 2.717)
check("第4章 e^x の項：n 番目は1つ前の x/n 倍。n > 2x なら半分より小さい", zero((x**5 / sp.factorial(5)) / (x**4 / sp.factorial(4)) - x / 5) and 10 / 21 < 0.5)
check("第4章 どんな x でも：x = 10 でも級数は e^10 に落ち着く", abs(sum(10.0**j / math.factorial(j) for j in range(80)) / math.exp(10) - 1) < 1e-12)
xp = sp.Symbol("xp", positive=True)
check("第4章 和の落ち着く先がもとの関数と違う例：e^(−1/x²) は x = 0 での値も微分した値も0（展開の和は0）なのに、x = 1 では 0.37", all(sp.limit(sp.diff(sp.exp(-1 / xp**2), xp, n) if n else sp.exp(-1 / xp**2), xp, 0) == 0 for n in range(4)) and rd(math.exp(-1), 2) == 0.37)
L = lambda n, q: sum((-1) ** (j + 1) * q**j / j for j in range(1, n + 1))
check("第4章・図4.4 ln(1 + x) の x = 0.5：5次で 0.407、本当は 0.405", rd(L(5, 0.5), 3) == 0.407 and rd(math.log(1.5), 3) == 0.405)
check("第4章・図4.4 x = 2 の項 2、−2、2.67、−4、6.4、5次までの和 5.07、本当は 1.10", [rd((-1) ** (j + 1) * 2**j / j, 2) for j in range(1, 6)] == [2, -2, 2.67, -4, 6.4] and rd(L(5, 2), 2) == 5.07 and rd(math.log(3), 2) == 1.10)
check("第4章 使える範囲：−0.9、−0.5、0.9、1 では落ち着き、1.1 では離れていく", all(abs(L(2000, q) - math.log(1 + q)) < 1e-3 for q in (-0.9, -0.5, 0.9, 1)) and abs(L(400, 1.1) - math.log(2.1)) > 1e10)
check("図4.4 灰色の範囲では、次数を上げるほど近づく（1次 → 2次 → 5次）", all(abs(L(5, q) - math.log(1 + q)) < abs(L(2, q) - math.log(1 + q)) < abs(L(1, q) - math.log(1 + q)) for q in (-0.8, -0.5, -0.2, 0.2, 0.5, 0.8, 1.0)))
check("第4章 x = 1：1 − 1/2 + 1/3 − … は ln 2 に落ち着き、同じ大きさの正の数 1 + 1/2 + 1/3 + … は落ち着かない", abs(L(10**5, 1) - math.log(2)) < 1e-5 and all(sum(1 / j for j in range(n + 1, 2 * n + 1)) > 0.5 for n in (10, 1000, 10**5)))

# ── 第5章 ─────────────────────────────────────────
check("第5章・図5.1左 (2 + i) i = −1 + 2i、直角で同じ長さ", (2 + 1j) * 1j == -1 + 2j and 2 * -1 + 1 * 2 == 0 and close(abs(2 + 1j), abs(-1 + 2j)))
check("第5章・図5.1右 (2 + i)(1 + i) = (2 + i) + (−1 + 2i) = 1 + 3i", (2 + 1j) * (1 + 1j) == (2 + 1j) + (-1 + 2j) == 1 + 3j)
check("第5章 もとの矢印から 45度、長さ √2 倍。1 + i も 45度、長さ √2", close(math.degrees(cmath.phase((1 + 3j) / (2 + 1j))), 45) and close(abs(1 + 3j) / abs(2 + 1j), math.sqrt(2)) and close(math.degrees(cmath.phase(1 + 1j)), 45) and close(abs(1 + 1j), math.sqrt(2)))
check("図5.1 矢印 2 + i の角（figs.typ は calc.atan(0.5)）", close(math.atan2(1, 2), math.atan(0.5)))
th = sp.Symbol("theta", real=True)
ser = sum((sp.I * th) ** j / sp.factorial(j) for j in range(6))
check("第5章 組み立て1行目：5次までの項 1 + iθ − θ²/2! − iθ³/3! + θ⁴/4! + iθ⁵/5!", zero(sp.expand(ser) - (1 + sp.I * th - th**2 / 2 - sp.I * th**3 / 6 + th**4 / 24 + sp.I * th**5 / 120)))
check("第5章 組み立て2行目：横は cos θ、縦は sin θ の展開", zero(sp.re(sp.expand(ser)) - sp.series(sp.cos(th), th, 0, 6).removeO()) and zero(sp.im(sp.expand(ser)) - sp.series(sp.sin(th), th, 0, 6).removeO()))
check("第5章・図5.2 θ = 1 の行き先 0.540、0.841、半径1", rd(math.cos(1), 3) == 0.540 and rd(math.sin(1), 3) == 0.841 and close(abs(cmath.exp(1j)), 1))
check("第5章 縦の分 1 − 1/6 + 1/120 = 0.8417（第4章の sin 1 と同じ計算）", rd(sum((1j) ** j / math.factorial(j) for j in range(6)).imag, 4) == 0.8417)
check("第5章 矢印の級数は e^{iθ} = cos θ + i sin θ に落ち着く（θ = 1、3、−7）", all(abs(sum((1j * q) ** j / math.factorial(j) for j in range(60)) - complex(math.cos(q), math.sin(q))) < 1e-10 for q in (1, 3, -7)))
check("第5章 e^{iπ} = −1", close(abs(cmath.exp(1j * math.pi) + 1), 0, 1e-12))
E = sp.exp(sp.I * w * t)
check("第5章 e^{iωt} の微分は iω 倍、2回で −ω² 倍", zero(sp.diff(E, t) - sp.I * w * E) and zero(sp.diff(E, t, 2) + w**2 * E))
check("第5章 −ω² = −4 なら ω = 2。横の分は cos ωt", 2**2 == 4 and zero(sp.re(E) - sp.cos(w * t)))
check("第5章 0.1 e^{2it} の横の分は、第3章の台車の位置 0.1 cos 2t", zero(sp.re(sp.exp(2 * sp.I * t) / 10) - sp.cos(2 * t) / 10))
check("図5.3 比例の数が i なら、変わる勢いは矢印と直角（長さは変わらない）", zero(sp.simplify(sp.re(sp.conjugate(E) * sp.diff(E, t)))) and zero(sp.diff(sp.Abs(E) ** 2, t)))
check("第5章 e^{iθ} と e^{−iθ} の平均は cos θ、cosh x = (e^x + e^{−x})/2 は0の左右で増える", zero(sp.simplify((sp.exp(sp.I * th) + sp.exp(-sp.I * th)) / 2 - sp.cos(th))) and math.cosh(0) == 1 < math.cosh(1) == math.cosh(-1) < math.cosh(2))

# ── 第6章 ─────────────────────────────────────────
check("第6章 θ = 0.1：θ³/6 = 0.00017、0.1 の600分の1", rd(0.1**3 / 6, 5) == 0.00017 and close(0.1 / (0.1**3 / 6), 600, 1e-6))
per = lambda q: (q / math.sin(q) - 1) * 100
check("第6章・図6.1 θ と sin θ のずれ：0.1 で 0.17%、0.5 で 4%、1 で 19%", rd(per(0.1), 2) == 0.17 and round(per(0.5)) == 4 and round(per(1)) == 19)
check("第6章 ω² = 9.8、ω ≈ 3.13、1往復 2.0 s", rd(math.sqrt(9.8), 2) == 3.13 and rd(2 * math.pi / 3.13, 1) == 2.0)
Tex = lambda a: 4 * math.sqrt(1 / 9.8) * quad(lambda q: 1 / math.sqrt(1 - (math.sin(a / 2) * math.sin(q)) ** 2), 0, math.pi / 2)[0]
check(f"第6章 振れ角が大きいと1往復は長くなる（1 m：0.1 rad で {Tex(.1):.3f} s、1 rad で {Tex(1):.3f} s）", rd(Tex(0.1), 1) == 2.0 and Tex(1) > Tex(0.5) > Tex(0.1) > 2 * math.pi * math.sqrt(1 / 9.8))
# 単位：(kg, m, s) の指数。T = m^a ℓ^b g^c
sa, sb, sc = sp.symbols("sa sb sc")
check("第6章 単位：秒になる組み合わせは m⁰ ℓ^{1/2} g^{−1/2} だけ", sp.solve([sa, sb + sc, -2 * sc - 1], [sa, sb, sc]) == {sa: 0, sb: sp.Rational(1, 2), sc: -sp.Rational(1, 2)})
Tp = lambda l: 2 * math.pi * math.sqrt(l / 9.8)
check("第6章・図6.2 0.25 m で 1.0 s、1 m で 2.0 s（長さ4倍で2倍）", rd(Tp(0.25), 1) == 1.0 and rd(Tp(1), 1) == 2.0 and close(Tp(1) / Tp(0.25), 2))
check("第6章 力の単位 kg·m/s² になる組み合わせは (kg/m³)¹ (m)² (m/s)² だけ", sp.solve([sa - 1, -3 * sa + sb + sc - 1, -sc + 2], [sa, sb, sc]) == {sa: 1, sb: 2, sc: 2})
F10 = 1.2 * 0.11**2 * 10**2
check("第6章・図6.3 抵抗 1.5 N（10 m/s）、0.015 N（1 m/s）、重力 4.2 N、300分の1", rd(F10, 1) == 1.5 and rd(F10 / 100, 3) == 0.015 and rd(0.43 * 9.8, 1) == 4.2 and round(0.43 * 9.8 / (F10 / 100), -2) == 300)
check("第6章 10 m/s で投げ上げる高さ（抵抗なし）5.1 m（読み物 第1巻と同じ）", rd(10**2 / (2 * 9.8), 1) == 5.1)
check("第6章 抵抗があれば 5.1 m に届かない（前にかかる数を 0.3 としても）", (lambda c: 0.43 / (2 * c) * math.log(1 + c * 100 / (0.43 * 9.8)))(0.3 * 1.2 * 0.11**2) < 5.10)


src = (pathlib.Path(__file__).resolve().parents[1] / "figs.typ").read_text()
box, trip = src.split("#let fig13 =")[-1].split("#let fig33 =")
check("図1.3 4つの体積と3つの矢印", all(w in box for w in
      ("[もとの箱]", "[幅をのばす]", "[奥行きも]", "[高さも]", "3.6 * j",
       "x + 0.96", "x + 2.64", "times 1.01", "calc.pow(1.01, j)", "digits: 6"))
      and [round(1.01**j, 6) for j in range(4)] == [1, 1.01, 1.0201, 1.030301])
check("図1.3 増加率と目盛り間隔", close((1.01**3 - 1)*100, 3.0301) and close(3.6 - 2.64, .96))
check("図3.3 距離と時刻の目盛り", all(w in trip for w in
      ("1.35, 4.5", "0, 3,", "[位置（cm）]", "[時刻（s）]", "[$5$]", "[$10$]",
       r"[$pi \/ 12$]", r"[$pi \/ 4$]", "(9, y)")))
for q, cm, mark in [(0, 0, 0), (math.pi/12, 5, 3), (math.pi/4, 10, 9)]:
    check(f"図3.3 {cm} cm の位置・時刻と図上の座標", close(10*math.sin(2*q), cm)
          and close(9*q/(math.pi/4), mark) and close(9*cm/10, {0:0, 5:4.5, 10:9}[cm]))
check("第4章 正弦と指数関数の部分和", close(5/6+1/120, 101/120) and close(sum(1/math.factorial(i) for i in range(6)), 163/60))
print("すべて OK" if ok_all else "NG があります")
raise SystemExit(0 if ok_all else 1)
