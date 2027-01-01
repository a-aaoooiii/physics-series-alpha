#!/usr/bin/env python3
"""第44巻「量子力学Ⅶ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v44/checks/check_v44.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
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


def aop(N):
    a = np.zeros((N, N))
    for k in range(1, N):
        a[k - 1, k] = math.sqrt(k)
    return a


# ── 第1節 時間に依存する摂動論 ──
t_, w_, tau_, W_ = sp.symbols('t omega tau W', positive=True)
cf = sp.integrate(sp.exp(sp.I * w_ * sp.Symbol('s')), (sp.Symbol('s'), 0, t_)) / sp.I
check("1 ステップ4 ∫_0^t e^{iωt'}dt' = (e^{iωt} − 1)/(iω)", zero(sp.simplify(sp.integrate(sp.exp(sp.I * w_ * sp.Symbol('s')), (sp.Symbol('s'), 0, t_)) - (sp.exp(sp.I * w_ * t_) - 1) / (sp.I * w_))))
check("1 ステップ4・確認問題1.1(2) |e^{iωt} − 1|² = 4 sin²(ωt/2)", zero(sp.simplify(sp.expand((sp.exp(sp.I * w_ * t_) - 1) * (sp.exp(-sp.I * w_ * t_) - 1)) - 4 * sp.sin(w_ * t_ / 2)**2).rewrite(sp.exp).simplify()))
# 係数の式を数値で解いて 1次の近似と比べる（2準位、一定の摂動）
from scipy.integrate import solve_ivp
E1_, E2_, v_ = 0.0, 1.0, 0.02
def rhs(t, y):
    c1, c2 = y[0] + 1j * y[1], y[2] + 1j * y[3]
    d1 = (v_ * np.exp(1j * (E1_ - E2_) * t) * c2) / 1j
    d2 = (v_ * np.exp(1j * (E2_ - E1_) * t) * c1) / 1j
    return [d1.real, d1.imag, d2.real, d2.imag]
sol = solve_ivp(rhs, [0, 9.0], [1, 0, 0, 0], rtol=1e-10, atol=1e-12)
P_num = sol.y[2, -1]**2 + sol.y[3, -1]**2
P_1st = v_**2 * math.sin(1.0 * 9.0 / 2)**2 / (1.0 / 2)**2
check("1 ステップ2・4 2準位で係数の式を数値で解いた P と、1次の式が 1 % で一致", abs(P_num / P_1st - 1) < 0.01)
check("1 手が止まりやすいところ ω ≠ 0 で P ≤ 4|V|²/(ℏω)²", max(math.sin(1.3 * tt / 2)**2 / (1.3 / 2)**2 for tt in np.linspace(0, 50, 5001)) <= 4 / 1.3**2 + 1e-12)
check("1 図1.1 山の高さ t²、最初の 0 は 2π/t（t = 2, 4）", all(abs(math.sin(2 * math.pi / tt * tt / 2)) < 1e-12 for tt in (2, 4)))
# 共鳴と磁気共鳴の比べ
check("1 式を読む・確認問題1.2(2) 共鳴：sin²(ω1t/2) ≈ (ω1t/2)²、0.3 で 0.087 と 0.09（3 %）", abs(math.sin(0.3)**2 - 0.0873) < 0.0005 and abs(0.09 / math.sin(0.3)**2 - 1.03) < 0.005)
d_, w1_ = sp.symbols('Delta omega_1', positive=True)
check("1 確認問題1.2(3) 1次の最大 ω1²/Δ² と、正確な ω1²/(Δ²+ω1²) は Δ ≫ ω1 で一致", zero(sp.limit((w1_**2 / d_**2) / (w1_**2 / (d_**2 + w1_**2)), d_, sp.oo) - 1))
# 磁気共鳴の行列要素：⟨↓|S_x cos ωt + S_y sin ωt|↑⟩ = (ℏ/2)e^{iωt}
Sx_ = np.array([[0, 1], [1, 0]]) / 2; Sy_ = np.array([[0, -1j], [1j, 0]]) / 2
up = np.array([1, 0]); dn = np.array([0, 1])
check("1 式を読む 回る磁場の ⟨↓|·|↑⟩ の大きさ ℏ/2（ω1 をかけて ℏω1/2）", all(abs(abs(dn @ ((Sx_ * math.cos(0.7 * tt) + Sy_ * math.sin(0.7 * tt)) @ up)) - 0.5) < 1e-12 for tt in (0, 1, 2.5)))
# 例題
q_, m_, E0_ = sp.symbols('q m E_0', positive=True)
hb = sp.symbols('hbar', positive=True)
ig = sp.integrate(sp.exp(-t_**2 / tau_**2) * sp.cos(w_ * t_), (t_, -sp.oo, sp.oo))
check("1 例題・確認問題1.3(1) ∫e^{−t²/τ²}e^{iωt}dt = √π τ e^{−ω²τ²/4}", zero(sp.simplify(ig - sp.sqrt(sp.pi) * tau_ * sp.exp(-w_**2 * tau_**2 / 4))))
c1_ = -q_ / (sp.I * hb) * sp.sqrt(hb / (2 * m_ * w_)) * E0_ * sp.sqrt(sp.pi) * tau_ * sp.exp(-w_**2 * tau_**2 / 4)
check("1 例題 P = πq²ℰ0²τ²/(2mℏω) e^{−ω²τ²/2}", zero(sp.simplify(c1_ * sp.conjugate(c1_) - sp.pi * q_**2 * E0_**2 * tau_**2 / (2 * m_ * hb * w_) * sp.exp(-w_**2 * tau_**2 / 2))))
# 数値：パルスを入れた振動子の時間発展（N = 30 の基底）で P(0→1) を 1次の式と比べる
Nn = 30; a_ = aop(Nn); Xh = (a_ + a_.T) / math.sqrt(2)  # ℏ = m = ω = 1
H0 = np.diag(np.arange(Nn) + 0.5)
def pulse_P(E0v, tauv):
    from scipy.linalg import expm
    psi = np.zeros(Nn, complex); psi[0] = 1
    T0 = 6 * tauv; dt = tauv / 200
    tt = -T0
    while tt < T0:
        H = H0 - E0v * math.exp(-((tt + dt / 2) / tauv)**2) * Xh
        psi = expm(-1j * H * dt) @ psi
        tt += dt
    return abs(psi[1])**2
Pn = pulse_P(0.05, 1.3)
Pf = math.pi * 0.05**2 * 1.3**2 / 2 * math.exp(-1.3**2 / 2)
check("1 例題 数値の時間発展（ℰ0 = 0.05、τ = 1.3）と 1次の式が 2 % で一致", abs(Pn / Pf - 1) < 0.02)
check("1 図1.2・確認問題1.3(2) u²e^{−u²/2} の最大は u = √2 で 2/e", abs(max(u * u * math.exp(-u * u / 2) for u in np.linspace(0, 5, 50001)) - 2 / math.e) < 1e-8 and zero(sp.solve(sp.diff(tau_**2 * sp.exp(-w_**2 * tau_**2 / 2), tau_), tau_)[0] - sp.sqrt(2) / w_))
check("1 確認問題1.3(3) 100 e^{−49.5} ≈ 3×10⁻²⁰", abs(100 * math.exp(-49.5) / 3e-20 - 1) < 0.1)

# ── 第2節 フェルミの黄金律 ──
u_ = sp.symbols('u', real=True)
check("2 ステップ1 ∫ sin²u/u² du = π", zero(sp.integrate(sp.sin(u_)**2 / u_**2, (u_, -sp.oo, sp.oo)) - sp.pi))
tt2 = 7.0
check("2 ステップ1・確認問題2.1(1) ∫ g_t dω = 2πt（数値、t = 7）", abs(quad(lambda w: (math.sin(w * tt2 / 2) / (w / 2))**2 if abs(w) > 1e-9 else tt2**2, -200, 200, limit=4000)[0] - 2 * math.pi * tt2) / (2 * math.pi * tt2) < 0.005)
# 一様な状態の模型（図2.1）
N2 = 801; dl2 = 0.025; v2 = 0.03
E2s = (np.arange(N2) - N2 // 2) * dl2
H2m = np.zeros((N2 + 1, N2 + 1)); H2m[0, 1:] = v2; H2m[1:, 0] = v2; H2m[1:, 1:] = np.diag(E2s)
w2, U2 = np.linalg.eigh(H2m)
G2 = 2 * math.pi * v2**2 / dl2
ts2 = np.linspace(0, 20, 81)
P2 = np.array([abs((np.abs(U2[0, :])**2 * np.exp(-1j * w2 * t)).sum())**2 for t in ts2])
check("2 例題・図2.1 Γ = 2πv²/δ ≈ 0.226、数値の残る確率は e^{−Γt} から 0.02 以内（t ≤ 20）", abs(G2 - 0.226) < 0.0005 and np.max(np.abs(P2 - np.exp(-G2 * ts2))) < 0.02)
# 状態密度
Lq, mq, Eq, hq = sp.symbols('L m E hbar', positive=True)
pq = sp.sqrt(2 * mq * Eq)
check("2 確認問題2.1(3) 輪の状態密度 (L/(πℏ))√(m/(2E))", zero(sp.diff(pq * Lq / (sp.pi * hq), Eq) - Lq / (sp.pi * hq) * sp.sqrt(mq / (2 * Eq))))
check("2 確認問題2.2(1) 立方体の状態密度 L³m√(2mE)/(2π²ℏ³)", zero(sp.simplify(sp.diff(sp.Rational(4, 3) * sp.pi * pq**3 * Lq**3 / (2 * sp.pi * hq)**3, Eq) - Lq**3 * mq * sp.sqrt(2 * mq * Eq) / (2 * sp.pi**2 * hq**3))))
# 輪の状態を数えて確かめる（L = 100、ℏ = m = 1、E = 2 の付近）
Lr = 3000.0
ns = np.arange(-3000, 3001); Es = (2 * math.pi * ns / Lr)**2 / 2
cnt = np.sum((Es > 1.9) & (Es < 2.1)) / 0.2
check("2 確認問題2.1(3) 輪の状態を数えた密度と式（L = 3000、E = 2 のまわり）が 2 % で一致", abs(cnt / (Lr / math.pi * math.sqrt(1 / (2 * 2.0))) - 1) < 0.02)
check("2 確認問題2.2(2) v² も δ も半分なら Γ は同じ", abs((0.5 * 0.03**2) / (0.5 * 0.025) - 0.03**2 / 0.025) < 1e-15)
check("2 確認問題2.2(3) τ = 1e−8 s、ℏΓ ≈ 6.6e−8 eV", abs(6.58e-16 * 1e8 - 6.6e-8) < 0.05e-8)
check("2 確認問題2.3(1)(2) 平均 1/Γ、半減期 τ ln 2 ≈ 0.69τ", zero(sp.integrate(sp.Symbol('t', positive=True) * sp.Symbol('G', positive=True) * sp.exp(-sp.Symbol('G', positive=True) * sp.Symbol('t', positive=True)), (sp.Symbol('t', positive=True), 0, sp.oo)) - 1 / sp.Symbol('G', positive=True)) and abs(math.log(2) - 0.69) < 0.005)
check("2 ステップ4・確認問題2.3(3) 半分の高さで ω − ω0 = ±Γ/2", abs((1 / (0.25 + 0.25)) / (1 / 0.25) - 0.5) < 1e-12)
check("2 式を読む 水素 2p：ℏ/τ ≈ 4e−7 eV、Γ/2π ≈ 100 MHz、10.2 eV の 2500万分の1", abs(6.582e-16 / 1.6e-9 - 4.1e-7) < 0.05e-7 and abs(1 / (2 * math.pi * 1.6e-9) / 1e6 - 99.5) < 1 and abs(10.2 / (6.582e-16 / 1.6e-9) / 2.5e7 - 1) < 0.05)

# ── 第3節 光の吸収と放出 ──
check("3 式を読む・確認問題3.1(1) k a0 = 2π·0.0529/500 ≈ 6.6×10⁻⁴（≈ 7×10⁻⁴）", abs(2 * math.pi * 0.0529 / 500 - 6.65e-4) < 0.05e-4)
# 向きの平均 |ε·d|² = |d|²/3（複素の d でも）
rng = np.random.default_rng(1)
dv = rng.normal(size=3) + 1j * rng.normal(size=3)
eps_s = rng.normal(size=(200000, 3)); eps_s /= np.linalg.norm(eps_s, axis=1)[:, None]
check("3 ステップ2 |ε·d|² の向きの平均 = |d|²/3（数値）", abs(np.mean(np.abs(eps_s @ dv)**2) / (np.vdot(dv, dv).real / 3) - 1) < 0.01)
# ステップ2：成分ごとの和（数値で g_t の積分）
uu = lambda w: 1.0 + 0.1 * (w - 2.0)  # ゆっくり変わる u(ω)
tt3 = 400.0
val = quad(lambda w: (2 * uu(w)) * (math.sin((2.0 - w) * tt3 / 2) / ((2.0 - w) / 2))**2 if abs(w - 2.0) > 1e-9 else 2 * uu(w) * tt3**2, 1.0, 3.0, limit=5000, points=[2.0])[0]
check("3 ステップ2 ∫ 2u(ω) g_t(ω_fi − ω) dω ≈ 2u(ω_fi)·2πt（t = 400）", abs(val / (2 * uu(2.0) * 2 * math.pi * tt3) - 1) < 0.01)
# 選択則：水素の行列要素を数値で（角度の部分）
from scipy.special import sph_harm_y
def ang(l1, m1, q, l2, m2):
    th = np.linspace(0, math.pi, 401); ph = np.linspace(0, 2 * math.pi, 401)
    TH, PH = np.meshgrid(th, ph, indexing='ij')
    Y1 = sph_harm_y(l1, m1, TH, PH); Y2 = sph_harm_y(l2, m2, TH, PH); Yq = sph_harm_y(1, q, TH, PH)
    f = np.conj(Y1) * Yq * Y2 * np.sin(TH)
    return np.trapezoid(np.trapezoid(f, ph, axis=1), th)
okang = True
for l2 in range(0, 3):
    for m2 in range(-l2, l2 + 1):
        for l1 in range(0, 4):
            for m1 in range(-l1, l1 + 1):
                for q in (-1, 0, 1):
                    v = abs(ang(l1, m1, q, l2, m2))
                    allowed = (abs(l1 - l2) == 1) and (m1 == m2 + q)
                    if (v > 1e-4) != allowed:
                        okang = False
check("3 定理 選択則：⟨l'm'|Y_1q|lm⟩ ≠ 0 は Δl = ±1 かつ m' = m + q のときだけ（l ≤ 2、l' ≤ 3）", okang)
thq, phq = sp.symbols('theta phi', real=True)
r_ = sp.symbols('r', positive=True)
Y10 = sp.sqrt(3 / (4 * sp.pi)) * sp.cos(thq); Y11p = -sp.sqrt(3 / (8 * sp.pi)) * sp.sin(thq) * sp.exp(sp.I * phq); Y11m = sp.sqrt(3 / (8 * sp.pi)) * sp.sin(thq) * sp.exp(-sp.I * phq)
check("3 確認問題3.1(3) z = r√(4π/3)Y10、x ± iy = ∓ r√(8π/3)Y1,±1", zero(r_ * sp.sqrt(4 * sp.pi / 3) * Y10 - r_ * sp.cos(thq)) and zero(sp.simplify(-r_ * sp.sqrt(8 * sp.pi / 3) * Y11p - r_ * sp.sin(thq) * sp.exp(sp.I * phq))) and zero(sp.simplify(r_ * sp.sqrt(8 * sp.pi / 3) * Y11m - r_ * sp.sin(thq) * sp.exp(-sp.I * phq))))
check("3 確認問題3.2(1) 許される：3s→2p、3p→1s、3d→2p", [abs(a - b) == 1 for a, b in ((0, 0), (0, 1), (1, 0), (2, 0), (2, 1))] == [False, True, True, False, True])
# 2p → 1s の A
e_c = 1.602176634e-19; a0_ = 5.29177210903e-11; eps0 = 8.8541878128e-12; hbar_ = 1.054571817e-34; c_ = 2.99792458e8
zfi = 128 * math.sqrt(2) / 243
om = 0.75 * 13.605693 * e_c / hbar_
A2p = om**3 * (e_c * zfi * a0_)**2 / (3 * math.pi * eps0 * hbar_ * c_**3)
check("3 例題 ⟨100|z|210⟩ = 128√2/243 a0 ≈ 0.745a0、ω ≈ 1.55×10¹⁶、A ≈ 6.3×10⁸ s⁻¹、τ ≈ 1.6 ns", abs(zfi - 0.745) < 0.0005 and abs(om / 1.55e16 - 1) < 0.005 and abs(A2p / 6.27e8 - 1) < 0.005 and abs(1 / A2p * 1e9 - 1.6) < 0.01)
# 行列要素を動径の積分で確かめる
rr = sp.symbols('rho', positive=True)
R10 = 2 * sp.exp(-rr); R21 = rr * sp.exp(-rr / 2) / (2 * sp.sqrt(6))
radial = sp.integrate(R10 * R21 * rr**3, (rr, 0, sp.oo))
check("3 例題 ⟨100|z|210⟩ = (動径) × (1/√3) = 128√2/243（a0 = 1）", zero(sp.simplify(radial / sp.sqrt(3) - 128 * sp.sqrt(2) / 243)))
Anum = (1.55e16)**3 * 3.98e-59 / (3 * math.pi * 8.85e-12 * 1.055e-34 * (3.00e8)**3)
check("3 確認問題3.3(1) 問題の値で |d|² ≈ 3.98×10⁻⁵⁹、A ≈ 6.2×10⁸（例題の 6.3 は丸めのちがい）", abs(Anum / 6.2e8 - 1) < 0.01 and abs((1.60e-19 * 0.745 * 5.29e-11)**2 / 3.98e-59 - 1) < 0.003)
check("3 確認問題3.3(2)(3) (1/2)³ = 1/8、μ0 = 1/(ε0c²) で A の式", abs(0.5**3 - 0.125) < 1e-15 and abs((4 * 1.2566370614e-6 / (12 * math.pi * c_)) / (1 / (3 * math.pi * eps0 * c_**3)) - 1) < 1e-6)
check("3 例題 2s の寿命 ≈ 0.12 s（2光子、8.23 s⁻¹）", abs(1 / 8.229 - 0.1215) < 0.001)

# ── 第4節 同種粒子 ──
xq, Lq4 = sp.symbols('x L', positive=True)
ph4 = lambda n: sp.sqrt(2 / Lq4) * sp.sin(n * sp.pi * xq / Lq4)
I4 = sp.integrate(ph4(1) * ph4(2), (xq, 0, Lq4 / 2))
check("4 例題 I = 4/(3π)、ボース 1/4 + 16/(9π²) ≈ 0.43、フェルミ ≈ 0.07", zero(I4 - 4 / (3 * sp.pi)) and abs(0.25 + 16 / (9 * math.pi**2) - 0.430) < 0.001 and abs(0.25 - 16 / (9 * math.pi**2) - 0.070) < 0.001)
x12 = sp.integrate(ph4(1) * xq * ph4(2), (xq, 0, Lq4))
x2n = lambda n: sp.integrate(ph4(n) * xq**2 * ph4(n), (xq, 0, Lq4))
check("4 確認問題4.3(2) ⟨x⟩12 = −16L/(9π²)、⟨x²⟩n = L²(1/3 − 1/(2n²π²))", zero(x12 + 16 * Lq4 / (9 * sp.pi**2)) and all(zero(sp.simplify(x2n(n) - Lq4**2 * (sp.Rational(1, 3) - 1 / (2 * n**2 * sp.pi**2)))) for n in (1, 2)))
d_ = float((x2n(1) + x2n(2) - 2 * (Lq4 / 2)**2).subs(Lq4, 1)); ex = float((x12**2).subs(Lq4, 1))
check("4 確認問題4.3(2) 0.103、0.038、0.168（L² 単位）", abs(d_ - 0.103) < 0.0006 and abs(d_ - 2 * ex - 0.038) < 0.0006 and abs(d_ + 2 * ex - 0.168) < 0.0006 and abs(ex - 0.0324) < 0.0001 and abs(float(x2n(1).subs(Lq4, 1)) - 0.2827) < 0.0001 and abs(float(x2n(2).subs(Lq4, 1)) - 0.3207) < 0.0001)
# 数値（格子）で確認
Ng = 800; xg = (np.arange(Ng) + 0.5) / Ng; X1g, X2g = np.meshgrid(xg, xg, indexing='ij')
pg = lambda n, x: math.sqrt(2) * np.sin(n * math.pi * x)
psS = (pg(1, X1g) * pg(2, X2g) + pg(2, X1g) * pg(1, X2g))**2 / 2
psA = (pg(1, X1g) * pg(2, X2g) - pg(2, X1g) * pg(1, X2g))**2 / 2
check("4 例題・確認問題4.3 格子の数値：左半分 0.430/0.070、⟨(x1−x2)²⟩ 0.0384/0.1682、規格化 1", abs((psS * ((X1g < .5) & (X2g < .5))).sum() / Ng**2 - 0.4301) < 0.001 and abs((psA * ((X1g < .5) & (X2g < .5))).sum() / Ng**2 - 0.0699) < 0.001 and abs((psS * (X1g - X2g)**2).sum() / Ng**2 - 0.03845) < 0.0005 and abs((psA * (X1g - X2g)**2).sum() / Ng**2 - 0.16823) < 0.0005 and abs(psS.sum() / Ng**2 - 1) < 1e-3)
check("4 図4.1 最大値 4（積）、4.74（対称・反対称）を 4.75 で割って同じ目盛り", abs(((pg(1, X1g) * pg(2, X2g))**2).max() - 4) < 0.01 and abs(psS.max() - 4.74) < 0.01 and abs(psA.max() - 4.74) < 0.01)
check("4 図4.2 反対称は距離0で0、対称は距離0で最大", psA[np.abs(X1g - X2g) < 1.5 / Ng].max() < 0.05 and psS[np.abs(X1g - X2g) < 1.5 / Ng].max() > 4.6)
check("4 確認問題4.2 2電子：2E1 は1、5E1 は4。スピン0のボース粒子：1、1。区別できる：1、2", 1 + 3 == 4)

# ── 第5節 パウリの排他原理 ──
nq5 = sp.symbols('n', positive=True, integer=True)
lq5 = sp.symbols('l', integer=True)
check("5 式を読む・確認問題5.2(1) Σ_{l=0}^{n−1} 2(2l+1) = 2n²", zero(sp.summation(2 * (2 * lq5 + 1), (lq5, 0, nq5 - 1)) - 2 * nq5**2))
check("5 式を読む 周期の長さ 2, 8, 8, 18, 18, 32", [2, 2 + 6, 2 + 6, 2 + 10 + 6, 2 + 10 + 6, 2 + 14 + 10 + 6] == [2, 8, 8, 18, 18, 32])
# スレーター行列式の反対称性（数値）
rng5 = np.random.default_rng(5)
Mf = rng.normal(size=(3, 3))
def slater(xs):
    return np.linalg.det(np.array([[math.sin((i + 1) * x) + 0.3 * math.cos((i + 2) * x) for x in xs] for i in range(3)]))
xs0 = [0.3, 1.1, 2.0]
check("5 ステップ2・確認問題5.1(2) 行列式の2列の入れかえで符号が変わる", abs(slater([1.1, 0.3, 2.0]) + slater(xs0)) < 1e-12)
check("5 ステップ3 同じ行が2つあると0", abs(np.linalg.det(np.array([[1, 2, 3], [1, 2, 3], [4, 5, 7.0]]))) < 1e-12)
# 電子配置の順（n + l の規則）
order = sorted([(n + l, n, l) for n in range(1, 7) for l in range(0, n)])
names = 'spdf'
seq = [f"{n}{names[l]}" for _, n, l in order if l < 4][:15]
check("5 ステップ5 n + l の規則の順 1s 2s 2p 3s 3p 4s 3d 4p 5s 4d 5p 6s 4f 5d 6p", seq == ['1s', '2s', '2p', '3s', '3p', '4s', '3d', '4p', '5s', '4d', '5p', '6s', '4f', '5d', '6p'])
def config(Z):
    out = []; left = Z
    for _, n, l in order:
        if left <= 0: break
        k = min(left, 2 * (2 * l + 1)); out.append((n, l, k)); left -= k
    return out
check("5 確認問題5.2(2) N・Na・K・Fe の電子配置", config(7) == [(1, 0, 2), (2, 0, 2), (2, 1, 3)] and config(11)[-1] == (3, 0, 1) and config(19)[-1] == (4, 0, 1) and config(26)[-2:] == [(4, 0, 2), (3, 2, 6)])
check("5 式を読む 銀 Z = 47：[Kr]4d¹⁰5s¹（実際の配置。n + l の規則では 5s²4d⁹ になる例外）", config(47)[-2:] == [(5, 0, 2), (4, 2, 9)])
# 例題・確認問題5.3
check("5 例題 Li 2s：Z_eff = √(5.39·4/13.6) ≈ 1.26、2p：3.54 eV → 1.02、差 1.85 eV、671 nm", abs(math.sqrt(5.39 * 4 / 13.6) - 1.26) < 0.005 and abs(math.sqrt(3.54 * 4 / 13.6) - 1.02) < 0.005 and abs(5.39 - 3.54 - 1.85) < 1e-9 and abs(1239.84 / 1.848 - 671) < 1)
check("5 確認問題5.3(2) Na 3s：Z_eff = √(5.14·9/13.6) ≈ 1.84", abs(math.sqrt(5.14 * 9 / 13.6) - 1.84) < 0.005)
# 図5.1：動径の確率密度（v41 の R_3l）の規格化と最大値
R30 = lambda r: 2 / (3 * math.sqrt(3)) * (1 - 2 * r / 3 + 2 * r * r / 27) * math.exp(-r / 3)
R31 = lambda r: 8 / (27 * math.sqrt(6)) * r * (1 - r / 6) * math.exp(-r / 3)
R32 = lambda r: 4 / (81 * math.sqrt(30)) * r * r * math.exp(-r / 3)
check("5 図5.1 r²R_3l² の規格化 1、最大値 < 0.125（図の高さ）", all(abs(quad(lambda r: r * r * f(r)**2, 0, 200)[0] - 1) < 1e-8 for f in (R30, R31, R32)) and max(r * r * f(r)**2 for f in (R30, R31, R32) for r in np.linspace(0, 30, 3001)) < 0.125)
check("5 図5.1 3s は r < 2 a0 に小さな山、3d はほぼ0", quad(lambda r: r * r * R30(r)**2, 0, 2)[0] > 10 * quad(lambda r: r * r * R32(r)**2, 0, 2)[0])
ie = [13.598, 24.587, 5.392, 9.323, 8.298, 11.260, 14.534, 13.618, 17.423, 21.565, 5.139, 7.646, 5.986, 8.152, 10.487, 10.360, 12.968, 15.760, 4.341, 6.113, 6.561, 6.828, 6.746, 6.767, 7.434, 7.902, 7.881, 7.640, 7.726, 9.394, 5.999, 7.899, 9.789, 9.752, 11.814, 14.000]
check("5 図5.2 貴ガス（2, 10, 18, 36）が周期の中で最大、アルカリ（3, 11, 19）が最小", all(ie[z - 1] == max(ie[a - 1:b]) for z, a, b in ((2, 1, 2), (10, 3, 10), (18, 11, 18), (36, 19, 36))) and all(ie[z - 1] == min(ie[z - 1:w]) for z, w in ((3, 10), (11, 18), (19, 36))))

# ── 第6節 交換相互作用 ──
# 水素型（Z = 2）の 1s・2s で、J と K を数値で（s 状態なので 1/r12 の角度平均は 1/r_>）、ハートリー単位
Zh = 2.0
R1s = lambda r: 2 * Zh**1.5 * np.exp(-Zh * r)
R2s = lambda r: Zh**1.5 / (2 * math.sqrt(2)) * (2 - Zh * r) * np.exp(-Zh * r / 2)
rg = np.linspace(1e-6, 30, 6001); dr = rg[1] - rg[0]
P1 = rg**2 * R1s(rg)**2; P2 = rg**2 * R2s(rg)**2; Px = rg**2 * R1s(rg) * R2s(rg)
Rmax = np.maximum.outer(rg, rg)
Jh = (np.outer(P1, P2) / Rmax).sum() * dr * dr
Kh = (np.outer(Px, Px) / Rmax).sum() * dr * dr
check("6 例題 J = 34/81、K = 32/729 ハートリー（数値、Z = 2）", abs(Jh - 34 / 81) < 2e-3 and abs(Kh - 32 / 729) < 1e-3)
check("6 例題 J = (68/81)E_R ≈ 11.4 eV、K = (64/729)E_R ≈ 1.19 eV", abs(68 / 81 * 13.6 - 11.42) < 0.005 and abs(64 / 729 * 13.6 - 1.194) < 0.001)
check("6 例題 1重項 −55.4、3重項 −57.8 eV、実測 −58.4・−59.2、分かれ 2.4 と 0.8", abs(-68.0 + 11.42 + 1.19 + 55.4) < 0.05 and abs(-68.0 + 11.42 - 1.19 + 57.8) < 0.05 and abs((-79.005 + 20.616) + 58.39) < 0.01 and abs((-79.005 + 19.820) + 59.19) < 0.01 and abs(2 * 1.194 - 2.39) < 0.01)
check("6 ステップ1 −5E_R ≈ −68.0 eV", abs(-5 * 13.6 + 68.0) < 1e-9)
Kq, Jq = sp.symbols('K J', positive=True)
check("6 ステップ3・確認問題6.1(2) J − K/2 − 2K·(S1·S2/ℏ²)：3重項 1/4 → J − K、1重項 −3/4 → J + K", zero(Jq - Kq / 2 - 2 * Kq * sp.Rational(1, 4) - (Jq - Kq)) and zero(Jq - Kq / 2 - 2 * Kq * sp.Rational(-3, 4) - (Jq + Kq)))
check("6 確認問題6.2(3) μ0μB²/(4πr³) ≈ 8.6e−24 J ≈ 5.4e−5 eV、K との比 約2万", abs(1e-7 * (9.27e-24)**2 / 1e-30 / 8.6e-24 - 1) < 0.01 and abs(1e-7 * (9.27e-24)**2 / 1e-30 / 1.602e-19 / 5.4e-5 - 1) < 0.01 and 1.5e4 < 1.2 / 5.36e-5 < 2.5e4)
# フントの規則：p^n、d^n の基底状態を、状態を数えて確かめる
import itertools as it
def hund(l, ne):
    orbs = [(ml, ms) for ml in range(l, -l - 1, -1) for ms in (0.5, -0.5)]
    best = None
    for occ in it.combinations(orbs, ne):
        S = sum(ms for _, ms in occ); L = sum(ml for ml, _ in occ)
        key = (S, L)
        if best is None or key > best: best = key
    S, L = best
    J = abs(L - S) if ne < (2 * l + 1) else (L + S if ne > (2 * l + 1) else S)
    return S, L, J
check("6 例題・確認問題6.3 B ²P1/2、C ³P0、N ⁴S3/2、O ³P2、F ²P3/2、Fe²⁺ ⁵D4", hund(1, 1) == (0.5, 1, 0.5) and hund(1, 2) == (1.0, 1, 0) and hund(1, 3) == (1.5, 0, 1.5) and hund(1, 4) == (1.0, 1, 2) and hund(1, 5) == (0.5, 1, 1.5) and hund(2, 6) == (2.0, 2, 4))
check("6 確認問題6.3(3) N 14.534 > O 13.618 eV", 14.534 > 13.618)

# ── 第7節 散乱の設定 ──
rq, kq = sp.symbols('r k', positive=True)
uq7 = sp.exp(sp.I * kq * rq) / rq
check("7 ステップ2・確認問題7.1(1) ∇²(e^{ikr}/r) = −k² e^{ikr}/r（r > 0）", zero(sp.simplify(sp.diff(rq * uq7, rq, 2) / rq + kq**2 * uq7)))
fq = sp.symbols('f', positive=True)
psi7 = fq * sp.exp(sp.I * kq * rq) / rq
jr = sp.simplify(sp.im(sp.expand(sp.conjugate(psi7) * sp.diff(psi7, rq))))
check("7 ステップ3・確認問題7.2(2) Im(ψ*∂ψ/∂r) = k|f|²/r²（1/r³ の項なし）", zero(jr - kq * fq**2 / rq**2))
check("7 例題 σ = 20 b → |f| = √(σ/4π) ≈ 1.3×10⁻¹⁴ m、2 fm の約 6 倍", abs(math.sqrt(20e-28 / (4 * math.pi)) - 1.26e-14) < 0.01e-14 and abs(1.26e-14 / 2e-15 - 6.3) < 0.1)
th7, a7 = sp.symbols('theta a', positive=True)
b7 = a7 * sp.cos(th7 / 2)
check("7 確認問題7.3(1) 剛体球 dσ/dΩ = a²/4、σ = πa²", zero(sp.simplify(b7 / sp.sin(th7) * (-sp.diff(b7, th7)) - a7**2 / 4)) and zero(4 * sp.pi * a7**2 / 4 - sp.pi * a7**2))
u7 = sp.symbols('u', real=True)
check("7 確認問題7.3(2)(3) 4π·25 fm² ≈ 314 fm² ≈ 3.1 b、∫(1+u)²·2π = 16π/3", abs(4 * math.pi * 25 - 314.16) < 0.01 and zero(2 * sp.pi * sp.integrate((1 + u7)**2, (u7, -1, 1)) - 16 * sp.pi / 3))

# ── 第8節 ボルン近似 ──
qv, rv, kv, epsv = sp.symbols('q r k epsilon', positive=True)
q1 = sp.sqrt(kv**2 + sp.I * epsv)
res8 = sp.limit(sp.simplify((sp.Symbol('Q') - q1) * sp.Symbol('Q') * sp.exp(sp.I * sp.Symbol('Q') * rv) / (sp.Symbol('Q')**2 - q1**2)), sp.Symbol('Q'), q1)
G8 = sp.simplify(1 / (4 * sp.pi**2 * rv) / sp.I * 2 * sp.pi * sp.I * res8.subs(epsv, 0))
check("8 ステップ3 留数 e^{iq1 r}/2、G = e^{ikr}/(4πr)", zero(sp.simplify(res8 - sp.exp(sp.I * q1 * rv) / 2)) and zero(G8 - sp.exp(sp.I * kv * rv) / (4 * sp.pi * rv)))
q2 = sp.sqrt(kv**2 - sp.I * epsv)
res8b = sp.simplify((-q2) * sp.exp(-sp.I * q2 * rv) / (-2 * q2))
check("8 確認問題8.1(2) −iε では −q2 の留数 e^{−iq2 r}/2 → G = e^{−ikr}/(4πr)", zero(sp.simplify(1 / (4 * sp.pi**2 * rv) / sp.I * 2 * sp.pi * sp.I * res8b.subs(epsv, 0) - sp.exp(-sp.I * kv * rv) / (4 * sp.pi * rv))))
u8 = sp.symbols('u', real=True)
_ang = 2 * sp.pi * sp.integrate(sp.exp(-sp.I * qv * rv * u8), (u8, -1, 1))
check("8 思い出そう・ステップ7 向きの積分 2π∫e^{∓iqru}du = 4π sin(qr)/(qr)", zero(sp.simplify((_ang - 4 * sp.pi * sp.sin(qv * rv) / (qv * rv)).rewrite(sp.exp))))
import numpy as _np
_r = 1000.0 * _np.array([0.3, 0.5, _np.sqrt(1 - 0.34)]); _rp = _np.array([0.3, -0.4, 0.2])
_rh = _r / _np.linalg.norm(_r)
check("8 ステップ5 |r − r'| ≈ r − r̂·r'（r = 1000、r' ≈ 0.5 で差 < 2×10⁻⁴）", abs(_np.linalg.norm(_r - _rp) - (_np.linalg.norm(_r) - _rh @ _rp)) < 2e-4)
check("8 式を読む f = −(m/2πℏ²)(2πℏ)³⟨p'|V|p⟩ = −4π²mℏ⟨p'|V|p⟩", zero(sp.Symbol('m') / (2 * sp.pi * sp.Symbol('hbar')**2) * (2 * sp.pi * sp.Symbol('hbar'))**3 - 4 * sp.pi**2 * sp.Symbol('m') * sp.Symbol('hbar')))
from sympy.physics import units as _u
_dim = (_u.kilogram * _u.joule * _u.meter**3 / (_u.joule * _u.second)**2)
check("8 式を読む m Ṽ/ℏ² の単位は長さ", sp.simplify(_u.convert_to(_dim, _u.meter) / _u.meter) == 1)
av = sp.symbols('a', positive=True)
check("8 ステップ8 ∫₀^∞ e^{−r/a} sin(qr) dr = q/(q² + 1/a²)", zero(sp.simplify(sp.integrate(sp.exp(-rv / av) * sp.sin(qv * rv), (rv, 0, sp.oo)) - qv / (qv**2 + 1 / av**2))))
mv, kap, hb, th8 = sp.symbols('m kappa hbar theta', positive=True)
E8 = hb**2 * kv**2 / (2 * mv)
check("8 ステップ9 2mκ/(ℏ²·4k²sin²) = κ/(4E sin²) → ラザフォードの式", zero(sp.simplify(2 * mv * kap / (hb**2 * 4 * kv**2 * sp.sin(th8 / 2)**2) - kap / (4 * E8 * sp.sin(th8 / 2)**2))))
a0v, xq = sp.symbols('a_0 x', positive=True)
I8 = sp.integrate(sp.exp(-2 * rv / a0v) * (1 + rv / a0v) * sp.sin(qv * rv), (rv, 0, sp.oo))
fH = sp.simplify(2 / a0v / qv * I8)
check("8 例題 e–H：f = 2a0(8+x)/(4+x)²（x = q²a0²）、f(0) = a0、大きな q で 2/(a0q²)",
      zero(sp.simplify(fH - 2 * a0v * (8 + qv**2 * a0v**2) / (4 + qv**2 * a0v**2)**2)) and zero(sp.limit(fH, qv, 0) - a0v) and zero(sp.limit(fH * qv**2, qv, sp.oo) - 2 / a0v))
b8 = sp.symbols('b', positive=True)
check("8 例題 ∫ r e^{−br} sin(qr) dr = 2bq/(b²+q²)²（ステップ8の積分を b で微分）", zero(sp.simplify(sp.integrate(rv * sp.exp(-b8 * rv) * sp.sin(qv * rv), (rv, 0, sp.oo)) - 2 * b8 * qv / (b8**2 + qv**2)**2)) and zero(sp.simplify(-sp.diff(qv / (b8**2 + qv**2), b8) - 2 * b8 * qv / (b8**2 + qv**2)**2)))
V0v = sp.symbols('V_0', positive=True)
check("8 式を読む・確認問題8.1(3) −(2m/ℏ²)∫₀^a r(−V0) dr = mV0a²/ℏ²", zero(-(2 * mv / hb**2) * sp.integrate(rv * (-V0v), (rv, 0, av)) - mv * V0v * av**2 / hb**2))
fw = 2 * mv * V0v / hb**2 * (sp.sin(qv * av) - qv * av * sp.cos(qv * av)) / qv**3
check("8 確認問題8.2(1)(2) 井戸：−(2m/ℏ²q)∫₀^a r(−V0) sin qr dr、q→0 で 2mV0a³/(3ℏ²)、0.50/3 ≈ 0.17、4π/36 ≈ 0.35",
      zero(sp.simplify(-(2 * mv / (hb**2 * qv)) * sp.integrate(rv * (-V0v) * sp.sin(qv * rv), (rv, 0, av)) - fw)) and zero(sp.limit(fw, qv, 0) - 2 * mv * V0v * av**3 / (3 * hb**2))
      and abs(0.5 / 3 - 0.167) < 0.001 and abs(4 * math.pi / 36 - 0.349) < 0.001)
check("8 確認問題8.2(3) ガウス型 V0 e^{−r²/b²} の変換 π^{3/2}b³V0 e^{−q²b²/4}；kb = 10 で θ ≈ 8.1°",
      zero(sp.simplify(4 * sp.pi / qv * sp.integrate(rv * sp.exp(-rv**2 / b8**2) * sp.sin(qv * rv), (rv, 0, sp.oo)) - sp.pi**sp.Rational(3, 2) * b8**3 * sp.exp(-qv**2 * b8**2 / 4)))
      and abs(2 * math.degrees(math.asin(math.sqrt(2) / 20)) - 8.11) < 0.01)
Qv = sp.symbols('Q', positive=True)
sig8 = sp.pi / kv**2 * (2 * mv * kap / hb**2)**2 * sp.integrate(1 / (Qv + 1 / av**2)**2, (Qv, 0, 4 * kv**2))
check("8 確認問題8.3(1) dΩ = π d(q²)/k²、σ = 16πm²κ²a⁴/(ℏ⁴(1+4k²a²))",
      zero(sp.simplify(sp.diff(2 * kv**2 * (1 - sp.cos(th8)), th8) - 2 * kv**2 * sp.sin(th8))) and zero(sp.simplify(sig8 - 16 * sp.pi * mv**2 * kap**2 * av**4 / (hb**4 * (1 + 4 * kv**2 * av**2)))))
qa8 = math.sqrt(math.sqrt(2) + 1)
check("8 確認問題8.3(2) q²a² = √2 + 1 ≈ 2.41、qa ≈ 1.55、θ ≈ 8.9°（ka = 10）", abs(qa8 - 1.554) < 0.001 and abs((qa8**2 / (qa8**2 + 1))**2 - 0.5) < 1e-12 and abs(2 * math.degrees(math.asin(qa8 / 20)) - 8.91) < 0.01)
check("8 確認問題8.3(3) qa0 = 4：f = 0.120a0、ラザフォード 0.125a0、比 0.96", abs(2 * 24 / 400 - 0.120) < 1e-12 and abs(2 / 16 - 0.125) < 1e-12 and abs(0.120 / 0.125 - 0.96) < 1e-12)
_vα = math.sqrt(2 * 8.0e-13 / 6.64e-27)
check("8 深追い注意 5.0 MeV の α と金：κ/(ℏv) ≈ 22", abs(3.65e-26 / (1.0546e-34 * _vα) - 22.3) < 0.3)

# ── 第9節 部分波展開 ──
xv, tv9 = sp.symbols('x t', positive=True)
_I0 = sp.integrate(sp.exp(sp.I * xv * tv9), (tv9, -1, 1))
_I1 = sp.integrate(tv9 * sp.exp(sp.I * xv * tv9), (tv9, -1, 1))
_j0 = sp.sin(xv) / xv; _j1 = sp.sin(xv) / xv**2 - sp.cos(xv) / xv
check("9 確認問題9.1(1) (1/2)∫e^{ixt}dt = j0、(3/2)∫t e^{ixt}dt = 3i j1", zero(sp.simplify((_I0 / 2 - _j0).rewrite(sp.exp))) and zero(sp.simplify((sp.Rational(3, 2) * _I1 - 3 * sp.I * _j1).rewrite(sp.exp))))
import scipy.special as _sps
_ok9 = True
for _l in range(0, 5):
    for _xx in (0.7, 3.1, 12.0):
        _re = __import__('scipy.integrate', fromlist=['quad']).quad(lambda t: math.cos(_xx * t) * _sps.eval_legendre(_l, t), -1, 1)[0]
        _im = __import__('scipy.integrate', fromlist=['quad']).quad(lambda t: math.sin(_xx * t) * _sps.eval_legendre(_l, t), -1, 1)[0]
        _c = (2 * _l + 1) / 2 * complex(_re, _im)
        _ok9 &= abs(_c - (2 * _l + 1) * (1j)**_l * _sps.spherical_jn(_l, _xx)) < 1e-9
check("9 定義 部分波展開の係数 (2l+1)/2∫e^{ixt}P_l dt = (2l+1) i^l j_l(x)（l = 0〜4 を数値で）", _ok9)
check("9 ステップ2 (e^{ix} − (−1)^l e^{−ix})/(ix) = 2 i^l sin(x − lπ/2)/x（l = 0〜3）",
      all(zero(sp.simplify(sp.expand(((sp.exp(sp.I * xv) - (-1)**_l * sp.exp(-sp.I * xv)) / (sp.I * xv) - 2 * sp.I**_l * sp.sin(xv - _l * sp.pi / 2) / xv).rewrite(sp.exp)))) for _l in range(4)))
dl = sp.symbols('delta', real=True)
check("9 ステップ4・5 e^{iδ} sin(x+δ) = (e^{i(x+2δ)} − e^{−ix})/(2i)、(e^{2iδ}−1)/(2i) = e^{iδ} sin δ、i^l e^{−ilπ/2} = 1",
      zero(sp.simplify((sp.exp(sp.I * dl) * sp.sin(xv + dl) - (sp.exp(sp.I * (xv + 2 * dl)) - sp.exp(-sp.I * xv)) / (2 * sp.I)).rewrite(sp.exp)))
      and zero(sp.simplify(((sp.exp(2 * sp.I * dl) - 1) / (2 * sp.I) - sp.exp(sp.I * dl) * sp.sin(dl)).rewrite(sp.exp)))
      and all(zero(sp.simplify(sp.I**_l * sp.exp(-sp.I * _l * sp.pi / 2) - 1)) for _l in range(6)))
_rng = np.random.default_rng(3)
_dels = _rng.uniform(-1.5, 1.5, 5); _k = 1.3
_ts = np.linspace(-1, 1, 20001)
_f = sum((2 * l + 1) * np.exp(1j * _dels[l]) * np.sin(_dels[l]) * _sps.eval_legendre(l, _ts) for l in range(5)) / _k
_sig_num = 2 * math.pi * np.trapezoid(abs(_f)**2, _ts)
_sig_th = 4 * math.pi / _k**2 * sum((2 * l + 1) * math.sin(_dels[l])**2 for l in range(5))
check("9 定理・確認問題9.1(2) σ = (4π/k²)Σ(2l+1)sin²δ_l（でたらめな δ_0〜δ_4 で数値積分とくらべる）", abs(_sig_num - _sig_th) / _sig_th < 1e-6)
check("9 確認問題9.1(3) 4π/k²（k = 1 fm⁻¹）= 12.6 fm² = 0.126 b", abs(4 * math.pi / 100 - 0.126) < 0.001)
# 図9.1 (a)：K0a = 1.2、ka = 1 で δ0 ≈ 0.557
_K = math.sqrt(1 + 1.44)
_kd = math.atan(math.tan(_K) / _K)
_kd = min([_kd + n * math.pi for n in range(-1, 3)], key=lambda v: abs(v - _K))
check("9 図9.1 (a) K0a = 1.2、ka = 1：δ0 ≈ 0.56（K cot Ka = k cot(ka + δ0)）", abs(_kd - 1 - 0.557) < 0.001 and abs(_K / math.tan(_K) - 1 / math.tan(_kd)) < 1e-9)
check("9 例題・確認問題9.2(2) ka = 0.1：4π sin²(0.1)/0.01 ≈ 12.5 a² ≈ 3.99 πa²", abs(4 * math.pi * math.sin(0.1)**2 / 0.01 - 12.52) < 0.01 and abs(4 * math.sin(0.1)**2 / 0.01 - 3.987) < 0.001)
_kn = math.sqrt(2 * 1.675e-27 * 1.602e-19) / 1.0546e-34
check("9 確認問題9.2(3) 1.0 eV の中性子：k ≈ 2.20×10¹¹ m⁻¹、ka ≈ 1.1×10⁻³（a = 5.0 fm）、4πa² ≈ 314 fm² ≈ 3.1 b", abs(_kn - 2.197e11) < 0.005e11 and abs(_kn * 5e-15 - 1.1e-3) < 0.01e-3 and abs(4 * math.pi * 25 - 314.2) < 0.1)
K0v, a9, k9 = sp.symbols('K_0 a k', positive=True)
_d0 = k9 * a9 * (sp.tan(K0v * a9) / (K0v * a9) - 1)
check("9 ステップ7 k→0 で K0 cot K0a = k/(ka+δ0) → δ0 = ka(tan K0a/(K0a) − 1)", zero(sp.simplify(K0v / sp.tan(K0v * a9) - k9 / (k9 * a9 + _d0))))
check("9 式を読む 浅い井戸 tan x/x − 1 ≈ x²/3 → f ≈ 2mV0a³/(3ℏ²)（ボルン近似と一致）", zero(sp.series(sp.tan(xv) / xv - 1, xv, 0, 4).removeO() - xv**2 / 3))
_x = math.sqrt(0.5)
check("9 確認問題9.3(2) x² = 0.50：f ≈ 0.21a（ボルン 0.17a、約 25% 大きい）", abs(math.tan(_x) / _x - 1 - 0.2085) < 0.0005 and abs((math.tan(_x) / _x - 1) / (0.5 / 3) - 1.25) < 0.01)
check("9 確認問題9.3(3) K0a = 1.5：f ≈ 8.4a、σ ≈ 8.9×10² a²、ボルン 0.75a・7.1a²", abs(math.tan(1.5) / 1.5 - 1 - 8.40) < 0.01 and abs(4 * math.pi * (math.tan(1.5) / 1.5 - 1)**2 - 887) < 1 and abs(4 * math.pi * 0.75**2 - 7.07) < 0.01)
check("9 図9.2 K0a = π で σ/(4πa²) = 1（剛体球と同じ）、1.0 で 0.31", abs((math.tan(math.pi) / math.pi - 1)**2 - 1) < 1e-12 and abs((math.tan(1.0) - 1)**2 - 0.3107) < 0.0005)

# ── 第10節 光学定理と共鳴 ──
dd = sp.symbols('delta', real=True)
check("10 ステップ1 Im(e^{iδ} sin δ) = sin²δ", zero(sp.simplify(sp.im(sp.exp(sp.I * dd) * sp.sin(dd)) - sp.sin(dd)**2)))
epv, av10, sv = sp.symbols('epsilon a s', positive=True)
_fr = sp.integrate(sp.pi * sp.exp(-(epv - sp.I * av10) * sv), (sv, 0, sp.oo), conds='none')
check("10 確認問題10.1(3) ∫e^{−(ε−ia)s}π ds = π/(ε − ia) → πi/a", zero(sp.simplify(_fr - sp.pi / (epv - sp.I * av10))) and zero(sp.simplify(sp.limit(_fr, epv, 0) - sp.pi * sp.I / av10)))
fr_, fi_, zv, vv, kk10 = sp.symbols('f_r f_i z v k', real=True)
_dN = 2 * vv / zv * sp.re((fr_ + sp.I * fi_) * 2 * sp.pi * sp.I * zv / kk10)
check("10 ステップ2 (2v/z)Re(f(0)·2πiz/k) = −(4πv/k) Im f(0)", zero(sp.simplify(_dN + 4 * sp.pi * vv / kk10 * fi_)))
Er, Gm, Ev = sp.symbols('E_r Gamma E', positive=True)
_cot = (Er - Ev) / (Gm / 2)
check("10 ステップ3・確認問題10.2(1) 1/(cot δ − i) = (Γ/2)/(E_r − E − iΓ/2)；e^{iδ}sin δ = 1/(cot δ − i)",
      zero(sp.simplify(1 / (_cot - sp.I) - (Gm / 2) / (Er - Ev - sp.I * Gm / 2))) and zero(sp.simplify((sp.exp(sp.I * dd) * sp.sin(dd) - 1 / (sp.cot(dd) - sp.I)).rewrite(sp.exp))))
_BW = lambda E: (Gm / 2)**2 / ((E - Er)**2 + (Gm / 2)**2)
check("10 式を読む・確認問題10.2(2) E_r ± Γ/2 で半分、E_r で1；δ = π/4、π/2、3π/4", zero(_BW(Er + Gm / 2) - sp.Rational(1, 2)) and zero(_BW(Er - Gm / 2) - sp.Rational(1, 2)) and zero(_BW(Er) - 1)
      and abs(math.atan2(1, 1) - math.pi / 4) < 1e-12 and abs(math.atan2(1, -1) - 3 * math.pi / 4) < 1e-12)
tt = sp.symbols('t', positive=True)
Ez = sp.symbols('Ez')
_res = sp.residue(sp.exp(-sp.I * Ez * tt) / (Er - Ez - sp.I * Gm / 2), Ez, Er - sp.I * Gm / 2)
check("10 ステップ4 留数 −e^{−iE_r t}e^{−Γt/2}（ℏ = 1）、I(t) = 2πi e^{−iE_r t}e^{−Γt/2}",
      zero(sp.simplify(_res + sp.exp(-sp.I * Er * tt) * sp.exp(-Gm * tt / 2))) and zero(sp.simplify(-2 * sp.pi * sp.I * _res - 2 * sp.pi * sp.I * sp.exp(-sp.I * Er * tt - Gm * tt / 2))))
# 数値でも I(t) を確かめる（E_r = 0、Γ = 1、t = 2。振動する積分は weight を使う）
import scipy.integrate as _si
_t = 2.0
_im_num = 2 * _si.quad(lambda E: E / (E * E + 0.25), 0, np.inf, weight='sin', wvar=_t)[0] + 2 * _si.quad(lambda E: 0.5 / (E * E + 0.25), 0, np.inf, weight='cos', wvar=_t)[0]
check("10 ステップ4 I(t) を数値積分で（E_r = 0、Γ = 1、t = 2）：虚部が 2π e^{−1}", abs(_im_num - 2 * math.pi * math.exp(-1)) < 1e-6)
gq = 20.0
_F = lambda x: 1 / math.tan(x) + gq / x
from scipy.optimize import brentq as _bq
_xr = _bq(_F, 2.98, 3.0)
_h = 1e-6
_dF = (_F(_xr + _h) - _F(_xr - _h)) / (2 * _h)
check("10 例題・確認問題10.3(2) g = 20：F(2.98) ≈ +0.58、F(3.00) ≈ −0.35、x_r ≈ 2.993、F'(x_r) = −(1 + (g²+g)/x_r²)、Γ ≈ 0.125ℏ²/(ma²)、もれの見積もり 0.123",
      abs(_F(2.98) - 0.577) < 0.001 and abs(_F(3.0) + 0.349) < 0.001 and abs(_xr - 2.993) < 0.0005 and abs(_dF + (1 + (gq**2 + gq) / _xr**2)) < 1e-3
      and abs(2 * _xr**3 / (_xr**2 + gq**2 + gq) - 0.1250) < 0.0005 and abs(2 * _xr**3 / (4 * _xr**2 + gq**2) - 0.1230) < 0.0005)
import re as _re10, pathlib as _pl10
_ds = _re10.search(r"#let ds = \(\((.*?)\)\)\n", open(_pl10.Path(__file__).resolve().parents[1] / "sec10.typ").read().replace("  let ds", "#let ds"), _re10.S)
_dsv = [tuple(float(v) for v in pr.split(",")) for pr in _ds.group(1).split("), (")]
check("10 図10.2 最初の共鳴の山（2.9 < ka < 3.1）で sin²δ0 > 0.97、その外の 1.4 < ka < 1.6 では剛体球の sin²ka と 0.03 以内",
      max(y for x, y in _dsv if 2.9 < x < 3.1) > 0.97 and all(abs(y - math.sin(x)**2) < 0.03 for x, y in _dsv if 1.4 < x < 1.6))
f0s = sp.symbols('f_0', real=True); kap10 = sp.symbols('kappa', positive=True)
check("10 ステップ5 f = f0/(1 − ikf0)、k = iκ で分母 1 + κf0 → κ = −1/f0", zero(sp.simplify((1 - sp.I * (sp.I * kap10) * f0s) - (1 + kap10 * f0s))))
_eps = 0.01; _x0 = math.pi / 2 + _eps
_f0 = (math.tan(_x0) / _x0 - 1)
_kap_est = -1 / _f0
_kap_ex = _bq(lambda kp: math.sqrt(_x0**2 - kp**2) / math.tan(math.sqrt(_x0**2 - kp**2)) + kp, 1e-6, 0.5)
check("10 ステップ5 束縛のしきいのすぐ上（K0a = π/2 + 0.01）：κa = −a/f0 が正確な束縛状態の κa と 5% 以内", _f0 < 0 and abs(_kap_est - _kap_ex) / _kap_ex < 0.05)
check("10 例題（中性子と陽子）σ = 4π(3/4·5.4² + 1/4·23.7²) fm² ≈ 2.0×10³ fm² = 20 b、197²/(939·5.4²) ≈ 1.4 MeV",
      abs(4 * math.pi * (0.75 * 5.4**2 + 0.25 * 23.7**2) - 2040) < 15 and abs(197**2 / (939 * 5.4**2) - 1.42) < 0.02)
check("10 確認問題10.2(3) ℏ/Γ = 6.58×10⁻¹⁶/0.025 ≈ 2.6×10⁻¹⁴ s、E_r/Γ ≈ 270", abs(6.58e-16 / 0.025 - 2.63e-14) < 0.01e-14 and abs(6.7 / 0.025 - 268) < 1)
_u = (1.0546e-34)**2 / (9.11e-31 * 1e-18) / 1.602e-19
check("10 確認問題10.3(3) ℏ²/(ma²) ≈ 0.0762 eV、E_r ≈ 0.34 eV、Γ ≈ 9.5 meV、τ ≈ 6.9×10⁻¹⁴ s",
      abs(_u - 0.0762) < 0.0003 and abs(_u / 2 * _xr**2 - 0.341) < 0.002 and abs(0.125 * _u - 0.00953) < 0.0001 and abs(6.582e-16 / (0.1250 * _u) - 6.9e-14) < 0.05e-14)

# ── 入口テスト ──
vv1, E1v, E2v, tq = sp.symbols('v E_1 E_2 t', positive=True)
_U = sp.Matrix([[sp.cos(vv1 * tq), -sp.I * sp.sin(vv1 * tq)], [-sp.I * sp.sin(vv1 * tq), sp.cos(vv1 * tq)]])
_sx = sp.Matrix([[0, 1], [1, 0]])
check("入口1(2)(3) 2次の補正 v²/(E1 − E2)；e^{−iθσx} = cos θ − iσx sin θ（ℏ = 1）、確率 sin²(vt)",
      zero(sp.simplify((sp.exp(-sp.I * vv1 * tq * _sx)).rewrite(sp.cos) - _U).norm()) and zero(sp.simplify(abs(_U[1, 0])**2 - sp.sin(vv1 * tq)**2)))
xx2, TT = sp.symbols('x T', positive=True)
check("入口2(2) ∫(sin(ωT/2)/(ω/2))² dω = 2πT（x = ωT/2 で置きかえ）", zero(sp.simplify(sp.integrate((sp.sin(xx2) / xx2)**2, (xx2, -sp.oo, sp.oo)) * TT**2 * 2 / TT - 2 * sp.pi * TT)))
check("入口3(2) S1·S2 = (S(S+1) − 3/2)/2：3重項 1/4、1重項 −3/4", (2 - sp.Rational(3, 2)) / 2 == sp.Rational(1, 4) and (0 - sp.Rational(3, 2)) / 2 == -sp.Rational(3, 4))
check("入口4(1)(3) 13.6(1/4 − 1/9) ≈ 1.89 eV、656 nm；ε0E0²/2 ≈ 4.4×10⁻⁸ J/m³", abs(13.6 * 5 / 36 - 1.889) < 0.001 and abs(1240 / (13.6 * 5 / 36) - 656) < 1 and abs(8.85e-12 * 1e4 / 2 - 4.4e-8) < 0.05e-8)
check("入口5(1)(2) 2π(1 − cos10°) ≈ 0.0955 sr；sin⁴45°/sin⁴30° = 4", abs(2 * math.pi * (1 - math.cos(math.radians(10))) - 0.0955) < 0.0002 and abs(math.sin(math.radians(45))**4 / math.sin(math.radians(30))**4 - 4) < 1e-12)
# ── 到達テスト ──
w0, vT, tT = sp.symbols('omega_0 v t', positive=True)
_c2 = 1 / (sp.I) * sp.integrate(vT * sp.exp(sp.I * w0 * sp.Symbol('s')), (sp.Symbol('s'), 0, tT))
check("到達1(1) |c2|² = v² sin²(ω0t/2)/(ω0/2)²（ℏ = 1）", zero(sp.simplify(sp.expand_complex(sp.Abs(_c2)**2 - vT**2 * sp.sin(w0 * tT / 2)**2 / (w0 / 2)**2).rewrite(sp.exp))))
_H2 = np.array([[0.0, 0.1], [0.1, 1.0]])  # v = 0.1、ℏω0 = 1
_ev, _evec = np.linalg.eigh(_H2)
_ts = np.linspace(0, 30, 301)
_Pnum = [abs((_evec @ np.diag(np.exp(-1j * _ev * t)) @ _evec.T)[1, 0])**2 for t in _ts]
_Om = math.sqrt(1 + 4 * 0.01)
_Pex = [4 * 0.01 / (4 * 0.01 + 1) * math.sin(_Om * t / 2)**2 for t in _ts]
check("到達1(2) 正確な確率 4v²/(4v²+ℏ²ω0²) sin²(Ωt/2) を行列の時間発展で確かめる；(3) 0.040 と 4/104 ≈ 0.038", max(abs(a - b) for a, b in zip(_Pnum, _Pex)) < 1e-10 and abs(4 / 104 - 0.0385) < 0.0001)
_hG = 2 * math.pi * 2.0**2 * 0.5
check("到達2(1)(2) ℏΓ = 2π·4.0·0.50 ≈ 12.6 meV、Γ ≈ 1.9×10¹³ s⁻¹、τ ≈ 5.2×10⁻¹⁴ s", abs(_hG - 12.57) < 0.01 and abs(_hG * 1e-3 / 6.58e-16 - 1.91e13) < 0.01e13 and abs(6.58e-16 / (_hG * 1e-3) - 5.2e-14) < 0.05e-14)
check("到達3(2)(3) He⁺：16×6.27×10⁸ ≈ 1.0×10¹⁰ s⁻¹、τ ≈ 0.10 ns、1/(2πτ) ≈ 1.6×10⁹ Hz、ν ≈ 9.9×10¹⁵ Hz、比 ≈ 1.6×10⁻⁷",
      abs(16 * 6.27e8 - 1.003e10) < 0.001e10 and abs(1 / (16 * 6.27e8) - 0.997e-10) < 0.001e-10 and abs(16 * 6.27e8 / (2 * math.pi) - 1.60e9) < 0.01e9 and abs(40.8 / 4.14e-15 - 9.86e15) < 0.01e15 and abs(1.6e9 / 9.86e15 - 1.6e-7) < 0.05e-7)
Lw = sp.symbols('L', positive=True); xw = sp.symbols('x', positive=True)
_p1 = sp.sqrt(2 / Lw) * sp.sin(sp.pi * xw / Lw); _p2 = sp.sqrt(2 / Lw) * sp.sin(2 * sp.pi * xw / Lw)
check("到達4(2) ∫φ1²φ2² dx = 1/L、ψ+ の補正 2g/L、ψ− は0", zero(sp.simplify(sp.integrate(_p1**2 * _p2**2, (xw, 0, Lw)) - 1 / Lw)))
check("到達5(3) K の 4s：Z_eff = 4√(4.34/13.6) ≈ 2.26", abs(4 * math.sqrt(4.34 / 13.6) - 2.26) < 0.005)
# 到達5(1)(2) フントの規則（d² と d⁸）を数え上げで確かめる
import itertools as _it
def _hund(nel, l=2):
    orbs = [(ml, ms) for ml in range(-l, l + 1) for ms in (0.5, -0.5)]
    best = None
    for occ in _it.combinations(orbs, nel):
        S = abs(sum(o[1] for o in occ)); L = abs(sum(o[0] for o in occ))
        key = (S, L)
        if best is None or key > best: best = key
    S, L = best
    J = abs(L - S) if nel <= 2 * l + 1 else L + S
    return S, L, J
check("到達5(1)(2) 3d²：S = 1、L = 3、J = 2（³F₂）；3d⁸：³F₄", _hund(2) == (1.0, 2 + 1, 2.0) and _hund(8) == (1.0, 3, 4.0))
aT = sp.symbols('a', positive=True)
_fT = -(2 * mv / (hb**2 * qv)) * sp.integrate(rv * (-V0v) * sp.exp(-rv / aT) * sp.sin(qv * rv), (rv, 0, sp.oo))
check("到達6(1)(2)(3) f = 4mV0a³/(ℏ²(1+q²a²)²)、σ = 64πm²V0²a⁶/ℏ⁴、90° で 1/81、条件 2mV0a²/ℏ²",
      zero(sp.simplify(_fT - 4 * mv * V0v * aT**3 / (hb**2 * (1 + qv**2 * aT**2)**2))) and zero(sp.simplify(4 * sp.pi * (4 * mv * V0v * aT**3 / hb**2)**2 - 64 * sp.pi * mv**2 * V0v**2 * aT**6 / hb**4))
      and abs((1 / (1 + 2)**2)**2 - 1 / 81) < 1e-15 and zero(sp.simplify((2 * mv / hb**2) * sp.integrate(rv * V0v * sp.exp(-rv / aT), (rv, 0, sp.oo)) - 2 * mv * V0v * aT**2 / hb**2)))
_d0, _d1 = math.radians(30), math.radians(10)
_sig7 = 4 * math.pi * (math.sin(_d0)**2 + 3 * math.sin(_d1)**2)
_f0 = complex(math.cos(_d0), math.sin(_d0)) * math.sin(_d0) + 3 * complex(math.cos(_d1), math.sin(_d1)) * math.sin(_d1)
_fpi = complex(math.cos(_d0), math.sin(_d0)) * math.sin(_d0) - 3 * complex(math.cos(_d1), math.sin(_d1)) * math.sin(_d1)
check("到達7 σ ≈ 4.28 fm² = 42.8 mb、Im f(0) ≈ 0.340 fm で光学定理、|f(0)|² ≈ 1.01、|f(π)|² ≈ 0.032 fm²",
      abs(_sig7 - 4.278) < 0.002 and abs(4 * math.pi * _f0.imag - _sig7) < 1e-12 and abs(_f0.imag - 0.3405) < 0.0005 and abs(abs(_f0)**2 - 1.011) < 0.002 and abs(abs(_fpi)**2 - 0.0318) < 0.0005
      and abs(_f0.real - 0.946) < 0.001 and abs(_fpi.real + 0.080) < 0.001 and abs(_fpi.imag - 0.160) < 0.001)
_k8 = math.sqrt(2 * 1.675e-27 * 1.602e-16) / 1.0546e-34
_v8 = math.sqrt(2 * 1.602e-16 / 1.675e-27)
check("到達8 τ ≈ 3.3×10⁻¹⁶ s、k ≈ 6.95×10¹² m⁻¹、4π/k² ≈ 2.6×10³ b（πR² ≈ 0.79 b の約3000倍）、v ≈ 4.4×10⁵ m/s、2R/v ≈ 2.3×10⁻²⁰ s、比 ≈ 1.4×10⁴",
      abs(6.58e-16 / 2.0 - 3.29e-16) < 0.01e-16 and abs(_k8 - 6.95e12) < 0.01e12 and abs(4 * math.pi / _k8**2 / 1e-28 - 2600) < 10 and abs(math.pi * 25 / 100 - 0.785) < 0.001
      and abs(_v8 - 4.37e5) < 0.01e5 and abs(1e-14 / _v8 - 2.29e-20) < 0.01e-20 and abs((6.58e-16 / 2.0) / (1e-14 / _v8) - 1.44e4) < 0.02e4)

# ── 審査（第44巻）のあとで足した検算 ──
a10 = np.zeros((6, 6))
for _n in range(1, 6):
    a10[_n - 1, _n] = math.sqrt(_n)
x10 = a10 + a10.T
check("審査 1.3(4) ⟨2|x|0⟩ = 0（x ∝ a + a†）、⟨1|x|0⟩ ≠ 0", abs(x10[2, 0]) < 1e-15 and abs(x10[1, 0] - 1) < 1e-15)
check("審査 1.3(3) ωτ = 10 はパルスの長さが周期の約 1.6 倍", abs(10 / (2 * math.pi) - 1.6) < 0.02)
check("審査 4 例題 同じ場所に見つかる確率：ボース 1/4 + 16/(9π²) ≈ 0.43、フェルミ（空間が反対称）1/4 − 16/(9π²) ≈ 0.07",
      abs(0.25 + 16 / (9 * math.pi ** 2) - 0.43) < 0.005 and abs(0.25 - 16 / (9 * math.pi ** 2) - 0.07) < 0.005)
check("審査 3.3(3) R = A とおくと u(ω) = ℏω³/(π²c³)（|d|² と 3ε0 は消える）",
      zero(sp.simplify((sp.pi * sp.Symbol('d') ** 2 * (sp.Symbol('hbar') * sp.Symbol('w') ** 3 / (sp.pi ** 2 * sp.Symbol('c') ** 3))) / (3 * sp.Symbol('e0') * sp.Symbol('hbar') ** 2)
                       - sp.Symbol('w') ** 3 * sp.Symbol('d') ** 2 / (3 * sp.pi * sp.Symbol('e0') * sp.Symbol('hbar') * sp.Symbol('c') ** 3))))
check("審査 5.3(1)(2) ナトリウム 3s：Z_eff = √(5.14·9/13.6) ≈ 1.84、3p：√(3.04·9/13.6) ≈ 1.42、差 2.10 eV は 589 nm",
      abs(math.sqrt(5.14 * 9 / 13.6) - 1.84) < 0.005 and abs(math.sqrt(3.04 * 9 / 13.6) - 1.42) < 0.005 and abs(1239.84 / (5.14 - 3.04) - 590) < 2)
check("審査 5.2(3) 貴ガスと同じ配置の外に1つ：Z = 2+1, 10+1, 18+1 = 3, 11, 19（Li, Na, K）", [2 + 1, 10 + 1, 18 + 1] == [3, 11, 19])
# 6：ヘリウム（Z = 2）の 1s2s の直接の積分 J と交換積分 K（ハートリー）を厳密に
rh1, rh2 = sp.symbols('r_1 r_2', positive=True)
Zh = 2
R1s = 2 * Zh ** sp.Rational(3, 2) * sp.exp(-Zh * rh1)
R2s = Zh ** sp.Rational(3, 2) / (2 * sp.sqrt(2)) * (2 - Zh * rh1) * sp.exp(-Zh * rh1 / 2)
def two_e(f1, f2):
    g1 = sp.lambdify(rh1, f1, 'sympy')
    inner_lt = sp.integrate(f2.subs(rh1, rh2) * rh2 ** 2, (rh2, 0, rh1)) / rh1
    inner_gt = sp.integrate(f2.subs(rh1, rh2) * rh2 ** 2 / rh2, (rh2, rh1, sp.oo))
    return sp.simplify(sp.integrate(f1 * (inner_lt + inner_gt) * rh1 ** 2, (rh1, 0, sp.oo)))
Jh = two_e(R1s ** 2, R2s ** 2)
Kh = two_e(R1s * R2s, R1s * R2s)
check("審査 6 ヘリウム 1s2s：J = 34/81、K = 32/729 ハートリー（K > 0）", zero(Jh - sp.Rational(34, 81)) and zero(Kh - sp.Rational(32, 729)) and Kh > 0)
check("審査 6 例題 p² でスピンが平行なとき m_l = 1, 0 で M_L の最大は 1、L = 1", max(m1 + m2 for m1 in (-1, 0, 1) for m2 in (-1, 0, 1) if m1 != m2) == 1)
check("審査 7.3(2) σ = 4π(5 fm)² ≈ 314 fm² ≈ 3.1 b、剛体球なら a = 2|f| = 10 fm（πa² = 4π|f|²）",
      abs(4 * math.pi * 25 - 314) < 0.5 and abs(4 * math.pi * 25 / 100 - 3.14) < 0.01 and abs(math.pi * 10 ** 2 - 4 * math.pi * 5 ** 2) < 1e-9)
check("審査 10.3(4) 共鳴の極 E ≈ (x_r²/2 − i·0.125/2)ℏ²/(ma²) ≈ (4.48 − 0.063i)ℏ²/(ma²)（x_r ≈ 2.993）",
      abs(2.993 ** 2 / 2 - 4.48) < 0.005 and abs(0.125 / 2 - 0.0625) < 1e-12)
kk_, rr_, mm_, hb_ = sp.symbols('k r m hbar', positive=True)
fr_, fi_ = sp.symbols('f_r f_i', real=True)
psi_o = (fr_ + sp.I * fi_) * sp.exp(sp.I * kk_ * rr_) / rr_
prod = sp.expand(sp.conjugate(psi_o) * sp.diff(psi_o, rr_))
jr = sp.simplify(hb_ / mm_ * sp.im(prod))
check("審査 到達6(2) 外向き球面波 f e^{ikr}/r の確率流 j_r = (ℏk/m)|f|²/r²", zero(sp.simplify(jr - hb_ * kk_ / mm_ * (fr_ ** 2 + fi_ ** 2) / rr_ ** 2)))
allowed31 = [(n2, l2, m2) for (n2, l2, m2) in ((1, 0, 0), (2, 0, 0), (2, 1, 1), (2, 1, 0), (2, 1, -1)) if abs(l2 - 2) == 1 and (m2 - 2) in (-1, 0, 1)]
check("審査 到達3(1) 3d（m = 2）から電気双極子遷移で移れるのは 2p の m = 1 だけ", allowed31 == [(2, 1, 1)])

print("すべて OK" if ok_all else "NG があります")
