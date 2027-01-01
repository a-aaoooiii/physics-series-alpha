#!/usr/bin/env python3
"""読み物 第35巻「統計力学Ⅰ」の検算。本文の式と数値、図の曲線のもとの式と図に書いた数を、本文とは独立に確かめる。
図の式は readers/r35/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r35/checks/check_r35.py   （各行が OK なら合格）"""
import itertools
import math
import pathlib
import random
import re
import sys
from fractions import Fraction as Fr
from math import comb, exp, factorial, lgamma, log, log10, pi, sqrt

import sympy as sp

HERE = pathlib.Path(__file__).resolve().parent.parent
FIGS = (HERE / "figs.typ").read_text()
TXT = {p.stem: p.read_text() for p in HERE.glob("*.typ")}
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(a, b, tol=0.01):
    return abs(float(a) - float(b)) <= tol * abs(float(b))


def says(ch, *words):
    return all(w in TXT[ch] for w in words)


kB, NA, h = 1.380649e-23, 6.02214076e23, 6.62607015e-34
R = kB * NA

# ── はじめに・おわりに ─────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", FIGS))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])
prev = HERE.parent / "r34" / "outro.typ"
if prev.exists():
    qs = [re.sub(r"\s", "", q) for q in re.findall(r"^\s*- (.+)$", prev.read_text(), re.M)]
    me = re.sub(r"\s", "", TXT["intro"])
    check("前の巻の「次の巻へ」の2つの問いを、同じ文で受け取っている", len(qs) == 2 and all(q in me for q in qs))

# ── 第1章 ─────────────────────────────────────────
states = list(itertools.product("LR", repeat=4))
byn = [sum(1 for s in states if s.count("L") == n) for n in range(5)]
check("第1章 4個の左右の並び方は16通り、左の数ごとに 1、4、6、4、1", len(states) == 16 and byn == [1, 4, 6, 4, 1])
cols = re.findall(r"^  \((\d), \((.*)\)\),$", FIGS, re.M)
okcols = True
for n, body in cols:
    pairs = re.findall(r'\("([A-D]*)", "([A-D]*)"\)', body)
    want = {("".join(c), "".join(x for x in "ABCD" if x not in c)) for c in itertools.combinations("ABCD", int(n))}
    okcols &= set(pairs) == want and len(pairs) == comb(4, int(n))
check("図1.1 5つの列の札は、4個の分子の16通りを1回ずつ", len(cols) == 5 and okcols)
check("第1章 W(n) = N!/(n!(N − n)!)。4個から2個は 24 ÷ (2 × 2) = 6", factorial(4) == 24 and all(factorial(N) // (factorial(n) * factorial(N - n)) == comb(N, n) for N in range(8) for n in range(N + 1)) and 24 // 4 == 6)
check("第1章 2個ずつ 6/16 = 38%、全部が左 1/16 = 6%、比は6倍", round(100 * 6 / 16) == 38 and round(100 / 16) == 6 and byn[2] == 6 * byn[4])
p100 = Fr(sum(comb(100, j) for j in range(40, 61)), 2**100)
p1e4 = Fr(sum(comb(10000, j) for j in range(4900, 5101)), 2**10000)
check("第1章 100個で左が 40〜60 個は 96%", round(float(p100) * 100) == 96)
check(f"第1章 1万個で左が 49〜51% は、およそ 95%（{float(p1e4):.4f}）", 0.945 <= float(p1e4) < 0.96)
check("第1章 幅（標準偏差 ÷ N）は 1/(2√N)：100個 5%、1万個 0.5%、100倍で 1/10", 1 / (2 * sqrt(100)) == 0.05 and 1 / (2 * sqrt(10000)) == 0.005)
for N in (4, 100):
    var = sum(Fr(comb(N, n), 2**N) * (Fr(n, N) - Fr(1, 2)) ** 2 for n in range(N + 1))
    check(f"第1章 N = {N} の割合の分散は 1/(4N)", var == Fr(1, 4 * N))
check("第1章 1 cm³ の空気 2.5×10¹⁹ 個（298 K・1 気圧）で、幅は100億分の1", rel(101325 * 1e-6 / (kB * 298), 2.5e19, 0.02) and rel(1 / (2 * sqrt(2.5e19)), 1e-10, 0.01))
check("第1章 分子の速さは1秒に数百メートル（空気、300 K で約 510 m/s）", 300 < sqrt(3 * kB * 300 / (28.97e-3 / NA)) < 900)
check("第1章 1/2¹⁰⁰ ≈ 8×10⁻³¹、1秒に1兆回 × 4×10¹⁷ 秒で平均 0.3 回", rel(2.0**-100, 8e-31, 0.02) and rel(1e12 * 4e17 * 2.0**-100, 0.3, 0.06))
check("第1章 宇宙の年齢 138 億年 ≈ 4×10¹⁷ 秒", rel(13.8e9 * 3.156e7, 4e17, 0.1))


def ratios(N, kmax):
    out, r = [1.0], 1.0
    for k in range(kmax):
        n = N // 2 + k
        r = r * (N - n) / (n + 1)
        out.append(r)
    return out


for N, km in ((4, 2), (100, 50), (10000, 250)):
    rs = ratios(N, km)
    check(f"図1.2 N = {N}：棒の高さは W(N/2 + k)/W(N/2)", all(abs(rs[k] - float(Fr(comb(N, N // 2 + k), comb(N, N // 2)))) < 1e-9 for k in (0, 1, km // 2, km)))
check("図1.2 1万個の山は、描いた範囲（±2.5%）の端でほぼ0", ratios(10000, 250)[-1] < 1e-5)
# 単振動：相空間の輪から求めた位置の分布 = 時間の平均
A = 1.0
inner = (2 / pi) * math.asin(0.5)
n = 200000
cnt = sum(1 for i in range(n) if abs(math.sin(2 * pi * (i + 0.5) / n)) < 0.5)
check("第1章 単振動：輪の面積から |x| < A/2 の確率 1/3、時間の割合も 1/3", rel(inner, 1 / 3, 1e-9) and rel(cnt / n, 1 / 3, 1e-4))

# ── 第2章 ─────────────────────────────────────────
area = 2 * 1e-2 * sqrt(2 * 6.6e-26 * 2.0e-21)
check("第2章 アルゴン原子（1 cm、2.0×10⁻²¹ J）の長方形 3.2×10⁻²⁵ J·s、ます目は約5億個", rel(area, 3.2e-25, 0.02) and rel(area / 6.63e-34, 5e8, 0.03))
check("第2章 2.0×10⁻²¹ J は、室温の原子が1つの向きに持つ平均の運動エネルギー (1/2)k_B T くらい", rel(0.5 * kB * 293, 2.0e-21, 0.02))
check("第2章 アルゴン原子の質量 6.6×10⁻²⁶ kg", rel(39.948e-3 / NA, 6.6e-26, 0.01))
check("第2章 h = 6.63×10⁻³⁴ J·s（プランク定数）", rel(h, 6.63e-34, 0.001))
m, L, E = sp.symbols("m L E", positive=True)
check("図2.1 長方形の高さの端 √(2mE)：p²/(2m) = E", sp.simplify(sp.sqrt(2 * m * E) ** 2 / (2 * m) - E) == 0)
q0, a, p0, b, sh = 0.5, 1.5, 0.45, 1.1, 3.6
quad = [(q0 + sh * p, p) if i == 0 else (q0 + a + sh * p, p) for p, i in ((p0, 0), (p0, 1), (p0 + b, 1), (p0 + b, 0))]
sarea = abs(sum(quad[i][0] * quad[(i + 1) % 4][1] - quad[(i + 1) % 4][0] * quad[i][1] for i in range(4))) / 2
check("図2.2 平行四辺形の面積は、もとの長方形と同じ", rel(sarea, a * b, 1e-12))
q, p, t, c = sp.symbols("q p t c", positive=True)
v = sp.Symbol("v", real=True)
U, F = sp.Function("U"), sp.Function("F")
H = p**2 / (2 * m) + U(q)
check("第2章 リウヴィル：∂(∂H/∂p)/∂q + ∂(−∂H/∂q)/∂p = 0", sp.simplify(sp.diff(sp.diff(H, p), q) - sp.diff(sp.diff(H, q), p)) == 0)
Hr = sp.sqrt(m**2 * c**4 + p**2 * c**2) + U(q)
check("第2章 光の速さに近い粒子でも、位置と運動量の広さは変わらない", sp.simplify(sp.diff(sp.diff(Hr, p), q) - sp.diff(sp.diff(Hr, q), p)) == 0)
gam = sp.Symbol("gamma", positive=True)
check("第2章 条件が要るわけ：運動量に比例する抵抗（−γp）があると、広さは変わる（発散が −γ）", sp.diff(p / m, q) + sp.diff(-gam * p, p) == -gam)
div_v = sp.diff(F(q) / m * (1 - v**2 / c**2) ** sp.Rational(3, 2), v)
check("第2章 速度の軸では：ゆっくりなら dv/dt = F/m で広さは不変、光の速さに近いと変わる（発散が0でない）", sp.diff(F(q) / m, v) == 0 and sp.simplify(div_v) != 0 and sp.limit(div_v.subs(v, c / 2), c, sp.oo) == 0)
check("第2章 体積2倍で 2¹⁰ = 1024（およそ1000倍）、エネルギー2倍で √2 の30乗 = 2¹⁵ = 32768（およそ3.3万倍）", 2**10 == 1024 and rel(sqrt(2) ** 30, 2**15, 1e-9) and rel(2**15, 3.3e4, 0.01))
x_ = 1.5e20 * log10(1.01)
check(f"第2章 10²⁰ 個でエネルギー 1% 増：10^({x_:.3g}) 倍で、10^(6×10¹⁷) をこえ、0が 60 京個以上", x_ > 6e17 and 60e16 == 6e17)

# ── 第3章 ─────────────────────────────────────────
check("第3章 16 × 8 = 128、2⁴・2³・2⁷、肩の数 4 + 3 = 7", 16 * 8 == 128 == 2**7 and 2**4 == 16 and 2**3 == 8 and 4 + 3 == 7)
WA, WB = sp.symbols("W_A W_B", positive=True)
check("第3章 ln(W_A W_B) = ln W_A + ln W_B、ln 1 = 0、同じ系を2つで W² と 2S", sp.expand_log(sp.log(WA * WB)) == sp.log(WA) + sp.log(WB) and sp.log(1) == 0 and sp.expand_log(sp.log(WA**2)) == 2 * sp.log(WA))
check("第3章 k_B = 1.38×10⁻²³ J/K、N_A = 6.02×10²³、R = 8.31 J/(mol·K)", rel(kB, 1.38e-23, 0.001) and rel(NA, 6.02e23, 0.001) and rel(R, 8.31, 0.001))
check("第3章 ln 2 = 0.693、R ln 2 = 5.8 J/K", rel(log(2), 0.693, 0.001) and rel(R * log(2), 5.8, 0.01))
check("第3章 熱から：等温で体積2倍、∫P dV / T = R ln 2（1 mol）", rel(sum(R / (1 + (i + 0.5) / 1e5) / 1e5 for i in range(100000)), R * log(2), 1e-6))
check("第3章 10²⁰ 個：2^(−10²⁰) は小数点のあとに0が 3×10¹⁹ 個", rel(1e20 * log10(2), 3e19, 0.01))


def run(N, steps, seed):
    r = random.Random(seed)
    left = [True] * N
    out = [N]
    for _ in range(steps):
        for i in range(N):
            if r.random() < 0.2:
                left[i] = r.random() < 0.5
        out.append(sum(left))
    return out


data = {nm: [int(x) for x in re.search(rf"#let {nm} = \(([^)]*)\)", FIGS)[1].split(",")] for nm in ("run4", "run100", "run10k")}
check("図3.3 3本の線は、種1の乱数で作り直したものと同じ（200回）", data["run4"] == run(4, 200, 1) and data["run100"] == run(100, 200, 1) and data["run10k"] == run(10000, 200, 1))
r4 = data["run4"]
back = sum(1 for i in range(1, 201) if r4[i] == 4 and r4[i - 1] != 4)
check(f"図3.3 4個は、はじめのあとも全部が左にもどる（{back} 回）", back >= 3)
check(f"図3.3 100個は 40 回目から {min(data['run100'][40:])}〜{max(data['run100'][40:])} 個、1万個は 48〜51.1% の中", max(data["run100"][40:]) < 70 and min(data["run100"][40:]) > 30 and all(0.479 < v_ / 10000 < 0.512 for v_ in data["run10k"][40:]))

# ── 第4章 ─────────────────────────────────────────


def share(N, Q):
    return sum(1 for s in itertools.product(range(Q + 1), repeat=N) if sum(s) == Q)


c2 = [share(3, Q) for Q in range(8)]
check("第4章 3個で 0〜7 粒を分ける並び方 1、3、6、10、15、21、28、36（全部数えて）", c2 == [1, 3, 6, 10, 15, 21, 28, 36] and all(c2[Q] == (Q + 2) * (Q + 1) // 2 for Q in range(8)))
check("第4章 28 × 3 = 84、21 × 6 = 126、15 × 10 = 150", (c2[6] * c2[1], c2[5] * c2[2], c2[4] * c2[3]) == (84, 126, 150))
bars = [c2[7 - r] * c2[r] for r in range(8)]
check("図4.1 棒は 36、84、126、150、150、126、84、36（合計 792 = 6個で7粒）", bars == [36, 84, 126, 150, 150, 126, 84, 36] and sum(bars) == comb(12, 5) == 792)
check("第4章 元の分け方（6粒と1粒）に出会う割合 84/792 は1割ほど（「よくあります」）", 0.1 < 84 / 792 < 0.11)
check("第4章 1粒移すと：右は 3→6 で2倍、左は 28→21 で 3/4、かけて 1.5 = 126/84", Fr(6, 3) == 2 and Fr(21, 28) == Fr(3, 4) and Fr(6, 3) * Fr(21, 28) == Fr(3, 2) == Fr(126, 84))
check("第4章 4粒と3粒から：左 15→10、右 10→15 で、かけてちょうど1", Fr(10, 15) * Fr(15, 10) == 1)
Th, Tc = 400, 300
dS = 1 / Tc - 1 / Th
check("第4章 400 K から 300 K へ 1 J：+0.0008 J/K、状態数は 10^(2.6×10¹⁹) 倍", rel(dS, 0.0008, 0.05) and rel(dS / (kB * log(10)), 2.6e19, 0.01))
Ts, Tl, dE = sp.symbols("T1 T2 dE", positive=True)
check("第4章 −dE/T熱 + dE/T冷 = (1/T冷 − 1/T熱) dE", sp.simplify(-dE / Ts + dE / Tl - (1 / Tl - 1 / Ts) * dE) == 0)
gain, loss = log(1.5) - log(1), log(3) - log(2.5)
check("図4.2 S = ln E：E = 1 の傾き1、E = 3 の傾き 1/3。幅 0.5 で増える分 0.405 > 減る分 0.182", rel(gain, 0.405, 0.002) and rel(loss, 0.182, 0.003) and gain > loss)
al, N_, k_, T_ = sp.symbols("alpha N k T", positive=True)
Ea = sp.solve(sp.Eq(1 / T_, sp.diff(al * N_ * k_ * sp.log(E), E)), E)[0]
check("第4章 状態数 ∝ E^(αN) なら E = αN k_B T：単振動（α = 1）は k_B T、単原子の気体（α = 3/2）は (3/2)k_B T", sp.simplify(Ea - al * N_ * k_ * T_) == 0)
osc = lambda cells: (1 / cells) / (exp(1 / cells) - 1)  # noqa: E731  段の高さ hν、ます目の数 k_B T/hν
check("第4章 ばねの粒子の平均（いちばん下の段を0とする）が k_B T になるのは、ます目がたくさん入るとき（100個で 99.5%、1個なら 58%）", rel(osc(100), 0.995, 0.001) and rel(osc(1), 0.58, 0.01))
# 単振動1つ：E 以下の相空間の広さは 2πE/ω（E に比例）→ N 個で E^N
check("第4章 単振動2個：∫(2π/hω)²(E − E₁)dE₁ ∝ E²（N 個で E^N）", sp.integrate(E - q, (q, 0, E)) == E**2 / 2)

# ── 第5章 ─────────────────────────────────────────
check("第5章 みかん：0.9³ = 0.73、皮 27%", rel(0.9**3, 0.73, 0.002) and round(100 * (1 - 0.9**3)) == 27)
check("第5章 30次元：中身 4%、皮 96%。300次元：ほぼ全部", round(100 * 0.9**30) == 4 and round(100 * (1 - 0.9**30)) == 96 and 1 - 0.9**300 > 0.9999999)
V, h_ = sp.symbols("V h", positive=True)
S = N_ * k_ * sp.log(V) + sp.Rational(3, 2) * N_ * k_ * sp.log(E)
check("第5章 S の E での傾き (3/2)N k_B/E → E = (3/2)N k_B T", sp.simplify(sp.solve(sp.Eq(1 / T_, sp.diff(S, E)), E)[0] - sp.Rational(3, 2) * N_ * k_ * T_) == 0)
check("第5章 S の V での傾き N k_B/V = P/T → PV = N k_B T", sp.simplify(sp.diff(S, V) - N_ * k_ / V) == 0)
check("第5章 1 mol、300 K、0.025 m³ で 1.0×10⁵ Pa（空気の圧力 1.013×10⁵ Pa と同じくらい）", rel(8.31 * 300 / 0.025, 1.0e5, 0.005) and rel(8.31 * 300 / 0.025, 101325, 0.03))
Nn = 10**6
lnOm = lgamma(1.5 * Nn + 1)
check("第5章 E 以下で数えても、E のあたり（幅1%）だけで数えても、対数はほとんど同じ（10⁶ 個で差は 10⁻⁴ 以下の割合）", abs(log(1 - 0.99 ** (1.5 * Nn))) / lnOm < 1e-4)
half = sp.simplify(sp.expand_log(S.subs(V, V / 2) - S, force=True))
check("第5章 居場所が半分：番号つきでは S が N k_B ln 2 減る（1 mol で 5.8 J/K）", sp.simplify(half + N_ * k_ * sp.log(2)) == 0 and rel(R * log(2), 5.8, 0.01))
lnE = lambda n_, e_: 1.5 * n_ * log(e_) - lgamma(1.5 * n_ + 1)  # noqa: E731  運動量の分の対数
check("第5章 仕切りでエネルギーと原子が半分ずつになっても、運動量の分の対数は変わらない（1個あたりの差は 10⁻⁵ 以下）", abs(2 * lnE(Nn / 2, Nn / 2) - lnE(Nn, Nn)) / Nn < 1e-5)
box = list(itertools.product(range(10), repeat=2))
diff_ = {tuple(sorted(s)) for s in box if s[0] != s[1]}
same_ = {s for s in box if s[0] == s[1]}
check("第5章 10部屋に2個：名札つき 100、÷2 で 50、別々 45 + 同じ 10 = 55", len(box) == 100 and len(diff_) == 45 and len(same_) == 10 and len(diff_) + len(same_) == 55)
M = 10**4
check("第5章 1万部屋なら、ずれは1万分の1", Fr(M * (M + 1), 2) / Fr(M * M, 2) - 1 == Fr(1, M))
check("第5章 ln N! ≈ N ln N − N（N = 10⁶ で 10⁻⁶ ほどの割合のずれ）", rel(lgamma(Nn + 1), Nn * log(Nn) - Nn, 1e-6))
Sst = lambda E_, V_, N__: N__ * k_ * (sp.log(V_ / N__ * (4 * sp.pi * m * E_ / (3 * N__ * h_**2)) ** sp.Rational(3, 2)) + sp.Rational(5, 2))  # noqa: E731
check("第5章 サッカー-テトロード：E、V、N を2倍にすると S も2倍（仕切りで変わらない）", sp.simplify(sp.expand_log(Sst(2 * E, 2 * V, 2 * N_) - 2 * Sst(E, V, N_), force=True)) == 0)
check("第5章 N! で割っても、温度と圧力の傾きは同じ", sp.simplify(sp.diff(Sst(E, V, N_), V) - N_ * k_ / V) == 0 and sp.simplify(sp.diff(Sst(E, V, N_), E) - sp.Rational(3, 2) * N_ * k_ / E) == 0)
check("第5章 式⑩：E = (3/2)N k_B T を入れると 4πmE/(3Nh²) = 2πm k_B T/h²", sp.simplify((4 * sp.pi * m * E / (3 * N_ * h_**2)).subs(E, sp.Rational(3, 2) * N_ * k_ * T_) - 2 * sp.pi * m * k_ * T_ / h_**2) == 0)
# 球の体積の公式から S を作り直す（N = 10⁶、アルゴン）
mA, T0, P0 = 39.948e-3 / NA, 298.0, 1.0e5
v1 = kB * T0 / P0
E0, V0 = 1.5 * Nn * kB * T0, Nn * v1
lnW = Nn * log(V0) - 3 * Nn * log(h) + 1.5 * Nn * log(2 * pi * mA * E0) - lgamma(1.5 * Nn + 1) - lgamma(Nn + 1)
cells = v1 * (2 * pi * mA * kB * T0 / h**2) ** 1.5
check("第5章 球の体積と N! から直接作った S/(N k_B) が、式⑩と同じ（10⁶ 個で 5桁）", rel(lnW / Nn, log(cells) + 2.5, 3e-5))
check(f"第5章 アルゴン 298 K・1.0×10⁵ Pa：ます目は1個あたり約1千万（{cells:.3g}）、対数 16.1、+2.5 で 18.6、S = 155 J/(mol·K)", rel(cells, 1e7, 0.02) and round(log(cells), 1) == 16.1 and round(log(cells) + 2.5, 1) == 18.6 and round(R * (log(cells) + 2.5)) == 155)
check("第5章 h を2倍にすると S は 3R ln 2 = 17 J/(mol·K) も変わる（合わなくなる）", rel(3 * R * log(2), 17.3, 0.01))
check("第5章 混合：N 個ずつで 2N k_B ln 2（それぞれ体積2倍）", rel(2 * R * log(2), 11.5, 0.01))

# ── 第6章 ─────────────────────────────────────────
up = lambda t_: 1 / (exp(1 / t_) + 1)  # noqa: E731
check("第6章 絶対零度は −273.15 ℃（およそ −273 ℃）", round(-273.15) == -273)
check("第6章 4個の要素：0、ε、…、4ε で 1、4、6、4、1 通り", [comb(4, j) for j in range(5)] == [1, 4, 6, 4, 1])
check("第6章 上に1個 → 2個で 4 → 6 通り、1.5 倍", Fr(6, 4) == Fr(3, 2))
check("第6章 もう1個上げると (N − n)/(n + 1) 倍 ≈ (N − n)/n（N = 10⁶、n = 2×10⁵ で 10⁻⁵ の割合）", Fr(comb(10, 4), comb(10, 3)) == Fr(7, 4) and rel((10**6 - 2 * 10**5) / (2 * 10**5 + 1), (10**6 - 2 * 10**5) / (2 * 10**5), 1e-5))
nn, eps = sp.symbols("n epsilon", positive=True)
fr = sp.symbols("x", positive=True)
check("第6章 ln((1 − x)/x) = ε/(k_B T) を解くと x = 1/(e^(ε/k_B T) + 1)", sp.simplify(sp.log((1 - fr) / fr).subs(fr, 1 / (sp.exp(eps / (k_ * T_)) + 1)) - eps / (k_ * T_)).equals(0))
check("第6章 k_B T が ε の半分 12%、同じ 27%、10倍 48%、100倍でも 50% 未満", round(100 * up(0.5)) == 12 and round(100 * up(1)) == 27 and round(100 * up(10)) == 48 and up(100) < 0.5 and up(1e6) < 0.5)
check("図6.2 右端の点（k_B T = 5ε）は 45%", round(100 * up(5)) == 45)
x0 = up(0.5)
check("第6章 ひっくり返す：12% → 88%、並び方の数は同じ、k_B T は ε/2 → −ε/2", round(100 * (1 - x0)) == 88 and comb(100, 12) == comb(100, 88) and rel(1 / log(x0 / (1 - x0)), -0.5, 1e-9))
s = lambda x: -x * log(x) - (1 - x) * log(1 - x)  # noqa: E731
check("図6.1 山は左右で同じ形、頂上は 1/2、傾き ln((1 − x)/x) は x = 0.2 で正、0.8 で負", rel(s(0.2), s(0.8), 1e-12) and s(0.5) > s(0.49) and log(0.8 / 0.2) > 0 > log(0.2 / 0.8))
check("第6章 負の温度（−T）から正の温度へ dE が移ると、dS = (1/T₂ + 1/T₁) dE > 0（どんな T₂ > 0 でも）", all(1 / T2 - 1 / T1 > 0 for T1 in (-0.1, -300, -1e6) for T2 in (0.1, 300, 1e9)))
x63 = lambda T: 1 / (exp(300 / T) + 1)  # noqa: E731
check("図6.3 ε/k_B = 300 K：+300 K は 27%、−300 K は 73%、±∞ は 50%", round(100 * x63(300)) == 27 and round(100 * x63(-300)) == 73 and rel(x63(1e9), 0.5, 1e-6) and rel(x63(-1e9), 0.5, 1e-6))
xs = [0.01, 0.2, 0.4, 0.5, 0.6, 0.8, 0.99]
inv = [log((1 - x) / x) for x in xs]
check("第6章 1/T は、上の割合が増えるとなめらかに下がり、0を通って負になる", inv == sorted(inv, reverse=True) and inv[0] > 0 > inv[-1])
cap = [(t_ / 1000, (0.5 / (t_ / 1000)) ** 2 / math.cosh(0.5 / (t_ / 1000)) ** 2) for t_ in range(50, 5000)]
tm, cm = max(cap, key=lambda z: z[1])
check(f"第6章 2準位系の熱容量は途中に山（k_B T = {tm:.2f} ε）、冷たくても熱くても小さい", 0.4 < tm < 0.45 and cap[0][1] < 0.01 and cap[-1][1] < 0.02)

# ── 本文に、確かめた数が書いてあること（書き直しでずれないように） ─────────
check("本文の数：第1章", says("ch1", "38%", "96%", "95%", "2.5 times 10^(19)", "100億分の1", "8 times 10^(-31)", "0.3 回"))
check("本文の数：第2章", says("ch2", "3.2 times 10^(-25)", "6.63 times 10^(-34)", "およそ5億個", "2^(15)", "3.3万倍", "6 times 10^(17)", "60京個"))
check("本文の数：第3章", says("ch3", "16 times 8 = 128", "1.38 times 10^(-23)", "6.02 times 10^(23)", "8.31 J/(mol·K)", "5.8 J/K", "3 times 10^(19)", "5分の1"))
check("本文の数：第4章", says("ch4", "28 times 3 = 84", "21 times 6 = 126", "15 times 10 = 150", "4分の3", "1.5$ 倍", "0.0008 J/K", "2.6 times 10^(19)"))
check("本文の数：第5章", says("ch5", "27%", "96%", "1.0 times 10^5", "5.8 J/K", "45 通り", "55 通り", "1万分の1", "1000万個", "155 J/(mol·K)"))
check("本文の数：第6章", says("ch6", "12%", "27%", "48%", "88%", "300$~K"))

# 図5.2は E と V を基準値で、エントロピーの差を N k_B で割った座標。
en, vol = sp.symbols("en vol", positive=True)
surface = sp.Rational(3, 2) * sp.log(en) + sp.log(vol)
check("図5.2 体積一定とエネルギー一定の接線の傾き",
      [surface.diff(x).subs({en: 1, vol: 1}) for x in (en, vol)] == [sp.Rational(3, 2), 1])
check("第6章 4個の磁石の状態数は2個が上のとき最大",
      [comb(4, i) for i in range(5)] == [1, 4, 6, 4, 1]
      and says("ch6", "[並び方の数], [1], [4], [6], [4], [1]"))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
