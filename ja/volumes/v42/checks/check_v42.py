#!/usr/bin/env python3
"""第42巻「量子力学Ⅴ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v42/checks/check_v42.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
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

# ===== 第1節 スピン =====
muB = EV * HB / (2 * ME)
check("1 定義 μ_B ≈ 9.27e-24 J/T ≈ 5.79e-5 eV/T", rel(muB, 9.27e-24, 0.001) and rel(muB / EV, 5.79e-5, 0.001))
e_s, m_s, v_s, r_s = sp.symbols('e m_e v r', positive=True)
check("1 ステップ1 μ = I πr² = evr/2 = (e/2m_e)(m_e v r)", zero(e_s * v_s / (2 * sp.pi * r_s) * sp.pi * r_s**2 - e_s / (2 * m_s) * (m_s * v_s * r_s)))
F1 = 9.27e-24 * 1.0e3
acc = F1 / 1.79e-25
t1 = 0.035 / 500
z1 = 0.5 * acc * t1**2
check("1 例題 F ≈ 9.3e-21 N、a ≈ 5.2e4 m/s²、t = 7.0e-5 s、ずれ ≈ 1.3e-4 m、2本の間 ≈ 0.25 mm", rel(F1, 9.3e-21, 0.005) and rel(acc, 5.2e4, 0.005) and rel(t1, 7.0e-5, 1e-9) and rel(z1, 1.3e-4, 0.03) and 0.24e-3 <= 2 * z1 <= 0.27e-3 and rel(0.5 * 5.2e4 * (7.0e-5)**2, 1.3e-4, 0.03))
check("1 ステップ6 1 T で gμ_B B ≈ 1.16e-4 eV、ℏeB/m_e = 2μ_B B", rel(2.0023 * muB * 1.0 / EV, 1.16e-4, 0.003) and rel(HB * EV * 1.0 / ME, 2 * muB, 1e-12))
check("1 確認問題1.1(1) evr/2 ≈ 9.3e-24、m_e v r ≈ 1.06e-34 ≈ ℏ", rel(1.60e-19 * 2.2e6 * 5.3e-11 / 2, 9.3e-24, 0.01) and rel(9.11e-31 * 2.2e6 * 5.3e-11, 1.06e-34, 0.01))
check("1 確認問題1.1(2)(3) l = 2 で5本、4本なら j = 3/2", len(range(-2, 3)) == 5 and (4 - 1) / 2 == 1.5)
t2 = 0.035 / 800
check("1 確認問題1.2(1) t ≈ 4.4e-5 s、ずれ ≈ 5.0e-5 m", rel(t2, 4.4e-5, 0.01) and rel(0.5 * acc * t2**2, 5.0e-5, 0.02) and rel(0.5 * 5.2e4 * (4.4e-5)**2, 5.0e-5, 0.01))
th_ = sp.symbols('theta', positive=True)
uu = sp.symbols('u')
cdf = sp.integrate(sp.sin(th_) / 2, (th_, sp.acos(uu), sp.pi))
check("1 確認問題1.2(2) 球面上で一様なら cosθ ≤ u の割合は (1 + u)/2（一様分布）", zero(sp.simplify(cdf - (1 + uu) / 2)))
dE = 2.002 * 5.79e-5 * 1.0
check("1 確認問題1.3 ΔE ≈ 1.16e-4 eV、f ≈ 2.8e10 Hz、T ≈ 1.3 K", rel(dE, 1.16e-4, 0.003) and rel(dE / 4.14e-15, 2.8e10, 0.01) and rel(dE / 8.62e-5, 1.34, 0.01))

# ===== 第2節 パウリ行列 =====
sx = sp.Matrix([[0, 1], [1, 0]]); sy = sp.Matrix([[0, -I], [I, 0]]); sz = sp.Matrix([[1, 0], [0, -1]]); I2 = sp.eye(2)
sig = [sx, sy, sz]
check("2 定義 パウリ行列はエルミートで、2乗は I、トレース0、固有値 ±1", all(M == M.H and M * M == I2 and M.trace() == 0 and sorted(M.eigenvals().keys(), key=lambda v: sp.re(v)) == [-1, 1] for M in sig))
Sp = sp.Matrix([[0, 1], [0, 0]]); Sm = Sp.T
check("2 ステップ1 S_x = (S_+ + S_−)/2 = σ_x/2、S_y = (S_+ − S_−)/(2i) = σ_y/2（ℏ = 1）", (Sp + Sm) / 2 == sx / 2 and ((Sp - Sm) / (2 * I)).applyfunc(sp.simplify) == sy / 2)
eps3 = lambda i, j, k: sp.LeviCivita(i, j, k)
okp = all((sig[i] * sig[j]).applyfunc(sp.simplify) == (sp.KroneckerDelta(i, j) * I2 + I * sum((eps3(i, j, k) * sig[k] for k in range(3)), sp.zeros(2))) for i in range(3) for j in range(3))
check("2 ステップ2・式を読む σ_iσ_j = δ_ij I + i ε_ijk σ_k（σ_xσ_y = iσ_z など）", okp)
check("2 定義 反交換子 {σ_i, σ_j} = 2δ_ij I、[S_x, S_y] = iℏS_z", all((sig[i] * sig[j] + sig[j] * sig[i]) == 2 * sp.KroneckerDelta(i, j) * I2 for i in range(3) for j in range(3)) and (sx / 2 * sy / 2 - sy / 2 * sx / 2) == I * sz / 2)
check("2 式を読む S² = (3/4)ℏ² I", (sx * sx + sy * sy + sz * sz) / 4 == sp.Rational(3, 4) * I2)
a1, a2, a3, b1, b2, b3 = sp.symbols('a1 a2 a3 b1 b2 b3', real=True)
av = sp.Matrix([a1, a2, a3]); bv = sp.Matrix([b1, b2, b3])
ds = lambda v: v[0] * sx + v[1] * sy + v[2] * sz
check("2 式を読む (a·σ)(b·σ) = (a·b)I + i(a×b)·σ", (ds(av) * ds(bv) - (av.dot(bv) * I2 + I * ds(av.cross(bv)))).applyfunc(sp.expand) == sp.zeros(2))
tt, pp = sp.symbols('theta phi', real=True)
nv = sp.Matrix([sp.sin(tt) * sp.cos(pp), sp.sin(tt) * sp.sin(pp), sp.cos(tt)])
chi_n = sp.Matrix([sp.cos(tt / 2), sp.exp(I * pp) * sp.sin(tt / 2)])
check("2 ステップ3 n·σ の行列と、χ_n = (cos(θ/2), e^{iφ} sin(θ/2)) が固有値1の固有ベクトル", (ds(nv) - sp.Matrix([[sp.cos(tt), sp.sin(tt) * sp.exp(-I * pp)], [sp.sin(tt) * sp.exp(I * pp), -sp.cos(tt)]])).applyfunc(sp.simplify) == sp.zeros(2) and (ds(nv) * chi_n - chi_n).applyfunc(lambda e: sp.simplify(sp.expand_complex(sp.expand_trig(e)))) == sp.zeros(2, 1))
expv = [sp.simplify(sp.expand_complex((chi_n.H * M * chi_n)[0])) for M in sig]
check("2 定理 χ_n で ⟨σ⟩ = n", all(sp.simplify(sp.expand_trig(expv[i] - nv[i])) == 0 for i in range(3)))
rng = np.random.default_rng(3)
okP = True
for _ in range(5):
    t1, p1, t2, p2 = rng.uniform(0, math.pi), rng.uniform(0, 2 * math.pi), rng.uniform(0, math.pi), rng.uniform(0, 2 * math.pi)
    cn = np.array([math.cos(t1 / 2), np.exp(1j * p1) * math.sin(t1 / 2)]); cm = np.array([math.cos(t2 / 2), np.exp(1j * p2) * math.sin(t2 / 2)])
    n1 = np.array([math.sin(t1) * math.cos(p1), math.sin(t1) * math.sin(p1), math.cos(t1)]); m1 = np.array([math.sin(t2) * math.cos(p2), math.sin(t2) * math.sin(p2), math.cos(t2)])
    Th = math.acos(max(-1, min(1, n1 @ m1)))
    okP &= abs(abs(np.vdot(cm, cn))**2 - (1 + n1 @ m1) / 2) < 1e-12 and abs((1 + n1 @ m1) / 2 - math.cos(Th / 2)**2) < 1e-12
check("2 ステップ4 P_+ = |⟨χ_m|χ_n⟩|² = (1 + m·n)/2 = cos²(Θ/2)（でたらめな向き5組）", okP)
mv = sp.Matrix([sp.Symbol('m1', real=True), sp.Symbol('m2', real=True), sp.Symbol('m3', real=True)])
Pp = (I2 + ds(mv)) / 2
check("2 確認問題2.3(2) |m| = 1 なら P_+² = P_+", ((Pp * Pp - Pp).applyfunc(sp.expand).subs(mv[2]**2, 1 - mv[0]**2 - mv[1]**2)).applyfunc(sp.expand) == sp.zeros(2))
check("2 例題 +z を x で測ると 1/2、+x を z で測ると 1/2 ずつ、全体で 1/4", abs(math.cos(math.pi / 4)**2 - 0.5) < 1e-12)
a_, b_ = sp.Rational(3, 5), 4 * I / 5
check("2 確認問題2.2 確率 0.36・0.64、⟨σ⟩ = (0, 24/25, −7/25)、θ ≈ 106°、φ = 90°", a_**2 == sp.Rational(9, 25) and abs(b_)**2 == sp.Rational(16, 25) and sp.simplify(2 * sp.re(sp.conjugate(a_) * b_)) == 0 and sp.simplify(2 * sp.im(sp.conjugate(a_) * b_)) == sp.Rational(24, 25) and a_**2 - abs(b_)**2 == sp.Rational(-7, 25) and abs(2 * math.degrees(math.acos(0.6)) - 106.26) < 0.01)
ah, bh, ch, dh = sp.symbols('a b c d', real=True)
Hm = sp.Matrix([[ah, bh - I * ch], [bh + I * ch, dh]])
check("2 確認問題2.1(3) エルミート行列 = (a+d)/2 I + bσ_x + cσ_y + (a−d)/2 σ_z", (Hm - ((ah + dh) / 2 * I2 + bh * sx + ch * sy + (ah - dh) / 2 * sz)).applyfunc(sp.expand) == sp.zeros(2))
check("2 確認問題2.1(2) σ_x(1,1) = (1,1)、σ_y(1,i) = (1,i)、2.3(1) cos²30° = 3/4", sx * sp.Matrix([1, 1]) == sp.Matrix([1, 1]) and sy * sp.Matrix([1, I]) == sp.Matrix([1, I]) and abs(math.cos(math.radians(30))**2 - 0.75) < 1e-12)

# ===== 第3節 磁場中のスピン =====
from scipy.linalg import expm as _expm
from scipy.integrate import solve_ivp as _ivp
SX, SY, SZ = (np.array(sp.N(M), dtype=complex) / 2 for M in (sx, sy, sz))
w0 = 1.7
H3 = w0 * SZ
comm = lambda A, B: A @ B - B @ A
check("3 ステップ2 dS_x/dt = −ω0 S_y、dS_y/dt = ω0 S_x、dS_z/dt = 0（ℏ = 1）", np.allclose(comm(SX, H3) / 1j, -w0 * SY) and np.allclose(comm(SY, H3) / 1j, w0 * SX) and np.allclose(comm(SZ, H3), 0))
okH = True
for t in (0.3, 1.1, 2.9):
    U = _expm(-1j * H3 * t)
    okH &= np.allclose(U.conj().T @ SX @ U, SX * math.cos(w0 * t) - SY * math.sin(w0 * t)) and np.allclose(U.conj().T @ SY @ U, SX * math.sin(w0 * t) + SY * math.cos(w0 * t))
check("3 ステップ2 S_x(t) = S_x cos ω0t − S_y sin ω0t、S_y(t) = S_x sin ω0t + S_y cos ω0t", okH)
gam, Bz = sp.symbols('gamma B', real=True)
Sv = sp.Matrix(sp.symbols('S_x S_y S_z'))
check("3 式を読む ω0 = −γB で (−ω0 S_y, ω0 S_x, 0) = γ S × B（B = B e_z）", (gam * Sv.cross(sp.Matrix([0, 0, Bz])) - sp.Matrix([-(-gam * Bz) * Sv[1], (-gam * Bz) * Sv[0], 0])).applyfunc(sp.expand) == sp.zeros(3, 1))
th0, ph0, t0 = 0.8, 0.4, 0.9
chi0 = np.array([math.cos(th0 / 2), np.exp(1j * ph0) * math.sin(th0 / 2)])
chit = _expm(-1j * H3 * t0) @ chi0
chi_exp = np.array([math.cos(th0 / 2), np.exp(1j * (ph0 + w0 * t0)) * math.sin(th0 / 2)])
check("3 式を読む 時間がたつと φ → φ + ω0 t（全体の位相を除いて同じ状態）", abs(abs(np.vdot(chi_exp, chit)) - 1) < 1e-12)
okU = True
for (w, t) in ((0.7, 0.5), (2.3, 1.7), (1.0, 3.0)):
    U = _expm(1j * w * t * SZ)
    okU &= np.allclose(U @ (math.cos(w * t) * SX + math.sin(w * t) * SY) @ U.conj().T, SX)
check("3 ステップ4 U(cos ωt S_x + sin ωt S_y)U† = S_x（U = e^{iωtS_z}）", okU)
def rabi_lab(w0_, w1_, w_, T):
    def f(t, y):
        H = w0_ * SZ + w1_ * (math.cos(w_ * t) * SX + math.sin(w_ * t) * SY)
        return -1j * (H @ y)
    sol = _ivp(f, (0, T), np.array([1, 0], dtype=complex), rtol=1e-10, atol=1e-12, t_eval=np.linspace(0, T, 9)[1:])
    return sol.t, np.abs(sol.y[1])**2
okR = True
for (w0_, w1_, w_) in ((10.0, 1.0, 10.0), (10.0, 1.0, 9.0), (10.0, 0.5, 11.0)):
    ts, P = rabi_lab(w0_, w1_, w_, 8.0)
    D = w0_ - w_; Om = math.sqrt(D * D + w1_ * w1_)
    okR &= np.allclose(P, w1_**2 / Om**2 * np.sin(Om * ts / 2)**2, atol=1e-7)
check("3 ステップ5 回る磁場の中で P_↓(t) = (ω1²/Ω²) sin²(Ωt/2)（もとの座標系で数値的に解いて一致）", okR)
okE = True
for (D, w1_, t) in ((0.6, 1.3, 2.1), (-1.0, 0.4, 5.0)):
    Om = math.sqrt(D * D + w1_ * w1_)
    Hp = D * SZ + w1_ * SX
    m = np.array([w1_, 0, D]) / Om
    okE &= np.allclose(_expm(-1j * Hp * t), math.cos(Om * t / 2) * np.eye(2) - 1j * math.sin(Om * t / 2) * (m[0] * 2 * SX + m[2] * 2 * SZ))
check("3 ステップ5 e^{−iH't} = cos(Ωt/2) I − i sin(Ωt/2) m·σ", okE)
check("3 図3.2 Δ = ω1、2ω1 でいちばん大きな値 1/2、1/5", abs(1 / (1 + 1) - 0.5) < 1e-12 and abs(1 / (1 + 4) - 0.2) < 1e-12)
check("3 式を読む 電子 1 T で g μ_B B / h ≈ 28 GHz、陽子 γ/(2π) = 2.675e8/(2π) ≈ 42.58 MHz/T", rel(2.0023 * muB / (2 * math.pi * HB), 2.80e10, 0.005) and rel(2.675e8 / (2 * math.pi) / 1e6, 42.58, 0.001))
check("3 例題 63.9 MHz、|ω1| ≈ 2.7e3 rad/s、π/|ω1| ≈ 1.2e-3 s", rel(42.58 * 1.5, 63.9, 0.001) and rel(2.675e8 * 1.0e-5, 2.7e3, 0.01) and rel(math.pi / 2675, 1.2e-3, 0.03))
check("3 確認問題3.1(3) 0.50 T、g = 2.00：f ≈ 1.4e10 Hz、1/f ≈ 7.2e-11 s", rel(2.00 * 9.27e-24 * 0.50 / 6.63e-34, 1.4e10, 0.01) and rel(6.63e-34 / (2.00 * 9.27e-24 * 0.50), 7.2e-11, 0.01))
SZ2 = np.array([[1, 0], [0, -1]], dtype=complex); SX2 = np.array([[0, 1], [1, 0]], dtype=complex); SY2 = np.array([[0, -1j], [1j, 0]])
okRot = all(np.allclose(_expm(-1j * a * SZ2 / 2) @ SX2 @ _expm(1j * a * SZ2 / 2), math.cos(a) * SX2 + math.sin(a) * SY2) for a in (0.3, 1.2, 2.5))
check("3 確認問題3.2(1) R(α)σ_x R(α)† = cos α σ_x + sin α σ_y、σ_x σ_z = −iσ_y", okRot and np.allclose(SX2 @ SZ2, -1j * SY2))
check("3 確認問題3.2(2)(3) π/(2π×1e5) = 5.0e-6 s、2.5e-6 s、Δ = ω1 で 1/2、t = π/(√2 ω1) ≈ 2.2/ω1", rel(math.pi / (2 * math.pi * 1e5), 5.0e-6, 1e-9) and rel(math.pi / math.sqrt(2), 2.22, 0.002))
check("3 確認問題3.3 3.0 T で ≈ 128 MHz、9.5 GHz で B ≈ 0.34 T", rel(42.58 * 3.0, 128, 0.003) and rel(6.63e-34 * 9.5e9 / (2.00 * 9.27e-24), 0.34, 0.005))

# ===== 第4節 2粒子の状態 =====
up, dn = np.array([1, 0], dtype=complex), np.array([0, 1], dtype=complex)
a_, b_, c_, d_ = 0.3 + 0.2j, -0.5, 0.7j, 0.1 - 0.4j
check("4 ステップ2・確認問題4.1(1) (a↑+b↓)⊗(c↑+d↓) の成分は (ac, ad, bc, bd)", np.allclose(np.kron(a_ * up + b_ * dn, c_ * up + d_ * dn), [a_ * c_, a_ * d_, b_ * c_, b_ * d_]))
plus = (up + dn) / math.sqrt(2)
check("4 確認問題4.1(2) ⟨↑⊗+|+⊗↑⟩ = 1/2、(3) 8 と 1024", abs(np.vdot(np.kron(up, plus), np.kron(plus, up)) - 0.5) < 1e-12 and 2**3 == 8 and 2**10 == 1024)
SXm = np.array([[0, 1], [1, 0]], dtype=complex)
check("4 確認問題4.2(1) σ_x⊗1 の行列", np.allclose(np.kron(SXm, np.eye(2)), [[0, 0, 1, 0], [0, 0, 0, 1], [1, 0, 0, 0], [0, 1, 0, 0]]))
rngA = np.random.default_rng(7)
A4 = rngA.normal(size=(2, 2)) + 1j * rngA.normal(size=(2, 2)); B4 = rngA.normal(size=(2, 2)) + 1j * rngA.normal(size=(2, 2))
check("4 ステップ3・確認問題4.2(2) (A⊗1)(1⊗B) = (1⊗B)(A⊗1) = A⊗B", np.allclose(np.kron(A4, np.eye(2)) @ np.kron(np.eye(2), B4), np.kron(np.eye(2), B4) @ np.kron(A4, np.eye(2))) and np.allclose(np.kron(A4, np.eye(2)) @ np.kron(np.eye(2), B4), np.kron(A4, B4)))
SZm = np.diag([0.5, -0.5])
check("4 ステップ3 S_1z + S_2z の値は ℏ、0、0、−ℏ（基底の順）", np.allclose(np.diag(np.kron(SZm, np.eye(2)) + np.kron(np.eye(2), SZm)), [1, 0, 0, -1]))
Psi = np.array([0.1, 0.5j, -0.7, 0.3]); Psi = Psi / np.linalg.norm(Psi)
P1u = np.kron(np.diag([1, 0]), np.eye(2))
check("4 ステップ4 P_1(↑) = |c↑↑|² + |c↑↓|²", abs(np.vdot(Psi, P1u @ Psi).real - (abs(Psi[0])**2 + abs(Psi[1])**2)) < 1e-12)
okd = True
for _ in range(5):
    va = rngA.normal(size=2) + 1j * rngA.normal(size=2); vb = rngA.normal(size=2) + 1j * rngA.normal(size=2)
    cc = np.kron(va, vb)
    okd &= abs(cc[0] * cc[3] - cc[1] * cc[2]) < 1e-12
check("4 定理 積の形では c↑↑c↓↓ − c↑↓c↓↑ = 0（でたらめな5組）", okd)
sing = np.array([0, 1, -1, 0]) / math.sqrt(2)
check("4 式を読む・図4.1 (↑↓ − ↓↑)/√2 で行列式 1/2、確認問題4.3(1) 2つの例", abs(sing[0] * sing[3] - sing[1] * sing[2] - 0.5) < 1e-12 and np.allclose(np.array([1, 1, -1, -1]) / 2, np.kron((up - dn) / math.sqrt(2), (up + dn) / math.sqrt(2))) and abs((1 / math.sqrt(2))**2 - 0.5) < 1e-12)
xs_ = sp.symbols('x_s', positive=True)
Ls = sp.symbols('L', positive=True)
ph1 = sp.sqrt(2 / Ls) * sp.sin(sp.pi * xs_ / Ls); ph2 = sp.sqrt(2 / Ls) * sp.sin(2 * sp.pi * xs_ / Ls)
Iint = sp.simplify(sp.integrate(ph1 * ph2, (xs_, 0, Ls / 2)))
check("4 例題 I = ∫_0^{L/2} φ1φ2 dx = 4/(3π) ≈ 0.424", zero(Iint - 4 / (3 * sp.pi)) and abs(4 / (3 * math.pi) - 0.424) < 0.0005)
from scipy.integrate import dblquad as _dbl
psiS = lambda x1, x2: (math.sin(math.pi * x1) * math.sin(2 * math.pi * x2) + math.sin(2 * math.pi * x1) * math.sin(math.pi * x2)) / math.sqrt(2) * 2
psiA = lambda x1, x2: (math.sin(math.pi * x1) * math.sin(2 * math.pi * x2) - math.sin(2 * math.pi * x1) * math.sin(math.pi * x2)) / math.sqrt(2) * 2
PS = _dbl(lambda y, x: psiS(x, y)**2, 0, 0.5, 0, 0.5)[0]; PA = _dbl(lambda y, x: psiA(x, y)**2, 0, 0.5, 0, 0.5)[0]
P1L = _dbl(lambda y, x: psiS(x, y)**2, 0, 0.5, 0, 1)[0]
check("4 例題・確認問題4.3(3) どちらも左半分：1/4 + 16/(9π²) ≈ 0.43、符号を変えると ≈ 0.07、片方だけなら 1/2", abs(PS - (0.25 + 16 / (9 * math.pi**2))) < 1e-8 and abs(PS - 0.43) < 0.005 and abs(PA - (0.25 - 16 / (9 * math.pi**2))) < 1e-8 and abs(PA - 0.07) < 0.005 and abs(P1L - 0.5) < 1e-8 and abs(16 / (9 * math.pi**2) - 0.18) < 0.005)

# ===== 第5節 角運動量の合成 =====
from scipy.linalg import expm as _expm
sx = np.array([[0, 1], [1, 0]], dtype=complex) / 2; sy = np.array([[0, -1j], [1j, 0]]) / 2; sz = np.diag([0.5, -0.5]).astype(complex)
I2 = np.eye(2)
S1 = [np.kron(o, I2) for o in (sx, sy, sz)]; S2 = [np.kron(I2, o) for o in (sx, sy, sz)]
St = [a + b for a, b in zip(S1, S2)]
check("5 ステップ1 [S_x, S_y] = iS_z（和、ℏ = 1）", np.allclose(St[0] @ St[1] - St[1] @ St[0], 1j * St[2]))
Sp = St[0] + 1j * St[1]; Sm = St[0] - 1j * St[1]
uu, ud, du, dd = np.eye(4)
t10 = (ud + du) / math.sqrt(2); s00 = (ud - du) / math.sqrt(2)
check("5 ステップ3 S_-|↑↑⟩ = ℏ(|↑↓⟩+|↓↑⟩) = √2ℏ|1,0⟩、S_-|1,0⟩ = √2ℏ|↓↓⟩", np.allclose(Sm @ uu, ud + du) and np.allclose(Sm @ t10, math.sqrt(2) * dd))
S2t = sum(o @ o for o in St)
check("5 ステップ4 S_+|0,0⟩ = S_-|0,0⟩ = 0、S² = S_-S_+ + S_z² + ℏS_z", np.allclose(Sp @ s00, 0) and np.allclose(Sm @ s00, 0) and np.allclose(S2t, Sm @ Sp + St[2] @ St[2] + St[2]))
check("5 定義 3重項は S² = 2ℏ²、1重項は 0、入れかえで対称・反対称", all(np.allclose(S2t @ v, 2 * v) for v in (uu, t10, dd)) and np.allclose(S2t @ s00, 0) and np.allclose(np.linalg.eigvalsh(S2t), [0, 2, 2, 2]))
SWAP = np.eye(4)[[0, 2, 1, 3]]
check("5 式を読む 入れかえで 3重項は不変、1重項は −1 倍", all(np.allclose(SWAP @ v, v) for v in (uu, t10, dd)) and np.allclose(SWAP @ s00, -s00))
SdS = sum(a @ b for a, b in zip(S1, S2))
check("5 ステップ5 S1·S2 は 3重項で 1/4、1重項で −3/4", all(np.allclose(SdS @ v, 0.25 * v) for v in (uu, t10, dd)) and np.allclose(SdS @ s00, -0.75 * s00))
ok5n = True
for v in (np.array([1, 0, 0]), np.array([0.3, -0.5, 0.81]) / np.linalg.norm([0.3, -0.5, 0.81])):
    Sn = sum(c_ * o for c_, o in zip(v, St))
    ok5n &= np.allclose(Sn @ s00, 0)
check("5 式を読む 1重項では、どの向きの成分の和も0", ok5n)
check("5 例題 λ = 1240/5.87e-6 nm ≈ 2.11e8 nm = 21.1 cm、確認問題5.2(3) ν ≈ 1.42e9 Hz", rel(1240 / 5.87e-6, 2.11e8, 0.002) and rel(1240 / 5.87e-6 * 1e-7, 21.1, 0.002) and rel(5.87e-6 / 4.14e-15, 1.42e9, 0.002) and rel(2.998e8 / 0.2112, 1420e6, 0.002))
from fractions import Fraction as _F
def _counts(j1, j2):
    ms1 = [j1 - k for k in range(int(2 * j1) + 1)]; ms2 = [j2 - k for k in range(int(2 * j2) + 1)]
    from collections import Counter
    return Counter(a + b for a in ms1 for b in ms2)
c21 = _counts(_F(2), _F(1))
check("5 ステップ6・図5.2 j1 = 2、j2 = 1 の M ごとの数 1, 2, 3, 3, 3, 2, 1", [c21[_F(M)] for M in range(3, -4, -1)] == [1, 2, 3, 3, 3, 2, 1])
okth = True
for j1, j2 in ((_F(2), _F(1)), (_F(1), _F(1, 2)), (_F(5, 2), _F(3, 2)), (_F(1, 2), _F(1, 2)), (_F(3), _F(3))):
    cc = _counts(j1, j2); Js = []
    Ms = sorted(cc, reverse=True); prev = 0
    for M in Ms:
        if M < 0: break
        for _ in range(cc[M] - prev): Js.append(M)
        prev = cc[M]
    want = [j1 + j2 - k for k in range(int(j1 + j2 - abs(j1 - j2)) + 1)]
    okth &= Js == want and sum(2 * J + 1 for J in want) == (2 * j1 + 1) * (2 * j2 + 1)
check("5 定理・式を読む J = j1+j2, …, |j1−j2| を1つずつ、数の合計 (2j1+1)(2j2+1)", okth)
check("5 手が止まりやすいところ |↑↓⟩ = (|1,0⟩+|0,0⟩)/√2、S = 1 と 0 が 1/2 ずつ", np.allclose((t10 + s00) / math.sqrt(2), ud) and abs(abs(np.vdot(t10, ud))**2 - 0.5) < 1e-12)
check("5 よくある誤解 (√3/2)² = 3/4、3重項は 1/4", abs((math.sqrt(3) / 2)**2 - 0.75) < 1e-12)
Spm = [np.kron(o1, o2) for o1, o2 in ((sx + 1j * sy, sx - 1j * sy), (sx - 1j * sy, sx + 1j * sy))]
check("5 確認問題5.1(1) S1·S2 = S1zS2z + (S1+S2- + S1-S2+)/2", np.allclose(SdS, np.kron(sz, sz) + (Spm[0] + Spm[1]) / 2))
check("5 確認問題5.1(2)(3) S²|↑↑⟩ = 2ℏ²|↑↑⟩、S²|↑↓⟩ = ℏ²(|↑↓⟩+|↓↑⟩)、S1·S2|↑↓⟩ = −|↑↓⟩/4 + |↓↑⟩/2", np.allclose(S2t @ uu, 2 * uu) and np.allclose(S2t @ ud, ud + du) and np.allclose(SdS @ ud, -0.25 * ud + 0.5 * du))
pl = (up + dn) / math.sqrt(2); mi = (up - dn) / math.sqrt(2)
check("5 確認問題5.2(1) 1重項 = −(|+−⟩ − |−+⟩)/√2", np.allclose(s00, -(np.kron(pl, mi) - np.kron(mi, pl)) / math.sqrt(2)))
A5 = 0.37; ok52 = True
for t in (0.0, 0.8, 2.3, 7.1):
    psi_t = _expm(-1j * A5 * SdS * t) @ ud
    ok52 &= abs(abs(np.vdot(du, psi_t))**2 - math.sin(A5 * t / 2)**2) < 1e-10
check("5 確認問題5.2(2) P(↓↑) = sin²(Aℏt/2)", ok52)
S3 = [sum(np.kron(np.kron(*(([o] + [I2] * 2)[k:] + ([o] + [I2] * 2)[:k])[0:2]), (([o] + [I2] * 2)[k:] + ([o] + [I2] * 2)[:k])[2]) for k in range(3)) for o in (sx, sy, sz)]
ev3 = np.round(np.linalg.eigvalsh(sum(o @ o for o in S3)), 8)
check("5 確認問題5.3 (1) 4+2 = 6、(2) j1 = j2 = 2 で J = 4, 3, 2, 1, 0：9+7+5+3+1 = 25、(3) 3つのスピン：J = 3/2 が1つ（4状態）、1/2 が2つ（4状態）", 4 + 2 == 6 and sum(2 * J_ + 1 for J_ in range(0, 5)) == 25 and list(ev3).count(3.75) == 4 and list(ev3).count(0.75) == 4)

# ===== 第6節 クレブシュ-ゴルダン係数 =====
r2 = math.sqrt(2)
Lz = np.diag([1.0, 0.0, -1.0]); Lp = np.array([[0, r2, 0], [0, 0, r2], [0, 0, 0]]); Lm = Lp.T
Spl = np.array([[0, 1.0], [0, 0]]); Smi = Spl.T; Szz = np.diag([0.5, -0.5])
I3 = np.eye(3)
Jz = np.kron(Lz, I2) + np.kron(I3, Szz); Jp = np.kron(Lp, I2) + np.kron(I3, Spl); Jm = np.kron(Lm, I2) + np.kron(I3, Smi)
Jx = (Jp + Jm) / 2; Jy = (Jp - Jm) / 2j
J2 = Jx @ Jx + Jy @ Jy + Jz @ Jz
def ket(ml, ms):  # ml in (1,0,-1), ms in ('u','d')
    v = np.zeros(6); v[(1 - ml) * 2 + (0 if ms == 'u' else 1)] = 1; return v
s1u, s1d, s0u, s0d, sm1u, sm1d = ket(1, 'u'), ket(1, 'd'), ket(0, 'u'), ket(0, 'd'), ket(-1, 'u'), ket(-1, 'd')
check("6 ステップ3 L_-|1⟩ = √2ℏ|0⟩、J_-|1⟩|↑⟩ = √2ℏ|0⟩|↑⟩ + ℏ|1⟩|↓⟩", np.allclose(Lm @ [1, 0, 0], [0, r2, 0]) and np.allclose(Jm @ s1u, r2 * s0u + s1d))
t32_32 = s1u; t32_12 = Jm @ t32_32 / math.sqrt(3); t32_m12 = Jm @ t32_12 / 2; t32_m32 = Jm @ t32_m12 / math.sqrt(3)
check("6 ステップ3 |3/2,1/2⟩ = √(2/3)|0⟩|↑⟩ + √(1/3)|1⟩|↓⟩、|3/2,−1/2⟩ = √(1/3)|−1⟩|↑⟩ + √(2/3)|0⟩|↓⟩、|3/2,−3/2⟩ = |−1⟩|↓⟩", np.allclose(t32_12, math.sqrt(2 / 3) * s0u + math.sqrt(1 / 3) * s1d) and np.allclose(t32_m12, math.sqrt(1 / 3) * sm1u + math.sqrt(2 / 3) * s0d) and np.allclose(t32_m32, sm1d))
t12_12 = math.sqrt(2 / 3) * s1d - math.sqrt(1 / 3) * s0u; t12_m12 = Jm @ t12_12
check("6 ステップ4 |1/2,1/2⟩ = √(2/3)|1⟩|↓⟩ − √(1/3)|0⟩|↑⟩ は |3/2,1/2⟩ と直交、J_- で |1/2,−1/2⟩ = √(1/3)|0⟩|↓⟩ − √(2/3)|−1⟩|↑⟩", abs(np.dot(t12_12, t32_12)) < 1e-12 and abs(np.dot(t12_12, t12_12) - 1) < 1e-12 and np.allclose(t12_m12, math.sqrt(1 / 3) * s0d - math.sqrt(2 / 3) * sm1u))
okJ2 = all(np.allclose(J2 @ v, 15 / 4 * v) for v in (t32_32, t32_12, t32_m12, t32_m32)) and all(np.allclose(J2 @ v, 3 / 4 * v) for v in (t12_12, t12_m12))
check("6 ステップ3・4 J² の値 15/4（J = 3/2）と 3/4（J = 1/2）", okJ2)
U = np.column_stack([t32_32, t32_12, t12_12, t32_m12, t12_m12, t32_m32])
tab = np.array([[1, 0, 0, 0, 0, 0], [0, math.sqrt(1 / 3), math.sqrt(2 / 3), 0, 0, 0], [0, math.sqrt(2 / 3), -math.sqrt(1 / 3), 0, 0, 0], [0, 0, 0, math.sqrt(2 / 3), math.sqrt(1 / 3), 0], [0, 0, 0, math.sqrt(1 / 3), -math.sqrt(2 / 3), 0], [0, 0, 0, 0, 0, 1]])
check("6 図6.1 係数の表（行 |1↑⟩,|1↓⟩,|0↑⟩,|0↓⟩,|−1↑⟩,|−1↓⟩、列 M の順）", np.allclose(U, tab))
check("6 式を読む・定理 表は直交行列（列も行も正規直交）", np.allclose(tab.T @ tab, np.eye(6)) and np.allclose(tab @ tab.T, np.eye(6)))
okM = True
for col, M in zip(range(6), (1.5, 0.5, 0.5, -0.5, -0.5, -1.5)):
    okM &= np.allclose(Jz @ U[:, col], M * U[:, col])
check("6 式を読む 0でない係数は m_l + m_s = M のものだけ", okM)
check("6 ステップ5 |0⟩|↑⟩ = √(2/3)|3/2,1/2⟩ − √(1/3)|1/2,1/2⟩", np.allclose(math.sqrt(2 / 3) * t32_12 - math.sqrt(1 / 3) * t12_12, s0u))
th_ = sp.symbols('theta', real=True)
Y10s = sp.Rational(3, 1) * sp.cos(th_)**2 / (4 * sp.pi); Y11s = 3 * sp.sin(th_)**2 / (8 * sp.pi)
check("6 例題 (2/3)|Y11|² + (1/3)|Y10|² = 1/(4π)、|3/2,1/2⟩ は (sin²θ + 4cos²θ)/(8π)", zero(sp.Rational(2, 3) * Y11s + sp.Rational(1, 3) * Y10s - 1 / (4 * sp.pi)) and zero(sp.Rational(1, 3) * Y11s + sp.Rational(2, 3) * Y10s - (sp.sin(th_)**2 + 4 * sp.cos(th_)**2) / (8 * sp.pi)))
ph_ = sp.symbols('phi', real=True)
Y11f = -sp.sqrt(sp.Rational(3, 8) / sp.pi) * sp.sin(th_) * sp.exp(sp.I * ph_); Y10f = sp.sqrt(sp.Rational(3, 4) / sp.pi) * sp.cos(th_)
Lminus = lambda f: sp.exp(-sp.I * ph_) * (-sp.diff(f, th_) + sp.I * sp.cos(th_) / sp.sin(th_) * sp.diff(f, ph_))
check("6 思い出そう 球面調和関数の符号で L_-Y11 = √2 Y10（ℏ = 1）", zero(sp.simplify(Lminus(Y11f) - sp.sqrt(2) * Y10f)))
dOm = lambda f: sp.integrate(sp.integrate(f * sp.sin(th_), (th_, 0, sp.pi)), (ph_, 0, 2 * sp.pi))
check("6 確認問題6.2(3) ∫cos²θ dΩ = 4π/3、∫(sin²θ + 4cos²θ)/(8π) dΩ = 1", zero(dOm(sp.cos(th_)**2) - 4 * sp.pi / 3) and zero(dOm((sp.sin(th_)**2 + 4 * sp.cos(th_)**2) / (8 * sp.pi)) - 1))
check("6 確認問題6.1(1)(3) J_-|3/2,1/2⟩ = 2ℏ|3/2,−1/2⟩、J_+|1/2,1/2⟩ = 0", np.allclose(Jm @ t32_12, 2 * t32_m12) and np.allclose(Jp @ t12_12, 0))
pLz = sum(abs(np.dot(v, t32_12))**2 * ml for v, ml in ((s1u, 1), (s1d, 1), (s0u, 0), (s0d, 0), (sm1u, -1), (sm1d, -1)))
pSz = sum(abs(np.dot(v, t32_12))**2 * ms for v, ms in ((s1u, .5), (s1d, -.5), (s0u, .5), (s0d, -.5), (sm1u, .5), (sm1d, -.5)))
check("6 確認問題6.2(1) ⟨L_z⟩ = ℏ/3、⟨S_z⟩ = ℏ/6、和 ℏ/2", abs(pLz - 1 / 3) < 1e-12 and abs(pSz - 1 / 6) < 1e-12)
check("6 確認問題6.2(2) |1⟩|↓⟩ = √(1/3)|3/2,1/2⟩ + √(2/3)|1/2,1/2⟩", np.allclose(math.sqrt(1 / 3) * t32_12 + math.sqrt(2 / 3) * t12_12, s1d))
L1 = [np.kron(Lx_, I3) for Lx_ in ((Lp + Lm) / 2, (Lp - Lm) / 2j, Lz)]; L2 = [np.kron(I3, Lx_) for Lx_ in ((Lp + Lm) / 2, (Lp - Lm) / 2j, Lz)]
Jt = [a + b for a, b in zip(L1, L2)]; Jmm = Jt[0] - 1j * Jt[1]; J2b = sum(o @ o for o in Jt)
k11 = np.zeros(9); k11[0] = 1
k10, k01 = np.zeros(9), np.zeros(9); k10[1] = 1; k01[3] = 1
v21 = Jmm @ k11 / 2; v11 = (k10 - k01) / r2
check("6 確認問題6.3(2) |2,1⟩ = (|1⟩|0⟩ + |0⟩|1⟩)/√2、|1,1⟩ = (|1⟩|0⟩ − |0⟩|1⟩)/√2（J² = 6、2）", np.allclose(v21, (k10 + k01) / r2) and np.allclose(J2b @ v11, 2 * v11) and np.allclose(J2b @ v21, 6 * v21))
LdS = sum(np.kron(a, b) for a, b in zip(((Lp + Lm) / 2, (Lp - Lm) / 2j, Lz), ((Spl + Smi) / 2, (Spl - Smi) / 2j, Szz)))
check("6 確認問題6.3(3) L·S は J = 3/2 で ℏ²/2、J = 1/2 で −ℏ²", all(np.allclose(LdS @ v, 0.5 * v) for v in (t32_32, t32_12, t32_m12, t32_m32)) and all(np.allclose(LdS @ v, -1 * v) for v in (t12_12, t12_m12)))
check("6 確認問題6.3(1) M = 0 のブロック [[1,1],[1,−1]]/√2 は直交行列", np.allclose((np.array([[1, 1], [1, -1]]) / r2) @ (np.array([[1, 1], [1, -1]]) / r2).T, np.eye(2)))

# ===== 第7節 もつれ =====
def spin_dir(th, ph=0.0):
    return np.array([math.cos(th / 2), np.exp(1j * ph) * math.sin(th / 2)])
sig = [np.array([[0, 1], [1, 0]], dtype=complex), np.array([[0, -1j], [1j, 0]]), np.array([[1, 0], [0, -1]], dtype=complex)]
def sdot(v): return sum(c_ * o for c_, o in zip(v, sig))
sing = (np.kron(up, dn) - np.kron(dn, up)) / math.sqrt(2)
ok71 = True
for th, ph in ((0.3, 0.0), (1.1, 2.0), (2.5, -0.7)):
    ca = spin_dir(th, ph); cma = spin_dir(math.pi - th, ph + math.pi)
    v = (np.kron(ca, cma) - np.kron(cma, ca)) / math.sqrt(2)
    ok71 &= abs(abs(np.vdot(v, sing)) - 1) < 1e-12
check("7 ステップ1 (χ_a χ_−a − χ_−a χ_a)/√2 は 1重項と位相だけ違う（3方向）", ok71)
okP = True
for th in (0.0, 0.4, 1.3, 2.2, math.pi):
    a_ = np.array([0, 0, 1.0]); b_ = np.array([math.sin(th), 0, math.cos(th)])
    Pa = [(np.eye(2) + s_ * sdot(a_)) / 2 for s_ in (1, -1)]; Pb = [(np.eye(2) + s_ * sdot(b_)) / 2 for s_ in (1, -1)]
    P = {(i, j): np.vdot(sing, np.kron(Pa[i], Pb[j]) @ sing).real for i in range(2) for j in range(2)}
    okP &= abs(P[(0, 0)] - 0.5 * math.sin(th / 2)**2) < 1e-12 and abs(P[(1, 1)] - 0.5 * math.sin(th / 2)**2) < 1e-12 and abs(P[(0, 1)] - 0.5 * math.cos(th / 2)**2) < 1e-12 and abs(P[(1, 0)] - 0.5 * math.cos(th / 2)**2) < 1e-12
    Ecorr = np.vdot(sing, np.kron(sdot(a_), sdot(b_)) @ sing).real
    okP &= abs(Ecorr + math.cos(th)) < 1e-12 and abs(P[(0, 0)] + P[(1, 0)] - 0.5) < 1e-12 and abs(P[(0, 0)] + P[(0, 1)] - 0.5) < 1e-12
check("7 ステップ2・定理・確認問題7.2(1)(2) P(+,+) = P(−,−) = sin²(θ/2)/2、P(+,−) = cos²(θ/2)/2、E = −cos θ、片方だけは 1/2", okP)
okB = True
for (A_, B_, C_) in __import__('itertools').product([1, -1], repeat=3):
    okB &= abs(A_ * B_ - A_ * C_) <= 1 - B_ * C_ + 1e-12
check("7 ステップ4 ±1 の数で |A_aA_b − A_aA_c| ≤ 1 − A_bA_c（8通り）", okB)
rngB = np.random.default_rng(3); okBell = True
for _ in range(200):
    lam = rngB.normal(size=(6, 3)); p_ = rngB.random(6); p_ /= p_.sum()
    dirs = rngB.normal(size=(3, 3))
    Avals = np.sign(dirs @ lam.T)  # A(direction, λ) = sign(d·λ)
    Ef = lambda i, j: -np.sum(p_ * Avals[i] * Avals[j])
    okBell &= abs(Ef(0, 1) - Ef(0, 2)) <= 1 + Ef(1, 2) + 1e-12
check("7 定理 ベルの不等式（でたらめな指示書の模型 200 通り）", okBell)
Eq = lambda d: -math.cos(math.radians(d)); Em = lambda d: -1 + d / 90
check("7 例題 直線の模型 60°・120°：左辺 2/3 = 右辺 2/3、1重項：左辺 1 > 右辺 1/2", abs(abs(Em(60) - Em(120)) - 2 / 3) < 1e-12 and abs(1 + Em(60) - 2 / 3) < 1e-12 and abs(abs(Eq(60) - Eq(120)) - 1) < 1e-12 and abs(1 + Eq(60) - 0.5) < 1e-12)
phis = np.linspace(0, 2 * math.pi, 200001)[:-1]
okLine = True
for th_d in (30, 60, 100, 150):
    th = math.radians(th_d)
    frac = np.mean(np.sign(np.cos(phis)) != np.sign(np.cos(phis - th)))
    Emodel = np.mean(-np.sign(np.cos(phis)) * np.sign(np.cos(phis - th)))
    okLine &= abs(frac - th_d / 180) < 1e-4 and abs(Emodel - Em(th_d)) < 1e-4
check("7 例題 直線の模型：判定が食い違う割合 θ/180°、E = −1 + θ/90°（数値で平均）", okLine)
f = lambda d: (math.cos(math.radians(d)) - math.cos(math.radians(2 * d))) - (1 - math.cos(math.radians(d)))
check("7 例題・図7.2 平面で b を間に置くと、破れの大きさ（左辺 − 右辺）は 60° で最大 1/2", abs(f(60) - 0.5) < 1e-12 and all(f(60) >= f(d) - 1e-12 for d in range(1, 90)))
gh = (np.kron(up, up) + np.kron(dn, dn)) / math.sqrt(2)
check("7 確認問題7.1(1) 1つめは |+⟩|+⟩（行列式 0）、2つめは行列式 1/2", np.allclose(np.array([1, 1, 1, 1]) / 2, np.kron(pl, pl)) and abs(gh[0] * gh[3] - gh[1] * gh[2] - 0.5) < 1e-12)
check("7 確認問題7.1(2) (|↑↑⟩+|↓↓⟩)/√2 = (|++⟩+|−−⟩)/√2", np.allclose(gh, (np.kron(pl, pl) + np.kron(mi, mi)) / math.sqrt(2)))
amp = [np.vdot(np.kron(u_, v_), sing) for u_ in (up, dn) for v_ in (pl, mi)]
check("7 確認問題7.1(3) 1重項を z と x で測ると 4つとも 1/4、振幅は 1/2, −1/2, −1/2, −1/2、E = 0", np.allclose(amp, [0.5, -0.5, -0.5, -0.5]) and abs(np.vdot(sing, np.kron(sig[2], sig[0]) @ sing)) < 1e-12)
check("7 確認問題7.2(3) 45°・90°：左辺 √2/2 ≈ 0.71 > 右辺 1 − √2/2 ≈ 0.29", abs(abs(Eq(45) - Eq(90)) - math.sqrt(2) / 2) < 1e-12 and abs(1 + Eq(45) - (1 - math.sqrt(2) / 2)) < 1e-12 and round(math.sqrt(2) / 2, 2) == 0.71 and round(1 - math.sqrt(2) / 2, 2) == 0.29)
check("7 確認問題7.3(2) 直線の模型 45°・90°：左辺 1/2 = 右辺 1/2", abs(abs(Em(45) - Em(90)) - 0.5) < 1e-12 and abs(1 + Em(45) - 0.5) < 1e-12)
okmix = True
for th_d in (0, 40, 90, 135):
    th = math.radians(th_d)
    a_ = np.array([1.0, 0, 0]); b_ = np.array([math.cos(th), 0, math.sin(th)])
    acc = 0
    for ph_ in np.linspace(0, 2 * math.pi, 721)[:-1]:
        n_ = np.array([math.cos(ph_), 0, math.sin(ph_)])
        th_n = math.acos(np.clip(n_[2], -1, 1)); azi = math.atan2(n_[1], n_[0])
        cn = spin_dir(th_n, azi); cmn = spin_dir(math.pi - th_n, azi + math.pi)
        st_ = np.kron(cn, cmn)
        acc += np.vdot(st_, np.kron(sdot(a_), sdot(b_)) @ st_).real
    okmix &= abs(acc / 720 + math.cos(th) / 2) < 1e-9
check("7 確認問題7.3(3)・よくある誤解 χ_n χ_−n を平面で一様に混ぜると E = −cos θ / 2（E(a,a) = −1/2）", okmix)

# ===== 入口テスト =====
Lm1 = np.array([[0, 0, 0], [r2, 0, 0], [0, r2, 0]])  # 基底 m = 1, 0, −1
check("入口1(1) L_-|1,1⟩ = √2ℏ|1,0⟩、L_-|1,0⟩ = √2ℏ|1,−1⟩", np.allclose(Lm1 @ [1, 0, 0], [0, r2, 0]) and np.allclose(Lm1 @ [0, 1, 0], [0, 0, r2]))
Lx1 = (Lp + Lm) / 2; Ly1 = (Lp - Lm) / 2j
check("入口1(2) L² = L_-L_+ + L_z² + ℏL_z（l = 1 の行列で）", np.allclose(Lx1 @ Lx1 + Ly1 @ Ly1 + Lz @ Lz, Lm @ Lp + Lz @ Lz + Lz))
check("入口1(3) l = 1/2 の L_+ = ℏ[[0,1],[0,0]]（係数 √((1/2+1/2)(1/2−1/2+1)) = 1）", math.sqrt((0.5 + 0.5) * (0.5 - 0.5 + 1)) == 1.0)
check("入口2(1)(2) [[0,1],[1,0]] の固有値 ±1、[[1,i],[−i,1]] はエルミートで固有値 0, 2", np.allclose(np.linalg.eigvalsh([[0, 1], [1, 0]]), [-1, 1]) and np.allclose(np.array([[1, 1j], [-1j, 1]]).conj().T, [[1, 1j], [-1j, 1]]) and np.allclose(np.linalg.eigvalsh(np.array([[1, 1j], [-1j, 1]])), [0, 2]))
check("入口3(1) 確率 1/5、4/5", abs(abs(1 / math.sqrt(5))**2 - 0.2) < 1e-12 and abs(abs(2j / math.sqrt(5))**2 - 0.8) < 1e-12)
_rv = np.array([0.7, -0.2, 0.4]); _vv = np.array([0.1, 0.9, -0.3]); _q, _m = -1.0, 2.5
check("入口4(1) 電荷 −e の円運動：μ = (q/2) r×v = −(e/2m) L（L = m r×v。μ は L と逆向き）", np.allclose(_q / 2 * np.cross(_rv, _vv), -(1.0 / (2 * _m)) * (_m * np.cross(_rv, _vv))))
check("入口4(2) 2μB = 2 × 9.27e-24 × 0.50 J ≈ 5.79e-5 eV", rel(2 * 9.27e-24 * 0.5 / 1.60e-19, 5.79e-5, 0.002))
xx = sp.symbols('x', positive=True)
check("入口5(1)(2) ∫_0^{L/2} φ1² = 1/2、∫_0^L φ1φ2 = 0", zero(sp.integrate((2 / Ls) * sp.sin(sp.pi * xx / Ls)**2, (xx, 0, Ls / 2)) - sp.Rational(1, 2)) and zero(sp.integrate((2 / Ls) * sp.sin(sp.pi * xx / Ls) * sp.sin(2 * sp.pi * xx / Ls), (xx, 0, Ls))))
check("入口5(3) 周期 2πℏ/(3E1)（E2 − E1 = 3E1）", 2**2 - 1 == 3)

# ===== 到達テスト =====
muB_ = 1.60e-19 * 1.055e-34 / (2 * 9.11e-31)
check("到達1(1) μ_B ≈ 9.26e-24 J/T ≈ 5.79e-5 eV/T", rel(muB_, 9.26e-24, 0.001) and rel(muB_ / 1.60e-19, 5.79e-5, 0.001))
check("到達1(2) B = 0.40 T：ΔE = gμB B ≈ 4.63e-5 eV、f = ΔE/h ≈ 1.1e10 Hz", rel(2.00 * 5.79e-5 * 0.40, 4.63e-5, 0.002) and rel(2.00 * 9.26e-24 * 0.40 / 6.63e-34, 1.1e10, 0.02))
check("到達2(1) σxσy = iσz、σyσx = −iσz", np.allclose(sig[0] @ sig[1], 1j * sig[2]) and np.allclose(sig[1] @ sig[0], -1j * sig[2]))
nn = np.array([0.3, -0.4, math.sqrt(1 - 0.25)])
check("到達2(2) (n·σ)² = I、固有値 ±1", np.allclose(sdot(nn) @ sdot(nn), np.eye(2)) and np.allclose(np.linalg.eigvalsh(sdot(nn)), [-1, 1]))
st2 = np.array([1, 1j]) / math.sqrt(2)
check("到達2(3) (|↑⟩ + i|↓⟩)/√2 で ⟨σ⟩ = (0, 1, 0)", np.allclose([np.vdot(st2, o @ st2).real for o in sig], [0, 1, 0]))
chi60 = spin_dir(math.radians(60), 0)
check("到達2(4) P_+ = (1 + sin60°)/2 ≈ 0.93", abs(np.vdot(chi60, (np.eye(2) + sig[0]) / 2 @ chi60).real - (1 + math.sqrt(3) / 2) / 2) < 1e-12 and round((1 + math.sqrt(3) / 2) / 2, 2) == 0.93)
w0 = 1.7; okp = True
for t in (0.0, 0.5, 1.9):
    psi_ = _expm(-1j * w0 * np.diag([0.5, -0.5]) * t) @ (np.array([1, 1]) / math.sqrt(2))
    okp &= abs(np.vdot(psi_, sig[0] @ psi_).real - math.cos(w0 * t)) < 1e-12 and abs(np.vdot(psi_, sig[1] @ psi_).real - math.sin(w0 * t)) < 1e-12
check("到達3(1) ⟨S_x⟩ = (ℏ/2)cos ω0t、⟨S_y⟩ = (ℏ/2)sin ω0t", okp)
check("到達3(2) 陽子 7.0 T で ≈ 298 MHz、電子 0.35 T で ≈ 9.8 GHz", rel(42.58 * 7.0, 298, 0.002) and rel(2.00 * 9.27e-24 * 0.35 / 6.63e-34, 9.8e9, 0.005))
w1 = 2 * math.pi * 500
check("到達3(3) π/ω1 = 1.0 ms、Δ = √3ω1 で最大 1/4、π/(2ω1) = 0.50 ms", abs(math.pi / w1 - 1.0e-3) < 1e-12 and abs(w1**2 / (3 * w1**2 + w1**2) - 0.25) < 1e-12 and abs(math.pi / (2 * w1) - 0.5e-3) < 1e-12)
psi4 = np.array([1, 1, 1, -1]) / 2
check("到達4(1) 規格化、行列式 −1/2", abs(np.linalg.norm(psi4) - 1) < 1e-12 and abs(psi4[0] * psi4[3] - psi4[1] * psi4[2] + 0.5) < 1e-12)
check("到達4(2)(3) ↑ のあと粒子2は |+⟩、↓ のあと |−⟩、σz⊗σx の平均 +1", np.allclose(psi4[:2] / np.linalg.norm(psi4[:2]), pl) and np.allclose(psi4[2:] / np.linalg.norm(psi4[2:]), mi) and abs(np.vdot(psi4, np.kron(sig[2], sig[0]) @ psi4).real - 1) < 1e-12)
A_, w_ = 0.8, 0.3
H5 = A_ * SdS + w_ * (St[2])
ev5 = sorted(np.linalg.eigvalsh(H5))
check("到達5(1) エネルギー A/4 + M ω0（M = 1, 0, −1）と −3A/4、交わるのは ω0 = Aℏ", np.allclose(ev5, sorted([A_ / 4 + w_, A_ / 4, A_ / 4 - w_, -3 * A_ / 4])) and abs((A_ / 4 - A_) - (-3 * A_ / 4)) < 1e-12)
def _jmat(j):
    ms = [j - k for k in range(int(round(2 * j)) + 1)]
    n = len(ms); Jz = np.diag(ms).astype(complex); Jp = np.zeros((n, n), dtype=complex)
    for k in range(1, n):
        m_ = ms[k]; Jp[k - 1, k] = math.sqrt(j * (j + 1) - m_ * (m_ + 1))
    Jx = (Jp + Jp.conj().T) / 2; Jy = (Jp - Jp.conj().T) / (2j)
    return Jx, Jy, Jz
_A, _B = _jmat(1.5), _jmat(1)
_J = [np.kron(a_, np.eye(3)) + np.kron(np.eye(4), b_) for a_, b_ in zip(_A, _B)]
_J2 = sum(x @ x for x in _J); _ev = np.round(np.linalg.eigvalsh(_J2).real, 8)
check("到達5(2) 和 J = J1 + J2 も [Jx, Jy] = iJz を満たす（j1 = 3/2、j2 = 1 の行列で）；J = 5/2, 3/2, 1/2 で 6 + 4 + 2 = 12",
      np.allclose(_J[0] @ _J[1] - _J[1] @ _J[0], 1j * _J[2]) and sorted(Counter(_ev).items()) == [(0.75, 2), (3.75, 4), (8.75, 6)])
SW9 = np.zeros((9, 9))
for i1 in range(3):
    for i2 in range(3):
        SW9[i2 * 3 + i1, i1 * 3 + i2] = 1
evJ = np.linalg.eigh(J2b)
okS = True
for val, Jv in ((6, 2), (2, 1), (0, 0)):
    idx = [k for k in range(9) if abs(evJ[0][k] - val) < 1e-9]
    V = evJ[1][:, idx]
    sgn = 1 if Jv != 1 else -1
    okS &= np.allclose(SW9 @ V, sgn * V)
check("到達5(3) スピン1 どうし：J = 2, 0 は入れかえで対称、J = 1 は反対称（対称 6、反対称 3）", okS and np.allclose(SW9 @ Jmm, Jmm @ SW9) and int(round(np.trace((np.eye(9) + SW9) / 2))) == 6)
v10 = Jmm @ v11 / r2
km1 = np.zeros(9); km1[2] = 1; kmm = np.zeros(9); kmm[6] = 1
check("到達6(1) |1,0⟩ = (|1⟩|−1⟩ − |−1⟩|1⟩)/√2", np.allclose(v10, (km1 - kmm) / r2))
check("到達6(2) |3/2,−1/2⟩ で S_z = +ℏ/2 の確率 1/3", abs(abs(np.dot(sm1u, t32_m12))**2 - 1 / 3) < 1e-12)
MuOp = np.kron(Lz, I2) + 2 * np.kron(I3, Szz)
vals6 = [np.dot(v, MuOp @ v) for v in (t32_32, t32_12, t12_12)]
check("到達6(3) ⟨L_z + 2S_z⟩/ℏ = 2, 2/3, 1/3、M で割ると 4/3, 4/3, 2/3", np.allclose(vals6, [2, 2 / 3, 1 / 3]) and np.allclose([vals6[0] / 1.5, vals6[1] / 0.5, vals6[2] / 0.5], [4 / 3, 4 / 3, 2 / 3]))
t0 = (np.kron(up, dn) + np.kron(dn, up)) / math.sqrt(2)
check("到達7(1) (|↑↓⟩+|↓↑⟩)/√2 = (|++⟩ − |−−⟩)/√2、相関 z で −1、x で +1", np.allclose(t0, (np.kron(pl, pl) - np.kron(mi, mi)) / math.sqrt(2)) and abs(np.vdot(t0, np.kron(sig[2], sig[2]) @ t0).real + 1) < 1e-12 and abs(np.vdot(t0, np.kron(sig[0], sig[0]) @ t0).real - 1) < 1e-12)
check("到達7(2) 0°・30°・60°：左辺 ≈ 0.37 > 右辺 ≈ 0.13", round(abs(Eq(30) - Eq(60)), 2) == 0.37 and round(1 + Eq(30), 2) == 0.13)
check("到達7(3) 導出の要：±1 の数で |A_aA_b − A_aA_c| = |A_b − A_c| = 1 − A_bA_c（8通り）", all(abs(a_ * b_ - a_ * c_) == abs(b_ - c_) == 1 - b_ * c_ for a_, b_, c_ in itertools.product([1, -1], repeat=3)))
check("到達7(4) 粒子2の +1 の確率は 1/2（測らないときも）", abs(np.vdot(sing, np.kron(np.eye(2), (np.eye(2) + sig[0]) / 2) @ sing).real - 0.5) < 1e-12)

# ===== 審査（第42巻、役1〜6）の案で変わった問題 =====
_sx, _sy, _sz = sig
check("2 確認問題2.1(1) σyσz = iσx、[σx, σy] = 2iσz、{σx, σy} = 0",
      np.allclose(_sy @ _sz, 1j * _sx) and np.allclose(_sx @ _sy - _sy @ _sx, 2j * _sz) and np.allclose(_sx @ _sy + _sy @ _sx, 0))
okR = True
for al in (0.3, 1.1, 2.7):
    R_ = _expm(-1j * al * _sz / 2)
    okR &= np.allclose(R_ @ _sy @ R_.conj().T, math.cos(al) * _sy - math.sin(al) * _sx)
    U_ = _expm(-1j * (-al) * _sz / 2)  # U = R(−ωt)、ωt = al
    okR &= np.allclose(U_ @ (math.cos(al) * _sx + math.sin(al) * _sy) @ U_.conj().T, _sx)
check("3 確認問題3.2(1) R(α)σy R(α)† = cos α σy − sin α σx、U = R(−ωt) で U(cos ωt Sx + sin ωt Sy)U† = Sx", okR)
_S1 = [np.kron(o / 2, np.eye(2)) for o in sig]; _S2 = [np.kron(np.eye(2), o / 2) for o in sig]
_D = [a_ - b_ for a_, b_ in zip(_S1, _S2)]
_cD = _D[0] @ _D[1] - _D[1] @ _D[0]
check("5 確認問題5.1(4) 差 D = S1 − S2：[Dx, Dy] = iℏ(S1z + S2z) ≠ iℏ Dz（交換関係を満たさない）",
      np.allclose(_cD, 1j * (_S1[2] + _S2[2])) and not np.allclose(_cD, 1j * _D[2]))
rngE = np.random.default_rng(7); okE = True
for _ in range(300):
    n_ = 5; p_ = rngE.random(n_); p_ /= p_.sum()
    Aa, Ab, Ac = (rngE.choice([1, -1], size=n_) for _ in range(3))
    E_ = lambda X, Y: -np.sum(p_ * X * Y)  # B = −A の模型
    okE &= abs(E_(Aa, Ab) + E_(Aa, Ac)) <= 1 - E_(Ab, Ac) + 1e-12
check("7 確認問題7.3(2) |A_b + A_c| = 1 + A_bA_c（±1）と、模型での |E(a,b) + E(a,c)| ≤ 1 − E(b,c)（300 通り）",
      all(abs(b_ + c_) == 1 + b_ * c_ for b_, c_ in itertools.product([1, -1], repeat=2)) and okE)
okBA = True
for _ in range(200):
    n_ = 4; p_ = rngE.random(n_); p_ /= p_.sum()
    Aa = rngE.choice([1, -1], size=n_); Ba = -Aa.copy()
    k_ = rngE.integers(n_); Ba2 = Ba.copy(); Ba2[k_] = Aa[k_]
    okBA &= abs(np.sum(p_ * Aa * Ba) + 1) < 1e-12 and np.sum(p_ * Aa * Ba2) > -1 + 1e-12
check("7 確認問題7.3(1) E(a,a) = Σp A B = −1 なら、p > 0 のすべてで B = −A（1つでも B = A なら E(a,a) > −1）", okBA)
check("到達6(2) |3/2, −1/2⟩ に |1⟩|↓⟩ の項はない（M = 1 − 1/2 = 1/2 ≠ −1/2）", abs(np.dot(s1d, t32_m12)) < 1e-12)

print("すべて OK" if ok_all else "NG があります")
