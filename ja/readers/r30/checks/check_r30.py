#!/usr/bin/env python3
"""読み物第30巻「特殊相対論Ⅱ」の検算。本文の式と数値、たとえの中の数値、図の曲線のもとの式と
図に書いた数を、本文とは独立に SymPy と数値で確かめる。
図の式は readers/r30/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r30/checks/check_r30.py   （各行が OK なら合格）"""
import math
import pathlib
import re

import sympy as sp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, tol=1e-9):
    return abs(float(a) - float(b)) < tol


def rnd(x, val, nd):
    """x を小数 nd 桁に丸めると val になるか"""
    return abs(round(float(x), nd) - val) < 1e-12


def g(u):
    return 1 / math.sqrt(1 - u * u)


def boost(a, b):
    """(時間, 空間) を、速さ b で走る人の成分へ"""
    G = g(b)
    return (G * (a[0] - b * a[1]), G * (a[1] - b * a[0]))


def inv(a):
    return a[0] ** 2 - a[1] ** 2


def add(*vs):
    return tuple(sum(c) for c in zip(*vs))


def same(a, b, tol=1e-9):
    return all(abs(x - y) < tol for x, y in zip(a, b))


C = 3.0e8
HERE = pathlib.Path(__file__).resolve().parent.parent
figs = (HERE / "figs.typ").read_text()
txt = {f.stem: f.read_text() for f in HERE.glob("*.typ")}

# ── はじめに・おわりに ─────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(.*,\s*(\d)\)\n", figs))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])
used = set()
for k, t in txt.items():
    for m in re.finditer(r'#import "figs.typ": (.+)', t):
        used |= {x.strip() for x in m[1].split(",")}
defs = set(re.findall(r"#let (fig\w+) = ", figs))
check(f"図の定義と、章で使う図が同じ（{len(used)} 枚。見取り図は2枚で1つ）", used == defs and len(defs) == 17)

# ── 第1章 ─────────────────────────────────────────
check("第1章棒：3² + 4² = 25 = 5² + 0²（長さ 5 m）", 3**2 + 4**2 == 25 == 5**2 + 0**2)
e1, e2 = (0.6, 0.8), (-0.8, 0.6)
check("図1.1 右の方眼は直角で、目盛りの長さは左と同じ", close(e1[0] * e2[0] + e1[1] * e2[1], 0) and close(math.hypot(*e1), 1) and close(math.hypot(*e2), 1))
check("図1.1 棒 (3, 4) は、右の方眼では (5, 0)", close(3 * e1[0] + 4 * e1[1], 5) and close(3 * e2[0] + 4 * e2[1], 0))
check("第1章どの角に回しても2乗の和は 25", all(close((3 * math.cos(a) + 4 * math.sin(a)) ** 2 + (-3 * math.sin(a) + 4 * math.cos(a)) ** 2, 25) for a in (0.1, 0.7, 2.0, 3.3)))
check("第1章 0.6c の倍率 1/√(1 − 0.6²) = 1.25", close(g(0.6), 1.25))
check("第1章時間の差 1.25 × (5 − 0.6 × 3) = 4、場所の差 1.25 × (3 − 0.6 × 5) = 0", same(boost((5, 3), 0.6), (4, 0)))
check("第1章ランプは 0.6c：光が 5 m 進むあいだに 3 m", close(3 / 5, 0.6))
check("第1章 2乗の和は 34 と 16 で合わず、差は 16 と 16 で合う", 25 + 9 == 34 and 16 + 0 == 16 and 25 - 9 == 16 == 16 - 0)
check("第1章どの慣性系でも、差は 16", all(close(inv(boost((5, 3), b)), 16, 1e-8) for b in (-0.9, -0.3, 0.2, 0.6, 0.95)))
b = sp.symbols("beta", real=True)
A0, A1, A2, A3, B0, B1, B2, B3 = sp.symbols("A0:4 B0:4", real=True)
G = 1 / sp.sqrt(1 - b**2)
Ap = (G * (A0 - b * A1), G * (A1 - b * A0), A2, A3)
Bp = (G * (B0 - b * B1), G * (B1 - b * B0), B2, B3)
dot = lambda x, y: -x[0] * y[0] + x[1] * y[1] + x[2] * y[2] + x[3] * y[3]  # noqa: E731
check("第1章式 A_μB^μ は、ローレンツ変換で変わらない（2本の矢印）", sp.simplify(dot(Ap, Bp) - dot((A0, A1, A2, A3), (B0, B1, B2, B3))) == 0)
check("第1章ランプの矢印どうし：−5 × 5 + 3 × 3 = −16 = −4 × 4", -5 * 5 + 3 * 3 == -16 == -4 * 4)
check("第1章上どうしの和は 25 + 9 = 34 と 16 で違う", 25 + 9 == 34 and 4 * 4 == 16)
check("第1章不変な長さ √16 = 4", math.sqrt(16) == 4)
check("第1章限界：図の上で長い矢印のほうが、差で測ると小さいことがある（(5, 3) と (5, 4)）", math.hypot(5, 4) > math.hypot(5, 3) and inv((5, 4)) < inv((5, 3)))
check("図1.2 走る人の軸 x = 0.6ct と ct = 0.6x は、傾き1の線に対して対称（はさみ形）", close(math.atan2(1, 0.6) - math.pi / 4, math.pi / 4 - math.atan2(0.6, 1)))
check("図1.2 軸の端：(3.6, 6.0)、(5.0, 3.0)。矢印 (5, 3) は時間の軸の上", close(3.6 / 6.0, 0.6) and close(3.0 / 5.0, 0.6) and close(3 / 5, 0.6))
check("図1.2 双曲線 ct = √(16 + x²) は x = 3 で 5", math.sqrt(16 + 9) == 5)

# ── 第2章 ─────────────────────────────────────────
w = (0.6 + 0.6) / (1 + 0.6 * 0.6)
check(f"第2章 A の速さ 1.2c/(1 + 0.36) = {w:.4f}c（約 0.88c）", rnd(w, 0.88, 2))
check("第2章地面の人：前 0.6 − 0.6 = 0、後 0", close(0.6 - 0.6, 0))
check("第2章走る人：前 0.88 mc、後 2 × 0.6 = 1.2 mc で合わない", rnd(w + 0, 0.88, 2) and close(2 * 0.6, 1.2) and abs(w - 1.2) > 0.3)
rel = [abs(2 * u - 2 * u / (1 + u * u)) / (2 * u) for u in (0.01, 0.1, 0.3, 0.6, 0.9)]
check("第2章ずれの割合は、速さとともに大きくなる（1% の速さで1万分の1）", rel == sorted(rel) and rel[0] < 1.01e-4)
check("第2章ランプ：(5, 3) を 4 で割ると (1.25, 0.75)、5 で割ると (1, 0.6)", (5 / 4, 3 / 4) == (1.25, 0.75) and (5 / 5, 3 / 5) == (1, 0.6))
check("第2章走る人は (4, 0)/4 = (1, 0) で、(1.25, 0.75) の変換と一致", same(boost((1.25, 0.75), 0.6), (1, 0)))
check("第2章地面の時計で割った (1, 0.6) は、変換しても (1, 0) にならない", not same(boost((1, 0.6), 0.6), (1, 0), 1e-3))
check("第2章 4元速度の成分 γ_u(1, u/c) = (1.25, 0.75)、γ_u = 5 ÷ 4", close(g(0.6) * 0.6, 0.75) and close(g(0.6), 5 / 4))
check("第2章ランプの4元速度 γ_u(c, 0.6c) = c × (1.25, 0.75)", same((g(0.6) * C, g(0.6) * 0.6 * C), (1.25 * C, 0.75 * C), 1e-6))
check("図2.2 緑の点は (0.75k, 1.25k)：4つめが (3, 5)", (0.75 * 4, 1.25 * 4) == (3, 5))
Ag, Bg = (1.25, 0.75), (1.25, -0.75)
check("第2章地面の人の矢印の和 (2.5, 0)", same(add(Ag, Bg), (2.5, 0)))
check(f"第2章 0.88c の倍率 {g(w):.4f} = 2.125、運動量 {g(w) * w:.4f} = 1.875", close(g(w), 2.125) and close(g(w) * w, 1.875))
Ar, Br = boost(Ag, -0.6), boost(Bg, -0.6)
check("第2章 B と一緒に走る人：A (2.125, 1.875)、B (1, 0)、和 (3.125, 1.875)", same(Ar, (2.125, 1.875)) and same(Br, (1, 0)) and same(add(Ar, Br), (3.125, 1.875)))
check("第2章 2.5m が 0.6c で動く矢印 = 2.5 × (1.25, 0.75) = (3.125, 1.875)", same((2.5 * 1.25, 2.5 * 0.75), (3.125, 1.875)))
check("第2章質量が 2m のままなら合わない（2 × 1.25 = 2.5 ≠ 3.125）", abs(2 * 1.25 - 3.125) > 0.5)
check("図2.3 和の先は、どちらも双曲線 √(6.25 + p²) の上", close(math.sqrt(6.25 + 0), 2.5) and close(math.sqrt(6.25 + 1.875**2), 3.125))
r99 = g(0.99)
check(f"第2章 0.99c では、ニュートン力学の {r99:.2f} 倍（約7倍）", round(r99) == 7)
check("第2章 4元運動量の不変な長さは mc", all(close(inv((g(u), g(u) * u)), 1, 1e-9) for u in (0.1, 0.6, 0.88, 0.99)))

# ── 第3章 ─────────────────────────────────────────
check(f"第3章 0.1c の倍率 {g(0.1):.6f} = 1.00504、(1/2)u² = 0.005", rnd(g(0.1), 1.00504, 5) and close(0.1**2 / 2, 0.005))
x = sp.symbols("x")
check("第3章 1/√(1 − x) ≈ 1 + x/2（1次まで）", sp.series(1 / sp.sqrt(1 - x), x, 0, 2).removeO() == 1 + x / 2)
u, m, c = sp.symbols("u m c", positive=True)
gu = 1 / sp.sqrt(1 - u**2 / c**2)
check("第3章 mc²(1 + u²/(2c²)) = mc² + mu²/2", sp.simplify(m * c**2 * (1 + u**2 / c**2 / 2) - (m * c**2 + m * u**2 / 2)) == 0)
# 仕事 ∫F dx = ∫u dp。dp/du = d(γmu)/du
check("第3章仕事 d(仕事)/du = u d(γ_u mu)/du は、d(γ_u mc²)/du に等しい", sp.simplify(u * sp.diff(gu * m * u, u) - sp.diff(gu * m * c**2, u)) == 0)
n = 200000
W = 0.0
for i in range(n):
    a0, a1 = 0.6 * i / n, 0.6 * (i + 1) / n
    W += (a0 + a1) / 2 * (g(a1) * a1 - g(a0) * a0)
check(f"第3章 0 から 0.6c までの仕事を数値で足すと {W:.6f} mc² = 1.25 − 1", close(W, 0.25, 1e-8))
check(f"第3章倍率は 0.99c で {g(0.99):.2f}（7.1）、0.999c で {g(0.999):.2f}（22.4）。速さの増えは 1% 未満、エネルギーは3倍をこえる",
      rnd(g(0.99), 7.1, 1) and rnd(g(0.999), 22.4, 1) and 0.999 / 0.99 - 1 < 0.01 and g(0.999) / g(0.99) > 3)
check("図3.1 棒の高さ：0.6c で 1.25、0.8c で 1.67", close(g(0.6), 1.25) and rnd(g(0.8), 1.67, 2))
check("図3.1 0.3c では、相対論 0.048 とニュートン力学 0.045 がほぼ重なり、0.8c では 0.67 と 0.32 で離れる",
      rnd(g(0.3) - 1, 0.048, 3) and close(0.3**2 / 2, 0.045) and rnd(g(0.8) - 1, 0.67, 2) and close(0.8**2 / 2, 0.32))
check("第3章時間成分から mc を引くと、矢印の規則で変わらない（ランプの速度で例）", not close(boost((0.25, 0.75), 0.6)[0], 0, 1e-3))
check("第3章粘土：γ_u mc² の和は前 1.25 + 1.25 = 2.5、後 2.5。運動エネルギーは 0.25 × 2 = 0.5、増えた質量 0.5m", 1.25 * 2 == 2.5 and 0.25 * 2 == 0.5 == 2.5 - 2)
heat = 1.0 * 4.2e3 * 100
check(f"第3章水 1 kg を 100 度：{heat:.1e} J、質量は {heat / C**2:.2e} kg", close(heat, 4.2e5) and rnd(heat / C**2 * 1e12, 4.7, 1))
sun = 3.8e26 / C**2
check(f"第3章太陽：毎秒 {sun:.2e} kg、100 億年（3.2×10¹⁷ s）で {sun * 3.2e17 / 2.0e30 * 100:.3f}%", rnd(sun / 1e9, 4.2, 1) and rnd(sun * 3.2e17 / 2.0e30 * 100, 0.07, 2) and rnd(1e10 * 3.156e7 / 1e17, 3.2, 1))
E, p = sp.symbols("E p", positive=True)
check("第3章 (E/c)² − p² = (mc)² に c² をかけると E² = (pc)² + (mc²)²", sp.simplify(((E / c) ** 2 - p**2 - (m * c) ** 2) * c**2 - (E**2 - (p * c) ** 2 - (m * c**2) ** 2)) == 0)
check("第3章 pc/E = u/c", sp.simplify(gu * m * u * c / (gu * m * c**2) - u / c) == 0)
check("図3.2 3 : 4 : 5 の三角形、速さ 3/5 = 0.6c", 3**2 + 4**2 == 5**2 and 3 / 5 == 0.6)
h8 = math.hypot(4, 8)
check(f"図3.2 mc² = 4、pc = 8 なら E = {h8:.2f}（8.9）、速さ {8 / h8:.3f}c（0.89c）", rnd(h8, 8.9, 1) and rnd(8 / h8, 0.89, 2))

# ── 第4章 ─────────────────────────────────────────
Mpi, mmu = 139.6, 105.7
Emu = (Mpi**2 + mmu**2) / (2 * Mpi)
Enu = (Mpi**2 - mmu**2) / (2 * Mpi)
check(f"第4章ミュー粒子 ({Emu:.1f}, {Enu:.1f})、ニュートリノ ({Enu:.1f}, −{Enu:.1f})", rnd(Emu, 109.8, 1) and rnd(Enu, 29.8, 1) and close(math.sqrt(Emu**2 - mmu**2), Enu, 1e-9))
check("第4章丸めた数でも、足すと (139.6, 0)", close(109.8 + 29.8, 139.6) and 29.8 - 29.8 == 0)
check(f"第4章 √(109.8² − 29.8²) = {math.sqrt(109.8**2 - 29.8**2):.2f}（105.7）", rnd(math.sqrt(109.8**2 - 29.8**2), 105.7, 1))
q = sp.symbols("q", positive=True)
sol = sp.solve(sp.Eq(sp.sqrt(q**2 + sp.Rational(1057, 10) ** 2) + q, sp.Rational(1396, 10)), q)
check("第4章条件に合う運動量は1つだけ", len(sol) == 1 and close(sol[0], Enu, 1e-9))
check("第4章運動エネルギー 4.1 + 29.8 = 33.9 = 139.6 − 105.7", rnd(Emu - mmu, 4.1, 1) and close(4.1 + 29.8, 33.9) and close(139.6 - 105.7, 33.9))
pm, pn = (Emu, Enu), (Enu, -Enu)
for bb in (0.0, 0.3, -0.8):
    s2 = add(boost(pm, bb), boost(pn, bb))
    check(f"第4章走っている（{bb}c）π から出た2個でも、不変質量は {math.sqrt(inv(s2)):.1f}", close(math.sqrt(inv(s2)), 139.6, 1e-9))
check("第4章粘土：くっつく前の2個の不変質量 2.5m（地面でも、走る人でも）", close(math.sqrt(inv((2.5, 0))), 2.5) and close(math.sqrt(inv((3.125, 1.875))), 2.5))
mp = 0.938
check(f"第4章陽子 {mp} GeV（0.94）、2個分 {2 * mp:.2f}（1.88）、6個分 {6 * mp:.2f}（5.6）GeV、3倍", rnd(mp, 0.94, 2) and rnd(2 * mp, 1.88, 2) and rnd(6 * mp, 5.6, 1) and 6 / 2 == 3)
Ea = sp.symbols("Ea", positive=True)
check("第4章不変質量がちょうど4になる当てる陽子のエネルギーは7", sp.solve(sp.Eq((Ea + 1) ** 2 - (Ea**2 - 1), 16), Ea) == [7])
check("第4章 7² − 1² = 48、8² − 48 = 16 = 4²", 7**2 - 1 == 48 and 8**2 - 48 == 16 == 4**2)
check("第4章正面衝突：全エネルギー4、1個あたりの運動エネルギー1（0.94 GeV）", (4 - 2) / 2 == 1)
bc = math.sqrt(48) / 8
ke4 = 4 * (g(bc) - 1)
check(f"図4.2 止まった的：後の4個の運動エネルギー {ke4:.2f} = 4、新しい2個の分 2、合わせて 6", close(ke4, 4) and close(ke4 + 2, 6))

# ── 第5章 ─────────────────────────────────────────
YR = 3.156e7
Tg = C / 9.8 / YR
check(f"第5章 c/g = {Tg:.3f} 年（0.97 年。1年足らず）", rnd(Tg, 0.97, 2) and Tg < 1)
v = lambda s: s / math.sqrt(1 + s * s)  # noqa: E731
check("第5章 gt = c, 2c, 5c で 0.71c、0.89c、0.98c（1/√2、2/√5）", rnd(v(1), 0.71, 2) and rnd(v(2), 0.89, 2) and rnd(v(5), 0.98, 2) and close(v(1), 1 / math.sqrt(2)) and close(v(2), 2 / math.sqrt(5)))
gg, t = sp.symbols("g t", positive=True)
uu = gg * t / sp.sqrt(1 + (gg * t / c) ** 2)
check("第5章 u = gt/√(1 + (gt/c)²) なら γ_u u = gt（運動量 mgt）", sp.simplify((uu / sp.sqrt(1 - uu**2 / c**2)) - gg * t) == 0)
check("第5章 t が小さいと u ≈ gt、t → ∞ で u → c", sp.series(uu, t, 0, 2).removeO() == gg * t and sp.limit(uu, t, sp.oo) == c)
check(f"第5章地球で測る加速度 g/γ³：0.71c で {1 / g(v(1))**3:.3f} 倍（0.35）", rnd(1 / g(v(1)) ** 3, 0.35, 2) and sp.simplify(sp.diff(uu, t) - gg * (1 - uu**2 / c**2) ** sp.Rational(3, 2)) == 0)
ts = [Tg * math.sinh(k / Tg) for k in (1, 2, 3)]
check(f"第5章船の時計 1、2、3 年で、地球の時計 {ts[0]:.2f}、{ts[1]:.2f}、{ts[2]:.2f} 年（1.2、3.8、10.7）", rnd(ts[0], 1.2, 1) and rnd(ts[1], 3.8, 1) and rnd(ts[2], 10.7, 1))
X = lambda s: math.sqrt(1 + s * s) - 1  # noqa: E731
check("図5.2 船 x = √(1 + (ct)²) − 1 は双曲線 (x + 1)² − (ct)² = 1、傾きは c より小さい", all(close((X(s) + 1) ** 2 - s * s, 1) for s in (0.5, 1, 3.3)) and (X(3.3) - X(3.2)) / 0.1 < 1)
check("図5.2 0.5 で出た光は (0.25, 0.75) で追いつく", close(X(0.75), 0.25) and close(0.75 - 0.5, 0.25))
gaps = [X(s) - (s - 1.5) for s in (1.5, 3, 10, 100, 1e4)]
check(f"図5.2 1.5 で出た光との差は縮むが、0.5 より小さくならない（{gaps[-1]:.4f}）", gaps == sorted(gaps, reverse=True) and gaps[-1] > 0.5)
gaps1 = [X(s) - (s - 1) for s in (1, 3, 10, 100, 1e4)]
check("第5章ちょうど c/g あとに出た光でも、差は0にならない", all(x > 0 for x in gaps1))
check("図5.2 灰色の破線 x = ct − 1 は船の左上にあり、近づくがふれない", all(X(s) > s - 1 for s in (0, 1, 3.3, 100)))
check(f"第5章 「半年ほど」：0.5 × 0.97 = {0.5 * Tg:.2f} 年", 0.4 < 0.5 * Tg < 0.55)
# 磁場：正の電荷、磁場は手前向き (0, 0, 1)。進む向き (sin a, −cos a)、力は v × B
for a in (90, 210, 330):
    r = math.radians(a)
    vx, vy = math.sin(r), -math.cos(r)
    fx, fy = vy * 1, -vx * 1  # v × ẑ
    check(f"図5.3 角 {a}°：力は中心向き、速度に垂直", close(fx, -math.cos(r)) and close(fy, -math.sin(r)) and close(fx * vx + fy * vy, 0))
check("図5.3 半径は運動量に比例：1.84 / 0.92 = 2、矢印 1.5 / 0.75 = 2", close(1.84 / 0.92, 2) and close(1.5 / 0.75, 2))
# 円運動の半径：|dp/dt| = p u/r = |q|uB → r = p/(|q|B)
P, Q, BB, R = sp.symbols("P Q B R", positive=True)
check("第5章 |dp/dt| = pu/r = |q|uB から r = p/(|q|B)", sp.solve(sp.Eq(P * u / R, Q * u * BB), R) == [P / (Q * BB)])

# ── 第6章 ─────────────────────────────────────────
h = 6.63e-34
lam = 500e-9
check("第6章光子：(h/λ)c = hf なので E = pc", close(h / lam * C / (h * (C / lam)), 1))
check("第6章光子の矢印の長さ 1² − 1² = 0", inv((1, 1)) == 0)
check("第6章・図6.2 (1, 1) は、同じ向きに 0.6c で (0.5, 0.5)、向かって 0.6c で (2, 2)", same(boost((1, 1), 0.6), (0.5, 0.5)) and same(boost((1, 1), -0.6), (2, 2)))
check("第6章 1.25 × (1 − 0.6) = 0.5、1.25 × (1 + 0.6) = 2。ドップラー効果 √((1 ∓ β)/(1 ± β)) と同じ", close(1.25 * 0.4, 0.5) and close(1.25 * 1.6, 2) and close(math.sqrt(0.4 / 1.6), 0.5) and close(math.sqrt(1.6 / 0.4), 2))
check("図6.2 波長の比 2 : 1 : 0.5（エネルギーに反比例）", [0.4 / L for L in (0.5, 1, 2)] == [0.8, 0.4, 0.2])
lc = h / (9.11e-31 * C)
check(f"第6章 h/(mc) = {lc * 1e12:.3f} pm（2.43）", rnd(lc * 1e12, 2.43, 2))
# コンプトン散乱の式を、4元運動量から（mc² = 1、長さの単位は h/(mc)）
k1, k2, th = sp.symbols("k1 k2 theta", positive=True)
Pe = (k1 + 1 - k2, k1 - k2 * sp.cos(th), -k2 * sp.sin(th))
eqn = sp.expand(Pe[0] ** 2 - Pe[1] ** 2 - Pe[2] ** 2 - 1)
k2s = sp.solve(sp.simplify(eqn), k2)
check("第6章はじかれた電子の矢印の長さ = mc から、1/k′ − 1/k = 1 − cos θ", len(k2s) == 1 and sp.simplify(1 / k2s[0] - 1 / k1 - (1 - sp.cos(th))) == 0)
lam2 = 71.1 + 2.43
check(f"第6章 71.1 pm → 真横で {lam2:.2f} pm（73.5）", rnd(lam2, 73.5, 1))
E1, E2 = 1240 / 71.1, 1240 / lam2
check(f"第6章光子のエネルギー {E1:.2f} keV → {E2:.2f} keV（17.4、16.9）", rnd(E1, 17.4, 1) and rnd(E2, 16.9, 1))
ke = math.sqrt(E1**2 + E2**2 + 511**2) - 511
check(f"第6章はじかれた電子の運動エネルギー {ke:.2f} keV は、減った分 {E1 - E2:.2f} keV と合う", close(ke, E1 - E2, 0.01))
check(f"図6.3 電子の向き {math.degrees(math.atan2(-E2, E1)):.1f}°（−44°）", rnd(math.degrees(math.atan2(-E2, E1)), -44, 0))
check(f"第6章・図6.3 のび：真横 2.43 pm、真後ろ {2 * lc * 1e12:.2f} pm（約 4.9）。図の点 4.86 は曲線 2.43 (1 − cos θ) の上", close(2.43 * (1 - math.cos(math.pi / 2)), 2.43) and rnd(2 * lc * 1e12, 4.9, 1) and close(2.43 * (1 - math.cos(math.pi)), 4.86))
check(f"第6章 500 nm = 50 万 pm の {500e3 / 2.43:.0f} 分の1（約 20 万分の1）", 500e-9 * 1e12 == 500000 and round(500e3 / 2.43 / 1e5) == 2)


# 図3.2と第6章の拡大図
energies = [math.hypot(8, mass) for mass in (4, 2, 0)]
check("底辺4、2、0のエネルギー", [round(x, 1) for x in energies] == [8.9, 8.2, 8]
      and "(4, 2, 0).enumerate()" in figs)
check("光速との比", [round(8/x, 2) for x in energies] == [.89, .97, 1] and energies[-1] == 8)
check("同じ3例を2章で比較", figs.count("mass-steps(") == 3 and "fig61" in txt["ch6"])

print("すべて OK" if ok_all else "NG があります")

raise SystemExit(0 if ok_all else 1)
