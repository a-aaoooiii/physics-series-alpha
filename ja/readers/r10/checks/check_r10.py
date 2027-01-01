#!/usr/bin/env python3
"""読み物 第10巻「フーリエ解析」の検算。本文の式と数値、たとえの中の数値、図の曲線のもとの式と図に書いた数を、
本文とは独立に SymPy と数値で確かめる。図の式は readers/r10/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r10/checks/check_r10.py   （各行が OK なら合格）"""
import cmath
import math
import pathlib
import re

import numpy as np
import sympy as sp

x, t, k, h, s, a = sp.symbols("x t k h s a", real=True)
pi = math.pi
ok_all = True
HERE = pathlib.Path(__file__).resolve().parent.parent
FIGS = (HERE / "figs.typ").read_text()
TXT = {f.stem: f.read_text() for f in HERE.glob("*.typ")}


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(p, q, tol=1e-9):
    return abs(complex(p) - complex(q)) < tol


def integ(f, lo, hi, n=200000):
    """台形則（区切りの端が飛ぶ点のときは、飛ぶ点で分けて呼ぶ）"""
    u = np.linspace(lo, hi, n + 1)
    y = f(u)
    return (y.sum() - (y[0] + y[-1]) / 2) * (hi - lo) / n


# ── はじめに・おわりに ─────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", FIGS))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5])
figs_used = sorted(set(re.findall(r"#zu\(\[([\d.]+)\]", "".join(TXT[c] for c in TXT if c != "figs"))) | set(re.findall(r"zu\(\[(0\.\d)\]", TXT["intro"] + TXT["outro"])))
check(f"図の番号：{figs_used}（16枚）", len(figs_used) == 16)
for c in range(1, 6):
    for n in [f for f in figs_used if f.startswith(f"{c}.")]:
        check(f"図{n} は本文で触れている", re.search(rf"図{re.escape(n)}(?!\d)", TXT[f"ch{c}"].replace(f"[{n}]", "")) is not None)

# ── 第1章 ─────────────────────────────────────────
f1 = 2 * sp.sin(x) + sp.sin(2 * x)
pts = [sp.pi * j / 4 for j in range(8)]
vals = [sp.simplify(f1.subs(x, p)) for p in pts]
check("第1章 表2行目：波形の高さ 0, 2.41, 2, 0.41, 0, −0.41, −2, −2.41", [round(float(v), 2) + 0.0 for v in vals] == [0, 2.41, 2, 0.41, 0, -0.41, -2, -2.41])
s2 = [sp.sin(2 * p) for p in pts]
check("第1章 表3行目：sin 2x の値 0, 1, 0, −1, 0, 1, 0, −1", s2 == [0, 1, 0, -1, 0, 1, 0, -1])
prod = [sp.simplify(v * w) for v, w in zip(vals, s2)]
check("第1章 表4行目：かけた値 0, 2.41, 0, −0.41, 0, −0.41, 0, 2.41", [round(float(v), 2) + 0.0 for v in prod] == [0, 2.41, 0, -0.41, 0, -0.41, 0, 2.41])
check("第1章 足すと 4（2.41 − 0.41 − 0.41 + 2.41 = 4 は、丸めた数でも、もとの数でも）", sp.simplify(sum(prod)) == 4 and close(2.41 - 0.41 - 0.41 + 2.41, 4))


def dot(m):
    return sp.simplify(sum(f1.subs(x, p) * sp.sin(m * p) for p in pts))


check("第1章 sin x をかけて足すと 8、sin 2x で 4、sin 3x で 0（図1.2 の数も同じ）", [dot(m) for m in (1, 2, 3)] == [8, 4, 0])
check("第1章 自身をかけて足すと、sin x・sin 2x・sin 3x のどれも 4（点の数の半分）", all(sp.simplify(sum(sp.sin(m * p) ** 2 for p in pts)) == 4 for m in (1, 2, 3)))
check("第1章 量は 8 ÷ 4 = 2、4 ÷ 4 = 1", 8 / 4 == 2 and 4 / 4 == 1)
for m in (1, 2, 3):
    I = sp.integrate(sp.expand(f1 * sp.sin(m * x)), (x, -sp.pi, sp.pi))
    check(f"第1章 積分でも：∫ f sin {m}x dx = π × {I / sp.pi}", sp.simplify(I - sp.pi * {1: 2, 2: 1, 3: 0}[m]) == 0)
check("第1章 ∫ sin² mx dx = π（1周期 2π の半分）、直交（m ≠ n で0、sin nx と cos nx も0）",
      all(sp.integrate(sp.sin(m * x) ** 2, (x, -sp.pi, sp.pi)) == sp.pi for m in (1, 2, 3))
      and all(sp.integrate(sp.sin(m * x) * sp.sin(n * x), (x, -sp.pi, sp.pi)) == 0 for m in (1, 2, 3) for n in (1, 2, 3) if m != n)
      and all(sp.integrate(sp.sin(n * x) * sp.cos(m * x), (x, -sp.pi, sp.pi)) == 0 for m in (1, 2, 3) for n in (1, 2, 3)))
check("第1章 cos nx は sin nx を 1/4 周期ずらしたもの", all(sp.simplify(sp.sin(n * (x + sp.pi / (2 * n))) - sp.cos(n * x)) == 0 for n in (1, 2, 3)))
check("第1章 sin x の山1つの面積 2、sin 3x の山1つの面積 2/3", sp.integrate(sp.sin(x), (x, 0, sp.pi)) == 2 and sp.integrate(sp.sin(3 * x), (x, 0, sp.pi / 3)) == sp.Rational(2, 3))
check("第1章 四角い波 × sin x：前半 2、後半 2、合わせて 4、÷π で 1.27", sp.integrate(sp.sin(x), (x, 0, sp.pi)) - sp.integrate(sp.sin(x), (x, sp.pi, 2 * sp.pi)) == 4 and round(4 / pi, 2) == 1.27)
check("第1章 四角い波 × sin 3x：合わせて 4/3、÷π で 0.42", sp.integrate(sp.sin(3 * x), (x, 0, sp.pi)) - sp.integrate(sp.sin(3 * x), (x, sp.pi, 2 * sp.pi)) == sp.Rational(4, 3) and round(4 / 3 / pi, 2) == 0.42)
sqb = lambda n: 2 / sp.pi * sp.integrate(sp.sin(n * x), (x, 0, sp.pi))
check("第1章 四角い波の係数：奇数番目 4/(nπ)、偶数番目 0（n = 1〜9）", all(sp.simplify(sqb(n) - (4 / (n * sp.pi) if n % 2 else 0)) == 0 for n in range(1, 10)))


def sqsum(u, nmax):
    return 4 / pi * sum(np.sin(n * u) / n for n in range(1, nmax + 1, 2))


check("図1.3 部品1つ・2つ・5つは n = 1、3、9 まで", [len(range(1, m + 1, 2)) for m in (1, 3, 9)] == [1, 2, 5])
check("第1章 値が飛ぶ点では、和はいつも 0（1 と −1 のまん中）", abs(sqsum(0.0, 99)) < 1e-12 and abs(sqsum(pi, 99)) < 1e-12)
check("第1章 部品の波数 k_n = 2π/(2L/n) = nπ/L", sp.simplify(2 * sp.pi / (2 * h / 5) - 5 * sp.pi / h) == 0)
tri = lambda u: np.where(u < 0.5, 2 * u, 2 * (1 - u))
bn = [2 * integ(lambda u: tri(u) * np.sin(n * pi * u), 0, 1) for n in range(1, 7)]
check(f"第1章 弦の係数（h = 1）：1番目 0.81、2番目 0、3番目 −0.09、4番目 0、5番目 0.03（計算値 {', '.join(f'{b:.3f}' for b in bn[:5])}）",
      [round(b, 2) + 0.0 for b in bn[:5]] == [0.81, 0, -0.09, 0, 0.03])
check("図1.4 の式 8/(n²π²) sin(nπ/2) が係数と同じ", all(close(8 / (n * n * pi * pi) * math.sin(n * pi / 2), bn[n - 1], 1e-8) for n in range(1, 7)))
u = np.linspace(0, 1, 1001)
pl3 = sum(bn[n - 1] * np.sin(n * pi * u) for n in (1, 3))
check(f"第1章 3番目までで、三角形との差は最大でも高さの {np.max(np.abs(pl3 - tri(u))):.2f} 倍（1番目だけなら {np.max(np.abs(bn[0] * np.sin(pi * u) - tri(u))):.2f} 倍）", np.max(np.abs(pl3 - tri(u))) < 0.11)
check("第1章 裏返してつないだ形は奇関数なので、cos の部品は0", abs(integ(lambda v: np.where(v >= 0, tri(np.abs(v)), -tri(np.abs(v))) * np.cos(2 * pi * v), -1, 1)) < 1e-4)
check("第1章 よくある誤解：f(x) = x の級数は x = 3π/2 では 3π/2 ではなく −π/2（2π 戻った点の値）",
      abs(sum(2 * (-1) ** (n + 1) / n * math.sin(n * 1.5 * pi) for n in range(1, 200001)) + pi / 2) < 1e-4)

# ── 第2章 ─────────────────────────────────────────
check("第2章 右へ 45° ずらす：2 sin(x − 45°) = 1.41 sin x − 1.41 cos x", sp.simplify(sp.expand_trig(2 * sp.sin(x - sp.pi / 4)) - (sp.sqrt(2) * sp.sin(x) - sp.sqrt(2) * sp.cos(x))) == 0 and round(math.sqrt(2), 2) == 1.41)
A, B = cmath.exp(1j * pi / 3), cmath.exp(-1j * pi / 3)
check("第2章 θ = 60°：横 0.5 ずつ、縦 ±0.87、和 1.0 = 2 cos 60°", close(A.real, 0.5) and close(B.real, 0.5) and round(A.imag, 2) == 0.87 and round(B.imag, 2) == -0.87 and close(A + B, 1) and close(2 * math.cos(pi / 3), 1))


def cn(n):
    return sp.simplify(sp.integrate(sp.expand(f1 * sp.exp(-sp.I * n * x), complex=True).rewrite(sp.exp).expand(), (x, 0, 2 * sp.pi)) / (2 * sp.pi))


C = {n: cn(n) for n in (-3, -2, -1, 0, 1, 2, 3)}
check("第2章 c_1 = −i、c_−1 = i、c_2 = −i/2、c_−2 = i/2（大きさ 1 ずつと 0.5 ずつ）、c_0 = c_±3 = 0",
      C[1] == -sp.I and C[-1] == sp.I and C[2] == -sp.I / 2 and C[-2] == sp.I / 2 and C[0] == C[3] == C[-3] == 0)
check("図2.1 右：x = 0 で、1番目は真下（長さ1）、2番目は真下（長さ 0.5。図では 1.15 と 0.575）", close(1.15 / 0.575, 2) and "1.15, -135deg" in FIGS and "0.575, -180deg" in FIGS)
check("図2.1 右：右へ 45° ずらすと e^{−in·45°} がかかり、1番目は −135°、2番目は −180° の向き",
      close(-1j * cmath.exp(-1j * pi / 4), cmath.exp(-1j * 3 * pi / 4)) and close(-0.5j * cmath.exp(-2j * pi / 4), -0.5))
check("第2章 x で微分すると、n 番目に i n がかかる（f' = 2 cos x + 2 cos 2x）", all(sp.simplify(sp.I * n * C[n] - v) == 0 for n, v in ((1, 1), (-1, 1), (2, 1), (-2, 1))) and sp.simplify(sp.diff(f1, x) - 2 * sp.cos(x) - 2 * sp.cos(2 * x)) == 0)
check("第2章 i をかけると、向きが 90° 変わる", close(cmath.phase(1j * cmath.exp(0.3j)) - 0.3, pi / 2))
check("第2章 値の飛ぶ四角い波では、部品ごとに微分した和が、平らなところの傾き0に近づかない（x = 1、1000個と1001個で 0.5 以上ずれる）", all(abs(4 / pi * sum(math.cos((2 * j + 1) * 1.0) for j in range(m))) > 0.5 for m in (1000, 1001)))
check("図2.2 8つの点の上で sin(2πn/8) と sin(2π·9n/8) は同じ値", all(close(math.sin(2 * pi * n / 8), math.sin(2 * pi * 9 * n / 8), 1e-12) for n in range(9)))
check("第2章 9回の波は、隣の点まで 9 × 45° = 405° = 360° + 45°", 9 * 45 == 405 == 360 + 45)
uu = np.array([float(v) for v in vals])
U = np.fft.fft(uu)
check("第2章 離散フーリエ変換：|U_j|/8 = 0, 1, 0.5, 0, 0, 0, 0.5, 1", np.allclose(np.abs(U) / 8, [0, 1, 0.5, 0, 0, 0, 0.5, 1]))
check("第2章 8つの部品を足すと、もとの8つの値に戻る", np.allclose(np.fft.ifft(U).real, uu))
ex = [np.exp(2j * pi * j * np.arange(8) / 8) for j in range(8)]
check("第2章 0回から7回の8つは、8つの点の上でたがいに直交する（区別できる）", all(abs(np.vdot(ex[p], ex[q])) < 1e-12 for p in range(8) for q in range(8) if p != q))
check("第2章 5・6・7回の矢印は、点の上では逆回りの 3・2・1回と同じ（となりの点まで半回をこえるのは5回から）", all(np.allclose(ex[p], np.conj(ex[8 - p])) for p in (5, 6, 7)) and 4 / 8 <= 0.5 < 5 / 8)
S = [float(sqsum(pi / 2, 2 * m - 1)) for m in (1, 2, 3, 4, 50)]
check(f"第2章 前半のまん中の和：1.27、0.85、1.10、0.92、50個で 0.99（計算値 {S[4]:.4f}）", [round(v, 2) for v in S] == [1.27, 0.85, 1.10, 0.92, 0.99])
E = {m: 1 - sum(8 / (pi * pi * n * n) for n in range(1, 2 * m, 2)) for m in (1, 2, 5, 50)}
check(f"第2章 差の2乗の平均：1つ 0.19、2つ 0.10、5つ 0.04、50個 0.004（計算値 {', '.join(f'{v:.4f}' for v in E.values())}）", round(E[1], 2) == 0.19 and round(E[2], 2) == 0.10 and round(E[5], 2) == 0.04 and round(E[50], 3) == 0.004)
num = integ(lambda v: (1 - sqsum(v, 9)) ** 2, 0, pi) / pi
check("第2章 差の2乗の平均を、直接の積分でも（5つ）", close(num, E[5], 1e-6))
best = min(integ(lambda v: (1 - c1 * np.sin(v)) ** 2, 0, pi, 2000) / pi for c1 in np.linspace(1.0, 1.5, 501))
check("第2章 sin x だけで作れる形のうち、係数 4/π のときに差の2乗の平均がいちばん小さい", best >= E[1] - 1e-6)
peaks = {m: float(np.max(sqsum(np.linspace(1e-4, 1.45, 60001), m))) for m in (9, 29, 89)}
check(f"図2.3 いちばん高い山は約 1.18（n = 9、29、89 で {', '.join(f'{v:.3f}' for v in peaks.values())}）", all(round(v, 2) == 1.18 for v in peaks.values()))
si = integ(lambda v: np.sinc(v / pi), 0, pi)
check(f"第2章 行き先の高さ (2/π)∫ sin u/u du = {2 / pi * si:.4f}。飛び出し 0.18 は、飛び 2 の約 9%", round(2 / pi * si, 3) == 1.179 and round((2 / pi * si - 1) / 2 * 100) == 9)
check("図2.3 部品 5つ・15個・45個は n = 9、29、89 まで。山の位置 π/(N+1) は飛ぶ点に近づく", [len(range(1, m + 1, 2)) for m in (9, 29, 89)] == [5, 15, 45] and pi / 10 > pi / 30 > pi / 90)
check("第2章 8つの高さの2乗の和 20、平均 2.5 = 1 + 1 + 0.25 + 0.25", sp.simplify(sum(v**2 for v in vals)) == 20 and 20 / 8 == 2.5 == 1 + 1 + 0.25 + 0.25)
check("第2章 1周期で積分しても、2乗の平均は 5/2", sp.integrate(sp.expand(f1**2), (x, -sp.pi, sp.pi)) / (2 * sp.pi) == sp.Rational(5, 2))
check("第2章 四角い波：いちばん粗い部品で 81%、3番目までで 90%", round(8 / pi**2 * 100) == 81 and round(8 / pi**2 * (1 + 1 / 9) * 100) == 90)
check("第2章 9番目 ÷ 1番目：四角い波 11%、三角形の波 1.2%", round(100 / 9) == 11 and round(100 / 81, 1) == 1.2)
an = lambda n: 2 / sp.pi * sp.integrate(x * sp.cos(n * x), (x, 0, sp.pi))
check("第2章 三角形の波 |x| の係数は、四角い波の係数 ÷ n（大きさ。n = 1〜9）", all(sp.simplify(abs(an(n)) - (4 / (n * sp.pi) if n % 2 else 0) / n) == 0 for n in range(1, 10)))

# ── 第3章 ─────────────────────────────────────────
ft_box = lambda q, w=2.0: w if abs(q) < 1e-12 else 2 * math.sin(q * w / 2) / q
check("第3章 四角い山（幅2）の変換を直接の積分で：2 sin k/k", all(close(integ(lambda v: np.exp(-1j * q * v), -1, 1), ft_box(q), 1e-8) for q in (0.3, 1.0, 2.5, 7.0)))
check("第3章 周期 4、8、16 で、部品の波数は π/2、π/4、π/8 ごと", [sp.nsimplify(2 * sp.pi / P) for P in (4, 8, 16)] == [sp.pi / 2, sp.pi / 4, sp.pi / 8])
check("第3章 平均の高さ 2/4 = 0.5、2/8 = 0.25、2/16 = 0.125。周期をかけるとどれも 2", [2 / P for P in (4, 8, 16)] == [0.5, 0.25, 0.125] and all(2 / P * P == 2 for P in (4, 8, 16)))
check("図3.1 右：周期 P の c_n × P は、どれも曲線 2 sin k/k の上（P = 4、8、16、n = −6〜6）",
      all(close(integ(lambda v: np.exp(-1j * 2 * pi * n / P * v), -1, 1, 20000) / P * P, ft_box(2 * pi * n / P), 1e-6) for P in (4, 8, 16) for n in range(-6, 7)))
check("図3.1 左：写しは x = ±P、±2P。周期16の写し（±16）は描く範囲 ±9 の外", 16 - 1 > 9.6)
check("第3章 k = 0 で 2（面積）、初めて0になるのは k = π（波長 2 = 山の幅）", close(ft_box(0), 2) and close(ft_box(pi), 0, 1e-12) and all(ft_box(q) > 0 for q in np.linspace(0, 3.14, 200)) and close(2 * pi / pi, 2))
check("第3章 逆変換：x = 0 で 1、x = 1（飛ぶ点）で 1/2、x = 2 で 0", all(abs(integ(lambda q: 2 * np.sinc(q / pi) * np.cos(q * X), -2000, 2000, 2000000) / (2 * pi) - v) < 2e-3 for X, v in ((0, 1), (1, 0.5), (2, 0))))
check("第3章 すき間 = 2π ÷ 周期 なので、1 ÷ 周期 = すき間 ÷ 2π", all(close(1 / P, (2 * pi / P) / (2 * pi)) for P in (4, 8, 16)))
check("第3章 幅を1にすると、初めて0になるのは 2π（波長 1）、k = 0 での高さは 1", close(ft_box(2 * pi, 1.0), 0, 1e-12) and all(ft_box(q, 1.0) > 0 for q in np.linspace(0, 6.28, 200)) and ft_box(0, 1.0) == 1)
check("第3章 右へ 3 ずらしても、大きさは変わらない", all(close(abs(integ(lambda v: np.exp(-1j * q * v), 2, 4)), abs(ft_box(q)), 1e-8) for q in (0.5, 2.0, 5.0)))
g = sp.exp(-x**2)
check("第3章 微分は ik のかけ算（e^{−x²} で）", all(close(integ(lambda v: -2 * v * np.exp(-v * v) * np.exp(-1j * q * v), -12, 12), 1j * q * integ(lambda v: np.exp(-v * v) * np.exp(-1j * q * v), -12, 12), 1e-8) for q in (0.5, 1.7)))
check("第3章 幅の積：2 × 2π = 1 × 4π = 4π（0から0まで）", close(2 * 2 * pi, 4 * pi) and close(1 * 4 * pi, 4 * pi))
for sg in (2.0, 0.5):
    check(f"第3章 ガウス関数 σ = {sg}：変換は σ√(2π) e^(−σ²k²/2)、幅は {1 / sg}", all(close(integ(lambda v: np.exp(-v * v / (2 * sg * sg)) * np.exp(-1j * q * v), -30, 30), sg * math.sqrt(2 * pi) * math.exp(-sg * sg * q * q / 2), 1e-8) for q in (0, 0.4, 1.3)))
check("第3章 まん中から σ で 0.61 倍、幅の積 2 × 0.5 = 0.5 × 2 = 1", round(math.exp(-0.5), 2) == 0.61 and 2 * 0.5 == 1)
check("第3章 ガウス積分 √π ≈ 1.77、丸い山の体積（輪に分けて）= π", sp.integrate(g, (x, -sp.oo, sp.oo)) == sp.sqrt(sp.pi) and round(math.sqrt(pi), 2) == 1.77 and sp.integrate(2 * sp.pi * sp.Symbol("r") * sp.exp(-sp.Symbol("r") ** 2), (sp.Symbol("r"), 0, sp.oo)) == sp.pi)
check("第3章 ∫ x^n e^{−x} dx = n!（n = 0〜5）、Γ(n+1) = n!、Γ(1/2) = √π", all(sp.integrate(x**n * sp.exp(-x), (x, 0, sp.oo)) == sp.factorial(n) == sp.gamma(n + 1) for n in range(6)) and sp.gamma(sp.Rational(1, 2)) == sp.sqrt(sp.pi))
check("第3章 n = −1/2 でも ∫ x^n e^{−x} dx は決まって √π。n = −1 では限りなく大きい", sp.integrate(x ** sp.Rational(-1, 2) * sp.exp(-x), (x, 0, sp.oo)) == sp.sqrt(sp.pi) and sp.integrate(sp.exp(-x) / x, (x, 0, sp.oo)) == sp.oo)
check("第3章 よくある誤解：f(2x) の x = 1 の値は f(2)。幅2の山（|x| < 1）は |x| < 1/2（幅1）になる", (lambda f: [f(2 * 0.49), f(2 * 0.51)])(lambda v: 1 if abs(v) < 1 else 0) == [1, 0])

# ── 第4章 ─────────────────────────────────────────
check("第4章 500 N × 0.01 s = 5000 N × 0.001 s = 5 N·s、0.5 kg で 10 m/s", close(500 * 0.01, 5) and close(5000 * 0.001, 5) and 5 / 0.5 == 10)
check("図4.1 幅 1、0.5、0.2 で高さ 1、2、5（面積 1）", all(close(w * hh, 1) for w, hh in ((1, 1), (0.5, 2), (0.2, 5))))
w = sp.symbols("w", positive=True)
avg = sp.simplify(sp.integrate(x**2 / w, (x, 2 - w / 2, 2 + w / 2)))
check("第4章 x² の、x = 2 のまわりの平均：4 + w²/12。幅1で 4.083、幅 0.1 で 4.0008、行き先 4", sp.expand(avg - 4 - w**2 / 12) == 0 and round(float(avg.subs(w, 1)), 3) == 4.083 and round(float(avg.subs(w, 0.1)), 4) == 4.0008 and sp.limit(avg, w, 0) == 4)
gs = lambda v, sg: np.exp(-v * v / (2 * sg * sg)) / (sg * math.sqrt(2 * pi))
check("第4章 山がつりがね（ガウス関数）でも、行き先は同じ 4", abs(integ(lambda v: v * v * gs(v - 2, 0.01), 1, 3) - 4) < 2e-4)
check("図4.1 下：左から足した面積は、−w/2 で0、w/2 で1 の坂。幅0で階段", all(close(integ(lambda v: np.full_like(v, 1 / ww), -ww / 2, ww / 2), 1) for ww in (1, 0.5, 0.2)))
check("第4章 デルタ関数の変換は 1：細いガウス関数（σ = 0.001）で k = 0、5、20 のどれもほぼ 1", all(abs(integ(lambda v: gs(v, 0.001) * np.exp(-1j * q * v), -0.02, 0.02) - 1) < 1e-3 for q in (0, 5, 20)))
check("第4章 実数の波 cos 2x の成分は k = 2 と −2 の2点だけ（1周期の平均で 1/2 ずつ）", all(close(integ(lambda v: np.cos(2 * v) * np.exp(-1j * q * v), 0, 2 * pi) / (2 * pi), 0.5 if abs(q) == 2 else 0, 1e-8) for q in range(-4, 5)))
hb = np.array([0.25, 0.5, 0.25])
check("第4章・図4.2 4 と 8 の点の像：1, 2, 1 と 2, 4, 2 を重ねて 1, 4, 5, 2", list(np.convolve([4, 8], hb)) == [1, 4, 5, 2] and list(4 * hb) == [1, 2, 1] and list(8 * hb) == [2, 4, 2])
for N, m in ((4, 0.5), (8, 0.85), (2, 0.0)):
    n = np.arange(0, 8 * N)
    c0 = np.cos(2 * pi * n / N)
    out = 0.25 * np.roll(c0, 1) + 0.5 * c0 + 0.25 * np.roll(c0, -1)
    mult = 0.5 + 0.5 * math.cos(2 * pi / N)
    check(f"第4章・図4.3 点{N}つで1回の波：細かさは同じで {mult:.4f} 倍（本文 {m} 倍）。点の像に波をかけて足した値とも同じ", np.allclose(out, mult * c0) and round(mult, 2) == m and close(sum(hb * np.cos(2 * pi * np.array([-1, 0, 1]) / N)), mult))
check("第4章 1, 0, −1, 0 → 0.5, 0, −0.5, 0。1, −1 の波は −0.25 + 0.5 − 0.25 = 0", list(np.round(0.25 * np.roll([1, 0, -1, 0], 1) + 0.5 * np.array([1, 0, -1, 0]) + 0.25 * np.roll([1, 0, -1, 0], -1), 12) + 0.0) == [0.5, 0, -0.5, 0] and -0.25 + 0.5 - 0.25 == 0)
w4 = np.cos(2 * pi * np.arange(8) / 4)
m4 = 0.5 + 0.5 * cmath.exp(-1j * pi / 2)
check("第4章 点の像が左右対称でない（自分に 0.5、右どなりに 0.5）と、倍率は複素数で、山の位置も変わる", np.allclose(0.5 * w4 + 0.5 * np.roll(w4, 1), np.real(m4 * np.exp(2j * pi * np.arange(8) / 4))) and close(cmath.phase(m4), -pi / 4))
xx = np.linspace(-60, 60, 24001)
dx = xx[1] - xx[0]
conv = np.convolve(gs(xx, 3), gs(xx, 4), mode="same") * dx
check("第4章 幅3と4のガウス関数のぼやけを重ねると、幅 5（9 + 16 = 25）", np.max(np.abs(conv - gs(xx, 5))) < 1e-6 and 9 + 16 == 25 == 5**2)
check("第4章 畳み込み定理：四角い山どうしの畳み込みの変換は、変換の積", all(close(integ(lambda v: (2 - np.abs(v)) * np.exp(-1j * q * v), -2, 2), ft_box(q) ** 2, 1e-7) for q in (0.7, 2.2)))

# ── 第5章 ─────────────────────────────────────────
check("第5章 0.010 s に 440 Hz は 4.4 回、540 Hz は 5.4 回、差し引き 1 周", close(440 * 0.010, 4.4) and close(540 * 0.010, 5.4) and close(5.4 - 4.4, 1))
spec = lambda T, df: abs(integ(lambda v: np.exp(1j * 2 * pi * df * v), -T / 2, T / 2, 20000))
check("第5章 100 Hz 離れると0、あいだの 60 Hz（500 Hz）では0でない。1.0 s なら 1 Hz で0", spec(0.010, 100) < 1e-9 and spec(0.010, 60) > 0.2 * spec(0.010, 0) and spec(1.0, 1) < 1e-9)
check("第5章 1/T：0.010 s で 100 Hz、1.0 s で 1 Hz。その外にも小さな成分が残る（150 Hz で中心の約 0.21 倍）", close(1 / 0.010, 100) and round(spec(0.010, 150) / spec(0.010, 0), 2) == 0.21)
check("第5章 実際の音（cos）でも、440 + 100 Hz の成分は中心のごく一部", abs(integ(lambda v: np.cos(2 * pi * 440 * v) * np.exp(1j * 2 * pi * 540 * v), 0, 0.010)) < 0.08 * abs(integ(lambda v: np.cos(2 * pi * 440 * v) * np.exp(1j * 2 * pi * 440 * v), 0, 0.010)))
check("第5章 1/e = 0.37", round(1 / math.e, 2) == 0.37)
for ta, wd in ((2.0, 0.16), (0.50, 0.64)):
    gam = 2 / ta
    Sp = lambda om: 1 / (om * om + gam * gam / 4)
    check(f"第5章・図5.1 振れ幅が {ta} s ごとに 1/e：γ = {gam}/s、半分の高さの幅 γ/2π = {gam / 2 / pi:.3f} Hz（本文 {wd}）", round(gam / 2 / pi, 2) == wd and close(Sp(gam / 2), Sp(0) / 2) and close(abs(integ(lambda v: np.exp(-gam * v / 2) * np.exp(1j * 0.7 * v), 0, 80 / gam, 400000)) ** 2, Sp(0.7), 1e-5))
check("第5章 幅は4倍", close(0.64 / 0.16, 4))
G = lambda v: 2.0 ** (-v) if v >= 0 else 0.0
check("第5章 台車：1回押すと 4、2、1 m/s（質量 1 kg、力積 4 N·s）", [4 * G(v) for v in (0, 1, 2)] == [4, 2, 1] and 4 / 1 == 4)
check("第5章・図5.2 3回目の直後 1 + 2 + 4 = 7 m/s、1秒後 3.5 m/s、2回目の直後 6 m/s", 4 * (G(2) + G(1) + G(0)) == 7 and 4 * (G(3) + G(2) + G(1)) == 3.5 and 4 * (G(1) + G(0)) == 6)
check("第5章 速さに比例する抵抗なら、速さは同じ時間ごとに半分（m v' = −b v、b/m = ln 2）", sp.simplify(sp.diff(2 ** (-t), t) + sp.log(2) * 2 ** (-t)) == 0)
same = 4 * sum(0.5**n for n in range(200))
alt = 4 * sum((-0.5) ** n for n in range(200))
check(f"第5章 同じ向きに押し続けると 8 m/s（2倍）、向きを変えると {alt:.3f} m/s（約 2.7、約 0.67倍）", close(same, 8) and round(alt, 1) == 2.7 and round(alt / 4, 2) == 0.67)
v = 0.0
for n in range(200):
    v = v / 2 + 4 * (-1) ** n
check("第5章 1秒ごとの向きを変える押し方を、1回ずつ追っても、押した直後の速さは 8/3 m/s", close(abs(v), 8 / 3))
b, m0 = math.log(2), 1.0
check("第5章 応答関数はインパルス応答の変換：台車で 1/(b − iωm)", all(close(integ(lambda q: np.exp(-b * q) * np.exp(1j * om * q), 0, 60, 600000), 1 / (b - 1j * om * m0), 1e-6) for om in (0, 1.0, 5.0)))
chv = 1 / (b - 1j)
check("第5章 応答関数の大きさが振れ幅の倍率、向きが遅れ：台車を cos t の力で押したとき、v = Re[χ e^{−it}] が v' + b v = cos t を満たす", all(close((-1j * chv * cmath.exp(-1j * q)).real + b * (chv * cmath.exp(-1j * q)).real, math.cos(q)) for q in (0.0, 0.7, 2.1)) and cmath.phase(chv) > 0)
w0, gam = 50.0, 1.0
w1 = math.sqrt(w0**2 - gam**2 / 4)
chi = lambda om: 1 / (w0**2 - om**2 - 1j * gam * om)
check("第5章 振動子（m = 1）でも：減衰振動 G の変換が、応答関数と同じ", all(close(integ(lambda q: np.exp(-gam * q / 2) * np.sin(w1 * q) / w1 * np.exp(1j * om * q), 0, 60, 2000000), chi(om), 1e-7) for om in (45.0, 50.0, 52.0)))
oms = np.linspace(48, 52, 400001)
P2 = np.abs(chi(oms)) ** 2
half = oms[P2 >= P2.max() / 2]
check(f"第5章 倍率の2乗の山の、半分の高さの幅は γ（γ = 1 で {half[-1] - half[0]:.4f}）", abs(half[-1] - half[0] - gam) < 1e-3)

for width, spectrum in [(2, 0.5), (0.5, 2)]:
    check(f"図3.2 幅 {width} の山と分布の寸法線", width*spectrum == 1 and
          math.isclose(math.exp(-width**2*spectrum**2/2), math.exp(-0.5)))
for ratio, limit in [(sp.Rational(1, 2), 8), (sp.Rational(-1, 2), sp.Rational(8, 3))]:
    check(f"第5章 押した直後の速さ {limit}", 4/(1-ratio) == limit)

print("すべて OK" if ok_all else "NG があります")
