#!/usr/bin/env python3
"""読み物 第36巻「統計力学Ⅱ」の検算。本文の式と数値、たとえの中の数値、図の曲線のもとの式と図に書いた数を、
本文とは独立に数値と SymPy で確かめる。図の式は readers/r36/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
定数は本編 第36巻と同じ値（k_B = 1.381e-23、R = 8.314、h = 6.626e-34、u = 1.661e-27、g = 9.8、窒素の分子 4.65e-26 kg）。
使い方: python3 -B ja/readers/r36/checks/check_r36.py   （各行が OK なら合格）"""
import itertools
import math
import pathlib
import re
from fractions import Fraction as Fr

import sympy as sp

kB, R, h, u, g, NA = 1.381e-23, 8.314, 6.626e-34, 1.661e-27, 9.8, 6.022e23
mN2 = 4.65e-26
HERE = pathlib.Path(__file__).resolve().parent.parent
FIGS = (HERE / "figs.typ").read_text()
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(a, b, rel=0.01):
    return abs(a - b) <= rel * abs(b)


# ── はじめに・おわりに ─────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", FIGS))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])

# ── 第1章 ─────────────────────────────────────────
ways = lambda n, e: math.comb(e + n - 1, n - 1)  # noqa: E731


def ways_brute(n, e):
    return sum(1 for s in itertools.product(range(e + 1), repeat=n) if sum(s) == e)


check("第1章 要素3個で粒 3・2・1・0 個の分け方は 10・6・3・1 通り（しらみつぶしでも同じ）", [ways(3, e) for e in (3, 2, 1, 0)] == [10, 6, 3, 1] == [ways_brute(3, e) for e in (3, 2, 1, 0)])
check("第1章 小さな相手の倍率 0.6、0.5、0.33", [Fr(6, 10), Fr(3, 6), Fr(1, 3)] == [Fr(ways(3, e - 1), ways(3, e)) for e in (3, 2, 1)])
r1000 = [ways(1000, 999 - k) / ways(1000, 1000 - k) for k in range(3)]
check(f"第1章 1000個で1000粒：1粒ごとの倍率 {[round(x, 4) for x in r1000]} は、どれも 0.500", all(f"{x:.3f}" == "0.500" for x in r1000))
check("第1章 1000個で4000粒：0.80 倍", near(ways(1000, 3999) / ways(1000, 4000), 0.80, 0.001))


def ways_ratio(n, e, k):  # figs.typ と同じ式
    r = 1.0
    for j in range(k):
        r *= (e - j) / (e - j + n - 1)
    return r


check("図1.2 棒の高さの式が、分け方の数の比と同じ", all(near(ways_ratio(n, e, k), ways(n, e - k) / ways(n, e), 1e-9) for n, e, K in ((3, 3, 3), (1000, 1000, 4)) for k in range(K + 1)))
check("図1.2 棒の数字 1, 0.60, 0.30, 0.10 と 1, 0.500, 0.250, 0.125, 0.062", [f"{ways_ratio(3, 3, k):.2f}" for k in range(4)] == ["1.00", "0.60", "0.30", "0.10"] and [f"{ways_ratio(1000, 1000, k):.3f}" for k in range(5)] == ["1.000", "0.500", "0.250", "0.125", "0.062"])
S, E, T, k_ = sp.symbols("S E T k_B", positive=True)
check("第1章 エントロピーが E/T 減ると、並び方の数 e^(S/k_B) は e^(−E/(k_BT)) 倍", sp.simplify(sp.exp((S - E / T) / k_) / sp.exp(S / k_) - sp.exp(-E / (k_ * T))) == 0)
check("第1章 k_BT ごとに 0.37 倍（1/e）、e は約 2.72、半分になるのは 0.69 k_BT", near(math.exp(-1), 0.37, 0.007) and near(math.e, 2.72, 0.001) and near(math.log(2), 0.69, 0.006))
z0 = kB * 250 / (mN2 * g)
check(f"第1章 250 K の窒素：k_BT/(mg) = {z0:.0f} m（約 7.6 km）、10 km で {math.exp(-1e4 / z0):.3f}（0.27 倍）、250 K は −23 ℃", near(z0, 7600, 0.005) and round(math.exp(-1e4 / z0), 2) == 0.27 and round(250 - 273.15) == -23)
isa = (1 - 0.0065 * 1e4 / 288.15) ** (9.80665 * 0.0289644 / (8.31446 * 0.0065) - 1)
check(f"第1章 本物の 10 km の濃さは地上の約3分の1（標準大気の式で {isa:.3f}）", near(isa, 1 / 3, 0.03))
check("第1章 天井 2.5 m まで：mgz/(k_BT) は 0.03% ほど（250 K で 0.033%、300 K で 0.027%）", all(2.5e-4 < mN2 * g * 2.5 / (kB * t) < 3.5e-4 for t in (250, 300)))
check("第1章 1 mg の砂粒：k_BT/(mg) は約 4e-16 m（300 K）で、原子の大きさ 1e-10 m よりけた違いに小さい", near(kB * 300 / (1e-6 * g), 4e-16, 0.06) and kB * 300 / (1e-6 * g) < 1e-10 / 1e5)
check("図1.3 点の高さは e^(−z/7.6) の分布の分位点で、柱（24 km）の中", all(0 <= -7.6 * math.log(1 - (i + .5) / 170 * (1 - math.exp(-24 / 7.6))) <= 24 for i in range(170)) and near(math.exp(-10 / 7.6), 0.27, 0.007))
st = [Fr(1, 2) ** sum(s) for s in itertools.product((0, 1), repeat=3)]
grp = [sum(Fr(1, 2) ** sum(s) for s in itertools.product((0, 1), repeat=3) if sum(s) == n) for n in range(4)]
check("第1章・図1.4 要素3個：重みは 1, 1/2×3, 1/4×3, 1/8、まとめると 1, 3/2, 3/4, 1/8 = 8:12:6:1", len(st) == 8 and grp == [1, Fr(3, 2), Fr(3, 4), Fr(1, 8)] and [x * 8 for x in grp] == [8, 12, 6, 1])
check("図1.4 割合 30%、44%、22%、4%", [round(100 * float(x / sum(grp))) for x in grp] == [30, 44, 22, 4])

# ── 第2章 ─────────────────────────────────────────
check("第2章 27/8 = (3/2)³、1個だけ上は 12/27 = 44%", sum(grp) == Fr(27, 8) == Fr(3, 2) ** 3 and grp[1] / sum(grp) == Fr(12, 27) and round(1200 / 27) == 44)
check("図2.1 (3/2)² = 1 + 1/2 + 1/2 + 1/4 = 9/4", Fr(3, 2) ** 2 == 1 + Fr(1, 2) + Fr(1, 2) + Fr(1, 4) == Fr(9, 4))
check("第2章 2^100 はおよそ 10^30", near(math.log10(2 ** 100), 30, 0.01))
check("第2章 要素1個の Z = 1 + e^(−ε/k_BT) は、冷たいと1、熱いと2 に近づく", near(1 + math.exp(-50), 1, 1e-6) and near(1 + math.exp(-1e-6), 2, 1e-5))
N = 90000
lnZ = N * math.log(1.5)
term = lambda n: math.lgamma(N + 1) - math.lgamma(n + 1) - math.lgamma(N - n + 1) - n * math.log(2)  # noqa: E731
check(f"第2章 9万個：ln Z = {lnZ:.1f}（36492）、3万個のところだけで {term(30000):.1f}（36486）、差は {100 * (lnZ - term(30000)) / lnZ:.3f}%（0.02%）", round(lnZ) == 36492 and round(term(30000)) == 36486 and round(100 * (lnZ - term(30000)) / lnZ, 2) == 0.02)
check("第2章 9万個でいちばん大きいのは、3万個が上のところ", max(range(29900, 30101), key=term) == 30000)
x = sp.symbols("x", positive=True)
S22 = 3 * sp.log(1 + 2 * x)
xs = sp.solve(sp.diff(S22 - sp.Rational(3, 2) * x, x), x)
check("図2.2 差 S/k_B − E/(k_BT) は E* = 1.5 で最大（傾きが等しい）", xs == [sp.Rational(3, 2)] and sp.diff(S22, x, 2).subs(x, xs[0]) < 0)
Es, Ss = sp.symbols("E_s S_s")
check("第2章 (S/k_B − E/(k_BT)) に −k_BT をかけると E − TS", sp.expand(-k_ * T * (Ss / k_ - Es / (k_ * T)) - (Es - T * Ss)) == 0)
V1 = R * 300 / 1.0e5
dF = R * 300 * math.log(1.01)
check(f"第2章 1 mol・300 K・24.9 L を 1% 広げる：F の減り {dF:.1f} J（24.8）、体積の増え 2.49e-4 m³、割ると {dF / 2.49e-4:.3g} Pa", round(dF, 1) == 24.8 and near(V1, 24.9e-3, 0.003) and near(dF / 2.49e-4, 1.0e5, 0.005))
V, N_ = sp.symbols("V N", positive=True)
check("第2章 P = −∂F/∂V = Nk_BT/V（F = −k_BT N ln V + V によらない部分）", sp.simplify(-sp.diff(-k_ * T * N_ * sp.log(V), V) - N_ * k_ * T / V) == 0)
check("第2章 体積2倍のエントロピーの差 = N k_B ln 2、1 mol で 5.8 J/K", sp.simplify(sp.expand_log(-sp.diff(-k_ * T * N_ * (sp.log(2 * V) - sp.log(V)), T), force=True) - N_ * k_ * sp.log(2)) == 0 and round(R * math.log(2), 1) == 5.8)

# ── 第3章 ─────────────────────────────────────────
check("第3章 1個の要素：上にいる確率 1/3、分散 1/3 × 2/3 = 2/9", Fr(1, 2) / Fr(3, 2) == Fr(1, 3) and Fr(1, 3) * Fr(2, 3) == Fr(2, 9))
for n, sd, pc in ((9, 1.4, 47), (900, 14, 4.7), (90000, 141, 0.47)):
    s = math.sqrt(n * 2 / 9)
    check(f"第3章・図3.1 {n} 個：{n // 3} ± {s:.4g} 個、{100 * s / (n / 3):.3g}%", near(s, sd, 0.012) and near(100 * s / (n / 3), pc, 0.005))
check("第3章 9個で、2個も5個も起こる（確率 0.23、0.10）", all(near(math.comb(9, k) * (1 / 3) ** k * (2 / 3) ** (9 - k), p, 0.02) for k, p in ((2, .234), (5, .1024))))
Ns, kT, cv = sp.symbols("N_s kT c", positive=True)
check("第3章 単原子の理想気体 C_V = (3/2)Nk_B から σ_E/⟨E⟩ = √(2/(3N))", sp.simplify(sp.sqrt(k_ * T**2 * sp.Rational(3, 2) * Ns * k_) / (sp.Rational(3, 2) * Ns * k_ * T) - sp.sqrt(2 / (3 * Ns))) == 0)
check("第3章 1 mol で1兆分の1ほど", near(math.sqrt(2 / (3 * NA)), 1e-12, 0.06))
b = sp.symbols("beta", positive=True)
eps = sp.symbols("epsilon", positive=True)
z2 = 1 + sp.exp(-b * eps)
varE = sp.simplify(sp.diff(sp.log(z2), b, 2))
CV = sp.simplify(sp.diff(-sp.diff(sp.log(z2), b), b) * (-k_ * b**2))
check("第3章 σ_E² = k_BT²C_V（2つの段の要素で、分散と熱容量を別々に計算）", all(abs(float(e.subs({b: 1.3, eps: .7, k_: 1.7}))) < 1e-12 for e in (varE - CV / (k_ * b**2), varE - eps**2 * sp.exp(-b * eps) / z2**2)))
r = math.log(2) / math.log(1 / 0.51)
check(f"第3章 重みを 0.50 から 0.51 にするのは、温度を {100 * (r - 1):.1f}% 上げること（3% ほど）", near(r - 1, 0.03, 0.03) and near(0.51 / 0.50 - 1, 0.02, 1e-9))
check(f"第3章 900 個：上にいる数は {900 * .51 / 1.51:.2f}（約304）、増えは約4個 = 200 × 0.02", round(900 * .51 / 1.51) == 304 and 900 * 2 / 9 == 200 and near(900 * .51 / 1.51 - 300, 200 * .02, 0.01))
check("図3.2 重みに e^(hx) がかかると、ガウスの山の平均は σ²h 動く（広い山 1.21、狭い山 0.20）", sp.simplify(-(x**2) / (2 * Ns**2) + kT * x - (-(x - Ns**2 * kT) ** 2 / (2 * Ns**2) + Ns**2 * kT**2 / 2)) == 0 and near(1.1**2, 1.21) and near(.45**2, .2025))
n24 = 1.0e5 * 1e-24 / (kB * 300)
check(f"第3章 1辺 10 nm の中の原子は {n24:.1f} 個（約24）、ゆらぎは平均の {100 * math.sqrt(2 / (3 * n24)):.0f}%（17%）", round(n24) == 24 and round(100 * math.sqrt(2 / (3 * n24))) == 17)


def lnfac(n):  # figs.typ の式（スターリングの公式）
    return sum(math.log(j) for j in range(1, n + 1)) if n < 60 else n * math.log(n) - n + .5 * math.log(2 * math.pi * n) + 1 / (12 * n)


check("図3.1 階乗の対数の近似は 1e-6 より正確で、描く範囲の外（900 個の 240〜360 の外）は山の 1% より低い", all(abs(lnfac(n) - math.lgamma(n + 1)) < 1e-6 for n in (60, 240, 600, 30000, 90000)) and all(math.exp((lambda k: math.lgamma(901) - math.lgamma(k + 1) - math.lgamma(901 - k) - k * math.log(2))(k) - (math.lgamma(901) - math.lgamma(301) - math.lgamma(601) - 300 * math.log(2))) < .01 for k in (240, 360)))

# ── 第4章 ─────────────────────────────────────────
check("第4章 鉛の原子はアルミニウムの 7.7 倍（8倍近く）の重さ", 7.5 < 207.2 / 26.98 < 8)
check("第4章 1 mol を 1 K 温める熱（本編 第6節の便覧の値）：Al 24.2、Pb 26.4、Cu 24.4、ダイヤモンド 6.1 J", [round(v, 1) for v in (24.20, 26.44, 24.44, 6.11)] == [24.2, 26.4, 24.4, 6.1])
check("第4章 3R = 24.9 J、ダイヤモンドは 3R の約4分の1", round(3 * R, 1) == 24.9 and near(6.11 / (3 * R), 0.25, 0.03))
check("第4章 4倍急な谷では、ずれが半分で同じエネルギー：4 × (1/2)² = 1", 4 * Fr(1, 2) ** 2 == 1)
a, y = sp.symbols("a y", positive=True)
yy = sp.symbols("yy", real=True)
avg = sp.integrate(a * yy**2 / 2 * sp.exp(-a * yy**2 / (2 * kT)), (yy, -sp.oo, sp.oo)) / sp.integrate(sp.exp(-a * yy**2 / (2 * kT)), (yy, -sp.oo, sp.oo))
check("第4章 ⟨ax²/2⟩ = k_BT/2（a によらない）", sp.simplify(avg - kT / 2) == 0)
check("第4章 項の数：固体 6項で 3k_BT、アルゴン 3項で 1.5R、2原子の分子 7項で 3.5R、5項で 2.5R", (6 / 2, 3 / 2, 7 / 2, 5 / 2) == (3, 1.5, 3.5, 2.5))
q41 = (0, 0.2299, 0.4728, 0.7479, 1.0968, 1.6906)
ncdf = lambda t: .5 * (1 + math.erf(t / math.sqrt(2)))  # noqa: E731
check("図4.1 点は標準正規分布を11等分した分位点。2つの谷で高さ（q²/2）が同じ", all(abs(ncdf(q) - (5 + i + .5) / 11) < 1e-4 for i, q in enumerate(q41)) and all(near(1 * (q * math.sqrt(1 / 2)) ** 2 + 1, 4 * (q * math.sqrt(1 / 8)) ** 2 + 1, 1e-12) for q in q41))
Cv = lambda t: (1 / t) ** 2 * math.exp(-1 / t) / (1 - math.exp(-1 / t)) ** 2  # noqa: E731
t3, t8 = 300 / 3.39e3, 800 / 3.39e3
check(f"第4章 窒素の振動（段 3390 K 分）：300 K で k_BT の {1 / t3:.1f} 倍、重み {math.exp(-1 / t3):.2e}（10万分の1）、800 K で {1 / t8:.2f} 倍", round(1 / t3, 1) == 11.3 and near(math.exp(-1 / t3), 1e-5, 0.25) and round(1 / t8, 1) == 4.2)
check(f"第4章 振動の分は 800 K で {Cv(t8):.3f}（0.27R）、合わせて {2.5 + Cv(t8):.3f}（2.77R。実測 2.78R）、300 K では {2.5 + Cv(t3):.3f}（2.50R）", round(Cv(t8), 2) == 0.27 and round(2.5 + Cv(t8), 2) == 2.77 and round(2.5 + Cv(t3), 2) == 2.50)
check(f"図4.3 段が低い点（k_BT = 2.5 段）で {Cv(2.5):.3f}、段が高い点（1/6 段）で {Cv(1 / 6):.3f}", Cv(2.5) > .98 and Cv(1 / 6) < .1)
be, ep = sp.symbols("b e", positive=True)
Zl = 1 / (1 - sp.exp(-be * ep))
Cl = sp.diff(-sp.diff(sp.log(Zl), be), be) * (-be**2)
check("図4.3 曲線の式 x²eˣ/(eˣ − 1)² は、段の間隔 ε の和 Z = 1/(1 − e^(−βε)) から出る", abs(float(Cl.subs({be: 1.7, ep: 1.3})) - Cv(1 / (1.7 * 1.3))) < 1e-12)

# ── 第5章 ─────────────────────────────────────────
vb = math.sqrt(8 * kB * 300 / (math.pi * mN2))
tail = lambda s: 1 - math.erf(s) + 2 / math.sqrt(math.pi) * s * math.exp(-s * s)  # noqa: E731
check(f"第5章・図5.1 300 K の窒素の平均の速さ {vb:.0f} m/s（476。音の速さ 353 m/s より速い）、2倍より速い分子 {100 * tail(4 / math.sqrt(math.pi)):.1f}%", round(vb) == 476 and vb > 353 and round(100 * tail(4 / math.sqrt(math.pi)), 1) == 1.7 and 2 * 476 == 952)
F51 = lambda v, t: 4 * math.pi * v * v * (mN2 / (2 * math.pi * kB * t)) ** 1.5 * math.exp(-mN2 * v * v / (2 * kB * t))  # noqa: E731
check("図5.1 曲線の面積は1（300 K、1000 K）", all(near(sum(F51(v + .5, t) for v in range(6000)), 1, 1e-4) for t in (300, 1000)))
nair = 1.013e5 / (kB * 300)
check(f"第5章 1 cm² の壁に1秒でぶつかる分子は {nair * vb / 4 * 1e-4:.1e} 個（3e23 ほど）", near(nair * vb / 4 * 1e-4, 3e23, 0.04))
check("第5章 圧力：2mv_x × (n/2)v_x = nmv_x²、3つの向きで割って nm⟨v²⟩/3 = nk_BT（⟨v²⟩ = 3k_BT/m）", sp.simplify(sp.Rational(1, 3) * N_ * a * 3 * kT / a - N_ * kT) == 0 and near(3 * kB * 300 / mN2, 517**2, 0.002))
sx = math.sqrt(kB * 300 / mN2)
push = nair * sum(2 * mN2 * w_ * w_ * math.exp(-w_ * w_ / (2 * sx * sx)) / (sx * math.sqrt(2 * math.pi)) for w_ in (i + .5 for i in range(4000)))
check(f"第5章 1 m² の壁が1秒に受け取る運動量を、速度の分布で足すと {push:.4g} で、n k_B T と同じ（約1気圧）", near(push, nair * kB * 300, 0.001))
sig = math.pi * (.37e-9) ** 2
ell = 1 / (math.sqrt(2) * nair * sig)
check(f"第5章 平均自由行程 {ell * 1e9:.1f} nm（67）、分子の約 {ell / .37e-9:.0f} 倍（180）、髪の毛 0.07 mm の1000分の1ほど、1秒に {vb / ell:.2e} 回（70億）", round(ell * 1e9) == 67 and near(ell / .37e-9, 180, 0.012) and near(ell, .07e-3 / 1000, 0.05) and near(vb / ell, 7e9, 0.015))
D = vb * ell / 3
check(f"第5章 空気の D = {D:.2e} m²/s：1 cm に {1e-4 / 2 / D:.1f} s（約5秒）、1 m に {1 / 2 / D / 3600:.1f} 時間（約13）、5 m に {25 / 2 / D / 86400:.1f} 日（2週間ほど）", round(1e-4 / 2 / D) == 5 and round(1 / 2 / D / 3600) == 13 and near(25 / 2 / D / 86400, 14, 0.04))
check("第5章 広がる距離の2乗が時間に比例：2倍で4倍、100倍で1万倍", 2**2 == 4 and 100**2 == 10**4)
nn, sg, mm, vv = sp.symbols("n sigma m v", positive=True)
eta = nn * mm * vv / (3 * sp.sqrt(2) * nn * sg)
check("第5章 粘性率 nm⟨v⟩ℓ/3 に n が残らない（半分の濃さで ℓ は2倍）", nn not in eta.free_symbols and sp.simplify((1 / (sp.sqrt(2) * nn / 2 * sg)) / (1 / (sp.sqrt(2) * nn * sg))) == 2)

lm = 1 / (sp.sqrt(2) * nn * sg)
check("第5章 濃さを半分にすると、拡散係数 vℓ/3 は2倍、粘性率 nmvℓ/3 と熱伝導率 ncvℓ/3 は変わらない", [sp.simplify((q_ * lm).subs(nn, nn / 2) / (q_ * lm)) for q_ in (vv / 3, nn * mm * vv / 3, nn * a * vv / 3)] == [2, 1, 1])


def coords(name):
    body = re.search(rf"#let {name} = \((.+)\)\n", FIGS)[1]
    return [(float(p), float(q)) for p, q in re.findall(r"\(([\d.]+), ([\d.]+)\)", body)]


pa, ma, pb, mb = coords("path-a"), coords("mol-a"), coords("path-b"), coords("mol-b")
mean = lambda p: sum(math.dist(s, t) for s, t in zip(p, p[1:])) / (len(p) - 1)  # noqa: E731
check(f"図5.3 相手の数は {len(ma)} 個と {len(mb)} 個（半分）、1歩の平均は {mean(pa):.2f} と {mean(pb):.2f}（2倍）", len(ma) == 2 * len(mb) and near(mean(pb) / mean(pa), 2, 0.04))
Dp = kB * 293 / (6 * math.pi * 1.0e-3 * .50e-6)
check(f"第5章 半径 0.50 μm の粒：1秒で {1e6 * math.sqrt(2 * Dp):.2f} μm、100秒で {1e6 * math.sqrt(200 * Dp):.1f} μm、1 cm に {1e-4 / 2 / Dp / 3.156e7:.1f} 年（4年近く）", round(1e6 * math.sqrt(2 * Dp), 2) == .93 and round(1e6 * math.sqrt(200 * Dp), 1) == 9.3 and 3.5 < 1e-4 / 2 / Dp / 3.156e7 < 4)
mg, bb, Dd, zz = sp.symbols("mg b D z", positive=True)
nz = sp.exp(-mg * zz / kT)
check("第5章 沈む流れ n·mg/b と −D dn/dz のつり合いから D = k_BT/b（mg は消える）", sp.simplify(sp.solve(-nz * mg / bb - Dd * sp.diff(nz, zz), Dd)[0] - kT / bb) == 0)
rows = [int(k) for _, k in re.findall(r"\((\d\.\d\d), (\d)\)", re.search(r"let rows = \((.+)\)\n", FIGS)[1])]
check(f"図5.4 粒の数は上へ行くほど少ない {rows}", rows == sorted(rows, reverse=True))

# ── 第6章 ─────────────────────────────────────────
lam = nair * (3e-9) ** 3
check(f"第6章 1 m³ に {nair:.3g} 個、1辺 3 nm の平均は {lam:.3f} 個（0.66）", near(nair, 2.45e25, 0.003) and round(lam, 2) == .66)
zq = (3e-9) ** 3 * (math.sqrt(2 * math.pi * mN2 * kB * 300) / h) ** 3
check(f"第6章 分子1個の状態 {zq:.2e}（390万通り分）、浴の重み 1/{zq / lam:.2e}（600万分の1）、かけると 0.66", near(zq, 3.9e6, 0.005) and near(zq / lam, 6e6, 0.015))
zrot = sum((2 * J + 1) * math.exp(-2.8625 * J * (J + 1) / 300) for J in range(100)) / 2  # 窒素の回転（回転定数 2.86 K 分。同じ原子2個なので2で割る）
check(f"第6章 回る動きを入れると、通り数は {zrot:.0f} 倍（約 50 倍）、重みは 1/{zq * zrot / lam:.1e} で、かけ算は {zq * zrot / (zq * zrot / lam):.2f} のまま", near(zrot, 50, 0.1))
w = [lam**k / math.factorial(k) for k in range(12)]
check(f"第6章 重み 1, 0.66, {w[2]:.2f}, {w[3]:.2f}（3個は6で割る）、全部足すと {sum(w):.2f}（1.94）", round(w[2], 2) == .22 and round(w[3], 2) == .05 and round(sum(w), 2) == 1.94)
check("第6章・図6.1 0個 52%、1個 34%、2個以上 14%", [round(100 * v / sum(w)) for v in (w[0], w[1], sum(w[2:]))] == [52, 34, 14])
sn = re.search(r"#let snaps = \((.+?)\n\)\n", FIGS, re.S)[1]
cnt = [sum(.4 < float(p) < 1.3 and .4 < float(q) < 1.3 for p, q in re.findall(r"\(([\d.]+), ([\d.]+)\)", ln)) for ln in sn.strip().splitlines()]
check(f"図6.1 4つの瞬間の、中の分子の数 {cnt}", cnt == [0, 1, 0, 2])
mu = kB * 300 * math.log(lam / zq)
check(f"第6章 μ = {mu / 1.602e-19:.2f} eV で負、濃くすると高くなる", mu < 0 and math.log(2 * lam / zq) > math.log(lam / zq))
th = lambda p: p / (1 + p)  # noqa: E731
check("第6章・図6.2 席の割合：P₀ で 1/2、9P₀ で 9割、99P₀ で 99%", (th(1), round(th(9), 12), round(th(99), 12)) == (.5, .9, .99))
P0 = lambda t, e0=.5 * 1.602e-19: kB * t * (2 * math.pi * mN2 * kB * t) ** 1.5 / h**3 * math.exp(-e0 / (kB * t))  # noqa: E731
check(f"第6章 温めると P₀ は大きくなる（本編の例題の模型で、300 K から 400 K で {P0(400) / P0(300):.0f} 倍）", P0(400) > P0(300))
N1 = nair * 1e-9
check(f"第6章 1辺 1 mm：平均 {N1:.3g} 個、ゆらぎ {math.sqrt(N1):.2e} 個（1億6000万）、平均の {1 / math.sqrt(N1):.1e}（1億分の1に届かない）", near(N1, 2.45e16, 0.003) and near(math.sqrt(N1), 1.6e8, 0.025) and 1 / math.sqrt(N1) < 1e-8)

walk = re.search(r"#let path52 = (.*)", FIGS)[1]
points = [(int(x), int(y)) for x, y in re.findall(r"\((\d+), (\d+)\)", walk)]
steps52 = [math.dist(a, b) for a, b in zip(points, points[1:])]
check("図5.2 8歩の道のり536 nmと直線距離268 nm",
      steps52 == [1.0] * 8 and sum(steps52) * 67 == 536
      and math.dist(points[0], points[-1]) * 67 == 268)
check("図6.3 相対標準偏差は平均の平方根の逆数",
      round(1 / math.sqrt(lam), 2) == 1.23 and round(1e9 / math.sqrt(N1), 1) == 6.4
      and "1.23" in FIGS and "6.4 times 10^(-9)" in FIGS)

print("すべて OK" if ok_all else "NG があります")
raise SystemExit(0 if ok_all else 1)
