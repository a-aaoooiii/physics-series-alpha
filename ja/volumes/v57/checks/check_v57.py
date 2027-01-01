#!/usr/bin/env python3
"""第57巻「素粒子物理」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v57/checks/check_v57.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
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


hbarc = 197.327  # MeV fm
hbar = 6.582e-22  # MeV s
alpha = 1 / 137.036
GF = 1.1663788e-5  # GeV^-2
MPl = 1.2209e19  # GeV
mp = 938.272; mn = 939.565; me = 0.51100; mmu = 105.658; mpi = 139.570  # MeV
MW = 80.37; MZ = 91.19  # GeV

# ── 第1節 素粒子と相互作用 ──
qch = {'u': Fr(2, 3), 'd': Fr(-1, 3), 's': Fr(-1, 3), 'ub': Fr(-2, 3), 'db': Fr(1, 3), 'sb': Fr(1, 3)}
Q = lambda *qs: sum(qch[x] for x in qs)
check("1 ステップ2 p = uud は 1、n = udd は 0、π⁺ = u d̄ は 1", Q('u', 'u', 'd') == 1 and Q('u', 'd', 'd') == 0 and Q('u', 'db') == 1)
check("1 ステップ5 G m_p² = (0.9383/1.221e19)² ≈ 5.9e-39；G_F m_p² ≈ 1.0e-5", round((0.9383 / 1.221e19)**2 * 1e39, 1) == 5.9 and round(1.166e-5 * 0.9383**2 * 1e5, 1) == 1.0)
check("1 ステップ4 W の到達距離 197.3/80370 ≈ 2.5e-3 fm", round(197.3 / 80370 * 1e3, 1) == 2.5)
check("1 図1.2 log10(1/137) ≈ −2.14、log10(1.0e-5) = −5.0、log10(5.9e-39) ≈ −38.2",
      round(math.log10(1 / 137.0), 2) == -2.14 and round(math.log10(1.03e-5), 1) == -5.0 and round(math.log10(5.9e-39), 1) == -38.2)
check("1 式を読む W は陽子の約86倍、例題 0.84/2.45e-3 ≈ 340", round(80370 / 938.27) == 86 and round(0.84 / 2.45e-3, -1) == 340)
check("1 例題 G m_p²/α ≈ 8.1e-37、a ≈ 2.45e-3 fm", round(5.9e-39 * 137.0 * 1e37, 1) == 8.1 and round(197.3 / 80370 * 1e3, 2) == 2.45)
check("1 ステップ6 n → p e ν̄：939.57 > 938.27 + 0.511", 939.57 - 938.27 - 0.511 > 0)
check("1 確認問題1.1(1) Δ⁺⁺ 2、Ω⁻ −1、Λ 0、K⁻ −1", Q('u', 'u', 'u') == 2 and Q('s', 's', 's') == -1 and Q('u', 'd', 's') == 0 and Q('s', 'ub') == -1)
check("1 確認問題1.1(2) 反陽子 ū ū d̄ は −1", Q('ub', 'ub', 'db') == -1)
check("1 確認問題1.1(3) qqq は k − 1（−1〜2）、q q̄ は −1〜1",
      sorted({Fr(2, 3) * k - Fr(1, 3) * (3 - k) for k in range(4)}) == [-1, 0, 1, 2]
      and sorted({a + b for a in (Fr(2, 3), Fr(-1, 3)) for b in (Fr(-2, 3), Fr(1, 3))}) == [-1, 0, 1])
check("1 確認問題1.2(1)(2) 1 fm = 5.07e-3 MeV⁻¹、Z の到達距離 2.16e-3 fm", round(1 / 197.3 * 1e3, 2) == 5.07 and round(197.3 / 91190 * 1e3, 2) == 2.16)
check("1 確認問題1.2(3) G m_e²/α ≈ 2.4e-43", round((0.511e-3 / 1.221e19)**2 * 137.0 * 1e43, 1) == 2.4)
ppi = (1776.9**2 - 139.57**2) / (2 * 1776.9)
check("1 確認問題1.3(3) τ⁻ → π⁻ν_τ：p = (m_τ² − m_π²)/(2m_τ) ≈ 883 MeV（エネルギー保存の式を満たす。第30巻 第4節の例題の π⁺ 崩壊とは別の崩壊にした）", round(ppi) == 883 and abs(math.sqrt(ppi**2 + 139.57**2) + ppi - 1776.9) < 1e-9)

# ── 第2節 崩壊と寿命 ──
check("2 ステップ1 Γ_μ ≈ 3.0e-10 eV、τ_Z ≈ 2.6e-25 s", round(6.582e-16 / 2.197e-6 * 1e10, 1) == 3.0 and round(6.582e-25 / 2.495 * 1e25, 1) == 2.6)
check("2 なぜ 2.6e-25 s で光は約 0.08 fm（陽子 0.84 fm の約1/10）", round(2.998e8 * 2.64e-25 * 1e15, 2) == 0.08 and round(0.84 / 0.079) == 11)
check("2 例題 Z：1744 + 3×84.0 + 499 ≈ 2495、B(ee) ≈ 3.4%、N_ν = 499/167 ≈ 3.0",
      abs(1744 + 3 * 84.0 + 499 - 2495) < 1 and round(84.0 / 2495 * 100, 1) == 3.4 and round(499 / 167, 1) == 3.0)
tt, Gm, Mm, Ee = sp.symbols('t Gamma M E', positive=True)
Aint = sp.integrate(sp.exp(sp.I * (Ee - Mm) * tt - Gm * tt / 2), (tt, 0, sp.oo), conds='none')
check("2 ステップ3 A(E) = 1/(Γ/2 − i(E − M))", sp.simplify(Aint - 1 / (Gm / 2 - sp.I * (Ee - Mm))) == 0)
check("2 ステップ3 |A|² = 1/((E − M)² + Γ²/4)", sp.simplify(sp.Abs(1 / (Gm / 2 - sp.I * (Ee - Mm)))**2 - 1 / ((Ee - Mm)**2 + Gm**2 / 4)) == 0)
xE = sp.Symbol('x', real=True)
fBW = (Gm / (2 * sp.pi)) / (xE**2 + Gm**2 / 4)
check("2 ステップ4・確認問題2.2(1) ∫f = 1、高さ 2/(πΓ)、M ± Γ/2 で半分", sp.simplify(sp.integrate(fBW, (xE, -sp.oo, sp.oo))) == 1
      and sp.simplify(fBW.subs(xE, 0) - 2 / (sp.pi * Gm)) == 0 and sp.simplify(fBW.subs(xE, Gm / 2) - fBW.subs(xE, 0) / 2) == 0)
check("2 式を読む ρ 4.4e-24 s、J/ψ 7.1e-21 s", round(6.582e-22 / 149 * 1e24, 1) == 4.4 and round(6.582e-22 / 0.0926 * 1e21, 1) == 7.1)
E1, E2, th = sp.symbols('E1 E2 theta', positive=True)
check("2 ステップ5 質量0の2粒子：M² = 2E1E2(1 − cos θ)", sp.simplify((E1 + E2)**2 - (E1**2 + E2**2 + 2 * E1 * E2 * sp.cos(th)) - 2 * E1 * E2 * (1 - sp.cos(th))) == 0)
M_, m1, m2 = sp.symbols('M m1 m2', positive=True)
E1s = (M_**2 + m1**2 - m2**2) / (2 * M_)
check("2 ステップ6 E1 = (M² + m1² − m2²)/(2M)、p² = [M² − (m1+m2)²][M² − (m1−m2)²]/(4M²)",
      sp.simplify(E1s**2 - m1**2 - (M_**2 - (m1 + m2)**2) * (M_**2 - (m1 - m2)**2) / (4 * M_**2)) == 0
      and sp.simplify(E1s + (M_**2 + m2**2 - m1**2) / (2 * M_) - M_) == 0)
check("2 確認問題2.1(1) τ ≈ 1.6e-22 s、75%・25%", round(6.582e-22 / 4.0 * 1e22, 1) == 1.6)
check("2 確認問題2.1(2) Γ ≈ 6.6e-6 eV、部分幅 ≈ 4.2e-6 eV", round(6.582e-22 / 1e-10 * 1e6 * 1e6, 1) == 6.6 and round(0.64 * 6.582e-6 * 1e6, 1) == 4.2)
ttau = 0.178 * 2.197e-6 * (105.66 / 1776.9)**5
check("2 確認問題2.1(3) τ_τ ≈ 2.9e-13 s", round(ttau * 1e13, 1) == 2.9)
check("2 確認問題2.2(2)(3) τ_ρ ≈ 4.4e-24 s、cτ ≈ 1.3 fm、(2/π) arctan 2 ≈ 0.70",
      round(6.582e-22 / 149 * 1e24, 1) == 4.4 and round(197.3 / 149, 1) == 1.3 and round(2 / math.pi * math.atan(2), 2) == 0.70)
pL = math.sqrt((1115.68**2 - 1077.84**2) * (1115.68**2 - 798.70**2)) / (2 * 1115.68)
check("2 確認問題2.3(1) Λ → pπ⁻：83003・606820、p ≈ 101 MeV", round(1115.68**2 - 1077.84**2) == 83003 and round(1115.68**2 - 798.70**2) == 606820 and round(pL) == 101)
cth = 1 - 0.13498**2 / 2
check("2 確認問題2.3(2) 1 − cos θ ≈ 0.00911、θ ≈ 7.7°", round(0.13498**2 / 2, 5) == 0.00911 and round(math.degrees(math.acos(cth)), 1) == 7.7)
check("2 確認問題2.3(3) L ≈ 71.6 × 7.80 ≈ 560 m", round(10000 / 139.57, 1) == 71.6 and round(10000 / 139.57 * 7.80, -1) == 560)

# ── 第3節 離散的な対称性 ──
thh, phh = sp.symbols('theta phi', real=True)
Y10 = sp.cos(thh); Y11 = sp.sin(thh) * sp.exp(sp.I * phh)
check("3 ステップ2・確認問題3.1(1) Y_10・Y_11 は r → −r で −1 倍",
      sp.simplify(Y10.subs(thh, sp.pi - thh) + Y10) == 0 and sp.simplify(Y11.subs({thh: sp.pi - thh, phh: phh + sp.pi}) + Y11) == 0)
# 2つの中性子で J = 1 をつくれる (l, S)：空間 (−1)^l とスピン（S=1 で +1、S=0 で −1）の積が −1
ok_states = [(l, S) for l in range(4) for S in (0, 1) if (-1)**l * (1 if S == 1 else -1) == -1 and abs(l - S) <= 1 <= l + S]
check("3 ステップ3 nn で J = 1 は l = 1、S = 1 だけ → η_π = −1", ok_states == [(1, 1)])
Cff = lambda l, S: (-1) * (-1)**l * (-1)**(S + 1)
check("3 ステップ5 C = (−1)·(−1)^l·(−1)^(S+1) = (−1)^(l+S)", all(Cff(l, S) == (-1)**(l + S) for l in range(4) for S in (0, 1)))
check("3 例題 寿命の比 142 ns/125 ps ≈ 1100、÷137 ≈ 8；図3.2 203.4 GHz ≈ 8.4e-4 eV",
      round(142e-9 / 125e-12, -2) == 1100 and round(142e-9 / 125e-12 / 137) == 8 and round(4.1357e-15 * 203.39e9 * 1e4, 1) == 8.4)
xx3, tt3, pp3, EE3 = sp.symbols('x t p E', real=True)
psi3 = sp.exp(sp.I * (pp3 * xx3 - EE3 * tt3))
phi3 = sp.conjugate(psi3).subs(tt3, -tt3)
check("3 ステップ6 ψ*(x, −t) は運動量 −p・エネルギー E の平面波", sp.simplify(phi3 - sp.exp(sp.I * (-pp3 * xx3 - EE3 * tt3))) == 0)
m3 = sp.Symbol('m', positive=True)
f3 = sp.Function('f')
H3 = lambda w: -sp.diff(w, xx3, 2) / (2 * m3)
psi_s = sp.exp(sp.I * (pp3 * xx3 - pp3**2 / (2 * m3) * tt3))
phi_s = sp.conjugate(psi_s).subs(tt3, -tt3)
check("3 ステップ6 自由粒子：ψ が解なら ψ*(x, −t) も解", sp.simplify(sp.I * sp.diff(psi_s, tt3) - H3(psi_s)) == 0 and sp.simplify(sp.I * sp.diff(phi_s, tt3) - H3(phi_s)) == 0)
check("3 確認問題3.1(3) 重陽子 J=1, P=+：(l, S) = (0, 1)・(2, 1)",
      [(l, S) for l in range(4) for S in (0, 1) if (-1)**l == 1 and abs(l - S) <= 1 <= l + S] == [(0, 1), (2, 1)])
check("3 確認問題3.2(2) ¹S₀ は 0⁻⁺、³S₁ は 1⁻⁻", (-(-1)**0, (-1)**(0 + 0)) == (-1, 1) and (-(-1)**0, (-1)**(0 + 1)) == (-1, -1))
check("3 確認問題3.3(2) 2π（l=0）は +1、3π（l=0）は −1", (-1)**2 == 1 and (-1)**3 == -1)

# ── 第4節 アイソスピンとフレーバー ──
from sympy.physics.quantum.cg import CG
half = sp.Rational(1, 2)
c1 = CG(1, 0, half, half, sp.Rational(3, 2), half).doit(); c2 = CG(1, 1, half, -half, sp.Rational(3, 2), half).doit()
check("4 ステップ3 |3/2, 1/2⟩ = √(2/3)|π⁰p⟩ + √(1/3)|π⁺n⟩", sp.simplify(c1 - sp.sqrt(sp.Rational(2, 3))) == 0 and sp.simplify(c2 - sp.sqrt(sp.Rational(1, 3))) == 0)
d1 = CG(1, -1, half, half, sp.Rational(3, 2), -half).doit(); d2 = CG(1, 0, half, -half, sp.Rational(3, 2), -half).doit()
e1 = CG(1, -1, half, half, half, -half).doit(); e2 = CG(1, 0, half, -half, half, -half).doit()
check("4 ステップ3 |3/2,−1/2⟩ = √(1/3)|π⁻p⟩ + √(2/3)|π⁰n⟩、|1/2,−1/2⟩ = √(1/3)|π⁰n⟩ − √(2/3)|π⁻p⟩（第42巻と同じコンドン-ショートレーの符号）、|π⁻p⟩ = √(1/3)|3/2⟩ − √(2/3)|1/2⟩、|π⁰n⟩ = √(2/3)|3/2⟩ + √(1/3)|1/2⟩",
      sp.simplify(d1 - sp.sqrt(sp.Rational(1, 3))) == 0 and sp.simplify(d2 - sp.sqrt(sp.Rational(2, 3))) == 0
      and sp.simplify(e1 + sp.sqrt(sp.Rational(2, 3))) == 0 and sp.simplify(e2 - sp.sqrt(sp.Rational(1, 3))) == 0
      and sp.simplify(CG(1, 1, half, -half, half, half).doit() - sp.sqrt(sp.Rational(2, 3))) == 0 and sp.simplify(CG(1, 0, half, half, half, half).doit() + sp.sqrt(sp.Rational(1, 3))) == 0)
lad = lambda j, m: sp.sqrt((j + m) * (j - m + 1))
check("4 ステップ3 昇降の係数 √3、√2、1、2", lad(sp.Rational(3, 2), sp.Rational(3, 2)) == sp.sqrt(3) and lad(1, 1) == sp.sqrt(2) and lad(half, half) == 1 and lad(sp.Rational(3, 2), half) == 2)
A32, A12 = sp.symbols('A32 A12')
amp_el = sp.Rational(1, 3) * A32 + sp.Rational(2, 3) * A12
amp_cx = sp.sqrt(2) / 3 * A32 - sp.sqrt(2) / 3 * A12
check("4 ステップ4 A_{1/2} = 0 で 1 : 1/9 : 2/9、π⁻p 全体は 1/3", (amp_el.subs(A12, 0)**2 / A32**2, sp.simplify(amp_cx.subs(A12, 0)**2 / A32**2)) == (sp.Rational(1, 9), sp.Rational(2, 9))
      and sp.Rational(1, 9) + sp.Rational(2, 9) == sp.Rational(1, 3))
check("4 確認問題4.2(3) A_{3/2} = 0 で 4/9 : 2/9 = 2 : 1", sp.simplify(amp_el.subs(A32, 0)**2 / amp_cx.subs(A32, 0)**2) == 2)
check("4 例題 pp → dπ⁺ と pn → dπ⁰ の比 2", sp.Rational(1, 1) / (1 / sp.sqrt(2))**2 == 2)
Qf = lambda I3, B, S: I3 + sp.Rational(B + S, 2)
check("4 ステップ5 p 1、Λ 0、K⁺ 1、Ω⁻ −1；確認問題4.3(1) Ξ⁰ 0、Ξ⁻ −1",
      Qf(half, 1, 0) == 1 and Qf(0, 1, -1) == 0 and Qf(half, 0, 1) == 1 and Qf(0, 1, -3) == -1 and Qf(half, 1, -2) == 0 and Qf(-half, 1, -2) == -1)
check("4 図4.2 Λ−N 177、Σ−N 254、Ξ−Λ 203、Ξ−Σ 125（100〜250 MeV ほど）",
      round(1115.68 - 938.9) == 177 and round(1193.15 - 938.9) == 254 and round(1318.3 - 1115.68) == 203 and round(1318.3 - 1193.15) == 125)
check("4 確認問題4.3(3) 8.08 MeV は 0.7%、254.37 MeV は 24%、比は約35分の1",
      round(1197.45 - 1189.37, 2) == 8.08 and round(8.08 / 1193 * 100, 1) == 0.7 and round(1192.64 - 938.27, 2) == 254.37
      and round(254.37 / ((1192.64 + 938.27) / 2) * 100) == 24 and round(23.9 / 0.68) == 35)
check("4 深追い注意 2m_u + m_d ≈ 9 MeV（10 MeV ほど）", round(2 * 2.16 + 4.70) == 9)

# ── 第5節 ゲージ原理 ──
xs = sp.symbols('x0:4', real=True)
qq5 = sp.Symbol('q', real=True)
Lam = sp.Function('Lambda')(*xs)
Af = [sp.Function(f'A{i}')(*xs) for i in range(4)]  # A_mu（下つき）
psi5 = sp.Function('psi')(*xs)
D = lambda Avec, f, mu: sp.diff(f, xs[mu]) - sp.I * qq5 * Avec[mu] * f
Ap = [Af[i] + sp.diff(Lam, xs[i]) for i in range(4)]
psip = sp.exp(sp.I * qq5 * Lam) * psi5
check("5 ステップ3 D'_μ(e^{iqΛ}ψ) = e^{iqΛ} D_μψ（4成分すべて）", all(sp.simplify(D(Ap, psip, mu) - sp.exp(sp.I * qq5 * Lam) * D(Af, psi5, mu)) == 0 for mu in range(4)))
Fm = lambda Avec, m, n: sp.diff(Avec[n], xs[m]) - sp.diff(Avec[m], xs[n])
check("5 ステップ4 F_μν はゲージ変換で不変", all(sp.simplify(Fm(Ap, m, n) - Fm(Af, m, n)) == 0 for m in range(4) for n in range(4)))
check("5 ステップ4 [D_μ, D_ν]ψ = −iq F_μν ψ", all(sp.simplify(D(Af, D(Af, psi5, n), m) - D(Af, D(Af, psi5, m), n) + sp.I * qq5 * Fm(Af, m, n) * psi5) == 0 for m in range(4) for n in range(m + 1, 4)))
eta = sp.diag(-1, 1, 1, 1)
AA = lambda Avec: sum(eta[i, i] * Avec[i]**2 for i in range(4))
dL = [sp.diff(Lam, xs[i]) for i in range(4)]
check("5 ステップ5 A_μA^μ → A_μA^μ + 2A^μ∂_μΛ + ∂_μΛ∂^μΛ", sp.simplify(AA(Ap) - AA(Af) - 2 * sum(eta[i, i] * Af[i] * dL[i] for i in range(4)) - sum(eta[i, i] * dL[i]**2 for i in range(4))) == 0)
# シュレディンガー方程式：iD_0ψ = −(1/2m)D_jD_jψ と最小結合
m5 = sp.Symbol('m', positive=True)
A0up = -Af[0]
lhs = sp.I * D(Af, psi5, 0) + sum(D(Af, D(Af, psi5, j), j) for j in (1, 2, 3)) / (2 * m5)
pi_ = lambda f, j: -sp.I * sp.diff(f, xs[j]) - qq5 * Af[j] * f
rhs = sp.I * sp.diff(psi5, xs[0]) - sum(pi_(pi_(psi5, j), j) for j in (1, 2, 3)) / (2 * m5) - qq5 * A0up * psi5
check("5 ステップ3 iD_0ψ = −(1/2m)D_jD_jψ ⇔ i∂_tψ = [π²/2m + qA⁰]ψ", sp.simplify(lhs - rhs) == 0)
# 確認問題5.2(3)：−F²/4 = (E² − B²)/2
Fmat = sp.Matrix(4, 4, lambda m, n: Fm(Af, m, n))
Fup = eta * Fmat * eta
FF = sum(Fmat[m, n] * Fup[m, n] for m in range(4) for n in range(4))
Evec = [-sp.diff(A0up, xs[j]) - sp.diff(Af[j], xs[0]) for j in (1, 2, 3)]
Bvec = [sp.diff(Af[3], xs[2]) - sp.diff(Af[2], xs[3]), sp.diff(Af[1], xs[3]) - sp.diff(Af[3], xs[1]), sp.diff(Af[2], xs[1]) - sp.diff(Af[1], xs[2])]
check("5 確認問題5.2(3) −(1/4)F_μνF^μν = (E² − B²)/2", sp.simplify(-FF / 4 - (sum(e**2 for e in Evec) - sum(b**2 for b in Bvec)) / 2) == 0)
lam5 = sp.Symbol('lambda', real=True)
A0s, Ax, Ay, Az = sp.symbols('A0 Ax Ay Az', real=True)
check("5 確認問題5.2(2) Λ = λt で A_μA^μ → A_μA^μ + 2λA⁰ − λ²", sp.simplify((-(A0s - lam5)**2 + Ax**2) - (-(A0s)**2 + Ax**2) - (2 * lam5 * A0s - lam5**2)) == 0)
xx5, yy5, BB5 = sp.symbols('x y B', real=True)
Av = sp.Matrix([-BB5 * yy5 / 2, BB5 * xx5 / 2, 0]); Avp = sp.Matrix([-BB5 * yy5, 0, 0]); L5 = -BB5 * xx5 * yy5 / 2
curlz = lambda v: sp.diff(v[1], xx5) - sp.diff(v[0], yy5)
check("5 確認問題5.3(1) どちらも B、Λ = −Bxy/2 で移り合う", curlz(Av) == BB5 and curlz(Avp) == BB5 and sp.simplify(Av + sp.Matrix([sp.diff(L5, xx5), sp.diff(L5, yy5), 0]) - Avp) == sp.zeros(3, 1))

# ── 第6節 非可換ゲージ理論 ──
s1 = sp.Matrix([[0, 1], [1, 0]]); s2 = sp.Matrix([[0, -sp.I], [sp.I, 0]]); s3 = sp.Matrix([[1, 0], [0, -1]])
T6 = [s1 / 2, s2 / 2, s3 / 2]
check("6 思い出そう・確認問題6.2(1) [T^a, T^b] = iε_abc T^c、tr(T^aT^b) = δ_ab/2",
      all(sp.simplify(T6[a] * T6[b] - T6[b] * T6[a] - sp.I * sum((sp.LeviCivita(a, b, c) * T6[c] for c in range(3)), sp.zeros(2, 2))) == sp.zeros(2, 2) for a in range(3) for b in range(3))
      and all((T6[a] * T6[b]).trace() == sp.Rational(1, 2) * (1 if a == b else 0) for a in range(3) for b in range(3)))
g6 = sp.Symbol('g', positive=True)
xs6 = sp.symbols('y0:2', real=True)  # 2つの座標で足りる（μ, ν = 0, 1）
Aa = [[sp.Function(f'A{a}_{m}')(*xs6) for m in range(2)] for a in range(3)]
al = [sp.Function(f'al{a}')(*xs6) for a in range(3)]
Amat = lambda m, AA: sum((AA[a][m] * T6[a] for a in range(3)), sp.zeros(2, 2))
eps6 = sp.Symbol('epsilon')
# 小さな変換の式：A' = U A U† − (i/g)(∂U)U†、U = 1 + iεg α^a T^a（ε の1次）
Uinf = sp.eye(2) + sp.I * eps6 * g6 * sum((al[a] * T6[a] for a in range(3)), sp.zeros(2, 2))
Udag = sp.eye(2) - sp.I * eps6 * g6 * sum((al[a] * T6[a] for a in range(3)), sp.zeros(2, 2))
ok62 = True
for m in range(2):
    Ap = Uinf * Amat(m, Aa) * Udag - sp.I / g6 * sp.diff(Uinf, xs6[m]) * Udag
    Ap1 = Ap.applyfunc(lambda e: sp.series(sp.expand(e), eps6, 0, 2).removeO())
    pred = sum(((Aa[c][m] + eps6 * sp.diff(al[c], xs6[m]) - eps6 * g6 * sum(sp.LeviCivita(a, b, c) * al[a] * Aa[b][m] for a in range(3) for b in range(3))) * T6[c] for c in range(3)), sp.zeros(2, 2))
    ok62 &= sp.simplify(Ap1 - pred) == sp.zeros(2, 2)
check("6 ステップ2 小さな変換 A'^c = A^c + ∂α^c − g ε_abc α^a A^b（ε の1次）", ok62)
# 場の強さ：[D_0, D_1]ψ = −ig F_01 ψ、F^c = ∂A^c − ∂A^c + g ε A^a A^b
psi6 = sp.Matrix([sp.Function('p1')(*xs6), sp.Function('p2')(*xs6)])
Dm = lambda m, v: sp.diff(v, xs6[m]) - sp.I * g6 * Amat(m, Aa) * v
F01 = sum(((sp.diff(Aa[c][1], xs6[0]) - sp.diff(Aa[c][0], xs6[1]) + g6 * sum(sp.LeviCivita(a, b, c) * Aa[a][0] * Aa[b][1] for a in range(3) for b in range(3))) * T6[c] for c in range(3)), sp.zeros(2, 2))
check("6 ステップ3 [D_μ, D_ν]ψ = −ig F_μν ψ（成分の式）", sp.simplify(Dm(0, Dm(1, psi6)) - Dm(1, Dm(0, psi6)) + sp.I * g6 * F01 * psi6) == sp.zeros(2, 1))
# 場の強さの変わり方：有限の U（定数でない）で F' = U F U†（数値で確かめる）
import random
random.seed(1)
def numcheck():
    x0, x1 = sp.symbols('x0 x1', real=True)
    th = [sp.Rational(3, 10) * x0 + sp.Rational(1, 5) * x1**2, sp.Rational(1, 2) * x0 * x1, sp.Rational(-2, 5) * x1]
    U = sp.exp(sp.I * sum((th[a] * T6[a] for a in range(3)), sp.zeros(2, 2)))
    U = sp.simplify(U)
    A = [[sp.Rational(1, 3) * x1, x0**2 / 5], [x0 * x1 / 7, sp.Rational(2, 9)], [x1 / 4, x0 / 3]]
    gg = sp.Rational(7, 10)
    Am = lambda m, AA: sum((AA[a][m] * T6[a] for a in range(3)), sp.zeros(2, 2))
    F = lambda AM0, AM1: sp.diff(AM1, x0) - sp.diff(AM0, x1) - sp.I * gg * (AM0 * AM1 - AM1 * AM0)
    A0, A1 = Am(0, A), Am(1, A)
    Ud = U.H
    A0p = U * A0 * Ud - sp.I / gg * sp.diff(U, x0) * Ud
    A1p = U * A1 * Ud - sp.I / gg * sp.diff(U, x1) * Ud
    diff = F(A0p, A1p) - U * F(A0, A1) * Ud
    vals = {x0: sp.Rational(3, 7), x1: sp.Rational(-2, 5)}
    return max(abs(complex(sp.N(e.subs(vals), 30))) for e in diff) < 1e-20
check("6 ステップ4 F' = U F U†（有限の変換、数値で）", numcheck())
check("6 確認問題6.3(1) N² − 1：SU(2) 3、SU(3) 8", [n * n - 1 for n in (2, 3)] == [3, 8] and all(n + n * (n - 1) == n * n for n in range(1, 6)))
Ab = sp.symbols('B1:4'); Ac = sp.symbols('C1:4'); al6 = sp.symbols('a1:4')
rot = lambda V: [V[c] - g6 * sum(sp.LeviCivita(a, b, c) * al6[a] * V[b] for a in range(3) for b in range(3)) for c in range(3)]
dot1 = sp.expand(sum(x * y for x, y in zip(rot(Ab), rot(Ac))))
check("6 確認問題6.1(3) ΣA^c_μ A^c_ν は1次の近さで変わらない", sp.simplify(sum(sp.diff(dot1, a6).subs({a: 0 for a in al6}) for a6 in al6)) == 0)
check("6 例題 a=3, b=1 で ε_312 = 1、A'² = −g α³ A¹", sp.LeviCivita(3, 1, 2) == 1)

# ── 第7節 粒子の交換と伝搬関数 ──
kk7, rr7, mm7 = sp.symbols('k r m', positive=True)
# 3次元の積分 ∫d³k/(2π)³ e^{ik·r}/(k²+m²) = (1/(2π² r)) ∫ k sin(kr)/(k²+m²) dk = e^{−mr}/(4πr)
I7 = sp.integrate(kk7 * sp.sin(kk7 * rr7) / (kk7**2 + mm7**2), (kk7, 0, sp.oo))
check("7 ステップ3・思い出そう ∫d³k e^{ik·r}/((2π)³(k²+m²)) = e^{−mr}/(4πr)", sp.simplify(I7 / (2 * sp.pi**2 * rr7) - sp.exp(-mm7 * rr7) / (4 * sp.pi * rr7)) == 0)
kv = sp.symbols('kx ky kz', real=True); x1v = sp.symbols('a1:4', real=True); x2v = sp.symbols('b1:4', real=True)
aa7 = sp.exp(-sp.I * sum(k * x for k, x in zip(kv, x1v))); bb7 = sp.exp(-sp.I * sum(k * x for k, x in zip(kv, x2v)))
check("7 ステップ2・確認問題7.1(2) |a + b|² = 2 + 2cos(k·r)", sp.simplify(sp.expand((aa7 + bb7) * sp.conjugate(aa7 + bb7)).rewrite(sp.cos) - 2 - 2 * sp.cos(sum(k * (x - y) for k, x, y in zip(kv, x1v, x2v)))) == 0)
check("7 例題 4.3 × (0.010/80.4)² ≈ 7e-8；g²/e² = 1/0.231 ≈ 4.3", round(4.3 * (0.010 / 80.4)**2 * 1e8) == 7 and round(1 / 0.231, 1) == 4.3)
check("7 確認問題7.2(1)(2) α/r ≈ 1.44 MeV；e^(−0.708r) ≈ 0.49、0.24、0.12", round(197.3 / 137.0, 2) == 1.44 and round(139.6 / 197.3, 3) == 0.708
      and [round(math.exp(-0.7075 * r), 2) for r in (1, 2, 3)] == [0.49, 0.24, 0.12])
check("7 確認問題7.3(2) 4.3 × 10000/(10000 + 6464) ≈ 2.6", round(80.4**2) == 6464 and round(4.3 * 10000 / (10000 + 6464), 1) == 2.6)
qq7, MM7 = sp.symbols('q M', positive=True)
check("7 確認問題7.3(1) 1/(q² + M²) ≈ (1/M²)(1 − q²/M²)", sp.simplify(sp.series(1 / (qq7**2 + MM7**2), qq7, 0, 4).removeO() - (1 / MM7**2) * (1 - qq7**2 / MM7**2)) == 0)
# ステップ6：1次元の模型で、静的なスカラー場のエネルギーの最小値が −(1/2)∫ρφ になること（φ が (−∂² + m²)φ = ρ を満たすとき）
xg = np.linspace(-30, 30, 3001); dx = xg[1] - xg[0]; m6 = 0.8
rho = np.exp(-(xg - 3)**2) + np.exp(-(xg + 3)**2)
N6 = len(xg); Lap = (np.diag(-2 * np.ones(N6)) + np.diag(np.ones(N6 - 1), 1) + np.diag(np.ones(N6 - 1), -1)) / dx**2
phi6 = np.linalg.solve(-Lap + m6**2 * np.eye(N6), rho)
dphi = np.diff(phi6) / dx
Hval = np.sum(0.5 * dphi**2) * dx + np.sum(0.5 * m6**2 * phi6**2 - rho * phi6) * dx
check("7 ステップ6 最小にする場で H = −(1/2)∫ρφ（数値、1次元の模型）", abs(Hval + 0.5 * np.sum(rho * phi6) * dx) < 1e-3 * abs(Hval))

# ── 第8節 ファインマン図 ──
sig = lambda s: 4 * math.pi * (1 / 137.0)**2 / (3 * s) * 0.1973**2 * 1e7  # nb（s は GeV²。巻の定数 α = 1/137.0、(ħc)² = 0.03893 GeV²·fm²、1 fm² = 10⁷ nb）
check("8 ステップ4 σ(μμ) = 4πα²/(3s) ≈ 86.9 nb/s[GeV²]（巻の定数で 86.88、CODATA の α・(ħc)² でも 86.86）", round(sig(1), 1) == 86.9 and round(4 * math.pi / 3 * (1 / 137.035999)**2 * 0.389379372e6, 1) == 86.9)
check("8 例題 √s = 10 GeV：0.87 nb、0.87 /s、1日 7.5e4", round(sig(100), 2) == 0.87 and round(0.868 * 86400 / 1e4, 1) == 7.5)
check("8 ステップ1・確認問題8.1(2) α_W = 0.65²/4π ≈ 0.034（1/30）、e ≈ 0.30、g/e ≈ 2.1",
      round(0.65**2 / (4 * math.pi), 3) == 0.034 and round(math.sqrt(4 * math.pi / 137.0), 2) == 0.30 and round(0.65 / math.sqrt(4 * math.pi / 137.0), 1) == 2.1)
Rf = lambda qs, Nc=3: Nc * sum(qs)
from fractions import Fraction as F8
uds = [F8(4, 9), F8(1, 9), F8(1, 9)]
check("8 ステップ5 R = 2/3 N_c、10/9 N_c、11/9 N_c", Rf(uds, 1) == F8(2, 3) and Rf(uds + [F8(4, 9)], 1) == F8(10, 9) and Rf(uds + [F8(4, 9), F8(1, 9)], 1) == F8(11, 9) and Rf(uds) == 2)
pp8, th8 = sp.symbols('p theta', positive=True)
check("8 確認問題8.2(1) 2p²(1 − cos θ) = 4p² sin²(θ/2)", sp.simplify(2 * pp8**2 * (1 - sp.cos(th8)) - 4 * pp8**2 * sp.sin(th8 / 2)**2) == 0)
check("8 確認問題8.2(3) 2.23e-4 GeV⁻² × 0.03893 ≈ 8.7e-6 fm² ≈ 87 nb（0.1973² = 0.03893）", round(4 * math.pi / (3 * 137.0**2) * 1e4, 2) == 2.23 and round(0.1973**2, 5) == 0.03893 and round(2.23e-4 * 0.03893 * 1e6, 1) == 8.7 and round(8.7e-6 * 1e7) == 87)
check("8 確認問題8.3(1)(2) R 10/3・11/3（1つなら 1.1・1.2）；√s = 12 GeV で 0.60 nb、6 /s、ハドロン 22 /s",
      round(10 / 3, 1) == 3.3 and round(11 / 3, 1) == 3.7 and round(10 / 9, 1) == 1.1 and round(11 / 9, 1) == 1.2
      and round(86.9 / 144, 2) == 0.60 and round(86.9 / 144 * 1e-33 * 1e34) == 6 and round(86.9 / 144 * 1e-33 * 1e34 * 11 / 3) == 22)

# ── 第9節 強い相互作用 ──
aS = lambda Q, nf=5, Lam=0.1: 12 * math.pi / ((33 - 2 * nf) * math.log(Q**2 / Lam**2))
check("9 ステップ4 α_s(10) ≈ 0.18、α_s(91.2) ≈ 0.12；確認問題9.2(1) α_s(1000) ≈ 0.089",
      round(aS(10), 2) == 0.18 and round(aS(91.2), 2) == 0.12 and round(aS(1000), 3) == 0.089 and round(2 * math.log(1e4), 1) == 18.4)
check("9 確認問題9.2(2) n_f ≤ 16 で 33 − 2n_f > 0、17 で負", 33 - 2 * 16 > 0 and 33 - 2 * 17 < 0)
check("9 確認問題9.2(3) α_s(34) ≈ 0.141、R ≈ 3.83", round(aS(34), 3) == 0.141 and round(11 / 3 * (1 + aS(34) / math.pi), 2) == 3.83)
check("9 例題 0.9 GeV/fm ≈ 1.44e5 N、1.44e5/9.8 ≈ 1.5e4 kg（15トン）", round(0.9 * 1.602e-10 / 1e-15 / 1e5, 2) == 1.44 and round(1.44e5 / 9.8 / 1e4, 1) == 1.5)
Vq = lambda r: -0.079 / r + 0.9 * r
check("9 確認問題9.3(1)(2) r = √(a/κ) ≈ 0.30 fm；ΔV ≈ 1.0 GeV（約7個分）", round(math.sqrt(0.079 / 0.9), 2) == 0.30 and round(Vq(1.5) - Vq(0.5), 1) == 1.0 and round((Vq(1.5) - Vq(0.5)) / 0.14) == 7)
check("9 図9.2 V(0.1) ≈ −0.70、V(1) ≈ 0.82、V(1.5) ≈ 1.30 GeV", round(Vq(0.1), 2) == -0.70 and round(Vq(1.0), 2) == 0.82 and round(Vq(1.5), 2) == 1.30)
# 完全反対称：ε_ijk q_i q_j q_k は 1 と 2 の入れかえで符号が変わる（非可換な記号で）
qa = sp.symbols('qa1:4', commutative=False); qb = sp.symbols('qb1:4', commutative=False)
st9 = sum(sp.LeviCivita(i, j, k) * qa[i] * qb[j] * qa[k] for i in range(3) for j in range(3) for k in range(3))
check("9 ステップ1・確認問題9.1(1) 完全反対称な組み合わせ（色の3つの添字）", sum(sp.LeviCivita(i, j, k) * sp.LeviCivita(j, i, k) for i in range(3) for j in range(3) for k in range(3)) == -6)
check("9 確認問題9.1(3) 9 − 1 = 8", 3 * 3 - 1 == 8)

# ── 第10節 弱い相互作用 ──
G10 = 1.166e-5; hb10 = 6.582e-25  # GeV^-2, GeV s
mmuG = 0.10566
Gam_mu = G10**2 * mmuG**5 / (192 * math.pi**3)
check("10 ステップ2 Γ = G_F² m_μ⁵/(192π³) ≈ 3.01e-19 GeV、τ ≈ 2.19e-6 s（測定 2.197e-6）",
      rel(Gam_mu, 3.01e-19, 0.005) and rel(hb10 / Gam_mu, 2.19e-6, 0.005) and abs(hb10 / Gam_mu - 2.197e-6) / 2.197e-6 < 0.01)
check("10 ステップ1 G_F m_p² ≈ 1.0e-5", rel(G10 * 0.938272**2, 1.0e-5, 0.03))
check("10 ステップ3 到達距離 1/M_W ≈ 2.5e-3 fm", rel(0.197327 / 80.4, 2.5e-3, 0.03))
g2_10 = 4 * math.sqrt(2) * G10 * 80.4**2
check("10 式を読む g² = 4√2 G_F M_W² ≈ 0.43、g ≈ 0.65、e(1/137) ≈ 0.30 の約2倍",
      rel(g2_10, 0.43, 0.01) and rel(math.sqrt(g2_10), 0.65, 0.01) and rel(math.sqrt(4 * math.pi / 137), 0.30, 0.02) and 1.9 < math.sqrt(g2_10) / math.sqrt(4 * math.pi / 137) < 2.3)
gW, MW_, GFs = sp.symbols('g M_W G_F', positive=True)
check("10 ステップ3・8 G_F/√2 = g²/(8M_W²) から M_W² = √2 g²/(8G_F)、g² = 4πα/sin²θ を入れて πα/(√2 G_F sin²θ)",
      sp.simplify(sp.solve(sp.Eq(GFs / sp.sqrt(2), gW**2 / (8 * MW_**2)), MW_)[0]**2 - sp.sqrt(2) * gW**2 / (8 * GFs)) == 0
      and sp.simplify((sp.sqrt(2) * gW**2 / (8 * GFs)).subs(gW**2, 4 * sp.pi * sp.Symbol('a') / sp.Symbol('s')) - sp.pi * sp.Symbol('a') / (sp.sqrt(2) * GFs * sp.Symbol('s'))) == 0)
# γ^5 とヘリシティ
I2 = sp.eye(2); Z2 = sp.zeros(2, 2)
s1 = sp.Matrix([[0, 1], [1, 0]]); s2 = sp.Matrix([[0, -sp.I], [sp.I, 0]]); s3 = sp.Matrix([[1, 0], [0, -1]])
blk = lambda a, b, c_, d: sp.Matrix(sp.BlockMatrix([[a, b], [c_, d]]))
g0 = blk(I2, Z2, Z2, -I2); gi = [blk(Z2, s, -s, Z2) for s in (s1, s2, s3)]
al = [blk(Z2, s, s, Z2) for s in (s1, s2, s3)]
g5 = sp.I * g0 * gi[0] * gi[1] * gi[2]
check("10 ステップ7・確認問題10.2(1) γ^i = βα_i、γ⁵ = iγ⁰γ¹γ²γ³ = [[0,I],[I,0]]、(γ⁵)² = I、γ^μ と反交換、γ¹γ² = diag(−iσ3, −iσ3)、γ¹γ²γ³ = [[0,−iI],[iI,0]]",
      all(gi[k] == g0 * al[k] for k in range(3)) and g5 == blk(Z2, I2, I2, Z2) and g5 * g5 == sp.eye(4)
      and all(g5 * G + G * g5 == sp.zeros(4, 4) for G in [g0] + gi)
      and gi[0] * gi[1] == blk(-sp.I * s3, Z2, Z2, -sp.I * s3) and gi[0] * gi[1] * gi[2] == blk(Z2, -sp.I * I2, sp.I * I2, Z2))
E_, m_, p_ = sp.symbols('E m p', positive=True)
def uh(h, phi, E, m, p):
    low = 2 * h * p / (E + m) * phi
    return sp.sqrt(E + m) * sp.Matrix([phi[0], phi[1], low[0], low[1]])
PL = (sp.eye(4) - g5) / 2
phiv = sp.Matrix([1, 0])  # p を z の向きにとると、σ_z の固有ベクトルがヘリシティの状態
ok7 = True
for h in (sp.Rational(-1, 2), sp.Rational(1, 2)):
    phih = sp.Matrix([1, 0]) if h > 0 else sp.Matrix([0, 1])
    u = uh(h, phih, E_, m_, p_)
    # 定義どおり：上の2成分の (σ·p̂)φ = 2hφ（p̂ = z）
    ok7 &= (s3 * phih == 2 * h * phih)
    v = PL * u
    ok7 &= sp.simplify(v - sp.sqrt(E_ + m_) / 2 * (1 - 2 * h * p_ / (E_ + m_)) * sp.Matrix([phih[0], phih[1], -phih[0], -phih[1]])) == sp.zeros(4, 1)
    ok7 &= sp.simplify((v.H * v)[0] - (E_ + m_ - 2 * h * p_)**2 / (2 * (E_ + m_))) == 0
    # 質量0：γ⁵ u = 2h u
    u0 = uh(h, phih, p_, 0, p_)
    ok7 &= sp.simplify(g5 * u0 - 2 * h * u0) == sp.zeros(4, 1)
check("10 ステップ7 (1−γ⁵)/2 u_h = √(E+m)/2 (1 − 2hp/(E+m))(φ, −φ)、2乗 (E+m−2hp)²/(2(E+m))、質量0で γ⁵u = 2h u", ok7)
sumh = ((E_ + m_ + p_)**2 + (E_ + m_ - p_)**2) / (2 * (E_ + m_))
difh = ((E_ + m_ + p_)**2 - (E_ + m_ - p_)**2) / (2 * (E_ + m_))
pp = sp.sqrt(E_**2 - m_**2)
check("10 ステップ7・定理 和 2E、差 2p（p² = (E−m)(E+m)）、割合 (1 ± v)/2",
      sp.simplify(sumh.subs(p_, pp) - 2 * E_) == 0 and sp.simplify(difh - 2 * p_) == 0
      and sp.simplify((2 * E_ + 2 * p_) / (4 * E_) - (1 + p_ / E_) / 2) == 0)
mpiM, mmuM, meM = 139.57, 105.66, 0.511
check("10 例題 1 − v = 2m_l²/(m_π² + m_l²)（2体、m_ν = 0）、比 ≈ 1.28e-4、19479.5・8315.7",
      sp.simplify(1 - (sp.Symbol('M')**2 - sp.Symbol('l')**2) / (sp.Symbol('M')**2 + sp.Symbol('l')**2) - 2 * sp.Symbol('l')**2 / (sp.Symbol('M')**2 + sp.Symbol('l')**2)) == 0
      and rel((meM / mmuM)**2 * ((mpiM**2 - meM**2) / (mpiM**2 - mmuM**2))**2, 1.28e-4, 0.005)
      and round(mpiM**2 - meM**2, 1) == 19479.5 and round(mpiM**2 - mmuM**2, 1) == 8315.7
      and abs(1.28e-4 / 1.23e-4 - 1) < 0.045)
A10 = math.sqrt(math.pi / 128 / (math.sqrt(2) * G10))
check("10 ステップ8・到達6(4) √(π/128/(√2 G_F)) ≈ 38.58 GeV（G_F = 1.166e-5）、√0.231 ≈ 0.4806、M_W ≈ 80.3 GeV；√0.23 ≈ 0.4796 で 80.4 GeV",
      round(A10, 2) == 38.58 and round(math.sqrt(0.231), 4) == 0.4806 and round(A10 / math.sqrt(0.231), 1) == 80.3
      and round(math.sqrt(0.23), 4) == 0.4796 and round(38.58 / 0.4796, 1) == 80.4)
check("10 ステップ9 cos θ_W ≈ 0.877、M_Z ≈ 80.3/0.877 ≈ 91.6 GeV", round(math.sqrt(1 - 0.231), 3) == 0.877 and round(80.3 / 0.877, 1) == 91.6)
check("10 ステップ9 Γ(Z→νν̄) = G_F M_Z³/(12√2π) ≈ 166 MeV", rel(G10 * 91.19**3 / (12 * math.sqrt(2) * math.pi) * 1000, 166, 0.005))
check("10 式を読む g²/e² = 1/sin²θ_W ≈ 4.3", rel(1 / 0.231, 4.3, 0.01))
check("10 手が止まりやすいところ (1 − v)/2 ≈ m²/(4E²)、1 eV・1 MeV で約 2.5e-13（10⁻¹³ ほど）",
      rel((1 - math.sqrt(1 - (1e-6)**2)) / 2, (1e-6)**2 / 4, 1e-3) and 1e-13 < (1e-6)**2 / 4 < 1e-12)
# 確認問題
Gm10 = hb10 / 2.197e-6
check("10 確認問題10.1(2) Γ ≈ 2.996e-19 GeV、192π³ ≈ 5953、0.10566⁵ ≈ 1.317e-5、G_F ≈ 1.164e-5、0.2% で合う",
      rel(Gm10, 2.996e-19, 0.0005) and round(192 * math.pi**3) == 5953 and rel(mmuG**5, 1.317e-5, 0.001)
      and rel(math.sqrt(192 * math.pi**3 * Gm10 / mmuG**5), 1.164e-5, 0.001) and abs(1.164 / 1.166 - 1) < 0.0025)
check("10 確認問題10.1(3) 1/(1 + q²/M_W²)、1/6464、ずれ ≈ 0.015%", round(80.4**2) == 6464 and rel(1 - 1 / (1 + 1 / 80.4**2), 0.015e-2, 0.04))
E1, p1 = 1.511, math.sqrt(1.511**2 - 0.511**2)
check("10 確認問題10.2(2) E = 1.511、p ≈ 1.422、v ≈ 0.941、97.1% と 2.9%",
      rel(p1, 1.422, 0.0005) and round(p1 / E1, 3) == 0.941 and round((1 + p1 / E1) / 2, 3) == 0.971 and round((1 - p1 / E1) / 2, 3) == 0.029)
vmu = (mpiM**2 - mmuM**2) / (mpiM**2 + mmuM**2)
check("10 確認問題10.2(3) 19479.8・11164.0、v ≈ 0.271、1 − v ≈ 0.729、電子 2.7e-5（0.2611、19480）、比 ≈ 2.7e4",
      round(mpiM**2, 1) == 19479.8 and round(mmuM**2, 1) == 11164.0 and round(vmu, 3) == 0.271 and round(1 - vmu, 3) == 0.729
      and round(meM**2, 4) == 0.2611 and rel(2 * meM**2 / (mpiM**2 + meM**2), 2.7e-5, 0.01) and rel((1 - vmu) / (2 * meM**2 / (mpiM**2 + meM**2)), 2.7e4, 0.01))
A137 = math.sqrt(math.pi / 137.0 / (math.sqrt(2) * G10))
check("10 確認問題10.3(1) α = 1/137.0 で 37.29 GeV、M_W ≈ 77.6 GeV、約 3.5% 小さい",
      rel(A137, 37.29, 0.0005) and rel(A137 / math.sqrt(0.231), 77.6, 0.001) and abs((80.4 - 77.6) / 80.4 - 0.035) < 0.002)
check("10 確認問題10.3(2) e² = 4π/128 ≈ 0.0982、g² = 0.4225、sin²θ_W ≈ 0.23",
      rel(4 * math.pi / 128, 0.0982, 0.001) and abs(0.65**2 - 0.4225) < 1e-12 and round(4 * math.pi / 128 / 0.4225, 2) == 0.23)
check("10 確認問題10.3(3) 100²/(100² + 80.4²) ≈ 0.607、比 ≈ 2.6",
      round(1e4 / (1e4 + 80.4**2), 3) == 0.607 and round(4.3 * 1e4 / (1e4 + 80.4**2), 1) == 2.6)

# ── 第11節 ヒッグス機構 ──
mu_, lam_, v_, h_, chi_, s_ = sp.symbols('mu lambda v h chi s', positive=True)
p1, p2 = sp.symbols('phi_1 phi_2', real=True)
Vp = -mu_**2 / 2 * (p1**2 + p2**2) + lam_ / 4 * (p1**2 + p2**2)**2
phc = (p1 + sp.I * p2) / sp.sqrt(2)
check("11 ステップ1 V = −μ²|φ|² + λ|φ|⁴ = −(μ²/2)(φ₁²+φ₂²) + (λ/4)(φ₁²+φ₂²)²、最小は |φ|² = μ²/(2λ) = v²/2、v = μ/√λ",
      sp.simplify(-mu_**2 * (p1**2 + p2**2) / 2 + lam_ * ((p1**2 + p2**2) / 2)**2 - Vp) == 0
      and sp.solve(sp.diff(-mu_**2 * s_ + lam_ * s_**2, s_), s_) == [mu_**2 / (2 * lam_)])
Vexp = sp.expand(Vp.subs({p1: v_ + h_, p2: chi_}).subs(mu_, sp.sqrt(lam_) * v_))
c_h = Vexp.coeff(h_, 1).subs(chi_, 0); c_hh = Vexp.coeff(h_, 2).subs(chi_, 0); c_cc = Vexp.coeff(chi_, 2).subs(h_, 0)
check("11 ステップ2 μ² = λv² で1次の項が0、h² の係数 λv²（m_h² = 2λv² = 2μ²）、χ² の係数0",
      sp.simplify(c_h) == 0 and sp.simplify(c_hh - lam_ * v_**2) == 0 and sp.simplify(c_cc) == 0
      and sp.expand((v_**2 + 2 * v_ * h_ + h_**2 + chi_**2)**2).coeff(h_, 2).subs(chi_, 0) == 6 * v_**2
      and sp.expand((v_**2 + 2 * v_ * h_ + h_**2 + chi_**2)**2).coeff(chi_, 2).subs(h_, 0) == 2 * v_**2)
check("11 確認問題11.1(2) h の3次の項 λv h³", sp.simplify(Vexp.coeff(h_, 3).subs(chi_, 0) - lam_ * v_) == 0)
q_, A_ = sp.symbols('q A', real=True)
dh = sp.Symbol('dh', real=True)
Dphi = (dh - sp.I * q_ * A_ * (v_ + h_)) / sp.sqrt(2)
check("11 ステップ3・確認問題11.2(1) (D φ)*(D φ) = (1/2)(∂h)² + (1/2)q²(v+h)²A²、質量 qv",
      sp.simplify(sp.expand(sp.conjugate(Dphi) * Dphi) - (dh**2 / 2 + q_**2 * (v_ + h_)**2 * A_**2 / 2)) == 0)
check("11 ステップ4 自由度 2 + 2 = 1 + 3", 2 + 2 == 1 + 3)
gg, gp = sp.symbols("g g'", positive=True)
W1, W2, W3, Bf = sp.symbols('W1 W2 W3 B', real=True)
s1 = sp.Matrix([[0, 1], [1, 0]]); s2 = sp.Matrix([[0, -sp.I], [sp.I, 0]]); s3 = sp.Matrix([[1, 0], [0, -1]])
M = gg * (W1 * s1 + W2 * s2 + W3 * s3) / 2 + gp / 2 * Bf * sp.eye(2)
vev = sp.Matrix([0, v_ / sp.sqrt(2)])
Dv = M * vev
check("11 ステップ5 (gW^aT^a + g'B/2)(0, v/√2) = v/(2√2)(g(W1 − iW2), −gW3 + g'B)",
      sp.simplify(Dv - v_ / (2 * sp.sqrt(2)) * sp.Matrix([gg * (W1 - sp.I * W2), -gg * W3 + gp * Bf])) == sp.zeros(2, 1))
quad = sp.expand((Dv.H * Dv)[0])
check("11 ステップ5 |D⟨Φ⟩|² = (v²/8)[g²(W1² + W2²) + (gW3 − g'B)²]、M_W = gv/2、M_Z = √(g²+g'²)v/2",
      sp.simplify(quad - v_**2 / 8 * (gg**2 * (W1**2 + W2**2) + (gg * W3 - gp * Bf)**2)) == 0)
cW = gg / sp.sqrt(gg**2 + gp**2); sW = gp / sp.sqrt(gg**2 + gp**2)
Zf, Af = sp.symbols('Z A_f', real=True)
sub = {W3: cW * Zf + sW * Af, Bf: -sW * Zf + cW * Af}
mass = sp.expand((gg * W3 - gp * Bf)**2).subs(sub)
T3, Yh = sp.symbols('T3 Y', real=True)
cpl = sp.expand((gg * W3 * T3 + gp * Yh / 2 * Bf).subs(sub))
check("11 ステップ5・確認問題11.3(1) (gW3 − g'B)² = (g²+g'²)Z²（A は質量0）、A の係数 e(T3 + Y/2)、e = gg'/√(g²+g'²) = g sinθ",
      sp.simplify(mass - (gg**2 + gp**2) * Zf**2) == 0 and sp.simplify(cpl.coeff(Af) - gg * gp / sp.sqrt(gg**2 + gp**2) * (T3 + Yh / 2)) == 0
      and sp.simplify(gg * gp / sp.sqrt(gg**2 + gp**2) - gg * sW) == 0)
check("11 ステップ6 G_F/√2 = g²/(8M_W²) に M_W = gv/2 → 1/(2v²)",
      sp.simplify(gg**2 / (8 * (gg * v_ / 2)**2) - 1 / (2 * v_**2)) == 0)
vval = (math.sqrt(2) * 1.166e-5)**-0.5
check("11 例題 √2 G_F ≈ 1.649e-5、v ≈ 246 GeV、g = 2×80.4/246.2 ≈ 0.653、λ ≈ 0.13、y_t ≈ 0.99、y_e ≈ 2.9e-6",
      rel(math.sqrt(2) * 1.166e-5, 1.649e-5, 0.001) and round(vval) == 246 and round(2 * 80.4 / 246.2, 3) == 0.653
      and round(125.2**2 / (2 * 246.2**2), 2) == 0.13 and round(math.sqrt(2) * 172.6 / 246.2, 2) == 0.99
      and rel(math.sqrt(2) * 0.000511 / 246.2, 2.9e-6, 0.02))
check("11 式を読む π 中間子は陽子の約7分の1", round(938.272 / 139.57) == 7)
check("11 確認問題11.1(3) λ ≈ 0.129、μ ≈ 88.5 GeV", round(125.2**2 / (2 * 246.2**2), 3) == 0.129 and round(125.2 / math.sqrt(2), 1) == 88.5)
gz2 = 0.653**2 + 0.358**2
check("11 確認問題11.3(2) 0.4264 + 0.1282 = 0.5546、M_Z ≈ 91.7 GeV、cosθ ≈ 0.877、80.4/0.877 ≈ 91.7、91.2 と 0.5%",
      round(0.653**2, 4) == 0.4264 and round(0.358**2, 4) == 0.1282 and round(gz2, 4) == 0.5546 and round(math.sqrt(gz2), 4) == 0.7447
      and round(math.sqrt(gz2) * 123.1, 1) == 91.7 and round(0.653 / 0.7447, 3) == 0.877 and round(80.4 / 0.877, 1) == 91.7
      and round(0.653 * 123.1, 1) == 80.4 and abs(91.7 / 91.2 - 1) < 0.006)
check("11 確認問題11.3(3) y_b ≈ 0.024、y_τ ≈ 0.0102、比 ≈ 2.35",
      round(1.414 * 4.18 / 246.2, 3) == 0.024 and round(1.414 * 1.777 / 246.2, 4) == 0.0102 and round(4.18 / 1.777, 2) == 2.35)
check("11 深追い注意 λ_L = 50 nm で M = ħc/λ ≈ 4 eV", rel(197.327e6 * 1e-15 / 50e-9, 3.9, 0.02))

# ── 第12節 標準模型とその先 ──
Fr_ = sp.Rational
fields = {  # (色の数, T3 の組, Y)
    'QL': (3, (Fr_(1, 2), -Fr_(1, 2)), Fr_(1, 3)), 'uR': (3, (0,), Fr_(4, 3)), 'dR': (3, (0,), -Fr_(2, 3)),
    'LL': (1, (Fr_(1, 2), -Fr_(1, 2)), Fr_(-1)), 'eR': (1, (0,), Fr_(-2)), 'Phi': (1, (Fr_(1, 2), -Fr_(1, 2)), Fr_(1))}
Qs = {k: [t3 + Y / 2 for t3 in t3s] for k, (nc, t3s, Y) in fields.items()}
check("12 ステップ2 表の電荷 u_L 2/3・d_L −1/3、u_R 2/3、d_R −1/3、ν 0・e_L −1、e_R −1、Φ 1・0",
      Qs['QL'] == [Fr_(2, 3), -Fr_(1, 3)] and Qs['uR'] == [Fr_(2, 3)] and Qs['dR'] == [-Fr_(1, 3)]
      and Qs['LL'] == [0, -1] and Qs['eR'] == [-1] and Qs['Phi'] == [1, 0])
left = sum(fields[k][0] * sum(Qs[k]) for k in ('QL', 'LL')); right = sum(fields[k][0] * sum(Qs[k]) for k in ('uR', 'dR', 'eR'))
check("12 ステップ2 1世代の電荷の和：左巻き 3(2/3 − 1/3) + (0 − 1) = 0、右巻き 3(2/3 − 1/3) − 1 = 0", left == 0 and right == 0)
check("12 確認問題12.1(2) 左巻きの Y の和 6×1/3 + 2×(−1) = 0", 6 * Fr_(1, 3) + 2 * (-1) == 0)
check("12 確認問題12.1(3) ν_R：Q = 0、T3 = 0 → Y = 0", 2 * (0 - 0) == 0)
check("12 ステップ1 ゲージ粒子 8 + 3 + 1 = 12", 8 + 3 + 1 == 12)
check("12 ステップ3 |V_us|² ≈ 1/20、パラメータ 3+2+9+4+1 = 19", round(1 / 0.2245**2) == 20 and 3 + 2 + 9 + 4 + 1 == 19)
th_, E1s, E2s, tt = sp.symbols('theta E_1 E_2 t', real=True)
amp = -sp.sin(th_) * sp.cos(th_) * sp.exp(-sp.I * E1s * tt) + sp.cos(th_) * sp.sin(th_) * sp.exp(-sp.I * E2s * tt)
prob = sp.simplify(sp.expand(amp * sp.conjugate(amp)))
check("12 ステップ5 |⟨ν_μ|ψ(t)⟩|² = sin²2θ sin²((E2 − E1)t/2)",
      sp.simplify(sp.expand_trig(prob - sp.sin(2 * th_)**2 * sp.sin((E2s - E1s) * tt / 2)**2)) == 0
      or all(abs(complex(sp.N((prob - sp.sin(2 * th_)**2 * sp.sin((E2s - E1s) * tt / 2)**2).subs({th_: a, E1s: b, E2s: c_, tt: d})))) < 1e-12
             for a, b, c_, d in ((0.3, 1.1, 2.3, 0.7), (1.2, -0.4, 0.9, 3.1))))
pp_, m1s, m2s = sp.symbols('p m_1 m_2', positive=True)
check("12 ステップ5・確認問題12.2(1) √(p²+m2²) − √(p²+m1²) ≈ (m2² − m1²)/(2p)",
      sp.simplify(sp.series(sp.sqrt(pp_**2 + m2s**2) - sp.sqrt(pp_**2 + m1s**2), m2s, 0, 3).removeO().subs(m1s, 0) - m2s**2 / (2 * pp_)) == 0)
check("12 式を読む 1.27 = 10³/(4 × 10⁹ × 1.973e-7)", round(1e3 / (4e9 * 1.973e-7), 2) == 1.27)
check("12 例題 上 15 km：0.048、sin² ≈ 0.0023；下 12700 km：位相 ≈ 40；入れかわりきる距離 ≈ 500 km",
      round(1.27 * 2.5e-3 * 15, 3) == 0.048 and round(math.sin(0.048)**2, 4) == 0.0023 and round(1.27 * 2.5e-3 * 12700) == 40
      and abs((math.pi / 2) / (1.27 * 2.5e-3) - 500) < 10)
MZ12 = 91.19
inv0 = (59.0, 29.6, 8.5); bb = (4.1, -19 / 6, -7.0)
x12 = (inv0[0] - inv0[1]) / ((bb[0] - bb[1]) / (2 * math.pi)); x23 = (inv0[1] - inv0[2]) / ((bb[1] - bb[2]) / (2 * math.pi))
check("12 ステップ7・確認問題12.3(1) x ≈ 25.4（Q ≈ 1e13 GeV）、x ≈ 34.6（Q ≈ 1e17 GeV）、b₃ = −(11 − 2·6/3) = −7",
      round(x12, 1) == 25.4 and round(math.log10(MZ12 * math.exp(x12))) == 13 and round(x23, 1) == 34.6 and round(math.log10(MZ12 * math.exp(x23))) == 17
      and -(11 - 2 * 6 / 3) == -7)
aem_ = 1 / 127.95; s2_ = 0.2312
check("12 ステップ7 1/α_i(M_Z) ≈ 59.0、29.6、8.5（α(M_Z) = 1/127.95、sin²θ = 0.2312、α_s = 0.118）",
      round(1 / (5 / 3 * aem_ / (1 - s2_)), 1) == 59.0 and round(1 / (aem_ / s2_), 1) == 29.6 and round(1 / 0.118, 1) == 8.5)
check("12 ステップ8 √(2.5e-3) = 0.05 eV、1 eV は電子の約50万分の1（以下）", rel(math.sqrt(2.5e-3), 0.05, 0.001) and 1 / 511e3 < 1 / 5e5)
check("12 ステップ8・確認問題12.3(2) プランク質量 / v ≈ 5.0e16（17けたほど）", rel(1.22e19 / 246, 5.0e16, 0.01) and round(math.log10(1.22e19 / 246)) == 17)
check("12 確認問題12.2(2) 10 GeV で ≈ 4.9e3 km、(3) 4 MeV で ≈ 66 km、KamLAND の 2 回めは ≈ 200 km",
      round((math.pi / 2) / (1.27 * 2.5e-3) * 10, -2) == 4900 and round((math.pi / 2) * 0.004 / (1.27 * 7.5e-5)) == 66
      and abs(3 * (math.pi / 2) * 0.004 / (1.27 * 7.5e-5) - 200) < 5)
check("12 確認問題12.3(3) 0.05 eV は電子の約 1e-7（1000万分の1）、トップの約 3e-13",
      rel(0.05 / 5.11e5, 1e-7, 0.03) and rel(0.05 / 1.726e11, 3e-13, 0.04))

# ── 入口テスト ──
check("入口1(1) 直角の 3.0・4.0 GeV の光子：M² = 2E1E2(1 − cos90°) = 24 GeV²、M ≈ 4.9 GeV", 2 * 3.0 * 4.0 == 24 and round(math.sqrt(24), 1) == 4.9)
check("入口1(2) 1 fm = 1/(0.1973 GeV) ≈ 5.07 GeV⁻¹", round(1 / 0.1973, 2) == 5.07)
check("入口2(1) √3|3/2,1/2⟩ = √2|0↑⟩ + |1↓⟩", sp.simplify(CG(1, 0, half, half, sp.Rational(3, 2), half).doit() - sp.sqrt(2) / sp.sqrt(3)) == 0
      and sp.simplify(CG(1, 1, half, -half, sp.Rational(3, 2), half).doit() - 1 / sp.sqrt(3)) == 0)
_s1 = sp.Matrix([[0, 1], [1, 0]]); _s2 = sp.Matrix([[0, -sp.I], [sp.I, 0]]); _s3 = sp.Matrix([[1, 0], [0, -1]])
check("入口2(2) [T1, T2] = iT3、3⊗3̄ = 8⊕1", (_s1 / 2) * (_s2 / 2) - (_s2 / 2) * (_s1 / 2) == sp.I * _s3 / 2 and 3 * 3 == 8 + 1)
_I2 = sp.eye(2); _Z2 = sp.zeros(2, 2)
_g0 = sp.Matrix(sp.BlockMatrix([[_I2, _Z2], [_Z2, -_I2]])); _a1 = sp.Matrix(sp.BlockMatrix([[_Z2, _s1], [_s1, _Z2]])); _g1 = _g0 * _a1
check("入口3(3) (γ⁰)² = I、(γ¹)² = −I、γ⁰γ¹ + γ¹γ⁰ = 0、γ¹ は右上 σ1・左下 −σ1",
      _g0 * _g0 == sp.eye(4) and _g1 * _g1 == -sp.eye(4) and _g0 * _g1 + _g1 * _g0 == sp.zeros(4, 4)
      and _g1 == sp.Matrix(sp.BlockMatrix([[_Z2, _s1], [-_s1, _Z2]])))
check("入口4 到達距離 197.3/140 ≈ 1.4 fm、寿命 6.582e-22/120 ≈ 5.5e-24 s、Q = 0.782 MeV",
      round(197.3 / 140, 1) == 1.4 and rel(6.582e-22 / 120, 5.5e-24, 0.01) and round(939.565 - 938.272 - 0.511, 3) == 0.782)
# ── 到達テスト ──
check("到達1(1) p 1、n 0、Δ++ 2、Ω⁻ −1", (Fr(2, 3) * 2 - Fr(1, 3), Fr(2, 3) - Fr(2, 3), 3 * Fr(2, 3), -3 * Fr(1, 3)) == (1, 0, 2, -1))
check("到達1(2) Gm_p²/(e²/4πε0) ≈ 1.868e-64/2.307e-28 ≈ 8.1e-37",
      rel(6.674e-11 * (1.673e-27)**2, 1.868e-64, 0.001) and rel(6.674e-11 * (1.673e-27)**2 / 2.307e-28, 8.1e-37, 0.01))
check("到達1(3) τ_Z ≈ 2.6e-25 s、B(ee) ≈ 0.034", rel(6.582e-25 / 2.495, 2.6e-25, 0.02) and round(84.0 / 2495, 3) == 0.034)
check("到達1(4) K → μν の p ≈ 235.5 MeV（232567/987.4）",
      round(493.7**2 - 105.7**2) == 232567 and round(2 * 493.7, 1) == 987.4 and round((493.7**2 - 105.7**2) / (2 * 493.7), 1) == 235.5)
check("到達2(2) l = 0：C = (−1)^S、S = 0 が 2γ", (-1)**(0 + 0) == 1 and (-1)**(0 + 1) == -1)
check("到達2(3) Δ⁺ → pπ⁰ : nπ⁺ = 2/3 : 1/3 = 2 : 1（CG）",
      sp.simplify(CG(1, 0, half, half, sp.Rational(3, 2), half).doit()**2 / CG(1, 1, half, -half, sp.Rational(3, 2), half).doit()**2) == 2)
check("到達2(4) Σ⁺：I3 = 1、Y = 0、Q = 1", 1 + Fr(0, 1) / 2 == 1 and Fr(2, 3) * 2 - Fr(1, 3) == 1)
xx = sp.Symbol('x', real=True); qq = sp.Symbol('q', positive=True)
Lam = sp.Function('Lambda')(xx); phif = sp.Function('phi')(xx); Af = sp.Function('A')(xx)
lhs = sp.diff(sp.exp(sp.I * qq * Lam) * phif, xx) - sp.I * qq * (Af + sp.diff(Lam, xx)) * sp.exp(sp.I * qq * Lam) * phif
check("到達3(1) D_μ(e^{iqΛ}φ) = e^{iqΛ} D_μφ（1次元の成分で）", sp.simplify(lhs - sp.exp(sp.I * qq * Lam) * (sp.diff(phif, xx) - sp.I * qq * Af * phif)) == 0)
check("到達3(3) SU(2) 3、SU(3) 8", (2**2 - 1, 3**2 - 1) == (3, 8))
check("到達4(1)(2) 1/M_W ≈ 2.5e-3 fm、4.3 × (0.1/80.4)² ≈ 6.7e-6", rel(0.1973 / 80.4, 2.5e-3, 0.02) and rel(4.3 * (0.1 / 80.4)**2, 6.7e-6, 0.01))
check("到達4(3)(4) 86.9/400 ≈ 0.217 nb、R = 11/3 ≈ 3.67、0.80 nb",
      round(86.9 / 400, 3) == 0.217 and 3 * (Fr(4, 9) + Fr(1, 9) + Fr(1, 9) + Fr(4, 9) + Fr(1, 9)) == Fr(11, 3) and round(3.67 * 0.217, 2) == 0.80)
check("到達5(2) 2 ln 500 ≈ 12.43、α_s(50) ≈ 0.132", round(2 * math.log(500), 2) == 12.43 and round(12 * math.pi / (23 * 12.43), 3) == 0.132)
check("到達5(3) ΔV = 0.079×1.6 + 0.9×2.0 ≈ 1.9 GeV、π 中間子の約14個分",
      round(0.079 * 1.6 + 0.9 * 2.0, 1) == 1.9 and round((0.079 * 1.6 + 0.9 * 2.0) / 0.14) == 14)
Gt = 1.166e-5**2 * 1.777**5 / (192 * math.pi**3)
check("到達6(1) 1.777⁵ ≈ 17.72、Γ ≈ 4.05e-13 GeV、全体 ≈ 2.27e-12 GeV、τ ≈ 2.9e-13 s",
      round(1.777**5, 2) == 17.72 and rel(Gt, 4.05e-13, 0.002) and rel(Gt / 0.178, 2.27e-12, 0.003) and rel(6.582e-25 / 2.27e-12, 2.9e-13, 0.01))
E6, p6 = 1.011, math.sqrt(1.011**2 - 0.511**2)
check("到達6(3) E = 1.011、p ≈ 0.872、v ≈ 0.863、(1 + v)/2 ≈ 0.93",
      round(p6, 3) == 0.872 and round(p6 / E6, 3) == 0.863 and round((1 + p6 / E6) / 2, 2) == 0.93)
A6 = math.sqrt(math.pi / 128 / (math.sqrt(2) * 1.166e-5))
check("到達6(4) √0.23 ≈ 0.4796、M_W ≈ 80.4 GeV、cosθ ≈ 0.877、M_Z ≈ 91.7 GeV",
      round(math.sqrt(0.23), 4) == 0.4796 and round(A6 / math.sqrt(0.23), 1) == 80.4 and round(math.sqrt(0.77), 3) == 0.877 and round(80.4 / 0.877, 1) == 91.7)
check("到達7(3) v ≈ 246 GeV、g ≈ 0.65、y_b ≈ 0.024",
      round((math.sqrt(2) * 1.166e-5)**-0.5) == 246 and round(2 * 80.4 / 246, 2) == 0.65 and round(math.sqrt(2) * 4.18 / 246, 3) == 0.024)
th8, E18, E28, t8 = sp.symbols('theta E_1 E_2 t', real=True)
amp8 = sp.sin(th8)**2 * sp.exp(-sp.I * E18 * t8) + sp.cos(th8)**2 * sp.exp(-sp.I * E28 * t8)
pr8 = sp.expand(amp8 * sp.conjugate(amp8))
check("到達8(2) |sin²θ e^{−iE1t} + cos²θ e^{−iE2t}|² = 1 − sin²2θ sin²((E2 − E1)t/2)",
      all(abs(complex(sp.N((pr8 - (1 - sp.sin(2 * th8)**2 * sp.sin((E28 - E18) * t8 / 2)**2)).subs({th8: a, E18: b, E28: c_, t8: d})))) < 1e-12
          for a, b, c_, d in ((0.3, 1.1, 2.3, 0.7), (1.2, -0.4, 0.9, 3.1), (0.7, 0.2, 0.25, 5.0))))
check("到達8(1)(3) ν_L 0、e_L −1、e_R −1、右巻きの和 0、L ≈ 990 km",
      (Fr(1, 2) - Fr(1, 2), -Fr(1, 2) - Fr(1, 2), 0 - 1) == (0, -1, -1) and 3 * Fr(2, 3) + 3 * Fr(-1, 3) - 1 == 0
      and round((math.pi / 2) / (1.27 * 2.5e-3) * 2.0, -1) == 990)

# ── 審査の直しで入った式と数（役7が足した検算） ──
Gm = 6.709e-39 * 0.938272**2      # G m_p²（自然単位系）
GFm = 1.166e-5 * 0.938272**2      # G_F m_p²
check("1 ステップ5（審査の直し 1-1）陽子の質量ほどのエネルギーで 強い(≈1) > 電磁(1/137) > G_F m_p² ≈ 1.0e-5 > G m_p² = (m_p/M_P)² ≈ 5.9e-39、差は 38.2 けた（40けた近く）、重力は電磁より 36 けたほど弱い",
      1 > 1 / 137.0 > GFm > Gm and round(GFm * 1e5, 1) == 1.0 and round(Gm * 1e39, 1) == 5.9 and round((0.9383 / 1.221e19)**2 * 1e39, 1) == 5.9
      and round(math.log10(1 / Gm), 1) == 38.2 and round(math.log10((1 / 137.0) / Gm)) == 36)
check("1 確認問題1.1(1)（審査の直し 1-7）D⁺ = c d̄ の電荷 2/3 + 1/3 = +1、D⁰ = c ū は 0",
      Fr(2, 3) + Fr(1, 3) == 1 and Fr(2, 3) - Fr(2, 3) == 0)
Eth = ((939.565 + 0.511)**2 - 938.272**2) / (2 * 938.272)
check("1 確認問題1.3(1)(d) ν̄_e + p → n + e⁺ のしきい値 ≈ 1.81 MeV（質量の差をまかなえる場合だけ起こる）", round(Eth, 2) == 1.81)
check("入口4(3)（審査の直し F-4）Q = m_n − m_p − m_e ≈ 0.782 MeV、電子の運動エネルギーは 0〜約 0.78 MeV",
      round(939.565 - 938.272 - 0.511, 3) == 0.782)
Ee, Mm, Gg = sp.symbols('E M Gamma', positive=True)
A22 = 1 / (Ee - Mm + sp.I * Gg / 2)
A22sq = sp.simplify(A22 * sp.conjugate(A22))
check("2 確認問題2.2(1)（審査の直し 2-3）A(E) ∝ 1/(E − M + iΓ/2)、|A|² の山の高さ 4/Γ²、半分の高さの幅が Γ",
      sp.simplify(A22sq.subs(Ee, Mm) - 4 / Gg**2) == 0 and sp.simplify(A22sq.subs(Ee, Mm + Gg / 2) - 2 / Gg**2) == 0
      and sp.simplify(A22sq.subs(Ee, Mm - Gg / 2) - 2 / Gg**2) == 0)
# 核子2つは全体で反対称：(−1)^l（空間）·(−1)^(S+1)（スピン）·(−1)^(I+1)（アイソスピン）= −1
okI = [I for I in (0, 1) if (-1)**0 * (-1)**(0 + 1) * (-1)**(I + 1) == -1]
check("4 確認問題4.1(2)（審査の直し 4-6）l = 0・S = 0 の pn は I = 1（重陽子 l = 0・S = 1 は I = 0）",
      okI == [1] and [I for I in (0, 1) if (-1)**0 * (-1)**(1 + 1) * (-1)**(I + 1) == -1] == [0])
check("4 ステップ5（審査の直し 4-1 の根拠）Σ⁰ − Λ ≈ 77 MeV で、Σ⁰ は s を変えずに Λγ へ崩れられる", round(1192.64 - 1115.68) == 77)
check("8 ステップ6（審査の直し 8-2）c・b をふくむ中間子の対 2×1.865 ≈ 3.7、2×5.279 ≈ 10.6 GeV（2m_c = 2.54、2m_b = 8.36 より高い）",
      round(2 * 1.865, 1) == 3.7 and round(2 * 5.279, 1) == 10.6 and round(2 * 1.27, 2) == 2.54 and round(2 * 4.18, 2) == 8.36)
check("9 図9.2・確認問題9.3（審査の直し 9-5）a = (4/3)α_s ħc = 0.40 × 0.1973 ≈ 0.079 GeV·fm（α_s = 0.3）",
      round(4 / 3 * 0.3, 2) == 0.40 and round(4 / 3 * 0.3 * 0.1973, 3) == 0.079)
check("11 例題（審査の直し 11-2）m_h = 125.2 < 2M_Z = 182.4 GeV なので、Z の対の片方は仮想粒子", 125.2 < 2 * 91.19 and round(2 * 91.19, 1) == 182.4)
check("11（審査の直し 11-3）ヒッグス粒子とフェルミ粒子の結合 y_f/√2 = m_f/v：トップで 0.99/√2 ≈ 172.6/246.2 ≈ 0.70",
      round(0.99 / math.sqrt(2), 2) == 0.70 and round(172.6 / 246.2, 2) == 0.70)
check("11 確認問題11.2(3)（審査の直し 11-5）自由度 2（複素スカラー）+ 2（質量0のゲージ場）= 1（ヒッグス粒子）+ 3（質量のあるゲージ場）",
      2 + 2 == 1 + 3)
check("11 確認問題11.3(1)（審査の直し 11-6）真空の値をもつ下の成分で T³ + Y/2 = −1/2 + 1/2 = 0（光子は質量0）",
      Fr(-1, 2) + Fr(1, 2) == 0)
check("SI に戻す（役7）単位時間に崩れる確率 Γ/ℏ：Γ = 1 MeV なら 1/(6.582e-22 s) ≈ 1.5e21 /s", round(1 / 6.582e-22 / 1e21, 1) == 1.5)

print("すべて OK" if ok_all else "NG があります")
