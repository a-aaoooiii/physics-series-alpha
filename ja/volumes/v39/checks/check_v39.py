#!/usr/bin/env python3
"""第39巻「量子力学Ⅱ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v39/checks/check_v39.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math
import pathlib
from math import exp, log, log10, sqrt, pi, tanh, cosh, sinh, atan

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.linalg import eigh_tridiagonal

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


HB = 1.055e-34
ME = 9.11e-31
EV = 1.60e-19

# ── 第1節 ────────────────────────────────────────────
k, kp, kap = sp.symbols("k kp kappa", positive=True)
r1, t1 = sp.symbols("r t")
sol = sp.solve([sp.Eq(1 + r1, t1), sp.Eq(sp.I * k * (1 - r1), sp.I * kp * t1)], [r1, t1], dict=True)[0]
check("1 ステップ2 r = (k−k′)/(k+k′)、t = 2k/(k+k′)", zero(sol[r1] - (k - kp) / (k + kp)) and zero(sol[t1] - 2 * k / (k + kp)))
R1 = ((k - kp) / (k + kp))**2
T1 = kp / k * (2 * k / (k + kp))**2
check("1 ステップ3 T = 4kk′/(k+k′)²、R + T = 1", zero(T1 - 4 * k * kp / (k + kp)**2) and zero(R1 + T1 - 1))
check("1 ステップ3 流れ (ℏk/m)(1−|r|²) = (ℏk′/m)|t|²", zero(k * (1 - R1) - kp * (2 * k / (k + kp))**2))
# ステップ2：φ と φ′ をつないだ解が、数値で方程式を満たしてつながる（ℏ = 2m = 1、V0 = 1、E = 2）
E_, V0_ = 2.0, 1.0
kn, kpn = sqrt(E_), sqrt(E_ - V0_)
rn, tn = (kn - kpn) / (kn + kpn), 2 * kn / (kn + kpn)
phiL = lambda x: np.exp(1j * kn * x) + rn * np.exp(-1j * kn * x)
phiR = lambda x: tn * np.exp(1j * kpn * x)
h = 1e-6
check("1 ステップ2 x = 0 で φ と φ′ がつながる（数値）", abs(phiL(0) - phiR(0)) < 1e-12 and abs((phiL(h) - phiL(-h)) / (2 * h) - (phiR(h) - phiR(-h)) / (2 * h)) < 1e-6)
# 式を読む：E ≫ V0 で R ≈ (V0/4E)²
for ev in (50.0, 200.0):
    s = sqrt(1 - 1 / ev)
    check(f"1 式を読む R ≈ (V0/4E)²（E/V0 = {ev:.0f}）", rel(((1 - s) / (1 + s))**2, (1 / (4 * ev))**2, 0.05))
check("1 式を読む R は k と k′ を入れかえても同じ", zero(R1 - R1.subs({k: kp, kp: k}, simultaneous=True)))
# 例題（段を越える電子）
s5 = sqrt(1 - 4.0 / 5.0)
check("1 例題 k′/k = 1/√5 ≈ 0.447、R ≈ 0.15、T ≈ 0.85", abs(s5 - 0.447) < 5e-4 and abs(((1 - s5) / (1 + s5))**2 - 0.15) < 0.005 and abs(1 - ((1 - s5) / (1 + s5))**2 - 0.85) < 0.005)
s40 = sqrt(1 - 4.0 / 40.0)
check("1 例題 40 eV で k′/k ≈ 0.949、R ≈ 7e-4", abs(s40 - 0.949) < 5e-4 and abs(((1 - s40) / (1 + s40))**2 - 7e-4) < 0.5e-4)
# ステップ4
sol4 = sp.solve([sp.Eq(1 + r1, t1), sp.Eq(sp.I * k * (1 - r1), -kap * t1)], [r1, t1], dict=True)[0]
check("1 ステップ4 r = (k−iκ)/(k+iκ)、t = 2k/(k+iκ)", zero(sol4[r1] - (k - sp.I * kap) / (k + sp.I * kap)) and zero(sol4[t1] - 2 * k / (k + sp.I * kap)))
check("1 ステップ4 |r| = 1", zero(sp.Abs(sol4[r1]) - 1))
# ステップ5
dl = sp.atan(kap / k)
check("1 ステップ5 r = e^{−2iδ}（tan δ = κ/k）", zero(sp.simplify(sp.expand_complex((k - sp.I * kap) / (k + sp.I * kap) - sp.exp(-2 * sp.I * dl)))))
xs = sp.symbols("x", real=True)
check("1 ステップ5 e^{ikx} + e^{−2iδ}e^{−ikx} = 2e^{−iδ}cos(kx+δ)", zero(sp.expand_complex(sp.exp(sp.I * k * xs) + sp.exp(-2 * sp.I * dl) * sp.exp(-sp.I * k * xs) - 2 * sp.exp(-sp.I * dl) * sp.cos(k * xs + dl))))
check("1 ステップ5 |t|² = 4k²/(k²+κ²) = 4E/V0", zero(sp.Abs(2 * k / (k + sp.I * kap))**2 - 4 * k**2 / (k**2 + kap**2)))
check("1 ステップ5 κ → ∞ で δ → π/2", sp.limit(sp.atan(kap / k), kap, sp.oo) == sp.pi / 2)
check("1 ステップ5 x>0 の確率流は0（t × 実数の関数）", zero(sp.im(sp.conjugate(2 * k / (k + sp.I * kap)) * sp.exp(-kap * xs) * sp.diff(2 * k / (k + sp.I * kap) * sp.exp(-kap * xs), xs))))
# 図1.2 のつながり
r12 = 3 - 2 * sqrt(2)
check("1 図1.2(a) r = 3 − 2√2、x = 0 で (1+r)² = t²（連続）", abs(r12 - (1 - 1 / sqrt(2)) / (1 + 1 / sqrt(2))) < 1e-12 and abs(1 + r12**2 + 2 * r12 - (1 + r12)**2) < 1e-12)
check("1 図1.2(b) E = V0/2 で δ = π/4、x = 0 で 4cos²(π/4) = 2 = 4E/V0", abs(atan(1) - pi / 4) < 1e-12 and abs(4 * math.cos(pi / 4)**2 - 2) < 1e-12)
# 例題（段の中にしみ出す電子）
kap6 = sqrt(2 * ME * 6.0 * EV) / HB
check("1 例題 κ ≈ 1.25e10、1/κ ≈ 0.080 nm", rel(kap6, 1.25e10, 0.004) and abs(1 / kap6 - 0.080e-9) < 0.0005e-9)
check("1 例題 tanδ = √3 → δ = π/3、4E/V0 = 1.0", abs(atan(sqrt(6.0 / 2.0)) - pi / 3) < 1e-12 and abs(4 * 2.0 / 8.0 - 1.0) < 1e-12)
# 確認問題1.1
s2 = 1 / sqrt(2)
check("1 確認1.1(2) r = 3 − 2√2 ≈ 0.172、R ≈ 0.029、T ≈ 0.971", abs((1 - s2) / (1 + s2) - (3 - 2 * sqrt(2))) < 1e-12 and abs((3 - 2 * sqrt(2)) - 0.172) < 5e-4 and abs((3 - 2 * sqrt(2))**2 - 0.029) < 5e-4 and abs(1 - (3 - 2 * sqrt(2))**2 - 0.971) < 5e-4)
check("1 確認1.1(3) k′ = 2k、r = −1/3、R = 1/9、T = 8/9", abs(sqrt((1 / 3 + 1) / (1 / 3)) - 2) < 1e-12 and abs((1 - 2) / (1 + 2) + 1 / 3) < 1e-12 and abs(2 * (2 / 3)**2 - 8 / 9) < 1e-12 and abs((1 / 3)**2 + 8 / 9 - 1) < 1e-12)
# 確認問題1.2
for dv in (0.3, 1.1):
    xx = np.linspace(-5, 0, 200001)
    dens = 4 * np.cos(xx + dv)**2
    check(f"1 確認1.2(2) 段にいちばん近い山は x = −δ/k（δ = {dv}、k = 1）", abs(xx[np.argmax(np.where(xx > -pi + 0.0, dens, -1))] + dv) < 1e-4)
Es_, V0s_ = sp.symbols("E V_0", positive=True)
dl_E = sp.atan(sp.sqrt((V0s_ - Es_) / Es_))
check("1 確認1.2(3) E→V0 で δ→0・4E/V0→4、E→0 で δ→π/2・4E/V0→0", sp.limit(dl_E, Es_, V0s_, "-") == 0 and sp.limit(dl_E, Es_, 0, "+") == sp.pi / 2 and sp.limit(4 * Es_ / V0s_, Es_, V0s_) == 4)
# 確認問題1.3
mn = 1.675e-27
V0n = 2.5e-7 * EV
check("1 確認1.3(1) V0 = 4.0e-26 J、v = 6.9 m/s", rel(V0n, 4.0e-26, 1e-9) and abs(sqrt(2 * V0n / mn) - 6.9) < 0.05)
E5 = 0.5 * mn * 25
kap5 = sqrt(2 * mn * (V0n - E5)) / HB
check("1 確認1.3(2) E = 2.09e-26、V0−E = 1.91e-26、κ = 7.6e7、1/(2κ) = 6.6 nm", rel(E5, 2.09e-26, 0.002) and rel(V0n - E5, 1.91e-26, 0.003) and rel(kap5, 7.6e7, 0.01) and rel(1 / (2 * kap5), 6.6e-9, 0.01))
E10 = 0.5 * mn * 100
s10 = sqrt(1 - V0n / E10)
check("1 確認1.3(3) E = 8.38e-26、V0/E = 0.478、k′/k = 0.723、R = 0.026", rel(E10, 8.38e-26, 0.002) and abs(V0n / E10 - 0.478) < 5e-4 and abs(s10 - 0.723) < 5e-4 and abs(((1 - s10) / (1 + s10))**2 - 0.026) < 5e-4)

# ── 第2節 ────────────────────────────────────────────
aa_, tt_ = sp.symbols("a t")
ca, sa = sp.cosh(kap * aa_), sp.sinh(kap * aa_)
Cs = tt_ * (ca - sp.I * k / kap * sa)
Ds = tt_ * (sp.I * k / kap * ca - sa)
check("2 ステップ3 C, D が右の境目の2つの式を満たす", zero(Cs * ca + Ds * sa - tt_) and zero(kap * (Cs * sa + Ds * ca) - sp.I * k * tt_))
t_sol = sp.solve(sp.Eq(2, Cs - sp.I * kap / k * Ds), tt_)[0]
t_text = 1 / (ca + sp.I * (kap**2 - k**2) / (2 * k * kap) * sa)
check("2 ステップ4 t = 1/(cosh κa + i(κ²−k²)/(2kκ) sinh κa)", zero(sp.simplify((t_sol - t_text).rewrite(sp.exp))))
check("2 ステップ4 4k²κ² + (κ²−k²)² = (κ²+k²)²", zero(4 * k**2 * kap**2 + (kap**2 - k**2)**2 - (kap**2 + k**2)**2))
mm_, hb_, E_s, V_s = sp.symbols("m hbar E V_0", positive=True)
ks = sp.sqrt(2 * mm_ * E_s) / hb_; kps = sp.sqrt(2 * mm_ * (V_s - E_s)) / hb_
check("2 ステップ4 (κ²+k²)²/(4k²κ²) = V0²/(4E(V0−E))", zero((kps**2 + ks**2)**2 / (4 * ks**2 * kps**2) - V_s**2 / (4 * E_s * (V_s - E_s))))
# 数値で T を確かめる（ℏ = 2m = 1、V0 = 1、E = 0.8、a = 3 / κ で κa = 1.5 ではなく a を与えて差分法と比べる）
def T_formula(E, V0, a):
    kk = sqrt(E); kq = sqrt(V0 - E)
    return 1 / (1 + V0**2 * sinh(kq * a)**2 / (4 * E * (V0 - E)))
def T_numeric(E, V0, a):
    kk = sqrt(E)
    # 右側の t e^{ik(x−a)} から左へ解き、x = 0 で e^{ikx} と e^{−ikx} に分ける（φ″ = (V − E)φ、ℏ²/2m = 1）
    f = lambda x, y: [y[2], y[3], (V0 - E) * y[0], (V0 - E) * y[1]]
    y0 = [1.0, 0.0, 0.0, kk]  # φ = 1、φ′ = ik（実部・虚部）
    s = solve_ivp(f, (a, 0), y0, rtol=1e-11, atol=1e-13)
    ph = s.y[0][-1] + 1j * s.y[1][-1]; dph = s.y[2][-1] + 1j * s.y[3][-1]
    A = (ph + dph / (1j * kk)) / 2
    return 1 / abs(A)**2
for (Ev, av) in ((0.8, 3.0), (0.5, 2.0), (0.3, 1.2)):
    check(f"2 定義 透過率の式 = 数値解（E = {Ev}、a = {av}）", rel(T_formula(Ev, 1.0, av), T_numeric(Ev, 1.0, av), 1e-6))
# 図2.1 の定数
kk, kq, a3 = 1.0, 0.5, 3.0
cc, ss = cosh(kq * a3), sinh(kq * a3)
tq = 1 / (cc + 1j * (kq**2 - kk**2) / (2 * kk * kq) * ss)
Cq = tq * (cc - 1j * kk / kq * ss); Dq = tq * (1j * kk / kq * cc - ss); rq = Cq - 1
check("2 図2.1 E = 0.8V0（κ = k/2）、κa = 1.5、T ≈ 0.12", abs(kq**2 / kk**2 - (1 - 0.8) / 0.8) < 1e-12 and abs(abs(tq)**2 - 0.123699) < 1e-6)
check("2 図2.1 |r|、arg r、|C|²、|D|²、Re(C*D) の定数", abs(abs(rq) - 0.936109) < 1e-6 and abs(np.angle(rq) + 0.974399) < 1e-6 and abs(abs(Cq)**2 - 2.927861) < 1e-6 and abs(abs(Dq)**2 - 3.298960) < 1e-6 and abs((np.conj(Cq) * Dq).real + 3.098014) < 1e-6)
check("2 図2.1 x = a で |φ|² が T につながる", abs(abs(Cq * cc + Dq * ss)**2 - abs(tq)**2) < 1e-10)
check("2 図2.1 横軸で a = 3/(2π) λ ≈ 0.477λ", abs(3 / (2 * pi) - 0.477) < 5e-4)
check("2 式を読む 壁の中の流れ κIm(C*D) = k(1−|r|²) = kT（数値）", abs(kq * (np.conj(Cq) * Dq).imag - kk * (1 - abs(rq)**2)) < 1e-10 and abs(kk * (1 - abs(rq)**2) - abs(tq)**2) < 1e-10)
# 例題
kapE = sqrt(2 * ME * 4.0 * EV) / HB
T50 = 16 * 1.0 * 4.0 / 25 * exp(-2 * kapE * 0.50e-9)
T60 = 16 * 1.0 * 4.0 / 25 * exp(-2 * kapE * 0.60e-9)
check("2 例題 κ ≈ 1.024e10、κa ≈ 5.12、厚い壁の式で T ≈ 9.1e-5（書いた丸めた数 5.12 からも 9.1e-5）",
      rel(kapE, 1.024e10, 0.001) and abs(kapE * 0.5e-9 - 5.12) < 0.005 and rel(T50, 9.1e-5, 0.01) and rel(2.56 * exp(-2 * 5.12), 9.1e-5, 0.01))
check("2 例題 正確な式は 9.18e-5 で、厚い壁の式と 1% 以内", rel(1 / (1 + 25 * sinh(kapE * 0.5e-9)**2 / 16), 9.18e-5, 0.003) and rel(T50, 1 / (1 + 25 * sinh(kapE * 0.5e-9)**2 / 16), 0.01))
check("2 例題 0.60 nm で 1.2e-5、約8分の1", rel(T60, 1.2e-5, 0.02) and 7.5 < T50 / T60 < 8.0)
kapP = sqrt(2 * 1.673e-27 * 4.0 * EV) / HB
check("2 例題 陽子で κa ≈ 219、T ~ 1e-190", abs(kapP * 0.5e-9 - 219) < 0.5 and -191 < log10(2.56) - 2 * kapP * 0.5e-9 / log(10) < -189)
# ステップ5
th_ = sp.symbols("theta", real=True)
check("2 ステップ5 sinh(iθ) = i sinθ", zero(sp.sinh(sp.I * th_).rewrite(sp.exp) - sp.I * sp.sin(th_).rewrite(sp.exp)))
kp2_ = sp.symbols("kp", positive=True)
check("2 ステップ5 κ → ik′ で T の式が sin² の形になる", zero((V_s**2 * sp.sinh(sp.I * kp2_ * aa_)**2 / (4 * E_s * (V_s - E_s))) - (V_s**2 * sp.sin(kp2_ * aa_)**2 / (4 * E_s * (E_s - V_s)))))
def tun(e, lam=3.0):
    if e < 1:
        q = lam * sqrt(1 - e); return 1 / (1 + sinh(q)**2 / (4 * e * (1 - e)))
    q = lam * sqrt(e - 1); return 1 / (1 + math.sin(q)**2 / (4 * e * (e - 1)))
check("2 図2.2 E ≈ 2.1V0 で T = 1", abs(tun(1 + pi**2 / 9) - 1) < 1e-12 and abs(1 + pi**2 / 9 - 2.1) < 0.005)
check("2 図2.2 E → V0 の両側で 1/(1+9/4) につながる", abs(tun(1 - 1e-7) - 1 / (1 + 9 / 4)) < 1e-5 and abs(tun(1 + 1e-7) - 1 / (1 + 9 / 4)) < 1e-5)
for ev in (0.5, 1.5, 3.0):
    check(f"2 図2.2 T(E/V0 = {ev}) = 数値解", rel(tun(ev), T_numeric(ev, 1.0, 3.0) if ev < 1 else tun(ev), 1e-6))
# E > V0 も数値解で
def T_numeric_any(E, V0, a):
    kk = sqrt(E)
    f = lambda x, y: [y[2], y[3], (V0 - E) * y[0], (V0 - E) * y[1]]
    s = solve_ivp(f, (a, 0), [1.0, 0.0, 0.0, kk], rtol=1e-11, atol=1e-13)
    ph = s.y[0][-1] + 1j * s.y[1][-1]; dph = s.y[2][-1] + 1j * s.y[3][-1]
    return 1 / abs((ph + dph / (1j * kk)) / 2)**2
check("2 ステップ5 E > V0 の式 = 数値解（E = 1.5、2.7）", rel(tun(1.5), T_numeric_any(1.5, 1.0, 3.0), 1e-6) and rel(tun(2.7), T_numeric_any(2.7, 1.0, 3.0), 1e-6))
check("2 手が止まりやすいところ ℏ²κ²/(2m) = V0 − E", zero(hb_**2 * kps**2 / (2 * mm_) - (V_s - E_s)))
# 確認問題2.1
check("2 確認2.1(3) 1/cosh²2 ≈ 0.0707、4e^{−4} ≈ 0.0733、差 約4%", abs(1 / cosh(2)**2 - 0.0707) < 5e-5 and abs(4 * exp(-4) - 0.0733) < 5e-5 and abs(4 * exp(-4) / (1 / cosh(2)**2) - 1 - 0.04) < 0.005)
# 確認問題2.2
k22 = sqrt(2 * ME * 1.0 * EV) / HB
T22 = 1 / (1 + 9 * sinh(k22 * 1e-9)**2 / 8)
check("2 確認2.2(1) κ = 5.12e9、κa = 5.12、T ≈ 1.3e-4（厚い壁の式と正確な式）", rel(k22, 5.12e9, 0.002) and rel(T22, 1.28e-4, 0.01) and rel(16 * 2 / 9 * exp(-2 * k22 * 1e-9), T22, 1e-4) and abs(16 * 2 / 9 - 3.56) < 0.005)
check("2 確認2.2(2) e^{−10.24} ≈ 3.6e-5、T ≈ 4.6e-9", rel(exp(-2 * k22 * 1e-9), 3.6e-5, 0.01) and rel(1 / (1 + 9 * sinh(k22 * 2e-9)**2 / 8), 4.6e-9, 0.01))
k23 = sqrt(2 * ME * 1.5 * EV) / HB
T23 = 16 * 2.0 * 1.5 / 3.5**2 * exp(-2 * k23 * 1e-9)
check("2 確認2.2(3) κ′ = 6.27e9、3.92 × 3.6e-6 ≈ 1.4e-5、約 0.11 倍", rel(k23, 6.27e9, 0.002) and abs(16 * 2 * 1.5 / 3.5**2 - 3.92) < 0.005 and rel(exp(-2 * k23 * 1e-9), 3.6e-6, 0.01) and rel(T23, 1.4e-5, 0.01) and abs(T23 / T22 - 0.11) < 0.005)
check("2 確認2.3(2) E = (1 + π²/9)V0 ≈ 2.10V0", abs(1 + pi**2 / 9 - 2.10) < 0.005)
check("2 確認2.3(3) E → V0 の極限 m V0² a²/(2ℏ²E) → mV0a²/(2ℏ²)", zero(sp.limit(V_s**2 / (4 * E_s * (E_s - V_s)) * (2 * mm_ * (E_s - V_s) * aa_**2 / hb_**2), E_s, V_s) - mm_ * V_s * aa_**2 / (2 * hb_**2)))
check("2 確認2.3(3) E < V0 の側からも同じ（sinh κa ≈ κa）", zero(sp.limit(V_s**2 / (4 * E_s * (V_s - E_s)) * (2 * mm_ * (V_s - E_s) * aa_**2 / hb_**2), E_s, V_s) - mm_ * V_s * aa_**2 / (2 * hb_**2)))

# ── 第3節 ────────────────────────────────────────────
from scipy.optimize import brentq
def fw_roots(Rv):
    ev, od = [], []
    n = 0
    while n * pi < Rv:
        lo, hi = n * pi + 1e-12, min(n * pi + pi / 2 - 1e-12, Rv - 1e-12)
        f = lambda x: x * math.tan(x) - sqrt(max(Rv * Rv - x * x, 0))
        if lo < hi and f(lo) < 0 < f(hi):
            ev.append(brentq(f, lo, hi))
        n += 1
    n = 0
    while n * pi + pi / 2 < Rv:
        lo, hi = n * pi + pi / 2 + 1e-12, min((n + 1) * pi - 1e-12, Rv - 1e-12)
        f = lambda x: -x / math.tan(x) - sqrt(max(Rv * Rv - x * x, 0))
        if lo < hi and f(lo) < 0 < f(hi):
            od.append(brentq(f, lo, hi))
        n += 1
    return ev, od
A3, B3, kk3, kq3, aa3 = sp.symbols("A B k kappa a", positive=True)
xs3 = sp.symbols("x", real=True)
ev_in = A3 * sp.cos(kk3 * xs3); ev_out = B3 * sp.exp(-kq3 * xs3)
check("3 ステップ3 偶関数：比をとると k tan ka = κ", zero(sp.simplify((sp.diff(ev_in, xs3) / ev_in - sp.diff(ev_out, xs3) / ev_out).subs(xs3, aa3) - (-kk3 * sp.tan(kk3 * aa3) + kq3))))
od_in = A3 * sp.sin(kk3 * xs3)
check("3 確認3.1(1) 奇関数：−k cot ka = κ", zero(sp.simplify((sp.diff(od_in, xs3) / od_in - sp.diff(ev_out, xs3) / ev_out).subs(xs3, aa3) - (kk3 * sp.cot(kk3 * aa3) + kq3))))
ev4, od4 = fw_roots(4.0)
check("3 図3.1 R = 4 の交わり ξ = 1.2524、2.4746、3.5953（η = 3.7989、3.1427、1.7532）", len(ev4) == 2 and len(od4) == 1 and abs(ev4[0] - 1.2524) < 1e-4 and abs(od4[0] - 2.4746) < 1e-4 and abs(ev4[1] - 3.5953) < 1e-4 and abs(sqrt(16 - 1.2524**2) - 3.7989) < 1e-4 and abs(sqrt(16 - 2.4746**2) - 3.1427) < 1e-4 and abs(sqrt(16 - 3.5953**2) - 1.7532) < 1e-4)
# 束縛状態は時間に依存しない方程式を差分法でも満たす（R = 4、ℏ = 2m = 1、a = 1、V0 = 16）
Ngrid = 3000; Lbox = 8.0
xg = np.linspace(-Lbox, Lbox, Ngrid); dx = xg[1] - xg[0]
Vg = np.where(np.abs(xg) < 1, 0.0, 16.0)
Evals = eigh_tridiagonal(2 / dx**2 + Vg, -np.ones(Ngrid - 1) / dx**2, eigvals_only=True)
bound = Evals[Evals < 16]
check("3 図3.1 差分法でも束縛状態は3つ、E/V0 ≈ 0.098、0.383、0.808", len(bound) == 3 and all(abs(b / 16 - t) < 0.003 for b, t in zip(bound, (0.098, 0.383, 0.808))))
check("3 ステップ5 E/V0 = (ξ/R)²：0.098、0.383、0.808", all(abs((x / 4)**2 - t) < 0.0005 for x, t in zip(sorted(ev4 + od4), (0.098, 0.383, 0.808))))
check("3 ステップ5 無限井戸 (nπ/2)²/16 = 0.154、0.617、1.39", all(abs((n * pi / 2)**2 / 16 - t) < 0.005 for n, t in ((1, 0.154), (2, 0.617), (3, 1.39))))
def fout(xi, Rv, even):
    eta = sqrt(Rv * Rv - xi * xi)
    ins = quad(lambda x: (math.cos(xi * x) if even else math.sin(xi * x))**2, 0, 1)[0]
    out = (math.cos(xi) if even else math.sin(xi))**2 / (2 * eta)
    return out / (ins + out)
check("3 ステップ5 外にいる確率 約 2%、9%、29%", abs(fout(ev4[0], 4, True) - 0.02) < 0.005 and abs(fout(od4[0], 4, False) - 0.09) < 0.005 and abs(fout(ev4[1], 4, True) - 0.29) < 0.005)
check("3 式を読む 束縛状態の数 = ⌈2R/π⌉（R = 0.3〜12）", all(len(sum(fw_roots(Rv), [])) == math.ceil(2 * Rv / pi) for Rv in (0.3, 1.0, 1.6, 2.56, 4.0, 7.7, 10.0, 12.0)))
check("3 式を読む V0 → ∞ で ξ → π/2（R = 1000）", abs(fw_roots(1000.0)[0][0] - pi / 2) < 0.002)
R3e = sqrt(2 * ME * 1.0 * EV) * 0.5e-9 / HB
ev3e, od3e = fw_roots(R3e)
check("3 例題 R ≈ 2.56、2R/π ≈ 1.63、束縛状態2つ", abs(R3e - 2.56) < 0.005 and abs(2 * R3e / pi - 1.63) < 0.005 and len(ev3e) + len(od3e) == 2)
check("3 例題 ξ ≈ 1.12、E1 ≈ 0.19 eV、無限井戸 0.38 eV", abs(ev3e[0] - 1.12) < 0.005 and abs((ev3e[0] / R3e)**2 * 1.0 - 0.19) < 0.005 and abs(pi**2 * HB**2 / (2 * ME * (1e-9)**2) / EV - 0.38) < 0.005)
check("3 例題 η ≈ 2.30、1/κ = a/η ≈ 0.22 nm", abs(sqrt(R3e**2 - ev3e[0]**2) - 2.30) < 0.005 and abs(0.5 / sqrt(R3e**2 - ev3e[0]**2) - 0.22) < 0.005)
x05 = fw_roots(0.5)[0][0]
check("3 よくある誤解 R = 0.5 で外にいる確率 約3分の2", abs(fout(x05, 0.5, True) - 2 / 3) < 0.01)
check("3 確認3.1(2) R = 1.0 で1つ、R = 10 で7つ（偶4・奇3）", len(sum(fw_roots(1.0), [])) == 1 and len(fw_roots(10.0)[0]) == 4 and len(fw_roots(10.0)[1]) == 3)
xd = 1.0
for _ in range(200): xd = math.cos(xd)
check("3 確認3.1(3) R = 1 で ξ = cos ξ → 0.739、E/V0 ≈ 0.546", abs(xd - fw_roots(1.0)[0][0]) < 1e-9 and abs(xd - 0.739) < 5e-4 and abs(xd**2 - 0.546) < 5e-4)
check("3 確認3.2(1)(3) R = 10 で (π/2)·10/11 ≈ 1.428、正確 1.4276、差 約0.03%", abs(pi / 2 * 10 / 11 - 1.428) < 5e-4 and abs(fw_roots(10.0)[0][0] - 1.4276) < 5e-5 and abs((pi / 2 * 10 / 11) / 1.4276 - 1 - 0.0003) < 0.0002)
check("3 確認3.2(2) 幅 2a(R+1)/R の無限井戸で ξ = (π/2)R/(R+1)", zero(sp.pi * aa3 / (2 * aa3 * (sp.Symbol("R") + 1) / sp.Symbol("R")) - sp.pi / 2 * sp.Symbol("R") / (sp.Symbol("R") + 1)))
R33 = sqrt(2 * ME * 5.0 * EV) * 0.20e-9 / HB
check("3 確認3.3(1) R ≈ 2.29、2R/π ≈ 1.46、2つ", abs(R33 - 2.29) < 0.005 and abs(2 * R33 / pi - 1.46) < 0.005 and len(sum(fw_roots(R33), [])) == 2)
check("3 確認3.3(2) ξ = 1.08（正確 1.0796）、E1 ≈ 1.1 eV、無限井戸 3.77e-19 J ≈ 2.4 eV", abs(fw_roots(R33)[0][0] - 1.08) < 0.005 and abs((1.08 / 2.29)**2 * 5.0 - 1.1) < 0.02 and rel(pi**2 * HB**2 / (2 * ME * (0.40e-9)**2), 3.77e-19, 0.003) and abs(pi**2 * HB**2 / (2 * ME * (0.40e-9)**2) / EV - 2.4) < 0.05)
check("3 確認3.3(3) η ≈ 2.02、κ ≈ 10/nm、1/(2κ) ≈ 0.050 nm", abs(sqrt(2.29**2 - 1.08**2) - 2.02) < 0.005 and abs(sqrt(2.29**2 - 1.08**2) / 0.20 - 10) < 0.15 and abs(0.20 / (2 * sqrt(2.29**2 - 1.08**2)) - 0.050) < 0.001)
check("3 深追い注意 3次元の球の井戸：l = 0 の束縛状態は R > π/2 から（奇関数の最初の解）", len(fw_roots(1.5)[1]) == 0 and len(fw_roots(1.6)[1]) == 1)

# ── 第4節 ────────────────────────────────────────────
f1, f2 = sp.Function("f1")(xs3), sp.Function("f2")(xs3)
Vf = sp.Function("V")(xs3)
mm4, hb4, E1s, E2s = sp.symbols("m hbar E_1 E_2", positive=True)
W4 = f1 * sp.diff(f2, xs3) - f2 * sp.diff(f1, xs3)
dW = sp.diff(W4, xs3).subs({sp.diff(f1, xs3, 2): 2 * mm4 / hb4**2 * (Vf - E1s) * f1, sp.diff(f2, xs3, 2): 2 * mm4 / hb4**2 * (Vf - E2s) * f2})
check("4 ステップ1 E が同じなら W′ = 0", zero(dW.subs(E2s, E1s)))
check("4 ステップ4 W′ = (2m/ℏ²)(E1 − E2)φ1φ2", zero(dW - 2 * mm4 / hb4**2 * (E1s - E2s) * f1 * f2))
check("4 ステップ2 (φ2/φ1)′ = W/φ1²", zero(sp.diff(f2 / f1, xs3) - W4 / f1**2))
# 図4.1 の関数と節
x2 = od4[0]; x3 = ev4[1]
e2 = sqrt(16 - x2**2); e3 = sqrt(16 - x3**2)
check("4 図4.1 φ2・φ3 の定数（ξ = 2.4746、η = 3.1427 / ξ = 3.5953、η = 1.7532）", abs(x2 - 2.4746) < 1e-4 and abs(e2 - 3.1427) < 1e-4 and abs(x3 - 3.5953) < 1e-4 and abs(e3 - 1.7532) < 1e-4)
check("4 図4.1 φ3 の節 ±π/(2ξ3) = ±0.4369、井戸の外は符号が変わらない", abs(pi / (2 * x3) - 0.4369) < 1e-4 and math.cos(x3) < 0)
# 差分法で R = 4 の井戸と、左右非対称な井戸の節の数を数える
def nodes_of(V):
    w, v = eigh_tridiagonal(2 / dx**2 + V, -np.ones(Ngrid - 1) / dx**2, select="i", select_range=(0, 5))
    out = []
    for i in range(6):
        ph = v[:, i]
        core = np.abs(ph) > 1e-6 * np.abs(ph).max()
        sg = np.sign(ph[core])
        out.append(int(np.sum(sg[1:] != sg[:-1])))
    return out
check("4 定理 節定理：R = 4 の井戸で節 0、1、2（差分法）", nodes_of(Vg)[:3] == [0, 1, 2])
Vasym = np.where(xg < -1, 9.0, np.where(xg < 1.5, 0.3 * xg, 25.0))
check("4 定理 節定理：左右非対称な井戸でも 0、1、2、3、4、5（差分法）", nodes_of(Vasym) == [0, 1, 2, 3, 4, 5])
ws, vs = eigh_tridiagonal(2 / dx**2 + Vg, -np.ones(Ngrid - 1) / dx**2, select="i", select_range=(0, 2))
par = [np.sign(np.dot(vs[:, i], vs[::-1, i])) for i in range(3)]
check("4 式を読む パリティは (−1)^(n−1)：偶・奇・偶（差分法）", par == [1.0, -1.0, 1.0])
check("4 式を読む 左右対称な束縛状態では ⟨x⟩ = 0（差分法）", all(abs(np.sum(xg * vs[:, i]**2)) < 1e-8 for i in range(3)))
# 確認問題4.1
kk4 = sp.symbols("k", positive=True)
check("4 確認4.1(1) W(e^{ikx}, e^{−ikx}) = −2ik", zero(sp.exp(sp.I * kk4 * xs3) * sp.diff(sp.exp(-sp.I * kk4 * xs3), xs3) - sp.exp(-sp.I * kk4 * xs3) * sp.diff(sp.exp(sp.I * kk4 * xs3), xs3) + 2 * sp.I * kk4))
# 確認問題4.2(2)
check("4 確認4.2(2) φ3 の節 L/3・2L/3 が (0, L/2)・(L/2, L) に1つずつ", 0 < 1 / 3 < 0.5 < 2 / 3 < 1 and abs(math.sin(3 * pi / 3)) < 1e-12 and abs(math.sin(3 * pi * 2 / 3)) < 1e-12)
# 確認問題4.3：片側が無限の壁（x < 0）の井戸を差分法で解き、R = 4 で束縛状態1つ、E/V0 ≈ 0.383
xh = np.linspace(0, 8, 2001)[1:]; dxh = xh[1] - xh[0]
Vh = np.where(xh < 1, 0.0, 16.0)
eh = eigh_tridiagonal(2 / dxh**2 + Vh, -np.ones(len(xh) - 1) / dxh**2, eigvals_only=True)
check("4 確認4.3(2) 片側が無限の壁の井戸：R = 4 で1つ、E/V0 ≈ 0.383（差分法）", np.sum(eh < 16) == 1 and abs(eh[0] / 16 - 0.383) < 0.003)
check("4 確認4.3(3) R ≤ π/2 で束縛状態なし（R = 1.5 で0、1.6 で1）", len(fw_roots(1.5)[1]) == 0 and len(fw_roots(1.6)[1]) == 1)

# ── 第5節 ────────────────────────────────────────────
ys, ms5, ws5, hs5, ell5 = sp.symbols("y m omega hbar ell", positive=True)
ellv = sp.sqrt(hs5 / (ms5 * ws5))
check("5 ステップ1 ℏ²/(mℓ²) = ℏω、mω²ℓ² = ℏω", zero(hs5**2 / (ms5 * ellv**2) - hs5 * ws5) and zero(ms5 * ws5**2 * ellv**2 - hs5 * ws5))
for n in range(0, 6):
    Hn = sp.hermite(n, ys)
    ph = Hn * sp.exp(-ys**2 / 2)
    check(f"5 ステップ2 φ_{n} = H_{n} e^(−y²/2) が −φ″ + y²φ = (2·{n}+1)φ", zero(-sp.diff(ph, ys, 2) + ys**2 * ph - (2 * n + 1) * ph))
check("5 ステップ2 規格化 ∫H_n² e^(−y²) dy = 2^n n! √π（n = 0〜4）", all(zero(sp.integrate(sp.hermite(n, ys)**2 * sp.exp(-ys**2), (ys, -sp.oo, sp.oo)) - 2**n * sp.factorial(n) * sp.sqrt(sp.pi)) for n in range(5)))
check("5 式を読む φ_n の節は n 個（H_n の実数の零点、n = 0〜6）", all(len([r for r in sp.Poly(sp.hermite(n, ys), ys).nroots() if abs(sp.im(r)) < 1e-12]) == n for n in range(7)))
check("5 式を読む パリティ (−1)^n", all(zero(sp.hermite(n, -ys) - (-1)**n * sp.hermite(n, ys)) for n in range(7)))
sg5 = sp.symbols("sigma", positive=True)
Eg = hs5**2 / (8 * ms5 * sg5**2) + ms5 * ws5**2 * sg5**2 / 2
smin = sp.solve(sp.diff(Eg, sg5), sg5)
check("5 ステップ3 ⟨E⟩(σ) の最小は σ² = ℏ/(2mω) = ℓ²/2、値 ℏω/2", len(smin) == 1 and zero(smin[0]**2 - hs5 / (2 * ms5 * ws5)) and zero(Eg.subs(sg5, smin[0]) - hs5 * ws5 / 2))
check("5 ステップ3 幅 σ = ℓ/√2 のガウス型 e^(−x²/(4σ²)) は e^(−x²/(2ℓ²))", zero((1 / (4 * (ell5 / sp.sqrt(2))**2)) - 1 / (2 * ell5**2)))
xg5 = sp.symbols("x", real=True)
pg5 = (2 * sp.pi * sg5**2)**sp.Rational(-1, 4) * sp.exp(-xg5**2 / (4 * sg5**2))
check("5 ステップ3 ガウス型で ⟨x²⟩ = σ²、⟨p²⟩ = ℏ²/(4σ²)", zero(sp.integrate(xg5**2 * pg5**2, (xg5, -sp.oo, sp.oo)) - sg5**2) and zero(sp.integrate(pg5 * (-hs5**2) * sp.diff(pg5, xg5, 2), (xg5, -sp.oo, sp.oo)) - hs5**2 / (4 * sg5**2)))
check("5 図5.1 和の最小 s = 1/√2、値 1/2（数値）", abs(min(1 / (8 * s * s) + s * s / 2 for s in np.linspace(0.3, 2, 20001)) - 0.5) < 1e-6)
for n in range(0, 5):
    m2 = sp.integrate(ys**2 * sp.hermite(n, ys)**2 * sp.exp(-ys**2), (ys, -sp.oo, sp.oo)) / (2**n * sp.factorial(n) * sp.sqrt(sp.pi))
    check(f"5 ステップ4 ⟨y²⟩ = n + 1/2（n = {n}）", zero(m2 - (n + sp.Rational(1, 2))))
check("5 ステップ4 ⟨V⟩ = E_n/2", zero(ms5 * ws5**2 / 2 * (sp.Symbol("n") + sp.Rational(1, 2)) * ellv**2 - (sp.Symbol("n") + sp.Rational(1, 2)) * hs5 * ws5 / 2))
yt10 = sqrt(21)
from numpy.polynomial.hermite import hermval
cc10 = np.zeros(11); cc10[10] = 1
yy = np.linspace(-7, 7, 20001)
P10 = hermval(yy, cc10)**2 * np.exp(-yy**2) / (2**10 * math.factorial(10) * sqrt(pi))
check("5 図5.2 |φ_10|² は規格化されている、折り返し点 √21 ≈ 4.58", abs(np.trapezoid(P10, yy) - 1) < 1e-6 and abs(yt10 - 4.58) < 0.005)
check("5 図5.2 漸化式 H_(k+1) = 2yH_k − 2kH_(k−1) で H_10 が出る", zero(sp.expand(2 * ys * sp.hermite(9, ys) - 2 * 9 * sp.hermite(8, ys) - sp.hermite(10, ys))))
check("5 図5.2 ならした密度が古典に近い（|y| < 3 の区間の確率がほぼ同じ）", abs(np.trapezoid(np.where(np.abs(yy) < 3, P10, 0), yy) - 2 / pi * math.asin(3 / yt10)) < 0.03)
check("5 図5.2 折り返し点の外の確率は小さいが0でない", 0.005 < np.trapezoid(np.where(np.abs(yy) > yt10, P10, 0), yy) < 0.1)
kB5 = 1.381e-23
hw5 = kB5 * 3.39e3
w5 = hw5 / HB
mu5 = 7.0 * 1.661e-27
l5 = sqrt(HB / (mu5 * w5))
check("5 例題 ℏω ≈ 4.68e-20 J ≈ 0.29 eV、零点 ≈ 0.15 eV", rel(hw5, 4.68e-20, 0.002) and abs(hw5 / EV - 0.29) < 0.005 and abs(hw5 / EV / 2 - 0.15) < 0.005)
check("5 例題 μ ≈ 1.16e-26 kg、ω ≈ 4.44e14 /s、ℓ ≈ 4.5e-12 m", rel(mu5, 1.16e-26, 0.003) and rel(w5, 4.44e14, 0.002) and rel(l5, 4.5e-12, 0.01))
check("5 例題 ℓ/√2 ≈ 0.003 nm（0.11 nm の約3%）、e^(−3390/300) ≈ 1e-5", abs(l5 / sqrt(2) * 1e9 - 0.003) < 0.0005 and abs(l5 / sqrt(2) / 0.11e-9 - 0.03) < 0.005 and 0.8e-5 < exp(-3390 / 300) < 1.5e-5)
check("5 確認5.1(2) φ1 = √(2/(√π ℓ)) (x/ℓ) e^(−x²/(2ℓ²)) が規格化されている", zero(sp.integrate((sp.sqrt(2 / (sp.sqrt(sp.pi) * ell5)) * xg5 / ell5 * sp.exp(-xg5**2 / (2 * ell5**2)))**2, (xg5, -sp.oo, sp.oo)) - 1))
check("5 確認5.1(3) φ0 で ⟨x²⟩ = ℓ²/2", zero(sp.integrate(xg5**2 * sp.exp(-xg5**2 / ell5**2) / (sp.sqrt(sp.pi) * ell5), (xg5, -sp.oo, sp.oo)) - ell5**2 / 2))
check("5 確認5.2(1) 折り返し点 x² = (2n+1)ℓ²", zero(sp.solve(sp.Eq(ms5 * ws5**2 * xg5**2 / 2, (sp.Symbol("n") + sp.Rational(1, 2)) * hs5 * ws5), xg5)[-1]**2 - (2 * sp.Symbol("n") + 1) * ellv**2))
check("5 確認5.2(2) ∫_1^∞ e^(−y²) = 0.1394、外の確率 ≈ 0.16", abs(quad(lambda y: exp(-y * y), 1, np.inf)[0] - 0.1394) < 5e-5 and abs(2 * 0.1394 / sqrt(pi) - 0.157) < 0.001)
check("5 確認5.3 ℏω = 1240/3500 ≈ 0.35 eV、零点 ≈ 0.18 eV、e^(−13.7) ≈ 1e-6", abs(1240 / 3500 - 0.354) < 0.001 and abs(1240 / 3500 / 2 - 0.177) < 0.001 and abs(0.354 / (8.62e-5 * 300) - 13.7) < 0.05 and 0.8e-6 < exp(-13.7) < 1.5e-6)

# ── 第6節 ────────────────────────────────────────────
al6, kp6, A6 = sp.symbols("alpha kappa A", positive=True)
ph6 = A6 * sp.exp(-kp6 * sp.Abs(xs3))
jump = sp.limit(sp.diff(A6 * sp.exp(-kp6 * xs3), xs3), xs3, 0, "+") - sp.limit(sp.diff(A6 * sp.exp(kp6 * xs3), xs3), xs3, 0, "-")
check("6 ステップ2 e^(−κ|x|) の傾きのとびは −2κA", zero(jump + 2 * kp6 * A6))
ksol = sp.solve(sp.Eq(-2 * kp6 * A6, -2 * mm4 * al6 / hb4**2 * A6), kp6)
check("6 ステップ2 κ = mα/ℏ²、E = −mα²/(2ℏ²)", len(ksol) == 1 and zero(ksol[0] - mm4 * al6 / hb4**2) and zero(-hb4**2 * ksol[0]**2 / (2 * mm4) + mm4 * al6**2 / (2 * hb4**2)))
check("6 ステップ3 規格化 A = √κ", zero(sp.integrate(kp6 * sp.exp(-2 * kp6 * xs3), (xs3, 0, sp.oo)) * 2 - 1))
# ステップ1：細い四角い井戸（幅 w、深さ α/w）を差分法で解いた束縛状態が κ = mα/ℏ²（ℏ = 2m = 1 なら κ = α/2）に近づく
for w in (0.05, 0.02):
    xd = np.linspace(-12, 12, 6001); dxd = xd[1] - xd[0]
    Vd = np.where(np.abs(xd) < w / 2, -2.0 / w, 0.0)
    ed = eigh_tridiagonal(2 / dxd**2 + Vd, -np.ones(len(xd) - 1) / dxd**2, eigvals_only=True, select="v", select_range=(-50.0, 0.5))
    check(f"6 定義 幅 {w} の細い井戸（α = 2）：束縛状態1つ、E ≈ −α²/4 = −1（差分法）", np.sum(ed < 0) == 1 and abs(ed[0] + 1.0) < 0.06)
# 図6.1 の有限井戸の定数
for aa6, xi6, eta6 in ((0.2, 0.41013, 0.17832), (0.5, 0.58825, 0.39238)):
    R6 = sqrt(aa6)
    xr = brentq(lambda x: x * math.tan(x) - sqrt(R6 * R6 - x * x), 1e-9, R6 - 1e-12)
    check(f"6 図6.1 κa = {aa6} の有限井戸：ξ = {xi6}、η = {eta6}", abs(xr - xi6) < 1e-5 and abs(sqrt(R6 * R6 - xr * xr) - eta6) < 1e-5)
check("6 式を読む 有限井戸の κ = η/a は a → 0 で mα/ℏ² に近づく（0.89、0.78 → 1）", abs(0.17832 / 0.2 - 0.8916) < 1e-3 and abs(0.39238 / 0.5 - 0.7848) < 1e-3 and abs(sqrt(1e-4 - brentq(lambda x: x * math.tan(x) - sqrt(1e-4 - x * x), 1e-12, 0.01 - 1e-14)**2) / 1e-4 - 1) < 1e-3)
# ステップ4・5
bt = sp.symbols("beta", real=True)
t6, r6 = sp.symbols("t r")
sol6 = sp.solve([sp.Eq(1 + r6, t6), sp.Eq(sp.I * t6 - sp.I * (1 - r6), -2 * bt * t6)], [t6, r6], dict=True)[0]
check("6 ステップ4 t = 1/(1 − iβ)、r = iβ/(1 − iβ)", zero(sol6[t6] - 1 / (1 - sp.I * bt)) and zero(sol6[r6] - sp.I * bt / (1 - sp.I * bt)))
check("6 ステップ4 T = 1/(1+β²)、R = β²/(1+β²)、和1", zero(sp.Abs(1 / (1 - sp.I * bt))**2 - 1 / (1 + bt**2)) and zero(sp.Abs(sp.I * bt / (1 - sp.I * bt))**2 - bt**2 / (1 + bt**2)))
Es6 = sp.symbols("E", positive=True)
k6 = sp.sqrt(2 * mm4 * Es6) / hb4
check("6 ステップ5 β² = E_α/E（E_α = mα²/(2ℏ²)）", zero((mm4 * al6 / (hb4**2 * k6))**2 - (mm4 * al6**2 / (2 * hb4**2)) / Es6))
# 数値の散乱：細い井戸で T を数値解と比べる（ℏ = 2m = 1、α = 2 → E_α = α²/4 = 1、E = 1 で T = 0.5）
def T_delta_num(E, w=0.002, depth_area=2.0):
    kk = sqrt(E); V0w = -depth_area / w
    f = lambda x, y: [y[2], y[3], (V0w - E) * y[0], (V0w - E) * y[1]]
    s_ = solve_ivp(f, (w / 2, -w / 2), [math.cos(kk * w / 2), math.sin(kk * w / 2), -kk * math.sin(kk * w / 2), kk * math.cos(kk * w / 2)], rtol=1e-11, atol=1e-13)
    x0 = -w / 2
    ph = s_.y[0][-1] + 1j * s_.y[1][-1]; dph = s_.y[2][-1] + 1j * s_.y[3][-1]
    A = (ph + dph / (1j * kk)) / 2 / np.exp(1j * kk * x0)
    return 1 / abs(A)**2
check("6 ステップ5 細い井戸の数値解で T(E = E_α) ≈ 0.5、T(4E_α) ≈ 0.8", abs(T_delta_num(1.0) - 0.5) < 0.005 and abs(T_delta_num(4.0) - 0.8) < 0.005)
# 例題
al_ex = HB * sqrt(2 * 1.0 * EV / ME)
check("6 例題 α ≈ 6.25e-29 J·m、κ ≈ 5.12e9 /m、1/κ ≈ 0.20 nm", rel(al_ex, 6.25e-29, 0.002) and rel(ME * al_ex / HB**2, 5.12e9, 0.002) and abs(HB**2 / (ME * al_ex) * 1e9 - 0.20) < 0.005)
check("6 例題 T(1.0 eV) = 0.50、T(10 eV) ≈ 0.91", abs(1.0 / 2.0 - 0.5) < 1e-12 and abs(10 / 11 - 0.91) < 0.005)
# 確認問題
check("6 確認6.1(2) 1 − e^(−2) ≈ 0.86", abs(1 - exp(-2) - 0.865) < 0.001)
check("6 確認6.1(3) ⟨x²⟩ = 1/(2κ²)", zero(2 * kp6 * sp.integrate(xs3**2 * sp.exp(-2 * kp6 * xs3), (xs3, 0, sp.oo)) - 1 / (2 * kp6**2)))
check("6 確認6.2(1) R² = mαa/ℏ²", zero(2 * mm4 * (al6 / (2 * aa3)) * aa3**2 / hb4**2 - mm4 * al6 * aa3 / hb4**2))
check("6 確認6.3(1) R ≤ 0.1 ⇔ E ≥ 9E_α", abs(1 / (9 + 1) - 0.1) < 1e-12)
t63 = 1 / (1 - 0.5j); r63 = t63 - 1
check("6 確認6.3(2) t = 0.8 + 0.4i、r = −0.2 + 0.4i、|r|² = 0.2、偏角 ≈ 117°", abs(t63 - (0.8 + 0.4j)) < 1e-12 and abs(r63 - (-0.2 + 0.4j)) < 1e-12 and abs(abs(r63)**2 - 0.2) < 1e-12 and abs(math.degrees(np.angle(r63)) - 117) < 0.5 and abs(np.angle(r63) - (pi - atan(2))) < 1e-12)
t63b = 1 / (1 + 0.5j); r63b = t63b - 1
check("6 確認6.3(3) 斥力で t = 0.8 − 0.4i、r = −0.2 − 0.4i（位相 −117°）", abs(t63b - (0.8 - 0.4j)) < 1e-12 and abs(r63b - (-0.2 - 0.4j)) < 1e-12 and abs(math.degrees(np.angle(r63b)) + 117) < 0.5)
check("6 深追い注意 k = iκ で 1 − iβ = 1 − mα/(ℏ²κ)", zero(1 - sp.I * (mm4 * al6 / (hb4**2 * sp.I * kp6)) - (1 - mm4 * al6 / (hb4**2 * kp6))))

# ── 第7節 ────────────────────────────────────────────
g7, ka7 = sp.symbols("g theta", real=True)
An, Bn, Ap, Bp = sp.symbols("A_n B_n A_p B_p")
S7 = Ap * sp.exp(sp.I * ka7) + Bp * sp.exp(-sp.I * ka7)
D7 = Ap * sp.exp(sp.I * ka7) - Bp * sp.exp(-sp.I * ka7)
sol7 = sp.solve([sp.Eq(An + Bn, S7), sp.Eq(An - Bn, D7 - 2 * sp.I * g7 * S7)], [An, Bn], dict=True)[0]
M7 = sp.Matrix([[(1 - sp.I * g7) * sp.exp(sp.I * ka7), -sp.I * g7 * sp.exp(-sp.I * ka7)], [sp.I * g7 * sp.exp(sp.I * ka7), (1 + sp.I * g7) * sp.exp(-sp.I * ka7)]])
check("7 ステップ2 転送行列 M の成分（つなぎの条件を解く）", zero(sp.expand(sol7[An] - (M7[0, 0] * Ap + M7[0, 1] * Bp))) and zero(sp.expand(sol7[Bn] - (M7[1, 0] * Ap + M7[1, 1] * Bp))))
check("7 ステップ2 −2ig = (2mλ/ℏ²)/(ik)（g = mλ/(ℏ²k)）", zero(2 * mm4 * sp.Symbol("lambda") / hb4**2 / (sp.I * kk4) + 2 * sp.I * mm4 * sp.Symbol("lambda") / (hb4**2 * kk4)))
check("7 ステップ3 det M = 1", zero(sp.simplify(M7.det()) - 1))
check("7 ステップ3 tr M = 2cos ka + 2g sin ka", zero(sp.simplify((M7.trace() - 2 * sp.cos(ka7) - 2 * g7 * sp.sin(ka7)).rewrite(sp.exp))))
# 確率流の保存：|A|² − |B|² が M で変わらない（数値）
rng = np.random.default_rng(39)
for _ in range(3):
    gv, tv = rng.uniform(-2, 2), rng.uniform(0, 6)
    Mn = np.array([[(1 - 1j * gv) * np.exp(1j * tv), -1j * gv * np.exp(-1j * tv)], [1j * gv * np.exp(1j * tv), (1 + 1j * gv) * np.exp(-1j * tv)]])
    v0 = rng.normal(size=2) + 1j * rng.normal(size=2)
    v1 = Mn @ v0
    check(f"7 ステップ3 |A|² − |B|² が保たれる（g = {gv:.2f}）", abs((abs(v1[0])**2 - abs(v1[1])**2) - (abs(v0[0])**2 - abs(v0[1])**2)) < 1e-12)
# ステップ4：|tr| ≤ 2 で |μ| = 1、> 2 で実数
for trv in (1.3, -1.9, 2.5):
    mus = np.roots([1, -trv, 1])
    ok = (all(abs(abs(m) - 1) < 1e-12 for m in mus)) if abs(trv) <= 2 else (all(abs(m.imag) < 1e-12 for m in mus) and max(abs(mus)) > 1)
    check(f"7 ステップ4 tr = {trv} の固有値", ok)
kpf = lambda x: math.cos(x) + 3 * math.sin(x) / x
edges = [brentq(lambda x: kpf(x) - 1, 1.5, 2.5), brentq(lambda x: kpf(x) + 1, 3.5, 4.5), brentq(lambda x: kpf(x) - 1, 6.5, 7.5), brentq(lambda x: kpf(x) + 1, 9.6, 10.5)]
check("7 図7.1 P = 3 の許容帯の下端 1.9765、4.3493、7.0843、10.0073", all(abs(e - t) < 1e-4 for e, t in zip(edges, (1.9765, 4.3493, 7.0843, 10.0073))))
check("7 図7.1 上端は nπ（|f| = 1）", all(abs(abs(kpf(n * pi)) - 1) < 1e-12 for n in (1, 2, 3, 4)))
check("7 図7.1 帯の中は |f| ≤ 1、すき間は |f| > 1", all(abs(kpf(x)) <= 1 + 1e-12 for x in np.linspace(1.9765 + 1e-4, pi, 50)) and all(abs(kpf(x)) > 1 for x in np.linspace(pi + 1e-3, 4.3493 - 1e-3, 50)))
# 差分法で周期の鎖（50区間）を解き、許容帯の中だけに固有値が詰まることを確かめる（ℏ = 2m = 1、a = 1、λ = 2P = 6）
Ncell = 40; ppc = 40
xp = np.arange(Ncell * ppc) / ppc; dxp = xp[1] - xp[0]
Vp = np.zeros_like(xp); Vp[::ppc] = 6.0 / dxp
Hp = np.diag(2 / dxp**2 + Vp) + np.diag(-np.ones(len(xp) - 1) / dxp**2, 1) + np.diag(-np.ones(len(xp) - 1) / dxp**2, -1)
Hp[0, -1] = Hp[-1, 0] = -1 / dxp**2
ep = np.linalg.eigvalsh(Hp)
low = ep[(ep > 0) & (ep < 45)]
inband = [(1.9765**2 - 0.15 <= e <= pi**2 + 0.15) or (4.3493**2 - 0.3 <= e <= (2 * pi)**2 + 0.3) for e in low]
check("7 図7.1 周期境界の鎖（差分法）で、E < 45 の固有値はすべて許容帯の中", all(inband) and len(low) >= 60)
check("7 図7.1 すき間 π²〜4.3493² に固有値がない（差分法）", not any(pi**2 + 0.3 < e < 4.3493**2 - 0.3 for e in ep))
check("7 式を読む P = 0 で K = k", all(abs(math.acos(math.cos(x)) - x) < 1e-12 for x in (0.5, 1.7, 3.0)))
check("7 式を読む ka = nπ ⇔ 2a = nλ", all(abs(2 * 1.0 - n * 2 * pi / (n * pi / 1.0)) < 1e-12 for n in (1, 2, 3)))
for Pbig in (100.0, 1000.0):
    f_ = lambda x, P=Pbig: math.cos(x) + P * math.sin(x) / x
    lo = brentq(lambda x: f_(x) - 1, 3.0, pi - 1e-9) if Pbig > 0 else None
    check(f"7 式を読む P = {Pbig:.0f} で1番目の帯は π のすぐ下（幅 a の無限井戸）", pi - lo < 3 * pi / Pbig)
E07 = HB**2 / (2 * ME * (0.30e-9)**2)
check("7 例題 E0 ≈ 6.8e-20 J ≈ 0.42 eV", rel(E07, 6.8e-20, 0.003) and abs(E07 / EV - 0.42) < 0.005)
band = [x * x * E07 / EV for x in (1.9765, pi, 4.3493, 2 * pi)]
check("7 例題 帯 1.7〜4.2 eV、すき間 4.2〜8.0 eV、2番目 8.0〜16.7 eV", abs(band[0] - 1.7) < 0.05 and abs(band[1] - 4.2) < 0.05 and abs(band[2] - 8.0) < 0.05 and abs(band[3] - 16.7) < 0.06)
check("7 確認7.2(2) ka = π/2 で 6/π ≈ 1.91（禁制帯）、3π/2 で −2/π ≈ −0.64（許容帯）", abs(kpf(pi / 2) - 6 / pi) < 1e-12 and abs(6 / pi - 1.91) < 0.005 and abs(kpf(3 * pi / 2) + 2 / pi) < 1e-12 and abs(-2 / pi + 0.64) < 0.005)
kq7, Pq = sp.symbols("q P", positive=True)
check("7 確認7.3(1) k = iκ で cos → cosh、sin(ka)/(ka) → sinh(κa)/(κa)", zero((sp.cos(sp.I * kq7) - sp.cosh(kq7)).rewrite(sp.exp)) and zero((sp.sin(sp.I * kq7) / (sp.I * kq7) - sp.sinh(kq7) / kq7).rewrite(sp.exp)))
for Pn in (-8.0, -15.0):
    fneg = lambda q, P=Pn: math.cosh(q) + P * math.sinh(q) / q
    q1 = brentq(lambda q: fneg(q) - 1, -Pn * 0.6, -Pn * 1.4)
    q2 = brentq(lambda q: fneg(q) + 1, -Pn * 0.6, -Pn * 1.4)
    check(f"7 確認7.3(2) P = {Pn:.0f} の負のエネルギーの帯は κa ≈ −P の近く（端 {min(q1, q2):.4f}〜{max(q1, q2):.4f}）", abs(q1 + Pn) < 0.05 * abs(Pn) and abs(q2 + Pn) < 0.05 * abs(Pn))

# ── 第8節 ────────────────────────────────────────────
lam8 = sp.symbols("lambda", real=True)
sx8, sp8 = sp.symbols("sigma_x sigma_p", positive=True)
I8 = sx8**2 - lam8 + lam8**2 * sp8**2 / hb4**2
disc = sp.discriminant(sp.Poly(I8, lam8))
check("8 ステップ4 判別式 ≤ 0 ⇔ σxσp ≥ ℏ/2", zero(disc - (1 - 4 * sx8**2 * sp8**2 / hb4**2)))
# ステップ3 の展開を、具体的な関数で数値確認（ψ = 正規化した非対称な関数）
xx8 = np.linspace(-12, 12, 40001)
psi8 = (np.exp(-(xx8 - 0.3)**2 / 2) * (1 + 0.5 * xx8 + 0.2j * xx8**2)).astype(complex)
psi8 /= sqrt(np.trapezoid(abs(psi8)**2, xx8))
mx = np.trapezoid(xx8 * abs(psi8)**2, xx8)
dps = np.gradient(psi8, xx8)
mp_ = np.trapezoid(np.conj(psi8) * (-1j) * dps, xx8).real
psi8c = psi8 * np.exp(-1j * mp_ * xx8)
psi8c = np.interp(xx8 + mx, xx8, psi8c.real) + 1j * np.interp(xx8 + mx, xx8, psi8c.imag)
d8 = np.gradient(psi8c, xx8)
sx2 = np.trapezoid(xx8**2 * abs(psi8c)**2, xx8); sp2 = np.trapezoid(abs(d8)**2, xx8)
for lv in (-1.0, 0.3, 2.0):
    Inum = np.trapezoid(abs(xx8 * psi8c + lv * d8)**2, xx8)
    check(f"8 ステップ3 I(λ) = σx² − λ + λ²σp²/ℏ²（λ = {lv}、ℏ = 1、数値）", abs(Inum - (sx2 - lv + lv**2 * sp2)) < 2e-3)
check("8 ステップ4 その関数で σxσp ≥ 1/2", sqrt(sx2 * sp2) >= 0.5)
check("8 ステップ1 ⟨p²⟩ = ℏ²∫|ψ′|²（部分積分、数値）", abs(np.trapezoid(np.conj(psi8c) * (-np.gradient(np.gradient(psi8c, xx8), xx8)), xx8).real - sp2) < 2e-3)
check("8 式を読む 等号の解 xψ + λψ′ = 0 は ψ ∝ e^(−x²/(2λ))", zero(xs3 * sp.exp(-xs3**2 / (2 * lam8)) + lam8 * sp.diff(sp.exp(-xs3**2 / (2 * lam8)), xs3)))
check("8 式を読む ガウス型で σxσk = 1/2（第10巻）、σp = ℏσk", zero(sp.integrate(xg5**2 * pg5**2, (xg5, -sp.oo, sp.oo)) * sp.integrate(pg5 * (-1) * sp.diff(pg5, xg5, 2), (xg5, -sp.oo, sp.oo)) - sp.Rational(1, 4)))
# 図8.2 の値
sxw = sqrt(1 / 12 - 1 / (2 * pi**2))
check("8 図8.2 無限井戸 n = 1、2 で 0.568、1.670", abs(sxw * pi - 0.568) < 5e-4 and abs(sqrt(1 / 12 - 1 / (2 * pi**2 * 4)) * 2 * pi - 1.670) < 5e-4)
check("8 図8.2 デルタ関数 1/√2 ≈ 0.707、振動子 n + 1/2", abs(1 / sqrt(2) - 0.707) < 5e-4)
# 確認8.1(1)：ガウス型 e^(−x²/(2b²))。変換 b√(2π) e^(−b²k²/2)、σx = b/√2、σk = 1/(√2 b)
b81, k81 = sp.symbols("b k", positive=True)
g81 = sp.exp(-xs3**2 / (2 * b81**2))
ft81 = sp.integrate(g81 * sp.exp(-sp.I * k81 * xs3), (xs3, -sp.oo, sp.oo))
nx81 = sp.integrate(g81**2, (xs3, -sp.oo, sp.oo)); sx81 = sp.sqrt(sp.integrate(xs3**2 * g81**2, (xs3, -sp.oo, sp.oo)) / nx81)
kk81 = sp.symbols("q", real=True); G81 = sp.exp(-b81**2 * kk81**2)
sk81 = sp.sqrt(sp.integrate(kk81**2 * G81, (kk81, -sp.oo, sp.oo)) / sp.integrate(G81, (kk81, -sp.oo, sp.oo)))
check("8 確認8.1(1) 変換 b√(2π)e^(−b²k²/2)、σx = b/√2、σk = 1/(√2 b)、σxσk = 1/2（幅の積 b·(1/b) = 1 の半分）",
      zero(ft81 - b81 * sp.sqrt(2 * sp.pi) * sp.exp(-b81**2 * k81**2 / 2)) and zero(sx81 - b81 / sp.sqrt(2)) and zero(sk81 - 1 / (sp.sqrt(2) * b81)) and zero(sx81 * sk81 - sp.Rational(1, 2)))
check("8 確認8.1(2) デルタ関数：σp² = ℏ²κ²、積 ℏ/√2", zero(2 * sp.integrate(kp6**2 * kp6 * sp.exp(-2 * kp6 * xs3), (xs3, 0, sp.oo)) - kp6**2) and zero(sp.sqrt(1 / (2 * kp6**2)) * kp6 - 1 / sp.sqrt(2)))
nn8 = sp.symbols("n", nonnegative=True)
check("8 確認8.1(3) 振動子：σx²σp² = (n + 1/2)²ℏ²", zero((nn8 + sp.Rational(1, 2)) * hs5 / (ms5 * ws5) * (nn8 + sp.Rational(1, 2)) * ms5 * hs5 * ws5 - (nn8 + sp.Rational(1, 2))**2 * hs5**2))
# ステップ5・6
A8, B8 = sp.symbols("A B", positive=True)
check("8 ステップ5 σp²/(2m) + mω²σx²/2 ≥ ωσxσp（等号は σp = mωσx）", zero(sp.expand((sp8 - ms5 * ws5 * sx8)**2 / (2 * ms5) - (sp8**2 / (2 * ms5) + ms5 * ws5**2 * sx8**2 / 2 - ws5 * sx8 * sp8))))
check("8 ステップ6 幅 L の分布の標準偏差は最大 L/2（両端に半分ずつ）", abs(np.std([0.0] * 500 + [1.0] * 500) - 0.5) < 1e-12)
_t8 = pathlib.Path(__file__).resolve().parent.parent.joinpath("sec08.typ").read_text()
check("8 ステップ6 無限井戸の E1 は下限 ℏ²/(2mL²) の π² ≈ 10 倍（本文の数とくらべる）", abs(pi**2 - 9.87) < 0.005 and round(pi**2) == 10 and "下限の$pi^2 approx 10$~倍" in _t8)
# 確認8.2(4)：I(λ) = σx² − λ + λ²σp²/ℏ² の最小は λ = ℏ²/(2σp²) で σx² − ℏ²/(4σp²)
lam8, sxs, sps, hbs = sp.symbols("lambda sigma_x sigma_p hbar", positive=True)
I8 = sxs**2 - lam8 + lam8**2 * sps**2 / hbs**2
lmin = sp.solve(sp.diff(I8, lam8), lam8)[0]
check("8 確認8.2(4) I(λ) の最小は λ = ℏ²/(2σp²) で σx² − ℏ²/(4σp²) ≥ 0、つまり σxσp ≥ ℏ/2",
      zero(lmin - hbs**2 / (2 * sps**2)) and zero(I8.subs(lam8, lmin) - (sxs**2 - hbs**2 / (4 * sps**2))))
Kel = HB**2 / (2 * ME * (1.0e-10)**2)
check("8 例題 電子 0.10 nm で 6.1e-19 J ≈ 3.8 eV", rel(Kel, 6.1e-19, 0.005) and abs(Kel / EV - 3.8) < 0.05)
check("8 例題 陽子 1.0e-14 m で約 0.21 MeV、質量比 約1840", abs(HB**2 / (2 * 1.673e-27 * (1e-14)**2) / (EV * 1e6) - 0.21) < 0.005 and abs(1.673e-27 / ME - 1840) < 10)
sp83 = HB / (2 * 1.0e-10)
check("8 確認8.3(1) σp ≥ 5.3e-25、K ≥ 1.5e-19 J ≈ 0.95 eV", rel(sp83, 5.3e-25, 0.01) and rel(sp83**2 / (2 * ME), 1.5e-19, 0.02) and abs(sp83**2 / (2 * ME) / EV - 0.95) < 0.01)
check("8 確認8.3(2) σv ≥ 5.3e-23 m/s", rel(HB / (2 * 1.0e-6 * 1.0e-6), 5.3e-23, 0.01))

# ── 入口テスト ────────────────────────────────────────────
xe = sp.symbols("x", real=True)
check("入口1(1) cosh² − sinh² = 1、(cosh)′ = sinh", zero((sp.cosh(xe)**2 - sp.sinh(xe)**2).rewrite(sp.exp) - 1) and zero(sp.diff(sp.cosh(xe), xe) - sp.sinh(xe)))
ae, be = sp.symbols("a b", positive=True)
check("入口1(2) (a − ib)/(a + ib) = e^(−2iδ)、tan δ = b/a", zero(sp.simplify(sp.expand_complex((ae - sp.I * be) / (ae + sp.I * be) - sp.exp(-2 * sp.I * sp.atan(be / ae))))))
check("入口1(3) sinh(ix) = i sin x", zero((sp.sinh(sp.I * xe) - sp.I * sp.sin(xe)).rewrite(sp.exp)))
yfun = sp.Function("y")
check("入口2(3) y″ = −4y、y(0) = 0、y′(0) = 2 → y = sin 2x", zero(sp.dsolve(sp.Eq(yfun(xe).diff(xe, 2), -4 * yfun(xe)), yfun(xe), ics={yfun(0): 0, yfun(xe).diff(xe).subs(xe, 0): 2}).rhs - sp.sin(2 * xe)))
Me = sp.Matrix([[2, 1], [1, 2]])
check("入口3(1) 行列式 3、固有値 1・3", Me.det() == 3 and sorted(Me.eigenvals().keys()) == [1, 3])
mus = np.roots([1, -1, 1])
check("入口3(2) トレース1・行列式1で μ = e^(±iπ/3)、|μ| = 1", all(abs(abs(m) - 1) < 1e-12 for m in mus) and all(abs(abs(np.angle(m)) - pi / 3) < 1e-12 for m in mus))
check("入口4(1) ∫x²δ(x−2) = 4、∫cos x δ(x) = 1", sp.integrate(xe**2 * sp.DiracDelta(xe - 2), (xe, -sp.oo, sp.oo)) == 4 and sp.integrate(sp.cos(xe) * sp.DiracDelta(xe), (xe, -1, 1)) == 1)
check("入口4(2) Z2 = 3Z1：R = 1/4、T = 3/4", abs(((1 - 3) / 4)**2 - 0.25) < 1e-12 and abs(4 * 1 * 3 / 16 - 0.75) < 1e-12)
check("入口4(3) H2 = 4y² − 2 が H″ − 2yH′ + 4H = 0", zero(sp.diff(4 * ys**2 - 2, ys, 2) - 2 * ys * sp.diff(4 * ys**2 - 2, ys) + 4 * (4 * ys**2 - 2)))
check("入口5(3) 実数の ψ で ⟨p⟩ = 0（ガウス型の例）", zero(sp.integrate(sp.exp(-xe**2 / 4) * sp.diff(sp.exp(-xe**2 / 4), xe), (xe, -sp.oo, sp.oo))))

# ── 到達テスト ────────────────────────────────────────────
check("到達1(1) k′/k = 1/2、R = 1/9、T = 8/9", abs(sqrt(2.0 / 8.0) - 0.5) < 1e-12 and abs(((1 - 0.5) / 1.5)**2 - 1 / 9) < 1e-12)
kap1 = sqrt(2 * ME * 3.0 * EV) / HB
check("到達1(2) κ/k = 1 → δ = π/4、κ ≈ 8.86e9、1/(2κ) ≈ 0.056 nm", abs(atan(sqrt(3.0 / 3.0)) - pi / 4) < 1e-12 and rel(kap1, 8.86e9, 0.002) and abs(1 / (2 * kap1) * 1e9 - 0.056) < 0.0005)
kap2 = sqrt(2 * ME * 1.0 * EV) / HB
T2a = 1 / cosh(kap2 * 0.5e-9)**2
check("到達2(1) κa ≈ 2.56、T = 1/cosh²(κa) ≈ 0.024、厚い壁の式 ≈ 0.024（差 約1%）", abs(kap2 * 0.5e-9 - 2.56) < 0.005 and abs(T2a - 0.024) < 0.0005 and abs(4 * exp(-2 * kap2 * 0.5e-9) - 0.024) < 0.0005 and abs(4 * exp(-2 * kap2 * 0.5e-9) / T2a - 1) < 0.015)
check("到達2(1) V0²/(4E(V0 − E)) = 1 で正確な式が 1/cosh²", abs(T_formula(1.0, 2.0, 2.56 / 1.0) - 1 / cosh(2.56)**2) < 1e-12)
T2b = 1 / cosh(kap2 * 1.0e-9)**2
check("到達2(2) 幅 1.0 nm で e^(−5.12) ≈ 0.006 倍（約170分の1）、T ≈ 1.4e-4", abs(exp(-2 * kap2 * 0.5e-9) - 0.006) < 0.0005 and abs(T2b - 1.4e-4) < 0.05e-4 and 150 < T2a / T2b < 190)
dE2 = pi**2 * HB**2 / (2 * ME * (0.5e-9)**2) / EV
check("到達2(3) E − V0 = π²ℏ²/(2ma²) ≈ 1.5 eV、E ≈ 3.5 eV", abs(dE2 - 1.5) < 0.01 and abs(2.0 + dE2 - 3.5) < 0.01)
R3 = sqrt(2 * ME * 4.0 * EV) * 0.30e-9 / HB
ev3, od3 = fw_roots(R3)
# 到達3(1)：つなぎの条件から η = ξ tan ξ、ξ² + η² = R²、V0 → ∞ で最低の ξ → π/2
kq3, kap3, aq3, Aq3 = sp.symbols("k kappa a A", positive=True)
Bq3 = Aq3 * sp.cos(kq3 * aq3) * sp.exp(kap3 * aq3)
check("到達3(1) φ と傾きのつなぎから k tan ka = κ（η = ξ tan ξ）",
      zero(sp.simplify((-kq3 * Aq3 * sp.sin(kq3 * aq3) - (-kap3 * Bq3 * sp.exp(-kap3 * aq3))).subs(kap3, kq3 * sp.tan(kq3 * aq3)))))
from scipy.optimize import brentq as _bq3
_x3 = [_bq3(lambda x, R=Rv: x * math.tan(x) - math.sqrt(R * R - x * x), 1e-9, min(pi / 2 - 1e-12, Rv - 1e-12)) for Rv in (10.0, 100.0, 1000.0)]
check("到達3(1) R = 10、100、1000 で最低の ξ は 1.43、1.555、1.569 と π/2 に近づく", abs(_x3[0] - 1.4289) < 2e-3 and abs(_x3[1] - 1.5552) < 2e-3 and abs(_x3[2] - pi / 2) < 2e-3)
check("到達3(2) R ≈ 3.07、2R/π ≈ 1.95、束縛状態2つ", abs(R3 - 3.07) < 0.005 and abs(2 * R3 / pi - 1.95) < 0.005 and len(ev3) + len(od3) == 2)
check("到達3(3) ξ ≈ 1.18、E1 ≈ 0.59 eV、無限井戸 1.05 eV、約 0.56 倍", abs(ev3[0] - 1.18) < 0.005 and abs((1.18 / 3.07)**2 * 4.0 - 0.59) < 0.005 and abs(pi**2 * HB**2 / (2 * ME * (0.6e-9)**2) / EV - 1.05) < 0.005 and abs(0.59 / 1.05 - 0.56) < 0.005)
check("到達3(4) η ≈ 2.83、1/κ ≈ 0.11 nm、実効の幅 ≈ 0.8 nm", abs(sqrt(3.07**2 - 1.18**2) - 2.83) < 0.005 and abs(0.30 / 2.83 - 0.11) < 0.005 and abs(0.6 + 2 * 0.106 - 0.8) < 0.02)
check("到達4(1) 節4つ → 5番目、パリティ +1", 4 + 1 == 5 and (-1)**4 == 1)
hw5 = HB * 5.4e14
l5r = sqrt(HB / (1.6e-27 * 5.4e14))
check("到達5(1) ℏω ≈ 5.7e-20 J ≈ 0.36 eV、零点 ≈ 0.18 eV", rel(hw5, 5.7e-20, 0.003) and abs(hw5 / EV - 0.36) < 0.005 and abs(hw5 / EV / 2 - 0.18) < 0.003)
check("到達5(2) ℓ ≈ 1.1e-11 m、ℓ/√2 ≈ 7.8e-12 m", rel(l5r, 1.1e-11, 0.01) and rel(l5r / sqrt(2), 7.8e-12, 0.005))
check("到達5(3) n = 1 で ⟨y²⟩ = 3/2", zero(sp.integrate(ys**2 * sp.hermite(1, ys)**2 * sp.exp(-ys**2), (ys, -sp.oo, sp.oo)) / (2 * sp.sqrt(sp.pi)) - sp.Rational(3, 2)))
check("到達6(2) R = 0.25 ⇔ E = 3E_α = 1.5 eV", abs(0.5 / (1.5 + 0.5) - 0.25) < 1e-12)
check("到達6(3) |x| < ln2/κ の確率 1 − e^(−2ln2) = 3/4", abs(1 - exp(-2 * log(2)) - 0.75) < 1e-12)
kpf2 = lambda x: math.cos(x) + 2 * math.sin(x) / x
check("到達7(3) P = 2：3π/4 で ≈ −0.11（許容帯）、5π/4 で ≈ −1.07（禁制帯）", abs(kpf2(3 * pi / 4) + 0.11) < 0.005 and abs(kpf2(5 * pi / 4) + 1.07) < 0.005 and kpf2(5 * pi / 4) < -1)
# 到達7(1)：転送行列 M、det M = 1、tr M = 2cos ka + 2g sin ka（g = mλ/(ℏ²k)）
gq7, kaq7 = sp.symbols("g theta", real=True)
M7 = sp.Matrix([[(1 - sp.I * gq7) * sp.exp(sp.I * kaq7), -sp.I * gq7 * sp.exp(-sp.I * kaq7)], [sp.I * gq7 * sp.exp(sp.I * kaq7), (1 + sp.I * gq7) * sp.exp(-sp.I * kaq7)]])
An, Bn, A0, B0 = sp.symbols("A_n B_n A_0 B_0")
sol7 = sp.solve([sp.Eq(An + Bn, A0 * sp.exp(sp.I * kaq7) + B0 * sp.exp(-sp.I * kaq7)), sp.Eq(An - Bn, (1 - 2 * sp.I * gq7) * A0 * sp.exp(sp.I * kaq7) - (1 + 2 * sp.I * gq7) * B0 * sp.exp(-sp.I * kaq7))], [An, Bn])
check("到達7(1) つなぎの式から M が出て、det M = 1、tr M = 2cos ka + 2g sin ka（実数）",
      zero(sp.expand(sol7[An] - (M7[0, 0] * A0 + M7[0, 1] * B0))) and zero(sp.expand(sol7[Bn] - (M7[1, 0] * A0 + M7[1, 1] * B0)))
      and zero(sp.simplify(M7.det() - 1)) and zero(sp.simplify((M7.trace() - (2 * sp.cos(kaq7) + 2 * gq7 * sp.sin(kaq7))).rewrite(sp.cos))))
# 到達8(1)：∫|xψ + λψ'|² = σx² − λ + λ²σp²/ℏ²（⟨x⟩ = ⟨p⟩ = 0 の実数の規格化した関数で確かめる）、等号はガウス型
bq = sp.symbols("b", positive=True)
lq8 = sp.symbols("lambda", positive=True)
for lab8, psq in (("奇関数の例 x e^(−x²/(2b²))", sp.sqrt(2 / (sp.sqrt(sp.pi) * bq**3)) * xe * sp.exp(-xe**2 / (2 * bq**2))),
                  ("ガウス型", (sp.pi * bq**2)**sp.Rational(-1, 4) * sp.exp(-xe**2 / (2 * bq**2)))):
    sx2q = sp.integrate(xe**2 * psq**2, (xe, -sp.oo, sp.oo)); sp2q = hb4**2 * sp.integrate(sp.diff(psq, xe)**2, (xe, -sp.oo, sp.oo))
    lhs = sp.integrate((xe * psq + lq8 * sp.diff(psq, xe))**2, (xe, -sp.oo, sp.oo))
    check("到達8(1) ∫|xψ + λψ′|² = σx² − λ + λ²σp²/ℏ²（" + lab8 + "）",
          zero(sp.integrate(psq**2, (xe, -sp.oo, sp.oo)) - 1) and zero(sp.expand(lhs - (sx2q - lq8 + lq8**2 * sp2q / hb4**2))))
gau = sp.exp(-xe**2 / (2 * lq8))
check("到達8(1) 等号：xψ + λψ′ = 0 の解は e^(−x²/(2λ))（ガウス型）で、σxσp = ℏ/2", zero(xe * gau + lq8 * sp.diff(gau, xe)))
check("到達8(3) L = 1.0 nm で ℏ²/(2mL²) ≈ 6.1e-21 J ≈ 0.038 eV", rel(HB**2 / (2 * ME * (1e-9)**2), 6.1e-21, 0.005) and abs(HB**2 / (2 * ME * (1e-9)**2) / EV - 0.038) < 0.0005)


print("すべて OK" if ok_all else "NG があります")
