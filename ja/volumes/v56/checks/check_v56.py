#!/usr/bin/env python3
"""第56巻「原子核物理」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v56/checks/check_v56.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math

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


# 定数（MeV・fm）
hbarc = 197.327  # MeV fm
e2 = 1.43996  # e^2/(4 pi eps0) MeV fm
mp = 938.272; mn = 939.565; me = 0.51100; u = 931.494  # MeV
mpi = 139.570


# ── 第1節 原子核の大きさと構成 ──
qq, rr, RR, xx = sp.symbols('q r R x', positive=True)
th = sp.Symbol('theta', positive=True)
ang = sp.integrate(sp.exp(-sp.I * qq * rr * sp.cos(th)) * sp.sin(th), (th, 0, sp.pi))
check("1 ステップ4 角度の積分 ∫e^(−iqr cosθ) sinθ dθ = 2 sin(qr)/(qr)", sp.simplify((ang - 2 * sp.sin(qq * rr) / (qq * rr)).rewrite(sp.exp)) == 0)
Fq = sp.simplify(3 / RR**3 * sp.integrate(sp.sin(qq * rr) / (qq * rr) * rr**2, (rr, 0, RR)))
check("1 ステップ4・確認問題1.1(1) 一様な球 F = 3(sin x − x cos x)/x³", sp.simplify(Fq - (3 * (sp.sin(qq * RR) - qq * RR * sp.cos(qq * RR)) / (qq * RR)**3)) == 0)
Fx = 3 * (sp.sin(xx) - xx * sp.cos(xx)) / xx**3
check("1 確認問題1.1(3) F = 1 − x²/10 + …、⟨r²⟩ = 3R²/5", sp.simplify(sp.series(Fx, xx, 0, 4).removeO() - (1 - xx**2 / 10)) == 0
      and sp.simplify(3 / RR**3 * sp.integrate(rr**4, (rr, 0, RR)) - sp.Rational(3, 5) * RR**2) == 0)
from scipy.optimize import brentq
z1 = brentq(lambda x: math.tan(x) - x, 4.0, 4.6); z2 = brentq(lambda x: math.tan(x) - x, 7.5, 7.8)
check("1 ステップ4 F の0：x = 4.49、7.73", round(z1, 2) == 4.49 and round(z2, 2) == 7.73)
# 点電荷の極限：f = m e ρ̃/(2π ε0 ℏ² q²) が v44 の f = −2mκ/(ℏ²q²)（κ = −Ze²/(4πε0)）と同じ
m_, e_s, Z_, ep_, hb_ = sp.symbols('m e Z epsilon0 hbar', positive=True)
check("1 ステップ3 点電荷で f = m e (Ze)/(2πε0ℏ²q²) が −2mκ/(ℏ²q²)（κ = −Ze²/(4πε0)）と一致",
      sp.simplify(m_ * e_s * Z_ * e_s / (2 * sp.pi * ep_ * hb_**2 * qq**2) - (-2 * m_ * (-Z_ * e_s**2 / (4 * sp.pi * ep_)) / (hb_**2 * qq**2))) == 0)
check("1 ステップ2 5.0 MeV の α と金：d ≈ 46 fm", round(2 * 79 * 1.440 / 5.0) == 46)
R_pb = 1.2 * 208**(1 / 3); k5 = 500 / 197.3; q_pb = 4.49 / R_pb
check("1 例題 Pb：R ≈ 7.1 fm、k ≈ 2.53 /fm、q ≈ 0.632 /fm、sin(θ/2) ≈ 0.125、θ ≈ 14°",
      round(R_pb, 1) == 7.1 and round(k5, 2) == 2.53 and round(q_pb, 3) == 0.632 and round(q_pb / (2 * k5), 3) == 0.125
      and round(2 * math.degrees(math.asin(q_pb / (2 * k5)))) == 14)
check("1 ステップ5 n = 3/(4π r0³) ≈ 0.14 fm⁻³", round(3 / (4 * math.pi * 1.2**3), 2) == 0.14)
check("1 図1.2 √(5/3) r_rms：C 3.19、O 3.48、Ca 4.49、Zr 5.51、Sn 6.01、Pb 7.10；A^(1/3)",
      all(round(math.sqrt(5 / 3) * r, 2) == v for r, v in ((2.470, 3.19), (2.699, 3.48), (3.478, 4.49), (4.269, 5.51), (4.652, 6.01), (5.501, 7.10)))
      and all(round(A**(1 / 3), 2) == v for A, v in ((12, 2.29), (16, 2.52), (40, 3.42), (90, 4.48), (120, 4.93), (208, 5.92))))
check("1 確認問題1.2 He 1.9、Fe 4.6、U 7.4 fm；2.3e17 kg/m³（水の 2e14 倍）；2.5e4",
      round(1.2 * 4**(1 / 3), 1) == 1.9 and round(1.2 * 56**(1 / 3), 1) == 4.6 and round(1.2 * 238**(1 / 3), 1) == 7.4
      and round(1.4e44 * 1.67e-27 / 1e17, 1) == 2.3 and round(2.3e17 / 1e3 / 1e14) == 2 and round(0.18e-9 / 7.1e-15 / 1e4, 1) == 2.5)
R_ca = 1.2 * 40**(1 / 3); k3 = 300 / 197.3; q_ca = 4.49 / 4.10
check("1 確認問題1.3 Ca：R ≈ 4.10、k ≈ 1.52、q ≈ 1.095、sin ≈ 0.360、θ ≈ 42°；30 MeV の α：7.6 fm、金 7.0 fm；Ca 4.49 fm",
      round(R_ca, 2) == 4.10 and round(k3, 2) == 1.52 and round(q_ca, 3) == 1.095 and round(1.095 / (2 * 1.52), 3) == 0.360
      and round(2 * math.degrees(math.asin(0.360))) == 42 and round(2 * math.degrees(math.asin(4.49 / (1.2 * 40**(1 / 3)) / (2 * k3)))) == 42 and round(2 * 79 * 1.44 / 30, 1) == 7.6 and round(1.2 * 197**(1 / 3), 1) == 7.0
      and round(math.sqrt(5 / 3) * 3.48, 2) == 4.49)


# ── 第2節 結合エネルギー ──
uMeV = 931.494; mH6 = 1.007825; mn6 = 1.008665
def Bmass(Z, N, M): return (Z * mH6 + N * mn6 - M) * uMeV
check("2 ステップ2 He4：不足 0.030377 u、B = 28.30 MeV、B/A = 7.07",
      round(2 * mH6 + 2 * mn6 - 4.002603, 6) == 0.030377 and round(Bmass(2, 2, 4.002603), 2) == 28.30 and round(Bmass(2, 2, 4.002603) / 4, 2) == 7.07)
check("2 ステップ4 a_C = (3/5)(1.440/1.2) ≈ 0.72 MeV", round(0.6 * 1.440 / 1.2, 2) == 0.72)
# ステップ5 フェルミ気体の展開
xs_, A_s, C_s, eF_s = sp.symbols('x A C epsilon_F', positive=True)
Ekin = C_s * ((A_s / 2 * (1 + xs_))**sp.Rational(5, 3) + (A_s / 2 * (1 - xs_))**sp.Rational(5, 3))
ser = sp.series(Ekin, xs_, 0, 3).removeO()
check("2 ステップ5 (1±x)^(5/3) の展開で E ≈ 2C(A/2)^(5/3)(1 + 5x²/9)",
      sp.simplify(ser - 2 * C_s * (A_s / 2)**sp.Rational(5, 3) * (1 + sp.Rational(5, 9) * xs_**2)) == 0)
# 2C(A/2)^(5/3) = (3/5) A eF（eF は N = Z = A/2 のフェルミエネルギー）、そのとき (3/5)A eF (5/9) x² = (eF/3)(N−Z)²/A
hb2m, Vv = sp.symbols('hb2m V', positive=True)
Cdef = sp.Rational(3, 5) * hb2m * (3 * sp.pi**2 / Vv)**sp.Rational(2, 3)
eF0 = hb2m * (3 * sp.pi**2 * (A_s / 2) / Vv)**sp.Rational(2, 3)
check("2 ステップ5 2C(A/2)^(5/3) = (3/5)A ε_F、x² の項 = (ε_F/3)(N−Z)²/A",
      sp.simplify(2 * Cdef * (A_s / 2)**sp.Rational(5, 3) - sp.Rational(3, 5) * A_s * eF0) == 0
      and sp.simplify(sp.Rational(3, 5) * A_s * eF0 * sp.Rational(5, 9) * xs_**2 - eF0 / 3 * (A_s * xs_)**2 / A_s) == 0)
aV, aS, aC, aA, aP = 15.75, 17.8, 0.711, 23.7, 11.2
def semf(A, Z):
    N = A - Z
    d = aP / math.sqrt(A) if (Z % 2 == 0 and N % 2 == 0) else (-aP / math.sqrt(A) if (Z % 2 and N % 2) else 0)
    return aV * A - aS * A**(2 / 3) - aC * Z * (Z - 1) / A**(1 / 3) - aA * (A - 2 * Z)**2 / A + d
check("2 例題 Fe56：A^(1/3) 3.826、A^(2/3) 14.64、882.0・260.5・120.8・6.8・1.5、B = 495.4、差 0.6%",
      round(56**(1 / 3), 3) == 3.826 and round(56**(2 / 3), 2) == 14.64 and round(aV * 56, 1) == 882.0 and round(aS * 56**(2 / 3), 1) == 260.5
      and round(aC * 26 * 25 / 56**(1 / 3), 1) == 120.8 and round(aA * 16 / 56, 1) == 6.8 and round(aP / math.sqrt(56), 1) == 1.5
      and round(882.0 - 260.5 - 120.8 - 6.8 + 1.5, 1) == 495.4 and round(semf(56, 26), 1) == 495.4 and round((495.4 - 492.3) / 492.3 * 100, 1) == 0.6)
# ステップ7 Z0
Zs, As = sp.symbols('Z A', positive=True)
aCs, aAs = sp.symbols('a_C a_A', positive=True)
Mz = aCs * Zs**2 / As**sp.Rational(1, 3) + aAs * (As - 2 * Zs)**2 / As
z0s = sp.solve(sp.diff(Mz, Zs), Zs)[0]
check("2 ステップ7 dM/dZ = 0（質量差を除く）で Z0 = (A/2)/(1 + a_C A^(2/3)/(4a_A))", sp.simplify(z0s - (As / 2) / (1 + aCs * As**sp.Rational(2, 3) / (4 * aAs))) == 0)
check("2 ステップ7 (m_n − M_H)c² = 0.78、4a_A = 94.8、a_C/(4a_A) = 0.0075", round((mn6 - mH6) * uMeV, 2) == 0.78 and round(4 * aA, 1) == 94.8 and round(aC / (4 * aA), 4) == 0.0075)
Z0 = lambda A: (A / 2) / (1 + aC * A**(2 / 3) / (4 * aA))
check("2 ステップ7 Z0(208) ≈ 82.3、Z0(238) ≈ 92.4、N/Z = 126/82 ≈ 1.5", round(Z0(208), 1) == 82.3 and round(Z0(238), 1) == 92.4 and round(126 / 82, 1) == 1.5)
check("2 手が止まりやすいところ：U の電子 0.8 MeV は 1802 MeV の 0.05% 未満", 0.8 / 1801.7 * 100 < 0.05 and round(Bmass(92, 146, 238.050788)) == 1802)
check("2 よくある誤解：U の B は Fe の 3 倍以上、B/A は約 1.2 MeV 小さい",
      Bmass(92, 146, 238.050788) / Bmass(26, 30, 55.934936) > 3 and round(Bmass(26, 30, 55.934936) / 56 - Bmass(92, 146, 238.050788) / 238, 1) == 1.2)
check("2 図2.1 の B/A（AME2020 から、0.001 MeV で）",
      round(Bmass(1, 1, 2.014102) / 2, 3) == 1.112 and round(Bmass(2, 2, 4.002603) / 4, 3) == 7.074 and round((8 * 1.00782503 + 8 * 1.00866492 - 15.99491462) * 931.49410 / 16, 3) == 7.976
      and round((82 * 1.00782503 + 126 * 1.00866492 - 207.9766525) * 931.49410 / 208, 3) == 7.867 and round((58 * 1.00782503 + 82 * 1.00866492 - 139.9054387) * 931.49410 / 140, 3) == 8.376)
# 確認問題
B2 = Bmass(1, 1, 2.014102); B4 = Bmass(2, 2, 4.002603); BFe = Bmass(26, 30, 55.934936); BU = Bmass(92, 146, 238.050788)
check("2 確認問題2.1(1)(2) H2 2.224・1.112、He4 28.30・7.07、Fe 492.3・8.79、U 1801.7・7.57",
      round(B2, 3) == 2.224 and round(B2 / 2, 3) == 1.112 and round(B4, 2) == 28.30 and round(BFe, 1) == 492.3 and round(BFe / 56, 2) == 8.79
      and round(BU, 1) == 1801.7 and round(BU / 238, 2) == 7.57)
Sn4 = (3.016029 + mn6 - 4.002603) * uMeV
check("2 確認問題2.1(3) S_n(He4) = 0.022091 u = 20.58 MeV、B/A の約 3 倍", round(3.016029 + mn6 - 4.002603, 6) == 0.022091 and round(Sn4, 2) == 20.58 and round(Sn4 / (B4 / 4), 1) == 2.9)
check("2 確認問題2.2(1) Pb のクーロンの項 ≈ 797 MeV、B の約半分", round(aC * 82 * 81 / 208**(1 / 3)) == 797 and round(797 / 1636, 2) == 0.49)
check("2 確認問題2.2(2) 鏡映核：ΔE_C = (3/5)(1.440)(14)/R = 12.10/R、ΔB = 3.53 MeV、R ≈ 3.4 fm",
      8 * 7 - 7 * 6 == 14 and round(0.6 * 1.440 * 14, 2) == 12.10 and round(115.49 - 111.96, 2) == 3.53 and round(12.10 / 3.53, 1) == 3.4)
kF = (3 * math.pi**2 * 0.069)**(1 / 3); eF = (197.3 * kF)**2 / (2 * 939)
check("2 確認問題2.2(3) k_F ≈ 1.269 /fm、ε_F = (197.3×1.269)²/(2×939) ≈ 33.4 MeV、ε_F/3 ≈ 11 MeV",
      round(kF, 3) == 1.269 and round((197.3 * 1.269)**2 / (2 * 939), 1) == 33.4 and round(eF, 1) == 33.4 and round(eF / 3) == 11)
check("2 確認問題2.3(1) Pb 質量公式 3276.0・624.9・797.0・220.6・0.8 → 1634.3、差 −0.13%",
      round(aV * 208, 1) == 3276.0 and round(aS * 208**(2 / 3), 1) == 624.9 and round(aC * 82 * 81 / 208**(1 / 3), 1) == 797.0
      and round(aA * 44**2 / 208, 1) == 220.6 and round(aP / math.sqrt(208), 1) == 0.8 and round(semf(208, 82), 1) == 1634.3
      and round((1634.3 - 1636.4) / 1636.4 * 100, 2) == -0.13)
check("2 確認問題2.3(2) Z0(120) ≈ 50.7（A^(2/3) 24.33）、Z0(140) ≈ 58.2（A^(2/3) 26.96）",
      round(Z0(120), 1) == 50.7 and round(Z0(140), 1) == 58.2 and round(120**(2 / 3), 2) == 24.33 and round(140**(2 / 3), 2) == 26.96)
aSs = sp.Symbol('a_S', positive=True)
BA = -aSs * As**sp.Rational(-1, 3) - aCs / 4 * As**sp.Rational(2, 3)
check("2 確認問題2.3(3) d(B/A)/dA = 0 で A = 2a_S/a_C ≈ 50", sp.simplify(sp.solve(sp.diff(BA, As), As)[0] - 2 * aSs / aCs) == 0 and round(2 * aS / aC) == 50)

check("2 確認問題2.1(2) Fe 不足 0.528464 u、U 不足 1.934202 u",
      round(26 * mH6 + 30 * mn6 - 55.934936, 6) == 0.528464 and round(92 * mH6 + 146 * mn6 - 238.050788, 6) == 1.934202)
check("2 確認問題2.1(1) H2 不足 0.002388 u", round(mH6 + mn6 - 2.014102, 6) == 0.002388)
check("2 確認問題2.2(1)・2.3(1) 208^(1/3) 5.925、208^(2/3) 35.11", round(208**(1 / 3), 3) == 5.925 and round(208**(2 / 3), 2) == 35.11)
aVz, aSz, aCz, aAz = 15.75, 17.8, 0.711, 23.7
def baz(a):
    z = (a / 2) / (1 + aCz * a**(2 / 3) / (4 * aAz)); return aVz - aSz * a**(-1 / 3) - aCz * z * (z - 1) / a**(4 / 3) - aAz * (a - 2 * z)**2 / a**2
check("2 確認問題2.3(3) Z = Z0 と非対称の項を入れると最大は A ≈ 60", abs(max(range(20, 200), key=baz) - 60) <= 2)


# ── 第3節 核力 ──
kk_, mu_, r3, g_ = sp.symbols('k mu r g', positive=True)
I1 = sp.integrate(sp.exp(-mu_ * r3) * sp.sin(kk_ * r3), (r3, 0, sp.oo), conds='none')
check("3 ステップ3・確認問題3.1(1) ∫e^(−μr) sin kr dr = k/(k²+μ²)", sp.simplify(I1 - kk_ / (kk_**2 + mu_**2)) == 0)
check("3 ステップ3 (4π/k)·k/(k²+μ²) = 4π/(k²+μ²)、φ̃ = g/(k²+μ²) から φ = g e^(−μr)/(4πr)",
      sp.simplify(4 * sp.pi / kk_ * I1 - 4 * sp.pi / (kk_**2 + mu_**2)) == 0)
phiY = g_ * sp.exp(-mu_ * r3) / (4 * sp.pi * r3)
check("3 確認問題3.1(2) (1/r)(rφ)'' − μ²φ = 0", sp.simplify(sp.diff(r3 * phiY, r3, 2) / r3 - mu_**2 * phiY) == 0)
flux = sp.simplify(4 * sp.pi * r3**2 * (-sp.diff(phiY, r3)))
check("3 確認問題3.1(3) 束 = g(1+μr)e^(−μr)、r→0 で g、r→∞ で 0",
      sp.simplify(flux - g_ * (1 + mu_ * r3) * sp.exp(-mu_ * r3)) == 0 and sp.limit(flux, r3, 0) == g_ and sp.limit(flux, r3, sp.oo) == 0)
check("3 ステップ3 μ→0 で g/(4πr)", sp.limit(phiY, mu_, 0) == g_ / (4 * sp.pi * r3))
w_, c_, hb_s = sp.symbols('omega c hbar', positive=True)
disp = sp.solve(sp.Eq(w_**2 / c_**2, kk_**2 + mu_**2), w_)[0]
check("3 ステップ5 ω²/c² = k² + μ² → (ℏω)² = (ℏck)² + (ℏcμ)²", sp.simplify((hb_s * disp)**2 - ((hb_s * c_ * kk_)**2 + (hb_s * c_ * mu_)**2)) == 0)
check("3 例題 141 MeV、電子の約280倍、a = 1.41 fm", round(197.3 / 1.4) == 141 and round(197.3 / 1.4 / 0.511, -1) == 280 and round(197.3 / 139.6, 2) == 1.41)
def reid(r):
    x = 0.7 * r; return -10.463 * math.exp(-x) / x - 1650.6 * math.exp(-4 * x) / x + 6484.2 * math.exp(-7 * x) / x
rs3 = [0.3 + i * 0.0005 for i in range(6000)]
rmin = min(rs3, key=reid); rzero = next(r for r in rs3 if reid(r) < 0)
check("3 図3.1 リード ¹S₀：0.64 fm で0、0.84 fm で約 −97 MeV、0.5661 fm で約 150 MeV",
      round(rzero, 2) == 0.64 and abs(rmin - 0.845) < 0.002 and round(reid(0.844), 1) == round(reid(0.845), 1) and round(reid(rmin)) == -97 and abs(reid(0.5661) - 150) < 1)
check("3 図3.2 r = 3a で e^(−3) ≈ 0.05", round(math.exp(-3), 2) == 0.05)
check("3 ステップ1 1 fm の陽子どうし 1.44 MeV", round(1.440 / 1, 2) == 1.44)
check("3 確認問題3.2 ω：0.252 fm、2 fm：98.7 MeV は電子の約 193 倍、e^(−1/1.41) 0.49・e^(−3/1.41) 0.12・e^(−10/1.41) 8.3e-4",
      round(197.3 / 783, 3) == 0.252 and round(197.3 / 2, 1) == 98.7 and round(98.65 / 0.511) == 193
      and round(math.exp(-1 / 1.41), 2) == 0.49 and round(math.exp(-3 / 1.41), 2) == 0.12 and round(math.exp(-10 / 1.41) * 1e4, 1) == 8.3)
m_s, q_s = sp.symbols('m q', positive=True)
Vt = -(g_**2 / (4 * sp.pi)) * 4 * sp.pi / (q_s**2 + mu_**2)
fB = -m_s / (2 * sp.pi * hb_s**2) * Vt
check("3 確認問題3.3(1) f = m g²/(2πℏ²(q²+μ²))", sp.simplify(fB - m_s * g_**2 / (2 * sp.pi * hb_s**2 * (q_s**2 + mu_**2))) == 0)
th33 = 2 * math.degrees(math.asin(0.709 / 2))
check("3 確認問題3.3(3) q = μ で 1/4、sin(θ/2) = 0.709/2 = 0.3545、θ ≈ 41.5°", round(0.709 / 2, 4) == 0.3545 and round(th33, 1) == 41.5)


# ── 第4節 重陽子 ──
mu4 = 938.27 * 939.57 / (938.27 + 939.57)
check("4 ステップ2 μc² ≈ 469.5 MeV", round(mu4, 1) == 469.5)
check("4 ステップ3 V0 > π²ℏ²/(8μa²) = 25.6 MeV（a = 2.0 fm）", round(math.pi**2 * 197.3**2 / (8 * 469.5 * 4), 1) == 25.6)
kap4 = math.sqrt(2 * 469.5 * 2.224) / 197.3
check("4 ステップ4 κ ≈ 0.2316 /fm、1/κ ≈ 4.3 fm、κa = 0.4632", round(kap4, 4) == 0.2316 and round(1 / kap4, 1) == 4.3 and round(kap4 * 2.0, 4) == 0.4632)
from scipy.optimize import brentq as _bq
x4 = _bq(lambda x: x / math.tan(x) + kap4 * 2.0, math.pi / 2 + 1e-9, math.pi - 1e-9)
check("4 ステップ4・確認問題4.1(2) Ka ≈ 1.820、K ≈ 0.910、V0 ≈ 36.6 MeV（0.910 から 36.55）",
      round(x4, 3) == 1.820 and round(x4 / 2, 3) == 0.910 and round((197.3 * x4 / 2)**2 / (2 * 469.5) + 2.224, 1) == 36.6
      and round((197.3 * 0.910)**2 / (2 * 469.5) + 2.224, 2) == 36.55)
check("4 確認問題4.1(2) K cot Ka（Ka = 1.820、K = 0.910）≈ −0.2316 ≈ −κ", round(0.910 / math.tan(1.820), 4) == -0.2316 and abs(0.910 / math.tan(1.820) + kap4) < 0.001)
Iin4 = 1.0 - math.sin(2 * 1.820) / (4 * 0.910); Iout4 = math.sin(1.820)**2 / (2 * kap4)
check("4 ステップ4・確認問題4.1(3) 中 1.131、外 2.027、外の確率 64%", round(Iin4, 3) == 1.131 and round(Iout4, 3) == 2.027 and round(Iout4 / (Iin4 + Iout4), 2) == 0.64)
from scipy.integrate import quad as _quad
K4 = x4 / 2
r2in = _quad(lambda r: r * r * math.sin(K4 * r)**2, 0, 2.0)[0]; r2out = _quad(lambda r: r * r * math.sin(x4)**2 * math.exp(-2 * kap4 * (r - 2.0)), 2.0, 200)[0]
In4 = 1.0 - math.sin(2 * x4) / (4 * K4) + math.sin(x4)**2 / (2 * kap4)
check("4 ステップ4 距離の2乗平均の平方根 ≈ 3.9 fm、1.2·2^(1/3) ≈ 1.5 fm", round(math.sqrt((r2in + r2out) / In4), 1) == 3.9 and round(1.2 * 2**(1 / 3), 1) == 1.5)
Nn = 1 / math.sqrt(In4)
check("4 図4.1 N ≈ 0.5626、K ≈ 0.9100、κ ≈ 0.2316", round(Nn, 3) == 0.563 and round(K4, 4) == 0.9100 and round(kap4, 4) == 0.2316)
# 磁気モーメント（射影定理）
def LJ(J, L, S): return (J * (J + 1) + L * (L + 1) - S * (S + 1)) / 2
def SJ(J, L, S): return (J * (J + 1) + S * (S + 1) - L * (L + 1)) / 2
mpn = sp.Symbol('s')
muS = (sp.Rational(1, 2) * LJ(1, 0, 1) + mpn * SJ(1, 0, 1)) / 2
muD = (sp.Rational(1, 2) * LJ(1, 2, 1) + mpn * SJ(1, 2, 1)) / 2
check("4 確認問題4.3(1) ³S₁：μp+μn、³D₁：3/4 − (μp+μn)/2（L·J = 3、S·J = −1）",
      sp.simplify(muS - mpn) == 0 and sp.simplify(muD - (sp.Rational(3, 4) - mpn / 2)) == 0 and LJ(1, 2, 1) == 3 and SJ(1, 2, 1) == -1)
check("4 ステップ6 0.880、³D₁ 0.310、P_D ≈ 4%", round(2.793 - 1.913, 3) == 0.880 and round(0.75 - 0.880 / 2, 3) == 0.310
      and round((0.880 - 0.857) / (0.880 - 0.310), 2) == 0.04)
check("4 確認問題4.3(3) 1.5 × (0.857/5.586) × 1420 ≈ 327 MHz", round(1.5 * 0.857 / 5.586 * 1420) == 327)
check("4 例題 光分解 2.2253 MeV、m_n ≈ 939.6 MeV", round(2.224 + 2.224**2 / (2 * 1875.6), 4) == 2.2253 and round((2.014102 - 1.007825) * 931.494 + 2.224, 1) == 939.6)
check("4 確認問題4.2(2) 捕獲の γ：2.224 − 0.0013 ≈ 2.223 MeV", round(2.224 - 2.224**2 / (2 * 1875.6), 3) == 2.223)
check("4 確認問題4.2(3) ⟨3z²−r²⟩/⟨r²⟩ = 4×0.286/3.95² ≈ 0.073", round(4 * 0.286 / 3.95**2, 3) == 0.073)
check("4 手が止まりやすいところ (ℏK)²/(2μ) ≈ 34 MeV", round((197.3 * 0.910)**2 / (2 * 469.5)) == 34)

check("4 確認問題4.1(2)(3) cot 1.820 ≈ −0.2545、(197.3·0.910)²/939 ≈ 34.33、sin(3.640)/3.640 ≈ −0.131、sin²(1.820) ≈ 0.939",
      round(1 / math.tan(1.820), 4) == -0.2545 and round((197.3 * 0.910)**2 / 939.0, 2) == 34.33 and round(math.sin(3.640) / 3.640, 3) == -0.131 and round(math.sin(1.820)**2, 3) == 0.939)
check("4 確認問題4.2(3) 4×0.286 = 1.14、3.95² ≈ 15.6", round(4 * 0.286, 2) == 1.14 and round(3.95**2, 1) == 15.6)
check("4 確認問題4.3(3) 比 (0.857/5.586)×1.5 ≈ 0.230", round(0.857 / 5.586 * 1.5, 3) == 0.230)


# ── 第5節 殻模型 ──
deg = [(N + 1) * (N + 2) for N in range(7)]
cum = [sum(deg[:i + 1]) for i in range(7)]
check("5 ステップ3 (N+1)(N+2) = 2,6,12,20,30,42,56、合計 2,8,20,40,70,112,168", deg == [2, 6, 12, 20, 30, 42, 56] and cum == [2, 8, 20, 40, 70, 112, 168])
check("5 ステップ3 同じ N の l の和 Σ2(2l+1) = (N+1)(N+2)", all(sum(2 * (2 * l + 1) for l in range(N, -1, -2)) == (N + 1) * (N + 2) for N in range(10)))
Ns = sp.Symbol('N', integer=True, positive=True); ks = sp.Symbol('k', integer=True)
check("5 確認問題5.1(3) Σ_{k=0}^{N−1}(k+1)(k+2) = N(N+1)(N+2)/3", sp.simplify(sp.summation((ks + 1) * (ks + 2), (ks, 0, Ns - 1)) - Ns * (Ns + 1) * (Ns + 2) / 3) == 0)
check("5 ステップ4・確認問題5.1(3) 魔法数 28・50・82・126", [N * (N + 1) * (N + 2) // 3 + 2 * N + 2 for N in (3, 4, 5, 6)] == [28, 50, 82, 126])
check("5 確認問題5.1(1)(2) N = 4：18+10+2 = 30、10+8+6+4+2 = 30", 18 + 10 + 2 == 30 and 10 + 8 + 6 + 4 + 2 == 30)
# 図5.2 の右の準位を数え上げて、魔法数のところで大きなすき間があることを確かめる
right = [("1s1/2", 0.0, 2), ("1p3/2", 0.92, 4), ("1p1/2", 1.16, 2), ("1d5/2", 1.69, 6), ("2s1/2", 2.02, 2), ("1d3/2", 2.12, 4), ("1f7/2", 2.62, 8),
         ("2p3/2", 3.02, 4), ("1f5/2", 3.14, 6), ("2p1/2", 3.26, 2), ("1g9/2", 3.46, 10), ("2d5/2", 3.88, 6), ("1g7/2", 4.04, 8), ("3s1/2", 4.18, 2),
         ("2d3/2", 4.26, 4), ("1h11/2", 4.40, 12), ("1h9/2", 4.82, 10), ("2f7/2", 4.94, 8), ("1i13/2", 5.08, 14), ("3p3/2", 5.20, 4), ("2f5/2", 5.30, 6), ("3p1/2", 5.38, 2)]
cc = 0; gaps = {}
for i, (nm, y, g) in enumerate(right):
    cc += g
    if i + 1 < len(right): gaps[cc] = right[i + 1][1] - y
big = sorted([k for k, v in gaps.items() if v >= 0.39])
check("5 図5.2 状態の数の合計、すき間 0.39 以上は 2・8・20・28・50・82 だけ、最後が 126 で 3p1/2", big == [2, 8, 20, 28, 50, 82] and cc == 126 and right[-1][0] == "3p1/2")
check("5 図5.2 2j+1 の数", all(g == int(nm.split("/")[0][2:]) + 1 for nm, y, g in right))
check("5 ステップ2 ℏω = 41 A^(−1/3)：O16 ≈ 16 MeV、Pb208 ≈ 7 MeV（6.9）", round(41 / 16**(1 / 3)) == 16 and round(41 / 208**(1 / 3)) == 7 and round(41 / 208**(1 / 3), 1) == 6.9)
def WS(r): return -50 / (1 + math.exp((r - 7.1) / 0.65))
check("5 図5.1 R = 1.2·208^(1/3) ≈ 7.1 fm、(1/2)mω²r² の係数 0.5·939·6.9²/197.3² ≈ 0.574、HO は r = 9.33 で約 0", round(1.2 * 208**(1 / 3), 1) == 7.1
      and round(0.5 * 939 * 6.9**2 / 197.3**2, 3) == 0.574 and abs(-50 + 0.574 * 9.33**2) < 0.1)
check("5 例題 6.32 MeV は ℏω（16 MeV）の約4割、H の 2p の約 1.4e11 倍", round(6.32 / (41 / 16**(1 / 3)), 1) == 0.4 and 6.32e6 / 4.5e-5 > 1e11)
check("5 確認問題5.3 O16 15.66、O17 4.14、Pb208 7.37、Pb209 3.94 MeV、差 3.43",
      round((15.003066 + 1.008665 - 15.994915) * 931.494, 2) == 15.66 and round(15.003066 + 1.008665 - 15.994915, 6) == 0.016816
      and round(15.994915 + 1.008665 - 16.999132, 6) == 0.004448 and round(0.004448 * 931.494, 2) == 4.14
      and round(206.975897 + 1.008665 - 207.976653, 6) == 0.007909 and round(0.007909 * 931.494, 2) == 7.37
      and round(207.976653 + 1.008665 - 208.981091, 6) == 0.004227 and round(0.004227 * 931.494, 2) == 3.94 and round(7.37 - 3.94, 2) == 3.43)
check("5 ステップ1 O16 15.7・O17 4.1 MeV", round(15.664, 1) == 15.7 and round(4.143, 1) == 4.1)


# ── 第6節 放射能と崩壊の法則 ──
yr = 3.156e7
lam_, t6, N0_ = sp.symbols('lambda t N_0', positive=True)
Nf = sp.Function('N')
sol6 = sp.dsolve(sp.Eq(Nf(t6).diff(t6), -lam_ * Nf(t6)), ics={Nf(0): N0_})
check("6 ステップ1 dN/dt = −λN → N = N0 e^(−λt)", sp.simplify(sol6.rhs - N0_ * sp.exp(-lam_ * t6)) == 0)
check("6 ステップ2 ⟨t⟩ = ∫ t λ e^(−λt) dt = 1/λ、T½ = ln2/λ ≈ 0.693τ、τ/T½ ≈ 1.443",
      sp.simplify(sp.integrate(t6 * lam_ * sp.exp(-lam_ * t6), (t6, 0, sp.oo)) - 1 / lam_) == 0 and round(math.log(2), 3) == 0.693 and round(1 / math.log(2), 3) == 1.443)
check("6 ステップ2 2^(−10) ≈ 1/1000", round(1 / 2**-10) == 1024)
check("6 例題 Ra226：N ≈ 2.66e21、λ ≈ 1.37e-11 /s、A ≈ 3.66e10 Bq ≈ 1 Ci",
      round(6.022e23 / 226 / 1e21, 2) == 2.66 and round(math.log(2) / (1600 * yr) * 1e11, 2) == 1.37
      and round(6.022e23 / 226 * math.log(2) / (1600 * yr) / 1e10, 2) == 3.66 and abs(3.66e10 / 3.7e10 - 1) < 0.02)
lt1, lt2 = sp.symbols('lambda_1 lambda_2', positive=True)
N1_0 = sp.Symbol('N10', positive=True)
N2f = sp.Function('N2')
sol62 = sp.dsolve(sp.Eq(N2f(t6).diff(t6), lt1 * N1_0 * sp.exp(-lt1 * t6) - lt2 * N2f(t6)), ics={N2f(0): 0})
check("6 ステップ6・確認問題6.3(1) N2 = λ1 N1(0)/(λ2−λ1)(e^(−λ1 t) − e^(−λ2 t))",
      sp.simplify(sol62.rhs - lt1 * N1_0 / (lt2 - lt1) * (sp.exp(-lt1 * t6) - sp.exp(-lt2 * t6))) == 0)
ratio = sp.simplify(lt2 * (lt1 * N1_0 / (lt2 - lt1) * (sp.exp(-lt1 * t6) - sp.exp(-lt2 * t6))) / (lt1 * N1_0 * sp.exp(-lt1 * t6)))
check("6 ステップ7・確認問題6.3(2) A2/A1 = λ2/(λ2−λ1)(1 − e^(−(λ2−λ1)t)) → λ2/(λ2−λ1)",
      sp.simplify(ratio - lt2 / (lt2 - lt1) * (1 - sp.exp(-(lt2 - lt1) * t6))) == 0)
check("6 図6.2 λ2 = 20λ1：比 20/19 ≈ 1.05", round(20 / 19, 2) == 1.05)
check("6 ステップ4 C14：炭素 1 g の放射能 ≈ 0.23 Bq", round(6.022e23 / 12.0 * 1.2e-12 * math.log(2) / (5730 * yr), 2) == 0.23)
check("6 確認問題6.1(2) I131 30 日で 2^(−30/8.02) ≈ 7.5%", round(2**(-30 / 8.02) * 100, 1) == 7.5)
check("6 確認問題6.1(3) 400 ± 20 個 → 4.0 ± 0.2 /s", math.sqrt(400) == 20 and 400 / 100 == 4.0 and 20 / 100 == 0.2)
AU = 6.022e23 / 238 * math.log(2) / (4.47e9 * yr)
check("6 確認問題6.2(1)・よくある誤解 U238 1 g ≈ 1.24e4 Bq、Ra226 は同じ数で約 280 万倍（約300万倍）",
      round(AU / 1e4, 2) == 1.24 and round(4.47e9 / 1600 / 1e6, 1) == 2.8)
AK = 140 / 39.1 * 6.022e23 * 1.17e-4 * math.log(2) / (1.25e9 * yr)
check("6 確認問題6.2(2) K40 ≈ 4.4e3 Bq（原子 2.52e20）", round(AK / 1e3, 1) == 4.4 and round(140 / 39.1 * 6.022e23 * 1.17e-4 / 1e20, 2) == 2.52)
AC = 6.022e23 / 12.0 * 1.2e-12 * math.log(2) / (5730 * yr)
check("6 確認問題6.2(3) 0.23 Bq、0.10 Bq の木：t = 8267 ln(2.3) ≈ 6.9e3 年", round(AC, 2) == 0.23 and round(5730 / math.log(2)) == 8267 and round(5730 / math.log(2) * math.log(0.23 / 0.10), -2) == 6900)
check("6 確認問題6.3(3) 1 − e^(−λ2 t) = 0.9 → t = 3.82 log2(10) ≈ 12.7 日", round(3.82 * math.log(10) / math.log(2), 1) == 12.7)


# ── 第7節 α崩壊 ──
u7 = 931.494
Q238 = (238.050788 - 234.043601 - 4.002603) * u7
check("7 ステップ1 U238：Q ≈ 4.27 MeV、Tα = Q·234/238 ≈ 4.20 MeV", round(Q238, 2) == 4.27 and round(Q238 * 234 / 238, 2) == 4.20)
dB7 = (2 * 1.007825 + 2 * 1.008665 - 238.050788 + 234.043601) * u7
check("7 ステップ2・確認問題7.1(3) B(U238) − B(Th234) ≈ 24.0 MeV、28.3 − 24.0 ≈ 4.3", round(dB7, 1) == 24.0 and round(28.3 - 24.0, 1) == 4.3)
R7 = 1.2 * (234**(1 / 3) + 4**(1 / 3))
check("7 ステップ3 R ≈ 9.3 fm、V(R) ≈ 27.9 MeV、2·90·1.440 = 259.2、b ≈ 60.7 fm", round(R7, 1) == 9.3 and round(259.2 / 9.3, 1) == 27.9 and round(2 * 90 * 1.440, 1) == 259.2 and round(259.2 / 4.27, 1) == 60.7)
bs, Rs, rs7, ths = sp.symbols('b R r theta', positive=True)
# ∫_R^b sqrt(b/r − 1) dr、r = b cos²θ
F7 = lambda Rv, bv: bv * (math.acos(math.sqrt(Rv / bv)) - math.sqrt(Rv / bv * (1 - Rv / bv)))
from scipy.integrate import quad as _q7
check("7 ステップ4・確認問題7.2(1) ∫_R^b √(b/r−1) dr = b(arccos√(R/b) − √((R/b)(1−R/b)))（数値で）",
      all(abs(_q7(lambda r: math.sqrt(bv / r - 1), Rv, bv)[0] - F7(Rv, bv)) < 1e-6 for Rv, bv in ((9.3, 60.7), (9.0, 26.4), (1.0, 3.0))))
xx7 = sp.Symbol('x', positive=True)
check("7 確認問題7.2(2) arccos√x − √(x(1−x)) ≈ π/2 − 2√x（x ≪ 1）",
      sp.simplify(sp.series(sp.acos(sp.sqrt(xx7)) - sp.sqrt(xx7 * (1 - xx7)), xx7, 0, 1).removeO() - (sp.pi / 2 - 2 * sp.sqrt(xx7))) == 0)
Zp, al, mc2, Qs = sp.symbols("Z' alpha mc2 Q", positive=True)
hbc = sp.Symbol('hbarc', positive=True)
b_expr = 2 * Zp * al * hbc / Qs
check("7 ステップ4・確認問題7.2(3) (π/2)√(2mQ) b/ℏ = πZ'α√(2mc²/Q)", sp.simplify(sp.pi / 2 * sp.sqrt(2 * mc2 * Qs) / hbc * b_expr - sp.pi * Zp * al * sp.sqrt(2 * mc2 / Qs)) == 0)
check("7 ステップ4 1.440/197.3 ≈ 1/137", round(197.3 / 1.440) == 137)
def G7(Q, Zd, mu, R):
    b = 2 * Zd * 1.44 / Q; x = R / b
    return math.sqrt(2 * mu * Q) / 197.327 * b * (math.acos(math.sqrt(x)) - math.sqrt(x * (1 - x)))
mu238 = 3727.379 * 234 * 931.494 / (3727.379 + 234 * 931.494)
gU = G7(4.270, 90, mu238, 9.3)
check("7 例題 U238：μc² ≈ 3665、√(2mQ)/ℏ ≈ 0.897、かっこ ≈ 0.808、G ≈ 44.0、e^(−2G) ≈ 6e-39、T½ ≈ 1.1e17 s ≈ 36 億年",
      round(mu238) == 3665 and round(math.sqrt(2 * mu238 * 4.270) / 197.327, 3) == 0.897 and round(F7(9.3, 2 * 90 * 1.44 / 4.270) / (2 * 90 * 1.44 / 4.270), 3) == 0.808 and round(0.897 * 60.7 * 0.808, 1) == 44.0
      and round(gU, 1) == 44.0 and round(math.exp(-2 * gU) * 1e39) == 6 and round(math.log(2) / (1e21 * math.exp(-2 * gU)) / 1e17, 1) == 1.1
      and round(math.log(2) / (1e21 * math.exp(-2 * gU)) / 3.156e7 / 1e8) == 36)
gPo = G7(8.95, 82, 3657, 9.0)
check("7 例題・確認問題7.3 Po212：V(R) ≈ 26.2、b ≈ 26.4、√(2mQ)/ℏ ≈ 1.297、かっこ ≈ 0.473、G ≈ 16.2、T½ ≈ 8e-8 s",
      round(2 * 82 * 1.44 / 9.0, 1) == 26.2 and round(2 * 82 * 1.44 / 8.95, 1) == 26.4 and round(math.sqrt(2 * 3657 * 8.95) / 197.327, 3) == 1.297
      and round(F7(9.0, 2 * 82 * 1.44 / 8.95) / (2 * 82 * 1.44 / 8.95), 3) == 0.473 and round(gPo, 1) == 16.2 and round(math.log(2) / (1e21 * math.exp(-2 * gPo)) * 1e8) == 8)
check("7 ステップ5 f ≈ v/(2R)：30 MeV の α で v/c ≈ 0.13、f ≈ 2e21 /s", round(math.sqrt(2 * 30 / 3727.4), 2) == 0.13 and round(math.sqrt(2 * 30 / 3727.4) * 3e23 / (2 * 9.3) / 1e21) == 2)
check("7 式を読む Q を 1% 大きく：ΔG ≈ 0.41、e^(0.82) ≈ 2.3", round(gU - G7(4.270 * 1.01, 90, mu238, 9.3), 2) == 0.41 and round(math.exp(0.82), 1) == 2.3)
# 図7.2 の点（半減期の値と WKB の見積もり）
ga = [("232Th", 232, 90, 4.082, 1.405e10 * 3.156e7, 17.65, 17.55), ("238U", 238, 92, 4.270, 4.468e9 * 3.156e7, 17.15, 17.06), ("234U", 234, 92, 4.858, 2.455e5 * 3.156e7, 12.89, 12.63),
      ("230Th", 230, 90, 4.770, 7.54e4 * 3.156e7, 12.38, 12.18), ("226Ra", 226, 88, 4.871, 1600 * 3.156e7, 10.70, 10.45), ("222Rn", 222, 86, 5.590, 3.8235 * 86400, 5.52, 5.27),
      ("218Po", 218, 84, 6.115, 3.098 * 60, 2.27, 1.87), ("214Po", 214, 84, 7.833, 164.3e-6, -3.78, -4.22), ("212Po", 212, 84, 8.954, 0.299e-6, -6.52, -7.13)]
okga = True
for nm, A, Z, Q, T, ly, lyp in ga:
    AD = A - 4; mu = 3727.379 * AD * 931.494 / (3727.379 + AD * 931.494); R = 1.2 * (AD**(1 / 3) + 4**(1 / 3))
    g = G7(Q, Z - 2, mu, R); pred = math.log10(math.log(2) / (1e21 * math.exp(-2 * g)))
    okga = okga and round(math.log10(T), 2) == ly and abs(pred - lyp) <= 0.011
check("7 図7.2 実際の log10 T½ と WKB の見積もり（R = 1.2(A′^(1/3)+4^(1/3))、f = 1e21）", okga)
check("7 図7.2 Z′/√Q：U238 43.55、Po212 27.40", round(90 / math.sqrt(4.270), 2) == 43.55 and round(82 / math.sqrt(8.954), 2) == 27.40)
Q226 = (226.025410 - 222.017578 - 4.002603) * u7
check("7 確認問題7.1(1)(2) Ra226：Q ≈ 4.871、Tα ≈ 4.785、娘 ≈ 0.086 MeV", round(Q226, 3) == 4.871 and round(Q226 * 222 / 226, 3) == 4.785 and round(Q226 * 4 / 226, 3) == 0.086)
check("7 導入 U238 と Po212 の半減期の比 > 1e23", 4.468e9 * 3.156e7 / 0.299e-6 > 1e23)
check("7 深追い注意 Po210：見積もりより約 50 倍長い（約 45 倍）", 40 < 138.4 * 86400 / (math.log(2) / (1e21 * math.exp(-2 * G7(5.407, 82, 3727.379 * 206 * 931.494 / (3727.379 + 206 * 931.494), 1.2 * (206**(1 / 3) + 4**(1 / 3)))))) < 50)

check("7 確認問題7.1(3) 4.032980 − 238.050788 + 234.043601 = 0.025793 u", round(4.032980 - 238.050788 + 234.043601, 6) == 0.025793)
check("7 確認問題7.3(1)(2)(3) 236.2、R/b ≈ 0.341、arccos√0.341 ≈ 0.947、√(0.341·0.659) ≈ 0.474、e^(−32.4) ≈ 8.5e-15、T½ ≈ 8e-8",
      round(2 * 82 * 1.440, 1) == 236.2 and round(9.0 / 26.4, 3) == 0.341 and round(math.acos(math.sqrt(0.341)), 3) == 0.947 and round(math.sqrt(0.341 * 0.659), 3) == 0.474
      and round(math.exp(-32.4) * 1e15, 1) == 8.5 and round(math.log(2) / 8.5e6 * 1e8) == 8)
th0 = sp.Symbol('theta0', positive=True)
check("7 確認問題7.2(1) 2b∫sin²θ dθ = b(θ0 − sinθ0 cosθ0)", sp.simplify(2 * bs * sp.integrate(sp.sin(ths)**2, (ths, 0, th0)) - bs * (th0 - sp.sin(th0) * sp.cos(th0))) == 0)


# ── 第8節 β崩壊とニュートリノ ──
check("8 例題 中性子 Q = 939.565 − 938.272 − 0.511 ≈ 0.782 MeV", round(939.565 - 938.272 - 0.511, 3) == 0.782)
check("8 例題 H3：0.000020 u、18.6 keV", round(3.016049 - 3.016029, 6) == 0.000020 and round(0.000020 * 931.494 * 1000, 1) == 18.6)
check("8 ステップ1 β+ は電子2個分 1.022 MeV 不利", round(2 * 0.511, 3) == 1.022)
Tt, Qt, mt, cc8 = sp.symbols('T Q m c', positive=True)
pp8 = sp.sqrt(Tt * (Tt + 2 * mt * cc8**2)) / cc8
check("8 ステップ4・確認問題8.3(1) p dp = E dT/c²", sp.simplify(pp8 * sp.diff(pp8, Tt) - (Tt + mt * cc8**2) / cc8**2) == 0)
check("8 ステップ5・確認問題8.3(2) ∫T²(Q−T)² dT = Q⁵/30", sp.simplify(sp.integrate(Tt**2 * (Qt - Tt)**2, (Tt, 0, Qt)) - Qt**5 / 30) == 0)
check("8 確認問題8.3(3) 平均 Q/2", sp.simplify(sp.integrate(Tt**3 * (Qt - Tt)**2, (Tt, 0, Qt)) / sp.integrate(Tt**2 * (Qt - Tt)**2, (Tt, 0, Qt)) - Qt / 2) == 0)
check("8 ステップ5 Q が2倍で半減期 1/32", 2**5 == 32)
def nsp(T, Q, m=0.511):
    if T <= 0 or T >= Q: return 0.0
    return math.sqrt(T * (T + 2 * m)) * (T + m) * (Q - T)**2
pk5 = max((i / 1000 for i in range(1, 1000)), key=lambda x: nsp(x * 5.0, 5.0))
pk156 = max((i / 1000 for i in range(1, 1000)), key=lambda x: nsp(x * 0.156, 0.156))
check("8 図8.1 Q = 5 MeV の山は T/Q ≈ 0.45（1/2 に近い）、0.156 MeV は ≈ 0.23", abs(pk5 - 0.454) < 0.01 and abs(pk156 - 0.225) < 0.01)
check("8 確認問題8.1(1) C14：0.000168 u → 0.156 MeV", round(14.003242 - 14.003074, 6) == 0.000168 and round(0.000168 * 931.494, 3) == 0.156)
dF = 18.000938 - 17.999161
check("8 確認問題8.1(2) F18：0.001777 u → 1.655 MeV、β+ 0.633 MeV、電子捕獲 1.655 MeV", round(dF, 6) == 0.001777 and round(dF * 931.494, 3) == 1.655 and round(dF * 931.494 - 1.022, 3) == 0.633)
dKCa = 39.963998 - 39.962591; dKAr = 39.963998 - 39.962383
check("8 確認問題8.1(3) K40：β− 1.311、電子捕獲 1.504、β+ 0.482 MeV > 0",
      round(dKCa, 6) == 0.001407 and round(dKCa * 931.494, 3) == 1.311 and round(dKAr, 6) == 0.001615 and round(dKAr * 931.494, 3) == 1.504 and round(dKAr * 931.494 - 1.022, 3) == 0.482)
pc8 = math.sqrt(0.782 * (0.782 + 2 * 0.511))
check("8 確認問題8.2(2) 電子 pc ≈ 1.19 MeV、陽子 ≈ 0.75 keV、Q の約 1/1000", round(pc8, 2) == 1.19 and round(pc8**2 / (2 * 938.27) * 1000, 2) == 0.75 and round(0.782 / (pc8**2 / (2 * 938.27)), -2) == 1000)
check("8 確認問題8.2(3) 18.6 keV − 1 eV = 18.5990 keV", round(18.6 - 0.001, 4) == 18.599)


# ── 第9節 γ崩壊 ──
check("9 ステップ1・確認問題9.1(2) Ni60 の 1.333 MeV の反跳 ≈ 16 eV", round(1.333**2 / (2 * 59.93 * 931.494) * 1e6) == 16)
check("9 図9.1 2.506 − 1.333 = 1.173 MeV", round(2.506 - 1.333, 3) == 1.173)
def allowedL(Ji, Jf, pi_change):
    out = []
    for L in range(max(abs(Ji - Jf), 1), Ji + Jf + 1):
        out.append(("E" if ((-1)**L == (-1 if pi_change else 1)) else "M") + str(L))
    return out
check("9 ステップ3・確認問題9.1(1) 4+→2+：E2 M3 E4 M5 E6、2+→0+：E2", allowedL(4, 2, False) == ["E2", "M3", "E4", "M5", "E6"] and allowedL(2, 0, False) == ["E2"])
check("9 例題 11/2−→3/2+ の最小の L は 4 で M4（パリティが変わる）", min(range(1, 8), key=lambda L: L if abs(5.5 - 1.5) <= L <= 7 else 99) == 4 and (-1)**(4 + 1) == -1)
w9 = 1 / 6.582e-22; k9 = 1 / 197.3; AE1 = 4 / 3 / 137 * w9 * (k9 * 5)**2
check("9 ステップ4・確認問題9.2(2) ω ≈ 1.5e21、kR ≈ 0.025、A(E1) ≈ 9.5e15 ≈ 1e16 /s、寿命 ≈ 1.1e-16 s",
      round(w9 / 1e21, 1) == 1.5 and round(k9 * 5, 3) == 0.025 and round(AE1 / 1e15, 1) == 9.5 and round(1 / AE1 * 1e16, 1) == 1.1)
om_, e_, R_, eps_, hb9, c9 = sp.symbols('omega e R epsilon0 hbar c', positive=True)
check("9 ステップ4・確認問題9.2(1) ω³e²R²/(3πε0ℏc³) = (4/3)(e²/(4πε0ℏc)) ω (ωR/c)²",
      sp.simplify(om_**3 * e_**2 * R_**2 / (3 * sp.pi * eps_ * hb9 * c9**3) - sp.Rational(4, 3) * e_**2 / (4 * sp.pi * eps_ * hb9 * c9) * om_ * (om_ * R_ / c9)**2) == 0)
check("9 確認問題9.2(3) E2：A ≈ 6e12 /s、寿命 ≈ 1.6e-13 s", round(AE1 * (k9 * 5)**2 / 1e12) == 6 and round(1 / (AE1 * (k9 * 5)**2) * 1e13, 1) == 1.6)
lM4 = 4.5e-6 * 137**2 * 0.662**9
check("9 例題 M4：λ ≈ 2.1e-3 /s、半減期 ≈ 340 s、実際 153 s", round(lM4 * 1e3, 1) == 2.1 and round(math.log(2) / lM4, -1) == 340 and round(2.55 * 60) == 153)
lE1 = 1.0e14 * 137**(2 / 3) * 0.6617**3
check("9 確認問題9.3(2) E1：137^(2/3) ≈ 26.6、0.6617³ ≈ 0.290、λ ≈ 7.7e14、半減期 ≈ 9e-16 s、M4 との比 > 1e17",
      round(137**(2 / 3), 1) == 26.6 and round(0.6617**3, 3) == 0.290 and round(lE1 / 1e14, 1) == 7.7 and round(math.log(2) / lE1 * 1e16) == 9 and (math.log(2) / lM4) / (math.log(2) / lE1) > 1e17)
check("9 確認問題9.3(1) 661.7 − 37.4 = 624.3 keV", round(661.7 - 37.4, 1) == 624.3)
rec57 = 0.0144**2 / (2 * 57 * 931.494) * 1e6; wid57 = 6.582e-16 / 142e-9
check("9 確認問題9.3(3) Fe57：反跳 ≈ 1.95e-3 eV、幅 ≈ 4.6e-9 eV、比 ≈ 4e5", round(rec57 * 1e3, 2) == 1.95 and round(wid57 * 1e9, 1) == 4.6 and round(rec57 / wid57, -5) == 4e5)
check("9 ステップ3 M1/E1（A = 100）≈ 1/40（10〜100 分の1）", 10 < (1e14 * 100**(2 / 3)) / 5.6e13 < 100)
check("9 図9.2 A = 100、E = 3 MeV：E1 16.8、M1 15.2、E2 12.9、E3 8.9、E4 4.7、M4 2.9",
      round(math.log10(1e14 * 100**(2 / 3) * 27), 1) == 16.8 and round(math.log10(5.6e13 * 27), 1) == 15.2 and round(math.log10(7.3e7 * 100**(4 / 3) * 3**5), 1) == 12.9
      and round(math.log10(34 * 1e4 * 3**7), 1) == 8.9 and round(math.log10(1.1e-5 * 100**(8 / 3) * 3**9), 1) == 4.7 and round(math.log10(4.5e-6 * 1e4 * 3**9), 1) == 2.9)


# ── 第10節 核分裂と核融合 ──
u10 = 931.494; mn10 = 1.008665
Qf = (235.043930 + mn10 - 140.914403 - 91.926173 - 3 * mn10) * u10
check("10 ステップ1・確認問題10.1(1) n + U235 → Ba141 + Kr92 + 3n：Q ≈ 173 MeV（0.186024 u）",
      round(Qf) == 173 and round(235.043930 + mn10 - 140.914403 - 91.926173 - 3 * mn10, 6) == 0.186024)
check("10 ステップ1 236 × 0.9 ≈ 210 MeV", round(236 * 0.9, -1) == 210)
eps_, ES_, EC_ = sp.symbols('epsilon E_S E_C', positive=True)
check("10 ステップ2 ΔE = E_S(2/5)ε² − E_C(1/5)ε² = (ε²/5)(2E_S − E_C)", sp.simplify(ES_ * sp.Rational(2, 5) * eps_**2 - EC_ * sp.Rational(1, 5) * eps_**2 - eps_**2 / 5 * (2 * ES_ - EC_)) == 0)
check("10 ステップ2 2a_S/a_C ≈ 50、U238 の Z²/A ≈ 35.6", round(2 * 17.8 / 0.711) == 50 and round(92**2 / 238, 1) == 35.6)
Sn236 = (235.043930 + mn10 - 236.045568) * u10; Sn239 = (238.050788 + mn10 - 239.054293) * u10
check("10 ステップ2・確認問題10.1(3) 励起 6.5 MeV と 4.8 MeV", round(Sn236, 1) == 6.5 and round(Sn239, 1) == 4.8)
E1g = 6.022e23 / 235 * 200 * 1.602e-13
check("10 確認問題10.1(2) 1 g で 8.2e10 J、石炭 2.7 t", round(E1g / 1e10, 1) == 8.2 and round(E1g / 3e7 / 1000, 1) == 2.7)
check("10 確認問題10.2(1) 1.001^10 ≈ 1.01、1.001^10000 ≈ 2.2e4", round(1.001**10, 2) == 1.01 and round(1.001**10000 / 1e4, 1) == 2.2)
fis = 3e9 / (200 * 1.602e-13)
check("10 確認問題10.2(2) 9.4e19 回/s、1日 3.2 kg（3.2e3 g）", round(fis / 1e19, 1) == 9.4 and round(fis * 86400 / (6.022e23 / 235) / 1e3, 1) == 3.2)
check("10 確認問題10.2(3) 1 − 1/2.43 ≈ 0.59", round(1 - 1 / 2.43, 2) == 0.59)
check("10 ステップ4 D+T：28.30 − 2.22 − 8.48 = 17.6、4/5 で 14.1 MeV、核子あたり 3.5、ウラン 200/236 ≈ 0.85",
      round(28.30 - 2.22 - 8.48, 1) == 17.6 and round(17.6 * 4 / 5, 1) == 14.1 and round(17.6 / 5, 1) == 3.5 and round(200 / 236, 2) == 0.85)
check("10 ステップ4 4M(H) − M(He4) → 26.7 MeV", round((4 * 1.007825 - 4.002603) * u10, 1) == 26.7)
pa, pb = sp.symbols('p_a p_b', positive=True)
mA, mB, Qd = sp.symbols('m_alpha m_n Q', positive=True)
Tn = sp.Symbol('T_n', positive=True)
# 運動量の大きさが等しい → T ∝ 1/m、T_n = Q m_He/(m_He + m_n) = Q·4/5
check("10 確認問題10.3(1) 中性子は Q·4/(4+1) = 4Q/5", sp.Rational(4, 5) == sp.Rational(4, 4 + 1))
R10 = 1.2 * (2**(1 / 3) + 3**(1 / 3))
check("10 ステップ5 D と T：R ≈ 3.2 fm、障壁 ≈ 0.44 MeV、kT(1.5e7 K) ≈ 1.3 keV", round(R10, 1) == 3.2 and round(1.44 / R10, 2) == 0.44 and round(8.617e-5 * 1.5e7 / 1000, 1) == 1.3)
EG = 2 * 469.1 * (math.pi / 137.036)**2 * 1000
check("10 ステップ5・確認問題10.3(2) pp の E_G ≈ 493 keV", round(EG) == 493)
kT10 = 8.617e-5 * 1.5e7 / 1000
E0 = (493 * kT10**2 / 4)**(1 / 3)
check("10 ステップ6・確認問題10.3(2) E0 = (493·1.29²/4)^(1/3) ≈ 5.9 keV、E0/kT ≈ 4.6", round((493 * 1.29**2 / 4)**(1 / 3), 1) == 5.9 and round(E0, 1) == 5.9 and round(E0 / kT10, 1) == 4.6)
Ev, kTs, EGs = sp.symbols('E kT E_G', positive=True)
fE = Ev / kTs + sp.sqrt(EGs / Ev)
E0s = (EGs * kTs**2 / 4)**sp.Rational(1, 3)
check("10 確認問題10.3(3) f'(E0) = 0、f(E0) = 3E0/kT", sp.simplify(sp.diff(fE, Ev).subs(Ev, E0s)) == 0 and sp.simplify(fE.subs(Ev, E0s) - 3 * E0s / kTs) == 0)
He_s = 3.83e26 / (26.2 * 1.602e-13)
check("10 例題 26.2 MeV = 4.20e-12 J、He 9.1e37 /s、ν 1.8e38 /s、6.5e14 /m²s = 6.5e10 /cm²s",
      round(26.2 * 1.602e-13 * 1e12, 2) == 4.20 and round(He_s / 1e37, 1) == 9.1 and round(2 * He_s / 1e38, 1) == 1.8
      and round(2 * He_s / (4 * math.pi * 1.50e11**2) / 1e14, 1) == 6.5)
check("10 図10.2 積の山は E/kT ≈ 4.6（E_G = 493.1、kT = 1.2925）",
      abs(max((i / 100 for i in range(50, 1200)), key=lambda x: math.exp(-x - math.sqrt(493.1 / (x * 1.2925)))) - 4.57) < 0.02)
check("10 よくある誤解 kT は障壁の 1/100 以下（1.3 keV と 0.44 MeV）、1 億度で 8.6 keV", 1.3 / 440 < 0.01 and round(8.617e-5 * 1e8 / 1000, 1) == 8.6)


# ── 巻の前後（入口テスト・到達テスト） ──
E1 = 500 + 0.511
pc1 = math.sqrt(E1**2 - 0.511**2)
check("入口1 p c ≈ E − 0.26 keV（(m c²)²/2E）；一様な球 U = (3/5)·64·1.440/3.0 ≈ 18.4 MeV",
      round((E1 - pc1) * 1e6) == 261 and round((E1 - pc1) * 1e6) == round(0.511**2 / (2 * E1) * 1e6) and round(0.6 * 64 * 1.44 / 3.0, 1) == 18.4)
aa = sp.Symbol('a', positive=True)
ft = sp.simplify(4 * sp.pi / qq * sp.integrate(sp.exp(-rr / aa) * sp.sin(qq * rr), (rr, 0, sp.oo)))
check("入口2 e^(−r/a)/r のフーリエ変換 4π/(q² + 1/a²)", sp.simplify(ft - 4 * sp.pi / (qq**2 + 1 / aa**2)) == 0)
xi = sp.Symbol('xi', positive=True)
check("入口3 −ξ cot ξ > 0 には ξ > π/2（ξ = 1.5 で負、1.6 で正）", float(-1.5 / math.tan(1.5)) < 0 and float(-1.6 / math.tan(1.6)) > 0)
LS = lambda j, l, s: (j * (j + 1) - l * (l + 1) - s * (s + 1)) / 2
check("入口4 N = 2 は l = 2, 0 で 5 + 1 = 6；l = 2 で L·S/ℏ² = 1（j = 5/2）、−3/2（j = 3/2）",
      (2 + 1) * (2 + 2) // 2 == 6 and LS(2.5, 2, 0.5) == 1 and LS(1.5, 2, 0.5) == -1.5)
G5 = math.sqrt(2 * 938 * 10) * 3.0 / 197.3
check("入口5 ℏ/τ ≈ 6.6e-4 eV；厚さ 3.0 fm で G ≈ 2.08、e^(−2G) ≈ 0.016、2G ≈ 4.2（> 1 の厚い障壁）；e^(−6.0/1.3) ≈ 0.010",
      round(6.58e-16 / 1e-12 * 1e4, 1) == 6.6 and round(G5, 2) == 2.08 and round(math.exp(-2 * G5), 3) == 0.016 and round(2 * G5, 1) == 4.2
      and 2 * G5 > 1 and round(math.exp(-6.0 / 1.3), 3) == 0.010)
# 到達テスト
R58 = 1.2 * 58**(1 / 3); k58 = 400 / 197.3; q58 = 4.49 / R58
th58 = 2 * math.degrees(math.asin(q58 / (2 * k58)))
check("到達1 R = 4.645 fm、k = 2.027 fm⁻¹、q = 0.967 fm⁻¹、sin(θ/2) = 0.238、θ ≈ 27.6°；n ≈ 0.138 fm⁻³；接触 6.55 fm、12.3 MeV",
      round(R58, 3) == 4.645 and round(k58, 3) == 2.027 and round(q58, 3) == 0.967 and round(q58 / (2 * k58), 3) == 0.238
      and round(th58, 1) == 27.6 and round(3 / (4 * math.pi * 1.2**3), 3) == 0.138
      and round(R58 + 1.2 * 4**(1 / 3), 2) == 6.55 and round(2 * 28 * 1.44 / (R58 + 1.2 * 4**(1 / 3)), 1) == 12.3)
check("到達1(2) n = A/(4πR³/3) は A によらない（R = 1.2A^(1/3)）",
      sp.simplify(sp.Symbol('A', positive=True) / (sp.Rational(4, 3) * sp.pi * (sp.Rational(6, 5) * sp.Symbol('A', positive=True)**sp.Rational(1, 3))**3)
                  - 3 / (4 * sp.pi * sp.Rational(6, 5)**3)) == 0)
aV2, aS2, aC2, aA2, aP2 = 15.75, 17.8, 0.711, 23.7, 11.2


def Bsemf(A, Z):
    N = A - Z
    d = aP2 / math.sqrt(A) if (Z % 2 == 0 and N % 2 == 0) else (-aP2 / math.sqrt(A) if (Z % 2 == 1 and N % 2 == 1) else 0)
    return aV2 * A - aS2 * A**(2 / 3) - aC2 * Z * (Z - 1) / A**(1 / 3) - aA2 * (A - 2 * Z)**2 / A + d


check("到達2(1) 炭素12：0.098940 u、92.16 MeV、7.68 MeV",
      round(6 * 1.007825 + 6 * 1.008665 - 12, 6) == 0.098940 and round(0.098940 * 931.494, 2) == 92.16 and round(0.098940 * 931.494 / 12, 2) == 7.68)
check("到達2(2) スズ120：433.05・353.16・79.00・1.02、B ≈ 1025.8（実際 1020.5、差 5.3、0.5%）",
      round(aS2 * 120**(2 / 3), 2) == 433.05 and round(aC2 * 50 * 49 / 120**(1 / 3), 2) == 353.16 and round(aA2 * 400 / 120, 2) == 79.00
      and round(aP2 / math.sqrt(120), 2) == 1.02 and round(Bsemf(120, 50), 1) == 1025.8 and round(1890.00 - 433.05 - 353.16 - 79.00 + 1.02, 1) == 1025.8 and round(Bsemf(120, 50) - 1020.5, 1) == 5.3
      and round((Bsemf(120, 50) - 1020.5) / 1020.5 * 100, 1) == 0.5)
dnH = (1.008665 - 1.007825) * 931.494
check("到達2(3) Z0(64) ≈ 28.6；B = 566.521・564.136・564.032；Cu − Zn ≈ 0.68、Cu − Ni ≈ 1.60（対の項なしで −2.12、−1.20）",
      round(32 / 1.12, 1) == 28.6 and round(Bsemf(64, 28), 3) == 566.521 and round(Bsemf(64, 29), 3) == 564.136 and abs(Bsemf(64, 30) - 564.032) < 0.001
      and round(0.711 * 189, 3) == 134.379 and round(0.711 * 203, 3) == 144.333 and round(23.7 * 36 / 64, 3) == 13.331 and round(1008.0 - 284.8 - 154.643 - 5.925 + 1.4, 3) == 564.032
      and round(dnH, 3) == 0.782 and round(0.782 - 564.136 + 564.032, 2) == 0.68 and round(-0.782 - 564.136 + 566.521, 2) == 1.60
      and round(dnH - Bsemf(64, 29) + Bsemf(64, 30), 2) == 0.68
      and round(-dnH - Bsemf(64, 29) + Bsemf(64, 28), 2) == 1.60 and round(dnH - Bsemf(64, 29) + Bsemf(64, 30) - 2.8, 2) == -2.12
      and round(-dnH - Bsemf(64, 29) + Bsemf(64, 28) - 2.8, 2) == -1.20 and aP2 / 8 == 1.4)
mu3 = sp.Symbol('mu', positive=True)
phi3 = sp.exp(-mu3 * rr) / (4 * sp.pi * rr)
check("到達3(1) 到達距離 π 1.41 fm、ρ 0.255 fm", round(197.3 / 139.6, 2) == 1.41 and round(197.3 / 775, 3) == 0.255)
check("到達3(2) (1/r)(rφ)'' = μ²φ", sp.simplify(sp.diff(rr * phi3, rr, 2) / rr - mu3**2 * phi3) == 0)
check("到達3(3) (μ²/(4k² + μ²))² ≈ 0.11（μ² = 0.503）", round(0.709**2, 3) == 0.503 and round((0.503 / 1.503)**2, 2) == 0.11)
kap4 = math.sqrt(2 * 469.5 * 2.224) / 197.3
check("到達4 V0min ≈ 31.6；κ ≈ 0.2316、cot 1.799 ≈ −0.2322、K cot Ka ≈ −0.2321、V0 ≈ 43.6 MeV、1/κ ≈ 4.32 fm",
      round(math.pi**2 * 197.3**2 / (8 * 469.5 * 1.8**2), 1) == 31.6 and round(math.sqrt(2 * 469.5 * 2.224), 2) == 45.70 and round(kap4, 4) == 0.2316
      and round(1 / math.tan(1.799), 4) == -0.2322 and round(1.799 / 1.8 / math.tan(1.799), 4) == -0.2321 and round(0.9994 * -0.2322, 4) == -0.2321
      and abs(1.799 / 1.8 / math.tan(1.799) + kap4) / kap4 < 0.005
      and round(197.3 * 1.799 / 1.8, 2) == 197.19 and round(197.19**2 / 939.0, 2) == 41.41 and round(41.41 + 2.224, 1) == 43.6 and round(1 / kap4, 2) == 4.32)
check("到達5 調和振動子 2・6・12 → 2・8・20、20 + 8 = 28；Sn(40Ca) ≈ 15.63、Sn(41Ca) ≈ 8.36 MeV",
      [(N + 1) * (N + 2) for N in range(3)] == [2, 6, 12] and np.cumsum([2, 6, 12]).tolist() == [2, 8, 20] and 20 + 8 == 28
      and round((38.970710 + 1.008665 - 39.962591) * 931.494, 2) == 15.63 and round((39.962591 + 1.008665 - 40.962278) * 931.494, 2) == 8.36)
N131 = 1.0e-6 / 131 * 6.022e23; l131 = math.log(2) / (8.02 * 86400)
check("到達6(1) N ≈ 4.60e15、λ ≈ 1.00e-6 /s、4.6e9 Bq", round(N131 / 1e15, 2) == 4.60 and round(l131 * 1e6, 2) == 1.00 and round(N131 * l131 / 1e9, 1) == 4.6)
check("到達6(2) 1600/4.47e9 ≈ 3.58e-7、×226/238 ≈ 3.40e-7、0.34 mg",
      round(1600 / 4.47e9 * 1e7, 2) == 3.58 and round(1600 / 4.47e9 * 226 / 238 * 1e7, 2) == 3.40 and round(1600 / 4.47e9 * 226 / 238 * 1e6, 2) == 0.34)
c6 = math.pi * 82 / 137.0
G218 = c6 * math.sqrt(7318 / 6.115); G214 = c6 * math.sqrt(7318 / 7.833)


def Gfull6(Q, Ad):
    R6 = 1.2 * (Ad**(1 / 3) + 4**(1 / 3)); b6 = 2 * 82 * 1.440 / Q; x6 = R6 / b6
    return math.sqrt(2 * 3659 * Q) * b6 / 197.3 * (math.acos(math.sqrt(x6)) - math.sqrt(x6 * (1 - x6))), x6


g1, x1 = Gfull6(6.115, 214); g2, x2 = Gfull6(7.833, 210)
check("到達6(3) 1.880、G ≈ 65.05・57.47、差 7.57、e^15.1 ≈ 4e6；実際 1.1e6；R/b 0.2〜0.3、G 26.5・19.5、比 ≈ 1.2e6",
      round(c6, 3) == 1.880 and round(G218, 2) == 65.05 and round(G214, 2) == 57.47 and round(G218 - G214, 2) == 7.57
      and round(math.exp(2 * (G218 - G214)) / 1e6) == 4 and round(186 / 1.64e-4 / 1e6, 1) == 1.1 and round(3.10 * 60) == 186
      and 0.2 < x1 < 0.3 and 0.2 < x2 < 0.31 and round(g1, 1) == 26.5 and round(g2, 1) == 19.5 and round(math.exp(2 * (g1 - g2)) / 1e6, 1) == 1.2)
Tq, Qq, tt = sp.symbols('T Q t', positive=True)
check("到達7(1) Q(β−) ≈ 0.579、Q(EC) ≈ 1.675、Q(β+) ≈ 0.653 MeV",
      round((63.929764 - 63.929142) * 931.494, 3) == 0.579 and round((63.929764 - 63.927966) * 931.494, 3) == 1.675
      and round((63.929764 - 63.927966) * 931.494 - 1.022, 3) == 0.653)
check("到達7(2) T²(Q − T)² の平均 Q/2；√T(Q − T)² の積分 (16/105)Q^(7/2)",
      sp.simplify(sp.integrate(Tq**3 * (Qq - Tq)**2, (Tq, 0, Qq)) / sp.integrate(Tq**2 * (Qq - Tq)**2, (Tq, 0, Qq)) - Qq / 2) == 0
      and sp.simplify(sp.integrate(sp.sqrt(Tq) * (Qq - Tq)**2, (Tq, 0, Qq)) - sp.Rational(16, 105) * Qq**sp.Rational(7, 2)) == 0
      and sp.integrate(sp.sqrt(tt) * (1 - tt)**2, (tt, 0, 1)) == sp.Rational(16, 105))
lE2 = 7.3e7 * 60**(4 / 3) * 1.333**5
check("到達7(3) 60^(4/3) ≈ 234.9、1.333^5 ≈ 4.209、λ ≈ 7.2e10 /s、寿命 ≈ 1.4e-11 s",
      round(60**(4 / 3), 1) == 234.9 and round(1.333**5, 3) == 4.209 and round(lE2 / 1e10, 1) == 7.2 and round(1 / lE2 * 1e11, 1) == 1.4)
check("到達8(1) 38.19・679.8・973.8；0.260・0.370；176.7・360.3、約 184 MeV",
      round(236**(2 / 3), 2) == 38.19 and round(17.8 * 236**(2 / 3), 1) == 679.8 and round(236**(1 / 3), 3) == 6.180 and 92**2 == 8464
      and round(0.711 * 8464 / 236**(1 / 3), 1) == 973.8 and round(2**(1 / 3) - 1, 3) == 0.260 and round(1 - 2**(-2 / 3), 3) == 0.370
      and round((2**(1 / 3) - 1) * 679.8, 1) == 176.7 and round((1 - 2**(-2 / 3)) * 973.8, 1) == 360.3 and round(0.370 * 973.8, 1) == 360.3 and round(360.3 - 176.7) == 184
      and sp.simplify(2 * sp.Rational(1, 2)**sp.Rational(2, 3) - 2**sp.Rational(1, 3)) == 0
      and sp.simplify(2 * sp.Rational(1, 4) / sp.Rational(1, 2)**sp.Rational(1, 3) - 2**sp.Rational(-2, 3)) == 0)
check("到達8(2) D + D → 3He + n：7.718 − 4.448 = 3.270 MeV", round(7.718 - 2 * 2.224, 3) == 3.270)
mD, mT = 1875.613, 2808.921  # 重陽子・三重陽子（原子核）の静止エネルギー MeV
EGdt = 2 * 1125 * 0.02293**2
check("到達8(3) μc² = mD·mT/(mD + mT) ≈ 1125 MeV（原子核の質量から。第10節の 469・866 MeV と同じ出し方）、π/137 = 0.02293、E_G ≈ 1.183 MeV、E0 ≈ 30.9 keV（約3kT）",
      round(mD * mT / (mD + mT)) == 1125 and round(math.pi / 137.0, 5) == 0.02293 and round(EGdt, 3) == 1.183
      and round((1183 * 100 / 4)**(1 / 3), 1) == 30.9 and round(1183 * 100 / 4 / 1e4, 2) == 2.96 and round((1183 * 100 / 4)**(1 / 3) / 10) == 3)

# ── 審査の案で入った数（役7で足した） ─────────────────────
check("2 例題 ⁵⁶Fe：A^(1/3) = 3.826、A^(2/3) = 14.637、体積の項 15.8×56 と表面の項 17.8×14.637 ≈ 260.5",
      round(56**(1 / 3), 3) == 3.826 and round(56**(2 / 3), 3) == 14.637 and round(17.8 * 14.637, 1) == 260.5)
check("3 核力の性質：1 fm 離れた陽子どうしのクーロンのポテンシャルエネルギー 1.440 MeV·fm / 1 fm ≈ 1.44 MeV（8 MeV より小さい）", round(1.440 / 1.0, 2) == 1.44 and 1.44 < 8)
kap = math.sqrt(2 * 469.5 * 2.224) / 197.3
check("4 ステップ4 1/κ ≈ 4.3 fm（井戸の幅 2 fm の2倍ほど）、1.2×2^(1/3) ≈ 1.5 fm、Ka ≈ 1.8 で (ℏK)²/(2μ) ≈ 34 MeV、陽子の g 因子 5.586 = 2×2.793",
      round(1 / kap, 1) == 4.3 and round(1.2 * 2**(1 / 3), 1) == 1.5 and round((197.3 * 1.8 / 2.0)**2 / (2 * 469.5)) == 34 and round(2 * 2.793, 3) == 5.586)
check("5 ℏω ≈ 41A^(−1/3) MeV：¹⁶O で約 16、²⁰⁸Pb で 41/5.925 ≈ 6.9（約 7）MeV。5.3(3) の差 7.37 − 3.94 = 3.43 MeV はその半分ほど",
      round(41 / 16**(1 / 3)) == 16 and round(208**(1 / 3), 3) == 5.925 and round(41 / 5.925, 1) == 6.9 and round(7.37 - 3.94, 2) == 3.43 and 0.4 < 3.43 / 6.9 < 0.6)
states = lambda N: sum(2 * (2 * l + 1) for l in range(N % 2, N + 1, 2))
cum = [sum(states(n) for n in range(N)) for N in range(8)]
check("5 確認問題5.2(1)(3)：殻ごとの状態の数 2・6・12・20・30、殻 N−1 までの和 20・40・70・112 に 2N+2（8・10・12・14）を足して 28・50・82・126",
      [states(N) for N in range(5)] == [2, 6, 12, 20, 30] and cum[1:4] == [2, 8, 20] and [cum[N] for N in (3, 4, 5, 6)] == [20, 40, 70, 112]
      and [cum[N] + 2 * N + 2 for N in (3, 4, 5, 6)] == [28, 50, 82, 126])
check("6 よくある誤解：同じ数ならラジウム226（1600 年）はウラン238（4.47×10⁹ 年）の約 280 万倍の放射能",
      round(4.47e9 / 1600 / 1e4) == 279)
check("6 確認問題6.1(2)(3)：τ = 8.02/0.693 ≈ 11.6 日、2^(−30/8.02) ≈ 0.075（約 7.5%）；(400 ± 20)/100 s = (4.0 ± 0.2) s⁻¹",
      round(8.02 / 0.693, 1) == 11.6 and round(30 / 8.02, 2) == 3.74 and round(2**(-30 / 8.02), 3) == 0.075 and math.sqrt(400) == 20)
check("7 ステップ4：G の2つの項は Z'/√Q の1次式。b ∝ 1/Q なので 2つめの項 2√(2mQRb)/ℏ は Q によらない（Qb = 2Z'·1.440 MeV·fm）",
      sp.simplify(sp.sqrt(sp.Symbol('Q') * (2 * sp.Symbol('Zp') * sp.Rational(1440, 1000) / sp.Symbol('Q'))) - sp.sqrt(2 * sp.Symbol('Zp') * sp.Rational(1440, 1000))) == 0)
check("7 例題：e^(−2×44.0) ≈ 6.1×10⁻³⁹、λ ≈ 10²¹×6.1×10⁻³⁹ = 6.1×10⁻¹⁸ s⁻¹、T½ = ln2/λ ≈ 1.1×10¹⁷ s ≈ 36 億年",
      round(math.exp(-88.0) / 1e-39, 1) == 6.1 and round(math.log(2) / 6.1e-18 / 1e17, 1) == 1.1 and round(math.log(2) / 6.1e-18 / 3.156e7 / 1e8) == 36)
check("7 例題の後：ポロニウム212 は 3.0×10⁻⁷ s、ウラン238（4.47×10⁹ 年）より約 5×10²³ 倍短い",
      round(4.47e9 * 3.156e7 / 3.0e-7 / 1e23) == 5)
check("7 確認問題7.3(3)：e^(−32.4) ≈ 8.5×10⁻¹⁵、λ ≈ 8.5×10⁶ s⁻¹、T½ ≈ 8×10⁻⁸ s；Z'/√Q は 90/√4.27 ≈ 43.6 から 82/√8.95 ≈ 27.4；e^(88.0−32.4) = e^55.6 ≈ 1.4×10²⁴；1.1×10¹⁷/8×10⁻⁸ ≈ 10²⁴",
      round(math.exp(-32.4) / 1e-15, 1) == 8.5 and round(math.log(2) / 8.5e6 / 1e-8) == 8 and round(90 / math.sqrt(4.27), 1) == 43.6
      and round(82 / math.sqrt(8.95), 1) == 27.4 and round(88.0 - 32.4, 1) == 55.6 and round(math.exp(55.6) / 1e24, 1) == 1.4
      and round(math.log10(1.1e17 / 8e-8)) == 24)
check("8 ステップ1：β⁺は電子2個分 2×0.511 = 1.022 MeV だけ不利。三重水素 3.016049 − 3.016029 = 0.000020 u → 18.6 keV",
      round(2 * 0.511, 3) == 1.022 and round(3.016049 - 3.016029, 6) == 0.000020 and round(0.000020 * 931.494e3, 1) == 18.6)
om2 = 2 / 6.582e-22
lE1 = 4 / 3 / 137 * 3.0e21 * 2.6e-3
check("9 確認問題9.2(2)(3)：E_γ = 2 MeV、R = 5 fm で kR = 10/197.3 ≈ 0.051、ω ≈ 3.0×10²¹ s⁻¹、(kR)² ≈ 2.6×10⁻³、λ(E1) ≈ 7.6×10¹⁶ s⁻¹（寿命 1.3×10⁻¹⁷ s、1 MeV の8倍）、λ(E2) ≈ 2×10¹⁴ s⁻¹（寿命 5×10⁻¹⁵ s）",
      round(10 / 197.3, 3) == 0.051 and round(om2 / 1e21, 1) == 3.0 and round((10 / 197.3)**2 / 1e-3, 1) == 2.6 and round(lE1 / 1e16, 1) == 7.6
      and round(1 / 7.6e16 / 1e-17, 1) == 1.3 and 2**3 == 8 and round(7.6e16 * 2.6e-3 / 1e14) == 2 and round(1 / 2e14 / 1e-15) == 5)
lBa = 1.0e14 * 137**(2 / 3) * 0.662**3
check("9 確認問題9.3(2)：E1 なら 1.0×10¹⁴×26.6×0.290 ≈ 7.7×10¹⁴ s⁻¹、半減期 ≈ 9×10⁻¹⁶ s、M4 の約 340 s の 10¹⁷ 分の1以下；2.55 分 = 153 s",
      round(137**(2 / 3), 1) == 26.6 and round(0.662**3, 3) == 0.290 and round(1.0e14 * 26.6 * 0.290 / 1e14, 1) == 7.7
      and round(math.log(2) / 7.7e14 / 1e-16) == 9 and 340 / 9e-16 > 1e17 and round(2.55 * 60) == 153)
EGpc = 2 * 866 * (6 * math.pi / 137)**2
check("10 確認問題10.3(2)：陽子と炭素12 の μc² = 938.27·11174.9/(938.27 + 11174.9) ≈ 866 MeV、E_G ≈ 32.8 MeV、E0 = (32800×1.29²/4)^(1/3) ≈ 13600^(1/3) ≈ 24 keV（陽子どうしは 493 keV と 5.9 keV）",
      round(938.27 * 11174.9 / (938.27 + 11174.9)) == 866 and round(EGpc, 1) == 32.8 and round(32800 * 1.29**2 / 4, -2) == 13600
      and round((32800 * 1.29**2 / 4)**(1 / 3)) == 24 and round((493 * 1.29**2 / 4)**(1 / 3), 1) == 5.9)
check("10 ステップ3：遅れて出る中性子 0.65% = 0.0065", abs(0.65 / 100 - 0.0065) < 1e-15)

print("すべて OK" if ok_all else "NG があります")
