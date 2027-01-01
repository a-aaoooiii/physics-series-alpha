#!/usr/bin/env python3
"""第35巻「統計力学Ⅰ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v35/checks/check_v35.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math
from math import comb, exp, log, sqrt, pi

import numpy as np
import sympy as sp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(val, ref, tol):
    return abs(val - ref) <= tol * abs(ref)


def zero(expr):
    return sp.simplify(expr) == 0


x = sp.symbols("x", positive=True)

# ── 第1節 ────────────────────────────────────────────
check("1 ステップ2：N = 4 で W = 1, 4, 6, 4, 1、合計 16", [comb(4, n) for n in range(5)] == [1, 4, 6, 4, 1] and sum(comb(4, n) for n in range(5)) == 16)
check("1 式を読む：C(100, 50) ≈ 1.0×10^29", rel(comb(100, 50), 1.0e29, 0.01))
s_ = -x * sp.log(x) - (1 - x) * sp.log(1 - x)
check("1 ステップ3：s'(x) = ln((1−x)/x)、s'' = −1/x − 1/(1−x)、s(1/2) = ln 2、s''(1/2) = −4",
      zero(sp.diff(s_, x) - sp.log((1 - x) / x)) and zero(sp.diff(s_, x, 2) + 1 / x + 1 / (1 - x))
      and zero(s_.subs(x, sp.Rational(1, 2)) - sp.log(2)) and zero(sp.diff(s_, x, 2).subs(x, sp.Rational(1, 2)) + 4))
check("1 式を読む：ln C(100,50) = 66.8、100 ln 2 = 69.3、差 2.5 = (1/2) ln(πN/2)",
      abs(log(comb(100, 50)) - 66.8) < 0.05 and abs(100 * log(2) - 69.3) < 0.05 and abs(0.5 * log(pi * 100 / 2) - (100 * log(2) - log(comb(100, 50)))) < 0.01)
check("1 式を読む：W(40)/W(50) ≈ e^(−2) ≈ 0.14、正確 0.136", abs(exp(-2) - 0.135) < 0.001 and abs(comb(100, 40) / comb(100, 50) - 0.136) < 0.0005)
N1 = 2.5e19
check("1 例題：σ = √N/2 ≈ 2.5×10^9、σ/N ≈ 1×10^(−10)、ずれ 1.25×10^13、指数 1.25×10^7、0 が約 540 万個",
      rel(sqrt(N1) / 2, 2.5e9, 0.01) and rel(1 / (2 * sqrt(N1)), 1e-10, 0.01) and rel(1e-6 * N1 / 2, 1.25e13, 1e-9)
      and rel(2 * (1.25e13) ** 2 / N1, 1.25e7, 1e-9) and abs(1.25e7 / log(10) - 5.43e6) < 0.01e6)
check("1.1：W = 1, 6, 15, 20, 15, 6, 1、合計 64、W(3)/64 ≈ 0.31", [comb(6, n) for n in range(7)] == [1, 6, 15, 20, 15, 6, 1] and abs(20 / 64 - 0.3125) < 1e-12)
s04 = -0.4 * log(0.4) - 0.6 * log(0.6)
check("1.2：s(0.4) ≈ 0.673、N s = 673、N ln 2 = 693、e^(−20) ≈ 2×10^(−9)、正確 1.8×10^(−9)",
      abs(s04 - 0.673) < 0.0005 and abs(1000 * log(2) - 693.1) < 0.05 and abs(exp(-20) - 2.06e-9) < 0.01e-9 and abs(comb(1000, 400) / comb(1000, 500) - 1.84e-9) < 0.01e-9)
check("1.3：多項係数 6!/(2!2!2!) = 90、3^6 = 729", math.factorial(6) // 8 == 90 and 3**6 == 729 and comb(6, 2) * comb(4, 2) == 90)

# ── 第2節 ────────────────────────────────────────────
check("2 例題：2^(−100) ≈ 7.9×10^(−31)、4×10^29 回で期待値 ≈ 0.3、2^(−2.5×10^19) = 10^(−7.5×10^18)",
      rel(2.0**-100, 7.9e-31, 0.01) and abs(4e29 * 7.9e-31 - 0.3) < 0.02 and abs(2.5e19 * log(2) / log(10) - 7.5e18) < 0.05e18)
def share(N, q, k): return comb(q - k + N - 2, N - 2) / comb(q + N - 1, N - 1)
check("2 例題：N = 3、q = 3 で W = 10、P1 = 4/10, 3/10, 2/10, 1/10", comb(5, 2) == 10 and [round(share(3, 3, k) * 10) for k in range(4)] == [4, 3, 2, 1])
check("2 図2.1：N = 30、q = 30 で P1(0) = 29/59 ≈ 0.49、確率は k とともに減り、和は1",
      abs(share(30, 30, 0) - 29 / 59) < 1e-12 and all(share(30, 30, k) > share(30, 30, k + 1) for k in range(30)) and abs(sum(share(30, 30, k) for k in range(31)) - 1) < 1e-12)
E_, m_, w_, X_ = sp.symbols("E m omega x", positive=True)
A_ = sp.sqrt(2 * E_ / (m_ * w_**2))
check("2 ステップ5：楕円の面積 π A √(2mE) = 2πE/ω、P(x) = ω/(π|v|) = 1/(π√(A²−x²))、積分は1",
      zero(sp.pi * A_ * sp.sqrt(2 * m_ * E_) - 2 * sp.pi * E_ / w_)
      and zero(w_ / (sp.pi * w_ * sp.sqrt(A_**2 - X_**2)) - 1 / (sp.pi * sp.sqrt(A_**2 - X_**2)))
      and zero(sp.integrate(1 / (sp.pi * sp.sqrt(1 - X_**2)), (X_, -1, 1)) - 1))
pp_ = sp.symbols("p", positive=True)
check("2 ステップ5：p dp/m = δE から δp = m δE/|p|（E = p²/2m + mω²x²/2 を p で微分）", zero(sp.diff(pp_**2 / (2 * m_) + m_ * w_**2 * X_**2 / 2, pp_) - pp_ / m_))
check("2.1：1/1024、252/1024 ≈ 0.246、672/1024 ≈ 0.656", comb(10, 5) == 252 and comb(10, 4) == 210 and abs(252 / 1024 - 0.246) < 0.0005 and abs(672 / 1024 - 0.656) < 0.0005)
check("2.2：W = 10、P1 = 0.6, 0.3, 0.1、期待値 0.5 = q/N", comb(5, 3) == 10 and [round(share(4, 2, k), 10) for k in range(3)] == [0.6, 0.3, 0.1] and abs(sum(k * share(4, 2, k) for k in range(3)) - 0.5) < 1e-12)
check("2.3：(2/π) arcsin(1/2) = 1/3、時間の割合 (2π/3)/(2π) = 1/3", zero(2 / sp.pi * sp.asin(sp.Rational(1, 2)) - sp.Rational(1, 3)) and abs((pi / 6 + pi / 3 + pi / 6) / (2 * pi) - 1 / 3) < 1e-12)

# ── 第3節 ────────────────────────────────────────────
h = 6.63e-34
pa = sqrt(2 * 6.6e-26 * 2.0e-21)
check("3 例題：√(2mE) ≈ 1.6×10^(−23)、Ω = 2L√(2mE)/h ≈ 4.9×10^8", abs(pa - 1.62e-23) < 0.01e-23 and rel(2 * 1.0e-2 * pa / h, 4.9e8, 0.01))
check("3 式を読む：1.01^(3N/2)（N = 10^20）≈ 10^(6.5×10^17)、ln 10^20 ≈ 46", abs(1.5e20 * math.log10(1.01) - 6.5e17) < 0.05e17 and abs(20 * log(10) - 46) < 0.1)
Ee, q1, q2, p1, p2, mm, ww, lam = sp.symbols("E q1 q2 p1 p2 m omega lambda", positive=True)
H2 = p1**2 / (2 * mm) + mm * ww**2 * q1**2 / 2
H22 = H2 + p2**2 / (2 * mm) + mm * ww**2 * q2**2 / 2
check("3 ステップ4：座標をすべて √λ 倍するとエネルギーは λ 倍（1自由度でも2自由度でも）",
      zero(H2.subs({p1: sp.sqrt(lam) * p1, q1: sp.sqrt(lam) * q1}) - lam * H2)
      and zero(H22.subs({p1: sp.sqrt(lam) * p1, q1: sp.sqrt(lam) * q1, p2: sp.sqrt(lam) * p2, q2: sp.sqrt(lam) * q2}, simultaneous=True) - lam * H22))
k_ = sp.symbols("k", positive=True)
check("3.2：∫0^E k·k(E − E1) dE1 = k²E²/2", zero(sp.integrate(k_ * k_ * (Ee - sp.Symbol('E1')), (sp.Symbol('E1'), 0, Ee)) - k_**2 * Ee**2 / 2))
L_ = sp.symbols("L", positive=True)
check("3.1(1)：Ω' = (L/h)√(2m/E)", zero(sp.diff(2 * L_ * sp.sqrt(2 * mm * Ee) / sp.Symbol('h', positive=True), Ee) - L_ / sp.Symbol('h', positive=True) * sp.sqrt(2 * mm / Ee)))
pe = sqrt(2 * 9.11e-31 * 1.6e-19)
check("3.1(2)：√(2mE) ≈ 5.4×10^(−25)、Ω ≈ 1.6", abs(pe - 5.4e-25) < 0.01e-25 and abs(2 * 1.0e-9 * pe / h - 1.6) < 0.05)
a_, b_, p0_, t_ = sp.symbols("a b p0 t", positive=True)
V = [(p0_ * t_ / mm, p0_), (a_ + p0_ * t_ / mm, p0_), (a_ + (p0_ + b_) * t_ / mm, p0_ + b_), ((p0_ + b_) * t_ / mm, p0_ + b_)]
area = sum(V[i][0] * V[(i + 1) % 4][1] - V[(i + 1) % 4][0] * V[i][1] for i in range(4)) / 2
check("3.3：平行四辺形の面積は ab（靴ひもの公式）", zero(area - a_ * b_))

# ── 第4節 ────────────────────────────────────────────
kB = 1.380649e-23
NA = 6.02214076e23
check("4 式を読む：N_A k_B = 8.314 J/(mol·K)", abs(NA * kB - 8.314) < 0.0005)
check("4 例題：R ln 2 ≈ 5.76 J/K、2^(N_A) = 10^(1.81×10^23)", abs(8.314 * log(2) - 5.76) < 0.005 and abs(NA * math.log10(2) - 1.81e23) < 0.005e23)
check("4.1：20 ln 10 ≈ 46.1、30 ln 10 ≈ 69.1、50 ln 10 ≈ 115.1、1/k_B ≈ 7.24×10^22、W ≈ 10^(3.1×10^22)",
      abs(20 * log(10) - 46.05) < 0.01 and abs(30 * log(10) - 69.08) < 0.01 and abs(50 * log(10) - 115.13) < 0.01
      and rel(1 / kB, 7.24e22, 0.001) and abs(1 / kB / log(10) - 3.14e22) < 0.01e22)
check("4.2：3^(N_A) = 10^(2.87×10^23)、R ln 3 ≈ 9.13 J/K", abs(NA * math.log10(3) - 2.87e23) < 0.01e23 and abs(8.314 * log(3) - 9.13) < 0.005)
check("4.3：2^(−20) ≈ 9.5×10^(−7)、20 ln 2 ≈ 13.86、ln C(20,10) ≈ 12.13、差 1.74 ≤ ln 21 ≈ 3.04",
      abs(2.0**-20 - 9.5e-7) < 0.05e-7 and abs(20 * log(2) - 13.86) < 0.005 and comb(20, 10) == 184756 and abs(log(184756) - 12.13) < 0.005
      and abs(20 * log(2) - log(184756) - 1.74) < 0.005 and abs(log(21) - 3.04) < 0.005)
check("4 ステップ4：W_max ≤ W_全 ≤ (N+1) W_max（N = 20、100）", all(comb(N, N // 2) <= 2**N <= (N + 1) * comb(N, N // 2) for N in (20, 100)))

# ── 第5節 ────────────────────────────────────────────
x_ = sp.symbols("x", positive=True)
lnW = 2 * sp.log(x_) + 3 * sp.log(1 - x_)
check("5 図5.1：2 ln x + 3 ln(1 − x) は x = 0.4 で最大", zero(sp.diff(lnW, x_).subs(x_, sp.Rational(2, 5))) and sp.diff(lnW, x_, 2).subs(x_, sp.Rational(2, 5)) < 0)
Nn, kk, EE = sp.symbols("N k_B E", positive=True)
Sosc = Nn * kk * sp.log(EE)
check("5 ステップ4：S = N k_B ln E → 1/T = N k_B/E、E = N k_B T、気体は 3N k_B/(2E)",
      zero(sp.diff(Sosc, EE) - Nn * kk / EE) and zero(sp.diff(sp.Rational(3, 2) * Nn * kk * sp.log(EE), EE) - 3 * Nn * kk / (2 * EE)))
check("5 例題：ΔS = N k_B (ln(2/3) + ln 2) = N k_B ln(4/3) > 0", abs(log(2 / 3) + log(2) - log(4 / 3)) < 1e-12 and log(4 / 3) > 0)
check("5.1：(3/2)R ≈ 12.5 J/K", abs(1.5 * 8.314 - 12.5) < 0.05)
check("5.2：E_A = E/4、ΔS = (100 ln(1/2) + 300 ln(3/2)) k_B ≈ 52 k_B（−69.3 + 121.6）",
      abs(100 * log(0.5) + 69.3) < 0.05 and abs(300 * log(1.5) - 121.6) < 0.05 and abs(100 * log(0.5) + 300 * log(1.5) - 52.3) < 0.05
      and abs(0.25 / 100 - 0.75 / 300) < 1e-15)
f_ = Nn * sp.log(x_) + Nn * sp.log(1 - x_)
check("5.3：f' = 0 は x = 1/2、f''(1/2) = −8N、相対的な幅 1/√(2N)、N = 10^20 で 7×10^(−11)",
      zero(sp.diff(f_, x_).subs(x_, sp.Rational(1, 2))) and zero(sp.diff(f_, x_, 2).subs(x_, sp.Rational(1, 2)) + 8 * Nn)
      and zero((1 / sp.sqrt(8 * Nn)) / sp.Rational(1, 2) - 1 / sp.sqrt(2 * Nn)) and abs(1 / sqrt(2e20) - 7.07e-11) < 0.01e-11)

# ── 第6節 ────────────────────────────────────────────
nn, RR = sp.symbols("n R", positive=True)
Cn = sp.pi**(nn / 2) / sp.gamma(nn / 2 + 1)
check("6 定理：n = 1, 2, 3 で 2R、πR²、4πR³/3、n = 4, 6 で π²/2、π³/6",
      [sp.simplify(Cn.subs(nn, k)) for k in (1, 2, 3, 4, 6)] == [2, sp.pi, sp.Rational(4, 3) * sp.pi, sp.pi**2 / 2, sp.pi**3 / 6])
tt = sp.symbols("t", positive=True)
check("6 ステップ1：∫0^∞ e^(−r²) n r^(n−1) dr = (n/2)Γ(n/2) = Γ(n/2 + 1)（n = 3, 7）",
      all(zero(sp.integrate(sp.exp(-tt**2) * k * tt**(k - 1), (tt, 0, sp.oo)) - sp.gamma(sp.Rational(k, 2) + 1)) for k in (3, 7)))
import itertools
check("6 図6.1：V_n(1) は n = 5 で最大（≈ 5.26）、n = 20 で ≈ 0.026",
      max(range(1, 21), key=lambda k: float(Cn.subs(nn, k))) == 5 and abs(float(Cn.subs(nn, 5)) - 5.26) < 0.005 and abs(float(Cn.subs(nn, 20)) - 0.0258) < 0.0005)
check("6 ステップ2：0.99^300 ≈ 0.05", abs(0.99**300 - 0.049) < 0.001)
Nq, mq, Eq, Vq, hq, kq = sp.symbols("N m E V h k_B", positive=True)
lnOm = Nq * sp.log(Vq) + sp.Rational(3, 2) * Nq * sp.log(2 * sp.pi * mq * Eq) - 3 * Nq * sp.log(hq) - (sp.Rational(3, 2) * Nq * sp.log(sp.Rational(3, 2) * Nq) - sp.Rational(3, 2) * Nq)
Sform = Nq * (sp.log(Vq) + sp.Rational(3, 2) * sp.log(4 * sp.pi * mq * Eq / (3 * Nq * hq**2)) + sp.Rational(3, 2))
check("6 ステップ4：スターリングで整理した S/k_B が N[ln V + (3/2)ln(4πmE/(3Nh²)) + 3/2] と一致",
      zero(sp.expand_log(lnOm - Sform, force=True)))
check("6 ステップ5：∂S/∂E = 3Nk_B/(2E)、∂S/∂V = Nk_B/V", zero(sp.diff(kq * Sform, Eq) - 3 * Nq * kq / (2 * Eq)) and zero(sp.diff(kq * Sform, Vq) - Nq * kq / Vq))
Tq = sp.symbols("T", positive=True)
check("6 式を読む：E = (3/2)Nk_BT を入れると 4πmE/(3Nh²) = 2πmk_BT/h²", zero(4 * sp.pi * mq * sp.Rational(3, 2) * Nq * kq * Tq / (3 * Nq * hq**2) - 2 * sp.pi * mq * kq * Tq / hq**2))
check("6 例題：P ≈ 1.0×10^5 Pa、E ≈ 3.7×10^3 J、(3/2)k_BT ≈ 6.2×10^(−21) J、C_V ≈ 12.5 J/K",
      rel(8.314 * 300 / 2.49e-2, 1.0e5, 0.005) and abs(1.5 * 8.314 * 300 - 3741) < 1 and abs(1.5 * 1.381e-23 * 300 - 6.21e-21) < 0.01e-21 and abs(1.5 * 8.314 - 12.47) < 0.01)
check("6.1(2)：1 − 0.99^3 ≈ 0.030、1 − 0.99^300 ≈ 0.951、0.99^(3×10^4) ≈ e^(−301.5) ≈ 10^(−131)",
      abs(1 - 0.99**3 - 0.0297) < 0.0005 and abs(1 - 0.99**300 - 0.951) < 0.0005 and abs(3e4 * log(0.99) + 301.5) < 0.05 and abs(3e4 * log(0.99) / log(10) + 131) < 0.5)
check("6.2：(3/2)R ln 2 ≈ 8.64 J/K、R ln 2 ≈ 5.76 J/K", abs(1.5 * 8.314 * log(2) - 8.64) < 0.005 and abs(8.314 * log(2) - 5.76) < 0.005)
Aq = sp.symbols("A", positive=True)
S2d = kq * (Nq * sp.log(Aq / hq**2) + Nq * sp.log(2 * sp.pi * mq * Eq) - sp.log(sp.factorial(Nq)))
check("6.3：Ω = (A/h²)^N (2πmE)^N/N!（V_2N）、∂S/∂E = Nk_B/E、T∂S/∂A = Nk_BT/A",
      zero(Cn.subs(nn, 2 * Nq) - sp.pi**Nq / sp.gamma(Nq + 1)) and zero(sp.diff(S2d, Eq) - Nq * kq / Eq) and zero(Tq * sp.diff(S2d, Aq) - Nq * kq * Tq / Aq))

# ── 第7節 ────────────────────────────────────────────
S6 = lambda E, V, N: N * (sp.log(V) + sp.Rational(3, 2) * sp.log(4 * sp.pi * mq * E / (3 * N * hq**2)) + sp.Rational(3, 2))
SST = lambda E, V, N: N * (sp.log(V / N) + sp.Rational(3, 2) * sp.log(4 * sp.pi * mq * E / (3 * N * hq**2)) + sp.Rational(5, 2))
check("7 ステップ1・2：第6節の式は S(2E,2V,2N) = 2S + 2N ln 2、2S(E/2,V/2,N/2) = S − N ln 2（k_B を単位）",
      zero(sp.expand_log(S6(2 * Eq, 2 * Vq, 2 * Nq) - 2 * S6(Eq, Vq, Nq) - 2 * Nq * sp.log(2), force=True))
      and zero(sp.expand_log(2 * S6(Eq / 2, Vq / 2, Nq / 2) - S6(Eq, Vq, Nq) + Nq * sp.log(2), force=True)))
check("7 ステップ4・5：S6 − N(ln N − 1) = サッカー-テトロード、S(2E,2V,2N) = 2S、2S(E/2,V/2,N/2) = S",
      zero(sp.expand_log(S6(Eq, Vq, Nq) - Nq * (sp.log(Nq) - 1) - SST(Eq, Vq, Nq), force=True))
      and zero(sp.expand_log(SST(2 * Eq, 2 * Vq, 2 * Nq) - 2 * SST(Eq, Vq, Nq), force=True))
      and zero(sp.expand_log(2 * SST(Eq / 2, Vq / 2, Nq / 2) - SST(Eq, Vq, Nq), force=True)))
check("7 定理：E = (3/2)Nk_BT を入れると 4πmE/(3Nh²) = 2πmk_BT/h²（ln の中の形）", zero(4 * sp.pi * mq * sp.Rational(3, 2) * Nq * kq * Tq / (3 * Nq * hq**2) - 2 * sp.pi * mq * kq * Tq / hq**2))
def ST_num(m, T=298, P=1.0e5, kB=1.381e-23, h=6.626e-34, R=8.314):
    VN = kB * T / P
    qv = (2 * pi * m * kB * T / h**2) ** 1.5
    return VN, qv, log(VN * qv), R * (log(VN * qv) + 2.5)
VN, qv, L, Sm = ST_num(6.634e-26)
check("7 例題：V/N ≈ 4.12×10^(−26)、(…)^(3/2) ≈ 2.44×10^32、ln ≈ 16.12、S ≈ 154.8 J/(mol·K)",
      abs(VN - 4.12e-26) < 0.005e-26 and abs(qv - 2.44e32) < 0.01e32 and abs(L - 16.12) < 0.01 and abs(Sm - 154.8) < 0.05)
VN, qv, L, Sm = ST_num(6.646e-27)
check("7.2(1)：He の (…)^(3/2) ≈ 7.74×10^30、ln ≈ 12.67、S ≈ 126 J/(mol·K)", abs(qv - 7.74e30) < 0.01e30 and abs(L - 12.67) < 0.01 and abs(Sm - 126.1) < 0.1)
check("7 例題・7.2：2πmk_BT/h² ≈ 3.91×10^21（Ar）、3.91×10^20（He）",
      abs(2 * pi * 6.634e-26 * 1.381e-23 * 298 / 6.626e-34**2 - 3.91e21) < 0.01e21 and abs(2 * pi * 6.646e-27 * 1.381e-23 * 298 / 6.626e-34**2 - 3.91e20) < 0.01e20)
check("7.2(2)：3R ln 2 ≈ 17.3 J/K", abs(3 * 8.314 * log(2) - 17.3) < 0.05)
check("7.3：R ln 2 ≈ 5.76、0.25R ln 4 + 0.75R ln(4/3) ≈ 2.88 + 1.79 ≈ 4.68 J/K",
      abs(8.314 * log(2) - 5.76) < 0.005 and abs(0.25 * 8.314 * log(4) - 2.88) < 0.005 and abs(0.75 * 8.314 * log(4 / 3) - 1.79) < 0.005
      and abs(0.25 * 8.314 * log(4) + 0.75 * 8.314 * log(4 / 3) - 4.68) < 0.005)

# ── 第8節 ────────────────────────────────────────────
from scipy.optimize import minimize_scalar
capf = lambda t: (1 / (2 * t)) ** 2 / math.cosh(1 / (2 * t)) ** 2
res = minimize_scalar(lambda t: -capf(t), bounds=(0.1, 2.0), method="bounded")
check("8 ステップ4：熱容量の山は k_BT ≈ 0.42ε、高さ ≈ 0.44 N k_B", abs(res.x - 0.417) < 0.002 and abs(capf(res.x) - 0.439) < 0.001)
be, NN, eps_, kB_, TT = sp.symbols("beta N epsilon k_B T", positive=True)
Ebe = NN * eps_ / (sp.exp(eps_ / (kB_ * TT)) + 1)
Cform = NN * kB_ * (eps_ / (2 * kB_ * TT)) ** 2 / sp.cosh(eps_ / (2 * kB_ * TT)) ** 2
check("8 ステップ4：dE/dT = N k_B (βε/2)²/cosh²(βε/2)（数値で3点）",
      all(abs(float(sp.diff(Ebe, TT).subs({NN: 1, eps_: 1, kB_: 1, TT: tv})) - float(Cform.subs({NN: 1, eps_: 1, kB_: 1, TT: tv}))) < 1e-12 for tv in (0.3, 1.0, 2.5)))
check("8 ステップ3：ln((N−n)/n) = ε/(k_BT) を解くと n/N = 1/(e^(ε/k_BT) + 1)",
      all(abs(log((1 - 1 / (math.exp(a) + 1)) / (1 / (math.exp(a) + 1))) - a) < 1e-12 for a in (0.5, 1.0, 3.0)))
from scipy.optimize import brentq as _brentq
_y = _brentq(lambda y: y * math.tanh(y) - 1, 0.5, 2.0)
check("8 式を読む：山は y tanh y = 1 で y ≈ 1.20、k_BT ≈ 0.42ε、高さ 1.20²/cosh²1.20 ≈ 0.44 N k_B",
      abs(_y - 1.20) < 0.005 and abs(1 / (2 * _y) - 0.42) < 0.005 and abs(1.20**2 / math.cosh(1.20)**2 - 0.44) < 0.005 and abs(_y**2 / math.cosh(_y)**2 - 0.439) < 0.001)
check("8 例題：1/(e² + 1) ≈ 0.12、ln(0.12/0.88) ≈ −2.0、T = −0.50 K",
      abs(1 / (math.exp(2) + 1) - 0.1192) < 0.0001 and abs(log(0.1192 / 0.8808) + 2.0) < 0.001)
check("8.1：W = 1, 4, 6, 4, 1、ln 4 ≈ 1.39、ln 6 ≈ 1.79", [comb(4, n) for n in range(5)] == [1, 4, 6, 4, 1] and abs(log(4) - 1.386) < 0.001 and abs(log(6) - 1.792) < 0.001)
check("8.2：1/(e + 1) ≈ 0.269、1/(e^0.5 + 1) ≈ 0.378、1/ln 3 ≈ 0.910",
      abs(1 / (math.e + 1) - 0.269) < 0.0005 and abs(1 / (math.exp(0.5) + 1) - 0.378) < 0.0005 and abs(1 / log(3) - 0.910) < 0.0005)
check("8.3：cosh 0.5 ≈ 1.128 で 0.197、cosh 0.25 ≈ 1.031 で 0.059",
      abs(math.cosh(0.5) - 1.128) < 0.0005 and abs(capf(1.0) - 0.197) < 0.0005 and abs(math.cosh(0.25) - 1.031) < 0.0005 and abs(capf(2.0) - 0.059) < 0.0005)

# ── 入口テスト ──────────────────────────────────────────
check("入口1：C(6,3)/2^6 = 5/16 ≈ 0.31", comb(6, 3) / 2**6 == 5 / 16)
check("入口1：ln 100! ≈ 363.74、100 ln 100 − 100 ≈ 360.52、+ (1/2) ln(200π) ≈ 363.74",
      abs(math.lgamma(101) - 363.74) < 0.005 and abs(100 * log(100) - 100 - 360.52) < 0.005
      and abs(100 * log(100) - 100 + 0.5 * log(200 * pi) - 363.74) < 0.005)
y = sp.symbols("y")
check("入口2：ln(1/2+y) + ln(1/2−y) ≈ −2 ln 2 − 4y²（2次まで）",
      zero(sp.series(sp.log(sp.Rational(1, 2) + y) + sp.log(sp.Rational(1, 2) - y), y, 0, 3).removeO() + 2 * sp.log(2) + 4 * y**2))
check("入口2：1 − tanh² = 1/cosh²", zero(sp.simplify(1 - sp.tanh(x) ** 2 - 1 / sp.cosh(x) ** 2)))
check("入口3：∫e^(−x²/2) = √(2π)、Γ(5/2) = (3/4)√π ≈ 1.33、Γ(4) = 6",
      zero(sp.integrate(sp.exp(-y**2 / 2), (y, -sp.oo, sp.oo)) - sp.sqrt(2 * sp.pi)) and zero(sp.gamma(sp.Rational(5, 2)) - 3 * sp.sqrt(sp.pi) / 4)
      and abs(0.75 * sqrt(pi) - 1.33) < 0.005 and sp.gamma(4) == 6)
mq_, wq_, Eq_ = sp.symbols("m omega E", positive=True)
check("入口4：楕円の面積 π√(2E/(mω²))√(2mE) = 2πE/ω", zero(sp.pi * sp.sqrt(2 * Eq_ / (mq_ * wq_**2)) * sp.sqrt(2 * mq_ * Eq_) - 2 * sp.pi * Eq_ / wq_))
check("入口5：R ln 2 ≈ 5.76 J/K", abs(8.314 * log(2) - 5.76) < 0.005)

# ── 到達テスト ──────────────────────────────────────────
W3 = [comb(3, n) * 2 ** (3 - n) for n in range(4)]
check("到達1(1)(2)：W = 8, 12, 6, 1、合計 27、P(n=1) = 4/9", W3 == [8, 12, 6, 1] and sum(W3) == 27 and sp.Rational(W3[1], 27) == sp.Rational(4, 9))
f1 = s_ + (1 - x) * sp.log(2)
check("到達1(3)：N[s(x) + (1−x)ln 2] は x = 1/3 で最大、値は N ln 3",
      zero(sp.diff(f1, x).subs(x, sp.Rational(1, 3))) and zero(sp.simplify(sp.expand_log(f1.subs(x, sp.Rational(1, 3)), force=True) - sp.log(3))))
check("到達1(4)：2階微分 −9/2、σ_x = √2/(3√N)、二項分布 p = 1/3 の √(p(1−p)/N) と同じ",
      zero(sp.diff(f1, x, 2).subs(x, sp.Rational(1, 3)) + sp.Rational(9, 2)) and zero(sp.sqrt(sp.Rational(2, 9)) - sp.sqrt(sp.Rational(1, 3) * sp.Rational(2, 3))))
Nn = 10**4
lw = [math.lgamma(Nn + 1) - math.lgamma(n + 1) - math.lgamma(Nn - n + 1) + (Nn - n) * log(2) for n in range(Nn + 1)]
mx = max(lw)
wts = [math.exp(v - mx) for v in lw]
mean = sum(n * w for n, w in enumerate(wts)) / sum(wts)
var = sum((n - mean) ** 2 * w for n, w in enumerate(wts)) / sum(wts)
check("到達1(4)：N = 10⁴ で状態数の分布の x の幅 ≈ √2/(3√N)", abs(sqrt(var) / Nn - sqrt(2) / (3 * sqrt(Nn))) < 1e-5)
mg_, g_, q_, h_ = sp.symbols("m g q h", positive=True)
area = sp.integrate(2 * sp.sqrt(2 * mg_ * (Eq_ - mg_ * g_ * q_)), (q_, 0, Eq_ / (mg_ * g_)))
check("到達2(1)：面積 = 4√(2m) E^(3/2)/(3mg)", zero(area - 4 * sp.sqrt(2 * mg_) * Eq_ ** sp.Rational(3, 2) / (3 * mg_ * g_)))
q0 = sp.symbols("q_0", positive=True)
Pq = 1 / (2 * sp.sqrt(q0 * (q0 - q_)))
check("到達2(2)：P(q) = 1/(2√(q0(q0−q))) の積分が1、殻の 1/|p| と時間の 1/v が同じ形",
      zero(sp.integrate(Pq, (q_, 0, q0)) - 1)
      and zero(sp.simplify((1 / sp.sqrt(2 * mg_ * (Eq_ - mg_ * g_ * q_))) / (1 / sp.sqrt(2 * g_ * (Eq_ / (mg_ * g_) - q_))) - 1 / mg_)))
e1 = sp.symbols("e_1", positive=True)
vol2 = sp.integrate(sp.Rational(3, 2) * sp.sqrt(e1) * (Eq_ - e1) ** sp.Rational(3, 2), (e1, 0, Eq_))
check("到達2(3)(4)：粒子2個の体積は E^3 に比例（E^(3N/2)）、S = (3N/2)ln E から E/N = 3/2、1次元の箱 E^(N/2) なら 1/2",
      zero(sp.simplify(vol2 / Eq_**3).diff(Eq_)) and zero(1 / sp.diff(sp.Rational(3, 2) * sp.log(Eq_), Eq_) - sp.Rational(2, 3) * Eq_)
      and zero(1 / sp.diff(sp.Rational(1, 2) * sp.log(Eq_), Eq_) - 2 * Eq_))
check("到達3(1)：N_A log10 0.99 ≈ −2.63×10^21", abs(6.022e23 * math.log10(0.99) / 1e21 + 2.63) < 0.005)
check("到達3(2)：R ln(1/0.99) ≈ 0.0836 J/K", abs(8.314 * log(1 / 0.99) - 0.0836) < 0.00005)
check("到達3(3)：0.0836/k_B ≈ 6.05×10^21、÷2.303 ≈ 2.63×10^21、1e−20 J/K で e^(−724) ≈ 10^(−314)",
      abs(0.0836 / 1.381e-23 / 1e21 - 6.05) < 0.01 and abs(6.05e21 / 2.303 / 1e21 - 2.63) < 0.005
      and abs(1e-20 / 1.381e-23 - 724) < 0.5 and abs(724 / log(10) - 314) < 0.5)
EA = sp.symbols("E_A", positive=True)
sol = sp.solve(sp.Eq(2 / EA, sp.Rational(3, 2) / (1 - EA)), EA)
check("到達4(1)：2N/E_A = (3N/2)/(E − E_A) から E_A = 4E/7、k_BT = 2E/(7N)", sol == [sp.Rational(4, 7)] and sp.Rational(4, 7) / 2 == sp.Rational(2, 7))
check("到達4(2)：T_A = E/(4N k_B) < T_B = E/(3N k_B)", sp.Rational(1, 2) / 2 < sp.Rational(1, 2) / sp.Rational(3, 2))
dS4 = 2 * log(8 / 7) + 1.5 * log(6 / 7)
check("到達4(3)：2 ln(8/7) ≈ 0.2671、1.5 ln(6/7) ≈ −0.2312、和 ≈ 0.0358",
      abs(2 * log(8 / 7) - 0.2671) < 0.00005 and abs(1.5 * log(6 / 7) + 0.2312) < 0.00005 and abs(dS4 - 0.0358) < 0.00005)
nn_ = sp.symbols("n", positive=True, integer=True)
check("到達5(1)：∫ e^(−r²) n C r^(n−1) dr = C Γ(n/2+1)（n = 1〜6）",
      all(zero(sp.integrate(sp.exp(-y**2) * k * y ** (k - 1), (y, 0, sp.oo)) - sp.gamma(sp.Rational(k, 2) + 1)) for k in range(1, 7)))
Vq2, Nq2, hq2, mq2, Eq2 = sp.symbols("V N h m E", positive=True)
lnOm = Nq2 * sp.log(Vq2 / hq2**3) + sp.Rational(3, 2) * Nq2 * sp.log(2 * sp.pi * mq2 * Eq2) - (sp.Rational(3, 2) * Nq2 * sp.log(sp.Rational(3, 2) * Nq2) - sp.Rational(3, 2) * Nq2)
S5 = Nq2 * (sp.log(Vq2) + sp.Rational(3, 2) * sp.log(4 * sp.pi * mq2 * Eq2 / (3 * Nq2 * hq2**2)) + sp.Rational(3, 2))
check("到達5(2)：スターリングで ln Ω = N[ln V + (3/2) ln(4πmE/(3Nh²)) + 3/2]", zero(sp.expand_log(lnOm - S5, force=True)))
check("到達5(3)：∂S/∂E = 3N/(2E)、∂S/∂V = N/V", zero(sp.diff(S5, Eq2) - 3 * Nq2 / (2 * Eq2)) and zero(sp.diff(S5, Vq2) - Nq2 / Vq2))
cc_ = sp.symbols("c", positive=True)
vol5 = sp.integrate(4 * sp.pi * e1**2 / cc_**3 * sp.Rational(4, 3) * sp.pi * ((Eq_ - e1) / cc_) ** 3, (e1, 0, Eq_))
check("到達5(4)：ε = c|p| の粒子2個の運動量の体積は E^6 に比例（E^(3N)）、E = 3Nk_BT、P = Nk_BT/V = E/(3V)（(3) は 2E/(3V)）",
      zero(sp.simplify(vol5 / Eq_**6).diff(Eq_)) and zero(1 / sp.diff(3 * sp.log(Eq_), Eq_) - Eq_ / 3)
      and zero(sp.Rational(1, 3) * Eq_ - Eq_ / 3) and zero(sp.Rational(2, 3) * (sp.Rational(3, 2) * Eq_) - Eq_))
VN6, qv6, L6, S6m = ST_num(3.351e-26)
check("到達6(1)：V/N ≈ 4.115×10^(−26)、2πmk_BT/h² ≈ 1.974×10^21、^(3/2) ≈ 8.77×10^31、×V/N ≈ 3.61×10^6、ln ≈ 15.10、S ≈ 146.3",
      abs(VN6 - 4.115e-26) < 0.001e-26 and abs(2 * pi * 3.351e-26 * 1.381e-23 * 298 / 6.626e-34**2 - 1.974e21) < 0.001e21
      and abs(qv6 - 8.77e31) < 0.01e31 and abs(VN6 * qv6 - 3.61e6) < 0.01e6 and abs(L6 - 15.10) < 0.005 and abs(S6m - 146.3) < 0.05)
check("到達6(1)：R × 17.60 ≈ 146.3", abs(8.314 * 17.60 - 146.3) < 0.05)
check("到達6(2)(3)：−R ln 2 ≈ −5.76、2R ln 2 ≈ 11.5", abs(8.314 * log(2) - 5.76) < 0.005 and abs(2 * 8.314 * 0.693 - 11.5) < 0.05)
check("到達7(1)：x = 1/(e^a + 1) は ln((1−x)/x) = a を満たす", all(abs(log(math.exp(a)) - a) < 1e-12 for a in (0.5, 2.0)))
check("到達7(2)：0.80 K で 1/(e^2.5+1) ≈ 0.0759（e^2.5+1 ≈ 13.18）、5.0 K で 1/(e^0.4+1) ≈ 0.401（2.492）、T = −2/ln 9 ≈ −0.91 K",
      abs(1 / (math.exp(2.5) + 1) - 0.0759) < 0.00005 and abs(math.exp(2.5) + 1 - 13.18) < 0.005 and abs(1 / (math.exp(0.4) + 1) - 0.401) < 0.0005
      and abs(math.exp(0.4) + 1 - 2.492) < 0.0005 and abs(log(9) - 2.197) < 0.0005 and abs(-2 / log(9) + 0.91) < 0.005
      and abs(2.0 / 0.80 - 2.5) < 1e-12 and abs(2.0 / 5.0 - 0.40) < 1e-12)
Ex = 8.314 * 2.0 / (math.exp(2.5) + 1)
Cx = 8.314 * 2.5**2 * math.exp(2.5) / (math.exp(2.5) + 1) ** 2
check("到達7(3)：0.80 K で E ≈ 1.26 J、C ≈ 0.438R ≈ 3.64 J/K、(βε)²e^(βε)/(e^(βε)+1)² = (βε/2)²/cosh²(βε/2)",
      abs(Ex - 1.26) < 0.005 and abs(8.314 * 2.0 * 0.0759 - 1.26) < 0.005 and abs(Cx / 8.314 - 0.438) < 0.0005 and abs(Cx - 3.64) < 0.005
      and abs(1.25**2 / math.cosh(1.25)**2 - 0.438) < 0.0005
      and abs(2.5**2 * math.exp(2.5) / (math.exp(2.5) + 1) ** 2 - 1.25**2 / math.cosh(1.25) ** 2) < 1e-12)
xf = 1 / (math.exp(2 / 300) + 1)
sfun = lambda t: -t * log(t) - (1 - t) * log(1 - t)
Q8 = 8.314 * 2.0 * (0.90 - xf)
check("到達8(1)：x = 0.9 で ∂S/∂E = (1/2 K) ln(1/9) ≈ −1.10 /K、1/0.91 ≈ 1.10", abs(0.5 * log(1 / 9) + 1.0986) < 0.0001 and abs(1 / 0.91 - 1.099) < 0.001)
check("到達8(2)：x_f ≈ 0.498、Q ≈ 6.68 J", abs(xf - 0.498) < 0.0005 and abs(Q8 - 6.68) < 0.005 and abs(8.314 * 2.0 * 0.402 - 6.68) < 0.01)
check("到達8(3)：s(0.90) ≈ 0.3251、s(0.498) ≈ 0.6931、ΔS系 ≈ 3.06、ΔS浴 ≈ 0.0223、全体 ≈ 3.08 J/K",
      abs(sfun(0.9) - 0.3251) < 0.00005 and abs(sfun(xf) - 0.6931) < 0.00005 and abs(8.314 * (sfun(xf) - sfun(0.9)) - 3.06) < 0.005
      and abs(Q8 / 300 - 0.0223) < 0.00005 and abs(8.314 * (sfun(xf) - sfun(0.9)) + Q8 / 300 - 3.08) < 0.005)
check("記号と言葉：k_B = 1.380649e−23、N_A = 6.02214076e23、R = N_A k_B ≈ 8.314", abs(1.380649e-23 * 6.02214076e23 - 8.314) < 0.0005)


# ── 審査のあとに足した検算 ─────────────────────────────────
NNs = 100
Wmid = comb(NNs, NNs // 2)
check("1 ステップ4（1-1）：W(n) ≈ W(N/2) exp(−2(n−N/2)²/N)（N = 100、n = 55 で 2% 以内）、W(N/2) ≈ 2^N/√(πN/2)（N = 100 で 0.3% 以内）、√(πN/2) ≈ 12.5",
      rel(comb(NNs, 55), Wmid * math.exp(-2 * 25 / NNs), 0.02) and rel(Wmid, 2**NNs / math.sqrt(math.pi * NNs / 2), 0.003) and abs(math.sqrt(math.pi * 100 / 2) - 12.5) < 0.05)
check("1.2(2)：相対的な幅 1/(2√1000) ≈ 0.0158、ずれ 0.1 はその約 6.3 倍", abs(1 / (2 * math.sqrt(1000)) - 0.0158) < 0.0001 and abs(0.1 * 2 * math.sqrt(1000) - 6.32) < 0.01)
check("4 式を読む（4-2）：6.022×10^23 × 1.3806×10^(−23) ≈ 8.314（1.381 では 8.316）", abs(6.022 * 1.3806 - 8.314) < 0.0015 and abs(6.022 * 1.381 - 8.316) < 0.0005)
check("3 例題（3-1）：√(2mE) = 1.62×10^(−23)、Ω = 2 × 0.010 × 1.62×10^(−23)/6.63×10^(−34) ≈ 4.89×10^8 ≈ 4.9×10^8", abs(2 * 1.0e-2 * 1.62e-23 / 6.63e-34 - 4.89e8) < 0.01e8)
check("6.1(1)（6-5）：(√π)⁴ = π²、2C_4∫t e^(−t)dt = 2C_4 から C_4 = π²/2", zero(sp.integrate(sp.Symbol('t') * sp.exp(-sp.Symbol('t')), (sp.Symbol('t'), 0, sp.oo)) - 1) and zero(sp.pi**2 / 2 - sp.pi**2 / sp.gamma(3)))
Aa, Em, hh, mm2 = sp.symbols('A E h m', positive=True)
Nn = sp.symbols('N', positive=True)
lnOm = Nn * sp.log(Aa / hh**2) + Nn * sp.log(2 * sp.pi * mm2 * Em) - (Nn * sp.log(Nn) - Nn)
check("6.3(2)（6-6）：スターリングで S/k_B = N[ln A + ln(2πmE/(Nh²)) + 1]", zero(sp.expand_log(lnOm - Nn * (sp.log(Aa) + sp.log(2 * sp.pi * mm2 * Em / (Nn * hh**2)) + 1), force=True)))
check("7.3(2)(3)（7-4）：0.25R ln 4 + 0.75R ln(4/3) ≈ 2.88 + 1.79 ≈ 4.68 J/K（同じ種類なら0）",
      abs(0.25 * 8.314 * log(4) - 2.88) < 0.005 and abs(0.75 * 8.314 * log(4 / 3) - 1.79) < 0.005 and abs(0.25 * 8.314 * log(4) + 0.75 * 8.314 * log(4 / 3) - 4.68) < 0.005)
check("確認問題5.2（記号を1と2に）：E_1 = E/4、ΔS = (100 ln(1/2) + 300 ln(3/2))k_B ≈ 52 k_B", abs(100 * log(0.5) + 300 * log(1.5) - 52.3) < 0.05)

print("すべて OK" if ok_all else "NG があります")
