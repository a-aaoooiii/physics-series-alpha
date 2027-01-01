#!/usr/bin/env python3
"""読み物 第43巻「量子力学Ⅵ」の検算。本文・表・図に書いた数と式を、本文とは独立に確かめる。
図の曲線の式は readers/r43/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r43/checks/check_r43.py   （各行が OK なら合格）"""
import math
import pathlib
import re

import numpy as np
from scipy import constants as C
from scipy.integrate import dblquad, quad
from scipy.special import ai_zeros, airy

ok_all = True
HERE = pathlib.Path(__file__).resolve().parent.parent
pi = math.pi


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(a, b, tol):
    return abs(a - b) <= tol * abs(b)


def near(a, b, tol):
    a, b = np.atleast_1d(a), np.atleast_1d(b)
    return bool(np.all(np.abs(a - b) <= tol))


eV, hbar, h, me, mn, a0 = C.e, C.hbar, C.h, C.m_e, C.m_n, C.physical_constants["Bohr radius"][0]
ER, muB = 13.6, 5.79e-5
figs = (HERE / "figs.typ").read_text()

# ── はじめに・おわりに ─────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\(.*?\),\s*(\d)\)", figs))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])

# ── 第1章 ─────────────────────────────────────────
check("1章 √1.21 = 1.1（準位はばねの強さの平方根に比例）", near(math.sqrt(1.21), 1.1, 1e-12))


def osc_matrix(eps, n=80):
    a = np.diag(np.sqrt(np.arange(1, n)), 1)
    x = (a + a.T) / math.sqrt(2)
    return np.diag(np.arange(n) + 0.5), x @ x / 2, eps


H0, V, _ = osc_matrix(0)
check("1章 基底状態では、ばねの分は全体（1/2 ℏω）の半分", near(V[0, 0] / H0[0, 0], 0.5, 1e-12))
check("1章 半分のものが 21% 増えると、全体では 10.5%（1.105 倍）", near((H0[0, 0] + .21 * V[0, 0]) / H0[0, 0], 1.105, 1e-12))
e2 = sum((0.21 * V[m, 0])**2 / (H0[0, 0] - H0[m, m]) for m in range(1, 60)) / H0[0, 0]
check(f"1章 2次のずれ {e2:.5f} = −0.0055、合わせて 1.0995 倍", near(e2, -0.0055, 5e-5) and near(1.105 + e2, 1.0995, 5e-5))
check("1章 数値で対角化しても 1.1 倍", near(np.linalg.eigvalsh((H0 + .21 * V)[:60, :60])[0] / H0[0, 0], 1.1, 1e-9))
check("1章・図1.1 3倍（200%）で正確 1.73 倍、1次 2 倍", near(math.sqrt(3), 1.73, 0.003) and 1 + 2 / 2 == 2)
check("図1.1 接線 1 + ε/2 は ε = 0 で √(1+ε) に接する", near((math.sqrt(1 + 1e-6) - 1) / 1e-6, 0.5, 1e-6))
lo, hi = np.linalg.eigvalsh([[0, .1], [.1, 1]])
check("1章 2つの準位（0 と 1、つながり 0.1）：正確なずれ −0.0099 と +0.0099、2次の摂動 0.01", near(lo, -.0099, 5e-5) and near(hi - 1, .0099, 5e-5) and near(.1**2 / 1, .01, 1e-12))
for v in (0.3, 0.62, 1.0):
    w = np.linalg.eigvalsh([[0, v], [v, 1]])
    check(f"図1.2 v = {v} の曲線 1/2 ± √(1/4 + v²) は固有値", near(w, [.5 - math.sqrt(.25 + v * v), .5 + math.sqrt(.25 + v * v)], 1e-12))
E1 = (pi * hbar / 1e-9)**2 / (2 * me) / eV
link = 0.1 * 16 / (9 * pi**2)
x12 = quad(lambda x: 2 * math.sin(pi * x) * x * math.sin(2 * pi * x), 0, 1)[0]
check("1章 1 nm の箱の両端の差 0.1 eV：1番と2番のつながり 0.018 eV", near(abs(0.1 * x12), link, 1e-9) and near(link, .018, 1e-4))
check(f"1章 準位の差 3E1 = {3 * E1:.3f} = 1.13 eV", near(3 * E1, 1.13, 0.003))
check("1章 0.018² ÷ 1.13 ≒ 0.0003 eV、混ざる量 0.016", near(link**2 / (3 * E1), 3e-4, 2e-5) and near(link / (3 * E1), .016, 1e-4))
x14 = quad(lambda x: 2 * math.sin(pi * x) * x * math.sin(4 * pi * x), 0, 1)[0]
check("1章 次に効く4番の分は、2番の分の 0.2% ほどで、答えを変えない", (x14 / x12)**2 * 3 / 15 < 0.002)
check("1章 1次のずれは0（左右対称）", near(quad(lambda x: 2 * math.sin(pi * x)**2 * (x - .5), 0, 1)[0], 0, 1e-12))

# ── 第2章 ─────────────────────────────────────────
f1 = lambda x: math.sin(pi * x)
f2 = lambda x: math.sin(2 * pi * x)
frac = lambda f: dblquad(f, 0, .5, 0, .5)[0]
pa = frac(lambda y, x: 4 * (f1(x) * f2(y))**2)
pp = frac(lambda y, x: 2 * (f1(x) * f2(y) + f2(x) * f1(y))**2)
pm = frac(lambda y, x: 2 * (f1(x) * f2(y) - f2(x) * f1(y))**2)
check("2章・図2.1 台の上の割合 0.25、0.43、0.07", near([pa, pp, pm], [.25, .43, .07], 5e-4))
g = np.linspace(0, 1, 401)
X, Y = np.meshgrid(g, g)
mx = ((np.sin(pi * X) * np.sin(2 * pi * Y) + np.sin(2 * pi * X) * np.sin(pi * Y))**2 / 2).max()
check(f"図2.1 塗りの最大 {mx:.3f} = 1.19", near(mx, 1.19, 0.005))
cw = dblquad(lambda y, x: 4 * f1(x) * f2(y) * f2(x) * f1(y), .25, .75, .25, .75)[0]
check("2章 台をまん中に置くと、（ア）と（イ）はつながらず、効き方も同じ", near(cw, 0, 1e-10) and near(dblquad(lambda y, x: 4 * (f1(x) * f2(y))**2, .25, .75, .25, .75)[0], dblquad(lambda y, x: 4 * (f2(x) * f1(y))**2, .25, .75, .25, .75)[0], 1e-10))
# 水素 2s と 2p0 のつながり
ang = quad(lambda u: math.sqrt(1 / (4 * pi)) * u * math.sqrt(3 / (4 * pi)) * u * 2 * pi, -1, 1)[0]
rad = quad(lambda r: (1 / math.sqrt(2)) * (1 - r / 2) * math.exp(-r / 2) * r * math.exp(-r / 2) / (2 * math.sqrt(6)) * r**3, 0, 80)[0]
check("2章 ⟨2s|z|2p0⟩ = −3a₀、足した雲の重心は −3a₀（電子が引かれる側）", near(ang * rad, -3, 1e-8))
check("2章 3a₀ = 0.16 nm、1.0e7 V/m で 1.6e-3 eV", near(3 * a0 * 1e9, .16, .002) and rel(3 * a0 * 1e7, 1.6e-3, .01))
alpha = 4.5 * 4 * pi * C.epsilon_0 * a0**3
shift = alpha * 1e7 / eV
check(f"2章 基底状態の雲が寄る量 {shift:.2e} = 4.6e-15 m、ボーア半径の約1万分の1", rel(shift, 4.6e-15, .01) and .8e-4 < shift / a0 < 1.2e-4)
check("2章 得する分 4.6e-8 eV、差し引き 2.3e-8 eV、約7万分の1", rel(shift * 1e7, 4.6e-8, .01) and rel(shift * 1e7 / 2, 2.3e-8, .01) and rel(3 * a0 * 1e7 / (shift * 5e6), 7e4, .03))
check("2章 いまのずれは、次の章の水素の差 4.5e-5 eV の約35倍", rel(3 * a0 * 1e7 / 4.53e-5, 35, .01))
sy, sr = [float(x) for x in re.search(r"let \(sx, sy\) = \(3\.4, ([\d.]+)\)\n  // 左.*?let sr = ([\d.]+)", figs, re.S).groups()]
check(f"図2.3 右の縦の拡大は左の {sr / 1e-8 / (sy / 1e-3):.3g} 倍（約7万倍）", rel(sr / 1e-8 / (sy / 1e-3), 7e4, .06))

# ── 第3章 ─────────────────────────────────────────
hc = h * C.c / eV * 1e9
dNa = 1240 * (1 / 589.0 - 1 / 589.6)
check(f"3章 589.0 nm と 589.6 nm：どちらも約 2.1 eV、差 {dNa:.2e} eV", near([hc / 589, hc / 589.6], 2.1, .01) and near(dNa, 2.1e-3, 5e-5))
U1 = lambda ms: -(-2 * muB * ms) * 1.0   # −μB。電子の磁気モーメントは −2μ_B m_s
check("3章 電子の磁石はスピンと逆向きなので、スピンが磁場と同じ向き（m_s = +1/2）のほうが高い", U1(.5) > 0 > U1(-.5))
Lz = lambda l: np.diag(np.arange(l, -l - 1, -1.0))
Lp = lambda l: np.diag([math.sqrt(l * (l + 1) - m * (m + 1)) for m in np.arange(l - 1, -l - 1, -1.0)], 1)
I3, I2 = np.eye(3), np.eye(2)
lz, lp, sz, sp = np.kron(Lz(1), I2), np.kron(Lp(1), I2), np.kron(I3, Lz(.5)), np.kron(I3, Lp(.5))
LS = lz @ sz + (lp @ sp.T + lp.T @ sp) / 2
check("3章・図3.2 L·S の値は、−1 が2つ、+1/2 が4つ。足すと0", near(np.linalg.eigvalsh(LS), [-1, -1, .5, .5, .5, .5], 1e-12) and 4 * .5 - 2 * 1 == 0)
check("3章 向きを別々に決めた6つのうち、ほかとつながらないのは、両方が上（1, +1/2）と両方が下（−1, −1/2）の2つだけ", [i for i in range(6) if near(np.delete(LS[:, i], i), 0, 1e-12)] == [0, 5])
dH = ER**2 / (8 * 5.11e5)
check(f"3章 水素の 2p の差 {dH:.2e} = 4.5e-5 eV、ナトリウムは約47倍", rel(dH, 4.5e-5, .01) and rel(dNa / dH, 47, .01))
check("3章 波長の短い 589.0 nm のほうがエネルギーが高い（j = 3/2 から）", hc / 589.0 > hc / 589.6)
e_, vec = np.linalg.eigh(LS + 1e-6 * (lz + 2 * sz))
weak = (e_ - np.round(e_ * 2) / 2) / 1e-6
check("3章 弱い磁場のずれ：j = 3/2 は ±2、±2/3（間隔 4/3）、j = 1/2 は ±1/3（間隔 2/3）", near(np.sort(weak), np.sort([-1 / 3, 1 / 3, -2, -2 / 3, 2 / 3, 2]), 1e-5))
check("3章 +2 から −2 までを3つに分けると 4/3", near((2 - -2) / 3, 4 / 3, 1e-12))
check("3章 強い磁場の数字 m_l + 2m_s = 2, 1, 0, 0, −1, −2", sorted(np.diag(lz + 2 * sz).tolist(), reverse=True) == [2, 1, 0, 0, -1, -2])
for x in (0.3, 1.0, 2.0):
    Xb = 1.5 * x
    r = [.5 + 2 * Xb, .5 - 2 * Xb] + [((s * Xb - .5) + q * math.sqrt((s * Xb + .5)**2 + 2)) / 2 for s in (1, -1) for q in (1, -1)]
    check(f"図3.3 磁場 {x}（はじめの差を1）の6本は、正確な固有値と同じ", near(np.sort(r), np.linalg.eigvalsh(LS + Xb * (lz + 2 * sz)), 1e-10))
check("3章 1 T：μ_B B = 5.8e-5 eV、ナトリウムの差の約36分の1、水素の差とは 1.3 倍", near(muB, 5.8e-5, 2e-7) and rel(2.1e-3 / muB, 36, .01) and 1 < muB / dH < 1.5)

# ── 第4章 ─────────────────────────────────────────
check("4章 0.9 × (−13.6) + 0.1 × (−3.4) = −12.6 eV", near(.9 * -13.6 + .1 * -3.4, -12.6, .05) and near(-13.6 / 4, -3.4, 1e-9))
check("4章 反発は、反発を無視したエネルギーの約3割（34.0 / 108.8）", near(34.0 / 108.8, .31, .005))
F41 = lambda b: 13.6 * (3 * b - 4 * math.sqrt(2 * b / pi))
bs = np.linspace(.001, 1.08, 4000)
m41 = min(F41(b) for b in bs)
check(f"4章・図4.1 つりがね形の最小 {m41:.2f} = −11.5 eV、床 −13.6 eV より 15% 高い", near(m41, -11.5, .05) and near((13.6 + m41) / 13.6, .15, .005))
bm = 8 / (9 * pi)
Tn = quad(lambda r: 4 * pi * r * r * (2 * bm * r)**2 * math.exp(-2 * bm * r * r), 0, 30)[0]
Nn = quad(lambda r: 4 * pi * r * r * math.exp(-2 * bm * r * r), 0, 30)[0]
Pn = quad(lambda r: 4 * pi * r * math.exp(-2 * bm * r * r), 0, 30)[0]
check("図4.1 の式を、積分で直接確かめる（E_R 単位で T − 2/r）", near(13.6 * (Tn - 2 * Pn) / Nn, F41(bm), 1e-6))
check("4章 原子核の場所の割合は、本当の値の約4分の1", near((2 * bm / pi)**1.5 * pi, .24, .002))
check("4章 箱の波を放物線で代用すると 1.3% 高い（10/π²）", near(10 / pi**2, 1.013, 5e-4))
rows = {2: (108.8, -217.6, 34.0, -74.8), 1.8: (88.1, -195.8, 30.6, -77.1), 1.69: (77.7, -183.9, 28.7, -77.5), 1.5: (61.2, -163.2, 25.5, -76.5)}
for z, r in rows.items():
    k = (ER * 2 * z * z, -ER * 8 * z, ER * 1.25 * z)
    check(f"4章の表 Z' = {z}：{r}", near(k + (sum(k),), r, .0501))
zs = np.linspace(1.3, 2.2, 9001)
F42 = ER * (2 * zs**2 - 8 * zs + 1.25 * zs)
check("4章・図4.2 いちばん低いのは Z' = 27/16 = 1.69、−77.5 eV", near(zs[F42.argmin()], 27 / 16, 1e-3) and near(F42.min(), -77.5, .05))
check("4章 測った値 −79.0 eV は −77.5 eV の下で、差は約 2%", -79.0 < -77.5 and near(1.5 / 79, .02, .002))
check("4章 反発を無視した値 −108.8 eV は、測った値より下（押さえになっていない）", near(-8 * ER, -108.8, 1e-9) and -108.8 < -79)
rep = quad(lambda r: 4 * r * r * math.exp(-2 * r) * (1 / r - math.exp(-2 * r) * (1 / r + 1)), 0, 40)[0]
check("4章 反発の平均 5/8（長さ a₀/Z'、エネルギー 2E_R Z' の単位）= (5/4) Z' E_R", near(rep, 5 / 8, 1e-8))
check("4章 反発の1次の摂動は −108.8 + 34.0 = −74.8 eV", near(-108.8 + 34.0, -74.8, 1e-9))

# ── 第5章 ─────────────────────────────────────────
check("5章 E − V が4倍：波長 1/2、時間 1/2、波の高さ 0.71 倍", near([4**-.5, 4**-.25], [.5, .71], .003))
data = [tuple(map(float, p)) for p in re.findall(r"\((-?[\d.]+), (-?[\d.]+)\)", re.search(r"#let ai-data = \((.*)\)", figs)[1])]
check(f"図5.1 エアリー関数の値 {len(data)} 個が scipy と同じ", len(data) == 321 and all(abs(airy(z)[0] - y) < 6e-5 for z, y in data))
zz = ai_zeros(12)[0]
check("図5.1 山の幅の印は Ai の零点（−4.088〜−2.338 と −12.829〜−11.936）で、幅は約半分", near([zz[0], zz[1], zz[8], zz[9]], [-2.338, -4.088, -11.936, -12.829], 1e-3) and near((12.829 - 11.936) / (4.088 - 2.338), .5, .02))
hgt = lambda a, b: max(abs(airy(z)[0]) for z in np.linspace(a, b, 2000))
check("5章・図5.1 その2つの山の高さの比は約 0.7", near(hgt(-12.829, -11.936) / hgt(-4.088, -2.338), .7, .03))
check("図5.1 印の −12.4 と −3.1 で E − V は4倍", near(12.4 / 3.1, 4, 1e-9))
check("図5.1 近似の高さ 1/(√π|z|^{1/4}) は、z = −3 より左で、正確な波の山と 1% 以内で合う", all(abs(hgt(zz[k + 1], zz[k]) * math.sqrt(pi) * abs((zz[k] + zz[k + 1]) / 2)**.25 - 1) < .01 for k in range(0, 9)))
check("5章 面積が h のとき、位相は 2π（1波長分）進む", near(h / hbar, 2 * pi, 1e-9))
check("5章 折り返し点2回で π（半波長分）。∮p dx/ℏ − π = 2πn は (n + 1/2)h と同じ", near((3 + .5) * 2 * pi - pi, 2 * pi * 3, 1e-9))
check("5章・図5.2 ばねの輪の面積 = E × 周期：半径 √(2n+1) の円は π(2n+1)ℏ = (n + 1/2)h", all(near(pi * (2 * n + 1) * hbar / h, n + .5, 1e-12) for n in range(5)))
a1 = 13.6e-6
v1 = math.sqrt(2 * 9.8 * a1)
ar = 2 * mn * v1 * a1 * quad(lambda u: math.sqrt(1 - u), 0, 1)[0]
check(f"5章 中性子：速さ {v1 * 100:.3f} cm/s、運動量 {mn * v1:.3e} kg·m/s", near(v1 * 100, 1.63, .005) and rel(mn * v1, 2.74e-29, .003))
check(f"5章 囲む面積 {ar:.3e} = 4/3 × 高さ × 運動量 = 4.96e-34 J·s、h の4分の3 と 0.5% 以内", rel(ar, 4 / 3 * a1 * mn * v1, 1e-6) and rel(ar, 4.96e-34, .002) and rel(ar, .75 * h, .005))
l0 = (hbar**2 / (2 * mn**2 * 9.8))**(1 / 3)
check("5章 正確な高さ 13.7 μm、量子化の条件では 13.6 μm、差は 1% 未満", near(-zz[0] * l0 * 1e6, 13.7, .05) and near((1.5 * pi * .75)**(2 / 3) * l0 * 1e6, 13.6, .05) and abs((1.5 * pi * .75)**(2 / 3) / -zz[0] - 1) < .01)
k0 = math.sqrt(2 * me * 4.5 * eV) / hbar * 1e-9
Itri = quad(lambda x: math.sqrt(2 * me * (4.5 - 5 * x) * eV) / hbar * 1e-9, 0, .9)[0]
check(f"5章 てっぺんの κ = {k0:.2f}（10.87/nm）、ならすと3分の2の 7.25、2 × 7.25 × 0.9 ≒ 13.0", near(k0, 10.87, .005) and round(Itri / .9, 2) == 7.25 and near(2 * Itri, 13.0, .05) and near(4.5 / 5, .9, 1e-9))
T1, T2 = math.exp(-2 * Itri), math.exp(-4 * Itri)
check(f"5章・図5.3 T = {T1:.2e}（100万分の2）、電場半分で指数 26、{T2:.1e}（1兆分の5）、約50万分の1", near(T1 * 1e6, 2, .3) and near(4 * Itri, 26, .1) and near(T2 * 1e12, 5, .3) and 4e5 < T1 / T2 < 5.5e5)
check("5章 てっぺんすれすれ：式は 1、放物線の山の正確な透過率は 1/2", near(math.exp(0), 1, 0) and near(1 / (1 + math.exp(0)), .5, 0))

# ── 第6章 ─────────────────────────────────────────
xg, wg = np.polynomial.legendre.leggauss(600)
xg, wg = (xg + 1) / 2, wg / 2
c = [float(np.sum(wg * math.sqrt(2) * np.sin(pi * xg) * np.sin(n * pi * xg / 2))) for n in range(1, 400)]
P = np.array(c)**2
check(f"6章・図6.1 急に広げると、1番 {P[0]:.3f}、2番 {P[1]:.3f}、残り {1 - P[0] - P[1]:.3f}（36%、50%、14%）", near([P[0], P[1], 1 - P[0] - P[1]], [.36, .50, .14], .005))
Em = sum(P[k] * (k + 1)**2 / 4 for k in range(399))
check(f"6章 エネルギーの平均は、はじめの値のまま（399番まで足して {Em:.3f} 倍）", near(Em, 1, .005))
check("6章 ゆっくりなら 1/4：囲む面積 2L × p が同じで L が2倍なら、p は半分", (1 / 2)**2 == 1 / 4 and 1 / 2**2 == 1 / 4)
hv = hbar / eV
check(f"6章 時計 ℏ/ΔE：1 eV で {hv * 1e15:.2f} fs（約 0.7）、1.13 eV で {hv / (3 * E1) * 1e15:.2f} fs（約 0.6）、2 nm で {4 * hv / (3 * E1) * 1e15:.2f} fs（約 2.3）", near(hv * 1e15, .66, .005) and near(hv / (3 * E1) * 1e15, .6, .03) and near(4 * hv / (3 * E1) * 1e15, 2.3, .05))
Om = 2 * pi * (1 - math.cos(pi / 3))
check("6章 60° の円すいの Ω = π", near(Om, pi, 1e-12))


def berry(th, sgn, way, n=4000):
    ph = way * np.linspace(0, 2 * pi, n + 1)
    if sgn > 0:
        s = np.array([np.full(n + 1, math.cos(th / 2)), np.exp(1j * ph) * math.sin(th / 2)])
    else:
        s = np.array([np.full(n + 1, math.sin(th / 2)), -np.exp(1j * ph) * math.cos(th / 2)])
    return -np.angle(np.prod([np.vdot(s[:, k], s[:, k + 1]) / abs(np.vdot(s[:, k], s[:, k + 1])) for k in range(n)]))


gp, gm, gr = berry(pi / 3, 1, 1), berry(pi / 3, -1, 1), berry(pi / 3, 1, -1)
check(f"6章 左回り（φ がふえる向き。軸の先から見て反時計回り）で、磁場と同じ向き {gp:.4f} = −π/2、逆向き {gm:.4f} = +π/2（2π の整数倍を除く）", near(gp, -pi / 2, 1e-4) and near(np.exp(1j * gm), 1j, 1e-4))
check("6章 右回りなら +π/2。2つの差は π で、重ねると明るさ 4cos²(π/2) = 0", near(gr, pi / 2, 1e-4) and near(abs(np.exp(1j * gp) + np.exp(1j * gr))**2, 0, 1e-6))


def carry(path):
    v = np.array([1.0, 0, 0])
    for p in path:
        v = v - p * (v @ p)
        v /= np.linalg.norm(v)
    return v


t = np.linspace(0, pi / 2, 3000)
path = np.concatenate([np.c_[np.sin(t), 0 * t, np.cos(t)], np.c_[np.cos(t), np.sin(t), 0 * t], np.c_[0 * t, np.cos(t), np.sin(t)]])
vend = carry(path)
check("6章・図6.3 北極、赤道、90°、北極と運んだ矢印は 90° 回る（囲む広さ π/2 と同じ角）", near(vend, [0, 1, 0], 2e-3) and near(4 * pi / 8, pi / 2, 1e-12))
check("図6.3 円すいの角 60°（figs.typ の th）", "let th = 60deg" in figs)

gaps62 = [3 * E1 / width**2 for width in (1, 2)]
check("図6.2 箱の幅ごとの準位間隔と時間の目安は丸める前の値から求める",
      [round(gap, 2) for gap in gaps62] == [1.13, 0.28] and [round(hv * 1e15 / gap, 1) for gap in gaps62] == [0.6, 2.3])

raise SystemExit(0 if ok_all else 1)
