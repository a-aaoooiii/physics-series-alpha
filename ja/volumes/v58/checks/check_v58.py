#!/usr/bin/env python3
"""第58巻「宇宙物理・天体物理」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v58/checks/check_v58.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math
from fractions import Fraction as Fr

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


G = 6.674e-11; c = 2.998e8; h = 6.626e-34; hbar = 1.0546e-34; kB = 1.381e-23; sigmaSB = 5.670e-8
mp = 1.6726e-27; me = 9.109e-31; amu = 1.6605e-27; eV = 1.602e-19
Msun = 1.989e30; Rsun = 6.957e8; Lsun = 3.828e26; Tsun = 5772
au = 1.496e11; pc = 3.086e16; ly = 9.461e15; yr = 3.156e7

# ── 第1節 天体の観測量 ──
arcsec = math.pi / (180 * 3600)
check("1 ステップ1 1秒角 = 4.848e-6 rad", rel(arcsec, 4.848e-6, 1e-3))
check("1 ステップ2・確認問題1.1(1) 1 pc = 2.063e5 au = 3.086e16 m = 3.26 光年",
      rel(1 / 4.848e-6, 2.063e5, 1e-3) and rel(au / arcsec, 3.086e16, 1e-3) and round(au / arcsec / ly, 2) == 3.26)
check("1 ステップ2 プロキシマ 1/0.768 ≈ 1.30 pc（4.2 光年）", round(1 / 0.768, 2) == 1.30 and round(1 / 0.768 * 3.26, 1) == 4.2)
check("1 ステップ3 太陽定数 L/(4π au²) ≈ 1361 W/m²", round(Lsun / (4 * math.pi * au**2)) == 1361)
check("1 ステップ4 1等の差は 100^(1/5) ≈ 2.512", round(100**0.2, 3) == 2.512)
check("1 ステップ4 m − M = 5 log10(d/10 pc)（F ∝ 1/d²）",
      all(abs((-2.5 * math.log10((10 / d)**2)) - 5 * math.log10(d / 10)) < 1e-12 for d in (1.3, 10, 2640.0)))
check("1 式を読む 太陽の絶対等級 −26.74 − 5 log10(4.848e-7) ≈ −26.74 + 31.57 = 4.83",
      round(-5 * math.log10(4.848e-7), 2) == 31.57 and round(-26.74 - 5 * math.log10(4.848e-7), 2) == 4.83)
check("1 ステップ5 太陽の λ_max ≈ 502 nm", round(2.898e-3 / 5772 * 1e9) == 502)
check("1 ステップ5 ベテルギウス √(1e5)(5772/3600)² ≈ 800（810）", 750 < math.sqrt(1e5) * (5772 / 3600)**2 < 850)
check("1 ステップ6 太陽・地球で M + m = a³/P²（au・年・M_sun）",
      rel((4 * math.pi**2 * au**3 / (G * Msun)) ** 0.5 / yr, 1.0, 0.003))
check("1 例題 シリウス：1/0.379 ≈ 2.64 pc、a = 7.50×2.64 ≈ 19.8 au、M ≈ 3.1 M_sun",
      round(1 / 0.379, 2) == 2.64 and round(7.50 * 2.64, 1) == 19.8 and round(19.8**3 / 50.1**2, 1) == 3.1)
check("1 確認問題1.1(2)(3) 10 pc ≈ 33 光年、p ≥ 0.0002″、5000 pc", round(10 * 3.26) == 33 and abs(0.00002 / 0.1 - 0.0002) < 1e-15 and round(1 / 0.0002) == 5000)
check("1 確認問題1.2(1) 10^0.4 ≈ 2.512、10等で 1e4", round(10**0.4, 3) == 2.512 and 10**(0.4 * 10) == 1e4)
check("1 確認問題1.2(2) シリウス M ≈ 1.43、太陽の約23倍",
      round(-1.46 - 5 * math.log10(0.264), 2) == 1.43 and round(-5 * math.log10(0.264), 2) == 2.89 and round(10**(0.4 * 3.40)) == 23)
check("1 確認問題1.2(3) m − M = 35 で d = 1e8 pc", 10 * 10**(35 / 5) == 1e8)
check("1 確認問題1.3(1) 12000 K で約 240 nm（241.5）、3000 K で 966 nm", abs(2.898e-3 / 12000 * 1e9 - 241.5) < 0.01 and round(2.898e-3 / 3000 * 1e9) == 966)
check("1 確認問題1.3(2) 800 R_sun ≈ 5.6e11 m ≈ 3.7 au", rel(800 * Rsun, 5.6e11, 0.01) and round(800 * Rsun / au, 1) == 3.7)
check("1 確認問題1.3(3) α Cen：23.4³ ≈ 12813、79.9² ≈ 6384、≈ 2.0 M_sun",
      round(23.4**3) == 12813 and round(79.9**2) == 6384 and round(23.4**3 / 79.9**2, 1) == 2.0)

# ── 第2節 星の静水圧平衡 ──
rbar = Msun / (4 / 3 * math.pi * Rsun**3)
check("2 平均の密度 ≈ 1.41e3 kg/m³（体積 1.410e27 m³）", round(rbar / 1e3, 2) == 1.41 and rel(4 / 3 * math.pi * Rsun**3, 1.410e27, 0.002))
rr, RR, MM, GG = sp.symbols('r R M G', positive=True)
Pr = 3 * GG * MM**2 / (8 * sp.pi * RR**4) * (1 - rr**2 / RR**2)
check("2 ステップ3 一様な密度：dP/dr = −G M(r) ρ / r²、P(R) = 0、P_c = 3GM²/(8πR⁴)",
      sp.simplify(sp.diff(Pr, rr) + GG * MM * (rr / RR)**3 * (3 * MM / (4 * sp.pi * RR**3)) / rr**2) == 0 and Pr.subs(rr, RR) == 0)
Pc_u = 3 * G * Msun**2 / (8 * math.pi * Rsun**4)
check("2 ステップ3 太陽の一様な P_c ≈ 1.3e14 Pa、大気圧の約1e9倍", rel(Pc_u, 1.3e14, 0.04) and round(math.log10(Pc_u / 1.013e5)) == 9)
check("2 例題 T_c ≈ 0.6×1.673e-27×1.3e14/(1.41e3×1.381e-23) ≈ 7e6 K", round(0.6 * 1.673e-27 * 1.3e14 / (1.41e3 * kB) / 1e6) == 7)
check("2 ステップ5・確認問題2.2(2) t_ff = π√(R³/(8GM)) = √(3π/(32Gρ))",
      sp.simplify(sp.pi * sp.sqrt(RR**3 / (8 * GG * MM)) - sp.sqrt(3 * sp.pi / (32 * GG * MM / (sp.Rational(4, 3) * sp.pi * RR**3)))) == 0)
check("2 ステップ5 太陽の t_ff ≈ 1.8e3 s（約30分）", rel(math.sqrt(3 * math.pi / (32 * G * 1.41e3)), 1.8e3, 0.03) and abs(math.sqrt(3 * math.pi / (32 * G * 1.41e3)) / 60 - 30) < 1)
check("2 確認問題2.1(3) 地球の一様な P_c ≈ 1.7e11 Pa", rel(3 * G * (5.97e24)**2 / (8 * math.pi * (6.37e6)**4), 1.7e11, 0.02))
check("2 確認問題2.2(1) 太陽の表面 g ≈ 274 m/s²（地表の約28倍）", round(G * Msun / Rsun**2) == 274 and round(274 / 9.8) == 28)
check("2 確認問題2.2(3) ρ = 1e9 で t_ff ≈ 2.1 s", round(math.sqrt(3 * math.pi / (32 * G * 1e9)), 1) == 2.1)
Mf = sp.Function('M')(rr); rho_f = sp.Function('rho')(rr); Pf = sp.Function('P')(rr)
expr = sp.diff(Pf + GG * Mf**2 / (8 * sp.pi * rr**4), rr).subs({sp.Derivative(Pf, rr): -GG * Mf * rho_f / rr**2, sp.Derivative(Mf, rr): 4 * sp.pi * rr**2 * rho_f})
check("2 確認問題2.3(1) d/dr(P + GM²/(8πr⁴)) = −GM²/(2πr⁵)", sp.simplify(expr + GG * Mf**2 / (2 * sp.pi * rr**5)) == 0)
check("2 確認問題2.3(3) 下限 GM²/(8πR⁴) ≈ 4.5e13 Pa、一様な場合の3分の1",
      rel(G * Msun**2 / (8 * math.pi * Rsun**4), 4.5e13, 0.01) and abs(Pc_u / (G * Msun**2 / (8 * math.pi * Rsun**4)) - 3) < 1e-9)

# ── 第3節 ビリアル定理 ──
rr, RR, MM, GG = sp.symbols('r R M G', positive=True)
Pf = sp.Function('P')(rr)
check("3 ステップ1 ∫4πr³ dP/dr dr = [4πr³P] − ∫12πr²P dr（部分積分）",
      sp.simplify(sp.diff(4 * sp.pi * rr**3 * Pf, rr) - (4 * sp.pi * rr**3 * sp.diff(Pf, rr) + 12 * sp.pi * rr**2 * Pf)) == 0)
Om_u = -sp.integrate(GG * (MM * rr**3 / RR**3) * (3 * MM * rr**2 / RR**3) / rr, (rr, 0, RR))
check("3 確認問題3.1(1) 一様な球の Ω = −(3/5)GM²/R", sp.simplify(Om_u + sp.Rational(3, 5) * GG * MM**2 / RR) == 0)
Om_sun = -0.6 * G * Msun**2 / Rsun
check("3 確認問題3.1(2) 太陽の Ω ≈ −2.3e41 J、E ≈ −1.1e41 J", rel(Om_sun, -2.3e41, 0.02) and rel(Om_sun / 2, -1.1e41, 0.04))
check("3 ステップ2 P = n k T、u = (3/2) n k T で P = (2/3) u、3∫P dV = 2U", sp.Rational(3) * sp.Rational(2, 3) == 2)
Tb = sp.symbols('Tbar', positive=True); mu_, mpp, kk = sp.symbols('mu m_p k', positive=True)
sol = sp.solve(sp.Eq(sp.Rational(3, 2) * MM / (mu_ * mpp) * kk * Tb, sp.Rational(3, 10) * GG * MM**2 / RR), Tb)[0]
check("3 ステップ3・確認問題3.2(1) T̄ = (1/5) μ m_p G M /(k R)", sp.simplify(sol - mu_ * mpp * GG * MM / (5 * kk * RR)) == 0)
check("3 ステップ3 太陽の T̄ ≈ 3e6 K", round(0.2 * 0.6 * 1.673e-27 * G * Msun / (kB * Rsun) / 1e6) == 3)
tkh = 3 * G * Msun**2 / (10 * Rsun * Lsun)
check("3 例題 t_KH ≈ 3.0e14 s ≈ 1e7 年", rel(tkh, 3.0e14, 0.01) and round(math.log10(tkh / yr)) == 7)
Tc = 0.2 * 2.3 * 1.673e-27 * G * Msun / (kB * 0.1 * pc)
check("3 確認問題3.2(2)(3) 0.1 pc で 3.086e15 m、T̄ ≈ 2.4 K、10 K でのつり合いの質量 ≈ 4 M_sun",
      rel(0.1 * pc, 3.086e15, 1e-3) and round(Tc, 1) == 2.4 and round(10 / 2.4) == 4)
check("3 確認問題3.3(2) 10²/(4×1e4) = 2.5e-3、2.5e4 年", 10**2 / (4 * 1e4) == 2.5e-3 and round(1e7 * 2.5e-3) == 25000)
check("3 確認問題3.3(3) 46億年の光 ≈ 5.6e43 J、|E| の約500倍",
      rel(Lsun * 4.6e9 * yr, 5.6e43, 0.01) and round(Lsun * 4.6e9 * yr / 1.1e41, -2) == 500)

# ── 第4節 星の中のエネルギー輸送 ──
sigT = 6.65e-29
kes = sigT / mp
check("4 ステップ2 κ_es = σ_T/m_p ≈ 0.040 m²/kg", round(kes, 3) == 0.040)
rhobar = 3 * Msun / (4 * math.pi * Rsun**3)
check("4 ステップ2 ℓ（中心 1.5e5）≈ 0.17 mm、平均の密度 1.41e3 で ℓ ≈ 1.8 cm",
      round(1 / (kes * 1.5e5) * 1e3, 2) == 0.17 and round(rhobar, -1) == 1410 and round(1 / (kes * rhobar) * 100, 1) == 1.8)
check("4 確認問題4.1(1) ヘリウムの κ = σ_T/(2m_p) ≈ 0.020", round(sigT / (2 * mp), 3) == 0.020)
_walk = [(0.00, 0.00), (0.06, 1.00), (0.89, 1.56), (1.86, 1.34), (2.74, 1.82), (3.24, 0.96), (3.27, -0.04), (2.28, 0.08), (1.74, 0.93), (2.29, 0.09), (2.74, 0.98), (1.76, 0.75), (2.74, 0.99), (2.51, 1.97), (3.51, 1.93), (4.51, 1.88), (5.10, 2.69), (4.20, 2.24), (3.22, 2.44), (2.81, 3.35), (3.22, 4.26), (2.23, 4.09), (3.10, 3.59), (3.57, 2.71), (2.63, 3.04), (1.65, 3.27), (2.62, 3.01), (2.68, 4.01), (2.49, 3.03), (3.32, 3.60), (2.41, 4.01), (3.31, 3.60), (2.67, 2.84), (1.80, 3.34), (2.07, 2.38), (2.64, 1.56), (1.67, 1.78), (2.18, 2.64), (2.45, 1.67), (3.40, 1.98), (3.48, 0.98), (4.46, 1.14), (5.09, 0.35), (4.56, -0.49), (5.53, -0.71), (6.23, -1.43), (7.14, -1.00), (6.86, -1.96), (5.99, -2.45), (6.93, -2.10)]
check("4 図4.1 49 歩、1歩の長さ ≈ 1、終点までの距離 ≈ 7（√49）",
      len(_walk) == 50 and all(abs(math.dist(a, b) - 1) < 0.02 for a, b in zip(_walk, _walk[1:])) and round(math.dist(_walk[0], _walk[-1])) == 7)
th = sp.symbols('theta')
check("4 ステップ3・確認問題4.1(2) 向きがばらばらなら ⟨cos θ⟩ = 0（立体角の重み sinθ）",
      sp.integrate(sp.cos(th) * sp.sin(th), (th, 0, sp.pi)) == 0)
tw = Rsun**2 / (0.018 * c)
check("4 例題 N ≈ 1.5e21、t ≈ 9e10 s ≈ 3e3 年（ℓ = 1.8 cm）、中心の ℓ で ≈ 3e5 年、まっすぐなら 2.3 s",
      rel((Rsun / 0.018)**2, 1.5e21, 0.01) and round(tw / 1e10) == 9 and round(tw / yr / 1e3) == 3
      and round(Rsun**2 / (1 / (kes * 1.5e5) * c) / yr / 1e5) == 3 and round(Rsun / c, 1) == 2.3)
check("4 確認問題4.1(3) ℓ = 1 mm で ≈ 1.6e12 s ≈ 5e4 年", rel(Rsun**2 / (1e-3 * c), 1.6e12, 0.01) and round(Rsun**2 / (1e-3 * c) / yr / 1e4) == 5)
aR = 4 * sigmaSB / c
check("4 確認問題4.2(2) u/(σT⁴) = 4/c、a = 4σ/c ≈ 7.57e-16",
      sp.simplify((sp.pi**2 * sp.Symbol('k')**4 / (15 * sp.Symbol('hb')**3 * sp.Symbol('cc')**3)) / (sp.pi**2 * sp.Symbol('k')**4 / (60 * sp.Symbol('hb')**3 * sp.Symbol('cc')**2)) - 4 / sp.Symbol('cc')) == 0
      and round(aR * 1e16, 2) == 7.57)
rr, kk, rh, LL, aa, cc_, TT = sp.symbols('r kappa rho L a c T', positive=True)
dTdr = sp.symbols('dTdr')
_F = -(4 * aa * cc_ * TT**3 / (3 * kk * rh)) * dTdr
check("4 ステップ4・確認問題4.2(1) dT/dr = −3κρL/(16πacr²T³)",
      sp.simplify(sp.solve(sp.Eq(LL, 4 * sp.pi * rr**2 * _F), dTdr)[0] + 3 * kk * rh * LL / (16 * sp.pi * aa * cc_ * rr**2 * TT**3)) == 0
      and sp.simplify(sp.diff(aa * TT**4, TT) - 4 * aa * TT**3) == 0)
Lest = 16 * math.pi * sigmaSB / 3 * Rsun * (3e6)**4 / (0.040 * 1.41e3)
check("4 ステップ5 L ≈ (16πσ/3) R T̄⁴/(κρ̄) ≈ 1e27 W（≈ 2.5 L_sun）、a c = 4σ", round(math.log10(Lest)) == 27 and round(Lest / Lsun, 1) == 2.5 and rel(aR * c, 4 * sigmaSB, 1e-12))
MM_, RR_ = sp.symbols('M R', positive=True)
check("4 ステップ5 T̄ ∝ M/R、ρ̄ ∝ M/R³ で L ∝ M³/κ（R によらない）、確認問題4.2(3) 1000 倍",
      sp.simplify(RR_ * (MM_ / RR_)**4 / (kk * MM_ / RR_**3) - MM_**3 / kk) == 0 and 10**3 == 1000)
gam = sp.Rational(5, 3); Pp, Vv, NN, kB_ = sp.symbols('P V N k_B', positive=True)
_T = Pp * Vv / (NN * kB_)
# T V^(γ−1) = const、V を消すと T^γ P^(1−γ) = const
check("4 ステップ6・確認問題4.3(1) T ∝ P^((γ−1)/γ)、d ln T/d ln P = 2/5",
      sp.simplify(sp.expand_power_base((_T * Vv**(gam - 1)).subs(Vv, NN * kB_ * TT / Pp), force=True) - (NN * kB_)**(gam - 1) * TT**gam * Pp**(1 - gam)) == 0
      and (gam - 1) / gam == sp.Rational(2, 5))
PP_, Mr = sp.symbols('P M_r', positive=True)
grad = (PP_ / TT) * (3 * kk * rh * LL / (16 * sp.pi * aa * cc_ * rr**2 * TT**3)) / (G * Mr * rh / rr**2)
check("4 確認問題4.3(2) d ln T/d ln P = 3κLP/(16πacGM T⁴)", sp.simplify(grad - 3 * kk * LL * PP_ / (16 * sp.pi * aa * cc_ * G * Mr * TT**4)) == 0)
check("4 手が止まりやすいところ 中心 1.6e7 K の kT ≈ 1.4 keV（X線）、表面まで 1 au/c ≈ 500 s",
      round(kB * 1.6e7 / eV / 1e3, 1) == 1.4 and round(au / c, -1) == 500)

# ── 第5節 星のエネルギー源 ──
uMeV = 931.494
mH, mD, mHe3, mHe4 = 1.007825, 2.014102, 3.016029, 4.002603
check("5 ステップ1 L/M ≈ 1.9e-4 W/kg、人は 100/70 ≈ 1.4 W/kg（数千分の1）",
      round(Lsun / Msun * 1e4, 1) == 1.9 and round(100 / 70, 1) == 1.4 and 1000 < (100 / 70) / (Lsun / Msun) < 10000)
frac = (4 * mH - mHe4) / (4 * mH)
check("5 ステップ1 質量の 0.0071 がエネルギーに、燃焼は 1e-10 ほど（石炭 3e7 J/kg）",
      round(frac, 4) == 0.0071 and 1e-10 < 3e7 / c**2 < 1e-9)
tlife = 0.1 * 0.0071 * Msun * c**2 / Lsun
check("5 例題 t ≈ 3e17 s ≈ 1e10 年、重力（第3節 ≈ 1e7 年）の約1000倍",
      round(tlife / 1e17) == 3 and round(math.log10(tlife / yr)) == 10 and 800 < tlife / (3 * G * Msun**2 / (10 * Rsun * Lsun)) < 1300)
Q1 = (2 * mH - mD) * uMeV; Q2 = (mD + mH - mHe3) * uMeV; Q3 = (2 * mHe3 - mHe4 - 2 * mH) * uMeV
check("5 確認問題5.1(1) 各段 1.442、5.494、12.859 MeV、合計 26.73 MeV",
      round(Q1, 3) == 1.442 and round(Q2, 3) == 5.494 and round(Q3, 3) == 12.859 and round(2 * (Q1 + Q2) + Q3, 2) == 26.73
      and round(2 * mHe3, 6) == 6.032058 and round(2 * mH, 6) == 2.01565)
nHe = Lsun / (26.73 * 1.602e-13)
check("5 確認問題5.1(2) 8.9e37 /s、水素 4 つで 6.69e-27 kg、6.0e11 kg/s",
      round(nHe / 1e37, 1) == 8.9 and round(4 * mH * amu * 1e27, 2) == 6.69 and round(nHe * 4 * mH * amu / 1e11, 1) == 6.0)
check("5 よくある誤解 陽子の数 ≈ 1e57、毎秒 ≈ 4e38 個が反応", round(math.log10(Msun / mp)) == 57 and round(4 * nHe / 1e38) == 4)
check("5 確認問題5.1(3) t ∝ M^-2：10 M_sun で 1e8 年、0.5 M_sun で 4e10 年", 1e10 * 10**-2 == 1e8 and 1e10 * 0.5**-2 == 4e10)
check("5 式を読む ニュートリノ 2 × 0.26 MeV は 26.7 MeV の約 2%", round(2 * 0.26 / 26.7 * 100) == 2)
EE, kT_, EG_ = sp.symbols('E kT E_G', positive=True)
fE = EE / kT_ + sp.sqrt(EG_ / EE)
E0s = sp.solve(sp.diff(fE, EE), EE)[0]
check("5 ステップ3 E0 = (E_G kT²/4)^(1/3)、f(E0) = 3E0/kT（√(E_G/E0) = 2E0/kT）",
      sp.simplify(E0s - (EG_ * kT_**2 / 4)**sp.Rational(1, 3)) == 0 and sp.simplify(fE.subs(EE, E0s) - 3 * E0s / kT_) == 0)
TT5 = sp.symbols('T', positive=True)
tau_T = 3 * (EG_ * TT5**2 / 4)**sp.Rational(1, 3) / TT5
check("5 ステップ3・確認問題5.2(1) τ ∝ T^(-1/3)、d ln e^(-τ)/d ln T = τ/3",
      sp.simplify(sp.diff(tau_T, TT5) * TT5 / tau_T + sp.Rational(1, 3)) == 0 and sp.simplify(-sp.diff(tau_T, TT5) * TT5 - tau_T / 3) == 0)
kTc = 8.617e-5 * 1.57e7 / 1e3   # keV
E0pp = (493 * kTc**2 / 4)**(1 / 3); taupp = 3 * E0pp / kTc
check("5 ステップ3・確認問題5.2(2) kT = 1.353 keV、E0 ≈ 6.1 keV、τ ≈ 13.5、τ/3 ≈ 4.5、10% で 1.5 倍",
      round(kTc, 3) == 1.353 and round(E0pp, 1) == 6.1 and round(taupp, 1) == 13.5 and round(taupp / 3, 1) == 4.5
      and round(math.exp(taupp * (1 - 1.1**(-1 / 3))), 1) == 1.5 and round(1.1**(-1 / 3), 4) == 0.9687)
check("5 思い出そう 陽子どうしの E_G = 2μc²(πe²/(4πε0ħc))² ≈ 493 keV（μc² = 469 MeV）",
      round(2 * 469.14 * (math.pi * 1.440 / 197.327)**2 * 1e3) == 493)
muN = 14 / 15 * 938.3
EGN = 2 * muN * (7 * math.pi * 1.440 / 197.3)**2
E0N = (45000 * kTc**2 / 4)**(1 / 3); tauN = 3 * E0N / kTc
check("5 ステップ5・確認問題5.2(3) μc² ≈ 876 MeV、E_G ≈ 45 MeV、E0 ≈ 27 keV、τ ≈ 61、10% で 6.7 倍",
      round(muN) == 876 and round(EGN) == 45 and round(E0N) == 27 and round(tauN) == 61 and round(math.exp(tauN * (1 - 1.1**(-1 / 3))), 1) == 6.7
      and round(tauN * (1 - 0.9687), 1) == 1.9)
# 図5.2：ε ∝ T^(-2/3) e^(-τ)、CNO は太陽の中心で 1%。交わる温度
_r = 1 - 2 * math.log(10) / (60.8 - 13.5)
check("5 図5.2 交わる温度 ≈ 2.1e7 K（この計算で約 2e7 K）", round(1.57e7 / _r**3 / 1e7, 1) == 2.1)
check("5 確認問題5.3(1) CNO の正味：電荷 +4 = +2 + 2、核子 4 = 4、γ が 3 つ", 4 == 2 + 2 and 4 * 1 == 4 and 3 == 3)

# ── 第6節 星の進化 ──
lR, lT = sp.symbols('lR lT')
check("6 ステップ1 log L = 2 log R + 4 log T（半径が同じなら傾き4）",
      sp.simplify(sp.expand_log(sp.log(4 * sp.pi * sp.Symbol('R', positive=True)**2 * sp.Symbol('s', positive=True) * sp.Symbol('T', positive=True)**4), force=True)
                  - (sp.log(4 * sp.pi * sp.Symbol('s', positive=True)) + 2 * sp.log(sp.Symbol('R', positive=True)) + 4 * sp.log(sp.Symbol('T', positive=True)))) == 0)
Ms = sp.symbols('M', positive=True)
check("6 ステップ3 R ∝ M、L ∝ M³ で T⁴ ∝ M、L ∝ T¹²", sp.simplify((Ms**3 / Ms**2) - Ms) == 0 and sp.Rational(3, 1) / sp.Rational(1, 4) == 12)
check("6 ステップ3・確認問題6.2(1) L ∝ M^3.5、R ∝ M^0.8 で T ∝ M^0.475、L ∝ T^7.4", (3.5 - 1.6) / 4 == 0.475 and round(3.5 / 0.475, 1) == 7.4)
check("6 ステップ3 寿命 ∝ M^-2.5：10 M_sun で 3e7 年、0.2 M_sun で 5.6e11 年（数千億年）",
      round(1e10 * 10**-2.5 / 1e7) == 3 and round(1e10 * 0.2**-2.5 / 1e11, 1) == 5.6)
check("6 例題 2 M_sun の星団で 1.8e9 年", round(1e10 * 2**-2.5 / 1e9, 1) == 1.8)
check("6 確認問題6.2(2)(3) 10 M_sun：L ≈ 3.2e3、T ≈ 1.7e4 K、5 M_sun で 1.8e8 年",
      round(10**3.5 / 1e3, 1) == 3.2 and round(5772 * 10**0.475 / 1e4, 1) == 1.7 and round(1e10 * 5**-2.5 / 1e8, 1) == 1.8 and round(5**-2.5, 4) == 0.0179)
R61 = math.sqrt(100) * (5772 / 4000)**2
R62 = math.sqrt(1e-3) * (5772 / 1e4)**2
R63 = math.sqrt(0.025) * (5772 / 25000)**2
rho63 = Msun / (4 / 3 * math.pi * (R63 * Rsun)**3)
check("6 確認問題6.1 赤色巨星 21 R_sun、白色矮星 0.0105 R_sun = 7.3e6 m（地球の 1.2 倍）、シリウスB 0.0084 R_sun・5.86e6 m・2.4e9 kg/m³",
      round(R61) == 21 and round(R62, 4) == 0.0105 and round(R62 * Rsun / 1e6, 1) == 7.3 and round(R62 * Rsun / 6.37e6, 1) == 1.2
      and round(R63, 4) == 0.0084 and round(R63 * Rsun / 1e6, 2) == 5.86 and round(rho63 / 1e9, 1) == 2.4 and round(math.sqrt(0.025), 3) == 0.158)
check("6 手が止まりやすいところ 50² × 0.7⁴ ≈ 600", round(50**2 * 0.7**4, -2) == 600)
Q3a = (3 * mHe4 - 12.0) * uMeV
check("6 ステップ5 Q = 7.27 MeV、確認問題6.3(1) 0.065%（約 11 分の 1）",
      round(Q3a, 2) == 7.27 and round((3 * mHe4 - 12) / (3 * mHe4) * 100, 3) == 0.065 and round(0.71 / 0.065) == 11)
EGa = 2 * 1864 * (4 * math.pi * 1.440 / 197.3)**2
check("6 ステップ5・確認問題6.3(2) α どうしの μc² ≈ 1864 MeV、E_G ≈ 31 MeV（3728 × 0.00841）",
      round(4.002603 * uMeV / 2) == 1864 and round(EGa) == 31 and round((4 * math.pi * 1.440 / 197.3)**2, 5) == 0.00841)
def _tau(EGkeV, T):
    kT = 8.617e-5 * T / 1e3
    E0 = (EGkeV * kT**2 / 4)**(1 / 3)
    return E0, 3 * E0 / kT
E0a1, ta1 = _tau(31400, 1.57e7); E0a2, ta2 = _tau(31400, 1e8)
check("6 確認問題6.3(3) 1.57e7 K：E0 ≈ 24.3 keV、τ ≈ 53.9。1e8 K：E0 ≈ 83.5 keV、τ ≈ 29.1。差 24.8 で ≈ 6e10 倍",
      round(E0a1, 1) == 24.3 and round(ta1, 1) == 53.9 and round(E0a2, 1) == 83.5 and round(ta2, 1) == 29.1 and round(math.exp(53.9 - 29.1) / 1e10) == 6)

# ── 第7節 白色矮星と中性子星 ──
me_ = 9.109e-31; mn_ = 1.675e-27; mu_ = 1.661e-27
ne7 = 2.4e9 / (2 * mu_)
pF7 = hbar * (3 * math.pi**2 * ne7)**(1 / 3)
check("7 例題 n_e ≈ 7.2e35、(3π²n)^(1/3) ≈ 2.8e12、p_F ≈ 2.9e-22 ≈ m_e c（2.73e-22）",
      round(ne7 / 1e35, 1) == 7.2 and round((3 * math.pi**2 * ne7)**(1 / 3) / 1e12, 1) == 2.8 and round(pF7 / 1e-22, 1) == 2.9 and round(me_ * c / 1e-22, 2) == 2.73)
KK, GG7, MM7, RR7 = sp.symbols('K G M R', positive=True)
check("7 ステップ2・確認問題7.1(1) K M^(4/3)/R⁴ と G M²/R⁴：R が消え M ∝ (K/G)^(3/2)",
      sp.simplify((KK * (MM7 / RR7**3)**sp.Rational(4, 3)) / (GG7 * MM7**2 / RR7**4) - KK * MM7**sp.Rational(-2, 3) / GG7) == 0
      and sp.simplify(sp.solve(sp.Eq(KK * MM7**sp.Rational(4, 3), GG7 * MM7**2), MM7)[0] - (KK / GG7)**sp.Rational(3, 2)) == 0)
hc7 = 3.162e-26
base7 = (hc7 / G)**1.5 / (2 * mu_)**2
MCh = 2.018 * math.sqrt(3 * math.pi) / 2 * base7
check("7 ステップ2・確認問題7.1(2) ħc/G = 4.738e-16、(ħc/G)^(3/2) = 1.031e-23、/(2m_u)² ≈ 9.34e29 kg、×3.10 で 2.89e30 kg ≈ 1.46 M_sun",
      round(hc7 / G * 1e16, 3) == 4.738 and round((hc7 / G)**1.5 * 1e23, 3) == 1.031 and round(base7 / 1e29, 2) == 9.34
      and round(2.018 * math.sqrt(3 * math.pi) / 2, 2) == 3.10 and round(MCh / 1e30, 2) == 2.89 and round(MCh / Msun, 2) == 1.46 and round(2 * mu_ * 1e27, 3) == 3.322)
K7 = sp.Rational(1, 4) * (3 * sp.pi**2)**sp.Rational(1, 3)
check("7 ステップ2 4π(K/(πG))^(3/2)・ω3 = ω3 √(3π)/2 (ħc/G)^(3/2)/(2m_u)²（K = (1/4)(3π²)^(1/3) ħc/(2m_u)^(4/3)）",
      sp.simplify(4 * sp.pi * (K7 / sp.pi)**sp.Rational(3, 2) - sp.sqrt(3 * sp.pi) / 2) == 0)
check("7 確認問題7.1(3) 鉄：(2/2.154)² = 0.862、1.26 M_sun", round((2 / (56 / 26))**2, 3) == 0.862 and round(1.46 * 0.862, 2) == 1.26)
M14 = 1.4 * Msun
E7 = 0.6 * G * M14**2 / 1.1e4
check("7 ステップ3 1.4 M_sun = 2.78e30 kg、(3/5)GM²/R ≈ 3e46 J（R = 11 km）", round(M14 / 1e30, 3) == 2.785 and round(E7 / 1e46) == 3)
tff7 = math.sqrt(3 * math.pi / (32 * G * 1e12))
check("7 ステップ3 つぶれる時間（ρ = 1e12 で自由落下 ≈ 0.07 s、1秒もかからない）", tff7 < 1)
Nn = M14 / mn_
R7 = (9 * math.pi / 4)**(2 / 3) * hbar**2 / (mn_ * G) * Nn**(5 / 3) / M14**2
check("7 ステップ4・確認問題7.2(1) N_n ≈ 1.662e57、(9π/4)^(2/3) ≈ 3.68、ħ² ≈ 1.112e-68、m_n G ≈ 1.118e-37、N^(5/3) ≈ 2.33e95、M² ≈ 7.75e60、R ≈ 1.1e4 m",
      round(Nn / 1e57, 3) == 1.662 and round((9 * math.pi / 4)**(2 / 3), 2) == 3.68 and round(hbar**2 / 1e-68, 3) == 1.112 and round(mn_ * G / 1e-37, 3) == 1.118
      and round(Nn**(5 / 3) / 1e95, 2) == 2.33 and round(M14**2 / 1e60, 2) == 7.75 and round(R7 / 1e3) == 11)
rho7 = M14 / (4 / 3 * math.pi * 1.1e4**3)
rho0 = 3 * mu_ / (4 * math.pi * (1.2e-15)**3)
check("7 ステップ4 平均の密度 ≈ 5e17、原子核の密度 ≈ 2.3e17 kg/m³", round(rho7 / 1e17) == 5 and round(rho0 / 1e17, 1) == 2.3)
comp = G * M14 / (1.1e4 * c**2)
check("7 ステップ4 GM/(Rc²) ≈ 0.19、√(1 − 2GM/(Rc²)) ≈ 0.79", round(comp, 2) == 0.19 and round(math.sqrt(1 - 2 * comp), 2) == 0.79)
check("7 確認問題7.2(2) GM = 1.858e20、g ≈ 1.5e12 m/s²（地球の約 1e11 倍）、脱出 ≈ 1.8e8 m/s ≈ 0.6c",
      round(G * M14 / 1e20, 3) == 1.858 and round(G * M14 / 1.1e4**2 / 1e12, 1) == 1.5 and round(math.log10(G * M14 / 1.1e4**2 / 9.8)) == 11
      and round(math.sqrt(2 * G * M14 / 1.1e4) / 1e8, 1) == 1.8 and round(math.sqrt(2 * G * M14 / 1.1e4) / c, 1) == 0.6)
check("7 確認問題7.2(3) 太陽の100億年 ≈ 1.2e44 J、3e46 J はその約250倍", round(Lsun * 1e10 * yr / 1e44, 1) == 1.2 and round(3e46 / (Lsun * 1e10 * yr), -1) == 250)
check("7 ステップ5 R を 1/100 で ω・B は 1e4 倍", (1 / 0.01)**2 == 1e4)
Pmin = 2 * math.pi * math.sqrt(1.1e4**3 / (G * M14))
check("7 ステップ5・確認問題7.3(1) 最短の周期 ≈ 5.3e-4 s（0.5 ms）", round(Pmin * 1e4, 1) == 5.3)
check("7 確認問題7.3(2) 1000 s × (11/2000)² ≈ 0.030 s", round(1000 * (11 / 2000)**2, 3) == 0.030)
Edot = 4 * math.pi**2 * 1e38 * 4.2e-13 / 0.0334**3
check("7 確認問題7.3(3) 4π²IṖ/P³ ≈ 4.5e31 W（太陽の約 1e5 倍）", round(Edot / 1e31, 1) == 4.5 and round(math.log10(Edot / Lsun)) == 5)

# ── 第8節 ブラックホールと降着 ──
rs_sun = 2 * G * Msun / c**2
check("8 ステップ1 r_s(太陽) ≈ 2.95 km、10 M_sun ≈ 30 km、1e8 M_sun ≈ 3e11 m ≈ 2 au",
      round(rs_sun / 1e3, 2) == 2.95 and round(10 * rs_sun / 1e3) == 30 and round(1e8 * rs_sun / 1e11) == 3 and round(1e8 * rs_sun / au) == 2)
Mb, mb, rb = sp.symbols('M m r', positive=True)
_v2 = G * Mb / rb   # 円軌道の v²（G は数値）
check("8 ステップ2・確認問題8.1(3) 円軌道で KE = GMm/(2r)、全エネルギー −GMm/(2r)",
      sp.simplify(mb * _v2 / 2 - G * Mb * mb / (2 * rb)) == 0 and sp.simplify(mb * _v2 / 2 - G * Mb * mb / rb + G * Mb * mb / (2 * rb)) == 0)
check("8 ステップ2 r = 6GM/c² で E = mc²/12 ≈ 0.08 mc²（相対論では 1 − √(8/9) ≈ 0.057）",
      sp.simplify(sp.Symbol('GM') * sp.Symbol('mm') / (2 * 6 * sp.Symbol('GM') / sp.Symbol('cc')**2) - sp.Symbol('mm') * sp.Symbol('cc')**2 / 12) == 0
      and round(1 / 12, 2) == 0.08 and round(1 - math.sqrt(8 / 9), 3) == 0.057)
LEdd = 4 * math.pi * G * Msun * 1.6726e-27 * c / 6.652e-29
LEdd2 = 4 * math.pi * G * Msun * 1.673e-27 * c / 6.65e-29
check("8 定義・確認問題8.2(1) L_Edd ≈ 1.26e31 W（太陽の質量）≈ 3.3e4 L_sun", round(LEdd / 1e31, 2) == 1.26 and round(LEdd2 / 1e31, 2) == 1.26 and round(LEdd / Lsun / 1e4, 1) == 3.3)
Lb, sT, mpb, cb = sp.symbols('L sigma_T m_p c', positive=True)
check("8 定義 σ_T L/(4πr²c) = GMm_p/r² を L について解くと 4πGMm_p c/σ_T（r によらない）",
      sp.simplify(sp.solve(sp.Eq(sT * Lb / (4 * sp.pi * rb**2 * cb), sp.Symbol('Gs') * Mb * mpb / rb**2), Lb)[0] - 4 * sp.pi * sp.Symbol('Gs') * Mb * mpb * cb / sT) == 0)
check("8 例題 L = 1e40 W で M ≥ 8e8 M_sun、数日の光の距離 ≈ 1e14 m", round(1e40 / 1.26e31 / 1e8) == 8 and round(math.log10(3 * 86400 * c)) == 14)
def _Tdisk(Ms, L):
    rin = 3 * Ms * rs_sun
    return (L / (2 * math.pi * rin**2 * sigmaSB))**0.25, rin
T10, rin10 = _Tdisk(10, 1e31); T8, rin8 = _Tdisk(1e8, 1e39)
check("8 ステップ4・確認問題8.3(1)(2) r_in = 8.86e4 m・T ≈ 7.7e6 K・0.38 nm、r_in = 8.86e11 m・T ≈ 2.4e5 K・12 nm",
      round(rin10 / 1e4, 2) == 8.86 and round(T10 / 1e6, 1) == 7.7 and round(2.898e-3 / 7.7e6 * 1e9, 2) == 0.38
      and round(rin8 / 1e11, 2) == 8.86 and round(T8 / 1e5, 1) == 2.4 and round(2.898e-3 / T8 * 1e9) == 12)
check("8 ステップ4 L ∝ M、r_in ∝ M で T ∝ M^(-1/4)", sp.simplify((Mb / Mb**2)**sp.Rational(1, 4) - Mb**sp.Rational(-1, 4)) == 0)
check("8 確認問題8.1(1) 地球 r_s ≈ 8.9 mm、銀河系の中心 ≈ 1.3e10 m ≈ 0.085 au",
      round(2 * G * 5.97e24 / c**2 * 1e3, 1) == 8.9 and round(4.3e6 * rs_sun / 1e10, 1) == 1.3 and round(4.3e6 * rs_sun / au, 3) == 0.085)
check("8 式を読む・確認問題8.1(2) 中性子星の表面 GM/R ≈ 1.7e16 J/kg、c² の約19%",
      round(G * 1.4 * Msun / 1.1e4 / 1e16, 1) == 1.7 and round(G * 1.4 * Msun / 1.1e4 / c**2 * 100) == 19)
Mdot = 10 * 1.26e31 / (0.1 * c**2)
check("8 確認問題8.2(2) Ṁ ≈ 1.4e16 kg/s、1年 4.4e23 kg、≈ 2e-7 M_sun",
      round(Mdot / 1e16, 1) == 1.4 and round(Mdot * yr / 1e23, 1) == 4.4 and round(Mdot * yr / Msun / 1e-7) == 2)
check("8 確認問題8.2(3) M³ = 3.3e4 M で M ≈ 180 M_sun", round(math.sqrt(3.3e4), -1) == 180)
check("8 確認問題8.3(3) 光の1日 ≈ 2.6e13 m、1e9 M_sun の r_s ≈ 3e12 m（約10分の1）",
      round(c * 86400 / 1e13, 1) == 2.6 and round(1e9 * rs_sun / 1e12) == 3 and round(c * 86400 / (1e9 * rs_sun)) == 9)

# ── 第9節 膨張する宇宙 ──
Mpc = 3.086e22
H0s = 7.0e4 / Mpc
check("9 式を読む・確認問題9.1(2) 70 km/s/Mpc ≈ 2.27e-18 /s、1/H0 ≈ 4.41e17 s ≈ 1.4e10 年",
      round(H0s * 1e18, 2) == 2.27 and round(1 / H0s / 1e17, 2) == 4.41 and round(1 / H0s / yr / 1e10, 1) == 1.4)
z91 = (662.9 - 656.3) / 656.3
check("9 確認問題9.1(1) z ≈ 0.0101、v ≈ 3.0e3 km/s、D ≈ 43 Mpc",
      round(z91, 4) == 0.0101 and round(2.998e5 * z91 / 1e3, 1) == 3.0 and round(2.998e5 * z91 / 70) == 43)
check("9 確認問題9.1(3) アンドロメダ 70 × 0.78 ≈ 55 km/s", round(70 * 0.78) == 55)
d_sn = 10**((19.0 + 19.3 + 5) / 5)
check("9 例題 d ≈ 4.6e8 pc（460 Mpc）、v ≈ 3.2e4 km/s、z ≈ 0.11、確認問題9.2(2) 43.3/5 = 8.66、約15億光年",
      round(d_sn / 1e8, 1) == 4.6 and round(70 * 460 / 1e4, 1) == 3.2 and round(70 * 460 / 2.998e5, 2) == 0.11
      and round((19.0 + 19.3 + 5) / 5, 2) == 8.66 and round(4.6e8 * 3.26 / 1e9, 1) == 1.5)
Mcep = -2.4 * math.log10(30) - 1.6
check("9 確認問題9.2(1) log 30 = 1.477、M ≈ −5.15、m − M = 30.15、d ≈ 1.1e7 pc（11 Mpc）",
      round(math.log10(30), 3) == 1.477 and round(Mcep, 2) == -5.15 and round(25 - Mcep, 2) == 30.15 and round(10**((25 - Mcep + 5) / 5) / 1e6) == 11)
check("9 ステップ5 2/(3H0) ≈ 9.3e9 年", round(2 / 3 / H0s / yr / 1e9, 1) == 9.3)
tt9, Cc, a0s = sp.symbols('t C a_0', positive=True)
aa9 = Cc * tt9**sp.Rational(2, 3)
check("9 確認問題9.3(1) a ∝ t^(2/3) で H = 2/(3t)、∫ da/(a H0 (a0/a)^(3/2)) = 2/(3H0)",
      sp.simplify(sp.diff(aa9, tt9) / aa9 - 2 / (3 * tt9)) == 0
      and sp.simplify(sp.integrate(1 / (sp.Symbol('a', positive=True) * sp.Symbol('H_0', positive=True) * (a0s / sp.Symbol('a', positive=True))**sp.Rational(3, 2)), (sp.Symbol('a', positive=True), 0, a0s)) - 2 / (3 * sp.Symbol('H_0', positive=True))) == 0)
check("9 確認問題9.3(2) z = 1 で t = t0/2^(3/2) ≈ 3.3e9 年後、≈ 6.0e9 年前", round(9.3e9 / 2**1.5 / 1e9, 1) == 3.3 and round((9.3e9 - 9.3e9 / 2**1.5) / 1e9, 1) == 6.0)
check("9 確認問題9.3(3) 0.9^(-2.5) ≈ 1.30、≈ 1.3e10 年", round(0.9**-2.5, 2) == 1.30)
Om, OL = 0.3, 0.7
x0 = 2 / (3 * math.sqrt(OL)) * math.asinh(math.sqrt(OL / Om))
aL = lambda tt: (Om / OL)**(1 / 3) * math.sinh(1.5 * math.sqrt(OL) * tt)**(2 / 3)
check("9 図9.2 加速する宇宙（0.3・0.7）で H0 t0 ≈ 0.964、a(t0) = 1、今の傾き ≈ 1",
      round(x0, 3) == 0.964 and abs(aL(x0) - 1) < 1e-9 and abs((aL(x0 + 1e-6) - aL(x0 - 1e-6)) / 2e-6 - 1) < 1e-4)
Om2 = 0.31; x2 = 2 / (3 * math.sqrt(1 - Om2)) * math.asinh(math.sqrt((1 - Om2) / Om2))
check("9 ステップ5 物質 0.31・H0 = 67.7 で約 138 億年", round(x2 / (67.7e3 / Mpc) / yr / 1e8) == 138)
check("9 図9.1 プロキシマ 1.3 pc（log 0.11）、銀河系の中心 8.2 kpc（3.91）、アンドロメダ 0.78 Mpc（5.89）",
      round(math.log10(1.3), 2) == 0.11 and round(math.log10(8.2e3), 2) == 3.91 and round(math.log10(7.8e5), 2) == 5.89)

# ── 第10節 宇宙背景放射 ──
z3 = 1.2020569
xs_ = sp.symbols('x', positive=True)
check("10 ステップ3 ∫x²/(e^x − 1) = 2ζ(3)（Σ 2/n³）",
      abs(float(sp.Integral(xs_**2 / (sp.exp(xs_) - 1), (xs_, 0, sp.oo)).evalf()) - 2 * z3) < 1e-6 and abs(sum(2 / n**3 for n in range(1, 200000)) - 2 * z3) < 1e-6)
aS, om, TT10 = sp.symbols('a omega T', positive=True)
check("10 ステップ2 V ω² dω ∝ a³ a⁻² a⁻¹ で不変、ħω/(kT) 不変なら T ∝ 1/a", sp.simplify(aS**3 * (om / aS)**2 * (1 / aS) - om**2) == 0)
kTc10 = kB * 2.725 / (hbar * c)
ng = 2 * z3 / math.pi**2 * kTc10**3
check("10 例題・確認問題10.1(2) kT0/(ħc) ≈ 1.190e3 /m、n_γ ≈ 4.1e8 /m³（1 cm³ に約410）",
      round(kTc10 / 1e3, 3) == 1.190 and round(ng / 1e8, 1) == 4.1 and round(ng / 1e6, -1) == 410)
uCMB = 4 * sigmaSB / c * 2.725**4
check("10 例題 aT0⁴ ≈ 4.2e-14 J/m³（a = 7.57e-16）", round(uCMB / 1e-14, 1) == 4.2 and round(4 * sigmaSB / c * 1e16, 2) == 7.57)
check("10 例題 n_b ≈ 0.25、η ≈ 6e-10、光子は陽子の約16億倍", round(0.25 / ng * 1e10) == 6 and round(ng / 0.25 / 1e8) == 16)
check("10 図10.1 山は 2.821 kT/h ≈ 160 GHz（1.9 mm）、確認問題10.1(1) 3000 K で 970 nm、今の山 1.06 mm",
      round(2.821 * kB * 2.725 / h / 1e9) == 160 and round(c / 160.2e9 * 1e3, 1) == 1.9
      and round(2.725 * 1101, -2) == 3000 and round(2.898e-3 / 3000 * 1e9, -1) == 970 and round(2.898e-3 / 2.725 * 1e3, 2) == 1.06)
check("10 確認問題10.1(3) v = c ΔT/T0 ≈ 370 km/s", round(2.998e5 * 3.36e-3 / 2.725, -1) == 370)
check("10 確認問題10.2(1)(2)(3) ρ_c c² ≈ 7.7e-10、Ω_γ ≈ 5.4e-5、n_b ≈ 0.25、η ≈ 6.1e-10、z ≈ 3400",
      round(8.6e-27 * c**2 / 1e-10, 1) == 7.7 and round(4.2e-14 / (8.6e-27 * c**2) / 1e-5, 1) == 5.4
      and round(0.049 * 8.6e-27 / 1.673e-27, 2) == 0.25 and round(0.25 / 4.1e8 / 1e-10, 1) == 6.1 and round(0.31 / 9.1e-5 - 1, -2) == 3400)
def _x10(T):
    kT = 8.617e-5 * T
    lnS = math.log(math.pi**2 / (2 * z3 * 6.1e-10)) + 1.5 * math.log(511e3 / (2 * math.pi * kT)) - 13.6 / kT
    s = math.exp(lnS)
    return (-s + math.sqrt(s * s + 4 * s)) / 2, s
x3760, s3760 = _x10(3760)
check("10 ステップ6・確認問題10.3(2) x(3760 K) ≈ 0.5（右辺 ≈ 0.5）、z ≈ 1380、x(4000) ≈ 0.87、x(3500) ≈ 0.14",
      abs(x3760 - 0.5) < 0.05 and abs(s3760 - 0.5) < 0.1 and round(3760 / 2.725 - 1, -1) == 1380 and round(_x10(4000)[0], 2) == 0.87 and round(_x10(3500)[0], 2) == 0.14)
check("10 確認問題10.3(2) kT = 0.324 eV、6.7e9、1.3e8、e^(-13.6/0.324) ≈ 6e-19、前の係数 ≈ 1e18",
      round(8.617e-5 * 3760, 3) == 0.324 and round(math.pi**2 / (2 * 1.202 * 6.1e-10) / 1e9, 1) == 6.7
      and round((511e3 / (2 * math.pi * 0.324))**1.5 / 1e8, 1) == 1.3 and round(math.exp(-13.6 / 0.324) / 1e-19) == 6
      and round(math.log10(math.pi**2 / (2 * 1.202 * 6.1e-10) * (511e3 / (2 * math.pi * 0.324))**1.5)) == 18)
check("10 確認問題10.3(3) B/k ≈ 1.6e5 K、3760 で約 1/42", round(13.6 / 8.617e-5 / 1e5, 1) == 1.6 and round(13.6 / 8.617e-5 / 3760) == 42)
check("10 ステップ5 g_p g_e/g_H = 2×2/4 = 1、(m_e kT/2πħ²)^(3/2)/(kT/ħc)³ = (m_e c²/2πkT)^(3/2)",
      2 * 2 / 4 == 1 and (lambda m_, kT_, hb_, cc_: sp.simplify((m_ * kT_ / (2 * sp.pi * hb_**2))**sp.Rational(3, 2) / (kT_ / (hb_ * cc_))**3
                                     - (m_ * cc_**2 / (2 * sp.pi * kT_))**sp.Rational(3, 2)) == 0)(*sp.symbols('m kT hb cc', positive=True)))

# ── 第11節 ビッグバン元素合成 ──
aR11 = 7.57e-16
coef11 = 3 * c**2 / (32 * math.pi * G * aR11)
T1s = coef11**0.25
check("11 ステップ1・確認問題11.1(1) 3c²/(32πGa) ≈ 5.3e40、T(1 s) ≈ 1.5e10 K（光子だけ）", round(coef11 / 1e40, 1) == 5.3 and round(T1s / 1e10, 1) == 1.5)
check("11 ステップ1・確認問題11.1(2) 5.4^(1/4) ≈ 1.52、T ≈ 1.0e10 K、kT ≈ 0.86 MeV",
      round(5.4**0.25, 2) == 1.52 and round(T1s / 5.4**0.25 / 1e10, 1) == 1.0 and round(8.617e-5 * T1s / 5.4**0.25 / 1e6, 2) == 0.86)
# g* = 10.75 と 3.36 での kT = 1 MeV の時刻（放射の密度 (π²/30) g* (kT)⁴/(ħc)³）
def _t_at(kTMeV, gs):
    u = math.pi**2 / 30 * gs * (kTMeV * 1.602e-13)**4 / (hbar * c)**3
    return 0.5 * math.sqrt(3 / (8 * math.pi * G * u / c**2))
check("11 ステップ1 5.4 = 10.75/2、電子と陽電子が消えたあと kT ≈ 1.15 MeV (t/1 s)^(-1/2)（g* = 3.36）",
      round(10.75 / 2, 1) == 5.4 and round(_t_at(1, 10.75), 2) == 0.74 and round(math.sqrt(_t_at(1, 3.36)), 2) == 1.15)
check("11 確認問題11.1(3) 0.8 MeV で 1.2 s、0.07 MeV で 270 s", round((0.86 / 0.8)**2, 1) == 1.2 and round((1.15 / 0.07)**2, -1) == 270)
check("11 ステップ1 0.07 MeV ≈ 8e8 K", round(0.07e6 / 8.617e-5 / 1e8) == 8)
np_f = math.exp(-1.293 / 0.8); Xf = np_f / (1 + np_f)
check("11 ステップ3・確認問題11.2(1) n/p ≈ 0.199（≈1/5）、X_n ≈ 0.166（≈1/6）", round(np_f, 3) == 0.199 and round(Xf, 3) == 0.166)
def _X(t, tau=880):
    return 0.166 * math.exp(-t / tau)
check("11 確認問題11.2(2) 180 s：e^(-180/880) ≈ 0.815、X_n ≈ 0.135、n/p ≈ 0.156、Y ≈ 0.27。250 s：0.753、0.125、0.143、0.25",
      round(math.exp(-180 / 880), 3) == 0.815 and round(_X(180), 3) == 0.135 and round(_X(180) / (1 - _X(180)), 3) == 0.156 and round(2 * _X(180), 2) == 0.27
      and round(math.exp(-250 / 880), 3) == 0.753 and round(_X(250), 3) == 0.125 and round(_X(250) / (1 - _X(250)), 3) == 0.143 and round(2 * _X(250), 2) == 0.25)
check("11 確認問題11.2(3) 寿命 88 s で X_n ≈ 0.0097、Y ≈ 0.02", round(_X(250, 88), 4) == 0.0097 and round(2 * _X(250, 88), 2) == 0.02)
npv = sp.symbols('r', positive=True)
check("11 ステップ5・例題 Y = 2X_n = 2r/(1 + r)、r = 1/7 で 0.25",
      sp.simplify(2 * (npv / (1 + npv)) - 2 * npv / (1 + npv)) == 0 and sp.Rational(2, 7) / (1 + sp.Rational(1, 7)) == sp.Rational(1, 4))
check("11 ステップ4・確認問題11.3(1) ln(1/η) ≈ 21.2、kT ≈ 0.10 MeV", round(math.log(1 / 6.1e-10), 1) == 21.2 and round(2.224 / math.log(1 / 6.1e-10), 2) == 0.10)
cD = 0.75 * 2**1.5 * (2 * z3 / math.pi**2) * 6.1e-10
fD = lambda kT: 3.2e-10 * (2 * math.pi * kT / 939)**1.5 * math.exp(2.224 / kT)
from scipy.optimize import brentq as _brentq
kTD = _brentq(lambda k: fD(k) - 1, 0.05, 0.08)
check("11 確認問題11.3(2) 係数 (3/4)·2^(3/2)·(2ζ(3)/π²)·η ≈ 3.2e-10、0.07 MeV で ≈ 0.20（1.0e-5、6.3e13）、0.06 MeV で ≈ 32、1 は約 0.067 MeV（7.7e8 K）",
      round(cD / 1e-10, 1) == 3.2 and round(fD(0.07), 2) == 0.20 and round((2 * math.pi * 0.07 / 939)**1.5 / 1e-5, 1) == 1.0
      and round(math.exp(2.224 / 0.07) / 1e13, 1) == 6.3 and round(fD(0.06)) == 32 and round(kTD, 3) == 0.067 and round(kTD * 1e6 / 8.617e-5 / 1e8, 1) == 7.7)
Egal = 3e10 * Lsun * 1e10 * yr
mHe = Egal / (0.0071 * c**2)
check("11 確認問題11.3(3) 3.6e54 J、0.0071c² ≈ 6.4e14 J/kg、5.7e39 kg ≈ 2.9e9 M_sun、約5%",
      round(Egal / 1e54, 1) == 3.6 and round(0.0071 * c**2 / 1e14, 1) == 6.4 and round(mHe / 1e39, 1) == 5.7 and round(mHe / Msun / 1e9, 1) == 2.9
      and round(mHe / Msun / 6e10 * 100) == 5)
check("11 図11.2 B/A：4He 7.074（28.30/4）、2H 1.112（2.224/2）", round(28.30 / 4, 3) == 7.075 and round(2.224 / 2, 3) == 1.112)

# ── 第12節 ──
kpc = 3.086e19
M82 = (2.3e5)**2 * 8.2 * kpc / G
check("12 例題・確認問題12.1(1) M(8.2 kpc) ≈ 2.0e41 kg ≈ 1.0e11 M_sun", round(M82 / 1e41, 1) == 2.0 and round(M82 / Msun / 1e11, 1) == 1.0)
M50 = (2.3e5)**2 * 50 * kpc / G
check("12 確認問題12.1(2) M(50 kpc) ≈ 1.2e42 kg ≈ 6.1e11 M_sun、星の約10倍", round(M50 / 1e42, 1) == 1.2 and round(M50 / Msun / 1e11, 1) == 6.1 and round(M50 / Msun / 6e10) == 10)
rho82 = (2.3e5)**2 / (4 * math.pi * G * (8.2 * kpc)**2)
check("12 確認問題12.1(3) ρ ≈ 9.9e-22 kg/m³、陽子 5.9e5 個/m³ ≈ 0.59 個/cm³", round(rho82 / 1e-22, 1) == 9.9 and round(rho82 / mp / 1e5, 1) == 5.9 and round(rho82 / mp / 1e6, 2) == 0.59)
rr, vv, GG = sp.symbols('r v G', positive=True)
check("12 ステップ2 M = v²r/G のとき ρ = (dM/dr)/(4πr²) = v²/(4πGr²)", sp.simplify(sp.diff(vv**2 * rr / GG, rr) / (4 * sp.pi * rr**2) - vv**2 / (4 * sp.pi * GG * rr**2)) == 0)
sg, RR, MM = sp.symbols('sigma R M', positive=True)
check("12 確認問題12.2(1) 2·(1/2)M·3σ² = (3/5)GM²/R から M = 5σ²R/G", sp.solve(sp.Eq(MM * 3 * sg**2, sp.Rational(3, 5) * GG * MM**2 / RR), MM) == [5 * sg**2 * RR / GG])
Mcl = 5 * (1e6)**2 * 2 * Mpc / G
check("12 確認問題12.2(2)(3) M ≈ 4.6e45 kg ≈ 2.3e15 M_sun、M/L ≈ 230", round(Mcl / 1e45, 1) == 4.6 and round(Mcl / Msun / 1e15, 1) == 2.3 and round(Mcl / Msun / 1e13, -1) == 230)
check("12 ステップ3・手が止まりやすいところ ふつうの物質 0.049、物質全体 0.31：暗黒物質 0.26 は約5倍、ふつうの物質は約6分の1",
      round(0.31 - 0.049, 2) == 0.26 and round((0.31 - 0.049) / 0.049) == 5 and round(0.31 / 0.049) == 6)
rL = 0.69 * 8.6e-27
check("12 式を読む・確認問題12.3(2) ρ_Λ ≈ 5.9e-27 kg/m³、陽子 3.5 個/m³、3.3e9 eV/m³（約 3e9）",
      round(rL / 1e-27, 1) == 5.9 and round(rL / mp, 1) == 3.5 and round(rL * c**2 / eV / 1e9, 1) == 3.3)
rho_s, p_s, Hs = sp.symbols('rho p H')
check("12 ステップ4・確認問題12.3(1) ρ̇ = 0 なら ρ + p/c² = 0、ρ + 3p/c² = −2ρ",
      sp.solve(sp.Eq(0 + 3 * Hs * (rho_s + p_s / sp.Symbol('c')**2), 0), p_s) == [-rho_s * sp.Symbol('c')**2]
      and sp.simplify(rho_s + 3 * (-rho_s)) == -2 * rho_s)
xs, Om, OL, H0s, ts = sp.symbols('x Omega_m Omega_L H_0 t', positive=True)
xsol = (sp.sqrt(Om / OL) * sp.sinh(sp.Rational(3, 2) * sp.sqrt(OL) * H0s * ts))**sp.Rational(2, 3)
lhs = (sp.diff(xsol, ts) / xsol)**2
rhs = H0s**2 * (Om * xsol**-3 + OL)
check("12 ステップ5 x = [√(Ω_m/Ω_Λ) sinh((3/2)√Ω_Λ H0 t)]^(2/3) が (ẋ/x)² = H0²(Ω_m x⁻³ + Ω_Λ) を満たす",
      all(abs(float((lhs - rhs).subs({Om: 0.31, OL: 0.69, H0s: 1.0, ts: tv}))) < 1e-12 for tv in (0.1, 0.5, 0.955)))
yv, As, Bs = sp.symbols('y A B', positive=True)
check("12 ステップ5 ∫dy/√(A + By²) = (1/√B) arsinh(y√(B/A))", sp.simplify(sp.diff(sp.asinh(yv * sp.sqrt(Bs / As)) / sp.sqrt(Bs), yv) - 1 / sp.sqrt(As + Bs * yv**2)) == 0)
H0t0 = 2 / (3 * math.sqrt(0.69)) * math.asinh(math.sqrt(0.69 / 0.31))
check("12 ステップ5 √0.69 ≈ 0.831、√(0.69/0.31) ≈ 1.492、√(1 + 0.69/0.31) ≈ 1.796、H0 t0 ≈ 0.955",
      round(math.sqrt(0.69), 3) == 0.831 and round(math.sqrt(0.69 / 0.31), 3) == 1.492 and round(math.sqrt(1 + 0.69 / 0.31), 3) == 1.796
      and round(2 / (3 * 0.831) * math.log(1.492 + 1.796), 3) == 0.955 and round(H0t0, 3) == 0.955)
invH0 = Mpc / 67.7e3 / yr
check("12 ステップ5 H0 = 67.7 km/s/Mpc で 1/H0 ≈ 1.44e10 年、t0 ≈ 1.38e10 年；臨界密度 ≈ 8.6e-27 kg/m³",
      round(invH0 / 1e10, 2) == 1.44 and round(H0t0 * invH0 / 1e10, 2) == 1.38 and round(3 * (67.7e3 / Mpc)**2 / (8 * math.pi * G) / 1e-27, 1) == 8.6)
check("12 ステップ6・確認問題12.3(3) (1+z)³ = 2Ω_Λ/Ω_m ≈ 4.5、z ≈ 0.65；等しいのは z ≈ 0.31（≈0.3）",
      round(2 * 0.69 / 0.31, 1) == 4.5 and round((2 * 0.69 / 0.31)**(1 / 3) - 1, 2) == 0.65 and round((0.69 / 0.31)**(1 / 3) - 1, 2) == 0.31)
xacc = (0.31 / (2 * 0.69))**(1 / 3)
check("12 確認問題12.3(3) 加速の始まりで sinh = 1/√2、arsinh(1/√2) ≈ 0.658、H0 t ≈ 0.528、t ≈ 7.6e9 年（今から約6.1e9 年前）",
      abs(xacc**1.5 * math.sqrt(0.69 / 0.31) - 1 / math.sqrt(2)) < 1e-12 and round(math.asinh(1 / math.sqrt(2)), 3) == 0.658
      and round(2 / (3 * math.sqrt(0.69)) * math.asinh(1 / math.sqrt(2)), 3) == 0.528
      and round(2 / (3 * math.sqrt(0.69)) * math.asinh(1 / math.sqrt(2)) * 1.44e10 / 1e9, 1) == 7.6
      and round((H0t0 - 2 / (3 * math.sqrt(0.69)) * math.asinh(1 / math.sqrt(2))) * 1.44e10 / 1e9, 1) == 6.1)
check("12 図12.2 放射と物質が等しい 1+z = 0.31/9.1e-5 ≈ 3400、放射は 0.01% ほど", round(0.31 / 9.1e-5, -2) == 3400 and round(9.1e-5 * 100, 2) == 0.01)
EPl = math.sqrt(hbar * c**5 / G) / eV
kmx = EPl * eV / (hbar * c)
uvac = hbar * c * kmx**4 / (8 * math.pi**2) / eV
check("12 深追い注意 プランクエネルギー ≈ 1.2e28 eV、光の2つの偏りの零点エネルギーで比は約 1e121（120桁ほど）",
      round(EPl / 1e28, 1) == 1.2 and 120 <= math.log10(uvac / 3.3e9) < 121.5)
vg = lambda r: math.sqrt(4.30e-6 * (6e10 * (1 - (1 + r / 3) * math.exp(-r / 3)) + 200**2 / 4.30e-6 * (r - 5 * math.atan(r / 5))) / r)
check("12 図12.1 G = 4.30e-6 kpc(km/s)²/M_sun、外側の速さ 10〜30 kpc でほぼ 200 km/s（±3）",
      round(G * Msun / kpc, 2) == 4.30 and all(abs(vg(r) - 200) < 3 for r in (10, 15, 20, 25, 30)))

# ── 入口テスト ──
Mfromorbit = 4 * math.pi**2 * au**3 / (G * yr**2)
check("入口1(1) 4π²(1 au)³/(G·(1 年)²) ≈ 2.0e30 kg", round(Mfromorbit / 1e30, 1) == 2.0)
check("入口1(2) 脱出速度 √(2GM/R) ≈ 6.2e5 m/s（約 620 km/s）", round(math.sqrt(2 * G * Msun / Rsun) / 1e5, 1) == 6.2)
check("入口2(1) (3/2)kT（1.5e7 K）≈ 3.1e-16 J ≈ 1.9 keV", round(1.5 * kB * 1.5e7 / 1e-16, 1) == 3.1 and round(1.5 * kB * 1.5e7 / (1e3 * eV), 1) == 1.9)
aRad = 4 * sigmaSB / c
check("入口2(2) a = 4σ/c ≈ 7.57e-16、u ≈ 3.8e13 J/m³、P ≈ 1.3e13 Pa", round(aRad / 1e-16, 2) == 7.57 and round(aRad * 1.5e7**4 / 1e13, 1) == 3.8 and round(aRad * 1.5e7**4 / 3 / 1e13, 1) == 1.3)
kF36 = (3 * math.pi**2 * 1e36)**(1 / 3)
check("入口2(3) (3π²·1e36)^(1/3) ≈ 3.09e12、p_F ≈ 3.3e-22、m_e c ≈ 2.7e-22、比 ≈ 1.2",
      round(kF36 / 1e12, 2) == 3.09 and round(1.055e-34 * kF36 / 1e-22, 1) == 3.3 and round(me * c / 1e-22, 1) == 2.7 and round(1.055e-34 * kF36 / (me * c), 1) == 1.2)
check("入口3(1) 938.272 + 939.565 − 1875.613 = 2.224 MeV", round(938.272 + 939.565 - 1875.613, 3) == 2.224)
kT15 = kB * 1.5e7
check("入口3(2) 1.440/2.0 = 0.72 MeV、kT ≈ 2.07e-16 J ≈ 1.3 keV、比 ≈ 560",
      round(1.440 / 2.0, 2) == 0.72 and round(kT15 / 1e-16, 2) == 2.07 and round(kT15 / (1e3 * eV), 1) == 1.3 and round(0.72e6 * eV / kT15, -1) == 560)
check("入口4(1) 太陽の r_s ≈ 2.95e3 m", round(2 * G * Msun / c**2 / 1e3, 2) == 2.95)
rc22 = 3 * (2.2e-18)**2 / (8 * math.pi * G)
check("入口4(2) H = 2.2e-18 で ρ_c ≈ 8.7e-27 kg/m³（陽子5個ほど）", round(rc22 / 1e-27, 1) == 8.7 and round(rc22 / mp) == 5)
aa, CC, tt = sp.symbols('a C t', positive=True)
asol = (sp.Rational(3, 2) * CC * tt)**sp.Rational(2, 3)
check("入口4(3) a = (3Ct/2)^(2/3) が ȧ = C a^(-1/2) を満たす", sp.simplify(sp.diff(asol, tt) - CC * asol**sp.Rational(-1, 2)) == 0)
# ── 到達テスト ──
dV = 1 / 0.130
check("到達1(1) d ≈ 7.69 pc、2.37e17 m、約25光年", round(dV, 2) == 7.69 and round(7.69 * pc / 1e17, 2) == 2.37 and round(7.69 * pc / ly) == 25)
MV = 0.03 - 5 * math.log10(0.769)
check("到達1(2) 5 log10 0.769 ≈ −0.57、M ≈ 0.60、10^(0.4·4.23) ≈ 49", round(5 * math.log10(0.769), 2) == -0.57 and round(MV, 2) == 0.60 and round(10**(0.4 * 4.23)) == 49)
check("到達1(3) T ≈ 9.66e3 K、(5772/9660)² ≈ 0.357、R ≈ 2.5 R_sun",
      round(2.898e-3 / 3.00e-7 / 1e3, 2) == 9.66 and round((5772 / 9660)**2, 3) == 0.357 and round(math.sqrt(49) * (5772 / 9660)**2, 1) == 2.5)
MV2 = 2.1 * Msun; RV2 = 2.5 * Rsun
check("到達2(1) 2.1²/2.5⁴ ≈ 0.113、P_c ≈ 1.5e13 Pa", round(2.1**2 / 2.5**4, 3) == 0.113 and round(3 * G * MV2**2 / (8 * math.pi * RV2**4) / 1e13, 1) == 1.5)
check("到達2(2) M ≈ 4.18e30 kg、R ≈ 1.74e9 m、T̄ ≈ 2.3e6 K",
      round(MV2 / 1e30, 2) == 4.18 and round(RV2 / 1e9, 2) == 1.74 and round(0.2 * 0.6 * 1.673e-27 * G * 4.18e30 / (kB * 1.74e9) / 1e6, 1) == 2.3)
EKH = 0.3 * G * 4.18e30**2 / 1.74e9
check("到達2(3) (3/10)GM²/R ≈ 2.0e41 J、49 L_sun ≈ 1.88e28 W、1.1e13 s ≈ 34万年",
      round(EKH / 1e41, 1) == 2.0 and round(49 * Lsun / 1e28, 2) == 1.88 and round(EKH / 1.88e28 / 1e13, 1) == 1.1 and round(EKH / 1.88e28 / yr / 1e4) == 34)
rhoV = 3 * 4.18e30 / (4 * math.pi * 1.74e9**3)
check("到達3(1)(2) ρ̄ ≈ 190 kg/m³、ℓ ≈ 0.13 m、t ≈ 7.8e10 s ≈ 2500 年",
      round(rhoV, -1) == 190 and round(1 / (0.040 * 190), 2) == 0.13 and round(1.74e9**2 / (0.13 * c) / 1e10, 1) == 7.8 and round(1.74e9**2 / (0.13 * c) / yr, -2) == 2500)
check("到達4(1) Δm = 0.028697 u、Q ≈ 26.7 MeV、割合 ≈ 0.0071", round(4 * 1.007825 - 4.002603, 6) == 0.028697 and round(0.028697 * 931.494, 1) == 26.7 and round(0.028697 / 4.0313, 4) == 0.0071)
Enuc = 7.1e-4 * 4.18e30 * c**2
check("到達4(2) 2.7e44 J、1.4e16 s、4.5e8 年、太陽の約20分の1",
      round(Enuc / 1e44, 1) == 2.7 and round(Enuc / 1.88e28 / 1e16, 1) == 1.4 and round(Enuc / 1.88e28 / yr / 1e8, 1) == 4.5 and round(1e10 / (Enuc / 1.88e28 / yr), -1) == 20)
check("到達4(3) 1.01⁴ ≈ 1.04、1.01²⁰ ≈ 1.22", round(1.01**4, 2) == 1.04 and round(1.01**20, 2) == 1.22)
check("到達5(1) 3^(-2.5) ≈ 0.064、6.4e8 年", round(3**-2.5, 3) == 0.064 and round(1e10 * 3**-2.5 / 1e8, 1) == 6.4)
rWD = 3 * 0.6 * Msun / (4 * math.pi * 9.0e6**3); neWD = rWD / (2 * 1.661e-27); kWD = (3 * math.pi**2 * neWD)**(1 / 3)
check("到達5(2) ρ̄ ≈ 3.9e8、n_e ≈ 1.2e35、(3π²n_e)^(1/3) ≈ 1.52e12、p_F ≈ 1.6e-22 ≈ 0.6 m_e c",
      round(rWD / 1e8, 1) == 3.9 and round(neWD / 1e35, 1) == 1.2 and round(kWD / 1e12, 2) == 1.52 and round(1.055e-34 * kWD / 1e-22, 1) == 1.6 and round(1.055e-34 * kWD / (me * c), 1) == 0.6)
rNS = 3 * 1.4 * Msun / (4 * math.pi * 1.2e4**3); xNS = G * 2.78e30 / (1.2e4 * c**2)
check("到達5(3) ρ̄ ≈ 3.8e17（原子核の約1.7倍）、GM/(Rc²) ≈ 0.17、√(1 − 0.34) ≈ 0.81",
      round(rNS / 1e17, 1) == 3.8 and round(rNS / 2.3e17, 1) == 1.7 and round(1.4 * Msun / 1e30, 2) == 2.78 and round(xNS, 2) == 0.17 and round(math.sqrt(1 - 0.34), 2) == 0.81)
check("到達6(1) r_s(10 M_sun) ≈ 29.5 km、1/12 ≈ 0.083、0.083/0.0071 ≈ 12",
      round(2 * G * 10 * Msun / c**2 / 1e3, 1) == 29.5 and round(1 / 12, 3) == 0.083 and round((1 / 12) / 0.0071) == 12)
Mdot = 1.26e39 / (0.1 * c**2)
check("到達6(2) L_Edd ≈ 1.26e39 W、Ṁ ≈ 1.4e23 kg/s、1年で 4.4e30 kg ≈ 2.2 M_sun",
      round(4 * math.pi * G * 1e8 * Msun * mp * c / 6.65e-29 / 1e39, 2) == 1.26 and round(Mdot / 1e23, 1) == 1.4 and round(1.4e23 * yr / 1e30, 1) == 4.4 and round(1.4e23 * yr / Msun, 1) == 2.2)
rin6 = 3 * 2.95e9
check("到達6(3) 3r_s ≈ 8.86e9 m（1e6 M_sun）、T ≈ 4.6e5 K",
      round(3 * 2 * G * 1e6 * Msun / c**2 / 1e9, 2) == 8.86 and round((1.26e36 / (2 * math.pi * 8.86e9**2 * sigmaSB))**0.25 / 1e5, 1) == 4.6)
check("到達7(1) v = 1.4e4 km/s、z ≈ 0.047", 70 * 200 == 14000 and round(1.4e4 / 3.0e5, 3) == 0.047)
check("到達7(2) T ≈ 3.0e3 K、n_γ ≈ 5.5e17 m^-3", round(2.725 * 1101 / 1e3, 1) == 3.0 and round(4.1e8 * 1101**3 / 1e17, 1) == 5.5)
check("到達7(3) e^(-200/880) ≈ 0.797、X_n ≈ 0.133、Y ≈ 0.27",
      round(math.exp(-200 / 880), 3) == 0.797 and round(math.exp(-200 / 880) / 6, 3) == 0.133 and round(2 * math.exp(-200 / 880) / 6, 2) == 0.27)
M8t = (2.2e5)**2 * 15 * kpc / G
check("到達8(1) M ≈ 3.4e41 kg ≈ 1.7e11 M_sun、見えない質量 1.2e11（約7割）",
      round(M8t / 1e41, 1) == 3.4 and round(M8t / Msun / 1e11, 1) == 1.7 and round(1.7 - 0.5, 1) == 1.2 and round(1.2 / 1.7, 1) == 0.7)
check("到達8(3) √0.7 ≈ 0.837、√(7/3) ≈ 1.528、ln 3.354 ≈ 1.210、H0 t0 ≈ 0.964、1/H0 ≈ 4.41e17 s ≈ 1.40e10 年、t0 ≈ 1.35e10 年、2/(3H0) ≈ 9.3e9 年",
      round(math.sqrt(0.7), 3) == 0.837 and round(math.sqrt(7 / 3), 3) == 1.528 and round(1.528 + math.sqrt(1 + 2.333), 3) == 3.354
      and round(math.log(3.354), 3) == 1.210 and round(2 / (3 * 0.837) * 1.210, 3) == 0.964
      and round(2 / (3 * math.sqrt(0.7)) * math.asinh(math.sqrt(0.7 / 0.3)), 3) == 0.964
      and round(Mpc / 70e3 / 1e17, 2) == 4.41 and round(Mpc / 70e3 / yr / 1e10, 2) == 1.40 and round(0.964 * 1.40, 2) == 1.35 and round(2 / 3 * 1.40e10 / 1e9, 1) == 9.3)

# ── 審査の直しで入った式と数（役7が足した検算） ──
mu_mix = 1 / (2 * 0.73 + 3 * 0.25 / 4)
check("2 例題（審査の直し 2-2）1/μ = 2X + 3Y/4 = 1.46 + 0.19 ≈ 1.65、μ ≈ 0.6", round(2 * 0.73 + 3 * 0.25 / 4, 2) == 1.65 and round(mu_mix, 1) == 0.6)
check("2（審査の直し 2-1）標準太陽模型の中心の圧力 2.5e16 Pa は一様な見積もり 1.3e14 Pa の約190倍", round(2.5e16 / 1.3e14, -1) == 190)
Tc10 = 0.6 * mp * G * 10 * Msun / (2 * kB * 5 * Rsun)
check("2 確認問題2.2（審査の直し 2-5）一様な星 T_c = μ m_p G M/(2 k_B R)、10 M☉・5 R☉ で約 1.4e7 K", round(Tc10 / 1e7, 1) == 1.4)
Rr, Ps = sp.symbols('R P_s', positive=True)
rr = sp.symbols('r', positive=True)
rho0 = sp.symbols('rho_0', positive=True)
Mr = sp.Rational(4, 3) * sp.pi * rho0 * rr**3
# 表面に圧力 P_s がかかる一様な球：P(r) = P_s + (2π/3) G ρ0² (R² − r²)
Gs = sp.symbols('G', positive=True)
Pr = Ps + sp.Rational(2, 3) * sp.pi * Gs * rho0**2 * (Rr**2 - rr**2)
Omega_u = -sp.integrate(Gs * Mr * 4 * sp.pi * rr**2 * rho0 / rr, (rr, 0, Rr))
lhs = 3 * sp.integrate(Pr * 4 * sp.pi * rr**2, (rr, 0, Rr)) + Omega_u
check("3 確認問題3.1(1)（審査の直し 3-4）一様な球で 3∫P dV + Ω = 4πR³P_s（P_s = 0 で 0）",
      sp.simplify(sp.diff(Pr, rr) + Gs * Mr * rho0 / rr**2) == 0 and sp.simplify(lhs - 4 * sp.pi * Rr**3 * Ps) == 0)
rho_avg = Msun / (4 / 3 * math.pi * Rsun**3)
ell4 = 1 / (1.0 * rho_avg)
t4 = (Rsun**2 / ell4) / c / yr
check("4 確認問題4.1(3)（審査の直し 4-7）κ = 1 m²/kg、平均の密度で ℓ ≈ 0.7 mm、出るまで約 7e4 年",
      round(ell4 * 1e4, 0) == 7 and round(t4 / 1e4, 0) == 7)
aM, aR = sp.symbols('alpha_M alpha_R')
# L ∝ R⁴ T⁴/(κ ρ R)·(1/R)… ステップ5：L ∝ R T⁴/(κ ρ)、T ∝ M/R、ρ ∝ M/R³、κ ∝ ρ T^(−7/2)
Ms, Rs_ = sp.symbols('M R', positive=True)
Tm = Ms / Rs_; rhom = Ms / Rs_**3; kap = rhom * Tm**sp.Rational(-7, 2)
Lm = sp.simplify(Rs_ * Tm**4 / (kap * rhom))
check("4 確認問題4.2(3)（審査の直し 4-8）κ ∝ ρT^(−7/2) なら L ∝ M^(11/2) R^(−1/2)", sp.simplify(Lm - Ms**sp.Rational(11, 2) * Rs_**sp.Rational(-1, 2)) == 0)
# n = 3 のレーン-エムデン方程式を数値で解いて ω3 = −ξ1² θ'(ξ1) ≈ 2.018
from scipy.integrate import solve_ivp
def le(x, y):
    th, dth = y
    return [dth, -max(th, 0)**3 - 2 * dth / x]
x0 = 1e-6
sol = solve_ivp(le, [x0, 10], [1 - x0**2 / 6, -x0 / 3], events=lambda x, y: y[0], rtol=1e-10, atol=1e-12, max_step=0.01)
xi1 = sol.t_events[0][0]; dth1 = sol.y_events[0][0][1]
check("7 ステップ2（役7）n = 3 のレーン-エムデン方程式を数値で解くと ξ₁ ≈ 6.897、ω₃ = −ξ₁²θ′(ξ₁) ≈ 2.018", round(xi1, 3) == 6.897 and round(-xi1**2 * dth1, 3) == 2.018)
hcG = hbar * c / G
check("7 式を読む（役7）(ħc/G)^(1/2) ≈ 2.2e-8 kg、核子の質量の約 1.3e19 倍、M_Ch はその3乗の核子 2e57 個ほど（太陽の核子 1.2e57 と同じ桁）、1.46 M☉",
      round(math.sqrt(hcG) * 1e8, 1) == 2.2 and round(math.sqrt(hcG) / amu / 1e19, 1) == 1.3 and round((math.sqrt(hcG) / amu)**3 / 1e57) == 2
      and round(Msun / mp / 1e57, 1) == 1.2 and round(2.018 * math.sqrt(3 * math.pi) / 2 * hcG**1.5 / (2 * amu)**2 / Msun, 2) == 1.46)
mn = 1.6749e-27
M2 = 2.0 * Msun; Nn = M2 / mn
R2 = (9 * math.pi / 4)**(2 / 3) * hbar**2 / (mn * G) * Nn**(5 / 3) / M2**2
rho2 = M2 / (4 / 3 * math.pi * R2**3)
comp = G * M2 / (R2 * c**2)
E2 = 3 / 5 * G * M2**2 / R2
check("7 確認問題7.2（審査の直し 7-8）2.0 M☉：R ≈ 9.8 km、ρ ≈ 1.0e18 kg/m³、GM/(Rc²) ≈ 0.30、振動数 0.63 倍、6.5e46 J（太陽の100億年の約540倍）",
      round(R2 / 1e3, 1) == 9.8 and round(rho2 / 1e18, 1) == 1.0 and round(comp, 2) == 0.30 and round(math.sqrt(1 - 2 * 0.30), 2) == 0.63
      and round(E2 / 1e46, 1) == 6.5 and round(E2 / (Lsun * 1e10 * yr), -1) == 540)
wd = G * Msun / 5.9e6
check("8 確認問題8.1(1)（審査の直し 8-8）1.0 M☉・5.9e6 m の白色矮星：GM/R ≈ 2.2e13 J/kg、c² の約 0.025％、核融合の 0.7％の約30分の1",
      round(wd / 1e13, 1) == 2.2 and round(wd / c**2 * 100, 3) == 0.025 and round(0.007 / (wd / c**2), -1) == 30)
check("9 確認問題9.1(2)（審査の直し 9-6）H₀ = 67.7 km/s/Mpc で 1/H₀ ≈ 4.56e17 s ≈ 1.44e10 年；H₀ = 70 なら年齢は約134.7億年（0.964/H₀）",
      round(3.086e22 / 6.77e4 / 1e17, 2) == 4.56 and round(3.086e22 / 6.77e4 / yr / 1e10, 2) == 1.44 and round(0.964 * 3.086e22 / 7.0e4 / yr / 1e8, 0) in (134, 135))
uN = math.pi**4 / (30 * 1.2020569)
check("10 確認問題10.2(3)（審査の直し 10-8）u/n_γ = π⁴k_BT/(30ζ(3)) ≈ 2.70 k_BT", round(uN, 2) == 2.70)
rhoc677 = 3 * (6.77e4 / 3.086e22)**2 / (8 * math.pi * G)
rhoc70 = 3 * (7.0e4 / 3.086e22)**2 / (8 * math.pi * G)
check("10 確認問題10.2(1)（審査の直し 10-6）臨界密度 3H₀²/(8πG)：67.7 で 8.6e-27、70 で 9.2e-27 kg/m³",
      round(rhoc677 * 1e27, 1) == 8.6 and round(rhoc70 * 1e27, 1) == 9.2)
check("10 確認問題10.1(1)・図10.1（役7）波長あたりの山 2.898e-3/2.725 ≈ 1.06 mm、振動数あたりの山 160 GHz の c/f ≈ 1.9 mm",
      round(2.898e-3 / 2.725 * 1e3, 2) == 1.06 and round(c / 160.2e9 * 1e3, 1) == 1.9)
check("12 確認問題12.1(1)（審査の直し 12-1）質量がすべて内側なら v(50 kpc) = 230 √(8.2/50) ≈ 93 km/s", round(230 * math.sqrt(8.2 / 50)) == 93)
wq = sp.symbols('w')
check("12 確認問題12.3(1)（審査の直し 12-3）加速の条件 ρc² + 3p < 0 は p = wρc² で w < −1/3", sp.solve(sp.Eq(1 + 3 * wq, 0), wq) == [sp.Rational(-1, 3)])
xx = sp.symbols('x', positive=True)
H0t0 = lambda OL: 2 / (3 * math.sqrt(OL)) * math.asinh(math.sqrt(OL / (1 - OL)))
check("12 確認問題12.3(2)（審査の直し 12-3）H₀t₀ = (2/(3√Ω_Λ)) arsinh √(Ω_Λ/Ω_m) は Ω_Λ → 0 で 2/3、0.69 で 0.955",
      abs(H0t0(1e-8) - 2 / 3) < 1e-6 and round(H0t0(0.69), 3) == 0.955)

print("すべて OK" if ok_all else "NG があります")
