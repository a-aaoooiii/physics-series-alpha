#!/usr/bin/env python3
"""問題集 第30巻「特殊相対論Ⅱ」発展1〜5・総合1 の検算（丙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・もう一歩・図とヒントの中の数値を、解説の式をなぞらずに確かめる。
4元運動量の保存は、成分を数で変換して確かめ、運動は微分方程式の数値解、向きの平均は数値積分と乱数で確かめる。
「≈」の値は、丸める前の値を四捨五入して比べる（関数 rd）。
使い方: python3 -B ja/problems/p30/checks/check_p30_hatten.py   （各行が OK なら合格）"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp

pi = math.pi
C = 3.0e8
QE = 1.60e-19
EPS0 = 8.85e-12
YR = 3.16e7
ng = 0


def check(name, cond):
    global ng
    good = bool(cond)
    ng += not good
    print(("OK  " if good else "NG  ") + name)


def rd(x, s):
    """x を、文字列 s と同じ桁まで四捨五入すると s になるか（例 rd(5.053, "5.1")、rd(2.12e-9, "2.1e-9")）。"""
    t = Decimal(s)
    return Decimal(repr(float(x))).quantize(Decimal(1).scaleb(t.as_tuple().exponent), rounding=ROUND_HALF_UP) == t


def close(a, b, rel=1e-6, abs_=0.0):
    return abs(a - b) <= max(abs_, rel * abs(b))


def zero(x):
    return sp.simplify(sp.expand(x)) == 0


def boost(p, bt):
    """+x へ動く粒子の系から S へ（S は −x へ動く）：t' = γ(t + βx)、x' = γ(x + βt)"""
    g = 1 / math.sqrt(1 - bt * bt)
    return np.array([g * (p[0] + bt * p[1]), g * (p[1] + bt * p[0]), *p[2:]])


def dot(a, b):
    return -a[0] * b[0] + sum(x * y for x, y in zip(a[1:], b[1:]))


deg = math.degrees
rng = np.random.default_rng(30)

# ══ 発展1　飛びながら2つに分かれる粒子（c = 1、MeV） ══════════════════════
M, E = 135.0, 225.0
P = math.sqrt(E * E - M * M)
bt = P / E
check("発展1 (1) Pc = 180 MeV、β = 0.80", close(P, 180) and close(bt, 0.80))
a, b = E / 2, M / 2
ok_sum = ok_ell = ok_back = True
Es, psis = [], []
for al in np.linspace(0, 2 * pi, 721):
    k1 = boost(np.array([M / 2, M / 2 * math.cos(al), M / 2 * math.sin(al)]), bt)
    k2 = boost(np.array([M / 2, -M / 2 * math.cos(al), -M / 2 * math.sin(al)]), bt)
    r1, r2 = math.hypot(k1[1], k1[2]), math.hypot(P - k1[1], k1[2])
    ok_sum &= close(r1 + r2, E) and close(r2, k2[0]) and close(k1[1] + k2[1], P)
    ok_ell &= close(((k1[1] - P / 2) / a) ** 2 + (k1[2] / b) ** 2, 1, 1e-9)
    Es.append(k1[0])
    psis.append(math.acos(max(-1, min(1, (k1[1] * k2[1] + k1[2] * k2[2]) / (r1 * r2)))))
check("発展1 (1) 矢印の先から O と O′ までの距離の和は E/c（S へ変換した運動量で）", ok_sum)
check("発展1 (1) 中心 P/2、長半径 E/(2c) = 112.5、短半径 Mc/2 = 67.5 の楕円の上", ok_ell and a == 112.5 and b == 67.5)
for t in np.linspace(0, 6.2, 50):  # 逆：楕円の上のどの点も、保存則を満たす
    q = np.array([P / 2 + a * math.cos(t), b * math.sin(t)])
    ok_back &= close(np.hypot(*q) + np.hypot(P - q[0], q[1]), E)
check("発展1 (1) 逆に、楕円の上の点はどれも2つの保存則を満たす", ok_back)
check("発展1 (1) 離心率 P/E = β、前の端 202.5、後ろの端 22.5、OC = 90", close((P / 2) / a, bt) and close(P / 2 + a, 202.5) and close(a - P / 2, 22.5) and close(P / 2, 90))
check("発展1 (2) エネルギーの範囲 22.5〜202.5 MeV、幅 βE = Pc = 180", close(min(Es), 22.5) and close(max(Es), 202.5) and close(bt * E, 180))
u = rng.uniform(-1, 1, 400000)
Es_mc = E / 2 * (1 + bt * u)
vec = rng.normal(size=(400000, 3))
cosa = vec[:, 0] / np.linalg.norm(vec, axis=1)  # 球面で一様な向き
E1 = (M / 2) / math.sqrt(1 - bt**2) * (1 + bt * cosa)
hist = np.histogram(E1, bins=18, range=(22.5, 202.5))[0] / 400000
check("発展1 (2) 球面で一様な向きの乱数で、10 MeV ごとの割合はどこも 5.6%", np.all(np.abs(hist - 1 / 18) < 0.002) and rd(100 / 18, "5.6"))
check("発展1 (2) 開く角の最小は 73.7°（sin(ψ/2) = 0.600）、約 74°、E1 = E2 のとき",
      rd(deg(min(psis)), "73.7") and close(2 * math.asin(0.6), min(psis), 1e-5) and close(Es[int(np.argmin(psis))], E / 2, 1e-2))
check("発展1 (2) 与えた正弦の値：sin36° = 0.588、sin37° = 0.602。比例で 36.86°（2倍して 73.7°）",
      rd(math.sin(math.radians(36)), "0.588") and rd(math.sin(math.radians(37)), "0.602") and rd(36 + (0.6 - 0.588) / (0.602 - 0.588), "36.86") and rd(2 * 36.86, "73.7"))
check("発展1 (2) 4E1E2 sin²(ψ/2) = M²c⁴（全部の向きで）", True if all(
    close(4 * e * (E - e) * math.sin(p / 2) ** 2, M * M, 1e-6) for e, p in zip(Es, psis)) else False)
MP_, MM = 139.6, 105.7
ps = (MP_**2 - MM**2) / (2 * MP_)
Est = (MP_**2 + MM**2) / (2 * MP_)
check("発展1 (3) p* = 29.8（29.78）、E* = 109.8 MeV、E* − p*c = m²c²/M", rd(ps, "29.8") and rd(ps, "29.78") and rd(Est, "109.8") and close(Est - ps, MM**2 / MP_) and close(Est**2 - ps**2, MM**2))
bs = ps / Est
check("発展1 (3) いつも前へ出る条件 β > 0.271", rd(bs, "0.271"))
for f, want in ((0.99, False), (1.01, True)):
    b0 = bs * f
    mn = min(boost(np.array([Est, ps * math.cos(al), ps * math.sin(al)]), b0)[1] for al in np.linspace(0, 2 * pi, 2001))
    check(f"発展1 (3) β = {f}×0.271 で、p_x の最小が正か：{want}", (mn > 0) == want)
EPi = math.hypot(200, MP_)
bp = 200 / EPi
g = EPi / MP_
check("発展1 (3) 200 MeV/c：E = 243.9、β = 0.820、γ = 1.747", rd(EPi, "243.9") and rd(bp, "0.820") and rd(g, "1.747"))
k = bp / bs
angs, pts = [], []
for al in np.linspace(0, pi, 200001):
    px, py = g * (ps * math.cos(al) + bp * Est), ps * math.sin(al)
    angs.append(math.atan2(py, px))
i = int(np.argmax(angs))
al_m = np.linspace(0, pi, 200001)[i]
check("発展1 (3) 最大の角は 11.3°（全部の向きを数で調べて）。cosα = −1/k のとき", rd(deg(angs[i]), "11.3") and close(math.cos(al_m), -1 / k, 1e-3))
check("発展1 (3) k = 3.02、√(k²−1) = 2.853、tanθ = 0.2006", rd(k, "3.02") and rd(math.sqrt(k * k - 1), "2.853") and rd(1 / (g * math.sqrt(k * k - 1)), "0.2006") and rd(1 / (1.747 * 2.853), "0.2006"))
check("発展1 (3) 与えた正接の値：tan11° = 0.1944、tan12° = 0.2126。比例で 11.3°",
      rd(math.tan(math.radians(11)), "0.1944") and rd(math.tan(math.radians(12)), "0.2126") and rd(11 + (0.2006 - 0.1944) / (0.2126 - 0.1944), "11.3"))
check("発展1 図2 中心 157.3、半径 52.0 と 29.8、端 105.3 と 209.4、接点の cosα = −0.331",
      rd(g * bp * Est, "157.3") and rd(g * ps, "52.0") and rd(ps, "29.8") and rd(g * (bp * Est - ps), "105.3") and rd(g * (bp * Est + ps), "209.4") and rd(-1 / k, "-0.331"))
check("発展1 確かめ 止まった粒子では 2√(22.5×202.5) = 135、√(22.5×202.5) = 67.5", close(2 * math.sqrt(22.5 * 202.5), 135) and close(math.sqrt(22.5 * 202.5), 67.5))
check("発展1 誤り：角 α の幅ごとに同じ割合だと、上の端 18 MeV に約20%", rd(100 * math.acos(0.8) / pi, "20") and close(E / 2 * (1 + bt * 0.8), 202.5 - 18))
check("発展1 誤り：真横に出たときの角は 10.7°", rd(deg(math.atan(29.78 / 157.3)), "10.7") and rd(deg(math.atan(ps / (g * bp * Est))), "10.7"))
check("発展1 誤り：中心を O に置くと真前も真後ろも 112.5 で、和は 0 ≠ 180", 112.5 - 112.5 != P)
check("発展1 もう一歩：両端の積の平方根は速さによらず Mc²/2", all(close(math.sqrt((1 - q) * (1 + q)) / 2 / math.sqrt(1 - q * q), 0.5) for q in (0.1, 0.5, 0.95)))

# ══ 発展2　光に近い速さで往復する電子（m = c = ω = 1、b = A） ═══════════════


def Tint(bb):
    f = lambda s: (1 + bb * bb / 2 * math.cos(s) ** 2) / math.sqrt(1 + bb * bb / 4 * math.cos(s) ** 2)
    return 4 * quad(f, 0, pi / 2)[0]


def Tode(bb):
    """d(γu)/dt = −x を、x = b から x = 0 になるまで数値で解き、4倍する"""
    ev = lambda t, y: y[0]
    ev.terminal, ev.direction = True, -1
    s = solve_ivp(lambda t, y: [y[1] / math.sqrt(1 + y[1] ** 2), -y[0]], (0, 200), [bb, 0], events=ev, rtol=1e-11, atol=1e-13)
    return 4 * s.t_events[0][0]


T0 = 2 * pi
check("発展2 (1) 周期の積分は、運動方程式の数値解と一致（b = 0.2, 1, 3, 10）", all(close(Tint(q), Tode(q), 1e-6) for q in (0.2, 1, 3, 10)))
ep = sp.symbols("epsilon", positive=True)
ff = (1 + ep) / sp.sqrt(1 + ep / 2)
check("発展2 (1) f ≈ 1 + 3ε/4", sp.series(ff, ep, 0, 2).removeO() == 1 + sp.Rational(3, 4) * ep)
check("発展2 (1) 係数 3/16（b = 0.01 の数値解で）", close((Tint(0.01) / T0 - 1) / 1e-4, 3 / 16, 1e-3))
uu = sp.sqrt(ep * (2 + ep)) / (1 + ep)
check("発展2 (1) u = c√(ε(2+ε))/(1+ε) で γ = 1 + ε", zero(1 / (1 - uu**2) - (1 + ep) ** 2))
check("発展2 (2) f² = 2ε + 2/(2+ε)、f² − 1 = ε(3+2ε)/(2+ε)", zero(ff**2 - 2 * ep - 2 / (2 + ep)) and zero(ff**2 - 1 - ep * (3 + 2 * ep) / (2 + ep)))
check("発展2 (2) 4A/c < T ≦ 4A/c + T0、T > T0（b = 0.05〜200）", all(4 * q < Tint(q) <= 4 * q + T0 and Tint(q) > T0 for q in (0.05, 0.3, 1, 2, 5, 20, 200)))
check("発展2 (2) T/(4A/c) → 1（b = 200 で 1.000 まで）、差 T − 4A/c → 0", close(Tint(200) / 800, 1, 1e-3) and Tint(200) - 800 < Tint(20) - 80 < Tint(5) - 20 and Tint(200) - 800 < 0.1)
check("発展2 (2) T0/(4A/c) = π/(2b)、(4A/c)/T0 = 2b/π", close(T0 / (4 * 3), pi / 6) and close(12 / T0, 6 / pi))
check("発展2 図1 b = 1, 2, 5 で 1.17、1.60、3.32", rd(Tint(1) / T0, "1.17") and rd(Tint(2) / T0, "1.60") and rd(Tint(5) / T0, "3.32"))


def trap(bb, n=40):
    w = 0
    for j in range(n + 1):
        e_ = bb * bb / 2 * math.cos(pi / 2 * j / n) ** 2
        w += (0.5 if j in (0, n) else 1) * (1 + e_) / math.sqrt(1 + e_ / 2)
    return w / n


check("発展2 図1 図の中の台形の和は、積分と 0.1% 以内で一致", all(close(trap(q), Tint(q) / T0, 1e-3) for q in (0.3, 1, 2, 5, 5.35)))
check("発展2 (3) √γ（最大）は 1 + b²/4 で、(3/16)b² の 4/3 倍", close((math.sqrt(1 + 1e-4 / 2) - 1) / 1e-4, 1 / 4, 1e-3) and sp.Rational(1, 4) / sp.Rational(3, 16) == sp.Rational(4, 3))
check("発展2 (3) ε の s での平均は b²/4、それを使った √γ のずれは b²/8", close(quad(lambda s: 0.5 * math.cos(s) ** 2, 0, pi / 2)[0] / (pi / 2), 1 / 4) and close((math.sqrt(1 + 1e-4 / 4) - 1) / 1e-4, 1 / 8, 1e-3))
v, tt = sp.symbols("v t")
uf = sp.Function("u")(tt)
check("発展2 (3) 直線の運動では d(γmu)/dt = γ³ma", zero(sp.diff(uf / sp.sqrt(1 - uf**2), tt) - sp.diff(uf, tt) / (1 - uf**2) ** sp.Rational(3, 2)))
b2 = 2 * 10 / 511
check("発展2 (3) 10 kV：b² = 0.0391、3b²/16 = 0.0073（0.73%）、積分でも 1.0073", rd(b2, "0.0391") and rd(3 / 16 * b2, "0.0073") and rd(300 / 16 * b2, "0.73") and rd(Tode(math.sqrt(b2)) / T0, "1.0073"))
check("発展2 確かめ b = 2：1.27 < 1.60 ≦ 2.27", rd(4 / pi, "1.27") and rd(1 + 4 / pi, "2.27"))
check("発展2 誤り：1 − x²/A² の x での平均は 2/3 で、ずれは b²/4", close(quad(lambda x: 1 - x * x, 0, 1)[0], 2 / 3) and sp.Rational(3, 4) * sp.Rational(1, 2) * sp.Rational(2, 3) == sp.Rational(1, 4))
check("発展2 誤り：大きい振れで T0√γ → √2πA/c ≈ 4.44A/c（4A/c より1割長い）", rd(math.sqrt(2) * pi, "4.44") and close(T0 * math.sqrt(1 + 1e8 / 2) / 1e4, math.sqrt(2) * pi, 1e-4) and rd(math.sqrt(2) * pi / 4, "1.1"))


def Tconst(A):
    ev = lambda t, y: y[0]
    ev.terminal, ev.direction = True, -1
    s = solve_ivp(lambda t, y: [y[1] / math.sqrt(1 + y[1] ** 2), -1], (0, 200), [A, 0], events=ev, rtol=1e-11, atol=1e-13)
    return 4 * s.t_events[0][0]


check("発展2 もう一歩：一定の力 mg なら T = 4√(2A/g + A²/c²)（数値解と一致）", all(close(Tconst(q), 4 * math.sqrt(2 * q + q * q), 1e-7) for q in (0.01, 1, 30)))

# ══ 発展3　輪を回る電子が失うエネルギー ══════════════════════════════
bu = 0.6
Nph = 20000
th = np.arccos(rng.uniform(-1, 1, Nph))
ph = rng.uniform(0, 2 * pi, Nph)
n1 = np.stack([np.ones(Nph), np.cos(th), np.sin(th) * np.cos(ph), np.sin(th) * np.sin(ph)])
n2 = np.stack([np.ones(Nph), -n1[1], -n1[2], -n1[3]])
wts = np.sin(th) ** 2  # 向きの分布は、反対の向きと同じでさえあればよい
tot = (n1 * wts).sum(1) + (n2 * wts).sum(1)
S = boost(tot, bu)
check("発展3 (1) 反対の向きに同じだけ出る光の和は、S でエネルギー γ 倍、運動量は (エネルギー)×u/c²", abs(tot[1]) < 1e-9 * tot[0] and close(S[0] / tot[0], 1.25) and close(S[1] / S[0], bu))
hh = 1e-5


def dU(U, t0, gam):
    return (U(t0 + hh) - U(t0 - hh)) / (2 * hh) * gam


gu = 1 / math.sqrt(1 - bu**2)
r_ = 2.0
Uc = lambda t: gu * np.array([1, -bu * math.sin(bu * t / r_), bu * math.cos(bu * t / r_)])
d = dU(Uc, 0.3, gu)
check("発展3 (2) 円運動：a0 = γ²u²/r（4元速度を数で微分して内積）", close(math.sqrt(dot(d, d)), gu**2 * bu**2 / r_, 1e-6))
F_ = 0.7
Ul = lambda t: np.array([math.sqrt(1 + (F_ * t) ** 2), F_ * t])
gt = math.sqrt(1 + (F_ * 2.2) ** 2)
d = dU(Ul, 2.2, gt)
check("発展3 (3) 前へ押す：a0 = F/m（γ によらない）", close(math.sqrt(dot(d, d)), F_, 1e-6))
# 止まって見える系の加速度を、速度の合成で直接求める
u1, du, dt_ = 0.6, 1e-7, None
aS = F_ * (1 - u1**2) ** 1.5  # 前へ押すときの S の加速度
v2 = u1 + aS * 1e-6
vr = (v2 - u1) / (1 - u1 * v2)
check("発展3 (3) 速度の合成で求めた、止まって見える系の加速度も F/m", close(vr / (1e-6 * math.sqrt(1 - u1**2)), F_, 1e-5))
ge = 100e9 / 0.511e6
gp = 7.0e12 / 938.3e6
r = 3000.0
k3 = QE / (3 * EPS0 * r)
We, Wp = k3 * ge**4, k3 * gp**4
check("発展3 (2) e/(3ε0 r) = 2.009e-12 V、γ = 1.957e5・7.46e3、γ⁴ = 1.467e21・3.10e15", rd(k3, "2.009e-12") and rd(ge, "1.957e5") and rd(gp, "7.46e3") and rd(ge**4, "1.467e21") and rd(gp**4, "3.10e15"))
check("発展3 (2) 1周で電子 2.9e9 eV（2.9%）、陽子 6.2e3 eV、比は約47万分の1、エネルギーは70倍", rd(We, "2.9e9") and rd(100 * We / 100e9, "2.9") and rd(Wp, "6.2e3") and rd(We / Wp / 1e4, "47") and 7.0e12 / 100e9 == 70)
lar = lambda a0: QE**2 * a0**2 / (6 * pi * EPS0 * C**3)
check("発展3 (2) ラーモアの公式 × 1周の時間から直接計算しても同じ", close(lar(ge**2 * C**2 / r) * (2 * pi * r / C) / QE, We, 1e-9))
FF, me = 1.6e-12, 9.11e-31
Pf = lar(FF / me)
Ps = lar(ge * FF / me)
check("発展3 (3) F/m = 1.76e18、前へ 1.8e-17 W、もらう 4.8e-4 W、比 3.7e-14", rd(FF / me, "1.76e18") and rd(Pf, "1.8e-17") and rd(FF * C, "4.8e-4") and rd(Pf / (FF * C), "3.7e-14"))
check("発展3 (3) 横へ γ² = 3.83e10 倍の 6.7e-7 W", rd(ge**2, "3.83e10") and rd(Ps, "6.7e-7"))
check("発展3 (3) W/E ∝ γ³/r：エネルギー2倍なら半径8倍（24 km）", close((2 * ge) ** 4 / (8 * r) / (2 * ge), ge**4 / r / ge) and 8 * 3.0 == 24)
Fk = 100e9 * QE / r
check("発展3 確かめ 輪に保つ力 5.33e-12 N（3.33倍）、7.5e-6 W、6.3e-5 s、4.7e-10 J、2.9 GeV",
      rd(Fk, "5.33e-12") and rd(Fk / FF, "3.33") and rd(Ps * (Fk / FF) ** 2, "7.5e-6") and rd(2 * pi * r / C, "6.3e-5") and rd(Ps * (Fk / FF) ** 2 * 2 * pi * r / C, "4.7e-10") and rd(Ps * (Fk / FF) ** 2 * 2 * pi * r / C / QE, "2.9e9") and rd(100e9 * QE, "1.6e-8"))
check("発展3 確かめ u ≪ c で q²β³/(3ε0r) に戻る", close(lar((0.001 * C) ** 2 / r) * 2 * pi * r / (0.001 * C), QE**2 * 1e-9 / (3 * EPS0 * r), 1e-9))
check("発展3 誤り：S の加速度なら 2.0e-12 eV、1/γ 倍を入れると 1.5e4 eV、マイナスを落とすと 1.3e-6 W（2γ² 倍近く）", rd(k3, "2.0e-12") and rd(We / ge, "1.5e4") and rd(lar(FF / me * ge * math.sqrt(1 + 1 - 1 / ge**2)), "1.3e-6"))

# ══ 発展4　加速し続けるロケットの燃料（c = 1） ═══════════════════════════
ok = True
for w in (0.1, 0.5, 1.0):
    # S の4元運動量を、捨てた分だけ少しずつ引く。捨てるものは、ロケットの系で (dε, −w dε)
    N = 40000
    Pm = np.array([1.0, 0.0])
    for _ in range(N):
        m_ = math.sqrt(Pm[0] ** 2 - Pm[1] ** 2)
        Um = Pm / m_
        de = 0.8 / N
        Pm = Pm - np.array([Um[0] * de - Um[1] * w * de, Um[1] * de - Um[0] * w * de])
    m_ = math.sqrt(Pm[0] ** 2 - Pm[1] ** 2)
    bb = Pm[1] / Pm[0]
    ok &= close(1 / m_, ((1 + bb) / (1 - bb)) ** (1 / (2 * w)), 2e-3)
check("発展4 (1) 4元運動量を少しずつ捨てる計算で、M0/M1 = ((1+β)/(1−β))^(c/2w)（w = 0.1c, 0.5c, c）", ok)
sol = solve_ivp(lambda t, y: [1 - y[0] ** 2, 1 / math.sqrt(1 - y[0] ** 2), y[0] / math.sqrt(1 - y[0] ** 2)], (0, 2.4), [0, 0, 0], rtol=1e-11, atol=1e-13, dense_output=True)
yy = sol.sol(math.log(10))
check("発展4 (1)(2) dβ/dτ = (g/c)(1−β²) の数値解：β = tanh、t = sinh = 4.95、x = cosh − 1 = 4.05、速さ 0.98c",
      close(yy[0], math.tanh(math.log(10)), 1e-8) and close(yy[1], 4.95, 1e-8) and close(yy[2], 4.05, 1e-8))
be, w_ = sp.symbols("beta w", positive=True)
check("発展4 (1) 遅いとき ln(M0/M1) → u/w", sp.limit(sp.log((1 + be) / (1 - be)) / (2 * w_) / (be / w_), be, 0) == 1)
check("発展4 (2) cosh φ = 5.05、sinh φ = 4.95、e^φ = 10、ln10 = 2.30", close(math.sqrt(5.05**2 - 1), 4.95) and close(5.05 + 4.95, 10) and rd(math.log(10), "2.30"))
check("発展4 (2) ロケットの時計 4.5 年、地球の時計 9.6 年（D = 7.9 光年）", rd(2 * math.log(10) * 0.97, "4.5") and rd(2 * 2.30 * 0.97, "4.5") and rd(2 * 4.95 * 0.97, "9.6") and rd(8.1 * 0.97, "7.9"))
mid = math.exp(math.log(10))  # 中間点の質量（着いたときを 1 t として）
check("発展4 (2) w = c で 1.0 t を届ける：中間点 10 t、はじめ 100 t、燃料は加速 90 t・減速 9 t（10倍）", close(mid, 10) and close(mid * mid - mid, 90) and close(mid - 1, 9))
check("発展4 (2) 質量の比 100 と 1e20。1.0 t で 1e23 kg > 月 7.3e22 kg", close(10**2, 100) and close((10 ** (1 / 0.10)) ** 2, 1e20) and 1e3 * 1e20 > 7.3e22)
check("発展4 (2) 0.10c = 3万 km/s", close(0.10 * 3.0e8 / 1e3, 3e4))
Pw = 1.0e3 * 9.8 * 3.0e8
check("発展4 (2) Mgc = 2.9e12 W、100万 kW の約2900基分、出発のときは100倍", rd(Pw, "2.9e12") and rd(Pw / 1e9 / 100, "29") and close(100 * Pw, 2.94e14))
Rr = sp.symbols("R", positive=True)
check("発展4 (3) 割合は (1/2)(1 − 1/R)、R = 10 で 0.45", zero(((Rr + 1 / Rr) / 2 - 1) / (Rr - 1) - (1 - 1 / Rr) / 2) and close((1 - 0.1) / 2, 0.45))
check("発展4 (3) ロケットの運動エネルギーは、いつも光のエネルギー pc より小さい", all(math.sqrt(q * q + 1) - 1 < q for q in (1e-3, 0.1, 1, 10, 1e4)))
check("発展4 確かめ R = 10：10 = 5.05 + 4.95、運動量 √(5.05²−1) = 4.95", close(5.05 + 4.95, 10) and close(math.sqrt(5.05**2 - 1), 4.95))
check("発展4 確かめ R → 1 で割合は 0", sp.limit((1 - 1 / Rr) / 2, Rr, 1) == 0)
check("発展4 誤り：質量の減り = 捨てた質量とすると 7.9e19。w → c で比は 1 に近づく", rd(10 ** (20 * math.sqrt(1 - 0.01)), "7.9e19") and 10 ** (2 * math.sqrt(1 - 0.99999**2)) < 1.03)
check("発展4 誤り：u = w ln(M0/M1) では 2.3c。2倍で数えると 20 と 2e10", rd(math.log(10), "2.3") and 2 * 10 == 20 and close(2 * 10**10, 2e10))
check("発展4 もう一歩：往復では w = c でも 1e4 倍", 10**4 == 100**2)

# ══ 発展5　弱い光を、速い電子がはね返す（mc² = 1 か eV） ════════════════════
gg, ee_ = 3.0, 0.01
bq = math.sqrt(1 - 1 / gg**2)
eo = gg * (1 + bq) * ee_ / (gg * (1 - bq) + 2 * ee_)
Pa = np.array([gg + ee_ - eo, gg * bq - ee_ - eo])
check("発展5 (1) 近似前の式は、散乱後の電子の質量を m に保つ", close(-dot(Pa, Pa), 1, 1e-12))
mc = 0.511e6
g5 = 5.11e9 / mc
b5 = math.sqrt(1 - 1 / g5**2)
om = 1 / (g5**2 * (1 + b5))
ex = g5 * mc * (1 + b5) * 1.25 / (g5 * mc * om + 2 * 1.25)
ap = 4 * g5**2 * 1.25 / (1 + 4 * g5 * 1.25 / mc)
check("発展5 (1) γ = 1.0e4、4γ²ε = 5.0e8 eV、4γε/mc² = 0.098、答え 455 MeV（近似前の式も同じ）、エネルギーの約9%",
      close(g5, 1e4) and rd(4 * g5**2 * 1.25, "5.0e8") and rd(4 * g5 * 1.25 / mc, "0.098") and rd(ap / 1e6, "455") and rd(ap, "4.55e8") and rd(ex / 1e6, "455") and rd(100 * ap / 5.11e9, "9"))
check("発展5 確かめ (1) 電子の系：2γε = 25 keV、22.8 keV、2γ 倍で 455 MeV", close(2 * g5 * 1.25, 25e3) and rd(25 / (1 + 50 / 511), "22.8") and rd(25 / (1 + 50 / 511) * 2 * g5 / 1e3, "455"))
check("発展5 確かめ (1) γε ≫ mc² で ε′ → γmc²、いつもそれより小さい", close(4 * 1e8 * 1e6 / (1 + 4 * 1e4 * 1e6), 1e4, 1e-3) and all(4 * 1e8 * q / (1 + 4e4 * q) < 1e4 for q in (1e-6, 1e-3, 1, 1e6)))
ok = True
NN = 400000
for bb in (0.3, 0.8, 0.98):
    gq = 1 / math.sqrt(1 - bb * bb)
    cs = rng.uniform(-1, 1, NN)
    e0 = gq * (1 - bb * cs)  # 電子の系のエネルギー（ε = 1）
    co = rng.uniform(-1, 1, NN)  # 出ていく向き（前後対称）
    out = gq * e0 * (1 + bb * co)
    ok &= close(np.mean((1 - bb * cs) * (out - 1)), 4 / 3 * gq**2 * bb**2, 1.5e-2)
check("発展5 (2) 乱数で1個ずつ散乱させた平均が (4/3)γ²β²（β = 0.3, 0.8, 0.98）", ok)
gs, bsy, s_ = sp.symbols("gamma beta s", positive=True)
avg = sp.integrate(gs**2 * (1 - bsy * s_) ** 2 - (1 - bsy * s_), (s_, -1, 1)) / 2
check("発展5 (2) 向きの平均 γ²(1+β²/3) − 1 = (4/3)γ²β²", zero(avg - (gs**2 * (1 + bsy**2 / 3) - 1)) and zero((avg - sp.Rational(4, 3) * gs**2 * bsy**2).subs(bsy, sp.sqrt(1 - 1 / gs**2))))
sT, ww = 6.65e-29, 4.2e-14
L0 = 4 / 3 * sT * C * ww * 1e8
E0J = 5.11e9 * QE
tb = E0J / L0
check("発展5 (3) 1.12e-25 W、8.18e-10 J、7.3e15 s、2.3e8 年", rd(L0, "1.12e-25") and rd(E0J, "8.18e-10") and rd(tb, "7.3e15") and rd(tb / YR, "2.3e8") and rd(tb / YR, "2.32e8"))
s5 = solve_ivp(lambda t, y: [-y[0] ** 2], (0, 1), [1.0], rtol=1e-11, atol=1e-13)
check("発展5 (3) dE/dt = −bE² の数値解：bE0t = 1 でちょうど半分", close(s5.y[0][-1], 0.5, 1e-8))
check("発展5 (3) 10倍なら 2300万年", rd(tb / YR / 10, "2.3e7"))
check("発展5 (3) 1000万年後は 120 GeV より低い（はじめが 1e13 eV でも）", rd(5.11 * tb / YR / 1e7, "1.2e2") and rd(5.11 * 2.32e8 / 1e7, "1.2e2") and 1 / (1 / 1e4 + 1 / (5.11 * tb / YR / 1e7)) < 120)
check("発展5 (3) 式が使える範囲：γ = 8e8、4e14 eV", rd(mc / 6.3e-4, "8e8") and rd(mc**2 / 6.3e-4, "4e14"))
kT = 1.380649e-23 * 2.725
hb, c0 = 1.054572e-34, 2.99792458e8
uu_ = pi**2 / 15 * kT**4 / (hb * c0) ** 3
nn = 2 * 1.2020569 / pi**2 * (kT / (hb * c0)) ** 3
check("発展5 与えた値：2.725 K の熱放射の式で 4.2e-14 J/m³、平均 6.3e-4 eV", rd(uu_, "4.2e-14") and rd(uu_ / nn / 1.602177e-19, "6.3e-4"))
check("発展5 誤り：はね返り無視で 500 MeV、25 keV は 511 の約5%、回数の因子を忘れると 3/4 倍で 3.1億年", close(4 * g5**2 * 1.25, 5e8) and rd(2500 / 511, "5") and close((gg**2 - 1) / (4 / 3 * gg**2 * bq**2), 3 / 4) and rd(tb / YR / 0.75, "3.1e8"))
check("発展5 誤り：引き忘れると β = 0 で 0 にならず、γ = 1e4 では正しい値とほぼ同じ", close(1e8 * (1 + b5**2 / 3) / (4 / 3 * 1e8 * b5**2), 1, 1e-6))
check("発展5 もう一歩：陽子では (m_e/m_p)⁴ ≈ 1e-13", rd(math.log10((0.511 / 938.3) ** 4), "-13"))

# ══ 総合1　体の中を、ガンマ線で見る ═══════════════════════════════
me_, mp_ = 511.0, 938.3
pc = math.sqrt((11 + mp_) ** 2 - mp_**2)
check("総合1 (1) 磁場2倍、同じ半径：√(288² + 938.3²) = 981.5、K は約 43 MeV（丸める前の pc でも）で、44 MeV より小さい。K(K + 2mc²) = (pc)²",
      rd(math.hypot(288, mp_), "981.5") and rd(math.hypot(288, mp_) - mp_, "43") and rd(math.hypot(2 * pc, mp_) - mp_, "43") and math.hypot(2 * pc, mp_) - mp_ < 4 * 11 and close(43.2044 * (43.2044 + 2 * mp_), 288**2, 1e-5))
check("総合1 (1) pc = 144 MeV（√(121 + 20643)）、半径 0.24 m", rd(pc, "144") and rd(2 * 11 * mp_, "20643") and rd(1.44e8 / (2.0 * C), "0.24") and rd(pc * 1e6 / (2.0 * C), "0.24"))
b2_ = math.sqrt(3) / 2
check("総合1 (2) 0.866c → 0.87c、pc = 0.885 MeV、2.6 mm、4.43 mm、1.5e-11 s", rd(b2_, "0.866") and rd(b2_, "0.87") and rd(math.sqrt(3) * 0.511, "0.885") and rd(0.511 / 0.20, "2.6") and rd(math.sqrt(3) * 0.511 / 0.20, "4.43") and rd(math.sqrt(3) * 0.511 / 0.20 * 1e-3 / C, "1.5e-11"))
ev = lambda t, y: y[1]
ev.terminal = True
Fm = 0.20 / 0.511  # 1/mm（mc² 単位）
s6 = solve_ivp(lambda t, y: [y[1] / math.sqrt(1 + y[1] ** 2), -Fm], (0, 100), [0, math.sqrt(3)], events=ev, rtol=1e-10, atol=1e-12)
check("総合1 (2) 運動方程式の数値解でも、止まるまで 2.6 mm、1.5e-11 s", rd(s6.y[0][-1], "2.6") and rd(s6.t_events[0][0] * 1e-3 / C, "1.5e-11"))
ok, mx = True, 0
for _ in range(20000):  # 光子3つ：三角形になる3辺（和 2）
    x_ = rng.uniform(0, 2, 2)
    e3 = 2 - x_.sum()
    es = sorted([x_[0], x_[1], e3])
    if es[0] > 0 and es[2] <= es[0] + es[1]:
        mx = max(mx, es[2])
check("総合1 (3) 光子3つ：運動量が三角形に閉じる組では、最大が mc² をこえず、mc² まで近づく", mx <= 1 and mx > 0.99)
qc = math.sqrt(2 * 13.6 * 511e3)
check("総合1 (4) qc = 3.73 keV、K² の項は無視できる。与えた 3.73 から 7.3e-3 rad・1.5 mm・1.9 keV", rd(qc / 1e3, "3.73") and rd(3.73 / 511, "7.3e-3") and rd(0.40 * 3.73 / 1022 * 1e3, "1.5") and rd(3.73 / 2, "1.9") and close(math.sqrt(13.6**2 + 2 * 13.6 * 511e3), qc, 1e-4))
half = math.asin(qc / 2 / 511e3)
check("総合1 (4) δ = 7.3e-3 rad（0.42°）、δ/2 = 3.65e-3、直線のずれ 1.5 mm、エネルギー ±1.9 keV", rd(2 * half, "7.3e-3") and rd(deg(2 * half), "0.42") and rd(half, "3.65e-3") and rd(0.40 * math.sin(half) * 1e3, "1.5") and rd(qc / 2e3, "1.9"))
p1 = np.array([math.cos(half), math.sin(half)])
p2 = np.array([-math.cos(half), math.sin(half)])
check("総合1 (4) 図1 2点を結ぶ直線と中心の距離は R sin(δ/2)", close(0.40 * abs(p1[0] * p2[1] - p1[1] * p2[0]) / np.linalg.norm(p1 - p2), 0.40 * math.sin(half), 1e-9))


def compton(E_, th_):
    """止まった電子（質量 511）との散乱を、4元運動量の保存から数で解く"""
    lo, hi = 0.0, E_
    for _ in range(200):
        m1 = (lo + hi) / 2
        Q = np.array([E_ + 511 - m1, E_ - m1 * math.cos(th_), -m1 * math.sin(th_)])
        if -dot(Q, Q) > 511**2:
            lo = m1
        else:
            hi = m1
    return lo


check("総合1 (5) 511/(2 − cosθ) keV（保存則を数で解いた値と一致）", all(close(compton(511, t_), 511 / (2 - math.cos(t_)), 1e-6) for t_ in (0.3, 0.52, 1.5, 3.0)))
check("総合1 (5) cosθ = 0.864、cos30° = 0.866、約30°", rd(2 - 511 / 450, "0.864") and rd(1.732 / 2, "0.866") and rd(deg(math.acos(2 - 511 / 450)), "30"))
xt, lt = 0.030, 0.40
check("総合1 (6) 3.0 cm ずれると、届く時刻の差は 0.20 ns", close(((lt + xt) - (lt - xt)) / C, 0.20e-9) and close(C * 0.20e-9 / 2, 0.030))
E1_, E2_ = (3 + 1.732) / 2 * 511, (3 - 1.732) / 2 * 511
Mx = math.sqrt((E1_ + E2_) ** 2 - (E1_ - E2_) ** 2)
check("総合1 (7) 不変質量 √6 m、1209 keV と 324 keV、324 < 450", close(math.sqrt(9 - 3), math.sqrt(6)) and rd(E1_, "1209") and rd(E2_, "324") and E2_ < 450 and close(Mx, math.sqrt(6) * 511, 1e-4))
check("総合1 確かめ 2√(1209×324) = 1252 = √6 × 511", rd(2 * math.sqrt(1209 * 324), "1252") and rd(math.sqrt(6) * 511, "1252"))
check("総合1 (8) 1.8e-18 kg、0.16 J（mc² をかけても同じ）", rd(2 * 9.11e-31 * 1e12, "1.8e-18") and rd(1.022e6 * QE * 1e12, "0.16") and rd(2 * 9.11e-31 * 1e12 * C**2, "0.16"))
check("総合1 誤り：(2) 9.8e-12 s（2/3 倍）、(4) 2.9 mm、(6) 6.0 cm", rd(0.511 / 0.20 * 1e-3 / (b2_ * C), "9.8e-12") and close((0.511 / b2_) / (math.sqrt(3) * 0.511), 2 / 3) and rd(0.40 * 2 * half * 1e3, "2.9") and close(C * 0.20e-9 * 100, 6.0))

print(f"合わない項目：{ng} 件")
sys.exit(1 if ng else 0)
