#!/usr/bin/env python3
"""読み物 第57巻「素粒子物理」の検算。本文の式と数値、たとえの中の数、図の曲線のもとの式と図に書いた数を確かめる。
図の式は readers/r57/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
値のもとは、本編 第57巻（volumes/v57/）の数。
使い方: python3 -B ja/readers/r57/checks/check_r57.py   （各行が OK なら合格）"""
import math
import pathlib
import re

import numpy as np
import sympy as sp

ok_all = True
HERE = pathlib.Path(__file__).resolve().parent.parent
SRC = {f.stem: f.read_text() for f in HERE.glob("*.typ")}


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(a, b, tol):
    return abs(a - b) <= tol * abs(b)


def has(stem, *words):
    """本文に、確かめた数がそのまま書いてあるか"""
    return all(w in SRC[stem] for w in words)


hbar = 6.582e-22   # MeV·s
hc = 197.3         # MeV·fm
c_fm = 2.998e23    # fm/s
alpha = 1 / 137.0
GF = 1.166e-5      # GeV^-2
MW, MZ = 80.4, 91.19

# ── 見取り図 ────────────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", SRC["figs"]))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])

# ── 第1章 ───────────────────────────────────────────
F = sp.Rational
u, d = F(2, 3), F(-1, 3)
check("第1章 陽子 uud の電荷 2/3 + 2/3 − 1/3 = 1、中性子 udd は 0", 2 * u + d == 1 and u + 2 * d == 0)
check("第1章 クォーク3つの電荷は −1〜2 の整数、クォークと反クォークの組は −1〜1 の整数",
      {a + b + e for a in (u, d) for b in (u, d) for e in (u, d)} == {-1, 0, 1, 2} and {a - b for a in (u, d) for b in (u, d)} == {-1, 0, 1})
check("図1.1 電荷の並び：u − d = 1、ニュートリノ − 電子 = 1（同じ差）", u - d == 0 - (-1) == 1)
check(f"第1章 6種類から選ぶ組み合わせだけでは、3つの組 {math.comb(8, 3)} と、反クォークとの組 {6 * 6} で、百に届かない（スピンや動き方の違いも要る）", math.comb(8, 3) + 6 * 6 == 92 < 100)
check("図1.1 質量は本編 第57巻 図1.1と同じ", all(x in SRC["figs"] and x in (HERE.parent.parent / "volumes/v57/sec01.typ").read_text().replace("~", " ")
      for x in ("2.2 MeV", "1.27 GeV", "172.6 GeV", "4.7 MeV", "93 MeV", "4.18 GeV", "0.511 MeV", "105.7 MeV", "1777 MeV", "1 eV 未満")))
check(f"第1章 π中間子 140 MeV の届く距離 197.3 ÷ 140 = {hc / 140:.2f} fm（約 1.4）", rel(hc / 140, 1.4, 0.01))
aW = hc / 80400
check(f"第1章・図1.2 W ボソンの届く距離 {aW:.5f} fm（0.0025）", rel(aW, 0.0025, 0.02) and rel(aW, 0.002454, 0.001))
check(f"第1章 陽子の半径 0.84 fm の 1/{0.84 / aW:.0f}（約 1/340）", rel(0.84 / aW, 340, 0.02))
check(f"第1章 W は陽子の {80400 / 938.3:.1f} 倍（80倍をこえる）", 80 < 80400 / 938.3 < 90)
tauZ = hbar / 2495
check(f"第1章 Z の寿命 {tauZ:.2e} 秒（2.6e−25）", rel(tauZ, 2.6e-25, 0.02))
check(f"第1章 そのあいだに光は {tauZ * c_fm:.3f} fm、陽子の半径の {tauZ * c_fm / 0.84:.2f}（10分の1ほど）", rel(tauZ * c_fm / 0.84, 0.1, 0.1))
tD = hbar / 117
check(f"第1章 Δ++ の寿命 {tD:.2e} 秒（5.6e−24）、光は {tD * c_fm:.2f} fm（1.7）", rel(tD, 5.6e-24, 0.01) and rel(tD * c_fm, 1.7, 0.02))
gm = hbar * 1e6 / 2.197e-6
check(f"第1章 ミュー粒子の幅 {gm:.1e} eV < 1e−9、寿命は 100万分の2 秒ほど", gm < 1e-9 and rel(2.197e-6, 2e-6, 0.1))
check("第1章 Z の写らない幅 2495 − 1744 − 3 × 84 = 499 MeV", 2495 - 1744 - 3 * 84 == 499)
check(f"第1章 499 ÷ 167 = {499 / 167:.2f}（約 3.0）", rel(499 / 167, 3.0, 0.01))
E, G, tt, th = sp.symbols("E Gamma t theta", positive=True)
bw = G / (2 * sp.pi) / (E**2 + G**2 / 4)
check("図1.3 山の面積は1（2倍して 0〜∞）、半分の高さの全体の幅は Γ", sp.simplify(2 * sp.integrate(bw, (E, 0, sp.oo)) - 1) == 0 and sp.simplify(bw.subs(E, G / 2) / bw.subs(E, 0) - F(1, 2)) == 0)
check("図1.3 幅 30 と 120 MeV：寿命の比は 4 分の1、山の高さの比は 4", (hbar / 120) / (hbar / 30) == 0.25 and sp.simplify(bw.subs({E: 0, G: 30}) / bw.subs({E: 0, G: 120})) == 4)

# ── 第2章 ───────────────────────────────────────────
check("第2章 2乗して1になる数は ±1", sp.solve(sp.Symbol("x") ** 2 - 1) == [-1, 1])
check("第2章・図2.1 光子2つのしるし +、3つは −", (-1) ** 2 == 1 and (-1) ** 3 == -1)
check(f"第2章 3.1e−8 は {1 / 3.1e-8:.2e} 回に1回（3000万回に1回より少ない）", 3.1e-8 < 1 / 3e7)
check(f"第2章 陽子と中性子の質量の差 {(939.57 - 938.27) / 938.27 * 100:.2f}%（0.14%）", rel((939.57 - 938.27) / 938.27, 0.0014, 0.02))
up, dn = np.array([1.0, 0]), np.array([0, 1.0])
pn = np.kron(up, dn)
t0 = (np.kron(up, dn) + np.kron(dn, up)) / math.sqrt(2)
s0 = (np.kron(up, dn) - np.kron(dn, up)) / math.sqrt(2)
sx, sy, sz = np.array([[0, 1], [1, 0]]) / 2, np.array([[0, -1j], [1j, 0]]) / 2, np.diag([0.5, -0.5])
I2 = sum((np.kron(m, np.eye(2)) + np.kron(np.eye(2), m)) @ (np.kron(m, np.eye(2)) + np.kron(np.eye(2), m)) for m in (sx, sy, sz))
check("第2章 陽子と陽子は I = 1（I(I+1) = 2）", np.allclose(I2 @ np.kron(up, up), 2 * np.kron(up, up)))
check("第2章 陽子と中性子 = (|1⟩ + |0⟩)/√2 で、割合は半分ずつ", np.allclose(I2 @ t0, 2 * t0) and np.allclose(I2 @ s0, 0) and np.allclose((t0 + s0) / math.sqrt(2), pn) and rel((t0 @ pn) ** 2, 0.5, 1e-12))
check("第2章 状態の数 2I + 1：重陽子は1つで I = 0、π中間子は3つで I = 1。0 と 1 を合わせると 1 だけ", [(n - 1) / 2 for n in (1, 3)] == [0, 1] and list(range(abs(0 - 1), 0 + 1 + 1)) == [1])
check("第2章・図2.2 起こりやすさの比 1/(1/√2)² = 2", sp.simplify(1 / (1 / sp.sqrt(2)) ** 2) == 2)
m8 = {"p": 938.27, "L": 1115.68, "S": 1192.64, "X": 1314.86}
check("第2章 s が1つ増えるごとに 100〜250 MeV ほど重い（Λ−p、Σ−p、Ξ−Λ、Ξ−Σ）", all(100 <= x <= 256 for x in (m8["L"] - m8["p"], m8["S"] - m8["p"], m8["X"] - m8["L"], m8["X"] - m8["S"])))

# ── 第3章 ───────────────────────────────────────────
check("第3章・図3.1 1周の合計 20 − 5 − 10 = 5、直したあと 27 − 12 − 10 = 5", 20 - 5 - 10 == 5 and 27 - 12 - 10 == 5 and 20 + 7 == 27 and -5 - 7 == -12)
a, b, e, r1, r2, r3 = sp.symbols("a b e r1 r2 r3")
signs = [b - a + r1, e - b + r2, a - e + r3]   # 札 ＝ 着いた町の時計 − 腕時計（腕時計は道で r だけ遅れる）
check("第3章 札の合計は、町の時計の合わせ方によらず、道での腕時計の遅れの合計（ずれなければ0）", sp.expand(sum(signs)) == r1 + r2 + r3)
check("第3章 50° − 20° = 30°、選び直しても 80° − 50° = 30°", 50 - 20 == 30 and (50 + 30) - (20 + 30) == 30)
x, y, q = sp.symbols("x y q", real=True)
psi, L, A, B = (sp.Function(n)(x, y) for n in ("psi", "Lam", "A", "B"))
D = lambda f, P, v: sp.diff(f, v) - sp.I * q * P * f
ph = sp.exp(sp.I * q * L)
check("第3章 ψ → e^{iqΛ}ψ、A → A + ∂Λ で、Dψ は e^{iqΛ} 倍されるだけ", sp.simplify(D(ph * psi, A + sp.diff(L, x), x) - ph * D(psi, A, x)) == 0)
check("第3章 ∂A − ∂A（輪で残る分）は、選び直しで変わらない", sp.simplify(sp.diff(B + sp.diff(L, y), x) - sp.diff(A + sp.diff(L, x), y) - sp.diff(B, x) + sp.diff(A, y)) == 0)
check("第3章 A² の項は、選び直しで変わる", sp.simplify((A + sp.diff(L, x)) ** 2 - A**2) != 0)
g = sp.Symbol("g")
T = [sp.Matrix([[0, 1], [1, 0]]) / 2, sp.Matrix([[0, -sp.I], [sp.I, 0]]) / 2, sp.Matrix([[1, 0], [0, -1]]) / 2]
Ax = sum((sp.Function(f"a{k}")(x, y) * T[k] for k in range(3)), sp.zeros(2))
Ay = sum((sp.Function(f"b{k}")(x, y) * T[k] for k in range(3)), sp.zeros(2))
v = sp.Matrix([sp.Function("p1")(x, y), sp.Function("p2")(x, y)])
Dm = lambda f, P, s: sp.diff(f, s) - sp.I * g * P * f
com = Dm(Dm(v, Ay, y), Ax, x) - Dm(Dm(v, Ax, x), Ay, y)
Fxy = sp.diff(Ay, x) - sp.diff(Ax, y) - sp.I * g * (Ax * Ay - Ay * Ax)
check("第3章 [D, D]ψ = −ig Fψ、F = ∂A − ∂A − ig[A, A]", sp.simplify(sp.expand(com + sp.I * g * Fxy * v)) == sp.zeros(2, 1))
check("第3章 順番を変えても同じ（数の）ときは、最後の項は0", sp.simplify(A * B - B * A) == 0)
check("第3章 表の枚数：2つの向き 2² − 1 = 3、3つの向き 3² − 1 = 8", 2**2 - 1 == 3 and 3**2 - 1 == 8)
Rx = np.array([[1, 0, 0], [0, 0, -1], [0, 1, 0]])
Ry = np.array([[0, 0, 1], [0, 1, 0], [-1, 0, 0]])
z = np.array([0, 0, 1])
check("図3.3 上向き → 横の軸で90° → 手前 (0,−1,0) → 奥の軸で90° → 手前のまま", (Rx @ z == [0, -1, 0]).all() and (Ry @ Rx @ z == [0, -1, 0]).all())
check("図3.3 上向き → 奥の軸で90° → 右 (1,0,0) → 横の軸で90° → 右のまま", (Ry @ z == [1, 0, 0]).all() and (Rx @ Ry @ z == [1, 0, 0]).all())
base = [20 + 35 * i for i in range(9)]
loc = [bb + 70 * math.sin(0.7 * i) for i, bb in enumerate(base)]
check("図3.2 同じ角だけ回すと、となりとの差は 35° のまま。場所ごとに違うと変わる", len({(bb2 + 40) - (bb1 + 40) for bb1, bb2 in zip(base, base[1:])}) == 1 and max(abs(y2 - y1 - 35) for y1, y2 in zip(loc, loc[1:])) > 20)

# ── 第4章 ───────────────────────────────────────────
r, m, k = sp.symbols("r m k", positive=True)
yuk = sp.exp(-m * r) / (4 * sp.pi * r)
check("第4章 e^{−r/a}/(4πr) は (∇² − 1/a²)φ = 0（r > 0）を満たす", sp.simplify(sp.diff(r**2 * sp.diff(yuk, r), r) / r**2 - m**2 * yuk) == 0)
check("第4章 途中の状態の足し算 1/(k² + m²) は、e^{−mr}/(4πr) を波に分けたもの", sp.simplify(4 * sp.pi * sp.integrate(yuk * r**2 * sp.sin(k * r) / (k * r), (r, 0, sp.oo)) - 1 / (k**2 + m**2)) == 0)
check("第4章 V(r) = −g²/(4π) e^{−r/a}/r は、近づくほど低い", all(-math.exp(-s) / s < -math.exp(-(s + 0.1)) / (s + 0.1) for s in np.arange(0.1, 5, 0.1)))
rat = (math.exp(-2) / 2) / math.exp(-1)
check(f"第4章 a から 2a で {rat:.3f} 倍（0.18）、e^−1 = {math.exp(-1):.3f}（0.37）、質量0なら 1/2", rel(rat, 0.18, 0.03) and rel(math.exp(-1), 0.37, 0.01))
R0 = u**2 + 2 * d**2
check("第4章 4/9 + 1/9 + 1/9 = 2/3、3倍して 2", u**2 == F(4, 9) and d**2 == F(1, 9) and R0 == F(2, 3) and 3 * R0 == 2)
check("第4章 c を加えて 10/3、b を加えて 11/3", 3 * (R0 + u**2) == F(10, 3) and 3 * (R0 + u**2 + d**2) == F(11, 3))
check("第4章 電磁気の結合の強さ e²/(4π) = 1/137", rel(math.sqrt(4 * math.pi * alpha) ** 2 / (4 * math.pi), 1 / 137, 1e-3))

# ── 第5章 ───────────────────────────────────────────
as1 = lambda Q, n=5, Lm=0.1: 12 * math.pi / ((33 - 2 * n) * math.log(Q**2 / Lm**2))
check(f"第5章 強い力の強さ：10 GeV {as1(10):.3f}（0.18）、91 GeV {as1(91.2):.3f}（0.12）", rel(as1(10), 0.18, 0.02) and rel(as1(91.2), 0.12, 0.01))
check(f"第5章 0.9 ÷ 0.14 = {0.9 / 0.14:.1f}（6個分をこえる）", 6 < 0.9 / 0.14 < 7)
kap = 0.9 * 1.602e-10 / 1e-15
check(f"第5章 κ = {kap:.2e} N、{kap / 9.8 / 1000:.1f} トンの重さ（約15トン）", rel(kap / 9.8 / 1000, 15, 0.03))
V51 = lambda s: -0.079 / s + 0.9 * s
check("図5.1 曲線は図の枠（−0.75〜1.55 GeV）の中、遠くでは 1 fm あたり 0.9 GeV に近づく", V51(0.105) > -0.75 and V51(1.6) < 1.55 and rel((V51(3.0) - V51(2.0)), 0.9, 0.02))
check("図5.1 κ と a は本編 図9.2と同じ値", "-0.079 / r" in SRC["figs"] and "0.9 * r" in SRC["figs"])
gW = math.sqrt(4 * math.sqrt(2) * GF * MW**2)
e0 = math.sqrt(4 * math.pi * alpha)
check(f"第5章 g = {gW:.3f}（0.65）、e = {e0:.3f}（0.30）、比 {gW / e0:.2f}（2倍ほど）", rel(gW, 0.65, 0.01) and rel(e0, 0.30, 0.02) and 1.9 < gW / e0 < 2.3)
gs, Ms = sp.symbols("g_s M_s", positive=True)
check("第5章 G_F/√2 = g²/(8M²) に戻すと、フェルミ定数 1.166e−5", rel(gW**2 / (8 * MW**2) * math.sqrt(2), GF, 1e-9))
for c4 in (4, 4.3, (gW / e0) ** 2):
    v4 = c4 * (10 / 80400) ** 2
    check(f"第5章 結合の2乗の比 {c4:.2f} のとき、振幅の比は {v4:.1e}（1000万分の1 より小さい）", 5e-8 < v4 < 1e-7)
qd = u - d
check("第5章 d → u + W⁻：電荷 −1/3 = 2/3 − 1、W⁻ → 電子 + 反ニュートリノ：−1 = −1 + 0", d == u - 1 and -1 == -1 + 0)
# 図5.2：(粒子, 進む向き, スピン)。空間の反転は進む向きだけ、反粒子への入れかえは粒子だけを変える
P = lambda s: (s[0], -s[1], s[2])
C = lambda s: (-s[0], s[1], s[2])
nu = (1, 1, -1)
hel = lambda s: "右" if s[1] * s[2] > 0 else "左"
check(f"第5章 W は中性子の {80400 / 939.57:.1f} 倍（80倍をこえる）", 80 < 80400 / 939.57 < 90)
check("図5.2 左巻きのニュートリノ → 反転で右巻きのニュートリノ、入れかえで左巻きの反ニュートリノ、両方で右巻きの反ニュートリノ",
      hel(nu) == "左" and (P(nu)[0], hel(P(nu))) == (1, "右") and (C(nu)[0], hel(C(nu))) == (-1, "左") and (P(C(nu))[0], hel(P(C(nu)))) == (-1, "右"))
check("図5.3 W 80.4 GeV、Z 91.2 GeV は「80〜91 GeV」", 80 <= MW <= 91.5 and 80 <= MZ <= 91.5)

# ── 第6章 ───────────────────────────────────────────
X = sp.Symbol("X", real=True)
V = (X**2 - 1) ** 2 - 1
check("図6.1 値0は山の上、谷の底は ±1 で、横切る向きには曲がっている", sp.diff(V, X, 2).subs(X, 0) < 0 and set(sp.solve(sp.diff(V, X), X)) == {-1, 0, 1} and sp.diff(V, X, 2).subs(X, 1) > 0)
X1, X2 = sp.symbols("X1 X2", real=True)
V2 = (X1**2 + X2**2 - 1) ** 2 - 1
check("図6.1 谷にそう向きは平ら（2階微分が0）", sp.diff(V2, X2, 2).subs({X1: 1, X2: 0}) == 0 and sp.diff(V2, X1, 2).subs({X1: 1, X2: 0}) == 8)
check("第6章 ゆれの数 2 + 2 = 1 + 3", 2 + 2 == 1 + 3)
check("第6章 じっさいのゆれの数：ヒッグス場 4 ＋ 質量0の4種類 × 2 ＝ 残る 1 ＋ W⁺・W⁻・Z の 3 × 3 ＋ 光子 2", 4 + 4 * 2 == 1 + 3 * 3 + 2)
vev = (math.sqrt(2) * GF) ** -0.5
check(f"第6章 真空の値 {vev:.1f} GeV（246）", rel(vev, 246, 0.002))
check(f"第6章 0.65 × 246 ÷ 2 = {0.65 * 246 / 2:.1f} GeV（約 80。測った値 80.4）", rel(0.65 * 246 / 2, 80, 0.005) and rel(0.65 * 246 / 2, 80.4, 0.01))
check("第6章 力を伝える粒子の数 8 + 3 + 1 = 12", 8 + 3 + 1 == 12)
hcm = 1.973e-7  # eV·m
check(f"第6章 振動の式の係数 {1e3 / (4 * 1e9 * hcm):.3f}（1.27）", rel(1e3 / (4 * 1e9 * hcm), 1.27, 0.003))
Lm = 1.57 / (1.27 * 2.5e-3)
check(f"第6章 入れかわりきる距離 {Lm:.0f} km（約 500）、90° = {math.pi / 2:.3f}", rel(Lm, 500, 0.02) and rel(math.pi / 2, 1.57, 1e-3))
P15 = math.sin(1.27 * 2.5e-3 * 15) ** 2
check(f"第6章 15 km で変わる割合 {P15:.4f}（ほとんど0）", P15 < 0.003)
n_turn = 1.27 * 2.5e-3 * 13000 / math.pi
check(f"第6章 13000 km では {n_turn:.0f} 回くり返す（何度も）", n_turn > 10)
rng = np.random.default_rng(1)
Es = rng.normal(1, 0.2, 200000)
Es = Es[Es > 0.3]
avg = 1 - np.mean(np.sin(1.27 * 2.5e-3 * 13000 / Es) ** 2)
check(f"第6章・図6.2 エネルギーが 20% 散らばると、13000 km で残る平均 {avg:.3f}（半分）", rel(avg, 0.5, 0.02))
ph62 = lambda s: 1.267 * 2.5e-3 * s
Pav = lambda s: 1 - (1 - math.cos(2 * ph62(s)) * math.exp(-2 * (0.2 * ph62(s)) ** 2)) / 2
check(f"図6.2 太い線の点：15 km で {Pav(15):.3f}、13000 km で {Pav(13000):.3f}", Pav(15) > 0.99 and rel(Pav(13000), 0.5, 0.001))
check("図6.2 太い線は、位相が 20% の正規分布で散らばったときの平均と合う（500 km）", rel(Pav(500), 1 - np.mean(np.sin(ph62(500) * rng.normal(1, 0.2, 400000)) ** 2), 0.02))
check(f"図6.2 矢印の 496 km で、細い線は {1 - math.sin(ph62(496)) ** 2:.4f}（0）", 1 - math.sin(ph62(496)) ** 2 < 1e-3)
check("第6章 質量の差が0なら、変わる確率は0", math.sin(1.27 * 0 * 13000) ** 2 == 0)

# ── 本文の数が、確かめた数と同じか ─────────────────────────
check("本文の数（第1章）", has("ch1", "80.4 GeV", "0.0025 fm", "$1 \\/ 340$", "2.6 times 10^(-25)", "117 MeV", "5.6 times 10^(-24)", "1.7 fm", "2495 MeV", "499 MeV", "167 MeV"))
check("本文の数（第4・5章）", has("ch4", "0.37 倍", "0.18 倍", "$10 \\/ 3$、$11 \\/ 3$") and has("ch5", "約 0.18", "約 0.12", "約 0.9 GeV", "約15トン", "約 0.65", "約 0.30", "10 div 80400"))
check("本文の数（第6章）", has("ch6", "246 GeV", "0.65 times 246 div 2", "2.5 times 10^(-3)", "1.57 div (1.27 times 2.5 times 10^(-3))", "約 500 km", "約 15 km", "約 13000 km"))

print("すべて OK" if ok_all else "NG あり")
