#!/usr/bin/env python3
"""読み物 第58巻「宇宙物理・天体物理」の検算（審査役 a の道具）。本文の式と数値、図の曲線のもとの式と図に書いた数を、
本文とは独立に数値と SymPy で確かめる。図の式は readers/r58/figs.typ と同じものを書き写している（図を直したら、ここも直す）。
has(…) の行は、確かめた数が本文にその形で書いてあることも見る。
使い方: python3 -B ja/readers/r58/checks/check_r58.py   （各行が OK なら合格）"""
import math
import pathlib
import re

import numpy as np
import sympy as sp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(a, b, tol):
    return abs(float(a) / float(b) - 1) <= tol


HERE = pathlib.Path(__file__).resolve().parent.parent
FIGS = (HERE / "figs.typ").read_text()
TXT = {f.stem: f.read_text() for f in HERE.glob("*.typ")}


def has(ch, *words):
    return all(w in TXT[ch] for w in words)


# 定数（本編 第58巻の「この巻の単位」と同じ値）
G, c, hbar = 6.674e-11, 2.998e8, 1.055e-34
kB, sigma, sigT = 1.381e-23, 5.670e-8, 6.65e-29
mp, me, mu = 1.673e-27, 9.109e-31, 1.661e-27
Ms, Rs, Ls, Ts = 1.989e30, 6.957e8, 3.828e26, 5772
au, pc, ly, yr = 1.496e11, 3.086e16, 9.461e15, 3.156e7
eV = 1.602e-19
pi = math.pi

# ── はじめに・おわりに ─────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\(.*\),\s*(\d)\)", FIGS))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])
check("はじめに・第6章の題：見えない分は 26% + 69% = 95%", 26 + 69 == 95 and has("intro", "95%"))

# ── 第1章 ─────────────────────────────────────────
arcsec = pi / 180 / 3600
check("1章 1 au は約1億5000万 km", rel(au / 1e3, 1.5e8, 0.01) and has("ch1", "約1億5000万 km"))
check("1章 1 pc = 1 au ÷ 1秒角 = 3.26 光年", rel(au / arcsec, pc, 0.001) and rel(pc / ly, 3.26, 0.002) and has("ch1", "約3.26光年"))
check("1章 シリウス：1 ÷ 0.379 = 2.64 pc = 8.6 光年", rel(1 / 0.379, 2.64, 0.001) and rel(2.64 * 3.26, 8.6, 0.002) and has("ch1", "$1 div 0.379 = 2.64$~pc、およそ 8.6 光年"))
check("1章 4 km 先の 2 cm は約1秒角（プロキシマの 0.768 秒角はそれより小さい）", rel(0.02 / 4000 / arcsec, 1.03, 0.005) and 0.768 < 0.02 / 4000 / arcsec)
A10, A20 = 4 * pi * 10**2, 4 * pi * 20**2
check("1章・図1.2 半径 10 m・20 m の球：約 1260 m²・5030 m²、比は 4", rel(A10, 1260, 0.003) and rel(A20, 5030, 0.001) and rel(A20 / A10, 4, 1e-12))
check("1章・図1.2 100 W：0.080 W/m² と 0.020 W/m²、逆に 0.020 × 5030 = 約 100 W", rel(100 / A10, 0.080, 0.006) and rel(100 / A20, 0.020, 0.006) and rel(0.020 * 5030, 100, 0.01) and "0.080 W" in FIGS and "0.020 W" in FIGS)
check("1章 太陽の光度：1361 W/m² × 4π(1 au)² = 3.8e26 W", rel(4 * pi * au**2 * 1361, 3.8e26, 0.01))
check("1章 等級：5等の差は 100 倍。太陽 −26.74 → 約 −27 等、シリウス −1.46 → 約 −1.5 等", rel(10 ** (0.4 * 5), 100, 1e-12) and round(-26.74) == -27 and round(-1.46, 1) == -1.5)
M_sir = -1.46 - 5 * math.log10(2.64 / 10)
check(f"1章 同じ距離なら、シリウスは太陽の {10 ** (0.4 * (4.83 - M_sir)):.1f} 倍（20倍以上）", 20 < 10 ** (0.4 * (4.83 - M_sir)) < 25)
r = 3600 / Ts
check("1章 ベテルギウス：温度は 0.62 倍、1 m² あたり 0.62⁴ = 約7分の1", rel(r, 0.62, 0.01) and rel(0.62**4, 1 / 7, 0.05) and rel(r**4, 1 / 7, 0.07))
check("1章 光度 10万倍 → 面積は約66万倍、半径は約800倍", rel(1e5 / r**4, 6.6e5, 0.005) and rel(math.sqrt(1e5 / r**4), 800, 0.02))
check("1章 太陽の 800 倍の半径は 3.7 au で、火星の軌道 1.52 au より大きい", rel(800 * Rs / au, 3.72, 0.005) and 800 * Rs / au > 1.52)
check("1章 連星：地球で 1 ÷ 1 = 1、シリウスで 20³ ÷ 50² = 3.2（くわしい値 19.8³/50.1² = 3.1）", 20**3 / 50**2 == 3.2 and rel(19.8**3 / 50.1**2, 3.1, 0.005))
check("1章 シリウスの2つ：距離の比 1:2.0 と和 3.1 から、暗い相手は約 1.0（太陽とほぼ同じ）", rel(3.1 / 3.0, 1.0, 0.04))
# 図1.1：背景の位置は、地球と近い星を結ぶ直線の上
ax, sy, by = 1.3, 2.45, 3.5
bx = ax * (by - sy) / sy
check("図1.1 見える位置は、地球 (∓1.3, 0) と星 (0, 2.45) を通る直線の上", abs((sy - 0) / ax - (by - sy) / bx) < 1e-12 and "(1.3, 2.45, 3.5)" in FIGS)

# ── 第2章 ─────────────────────────────────────────
rho = 3 * Ms / (4 * pi * Rs**3)
tff = math.sqrt(3 * pi / (32 * G * rho))
check(f"2章 支えが消えたら {tff / 60:.1f} 分（約30分）", rel(tff / 60, 30, 0.03) and has("ch2", "約30分です"))
check("図2.1 矢印の長さ：上向き 1.3 ＝ 下向き 0.8 ＋ 重力 0.5", abs(1.3 - 0.8 - 0.5) < 1e-12 and "oy + 1.3 * 1.7), (ox + 2.0, oy + 0.5 * 1.7)" in FIGS)
check("2章 太陽の中心 2.5e16 Pa は地上の大気の約 2500 億倍", rel(2.5e16 / 1.013e5, 2.5e11, 0.02) and has("ch2", "約2500億倍"))
Tun = 0.6 * mp * 3 * G * Ms**2 / (8 * pi * Rs**4) / (rho * kB)
Tss = 0.6 * mp * 2.5e16 / (1.5e5 * kB)
check(f"2章 中心の温度：理想気体の式で {Tss:.2e} K（1000万 K をこえる。くわしい計算 1.57e7 = 約1600万 K）", Tss > 1e7 and rel(1.57e7, 1.6e7, 0.02) and 5e6 < Tun < 1e7)
for e in (-10, -11, -9):
    U = -e
    check(f"2・3章・図2.2 帳簿：合計 {e} → 熱 {U}、重力 {-2 * U}（2U + Ω = 0、U + Ω = E）", 2 * U + (-2 * U) == 0 and U - 2 * U == e)
check("図2.2 の棒の数は (10, −20, −10) と (11, −22, −11)", "((10, -20, -10), (11, -22, -11))" in FIGS)
check("2章 行き先：重力が 2 下がり、光 1 と熱 1 になる", -20 - (-22) == 2 == 1 + (11 - 10))
U_, Om = sp.symbols("U Omega")
check("2章 E = U + Ω に Ω = −2U を入れると −U", sp.simplify((U_ + Om).subs(Om, -2 * U_) + U_) == 0)
GMm, rr = sp.symbols("k r", positive=True)
check("2章 人工衛星：円軌道では 動き k/(2r)、重力 −k/r（10 : −20）。合計が −11 になれば 動き 11、重力 −22", sp.simplify(2 * GMm / (2 * rr) - GMm / rr) == 0)
Egas = 3 * G * Ms**2 / (10 * Rs)
check(f"2章 縮んで光にできた量 {Egas:.2e} J（約 1.1e41 J）", rel(Egas, 1.1e41, 0.04))
check(f"2章 重力だけで光れる時間 {Egas / Ls:.2e} s = {Egas / Ls / yr:.2e} 年（約3e14 秒、約1000万年）", rel(Egas / Ls, 3e14, 0.01) and rel(Egas / Ls / yr, 1e7, 0.07))
check(f"2章 46億年は、その {4.6e9 / (Egas / Ls / yr):.0f} 倍（数百分の1）", 200 < 4.6e9 / (Egas / Ls / yr) < 900)

# ── 第3章 ─────────────────────────────────────────
check("3章 人：100 W ÷ 70 kg = 1.4 W/kg、太陽：3.8e26 ÷ 2.0e30 = 0.0002 W/kg、比は約7000", rel(100 / 70, 1.4, 0.03) and rel(3.8e26 / 2.0e30, 0.0002, 0.06) and rel(100 / 70 / (Ls / Ms), 7000, 0.07))
check("3章 半径 約70万 km、まっすぐなら 2 秒あまり", rel(Rs / 1e3, 7e5, 0.01) and 2 < Rs / c < 2.5)
walk = [tuple(map(float, q)) for q in re.findall(r"\((-?\d+\.\d\d), (-?\d+\.\d\d)\)", FIGS.split("#let walk =")[1].split("\n")[0])]
steps = [math.dist(a, b) for a, b in zip(walk, walk[1:])]
check(f"図3.1 100歩、1歩の長さは 1（丸めの差は 0.015 以内）、終点まで {math.dist(walk[0], walk[-1]):.2f} 歩ぶん", len(steps) == 100 and all(abs(s - 1) < 0.015 for s in steps) and rel(math.dist(walk[0], walk[-1]), 10, 0.01))
rng = np.random.default_rng(58)
v = rng.normal(size=(20000, 100, 3))
v /= np.linalg.norm(v, axis=2, keepdims=True)
d2 = (v.sum(axis=1) ** 2).sum(axis=1).mean()
check(f"3章 100歩を2万回ならした2乗の平均 {d2:.1f}（√100 = 10 歩ぶん）、1万歩で 100 歩ぶん", rel(d2, 100, 0.03) and math.sqrt(10**4) == 100)
ell = mp / (sigT * rho)
check(f"3章 1歩 {ell * 100:.2f} cm（1.8 cm、2 cm もない）", rel(ell, 0.018, 0.02) and ell < 0.02)
check("3章 半径は約400億歩ぶん、2乗して 1.5e21 歩、約3000年", rel(Rs / 0.018, 4e10, 0.04) and rel((Rs / 0.018) ** 2, 1.5e21, 0.01) and rel(Rs**2 / (0.018 * c) / yr, 3000, 0.06))
check("3章 中心の1歩は 0.17 mm（0.2 mm もない）", rel(mp / (sigT * 1.5e5), 1.7e-4, 0.02))
check("3章 対流の層は 0.71 R から外で、厚さは 0.29（3割ほど）", rel(1 - 0.71, 0.3, 0.05))
check("3章 表面から地球まで約8分", rel(au / c / 60, 8, 0.05))
dm = (4 * 1.007825 - 4.002603) / (4 * 1.007825)
check(f"3章・図3.2 4つの水素からヘリウムへ、軽くなる割合 {dm:.4f}（約0.7%）", rel(dm, 0.0071, 0.005))
check("3章 反応の電荷 +4 = +2 + 2、核子の数 4 = 4", 4 == 2 + 2 * 1 and 4 == 4)
E1 = 0.1 * dm * Ms * c**2
check(f"3章 使えるエネルギー {E1:.2e} J（約1.3e44）、時間 {E1 / Ls:.2e} s = {E1 / Ls / yr:.2e} 年（約3e17 秒、約100億年）", rel(E1, 1.3e44, 0.03) and rel(E1 / Ls, 3e17, 0.12) and rel(E1 / Ls / yr, 1e10, 0.06))
nH = Ls / (26.7e6 * eV) * 4
check(f"3章 毎秒 {nH:.1e} 個の陽子が反応。1つあたり100億年待つなら、中心に {nH * 1e10 * yr:.1e} 個（本編の 1e56 と桁が合う）", 3e55 < nH * 1e10 * yr < 3e56)
check("3章 温度が1%上がると pp は 1.01⁴ = 4% 増、CNO は 1.01²⁰ = 22%（2割以上）増", rel(1.01**4, 1.04, 0.002) and rel(1.01**20, 1.22, 0.002))
e2 = 1.440e6 * eV * 1e-15   # J·m
check(f"3章 反発の山（2 fm で {e2 / 2e-15 / eV / 1e6:.2f} MeV）は、k_B T = {kB * 1.57e7 / eV / 1e3:.2f} keV の 500 倍ほど（こえる勢いはない）", e2 / 2e-15 > 300 * kB * 1.57e7)

# ── 第4章 ─────────────────────────────────────────
check("4章 10倍重い星：10^3.5 = 約3200倍の光度、寿命は 320 分の1、約3000万年", rel(10**3.5, 3200, 0.02) and rel(3200 / 10, 320, 1e-12) and rel(1e10 / 320, 3e7, 0.05))


def ms(m):
    ll = 3.5 * math.log10(m)
    return math.log10(5772) + (ll - 1.6 * math.log10(m)) / 4, ll


lt10, ll10 = ms(10)
check(f"図4.1 10倍重い星の点：T = {10**lt10:.0f} K、L = {10**ll10:.0f}（L = 4πR²σT⁴ と R = M^0.8 に合う）", rel(10**ll10, 10**1.6 * (10**lt10 / 5772) ** 4, 1e-9))
check("図4.1 太陽の点は主系列の上（M = 1 で T = 5772、L = 1）", rel(10 ** ms(1)[0], 5772, 1e-9) and ms(1)[1] == 0)


def radius(T, ll):
    return 10 ** (ll / 2) * (5772 / T) ** 2


check(f"図4.1 赤色巨星の先端の半径は太陽の {radius(3600, 3.45):.0f} 倍（数十倍以上）、白色矮星の点は {radius(20000, -2.0):.4f} 倍（地球 0.0092 の1桁以内）", 50 < radius(3600, 3.45) < 250 and 0.003 < radius(20000, -2.0) < 0.03)
check("図4.2 幅を 1/1.5 にすると、準位（E ∝ n²/L²）は 2.25 倍高くなり、同じ8個でいちばん上の席が高くなる", rel(1.5**2, 2.25, 1e-12) and 4 * 2 == 8 and 0.075 * 16 * 2.25 < 3.1)
rho_wd = 1.0 * Ms / (4 * pi / 3 * 5.9e6**3)
check(f"4章 白色矮星（シリウスB）の 1 cm³：{rho_wd * 1e-6 / 1e3:.1f} トン（約2.4トン）", rel(rho_wd * 1e-6, 2.4e3, 0.04))
rho_ns = 1.4 * Ms / (4 * pi / 3 * 1.1e4**3)
check(f"4章 中性子星の 1 cm³：{rho_ns * 1e-6 / 1e3:.1e} トン（約5億トン）", rel(rho_ns * 1e-6 / 1e3, 5e8, 0.01))
coef = 2.018 * math.sqrt(3 * pi) / 2
Mch = coef * (hbar * c / G) ** 1.5 / (2 * mu) ** 2
check(f"4章 質量の上限：係数 {coef:.2f}（3.1）、{Mch / Ms:.2f} 倍（1.46）", rel(coef, 3.1, 0.002) and rel(Mch / Ms, 1.46, 0.01))
check("4章 圧力の目安 K M^(4/3)/R⁴ と 必要な圧力 GM²/R⁴ は同じ R の累乗（大きさによらず重さで決まる）。遅い電子は R^(−5) でより急", sp.Rational(4, 3) * -3 == -4 and sp.Rational(5, 3) * -3 == -5)
R43 = dict(sun=6.957e5, earth=6.37e3, wd=5.9e3, ns=11, bh=2 * G * 10 * Ms / c**2 / 1e3)
check(f"図4.3 太陽の10倍のブラックホールの半径 {R43['bh']:.1f} km（約30 km）", rel(R43["bh"], 29.5, 0.002) and "bh: 29.5" in FIGS)
check("図4.3 半径の札：70万・6400・5900・11・30 km", rel(R43["sun"], 7e5, 0.01) and rel(R43["earth"], 6400, 0.01) and all(s in FIGS for s in ("70万 km", "6400 km", "5900 km", "11 km", "30 km")))
k1, k2, k3 = 1.3 / R43["sun"], 1.1 / R43["earth"], 1.15 / 29.5
check(f"図4.3 縮尺：2 は 1 の {k2 / k1:.0f} 倍（約100倍）、3 は 2 の {k3 / k2:.0f} 倍（約200倍）", rel(k2 / k1, 100, 0.1) and rel(k3 / k2, 200, 0.15))
dOm, dK = -GMm / rr, GMm / (2 * rr)
check("4章 降着：遠くから円軌道 r まで落ちると、重力は k/r 下がり、半分が回る速さ、残りの半分が熱と光（第2章の帳簿と同じ 2:1:1）", sp.simplify(dK / -dOm) == sp.Rational(1, 2) and sp.simplify((-dOm - dK) / -dOm) == sp.Rational(1, 2) and has("ch4", "およそ半分は、回る速さに変わります"))
Eisco = 1 - math.sqrt(8 / 9)
check(f"4章 降着：回っていないブラックホールで {Eisco:.4f}（約6%）、水素の火 0.71% の {Eisco / dm:.1f} 倍（約8倍）", rel(Eisco, 0.057, 0.005) and rel(Eisco / dm, 8, 0.02))
check("4章・図4.4 いちばん内側の安定な円軌道 6GM/c² は、地平線 2GM/c² の 3 倍。図でも 3 rs", 6 / 2 == 3 and "radius: (3 * rs, 3 * rs * f)" in FIGS)
Ledd = 4 * pi * G * Ms * mp * c / sigT
check(f"4章 エディントン光度は重さに比例：太陽1つ分あたり {Ledd:.3e} W（本編 1.26e31）", rel(Ledd, 1.26e31, 0.005))

# ── 第5章 ─────────────────────────────────────────
Mpc = 1e6 * pc
check("5章・図5.1 100 Mpc で 7000 km/s、200 Mpc で 14000 km/s（H0 = 70 km/s/Mpc）", 70 * 100 == 7000 and 70 * 200 == 14000)
th = [d * Mpc / (v * 1e3) / yr for d, v in ((100, 7000), (200, 14000))]
check(f"5章・図5.1 重なるまでの時間はどちらも {th[0] / 1e8:.0f} 億年（約140億年）", rel(th[0], 1.4e10, 0.005) and rel(th[1], th[0], 1e-12))
check("5章 数 Mpc（3 Mpc）では遠ざかる速さが 210 km/s で、まわりの重力で動く数百 km/s と同じくらい", 70 * 3 == 210 and has("ch5", "数 Mpc より近い銀河は別です"))
check("図5.1 1 Mpc は約326万光年", rel(Mpc / ly, 3.26e6, 0.002))
gal = [tuple(map(int, q)) for q in re.findall(r"\((\d+), (\d+)\)", FIGS.split("#let gal51 =")[1].split("\n")[0])]
dv = [v - 70 * d for d, v in gal]
check(f"図5.1 点のばらつきは {max(map(abs, dv))} km/s 以内（数百 km/s）", len(gal) == 14 and max(map(abs, dv)) <= 420)
check("図5.1 いちばん遠い 345 Mpc でも z = 0.08 で、近くの銀河の式が使える", 70 * 345e3 / c < 0.1)
T0 = 2.725
check("5章 z = 1100：1101 倍で約 3000 K（今の約1100分の1の大きさ）", rel(T0 * 1101, 3000, 0.002))
TB = 13.6 * eV / kB
check(f"5章 13.6 eV は {TB:.3e} K（約16万 K）、3000 K はその {TB / 3000:.0f} 分の1（約50分の1）", rel(TB, 1.6e5, 0.02) and rel(TB / 3000, 50, 0.06))
ng = 2 * 1.202 / pi**2 * (kB * T0 / (hbar * c)) ** 3
nb = 0.049 * 8.6e-27 / mp
check(f"5章 光子 {ng / 1e6:.0f} 個/cm³、陽子・中性子1つあたり {ng / nb / 1e8:.0f} 億個（約16億）", rel(ng / nb, 1.6e9, 0.04))
kT = 0.86e6 * eV
check(f"5章 1秒で {kT / kB:.2e} K（約100億 K）", rel(kT / kB, 1e10, 0.01))
np1 = math.exp(-1.293 / 0.8)
check(f"5章 1秒ごろ n/p = {np1:.2f}（約5分の1）", rel(np1, 0.2, 0.02))
X = np1 / (1 + np1) * math.exp(-250 / 880)
check(f"5章 約4分後（250 s）n/p = 1/{(1 - X) / X:.1f}（約7分の1）", rel((1 - X) / X, 7, 0.05))
T4 = 0.07e6 * eV / kB
check(f"5章 組（重陽子）が残る温度 0.07 MeV = {T4:.1e} K（約8億 K）、時刻 {(1.15 / 0.07) ** 2:.0f} s（約4分）", rel(T4, 8e8, 0.02) and rel((1.15 / 0.07) ** 2 / 60, 4.5, 0.02))
check("5章・図5.3 中性子 2・陽子 14 → ヘリウム4 が 1、陽子 12。重さ 4/16 = 1/4", sp.Rational(2, 14) == sp.Rational(1, 7) and 14 - 2 == 12 and 2 + 2 + 12 == 16 and sp.Rational(4, 16) == sp.Rational(1, 4))
q = sp.Rational(1, 7)
check("5章 Y = 2(n/p)/(1 + n/p) = (2/7)/(8/7) = 1/4", 2 * q == sp.Rational(2, 7) and 1 + q == sp.Rational(8, 7) and 2 * q / (1 + q) == sp.Rational(1, 4))
# 図5.2 の時計：figs.typ の t52・T52 と同じ式。数値積分とくらべる
H52 = 67.7e3 / 3.086e22
aeq = 9.1e-5 / 0.31


def t52(a):
    y = a / aeq
    if a < 0.05:
        g = 0.75 * y * y if y < 0.001 else (y - 2) * math.sqrt(1 + y) + 2
        return 2 / 3 * aeq**1.5 / (H52 * math.sqrt(0.31)) * g
    u = math.sqrt(0.69 / 0.31) * a**1.5
    return 2 / (3 * H52 * math.sqrt(0.69)) * math.log(u + math.sqrt(u * u + 1))


def tnum(a):
    x = np.linspace(math.log(1e-13), math.log(a), 200001)
    aa = np.exp(x)
    f = 1 / (H52 * np.sqrt(9.1e-5 / aa**4 + 0.31 / aa**3 + 0.69))
    return float(((f[1:] + f[:-1]) / 2).sum() * (x[1] - x[0]))


for a in (1e-9, 1e-6, 1 / 1101, 0.04, 0.06, 0.5, 1.0):
    check(f"図5.2 時刻の式と数値積分：a = {a:.2e} で {t52(a):.3e} s", rel(t52(a), tnum(a), 0.012))
check(f"図5.2 z = 1100 は {t52(1 / 1101) / yr / 1e4:.0f} 万年（約38万年）、今は {t52(1) / yr / 1e8:.0f} 億年（約138億年）", rel(t52(1 / 1101) / yr, 3.8e5, 0.05) and rel(t52(1) / yr, 1.38e10, 0.005))


def T52(a):
    lt = math.log10(t52(a))
    lo = math.log10(5)
    return math.log10(2.725 / a) + math.log10(0.748) * (1 - max(0, min(1, (lt - lo) / (2 - lo))))


aa = np.logspace(-10.15, 0, 20001)
lts = np.array([math.log10(t52(a)) for a in aa])
lTs = np.array([T52(a) for a in aa])
for name, t, T in (("1秒", 1, 1.0e10), ("4分", 240, 8.2e8), ("38万年", 3.8e5 * yr, 3000), ("138億年", 1.38e10 * yr, 2.725)):
    lT = np.interp(math.log10(t), lts, lTs)
    check(f"図5.2 {name}の点 {T:.3g} K は曲線の上（曲線 {10**lT:.3g} K、ずれは図で 0.02 cm 以内）", abs(lT - math.log10(T)) * 0.46 < 0.02)

# ── 第6章 ─────────────────────────────────────────
vE = 2 * pi * au / yr / 1e3
check(f"6章 地球 {vE:.1f} km/s（約30）、30 au の海王星は 1/√30 = {1 / math.sqrt(30):.2f}（約5分の1）", rel(vE, 30, 0.01) and rel(1 / math.sqrt(30), 0.2, 0.1))
r_, v_, g_ = sp.symbols("r v g", positive=True)
Mr = v_**2 * r_ / g_
check("6章 v² = GM(r)/r：速さが同じで2倍遠いなら、内側の重さも2倍", sp.simplify(Mr.subs(r_, 2 * r_) / Mr) == 2)
Mmw = (2.3e5) ** 2 * 8.2e3 * pc / G / Ms
check(f"6章 銀河系：8.2 kpc = {8.2e3 * pc / ly:.0f} 光年（約2万7000）、内側の重さは太陽の {Mmw:.2e} 倍（約1000億）", rel(8.2e3 * pc / ly, 2.7e4, 0.02) and rel(Mmw, 1e11, 0.02))
check("6章 1 kpc は約3260光年", rel(1e3 * pc / ly, 3260, 0.002))
Gk = 4.30e-6


def Mvis(r):
    return 6e10 * (1 - (1 + r / 3) * math.exp(-r / 3))


def Mh(r):
    return 200 * 200 / Gk * (r - 5 * math.atan(r / 5))


vv = [math.sqrt(Gk * Mvis(r) / r) for r in (10, 20, 30)]
vt = [math.sqrt(Gk * (Mvis(r) + Mh(r)) / r) for r in (10, 20, 30)]
check(f"図6.1 破線は 10・20・30 kpc で {vv[0]:.0f}・{vv[1]:.0f}・{vv[2]:.0f} km/s（外ほど遅い）", vv[0] > vv[1] > vv[2])
check(f"図6.1 実線は {vt[0]:.0f}・{vt[1]:.0f}・{vt[2]:.0f} km/s（ほとんど落ちない）", max(vt) / min(vt) < 1.03)
check("図6.1 の式の G = 4.30e-6 kpc (km/s)²/M☉", rel(G * Ms / (1e3 * pc) / 1e6, Gk, 0.002))


def comp(q):
    v = [0.049 * q**3, 0.261 * q**3, 9.1e-5 * q**4, 0.69]
    return [100 * x / sum(v) for x in v]


now, old = comp(1), comp(1101)
check("6章・図6.2 今：ふつう {:.0f}%、暗黒物質 {:.0f}%、暗黒エネルギー {:.0f}%".format(now[0], now[1], now[3]), [round(now[k]) for k in (0, 1, 3)] == [5, 26, 69])
check("図6.2 38万年後：ふつう {:.0f}%、暗黒物質 {:.0f}%、光など {:.0f}%、暗黒エネルギー {:.0e}%".format(*old), [round(old[k]) for k in (0, 1, 2)] == [12, 64, 24] and old[3] < 1e-5)
check("6章 物質の全部は約31%、暗黒物質はふつうの物質の約5倍", rel(0.049 + 0.261, 0.31, 1e-9) and rel(0.261 / 0.049, 5, 0.07))
check("6章 長さが2倍なら、体積は8倍、密度は8分の1", 2**3 == 8)
def adot(a, Om):
    return math.sqrt(Om / a + (1 - Om) * a * a)   # 今を1とした ȧ（平らな宇宙）


def look(z, Om):                                  # 光が飛んできた時間と、今の距離（1/H0、c/H0 を単位）
    a = np.linspace(1 / (1 + z), 1, 20001)
    f = np.array([1 / adot(x, Om) for x in a])
    g = f / a
    h = a[1] - a[0]
    return float((f[1:] + f[:-1]).sum() * h / 2), float((g[1:] + g[:-1]).sum() * h / 2)


tL, dL = look(0.5, 0.31)
tE, dE = look(0.5, 1.0)
check(f"6章 z = 0.5 の超新星：物質だけの予想より {dL / dE:.2f} 倍遠く、光は {tL / tE:.2f} 倍長く飛んだ。膨張の速さは今の {adot(1 / 1.5, 0.31):.2f} 倍（今より遅い。物質だけなら {adot(1 / 1.5, 1.0):.2f} 倍）", dL > 1.1 * dE and tL > 1.1 * tE and adot(1 / 1.5, 0.31) < 0.95 and adot(1 / 1.5, 1.0) > 1)
za = (2 * 0.69 / 0.31) ** (1 / 3) - 1
ta = t52(1 / (1 + za))
check(f"6章 加速の始まり（物質が2倍まで薄まったとき、z = {za:.2f}）は {(t52(1) - ta) / yr / 1e8:.0f} 億年前（約60億年前）", rel((t52(1) - ta) / yr, 6e9, 0.05))

print("すべて OK" if ok_all else "NG があります")
raise SystemExit(0 if ok_all else 1)
