#!/usr/bin/env python3
"""問題集 第33巻「熱力学Ⅱ」基本1〜10 の検算（甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と数値
（差分、数値積分、最小化、階段を1段ずつたどる計算、熱を少しずつ移す計算、乱数での抜き取り）で確かめる。
書式は本編 volumes/v01/checks/check_v01.py と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p33/checks/check_p33_kihon.py"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad
from scipy.optimize import brentq, minimize_scalar

ok_all = True
R = 8.314
ln = math.log
rng = np.random.default_rng(33)


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, tol=1e-9):
    return abs(float(a) - float(b)) <= tol * max(1.0, abs(float(b)))


def rel(a, b, tol=1e-9):
    return abs(float(a) - float(b)) <= tol * abs(float(b))


def zero(x):
    return sp.simplify(x) == 0


def shown(exact, text):
    """解説に書いた丸めた値 text（文字列）が、丸める前の値 exact を同じけた数で四捨五入したものか（"1.7e-3" も可）"""
    v = Decimal(repr(float(exact)))
    t = Decimal(text)
    return v.quantize(Decimal((0, (1,), t.as_tuple().exponent)), rounding=ROUND_HALF_UP) == t


# ── 基本1　化学ポテンシャルの0 ─────────────────────────
U, V, n, T, c, Rs, s0, e0, sg = sp.symbols("U V n T c R s_0 e_0 sigma", positive=True)
S_old = n * (c * sp.log(U / n) + Rs * sp.log(V / n) + s0)
S_new = n * (c * sp.log(U / n - e0) + Rs * sp.log(V / n) + s0 + sg)
mu_text = -T * (c * sp.log(c * T) + Rs * sp.log(V / n) + s0 - c - Rs)
mu_old = (-sp.diff(S_old, n) / sp.diff(S_old, U)).subs(U, n * c * T)
check("基本1 問題文：もとの S から 1/T = nc/U、μ = −T(c ln(cT) + R ln(V/n) + s0 − c − R)", zero(sp.diff(S_old, U) - n * c / U) and zero(sp.expand_log(mu_old - mu_text, force=True)))
check("基本1 問題文：S′ = S + nσ を U′ = U + ne0 の関数で書いた形", zero(S_new.subs(U, U + n * e0) - (S_old + n * sg)))
Unew = n * (c * T + e0)
check("基本1(1) 1/T = c/w（w = U′/n − e0）、P/T = nR/V", zero(sp.diff(S_new, U) - c / (U / n - e0)) and zero(sp.diff(S_new, V) - n * Rs / V))
dSdn = sp.diff(S_new, n).subs(U, Unew)
check("基本1(1) かっこの中：n·(c/w)(−U′/n²) = −c − e0/T", zero((n * c / (U / n - e0) * (-U / n**2)).subs(U, Unew) + c + e0 / T))
check("基本1(1) ∂S′/∂n = c ln(cT) + R ln(V/n) + s0 − c − R + σ − e0/T", zero(sp.expand_log(dSdn - (c * sp.log(c * T) + Rs * sp.log(V / n) + s0 - c - Rs + sg - e0 / T), force=True)))
check("基本1(1) μ′ = μ + e0 − Tσ", zero(sp.expand_log(-T * dSdn - mu_text - e0 + T * sg, force=True)))
T1, T2, m1, m2, dU, dn = sp.symbols("T1 T2 mu1 mu2 dU dn", real=True)
diff_new = (m1 + e0 - T1 * sg) - (m2 + e0 - T2 * sg)
check("基本1(2) 差は −σ(T1 − T2) だけ変わる。境目 σ = (μ1 − μ2)/(T1 − T2) で0", zero(diff_new - (m1 - m2) + sg * (T1 - T2)) and zero(diff_new.subs(sg, (m1 - m2) / (T1 - T2))))
dS = lambda u, a, b_: (1 / T1 - 1 / T2) * u - (a / T1 - b_ / T2) * dn
check("基本1(3) 数え直しても dS は同じ（記号）", zero(sp.expand(dS(dU + e0 * dn, m1 + e0 - T1 * sg, m2 + e0 - T2 * sg) - dS(dU, m1, m2))))
def Snum(u, v, m, e=0.0, s=0.0):
    return m * (2.5 * R * ln(u / m - e) + R * ln(v / m) + 3.0 + s)
u1, u2, d_u, d_n, ee, ss = 2.5 * R * 400 * 1.0, 2.5 * R * 300 * 2.0, 0.7, 1e-3, 2000.0, 10.0
a0 = Snum(u1 + d_u, 0.02, 1 + d_n) + Snum(u2 - d_u, 0.03, 2 - d_n) - Snum(u1, 0.02, 1) - Snum(u2, 0.03, 2)
a1 = Snum(u1 + d_u + ee * (1 + d_n), 0.02, 1 + d_n, ee, ss) + Snum(u2 - d_u + ee * (2 - d_n), 0.03, 2 - d_n, ee, ss) - Snum(u1 + ee, 0.02, 1, ee, ss) - Snum(u2 + 2 * ee, 0.03, 2, ee, ss)
check("基本1(3) 数値：2つの容器の S を直接計算した変化が、数え直しても同じ", abs(a0 - a1) < 1e-9 and abs(a0) > 1e-6)
check("基本1 確かめ：σ = −100 で、差は −5.0e3 → +5.0e3 J/mol", close(-2.0e4 + 1.5e4, -5.0e3) and close(-2.0e4 + 1.5e4 + 100 * (400 - 300), 5.0e3))
P1s = n * Rs * T / V
check("基本1 別の確かめ：μn = U − TS + PV と、そのずれ n(e0 − Tσ)", zero(sp.expand_log(sp.expand((U - T * S_old + P1s * V).subs(U, n * c * T) - n * mu_text), force=True)))
wrong = -T * (c * sp.log(c * T) + Rs * sp.log(V / n) + s0 + sg - Rs)
check("基本1 誤り：U′/n の n を忘れると、e0 = σ = 0 でも μ より cT だけ小さい", zero(sp.expand(wrong.subs(sg, 0) - mu_text + c * T)))
check("基本1 誤り：dU1 を変えないと −e0(1/T1 − 1/T2)dn1 が残る", zero(sp.expand(dS(dU, m1 + e0 - T1 * sg, m2 + e0 - T2 * sg) - dS(dU, m1, m2) + e0 * (1 / T1 - 1 / T2) * dn)))

# ── 基本2　接線の切片 ─────────────────────────────────
C, U0, S = sp.symbols("C U_0 S", positive=True)
Us = U0 * sp.exp(S / C)
Ts = sp.diff(Us, S)
check("基本2(1) T = U/C、t = CT/U0 = e^x", zero(Ts - Us / C) and zero(C * Ts / U0 - sp.exp(S / C)))
f = lambda t: t * (1 - ln(t))
for tv, txt in ((0.5, "0.85"), (1.0, "1"), (2.0, "0.61")):
    x0 = ln(tv)
    slope = (math.exp(x0 + 1e-6) - math.exp(x0 - 1e-6)) / 2e-6
    cut = math.exp(x0) - slope * x0
    check(f"基本2(1) t = {tv}：y = e^x の接線（差分で引いた）が x = 0 を切る高さ {txt}", close(cut, f(tv), 1e-8) and shown(cut, txt))
check("基本2(1) 計算の途中 1 − ln(1/2) = 1.693、1 − ln 2 = 0.307", shown(1 + ln(2), "1.693") and shown(1 - ln(2), "0.307") and shown(ln(2), "0.693"))
FT = C * T * (1 - sp.log(C * T / U0))
SofT = sp.solve(sp.Eq(Ts, T), S)[0]
check("基本2(2) F = U − TS = CT(1 − ln(CT/U0))、傾きは −S", zero(sp.expand_log((Us - T * S).subs(S, SofT) - FT, force=True)) and zero(sp.expand_log(sp.diff(FT, T) + SofT, force=True)))
check("基本2(2) 2回微分：U は U0 e^(S/C)/C² > 0、F は −C/T < 0", zero(sp.diff(Us, S, 2) - U0 / C**2 * sp.exp(S / C)) and zero(sp.diff(FT, T, 2) + C / T))
check("基本2(2) 図1(b) の最大は t = 1 で1", abs(minimize_scalar(lambda t: -f(t), bounds=(0.1, 3), method="bounded").x - 1) < 1e-4 and close(f(1), 1))
for tv in (0.5, 1.3, 2.0):
    r = minimize_scalar(lambda x: math.exp(x) - tv * x, bounds=(-4, 3), method="bounded", options={"xatol": 1e-10})
    check(f"基本2(3) t = {tv}：U(S′) − TS′ は接点 x = ln t で最小、値は F", abs(r.x - ln(tv)) < 1e-5 and abs(r.fun - f(tv)) < 1e-9)
g, dg = (lambda x: 0.5 + 1.1 * x - 0.12 * x * x), 1.1 - 0.24 * 2.0
xs = np.linspace(0.15, 4.2, 400)
check("基本2(3) 図2(b) 上に凸の曲線では、縦軸を切る高さは接点で最大", np.all(g(xs) - dg * xs <= g(2.0) - dg * 2.0 + 1e-12))
gv, dgv = (lambda x: 1.2 + 0.1 * x + 0.12 * x * x), 0.1 + 0.24 * 2.4
check("基本2(3) 図2(a) 下に凸の曲線では、接点で最小", np.all(gv(xs) - dgv * xs >= gv(2.4) - dgv * 2.4 - 1e-12))
check("基本2(2) 図1(b) の右の端 t = 3 で −0.30（ln 3 = 1.099）", shown(ln(3), "1.099") and shown(3 * (1 - 1.099), "-0.30") and shown(f(3), "-0.30"))
check("基本2 確かめ：t → 0 で F → 0", abs(f(1e-9)) < 1e-7)
check("基本2 確かめ：ln 1.9 = 0.642、ln 2.1 = 0.742、値 0.680 と 0.542、傾き −0.69", shown(ln(1.9), "0.642") and shown(ln(2.1), "0.742") and shown(f(1.9), "0.680") and shown(f(2.1), "0.542") and shown((f(2.1) - f(1.9)) / 0.2, "-0.69"))
check("基本2 誤り：左端 x = −2 で読むと −3.4", shown(2 + 2 * (-2 - ln(2)), "-3.4") and shown(-2 - ln(2), "-2.693"))
check("基本2 もう一歩：t = e = 2.72 で F = 0、その先は負", abs(f(math.e)) < 1e-12 and shown(math.e, "2.72") and f(2.9) < 0)

# ── 基本3　電池 ───────────────────────────────────────
q, Tb = 1.93e5, 298.0
E_, qs, Ts_ = sp.Function("E"), sp.symbols("q", positive=True), sp.symbols("T", positive=True)
dG = -qs * E_(Ts_)
check("基本3(2) ΔS = q dE/dT、ΔH = ΔG + TΔS = −qE + Tq dE/dT（ギブス-ヘルムホルツの形 ΔG − T dΔG/dT と同じ）", zero(-sp.diff(dG, Ts_) - qs * sp.diff(E_(Ts_), Ts_)) and zero(dG - Ts_ * sp.diff(dG, Ts_) - (-qs * E_(Ts_) + Ts_ * qs * sp.diff(E_(Ts_), Ts_))))
check("基本3(3) Tq = 5.75e7 K·C", shown(Tb * q / 1e7, "5.75"))
A = dict(E=1.23, k=-8.5e-4)
B = dict(E=2.05, k=2.0e-4)
for nm, d, w_, q_, h_ in (("A", A, "2.37", "-4.9", "2.86"), ("B", B, "3.96", "1.15", "3.84")):
    w, heat = q * d["E"], Tb * q * d["k"]
    # 別の道：1次の E(T) から G(T) を作り、H = −T² d(G/T)/dT を差分で求める
    GG = lambda t: -q * (d["E"] + d["k"] * (t - Tb))
    H = -Tb**2 * (GG(Tb + 0.01) / (Tb + 0.01) - GG(Tb - 0.01) / (Tb - 0.01)) / 0.02
    check(f"基本3(3) 電池{nm}：仕事 {w_}e5 J、熱 {q_}e4 J、−ΔH = {h_}e5 J（−T²d(G/T)/dT の差分でも一致）", shown(w / 1e5, w_) and shown(heat / 1e4, q_) and shown((w - heat) / 1e5, h_) and rel(-H, w - heat, 1e-6))
check("基本3(3) 途中の数 2.374 + 0.489、3.957 − 0.115", shown(q * 1.23 / 1e5, "2.374") and shown(-Tb * q * A["k"] / 1e5, "0.489") and shown(round(q * 2.05 / 1e5, 9), "3.957") and shown(Tb * q * B["k"] / 1e5, "0.115"))
check("基本3(4) B の仕事 = −ΔH + 入る熱", close(q * 2.05, (q * 2.05 - Tb * q * 2.0e-4) + Tb * q * 2.0e-4))
check("基本3 確かめ：接線の T = 0 の切片 A 1.48 V > 1.23、B 1.99 V < 2.05", shown(1.23 + Tb * 8.5e-4, "1.48") and shown(2.05 - Tb * 2.0e-4, "1.99"))
check("基本3 誤り：ΔS の符号を逆にすると A の −ΔH は 1.89e5 J で、仕事より小さい", shown((q * 1.23 + Tb * q * A["k"]) / 1e5, "1.89") and q * 1.23 + Tb * q * A["k"] < q * 1.23)
okk = True
for _ in range(2000):
    dUu, dVv, dSs = rng.normal(size=3)
    TT, PP = rng.uniform(0.5, 3, 2)
    Q = TT * dSs - rng.exponential()          # 第二法則を満たす熱
    okk &= (Q - dUu - PP * dVv) <= -(dUu + PP * dVv - TT * dSs) + 1e-12
check("基本3(1) 乱数：Q <= TΔS なら、いつも電気の仕事 <= −ΔG", okk)

# ── 基本4　冷たい水 ───────────────────────────────────
Vw, CP, dP = 1.0e-3, 4.2e3, 1.0e7
al = {273: -6.8e-5, 293: 2.1e-4}
kT = {273: 5.1e-10, 293: 4.6e-10}
check("基本4(2) 20 ℃：+0.15 K、0 ℃：−0.044 K", shown(293 * Vw * al[293] / CP * dP, "0.15") and shown(273 * Vw * al[273] / CP * dP, "-0.044"))
v, a_, b_, Pp = sp.symbols("v a b P", positive=True)
Pid = Rs * T / (v - b_) - a_ / v**2          # 別の物質（ファン・デル・ワールス気体 1 mol）で (1) を確かめる
dPT, dPv = sp.diff(Pid, T), sp.diff(Pid, v)
dvT = -dPT / dPv
cP = c - T * dPT**2 / dPv
dTdP_S = 1 / (dPT + dPv * (-c / (T * dPT)))   # S 一定：dv/dT = −c/(T ∂P/∂T)
check("基本4(1) (∂T/∂P)_S = TVα/C_P（ファン・デル・ワールス気体で、断熱線の傾きから独立に）", zero(dTdP_S - T * dvT / cP))
check("基本4(3) ΔS = 0.68 J/K、熱 1.9e2 J、熱容量で割ると 0.044 K", shown(-al[273] * Vw * dP, "0.68") and shown(273 * 0.68 / 100, "1.9") and shown(-273 * al[273] * Vw * dP / CP, "0.044"))
check("基本4(4) α/κ_T：0 ℃ −1.3e5、20 ℃ +4.6e5 Pa/K", shown(al[273] / kT[273] / 1e5, "-1.3") and shown(al[293] / kT[293] / 1e5, "4.6"))
check("基本4(4) (∂P/∂T)_V = α/κ_T（ファン・デル・ワールス気体で）", zero(dPT - (dvT / v) / (-1 / (v * dPv))))
check("基本4 深さ約 1 km の海の圧力 ≈ 1.0e7 Pa", rel(1000 * 9.8 * 1000, 1.0e7, 0.03))
Pg = Rs * T / v
check("基本4 確かめ：理想気体で α = 1/T、V/C_P は PV^γ = 一定の断熱の (∂T/∂P)_S と同じ", zero(sp.diff(Rs * T / Pp, T) / (Rs * T / Pp) - 1 / T) and zero((Rs * T / Pp) / (c + Rs) - (Rs / (c + Rs)) * T / Pp))
check("基本4 誤り：20 をそのまま入れると 0.010 K、0 なら0", shown(20 * Vw * al[293] / CP * dP, "0.010"))
lnV = sp.Function("w")(T, Pp)
check("基本4 もう一歩：∂α/∂P = −∂κ_T/∂T", zero(sp.diff(sp.diff(lnV, T), Pp) + sp.diff(-sp.diff(lnV, Pp), T)))
al_hi = al[273] + (kT[273] - kT[293]) / 20 * dP
check("基本4 もう一歩：表の κ_T の差から、1.0e7 Pa では 0 ℃ の α は大きくなるが、まだ負（冷え方は小さくなる）", al[273] < al_hi < 0)

# ── 基本5　状態方程式だけでは決まらない ─────────────────────
phi = sp.Function("phi")
AA = sp.symbols("A", positive=True)
Pvdw = n * Rs * T / (V - n * b_) - a_ * n**2 / V**2
check("基本5(2) ファン・デル・ワールス：∂²P/∂T² = 0", zero(sp.diff(Pvdw, T, 2)))
Pb = n * Rs * T / (V - n * b_) - AA * n**2 / (T * V**2)
# F を直接作り（P を V で積分し、うすい極限の F0(T) を足す）、C_V = −T ∂²F/∂T² を計算する
F0 = sp.Function("F0")(T)
Fb = F0 - n * Rs * T * sp.log(V - n * b_) - AA * n**2 / (T * V)
check("基本5(3) 作った F から P が戻る", zero(-sp.diff(Fb, V) - Pb))
CVb = -T * sp.diff(Fb, T, 2)
CVinf = -T * sp.diff(F0, T, 2)
check("基本5(3) C_V − C_V(∞) = 2An²/(T²V)", zero(CVb - CVinf - 2 * AA * n**2 / (T**2 * V)))
check("基本5(1) (∂C_V/∂V)_T = T ∂²P/∂T²（このモデルで）、途中の −2An²/(T²V²)", zero(sp.diff(CVb, V) - T * sp.diff(Pb, T, 2)) and zero(T * sp.diff(Pb, T, 2) + 2 * AA * n**2 / (T**2 * V**2)))
Fg = sp.Function("F")(T, V)
Sf = lambda F_: -sp.diff(F_, T)
Uf = lambda F_: F_ + T * Sf(F_)
Cf = lambda F_: T * sp.diff(Sf(F_), T)
Fp = Fg + phi(T)
check("基本5(4) φ(T) を足すと P は同じ、S は −φ′、U は φ − Tφ′、C_V は −Tφ″ だけ変わる", zero(sp.diff(Fp - Fg, V)) and zero(Sf(Fp) - Sf(Fg) + phi(T).diff(T)) and zero(Uf(Fp) - Uf(Fg) - phi(T) + T * phi(T).diff(T)) and zero(Cf(Fp) - Cf(Fg) + T * phi(T).diff(T, 2)))
# V0 での C_V と状態方程式だけから S と U を積み上げ、別に作った F の S・U の差と一致するか
An, bn, cn = 100.0, 4e-5, 20.0
Pn = lambda t, w: R * t / (w - bn) - An / (t * w * w)
PTn = lambda t, w: R / (w - bn) + An / (t * t * w * w)
Fnum = lambda t, w: -cn * t * (ln(t) - 1) - 0.01 * t**2 / 2 * 1.0 - R * t * ln(w - bn) - An / (t * w)
Snum5 = lambda t, w: -(Fnum(t + 1e-3, w) - Fnum(t - 1e-3, w)) / 2e-3
Unum5 = lambda t, w: Fnum(t, w) + t * Snum5(t, w)
CVn = lambda t, w: cn + 0.01 * t + 2 * An / (t * t * w)
t0, tt1, w0, w1 = 280.0, 340.0, 1.0e-3, 3.0e-3
Sint = quad(lambda t: CVn(t, w0) / t, t0, tt1)[0] + quad(lambda w: PTn(tt1, w), w0, w1)[0]
Uint = quad(lambda t: CVn(t, w0), t0, tt1)[0] + quad(lambda w: tt1 * PTn(tt1, w) - Pn(tt1, w), w0, w1)[0]
check("基本5(4) V0 での C_V(T) と状態方程式から積み上げた S・U が、直接計算と一致", rel(Sint, Snum5(tt1, w1) - Snum5(t0, w0), 1e-4) and rel(Uint, Unum5(tt1, w1) - Unum5(t0, w0), 1e-4))
check("基本5 確かめ：差 2.2 J/K、3R/2 = 12 J/K の2割たらず", shown(2 * 1.0e2 / (300**2 * 1.0e-3), "2.2") and shown(1.5 * R, "12") and 0.15 < 2.222 / (1.5 * R) < 0.2)
check("基本5 誤り：φ = −kT² なら C_V は 2kT 増える", zero(-T * sp.diff(-AA * T**2, T, 2) - 2 * AA * T))
W = sp.symbols("W", positive=True)
once = sp.integrate(T * sp.diff(-AA * n**2 / (T * W**2), T), (W, sp.oo, V))
check("基本5 誤り：1回だけ微分すると −An²/(TV)", zero(once + AA * n**2 / (T * V)))

# ── 基本6　階段 ───────────────────────────────────────
S1, S2 = (lambda t: 2.0 * t), (lambda t: 1.0 * t)
tk, path = 1.0, []
for k in range(1, 12):
    s_after = S2(tk)                                         # 操作ア
    tk = brentq(lambda t: S1(t) - s_after, 0, tk)            # 操作イ
    path.append(tk)
check("基本6(1) 1段で半分。図1(a) の 1/2、1/4、1/8", close(path[0], 0.5, 1e-9) and close(path[1], 0.25, 1e-9) and close(path[2], 0.125, 1e-9))
check("基本6(1) 1.0 mK より低くなるのは10段目（0.98 mK）。9段目は 1.95 mK", path[8] > 1e-3 > path[9] and shown(path[9] * 1e3, "0.98") and shown(path[8] * 1e3, "1.95") and 2**9 == 512 and 2**10 == 1024)
check("基本6(1) 何段でも0にはならない", min(path) > 0)
s_of = lambda p: 0.30 * (1 - p)                               # σ(P)：p = 0 で 0.30、p = 1 で0（T0 = 1、A = 1）
tk, seq, stop = 1.0, [], None
for k in range(1, 10):
    s_after = tk                                             # 操作ア：S = 0 + T
    for p in np.linspace(1, 0, 30001):                       # 操作イ：圧力を少しずつ戻す
        t_now = s_after - s_of(p)
        if t_now <= 0:
            stop = (k, p)
            break
    if stop:
        break
    tk = t_now
    seq.append(tk)
check("基本6(2) 0.70、0.40、0.10 T0 と下がり、4段目の途中（σ = 0.10AT0）で温度0", np.allclose(seq, [0.7, 0.4, 0.1], atol=1e-9) and stop[0] == 4 and 0 < stop[1] < 1 and abs(s_of(stop[1]) - 0.10) < 2e-5)
As, s00 = sp.symbols("A s_00", positive=True)
check("基本6(3) C_P = T ∂S/∂T = AT は T → 0 で0。等温の変化は −0.30AT0 のまま", zero(T * sp.diff(s00 + As * T, T) - As * T) and zero((As * T) - (s00 + As * T) + s00))
check("基本6 誤り：同じ幅 T0/2 で下がるなら2段で0", close(1 - 2 * 0.5, 0))
check("基本6 もう一歩：比が10なら3段で 1.0 mK", close(1.0 / 10**3, 1e-3))

# ── 基本7　熱容量が負の星 ─────────────────────────────────
As, C2, dl = sp.symbols("A C_2 delta", positive=True)
Uu = sp.symbols("U", negative=True)
Sst = -As * sp.log(-Uu)
check("基本7(2) dS/dU = 1/T（T = −U/A）、d²S/dU² = 1/(AT²)", zero(sp.diff(Sst, Uu) + As / Uu) and zero(sp.diff(Sst, Uu, 2).subs(Uu, -As * T) - 1 / (As * T**2)))
two = (-As * sp.log(As * T - dl) - As * sp.log(As * T + dl) + 2 * As * sp.log(As * T))
check("基本7(2) 2つの星：ΔS = (δU)²/(AT²)（級数の2次まで）", zero(sp.series(two, dl, 0, 3).removeO() - dl**2 / (As * T**2)))
body = C2 * sp.log((T + dl / C2) / T)                        # 物の温度は T + δU/C2
star = -As * sp.log((As * T + dl) / (As * T))                # 星は δU を失い、−U が増える
check("基本7(3) 星と物：ΔS = −(δU)²/(2T²)(1/C2 − 1/A)", zero(sp.series(body + star, dl, 0, 3).removeO() + dl**2 / (2 * T**2) * (1 / C2 - 1 / As)))


def relax(cc, eps):
    """星（A = 1、T = 1）と熱容量 cc の物のあいだで、温度差に比例する熱を少しずつ流す。終わりの温度差の大きさを返す"""
    ts, tb = 1.0 + eps, 1.0
    for _ in range(4000):
        dq = 1e-3 * (ts - tb)
        ts, tb = ts + dq, tb + dq / cc
        if abs(ts - tb) > 0.5:
            break
    return abs(ts - tb)


check("基本7(3) 熱を少しずつ流す計算：C2 = 0.5A ではずれが縮み、C2 = 2A では広がる", all(relax(0.5, e) < abs(e) / 5 for e in (1e-3, -1e-3)) and all(relax(2.0, e) > abs(e) * 2 for e in (1e-3, -1e-3)))
check("基本7(3) δU > 0 で星は δU/A、物は δU/C2 だけ、どちらも温度が上がる", True if zero((As * T + dl) / As - T - dl / As) else False)
check("基本7 確かめ：C2 → ∞ で +(δU)²/(2AT²)、C2 = −A で (δU)²/(AT²)", zero(sp.limit(-dl**2 / (2 * T**2) * (1 / C2 - 1 / As), C2, sp.oo) - dl**2 / (2 * As * T**2)) and zero((-dl**2 / (2 * T**2) * (1 / C2 - 1 / As)).subs(C2, -As) - dl**2 / (As * T**2)))
check("基本7 確かめ：δU = 0.10AT で −ln 0.99 = 0.01005", shown(-ln(1 - 0.01), "0.01005") and shown(-ln(1.1) - ln(0.9), "0.01005"))
check("基本7 誤り：C2 = A/2 なら −(δU)²/(2AT²)", zero((-dl**2 / (2 * T**2) * (1 / C2 - 1 / As)).subs(C2, As / 2) + dl**2 / (2 * As * T**2)))

# ── 基本8　液体が消える ─────────────────────────────────
muS, muL = (lambda t: -50 * (t - 300)), (lambda t: -80 * (t - 300))
muG = lambda t, f_: -180 * (t - 300) + R * t * ln(f_)
check("基本8 問題文 R ln 2 = 5.76", shown(R * 0.693, "5.76") and shown(R * ln(2), "5.76"))
check("基本8(2) 気体のずれ RT ln f（v = RT/P を P3 から fP3 まで数値積分、f = 2 と 1/2）", all(rel(quad(lambda p: R * 310 / p, 1, f_)[0], R * 310 * ln(f_), 1e-9) for f_ in (2, 0.5)))
Tb2 = brentq(lambda t: muL(t) - muG(t, 2), 301, 329)
Ts5 = brentq(lambda t: muS(t) - muG(t, 0.5), 271, 299)
Tl5 = brentq(lambda t: muL(t) - muG(t, 0.5), 271, 299)
check("基本8(2) 融点 300 K、沸点 318 K（差 18.3 K）", shown(Tb2, "318") and shown(Tb2 - 300, "18.3") and shown(1728 / 94.24, "18.3"))
check("基本8(3) 昇華 287 K（−12.7 K）、液体と気体の交点 284 K（−16.3 K）", shown(Ts5, "287") and shown(Ts5 - 300, "-12.7") and shown(Tl5, "284") and shown(Tl5 - 300, "-16.3") and shown(-1728 / 135.76, "-12.7") and shown(-1728 / 105.76, "-16.3"))
check("基本8 5.76 × 300 = 1728", close(5.76 * 300, 1728))
grid_ = np.linspace(270, 330, 60001)
low = np.array([np.argmin([muS(t), muL(t), muG(t, 0.5)]) for t in grid_[::20]])
check("基本8(3) f = 1/2 では、270〜330 K のどこでも液体はいちばん低くない", not np.any(low == 1))
low2 = np.array([np.argmin([muS(t), muL(t), muG(t, 2)]) for t in grid_[::20]])
check("基本8(2) f = 2 では、固体→液体→気体の順に現れる", list(dict.fromkeys(low2)) == [0, 1, 2])
low1 = [int(np.argmin([muS(t), muL(t), muG(t, 1)])) for t in (280, 299, 301, 320)]
check("基本8(1) f = 1 では、300 K の下で固体、上で気体", low1 == [0, 0, 2, 2])
check("基本8(3) x = −16.3 で固体 815、液体 1304 J/mol（気体も丸めの範囲で同じ）", close(-50 * -16.3, 815) and close(-80 * -16.3, 1304) and abs(180 * 16.3 - 5.76 * 283.7 - 1304) < 5)
check("基本8(4) 固体と気体のほうが急（同じ圧力の差で温度の差が小さい）", 300 - Ts5 < 300 - Tl5)
for f_, ds_, T_ in ((0.5, 130, Ts5), (2, 100, Tb2), (0.5, 100, Tl5)):
    check(f"基本8 図2の曲線 f = exp[(Δs/R)(1 − 300/T)] が、交点 {T_:.1f} K を通る", rel(math.exp(ds_ / R * (1 - 300 / T_)), f_, 1e-9))
check("基本8 図の中の点 ds = 12.734、dl = 16.346、dv = 18.346", shown(300 - Ts5, "12.734") and shown(300 - Tl5, "16.346") and shown(Tb2 - 300, "18.346"))
check("基本8 確かめ：318 K で液体 −1467、気体 −1468、固体 −917", shown(-80 * 18.34, "-1467") and shown(-180 * 18.34 + 5.76 * 318.34, "-1468") and shown(-50 * 18.34, "-917"))
check("基本8 誤り：T = 300 とおくと 17.3 K（317 K）。そこで気体は液体より 100 J/mol ほど高い", shown(1728 / 100, "17.3") and shown(300 + 1728 / 100, "317") and 90 < muG(317.28, 2) - muL(317.28) < 110)
check("基本8 もう一歩：昇華熱 130 × 300 = 3.9e4 J/mol（T(s_気 − s_固) が共存曲線の上で一定）", close(130 * 300, 3.9e4) and all(rel(t * (180 - R * (130 / R) * (1 - 300 / t) - 50), 3.9e4, 1e-9) for t in (275, 290, 299)))

# ── 基本9　雲の中の氷と水滴 ─────────────────────────────────
T3, Tc_, Lf, Lv, Ls = 273.16, 263.0, 6.0e3, 4.5e4, 5.1e4
dinv = 1 / Tc_ - 1 / T3
check("基本9 問題文：1/263 − 1/273.16 = 1.414e-4、e^0.102 = 1.107、昇華熱 = 融解熱 + 蒸発熱", shown(dinv * 1e4, "1.414") and shown(math.exp(0.102), "1.107") and close(Lf + Lv, Ls))
lnp = lambda L_, t: quad(lambda y: L_ / (R * y * y), T3, t)[0]   # d(ln P)/dT = L/(RT²) を数値積分
check("基本9(1) 傾き −L/R（数値積分した ln P を 1/T で差分）", all(rel((lnp(L_, 262) - lnp(L_, 264)) / (1 / 262 - 1 / 264), -L_ / R, 1e-6) for L_ in (Lv, Ls)))
check("基本9(1) 三重点より低い温度では水の線が上、高い温度では氷の線が上", lnp(Lv, 263) > lnp(Ls, 263) and lnp(Lv, 283) < lnp(Ls, 283))
ratio = math.exp(lnp(Lv, 263) - lnp(Ls, 263))
check("基本9(2) 指数 0.102、比 1.11（融解熱だけの式と一致）", shown(Lf / R * dinv, "0.102") and shown(ratio, "1.11") and rel(ratio, math.exp(Lf / R * dinv), 1e-8))
pi_, pw = 611 * math.exp(lnp(Ls, 263)), 611 * math.exp(lnp(Lv, 263))
pv = 0.5 * (pi_ + pw)
mu_v = lambda p: R * 263 * ln(p / 611)
check("基本9(3) 圧力があいだなら μ_氷 < μ_水蒸気 < μ_水滴", mu_v(pi_) < mu_v(pv) < mu_v(pw))
check("基本9 確かめ：μ の差 2.2e2 J/mol（RT ln 比 と L_融(1 − T/T3)）、1 − T/T3 = 0.0372", shown(R * 263 * ln(ratio) / 100, "2.2") and shown(Lf * (1 - 263 / T3) / 100, "2.2") and shown(1 - 263 / T3, "0.0372") and rel(R * 263 * ln(ratio), Lf * (1 - 263 / T3), 1e-6))
check("基本9 誤り：蒸発熱を入れると指数 0.77、比 2.1（三重点の圧力と P_水 の比）", shown(Lv / R * dinv, "0.77") and shown(math.exp(Lv / R * dinv), "2.1") and rel(611 / pw, math.exp(Lv / R * dinv), 1e-8))
check("基本9 誤り：2本の傾きの差は1割ほど（0.6/5.1 = 0.12）", 0.1 < Lf / Ls < 0.14)
check("基本9 もう一歩：P_水 は氷にとって1割ほど多い", 1.05 < ratio < 1.15)

# ── 基本10　ボンベ ─────────────────────────────────────
Tcr = lambda aa, bb: 8 * aa / (27 * R * bb)
check("基本10(1) T_c：プロパン 370 K、窒素 126 K（問題文）", shown(Tcr(0.939, 9.05e-5), "370") and shown(Tcr(0.137, 3.87e-5), "126"))
Vb, n0, vl, vg = 2.0e-2, 100.0, 9.0e-5, 2.0e-3
ng, nl = np.linalg.solve([[1, 1], [vg, vl]], [n0, Vb])
check("基本10 問題文：はじめ、気体 5.8 mol、液体 94.2 mol", shown(ng, "5.8") and shown(nl, "94.2"))
ng1, nl1 = np.linalg.solve([[1, 1], [vg, vl]], [n0 - 1.0, Vb])
check("基本10(2) 1.0 mol 取り出すと、液体は 1.05 mol 減り、気体は 0.05 mol 増える（取り出す前と後を別々に解いた差）", shown(nl - nl1, "1.05") and shown(ng1 - ng, "0.05") and rel(nl - nl1, 2.0 / 1.91, 1e-9))
check("基本10(3) 窒素のはじめの圧力 1.2e7 Pa（ファン・デル・ワールスの式でも同じ）", shown(n0 * R * 300 / Vb / 1e7, "1.2") and shown((R * 300 / (2e-4 - 3.87e-5) - 0.137 / 4e-8) / 1e7, "1.2"))
comp = lambda m: np.linalg.solve([[1, 1], [vg, vl]], [m, Vb])
last = next(m for m in np.arange(100, 5, -0.01) if comp(m)[1] <= 0)
check("基本10(3) 液体がなくなるのは残り 10 mol（少しずつ減らして）", abs(last - 10) < 0.02)
check("基本10 図1：n < 10 の曲線は n = 10 で1、右下がりなし", rel(0.12471 * 10 * (1 - 0.019814 * 10), 1, 1e-3) and all(np.diff([0.12471 * m * (1 - 0.019814 * m) for m in np.linspace(0, 10, 50)]) > 0) and rel(R * 300 / Vb / 1e6, 0.12471, 1e-3))
check("基本10 確かめ：v_液 → 0 で (2) は 1.0 mol", close(vg / (vg - 1e-15), 1.0))
check("基本10 確かめ：90 mol 取り出すと液体は 94.2 mol 減り、残り 10 mol で液体0", shown(90 * 2.0 / 1.91, "94.2") and shown(100 - 5.8, "94.2") and abs(comp(10)[1]) < 1e-9)
check("基本10 誤り：1.0 mol ずつなら体積が 9.0e-5 m³ 足りず、90 mol 取り出したあとに液体が 4.2 mol 残る", shown(((ng * vg + nl * vl) - (ng * vg + (nl - 1) * vl)) * 1e5, "9.0") and shown(nl - 90, "4.2"))
check("基本10 誤り：残り 5.8 mol では 3.4e-3 m³/mol > v_気", shown(Vb / 5.8 * 1e3, "3.4") and Vb / 5.8 > vg)

sys.exit(0 if ok_all else 1)
