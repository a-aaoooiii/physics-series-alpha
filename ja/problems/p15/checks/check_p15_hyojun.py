#!/usr/bin/env python3
"""問題集 第15巻「ベクトル解析Ⅰ」標準1〜10 の検算（乙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・もう一歩・図の中の数値を、
解説の式をなぞらずに確かめる。式は SymPy で、値は数値（数値積分、運動を追う計算、乱数、差分）で確かめる。
使い方: python3 -B ja/problems/p15/checks/check_p15_hyojun.py   （各行が OK なら合格）"""
import math
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import dblquad, quad, solve_ivp

ok_all = True
pi = sp.pi


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


def close(a, b, rel=1e-6, abs_=1e-12):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def shown(val, txt):
    """原稿に書いた数 txt（"6.7e3" の形もよい）が、丸める前の値 val を、その桁で四捨五入したものか。"""
    d, t_ = Decimal(repr(float(val))), Decimal(txt)
    return d.quantize(Decimal((0, (1,), t_.as_tuple().exponent)), rounding=ROUND_HALF_UP) == t_


x, y, z, t = sp.symbols("x y z t", real=True)
s, r, a, b, h, R, L, v0, c, al = sp.symbols("s r a b h R L v0 c alpha", positive=True)
ph, th = sp.symbols("phi theta", real=True)
XYZ = (x, y, z)


def V(*q):
    return sp.Matrix(q)


def div(A):
    return sum(sp.diff(A[i], XYZ[i]) for i in range(3))


def lap(f):
    return sum(sp.diff(f, q, 2) for q in XYZ)


def sdiv(f):
    return sp.diff(r**2 * f, r) / r**2


# ── 標準1　細くなる管の中の水 ─────────────────────────────
g = -v0 * s / (2 * L)
check("標準1(1) (1/s)d(sg)/ds + v0/L = 0、軸で有限", zero(sp.diff(s * g, s) / s + v0 / L) and sp.limit(g, s, 0) == 0)
C = sp.symbols("C")
check("標準1(1) 一般の解は −v0 s/(2L) + C/s（C≠0 なら軸で限りなく大きい）", zero(sp.diff(s * (g + C / s), s) / s + v0 / L) and sp.limit(1 / s, s, 0) == sp.oo)
A1 = V(-v0 * x / (2 * L), -v0 * y / (2 * L), v0 * (1 + z / L))
check("標準1(1) デカルト座標でも div v = 0（軸の上も）", zero(div(A1)) and zero(div(V(A1[0], A1[1], 0)) + v0 / L))
zz = sp.symbols("zz", positive=True)
wall = a / sp.sqrt(1 + zz / L)
check("標準1(2) ds/dz = g/v_z = −s/(2(L+z))、流線は s = a/√(1+z/L)", zero(sp.diff(wall, zz) + wall / (2 * (L + zz))) and zero(g / (v0 * (1 + zz / L)) + s / (2 * (L + zz))) and wall.subs(zz, 0) == a)
check("標準1(2) 断面積×速さ = πa²v0", zero(pi * wall**2 * v0 * (1 + zz / L) - pi * a**2 * v0))
# 数値：入り口のふちから粒を追う（a = 2.0 cm, L = 10 cm, v0 = 1.0 m/s）
an, Ln, vn = 0.020, 0.10, 1.0
sol = solve_ivp(lambda _, u: [-vn * u[0] / (2 * Ln), vn * (1 + u[1] / Ln)], (0, 1), [an, 0], rtol=1e-11, atol=1e-13, events=[lambda _, u: u[1] - 3 * Ln], dense_output=True)
T1 = sol.t_events[0][0]
check("標準1(3) 粒を追うと z = 30 cm で半径 1.0 cm、時間 (L/v0)ln4 = 0.14 s", close(sol.y_events[0][0][0], 0.010) and close(T1, Ln / vn * math.log(4)) and shown(T1, "0.14") and shown(math.log(4), "1.39") and shown(0.10 * 1.39, "0.14"))
check("標準1(3) 軸の上の速さ 4.0 m/s、加速度 10 → 40 m/s²（差分で）", close(vn * 4, 4.0) and all(close((vn * (1 + (zq + vn * (1 + zq / Ln) * 1e-6) / Ln) - vn * (1 + zq / Ln)) / 1e-6, w_, rel=1e-5) for zq, w_ in ((0, 10), (0.3, 40))))
check("標準1 図2 軸の上の粒は z = L(e^{t v0/L} − 1)（0.02 s ごと、7点目 0.12 s まで z<3L）", zero(sp.diff(L * (sp.exp(t * v0 / L) - 1), t) - v0 * sp.exp(t * v0 / L)) and math.exp(1.2) - 1 < 3 < math.exp(1.4) - 1 + 0.1)
check("標準1 確かめ 平均の速さ 2.2 m/s、L→∞ で g→0・s→a・加速度→0", shown(0.30 / T1, "2.2") and sp.limit(g, L, sp.oo) == 0 and sp.limit(wall, L, sp.oo) == a and sp.limit(v0**2 / L * (1 + zz / L), L, sp.oo) == 0)
gw = -v0 * s / L
ww = a / (1 + zz / L)
check("標準1 誤り1 g = −v0 s/L なら s = a/(1+z/L)、z=3L で断面積 1/16・通る量 1/4", zero(sp.diff(gw, s) + v0 / L) and zero(sp.diff(ww, zz) - gw.subs(s, ww) / (v0 * (1 + zz / L))) and (ww.subs(zz, 3 * L) / a)**2 == sp.Rational(1, 16) and sp.Rational(4, 16) == sp.Rational(1, 4))
check("標準1 誤り2 0.30/2.5 = 0.12 s、半分ずつなら 0.13 s（15 cm での速さ 2.5 m/s、平均 1.75・3.25）", close(0.30 / 2.5, 0.12) and shown(0.15 / 1.75 + 0.15 / 3.25, "0.13") and close((1 + 2.5) / 2, 1.75) and close((2.5 + 4) / 2, 3.25))

# ── 標準2　相空間の点の群れ ──────────────────────────────
q, p = sp.symbols("q p", real=True)
m, br, cr, om = sp.symbols("m b_r c_r omega", positive=True)
U = sp.Function("U")
H = p**2 / (2 * m) + U(q)
vq, vp = sp.diff(H, p), -sp.diff(H, q)
rho = sp.Function("rho")(q, p, t)
check("標準2(1) 発散 0、流線に沿って dH/dt = 0", zero(sp.diff(vq, q) + sp.diff(vp, p)) and zero(sp.diff(H, q) * vq + sp.diff(H, p) * vp))
Hg = sp.Function("H")(q, p)
check("標準2(1) どんな H(q,p) でも発散 0", zero(sp.diff(Hg, p, q) - sp.diff(Hg, q, p)))
check("標準2(1) ばね：時計回り（(q>0,p=0) で ṗ<0、(q=0,p>0) で q̇>0）", (-m * om**2 * q).subs(q, 1).is_negative and (p / m).subs(p, 1).is_positive)
cont = sp.diff(rho, t) + sp.diff(rho * vq, q) + sp.diff(rho * vp, p)
along = sp.diff(rho, t) + sp.diff(rho, q) * vq + sp.diff(rho, p) * vp
check("標準2(2) 連続の式 = （流れに乗った変化）+ ρ×発散、発散 0 で dρ/dt = 0", zero(cont - along))
vpr = vp - br / m * p
check("標準2(3) 抵抗つきの発散 −b/m、dH/dt = −bp²/m²", zero(sp.diff(vq, q) + sp.diff(vpr, p) + br / m) and zero(sp.diff(H, q) * vq + sp.diff(H, p) * vpr + br * p**2 / m**2))
check("標準2(3) 連続の式から dρ/dt = (b/m)ρ、2倍は (m/b)ln2", zero((sp.diff(rho, t) + sp.diff(rho * vq, q) + sp.diff(rho * vpr, p)) - (sp.diff(rho, t) + sp.diff(rho, q) * vq + sp.diff(rho, p) * vpr) + br / m * rho) and zero(sp.exp(br / m * (m / br * sp.log(2))) - 2))


def flow(st, T_, br_=0.3, cr_=0.0, k_=4.0):
    return solve_ivp(lambda _, u: [u[1], -k_ * u[0] - br_ * u[1] - cr_ * u[1] * abs(u[1])], (0, T_), st, rtol=1e-11, atol=1e-13).y[:, -1]


o0, o1, o2 = flow([1, 0], 3.0), flow([1.01, 0], 3.0), flow([1, 0.01], 3.0)
check("標準2(3) 点を追うと面積 e^{−bt/m} 倍 → 密度 e^{bt/m} 倍", close(np.linalg.det(np.array([o1 - o0, o2 - o0])) / 1e-4, math.exp(-0.9), rel=1e-5))
check("標準2(3) ばね＋抵抗では原点へ集まる（t = 80 で 1e-4 以下）", np.linalg.norm(flow([1, 0], 80.0)) < 1e-4 and np.linalg.norm(flow([-0.4, 2], 80.0)) < 1e-4)
P = sp.symbols("P", positive=True)
check("標準2(4) −c p|p| の発散 −2c|p|（p>0 で −2cp、p<0 で 2cp、p=0 で 0）", zero(sp.diff(-cr * P**2, P) + 2 * cr * P) and sp.diff(cr * p**2, p) == 2 * cr * p and sp.limit(-cr * P * P / P, P, 0) == 0)
# 力なし・抵抗 c p|p|：速い群れほど速く縮む（短い時間で追う）
dt = 1e-3
ar = []
for p0 in (0.5, 2.0):
    base, dq_, dp_ = flow([0, p0], dt, 0, 0.7, 0), flow([1e-4, p0], dt, 0, 0.7, 0), flow([0, p0 + 1e-4], dt, 0, 0.7, 0)
    ar.append(-math.log(np.linalg.det(np.array([dq_ - base, dp_ - base])) / 1e-8) / dt)
check("標準2(4) 縮む割合は 2c|p|（c=0.7、p=0.5 と 2.0 で 0.7 と 2.8）", close(ar[0], 0.7, rel=2e-3) and close(ar[1], 2.8, rel=2e-3))
q0, p0s = sp.symbols("q0 p0", real=True)
pt = p0s * sp.exp(-br * t / m)
qt = q0 + p0s / br * (1 - sp.exp(-br * t / m))
jac = sp.Matrix([[sp.diff(qt, q0), sp.diff(qt, p0s)], [sp.diff(pt, q0), sp.diff(pt, p0s)]])
check("標準2 確かめ U=0 の解と、面積 e^{−bt/m} 倍（底辺そのまま、高さ e^{−bt/m} 倍）", zero(sp.diff(qt, t) - pt / m) and zero(sp.diff(pt, t) + br / m * pt) and zero(jac.det() - sp.exp(-br * t / m)) and jac[0, 0] == 1)
gam = 0.3
wq = math.sqrt(1 - gam**2 / 4)
fig = lambda tt, q_, p_: math.exp(-gam * tt / 2) * (q_ * math.cos(wq * tt) + (p_ + gam / 2 * q_) / wq * math.sin(wq * tt))  # noqa: E731
check("標準2 図1 右の曲線は q̈ = −q − 0.3q̇ の解（追った値と一致）", close(fig(5.0, 0.98, 0.1), flow([0.98, 0.1], 5.0, 0.3, 0, 1.0)[0], rel=1e-7))

# ── 標準3　プールの底に貼りついた半球 ─────────────────────────
rw, gg, p0n, Hd, aa = 1.0e3, 9.8, 1.0e5, 2.0, 0.30
Fz = -dblquad(lambda T_, f_: (p0n + rw * gg * (Hd - aa * math.cos(T_))) * math.cos(T_) * aa**2 * math.sin(T_), 0, 2 * math.pi, 0, math.pi / 2)[0]
Fx = -dblquad(lambda T_, f_: (p0n + rw * gg * (Hd - aa * math.cos(T_))) * math.sin(T_) * math.cos(f_) * aa**2 * math.sin(T_), 0, 2 * math.pi, 0, math.pi / 2)[0]
pb = p0n + rw * gg * Hd
Vh = 2 / 3 * math.pi * aa**3
check("標準3(1) 面積分 = −πa²(p0+ρgH) + (2/3)πa³ρg、水平成分 0", close(Fz, -math.pi * aa**2 * pb + rw * gg * Vh, rel=1e-9) and abs(Fx) < 1e-6)
p0_, rg = sp.symbols("p0_ rho_g", positive=True)
Hs = sp.symbols("H_s", positive=True)
Fs = -2 * pi * a**2 * sp.integrate((p0_ + rg * Hs - rg * a * sp.cos(th)) * sp.cos(th) * sp.sin(th), (th, 0, pi / 2))
check("標準3(1) 文字式でも一致、∫cosθ sinθ = 1/2、∫cos²θ sinθ = 1/3", zero(Fs + pi * a**2 * (p0_ + rg * Hs) - sp.Rational(2, 3) * pi * a**3 * rg) and sp.integrate(sp.cos(th) * sp.sin(th), (th, 0, pi / 2)) == sp.Rational(1, 2) and sp.integrate(sp.cos(th)**2 * sp.sin(th), (th, 0, pi / 2)) == sp.Rational(1, 3))
check("標準3(2) 底の圧力 1.196e5 Pa、3.38e4 N、5.5e2 N、合計 −3.3e4 N、3.4e3 kg", close(pb, 1.196e5) and shown(math.pi * aa**2 * pb, "3.38e4") and shown(3.14 * 0.09 * 1.196e5, "3.38e4") and shown(rw * gg * Vh, "5.5e2") and shown(2 / 3 * 3.14 * 0.027 * 9.8e3, "5.5e2") and shown(-Fz, "3.3e4") and shown(-Fz / gg, "3.4e3") and shown(3.3e4 / 9.8, "3.4e3"))
check("標準3(3) ガウスの定理：球面の流束 = πa²(p0+ρgH) − ρgV", close(-Fz, math.pi * aa**2 * pb - rw * gg * Vh, rel=1e-9))
pfl = lambda z_: p0n - rw * gg * min(z_, 0.0)  # noqa: E731  中心が水面にある、浮かぶ球（z > 0 は空気で p0）
Ffl = -2 * math.pi * aa**2 * quad(lambda T_: pfl(aa * math.cos(T_)) * math.cos(T_) * math.sin(T_), 0, math.pi, points=[math.pi / 2])[0]
check("標準3(4) 水に浮かぶ球（半分が水の中）でも、力は押しのけた水の重さ ρg(2/3)πa³", close(Ffl, rw * gg * Vh, rel=1e-6))
check("標準3(4) 平らな面も押されると上向き 5.5e2 N（= ρgV）", close(Fz + math.pi * aa**2 * pb, rw * gg * Vh, rel=1e-6) and shown(Fz + math.pi * aa**2 * pb, "5.5e2"))
ptop = p0n + rw * gg * (Hd - aa)
check("標準3 確かめ 圧力 1.17e5〜1.20e5 Pa、影 0.283 m²、力 3.30e4〜3.38e4 N の中に 3.33e4 N", shown(ptop, "1.17e5") and shown(pb, "1.20e5") and shown(math.pi * aa**2, "0.283") and shown(ptop * math.pi * aa**2, "3.30e4") and shown(pb * math.pi * aa**2, "3.38e4") and shown(-Fz, "3.33e4") and ptop * math.pi * aa**2 < -Fz < pb * math.pi * aa**2)
check("標準3 確かめ ρ→0 で F_z → −πa²p0", zero(sp.limit(Fs, rg, 0) + pi * a**2 * p0_))
pint = quad(lambda T_: (p0n + rw * gg * (Hd - aa * math.cos(T_))) * 2 * math.pi * aa**2 * math.sin(T_), 0, math.pi / 2)[0]
check("標準3 誤り2 平均の圧力 1.18e5 Pa × 2πa² = 6.7e4 N（約2倍）", shown(pint / (2 * math.pi * aa**2), "1.18e5") and shown(pint, "6.7e4") and 1.9 < pint / -Fz < 2.1)
wr = -math.pi * aa**2 * rw * gg * Hd + rw * gg * Vh
check("標準3 誤り3 p0 を落とすと 5.0e3 N（約7分の1）", shown(-wr, "5.0e3") and round(Fz / wr) == 7)

# ── 標準4　ドーナツ ──────────────────────────────────
rt = V((a + b * sp.cos(th)) * sp.cos(ph), (a + b * sp.cos(th)) * sp.sin(ph), b * sp.sin(th))
ct = rt.diff(ph).cross(rt.diff(th))
nout = V(sp.cos(th) * sp.cos(ph), sp.cos(th) * sp.sin(ph), sp.sin(th))
dS = b * (a + b * sp.cos(th))
check("標準4(1) r_φ×r_θ = b(a+b cosθ)n̂、n̂ は大きさ1で、断面の円の中心から外向き", sp.simplify(ct - dS * nout) == sp.zeros(3, 1) and zero(nout.dot(nout) - 1) and sp.simplify(rt - a * V(sp.cos(ph), sp.sin(ph), 0) - b * nout) == sp.zeros(3, 1))
check("標準4(1) 表面積 4π²ab", zero(2 * pi * sp.integrate(dS, (th, 0, 2 * pi)) - 4 * pi**2 * a * b))
Vz = 2 * pi * sp.integrate(sp.expand(b * sp.sin(th) * sp.sin(th) * dS), (th, 0, 2 * pi))
Vr = 2 * pi * sp.integrate(sp.expand(sp.simplify(rt.dot(nout)) * dS), (th, 0, 2 * pi)) / 3
check("標準4(2) 体積 2π²ab²（(0,0,z) でも r/3 でも）", zero(Vz - 2 * pi**2 * a * b**2) and zero(Vr - 2 * pi**2 * a * b**2))
check("標準4(2) ∫sin²θ = π、∫sin²θ cosθ = 0（1周）", sp.integrate(sp.sin(th)**2, (th, 0, 2 * pi)) == pi and sp.integrate(sp.sin(th)**2 * sp.cos(th), (th, 0, 2 * pi)) == 0)
k = sp.symbols("k", positive=True)
check("標準4(3) 輪の面積 4πak、∫√(b²−z²) = πb²/2（数値）、体積 2π²ab²", zero(pi * (a + k)**2 - pi * (a - k)**2 - 4 * pi * a * k) and close(quad(lambda w: math.sqrt(1 - w * w), -1, 1)[0], math.pi / 2) and close(4 * math.pi * 3 * quad(lambda w: math.sqrt(1 - w * w), -1, 1)[0], 2 * math.pi**2 * 3))
rng = np.random.default_rng(15)
pts = rng.uniform([-3, -3, -1], [3, 3, 1], (2_000_000, 3))
inside = (np.hypot(pts[:, 0], pts[:, 1]) - 2)**2 + pts[:, 2]**2 < 1
check("標準4 乱数で数えた体積（a=2, b=1）も 4π² ≈ 39", close(inside.mean() * 72, 4 * math.pi**2, rel=5e-3) and shown(4 * math.pi**2, "39"))
So = 2 * pi * sp.integrate(dS, (th, -pi / 2, pi / 2))
Si = 2 * pi * sp.integrate(dS, (th, pi / 2, 3 * pi / 2))
check("標準4(4) 外側 2πb(πa+2b)、内側 2πb(πa−2b)、a=2b で (π+1)/(π−1) ≈ 1.93", zero(So - 2 * pi * b * (pi * a + 2 * b)) and zero(Si - 2 * pi * b * (pi * a - 2 * b)) and zero((So / Si).subs(a, 2 * b) - (pi + 1) / (pi - 1)) and shown((math.pi + 1) / (math.pi - 1), "1.93"))
check("標準4(4) θ と θ+π の輪の長さの平均は 2πa", zero((2 * pi * (a + b * sp.cos(th)) + 2 * pi * (a + b * sp.cos(th + pi))) / 2 - 2 * pi * a))
check("標準4 確かめ 角ばった輪の体積 16πb³ ≈ 50b³ > 39b³", shown(16 * math.pi, "50") and 16 * math.pi > 4 * math.pi**2)
check("標準4 誤り1 dS = ab dθdφ でも合計 4π²ab、半分ずつは等しい", zero(a * b * (2 * pi)**2 - 4 * pi**2 * a * b) and zero(sp.integrate(a * b, (th, -pi / 2, pi / 2)) - sp.integrate(a * b, (th, pi / 2, 3 * pi / 2))))
check("標準4 誤り2 θ を 0〜π にすると表面積も体積も半分", zero(2 * pi * sp.integrate(dS, (th, 0, pi)) - 2 * pi**2 * a * b) and zero(2 * pi * sp.integrate(sp.expand(b * sp.sin(th)**2 * dS), (th, 0, pi)) - pi**2 * a * b**2))
check("標準4 もう一歩 半円（半径 R）を1周 → 球：重心 4R/(3π) × 面積 πR²/2 × 2π = 4πR³/3", zero(2 * pi * (4 * R / (3 * pi)) * pi * R**2 / 2 - sp.Rational(4, 3) * pi * R**3))

# ── 標準5　器の形は関係ない、か？ ─────────────────────────
A5 = V(al * x * z, al * y * z, -al * z**2)
A5c = A5 + V(0, 0, c * z)
check("標準5(1) div v = 0、div v' = c", zero(div(A5)) and zero(div(A5c) - c))


def out_flux(A, zf):
    surf = V(s * sp.cos(ph), s * sp.sin(ph), zf)
    nn = surf.diff(ph).cross(surf.diff(s))
    integrand = sp.simplify(A.subs({x: surf[0], y: surf[1], z: surf[2]}, simultaneous=True).dot(nn))
    return integrand, sp.simplify(sp.integrate(sp.integrate(integrand, (s, 0, a)), (ph, 0, 2 * pi))), sp.simplify(nn)


bowl, cone = h * s**2 / a**2, h * s / a
f1, o_b, nb = out_flux(A5, bowl)
check("標準5(2) r_φ×r_s = (2hs²cosφ/a², 2hs²sinφ/a², −s)、被積分関数 3αh²s⁵/a⁴、合計 πa²αh²", sp.simplify(nb - V(2 * h * s**2 / a**2 * sp.cos(ph), 2 * h * s**2 / a**2 * sp.sin(ph), -s)) == sp.zeros(3, 1) and zero(f1 - 3 * al * h**2 * s**5 / a**4) and zero(o_b - pi * a**2 * al * h**2))
check("標準5(2) 円錐でも、4次の曲面 z = hs⁴/a⁴ でも同じ", zero(out_flux(A5, cone)[1] - pi * a**2 * al * h**2) and zero(out_flux(A5, h * s**4 / a**4)[1] - pi * a**2 * al * h**2))
_, ob2, _ = out_flux(A5c, bowl)
_, oc2, nc = out_flux(A5c, cone)
mouth = pi * a**2 * (al * h**2 - c * h)
check("標準5(3) 放物面 πa²h(αh−c/2)、円錐 πa²h(αh−2c/3)、外積の z 成分はどちらも −s", zero(ob2 - pi * a**2 * h * (al * h - c / 2)) and zero(oc2 - pi * a**2 * h * (al * h - 2 * c / 3)) and nc[2] == -s and nb[2] == -s)
ib5, ic5 = out_flux(A5c, bowl)[0], out_flux(A5c, cone)[0]
check("標準5(3) 網を通る流れは、放物面で z < c/(3α)、円錐で z < c/(2α) のとき中へ向かう（符号つきで積分している）", zero(ib5 - s * bowl * (3 * al * bowl - c)) and zero(ic5 - s * cone * (2 * al * cone - c)))
Vb = sp.integrate(pi * a**2 * z / h, (z, 0, h))
Vc = sp.integrate(pi * a**2 * z**2 / h**2, (z, 0, h))
check("標準5(3) 体積 πa²h/2 と πa²h/3、差は c×体積", zero(Vb - pi * a**2 * h / 2) and zero(Vc - pi * a**2 * h / 3) and zero(ob2 - mouth - c * Vb) and zero(oc2 - mouth - c * Vc))
nums = {a: 0.10, h: 0.20, al: 2.0, c: 0.10}
check("標準5 確かめ 口 1.9、放物面 2.2、円錐 2.1 L/s、体積 3.1 L、湧き出し 0.31 L/s", shown(mouth.subs(nums) * 1000, "1.9") and shown(ob2.subs(nums) * 1000, "2.2") and shown(oc2.subs(nums) * 1000, "2.1") and shown(Vb.subs(nums) * 1000, "3.1") and shown(Vb.subs(nums) * 100, "0.31") and 0.10 < 2.0 * 0.20)
check("標準5 誤り1 z 成分だけなら 1/3", zero(2 * pi * sp.integrate(al * bowl**2 * s, (s, 0, a)) - pi * a**2 * al * h**2 / 3))
check("標準5 誤り2 差 πa²hc/6 = c×（はさまれた体積 πa²h/6）", zero(ob2 - oc2 - pi * a**2 * h * c / 6) and zero(Vb - Vc - pi * a**2 * h / 6))
zf = sp.symbols("zf", positive=True)
check("標準5 図1 流線は s = k/z（ds/dz = v_s/v_z = −s/z）", zero(sp.diff(k / zf, zf) + (k / zf) / zf))

# ── 標準6　太陽から広がる粒の風 ──────────────────────────
nE, vE, rE, mE = 5.0e6, 4.0e5, 1.5e11, 1.7e-27
Md = 4 * math.pi * rE**2 * nE * vE * mE
check("標準6(1) 面積 2.83e23 m²、nvm = 3.4e-15、9.6e8 kg/s（約100万トン）", shown(4 * math.pi * rE**2, "2.83e23") and shown(nE * vE * mE, "3.4e-15") and shown(Md, "9.6e8"))
check("標準6(1) 46億年で 1.4e26 kg、太陽の 7e-5 倍", shown(Md * 1.45e17, "1.4e26") and shown(9.6e8 * 1.45e17, "1.4e26") and shown(Md * 1.45e17 / 2.0e30, "7e-5"))
K, vi, r0 = sp.symbols("K v_i r_0", positive=True)
check("標準6(2) div v = 2v/r、div(nv) = 0（n = K/r²）、地球で 5.3e-6 /s", zero(sdiv(vi) - 2 * vi / r) and zero(sdiv(K / r**2 * vi)) and shown(2 * vE / rE, "5.3e-6"))
check("標準6(3) dn/dt = v dn/dr = −n div v", zero(vi * sp.diff(K / r**2, r) + K / r**2 * sdiv(vi)))
# 数値：粒のかたまり（8個の角）を外へ動かして体積の増え方を見る
cube = np.array([[i, j, l] for i in (-1, 1) for j in (-1, 1) for l in (-1, 1)]) * 1e6 + np.array([rE, 0, 0])
moved = cube + vE * 1.0 * cube / np.linalg.norm(cube, axis=1)[:, None]
ext = lambda P_: np.prod([np.linalg.norm(P_[4] - P_[0]), np.linalg.norm(P_[2] - P_[0]), np.linalg.norm(P_[1] - P_[0])])  # noqa: E731
check("標準6(3) いっしょに動くかたまりの体積は1秒に 5.3e-6 の割合でふえる", close(ext(moved) / ext(cube) - 1, 2 * vE / rE, rel=1e-3))
vac = vi * (1 - r0 / r)
nac = K / (r * (r - r0))
check("標準6(4) r²v = v∞ r(r−r0)、div(nv) = 0、2r0→4r0 で 1/6（一定なら 1/4）、速さ 1/2 → 3/4 で 1.5 倍", zero(r**2 * vac - vi * r * (r - r0)) and zero(sdiv(nac * vac)) and zero(nac.subs(r, 4 * r0) / nac.subs(r, 2 * r0) - sp.Rational(1, 6)) and (vac.subs(r, 4 * r0) / vac.subs(r, 2 * r0)) == sp.Rational(3, 2) and sp.Rational(1, 4) / sp.Rational(3, 2) == sp.Rational(1, 6))
check("標準6 確かめ 1000 s で 4.0e8 m、r は 0.27% ふえ、n は 0.53% 減る、5.3e-3", close(vE * 1000, 4.0e8) and shown(4.0e8 / rE * 100, "0.27") and shown((1 - 1 / (1 + 4.0e8 / rE)**2) * 100, "0.53") and shown(2 * vE / rE * 1000, "5.3e-3"))
check("標準6 確かめ r ≫ r0 で v → v∞、r(r−r0)/r² → 1", sp.limit(vac, r, sp.oo) == vi and sp.limit(r * (r - r0) / r**2, r, sp.oo) == 1)
check("標準6 誤り2 πr² なら 2.4e8 kg", shown(Md / 4, "2.4e8"))
vf = sp.Function("v")(r)
check("標準6 もう一歩 (1/r²)d(r²v)/dr = 2v/r + dv/dr", zero(sdiv(vf) - 2 * vf / r - sp.diff(vf, r)))

# ── 標準7　霧の中の街灯 ────────────────────────────────
mu, Pw = sp.symbols("mu P_w", positive=True)
j7 = Pw * sp.exp(-mu * r) / (4 * pi * r**2)
check("標準7(1) dI/dr = −μI、I(0) = P、j = I/(4πr²)", zero(sp.diff(4 * pi * r**2 * j7, r) + mu * 4 * pi * r**2 * j7) and sp.limit(4 * pi * r**2 * j7, r, 0) == Pw)
layers = 1.0
for _ in range(100000):
    layers *= 1 - 0.020 * 1e-3
check("標準7(1) 薄い層を重ねて吸わせても 100 m で e^{−2}", close(layers, math.exp(-2), rel=1e-4))
check("標準7(2) div j = −μ|j|、R までに吸う量 P(1−e^{−μR})、全空間で P", zero(sdiv(j7) + mu * j7) and zero(sp.integrate(mu * j7 * 4 * pi * r**2, (r, 0, R)) - Pw * (1 - sp.exp(-mu * R))) and sp.limit(Pw * (1 - sp.exp(-mu * R)), R, sp.oo) == Pw)
check("標準7(3) P − P(1−e^{−μR}) = Pe^{−μR} = 球面の流束、r→0 で流束 P・吸う量 0", zero(Pw - Pw * (1 - sp.exp(-mu * R)) - (4 * pi * r**2 * j7).subs(r, R)) and sp.limit(Pw * (1 - sp.exp(-mu * R)), R, 0) == 0)
jn = lambda q_: math.exp(-0.020 * q_) / q_**2  # noqa: E731
check("標準7(4) 半分は 35 m、比 0.092（霧なし 0.25）、2/μ = 100 m", shown(math.log(2) / 0.020, "35") and shown(0.693 / 0.020, "35") and shown(jn(100) / jn(50), "0.092") and close(0.25 * 0.368, 0.092) and shown(math.exp(-1), "0.368") and shown(math.log(2), "0.693") and close((50 / 100)**2, 0.25) and close(2 / 0.020, 100))
check("標準7(4) d|j|/dr = −(2/r+μ)|j|、100 m より近くで 2/r > μ", zero(sp.diff(j7, r) + (2 / r + mu) * j7) and 2 / 50 > 0.020 > 2 / 150)
check("標準7 確かめ 吸われる割合 0.86、104 m で 1/8、残り 0.14、μ→0 で逆2乗", shown(1 - math.exp(-2), "0.86") and shown(1 - 0.368**2, "0.86") and shown(3 * math.log(2) / 0.020, "104") and shown(math.exp(-2), "0.14") and zero(sp.limit(j7, mu, 0) - Pw / (4 * pi * r**2)))
check("標準7 誤り1 e^{−μr} だけなら比 0.37、誤り2 1/μ = 50 m で 0", shown(math.exp(-1), "0.37") and close(1 - 0.020 * 50, 0))

# ── 標準8　調和多項式の数 ───────────────────────────────
M = sp.Matrix(3, 3, lambda i, j: sp.Symbol("M%d%d" % (min(i, j) + 1, max(i, j) + 1)))
rV = V(x, y, z)
M11, M22 = M[0, 0], M[1, 1]
five = (x * y, y * z, z * x, x**2 - y**2, 2 * z**2 - x**2 - y**2)
check("標準8(1) ∇²(rᵀMr) = 2 tr M、5つは調和", zero(lap((rV.T * M * rV)[0]) - 2 * M.trace()) and all(lap(e) == 0 for e in five))
check("標準8(1) 2乗の項の書きかえ", zero(M11 * x**2 + M22 * y**2 - (M11 + M22) * z**2 - (M11 - M22) / 2 * (x**2 - y**2) + (M11 + M22) / 2 * (2 * z**2 - x**2 - y**2)))
mon2 = [x**2, y**2, z**2, x * y, y * z, z * x]
check("標準8(1) 5つは1次独立（係数の行列の階数 5）", sp.Matrix([[sp.Poly(e, x, y, z).coeff_monomial(mm) for mm in mon2] for e in five]).rank() == 5)
Rm = sp.Matrix([[sp.cos(th), -sp.sin(th), 0], [sp.sin(th), sp.cos(th), 0], [0, 0, 1]]) * sp.Matrix([[1, 0, 0], [0, sp.cos(ph), -sp.sin(ph)], [0, sp.sin(ph), sp.cos(ph)]])
check("標準8(1) tr(RᵀMR) = tr M", sp.simplify((Rm.T * M * Rm).trace() - M.trace()) == 0)


def harm(n):
    mons = [x**i * y**j * z**(n - i - j) for i in range(n + 1) for j in range(n + 1 - i)]
    cs = sp.symbols("u0:%d" % len(mons))
    eqs = sp.Poly(lap(sum(c_ * m_ for c_, m_ in zip(cs, mons))), x, y, z).coeffs() if n >= 2 else []
    rk = sp.Matrix([[sp.diff(e, c_) for c_ in cs] for e in eqs]).rank() if eqs else 0
    return len(mons), len(eqs), len(mons) - rk


check("標準8(2) 3次：項 10、条件 3、残り 7", harm(3) == (10, 3, 7))
check("標準8(3) n = 2〜7 で 項 (n+1)(n+2)/2、条件 n(n−1)/2（独立）、残り 2n+1", all(harm(n) == ((n + 1) * (n + 2) // 2, n * (n - 1) // 2, 2 * n + 1) for n in range(2, 8)))
a_ = sp.symbols("a1:4")
b_ = sp.symbols("b1:7")
f3 = a_[0] * x**3 + a_[1] * y**3 + a_[2] * z**3 + b_[0] * x**2 * y + b_[1] * x**2 * z + b_[2] * y**2 * x + b_[3] * y**2 * z + b_[4] * z**2 * x + b_[5] * z**2 * y + sp.Symbol("c1") * x * y * z
check("標準8(2) ∇²f = 2(3a1+b3+b5)x + 2(3a2+b1+b6)y + 2(3a3+b2+b4)z", zero(lap(f3) - 2 * (3 * a_[0] + b_[2] + b_[4]) * x - 2 * (3 * a_[1] + b_[0] + b_[5]) * y - 2 * (3 * a_[2] + b_[1] + b_[3]) * z))
# z 軸のまわりに回しても変わらない3次の式：回転の微分 x∂f/∂y − y∂f/∂x = 0
gen = sp.Poly(sp.expand(x * sp.diff(f3, y) - y * sp.diff(f3, x)), x, y, z).coeffs()
inv = sp.solve(list(gen) + sp.Poly(lap(f3), x, y, z).coeffs(), list(a_) + list(b_) + [sp.Symbol("c1")], dict=True)[0]
finv = sp.factor(f3.subs(inv))
fz = z**3 - sp.Rational(3, 2) * z * (x**2 + y**2)
check("標準8(2) 回しても変わらない調和な3次式は z³ − (3/2)z(x²+y²) の定数倍だけ", len(finv.free_symbols - {x, y, z}) == 1 and sp.simplify(finv / fz).free_symbols.isdisjoint({x, y, z}) and lap(fz) == 0)
check("標準8(4) k = 1/3、x² = (2x²−y²−z²)/3 + r²/3", lap(x**2) == 2 and lap(x**2 + y**2 + z**2) == 6 and lap((2 * x**2 - y**2 - z**2) / 3) == 0 and zero(x**2 - (2 * x**2 - y**2 - z**2) / 3 - (x**2 + y**2 + z**2) / 3))
fv = lambda X, Y, Z: fz.subs({x: X, y: Y, z: Z}, simultaneous=True)  # noqa: E731
nbs = [fv(h, 0, 1), fv(-h, 0, 1), fv(0, h, 1), fv(0, -h, 1), fv(0, 0, 1 + h), fv(0, 0, 1 - h)]
check("標準8 確かめ 点(0,0,1)の値 1、横は 1−(3/2)h²、上下の和 2+6h²、平均 1", fv(0, 0, 1) == 1 and all(zero(e - 1 + sp.Rational(3, 2) * h**2) for e in nbs[:4]) and zero(nbs[4] + nbs[5] - 2 - 6 * h**2) and zero(sum(nbs) / 6 - 1))
check("標準8 確かめ n = 1 で 3、n = 0 で 1", harm(1)[2] == 3 and harm(0)[2] == 1)
check("標準8 誤り1 3つを足すと0、誤り2 ∇²(x³−3x²y) = 6x − 6y", zero((x**2 - y**2) + (y**2 - z**2) + (z**2 - x**2)) and zero(lap(x**3 - 3 * x**2 * y) - 6 * x + 6 * y))

# ── 標準9　地球の中の熱 ────────────────────────────────
qh, kap, Ts = sp.symbols("q_h kappa T_s", positive=True)
TE = Ts + qh * (R**2 - r**2) / (6 * kap)
check("標準9(1) κ∇²T + q = 0（デカルト座標でも）、T(R) = T_s、j = qr/3", zero(kap * sdiv(sp.diff(TE, r)) + qh) and zero(kap * lap(TE.subs(r**2, x**2 + y**2 + z**2)) + qh) and zero(TE.subs(r, R) - Ts) and zero(-kap * sp.diff(TE, r) - qh * r / 3))
check("標準9(1) 中心と表面の差 = j_s R/(2κ)", zero(TE.subs(r, 0) - Ts - (qh * R / 3) * R / (2 * kap)))
Re, js, kn, Dn = 6.4e6, 0.060, 3.0, 1.0e-6
dT = js * Re / (2 * kn)
check("標準9(2) q = 2.8e-8 W/m³、差 6.4e4 K、6e3 K の約10倍", shown(3 * js / Re, "2.8e-8") and shown(dT, "6.4e4") and round(dT / 6e3) in (10, 11))
check("標準9(3) R²/D = 4.1e19 s = 1.3e12 年（46億年の約300倍）、√(Dt) = 3.8e5 m（半径の6%）", shown(Re**2 / Dn, "4.1e19") and shown(Re**2 / Dn / 3.2e7, "1.3e12") and shown(Re**2 / Dn / 1.45e17 / 100, "3") and shown(math.sqrt(Dn * 1.45e17), "3.8e5") and shown(math.sqrt(14.5) * 1e5, "3.8e5") and shown(math.sqrt(Dn * 1.45e17) / Re * 100, "6"))
# (4) 同じ j_s でも、熱が表面の近く（外側 1/10 の殻）だけで出ていれば差は小さい
r1 = 0.9 * Re
qs = 3 * js * Re**2 / (Re**3 - r1**3)
dTs = quad(lambda q_: qs * (q_**3 - r1**3) / (3 * q_**2) / kn, r1, Re)[0]
check("標準9(4) 熱が浅いところだけで出れば、同じ j_s でも差は小さい（外側1割の殻だけなら約1割）", 0.05 < dTs / dT < 0.15 and close(qs * (Re**3 - r1**3) / (3 * Re**2), js))
check("標準9 確かめ 表面の坂 0.020 K/m（20 K/km）、中心まで続けば 1.3e5 K（差はその半分）", close(js / kn, 0.020) and shown(js / kn * Re, "1.3e5") and close(js / kn * Re / 2, dT))
check("標準9 確かめ κ→∞ で差 0、q→0 で差 0", sp.limit(qh * R**2 / (6 * kap), kap, sp.oo) == 0 and sp.limit(qh * R**2 / (6 * kap), qh, 0) == 0)
check("標準9 誤り1 j = qR³/(3r²) は中心で限りなく大きい", zero(qh * sp.Rational(4, 3) * pi * R**3 / (4 * pi * r**2) - qh * R**3 / (3 * r**2)) and sp.limit(qh * R**3 / (3 * r**2), r, 0) == sp.oo)
check("標準9 もう一歩 半径 100 km で 1.0e16 s ≈ 3億年", shown(1.0e5**2 / Dn, "1.0e16") and shown(1.0e16 / 3.2e7 / 1e8, "3"))

# ── 標準10　インクの広がり ─────────────────────────────
# でこぼこした初めの分布を、差分で追う（解の式は使わない）
D_, u_ = 0.02, 0.3
xs = np.linspace(-6, 8, 1401)
dx = xs[1] - xs[0]
n0 = np.exp(-(xs + 1)**2 / 0.1) + 0.6 * np.exp(-(xs - 0.7)**2 / 0.3)
nn_ = n0.copy()
dtt = 0.2 * dx * dx / D_
Nt = int(round(1.0 / dtt))


def rhs(w):
    return D_ * (np.roll(w, -1) - 2 * w + np.roll(w, 1)) / dx**2 - u_ * (np.roll(w, -1) - np.roll(w, 1)) / (2 * dx)


for _ in range(Nt):
    k1 = rhs(nn_)
    nn_ = nn_ + dtt * rhs(nn_ + 0.5 * dtt * k1)
T_ = Nt * dtt


def mom(w):
    N_ = w.sum() * dx
    X_ = (xs * w).sum() * dx / N_
    return N_, X_, ((xs - X_)**2 * w).sum() * dx / N_, (xs**2 * w).sum() * dx / N_


(N0, X0, S0, Q0), (N1, X1, S1, Q1) = mom(n0), mom(nn_)
check("標準10(1) 合計は変わらない（差分で追跡）", close(N0, N1, rel=1e-8))
check("標準10(2) 中心は速さ u で動く", close(X1 - X0, u_ * T_, rel=1e-4))
check("標準10(3) W は 2Dt だけふえる", close(S1 - S0, 2 * D_ * T_, rel=1e-3))
check("標準10 誤り2 x² の平均の増え方は 2D + 2uX（時間で積分して比べる）", close(Q1 - Q0, 2 * D_ * T_ + X1**2 - X0**2, rel=1e-3) and zero(sp.diff((X0 + u_ * t)**2, t) - 2 * u_ * (X0 + u_ * t)))
D10 = 5.0e-10
check("標準10(4) 2Dt = 3.0e-6 m²、t = 3.0e3 s = 50 分", close((2.0e-3)**2 - (1.0e-3)**2, 3.0e-6) and close(3.0e-6 / (2 * D10), 3.0e3) and close(3.0e3 / 60, 50))
# (5) 乱数の歩き：各成分に広がり 2Dτ の一歩を足していく（3次元）
Dr, tau, steps = 0.5, 0.01, 200
pos = np.zeros((40000, 3))
for _ in range(steps):
    pos += rng.choice([-1, 1], size=pos.shape) * math.sqrt(2 * Dr * tau)
check("標準10(5) 乱数で動かした粒の r² の平均 ≈ 6Dt", close((pos**2).sum(axis=1).mean(), 6 * Dr * tau * steps, rel=0.02) and lap(x**2 + y**2 + z**2) == 6)
check("標準10 確かめ L²/D = 2.0e3 s（L = 1.0 mm）", close((1.0e-3)**2 / D10, 2.0e3))
check("標準10 誤り1 1.0e3 s（約17分、3分の1）、そのとき √W ≈ 1.4 mm", close((1.0e-3)**2 / (2 * D10), 1.0e3) and shown(1.0e3 / 60, "17") and shown(math.sqrt(2.0), "1.4"))
hills = ((1.0, 0.03, 0.45), (1.75, 0.09, 0.7), (2.5, 0.03, 0.2))
sg2, cc, w0, D2, u2 = sp.symbols("sg2 cc w0 D2 u2", positive=True)
ghill = sp.exp(-(x - cc - u2 * t)**2 / (2 * (w0 + 2 * D2 * t))) / sp.sqrt(2 * pi * (w0 + 2 * D2 * t))
check("標準10 図1 山の1つずつが ∂n/∂t = −u∂n/∂x + D∂²n/∂x² を満たす（広がりの2乗に 0.4 を足して描いた）", sp.simplify((sp.diff(ghill, t) + u2 * sp.diff(ghill, x) - D2 * sp.diff(ghill, x, 2)) / ghill) == 0 and len(hills) == 3)

print("\n" + ("すべて OK" if ok_all else "NG あり"))
raise SystemExit(0 if ok_all else 1)
