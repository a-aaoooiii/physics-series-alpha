#!/usr/bin/env python3
"""第59巻「流体と連続体」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v59/checks/check_v59.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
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


g = 9.81
rho_w = 1.00e3; eta_w = 1.0e-3; nu_w = 1.0e-6        # 水（20 ℃ ほど）
rho_a = 1.20; eta_a = 1.8e-5; nu_a = 1.5e-5           # 空気（20 ℃ ほど）

# ── 第1節 ──
nair = 2.45e25; lair = 6.7e-8
check("1 ステップ1 1 μm³ に 2.45e25·1e-18 ≈ 2.5e7 個、1 μm は平均自由行程の約15倍", round(nair * 1e-18 / 1e7, 1) == 2.5 and round(1e-6 / lair) == 15)
xs, ys, ts, kk = sp.symbols('x y t k', real=True)
vx, vy = -kk * xs, kk * ys
check("1 ステップ4・確認問題1.1 よどみ点の流れ：∇·v = 0、(v·∇)v = (k²x, k²y)",
      sp.simplify(sp.diff(vx, xs) + sp.diff(vy, ys)) == 0 and sp.simplify(vx * sp.diff(vx, xs) + vy * sp.diff(vx, ys) - kk**2 * xs) == 0 and sp.simplify(vx * sp.diff(vy, xs) + vy * sp.diff(vy, ys) - kk**2 * ys) == 0)
x0, y0 = sp.symbols('x0 y0', positive=True)
xt, yt = x0 * sp.exp(-kk * ts), y0 * sp.exp(kk * ts)
check("1 確認問題1.1(1)(2) x = x0 e^(−kt)、y = y0 e^(kt)：xy 一定、ẍ = k²x、ÿ = k²y",
      sp.simplify(sp.diff(xt, ts) + kk * xt) == 0 and sp.simplify(sp.diff(yt, ts) - kk * yt) == 0 and sp.simplify(xt * yt - x0 * y0) == 0
      and sp.simplify(sp.diff(xt, ts, 2) - kk**2 * xt) == 0 and sp.simplify(sp.diff(yt, ts, 2) - kk**2 * yt) == 0)
check("1 確認問題1.1(2)(3) k = 2：a = (4.0, 2.0) m/s²、DT/Dt = kyβ = 3.0 K/s", (4.0 * 1.0, 4.0 * 0.5) == (4.0, 2.0) and abs(2.0 * 0.5 * 3.0 - 3.0) < 1e-12)
check("1 例題 v = v0(1 + x/L)：x = 0.25 で v = 3.0、dv/dx = 4.0、a = 12 m/s²", abs(2.0 * (1 + 0.25 / 0.5) - 3.0) < 1e-12 and abs(2.0 / 0.5 - 4.0) < 1e-12 and abs(3.0 * 4.0 - 12) < 1e-12)
rr = sp.Function('rho')(xs, ys, ts); ux = sp.Function('u')(xs, ys, ts)
check("1 ステップ5・確認問題1.2(2) ∂(ρu)/∂x = u ∂ρ/∂x + ρ ∂u/∂x", sp.simplify(sp.diff(rr * ux, xs) - (ux * sp.diff(rr, xs) + rr * sp.diff(ux, xs))) == 0)
check("1 確認問題1.2(3) v = −r/τ（τ = 10 s）：∇·v = −0.30 /s、(1/ρ)Dρ/Dt = 0.30 /s", abs(-3 / 10 + 0.30) < 1e-12)
Qf = math.pi * (5.0e-3)**2 * 1.0; vf = math.sqrt(1.0 + 2 * g * 0.10)
check("1 確認問題1.3 Q ≈ 7.9e-5 m³/s（79 mL）、10 cm 下で v ≈ 1.72 m/s、r ≈ 3.8 mm",
      round(Qf / 1e-5, 1) == 7.9 and round(vf, 2) == 1.72 and round(5.0 * math.sqrt(1.0 / vf), 1) == 3.8)
check("1 深追い注意 ℓ/L ≈ 1e-7（L = 1 m）", 0.5e-7 < lair / 1.0 < 1.5e-7)

check("1 確認問題1.3(4) 1 μm / 0.3 nm ≈ 3.3e3、立方体の中 ≈ 4e10 個", round(1e-6 / 0.3e-9, -2) == 3300 and round((1e-6 / 0.3e-9)**3 / 1e10) == 4)

# ── 第2節 ──
S2 = np.array([[30.0, 10.0, 0], [10.0, 10.0, 0], [0, 0, 0]]); n2 = np.array([1.0, 1.0, 0]) / math.sqrt(2)
t2 = S2 @ n2; sn = t2 @ n2; ss = math.sqrt(t2 @ t2 - sn**2)
check("2 確認問題2.1(1) t ≈ (28.3, 14.1, 0)、σn = 30、せん断 10 MPa", round(t2[0], 1) == 28.3 and round(t2[1], 1) == 14.1 and abs(sn - 30) < 1e-9 and abs(ss - 10) < 1e-9)
ev, evec = np.linalg.eigh(S2[:2, :2]); phi = math.degrees(math.atan2(evec[1, 1], evec[0, 1]))
check("2 確認問題2.1(2) 主応力 20 ± 14.1 ≈ 34.1・5.9 MPa、主軸 22.5°", round(ev[1], 1) == 34.1 and round(ev[0], 1) == 5.9 and abs((phi % 180) - 22.5) < 1e-6)
s1, s2_ = sp.symbols('sigma1 sigma2', real=True)
tv = sp.Matrix([s1, s2_]) / sp.sqrt(2); nv = sp.Matrix([1, 1]) / sp.sqrt(2)
sh = tv - (tv.dot(nv)) * nv
check("2 確認問題2.1(3) 45° の面のせん断は (σ1 − σ2)/2", sp.simplify(sh.dot(sh) - (s1 - s2_)**2 / 4) == 0)
th = sp.symbols('theta', real=True); s0 = sp.symbols('sigma0', positive=True)
tvec = sp.Matrix([s0 * sp.cos(th), 0]); nvec = sp.Matrix([sp.cos(th), sp.sin(th)])
sig_n = sp.simplify(tvec.dot(nvec)); tau2 = sp.simplify(tvec.dot(tvec) - sig_n**2)
check("2 例題 σn = σ0 cos²θ、τ = (σ0/2) sin 2θ、最大は 45° で σ0/2", sp.simplify(sig_n - s0 * sp.cos(th)**2) == 0 and sp.simplify(tau2 - (s0 / 2 * sp.sin(2 * th))**2) == 0)
check("2 確認問題2.2(1)(2) 30°：75・43 MPa、60°：25・43 MPa、120°：43 MPa（30° と同じ）",
      round(100 * math.cos(math.radians(30))**2) == 75 and round(50 * math.sin(math.radians(60))) == 43 and round(100 * math.cos(math.radians(60))**2) == 25
      and round(50 * math.sin(math.radians(120))) == 43 and round(100 * abs(math.cos(math.radians(120)) * math.sin(math.radians(120)))) == 43)
check("2 確認問題2.2(3) 直径 10 mm：A ≈ 7.85e-5 m²、F ≈ 7.9e3 N", round(math.pi * 0.005**2 / 1e-5, 2) == 7.85 and round(1e8 * math.pi * 0.005**2 / 1e3, 1) == 7.9)
check("2 ステップ7 深さ 10 m で ρgh ≈ 9.8e4 Pa（約2気圧）", round(1.00e3 * g * 10 / 1e4, 1) == 9.8 and round((1.013e5 + 1.00e3 * g * 10) / 1.013e5, 1) == 2.0)
hh, HH, WW = sp.symbols('h H W', positive=True)
check("2 確認問題2.3(1)(2) p ≈ 1.41e5 Pa、F = ρgWH²/2 ≈ 7.8e4 N",
      round((1.013e5 + 1.00e3 * g * 4.0) / 1e5, 2) == 1.41 and sp.simplify(sp.integrate(sp.Symbol('rho') * sp.Symbol('g') * hh * WW, (hh, 0, HH)) - sp.Symbol('rho') * sp.Symbol('g') * WW * HH**2 / 2) == 0
      and round(0.5 * 1.00e3 * g * 1.0 * 16 / 1e4, 1) == 7.8)

xq2, yq2 = sp.symbols('x_q y_q', real=True); aq2, rq2 = sp.symbols('a_q rho_q', positive=True)
syx2, sxy2 = sp.symbols('sigma_yx sigma_xy', real=True)
Iq2 = sp.integrate(sp.integrate(rq2 * (xq2**2 + yq2**2), (xq2, -aq2 / 2, aq2 / 2)), (yq2, -aq2 / 2, aq2 / 2))
Mq2 = 2 * (syx2 * aq2) * (aq2 / 2) - 2 * (sxy2 * aq2) * (aq2 / 2)
check("2 確認問題2.1(4) 正方形の慣性モーメント ρa⁴/6、モーメント (σyx − σxy)a²、角加速度 6(σyx − σxy)/(ρa²)",
      sp.simplify(Iq2 - rq2 * aq2**4 / 6) == 0 and sp.simplify(Mq2 - (syx2 - sxy2) * aq2**2) == 0 and sp.simplify(Mq2 / Iq2 - 6 * (syx2 - sxy2) / (rq2 * aq2**2)) == 0)

# ── 第3節 ──
Om = sp.symbols('Omega', positive=True); zs = sp.symbols('z', real=True); rho_s, g_s, p0s = sp.symbols('rho g p0', positive=True)
wx, wy = -Om * ys, Om * xs
check("3 確認問題3.1(1) 剛体回転：∇·v = 0、(v·∇)v = −Ω²(x, y)",
      sp.diff(wx, xs) + sp.diff(wy, ys) == 0 and sp.simplify(wx * sp.diff(wx, xs) + wy * sp.diff(wx, ys) + Om**2 * xs) == 0 and sp.simplify(wx * sp.diff(wy, xs) + wy * sp.diff(wy, ys) + Om**2 * ys) == 0)
pp = p0s + rho_s * Om**2 * (xs**2 + ys**2) / 2 - rho_s * g_s * zs
check("3 ステップ4・確認問題3.1(2) p = p0 + ρΩ²r²/2 − ρgz がオイラー方程式を満たす",
      sp.simplify(-rho_s * Om**2 * xs + sp.diff(pp, xs)) == 0 and sp.simplify(-rho_s * Om**2 * ys + sp.diff(pp, ys)) == 0 and sp.simplify(sp.diff(pp, zs) + rho_s * g_s) == 0)
check("3 例題 Ω = 2π·1.6 ≈ 10、Ω²R²/(2g) ≈ 0.051 m", round(2 * math.pi * 1.6) == 10 and round(10**2 * 0.10**2 / (2 * g), 3) == 0.051)
zz03, RR3, OO3, gg3, rv3 = sp.symbols('z0 R Omega g r', positive=True)
Vol3 = sp.integrate((zz03 + OO3**2 * rv3**2 / (2 * gg3)) * 2 * sp.pi * rv3, (rv3, 0, RR3))
check("3 確認問題3.1(3) 体積 πR²(z0 + Ω²R²/(4g))、Ω = 6.0、R = 0.15 で中心が ≈ 0.021 m 下がる",
      sp.simplify(Vol3 - sp.pi * RR3**2 * (zz03 + OO3**2 * RR3**2 / (4 * gg3))) == 0 and round(6.0**2 * 0.15**2 / (4 * g), 3) == 0.021)
check("3 確認問題3.2(3) tanθ = 2.0/9.81 ≈ 0.204、θ ≈ 11.5°、4.0 m で 0.82 m", round(2.0 / g, 3) == 0.204 and round(math.degrees(math.atan(2.0 / g)), 1) == 11.5 and round(4.0 * 2.0 / g, 2) == 0.82)
kk2 = sp.symbols('k', positive=True)
ps = p0s - rho_s * kk2**2 * (xs**2 + ys**2) / 2
check("3 確認問題3.3(1)(2) p = p0 − ρk²r²/2、p + ρ|v|²/2 = p0",
      sp.simplify(rho_s * kk2**2 * xs + sp.diff(ps, xs)) == 0 and sp.simplify(rho_s * kk2**2 * ys + sp.diff(ps, ys)) == 0 and sp.simplify(ps + rho_s * kk2**2 * (xs**2 + ys**2) / 2 - p0s) == 0)
check("3 確認問題3.3(3) ρk²r²/2 = 500 Pa", abs(1.0e3 * 2.0**2 * 0.50**2 / 2 - 500) < 1e-9)

# ── 第4節 ──
vs_, ss_ = sp.symbols('v s', positive=True)
check("4 例題 ベンチュリ：A1/A2 = 4、v1 = √(2·3000/(1000·15)) ≈ 0.63 m/s、Q ≈ 4.9e-3 m³/s（表示の 0.63 で）",
      (10 / 5.0)**2 == 4 and round(math.sqrt(2 * 3.0e3 / (1.00e3 * 15)), 2) == 0.63 and round(math.pi * 0.050**2 * 0.63 / 1e-3, 1) == 4.9)
check("4 確認問題4.1(1)(3) v ≈ 4.4 m/s、T = (A/a)√(2h0/g) ≈ 2.3e3 s（約38分）",
      round(math.sqrt(2 * g * 1.0), 1) == 4.4 and round(0.50 / 1.0e-4 * math.sqrt(2 * 1.0 / g) / 1e3, 1) == 2.3 and round(0.50 / 1.0e-4 * math.sqrt(2 * 1.0 / g) / 60) == 38)
hh_, tt_ = sp.symbols('h t', positive=True); aA, h0_ = sp.symbols('alpha h0', positive=True)
hsol = (sp.sqrt(h0_) - aA * sp.sqrt(2 * sp.Symbol('g', positive=True)) * tt_ / 2)**2
check("4 確認問題4.1(2)(3) h(t) = (√h0 − (a/A)√(2g) t/2)² が dh/dt = −(a/A)√(2gh) を満たす（√h > 0 の範囲）",
      sp.simplify((sp.diff(hsol, tt_) + aA * sp.sqrt(2 * sp.Symbol('g', positive=True)) * (sp.sqrt(h0_) - aA * sp.sqrt(2 * sp.Symbol('g', positive=True)) * tt_ / 2))) == 0)
check("4 確認問題4.2(2)(3) v = √(2·500/1.2) ≈ 29 m/s ≈ 104 km/h；0.3·343 ≈ 1.0e2 m/s で Δp ≈ 6e3 Pa（約6%）",
      round(math.sqrt(2 * 500 / 1.2)) == 29 and round(math.sqrt(2 * 500 / 1.2) * 3.6) == 104 and round(0.3 * 343, -1) == 100 and round(0.5 * 1.2 * 1.0e2**2 / 1e3) == 6)
vsy = math.sqrt(2 * g * 0.50)
check("4 確認問題4.3 v ≈ 3.1 m/s、頂上 p ≈ 8.7e4 Pa、圧力0の高さ ≈ 9.8 m",
      round(vsy, 1) == 3.1 and round((1.013e5 - 1.00e3 * g * 1.0 - 0.5 * 1.00e3 * vsy**2) / 1e4, 1) == 8.7 and round(1.013e5 / (1.00e3 * g) - 0.50, 1) == 9.8)

# ── 第5節 ──
Kv, gam = sp.symbols('K gamma', positive=True)
def curlz(vx_, vy_):
    return sp.simplify(sp.diff(vy_, xs) - sp.diff(vx_, ys))
check("5 ステップ2・確認問題5.1(1) 剛体回転 2Ω、ずれる流れ −γ、点渦 0（原点以外）",
      curlz(-Om * ys, Om * xs) == 2 * Om and curlz(gam * ys, 0) == -gam and curlz(-Kv * ys / (xs**2 + ys**2), Kv * xs / (xs**2 + ys**2)) == 0)
phi_ = sp.symbols('phi', real=True); rr_ = sp.symbols('r', positive=True)
xc, yc = rr_ * sp.cos(phi_), rr_ * sp.sin(phi_)
integrand = (-Kv * yc / rr_**2) * sp.diff(xc, phi_) + (Kv * xc / rr_**2) * sp.diff(yc, phi_)
check("5 ステップ3 点渦：半径 r の円の循環 = 2πK = Γ（r によらない）", sp.simplify(sp.integrate(integrand, (phi_, 0, 2 * sp.pi)) - 2 * sp.pi * Kv) == 0)
A5, B5 = sp.symbols('A B', real=True)
fac5 = A5 + B5 / (xs**2 + ys**2)
circ5 = sp.integrate(sp.simplify((-fac5 * ys).subs({xs: xc, ys: yc}) * sp.diff(xc, phi_) + (fac5 * xs).subs({xs: xc, ys: yc}) * sp.diff(yc, phi_)), (phi_, 0, 2 * sp.pi))
check("5 確認問題5.1(2)(3) v = (A + B/r²)(−y, x)：ω_z = 2A（原点以外）、円の循環 2A·πr² + 2πB",
      curlz(-fac5 * ys, fac5 * xs) == 2 * A5 and sp.simplify(circ5 - (2 * A5 * sp.pi * rr_**2 + 2 * sp.pi * B5)) == 0)
Gm, aa_ = sp.symbols('Gamma a', positive=True)
vin = Gm * rr_ / (2 * sp.pi * aa_**2); vout = Gm / (2 * sp.pi * rr_); vmax = Gm / (2 * sp.pi * aa_)
check("5 確認問題5.2(1) 芯の渦度 Γ/(πa²)、流束 Γ", sp.simplify(2 * vin / rr_ - Gm / (sp.pi * aa_**2)) == 0 and sp.simplify(Gm / (sp.pi * aa_**2) * sp.pi * aa_**2 - Gm) == 0)
dp_out = sp.integrate(rho_s * vout**2 / rr_, (rr_, aa_, sp.oo)); dp_in = sp.integrate(rho_s * vin**2 / rr_, (rr_, 0, aa_))
check("5 例題・確認問題5.2(2) ランキン渦：外で ρv²max/2、芯の中で ρv²max/2、合わせて ρv²max",
      sp.simplify(dp_out - rho_s * vmax**2 / 2) == 0 and sp.simplify(dp_in - rho_s * vmax**2 / 2) == 0)
check("5 例題 a = 50 m、vmax = 50 m/s：Γ ≈ 1.6e4 m²/s、渦度 2.0 /s、ρv² = 3.0e3 Pa",
      round(2 * math.pi * 50 * 50 / 1e4, 1) == 1.6 and abs(2 * 50 / 50 - 2.0) < 1e-12 and abs(1.2 * 50**2 - 3.0e3) < 1e-9)
check("5 確認問題5.2(3) v ∝ 1/r：0.20 × 5 = 1.0 m/s", abs(0.20 * 5.0 / 1.0 - 1.0) < 1e-12)
fx, fy, fz = [sp.Function(n)(xs, ys, zs) for n in ('vx', 'vy', 'vz')]
om_ = (sp.diff(fz, ys) - sp.diff(fy, zs), sp.diff(fx, zs) - sp.diff(fz, xs), sp.diff(fy, xs) - sp.diff(fx, ys))
v2h = (fx**2 + fy**2 + fz**2) / 2
lhs_x = fx * sp.diff(fx, xs) + fy * sp.diff(fx, ys) + fz * sp.diff(fx, zs)
rhs_x = sp.diff(v2h, xs) - (fy * om_[2] - fz * om_[1])
check("5 確認問題5.3(1) (v·∇)v = ∇(v²/2) − v × ω（x 成分）", sp.simplify(lhs_x - rhs_x) == 0)

# ── 第6節 ──
U6, a6, G6, al6 = sp.symbols('U a Gamma alpha', positive=True)
th6 = sp.symbols('theta', real=True)
z6 = a6 * sp.exp(sp.I * th6)
w0 = U6 * (1 - a6**2 / z6**2)  # v_x − i v_y（循環なし）
check("6 ステップ3・確認問題6.1(1) 表面で v_x − i v_y = 2iU sinθ e^{−iθ}、|v| = 2U|sinθ|",
      sp.simplify(sp.expand_complex(w0 - 2 * sp.I * U6 * sp.sin(th6) * sp.exp(-sp.I * th6))) == 0
      and sp.simplify(sp.expand_complex(w0 * sp.conjugate(w0)) - 4 * U6**2 * sp.sin(th6)**2) == 0)
# 速度が接線の向き：v·r̂ = Re[(v_x + i v_y) e^{−iθ}] = 0
check("6 確認問題6.1(1) 速度は接線の向き（半径の向きの成分 0）", sp.simplify(sp.re(sp.expand_complex(sp.conjugate(w0) * sp.exp(-sp.I * th6)))) == 0)
Phi_c = U6 * (z6 + a6**2 / z6)
check("6 ステップ3 円の上で Φ = 2Ua cosθ（ψ = 0）", sp.simplify(sp.expand_complex(Phi_c - 2 * U6 * a6 * sp.cos(th6))) == 0)
pinf = sp.symbols('p_inf', real=True)
p_cyl = pinf + rho_s * U6**2 / 2 * (1 - 4 * sp.sin(th6)**2)
Fx0 = -sp.integrate(p_cyl * sp.cos(th6) * a6, (th6, 0, 2 * sp.pi)); Fy0 = -sp.integrate(p_cyl * sp.sin(th6) * a6, (th6, 0, 2 * sp.pi))
check("6 ステップ4 循環なし：F_x = F_y = 0（ダランベールのパラドックス）", sp.simplify(Fx0) == 0 and sp.simplify(Fy0) == 0)
check("6 確認問題6.1(2) C_p = 0 は sinθ = ±1/2（θ = ±30°、±150°）",
      all(abs(1 - 4 * math.sin(math.radians(t))**2) < 1e-12 for t in (30, -30, 150, -150)))
check("6 確認問題6.1(3) 2ρU² = 2.4e2 Pa", abs(2 * 1.2 * 10**2 - 2.4e2) < 1e-9)
w1 = w0 + sp.I * G6 / (2 * sp.pi * z6)
V6 = 2 * U6 * sp.sin(th6) + G6 / (2 * sp.pi * a6)
check("6 ステップ5 循環あり：v_x − i v_y = i V e^{−iθ}、V = 2U sinθ + Γ/(2πa)", sp.simplify(sp.expand_complex(w1 - sp.I * V6 * sp.exp(-sp.I * th6))) == 0)
# −i e^{iθ} は時計回りの接線：θ = π/2 で (1, 0)
check("6 ステップ5 −i e^{iθ} は時計回りの接線（真上で右向き）", sp.simplify(-sp.I * sp.exp(sp.I * sp.pi / 2) - 1) == 0)
# 渦 i(Γ/2π) log z は時計回り：点 (r, 0) で下向き
xx6 = sp.symbols('x', positive=True)
wv = sp.I * G6 / (2 * sp.pi * xx6)
check("6 ステップ5 渦 i(Γ/2π)log z は時計回り（(r, 0) で v_y = −Γ/(2πr)）", sp.simplify(-sp.im(wv) + G6 / (2 * sp.pi * xx6)) == 0 and sp.re(wv) == 0)
p_circ = pinf + rho_s * U6**2 / 2 - rho_s * V6**2 / 2
Fx1 = -sp.integrate(sp.expand(p_circ * sp.cos(th6) * a6), (th6, 0, 2 * sp.pi)); Fy1 = -sp.integrate(sp.expand(p_circ * sp.sin(th6) * a6), (th6, 0, 2 * sp.pi))
check("6 ステップ6・確認問題6.2(2) F_x = 0、F_y = ρUΓ", sp.simplify(Fx1) == 0 and sp.simplify(Fy1 - rho_s * U6 * G6) == 0)
check("6 ステップ6 V² の展開", sp.simplify(sp.expand(V6**2) - (4 * U6**2 * sp.sin(th6)**2 + 2 * U6 * G6 / (sp.pi * a6) * sp.sin(th6) + G6**2 / (4 * sp.pi**2 * a6**2))) == 0)
check("6 確認問題6.2(1) Γ = 2πaU：sinθ = −1/2（−30°、−150°）、Γ = 4πaU：sinθ = −1（−90°）",
      abs(math.sin(math.radians(-30)) + 2 * math.pi / (4 * math.pi)) < 1e-12 and abs(math.sin(math.radians(-150)) + 0.5) < 1e-12 and abs(-1 + 4 * math.pi / (4 * math.pi)) < 1e-12)
check("6 確認問題6.2(3) 1.2 × 5.0 × 3.0 = 18 N/m、× 2.0 m = 36 N", abs(1.2 * 5.0 * 3.0 - 18) < 1e-9 and abs(18 * 2.0 - 36) < 1e-9)
ze = a6 * sp.exp(sp.I * th6)
check("6 ステップ7・確認問題6.3(1) ジューコフスキーの変換：円 → 2a cosθ", sp.simplify(sp.expand_complex(ze + a6**2 / ze - 2 * a6 * sp.cos(th6))) == 0)
Phi_p = U6 * (ze * sp.exp(-sp.I * al6) + a6**2 * sp.exp(sp.I * al6) / ze)
check("6 ステップ8 円の上で U(ζe^{−iα} + a²e^{iα}/ζ) = 2Ua cos(θ − α)", sp.simplify(sp.expand_complex(Phi_p - 2 * U6 * a6 * sp.cos(th6 - al6))) == 0)
zz = sp.symbols('zeta')
dPhi = U6 * (sp.exp(-sp.I * al6) - a6**2 * sp.exp(sp.I * al6) / zz**2) + sp.I * G6 / (2 * sp.pi * zz)
Gk = sp.solve(sp.expand_complex(dPhi.subs(zz, a6)), G6)
check("6 ステップ8 クッタの条件：Γ = 4πaU sinα（c = 4a で πcU sinα）", len(Gk) == 1 and sp.simplify(Gk[0] - 4 * sp.pi * a6 * U6 * sp.sin(al6)) == 0)
lead = sp.simplify(sp.expand_complex(dPhi.subs(zz, -a6).subs(G6, 4 * sp.pi * a6 * U6 * sp.sin(al6))))
check("6 確認問題6.3(2) 前の縁：dΦ/dζ = −4iU sinα（≠ 0）", sp.simplify(lead + 4 * sp.I * U6 * sp.sin(al6)) == 0)
cL = 2 * (sp.pi * rho_s * U6**2 * 4 * a6 * sp.sin(al6)) / (rho_s * U6**2 * 4 * a6)
check("6 ステップ8 C_L = 2π sinα", sp.simplify(cL - 2 * sp.pi * sp.sin(al6)) == 0)
# 前のよどみ点：ζ 平面で V = 2U[sin(θ − α) + sin α] = 0 → θ = 0、π + 2α。z = 2a cos(π + 2α) = −2a cos 2α
al10 = math.radians(10)
check("6 図6.2 前のよどみ点 θ = π + 2α で V = 0、z = −2a cos2α ≈ −1.88a（前の縁 −2a の少し後ろ）",
      abs(math.sin(math.pi + 2 * al10 - al10) + math.sin(al10)) < 1e-12 and abs(2 * math.cos(math.pi + 2 * al10) + 1.879) < 1e-3)
Gex = math.pi * 1.5 * 50 * math.sin(math.radians(4))
check("6 例題 Γ ≈ 16.4 m²/s、L = 1.2 × 50 × 16.4 ≈ 9.8e2 N/m、×11 m ≈ 1.1e4 N、質量 ≈ 1.1e3 kg",
      round(Gex, 1) == 16.4 and round(1.2 * 50 * 16.4, -1) == 980 and round(1.2 * 50 * Gex * 11, -3) == 11000 and round(1.2 * 50 * Gex * 11 / 9.81, -2) == 1100)
sa = 300 * 9.81 / 15 / (math.pi * 1.2 * 25**2 * 1.0)
check("6 確認問題6.3(3) 300 × 9.81 ≈ 2.94e3 N、196 N/m、sinα = 0.083、α ≈ 4.8°", round(300 * 9.81, -1) == 2940 and round(300 * 9.81 / 15) == 196 and round(sa, 3) == 0.083 and round(math.degrees(math.asin(sa)), 1) == 4.8)

# ── 第7節 ──
x7, y7, z7, t7 = sp.symbols('x y z t', real=True)
gm7, Om7, k7, eta7, U7, h7, nu7 = sp.symbols('gamma Omega k eta U h nu', positive=True)
def grad_parts(vv):
    X = (x7, y7, z7)
    J = sp.Matrix(3, 3, lambda i, j: sp.diff(vv[i], X[j]))
    return (J + J.T) / 2, (J - J.T) / 2
e_s, r_s = grad_parts((gm7 * y7, 0, 0))
om_s = sp.diff(0, x7) - sp.diff(gm7 * y7, y7)
check("7 確認問題7.1(1) ずれる流れ：e_xy = γ/2、r_yx = −γ/2 = ω_z/2、σ'_xy = ηγ",
      e_s[0, 1] == gm7 / 2 and r_s[1, 0] == -gm7 / 2 and sp.simplify(r_s[1, 0] - om_s / 2) == 0 and 2 * eta7 * e_s[0, 1] == eta7 * gm7)
e_r, r_r = grad_parts((-Om7 * y7, Om7 * x7, 0))
check("7 ステップ2・確認問題7.1(2) 剛体回転：e_ij はすべて0、r_yx = Ω = ω_z/2", e_r == sp.zeros(3, 3) and r_r[1, 0] == Om7)
e_k, r_k = grad_parts((k7 * x7, -k7 * y7, 0))
check("7 確認問題7.1(3) よどみ点の流れ：e_xx = k、e_yy = −k、σ'_xx = 2ηk、渦度0",
      e_k[0, 0] == k7 and e_k[1, 1] == -k7 and e_k[0, 1] == 0 and r_k == sp.zeros(3, 3))
A7, B7, e1, e2, e3 = sp.symbols('A B e1 e2 e3', real=True)
check("7 ステップ3 A e1 + B(e2 + e3) = (A − B)e1 + B(e1 + e2 + e3)", sp.expand(A7 * e1 + B7 * (e2 + e3) - ((A7 - B7) * e1 + B7 * (e1 + e2 + e3))) == 0)
V = [sp.Function(n)(x7, y7, z7) for n in ('vx', 'vy', 'vz')]
P7 = sp.Function('p')(x7, y7, z7)
X7 = (x7, y7, z7)
sig = sp.Matrix(3, 3, lambda i, j: -P7 * (1 if i == j else 0) + eta7 * (sp.diff(V[i], X7[j]) + sp.diff(V[j], X7[i])))
fx = sum(sp.diff(sig[0, j], X7[j]) for j in range(3))
lap = lambda f: sum(sp.diff(f, q, 2) for q in X7)
divv = sum(sp.diff(V[j], X7[j]) for j in range(3))
check("7 ステップ4・確認問題7.2(1) f_x = −∂p/∂x + η∇²v_x + η ∂(∇·v)/∂x", sp.simplify(fx - (-sp.diff(P7, x7) + eta7 * lap(V[0]) + eta7 * sp.diff(divv, x7))) == 0)
check("7 確認問題7.2(2) v = (kx, −ky, 0) で ∇²v = 0", lap(k7 * x7) == 0 and lap(-k7 * y7) == 0)
uc = U7 * y7 / h7
check("7 ステップ5 クエット流 u = Uy/h：η u'' = 0、u(0) = 0、u(h) = U、σ_xy = ηU/h",
      sp.diff(uc, y7, 2) == 0 and uc.subs(y7, 0) == 0 and uc.subs(y7, h7) == U7 and sp.simplify(eta7 * sp.diff(uc, y7) - eta7 * U7 / h7) == 0)
check("7 例題 油の膜：0.10 × 2.0 / 1.0e-4 = 2.0e3 Pa、力 20 N、仕事率 40 W",
      abs(0.10 * 2.0 / 1.0e-4 - 2.0e3) < 1e-6 and abs(2.0e3 * 0.010 - 20) < 1e-9 and abs(20 * 2.0 - 40) < 1e-9)
check("7 式を読む 動粘性率：空気 1.8e-5/1.2 = 1.5e-5、水 1.0e-3/1.0e3 = 1.0e-6 m²/s",
      abs(1.8e-5 / 1.2 - 1.5e-5) < 1e-12 and abs(1.0e-3 / 1.0e3 - 1.0e-6) < 1e-15)
check("7 ステップ6 √(νt)：水 1 秒で 1.0 mm、空気で約 4 mm", abs(math.sqrt(1.0e-6) - 1.0e-3) < 1e-12 and round(math.sqrt(1.5e-5) * 1e3) == 4)
sS = sp.symbols('s', positive=True)
Fs = sp.erfc(sS / 2)
check("7 ステップ6・確認問題7.3(2) F'' + (s/2)F' = 0 を erfc(s/2) が満たす（F(0) = 1）",
      sp.simplify(sp.diff(Fs, sS, 2) + sS / 2 * sp.diff(Fs, sS)) == 0 and Fs.subs(sS, 0) == 1)
yy7, tt7 = sp.symbols('y t', positive=True)
Fu = sp.Function('F')
u_sim = U7 * Fu(yy7 / sp.sqrt(nu7 * tt7))
res = sp.simplify((sp.diff(u_sim, tt7) - nu7 * sp.diff(u_sim, yy7, 2)) * tt7 / U7)
ss_ = yy7 / sp.sqrt(nu7 * tt7)
check("7 確認問題7.3(2) u = U F(y/√(νt)) を入れると −(s/2)F' − F'' の形", sp.simplify(res + (ss_ / 2 * sp.Subs(sp.Derivative(Fu(sS), sS), sS, ss_).doit() + sp.Subs(sp.Derivative(Fu(sS), sS, 2), sS, ss_).doit())) == 0)
def erfc_as(x):
    t = 1 / (1 + 0.3275911 * x)
    return t * (0.254829592 + t * (-0.284496736 + t * (1.421413741 + t * (-1.453152027 + t * 1.061405429)))) * math.exp(-x * x)
check("7 図7.2 erfc の近似（A&S 7.1.26）の誤差 < 2e-7", max(abs(erfc_as(i / 100) - math.erfc(i / 100)) for i in range(0, 801)) < 2e-7)
vx2, vy2 = sp.Function('vx')(x7, y7), sp.Function('vy')(x7, y7)
cx = vx2 * sp.diff(vx2, x7) + vy2 * sp.diff(vx2, y7)
cy = vx2 * sp.diff(vy2, x7) + vy2 * sp.diff(vy2, y7)
omz = sp.diff(vy2, x7) - sp.diff(vx2, y7)
lhs7 = sp.diff(cy, x7) - sp.diff(cx, y7)
rhs7 = vx2 * sp.diff(omz, x7) + vy2 * sp.diff(omz, y7) + (sp.diff(vx2, x7) + sp.diff(vy2, y7)) * omz
check("7 ステップ7・確認問題7.3(1) 平面の流れ：渦度の式の運ばれる項 = (v·∇)ω + (∇·v)ω", sp.simplify(sp.expand(lhs7 - rhs7)) == 0)
check("7 ステップ7 ∂x(粘性 y 成分) − ∂y(粘性 x 成分) = ν∇²ω", sp.simplify(sp.diff(lap(vy2), x7) - sp.diff(lap(vx2), y7) - lap(omz)) == 0)
yy7, hh7, UU7 = sp.symbols('y h U', positive=True)
uu7 = UU7 * (2 * yy7 / hh7 - 1)
check("7 確認問題7.2(3) u = U(2y/h − 1)（u(0) = −U、u(h) = U）、σ = 2ηU/h = 5.6e2 Pa、× 0.040 m² ≈ 22 N",
      uu7.subs(yy7, 0) == -UU7 and uu7.subs(yy7, hh7) == UU7 and sp.simplify(sp.diff(uu7, yy7) - 2 * UU7 / hh7) == 0
      and abs(2 * 1.4 * 0.10 / 5.0e-4 - 560) < 1e-9 and round(560 * 0.040) == 22)
check("7 確認問題7.3(3) L²/ν：水 1.0e2 s、空気 ≈ 6.7 s", abs(1.0e-4 / 1.0e-6 - 100) < 1e-9 and round(1.0e-4 / 1.5e-5, 1) == 6.7)

# ── 第8節 ──
def cd_m(re):
    x = re / 263000
    return 24 / re + 2.6 * (re / 5) / (1 + (re / 5)**1.52) + 0.411 * x**-7.94 / (1 + x**-8) + 0.25 * (re / 1e6) / (1 + re / 1e6)
re_tab = [2e-6 * 2e-5 / 1e-6, 2e-5 * 1e-2 / 1.5e-5, 2e-3 * 6 / 1.5e-5, 0.07 * 40 / 1.5e-5, 4 * 30 / 1.5e-5]
check("8 表の値（桁）：4e-5、1.3e-2、8.0e2、1.9e5、8.0e6",
      abs(re_tab[0] - 4e-5) < 1e-12 and abs(re_tab[1] - 0.0133) < 1e-3 and abs(re_tab[2] - 800) < 1e-6 and abs(re_tab[3] - 1.87e5) < 1e3 and abs(re_tab[4] - 8e6) < 1)
check("8 表 霧の粒（20 μm）の終端速度 ≈ 1 cm/s（ストークス）", round(1000 * 9.81 * (2e-5)**2 / (18 * 1.8e-5), 3) == 0.012)
Us, Ls, nus, t8 = sp.symbols('U L nu t', positive=True)
check("8 ステップ2 粘性の項の係数 (νU/L²)/(U²/L) = ν/(UL) = 1/Re", sp.simplify((nus * Us / Ls**2) / (Us**2 / Ls) - nus / (Us * Ls)) == 0)
check("8 例題（自動車）Re = 8.0e6、空気なら 300 m/s、水なら 20 m/s",
      abs(30 * 4.0 / 1.5e-5 - 8.0e6) < 1 and abs(8.0e6 * 1.5e-5 / 0.40 - 300) < 1e-6 and abs(8.0e6 * 1.0e-6 / 0.40 - 20) < 1e-9)
a8, b8, c8, e8 = sp.symbols('a b c e')
sol8 = sp.solve([a8 + e8, -b8 - e8, -3 * a8 + b8 + c8 - e8], [a8, b8, c8], dict=True)[0]
check("8 ステップ3 次元解析：a = b = c = −e（Re の何乗かだけ）", sol8[a8] == -e8 and sol8[b8] == -e8 and sol8[c8] == -e8)
etas, ds, rhos = sp.symbols('eta d rho', positive=True)
CD_st = (3 * sp.pi * etas * Us * ds) / (sp.Rational(1, 2) * rhos * Us**2 * sp.pi * ds**2 / 4)
check("8 ステップ4・確認問題8.3(1) F = 3πηUd なら C_D = 24/Re", sp.simplify(CD_st - 24 * etas / (rhos * Us * ds)) == 0)
check("8 図8.1 近似式：C_D(1e4) ≈ 0.4、C_D(1e5) ≈ 0.4〜0.5、C_D(5e5) ≈ 0.1、C_D(0.1) ≈ 24/Re",
      0.35 < cd_m(1e4) < 0.5 and 0.38 < cd_m(1e5) < 0.5 and cd_m(5e5) < 0.12 and abs(cd_m(0.1) / 240 - 1) < 0.05)
A_pp = math.pi * 0.020**2
U_pp = math.sqrt(2 * 2.7e-3 * 9.81 / (0.45 * 1.2 * A_pp))
check("8 例題（卓球）A = 1.26e-3 m²、U ≈ 8.8 m/s、Re ≈ 2.3e4", round(A_pp * 1e3, 2) == 1.26 and round(U_pp, 1) == 8.8 and round(8.8 * 0.040 / 1.5e-5, -3) == 23000)
check("8 確認問題8.1(1)〜(3) 2.5e-2、5.0e4、2.0e4", abs(5.0e-4 * 5.0e-5 / 1.0e-6 - 2.5e-2) < 1e-12 and abs(1.5 * 0.50 / 1.5e-5 - 5.0e4) < 1e-6 and abs(1.0 * 0.020 / 1.0e-6 - 2.0e4) < 1e-6)
dp_real = 1.0e5 * (1.2 * 60**2) / (1.0e3 * 40**2)
check("8 確認問題8.2 模型 40 m/s、本物の圧力差 2.7e2 Pa、揚力 ≈ 8.1e3 N（約 830 kg）",
      abs(8.0e6 * 1.0e-6 / 0.20 - 40) < 1e-9 and round(dp_real) == 270 and round(dp_real * 30, -2) == 8100 and round(dp_real * 30 / 9.81, -1) == 830)
U_rain = math.sqrt(4 * 1.0e3 * 9.81 * 2.0e-3 / (3 * 0.60 * 1.2))
check("8 表 雨粒 2 mm・6 m/s（C_D ≈ 0.6 なら U ≈ 6.0 m/s）、Re ≈ 8e2", round(U_rain, 1) == 6.0 and round(U_rain * 2.0e-3 / 1.5e-5, -2) == 800)
LL8, nn8, tt8, U8 = sp.symbols('L nu tau U', positive=True)
check("8 確認問題8.1(4) 比 (U/τ)/(νU/L²) = L²/(ντ)、水で τ = 0.010 s なら √(ντ) = 1.0e-4 m",
      sp.simplify((U8 / tt8) / (nn8 * U8 / LL8**2) - LL8**2 / (nn8 * tt8)) == 0 and abs(math.sqrt(1.0e-6 * 0.010) - 1.0e-4) < 1e-12)
U_stk = 1.0e3 * 9.81 * (2.0e-3)**2 / (18 * 1.8e-5)
check("8 確認問題8.3(3) 3πηUd = mg なら U ≈ 1.2e2 m/s（6 m/s の約20倍）、6 m/s で Re ≈ 8e2、24/Re = 0.03、0.5/0.03 ≈ 17",
      round(U_stk, -1) == 120 and round(U_stk / 6) == 20 and round(6 * 2.0e-3 / 1.5e-5, -2) == 800 and abs(24 / 800 - 0.03) < 1e-12 and round(0.5 / 0.03) == 17)

# ── 第9節 ──
s9, a9, G9, eta9, U9 = sp.symbols('s a G eta U', positive=True)
w9 = G9 * (a9**2 - s9**2) / (4 * eta9)
check("9 ステップ1・2 ポアズイユ流：(1/s)(s w')' = −G/η、w(a) = 0、軸でなめらか",
      sp.simplify(sp.diff(s9 * sp.diff(w9, s9), s9) / s9 + G9 / eta9) == 0 and w9.subs(s9, a9) == 0 and sp.diff(w9, s9).subs(s9, 0) == 0)
Q9 = sp.integrate(w9 * 2 * sp.pi * s9, (s9, 0, a9))
check("9 定義・確認問題9.1(1) Q = πGa⁴/(8η)、平均の速さ = 軸の速さの半分",
      sp.simplify(Q9 - sp.pi * G9 * a9**4 / (8 * eta9)) == 0 and sp.simplify(Q9 / (sp.pi * a9**2) - w9.subs(s9, 0) / 2) == 0)
L9 = sp.symbols('L', positive=True)
tau_w = eta9 * sp.Abs(sp.diff(w9, s9).subs(s9, a9))
check("9 確認問題9.1(2) 壁の応力 Ga/2、2πaL × Ga/2 = πa²GL（つり合い）", sp.simplify(tau_w - G9 * a9 / 2) == 0 and sp.simplify(2 * sp.pi * a9 * L9 * tau_w - sp.pi * a9**2 * G9 * L9) == 0)
check("9 確認問題9.1(3) 1/0.90⁴ ≈ 1.5", round(1 / 0.90**4, 1) == 1.5)
dp_n = 8 * 1.0e-3 * 0.030 * 1.0e-7 / (math.pi * (2.5e-4)**4)
vm_n = 1.0e-7 / (math.pi * (2.5e-4)**2)
check("9 例題（注射針）Δp ≈ 2.0e3 Pa、平均 ≈ 0.51 m/s、Re ≈ 2.5e2", round(dp_n, -2) == 2000 and round(vm_n, 2) == 0.51 and round(vm_n * 5.0e-4 / 1.0e-6, -1) == 250)
X9 = sp.symbols('x y z', real=True)
x_, y_, z_ = X9
r_ = sp.sqrt(x_**2 + y_**2 + z_**2)
rv = sp.Matrix([x_, y_, z_]); zh = sp.Matrix([0, 0, 1])
pinf9 = sp.symbols('p_inf', real=True)
vS = zh / r_ + z_ * rv / r_**3
vD = zh / r_**3 - 3 * z_ * rv / r_**5
v9 = U9 * zh - sp.Rational(3, 4) * a9 * U9 * vS - a9**3 * U9 / 4 * vD
p9 = pinf9 - sp.Rational(3, 2) * eta9 * a9 * U9 * z_ / r_**3
lap9 = lambda f: sum(sp.diff(f, q, 2) for q in X9)
res_ns = [sp.simplify(eta9 * lap9(v9[i]) - sp.diff(p9, X9[i])) for i in range(3)]
div9 = sp.simplify(sum(sp.diff(v9[i], X9[i]) for i in range(3)))
check("9 ステップ3・4 ストークスの解：η∇²v = ∇p、∇·v = 0", all(rr == 0 for rr in res_ns) and div9 == 0)
check("9 ステップ4 D = ∇(z/r³)、∇²S = 2∇(z/r³)",
      all(sp.simplify(vD[i] - sp.diff(z_ / r_**3, X9[i])) == 0 for i in range(3)) and all(sp.simplify(lap9(vS[i]) - 2 * sp.diff(z_ / r_**3, X9[i])) == 0 for i in range(3)))
# 表面 r = a の点で、v = 0 と、表面の力 t = −p∞ n + (3ηU/2a) ẑ を数値の点で確かめる
vals = {a9: 1.3, U9: 0.7, eta9: 2.1, pinf9: 5.0}
ok9 = True
for (th_, ph_) in ((0.3, 0.2), (1.1, 2.0), (2.5, 4.0)):
    pt = {x_: 1.3 * math.sin(th_) * math.cos(ph_), y_: 1.3 * math.sin(th_) * math.sin(ph_), z_: 1.3 * math.cos(th_)}
    nn = [pt[x_] / 1.3, pt[y_] / 1.3, pt[z_] / 1.3]
    vv = [float(v9[i].subs(vals).subs(pt)) for i in range(3)]
    sig = [[float((-(p9 if i == j else 0) + eta9 * (sp.diff(v9[i], X9[j]) + sp.diff(v9[j], X9[i]))).subs(vals).subs(pt)) for j in range(3)] for i in range(3)]
    tt = [sum(sig[i][j] * nn[j] for j in range(3)) for i in range(3)]
    expect = [-5.0 * nn[0], -5.0 * nn[1], -5.0 * nn[2] + 3 * 2.1 * 0.7 / (2 * 1.3)]
    ok9 = ok9 and max(abs(q) for q in vv) < 1e-12 and max(abs(tt[i] - expect[i]) for i in range(3)) < 1e-9
check("9 ステップ3・5 表面で v = 0、表面の力 t = −p∞n + (3ηU/2a)ẑ（3点で）", ok9)
check("9 ステップ5・定義 力 = (3ηU/2a) × 4πa² = 6πηaU、圧力 2πηaU + 粘性 4πηaU",
      sp.simplify(3 * eta9 * U9 / (2 * a9) * 4 * sp.pi * a9**2 - 6 * sp.pi * eta9 * a9 * U9) == 0
      and sp.simplify(3 * eta9 * U9 / (2 * a9) * 4 * sp.pi * a9**2 / 3 - 2 * sp.pi * eta9 * a9 * U9) == 0
      and sp.simplify(3 * eta9 * U9 / (2 * a9) * (4 * sp.pi * a9**2 - 4 * sp.pi * a9**2 / 3) - 4 * sp.pi * eta9 * a9 * U9) == 0)
th9, ph9 = sp.symbols('theta phi', real=True)
nz = sp.cos(th9); nx = sp.sin(th9) * sp.cos(ph9)
Ixx = sp.integrate(sp.integrate(nx * nx * sp.sin(th9), (ph9, 0, 2 * sp.pi)), (th9, 0, sp.pi))
Ixz = sp.integrate(sp.integrate(nx * nz * sp.sin(th9), (ph9, 0, 2 * sp.pi)), (th9, 0, sp.pi))
check("9 確認問題9.2(1) ∮ n_i n_j dS = (4πa²/3)δ_ij（単位球で 4π/3、0）", sp.simplify(Ixx - 4 * sp.pi / 3) == 0 and Ixz == 0)
U_fog = 2 * 1.0e3 * 9.81 * (1.0e-5)**2 / (9 * 1.8e-5)
check("9 例題（霧）U ≈ 1.2e-2 m/s、Re ≈ 1.6e-2", round(U_fog, 3) == 0.012 and round(1.2e-2 * 2.0e-5 / 1.5e-5, 3) == 0.016)
U_sand = 2 * 1.6e3 * 9.81 * (2.0e-5)**2 / (9 * 1.0e-3)
check("9 確認問題9.2(3) 砂粒 U ≈ 1.4e-3 m/s、Re ≈ 5.6e-2", round(U_sand, 4) == 0.0014 and round(1.4e-3 * 4.0e-5 / 1.0e-6, 3) == 0.056)
d_air = 5.0 * math.sqrt(1.5e-5 * 0.30 / 5.0); d_w = 5.0 * math.sqrt(1.0e-6 * 0.050 / 5.0)
check("9 例題（板）Re_x = 1.0e5、δ ≈ 4.7e-3 m（1.6%）、確認問題9.3(2) 水 5.0 cm：Re_x = 2.5e5、δ ≈ 5.0e-4 m（どれも 5e5 より小さく層流の範囲）",
      abs(5.0 * 0.30 / 1.5e-5 - 1.0e5) < 1e-6 and round(d_air, 4) == 0.0047 and round(d_air / 0.30 * 100, 1) == 1.6 and abs(5.0 * 0.050 / 1.0e-6 - 2.5e5) < 1e-6 and round(d_w * 1e4, 1) == 5.0 and 1.0e5 < 5e5 and 2.5e5 < 5e5)
check("9 確認問題9.3(3) δ ∝ U^(−1/2)：4倍で 1/2", abs((1 / 4)**0.5 - 0.5) < 1e-12)

# ── 第10節 ──
check("10 確認問題10.1(1)(2) 2000×1e-6/0.020 = 0.10 m/s、1.0×0.010/1e-6 = 1.0e4",
      abs(2000 * 1.0e-6 / 0.020 - 0.10) < 1e-12 and abs(1.0 * 0.010 / 1.0e-6 - 1.0e4) < 1e-6)
aa, bb = sp.symbols('a b')
# [ε] = L²T⁻³、[ν] = L²T⁻¹：ν^p ε^q が長さになる p、q
p_, q_ = sp.symbols('p q')
solK = sp.solve([2 * p_ + 2 * q_ - 1, -p_ - 3 * q_], [p_, q_])
check("10 ステップ3・確認問題10.2(1) 長さ：(ν³/ε)^(1/4)（p = 3/4、q = −1/4）", solK[p_] == sp.Rational(3, 4) and solK[q_] == sp.Rational(-1, 4))
solU = sp.solve([2 * p_ + 2 * q_ - 1, -p_ - 3 * q_ + 1], [p_, q_])
solT = sp.solve([2 * p_ + 2 * q_, -p_ - 3 * q_ - 1], [p_, q_])
check("10 確認問題10.2(1) 速さ (νε)^(1/4)、時間 (ν/ε)^(1/2)",
      solU[p_] == sp.Rational(1, 4) and solU[q_] == sp.Rational(1, 4) and solT[p_] == sp.Rational(1, 2) and solT[q_] == sp.Rational(-1, 2))
nu10, eps10, u10, L10 = sp.symbols('nu epsilon u L', positive=True)
check("10 確認問題10.2(2) u_K η_K / ν = 1", sp.simplify((nu10 * eps10)**sp.Rational(1, 4) * (nu10**3 / eps10)**sp.Rational(1, 4) / nu10) == 1)
check("10 ステップ3 L/η_K = Re^(3/4)（ε = u³/L）", sp.simplify(L10 / (nu10**3 / (u10**3 / L10))**sp.Rational(1, 4) - (u10 * L10 / nu10)**sp.Rational(3, 4)) == 0)
sol54 = sp.solve([-3 * aa + 2, 2 * aa - bb - 3], [aa, bb])
check("10 ステップ4・確認問題10.3 E = C ε^a k^b：a = 2/3、b = −5/3", sol54[aa] == sp.Rational(2, 3) and sol54[bb] == sp.Rational(-5, 3))
sol13 = sp.solve([2 * aa + bb - 1, -3 * aa + 1], [aa, bb])
check("10 確認問題10.3(1) u_ℓ = (εℓ)^(1/3)", sol13[aa] == sp.Rational(1, 3) and sol13[bb] == sp.Rational(1, 3))
k10, ell10, C10 = sp.symbols('k ell C', positive=True)
I10 = sp.integrate(C10 * eps10**sp.Rational(2, 3) * k10**sp.Rational(-5, 3), (k10, 1 / ell10, sp.oo))
check("10 確認問題10.3(2) ∫_{1/ℓ}^∞ Cε^{2/3}k^{−5/3} dk = (3C/2)(εℓ)^{2/3}", sp.simplify(I10 - sp.Rational(3, 2) * C10 * (eps10 * ell10)**sp.Rational(2, 3)) == 0)
etaK_fan = ((1.5e-5)**3 / 2)**0.25
re_fan = 1 * 0.5 / 1.5e-5
check("10 例題 扇風機：ε = 2、η_K ≈ 2e-4 m、Re ≈ 3e4、L/η_K = Re^(3/4) ≈ 2.5e3",
      abs(1**3 / 0.5 - 2) < 1e-12 and round(etaK_fan, 4) == 0.0002 and round(re_fan, -4) == 30000 and round(re_fan**0.75, -2) == 2500 and round(0.5 / etaK_fan, -2) == 2500)
etaK_atm = ((1.5e-5)**3 / 1.0e-2)**0.25
check("10 確認問題10.2(3) ε = 1.0e-2、η_K ≈ 7.6e-4 m", abs(1.0**3 / 100 - 1.0e-2) < 1e-15 and round(etaK_atm, 5) == 0.00076)
check("10 式を読む 10^(5/3) ≈ 46", round(10**(5 / 3)) == 46)
check("10 確認問題10.3(3) Re^(9/4) = 10^13.5 ≈ 3e13", round(1e6**2.25 / 1e13, 1) == 3.2)

# ── 第11節 ──
x11, y11, z11 = sp.symbols('x y z', real=True)
al11, gm11, th11 = sp.symbols('alpha gamma theta', real=True)
def strain(u):
    X = (x11, y11, z11)
    J = sp.Matrix(3, 3, lambda i, j: sp.diff(u[i], X[j]))
    return (J + J.T) / 2, (J - J.T) / 2
e1_, w1_ = strain((al11 * x11, 0, 0))
e2_, w2_ = strain((gm11 * y11, 0, 0))
e3_, w3_ = strain((-th11 * y11, th11 * x11, 0))
check("11 確認問題11.1 伸び ε_xx = α、ずれ ε_xy = γ/2 と ω_yx = −γ/2、回転は ε = 0 で ω_yx = θ",
      e1_[0, 0] == al11 and w1_ == sp.zeros(3, 3) and e2_[0, 1] == gm11 / 2 and w2_[1, 0] == -gm11 / 2 and e3_ == sp.zeros(3, 3) and w3_[1, 0] == th11)
dx11 = sp.symbols('dx dy dz', real=True)
G11 = sp.Matrix(3, 3, lambda i, j: sp.Symbol(f'g{i}{j}'))
dr = sp.Matrix(dx11)
lhs11 = sp.expand(2 * (dr.T * (G11 * dr))[0])
E11 = (G11 + G11.T) / 2
rhs11 = sp.expand(2 * (dr.T * E11 * dr)[0])
check("11 ステップ1 2 dr·du = 2Σ ε_ij dx_i dx_j（反対称な部分は打ち消す）", sp.simplify(lhs11 - rhs11) == 0)
lam11, mu11, exx, eyy = sp.symbols('lambda mu e_xx e_yy', real=True)
sol_yy = sp.solve(lam11 * (exx + 2 * eyy) + 2 * mu11 * eyy, eyy)[0]
sxx = (lam11 * (exx + 2 * sol_yy) + 2 * mu11 * exx)
E_l = mu11 * (3 * lam11 + 2 * mu11) / (lam11 + mu11)
nu_l = lam11 / (2 * (lam11 + mu11))
check("11 ステップ3・確認問題11.2(1) ε_yy = −λε_xx/(2(λ+μ))、E = μ(3λ+2μ)/(λ+μ)",
      sp.simplify(sol_yy + lam11 * exx / (2 * (lam11 + mu11))) == 0 and sp.simplify(sxx / exx - E_l) == 0)
check("11 確認問題11.2(2) μ = E/(2(1+ν))、K = E/(3(1−2ν)) = λ + 2μ/3",
      sp.simplify(E_l / (2 * (1 + nu_l)) - mu11) == 0 and sp.simplify(E_l / (3 * (1 - 2 * nu_l)) - (lam11 + 2 * mu11 / 3)) == 0)
p11, tr11 = sp.symbols('p tr', real=True)
check("11 ステップ3 押しつぶし：−p = (λ + 2μ/3) tr ε", sp.simplify((lam11 * tr11 + 2 * mu11 * tr11 / 3) - (lam11 + 2 * mu11 / 3) * tr11) == 0)
E_s, nu_s = 2.0e11, 0.29
check("11 式を読む 鋼：μ ≈ 7.8e10 Pa、K ≈ 1.6e11 Pa", round(E_s / (2 * (1 + nu_s)) / 1e10, 1) == 7.8 and round(E_s / (3 * (1 - 2 * nu_s)) / 1e11, 1) == 1.6)
check("11 式を読む ν の範囲：K > 0 と μ > 0 から −1 < ν < 1/2（λ/(2(λ+μ)) で μ > 0、λ > −2μ/3）",
      abs(float(nu_l.subs({lam11: -2 / 3 + 1e-9, mu11: 1})) - (-1)) < 1e-6 and abs(float(nu_l.subs({lam11: 1e9, mu11: 1})) - 0.5) < 1e-6)
A_w = math.pi * (0.50e-3)**2
sig_w = 98 / 7.9e-7
check("11 例題 針金：A = 7.9e-7 m²、σ ≈ 1.2e8 Pa、ε ≈ 6.2e-4、伸び ≈ 1.2 mm、細くなる ≈ 1.8e-4 mm",
      round(A_w * 1e7, 1) == 7.9 and round(sig_w / 1e8, 1) == 1.2 and round(sig_w / E_s * 1e4, 1) == 6.2 and round(2.0 * 6.2e-4 * 1e3, 1) == 1.2 and round(0.29 * 6.2e-4 * 1.0, 5) == 0.00018)
P11, L11, a11, b11, EA = sp.symbols('P L a b EA', positive=True)
T1, C2 = sp.symbols('T1 C2')
solw = sp.solve([T1 + C2 - P11, T1 * a11 / EA - C2 * b11 / EA], [T1, C2])
check("11 ステップ4 両端を固定した棒：T1 = Pb/L、C2 = Pa/L（a + b = L）",
      sp.simplify(solw[T1] - P11 * b11 / (a11 + b11)) == 0 and sp.simplify(solw[C2] - P11 * a11 / (a11 + b11)) == 0)
T1b, C2b = sp.symbols('T1b C2b'); Eb, Ab = sp.symbols('E_b A_b', positive=True)
solb = sp.solve([T1b + C2b - P11, T1b * (L11 / 2) / (Eb * Ab) - C2b * (L11 / 2) / (Eb * 2 * Ab)], [T1b, C2b])
check("11 確認問題11.3(3) a = b = L/2、左 A・右 2A：C2 = 2T1、T1 = P/3、C2 = 2P/3",
      sp.simplify(solb[T1b] - P11 / 3) == 0 and sp.simplify(solb[C2b] - 2 * P11 / 3) == 0)
F1, F2, F3 = sp.symbols('F1 F2 F3')
sol3 = sp.solve([F1 + F2 + F3 - P11, F2 * L11 / 2 + F3 * L11 - P11 * L11 / 4, F2 - (F1 + F3) / 2], [F1, F2, F3])
check("11 確認問題11.3(1) 3本の柱：7P/12、P/3、P/12", sol3[F1] == 7 * P11 / 12 and sol3[F2] == P11 / 3 and sol3[F3] == P11 / 12)
yy11, w11, h11, R11, E11s = sp.symbols('y w h R E', positive=True)
I_rect = sp.integrate(yy11**2 * w11, (yy11, -h11 / 2, h11 / 2))
check("11 ステップ5 I = wh³/12、中立面で力の和 0、M = EI/R",
      sp.simplify(I_rect - w11 * h11**3 / 12) == 0 and sp.integrate(E11s * yy11 / R11 * w11, (yy11, -h11 / 2, h11 / 2)) == 0
      and sp.simplify(sp.integrate(yy11 * E11s * yy11 / R11 * w11, (yy11, -h11 / 2, h11 / 2)) - E11s * I_rect / R11) == 0)
check("11 確認問題11.3(2) 定規：900 倍", (1.0 * 30**3) / (30 * 1.0**3) == 900)
check("11 確認問題11.2(3) 鋼：−p/K ≈ −6.3e-4", round(-1.0e8 / (2.0e11 / (3 * 0.42)) * 1e4, 1) == -6.3)
check("11 よくある誤解 体積の変化 (1 − 2ν)ε = 0.42ε（ν = 0.29）", abs((1 - 2 * 0.29) - 0.42) < 1e-12)

# ── 第12節 ──
t12 = sp.symbols('t', real=True)
x12, y12, z12 = sp.symbols('x y z', real=True)
rho0, c12, P12, k12 = sp.symbols('rho_0 c P k', positive=True)
w12 = c12 * k12
p_pw = P12 * sp.cos(k12 * x12 - w12 * t12)
v_pw = p_pw / (rho0 * c12)
check("12 ステップ4 平面波 v = p'/(ρ0 c) がオイラー方程式 ρ0 ∂v/∂t = −∂p'/∂x を満たす", sp.simplify(rho0 * sp.diff(v_pw, t12) + sp.diff(p_pw, x12)) == 0)
check("12 ステップ4 連続の式 ∂ρ'/∂t + ρ0 ∂v/∂x = 0（ρ' = p'/c²）", sp.simplify(sp.diff(p_pw / c12**2, t12) + rho0 * sp.diff(v_pw, x12)) == 0)
check("12 ステップ2 波動方程式 ∂²p'/∂t² = c²∂²p'/∂x²", sp.simplify(sp.diff(p_pw, t12, 2) - c12**2 * sp.diff(p_pw, x12, 2)) == 0)
I12 = sp.integrate(p_pw * v_pw, (t12, 0, 2 * sp.pi / w12)) * w12 / (2 * sp.pi)
check("12 ステップ4・確認問題12.2(3) I = P²/(2ρ0 c)", sp.simplify(I12 - P12**2 / (2 * rho0 * c12)) == 0)
vx12 = sp.Function('vx')(x12, t12)
rpt12 = -rho0 * sp.diff(vx12, x12)
check("12 確認問題12.2(2) 連続の式から ∂ρ'/∂t = −ρ0 ∂v/∂x、オイラー方程式を t で微分して ρ0 ∂²v/∂t² = ρ0 c² ∂²v/∂x²",
      sp.simplify(-c12**2 * sp.diff(rpt12, x12) - rho0 * c12**2 * sp.diff(vx12, x12, 2)) == 0
      and sp.simplify(sp.diff(v_pw, t12, 2) - c12**2 * sp.diff(v_pw, x12, 2)) == 0)
u_pw = sp.integrate(v_pw, t12)
check("12 確認問題12.2(1) u = −P sin/(ρ0 c ω)、p' = −ρ0 c² ∂u/∂x",
      sp.simplify(u_pw + P12 / (rho0 * c12 * w12) * sp.sin(k12 * x12 - w12 * t12)) == 0 and sp.simplify(-rho0 * c12**2 * sp.diff(u_pw, x12) - p_pw) == 0)
check("12 ステップ3 空気 √(1.40 × 1.013e5 / 1.204) ≈ 343 m/s、ニュートン √(p/ρ) ≈ 290、15% 小さい、水 √(2.2e9/1e3) ≈ 1.5 km/s",
      round(math.sqrt(1.40 * 1.013e5 / 1.204)) == 343 and round(math.sqrt(1.013e5 / 1.204), -1) == 290 and round(1 - 290 / 343, 2) in (0.15, 0.16) and round(math.sqrt(2.2e9 / 1e3), -2) == 1500)
v_big = 1.0 / (1.204 * 343)
check("12 例題（大きな音）v ≈ 2.4e-3 m/s、変位 ≈ 3.9e-7 m、ρ'/ρ ≈ 7e-6、I ≈ 1.2e-3 W/m²",
      round(v_big, 4) == 0.0024 and round(v_big / (2 * math.pi * 1000), 8) == 3.9e-7 and round(1.0 / (1.40 * 1.013e5), 6) == 7e-6 and round(1.0 / (2 * 1.204 * 343), 4) == 0.0012)
lam12, mu12 = sp.symbols('lambda mu', positive=True)
U = [sp.Function(n)(x12, y12, z12) for n in ('ux', 'uy', 'uz')]
X12 = (x12, y12, z12)
divu = sum(sp.diff(U[j], X12[j]) for j in range(3))
sig12 = lambda i, j: lam12 * divu * (1 if i == j else 0) + mu12 * (sp.diff(U[i], X12[j]) + sp.diff(U[j], X12[i]))
fx12 = sum(sp.diff(sig12(0, j), X12[j]) for j in range(3))
check("12 ステップ5・確認問題12.3(1) f_x = (λ + μ)∂(∇·u)/∂x + μ∇²u_x",
      sp.simplify(fx12 - ((lam12 + mu12) * sp.diff(divu, x12) + mu12 * sum(sp.diff(U[0], q, 2) for q in X12))) == 0)
nuP = sp.symbols('nu_P', positive=True)
lam_of = 2 * nuP * mu12 / (1 - 2 * nuP)
check("12 確認問題12.3(2) c_L/c_T = √(2(1−ν)/(1−2ν))、ν = 0.25 で √3",
      sp.simplify((lam_of + 2 * mu12) / mu12 - 2 * (1 - nuP) / (1 - 2 * nuP)) == 0 and abs(math.sqrt(2 * 0.75 / 0.5) - math.sqrt(3)) < 1e-12)
mu_st = 2.0e11 / (2 * 1.29); l2m = 2.0e11 * 0.71 / (1.29 * 0.42)
check("12 例題（鋼）μ ≈ 7.75e10、λ+2μ ≈ 2.6e11、c_L ≈ 5.8 km/s、c_T ≈ 3.1 km/s（表示の値で）",
      round(mu_st / 1e10, 2) == 7.75 and round(l2m / 1e11, 1) == 2.6 and round(math.sqrt(2.6e11 / 7.85e3) / 1e3, 1) == 5.8 and round(math.sqrt(7.75e10 / 7.85e3) / 1e3, 1) == 3.1)
check("12 確認問題12.1(1) √(303.15/273.15) ≈ 1.05、(2) ヘリウム ≈ 1.0e3 m/s、(3) 286、858、1.43e3 Hz",
      round(math.sqrt(303.15 / 273.15), 2) == 1.05 and round(math.sqrt(5 / 3 * 8.31 * 293 / 4.0e-3), -2) == 1000
      and round(343 / 1.2) == 286 and round(3 * 343 / 1.2) == 858 and round(5 * 343 / 1.2, -1) == 1430)
check("12 確認問題12.2(3) 水 ρ0c = 1.5e6（空気 413 の約3600倍）、P = √(2·1.5e6·1.2e-3) = 60 Pa、v = 4.0e-5 m/s、空気とくらべ圧力 約60倍・速さ 約60分の1",
      round(1.204 * 343) == 413 and abs(1.0e3 * 1.5e3 - 1.5e6) < 1e-6 and round(1.5e6 / 413, -2) == 3600 and abs(math.sqrt(2 * 1.5e6 * 1.2e-3) - 60) < 1e-9
      and abs(60 / 1.5e6 - 4.0e-5) < 1e-15 and round(60 / 1.0) == 60 and round(2.4e-3 / 4.0e-5) == 60)
check("12 確認問題12.3(3) d = 10 / (1/3.5 − 1/6.0) ≈ 84 km", round(10 / (1 / 3.5 - 1 / 6.0)) == 84)
check("12 手が止まりやすいところ √(2e-5 × 5e-4) = 1e-4 m、半波長 ≈ 0.17 m", abs(math.sqrt(2e-5 * 5e-4) - 1e-4) < 1e-12 and round(343 / 1000 / 2, 2) == 0.17)

# ---- 入口テスト ----
tt = sp.symbols('t', real=True)
xs, ys = tt, 2 * tt
f_chain = 1 + 1 * (2 * xs * ys) + 2 * xs**2
check("入口1(1) 連鎖律 df/dt = 1 + 6t²（直接の微分と一致）",
      sp.simplify(f_chain - (1 + 6 * tt**2)) == 0 and sp.simplify(sp.diff(xs**2 * ys + tt, tt) - (1 + 6 * tt**2)) == 0)
Rr = sp.symbols('R', positive=True)
check("入口1(2) ∇·(x,y,z) = 3、流束 = 4πR³（ガウスと直接の計算）",
      sp.simplify(3 * sp.Rational(4, 3) * sp.pi * Rr**3 - 4 * sp.pi * Rr**3) == 0 and sp.simplify(Rr * 4 * sp.pi * Rr**2 - 4 * sp.pi * Rr**3) == 0)
th = sp.symbols('theta', real=True)
circ1 = sp.integrate(Rr**2, (th, 0, 2 * sp.pi))
check("入口2(1) 回転 (0,0,2)、循環 2πR² = 2 × πR²", sp.simplify(circ1 - 2 * sp.pi * Rr**2) == 0)
check("入口2(2) 点渦の循環 = 2π", sp.integrate(1, (th, 0, 2 * sp.pi)) == 2 * sp.pi)
Tm = sp.Matrix([[5, 2], [2, 2]])
ev = Tm.eigenvals()
check("入口3 固有値 6 と 1、固有ベクトル (2,1)/√5・(1,−2)/√5、Tn = (5,2)",
      ev == {6: 1, 1: 1} and Tm * sp.Matrix([2, 1]) == 6 * sp.Matrix([2, 1]) and Tm * sp.Matrix([1, -2]) == sp.Matrix([1, -2])
      and Tm * sp.Matrix([1, 0]) == sp.Matrix([5, 2]))
zx, zy, mm = sp.symbols('x y m', real=True)
w = mm / (2 * sp.pi * (zx + sp.I * zy))
check("入口4(1) Φ = (m/2π)log z の速度 = (m/2π)(x, y)/r²",
      sp.simplify(sp.re(w) - mm * zx / (2 * sp.pi * (zx**2 + zy**2))) == 0 and sp.simplify(-sp.im(w) - mm * zy / (2 * sp.pi * (zx**2 + zy**2))) == 0)
aa = sp.symbols('a', positive=True)
rq4, thq4 = sp.symbols('r_4 theta_4', positive=True); zq4 = sp.Symbol('z_4')
check("入口4(2) w = z²：z = re^{iθ} で w = r²e^{2iθ}（偏角が2倍、第1象限 → 上半分）、dw/dz = 2z は原点だけで0",
      sp.simplify((rq4 * sp.exp(sp.I * thq4))**2 - rq4**2 * sp.exp(2 * sp.I * thq4)) == 0 and sp.diff(zq4**2, zq4) == 2 * zq4 and sp.solve(2 * zq4, zq4) == [0])
check("入口5(3) η ≈ (1/3)·2.45e25·4.65e-26·476·6.7e-8 ≈ 1.2e-5 Pa·s", round(2.45e25 * 4.65e-26 * 476 * 6.7e-8 / 3 * 1e5, 1) == 1.2)

# ---- 到達テスト ----
xx, x0, r0 = sp.symbols('x x_0 rho_0', positive=True)
vx = xx / (1 + tt)
check("到達1(1) Dv/Dt = 0、x = x0(1+t) の速さは一定、ρ = ρ0/(1+t) が連続の式を満たす",
      sp.simplify(sp.diff(vx, tt) + vx * sp.diff(vx, xx)) == 0
      and sp.simplify(sp.diff(x0 * (1 + tt), tt) - vx.subs(xx, x0 * (1 + tt))) == 0
      and sp.simplify(sp.diff(r0 / (1 + tt), tt) + sp.diff(r0 / (1 + tt) * vx, xx)) == 0)
S1 = sp.Matrix([[-2, 1], [1, -2]])
n2 = sp.Matrix([1, 1]) / sp.sqrt(2)
check("到達1(3) t = (−2, 1)e4、(1,1)/√2 の面で −1e4·n、主応力 −1e4（(1,1)/√2）と −3e4（(1,−1)/√2）",
      S1 * sp.Matrix([1, 0]) == sp.Matrix([-2, 1]) and sp.simplify(S1 * n2 + n2) == sp.zeros(2, 1)
      and S1.eigenvals() == {-1: 1, -3: 1} and S1 * sp.Matrix([1, -1]) == -3 * sp.Matrix([1, -1]))
v1 = math.sqrt(2 * 7.5e3 / (15 * 1.0e3)); Qv = math.pi * 0.020**2 * 1.0
check("到達2(2) ρah = 6.0e2 Pa、(4) 断面積の比 4、v1 = √(2·7.5e3/(15·1.0e3)) = 1.0 m/s、Q ≈ 1.3e-3 m³/s（1.3 L）",
      abs(1.0e3 * 2.0 * 0.30 - 600) < 1e-9 and (4.0 / 2.0)**2 == 4 and abs(v1 - 1.0) < 1e-12 and round(Qv * 1e3, 1) == 1.3)
rr, AA = sp.symbols('r A', positive=True)
okk = True
for nn in (1, 0, -1):
    Gam = AA * rr**nn * 2 * sp.pi * rr
    om = sp.diff(Gam, rr) / (2 * sp.pi * rr)
    okk &= sp.simplify(om - AA * (nn + 1) * rr**(nn - 1)) == 0
    okk &= sp.simplify(Gam - 2 * sp.pi * AA * rr**(nn + 1)) == 0
check("到達3(1) Γ = 2πA r^(n+1)、ω = A(n+1) r^(n−1)（n = 1, 0, −1）", okk)
UU, Gm, rh = sp.symbols('U Gamma rho', positive=True)
Vth = 2 * UU * sp.sin(th) + Gm / (2 * sp.pi * aa)
pth = -rh * Vth**2 / 2
Fy = sp.integrate(-pth * sp.sin(th) * aa, (th, 0, 2 * sp.pi))
Fx = sp.integrate(-pth * sp.cos(th) * aa, (th, 0, 2 * sp.pi))
check("到達4(3) 表面の圧力を積分して F_y = ρUΓ、F_x = 0", sp.simplify(Fy - rh * UU * Gm) == 0 and sp.simplify(Fx) == 0)
zc = aa * sp.exp(sp.I * th)
dPhi = UU * (1 - aa**2 / zc**2)
check("到達4(2) 円柱の表面の速さ 2U|sin θ|、最低の圧力 p∞ − 1.5ρU² で 7.2e2 Pa",
      sp.simplify(sp.expand_complex(dPhi * sp.conjugate(dPhi)) - 4 * UU**2 * sp.sin(th)**2) == 0 and abs(1.5 * 1.2 * 20**2 - 720) < 1e-9)
Gw = math.pi * 1.2 * 40 * math.sin(math.radians(5.0))
check("到達4(4) Γ ≈ 13 m²/s、ρUΓ ≈ 6.3e2 N/m、6.3e3 N、6.4e2 kg",
      round(Gw) == 13 and round(1.2 * 40 * 13.1, -1) == 630 and round(1.2 * 40 * Gw * 10, -2) == 6300 and round(1.2 * 40 * Gw * 10 / 9.81, -1) == 640)
check("到達5(2) √(νt) = √(1e-5) ≈ 3e-3 m", round(math.sqrt(1.0e-6 * 10) * 1e3) == 3)
check("到達5(3) Re 虫 ≈ 1.3e2（√Re ≈ 12）、クジラ 1.0e8、模型の水 6.7 m/s",
      round(1.0 * 2.0e-3 / 1.5e-5, -1) == 130 and round(math.sqrt(133)) == 12 and abs(5.0 * 20 / 1.0e-6 - 1.0e8) < 1 and round(3.3e5 * 1.0e-6 / 0.050, 1) == 6.6 and round(10 * 0.50 / 1.5e-5 * 1.0e-6 / 0.050, 1) == 6.7)
ee_, nu_, dd_ = sp.symbols('eta nu d', positive=True)
Fst = sp.Rational(1, 2) * rh * UU**2 * sp.pi * (dd_ / 2)**2 * 24 * nu_ / (UU * dd_)
check("到達5(4) C_D = 24/Re から F = 6πηaU（η = ρν、a = d/2）、終端速度 ≈ 40 m/s（≈ 150 km/h）",
      sp.simplify(Fst - 6 * sp.pi * (rh * nu_) * (dd_ / 2) * UU) == 0 and round(math.sqrt(2 * 70 * 9.81 / (1.2 * 0.70 * 1.0))) == 40
      and round(math.sqrt(2 * 70 * 9.81 / (1.2 * 0.70)) * 3.6, -1) == 150)
ss, GG = sp.symbols('s G', positive=True)
wp = GG * (aa**2 - ss**2) / (4 * ee_)
check("到達6(1) w = G(a²−s²)/(4η) が 0 = G + η(1/s)(s w')' を満たし、Q = πGa⁴/(8η)",
      sp.simplify(GG + ee_ * sp.diff(ss * sp.diff(wp, ss), ss) / ss) == 0 and sp.simplify(sp.integrate(wp * 2 * sp.pi * ss, (ss, 0, aa)) - sp.pi * GG * aa**4 / (8 * ee_)) == 0)
dp6 = 8 * 1.0e-3 * 0.10 * 1.0e-6 / (math.pi * (1.0e-3)**4)
check("到達6(1) Δp ≈ 2.5e2 Pa、平均の速さ ≈ 0.32 m/s、Re ≈ 6.4e2",
      round(dp6, -1) == 250 and round(1.0e-6 / (math.pi * 1e-6), 2) == 0.32 and round(0.32 * 2.0e-3 / 1.0e-6, -1) == 640)
U6 = 2 * (7.85e3 - 1.26e3) * 9.81 * (1.0e-3)**2 / (9 * 1.4)
check("到達6(2) 3ηU/(2a)×4πa² = 6πηaU、U ≈ 1.0e-2 m/s、Re ≈ 1.8e-2",
      sp.simplify(3 * ee_ * UU / (2 * aa) * 4 * sp.pi * aa**2 - 6 * sp.pi * ee_ * aa * UU) == 0 and round(U6 * 1e2, 1) == 1.0
      and round(1.26e3 * 1.0e-2 * 2.0e-3 / 1.4 * 1e2, 1) == 1.8)
check("到達6(3) δ ≈ 5.0√(1.5e-5 × 0.50 / 10) ≈ 4.3e-3 m", round(5.0 * math.sqrt(1.5e-5 * 0.50 / 10) * 1e3, 1) == 4.3)
eps7 = 0.10**3 / 0.050; etaK7 = (1.0e-18 / eps7)**0.25
check("到達7(1) Re = 0.80 × 0.050 / 1.0e-6 = 4.0e4、(2) ε = 2.0e-2 W/kg、η_K ≈ 8.4e-5 m、L/η_K ≈ 6e2 ≈ Re^(3/4)",
      abs(0.80 * 0.050 / 1.0e-6 - 4.0e4) < 1e-6 and abs(eps7 - 0.020) < 1e-12 and round(etaK7 * 1e5, 1) == 8.4
      and round(0.050 / 8.4e-5, -2) == 600 and round((0.10 * 0.050 / 1.0e-6)**0.75, -2) == 600)
a_, b_ = sp.symbols('a b')
sol7 = sp.solve([sp.Eq(-2, -3 * a_), sp.Eq(3, 2 * a_ - b_)], [a_, b_])
check("到達7(3) 次元解析 E = C ε^a k^b → a = 2/3、b = −5/3", sol7 == {a_: sp.Rational(2, 3), b_: sp.Rational(-5, 3)})
al_, lam_, mu_ = sp.symbols('alpha lambda mu')
gradu = sp.Matrix([[0, al_, 0], [0, 0, 0], [0, 0, 0]])
eps8 = (gradu + gradu.T) / 2; om8 = (gradu - gradu.T) / 2
sig8 = lam_ * eps8.trace() * sp.eye(3) + 2 * mu_ * eps8
check("到達8(1) ε_xy = α/2、ω_xy = α/2、体積の変化 0、σ_xy = μα",
      eps8[0, 1] == al_ / 2 and om8[0, 1] == al_ / 2 and eps8.trace() == 0 and sig8[0, 1] == mu_ * al_ and sig8[0, 0] == 0)
E8, n8, r8 = 7.0e10, 0.33, 2.70e3
mu8 = E8 / (2 * (1 + n8)); K8 = E8 / (3 * (1 - 2 * n8)); lam8 = K8 - 2 * mu8 / 3
check("到達8(2) μ ≈ 2.6e10、K ≈ 6.9e10、λ ≈ 5.1e10 Pa、c_L ≈ 6.2 km/s、c_T ≈ 3.1 km/s（E・ν_P の式と λ・μ の式が一致）",
      round(mu8 / 1e10, 1) == 2.6 and round(K8 / 1e10, 1) == 6.9 and round(lam8 / 1e10, 1) == 5.1
      and abs(mu8 * (3 * lam8 + 2 * mu8) / (lam8 + mu8) - E8) < 1 and abs(lam8 / (2 * (lam8 + mu8)) - n8) < 1e-12
      and round(math.sqrt((5.11 + 5.26) * 1e10 / r8) / 1e3, 1) == 6.2 and round(math.sqrt(mu8 / r8) / 1e3, 1) == 3.1)
lam_s, mu_s, nu_s = sp.symbols('lambda mu nu_P', positive=True)
lam_n = 2 * nu_s * mu_s / (1 - 2 * nu_s)
check("到達8(2) ν_P = λ/(2(λ+μ)) から E = 2μ(1+ν_P)、K = λ + 2μ/3 = E/(3(1−2ν_P))",
      sp.simplify(mu_s * (3 * lam_n + 2 * mu_s) / (lam_n + mu_s) - 2 * mu_s * (1 + nu_s)) == 0
      and sp.simplify(lam_n + 2 * mu_s / 3 - 2 * mu_s * (1 + nu_s) / (3 * (1 - 2 * nu_s))) == 0
      and sp.simplify(lam_n / (2 * (lam_n + mu_s)) - nu_s) == 0)
PP, EA, LL = sp.symbols('P EA L', positive=True)
dl = sp.symbols('delta', positive=True)
dsol = sp.solve(sp.Eq(EA * dl / (LL / 3) + EA * dl / (2 * LL / 3), PP), dl)[0]
hh = sp.symbols('h', positive=True)
Isq = hh * hh**3 / 12; Ifl = 2 * hh * (hh / 2)**3 / 12; Ied = (hh / 2) * (2 * hh)**3 / 12
check("到達8(3) T1 = 2P/3、C2 = P/3、I の比 1 : 1/4 : 4",
      sp.simplify(EA * dsol / (LL / 3) - 2 * PP / 3) == 0 and sp.simplify(EA * dsol / (2 * LL / 3) - PP / 3) == 0
      and sp.simplify(Ifl / Isq) == sp.Rational(1, 4) and sp.simplify(Ied / Isq) == 4)
c8 = math.sqrt(1.40 * 1.013e5 / 1.204); P8 = math.sqrt(2 * 1.204 * 343 * 1.0e-6)
check("到達8(4) c ≈ 343 m/s、P ≈ 2.9e-2 Pa、V ≈ 7.0e-5 m/s",
      round(c8) == 343 and round(P8 * 1e2, 1) == 2.9 and round(P8 / (1.204 * 343) * 1e5, 1) == 7.0)

print("すべて OK" if ok_all else "NG があります")
