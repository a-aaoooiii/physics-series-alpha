#!/usr/bin/env python3
"""読み物 第52巻「物性物理Ⅰ」の検算。本文の式と数値、図の曲線のもとの式と図に書いた数を、
本文とは別の道すじ（格子点の数え上げ、行列の固有値、直接の足し算、運動方程式）で確かめる。
図の式は readers/r52/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r52/checks/check_r52.py   （各行が OK なら合格）"""
import cmath
import itertools
import math
import pathlib
import re

import numpy as np

pi = math.pi
hbar, h = 1.055e-34, 6.626e-34
kB, eV, c0 = 1.381e-23, 1.602e-19, 2.998e8
ke2 = 1.440  # e²/(4πε0)  eV·nm
HERE = pathlib.Path(__file__).resolve().parent.parent
figs = (HERE / "figs.typ").read_text()
text = {f.stem: f.read_text() for f in HERE.glob("*.typ")}


def check(name, cond):
    print(("OK  " if bool(cond) else "NG  ") + name)


def rel(a, b, tol=0.01):
    return abs(a - b) <= tol * abs(b)


def near(a, b, tol=1e-9):
    return np.allclose(a, b, atol=tol, rtol=0)


# ── 見取り図 ─────────────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\(.*\), (\d)\)", figs))
check(f"見取り図：章の番号の丸 {tags} が、章のファイルと同じ", tags == [1, 2, 3, 4, 5, 6] and len(list(HERE.glob("ch[0-9].typ"))) == 6)
check("はじめに 1074 K は約 800 ℃、84 K は約 −189 ℃", rel(1074 - 273.15, 800, .002) and rel(84 - 273.15, -189, .002))

# ── 第1章 ─────────────────────────────────────────
corners = list(itertools.product((0, 1), repeat=3))
share = sum(1 / 8 for _ in corners) + 6 / 2
check("第1章 面心立方の立方体の取り分 8×(1/8) + 6×(1/2) = 4", share == 4)
ncube = 1 / (0.361e-7) ** 3
check("第1章 1 cm³ に一辺 0.361 nm の立方体が 2.1×10²² 個、原子は 8.5×10²² 個", rel(ncube, 2.1e22, .02) and rel(4 * ncube, 8.5e22, .003))
rho = 4 * 63.55 * 1.6605e-27 / (0.361e-9) ** 3
check(f"第1章 この数から出る銅の密度 {rho:.0f} kg/m³ は、測った値 8960 と合う", rel(rho, 8960, .003))
# 食塩：格子点に Na、辺の半分のところに Cl。交互に並び、いちばん近い距離は 0.282 nm
fcc = np.array([(0, 0, 0), (0, .5, .5), (.5, 0, .5), (.5, .5, 0)])
R = np.array([p + np.array(s) for p in fcc for s in itertools.product(range(-2, 3), repeat=3)])
dNaCl = min(np.linalg.norm(R + np.array([.5, 0, 0]), axis=1)) * .564
check("第1章 食塩：Na と Cl のいちばん近い距離は 0.564/2 = 0.282 nm", rel(dNaCl, .282, 1e-6))
# ダイヤモンド：組の2つの原子の、結合の向きは反対
d2 = np.array([.25, .25, .25])
b1 = [v for v in R + d2 if abs(np.linalg.norm(v) - math.sqrt(3) / 4) < 1e-9]
b2 = [v for v in R - d2 if abs(np.linalg.norm(v) - math.sqrt(3) / 4) < 1e-9]
check("第1章 ダイヤモンド：2つの原子から見た4本の結合は、向きがちょうど反対（同じ組ではない）",
      len(b1) == len(b2) == 4 and {tuple(np.round(-v, 6)) for v in b1} == {tuple(np.round(v, 6)) for v in b2} and {tuple(np.round(v, 6)) for v in b1} != {tuple(np.round(v, 6)) for v in b2})
check("第1章 正五角形の内角 108°、3枚で 324°、すき間 36°。正方形 4枚・正六角形 3枚で 360°", 180 * 3 / 5 == 108 and 360 - 324 == 36 and 4 * 90 == 360 and 3 * 120 == 360)
for th in (60, 72):
    s = cmath.exp(1j * math.radians(th)) + cmath.exp(-1j * math.radians(th))
    check(f"第1章・図1.2 矢印を ±{th}° 回して足すと、もとの向きに {s.real:.3f} 倍", abs(s.imag) < 1e-12 and near(s.real, 2 * math.cos(math.radians(th))))
check("第1章 2cos72° = 0.618", rel(2 * math.cos(math.radians(72)), .618, .001))
ok = [q for q in range(1, 40) if abs(2 * math.cos(2 * pi / q) - round(2 * math.cos(2 * pi / q))) < 1e-9]
check(f"第1章 2cos(360°/q) が整数になる q は {ok}（1〜39 を調べる）", ok == [1, 2, 3, 4, 6])
check("第1章 値 1, 0, −1, −2 の角は 60°, 90°, 120°, 180°", near([math.degrees(math.acos(x / 2)) for x in (1, 0, -1, -2)], [60, 90, 120, 180]))
A1, A2 = np.array([1.05, 0]), np.array([.38, .92])
check("図1.1 水色の箱（a1, a2）と破線の箱（a1, a1 + a2）は同じ面積", near(np.linalg.det([A1, A2]), np.linalg.det([A1, A1 + A2])))

# ── 第2章 ─────────────────────────────────────────
check("第2章 銅のいちばん近いとなり 0.361/√2 = 0.26 nm、500 nm はその 2000 倍近く", rel(.361 / math.sqrt(2), .26, .02) and 1900 < 500 / (.361 / math.sqrt(2)) < 2000)
s = sum(cmath.exp(1j * math.radians(10 * n)) for n in range(100))
check(f"第2章・図2.1 100本：そろえば 100² = 10000。10° ずつなら長さ {abs(s):.2f}（約7.4）、強さ {abs(s)**2:.1f}（約54）", rel(abs(s), 7.4, .005) and rel(abs(s) ** 2, 54, .01) and 100**2 == 10000)
check("第2章 36本で1周、100本は3周めの途中", 360 / 10 == 36 and 2 < 100 / 36 < 3)
th = math.asin(.154 / (2 * .208))
check("第2章 銅：sinθ = 0.370、θ = 21.7°、曲がる角 43.4°（測ると 43.3°）", rel(math.sin(th), .370, .001) and rel(math.degrees(th), 21.7, .002) and rel(2 * math.degrees(th), 43.4, .002) and "43.3 degree" in text["ch2"])
check("第2章 面の間隔 0.208 nm は、一辺 0.361 nm の (111) の間隔 a/√3", rel(.361 / math.sqrt(3), .208, .003))
check("第2章 2d = 0.416 nm", near(2 * .208, .416))
gf = [math.sqrt(h * h + k_ * k_ + l * l) for h, k_, l in itertools.product(range(-4, 5), repeat=3) if (h, k_, l) != (0, 0, 0) and h % 2 == k_ % 2 == l % 2]
check("第2章 銅の格子面のいちばん広い間隔は 0.361/√3 = 0.208 nm", rel(.361 / min(gf), .208, .003))
# 図2.2：光線の幾何から道の差を直接計算する（θ = 21.7°、d = 1.55）
d, t = 1.55, math.radians(21.7)
kin, kout = np.array([math.cos(t), -math.sin(t)]), np.array([math.cos(t), math.sin(t)])
path = lambda P: P @ kin - P @ kout  # noqa: E731
check("図2.2 上の面との道の差は 2d sinθ。面の中でずらしても変わらない", near(path(np.array([0, -d])) - path(np.array([0, 0])), 2 * d * math.sin(t)) and near(path(np.array([.7, -d])), path(np.array([0, -d]))))
# 図2.3：波 (ア)(イ) は、正方形の格子のどの点でも山。波長は a と a/√2。Laue と Bragg
G1, G2 = 2 * pi * np.array([1, 0]), 2 * pi * np.array([1, 1])
pts = np.array(list(itertools.product(range(-3, 4), repeat=2)))
check("図2.3 (ア)(イ) は e^{iG·R} = 1", all(near(np.exp(1j * pts @ G), 1) for G in (G1, G2)))
check("図2.3 波長は a と a/√2", near(2 * pi / np.linalg.norm(G1), 1) and near(2 * pi / np.linalg.norm(G2), 1 / math.sqrt(2)))
check("図2.3 (イ) の山の線 x + y = m（m = 0〜8）は 5×5 の点をすべて通る", all(0 <= x + y <= 8 for x in range(5) for y in range(5)))
k = 2 * pi / .154
G = 2 * k * math.sin(th)
check("第2章 銅：|k' − k| = 2k sinθ は、間隔 0.208 nm の面の波数 2π/d に等しい（ラウエ条件とブラッグ条件は同じ）", rel(G, 2 * pi / .208, 1e-9))
check("第2章 a を半分にすると 2π/a は2倍", near((2 * pi / .5) / (2 * pi / 1), 2))
# 食塩の濃い斑点と薄い斑点：Na と Cl の位相は (200) で 0、(111) で π
ph = lambda hkl: (2 * pi * np.dot(hkl, [.5, 0, 0])) % (2 * pi)  # noqa: E731
check("第2章 食塩：Cl からの波は、(200) でそろい、(111) で半波長ずれる", near(ph((2, 0, 0)), 0) and near(ph((1, 1, 1)), pi))

# ── 第3章 ─────────────────────────────────────────
check("第3章 右へ 330° と左へ 30° は、同じ位置（図3.1 の印は 90°, 120°, 150°）", (90 - 330) % 360 == (90 + 30) % 360 == 120 and (120 - 330) % 360 == 150)
check("第3章 1.3π = 234°、−0.7π = −126°、差は 360°", near(np.degrees([1.3 * pi, -.7 * pi]), [234, -126]) and 234 + 126 == 360)
n = np.arange(0, 1001)
check("第3章・図3.2 2つの波は、0〜1000番めの原子で、ずれ（複素数）まで同じ", near(np.exp(1.3j * pi * n), np.exp(-.7j * pi * n), 1e-9))
check("第3章 0〜3番めは 1, −0.59, −0.31, 0.95", near(np.cos(1.3 * pi * n[:4]), [1, -.59, -.31, .95], .005))
check("第3章 端の波の波長 2π/(π/a) = 2a、となりとは 180°", near(2 * pi / pi, 2))
xf = np.linspace(0, 3, 13)  # 原子のあいだも含めた場所（a = 1）
check("第3章 どこでも値をもつ波（X線）では、波数が 2π/a 違えば、原子のあいだで値が違う（別の波）", abs(np.exp(1.3j * pi * xf) - np.exp(-.7j * pi * xf)).max() > 1.9)
# 6個の輪：巡回する行列の固有ベクトルの数
D = np.roll(np.eye(6), 1, axis=0)
ang = sorted(round(math.degrees(cmath.phase(z))) % 360 for z in np.linalg.eigvals(D))
check(f"第3章 6個の輪：となりへの位相のずれは {ang}（ゾーンに入れると −120, −60, 0, 60, 120, 180）", ang == [0, 60, 120, 180, 240, 300])
# 面心立方：逆格子の単位胞の体積 = 4 (2π/a)³。1つの波数の体積 (2π)³/V で割ると、一辺 a の立方体1つあたり4個（格子点の数）
pv = np.array([(0, .5, .5), (.5, 0, .5), (.5, .5, 0)])
nk = abs(np.linalg.det(2 * pi * np.linalg.inv(pv))) / (2 * pi) ** 3
check(f"第3章 面心立方のゾーンの中の波数は、立方体1つあたり {nk:.0f} 個（立方体の数ではなく、格子点1つ分の箱の数）", near(nk, 4))
gg, hh = 1.75, .875
K = np.array([hh, .55 * hh])
check("図3.4 端の点は、原点と G から等しい距離", near(np.linalg.norm(K), np.linalg.norm(K - np.array([gg, 0]))))
check("第3章 一列：往復 2a は、端の波の1波長", 2 == 2 * pi / pi)

# ── 第4章 ─────────────────────────────────────────
# 分散関係を、輪の列（N = 12）の力の行列の固有値から
N = 12
Km = 2 * np.eye(N) - np.roll(np.eye(N), 1, 0) - np.roll(np.eye(N), -1, 0)
w = np.sort(np.sqrt(np.abs(np.linalg.eigvalsh(Km))))
wf = np.sort([2 * abs(math.sin(pi * m / N)) for m in range(N)])
check("第4章 ω = 2√(C/M)|sin(ka/2)|（輪の列の固有値と比べる）", near(w, wf, 1e-6))
dl = np.radians([60, 120, 180])
check("第4章・図4.1 となりとの差 1 − cosδ = 0.5, 1.5, 2", near(1 - np.cos(dl), [.5, 1.5, 2]))
check("第4章・図4.2 ω/ω_max = 0.50, 0.87, 1.00（差の平方根の比と、sin(δ/2)）", near(np.sqrt(np.array([.5, 1.5, 2]) / 2), [.5, .87, 1], .005) and near(np.sin(dl / 2), np.sqrt((1 - np.cos(dl)) / 2)))
e = 1e-6
vg = (np.sin((dl + e) / 2) - np.sin((dl - e) / 2)) / (2 * e) / .5
check("第4章・図4.2 かたまりの速さは、音速の 0.87, 0.50, 0 倍（数値微分）", near(vg, [.87, .5, 0], .005))
check("第4章 位相のずれ 10°（波長 36a）で、直線との違いは約 0.1%", rel(1 - math.sin(math.radians(5)) / math.radians(5), .00127, .01) and 360 / 10 == 36)
lam = 4300 / 20000
check(f"第4章 銅の中の 20 kHz の音の波長 {lam*100:.1f} cm（約 20 cm）、原子の間隔（0.18〜0.26 nm）の 10億倍ほど", rel(lam, .2, .1) and .8e9 < lam / .255e-9 < lam / .1805e-9 < 1.3e9)
check("第4章 銅の最大の振動数 v/(πd) = 7.6 兆回", rel(4.3e3 / (pi * .1805e-9), 7.6e12, .005))
# 2種類の原子（M1 = 2, M2 = 1, C = 1）：2×2 の行列の固有値
def branches(ka, m1=2.0, m2=1.0):
    off = -(1 + cmath.exp(-1j * ka))
    M = np.array([[2 / m1, off / math.sqrt(m1 * m2)], [off.conjugate() / math.sqrt(m1 * m2), 2 / m2]])
    return np.sqrt(np.abs(np.linalg.eigvalsh(M)))
AC = lambda x: math.sqrt((3 - math.sqrt(9 - 8 * math.sin(x * pi / 2) ** 2)) / 2)  # noqa: E731
OP = lambda x: math.sqrt((3 + math.sqrt(9 - 8 * math.sin(x * pi / 2) ** 2)) / 2)  # noqa: E731
xs = np.linspace(-1, 1, 41)
check("図4.3 2本の枝の曲線は、2×2 の行列の固有値と同じ", all(near(branches(x * pi), [AC(x), OP(x)], 1e-7) for x in xs))
check("図4.3 端で 1 と √2 = 1.41。そのあいだに、どの波数の波もない", near([AC(1), OP(1)], [1, math.sqrt(2)]) and max(map(AC, xs)) <= 1 + 1e-9 and min(map(OP, xs)) >= math.sqrt(2) - 1e-9)
check("第4章・図4.3 a を2つ組1つ分の長さとすると、端 ka = π で結びつき 1 + e^{−ika} = 0（片方だけがゆれる）。となりの原子までの長さなら、端は組1つ分で 2π になり、1 + e^{−2πi} = 2 で、そうならない",
      abs(1 + cmath.exp(-1j * pi)) < 1e-12 and near(abs(1 + cmath.exp(-2j * pi)), 2))
check("第4章 端で片方が止まるとき ω² = 2C/M：重さが2倍なら √2 倍違う", near(math.sqrt((2 / 1) / (2 / 2)), 1.41, .005))
check("図4.3 光学モードの矢印：重い 0.26、軽い −0.52 で、M1 A + M2 B = 0", near(2 * .26 - .52, 0))
f60 = c0 / 60e-6
check("第4章 60 μm の赤外線は 5 兆回。目に見える光（400〜700 nm）は、その 86〜150 倍（100倍ほど）", rel(f60, 5e12, .001) and 80 < c0 / 700e-9 / f60 < c0 / 500e-9 / f60 < c0 / 400e-9 / f60 < 155)
check("第4章 枝の数：原子が1つ増えるごとに光学モードが3本ずつ（3p − 3）", [3 * p - 3 for p in (1, 2, 3)] == [0, 3, 6])

# ── 第5章 ─────────────────────────────────────────
nb = lambda f, T: 1 / math.expm1(h * f / (kB * T))  # noqa: E731
check("第5章 2000 ÷ 400 = 5倍", 2000 / 400 == 5)
check("第5章 300 K：1兆回で 5.8 個、7.5兆回で 0.43 個", rel(nb(1e12, 300), 5.8, .01) and rel(nb(7.5e12, 300), .43, .01))
P0 = 1 - math.exp(-h * 7.5e12 / (kB * 300))
P = [P0 * (1 - P0) ** m for m in range(5)]
check(f"第5章 0.43 個：0個の割合 {P[0]:.2f}（10回に7回）、1個か2個が {P[1]+P[2]:.2f}（10回に3回近く）", rel(P[0], .7, .01) and .25 < P[1] + P[2] < .3)
wmax = 31e-3 * eV / hbar
occ = lambda m, T: 1 / math.expm1(hbar * wmax * math.sin(pi * m / 24) / (kB * T))  # noqa: E731
lists = {k_: [int(x) for x in v.split(",")] for k_, v in re.findall(r"#let (OCC-\w+) = \(([^)]*)\)", figs)}
tot_w = 2 * sum(occ(m, 300) for m in range(1, 12)) + occ(12, 300)
tot_c = 2 * sum(occ(m, 50) for m in range(1, 12)) + occ(12, 50)
sw, sc = sum(lists["OCC-W"] + lists["OCC-WL"]), sum(lists["OCC-C"] + lists["OCC-CL"])
check(f"図5.1 粒の合計：300 K は平均 {tot_w:.0f} に対して {sw}、50 K は平均 {tot_c:.1f} に対して {sc}（ばらつきの範囲）", abs(sw - tot_w) < 8 and abs(sc - tot_c) < 1.5 and len(lists["OCC-W"]) == 13 and len(lists["OCC-WL"]) == 12)
check(f"図5.1 m = ±1 の平均 {occ(1, 300):.1f} に対して 6 と 5、m = ±2 の {occ(2, 300):.1f} に対して 3 と 2", abs(occ(1, 300) - 5.5) < 1 and abs(occ(2, 300) - 2.5) < 1)
check("図5.1 いちばん速いゆれ 31 meV は、1秒に約 7.5 兆回", rel(31e-3 * eV / h, 7.5e12, .005))
check("第5章 50 K では 7.5 兆回のゆれの粒は 0.001 個より少ない", nb(7.5e12, 50) < 1e-3)
check("第5章 T³：温度が半分なら、球の体積も比熱も8分の1", (1 / 2) ** 3 == 1 / 8)
ell = lambda kap, C, v: 3 * kap / (C * v)  # noqa: E731
lD, lS = ell(2000, 1.8e6, 1.4e4), ell(148, 1.66e6, 6.4e3)
check(f"第5章 ℓ：ダイヤモンド {lD*1e9:.0f} nm（約240）、シリコン {lS*1e9:.0f} nm（約42）、比 {lD/lS:.1f}（6倍近く）", rel(lD, 240e-9, .01) and rel(lS, 42e-9, .01) and 5.5 < lD / lS < 6)
k42 = 1.8e6 * 1.4e4 * 42e-9 / 3
check(f"第5章 ダイヤモンドの ℓ が 42 nm なら κ = {k42:.0f} W/(m·K)（約 350）で、銅の 400 に届かない", rel(k42, 350, .02) and k42 < 400)
check("第5章 熱容量はほとんど同じ（1.8 と 1.66）、音速は 2.2 倍、148 は 2000 の10分の1未満", 1.8 / 1.66 < 1.1 and rel(1.4e4 / 6.4e3, 2.2, .01) and 148 < 200)
check("第5章 0.3 + 0.4 = 0.7（中）、0.7 + 0.6 = 1.3（外）、1.3 − 2 = −0.7", near(.3 + .4, .7) and near(.7 + .6 - 2, -.7))
q1, q2, p1, p2 = np.array([.3, .5]), np.array([.4, -.25]), np.array([.7, .1]), np.array([.6, .3])
check("図5.2 左の和 (0.7, 0.25) はゾーンの中、右の和 (1.3, 0.4) は外で、もどすと (−0.7, 0.4)", near(q1 + q2, [.7, .25]) and max(abs(q1 + q2)) <= 1 < max(abs(p1 + p2)) and near(p1 + p2 - [2, 0], [-.7, .4]))
ratio = (1.4e4 / 6.4e3) * (.543 / .357)
check(f"第5章 同じ割合の波数のフォノンの ħω は、ダイヤモンドがシリコンの {ratio:.1f} 倍（音速の比 × 間隔の逆比）。シリコンは3分の1ほど", rel(ratio, 3.3, .02))
check("第5章 1000 K のフォノンは 300 K で 0.04 個、その3分の1なら 0.5 個", rel(1 / math.expm1(1000 / 300), .04, .1) and rel(1 / math.expm1(1000 / 3 / 300), .5, .03))
theta_half = hbar * 1.4e4 * (6 * pi**2 * 8 / (.357e-9) ** 3) ** (1 / 3) / kB / 2
check(f"第5章 音速と原子の数から見積もった、ゾーンの端のおよそ半分のフォノンは {theta_half:.0f} K（約 1000 K）", 900 < theta_half < 1250)
check("第5章 k ≠ 0 の波では、全部の原子の運動量の和は0", all(abs(sum(cmath.exp(2j * pi * m * j / 24) for j in range(24))) < 1e-9 for m in range(1, 24)))

# ── 第6章 ─────────────────────────────────────────
part = np.cumsum([2 * (-1) ** (j + 1) / j for j in range(1, 200001)])
check("第6章・図6.2 近い順の和 2, 1, 1.67, 1.17", near(part[:4], [2, 1, 1.67, 1.17], .005))
check(f"第6章 行き先は 2 ln2 = {2*math.log(2):.3f}（20万番めまで足した値 {part[-1]:.4f}）", near(part[-1], 2 * math.log(2), 1e-4) and rel(2 * math.log(2), 1.39, .003))
check("第6章 となり1つの引力 1.440/0.282 = 5.1 eV", rel(ke2 / .282, 5.1, .003))
check("第6章 近い6個で 6、次の12個で 6 − 12/√2 = −2.5、さらに8個で +2.1", near(6 - 12 / math.sqrt(2), -2.5, .02) and near(6 - 12 / math.sqrt(2) + 8 / math.sqrt(3), 2.13, .01))
# 立体の α：電荷が0になるかたまり（立方体の面・辺・角に 1/2, 1/4, 1/8 の重み）で足す
L = 40
r = np.arange(-L, L + 1)
wt = np.where(np.abs(r) == L, .5, 1.0)
X, Y, Z = np.meshgrid(r, r, r, indexing="ij")
W = wt[:, None, None] * wt[None, :, None] * wt[None, None, :]
D3 = np.sqrt(X**2 + Y**2 + Z**2)
D3[L, L, L] = np.inf
al = float(-np.sum(W * (-1.0) ** ((X + Y + Z) % 2) / D3))
check(f"第6章 食塩の α = {al:.4f}（約 1.75）", rel(al, 1.7476, 1e-4) and rel(al, 1.75, .002))
E1 = al * ke2 / .282
E2 = E1 * (1 - 1 / 7.8)
check(f"第6章 {E1:.2f} eV → 反発で {100/7.8:.0f}% 減って {E2:.1f} eV → 1.5 eV 引いて {E2-1.53:.1f} eV → 原子1つ {(E2-1.53)/2:.1f} eV", rel(E1, 8.9, .003) and rel(100 / 7.8, 13, .02) and rel(E2, 7.8, .005) and 6.2 < E2 - 1.53 < 6.3 and rel((E2 - 1.53) / 2, 3.1, .01) and near(5.14 - 3.61, 1.53))
check("第6章 1.75 × 5.1 は約 8.9", rel(1.75 * 5.1, 8.9, .005))
check("第6章 3.1 / 0.080 は約 40 倍、1074 / 84 は約 13 倍", rel(3.1 / .080, 40, .04) and rel(1074 / 84, 13, .02))
check("第6章 距離が2倍で、6乗なら 64 分の1、1乗なら2分の1。5.1 / 0.0104 は約 500", 2**6 == 64 and rel(5.1 / .0104, 500, .02))
# 図6.1 の曲線
BS = al * ke2 * .282**6.8 / 7.8
US = lambda x: (-al * ke2 / x + BS / x**7.8) / 2  # noqa: E731
rr = np.linspace(.2, .65, 4501)
i = int(np.argmin([US(x) for x in rr]))
check(f"図6.1 食塩の谷：{rr[i]:.3f} nm で {US(rr[i]):.2f} eV（7.8 eV の半分）", near(rr[i], .282, 2e-4) and rel(-US(rr[i]), 3.89, .005))
# アルゴン：面心立方の和を直接足す
m = np.array([v for v in itertools.product(range(-24, 25), repeat=3) if sum(v) % 2 == 0 and v != (0, 0, 0)], float)
dist = np.linalg.norm(m, axis=1) / math.sqrt(2)
A12, A6 = float(np.sum(dist**-12)), float(np.sum(dist**-6))
check(f"図6.1 面心立方の和 A12 = {A12:.4f}、A6 = {A6:.3f}", rel(A12, 12.1319, 1e-4) and rel(A6, 14.4539, 1e-3))
UA = lambda x: 2 * .0104 * (12.1319 * (.340 / x) ** 12 - 14.4539 * (.340 / x) ** 6)  # noqa: E731
ra = np.linspace(.32, .65, 3301)
j = int(np.argmin([UA(x) for x in ra]))
check(f"図6.1 アルゴンの谷：{ra[j]:.3f} nm で {UA(ra[j]):.3f} eV（測ると 0.080 eV。差はゆれの分）", near(ra[j], .371, .001) and rel(-UA(ra[j]), .0896, .01))
check("図6.1 右の縦の目盛りは、左の40倍（食塩 −4 の高さが、アルゴン −0.1）", "let sa = sy * 40" in figs and near(4 / 40, .1))

# ── ことばの表 ─────────────────────────────────────
nw = len(re.findall(r'"52-\d"\)', text["words"]))
check(f"この巻のことば {nw} 語（15〜20語）", 15 <= nw <= 20)
