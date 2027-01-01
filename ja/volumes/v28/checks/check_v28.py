#!/usr/bin/env python3
"""第28巻「放射」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v28/checks/check_v28.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math

import numpy as np
import sympy as sp
from scipy.integrate import quad

x, y, z = sp.symbols("x y z", real=True)
t = sp.symbols("t", real=True)
r, th, ph, s, c, w = sp.symbols("r theta phi s c omega", positive=True)
eps0, mu0, q, I0, p0, m0, d = sp.symbols("epsilon_0 mu_0 q I_0 p_0 m_0 d", positive=True)
ok_all = True
C_LIGHT = 2.998e8
EPS0 = 8.854e-12
MU0 = 4e-7 * math.pi
E_CH = 1.602e-19
M_E = 9.109e-31


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(val, ref, tol):
    return abs(val - ref) <= tol * abs(ref)


def near(val, ref, tol):
    return abs(val - ref) <= tol


def zero(expr):
    return sp.simplify(expr) == 0


def grad_sph(f):
    return (sp.diff(f, r), sp.diff(f, th) / r, sp.diff(f, ph) / (r * sp.sin(th)))


def div_sph(Ar, At, Ap):
    return sp.diff(r**2 * Ar, r) / r**2 + sp.diff(sp.sin(th) * At, th) / (r * sp.sin(th)) + sp.diff(Ap, ph) / (r * sp.sin(th))


def curl_sph(Ar, At, Ap):
    cr = (sp.diff(sp.sin(th) * Ap, th) - sp.diff(At, ph)) / (r * sp.sin(th))
    ct = (sp.diff(Ar, ph) / sp.sin(th) - sp.diff(r * Ap, r)) / r
    cp = (sp.diff(r * At, r) - sp.diff(Ar, th)) / r
    return (cr, ct, cp)


# ── 第1節 ─────────────────────────────────────────────
pf = sp.Function("p")
tr = t - r / c
# 点の双極子の遅延ポテンシャル（第2節でも使う）
phi_d = sp.cos(th) / (4 * sp.pi * eps0) * (pf(tr) / r**2 + sp.diff(pf(tr), t) / (r * c))
Az = mu0 / (4 * sp.pi) * sp.diff(pf(tr), t) / r
A_r, A_t = Az * sp.cos(th), -Az * sp.sin(th)
check("1 ステップ3：振動する双極子の遅延ポテンシャルはローレンツゲージの条件を満たす（例）", zero((div_sph(A_r, A_t, 0) + mu0 * eps0 * sp.diff(phi_d, t)).subs(mu0, 1 / (eps0 * c**2))))
Vu, Mu, Cu = sp.symbols("V_u m_u C_u", positive=True)
check("1 式を読む：単位 (1/ε0)·(C/m³)·m² = V（ε0 の単位 F/m = C/(V·m)）", zero((1 / (Cu / (Vu * Mu))) * Cu / Mu**3 * Mu**2 - Vu))
q0s, taus, rs1, ts1 = sp.symbols("q_0 tau_s r_s t_s", positive=True)
phi13 = q0s * (ts1 - rs1 / c) / (4 * sp.pi * eps0 * taus * rs1)
check("1.3(1)：q = q0 t/τ の点電荷で、r < ct では div A + μ0ε0 ∂φ/∂t = μ0q0/(4πτr) ≠ 0",
      zero(0 + mu0 * eps0 * sp.diff(phi13, ts1) - mu0 * q0s / (4 * sp.pi * taus * rs1)))
lam50 = C_LIGHT / 50
check("1 ステップ4：50 Hz の波長 6.0×10⁶ m、1 GHz で約 0.3 m", rel(lam50, 6.0e6, 0.01) and near(C_LIGHT / 1e9, 0.3, 0.01))
zz, z0 = sp.symbols("z z_0", positive=True)
Awire = mu0 * I0 / (4 * sp.pi) * 2 * sp.integrate(1 / sp.sqrt(s**2 + zz**2), (zz, 0, z0))
check("1 例題：∫_{−z0}^{z0} dz/√(s²+z²) から A_z = (μ0I0/2π) ln((z0 + √(s²+z0²))/s)", zero(sp.simplify(Awire - mu0 * I0 / (2 * sp.pi) * sp.log((z0 + sp.sqrt(s**2 + z0**2)) / s)).rewrite(sp.log)) or near(float((Awire - mu0 * I0 / (2 * sp.pi) * sp.log((z0 + sp.sqrt(s**2 + z0**2)) / s)).subs({mu0: 1, I0: 1, s: 0.7, z0: 1.9})), 0, 1e-12))
tt = sp.symbols("t", positive=True)
Awt = mu0 * I0 / (2 * sp.pi) * sp.log((sp.sqrt(c**2 * tt**2 - s**2) + c * tt) / s)
wv = sp.sqrt(c**2 * tt**2 - s**2)
check("1.2(1)：E_z = −∂A_z/∂t = −μ0I0c/(2π√(c²t² − s²))", zero(sp.simplify(-sp.diff(Awt, tt) + mu0 * I0 * c / (2 * sp.pi * wv))))
check("1.2(2)：B_φ = −∂A_z/∂s = (μ0I0/(2πs)) ct/√(c²t² − s²)", zero(sp.simplify(-sp.diff(Awt, s) - mu0 * I0 / (2 * sp.pi * s) * c * tt / wv)))
check("1.2(3)：t → ∞ で E_z → 0、B_φ → μ0I0/(2πs)", zero(sp.limit(mu0 * I0 * c / (2 * sp.pi * wv), tt, sp.oo)) and zero(sp.limit(mu0 * I0 / (2 * sp.pi * s) * c * tt / wv, tt, sp.oo) - mu0 * I0 / (2 * sp.pi * s)))
check("1.1：月まで 1.28 s、0.3 m の遅れ 1×10⁻⁹ s、2.45 GHz の周期 4.1×10⁻¹⁰ s", near(3.84e8 / 3.00e8, 1.28, 0.005) and near(0.3 / 3.0e8, 1e-9, 1e-12) and near(1 / 2.45e9, 4.1e-10, 0.05e-10))

# ── 第2節 ─────────────────────────────────────────────
qf = sp.Function("q")
rp, rm = sp.symbols("r_p r_m", positive=True)
fr = lambda rv: qf(t - rv / c) / rv
dphi = sp.diff(fr(r), r)
check("2 ステップ2：∂f/∂r = −q̇(t_r)/(rc) − q(t_r)/r²", zero(dphi - (-sp.diff(qf(t - r / c), t) / (r * c) - qf(t - r / c) / r**2)))
# 2つの点電荷の正確なポテンシャルと、近似式の比較（数値、d ≪ r、d ≪ λ）
def phi_exact(rv, tv, thv, dv=1e-3, om=1.0, cv=1.0):
    rpl = math.sqrt(rv**2 + (dv / 2) ** 2 - rv * dv * math.cos(thv))
    rmi = math.sqrt(rv**2 + (dv / 2) ** 2 + rv * dv * math.cos(thv))
    return math.cos(om * (tv - rpl / cv)) / rpl - math.cos(om * (tv - rmi / cv)) / rmi
def phi_approx(rv, tv, thv, dv=1e-3, om=1.0, cv=1.0):
    trv = tv - rv / cv
    return dv * math.cos(thv) * (math.cos(om * trv) / rv**2 - om * math.sin(om * trv) / (rv * cv))
check("2 ステップ2：±q の正確な和と近似式が一致（d = 10⁻³、r = 0.5〜20、相対差 10⁻³ 以下）", all(rel(phi_exact(rv, 0.3, 0.7), phi_approx(rv, 0.3, 0.7), 1e-3) for rv in (0.5, 2.0, 20.0)))
ptil, kk = sp.symbols("ptilde k", positive=True)
phi_c = ptil * sp.cos(th) / (4 * sp.pi * eps0 * r**2) * (1 - sp.I * kk * r) * sp.exp(sp.I * (kk * r - w * t))
pe = ptil * sp.exp(-sp.I * w * t)
phi_from = sp.cos(th) / (4 * sp.pi * eps0) * (pe.subs(t, t - r / c) / r**2 + sp.diff(pe, t).subs(t, t - r / c) / (r * c))
check("2 ステップ4：複素表示の φ と A", zero(sp.simplify((phi_c - phi_from).subs(kk, w / c))) and zero(sp.simplify(mu0 / (4 * sp.pi * r) * sp.diff(pe, t).subs(t, t - r / c) - (-sp.I * w * mu0 * ptil / (4 * sp.pi * r)) * sp.exp(sp.I * (kk * r - w * t))).subs(kk, w / c)))
check("2 例題：80 MHz で λ ≈ 3.8 m、10 cm で kr ≈ 0.17、1 km で ≈ 1.7×10³", near(3.0e8 / 8.0e7, 3.75, 0.05) and near(2 * math.pi * 0.10 / 3.75, 0.17, 0.005) and rel(2 * math.pi * 1000 / 3.75, 1.7e3, 0.02))
check("2.2：div A = cosθ ∂A_z/∂r（A_z が r だけ）", zero(sp.diff(sp.Function("A")(sp.sqrt(x**2 + y**2 + z**2)), z) - z / sp.sqrt(x**2 + y**2 + z**2) * sp.Subs(sp.Derivative(sp.Function("A")(s), s), s, sp.sqrt(x**2 + y**2 + z**2)).doit()))
check("2.3：λ = 30 m、p0 = I0 d/ω ≈ 1.6×10⁻⁸ C·m", near(3.0e8 / 1.0e7, 30, 1e-9) and near(2.0 * 0.50 / (2 * math.pi * 1.0e7), 1.6e-8, 0.05e-8))

# ── 第3節 ─────────────────────────────────────────────
# 点の双極子の正確な場を、遅延ポテンシャルから計算し、遠くで 1/r の部分を取り出す
er = (sp.sin(th) * sp.cos(ph), sp.sin(th) * sp.sin(ph), sp.cos(th))
gphi = grad_sph(phi_d)
dA = (sp.diff(A_r, t), sp.diff(A_t, t), 0)
E_exact = tuple(-gphi[i] - dA[i] for i in range(3))
B_exact = curl_sph(A_r, A_t, 0)
pdd = sp.diff(pf(tr), t, 2)
Om = sp.symbols("Omega", positive=True)
pc = sp.cos(Om * (t - r / c))
phi_c2 = sp.cos(th) / (4 * sp.pi * eps0) * (pc / r**2 + sp.diff(pc, t) / (r * c))
Az_c2 = mu0 / (4 * sp.pi) * sp.diff(pc, t) / r
Ar_c2, At_c2 = Az_c2 * sp.cos(th), -Az_c2 * sp.sin(th)
g2 = grad_sph(phi_c2)
E_c2 = (-g2[0] - sp.diff(Ar_c2, t), -g2[1] - sp.diff(At_c2, t))
B_c2 = curl_sph(Ar_c2, At_c2, 0)
def num(expr, rv, thv, tv=0.37):
    return float(expr.subs({mu0: 1, eps0: 1, c: 1, Om: 1, r: rv, th: thv, t: tv}))
rv, thv = 4000.0, 1.1
Er_v, Et_v, Bp_v = num(E_c2[0], rv, thv), num(E_c2[1], rv, thv), num(B_c2[2], rv, thv)
pdd_v = -math.cos(0.37 - rv)
check("3 定義：r = 4000/k で E_θ ≈ μ0p̈ sinθ/(4πr)、E_r ≈ 0、B_φ ≈ E_θ/c（相対差 10⁻³）", rel(Et_v, pdd_v * math.sin(thv) / (4 * math.pi * rv), 1e-3) and abs(Er_v) < 1e-3 * abs(Et_v) and rel(Bp_v, Et_v, 1e-3))
check("3 深追い注意：近くの領域（r = 0.01/k）では E は静的な双極子の場に近い", rel(num(E_c2[0], 0.01, 0.4), 2 * math.cos(0.4) * math.cos(0.37) / (4 * math.pi * 0.01**3), 1e-3))
pvec = sp.Matrix([0, 0, 1])
rhat = sp.Matrix([sp.sin(th) * sp.cos(ph), sp.sin(th) * sp.sin(ph), sp.cos(th)])
etheta = sp.Matrix([sp.cos(th) * sp.cos(ph), sp.cos(th) * sp.sin(ph), -sp.sin(th)])
check("3 ステップ4：r̂(r̂·p̈) − p̈ = p̈ sinθ e_θ（p̈ が z の向き）", zero((rhat * (rhat.dot(pvec)) - pvec - sp.sin(th) * etheta).norm()))
check("3 例題：E0 = μ0ω²p0/(4πr) ≈ 6.3×10⁻³ V/m（1 km）", near(1.0e-7 * (2 * math.pi * 1e7) ** 2 * 1.6e-8 / 1.0e3, 6.3e-3, 0.05e-3))
pf3 = sp.Function("p")
Az3 = mu0 / (4 * sp.pi) * sp.diff(pf3(t - r / c), t) / r
Bphi3 = -sp.sin(th) * sp.diff(Az3, r) * 1  # (∇A_z × e_z)_φ = −sinθ ∂A_z/∂r（A_z が r と t だけによる）
Bphi3_text = mu0 * sp.sin(th) / (4 * sp.pi) * (sp.diff(pf3(t - r / c), t) / r**2 + sp.diff(pf3(t - r / c), t, 2) / (r * c))
check("3.3：1/r² の項も残すと B_φ = (μ0 sinθ/4π)(ṗ/r² + p̈/(rc))", zero(sp.simplify(Bphi3 - Bphi3_text)))
check("3.3：p = p0 cos ωt で、2つの項の振れ幅の比 (p̈/(rc))/(ṗ/r²) = ωr/c = kr", zero((w**2 * p0 / (r * c)) / (w * p0 / r**2) - w * r / c))
pr = sp.Matrix([sp.cos(w * t), sp.sin(w * t), 0])
prdd = sp.diff(pr, t, 2)
ez, ex = sp.Matrix([0, 0, 1]), sp.Matrix([1, 0, 0])
Ez_ = ez * ez.dot(prdd) - prdd
Ex_ = ex * ex.dot(prdd) - prdd
check("3.2：z 軸の上は大きさ一定で回る（円偏光）、x 軸の上は y の向きだけ（直線偏光）", zero(Ez_.dot(Ez_) - w**4) and zero(Ex_[0]) and zero(Ex_[2]) and zero(Ex_[1] - w**2 * sp.sin(w * t)))

# ── 第4節 ─────────────────────────────────────────────
pdd_s = sp.symbols("pddot", real=True)
Eth = mu0 * pdd_s * sp.sin(th) / (4 * sp.pi * r)
Bph = Eth / c
S_r = Eth * Bph / mu0
check("4 ステップ1：S = μ0p̈² sin²θ/(16π²cr²)", zero(S_r - mu0 * pdd_s**2 * sp.sin(th) ** 2 / (16 * sp.pi**2 * c * r**2)))
check("4 ステップ3：∫sin²θ dΩ = 8π/3、P = μ0p̈²/(6πc)", zero(sp.integrate(sp.integrate(sp.sin(th) ** 3, (th, 0, sp.pi)), (ph, 0, 2 * sp.pi)) - 8 * sp.pi / 3) and zero(sp.integrate(sp.integrate(S_r * r**2 * sp.sin(th), (th, 0, sp.pi)), (ph, 0, 2 * sp.pi)) - mu0 * pdd_s**2 / (6 * sp.pi * c)))
check("4 定義：⟨P⟩ = μ0p0²ω⁴/(12πc)（⟨cos²⟩ = 1/2）", zero(sp.integrate(sp.cos(w * t) ** 2, (t, 0, 2 * sp.pi / w)) * w / (2 * sp.pi) - sp.Rational(1, 2)))
check("4 例題：⟨P⟩ = μ0I0²d²ω²/(12πc) ≈ 0.44 W", near(MU0 * 2.0**2 * 0.50**2 * (2 * math.pi * 1e7) ** 2 / (12 * math.pi * 3.0e8), 0.44, 0.005))
check("4.1：60° < θ < 120° の割合 11/16", zero(sp.integrate(sp.sin(th) ** 3, (th, sp.pi / 3, 2 * sp.pi / 3)) / sp.Rational(4, 3) - sp.Rational(11, 16)))
I42 = 3 * 1.0e3 / (8 * math.pi * (1.0e4) ** 2)
check("4.2：dP/dΩ = (3P/8π)sin²θ、10 km で 1.2×10⁻⁶ W/m²、E0 ≈ 3.0×10⁻² V/m", zero(sp.Rational(6, 16) / sp.pi - 3 / (8 * sp.pi)) and near(I42, 1.2e-6, 0.05e-6) and near(math.sqrt(2 * I42 / (3.0e8 * 8.85e-12)), 3.0e-2, 0.05e-2))
pt_ = sp.symbols("ptilde", positive=True)
kk4 = sp.symbols("k", positive=True)
Et_c = -mu0 * w**2 * pt_ * sp.sin(th) / (4 * sp.pi * r) * sp.exp(sp.I * kk4 * r)
Bp_c = Et_c / c
Savg = sp.re(sp.simplify(Et_c * sp.conjugate(Bp_c))) / (2 * mu0)
check("4.3：⟨S⟩ = μ0ω⁴|p̃|² sin²θ/(32π²cr²)", zero(sp.simplify(Savg - mu0 * w**4 * pt_**2 * sp.sin(th) ** 2 / (32 * sp.pi**2 * c * r**2))))

# ── 第5節 ─────────────────────────────────────────────
# ステップ2・3：遠くの領域で B = μ0/(4πrc) p̈×r̂、E = −c r̂×B = μ0/(4πr)(r̂(r̂·p̈) − p̈) を、具体的な p(t) で数値に確かめる
X, Y, Z, T = sp.symbols("X Y Z T", real=True)
Om = 1.0
cc = 1.0
mu_num = 1.0
RR = sp.sqrt(X**2 + Y**2 + Z**2)
tr_ = T - RR / cc
pvec = sp.Matrix([sp.cos(Om * tr_), 0.7 * sp.sin(Om * tr_), 0.4 * sp.cos(2 * Om * tr_)])
pdot = pvec.applyfunc(lambda f: sp.diff(f, T))
A_ = mu_num / (4 * sp.pi * RR) * pdot


def curl(F):
    return sp.Matrix([sp.diff(F[2], Y) - sp.diff(F[1], Z), sp.diff(F[0], Z) - sp.diff(F[2], X), sp.diff(F[1], X) - sp.diff(F[0], Y)])


B_exact = curl(A_)
pdd = pvec.applyfunc(lambda f: sp.diff(f, T, 2))
nhat = sp.Matrix([X, Y, Z]) / RR
B_far = mu_num / (4 * sp.pi * RR * cc) * pdd.cross(nhat)
E_far = -cc * nhat.cross(B_far)
E_vec = mu_num / (4 * sp.pi * RR) * (nhat * (nhat.dot(pdd)) - pdd)
pt5 = {X: 3.0e5, Y: -4.0e5, Z: 6.0e5, T: 1.234e6}
Rv = float(RR.subs(pt5))
errB = max(abs(float((B_exact[i] - B_far[i]).subs(pt5))) for i in range(3)) * Rv
scaleB = max(abs(float(B_far[i].subs(pt5))) for i in range(3)) * Rv
check("5 ステップ2：rot A の 1/r の部分が μ0/(4πrc) p̈×r̂（残りは 1/r² 程度）", errB < 1e-4 * scaleB + 1e-12)
check("5 ステップ3：−c r̂×B = μ0/(4πr)(r̂(r̂·p̈) − p̈)（ベクトル三重積）", all(abs(float(sp.simplify(E_far[i] - E_vec[i]).subs(pt5))) < 1e-15 for i in range(3)))
rotB = curl(B_far)
dEdt = E_far.applyfunc(lambda f: sp.diff(f, T))
errE = max(abs(float((dEdt[i] - cc**2 * rotB[i]).subs(pt5))) for i in range(3)) * Rv
scaleE = max(abs(float(dEdt[i].subs(pt5))) for i in range(3)) * Rv
check("5 ステップ3：∂E/∂t = c² rot B が遠くの領域で成り立つ", errE < 1e-4 * scaleE)
a5 = sp.symbols("a", positive=True)
check("5 定義：μ0q²a²/(6πc) = q²a²/(6πε0c³)", zero((1 / (eps0 * c**2)) * q**2 * a5**2 / (6 * sp.pi * c) - q**2 * a5**2 / (6 * sp.pi * eps0 * c**3)))
x0_ = sp.symbols("x_0", positive=True)
Pavg_osc = q**2 * (w**2 * x0_) ** 2 / (6 * sp.pi * eps0 * c**3) * sp.Rational(1, 2)
check("5 式を読む：振動する電荷の ⟨P⟩ = q²ω⁴x0²/(12πε0c³) = μ0p0²ω⁴/(12πc)（p0 = qx0）", zero(Pavg_osc - (1 / (eps0 * c**2)) * (q * x0_) ** 2 * w**4 / (12 * sp.pi * c)))
# 例題：古典的な水素原子
e_, m_, rr_ = sp.symbols("e m r", positive=True)
E_orb = -e_**2 / (8 * sp.pi * eps0 * rr_)
a_orb = e_**2 / (4 * sp.pi * eps0 * m_ * rr_**2)
v_orb = sp.sqrt(e_**2 / (4 * sp.pi * eps0 * m_ * rr_))
check("5 例題：E = −e²/(8πε0r)（運動 + ポテンシャル）、a = v²/r", zero(m_ * v_orb**2 / 2 - e_**2 / (4 * sp.pi * eps0 * rr_) - E_orb) and zero(v_orb**2 / rr_ - a_orb))
re_ = e_**2 / (4 * sp.pi * eps0 * m_ * c**2)
P_orb = e_**2 * a_orb**2 / (6 * sp.pi * eps0 * c**3)
drdt = -P_orb / sp.diff(E_orb, rr_)
check("5 例題：dr/dt = −(4/3) r_e² c/r²", zero(drdt + sp.Rational(4, 3) * re_**2 * c / rr_**2))
a0_, t0_, tt = sp.symbols("a_0 t_0 tt", positive=True)
r_sol = a0_ * (1 - tt / t0_) ** sp.Rational(1, 3)
t0_val = a0_**3 / (4 * re_**2 * c)
check("5 例題：r = a0(1 − t/t0)^(1/3) が dr/dt = −(4/3)r_e²c/r² を満たす（t0 = a0³/(4r_e²c)）", zero((sp.diff(r_sol, tt) + sp.Rational(4, 3) * re_**2 * c / r_sol**2).subs(t0_, t0_val)))
A0 = 5.3e-11
a_num = E_CH**2 / (4 * math.pi * EPS0 * M_E * A0**2)
P_num = E_CH**2 * a_num**2 / (6 * math.pi * EPS0 * C_LIGHT**3)
E_num = E_CH**2 / (8 * math.pi * EPS0 * A0)
v_num = math.sqrt(E_CH**2 / (4 * math.pi * EPS0 * M_E * A0))
T_num = 2 * math.pi * A0 / v_num
re_num = E_CH**2 / (4 * math.pi * EPS0 * M_E * C_LIGHT**2)
check("5 例題：a ≈ 9.0×10²² m/s²、P ≈ 4.6×10⁻⁸ W、|E| ≈ 2.2×10⁻¹⁸ J、|E|/P ≈ 5×10⁻¹¹ s", rel(a_num, 9.0e22, 0.01) and rel(P_num, 4.6e-8, 0.01) and rel(E_num, 2.2e-18, 0.02) and rel(E_num / P_num, 5e-11, 0.1))
check("5 例題：1周で失うエネルギーは |E| の 10⁻⁵ 倍より小さい（v/c ≈ 0.007）", P_num * T_num / E_num < 1e-5 and v_num / C_LIGHT < 0.01)
check("5 例題：r_e ≈ 2.82×10⁻¹⁵ m、t0 = a0³/(4r_e²c) ≈ 1.6×10⁻¹¹ s", rel(re_num, 2.82e-15, 0.002) and rel(A0**3 / (4 * re_num**2 * C_LIGHT), 1.6e-11, 0.03) and rel(A0**3 / (4 * 2.82e-15**2 * 3.0e8), 1.56e-11, 0.01))
# 確認問題5.1：z 軸上の電場
qq = sp.symbols("qq", positive=True)
avec = sp.Matrix([-a5, 0, 0])
nz = sp.Matrix([0, 0, 1])
E51 = mu0 * qq / (4 * sp.pi * r) * (nz * nz.dot(avec) - avec)
check("5.1：z 軸上の E = μ0qa/(4πr) e_x（加速度と逆向き）", zero(E51[0] - mu0 * qq * a5 / (4 * sp.pi * r)) and E51[1] == 0 and E51[2] == 0)
# 確認問題5.2：サイクロトロン運動の放射
Bm, Kk, vv = sp.symbols("B K v", positive=True)
wc = e_ * Bm / m_
P52 = e_**2 * (wc * vv) ** 2 / (6 * sp.pi * eps0 * c**3)
tau52 = Kk / P52.subs(vv, sp.sqrt(2 * Kk / m_))
check("5.2：τ = 3πε0m³c³/(e⁴B²)", zero(tau52 - 3 * sp.pi * eps0 * m_**3 * c**3 / (e_**4 * Bm**2)))
tau_num = 3 * math.pi * 8.85e-12 * (9.11e-31) ** 3 * (3.00e8) ** 3 / ((1.60e-19) ** 4 * 1.0**2)
check("5.2：B = 1.0 T で τ ≈ 2.6 s、陽子は 1836³ ≈ 6.2×10⁹ 倍で 1.6×10¹⁰ s（約500年）", rel(tau_num, 2.6, 0.02) and rel(1836**3, 6.2e9, 0.01) and rel(tau_num * 1836**3, 1.6e10, 0.02) and rel(tau_num * 1836**3 / 3.156e7, 500, 0.05))
# 確認問題5.3
lam_ = sp.symbols("lambda", positive=True)
ratio53 = (e_**2 * w**3 * x0_**2 / (6 * eps0 * c**3)) / (m_ * w**2 * x0_**2 / 2)
check("5.3：1周期に放射するエネルギー = ⟨P⟩·2π/ω = e²ω³x0²/(6ε0c³)", zero(e_**2 * w**4 * x0_**2 / (12 * sp.pi * eps0 * c**3) * 2 * sp.pi / w - e_**2 * w**3 * x0_**2 / (6 * eps0 * c**3)))
check("5.3：割合 = (8π²/3)(r_e/λ)（λ = 2πc/ω）、500 nm で 1.5×10⁻⁷", zero(ratio53.subs(w, 2 * sp.pi * c / lam_) - sp.Rational(8, 3) * sp.pi**2 * re_ / lam_) and rel(8 * math.pi**2 / 3 * 2.82e-15 / 5.00e-7, 1.5e-7, 0.02))

# ── 第6節 ─────────────────────────────────────────────
E0s, w0s, gs = sp.symbols("E_0 omega_0 gamma", positive=True)
Th = sp.symbols("Theta", positive=True)
a2avg = (e_ * E0s / m_) ** 2 / 2
P6 = e_**2 * a2avg / (6 * sp.pi * eps0 * c**3)
I6 = c * eps0 * E0s**2 / 2
check("6 ステップ2：⟨P⟩ = e⁴E0²/(12πε0m²c³)", zero(P6 - e_**4 * E0s**2 / (12 * sp.pi * eps0 * m_**2 * c**3)))
check("6 ステップ3：σ = ⟨P⟩/I = e⁴/(6πε0²m²c⁴) = (8π/3)r_e²", zero(P6 / I6 - e_**4 / (6 * sp.pi * eps0**2 * m_**2 * c**4)) and zero(P6 / I6 - sp.Rational(8, 3) * sp.pi * re_**2))
sigT = 8 * math.pi / 3 * re_num**2
check("6 定義：σ_T ≈ 6.65×10⁻²⁹ m²", rel(sigT, 6.65e-29, 0.003))
check("6 式を読む：σ_T = π(1.63r_e)²、半径 4.6×10⁻¹⁵ m；陽子は 1836⁻² ≈ 3×10⁻⁷ 倍", rel(math.sqrt(8 / 3), 1.63, 0.002) and rel(math.sqrt(sigT / math.pi), 4.6e-15, 0.01) and rel(1836.0**-2, 3e-7, 0.02))
dP6 = e_**2 * a2avg * sp.sin(Th) ** 2 / (16 * sp.pi**2 * eps0 * c**3)
check("6 ステップ4：dσ/dΩ = r_e² sin²Θ（分子 e⁴E0² sin²Θ/(32π²ε0m²c³)）", zero(dP6 / I6 - re_**2 * sp.sin(Th) ** 2) and zero(dP6 - e_**4 * E0s**2 * sp.sin(Th) ** 2 / (32 * sp.pi**2 * eps0 * m_**2 * c**3)))
check("6 ステップ4：∫ r_e² sin²Θ dΩ = σ_T", zero(sp.integrate(sp.integrate(re_**2 * sp.sin(th) ** 3, (th, 0, sp.pi)), (ph, 0, 2 * sp.pi)) - sp.Rational(8, 3) * sp.pi * re_**2))
n6 = sp.Matrix([sp.sin(th), 0, sp.cos(th)])
ex6 = sp.Matrix([1, 0, 0])
ey6 = sp.Matrix([0, 1, 0])
check("6 ステップ5：x の偏光 sin²Θ = cos²θ、y の偏光 sin²Θ = 1、平均 (1 + cos²θ)/2", zero(1 - n6.dot(ex6) ** 2 - sp.cos(th) ** 2) and zero(1 - n6.dot(ey6) ** 2 - 1) and zero(((1 - n6.dot(ex6) ** 2) + (1 - n6.dot(ey6) ** 2)) / 2 - (1 + sp.cos(th) ** 2) / 2))
# ステップ6：ローレンツ模型
xt6 = -(e_ * E0s / m_) / (w0s**2 - w**2 - sp.I * gs * w)
xx6 = xt6 * sp.exp(-sp.I * w * t)
ode6 = m_ * sp.diff(xx6, t, 2) + m_ * w0s**2 * xx6 + m_ * gs * sp.diff(xx6, t) + e_ * E0s * sp.exp(-sp.I * w * t)
check("6 ステップ6：x̃ = −(eE0/m)/(ω0² − ω² − iγω) が運動方程式を満たす", zero(sp.expand(ode6)))
at6 = -w**2 * xt6
ratio6 = sp.simplify(at6 * sp.conjugate(at6) / (e_ * E0s / m_) ** 2)
sig6 = w**4 / ((w0s**2 - w**2) ** 2 + gs**2 * w**2)
check("6 ステップ6：σ(ω)/σ_T = ω⁴/((ω0² − ω²)² + γ²ω²)", zero(sp.simplify(ratio6 - sig6)))
check("6 定義・式を読む：ω ≪ ω0 で (ω/ω0)⁴、ω ≫ ω0 で 1", zero(sp.limit(sig6.subs(gs, 0) / w**4, w, 0) - 1 / w0s**4) and zero(sp.limit(sig6, w, sp.oo) - 1))
check("6 例題：(700/450)⁴ ≈ 5.9", rel((700 / 450) ** 4, 5.9, 0.01))
sigT282 = 8 * math.pi / 3 * (2.82e-15) ** 2
check("6.1：σ_T ≈ 6.66×10⁻²⁹（r_e = 2.82）、L ≈ 0.02 m、プラズマで 7×10⁻⁹", rel(sigT282, 6.66e-29, 0.002) and rel(1 / (7e29 * 6.65e-29), 0.0215, 0.01) and rel(1e20 * 6.65e-29 * 1, 6.65e-9, 0.001))
check("6.2(1)：∫ r_e²(1 + cos²θ)/2 dΩ = σ_T", zero(sp.integrate(sp.integrate(re_**2 * (1 + sp.cos(th) ** 2) / 2 * sp.sin(th), (th, 0, sp.pi)), (ph, 0, 2 * sp.pi)) - sp.Rational(8, 3) * sp.pi * re_**2))
Ex_dir = n6 * n6.dot(ex6) - ex6
Ey_dir = n6 * n6.dot(ey6) - ey6
check("6.2(2)：x の偏光の散乱電場は散乱の面の中（y 成分0）で強さ cos²θ、y の偏光は面に垂直で強さ1 → I∥/I⊥ = cos²θ", Ex_dir[1] == 0 and zero(Ex_dir.dot(Ex_dir) - sp.cos(th) ** 2) and Ey_dir == -ey6)
v63 = 0.2**4 / (1 - 0.2**2) ** 2
check("6.3：(1) 1.7×10⁻³（近似 1.6×10⁻³）、(2) ω = ω0 で σ_T(ω0/γ)²、(3) 6.8×10⁻¹⁴ m²（10⁻²⁰ の約 10⁷ 倍）", rel(v63, 1.7e-3, 0.03) and zero(sig6.subs(w, w0s) - (w0s / gs) ** 2) and rel(6.65e-29 * (3.2e15 / 1.0e8) ** 2, 6.8e-14, 0.01) and 1e6 < 6.8e-14 / 1e-20 < 1e8)

# ── 第7節 ─────────────────────────────────────────────
php, bb = sp.symbols("phi_p b", positive=True)
rhat7 = sp.Matrix([sp.sin(th), 0, sp.cos(th)])
rp7 = bb * sp.Matrix([sp.cos(php), sp.sin(php), 0])
dl7 = bb * sp.Matrix([-sp.sin(php), sp.cos(php), 0])
loopint = (rhat7.dot(rp7) * dl7).applyfunc(lambda f: sp.integrate(f, (php, 0, 2 * sp.pi)))
check("7 ステップ1：∮dl' = 0", all(zero(sp.integrate(dl7[i], (php, 0, 2 * sp.pi))) for i in range(3)))
check("7 ステップ2：∮(r̂·r')dl' = πb² sinθ e_y", zero(loopint[0]) and zero(loopint[1] - sp.pi * bb**2 * sp.sin(th)) and zero(loopint[2]))
# ステップ1・2 を数値で：遅延ポテンシャルの積分を直接計算し、展開の式と比べる（c = 1、μ0 = 1、ω = 1）
b_n, r_n, th_n, t_n = 0.01, 40.0, 1.1, 0.7
def I_t(tt):
    return math.cos(tt)
def Ay_exact():
    obs = np.array([r_n * math.sin(th_n), 0.0, r_n * math.cos(th_n)])
    def integrand(pp):
        rp = np.array([b_n * math.cos(pp), b_n * math.sin(pp), 0.0])
        R = np.linalg.norm(obs - rp)
        return I_t(t_n - R) * b_n * math.cos(pp) / R
    return quad(integrand, 0, 2 * math.pi, epsabs=1e-16, epsrel=1e-12, limit=200)[0] / (4 * math.pi)
m_t = lambda tt: math.pi * b_n**2 * math.cos(tt)
md_t = lambda tt: -math.pi * b_n**2 * math.sin(tt)
tr7 = t_n - r_n
A_pred = math.sin(th_n) / (4 * math.pi) * (m_t(tr7) / r_n**2 + md_t(tr7) / r_n)
check("7 ステップ1・2：遅延ポテンシャルの積分（数値）が (μ0 sinθ/4π)(m/r² + ṁ/(rc)) e_φ と一致", rel(Ay_exact(), A_pred, 1e-3))
# ステップ3：遠くの場（ベクトルの形で数値に確かめる）
Xs, Ys, Zs, Ts = sp.symbols("Xs Ys Zs Ts", real=True)
R7 = sp.sqrt(Xs**2 + Ys**2 + Zs**2)
tr7s = Ts - R7
mz = sp.cos(tr7s)
mdz = sp.diff(mz, Ts)
ez = sp.Matrix([0, 0, 1])
nh7 = sp.Matrix([Xs, Ys, Zs]) / R7
A7 = 1 / (4 * sp.pi) * (mz / R7**2 + mdz / R7) * ez.cross(nh7)
E7 = -A7.applyfunc(lambda f: sp.diff(f, Ts))
B7 = curl7 = sp.Matrix([sp.diff(A7[2], Ys) - sp.diff(A7[1], Zs), sp.diff(A7[0], Zs) - sp.diff(A7[2], Xs), sp.diff(A7[1], Xs) - sp.diff(A7[0], Ys)])
mdd = sp.diff(mz, Ts, 2)
E7far = 1 / (4 * sp.pi * R7) * nh7.cross(ez * mdd)
B7far = 1 / (4 * sp.pi * R7) * (nh7 * nh7.dot(ez * mdd) - ez * mdd)
pt7 = {Xs: 2.0e4, Ys: 1.0e4, Zs: 3.0e4, Ts: 5.0e4 + 0.3}
R7v = float(R7.subs(pt7))
errE7 = max(abs(float((E7[i] - E7far[i]).subs(pt7))) for i in range(3)) * R7v
errB7 = max(abs(float((B7[i] - B7far[i]).subs(pt7))) for i in range(3)) * R7v
scl7 = max(abs(float(E7far[i].subs(pt7))) for i in range(3)) * R7v
check("7 ステップ3・確認問題7.1：遠くで E = (μ0/(4πrc)) r̂×m̈、B = (μ0/(4πrc²))(r̂(r̂·m̈) − m̈)（rot A から）", errE7 < 1e-3 * scl7 and errB7 < 1e-3 * scl7)
er7 = sp.Matrix([sp.sin(th) * sp.cos(ph), sp.sin(th) * sp.sin(ph), sp.cos(th)])
et7 = sp.Matrix([sp.cos(th) * sp.cos(ph), sp.cos(th) * sp.sin(ph), -sp.sin(th)])
ep7 = sp.Matrix([-sp.sin(ph), sp.cos(ph), 0])
check("7 ステップ3：e_r × e_φ = −e_θ、e_φ × e_θ = −e_r、r̂ × e_z = −sinθ e_φ", zero(sp.simplify(er7.cross(ep7) + et7).norm()) and zero(sp.simplify(ep7.cross(et7) + er7).norm()) and zero(sp.simplify(er7.cross(ez) + sp.sin(th) * ep7).norm()))
mdd_s = sp.symbols("mddot", real=True)
E0_7 = mu0 * mdd_s * sp.sin(th) / (4 * sp.pi * r * c)
B0_7 = mu0 * mdd_s * sp.sin(th) / (4 * sp.pi * r * c**2)
S7 = E0_7 * B0_7 / mu0  # (−E0 e_φ) × (B0 e_θ) = E0B0 e_r
check("7 ステップ4：S = μ0m̈² sin²θ/(16π²c³r²)、P = μ0m̈²/(6πc³)", zero(S7 - mu0 * mdd_s**2 * sp.sin(th) ** 2 / (16 * sp.pi**2 * c**3 * r**2)) and zero(sp.integrate(sp.integrate(S7 * r**2 * sp.sin(th), (th, 0, sp.pi)), (ph, 0, 2 * sp.pi)) - mu0 * mdd_s**2 / (6 * sp.pi * c**3)))
check("7 式を読む：p̈ → m̈/c で E_e → cB_m、cB_e → −E_m", zero(mu0 * (mdd_s / c) * sp.sin(th) / (4 * sp.pi * r) - c * B0_7) and zero(mu0 * (mdd_s / c) * sp.sin(th) / (4 * sp.pi * r) - E0_7))
Ii0, dd = sp.symbols("I_0 dd", positive=True)
Pm = mu0 * (Ii0 * sp.pi * bb**2) ** 2 * w**4 / (12 * sp.pi * c**3)
Pe = mu0 * Ii0**2 * dd**2 * w**2 / (12 * sp.pi * c)
check("7 ステップ5：P_m/P_e = (πb²ω/(cd))²、d = 2b で (π²/4)(2πb/λ)²", zero(Pm / Pe - (sp.pi * bb**2 * w / (c * dd)) ** 2) and zero((Pm / Pe).subs(dd, 2 * bb).subs(w, 2 * sp.pi * c / lam_) - sp.pi**2 / 4 * (2 * sp.pi * bb / lam_) ** 2))
Rsh = 2 * Pe / Ii0**2
Rlp = 2 * Pm / Ii0**2
check("7 例題：R_rad = μ0d²ω²/(6πc) = (2π/3)μ0c(d/λ)²、係数 789 Ω（μ0c = 376.7 Ω）", zero(Rsh - mu0 * dd**2 * w**2 / (6 * sp.pi * c)) and zero(Rsh.subs(w, 2 * sp.pi * c / lam_) - sp.Rational(2, 3) * sp.pi * mu0 * c * (dd / lam_) ** 2) and rel(MU0 * C_LIGHT, 376.7, 0.0005) and rel(2 * math.pi / 3 * MU0 * C_LIGHT, 789, 0.001))
check("7 例題：小さな輪 R_rad = μ0πb⁴ω⁴/(6c³) = (8π⁵/3)μ0c(b/λ)⁴ ≈ 3.07×10⁵(b/λ)⁴ Ω", zero(Rlp - mu0 * sp.pi * bb**4 * w**4 / (6 * c**3)) and zero(Rlp.subs(w, 2 * sp.pi * c / lam_) - sp.Rational(8, 3) * sp.pi**5 * mu0 * c * (bb / lam_) ** 4) and rel(8 * math.pi**5 / 3 * MU0 * C_LIGHT, 3.07e5, 0.002))
R44 = 789 * (0.50 / 30) ** 2
check("7 例題：第4節のアンテナで R ≈ 0.22 Ω、⟨P⟩ ≈ 0.44 W", rel(R44, 0.22, 0.01) and rel(0.5 * R44 * 2.0**2, 0.44, 0.01))
R72 = 789 * (1.0 / 300) ** 2
check("7.2：R ≈ 8.8×10⁻³ Ω、割合 ≈ 0.0087", rel(R72, 8.8e-3, 0.01) and rel(R72 / (1.0 + R72), 0.0087, 0.01))
R73 = 3.07e5 * (0.050 / 300) ** 4
check("7.3：R ≈ 2.4×10⁻¹⁰ Ω、100 回巻くと 10⁴ 倍で 2.4×10⁻⁶ Ω", rel(R73, 2.4e-10, 0.02) and rel(R73 * 100**2, 2.4e-6, 0.02))

# ── 第8節 ─────────────────────────────────────────────
tau_s = q**2 / (6 * sp.pi * eps0 * m_ * c**3)
check("8 ステップ1：P = mτa²（τ = q²/(6πε0mc³)）", zero(q**2 * a5**2 / (6 * sp.pi * eps0 * c**3) - m_ * tau_s * a5**2))
# ステップ2：部分積分（具体的な周期運動で、∫F·v dt = −∫mτa² dt を F = mτȧ で確かめる）
T1 = 2 * sp.pi / w
xs8 = sp.cos(w * t) + sp.Rational(1, 3) * sp.sin(3 * w * t)
v8 = sp.diff(xs8, t); a8 = sp.diff(v8, t); ad8 = sp.diff(a8, t)
check("8 ステップ2：1周期で ∫(mτȧ)·v dt = −∫mτa² dt（部分積分、[v·a] = 0）", zero(sp.integrate(ad8 * v8, (t, 0, T1)) + sp.integrate(a8 * a8, (t, 0, T1))))
tau_num = E_CH**2 / (6 * math.pi * EPS0 * M_E * C_LIGHT**3)
check("8 ステップ3：τ = (2/3)r_e/c ≈ 6.27×10⁻²⁴ s（3けたの丸め）", zero(tau_s.subs(q, e_) - sp.Rational(2, 3) * re_ / c) and f"{(1.602176634e-19)**2 / (6 * math.pi * 8.8541878128e-12 * 9.1093837015e-31 * 2.99792458e8**3):.2e}" == "6.27e-24" and f"{2 / 3 * 2.82e-15 / 3.00e8:.2e}" == "6.27e-24" and rel(tau_num, 6.27e-24, 0.002))
# ステップ4：x = A cos ω0t で x⃛ = −ω0² ẋ
A8, phi8 = sp.symbols("A varphi", real=True)
xo = A8 * sp.cos(w0s * t - phi8)
check("8 ステップ4：反作用のない運動で x⃛ = −ω0² ẋ", zero(sp.diff(xo, t, 3) + w0s**2 * sp.diff(xo, t)))
check("8 式を読む：E = mω0²A²/2、⟨P⟩ = mτω0⁴A²/2 → dE/dt = −ω0²τE", zero((m_ * tau_s * w0s**4 * A8**2 / 2) / (m_ * w0s**2 * A8**2 / 2) - w0s**2 * tau_s))
w0_na = 2 * math.pi * 3.00e8 / 5.89e-7
g_na = w0_na**2 * 6.27e-24
check("8 例題：ω0 ≈ 3.20×10¹⁵、γ ≈ 6.4×10⁷ s⁻¹、1/γ ≈ 16 ns、Q ≈ 5.0×10⁷", rel(w0_na, 3.20e15, 0.002) and rel(g_na, 6.4e7, 0.01) and rel(1 / g_na, 16e-9, 0.03) and rel(w0_na / g_na, 5.0e7, 0.01))
check("8 式を読む：Q = 1/(ω0τ) が可視光（400〜700 nm）で 10⁷ を超える；反作用/ばねの力 ω0τ ≈ 2×10⁻⁸", all(1 / (2 * math.pi * 3.0e8 / lam * 6.27e-24) > 1e7 for lam in (400e-9, 700e-9)) and rel(w0_na * 6.27e-24, 2.0e-8, 0.01))
dlam = sp.simplify((2 * sp.pi * c / w0s**2) * w0s**2 * tau_s.subs(q, e_))
check("8 ステップ5：Δλ = (2πc/ω0²)γ = 2πcτ = (4π/3)r_e ≈ 1.2×10⁻¹⁴ m", zero(dlam - sp.Rational(4, 3) * sp.pi * re_) and rel(4 * math.pi / 3 * re_num, 1.18e-14, 0.005))
check("8 式を読む：589 nm で Δλ/λ ≈ 2×10⁻⁸ = 1/Q", rel(4 * math.pi / 3 * 2.818e-15 / 5.89e-7, 2.0e-8, 0.01) and rel((4 * math.pi / 3 * 2.818e-15 / 5.89e-7) * (w0_na / g_na), 1.0, 0.01))
check("8.1：τ = (2/3)r_e/c、陽子は 1/1836 倍で 3.4×10⁻²⁷ s", rel(6.27e-24 / 1836, 3.4e-27, 0.01))
ss = sp.symbols("s")
tt8, w8 = sp.symbols("tau omega_0", positive=True)
xchar = sp.exp(ss * t)
eqc = sp.simplify((sp.diff(xchar, t, 2) + w8**2 * xchar - tt8 * sp.diff(xchar, t, 3)) / xchar)
check("8.2(1)：τs³ − s² − ω0² = 0", zero(sp.expand(eqc + (tt8 * ss**3 - ss**2 - w8**2))))
# (2)：数値で根を求め、δ = −ω0²τ/2 と比べる（ω0 = 1、τ = 1e-4）
roots = np.roots([1e-4, -1.0, 0.0, -1.0])
osc = [rt for rt in roots if abs(rt.imag) > 0.5]
runaway = [rt for rt in roots if abs(rt.imag) < 1e-9]
check("8.2(2)：振動する根の実部 ≈ −ω0²τ/2", len(osc) == 2 and all(rel(rt.real, -0.5e-4, 1e-3) for rt in osc))
check("8.2(3)：実数の根 s ≈ 1/τ", len(runaway) == 1 and rel(runaway[0].real, 1e4, 1e-3))
w0_ly = 2 * math.pi * 3.00e8 / 1.22e-7
g_ly = w0_ly**2 * 6.27e-24
check("8.3：ω0 ≈ 1.55×10¹⁶、γ ≈ 1.5×10⁹ s⁻¹、1/γ ≈ 0.67 ns、Δλ/λ ≈ 9.7×10⁻⁸（589 nm の約5倍）", rel(w0_ly, 1.55e16, 0.005) and rel(g_ly, 1.5e9, 0.01) and rel(1 / g_ly, 6.7e-10, 0.01) and rel(1.18e-14 / 1.22e-7, 9.7e-8, 0.005) and rel((1.18e-14 / 1.22e-7) / 2.0e-8, 4.8, 0.03))

# ── 第9節 ─────────────────────────────────────────────
# ステップ2：時間のデルタ関数を使った書きかえ（数値：ガウスの山でデルタ関数を近似）
# ステップ3・4：g'(t') = 1 − R̂·v/c、デルタ関数の変数変換で φ = q/(4πε0(R − R·v/c))
tp = sp.symbols("tp", real=True)
vx9, vy9 = sp.symbols("v_x v_y", real=True)
X9, Y9, T9 = sp.symbols("X9 Y9 T9", real=True)
wtraj = sp.Matrix([vx9 * tp + sp.Rational(1, 2) * 0.3 * tp**2, vy9 * tp, 0])
Rvec9 = sp.Matrix([X9, Y9, 0]) - wtraj
Rlen9 = sp.sqrt(Rvec9.dot(Rvec9))
g9 = tp - T9 + Rlen9 / c
vel9 = wtraj.diff(tp)
check("9 ステップ4：d|R|/dt' = −R̂·v、g'(t') = 1 − R̂·v/c", zero(sp.simplify(sp.diff(Rlen9, tp) + Rvec9.dot(vel9) / Rlen9)) and zero(sp.simplify(sp.diff(g9, tp) - (1 - Rvec9.dot(vel9) / (Rlen9 * c)))))
# 数値：∫ δ_ε(g(t'))/|R(t')| dt' を細いガウスで近似し、1/(R − R·v/c) と比べる（c = 1、速さ < 1 の加速運動）
cv = 1.0
def wpos(tt):
    return np.array([0.5 * math.sin(tt), 0.3 * tt, 0.0])
def wvel(tt):
    return np.array([0.5 * math.cos(tt), 0.3, 0.0])
robs = np.array([3.0, 2.0, 0.0]); tobs = 4.0
def gnum(tt):
    return tt - tobs + np.linalg.norm(robs - wpos(tt)) / cv
lo, hi = -50.0, tobs
for _ in range(200):
    mid = (lo + hi) / 2
    if gnum(mid) > 0:
        hi = mid
    else:
        lo = mid
trn = (lo + hi) / 2
Rv = robs - wpos(trn); Rn = np.linalg.norm(Rv)
pred = 1 / (Rn - Rv.dot(wvel(trn)) / cv)
eps9 = 1e-4
val9 = quad(lambda tt: math.exp(-gnum(tt) ** 2 / (2 * eps9**2)) / (math.sqrt(2 * math.pi) * eps9) / np.linalg.norm(robs - wpos(tt)), trn - 0.01, trn + 0.01, points=[trn], limit=400)[0]
check("9 ステップ2〜4：∫δ(g(t'))/|R| dt' = 1/(R − R·v/c)（数値、加速する電荷）", rel(val9, pred, 1e-4) and max(np.linalg.norm(wvel(tt)) for tt in np.linspace(-50, 5, 500)) < 1)
# 一意性：g が単調増加（速さ < c）
gs9 = [gnum(tt) for tt in np.linspace(-20, tobs, 400)]
check("9 ステップ3：速さが c より小さいと g は増えるだけ（0 になる時刻は1つ）", all(b > a for a, b in zip(gs9, gs9[1:])) and sum(1 for a, b in zip(gs9, gs9[1:]) if a * b < 0) == 1)
check("9 定義：A = (μ0/4π) q v/(R − R·v/c) = (v/c²)φ（μ0 = 1/(ε0c²)）", zero((1 / (eps0 * c**2)) / (4 * sp.pi) - 1 / (4 * sp.pi * eps0) / c**2))
# 例題：運動の向きの直線上（前）
vv9, Xx, tt9 = sp.symbols("v X t", positive=True)
tr9 = sp.solve(sp.Eq(c * (tt9 - sp.Symbol("tr")), Xx - vv9 * sp.Symbol("tr")), sp.Symbol("tr"))[0]
R9 = c * (tt9 - tr9)
check("9 例題：前の点で R(1 − v/c) = X − vt、R = c(X − vt)/(c − v)", zero(sp.simplify(R9 * (1 - vv9 / c) - (Xx - vv9 * tt9))) and zero(sp.simplify(R9 - c * (Xx - vv9 * tt9) / (c - vv9))))
# 確認問題9.1
cn = 3.0e8; vn = 0.6 * cn
tr91 = -3.0 / (cn - vn); R91 = -cn * tr91
tr91b = -3.0 / (cn + vn); R91b = -cn * tr91b
check("9.1：t_r = −2.5×10⁻⁸ s、R = 7.5 m、R(1 − 0.6) = 3.0 m；後ろで t_r ≈ −6.25×10⁻⁹ s、R ≈ 1.875 m、R(1 + 0.6) = 3.0 m", rel(tr91, -2.5e-8, 1e-9) and rel(R91, 7.5, 1e-9) and rel(R91 * 0.4, 3.0, 1e-9) and rel(vn * tr91, -4.5, 1e-9) and rel(tr91b, -6.25e-9, 1e-9) and rel(R91b, 1.875, 1e-9) and rel(R91b * 1.6, 3.0, 1e-9) and rel(vn * tr91b, -1.125, 1e-9) and vn * tr91b > -3.0)
# 確認問題9.3
D9, y9, u9 = sp.symbols("D y u", real=True)
uu = (D9 * vv9 + sp.sqrt(c**2 * D9**2 + (c**2 - vv9**2) * y9**2)) / (c**2 - vv9**2)
check("9.3(1)：u が c²u² = (D + vu)² + y² を満たす", zero(sp.simplify(sp.expand(c**2 * uu**2 - (D9 + vv9 * uu) ** 2 - y9**2))))
expr93 = c * uu - vv9 / c * (D9 + vv9 * uu)
check("9.3(2)：R − R·v/c = √(D² + (1 − v²/c²)y²)", zero(sp.simplify(expr93 - sp.sqrt(c**2 * D9**2 + (c**2 - vv9**2) * y9**2) / c)) and zero(sp.simplify(sp.sqrt(c**2 * D9**2 + (c**2 - vv9**2) * y9**2) / c - sp.sqrt(D9**2 + (1 - vv9**2 / c**2) * y9**2))))
check("9.3(3)：D = 0 で 1/√(1 − v²/c²) 倍、v = 0.6c で 1.25 倍", rel(1 / math.sqrt(1 - 0.36), 1.25, 1e-9))
# 9.3 を数値でも：遅れた時刻を直接解いて比べる
def phi_num(xo, yo, to, vv):
    f = lambda tr: cv * (to - tr) - math.hypot(xo - vv * tr, yo)
    a_, b_ = -100.0, to
    for _ in range(200):
        m_ = (a_ + b_) / 2
        if f(m_) > 0:
            a_ = m_
        else:
            b_ = m_
    trr = (a_ + b_) / 2
    Rx, Ry = xo - vv * trr, yo
    Rn_ = math.hypot(Rx, Ry)
    return 1 / (Rn_ - Rx * vv / cv)
check("9.3：遅れた時刻を数値で解いた 1/(R − R·v/c) が 1/√(D² + (1 − v²)y²) と一致", all(rel(phi_num(xo, yo, 1.0, 0.7), 1 / math.sqrt((xo - 0.7) ** 2 + (1 - 0.49) * yo**2), 1e-9) for xo, yo in ((2.0, 1.0), (-1.0, 0.5), (0.7, 2.0))))

# ── 入口テスト ─────────────────────────────────────────
A0s, kk_ = sp.symbols("A_0 k", positive=True)
Aent = A0s * sp.sin(kk_ * z - c * kk_ * t)
Eent = -sp.diff(Aent, t)
Bent = sp.diff(Aent, z)
check("入口1：E = A0ω cos(kz − ωt) e_x、B = A0k cos(kz − ωt) e_y、ローレンツゲージ、|B| = |E|/c", zero(Eent - A0s * c * kk_ * sp.cos(kk_ * z - c * kk_ * t)) and zero(Bent - A0s * kk_ * sp.cos(kk_ * z - c * kk_ * t)) and sp.diff(Aent, x) == 0 and zero(Bent / Eent - 1 / c))
sfun = sp.Function("s")
uent = sfun(t - r / c) / r
lap = sp.diff(r * uent, r, 2) / r
check("入口2：s(t − r/c)/r が波動方程式を満たす；2.0 μs で 600 m", zero(sp.simplify(lap - sp.diff(uent, t, 2) / c**2)) and rel(3.0e8 * 2.0e-6, 600, 1e-12))
dd2 = sp.symbols("dd2", positive=True)
phi_ex = 1 / sp.sqrt(r**2 - r * dd2 * sp.cos(th) + dd2**2 / 4) - 1 / sp.sqrt(r**2 + r * dd2 * sp.cos(th) + dd2**2 / 4)
check("入口3：±q（z = ±d/2）のポテンシャルの d の1次の項 = d cosθ/r²（係数 q/(4πε0) を除く）", zero(sp.series(phi_ex, dd2, 0, 2).removeO() - dd2 * sp.cos(th) / r**2))
check("入口4：⟨S⟩ = E0²/(2μ0c) = cε0E0²/2；A = 1、B = i で x = cos ωt、y = sin ωt、⟨xy⟩ = 0", zero(1 / (2 * (1 / (eps0 * c**2)) * c) - c * eps0 / 2) and zero(sp.re(sp.expand(sp.I * sp.exp(-sp.I * w * t), complex=True)) - sp.sin(w * t)) and zero(sp.re(1 * sp.conjugate(sp.I)) / 2) and zero(sp.integrate(sp.cos(w * t) * sp.sin(w * t), (t, 0, 2 * sp.pi / w))))
check("入口5：∫cos²θ dΩ = 4π/3、半頂角60°の立体角 π、∫eˣδ(x² − 4)dx = (e² + e⁻²)/4 ≈ 1.88", zero(2 * sp.pi * sp.integrate(sp.cos(th) ** 2 * sp.sin(th), (th, 0, sp.pi)) - 4 * sp.pi / 3) and zero(2 * sp.pi * (1 - sp.cos(sp.pi / 3)) - sp.pi) and rel((math.exp(2) + math.exp(-2)) / 4, 1.88, 0.002))
# ── 到達テスト ─────────────────────────────────────────
K0s, Rr, zz = sp.symbols("K_0 R zz", positive=True)
Ax1 = (mu0 * K0s / (4 * sp.pi)) * sp.integrate(2 * sp.pi * Rr / Rr, (Rr, zz, c * t))
check("到達1(1)：A_x = (μ0K0/2)(ct − |z|)（s ds = R dR）", zero(Ax1 - mu0 * K0s / 2 * (c * t - zz)))
E1 = -sp.diff(Ax1, t)
B1 = -sp.diff(Ax1, zz)  # z > 0 で |z| = z、B_y = ∂A_x/∂z = −μ0K0/2
check("到達1(2)：E = −μ0K0c/2 e_x、z > 0 で B_y = −μ0K0/2、|E| = c|B|", zero(E1 + mu0 * K0s * c / 2) and zero(B1 - mu0 * K0s / 2) and zero(sp.Abs(E1) - c * sp.Abs(B1)))
S1 = E1 * (-mu0 * K0s / 2) / mu0  # (E_x e_x) × (B_y e_y) / μ0 = E_x B_y / μ0 e_z
check("到達1(3)：−K·E = μ0K0²c/2 = 両側の S（μ0K0²c/4 ずつ）の和", zero(-K0s * E1 - mu0 * K0s**2 * c / 2) and zero(S1 - mu0 * K0s**2 * c / 4) and zero(2 * S1 + K0s * E1))
# 到達2
tv = np.linspace(0, 2 * math.pi, 4001)[:-1]
def avg_dPdO(thv, phv):
    pdd = -np.array([np.cos(tv), np.sin(tv), 0 * tv])
    n = np.array([math.sin(thv) * math.cos(phv), math.sin(thv) * math.sin(phv), math.cos(thv)])
    rp = n @ pdd
    return np.mean(1 - rp**2)
check("到達2(2)：⟨|r̂×p̈|²⟩/(ω⁴p0²) = (1 + cos²θ)/2（数値、いくつかの θ・φ）", all(abs(avg_dPdO(a_, b_) - (1 + math.cos(a_) ** 2) / 2) < 1e-9 for a_, b_ in ((0.3, 0.2), (1.1, 2.0), (2.5, -1.0))))
check("到達2(1)(2)：∫(1 + cos²θ)dΩ = 16π/3、全電力 μ0ω⁴p0²/(6πc)", zero(2 * sp.pi * sp.integrate((1 + sp.cos(th) ** 2) * sp.sin(th), (th, 0, sp.pi)) - 16 * sp.pi / 3) and zero(sp.Rational(1, 32) / sp.pi**2 * 16 * sp.pi / 3 - 1 / (6 * sp.pi)))

th2 = 0.7
tt2 = np.linspace(0, 2 * math.pi, 2001)
pdd2 = -np.array([np.cos(tt2), np.sin(tt2), 0 * tt2])
n2 = np.array([math.sin(th2), 0, math.cos(th2)])
eth2 = np.array([math.cos(th2), 0, -math.sin(th2)]); eph2 = np.array([0, 1.0, 0])
Et2 = -(eth2 @ pdd2); Ep2 = -(eph2 @ pdd2)
check("到達2(3)：E_θ ∝ cosθ cos ωt、E_φ ∝ sin ωt（楕円の半径の比 |cosθ|）、2乗の平均 (1 + cos²θ)/2", np.allclose(Et2, math.cos(th2) * np.cos(tt2)) and np.allclose(Ep2, np.sin(tt2)) and abs(np.mean(Et2[:-1] ** 2 + Ep2[:-1] ** 2) - (1 + math.cos(th2) ** 2) / 2) < 1e-9)
# 到達3
a3 = (2.0e6) ** 2 / (2 * 1.0e-9); T3 = 2.0e6 / a3
P3 = (1.60e-19) ** 2 * a3**2 / (6 * math.pi * 8.85e-12 * (3.00e8) ** 3)
K3 = 0.5 * 9.11e-31 * (2.0e6) ** 2
check("到達3：a = 2.0×10²¹ m/s²、T = 1.0×10⁻¹⁵ s、P ≈ 2.3×10⁻¹¹ W、PT ≈ 2.3×10⁻²⁶ J、K ≈ 1.8×10⁻¹⁸ J、比 ≈ 1×10⁻⁸", rel(a3, 2.0e21, 1e-9) and rel(T3, 1.0e-15, 1e-9) and rel(P3, 2.3e-11, 0.02) and rel(P3 * T3, 2.3e-26, 0.02) and rel(K3, 1.8e-18, 0.02) and 0.9e-8 < P3 * T3 / K3 < 1.5e-8)
# 到達4
n4, s4, L4 = 2.5e25, 4.5e-31, 3.0e5
ns = n4 * s4 * L4
check("到達4(4)：nσL ≈ 3.4（550 nm）で残り 0.034；450 nm で 7.5・5×10⁻⁴；700 nm で 1.29・0.28", rel(ns, 3.4, 0.01) and rel(math.exp(-ns), 0.034, 0.02) and rel(ns * (550 / 450) ** 4, 7.5, 0.01) and rel(math.exp(-ns * (550 / 450) ** 4), 5e-4, 0.12) and rel(ns * (550 / 700) ** 4, 1.29, 0.01) and rel(math.exp(-ns * (550 / 700) ** 4), 0.28, 0.02) and rel((550 / 450) ** 4, 2.23, 0.002) and rel((550 / 700) ** 4, 0.381, 0.002))
Ix = sp.Function("I")
xx4, nn4, ss4 = sp.symbols("x n sigma", positive=True)
sol4 = sp.dsolve(sp.Eq(Ix(xx4).diff(xx4), -nn4 * ss4 * Ix(xx4)))
check("到達4(3)：dI/dx = −nσI の解は I0 e^(−nσx)", zero(sp.simplify(sol4.rhs.diff(xx4) + nn4 * ss4 * sol4.rhs)))
# 到達5
m05 = 2 * math.pi * (1.0e4) ** 3 * 1.0e8 / MU0
w5 = 2 * math.pi / 0.033
P5 = MU0 * m05**2 * w5**4 / (6 * math.pi * (3.00e8) ** 3)
check("到達5：m0 = 5.0×10²⁶ A·m²、ω ≈ 190 rad/s、P ≈ 8×10²⁹ W（太陽の約 2×10³ 倍）、λ ≈ 1×10⁷ m ≫ R", rel(m05, 5.0e26, 1e-9) and rel(w5, 190, 0.003) and rel(P5, 8e29, 0.03) and rel(P5 / 3.8e26, 2.1e3, 0.05) and rel(2 * math.pi * 3e8 / w5, 1e7, 0.02))
# 到達6
R6a = 789 * 0.10**2; R6b = 3.07e5 * 0.050**4
check("到達6：R ≈ 7.9 Ω・I0 ≈ 1.6 A；輪で R ≈ 1.9 Ω・I0 ≈ 3.2 A；効率 0.94 と 0.79", rel(R6a, 7.9, 0.01) and rel(math.sqrt(20 / R6a), 1.6, 0.02) and rel(R6b, 1.9, 0.02) and rel(math.sqrt(20 / R6b), 3.2, 0.02) and rel(R6a / (R6a + 0.5), 0.94, 0.005) and rel(R6b / (R6b + 0.5), 0.79, 0.01))
# 到達7
qq7, mm7, w07, lam7 = sp.symbols("q m omega_0 lambda_0", positive=True)
sT7 = qq7**4 / (6 * sp.pi * eps0**2 * mm7**2 * c**4)
tau7 = qq7**2 / (6 * sp.pi * eps0 * mm7 * c**3)
sres = sp.simplify(sT7 / (w07 * tau7) ** 2)
check("到達7(1)：σ_T/(ω0τ)² = 6πc²/ω0² = 3λ0²/(2π)（q・m によらない）", zero(sres - 6 * sp.pi * c**2 / w07**2) and zero(sres.subs(w07, 2 * sp.pi * c / lam7) - 3 * lam7**2 / (2 * sp.pi)))
s7 = 3 * (5.89e-7) ** 2 / (2 * math.pi)
N7 = 3 * 5.89e-7 / (8 * math.pi**2 * 2.82e-15)
check("到達7(3)(4)：σ ≈ 1.7×10⁻¹³ m²（約 2×10⁷ 倍）、N ≈ 8×10⁶", rel(s7, 1.7e-13, 0.03) and 1.5e7 < s7 / 1e-20 < 2.5e7 and rel(N7, 8e6, 0.02) and rel(N7, 1 / (2 * math.pi * (2 * math.pi * 3e8 / 5.89e-7) * (2 / 3 * 2.82e-15 / 3e8)), 1e-6))
# 到達8
aa8, om8, tp8 = sp.symbols("a omega_8 tp8", positive=True)
w8v = aa8 * sp.Matrix([sp.cos(om8 * tp8), sp.sin(om8 * tp8), 0])
R8v = -w8v
v8v = w8v.diff(tp8)
from scipy.optimize import brentq
a8n, v8n, c8n, t8n = 1.0, 0.6, 1.0, 3.7
om8n = v8n / a8n
w8n = lambda tp: np.array([a8n * math.cos(om8n * tp), a8n * math.sin(om8n * tp), 0.0])
tr8 = brentq(lambda tp: tp - t8n + np.linalg.norm(-w8n(tp)) / c8n, t8n - 10, t8n)
lag8 = (om8n * t8n - om8n * tr8)
check("到達8(1)：中心で |R| = a、R·v = 0 → φ = q/(4πε0a)；遅れた時刻を数値で解くと t − t_r = a/c、遅れの角 = v/c",
      zero(sp.simplify(R8v.dot(R8v)) - aa8**2) and zero(sp.simplify(R8v.dot(v8v))) and abs((t8n - tr8) - a8n / c8n) < 1e-12 and abs(lag8 - v8n / c8n) < 1e-12)
check("到達8(2)：v = 0.80c で径の比 √(1 − v²/c²) = 0.60", rel(math.sqrt(1 - 0.64), 0.60, 1e-9))
# 到達8(3)：g(t') = t' − t + |r − w(t')|/c は v < c なら単調に増える（ランダムな軌道で数値の確かめ）
rng8 = np.random.default_rng(8)
mono8 = True
for _ in range(50):
    amp = rng8.uniform(0.1, 1.0, 3); frq = rng8.uniform(0.2, 2.0, 3)
    vmax = float(np.linalg.norm(amp * frq))
    amp = amp * 0.9 / vmax  # 速さの上限を 0.9c より小さくする
    wf = lambda tp: amp * np.sin(frq * tp)
    rp = rng8.uniform(-3, 3, 3); tg = np.linspace(-20, 5, 2001)
    g = np.array([tp - 5 + np.linalg.norm(rp - wf(tp)) for tp in tg])
    mono8 &= bool(np.all(np.diff(g) > 0))
check("到達8(3)：v < c なら g(t′) は単調に増え、遅れた時刻はただ1つ（50本の軌道）", mono8)

# ── 審査（第28巻）のあとに足した検算 ─────────────────────────
th4 = sp.symbols("th4", positive=True)
I3 = sp.integrate(sp.sin(th4) ** 3, (th4, sp.pi / 3, 2 * sp.pi / 3)) / sp.integrate(sp.sin(th4) ** 3, (th4, 0, sp.pi))
I2 = sp.integrate(sp.sin(th4) ** 2, (th4, sp.pi / 3, 2 * sp.pi / 3)) / sp.integrate(sp.sin(th4) ** 2, (th4, 0, sp.pi))
check("図4.1：sin³θ の下の 60°〜120° は 11/16、sin²θ の下なら 1/3 + √3/(2π) ≈ 0.61（違う）",
      zero(I3 - sp.Rational(11, 16)) and zero(I2 - (sp.Rational(1, 3) + sp.sqrt(3) / (2 * sp.pi))) and abs(float(I2) - 0.609) < 0.001)
a0n = 5.3e-11
an5 = (E_CH**2 / (4 * math.pi * EPS0 * M_E * a0n**2))
vn5 = math.sqrt(an5 * a0n)
Tn5 = 2 * math.pi * a0n / vn5
Pn5 = E_CH**2 * an5**2 / (6 * math.pi * EPS0 * C_LIGHT**3)
En5 = E_CH**2 / (8 * math.pi * EPS0 * a0n)
check("5 例題：v = √(ar) ≈ 2.2×10⁶ m/s（v/c ≈ 0.007）、1周 ≈ 1.5×10⁻¹⁶ s、1周で失うのは |E| の ≈ 3×10⁻⁶ = (8π/3)(r_e/a0)^(3/2)",
      rel(vn5, 2.2e6, 0.02) and abs(vn5 / C_LIGHT - 0.0073) < 0.0002 and rel(Tn5, 1.5e-16, 0.03) and rel(Pn5 * Tn5 / En5, 3e-6, 0.1)
      and rel(Pn5 * Tn5 / En5, 8 * math.pi / 3 * (re_num / a0n) ** 1.5, 1e-6))
check("5.1(4)：半径が a0/2 になるまでの時間は (a0³ − a0³/8)/(a0³) = 7/8 倍", sp.Rational(1, 1) - sp.Rational(1, 8) == sp.Rational(7, 8))
Nrev = (1 / (4 * math.pi)) * (5.3e-11 / 2.82e-15) ** 1.5 * (1 - 2 ** -1.5)
rr_ = sp.symbols("rr", positive=True)
reS, a0S = sp.symbols("r_e a_0", positive=True)
Nrev_s = sp.integrate(3 * sp.sqrt(rr_) / (8 * sp.pi * reS ** sp.Rational(3, 2)), (rr_, a0S / 2, a0S))
check("到達3(4)：a0 から a0/2 までの周回数 N = (1/4π)(a0/r_e)^(3/2)(1 − 2^(−3/2)) ≈ 1.3×10⁵",
      zero(sp.simplify(Nrev_s - (a0S / reS) ** sp.Rational(3, 2) * (1 - 2 ** sp.Rational(-3, 2)) / (4 * sp.pi))) and rel(Nrev, 1.3e5, 0.02))
check("到達3(4)：dr/dt = −(4/3)r_e²c/r²（E = −e²/(8πε0r) とラーモアの公式）",
      zero(sp.simplify((-(e_**2 / (6 * sp.pi * eps0 * c**3)) * (e_**2 / (4 * sp.pi * eps0 * m_ * rr_**2)) ** 2) / (e_**2 / (8 * sp.pi * eps0 * rr_**2))
                       + sp.Rational(4, 3) * (e_**2 / (4 * sp.pi * eps0 * m_ * c**2)) ** 2 * c / rr_**2)))
check("到達5(3)：λ = 2πc/ω ≈ 1×10⁷ m、星の表面で kR ≈ 6×10⁻³", rel(2 * math.pi * 3.0e8 / (2 * math.pi / 0.033), 9.9e6, 0.01) and rel(1.0e4 * (2 * math.pi / 0.033) / 3.0e8, 6.3e-3, 0.02))
check("到達7(4)：Δλ = (4π/3)r_e ≈ 1.2×10⁻¹⁴ m（λ0 によらない）", rel(4 * math.pi / 3 * 2.82e-15, 1.18e-14, 0.005))
check("6.2(2)：電子（q = −e）の散乱電場は −q a = e a の向き", zero(-(-e_) - e_))
nn61, sg61 = 2.5e25, 4.5e-31
check("6.1(2)：平均して1回散乱されるまでの長さ 1/(nσ) ≈ 89 km（厚さ 1/(nσ) で散乱されるのは 1 − 1/e ≈ 63%）",
      rel(1 / (nn61 * sg61), 8.9e4, 0.01) and abs((1 - math.exp(-1)) - 0.632) < 0.001)

print("すべて OK" if ok_all else "NG があります")
