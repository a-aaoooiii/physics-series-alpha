#!/usr/bin/env python3
"""問題集 第19巻「静磁場」標準1〜9 の検算。
問題文の答え・解説の途中の結果・よくある誤りの値・確かめの極限と数値・ヒントと図の中の数値を、
解説の式をなぞらず、SymPy の計算か、運動や磁場を直接追う数値計算で確かめる。
≈ の右の値は、丸める前の値を四捨五入して一致するかで比べる。
使い方: python3 -B ja/problems/p19/checks/check_p19_hyojun.py   （各行が OK なら合格）"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import minimize_scalar
from scipy.special import ellipe, ellipk

ok_all = True
pi = math.pi
MU0 = 4 * pi * 1e-7
EPS0 = 8.85e-12
E = 1.6e-19
ME = 9.1e-31
MP = 1.67e-27
R_ = sp.Rational


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(a, b, tol=1e-6):
    return abs(float(a) - float(b)) <= tol * abs(float(b))


def zz(e):
    return sp.simplify(sp.expand(sp.simplify(e))) == 0


def shown(val, txt):
    """丸める前の値 val を、原稿の数 txt（"2.5e-13" のような文字列）の桁で四捨五入すると一致するか。"""
    d, t = Decimal(repr(float(val))), Decimal(txt)
    return d.quantize(Decimal((0, (1,), t.as_tuple().exponent)), rounding=ROUND_HALF_UP) == t


x, y, z = sp.symbols("x y z", real=True)
s, a, d, n, I, mu0, m, q, v, g, J, K, k, R, L = sp.symbols("s a d n I mu_0 m q v g J K k R L", positive=True)

# ══ 標準1　電荷の流れ ══════════════════════════════════════
lam, e0 = sp.symbols("lambda epsilon_0", positive=True)
FE, FB = lam * lam / (2 * sp.pi * e0 * d), (lam * v) * mu0 * (lam * v) / (2 * sp.pi * d)
check("標準1(1) 磁場の力は μ0λ²v²/(2πd)、電場の力の μ0ε0v² 倍", zz(FB - mu0 * lam**2 * v**2 / (2 * sp.pi * d)) and zz(FB / FE - mu0 * e0 * v**2))
# 向き：+x へ進む2本（y = 0 と y = d）。y = d の正の電荷が受ける力
Bz_at = 1.0  # y = 0 の +x の電流は、y = d > 0 に +z の磁場（e_x × e_y = e_z）
fm = np.cross([1.0, 0, 0], [0, 0, Bz_at])
check("標準1(1) 同じ向きの電流の磁場の力は引き合う向き（−y）", fm[1] < 0 and np.cross([1, 0, 0], [0, 1, 0])[2] > 0)
v0 = 1 / math.sqrt(MU0 * EPS0)
check("標準1(2) μ0 = 1.257e-6、μ0ε0 ≈ 11.1e-18、√11.1 = 3.33、平方根 3.33e-9、v0 ≈ 3.0e8 m/s", shown(MU0, "1.257e-6") and shown(MU0 * EPS0, "11.1e-18") and shown(math.sqrt(11.1), "3.33") and shown(math.sqrt(MU0 * EPS0), "3.33e-9") and shown(v0, "3.0e8") and shown(1 / 3.33e-9, "3.0e8"))
vd = 7.4e-5
check("標準1(3) v/v0 ≈ 2.47e-13、2乗 ≈ 6.1e-26", shown(vd / 3.0e8, "2.47e-13") and shown((vd / v0) ** 2, "6.1e-26") and shown(vd / v0, "2.5e-13"))
le = 8.5e28 * E * 1.0e-6
check("標準1(3) 電流は 1.0 A（銅線の電子の速さと合う）", rel(le * vd, 1.0, 0.01))
check("標準1(4) λe = 1.36e4 C/m、I/v0 ≈ 3.3e-9 C/m、fλe も同じ", shown(le, "1.36e4") and shown(1.0 / v0, "3.3e-9") and rel(le * vd / v0, 3.3e-9, 0.02))
fsol = sp.symbols("f", positive=True)
sol = sp.solve(sp.Eq((fsol * lam) ** 2 / (2 * sp.pi * e0 * d), FB), fsol)
check("標準1(4) f = v√(μ0ε0)（d によらない）", len(sol) == 1 and zz(sol[0] - v * sp.sqrt(mu0 * e0)))
check("標準1(4) 2.5e-13 は4兆分の1", rel(1 / 4e12, 2.5e-13, 1e-9))
check("標準1 確かめ d = 1.0 cm：磁場の力 2.0e-5 N、1/(2πε0) = 1.8e10、電場の力 2.0e-5 N", shown(2e-7 / 0.010, "2.0e-5") and shown(1 / (2 * pi * EPS0), "1.8e10") and shown((1.0 / v0) ** 2 / (2 * pi * EPS0) / 0.010, "2.0e-5") and shown(1.8e10 * 3.33e-9**2 / 0.010, "2.0e-5"))
check("標準1 誤り2 比 μ0ε0v が 1 になる値 1/(μ0ε0) ≈ 9.0e16（単位 m²/s²）", shown(1 / (MU0 * EPS0), "9.0e16"))
wrong = 1.36e4 * (vd / v0) ** 2
check("標準1 誤り3 余る電荷 ≈ 8.3e-22 C、電子1個の約200分の1", shown(wrong, "8.3e-22") and 180 < E / wrong < 220)

# ══ 標準2　向かいの極板に届かない電子 ════════════════════════════
V2, d2 = 320.0, 5.0e-3
vxB = sp.Matrix([sp.Symbol("vx"), sp.Symbol("vy"), 0]).cross(sp.Matrix([0, 0, sp.Symbol("B")]))
check("標準2(1) v × B = (v_y B, −v_x B, 0)", vxB == sp.Matrix([sp.Symbol("vy") * sp.Symbol("B"), -sp.Symbol("vx") * sp.Symbol("B"), 0]))
check("標準2(2) 2mV/e = 36.4e-10、√36.4 = 6.03、B_c ≈ 1.2e-2 T", rel(2 * ME * V2 / E, 36.4e-10, 1e-9) and shown(math.sqrt(36.4), "6.03") and shown(math.sqrt(2 * ME * V2 / E) / d2, "0.012"))
Bc = math.sqrt(2 * ME * V2 / E) / d2


def fly(prof, b):
    """実際の数値（SI を極板の間隔と時間で割った形）で運動方程式を追い、届いた高さ、そこでの v_x、途中の (y, v_x, 磁束) を返す。"""
    w0 = E * V2 / (ME * d2 * d2)  # 1/s²
    tau = 1 / math.sqrt(w0)
    be = E * b * Bc / ME * tau
    f = lambda t, w: [w[2], w[3], -be * w[3] * prof(w[1]), 1 + be * w[2] * prof(w[1]), w[3] * prof(w[1])]
    hit = lambda t, w: w[1] - 1
    hit.terminal = True
    top = lambda t, w: w[3] if t > 1e-3 else 1.0
    top.terminal = True
    so = solve_ivp(f, [0, 60], [0, 0, 0, 0, 0], rtol=1e-9, atol=1e-11, max_step=0.01, events=(hit, top))
    return so.y[1].max(), so, be


uni = lambda u: 1.0
upp = lambda u: 2.0 if u > 0.5 else 0.0
low = lambda u: 2.0 if u <= 0.5 else 0.0
_, so2, be2 = fly(uni, 1.3)
check("標準2(1) 運動を追っても m v_x = −e∫B dy（一様、1.3B_c）", np.allclose(so2.y[2], -be2 * so2.y[4], atol=1e-6))
_, so2, be2 = fly(upp, 1.3)
check("標準2(1) 運動を追っても m v_x = −e∫B dy（上半分に集めた磁場）", np.allclose(so2.y[2], -be2 * so2.y[4], atol=1e-3))
check("標準2(2) 一様：0.99B_c で届き、1.01B_c で届かない", fly(uni, 0.99)[0] > 0.9999 and fly(uni, 1.01)[0] < 0.99)
check("標準2(3) 届く高さ (B_c/B)²：1.5B_c で 0.44d、2B_c で 1/4、3B_c で 1/9", all(rel(fly(uni, b)[0], 1 / b**2, 2e-3) for b in (1.5, 2.0, 3.0)) and shown(1 / 1.5**2, "0.44"))
check("標準2(4) 正の極板の側に集める：境目は B_c（0.98 で届き、1.02 で届かない）", fly(upp, 0.98)[0] > 0.9999 and fly(upp, 1.02)[0] < 0.995)
check("標準2(4) 負の極板の側に集める：境目は B_c/√2 ≈ 0.71B_c（0.70 で届き、0.72 で届かない）", fly(low, 0.70)[0] > 0.9999 and fly(low, 0.72)[0] < 0.6 and shown(1 / math.sqrt(2), "0.71"))
u = sp.symbols("u", real=True)
check("標準2(4) u − (2u − 1)² = (4u − 1)(1 − u)、1/2 ≤ u ≤ 1 で 0 以上", zz(u - (2 * u - 1) ** 2 - (4 * u - 1) * (1 - u)) and all((4 * t - 1) * (1 - t) >= 0 for t in np.linspace(0.5, 1, 101)))
check("標準2 図2(b) (c) は B = B_c で y = d/4 で折り返す", rel(fly(low, 1.0)[0], 0.25, 2e-3))
vx2 = E * Bc * d2 / ME
check("標準2 確かめ 極板での横向きの速さ ≈ 1.06e7 m/s、5.1e-17 J = 320 eV", shown(vx2, "1.06e7") and shown(0.5 * ME * vx2**2, "5.1e-17") and rel(0.5 * ME * vx2**2 / E, 320, 1e-9))
check("標準2 誤り2 半径 = d とおいた式は (2) と同じ。1.5B_c では d/1.5 = 0.67d", rel(ME * math.sqrt(2 * E * V2 / ME) / (E * d2), Bc, 1e-12) and shown(1 / 1.5, "0.67"))
check("標準2 誤り3 負の側に集めて B_c：y = d/2 で横向きに eV が要るが、受け取るのは eV/2", rel(0.5 * ME * (E * (2 * Bc * d2 / 2) / ME) ** 2, E * V2, 1e-9))

# ══ 標準3　粒子の軌道を、導線でまねる ═══════════════════════════
pq = MP * 1.2e7 / E
check("標準3(3) mv/q ≈ 0.125 T·m、張力 ≈ 0.25 N、おもり ≈ 0.026 kg、半径 0.50 m", shown(pq, "0.125") and shown(2.0 * pq, "0.25") and shown(2.0 * pq / 9.8, "0.026") and shown(0.25 / 9.8, "0.026") and shown(pq / 0.25, "0.50"))




Bf = lambda px, py: 0.25 * (1 + 0.8 * px + 0.5 * py)  # 場所で違う磁場（T）
qm = E / MP
part = solve_ivp(lambda t, w: [w[2], w[3], qm * w[3] * Bf(w[0], w[1]), -qm * w[2] * Bf(w[0], w[1])], [0, 0.8 / 1.2e7], [0, 0, 1.2e7, 0], rtol=1e-10, atol=1e-9).y
Iw, Tw = 2.0, 2.0 * pq
# 導線：T dt/dl + I (−t) × B = 0（t は粒子の進む向き、電流は逆向き）。張力も未知として追う
wire = solve_ivp(lambda l, w: [w[2], w[3], Iw * w[3] * Bf(w[0], w[1]) / Tw, -Iw * w[2] * Bf(w[0], w[1]) / Tw], [0, 0.8], [0, 0, 1, 0], rtol=1e-10, atol=1e-12).y
check("標準3(4) 場所で違う磁場でも、T/I = mv/q で電流が逆向きなら、導線の形と軌道が重なる（0.8 m 先で 1 nm 以内）", np.allclose(wire[:2, -1], part[:2, -1], atol=1e-7))
same = solve_ivp(lambda l, w: [w[2], w[3], -Iw * w[3] * Bf(w[0], w[1]) / Tw, Iw * w[2] * Bf(w[0], w[1]) / Tw], [0, 0.8], [0, 0, 1, 0], rtol=1e-10, atol=1e-12).y
check("標準3 誤り1 電流を同じ向きにすると、反対側へ曲がる", same[1, -1] * part[1, -1] < 0)
check("標準3(4) 速さは変わらない", rel(math.hypot(part[2, -1], part[3, -1]), 1.2e7, 1e-7))
# (1)：半円の導線の両端の張力 2T と、磁場の力の合計 I·B·2R
rr = 0.50
Fsum = quad(lambda t: Iw * 0.25 * rr * math.sin(t), 0, pi)[0]
check("標準3(1) 半円でのつり合い 2T = ∫IB sinθ R dθ から R = T/(IB)", rel(Fsum, 2 * Iw * 0.25 * rr, 1e-9))
check("標準3 誤り2 R = 2T/(πIB) ≈ 0.32 m", shown(2 * 0.25 / (pi * 2.0 * 0.25), "0.32"))
wgt = 8.96e3 * 2.0e-7 * 9.8
check("標準3 確かめ 銅線の重さ ≈ 0.018 N/m、磁場の力 0.50 N/m、約30分の1", shown(wgt, "0.018") and rel(2.0 * 0.25, 0.50, 1e-12) and 27 < 0.50 / wgt < 31)

# ══ 標準4　一方をしぼると ═════════════════════════════════════
B4 = sp.Matrix([g * y, g * x, 0])
check("標準4(1) div B = 0、rot B = 0", zz(sp.diff(B4[0], x) + sp.diff(B4[1], y)) and zz(sp.diff(B4[1], x) - sp.diff(B4[0], y)))
F4 = q * sp.Matrix([0, 0, v]).cross(B4)
check("標準4(2) F = qvg(−x, y, 0)", F4 == sp.Matrix([-q * v * g * x, q * v * g * y, 0]))
kk = sp.sqrt(q * g / (m * v))
check("標準4(2) x = x0 cos kz、y = y0 cosh kz が d²x/dz² = −k²x、d²y/dz² = k²y を満たし、z = 0 で傾き 0", zz(sp.diff(sp.cos(kk * z), z, 2) + kk**2 * sp.cos(kk * z)) and zz(sp.diff(sp.cosh(kk * z), z, 2) - kk**2 * sp.cosh(kk * z)) and sp.diff(sp.cosh(kk * z), z).subs(z, 0) == 0)
check("標準4(2) k² = 2.0/0.125 = 16、k = 4.0、z = π/8 ≈ 0.39 m、cosh(π/2) ≈ 2.5", rel(2.0 / 0.125, 16, 1e-12) and shown(pi / 8, "0.39") and shown(3.14 / 8.0, "0.39") and shown(math.cosh(pi / 2), "2.5"))
k4 = 4.0
so4 = solve_ivp(lambda t, w: [w[3], w[4], w[5], -k4**2 * w[0] * w[5], k4**2 * w[1] * w[5], k4**2 * (w[3] * w[0] - w[4] * w[1])], [0, pi / 8], [1e-3, 1e-3, 0, 0, 0, 1.0], rtol=1e-10, atol=1e-13).y[:, -1]
check("標準4(2) v_z も変わるとして運動を追っても、x ≈ 0、y ≈ 2.5 倍（v_z の変化は 1e-4 以下）", abs(so4[0]) < 1e-6 and rel(so4[1] / 1e-3, math.cosh(pi / 2), 1e-3) and abs(so4[5] - 1) < 1e-4)
Bx, By, Bzf = (sp.Function(nm)(x, y, z) for nm in ("B_x", "B_y", "B_z"))
Fg = q * sp.Matrix([0, 0, v]).cross(sp.Matrix([Bx, By, Bzf]))
check("標準4(3) ∂F_x/∂x + ∂F_y/∂y = −qv (rot B)_z", zz(sp.diff(Fg[0], x) + sp.diff(Fg[1], y) + q * v * (sp.diff(By, x) - sp.diff(Bx, y))))
f4, l4, x1 = sp.symbols("f l x_1", positive=True)
for sg, nm in ((-1, "x"), (1, "y")):
    s1 = sg * x1 / f4
    p2 = x1 + s1 * l4
    s2 = s1 - sg * p2 / f4
    check(f"標準4(4) {nm} の向き：2つ目での位置 {nm}1(1 {'−' if sg < 0 else '+'} ℓ/f)、出口の傾き −{nm}1 ℓ/f²", zz(p2 - x1 * (1 + sg * l4 / f4)) and zz(s2 + x1 * l4 / f4**2))
check("標準4(4) f²/ℓ = 2.5 m、確かめの 2.0 m と 3.0 m", rel(0.5**2 / 0.1, 2.5, 1e-12) and rel((1 - 0.2) * 2.5, 2.0, 1e-12) and rel((1 + 0.2) * 2.5, 3.0, 1e-12))
check("標準4 図1(b) f = 1、ℓ = 0.5：x は 0.5 → 1.0 先、y は 1.5 → 3.0 先で軸", rel(0.5 / 0.5, 1.0) and rel(1.5 / 0.5, 3.0))
check("標準4 誤り1 あいだの移動を忘れると傾き 0", zz(-x1 / f4 + x1 / f4))
check("標準4 もう一歩 短い装置の 1/f = k²×長さ：f = 0.50 m は g = 20 T/m なら 1.25 cm（ℓ = 10 cm より短い）", rel(1 / 0.5 / (20 / 0.125), 0.0125, 1e-9))

# ══ 標準5　電流の板 ════════════════════════════════════════
Bu = -mu0 * J * z
check("標準5(1) −dB_y/dz = μ0J、z = a で −μ0K/2（K = 2aJ）", zz(-sp.diff(Bu, z) - mu0 * J) and zz(Bu.subs(z, a) + mu0 * (2 * a * J) / 2))
check("標準5(2) 一様：∫J B_y dz = −μ0J²a²/2 = −B0²/(2μ0)", zz(sp.integrate(J * Bu, (z, 0, a)) + mu0 * J**2 * a**2 / 2) and zz(mu0 * J**2 * a**2 / 2 - (mu0 * J * a) ** 2 / (2 * mu0)))
Jn = J * (1 - z**2 / a**2)
Bn = -mu0 * sp.integrate(Jn.subs(z, u), (u, 0, z))
Kn = sp.integrate(Jn, (z, -a, a))
check("標準5 確かめ J0(1−z²/a²)：K = 4J0a/3、B_y = −μ0J0(z − z³/3a²)、積分 −(2/9)μ0J0²a² = −B0²/(2μ0)、B0 = 2μ0J0a/3", zz(Kn - R_(4, 3) * J * a) and zz(Bn + mu0 * J * (z - z**3 / (3 * a**2))) and zz(sp.integrate(Jn * Bn, (z, 0, a)) + R_(2, 9) * mu0 * J**2 * a**2) and zz((mu0 * Kn / 2) ** 2 / (2 * mu0) - R_(2, 9) * mu0 * J**2 * a**2) and zz(mu0 * Kn / 2 - R_(2, 3) * mu0 * J * a))
rng = np.random.default_rng(19)
cf = rng.uniform(0.2, 2, 4)
Jr = lambda t: cf[0] + cf[1] * t**2 + cf[2] * abs(t) + cf[3] * math.cos(3 * t)
Br = lambda t: -quad(Jr, 0, t)[0]
check("標準5(2) でたらめな上下対称の分布でも、力 = −B0²/2（μ0 = 1）", rel(quad(lambda t: Jr(t) * Br(t), 0, 1)[0], -Br(1) ** 2 / 2, 1e-8))
check("標準5 図2(a) 破線 −1.5(u − u³/3) は u = ±1 で ∓1", rel(1.5 * (1 - 1 / 3), 1.0))
# (3) 薄い層のソレノイド：円電流の層を B_z(s) = μ0∫_s J ds として、外向きの力
tk = 0.01
Js = lambda ss: 1 + 40 * (ss - 1) + 2000 * (ss - 1) ** 2
Bs = lambda ss: quad(Js, ss, 1 + tk)[0]
check("標準5(3) 薄い巻き線の層：∫J B ds = B²/2（分布によらない）、電流で重みをつけた磁場の平均は B/2", rel(quad(lambda ss: Js(ss) * Bs(ss), 1, 1 + tk)[0], Bs(1) ** 2 / 2, 1e-8) and rel(quad(lambda ss: Js(ss) * Bs(ss), 1, 1 + tk)[0] / quad(Js, 1, 1 + tk)[0], Bs(1) / 2, 1e-8))
p5 = 10.0**2 / (2 * MU0)
check("標準5(4) p ≈ 4.0e7 N/m²、大気圧の約400倍、T = pR ≈ 1.2e7 N、t ≈ 0.030 m", shown(p5, "4.0e7") and 390 < p5 / 1.0e5 < 410 and shown(p5 * 0.30, "1.2e7") and shown(1.2e7 / 4.0e8, "0.030") and shown(p5 * 0.30 / 4.0e8, "0.030") and shown(100 / (2 * 1.26e-6), "4.0e7"))
check("標準5(4) 半円の力の合計 ∫pR cosθ dθ = 2pR、張力は約1200トンの重さ", rel(quad(math.cos, -pi / 2, pi / 2)[0], 2.0) and 1150 < p5 * 0.30 / 9.8 / 1000 < 1250)
check("標準5 誤り1 KB = B²/μ0 ≈ 8.0e7、厚さ 6.0 cm／誤り2 πpR/2 ≈ 1.9e7 N", shown(2 * p5, "8.0e7") and shown(2 * p5 * 0.30 / 4.0e8, "0.060") and shown(pi * p5 * 0.30 / 2, "1.9e7"))

# ══ 標準6　いちばん強く引かれる場所 ═══════════════════════════════
zp = sp.symbols("z_p", positive=True)
Bl = mu0 * I * R**2 / (2 * (R**2 + z**2) ** R_(3, 2))
F6 = m * sp.diff(Bl, z)
check("標準6(1) F_z = −3μ0ImR²z/(2(R²+z²)^{5/2})", zz(F6 + 3 * mu0 * I * m * R**2 * z / (2 * (R**2 + z**2) ** R_(5, 2))))
check("標準6(2) z(R²+z²)^{−5/2} の微分は (R²−4z²)/(R²+z²)^{7/2}、最大は z = R/2", zz(sp.diff(z * (R**2 + z**2) ** R_(-5, 2), z) - (R**2 - 4 * z**2) / (R**2 + z**2) ** R_(7, 2)) and rel(minimize_scalar(lambda t: -t / (1 + t * t) ** 2.5, bounds=(0, 3), method="bounded").x, 0.5, 1e-4))
c6 = float(24 * sp.sqrt(5) / 125)
check("標準6(2) 最大値 24√5/125 ≈ 0.429、(5/4)^{5/2} = 25√5/32", zz(-F6.subs(z, R / 2) - 24 * sp.sqrt(5) / 125 * mu0 * I * m / R**2) and shown(c6, "0.429") and zz(R_(5, 4) ** R_(5, 2) - 25 * sp.sqrt(5) / 32) and shown(math.sqrt(5), "2.236"))
u6 = MU0 * 200 * 0.20 / 0.10**2
check("標準6(2) μ0Im/R² ≈ 5.03e-3 N、力 ≈ 2.2e-3 N（2.16e-3 N）、誤り3 の2倍 ≈ 4.3e-3 N", shown(u6, "5.03e-3") and shown(c6 * u6, "2.2e-3") and shown(c6 * u6, "2.16e-3") and shown(2 * c6 * u6, "4.3e-3"))
b1 = lambda t: 0.5 * (1 + t * t) ** -1.5
s1f = lambda t: -1.5 * t * (1 + t * t) ** -2.5
b2 = lambda t, h=1e-3: (b1(t + h) - 2 * b1(t) + b1(t - h)) / h**2
check("標準6(3) z = ±R/2 で B の2階微分 0。|z| < R/2 で上に凸、外で下に凸", abs(b2(0.5)) < 1e-5 and b2(0.3) < 0 and b2(0.8) > 0 and b2(0.0) < 0)
check("標準6(4) 1つの円電流の z = R/2 の磁場は (4√5/25) ≈ 0.358 μ0I/R、同じ向きの和 0.716、逆向きの傾き 0.859", shown(b1(0.5), "0.358") and rel(b1(0.5), 4 * math.sqrt(5) / 25, 1e-12) and shown(2 * b1(0.5), "0.716") and shown(2 * c6, "0.859"))
sm = lambda t: b1(t + 0.5) + b1(t - 0.5)
df = lambda t: -b1(t + 0.5) + b1(t - 0.5)
check("標準6(4) 同じ向き：まん中で傾き 0、2階微分 0。逆向き（z = −R/2 を逆）：磁場 0、傾き +0.859", abs(sm(1e-4) - sm(-1e-4)) < 1e-12 and abs(sm(0.01) - 2 * sm(0) + sm(-0.01)) / 1e-4 < 1e-2 and abs(df(0)) < 1e-15 and rel((df(1e-4) - df(-1e-4)) / 2e-4, 2 * c6, 1e-6))
check("標準6 確かめ R/10 ずれ：0.3153 + 0.4002 = 0.7155（まん中 0.7155、差 0.01%）", shown(b1(0.6), "0.3153") and shown(b1(0.4), "0.4002") and shown(sm(0.1), "0.7155") and shown(sm(0), "0.7155") and shown((1 - sm(0.1) / sm(0)) * 100, "0.01"))
check("標準6 確かめ 傾き 0.4172 + 0.4140 = 0.831、3% 小さい", shown(-s1f(0.6), "0.4172") and shown(-s1f(0.4), "0.4140") and shown(-s1f(0.6) - s1f(0.4), "0.831") and shown((1 - (-s1f(0.6) - s1f(0.4)) / (2 * c6)) * 100, "3"))
Mm = I * sp.pi * R**2
check("標準6 確かめ 遠くの力 3μ0ImR²/(2z⁴) = 3μ0Mm/(2πz⁴)", zz(sp.limit(-F6.subs(z, zp) * zp**4, zp, sp.oo) - R_(3, 2) * mu0 * I * m * R**2) and zz(3 * mu0 * Mm * m / (2 * sp.pi) - R_(3, 2) * mu0 * I * m * R**2))
sl = -R_(3, 2) * z * (1 + z**2) ** R_(-5, 2)
check("標準6 もう一歩 間隔 √3R で、傾きの2階微分がまん中で 0、傾きは 0.859 の約4分の3", zz(sp.diff(sl, z, 2).subs(z, sp.sqrt(3) / 2)) and shown(float(sl.subs(z, sp.sqrt(3) / 2) / sl.subs(z, R_(1, 2))), "0.75"))

# ══ 標準7　ソレノイドの端 ══════════════════════════════════════


def loop_B(ss, zz_):
    """半径1、μ0I = 1 の円電流の (B_s, B_z)（楕円積分）。"""
    al2 = 1 + ss**2 + zz_**2 - 2 * ss
    be2 = 1 + ss**2 + zz_**2 + 2 * ss
    k2 = 1 - al2 / be2
    Kk, Ee = ellipk(k2), ellipe(k2)
    be = np.sqrt(be2)
    Bz_ = 1 / (2 * pi * al2 * be) * ((1 - ss**2 - zz_**2) * Ee + al2 * Kk)
    Bs_ = zz_ / (2 * pi * al2 * be * ss) * ((1 + ss**2 + zz_**2) * Ee - al2 * Kk)
    return Bs_, Bz_


def half_B(ss, zc):
    """z ≤ 0 の半分だけのソレノイド（μ0nI = 1）の点 (ss, zc) の磁場。z' = 0 から −∞ まで足す。"""
    f = lambda t, i: loop_B(ss, zc + t)[i]
    out = []
    for i in (0, 1):
        val = quad(f, 0, 3, args=(i,), limit=400)[0] + quad(f, 3, 300, args=(i,), limit=400)[0]
        out.append(val)
    out[1] += 0.25 / 300**2  # 300 より遠くは軸の上の双極子で足す
    return out


for ss in (0.2, 0.5, 0.9):
    check(f"標準7(1) 端の面 s = {ss}R で B_z = μ0nI/2", rel(half_B(ss, 0.0)[1], 0.5, 1e-4))
for ss in (1.2, 2.0, 5.0):
    b_s, b_z = half_B(ss, 0.0)
    check(f"標準7(1)(3) 端の面 s = {ss}R で B_z = 0、B_s > 0（面にそって外向き）", abs(b_z) < 1e-4 and b_s > 0)
A1, A2, C1, C2, C3 = sp.symbols("A1 A2 C1 C2 C3", real=True)
u1, u2 = sp.Matrix([A1, A2, 0]).cross(sp.Matrix([C1, C2, C3])), sp.Matrix([A1, A2, 0]).cross(sp.Matrix([C1, C2, -C3]))
check("標準7(1) 鏡に映した部分の外積：z 成分は同じ、x・y 成分は逆", zz(u1[2] - u2[2]) and zz(u1[0] + u2[0]) and zz(u1[1] + u2[1]) and u1 == sp.Matrix([A2 * C3, -A1 * C3, A1 * C2 - A2 * C1]))
side = quad(lambda t: half_B(1.05, -t)[0] * 2 * pi * 1.05, 0, 6, limit=60)[0]
deep = quad(lambda ss: half_B(ss, -6.0)[1] * 2 * pi * ss, 1e-3, 0.98)[0]
check("標準7(2) 壁のすぐ外（1.05R、奥行き 6R まで）を横切って出る磁束 ≈ Φ/2", rel(side, pi / 2, 0.06))
check("標準7(3) s1 = √2 s0、境目 R/√2 ≈ 0.71R、内側の磁束は Φ/2、誤り2（2倍）なら Φ/4", rel(0.5 * 2 * 0.3**2, 0.3**2) and shown(1 / math.sqrt(2), "0.71") and rel(pi * 0.5, pi / 2) and rel(pi * 0.25, pi / 4))
# 流線を実際に追う：奥の s0 から
def stream(s0):
    f = lambda t, w: np.array(half_B(w[0], w[1])) / math.hypot(*half_B(w[0], w[1]))
    ev = lambda t, w: w[1]
    ev.terminal = True
    ev3 = lambda t, w: w[0] - 0.985
    ev3.terminal = True
    so = solve_ivp(f, [0, 12], [s0, -8.0], rtol=1e-6, atol=1e-8, events=(ev, ev3), max_step=0.3)
    return so.y[0, -1], so.y[1, -1]


e1, e2 = stream(0.5), stream(0.8)
check("標準7(3) 流線を追う：奥で 0.5R → 端の面の 0.707R、0.8R → 端に着く前に壁へ", rel(e1[0], 0.5 * math.sqrt(2), 0.01) and abs(e1[1]) < 1e-6 and e2[0] > 0.98 and e2[1] < -0.02)
ax = lambda zz_: 0.5 * (1 - zz_ / math.sqrt(1 + zz_**2))
check("標準7(4) 軸の上の式（z = 0.7R で直接の和と一致）", rel(half_B(1e-3, 0.7)[1], ax(0.7), 1e-3))
check("標準7(4) z ≫ R で Φ/(4πz²)、z = 10R で近似は 0.7% 大きい", zz(sp.limit((1 - zp / sp.sqrt(1 + zp**2)) / 2 * zp**2, zp, sp.oo) - R_(1, 4)) and shown((0.25 / 100 / ax(10) - 1) * 100, "0.7"))
check("標準7 確かめ 軸の上：z = 0 で 1/2、z → −∞ で 1", ax(0) == 0.5 and rel(ax(-1e4), 1.0, 1e-7))
bsum = [half_B(1.7, 0.6)[1] + half_B(1.7, -0.6)[1], half_B(0.6, 0.6)[1] + half_B(0.6, -0.6)[1]]
check("標準7 2つの半分の和：外で 0、中で μ0nI", abs(bsum[0]) < 2e-4 and rel(bsum[1], 1.0, 1e-3))

# ══ 標準8　流線は A の等高線 ══════════════════════════════════
Azf = sp.Function("A_z")(x, y)
Bv = sp.Matrix([sp.diff(Azf, y), -sp.diff(Azf, x)])
check("標準8(1) B·∇A_z = 0、B = ∇A_z × e_z", zz(Bv[0] * sp.diff(Azf, x) + Bv[1] * sp.diff(Azf, y)) and sp.Matrix([sp.diff(Azf, x), sp.diff(Azf, y), 0]).cross(sp.Matrix([0, 0, 1]))[:2] == list(Bv))
A1w = -mu0 * I / (2 * sp.pi) * sp.log(sp.sqrt(x**2 + y**2))
check("標準8 1本の A_z から直線電流の磁場 μ0I/(2π)(−y, x)/s²", zz(sp.diff(A1w, y) + mu0 * I * y / (2 * sp.pi * (x**2 + y**2))) and zz(-sp.diff(A1w, x) - mu0 * I * x / (2 * sp.pi * (x**2 + y**2))))
tt = sp.symbols("t", real=True)
xc, rc = d * (k**2 + 1) / (k**2 - 1), 2 * d * k / (k**2 - 1)
X8, Y8 = xc + rc * sp.cos(tt), rc * sp.sin(tt)
check("標準8(2) 中心 (k²+1)d/(k²−1)、半径 2kd/(k²−1) の円の上で s₋² = k²s₊²", zz((X8 + d) ** 2 + Y8**2 - k**2 * ((X8 - d) ** 2 + Y8**2)) and zz(xc**2 - d**2 - rc**2))
check("標準8(2) k = 2：5d/3・4d/3、k = 4：17d/15・8d/15。k = 2 の円は x 軸と d/3、3d で交わる", [xc.subs(k, 2), rc.subs(k, 2), xc.subs(k, 4), rc.subs(k, 4)] == [5 * d / 3, 4 * d / 3, 17 * d / 15, 8 * d / 15] and (xc - rc).subs(k, 2) == d / 3 and (xc + rc).subs(k, 2) == 3 * d)
check("標準8(2) k = 4 の円は x = 3d/5 で x 軸と交わる。k = 1/2、1/4 は左右対称", (xc - rc).subs(k, 4) == 3 * d / 5 and xc.subs(k, R_(1, 2)) == -5 * d / 3 and xc.subs(k, R_(1, 4)) == -17 * d / 15)
fl8 = lambda p, r: quad(lambda t: 1 / (1 + t) + 1 / (1 - t), p, r)[0]
check("標準8(3) x 軸の上の磁場の積分：0〜d/3 と d/3〜3d/5 はどちらも ln 2（μ0I/2π を単位）", rel(fl8(0, 1 / 3), math.log(2), 1e-9) and rel(fl8(1 / 3, 3 / 5), math.log(2), 1e-9))
r2 = x**2 + y**2
sp2, sm2 = (x - d) ** 2 + y**2, (x + d) ** 2 + y**2
check("標準8(4) s₊s₋ = d² は (x²+y²)² = 2d²(x²−y²)、(r²+d²)² − 4d²x² = d⁴", zz(sp2 * sm2 - d**4 - (r2**2 - 2 * d**2 * (x**2 - y**2))) and zz(sp2 * sm2 - ((r2 + d**2) ** 2 - 4 * d**2 * x**2)))
A8 = -sp.log(sp2 * sm2 / d**4) / 2
check("標準8(4) 原点で磁場 0、2階微分は x と y で逆符号・同じ大きさ（直角に交わる）", sp.diff(A8, x).subs({x: 0, y: 0}) == 0 and sp.diff(A8, y).subs({x: 0, y: 0}) == 0 and zz((sp.diff(A8, x, 2) + sp.diff(A8, y, 2)).subs({x: 0, y: 0})) and zz(sp.diff(A8, x, y).subs({x: 0, y: 0})))
check("標準8(4) 8の字は x 軸と ±√2 d、軸の上では |x²−d²| = s₊s₋、y²+d² = s₊s₋", zz((sp2 * sm2).subs({y: 0, x: sp.sqrt(2) * d}) - d**4) and zz((sp2 * sm2).subs(y, 0) - (x**2 - d**2) ** 2) and zz((sp2 * sm2).subs(x, 0) - (y**2 + d**2) ** 2))
rf = lambda c, t, sg: math.cos(2 * t) + sg * math.sqrt(max(c * c - math.sin(2 * t) ** 2, 0))
prod = lambda r_, t: math.sqrt((r_ * r_ + 1) ** 2 - 4 * r_ * r_ * math.cos(t) ** 2)
check("標準8 図2 r² = cos2φ ± √(c² − sin²2φ) の点は s₊s₋ = c（c = 2、1/2）", all(rel(prod(math.sqrt(rf(2, t, 1)), t), 2, 1e-9) for t in np.linspace(0, 6.2, 40)) and all(rel(prod(math.sqrt(rf(0.5, t, sg)), t), 0.5, 1e-9) for t in np.linspace(-0.26, 0.26, 21) for sg in (1, -1)))
check("標準8 図2 c = 2 の曲線は (0, ±d) を通る、図の (0.94d, 0.495d) は8の字の上", rel(rf(2, pi / 2, 1), 1.0) and rel((0.94**2 + 0.49**2) ** 2, 2 * (0.94**2 - 0.49**2), 0.03))
check("標準8 確かめ k → ∞ で中心 → d、半径×k → 2d", sp.limit(xc, k, sp.oo) == d and sp.limit(rc * k, k, sp.oo) == 2 * d)
# 向き：⊙ が x = +d、⊗ が x = −d のとき、原点の磁場は −y の向き。右の円の頂点では −x の向き
A9 = sp.log(sm2 / sp2) / 2
Bq = lambda px, py: [float(sp.diff(A9, y).subs({x: px, y: py, d: 1})), float(-sp.diff(A9, x).subs({x: px, y: py, d: 1}))]
check("標準8 図1の矢印：原点で下向き、右の円の頂点で左向き、左の円の頂点で右向き", Bq(0, 0)[1] < 0 and Bq(5 / 3, 4 / 3)[0] < 0 and Bq(-5 / 3, 4 / 3)[0] > 0 and Bq(17 / 15, 8 / 15)[0] < 0)
Bp = lambda px, py: float(sp.diff(A8, y).subs({x: px, y: py, d: 1}))
check("標準8 図2の矢印：上の側で左向き、下の側で右向き", Bp(0, 1) < 0 and Bp(0, -1) > 0 and Bp(0.94, 0.5) < 0 and Bp(-0.94, 0.5) < 0)

# ══ 標準9　磁束の輪 ═══════════════════════════════════════
Ph = sp.symbols("Phi", positive=True)
Ax, Ay = -Ph * y / (2 * sp.pi * (x**2 + y**2)), Ph * x / (2 * sp.pi * (x**2 + y**2))
check("標準9(1) A = Φ/(2πs) e_φ は、軸の外で rot A = 0、div A = 0、循環 Φ", zz(sp.diff(Ay, x) - sp.diff(Ax, y)) and zz(sp.diff(Ax, x) + sp.diff(Ay, y)) and zz(2 * sp.pi * s * Ph / (2 * sp.pi * s) - Ph))


def A_axis(zc, r1, rout, h):
    """断面が長方形の芯（μ0NI = 1）の、軸の上の A_z を、巻き線の電流（内と外の壁を流れる z の向きの面電流）から直接求める。"""
    f = lambda t: 1 / math.hypot(r1, zc - t) - 1 / math.hypot(rout, zc - t)
    return quad(f, -h / 2, h / 2)[0] / (4 * pi)


Phi9 = 0.02 / (2 * pi) * math.log(1.01 / 0.99)
check("標準9(2) 細い芯の巻き線の電流から直接求めた A_z が、ΦR²/(2(R²+z²)^{3/2}) と一致（z = 0、0.7R、2R）", all(rel(A_axis(t, 0.99, 1.01, 0.02), Phi9 / (2 * (1 + t * t) ** 1.5), 1e-3) for t in (0.0, 0.7, 2.0)))
check("標準9(3) ∫dz/(R²+z²)^{3/2} = 2/R²、∫A_z dz = Φ", rel(quad(lambda t: (0.3**2 + t * t) ** -1.5, -np.inf, np.inf)[0], 2 / 0.3**2, 1e-8))
B9 = MU0 * 1000 / (2 * pi * 0.10)
check("標準9(4) B = 2.0e-3 T、Φ = 2.0e-7 T·m²、A_z = 1.0e-6 T·m", rel(B9, 2.0e-3, 1e-9) and rel(B9 * 1e-4, 2.0e-7, 1e-9) and rel(B9 * 1e-4 / 0.20, 1.0e-6, 1e-9))
check("標準9 確かめ z = R で中心の 1/(2√2) ≈ 0.35 倍", shown(2**-1.5, "0.35") and rel(2**-1.5, 1 / (2 * math.sqrt(2))))
check("標準9 確かめ 遠くで ΦR²/(2z³)", zz(sp.limit(Ph * R**2 / (2 * (R**2 + zp**2) ** R_(3, 2)) * zp**3, zp, sp.oo) - Ph * R**2 / 2))
check("標準9 誤り3 μ0Φ/(2R) ≈ 1.3e-12", shown(MU0 * 1.0e-6, "1.3e-12"))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
