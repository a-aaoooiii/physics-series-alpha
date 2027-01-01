#!/usr/bin/env python3
"""第60巻「プラズマ物理」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v60/checks/check_v60.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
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


e = 1.602e-19; me = 9.109e-31; mp = 1.673e-27; eps0 = 8.854e-12; mu0 = 4 * math.pi * 1e-7
kB = 1.381e-23; c0 = 2.998e8

# ---- 第1節 ----
r_, lam_, Q_ = sp.symbols('r lambda_D Q', positive=True)
phi1 = Q_ / (4 * sp.pi * r_) * sp.exp(-r_ / lam_)          # ε0 = 1 とおいた
check("1 ステップ3 φ = Q e^(−r/λ)/(4πε0 r) が (1/r²)(r²φ')' = φ/λ² を満たす（u = rφ の書きかえも）",
      sp.simplify(sp.diff(r_**2 * sp.diff(phi1, r_), r_) / r_**2 - phi1 / lam_**2) == 0
      and sp.simplify(sp.diff(r_ * phi1, r_, 2) / r_ - (sp.diff(phi1, r_, 2) + 2 * sp.diff(phi1, r_) / r_)) == 0)
check("1 ステップ4 雲の電荷 ∫(−φ/λ²)4πr²dr = −Q（∫ r e^(−r/λ) dr = λ²）",
      sp.simplify(sp.integrate(-phi1 / lam_**2 * 4 * sp.pi * r_**2, (r_, 0, sp.oo)) + Q_) == 0)
coef = math.sqrt(eps0 * kB / e**2)
check("1 ステップ5 √(ε0 k_B/e²) ≈ 69、1 eV ≈ 1.16e4 K", round(coef) == 69 and round(e / kB / 1e4, 2) == 1.16)
lamD = lambda n, T: coef * math.sqrt(T / n)
check("1 例題 電離層 λ_D ≈ 2.2e-3 m、核融合 ≈ 6.9e-5 m",
      round(lamD(1e12, 1000) * 1e3, 1) == 2.2 and round(lamD(1e20, 1e8) * 1e5, 1) == 6.9)
check("1 手が止まりやすいところ e²/(4πε0 k_B T)（1000 K）≈ 1.7e-8 m、λ_D の約 1e-5 倍",
      round(e**2 / (4 * math.pi * eps0 * kB * 1000) * 1e8, 1) == 1.7 and 0.5e-5 < e**2 / (4 * math.pi * eps0 * kB * 1000) / lamD(1e12, 1000) < 1.5e-5)
ND = lambda n, T: 4 / 3 * math.pi * n * lamD(n, T)**3
check("1 ステップ6 (e²/(4πε0 a))/(k_B T) = a²/(4πλ²) ≈ 0.21 N_D^(−2/3)（電離層で一致）",
      round((4 * math.pi)**(-1 / 3) * 3**(-2 / 3), 2) == 0.21
      and rel(e**2 / (4 * math.pi * eps0 * 1e-4) / (kB * 1000), 0.2068 * ND(1e12, 1000)**(-2 / 3), 1e-3))
check("1 図1.2 N_D = 1 の線 log n = 12.28 + 3 log T、太陽の中心（6e31、1.6e7 K）で N_D ≈ 10、λ_D = 1 m の線 log n = 3.68 + log T",
      round(2 * math.log10(4 / 3 * math.pi * coef**3), 2) == 12.28 and round(ND(6e31, 1.6e7)) in (10, 11)
      and round(math.log10(coef**2), 2) == 3.68)
check("1 確認問題1.1(2) T_i = T_e で λ_D は 1/√2 ≈ 0.71 倍", round(1 / math.sqrt(2), 2) == 0.71)
Qin = Q_ * (1 + r_ / lam_) * sp.exp(-r_ / lam_)
check("1 確認問題1.2 Q_内 = Q(1+r/λ)e^(−r/λ)、λ で 0.74、3λ で 0.20、Q_内/(4πε0r²) = −φ'",
      sp.simplify(Q_ + sp.integrate(-phi1.subs(r_, sp.Symbol('s', positive=True)) / lam_**2 * 4 * sp.pi * sp.Symbol('s', positive=True)**2, (sp.Symbol('s', positive=True), 0, r_)) - Qin) == 0
      and round(2 * math.exp(-1), 2) == 0.74 and round(4 * math.exp(-3), 2) == 0.20
      and sp.simplify(Qin / (4 * sp.pi * r_**2) + sp.diff(phi1, r_)) == 0)
check("1 確認問題1.3 2.0 eV ≈ 2.3e4 K、λ_D ≈ 3.3e-5 m、比 ≈ 7.6e2、N_D ≈ 1.5e4、(3) (1/760)² ≈ 1.7e-6",
      round(2 * e / kB, -3) == 23000 and round(lamD(1e17, 2.3e4) * 1e5, 1) == 3.3 and round(0.025 / 3.3e-5, -1) == 760
      and round(4 / 3 * math.pi * 1e17 * (3.3e-5)**3, -3) == 15000 and round((1 / 7.6e2)**2 * 1e6, 1) == 1.7)

# ---- 第2節 ----
cw = math.sqrt(e**2 / (eps0 * me))
xi_s = sp.symbols('xi', positive=True)
E_s = 2 * (sp.Symbol('e', positive=True) * sp.Symbol('n_0', positive=True) * xi_s) / (2 * sp.Symbol('epsilon_0', positive=True))
check("2 ステップ2 E = 2 × e n0 ξ/(2ε0) = e n0 ξ/ε0、m ξ'' = −eE から ω² = n0 e²/(ε0 m)",
      sp.simplify(sp.Symbol('e', positive=True) * E_s / (sp.Symbol('m', positive=True) * xi_s)
                  - sp.Symbol('n_0', positive=True) * sp.Symbol('e', positive=True)**2 / (sp.Symbol('epsilon_0', positive=True) * sp.Symbol('m', positive=True))) == 0)
check("2 ステップ4 √(e²/(ε0 m_e)) ≈ 56.4、f_p ≈ 8.98√n Hz、電離層 ≈ 9 MHz、核融合 ≈ 90 GHz",
      round(cw, 1) == 56.4 and round(cw / (2 * math.pi), 2) == 8.98 and round(8.98e6 / 1e6) == 9 and round(8.98 * 1e10 / 1e9) == 90)
check("2 式を読む √(m_e/m_p) ≈ 1/43", round(1 / math.sqrt(me / mp)) == 43)
check("2 例題 ω_p ≈ 5.6e7 s⁻¹、√(k_BT/m_e)（1000 K）≈ 1.23e5 m/s、λ_D = 2.2e-3 m",
      round(cw * 1e6 / 1e7, 1) == 5.6 and round(math.sqrt(kB * 1000 / me) / 1e5, 2) == 1.23 and round(math.sqrt(kB * 1000 / me) / (cw * 1e6) * 1e3, 1) == 2.2)
lD, wp_, vt_ = sp.symbols('lambda_D omega_p v_t', positive=True)
n0s, es, eps0s, ms, kTs = sp.symbols('n_0 e epsilon_0 m kT', positive=True)
check("2 ステップ5 λ_D ω_p = √(k_BT/m)",
      sp.simplify(sp.sqrt(eps0s * kTs / (n0s * es**2)) * sp.sqrt(n0s * es**2 / (eps0s * ms)) - sp.sqrt(kTs / ms)) == 0)
xs_, ts_, kk, ww, gg = sp.symbols('x t k omega gamma')
n1 = sp.exp(sp.I * (kk * xs_ - ww * ts_))
lhs = sp.diff(n1, ts_, 2); rhs = -wp_**2 * n1 + gg * vt_**2 * sp.diff(n1, xs_, 2)
check("2 ステップ6 n1 ∝ e^(i(kx−ωt)) で ω² = ω_p² + γ (k_BT/m) k²",
      sp.simplify((lhs - rhs).subs(ww, sp.sqrt(wp_**2 + gg * vt_**2 * kk**2))) == 0)
tt_ = sp.symbols('t', real=True); w_ = sp.symbols('omega', positive=True)
avg_s2 = sp.integrate(sp.sin(w_ * tt_)**2, (tt_, 0, 2 * sp.pi / w_)) * w_ / (2 * sp.pi)
avg_c2 = sp.integrate(sp.cos(w_ * tt_)**2, (tt_, 0, 2 * sp.pi / w_)) * w_ / (2 * sp.pi)
check("2 確認問題2.1 sin²・cos² の1周期の平均はどちらも 1/2（平均は (1/4) n m ω_p² ξ0² ずつ）",
      sp.simplify(avg_s2 - sp.Rational(1, 2)) == 0 and sp.simplify(avg_c2 - sp.Rational(1, 2)) == 0)
check("2 確認問題2.2 蛍光灯 ≈ 2.8 GHz、核融合 電子 ≈ 90 GHz・陽子 ≈ 2.1 GHz（√(m_e/m_p) ≈ 0.0233）",
      round(8.98 * math.sqrt(1e17) / 1e9, 1) == 2.8 and round(math.sqrt(me / mp), 4) == 0.0233 and round(8.98e10 * math.sqrt(me / mp) / 1e9, 1) == 2.1)
check("2 確認問題2.3 ω/ω_p ≈ 1.015・1.13、群速度 ≈ 0.30・0.80 倍",
      round(math.sqrt(1.03), 3) == 1.015 and round(math.sqrt(1.27), 2) == 1.13 and round(0.3 / math.sqrt(1.03), 2) == 0.30 and round(0.9 / math.sqrt(1.27), 2) == 0.80)

n1f = sp.Function('n1')(sp.Symbol('x'), sp.Symbol('t')); xs2, ts2 = sp.symbols('x t')
n0s, es, eps0s, mps = sp.symbols('n_0 e epsilon_0 m_p', positive=True)
# 連続の式 ∂n1/∂t = −n0 ∂v1/∂x、運動方程式 m_p ∂v1/∂t = e E1、ガウスの法則 ∂E1/∂x = e n1/ε0 をつなぐ
rhs22 = -n0s * (es / mps) * (es * n1f / eps0s)
check("2 確認問題2.2(2) 陽子だけが動くとき ∂²n1/∂t² = −(n0 e²/(ε0 m_p)) n1（電子の式の m_e を m_p に）",
      sp.simplify(rhs22 + n0s * es**2 / (eps0s * mps) * n1f) == 0)

# ---- 第3節 ----
w_, wp3, c_, k_ = sp.symbols('omega omega_p c k', positive=True)
eps_r = 1 + wp3**2 / (0 - w_**2 - sp.I * 0 * w_)
check("3 ステップ1 ω0 = 0、γ = 0 で ε_r = 1 − ω_p²/ω²", sp.simplify(eps_r - (1 - wp3**2 / w_**2)) == 0)
wk = sp.sqrt(wp3**2 + c_**2 * k_**2)
vp = wk / k_; vg = sp.diff(wk, k_)
check("3 ステップ2・3 c²k² = ε_r ω²、v_p v_g = c²、v_g = c√(1 − ω_p²/ω²)",
      sp.simplify(c_**2 * k_**2 - (1 - wp3**2 / wk**2) * wk**2) == 0 and sp.simplify(vp * vg - c_**2) == 0
      and sp.simplify(vg - c_ * sp.sqrt(1 - wp3**2 / wk**2)) == 0)
nn = sp.sqrt(1 - wp3**2 / w_**2)
check("3 ステップ3 n_g = n + ω dn/dω = 1/n", sp.simplify(nn + w_ * sp.diff(nn, w_) - 1 / nn) == 0)
dl = sp.symbols('delta', positive=True); zz, tt3 = sp.symbols('z t', real=True); E0 = sp.symbols('E_0', positive=True)
Ex = E0 * sp.exp(-zz / dl) * sp.cos(w_ * tt3)
By = E0 / (w_ * dl) * sp.exp(-zz / dl) * sp.sin(w_ * tt3)      # B_y = (i/(ωδ)) E_x の実部
check("3 ステップ4 B_y = (i/(ωδ))E_x はファラデーの法則を満たし、⟨E_x B_y⟩ = 0",
      sp.simplify(sp.diff(Ex, zz) + sp.diff(By, tt3)) == 0
      and sp.simplify(sp.integrate(Ex * By, (tt3, 0, 2 * sp.pi / w_))) == 0)
check("3 ステップ5 n_c = ε0 m (2π)² f²/e² ≈ 1.24e-2 f²、10 MHz で 1.2e12、100 MHz で 1.2e14",
      round(eps0 * me * (2 * math.pi)**2 / e**2, 4) == 0.0124 and round(0.0124 * 1e14 / 1e12, 1) == 1.2 and round(0.0124 * 1e16 / 1e14, 1) == 1.2)
Kp = e**2 / (8 * math.pi**2 * eps0 * me * c0)
check("3 ステップ6 e²/(8π²ε0 m c) ≈ 1.34e-7、星間ガス（3e4 m⁻³）の f_p ≈ 1.6 kHz",
      round(Kp * 1e7, 2) == 1.34 and round(8.98 * math.sqrt(3e4) / 1e3, 1) == 1.6)
check("3 例題（表示の係数 1.34e-7 で）400 MHz で 1.256 s、800 MHz で 0.314 s、差 ≈ 0.94 s、距離 5e19 m（約5000光年）",
      round(1.34e-7 * 1.5e24 / 4e8**2, 3) == 1.256 and round(1.34e-7 * 1.5e24 / 8e8**2, 3) == 0.314
      and round(1.34e-7 * 1.5e24 * (1 / 4e8**2 - 1 / 8e8**2), 2) == 0.94 and round(1.5e24 / 3e4 / 9.461e15, -3) == 5000)
wq, wpq, mr = sp.symbols('omega omega_p r', positive=True)
check("3 確認問題3.1(1) イオンの分は電子の m_e/m_p 倍：ε_r = 1 − (ω_p²/ω²)(1 + m_e/m_p)、m_e/m_p ≈ 5.4e-4",
      sp.simplify((1 - wpq**2 / wq**2 - wpq**2 / wq**2 * mr) - (1 - wpq**2 / wq**2 * (1 + mr))) == 0 and round(me / mp * 1e4, 1) == 5.4)
check("3 確認問題3.1(2) v_p ≈ 1.15c、v_g ≈ 0.87c", round(1 / math.sqrt(0.75), 2) == 1.15 and round(math.sqrt(0.75), 2) == 0.87)
fp32 = 8.98 * math.sqrt(1e18)
check("3 確認問題3.2 f_p ≈ 9.0 GHz、δ ≈ 5.5e-3 m、n_c ≈ 7.4e16 m⁻³",
      round(fp32 / 1e9, 1) == 9.0 and round(3.00e8 / (2 * math.pi * math.sqrt(fp32**2 - 2.45e9**2)) * 1e3, 1) == 5.5
      and round(0.0124 * 2.45e9**2 / 1e16, 1) == 7.4)
N33 = 0.50 / (1.34e-7 * (1 / 6e8**2 - 1 / 1.2e9**2))
check("3 確認問題3.3 1/f1² − 1/f2² ≈ 2.08e-18、∫n dl ≈ 1.8e24 m⁻²、距離 ≈ 6.0e19 m（約6300光年）",
      round((1 / 6e8**2 - 1 / 1.2e9**2) * 1e18, 2) == 2.08 and round(N33 / 1e24, 1) == 1.8
      and round(1.8e24 / 3.0e4 / 1e19, 1) == 6.0 and round(6.0e19 / 9.46e15, -2) == 6300)

# ---- 第4節 ----
check("4 ステップ1 1 T、1 keV の半径：陽子 ≈ 4.6 mm、電子 ≈ 0.11 mm",
      round(mp * math.sqrt(2 * 1e3 * e / mp) / e * 1e3, 1) == 4.6 and round(me * math.sqrt(2 * 1e3 * e / me) / e * 1e3, 2) == 0.11)
Ev = sp.Matrix([0, sp.Symbol('E', positive=True), 0]); Bv = sp.Matrix([0, 0, sp.Symbol('B', positive=True)])
vE = Ev.cross(Bv) / Bv.dot(Bv)
check("4 ステップ2 v_E = E×B/B² で E + v_E×B = 0（E ⊥ B）", sp.simplify(Ev + vE.cross(Bv)) == sp.zeros(3, 1))
check("4 例題 v_E = 1.0e4 m/s、半径 陽子 ≈ 1.0 mm、電子 ≈ 5.7e-7 m",
      abs(1.0e3 / 0.10 - 1.0e4) < 1e-9 and round(mp * 1e4 / (e * 0.10) * 1e3, 1) == 1.0 and round(me * 1e4 / (e * 0.10) * 1e7, 1) == 5.7)
q_, m_, B_, v_, W_ = sp.symbols('q m B v W', positive=True)
mu_ = (q_ * (q_ * B_ / m_) / (2 * sp.pi)) * sp.pi * (m_ * v_ / (q_ * B_))**2
check("4 ステップ4 μ = I π r² = m v⊥²/(2B)", sp.simplify(mu_ - m_ * v_**2 / (2 * B_)) == 0)
Bd = sp.symbols('Bdot')
r2 = 2 * m_ * W_ / (q_**2 * B_**2)
dW = q_ * sp.pi * r2 * Bd / (2 * sp.pi * m_ / (q_ * B_))
check("4 ステップ5 dW⊥/dt = |q|πr²Ḃ/(2πm/(|q|B)) = (W⊥/B)Ḃ", sp.simplify(dW - W_ / B_ * Bd) == 0)
rr4, dz, Bp = sp.symbols('r Delta_z Bprime')
Br = sp.solve(sp.Eq(sp.Symbol('B_r') * 2 * sp.pi * rr4 * dz + Bp * dz * sp.pi * rr4**2, 0), sp.Symbol('B_r'))[0]
check("4 ステップ6 B_r = −(r/2) dB/dz、F_z = −(|q| v⊥ r/2) dB/dz = −μ dB/dz（|q|Br = m v⊥）",
      sp.simplify(Br + rr4 / 2 * Bp) == 0
      and sp.simplify((q_ * v_ * (m_ * v_ / (q_ * B_)) / 2) - m_ * v_**2 / (2 * B_)) == 0)
check("4 ステップ7 ミラー比4で θ < 30°、逃げる割合 1 − cos30° ≈ 13％",
      round(math.degrees(math.asin(1 / 2))) == 30 and round((1 - math.cos(math.radians(30))) * 100) == 13)
tt4, w4, vE4 = sp.symbols('t omega v_E', positive=True)
x4 = vE4 * (tt4 - sp.sin(w4 * tt4) / w4); y4 = vE4 / w4 * (1 - sp.cos(w4 * tt4))
# m x'' = q y' B、m y'' = q (E − x' B)、qB = mω、E = B v_E → x'' = ω y'、y'' = ω (v_E − x')
check("4 確認問題4.1(1) 道すじが運動方程式を満たす",
      sp.simplify(sp.diff(x4, tt4, 2) - w4 * sp.diff(y4, tt4)) == 0 and sp.simplify(sp.diff(y4, tt4, 2) - w4 * (vE4 - sp.diff(x4, tt4))) == 0)
check("4 確認問題4.1(2) 1回で進む距離：陽子 ≈ 6.6e-3 m（例題の丸める前の半径 1.044 mm の 2π 倍）",
      round(2 * math.pi * mp * 1e4 / (e * 0.10) * 1e3, 1) == 6.6 and round(mp * 1e4 / (e * 0.10) * 1e3, 3) == 1.044)
check("4 確認問題4.1(2) 電子 ≈ 3.6e-6 m", round(2 * math.pi * me * 1e4 / (e * 0.10) * 1e6, 1) == 3.6)
check("4 確認問題4.2 重力のドリフト：陽子 ≈ 3.4e-3 m/s、電子 ≈ 1.9e-6 m/s、向き (−e_z)×e_y = e_x（東）",
      round(mp * 9.8 / (e * 3.0e-5) * 1e3, 1) == 3.4 and round(me * 9.8 / (e * 3.0e-5) * 1e6, 1) == 1.9
      and sp.Matrix([0, 0, -1]).cross(sp.Matrix([0, 1, 0])) == sp.Matrix([1, 0, 0]))
check("4 確認問題4.3(1)(3) 45° で B = 1.0 T（< 2.5 T）、逃げる割合 1 − √0.80 ≈ 0.11",
      abs(0.50 / math.sin(math.radians(45))**2 - 1.0) < 1e-9 and round(1 - math.sqrt(0.80), 2) == 0.11)
t43 = sp.Symbol('t'); W43 = sp.Function('W')(t43); B43 = sp.Function('B')(t43)
dW43 = (W43 / B43) * sp.diff(B43, t43)   # エネルギーの保存と m dv∥/dt = −μ dB/dz から dW⊥/dt = μ dB/dt（μ = W⊥/B）
check("4 確認問題4.3(2) dW⊥/dt = μ dB/dt なら d(W⊥/B)/dt = 0",
      sp.simplify(sp.diff(W43 / B43, t43).subs(sp.diff(W43, t43), dW43)) == 0)

# ---- 第5節 ----
X, Y, Z, T5 = sp.symbols('x y z t', real=True)
Bx, By, Bz = [sp.Function(nm)(X, Y, Z) for nm in ('B_x', 'B_y', 'B_z')]
Bv5 = sp.Matrix([Bx, By, Bz])
def curl(F): return sp.Matrix([sp.diff(F[2], Y) - sp.diff(F[1], Z), sp.diff(F[0], Z) - sp.diff(F[2], X), sp.diff(F[1], X) - sp.diff(F[0], Y)])
def grad(f): return sp.Matrix([sp.diff(f, X), sp.diff(f, Y), sp.diff(f, Z)])
def lap(F): return sp.Matrix([sum(sp.diff(F[i], v, 2) for v in (X, Y, Z)) for i in range(3)])
divB = sp.diff(Bx, X) + sp.diff(By, Y) + sp.diff(Bz, Z)
check("5 ステップ3 ∇×(∇×B) = ∇(∇·B) − ∇²B", sp.simplify(curl(curl(Bv5)) - (grad(divB) - lap(Bv5))) == sp.zeros(3, 1))
BdotgradB = sp.Matrix([sum(Bv5[j] * sp.diff(Bv5[i], v) for j, v in enumerate((X, Y, Z))) for i in range(3)])
check("5 ステップ4 (∇×B)×B = −∇(B²/2) + (B·∇)B",
      sp.simplify(curl(Bv5).cross(Bv5) - (-grad(Bv5.dot(Bv5) / 2) + BdotgradB)) == sp.zeros(3, 1))
mu0s, rho0s, B0s, Vs, ks = sp.symbols('mu_0 rho_0 B_0 V k', positive=True)
vA_s = B0s / sp.sqrt(mu0s * rho0s); ws = vA_s * ks
vx5 = Vs * sp.cos(ks * Z - ws * T5); bx5 = -B0s / vA_s * vx5
check("5 ステップ6・確認問題5.3(2) v_x = V cos(kz−ωt)、b_x = −(B0/v_A)v_x が ρ0 ∂v/∂t = (B0/μ0)∂b/∂z と ∂b/∂t = B0 ∂v/∂z を満たす",
      sp.simplify(rho0s * sp.diff(vx5, T5) - B0s / mu0s * sp.diff(bx5, Z)) == 0 and sp.simplify(sp.diff(bx5, T5) - B0s * sp.diff(vx5, Z)) == 0)
vvec = sp.Matrix([sp.Function('v_x')(Z, T5), 0, 0]); B0vec = sp.Matrix([0, 0, B0s])
check("5 ステップ6 ∇×(v_x e_x × B0 e_z) = B0 ∂v_x/∂z e_x、J×B0 の x 成分 = (B0/μ0)∂b_x/∂z",
      sp.simplify(curl(vvec.cross(B0vec)) - sp.Matrix([B0s * sp.diff(vvec[0], Z), 0, 0])) == sp.zeros(3, 1)
      and sp.simplify((curl(sp.Matrix([sp.Function('b_x')(Z, T5), 0, 0])) / mu0s).cross(B0vec)[0] - B0s / mu0s * sp.diff(sp.Function('b_x')(Z, T5), Z)) == 0)
xi5 = -Vs / ws * sp.sin(ks * Z - ws * T5)
check("5 確認問題5.3(3) ∂ξ/∂t = v_x、∂ξ/∂z = b_x/B0", sp.simplify(sp.diff(xi5, T5) - vx5) == 0 and sp.simplify(sp.diff(xi5, Z) - bx5 / B0s) == 0)
vA = lambda B, n, m=mp: B / math.sqrt(mu0 * n * m)
check("5 例題 コロナ v_A ≈ 6.9e5 m/s、1e8 m を約 145 s", round(vA(1e-3, 1e15) / 1e5, 1) == 6.9 and round(1e8 / vA(1e-3, 1e15)) == 145)
check("5 確認問題5.1 1 T で 4.0e5 Pa（約4気圧）、p ≈ 2.8e5 Pa、5 T で 9.9e6 Pa、β ≈ 0.028",
      round(1 / (2 * mu0) / 1e5, 1) == 4.0 and round(2 * 1e20 * kB * 1e8 / 1e5, 1) == 2.8 and round(25 / (2 * mu0) / 1e6, 1) == 9.9
      and round(2.8e5 / 9.9e6, 3) == 0.028)
check("5 確認問題5.2(2) R_m：液体ナトリウム ≈ 13、コロナ ≈ 1.3e11", round(mu0 * 1e7) == 13 and round(mu0 * 1e6 * 1e7 * 1e4 / 1e11, 1) == 1.3)
check("5 確認問題5.3(1) 太陽風 ρ ≈ 8.4e-21、v_A ≈ 4.9e4 m/s", round(5e6 * mp * 1e21, 1) == 8.4 and round(vA(5e-9, 5e6) / 1e4, 1) == 4.9)

xs5, ts5, mus5, sgs5 = sp.symbols('x t mu_0 sigma', positive=True)
By5 = sp.Function('B_y')(xs5, ts5)
Ez5 = sp.diff(By5, xs5) / (mus5 * sgs5)     # J_z = (1/μ0)∂B_y/∂x、E_z = J_z/σ
check("5 確認問題5.2(3) v = 0、B = B_y(x,t)e_y：∂B_y/∂t = ∂E_z/∂x = (1/(μ0σ))∂²B_y/∂x²（拡散方程式）",
      sp.simplify(sp.diff(Ez5, xs5) - sp.diff(By5, xs5, 2) / (mus5 * sgs5)) == 0)

# ---- 第6節 ----
vx_, vy_, vz_, qq, mm6 = sp.symbols('v_x v_y v_z q m', real=True)
Bx6, By6, Bz6, Ex6 = sp.symbols('B_x B_y B_z E_x', real=True)
a6 = qq / mm6 * (sp.Matrix([Ex6, 0, 0]) + sp.Matrix([vx_, vy_, vz_]).cross(sp.Matrix([Bx6, By6, Bz6])))
check("6 ステップ3 ∇_v·a = 0（ローレンツ力）", sp.simplify(sp.diff(a6[0], vx_) + sp.diff(a6[1], vy_) + sp.diff(a6[2], vz_)) == 0)
x6, v6, kT6, n06 = sp.symbols('x v kT n_0', positive=True)
phi6 = sp.Function('phi')(x6)
f6 = n06 * sp.sqrt(mm6 / (2 * sp.pi * kT6)) * sp.exp(-(mm6 * v6**2 / 2 + qq * phi6) / kT6)
check("6 ステップ5・確認問題6.1 f = n0 F_M e^(−qφ/kT) が定常なブラソフ方程式を満たし、積分すると n0 e^(−qφ/kT)",
      sp.simplify(v6 * sp.diff(f6, x6) - qq / mm6 * sp.diff(phi6, x6) * sp.diff(f6, v6)) == 0
      and sp.simplify(sp.integrate(f6.subs({mm6: 1, kT6: 1}), (v6, -sp.oo, sp.oo)) - n06 * sp.exp(-qq * phi6)) == 0)
uu6 = sp.symbols('u', positive=True); vv = sp.symbols('v', real=True)
ser = sp.series(1 / (vv - uu6)**2, vv, 0, 3).removeO()
check("6 ステップ8 1/(v−u)² ≈ (1/u²)(1 + 2v/u + 3v²/u²)", sp.simplify(ser - (1 / uu6**2) * (1 + 2 * vv / uu6 + 3 * vv**2 / uu6**2)) == 0)
w6, k6, wp6, vt6 = sp.symbols('omega k omega_p v_t', positive=True)
lhs6 = wp6**2 / w6**2 * (1 + 3 * k6**2 * vt6**2 / w6**2)
check("6 ステップ8 ω² = ω_p² + 3k²v_t² で 1 − (ω_p²/ω²)(1 + 3k²v_t²/ω²) は k⁴ の次数の小ささ",
      sp.limit(sp.simplify((1 - lhs6.subs(w6, sp.sqrt(wp6**2 + 3 * k6**2 * vt6**2))) / k6**2), k6, 0) == 0)
F0 = sp.exp(-vv**2 / 2) / sp.sqrt(2 * sp.pi)
check("6 ステップ8 マクスウェル分布の ⟨v⟩ = 0、⟨v²⟩ = 1（v_t の単位）",
      sp.integrate(vv * F0, (vv, -sp.oo, sp.oo)) == 0 and sp.simplify(sp.integrate(vv**2 * F0, (vv, -sp.oo, sp.oo)) - 1) == 0)
fs6 = sp.Function('f')(vv)
check("6 確認問題6.2(3) v² = (v−u)² + 2u(v−u) + u² から ∫v²f = n u² + p/m（∫(v−u)f = 0）", sp.expand((vv - uu6)**2 + 2 * uu6 * (vv - uu6) + uu6**2 - vv**2) == 0)
xx6 = sp.symbols('x')
roots = sp.solve((xx6 - sp.Rational(1, 2))**2 - (xx6 + sp.Rational(1, 2)), xx6)
check("6 確認問題6.3 (x−1/2)² = x + 1/2 → x = 1 ± √5/2、負の根 ≈ −0.118、成長率 ≈ 0.34 ω_p",
      set(sp.simplify(r) for r in roots) == {1 - sp.sqrt(5) / 2, 1 + sp.sqrt(5) / 2}
      and round(float(1 - sp.sqrt(5) / 2), 3) == -0.118 and round(math.sqrt(-float(1 - sp.sqrt(5) / 2)), 2) == 0.34)
w63, a63 = sp.symbols('omega a', positive=True)
check("6 確認問題6.3(2) 通分：(1/2)[1/(ω−a)² + 1/(ω+a)²] = (ω² + a²)/(ω² − a²)²",
      sp.simplify(sp.Rational(1, 2) * (1 / (w63 - a63)**2 + 1 / (w63 + a63)**2) - (w63**2 + a63**2) / (w63**2 - a63**2)**2) == 0)

bb6, mm6, aa6, kk6, ww6, wp6 = sp.symbols('b m a k omega omega_p', positive=True)
vx6, vy6, vz6, vv6 = sp.symbols('v_x v_y v_z v', real=True)
div6 = sum(sp.diff(-(bb6 / mm6) * q, q) for q in (vx6, vy6, vz6))
avg6 = sp.integrate(vv6**2 / (2 * aa6), (vv6, -aa6, aa6))
check("6 確認問題6.4 a = −(b/m)v で ∇_v·a = −3b/m、一様な分布で ⟨v²⟩ = a²/3、ω² ≈ ω_p² + 3k²⟨v²⟩",
      sp.simplify(div6 + 3 * bb6 / mm6) == 0 and sp.simplify(avg6 - aa6**2 / 3) == 0
      and sp.simplify((wp6**2 + kk6**2 * aa6**2) - (wp6**2 + 3 * kk6**2 * avg6)) == 0)

# ---- 第7節 ----
th7, eps7s = sp.symbols('theta epsilon', positive=True)
gfun = sp.Function('g')
uu7 = sp.symbols('u', real=True)
semi = sp.integrate(sp.I, (th7, sp.pi, 2 * sp.pi))   # g(u) (iεe^{iθ})/(εe^{iθ}) = i g(u)
check("7 ステップ3 下をまわる半円の寄与 = iπ × 留数（θ: π → 2π）", sp.simplify(semi - sp.I * sp.pi) == 0)
w7, k7, wp7 = sp.symbols('omega k omega_p', positive=True)
Dr = 1 - wp7**2 / w7**2
check("7 ステップ4 ∂D_r/∂ω = 2ω_p²/ω³ → ω = ω_p で 2/ω_p、γ = −D_i/(∂D_r/∂ω) = (πω_p³/(2k²))F0'",
      sp.simplify(sp.diff(Dr, w7).subs(w7, wp7) - 2 / wp7) == 0
      and sp.simplify(-(-sp.pi * wp7**2 / k7**2 * sp.Symbol('Fp')) / (2 / wp7) - sp.pi * wp7**3 / (2 * k7**2) * sp.Symbol('Fp')) == 0)
vt7 = sp.symbols('v_t', positive=True)
F07 = sp.exp(-uu7**2 / (2 * vt7**2)) / (sp.sqrt(2 * sp.pi) * vt7)
gam = sp.pi * wp7**3 / (2 * k7**2) * sp.diff(F07, uu7)
check("7 ステップ5 マクスウェル分布で γ = −√(π/8) ω_p/(kλ_D)³ e^(−u²/(2v_t²))（u = ω_p/k、λ_D = v_t/ω_p）",
      sp.simplify(gam.subs(uu7, wp7 / k7) + sp.sqrt(sp.pi / 8) * wp7 / (k7 * vt7 / wp7)**3 * sp.exp(-(wp7 / k7)**2 / (2 * vt7**2))) == 0)
check("7 ステップ5 u² = (ω_p² + 3k²v_t²)/k² で u²/(2v_t²) = 1/(2k²λ_D²) + 3/2",
      sp.simplify((wp7**2 + 3 * k7**2 * vt7**2) / k7**2 / (2 * vt7**2) - (1 / (2 * k7**2 * (vt7 / wp7)**2) + sp.Rational(3, 2))) == 0)
gL = lambda k: math.sqrt(math.pi / 8) / k**3 * math.exp(-1 / (2 * k * k) - 1.5)
check("7 例題 kλ_D = 0.30：ω_r ≈ 1.13 ω_p、|γ| ≈ 0.020 ω_p、約9回。0.40：|γ| ≈ 0.096 ω_p、約2回",
      round(math.sqrt(1.27), 2) == 1.13 and round(gL(0.3), 3) == 0.020 and round(math.sqrt(1.27) / (2 * math.pi * gL(0.3))) == 9
      and round(gL(0.4), 3) == 0.096 and round(math.sqrt(1.48) / (2 * math.pi * gL(0.4))) == 2)
check("7 図7.2 0.2 → 0.4 で千倍以上（6.5e-5 → 0.096）、波長 2π/k = 15.7 λ_D（十数倍）",
      gL(0.4) / gL(0.2) > 1000 and round(gL(0.2) * 1e5, 1) == 6.5 and round(2 * math.pi / 0.4, 1) == 15.7)
check("7 確認問題7.1 ω_r ≈ 1.22 ω_p、9.79 e^(−4.63) ≈ 0.096、約2.0回、0.20 で ≈ 6.5e-5（約 1/1500）",
      round(math.sqrt(1.48), 2) == 1.22 and round(math.sqrt(math.pi / 8) / 0.064, 2) == 9.79 and round(9.79 * math.exp(-4.625), 3) == 0.096
      and round(1.22 / (2 * math.pi * 0.096), 1) == 2.0 and round(gL(0.4) / gL(0.2), -2) == 1500)
aa7, ee7 = sp.symbols('a epsilon', positive=True)
check("7 確認問題7.2 主値 ∫_{u−a}^{u+a} dv/(v−u) = 0（ln ε − ln a + ln a − ln ε）", sp.simplify((sp.log(ee7) - sp.log(aa7)) + (sp.log(aa7) - sp.log(ee7))) == 0)
M = lambda v, v0, s: math.exp(-(v - v0)**2 / (2 * s * s)) / (math.sqrt(2 * math.pi) * s)
dMv = lambda v, v0, s: -(v - v0) / s**2 * M(v, v0, s)
check("7 確認問題7.3 F0'(3.5) = −2.7e-3 + 9.7e-2 ≈ +0.094 > 0",
      round(0.9 * dMv(3.5, 0, 1) * 1e3, 1) == -2.7 and round(0.1 * dMv(3.5, 4, 0.5) * 1e2, 1) == 9.7
      and round(0.9 * dMv(3.5, 0, 1) + 0.1 * dMv(3.5, 4, 0.5), 3) == 0.094)

kk7 = sp.Symbol('k', positive=True)
lg7 = -3 * sp.log(kk7) - 1 / (2 * kk7**2)
check("7 図7.2 近似式 k^(−3)e^(−1/(2k²)) は kλ_D = 1/√3 で極大（それより先は近似が粗い）",
      sp.solve(sp.diff(lg7, kk7), kk7) == [1 / sp.sqrt(3)])
try:
    from scipy.special import wofz
    from scipy.optimize import fsolve
    def _root(k):
        def f(x):
            z = (x[0] + 1j * x[1]) / (math.sqrt(2) * k)
            d = 1 + (1 / k**2) * (1 + z * 1j * math.sqrt(math.pi) * wofz(z))
            return [d.real, d.imag]
        return fsolve(f, [math.sqrt(1 + 3 * k * k), -0.01])
    rat = [abs(_root(k)[1]) / gL(k) for k in (0.3, 0.35, 0.4)]
    check("7 ステップ5 分散関係を数値で解いた |γ| は近似式の 0.62〜0.69 倍（3分の2ほど）：kλ_D = 0.3 で 0.0126、0.4 で 0.0661",
          all(0.6 < r < 0.7 for r in rat) and round(abs(_root(0.3)[1]), 4) == 0.0126 and round(abs(_root(0.4)[1]), 4) == 0.0661)
except ImportError:
    check("7 ステップ5 数値の根（scipy がないので省略）", True)

# ---- 入口テスト ----
xg, E0g, dg, sg, e0g = sp.symbols("x E_0 d sigma epsilon_0", positive=True)
check("入口1 ρ = ε0 dE/dx = ε0 E0/d、2枚の平面のあいだ σ/(2ε0)+σ/(2ε0) = σ/ε0・外側 0",
      sp.simplify(e0g * sp.diff(E0g * xg / dg, xg) - e0g * E0g / dg) == 0 and sp.simplify(sg / (2 * e0g) + sg / (2 * e0g) - sg / e0g) == 0 and sp.simplify(sg / (2 * e0g) - sg / (2 * e0g)) == 0)
check("入口2 mgh/kT ≈ 0.110、比 ≈ 0.90、1 eV の電子 √⟨v_x²⟩ ≈ 4.2e5 m/s",
      round(4.65e-26 * 9.8 * 1e3 / (kB * 300), 3) == 0.110 and round(math.exp(-0.110), 2) == 0.90 and round(math.sqrt(e / me) / 1e5, 1) == 4.2)
check("入口3 r ≈ 2.1e-3 m、ω ≈ 4.8e7 s⁻¹、E = (r/2) dB/dt（2πrE = πr² Ḃ）",
      round(mp * 1e5 / (e * 0.5) * 1e3, 1) == 2.1 and round(e * 0.5 / mp / 1e7, 1) == 4.8
      and sp.simplify(sp.solve(sp.Eq(2 * sp.pi * sp.Symbol('r') * sp.Symbol('E'), sp.pi * sp.Symbol('r')**2 * sp.Symbol('Bd')), sp.Symbol('E'))[0] - sp.Symbol('r') * sp.Symbol('Bd') / 2) == 0)
mm_, ww_, AA_ = sp.symbols('m omega A', positive=True)
check("入口4 楕円の面積 π A · mωA = 2πE/ω、ω が2倍で E は2倍・振幅は 1/√2 倍",
      sp.simplify(sp.pi * AA_ * mm_ * ww_ * AA_ - 2 * sp.pi * (mm_ * ww_**2 * AA_**2 / 2) / ww_) == 0 and round(math.sqrt(2 / 4), 2) == 0.71)
xx_, aa_ = sp.symbols('x a', positive=True)
check("入口5 ∫dx/(x²+a²) = π/a（留数 1/(2ia)）、剛体回転の渦度 2Ω と循環 2πΩR²",
      sp.simplify(sp.integrate(1 / (sp.Symbol('t', real=True)**2 + aa_**2), (sp.Symbol('t', real=True), -sp.oo, sp.oo)) - sp.pi / aa_) == 0
      and sp.simplify(2 * sp.pi * sp.I * sp.residue(1 / (sp.Symbol('z')**2 + aa_**2), sp.Symbol('z'), sp.I * aa_) - sp.pi / aa_) == 0)
w_6, n0_6, b_6 = sp.symbols('omega n_0 b', positive=True)
nn6 = n0_6 + b_6 * w_6
check("入口6 n = n0 + bω で n_g = n0 + 2bω、群速度 < 位相速度", sp.simplify(nn6 + w_6 * sp.diff(nn6, w_6) - (n0_6 + 2 * b_6 * w_6)) == 0)

# ---- 到達テスト ----
lam_sw = coef * math.sqrt(1e5 / 5e6)
check("到達1 太陽風 λ_D ≈ 9.8 m、N_D ≈ 2e10、T×2・n×8 で λ_D は 1/2 倍、N_D は 1 倍",
      round(lam_sw, 1) == 9.8 and round(4 / 3 * math.pi * 5e6 * lam_sw**3 / 1e10) == 2
      and abs(math.sqrt(2 / 8) - 0.5) < 1e-12 and abs(8 * 0.5**3 - 1) < 1e-12)
check("到達2 太陽風 f_p ≈ 2.0e4 Hz、電離層 2e12 で f_p ≈ 1.27e7 Hz、20 MHz の v_g ≈ 0.77c",
      round(8.98 * math.sqrt(5e6) / 1e4, 1) == 2.0 and round(8.98 * math.sqrt(2e12) / 1e7, 2) == 1.27
      and round(math.sqrt(1 - (12.7 / 20)**2), 2) == 0.77)
check("到達3 v_E = 1.0e4 m/s、30° で 4B0、ミラー比 100 で θ ≈ 5.7°・逃げる割合 ≈ 0.005",
      abs(1e-3 / 1e-7 - 1e4) < 1e-6 and round(1 / math.sin(math.radians(30))**2) == 4
      and round(math.degrees(math.asin(0.1)), 1) == 5.7 and round(1 - math.sqrt(0.99), 3) == 0.005)
check("到達4 0.30 T の p_B ≈ 3.6e4 Pa、β ≈ 0.28、v_A ≈ 2.2e6 m/s",
      round(0.09 / (2 * mu0) / 1e4, 1) == 3.6 and round(1.0e4 / 3.6e4, 2) == 0.28 and round(vA(1e-7, 1e6) / 1e6, 1) == 2.2)
check("到達6 kλ_D = 0.35：ω_r ≈ 1.17 ω_p、|γ| ≈ 0.055 ω_p、約3.4回",
      round(math.sqrt(1 + 3 * 0.1225), 2) == 1.17 and round(gL(0.35), 3) == 0.055 and round(math.sqrt(1.3675) / (2 * math.pi * gL(0.35)), 1) == 3.4)
check("到達6 √(π/8)/0.0429 ≈ 14.6、e^(−5.58) ≈ 3.8e-3", round(math.sqrt(math.pi / 8) / 0.042875, 1) == 14.6 and round(math.exp(-4.08 - 1.5) * 1e3, 1) == 3.8)

print("すべて OK" if ok_all else "NG があります")
