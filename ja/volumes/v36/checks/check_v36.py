#!/usr/bin/env python3
"""第36巻「統計力学Ⅱ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v36/checks/check_v36.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math
from math import comb, exp, log, sqrt, pi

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


KB = 1.381e-23
H = 6.626e-34
NA = 6.022e23
R = 8.314
AMU = 1.661e-27

# ── 第1節 ────────────────────────────────────────────
bt, ee_, Eb, Cb, Ei_, Tq = sp.symbols("beta epsilon E C E_i T", positive=True)
check("1 式を読む：300 K で k_BT ≈ 4.14×10⁻²¹ J ≈ 1/40 eV", rel(KB * 300, 4.14e-21, 0.002) and abs(KB * 300 / 1.602e-19 - 1 / 40) < 0.001)
check("1 式を読む：要素1つの上の確率 e^(−βε)/(1 + e^(−βε)) = 1/(e^(βε) + 1)", zero(sp.exp(-bt * ee_) / (1 + sp.exp(-bt * ee_)) - 1 / (sp.exp(bt * ee_) + 1)))
Tf = sp.Function("T")
check("1 ステップ3：∂²S/∂E² = d(1/T)/dE = −1/(T²C)（C = dE/dT）、2次/1次 = E_i/(2TC)",
      zero(sp.diff(1 / Tf(Eb), Eb).subs(sp.Derivative(Tf(Eb), Eb), 1 / Cb) + 1 / (Tf(Eb) ** 2 * Cb))
      and zero((Ei_**2 / (2 * Tq**2 * Cb)) / (Ei_ / Tq) - Ei_ / (2 * Tq * Cb)))
mN2 = 28 * AMU
check("1 例題：窒素 4.65×10⁻²⁶ kg、250 K で z0 = k_BT/(mg) ≈ 7.6 km", rel(mN2, 4.65e-26, 0.002) and rel(KB * 250 / (4.65e-26 * 9.8), 7.6e3, 0.005))
Pn = [comb(20, n) * exp(-n) for n in range(21)]
check("1 ステップ6・図1.2：N = 20、βε = 1 で C(20,n)e^(−n) は n = 5 で最大、N/(e + 1) ≈ 5.4", int(np.argmax(Pn)) == 5 and abs(20 / (math.e + 1) - 5.38) < 0.01)
w11 = [1, exp(-1), exp(-2)]
Z11 = sum(w11)
check("1.1(1)：確率 0.665、0.245、0.090、平均 0.425ε", abs(w11[0] / Z11 - 0.665) < 0.0005 and abs(w11[1] / Z11 - 0.245) < 0.0005 and abs(w11[2] / Z11 - 0.090) < 0.0005
      and abs((w11[1] + 2 * w11[2]) / Z11 - 0.425) < 0.0005 and abs(0.245 + 0.180 - 0.425) < 1e-9)
mO2 = 32 * AMU
z0O, z0N = KB * 250 / (mO2 * 9.8), KB * 250 / (4.65e-26 * 9.8)
check("1.2：酸素 5.315×10⁻²⁶ kg、z0 ≈ 6.6 km、10 km で比は e^(−0.189) ≈ 0.83 倍",
      rel(mO2, 5.315e-26, 0.001) and rel(z0O, 6.63e3, 0.003) and abs(-1e4 / z0O + 1e4 / z0N + 0.189) < 0.001 and abs(exp(-0.189) - 0.83) < 0.003)
w13 = [comb(3, n) * exp(-n) for n in range(4)]
Z13 = sum(w13)
check("1.3：確率 0.391、0.431、0.159、0.019（最大は ε）、和 = (1 + e^(−1))³ ≈ 2.559",
      all(abs(w / Z13 - r) < 0.0006 for w, r in zip(w13, (0.391, 0.431, 0.159, 0.019))) and int(np.argmax(w13)) == 1
      and abs(Z13 - (1 + exp(-1)) ** 3) < 1e-12 and abs(Z13 - 2.559) < 0.0005)

xq = sp.symbols("x", positive=True)
Z1 = 1 + sp.exp(-bt * ee_)
check("2 ステップ1：要素1つの2準位系で −∂ln Z/∂β = ε/(e^(βε) + 1)", zero(-sp.diff(sp.log(Z1), bt) - ee_ / (sp.exp(bt * ee_) + 1)))
check("2 図2.1：S/k_B = 3 ln E、β = 1.5 で接点 E* = 2、切片 3 ln 2 − 3 ≈ −0.92", abs(3 / 2.0 - 1.5) < 1e-12 and abs(3 * log(2) - 3 + 0.92) < 0.005)
Eg, Ng = sp.symbols("E N", positive=True)
check("2 ステップ2・3：W ∝ E^(N−1) なら ln Z と頂上の項の対数の差は ln N の程度（N = 10⁴ で数値）",
      abs((math.lgamma(1e4) - 1e4 * log(1.0)) - ((1e4 - 1) * log(1e4 - 1) - (1e4 - 1)) - 0.5 * log(2 * pi * (1e4 - 1))) < 1e-3)
Tt = sp.symbols("T", positive=True)
kB_ = sp.symbols("k_B", positive=True)
Zs = sp.Function("Z")
Fexpr = -kB_ * Tt * sp.log(Zs(1 / (kB_ * Tt)))
Uexpr = Fexpr - Tt * sp.diff(Fexpr, Tt)
check("2 式を読む・2.3(1)：U = F − T∂F/∂T（F = −k_BT ln Z）は −∂ln Z/∂β",
      zero(sp.simplify(Uexpr - (-sp.diff(sp.log(Zs(bt)), bt)).subs(bt, 1 / (kB_ * Tt)))))
F_ex = -8.314 * 5.0 * log(1 + exp(-2))
U_ex = 8.314 * 10 / (exp(2) + 1)
check("2 例題：F ≈ −5.28 J、U ≈ 9.91 J、S = (U − F)/T ≈ 3.04 J/K = R[ln(1 + e⁻²) + 2/(e² + 1)]、R ln 2 ≈ 5.76",
      abs(F_ex + 5.28) < 0.005 and abs(U_ex - 9.91) < 0.005 and abs((U_ex - F_ex) / 5.0 - 3.04) < 0.005
      and abs((U_ex - F_ex) / 5.0 - 8.314 * (log(1 + exp(-2)) + 2 / (exp(2) + 1))) < 1e-9 and abs(8.314 * log(2) - 5.76) < 0.005)
Z21 = 1 + sp.exp(-bt * ee_) + sp.exp(-2 * bt * ee_)
E21 = sp.simplify(-sp.diff(sp.log(Z21), bt))
check("2.1(1)：⟨E⟩ = ε(x + 2x²)/(1 + x + x²)、k_BT = ε で 0.425ε", zero(E21 - ee_ * (sp.exp(-bt * ee_) + 2 * sp.exp(-2 * bt * ee_)) / Z21)
      and abs(float(E21.subs({bt: 1, ee_: 1})) - 0.425) < 0.0005)
check("2.1(2)：Z → 1（T → 0）、Z → 3（T → ∞）", sp.limit(Z21.subs(ee_, 1), bt, sp.oo) == 1 and Z21.subs(bt, 0) == 3)
z22 = 1 / (1 - sp.exp(-bt * ee_))
E22 = sp.simplify(-sp.diff(sp.log(z22), bt))
C22 = sp.simplify(sp.diff(E22.subs(bt, 1 / (kB_ * Tt)), Tt))
check("2.2：z = Σx^n = 1/(1−x)、⟨E⟩ = ε/(e^(βε) − 1)、高温で k_BT、C = k_B(βε)²e^(βε)/(e^(βε) − 1)² → k_B、低温で 0",
      zero(sp.summation(xq**sp.Symbol("n", integer=True, nonnegative=True), (sp.Symbol("n", integer=True, nonnegative=True), 0, sp.oo)).subs(xq, sp.Rational(1, 2)) - 2)
      and zero(E22 - ee_ / (sp.exp(bt * ee_) - 1)) and sp.limit(E22 * bt, bt, 0) == 1
      and all(abs(float((C22 - (kB_ * (ee_ / (kB_ * Tt)) ** 2 * sp.exp(ee_ / (kB_ * Tt)) / (sp.exp(ee_ / (kB_ * Tt)) - 1) ** 2)).subs({kB_: 1, ee_: 1, Tt: tv}))) < 1e-12 for tv in (0.3, 1.0, 3.0))
      and abs(float((C22 / kB_).subs({kB_: 1, ee_: 1, Tt: 100})) - 1) < 1e-4 and float((C22 / kB_).subs({kB_: 1, ee_: 1, Tt: 0.05})) < 1e-6)
Ps = [exp(-e) for e in (0, 0.7, 1.9, 3.1)]
Zp = sum(Ps)
Em = sum(e * p for e, p in zip((0, 0.7, 1.9, 3.1), Ps)) / Zp
check("2.3(2)：−Σ P ln P = ln Z + β⟨E⟩（数値の例で）", abs(-sum((p / Zp) * log(p / Zp) for p in Ps) - (log(Zp) + Em)) < 1e-12)

# ── 第3節 ────────────────────────────────────────────
mq, Vq, Nq, hq, px = sp.symbols("m V N h p_x", positive=True)
check("3 ステップ2：∫e^(−βp²/(2m)) dp = √(2πm/β)", zero(sp.integrate(sp.exp(-bt * px**2 / (2 * mq)), (px, -sp.oo, sp.oo)) - sp.sqrt(2 * sp.pi * mq / bt)))
zq = Vq * (2 * sp.pi * mq / (bt * hq**2)) ** sp.Rational(3, 2)
lnZ3 = Nq * sp.log(zq) - (Nq * sp.log(Nq) - Nq)
F3 = -lnZ3 / bt
F3T = F3.subs(bt, 1 / (kB_ * Tt))
check("3 定理：F = −Nk_BT[ln((V/N)(2πmk_BT/h²)^(3/2)) + 1]",
      zero(sp.expand_log(F3T + Nq * kB_ * Tt * (sp.log(Vq / Nq * (2 * sp.pi * mq * kB_ * Tt / hq**2) ** sp.Rational(3, 2)) + 1), force=True)))
check("3 ステップ4：P = −∂F/∂V = Nk_BT/V、⟨E⟩ = −∂ln Z/∂β = 3N/(2β)", zero(-sp.diff(F3T, Vq) - Nq * kB_ * Tt / Vq) and zero(-sp.diff(lnZ3, bt) - 3 * Nq / (2 * bt)))
S3 = -sp.diff(F3T, Tt)
check("3 ステップ5：S = −∂F/∂T はサッカー-テトロードの式、μ = ∂F/∂N = −k_BT ln(z/N)",
      zero(sp.expand_log(S3 - Nq * kB_ * (sp.log(Vq / Nq * (2 * sp.pi * mq * kB_ * Tt / hq**2) ** sp.Rational(3, 2)) + sp.Rational(5, 2)), force=True))
      and zero(sp.expand_log(sp.diff(F3T, Nq) + kB_ * Tt * sp.log(zq.subs(bt, 1 / (kB_ * Tt)) / Nq), force=True)))
kg_, m_, s_ = sp.symbols("kg_u m_u s_u", positive=True)
J_ = kg_ * m_**2 / s_**2
check("3 式を読む：(2πmk_BT/h²) の単位は kg·J/(J·s)² = 1/m²", zero(kg_ * J_ / (J_ * s_) ** 2 - 1 / m_**2))
mHe, mAr = 6.646e-27, 6.634e-26
lam = lambda m, T: H / sqrt(2 * pi * m * KB * T)
zN = lambda m, T, P=1.0e5: (KB * T / P) * (2 * pi * m * KB * T / H**2) ** 1.5
check("3 式を読む：300 K のヘリウムで h/√(2πmk_BT) ≈ 5.0×10⁻¹¹ m；1 cm³ のアルゴン（298 K）で z ≈ 2.4×10²⁶、N ≈ 2.4×10¹⁹",
      rel(lam(mHe, 300), 5.0e-11, 0.01) and rel(1e-6 / lam(mAr, 298) ** 3, 2.44e26, 0.01) and rel(1e-6 * 1.0e5 / (KB * 298), 2.43e19, 0.01))
check("3 例題：アルゴン 298 K で ln(z/N) ≈ 16.12、μ ≈ −6.63×10⁻²⁰ J ≈ −0.414 eV、1 mol で約 −40 kJ/mol",
      abs(log(zN(mAr, 298)) - 16.12) < 0.005 and rel(KB * 298 * 16.12, 6.634e-20, 0.002) and abs(-KB * 298 * 16.12 / 1.602e-19 + 0.414) < 0.001
      and abs(-KB * 298 * 16.12 * NA / 1e3 + 40.0) < 0.1)
Ts = np.linspace(1, 5, 4001)
T1 = Ts[np.argmin(abs(np.array([zN(mHe, t) for t in Ts]) - 1))]
check("3 図3.2：ヘリウム 1.0×10⁵ Pa で z/N ∝ T^(5/2)、z = N は約 1.9 K", abs(T1 - 1.9) < 0.03 and abs(zN(mHe, 40) / zN(mHe, 10) - 4**2.5) < 1e-6)
gq, Lq, zz = sp.symbols("g L z_h", positive=True)
zpos = sp.integrate(sp.exp(-bt * mq * gq * zz), (zz, 0, Lq))
check("3.1(1)：∫_0^L e^(−βmgz) dz = (1 − e^(−βmgL))/(βmg)", zero(zpos - (1 - sp.exp(-bt * mq * gq * Lq)) / (bt * mq * gq)))
z31 = (bt ** sp.Rational(-3, 2)) / bt
check("3.1(2)：βmgL ≫ 1 で z ∝ β^(−5/2)、⟨E⟩ = 5k_BT/2、⟨mgz⟩ = k_BT", zero(-sp.diff(sp.log(z31), bt) - sp.Rational(5, 2) / bt)
      and zero(sp.integrate(mq * gq * zz * sp.exp(-bt * mq * gq * zz), (zz, 0, sp.oo)) / sp.integrate(sp.exp(-bt * mq * gq * zz), (zz, 0, sp.oo)) - 1 / bt))
check("3.2：300 K で V/N ≈ 4.14×10⁻²⁶ m³、2πmk_BT/h² ≈ 3.94×10²⁰、z/N ≈ 3.2×10⁵；4.2 K で V/N ≈ 5.80×10⁻²⁸、^(3/2) ≈ 1.30×10²⁸、z/N ≈ 7.5；μ ≈ −0.33 eV",
      rel(KB * 300 / 1e5, 4.14e-26, 0.002) and rel(2 * pi * mHe * KB * 300 / H**2, 3.94e20, 0.002) and rel(zN(mHe, 300), 3.24e5, 0.005)
      and rel(KB * 4.2 / 1e5, 5.80e-28, 0.002) and rel((2 * pi * mHe * KB * 4.2 / H**2) ** 1.5, 1.30e28, 0.005) and abs(zN(mHe, 4.2) - 7.5) < 0.05
      and abs(log(3.24e5) - 12.7) < 0.02 and rel(KB * 300 * log(zN(mHe, 300)), 5.26e-20, 0.003) and abs(-KB * 300 * log(zN(mHe, 300)) / 1.602e-19 + 0.33) < 0.005)
C33 = sp.diff(ee_ / (sp.exp(ee_ / (kB_ * Tt)) + 1), Tt)
check("3.3：内部の2準位の熱容量 = k_B(βε)²e^(βε)/(e^(βε) + 1)²（山は k_BT ≈ 0.42ε で 0.44k_B）",
      all(abs(float((C33 - kB_ * (ee_ / (kB_ * Tt)) ** 2 * sp.exp(ee_ / (kB_ * Tt)) / (sp.exp(ee_ / (kB_ * Tt)) + 1) ** 2).subs({kB_: 1, ee_: 1, Tt: tv}))) < 1e-12 for tv in (0.2, 0.5, 2.0)))

# ── 第4節 ────────────────────────────────────────────
Zb = sp.Function("Z")
lnZb = sp.log(Zb(bt))
check("4 ステップ1：∂²ln Z/∂β² = Z''/Z − (Z'/Z)²", zero(sp.diff(lnZb, bt, 2) - (sp.diff(Zb(bt), bt, 2) / Zb(bt) - (sp.diff(Zb(bt), bt) / Zb(bt)) ** 2)))
Ef = sp.Function("Ebar")
check("4 ステップ2：−∂⟨E⟩/∂β = k_BT²C_V（dT/dβ = −k_BT²）", zero(sp.diff((1 / (kB_ * bt)), bt) + kB_ * (1 / (kB_ * bt)) ** 2))
check("4 式を読む：要素1つで σ² = ε²x(1 − x) = k_BT²C（x = 1/(e^(βε) + 1)）",
      zero(sp.diff(sp.log(1 + sp.exp(-bt * ee_)), bt, 2) - ee_**2 * (1 / (sp.exp(bt * ee_) + 1)) * (1 - 1 / (sp.exp(bt * ee_) + 1))))
check("4 ステップ3：σ_E/⟨E⟩ = √(2/(3N))", zero(sp.sqrt(kB_ * Tt**2 * sp.Rational(3, 2) * Nq * kB_) / (sp.Rational(3, 2) * Nq * kB_ * Tt) - sp.sqrt(sp.Rational(2, 3) / Nq)))
N1 = 1.0e5 * 1e-18 / (KB * 300)
check("4 例題：1 μm で N ≈ 2.4×10⁷、√(2/(3N)) ≈ 1.7×10⁻⁴；10 nm で N ≈ 24、≈ 0.17",
      rel(N1, 2.41e7, 0.01) and rel(sqrt(2 / (3 * N1)), 1.66e-4, 0.01) and abs(N1 * 1e-6 - 24.1) < 0.1 and abs(sqrt(2 / (3 * N1 * 1e-6)) - 0.166) < 0.002)
ug = np.linspace(0.01, 3, 30001)
ok41 = True
for nn in (10, 100, 1000):
    k = 1.5 * nn
    lf = (k - 1) * np.log(ug) - k * ug
    f = np.exp(lf - lf.max())
    f /= np.trapezoid(f, ug)
    mean = np.trapezoid(ug * f, ug); sd = sqrt(np.trapezoid((ug - mean) ** 2 * f, ug))
    ok41 &= abs(mean - 1) < 1e-3 and abs(sd - sqrt(2 / (3 * nn))) < 2e-3
check("4 図4.1：E^(3N/2−1)e^(−βE) の平均は ⟨E⟩、相対的な幅は √(2/(3N))（N = 10、100、1000）", ok41)
Sfun = sp.Function("S")
check("4 ステップ4：(1/k_B)∂²S/∂E² = −1/(k_BT²C_V)（∂S/∂E = 1/T、∂T/∂E = 1/C_V）",
      zero(sp.diff(1 / Tf(Eb), Eb).subs(sp.Derivative(Tf(Eb), Eb), 1 / Cb) / kB_ + 1 / (kB_ * Tf(Eb) ** 2 * Cb)))
x41 = 1 / (math.e + 1)
check("4.1(2)：⟨E⟩ ≈ 26.9ε、σ ≈ 4.43ε（σ² ≈ 19.7ε²）", abs(100 * x41 - 26.9) < 0.05 and abs(sqrt(100 * math.e / (math.e + 1) ** 2) - 4.43) < 0.005
      and abs(100 * math.e / (math.e + 1) ** 2 - 19.7) < 0.05)
xx = exp(-1)
E2 = (0.24473 + 4 * 0.09003)
f41 = (xx + 2 * xx**2) / (1 + xx + xx**2)
v42 = xx * (1 + 4 * xx + xx**2) / (1 + xx + xx**2) ** 2
check("4.2：⟨E²⟩ ≈ 0.605ε²、分散 ≈ 0.424ε²、k_BT²C_V = x(1 + 4x + x²)/(1 + x + x²)² ≈ 0.424ε²（f′ の式も）",
      abs(E2 - 0.605) < 0.0005 and abs(E2 - f41**2 - 0.4244) < 0.0005 and abs(v42 - 0.4244) < 0.0005
      and zero(sp.diff((xq + 2 * xq**2) / (1 + xq + xq**2), xq) - (1 + 4 * xq + xq**2) / (1 + xq + xq**2) ** 2))
N43 = 1.0e5 * 1e-21 / (KB * 300)
check("4.3：σ/⟨E⟩ = 1/√(aN)；0.10 μm で N ≈ 2.4×10⁴、1/√(2.5N) ≈ 4×10⁻³", rel(N43, 2.41e4, 0.01) and abs(1 / sqrt(2.5 * N43) - 4.07e-3) < 0.05e-3)

# ── 第5節 ────────────────────────────────────────────
aq, xv, wq = sp.symbols("a x_v omega", positive=True)
I5 = sp.integrate(sp.exp(-bt * aq * xv**2), (xv, -sp.oo, sp.oo))
num5 = sp.integrate(aq * xv**2 * sp.exp(-bt * aq * xv**2), (xv, -sp.oo, sp.oo))
check("5 ステップ2：I = √(π/(βa))、⟨ax²⟩ = −d ln I/dβ = 1/(2β)（a によらない）",
      zero(I5 - sp.sqrt(sp.pi / (bt * aq))) and zero(num5 / I5 - 1 / (2 * bt)) and zero(-sp.diff(sp.log(I5), bt) - 1 / (2 * bt)))
z5 = sp.integrate(sp.exp(-bt * px**2 / (2 * mq)), (px, -sp.oo, sp.oo)) * sp.integrate(sp.exp(-bt * mq * wq**2 * xv**2 / 2), (xv, -sp.oo, sp.oo)) / hq
check("5 ステップ3・定義：z = 2π/(βhω)、⟨E⟩ = 1/β", zero(z5 - 2 * sp.pi / (bt * hq * wq)) and zero(-sp.diff(sp.log(z5), bt) - 1 / bt))
Ev = sp.symbols("E_v", positive=True)
check("5 式を読む：∫_0^∞ e^(−βE) dΩ（Ω = 2πE/(hω)）= 2π/(βhω)", zero(sp.integrate(2 * sp.pi / (hq * wq) * sp.exp(-bt * Ev), (Ev, 0, sp.oo)) - 2 * sp.pi / (bt * hq * wq)))
check("5 例題：k = 0.10 N/m、300 K で √(k_BT/k) ≈ 2.0×10⁻¹⁰ m", rel(sqrt(KB * 300 / 0.10), 2.04e-10, 0.01))
check("5 ステップ4：2乗の項 3、6、5、7 で (f/2)k_BT", [f / 2 for f in (3, 6, 5, 7)] == [1.5, 3.0, 2.5, 3.5])
check("5.1：3次元で z = (2π/(βhω))³、⟨E⟩ = 3k_BT；銅 ω = 3.0×10¹³ で ⟨x²⟩ ≈ 4.4×10⁻²³ m²、√ ≈ 6.6×10⁻¹² m（0.26 nm の約 2.5%）",
      zero(-sp.diff(sp.log(z5**3), bt) - 3 / bt) and rel(KB * 300 / (1.055e-25 * 9.0e26), 4.36e-23, 0.01)
      and rel(sqrt(KB * 300 / (1.055e-25 * 9.0e26)), 6.6e-12, 0.01) and abs(sqrt(KB * 300 / (1.055e-25 * 9.0e26)) / 0.26e-9 - 0.025) < 0.001)
okn = True
for n_ in (1, 2, 3, 4):
    In = quad(lambda x, b=1.0: exp(-b * abs(x) ** n_), -np.inf, np.inf)[0]
    Nn = quad(lambda x, b=1.0: abs(x) ** n_ * exp(-b * abs(x) ** n_), -np.inf, np.inf)[0]
    okn &= abs(Nn / In - 1 / n_) < 1e-8
check("5.2：⟨a|x|^n⟩ = k_BT/n（n = 1〜4、数値）、ax⁴ の振動子で 3k_BT/4", okn and abs(0.5 + 0.25 - 0.75) < 1e-12)
check("5.3：κ = 1.0×10⁻¹⁵ で ⟨θ²⟩ ≈ 4.1×10⁻⁶、√ ≈ 2.0×10⁻³ rad、1.0 m 先で 2θ → 約 4 mm",
      rel(KB * 300 / 1.0e-15, 4.14e-6, 0.002) and rel(sqrt(KB * 300 / 1.0e-15), 2.04e-3, 0.01) and abs(2 * 1.0 * sqrt(KB * 300 / 1.0e-15) - 4.1e-3) < 0.1e-3)

# ── 第6節 ────────────────────────────────────────────
check("6 ステップ1：6項で U = 3Nk_BT、c_V = 3R ≈ 24.9 J/(mol·K)", abs(6 * 0.5 - 3) < 1e-12 and abs(3 * R - 24.94) < 0.005)
cp61 = {"アルミニウム": (24.20, 2.91), "鉄": (25.10, 3.02), "銅": (24.44, 2.94), "銀": (25.35, 3.05), "鉛": (26.44, 3.18), "ケイ素": (20.00, 2.41), "ダイヤモンド": (6.11, 0.73)}
check("6 図6.1：c_P/R（298 K、Al 24.20、Fe 25.10、Cu 24.44、Ag 25.35、Pb 26.4、Si 20.00、C 6.11）", all(abs(v / R - r) < 0.006 for v, r in cp61.values()))
cpg = {"Ar": (20.786, 1.50), "H2": (28.836, 2.47), "N2": (29.124, 2.50), "O2": (29.376, 2.53), "Cl2": (33.949, 3.08), "CO2": (37.129, 3.47)}
check("6 図6.2：c_V/R = (c_P − R)/R（NIST-JANAF の c_P、298.15 K）", all(abs((v - R) / R - r) < 0.006 for v, r in cpg.values()))
check("6 図6.2：予言 3項 1.5、5項 2.5、7項 3.5、CO₂ は 5 + 8 = 13 項で 6.5", [f / 2 for f in (3, 5, 7, 13)] == [1.5, 2.5, 3.5, 6.5])
check("6 ステップ2：窒素 800 K で c_P = 31.433 → c_V/R ≈ 2.78", abs((31.433 - R) / R - 2.78) < 0.005)
check("6 例題：銅 1 kg は 15.7 mol、3R × 15.7 ≈ 392 J/K、実測 385 J/K（2% ほど）", abs(1000 / 63.55 - 15.7) < 0.05 and abs(3 * R * 1000 / 63.55 - 392) < 1.0 and abs(392 / 385 - 1) < 0.02)
check("6 ステップ3：オイケンの水素 273 K で 2.44R、35 K で 1.50R（4.84 と 2.98 cal/(mol·K)）", abs(4.84 * 4.184 / R - 2.44) < 0.01 and abs(2.98 * 4.184 / R - 1.50) < 0.01)
Cl = lambda x: x * x * exp(x) / (exp(x) - 1) ** 2
check("6 ステップ4・図6.3：C/k_B = x²eˣ/(eˣ − 1)²、k_BT = ε で 0.92、k_BT = 0.1ε で 0.005、高温で 1",
      abs(Cl(1.0) - 0.921) < 0.001 and abs(Cl(10.0) - 0.0045) < 0.0002 and abs(Cl(0.01) - 1) < 1e-4)
check("6.1：金 0.127、アルミニウム 0.924 J/(g·K)（実測 0.129、0.897）、0.235 → 106 g/mol",
      abs(3 * R / 197.0 - 0.127) < 0.0005 and abs(3 * R / 26.98 - 0.924) < 0.001 and abs(24.20 / 26.98 - 0.897) < 0.001 and abs(3 * R / 0.235 - 106) < 0.5)
check("6.2：c_V = (0.99×2.5 + 0.01×1.5)R ≈ 2.49R、c_P ≈ 3.49R、γ ≈ 1.40、単原子 5/3",
      abs(0.99 * 2.5 + 0.01 * 1.5 - 2.49) < 0.001 and abs(3.49 / 2.49 - 1.40) < 0.005 and abs(2.5 / 1.5 - 5 / 3) < 1e-12)
check("6.3：ε/k_B = 3390 K で 300 K は x = 11.3、C ≈ 1.6×10⁻³k_B；800 K は x ≈ 4.24、C ≈ 0.27k_B、c_V/R ≈ 2.77",
      abs(3390 / 300 - 11.3) < 0.01 and abs(Cl(3390 / 300) - 1.6e-3) < 0.05e-3 and abs(3390 / 800 - 4.24) < 0.005 and abs(Cl(3390 / 800) - 0.267) < 0.002
      and abs(2.5 + Cl(3390 / 800) - 2.77) < 0.005)

# ── 第7節 ────────────────────────────────────────────
vq, vx_, vy_, vz_ = sp.symbols("v v_x v_y v_z", positive=True)
aM = mq / (2 * kB_ * Tt)
fM1 = sp.sqrt(aM / sp.pi) * sp.exp(-aM * px**2)
check("7 定義：1成分の規格化 ∫√(a/π)e^(−av²) = 1、⟨v_x²⟩ = k_BT/m", zero(sp.integrate(fM1, (px, -sp.oo, sp.oo)) - 1) and zero(sp.integrate(px**2 * fM1, (px, -sp.oo, sp.oo)) - kB_ * Tt / mq))
Fv = 4 * sp.pi * vq**2 * (aM / sp.pi) ** sp.Rational(3, 2) * sp.exp(-aM * vq**2)
check("7 ステップ2：F(v) の積分は1", zero(sp.integrate(Fv, (vq, 0, sp.oo)) - 1))
vp_s = sp.solve(sp.diff(vq**2 * sp.exp(-aM * vq**2), vq), vq)
check("7 ステップ3：v_p = √(2k_BT/m)、⟨v⟩ = √(8k_BT/(πm))、⟨v²⟩ = 3k_BT/m",
      any(zero(r - sp.sqrt(2 * kB_ * Tt / mq)) for r in vp_s) and zero(sp.integrate(vq * Fv, (vq, 0, sp.oo)) - sp.sqrt(8 * kB_ * Tt / (sp.pi * mq)))
      and zero(sp.integrate(vq**2 * Fv, (vq, 0, sp.oo)) - 3 * kB_ * Tt / mq))
check("7 ステップ3：比 √2 : √(8/π) : √3 ≈ 1 : 1.13 : 1.22", abs(sqrt(8 / pi) / sqrt(2) - 1.128) < 0.001 and abs(sqrt(3) / sqrt(2) - 1.225) < 0.001)
mN2 = 28 * AMU
check("7 例題：窒素 300 K で k_BT/m ≈ 8.91×10⁴、v_p ≈ 422、⟨v⟩ ≈ 476、v_rms ≈ 517、音速 √(1.4k_BT/m) ≈ 353 m/s",
      rel(KB * 300 / mN2, 8.91e4, 0.003) and abs(sqrt(2 * KB * 300 / mN2) - 422) < 1 and abs(sqrt(8 * KB * 300 / (pi * mN2)) - 476) < 1
      and abs(sqrt(3 * KB * 300 / mN2) - 517) < 1 and abs(sqrt(1.4 * KB * 300 / mN2) - 353) < 1)
check("7 図7.1：F の最大値 ≈ 0.830/v_p（300 K で 1.97×10⁻³ s/m、1000 K で 1.08×10⁻³）",
      abs(4 / sqrt(pi) * exp(-1) - 0.830) < 0.001 and abs(0.830 / sqrt(2 * KB * 300 / mN2) * 1e3 - 1.97) < 0.01 and abs(0.830 / sqrt(2 * KB * 1000 / mN2) * 1e3 - 1.08) < 0.01)
check("7 ステップ4：P = 2m n ∫_{v_x>0} v_x² f = n m⟨v_x²⟩ = nk_BT", zero(2 * mq * sp.integrate(px**2 * fM1, (px, 0, sp.oo)) - kB_ * Tt))
Phi = sp.integrate(px * fM1, (px, 0, sp.oo))
check("7 ステップ5・7.2(1)：Φ/n = √(k_BT/(2πm)) = ⟨v⟩/4", zero(Phi - sp.sqrt(kB_ * Tt / (2 * sp.pi * mq))) and zero(Phi - sp.sqrt(8 * kB_ * Tt / (sp.pi * mq)) / 4))
check("7.1：∫v³e^(−av²) = 1/(2a²)；ヘリウム 300 K で ⟨v⟩ ≈ 1.26×10³、v_rms ≈ 1.37×10³ m/s、窒素の √7 倍",
      zero(sp.integrate(vq**3 * sp.exp(-aq * vq**2), (vq, 0, sp.oo)) - 1 / (2 * aq**2)) and abs(sqrt(8 * 4.14e-21 / (pi * 6.646e-27)) - 1260) < 5
      and abs(sqrt(3 * 4.14e-21 / 6.646e-27) - 1367) < 5 and abs(sqrt(7) - 2.65) < 0.01)
check("7.2(2)：√(352/349) ≈ 1.0043", abs(sqrt(352 / 349) - 1.0043) < 0.00005)
mNa = 23 * AMU
sv = sqrt(KB * 500 / mNa)
check("7.3：√(k_BT/m) ≈ 425 m/s、波長の標準偏差 ≈ 8.4×10⁻¹³ m、1.2×10⁻¹⁴ m の約 70 倍",
      abs(sv - 425) < 1 and rel(589e-9 * sv / 3.00e8, 8.35e-13, 0.01) and abs(589e-9 * sv / 3.00e8 / 1.2e-14 - 70) < 1.5)

# ── 第8節 ────────────────────────────────────────────
zq, ellq, Dq, vdq, bq, gq = sp.symbols("z ell D v_d b g", positive=True)
check("8 ステップ1：相対速度の平均は質量 m/2 の粒子の平均の速さで √2⟨v⟩",
      zero(sp.sqrt(8 * kB_ * Tt / (sp.pi * mq / 2)) - sp.sqrt(2) * sp.sqrt(8 * kB_ * Tt / (sp.pi * mq))))
nair = 1.013e5 / (KB * 300)
sig = pi * 0.37e-9**2
lair = 1 / (sqrt(2) * nair * sig)
vN2 = sqrt(8 * KB * 300 / (pi * mN2))
check("8 例題：n ≈ 2.45×10²⁵、σ ≈ 4.3×10⁻¹⁹、ℓ ≈ 6.7×10⁻⁸ m、ℓ/d ≈ 180、n^(−1/3) ≈ 3.4 nm で ℓ はその約 20 倍、ℓ/⟨v⟩ ≈ 1.4×10⁻¹⁰ s",
      rel(nair, 2.45e25, 0.003) and rel(sig, 4.3e-19, 0.01) and rel(lair, 6.7e-8, 0.01) and abs(lair / 0.37e-9 - 180) < 5
      and abs(nair ** (-1 / 3) * 1e9 - 3.4) < 0.05 and 18 < lair / nair ** (-1 / 3) < 21 and rel(lair / vN2, 1.4e-10, 0.02))
qf = sp.Function("q")
tay = (sp.series(qf(zq - ellq), ellq, 0, 3).removeO() - sp.series(qf(zq + ellq), ellq, 0, 3).removeO()) / 6
check("8 ステップ2：(1/6)(q(z−ℓ) − q(z+ℓ)) ≈ −(1/3)ℓ dq/dz（ℓ の1次まで）",
      zero(sp.simplify(tay.doit() + ellq * sp.diff(qf(zq), zq) / 3)))
etaA = mN2 * vN2 / (3 * sqrt(2) * sig)
check("8 式を読む：D ≈ ⟨v⟩ℓ/3 ≈ 1.1×10⁻⁵ m²/s、η ≈ m⟨v⟩/(3√2σ) ≈ 1.2×10⁻⁵ Pa·s（n によらない）",
      rel(vN2 * lair / 3, 1.1e-5, 0.04) and rel(etaA, 1.2e-5, 0.02) and rel(nair * mN2 * vN2 * lair / 3, etaA, 1e-9))
check("8 式を読む：ランダムウォークの a²/(2τ)（a = ℓ、τ = ℓ/⟨v⟩）は ⟨v⟩ℓ/2 で、⟨v⟩ℓ/3 と同じ程度",
      zero((ellq**2 / (2 * ellq / vq)) - vq * ellq / 2))
nz = sp.exp(-vdq * zq / Dq)
check("8 ステップ3：n ∝ exp(−v_d z/D) は −n v_d − D dn/dz = 0 をみたし、v_d/D = mg/(k_BT) と v_d = mg/b から D = k_BT/b",
      zero(-nz * vdq - Dq * sp.diff(nz, zq)) and zero(sp.solve(sp.Eq((mq * gq / bq) / Dq, mq * gq / (kB_ * Tt)), Dq)[0] - kB_ * Tt / bq))
Dex = KB * 293 / (6 * pi * 1.0e-3 * 0.50e-6)
check("8 例題：D ≈ 4.3×10⁻¹³ m²/s、√(2D·1 s) ≈ 0.93 μm", rel(Dex, 4.3e-13, 0.01) and abs(sqrt(2 * Dex) * 1e6 - 0.93) < 0.005)
l1 = KB * 300 / (sqrt(2) * sig * 1.0)
check("8.1：ℓ = k_BT/(√2σP)、1.0 Pa で 6.8 mm、1.0×10⁻⁶ Pa で 6.8 km",
      abs(l1 * 1e3 - 6.8) < 0.05 and abs(KB * 300 / (sqrt(2) * sig * 1e-6) / 1e3 - 6.8) < 0.05 and rel(4.14e-21 / (sqrt(2) * 4.30e-19), 6.8e-3, 0.005))
sAr = pi * 0.34e-9**2
vAr = sqrt(8 * KB * 300 / (pi * 6.634e-26))
etaAr = 6.634e-26 * vAr / (3 * sqrt(2) * sAr)
check("8.2：σ ≈ 3.63×10⁻¹⁹、⟨v⟩ ≈ 399 m/s、η ≈ 1.7×10⁻⁵ Pa·s（2.3×10⁻⁵ の約 75%）、温度4倍で2倍",
      rel(sAr, 3.63e-19, 0.003) and abs(vAr - 399) < 1 and rel(etaAr, 1.7e-5, 0.02) and abs(etaAr / 2.3e-5 - 0.75) < 0.01 and abs(sqrt(4) - 2) < 1e-12)
D3 = KB * 293 / (6 * pi * 1.0e-3 * 1.0e-6)
check("8.3：293 K の水で D ≈ 2.1×10⁻¹³ m²/s、⟨r²⟩ = 6Dt から t ≈ 79 s（丸めない D では 78 s）", rel(D3, 2.15e-13, 0.005) and abs(1.0e-10 / (6 * 2.1e-13) - 79) < 0.5 and abs(1.0e-10 / (6 * D3) - 78) < 0.5)

# ── 第9節 ────────────────────────────────────────────
muq, epq, e0q, xq_, yq_ = sp.symbols("mu epsilon epsilon_0 x y", real=True)
# 小さな模型：微視状態 (E_i, N_i) の一覧で、⟨N⟩ と分散の公式を確かめる
states = [(0.0, 0), (1.0, 1), (1.7, 1), (2.2, 2), (3.1, 2), (4.0, 3)]
def grand(b_, m_):
    w = [exp(-b_ * (E - m_ * N)) for E, N in states]
    Xi = sum(w)
    p = [x / Xi for x in w]
    nm = sum(pi_ * N for pi_, (E, N) in zip(p, states))
    n2 = sum(pi_ * N * N for pi_, (E, N) in zip(p, states))
    return Xi, nm, n2 - nm**2
b0, m0, hh = 0.8, 0.3, 1e-5
Xp, _, _ = grand(b0, m0 + hh); Xm, _, _ = grand(b0, m0 - hh); X0, n0, v0 = grand(b0, m0)
_, np_, _ = grand(b0, m0 + hh); _, nm_, _ = grand(b0, m0 - hh)
check("9 ステップ3（数値の模型）：⟨N⟩ = k_BT ∂lnΞ/∂μ、分散 = k_BT ∂⟨N⟩/∂μ",
      abs((log(Xp) - log(Xm)) / (2 * hh) / b0 - n0) < 1e-7 and abs((np_ - nm_) / (2 * hh) / b0 - v0) < 1e-6)
check("9 ステップ2：dS = dU/T + P dV/T − μ dN/T から ∂S/∂N = −μ/T（dU = TdS − PdV + μdN を解いた形）",
      zero(sp.solve(sp.Eq(sp.Symbol("dU"), Tt * sp.Symbol("dS") - sp.Symbol("P") * sp.Symbol("dV") + muq * sp.Symbol("dN")), sp.Symbol("dS"))[0]
           - (sp.Symbol("dU") / Tt + sp.Symbol("P") * sp.Symbol("dV") / Tt - muq * sp.Symbol("dN") / Tt)))
check("9 ステップ4：U − TS − μN = −PV（U = TS − PV + μN を使う）",
      zero((Tt * sp.Symbol("S") - sp.Symbol("P") * Vq + muq * Nq) - Tt * sp.Symbol("S") - muq * Nq + sp.Symbol("P") * Vq))
zz = sp.symbols("z_1", positive=True)
nn9 = sp.symbols("n", integer=True, nonnegative=True)
lam_ = sp.exp(bt * muq) * zz
XiI = sp.exp(lam_)
check("9 ステップ5：Σ (e^{βμ}z)^N/N! = exp(e^{βμ}z)、⟨N⟩ = e^{βμ}z、PV/(k_BT) = ln Ξ = ⟨N⟩、分散 = ⟨N⟩",
      zero(sp.summation(zz**nn9 / sp.factorial(nn9), (nn9, 0, sp.oo)) - sp.exp(zz))
      and zero(sp.diff(sp.log(XiI), muq) / bt - lam_) and zero(sp.log(XiI) - lam_) and zero(sp.diff(lam_, muq) / bt - lam_))
check("9 ステップ5：P(N) = (e^{βμ}z)^N/(N! Ξ) = ⟨N⟩^N e^{−⟨N⟩}/N!",
      zero(lam_**3 / (sp.factorial(3) * XiI) - lam_**3 * sp.exp(-lam_) / 6))
th = 1 / (sp.exp(-bt * (e0q + muq)) + 1)
xi_ = 1 + sp.exp(bt * (e0q + muq))
check("9 ステップ6：θ = (1/β) ∂ln ξ/∂μ = 1/(e^{−β(ε0+μ)} + 1)", zero(sp.simplify(sp.diff(sp.log(xi_), muq) / bt - th)))
Pq_, P0q = sp.symbols("P P_0", positive=True)
emu = Pq_ * hq**3 / (kB_ * Tt * (2 * sp.pi * mq * kB_ * Tt) ** sp.Rational(3, 2))
P0e = kB_ * Tt * (2 * sp.pi * mq * kB_ * Tt) ** sp.Rational(3, 2) / hq**3 * sp.exp(-e0q / (kB_ * Tt))
th_P = (emu * sp.exp(e0q / (kB_ * Tt))) / (1 + emu * sp.exp(e0q / (kB_ * Tt)))
check("9 ステップ6：e^{βμ} = P h³/(k_BT(2πmk_BT)^{3/2}) を入れると θ = P/(P + P_0)", zero(sp.simplify(th_P - Pq_ / (Pq_ + P0e))))
m28 = 4.65e-26
q1 = sqrt(2 * pi * m28 * 4.14e-21) / 6.626e-34
Pq0 = 4.14e-21 * q1**3
be = 0.50 * 1.602e-19 / 4.14e-21
P0n = Pq0 * exp(-be)
check("9 例題：(2πmk_BT)^{1/2}/h ≈ 5.25×10¹⁰ m⁻¹、k_BT×3乗 ≈ 6.0×10¹¹ Pa、ε0/(k_BT) ≈ 19.35、P_0 ≈ 2.4×10³ Pa、θ ≈ 0.29、0.98",
      rel(q1, 5.25e10, 0.002) and rel(Pq0, 6.0e11, 0.01) and abs(be - 19.35) < 0.01 and rel(P0n, 2.4e3, 0.02)
      and abs(1.0 / (1.0 + 2.4) - 0.29) < 0.005 and abs(1.013e5 / (1.013e5 + P0n) - 0.98) < 0.005 and rel(6.0e11 * exp(-19.35), 2.4e3, 0.02))
check("9 図9.3：P = P_0 で θ = 1/2、P ≪ P_0 で θ ≈ P/P_0", zero((Pq_ / (Pq_ + P0q)).subs(Pq_, P0q) - sp.Rational(1, 2)) and zero(sp.limit((Pq_ / (Pq_ + P0q)) / (Pq_ / P0q), Pq_, 0) - 1))
check("9 図9.2：ポアソン分布の山（平均 2 で P(1) = P(2) ≈ 0.271、平均 20 で最大 ≈ 0.089）",
      abs(2 * exp(-2) - 0.271) < 0.001 and abs(2 * exp(-2) - 2**2 * exp(-2) / 2) < 1e-12 and abs(exp(20 * log(20) - 20 - math.lgamma(21)) - 0.0888) < 0.0005)
xx = sp.symbols("x", positive=True)
check("9.1：(1) Ξ = 1 + 1/x、⟨N⟩ = 1/(x+1)；(2) Ξ = x/(x−1)、⟨N⟩ = 1/(x−1)",
      zero((1 / xx) / (1 + 1 / xx) - 1 / (xx + 1)) and zero(sp.summation(xx**(-Nq), (Nq, 0, sp.oo)).subs(xx, 3) - sp.Rational(3, 2))
      and zero(sp.simplify(sp.diff(-sp.log(1 - sp.exp(-bt * (epq - muq))), muq) / bt - 1 / (sp.exp(bt * (epq - muq)) - 1))))
check("9.1(3)：x = 2 で 0.33・1・0.50、x = 20 で 0.048・0.053・0.050",
      abs(1 / 3 - 0.33) < 0.005 and abs(1 / 21 - 0.048) < 0.0005 and abs(1 / 19 - 0.053) < 0.0005)
nA = 2.45e25
side = (1.0e4 / nA) ** (1 / 3)
Nb = nA * (3.0e-9) ** 3
check("9.2：(1) ⟨N⟩ = 1.0×10⁴、V ≈ 4.1×10⁻²² m³、1辺 ≈ 74 nm；(2) ⟨N⟩ ≈ 0.66、P(0) ≈ 0.52、P(1) ≈ 0.34、P(≥2) ≈ 0.14",
      rel(1.0e4 / nA, 4.1e-22, 0.01) and abs(side * 1e9 - 74) < 0.5 and abs(Nb - 0.66) < 0.005
      and abs(exp(-0.66) - 0.52) < 0.005 and abs(0.66 * exp(-0.66) - 0.34) < 0.005 and abs(1 - exp(-Nb) - Nb * exp(-Nb) - 0.14) < 0.005)
check("9.3(1)：k_BT ∂θ/∂μ = θ(1 − θ)", zero(sp.simplify(sp.diff(th, muq) / bt - th * (1 - th))))
rat = (400 / 300) ** 2.5 * exp(0.50 * 1.602e-19 / 1.381e-23 * (1 / 300 - 1 / 400))
check("9.3(2)：ε0/k_B ≈ 5.80×10³ K、比 ≈ 2.05 × e^{4.83} ≈ 2.6×10²、P_0 ≈ 6.2×10⁵ Pa、θ ≈ 1.6×10⁻³",
      abs(0.50 * 1.602e-19 / 1.381e-23 - 5800) < 5 and abs((4 / 3) ** 2.5 - 2.05) < 0.005 and rel(rat, 2.6e2, 0.02)
      and rel(2.4e3 * 2.6e2, 6.2e5, 0.01) and rel(1.0e3 / (1.0e3 + 6.2e5), 1.6e-3, 0.02))

# ── 入口テスト ──────────────────────────────────────────
check("入口1：λ = 2 で P(0) ≈ 0.135、P(1) = P(2) ≈ 0.271；D = 5.0×10⁻¹⁰ m²/s、t = 1.0×10³ s",
      abs(exp(-2) - 0.135) < 0.0005 and abs(2 * exp(-2) - 0.271) < 0.0005 and abs(4 * exp(-2) / 2 - 0.271) < 0.0005
      and abs((1.0e-6) ** 2 / (2 * 1.0e-3) - 5.0e-10) < 1e-15 and abs((1.0e-3) ** 2 / (2 * 5.0e-10) - 1.0e3) < 1e-6)
check("入口2：∫x² e^(−ax²) dx = √π/(2a^{3/2})、∫ e^(−r²) dV = π^{3/2}",
      zero(sp.integrate(px**2 * sp.exp(-aq * px**2), (px, -sp.oo, sp.oo)) - sp.sqrt(sp.pi) / (2 * aq ** sp.Rational(3, 2)))
      and zero(4 * sp.pi * sp.integrate(px**2 * sp.exp(-px**2), (px, 0, sp.oo)) - sp.pi ** sp.Rational(3, 2)))
check("入口3：c_P = (5/2)R ≈ 20.8 J/(mol·K)、γ = 5/3", abs(2.5 * R - 20.8) < 0.05 and abs((5 / 2) / (3 / 2) - 5 / 3) < 1e-12)
check("入口4：W = AE^{3N/2} から E = (3/2)Nk_BT；C(4,n) = 1, 4, 6, 4, 1（和 16）",
      zero(sp.solve(sp.Eq(1 / Tt, sp.diff(kB_ * (sp.log(sp.Symbol("A", positive=True)) + sp.Rational(3, 2) * Nq * sp.log(Eb)), Eb)), Eb)[0] - sp.Rational(3, 2) * Nq * kB_ * Tt)
      and [comb(4, k) for k in range(5)] == [1, 4, 6, 4, 1] and sum(comb(4, k) for k in range(5)) == 16)

# ── 到達テスト ──────────────────────────────────────────
z50 = 1 + 3 * exp(-2)
z100 = 1 + 3 * exp(-1)
E50 = 3 * exp(-2) / z50
check("到達1(2)：50 K で決まった1つ ≈ 0.096、エネルギー ε ≈ 0.29；100 K で 0.17、0.52",
      abs(exp(-2) / z50 - 0.096) < 0.0005 and abs(3 * exp(-2) / z50 - 0.289) < 0.001 and abs(exp(-1) / z100 - 0.175) < 0.001 and abs(3 * exp(-1) / z100 - 0.525) < 0.001)
zz1 = 1 + 3 * sp.exp(-bt * ee_)
check("到達1(3)：⟨E⟩ = 3εe^{−βε}/(1 + 3e^{−βε}) → 3ε/4（T → ∞）",
      zero(-sp.diff(sp.log(zz1), bt) - 3 * ee_ * sp.exp(-bt * ee_) / zz1) and zero(sp.limit(-sp.diff(sp.log(zz1), bt), bt, 0) - sp.Rational(3, 4) * ee_))
check("到達1(4)：F = −RT ln z ≈ −1.4×10² J、S = R(ln z + β⟨E⟩) ≈ 7.6 J/K（β⟨E⟩ = 0.578）",
      abs(-R * 50 * log(z50) + 141.7) < 0.5 and abs(R * (log(z50) + 2 * E50) - 7.64) < 0.01 and abs(2 * E50 - 0.578) < 0.001)
TT = sp.symbols("T_1", positive=True)
SS1 = sp.diff(R * TT * sp.log(1 + 3 * sp.exp(-100 / TT)), TT)
check("到達1(4)：S = −∂F/∂T を数で微分しても 7.6 J/K", abs(float(SS1.subs(TT, 50)) - 7.64) < 0.01)
Aq, mm2 = sp.symbols("A m", positive=True)
z2d = Aq * 2 * sp.pi * mm2 / (hq**2 * bt)
check("到達2(2)(3)：z = 2πmk_BTA/h²（2つのガウス積分）、Π = Nk_BT/A、⟨E⟩ = Nk_BT",
      zero(sp.integrate(sp.exp(-bt * px**2 / (2 * mm2)), (px, -sp.oo, sp.oo)) ** 2 * Aq / hq**2 - z2d)
      and zero(Nq / bt * sp.diff(sp.log(z2d), Aq) - Nq / (bt * Aq)) and zero(-Nq * sp.diff(sp.log(z2d), bt) - Nq / bt))
Fz = -Nq / bt * (sp.log(z2d / Nq) + 1)
check("到達2(4)：S = Nk_B[ln(z/N) + 2]、μ = −k_BT ln(z/N)",
      zero(sp.simplify((-sp.diff(Fz.subs(bt, 1 / (kB_ * Tt)), Tt)) - Nq * kB_ * (sp.log((z2d / Nq).subs(bt, 1 / (kB_ * Tt))) + 2)))
      and zero(sp.simplify(sp.diff(Fz, Nq) + sp.log(z2d / Nq) / bt)))
zN_Ar = 1.0e-18 * 2 * pi * 40 * AMU * KB * 90 / H**2
check("到達2(4)：アルゴン 90 K、1.0 nm² で z/N ≈ 1.2×10³", abs(zN_Ar / 1e3 - 1.18) < 0.02)
check("到達3(1)(2)：∂²lnZ/∂β² = ⟨E²⟩ − ⟨E⟩²（3準位の例で）、−∂⟨E⟩/∂β = k_BT²C_V",
      zero(sp.simplify(sp.diff(sp.log(1 + sp.exp(-bt) + sp.exp(-2 * bt)), bt, 2)
           - ((sp.exp(-bt) + 4 * sp.exp(-2 * bt)) / (1 + sp.exp(-bt) + sp.exp(-2 * bt)) - ((sp.exp(-bt) + 2 * sp.exp(-2 * bt)) / (1 + sp.exp(-bt) + sp.exp(-2 * bt))) ** 2)))
      and zero(sp.diff(1 / bt, bt) + 1 / bt**2))
check("到達3(3)：z = 2πk_BT/(hω)、⟨E⟩ = k_BT、3R ≈ 24.9 J/(mol·K)、24.3 より 2.6% 大きい",
      zero(sp.integrate(sp.exp(-bt * px**2 / (2 * mq)), (px, -sp.oo, sp.oo)) * sp.integrate(sp.exp(-bt * mq * sp.Symbol("omega", positive=True)**2 * xq**2 / 2), (xq, -sp.oo, sp.oo)) / hq
           - 2 * sp.pi / (bt * hq * sp.Symbol("omega", positive=True)))
      and abs(3 * R - 24.94) < 0.01 and abs((3 * R - 24.3) / 24.3 - 0.026) < 0.001)
NW = 1.0e-9 / 0.184 * NA
check("到達3(4)：N ≈ 3.3×10¹⁵、1/√(3N) ≈ 1.0×10⁻⁸", abs(NW / 1e15 - 3.27) < 0.01 and abs(1 / sqrt(3 * NW) - 1.0e-8) < 0.02e-8)
check("到達4(1)：⟨ax²/2⟩ = −d ln I/dβ = 1/(2β)", zero(-sp.diff(sp.log(sp.sqrt(2 * sp.pi / (bt * aq))), bt) - 1 / (2 * bt)))
def cvib(x):
    return x * x * exp(x) / (exp(x) - 1) ** 2
cs = [cvib(th / 400) for th in (2295, 5262, 5404)]
check("到達4(2)(3)：12項で 6R ≈ 49.9、振動なしで 3R ≈ 24.9；400 K の振動 0.107・3.4×10⁻⁴・2.5×10⁻⁴、c_V ≈ 3.11R ≈ 25.8",
      abs(6 * R - 49.9) < 0.05 and abs(cs[0] - 0.107) < 0.001 and abs(cs[1] - 3.4e-4) < 0.1e-4 and abs(cs[2] - 2.5e-4) < 0.1e-4
      and abs(3 + sum(cs) - 3.11) < 0.005 and abs((3 + sum(cs)) * R - 25.8) < 0.05)
check("到達4(2)：ν̃ = 1595、3657、3756 cm⁻¹ を hcν̃/k_B にすると 2295、5262、5404 K",
      all(abs(H * 2.998e10 * nu / KB - th) < 3 for nu, th in ((1595, 2295), (3657, 5262), (3756, 5404))))
check("到達4(4)：c_V = 34.26 − 8.31 = 25.95 J/(mol·K) = 3.12R、(3) と 0.5% ほどで合う",
      abs((34.26 - R) - 25.95) < 0.01 and abs((34.26 - R) / R - 3.12) < 0.005 and abs((34.26 - R) / ((3 + sum(cs)) * R) - 1) < 0.006)
F2 = (mq * vq / (kB_ * Tt)) * sp.exp(-mq * vq**2 / (2 * kB_ * Tt))
check("到達5(1)(2)：F(v) = (mv/k_BT)e^{−mv²/(2k_BT)} は規格化、v_p = √(k_BT/m)、⟨v⟩ = √(πk_BT/(2m))、v_rms = √(2k_BT/m)",
      zero(sp.integrate(F2, (vq, 0, sp.oo)) - 1) and zero(sp.integrate(vq * F2, (vq, 0, sp.oo)) - sp.sqrt(sp.pi * kB_ * Tt / (2 * mq)))
      and zero(sp.integrate(vq**2 * F2, (vq, 0, sp.oo)) - 2 * kB_ * Tt / mq) and any(zero(r - sp.sqrt(kB_ * Tt / mq)) for r in sp.solve(sp.diff(vq * sp.exp(-mq * vq**2 / (2 * kB_ * Tt)), vq), vq))
      and abs(sqrt(pi / 2) - 1.25) < 0.005 and abs(sqrt(2) - 1.41) < 0.005)
check("到達5(3)：時定数 4V/(⟨v⟩A) ≈ 8.4×10⁴ s（約 23 時間）", rel(4 * 1.0e-3 / (476 * 1.0e-10), 8.4e4, 0.01) and abs(8.4e4 / 3600 - 23.3) < 0.1)
nHe = 1.0e5 / (KB * 300)
sHe = pi * (0.22e-9) ** 2
lHe = 1 / (sqrt(2) * nHe * sHe)
vHe = sqrt(8 * KB * 300 / (pi * 6.646e-27))
check("到達6(1)：n ≈ 2.41×10²⁵、σ ≈ 1.52×10⁻¹⁹、ℓ ≈ 1.9×10⁻⁷ m、⟨v⟩ ≈ 1.26×10³、⟨v⟩/ℓ ≈ 6.5×10⁹ /s",
      rel(nHe, 2.41e25, 0.003) and rel(sHe, 1.52e-19, 0.003) and rel(lHe, 1.93e-7, 0.01) and abs(vHe - 1260) < 3 and rel(vHe / lHe, 6.5e9, 0.02))
etaHe = 6.646e-27 * vHe / (3 * sqrt(2) * sHe)
check("到達6(2)：η ≈ 1.3×10⁻⁵ Pa·s（2.0×10⁻⁵ の約 65%）", rel(etaHe, 1.3e-5, 0.01) and abs(etaHe / 2.0e-5 - 0.65) < 0.01)
check("到達6(3)：ℓ = 1.0 cm になる圧力 ≈ 1.9 Pa", abs(4.14e-21 / (sqrt(2) * 1.52e-19 * 1.0e-2) - 1.93) < 0.01)
mprime = 4 / 3 * pi * (2.0e-7) ** 3 * 2.0e2
z0b = KB * 293 / (mprime * 9.8)
check("到達7(1)：m' ≈ 6.70×10⁻¹⁸ kg、z_0 ≈ 6.2×10⁻⁵ m、半分になる差 ≈ 43 μm",
      rel(mprime, 6.70e-18, 0.002) and rel(z0b, 6.2e-5, 0.01) and abs(z0b * log(2) * 1e6 - 43) < 0.5)
bball = 6 * pi * 1.0e-3 * 2.0e-7
Db = KB * 293 / bball
check("到達7(3)：b ≈ 3.77×10⁻⁹ N·s/m、D ≈ 1.07×10⁻¹² m²/s、√(2D·60 s) ≈ 11 μm",
      rel(bball, 3.77e-9, 0.001) and rel(Db, 1.07e-12, 0.005) and abs(sqrt(2 * Db * 60) * 1e6 - 11.3) < 0.1 and rel(4.05e-21 / 3.77e-9, 1.07e-12, 0.005))
Dm = 1.3e-10 / 120
kBm = 3.77e-9 * 1.08e-12 / 293
check("到達7(4)：D ≈ 1.08×10⁻¹² m²/s、k_B ≈ 1.4×10⁻²³ J/K、N_A = R/k_B ≈ 6.0×10²³",
      rel(Dm, 1.08e-12, 0.005) and rel(kBm, 1.39e-23, 0.005) and abs(R / kBm / 1e23 - 5.98) < 0.03)
zin, ztr = sp.symbols("z_in z_tr", positive=True)
XiR = sp.exp(sp.exp(bt * muq) * ztr * zin)
NR = sp.diff(sp.log(XiR), muq) / bt
check("到達8(2)：⟨N⟩ = e^{βμ}z_並z_内、分散 = ⟨N⟩、PV/k_BT = ln Ξ = ⟨N⟩、μ = −k_BT ln(z_並/⟨N⟩) − k_BT ln z_内",
      zero(NR - sp.exp(bt * muq) * ztr * zin) and zero(sp.diff(NR, muq) / bt - NR) and zero(sp.log(XiR) - NR)
      and zero(sp.simplify(sp.expand_log(-sp.log(ztr / NR) / bt - sp.log(zin) / bt, force=True) - muq)))
check("到達8(3)：θ = 1/6 ≈ 0.17、θ = 0.90 で P = 9P_0 = 45 kPa、分散 900、σ_N/⟨N⟩ ≈ 3.3×10⁻³",
      abs(1 / 6 - 0.167) < 0.001 and abs(0.9 / 0.1 * 5.0 - 45) < 1e-9 and abs(1.0e4 * 0.9 * 0.1 - 900) < 1e-9 and abs(30 / 9.0e3 - 3.3e-3) < 0.05e-3)
Nc = 2.45e25 * (5.0e-9) ** 3
check("到達8(4)：⟨N⟩ ≈ 3.06、P(3) ≈ 0.22、P(0) ≈ 0.047",
      abs(Nc - 3.06) < 0.005 and abs(Nc**3 * exp(-Nc) / 6 - 0.224) < 0.002 and abs(exp(-Nc) - 0.047) < 0.0005)

print("すべて OK" if ok_all else "NG があります")
