#!/usr/bin/env python3
"""問題集 第36巻「統計力学Ⅱ」標準1〜10 の検算（乙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・もう一歩・図の数値を、解説の式をなぞらずに確かめる。
式は SymPy、値は数値（数値積分、微分方程式、衝突や飛び移りの乱数、和の直接の計算）で。
使い方: python3 -B ja/problems/p36/checks/check_p36_hyojun.py   （各行が OK なら合格）"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import dblquad, quad, solve_ivp

ok_all = True
pi = math.pi
rng = np.random.default_rng(36)


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, rel=1e-9, abs_=1e-300):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def zero(ex):
    return sp.simplify(sp.expand(ex)) == 0


def shown(val, txt):
    """原稿に書いた数 txt（"4.1e-5" の形も）が、丸める前の値 val をその桁で四捨五入したものか。"""
    t = Decimal(txt)
    return Decimal(repr(float(val))).quantize(t, rounding=ROUND_HALF_UP) == t


# 問題文で与えた値
kT, kB, u, e, h, NA, R = 4.14e-21, 1.381e-23, 1.661e-27, 1.602e-19, 6.626e-34, 6.022e23, 8.314
check("共通 300 K の k_BT は 4.14e-21 J", shown(kB * 300, "4.14e-21"))

# ══ 標準1　回る円筒で、重い分子を分ける ═════════════════════════════════
s, m, w, b, n0 = sp.symbols("s m omega beta n_0", positive=True)
Ucf = -sp.integrate(m * w**2 * s, (s, 0, s))
check("標準1(1) 遠心力のポテンシャルエネルギー −mω²s²/2", zero(Ucf + m * w**2 * s**2 / 2))
n_s = n0 * sp.exp(-b * Ucf)
check("標準1(1) 力のつり合い dP/ds = n m ω² s（P = n k_BT）を満たす", zero(sp.diff(n_s / b, s) / n_s - m * w**2 * s))
# 微分方程式を数値で解いて、指数の式とくらべる（mω²/(k_BT) = 1.7）
sol = solve_ivp(lambda x, y: [1.7 * x * y[0]], (0, 2), [1.0], rtol=1e-11, atol=1e-13)
check("標準1(1) 数値で解いたつり合いの式と、n(0)exp(mω²s²/2k_BT) が一致", close(sol.y[0, -1], math.exp(1.7 * 4 / 2), 1e-7))
ex = 2 * u * 400**2 / (2 * kT)
f_drum = math.exp(148 * u * 400**2 / (2 * kT)) / math.exp(146 * u * 400**2 / (2 * kT))
hole = math.sqrt(148 / 146)
check("標準1(2) 肩 0.0642、円筒の倍率 1.066", shown(ex, "0.0642") and shown(f_drum, "1.066"))
vb = lambda mm: math.sqrt(8 * kT / (pi * mm))  # noqa: E731
check("標準1(2) 穴の1回は 1.0068 倍（平均の速さの比）、対数は 0.00680", shown(vb(146 * u) / vb(148 * u), "1.0068") and shown(math.log(hole), "0.00680"))
N1 = math.log(f_drum) / math.log(hole)
check("標準1(2) 9.4 回分（1.0068^9.4 = 1.066）", shown(N1, "9.4") and shown(hole**9.4, "1.066"))
hole2 = math.sqrt(294 / 292)
check("標準1(3) 292・294 u：円筒は同じ 1.066、穴は 1.0034、1からのずれは半分、円筒は穴の約19回分",
      shown(math.exp((294 - 292) * u * 400**2 / (2 * kT)), "1.066") and shown(hole2, "1.0034") and close((hole2 - 1) / (hole - 1), .5, .01) and shown(ex / math.log(hole2), "19"))
x4 = 146 * u * 400**2 / (2 * kT)
check("標準1(4) 400 m/s：肩 4.69、比 1.1e2、軸の上は 9e2 Pa", shown(x4, "4.69") and shown(math.exp(x4), "1.1e2") and shown(1e5 / math.exp(x4), "9e2"))
check("標準1(4) 800 m/s：肩 18.7（4倍）、比 1.4e8、軸の上は 7e-4 Pa、倍率は 1.29",
      shown(4 * x4, "18.7") and shown(math.exp(4 * x4), "1.4e8") and shown(1e5 / math.exp(4 * x4), "7e-4") and shown(math.exp(4 * ex), "1.29"))
check("標準1 確かめ 146 u の平均の速さ 2.1e2 m/s、壁の速さはその約2倍", shown(vb(146 * u), "2.1e2") and 1.8 < 400 / vb(146 * u) < 2.1)
check("標準1 誤り 符号を逆にすると 0.94 倍、平方根なしだと 4.7 回、肩を2倍にすると 9 Pa で約1万倍ちがう",
      shown(math.exp(-ex), "0.94") and shown(ex / math.log(148 / 146), "4.7") and shown(1e5 / math.exp(2 * x4), "9") and 0.9e4 < math.exp(2 * x4) < 1.3e4)
check("標準1 SF6 の質量：32 + 6×19 = 146、34 + 6×19 = 148", 32 + 6 * 19 == 146 and 34 + 6 * 19 == 148)

# ══ 標準2　見た場所の記録から、見えない力を描く ═══════════════════════════
X = np.arange(-60, 81, 10)
C = np.array([271, 1213, 2000, 1213, 271, 80, 37, 110, 446, 650, 736, 650, 446, 239, 100])
U = np.log(2000 / C)
wr = "2.00 0.50 0.00 0.50 2.00 3.22 3.99 2.90 1.50 1.12 1.00 1.12 1.50 2.12 3.00".split()
check("標準2(1) U/(k_BT) の15個の値", len(wr) == len(U) and all(shown(a, t) for a, t in zip(U, wr)))
check("標準2(1) 山 4.0、右の底 1.0。底は x = −40 と 40 nm", shown(U[6], "4.0") and shown(U[10], "1.0") and X[np.argmin(U)] == -40 and X[8 + np.argmin(U[8:])] == 40)
kL, kR = kT * 2 * U[1] / (10e-9) ** 2, kT * 2 * (U[8] - U[10]) / (20e-9) ** 2
check("標準2(2) ばね定数 4.1e-5 と 1.0e-5 N/m（4分の1）", shown(kL, "4.1e-5") and shown(kR, "1.0e-5") and close(kL / kR, 4, .01))
check("標準2(2) 左の底から 20 nm で 2.00（放物線の値と一致）", close(U[0], .5 * (20 / 10) ** 2, .001))
Fnum = -(U[2] - U[0]) * kT / 20e-9  # x = −50 nm での傾き（両どなりの差）
check("標準2(2) x = −50 nm の力は +x の向きに 4.1e-13 N（表の差からも同じ）", Fnum > 0 and shown(Fnum, "4.1e-13") and shown(kL * 10e-9, "4.1e-13"))
Lc, Rc = C[X < 0].sum(), C[X > 0].sum()
check("標準2(3) 5048・37・3377 回、右の割合 0.40", (Lc, C[6], Rc) == (5048, 37, 3377) and shown(Rc / C.sum(), "0.40"))
r0 = math.exp(-1.0)
check("標準2(3) 深さだけ：比 0.37、割合 0.27", shown(r0, "0.37") and shown(r0 / (1 + r0), "0.27") and shown(736 / 2736, "0.27"))
gR = quad(lambda x: math.exp(-1 - .5 * (x / 20) ** 2), -300, 300)[0]
gL = quad(lambda x: math.exp(-.5 * (x / 10) ** 2), -300, 300)[0]
check("標準2(3) 広さも入れる（放物線を数値積分）：比 0.736、割合 0.42", shown(gR / gL, "0.736") and shown(r0, "0.368") and shown(.736 / 1.736, "0.42") and shown(gR / (gL + gR), "0.42"))
gau = lambda x: 736 * math.exp(-.5 * ((x - 40) / 20) ** 2)  # 右の谷を放物線とみた回数  # noqa: E731
lack = sum(gau(x) for x in range(-200, 281, 10)) - Rc
near_hill = (gau(10) - 110) + sum(gau(x) for x in range(-200, 1, 10))
check("標準2(3) 残りの差：右の谷は放物線の予想より少なく、足りない分の8割以上は山の側（x ≤ 10 nm）", lack > 0 and near_hill / lack > .8)


def hops(D, steps=4000, walkers=4000, dt=0.02):
    """過減衰の粒（k_BT = 1、2つの谷 U = 3(x²−1)²）が谷を移った回数。b を2倍にすると D が半分"""
    x = np.where(rng.random(walkers) < .5, -1.0, 1.0)
    side, c = np.sign(x), 0
    for _ in range(steps):
        x = x - D * 12 * x * (x * x - 1) * dt + math.sqrt(2 * D * dt) * rng.standard_normal(walkers)
        ns = np.where(x > .8, 1, np.where(x < -.8, -1, side))
        c += int((ns != side).sum())
        side = ns
    return c, float((x * x).mean())


h1, h2 = hops(.4), hops(.2)
check("標準2(4) 乱数の計算：抵抗を2倍にすると、谷を移る頻度は約半分、位置の分布の広がりは同じ", .42 < h2[0] / h1[0] < .58 and abs(h1[1] - h2[1]) < .04)
check("標準2 確かめ 左の谷のゆれの幅は 10 nm、そこで回数は 0.61 倍（1213/2000）", close(math.sqrt(kT / kL), 10e-9, .001) and shown(math.exp(-.5), "0.61") and shown(1213 / 2000, "0.61"))
check("標準2 誤り 1/2 を落とすと 2.1e-5 N/m、幅 14 nm。広さの比を4倍とすると右が 0.60",
      shown(kL / 2, "2.1e-5") and shown(math.sqrt(kT / (kL / 2)) * 1e9, "14") and shown(4 * r0 / (1 + 4 * r0), "0.60"))
check("標準2 もう一歩 とどまる時間の比 0.60/0.40 = 1.5", shown(.6 / .4, "1.5") and shown(Lc / Rc, "1.5"))

# ══ 標準3　コンデンサーの電圧は、温度だけでゆれる ═══════════════════════════
Cc = sp.Symbol("C", positive=True)
V0, Q = sp.symbols("V_0 Q", real=True)
wt = sp.exp(-b * (Q**2 / (2 * Cc) - Q * V0))
Z = sp.integrate(wt, (Q, -sp.oo, sp.oo))
mean = sp.simplify(sp.integrate(Q * wt, (Q, -sp.oo, sp.oo)) / Z)
var = sp.simplify(sp.integrate(Q**2 * wt, (Q, -sp.oo, sp.oo)) / Z - mean**2)
check("標準3(1)(2) 積分から：平均 CV0、分散 Ck_BT、d⟨Q⟩/dV0 = σ_Q²/(k_BT)", zero(mean - Cc * V0) and zero(var - Cc / b) and zero(sp.diff(mean, V0) - b * var))
check("標準3(1) 1.0 pF：電圧 64 μV（6.4e-5 V）、電荷 6.4e-17 C、電子 4.0e2 個分",
      shown(math.sqrt(kT / 1e-12), "6.4e-5") and shown(math.sqrt(1e-12 * kT), "6.4e-17") and shown(math.sqrt(1e-12 * kT) / e, "4.0e2"))
check("標準3(2) σ_Q = 3.0e-17 C なら 2.2e-13 F（0.22 pF）", shown((3.0e-17) ** 2 / kT, "2.2e-13"))
a1 = 8.99e9 * e * e / (2 * kT)
check("標準3(3) 目安の半径 2.8e-8 m（27.9 nm）", shown(a1, "2.8e-8") and shown(a1 * 1e9, "27.9"))


def nn(ww):
    k = np.arange(-80, 81)
    p = np.exp(-ww * k * k)
    p /= p.sum()
    return p[81], float((k * k * p).sum())


w45 = a1 / 4.5e-9
p1, q2 = nn(w45)
check("標準3(3) 4.5 nm：w = 6.2、+1 個の確率 2.0e-3（途中 2.04e-3）、⟨Q²⟩ = 4.1e-3 e²、式なら 0.081 e²、約20分の1",
      shown(w45, "6.2") and shown(p1, "2.0e-3") and shown(p1, "2.04e-3") and shown(q2, "4.1e-3") and shown(1 / (2 * w45), "0.081") and shown(1 / (2 * w45) / q2, "20"))
check("標準3(3) ±2 個の項は 1e-11 の程度", 1e-12 < math.exp(-4 * w45) < 1e-10)
check("標準3 極限 w → 0 で ⟨n²⟩ → 1/(2w)", close(nn(.01)[1], 50, 1e-6))
check("標準3 確かめ w = 1 で 0.499（式 0.500）、w = 2 で 0.215（式 0.25 より 14% 小さい）",
      shown(nn(1)[1], "0.499") and shown(nn(2)[1], "0.215") and shown(100 * (1 - nn(2)[1] / .25), "14"))
check("標準3 誤り 2項あるとすると 91 μV。0.28e、±e の確率は合わせて 8% 要るが、実際は 0.4%",
      shown(math.sqrt(2 * kT / 1e-12) * 1e6, "91") and shown(math.sqrt(1 / (2 * w45)), "0.28") and shown(100 / (2 * w45), "8") and shown(100 * 2 * p1, "0.4"))

# ══ 標準4　ピストンも、系に入れる ═══════════════════════════════════════
y, c_ = sp.symbols("y c", positive=True)
good = True
for NN in (0, 3, 6):
    J = [sp.integrate(y ** (NN + k) * sp.exp(-c_ * y), (y, 0, sp.oo)) for k in range(3)]
    good &= zero(J[0] - sp.factorial(NN) / c_ ** (NN + 1)) and zero(J[1] / J[0] - (NN + 1) / c_) and zero(J[2] / J[0] - (J[1] / J[0]) ** 2 - (NN + 1) / c_**2)
check("標準4(1)(2) 積分 N!/c^(N+1)、平均 (N+1)/c、分散 (N+1)/c²（N = 0, 3, 6）", good)
# 原子の位置まで乱数で：N = 5、高さ y を y^N e^(−cy) の重みで選ぶ代わりに、メトロポリス的に y と原子の高さを動かす
Nq, yq, zq = 5, 5.0, np.full(5, 1.0)
acc = []
for it in range(400000):
    yn = yq + rng.uniform(-2.5, 2.5)
    if yn > zq.max() and math.log(rng.random()) < -(yn - yq):
        yq = yn
    zq = rng.random(Nq) * yq
    acc.append(yq)
acc = np.array(acc[2000:])
check("標準4(1)(2) 乱数で原子とピストンを動かす（N = 5、c = 1）：平均 6、分散 6", abs(acc.mean() - 6) < .15 and abs(acc.var() - 6) < .5)
Nn, P, A, g_, M = sp.symbols("N P A g M", positive=True)
check("標準4(1) 頂上 N k_BT/(Mg)、P = Mg/A、V = Ay で PV = N k_BT", zero(sp.solve(sp.diff(Nn * sp.log(y) - c_ * y, y), y)[0] - Nn / c_) and zero((M * g_ / A) * (A * Nn / (b * M * g_)) - Nn / b))
Vp = Nn / (b * P)
check("標準4(2) κ_T = 1/P、N(k_BT/P)² = k_BT V κ_T", zero(-sp.diff(Vp, P) / Vp - 1 / P) and zero(Nn / (b * P) ** 2 - Vp / b * (-sp.diff(Vp, P) / Vp)))
lnZ = -sp.Rational(3, 2) * Nn * sp.log(b) - sp.log(b) / 2 - (Nn + 1) * sp.log(b)
check("標準4(3) ⟨E⟩ = (5N+3)k_BT/2（各部分の和 3N/2 + 1/2 + (N+1) とも一致）", zero(-sp.diff(lnZ, b) - (5 * Nn + 3) / (2 * b)) and zero(sp.Rational(3, 2) * Nn + sp.Rational(1, 2) + Nn + 1 - (5 * Nn + 3) / 2))
check("標準4(3) 熱容量は N が大きいと C_V + N k_B（比で 1 に近づく）", sp.limit(((5 * Nn + 3) / 2) / (sp.Rational(3, 2) * Nn + Nn), Nn, sp.oo) == 1)
check("標準4(4) N = 24 で 0.20、2.4e19 で 2.0e-10、1.0 cm で 2.0e-12 m、原子（3e-10 m）の100分の1より小さい",
      close(1 / math.sqrt(25), .2) and shown(1 / math.sqrt(2.4e19), "2.0e-10") and shown(1e-2 / math.sqrt(2.4e19), "2.0e-12") and 1e-2 / math.sqrt(2.4e19) < 3e-10 / 100)
check("標準4 確かめ 1.0 kg・1.0 cm² で 9.8e4 Pa、1.0 cm なら N = 2.4e19。N = 0 では ⟨E⟩ = 3k_BT/2",
      close(1.0 * 9.8 / 1e-4, 9.8e4) and shown(9.8e4 * 1e-6 / kT, "2.4e19") and (5 * 0 + 3) / 2 == 1.5)
check("標準4 誤り y^N を落とすと 1 kg で 4.2e-22 m", shown(kT / 9.8, "4.2e-22"))
ys = Nn / (b * M * g_)
check("標準4 もう一歩 山の曲がりから、ばね定数 Mg/y* = PA/y*（一定温度の気体の硬さ A²P/V とも一致）",
      zero((-sp.diff(Nn * sp.log(y) - b * M * g_ * y, y, 2).subs(y, ys) / b) - M * g_ / ys) and zero(-sp.diff(Nn / (b * A * y) * A, y).subs(y, ys) - M * g_ / ys))

# ══ 標準5　温めると、なぜ伸びるか ═══════════════════════════════════════
al, K, gg = sp.symbols("alpha K g", positive=True)
I0 = sp.sqrt(sp.pi / al)
check("標準5(1) ガウス積分の微分：x² は (√π/2)α^(−3/2)、x⁴ は (3√π/4)α^(−5/2)",
      zero(-sp.diff(I0, al) - sp.sqrt(sp.pi) / 2 * al ** sp.Rational(-3, 2)) and zero(sp.diff(I0, al, 2) - 3 * sp.sqrt(sp.pi) / 4 * al ** sp.Rational(-5, 2)))
xr = sp.Symbol("x", real=True)
g0 = lambda f: sp.integrate(f * sp.exp(-b * K * xr**2 / 2), (xr, -sp.oo, sp.oo))  # noqa: E731
x4m = sp.simplify(g0(xr**4) / g0(1))
x1m = sp.simplify(g0(xr * (1 + b * gg * xr**3)) / g0(1 + b * gg * xr**3))
check("標準5(1) ⟨x⁴⟩0 = 3(k_BT/K)²、⟨x⟩ = 3g k_BT/K²", zero(x4m - 3 / (b * K) ** 2) and zero(x1m - 3 * gg / (b * K**2)))
Kn, gn, a0 = 20.0, 5.0e10, 0.25e-9
x1 = 3 * gn * kT / Kn**2
sg = math.sqrt(kT / Kn)
check("標準5(2) 1.6e-12 m、1 K あたり 2.1e-5（1 m の棒が約 0.02 mm）", shown(x1, "1.6e-12") and shown(3 * gn * kB / (Kn**2 * a0), "2.1e-5") and shown(3 * gn * kB / (Kn**2 * a0) * 1e3, "0.02"))
check("標準5(2) ゆれの幅 1.4e-11 m（1.44e-11）、間隔の 6%、βgx³ = 0.036", shown(sg, "1.4e-11") and shown(sg, "1.44e-11") and shown(100 * sg / a0, "6") and shown(gn * sg**3 / kT, "0.036"))
E3 = gn * sg**3 / kT


def avg(f, eps, L=6):
    wgt = lambda t: math.exp(-(t * t / 2 - eps * t**3))  # noqa: E731
    return quad(lambda t: f(t) * wgt(t), -L, L, limit=400, epsabs=1e-13)[0] / quad(wgt, -L, L, limit=400, epsabs=1e-13)[0]


xn = avg(lambda t: t, E3) * sg
check("標準5 確かめ 近似なしの積分 1.66e-12 m、1次の 1.55e-12 m と 7% ほどの差", shown(xn, "1.66e-12") and shown(x1, "1.55e-12") and shown(100 * (xn / x1 - 1), "7"))
Um = lambda ep: avg(lambda t: t * t / 2 - ep * t**3, ep)  # noqa: E731
check("標準5(3) ⟨U⟩ は g → −g で同じで、ずれは g² に比例（g を半分にすると4分の1）", close(Um(.02), Um(-.02), 1e-9) and close((Um(.02) - .5) / (Um(.01) - .5), 4, .05) and abs(Um(.001) - .5) < 1e-4)
check("標準5(4) 左右対称なら、K を小さくしても ⟨x⟩ = 0", abs(avg(lambda t: t, 0.0)) < 1e-12)
check("標準5 注意 谷の右の山は 14 k_BT の高さで、ゆれの幅の6倍（8.6e-11 m）より外（1.3e-10 m）", shown(Kn**3 / (54 * gn**2) / kT, "14") and 6 * sg < Kn / (3 * gn))
check("標準5 誤り ⟨x²⟩² を使うと 5.2e-13 m（3分の1）", shown(gn * kT / Kn**2, "5.2e-13"))
rt = lambda E: sorted(r.real for r in np.roots([-E3, .5, 0, -E]) if abs(r.imag) < 1e-9)[:2]  # noqa: E731
mid = [sum(rt(E)) / 2 for E in (1, 3, 5)]
check("標準5 図1 動ける範囲の真ん中は、エネルギーとともに広がる側へずれる", 0 < mid[0] < mid[1] < mid[2])

# ══ 標準6　回転と振動は、いつ古典の答えが使えなくなるか ═══════════════════════
Ii, hh, th = sp.symbols("I h theta", positive=True)
zr = 2 * sp.pi / hh**2 * (2 * sp.pi * Ii / b) * sp.integrate(sp.sin(th), (th, 0, sp.pi))
check("標準6(1) z_回 = 8π²I k_BT/h²、平均 k_BT", zero(zr - 8 * sp.pi**2 * Ii / (b * hh**2)) and zero(-sp.diff(sp.log(zr), b) - 1 / b))
rr, mu_, pt_, pp_ = sp.symbols("r mu p_theta p_phi", positive=True)  # 半径 r の球面を動く質量 mu の点（I = mu r²）
jac = sp.Matrix([pt_ / rr, pp_ / (rr * sp.sin(th))]).jacobian([pt_, pp_]).det()  # 接する向きの運動量の2成分を p_θ、p_φ で表す
check("標準6(1) 面積の要素 r² sinθ と、運動量の要素の 1/(r² sinθ) が打ち消し合う。面積×運動量の平面で積分しても同じ z",
      zero(rr**2 * sp.sin(th) * jac - 1) and zero(4 * sp.pi * rr**2 * (2 * sp.pi * mu_ / b) / hh**2 - zr.subs(Ii, mu_ * rr**2)))
num = dblquad(lambda p, t: math.exp(-p * p / (2 * math.sin(t) ** 2)), 1e-6, pi - 1e-6, lambda t: -12 * math.sin(t), lambda t: 12 * math.sin(t))[0]
nm2 = dblquad(lambda p, t: p * p / (2 * math.sin(t) ** 2) * math.exp(-p * p / (2 * math.sin(t) ** 2)), 1e-6, pi - 1e-6, lambda t: -12 * math.sin(t), lambda t: 12 * math.sin(t))[0]
check("標準6(1) 2つめの項の平均を数値積分しても k_BT/2", close(nm2 / num, .5, 1e-5) and close(num, 2 * math.sqrt(2 * pi), 1e-5))
mH, mN = 1.674e-27, 2.325e-26
IH, IN = mH * (.074e-9) ** 2 / 2, mN * (.110e-9) ** 2 / 2
Tr = lambda I: h * h / (8 * pi**2 * I * kB)  # noqa: E731
wH, wN = math.sqrt(2 * 575 / mH), math.sqrt(2 * 2.29e3 / mN)
Tv = lambda om: h * om / (2 * pi * kB)  # noqa: E731
check("標準6(2) 水素：I = 4.58e-48、88 K、ω = 8.29e14、6.3e3 K", shown(IH, "4.58e-48") and shown(Tr(IH), "88") and shown(wH, "8.29e14") and shown(Tv(wH), "6.3e3"))
check("標準6(2) 窒素：I = 1.41e-46、2.9 K、ω = 4.44e14、3.4e3 K", shown(IN, "1.41e-46") and shown(Tr(IN), "2.9") and shown(wN, "4.44e14") and shown(Tv(wN), "3.4e3"))
check("標準6(2) 14 u = 2.325e-26 kg", shown(14 * u, "2.325e-26"))
check("標準6(3) 273 K は水素の回転の約3倍、300 K は窒素の回転の約100倍で振動の10分の1以下、800 K は振動の約4分の1",
      shown(273 / Tr(IH), "3") and 95 < 300 / Tr(IN) < 110 and 300 / Tv(wN) < .1 and .22 < 800 / Tv(wN) < .27 and 35 < Tr(IH))
Ie = 2 * 9.11e-31 * (.050e-9) ** 2
za = lambda T: 2 * pi * math.sqrt(2 * pi * Ie * kB * T) / h  # noqa: E731
Ta = h * h / (8 * pi**3 * Ie * kB)
check("標準6(4) I' = 4.6e-51、z = 1 は 2.8e4 K", shown(Ie, "4.6e-51") and shown(Ta, "2.8e4") and close(za(Ta), 1, 1e-9))
check("標準6(4) 5項に1項を足すと 3R", (5 + 1) / 2 == 3)
check("標準6 確かめ 目安の比 31 = 13.9 × 2.21", shown(Tr(IH) / Tr(IN), "31") and shown(mN / mH, "13.9") and shown((.110 / .074) ** 2, "2.21"))
check("標準6 誤り I = md² なら 44 K、sinθ を余分にかけると π/4 倍で 112 K",
      shown(Tr(2 * IH), "44") and close(quad(lambda t: math.sin(t) ** 2, 0, pi)[0] / 2, pi / 4) and shown(Tr(IH) / (pi / 4), "112"))
check("標準6 図1 目安の4つの温度 87.8・6329・2.86・3389 K（描いた位置）", close(Tr(IH), 87.8, .002) and close(Tv(wH), 6329, .002) and close(Tr(IN), 2.86, .002) and close(Tv(wN), 3389, .002))

# ══ 標準7　断熱した容器に、小さな穴 ═════════════════════════════════════
vv, aa = sp.symbols("v a", positive=True)
check("標準7 与えた積分 1/(2a)、1/(2a²)", zero(sp.integrate(vv * sp.exp(-aa * vv**2), (vv, 0, sp.oo)) - 1 / (2 * aa)) and zero(sp.integrate(vv**3 * sp.exp(-aa * vv**2), (vv, 0, sp.oo)) - 1 / (2 * aa**2)))
v3 = rng.standard_normal((2000000, 3))
wv = np.clip(v3[:, 0], 0, None)
check("標準7(1) 乱数：穴を通る原子の平均のエネルギー 2.00 k_BT、x 成分だけなら 1.00", abs((wv * (v3**2).sum(1) / 2).sum() / wv.sum() - 2) < .01 and abs((wv * v3[:, 0] ** 2 / 2).sum() / wv.sum() - 1) < .01)
# 収支を、N と全エネルギーの2本の式のまま解く（τ = 1、T0 = N0 = 1）
rhs = lambda t, Y: [-Y[0] * math.sqrt(Y[1] / (1.5 * Y[0])), -2 * (Y[1] / (1.5 * Y[0])) * Y[0] * math.sqrt(Y[1] / (1.5 * Y[0]))]  # noqa: E731
so = solve_ivp(rhs, (0, 8), [1, 1.5], rtol=1e-11, atol=1e-13, dense_output=True)
gd = True
for t in (.3, 1, 3, 6):
    Nt, Et = so.sol(t)
    Tt = Et / (1.5 * Nt)
    gd &= close(Nt, (1 + t / 6) ** -6, 1e-7) and close(Tt, (1 + t / 6) ** -2, 1e-7) and close(Tt, Nt ** (1 / 3), 1e-7)
check("標準7(2)(3) N と U の収支を数値で解くと、T ∝ N^(1/3)、(1 + t/6τ) の −6 乗と −2 乗", gd)
check("標準7(2) 半分で 0.794 倍、238 K", shown(.5 ** (1 / 3), "0.794") and shown(300 * .5 ** (1 / 3), "238"))
check("標準7(3) 半分になるのは 0.73τ、温度一定なら 0.69τ", shown(6 * (2 ** (1 / 6) - 1), "0.73") and shown(math.log(2), "0.69") and close(so.sol(6 * (2 ** (1 / 6) - 1))[0], .5, 1e-7))
cc = sp.Symbol("c")
check("標準7(4) c なら (2c−3)/3 乗：c = 2 で 1/3、5/2 で 2/3、3/2 で 0。半分で 0.630 倍、189 K",
      [((2 * cc - 3) / 3).subs(cc, q) for q in (2, sp.Rational(5, 2), sp.Rational(3, 2))] == [sp.Rational(1, 3), sp.Rational(2, 3), 0] and shown(.5 ** (2 / 3), "0.630") and shown(300 * .5 ** (2 / 3), "189"))
check("標準7(4) 半分出るまでに中の気体が失うエネルギーは、出た原子が1個 5k_BT/2（T はそのときの温度）の運動エネルギーをもつときの合計と等しい（3k_BT/2 では足りない）",
      close(quad(lambda x: 2.5 * x ** (2 / 3), .5, 1)[0], 1.5 * (1 - .5 ** (5 / 3)), 1e-9) and quad(lambda x: 1.5 * x ** (2 / 3), .5, 1)[0] < .7 * 1.5 * (1 - .5 ** (5 / 3)))
check("標準7(4) 断熱変化 TV^(2/3) 一定（γ = 5/3）と T ∝ (N/V)^(2/3) は同じ", close(5 / 3 - 1, 2 / 3))
tt = sp.Symbol("t", positive=True)
check("標準7 極限 t ≪ τ で 1 − t/τ", zero(sp.series((1 + tt / 6) ** -6, tt, 0, 2).removeO() - (1 - tt)))
check("標準7 確かめ t = 6τ で 1/64 と 1/4。誤り e^(−6) は約 1/400", 2**6 == 64 and close((1 / 64) ** (1 / 3), 1 / 4) and 380 < math.exp(6) < 420)
check("標準7 もう一歩 2原子分子は T ∝ N^(1/5)、半分で 261 K", close((3 - 2.5) / 2.5, 1 / 5) and shown(300 * .5**.2, "261"))

# ══ 標準8　分子を見ずに、分子を数える ═══════════════════════════════════
P8, rho, eta, rl = 1.013e5, 1.14, 1.79e-5, 807.0
v8 = math.sqrt(8 * P8 / (pi * rho))
check("標準8(1) 平均の速さ 4.8e2 m/s（476）。28 u の値を直接入れても 1% 以内", shown(v8, "4.8e2") and shown(v8, "476") and close(v8, math.sqrt(8 * kB * 300 / (pi * 28 * u)), .01))
check("標準8 問題の密度 1.14 kg/m³ は 28 g/mol の理想気体の値", shown(P8 * .02802 / (R * 300), "1.14"))


def count(alpha, root=math.sqrt(2)):
    ell = eta / (alpha * rho * v8)
    # n d² と n d³ の2本を連立させて解く
    nd2, nd3 = 1 / (root * pi * ell), rho / rl
    d = nd3 / nd2
    n = nd2 / d**2
    return ell, d, n, n * R * 300 / P8


l8, d8, n8, A8 = count(1 / 3)
check("標準8(2) ℓ = 9.9e-8 m", shown(l8, "9.9e-8"))
check("標準8(3) nd³ = 1.41e-3、d = 6.2e-10 m（0.62 nm）、n = 5.9e24、1 mol の体積 2.46e-2 m³、1.4e23 個、約4分の1",
      shown(rho / rl, "1.41e-3") and shown(d8, "6.2e-10") and shown(d8 * 1e9, "0.62") and shown(n8, "5.9e24") and shown(R * 300 / P8, "2.46e-2") and shown(n8, "5.884e24") and shown(R * 300 / P8, "2.462e-2") and shown(A8, "1.449e23") and shown(A8, "1.4e23") and shown(NA / A8, "4"))
l9, d9, n9, A9 = count(1 / 2)
check("標準8(4) 係数 1/2：d は 2/3 倍の 0.41 nm、個数は 27/8 = 3.4 倍の 4.9e23", close(d9 / d8, 2 / 3) and shown(d9 * 1e9, "0.41") and close(A9 / A8, 27 / 8) and close(27 / 8, 3.4, .01) and shown(A9, "4.9e23"))
check("標準8(4) 係数の3乗に比例（2倍で8倍）、直径 1.5 倍で体積は3倍以上", close(count(2 / 3)[3] / A8, 8) and 1.5**3 > 3)
check("標準8 確かめ 分子1個の質量 1.9e-25 kg、本当の 4.65e-26 kg の約4倍", shown(rho / n8, "1.9e-25") and shown(28 * u, "4.65e-26") and shown(rho / n8 / (28 * u), "4"))
Ax = count(1 / 3, root=1)[3]
check("標準8 誤り √2 を落とすと 2√2 倍の 4.1e23、比例とみると 2.2e23", close(Ax / A8, 2 * math.sqrt(2)) and shown(Ax, "4.1e23") and shown(1.5 * A8, "2.2e23"))

# ══ 標準9　塩水は、どれだけ電気を通すか ═══════════════════════════════════
kT9, Dp, Dm = kB * 298, 1.33e-9, 2.03e-9
check("標準9(1) k_BT = 4.12e-21 J、5.2e-8 m/s、熱運動 5.2e2 m/s、比は 1e-10",
      shown(kT9, "4.12e-21") and shown(e * Dp / kT9, "5.2e-8") and shown(math.sqrt(8 * kT9 / (pi * 23 * u)), "5.2e2") and close(e * Dp / kT9 / math.sqrt(8 * kT9 / (pi * 23 * u)), 1e-10, .02))
# 力を受けながらでたらめに動く粒（格子の上の飛び移り）：流される速さと広がりの比が F/(k_BT)
f_ = .02  # Fa/(k_BT)
pr = math.exp(f_ / 2) / (math.exp(f_ / 2) + math.exp(-f_ / 2))
nst = 2000000
xw = 2 * rng.binomial(1000, pr, size=nst // 10) - 1000
check("標準9(1) 乱数：飛び移る粒の速さ v と D が v = F D/(k_BT) を満たす", abs(xw.mean() / 1000 / (xw.var() / 2000) / f_ - 1) < .02)
n9_ = 0.10e3 * NA
sig = n9_ * e * (e * Dp / kT9 + e * Dm / kT9)
check("標準9(3) n = 6.02e25、D の和 3.36e-9、σ = 1.3 S/m、実測 1.07 は 0.85 倍", shown(n9_, "6.02e25") and shown(Dp + Dm, "3.36e-9") and shown(sig, "1.3") and shown(sig, "1.26") and shown(1.07 / sig, "0.85") and shown(1.07 / 1.26, "0.85"))
rad = [kT9 / (6 * pi * .89e-3 * D) for D in (Dp, Dm)]
check("標準9(4) 見かけの半径 1.8e-10 と 1.2e-10 m。結晶（0.10・0.18 nm）とは大小が逆", shown(rad[0], "1.8e-10") and shown(rad[1], "1.2e-10") and rad[0] > rad[1] and .10 < .18)
check("標準9 確かめ 銅 6e7 S/m は約5000万倍", 4.5e7 < 6e7 / sig < 5.5e7)
check("標準9 誤り 引き算だと −0.26、m³ に直さないと 1.3e-3（約1000分の1）、n を2倍にすると 2.5 で実測の2倍以上",
      shown(sig * (Dp - Dm) / (Dp + Dm), "-0.26") and shown(sig / 1000, "1.3e-3") and shown(2 * sig, "2.5") and 2 * sig > 2 * 1.07 and shown(.10 * NA, "6.02e22"))

# ══ 標準10　2つ並ぶと、強くつく席 ═══════════════════════════════════════
import itertools  # noqa: E402


def seat(yv, q):
    """4つの微視状態を並べて、Ξ・θ・分散・個数の確率"""
    ws = {}
    for s1, s2 in itertools.product((0, 1), repeat=2):
        N = s1 + s2
        ws[(s1, s2)] = (N, yv**N * (q if N == 2 else 1))
    X_ = sum(v for _, v in ws.values())
    P_ = [sum(v for N, v in ws.values() if N == k) / X_ for k in range(3)]
    mN_ = P_[1] + 2 * P_[2]
    return X_, mN_ / 2, P_[1] + 4 * P_[2] - mN_**2, P_


yy, q = sp.symbols("y q", positive=True)
xi = 1 + 2 * yy + q * yy**2
the = (yy + q * yy**2) / xi
check("標準10(1) Ξ と θ（微視状態を並べた和と一致）、半分は y = 1/√q",
      all(close(seat(a, c)[0], xi.subs({yy: a, q: c})) and close(seat(a, c)[1], the.subs({yy: a, q: c})) for a, c in ((.3, 1), (.07, 100), (2, 5))) and zero(the.subs(yy, 1 / sp.sqrt(q)) - sp.Rational(1, 2)))
tab = {1: "0.12 0.27 0.50 0.73 0.88", 100: "0.03 0.14 0.50 0.86 0.97"}
check("標準10(2) 表の10個の値", all(shown(seat(math.exp(k) / math.sqrt(qq), qq)[1], t) for qq, row in tab.items() for k, t in zip(range(-2, 3), row.split())))
sl = sp.simplify(yy * sp.diff(the, yy)).subs(yy, 1 / sp.sqrt(q))
check("標準10(2) 傾き (1/2)√q/(1+√q)：0.25、0.45、1/2", zero(sl - sp.sqrt(q) / (2 * (1 + sp.sqrt(q)))) and shown(sl.subs(q, 1), "0.25") and shown(sl.subs(q, 100), "0.45") and sp.limit(sl, q, sp.oo) == sp.Rational(1, 2))
dn = lambda a, c: (seat(a * 1.0001, c)[1] - seat(a / 1.0001, c)[1]) / (2 * math.log(1.0001))  # noqa: E731
check("標準10(3) 傾き = 分散の半分（数値の差分と、確率から直接求めた分散）", all(close(dn(a, c), seat(a, c)[2] / 2, 1e-6) for a, c in ((.3, 1), (.05, 100), (.1, 100), (1, 20))))
s1, s100 = seat(1, 1), seat(.1, 100)
check("標準10(3) 確率 0.25・0.50・0.25 と 0.45・0.09・0.45、分散 0.50 と 0.91",
      all(shown(a, t) for a, t in zip(s1[3], ("0.25", "0.50", "0.25"))) and all(shown(a, t) for a, t in zip(s100[3], ("0.45", "0.09", "0.45"))) and shown(s1[2], "0.50") and shown(s100[2], "0.91"))
hi, lo = 13 / 7.2, 4.0 / 7.2
TH = {qq: (seat(hi / math.sqrt(qq), qq)[1], seat(lo / math.sqrt(qq), qq)[1]) for qq in (1, 100, 1e16)}
check("標準10(4) s = 1.81 と 0.556", shown(hi, "1.81") and shown(lo, "0.556"))
check("標準10(4) q = 1：0.64 → 0.36、差 0.29", shown(TH[1][0], "0.64") and shown(TH[1][1], "0.36") and shown(TH[1][0] - TH[1][1], "0.29"))
check("標準10(4) q = 100：0.74 → 0.26、差 0.49、q = 1 の 1.7 倍", shown(TH[100][0], "0.74") and shown(TH[100][1], "0.26") and shown(TH[100][0] - TH[100][1], "0.49") and shown((TH[100][0] - TH[100][1]) / (TH[1][0] - TH[1][1]), "1.7"))
check("標準10(4) q → ∞：0.77 → 0.24、差 0.53（どの q でもこれをこえない）", shown(TH[1e16][0], "0.77") and shown(TH[1e16][1], "0.24") and shown(TH[1e16][0] - TH[1e16][1], "0.53")
      and all(seat(hi / math.sqrt(c), c)[1] - seat(lo / math.sqrt(c), c)[1] < TH[1e16][0] - TH[1e16][1] for c in np.logspace(0, 8, 60)))
check("標準10 確かめ q = 100 は 310 K で 0.12 eV、k_BT の5倍足らず。q = 1 で (1+y)²、y → 0 で θ ≈ y",
      shown(math.log(100) * kB * 310 / e, "0.12") and 4.5 < math.log(100) < 5 and zero(xi.subs(q, 1) - (1 + yy) ** 2) and sp.limit(the / yy, yy, 0) == 1)
check("標準10 誤り P0 = 7.2 kPa のまま q = 100 だと、4.0 kPa で θ = 0.95（半分の圧力は P0/10）", shown(seat(4.0 / 7.2, 100)[1], "0.95") and close(seat(.1, 100)[1], .5))

lam = lambda lny, qq: max(np.linalg.eigvalsh([[1, math.exp(lny / 2)], [math.exp(lny / 2), qq * math.exp(lny)]]))  # 1列に並べた席の、1席あたりの重み  # noqa: E731
d2 = lambda qq, h_=1e-3: (math.log(lam(-math.log(qq) + h_, qq)) - 2 * math.log(lam(-math.log(qq), qq)) + math.log(lam(-math.log(qq) - h_, qq))) / h_**2  # noqa: E731
check("標準10 もう一歩 1列だけなら、限りなく長くても傾きは √q/4 で止まり、とばない（だから「面の上に」と書く）", close(d2(100), 10 / 4, 1e-3) and close(d2(1e4), 100 / 4, 1e-2))

print("すべて合格" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
