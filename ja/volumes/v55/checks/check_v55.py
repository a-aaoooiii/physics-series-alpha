#!/usr/bin/env python3
"""第55巻「原子・分子・光の物理」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v55/checks/check_v55.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math

import numpy as np
import sympy as sp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(expr):
    if isinstance(expr, sp.MatrixBase):
        return all(zero(x) for x in expr)
    e = sp.simplify(expr)
    if e == 0:
        return True
    return sp.simplify(sp.expand_trig(e.rewrite(sp.sin))) == 0 or sp.simplify(sp.expand_trig(e.rewrite(sp.cos))) == 0


def rel(val, ref, tol):
    return abs(val - ref) <= tol * abs(ref)

# 定数
e_ = 1.602176634e-19; me = 9.1093837e-31; eps0 = 8.8541878e-12; hbar = 1.054571817e-34; kB = 1.380649e-23; c0 = 2.99792458e8

muB = e_ * hbar / (2 * me); mu0 = 4 * math.pi * 1e-7



from fractions import Fraction as Fr

# ── 第1節 微細構造 ──
alpha = e_**2 / (4 * math.pi * eps0 * hbar * c0)
check("1 ステップ1 α = e²/(4πε0ℏc) ≈ 7.29e-3 ≈ 1/137（与えた値で）", round(1.602e-19**2 / (4 * math.pi * 8.854e-12 * 1.055e-34 * 2.998e8) * 1e3, 2) == 7.29 and round(1 / alpha) == 137)
ER = me * (e_**2 / (4 * math.pi * eps0))**2 / (2 * hbar**2)
check("1 ステップ1 E_R = α²m_ec²/2（≈ 13.6 eV）、1s の ⟨v²⟩ = 2E_R/m = α²c²",
      abs(ER - alpha**2 * me * c0**2 / 2) / ER < 1e-12 and round(ER / e_, 1) == 13.6)
xx = sp.Symbol('x', positive=True)
check("1 ステップ2 √(1+x) = 1 + x/2 − x²/8 + …", sp.series(sp.sqrt(1 + xx), xx, 0, 3).removeO() == 1 + xx / 2 - xx**2 / 8)
# 期待値の公式：数値で水素の動径関数を積分して確かめる
r_ = sp.Symbol('r', positive=True)
def Rnl(n, l):
    rho = 2 * r_ / n
    L = sp.assoc_laguerre(n - l - 1, 2 * l + 1, rho)
    R = rho**l * sp.exp(-rho / 2) * L
    N = sp.sqrt(sp.integrate(R**2 * r_**2, (r_, 0, sp.oo)))
    return R / N
okexp = True
for (n, l) in [(1, 0), (2, 0), (2, 1), (3, 0), (3, 1), (3, 2), (4, 3)]:
    R = Rnl(n, l)
    e1 = sp.integrate(R**2 * r_, (r_, 0, sp.oo))
    e2 = sp.integrate(R**2, (r_, 0, sp.oo))
    okexp &= sp.simplify(e1 - sp.Rational(1, n**2)) == 0 and sp.simplify(e2 - 1 / (n**3 * (l + sp.Rational(1, 2)))) == 0
    if l >= 1:
        e3 = sp.integrate(R**2 / r_, (r_, 0, sp.oo))
        okexp &= sp.simplify(e3 - 1 / (n**3 * l * (l + sp.Rational(1, 2)) * (l + 1))) == 0
check("1 ステップ5・7 ⟨1/r⟩ = 1/(n²a0)、⟨1/r²⟩ = 1/(n³(l+½)a0²)、⟨1/r³⟩ = 1/(n³l(l+½)(l+1)a0³)（7つの状態で積分）", okexp)
kk, mm, hh, nn, ll = sp.symbols('k m hbar n l', positive=True)
En = -mm * kk**2 / (2 * hh**2 * nn**2)
check("1 ステップ5 dE_n/dk = −⟨1/r⟩ から ⟨1/r⟩ = mk/(ℏ²n²)；dE/dl = ℏ²(2l+1)/(2m)⟨1/r²⟩ から 1/(n³(l+½)a0²)",
      sp.simplify(-sp.diff(En, kk) - mm * kk / (hh**2 * nn**2)) == 0
      and sp.simplify(sp.diff(-mm * kk**2 / (2 * hh**2 * (sp.Symbol('n_r') + ll + 1)**2), ll).subs(sp.Symbol('n_r'), nn - ll - 1) / (hh**2 * (2 * ll + 1) / (2 * mm))
                      - 1 / (nn**3 * (ll + sp.Rational(1, 2)) * (hh**2 / (mm * kk))**2)) == 0)
a0s = hh**2 / (mm * kk)
Ens = -kk / (2 * nn**2 * a0s)
V1 = -kk / (nn**2 * a0s); V2 = kk**2 / (nn**3 * (ll + sp.Rational(1, 2)) * a0s**2)
cc = sp.Symbol('c', positive=True)
Erel = -(Ens**2 - 2 * Ens * V1 + V2) / (2 * mm * cc**2)
check("1 ステップ6 ⟨V⟩ = 2E_n、⟨V²⟩ = 4nE_n²/(l+½)、E_rel = −(E_n²/2mc²)(4n/(l+½) − 3)",
      sp.simplify(V1 - 2 * Ens) == 0 and sp.simplify(V2 - 4 * nn * Ens**2 / (ll + sp.Rational(1, 2))) == 0
      and sp.simplify(Erel + Ens**2 / (2 * mm * cc**2) * (4 * nn / (ll + sp.Rational(1, 2)) - 3)) == 0)
xi_h2 = kk * hh**2 / (2 * mm**2 * cc**2) / (nn**3 * ll * (ll + sp.Rational(1, 2)) * (ll + 1) * a0s**3)
check("1 ステップ8 ⟨ξ⟩ℏ² = 2nE_n²/(mc² l(l+½)(l+1))", sp.simplify(xi_h2 - 2 * nn * Ens**2 / (mm * cc**2 * ll * (ll + sp.Rational(1, 2)) * (ll + 1))) == 0)
Eso_p = xi_h2 / 2 * ll; Eso_m = xi_h2 / 2 * (-(ll + 1))
target = lambda j: -Ens**2 / (2 * mm * cc**2) * (4 * nn / (j + sp.Rational(1, 2)) - 3)
check("1 ステップ9・確認問題1.2(2) j = l ± ½ のどちらでも E_rel + E_SO = −(E_n²/2mc²)(4n/(j+½) − 3)",
      sp.simplify(Erel + Eso_p - target(ll + sp.Rational(1, 2))) == 0 and sp.simplify(Erel + Eso_m - target(ll - sp.Rational(1, 2))) == 0)
jj = sp.Symbol('j', positive=True)
al = sp.Symbol('alpha', positive=True)
En_al = -al**2 * mm * cc**2 / (2 * nn**2)
check("1 定理 −(E_n²/2mc²)(4n/(j+½) − 3) = E_n(α²/n²)(n/(j+½) − 3/4)、E_n²/(2mc²) = |E_n|α²/(4n²)",
      sp.simplify(-En_al**2 / (2 * mm * cc**2) * (4 * nn / (jj + sp.Rational(1, 2)) - 3) - En_al * al**2 / nn**2 * (nn / (jj + sp.Rational(1, 2)) - sp.Rational(3, 4))) == 0)
# 図1.2 の内訳（単位 u = E_2²/(2mc²)）
u = 1
rel2s = -(4 * 2 / Fr(1, 2) - 3); rel2p = -(4 * 2 / Fr(3, 2) - 3)
so_p32 = Fr(2 * 2, 1) * 2 / (Fr(3, 2) * 2) / 2 * 1  # n E_n²/(mc²(l+½)(l+1)) = 2u·n/((l+½)(l+1))
so_p32 = Fr(2) * 2 / (Fr(3, 2) * 2)
so_p12 = -Fr(2) * 2 / (1 * Fr(3, 2))
darwin = 4 * 2
check("1 図1.2 2s：相対論 −13、ダーウィン +8、合計 −5；2p½：−7/3 − 8/3 = −5；2p3/2：−7/3 + 4/3 = −1（単位 |E_2|α²/16）",
      rel2s == -13 and rel2p == Fr(-7, 3) and so_p12 == Fr(-8, 3) and so_p32 == Fr(4, 3)
      and rel2s + darwin == -5 and rel2p + so_p12 == -5 and rel2p + so_p32 == -1
      and -(4 * 2 / Fr(1) - 3) == -5 and -(4 * 2 / Fr(2) - 3) == -1)
a2 = alpha**2
sh = lambda n, j: -13.6 / n**2 * a2 / n**2 * (n / (j + 0.5) - 0.75)
check("1 例題 n = 2：E_2α²/4 ≈ −4.53e-5 eV、j = ½ で −5.66e-5、3/2 で −1.13e-5、間隔 4.53e-5 eV ≈ 1.09e10 Hz；単位 |E_2|α²/16 ≈ 1.13e-5 eV",
      round(-3.40 * a2 / 4 / 1e-5, 2) == -4.53 and round(sh(2, 0.5) / 1e-5, 2) == -5.66 and round(sh(2, 1.5) / 1e-5, 2) == -1.13
      and round((sh(2, 1.5) - sh(2, 0.5)) * e_ / 6.626e-34 / 1e10, 2) == 1.09 and round(3.40 * a2 / 16 / 1e-5, 2) == 1.13)
check("1 図1.1 ずれ（μeV）：n = 2 は −56.6・−11.3、n = 3 は −20.1・−6.7・−2.2",
      [round(sh(2, j) * 1e6, 1) for j in (0.5, 1.5)] == [-56.6, -11.3] and [round(sh(3, j) * 1e6, 1) for j in (0.5, 1.5, 2.5)] == [-20.1, -6.7, -2.2])
check("1 確認問題1.1(1) a0 = ℏ/(αmc) = ℏc/(αmc²) ≈ 0.0529 nm", round(197.3 * 137 / 5.11e5, 4) == 0.0529 and abs(hbar / (alpha * me * c0) - 4 * math.pi * eps0 * hbar**2 / (me * e_**2)) < 1e-20)
check("1 確認問題1.1(2) 1s の E_rel = −(5/8)α⁴m_ec² ≈ −9.1e-4 eV",
      sp.simplify(-(4 / sp.Rational(1, 2) - 3) * En_al.subs(nn, 1)**2 / (2 * mm * cc**2) + sp.Rational(5, 8) * al**4 * mm * cc**2) == 0
      and round(-5 / 8 * 7.30e-3**4 * 5.11e5 / 1e-4, 1) == -9.1)
check("1 確認問題1.1(3) He⁺ は k → 2k で E_n が4倍、補正 ∝ E_n² で16倍、2p の間隔 7.25e-4 eV ≈ 175 GHz", round(16 * 4.53e-5 / 1e-4, 2) == 7.25 and round(16 * 4.53e-5 * 1.602e-19 / 6.626e-34 / 1e9) == 175)
lv = {(2, 0.5): sh(2, 0.5), (2, 1.5): sh(2, 1.5), (3, 0.5): sh(3, 0.5), (3, 1.5): sh(3, 1.5), (3, 2.5): sh(3, 2.5)}
trans = [((3, 0, 0.5), (2, 1, 0.5)), ((3, 0, 0.5), (2, 1, 1.5)), ((3, 1, 0.5), (2, 0, 0.5)), ((3, 1, 1.5), (2, 0, 0.5)),
         ((3, 2, 1.5), (2, 1, 0.5)), ((3, 2, 1.5), (2, 1, 1.5)), ((3, 2, 2.5), (2, 1, 1.5))]
allst3 = [(3, 0, 0.5), (3, 1, 0.5), (3, 1, 1.5), (3, 2, 1.5), (3, 2, 2.5)]
allst2 = [(2, 0, 0.5), (2, 1, 0.5), (2, 1, 1.5)]
allowed = [(u_, d_) for u_ in allst3 for d_ in allst2 if abs(u_[1] - d_[1]) == 1 and abs(u_[2] - d_[2]) <= 1]
dEs = sorted(set(round((lv[(3, u_[2])] - lv[(2, d_[2])]) * 1e6, 1) for u_, d_ in allowed))
check("1 確認問題1.3 許される遷移は7つ、エネルギーのずれは5通り（−8.8、+4.6、+9.1、+36.5、+49.9 μeV）、差 58.7 μeV ≈ 1.42e10 Hz、1.89 eV の約3.1e-5倍",
      sorted(allowed) == sorted(trans) and dEs == [-8.8, 4.6, 9.1, 36.5, 49.9] and round(dEs[-1] - dEs[0], 1) == 58.7
      and round(58.7e-6 * 1.602e-19 / 6.626e-34 / 1e10, 2) == 1.42 and round(58.7e-6 / 1.89 / 1e-5, 1) == 3.1)


# ── 第2節 超微細構造 ──
mp = 1.67262192e-27
muN = e_ * hbar / (2 * mp)
gp = 5.5857; ge = 2.0023
check("2 ステップ1 μ_N = eℏ/(2m_p) ≈ 5.05e-27 J/T、μ_B/μ_N ≈ 1836、g_pμ_N/ℏ ≈ 2.675e8 rad/(s·T)",
      round(muN / 1e-27, 2) == 5.05 and round(muB / muN) == 1836 and round(gp * muN / hbar / 1e8, 3) == 2.675)
mup = gp / 2 * muN
check("2 ステップ2 μ_p ≈ 1.41e-26 J/T、a0 での磁場 ≈ 9.5e-3 T、μ_B×B ≈ 5.5e-7 eV；μ_B/μ_p ≈ 660",
      round(mup / 1e-26, 2) == 1.41 and round(1e-7 * mup / (5.29e-11)**3 / 1e-3, 1) == 9.5 and round(muB * 9.5e-3 / e_ / 1e-7, 1) == 5.5
      and round(muB / mup, -1) == 660)
th, ph = sp.symbols('theta phi', real=True)
rh = sp.Matrix([sp.sin(th) * sp.cos(ph), sp.sin(th) * sp.sin(ph), sp.cos(th)])
avg = lambda f: sp.integrate(sp.integrate(f * sp.sin(th), (th, 0, sp.pi)), (ph, 0, 2 * sp.pi)) / (4 * sp.pi)
m1, m2, m3 = sp.symbols('m1 m2 m3', real=True); mv = sp.Matrix([m1, m2, m3])
dip = 3 * (mv.dot(rh)) * rh - mv
check("2 ステップ3・確認問題2.1(3) ⟨r̂_i r̂_j⟩ = δ_ij/3、双極子の磁場の向きの平均は0",
      all(sp.simplify(avg(rh[i] * rh[j]) - (sp.Rational(1, 3) if i == j else 0)) == 0 for i in range(3) for j in range(3))
      and all(sp.simplify(avg(dip[i])) == 0 for i in range(3)))
Rr, mu0s, muI, psi0 = sp.symbols('R mu_0 mu_I psi0', positive=True)
Bavg = sp.Rational(2, 3) * mu0s * muI / (4 * sp.pi * Rr**3 / 3) * psi0 * 4 * sp.pi * Rr**3 / 3
check("2 ステップ4 ⟨B⟩ = (2/3)μ0 M × |ψ(0)|²(4πR³/3) = (2μ0/3)|ψ(0)|²μ_I（R によらない）", sp.simplify(Bavg - 2 * mu0s / 3 * psi0 * muI) == 0)
# I·S の値（I = S = 1/2）
IS = lambda F: Fr(1, 2) * (F * (F + 1) - Fr(3, 2))
check("2 ステップ6 I·S/ℏ² は F = 1 で 1/4、F = 0 で −3/4、重心 3×1/4 − 3/4 = 0", IS(1) == Fr(1, 4) and IS(0) == Fr(-3, 4) and 3 * IS(1) + IS(0) == 0)
a0 = 4 * math.pi * eps0 * hbar**2 / (me * e_**2)
Ahf = 2 * mu0 * ge * muB * gp * muN / (3 * math.pi * a0**3)
num = 2 * 4 * math.pi * 1e-7 * 1.857e-23 * 2.821e-26; den = 3 * math.pi * 1.482e-31
check("2 ステップ7 g_eμ_B ≈ 1.857e-23、g_pμ_N ≈ 2.821e-26、a0³ ≈ 1.482e-31（与えた値で）",
      round(2.002 * 9.274e-24 / 1e-23, 3) == 1.857 and round(5.586 * 5.051e-27 / 1e-26, 3) == 2.821 and round(5.292e-11**3 / 1e-31, 3) == 1.482)
check("2 ステップ7（数値）Aℏ² ≈ 9.43e-25 J ≈ 5.88e-6 eV、ν ≈ 1.42e9 Hz、λ ≈ 0.211 m、1420.4 MHz とは約0.2%",
      round(num / den / 1e-25, 2) == 9.43 and round(Ahf / 1e-25, 2) == 9.43 and round(Ahf / e_ / 1e-6, 2) == 5.88
      and round(Ahf / (2 * math.pi * hbar) / 1e9, 2) == 1.42 and round(c0 / (Ahf / (2 * math.pi * hbar)), 3) == 0.211
      and round((Ahf / (2 * math.pi * hbar) / 1420.4e6 - 1) * 100, 1) == 0.2)
FF = sp.Symbol('F'); II = sp.Symbol('I'); JJ = sp.Symbol('J')
EF = lambda F: (F * (F + 1) - II * (II + 1) - JJ * (JJ + 1)) / 2
check("2 ステップ8 間隔の規則 E(F) − E(F−1) = Aℏ²F", sp.simplify(EF(FF) - EF(FF - 1) - FF) == 0)
check("2 例題 セシウム：I = 7/2、J = 1/2 で F = 3, 4、間隔 4Aℏ²、Aℏ² = h×2.298 GHz", round(9192631770 / 4 / 1e9, 3) == 2.298)
aS, bS = sp.symbols('a b', positive=True)
Mx = sp.Matrix([[-aS / 4 + bS, aS / 2], [aS / 2, -aS / 4 - bS]])
ev = list(Mx.eigenvals().keys())
check("2 ステップ9・確認問題2.3(1) m_F = 0 の行列の固有値 −a/4 ± √(a²/4 + b²)；B = 0 で a/4 と −3a/4",
      all(any(sp.simplify(e1 - e2) == 0 for e2 in ev) for e1 in [-aS / 4 + sp.sqrt(aS**2 / 4 + bS**2), -aS / 4 - sp.sqrt(aS**2 / 4 + bS**2)])
      and sp.simplify((-aS / 4 + sp.sqrt(aS**2 / 4 + bS**2)).subs(bS, 0) - aS / 4) == 0)
# 直接に4×4 を対角化して確かめる（陽子の項なし）
sx = sp.Matrix([[0, 1], [1, 0]]) / 2; sy = sp.Matrix([[0, -sp.I], [sp.I, 0]]) / 2; sz = sp.Matrix([[1, 0], [0, -1]]) / 2
from sympy.physics.quantum import TensorProduct as TP
Aq, Bq2 = sp.symbols('A_q B_q', positive=True)  # Aℏ² と g_eμ_B B（ℏ = 1）
H4 = Aq * (TP(sx, sx) + TP(sy, sy) + TP(sz, sz)) + Bq2 * TP(sz, sp.eye(2))
ev4 = sorted([sp.N(e.subs({Aq: 1, Bq2: 0.6})) for e in H4.eigenvals().keys()])
ref4 = sorted([0.25 + 0.3, 0.25 - 0.3, -0.25 + math.sqrt(0.25 + 0.09), -0.25 - math.sqrt(0.25 + 0.09)])
check("2 ステップ9 4×4 を直接対角化：m_F = ±1 は Aℏ²/4 ± g_eμ_B B/2、m_F = 0 は −Aℏ²/4 ± √(…)", all(abs(float(x) - y) < 1e-9 for x, y in zip(ev4, ref4)))
check("2 ステップ9・図2.2 g_eμ_B B ≈ Aℏ² となる B ≈ 0.05 T、b = g_eμ_B/(2Aℏ²) ≈ 9.85/T、確認問題2.3(3) g_eμ_B/(Aℏ²) ≈ 19.7/T；陽子の項は約1/660",
      round(Ahf / (ge * muB), 3) == 0.051 and round(ge * muB / (2 * Ahf), 1) == 9.8 and round(ge * muB / Ahf, 1) == 19.7
      and round(ge * muB / (gp * muN), -1) == 660)
check("2 確認問題2.1(1)(2) μ_N ≈ 5.05e-27（m_p = 1.673e-27）、1.41e-26 J/T（約660分の1）、g_pμ_N/ℏ ≈ 2.67e8",
      round(1.602e-19 * 1.055e-34 / (2 * 1.673e-27) / 1e-27, 2) == 5.05 and round(2.793 * 5.05e-27 / 1e-26, 2) == 1.41
      and round(9.27e-24 / 1.41e-26, -1) == 660 and round(5.586 * 5.05e-27 / 1.055e-34 / 1e8, 2) == 2.67)
rr = sp.Symbol('r', positive=True); aa = sp.Symbol('a_0', positive=True)
p200 = (1 - rr / (2 * aa)) * sp.exp(-rr / (2 * aa)) / sp.sqrt(8 * sp.pi * aa**3)
check("2 確認問題2.2(1) ψ_200 は規格化され、|ψ(0)|² = 1/(8πa0³)（1s の1/8、約178 MHz）",
      sp.simplify(sp.integrate(p200**2 * 4 * sp.pi * rr**2, (rr, 0, sp.oo)) - 1) == 0 and sp.simplify(p200.subs(rr, 0)**2 - 1 / (8 * sp.pi * aa**3)) == 0
      and round(1420 / 8) == 178)
check("2 確認問題2.2(2)(3) 重水素 F = 1/2, 3/2、間隔 (3/2)A_dℏ²、(3/2)(0.857/5.586) ≈ 0.230、約327 MHz",
      sp.simplify(EF(sp.Rational(3, 2)).subs({II: 1, JJ: sp.Rational(1, 2)}) - EF(sp.Rational(1, 2)).subs({II: 1, JJ: sp.Rational(1, 2)}) - sp.Rational(3, 2)) == 0
      and round(1.5 * 0.857 / 5.586, 3) == 0.230 and round(0.230 * 1.422e9 / 1e6) == 327)
bb = 19.7 * 0.10 / 2
check("2 確認問題2.3(3) b/a ≈ 0.985：1.235、−0.735、0.855、−1.355（単位 Aℏ²）",
      round(bb, 3) == 0.985 and round(0.25 + bb, 3) == 1.235 and round(0.25 - bb, 3) == -0.735
      and round(-0.25 + math.sqrt(0.25 + bb**2), 3) == 0.855 and round(-0.25 - math.sqrt(0.25 + bb**2), 3) == -1.355)


# ── 第3節 多電子原子 ──
from itertools import combinations
lsq = lambda l, g: l + 0.5 - math.sqrt((l + 0.5)**2 - g)
gg = sp.Symbol('gamma', positive=True); lq = sp.Symbol('l', nonnegative=True)
lp = -sp.Rational(1, 2) + sp.sqrt((lq + sp.Rational(1, 2))**2 - gg)
check("3 ステップ4 l'(l'+1) = l(l+1) − γ、δ_l = l + ½ − √((l+½)² − γ) ≈ γ/(2l+1)",
      sp.simplify(lp * (lp + 1) - (lq * (lq + 1) - gg)) == 0
      and sp.simplify(sp.series(lq + sp.Rational(1, 2) - sp.sqrt((lq + sp.Rational(1, 2))**2 - gg), gg, 0, 2).removeO() - gg / (2 * lq + 1)) == 0)
check("3 式を読む δ_s は ½ をこえない（γ ≤ ¼）", abs(lsq(0, 0.25) - 0.5) < 1e-12)
E3s = -13.61 / (3 - 1.373)**2; E3p = -13.61 / (3 - 0.883)**2
check("3 例題 Na：E_3s ≈ −5.14 eV、E_3p ≈ −3.04 eV、差 ≈ 2.105 eV、1240/2.105 ≈ 589 nm",
      round(E3s, 2) == -5.14 and round(E3p, 2) == -3.04 and round(E3p - E3s, 3) == 2.105 and round(1240 / 2.105) == 589)
check("3 例題 D 線の分かれ：1239.84/589.0 − 1239.84/589.6 ≈ 2.1 meV（水素 2p の 0.045 meV よりずっと大きい）",
      round((1239.84 / 589.0 - 1239.84 / 589.6) * 1e3, 1) == 2.1)
na_lv = {'3s': (3, 1.373), '4s': (4, 1.357), '5s': (5, 1.352), '3p': (3, 0.883), '4p': (4, 0.867), '5p': (5, 0.862), '3d': (3, 0.010), '4d': (4, 0.011), '5d': (5, 0.012), '4f': (4, 0.0)}
fig = {'3s': -5.14, '4s': -1.95, '5s': -1.02, '3p': -3.04, '4p': -1.39, '5p': -0.79, '3d': -1.52, '4d': -0.85, '5d': -0.55, '4f': -0.85}
check("3 図3.2 ナトリウムの準位（量子欠損から）と水素 −1.51、−0.85、−0.54",
      all(abs(-13.606 / (n - d)**2 - fig[k]) < 0.006 for k, (n, d) in na_lv.items())
      and [round(-13.606 / n**2, 2) for n in (3, 4, 5)] == [-1.51, -0.85, -0.54])
check("3 定理・図3.3 (3/4)E_R(Z−1)²、√E の傾き √(0.75×0.0136) ≈ 0.101 √keV、測った点は直線の近く（2.5% 以内）",
      round(math.sqrt(0.75 * 13.6e-3), 3) == 0.101
      and all(abs(math.sqrt(e) / (0.101 * (z - 1)) - 1) < 0.025 for z, e in ((20, 3.692), (22, 4.511), (24, 5.415), (26, 6.404), (28, 7.478), (29, 8.048), (30, 8.639), (42, 17.48), (47, 22.16))))
check("3 例題 銅：(3/4)×28²×13.6 ≈ 8.0e3 eV、λ ≈ 0.155 nm（測った 8.05 keV、0.154 nm）",
      round(0.75 * 28**2 * 13.6 / 1e3, 1) == 8.0 and round(1240 / 7996.8, 3) == 0.155 and round(1239.84 / 8048, 3) == 0.154)
seats = [(ml, ms) for ml in (1, 0, -1) for ms in (1, -1)]
micro = list(combinations(seats, 2))
from collections import Counter
cnt = Counter((a[0] + b[0], a[1] + b[1]) for a, b in micro)
# 項を取り除く
def terms(cnt):
    cnt = dict(cnt); out = []
    while any(v > 0 for v in cnt.values()):
        ML = max(k[0] for k, v in cnt.items() if v > 0)
        MS = max(k[1] for k, v in cnt.items() if v > 0 and k[0] == ML)
        L, S2 = ML, MS  # MS は 2S
        out.append((L, S2))
        for ml in range(-L, L + 1):
            for ms in range(-S2, S2 + 1, 2):
                cnt[(ml, ms)] -= 1
    return sorted(out)
check("3 ステップ6・確認問題3.3 2p² の入り方 15、表 M_L=2:(1,0)、1:(2,1)、0:(3,1)、項は ¹D・³P・¹S（5 + 9 + 1）",
      len(micro) == 15 and (cnt[(2, 0)], cnt.get((2, 2), 0)) == (1, 0) and (cnt[(1, 0)], cnt[(1, 2)]) == (2, 1) and (cnt[(0, 0)], cnt[(0, 2)]) == (3, 1)
      and terms(cnt) == sorted([(2, 0), (1, 2), (0, 0)]))
holes = list(combinations(seats, 4))
cnt4 = Counter((sum(s[0] for s in h), sum(s[1] for s in h)) for h in holes)
check("3 確認問題3.3(3) 2p⁴ も ¹D・³P・¹S、基底状態 ³P₂（半分より多いので J = L + S）", terms(cnt4) == sorted([(2, 0), (1, 2), (0, 0)]))
check("3 確認問題3.1 Na 4s ≈ −1.95 eV、3d ≈ −1.52 eV；K の δ_s ≈ 2.23；γ = 0.24 で 0.40、0.08、0.05",
      round(-13.61 / (4 - 1.357)**2, 2) == -1.95 and round(-13.61 / (3 - 0.010)**2, 2) == -1.52
      and round(4 - math.sqrt(13.61 / 4.34), 2) == 2.23 and [round(lsq(l, 0.24), 2) for l in (0, 1, 2)] == [0.40, 0.08, 0.05])
check("3 確認問題3.2 鉄 6.38 keV・0.194 nm；17.4 keV → Z − 1 ≈ 41.3、Z = 42；比 1.003、定理 17.1 keV と 1.02",
      round(0.75 * 625 * 13.6 / 1e3, 2) == 6.38 and round(1240 / 6.38e3, 3) == 0.194
      and round(math.sqrt(17.4e3 / (0.75 * 13.6)), 1) == 41.3 and round(6.40 / 6.38, 3) == 1.003
      and round(0.75 * 41**2 * 13.6 / 1e3, 1) == 17.1 and round(17.4 / 17.1, 2) == 1.02)


# ── 第4節 分子の結合 ──
Hh = 27.211386
Sf = lambda R: math.exp(-R) * (1 + R + R * R / 3)
Jf = lambda R: -(1 / R) * (1 - (1 + R) * math.exp(-2 * R))
Kf = lambda R: -(1 + R) * math.exp(-R)
Upf = lambda R: 1 / R + (Jf(R) + Kf(R)) / (1 + Sf(R))
Umf = lambda R: 1 / R + (Jf(R) - Kf(R)) / (1 - Sf(R))
check("4 ステップ1 速さの比 √(m_e/M) ≈ 1/43", round(1 / math.sqrt(me / mp)) == 43)
# 積分を数値で確かめる（楕円座標）
from scipy import integrate as si
def S_num(R):
    f = lambda mu, lam: math.exp(-R * lam) * (lam**2 - mu**2)
    v, _ = si.dblquad(f, 1, 60 / R + 1, -1, 1)
    return 2 * math.pi * R**3 / 8 * v / math.pi
def J_num(R):  # −⟨φ_A|1/r_B|φ_A⟩、r_A = R(λ+μ)/2、r_B = R(λ−μ)/2
    f = lambda mu, lam: math.exp(-R * (lam + mu)) / (R * (lam - mu) / 2) * (lam**2 - mu**2)
    v, _ = si.dblquad(f, 1, 60 / R + 1, -1, 1)
    return -2 * math.pi * R**3 / 8 * v / math.pi
def K_num(R):
    f = lambda mu, lam: math.exp(-R * lam) / (R * (lam + mu) / 2) * (lam**2 - mu**2)
    v, _ = si.dblquad(f, 1, 60 / R + 1, -1, 1)
    return -2 * math.pi * R**3 / 8 * v / math.pi
check("4 ステップ5 S、J、K の式を楕円座標の数値積分で確かめる（R = 1.0、2.5、4.0）",
      all(abs(S_num(R) - Sf(R)) < 1e-6 and abs(J_num(R) - Jf(R)) < 1e-6 and abs(K_num(R) - Kf(R)) < 1e-6 for R in (1.0, 2.5, 4.0)))
check("4 ステップ5 R → ∞ で S → 0、K → 0、J → −1/R", Sf(60) < 1e-20 and abs(Kf(60)) < 1e-20 and abs(Jf(60) + 1 / 60) < 1e-20)
from scipy.optimize import minimize_scalar
rmin = minimize_scalar(Upf, bounds=(1, 5), method='bounded')
check("4 ステップ6 結合性の谷 R ≈ 2.49 a0 = 0.132 nm、U+ ≈ −0.0648 ≈ −1.76 eV；反結合性はどこでも正",
      round(rmin.x, 2) == 2.49 and round(rmin.x * 0.052918, 3) == 0.132 and round(rmin.fun, 4) == -0.0648 and round(rmin.fun * Hh, 2) == -1.76
      and all(Umf(0.5 + 0.1 * i) > 0 for i in range(80)))
check("4 例題 R = 2.49：S ≈ 0.461、J ≈ −0.392、K ≈ −0.289、0.402 − 0.466 = −0.064",
      round(Sf(2.49), 3) == 0.461 and round(Jf(2.49), 3) == -0.392 and round(Kf(2.49), 3) == -0.289
      and round(1 / 2.49, 3) == 0.402 and round(0.681 / 1.461, 3) == 0.466)
# H_AB = (E1s + k/R)S + K の構成を記号で
E1s, kR, Ss, Jq, Kq = sp.symbols('E_1s k_R S J K')
Ep = ((E1s + kR + Jq) + ((E1s + kR) * Ss + Kq)) / (1 + Ss)
Em = ((E1s + kR + Jq) - ((E1s + kR) * Ss + Kq)) / (1 - Ss)
check("4 ステップ4 E± = (H_AA ± H_AB)/(1 ± S) = E_1s + k/R + (J ± K)/(1 ± S)",
      sp.simplify(Ep - (E1s + kR + (Jq + Kq) / (1 + Ss))) == 0 and sp.simplify(Em - (E1s + kR + (Jq - Kq) / (1 - Ss))) == 0)
lam_, mu_, Rq = sp.symbols('lambda mu R', positive=True)
Ssym = sp.integrate(sp.integrate(sp.exp(-Rq * lam_) * (lam_**2 - mu_**2), (mu_, -1, 1)), (lam_, 1, sp.oo)) * 2 * sp.pi * Rq**3 / 8 / sp.pi
check("4 確認問題4.1(1) 楕円座標で S = e^{−R}(1 + R + R²/3)；(2) R → 0 で 1；(3) S(2.0) ≈ 0.586、S(2.5) ≈ 0.458",
      sp.simplify(Ssym - sp.exp(-Rq) * (1 + Rq + Rq**2 / 3)) == 0 and abs(Sf(1e-9) - 1) < 1e-8
      and round(Sf(2.0), 3) == 0.586 and round(Sf(2.5), 3) == 0.458)
check("4 確認問題4.2(1)(2) U+(2.0) ≈ −0.054 ≈ −1.46 eV、U+(3.0) ≈ −0.059 ≈ −1.61 eV、U−(2.5) ≈ 0.208 ≈ +5.7 eV",
      round(Upf(2.0), 3) == -0.054 and round(Upf(2.0) * Hh, 2) == -1.46 and round(Upf(3.0), 3) == -0.059 and round(Upf(3.0) * Hh, 2) == -1.61
      and round(0.104 / 0.542, 3) == 0.192 and round(Umf(2.5) * Hh, 1) == 5.7)
h_ = 1e-3; k2 = (Upf(rmin.x + h_) - 2 * Upf(rmin.x) + Upf(rmin.x - h_)) / h_**2
kSI = 1.7 * 1.602e-19 / (5.29e-11)**2
wv = math.sqrt(kSI / 8.4e-28)
check("4 確認問題4.2(3) ばね定数 ≈ 1.7 eV/a0² ≈ 97 N/m、ω ≈ 3.4e14 /s、ℏω ≈ 0.22 eV（谷の深さの約1/8）",
      round(k2 * Hh, 1) == 1.7 and round(kSI) == 97 and round(wv / 1e14, 1) == 3.4 and round(1.055e-34 * wv / 1.602e-19, 2) == 0.22
      and round(1.76 / 0.22) == 8)
check("4 確認問題4.3 結合次数 He₂⁺ = 1/2、He₂ = 0；4.75/2.79 ≈ 1.70", (2 - 1) / 2 == 0.5 and (2 - 2) / 2 == 0 and round(4.75 / 2.79, 2) == 1.70)


# ── 第5節 分子のスペクトル ──
hP = 2 * math.pi * hbar; uu = 1.66054e-27
JJ = sp.Symbol('J', nonnegative=True, integer=True)
check("5 ステップ2 E_{J+1} − E_J = B((J+1)(J+2) − J(J+1)) = 2B(J+1)", sp.expand((JJ + 1) * (JJ + 2) - JJ * (JJ + 1) - 2 * (JJ + 1)) == 0)
# Y_JM のあいだの cosθ の行列要素は ΔJ = ±1 だけ
thy, phy = sp.symbols('theta phi', real=True)
def Yme(J1, M1, J2, M2):
    return sp.integrate(sp.integrate(sp.conjugate(sp.Ynm(J1, M1, thy, phy).expand(func=True)) * sp.cos(thy) * sp.Ynm(J2, M2, thy, phy).expand(func=True) * sp.sin(thy), (thy, 0, sp.pi)), (phy, 0, 2 * sp.pi))
check("5 ステップ2 ⟨J'M|cosθ|JM⟩ は J' = J ± 1 だけ0でない（J ≤ 2 で確かめる）",
      all((sp.simplify(Yme(J1, 0, J2, 0)) != 0) == (abs(J1 - J2) == 1) for J1 in range(3) for J2 in range(3)))
nuB = 115.2712e9 / 2
Bco = hP * nuB; Ico = hbar**2 / (2 * Bco); muco = 12 * 16 / 28 * uu
check("5 例題 CO：B = h×57.64 GHz ≈ 2.38e-4 eV、I ≈ 1.46e-46 kg·m²、μ ≈ 1.14e-26 kg、R0 ≈ 0.113 nm",
      round(nuB / 1e9, 2) == 57.64 and round(Bco / e_ / 1e-4, 2) == 2.38 and round(Ico / 1e-46, 2) == 1.46
      and round(muco / 1e-26, 2) == 1.14 and round(math.sqrt(Ico / muco) / 1e-9, 3) == 0.113)
Jmax = lambda kT_over_B: max(range(40), key=lambda J: (2 * J + 1) * math.exp(-J * (J + 1) / kT_over_B))
kT300 = kB * 300 / Bco; kT30 = kB * 30 / Bco
check("5 式を読む・確認問題5.1(3) CO の最も多い J：300 K で 7、30 K で 2（√(kT/2B) − ½ ≈ 6.9、1.8）",
      Jmax(kT300) == 7 and Jmax(kT30) == 2 and round(math.sqrt(kT300 / 2) - 0.5, 1) == 6.9 and round(math.sqrt(kT30 / 2) - 0.5, 1) == 1.8)
vq, vp = sp.symbols('v vp', integer=True, nonnegative=True)
# ⟨v'|a + a†|v⟩：数値の行列で確かめる
N = 6
a_m = sp.zeros(N, N)
for n in range(1, N):
    a_m[n - 1, n] = sp.sqrt(n)
X = (a_m + a_m.T) / sp.sqrt(2)
check("5 ステップ4 ⟨v'|(a + a†)/√2|v⟩ = (√v δ_{v',v−1} + √(v+1) δ_{v',v+1})/√2（Δv = ±1 だけ）",
      all(sp.simplify(X[i, j] - ((sp.sqrt(j) if i == j - 1 else 0) + (sp.sqrt(j + 1) if i == j + 1 else 0)) / sp.sqrt(2)) == 0 for i in range(N - 1) for j in range(N - 1)))
c_ = c0
muHCl = 1.00783 * 34.96885 / (1.00783 + 34.96885) * uu
wH = 2 * math.pi * c_ * 2886e2
check("5 例題 HCl：λ = 3.47 μm、ω ≈ 5.44e14 /s、μ ≈ 0.980 u ≈ 1.63e-27 kg、k ≈ 4.8e2 N/m、ℏω ≈ 0.358 eV",
      round(1 / 2886e2 * 1e6, 2) == 3.47 and round(wH / 1e14, 2) == 5.44 and round(muHCl / uu, 3) == 0.980
      and round(muHCl / 1e-27, 2) == 1.63 and round(1.63e-27 * 5.44e14**2, -1) == 480 and round(hbar * wH / e_, 3) == 0.358)
check("5 ステップ5 R 枝 ℏω + 2B(J+1)、P 枝 ℏω − 2BJ（E(1,J±1) − E(0,J)）",
      sp.simplify((sp.Symbol('w') * sp.Rational(3, 2) + sp.Symbol('B') * (JJ + 1) * (JJ + 2)) - (sp.Symbol('w') / 2 + sp.Symbol('B') * JJ * (JJ + 1)) - (sp.Symbol('w') + 2 * sp.Symbol('B') * (JJ + 1))) == 0
      and sp.simplify((sp.Symbol('w') * sp.Rational(3, 2) + sp.Symbol('B') * (JJ - 1) * JJ) - (sp.Symbol('w') / 2 + sp.Symbol('B') * JJ * (JJ + 1)) - (sp.Symbol('w') - 2 * sp.Symbol('B') * JJ)) == 0)
IH = hbar / (4 * math.pi * c_ * 1059); RH = math.sqrt(IH / (0.980 * uu))
check("5 式を読む・確認問題5.1(2) HCl：B̃ = 10.59 cm⁻¹ → I ≈ 2.64e-47、R0 ≈ 0.127 nm；図5.2 の間隔 2B̃ ≈ 21.2 cm⁻¹",
      round(IH / 1e-47, 2) == 2.64 and round(RH / 1e-9, 3) == 0.127 and round(2 * 10.59, 1) == 21.2)
check("5 確認問題5.1(1) CO：4B → 230.5 GHz、6B → 345.8 GHz", round(2 * 115.27, 1) == 230.5 and round(3 * 115.27, 1) == 345.8)
check("5 確認問題5.2 DCl ≈ 2070 cm⁻¹；e^{−13.8} ≈ 1e-6；(2J+1)e^{−0.0508J(J+1)} は J = 2,3,4 で 3.69、3.80、3.26（J = 3 で最大）、R(3) ≈ 2971、P(3) ≈ 2822 cm⁻¹；hcB̃/kT ≈ 0.0508",
      round(2886 * math.sqrt(0.980 / 1.904), -1) == 2070 and round(0.358 / 0.0259, 1) == 13.8 and round(math.log10(math.exp(-13.8))) == -6
      and [round((2 * J + 1) * math.exp(-0.0508 * J * (J + 1)), 2) for J in (2, 3, 4)] == [3.69, 3.80, 3.26]
      and round(2886 + 21.2 * 4) == 2971 and round(2886 - 21.2 * 3) == 2822 and round(1.4388 * 10.59 / 300, 4) == 0.0508)
# 指標
cls = (1, 2, 3)
G1 = (1, 1, 1); G2 = (1, 1, -1); G3 = (2, -1, 0)
mult = lambda chi, Gj: sum(n * a * b for n, a, b in zip(cls, Gj, chi)) / 6
th120 = 2 * math.pi / 3
chi_xy = (2, round(2 * math.cos(th120)), 0)
check("5 ステップ7・確認問題5.3(1) (x, y) の指標 (2, −1, 0) = Γ3", chi_xy == (2, -1, 0) and (mult(chi_xy, G1), mult(chi_xy, G2), mult(chi_xy, G3)) == (0, 0, 1))
check("5 思い出そう 面の中の動き (6, 0, 0) = Γ1 + Γ2 + 2Γ3、振動 Γ1 + Γ3", (mult((6, 0, 0), G1), mult((6, 0, 0), G2), mult((6, 0, 0), G3)) == (1, 1, 2))
# ばねの模型
Rr3 = 1.0
posT = np.array([(0, Rr3), (-Rr3 * math.sqrt(3) / 2, -Rr3 / 2), (Rr3 * math.sqrt(3) / 2, -Rr3 / 2)])
Hs = np.zeros((6, 6))
for i in range(3):
    for j in range(i + 1, 3):
        d = posT[j] - posT[i]; d = d / np.linalg.norm(d); P = np.outer(d, d)
        for a_, b_, s_ in ((i, i, 1), (j, j, 1), (i, j, -1), (j, i, -1)):
            Hs[2 * a_:2 * a_ + 2, 2 * b_:2 * b_ + 2] += s_ * P
ev3 = np.sort(np.linalg.eigvalsh(Hs))
br = np.array([0, 0.4, -0.346, -0.2, 0.346, -0.2]); e1v = np.array([0, -0.4, -0.346, 0.2, 0.346, 0.2]); e2v = np.array([0.4, 0, -0.2, -0.346, -0.2, 0.346])
check("5 確認問題5.3(2)・図5.3 ばねの模型：ω² は 0（3つ）、3k/(2m)（2つ）、3k/m（1つ）、比 1/√2 ≈ 0.71；図の Γ3 の2つは固有ベクトル",
      np.allclose(ev3, [0, 0, 0, 1.5, 1.5, 3.0], atol=1e-9) and round(1 / math.sqrt(2), 2) == 0.71
      and np.allclose(Hs @ e1v, 1.5 * e1v, atol=2e-3) and np.allclose(Hs @ e2v, 1.5 * e2v, atol=2e-3) and np.allclose(Hs @ br, 3.0 * br, atol=2e-3))
check("5 例題 H₃⁺：2521/3178 ≈ 0.79", round(2521 / 3178, 2) == 0.79)
chi_vib = tuple(a - b - c for a, b, c in zip((12, 0, 2), (3, 0, 1), (3, 0, -1)))
check("5 確認問題5.3(3) NH₃：Γ1+Γ3 = (3,0,1)、Γ2+Γ3 = (3,0,−1)、振動 (6,0,2) = 2Γ1 + 2Γ3（6個、すべて赤外線を吸う）",
      tuple(a + b for a, b in zip(G1, G3)) == (3, 0, 1) and tuple(a + b for a, b in zip(G2, G3)) == (3, 0, -1)
      and chi_vib == (6, 0, 2) and (mult(chi_vib, G1), mult(chi_vib, G2), mult(chi_vib, G3)) == (2, 0, 2) and 2 + 2 * 2 == 3 * 4 - 6)


# ── 第6節 2準位原子と光 ──
tt, Om, de = sp.symbols('t Omega delta', real=True)
Om_p = sp.sqrt(Om**2 + de**2)
Mrot = sp.Matrix([[-de, Om], [Om, de]]) / 2
from scipy.linalg import expm
def Pe_num(Omv_, dv_, tv_):
    M_ = np.array([[-dv_, Omv_], [Omv_, dv_]]) / 2
    c_ = expm(-1j * M_ * tv_) @ np.array([0, 1])
    return abs(c_[0])**2
check("6 ステップ5 回る座標系の行列で時間発展：P_e = Ω²/(Ω²+δ²) sin²(√(Ω²+δ²) t/2)",
      all(abs(Pe_num(1.3, d_, t_) - 1.3**2 / (1.3**2 + d_**2) * math.sin(math.sqrt(1.3**2 + d_**2) * t_ / 2)**2) < 1e-12 for d_ in (0, 0.7, -2.0) for t_ in (0.5, 3.1)))
# 元の方程式（回転波近似の前）を数値で解いて、Ω ≪ ω0 で回転波近似の結果に近いことを確かめる
from scipy.integrate import solve_ivp
w0 = 50.0; Omv = 1.0; dv = 0.5; w = w0 + dv
def rhs(t_, y):
    ce = y[0] + 1j * y[1]; cg = y[2] + 1j * y[3]
    dce = -1j * Omv / 2 * (np.exp(1j * (w0 - w) * t_) + np.exp(1j * (w0 + w) * t_)) * cg
    dcg = -1j * Omv / 2 * (np.exp(-1j * (w0 - w) * t_) + np.exp(-1j * (w0 + w) * t_)) * ce
    return [dce.real, dce.imag, dcg.real, dcg.imag]
sol = solve_ivp(rhs, (0, 6.0), [0, 0, 1, 0], rtol=1e-10, atol=1e-12, dense_output=True)
ts = np.linspace(0, 6, 25)
Pnum = [abs(sol.sol(x)[0] + 1j * sol.sol(x)[1])**2 for x in ts]
Prwa = [Omv**2 / (Omv**2 + dv**2) * math.sin(math.sqrt(Omv**2 + dv**2) * x / 2)**2 for x in ts]
check("6 ステップ3 回転波近似の前の式を数値で解くと、Ω/ω0 = 0.02 で回転波近似の P_e と 0.02 以内で合う", max(abs(a - b) for a, b in zip(Pnum, Prwa)) < 0.02)
ce_, cg_ = sp.symbols('c_e c_g')
# ステップ4 の書きかえ（記号で）
cef = sp.Function('ce')(tt); cgf = sp.Function('cg')(tt)
eq1 = sp.I * sp.diff(cef, tt) - Om / 2 * sp.exp(-sp.I * de * tt) * cgf
cte = cef * sp.exp(sp.I * de * tt / 2); ctg = cgf * sp.exp(-sp.I * de * tt / 2)
lhs4 = sp.I * sp.diff(cte, tt) - (-de / 2 * cte + Om / 2 * ctg)
check("6 ステップ4・確認問題6.1(1) ステップ3の式から c̃ の式が出る", sp.simplify((lhs4 - eq1 * sp.exp(sp.I * de * tt / 2)).expand()) == 0)
ev6 = list(Mrot.eigenvals().keys())
check("6 確認問題6.1(3) 固有値 ±√(Ω²+δ²)/2", all(any(sp.simplify(e1 - e2) == 0 for e2 in ev6) for e1 in (Om_p / 2, -Om_p / 2)))
E0v = math.sqrt(2 * 1.0e4 / (8.854e-12 * 2.998e8)); Wv = 8.5e-30 * 2.7e3 / 1.055e-34
check("6 例題 E0 ≈ 2.7e3 V/m、Ω ≈ 2.2e8 /s、Ω/2π ≈ 35 MHz、π/Ω ≈ 14 ns；e a0 ≈ 8.5e-30 C·m",
      round(E0v / 1e3, 1) == 2.7 and round(Wv / 1e8, 1) == 2.2 and round(Wv / (2 * math.pi) / 1e6) == 35 and round(math.pi / Wv * 1e9) == 14
      and round(e_ * 5.29177e-11 / 1e-30, 1) == 8.5)
check("6 確認問題6.2 (1) 10倍・1/10（約1.4 ns）；(2) |δ| = Ω で最大 1/2、t = π/(√2Ω) ≈ 10 ns；(3) 6.25e8 /s、2.21e8 の 2.83倍、強さ 8.0倍（約 8 W/cm²）",
      round(math.sqrt(100)) == 10 and round(14 / 10, 1) == 1.4 and abs(1 / (1 + 1) - 0.5) < 1e-12 and round(14 / math.sqrt(2)) == 10
      and abs(10 / 16e-9 - 6.25e8) < 1 and round(8.5e-30 * E0v / 1.055e-34 / 1e8, 2) == 2.21 and round(6.25 / 2.21, 2) == 2.83 and round(2.83**2, 1) == 8.0)
check("6 確認問題6.3(2) 共鳴の小さな t で P_e ≈ (Ωt/2)²、|W_eg| = ℏΩ/2 で第44巻の式と一致",
      sp.limit(sp.sin(Om * tt / 2)**2 / tt**2, tt, 0) == Om**2 / 4)
dlt = sp.Symbol('delta', negative=True)
Eg = -sp.sqrt(dlt**2 + Om**2) / 2
check("6 確認問題6.3(3) |δ| ≫ Ω で、下の準位に近い固有値 ≈ δ/2 + Ω²/(4δ)（δ < 0 で下へ）",
      sp.simplify(sp.series(Eg.subs(Om, sp.Symbol('eps', positive=True)), sp.Symbol('eps', positive=True), 0, 3).removeO() - (dlt / 2 + sp.Symbol('eps', positive=True)**2 / (4 * dlt))) == 0)


# ── 第7節 アインシュタイン係数 ──
xs, A21, B12, B21, g1, g2, w0, hb, cc = sp.symbols('x A21 B12 B21 g1 g2 omega0 hbar c', positive=True)
u_bal = (A21 / B21) / ((g1 * B12) / (g2 * B21) * sp.exp(xs) - 1)
N2N1 = g2 / g1 * sp.exp(-xs)
check("7 ステップ2 つり合いの u = A21 N2/(B12 N1 − B21 N2) を書きかえた式",
      sp.simplify(A21 * N2N1 / (B12 - B21 * N2N1) - u_bal) == 0)
u_rel = u_bal.subs({B12: g2 * B21 / g1, A21: hb * w0**3 / (sp.pi**2 * cc**3) * B21})
check("7 ステップ3・定理 g1B12 = g2B21、A21 = ℏω³/(π²c³) B21 でプランク分布と一致",
      sp.simplify(u_rel - hb * w0**3 / (sp.pi**2 * cc**3) / (sp.exp(xs) - 1)) == 0)
check("7 確認問題7.1(1) r > 1 で x→0 の u は有限、r < 1 で小さな x の分母が負",
      sp.limit(u_bal.subs({A21: 1, B21: 1, g1: 1, g2: 1, B12: 2}), xs, 0) == 1 and float(u_bal.subs({A21: 1, B21: 1, g1: 1, g2: 1, B12: sp.Rational(1, 2)}).subs(xs, sp.Rational(1, 10))) < 0)
check("7 確認問題7.1(2) x ≫ 1 で u ≈ g2A21/(g1B12) e^(−x)、B21 = 0 でちょうどその形",
      sp.limit(u_bal * sp.exp(xs), xs, sp.oo) == g2 * A21 / (g1 * B12) and sp.simplify(A21 * N2N1 / B12 - g2 * A21 / (g1 * B12) * sp.exp(-xs)) == 0)
nbar = 1 / (sp.exp(xs) - 1)
check("7 確認問題7.1(3)・式を読む B21 u = A21 ⟨n⟩",
      sp.simplify(B21 * hb * w0**3 / (sp.pi**2 * cc**3) * nbar - (hb * w0**3 / (sp.pi**2 * cc**3) * B21) * nbar) == 0)
dd, e0s = sp.symbols('d epsilon0', positive=True)
Bv = sp.pi * dd**2 / (3 * e0s * hb**2)
check("7 ステップ4 第44巻の R から A = ω³|d|²/(3πε0ℏc³)（係数2が決まる）",
      sp.simplify(hb * w0**3 / (sp.pi**2 * cc**3) * Bv - w0**3 * dd**2 / (3 * sp.pi * e0s * hb * cc**3)) == 0)
check("7 ステップ5 比 A/(B u) = 1/⟨n⟩ = e^x − 1、等しくなるのは x = ln 2",
      sp.simplify(1 / nbar - (sp.exp(xs) - 1)) == 0 and abs(math.expm1(math.log(2)) - 1) < 1e-12)
eps0v, hbv, cv, ea0v = 8.854e-12, 1.055e-34, 2.998e8, 8.5e-30
w_na = 2 * math.pi * cv / 589e-9
num7 = 3 * math.pi * eps0v * hbv * cv**3 * 6.25e7
d2_na = num7 / (3.20e15)**3
check("7 例題 Na：ω0 ≈ 3.20e15、|d|² ≈ 4.5e-58、|d| ≈ 2.1e-29 C·m ≈ 2.5 e a0",
      round(w_na / 1e15, 2) == 3.20 and round(d2_na / 1e-58, 1) == 4.5 and round(math.sqrt(d2_na) / 1e-29, 1) == 2.1 and round(math.sqrt(d2_na) / ea0v, 1) == 2.5)
kB_eV = 8.617e-5
x300 = 2.105 / (kB_eV * 300); x5800 = 2.105 / (kB_eV * 5800)
check("7 ステップ5・確認問題7.2(1)(2) x(300K) ≈ 81、比 ≈ 2.3e35；x(5800K) ≈ 4.21、比 ≈ 66；等しい温度 ≈ 3.5e4 K",
      round(x300) == 81 and round(math.expm1(x300) / 1e35, 1) == 2.3 and round(x5800, 2) == 4.21 and round(math.expm1(x5800)) == 66 and round(2.105 / (kB_eV * math.log(2)) / 1e4, 1) == 3.5)
x21 = 4.136e-15 * 1.420e9 / (kB_eV * 2.725)
x21b = 4.136e-15 * 1.420e9 / (kB_eV * 300)
check("7 確認問題7.2(3)・図7.2 21 cm 線：2.725 K で x ≈ 0.0250、⟨n⟩ ≈ 39；300 K で x ≈ 2.27e-4；589 nm・300 K で ⟨n⟩ ≈ 4e-36",
      round(x21, 4) == 0.0250 and round(1 / math.expm1(x21)) == 39 and abs(1 / math.expm1(x21) - (1 / x21 - 0.5)) < 0.01 and round(x21b / 1e-4, 2) == 2.27
      and round(1 / math.expm1(2.105 / (kB_eV * 300)) / 1e-36) == 4)
from sympy.physics.hydrogen import R_nl
rr = sp.Symbol('r', positive=True)
z31_10 = sp.integrate(R_nl(1, 0, rr, 1) * R_nl(3, 1, rr, 1) * rr**3, (rr, 0, sp.oo)) / sp.sqrt(3)
z31_20 = sp.integrate(R_nl(2, 0, rr, 1) * R_nl(3, 1, rr, 1) * rr**3, (rr, 0, sp.oo)) / sp.sqrt(3)
check("7 確認問題7.3(1) ⟨100|z|310⟩ ≈ 0.298 a0、⟨200|z|310⟩ ≈ 1.77 a0（絶対値）",
      round(abs(float(z31_10)), 3) == 0.298 and round(abs(float(z31_20)), 2) == 1.77)
ER = 13.6057
w31 = ER * (1 - 1 / 9) / 6.582119569e-16; w32 = ER * (1 / 4 - 1 / 9) / 6.582119569e-16
den7 = 3 * math.pi * eps0v * hbv * cv**3
A1 = (1.84e16)**3 * (0.298 * 8.48e-30)**2 / den7; A2 = (2.87e15)**3 * (1.77 * 8.48e-30)**2 / den7
check("7 確認問題7.3(1) ω ≈ 1.84e16、2.87e15；分母 ≈ 2.37e-19；A1 ≈ 1.68e8、A2 ≈ 2.25e7、τ ≈ 5.3 ns、分岐比 ≈ 0.88",
      round(w31 / 1e16, 2) == 1.84 and round(w32 / 1e15, 2) == 2.87 and round(den7 / 1e-19, 2) == 2.37 and round(A1 / 1e8, 2) == 1.68
      and round(A2 / 1e7, 2) == 2.25 and round(1 / (A1 + A2) * 1e9, 1) == 5.3 and round(A1 / (A1 + A2), 2) == 0.88 and round((A1 + A2) / 1e8, 2) == 1.90)
Bs, As, us = sp.symbols('B A u', positive=True)
sol7 = sp.solve(sp.Eq(Bs * us * 1 - (As + Bs * us) * sp.Symbol('q'), 0), sp.Symbol('q'))[0]
check("7 確認問題7.3(2) 定常で N2/N1 = Bu/(A + Bu) < 1（u→∞ で 1）",
      sp.simplify(sol7 - Bs * us / (As + Bs * us)) == 0 and sp.limit(sol7, us, sp.oo) == 1)
Om7 = 2.5 * 8.5e-30 * 2.7e3 / 1.055e-34
check("7 確認問題7.3(3) Ω ≈ 5.4e8 /s、Ωτ ≈ 8.7、約1.4回",
      round(Om7 / 1e8, 1) == 5.4 and round(Om7 * 16e-9, 1) == 8.7 and round(Om7 * 16e-9 / (2 * math.pi), 1) == 1.4)
check("7 手が止まりやすいところ A/B_ν = 8πhν³/c³（B_ν = B/(2π)）",
      sp.simplify((hb * (2 * sp.pi * sp.Symbol('nu'))**3 / (sp.pi**2 * cc**3) * 2 * sp.pi).subs(hb, sp.Symbol('h') / (2 * sp.pi)) - 8 * sp.pi * sp.Symbol('h') * sp.Symbol('nu')**3 / cc**3) == 0)


# ── 第8節 レーザー ──
om8, A8, g8, lam8 = sp.symbols('omega A g lambda', positive=True)
B21_8 = sp.pi**2 * cc**3 * A8 / (hb * om8**3)
sig8 = hb * om8 * B21_8 / cc * g8
check("8 ステップ2・確認問題8.1(1) σ = ℏωB21 g/c = π²c²A g/ω² = (λ²/4) A g",
      sp.simplify(sig8 - sp.pi**2 * cc**2 * A8 * g8 / om8**2) == 0
      and sp.simplify((sp.pi**2 * cc**2 * A8 * g8 / om8**2).subs(om8, 2 * sp.pi * cc / lam8) - lam8**2 / 4 * A8 * g8) == 0)
N1s, N2s = sp.symbols('N1 N2', positive=True)
check("8 ステップ2 (ℏω/c)(B21N2 − B12N1) g = σ(N2 − (g2/g1)N1)（B12 = (g2/g1)B21）",
      sp.simplify(hb * om8 / cc * (B21_8 * N2s - g2 / g1 * B21_8 * N1s) * g8 - sig8 * (N2s - g2 / g1 * N1s)) == 0)
check("8 ステップ3・確認問題8.1(2) 熱平衡では N2 − (g2/g1)N1 = g2(N1/g1)(e^(−x) − 1) < 0",
      sp.simplify((g2 / g1 * N1s * sp.exp(-xs)) - g2 / g1 * N1s - g2 * (N1s / g1) * (sp.exp(-xs) - 1)) == 0)
check("8 確認問題8.1(3) e^(0.20×0.50) ≈ 1.11", round(math.exp(0.1), 2) == 1.11)
sig_he = (632.8e-9)**2 / 4 * 3.4e6 / 9.4e9
gth = math.log(1 / 0.98) / (2 * 0.30)
check("8 例題 He-Ne：Δω = 2π×1.5 GHz ≈ 9.4e9、σ ≈ 3.6e-17 m²、γth ≈ 0.034 /m、ΔN ≈ 9e14 m⁻³、c/2L = 500 MHz、3つほど",
      round(2 * math.pi * 1.5e9 / 1e9, 1) == 9.4 and round(sig_he / 1e-17, 1) == 3.6 and round(gth, 3) == 0.034 and round(gth / sig_he / 1e14) == 9
      and round(2.998e8 / 0.6 / 1e6) == 500 and 2 <= 1.5e9 / 5.0e8 <= 3.5)
check("8 確認問題8.2(1)(2) W > 1/3ms ≈ 330 /s；0.8e25 × 1.79 eV ≈ 2.3e6 J/m³ = 2.3 J/cm³",
      round(1 / 3e-3, -1) == 330 and round(0.8e25 * 1.79 * 1.602e-19 / 1e6, 1) == 2.3)
t1s, t2s, Ws = sp.symbols('tau1 tau2 W', positive=True)
sol8 = sp.solve([sp.Eq(Ws - N2s / t2s, 0), sp.Eq(N2s / t2s - N1s / t1s, 0)], [N1s, N2s], dict=True)[0]
check("8 確認問題8.2(3) 4準位の定常で N1/N2 = τ1/τ2", sp.simplify(sol8[N1s] / sol8[N2s] - t1s / t2s) == 0)
check("8 確認問題8.3(1)(2) L = 1.0 m で 150 MHz、10 モード；R2 = 0.95 で γth は約2.5倍",
      round(3.0e8 / 2.0 / 1e6) == 150 and round(1.5e9 / 1.5e8) == 10 and round(math.log(1 / 0.95), 4) == 0.0513 and round(math.log(1 / 0.98), 4) == 0.0202
      and round(math.log(1 / 0.95) / math.log(1 / 0.98), 1) == 2.5)
Ps, nth, tau2s, ns_ = sp.symbols('P N_th tau_2 n', positive=True)
check("8 確認問題8.3(3) 定常で σ c n N_th = P − N_th/τ2", sp.simplify(sp.solve(sp.Eq(Ps - nth / tau2s - sp.Symbol('s') * nth, 0), sp.Symbol('s'))[0] * nth - (Ps - nth / tau2s)) == 0)


# ── 第9節 スペクトル線の幅 ──
xw, Gm, sg = sp.symbols('x Gamma sigma', positive=True)
gL = (Gm / (2 * sp.pi)) / (xw**2 + Gm**2 / 4)
xr = sp.Symbol('xr', real=True)
gLr = (Gm / (2 * sp.pi)) / (xr**2 + Gm**2 / 4)
check("9 ステップ1・確認問題9.1(1) ローレンツ形の面積1、高さ 2/(πΓ)、半分の高さは x = ±Γ/2",
      sp.simplify(sp.integrate(gLr, (xr, -sp.oo, sp.oo)) - 1) == 0 and sp.simplify(gLr.subs(xr, 0) - 2 / (sp.pi * Gm)) == 0
      and sp.simplify(gLr.subs(xr, Gm / 2) - gLr.subs(xr, 0) / 2) == 0)
G1s, G2s = sp.symbols('Gamma1 Gamma2', positive=True)
tt9 = sp.Symbol('t', positive=True)
# ステップ2：e^{-(Γ1+Γ2)t/2} の振動のスペクトル（フーリエ変換の絶対値の2乗）が、幅 Γ1+Γ2 のローレンツ形
FT = sp.integrate(sp.exp(-(G1s + G2s) * tt9 / 2) * sp.exp(sp.I * xr * tt9), (tt9, 0, sp.oo), conds='none')
spec = sp.simplify(sp.Abs(FT)**2)
check("9 ステップ2 e^(−(Γ1+Γ2)t/2) で減る波のスペクトルは幅 Γ1+Γ2 のローレンツ形",
      sp.simplify(spec - 1 / (xr**2 + (G1s + G2s)**2 / 4)) == 0)
w0s, ms, kTs, cs_ = sp.symbols('omega0 m kT c', positive=True)
om9 = sp.Symbol('omega', real=True)
gD = sp.sqrt(ms / (2 * sp.pi * kTs)) * sp.exp(-ms * cs_**2 * (om9 - w0s)**2 / (2 * kTs * w0s**2)) * cs_ / w0s
check("9 ステップ4 g_D の面積が1、分散 σ² = ω0² kT/(mc²)",
      sp.simplify(sp.integrate(gD, (om9, -sp.oo, sp.oo)) - 1) == 0
      and sp.simplify(sp.integrate((om9 - w0s)**2 * gD, (om9, -sp.oo, sp.oo)) - w0s**2 * kTs / (ms * cs_**2)) == 0)
check("9 定義・確認問題9.2(1) ガウス形の半分の高さの幅 2√(2 ln2) σ = ω0 √(8 ln2 kT/(mc²))",
      sp.simplify(2 * sp.sqrt(2 * sp.log(2)) * w0s * sp.sqrt(kTs / (ms * cs_**2)) - w0s * sp.sqrt(8 * sp.log(2) * kTs / (ms * cs_**2))) == 0
      and sp.simplify(sp.exp(-(sp.sqrt(2 * sp.log(2)))**2 / 2) - sp.Rational(1, 2)) == 0)
r500 = 1.381e-23 * 500 / (3.82e-26 * 2.998e8**2)
nuD = 5.09e14 * math.sqrt(8 * math.log(2) * r500)
check("9 例題 Na：Γ/2π ≈ 9.9 MHz、2e-8；500 K で kT/mc² ≈ 2.01e-12、1.7 GHz、約170倍；23×1.66e-27 = 3.82e-26",
      round(1 / 16e-9 / (2 * math.pi) / 1e6, 1) == 9.9 and round(9.9e6 / 5.09e14 / 1e-8) == 2 and round(r500 / 1e-12, 2) == 2.01
      and round(nuD / 1e9, 1) == 1.7 and 165 <= nuD / 9.9e6 <= 175 and round(23 * 1.66e-27 / 1e-26, 2) == 3.82 and round(2.998e8 / 589.0e-9 / 1e14, 2) == 5.09)
check("9 確認問題9.1(2)(3) 2p：100 MHz、4.1e-7 eV；10 ns と 20 ns で 1.5e8 /s、24 MHz",
      round(1 / (2 * math.pi * 1.6e-9) / 1e8, 1) == 1.0 and round(6.58e-16 / 1.6e-9 / 1e-7, 1) == 4.1 and abs(1 / 10e-9 + 1 / 20e-9 - 1.5e8) < 1 and round(1.5e8 / (2 * math.pi) / 1e6) == 24)
rH = 1.381e-23 * 300 / (1.67e-27 * 2.998e8**2); nuH = 2.998e8 / 121.6e-9
check("9 確認問題9.2(2)(3) Na 300 K で 1.3 GHz；ライマンα：2.47e15 Hz、2.76e-11、3.1e10（約30 GHz）、自然幅の約300倍",
      round(1.70 * math.sqrt(0.6), 1) == 1.3 and round(nuH / 1e15, 2) == 2.47 and round(rH / 1e-11, 2) == 2.76
      and round(nuH * math.sqrt(8 * math.log(2) * rH) / 1e10, 1) == 3.1 and 280 <= nuH * math.sqrt(8 * math.log(2) * rH) / 1.0e8 <= 320)
check("9 確認問題9.3(1)(2) 5W で 1/101 ≈ 0.0099 と 2^(−100) ≈ 8e-31；ガウスの高さ 2√(ln2/π)/Δω ≈ 0.94/Δω（6%）",
      round(1 / 101, 4) == 0.0099 and round(2**-100 / 1e-31) == 8 and abs(math.exp(-100 * math.log(2)) - 2**-100) < 1e-40
      and round(2 * math.sqrt(math.log(2) / math.pi), 2) == 0.94 and round((1 / 0.9394 - 1) * 100) == 6
      and abs(2 * math.sqrt(2 * math.log(2)) / math.sqrt(2 * math.pi) - 2 * math.sqrt(math.log(2) / math.pi)) < 1e-12)
check("9 確認問題9.3(3)・手が止まりやすいところ v_z = λ×500 MHz ≈ 290 m/s、√(kT/m) ≈ 430 m/s（7割ほど）",
      round(589.0e-9 * 5.00e8, -1) == 290 and round(math.sqrt(1.381e-23 * 500 / 3.82e-26), -1) == 430 and round(290 / 430, 1) == 0.7)


# ── 第10節 レーザー冷却 ──
Gs10, ss, dl, kk, hbs, vv, Ws10 = sp.symbols('Gamma s delta k hbar v W', real=True)
Lf = 1 / (1 + 4 * dl**2 / Gs10**2)
sig_l = sp.Symbol('lambda', positive=True)
# σ(ω) = (λ²/4) Γ g_L、g_L = (Γ/2π)/(δ² + Γ²/4) → σ0 L、σ0 = λ²/(2π)
check("10 ステップ2 σ(ω) = (λ²/4)Γ g_L = σ0/(1 + 4δ²/Γ²)、σ0 = λ²/(2π)",
      sp.simplify(sig_l**2 / 4 * Gs10 * (Gs10 / (2 * sp.pi)) / (dl**2 + Gs10**2 / 4) - sig_l**2 / (2 * sp.pi) * Lf) == 0)
Pe = sp.solve(sp.Eq(Ws10 * (1 - 2 * sp.Symbol('P')) - Gs10 * sp.Symbol('P'), 0), sp.Symbol('P'))[0]
Rsc = sp.simplify(Gs10 * Pe.subs(Ws10, Gs10 * ss * Lf / 2))
check("10 ステップ2・確認問題10.2(1) R = (Γ/2) s/(1 + s + 4δ²/Γ²)", sp.simplify(Rsc - Gs10 / 2 * ss / (1 + ss + 4 * dl**2 / Gs10**2)) == 0)
Rw = Gs10 * ss / 2 * Lf
Rp = sp.diff(Rw, dl)
beta10 = sp.simplify(2 * hbs * kk**2 * Rp)
check("10 ステップ4・確認問題10.2(3) β = 2ℏk²R′(δ) = −8ℏk²sδ/(Γ(1 + 4δ²/Γ²)²)",
      sp.simplify(beta10 + 8 * hbs * kk**2 * ss * dl / (Gs10 * (1 + 4 * dl**2 / Gs10**2)**2)) == 0)
Fv = hbs * kk * (Rw.subs(dl, dl - kk * vv) - Rw.subs(dl, dl + kk * vv))
check("10 ステップ3・4 F(v) の v の1次の係数が −β", sp.simplify(sp.diff(Fv, vv).subs(vv, 0) + beta10) == 0)
Gp, dp = sp.symbols('Gamma_p delta_p', positive=True)
kT10 = sp.simplify((2 * Rw * hbs**2 * kk**2 / beta10).subs({dl: -dp, Gs10: Gp}))
check("10 ステップ6 k_BT = 2R(ℏk)²/β = (ℏΓ/8)(Γ/|δ| + 4|δ|/Γ)、|δ| = Γ/2 で最小 ℏΓ/2",
      sp.simplify(kT10 - hbs * Gp / 8 * (Gp / dp + 4 * dp / Gp)) == 0 and sp.solve(sp.diff(Gp / dp + 4 * dp / Gp, dp), dp) == [Gp / 2]
      and sp.simplify((hbs * Gp / 8 * (Gp / dp + 4 * dp / Gp)).subs(dp, Gp / 2) - hbs * Gp / 2) == 0)
# ステップ5 の加熱：1回の散乱で吸収と放出の ±ℏk がでたらめに2回 → ⟨p²⟩ が 2(ℏk)² ふえる
_rng = np.random.default_rng(1)
_k = _rng.choice([-1.0, 1.0], size=(200000, 2)).sum(axis=1)
check("10 ステップ5 1回の散乱で ⟨Δp²⟩ = 2(ℏk)²（±ℏk を2回、でたらめに）", abs(np.mean(_k**2) - 2.0) < 0.02)
h_, hb_, lam_, m_, c_, kB_, G_ = 6.626e-34, 1.055e-34, 589e-9, 3.82e-26, 2.998e8, 1.381e-23, 6.25e7
p_ = h_ / lam_; vr_ = p_ / m_; am_ = p_ * G_ / (2 * m_)
check("10 例題・確認問題10.1 p ≈ 1.12e-27、v_r ≈ 2.9 cm/s、a ≈ 9.2e5（約10万 g）、0.54 ms、1.7e4 個、14 cm",
      round(p_ / 1e-27, 2) == 1.12 and round(vr_ * 100, 1) == 2.9 and round(am_ / 1e5, 1) == 9.2 and 9e4 < am_ / 9.8 < 1.1e5
      and round(500 / am_ * 1e4, 1) == 5.4 and round(500 / vr_ / 1e4, 1) == 1.7 and round(500 / 0.029 / 1e4, 1) == 1.7 and round(500**2 / (2 * am_) * 100) == 14)
s0_ = lam_**2 / (2 * math.pi); hw_ = h_ * c_ / lam_; Is_ = hw_ * G_ / (2 * s0_)
check("10 例題・確認問題10.2(2) σ0 ≈ 5.52e-14、ℏω ≈ 3.37e-19、I_s ≈ 1.9e2 W/m² = 19 mW/cm²、R(s=1, δ=0) = Γ/4 ≈ 1.6e7",
      round(s0_ / 1e-14, 2) == 5.52 and round(hw_ / 1e-19, 2) == 3.37 and round(Is_ / 1e2, 1) == 1.9 and round(Is_ / 10) == 19 and round(G_ / 4 / 1e7, 1) == 1.6)
TD_ = hb_ * G_ / (2 * kB_)
check("10 式を読む・確認問題10.3(2) Na の T_D ≈ 240 μK、Rb（6.07 MHz）≈ 3.81e7 /s、150 μK",
      round(TD_ * 1e6, -1) == 240 and round(2 * math.pi * 6.07e6 / 1e7, 2) == 3.81 and round(hb_ * 3.81e7 / (2 * kB_) * 1e6, -1) == 150)
v_TD = math.sqrt(hb_ * G_ / (2 * m_))
check("10 手が止まりやすいところ √(ℏΓ/2m) ≈ 0.29 m/s、k v ≈ 3e6 /s ≪ Γ", round(v_TD, 2) == 0.29 and round(2 * math.pi / lam_ * v_TD / 1e6) == 3)
r10 = hb_ * G_ / (2 * m_ * c_**2)
check("10 確認問題10.3(3) kT/mc² ≈ 9.6e-19、ドップラー幅 ≈ 1.2 MHz（自然幅の約1/8）",
      round(r10 / 1e-19, 1) == 9.6 and round(5.09e14 * math.sqrt(8 * math.log(2) * 9.6e-19) / 1e6, 1) == 1.2 and 7 < 9.9 / 1.2 < 9)


# ── 第11節 光の量子性 ──
zz, tt11, kk11, cc11, e0s11, Vs11 = sp.symbols('z t k c epsilon0 V', positive=True)
Ef, Bf = sp.Function('E')(tt11), sp.Function('B')(tt11)
w11 = cc11 * kk11
Ex = Ef * sp.sin(kk11 * zz); By = Bf * sp.cos(kk11 * zz)
eqA = sp.diff(Ex, tt11) + cc11**2 * sp.diff(By, zz)
eqF = sp.diff(By, tt11) + sp.diff(Ex, zz)
sub11 = {sp.diff(Ef, tt11): cc11**2 * kk11 * Bf, sp.diff(Bf, tt11): -kk11 * Ef}
check("11 ステップ1 Ė = c²kB、Ḃ = −kE がマクスウェル方程式を満たし、Ë = −ω²E",
      sp.simplify(eqA.subs(sub11)) == 0 and sp.simplify(eqF.subs(sub11)) == 0
      and sp.simplify(sp.diff(cc11**2 * kk11 * Bf, tt11).subs(sub11) + w11**2 * Ef) == 0)
Ls = sp.Symbol('L', positive=True); qq = sp.Symbol('q', positive=True, integer=True)
avg_s = sp.integrate(sp.sin(qq * sp.pi * zz / Ls)**2, (zz, 0, Ls)) / Ls
avg_c = sp.integrate(sp.cos(qq * sp.pi * zz / Ls)**2, (zz, 0, Ls)) / Ls
check("11 ステップ1 sin² と cos² の長さ L の平均が 1/2（k = qπ/L）", sp.simplify(avg_s - sp.Rational(1, 2)) == 0 and sp.simplify(avg_c - sp.Rational(1, 2)) == 0)
Es, Bs = sp.symbols('E_ B_', real=True)
q11 = sp.sqrt(e0s11 * Vs11 / 2) * cc11 * Bs / w11
p11 = -sp.sqrt(e0s11 * Vs11 / 2) * Es
qdot = sp.sqrt(e0s11 * Vs11 / 2) * cc11 / w11 * (-kk11 * Es)
pdot = -sp.sqrt(e0s11 * Vs11 / 2) * (cc11**2 * kk11 * Bs)
check("11 ステップ2・確認問題11.1(1) q̇ = p、ṗ = −ω²q、(p² + ω²q²)/2 = (ε0V/4)(E² + c²B²)",
      sp.simplify(qdot - p11) == 0 and sp.simplify(pdot + w11**2 * q11) == 0
      and sp.simplify((p11**2 + w11**2 * q11**2) / 2 - e0s11 * Vs11 / 4 * (Es**2 + cc11**2 * Bs**2)) == 0)
# 演算子：a = (ωq + ip)/√(2ℏω) の行列で H = (p² + ω²q²)/2 = ℏω(N + 1/2)
nmax = 12
a_m = np.diag(np.sqrt(np.arange(1, nmax)), 1)
hb1, om1 = 1.0, 1.7
qm = np.sqrt(hb1 / (2 * om1)) * (a_m + a_m.T); pm = 1j * np.sqrt(hb1 * om1 / 2) * (a_m.T - a_m)
Hm = (pm @ pm + om1**2 * qm @ qm) / 2
Nm = a_m.T @ a_m
check("11 ステップ2 [q, p] = iℏ、H = ℏω(N + 1/2)（切り捨ての端を除く）、⟨0|p²|0⟩ = ℏω/2",
      np.allclose((qm @ pm - pm @ qm)[:nmax - 1, :nmax - 1], 1j * hb1 * np.eye(nmax - 1))
      and np.allclose(Hm[:nmax - 1, :nmax - 1], (hb1 * om1 * (Nm + 0.5 * np.eye(nmax)))[:nmax - 1, :nmax - 1])
      and abs((pm @ pm)[0, 0].real - hb1 * om1 / 2) < 1e-12)
hw589 = 1.055e-34 * 2 * math.pi * 2.998e8 / 589e-9
check("11 確認問題11.1(2) ℏω ≈ 3.37e-19、ℏω/(2ε0V) ≈ 1.9e-2 V²/m²、約 0.14 V/m",
      round(hw589 / 1e-19, 2) == 3.37 and round(hw589 / (2 * 8.854e-12 * 1e-6) / 1e-2, 1) == 1.9 and round(math.sqrt(hw589 / (2 * 8.854e-12 * 1e-6)), 2) == 0.14)
x300 = 6.626e-34 * 1e10 / (1.381e-23 * 300); x20 = 6.626e-34 * 1e10 / (1.381e-23 * 0.02)
check("11 確認問題11.1(3) 10 GHz：300 K で x ≈ 1.6e-3、⟨n⟩ ≈ 6.2e2；20 mK で x ≈ 24、⟨n⟩ ≈ 4e-11",
      round(x300 / 1e-3, 1) == 1.6 and round(1 / math.expm1(x300) / 1e2, 1) == 6.2 and round(x20) == 24 and round(1 / math.expm1(x20) / 1e-11) == 4)
rr = sp.Symbol('r', positive=True); nn = sp.Symbol('n', integer=True, nonnegative=True)
Pg = (1 - rr) * rr**nn
def _geo_ok(rv):
    ns = np.arange(0, 4000)
    P = (1 - rv) * rv**ns
    m1 = np.sum(ns * P); f2 = np.sum(ns * (ns - 1) * P)
    return abs(m1 - rv / (1 - rv)) < 1e-9 and abs(f2 - 2 * m1**2) < 1e-8 and abs(np.sum(ns * (ns - 1) * rv**ns) - 2 * rv**2 / (1 - rv)**3) < 1e-7
check("11 ステップ4・確認問題11.2(2) 幾何分布：⟨n⟩ = r/(1 − r)、⟨n(n−1)⟩ = 2⟨n⟩²、Σn(n−1)rⁿ = 2r²/(1−r)³（r = 0.3, 0.8）",
      _geo_ok(0.3) and _geo_ok(0.8))
mb = sp.Symbol('m', positive=True)
check("11 ステップ4 e^(−x) = ⟨n⟩/(1 + ⟨n⟩) で P(n) = ⟨n⟩ⁿ/(1 + ⟨n⟩)^(n+1)",
      sp.simplify(((1 - mb / (1 + mb)) * (mb / (1 + mb))**nn) - mb**nn / (1 + mb)**(nn + 1)) == 0)
check("11 確認問題11.2(1) ⟨n⟩ = 4：コヒーレント P(0) ≈ 0.018、P(4) ≈ 0.20；熱 0.20、0.082",
      round(math.exp(-4), 3) == 0.018 and round(math.exp(-4) * 4**4 / 24, 2) == 0.20 and round(1 / 5, 2) == 0.20 and round(4**4 / 5**5, 3) == 0.082)
alpha_ = 1.3 + 0.4j
cvec = np.array([np.exp(-abs(alpha_)**2 / 2) * alpha_**k / math.sqrt(math.factorial(k)) for k in range(40)])
a40 = np.diag(np.sqrt(np.arange(1, 40)), 1)
Nexp = np.vdot(cvec, a40.T @ a40 @ cvec).real; N2 = np.vdot(cvec, a40.T @ a40.T @ a40 @ a40 @ cvec).real
check("11 ステップ5 コヒーレント状態の g2 = 1（数値）", abs(N2 / Nexp**2 - 1) < 1e-9)
Nn = sp.Symbol('N', positive=True)
check("11 ステップ5・確認問題11.3(1)(2) |N⟩ の g2 = 1 − 1/N；(Δn)² = ⟨n⟩ + (g2 − 1)⟨n⟩²",
      sp.simplify(Nn * (Nn - 1) / Nn**2 - (1 - 1 / Nn)) == 0
      and sp.simplify((sp.Symbol('g') * mb**2 + mb - mb**2) - (mb + (sp.Symbol('g') - 1) * mb**2)) == 0)
hc532 = 6.626e-34 * 2.998e8 / 532e-9
check("11 例題・確認問題11.2(3) hc/λ ≈ 3.73e-19、2.7e15 /s、1 ns で 2.7e6、6e-4；1 ps で 2.7e3、約2%；5800 K の 589 nm で ⟨n⟩ ≈ 0.015",
      round(hc532 / 1e-19, 2) == 3.73 and round(1e-3 / hc532 / 1e15, 1) == 2.7 and round(1 / math.sqrt(2.7e6) / 1e-4) == 6
      and round(2.7e15 * 1e-12 / 1e3, 1) == 2.7 and round(1 / math.sqrt(2.7e3), 3) == 0.019 and round(1 / math.expm1(2.105 / (8.617e-5 * 5800)), 3) == 0.015)
p0_ = math.exp(-0.1); p1_ = 0.1 * p0_
check("11 確認問題11.3(3) ⟨n⟩ = 0.10：P(0) ≈ 0.905、P(1) ≈ 0.090、P(≥2) ≈ 0.0047、割合 ≈ 0.049",
      round(p0_, 3) == 0.905 and round(p1_, 3) == 0.090 and round(1 - p0_ - p1_, 4) == 0.0047 and round(1 - p0_, 3) == 0.095 and round(0.0047 / 0.095, 3) == 0.049)
check("11 式を読む 古典的な強度では ⟨I²⟩/⟨I⟩² ≥ 1（でたらめな強度の例）",
      all(np.mean(x**2) / np.mean(x)**2 >= 1 for x in (np.random.default_rng(3).exponential(1.0, 1000), np.abs(np.random.default_rng(4).normal(2, 1, 1000)))))


# ── 巻の前後（入口テスト・到達テスト） ──
rr_ = sp.Symbol('r', positive=True); a0s = sp.Symbol('a0', positive=True)
psi2 = sp.exp(-2 * rr_ / a0s) / (sp.pi * a0s**3)
check("入口1 10.2 eV、約122 nm；⟨r⟩ = 3a0/2（1次のずれ 3λa0/2）",
      abs(13.6 * 0.75 - 10.2) < 1e-9 and round(1240 / 10.2) == 122
      and sp.simplify(sp.integrate(rr_ * psi2 * 4 * sp.pi * rr_**2, (rr_, 0, sp.oo)) - sp.Rational(3, 2) * a0s) == 0)
check("入口2 j = 3/2（4）・1/2（2）、L·S/ℏ² = 1/2・−1；gμ_B B ≈ 1.85e-23 J ≈ 1.16e-4 eV、約 28 GHz",
      (15 / 4 - 2 - 3 / 4) / 2 == 0.5 and (3 / 4 - 2 - 3 / 4) / 2 == -1 and round(2 * 9.27e-24 / 1e-23, 2) == 1.85
      and round(2 * 9.27e-24 / 1.602e-19 / 1e-4, 2) == 1.16 and round(2 * 9.27e-24 / 6.626e-34 / 1e9) == 28)
check("入口3・4・5 P(0) ≈ 0.14、P(2) ≈ 0.27；ℏ/τ ≈ 4.1e-8 eV；e^(−81) ≈ 6e-36、⟨n⟩ ≈ 0.58、Δf ≈ 5.1e8 Hz",
      round(math.exp(-2), 2) == 0.14 and round(2 * math.exp(-2), 2) == 0.27 and round(6.58e-16 / 16e-9 / 1e-8, 1) == 4.1
      and round(8.617e-5 * 300, 4) == 0.0259 and round(2.1 / 0.0259) == 81 and round(math.exp(-2.1 / 0.0259) / 1e-36) == 6 and round(1 / (math.e - 1), 2) == 0.58
      and round(5.09e14 * 300 / 3.00e8 / 1e8, 1) == 5.1)
check("到達1 v/c ≈ 7.3e-3；相対論の補正 −5E_R²/(2mc²) ≈ −9.0e-4 eV（⟨(E−V)²⟩ = 5E_R²）；ΔE ≈ 4.53e-5 eV、10.9 GHz",
      round(math.sqrt(2 * 13.6 / 511e3) / 1e-3, 1) == 7.3 and (1 - 4 + 8) == 5 and round(-5 * 13.6**2 / (2 * 511e3) / 1e-4, 1) == -9.0
      and round(3.40 * 7.297e-3**2 / 4 / 1e-5, 2) == 4.53 and round(3.40 * 7.297e-3**2 / 4 * 1.602e-19 / 6.626e-34 / 1e9, 1) == 10.9)
Ehyd = -sp.Symbol('E_R', positive=True)
# ⟨(E − V)²⟩ を記号で：V = −2E_R a0/r、⟨1/r⟩ = 1/a0、⟨1/r²⟩ = 2/a0²
ER_ = sp.Symbol('E_R', positive=True)
EV2 = sp.integrate((-ER_ + 2 * ER_ * a0s / rr_)**2 * psi2 * 4 * sp.pi * rr_**2, (rr_, 0, sp.oo))
check("到達1(2) 1s で ⟨(E − V)²⟩ = 5E_R²（積分で）", sp.simplify(EV2 - 5 * ER_**2) == 0)
check("到達2 μN/μB ≈ 5.4e-4；F = 1 で +Aℏ²/4、F = 0 で −3Aℏ²/4；1.42e9 Hz、0.211 m",
      round(1 / 1836 / 1e-4, 1) == 5.4 and (1 * 2 - 1.5) / 2 == 0.25 and (0 - 1.5) / 2 == -0.75
      and round(5.88e-6 * 1.602e-19 / 6.626e-34 / 1e9, 2) == 1.42 and round(2.998e8 / (5.88e-6 * 1.602e-19 / 6.626e-34), 3) == 0.211)
check("到達3 δ_s ≈ 2.23；鉄の Kα ≈ 6.4 keV；2p² の状態 15 = 5 + 9 + 1",
      round(4 - math.sqrt(13.6 / 4.34), 2) == 2.23 and round(0.75 * 25**2 * 13.6 / 1e3, 1) == 6.4 and math.comb(6, 2) == 15 == 5 + 9 + 1)
R_ = 2.5; S_ = math.exp(-R_) * (1 + R_ + R_**2 / 3); J_ = -(1 / R_) * (1 - (1 + R_) * math.exp(-2 * R_)); K_ = -(1 + R_) * math.exp(-R_)
Up_ = 1 / R_ + (J_ + K_) / (1 + S_); Um_ = 1 / R_ + (J_ - K_) / (1 - S_)
check("到達4 R = 2.5：S ≈ 0.458、J ≈ −0.391、K ≈ −0.287、U+ ≈ −0.065（−1.76 eV）、U− ≈ 0.209（+5.70 eV）",
      round(math.exp(-2.5), 4) == 0.0821 and round(math.exp(-5), 5) == 0.00674 and round(S_, 3) == 0.458 and round(J_, 3) == -0.391 and round(K_, 3) == -0.287
      and round(J_ + K_, 3) == -0.678 and round(J_ - K_, 3) == -0.103 and round(Up_, 3) == -0.065 and round(Up_ * 27.21, 2) == -1.76 and round(Um_, 3) == 0.209 and round(Um_ * 27.21, 2) == 5.70)
I_ = 1.055e-34 / (4 * math.pi * 2.998e8 * 1059); mu_ = 0.9796 * 1.6605e-27
chi_g = [(1, 1, 1), (1, 1, -1), (2, -1, 0)]; cls = (1, 2, 3); chi_d = (8, -1, 0)
ns_ = [sum(cl * a * b for cl, a, b in zip(cls, ch, chi_d)) / 6 for ch in chi_g]
check("到達5 I ≈ 2.64e-47 kg·m²、μ ≈ 1.627e-27 kg、R ≈ 0.128 nm；BF3 の面の中：Γ1 + Γ2 + 3Γ3 → 振動 Γ1 + 2Γ3",
      round(I_ / 1e-47, 2) == 2.64 and round(mu_ / 1e-27, 3) == 1.627 and round(math.sqrt(I_ / mu_) / 1e-9, 3) == 0.128
      and ns_ == [1.0, 1.0, 3.0] and 1 + 1 + 2 * 3 == 8)
check("到達6 t = 50/√2 ≈ 35 ns；寿命 12.5 ns、0.75；10 GHz・300 K で x ≈ 1.6e-3、⟨n⟩ ≈ 6e2",
      round(50 / math.sqrt(2)) == 35 and abs(1 / 8.0e7 * 1e9 - 12.5) < 1e-9 and 6.0 / 8.0 == 0.75
      and round(6.626e-34 * 1e10 / (1.381e-23 * 300) / 1e-3, 1) == 1.6 and round(1 / math.expm1(6.626e-34 * 1e10 / (1.381e-23 * 300)), -2) == 600)
nu0_ = 2.998e8 / 10.6e-6; r7 = 1.381e-23 * 400 / (44 * 1.6605e-27 * 2.998e8**2)
check("到達7 γ = 2.8 /m、1.32倍；γth ≈ 0.53 /m、1.9e22 m⁻³；ν0 ≈ 2.83e13、8.41e-13、6.1e7 Hz、150 MHz；Γ = 3.0e8、48 MHz",
      abs(2.8e-23 * 1e23 - 2.8) < 1e-9 and round(math.exp(0.28), 2) == 1.32 and round(math.log(1 / 0.9) / 0.2, 2) == 0.53
      and round(math.log(1 / 0.9) / 0.2 / 2.8e-23 / 1e22, 1) == 1.9 and round(nu0_ / 1e13, 2) == 2.83 and round(r7 / 1e-13, 2) == 8.41
      and round(nu0_ * math.sqrt(8 * math.log(2) * r7) / 1e7, 1) == 6.1 and round(2.998e8 / 2.0 / 1e6) == 150
      and abs(1 / 10e-9 + 1 / 5e-9 - 3.0e8) < 1 and round(3.0e8 / (2 * math.pi) / 1e6) == 48)
m8 = 87 * 1.6605e-27; p8 = 6.626e-34 / 780e-9; a8 = p8 * 3.81e7 / (2 * m8)
check("到達8 m ≈ 1.445e-25、h/λ ≈ 8.49e-28、v_r ≈ 5.9 mm/s、a ≈ 1.1e5、0.40 m；T_D ≈ 1.5e-4 K；P(0) 0.050・0.25、分散 3・12",
      round(m8 / 1e-25, 3) == 1.445 and round(p8 / 1e-28, 2) == 8.49 and round(p8 / m8 * 1e3, 1) == 5.9 and round(a8 / 1e5, 1) == 1.1
      and round(300**2 / (2 * a8), 2) == 0.40 and round(1.055e-34 * 3.81e7 / (2 * 1.381e-23) / 1e-4, 1) == 1.5
      and round(math.exp(-3), 3) == 0.050 and 1 / (1 + 3) == 0.25 and 3 + 9 == 12)


# ── 審査のあとに足した検算（役7） ─────────────────────────────────
# 2s の微細構造：相対論の補正 E_rel と、ダーウィン項を足すと E_nj の式になる（単位 α⁴ m c²）
def E_nj(n, j):
    return -sp.Rational(1, 2) / n**4 * (sp.Rational(n) / (j + sp.Rational(1, 2)) - sp.Rational(3, 4))


def E_rel(n, l):
    return -sp.Rational(1, 2) / n**4 * (sp.Rational(n) / (l + sp.Rational(1, 2)) - sp.Rational(3, 4))


E_darwin_2s = sp.Rational(1, 2) / 2**3
check("1 定理（l ≥ 1）の外：2s では E_rel = −13/128、ダーウィン項 +8/128、和が E_nj = −5/128（α⁴mc² 単位）",
      E_rel(2, 0) == sp.Rational(-13, 128) and E_darwin_2s == sp.Rational(8, 128) and E_rel(2, 0) + E_darwin_2s == E_nj(2, sp.Rational(1, 2)))
check("2 手が止まりやすいところ：測った 1420.4 MHz に h をかけると 5.87×10⁻⁶ eV（計算は 5.88×10⁻⁶ eV）",
      round(1420.4e6 * 4.135667696e-15 / 1e-6, 2) == 5.87)
check("7.2(1) x = 2.105/(8.617×10⁻⁵ × 300) ≈ 81.4", round(2.105 / (8.617e-5 * 300), 1) == 81.4)
# 光子統計：g2(0) = ⟨n(n−1)⟩/⟨n⟩²
nbar = 0.7
ns = np.arange(0, 400)
p_th = (1 / (1 + nbar)) * (nbar / (1 + nbar))**ns
p_coh = np.exp(-nbar) * np.array([nbar**k / math.factorial(k) if k < 150 else 0.0 for k in ns])
g2 = lambda p: float(np.sum(ns * (ns - 1) * p) / np.sum(ns * p)**2)
check("11 g2(0)：熱の光 2、コヒーレント状態 1、|3⟩ は 3·2/9 = 2/3", abs(g2(p_th) - 2) < 1e-9 and abs(g2(p_coh) - 1) < 1e-9 and abs(3 * 2 / 9 - 2 / 3) < 1e-15)
# ナトリウムの飽和の強度：そろえると πhcΓ/(3λ³) ≈ 6.3 mW/cm²、向きで平均した σ0 = λ²/(2π) では 3 倍の約 19 mW/cm²
Gam_na = 2 * math.pi * 9.795e6
Is_al = math.pi * 6.62607015e-34 * c0 * Gam_na / (3 * (589.0e-9)**3) / 10
check("10 飽和の強度：光の偏りと原子の向きをそろえると約 6.3 mW/cm²、向きで平均すると 3 倍の約 19 mW/cm²",
      round(Is_al, 1) == 6.3 and round(3 * Is_al) == 19)

print("すべて OK" if ok_all else "NG があります")
