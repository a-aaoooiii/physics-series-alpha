#!/usr/bin/env python3
"""問題集 第29巻「特殊相対論Ⅰ」基本1〜9 の検算。
問題文・解説・確かめ・よくある誤り・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と数値
（できごとの座標を直接ローレンツ変換する、音や光を追いかけて着く時刻を解く、など）で確かめる。
各行が OK か NG で始まる。1つでも NG なら終了コード 1。
使い方: python3 -B ja/problems/p29/checks/check_p29_kihon.py"""
import math
import sys
from decimal import ROUND_CEILING, ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.optimize import brentq

pi = math.pi
C = 3.0e8
ok_all = True
R = sp.Rational


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


def close(a, b, tol=1e-9):
    return abs(float(a) - float(b)) <= tol * max(1.0, abs(float(b)))


def shown(exact, text):
    """解説に書いた丸めた値 text が、丸める前の値 exact を同じけた数で丸めたものか（指数のある値は "5.0e-9" の形）"""
    v = Decimal(str(sp.N(sp.sympify(exact), 30)))
    m, _, e = text.partition("e")
    if e:
        v = v.scaleb(-int(e))
    return v.quantize(Decimal(m), rounding=ROUND_HALF_UP) == Decimal(m)


def gam(b):
    return 1 / math.sqrt(1 - b * b)


def lor(b, ct, x):
    """S の (ct, x) を、+x へ β で動く S′ の (ct′, x′) に"""
    g = gam(b)
    return g * (ct - b * x), g * (x - b * ct)


def lorR(b, ct, x):
    """有理数のまま（γ が分数になる β だけ）"""
    g = 1 / sp.sqrt(1 - b * b)
    return sp.nsimplify(g * (ct - b * x)), sp.nsimplify(g * (x - b * ct))


# ── 基本1　2つの往復の時間から、風を知る ─────────────────
L, cs, w = sp.symbols("L c_s w", positive=True)
tpar = L / (cs + w) + L / (cs - w)
tper = 2 * L / sp.sqrt(cs**2 - w**2)
check("基本1(1) t∥ = 2L c_s/(c_s² − w²)", zero(tpar - 2 * L * cs / (cs**2 - w**2)))
check("基本1(1) 比の2乗 (t⊥/t∥)² = 1 − w²/c_s²", zero((tper / tpar) ** 2 - (1 - w**2 / cs**2)))
rt = R("0.120") / R("0.125")
wr = sp.sqrt(1 - rt**2)
check("基本1(1) 比 0.96、2乗 0.9216、1 − 0.9216 = 0.0784、w/c_s = 0.28", rt == R("0.96") and rt**2 == R("0.9216") and 1 - rt**2 == R("0.0784") and wr == R("0.28"))
csv = 2 * R("19.6") / (rt * R("0.120"))
wv = wr * csv
check("基本1(1) c_s ≈ 340 m/s、w ≈ 95 m/s", shown(csv, "340") and shown(wv, "95"))


csf, wf = float(csv), float(wv)
go, back = 19.6 / (csf + wf), 19.6 / (csf - wf)
check("基本1 確かめ 行き 436 m/s で 0.045 s、帰り 245 m/s で 0.080 s、合わせて 0.125 s", shown(csf + wf, "436") and shown(csf - wf, "245") and close(go, 0.045) and close(back, 0.080) and close(go + back, 0.125))
# 直角な道：空気に対する向きの角 a を、横ずれが0になるように数で探す
a = brentq(lambda a: csf * math.cos(a) + wf, pi / 2, pi)
check("基本1(1) 直角な道：横ずれのない向きを数で探すと、往復 0.120 s", close(2 * 19.6 / (csf * math.sin(a)), 0.120))
check("基本1(2) 30/√20 ≈ 6.7 km/s、√20 ≈ 4.47", shown(30 / sp.sqrt(20), "6.7") and shown(sp.sqrt(20), "4.47"))
check("基本1(2) 半年後は 60 − 6.7 ≈ 53 km/s 以上（向きをどう選んでも）", shown(60 - 30 / sp.sqrt(20), "53") and min(math.hypot(60 - 6.708 * math.cos(q), 6.708 * math.sin(q)) for q in np.linspace(0, 2 * pi, 2001)) > 53)
check("基本1(2) 予想される縞は (53/30)² ≈ 3 倍", shown(R(53, 30) ** 2, "3"))
check("基本1 確かめ w → 0 で2つの時間は 2L/c_s、比は1", zero(sp.limit(tpar, w, 0) - 2 * L / cs) and zero(sp.limit(tper, w, 0) - 2 * L / cs))
check("基本1 誤り1 2L/c_s ≈ 0.115 s（0.120 s よりも短い）", shown(2 * R("19.6") / csv, "0.115") and 2 * R("19.6") / csv < R("0.120"))
cw = 2 * R("19.6") / R("0.120")
ww = sp.sqrt(cw**2 - 2 * R("19.6") * cw / R("0.125"))
check("基本1 誤り2 c_s ≈ 327 m/s、w ≈ 65 m/s で、風の向きの道は 0.125 s に戻ってしまう（数だけでは気づけない）", shown(cw, "327") and shown(ww, "65") and close(tpar.subs({L: R("19.6"), cs: cw, w: ww}), 0.125))
check("基本1 もう一歩 w = (L/2)(1/0.045 − 1/0.080) ≈ 95 m/s", shown(R("19.6") / 2 * (1 / R("0.045") - 1 / R("0.080")), "95") and zero(L / 2 * ((cs + w) / L - (cs - w) / L) - w))

# ── 基本2　光の速さに、星の速さが足されるとしたら ───────────
D, v, day = 9.0e17, 3.0e4, 8.64e4
P = 10 * day
exact = D / (C - v) - D / (C + v)
A = D * v / C**2 / day
check("基本2(1) 差 2Dv/c² = 6.0×10⁵ s（1/(c ∓ v) のままの差とも 10⁻⁷ の割合で一致）、約 6.9 日（6.94）", close(2 * D * v / C**2, 6.0e5) and abs(exact / 6.0e5 - 1) < 1e-7 and shown(2 * A, "6.9") and shown(2 * A, "6.94"))
check("基本2(1) ε = v/c = 1.0×10⁻⁴", close(v / C, 1.0e-4))
check("基本2 円の半径 vP/(2π) を光が進む時間は約14 s で、日の単位では無視できる", 13 < v * P / (2 * pi) / C < 15)


def arrive(t):
    """時刻 t（日）に出た光の T − D/c（日）。近似せずに D/(c + v cos) で計算する"""
    vr = v * math.cos(2 * pi * t / 10)
    return t + (D / (C + vr) - D / C) / day


tab = [(0, "-3.5"), (2.5, "2.5"), (5, "8.5"), (7.5, "7.5"), (10, "6.5"), (12.5, "12.5"), (15, "18.5")]
check("基本2(2) 表 −3.5, 2.5, 8.5, 7.5, 6.5, 12.5, 18.5 日（近似しない計算）", all(shown(round(arrive(t), 9), s) for t, s in tab))
check("基本2(2) Dv/c² = 3.0×10⁵ s ≈ 3.5 日", close(D * v / C**2, 3.0e5) and shown(A, "3.5"))
check("基本2(2) 近づくときの光が約 1.9 日先に着く（6.94 − 5.0。表の丸めた値の差は 8.5 − 6.5 = 2.0）", shown(arrive(5) - arrive(10), "1.9") and shown(2 * A - 5, "1.9") and shown(2 * A, "6.94") and close(8.5 - 6.5, 2.0))
dec = np.array([arrive(t) for t in np.linspace(5.8, 9.2, 200)])
check("基本2(2) 図1：5日と10日のあいだで曲線が下がる区間がある", np.all(np.diff(dec) < 0))
ts = np.linspace(-20, 30, 500001)
arr = ts - A * np.cos(2 * pi * ts / 10)


def nimg(h):
    return int(np.sum(np.diff(np.sign(arr - h)) != 0))


roots = [ts[i] for i in np.where(np.diff(np.sign(arr - 7.50001)) != 0)[0]]
check("基本2(2) 高さ 7.5 日で3回交わり、t ≈ 4.3, 7.5, 10.7 日（図の橙の丸 4.335, 7.5, 10.665）", len(roots) == 3 and [round(float(r), 1) for r in roots] == [4.3, 7.5, 10.7] and all(abs(r - q) < 0.005 for r, q in zip(roots, (4.335, 7.5, 10.665))))
s0 = brentq(lambda t: 1 + A * 2 * pi / 10 * math.sin(2 * pi * t / 10), 5, 6.5)
s1 = brentq(lambda t: 1 + A * 2 * pi / 10 * math.sin(2 * pi * t / 10), 8.5, 10)
hi, lo = s0 - A * math.cos(2 * pi * s0 / 10), s1 - A * math.cos(2 * pi * s1 / 10)
check("基本2(2) 3つ届く範囲は 6.16〜8.84 日（図の帯。およそ 6 日から 9 日）", abs(lo - 6.158) < 0.002 and abs(hi - 8.842) < 0.002 and nimg(6.0) == 1 and nimg(6.3) == 3 and nimg(8.7) == 3 and nimg(9.0) == 1)
kap = 0.10 / (2 * A)
check("基本2(3) κ < 0.10/6.94 ≈ 0.0144、切り上げて 0.015", shown(kap, "0.0144") and Decimal(str(kap)).quantize(Decimal("0.001"), rounding=ROUND_CEILING) == Decimal("0.015"))
check("基本2(3) 届く間隔は 5 日 − κ·6.94 日（κ = 0.0144 で 4.90 日）", abs((5 - 2 * A * kap) - 4.90) < 1e-9)
check("基本2 確かめ D/c = 3.0×10⁹ s ≈ 95 年、その1万分の1が Dv/c²", close(D / C, 3.0e9) and shown(D / C / 3.156e7, "95") and close(D / C * 1e-4, D * v / C**2))
check("基本2 D は約95光年（1光年 9.461×10¹⁵ m）", shown(D / 9.461e15, "95"))
check("基本2 誤り2 D/(2v) = 1.5×10¹³ s、およそ48万年", close(D / (2 * v), 1.5e13) and shown(D / (2 * v) / 3.156e7 / 1e4, "48"))
crit = 2 * pi * D * v / (C**2 * P)
check("基本2 もう一歩 2πDv/(c²P) ≈ 2.2、1になる距離は約44光年", shown(crit, "2.2") and shown(D / crit / 9.461e15, "44"))

# ── 基本3　時計を運ぶか、光でそろえるか ─────────────────
D3 = R(3) * 10**6
c_ = R(3) * 10**8
u, Ds, cc = sp.symbols("u D c", positive=True)
delta = Ds / u * (1 - sp.sqrt(1 - u**2 / cc**2))
check("基本3(1) 遅れの1次の項は Du/(2c²)", zero(sp.series(delta, u, 0, 3).removeO() - Ds * u / (2 * cc**2)))


def lag(uu):
    return sp.N(delta.subs({Ds: D3, cc: c_, u: uu}), 40)


check("基本3(1) 300 m/s で 5.0×10⁻⁹ s、30 m/s で 5.0×10⁻¹⁰ s（近似なしの値を丸めて）", shown(lag(300), "5.0e-9") and shown(lag(30), "5.0e-10"))
check("基本3(2) かかる時間 1.0×10⁴ s、1.0×10⁵ s", D3 / 300 == 10**4 and D3 / 30 == 10**5)
check("基本3(2) 速さ1/10 → 時間10倍、1 s あたりの遅れ 1/100、積 1/10", abs(lag(30) / lag(300) - R(1, 10)) < 1e-10)
u6 = R("0.60") * c_
t6 = D3 / u6
check("基本3(3) 1.8×10⁸ m/s、16.7 ms、13.3 ms、3.3 ms", u6 == 18 * 10**7 and shown(t6 * 1000, "16.7") and shown(t6 * R("0.80") * 1000, "13.3") and shown(lag(u6) * 1000, "3.3"))
check("基本3(3) 近似の式では 3.0 ms（1割ほど小さい）", D3 * u6 / (2 * c_**2) * 1000 == 3 and shown(3 / (lag(u6) * 1000), "0.9"))
check("基本3 確かめ δ = (Du/c²)/(1 + √(1 − u²/c²))、0.60c では 6.0/1.8 ms", zero(sp.simplify(delta - (Ds * u / cc**2) / (1 + sp.sqrt(1 - u**2 / cc**2)))) and close(lag(u6) * 1000, 6.0 / 1.8))
check("基本3 誤り2 平方根を忘れると 1.0×10⁻⁸ s と 0.36×16.7 = 6.0 ms。(1) の誤った式も 6.0 ms で、比べても気づけない", close(D3 * 300 / c_**2, 1.0e-8) and shown(R("0.36") * t6 * 1000, "6.0") and D3 * u6 / c_**2 == R("0.36") * t6)
aB = Ds * u / cc**2  # 運ぶ時計の系で、出発と同時（t″ = 0）の B の読み。S では t = u x/c² の線の上
trip = Ds / u * sp.sqrt(1 - u**2 / cc**2)  # 運ぶ時計が進む時間
check("基本3(1) 運ぶ時計の系：出発のとき B は Du/c² だけ先で、途中は 1/γ 倍しか進まない。着いたときの差は同じ δ", zero(sp.simplify(aB + trip * sp.sqrt(1 - u**2 / cc**2) - Ds / u)) and zero(sp.simplify(aB - trip * (1 - sp.sqrt(1 - u**2 / cc**2)) - delta)) and aB.subs({Ds: 1, u: R(3, 5), cc: 1}) > (trip * (1 - sp.sqrt(1 - u**2 / cc**2))).subs({Ds: 1, u: R(3, 5), cc: 1}))
check("基本3 もう一歩 往復で Du/c² = 1.0×10⁻⁸ s", close(2 * lag(300), 1.0e-8, 1e-9))

# ── 基本4　同時に光った2つのランプ ───────────────────
check("基本4(1) 25 − 16 = 9、c|Δt′| = 3.0 m、時間で 1.0×10⁻⁸ s", math.sqrt(5.0**2 - 4.0**2) == 3.0 and close(3.0 / C, 1.0e-8))
sol = sp.solve(sp.Eq(4 / sp.sqrt(1 - sp.Symbol("b") ** 2), 5), sp.Symbol("b"))
check("基本4(2) γ = 5/4 となる β は ±3/5", sorted(sol) == [R(-3, 5), R(3, 5)])
check("基本4(2) β = +0.60 で cΔt′ = −3.0（前が先）、β = −0.60 で +3.0（後ろが先）、Δx′ = 5.0", lorR(R(3, 5), 0, 4) == (-3, 5) and lorR(R(-3, 5), 0, 4) == (3, 5))
check("基本4(3) β = ±0.80 で (20/3, ∓16/3) ≈ (6.7, ∓5.3)", lorR(R(4, 5), 0, 4) == (R(-16, 3), R(20, 3)) and lorR(R(-4, 5), 0, 4) == (R(16, 3), R(20, 3)) and shown(R(20, 3), "6.7") and shown(R(16, 3), "5.3"))
bs = np.linspace(-0.999, 0.999, 1999)
pts = [lor(b, 0, 4.0) for b in bs]
check("基本4(3) どの β でも双曲線 Δx′² − (cΔt′)² = 16 の上。Δx′ が最小（4.0）なのは β = 0", all(close(x * x - ct * ct, 16, 1e-7) for ct, x in pts) and abs(bs[int(np.argmin([x for _, x in pts]))]) < 1e-9)
check("基本4(4) 棒は S′ で 4.0/γ = 3.2 m", close(4.0 / gam(0.6), 3.2))
# S′ で同時に両端を読む：棒の両端 x = 0, 4 の世界線で ct′ = 0 の点
ctB = brentq(lambda ct: lor(0.6, ct, 4.0)[0], -10, 10)
check("基本4(4) S′ で同時に両端を読むと 3.2 m（世界線から直接）", close(lor(0.6, ctB, 4.0)[1] - 0, 3.2))
check("基本4 確かめ 0.60 × 3.0 = 1.8、3.2 + 1.8 = 5.0", close(0.60 * 3.0, 1.8) and close(3.2 + 1.8, 5.0))
check("基本4 誤り1 5.0 = 4.0/γ とすると γ = 0.80 < 1。誤り2 16 − 25 = −9.0", close(4.0 / 5.0, 0.80) and 16 - 25 == -9)
check("基本4 もう一歩 同じ場所の2つのできごとの時間の差は、動く系で γ 倍（最小は β = 0）", all(lor(b, 1.0, 0)[0] >= 1.0 for b in bs) and close(lor(0.6, 1.0, 0)[0], 1.25))

# ── 基本5　5年で12光年 ───────────────────────────
T, be = sp.symbols("T beta", positive=True)
s5 = sp.solve([sp.Eq(be * T, 12), sp.Eq(T**2 - (be * T) ** 2, 25)], [T, be], dict=True)
check("基本5(1) T = 13 年、β = 12/13、γ = 13/5 = 2.6（解は1つ）", len(s5) == 1 and s5[0][T] == 13 and s5[0][be] == R(12, 13) and 1 / sp.sqrt(1 - R(12, 13) ** 2) == R(13, 5) and R(13, 5) == R("2.6"))
check("基本5(2) 距離 60/13 ≈ 4.6 光年、12/13 で割ると5年", 12 / R(13, 5) == R(60, 13) and shown(R(60, 13), "4.6") and R(60, 13) / R(12, 13) == 5)
check("基本5(2) できごとを直接変換：星を通りすぎるできごと (13, 12) は船の系で (5, 0)", lorR(R(12, 13), 13, 12) == (5, 0))
check("基本5(3) 12/5 = 2.4 = γβ、船の系でも (60/13)/5 = 12/13", R(12, 5) == R(13, 5) * R(12, 13) == R("2.4") and R(60, 13) / 5 == R(12, 13))
gb = 1.0e5 / 20
G = math.sqrt(1 + gb**2)
bb = gb / G
check("基本5(4) γβ = 5.0×10³、γ ≈ 5.0×10³、1 − β ≈ 2.0×10⁻⁸（近似なしの値を丸めて）、地球では約10万年", close(gb, 5.0e3) and shown(G, "5.0e3") and shown(1 / (G**2 * (1 + bb)), "2.0e-8") and shown(1.0e5 / bb, "1.0e5"))
check("基本5 確かめ 10万年 ÷ 5.0×10³ = 20 年、不変間隔 −13² + 12² = −25 = −5²", close(1.0e5 / 5.0e3, 20) and -(13**2) + 12**2 == -25 == -(5**2))
check("基本5 誤り1 (60/13)/13 ≈ 0.36、12/13 ≈ 0.92。誤り2 12/13 × 13 = 12 光年", shown(R(60, 13) / 13, "0.36") and shown(R(12, 13), "0.92") and R(12, 13) * 13 == 12)

# ── 基本6　いっせいに落ちる棒を、走りながら測る ─────────────
V, up, L0 = 0.60, 0.40, 3.0
g6 = gam(V)


def back_to_S(ctp, xp):
    return g6 * (ctp + V * xp), g6 * (xp + V * ctp)


check("基本6(2) 直接の確かめ：後ろの端は ct = 0、前の端は ct = 2.25 m（7.5×10⁻⁹ s）", close(back_to_S(0, 0)[0], 0) and close(back_to_S(0, L0)[0], 2.25) and shown(2.25 / C, "7.5e-9") and close(g6, 1.25))
ctp = brentq(lambda q: back_to_S(q, L0)[0], -10, 10)
xF, yF = back_to_S(ctp, L0)[1], -up * ctp
check("基本6(1) S で t = 0 の前の端：ct′ = −1.8 m、x = 2.4 m、y = 0.72 m、傾き 0.30", close(ctp, -1.8) and close(xF, 2.4) and close(yF, 0.72) and close(yF / xF, 0.30) and close(1.25 * 1.92, 2.4))
# S での前の端の動きを、世界線の2点から出す
q1, q2 = -3.0, -1.0
(t1_, x1_), (t2_, x2_) = back_to_S(q1, L0), back_to_S(q2, L0)
vy, vx = (-up * q2 + up * q1) / (t2_ - t1_), (x2_ - x1_) / (t2_ - t1_)
check("基本6(2) 前の端は S で落ちる速さ 0.32c（横は 0.60c）、0.72 m を落ちるのに ct = 2.25 m（7.5×10⁻⁹ s）", close(vy, -0.32) and close(vx, 0.60) and close(yF / -vy, 2.25) and shown(yF / -vy / C, "7.5e-9"))
check("基本6 図1 前の端は x = 2.4 + 0.60 × 2.25 = 3.75 m で床に着く", close(xF + vx * 2.25, 3.75) and close(back_to_S(0, L0)[1], 3.75))
xs = np.linspace(0, L0, 7)
shape = [(back_to_S(-V * xp, xp)[1], up * V * xp) for xp in xs]
check("基本6(3) 棒の途中の点も一直線の上（y = 0.30 x、x = x′/γ）", all(close(y, 0.30 * x) and close(x, xp / g6) for (x, y), xp in zip(shape, xs)))
b30 = 30 / C
check("基本6(3) V = u′ = 30 m/s で傾き 1.0×10⁻¹⁴、1 km の棒で 1.0×10⁻¹¹ m（原子の大きさ 10⁻¹⁰ m より小さい）", shown(gam(b30) * b30 * b30, "1.0e-14") and close(1000 * b30 * b30, 1.0e-11) and 1000 * b30 * b30 < 1e-10)
check("基本6 確かめ V → 0、u′ → 0 で傾き0", all(abs(gam(vv) * uu * vv) < 1e-6 for vv, uu in ((1e-7, 0.4), (0.6, 1e-7))))
check("基本6 誤り2 0.72/0.40 = 1.8 m（直接の 2.25 m と合わない）", close(yF / up, 1.8) and not close(yF / up, back_to_S(0, L0)[0]))
mid = 1.0  # S で ct = 1.0 m の棒：後ろの部分は床、前の部分はまだ空中
ys = [max(0.0, -up * (mid / g6 - V * xp)) for xp in np.linspace(0, L0, 301)]
check("基本6 もう一歩 S で ct = 1.0 m の棒は、後ろが床に寝て前が浮いた、折れ曲がった形", ys[0] == 0 and ys[100] == 0 and ys[-1] > 0.3)

# ── 基本7　どちらも「相手の物差しが短い」と言う ─────────────
b7 = R(3, 5)
check("基本7(1) 棒2の右端 x = 0.80 + 0.60ct はいつも x′ = 1.0、左端 x = 0.60ct は x′ = 0", all(lorR(b7, q, R(4, 5) + b7 * q)[1] == 1 and lorR(b7, q, b7 * q)[1] == 0 for q in (R(-3, 5), R(0), R(1, 3), R(1))))
check("基本7(2) B (ct, x) = (0.60, 1.0) は ct′ = 0、x′ = 0.80", lorR(b7, R(3, 5), 1) == (0, R(4, 5)) and R("1.25") * R("0.64") == R("0.80"))
ctM = (1 - R(4, 5)) / b7
check("基本7(3) M は S で ct = 1/3 m、S′ で ct′ = −1/3 m、x′ = 1.0 m", ctM == R(1, 3) and lorR(b7, ctM, 1) == (R(-1, 3), 1) and R("1.25") * R(-4, 15) == R(-1, 3) and R(1, 3) - R("0.60") == R(-4, 15))
check("基本7(3) M は S の同時の線 ct = 0 より上、S′ の同時の線 ct = 0.60x より下", 0 < ctM < b7 * 1)
check("基本7(3) S′ で棒1は左へ 0.60c で動き、時刻0に右端は x′ = 0.80 で棒2の右端 1.0 より手前（すでに通りすぎた）", lorR(b7, R(3, 5), 1)[1] < 1 and (lorR(b7, R(1), 1)[1] - lorR(b7, R(0), 1)[1]) / (lorR(b7, R(1), 1)[0] - lorR(b7, R(0), 1)[0]) == -b7)
check("基本7 確かめ 不変間隔は両方の系で 8/9 m²", 1 - ctM**2 == R(8, 9) and lorR(b7, ctM, 1)[1] ** 2 - lorR(b7, ctM, 1)[0] ** 2 == R(8, 9))
check("基本7 誤り1 x = 1.0 + 0.60ct とすると、右端も ct = 0 で重なる", sp.solve(sp.Eq(1 + b7 * T.subs(T, sp.Symbol("q")), 1), sp.Symbol("q")) == [0])
check("基本7 誤り2 √(1.0² + 0.60²) ≈ 1.17 m は、1.0 m より長く、(2) の 0.80 m とも合わない", shown(sp.sqrt(1 + R(9, 25)), "1.17") and sp.sqrt(1 + R(9, 25)) > 1 and lorR(b7, R(3, 5), 1)[1] == R(4, 5))
h = R(1, 3)
gh = 1 / sp.sqrt(1 - h**2)
check("基本7 もう一歩 β = 1/3 の系で O と M が同時、距離 √(8/9) ≈ 0.94 m、棒1は −c/3・棒2は +c/3 で、どちらも 0.94 m", sp.simplify(gh * (ctM - h)) == 0 and sp.simplify(gh * (1 - h * ctM) - sp.sqrt(R(8, 9))) == 0 and shown(sp.sqrt(R(8, 9)), "0.94") and (b7 - h) / (1 - b7 * h) == h and sp.simplify(1 / gh - sp.sqrt(R(8, 9))) == 0)

# ── 基本8　レーダーの2つの時刻 ──────────────────────
t1, t2, tt, xx = sp.symbols("t1 t2 t x", positive=True)
s8 = sp.solve([sp.Eq(xx, cc * (tt - t1)), sp.Eq(xx, cc * (t2 - tt))], [tt, xx], dict=True)[0]
check("基本8(1) 光の2本の式を連立すると t = (t1 + t2)/2、x = c(t2 − t1)/2", zero(s8[tt] - (t1 + t2) / 2) and zero(s8[xx] - cc * (t2 - t1) / 2))
check("基本8(2) (ct)² − x² = c²t1t2", zero((cc * s8[tt]) ** 2 - s8[xx] ** 2 - cc**2 * t1 * t2))


def radar(b, te):
    """x = βct の物体に、時刻 te（s）に光を出す。はね返る時刻、もどる時刻、物体の時計の読み"""
    t = brentq(lambda t: (t - te) - b * t, te, 1e4)
    return t, 2 * t - te, lor(b, t, b * t)[0]


r1, r2 = radar(0.60, 1.0), radar(0.60, 2.0)
check("基本8(2) 物体の時計は √(t1t2)（いろいろな β で、直接変換した値と一致）", all(close(radar(b, te)[2], math.sqrt(te * radar(b, te)[1])) for b in (0.1, 0.6, 0.95) for te in (1.0, 3.0)))
check("基本8(3) 1回目 2.5 s、もどり 4.0 s、時計 2.0 s、4.5×10⁸ m、β = 1.5/2.5 = 0.60", close(r1[0], 2.5) and close(r1[1], 4.0) and close(r1[2], 2.0) and close(1.5 * C, 4.5e8) and close(1.5 / 2.5, 0.60))
check("基本8(3) 2回目 5.0 s（x = 3.0）、もどり 8.0 s、時計 4.0 s", close(r2[0], 5.0) and close(0.6 * r2[0], 3.0) and close(r2[1], 8.0) and close(r2[2], 4.0))
check("基本8(4) 相加平均 ≥ 相乗平均、比は γ = 1.25、等号は t1 = t2（x = 0）", zero(((t1 + t2) / 2) ** 2 - t1 * t2 - (t1 - t2) ** 2 / 4) and close(2.5 / 2.0, gam(0.6)))
check("基本8 確かめ 2.5 × 0.80 = 2.0、5.0 × 0.80 = 4.0、√16 = 4.0", close(2.5 * 0.8, 2.0) and close(5 * 0.8, 4.0) and close(math.sqrt(16), 4.0))
rw = radar(0.375, 1.0)
check("基本8 誤り1 β = 1.5/4.0 = 0.375 なら、はね返るのは 1.6 s、もどるのは 2.2 s", close(1.5 / 4.0, 0.375) and close(rw[0], 1.6) and close(rw[1], 2.2))
check("基本8 もう一歩 物体の時計では 2.0 s と 4.0 s に届く（間隔2倍 = √(1.6/0.4)）、t2 = 4t1", close((r2[2] - r1[2]) / 1.0, 2.0) and close(math.sqrt(1.6 / 0.4), 2.0) and close(r1[1], 4 * 1.0))

# ── 基本9　通りすぎる光の色は、いつ変わるか ───────────────


def received(b, th, T0=1.0, dist=1e7):
    """光源（速さ β、周期 T0、c = 1）の続く2つの山が、θ の向きの遠くの観測者に届く間隔から f/f0 を出す"""
    ox, oy = dist * math.cos(th), dist * math.sin(th)
    dt = gam(b) * T0
    d0, d1 = math.hypot(ox, oy), math.hypot(ox - b * dt, oy)
    return T0 / (dt + (d1 - d0))


vals = {0: R(3), 60: R(1), 90: R("0.60"), 180: R(1, 3)}
check("基本9(1) 山を2つ飛ばして数えると 3、1、0.60、1/3", all(abs(received(0.8, math.radians(d)) - float(f)) < 1e-6 for d, f in vals.items()))
check("基本9(1) 式の値 0.60/0.20、0.60/0.60、0.60/1、0.60/1.80", all(R("0.60") / (1 - R("0.80") * sp.cos(sp.rad(d))) == f for d, f in vals.items()))
fs = [1 / (gam(0.8) * (1 - 0.8 * math.cos(q))) for q in np.linspace(0, pi, 500)]
check("基本9(1) θ とともに減り続ける", np.all(np.diff(fs) < 0))
check("基本9(2) f = f0 の向きを数で探すと cosθ = (1 − 1/γ)/β で、90° より手前", all(abs(math.cos(brentq(lambda q: 1 / (gam(b) * (1 - b * math.cos(q))) - 1, 0, pi)) - (1 - 1 / gam(b)) / b) < 1e-9 and (1 - 1 / gam(b)) / b > 0 for b in (0.1, 0.5, 0.8, 0.99)))
check("基本9(2) β = 0.80 で 0.40/0.80 = 0.50、60°", close((1 - 0.6) / 0.8, 0.5) and close(math.degrees(math.acos(0.5)), 60))
check("基本9(3) 音の式で f = f0 は 90° だけ（図の破線 v/c_s = 0.80 では、光は音の 0.60 倍）", close(1 / (1 - 0.8 * math.cos(pi / 2)), 1) and close(brentq(lambda q: 1 / (1 - 0.8 * math.cos(q)) - 1, 0.1, 3), pi / 2) and all(close(received(0.8, q) * (1 - 0.8 * math.cos(q)), 0.6, 1e-5) for q in (0.3, 1.0, 2.5)))
bs9 = sp.Symbol("b", positive=True)
check("基本9(4) cosθ の1次は β/2", zero(sp.series((1 - sp.sqrt(1 - bs9**2)) / bs9, bs9, 0, 3).removeO() - bs9 / 2))
q9 = R(1, 10**4)
dev = sp.asin((1 - sp.sqrt(1 - q9**2)) / q9)
check("基本9(4) 30 km/s で β = 1.0×10⁻⁴、ずれ 5.0×10⁻⁵ rad、およそ10秒角（1 rad = 2.06×10⁵ 秒角）", close(3.0e4 / C, 1e-4) and shown(sp.N(dev, 30), "5.0e-5") and shown(sp.N(dev * 206000, 30), "10") and shown(180 * 3600 / sp.pi, "2.06e5"))
check("基本9 確かめ β → 1 で cosθ → 1", (1 - 1 / gam(0.999999)) / 0.999999 > 0.998)
check("基本9 確かめ cosθ′ = (0.50 − 0.80)/(1 − 0.40) = −0.50（120°）、一般にも −cosθ", R(1, 2) - R(4, 5) == R(-3, 10) and R(-3, 10) / R(3, 5) == R(-1, 2) and all(abs((x - b) / (1 - b * x) + x) < 1e-9 for b in (0.2, 0.5, 0.9) for x in [(1 - 1 / gam(b)) / b]))
check("基本9 誤り2 cosθ = (1 − γ)/β ≈ −0.83、真横で γ f0 > f0", shown((1 - R(5, 3)) / R(4, 5), "-0.83") and gam(0.8) > 1)

sys.exit(0 if ok_all else 1)
