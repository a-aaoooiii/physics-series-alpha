"""問題集 第33巻の目次案（/tmp/plans/p33.md）と、読み物 第33巻の目次案（r33.md）に書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq, minimize_scalar

R = 8.314
g = 9.8
ln = math.log
ng = 0


def check(name, cond):
    global ng
    ok = bool(cond)
    print(("OK " if ok else "NG ") + name)
    if not ok:
        ng += 1


def rel(a, b, tol=0.01):
    return abs(a - b) <= tol * abs(b)


def zero(x):
    return sp.simplify(x) == 0


T, V, P, n, U, S = sp.symbols("T V P n U S", positive=True)
Rs, c, a, b, s0 = sp.symbols("R c a b s_0", positive=True)

# ───────── 基本1：化学ポテンシャルの0
e0, sig = sp.symbols("e_0 sigma", real=True)
Sid = n * (c * sp.log((U - n * e0) / n) + Rs * sp.log(V / n) + s0 + sig)
Tinv = sp.diff(Sid, U)
mu = -sp.diff(Sid, n) / Tinv
mu_T = mu.subs(U, n * c * T + n * e0)
mu_old = -T * (c * sp.log(c * T) + Rs * sp.log(V / n) + s0 - c - Rs)
check("基本1 (1) 0の置き方を変えても T、P は同じ（1/T = nc/(U−ne0)、P/T = nR/V）",
      zero(Tinv - n * c / (U - n * e0)) and zero(sp.diff(Sid, V) - n * Rs / V))
check("基本1 (1) μ は e0 − Tσ だけずれる", zero(sp.expand_log(mu_T - mu_old, force=True) - e0 + T * sig))
T1, T2, m1, m2, dU, dn = sp.symbols("T1 T2 mu1 mu2 dU dn")
dS = lambda sh_e, sh_s: (1 / T1 - 1 / T2) * (dU + sh_e * dn) - ((m1 + sh_e - T1 * sh_s) / T1 - (m2 + sh_e - T2 * sh_s) / T2) * dn
check("基本1 (2) 温度が等しければ μ1−μ2 は変わらず、違えば −σ(T1−T2) だけ変わる",
      zero(((m1 + e0 - T1 * sig) - (m2 + e0 - T2 * sig)) - (m1 - m2) + sig * (T1 - T2)))
check("基本1 (3) 全体の dS は、0の置き方によらない", zero(sp.expand(dS(e0, sig) - dS(0, 0))))

# ───────── 基本2：接線の切片
t = sp.symbols("t", positive=True)  # t = CT/U0
x = sp.symbols("x", real=True)  # x = S/C、U/U0 = e^x
Ft = sp.exp(sp.log(t)) - t * sp.log(t)
check("基本2 切片 F/U0 = t(1 − ln t)", zero(Ft - t * (1 - sp.log(t))))
for tv, val in ((0.5, 0.85), (1, 1.0), (2, 0.61)):
    check(f"基本2 t = {tv} の切片 {val}", rel(float(Ft.subs(t, tv)), val, 0.01))
check("基本2 t = e の切片は0", abs(float(Ft.subs(t, sp.E))) < 1e-12)
C, U0 = sp.symbols("C U_0", positive=True)
FT = C * T * (1 - sp.log(C * T / U0))
check("基本2 F(T) の傾きは −S = −C ln(CT/U0)", zero(sp.diff(FT, T) + C * sp.log(C * T / U0)))
check("基本2 F(T) は上に凸、U(S) は下に凸", zero(sp.diff(FT, T, 2) + C / T) and sp.diff(sp.exp(x), x, 2).is_positive)
for tv in (0.5, 1.0, 2.0):
    r = minimize_scalar(lambda y: math.exp(y) - tv * y, bounds=(-5, 5), method="bounded")
    check(f"基本2 (3) t={tv}：U(S') − TS' の最小は接点 S = C ln t で、値が F", abs(r.x - ln(tv)) < 1e-4 and abs(r.fun - tv * (1 - ln(tv))) < 1e-8)

# ───────── 基本3：電池
qe, T3b = 1.93e5, 298.0
for nm, E_, dE, w_, qh, dHv in (("水素の電池", 1.23, -8.5e-4, 2.37e5, 4.9e4, 2.86e5), ("別の電池", 2.05, 2.0e-4, 3.96e5, -1.15e4, 3.84e5)):
    dG_, TdS = -qe * E_, T3b * qe * dE
    check(f"基本3 (3) {nm}：仕事 {w_:.3g} J、まわりへ出す熱 {qh:.3g} J、−ΔH = {dHv:.3g} J", rel(-dG_, w_, 0.005) and rel(-TdS, qh, 0.005) and rel(-(dG_ + TdS), dHv, 0.005))
check("基本3 (4) 仕事が −ΔH より大きい分は、まわりから入る熱に等しい", rel(qe * 2.05 - (qe * 2.05 - T3b * qe * 2.0e-4), 1.15e4, 0.005))
gT = sp.Function("g")(T)
check("基本3 (2) ΔH = ΔG − T ∂ΔG/∂T（ΔG = −q_e E）", zero((-qe * gT) - T * sp.diff(-qe * gT, T) - (-qe * gT + T * qe * sp.diff(gT, T))))
check("誤り 基本3 ΔS の符号を取り違えると −ΔH = 1.89e5 J で、仕事より小さくなる", rel(qe * 1.23 - T3b * qe * 8.5e-4, 1.89e5, 0.005))

# ───────── 基本4：冷たい水は押すと冷える
check("基本4 (2) 20 ℃：+0.15 K", rel(293 * 1.0e-3 * 2.1e-4 / 4.2e3 * 1e7, 0.15, 0.03))
check("基本4 (2) 0 ℃：−0.044 K", rel(273 * 1.0e-3 * (-6.8e-5) / 4.2e3 * 1e7, -0.044))
check("基本4 (3) (∂P/∂T)_V = α/κ_T：20 ℃ で 4.6e5、0 ℃ で −1.3e5 Pa/K",
      rel(2.1e-4 / 4.6e-10, 4.6e5) and rel(-6.8e-5 / 5.1e-10, -1.3e5, 0.03))
Pf = Rs * T / (V - b) - a / V**2  # n = 1 のファン・デル・ワールス気体で、一般の式を確かめる
dPT, dPV = sp.diff(Pf, T), sp.diff(Pf, V)
dVT = -dPT / dPV
CP = c + T * dVT * dPT  # C_P = T(∂S/∂T)_P
dTdP_S = sp.simplify((-T * dPT / c) / (dPV - T * dPT**2 / c))  # (∂T/∂V)_S / (∂P/∂V)_S
check("基本4 (1) (∂T/∂P)_S = TVα/C_P（ファン・デル・ワールス気体で独立に）", zero(dTdP_S - T * dVT / CP))

# ───────── 基本5：状態方程式だけでは決まらない
A = sp.symbols("A", positive=True)
Pb = n * Rs * T / (V - n * b) - A * n**2 / (T * V**2)
dCV = T * sp.diff(Pb, T, 2)
CVd = 2 * A * n**2 / (T**2 * V)
check("基本5 (3) C_V − C_V(∞) = 2An²/(T²V)", zero(sp.diff(CVd, V) - dCV) and sp.limit(CVd, V, sp.oo) == 0)
check("基本5 (2) T の1次式なら ∂²P/∂T² = 0（ファン・デル・ワールス）", zero(sp.diff(n * Rs * T / (V - n * b) - a * n**2 / V**2, T, 2)))
phi = sp.Function("phi")
F1 = sp.Function("F_1")(T, V)
check("基本5 (4) F に nφ(T) を足しても P は同じで、C_V は −nTφ'' だけ変わる",
      zero(sp.diff(F1 + n * phi(T), V) - sp.diff(F1, V))
      and zero(-T * sp.diff(F1 + n * phi(T), T, 2) + T * sp.diff(F1, T, 2) + n * T * sp.diff(phi(T), T, 2)))

# ───────── 基本6：階段
Tk = 1.0
for k in range(10):
    Tk = 1.0 * Tk / 2.0  # A1 T' = A2 T、A1 = 2 A2
check("基本6 (1) 1.0 K から 10 段で 1.0 mK（2^10 = 1024）、有限の段では0にならない", rel(Tk, 1.0e-3, 0.03) and Tk > 0)
Tb = [1.0]
while Tb[-1] - 0.30 > 0:
    Tb.append(Tb[-1] - 0.30)
check("基本6 (2) 第三法則がなければ、3段で 0.10 T0、4段目で0に届く", len(Tb) == 4 and rel(Tb[-1], 0.10, 1e-9))
check("基本6 (3) どちらの模型でも熱容量 T dS/dT = AT は T→0 で0（熱容量だけでは区別できない）", sp.limit(T * sp.diff(s0 + A * T, T), T, 0) == 0)

# ───────── 基本7：熱容量が負の星
C2 = sp.symbols("C_2", positive=True)
S1f = -A * sp.log(T)  # dS = dU/T、U = −AT
Uu = sp.symbols("u", negative=True)
Sstar = -A * sp.log(-Uu / A)
check("基本7 (1) U = −AT なら C = −A、S_UU = 1/(AT²) > 0", zero(sp.diff(Sstar, Uu, 2).subs(Uu, -A * T) - 1 / (A * T**2)))
star = lambda u: -ln(-u)  # A = 1、U = −T の星のエントロピー
check("基本7 (2) 同じ星2つ：ΔS = (δU)²/(AT²) > 0（数値）", rel(star(-1 + 1e-3) + star(-1 - 1e-3) - 2 * star(-1), 1e-6, 0.001))


def dS2(CA, C2v, d, T_=1.0):  # 星（−CA）から δU を小さな物（熱容量 C2v 一定）へ
    s1 = lambda u: -CA * ln(-u / CA)
    s2 = lambda u: C2v * ln(u / C2v)
    return s1(-CA * T_ - d) + s2(C2v * T_ + d) - s1(-CA * T_) - s2(C2v * T_)


check("基本7 (3) C2 < A なら安定（ずれの正負どちらでも ΔS < 0）", dS2(1.0, 0.5, 0.01) < 0 and dS2(1.0, 0.5, -0.01) < 0)
check("基本7 (3) C2 > A なら不安定（ΔS > 0）", dS2(1.0, 2.0, 0.01) > 0 and dS2(1.0, 2.0, -0.01) > 0)
check("基本7 (3) ΔS = −(1/2T²)(1/C2 − 1/A)(δU)²", rel(dS2(1.0, 0.5, 1e-3), -0.5 * (2 - 1) * 1e-6, 0.01))

# ───────── 基本8：3本の直線
sS, sL, sG, T3 = 50.0, 80.0, 180.0, 300.0
mS = lambda T_: -sS * (T_ - T3)
mL = lambda T_: -sL * (T_ - T3)
mG = lambda T_, f: -sG * (T_ - T3) + R * T_ * ln(f)
Tv2 = brentq(lambda T_: mL(T_) - mG(T_, 2), 300, 350)
Ts5 = brentq(lambda T_: mS(T_) - mG(T_, 0.5), 250, 300)
Tl5 = brentq(lambda T_: mL(T_) - mG(T_, 0.5), 250, 300)
check("基本8 (2) 2P3：融点 300 K、沸点 318 K", rel(Tv2, 318, 0.002))
check("基本8 (3) P3/2：昇華の温度 287 K", rel(Ts5, 287, 0.002))
check("基本8 (3) P3/2：液体と気体の線は 284 K で交わるが、そこでは固体のほうが低い", rel(Tl5, 284, 0.002) and mS(Tl5) < mL(Tl5))
check("基本8 (3) P3/2：どの温度でも液体はいちばん低くならない", all(min(mS(q), mG(q, 0.5)) < mL(q) + 1e-9 for q in np.linspace(250, 350, 1001)))
check("基本8 (4) 圧力を半分にしたときの下がり方：昇華 12.7 K、沸点 16.3 K（昇華のほうが急な曲線）", rel(300 - Ts5, 12.7, 0.01) and rel(300 - Tl5, 16.3, 0.01))

# ───────── 基本9：雲の中の氷と水滴
rr = math.exp(6.0e3 / R * (1 / 263 - 1 / 273.16))
check("基本9 (2) P_液/P_固 = 1.11（−10 ℃）", rel(rr, 1.11, 0.005))
check("基本9 (2) 2本の直線の差（昇華熱−蒸発熱 = 融解熱）からも同じ", rel(math.exp((5.1e4 - 4.5e4) / R * (1 / 263 - 1 / 273.16)), rr, 1e-9))

# ───────── 基本10：ボンベ
Tc = lambda a_, b_: 8 * a_ / (27 * R * b_)
check("基本10 (1) T_c：プロパン 370 K、窒素 126 K", rel(Tc(0.939, 9.05e-5), 370, 0.005) and rel(Tc(0.137, 3.87e-5), 126, 0.005))
Vb, n0, vl, vg = 2.0e-2, 100.0, 9.0e-5, 2.0e-3
ngas = (Vb - n0 * vl) / (vg - vl)
check("基本10 (2) はじめの気体 5.8 mol、液体が占める体積の割合 0.42", rel(ngas, 5.8, 0.01) and rel((n0 - ngas) * vl / Vb, 0.42, 0.01))
check("基本10 (2) 圧力が下がり始めるのは残り 10 mol（1割）", rel(Vb / vg, 10, 1e-9))
check("基本10 (2) 窒素（理想気体）100 mol なら 1.2e7 Pa", rel(n0 * R * 300 / Vb, 1.2e7, 0.05))

# ───────── 標準1：重さのある気体
Mg, z, h, P00 = sp.symbols("Mg z h P_0", positive=True)
Pz = P00 * sp.exp(-Mg * z / (Rs * T))
check("標準1 (2) 理想気体：RT ln(P/P0) + Mgz = 0 から P = P0 exp(−Mgz/RT)、力のつり合い dP/dz = −(Mg/v) と一致",
      zero(Rs * T * sp.log(sp.exp(-Mg * z / (Rs * T))) + Mg * z) and zero(sp.diff(Pz, z) + Mg * Pz / (Rs * T)))
check("標準1 (2) 空気（0.029 kg/mol、288 K）：RT/Mg = 8.4 km", rel(R * 288 / (0.029 * g), 8.4e3, 0.005))
Mw = 0.018
check("標準1 (3) h = 0.10 m：水蒸気の圧力の減りは 7.2e-6 倍、液体の圧力は 980 Pa 減って 1.36e3 Pa",
      rel(Mw * g * 0.10 / (R * 293), 7.2e-6) and rel(1.0e3 * g * 0.10, 980, 1e-9) and rel(2.34e3 - 980, 1.36e3))
vl_w = Mw / 1.0e3
mul = vl_w * (-1.0e3 * g * 0.10) + Mw * g * 0.10
mug = R * 293 * ln(math.exp(-Mw * g * 0.10 / (R * 293))) + Mw * g * 0.10
check("標準1 (3) 高さ h の液面でも、液体と気体の μ + Mgz は等しい（下の面と同じ値）", abs(mul) < 1e-12 and abs(mug) < 1e-9)

# ───────── 標準2：コンデンサー
Ce = sp.Function("C_e")(T)
qq = sp.symbols("q_", positive=True)
F2 = sp.Function("F_0")(T) + qq**2 / (2 * Ce)
S2f = -sp.diff(F2, T)
U2f = F2 + T * S2f
r2 = T * sp.diff(Ce, T) / Ce
check("標準2 (1) ∂F/∂q = q/C_e（電位差）", zero(sp.diff(F2, qq) - qq / Ce))
check("標準2 (2) (∂S/∂q)_T = −(∂φ/∂T)_q、入る熱 (q²/2C_e)·T C_e'/C_e",
      zero(sp.diff(S2f, qq) + sp.diff(qq / Ce, T)) and zero(T * (S2f - S2f.subs(qq, 0)) - qq**2 / (2 * Ce) * r2))
check("標準2 (2) ΔU = (q²/2C_e)(1 + T C_e'/C_e)", zero(U2f - U2f.subs(qq, 0) - qq**2 / (2 * Ce) * (1 + r2)))
kk = sp.symbols("k", positive=True)
check("標準2 (3) C_e = k/T なら ΔU = 0、C_e 一定なら熱は0", zero((1 + r2).subs(Ce, kk / T).doit()) and zero(r2.subs(Ce, kk).doit()))
check("標準2 (3) 水：T C_e'/C_e = −1.37、U は仕事の 0.37 倍だけ減る", rel(298 * -4.6e-3, -1.37, 0.005) and rel(1 - 298 * 4.6e-3, -0.37, 0.01))
ue = 0.5 * 78 * 8.85e-12 * (1.0e7) ** 2
check("標準2 (4) 電場のエネルギー 3.5e4 J/m³、放電で 0.011 K 冷える", rel(ue, 3.5e4, 0.02) and rel(1.37 * ue / 4.2e6, 0.011, 0.03))

# ───────── 標準3：小さな四辺形


def cell(Tl, Th, S1_, S2_, kind="ideal"):  # 1 mol。等温線2本と断熱線2本で囲む P-V 図の面積（exact な式で）
    cv, bb, aa = 2.5 * R, (4.27e-5 if kind == "vdw" else 0.0), (0.364 if kind == "vdw" else 0.0)
    v = lambda T_, S_: bb + math.exp((S_ - cv * ln(T_)) / R)
    p = lambda T_, v_: R * T_ / (v_ - bb) - aa / v_**2
    area = 0.0
    area += quad(lambda q: p(Th, q), v(Th, S1_), v(Th, S2_))[0]
    area += quad(lambda q: p(q, v(q, S2_)) * (-(cv / R) * (v(q, S2_) - bb) / q), Th, Tl)[0]
    area += quad(lambda q: p(Tl, q), v(Tl, S2_), v(Tl, S1_))[0]
    area += quad(lambda q: p(q, v(q, S1_)) * (-(cv / R) * (v(q, S1_) - bb) / q), Tl, Th)[0]
    return area


Sa = 2.5 * R * ln(300) + R * ln(1e-3)
check("標準3 (1) 理想気体の四辺形の面積 = ΔTΔS（場所によらない）", rel(cell(300, 310, Sa, Sa + 2), 20, 1e-6) and rel(cell(500, 510, Sa + 5, Sa + 7), 20, 1e-6))
check("標準3 (1) ファン・デル・ワールス気体でも同じ", rel(cell(300, 310, Sa, Sa + 2, "vdw"), 20, 1e-6))
Sf = c * sp.log(T) + Rs * sp.log(V - b)  # vdW の S(T,V)
JTS = sp.Matrix([[1, 0], [sp.diff(Sf, T), sp.diff(Sf, V)]]).det()  # ∂(T,S)/∂(T,V)
JPV = sp.Matrix([[dPT, dPV], [0, 1]]).det()  # ∂(P,V)/∂(T,V)
check("標準3 (1) ∂(T,S)/∂(P,V) = 1", zero(JTS / JPV - 1))
u1, u2 = sp.symbols("u1 u2")
check("標準3 (2) 4つの関係式の符号：∂(T,S)=∂(P,V) を ∂(V,S)、∂(P,S)、∂(T,V)、∂(T,P) で割る",
      all([
          # (∂T/∂V)_S = ∂(T,S)/∂(V,S) = ∂(P,V)/∂(V,S) = −∂(P,V)/∂(S,V) = −(∂P/∂S)_V
          zero((-T * dPT / c) + (dPT / (c / T))),
          # (∂S/∂V)_T = ∂(T,S)/∂(T,V) = ∂(P,V)/∂(T,V) = (∂P/∂T)_V
          zero(sp.diff(Sf, V) - dPT),
          # (∂S/∂P)_T = ∂(T,S)/∂(T,P) = ∂(P,V)/∂(T,P) = −∂(V,P)/∂(T,P) = −(∂V/∂T)_P
          zero(sp.diff(Sf, V) / dPV + dVT),
          # (∂T/∂P)_S = (∂V/∂S)_P
          zero(dTdP_S - dVT / (CP / T)),
      ]))
check("標準3 (3) 2相の細いサイクル：W = ΔPΔv、Q = L、効率 ΔT/T から dP/dT = L/(TΔv)（水で 3.6e3 Pa/K と合う）",
      rel(4.07e4 / 373 / 3.0e-2, 3.6e3, 0.02))

# ───────── 標準4：音の速さから
rho, cs, al, cP, T_ = 879.0, 1.32e3, 1.2e-3, 1.7e3, 293.0
kS = 1 / (rho * cs**2)
d = T_ * al**2 / (rho * cP)
kT = kS + d
check("標準4 (2) κ_T − κ_S = TVα²/C_P（ファン・デル・ワールス気体で独立に）",
      zero(sp.simplify(-1 / (V * dPV) + 1 / (V * (dPV - T * dPT**2 / c)) - T * V * (dVT / V) ** 2 / CP)))
check("標準4 (3) κ_S = 6.5e-10、差 2.8e-10、κ_T = 9.4e-10 /Pa", rel(kS, 6.5e-10) and rel(d, 2.8e-10) and rel(kT, 9.4e-10))
check("標準4 (3) γ = 1.43、C_V = 1.2e3 J/(kg·K)", rel(kT / kS, 1.43, 0.005) and rel(cP * kS / kT, 1.2e3, 0.015))
check("標準4 (4) (∂P/∂T)_V = α/κ_T = 1.3e6 Pa/K", rel(al / kT, 1.3e6, 0.015))

# ───────── 標準5：上がってくる岩
Tm, alr, rhor, cpr, Lr = 1.6e3, 3.0e-5, 3.3e3, 1.2e3, 4.0e5
dvr = 1 / 2.9e3 - 1 / 3.3e3
ad = Tm * alr / (rhor * cpr)
me = Tm * dvr / Lr
check("標準5 (1) 断熱：1.2e-8 K/Pa、融ける温度：1.7e-7 K/Pa", rel(ad, 1.2e-8, 0.015) and rel(me, 1.7e-7, 0.02))
ak, mk = ad * rhor * g * 1e3, me * rhor * g * 1e3
check("標準5 (1) 1 km あたり 0.39 K と 5.4 K", rel(ak, 0.39) and rel(mk, 5.4, 0.005))
zm = (1650 - 100 * ak - 1400) / (mk - ak)
check("標準5 (2) 深さ 42 km で融けはじめる（100 km で 1650 K、地表の融点 1400 K）", rel(zm, 42, 0.01) and 1400 + 100 * mk > 1650)
check("標準5 (3) その先は 1 km 上がるごとに 1.5% ずつ融ける", rel(cpr * (mk - ak) / Lr, 0.015, 0.01))

# ───────── 標準6：温度0での差から
aA, aB, ep, dvv = sp.symbols("a_A a_B epsilon dv", positive=True)
mi = lambda h0, ai: h0 + ai * T**4 / 4 - T * (ai * T**3 / 3)
check("標準6 (1) μ_i = h_i(0) − a_i T⁴/12", zero(mi(0, aA) + aA * T**4 / 12))
Da = sp.symbols("Da", positive=True)
Tt = (12 * ep / Da) ** sp.Rational(1, 4)
check("標準6 (2) T_t⁴ = 12ε/(a_B − a_A) で μ_A = μ_B", zero((ep - Da * T**4 / 12).subs(T, Tt)))
check("標準6 (3) L = TΔs = Δh = 4ε", zero((Da * T**4 / 3).subs(T, Tt) - 4 * ep) and zero((ep + Da * T**4 / 4).subs(T, Tt) - 4 * ep))
check("標準6 (4) a_B−a_A = 6.0e-4、T_t = 20 K：Δs = 1.6 J/(mol·K)、L = 32 J/mol、ε = 8.0 J/mol",
      rel(6e-4 * 20**3 / 3, 1.6, 1e-9) and rel(6e-4 * 20**4 / 3, 32, 1e-9) and rel(6e-4 * 20**4 / 12, 8.0, 1e-9))
Pst = (ep - Da * T**4 / 12) / dvv
check("標準6 (5) P*(T) = (ε − ΔaT⁴/12)/|Δv|：T→0 で傾き0、P*(0) = 8.0e7 Pa（|Δv| = 1.0e-7）、クラウジウス-クラペイロンの式と一致",
      sp.limit(sp.diff(Pst, T), T, 0) == 0 and rel(8.0 / 1.0e-7, 8.0e7, 1e-9) and zero(sp.diff(Pst, T) - (Da * T**3 / 3) / (-dvv)))

# ───────── 標準7：細長い風船
q = sp.symbols("q", real=True)
p7 = q**3 - 6 * q**2 + 11 * q
w7 = sp.integrate(p7, q)
ext = sp.solve(sp.diff(p7, q), q)
check("標準7 (1) 山と谷は q = 2 ∓ 1/√3（1.42、2.58）、圧力 6.38 P0 と 5.62 P0",
      rel(float(min(ext)), 1.42, 0.005) and rel(float(max(ext)), 2.58, 0.005) and rel(float(p7.subs(q, min(ext))), 6.38, 0.002) and rel(float(p7.subs(q, max(ext))), 5.62, 0.002))
check("標準7 (2) P* = 6P0、細い部分 q = 1、太い部分 q = 3、面積が等しい",
      p7.subs(q, 1) == 6 and p7.subs(q, 3) == 6 and sp.integrate(p7 - 6, (q, 1, 3)) == 0)
wf = sp.lambdify(q, w7)


def split(qb):  # 総体積を決めて、2つの部分に分ける最小を数値でさがす
    best = (wf(qb), qb, qb, 1.0)
    for q1 in np.linspace(0.0, qb, 151):
        for q2 in np.linspace(qb, 3.6, 361):
            if q2 - q1 < 1e-9:
                continue
            y = (q2 - qb) / (q2 - q1)
            e = y * wf(q1) + (1 - y) * wf(q2)
            if e < best[0] - 1e-12:
                best = (e, q1, q2, y)
    return best


be = split(1.5)
check("標準7 (3) 平均 1.5：細い部分が長さの 3/4、太い部分が 1/4 が最小（しらみつぶし）", abs(be[1] - 1) < 0.02 and abs(be[2] - 3) < 0.02 and abs(be[3] - 0.75) < 0.02)
check("標準7 (3) エネルギー 6.75 と、一様なときの 6.89（P0 v0 を単位に、1 m あたり）", rel(0.75 * wf(1) + 0.25 * wf(3), 6.75, 1e-9) and rel(wf(1.5), 6.89, 0.001))

# ───────── 標準8：沸きながら凍る水
sol = solve_ivp(lambda T__, m: [m[0] * 75 / 4.5e4], (293, 273), [1.0], rtol=1e-10)
check("標準8 (2) 0 ℃ までに残る割合 0.967（3.3% が蒸発）", rel(sol.y[0, -1], 0.967, 0.001) and rel(math.exp(-75 * 20 / 4.5e4), 0.967, 0.001))
fice = 4.5e4 / (4.5e4 + 6.0e3)
check("標準8 (3) 残りの 88% が氷に、12% が水蒸気に。はじめの量の 85% が氷", rel(fice, 0.88, 0.005) and rel(fice * 0.967, 0.85, 0.005))
check("標準8 (4) 100 Pa まで下げると、氷は 253 K", rel(1 / (1 / 273.16 + R / 5.1e4 * ln(611 / 100)), 253, 0.002))

# ───────── 標準9：割れない容器
P9 = 10 / 7.3e-8
vw, vi = 18.0 * (1 - 4.9e-10 * P9), 19.6 * (1 - 1.2e-10 * P9)
check("標準9 (1) −10 ℃ の圧力 1.4e8 Pa", rel(P9, 1.4e8, 0.025))
check("標準9 (2) 水 16.8、氷 19.3（1e-6 m³/mol）で、氷の割合 0.49", rel(vw, 16.8, 0.002) and rel(vi, 19.3, 0.002) and rel((18.0 - vw) / (vi - vw), 0.49, 0.01))
P9b = (1.6 / 19.6) / 1.2e-10
check("標準9 (3) 全部凍るには 6.8e8 Pa、直線で延ばすと −50 ℃（氷の形が変わる 2.1e8 Pa をこえる）", rel(P9b, 6.8e8, 0.005) and rel(P9b * 7.3e-8, 50, 0.01) and P9b > 2.1e8)
check("標準9 (3) 2.1e8 Pa は直線の式で −15 ℃ に当たる", rel(2.1e8 * 7.3e-8, 15, 0.03))
check("標準9 (4) 1 cm² に 1.4e4 N", rel(P9 * 1e-4, 1.4e4, 0.025))

# ───────── 標準10：引っぱる液体
v = sp.symbols("v", positive=True)
RT10 = 2 * a * (v - b) ** 2 / v**3
Ps = sp.simplify(RT10 / (v - b) - a / v**2)
check("標準10 (1) ふちの曲線 P = a(v − 2b)/v³", zero(Ps - a * (v - 2 * b) / v**3))
check("標準10 (1) 最大は v = 3b で a/(27b²)、温度も 8a/(27Rb)", sp.solve(sp.diff(Ps, v), v) == [3 * b] and zero(Ps.subs(v, 3 * b) - a / (27 * b**2)) and zero(RT10.subs(v, 3 * b) - 8 * a / (27 * b)))
check("標準10 (2) P = 0 は v = 2b、T = (27/32)T_c", zero(Ps.subs(v, 2 * b)) and zero(RT10.subs(v, 2 * b) / (8 * a / (27 * b)) - sp.Rational(27, 32)))
eq = sp.factor(sp.together((2 * (v - 1) ** 2 / v**3 - sp.Rational(4, 27)) * v**3 * 27 / 2))
rts = sorted(float(r_) for r_ in sp.solve(2 * v**3 - 27 * (v - 1) ** 2, v))
check("標準10 (3) T = T_c/2：v = 3b/2 と (6+3√3)b = 11.2b、圧力 −4P_c と +0.18P_c",
      any(abs(r_ - 1.5) < 1e-9 for r_ in rts) and abs(rts[-1] - (6 + 3 * math.sqrt(3))) < 1e-9
      and zero(Ps.subs(v, sp.Rational(3, 2) * b) * 27 * b**2 / a + 4) and rel(27 * (rts[-1] - 2) / rts[-1] ** 3, 0.18, 0.02))
check("標準10 (3) 因数分解 2v³ − 27(v−1)² = (2v − 3)(v² − 12v + 9)", zero(sp.expand((2 * v - 3) * (v**2 - 12 * v + 9)) - sp.expand(2 * v**3 - 27 * (v - 1) ** 2)))
check("標準10 (4) 水：T_c/2 = 324 K、−4P_c = −8.8e7 Pa。高さ 100 m の木の上で −8.8e5 Pa（100分の1）",
      rel(647 / 2, 324, 0.002) and rel(4 * 2.2e7, 8.8e7, 1e-9) and rel(1.0e3 * g * 100 - 1.0e5, 8.8e5, 1e-9))

# ───────── 発展1：小さな水滴
sg, vlw, T1_ = 0.073, 1.8e-5, 293.0
el = 2 * sg * vlw / (R * T1_)
check("発展1 (2) 2σv/(RT) = 1.1e-9 m", rel(el, 1.1e-9, 0.025))
check("発展1 (2) r = 1.0e-8 m で 1.11 倍、1.0e-6 m で 1.001 倍", rel(math.exp(el / 1e-8), 1.11, 0.005) and rel(math.exp(el / 1e-6), 1.001, 1e-4))
check("発展1 (2) 省いた項 v_l(P − P∞) は、2σv_l/r の 1e-4 倍以下", 2.34e3 * 0.11 / (2 * sg / 1e-8) < 1e-4)
rs = el / ln(1.10)
dG = lambda r_, xi: -(4 * math.pi * r_**3 / (3 * vlw)) * R * T1_ * ln(xi) + 4 * math.pi * r_**2 * sg
rgrid = np.linspace(0.2 * rs, 1.8 * rs, 3201)
check("発展1 (3)(ア) 圧力一定：つり合いの半径で ΔG は最大（最小ではない）", abs(rgrid[int(np.argmax([dG(r_, 1.10) for r_ in rgrid]))] - rs) < 0.002 * rs)
Vs, dVs, rrs = sp.symbols("V_s dV r_s", positive=True)
Ar = (36 * sp.pi) ** sp.Rational(1, 3) * Vs ** sp.Rational(2, 3)
sph = sp.Rational(4, 3) * sp.pi * rrs**3
check("発展1 (1) dA/dV = 2/r、(3)(イ) d²A/dV² = −1/(2πr⁴)", zero(sp.powdenest(sp.diff(Ar, Vs).subs(Vs, sph), force=True) - 2 / rrs) and zero(sp.powdenest(sp.diff(Ar, Vs, 2).subs(Vs, sph), force=True) + 1 / (2 * sp.pi * rrs**4)))
area = lambda V_: (36 * math.pi) ** (1 / 3) * V_ ** (2 / 3)
r0_ = 1e-8
V0_ = 4 / 3 * math.pi * r0_**3
dv_ = 1e-2 * V0_
check("発展1 (3)(イ) 2つの水滴：δV 移すと F は σ(δV)²/(2πr⁴) 減る（数値）", rel(sg * (area(V0_ + dv_) + area(V0_ - dv_) - 2 * area(V0_)), -sg * dv_**2 / (2 * math.pi * r0_**4), 0.001))
check("発展1 (3)(イ) 1つにまとまると表面は 2^(−1/3) = 0.79 倍", rel(area(2 * V0_) / (2 * area(V0_)), 0.79, 0.005))
check("発展1 (3) 半径 0.10 μm のちりなら P∞ を 1.1% こえるだけで育つ", rel(math.exp(el / 1e-7), 1.011, 0.0005))
# つり合いの条件（力と物質）を、F の最小から数値で：理想気体の蒸気と縮まない液体
Vt, Pinf = 1.0e-18, 2.34e3
r1 = 5e-9
Pv = Pinf * math.exp((2 * sg / r1) * vlw / (R * T1_))


def Ftot(r_, nl_, ntot):  # f_l(P)=基準、縮まない液体は F_l = n_l μ∞ − … を μ∞=0、P∞ 基準で
    Vl = 4 / 3 * math.pi * r_**3
    ng_ = ntot - nl_
    Pg = ng_ * R * T1_ / (Vt - Vl)
    return ng_ * (R * T1_ * ln(Pg / Pinf)) - ng_ * R * T1_ - nl_ * vlw * Pinf + 4 * math.pi * r_**2 * sg


Vl1 = 4 / 3 * math.pi * r1**3
ntot = Pv * (Vt - Vl1) / (R * T1_) + Vl1 / vlw
fr1 = lambda r_: Ftot(r_, 4 / 3 * math.pi * r_**3 / vlw, ntot)
h_ = 1e-12
# 停留点を数値でさがし、r1 とくらべる
st = brentq(lambda r_: (fr1(r_ + h_) - fr1(r_ - h_)) / (2 * h_), 0.9 * r1, 1.1 * r1)
check("発展1 (1)(2) 閉じた容器の F の停留点が、P/P∞ = exp(2σv/(RTr)) と一致（数値）", rel(st, r1, 0.005))

# ───────── 発展2：ふくらませると霧
Lb, cg, cl, Tb_ = 4.07e4, 34.0, 75.0, 373.0
cstar = cg - Lb / Tb_
check("発展2 (2) 水：c* = −75 J/(mol·K)", rel(cstar, -75, 0.005))
check("発展2 (2) 重い分子（L = 3.2e4、T = 372 K、c_P = 210）：c* = +124", rel(210 - 3.2e4 / 372, 124, 0.002))
Lf = lambda T__: Lb - (cl - cg) * (T__ - Tb_)
check("発展2 (1) L(353 K) = 4.15e4 J/mol", rel(Lf(353), 4.15e4, 0.002))
xg = (Lb / Tb_ + cl * ln(Tb_ / 353)) * 353 / Lf(353)
check("発展2 (3) 373 K → 353 K で、気体の割合 0.963（3.7% が水滴）", rel(xg, 0.963, 0.0005))
# 別の道：L(T)、P*(T) を使い、気体と液体のエントロピーを直接たどる
sol = solve_ivp(lambda T__, y: [Lf(T__) / (R * T__**2)], (373, 353), [0.0], rtol=1e-10, dense_output=True)
sgas = lambda T__: cg * ln(T__ / 373) - R * sol.sol(T__)[0]  # s_g − s_g(373)
sliq = lambda T__: cl * ln(T__ / 373) - Lb / 373
xg2 = (0 - sliq(353)) / (sgas(353) - sliq(353))
check("発展2 (3) 気体のエントロピーを c_P と圧力からたどっても 0.963（L(T) と両立）", rel(xg2, xg, 1e-4) and rel((sgas(353) - sliq(353)) * 353, Lf(353), 1e-4))
check("発展2 (2) 断熱膨張：T の下がり方 RT/c_P と RT²/L の大小が c* の符号と同じ", (R * 373 / cg > R * 373**2 / Lb) and (R * 372 / 210 < R * 372**2 / 3.2e4))
sg_num = (sgas(372.99) - sgas(373)) / (-0.01) * 373
check("発展2 (2) c* = T ds_気/dT を数値の差分で", rel(sg_num, cstar, 0.002))

# ───────── 発展3：温めると固まる液体
sh, Ts_, Dv = 5.76, 0.32, 1.3e-6
Pst3 = lambda T__: quad(lambda y: sh * (y / Ts_ - 1) / Dv, Ts_, T__)[0]
check("発展3 (1) P* − P_min = s_h (T − T*)²/(2T*Δv)", all(rel(Pst3(y), sh * (y - Ts_) ** 2 / (2 * Ts_ * Dv), 1e-6) for y in (0.05, 0.2, 0.45)))
check("発展3 (1) P*(0) − P_min = 7.1e5 Pa", rel(Pst3(0), 7.1e5, 0.005))
lo = brentq(lambda y: Pst3(y) - 2.0e5, 0, Ts_)
hi = brentq(lambda y: Pst3(y) - 2.0e5, Ts_, 1)
check("発展3 (2) P_min + 2.0e5 Pa：0.15 K で固まり、0.49 K で融ける", rel(lo, 0.15, 0.005) and rel(hi, 0.49, 0.005))
check("発展3 (2) 0.15 K で固まるとき 1 mol あたり 0.46 J の熱を受け取る", rel(lo * (sh - sh * lo / Ts_), 0.46, 0.01))
xs = (0.20 - 0.05) / (Ts_ - 0.05)
check("発展3 (3) 0.20 K から 0.050 K まで：固体の割合 0.56、圧力は 4.0e5 Pa 上げる", rel(xs, 0.56, 0.01) and rel(Pst3(0.05) - Pst3(0.20), 4.0e5, 0.015))
sol = solve_ivp(lambda y, w: [((1 - w[0]) * sh / Ts_) / (sh * y / Ts_ - sh)], (0.20, 0.05), [0.0], rtol=1e-10)  # dS=0 を少しずつ
check("発展3 (3) dS = 0 を少しずつたどっても 0.56", rel(sol.y[0, -1], xs, 1e-5))
check("発展3 (3) T → 0 の割合は 0.20/0.32 = 0.63、模型の傾きは −4.4e6 Pa/K で0でない（第三法則と合わない）", rel(0.20 / 0.32, 0.63, 0.01) and rel(-sh / Dv, -4.4e6, 0.01))

# ───────── 発展4：沸きかけの水の音
L4, T4, vl4, Dv4, cl4, M4 = 4.07e4, 373.0, 1.9e-5, 3.0e-2, 75.0, 0.018
slope = L4 / (T4 * Dv4)
k4 = cl4 / (T4 * vl4 * slope**2)
check("発展4 (2) κ_S = 8.0e-4 /Pa", rel(k4, 8.0e-4, 0.005))
check("発展4 (2) 音の速さ v_l L/(Δv √(M c_l T)) = 1.1 m/s", rel(vl4 * L4 / (Dv4 * math.sqrt(M4 * cl4 * T4)), 1.1, 0.05) and rel(1 / math.sqrt(M4 / vl4 * k4), vl4 * L4 / (Dv4 * math.sqrt(M4 * cl4 * T4)), 1e-9))
check("発展4 (3) 泡の体積の割合 1.0% なら、圧力の振れ幅 13 Pa まで", rel(0.010 / k4, 13, 0.05))
check("発展4 (3) 水だけの κ_S 5e-10 の 1.6e6 倍、音の速さは約 1300 分の1", rel(k4 / 5e-10, 1.6e6, 0.005) and rel(1.5e3 / 1.149, 1300, 0.01))
# 別の道：液体と飽和蒸気の s、v を式で与え、S 一定で圧力を動かして体積の変化を数値で
al4 = 7.5e-4
kl4 = 4.9e-10


def two(T__, s_, L_=L4):  # 1 mol あたり。s を決めて、気体の割合と体積
    Ps_ = 1.013e5 * math.exp(-(L4 / R) * (1 / T__ - 1 / T4))
    vg_ = R * T__ / Ps_
    vl_ = vl4 * (1 + al4 * (T__ - T4))
    ds_ = L4 / T__ * vg_ / vg_
    y = (s_ - cl4 * ln(T__ / T4)) / ds_
    return Ps_, vl_ + y * (vg_ - vl_), y


phi0 = 0.01
vg0 = R * T4 / 1.013e5
y0 = phi0 * vl4 / vg0
s_ = y0 * L4 / T4
Pa, va, _ = two(T4 + 5e-6, s_)
Pb_, vb, _ = two(T4 - 5e-6, s_)
Dvr = vg0 - vl4
knum = -(va - vb) / (Pa - Pb_) / two(T4, s_)[1]
kform = cl4 / (T4 * vl4 * (L4 / (T4 * vg0)) ** 2)
check("発展4 (2) S 一定の数値計算（泡 1%）と式が 3% 以内で一致（C_V ≈ c_l でよい）", rel(knum, kform, 0.03))
check("発展4 (1) 一般の 1/κ_S = −V(∂P/∂V)_T + TV(∂P/∂T)_V²/C_V（ファン・デル・ワールス気体で）",
      zero(-V * (dPV + (-T * dPT / c) * dPT) - (-V * dPV + T * V * dPT**2 / c)))

# ───────── 発展5：封じた管
vdw = lambda w, t_: 8 * t_ / (3 * w - 1) - 3 / w**2


def coex(t_):  # 等面積則を数値で解く（臨界点の値で割った量）
    dp = lambda w: -24 * t_ / (3 * w - 1) ** 2 + 6 / w**3
    w1 = brentq(dp, 0.4, 1 - 1e-9 if t_ < 1 else 1)
    w2 = brentq(dp, 1 + 1e-9, 30)
    pmin, pmax = vdw(w1, t_), vdw(w2, t_)

    def ends(p_):
        r_ = np.roots([3 * p_, -(p_ + 8 * t_), 9, -3])
        r_ = sorted(r_.real)
        return r_[0], r_[-1]

    def area(p_):
        l_, g_ = ends(p_)
        return 8 * t_ / 3 * ln((3 * g_ - 1) / (3 * l_ - 1)) + 3 / g_ - 3 / l_ - p_ * (g_ - l_)

    p_ = brentq(area, max(pmin, 1e-9) + 1e-12, pmax - 1e-12, xtol=1e-15)
    return p_, *ends(p_)


def Cv2(t_, dt=2e-6):  # 平均の体積 v_c、1 mol あたりの u/(RT_c)（c の分を除く）= −(9/8)<1/w>
    def uu(tt):
        _, l_, g_ = coex(tt)
        y = (1 - l_) / (g_ - l_)
        return -(9 / 8) * ((1 - y) / l_ + y / g_)
    return (uu(t_ + dt) - uu(t_ - dt)) / (2 * dt)


tt = 1e-3
cv1, cv2_ = Cv2(1 - tt), Cv2(1 - 2 * tt)
check("発展5 (2) 臨界点のすぐ下で、熱容量のとび (9/2)R（等面積則の数値を τ→0 へのばす）", rel(2 * cv1 - cv2_, 4.5, 0.01))
p_, l_, g_ = coex(1 - tt)
check("発展5 ω = ∓2√|τ|、P*/P_c = 1 + 4τ の近似（|τ| = 0.001 で確かめる）", rel((g_ - l_) / 2, 2 * math.sqrt(tt), 0.02) and rel(1 - p_, 4 * tt, 0.01))


def liqfrac(wbar, t_):
    _, l_, g_ = coex(t_)
    y = (wbar - l_) / (g_ - l_)
    return (1 - y) * l_ / wbar


check("発展5 (1) 液体の占める割合 1/2 − ω̄/(4√|τ|)（数値と 0.02 以内）", all(abs(liqfrac(1 + w, 1 - 1e-4) - (0.5 - w / (4 * math.sqrt(1e-4)))) < 0.02 for w in (-0.01, 0.0, 0.01)))
check("発展5 (1) ω̄ = ±0.10 なら |τ| = 0.0025、二酸化炭素（304 K）で 0.76 K 下", rel(0.1**2 / 4, 0.0025, 1e-9) and rel(304 * 0.0025, 0.76, 1e-9))
check("発展5 (3) dP*/dT = 4P_c/T_c = R/(2b) = (∂P/∂T)_v（臨界体積）", zero(4 * (a / (27 * b**2)) / (8 * a / (27 * Rs * b)) - Rs / (2 * b)))
check("発展5 (3) L = 16P_c v_c √|τ| = 6RT_c √|τ|", zero(16 * (a / (27 * b**2)) * 3 * b - 6 * 8 * a / (27 * b)))
check("発展5 (3) 二酸化炭素で T_c の 1% 下：1.5e3 J/mol", rel(6 * R * 304 * 0.1, 1.5e3, 0.015))
check("発展5 (2) てこの規則から <ω²> = −ω_液ω_気 = 4|τ|（<ω> = 0 のとき）", zero(sp.simplify((u2 * u1**2 - u1 * u2**2) / (u2 - u1) + u1 * u2)))

# ───────── 総合1：窒素を液体にする
aN, bN, cN, LN, TbN, P0N = 0.137, 3.87e-5, 29.1, 5.57e3, 77.0, 1.0e5
dh = cN * (300 - TbN) + LN
dsN = cN * ln(300 / TbN) + LN / TbN
check("総合1 (2) 捨てるエンタルピー 1.21e4 J/mol、エントロピー 112 J/(mol·K)、最小の仕事 2.15e4 J/mol", rel(dh, 1.21e4, 0.005) and rel(dsN, 112, 0.002) and rel(300 * dsN - dh, 2.15e4, 0.003))
vv = sp.symbols("vv", positive=True)
vapp = Rs * T / P + b - a / (Rs * T)
check("総合1 (3) (∂h/∂P)_T = b − 2a/(RT)", zero(vapp - T * sp.diff(vapp, T) - (b - 2 * a / (Rs * T))))
jt = 2 * aN / (R * 300) - bN
y1 = jt * 1.0e7 / dh
check("総合1 (5) 1.0e7 Pa：分子 7.1e2 J/mol、y = 0.059", rel(jt * 1e7, 7.1e2, 0.005) and rel(y1, 0.059, 0.005))
jt2 = 2 * aN / (R * 200) - bN
check("総合1 (5) 入り口を 200 K にすると y = 0.14（2.3 倍）", rel(jt2 * 1e7 / (cN * (200 - TbN) + LN), 0.14, 0.02) and rel(jt2 * 1e7 / (cN * (200 - TbN) + LN) / y1, 2.3, 0.02))
hf = (c) * T + Rs * T * v / (v - b) - 2 * a / v
check("総合1 (6) h = cT + RTv/(v−b) − 2a/v（u + Pv から）", zero(c * T - a / v + v * (Rs * T / (v - b) - a / v**2) - hf))
check("総合1 (6) (∂h/∂v)_T = 0 ⇔ RT = 2a(v−b)²/(bv²)", zero(sp.simplify(sp.diff(hf, v).subs(T, 2 * a * (v - b) ** 2 / (b * v**2) / Rs))))
vo = bN / (1 - math.sqrt(bN * R * 300 / (2 * aN)))
hN = lambda w: (cN - R) * 300 + R * 300 * w / (w - bN) - 2 * aN / w
PN = lambda w: R * 300 / (w - bN) - aN / w**2
r = minimize_scalar(hN, bounds=(5e-5, 1e-3), method="bounded", options={"xatol": 1e-12})
check("総合1 (6) 数値の最小と一致：v = 9.5e-5 m³/mol、P1 = 2.9e7 Pa、y = 0.097", rel(r.x, vo, 1e-3) and rel(vo, 9.5e-5, 0.005) and rel(PN(vo), 2.9e7, 0.005) and rel((cN * 300 - hN(vo)) / dh, 0.097, 0.005))
alp = lambda w: (R / (w - bN)) / (R * 300 / (w - bN) ** 2 - 2 * aN / w**3) / w  # α = −(∂P/∂T)/(∂P/∂v)/v
check("総合1 (6) そこで Tα = 1（ジュール-トムソン効果の向きが変わる）", rel(300 * alp(vo), 1, 1e-6))
w_ = brentq(lambda w: PN(w) - 1.0e7, 1e-4, 1e-2)
check("総合1 (5) 近似しないファン・デル・ワールスの式では、1.0e7 Pa で y = 0.055（1次の近似 0.059 との差は1割たらず）", rel((cN * 300 - hN(w_)) / dh, 0.055, 0.005))
Wc = R * 300 * ln(100)
check("総合1 (7) 圧縮の仕事 1.15e4 J/mol、液体 1 mol あたり 1.9e5 J、最小の仕事の 11%", rel(Wc, 1.15e4, 0.002) and rel(Wc / y1, 1.9e5, 0.025) and rel((300 * dsN - dh) / (Wc / y1), 0.11, 0.01))
check("総合1 (8) 低い圧力での逆転温度 2a/(Rb) = 852 K", rel(2 * aN / (R * bN), 852, 0.002))
Pinv = lambda t_: aN / (27 * bN**2) * (24 * math.sqrt(3 * t_) - 12 * t_ - 27)
TcN = Tc(aN, bN)
rr_ = minimize_scalar(lambda t_: -Pinv(t_), bounds=(0.75, 6.75), method="bounded")
check("総合1 (8) 栓を通しても温度が変わらない線：頂上 378 K・3.05e7 Pa（3T_c・9P_c）、低温側は 95 K", rel(rr_.x * TcN, 378, 0.005) and rel(-rr_.fun, 3.05e7, 0.005) and abs(Pinv(0.75)) < 1 and rel(0.75 * TcN, 95, 0.005) and rel(Pinv(300 / TcN), 2.9e7, 0.005))
w200 = brentq(lambda w: R * 200 / (w - bN) - aN / w**2 - 1.0e7, 1.0e-4, 1e-2)
check("総合1 (5) 200 K でも、近似しない値 0.15 とのずれは1割ほど", rel((cN * 200 - ((cN - R) * 200 + R * 200 * w200 / (w200 - bN) - 2 * aN / w200)) / (cN * (200 - TbN) + LN), 0.152, 0.01))

# ───────── 書き手への注意に書いた数
check("注意 基本8 T を 300 K とおくと 17.3 K で、18.3 K とのずれは6%", rel(R * ln(2) * 300 / 100, 17.3, 0.002) and rel(1 - 17.29 / (Tv2 - 300), 0.06, 0.05))
check("注意 標準5 地表まで延ばすと6割も融ける", rel(zm * cpr * (mk - ak) / Lr, 0.63, 0.02))
kp = sp.symbols("k_p", positive=True)
Tk1 = ep * kp * (kp + 1) / Da  # T_t^(k+1)
check("注意 標準6 熱容量が T^k に比例するなら、潜熱は (k+1)ε", zero(Da * Tk1 / kp - (kp + 1) * ep) and zero(ep - Da * Tk1 * (1 / kp - 1 / (kp + 1))))
check("注意 標準9 傾き一定の見積もり 1.37e8 Pa は 1.1e8 Pa より2〜3割大きい", 1.2 < P9 / 1.1e8 < 1.3)
check("注意 総合1 最小の仕事は 1 kg あたり 7.7e5 J", rel((300 * dsN - dh) / 0.028, 7.7e5, 0.005))
check("注意 発展1 1つの水滴が残る条件：水/水蒸気 > 2σv/(3RTr) = 0.036（r = 10 nm）", rel(el / (3 * 1e-8), 0.036, 0.01))


def Fpp(ratio, r_=1e-8):  # 水の量 / 水蒸気の量 = ratio の閉じた容器で、つり合いの点の F の2階の差分
    nl_ = 4 / 3 * math.pi * r_**3 / vlw
    nv_ = nl_ / ratio
    Vt_ = nv_ * R * T1_ / (Pinf * math.exp(el / r_)) + 4 / 3 * math.pi * r_**3

    def f_(q_):
        n_ = 4 / 3 * math.pi * q_**3 / vlw
        g_ = nl_ + nv_ - n_
        return g_ * R * T1_ * (ln(g_ * R * T1_ / (Vt_ - n_ * vlw) / Pinf) - 1) - n_ * vlw * Pinf + 4 * math.pi * q_**2 * sg

    h1_ = 1e-3 * r_
    return f_(r_ + h1_) + f_(r_ - h1_) - 2 * f_(r_)


check("注意 発展1 閉じた容器の1つの水滴：比 0.05 と 1 では F の谷、0.025 では F の山（数値）", Fpp(0.05) > 0 and Fpp(1.0) > 0 and Fpp(0.025) < 0)

# ───────── よくある誤りに書く数
check("誤り 発展1 直径と半径を取り違えると、比は 1.11 → 1.24", rel(math.exp(2 * el / 1e-8), 1.24, 0.005))
check("誤り 発展2 L を一定とすると気体の割合 0.98（水滴 1.8%）になり、半分しか出ない", rel((Lb / 373 + cl * ln(373 / 353)) * 353 / Lb, 0.982, 0.001))
Pa2, va2, _ = two(T4, s_)
_, vb2, _ = two(T4, s_ + 1e-4)
check("誤り 発展4 等温では、体積を変えても圧力が変わらない（κ_T は無限大で、音の速さは0になってしまう）", vb2 != va2 and two(T4, s_ + 1e-4)[0] == Pa2)

# ───────── 読み物の数
check("読み物 第1章 濃さが2倍、300 K：RT ln2 = 1.7e3 J/mol", rel(R * 300 * ln(2), 1.7e3, 0.02))
check("読み物 第2章 1 mol を 300 K で2倍に：取り出せる仕事 1.7e3 J", rel(R * 300 * ln(2), 1.7e3, 0.02))
check("読み物 第3章 水 1 kg に 1.0e7 Pa：−2.1 J/K、出る熱 6.2e2 J", rel(2.1e-4 * 1e-3 * 1e7, 2.1, 1e-9) and rel(293 * 2.1, 6.2e2, 0.01))
check("読み物 第3章 水 1 mol の C_P − C_V = 0.51 J/K（75 J/K の1%たらず）", rel(293 * 1.8e-5 * (2.1e-4) ** 2 / 4.6e-10, 0.51, 0.01) and 0.51 / 75 < 0.01)
check("読み物 第4章 沸点から 10 K 上：μ_気 − μ_液 = −1.1e3 J/mol", rel(-109 * 10, -1.1e3, 0.01))
check("読み物 第5章 100 ℃ の傾き 3.6e3 Pa/K、山の上（0.64e5 Pa）で 87 ℃", rel(4.07e4 / (373 * 3.0e-2), 3.6e3, 0.015) and rel(1 / (1 / 373 - R / 4.07e4 * ln(0.64 / 1.013)) - 273, 87, 0.01))
check("読み物 第5章 圧力鍋 2.0e5 Pa で 120 ℃", rel(1 / (1 / 373 - R / 4.07e4 * ln(2.0 / 1.013)) - 273, 120, 0.01))
check("読み物 第5章 1気圧で 1 mol の水が水蒸気に：4.07e4 J のうち大気を押しのける分 3.0e3 J", rel(1.013e5 * 3.0e-2, 3.0e3, 0.015))
check("読み物 第5章 残り 3.8e4 J が内部エネルギーの増加", rel(4.07e4 - 1.013e5 * 3.0e-2, 3.8e4, 0.01))
check("読み物 第2章 真空へ広がっても ΔF は同じ −1.7e3 J（F は状態量）", rel(-R * 300 * ln(2), -1.7e3, 0.02))
check("読み物 第6章 窒素の臨界点 126 K、3.4e6 Pa、v_c = 3b は実際の 8.9e-5 より3割大きい", rel(Tc(0.137, 3.87e-5), 126, 0.005) and rel(0.137 / (27 * 3.87e-5**2), 3.4e6, 0.005) and rel(3 * 3.87e-5 / 8.9e-5, 1.3, 0.01))
p9, l9, g9 = coex(0.9)
check("読み物 第6章 T = 0.9T_c：P* = 0.647P_c、v = 0.603v_c と 2.35v_c", rel(p9, 0.647, 0.001) and rel(l9, 0.603, 0.001) and rel(g9, 2.35, 0.001))
check("読み物 第6章 逆転温度：窒素 852 K、水素 224 K、ヘリウム 35 K", rel(2 * 2.48e-2 / (R * 2.66e-5), 224, 0.003) and rel(2 * 3.46e-3 / (R * 2.38e-5), 35, 0.005))

print("NG の数：", ng)
sys.exit(1 if ng else 0)
