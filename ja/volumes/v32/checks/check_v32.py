#!/usr/bin/env python3
"""第32巻「熱力学Ⅰ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v32/checks/check_v32.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math

import numpy as np
import sympy as sp

ok_all = True
C = 2.998e8


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(val, ref, tol):
    return abs(val - ref) <= tol * abs(ref)


def zero(expr):
    return sp.simplify(expr) == 0


R = 8.314  # 気体定数 J/(mol·K)


# ── 第1節 ─────────────────────────────────────────────
check("1 例題：θ = 100 × (1.183 − 1.000)/(1.366 − 1.000) = 50.0", rel(100 * (1.183 - 1.000) / (1.366 - 1.000), 50.0, 1e-3))
a1, b1 = 3.908e-3, -5.775e-7
r100 = 1 + a1 * 100 + b1 * 100**2; r50 = 1 + a1 * 50 + b1 * 50**2
check("1.3：R(100)/R0 = 1.385025、R(50)/R0 = 1.193956、θ_R ≈ 50.4", rel(r100, 1.385025, 1e-9) and rel(r50, 1.193956, 1e-6) and rel(100 * (r50 - 1) / (r100 - 1), 50.4, 0.002))

# ── 第2節 ─────────────────────────────────────────────
Pp, Vv, Tt, nn, Rr = sp.symbols("P V T n R", positive=True)
Vf = nn * Rr * Tt / Pp
dVdT = sp.diff(Vf, Tt); dVdP = sp.diff(Vf, Pp)
check("2 ステップ5：(∂P/∂T)_V = −(∂V/∂T)_P/(∂V/∂P)_T = P/T（理想気体）", zero(-dVdT / dVdP - Pp / Tt) and zero(sp.diff(nn * Rr * Tt / Vv, Tt) - nn * Rr / Vv))
check("2 例題：n = 1.01e5×50/(8.314×293) ≈ 2.1×10³ mol、60 kg、タイヤ 2.7×10⁵ Pa",
      rel(1.01e5 * 50 / (R * 293), 2.07e3, 0.01) and rel(1.01e5 * 50 / (R * 293) * 0.029, 60, 0.01) and rel(2.5e5 * 318 / 293, 2.7e5, 0.01))
check("2 誤解：313/293 ≈ 1.07", rel(313 / 293, 1.07, 0.002))
check("2 手が止まる：P/T を止めると V = nR/(P/T) は T によらない", zero(sp.diff(nn * Rr / sp.Symbol("k", positive=True), Tt)))
check("2.1：n ≈ 4.0 mol、0.016 kg、P = 8.3×10⁵ Pa", rel(1.0e6 * 1.0e-2 / (R * 300), 4.0, 0.01) and rel(4.0 * 0.0040, 0.016, 1e-9) and rel(1.0e6 * 250 / 300, 8.3e5, 0.005))
check("2.2：(∂P/∂V)_T(∂V/∂T)_P(∂T/∂P)_V = −1", zero((sp.diff(nn * Rr * Tt / Vv, Vv) * sp.diff(nn * Rr * Tt / Pp, Tt) * sp.diff(Pp * Vv / (nn * Rr), Pp)).subs(Vv, nn * Rr * Tt / Pp) + 1))
check("2.3：2.1e-4/4.6e-10 ≈ 4.6×10⁵ Pa/K、大気圧（1.0×10⁵ Pa）の約 4.6 倍", rel(2.1e-4 / 4.6e-10, 4.6e5, 0.01) and rel(4.6e5 / 1.0e5, 4.6, 1e-9))
check("2.4：273.16×1.183 ≈ 323.15 K、50.0 °C", abs(273.16 * 1.183e4 / 1.000e4 - 323.15) < 0.01 and abs(273.16 * 1.183 - 273.15 - 50.0) < 0.05)
check("2 ステップ3：沸点 99.974 °C → 373.12 K、氷点 273.15 K", rel(273.15 + 99.974, 373.12, 2e-5))

# ── 第3節 ─────────────────────────────────────────────
import math
check("3 例題：等温膨張 W = −nRT ln(V2/V1)（積分）", zero(-sp.integrate(nn * Rr * Tt / Vv, (Vv, sp.Symbol("V1", positive=True), sp.Symbol("V2", positive=True))) + nn * Rr * Tt * sp.log(sp.Symbol("V2", positive=True) / sp.Symbol("V1", positive=True))))
check("3 例題：1.00 mol、300 K、2倍 → W ≈ −1.73 kJ", rel(-1.00 * R * 300 * math.log(2), -1.73e3, 0.002))
W1_, W2_ = -2.0e5 * 1.0e-2, -1.0e5 * 1.0e-2
check("3 ステップ5：W1 = −2.0e3、W2 = −1.0e3、Q1−Q2 = −(W1−W2) = 1.0e3（ΔU が同じ）、A と B の PV が同じ", rel(W1_, -2.0e3, 1e-12) and rel(W2_, -1.0e3, 1e-12) and rel(-(W1_ - W2_), 1.0e3, 1e-12) and rel(2.0e5 * 1.0e-2, 1.0e5 * 2.0e-2, 1e-12))
check("3 ステップ1：PAΔx と ΔV = −AΔx から W = −PΔV（押し込むと W > 0）", (lambda P, A, dx: abs(P * A * dx - (-P * (-A * dx))) < 1e-12 and P * A * dx > 0)(1.0e5, 2.0e-3, 0.01))
check("3 例題：W = 20×10×9.8×2.0 ≈ 3.9e3 J、0.93 K", rel(20 * 10 * 9.8 * 2.0, 3.92e3, 1e-9) and rel(3.9e3 / 4.2e3, 0.93, 0.002))
check("3.1：W = 8.6e2 J、P1 = 6.24e4 Pa、6.2e2 J、差 −2.4e2 J",
      rel(-0.5 * R * 300 * math.log(0.5), 864, 0.002) and rel(0.5 * R * 300 / 2.0e-2, 6.24e4, 0.002)
      and rel(0.5 * R * 300 / 2.0e-2 * 1.0e-2, 624, 0.002) and rel(0.5 * R * 300 / 2.0e-2 * 1.0e-2 - (-0.5 * R * 300 * math.log(0.5)), -240, 0.01))
check("3.2：W_BC = −900、W_DA = 300、W = −600、Q = 600、面積 2.0e5×3.0e-3 = 600",
      rel(-3.0e5 * 3.0e-3, -900, 1e-12) and rel(-1.0e5 * (1.0e-3 - 4.0e-3), 300, 1e-12) and rel(2.0e5 * 3.0e-3, 600, 1e-12))
check("3.3：12×2.0×300 = 7.2e3 J、7.2e3/4.2e3 ≈ 1.7 K", rel(12 * 2.0 * 300, 7.2e3, 1e-12) and rel(7.2e3 / 4.2e3, 1.7, 0.01))

# ── 第4節 ─────────────────────────────────────────────
g_, Cv_ = sp.symbols("gamma C_V", positive=True)
T1s, T2s, V1s, V2s, P1s = sp.symbols("T1 T2 V1 V2 P1", positive=True)
# ステップ4：C_V dT/T = −nR dV/V を積分 → T V^(nR/C_V) 一定
sol = sp.dsolve(sp.Eq(sp.Function("T")(Vv).diff(Vv), -(nn * Rr / Cv_) * sp.Function("T")(Vv) / Vv))
check("4 ステップ4：dT/dV = −(nR/C_V)T/V の解は T ∝ V^(−nR/C_V)", zero(sp.diff(sp.log(sol.rhs), Vv) + nn * Rr / (Cv_ * Vv)))
check("4 ステップ4：nR/C_V = γ − 1（C_P = C_V + nR）", zero((Cv_ + nn * Rr) / Cv_ - 1 - nn * Rr / Cv_))
check("4 ステップ5：断熱線の傾き −γP/V、等温線 −P/V", zero(sp.diff(P1s * V1s**g_ / Vv**g_, Vv) + g_ * (P1s * V1s**g_ / Vv**g_) / Vv))
check("4 例題：空気 1.0 mol、10 K：2.1e2 J、2.9e2 J、差 83 J", rel(2.5 * R * 10, 2.08e2, 0.005) and rel(3.5 * R * 10, 2.91e2, 0.005) and rel(R * 10, 83, 0.005))
check("4 例題：ディーゼル T2 = 300×20^0.4 ≈ 9.9e2 K、P2 ≈ 6.6e6 Pa、W ≈ 1.4e4 J",
      rel(300 * 20**0.4, 994, 0.001) and rel(1.0e5 * 20**1.4, 6.63e6, 0.002) and rel(2.5 * R * (300 * 20**0.4 - 300), 1.44e4, 0.003)
      and abs((300 * 20**0.4 - 300) - 694) < 0.5)
check("4 手が止まる：0.1 m / 340 m/s ≈ 3e-4 s", rel(0.1 / 340, 2.94e-4, 0.01))
check("4.1：5.0e2 J、8.3e2 J、3.3e2 J、8.31−3.33 = 4.98", rel(1.5 * 2 * R * 20, 498.8, 0.001) and rel(2.5 * 2 * R * 20, 831.4, 0.001) and rel(2 * R * 20, 332.6, 0.001) and rel(831 - 333, 498, 1e-9))
check("4.2：T^γ P^(1−γ) 一定、T2 = 290×0.8^(0.4/1.4) ≈ 272 K",
      zero(sp.simplify(Pp * (nn * Rr * Tt / Pp)**g_ - (nn * Rr)**g_ * Tt**g_ * Pp**(1 - g_))) and rel(290 * 0.8**(0.4 / 1.4), 272.1, 0.001))
Wint = -sp.integrate(P1s * V1s**g_ * Vv**(-g_), (Vv, V1s, V2s))
P2s = P1s * V1s**g_ / V2s**g_
check("4.3：−∫P dV = (P2V2 − P1V1)/(γ−1)", zero(sp.simplify((Wint - (P2s * V2s - P1s * V1s) / (g_ - 1)).subs(g_, sp.Rational(7, 5)))) and zero(sp.simplify((Wint - (P2s * V2s - P1s * V1s) / (g_ - 1)).subs(g_, sp.Rational(5, 3)))))
check("4.3：ディーゼルで (RT2 − RT1)/0.4 ≈ 1.44e4 J", rel((R * 300 * 20**0.4 - R * 300) / 0.4, 1.443e4, 0.002))

# ── 第5節 ─────────────────────────────────────────────
TH, TL, VA, VB = sp.symbols("T_H T_L V_A V_B", positive=True)
VC = VB * (TH / TL)**(1 / (g_ - 1)); VD = VA * (TH / TL)**(1 / (g_ - 1))
check("5 ステップ3：断熱の関係から V_B/V_A = V_C/V_D", zero(sp.simplify(VC / VD - VB / VA)))
check("5 ステップ3：Q_L/Q_H = T_L/T_H", zero(sp.simplify((nn * Rr * TL * sp.log(VC / VD)) / (nn * Rr * TH * sp.log(VB / VA)) - TL / TH)))
r5 = 1.6**1.5
check("5 図：T_H/T_L = 1.6、γ = 5/3 → 断熱の体積比 1.6^1.5 ≈ 2.02、C(4.86, 0.206)、D(2.02, 0.494)", rel(r5, 2.024, 0.001) and abs(2.4 * r5 - 4.86) < 0.005 and abs(1 / (2.4 * r5) - 0.206) < 0.0005 and abs(1 / r5 - 0.494) < 0.0005 and abs(1.6 / 2.4 - 0.667) < 0.0005)
check("5 例題：η = 1 − 300/800 = 0.625、625 J、375 J", rel(1 - 300 / 800, 0.625, 1e-12) and rel(0.625 * 1000, 625, 1e-12))
check("5.1：η = 0.40、W' = 800 J、Q_L = 1200 J、V_B/V_A = e^0.481 ≈ 1.6",
      rel(1 - 300 / 500, 0.40, 1e-12) and rel(2.0e3 / (R * 500), 0.481, 0.001) and rel(math.exp(2.0e3 / (R * 500)), 1.62, 0.002))
check("5.2：仕事の合計 = −(Q_H − Q_L)", zero(sp.expand(-sp.Symbol("QH") + Cv_ * (TL - TH) + sp.Symbol("QL") + Cv_ * (TH - TL) + (sp.Symbol("QH") - sp.Symbol("QL")))))
check("5.3：Q_H = 1000×298/263 ≈ 1.13e3 J、W ≈ 1.3e2 J", rel(1000 * 298 / 263, 1133, 0.001) and rel(1000 * 298 / 263 - 1000, 133, 0.003))

# ── 第6節 ─────────────────────────────────────────────
check("6.1：η = 1 − 280/300 ≈ 0.067", rel(1 - 280 / 300, 0.0667, 0.002))
QL_ = 100 / (600 / 300 - 1)
check("6.2：W = 100 J → Q_L = 100 J、Q_H = 200 J、高温 +100、低温 −100", rel(QL_, 100, 1e-12) and rel(QL_ + 100, 200, 1e-12) and rel(-100 + (QL_ + 100), 100, 1e-12))

# ── 第7節 ─────────────────────────────────────────────
QH_, WE_, WR_ = sp.symbols("Q_H W_E W_R", positive=True)
check("7 ステップ2：Q_L^R − Q_L^E = W_E − W_R", zero(((QH_ - WR_) - (QH_ - WE_)) - (WE_ - WR_)))
th0, thL, thH = sp.symbols("theta0 thetaL thetaH", positive=True)
gfun = sp.Function("g")
fmod = lambda a, b: gfun(a) / gfun(b)  # f(θa, θb) = g(θa)/g(θb) が合成則を満たすこと
check("7 ステップ4：f = g(θL)/g(θH) は f(θ3,θ1) = f(θ2,θ1) f(θ3,θ2) を満たす", zero(sp.simplify(fmod(th0, thH) - fmod(thL, thH) * fmod(th0, thL))))
check("7 例題：273.16×1.36595 ≈ 373.12 K（第2節の沸点と同じ）", rel(273.16 * 1.36595, 373.12, 2e-5))
check("7.1(1)：R は 1000 J で 250 J の仕事・750 J を捨てる、E は 300 J・700 J、差 50 J", 1000 - 250 == 750 and 1000 - 300 == 700 and 300 - 250 == 50 and 750 - 700 == 50)
check("7.1：η = 0.25、250 J < 300 J、0.20 < 0.25", rel(1 - 300 / 400, 0.25, 1e-12) and 0.25 * 1000 < 300 and 200 / 1000 < 0.25)
check("7.2：Q/3 + (2Q/3)/4 = Q/2 = 1 − 300/600", rel(1 / 3 + (2 / 3) / 4, 0.5, 1e-12) and rel(1 - 300 / 600, 0.5, 1e-12))
check("7.3：W = 299 J、2.9999e4 J", rel(1.0 * (300 / 1.0 - 1), 299, 1e-12) and rel(1.0 * (300 / 0.010 - 1), 3.0e4, 0.001))

# ── 第8節 ─────────────────────────────────────────────
dQT = Cv_ / Tt; dQV = nn * Rr * Tt / Vv
check("8 例題：d'Q は全微分でない（0 ≠ nR/V）、d'Q/T は全微分の条件を満たす",
      not zero(sp.diff(Cv_, Vv) - sp.diff(dQV, Tt)) and zero(sp.diff(Cv_ / Tt, Vv) - sp.diff(dQV / Tt, Tt)))
Sfun = Cv_ * sp.log(Tt) + nn * Rr * sp.log(Vv)
check("8 ステップ4：S = C_V ln T + nR ln V の全微分が C_V dT/T + nR dV/V", zero(sp.diff(Sfun, Tt) - Cv_ / Tt) and zero(sp.diff(Sfun, Vv) - nn * Rr / Vv))
check("8 ステップ2：Q0 = T0 Σ Q_i/T_i（C_i が T0 から受け取る熱の和）", zero(sum(sp.Symbol(f"Q{i}") * sp.Symbol("T0") / sp.Symbol(f"T{i}") for i in range(1, 4)) - sp.Symbol("T0") * sum(sp.Symbol(f"Q{i}") / sp.Symbol(f"T{i}") for i in range(1, 4))))
check("8.1：ΔS = 4200 ln(353/293) ≈ 7.8e2 J/K、Q/293 ≈ 8.6e2、Q/353 ≈ 7.1e2",
      rel(4200 * math.log(353 / 293), 782, 0.002) and rel(4200 * 60 / 293, 860, 0.002) and rel(4200 * 60 / 353, 714, 0.002) and rel(math.log(353 / 293), 0.186, 0.002))
T1_, T2_, V1_, V2_ = sp.symbols("T1 T2 V1 V2", positive=True)
check("8.2：2つの道の和 = S(T2,V2) − S(T1,V1)", zero(sp.expand_log(Cv_ * sp.log(T2_ / T1_) + nn * Rr * sp.log(V2_ / V1_) - (Sfun.subs({Tt: T2_, Vv: V2_}) - Sfun.subs({Tt: T1_, Vv: V1_})), force=True)))
check("8.3：1000/500 − 700/300 ≈ −0.33、1000/500 − 500/300 ≈ +0.33、上限 400 J",
      rel(1000 / 500 - 700 / 300, -0.333, 0.002) and rel(1000 / 500 - 500 / 300, 0.333, 0.002) and rel(1000 * (1 - 300 / 500), 400, 1e-12))
check("8 ステップ5：自由膨張 ΔS = nR ln(V2/V1) > 0（V2 > V1）", zero((Sfun.subs(Vv, 2 * Vv) - Sfun) - nn * Rr * sp.log(2)))

# ── 第9節 ─────────────────────────────────────────────
xs, Cs, T1s_, T2s_ = sp.symbols("x C T1 T2", positive=True)
dSx = Cs * sp.log((T1s_ - xs / Cs) / T1s_) + Cs * sp.log((T2s_ + xs / Cs) / T2s_)
check("9 ステップ3：dΔS/dx = −1/(T1 − x/C) + 1/(T2 + x/C)", zero(sp.diff(dSx, xs) - (-1 / (T1s_ - xs / Cs) + 1 / (T2s_ + xs / Cs))))
check("9 ステップ3：最大は x = C(T1 − T2)/2（温度が等しい）", zero((-1 / (T1s_ - xs / Cs) + 1 / (T2s_ + xs / Cs)).subs(xs, Cs * (T1s_ - T2s_) / 2)))
check("9 図・例題：353 K と 293 K、C = 4.2e3 → x = 126 kJ、ΔS ≈ 36 J/K、−373、+409",
      rel(4200 * 60 / 2, 126e3, 1e-12) and rel(4200 * math.log(323**2 / (353 * 293)), 36.4, 0.002)
      and rel(4200 * math.log(323 / 353), -373, 0.003) and rel(4200 * math.log(323 / 293), 409, 0.003))
check("9 ステップ4：2.0×3.0²/(2×300) = 0.030 J/K", rel(2.0 * 9 / 600, 0.030, 1e-12))
Qs9 = sp.Symbol("Q", positive=True)
check("9.1：−Q/T_L + Q/T_H = −Q(T_H − T_L)/(T_L T_H)（T_H > T_L で負）", zero(-Qs9 / TL + Qs9 / TH + Qs9 * (TH - TL) / (TL * TH)))
check("9.2：−235、258、+23 J/K", rel(1260 * math.log(293 / 353), -235, 0.002) and rel(1260 * 60 / 293, 258, 0.002) and rel(1260 * math.log(293 / 353) + 1260 * 60 / 293, 23.3, 0.01))
check("9.3：T_f = √(353×293) ≈ 321.6 K、W ≈ 1.17e4 J、W = C(√T1 − √T2)²",
      rel(math.sqrt(353 * 293), 321.6, 0.0002) and rel(4200 * (646 - 2 * math.sqrt(353 * 293)), 1.17e4, 0.003)
      and zero(sp.expand(Cs * (T1s_ + T2s_ - 2 * sp.sqrt(T1s_ * T2s_)) - Cs * (sp.sqrt(T1s_) - sp.sqrt(T2s_))**2)))

# ── 第10節 ─────────────────────────────────────────────
Ss, S0s, T0s, V0s = sp.symbols("S S0 T0 V0", positive=True)
Tsv = T0s * (V0s / Vv)**(nn * Rr / Cv_) * sp.exp((Ss - S0s) / Cv_)
check("10 例題：S − S0 = C_V ln(T/T0) + nR ln(V/V0) を T について解いた式", zero(sp.expand_log(Cv_ * sp.log(Tsv / T0s) + nn * Rr * sp.log(Vv / V0s) - (Ss - S0s), force=True)))
Usv = Cv_ * Tsv
check("10 例題：(∂U/∂S)_V = T、−(∂U/∂V)_S = nRT/V", zero(sp.diff(Usv, Ss) - Tsv) and zero(-sp.diff(Usv, Vv) - nn * Rr * Tsv / Vv))
check("10 ステップ5：dS = dU1/T1 − dU1/T2 の係数は T1 = T2 で0", zero((1 / TL - 1 / TL)))
bs = sp.Symbol("b", positive=True)
Urad = bs * Ss**sp.Rational(4, 3) * Vv**sp.Rational(-1, 3)
Trad = sp.diff(Urad, Ss); Prad = -sp.diff(Urad, Vv)
check("10.2：T = (4/3) b S^(1/3) V^(−1/3)、P = (1/3) b S^(4/3) V^(−4/3) = U/(3V)", zero(Trad - sp.Rational(4, 3) * bs * Ss**sp.Rational(1, 3) * Vv**sp.Rational(-1, 3)) and zero(Prad - Urad / (3 * Vv)))
SoV = (3 * Tt / (4 * bs))**3
check("10.2：S/V = (3T/(4b))³ で T を再現、U/V = b(3T/(4b))⁴", zero(sp.simplify(Trad.subs(Ss, SoV * Vv) - Tt)) and zero(sp.simplify((Urad / Vv).subs(Ss, SoV * Vv) - bs * (3 * Tt / (4 * bs))**4)))
check("10.1：T (∂S/∂T)_V = C_V（理想気体）", zero(Tt * sp.diff(Sfun, Tt) - Cv_))

# ── 入口テスト ─────────────────────────────────────────
xx, yy = sp.symbols("x y", positive=True)
check("入口1：∫_1^3 2/x dx = 2 ln 3 ≈ 2.2 J", rel(2 * math.log(3), 2.197, 0.001))
yf = sp.Function("y")
s1 = sp.dsolve(sp.Eq(yf(xx).diff(xx), -2 * yf(xx) / xx), ics={yf(1): 3})
s2 = sp.dsolve(sp.Eq(yf(xx).diff(xx), yf(xx) / (2 * xx)), ics={yf(4): 2})
check("入口2：y = 3/x²、y = √x", zero(s1.rhs - 3 / xx**2) and zero(s2.rhs - sp.sqrt(xx)))
ff = xx**2 * yy**3
check("入口3：混合偏微分 6xy²、Δf ≈ −0.20（本当は −0.197）",
      zero(sp.diff(ff, xx, yy) - 6 * xx * yy**2) and zero(sp.diff(ff, yy, xx) - 6 * xx * yy**2)
      and rel(4 * 0.01 + 12 * (-0.02), -0.20, 1e-9) and rel(2.01**2 * 0.98**3 - 4, -0.1975, 0.001))
tt = sp.Symbol("t")
check("入口4：直線 1.5 J、折れ線 2.0 J、∂Fx/∂y = 1 ≠ ∂Fy/∂x = 2", zero(sp.integrate(tt + 2 * tt, (tt, 0, 1)) - sp.Rational(3, 2)) and zero(sp.integrate(2, (yy, 0, 1)) - 2))
# ── 到達テスト ─────────────────────────────────────────
QAB = 1.5 * R * 300; WBC = -R * 600 * math.log(2); WCA = R * 300; QCA = 1.5 * R * (300 - 600) - WCA
check("到達1：3.74e3、−3.46e3、2.49e3、−6.24e3、W' ≈ 9.6e2、受け取る熱 7.20e3、η ≈ 0.13",
      rel(QAB, 3741, 0.001) and rel(WBC, -3458, 0.001) and rel(WCA, 2494, 0.001) and rel(QCA, -6235, 0.001)
      and rel(-(WBC + WCA), 964, 0.002) and rel(QAB - WBC, 7199, 0.001) and rel(-(WBC + WCA) / (QAB - WBC), 0.134, 0.01)
      and rel(QAB - WBC + QCA, -(WBC + WCA), 1e-9))
check("到達2：396 K、2.64e5 Pa、2.0e5 Pa、出る熱 2.0e3 J、等温 1.73e3 J、断熱 1.99e3 J",
      rel(300 * 2**0.4, 395.9, 0.001) and rel(1e5 * 2**1.4, 2.64e5, 0.001) and rel(2.64e5 * 300 / (300 * 2**0.4), 2.0e5, 0.003)
      and rel(2.5 * R * (300 * 2**0.4 - 300), 1992, 0.001) and rel(R * 300 * math.log(2), 1729, 0.001))
check("到達3：5000×20/293 ≈ 3.4e2 W、約1/15、253 K（逃げる熱が温度差に比例）で4倍・約1.4e3 W", rel(5000 * 20 / 293, 341, 0.002) and rel(5000 / (5000 * 20 / 293), 14.65, 0.002) and rel((2 * 5000 * 40 / 293) / (5000 * 20 / 293), 4, 1e-12) and rel(2 * 5000 * 40 / 293, 1.37e3, 0.005))
Tr5 = (360**2 * 300)**(1 / 3)
check("到達5：340 K、−480 + 526 ≈ 46 J/K、T = 338.8 K、W ≈ 1.5e4 J",
      rel((2 * 360 + 300) / 3, 340, 1e-12) and rel(8400 * math.log(340 / 360), -480, 0.002) and rel(4200 * math.log(340 / 300), 526, 0.002)
      and rel(8400 * math.log(340 / 360) + 4200 * math.log(340 / 300), 45.6, 0.005) and rel(Tr5, 338.8, 0.0002)
      and rel(8400 * (360 - Tr5) - 4200 * (Tr5 - 300), 1.55e4, 0.01))
check("到達6：R ln 3 ≈ 9.13 J/K、RT ln 3 ≈ 2.74e3 J、2740/300 ≈ 9.13", rel(R * math.log(3), 9.134, 0.001) and rel(R * 300 * math.log(3), 2740, 0.001) and rel(R * 300 * math.log(3) / 300, 9.134, 0.001))
Us_, ns_ = sp.symbols("U n", positive=True)
S7 = sp.Rational(3, 2) * ns_ * Rr * sp.log(Us_) + ns_ * Rr * sp.log(Vv)
check("到達7：1/T = (3/2)nR/U → U = (3/2)nRT、P/T = nR/V；T_f = 300 K、ΔS ≈ 0.96 J/K",
      zero(sp.diff(S7, Us_) - sp.Rational(3, 2) * ns_ * Rr / Us_) and zero(sp.diff(S7, Vv) - ns_ * Rr / Vv)
      and rel((1.0 * 400 + 2.0 * 250) / 3.0, 300, 1e-12) and rel(1.5 * R * (math.log(300 / 400) + 2 * math.log(300 / 250)), 0.960, 0.003))
rr = sp.Symbol("r", positive=True)
TA_, TD_ = sp.symbols("T_A T_D", positive=True)
TB_ = TA_ * rr**(g_ - 1); TC_ = TD_ * rr**(g_ - 1)
check("到達8：Q_L/Q_H = r^(1−γ)、η(9, 1.4) ≈ 0.585、T_B ≈ 722 K、T_D ≈ 623 K、カルノー 0.80",
      zero(sp.simplify((TD_ - TA_) / (TC_ - TB_) - rr**(1 - g_))) and rel(1 - 9**(-0.4), 0.585, 0.002)
      and rel(300 * 9**0.4, 722, 0.002) and rel(1500 * 9**(-0.4), 623, 0.002) and rel(1 - 300 / 1500, 0.80, 1e-12))
# 審査（役7）で足した検算
check("8.1(3)：熱源 353 K で温めても ΔS = 7.8e2 J/K（状態量）、Q/353 ≈ 7.1e2 とは違う", rel(4200 * math.log(353 / 293), 782, 0.002) and abs(4200 * 60 / 353 - 714) < 1)
check("8.3(2)：T0 = 300 K で Q0 = 300×(1000/500 − 500/300) = 100 J", abs(300 * (1000 / 500 - 500 / 300) - 100) < 1e-9)
check("9.2(3)：−7.56e4/293 + 235 ≈ −23 ≤ 0（(2) の合計 +23 J/K と同じ大きさ）", abs(-7.56e4 / 293 + 235 + 23) < 1 and -7.56e4 / 293 + 235 <= 0)
Tf5 = (360**2 * 300) ** (1 / 3)
check("到達5(2)：T³ = 360²×300 → T ≈ 338.77 K、W = 4.2e3(1020 − 3T) ≈ 1.5e4 J", abs(Tf5 - 338.77) < 0.005 and rel(4.2e3 * (1020 - 3 * Tf5), 1.5e4, 0.04))
check("到達5(2)：T を 339 K に丸めると W は 1.3e4 J にずれる（近い数の差に注意）", abs(4.2e3 * (1020 - 3 * 339) - 1.26e4) < 100)


print("すべて OK" if ok_all else "NG があります")
