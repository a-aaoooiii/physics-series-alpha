#!/usr/bin/env python3
"""問題集 第33巻「熱力学Ⅱ」標準1〜10 の検算（乙）。
問題文で与えた値・小問の答え・解説の要になる途中の結果・確かめと「よくある誤り」の値・図の中の数値を確かめる。
できるだけ、解説の式とは別の道（数値積分、小さな刻みで追う計算、しらみつぶし、近似なしの式）で確かめる。
使い方: python3 -B ja/problems/p33/checks/check_p33_hyojun.py   （各行が OK なら合格）"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq

ok_all = True
R, g = 8.314, 9.8
ln, exp, sqrt = math.log, math.exp, math.sqrt


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, rel=1e-6, abs_=1e-9):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def shown(val, txt):
    """原稿に書いた数 txt（"0.186"、"3.5e2" など）が、丸める前の値 val を、その桁で四捨五入したものか。"""
    m, _, e = txt.partition("e")
    d = Decimal(repr(float(val))) / (Decimal(10) ** int(e or 0))
    return d.quantize(Decimal(m), rounding=ROUND_HALF_UP) == Decimal(m)


def zero(x):
    return sp.simplify(x) == 0


T, V, P, v, a, b, Rs, c = sp.symbols("T V P v a b R c", positive=True)

# ═════════ 標準1：重さのある気体 ═════════
Mw, vl = 0.018, 0.018 / 1.0e3
RT = R * 293
check("標準1 (2) 理想気体 P = P0 exp(−Mgz/RT) は dP/dz = −Mg/v を満たす（数値微分）",
      all(close((exp(-0.029 * g * (z + 1) / (R * 288)) - exp(-0.029 * g * (z - 1) / (R * 288))) / 2,
                -0.029 * g / (R * 288 / exp(-0.029 * g * z / (R * 288))), 1e-6) for z in (0, 3000, 9000)))
check("標準1 (2) 空気 RT/(Mg) ≈ 8.4e3 m、1/e ≈ 0.37", shown(R * 288 / (0.029 * g), "8.4e3") and shown(exp(-1), "0.37"))
check("標準1 (3) v_液 = 1.8e-5、水の圧力は 9.8e2 Pa 低く 1.36e3 Pa", shown(vl, "1.8e-5") and shown(Mw * g * 0.10 / vl, "9.8e2") and shown(2.34e3 - Mw * g * 0.10 / vl, "1.36e3"))
check("標準1 (3) Mgh = 0.01764 J/mol、RT = 2436 J/mol、指数 7.24e-6", close(Mw * g * 0.10, 0.01764) and shown(RT, "2436") and shown(Mw * g * 0.10 / RT, "7.24e-6"))
dPg = 2.34e3 * (1 - exp(-Mw * g * 0.10 / RT))
check("標準1 (3) 水蒸気は 0.017 Pa 低い（近似しない指数で）", shown(dPg, "0.017"))
mu_l = -vl * 980
mu_g = RT * ln(1 - dPg / 2.34e3)
check("標準1 (3) 水と水蒸気の μ はどちらも 0.0176 J/mol 下がる", shown(mu_l, "-0.0176") and shown(mu_g, "-0.0176") and close(mu_l, mu_g, 1e-6))


def F_col(shift, nz=400, H=2.0e4):  # 等温の気柱。平衡の分布から、下の層の物質を少し上へ移したときの F の変化（2次まで）
    z = (np.arange(nz) + 0.5) * H / nz
    n = np.exp(-0.029 * g * z / (R * 288))
    f = lambda m: float(np.sum(m * R * 288 * (np.log(m) - 1) + 0.029 * g * z * m))
    m = n.copy()
    m[20] -= shift
    m[200] += shift
    return f(m) - f(n)


check("標準1 (1) 平衡の分布から、どちら向きに物質を移しても F は増える（1次の変化は0）",
      F_col(1e-3) > 0 and F_col(-1e-3) > 0 and abs(F_col(1e-4) / 1e-4) < 1)
check("標準1 確かめ：水蒸気の密度 0.0173 kg/m³、0.10 m の分の重さ 0.017 N/m²", shown(2340 * Mw / RT, "0.0173") and shown(2340 * Mw / RT * g * 0.10, "0.017"))
check("標準1 誤り：980 Pa と 0.017 Pa は約6万倍", shown(980 / dPg / 1e4, "6"))
check("標準1 もう一歩：水の圧力が0になる高さ 0.24 m", shown(2.34e3 / 9800, "0.24"))

# ═════════ 標準2：コンデンサー ═════════
q, qp, k = sp.symbols("q q_p k", positive=True)
Ce = sp.Function("C_e")(T)
F0 = sp.Function("F_0")(T)
F = F0 + q**2 / (2 * Ce)
S = -sp.diff(F, T)
W = q**2 / (2 * Ce)
xx = T * sp.diff(Ce, T) / Ce
check("標準2 (1) ∫φ dq = q²/(2C_e) = ΔF", zero(sp.integrate(qp / Ce, (qp, 0, q)) - W) and zero(sp.diff(F, q) - q / Ce))
check("標準2 (2) (∂S/∂q)_T = −(∂φ/∂T)_q = q C_e'/C_e²", zero(sp.diff(S, q) + sp.diff(q / Ce, T)) and zero(sp.diff(S, q) - q * sp.diff(Ce, T) / Ce**2))
check("標準2 (2) Q = W·T C_e'/C_e、ΔU = W + Q", zero(T * (S - S.subs(q, 0)) - W * xx) and zero((F + T * S) - (F + T * S).subs(q, 0) - W * (1 + xx)))
check("標準2 (3) (ア) x = 0、(イ) x = −1", zero(xx.subs(Ce, k).doit()) and zero(xx.subs(Ce, k / T).doit() + 1))
xw = 298 * (-4.6e-3)
check("標準2 (3) (ウ) Q = −1.37 倍、ΔU = −0.37 倍", shown(xw, "-1.37") and shown(1 + xw, "-0.37"))
We = 0.5 * 78 * 8.85e-12 * (1.0e7) ** 2
check("標準2 (4) W_e = 3.45e4 J/m³、ΔT = −0.011 K", shown(We, "3.45e4") and shown(xw * We / 4.2e6, "-0.011"))
# 別の道：C_e(T) = C0 exp(−4.6e-3 (T−298))、電荷のない水は熱容量 4.2e6 一定。S 一定で q → 0 の温度を数値で
Cx = lambda t: exp(-4.6e-3 * (t - 298))
q2 = 2 * We * Cx(298)
Sx = lambda t, qq2: 4.2e6 * ln(t) + qq2 / 2 * (-4.6e-3) / Cx(t)  # S = S0(T) + (q²/2) C'/C²
tf = brentq(lambda t: Sx(t, 0) - Sx(298, q2), 297, 299)
check("標準2 (4) S 一定で放電しきった温度を数値で解いても −0.011 K", shown(tf - 298, "-0.011"))
Ux = lambda t, qq2: 4.2e6 * t + qq2 / (2 * Cx(t)) * (1 - 4.6e-3 * t)
wout = quad(lambda s: s * s * 0 + (sqrt(q2) * s / Cx(brentq(lambda t: Sx(t, q2 * s * s) - Sx(298, q2), 297, 299))) * sqrt(q2), 0, 1)[0]
check("標準2 確かめ：放電で取り出す仕事 = U の減り ≈ W_e、合わせて 1.37 W_e = CΔT", close(Ux(298, q2) - Ux(tf, 0), wout, 1e-6) and close(wout, We, 1e-3) and close(4.2e6 * (298 - tf), 1.37 * We, 2e-3))
check("標準2 誤り：符号を落とすと (イ) で Q = +W、ΔU = 2W。F の増加 q²T/(2k) を微分すると ΔS = −q²/(2k)", zero(-sp.diff(q**2 * T / (2 * k), T) + q**2 / (2 * k)))

# ═════════ 標準3：四辺形 ═════════


def cell(TL, TH, SA, SB, kind="ideal"):  # 1 mol。2本の等温線と2本の断熱線で囲む P-V 図の面積
    cv = 1.5 * R
    bb, aa = (4.27e-5, 0.364) if kind == "vdw" else (0.0, 0.0)
    vf = lambda t, s: bb + exp((s - cv * ln(t)) / R)
    p = lambda t, vv: R * t / (vv - bb) - aa / vv**2
    dv = lambda t, s: -(cv / R) * (vf(t, s) - bb) / t
    return (quad(lambda w: p(TH, w), vf(TH, SA), vf(TH, SB))[0] + quad(lambda t: p(t, vf(t, SB)) * dv(t, SB), TH, TL)[0]
            + quad(lambda w: p(TL, w), vf(TL, SB), vf(TL, SA))[0] + quad(lambda t: p(t, vf(t, SA)) * dv(t, SA), TL, TH)[0])


Sa = 1.5 * R * ln(300) + R * ln(1e-3)
check("標準3 (1) 理想気体とファン・デル・ワールス気体で、面積 = ΔTΔS（場所を変えても）",
      all(close(cell(t, t + dt, Sa + s0, Sa + s0 + ds, kd), dt * ds, 1e-6) for t, dt, s0, ds, kd in
          ((300, 10, 0, 2, "ideal"), (500, 3, 5, 1, "ideal"), (300, 10, 0, 2, "vdw"), (400, 5, 3, 4, "vdw"))))
Pw = Rs * T / (V - b) - a / V**2
Sw = c * sp.log(T) + Rs * sp.log(V - b)
PT, PV = sp.diff(Pw, T), sp.diff(Pw, V)
ST, SV = sp.diff(Sw, T), sp.diff(Sw, V)
check("標準3 (2) ∂(T,S)/∂(P,V) = +1（ファン・デル・ワールス気体で、(T,V) をはさんで）", zero((1 * SV - 0 * ST) / (PT * 1 - PV * 0) - 1))
VT = -PT / PV  # (∂V/∂T)_P
CPw = T * (ST + SV * VT)
TV_S = -SV / ST  # (∂T/∂V)_S
PV_S = PV + PT * TV_S
check("標準3 (2) 4つの関係式の符号（ファン・デル・ワールス気体で独立に）",
      zero(SV - PT) and zero(SV / PV + VT) and zero(TV_S + PT / ST) and zero(TV_S / PV_S - VT * T / CPw))
check("標準3 (3) 効率 ΔTΔS/((T+ΔT)ΔS) = ΔT/(T+ΔT)", close(10 * 2 / (310 * 2), 10 / 310))
# 共存する2相の細いサイクルを、実際に数値で：液体は縮まず膨らまず、気体は理想気体
L0, vL, cL = 4.07e4, 1.9e-5, 75.0


def flat(TL, TH):  # 1 mol が TH で全部液体→全部気体。断熱線の上では気体の割合 y が変わる
    Pst = lambda t: 1.013e5 * exp(-L0 / R * (1 / t - 1 / 373))
    sL = lambda t: cL * ln(t)
    vv = lambda t, s: vL + (s - sL(t)) * t / L0 * (R * t / Pst(t))
    dP = lambda t: L0 * Pst(t) / (R * t * t)
    s1, s2 = sL(TH), sL(TH) + L0 / TH
    return quad(lambda t: (vv(t, s2) - vv(t, s1)) * dP(t), TL, TH)[0], (s2 - s1) * (TH - TL)


ar, tds = flat(372.9, 373.0)
check("標準3 (3) 2相のサイクルの面積 = ΔTΔS、傾き L/(TΔv)（数値で。ΔT = 0.1 K）", close(ar, tds, 1e-6))
check("標準3 (3) かたむきを無視した ΔP Δv は、ΔT を小さくすると面積に近づく",
      abs((1.013e5 - 1.013e5 * exp(-L0 / R * (1 / 372.9 - 1 / 373))) * (R * 373 / 1.013e5) / ar - 1) < 0.003)
Pi, Vi, nn, CV = sp.symbols("P_i V_i n C_V", positive=True)
CP = CV + nn * Rs
Ti, Si = Pi * Vi / (nn * Rs), CV * sp.log(Pi) + CP * sp.log(Vi)
check("標準3 確かめ：理想気体のヤコビアン = (C_P − C_V)/(nR) = 1、S の式も正しい",
      zero(sp.Matrix([[sp.diff(Ti, Pi), sp.diff(Ti, Vi)], [sp.diff(Si, Pi), sp.diff(Si, Vi)]]).det() - 1)
      and zero(sp.expand_log(Si - (CV * sp.log(Ti) + nn * Rs * sp.log(Vi)), force=True).diff(Pi)) and zero(sp.expand_log(Si - (CV * sp.log(Ti) + nn * Rs * sp.log(Vi)), force=True).diff(Vi)))
r_ = 1.5**1.5
check("標準3 図1の四辺形の頂点は断熱線の上（P V^(5/3) が一定）", close(1.5 * 1.0 ** (5 / 3), (1.0 / r_) * r_ ** (5 / 3)) and close(1.5 / 1.9 * 1.9 ** (5 / 3), 1 / (1.9 * r_) * (1.9 * r_) ** (5 / 3)))

# ═════════ 標準4：音の速さ ═════════
rho, cs, al, cp, T4 = 879.0, 1.32e3, 1.2e-3, 1.7e3, 293.0
kS = 1 / (rho * cs**2)
dk = T4 * al**2 / (rho * cp)
kT = kS + dk
check("標準4 (2) κ_T − κ_S = TVα²/C_P、(∂T/∂P)_S = TVα/C_P（ファン・デル・ワールス気体で独立に）",
      zero(-1 / (V * PV) + 1 / (V * PV_S) - T * V * (VT / V) ** 2 / CPw) and zero(TV_S / PV_S - T * VT / CPw))
check("標準4 (3) κ_S = 6.53e-10、差 2.82e-10、κ_T = 9.35e-10（答えは 6.5e-10、9.4e-10）", shown(kS, "6.53e-10") and shown(dk, "2.82e-10") and shown(kT, "9.35e-10") and shown(kS, "6.5e-10") and shown(kT, "9.4e-10"))
check("標準4 (3) C_P/C_V = κ_T/κ_S = 1.43、C_V = 1.2e3", shown(kT / kS, "1.43") and shown(cp * kS / kT, "1.2e3") and zero((-1 / PV) / (-1 / PV_S) - CPw / (T * ST)))
check("標準4 (4) α/κ_T = 1.3e6 Pa/K（約13気圧）、1 K で 0.12%", shown(al / kT, "1.3e6") and shown(al / kT / 1.013e5, "13") and close(al * 100, 0.12))
check("標準4 (4) 容器が 0.06% ふくらめば、圧力は半分", close((al - 0.0006) / kT, al / kT / 2))
check("標準4 (1) 1秒に1000回の音の半波長 0.65 m", shown(1.3e3 / 1000 / 2, "0.65"))
check("標準4 確かめ：C_P − C_V = 5.1e2、引くと 1.2e3 J/K", shown(T4 * al**2 / (rho * kT), "5.1e2") and shown(cp - T4 * al**2 / (rho * kT), "1.2e3") and close(cp - T4 * al**2 / (rho * kT), cp * kS / kT, 1e-9))
check("標準4 誤り：κ_T = 6.5e-10 なら 1.8e6 Pa/K、本当の κ_T から速さは 1.1e3 m/s", shown(al / kS, "1.8e6") and shown(1 / sqrt(rho * kT), "1.1e3"))
check("標準4 もう一歩：温度一定なら 1.1e3 m/s で、測った値より 16% 小さい", shown(1 / sqrt(rho * kT), "1.1e3") and shown(1 - 1 / sqrt(rho * kT) / cs, "0.16"))
Vm = 0.0781 / 879
dkw = T4 * Vm * al**2 / cp
check("標準4 誤り：1 kg の体積 1.14e-3、1 mol の体積 8.9e-5 を混ぜると差は 2.2e-11、比は 1.03", shown(1 / rho, "1.14e-3") and shown(Vm, "8.9e-5") and shown(dkw, "2.2e-11") and shown((kS + dkw) / kS, "1.03") and dkw < dk / 10)
# 運動方程式と p = −(1/κ_S)∂u/∂x だけで格子の上の波を進め、山の動く速さを測る
nx, dx = 4000, 1.0
xg = np.arange(nx) * dx
f0 = lambda y: np.exp(-((y - 1000) / 60) ** 2)
dt = 0.5 * dx / cs
u0, u1 = f0(xg), f0(xg - cs * dt)
for _ in range(2000):
    pp = -np.diff(u1) / dx / kS
    acc = np.zeros(nx)
    acc[1:-1] = -np.diff(pp) / dx / rho
    u0, u1 = u1, 2 * u1 - u0 + dt * dt * acc
check("標準4 (1) 層ごとの運動方程式を数値で進めると、変化は 1/√(ρκ_S) で伝わる", abs((xg[int(np.argmax(u1))] - 1000) / (2001 * dt) / cs - 1) < 0.002)

# ═════════ 標準5：上がってくる岩 ═════════
Tm, ar5, r5, c5, L5 = 1.6e3, 3.0e-5, 3.3e3, 1.2e3, 4.0e5
dP5 = r5 * g * 1e3
ad = Tm * ar5 / (r5 * c5)
dv5 = 1 / 2.9e3 - 1 / 3.3e3
me = Tm * dv5 / L5
ak, mk = ad * dP5, me * dP5
check("標準5 (1) 1 km で 3.23e7 Pa、1.21e-8 K/Pa、0.39 K", shown(dP5, "3.23e7") and shown(ad, "1.21e-8") and shown(ak, "0.39"))
check("標準5 (1) Δv = 4.18e-5、1.67e-7 K/Pa、5.4 K（5.41）、10倍以上", shown(dv5, "4.18e-5") and shown(me, "1.67e-7") and shown(mk, "5.4") and shown(mk, "5.41") and mk > 10 * ak)
z5 = (1650 - 100 * ak - 1400) / (mk - ak)
check("標準5 (2) 深さ 42 km、1.63e3 K、100 km の融点 1941 K、地表まで延ばすと 1611 K", shown(z5, "42") and shown(211 / 5.02, "42") and shown(1400 + mk * z5, "1.63e3") and shown(1400 + 100 * mk, "1941") and shown(1650 - 100 * ak, "1611"))
check("標準5 (3) 1 km ごとに 1.5%、5.41 − 0.39 ≈ 5.0 K", shown(mk - ak, "5.0") and shown(c5 * (mk - ak) / L5, "0.015"))
# 別の道：エントロピー一定で少しずつ上がる（はじめは固体、融点に着いたら共存）
t5, x5, zz = 1650.0, 0.0, 100.0
h5 = 0.001
z_on = None
while zz > 41:
    zz -= h5
    if t5 < 1400 + mk * zz:
        t5 -= ak * h5
    else:
        z_on = z_on or zz
        x5 += c5 / L5 * ((t5 - (1400 + mk * zz)) - ak * h5)
        t5 = 1400 + mk * zz
check("標準5 (2)(3) 少しずつ上げて追っても、42 km で融けはじめ、1 km で 1.5% 融ける", shown(z_on, "42") and abs(x5 / (z_on - 41) - 0.015) < 0.0006)
check("標準5 確かめ：α = 0 なら 46 km（4 km 深い）、熱 6.0e3 J = 0.015 kg の融解熱", shown(250 / mk, "46") and shown(250 / mk - z5, "4") and shown(c5 * (mk - ak), "6.0e3") and close(0.015 * L5, 6.0e3))
check("標準5 誤り：地表で融点より 211 K 熱い", shown(1650 - 100 * ak - 1400, "211"))
check("標準5 もう一歩：地表まで延ばすと 6割あまり", 0.60 < z5 * c5 * (mk - ak) / L5 < 0.66)

# ═════════ 標準6：2つの結晶 ═════════
aA, aB, ep, dv6, Tp = sp.symbols("a_A a_B epsilon dv T_p", positive=True)
s6 = lambda ai: sp.integrate(ai * Tp**3 / Tp, (Tp, 0, T))
h6 = lambda ai: sp.integrate(ai * Tp**3, (Tp, 0, T))
check("標準6 (1) s = aT³/3、h − h(0) = aT⁴/4、μ − h(0) = −aT⁴/12", zero(s6(aA) - aA * T**3 / 3) and zero(h6(aA) - aA * T**4 / 4) and zero(h6(aA) - T * s6(aA) + aA * T**4 / 12))
t4 = 12 * ep / (aB - aA)
check("標準6 (2)(3) T_t⁴ = 12ε/(a_B−a_A) で μ が等しく、TΔs = Δh = 4ε", zero(ep - (aB - aA) * t4 / 12) and zero((aB - aA) * t4 / 3 - 4 * ep) and zero(ep + (aB - aA) * t4 / 4 - 4 * ep))
da = 6.0e-4
check("標準6 (4) ε = 8.0、Δs = 1.6、L = 32、45/20 = 2.25、見かけの差 0.65", close(da * 20**4 / 12, 8.0) and close(da * 20**3 / 3, 1.6) and close(20 * 1.6, 32) and close(45 / 20, 2.25) and close(2.25 - 1.6, 0.65))
num = quad(lambda t: da * t**3 / t, 0, 20)[0]
check("標準6 (4) 熱容量の差を数値積分しても 1.6 J/(mol·K)", close(num, 1.6, 1e-9))
P6 = lambda t: (8.0 - da * t**4 / 12) / 1.0e-7
check("標準6 (5) P*(0) = 8.0e7、P*(20) = 0、8.0e7[1 − (T/20)⁴] と一致", close(P6(0), 8.0e7) and abs(P6(20)) < 1e-3 and all(close(P6(t), 8.0e7 * (1 - (t / 20) ** 4), 1e-9) for t in (5, 12, 18)))
check("標準6 確かめ：20 K の傾き −1.6e7 Pa/K（微分・クラウジウス-クラペイロン）", close((P6(20 + 1e-4) - P6(20 - 1e-4)) / 2e-4, -1.6e7, 1e-6) and close(1.6 / -1.0e-7, -1.6e7) and abs((P6(1e-2) - P6(0)) / 1e-2) < 1)
check("標準6 (5) 高い圧力では B（体積の小さいほう）の μ が低い", (8.0 - da * 10**4 / 12) - 1.0e-7 * 9e7 < 0 < (8.0 - da * 10**4 / 12) - 1.0e-7 * 6e7)
kk = sp.symbols("k", positive=True)
Dk = sp.symbols("D", positive=True)
tk = kk * (kk + 1) * ep / Dk  # ε = D T^(k+1)/(k(k+1))
check("標準6 もう一歩：熱容量が T^k なら L = (k+1)ε", zero(tk * Dk / kk - (kk + 1) * ep) and zero((Dk / kk - Dk / (kk + 1)) - Dk / (kk * (kk + 1))))
check("標準6 図1：a_A = 3.0e-4、a_B = 9.0e-4、ε = 8.0 で、20 K の μ はどちらも −4.0", close(-3e-4 * 20**4 / 12, -4.0) and close(8 - 9e-4 * 20**4 / 12, -4.0))

# ═════════ 標準7：風船 ═════════
pf = lambda y: y**3 - 6 * y**2 + 11 * y
wf = lambda y: y**4 / 4 - 2 * y**3 + 5.5 * y**2
q1, q2_ = 2 - 1 / sqrt(3), 2 + 1 / sqrt(3)
check("標準7 (1) 山 1.42・6.38、谷 2.58・5.62、P/P0 = u³ − u + 6", shown(q1, "1.42") and shown(q2_, "2.58") and shown(pf(q1), "6.38") and shown(pf(q2_), "5.62") and close(3 * q1**2 - 12 * q1 + 11, 0) and all(close(pf(u + 2), u**3 - u + 6) for u in (-1.3, 0.4, 1.7)) and close(pf(q1), 6 + 2 / (3 * sqrt(3))))
check("標準7 (1) 一様な状態を半分ずつ δ かたよらせると、1.42〜2.58 の中だけエネルギーが減る", all((wf(y + 1e-3) + wf(y - 1e-3) - 2 * wf(y) < 0) == (q1 < y < q2_) for y in np.linspace(0.1, 3.5, 341)))


def split(qb):
    best = (wf(qb), qb, qb, 1.0)
    for y1 in np.linspace(0, qb, 151):
        y2 = np.linspace(qb + 1e-6, 3.6, 721)
        yy = (y2 - qb) / (y2 - y1)
        e = yy * wf(y1) + (1 - yy) * wf(y2)
        i = int(np.argmin(e))
        if e[i] < best[0] - 1e-12:
            best = (float(e[i]), y1, float(y2[i]), float(yy[i]))
    return best


b15 = split(1.5)
check("標準7 (2)(3) しらみつぶしの最小：q1 = 1、q2 = 3、割合 3/4、エネルギー 6.75", abs(b15[1] - 1) < 0.02 and abs(b15[2] - 3) < 0.02 and abs(b15[3] - 0.75) < 0.01 and abs(b15[0] - 6.75) < 1e-3)
check("標準7 (3) w(1) = 3.75、w(3) = 15.75、一様なら 6.89、差 0.14", close(wf(1), 3.75) and close(wf(3), 15.75) and shown(wf(1.5), "6.89") and shown(wf(1.5) - 6.75, "0.14") and shown(1.5**4 / 4, "1.266") and close(2 * 1.5**3, 6.75) and close(5.5 * 2.25, 12.375))
Eb = [split(y)[0] for y in (0.9, 0.95, 1.9, 2.1, 2.3)]
check("標準7 (4) 平均が1までは一様、1〜3では傾き（圧力）が 6P0", close(Eb[0], wf(0.9)) and close((Eb[3] - Eb[2]) / 0.2, 6, 1e-3) and close((Eb[4] - Eb[3]) / 0.2, 6, 1e-3))
check("標準7 確かめ：山側の面積 1/4、谷側 −1/4、w(3) − w(1) = 12", close(quad(lambda y: pf(y) - 6, 1, 2)[0], 0.25) and close(quad(lambda y: pf(y) - 6, 2, 3)[0], -0.25) and close(wf(3) - wf(1), 12))
A7 = []
for h in (5.7, 5.9, 6.0, 6.1, 6.3):
    rt = sorted(float(r.real) for r in np.roots([1, -6, 11, -h]))
    A7.append(quad(lambda y: pf(y) - h, rt[0], rt[2])[0])
check("標準7 (2) 横線を上げると上の面積が減り、下げると増え、等しくなるのは 6P0 だけ", all(A7[i] > A7[i + 1] for i in range(4)) and abs(A7[2]) < 1e-9)
check("標準7 (4) 平均が1から3までの圧力 6P0 は山の 6.38P0 より低い。山の値をまたこえるのは3より先", pf(q1) > 6 and all(pf(y) < pf(q1) for y in np.linspace(q2_, 3.15, 50)) and pf(3.5) > pf(q1))
check("標準7 誤り：6.2P0 の横線にも細い・太いの組がある", len([r for r in np.roots([1, -6, 11, -6.2]) if abs(r.imag) < 1e-9]) == 3)
check("標準7 もう一歩：平均 1.42 で太い部分は 21%", shown((q1 - 1) / 2, "0.21"))

# ═════════ 標準8：真空に引く ═════════
Lv, Lf, Ls, cw = 4.5e4, 6.0e3, 5.1e4, 75.0
rem = exp(-cw * 20 / Lv)
check("標準8 (2) 指数 0.0333、残り 0.967、近似 1 − x + x²/2 も 0.967、蒸発 3.3%", shown(cw * 20 / Lv, "0.0333") and shown(rem, "0.967") and shown(1 - 0.0333 + 0.0333**2 / 2, "0.967") and shown((1 - rem) * 100, "3.3"))
m8, t8 = 1.0, 293.0  # 0.001 K ずつ冷やす（エンタルピーの収支で）
while t8 > 273.0 + 1e-9:
    m8 *= 1 - cw * 0.001 / Lv
    t8 -= 0.001
check("標準8 (2) 少しずつ冷やして追っても 0.967", shown(m8, "0.967"))
x8 = Lv / (Lv + Lf)
check("標準8 (3) 氷 88%、水蒸気 12%、はじめの 85%（0.967 × 0.882）", shown(x8, "0.88") and shown(1 - x8, "0.12") and shown(x8, "0.882") and shown(rem * x8, "0.85") and shown(rem * x8, "0.853"))
check("標準8 (3) 1 mol の蒸発で 7.5 mol 凍る", close(Lv / Lf, 7.5))
iT = 1 / 273.16 + R / Ls * ln(6.11)
check("標準8 (4) ln 6.11 = 1.81、3.661 + 0.295、T = 253 K（−20 ℃）", shown(ln(6.11), "1.81") and shown(1e3 / 273.16, "3.661") and shown(1e3 * R / Ls * 1.81, "0.295") and shown(1 / iT, "253") and shown(1 / iT - 273.15, "-20"))
sol = solve_ivp(lambda t, p: [Ls * p[0] / (R * t * t)], (273.16, 1 / iT), [611.0], rtol=1e-10)
check("標準8 (4) クラウジウス-クラペイロンの式を数値で積分しても 100 Pa", close(sol.y[0, -1], 100, 1e-5))
check("標準8 図1：293 K の共存する圧力は 2340 Pa（三重点から L = 4.5e4 で）", shown(611 * exp(-Lv / R * (1 / 293 - 1 / 273.16)), "2.34e3"))
check("標準8 確かめ：1.5e3 + 5.1e3 = 6.6e3 J、0.147 mol の蒸発に 6.6e3 J", close(cw * 20, 1.5e3) and shown(rem * x8 * Lf, "5.1e3") and shown(cw * 20 + rem * x8 * Lf, "6.6e3") and shown(1 - rem * x8, "0.147") and shown((1 - rem * x8) * Lv, "6.6e3"))
check("標準8 誤り：逆の比なら氷 12%、出る熱 7e2 J は要る熱 4.0e4 J に足りない", shown(Lf / (Lv + Lf), "0.12") and shown(0.12 * Lf, "7e2") and shown(0.88 * Lv, "4.0e4"))

# ═════════ 標準9：割れない容器 ═════════
P9 = 10 / 7.3e-8
vw, vi = 18.0 * (1 - 4.9e-10 * P9), 19.6 * (1 - 1.2e-10 * P9)
x9 = (18.0 - vw) / (vi - vw)
check("標準9 (1) 1.37e8（1.4e8）Pa", shown(P9, "1.37e8") and shown(P9, "1.4e8"))
check("標準9 (2) 16.79、19.28、縮み 6.7%・1.6%、割合 0.486（49%）、1.21/2.49", shown(vw, "16.79") and shown(vi, "19.28") and shown(4.9e-8 * P9, "6.7") and shown(1.2e-8 * P9, "1.6") and shown(x9, "0.486") and shown(x9, "0.49") and shown(18 - vw, "1.21") and shown(vi - vw, "2.49") and shown(1.21 / 2.49, "0.49"))
P9b = (1.6 / 19.6) / 1.2e-10
check("標準9 (3) 0.0816、6.8e8 Pa、−50 ℃、2.1e8 Pa は −15 ℃、3倍以上", shown(1.6 / 19.6, "0.0816") and shown(P9b, "6.8e8") and shown(P9b * 7.3e-8, "50") and shown(2.1e8 * 7.3e-8, "15") and P9b > 3 * 2.1e8)
check("標準9 (4) 1.4e4 N（約1.4トン）、−2 ℃ で 2.7e7 Pa（約270気圧）", shown(P9 * 1e-4, "1.4e4") and shown(P9 * 1e-4 / g / 1e3, "1.4") and shown(2 / 7.3e-8, "2.7e7") and shown(2 / 7.3e-8 / 1.013e5 / 10, "27"))
# 別の道：−10 ℃ で、体積 18.0 に収まる水と氷の自由エネルギーの合計を、割合について最小にする
kw, ki = 4.9e-10, 1.2e-10


def F9(xi):  # μ の差は、P* で 0、低い圧力で氷が低い：μ_液 − μ_固 = ∫(v_液 − v_固) を P* から
    pr = brentq(lambda p: xi * 19.6 * (1 - ki * p) + (1 - xi) * 18.0 * (1 - kw * p) - 18.0, -1e9, 1e10)
    mu = lambda v0, kap, p: v0 * 1e-6 * (p - kap * p * p / 2)
    d0 = mu(18.0, kw, P9) - mu(19.6, ki, P9)  # μ_液(P*) = μ_固(P*) となるよう、氷に足す定数
    return xi * (mu(19.6, ki, pr) + d0) + (1 - xi) * mu(18.0, kw, pr) - pr * 18.0e-6


xs = np.linspace(0.0, 1.0, 2001)
check("標準9 (2) 容器の体積を決めて F を最小にする割合をさがしても 0.49", shown(xs[int(np.argmin([F9(t) for t in xs]))], "0.49"))
check("標準9 (1) 圧力が P* より低ければ氷、高ければ水の μ が低い", F9(0.3) > F9(0.486) < F9(0.7))
check("標準9 確かめ：体積 9.37 + 8.63 = 18.00", shown(x9 * vi, "9.37") and shown((1 - x9) * vw, "8.63") and shown(0.486 * 19.28, "9.37") and shown(0.514 * 16.79, "8.63"))
check("標準9 誤り：6.8e8 は 1.4e8 の約5倍、体積の割合 0.52", shown(P9b / P9, "5") and shown(x9 * vi / 18, "0.52"))
D9 = lambda p: 18.0 * (1 - kw * p) - 19.6 * (1 - ki * p)  # 負。dT/dP = −7.3e-8 × D/(−1.6)
P9c = brentq(lambda p: quad(lambda s: 7.3e-8 / 273 * D9(s) / -1.6, 0, p)[0] - ln(273 / 263), 1e7, 3e8)  # dT/T = (Δv/L)dP。L は 0 ℃ の傾きから
vwc, vic = 18.0 * (1 - kw * P9c), 19.6 * (1 - ki * P9c)
check("標準9 もう一歩：体積の差 1.6 → 2.5、積分し直すと 1.1e8 Pa、43%、はじめは2割ほど大きい", shown(vi - vw, "2.5") and shown(P9c, "1.1e8") and shown((18 - vwc) / (vic - vwc), "0.43") and 1.15 < P9 / P9c < 1.30)

# ═════════ 標準10：負の圧力 ═════════
RT_s = 2 * a * (v - b) ** 2 / v**3
P_s = RT_s / (v - b) - a / v**2
check("標準10 (1) 境目 P = a(v − 2b)/v³、微分 2a(3b − v)/v⁴", zero(P_s - a * (v - 2 * b) / v**3) and zero(sp.diff(P_s, v) - 2 * a * (3 * b - v) / v**4))
check("標準10 (1) 頂上 v = 3b：P = a/27b²、RT = 8a/27b。温度も同じところで最大", zero(P_s.subs(v, 3 * b) - a / (27 * b**2)) and zero(RT_s.subs(v, 3 * b) - 8 * a / (27 * b)) and zero(sp.diff(RT_s, v).subs(v, 3 * b)) and zero(sp.diff(P_s, v) - sp.diff(RT_s, v) / (v - b)))
Pr = lambda x, t: 27 * ((8 * t / 27) / (x - 1) - 1 / x**2)  # P/P_c、x = v/b、t = T/T_c
gridx = np.linspace(1.05, 60, 20000)
mono = lambda t: bool(np.all(np.diff(Pr(gridx, t)) < 0))
check("標準10 (1) T > T_c の等温線は右下がりだけ、T < T_c では上がる範囲がある", mono(1.001) and not mono(0.99))
check("標準10 (2) v = 2b で RT = a/4b、T/T_c = 27/32 ≈ 0.84", zero(RT_s.subs(v, 2 * b) - a / (4 * b)) and close(0.25 / (8 / 27), 27 / 32) and shown(27 / 32, "0.84"))
minP = lambda t: float(np.min(Pr(np.linspace(1.1, 3, 200000), t)))
check("標準10 (2) 等温線の液体側の底が負になるのは 27/32 より低いとき（数値）", minP(27 / 32 - 0.002) < 0 < minP(27 / 32 + 0.002))
X = sp.symbols("x")
check("標準10 (3) 2x³ − 27(x−1)² = (2x − 3)(x² − 12x + 9)、x = 3/2 で 6.75 − 60.75 + 81 − 27 = 0", zero(sp.expand((2 * X - 3) * (X**2 - 12 * X + 9) - 2 * X**3 + 27 * (X - 1) ** 2)) and close(6.75 - 60.75 + 81 - 27, 0) and close(2 * 1.5**3, 6.75) and close(27 * 1.5**2, 60.75))
xg2 = 6 + 3 * sqrt(3)
check("標準10 (3) 11.2b、除く根 0.8b、−4P_c、+0.18P_c（√3 = 1.73 でも）", shown(xg2, "11.2") and shown(6 + 3 * 1.73, "11.2") and shown(6 - 3 * sqrt(3), "0.8") and close(27 * (1.5 - 2) / 1.5**3, -4) and shown(27 * (xg2 - 2) / xg2**3, "0.18") and shown(27 * 9.2 / 1405, "0.18") and shown(11.2**3, "1405"))
xs1 = np.linspace(1.1, 3, 400001)
xs2 = np.linspace(3, 30, 400001)
check("標準10 (3) 等温線 4/(x−1) − 27/x² の底と山を数値でさがしても同じ", abs(xs1[int(np.argmin(Pr(xs1, 0.5)))] - 1.5) < 1e-3 and abs(xs2[int(np.argmax(Pr(xs2, 0.5)))] - xg2) < 0.01 and all(close(Pr(x, 0.5), 4 / (x - 1) - 27 / x**2) for x in (1.3, 2, 7)))
check("標準10 確かめ：8 − 12 = −4、0.392 − 0.215 = 0.18", close(4 / 0.5 - 27 / 2.25, -4) and shown(4 / 10.2, "0.392") and shown(27 / 11.2**2, "0.215") and shown(4 / 10.2 - 27 / 11.2**2, "0.18"))
f10 = -Rs * T * sp.log(v - b) - a / v
check("標準10 (4) f = −RT ln(v − b) − a/v + 定数 で −∂f/∂v = P", zero(-sp.diff(f10, v) - (Rs * T / (v - b) - a / v**2)))
Pe = -2.0  # P/P_c。g を P_c b で割る：f' = −Pr
gx = lambda x: -4 * ln(x - 1) - 27 / x + Pe * x
xl = brentq(lambda x: Pr(x, 0.5) - Pe, 1.15, 1.5)
xt = brentq(lambda x: Pr(x, 0.5) - Pe, 1.5, 5)
check("標準10 (4) P = −2P_c：液体は谷の底、山をこえると下がり続け、液体の値を下回る", gx(xl) < gx(xl + 0.02) and gx(xl) < gx(xl - 0.02) and all(gx(y + 0.5) < gx(y) for y in np.linspace(xt, 60, 200)) and gx(60) < gx(xl))
check("標準10 (5) 324 K、−8.8e7 Pa、木の上 −8.8e5 Pa、100分の1、約 10 m", shown(647 / 2, "324") and close(-4 * 2.2e7, -8.8e7) and close(1.0e5 - 1.0e3 * g * 100, -8.8e5) and close(8.8e7 / 8.8e5, 100) and shown(1.0e5 / 9.8e3, "10"))
check("標準10 確かめ：T → 0 の限界は −a/b² = −27P_c", close(27 * (1 - 2) / 1, -27) and sp.limit(P_s, v, b) == -a / b**2)
x0 = (27 - sqrt(27**2 - 16 * 27)) / 8
check("標準10 誤り：約 1.22b から 1.5b まで、圧力は負で右下がり", shown(x0, "1.22") and all(Pr(y, 0.5) < 0 and Pr(y + 1e-4, 0.5) < Pr(y, 0.5) for y in np.linspace(x0 + 1e-3, 1.499, 100)))

print("すべて OK" if ok_all else "NG あり")
sys.exit(0 if ok_all else 1)
