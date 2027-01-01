#!/usr/bin/env python3
"""第33巻「熱力学Ⅱ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v33/checks/check_v33.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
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
U, V, n, c, s0, lam, T, Rr = sp.symbols("U V n c s0 lambda T R", positive=True)
S = n * (c * sp.log(U / n) + Rr * sp.log(V / n) + s0)
check("1 例題：S(λU, λV, λn) = λS", zero(sp.expand_log(S.subs({U: lam * U, V: lam * V, n: lam * n}, simultaneous=True) - lam * S, force=True)))
Tinv = sp.diff(S, U); PoT = sp.diff(S, V); muoT = -sp.diff(S, n)
check("1 例題：1/T = nc/U、P/T = nR/V", zero(Tinv - n * c / U) and zero(PoT - n * Rr / V))
Tval = U / (n * c)
mu = (muoT * Tval)
check("1 例題：μ = −T(c ln(cT) + R ln(V/n) + s0 − c − R)", zero(sp.expand_log((mu - (-T * (c * sp.log(c * T) + Rr * sp.log(V / n) + s0 - c - Rr))).subs(U, n * c * T), force=True)))
check("1 ステップ5：オイラー S = U/T + PV/T − μn/T（理想気体で成り立つ）", zero(sp.simplify(U * Tinv + V * PoT + n * sp.diff(S, n) - S)))
check("1.2：TS − PV + μn = ncT", zero(sp.simplify((Tval * S - n * Rr * Tval + mu * n) - n * c * Tval)))
check("1.3：RT ln 2 ≈ 1.7e3 J/mol", rel(R * 300 * math.log(2), 1.73e3, 0.002))

# ── 第2節 ─────────────────────────────────────────────
Ssym, Vs, ns, Ts, Ps, mus = sp.symbols("S V n T P mu", positive=True)
dU = {"S": Ts, "V": -Ps, "n": mus}
# F = U − TS：dF = dU − T dS − S dT の係数
dS_, dT_, dV_, dP_, dn_ = sp.symbols("dS dT dV dP dn")
dUe = Ts * dS_ - Ps * dV_ + mus * dn_
check("2 ステップ1・3・4：dF、dH、dG の形（d(TS) = T dS + S dT、d(PV) = P dV + V dP）",
      zero(dUe - (Ts * dS_ + Ssym * dT_) - (-Ssym * dT_ - Ps * dV_ + mus * dn_))
      and zero(dUe + (Ps * dV_ + Vs * dP_) - (Ts * dS_ + Vs * dP_ + mus * dn_))
      and zero(dUe - (Ts * dS_ + Ssym * dT_) + (Ps * dV_ + Vs * dP_) - (-Ssym * dT_ + Vs * dP_ + mus * dn_)))
check("2 ステップ5：d(μn) と dG の差から S dT − V dP + n dμ = 0", zero((mus * dn_ + ns * sp.Symbol("dmu")) - (-Ssym * dT_ + Vs * dP_ + mus * dn_) - (Ssym * dT_ - Vs * dP_ + ns * sp.Symbol("dmu"))))
Gfun = sp.Function("G")(Ts, Ps)
check("2.1(2)：H = G − T ∂G/∂T（G = H − TS、S = −∂G/∂T）", zero((Gfun - Ts * sp.diff(Gfun, Ts)) - (Gfun + Ts * (-sp.diff(Gfun, Ts)))))
Pp_ = sp.Symbol("P'", positive=True); P0s = sp.Symbol("P0", positive=True)
check("2 例題：∫_{P0}^{P} RT/P' dP' = RT ln(P/P0)", zero(sp.integrate(Rr * T / Pp_, (Pp_, P0s, Ps)) - Rr * T * sp.log(Ps / P0s)))
check("2 例題：8.314×300×ln10 ≈ 5.7e3 J/mol", rel(R * 300 * math.log(10), 5.74e3, 0.002))
check("2.2：H = n(c+R)T、ΔH = 3.5R×10 ≈ 2.9e2 J", zero(sp.diff(n * c * T + n * Rr * T, T) - n * (c + Rr)) and rel(3.5 * R * 10, 291, 0.002))
check("2.3：ΔF = −RT ln 2 ≈ −1.73e3 J", rel(-R * 300 * math.log(2), -1.729e3, 0.001))

# ── 第3節 ─────────────────────────────────────────────
Ff = sp.Function("F")(Ts, Vs)
check("3 ステップ1：∂/∂V(∂F/∂T) = ∂/∂T(∂F/∂V)（−(∂S/∂V)_T = −(∂P/∂T)_V）", zero(sp.diff(Ff, Ts, Vs) - sp.diff(Ff, Vs, Ts)))
Pid = ns * Rr * Ts / Vs
check("3 例題：理想気体で T(∂P/∂T)_V − P = 0", zero(Ts * sp.diff(Pid, Ts) - Pid))
Vid = ns * Rr * Ts / Ps
check("3.2：理想気体で V − T(∂V/∂T)_P = 0", zero(Vid - Ts * sp.diff(Vid, Ts)))
a_ = sp.Symbol("a", positive=True)
Pvdw = ns * Rr * Ts / Vs - a_ * ns**2 / Vs**2
check("3.3：(∂U/∂V)_T = an²/V²、U = C_V T − an²/V の V 微分", zero(Ts * sp.diff(Pvdw, Ts) - Pvdw - a_ * ns**2 / Vs**2) and zero(sp.diff(-a_ * ns**2 / Vs, Vs) - a_ * ns**2 / Vs**2))
check("3 例題：ΔS = −2.1e-4×1e-3×1e7 = −2.1 J/K、出る熱 293×2.1 ≈ 6.2e2 J", rel(-2.1e-4 * 1.0e-3 * 1.0e7, -2.1, 1e-12) and rel(293 * 2.1, 615, 0.002))

# ── 第4節 ─────────────────────────────────────────────
def jac(u, v, x, y):
    return sp.diff(u, x) * sp.diff(v, y) - sp.diff(u, y) * sp.diff(v, x)
Tq, Pq = sp.symbols("T P", positive=True)
Sfun4 = sp.Function("S")(Tq, Pq); Vfun4 = sp.Function("V")(Tq, Pq)
# (∂S/∂T)_V = ∂(S,V)/∂(T,P) / (∂V/∂P)_T（T,P を変数とした計算）
lhs = jac(Sfun4, Vfun4, Tq, Pq) / sp.diff(Vfun4, Pq)
rhs = sp.diff(Sfun4, Tq) - sp.diff(Sfun4, Pq) * sp.diff(Vfun4, Tq) / sp.diff(Vfun4, Pq)
check("4 ステップ4：∂(S,V)/∂(T,P) を (∂V/∂P)_T で割った形", zero(lhs - rhs))
rhs2 = rhs.subs(sp.diff(Sfun4, Pq), -sp.diff(Vfun4, Tq))
check("4 ステップ4：マクスウェルを入れて (∂S/∂T)_P + (∂V/∂T)²/(∂V/∂P)", zero(rhs2 - (sp.diff(Sfun4, Tq) + sp.diff(Vfun4, Tq)**2 / sp.diff(Vfun4, Pq))))
Vg = ns * Rr * Tq / Pq
alpha = sp.diff(Vg, Tq) / Vg; kT = -sp.diff(Vg, Pq) / Vg
check("4 式を読む・4.2：理想気体 α = 1/T、κ_T = 1/P、TVα²/κ_T = nR", zero(alpha - 1 / Tq) and zero(kT - 1 / Pq) and zero(Tq * Vg * alpha**2 / kT - ns * Rr))
check("4 例題：水 293×1.8e-5×(2.1e-4)²/4.6e-10 ≈ 0.51 J/K", rel(293 * 1.8e-5 * (2.1e-4)**2 / 4.6e-10, 0.506, 0.005))
# ステップ5：(∂V/∂P)_S = (C_V/C_P)(∂V/∂P)_T（理想気体で κ_S = 1/(γP)）
gam = (c + Rr) / c
check("4 ステップ5・4.2(2)：理想気体 κ_S = κ_T/γ = c/((c+R)P)、PV^γ 一定から dV/V = −dP/(γP)",
      zero(kT / gam - c / ((c + Rr) * Pq)) and zero(sp.diff((Pq**(-1 / gam)), Pq) / Pq**(-1 / gam) + 1 / (gam * Pq)))
xs3, ys3, zs3 = sp.symbols("x y z")
check("4.1：理想気体で三重積 −1", zero(sp.diff(ns * Rr * Ts / Vs, Vs) * sp.diff(ns * Rr * Ts / Ps, Ts) * sp.diff(Ps * Vs / (ns * Rr), Ps) - (-ns * Rr * Ts / (Ps * Vs))))
check("4.3：aT³/3 = 1.9e-3×1000/3 ≈ 0.63 J/K", rel(1.9e-3 * 1000 / 3, 0.633, 0.002))

# ── 第5節 ─────────────────────────────────────────────
dU_, dV_ = sp.symbols("dU dV")
Sx = sp.Function("S")
Ufix, Vfix = sp.symbols("U0 V0", positive=True)
SS = Sx(Ufix + dU_, Vfix + dV_) + Sx(Ufix - dU_, Vfix - dV_)
ser = sp.series(SS.subs({dU_: sp.Symbol("e") * dU_, dV_: sp.Symbol("e") * dV_}), sp.Symbol("e"), 0, 3).removeO()
check("5 ステップ3：2つの半分の和の1次の項は打ち消し合う", zero(sp.diff(ser, sp.Symbol("e")).subs(sp.Symbol("e"), 0)))
Ssym5 = n * (c * sp.log(U / n) + Rr * sp.log(V / n) + s0)
SUU = sp.diff(Ssym5, U, 2); SVV = sp.diff(Ssym5, V, 2); SUV = sp.diff(Ssym5, U, V)
check("5.2：S_UU = −nc/U²、S_VV = −nR/V²、S_UV = 0、行列式 > 0", zero(SUU + n * c / U**2) and zero(SVV + n * Rr / V**2) and zero(SUV) and zero(SUU * SVV - SUV**2 - n**2 * c * Rr / (U**2 * V**2)))
check("5 ステップ4：∂(1/T, P/T)/∂(T,V) = −(1/T³)(∂P/∂V)_T", zero(jac(1 / Ts, sp.Function("P")(Ts, Vs) / Ts, Ts, Vs) + sp.diff(sp.Function("P")(Ts, Vs), Vs) / Ts**3))
Pm = ns * Rr * Ts / Vs - a_ * ns**2 / Vs**2
check("5 例題：(∂P/∂V)_T > 0 ⇔ T < 2an/(RV)", zero(sp.diff(Pm, Vs) - (-ns * Rr * Ts / Vs**2 + 2 * a_ * ns**2 / Vs**3)))
check("5.3：2an/(RT) ≈ 2.2e-4 m³、an/(RT) ≈ 1.1e-4 m³", rel(2 * 0.14 / (R * 150), 2.245e-4, 0.002) and rel(0.14 / (R * 150), 1.12e-4, 0.005))

# ── 第6節 ─────────────────────────────────────────────
import math
# 図6.1 の交点
check("6 図6.1：固体と液体は T = 1.6、液体と気体は T = 2.0 で交わる", rel((1.6 - 1.2) / (0.5 - 0.25), 1.6, 1e-9) and rel((2.8 - 1.6) / (1.1 - 0.5), 2.0, 1e-9))
# 図6.2 の点
check("6 図6.2：臨界点 0.25e^1.72 ≈ 1.396、沸点の横座標 1.676、融点の横座標 1.051", rel(0.25 * math.exp(1.72), 1.396, 0.002) and rel(1 + math.log(3.2) / 1.72, 1.676, 0.002) and rel(1.0 + 0.13 * (0.8 - 0.25) / 1.4, 1.051, 0.002))
check("6 図6.2：三重点で、固体と気体の曲線の傾きが、液体と気体の曲線より大きい", 0.25 * 3.0 > 0.25 * 1.72)
check("6 よくある誤解：水蒸気と水の体積比 0.0301/1.88e-5 ≈ 1600", rel(0.0301 / 1.88e-5, 1600, 0.01))
check("6.2：(196−87)×10 ≈ 1.1e3 J/mol", rel(109 * 10, 1.1e3, 0.01))
Tq = sp.symbols("T", positive=True); sfun = sp.Function("s")(Tq)
mu_d = -sfun  # ∂μ/∂T
check("6.2(3)：∂²μ/∂T² = −(∂s/∂T) = −c_P/T（c_P = T ∂s/∂T）", zero(sp.diff(mu_d, Tq) + (Tq * sp.diff(sfun, Tq)) / Tq))
ng = (1.0e-3 - 1.0 * 1.9e-5) / (3.0e-2 - 1.9e-5)
check("6.3：n_気 ≈ 3.27e-2 mol、体積の割合 ≈ 0.98", rel(ng, 3.27e-2, 0.003) and rel(ng * 3.0e-2 / 1.0e-3, 0.98, 0.003))

# ── 第7節 ─────────────────────────────────────────────
s1, s2, v1, v2, dT_, dP_ = sp.symbols("s1 s2 v1 v2 dT dP")
sol = sp.solve(sp.Eq(-s1 * dT_ + v1 * dP_, -s2 * dT_ + v2 * dP_), dP_)[0]
check("7 ステップ1：dP/dT = (s2−s1)/(v2−v1)", zero(sol / dT_ - (s2 - s1) / (v2 - v1)))
Tv, P0v, T0v, Lv = sp.symbols("T P0 T0 L", positive=True)
Pv = P0v * sp.exp(-Lv / Rr * (1 / Tv - 1 / T0v))
check("7 ステップ3：P = P0 exp(−L/R(1/T−1/T0)) は dP/dT = LP/(RT²) を満たす", zero(sp.diff(Pv, Tv) - Lv * Pv / (Rr * Tv**2)))
# 図7.2 のデータ（IAPWS の蒸気圧、0〜100 °C）
pts = [(273.15, 611.2), (293.15, 2338.8), (313.15, 7384.9), (333.15, 19946), (353.15, 47414), (373.15, 101418)]
xs = [1000 / T for T, _ in pts]; ys = [math.log(P) for _, P in pts]
check("7 図7.2：座標（1000/T, ln P）が図の値と合う", all(abs(a - b) < 0.002 for a, b in zip(xs, [3.661, 3.411, 3.193, 3.002, 2.832, 2.680])) and all(abs(a - b) < 0.002 for a, b in zip(ys, [6.416, 7.757, 8.907, 9.901, 10.767, 11.527])))
slope = (ys[-1] - ys[0]) / (xs[-1] - xs[0]) * 1000
check("7 図7.2：両端の傾きから L ≈ 4.3e4 J/mol", rel(-slope * R, 4.33e4, 0.01))
invT = 1 / 373 + 2.04e-4 * 0.459
check("7 例題：ln(0.64/1.013) ≈ −0.459、R/L ≈ 2.04e-4、1/T ≈ 2.775e-3、T ≈ 360 K", rel(math.log(0.64 / 1.013), -0.459, 0.002) and rel(R / 4.07e4, 2.043e-4, 0.002) and rel(invT, 2.775e-3, 0.001) and rel(1 / invT, 360.4, 0.002))
check("7 手が止まりやすいところ：RT ≈ 3.1e3 J/mol（373 K）", rel(R * 373, 3.1e3, 0.01))
check("7.1(1)(2)：dP/dT ≈ 3.64e3 Pa/K、ΔT ≈ 0.27 K", rel(4.07e4 / (373 * 3.0e-2), 3.637e3, 0.002) and rel(1.0e3 / 3.64e3, 0.275, 0.01))
inv2 = 1 / 373 - R / 4.07e4 * math.log(2.0 / 1.013)
check("7.1(3)：1/T ≈ 2.542e-3、T ≈ 393 K", rel(inv2, 2.542e-3, 0.001) and rel(1 / inv2, 393.4, 0.002))
dTdP = 273 * (-1.6e-6) / 6.0e3
check("7.2：dT/dP ≈ −7.3e-8 K/Pa、ΔP ≈ 2.0e6 Pa、ΔT ≈ −0.14 K", rel(dTdP, -7.28e-8, 0.002) and rel(60 * 9.8 / 3.0e-4, 1.96e6, 0.001) and rel(dTdP * 1.96e6, -0.143, 0.01))
L73 = R * math.log(4.25 / 2.34) / (1 / 293.15 - 1 / 303.15)
check("7.3：L ≈ 4.4e4 J/mol、100 °C の値より約 8 % 大きい", rel(L73, 4.41e4, 0.005) and rel(L73 / 4.07e4 - 1, 0.083, 0.05))

# ── 第8節 ─────────────────────────────────────────────
av, bv, vv, TT = sp.symbols("a b v T", positive=True)
Pw = Rr * TT / (vv - bv) - av / vv**2
crit = sp.solve([sp.diff(Pw, vv), sp.diff(Pw, vv, 2)], [vv, TT], dict=True)
crit = [d for d in crit if d[vv].is_positive][0]
check("8 ステップ2・定理：v_c = 3b、T_c = 8a/(27Rb)、P_c = a/(27b²)", zero(crit[vv] - 3 * bv) and zero(crit[TT] - 8 * av / (27 * Rr * bv)) and zero(Pw.subs(crit) - av / (27 * bv**2)))
vt, Tt = sp.symbols("vt Tt", positive=True)
red = (Pw.subs({vv: 3 * bv * vt, TT: 8 * av / (27 * Rr * bv) * Tt}) / (av / (27 * bv**2)))
check("8.1(1)：P/P_c = 8T̃/(3ṽ−1) − 3/ṽ²", zero(red - (8 * Tt / (3 * vt - 1) - 3 / vt**2)))
check("8.1(3)：P_c v_c/(RT_c) = 3/8", zero((av / (27 * bv**2)) * 3 * bv / (Rr * 8 * av / (27 * Rr * bv)) - sp.Rational(3, 8)))
def vdw(v, t): return 8 * t / (3 * v - 1) - 3 / v**2
def vdwd(v, t): return -24 * t / (3 * v - 1)**2 + 6 / v**3
check("8 図8.1：描きはじめの点で P/P_c ≈ 1.75（1.1・1.0・0.9 T_c）", all(abs(vdw(v, t) - 1.75) < 0.01 for v, t in ((0.735, 1.1), (0.592, 1.0), (0.5204, 0.9))))
check("8 図8.1：0.9 T_c の不安定な部分の両端 0.7186、1.5285 で傾きが0", abs(vdwd(0.7186, 0.9)) < 1e-3 and abs(vdwd(1.5285, 0.9)) < 1e-3)
import scipy.integrate as _si
Aarea = _si.quad(lambda v: 0.647 - vdw(v, 0.9), 0.6034, 1.0905)[0]
Barea = _si.quad(lambda v: vdw(v, 0.9) - 0.647, 1.0905, 2.3488)[0]
check("8 図8.2：P*≈0.647 で両端と中の交点（0.6034、1.0905、2.3488）、面積 A = B", all(abs(vdw(v, 0.9) - 0.647) < 1e-3 for v in (0.6034, 1.0905, 2.3488)) and abs(Aarea - Barea) < 2e-3 * Aarea)
check("8 例題（窒素）：T_c ≈ 126 K、P_c ≈ 3.39e6 Pa、3b ≈ 1.16e-4", rel(8 * 0.137 / (27 * R * 3.87e-5), 126.2, 0.003) and rel(0.137 / (27 * 3.87e-5**2), 3.39e6, 0.003) and rel(3 * 3.87e-5, 1.16e-4, 0.002))
check("8 式を読む：T_inv = 2a/(Rb) = (27/4) T_c", zero((2 * av / (Rr * bv)) / (8 * av / (27 * Rr * bv)) - sp.Rational(27, 4)))
# ジュール-トムソン：一般の G(T,P) で −(∂H/∂P)_T/(∂H/∂T)_P = (T ∂V/∂T − V)/C_P
Tg, Pg = sp.symbols("T P", positive=True)
Gf = sp.Function("G")(Tg, Pg)
Sg = -sp.diff(Gf, Tg); Vg = sp.diff(Gf, Pg); Hg = Gf + Tg * Sg
lhs = -sp.diff(Hg, Pg) / sp.diff(Hg, Tg)
rhs = (Tg * sp.diff(Vg, Tg) - Vg) / sp.diff(Hg, Tg)
check("8 ステップ5：(∂T/∂P)_H = (T(∂V/∂T)_P − V)/C_P", zero(lhs - rhs))
# 8.2 臨界点の近くの展開
tau, om = sp.symbols("tau omega")
expn = sp.expand(sp.series(sp.series(vdw(1 + om, 1 + tau) - 1, tau, 0, 2).removeO(), om, 0, 4).removeO())
check("8.2：π = 4τ − 6τω − (3/2)ω³ + 9τω² + …（ω、ω² の係数は0）", zero(expn.coeff(tau, 1).coeff(om, 0) - 4) and zero(expn.coeff(tau, 1).coeff(om, 1) + 6) and zero(expn.coeff(tau, 0).coeff(om, 3) + sp.Rational(3, 2)) and zero(expn.coeff(tau, 0).coeff(om, 1)) and zero(expn.coeff(tau, 0).coeff(om, 2)))
pin = 4 * tau - 6 * tau * om - sp.Rational(3, 2) * om**3
tneg = sp.Symbol("t", positive=True)  # τ = −t
pin2 = pin.subs(tau, -tneg)
check("8.2(1)：∂π/∂ω > 0 ⇔ |ω| < 2√(|τ|/3)", zero(sp.solve(sp.diff(pin2, om), om)[1] - 2 * sp.sqrt(tneg / 3)) if len(sp.solve(sp.diff(pin2, om), om)) == 2 else False)
roots = sp.solve(sp.Eq(pin2, -4 * tneg), om)
check("8.2(2)：π* = 4τ の交点 ω = 0、±2√|τ|、面積の差は0", set(sp.simplify(r) for r in roots) == {0, 2 * sp.sqrt(tneg), -2 * sp.sqrt(tneg)} and zero(sp.integrate(pin2 + 4 * tneg, (om, -2 * sp.sqrt(tneg), 2 * sp.sqrt(tneg)))))
# 8.3
vlow = Rr * TT / Pg + bv - av / (Rr * TT)
check("8.3(1)：T(∂v/∂T)_P − v = 2a/(RT) − b", zero(TT * sp.diff(vlow, TT) - vlow - (2 * av / (Rr * TT) - bv)))
check("8.3(1)：与えた v は、P(v − b) = RT − a(v − b)/v² で v−b≈v≈RT/P とおいたもの", zero(sp.expand((Rr * TT - av / (Rr * TT / Pg)) / Pg + bv - vlow)))
muJT = (2 * 0.137 / (R * 300) - 3.87e-5) / 29.1
check("8.3(2)：2a/(RT) ≈ 1.10e-4、(∂T/∂P)_H ≈ 2.4e-6 K/Pa、ΔT ≈ −2.4 K", rel(2 * 0.137 / (R * 300), 1.10e-4, 0.005) and rel(muJT, 2.44e-6, 0.005) and rel(-muJT * 1.0e6, -2.44, 0.01))
check("8.3(3)：ヘリウムの T_inv ≈ 35 K、300 K で 2a/(RT) − b < 0", rel(2 * 3.46e-3 / (R * 2.38e-5), 35.0, 0.005) and (2 * 3.46e-3 / (R * 300) - 2.38e-5) < 0)
check("8.1(2)：b ≈ 4.28e-5、a ≈ 0.365", rel(R * 304 / (8 * 7.38e6), 4.28e-5, 0.002) and rel(27 * (4.28e-5)**2 * 7.38e6, 0.365, 0.002))

# ── 入口テスト ─────────────────────────────────────────
xx, yy, ww = sp.symbols("x y w", positive=True)
check("入口1(2)：u = 2x − w で (∂u/∂x)_w = 2", zero(sp.diff((xx + (xx - ww)), xx) - 2))
fx = xx**2 * sp.log(yy)
check("入口1(3)：∂²f/∂x∂y = ∂²f/∂y∂x = 2x/y", zero(sp.diff(fx, xx, yy) - 2 * xx / yy) and zero(sp.diff(fx, yy, xx) - 2 * xx / yy))
rr, th, aa = sp.symbols("r theta a", positive=True)
Jp = sp.Matrix([[sp.diff(rr * sp.cos(th), rr), sp.diff(rr * sp.cos(th), th)], [sp.diff(rr * sp.sin(th), rr), sp.diff(rr * sp.sin(th), th)]]).det()
check("入口2：ヤコビアン r、円の面積 πa²", zero(Jp - rr) and zero(sp.integrate(sp.integrate(rr, (rr, 0, aa)), (th, 0, 2 * sp.pi)) - sp.pi * aa**2))
check("入口3(1)：q1 は正定値、q2 は行列式 −3 で正定値でない（(1,−1) で −2）", sp.Matrix([[2, 1], [1, 1]]).det() == 1 and sp.Matrix([[1, 2], [2, 1]]).det() == -3 and (1 + 4 * (1) * (-1) + 1) == -2)
fl = sp.log(xx) + 2 * sp.log(yy)
check("入口3(2)：f_xx = −1、f_yy = −2、f_xy = 0（点 (1,1)）", sp.diff(fl, xx, 2).subs(xx, 1) == -1 and sp.diff(fl, yy, 2).subs(yy, 1) == -2 and sp.diff(fl, xx, yy) == 0)
pp, ax = sp.symbols("p a_x", positive=True)
gp = pp * pp / (2 * ax) - ax * (pp / (2 * ax))**2
check("入口4：g(p) = p²/(4a)、g'(p) = p/(2a) = x", zero(gp - pp**2 / (4 * ax)) and zero(sp.diff(gp, pp) - pp / (2 * ax)))
check("入口5：Q = RT ln2 ≈ 1.7e3 J、ΔS = R ln2 ≈ 5.8 J/K", rel(R * 300 * math.log(2), 1.73e3, 0.005) and rel(R * math.log(2), 5.76, 0.003))
# ── 到達テスト ─────────────────────────────────────────
Ub, Vb, bb, Tb = sp.symbols("U V b T", positive=True)
Srad = sp.Rational(4, 3) * bb**sp.Rational(1, 4) * Ub**sp.Rational(3, 4) * Vb**sp.Rational(1, 4)
invT = sp.diff(Srad, Ub); PoT = sp.diff(Srad, Vb)
Usol = bb * Vb * Tb**4
check("到達1(1)：U = bVT⁴ のとき 1/T = ∂S/∂U、P = U/(3V)", zero(invT.subs(Ub, Usol) - 1 / Tb) and zero((PoT * Tb).subs(Ub, Usol) - Usol / (3 * Vb)))
Fr = Usol - Tb * Srad.subs(Ub, Usol)
check("到達1(2)：F = −bVT⁴/3、∂F/∂V = −P、∂F/∂T = −S", zero(Fr + bb * Vb * Tb**4 / 3) and zero(sp.diff(Fr, Vb) + bb * Tb**4 / 3) and zero(sp.diff(Fr, Tb) + Srad.subs(Ub, Usol)))
check("到達1(3)：TS − PV = U", zero(Tb * Srad.subs(Ub, Usol) - bb * Tb**4 / 3 * Vb - Usol))
V1r, V2r = sp.symbols("V_1 V_2", positive=True)
check("到達1(4)：−ΔF = (1/3)bT⁴(V2 − V1) = P(V2 − V1)", zero(-(Fr.subs(Vb, V2r) - Fr.subs(Vb, V1r)) - bb * Tb**4 / 3 * (V2r - V1r)))
dT2 = 0.364 / 28.5 * (500 - 1000)
dS2 = 28.5 * math.log((300 + dT2) / 300) + R * math.log((2.0e-3 - 4.27e-5) / (1.0e-3 - 4.27e-5))
check("到達2(2)(3)：ΔT ≈ −6.4 K、ΔS ≈ 5.3 J/K（−0.61 + 5.95）", rel(dT2, -6.386, 0.002) and rel(dS2, 5.33, 0.003) and rel(28.5 * math.log((300 + dT2) / 300), -0.613, 0.01) and rel(R * math.log(1.957 / 0.957), 5.95, 0.003))
Av, Uq, Vq, Tq2 = sp.symbols("A U V T", positive=True)
Sq = Av * (Uq * Vq)**sp.Rational(1, 3)
SUU = sp.diff(Sq, Uq, 2); SVV = sp.diff(Sq, Vq, 2); SUV = sp.diff(Sq, Uq, Vq)
check("到達4(1)：S_UU < 0、行列式 = (A²/27)(UV)^(−4/3)", zero(SUU + 2 * Av / 9 * Uq**sp.Rational(-5, 3) * Vq**sp.Rational(1, 3)) and zero(SUU * SVV - SUV**2 - Av**2 / 27 * (Uq * Vq)**sp.Rational(-4, 3)))
Uq_sol = (Av * Tq2 / 3)**sp.Rational(3, 2) * Vq**sp.Rational(1, 2)
Pq = (Tq2 * sp.diff(Sq, Vq)).subs(Uq, Uq_sol)
check("到達4(2)：1/T = S_U を満たす U、P = (AT/3)^(3/2) V^(−1/2)、κ_T = 2/P", zero(sp.diff(Sq, Uq).subs(Uq, Uq_sol) - 1 / Tq2) and zero(Pq - (Av * Tq2 / 3)**sp.Rational(3, 2) * Vq**sp.Rational(-1, 2)) and zero(-1 / (Vq * sp.diff(Pq, Vq)) - 2 / Pq))
check("到達4(3)：V1 = 1.0e-2、V2 = 3.0e-2、P ≈ 2.5e5 Pa", rel(R * 300 / 1.0e-2, 2.49e5, 0.003))
check("到達5(2)：dμ = v dP で、圧力を下げると μ_気 − μ_液 = (v_気 − v_液)ΔP < 0（気体が現れる）", (3.0e-2 - 1.9e-5) * (-1.0e3) < 0)
RT2_ = R * 273.16**2
check("到達6(2)：RT² ≈ 6.20e5、傾き 50 Pa/K と 44 Pa/K", rel(RT2_, 6.204e5, 0.001) and rel(5.1e4 * 611 / RT2_, 50.2, 0.005) and rel(4.5e4 * 611 / RT2_, 44.3, 0.005))
x6 = 5.1e4 / R * (1 / 263 - 1 / 273.16)
check("到達6(3)：1/263 − 1/273.16 ≈ 1.414e-4、L/R ≈ 6.13e3、指数 ≈ 0.868、P ≈ 2.6e2 Pa", rel(1 / 263 - 1 / 273.16, 1.414e-4, 0.001) and rel(5.1e4 / R, 6.134e3, 0.001) and rel(x6, 0.8675, 0.002) and rel(611 * math.exp(-x6), 256.6, 0.005))
Tc7 = 8 * 0.136 / (27 * R * 3.20e-5); Pc7 = 0.136 / (27 * 3.20e-5**2); vc7 = 3 * 3.20e-5
vl7 = 0.603 * vc7; vg7 = 2.35 * vc7
L7 = R * 0.9 * Tc7 * math.log((vg7 - 3.20e-5) / (vl7 - 3.20e-5))
check("到達7(1)：アルゴン T_c ≈ 151 K、P_c ≈ 4.92e6 Pa、v_c = 9.60e-5", rel(Tc7, 151.5, 0.003) and rel(Pc7, 4.92e6, 0.003) and rel(vc7, 9.60e-5, 1e-9))
check("到達7(1)：T ≈ 136 K、P* ≈ 3.18e6、v_液 ≈ 5.79e-5、v_気 ≈ 2.26e-4", rel(0.9 * Tc7, 136.3, 0.003) and rel(0.647 * Pc7, 3.18e6, 0.003) and rel(vl7, 5.79e-5, 0.003) and rel(vg7, 2.26e-4, 0.003))
check("到達7(3)：v_気 − b ≈ 1.94e-4、v_液 − b ≈ 2.59e-5、L ≈ 2.3e3 J/mol", rel(vg7 - 3.20e-5, 1.94e-4, 0.003) and rel(vl7 - 3.20e-5, 2.59e-5, 0.003) and rel(L7, 2.3e3, 0.02))
Bf = sp.Function("B")(Tg)
Vvir = sp.Symbol("n", positive=True) * (Rr * Tg / Pg + Bf)
check("到達8(2)：T(∂V/∂T)_P − V = n(TB' − B)", zero(Tg * sp.diff(Vvir, Tg) - Vvir - sp.Symbol("n", positive=True) * (Tg * sp.diff(Bf, Tg) - Bf)))
Bvd = bv - av / (Rr * TT)
check("到達8(3)：TB' − B = 2a/(RT) − b、水素の T_inv ≈ 2.2e2 K（224）", zero(TT * sp.diff(Bvd, TT) - Bvd - (2 * av / (Rr * TT) - bv)) and rel(2 * 2.48e-2 / (R * 2.66e-5), 224.3, 0.003))
# 到達3：(∂T/∂V)_S = −T(∂P/∂T)_V/C_V（一般の F(T,V) で）
Ff = sp.Function("F")(Tg, Vb)
S_ = -sp.diff(Ff, Tg); P_ = -sp.diff(Ff, Vb)
lhs3 = -sp.diff(S_, Vb) / sp.diff(S_, Tg)   # (∂T/∂V)_S
CV_ = Tg * sp.diff(S_, Tg)
check("到達3(1)：(∂T/∂V)_S = −T(∂P/∂T)_V/C_V", zero(lhs3 + Tg * sp.diff(P_, Tg) / CV_))

# 審査で足した問い
check("確認問題3.2(3)：ΔS = −R ln2 ≈ −5.8 J/K、出る熱 ≈ 1.7e3 J（300 K）", rel(-R * math.log(2), -5.76, 0.003) and rel(300 * R * math.log(2), 1.73e3, 0.005))
check("確認問題7.1(4)：Δs = L/T ≈ 109 J/(mol·K)、Δu ≈ 3.77e4 J/mol", rel(4.07e4 / 373, 109.1, 0.003) and rel(4.07e4 - 1.013e5 * 3.0e-2, 3.77e4, 0.003))
check("確認問題2.3(3)：Δμ = RT ln(1/2) ≈ −1.73e3 J/mol（300 K）、ΔG = ΔF", rel(R * 300 * math.log(0.5), -1.73e3, 0.005))
print("すべて OK" if ok_all else "NG があります")
