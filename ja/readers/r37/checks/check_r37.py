#!/usr/bin/env python3
"""読み物 第37巻「相転移」の検算。本文の式と数値、図の曲線のもとの式と図に書いた数、配置の絵のデータを確かめる。
図の式は readers/r37/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r37/checks/check_r37.py   （各行が OK なら合格）"""
import itertools
import math
import pathlib
import random
import re
from math import cosh, exp, log, sinh, sqrt, tanh

import numpy as np
import sympy as sp

HERE = pathlib.Path(__file__).resolve().parent.parent
V37 = HERE.parent.parent / "volumes" / "v37"
FIGS = (HERE / "figs.typ").read_text()
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(a, b, tol):
    return abs(a - b) <= tol * abs(b)


def rows(text, name):
    m = re.search(rf"#let {name} = \((.*?)\n\)", text, re.S)
    return re.findall(r'"([01]+)"', m[1])


kB, NA, R = 1.380649e-23, 6.02214e23, 8.314
mu = 9.27e-24

# ── はじめに・おわりに ─────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\([^\n]*,\s*(\d)\)\n", FIGS))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5])

# ── 第1章 ─────────────────────────────────────────
check("コップ1杯（200 cm³）の空気の分子は 10²¹ 個以上", 200 / 24600 * NA > 1e21)
a_, b_ = 0.137, 3.87e-5
att = a_ / (R * 300)
v = R * 300 / 1.013e5
check("窒素：押し返し +39 cm³、引き合い −55 cm³、差し引き −16 cm³（1 mol あたり、300 K）", round(b_ * 1e6) == 39 and round(att * 1e6) == 55 and round((b_ - att) * 1e6) == -16)
check("300 K、1気圧の 1 mol は約 24600 cm³、16/24600 ≈ 0.0007（0.07%。くわしくは 0.066%）", rel(v * 1e6, 24600, 0.002) and round(16 / 24600, 4) == 0.0007 and round((att - b_) / v * 100, 2) == 0.07)
check("定数 b は分子の体積の4倍（2π d³/3 ÷ π d³/6）、入れない球は8倍", abs((2 / 3) / (1 / 6) - 4) < 1e-12 and abs((4 / 3) / (1 / 6) - 8) < 1e-12)
TB = a_ / (R * b_)
check(f"見積もりの定数のボイル温度 a/(Rb) = {TB:.0f} K（426 K）。本物の約 327 K のほうが 300 K に近い", round(TB) == 426 and abs(327 - 300) < abs(TB - 300))
check("補正の符号：a/(Rb) より低い温度で負、高い温度で正（温度とともに増える）", b_ - a_ / (R * 300) < 0 < b_ - a_ / (R * 500))
n, B2 = sp.symbols("n B2")
check("組の数は n を2倍にすると4倍", sp.simplify((2 * n) ** 2 / n**2) == 4)
dE = 2 * mu * 1.0
check("1 T：2μB = 1.85×10⁻²³ J、1 K の k_BT = 1.38×10⁻²³ J、比 1.34", rel(dE, 1.85e-23, 0.003) and rel(kB, 1.38e-23, 0.001) and round(dE / kB, 2) == 1.34)
r1, r300 = exp(dE / kB), exp(dE / (kB * 300))
check("e^1.34 ≈ 3.8、10個なら約8個と2個（79% と 21%）", round(r1, 1) == 3.8 and round(exp(1.34), 1) == 3.8 and round(10 * r1 / (1 + r1)) == 8 and round(r1 / (1 + r1), 2) == 0.79)
check("300 K：比は 0.0045、e^0.0045 ≈ 1.0045、1000個で 501 と 499", round(dE / kB / 300, 4) == 0.0045 and round(r300, 4) == 1.0045 and round(1000 * r300 / (1 + r300)) == 501)
check("そろった割合：1 K で 0.59（= tanh 0.67、(3.8−1)/(3.8+1) も 0.58〜0.59）、300 K で 0.002", round(tanh(mu / kB), 2) == 0.59 and abs(2.8 / 4.8 - 0.585) < 0.002 and round(tanh(mu / kB / 300), 3) == 0.002)
x = sp.symbols("x", positive=True)
check("(e^{2x} − 1)/(e^{2x} + 1) = tanh x", sp.simplify(((sp.exp(2 * x) - 1) / (sp.exp(2 * x) + 1) - sp.tanh(x)).rewrite(sp.exp)) == 0)
check("tanh x は小さい x で x、大きい x で 1", sp.limit(sp.tanh(x) / x, x, 0) == 1 and sp.limit(sp.tanh(x), x, sp.oo) == 1)
check("図1.2：点の横の位置 300 K で 0.0022、1 K で 0.671", round(mu / kB / 300, 4) == 0.0022 and round(mu / kB, 3) == 0.671)
check("鉄の 1043 K = 770 ℃", round(1043 - 273.15) == 770)
u = lambda r: 4 * (r**-12 - r**-6)  # noqa: E731
rmin = min((u(0.9 + k * 1e-4), 0.9 + k * 1e-4) for k in range(10000))
check("図1.1：u(r) は r = σ で0、2^(1/6)σ で最小 −ε、近いと正、遠いと0に近い。描き始め 0.9565 で 2 以下", abs(u(1)) < 1e-12 and rel(rmin[1], 2 ** (1 / 6), 1e-3) and rel(rmin[0], -1, 1e-6) and u(0.95) > 0 and abs(u(2.95)) < 0.01 and u(0.9565) < 2.05)
check("図1.1 右：間隔 0.95σ は押し返し、1.25σ は引き合い（u の傾きの符号）、2.6σ の力は 1.25σ の5% より弱い",
      (u(0.951) - u(0.949)) < 0 < (u(1.251) - u(1.249)) and (u(2.601) - u(2.599)) < 0.05 * (u(1.251) - u(1.249)))

# ── 第2章 ─────────────────────────────────────────
Edip = 1e-7 * mu**2 / (0.25e-9) ** 3
check("隣の磁気モーメントの磁場：k_B で割って約 0.04 K、鉄の 1043 K には2万倍以上足りない", round(Edip / kB, 2) == 0.04 and 1043 / (Edip / kB) > 2e4)


def Echain(s):
    return -sum(s[i] * s[i + 1] for i in range(len(s) - 1))


up = [1] * 12
half = [1] * 5 + [-1] * 7
check("列：何個ひっくり返しても損は 2J、境の置き場所は N − 1 通り", all(Echain([1] * k + [-1] * (12 - k)) - Echain(up) == 2 for k in range(1, 12)) and Echain(half) - Echain(up) == 2)
check("k_BT = J/2：ln 10 ≈ 2.3 で割り引き 1.15J、差し引き +0.85J", round(log(10), 1) == 2.3 and round(0.5 * log(10), 2) == 1.15 and round(2 - 0.5 * log(10), 2) == 0.85)
check("k_BT = J/2：ln 1000 ≈ 6.9 で割り引き 3.45J、差し引き −1.45J", round(log(1000), 1) == 6.9 and round(0.5 * log(1000), 2) == 3.45 and round(2 - 0.5 * log(1000), 2) == -1.45)
gaps = [exp(2 * a) + 1 for a in (0.5, 1, 2)]
check("図2.3：境の間隔の平均 e^(2J/k_BT) + 1 は 3.7、8.4、56", [round(gaps[0], 1), round(gaps[1], 1), round(gaps[2])] == [3.7, 8.4, 56])


def chain(a, seed, N=120):
    """図2.3 の鎖：組ごとに独立に、確率 1/(e^(2J/k_BT) + 1) で境を入れる（a = J/k_BT）"""
    rnd = random.Random(seed)
    p = 1 / (exp(2 * a) + 1)
    s, out = 1, [1]
    for _ in range(N - 1):
        if rnd.random() < p:
            s = -s
        out.append(s)
    return "".join("1" if q > 0 else "0" for q in out)


ch = rows(FIGS, "chain23")
check("図2.3：鎖のデータが chain()（種 58、60、36）と同じ", ch == [chain(0.5, 58), chain(1, 60), chain(2, 36)])
nb = [sum(c[i] != c[i + 1] for i in range(119)) for c in ch]
check(f"図2.3：境の数 {nb} は、平均の値 119/間隔（32、14.2、2.1）を丸めたもの", nb == [round(119 / g) for g in gaps] == [32, 14, 2])
# 開いた鎖を全部数えて、離れた向きの相関が tanh(J/k_BT)^r になることを確かめる
K = 1.0
num = {1: 0.0, 2: 0.0, 5: 0.0}
Z = 0.0
for s in itertools.product((1, -1), repeat=9):
    w = exp(-K * Echain(s))
    Z += w
    for r in num:
        num[r] += w * s[1] * s[1 + r]
check("列の相関は tanh(J/k_BT)^r（9個の鎖を全部数えて一致）", all(abs(num[r] / Z - tanh(K) ** r) < 1e-12 for r in num))
check("k_BT = J：隣 0.76、2つ先 0.58、10個先 0.066", round(tanh(1), 2) == 0.76 and round(tanh(1) ** 2, 2) == 0.58 and round(0.76 * 0.76, 2) == 0.58 and round(tanh(1) ** 10, 3) == 0.066)
check("面：k_BT = J、L = 20 で損 40J、割り引き 22J、差し引き +18J。L = 100 で +90J", round(20 * log(3)) == 22 and round(40 - 20 * log(3)) == 18 and round(200 - 100 * log(3)) == 90 and round(log(3), 1) == 1.1)
check("置き場所の分 ln N は、N = 10²³ でも 53 ほどで、L = 100 の +90J に届かない", log(1e23) < 53.1 < 90)
check("小さな島（L = 4）は、N = 1000 個ほどで差し引きが負になる（少しはできる）", 8 - 4 * log(3) - log(1000) < 0)
check("見積もりの境目 2/ln 3 ≈ 1.8、近似なしの値 2/ln(1 + √2) ≈ 2.27", round(2 / log(3), 1) == 1.8 and round(2 / log(1 + sqrt(2)), 2) == 2.27)
isl = {(i, j) for i in range(2, 6) for j in range(1, 4)} | {(6, 2)}
Lisl = sum((i + dx, j + dy) not in isl for i, j in isl for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)))
check("図2.2：下向きの島の境の長さは L = 16", Lisl == 16)
s3, s10, s6 = ((V37 / f"sec{k}.typ").read_text() for k in ("03", "10", "06"))
check("図2.4：3つの配置が本編 図3.1 と同じ", all(rows(FIGS, f"snap{q}") == rows(s3, f"snap{q}") and len(rows(FIGS, f"snap{q}")) == 32 for q in "ABC"))
mA, mB, mC = (np.mean([[2 * int(ch_) - 1 for ch_ in r] for r in rows(FIGS, f"snap{q}")]) for q in "ABC")
check(f"図2.4：平均の向きは 3.5J で {mC:.2f}、2.3J で {mB:.2f}、1.8J で {mA:.2f}（冷やすほどそろう）", abs(mC) < 0.15 < abs(mB) < 0.9 < abs(mA))

# ── 第3章 ─────────────────────────────────────────


def iterate(k, m, cnt):
    out = [m]
    for _ in range(cnt):
        out.append(tanh(k * out[-1]))
    return out


it = iterate(2, 0.10, 60)
check("m = tanh 2m：0.10 → 0.20、0.38、0.64、0.85、0.94、…、0.96", [round(q, 2) for q in it[:6]] == [0.10, 0.20, 0.38, 0.64, 0.85, 0.94] or [round(q, 3) for q in it[1:6]] == [0.197, 0.375, 0.635, 0.854, 0.937])
check("その行き先は 0.9575（0.96）で、m = tanh 2m を満たす", round(it[-1], 2) == 0.96 and abs(it[-1] - 0.9575) < 1e-4 and abs(it[-1] - tanh(2 * it[-1])) < 1e-12)
check("m = tanh(m/2)：0.10 → 0.050 → 0.025", [round(q, 3) for q in iterate(0.5, 0.10, 2)[1:]] == [0.050, 0.025])
check("m = tanh(m/2)：0.80 → 0.38 → 0.19 → 0.09 → …→ 0", [round(q, 2) for q in iterate(0.5, 0.80, 3)[1:]] == [0.38, 0.19, 0.09] and iterate(0.5, 0.80, 60)[-1] < 1e-9)
check("−0.10 から始めると −0.20、−0.38、…、−0.96（tanh は奇関数）", all(abs(p + q) < 1e-15 for p, q in zip(iterate(2, -0.10, 60), it)))
check("1まわりの倍率：tanh(km)/m → k（m → 0）。k = zJ/(k_BT) = 1 が T_c、k = 2 は T_c/2、k = 1/2 は 2T_c", sp.limit(sp.tanh(3 * x) / x, x, 0) == 3)
check("隣が2つの鎖で 2J、正方格子で 4J（近似なしの 2.27J より高い）", 2 * 1 == 2 and 4 * 1 == 4 > 2.27)
S = lambda q: -q * log(q) - (1 - q) * log(1 - q)  # noqa: E731
F = lambda m, tau: -0.5 * m * m - tau * (S((1 + m) / 2) - log(2))  # noqa: E731
grid = [k / 10000 for k in range(-9600, 9601)]
low = min(grid, key=lambda m: F(abs(m), 0.8))
m08 = iterate(1 / 0.8, 0.5, 400)[-1]
check(f"図3.3：0.8T_c の谷は ±0.7104（自己無撞着方程式の解 {m08:.4f}）、m = 0 は山、左右の深さは同じ", abs(abs(low) - 0.7104) < 2e-3 and abs(m08 - 0.7104) < 1e-4 and F(0.05, 0.8) < 0 and abs(F(0.71, 0.8) - F(-0.71, 0.8)) < 1e-15)
check("図3.3：1.2T_c の谷は m = 0 だけ", all(F(m, 1.2) > 0 for m in grid if abs(m) > 1e-3))
for nm in ("ts6", "ts12"):
    g = lambda t: re.search(rf"#let {nm} = \((.*?)\)", t)[1]  # noqa: E731
    check(f"図3.4：{nm} が本編 図6.2 と同じ", g(FIGS) == g(s6))
t6 = [float(q) for q in re.search(r"#let ts6 = \((.*?)\)", FIGS)[1].split(",")]
t12 = [float(q) for q in re.search(r"#let ts12 = \((.*?)\)", FIGS)[1].split(",")]
check("図3.4：36個は何度も符号が変わり、144個は一度も変わらない", sum(a * b < 0 for a, b in zip(t6, t6[1:])) >= 10 and min(t12) > 0)
check("境の値段 2JL²、k_BT = 2.25J：1辺4個で e^14.2 ≈ 1.5×10⁶（150万回、1.5×10⁻⁶ s は100万分の2秒より短い）", rel(exp(32 / 2.25), 1.5e6, 0.02) and exp(32 / 2.25) * 1e-12 < 2e-6)
check("1辺10個（1000個）で約 4×10²⁶ s、宇宙の年齢 4×10¹⁷ s の10億倍", rel(exp(200 / 2.25) * 1e-12, 4e26, 0.03) and rel(exp(200 / 2.25) * 1e-12 / 4.35e17, 1e9, 0.15) and 10**3 == 1000)
check("立方格子の T_c は 4.51J（およそ 4.5J）で、2.25J はその半分。平均場近似なら zJ = 6J", round(4.51, 1) == 4.5 and 4.5 / 2 == 2.25 and 6 * 1 == 6 > 4.51)

# ── 第4章 ─────────────────────────────────────────
m, a4, b4 = sp.symbols("m a b", real=True)
f1 = -sp.Rational(3, 5) * m**2 + m**4
check("組み立て：f = −0.6m² + m⁴ の傾きは −1.2m + 4m³、0でない解は m² = 0.30、m ≈ ±0.55", sp.diff(f1, m) == 4 * m**3 - sp.Rational(6, 5) * m and round(sqrt(1.2 / 4), 2) == 0.55 and abs(1.2 / 4 - 0.30) < 1e-12)
check("m = 0 は山（2階の微分が負）、m² = 0.30 は谷（正）", sp.diff(f1, m, 2).subs(m, 0) < 0 < sp.diff(f1, m, 2).subs(m, sp.sqrt(sp.Rational(3, 10))))
check("係数を4分の1（−0.15）にすると m² = 0.075、m ≈ 0.27（ちょうど半分）", abs(0.30 / 4 - 0.075) < 1e-12 and round(sqrt(0.075), 2) == 0.27 and abs(sqrt(0.075) / sqrt(0.30) - 0.5) < 1e-12)
check("図4.1：谷の深さ −0.09（点の位置）、右の曲線は m² ∝ T_c − T", f1.subs(m, sp.sqrt(sp.Rational(3, 10))) == -sp.Rational(9, 100))
check("対称性：m → −m で m²・m⁴・m⁶ の式は変わらない", sp.expand(f1.subs(m, -m) - f1) == 0)
T, Tc, a0 = sp.symbols("T T_c a_0", positive=True)
fmin = -(a0 * (T - Tc)) ** 2 / (4 * b4)
check("2次転移：谷の底の自由エネルギーの1階の微分は T_c で0（エントロピーは続く）、2階の微分はとぶ（熱容量がとぶ）", sp.diff(fmin, T).subs(T, Tc) == 0 and sp.simplify(sp.diff(fmin, T, 2) + a0**2 / (2 * b4)) == 0)
f2 = lambda q, m_: q * m_**2 - m_**4 + m_**6  # noqa: E731
check("f = 0.25m² − m⁴ + m⁶：m² = 0.5 で 0.125 − 0.25 + 0.125 = 0、m ≈ 0.71", abs(f2(0.25, sqrt(0.5))) < 1e-12 and 0.25 * 0.5 == 0.125 and 0.5**2 == 0.25 and 0.5**3 == 0.125 and round(sqrt(0.5), 2) == 0.71)
side = lambda q: sqrt((1 + sqrt(1 - 3 * q)) / 3)  # noqa: E731
check("図4.2：離れた谷の高さは、係数 0.30 で正、0.25 で0、0.15 で負", f2(0.30, side(0.30)) > 0 and abs(f2(0.25, side(0.25))) < 1e-12 and f2(0.15, side(0.15)) < 0)
check("図4.2：0.30 でも離れた谷はある（b² > 3ag）、まん中の谷は 0.15 でも残る（係数が正）", 1 > 3 * 0.30 and 0.15 > 0 and f2(0.15, 0.05) > 0)
check("図4.2 右：乗りかわる温度で m は √0.5 から0へとぶ", abs(side(0.25) - sqrt(0.5)) < 1e-12)
check("水の密度の比：1気圧、373 K の水蒸気 0.018/(RT/P) と水 958 kg/m³ で約1600倍", rel(958 / (0.598), 1600, 0.01) and rel(0.018 * 1.013e5 / (R * 373), 0.598, 0.03))
check("臨界点：647 K は 374 ℃、22.06 MPa はおよそ 220 気圧", round(647.1 - 273.15) == 374 and abs(22.06e6 / 1.01325e5 - 220) < 5)

check("水 1 mol、100 ℃・1気圧：G が等しいとき、F は P(v_気 − v_液) ≈ 3.05 kJ ちがう（圧力が決まっているときの縦軸は G）", rel(1.01325e5 * (0.018 / 0.598 - 0.018 / 958), 3050, 0.01))

# ── 第5章 ─────────────────────────────────────────
check("遠さ4分の1で半分、100分の1で10分の1（1/2 乗）", 4**0.5 == 2 and 100**0.5 == 10)
ar = {float(p): float(q) for p, q in re.findall(r"\((0\.\d+), ([\d.]+)\)", re.search(r"#let ar51 = \((.*?)\)\n", FIGS)[1])}
v9 = (V37 / "sec09.typ").read_text()
check("図5.1：アルゴンの6点が本編 図9.2 と同じ", all(f"({p}, {q})" in v9 for p, q in ((0.005, 0.552), (0.01, 0.706), (0.02, 0.906), (0.05, 1.26), (0.1, 1.613), (0.2, 2.046))) and ar == {0.005: 0.552, 0.01: 0.706, 0.02: 0.906, 0.05: 1.26, 0.1: 1.613, 0.2: 2.046})
check("アルゴン：遠さ 10% → 1% で 2.3分の1（1/2 乗なら √10 = 3.2分の1）、臨界温度 151 K", round(ar[0.1] / ar[0.01], 1) == 2.3 and round(sqrt(10), 1) == 3.2 and round(150.687) == 151)
sl = np.polyfit([log(q) for q in ar], [log(q) for q in ar.values()], 1)[0]
check(f"アルゴンの点の並びの傾き {sl:.3f} ≈ 0.36、立体のイジング模型の 0.326 のほうが 1/2 より近い", round(sl, 2) == 0.36 and abs(sl - 0.326) < abs(sl - 0.5))
check("100倍近づくと：1/2 で10分の1、0.326 で4.5分の1、1/8 で1.8分の1", round(100**0.326, 1) == 4.5 and round(100**0.125, 1) == 1.8)
check("スケーリング関係 α + 2β + γ = 2：谷の図 0 + 1 + 1、面 0 + 1/4 + 7/4", 0 + 2 * 0.5 + 1 == 2 and 0 + 2 / 8 + 7 / 4 == 2)
check("面のイジング模型の β = 1/8：ヤンの式で −t = 10⁻⁴ と 10⁻⁶ のあいだの傾き",
      abs(log(((1 - sinh(2 / (2.0 / log(1 + sqrt(2)) * (1 - 1e-4))) ** -4) ** 0.125) / ((1 - sinh(2 / (2.0 / log(1 + sqrt(2)) * (1 - 1e-6))) ** -4) ** 0.125)) / log(100) - 0.125) < 1e-3)
check("1/e ≈ 0.37、列の相関長 −1/ln tanh 1 ≈ 3.7（1つ進むごとに 0.76 倍）", round(exp(-1), 2) == 0.37 and round(-1 / log(tanh(1)), 1) == 3.7)
xi = [1 / (-log(tanh(1 / q)) - 2 / q) for q in (3.0, 2.5, 2.35)]
check(f"図5.2：面の相関長（近似なし）は {xi[0]:.2f}、{xi[1]:.2f}、{xi[2]:.1f} で 2.1、6.0、16（棒の長さ 16.3）", round(xi[0], 1) == 2.1 and round(xi[1], 1) == 6.0 and round(xi[2]) == 16 and abs(xi[2] - 16.3) < 0.1)
tot = 1 + 2 * sum(tanh(1) ** r for r in range(1, 400))
check("列の足し算 1 + 2(0.76 + 0.58 + …) = 7.4（= e²）", round(tot, 1) == 7.4 and abs(tot - exp(2)) < 1e-9)
check("図5.2：3つの配置が本編 図10.1 と同じ（48×48）", all(rows(FIGS, f"snap{q}") == rows(s10, f"snap{q}") and len(rows(FIGS, f"snap{q}")) == 48 for q in "DEF"))
Tsq, Ttri = 2 / log(1 + sqrt(2)), 4 / log(3)
check("T_c：正方格子 2.27J、三角格子 4/ln 3 = 3.64J。2.35J と 3.7706J は、どちらも T_c の 1.036 倍（3.6% 上）", round(Tsq, 2) == 2.27 and round(Ttri, 2) == 3.64 and round(2.35 / Tsq, 3) == 1.036 and round(3.7706 / Ttri, 3) == 1.036)


def tri_g1(temp):
    """三角格子の、近似なしの自由エネルギー（2重積分）を J/k_BT で微分した、隣どうしの相関"""
    def lnz(k):
        w = (np.arange(400) + 0.5) * 2 * np.pi / 400
        p, q = np.meshgrid(w, w)
        c, s_ = cosh(2 * k), sinh(2 * k)
        return log(2) + 0.5 * np.mean(np.log(c**3 + s_**3 - s_ * (np.cos(p) + np.cos(q) + np.cos(p + q))))
    k, h = 1 / temp, 1e-4
    return (lnz(k + h) - lnz(k - h)) / (2 * h) / 3


check(f"三角格子：隣どうしの相関は T_c で 2/3、3.7706J で {tri_g1(3.7706):.4f}（tri_r37.c の平均 0.5863 と合う）", abs(tri_g1(Ttri) - 2 / 3) < 2e-3 and abs(tri_g1(3.7706) - 0.5863) < 5e-4)
sT = [[2 * int(q) - 1 for q in r] for r in rows(FIGS, "snapT")]
pr = []
for i, r in enumerate(sT):
    for j in range(48):
        if j < 47:
            pr.append(r[j] * r[j + 1])
        if i + 1 < len(sT):
            for jj in ((j - 1, j) if i % 2 == 0 else (j, j + 1)):   # 半個ずれた次の行の、左下と右下
                if 0 <= jj < 48:
                    pr.append(r[j] * sT[i + 1][jj])
check(f"図5.3：三角格子の配置（55行×48列）の、隣どうしの積の平均 {np.mean(pr):.2f} は 0.59 に近い（並べ方の向きが合っている）", len(sT) == 55 and all(len(r) == 48 for r in sT) and abs(np.mean(pr) - 0.587) < 0.08)
check("図5.3：55行 × 0.866 = 47.6 で、48 の高さの枠をほぼうめる", 47 < 55 * sqrt(3) / 2 < 48)
check("鉄の組（3成分）の β は 0.369（およそ 0.37）で、本編 第10節の表と同じ", "[0.369]" in s10 and round(0.369, 2) == 0.37)

neighbors = re.search(r"let near = (.*)", FIGS)[1]
spins = [int(s) for s in re.findall(r"\(-?\d+, -?\d+, (-?1)\)", neighbors)]
check("図3.1 正方格子の4近傍が上3本、下1本なら和は2。平均0.5を4つ足しても2",
      sorted(spins) == [-1, 1, 1, 1] and sum(spins) == 4 * 0.5 == 2)

print("すべて OK" if ok_all else "NG があります")
raise SystemExit(0 if ok_all else 1)
