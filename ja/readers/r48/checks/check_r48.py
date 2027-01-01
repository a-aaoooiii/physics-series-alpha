#!/usr/bin/env python3
"""読み物 第48巻「一般相対論Ⅰ」の検算。本文の式と数値、図の曲線のもとの式と図に書いた数を、本文とは独立に
SymPy と数値で確かめる。図の式は readers/r48/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r48/checks/check_r48.py   （各行が OK なら合格）"""
import math
import pathlib
import re
import sys

import sympy as sp

HERE = pathlib.Path(__file__).resolve().parent.parent
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(a, b, tol):
    return abs(float(a) - float(b)) <= tol * abs(float(b))


def zero(e):
    return sp.simplify(e) == 0


g, c = 9.8, 3.0e8
GM, Re = 3.99e14, 6.371e6          # 地球
ME = GM / (2.998e8) ** 2           # 地球の質量（長さ、m）
MS = 7.42e-28 * 1.99e30            # 太陽の質量（長さ、m）
RS = 6.96e8
DAY = 86400
SEC = 180 / math.pi * 3600         # 1 rad は何秒角か
text = {f.stem: f.read_text() for f in HERE.glob("*.typ")}

# ── はじめに・おわりに・ことば ─────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\(.*?\),\s*(\d)\)\n", text["figs"]))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])
check("見取り図の数（43秒角・1.75秒角・38.5マイクロ秒）は本文と同じ", all(s in text["figs"] for s in ("43秒角", "1.75秒角", "38.5マイクロ秒")) and "約43秒角" in text["ch5"] and "1.75秒角" in text["ch5"] and "38.5マイクロ秒" in text["ch6"])
check("この巻のことばは17語", len(re.findall(r'"48-\d"\)', text["words"])) == 17)
check("おわりに：2M は太陽 3 km、地球 9 mm", rel(2 * MS, 3.0e3, 0.02) and rel(2 * ME, 9e-3, 0.02))

# ── 第1章 ─────────────────────────────────────────
mI, mG, gg = sp.symbols("m_I m_G g", positive=True)
check("第1章 a = (m_G/m_I) g：m_G と m_I が同じ割合で2倍になれば、加速度は同じ", zero((2 * mG / (2 * mI) - mG / mI) * gg))
check("第1章 落ちる箱から見た加速度は (m_G/m_I) g − g = 0（m_G = m_I）", zero((mG / mI * gg - gg).subs(mG, mI)))
check("第1章 1000兆分の1 = 1e-15", rel(1 / 1000e12, 1e-15, 1e-12))
check("第1章 幅 10 m の部屋で光が下がる長さ 5e-15 m（(g/2)(x/c)²）", rel(g / 2 * (10 / c) ** 2, 5e-15, 0.1))
check("第1章 5e-15 m は原子核の大きさ（炭素の核の直径 約 2 × 1.2e-15 × 12^(1/3) m）くらい", 0.5 < 5.4e-15 / (2 * 1.2e-15 * 12 ** (1 / 3)) < 2)
rs = 6.371e6 + 4.0e5
check("第1章 地上 400 km の重力は地表の約9割", 0.87 < (GM / rs**2) / g < 0.91)
tide = 2 * GM / rs**3 * 10
check("第1章 中心から 10 m 下の加速度の差 2.6e-5 m/s²（式どおりでも、引き算そのままでも）", rel(tide, 2.6e-5, 0.02) and rel(GM / (rs - 10) ** 2 - GM / rs**2, 2.6e-5, 0.02))
check("第1章 100 秒で 13 cm 遠ざかる", rel(tide * 100**2 / 2, 0.13, 0.02))
r, dz, dx, G_, M_ = sp.symbols("r dz dx G M", positive=True)
check("第1章 Δa = 2GMΔz/r³（GM/r² − GM/(r+Δz)² の1次）", zero(sp.diff(G_ * M_ / r**2 - G_ * M_ / (r + dz) ** 2, dz).subs(dz, 0) - 2 * G_ * M_ / r**3))
check("第1章 横に縮む加速度は GMΔx/r³ で、縦の半分", zero(sp.diff(G_ * M_ * dx / (r**2 + dx**2) ** sp.Rational(3, 2), dx).subs(dx, 0) - (2 * G_ * M_ / r**3) / 2))
check("図1.2 箱の上がり方 0、0.2、0.8（時刻の2乗に比例）、光は横へ等間隔。入った高さ 1.35 − 0.8 = 0.55 は箱の中", [0.2 * k * k for k in (0, 1, 2)] == [0, 0.2, 0.8] and 0 < 1.35 - 0.8 < 1.8)
check("図1.2 左の図：光は、どの時刻でも箱の中（床 0.8 と天井 1.8 のあいだに 1.35）", 0.8 < 1.35 < 1.8)
check("図1.3 矢印は (−Δx, 2Δz) に比例（縦ののびは横の縮みの2倍。和は −1 −1 ＋ 2 = 0）", -1 - 1 + 2 == 0)

# ── 第2章 ─────────────────────────────────────────
check("第2章 逃げる速さ g h/c、割合 g h/c²（ドップラーの間隔ののび √((1+β)/(1−β)) の1次）", zero(sp.diff(sp.sqrt((1 + r) / (1 - r)), r).subs(r, 0) - 1))
Tb, hb, cb, gb = sp.symbols("T_b h_b c_b g_b", positive=True)
check("第2章 T 秒あとの光が余分に進む道（床を出てから天井に届くまで）は、逃げる速さ g h/c × T。割ると、のびる割合 g h/c²", zero(((hb + gb * ((Tb + hb / cb) ** 2 - Tb**2) / 2) - (hb + gb * (hb / cb) ** 2 / 2)) - gb * hb / cb * Tb) and zero(gb * hb / cb * Tb / cb / Tb - gb * hb / cb**2))
check("第2章 間隔が1%のびるとき、1.01秒おきに100回で101秒", abs(1.01 * 100 - 101) < 1e-9)
check("第2章 1 m につき 1.09e-16", rel(g / c**2, 1.09e-16, 0.002))
check("第2章 450 m で 4.9e-14、1日に約 4 ナノ秒", rel(g * 450 / c**2, 4.9e-14, 1e-9) and rel(g * 450 / c**2 * DAY, 4.2e-9, 0.01))
ns22 = [g * h / c**2 * DAY * 1e9 for h in (0, 150, 300, 450)]
check(f"図2.2 棒の長さ {[round(x, 1) for x in ns22]} ナノ秒", [round(x, 1) for x in ns22] == [0.0, 1.4, 2.8, 4.2])
a21, h21 = 0.15, 1.6
recv = lambda t1: (1 - math.sqrt(1 - 2 * a21 * (h21 + t1 - a21 * t1**2 / 2))) / a21
t2 = [recv(0.0), recv(0.9)]
check(f"図2.1 光は 45°（z の差 = t の差）で天井に届く。受けとる間隔 {t2[1] - t2[0]:.2f} > 出した間隔 0.90", all(abs((h21 + a21 * b**2 / 2 - a21 * a**2 / 2) - (b - a)) < 1e-9 for a, b in zip((0.0, 0.9), t2)) and t2[1] - t2[0] > 0.95 and t2[1] < 3.55)
tau = lambda t: (t * math.sqrt(1 - (a21 * t) ** 2) + math.asin(a21 * t) / a21) / 2
check("図2.1 それぞれの時計（固有時）で測っても、受けとる間隔のほうが長い", tau(t2[1]) - tau(t2[0]) > tau(0.9))
P = sp.symbols("Phi", real=True)
check("第2章 √(1 + 2Φ) の1次は 1 + Φ（dτ = √(−g₀₀) dt、g₀₀ = −(1 + 2Φ)）", zero(sp.series(sp.sqrt(1 + 2 * P), P, 0, 2).removeO() - (1 + P)))
check("第2章 地表の Φ = −7.0e-10、遠くの時計より1日に約60マイクロ秒遅れる", rel(GM / Re / c**2, 7.0e-10, 0.01) and rel(GM / Re / c**2 * DAY, 60e-6, 0.01))
check("第2章 1秒は、光が進む長さで約30万 km", rel(c * 1, 3.0e8, 1e-9))
x_, t_, gs = sp.symbols("x t g_s", positive=True)
T_, X_ = (1 / gs + x_) * sp.sinh(gs * t_), (1 / gs + x_) * sp.cosh(gs * t_) - 1 / gs
J = lambda u, v: -sp.diff(T_, u) * sp.diff(T_, v) + sp.diff(X_, u) * sp.diff(X_, v)
check("第2章 加速する箱の計量は、平らな時空の目盛りの引き直し：g_tt = −(1 + gx)²、g_tx = 0、g_xx = 1", zero(J(t_, t_) + (1 + gs * x_) ** 2) and zero(J(t_, x_)) and zero(J(x_, x_) - 1))

# ── 第3章 ─────────────────────────────────────────
k, T, s = sp.symbols("k T s", positive=True)
zt = k * s * (T - s)
gain = sp.integrate(gs * zt, (s, 0, T))
loss = sp.integrate(sp.diff(zt, s) ** 2 / 2, (s, 0, T))
check("第3章 得 g k T³/6、損 k² T³/6（z = k t (T − t)。c² で割る前）", zero(gain - gs * k * T**3 / 6) and zero(loss - k**2 * T**3 / 6))
pt = g**2 / 12 / c**2
check("第3章 1点 = 8.9e-17 秒（約1京分の1秒）", rel(pt, 8.9e-17, 0.002) and 0.8 < pt * 1e16 < 1.2)
rows = []
for q in (0.25, 0.5, 1.0):
    kk = q * g
    rows.append((kk * 2**2 / 4, kk * g * 8 / 6 / c**2 / pt, kk**2 * 8 / 6 / c**2 / pt))
check("第3章 最高点 2.45、4.9、9.8 m", [round(a, 2) for a, _, _ in rows] == [2.45, 4.9, 9.8])
check("第3章・図3.1 得 4、8、16 点、損 1、4、16 点、差 3、4、0 点", [(round(b, 6), round(d, 6), round(b - d, 6)) for _, b, d in rows] == [(4, 1, 3), (8, 4, 4), (16, 16, 0)])
check("図3.1 の式 得 16q、損 16q²（q = k/g）", all(abs(16 * q - b) < 1e-9 and abs(16 * q * q - d) < 1e-9 for q, (_, b, d) in zip((0.25, 0.5, 1.0), rows)))
check("第3章 4点 = 3.6e-16 秒", rel(4 * pt, 3.6e-16, 0.02))
check("第3章 高さを変えると、差がいちばん大きいのは k = g/2（ふつうに投げた 2 秒のボール、最高点 g T²/8 = 4.9 m）", sp.solve(sp.diff(gain - loss, k), k) == [gs / 2] and rel(g * 4 / 8, 4.9, 1e-9))
amp = sp.symbols("epsilon", real=True)
for n in (1, 2, 3):
    ztest = gs / 2 * s * (2 - s) + amp * sp.sin(n * sp.pi * s / 2)
    val = sp.integrate(gs * ztest - sp.diff(ztest, s) ** 2 / 2, (s, 0, 2))
    check(f"第3章 放物線からずらした動き（sin の {n} 番目）では、固有時は必ず減る", zero(sp.diff(val, amp).subs(amp, 0)) and sp.simplify(sp.diff(val, amp, 2)).is_negative)
check("第3章 双子：片道5年・4光年で往復すると √(5² − 4²) × 2 = 6 年、残ると 10 年", 2 * math.sqrt(5**2 - 4**2) == 6)
check("第3章 2秒は、光が進む長さで60万 km", rel(2 * c, 6.0e8, 1e-9))
check("第3章 1.09e-16 /m × c²（9.0e16）= 9.8 m/s²", rel(1.09e-16 * 9.0e16, 9.8, 0.002) and rel(c**2, 9.0e16, 1e-9))
check("第3章 地球儀：北緯60°で間隔 100 cos 60° = 50 km", abs(100 * math.cos(math.radians(60)) - 50) < 1e-9)
X1, X2, X3 = sp.symbols("X1 X2 X3", real=True)
phi = -M_ / sp.sqrt(X1**2 + X2**2 + X3**2)
H = lambda a, b: sp.simplify(sp.diff(phi, a, b).subs({X1: 0, X2: 0, X3: r}))
check("第3章 R^i_0j0 = ∂i∂jΦ：縦 −2M/r³、横 M/r³、ほかは0。縦は離れ（＋2GM/r³）、横は近づく", zero(H(X3, X3) + 2 * M_ / r**3) and zero(H(X1, X1) - M_ / r**3) and zero(H(X2, X2) - M_ / r**3) and H(X1, X3) == 0)
check("図3.3 傾きは 1/r²（下から上へ）、内側ほど急。傾きの変わり方 −2/r³ が縦の潮汐", zero(sp.diff(-1 / r, r) - 1 / r**2) and zero(sp.diff(-1 / r, r, 2) + 2 / r**3) and 1 / 1.1**2 > 1 / 2.3**2)
sl_, w0, w1 = sp.symbols("s_l w0 w1", positive=True)
check("第3章 平らなところでは、間隔の加速度は0（平行に出た2本は間隔のまま、斜めに出た2本は一定の割合で変わる）", sp.diff(w0 + w1 * sl_, sl_, 2) == 0 and sp.diff(w0 + w1 * sl_, sl_) == w1)
check("第3章 地球儀：平行に出た2本の間隔 w cos(s/a) は、(1/a²) × 間隔の加速度で縮む", zero(sp.diff(w0 * sp.cos(sl_ / r), sl_, 2) + w0 * sp.cos(sl_ / r) / r**2) and sp.diff(w0 * sp.cos(sl_ / r), sl_).subs(sl_, 0) == 0)
# 図3.2：正射影の経線の間隔（空間の中の弧の長さ）
arc = lambda la: math.radians(38) * math.cos(math.radians(la))
check("図3.2 北緯60°の弧は、赤道の弧のちょうど半分", abs(arc(60) / arc(0) - 0.5) < 1e-12)

# ── 第4章 ─────────────────────────────────────────
M4 = 1.5 * 1.4766  # km（太陽の1.5倍）
check("第4章 太陽 1.48 km、地球 4.4 mm、中性子星 2.2 km", rel(MS, 1.48e3, 0.003) and rel(ME, 4.4e-3, 0.01) and rel(M4, 2.2, 0.01) and rel(1.4766e3, MS, 0.001))
r1, r2 = 80 / (2 * math.pi), 160 / (2 * math.pi)
F = lambda q: math.sqrt(q * (q - 2 * M4)) + 2 * M4 * math.log(math.sqrt(q) + math.sqrt(q - 2 * M4))
N = 20000
num = sum((r2 - r1) / N / math.sqrt(1 - 2 * M4 / (r1 + (j + 0.5) * (r2 - r1) / N)) for j in range(N))
check("第4章・図4.1 平らなら (160 − 80)/2π = 12.7 km", rel(r2 - r1, 12.7, 0.005))
check("第4章・図4.1 輪の隔たりは 14.6 km（積分の式と、細かい足し算の両方）", rel(F(r2) - F(r1), 14.6, 0.005) and rel(num, F(r2) - F(r1), 1e-6))
check("第4章 差は約 2 km。内側の輪（番地 12.7 km）は、星（12 km）の外", rel(F(r2) - F(r1) - (r2 - r1), 1.9, 0.02) and r1 > 12)
z41 = lambda q: math.sqrt(8 * M4 * (q - 2 * M4))
seg = sum(math.hypot((r2 - r1) / N, z41(r1 + (j + 1) * (r2 - r1) / N) - z41(r1 + j * (r2 - r1) / N)) for j in range(N))
check("図4.1 くぼんだ面 z = √(8M(r − 2M)) に沿った長さが、輪の隔たりと同じ", rel(seg, F(r2) - F(r1), 1e-6))
r36 = 2 * M4 / 0.36
check("第4章・図4.2 2M/r = 0.36 は番地 12.3 km（表面のすぐ上）、時計は 0.8 倍（10秒で8秒）、物差しは 1.25 倍", rel(r36, 12.3, 0.002) and 12 < r36 < 12.5 and abs(math.sqrt(1 - 0.36) - 0.8) < 1e-12 and abs(math.sqrt(1 / 0.64) - 1.25) < 1e-12)
check("第4章 地球の表面では 2M/r = 1.4e-9、時計のずれは100億分の7", rel(2 * ME / Re, 1.4e-9, 0.01) and rel(ME / Re, 7e-10, 0.01))
check("第4章 シュヴァルツシルト半径：太陽 3.0 km、地球 8.9 mm。どちらも星の中", rel(2 * MS, 3.0e3, 0.02) and rel(2 * ME, 8.9e-3, 0.005) and 2 * MS < RS and 2 * ME < Re)
check("第4章 計量の時間の欄 −(1 − 2M/r) は、Φ = −M/r の −(1 + 2Φ) と同じ", zero(-(1 - 2 * M_ / r) + (1 + 2 * (-M_ / r))))

# ── 第5章 ─────────────────────────────────────────
u, L, E, ph = sp.symbols("u L E phi", positive=True)
V = -M_ / r + L**2 / (2 * r**2) - M_ * L**2 / r**3
check("第5章 V(r)：((1 − 2M/r)(1 + L²/r²) − 1)/2", zero(((1 - 2 * M_ / r) * (1 + L**2 / r**2) - 1) / 2 - V))
Vn = lambda q: -1 / q + 8 / q**2
Vg = lambda q: Vn(q) - 16 / q**3
crit = sorted(sp.solve(sp.diff(V.subs({M_: 1, L: 4}), r), r))
check("図5.1 L = 4M：山 r = 4M（V = 0）、谷 r = 12M、ニュートンの谷 r = 16M", crit == [4, 12] and Vg(4) == 0 and rel(sp.nsolve(sp.diff(-1 / r + 8 / r**2, r), r, 15), 16, 1e-9))
check("図5.1 ニュートンの壁はどこまでも高く、一般相対論では内側で落ちこむ", Vn(0.1) > 100 and Vg(0.1) < -100)
a_, e_ = 5.79e10, 0.206
check("第5章 水星：新しい項と遠心力の項の比 2M/r は約2000万分の1", rel(2 * MS / a_, 1 / 2.0e7, 0.03))
dphi = 6 * math.pi * MS / (a_ * (1 - e_**2))
check("第5章 水星：1周で 0.104 秒角（図5.2 の説明では約0.1）、100年で415周、43秒角", rel(dphi * SEC, 0.104, 0.005) and rel(36525 / 88.0, 415, 0.001) and rel(0.104 * 415, 43, 0.005) and rel(dphi * SEC * 415, 43, 0.005))
check("第5章 574 − 531 = 43", 574 - 531 == 43)
check("第5章 1秒角は 1 km 先の 5 mm", rel(1000 / SEC, 5e-3, 0.04))
r0 = sp.symbols("r0", positive=True)
L2 = M_ * r0**2 / (r0 - 3 * M_)
wr2 = sp.diff(V, r, 2).subs(r, r0).subs(L, sp.sqrt(L2))
check("第5章 円に近い軌道の歩調：(往復/1周)² = 1 − 6M/r₀ < 1 で、往復のほうが遅れる。余分に回る角は 1次で 6πM/r₀",
      zero(wr2 / (L2 / r0**4) - (1 - 6 * M_ / r0)) and zero(sp.series(2 * sp.pi * (1 / sp.sqrt(1 - 6 * M_ / r0) - 1), M_, 0, 2).removeO() - 6 * sp.pi * M_ / r0))
pull = M_ / r**2 + 3 * M_ * L2.subs(r0, r0) / r**4
n_eff = sp.simplify((-r * sp.diff(pull, r) / pull).subs(r, r0))
check("第5章 引力の強まり方は、逆2乗よりわずかに急（逆 n 乗で n = 2 + 6M/r₀）。第6巻の歩調 √(3 − n) が √(1 − 6M/r₀) になる", zero(n_eff - (2 + 6 * M_ / r0)))
Vn2 = sp.diff(-M_ / r + L**2 / (2 * r**2), r, 2).subs(r, r0).subs(L, sp.sqrt(M_ * r0))
check("第5章 同じ半径の円のまわりで、谷の坂はニュートンのときよりゆるい（(r₀ − 6M)/(r₀ − 3M) 倍）", zero(wr2 / Vn2 - (r0 - 6 * M_) / (r0 - 3 * M_)))
check("第5章 谷と山が重なるのは L² = 12M²、r = 6M（それより内側に、谷はない）", zero(sp.diff(V, r).subs({L: sp.sqrt(12) * M_, r: 6 * M_})) and zero(sp.diff(V, r, 2).subs({L: sp.sqrt(12) * M_, r: 6 * M_})))
check("図5.2 k = 0.9 なら 1周ごとに 360/0.9 − 360 = 40° 進む", abs(360 / 0.9 - 400) < 1e-9)


def bend(b, frac=1.0):
    """M = 1、衝突径数 b の光の曲がる角。frac は空間の欄をどれだけ入れるか（1 なら g_rr = 1/(1 − 2/r)、0 なら 1）。"""
    um = 1 / b
    A = lambda w: 1 - 2 * w
    f = lambda w: (1 / b**2 - w * w * A(w)) if frac == 1.0 else (1 / (b**2 * A(w)) - w * w)
    lo, hi = 0.0, 1.5 / b
    for _ in range(200):
        mid = (lo + hi) / 2
        lo, hi = (mid, hi) if f(mid) > 0 else (lo, mid)
    um = lo
    n = 200000
    tot = 0.0
    for j in range(n):
        th = (j + 0.5) / n * math.pi / 2
        w = um * math.sin(th)
        tot += um * math.cos(th) / math.sqrt(max(f(w), 1e-300)) * (math.pi / 2 / n)
    return 2 * tot - math.pi


check("第5章 光の曲がり 4M/b（b = 10000M の数値積分）", rel(bend(1e4), 4e-4, 0.01))
check("第5章 空間の欄を平らにすると 2M/b（半分）になる", rel(bend(1e4, 0.0), 2e-4, 0.01))
check("第5章 太陽のふちで 1.75 秒角、ニュートンの式の粒なら約0.9秒角", rel(4 * MS / RS * SEC, 1.75, 0.005) and rel(2 * MS / RS * SEC, 0.9, 0.03))
bb, tt = sp.symbols("b t", positive=True)
check("第5章 速さ1の粒をニュートンの引力で横へ引くと 2M/b", zero(sp.integrate(M_ * bb / (bb**2 + tt**2) ** sp.Rational(3, 2), (tt, -sp.oo, sp.oo)) - 2 * M_ / bb))
y53 = lambda x: 1.4 - math.tan(math.radians(3)) * math.sqrt(x * x + 0.64)
sl = -math.tan(math.radians(3)) * -4.6 / math.sqrt(4.6**2 + 0.64)
ya = y53(-4.6) + sl * (7.0 + 4.6)
check(f"図5.3 光は太陽（半径1）の外を通り、見える位置（{ya:.2f}）は本当の位置（{y53(7.0):.2f}）より太陽から離れる", y53(0) > 1 and ya > y53(7.0) + 0.5 and y53(-4.6) + (y53(7.0) - y53(-4.6)) * 4.6 / 11.6 > 1)
pc = 3.09e16
check("第5章 太陽くらいの星のレンズ（4 と 8 kpc）で、輪の半径は約 1000分の1 秒角", rel(math.sqrt(4 * MS * 4e3 / (4e3 * 8e3 * pc)) * SEC, 1e-3, 0.05))
check("第5章 銀河（太陽の1兆倍。1 と 2 Gpc）のレンズでは、輪の半径は1秒角をこえる", math.sqrt(4 * MS * 1e12 / (2e9 * pc)) * SEC > 1)
yi = 0.72 * 6.9 / 3.0
check("図5.4 像の位置は、目に届いた向きをまっすぐのばした先（b × 6.9/3.0）", abs(yi / 6.9 - 0.72 / 3.0) < 1e-12)
W = u**2 * (1 - 2 * M_ * u)
check("第5章 光が円を描くのは r = 3M（u²(1 − 2Mu) の山なので不安定）", sp.solve(sp.diff(W, u), u) == [1 / (3 * M_)] and sp.simplify(sp.diff(W, u, 2).subs(u, 1 / (3 * M_))).is_negative)
check("第5章 太陽：6M = 8.9 km、3M = 4.4 km（どちらも太陽の中）。中性子星：6M は約 13 km で、星（12 km）の外", rel(6 * MS, 8.9e3, 0.005) and rel(3 * MS, 4.4e3, 0.01) and rel(6 * M4, 13, 0.03) and 6 * M4 > 12 > 3 * M4)

# ── 第6章 ─────────────────────────────────────────
MEg, rG = 4.43e-3, 2.656e7
v = sp.symbols("v", positive=True)
lam = sp.symbols("lambda", positive=True)
check("第6章 √(1 − 2M/r − v²) の1次は 1 − M/r − v²/2", zero(sp.diff(sp.sqrt(1 - lam * (2 * M_ / r + v**2)), lam).subs(lam, 0) + M_ / r + v**2 / 2))
up, dn = (MEg / Re - MEg / rG) * DAY * 1e6, MEg / (2 * rG) * DAY * 1e6
check(f"第6章 GPS：高さの分 {up:.2f}、速さの分 {dn:.2f}、差 {up - dn:.2f}（45.7 − 7.2 = 38.5）", round(up, 1) == 45.7 and round(dn, 1) == 7.2 and round(up - dn, 1) == 38.5 and abs(45.7 - 7.2 - 38.5) < 1e-9)
check("第6章 38.5 マイクロ秒に光は約 11.5 km 進む。1 ナノ秒で 30 cm", rel(38.5e-6 * 2.998e8, 11.5e3, 0.005) and rel(1e-9 * 2.998e8, 0.30, 0.002))
check("第6章 GPS：高さ約2万 km、秒速約 3.9 km、高さの分は速さの分の6倍あまり", rel(rG - Re, 2.0e7, 0.02) and rel(math.sqrt(GM / rG), 3.9e3, 0.01) and 6 < up / dn < 6.5)
check("第6章 地上の時計の自転の分は、M/R の 1% より小さい", (465 / c) ** 2 / 2 / (MEg / Re) < 0.01)
tot = lambda q: (MEg / Re - 1.5 * MEg / q) * DAY * 1e6
check("第6章・図6.2 つり合いは r = 1.5R、高さ約 3200 km。低いと遅れ、高いと進む", abs(tot(1.5 * Re)) < 1e-9 and rel(Re / 2, 3.2e6, 0.01) and tot(1.3 * Re) < 0 < tot(1.7 * Re))
check("第6章・図6.2 宇宙ステーションは1日に約25マイクロ秒遅れ、1年で約9ミリ秒若い", rel(tot(rs), -25, 0.02) and rel(-tot(rs) * 365.25 / 1000, 9.0, 0.01))
check("図6.2 k = 60.1、GPS の点は高さ 2.0189 万 km で +38.5", rel(4.43e-3 / 6.371e6 * DAY * 1e6, 60.1, 0.001) and rel((rG - Re) / 1e7, 2.0189, 1e-4) and round(tot(rG), 1) == 38.5)
check("第6章 円軌道の正確な式 √(1 − 3M/r) の1次も 1 − M/r − M/(2r)", zero(sp.series(sp.sqrt(1 - 3 * M_ / r), M_, 0, 2).removeO() - (1 - M_ / r - M_ / (2 * r))))
check("第6章 振動数の割合 4.4647e-10 は、38.5 マイクロ秒/日（4.46e-10）と1%以内で同じ", rel(4.4647e-10, 38.5e-6 / DAY, 0.01))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
