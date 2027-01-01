#!/usr/bin/env python3
"""問題集 第32巻「熱力学Ⅰ」発展1〜5・総合1 の検算（丙）。
答え、解説の要になる途中の結果、「確かめ」「よくある誤り」「もう一歩」の数値を、解説の式をなぞらずに確かめる。
式は SymPy、値は数値（しらみつぶし、少しずつ動かす計算、微分方程式を時間で追う計算、数値積分、乱数の抜き取り）で。
使い方: python3 -B ja/problems/p32/checks/check_p32_hatten.py   （各行が OK なら合格）"""
import cmath
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq, minimize_scalar

ok_all = True
rng = np.random.default_rng(20261226)
pi, ln, sqrt, exp = math.pi, math.log, math.sqrt, math.exp
R = 8.314


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(u, v, rel=1e-6, abs_=0.0):
    return abs(u - v) <= max(abs_, rel * abs(v))


def rnd(x, s):
    """丸める前の値 x を四捨五入すると、本文に書いた値 s（"2.5e-5" のような文字列。書いた桁まで）に一致するか。"""
    m, _, e = s.lower().partition("e")
    e = int(e) if e else 0
    nd = len(m.split(".")[1]) if "." in m else 0
    return abs(math.floor(abs(x) / 10.0**e * 10**nd + 0.5 + 1e-9) / 10**nd - abs(float(m))) < 1e-9 and (x < 0) == (float(m) < 0)


def zero(x):
    return sp.simplify(x) == 0


# ═════════ 発展1　3つの物だけで、どこまで冷やせるか ═════════
Pi0 = 275**2 * 360
y = sp.symbols("y", real=True)
check("発展1 (1) 和 910、4×積 = 108900000、積 = 27225000", 275 + 275 + 360 == 910 and 4 * Pi0 == 108900000 and Pi0 == 27225000)
check("発展1 (1) 3次式 = (T−360)(T²−1460T+302500) = (T−360)(T−250)(T−1210)",
      sp.expand(y * (910 - y)**2 - 4 * Pi0 - (y - 360) * (y**2 - 1460 * y + 302500)) == 0
      and sp.expand((y - 250) * (y - 1210) - (y**2 - 1460 * y + 302500)) == 0)
g1 = np.arange(150, 500, 0.25)
A1, B1 = np.meshgrid(g1, g1)
C1 = 910 - A1 - B1
okm = (C1 > 0) & (A1 * B1 * C1 >= Pi0 * (1 - 1e-12))
check("発展1 (1) しらみつぶし：和が910、積が減らない組では、どの物も 250〜360 K", near(C1[okm].min(), 250, 2e-3) and near(C1[okm].max(), 360, 2e-3))


def engine_fridge(h, m, c, n=200000):
    """H–M の可逆な熱機関の仕事で L–M の可逆な冷凍機を動かす。H の熱を少しずつ（dq = 90/n）渡し、温度を追う（C = 1）。"""
    dq = 90 / n
    w_tot = 0.0
    while h > m:
        w = dq * (1 - m / h)
        w_tot += w
        # 冷凍機：w = qc (m/c − 1)。はじめは m = c なので、移す熱 qc を、仕事 w で動く分だけ（温度の変化も入れて）解く
        a = m / c - 1
        b = (m / c**2 + 1 / c)
        qc = 2 * w / (a + sqrt(a * a + 2 * b * w)) if w > 0 else 0
        h -= dq
        c -= qc
        m += dq + qc
    return h, m, c, w_tot


h1, m1, c1, w1 = engine_fridge(360.0, 275.0, 275.0)
check("発展1 (2) 装置を少しずつ動かして追うと、330 K・330 K・250 K に着く", near(h1, 330, 1e-3) and near(m1, 330, 1e-3) and near(c1, 250, 1e-3))
check("発展1 (2) 熱：H が 30C、L が 25C を出し、M が 55C を受け取る", near(360 - h1, 30, 0.01) and near(275 - c1, 25, 0.01) and near(m1 - 275, 55, 0.01))
check("発展1 (2) 残りの2つは (910−250)/2 = 330", (910 - 250) / 2 == 330 and 250 * 330**2 == Pi0)
check("発展1 (2) L→M のエントロピーの減りを H→M の増えが埋める（合計0）", abs(ln(250 / 275) + ln(330 / 360) + ln(330 / 275)) < 1e-12)
Tm = 910 / 3
check("発展1 (3) 触れ合わせると 303 K、(910/3)³ = 2.791e7", rnd(Tm, "303") and rnd(Tm**3, "2.791e7"))
check("発展1 (3) 比は 1.0252、ln 1.0252 = 0.0249、ΔS = 0.025C", rnd(Tm**3 / Pi0, "1.0252") and rnd(ln(1.0252), "0.0249") and rnd(ln(Tm**3 / Pi0), "0.025"))
check("発展1 (3) d/dT[T(910−T)²] = (910−T)(910−3T)、最大の値の 1/4 が (910/3)³",
      sp.expand(sp.diff(y * (910 - y)**2, y) - (910 - y) * (910 - 3 * y)) == 0 and near(Tm * (910 - Tm)**2 / 4, Tm**3))
ok3 = (C1 > 0) & (A1 * B1 * C1 >= Tm**3)
check("発展1 (3) 触れ合わせたあと：積が (910/3)³ 以上になる組は、3つが等しいときのほかにない（目盛りの幅の中）",
      (not ok3.any()) or (abs(C1[ok3] - Tm).max() < 0.5))
check("発展1 確かめ（極限）：3つとも 275 K なら (T−275)²(T−1100)、和は 825", sp.expand(y * (825 - y)**2 - 4 * 275**3 - (y - 275)**2 * (y - 1100)) == 0)
g2 = sqrt(360 * 275)
check("発展1 確かめ（数値）：√(360×275) = 314.6、仕事 (635 − 629.3)C = 5.7C", rnd(g2, "314.6") and rnd(2 * g2, "629.3") and rnd(635 - 2 * g2, "5.7"))
check("発展1 確かめ（数値）：25 + 5.7 = 30.7 を受け取って 330 K", rnd(25 + 635 - 2 * g2, "30.7") and near(g2 + (25 + 635 - 2 * g2) / 2, 330, 1e-9))
check("発展1 誤り1：T = 275 を3次式に入れると 25×85×935 ≈ 2.0e6 で正", near(275 * 635**2 - 4 * Pi0, 25 * 85 * 935, 1e-12) and rnd(25 * 85 * 935, "2.0e6"))
r2 = sp.solve(y * (635 - y) - 275 * 360, y)
check("発展1 誤り2：2つだけで考えると、和 635、積 275×360 以上で、範囲は 275〜360 K", sorted(r2) == [275, 360])
check("発展1 誤り3：不等号を逆にすると 303 K が範囲の外になる", (Tm - 250) * (Tm - 360) < 0)
good = True
for _ in range(20000):  # 2つだけ：和が同じで積が減らないなら、はじめの2つのあいだにある
    a, b = sorted(rng.uniform(100, 500, 2))
    x = rng.uniform(1, a + b - 1)
    if x * (a + b - x) >= a * b and not (a - 1e-9 <= x <= b + 1e-9):
        good = False
check("発展1 もう一歩：物が2つなら、どちらの温度も、はじめの2つの温度のあいだから出ない", good)
check("発展1 図1：目盛り 2.72 と 2.79（×10⁷）", rnd(Pi0 / 1e7, "2.72") and rnd(Tm**3 / 1e7, "2.79"))

# ═════════ 発展2　急いで仕事を取り出す熱機関 ═════════
TH, TL = 768.0, 300.0


def machine(eta, th, tl, k1, k2):
    """効率 eta になる運転を、壁の2つの式とエントロピーのつり合いから、数値で解く（解説の κ の式を使わない）。"""
    def f(q1):
        t1 = th - q1 / k1
        t2 = tl + (1 - eta) * q1 / k2
        return t2 - (1 - eta) * t1
    q1 = brentq(f, -10 * k1 * th, k1 * th * 0.999999)
    return q1, th - q1 / k1, tl + (1 - eta) * q1 / k2


good = True
for _ in range(200):
    tl = rng.uniform(100, 400)
    th = tl * rng.uniform(1.1, 4)
    k1, k2 = rng.uniform(0.2, 5, 2)
    eta = rng.uniform(0, 1 - tl / th)
    q1, t1, t2 = machine(eta, th, tl, k1, k2)
    ka = k1 * k2 / (k1 + k2)
    good &= near(eta * q1, ka * eta * (th - tl / (1 - eta)), 1e-6, 1e-9) and near(q1 / t1, (1 - eta) * q1 / t2, 1e-6, 1e-9)
check("発展2 (1) w = κη[T_H − T_L/(1−η)]（乱数 200 組で、連立方程式の解と一致）", good)
q1, t1, t2 = machine(0.0, TH, TL, 2e6, 2e6)
check("発展2 (1) η = 0 では T1 = T2 で、熱は流れている", near(t1, t2, 1e-9) and q1 > 1e8)
q1, t1, t2 = machine(1 - TL / TH, TH, TL, 2e6, 2e6)
check("発展2 (1) カルノーの効率では q1 = 0、T1 = T_H、T2 = T_L", abs(q1) < 1 and near(t1, TH) and near(t2, TL))
good = True
for _ in range(60):
    tl = rng.uniform(100, 400)
    th = tl * rng.uniform(1.2, 4)
    k1, k2 = rng.uniform(0.2, 5, 2)
    r = minimize_scalar(lambda e: -e * machine(e, th, tl, k1, k2)[0], bounds=(1e-6, 1 - tl / th - 1e-6), method="bounded", options={"xatol": 1e-10})
    ka = k1 * k2 / (k1 + k2)
    good &= near(r.x, 1 - sqrt(tl / th), 1e-4) and near(-r.fun, ka * (sqrt(th) - sqrt(tl))**2, 1e-7)
check("発展2 (2) 最大は η = 1 − √(T_L/T_H)、w = κ(√T_H − √T_L)²（k1、k2 を乱数で変えても）", good)
q1, t1, t2 = machine(0.375, TH, TL, 2e6, 2e6)
w = 0.375 * q1
q2 = q1 - w
etaC = 1 - TL / TH
check("発展2 (2) 768/300 = 2.56 = 1.6²、効率 0.375、w = 1.08e8 W", near(TH / TL, 2.56) and near(1 - sqrt(TL / TH), 0.375) and near(w, 1.08e8))
check("発展2 (2) q1 = 2.88e8、q2 = 1.80e8、T1 = 624 K、T2 = 390 K", near(q1, 2.88e8) and near(q2, 1.80e8) and near(t1, 624) and near(t2, 390))
check("発展2 (2) カルノーの効率 0.609、その6割ほど（0.62）", rnd(etaC, "0.609") and rnd(0.375 / etaC, "0.62"))
s_all = q2 / TL - q1 / TH
s1, s2 = q1 * (1 / t1 - 1 / TH), q2 * (1 / TL - 1 / t2)
check("発展2 (3) σ = 6.00e5 − 3.75e5 = 2.25e5 W/K", near(q2 / TL, 6.00e5) and near(q1 / TH, 3.75e5) and near(s_all, 2.25e5))
check("発展2 (3) q1/T1 = q2/T2 = 4.615e5、壁ごとに 0.87e5 と 1.38e5", rnd(q1 / t1, "4.615e5") and near(q1 / t1, q2 / t2) and rnd(s1, "0.87e5") and rnd(s2, "1.38e5") and near(s1 + s2, s_all))
check("発展2 (3) 取り損ねた仕事 1.755e8 − 1.08e8 = 6.75e7 W = T_L σ", near(etaC * q1, 1.755e8) and near(etaC * q1 - w, 6.75e7) and near(TL * s_all, 6.75e7))
q5, _, _ = machine(0.5, TH, TL, 2e6, 2e6)
check("発展2 (3) 効率 0.50：q1 = 1.68e8、w = 8.4e7、比 78% と 58%", near(q5, 1.68e8) and near(q5 / 2, 8.4e7) and rnd(q5 / 2 / w * 100, "78") and rnd(q5 / q1 * 100, "58"))
wa, wb = 0.35 * machine(0.35, TH, TL, 2e6, 2e6)[0], 0.40 * machine(0.40, TH, TL, 2e6, 2e6)[0]
check("発展2 確かめ（数値）：390/624 = 0.625、η = 0.35 と 0.40 で 1.073e8 と 1.072e8", near(390 / 624, 0.625) and rnd(wa, "1.073e8") and rnd(wb, "1.072e8"))
lim = [brentq(lambda e: e * machine(e, TH, TL, k, k)[0] - 1e8, 0.4, etaC - 1e-12) for k in (1e7, 1e9, 1e11)]
check("発展2 確かめ（極限）：壁をよく通すと、同じ w を取り出す効率は 0.609 に近づく", lim[0] < lim[1] < lim[2] and near(lim[2], etaC, 1e-4))
T2e = TL + 2.88e8 * TL / TH / 2.0e6  # 誤った q2 = q1 T_L/T_H を、低温側の壁の式に入れる
check("発展2 誤り1：熱源の温度でつり合わせると、効率はいつも 0.609。q1 = 2.88e8 で T1 = 624、T2 = 356 K、上限 0.43 をこえる", rnd(1 - TL / TH, "0.609") and near(TH - 2.88e8 / 2.0e6, 624) and rnd(T2e, "356") and rnd(1 - T2e / 624, "0.43") and rnd(1 - 356 / 624, "0.43"))
check("発展2 誤り2：T_H σ = 1.73e8、足すと 2.81e8 で 98%（カルノーは 61%）", rnd(TH * s_all, "1.73e8") and rnd(TH * s_all + w, "2.81e8") and rnd((TH * s_all + w) / q1 * 100, "98") and rnd(etaC * 100, "61"))
check("発展2 もう一歩：800 K と 300 K で 0.39", rnd(1 - sqrt(300 / 800), "0.39"))

# ═════════ 発展3　うすいカルノーサイクル ═════════
# 理想気体でない例：P = nRT/(V−b) − a/(T V²)、U = 1.5RT − 2a/(TV)（(∂U/∂V)_T = T(∂P/∂T)_V − P と合うように作ったもの）
Aq, bq = 200.0, 2.0e-5


def Pg(T, V):
    return R * T / (V - bq) - Aq / (T * V**2)


def Ug(T, V):
    return 1.5 * R * T - 2 * Aq / (T * V)


def adiab(T, V, Tend):
    def rhs(t, v):
        dUdT, dUdV = 1.5 * R + 2 * Aq / (t * t * v[0]), 2 * Aq / (t * v[0]**2)
        return [-dUdT / (dUdV + Pg(t, v[0]))]
    return solve_ivp(rhs, (T, Tend), [V], rtol=1e-12, atol=1e-18).y[0][-1]


Ta, Va, dT, dV = 300.0, 1.0e-3, 0.3, 2.0e-6
Qh = Ug(Ta, Va + dV) - Ug(Ta, Va) + quad(lambda v: Pg(Ta, v), Va, Va + dV)[0]
Vc, Vd = adiab(Ta, Va + dV, Ta - dT), adiab(Ta, Va, Ta - dT)
Ql = Ug(Ta - dT, Vc) - Ug(Ta - dT, Vd) + quad(lambda v: Pg(Ta - dT, v), Vd, Vc)[0]
dPdT = (Pg(300.001, Va) - Pg(299.999, Va)) / 0.002
dUdV = (Ug(Ta, Va + 1e-8) - Ug(Ta, Va - 1e-8)) / 2e-8
check("発展3 (1) 例の気体のうすいサイクル：仕事 ≈ (∂P/∂T)_V ΔT ΔV、効率 = ΔT/T", near(Qh - Ql, dPdT * dT * dV, 0.01) and near((Qh - Ql) / Qh, dT / Ta, 2e-3))
check("発展3 (1) 同じ気体で (∂U/∂V)_T = T(∂P/∂T)_V − P", near(dUdV, Ta * dPdT - Pg(Ta, Va), 1e-5))
A3, B3, C3, D3 = (0.6, 2.7), (3.1, 1.9), (3.46, 0.95), (0.96, 1.75)
area = 0.5 * abs(sum(p[0] * q[1] - q[0] * p[1] for p, q in ((A3, B3), (B3, C3), (C3, D3), (D3, A3))))
vert = 2.7 - (1.75 + 0.32 * 0.36)
check("発展3 (1) 平行四辺形の面積 = 縦の間隔 × 横の長さ（図2(a) の座標で）", near(area, vert * 2.5, 1e-9))
s = solve_ivp(lambda T, u: [4 * u[0] / T], (300, 600), [1.0], rtol=1e-11, atol=1e-13)
uT = sp.Function("u")
Tv = sp.symbols("T", positive=True)
so = sp.dsolve(sp.Eq(uT(Tv), Tv * sp.diff(uT(Tv), Tv) / 3 - uT(Tv) / 3), uT(Tv))
check("発展3 (2) u = (T/3)u' − u/3 の解は T⁴ に比例、温度2倍で16倍", zero(sp.diff(so.rhs / Tv**4, Tv)) and near(s.y[0][-1], 16, 1e-8))
s = solve_ivp(lambda V, U: [-U[0] / (3 * V)], (1.0, 8.0), [1.0], rtol=1e-11, atol=1e-13)  # dU = −P dV、P = U/(3V)
u8 = s.y[0][-1] / 8
check("発展3 (2) 断熱で8倍に広げると、u は 8^(−4/3) = 1/16、温度は 1/2", near(u8, 1 / 16, 1e-8) and near(u8**0.25, 0.5, 1e-8) and near(8**(-1 / 3), 0.5))
sg, dsg, T3 = 0.0728, -1.5e-4, 293.0
q3 = -T3 * dsg
check("発展3 (3) 入る熱 0.044 J、内部エネルギーの増加 0.117 J、仕事は6割ほど", rnd(q3, "0.044") and rnd(q3, "0.0440") and rnd(sg + q3, "0.117") and rnd(sg / (sg + q3), "0.62"))
# 別の道：液体（熱容量 Cw）と表面。σ(T) = α − βT、U = Cw T + e A（e は一定）。断熱の過程を時間で追ってサイクルを1周させる
be, al, Cw = 1.5e-4, sg + 293 * 1.5e-4, 40.0
sig = lambda T: al - be * T


def ad_surf(T, A, Tend):  # dU = σ dA：Cw dT + e dA = σ dA、e = α
    return solve_ivp(lambda t, a: [Cw / (sig(t) - al)], (T, Tend), [A], rtol=1e-12, atol=1e-12).y[0][-1]


dTs, dAs = 1e-3, 1.0
Ab = 10.0 + dAs
Ac, Ad = ad_surf(293.0, Ab, 293.0 - dTs), ad_surf(293.0, 10.0, 293.0 - dTs)
Qhs = (al - sig(293.0)) * dAs
Qls = (al - sig(293.0 - dTs)) * (Ac - Ad)
check("発展3 (3) 表面のサイクルを数値で1周：入る熱は −Tσ'ΔA、効率は ΔT/T、仕事は −σ'ΔTΔA", near(Qhs, q3, 1e-9) and near((Qhs - Qls) / Qhs, dTs / 293, 1e-4) and near(Qhs - Qls, be * dTs * dAs, 1e-4))
# 断熱で広げると冷える：S = Cw ln T + βA が一定
check("発展3 (3) 断熱で広げると温度が下がる", ad_surf(293.0, 10.0, 292.99) > 10.0 and near(Cw * ln(292.99 / 293) + be * (ad_surf(293.0, 10.0, 292.99) - 10), 0, 0, 1e-8))
check("発展3 確かめ：理想気体で T(nR/V) − P = 0、熱放射で (1/2)³×8 = 1、u + P = 4u/3", near(300 * R / 0.02 - R * 300 / 0.02, 0, 0, 1e-9) and 0.5**3 * 8 == 1 and near(1 + 1 / 3, 4 / 3))
sP = sp.dsolve(sp.Eq(uT(Tv), Tv * sp.diff(uT(Tv), Tv)), uT(Tv))
check("発展3 誤り1：P = T dP/dT なら u は T の1乗に比例", zero(sp.diff(sP.rhs / Tv, Tv)))
check("発展3 誤り2：q = −0.044 J、e = 0.029 J、W' は負", rnd(T3 * dsg, "-0.044") and rnd(sg + T3 * dsg, "0.029") and sig(293) - sig(292) < 0)

# ═════════ 発展4　熱の伝わる方程式と、時間の向き ═════════
dx = 1 / 200
xg = (np.arange(200) + 0.5) * dx


def rod(T, steps, dt):
    """端を断熱した棒（c = κ = A = L = 1）を時間で追い、S の増えた分と、κ∫(T'/T)² dx の時間の積分を返す。"""
    dx = 1 / len(T)
    S0 = np.sum(np.log(T)) * dx
    prod, prev, mono = 0.0, S0, True
    for _ in range(steps):
        F = np.diff(T) / dx
        prod += np.sum(F * F / (T[1:] * T[:-1])) * dx * dt
        T = T + dt * np.diff(np.concatenate(([0.0], F, [0.0]))) / dx
        S = np.sum(np.log(T)) * dx
        mono &= S >= prev - 1e-14
        prev = S
    return prev - S0, prod, mono, T


dS1, pr1, mono1, Tend = rod(300 + 100 * np.cos(pi * xg) + 40 * np.cos(3 * pi * xg), 24000, 0.2 * dx * dx)
check("発展4 (1) 数値で追う：S は減らず、増えた分は κA∫(1/T²)(∂T/∂x)²dx の時間の積分に等しい", mono1 and near(dS1, pr1, 3e-3))
xx, tt, kap, cc, T0s, as_, Ls = sp.symbols("x t kappa c T_0 a L", positive=True)
Tf = sp.Function("T")(xx)
check("発展4 (1) 部分積分：T''/T = (T'/T)' + (T'/T)²", zero(sp.expand(sp.diff(Tf, xx, 2) / Tf - sp.diff(sp.diff(Tf, xx) / Tf, xx) - (sp.diff(Tf, xx) / Tf)**2)))
sol = T0s + as_ * sp.exp(-kap * sp.pi**2 * tt / (cc * Ls**2)) * sp.cos(sp.pi * xx / Ls)
check("発展4 (2) T0 + a e^(−t/τ) cos(πx/L) は拡散方程式と、端の条件を満たす",
      zero(cc * sp.diff(sol, tt) - kap * sp.diff(sol, xx, 2)) and sp.diff(sol, xx).subs(xx, 0) == 0 and sp.diff(sol, xx).subs(xx, Ls) == 0)
way2 = sp.integrate(sp.integrate(kap * sp.diff(sol, xx)**2 / T0s**2, (xx, 0, Ls)), (tt, 0, sp.oo))
check("発展4 (2) 方法2：時間で積分すると c L a²/(4T0²)（断面積1あたり）", zero(way2 - cc * Ls * as_**2 / (4 * T0s**2)))
ep = 0.01
check("発展4 (2) 方法1：−∫ln(1 + ε cos πx)dx = ε²/4（小さい ε）", near(-quad(lambda z: ln(1 + ep * math.cos(pi * z)), 0, 1)[0], ep**2 / 4, 1e-4))
check("発展4 (2) 鉄の棒：cAL = 350 J/K、0.875 → 0.88 J/K", near(3.5e6 * 1e-4 * 1.0, 350) and near(350 / 4 * 0.1**2, 0.875) and rnd(0.875, "0.88"))
S30 = -350 * quad(lambda z: ln(1 + 0.1 * math.cos(pi * z)), 0, 1)[0]
check("発展4 (2) 近似なしの値（0.878 J/K）でも、2けたで同じ 0.88", rnd(S30, "0.88") and near(S30, 0.875, 0.01))
xh = (np.arange(100) + 0.5) / 100
dS2, pr2, _, Te = rod(300 + 30 * np.cos(pi * xh), 20000, 0.4e-4)  # 一様になるまで（最後のむらは 0.03 K より小さい）
check("発展4 (2) 数値で追っても 350×ΔS = 0.88 J/K", near(350 * dS2, S30, 1e-3) and near(350 * pr2, S30, 5e-3) and np.ptp(Te) < 0.03)
q4 = 12.0
gen = quad(lambda z: q4 * 100 / (400 - 100 * z)**2, 0, 1)[0]  # κA(T')²/T² = q |T'|/T²（L = 1）
check("発展4 (3) 積分：1秒に 0.010 J/K", near(gen, 0.010, 1e-9))
check("発展4 (3) 収支：0.040 − 0.030 = 0.010、端の項は −0.010", near(12 / 300, 0.040) and near(12 / 400, 0.030) and near(12 / 400 - 12 / 300, -0.010))
Tr = np.linspace(0, 1, 2001)
check("発展4 (3) 逆回し：T(x, −t) は κ を −κ にかえた方程式を満たす", zero(cc * sp.diff(sol.subs(tt, -tt), tt) + kap * sp.diff(sol.subs(tt, -tt), xx, 2)))
half = quad(lambda z: math.cos(pi * z), 0, 0.5)[0] / 0.5
d4 = 30 * half
check("発展4 確かめ：半分の平均は ±2a/π = 19.1 K、−175 ln[1−(19.1/300)²] = 0.71 J/K", near(half, 2 / pi, 1e-9) and rnd(d4, "19.1") and rnd(-175 * ln(1 - (d4 / 300)**2), "0.71"))
check("発展4 誤り1：1次までだと ∫cos = 0", abs(quad(lambda z: math.cos(pi * z), 0, 1)[0]) < 1e-12)
check("発展4 誤り2：e^(−t/τ) のまま積分すると2倍の 1.75 J/K", near(2 * 0.875, 1.75))
check("発展4 誤り3：熱源まで入れると1秒に 0.010 J/K 増える", near(q4 / 300 - q4 / 400, 0.010))

# ═════════ 発展5　空気のばね ═════════


def spring(wt, gam=1.4, eps=1e-3):
    """近似なしの方程式（P0V0 = nR = T0 = 1、τ = 1）を時間で追う。返すのは、1周期の仕事、エントロピー、P のゆれの cos・sin の係数（÷ε）、θ の振幅（÷ε）。"""
    CV = 1 / (gam - 1)
    per = 2 * pi / wt

    def rhs(t, z):
        V, dV = 1 + eps * math.cos(wt * t), -eps * wt * math.sin(wt * t)
        P = z[0] / V
        q = CV * (1 - z[0])
        return [(q - P * dV) / CV, -P * dV, q * (1 / z[0] - 1)]
    n0 = max(3, int(35 / per) + 1)
    z0 = solve_ivp(rhs, (0, n0 * per), [1.0, 0, 0], method="DOP853", rtol=1e-12, atol=1e-15).y[0][-1]
    te = np.linspace(0, per, 2001)
    s_ = solve_ivp(rhs, (0, per), [z0, 0, 0], method="DOP853", rtol=1e-12, atol=1e-17, t_eval=te)
    P = s_.y[0][:-1] / (1 + eps * np.cos(wt * te[:-1])) - 1
    th = s_.y[0][:-1] - 1
    co, si = np.cos(wt * te[:-1]), np.sin(wt * te[:-1])
    amp = 2 * math.hypot(np.mean(th * co), np.mean(th * si)) / eps
    return s_.y[1][-1] / eps**2, s_.y[2][-1] / eps**2, 2 * np.mean(P * co) / eps, 2 * np.mean(P * si) / eps, amp


g5 = 1.4
okp = okw = oks = okt = True
for wt in (0.1, 0.5, 1.0, 3.0, 10.0):
    W5, S5, pc, ps, amp = spring(wt)
    a5, b5 = 1 + (g5 - 1) * wt**2 / (1 + wt**2), (g5 - 1) * wt / (1 + wt**2)
    okp &= near(pc, -a5, 5e-3) and near(ps, b5, 5e-3, 2e-3)
    okw &= near(W5, pi * b5, 5e-3)
    oks &= near(S5, pi * b5, 5e-3)
    okt &= near(amp, (g5 - 1) * wt / sqrt(1 + wt**2), 5e-3)
check("発展5 (1) P − P0 = −P0ε(a cos ωt − b sin ωt)（近似なしの運動と一致、ωτ = 0.1〜10）", okp)
check("発展5 (1) 温度の振幅 |Θ| = (γ−1)ε ωτ/√(1+ω²τ²)", okt)
ph = (1j * 2.0) / (1 - 1j * 2.0)
check("発展5 (1) iωτ/(1−iωτ) = (−ω²τ² + iωτ)/(1+ω²τ²)（ωτ = 2 で）", abs(ph - (-4 + 2j) / 5) < 1e-12)
lo, hi = spring(0.01), spring(100.0)
check("発展5 (1) ばねの強さは P0A²/V0 の 1倍（ゆっくり）と γ倍（速い）", near(-lo[2], 1, 2e-3) and near(-hi[2], 1.4, 2e-3))
check("発展5 (2) 正味の仕事 = π(γ−1)P0V0ε² ωτ/(1+ω²τ²)（近似なしの運動と一致）", okw)
check("発展5 (2) ωτ = 1、γ = 1.4 で a = 1.2、b = 0.2。右の端から縮むとき圧力が高い（反時計回り、仕事は正）", near(1 + 0.4 / 2, 1.2) and near(0.4 / 2, 0.2) and spring(1.0)[0] > 0)
r5 = minimize_scalar(lambda z: -z / (1 + z * z), bounds=(0.1, 10), method="bounded")
check("発展5 (2) 最大は ωτ = 1 で、値は 1/2", near(r5.x, 1, 1e-4) and near(-r5.fun, 0.5))
Wmax = pi / 2 * 0.4 * 1.0e5 * 1.0e-3 * 0.10**2
check("発展5 (2) 最大 0.63 J、10 rad/s、1.6 Hz", near(1.0e5 * 1.0e-3 * 0.01, 1.0) and rnd(Wmax, "0.63") and near(1 / 0.10, 10) and rnd(10 / (2 * pi), "1.6"))
check("発展5 (2) ωτ = 0.10 と 10 で 0.099、最大の約 20%", rnd(0.1 / 1.01, "0.099") and rnd(10 / 101, "0.099") and rnd(0.1 / 1.01 / 0.5 * 100, "20"))
check("発展5 (3) 1周期に増えるエントロピー × T0 = 仕事（近似なしの運動で）", oks)
CV5 = 100 / (0.4 * 300)
amp5 = 0.4 * 0.10 / sqrt(2)
check("発展5 確かめ：|Θ|² = 8.0e-4、温度の振幅 8.5 K、C_V = 0.83 J/K、k = 8.3 W/K、周期 0.63 s", near(amp5**2, 8.0e-4) and rnd(8.3 * 8.0e-4 / 2 * 0.63, "2.1e-3") and rnd(300 * amp5, "8.5") and rnd(CV5, "0.83") and rnd(CV5 / 0.1, "8.3") and rnd(2 * pi / 10, "0.63"))
check("発展5 確かめ：k|Θ|²/2 × 周期 = 2.1e-3 J/K = W/T0", rnd(CV5 / 0.1 * amp5**2 / 2 * 2 * pi / 10, "2.1e-3") and rnd(Wmax / 300, "2.1e-3"))
check("発展5 確かめ（極限）：γ → 1 と、ωτ → ∞（断熱壁）で W → 0", abs(spring(1.0, gam=1.001)[0]) < 0.01 and hi[0] < 0.02)
check("発展5 誤り2：ωτ = 10 で近似のままだと 13 J、最大の20倍", rnd(pi * 0.4 * 1.0 * 10, "13") and rnd(pi * 0.4 * 10 / Wmax, "20"))

# ═════════ 総合1　空気だけで冷やす冷凍庫 ═════════
CP, CVm = 3.5 * R, 2.5 * R
check("総合1 C_P = 29.1 J/K", rnd(CP, "29.1"))


def fridge(t, Tin, Tex, Troom=300.0, Tcold=250.0):
    """Tin から断熱で t 倍 → 圧力一定で Troom（部屋）→（すれちがい）→ Tex から断熱で 1/t 倍 → 圧力一定で Tcold（冷凍庫）→（すれちがい）→ Tin。
    P0 = 1。仕事は ∫P dV を全部の過程で直接足す。返すのは（冷凍庫から取る熱, 仕事, 部屋へ捨てる熱, 圧力の比）。"""
    # 断熱の過程を PV^γ = 一定 で追い、終わりの圧力は温度が t 倍になるところで決める
    VA = R * Tin
    VB = brentq(lambda v: (VA / v)**0.4 - t, VA * 1e-3, VA)
    pB = (VA / VB)**1.4
    w_ = quad(lambda v: (VA / v)**1.4, VB, VA, epsrel=1e-12)[0]
    VC = R * Tex / pB
    w_ += pB * (VB - VC)
    VD = VC * pB**(1 / 1.4)
    w_ -= quad(lambda v: pB * (VC / v)**1.4, VC, VD, epsrel=1e-12)[0]
    w_ -= VA - VD
    return CP * (Tcold - VD / R), w_, CP * (R * Tin * t / R - Troom), pB


qL, W1, qH, pr = fridge(1.5, 250, 300)
check("総合1 (1) B 375 K、D 200 K、圧力の比 4.13（√1.5 = 1.225 で 3.375×1.225 = 4.13）", near(250 * 1.5, 375) and near(300 / 1.5, 200) and rnd(pr, "4.13") and rnd(3.375 * 1.225, "4.13") and rnd(sqrt(1.5), "1.225"))
check("総合1 (1) t = 1.2 で D は 250 K、t < 1.2 では取り出す熱が負", near(300 / 1.2, 250) and fridge(1.15, 250, 300)[0] < 0 < fridge(1.25, 250, 300)[0])
check("総合1 (2) 体積の比 0.36、0.29、0.80", rnd(1.5**-2.5, "0.36") and rnd(0.8 * 1.5**-2.5, "0.29") and near(200 / 250, 0.8))
check("総合1 (2) 50C_P = 1.5e3 J、75C_P、仕事（∫P dV を足したもの）25C_P = 7.3e2 J", near(qL, 50 * CP, 1e-9) and near(qH, 75 * CP, 1e-9) and near(W1, 25 * CP, 1e-8) and rnd(50 * 29.1, "1.5e3") and rnd(25 * 29.1, "7.3e2") and rnd(qL, "1.5e3") and rnd(W1, "7.3e2"))
good = True
for t in (1.25, 1.4, 1.5, 1.8, 2.0):
    a, b, h_, _ = fridge(t, 250, 300)
    good &= near(a / b, 1 / (t - 1), 1e-7) and near(h_, t * a, 1e-9)
check("総合1 (3) 仕事 1 J あたり 1/(t−1)、捨てる熱は t 倍", good)
check("総合1 (4) 可逆な熱機関は 1.2Q を受け取って 0.2Q の仕事、上限 5.0、最少 10C_P、2.5倍", near(300 / 250, 1.2) and near(1 / 0.2, 5) and near(0.2 * 50, 10) and near(25 / 10, 2.5))
sr, sc = 75 / 300 + ln(300 / 375), -50 / 250 + ln(250 / 200)
check("総合1 (5) 0.027C_P + 0.023C_P = 0.050C_P = 1.5 J/K（ln 1.25 = 0.223）", rnd(ln(1.25), "0.223") and rnd(sr, "0.027") and rnd(sc, "0.023") and near(sr + sc, 0.05, 1e-9) and rnd(0.05 * 29.1, "1.5"))
check("総合1 (5) 300 K をかけると 15C_P = 25C_P − 10C_P", near(300 * 0.05, 15) and 25 - 10 == 15)
check("総合1 (6) 図2：t = 1.2 で 0 と 5.0、1.5 で 50 と 2.0、2 で 100 と 1.0", near(250 - 300 / 1.2, 0, 0, 1e-9) and near(1 / 0.2, 5) and near(250 - 300 / 1.5, 50) and near(1 / 0.5, 2) and near(250 - 300 / 2, 100) and near(1 / 1.0, 1))
# (7) S を ∫dQ/T で数え、T = 300 e^{S/C_P} になるか
S7 = quad(lambda T: (CVm + R) / T, 300, 375)[0]
check("総合1 (7) 圧力一定で 300 K → 375 K：S の差は C_P ln 1.25、T = 300 e^{S/C_P}", near(S7, CP * ln(1.25), 1e-10) and near(300 * exp(S7 / CP), 375, 1e-10))
ar = quad(lambda z: 100 * exp(z / CP), 0, CP * ln(1.25))[0]
check("総合1 (7) 囲まれた面積 25C_P、同じ幅の長方形は 11C_P", near(ar, 25 * CP, 1e-9) and rnd(50 * ln(1.25), "11"))
up_ = quad(lambda z: 300 * exp(z) - 300, 0, ln(1.25))[0]
dn_ = quad(lambda z: 250 - 200 * exp(z), 0, ln(1.25))[0]
check("総合1 (7) はみ出した分は約 14C_P、長方形が冷凍庫から取り出す熱は 56C_P", rnd(up_ + dn_, "14") and rnd(250 * ln(1.25), "56") and near(up_ + dn_ + 50 * ln(1.25), 25, 1e-9))
good = True
for t in (1.1, 1.25, 1.5):
    a, b, h_, _ = fridge(t, 300, 250)
    good &= near(a / b, 250 / (300 * t - 250), 1e-6) and near(a, 250 * CP * (t - 1) / t, 1e-9) and near(h_, 300 * CP * (t - 1), 1e-9)
check("総合1 (8) 仕事 1 J あたり 250/(300t − 250)（∫P dV を足して）", good)
a, b, h_, p8 = fridge(1.25, 300, 250)
check("総合1 (8) t = 1.25：50C_P、75C_P、25C_P、2.0、圧力の比 2.18", near(a, 50 * CP, 1e-9) and near(h_, 75 * CP, 1e-9) and near(b, 25 * CP, 1e-7) and near(a / b, 2.0, 1e-7) and rnd(p8, "2.18") and rnd(1.25**3, "1.953") and rnd(1.953 * 1.118, "2.18") and rnd(sqrt(1.25), "1.118"))
a, b, _, _ = fridge(1.1, 300, 250)
check("総合1 (8) t が 1.2 より小さくても冷やせる（t = 1.1）。t → 1 で 5.0", a > 0 and b > 0 and near(250 / (300 * 1.0001 - 250), 5, 1e-3))
# すれちがい：壁の両側の温度の差 d を保ったときに生まれるエントロピー → d とともに 0 へ
gx = [quad(lambda T: CP * (1 / (T) - 1 / (T + d)), 250, 300)[0] for d in (5.0, 0.5, 0.05)]
check("総合1 (8) すれちがいで生まれるエントロピーは、温度の差を小さくすると0に近づく", gx[0] > gx[1] > gx[2] > 0 and gx[2] / CP < 1e-4)
check("総合1 確かめ：25C_V + 25R = 25C_P", near(CVm * (375 - 250) - CVm * (300 - 200) + R * 75 - R * 50, 25 * CP))
vb = 1.5 / 1.5**1.4
check("総合1 誤り1：1.5^1.4 = 1.76、V_B = 0.85V_A、PV^γ は 1.4倍", rnd(1.5**1.4, "1.76") and rnd(vb, "0.85") and rnd(1.5**1.4 * vb**1.4, "1.4"))
check("総合1 誤り2：300/50 = 6.0 は部屋へ捨てる熱（5.0 + 1.0）", near(300 / 50, 6) and near(5 + 1, 6))
check("総合1 誤り3：250 K をかけると 12.5C_P", near(250 * 0.05, 12.5))

print("\nすべて OK" if ok_all else "\nNG あり")
sys.exit(0 if ok_all else 1)
