"""問題集 第32巻の目次案（/tmp/plans/p32.md）と読み物の目次案（/tmp/plans/r32.md）に書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。
できるだけ、ねらいの式とは別の道（数値積分、時間を刻む計算、しらみつぶし）で確かめる。"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq, minimize_scalar

R = 8.314
g = 9.8
pi = math.pi
ln = math.log
ng = 0


def check(name, cond):
    global ng
    ok = bool(cond)
    print(("OK " if ok else "NG ") + name)
    if not ok:
        ng += 1


def rel(a, b, tol=0.006):
    return abs(a - b) <= tol * abs(b)


def zero(x):
    return sp.simplify(x) == 0


# ═════════ 基本1：第0法則がないと温度は決まらない
PA, VA, PC, VC, L, L0, a, b, c, f = sp.symbols("P_A V_A P_C V_C L L_0 a b c f", positive=True)
fB = a * PC * VC * (L - L0)
elim = fB.subs(PC, PA * (VA - b) / VC)
check("基本1 (1) C を消すと f = a P_A (V_A−b)(L−L0)（P_C, V_C が残らない）",
      zero(elim - a * PA * (VA - b) * (L - L0)) and not elim.has(VC) and not elim.has(PC))
check("基本1 (2) θ_B = f/(a(L−L0)) が θ_C = P_C V_C と等しい", zero(fB / (a * (L - L0)) - PC * VC))
check("基本1 (3) 形をかえた式では、同じ P_C V_C = 200 J の C でも P_C(V_C+c) が 300 J と 400 J",
      rel(1.0e5 * (2.0e-3 + 1.0e-3), 300) and rel(2.0e5 * (1.0e-3 + 1.0e-3), 400) and rel(1.0e5 * 2.0e-3, 200) and rel(2.0e5 * 1.0e-3, 200))
check("基本1 (3) 張力の比は 4/3", rel(400 / 300, 4 / 3))

# ═════════ 基本2：2つの測定から状態方程式
T, P, V, n, Rs, e = sp.symbols("T P V n R e", positive=True)
aa, bb = sp.symbols("a b", positive=True)
Vs = n * Rs * T / P - n * aa / T + n * bb
check("基本2 (1) 2つの偏微分は V = nRT/P − na/T + nb から出る",
      zero(sp.diff(Vs, T) - (n * Rs / P + n * aa / T**2)) and zero(sp.diff(Vs, P) + n * Rs * T / P**2))
d1 = n * Rs / P + n * aa / T**2
d2 = -n * Rs * T / P**2
d2bad = d2 - n * e * T
check("基本2 (1) 順序交換：もとの組は合い、e を足した組は合わない（差 ne）",
      zero(sp.diff(d1, P) - sp.diff(d2, T)) and zero(sp.diff(d1, P) - sp.diff(d2bad, T) - n * e))
av, TB = 0.0165, 330.0
bv = av / TB
check("基本2 (3) b = a/T_B = 5.0e-5 m³/mol", rel(bv, 5.0e-5))
dv = bv - av / 220
check("基本2 (3) 220 K での V − nRT/P = −2.5e-5 m³（1 mol）", rel(dv, -2.5e-5))
check("基本2 (3) 1.0e5 Pa・220 K の理想気体の体積 1.83e-2 m³、ずれ −0.14%", rel(R * 220 / 1e5, 1.83e-2) and rel(dv / (R * 220 / 1e5), -0.0014, 0.03))
check("基本2 (3) 1.0e7 Pa なら −14%（1次の式のままなら）", rel(dv / (R * 220 / 1e7), -0.137, 0.01))

# ═════════ 基本3：すき間のある部屋を暖める
PV, T1, T2 = 1.0e5 * 50, 280.0, 300.0
n1, n2 = PV / (R * T1), PV / (R * T2)
check("基本3 (1) 出ていく割合 1/15（6.7%）", rel(1 - n2 / n1, 1 / 15))
Q = quad(lambda t: PV / (R * t) * 3.5 * R, T1, T2)[0]
check("基本3 (2) Q = (7/2)PV ln(T2/T1) = 1.2e6 J（ln(15/14) = 0.0690）", rel(Q, 3.5 * PV * ln(15 / 14)) and rel(Q, 1.207e6, 0.002) and rel(ln(15 / 14), 0.0690, 0.001))
check("基本3 (3) 閉めきった部屋 8.9e5 J", rel(2.5 * PV * 20 / 280, 8.93e5))
# 外へ出た分：dn モルを温度 t で押し出す。空気が持ち出す (5/2)R t と、外を押す仕事 R t
out = quad(lambda t: PV / (R * t * t) * (2.5 * R * t + R * t), T1, T2)[0]
check("基本3 (4) 持ち出す分＋外を押す仕事 ＝ Q（部屋の中の (5/2)PV は変わらない）", rel(out, Q, 1e-9))
check("基本3 (4) 部屋の中の (5/2)PV = 1.25e7 J、Q はその約 10%", rel(2.5 * PV, 1.25e7) and rel(Q / (2.5 * PV), 0.0966))
step = sum(PV / (R * t) * 3.5 * R * 0.01 for t in np.arange(280.005, 300, 0.01))
check("基本3 (2) 0.01 K ずつ足しても同じ", rel(step, Q, 1e-6))

# ═════════ 基本4：体積2倍への4つの道（nRT0、nR を単位）
Tad = 2 ** (-2 / 3)
check("基本4 圧力一定：W' = 1, ΔU = 1.5, Q = 2.5, ΔS = 2.5 ln2 = 1.73",
      rel(quad(lambda v: 1.0, 1, 2)[0], 1) and rel(quad(lambda t: 2.5 / t, 1, 2)[0], 1.733))
check("基本4 温度一定：W' = Q = ln2 = 0.693, ΔS = 0.693", rel(quad(lambda v: 1 / v, 1, 2)[0], 0.693))
Wad = quad(lambda v: v ** (-5 / 3), 1, 2)[0]
check("基本4 断熱：T = 0.630 T0, W' = −ΔU = 0.555, ΔS = 0", rel(Tad, 0.630) and rel(Wad, 0.555) and rel(Wad, 1.5 * (1 - Tad), 1e-9) and abs(1.5 * ln(Tad) + ln(2)) < 1e-12)
check("基本4 2^{2/3} = 1.587", rel(2 ** (2 / 3), 1.587, 0.0005))
check("基本4 外にする仕事の順：圧力一定 > 温度一定 > 断熱 > 真空へ", 1 > ln(2) > Wad > 0)

# ═════════ 基本5：T–S 平面のサイクル（σ = 1.0 J/K）
s = 1.0
check("基本5 (1) カルノー：Q_H = 600 J, Q_L = 300 J, W' = 300 J, η = 0.5", 600 * s - 300 * s == 300)
Qa = quad(lambda x: 300 + 300 * x, 0, 1)[0]
check("基本5 (2) ア：受け取る熱 450 J, W' = 150 J, η = 1/3", rel(Qa, 450) and rel(1 - 300 / Qa, 1 / 3))
Qb_out = quad(lambda x: 300 + 300 * x, 0, 1)[0]
check("基本5 (2) イ：受け取る熱 600 J, W' = 150 J, η = 1/4", rel(600 - Qb_out, 150) and rel(1 - Qb_out / 600, 0.25))

# ═════════ 基本6：閉めきった部屋
E = 100 * 3600
nr = 1.0e5 * 50 / (R * 290)
check("基本6 (1) 100 W を1時間で 3.6e5 J", E == 3.6e5)
check("基本6 (2) 空気 2.07e3 mol、C_V = 4.3e4 J/K、上がりは 8.4 K", rel(nr, 2.074e3) and rel(2.5 * nr * R, 4.31e4) and rel(E / (2.5 * nr * R), 8.35))

# ═════════ 基本7：等しい仕事の目盛り、等しい効率の目盛り
TH, TL = 373.15, 273.15
Ts = [TH]
q = 1.0
for i in range(100):  # 仕事 q(T−T') をどれも同じ 100q/100 にする
    Ts.append(Ts[-1] - (TH - TL) / 100)
Qs = [q * t for t in Ts]
works = [Qs[i] - Qs[i + 1] for i in range(100)]
check("基本7 (1) 等しい仕事 → 等しい温度差 1.0 K", max(works) - min(works) < 1e-9 and rel(Ts[0] - Ts[1], 1.0))
r = (TL / TH) ** (1 / 100)
check("基本7 (2) 等しい効率 → 1つの効率 0.31%", rel(1 - r, 0.0031, 0.01))
check("基本7 (2) ln(373.15/273.15) = 0.3120", rel(ln(TH / TL), 0.3120, 0.0005))
TH_ = lambda t: 100 * ln(t / TL) / ln(TH / TL)
check("基本7 (3) Θ = 50 は T = √(273.15×373.15) = 319.3 K（46.1 °C）", rel(math.sqrt(TH * TL), 319.26, 1e-4) and rel(TH_(math.sqrt(TH * TL)), 50, 1e-9) and rel(319.26 - 273.15, 46.1, 0.002))
check("基本7 (3) 全体の効率はどちらの刻みでも 0.268", rel(1 - TL / TH, 0.268, 0.001))
k = 0
t = TH
while t > TL * 1.0000001:
    t *= r
    k += 1
check("基本7 (2) 効率の等しい100台で、ちょうど氷の点に着く", k == 100)

# ═════════ 基本8：温度を下げてから使う
check("基本8 (1) 直接 500 J、(2) 400 K に落としてから 250 J", rel(1000 * (1 - 300 / 600), 500) and rel(1000 * (1 - 300 / 400), 250))
dS = 1000 * (1 / 400 - 1 / 600)
check("基本8 (3) ΔS = 0.833 J/K, T_L ΔS = 250 J", rel(dS, 0.8333) and rel(300 * dS, 250))
QH, THs, TLs, Wp = sp.symbols("Q_H T_H T_L W", positive=True)
Stot = -QH / THs + (QH - Wp) / TLs
check("基本8 (4) W' = Q_H(1−T_L/T_H) − T_L ΔS", zero(QH * (1 - TLs / THs) - TLs * Stot - Wp))

# ═════════ 基本9：U–S グラフ（C = bT、b = 0.010 J/K²）
b9 = 0.010
U9 = lambda S: S * S / (2 * b9)
S1, S2 = b9 * 7, b9 * 1
Um = (U9(S1) + U9(S2)) / 2
check("基本9 (1) dU/dS = T", rel((U9(S1 + 1e-7) - U9(S1 - 1e-7)) / 2e-7, 7, 1e-6))
Tc = brentq(lambda t: b9 * t * t / 2 - Um, 0.1, 10)
check("基本9 (2) 触れ合わせる：5 K、ΔS = 0.020 J/K", rel(Tc, 5) and rel(2 * b9 * Tc - S1 - S2, 0.020))
check("基本9 (3) 可逆な熱機関：4 K、仕事 0.090 J", rel((S1 + S2) / 2 / b9, 4) and rel(U9(S1) + U9(S2) - 2 * U9((S1 + S2) / 2), 0.090))
check("基本9 (3) 弦の中点の高さ 0.125 J、曲線は 0.080 J（差の2倍が仕事）", rel(Um, 0.125) and rel(U9(0.04), 0.080) and rel(2 * (Um - U9(0.04)), 0.090))
check("基本9 初めの U は 0.245 J と 0.005 J", rel(U9(S1), 0.245) and rel(U9(S2), 0.005))

# ═════════ 標準1：持ち上げた空気
M, cp = 0.029, 3.5 * R
lapse = M * g / cp
check("標準1 (1) 1 m あたり 9.8e-3 K（100 m で約 1 K）、C_P = 29.1 J/(mol·K)", rel(lapse, 9.77e-3) and rel(cp, 29.1))
# 断熱の式を直接：温度が一様な大気 P = P0 exp(−Mgz/RT0) の中を 100 m 持ち上げる
T0 = 290.0
pr = math.exp(-M * g * 100 / (R * T0))
check("標準1 (1) 100 m を有限の式で計算しても −0.97 K", rel(T0 * pr ** (2 / 7) - T0, -0.97, 0.01))
w = g * math.sqrt(M / (cp * T0))
check("標準1 (2) ω = g√(M/(C_P T0)) = 0.0182 /s、周期 3.5e2 s（約6分）", rel(w, 0.0182) and rel(2 * pi / w, 346))


def lift(z, y, G):  # 近似なしの運動：まわりの温度 T0 − Gz、かたまりは断熱
    zz, vv = y
    Ta = T0 - G * zz
    pr_ = math.exp(-M * g * zz / (R * T0)) if G == 0 else (Ta / T0) ** (M * g / (R * G))
    Tp = T0 * pr_ ** (2 / 7)
    return [vv, g * (Tp - Ta) / Ta]


def period(G):
    ev = lambda t, y, G: y[0]
    ev.direction = -1
    ev.terminal = True
    sol = solve_ivp(lift, (0, 5000), [10.0, 0.0], args=(G,), events=ev, rtol=1e-9, atol=1e-9)
    return 4 * sol.t_events[0][0]


check("標準1 (2) 10 m 持ち上げて放す運動を時間で追っても、周期 346 s", rel(period(0.0), 346, 0.01))
w2 = math.sqrt(g / T0 * (lapse - 6.5e-3))
check("標準1 (3) まわりが 1 km で 6.5 K 下がる：周期 6.0e2 s（約10分）", rel(2 * pi / w2, 598, 0.01) and rel(period(6.5e-3), 598, 0.02))
sol = solve_ivp(lift, (0, 400), [10.0, 0.0], args=(12e-3,), rtol=1e-9)
check("標準1 (3) まわりが 1 km で 12 K 下がるなら、戻ってこないで上がり続ける", np.all(np.diff(sol.y[0]) > 0))

# ═════════ 標準2：吹きこむ空気、吹き出す空気
check("標準2 (1) T = γT0 = 420 K（C_V(T−T0) = RT0）", rel(300 + R * 300 / (2.5 * R), 420))
check("標準2 (1) 入る物質量は、同じ瓶に 300 K で入る量の 1/1.4 = 0.714", rel(300 / 420, 0.714))
dS2 = 3.5 * ln(1.4)
check("標準2 (2) ΔS = (7/2)R ln1.4 = 1.18R = 9.8 J/K（1 mol、ln1.4 = 0.336）", rel(dS2, 1.178) and rel(dS2 * R, 9.79) and rel(ln(1.4), 0.3365, 0.001))
Tr = 4 ** (-2 / 7)
check("標準2 (3) 残る空気 0.673×300 = 202 K、残る割合 0.371", rel(Tr * 300, 202) and rel(4 ** (-5 / 7), 0.371) and rel(1 / (4 * Tr), 0.371))
# 少しずつ出していく計算（残っている空気の C_V dT = −(出る分を押し出す仕事)）で確かめる
nn, tt = 1.0, 300.0
p0 = nn * tt
while nn * tt > p0 / 4:
    dn = 1e-5 * nn
    tt -= tt * dn / (2.5 * nn)
    nn -= dn
check("標準2 (3) 少しずつ出す計算でも 202 K・0.371", rel(tt, 202, 0.003) and rel(nn, 0.371, 0.003))
check("標準2 (4) 閉めて 300 K に戻すと、吹きこんだ瓶 0.714P0、吹き出した瓶 1.49P0", rel(1 / 1.4, 0.714) and rel(1 / Tr, 1.486))

# ═════════ 標準3：熱を入れても冷える区間（P0V0 を単位）
v = sp.symbols("v", positive=True)
Pl = 4 - v
check("標準3 (1) nRT = v(4−v)、最高は v = 2 で 4（A・B は 3）", sp.solve(sp.diff(v * Pl, v), v) == [2] and (v * Pl).subs(v, 2) == 4 and (v * Pl).subs(v, 1) == 3 and (v * Pl).subs(v, 3) == 3)
dq = sp.expand(sp.Rational(3, 2) * sp.diff(v * Pl, v) + Pl)
check("標準3 (2) dQ/dv = 10 − 4v、変わり目は v = 5/2", zero(dq - (10 - 4 * v)) and sp.solve(dq, v) == [sp.Rational(5, 2)])
Qin = sp.integrate(dq, (v, 1, sp.Rational(5, 2)))
Qo = sp.integrate(dq, (v, sp.Rational(5, 2), 3))
Wn = 4 - 3 * ln(3)
check("標準3 (3) 入る熱 9/2、出る熱 −1/2、W' = 4 − 3 ln3 = 0.704、η = 0.156", Qin == sp.Rational(9, 2) and Qo == -sp.Rational(1, 2) and rel(Wn, 0.704) and rel(Wn / 4.5, 0.1565))
check("標準3 (3) 熱の合計でも 4.5 − 0.5 − 3.296 = 0.704", rel(4.5 - 0.5 - 3 * ln(3), Wn, 1e-9) and rel(3 * ln(3), 3.296))
check("標準3 誤り：直線の正味の熱 4 で割ると 0.176", rel(Wn / 4, 0.176))
check("標準3 (4) 最高・最低の温度の比 4:3 のカルノーは 0.25", rel(1 - 3 / 4, 0.25))
check("標準3 (2) v = 5/2 で断熱線の傾き −γP/V = −1（直線と同じ）", rel(-(5 / 3) * 1.5 / 2.5, -1))
check("標準3 (2) 2 < v < 5/2 では熱が入るのに T が下がる", all((10 - 4 * x) > 0 and (4 - 2 * x) < 0 for x in np.linspace(2.01, 2.49, 20)))

# ═════════ 標準4：おもりを一度にのせる（2原子、P1 = 1、V1 = 1、nRT1 = 1）


def jump(T_, P_, Pnew):  # 一定の外圧 Pnew で断熱：2.5(T'−T) = Pnew(V − V')
    return (2.5 * T_ + Pnew * T_ / P_) / 3.5


Ta = jump(1, 1, 2)
check("標準4 (1) 一度に2倍：T = 9/7 = 1.286、V = 9/14 = 0.643", rel(Ta, 9 / 7, 1e-9) and rel(Ta / 2, 9 / 14, 1e-9))
check("標準4 (1) 準静的なら T = 2^{2/7} = 1.219、V = 0.610", rel(2 ** (2 / 7), 1.219) and rel(2 ** (2 / 7) / 2, 0.610))
Sg = 3.5 * ln(9 / 7) - ln(2)
check("標準4 (2) ΔS = (7/2)nR ln(9/7) − nR ln2 = 0.187nR（ln(9/7) = 0.2513）", rel(Sg, 0.1865) and rel(ln(9 / 7), 0.2513, 0.0005))
Tb = jump(Ta, 2, 1)
check("標準4 (3) 取り去ると T = 54/49 = 1.10、V = 54/49（始めより上）", rel(Tb, 54 / 49, 1e-9))
check("標準4 (3) エネルギー：気体 ΔU 25/98 ＋ 残るおもり 5/49 ＝ 足したおもりの下がった分 5/14",
      rel(2.5 * (Tb - 1), 25 / 98, 1e-9) and rel(Tb - 1, 5 / 49, 1e-9) and rel(2.5 * (Tb - 1) + (Tb - 1), 5 / 14, 1e-9) and rel(1 - Ta / 2, 5 / 14, 1e-9))
Th = jump(jump(1, 1, 1.5), 1.5, 2)
check("標準4 (4) 半分ずつ：8/7、続いて 23/21 倍、T = 184/147 = 1.252", rel(jump(1, 1, 1.5), 8 / 7, 1e-9) and rel(Th, 184 / 147, 1e-9) and rel(Th, 1.252))
Sg2 = 3.5 * ln(Th) - ln(2)
check("標準4 (4) ΔS は 0.093nR（およそ半分）", rel(Sg2, 0.0926, 0.01) and 0.45 < Sg2 / Sg < 0.55)

# ═════════ 標準5：再生器（1 mol、2原子、R を単位、600 K と 300 K、体積4倍）
Qi, Ql, Qv = 600 * ln(4), 300 * ln(4), 2.5 * 300
W5 = Qi - Ql
check("標準5 (1) 等温で入る 832R、出る 416R、体積一定で 750R", rel(Qi, 831.8) and rel(Ql, 415.9) and Qv == 750)
check("標準5 (1) η = 416/1582 = 0.263", rel(W5 / (Qi + Qv), 0.263))
dS5 = Qv * (1 / 300 - 1 / 600)
check("標準5 (2) 1サイクルのエントロピーの増加 1.25R = 10.4 J/K", rel(dS5, 1.25) and rel(dS5 * R, 10.4))
check("標準5 (2) 失われた仕事 T_LΔS = 375R = 0.5×1582R − 416R", rel(300 * dS5, 375) and rel(0.5 * (Qi + Qv) - W5, 375, 1e-9))


def regen(N):  # N 個の大きな蓄熱の物を等しい間隔の温度で置き、順に触れさせる
    Tk = [300 + 300 * i / (N + 1) for i in range(1, N + 1)]
    store = [0.0] * N
    t_ = 600.0
    for i in reversed(range(N)):
        store[i] += 2.5 * (t_ - Tk[i])
        t_ = Tk[i]
    t_ = 300.0
    for i in range(N):
        store[i] -= 2.5 * (Tk[i] - t_)
        t_ = Tk[i]
    return max(abs(x) for x in store), 2.5 * (600 - t_)


for N, eta in ((1, 0.345), (4, 0.424)):
    bal, extra = regen(N)
    check(f"標準5 (3) 蓄熱の物が {N} 個：蓄熱の物は1サイクルで元に戻り、η = {eta}", bal < 1e-9 and rel(extra, 750 / (N + 1)) and rel(W5 / (Qi + extra), eta))
check("標準5 (3) 数を増やすと 0.5 に近づく", abs(W5 / (Qi + regen(100000)[1]) - 0.5) < 1e-4)

# ═════════ 標準6：火で冷やし、火で暖める（500 K, 300 K, 250 K）
lim = (1 / 300 - 1 / 500) / (1 / 250 - 1 / 300)
check("標準6 (1) Q3/Q1 の上限 2.0", rel(lim, 2.0, 1e-9))
check("標準6 (2) 熱機関 0.40 × 冷凍機 5.0 = 2.0", rel((1 - 300 / 500) * 250 / 50, 2.0, 1e-9))
check("標準6 (3) 300 K の部屋へ 3.0 倍", rel(1 + lim, 3.0, 1e-9))
check("標準6 (3) 誤り・比べ：効率 0.40 で電気にしてヒーターなら 0.40 倍、その電気でヒートポンプ（6.0 倍）なら 2.4 倍、排熱 0.60 も部屋に入れれば 3.0 倍", rel(300 / 50, 6.0) and rel(0.4 * 6, 2.4) and rel(0.4 * 6 + 0.6, 3.0))
check("標準6 (4) T1 を限りなく高くすると Q3/Q1 → 5.0、T1 = 300 K なら 0", rel((1 / 300 - 1 / 1e12) / (1 / 250 - 1 / 300), 5.0) and (1 / 300 - 1 / 300) == 0)

# ═════════ 標準7：お湯からも、冷えた物からも（T0 = 300 K, C = 4.2e3 J/K）
C7, T07 = 4.2e3, 300.0


def W7(T_):  # 可逆な熱機関を少しずつ動かして足す
    return quad(lambda t: C7 * (1 - T07 / t), T07, T_)[0]


check("標準7 (1) W = C[(T−T0) − T0 ln(T/T0)]", rel(W7(360), C7 * (60 - 300 * ln(1.2)), 1e-9) and rel(W7(250), C7 * (-50 + 300 * ln(1.2)), 1e-9))
check("標準7 (2) 360 K：2.2e4 J（熱 2.5e5 J の 8.8%）、ln1.2 = 0.1823", rel(W7(360), 2.23e4) and rel(C7 * 60, 2.52e5) and rel(W7(360) / 2.52e5, 0.088) and rel(ln(1.2), 0.1823, 0.0005))
check("標準7 (2) 250 K：2.0e4 J", rel(W7(250), 1.97e4))
check("標準7 (3) 近くでは C(T−T0)²/(2T0)：±10 K で 7.0e2 J", rel(C7 * 100 / 600, 700) and rel(W7(310), 700, 0.03) and rel(W7(290), 700, 0.03))
check("標準7 (3) 傾き C(1−T0/T)：高温側で C に近づき、T→0 で限りなく急", rel(C7 * (1 - 300 / 360), 700))
dS7 = C7 * ln(300 / 360) + C7 * 60 / 300
check("標準7 (4) 放っておくと全体の ΔS = 74 J/K、T0ΔS = W", rel(dS7, 74.3) and rel(T07 * dS7, W7(360), 1e-9))

# ═════════ 標準8：熱い風と冷たい風に分ける管
check("標準8 (1) 平均の温度は変わらない (340+260)/2 = 300", (340 + 260) / 2 == 300)
x8 = 40 / 300
sT = 3.5 * 0.5 * ln(1 - x8**2)
check("標準8 (2) 温度の項 −0.031R、圧力の項 +0.693R、合計 +0.662R = 5.5 J/K（1 mol）", rel(sT, -0.0314) and rel(sT + ln(2), 0.662) and rel((sT + ln(2)) * R, 5.50))
direct = 0.5 * (3.5 * ln(340 / 300) + ln(2)) + 0.5 * (3.5 * ln(260 / 300) + ln(2))
check("標準8 (2) 半分ずつ足しても同じ", rel(direct, sT + ln(2), 1e-9))
check("標準8 (3) 入り口の圧力は 1.032 倍以上（約3%）", rel(math.exp(-sT), 1.032, 0.001))
x = math.sqrt(1 - 2 ** (-4 / 7))
check("標準8 (4) 2倍の圧力での限り：1−x² = 2^{−4/7} = 0.673、x = 0.572、128 K と 472 K", rel(2 ** (-4 / 7), 0.673) and rel(x, 0.572) and rel(300 * (1 - x), 128, 0.005) and rel(300 * (1 + x), 472, 0.005))
check("標準8 (1) 仕事：R T1 − R(平均の T) = 0", rel(R * 300, R * (0.5 * 340 + 0.5 * 260), 1e-9))

# ═════════ 標準9：目盛りのわからない温度計（g, u の形を適当に決めて、サイクルを数値で回す）
def odd_carnot(gf, du, thH, thL, VA_, VB_):
    ad = lambda V0_: solve_ivp(lambda th, y_: [-y_[0] * du(th) / gf(th)], (thH, thL), [V0_], rtol=1e-11, atol=1e-13).y[0][-1]
    VC_, VD_ = ad(VB_), ad(VA_)
    QH_ = quad(lambda V_: gf(thH) / V_, VA_, VB_)[0]
    QL_ = quad(lambda V_: gf(thL) / V_, VD_, VC_)[0]
    Wn_ = QH_ - QL_
    # 仕事を4つの部分で直接足す
    path = lambda a_, b_, V0_: solve_ivp(lambda th, y_: [-y_[0] * du(th) / gf(th), gf(th) / y_[0] * (-y_[0] * du(th) / gf(th))], (a_, b_), [V0_, 0], rtol=1e-11, atol=1e-13).y[1][-1]
    W_ = QH_ + path(thH, thL, VB_) - QL_ + path(thL, thH, VD_)
    return VC_ / VD_, QL_ / QH_, W_, Wn_


for name, gf, du in (("ア", lambda th: 5 + 0.7 * th + 0.05 * th**2, lambda th: 2 + 0.3 * th), ("イ", lambda th: math.exp(0.2 * th), lambda th: 1 + th**2)):
    rat, qr, w1, w2_ = odd_carnot(gf, du, 3.0, 1.0, 1.0, 2.5)
    check(f"標準9 (1)(2) 例{name}：体積の比が等しく、Q_L/Q_H = g(θ_L)/g(θ_H)、仕事も合う", rel(rat, 2.5, 1e-7) and rel(qr, gf(1.0) / gf(3.0), 1e-7) and rel(w1, w2_, 1e-6))
check("標準9 (3) θ = 50 の熱力学的温度 324.7 K（51.6 °C）、100 の点は 373.1 K", rel(273.15 * 2700 / 2271, 324.75, 1e-4) and rel(273.15 * 2700 / 2271 - 273.15, 51.6, 0.001) and rel(273.15 * 3102 / 2271, 373.1, 1e-4))
check("標準9 (3) 氷の点の PV は R×273.15 = 2271 J、沸く点は 3102 J", rel(R * 273.15, 2271, 1e-4) and rel(R * 373.15, 3102, 2e-4))
th_, Vo = sp.symbols("theta V", positive=True)
gfun, ufun = sp.Function("g")(th_), sp.Function("u")(th_)
check("標準9 (4) g で割ると順序交換が合い、θ で割ると g/θ が一定でないかぎり合わない",
      zero(sp.diff(sp.diff(ufun, th_) / gfun, Vo) - sp.diff(gfun / Vo / gfun, th_)) and sp.simplify(sp.diff(gfun / Vo / th_, th_) - sp.diff(sp.diff(ufun, th_) / th_, Vo)) != 0
      and zero(sp.diff(5 * th_ / Vo / th_, th_)))

# ═════════ 標準10：放したピストン（ずれ x = L/2）
check("標準10 (2) ΔS = nR ln(4/3) = 0.288nR = 2.4 J/K（1.0 mol ずつ）", rel(-ln(1 - 0.25), 0.288) and rel(ln(4 / 3) * R, 2.39))
W10 = quad(lambda xx: R * 300 * 2 * xx / (1 - xx * xx), 0, 0.5)[0]
check("標準10 (3) 温度一定でゆっくり動かして取れる仕事 7.2e2 J = T0ΔS", rel(W10, 718) and rel(W10, 300 * R * ln(4 / 3), 1e-9))
xs, Ls = sp.symbols("x L", positive=True)
Fx = n * Rs * T * (1 / (Ls + xs) - 1 / (Ls - xs))
check("標準10 (4) 合力 = T0 dS/dx = −2nRT0 x/(L²−x²)", zero(Fx - T * sp.diff(n * Rs * sp.log((Ls**2 - xs**2) / Ls**2), xs)) and zero(Fx + 2 * n * Rs * T * xs / (Ls**2 - xs**2)))
check("標準10 (1) 圧力の比は初め 3:1", rel((1 / 0.5) / (1 / 1.5), 3))

# ═════════ 発展1：3つの物（275, 275, 360 K）
Sum, Pro = 910.0, 275.0**2 * 360
check("発展1 (1) 温度の和 910 K、積 2.7225e7 K³", rel(Pro, 2.7225e7, 1e-9))
y = sp.symbols("y")
check("発展1 (1) y(910−y)² − 4×積 = (y−250)(y−360)(y−1210)", sp.expand(y * (910 - y) ** 2 - 4 * 27225000 - (y - 250) * (y - 360) * (y - 1210)) == 0)
lo, hi = 1e9, 0
for t1 in np.arange(200, 420, 0.5):  # しらみつぶし：積が減らないすべての終わりの組
    for t2 in np.arange(200, 420, 0.5):
        t3 = Sum - t1 - t2
        if t3 > 0 and t1 * t2 * t3 >= Pro * (1 - 1e-9):
            lo, hi = min(lo, t3), max(hi, t3)
check("発展1 (1) しらみつぶしでも 250 K 〜 360 K", abs(lo - 250) < 0.6 and abs(hi - 360) < 0.6)
check("発展1 (2) 終わり 330, 330, 250 K：和も積も初めと同じ", 330 + 330 + 250 == 910 and 330**2 * 250 == 275**2 * 360)
check("発展1 (2) 熱：360 K の物が 30C、冷やす物が 25C を出し、残る物が 55C を受け取る", 360 - 330 == 30 and 275 - 250 == 25 and 330 - 275 == 55)
# 可逆な熱機関と冷凍機を少しずつ動かして着くか：高温 h、受け手 m、冷やす物 c
h, m_, c_ = 360.0, 275.0, 275.0
while h - m_ > 1e-3:
    dq_ = 1e-3
    w_ = dq_ * (1 - m_ / h)
    qc = w_ / (m_ / c_ - 1) if m_ - c_ > 1e-6 else None
    if qc is None or qc > 5e-3:
        qc = 5e-3 if qc is None else qc
        dq_ = 1e-6
        w_ = dq_ * (1 - m_ / h)
        qc = w_ / max(m_ / c_ - 1, 1e-6)
        qc = min(qc, 1e-3)
    h -= dq_
    c_ -= qc
    m_ += dq_ + qc
check("発展1 (2) 熱機関の仕事で冷凍機を回す手順を少しずつ追うと 330, 330, 250 K に着く", abs(h - 330) < 0.3 and abs(m_ - 330) < 0.3 and abs(c_ - 250) < 0.3)
check("発展1 (3) 250, 330, 330 K から出発しても、和と積が同じなので範囲は同じ 250〜360 K", rel(330 * 330 * 250, Pro, 1e-12))
# そのまま触れ合わせた場合
Tm = 910 / 3
check("発展1 そのまま触れ合わせると 303 K、ΔS = 0.025C", rel(Tm, 303.3) and rel(ln(Tm**3 / Pro), 0.02486))

# ═════════ 発展2：急いで仕事を取り出す（768 K, 300 K）
T_H, T_L, k1, k2 = 768.0, 300.0, 2.0e6, 2.0e6


def power(xx, k1, k2):  # 高温側の作業物質の温度 xx を選ぶと、低温側の温度は可逆の条件で決まる
    q1 = k1 * (T_H - xx)
    if q1 / xx >= 0.9 * k2:  # 低温側の壁が熱を通しきれない
        return -1e12 * (q1 / xx / k2), q1, None
    yy = T_L / (1 - q1 / (xx * k2))  # k2 (yy − T_L)/yy = q1/xx（1周で元に戻り、中は可逆）
    return q1 - k2 * (yy - T_L), q1, yy


res = minimize_scalar(lambda xx: -power(xx, k1, k2)[0], bounds=(400, 767.9), method="bounded", options={"xatol": 1e-6})
p, q1, yy = power(res.x, k1, k2)
check("発展2 (2) 数値で最大をさがす：1.08e8 W、η = 0.375、作業物質は 624 K と 390 K", rel(p, 1.08e8) and rel(p / q1, 0.375) and rel(res.x, 624) and rel(yy, 390))
check("発展2 (2) 式：κ(√T_H − √T_L)²、κ = k1k2/(k1+k2) = 1.0e6", rel(1.0e6 * (math.sqrt(768) - math.sqrt(300)) ** 2, 1.08e8, 1e-9) and rel(1 - math.sqrt(300 / 768), 0.375, 1e-9))
res2 = minimize_scalar(lambda xx: -power(xx, 5.0e6, 1.0e6)[0], bounds=(400, 767.9), method="bounded", options={"xatol": 1e-6})
p2 = power(res2.x, 5.0e6, 1.0e6)
check("発展2 (2) k1 ≠ k2 でも、最大のときの効率は同じ 0.375", rel(p2[0] / p2[1], 0.375, 1e-3) and rel(p2[0], 5 / 6 * 108e6, 1e-3))
check("発展2 本編の例と同じ 800 K・300 K なら 0.39（上限は 0.625）", rel(1 - math.sqrt(300 / 800), 0.388) and rel(1 - 300 / 800, 0.625))
kap = 1.0e6
Pf = lambda eta: kap * eta * (T_H - T_L / (1 - eta))
check("発展2 (1) P(η) = κη(T_H − T_L/(1−η))：η = 0 と η_C = 0.609 で 0", rel(Pf(0.375), 1.08e8) and abs(Pf(1 - 300 / 768)) < 1e-3 and rel(1 - 300 / 768, 0.609, 0.001))
check("発展2 (3) 高温側の熱 2.88e8 W、捨てる熱 1.80e8 W", rel(q1, 2.88e8) and rel(q1 - p, 1.80e8))
Sdot = (q1 - p) / T_L - q1 / T_H
check("発展2 (3) エントロピーの増え方 2.25e5 J/K 毎秒、T_L をかけると 6.75e7 W = q(η_C−η)", rel(Sdot, 2.25e5) and rel(T_L * Sdot, 6.75e7) and rel(q1 * (1 - 300 / 768 - 0.375), 6.75e7))
check("発展2 (3) 壁ごと：高温側 8.65e4、低温側 1.385e5 J/K 毎秒", rel(q1 * (1 / 624 - 1 / 768), 8.65e4) and rel((q1 - p) * (1 / 300 - 1 / 390), 1.385e5) and rel(q1 * (1 / 624 - 1 / 768) + (q1 - p) * (1 / 300 - 1 / 390), Sdot, 1e-4))
check("発展2 (3) η = 0.50 にすると仕事は 8.4e7 W（78%）、熱は 1.68e8 W（58%）", rel(Pf(0.5), 8.4e7) and rel(Pf(0.5) / 1.08e8, 0.778) and rel(Pf(0.5) / 0.5 / 2.88e8, 0.583))

# ═════════ 発展3：うすいカルノーサイクル
# 別の道：状態方程式 P = nRT/(V−b) − A/(T V²)、U = 理想気体の分 − 2A/(T V) で、うすいサイクルを数値で作る
Aq, bq = 200.0, 2.0e-5
Pg = lambda T_, V_: R * T_ / (V_ - bq) - Aq / (T_ * V_**2)
Ug = lambda T_, V_: 1.5 * R * T_ - 2 * Aq / (T_ * V_)
Tv, Vv = sp.symbols("T V", positive=True)
Psym = Rs * Tv / (Vv - bb) - aa / (Tv * Vv**2)
Usym = sp.Rational(3, 2) * Rs * Tv - 2 * aa / (Tv * Vv)
check("発展3 (1) 例の気体で (∂U/∂V)_T = T(∂P/∂T)_V − P", zero(sp.diff(Usym, Vv) - (Tv * sp.diff(Psym, Tv) - Psym)))


def adiab(T_, V_, Tend):  # dU + P dV = 0 を温度で積分
    def rhs(t_, y_):
        dUdT = 1.5 * R + 2 * Aq / (t_ * t_ * y_[0])
        dUdV = 2 * Aq / (t_ * y_[0] ** 2)
        return [-dUdT / (dUdV + Pg(t_, y_[0]))]
    so = solve_ivp(rhs, (T_, Tend), [V_], rtol=1e-11, atol=1e-16, dense_output=True)
    return so.y[0][-1]


Ta_, Vb0, dT_, dV_ = 300.0, 1.0e-3, 0.3, 2.0e-6
Qh = Ug(Ta_, Vb0 + dV_) - Ug(Ta_, Vb0) + quad(lambda V_: Pg(Ta_, V_), Vb0, Vb0 + dV_)[0]
Vc_, Vd_ = adiab(Ta_, Vb0 + dV_, Ta_ - dT_), adiab(Ta_, Vb0, Ta_ - dT_)
Ql_ = Ug(Ta_ - dT_, Vc_) - Ug(Ta_ - dT_, Vd_) + quad(lambda V_: Pg(Ta_ - dT_, V_), Vd_, Vc_)[0]
dPdT = (Pg(300.001, Vb0) - Pg(299.999, Vb0)) / 0.002
check("発展3 (1) うすいサイクルの仕事 ≈ (∂P/∂T)_V ΔT ΔV、効率 ≈ ΔT/T", rel(Qh - Ql_, dPdT * dT_ * dV_, 0.01) and rel((Qh - Ql_) / Qh, dT_ / Ta_, 0.002))
u = sp.Function("u")
sols = sp.dsolve(sp.Eq(Tv * sp.diff(u(Tv), Tv) / 3 - u(Tv) / 3, u(Tv)), u(Tv))
check("発展3 (2) P = u/3 なら T du/dT = 4u、u ∝ T⁴", zero(sols.rhs / Tv**4 - sols.rhs.subs(Tv, 1)))
check("発展3 (2) 温度を2倍にすると、1 m³ あたりのエネルギーも圧力も16倍", 2**4 == 16)
sg, dsg = 0.0728, -1.5e-4
check("発展3 (3) 水の表面を 1 m² 広げる：入る熱 0.044 J、内部エネルギー 0.117 J（293 K）", rel(-293 * dsg, 0.0440) and rel(sg - 293 * dsg, 0.117, 0.005))
# 別の道：1次式 σ(T) = α − βT の膜で、温度差1 K のカルノーサイクルの収支から
al, be = sg + 293 * 1.5e-4, 1.5e-4
check("発展3 (3) サイクルの収支：[σ(T−1) − σ(T)]/入る熱 = 1/293", rel(((al - be * 292) - (al - be * 293)) / (293 * be), 1 / 293, 1e-9))
check("発展3 (2) 理想気体を入れると (∂U/∂V)_T = 0（ジュールの法則）", zero(Tv * sp.diff(n * Rs * Tv / Vv, Tv) - n * Rs * Tv / Vv))

# ═════════ 発展4：熱の伝わる方程式とエントロピー（c, κ, L, A = 1 の単位）
N4 = 200
dx = 1 / N4
xg = (np.arange(N4) + 0.5) * dx
T4 = 300 + 100 * np.cos(pi * xg) + 40 * np.cos(3 * pi * xg)
dt = 0.2 * dx * dx
St, prod, mono = [np.sum(np.log(T4)) * dx], 0.0, True
for i in range(24000):
    F = -np.diff(T4) / dx
    g_ = np.zeros(N4 + 1)
    g_[1:-1] = F
    Tmid = np.sqrt(T4[1:] * T4[:-1])
    prod += np.sum(F * F / (T4[1:] * T4[:-1])) * dx * dt
    T4 = T4 - dt * np.diff(g_) / dx
    St.append(np.sum(np.log(T4)) * dx)
mono = np.all(np.diff(St) >= -1e-15)
check("発展4 (1) 数値で追う：S は減らず、増えた分は κ∫(∂T/∂x)²/T² dx の時間の積分に等しい", mono and rel(St[-1] - St[0], prod, 0.003))
Tx = sp.Function("T")
xx_, tt_, ks, cs = sp.symbols("x t kappa c", positive=True)
Tf = Tx(xx_)
check("発展4 (1) (κT'')/T = (κT'/T)' + κ(T'/T)²", zero(sp.expand(ks * sp.diff(Tf, xx_, 2) / Tf - sp.diff(ks * sp.diff(Tf, xx_) / Tf, xx_) - ks * sp.diff(Tf, xx_) ** 2 / Tf**2)))
eps = 0.02
S_ex = -quad(lambda xx: ln(1 + eps * math.cos(pi * xx)), 0, 1)[0]
check("発展4 (2) 小さい a：ΔS = cAL a²/(4T0²)", rel(S_ex, eps**2 / 4, 0.001))
a4, T04, D4, L4 = sp.symbols("a T_0 D L", positive=True)
way2 = sp.integrate(cs * D4 * (a4 * sp.pi / L4) ** 2 * (L4 / 2) * sp.exp(-2 * D4 * (sp.pi / L4) ** 2 * tt_) / T04**2, (tt_, 0, sp.oo))
check("発展4 (2) 時間の積分からも同じ c a² L/(4T0²)（断面積1）", zero(way2 - cs * a4**2 * L4 / (4 * T04**2)))
check("発展4 (2) 鉄の棒（c = 3.5e6 J/(m³·K)、1.0 m、1.0e-4 m²、300 ± 30 K）：0.88 J/K", rel(3.5e6 * 1e-4 * 900 / (4 * 9e4), 0.875))
S30 = -quad(lambda xx: ln(1 + 0.1 * math.cos(pi * xx)), 0, 1)[0] * 350
check("発展4 (2) 近似なしの値とのちがいは 1% 以内", rel(S30, 0.875, 0.01))
I4 = quad(lambda xx: 100**2 / (400 - 100 * xx) ** 2, 0, 1)[0]
check("発展4 (3) 400 K と 300 K の棒：κA∫(T'/T)²dx = J(1/300 − 1/400) = κA(ΔT)²/(L T1T2)", rel(I4, 100 * (1 / 300 - 1 / 400), 1e-9) and rel(I4, 100**2 / (400 * 300), 1e-9))
check("発展4 (3) 1秒に 12 J なら 0.010 J/K 毎秒", rel(12 * (1 / 300 - 1 / 400), 0.010, 1e-9))

# ═════════ 発展5：空気のばね（P0V0 = 1, T0 = 1, nR = 1, γ = 1.4、ε の1次）


def spring(wt, gam=1.4, exact=False, eps=1e-4):
    CV = 1 / (gam - 1)
    kk = CV  # τ = 1
    per = 2 * pi / wt

    def rhs(t_, y_):
        T_, W_, S_ = y_
        V_ = 1 + eps * math.cos(wt * t_)
        dV = -eps * wt * math.sin(wt * t_)
        P_ = T_ / V_
        return [(-P_ * dV + kk * (1 - T_)) / CV, -P_ * dV, kk * (1 - T_) * (1 / T_ - 1)]
    s0 = solve_ivp(rhs, (0, per * max(3, int(30 / per) + 1)), [1.0, 0, 0], rtol=1e-10, atol=1e-14)
    y0 = [s0.y[0][-1], 0, 0]
    s1 = solve_ivp(rhs, (0, per), y0, rtol=1e-10, atol=1e-16)
    return s1.y[1][-1] / eps**2, s1.y[2][-1] / eps**2


ok1 = ok2 = True
for wt in (0.1, 0.5, 1.0, 3.0, 20.0):
    Wc, Sc = spring(wt)
    th = pi * 0.4 * wt / (1 + wt * wt)
    ok1 &= rel(Wc, th, 0.005)
    ok2 &= rel(Sc, th, 0.005)
check("発展5 (2) 近似なしで時間を追った1周期の仕事 = π(γ−1)P0V0ε² ωτ/(1+ω²τ²)（ωτ = 0.1〜20）", ok1)
check("発展5 (3) 1周期に増えるエントロピー × T0 = 失われる仕事", ok2)
ws = np.linspace(0.01, 10, 100000)
check("発展5 (2) 最大は ωτ = 1 で π(γ−1)/2 = 0.63（P0V0ε² を単位）", rel(ws[np.argmax(ws / (1 + ws**2))], 1, 0.001) and rel(pi * 0.4 / 2, 0.628))
stiff = lambda wt: (1 + 1.4 * wt**2) / (1 + wt**2)
check("発展5 (1) ばねの強さは P0A²/V0 の 1倍（ゆっくり）から γ倍（速い）", rel(stiff(1e-4), 1) and rel(stiff(1e4), 1.4) and rel(stiff(1.0), 1.2))


def phasor(wt, gam=1.4, eps=1e-4):  # 近似なしの運動から、圧力のゆれの cos・sin の成分を読む
    CV = 1 / (gam - 1)
    per = 2 * pi / wt
    n_ = max(3, int(30 / per) + 1)
    rhs = lambda t_, y_: [(y_[0] / (1 + eps * math.cos(wt * t_)) * eps * wt * math.sin(wt * t_) + CV * (1 - y_[0])) / CV]
    tt_g = np.linspace(n_ * per, (n_ + 1) * per, 2001)[:-1]
    s_ = solve_ivp(rhs, (0, (n_ + 1) * per), [1.0], rtol=1e-11, atol=1e-14, t_eval=tt_g)
    p_ = s_.y[0] / (1 + eps * np.cos(wt * tt_g)) - 1
    return 2 * np.mean(p_ * np.cos(wt * tt_g)) / eps, -2 * np.mean(p_ * np.sin(wt * tt_g)) / eps  # Re, Im（e^{iωt}）


ok3 = True
for wt in (0.1, 1.0, 5.0):
    re_, im_ = phasor(wt)
    th = -(1 + 0.4 * 1j * wt / (1 + 1j * wt))
    ok3 &= abs(re_ - th.real) < 0.003 and abs(im_ - th.imag) < 0.003
check("発展5 (1) 圧力のゆれ = −P0ε[1 + (γ−1) iωτ/(1+iωτ)]（近似なしの運動と一致）", ok3)
z = 1j
pc = 1 + 0.4 * z / (1 + z)
check("発展5 (1) ωτ = 1 の複素数の係数：1 + 0.4 i/(1+i) = 1.2 + 0.2i", rel(pc.real, 1.2) and rel(pc.imag, 0.2))
check("発展5 (2) V0 = 1.0e-3 m³, P0 = 1.0e5 Pa, ε = 0.10 なら最大 0.63 J、τ = 0.10 s なら 1.6 Hz", rel(pi * 0.2 * 100 * 0.01, 0.628) and rel(1 / (2 * pi * 0.10), 1.59))
check("発展5 (2) ωτ = 0.1 と 10 では最大の約20%", rel((0.1 / 1.01) / 0.5, 0.198) and rel((10 / 101) / 0.5, 0.198))

# ═════════ 総合1：空気だけで冷やす冷凍庫（1 mol、C_P = 29.1 J/K、P0 = 1 の単位）
CP = 3.5 * R


def fridge(tt, Tin, Tex, Tcold_end, Troom=300.0):
    """Tin から断熱で tt 倍 → 圧力一定で Troom →（とっておく分）→ Tex から断熱でふくらませる → 圧力一定で Tcold_end。
    仕事を ∫P dV で直接足す。返すのは（冷凍庫から取る熱, 仕事）。"""
    r_ = tt**3.5
    VA_, VB_ = R * Tin, R * Tin * tt / r_
    KA = VA_**1.4
    w_ = quad(lambda V_: KA / V_**1.4, VB_, VA_, epsrel=1e-11)[0]  # 押し縮める
    w_ += r_ * (VB_ - R * Tex / r_)  # 圧力一定で縮む（部屋と、とっておく分）
    VC_, VD_ = R * Tex / r_, R * Tex / tt
    KC = r_ * VC_**1.4
    w_ -= quad(lambda V_: KC / V_**1.4, VC_, VD_, epsrel=1e-11)[0]  # ふくらむ
    w_ -= 1.0 * (VA_ - VD_)  # 圧力一定でふくらむ
    return CP * (Tcold_end - Tex / tt), w_


qL, wF = fridge(1.5, 250, 300, 250)
check("総合1 (1) 375 K・200 K、圧力の比 4.13", 250 * 1.5 == 375 and 300 / 1.5 == 200 and rel(1.5**3.5, 4.13))
check("総合1 (1) 熱を取り出せる境目は t = 300/250 = 1.2", rel(250 - 300 / 1.2 + 1, 1, 1e-9))
check("総合1 (2) 取る熱 50C_P = 1.5e3 J、∫P dV で足した仕事 25C_P = 7.3e2 J、捨てる熱 75C_P", rel(qL, 50 * CP, 1e-9) and rel(wF, 25 * CP, 1e-8) and rel(qL, 1455) and rel(wF, 727.5) and rel(CP, 29.1))
check("総合1 (3) 仕事 1 J あたり 1/(t−1)（t = 1.25, 1.5, 1.8 で直接計算と一致）", all(rel(fridge(q_, 250, 300, 250)[0] / fridge(q_, 250, 300, 250)[1], 1 / (q_ - 1), 1e-7) for q_ in (1.25, 1.5, 1.8)))
check("総合1 (4) 上限 5.0、最少の仕事 10C_P、2.5倍", rel(250 / 50, 5) and rel(50 / 5, 10) and rel(25 / 10, 2.5))
s_room, s_cold = 75 / 300 - ln(1.25), ln(1.25) - 50 / 250
check("総合1 (5) 0.027C_P + 0.023C_P = 0.050C_P = 1.5 J/K、300 K をかけると 15C_P", rel(s_room, 0.0269) and rel(s_cold, 0.0231) and rel(s_room + s_cold, 0.05, 1e-9) and rel(0.05 * CP, 1.455) and rel(300 * 0.05, 25 - 10, 1e-9) and rel(ln(1.25), 0.2231, 0.001))
check("総合1 (6) t → 1.2 で 1周の熱 → 0、1 J あたりの熱 → 5.0、t = 2 では 100C_P と 1.0", abs(250 - 300 / 1.2) < 1e-9 and rel(1 / 0.2, 5) and rel(250 - 300 / 2, 100) and rel(1 / (2 - 1), 1))
area = quad(lambda s_: 300 * math.exp(s_) - 200 * math.exp(s_), 0, ln(1.25))[0]
check("総合1 (7) T–S の面積 ∫(300 − 200)e^{S/C_P}dS = 25C_P", rel(area, 25, 1e-9))
qR, wR = fridge(1.25, 300, 250, 250)
check("総合1 (8) とっておく工夫：t = 1.25 で熱 50C_P・仕事 25C_P、圧力の比 2.18", rel(qR, 50 * CP, 1e-9) and rel(wR, 25 * CP, 1e-7) and rel(1.25**3.5, 2.18))
check("総合1 (8) 250/(300t − 250)、t → 1 で 5.0", all(rel(fridge(q_, 300, 250, 250)[0] / fridge(q_, 300, 250, 250)[1], 250 / (300 * q_ - 250), 1e-6) for q_ in (1.1, 1.25, 1.5)) and rel(250 / (300 * 1.0 - 250), 5))
check("総合1 √1.5 = 1.225、√1.25 = 1.118", rel(math.sqrt(1.5), 1.225, 1e-3) and rel(math.sqrt(1.25), 1.118, 1e-3))

# ═════════ 書き手への注意に書いた数
check("注意 基本8：T_H をかける誤りは 500 J", rel(600 * dS, 500))
check("注意 標準7：ln1.2 = 0.18 とすると湯の仕事は約13% 大きくなる", rel((60 - 54.0) / (60 - 300 * ln(1.2)), 1.13, 0.003))
check("注意 標準10：速いゆれと、ゆっくりしたゆれの速さの比は √γ", rel(math.sqrt(1.4), 1.183))
check("注意 発展1：T² − 1460T + 302500 = 0 の根は 250 と 1210", 250 + 1210 == 1460 and 250 * 1210 == 302500)
check("注意 数値：ln3 = 1.0986、ln4 = 1.386、4^{−2/7} = 2^{−4/7} = 0.673", rel(ln(3), 1.0986, 1e-4) and rel(ln(4), 1.386, 1e-3) and rel(4 ** (-2 / 7), 0.673, 1e-3) and rel(2 ** (-4 / 7), 0.673, 1e-3))

# ═════════ 読み物に書く数値
check("読み物1章 圧力が 1.183 倍（三重点とくらべて）なら 323.1 K", rel(273.16 * 1.183, 323.15, 1e-4))
check("読み物1章 20 °C → 40 °C で 293 K → 313 K、比 1.07", rel(313 / 293, 1.07))
check("読み物2章 2つの道の仕事：外へ 2.0e3 J と 1.0e3 J、差は熱の差", rel(2.0e5 * 1.0e-2, 2.0e3) and rel(1.0e5 * 1.0e-2, 1.0e3))
check("読み物2章 おもり 10 kg・2.0 m・20回で 3.9e3 J、水 1.0 kg が 0.93 K", rel(20 * 10 * 9.8 * 2, 3.92e3) and rel(3.92e3 / 4.2e3, 0.933))
check("読み物2章 体積 1/20 で 300 K → 約 990 K", rel(300 * 20**0.4, 994, 0.005))
check("読み物2章 空気 1 mol を 10 K：体積一定 208 J、圧力一定 291 J、差 83 J", rel(2.5 * R * 10, 208) and rel(3.5 * R * 10, 291) and rel(R * 10, 83.1))
check("読み物3章 800 K と 300 K：1000 J から 625 J、375 J を捨てる", rel(1000 * (1 - 300 / 800), 625))
check("読み物4章 700 J をする機械と可逆な機械 625 J：差 75 J が低温の熱源から", 700 - 625 == 75 and 375 - 300 == 75)
check("読み物4章 600 → 400 → 300 K で、熱は 600 → 400 → 300 J", rel(600 * (1 - (1 - 400 / 600)), 400) and rel(400 * (1 - (1 - 300 / 400)), 300) and rel(1 - 300 / 600, (200 + 100) / 600))
check("読み物5章 1000/800 = 375/300 = 1.25 J/K", rel(1000 / 800, 1.25) and rel(375 / 300, 1.25))
check("読み物5章 1000 J が 400 K → 300 K：−2.5 + 3.33 = +0.83 J/K", rel(1000 / 300 - 1000 / 400, 0.833))
check("読み物5章 353 K と 293 K の水 1.0 kg：−373 + 409 = +36 J/K", rel(4200 * ln(323 / 353), -373) and rel(4200 * ln(323 / 293), 409) and rel(4200 * ln(323**2 / (353 * 293)), 36, 0.02))
check("読み物5章 体積2倍の自由膨張 1 mol：5.8 J/K", rel(R * ln(2), 5.76))
check("読み物6章 1 J が 400 K から 300 K へ：1/300 − 1/400 = 1/1200 J/K", rel(1 / 300 - 1 / 400, 1 / 1200, 1e-9))

print("NG の数:", ng)
sys.exit(1 if ng else 0)
