#!/usr/bin/env python3
"""問題集 第29巻「特殊相対論Ⅰ」標準1〜10 の検算（乙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・もう一歩・ヒント・図の数値を、解説の式をなぞらずに確かめる。
できごとの座標を直接ローレンツ変換する、光を追いかけて届く時刻を解く、世界線にそって固有時を足す、乱数で抜き取る、など。
使い方: python3 -B ja/problems/p29/checks/check_p29_hyojun.py   （各行が OK なら合格）"""
import math
import random
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad
from scipy.optimize import brentq

ok_all = True
pi = math.pi
C = 3.0e8
random.seed(29)


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, rel=1e-9, abs_=1e-12):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def shown(val, txt):
    """原稿に書いた数 txt が、丸める前の値 val をその桁で四捨五入したものか。"""
    t = Decimal(txt)
    return Decimal(repr(float(val))).quantize(t, rounding=ROUND_HALF_UP) == t


def g(b):
    return 1 / math.sqrt(1 - b * b)


def L(b, ct, x):
    """S → S′（S′ は +x へ β）。(ct, x) を返す。逆は b → −b。"""
    return g(b) * (ct - b * x), g(b) * (x - b * ct)


def add(up, V):
    """S′ での速度 (ux, uy) を S の速度に（c = 1）。S → S′ は V → −V。"""
    d = 1 + V * up[0]
    return (up[0] + V) / d, up[1] / (g(V) * d)


deg = math.degrees

# ── 標準1　走る列車の中で、時計を運ぶ（長さは L0 = 1、時間は L0/c を単位に） ─────────


def carry(V, w):
    """できごとを S′ で作って S に直し、A と B の針を2つの系で読む。"""
    tP, xP = 1 / w, 1.0                            # S′：B が前の端に着くできごと（L0 = 1、c = 1）
    ctP, XP = L(-V, tP, xP)                        # S の座標
    B = math.sqrt(tP**2 - xP**2)                   # B の固有時（不変間隔から）
    A_Sp = tP                                      # S′ で同時に A が指す時刻
    A_S = brentq(lambda q: L(-V, q, 0.0)[0] - ctP, 0, 1e9)   # S で P と同時の、A の世界線の上のできごと
    return ctP, XP, A_Sp, A_S, B


bad = 0
for _ in range(200):
    V, w = random.uniform(0.02, 0.97), random.uniform(0.02, 0.97)
    ctP, XP, A1, A2, B = carry(V, w)
    u = XP / ctP
    ok = close(ctP, g(V) / w * (1 + V * w), 1e-9) and close(u, (w + V) / (1 + V * w), 1e-9)
    ok &= close(B, math.sqrt(1 - w * w) / w, 1e-7) and close(A2, 1 / w + V, 1e-7)
    ok &= close(A2 - B, V + (A1 - B), 1e-6) and A1 - B < w
    ok &= close(u - V, w / (g(V) ** 2 * (1 + V * w)), 1e-8)
    ok &= close(1 - u * u, (1 - V * V) * (1 - w * w) / (1 + V * w) ** 2, 1e-8)
    ok &= close(A1 - B, w / (1 + math.sqrt(1 - w * w)), 1e-6)
    bad += not ok
check("標準1(1)〜(3) 乱数200組：Δt = γ(L0/w)(1+Vw/c²)、A = L0/w + VL0/c²、B = (L0/w)√、δ = VL0/c² + δ′、δ′ < L0w/c²、u − V、1 − u²/c² の因数分解", bad == 0)
check("標準1(1) w → 0 で δ′ → 0（w = 10⁻³、10⁻⁵ で L0w/(2c²)）", all(close((1 - math.sqrt(1 - w * w)) / w, w / 2, 1e-3) for w in (1e-3, 1e-5)))
check("標準1(3) VL0/c² = 0.60 × 300 m / c = 0.60 μs", close(0.60 * 300 / C, 6.0e-7))
dlt = [carry(0.6, w)[3] - carry(0.6, w)[4] for w in (1e-2, 1e-3)]
check("標準1(3) w → 0 で差が 0.60 L0/c に近づく（w = 10⁻²、10⁻³）", close(dlt[0], 0.605, 1e-3) and close(dlt[1], 0.6005, 1e-3))
# (4) 光で合わせる：S で光を追う
V = 0.6
half = 0.5 / g(V)
tR = brentq(lambda t: -t - (-half + V * t), 0, 10)
tF = brentq(lambda t: t - (half + V * t), 0, 10)
check("標準1(4) 光が届く時刻の差 = γVL0/c²、後ろの時計がそのあいだに進むのは VL0/c²", close(tF - tR, g(V) * V, 1e-9) and close((tF - tR) / g(V), V, 1e-9))
ctP, XP, A1, A2, B = carry(0.6, 0.6)
check("標準1 図1 P = (2.5, 2.833)、A の S で同時 (1.7, 2.833)・S′ で同時 (1.25, 2.083)（L0 = 300 m を1目盛り）", close(XP, 2.5) and close(ctP, 17 / 6) and close(0.6 * ctP, 1.7) and close(L(-0.6, A1, 0)[0], 1.25 / 0.6) and close(L(-0.6, A1, 0)[1], 1.25))
check("標準1 図1・確かめ：B 1.33、A 2.27（S）・1.67（S′）μs、Δt 2.83 μs、差 0.93、δ′ 0.33（L0/c = 1.0 μs）", close(300 / C, 1e-6) and shown(B, "1.33") and shown(A2, "2.27") and shown(A1, "1.67") and shown(ctP, "2.83") and shown(A2 - B, "0.93") and shown(A1 - B, "0.33"))
check("標準1 確かめ u = 1.20/1.36 = 0.8824c、縮んだ長さ 240 m、240 m/(0.2824c) = 2.83 μs、A は 0.80 倍", shown(1.2 / 1.36, "0.8824") and close(300 / g(0.6), 240) and shown(0.8 / (0.8824 - 0.60), "2.83") and close(1 / g(0.6), 0.8))
check("標準1 極限 V = 0 で δ = δ′", close(carry(1e-9, 0.5)[3] - carry(1e-9, 0.5)[4], (1 - math.sqrt(0.75)) / 0.5, 1e-6))
w = 1e-5
dtw = 1 / ((w + V) / (1 + V * w) - V)               # 誤り1：縮めずに L0
uu = (w + V) / (1 + V * w)
check("標準1 誤り1 Δt も B の進みも γ 倍、w → 0 の遅れは 0.75 μs", close(dtw / carry(V, w)[0], 1.25, 1e-4) and close(dtw * math.sqrt(1 - uu * uu) / (math.sqrt(1 - w * w) / w), 1.25, 1e-4) and close(g(V) * V, 0.75))
w = 1e-6                                            # 誤り2：足し算の速度
dt2 = (1 / g(V)) / w
A_w, B_w = dt2 / g(V), dt2 * math.sqrt(1 - (V + w) ** 2)
check("標準1 誤り2 u = V + w でも w → 0 の差は VL0/c² になって気づけない。B の進みは L0/(γ²w)（正しい値の 0.64 倍）", close(A_w - B_w, V, 1e-3) and close(B_w * w, 0.64, 1e-4))
r1 = [(math.sqrt(1 - V * V) - math.sqrt(1 - ((w + V) / (1 + V * w)) ** 2)) / w for w in (1e-3, 1e-4)]
r2 = [(1 - math.sqrt(1 - w * w)) / w**2 for w in (1e-3, 1e-4)]
check("標準1 誤り3 進み方の差は S で w に比例、S′ で w² に比例", close(r1[0], r1[1], 2e-3) and close(r2[0], r2[1], 1e-3) and r1[1] > 0.4)
w = 1e-6                                            # もう一歩：前 → 後ろ（S′ で −w）
ctQ, xQ = L(-V, 1 / w, -1.0)
front = brentq(lambda q: L(-V, q, 0.0)[0] - ctQ, 0, 1e9)      # 前の端に残した時計（原点にとる）
check("標準1 もう一歩 前から後ろへ運ぶと、S では運んだ時計が VL0/c² 進んで指す", close(math.sqrt(1 / w**2 - 1) - front, V, 1e-3))

# ── 標準2　同じ動きをする2台と、あいだの糸（m） ──────────────────────
b, D = 0.8, 300.0
check("標準2(1) γ = 5/3、糸は S で 180 m、間隔は 300 m のまま", close(g(b), 5 / 3) and close(D / g(b), 180))
eA, eB = L(b, 0, 0), L(b, 0, D)
check("標準2(2) S′ で B が 400 m/c ≈ 1.33 μs 先、x′ = 500 m", close(eA[0], 0) and close(eB[0], -400) and shown(400 / C * 1e6, "1.33") and close(eB[1], 500))
check("標準2(2) S′ でのはじめの速度は −0.80c、はじめの間隔は 180 m、A がそのあいだに 320 m 進み 180 + 320 = 500", close(add((0, 0), -b)[0], -0.8) and close(D / g(b), 180) and close(b * 400, 320))
cT = brentq(lambda q: (D - b * q) - D / g(b), 0, 400)
check("標準2(3) T = (D/V)(1 − √(1−V²/c²)) = 150 m/c = 0.50 μs、縮める長さ 120 m", close(cT, 150) and close(cT / C, 5.0e-7) and close(D / b * (1 - 1 / g(b)), 150) and close(120 / (0.8 * C), 5.0e-7))
eB2 = L(b, cT, D)
check("標準2(4) S′ で B は ct′ = −150 m（0.50 μs 先）、x′ = 300 m（ぴんと張る）", close(eB2[0], -150) and close(eB2[1], 300))
seps = [abs((180 + b * (tp + 150))) for tp in np.linspace(-150, 0, 50)]
check("標準2(3) S′ で間隔が 300 m をこえない（途中で切れない）、S では 300 → 180 m と縮むだけ", max(seps) <= 300 + 1e-9 and close(seps[-1], 300))
check("標準2(4) 一般に、S の差と S′ の差は大きさが等しく符号が逆（β = 0.1〜0.97）", all(close(L(q, (1 - 1 / g(q)) / q, 1)[0], -(1 - 1 / g(q)) / q, 1e-9) for q in (0.1, 0.35, 0.8, 0.97)))
check("標準2(4) cT = 150 m < D = 300 m（空間的）", cT < D)
check("標準2 極限 V ≪ c で T ≈ VD/(2c²)", close((1 - math.sqrt(1 - 1e-6)) / 1e-3, 1e-3 / 2, 1e-5))
check("標準2 誤り2 S′ で 180 m なら S で 108 m", close(180 / g(b), 108))
e3 = L(b, b * D, D)
check("標準2 誤り3 T = VD/c² = 0.80 μs なら S′ で同時、間隔 180 m、S では 300 − 0.80×240 = 108 m", close(b * D / C, 8.0e-7) and close(e3[0], 0, abs_=1e-9) and close(e3[1], 180) and close(300 - 0.8 * 240, 108))
eM = L(0.5, 150, 300)
check("標準2 もう一歩 β = 0.50 の系で同時、はじめ −0.50c、あと +0.50c、0.50c と 0.50c の合成は 0.80c", close(eM[0], 0) and close(add((0, 0), -0.5)[0], -0.5) and close(add((0.8, 0), -0.5)[0], 0.5) and close(add((0.5, 0), 0.5)[0], 0.8))

# ── 標準3　光の向きにそった座標 ─────────────────────────────
k_ = lambda q: math.sqrt((1 + q) / (1 - q))  # noqa: E731
bad = 0
for _ in range(200):
    q, ct, x = random.uniform(-0.97, 0.97), random.uniform(-3, 3), random.uniform(-3, 3)
    c1, x1 = L(q, ct, x)
    bad += not (close(c1 - x1, k_(q) * (ct - x), 1e-8, 1e-9) and close(c1 + x1, (ct + x) / k_(q), 1e-8, 1e-9) and close((c1 - x1) * (c1 + x1), ct * ct - x * x, 1e-7, 1e-8))
check("標準3(1)(2) 乱数200組：p′ = kp、q′ = q/k、p′q′ = pq = (ct)² − x²", bad == 0)
M = np.array([[g(.6), -.6 * g(.6)], [-.6 * g(.6), g(.6)]])
val, vec = np.linalg.eig(M)
check("標準3(1) 固有値 k = 2.0（向き (1,−1)）と 1/k = 0.50（向き (1,1)）、行列式1", close(k_(.6), 2) and sorted(np.round(val, 9)) == [0.5, 2.0] and all(close(M @ np.array(v) @ np.array(v) / 2, lam) for v, lam in (((1, -1), 2.0), ((1, 1), 0.5))) and close(np.linalg.det(M), 1))
corners = {(0, 0): (0, 0), (0.5, -0.5): (1.0, -1.0), (1.0, 0): (1.25, -0.75), (0.5, 0.5): (0.25, 0.25)}
check("標準3(2) 図1・かどの座標 (ct,x) → (ct′,x′)", all(np.allclose(L(.6, *a), b_) for a, b_ in corners.items()))
check("標準3(2) 面積 2.0 × 0.50 = 1.0", close(2.0 * 0.5, 1))
p, q, ct, x, B = sp.symbols("p q ct x beta", real=True)
F = sp.Function("F")(p, q)
psi = sp.exp(p) * sp.sin(2 * q) + p**2 * q**3 + sp.cos(p * q)
ptx = psi.subs({p: ct - x, q: ct + x}, simultaneous=True)
lhs = sp.diff(ptx, x, 2) - sp.diff(ptx, ct, 2)
rhs = (-4 * sp.diff(psi, p, q)).subs({p: ct - x, q: ct + x}, simultaneous=True)
check("標準3(3) ∂²ψ/∂x² − ∂²ψ/∂(ct)² = −4 ∂²ψ/∂p∂q", sp.simplify(sp.expand(lhs - rhs)) == 0)
kk = sp.symbols("k", positive=True)
pp, qq = sp.symbols("pp qq", real=True)
psi2 = psi.subs({p: pp / kk, q: kk * qq}, simultaneous=True)
check("標準3(3) ∂²ψ/∂p∂q = ∂²ψ/∂p′∂q′（k が消える）", sp.simplify(sp.diff(psi2, pp, qq) - sp.diff(psi, p, q).subs({p: pp / kk, q: kk * qq}, simultaneous=True)) == 0)
sol = sp.sin(3 * (ct - x)) + (ct + x) ** 5
check("標準3(3) F(p) + G(q) は波動方程式を満たす", sp.expand(sp.diff(sol, x, 2) - sp.diff(sol, ct, 2)) == 0)


def freq_at_origin(sign, b, f=1.0):
    """S の波 sin 2πf(ct ∓ x)/c の山が、S′ の原点を通る時刻（S′ の時計）を数えて振動数を出す。"""
    ts = []
    for n in range(1, 4):
        t = brentq(lambda t: f * (t - sign * b * t) - n, 0, 1e4)     # x = bt の上で n 番目の山
        ts.append(L(b, t, b * t)[0])
    return 1 / (ts[2] - ts[1])


check("標準3(4) S′ の原点で山を数える：右へ進む光 f/k = 0.50f、左へ進む光 kf = 2.0f", close(freq_at_origin(1, .6), 0.5, 1e-7) and close(freq_at_origin(-1, .6), 2.0, 1e-7))
check("標準3 確かめ 遠ざかる光源 √((1−β)/(1+β)) = 1/k、β → 0 で k → 1、γ×0.60 = 0.75", close(math.sqrt(.4 / 1.6), 1 / k_(.6)) and close(k_(1e-9), 1, 1e-8) and close(1.25 * .6, .75))
check("標準3 誤り1 (1,1) m → ct′ = 0.50 m", close(L(.6, 1, 1)[0], .5))
pq = (ct**2 - x**2)
check("標準3 誤り2 ψ = pq なら左辺 −2 − 2 = −4", sp.diff(pq, x, 2) - sp.diff(pq, ct, 2) == -4)
b2 = add((.6, 0), .6)[0]
check("標準3 もう一歩 k = 4.0 → β = 15/17 ≈ 0.88（合成と一致）、(k²−1)/(k²+1)", close(b2, 15 / 17) and close(k_(b2), 4) and close((16 - 1) / (16 + 1), b2) and shown(b2, "0.88"))

# ── 標準4　残った数から、粒の時計を読む ──────────────────────────
b, h, t0 = 0.995, 1800.0, 2.2
tS = h / (b * C) * 1e6
check("標準4(1) 6.03 μs、6.03/2.2 = 2.74、65個", shown(tS, "6.03") and shown(tS / t0, "2.74") and shown(math.exp(-2.74), "0.065") and shown(1000 * math.exp(-tS / t0), "65"))
tau = brentq(lambda t: 1000 * math.exp(-t / t0) - 760, 0, 10)
check("標準4(2) ln(1000/760) = 0.274、Δτ = 0.60 μs（2.2 × 0.274 でも、丸めない対数でも）", shown(math.log(1000 / 760), "0.274") and shown(2.2 * 0.274, "0.60") and shown(tau, "0.60"))
check("標準4(2) 比 10.0、1 − β² = 0.009975 ≈ 0.00998、γ = 10.0", shown(tS / tau, "10.0") and close(.005 * 1.995, .009975) and shown(.009975, "0.00998") and shown(g(b), "10.0"))
check("標準4(2) γ の式どおりの個数は、作った値の 760 個と1個以内で合う（粒の時計を世界線の不変間隔から出す）", abs(1000 * math.exp(-math.sqrt((C * tS * 1e-6) ** 2 - h * h) / C * 1e6 / t0) - 760) < 1)
check("標準4(3) 山の高さ 180 m、0.60 μs、e^(−0.274) = 0.76", shown(h / g(b), "180") and shown(180 / (b * C) * 1e6, "0.60") and shown(math.exp(-.274), "0.76"))
num = (g(b + 1e-7) - g(b - 1e-7)) / 2e-7
check("標準4(4) dγ/dβ = γ³β、Δγ/γ = γ²βΔβ ≈ 0.10、γ² ≈ 100", close(num, g(b) ** 3 * b, 1e-5) and shown(g(b) ** 2 * b * .001, "0.10") and shown(g(b) ** 2, "100"))
nb = {q: 1000 * math.exp(-h / (q * C) * 1e6 / g(q) / t0) for q in (.994, .996)}
check("標準4(4) 0.274 の10% = 0.027、760 × 0.027 ≈ 20、740〜780個", shown(.0274, "0.027") and round(760 * .027 / 10) * 10 == 20 and [round(v / 10) * 10 for v in nb.values()] == [740, 780])
check("標準4 確かめ γ = 9.14・11.2、ずれ −9%・+12%、741個・783個", shown(g(.994), "9.14") and shown(g(.996), "11.2") and shown((g(.994) / g(b) - 1) * 100, "-9") and shown((g(.996) / g(b) - 1) * 100, "12") and shown(nb[.994], "741") and shown(nb[.996], "783"))
check("標準4(4) Δβ = 0.0001 で Δγ/γ ≈ 1%", shown(g(b) ** 2 * b * 1e-4 * 100, "1"))
check("標準4 誤り1 指数 0.027、973個", shown(tS / t0 / g(b) ** 2, "0.027") and shown(1000 * math.exp(-tS / t0 / g(b) ** 2), "973"))
check("標準4 誤り3 0.1% なら個数の変化は約 0.2 個、1 − β は 20% 変わる", shown(760 * .274 * .001, "0.2") and close(.001 / .005, .2))
rg = np.random.default_rng(29)
rd = np.log(rg.poisson(1000, 100000) / rg.poisson(760, 100000))
check("標準4 もう一歩 個数の偶然のばらつきで、粒の時計の読みは10%より大きくゆれる（約17%）", .10 < rd.std() / math.log(1000 / 760) < .20)
check("標準4 もう一歩 1/√(2 × 0.005) = 10", close(1 / math.sqrt(2 * .005), 10))

# ── 標準5　真横から撮った、走る箱の写真（a = 1） ─────────────────────


def photo(xp, y, b):
    """箱の系の点 (x′, y)（奥が y > 0）から出て、S で −y の向きに進み、時刻 0 に y = 0 の面を通る光の x 座標。"""
    return brentq(lambda X: L(b, -y, X)[1] - xp, -50, 50)       # 出た時刻 ct = −y


b = .6
check("標準5(1) 手前の面の幅 0.80a", close(photo(1, 0, b) - photo(0, 0, b), .8))
check("標準5(2) P は Q より 0.60a 後ろ、合わせて 1.40a", close(photo(0, 0, b) - photo(0, 1, b), .6) and close(photo(1, 0, b) - photo(0, 1, b), 1.4))
al = math.asin(.6)
rot = lambda xp, y: xp * math.cos(al) - y * math.sin(al)  # noqa: E731  左まわりに α 回した箱の点の x 座標
pts = [(random.random(), 0) for _ in range(50)] + [(0, random.random()) for _ in range(50)]
check("標準5(3) α = 36.9°、写真は回した箱と、面の途中の点まで一致", shown(deg(al), "36.9") and all(close(photo(X, Y, b), rot(X, Y), 1e-7, 1e-7) for X, Y in pts))
cw = -math.acos(.6)                                 # 右まわりに 53.1° 回した箱：手前の面 (X, 0) と前の面 (1, Y) の写る位置
xf, xr = [X * math.cos(cw) for X in (0, 1)], [math.cos(cw) - Y * math.sin(cw) for Y in (0, 1)]
check("標準5(3) 右まわり 53.1° でも輪郭は 0.60 と 0.80 の帯。ただし左が手前の面、右が前の面", shown(deg(-cw), "53.1") and close(xf[1] - xf[0], .6) and close(xr[1] - xr[0], .8) and close(xf[1], xr[0]))
check("標準5(3) 運動に垂直に出た光の振動数は 1/γ = 0.80 倍", close(1 / (g(b) * (1 - b * math.cos(pi / 2))), .8))
u5 = add((0, -1), -b)
check("標準5(4) 箱の系の光 (−0.60c, −0.80c)、速さ c、手前から 36.9° 後ろ寄り", close(u5[0], -.6) and close(u5[1], -.8) and close(math.hypot(*u5), 1) and shown(deg(math.atan2(.6, .8)), "36.9"))
check("標準5(4) 光の来る向きへ向いて見た止まった箱は、左まわりに 36.9° 回して正面から見た箱と同じ", all(close(-u5[1] * X + u5[0] * Y, rot(X, Y)) for X, Y in pts))
check("標準5(2) P からの光は箱の後ろの面に当たらない（奥行きを進むあいだ、後ろの面は前にいる）", all(b * s > 0 for s in np.linspace(.01, 1, 50)))
check("標準5 確かめ (a/γ)² + (βa)² = a²、β → 1 で α → 90°", all(close(1 / g(q) ** 2 + q * q, 1) for q in (.1, .5, .99)) and deg(math.asin(.999999)) > 89.9)
check("標準5 誤り3 0.48² + 0.80² ≈ 0.87、0.60/γ = 0.48", close(.6 / g(b), .48) and shown(.48**2 + .8**2, "0.87"))
check("標準5 誤り2 光が遅れて出るとすると前へ 0.60a ずれ、幅は同じ 1.40a", close(b + 1 / g(b), 1.4))
th = np.linspace(0, 2 * pi, 4001)
for q in (.6, .95):
    X = np.array([math.cos(t) / g(q) - q * math.sin(t) for t in th])   # 赤道の断面の点（球の中心から）
    check(f"標準5 もう一歩 走る球の写る幅は、β = {q} でも直径のまま", close(X.max() - X.min(), 2, 1e-5))

# ── 標準6　斜めの光が、スクリーンの上を走る ──────────────────────────
s6, c6 = .6, .8
hit = lambda x: brentq(lambda t: s6 * x - t, -100, 100)  # noqa: E731  面 (x sinθ − y cosθ = ct) が y = 0 の x に当たる時刻
check("標準6(1) 当たる場所の速さ 1/sinθ = 1.67c", shown((10 - 0) / (hit(10) - hit(0)), "1.67"))
check("標準6(2) cΔt = 6.0 m、Δs² = 64 m²（空間的）", close(hit(10), 6) and close(100 - 36, 64))
ev = [L(.6, hit(X), X) for X in (0, 2, 4, 6, 8, 10)]
check("標準6(2) 図2 β = 0.60 で全部 t′ = 0、距離 8.0 m", all(abs(e[0]) < 1e-9 for e in ev) and close(ev[-1][1] - ev[0][1], 8))
u6 = add((s6, -c6), -.6)
check("標準6(3) 光は (0, −c)、分母 1.25 × 0.64 = 0.80", close(u6[0], 0) and close(u6[1], -1) and close(1.25 * .64, .8))
tn = [brentq(lambda t: t - n - .6 * t * s6, 0, 1e3) for n in (3, 4)]
check("標準6(4) S での間隔 1/(0.64f)、走る人の時計で 1/(0.80f)", close(tn[1] - tn[0], 1 / .64) and close((tn[1] - tn[0]) / g(.6), 1 / .8))
check("標準6(4) 一般に γ(1 − sin²θ) = cosθ", all(close(g(math.sin(t)) * (1 - math.sin(t) ** 2), math.cos(t)) for t in (.1, .7, 1.4)))
up6 = add((0, -1), .6)                               # S′ の正面の光を S に直す
check("標準6(4) 逆に、正面の光（振動数 f cosθ）を −x′ へ走る S の人が受けると、角 θ、振動数 γf′ = f", close(up6[0], .6) and close(up6[1], -.8) and close(g(.6) * .8, 1))
check("標準6 数値 1.25 × (10 − 0.60 × 6.0) = 8.0", close(1.25 * (10 - 3.6), 8))
check("標準6 山の間隔 y の向きの間隔 λ/cosθ は、S′ の波長 c/(0.80f) と同じ。0.64f だと違う", close(1 / c6, 1 / .8) and not close(1 / c6, 1 / .64, .1))
check("標準6 誤り2 γ を落とすと −1.25c", close(.8 / .64, 1.25))
check("標準6 もう一歩 (c/sinθ)(c sinθ) = c²", close((1 / s6) * s6, 1))

# ── 標準7　加速が時計を遅らせるのか ─────────────────────────────


def beta7(t, cruise):
    """地球の時計 t（年）での速さ。止まるときは、速めるときの逆。"""
    f = lambda y: (y) / (1 + (y / 2) ** 2)  # noqa: E731  2s/(1+s²)、s = y/2
    T1, T2, T3, T4 = 1 + cruise, 2 + cruise, 3 + cruise, 3 + 2 * cruise
    if t <= 1:
        return f(t)
    if t <= T1:
        return .8
    if t <= T2:
        return f(T2 - t)
    if t <= T3:
        return f(t - T2)
    if t <= T4:
        return .8
    return f(T4 + 1 - t)


def age(cruise):
    ks = [0, 1, 1 + cruise, 2 + cruise, 3 + cruise, 3 + 2 * cruise, 4 + 2 * cruise]
    return ks[-1], sum(quad(lambda t: math.sqrt(1 - beta7(t, cruise) ** 2), a, b_)[0] for a, b_ in zip(ks, ks[1:]))


t1 = quad(lambda t: math.sqrt(1 - beta7(t, 3) ** 2), 0, 1)[0]
check("標準7(1) √(1−u²/c²) = (1−s²)/(1+s²)、s = 1/2 で u = 0.80c・0.60", all(close(math.sqrt(1 - (2 * s / (1 + s * s)) ** 2), (1 - s * s) / (1 + s * s)) for s in (0, .1, .3, .5)) and close(beta7(1, 3), .8) and close(.75 / 1.25, .6))
check("標準7(1) τ₁ = 4 arctan(1/2) − 1 = 0.855年、arctan(1/2) = 0.46365、4 × 0.46365 − 1 = 0.8546", close(t1, 4 * math.atan(.5) - 1, 1e-9) and shown(math.atan(.5), "0.46365") and close(4 * .46365 - 1, .8546) and shown(t1, "0.855") and shown(t1, "0.8546"))
(TB, aB), (TC, aC) = age(3.0), age(8.0)
check("標準7(2) 地球 10年・20年、B 7.02年、C 13.02年、4τ₁ = 3.42年", TB == 10 and TC == 20 and shown(aB, "7.02") and shown(aC, "13.02") and shown(4 * t1, "3.42"))
check("標準7(3) 遅れ 2.98・6.98年、差 4.0年 = 10 × 0.40", shown(TB - aB, "2.98") and shown(TC - aC, "6.98") and close((TC - aC) - (TB - aB), 4.0, 1e-9))
check("標準7(3) 1年あたりの遅れ 0.15年・0.40年", shown(1 - t1, "0.15") and close(1 - .6, .4))
xx = quad(lambda t: beta7(t, 3), 0, 5, points=[1, 4])[0] - quad(lambda t: beta7(t, 3), 5, 10, points=[6, 9])[0]
check("標準7(4) 行きと帰りの距離が等しく、B は A のところへ戻る", abs(xx) < 1e-8)
check("標準7 極限 等速の部分の遅れ 2.4年（B）、6.4年（C）", close(6 * .4, 2.4) and close(16 * .4, 6.4))
r = lambda t: math.sqrt(1 - beta7(t, 3) ** 2)  # noqa: E731
check("標準7 数値 15/17 = 0.882、下 0.841 < 0.855 < 上 0.882、曲線は上にふくらむ", close(r(.5), 15 / 17) and shown(15 / 17, "0.882") and shown((1 + 2 * 15 / 17 + .6) / 4, "0.841") and .841 < t1 < .882 and all(r(t - .02) + r(t + .02) < 2 * r(t) for t in np.linspace(.03, .97, 40)))
check("標準7 誤り1 0.427年、B 5.31年 < 6.0年", shown(t1 / 2, "0.427") and shown(2 * t1 + 3.6, "5.31"))
vm = quad(lambda t: beta7(t, 3), 0, 1)[0]
check("標準7 誤り2 平均の速さ 0.446c、0.895年 > 0.882年", shown(vm, "0.446") and shown(math.sqrt(1 - vm * vm), "0.895"))
check("標準7 誤り3 6.0年・12.0年なら遅れ 4.0・8.0年で差は同じ 4.0年", close((20 - 12) - (10 - 6), 4))

# ── 標準8　動く斜めの筒の中を進む光 ─────────────────────────────
b = .6
ent = lambda t: (b * t, 0.0)  # noqa: E731
xe0 = brentq(lambda X: L(b, 0, X)[1] - 3.0, 0, 10)          # S の時刻0 に出口（x′ = 3.0）がいる場所
check("標準8(1) 横 2.4 m・縦 4.0 m、tanθ = 5/3、59.0°（S′ では 53.1°）", close(xe0, 2.4) and close(4 / 2.4, 5 / 3) and shown(deg(math.atan(5 / 3)), "59.0") and shown(deg(math.acos(.6)), "53.1") and close(g(b) * 4 / 3, 5 / 3))
u8 = add((.6, .8), b)
check("標準8(2) (15/17, 8/17)c、速さ c、tanα = 8/15、28.1°", close(u8[0], 15 / 17) and close(u8[1], 8 / 17) and close(math.hypot(*u8), 1) and shown(deg(math.atan(8 / 15)), "28.1"))
check("標準8(3) どの時刻でも、入口から見た光の傾きは 5/3（24/85、40/85）", all(close(u8[1] * t / (u8[0] * t - b * t), 5 / 3) for t in (1, 4.25, 8.5)) and close(u8[0] - b, 24 / 85) and close(u8[1], 40 / 85))
t8 = 4.0 / u8[1]
check("標準8(3) 図2 ct = 8.5 m、光 7.5 m、出口 5.1 + 2.4 = 7.5 m、途中（4.25 m）は光 (3.75, 2.0)・入口 2.55 m", close(t8, 8.5) and close(u8[0] * t8, 7.5) and close(b * t8 + xe0, 7.5) and close(b * t8, 5.1) and close(u8[0] * 4.25, 3.75) and close(u8[1] * 4.25, 2) and close(b * 4.25, 2.55) and close(2.55 + 1.2, 3.75))
check("標準8 数値 1.25 × (5.0 + 0.60 × 3.0) = 8.5 m（S′ から）", close(L(-b, 5.0, 3.0)[0], 8.5))
for q0 in (.4, 1.0, 1.4):
    q = 1e-4
    v = add((math.cos(q0), math.sin(q0)), q)
    d = math.atan(g(q) * math.tan(q0)) - math.atan2(v[1], v[0])
    check(f"標準8(4) θ0 = {q0} rad：θ − α ≈ β sinθ0、筒の変化は β² の大きさ", close(d, q * math.sin(q0), 1e-3) and abs(math.atan(g(q) * math.tan(q0)) - q0) < q * q)
v = add((-math.cos(1.0), -math.sin(1.0)), 1e-3)            # 望遠鏡：S′ で筒（向き 1.0 rad）を下りる光
star = math.atan2(-v[1], -v[0])                             # S での星の向き
check("標準8(4) 望遠鏡 筒の上の端は、S での星の向きより地球の進む向き（+x）へ倒れている", 1.0 < star and close(star - 1.0, 1e-3 * math.sin(1.0), 1e-2))
v = add((0, 1), .3)
check("標準8 極限 立った筒は立ったまま、光は cosα = β", close(v[0], .3))
check("標準8 誤り1 3.75 m、8.85 m", close(3 * 1.25, 3.75) and close(5.1 + 3.75, 8.85))
check("標準8 誤り2 c cos59.0° = 0.51c < 0.60c", shown(math.cos(math.atan(5 / 3)), "0.51"))
check("標準8 誤り3 u_y = 0.59c、速さ 1.06c", shown(.8 / 1.36, "0.59") and shown(math.hypot(15 / 17, .8 / 1.36), "1.06"))
vv = 1e-3
check("標準8 もう一歩 雨の向き arctan(V/w) と光の向き arcsin β は β の1次まで同じ、雨の速さは β² だけ大きい", close(math.atan(vv), math.asin(vv), 1e-5) and close(math.hypot(1, vv) - 1, vv * vv / 2, 1e-3))

# ── 標準9　動くガラス板は、光をどれだけ遅らせるか ───────────────────────


def slab(n, d, b):
    """S で、板の中を速さ u で進む光が、逃げる出口の面に追いつく時刻と場所を解き、真空の光との差を返す。"""
    u = add((1 / n, 0), b)[0]
    t = brentq(lambda t: u * t - (d / g(b) + b * t), 0, 1e6)
    return t, u * t, t - u * t


bad = 0
for _ in range(200):
    n, d, b = random.uniform(1.05, 3), random.uniform(.1, 3), random.uniform(-.9, .9)
    t, X, cT = slab(n, d, b)
    e = L(-b, n * d, d)
    fp = math.sqrt((1 - b) / (1 + b))
    bad += not (close(t, e[0], 1e-7) and close(X, e[1], 1e-7) and close(cT, (n - 1) * d * fp, 1e-6) and close(t, g(b) * d * (n + b), 1e-7) and close(X, g(b) * d * (1 + b * n), 1e-7) and close(1 * cT, fp * (n - 1) * d, 1e-6))
check("標準9(1)〜(3) 乱数200組：追いつく計算と変換が一致、T = (n−1)d/c √((1−β)/(1+β))、fT = f′T′", bad == 0)
check("標準9(3) 0.50 × 1.2 cm / 6.0×10⁻⁷ m = 1.0×10⁴ 本", close(.5 * 1.2e-2 / 6e-7, 1e4))
check("標準9(3) 300 m/s で 0.010 本減る（近似なしで）", shown(1e4 * (1 - math.sqrt((1 - 1e-6) / (1 + 1e-6))), "0.010"))
check("標準9(4) 30 km/s で 1.0 本。光源も動けば √ が打ち消し合って 0 本", shown(1e4 * (1 - math.sqrt((1 - 1e-4) / (1 + 1e-4))), "1.0") and close(math.sqrt(1.3 / .7) * slab(1.5, 1, .3)[2], .5, 1e-9))
t, X, cT = slab(2.0, 1.0, .3)
check("標準9 図1・数値 γ = 1.048、ct = 2.41、x = 1.68、差 0.73、√(0.70/1.30) = 0.73", shown(g(.3), "1.048") and shown(t, "2.41") and shown(X, "1.68") and shown(cT, "0.73") and shown(math.sqrt(.7 / 1.3), "0.73"))
check("標準9 極限 n = 1 で 0、β = 0 で (n−1)d、β → 1 で 0", close(slab(1.0000001, 1, .5)[2], 0, abs_=1e-6) and close(slab(1.5, 1, 1e-9)[2], .5, 1e-6) and slab(1.5, 1, .9999)[2] < .01)
check("標準9 誤り1 縞の変化 5×10⁻⁹ 本", close(1e4 * (1 - sp.sqrt(1 - sp.Rational(1, 10**12))).evalf(30), 5e-9, 1e-6))
q = .3
check("標準9 誤り2 n = 1 でも遅れが γβ(1+β)d/c", close(g(q) * (1 + q) - 1 / g(q), g(q) * q * (1 + q)))

# ── 標準10　回る円板の上の送り手と受け手（半径1、c = 1） ───────────────────
b10 = .6
rim = lambda t, a: np.array([math.cos(b10 * t + a), math.sin(b10 * t + a)])  # noqa: E731


def arrive(t0_, src, a):
    return brentq(lambda t: np.linalg.norm(rim(t, a) - src) - (t - t0_), t0_ + 1e-12, t0_ + 10)


e_, O = 1e-4, np.zeros(2)
dcr = (arrive(.3 + e_, O, .7) - arrive(.3, O, .7)) / e_
check("標準10(1) O → P：S の間隔は同じ、P の時計で γf₀ = 1.25f₀", close(dcr, 1, 1e-6) and close(1 / (dcr / g(b10)), 1.25, 1e-6))
drc = ((.3 + g(b10) * e_ + 1) - (.3 + 1)) / e_
check("標準10(1) P → O：f₀/γ = 0.80f₀", close(1 / drc, .8, 1e-8))
for a1 in (pi / 3, .9, 2.3, pi, 5.0):
    dS = g(b10) * e_                                  # P の時計で e_ の間隔
    dr = arrive(.3 + dS, rim(.3 + dS, 0), a1) - arrive(.3, rim(.3, 0), a1)
    check(f"標準10(2) P → Q（角の差 {a1:.2f} rad）：f₀ のまま", close(dr / g(b10) / e_, 1, 1e-6))
uP = (add((0, -1), 0)[0], 0)
wv = add((0, 1), -b10)                                # P の動く向きを x とし、それに垂直な光を P の系へ
check("標準10(3) その瞬間の P の系で、光の O の動く向き（−x）の成分は β、cosθ = β、f = f₀/(γ(1−β²)) = γf₀", close(-wv[0], b10) and close(math.hypot(*wv), 1) and close(1 / (g(b10) * (1 - b10 * b10)), g(b10)))
be = sp.Rational(1, 10**6)
check("標準10(4) γ − 1 = 5.0×10⁻¹³、480回転/s、0.628 m、200万倍", close(((1 - be**2) ** sp.Rational(-1, 2) - 1).evalf(40), 5.0e-13, 1e-6) and round(300 / (2 * pi * .1) / 10) * 10 == 480 and shown(2 * pi * .1, "0.628") and close(1e-6 / 5e-13, 2e6))
check("標準10(4) まっすぐ遠ざかると 1.0×10⁻⁶ 下がる", close(1 - math.sqrt((1 - 1e-6) / (1 + 1e-6)), 1e-6, 1e-5))
check("標準10 確かめ 1.25 × 0.80 = 1、誤り1 1/γ² = 0.64", close(1.25 * .8, 1) and close(1 / g(b10) ** 2, .64))
vr = add((.6, 0), .6)[0]
check("標準10 誤り2 向かい合う2点の速さの合成から 0.47f₀（半分以上の山が消える）", shown(1 / g(vr), "0.47") and 1 - 1 / g(vr) > .5)
check("標準10 誤り3 1 + β = 1.60、1 + β²/2 = 1.18", close(1 + .6, 1.6) and close(1 + .18, 1.18))
a10 = brentq(lambda a: 2 * math.sin((pi / 3 + a) / 2) - a / .5, .1, 3)
check("標準10 図2 β = 0.5、角の差 60° で、Q は 45.7° 回ったところで受ける", shown(deg(a10), "45.7"))

sys.exit(0 if ok_all else 1)
