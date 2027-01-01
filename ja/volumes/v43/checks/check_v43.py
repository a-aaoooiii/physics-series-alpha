#!/usr/bin/env python3
"""第43巻「量子力学Ⅵ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v43/checks/check_v43.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import itertools
import math
from collections import Counter
from math import exp, log, sqrt, pi

import numpy as np
import sympy as sp
from scipy.integrate import quad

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


def numzero(expr, subs_list, tol=1e-10):
    """記号の簡約がうまくいかない式を、いくつかの点の数値で0と確かめる"""
    return all(abs(complex(sp.N(expr.subs(sb)))) < tol for sb in subs_list)


HB = 1.054571817e-34
ME = 9.1093837e-31
EV = 1.602176634e-19
I = sp.I


# ===== 第1節 摂動論 =====
x, L, n_ = sp.symbols('x L n', positive=True)
F, V0, eps = sp.symbols('F V_0 epsilon', real=True)
phi = lambda k: sp.sqrt(2 / L) * sp.sin(k * sp.pi * x / L)
def aop(N):
    a = np.zeros((N, N))
    for k in range(1, N):
        a[k - 1, k] = math.sqrt(k)
    return a
Nn = 40; a_ = aop(Nn); ad_ = a_.T
X = (a_ + ad_) / math.sqrt(2)  # ℓ = 1
check("1 ステップ5 ⟨n|x²|n⟩ = ℓ²(2n+1)/2", np.allclose(np.diag(X @ X)[:10], [(2 * k + 1) / 2 for k in range(10)]))
check("1 ステップ5 E¹ = (ε/2)(n+1/2)ℏω は (n+1/2)ℏω√(1+ε) の1次", zero(sp.diff((n_ + sp.Rational(1, 2)) * sp.sqrt(1 + eps), eps).subs(eps, 0) - (n_ + sp.Rational(1, 2)) / 2))
H0 = np.diag([k + 0.5 for k in range(Nn)])
e_ = 1e-4
ev = np.linalg.eigvalsh(H0 + e_ * (X @ X) / 2)
check("1 ステップ5・図1.1 数値の固有値の傾き = (n+1/2)/2", np.allclose((ev[:5] - np.arange(5) - 0.5) / e_, [(k + 0.5) / 2 for k in range(5)], atol=1e-3))
I21 = sp.integrate(phi(2) * x * phi(1), (x, 0, L))
check("1 例題・確認問題1.3(3) ∫φ2 x φ1 dx = −16L/(9π²)", zero(I21 + 16 * L / (9 * sp.pi**2)))
check("1 例題 E_1^(1) = F∫(x − L/2)|φ1|² = 0", zero(sp.integrate((x - L / 2) * phi(1)**2, (x, 0, L))))
E1s = sp.symbols('E1', positive=True)
check("1 例題 c2 = (−16FL/(9π²))/(−3E1) = 16FL/(27π²E1)", zero((-16 * F * L / (9 * sp.pi**2)) / (-3 * E1s) - 16 * F * L / (27 * sp.pi**2 * E1s)))
# 数値：井戸を有限差分で解き、c2 を比べる（ℏ = m = L = 1、E1 = π²/2）
Ng = 1200; xs = np.linspace(0, 1, Ng + 2)[1:-1]; hgrid = xs[1] - xs[0]
T = (np.diag(np.full(Ng, 2.0)) - np.diag(np.ones(Ng - 1), 1) - np.diag(np.ones(Ng - 1), -1)) / (2 * hgrid**2)
Fv = 0.5
w_, v_ = np.linalg.eigh(T + np.diag(Fv * (xs - 0.5)))
g0 = v_[:, 0] / math.sqrt(hgrid); g0 *= np.sign(g0[Ng // 2])
p2 = math.sqrt(2) * np.sin(2 * math.pi * xs)
c2num = np.sum(g0 * p2) * hgrid
check("1 例題 数値の基底状態の φ2 成分 ≈ 16F/(27π² E1)（F = 0.5）", abs(c2num - 16 * Fv / (27 * math.pi**2 * (math.pi**2 / 2))) < 2e-4 and c2num > 0)
E_half = sp.integrate(phi(n_)**2, (x, 0, L / 2))
check("1 確認問題1.1(1) ∫_0^{L/2}|φ_n|² = 1/2（n = 1〜5）", all(zero(sp.integrate(phi(k)**2, (x, 0, L / 2)) - sp.Rational(1, 2)) for k in range(1, 6)))
cen = lambda k: sp.integrate(phi(k)**2, (x, L / 4, 3 * L / 4))
check("1 確認問題1.1(2) 中央の区間：n = 1 で 1/2 + 1/π ≈ 0.82、n = 2 で 1/2", zero(cen(1) - (sp.Rational(1, 2) + 1 / sp.pi)) and zero(cen(2) - sp.Rational(1, 2)) and abs(0.5 + 1 / math.pi - 0.82) < 0.005)
check("1 確認問題1.2(1) ⟨n|x|n⟩ = 0", np.allclose(np.diag(X)[:10], 0))
Fs = 1e-4
H1 = H0 + Fs * X
w1, v1 = np.linalg.eigh(H1)
g = v1[:, 0] * np.sign(v1[0, 0])
check("1 確認問題1.2(2) 基底状態の |1⟩ 成分 ≈ −F/(√2ℏω)（ℓ = 1、ℏω = 1）", abs(g[1] / Fs + 1 / math.sqrt(2)) < 1e-3)
check("1 確認問題1.2(3) ⟨x⟩ ≈ −Fℓ²/(ℏω) = −F/(mω²)", abs((g @ X @ g) / Fs + 1) < 1e-3)
Dl, vv = 1.0, 1e-3
Hm = np.array([[0, vv], [vv, Dl]])
wm, vm = np.linalg.eigh(Hm)
u = vm[:, 0] * np.sign(vm[0, 0])
check("1 確認問題1.3(1)(2) 2準位：u2/u1 ≈ −v/Δ、E_− ≈ E1 − v²/Δ", abs(u[1] / u[0] + vv / Dl) < 1e-8 and abs(wm[0] + vv**2 / Dl) < 1e-11)

# ===== 第2節 2次の摂動 =====
def E2_pert(Hp, H0d, n):
    return sum(abs(Hp[m, n])**2 / (H0d[n] - H0d[m]) for m in range(len(H0d)) if m != n)
H0d = np.arange(Nn) + 0.5
for lam in (1e-3,):
    w_, _ = np.linalg.eigh(np.diag(H0d) + lam * X)
check("2 ステップ3 Fx：E_n^(2) = −F²ℓ²/(2ℏω)（n = 0〜5）", all(abs(E2_pert(X, H0d, k) + 0.5) < 1e-12 for k in range(6)))
X4 = np.linalg.matrix_power(X, 4); X3 = np.linalg.matrix_power(X, 3)
A4 = np.linalg.matrix_power(a_ + ad_, 4)
check("2 ステップ4・確認問題2.3(1) ⟨0|(a+a†)⁴|0⟩ = 3、⟨2|…|0⟩ = 6√2、⟨4|…|0⟩ = 2√6", abs(A4[0, 0] - 3) < 1e-12 and abs(A4[2, 0] - 6 * math.sqrt(2)) < 1e-12 and abs(A4[4, 0] - 2 * math.sqrt(6)) < 1e-12)
check("2 ステップ5 βx⁴：E_0^(1) = 3g/4、E_0^(2) = −21g²/8（ℏω = ℓ = 1）", abs(X4[0, 0] - 0.75) < 1e-12 and abs(E2_pert(X4, H0d, 0) + 21 / 8) < 1e-9)
gq = 1e-3
wq = np.linalg.eigvalsh(np.diag(H0d) + gq * X4)[0]
check("2 ステップ5 数値の E_0(g) は 1/2 + 3g/4 − 21g²/8 と g³ の精度で一致（g = 0.001）", abs(wq - (0.5 + 0.75 * gq - 21 / 8 * gq**2)) < 30 * gq**3)
okfig = True
for g_, e_ in ((0.05, 0.53264), (0.1, 0.55915), (0.2, 0.60241)):
    okfig &= abs(np.linalg.eigvalsh(np.diag(np.arange(120) + 0.5) + g_ * np.linalg.matrix_power((aop(120) + aop(120).T) / math.sqrt(2), 4))[0] - e_) < 2e-5
check("2 図2.2 数値の値（g = 0.05, 0.1, 0.2 で 0.53264, 0.55915, 0.60241）", okfig)
A3 = np.linalg.matrix_power(a_ + ad_, 3)
check("2 例題 ⟨1|(a+a†)³|0⟩ = 3、⟨3|…|0⟩ = √6、E_0^(2) = −11/8 α²ℓ⁶/(ℏω)、E_0^(1) = 0", abs(A3[1, 0] - 3) < 1e-12 and abs(A3[3, 0] - math.sqrt(6)) < 1e-12 and abs(E2_pert(X3, H0d, 0) + 11 / 8) < 1e-9 and abs(X3[0, 0]) < 1e-12)
check("2 式を読む 基底状態の2次の補正は ≤ 0（でたらめなエルミート行列 20 個）", all(E2_pert((lambda M: M + M.conj().T)(np.random.default_rng(k).normal(size=(8, 8)) + 1j * np.random.default_rng(k + 99).normal(size=(8, 8))), np.arange(8.0), 0) <= 0 for k in range(20)))
check("2 確認問題2.1(1) 2準位：E± ≈ E2 + v²/Δ、E1 − v²/Δ", abs(wm[1] - (Dl + vv**2 / Dl)) < 1e-11)
I41 = sp.integrate(phi(4) * x * phi(1), (x, 0, L))
r_ = (sp.Rational(1024, 759375)) / (sp.Rational(256, 243))
check("2 確認問題2.1(2)(3) φ2 の項 −256F²L²/(243π⁴E1)、∫φ4 x φ1 = −32L/(225π²)、比 ≈ 0.0013", zero((16 * F * L / (9 * sp.pi**2))**2 / (-3 * E1s) + 256 * F**2 * L**2 / (243 * sp.pi**4 * E1s)) and zero(I41 + 32 * L / (225 * sp.pi**2)) and abs(float(r_) - 0.0013) < 0.00005)
X2 = X @ X
check("2 確認問題2.2(1)(2) ⟨2|x²|0⟩ = ℓ²/√2、E_0^(2) = −ε²ℏω/16", abs(X2[2, 0] - 1 / math.sqrt(2)) < 1e-12 and abs(E2_pert(X2 / 2, H0d, 0) + 1 / 16) < 1e-12)
check("2 確認問題2.3(2) ⟨n|x⁴|n⟩ = (3/4)(2n²+2n+1)、E1 − E0 ≈ ℏω(1 + 3g)", np.allclose(np.diag(X4)[:8], [0.75 * (2 * k * k + 2 * k + 1) for k in range(8)]) and abs((X4[1, 1] - X4[0, 0]) - 3) < 1e-12)
check("2 確認問題2.3(3) g = 0.1：0.575、0.549、数値 0.559", abs(0.5 + 0.075 - 0.575) < 1e-12 and abs(0.575 - 2.625 * 0.01 - 0.54875) < 1e-12 and round(0.55915, 3) == 0.559)

# ===== 第3節 縮退のある摂動論 =====
y = sp.symbols('y', positive=True)
Ih = sp.integrate(phi(1) * phi(2), (x, 0, L / 2))
check("3 ステップ3・確認問題3.1(1) ∫_0^{L/2} φ1φ2 dx = 4/(3π)", zero(Ih - 4 / (3 * sp.pi)))
dd = 16 / (9 * math.pi**2)
Wq = np.array([[0.25, dd], [dd, 0.25]])
wq_, vq_ = np.linalg.eigh(Wq)
check("3 ステップ4 W の固有値 1/4 ± 16/(9π²) ≈ 0.43、0.07、固有ベクトル (1, ±1)/√2", np.allclose(wq_, [0.25 - dd, 0.25 + dd]) and abs(0.25 + dd - 0.43) < 0.001 and abs(0.25 - dd - 0.07) < 0.001 and np.allclose(np.abs(vq_), 1 / math.sqrt(2)))
# 数値：2次元の箱を有限差分で解き、左下 1/4 の V0 で分かれる幅を比べる（ℏ = m = L = 1、E1 = π²/2）
Ng2 = 70; xs2 = np.linspace(0, 1, Ng2 + 2)[1:-1]; h2 = xs2[1] - xs2[0]
T1 = (np.diag(np.full(Ng2, 2.0)) - np.diag(np.ones(Ng2 - 1), 1) - np.diag(np.ones(Ng2 - 1), -1)) / (2 * h2**2)
from scipy.sparse import kron as skron, identity as sid, diags as sdiags
from scipy.sparse.linalg import eigsh
E1b = math.pi**2 / 2
V0b = 0.02 * E1b
mask = np.array([[1.0 if (xs2[i] < 0.5 and xs2[j] < 0.5) else 0.0 for j in range(Ng2)] for i in range(Ng2)]).ravel()
Hb = skron(T1, sid(Ng2)) + skron(sid(Ng2), T1) + sdiags(V0b * mask)
Hb0 = skron(T1, sid(Ng2)) + skron(sid(Ng2), T1)
wb = np.sort(eigsh(Hb.tocsc(), k=3, sigma=0, which='LM')[0]); wb0 = np.sort(eigsh(Hb0.tocsc(), k=3, sigma=0, which='LM')[0])
check("3 図3.2 数値（V0 = 0.02E1）：基底 +V0/4、5E1 の準位 +0.43V0 と +0.07V0", abs((wb[0] - wb0[0]) / V0b - 0.25) < 0.01 and abs((wb[1] - wb0[1]) / V0b - (0.25 - dd)) < 0.01 and abs((wb[2] - wb0[2]) / V0b - (0.25 + dd)) < 0.01)
Ah = np.array([[0, 1], [1, 0.0]]); rng3 = np.random.default_rng(5); okev = True
for _ in range(10):
    M = rng3.normal(size=(2, 2)) + 1j * rng3.normal(size=(2, 2)); M = M + M.conj().T
    lam = np.linalg.eigvalsh(M)
    f_ = lambda sg: (M[0, 0].real + M[1, 1].real) / 2 + sg * math.sqrt((M[0, 0].real - M[1, 1].real)**2 / 4 + abs(M[0, 1])**2)
    okev &= np.allclose(lam, [f_(-1), f_(1)])
check("3 確認問題3.1(2) 2行2列のエルミート行列の固有値の式", okev)
check("3 確認問題3.1(3) V0 = 0.5E1：2.125E1、5.215E1、5.035E1", abs(2 + 0.125 - 2.125) < 1e-12 and abs(5 + 0.5 * (0.25 + dd) - 5.215) < 0.0005 and abs(5 + 0.5 * (0.25 - dd) - 5.035) < 0.0005)
# 2次元の振動子 κxy
N2 = 12; a2 = aop(N2); X1 = (a2 + a2.T) / math.sqrt(2); I_ = np.eye(N2)
H2d = np.kron(np.diag(np.arange(N2) + 0.5), I_) + np.kron(I_, np.diag(np.arange(N2) + 0.5))
XY = np.kron(X1, X1)
i10 = 1 * N2 + 0; i01 = 0 * N2 + 1
check("3 確認問題3.2(1) ⟨10|xy|01⟩ = ℓ²/2、対角は0", abs(XY[i10, i01] - 0.5) < 1e-12 and abs(XY[i10, i10]) < 1e-12)
kap = 1e-3
w2 = np.linalg.eigvalsh(H2d + kap * XY)
check("3 確認問題3.2(2)(3) 1次の補正 ±κℓ²/2、厳密な差 ℏ(ω_u − ω_v) ≈ κℓ²", abs((w2[2] - w2[1]) / kap - 1) < 1e-3 and abs(math.sqrt(1 + kap) - math.sqrt(1 - kap) - kap) < 1e-6)
W33 = [sp.integrate(phi(1)**2, (x, 0, L / 2)) * sp.integrate(phi(2).subs(x, y)**2, (y, 0, L)), sp.integrate(phi(1) * phi(2), (x, 0, L / 2)) * sp.integrate((phi(2) * phi(1)).subs(x, y), (y, 0, L))]
check("3 確認問題3.3(1) 左半分：対角 V0/2、非対角 0", zero(W33[0] - sp.Rational(1, 2)) and zero(W33[1]))
check("3 確認問題3.3(2) φ1(L−y) = φ1(y)、φ2(L−y) = −φ2(y)", zero(phi(1).subs(x, L - x) - phi(1)) and zero(phi(2).subs(x, L - x) + phi(2)))

# ===== 第4節 シュタルク効果 =====
rho, a0s = sp.symbols('rho a_0', positive=True)
th = sp.symbols('theta', real=True)
R10 = 2 * sp.exp(-rho); R20 = (1 - rho / 2) * sp.exp(-rho / 2) / sp.sqrt(2); R21 = rho * sp.exp(-rho / 2) / (2 * sp.sqrt(6))
ang = sp.integrate((1 / sp.sqrt(4 * sp.pi)) * sp.cos(th) * sp.sqrt(sp.Rational(3, 4) / sp.pi) * sp.cos(th) * sp.sin(th) * 2 * sp.pi, (th, 0, sp.pi))
rad2 = sp.integrate(R20 * R21 * rho**3, (rho, 0, sp.oo))
check("4 ステップ3・確認問題4.1(3) 角度 1/√3、動径 −3√3 a0、⟨200|z|210⟩ = −3a0", zero(ang - 1 / sp.sqrt(3)) and zero(rad2 + 3 * sp.sqrt(3)) and zero(rad2 * ang + 3))
check("4 確認問題4.1(3) ∫(1 − ρ/2)ρ⁴e^{−ρ} = −36", zero(sp.integrate((1 - rho / 2) * rho**4 * sp.exp(-rho), (rho, 0, sp.oo)) + 36))
Wst = np.array([[0, -3.0], [-3.0, 0]])
we, ve = np.linalg.eigh(Wst)
check("4 ステップ4 固有値 ∓3（eℰa0 を単位）、−3 の状態は (ψ200 + ψ210)/√2", np.allclose(we, [-3, 3]) and np.allclose(np.abs(ve[:, 0]), 1 / math.sqrt(2)) and ve[0, 0] * ve[1, 0] > 0)
z21 = sp.integrate(R21 * R10 * rho**3, (rho, 0, sp.oo)) * ang
check("4 例題 ⟨210|z|100⟩ = 128√2/243 a0 ≈ 0.745 a0", zero(z21 - 128 * sp.sqrt(2) / 243) and abs(float(z21) - 0.745) < 0.0005)
lowb = 2 * float(z21)**2 * 8 / 3
check("4 例題 下からの見積もり ≈ 2.96、上から 16/3 ≈ 5.33（4πε0 a0³ を単位）", abs(lowb - 2.96) < 0.005 and abs(16 / 3 - 5.33) < 0.005)
check("4 例題 4.5 × 4πε0 a0³ ≈ 7.4e-41 C·m²/V", rel(4.5 * 1.11265e-10 * (5.29177e-11)**3, 7.4e-41, 0.005))
# 数値：水素の基底状態の分極率を、ダルガルノ-ルイスの形で確かめる（原子単位、F(r) = −(r + r²/2)cosθ の厳密解）
Fdl = -(rho + rho**2 / 2)
alpha_dl = -2 * 4 * sp.integrate(sp.exp(-2 * rho) * Fdl * rho * rho**2, (rho, 0, sp.oo)) * sp.Rational(1, 3)
check("4 例題・深追い注意 正確な分極率 9/2（ダルガルノ-ルイスの解で）", zero(alpha_dl - sp.Rational(9, 2)))
check("4 確認問題4.2(1)(2) 3eℰa0 ≈ 1.6e-3 eV、−αℰ²/2 ≈ −2.3e-8 eV", rel(3 * 1e7 * 5.29e-11, 1.587e-3, 0.002) and rel(0.5 * 7.4e-41 * 1e14 / 1.60e-19, 2.3e-8, 0.01))
check("4 確認問題4.3(2) 1s で ⟨r²⟩ = 3a0²", zero(sp.integrate(4 * rho**4 * sp.exp(-2 * rho), (rho, 0, sp.oo)) - 3))
check("4 確認問題4.3(3) 34％、18％", round((4.5 - 2.96) / 4.5 * 100) == 34 and round((5.33 - 4.5) / 4.5 * 100) == 18)

# ===== 第5節 スピン軌道相互作用 =====
ex_, ey_, ez_ = sp.symbols('e_x e_y e_z', real=True)
rx, ry, rz, vx, vy, vz = sp.symbols('r_x r_y r_z v_x v_y v_z', real=True)
rv = sp.Matrix([rx, ry, rz]); vv_ = sp.Matrix([vx, vy, vz])
Bp = -vv_.cross(rv)  # −v × E の E ∝ r の向き
check("5 ステップ1 −v × r = r × v（B' は L の向き）", sp.simplify(Bp - rv.cross(vv_)) == sp.zeros(3, 1))
# 定数（SI）
e0 = 1.602176634e-19; hb = 1.054571817e-34; me = 9.1093837e-31; c0 = 2.99792458e8; eps0 = 8.8541878128e-12
k_ = e0**2 / (4 * math.pi * eps0); a0 = hb**2 / (me * k_); ER = k_ / (2 * a0)
dE = 1.5 * hb**2 * (k_ / (2 * me**2 * c0**2)) / (24 * a0**3)
check("5 例題 ΔE = (3/2)ℏ²⟨ξ⟩ = E_R²/(8m_ec²) ≈ 4.5e-5 eV、約 11 GHz", rel(dE, ER**2 / (8 * me * c0**2), 1e-9) and rel(dE / e0, 4.53e-5, 0.003) and rel(dE / (2 * math.pi * hb), 1.09e10, 0.01))
check("5 例題 数値：13.6²/(8 × 5.11e5) ≈ 4.5e-5 eV", rel(13.6**2 / (8 * 5.11e5), 4.5e-5, 0.01))
check("5 確認問題5.2(1) 2p の ⟨1/r³⟩ = 1/(24a0³)", zero(sp.integrate(rho**4 * sp.exp(-rho) / 24 / rho**3, (rho, 0, sp.oo)) - sp.Rational(1, 24)))
# 角運動量：l = 1、s = 1/2 で L·S の値と重心
def ang_ops(jv):
    dim = int(round(2 * jv + 1)); ms = [jv - k for k in range(dim)]
    Jz = np.diag(ms); Jp = np.zeros((dim, dim))
    for k in range(1, dim):
        m = ms[k]; Jp[k - 1, k] = math.sqrt(jv * (jv + 1) - m * (m + 1))
    Jm = Jp.T; return (Jp + Jm) / 2, (Jp - Jm) / 2j, Jz
okLS = True
for lv in (1, 2, 3):
    Lo = ang_ops(lv); So = ang_ops(0.5)
    dl = int(2 * lv + 1)
    LS = sum(np.kron(a, b) for a, b in zip(Lo, So))
    ev_ = np.round(np.linalg.eigvalsh(LS), 8)
    okLS &= sorted(set(ev_)) == sorted({lv / 2, -(lv + 1) / 2}) and list(ev_).count(lv / 2) == 2 * lv + 2 and list(ev_).count(-(lv + 1) / 2) == 2 * lv and abs(np.trace(LS)) < 1e-9
    LzT = np.kron(Lo[2], np.eye(2)); Jz_ = LzT + np.kron(np.eye(dl), So[2])
    okLS &= not np.allclose(LzT @ LS - LS @ LzT, 0) and np.allclose(Jz_ @ LS - LS @ Jz_, 0)
check("5 ステップ4・確認問題5.1 L·S は l/2（2l+2 個）と −(l+1)/2（2l 個）、重心 0、L_z と交換せず J_z とは交換（l = 1〜3）", okLS)
check("5 確認問題5.1(1) l = 2：j = 5/2 で ℏ²、j = 3/2 で −3ℏ²/2", abs((35 / 4 - 27 / 4) / 2 - 1) < 1e-12 and abs((15 / 4 - 27 / 4) / 2 + 1.5) < 1e-12)
dNa = 1240 * (1 / 589.0 - 1 / 589.6)
check("5 確認問題5.3 Na の 3p：ΔE ≈ 2.1e-3 eV、水素の 2p（本文の 4.52e-5 eV）の約 47 倍", rel(dNa, 2.14e-3, 0.005) and abs(dNa / 4.52e-5 - 47) < 0.6)
check("5 確認問題5.2(3) ν ≈ 1.1e10 Hz、10.2 eV との比 ≈ 4e-6", rel(4.5e-5 / 4.14e-15, 1.1e10, 0.02) and abs(4.5e-5 / 10.2 - 4.4e-6) < 0.2e-6)

# ===== 第6節 ゼーマン効果 =====
def build_2p(xv):
    Lo = ang_ops(1); So = ang_ops(0.5)
    LS = sum(np.kron(a, b) for a, b in zip(Lo, So))
    HZ = np.kron(Lo[2], np.eye(2)) + 2 * np.kron(np.eye(3), So[2])
    return LS, HZ, LS + xv * HZ
LS, HZ, _ = build_2p(0)
gok = True
for lv in (1, 2, 3):
    Lo = ang_ops(lv); So = ang_ops(0.5); dl = 2 * lv + 1
    LSl = sum(np.kron(a, b) for a, b in zip(Lo, So))
    Szf = np.kron(np.eye(dl), So[2]); Jz = np.kron(Lo[2], np.eye(2)) + Szf
    w_, v_ = np.linalg.eigh(LSl + 1e-7 * Jz)
    for k in range(len(w_)):
        vk = v_[:, k]; mj = vk @ Jz @ vk; sz = vk @ Szf @ vk
        jup = abs(vk @ LSl @ vk - lv / 2) < 1e-5
        gok &= abs(sz - (mj / (2 * lv + 1) if jup else -mj / (2 * lv + 1))) < 1e-6
check("6 ステップ3 j = l ± 1/2 で ⟨S_z⟩ = ±ℏ m_j/(2l+1)（l = 1〜3）", gok)
gJ = lambda j, l, s=0.5: 1 + (j * (j + 1) + s * (s + 1) - l * (l + 1)) / (2 * j * (j + 1))
check("6 定義・式を読む g_J：2p3/2 = 4/3、2p1/2 = 2/3、s = 2、3d5/2 = 6/5、3d3/2 = 4/5、l ± 1/2 の式", abs(gJ(1.5, 1) - 4 / 3) < 1e-12 and abs(gJ(0.5, 1) - 2 / 3) < 1e-12 and abs(gJ(0.5, 0) - 2) < 1e-12 and abs(gJ(2.5, 2) - 1.2) < 1e-12 and abs(gJ(1.5, 2) - 0.8) < 1e-12 and all(abs(gJ(l + 0.5, l) - (1 + 1 / (2 * l + 1))) < 1e-12 and abs(gJ(l - 0.5, l) - (1 - 1 / (2 * l + 1))) < 1e-12 for l in range(1, 6)))
xs_ = 1e-6
w0 = np.linalg.eigvalsh(build_2p(0)[2]); w1 = np.linalg.eigvalsh(build_2p(xs_)[2])
slopes = sorted(np.round((w1 - w0) / xs_, 4))
check("6 ステップ2・3・図6.1 弱い磁場の傾き：2p3/2 は (4/3)m_j、2p1/2 は (2/3)m_j", np.allclose(slopes, sorted([2, 2 / 3, -2 / 3, -2, 1 / 3, -1 / 3]), atol=1e-3))
wbig = np.linalg.eigvalsh(build_2p(1e4)[2])
check("6 ステップ4 強い磁場：x(m_l + 2m_s) + m_l m_s（ζ を単位）", np.allclose(sorted(wbig), sorted([1e4 * 2 + 0.5, 1e4 * 1, 0 - 0.5, 0 - 0.5, -1e4 * 1, -1e4 * 2 + 0.5]), atol=1e-3))
okc = True
for xv in (0.0, 0.3, 1.0, 2.0, 3.0):
    up_ = ((xv - 0.5) + math.sqrt((xv + 0.5)**2 + 2)) / 2; um_ = ((xv - 0.5) - math.sqrt((xv + 0.5)**2 + 2)) / 2
    dp_ = ((-xv - 0.5) + math.sqrt((-xv + 0.5)**2 + 2)) / 2; dm_ = ((-xv - 0.5) - math.sqrt((-xv + 0.5)**2 + 2)) / 2
    okc &= np.allclose(sorted(np.linalg.eigvalsh(build_2p(xv)[2])), sorted([0.5 + 2 * xv, 0.5 - 2 * xv, up_, um_, dp_, dm_]))
check("6 図6.2・確認問題6.3(2) 6つの曲線の式（m_j = ±3/2 の直線と 2×2 の固有値）", okc)
check("6 例題 μ_B·1 T ≈ 5.8e-5 eV、Na の 2.1e-3 eV の約 1/36、(4/3)μ_B B ≈ 7.7e-5 eV", abs(2.1e-3 / 5.79e-5 - 36) < 0.5 and rel(4 / 3 * 5.79e-5, 7.7e-5, 0.003))
check("6 確認問題6.1(3) 0.10 T：±1.16e-5 eV、±3.9e-6 eV", rel(4 / 3 * 5.79e-6 * 1.5, 1.16e-5, 0.003) and rel(4 / 3 * 5.79e-6 * 0.5, 3.86e-6, 0.003))
check("6 確認問題6.2(3) B ≈ 0.78 T", abs(4.5e-5 / 5.79e-5 - 0.78) < 0.005)
LS2 = np.array([[0, 1 / math.sqrt(2)], [1 / math.sqrt(2), -0.5]])
check("6 確認問題6.3(1) m_j = 1/2 の L·S 行列の固有値 1/2、−1", np.allclose(np.linalg.eigvalsh(LS2), [-1, 0.5]))

# ===== 第7節 変分法 =====
hb_, m_ = sp.symbols('hbar m', positive=True)
psiA = x * (L - x)
EA = (hb_**2 / (2 * m_)) * sp.integrate(sp.diff(psiA, x)**2, (x, 0, L)) / sp.integrate(psiA**2, (x, 0, L))
check("7 ステップ3・確認問題7.1(1) x(L−x)：∫ψ² = L⁵/30、E = 5ℏ²/(mL²)、π²/2 より約 1.3% 高い", zero(sp.integrate(psiA**2, (x, 0, L)) - L**5 / 30) and zero(EA - 5 * hb_**2 / (m_ * L**2)) and abs(10 / math.pi**2 - 1 - 0.013) < 0.001)
psiB = x * (L - x) * (L / 2 - x)
uu_ = sp.symbols('u', real=True)
pu = -uu_ * (L**2 / 4 - uu_**2)
check("7 確認問題7.1(2) ∫ψ'² = L⁵/20、∫ψ² = L⁷/840、E = 21ℏ²/(mL²)、本当 19.74（約 6%）", zero(sp.integrate(sp.diff(pu, uu_)**2, (uu_, -L / 2, L / 2)) - L**5 / 20) and zero(sp.integrate(pu**2, (uu_, -L / 2, L / 2)) - L**7 / 840) and zero((hb_**2 / (2 * m_)) * sp.integrate(sp.diff(psiB, x)**2, (x, 0, L)) / sp.integrate(psiB**2, (x, 0, L)) - 21 * hb_**2 / (m_ * L**2)) and abs(21 / (2 * math.pi**2) - 1.064) < 0.001)
bb = sp.symbols('b', positive=True); rr = sp.symbols('r', positive=True)
g = sp.exp(-bb * rr**2)
nrm = sp.integrate(g**2 * rr**2, (rr, 0, sp.oo))
Tg = sp.integrate(-(1 / (2)) * g * (sp.diff(rr**2 * sp.diff(g, rr), rr) / rr**2) * rr**2, (rr, 0, sp.oo)) / nrm  # ℏ = m = 1
invr = sp.integrate(g**2 * rr, (rr, 0, sp.oo)) / nrm
check("7 例題・確認問題7.2(1) ガウス型：⟨T⟩ = 3ℏ²b/(2m)、⟨1/r⟩ = 2√(2b/π)", zero(Tg - sp.Rational(3, 2) * bb) and zero(invr - 2 * sp.sqrt(2 * bb / sp.pi)))
be = sp.symbols('beta', positive=True)
Eb = 3 * be - 4 * sp.sqrt(2 * be / sp.pi)
bmin = sp.solve(sp.diff(Eb, be), be)[0]
check("7 例題・図7.1 β = 8/(9π) ≈ 0.283、E_min = −8/(3π)E_R ≈ −0.849E_R（15% 高い）", zero(bmin - 8 / (9 * sp.pi)) and zero(Eb.subs(be, bmin) + 8 / (3 * sp.pi)) and abs(8 / (3 * math.pi) - 0.849) < 0.0005 and abs(1 - 8 / (3 * math.pi) - 0.15) < 0.002)
aa = sp.symbols('a', positive=True); kk = sp.symbols('k', positive=True)
Ea = hb_**2 / (2 * m_ * aa**2) - kk / aa
amin = sp.solve(sp.diff(Ea, aa), aa)[0]
check("7 確認問題7.2(2) e^{−r/a}：a = ℏ²/(mk) = a0、E = −mk²/(2ℏ²) = −E_R", zero(amin - hb_**2 / (m_ * kk)) and zero(Ea.subs(aa, amin) + m_ * kk**2 / (2 * hb_**2)))
w_ = sp.symbols('omega', positive=True)
psiL = 1 / (x**2 + aa**2)
xx2 = sp.symbols('xx', real=True)
pl_ = 1 / (xx2**2 + aa**2)
N_ = sp.integrate(pl_**2, (xx2, -sp.oo, sp.oo)); T_ = (hb_**2 / (2 * m_)) * sp.integrate(sp.diff(pl_, xx2)**2, (xx2, -sp.oo, sp.oo)) / N_
V_ = m_ * w_**2 / 2 * sp.integrate(xx2**2 * pl_**2, (xx2, -sp.oo, sp.oo)) / N_
EL = sp.simplify(T_ + V_)
am = sp.solve(sp.diff(EL, aa), aa)[0]
check("7 確認問題7.3(1) 1/(x²+a²)：E(a) = ℏ²/(4ma²) + mω²a²/2、最小 (√2/2)ℏω ≈ 0.707ℏω", zero(EL - (hb_**2 / (4 * m_ * aa**2) + m_ * w_**2 * aa**2 / 2)) and zero(sp.simplify(EL.subs(aa, am)) - sp.sqrt(2) / 2 * hb_ * w_))
H3 = np.diag([0.3, 1.1, 2.0, 3.5]); H3[0, 2] = H3[2, 0] = 0.2
E0_ = np.linalg.eigvalsh(H3)[0]; v0_ = np.linalg.eigh(H3)[1][:, 0]
chi_ = np.array([0.4, -0.1, 0.7, 0.2]); chi_ -= (chi_ @ v0_) * v0_; chi_ /= np.linalg.norm(chi_)
okv = True
for epv in (0.05, 0.1, 0.3):
    ps = v0_ + epv * chi_
    Ev = ps @ H3 @ ps / (ps @ ps)
    okv &= abs((Ev - E0_) - epv**2 * (chi_ @ H3 @ chi_ - E0_) / (1 + epv**2)) < 1e-12
check("7 式を読む・確認問題7.3(2) E[ψ] − E0 = ε²(⟨χ|H|χ⟩ − E0)/(1 + ε²)", okv)
okr = True
Hq = np.diag(np.arange(60) + 0.5) + 0.1 * np.linalg.matrix_power((aop(60) + aop(60).T) / math.sqrt(2), 4)
prev = 1e9
for Nb in (2, 4, 8, 16, 32, 60):
    e_ = np.linalg.eigvalsh(Hq[:Nb, :Nb])[0]
    okr &= e_ <= prev + 1e-12 and e_ >= 0.559146 - 1e-6
    prev = e_
check("7 ステップ5 基底を増やすと近似は上がらず、0.559146 以上（x⁴、g = 0.1）", okr)

# ── 第8節 ヘリウム原子 ──
r_, s_, a_ = sp.symbols('r s a', positive=True)
Qin = -4 / a_**3 * sp.integrate(s_**2 * sp.exp(-2 * s_ / a_), (s_, 0, r_))
check("8 確認問題8.2(1) 内側の電荷 Q(r) = −e(1 − e^{−2r/a}(1 + 2r/a + 2r²/a²))（e = 1 単位）",
      zero(Qin + (1 - sp.exp(-2 * r_ / a_) * (1 + 2 * r_ / a_ + 2 * r_**2 / a_**2))))
check("8 確認問題8.2(1) 原始関数 −(a/2)e^{−2s/a}(s² + as + a²/2)",
      zero(sp.diff(-(a_ / 2) * sp.exp(-2 * s_ / a_) * (s_**2 + a_ * s_ + a_**2 / 2), s_) - s_**2 * sp.exp(-2 * s_ / a_)))
phi_out = -4 / a_**3 * sp.integrate(s_ * sp.exp(-2 * s_ / a_), (s_, r_, sp.oo))
check("8 確認問題8.2(2) 外側の分の電位 −e^{−2r/a}(2r/a² + 1/a)", zero(phi_out + sp.exp(-2 * r_ / a_) * (2 * r_ / a_**2 + 1 / a_)))
Vr = -(Qin / r_ + phi_out)
check("8 ステップ3 V(r) = 1/r − e^{−2r/a}(1/r + 1/a)（e²/(4πε0) 単位）", zero(Vr - (1 / r_ - sp.exp(-2 * r_ / a_) * (1 / r_ + 1 / a_))))
avg = sp.integrate(4 * r_**2 / a_**3 * sp.exp(-2 * r_ / a_) * (1 / r_ - sp.exp(-2 * r_ / a_) * (1 / r_ + 1 / a_)), (r_, 0, sp.oo))
check("8 ステップ3・確認問題8.2(3) 反発の平均 5/(8a)", zero(avg - sp.Rational(5, 8) / a_))
check("8 確認問題8.2(3) 3つの積分 a²/4, a²/16, a³/32",
      zero(sp.integrate(r_ * sp.exp(-2 * r_ / a_), (r_, 0, sp.oo)) - a_**2 / 4) and zero(sp.integrate(r_ * sp.exp(-4 * r_ / a_), (r_, 0, sp.oo)) - a_**2 / 16)
      and zero(sp.integrate(r_**2 * sp.exp(-4 * r_ / a_), (r_, 0, sp.oo)) - a_**3 / 32))
check("8 式を読む 極限 r→∞ で 1/r、r→0 で 1/a", zero(sp.limit(Vr * r_, r_, sp.oo) - 1) and zero(sp.limit(Vr, r_, 0) - 1 / a_))
# 有効核電荷
Zs, Zp = sp.symbols('Z Zp', positive=True)
Ef = 2 * Zp**2 - 4 * Zs * Zp + sp.Rational(5, 4) * Zp
Zmin = sp.solve(sp.diff(Ef, Zp), Zp)[0]
check("8 ステップ5 Z' = Z − 5/16、最小値 −2Z'² E_R", zero(Zmin - (Zs - sp.Rational(5, 16))) and zero(Ef.subs(Zp, Zmin) + 2 * Zmin**2))
check("8 確認問題8.1(3) Z' = Z で −2Z² + (5/4)Z（1次の摂動と同じ）", zero(Ef.subs(Zp, Zs) - (-2 * Zs**2 + sp.Rational(5, 4) * Zs)))
# ⟨T⟩, ⟨1/r⟩ の Z' 依存（a = a0/Z'、ℏ²/(m a0²) = 2E_R）
psi = sp.exp(-r_ / a_) / sp.sqrt(sp.pi * a_**3)
norm = sp.integrate(4 * sp.pi * r_**2 * psi**2, (r_, 0, sp.oo))
T_ = sp.integrate(4 * sp.pi * r_**2 * psi * (-sp.Rational(1, 2)) * sp.diff(r_**2 * sp.diff(psi, r_), r_) / r_**2, (r_, 0, sp.oo))  # ℏ²/m = 1
inv = sp.integrate(4 * sp.pi * r_**2 * psi**2 / r_, (r_, 0, sp.oo))
check("8 確認問題8.1(1) 規格化 1、⟨T⟩ = ℏ²/(2ma²)（a = a0/Z' で Z'²E_R）、⟨1/r⟩ = 1/a", zero(norm - 1) and zero(T_ - 1 / (2 * a_**2)) and zero(inv - 1 / a_))
ER = 13.6
E0 = -8 * ER; rep = 2.5 * ER; E1 = E0 + rep; zm = 27 / 16; Ev = -2 * zm**2 * ER
check("8 ステップ2 −8E_R ≈ −108.8 eV", abs(E0 + 108.8) < 0.05)
check("8 ステップ3 反発 (5/2)E_R ≈ 34.0 eV、1次 −74.8 eV", abs(rep - 34.0) < 0.05 and abs(E1 + 74.8) < 0.05)
check("8 式を読む 反発は無視したエネルギーの3割（31 %）、1次は実測より約4 eV（5 %）高い", abs(rep / 108.8 - 0.31) < 0.01 and abs((79.0 + E1) - 4.2) < 0.05 and abs((79.0 + E1) / 79.0 - 0.053) < 0.003)
check("8 ステップ5 Z' = 27/16 ≈ 1.69、E_min ≈ −77.5 eV、実測との差 1.5 eV（2 %）", abs(zm - 1.6875) < 1e-12 and abs(Ev + 77.46) < 0.01 and abs((-77.5) - (-79.0)) == 1.5 and abs(1.5 / 79.0 - 0.019) < 0.001)
check("8 図8.1 E(2) = 13.6(8 − 16 + 2.5) = −74.8", abs(ER * (2 * 4 - 8 * 2 + 1.25 * 2) + 74.8) < 1e-9)
check("8 図8.1 曲線の範囲 z ∈ [1.25, 2.25] で −77.5〜−68.9 eV（縦軸 −81〜−67.5 の中）",
      all(-81 < ER * (2 * z * z - 8 * z + 1.25 * z) < -67.5 for z in np.linspace(1.25, 2.25, 101)))
check("8 図8.1 Z' > 27/16 では曲線は −77.46 より上（最小のラベルと重ならない）", all(ER * (2 * z * z - 8 * z + 1.25 * z) >= Ev - 1e-9 for z in np.linspace(zm, 2.25, 50)))
Ip = -4 * ER
check("8 例題 He⁺ −54.4 eV、変分 23.1 eV（実測 24.6 eV と 6 %）、無視 54.4 eV（2倍以上）、1次 20.4 eV",
      abs(Ip + 54.4) < 0.05 and abs(Ip - (-77.5) - 23.1) < 0.05 and abs(1 - 23.1 / 24.6 - 0.061) < 0.002 and abs(Ip - (-108.8) - 54.4) < 0.05 and 54.4 / 24.6 > 2 and abs(Ip - (-74.8) - 20.4) < 0.05)
zl = 3 - 5 / 16; El = -2 * zl**2 * ER
check("8 確認問題8.3(1) Li⁺：Z' = 43/16 ≈ 2.69、E ≈ −196.5 eV、実測 −198.1 と 1.6 eV（0.8 %）", abs(zl - 43 / 16) < 1e-12 and abs(El + 196.45) < 0.01 and abs(-196.5 + 198.1 - 1.6) < 1e-9 and abs(1.6 / 198.1 - 0.008) < 0.0005)
zh = 1 - 5 / 16; Eh = -2 * zh**2 * ER
check("8 確認問題8.3(2) H⁻：Z' = 11/16 ≈ 0.69、E ≈ −12.9 eV > −13.6 eV", abs(zh - 0.6875) < 1e-12 and abs(Eh + 12.86) < 0.01 and Eh > -13.6)
# 確認問題8.3(3)：別々の広がりの関数（チャンドラセカール型）で −13.6 eV より下がること（原子単位で数値確認）
def chandra(al, be):
    # ψ = e^{−α r1 − β r2} + e^{−β r1 − α r2}、原子単位、Z = 1
    def S(x, y): return 64 * math.pi**2 / ((2 * x)**3 * (2 * y)**3) * 1.0
    # 1電子の積分： ∫ e^{−(x) r} r^n d³r
    def I(n, x): return 4 * math.pi * math.factorial(n + 2) / x**(n + 3)
    def J(x, y):  # ∫∫ e^{−x r1 − y r2}/r12
        return 32 * math.pi**2 * (x**2 + 3 * x * y + y**2) / (x**2 * y**2 * (x + y)**3)
    def blk(a1, b1, a2, b2):
        # ⟨e^{−a1 r1 − b1 r2}| H |e^{−a2 r1 − b2 r2}⟩ と重なり
        x, y = a1 + a2, b1 + b2
        ov = I(0, x) * I(0, y)
        # −½∇² の行列要素： ⟨e^{−a r}|−½∇²|e^{−c r}⟩ = ½ a c ⟨|⟩ − ... を直接： −½(c² − 2c/r) 作用
        kin1 = I(0, y) * (-0.5) * (a2**2 * I(0, x) - 2 * a2 * I(-1, x))
        kin2 = I(0, x) * (-0.5) * (b2**2 * I(0, y) - 2 * b2 * I(-1, y))
        pot = -(I(-1, x) * I(0, y) + I(0, x) * I(-1, y))
        ee_ = J(x, y)
        return ov, kin1 + kin2 + pot + ee_
    terms = [(al, be, al, be), (al, be, be, al), (be, al, al, be), (be, al, be, al)]
    O = H = 0.0
    for t in terms:
        o, h = blk(*t)
        O += o; H += h
    return H / O
best = min(chandra(al, be) for al in np.linspace(0.9, 1.2, 31) for be in np.linspace(0.15, 0.4, 26))
check("8 確認問題8.3(3) 広がりを別々にした関数では −0.5 hartree（−13.6 eV）より下がる（束縛、最小 ≈ −0.513）", best < -0.5 and abs(best + 0.5133) < 0.001)
check("8 確認問題8.3(3) 同じ広がり（α = β）の最小は −(11/16)² hartree = −0.4727（束縛なし）", abs(min(chandra(z, z) for z in np.linspace(0.5, 0.9, 401)) + (11 / 16)**2) < 1e-4)

# ── 第9節 WKB近似と接続公式 ──
from scipy.special import airy
xs = sp.symbols('x', real=True)
hb9, m9 = sp.symbols('hbar m', positive=True)
pf = sp.Function('p')(xs)
S1p = sp.I / 2 * sp.diff(pf, xs) / pf
check("9 ステップ2・確認問題9.1(1) ℏ¹ の項 2S0'S1' − iS0'' = 0（S0' = ±p）", all(zero(2 * sg * pf * S1p - sp.I * sg * sp.diff(pf, xs)) for sg in (1, -1)))
check("9 ステップ2 e^{iS1} = 1/√p（S1 = (i/2) ln p）", zero(sp.exp(sp.I * (sp.I / 2 * sp.log(pf))) - 1 / sp.sqrt(pf)) if True else False)
Cc = sp.symbols('C', positive=True)
th = sp.Function('theta')(xs)
phi9 = Cc * pf**sp.Rational(-1, 2) * sp.exp(sp.I * th)
dphi = sp.diff(phi9, xs).subs(sp.Derivative(th, xs), pf / hb9)
jj = sp.simplify(hb9 / m9 * sp.im(sp.expand(sp.conjugate(phi9) * dphi).subs({sp.conjugate(pf): pf, sp.conjugate(th): th})))
# 数値で確認（p を正の関数にして）
pnum = lambda x: 1.3 + 0.4 * math.sin(x)
def jnum(x, h=1e-5, C=0.7, hb=1.0, m=1.0):
    th_ = lambda t: quad(lambda u: pnum(u) / hb, 0, t)[0]
    f = lambda t: C * pnum(t)**-0.5 * complex(math.cos(th_(t)), math.sin(th_(t)))
    d = (f(x + h) - f(x - h)) / (2 * h)
    return hb / m * (f(x).conjugate() * d).imag
check("9 確率流 j = |C|²/m（場所によらない、数値）", all(abs(jnum(x) - 0.49) < 1e-6 for x in (0.3, 1.7, 2.9)))
Fq, aq, zq = sp.symbols('F a z', positive=True)
ell9 = (hb9**2 / (2 * m9 * Fq))**sp.Rational(1, 3)
xd = aq - zq * ell9  # 許される側 x < a（|z| = zq）
pp = sp.sqrt(2 * m9 * Fq * (aq - xs))
expr = sp.simplify((hb9 * sp.diff(pp, xs) / pp**2).subs(xs, xd))
check("9 確認問題9.1(3) |d(ℏ/p)/dx| = |z|^{-3/2}/2", zero(sp.simplify(sp.Abs(expr)) - zq**sp.Rational(-3, 2) / 2))
phz = sp.Function('f')
check("9 ステップ4・確認問題9.2(1) ℓ³ = ℏ²/(2mF) で φ'' = zφ", zero(2 * m9 * Fq * ell9**3 / hb9**2 - 1))
check("9 確認問題9.2(1) 電子 ℓ = (0.0381)^{1/3} nm ≈ 0.34 nm", abs(0.0381**(1 / 3) - 0.3365) < 0.001)
zz = sp.symbols('z', positive=True)
yy = zz**sp.Rational(-1, 4) * sp.exp(-sp.Rational(2, 3) * zz**sp.Rational(3, 2))
check("9 確認問題9.2(2) y'' = zy + (5/16)z^{-2}y", zero(sp.diff(yy, zz, 2) - zz * yy - sp.Rational(5, 16) * zz**-2 * yy))
check("9 確認問題9.2(2) y' = (−z^{-5/4}/4 − z^{1/4})e^{−ζ}", zero(sp.diff(yy, zz) - (-zz**sp.Rational(-5, 4) / 4 - zz**sp.Rational(1, 4)) * sp.exp(-sp.Rational(2, 3) * zz**sp.Rational(3, 2))))
def ai_as(z):
    if z > 0:
        return math.exp(-2 / 3 * z**1.5) / (2 * math.sqrt(math.pi) * z**0.25)
    a = -z
    return math.sin(2 / 3 * a**1.5 + math.pi / 4) / (math.sqrt(math.pi) * a**0.25)
def bi_as(z):
    if z > 0:
        return math.exp(2 / 3 * z**1.5) / (math.sqrt(math.pi) * z**0.25)
    a = -z
    return math.cos(2 / 3 * a**1.5 + math.pi / 4) / (math.sqrt(math.pi) * a**0.25)
check("9 確認問題9.2(3) Ai(2) = 0.0349、遠方の形 0.0360（3 %）", abs(airy(2)[0] - 0.0349) < 5e-5 and abs(ai_as(2) - 0.0360) < 5e-5 and abs(ai_as(2) / airy(2)[0] - 1.03) < 0.005)
check("9 確認問題9.2(3) Ai(−3) = −0.3788、遠方の形 −0.384（1 %）", abs(airy(-3)[0] + 0.3788) < 5e-5 and abs(ai_as(-3) + 0.384) < 5e-4 and abs(ai_as(-3) / airy(-3)[0] - 1) < 0.015)
check("9 確認問題9.2(3) 途中の数値 ζ(2) ≈ 1.886、e^{−ζ} ≈ 0.1517、2√π 2^{1/4} ≈ 4.216、ζ(3) ≈ 3.464、sin ≈ −0.895、√π 3^{1/4} ≈ 2.333",
      abs(2 / 3 * 2**1.5 - 1.886) < 5e-4 and abs(math.exp(-2 / 3 * 2**1.5) - 0.1517) < 5e-5 and abs(2 * math.sqrt(math.pi) * 2**0.25 - 4.216) < 5e-4
      and abs(2 / 3 * 3**1.5 - 3.464) < 5e-4 and abs(math.sin(2 / 3 * 3**1.5 + math.pi / 4) + 0.895) < 5e-4 and abs(math.sqrt(math.pi) * 3**0.25 - 2.333) < 5e-4)
zneg = np.linspace(-10, -2, 4001)
dev_ai = max(abs(ai_as(z) - airy(z)[0]) * math.sqrt(math.pi) * (-z)**0.25 for z in zneg)
dev_bi = max(abs(bi_as(z) - airy(z)[2]) * math.sqrt(math.pi) * (-z)**0.25 for z in zneg)
check("9 定理 遠方での形：z ≤ −2 で Ai・Bi との差は振幅の 4 % 以内、z ≥ 2 で Ai と 4 %・Bi と 6 % 以内",
      dev_ai < 0.04 and dev_bi < 0.04 and all(abs(ai_as(z) / airy(z)[0] - 1) < 0.04 for z in np.linspace(2, 8, 61)) and all(abs(bi_as(z) / airy(z)[2] - 1) < 0.06 for z in np.linspace(2, 8, 61)))
zgrid = np.linspace(-3, 0, 30001)
aivals = airy(zgrid)[0]
check("9 式を読む Ai の最大 ≈ 0.536（z ≈ −1.02）", abs(aivals.max() - 0.536) < 5e-4 and abs(zgrid[aivals.argmax()] + 1.02) < 0.005)
check("9 式を読む |z| が 2 ほどより大きいと数 % しか違わない（振幅に対して）", dev_ai < 0.04)
# 接続：線形ポテンシャルで本当の解 Ai と、(2D/√p) cos(Θ − π/4) を比べる（ℏ = 2m = F = 1 → ℓ = 1）
okc = True
for z in (-4.0, -6.0, -9.0):
    Dfac = 1 / (2 * math.sqrt(math.pi))  # φ = Ai のとき D√(ℓ/ℏ) = 1/(2√π)
    pz = math.sqrt(-z)  # ℏ = ℓ = 1 の単位
    Th = 2 / 3 * (-z)**1.5
    okc &= abs(2 * Dfac / math.sqrt(pz) * math.cos(Th - math.pi / 4) - airy(z)[0]) < 0.01
check("9 ステップ5 Ai から (2D/√p)cos(Θ − π/4) がつながる（数値）", okc)
check("9 ステップ5・確認問題9.3(1) sin(ζ+π/4) = cos(ζ−π/4)、cos(Θ+π/4) = −sin(Θ−π/4)", all(abs(math.sin(t + math.pi / 4) - math.cos(t - math.pi / 4)) < 1e-12 and abs(math.cos(t + math.pi / 4) + math.sin(t - math.pi / 4)) < 1e-12 for t in np.linspace(0, 7, 15)))
Th_ = sp.symbols('Theta', real=True)
inc = sp.exp(sp.I * sp.pi / 4); refl = sp.exp(-sp.I * sp.pi / 4)
check("9 確認問題9.3(2) 2cos(Θ−π/4) = e^{iπ/4}e^{−iΘ} + e^{−iπ/4}e^{iΘ}、比 e^{−iπ/2}", zero(sp.expand(2 * sp.cos(Th_ - sp.pi / 4) - (inc * sp.exp(-sp.I * Th_) + refl * sp.exp(sp.I * Th_))).rewrite(sp.exp)) and zero(refl / inc - sp.exp(-sp.I * sp.pi / 2)))
check("9 確認問題9.3(2) 固い壁 2sinΘ = i e^{−iΘ} − i e^{iΘ}、比 −1", zero(sp.expand(2 * sp.sin(Th_) - (sp.I * sp.exp(-sp.I * Th_) - sp.I * sp.exp(sp.I * Th_))).rewrite(sp.exp)) and zero((-sp.I) / sp.I + 1))
Aq = sp.symbols('A', positive=True)
check("9 例題 ∫_{−A}^{A} dx/√(A² − x²) = π", zero(sp.integrate(1 / sp.sqrt(Aq**2 - xs**2), (xs, -Aq, Aq)) - sp.pi))
# 例題：古典の確率 (dx/v)/(T/2) = 1/(π√(A²−x²))
w9 = sp.symbols('omega', positive=True)
check("9 例題 (1/v)/(T/2) = 1/(π√(A²−x²))", zero((1 / (w9 * sp.sqrt(Aq**2 - xs**2))) / (sp.pi / w9) - 1 / (sp.pi * sp.sqrt(Aq**2 - xs**2))))
# 図9.2：n = 12 の |φ|² を、1周期ほどの幅でならすと古典の値に近い
def hfun(n, x):
    p0 = np.pi**-0.25 * np.exp(-x**2 / 2)
    if n == 0:
        return p0
    p1 = np.sqrt(2) * x * p0
    for k in range(2, n + 1):
        p0, p1 = p1, np.sqrt(2 / k) * x * p1 - np.sqrt((k - 1) / k) * p0
    return p1
okav = True
for w9_ in (2.0, 3.0, 4.0):
    xx9 = np.linspace(-w9_, w9_, 40001)
    okav &= abs(np.trapezoid(hfun(12, xx9)**2, xx9) / np.trapezoid(1 / (np.pi * np.sqrt(25 - xx9**2)), xx9) - 1) < 0.05
check("9 図9.2 n = 12 の |φ|² を |ξ| < 2, 3, 4 でならすと、古典の値と 5 % 以内", okav)
check("9 図9.2 |φ_12|² の最大 0.272 < 0.3（図の高さ）、古典の線は |ξ| = 4.87 で 0.29 まで", abs(hfun(12, np.linspace(-7, 7, 4001))**2).max() < 0.3 and abs(1 / (math.pi * math.sqrt(25 - 4.87**2)) - 0.29) < 0.01)
check("9 図9.2 折り返し点 ξ = ±√(2n+1) = ±5（n = 12）", math.sqrt(2 * 12 + 1) == 5)
check("9 図9.1 漸近形の端 z = −1.2 で 0.537、z = 0.5 で 0.265（図の枠 −0.62〜0.7 の中）", abs(ai_as(-1.2) - 0.537) < 0.002 and abs(ai_as(0.5) - 0.265) < 0.002 and airy(np.linspace(-9, 3, 241))[0].min() > -0.62)

# ── 第10節 WKB近似の応用 ──
th10 = sp.symbols('theta', real=True)
Ph = sp.symbols('Phi', positive=True)
check("10 ステップ2 cos(Φ − π/2 − θ) = cos(Φ−π/2)cosθ + sin(Φ−π/2)sinθ", zero(sp.expand_trig(sp.cos(Ph - sp.pi / 2 - th10) - (sp.cos(Ph - sp.pi / 2) * sp.cos(th10) + sp.sin(Ph - sp.pi / 2) * sp.sin(th10)))))
check("10 ステップ2 Φ = (n + 1/2)π で cos(Φ − π/2) = (−1)^n", all(abs(math.cos((n + 0.5) * math.pi - math.pi / 2) - (-1)**n) < 1e-12 for n in range(6)))
okn = True
for n in range(6):
    ths = np.linspace(-math.pi / 4, (n + 0.25) * math.pi, 200001)
    cs = np.cos(ths)
    okn &= int(np.sum(np.sign(cs[1:]) != np.sign(cs[:-1]))) == n
check("10 式を読む θ が −π/4 から (n+1/4)π まで動くと cos θ は n 回 0（節の数）", okn)
Eq, mq, wq, Fq2 = sp.symbols('E m omega F', positive=True)
Aq2 = sp.sqrt(2 * Eq / (mq * wq**2))
Jho = 2 * sp.integrate(sp.sqrt(2 * mq * (Eq - mq * wq**2 * xs**2 / 2)), (xs, -Aq2, Aq2))
check("10 ステップ3・確認問題10.1(1) 調和振動子 J = 2πE/ω", zero(sp.simplify(Jho - 2 * sp.pi * Eq / wq)))
hq = sp.symbols('h', positive=True)
nq = sp.symbols('n', nonnegative=True)
check("10 確認問題10.1(1) E_n = (n + 1/2)ℏω", zero(sp.solve(sp.Eq(2 * sp.pi * Eq / wq, (nq + sp.Rational(1, 2)) * hq), Eq)[0] - (nq + sp.Rational(1, 2)) * hq * wq / (2 * sp.pi)))
Jv = 4 * sp.integrate(sp.sqrt(2 * mq * (Eq - Fq2 * xs)), (xs, 0, Eq / Fq2))
check("10 確認問題10.1(2) V = F|x| の J = (8/3)√(2m)E^{3/2}/F、T = dJ/dE = 4√(2mE)/F", zero(sp.simplify(Jv - sp.Rational(8, 3) * sp.sqrt(2 * mq) * Eq**sp.Rational(3, 2) / Fq2)) and zero(sp.simplify(sp.diff(Jv, Eq) - 4 * sp.sqrt(2 * mq * Eq) / Fq2)))
check("10 確認問題10.1(2) 古典の周期 4√(2mE)/F（等加速度で止まるまで ×4）", zero(4 * mq * sp.sqrt(2 * Eq / mq) / Fq2 - 4 * sp.sqrt(2 * mq * Eq) / Fq2))
En_v = sp.solve(sp.Eq(Jv, (nq + sp.Rational(1, 2)) * hq), Eq)[0]
check("10 確認問題10.1(2) E_n = (3(n+1/2)hF/(8√(2m)))^{2/3}", zero(sp.simplify(En_v - (3 * (nq + sp.Rational(1, 2)) * hq * Fq2 / (8 * sp.sqrt(2 * mq)))**sp.Rational(2, 3))))
# 間隔 ≈ (2/3)E_n/(n+1/2) と h/T の一致（数値、n = 50）
mv, Fv, hv = 1.0, 1.0, 1.0
Env = lambda n: (3 * (n + 0.5) * hv * Fv / (8 * math.sqrt(2 * mv)))**(2 / 3)
gap = Env(51) - Env(50)
check("10 確認問題10.1(2) n = 50 で E_{n+1} − E_n ≈ h/T(E) ≈ (2/3)E_n/(n+1/2)（1 % 以内）",
      abs(gap / (hv / (4 * math.sqrt(2 * mv * Env(50.5)) / Fv)) - 1) < 0.01 and abs(gap / (2 / 3 * Env(50.5) / 51) - 1) < 0.01)
# 中性子
hb_n = 1.054571817e-34; mn = 1.67492750e-27; gg = 9.80665; ee_ = 1.602176634e-19
ln_ = (hb_n**2 / (2 * mn**2 * gg))**(1 / 3)
mgl = mn * gg * ln_ / ee_ * 1e12
check("10 例題（中性子） ℓ ≈ 5.87 μm、mgℓ ≈ 0.602 peV", abs(ln_ * 1e6 - 5.87) < 0.005 and abs(mgl - 0.602) < 0.001)
cw = [(1.5 * math.pi * (n - 0.25))**(2 / 3) for n in (1, 2, 3)]
from scipy.special import ai_zeros
az = -ai_zeros(3)[0]
check("10 例題（中性子） n = 1 の係数 2.32、E1 ≈ 1.40 peV、高さ 13.6 μm、正確 2.338ℓ ≈ 13.7 μm（1 % 以内）",
      abs(cw[0] - 2.32) < 0.005 and abs(cw[0] * mgl - 1.40) < 0.005 and abs(cw[0] * ln_ * 1e6 - 13.6) < 0.05 and abs(az[0] - 2.338) < 0.0005 and abs(az[0] * ln_ * 1e6 - 13.7) < 0.05 and abs(cw[0] / az[0] - 1) < 0.01)
check("10 手が止まりやすいところ 高さの誤り n=1 約 0.8 %、n=2 0.15 %、n=3 0.06 %",
      abs(1 - cw[0] / az[0] - 0.0076) < 0.0006 and abs(1 - cw[1] / az[1] - 0.0015) < 0.0002 and abs(1 - cw[2] / az[2] - 0.0006) < 0.0001)
check("10 確認問題10.2(3) n=2 係数 4.08 → 約 23.96 μm、n=3 係数 5.52 → 32.39 μm（正確な値 24.0・32.4 μm とのずれ 0.15 %・0.06 %）、2.46 peV、3.32 peV",
      abs(cw[1] - 4.08) < 0.005 and abs(cw[2] - 5.52) < 0.005 and abs(cw[1] * 5.87 - 23.96) < 0.01 and abs(cw[2] * 5.87 - 32.39) < 0.01
      and abs(1 - cw[1] / az[1] - 0.0015) < 0.0002 and abs(1 - cw[2] / az[2] - 0.0006) < 0.0001 and abs(cw[1] * mgl - 2.46) < 0.005 and abs(cw[2] * mgl - 3.32) < 0.005)
check("10 図10.2 正確な高さ 13.72, 23.99, 32.40 μm、E = 1.407, 2.460, 3.321 peV、mg = 0.10252 peV/μm",
      all(abs(az[i] * ln_ * 1e6 - v) < 0.01 for i, v in enumerate((13.72, 23.99, 32.40))) and all(abs(az[i] * mgl - v) < 0.002 for i, v in enumerate((1.407, 2.460, 3.321))) and abs(mgl / (ln_ * 1e6) - 0.10252) < 0.0001)
zf = sp.symbols('z', positive=True)
check("10 例題（中性子） ∫_0^a √(2m(E − mgz)) dz = (2/3)√(2m)E^{3/2}/(mg)", zero(sp.simplify(sp.integrate(sp.sqrt(2 * mq * (Eq - mq * 9.80665 * zf)), (zf, 0, Eq / (mq * 9.80665))) - sp.Rational(2, 3) * sp.sqrt(2 * mq) * Eq**sp.Rational(3, 2) / (mq * 9.80665))))
gq = sp.symbols('g', positive=True)
hbq = sp.symbols('hbar', positive=True)
En_g = sp.solve(sp.Eq(sp.Rational(2, 3) * sp.sqrt(2 * mq) * Eq**sp.Rational(3, 2) / (mq * gq), (nq + sp.Rational(3, 4)) * sp.pi * hbq), Eq)[0]
ellg = (hbq**2 / (2 * mq**2 * gq))**sp.Rational(1, 3)
check("10 例題（中性子） E_n = mgℓ((3π/2)(n − 1/4))^{2/3}（n − 1/4 を n + 3/4、n ≥ 0 で確認）", zero(sp.simplify(En_g / (mq * gq * ellg) - (sp.Rational(3, 2) * sp.pi * (nq + sp.Rational(3, 4)))**sp.Rational(2, 3))))
# 床と折り返し点の条件、箱
ok_b = True
for n in range(1, 5):
    Phv = (n - 0.25) * math.pi
    ths = np.linspace(0, Phv, 50)
    r_ = np.cos(Phv - ths - math.pi / 4) / np.where(np.abs(np.sin(ths)) > 1e-3, np.sin(ths), np.nan)
    ok_b &= np.nanstd(r_) < 1e-9
check("10 確認問題10.2(1) Φ = (n − 1/4)π で cos(Θa − π/4) ∝ sin Θ0", ok_b)
check("10 確認問題10.2(1) 3π/4 + kπ の n = k+1 表記で (n − 1/4)π", all(abs(3 * math.pi / 4 + k * math.pi - (k + 1 - 0.25) * math.pi) < 1e-12 for k in range(5)))
Lq = sp.symbols('L', positive=True)
check("10 確認問題10.2(2) 箱：pL = nπℏ で E_n = n²π²ℏ²/(2mL²)", zero((nq * sp.pi * hbq / Lq)**2 / (2 * mq) - nq**2 * sp.pi**2 * hbq**2 / (2 * mq * Lq**2)))
# 透過率
check("10 ステップ4 e^{i(Θ−π/4)} = cos(Θ−π/4) + i sin(Θ−π/4)", zero(sp.expand(sp.exp(sp.I * (Th_ - sp.pi / 4)) - sp.cos(Th_ - sp.pi / 4) - sp.I * sp.sin(Th_ - sp.pi / 4), complex=True)))
check("10 ステップ5 2cos(Θ1−π/4) = e^{iπ/4}e^{−iΘ1} + e^{−iπ/4}e^{iΘ1}", zero(sp.expand(2 * sp.cos(Th_ - sp.pi / 4) - (sp.exp(sp.I * sp.pi / 4) * sp.exp(-sp.I * Th_) + sp.exp(-sp.I * sp.pi / 4) * sp.exp(sp.I * Th_))).rewrite(sp.exp)))
# なめらかな壁で数値の透過率と e^{−2∫κ} を比べる（V = V0 sech²(x/w)、正確な式あり）
def T_sech(E, V0, w, m=1.0, hb=1.0):
    k = math.sqrt(2 * m * E) / hb
    s2 = 8 * m * V0 * w**2 / hb**2
    if s2 < 1:
        cterm = math.cos(math.pi / 2 * math.sqrt(1 - s2))
        return math.sinh(math.pi * k * w)**2 / (math.sinh(math.pi * k * w)**2 + cterm**2)
    cterm = math.cosh(math.pi / 2 * math.sqrt(s2 - 1))
    return math.sinh(math.pi * k * w)**2 / (math.sinh(math.pi * k * w)**2 + cterm**2)
def T_wkb(E, V0, w, m=1.0, hb=1.0):
    xt = w * math.acosh(math.sqrt(V0 / E))
    val = quad(lambda x: math.sqrt(max(2 * m * (V0 / math.cosh(x / w)**2 - E), 0)) / hb, -xt, xt)[0]
    return math.exp(-2 * val)
Tex, Tw = T_sech(1.0, 3.0, 2.0), T_wkb(1.0, 3.0, 2.0)
check("10 定理 なめらかな壁（sech²）では、正確な透過率と e^{−2∫κ} の指数が合う（log の比 5 % 以内）", Tex < 1e-3 and abs(math.log(Tw) / math.log(Tex) - 1) < 0.05)
# 四角い壁
th3 = math.cosh(3)**-2
check("10 確認問題10.3(1) 1/cosh²3 ≈ 0.0099（cosh²3 ≈ 101.4）、4e^{−6} ≈ 0.0099、e^{−6} ≈ 0.0025", abs(th3 - 0.0099) < 5e-5 and abs(math.cosh(3)**2 - 101.4) < 0.05 and abs(4 * math.exp(-6) - 0.0099) < 5e-5 and abs(math.exp(-6) - 0.0025) < 5e-5)
check("10 確認問題10.3(1) 第39巻の正確な式で E = V0/2 → 1/(1 + sinh²κa)", abs(1 / (1 + 1.0**2 * math.sinh(3)**2 / (4 * 0.5 * 0.5)) - th3) < 1e-12)
x0q = sp.symbols('x0', positive=True)
Vq = sp.symbols('V0', positive=True)
check("10 確認問題10.3(2) 放物線の壁 ∫κ = (mω/ℏ)πx0²/2 = π(V0 − E)/(ℏω)", zero(sp.integrate(mq * wq / hbq * sp.sqrt(x0q**2 - xs**2), (xs, -x0q, x0q)) - mq * wq / hbq * sp.pi * x0q**2 / 2)
      and zero((mq * wq / hbq * sp.pi * x0q**2 / 2).subs(x0q, sp.sqrt(2 * (Vq - Eq) / (mq * wq**2))) - sp.pi * (Vq - Eq) / (hbq * wq)))
# 電界放出
c512 = 1 / math.sqrt(0.0381)
expo = 4 / 3 * c512 * 4.5**1.5 / 5
check("10 例題（電界放出） √(2m)/ℏ ≈ 5.12、W^{3/2} ≈ 9.55、指数 ≈ 13.0、T ≈ 2×10⁻⁶", abs(c512 - 5.12) < 0.005 and abs(4.5**1.5 - 9.55) < 0.005 and abs(expo - 13.0) < 0.05 and abs(math.exp(-expo) / 2e-6 - 1) < 0.1)
check("10 例題（電界放出） 半分の電場で指数 26、T ≈ 5×10⁻¹²、比は 50万分の1ほど", abs(2 * expo - 26.1) < 0.1 and abs(math.exp(-2 * expo) / 5e-12 - 1) < 0.1 and 3e5 < math.exp(expo) < 7e5)
Wq, eEq = sp.symbols('W eE', positive=True)
check("10 例題（電界放出） ∫_0^{W/eE} √(W − eE x) dx = (2/3)W^{3/2}/(eE)", zero(sp.integrate(sp.sqrt(Wq - eEq * xs), (xs, 0, Wq / eEq)) - sp.Rational(2, 3) * Wq**sp.Rational(3, 2) / eEq))
eh = 4 / 3 * c512 * 13.6**1.5 / 10
eE0 = (13.6 / 2)**2 / 1.44   # 峠 −2√(1.44 eℰ) が −13.6 eV になる eℰ（eV/nm）
check("10 確認問題10.3(3) 10 V/nm：13.6^{3/2} ≈ 50.2、指数 ≈ 34、T ≈ e^{−34} ≈ 2×10⁻¹⁵、原子単位の 2/(3F) と一致、e/(4πε0a0²) ≈ 514 V/nm",
      abs(13.6**1.5 - 50.2) < 0.05 and abs(eh - 34.3) < 0.1 and 1e-15 < math.exp(-34) < 3e-15 and abs(2 / (3 * 10 / 514.22) - eh) < 0.1 and abs(1.602176634e-19 / (4 * math.pi * 8.8541878128e-12 * (0.529177e-10)**2) / 1e9 - 514.2) < 0.2)
check("10 確認問題10.3(3) 壁がなくなる電場：−2√(1.44 eV·nm × eℰ) = −13.6 eV で eℰ ≈ 32 eV/nm（514 V/nm の約 6 %）、10 V/nm ではまだ壁がある",
      abs(eE0 - 32.1) < 0.1 and abs(eE0 / 514.2 - 0.062) < 0.002 and -2 * math.sqrt(1.44 * 10) > -13.6)
check("10 図10.3 x2 = W/(eℰ) = 0.9 nm、線は (1.36, −2.3) まで", abs(4.5 / 5 - 0.9) < 1e-12 and abs(4.5 - 5 * 1.36 + 2.3) < 0.01)
check("10 図10.1 円の半径 √(2n+1)、面積 (n+1/2)h（単位 ℏ で π(2n+1) = 2π(n+1/2)）", all(abs(math.pi * (2 * n + 1) - 2 * math.pi * (n + 0.5)) < 1e-12 for n in range(5)))

# ── 第11節 断熱近似 ──
from scipy.linalg import expm
rng = np.random.default_rng(7)
A0 = rng.normal(size=(4, 4)) + 1j * rng.normal(size=(4, 4)); A0 = (A0 + A0.conj().T) / 2
A1 = rng.normal(size=(4, 4)) + 1j * rng.normal(size=(4, 4)); A1 = (A1 + A1.conj().T) / 2
Hm = lambda t: A0 + t * A1
def eig_fix(t, ref=None):
    e, v = np.linalg.eigh(Hm(t))
    if ref is not None:
        for k in range(v.shape[1]):
            ph = np.vdot(ref[:, k], v[:, k]); v[:, k] *= np.conj(ph) / abs(ph)
    return e, v
e0, v0 = eig_fix(0.3)
dtn = 1e-6
e1, v1 = eig_fix(0.3 + dtn, v0); em, vm = eig_fix(0.3 - dtn, v0)
vdot_ = (v1 - vm) / (2 * dtn)
ok11 = True
for mi in range(4):
    for ni in range(4):
        if mi != ni:
            lhs = np.vdot(v0[:, mi], vdot_[:, ni])
            rhs = np.vdot(v0[:, mi], A1 @ v0[:, ni]) / (e0[ni] - e0[mi])
            ok11 &= abs(lhs - rhs) < 1e-5
check("11 ステップ2・確認問題11.1(1) ⟨m|ṅ⟩ = ⟨m|Ḣ|n⟩/(E_n − E_m)（数値、4行4列）", ok11)
check("11 確認問題11.1(2) ⟨n|ṅ⟩ は純虚数（数値）", all(abs(np.vdot(v0[:, k], vdot_[:, k]).real) < 1e-6 for k in range(4)))
# 断熱定理：2準位をゆっくり変えると、同じ番号にとどまる
def evolve(Hf, T, steps):
    psi = np.linalg.eigh(Hf(0))[1][:, 0].astype(complex)
    dtt = T / steps
    for k in range(steps):
        psi = expm(-1j * Hf((k + 0.5) * dtt) * dtt) @ psi
    return psi
sx_ = np.array([[0, 1], [1, 0]], complex); sz_ = np.array([[1, 0], [0, -1]], complex)
H2 = lambda T: (lambda t: np.cos(math.pi * t / T) * sz_ + 0.8 * np.sin(math.pi * t / T) * sx_ + 0.3 * sx_)
for T_, expect_slow in ((200.0, True), (0.5, False)):
    psiT = evolve(H2(T_), T_, 4000)
    ground_T = np.linalg.eigh(H2(T_)(T_))[1][:, 0]
    P0 = abs(np.vdot(ground_T, psiT))**2
    if expect_slow:
        okslow = P0 > 0.999
    else:
        okfast = P0 < 0.5
check("11 定理 2準位：ゆっくり（T = 200）なら同じ番号に 99.9 % 以上、速い（T = 0.5）と移る", okslow and okfast)
check("11 式を読む 1 eV で ℏ/ΔE ≈ 0.66 fs", abs(6.582119569e-16 / 1.0 * 1e15 - 0.66) < 0.005)
check("11 確認問題11.1(3) 1 T の電子スピン ΔE = gμ_B B ≈ 1.16×10⁻⁴ eV、ℏ/ΔE ≈ 5.7 ps",
      abs(2.00231930436 * 5.7883818060e-5 * 1 - 1.16e-4) < 0.01e-4 and abs(6.58e-16 / 1.16e-4 * 1e12 - 5.67) < 0.01)
# 井戸
uq = sp.symbols('u', positive=True)
ov = sp.sqrt(2) / sp.pi * sp.integrate(sp.sin(uq) * sp.sin(uq / 2), (uq, 0, sp.pi))
check("11 例題 重なり (√2/π)(4/3) = 4√2/(3π) ≈ 0.600、確率 ≈ 0.36", zero(ov - 4 * sp.sqrt(2) / (3 * sp.pi)) and abs(float(ov) - 0.600) < 5e-4 and abs(float(ov)**2 - 0.36) < 0.005)
Lw = sp.symbols('L', positive=True)
ov2 = sp.integrate(sp.sqrt(2 / Lw) * sp.sin(sp.pi * xs / Lw) * sp.sqrt(1 / Lw) * sp.sin(sp.pi * xs / Lw), (xs, 0, Lw))
check("11 確認問題11.2(2) n = 2 への重なり 1/√2、確率 1/2、合わせて 0.86", zero(ov2 - 1 / sp.sqrt(2)) and abs(float(ov)**2 + 0.5 - 0.86) < 0.005)
# 急に広げたあとのエネルギーの平均 = E1（展開で確かめる）
def cn(n):
    f = lambda x: math.sqrt(2) * math.sin(math.pi * x) * math.sin(n * math.pi * x / 2)  # L = 1、新しい井戸の基底 sqrt(1)·sin(nπx/2)
    return quad(f, 0, 1, limit=200)[0]
probs = [cn(n)**2 for n in range(1, 400)]
Eavg = sum(p_ * (n / 2)**2 for p_, n in zip(probs, range(1, 400)))  # E1 = 1 の単位（E'_n = n²/4）
check("11 確認問題11.2(3) 急に広げた直後の平均 Σ P_n E'_n → E1（和の切り方の誤差 1 % 以内）、確率の和 → 1", abs(Eavg - 1) < 0.01 and abs(sum(probs) - 1) < 1e-3)
check("11 確認問題11.2(1) 2L sqrt(2mE) 一定 → E ∝ 1/L²、幅 2 倍で 1/4", abs((1 / 2)**2 - 0.25) < 1e-12)
# ベリー位相（スピン）：離散化した積と、時間発展の数値計算で符号まで確かめる
def chi(th_, ph_):
    return np.array([math.cos(th_ / 2), np.exp(1j * ph_) * math.sin(th_ / 2)])
def chim(th_, ph_):
    return np.array([math.sin(th_ / 2), -np.exp(1j * ph_) * math.cos(th_ / 2)])
okb = True
for th_ in (0.4, 1.0, math.pi / 2, 2.2):
    N = 4000
    prod = 1.0 + 0j
    for k in range(N):
        prod *= np.vdot(chi(th_, 2 * math.pi * k / N), chi(th_, 2 * math.pi * (k + 1) / N))
    gam = -np.angle(prod)
    Om = 2 * math.pi * (1 - math.cos(th_))
    okb &= abs(((gam + Om / 2) + math.pi) % (2 * math.pi) - math.pi) < 1e-3
check("11 ステップ5 ベリー位相 −Ω/2（離散化した積、θ = 0.4, 1.0, π/2, 2.2）", okb)
okbm = True
for th_ in (0.4, 1.0, 2.2):
    N = 4000
    prod = 1.0 + 0j
    for k in range(N):
        prod *= np.vdot(chim(th_, 2 * math.pi * k / N), chim(th_, 2 * math.pi * (k + 1) / N))
    gam = -np.angle(prod)
    Om = 2 * math.pi * (1 - math.cos(th_))
    okbm &= abs(((gam - Om / 2) + math.pi) % (2 * math.pi) - math.pi) < 1e-3
check("11 確認問題11.3(1) 逆向きの状態は +Ω/2（2π をのぞいて）", okbm)
# 時間発展：H = (ω0/2) n(t)·σ（ℏ = 1）、ω0 T = 4000
th_ = 1.0; w0 = 40.0; Tt = 100.0; steps = 20000
sy_ = np.array([[0, -1j], [1j, 0]])
def Hn(t):
    ph_ = 2 * math.pi * t / Tt
    nn = (math.sin(th_) * math.cos(ph_), math.sin(th_) * math.sin(ph_), math.cos(th_))
    return w0 / 2 * (nn[0] * sx_ + nn[1] * sy_ + nn[2] * sz_)
psi = chi(th_, 0).astype(complex)
dtt = Tt / steps
for k in range(steps):
    psi = expm(-1j * Hn((k + 0.5) * dtt) * dtt) @ psi
ov_ = np.vdot(chi(th_, 0), psi)
phase_num = np.angle(ov_)
phase_th = -w0 / 2 * Tt - math.pi * (1 - math.cos(th_))
check("11 定理・ステップ5 時間発展の数値計算：位相 = −(ω0/2)T + γ、γ = −π(1 − cos θ)（ずれ 0.02 rad 以内）、とどまる確率 > 0.999",
      abs(((phase_num - phase_th) + math.pi) % (2 * math.pi) - math.pi) < 0.02 and abs(ov_)**2 > 0.999)
thq, phq = sp.symbols('theta phi', real=True)
chis = sp.Matrix([sp.cos(thq / 2), sp.exp(sp.I * phq) * sp.sin(thq / 2)])
inner = sp.simplify((chis.H * sp.diff(chis, phq))[0])
check("11 ステップ5 ⟨χ|∂φχ⟩ = i sin²(θ/2)、γ = −2π sin²(θ/2) = −π(1 − cos θ)", zero(inner - sp.I * sp.sin(thq / 2)**2) and zero(sp.trigsimp(-2 * sp.pi * sp.sin(thq / 2)**2 + sp.pi * (1 - sp.cos(thq)))))
check("11 ステップ5 立体角 ∫∫ sinθ' dθ' dφ = 2π(1 − cos θ)", zero(sp.integrate(sp.integrate(sp.sin(xs), (xs, 0, thq)), (phq, 0, 2 * sp.pi)) - 2 * sp.pi * (1 - sp.cos(thq))))
chim_s = sp.Matrix([sp.sin(thq / 2), -sp.exp(sp.I * phq) * sp.cos(thq / 2)])
nsig = sp.Matrix([[sp.cos(thq), sp.sin(thq) * sp.exp(-sp.I * phq)], [sp.sin(thq) * sp.exp(sp.I * phq), -sp.cos(thq)]])
check("11 確認問題11.3(1) 逆向きの状態は n·σ の固有値 −1、⟨χ|∂φχ⟩ = i cos²(θ/2)", all(zero(sp.simplify(z)) for z in (nsig * chim_s + chim_s)) and zero(sp.simplify((chim_s.H * sp.diff(chim_s, phq))[0]) - sp.I * sp.cos(thq / 2)**2))
check("11 確認問題11.3(1) −2π cos²(θ/2) = −π(1 + cos θ) = −2π + Ω/2", zero(sp.trigsimp(-2 * sp.pi * sp.cos(thq / 2)**2 + sp.pi * (1 + sp.cos(thq)))) and zero(-sp.pi * (1 + sp.cos(thq)) - (-2 * sp.pi + sp.pi * (1 - sp.cos(thq)))))
chip = sp.exp(-sp.I * phq) * chis
check("11 確認問題11.3(2) e^{−iφ}χ で ⟨χ'|∂φχ'⟩ = −i + ⟨χ|∂φχ⟩（γ は 2π 増える）", zero(sp.simplify((chip.H * sp.diff(chip, phq))[0] - (-sp.I + inner))))
check("11 確認問題11.3(3) |α| = 5.8e−5 × 1e−9 / 6.58e−16 ≈ 88、|γ| = π/2 ≈ 1.57", abs(5.8e-5 * 1e-9 / 6.58e-16 - 88) < 0.5 and abs(math.pi * (1 - math.cos(math.pi / 3)) - 1.57) < 0.005)

# ── 入口テスト ──
Mm = np.array([[2, 1, 0], [1, 2, 0], [0, 0, 3]], float)
ev = np.linalg.eigvalsh(Mm)
check("入口1(1) 固有値 1, 3, 3、固有ベクトル (1,−1,0)/√2, (1,1,0)/√2, (0,0,1)", np.allclose(ev, [1, 3, 3]) and np.allclose(Mm @ np.array([1, -1, 0]), 1 * np.array([1, -1, 0])) and np.allclose(Mm @ np.array([1, 1, 0]), 3 * np.array([1, 1, 0])) and np.allclose(Mm @ np.array([0, 0, 1]), 3 * np.array([0, 0, 1])))
check("入口1(3) (1,0,0) = (1/√2)u1 + (1/√2)u2", np.allclose(np.array([1, 0, 0]), (1 / math.sqrt(2)) * np.array([1, -1, 0]) / math.sqrt(2) + (1 / math.sqrt(2)) * np.array([1, 1, 0]) / math.sqrt(2)))
check("入口1(1) det(M − λI) = (1 − λ)(3 − λ)²", zero((sp.Matrix([[2, 1, 0], [1, 2, 0], [0, 0, 3]]) - sp.Symbol('l') * sp.eye(3)).det() - (1 - sp.Symbol('l')) * (3 - sp.Symbol('l'))**2))
A30 = aop(30); X = (A30 + A30.T) / math.sqrt(2)  # x を √(ℏ/(mω)) 単位（ℏ/(2mω) の √ で (a + a†)）
check("入口2(1)(2) ⟨n+1|x|n⟩ = √(ℏ/2mω)√(n+1)、⟨n|x²|n⟩ = (ℏ/2mω)(2n+1)", all(abs((A30 + A30.T)[n + 1, n] - math.sqrt(n + 1)) < 1e-12 for n in range(10)) and all(abs(((A30 + A30.T) @ (A30 + A30.T))[n, n] - (2 * n + 1)) < 1e-9 for n in range(10)))
check("入口2(3) 基底状態の ⟨V⟩ = ℏω/4", abs(0.5 * 1 * 1 * 0.5 - 0.25) < 1e-12)
a0q = sp.symbols('a0', positive=True)
check("入口3(1) ⟨1/r⟩ = 1/a0（4/a0³ · a0²/4）", zero(sp.integrate(4 / a0q**3 * xs * sp.exp(-2 * xs / a0q), (xs, 0, sp.oo)) - 1 / a0q))
r3 = sp.symbols('r_3', positive=True)
psi1s = sp.exp(-r3) / sp.sqrt(sp.pi)   # 原子単位（a0 = 1、ハートリー = 2E_R）
Vavg = -sp.integrate(psi1s**2 / r3 * 4 * sp.pi * r3**2, (r3, 0, sp.oo))
Tavg = sp.integrate(sp.diff(psi1s, r3)**2 / 2 * 4 * sp.pi * r3**2, (r3, 0, sp.oo))
check("入口3(2) ⟨V⟩ = −1 ハートリー = −2E_R、⟨T⟩ = 1/2 ハートリー = E_R（1s の積分）、入口3(3) n = 2 は 4 状態", zero(Vavg + 1) and zero(Tavg - sp.Rational(1, 2)) and sum(2 * l + 1 for l in range(2)) == 4)
check("入口4(2) L·S：j = 3/2 で 1/2、j = 1/2 で −1（ℏ²）", abs((3.75 - 2 - 0.75) / 2 - 0.5) < 1e-12 and abs((0.75 - 2 - 0.75) / 2 + 1) < 1e-12)
check("入口4(3) 2 × 5.79e−5 × 1.0 ≈ 1.16e−4 eV", abs(2 * 5.79e-5 - 1.16e-4) < 0.01e-4)
check("入口5(3) x + 2y の最大 √5 ≈ 2.24（x = 1/√5, y = 2/√5）", abs(1 / math.sqrt(5) + 4 / math.sqrt(5) - math.sqrt(5)) < 1e-12 and abs(math.sqrt(5) - 2.24) < 0.005 and max(math.cos(t) + 2 * math.sin(t) for t in np.linspace(0, 2 * math.pi, 100001)) - math.sqrt(5) < 1e-8)
# ── 到達テスト ──
ep = sp.symbols('epsilon', positive=True)
check("到達1(3) (n+1/2)√(1+ε) の展開 ε/2 (n+1/2)、−ε²/8 (n+1/2)、n = 0 で −ε²/16", zero(sp.series(sp.sqrt(1 + ep), ep, 0, 3).removeO() - (1 + ep / 2 - ep**2 / 8)) and zero(sp.Rational(1, 2) * (-ep**2 / 8) + ep**2 / 16))
Hp = 0.25 * (A30 + A30.T) @ (A30 + A30.T)  # (εℏω/4)(a+a†)² の ε = 1、ℏω = 1
E2 = sum(abs(Hp[m, 0])**2 / (0 - m) for m in range(1, 30))
check("到達1(1)(2) ⟨n|H'|n⟩ = (ε/2)(n+1/2)ℏω、基底の2次 −ε²ℏω/16", all(abs(Hp[n, n] - 0.5 * (n + 0.5)) < 1e-9 for n in range(10)) and abs(E2 + 1 / 16) < 1e-12)
check("到達2(2) 3eℰa0 = 3 × 2.0e7 × 5.29e−11 ≈ 3.2×10⁻³ eV", abs(3 * 2.0e7 * 5.29e-11 - 3.17e-3) < 0.01e-3)
Wm = np.array([[0, 1.0], [1.0, 0]])
check("到達2(1) 行列 (0, w; w, 0) の固有値 ±w", np.allclose(np.linalg.eigvalsh(Wm), [-1, 1]))
check("到達3(1) 4 × ζ/2 + 2 × (−ζ) = 0", 4 * 0.5 + 2 * (-1) == 0)
gJ = lambda j, l, s_=0.5: 1 + (j * (j + 1) + s_ * (s_ + 1) - l * (l + 1)) / (2 * j * (j + 1))
check("到達3(2) g_J：p3/2 = 4/3、p1/2 = 2/3、s1/2 = 2", abs(gJ(1.5, 1) - 4 / 3) < 1e-12 and abs(gJ(0.5, 1) - 2 / 3) < 1e-12 and abs(gJ(0.5, 0) - 2) < 1e-12)
check("到達3(3) (4/3) × 5.79e−5 × 0.50 ≈ 3.9×10⁻⁵ eV、4本", abs(4 / 3 * 5.79e-5 * 0.5 - 3.86e-5) < 0.01e-5)
bq = sp.symbols('b', positive=True)
Nb = sp.integrate(sp.exp(-bq * xs**2), (xs, -sp.oo, sp.oo))
Tb = sp.integrate((bq * xs)**2 * sp.exp(-bq * xs**2), (xs, -sp.oo, sp.oo)) / Nb
Vb = 2 * sp.integrate(xs * sp.exp(-bq * xs**2), (xs, 0, sp.oo)) / Nb
Eb = sp.simplify(Tb + Vb)
check("到達4(1) E(b) = b/2 + 1/√(πb)（ℏ²/2m = F = 1）", zero(Eb - (bq / 2 + 1 / sp.sqrt(sp.pi * bq))))
bmin = sp.solve(sp.diff(Eb, bq), bq)[0]
check("到達4(2) b = π^{−1/3}、最小 (3/2)π^{−1/3} ≈ 1.024", zero(bmin - sp.pi**sp.Rational(-1, 3)) and zero(sp.simplify(Eb.subs(bq, bmin) - sp.Rational(3, 2) * sp.pi**sp.Rational(-1, 3))) and abs(1.5 * math.pi**(-1 / 3) - 1.024) < 0.0005)
from scipy.special import ai_zeros as _aiz
a1p = -_aiz(1)[1][0]  # Ai' の最初の零点（偶の基底状態）
check("到達4(3) 本当の値 1.019（Ai' の零点）、WKB (3π/8)^{2/3} ≈ 1.115、誤り 0.5 % と 9.5 %", abs(a1p - 1.0188) < 0.0005 and abs((3 * math.pi / 8)**(2 / 3) - 1.115) < 0.0005 and abs(1.5 * math.pi**(-1 / 3) / a1p - 1.005) < 0.001 and abs((3 * math.pi / 8)**(2 / 3) / a1p - 1.095) < 0.001)
check("到達5(2) O⁶⁺：Z' = 7.6875、−2Z'² × 13.6 ≈ −1607.5 eV、差 3.2 eV（0.2 %）", abs(-2 * 7.6875**2 * 13.6 + 1607.5) < 0.05 and abs(1610.7 - 1607.46 - 3.2) < 0.05 and abs(3.24 / 1610.7 - 0.002) < 0.0003)
check("到達6(1) 半分の調和振動子 ∫_0^A mω√(A²−x²) = mωπA²/4 = πE/(2ω) → E = (2n − 1/2)ℏω = (2k + 3/2)ℏω", zero(sp.integrate(mq * wq * sp.sqrt(Aq**2 - xs**2), (xs, 0, Aq)) - mq * wq * sp.pi * Aq**2 / 4) and all(abs((2 * n - 0.5) - (2 * (n - 1) + 1.5)) < 1e-12 for n in range(1, 6)))
r6 = 2 * c512 * math.sqrt(4.0) * 1.0
t6 = 2 * c512 * 2.0 * quad(lambda x: math.sqrt(1 - x / 2), 0, 2)[0]
check("到達6(2) 四角 2κa ≈ 20.5、三角 ≈ 27.3、e^{−20.5} ≈ 1×10⁻⁹、e^{−27.3} ≈ 1×10⁻¹²", abs(r6 - 20.5) < 0.05 and abs(t6 - 27.3) < 0.05 and 0.5e-9 < math.exp(-r6) < 2e-9 and 0.5e-12 < math.exp(-t6) < 2e-12 and abs(quad(lambda x: math.sqrt(1 - x / 2), 0, 2)[0] - 4 / 3) < 1e-9)
check("到達6(3) 面積は同じ（4.0 × 1.0 = 4.0 × 2.0/2）", abs(4.0 * 1.0 - 4.0 * 2.0 / 2) < 1e-12)
al = sp.symbols('alpha', positive=True)
ovg = (al / sp.pi)**sp.Rational(1, 4) * (2 * al / sp.pi)**sp.Rational(1, 4) * sp.integrate(sp.exp(-al * xs**2 / 2 - al * xs**2), (xs, -sp.oo, sp.oo))
check("到達7(1) 重なり 2^{3/4}/√3、確率 2√2/3 ≈ 0.94", zero(sp.simplify(ovg - 2**sp.Rational(3, 4) / sp.sqrt(3))) and abs(2 * math.sqrt(2) / 3 - 0.94) < 0.005)
check("到達7(2) θ = 60°：Ω = π、同じ向き −π/2、逆向き +π/2", abs(2 * math.pi * (1 - math.cos(math.pi / 3)) - math.pi) < 1e-12)

# ── 審査（役1〜6を7人）と役7で入った式と数値 ──
# 第1節：確認問題1.2(3)・例題
Fq, mq_, wq_, hq_ = sp.symbols('F_q m_q omega_q hbar_q', positive=True)
ell2 = hq_ / (mq_ * wq_)
c1 = -Fq * sp.sqrt(ell2 / 2) / (hq_ * wq_)          # |0⟩ に Fx：|1⟩ の係数 −F⟨1|x|0⟩/(ℏω)
xavg = 2 * c1 * sp.sqrt(ell2 / 2)                   # ⟨x⟩ = 2 c1 ⟨0|x|1⟩（F の1次）
check("審査 1.2(3) ⟨x⟩ = −F/(mω²)（ばねの力と一様な力 −F がつりあう位置）", zero(sp.simplify(xavg + Fq / (mq_ * wq_**2))))
cm_ = [abs(float(sp.integrate(phi(m) * (x - L / 2) * phi(1), (x, 0, L)).subs(L, 1))) / (m**2 - 1) for m in range(2, 8)]
check("審査 1 例題 φ3・φ5・φ7 の項は0、いちばん大きいのは φ2、−FL/2 の項は直交で消える",
      all(cm_[k] < 1e-12 for k in (1, 3, 5)) and cm_[0] == max(cm_) and zero(sp.integrate(phi(2) * phi(1), (x, 0, L))))
# 第2節：深追い注意の係数（レイリー-シュレディンガーの漸化式を有理数で）
Nb = 24
import sympy as _sp
aM = _sp.zeros(Nb, Nb)
for k in range(1, Nb):
    aM[k - 1, k] = _sp.sqrt(k)
Xp = (aM + aM.T)
V4 = (Xp**4) / 4                                    # x⁴ = (a + a†)⁴/4（ℓ = 1、ℏω = 1）
E0s = [_sp.Rational(2 * k + 1, 2) for k in range(Nb)]
psi = [_sp.zeros(Nb, 1)]; psi[0][0] = 1
Es = [E0s[0]]
for kk in range(1, 5):
    Ek = (V4 * psi[kk - 1])[0]
    Es.append(_sp.nsimplify(_sp.simplify(Ek)))
    rhs = V4 * psi[kk - 1] - sum((Es[j] * psi[kk - j] for j in range(1, kk + 1)), _sp.zeros(Nb, 1))
    nxt = _sp.zeros(Nb, 1)
    for mI in range(1, Nb):
        nxt[mI] = _sp.simplify(rhs[mI] / (E0s[0] - E0s[mI]))
    psi.append(nxt)
check("審査 2 深追い注意 x⁴ の級数 1/2 + 3g/4 − 21g²/8 + 333g³/16 − 30885g⁴/128（レイリー-シュレディンガーの漸化式）",
      [_sp.nsimplify(e) for e in Es] == [_sp.Rational(1, 2), _sp.Rational(3, 4), _sp.Rational(-21, 8), _sp.Rational(333, 16), _sp.Rational(-30885, 128)])
check("審査 2 ステップ3 一様な力 Fx の厳密な値 1/2 − F²/2（ℏω = ℓ = 1）：平方完成", zero(sp.expand((xs + Fq)**2 / 2 - Fq**2 / 2 - xs**2 / 2 - Fq * xs)))
# 第3節：確認問題3.3 は2次で分かれる（x だけの摂動 V0 θ(L/2 − x)、1次元の2次の補正 n = 1 と 2）
def e2_1d(n, M=400):
    tot = 0.0
    for m in range(1, M):
        if m == n:
            continue
        me = quad(lambda t: 2 * math.sin(m * math.pi * t) * math.sin(n * math.pi * t), 0, 0.5, limit=200)[0]
        tot += me**2 / (n**2 - m**2)
    return tot      # V0²/E1 を単位
e21, e22 = e2_1d(1), e2_1d(2)
check("審査 3.3 よくある誤解 1次では分かれないが2次で分かれる：(1,2) は −0.0625、(2,1) は +0.0469（V0²/E1、x の向きの2次の補正）",
      abs(e21 + 0.0625) < 0.0005 and abs(e22 - 0.0469) < 0.0005)
# 第4節：z210、永久双極子、分極率の上下の見積もり、1次のシュタルク効果の条件
rq = sp.symbols('r_q', positive=True)
R10 = 2 * sp.exp(-rq); R21 = rq * sp.exp(-rq / 2) / (2 * sp.sqrt(6)); R20 = (1 - rq / 2) * sp.exp(-rq / 2) / sp.sqrt(2)
z210 = sp.integrate(R21 * R10 * rq**3, (rq, 0, sp.oo)) / sp.sqrt(3)
check("審査 4.1(3) z210 = (128√2/243) a0 ≈ 0.745 a0（動径の積分 256/(81√6)）", zero(sp.simplify(z210 - 128 * sp.sqrt(2) / 243)) and abs(float(z210) - 0.745) < 0.0005
      and zero(sp.integrate(R21 * R10 * rq**3, (rq, 0, sp.oo)) - 256 / (81 * sp.sqrt(6))))
zmix = sp.integrate(R20 * R21 * rq**3, (rq, 0, sp.oo)) / sp.sqrt(3)
check("審査 4 式を読む (ψ200 ± ψ210)/√2 の ⟨z⟩ = ±⟨200|z|210⟩ = ∓3a0（+ のほうが −z に寄る）", zero(zmix + 3))
lowb = 2 * float(z210)**2 / (3 / 8); upb = 2 * 1.0 / (3 / 8)
check("審査 到達2(4) 分極率（4πε0a0³ 単位）下から 2.96 < 正確な 4.5 < 上から 16/3（⟨z²⟩ = a0²、E2 − E1 = 3/8 ハートリー）",
      abs(lowb - 2.96) < 0.005 and abs(upb - 16 / 3) < 1e-12 and lowb < 4.5 < upb)
check("審査 4 深追い注意 1次のシュタルク効果の条件 3eℰa0 ≫ 4.5e-5 eV：ℰ ≫ 3×10⁵ V/m", abs(4.5e-5 / (3 * 5.29e-11) / 3e5 - 1) < 0.1)
# 第5節：B' の向きと大きさの式、トーマス因子（g − 1)/g、到達3
check("審査 5 トーマス因子：g = 2 のとき (g − 1)/g = 1/2", sp.Rational(2 - 1, 2) == sp.Rational(1, 2))
gL = lambda j, l, s=sp.Rational(1, 2): 1 + (j * (j + 1) + s * (s + 1) - l * (l + 1)) / (2 * j * (j + 1))
check("審査 到達3(3) ランデの g：s1/2 は 2、l = 3 の j = 7/2 は 8/7、j = 5/2 は 6/7",
      gL(sp.Rational(1, 2), 0) == 2 and gL(sp.Rational(7, 2), 3) == sp.Rational(8, 7) and gL(sp.Rational(5, 2), 3) == sp.Rational(6, 7))
check("審査 到達3(4) p3/2（g = 4/3）は 4 本、間隔 (4/3)μB × 0.50 T ≈ 3.9e-5 eV", gL(sp.Rational(3, 2), 1) == sp.Rational(4, 3) and abs(4 / 3 * 5.788e-5 * 0.5 - 3.86e-5) < 0.01e-5)
mls = sorted({ml + 2 * msv for ml in (-1, 0, 1) for msv in (-0.5, 0.5)})
check("審査 到達3(5) μB × 0.50 T ≈ 2.9e-5 eV は Na の 2.1e-3 eV よりずっと小さく、H の 4.5e-5 eV とは同じ程度；強い磁場では m_l + 2m_s で 5 本",
      abs(5.788e-5 * 0.5 - 2.9e-5) < 0.05e-5 and 5.788e-5 * 0.5 < 2.1e-3 / 50 and 0.3 < 5.788e-5 * 0.5 / 4.5e-5 < 1 and len(mls) == 5)
# 第6節：固有ベクトルの比 (l + m + 1) : (l − m)（数値で l = 1〜4）
okr = True
for lv in (1, 2, 3, 4):
    Lo = ang_ops(lv); So = ang_ops(0.5)
    LS = sum(np.kron(a, b) for a, b in zip(Lo, So)).real
    dim = int(2 * lv + 1)
    for mv in [lv - k for k in range(dim)]:
        if mv == lv:
            continue
        # m_j = m + 1/2：|m, ↑⟩ と |m+1, ↓⟩ の2行2列
        i1 = (lv - mv) * 2 + 0; i2 = (lv - (mv + 1)) * 2 + 1
        sub = LS[np.ix_([i1, i2], [i1, i2])]
        w, vv = np.linalg.eigh(sub)
        vec = vv[:, np.argmax(w)]         # j = l + 1/2
        okr &= abs(vec[0]**2 / vec[1]**2 - (lv + mv + 1) / (lv - mv)) < 1e-9
check("審査 6 ステップ3 j = l + 1/2 の固有ベクトルの成分の2乗の比 (l + m + 1) : (l − m)（l = 1〜4）", okr)
# 第7節：式を読むの係数 3.5 E_R（ガウス型の試しの関数）
bopt = 8 / (9 * math.pi)
Eg = 3 * bopt - 4 * math.sqrt(2 * bopt / math.pi)   # E_R 単位：運動 3β、位置 −4√(2β/π)
ov = quad(lambda r: math.exp(-r) * math.exp(-bopt * r * r) * 4 * math.pi * r * r, 0, 50)[0] / math.sqrt(math.pi) / math.sqrt(quad(lambda r: math.exp(-2 * bopt * r * r) * 4 * math.pi * r * r, 0, 50)[0])
epsv = math.sqrt(1 / ov**2 - 1)
coef = (Eg + 1) * (1 + epsv**2) / epsv**2
check("審査 7 式を読む ガウス型：E = −(8/3π)E_R（15 % 高い）、重なり 0.978、ε ≈ 0.21、係数 ⟨χ|H|χ⟩ − E0 ≈ 3.5E_R",
      abs(Eg + 8 / (3 * math.pi)) < 1e-12 and abs((Eg + 1) - 0.151) < 0.001 and abs(ov - 0.978) < 0.001 and abs(epsv - 0.21) < 0.005 and abs(coef - 3.5) < 0.05)
# 第8節：反発の平均 5/(8a) を別の道（1/r_> の展開）で
r1, r2, Zq = sp.symbols('r_1 r_2 Z_q', positive=True)
rho1 = Zq**3 / sp.pi * sp.exp(-2 * Zq * r1); rho2 = Zq**3 / sp.pi * sp.exp(-2 * Zq * r2)
inner = sp.integrate(rho2 * 4 * sp.pi * r2**2 / r1, (r2, 0, r1)) + sp.integrate(rho2 * 4 * sp.pi * r2**2 / r2, (r2, r1, sp.oo))
rep_ = sp.simplify(sp.integrate(rho1 * 4 * sp.pi * r1**2 * inner, (r1, 0, sp.oo)))
check("審査 8 ステップ3 反発の平均 ⟨1/r12⟩ = 5Z'/(8a0)（球対称の平均で 1/r_> を使う別の道）", zero(rep_ - sp.Rational(5, 8) * Zq))
check("審査 到達5(2) O⁶⁺：反発なし −1740.8 eV、1次 −1604.8 eV、変分 −1607.5 eV",
      abs(-2 * 64 * 13.6 + 1740.8) < 0.05 and abs(-2 * 64 * 13.6 + 5 / 8 * 8 * 27.2 + 1604.8) < 0.05 and abs(-2 * (8 - 5 / 16)**2 * 13.6 + 1607.5) < 0.05)
# 到達1：n 番めの準位の2次の補正と βx⁴ の n = 1
aN = aop(Nn); XN = (aN + aN.T) / math.sqrt(2)
Hp2 = (XN @ XN) / 2          # 摂動 (ε/2)mω²x² を ε = 1、ℓ = 1、ℏω = 1 で
check("審査 到達1(2) n 番めの準位の2次の補正 −(ε²/8)(n + 1/2)ℏω（n = 0〜5）", all(abs(E2_pert(Hp2, H0d, k) + (k + 0.5) / 8) < 1e-9 for k in range(6)))
check("審査 到達1(4) βx⁴ の n = 1 の1次の補正 15βℓ⁴/4（⟨1|(a+a†)⁴|1⟩ = 15）", abs(A4[1, 1] - 15) < 1e-9 and abs(X4[1, 1] - 15 / 4) < 1e-9)
c1s, c2s, lamq = sp.symbols('c_1 c_2 lambda_q', real=True)
H11, H12, H22 = sp.symbols('H_11 H_12 H_22', real=True)
Lg = H11 * c1s**2 + 2 * H12 * c1s * c2s + H22 * c2s**2 - lamq * (c1s**2 + c2s**2 - 1)
eqs = [sp.diff(Lg, c1s) / 2, sp.diff(Lg, c2s) / 2]
check("審査 到達4(4) 規格化を未定乗数で入れて停留させると (H − λ)c = 0（c は H_ij の固有ベクトル）",
      zero(eqs[0] - (H11 * c1s + H12 * c2s - lamq * c1s)) and zero(eqs[1] - (H12 * c1s + H22 * c2s - lamq * c2s)))
# 第10節：壁と電場（上の 10.3(3) の行）、第11節：光子のベリー位相は立体角そのもの（スピン1）
def berry_disc(jv, mv, thv, N=400):
    Jx, Jy, Jz = ang_ops(jv)
    vecs = []
    for k in range(N):
        ph_ = 2 * math.pi * k / N
        Hn = math.sin(thv) * math.cos(ph_) * Jx + math.sin(thv) * math.sin(ph_) * Jy + math.cos(thv) * Jz
        w, vv = np.linalg.eigh(Hn)
        vecs.append(vv[:, np.argmin(abs(w - mv))])
    prod = 1.0 + 0j
    for k in range(N):
        prod *= np.vdot(vecs[k], vecs[(k + 1) % N])
    return -np.angle(prod)
th30 = math.pi / 6; Om = 2 * math.pi * (1 - math.cos(th30))
check("審査 11 光子（スピン 1、ヘリシティ ±1）のベリー位相は ∓Ω（立体角そのもの）、スピン 1/2 は ∓Ω/2（θ = 30°）",
      abs(berry_disc(1, 1, th30) + Om) < 1e-3 and abs(berry_disc(1, -1, th30) - Om) < 1e-3 and abs(berry_disc(0.5, 0.5, th30) + Om / 2) < 1e-3)

print("すべて OK" if ok_all else "NG があります")
