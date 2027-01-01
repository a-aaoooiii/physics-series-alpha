#!/usr/bin/env python3
"""問題集 第16巻「ベクトル解析Ⅱ」と読み物 第16巻の目次案の検算。
ねらいに書いた式と数値を、SymPy か数値で1つずつ確かめる。
使い方: python3 /tmp/plans/checks/plan_p16.py   （1行ずつ OK / NG。1つでも NG なら終了コード1）"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK " if good else "NG ") + name, flush=True)


def close(p, q, tol=1e-6):
    return abs(float(p) - float(q)) <= tol * max(1.0, abs(float(q)))


def zz(e):
    return sp.simplify(sp.expand(e)) == 0


x, y, z = sp.symbols("x y z", real=True)
a, b, c, k, R, L, h = sp.symbols("a b c k R L h", positive=True)
s, r, th, ph, t = sp.symbols("s r theta phi t", positive=True)
pi = sp.pi
Rat = sp.Rational


def curl(F):
    return sp.Matrix([sp.diff(F[2], y) - sp.diff(F[1], z), sp.diff(F[0], z) - sp.diff(F[2], x), sp.diff(F[1], x) - sp.diff(F[0], y)])


def div(F):
    return sp.diff(F[0], x) + sp.diff(F[1], y) + sp.diff(F[2], z)


def grad(f):
    return sp.Matrix([sp.diff(f, v) for v in (x, y, z)])


def lap(f):
    return sum(sp.diff(f, v, 2) for v in (x, y, z))


def vec0(M):
    return all(zz(e) for e in M)


def circ_num(F, path, t0, t1, n=4000):
    """閉じた道 path(t) にそった F の循環を、周期関数の台形則で（なめらかな1周の道）"""
    tt = np.linspace(t0, t1, n, endpoint=False)
    e = 1e-6
    P = np.array(path(tt))
    dP = (np.array(path(tt + e)) - np.array(path(tt - e))) / (2 * e)
    return float((np.array(F(*P)) * dP).sum(axis=0).mean() * (t1 - t0))


def seg(F, p0, p1):
    """線分 p0→p1 にそった線積分（数値）"""
    p0, p1 = np.array(p0, float), np.array(p1, float)
    d = p1 - p0
    return quad(lambda u: float(np.dot(np.array(F(*(p0 + u * d)), float), d)), 0, 1, limit=200)[0]


# 円筒座標の回転・ラプラシアン（(Es, Ep, Ez) は s, ph, z の式）
def curl_cyl(E):
    Es, Ep, Ez = E
    return [sp.diff(Ez, ph) / s - sp.diff(Ep, z), sp.diff(Es, z) - sp.diff(Ez, s), (sp.diff(s * Ep, s) - sp.diff(Es, ph)) / s]


def div_cyl(E):
    Es, Ep, Ez = E
    return sp.diff(s * Es, s) / s + sp.diff(Ep, ph) / s + sp.diff(Ez, z)


def lap_cyl(f):
    return sp.diff(s * sp.diff(f, s), s) / s + sp.diff(f, ph, 2) / s**2 + sp.diff(f, z, 2)


def curl_sph(E):
    Er, Et, Ep = E
    return [
        (sp.diff(sp.sin(th) * Ep, th) - sp.diff(Et, ph)) / (r * sp.sin(th)),
        (sp.diff(Er, ph) / sp.sin(th) - sp.diff(r * Ep, r)) / r,
        (sp.diff(r * Et, r) - sp.diff(Er, th)) / r,
    ]


def lap_sph(f):
    return sp.diff(r**2 * sp.diff(f, r), r) / r**2 + sp.diff(sp.sin(th) * sp.diff(f, th), th) / (r**2 * sp.sin(th)) + sp.diff(f, ph, 2) / (r * sp.sin(th)) ** 2


# ── 基本1 ─────────────────────────────────────────
EA = sp.Matrix([a * y / 2, -a * x / 2, 0])
EB = sp.Matrix([a * y / 2, a * x / 2, 0])
check("基本1 ずれの流れ (ay,0,0) = (a/2)(y,−x,0) + (a/2)(y,x,0)", vec0(EA + EB - sp.Matrix([a * y, 0, 0])))
check("基本1 rot E_A = (0,0,−a)、rot E_B = 0", vec0(curl(EA) - sp.Matrix([0, 0, -a])) and vec0(curl(EB)))
check("基本1 E_B = ∇(axy/2)", vec0(EB - grad(a * x * y / 2)))
check("基本1 E_A は角速度 a/2 の時計回り（ω = (0,0,−a/2) で ω×r）", vec0(sp.Matrix([0, 0, -a / 2]).cross(sp.Matrix([x, y, z])) - EA))
check("基本1 E_B の x 向きの腕は +a/2、y 向きの腕は −a/2 で回され、平均0", zz(sp.diff(EB[1], x) - a / 2) and zz(-sp.diff(EB[0], y) + a / 2))
check("基本1 E_B は y = x の上で外向き、y = −x の上で内向き", zz(EB.subs(y, x).dot(sp.Matrix([x, x, 0])) - a * x**2) and zz(EB.subs(y, -x).dot(sp.Matrix([x, -x, 0])) + a * x**2))

# ── 基本2 ─────────────────────────────────────────
S = 4.0e-4
G = np.array([8.0e-4, -4.0e-4, 8.0e-4])
w = G / S
check("基本2 rot v = (2.0, −1.0, 2.0) 1/s、大きさ 3.0 1/s", np.allclose(w, [2, -1, 2]) and close(np.linalg.norm(w), 3))
check("基本2 いちばん大きい循環は 1.2×10⁻³ m²/s、羽根車は 1.5 rad/s", close(np.linalg.norm(w) * S, 1.2e-3, 1e-9) and close(np.linalg.norm(w) / 2, 1.5))
check("基本2 法線 (0, 3/5, 4/5) の輪の循環は 4.0×10⁻⁴ m²/s", close(w @ np.array([0, .6, .8]) * S, 4.0e-4, 1e-9))
check("基本2 法線 (1, 2, 0)/√5 の輪の循環は 0", abs(w @ np.array([1, 2, 0])) < 1e-12)

check("基本2 1辺 2.0 cm の輪で、道にそう速さの平均は約 1 cm/s", close(8.0e-4 / 0.08, 0.01, 1e-9))

# ── 基本3 ─────────────────────────────────────────
P = [(0, 0), (40, 0), (60, 30), (30, 60), (-10, 40)]


def shoelace(P):
    n = len(P)
    return sum(P[i][0] * P[(i + 1) % n][1] - P[(i + 1) % n][0] * P[i][1] for i in range(n)) / 2


x1, y1, x2, y2 = sp.symbols("x1 y1 x2 y2", real=True)
X, Y = x1 + (x2 - x1) * t, y1 + (y2 - y1) * t
check("基本3 線分の寄与は (x1 y2 − x2 y1)/2", zz(sp.integrate(sp.expand(X * sp.diff(Y, t) - Y * sp.diff(X, t)), (t, 0, 1)) / 2 - (x1 * y2 - x2 * y1) / 2))
cont = [(P[i][0] * P[(i + 1) % 5][1] - P[(i + 1) % 5][0] * P[i][1]) / 2 for i in range(5)]
check("基本3 5つの辺の寄与は 0、600、1350、900、0 m²、合わせて 2850 m²", cont == [0, 600, 1350, 900, 0] and shoelace(P) == 2850)
check("基本3 長方形から角の三角形4つを引いても 4200 − (300+450+400+200) = 2850 m²", 70 * 60 - (300 + 450 + 400 + 200) == 2850 and 20 * 30 / 2 == 300 and 30 * 30 / 2 == 450 and 40 * 20 / 2 == 400 and 10 * 40 / 2 == 200)
check("基本3 原点を (100, −70) 動かしても 2850 m²、逆回りなら −2850 m²", shoelace([(p - 100, q + 70) for p, q in P]) == 2850 and shoelace(P[::-1]) == -2850)
check("基本3 長方形の角を A→B→D→C の順に記録すると 0", shoelace([(0, 0), (40, 0), (0, 20), (40, 20)]) == 0)

# ── 基本4 ─────────────────────────────────────────
rim = [R * sp.cos(t), R * sp.sin(t), h * sp.cos(2 * t)]


def circ_sym(F, path, t0, t1):
    sub = {x: path[0], y: path[1], z: path[2]}
    return sp.simplify(sp.integrate(sp.expand(sp.expand_trig(sum(sp.sympify(f).subs(sub, simultaneous=True) * sp.diff(p, t) for f, p in zip(F, path)))), (t, t0, t1)))


check("基本4 波打った縁での a(−y,x,0) の循環は 2πaR²（h によらない）", zz(circ_sym([-a * y, a * x, 0], rim, 0, 2 * pi) - 2 * pi * a * R**2))
check("基本4 (cz,0,0) の回転は (0,c,0)、この縁での循環は 0", vec0(curl([c * z, 0, 0]) - sp.Matrix([0, c, 0])) and circ_sym([c * z, 0, 0], rim, 0, 2 * pi) == 0)
check("基本4 zx 平面への影は z = h(2x²/R² − 1) の1本の弧", zz(sp.expand_trig(rim[2] - h * (2 * rim[0] ** 2 / R**2 - 1))))
gx = sp.Function("g")(x, y)
ru, rv = sp.Matrix([1, 0, sp.diff(gx, x)]), sp.Matrix([0, 1, sp.diff(gx, y)])
check("基本4 面 z = g(x,y) では n̂dS の z 成分は dx dy", zz(ru.cross(rv)[2] - 1))

# ── 基本5 ─────────────────────────────────────────


def vort(x0, y0):
    return lambda X, Y, Z: ((-(Y - y0)) / ((X - x0) ** 2 + (Y - y0) ** 2), (X - x0) / ((X - x0) ** 2 + (Y - y0) ** 2), 0 * X)


V1, V2 = vort(-1.0, 0.0), vort(1.0, 0.0)


def E2(X, Y, Z):
    u, v = V1(X, Y, Z), V2(X, Y, Z)
    return (3 * u[0] - 2 * v[0], 3 * u[1] - 2 * v[1], 0 * X)


one = lambda x0: (lambda u: (x0 + 0.5 * np.cos(u), 0.5 * np.sin(u), 0 * u))
both = lambda u: (3 * np.cos(u), 2 * np.sin(u), 0 * u)
eight = lambda u: (-1.6 * np.cos(u), -0.8 * np.sin(2 * u), 0 * u)
g1, g2, g12, g8 = circ_num(E2, one(-1.0), 0, 2 * np.pi), circ_num(E2, one(1.0), 0, 2 * np.pi), circ_num(E2, both, 0, 2 * np.pi), circ_num(E2, eight, 0, 2 * np.pi)
check("基本5 循環は 軸1だけ 6π、軸2だけ −4π、両方 2π", close(g1, 6 * np.pi) and close(g2, -4 * np.pi) and close(g12, 2 * np.pi))
check("基本5 8の字（軸1を反時計、軸2を時計）は 10π（向きを逆にすると −10π）", close(abs(g8), 10 * np.pi))
check("基本5 軸1を反時計に2周、軸2を反時計に3周する道は 0", 2 * 6 - 3 * 4 == 0)

# ── 基本6 ─────────────────────────────────────────
v6 = sp.Matrix([c * x, c * y, -2 * c * z])
A6 = sp.Matrix([c * y * z, -c * x * z, 0])
check("基本6 v = c(x,y,−2z) は div v = 0 で、A = c(yz,−xz,0) の回転", zz(div(v6)) and vec0(curl(A6) - v6))
check("基本6 高さ h、半径 R の縁での A の循環は −2πcR²h（面積分 −2ch·πR² と同じ）", zz(circ_sym(list(A6), [R * sp.cos(t), R * sp.sin(t), h], 0, 2 * pi) + 2 * pi * c * R**2 * h))
check("基本6 縁が z = 0 にある半球の網では 2πcR³∫(1−3cos²θ)sinθdθ = 0", sp.integrate((1 - 3 * sp.cos(th) ** 2) * sp.sin(th), (th, 0, pi / 2)) == 0)
nh = sp.Matrix([sp.sin(th) * sp.cos(ph), sp.sin(th) * sp.sin(ph), sp.cos(th)])
sph = {x: R * nh[0], y: R * nh[1], z: R * nh[2]}
check("基本6 半球の上で v·n̂ = cR(1−3cos²θ)、符号が変わるのは θ ≈ 54.7°", zz(sp.trigsimp(v6.subs(sph, simultaneous=True).dot(nh)) - c * R * (1 - 3 * sp.cos(th) ** 2)) and close(math.degrees(math.acos(1 / math.sqrt(3))), 54.7, 1e-3))
check("基本6 c = 0.10 /s、R = 0.50 m、h = 1.0 m で 0.16 m³/s", round(2 * math.pi * 0.10 * 0.25 * 1.0, 2) == 0.16)

# ── 基本7 ─────────────────────────────────────────
Rk, Tb, beta = 6.4e3, 45.0, 6.5
Tb_, bl_, R0_ = sp.symbols("b_T beta R_0", positive=True)
T7 = -Tb_ * sp.cos(th) ** 2 - bl_ * (r - R0_)
check("基本7 勾配は r̂ 成分 −β、θ̂ 成分 (b/r)sin2θ", zz(sp.diff(T7, r) + bl_) and zz(sp.expand_trig(sp.diff(T7, th) / r - Tb_ / r * sp.sin(2 * th))))
check("基本7 地表の気温は赤道 27℃、極 −18℃", 27 - Tb == -18)
hg = Tb / Rk
check("基本7 緯度45°で水平の勾配は 7.0×10⁻³ ℃/km（1000 km で約 7℃）", round(hg * 1e3, 1) == 7.0)
check("基本7 上下の勾配は水平の約 920 倍（約 9×10² 倍）", round(beta / hg, -1) == 920)
dist = 2 * math.pi / 180 * Rk
ex = Tb * (math.sin(math.radians(46)) ** 2 - math.sin(math.radians(44)) ** 2)
check("基本7 北緯44°と46°の町は 223 km 離れ、温度差は勾配から 1.6℃、もとの式からも 1.6℃", round(dist) == 223 and round(hg * dist, 1) == 1.6 and round(ex, 1) == 1.6)
d10 = Rk * math.sin(math.radians(30)) * math.radians(10)
check("基本7 北緯60°で経度10°は 5.6×10² km、赤道の半分。5.0℃差なら 9.0×10⁻³ ℃/km", round(d10, -1) == 560 and close(d10 * 2, Rk * math.radians(10)) and round(5.0 / d10 * 1e3, 1) == 9.0)

# ── 基本8 ─────────────────────────────────────────
q, W0, s0 = sp.symbols("q Omega_0 s_0", positive=True)
Om = W0 * (s / s0) ** (-q)
vphi = s * Om
check("基本8 半径の向きの腕は dv/ds = (1−q)Ω、円にそった腕は v/s = Ω", zz(sp.diff(vphi, s) - (1 - q) * Om) and zz(vphi / s - Om))
rot8 = curl_cyl([0, vphi, 0])[2]
check("基本8 平均は (1−q/2)Ω で、(1/2)rot と一致、rot = (2−q)Ω", zz(rot8 / 2 - (1 - q / 2) * Om) and zz(((1 - q) * Om + Om) / 2 - (1 - q / 2) * Om))
check("基本8 羽根車は1周のあいだに q=0 で1回転、q=3/2 で1/4回転、q=2 で0", [1 - Rat(v) / 2 for v in (0, Rat(3, 2), 2)] == [1, Rat(1, 4), 0])
check("基本8 rot = (1/s)d(s²Ω)/ds（s²Ω は単位質量あたりの角運動量）", zz(rot8 - sp.diff(s**2 * Om, s) / s))

# ── 基本9 ─────────────────────────────────────────
wx, wy, wz = sp.symbols("w_x w_y w_z", real=True)
om = sp.Matrix([wx, wy, wz])
rv3 = sp.Matrix([x, y, z])
rr = sp.sqrt(x**2 + y**2 + z**2)
n = sp.symbols("n", real=True)
check("基本9 div(rⁿ r) = (n+3)rⁿ、rot(rⁿ r) = 0", zz(sp.powsimp(sp.simplify(div(rr**n * rv3) - (n + 3) * rr**n))) and vec0(curl(rr**n * rv3)))
check("基本9 div(rⁿ ω×r) = 0", zz(div(rr**n * om.cross(rv3))))
B9 = curl(om.cross(rv3) / rr**3)
tgt = 3 * rv3 * om.dot(rv3) / rr**5 - om / rr**3
check("基本9 rot(ω×r/r³) = [3(ω·r̂)r̂ − ω]/r³", vec0(B9 - tgt))
check("基本9 同じ場が −∇(ω·r/r³) でもある", vec0(-grad(om.dot(rv3) / rr**3) - tgt))

# ── 標準1 ─────────────────────────────────────────
d, m, bb = sp.symbols("d m b_r", positive=True)
pos = sp.Matrix([d + R * sp.cos(t), R * sp.sin(t)])
Ft = (k * sp.Matrix([-pos[1], pos[0]])).dot(sp.Matrix([-sp.sin(t), sp.cos(t)]))
check("標準1 接線の成分は F_t = k(R + d cos t)、1周の仕事は 2πkR²（d によらない）", zz(sp.simplify(Ft - k * (R + d * sp.cos(t)))) and zz(sp.integrate(sp.expand(sp.simplify(Ft)) * R, (t, 0, 2 * pi)) - 2 * pi * k * R**2))
vt = k * R / bb * (1 - sp.exp(-bb * t / m))
check("標準1 d = 0 で v = (kR/b)(1 − e^(−bt/m))", zz(m * sp.diff(vt, t) - k * R + bb * vt) and vt.subs(t, 0) == 0)
# 数値：d = 0.8R と d = 1.3R（軸が輪の外）で、くり返しの運動の道のり平均の速さ
for dd in (0.8, 1.3):
    mm, bv, kk, RR = 1.0, 0.25, 1.0, 1.0
    # W = v²/2 を角 u の関数として追う：m d(v²/2)/du = R (F_t − b v)
    f = lambda u, W: [RR / mm * (kk * (RR + dd * math.cos(u)) - bv * math.sqrt(max(2 * W[0], 0)))]
    sol = solve_ivp(f, (0, 40 * 2 * math.pi), [(kk * RR / bv) ** 2 / 2], rtol=1e-9, atol=1e-11, dense_output=True, max_step=0.2)
    uu = np.linspace(39 * 2 * math.pi, 40 * 2 * math.pi, 4001)
    vv = np.sqrt(2 * sol.sol(uu)[0])
    avg = float(((vv[1:] + vv[:-1]) / 2).mean())
    tavg = 1 / float(((1 / vv[1:] + 1 / vv[:-1]) / 2).mean())
    check(f"標準1 d = {dd}R で、道のりで平均した速さは kR/b（時間で平均した速さはそれより小さい）", close(avg, kk * RR / bv, 1e-5) and tavg < avg - 1e-4)

# ── 標準2 ─────────────────────────────────────────
ps = sp.symbols("psi", real=True)
nn, tt_ = sp.Matrix([sp.cos(ps), sp.sin(ps)]), sp.Matrix([-sp.sin(ps), sp.cos(ps)])
g11, g12s, g21, g22 = sp.symbols("g11 g12 g21 g22", real=True)
Gm = sp.Matrix([[g11, g12s], [g21, g22]])
rate = lambda M, q_: sp.simplify((sp.Matrix([-sp.sin(q_), sp.cos(q_)]).T * M * sp.Matrix([sp.cos(q_), sp.sin(q_)]))[0])
check("標準2 ずれの流れの棒は dψ/dt = −a sin²ψ", zz(rate(sp.Matrix([[0, a], [0, 0]]), ps) + a * sp.sin(ps) ** 2))
check("標準2 直角な2本の平均は、向き ψ によらず (∂v_y/∂x − ∂v_x/∂y)/2", zz(sp.expand_trig((rate(Gm, ps) + rate(Gm, ps + pi / 2)) / 2) - (g21 - g12s) / 2))
psi_t = sp.acot(a * t)
check("標準2 cot ψ = cot ψ₀ + at（ψ₀ = 90° なら cot ψ = at）", zz(sp.simplify(sp.diff(psi_t, t) + a * sp.sin(psi_t) ** 2)))
check("標準2 a = 0.50 /s で 90°→45° は 2.0 s、90°→10° は 11 s（cot10° = 5.67）、十字の1回転は 25 s", close(1 / 0.5, 2.0) and round(5.67 / 0.5) == 11 and close(1 / math.tan(math.radians(10)), 5.67, 1e-3) and round(2 * math.pi / 0.25) == 25)

# ── 標準3 ─────────────────────────────────────────
an, bn = 1.7, 0.6
I1 = quad(lambda u: 1 / (an**2 * math.cos(u) ** 2 + bn**2 * math.sin(u) ** 2), 0, 2 * math.pi, limit=200)[0]
I2 = quad(lambda u: 1 / (an**2 * math.cos(u) ** 2 + bn**2 * math.sin(u) ** 2) ** 2, 0, 2 * math.pi, limit=200)[0]
check("標準3 ∫dt/(a²cos²t + b²sin²t) = 2π/(ab)", close(I1, 2 * math.pi / (an * bn), 1e-8))
check("標準3 ∫dt/(a²cos²t + b²sin²t)² = π(a²+b²)/(a³b³)", close(I2, math.pi * (an**2 + bn**2) / (an * bn) ** 3, 1e-8))
pp, qq = sp.symbols("p q", positive=True)
Ipq = 2 * pi / sp.sqrt(pp * qq)
check("標準3 p、q で微分した2つの和 −∂I/∂p − ∂I/∂q = π(p+q)/(pq)^(3/2)", zz(sp.simplify(-sp.diff(Ipq, pp) - sp.diff(Ipq, qq) - pi * (pp + qq) / (pp * qq) ** Rat(3, 2))))
ring = lambda cc: quad(lambda u: (1 + cc * math.cos(u)) / (1 + cc**2 + 2 * cc * math.cos(u)), 0, 2 * math.pi, limit=400)[0]
check("標準3 中心を c ずらした円：c < R で 2π、c > R で 0", close(ring(0.6), 2 * math.pi, 1e-8) and abs(ring(1.5)) < 1e-8)
uu_ = sp.symbols("u", real=True)
check("標準3 c = R では被積分関数がどこでも 1/2（1点を除く）なので π", zz(sp.simplify((1 + sp.cos(uu_)) / (2 + 2 * sp.cos(uu_)) - Rat(1, 2))))

# ── 標準4 ─────────────────────────────────────────
E4 = lambda X, Y, Z: tuple(p_ - q_ for p_, q_ in zip(V1(X, Y, Z), V2(X, Y, Z)))
check("標準4 循環は 片方の軸で ±2πκ、両方を囲むと 0", close(circ_num(E4, one(-1.0), 0, 2 * np.pi), 2 * np.pi) and close(circ_num(E4, one(1.0), 0, 2 * np.pi), -2 * np.pi) and abs(circ_num(E4, both, 0, 2 * np.pi)) < 1e-6)


def beta_ang(X, Y):
    u, v = np.array([-1.0 - X, -Y]), np.array([1.0 - X, -Y])
    return math.acos(np.dot(u, v) / np.linalg.norm(u) / np.linalg.norm(v))


def Phi4(X, Y):
    return beta_ang(X, Y) if Y > 0 else -beta_ang(X, Y)


okp = True
for X_, Y_ in ((0.3, 0.7), (2.2, 1.1), (-1.5, -0.4), (0.2, -1.3)):
    e = 1e-5
    gr = (-(Phi4(X_ + e, Y_) - Phi4(X_ - e, Y_)) / (2 * e), -(Phi4(X_, Y_ + e) - Phi4(X_, Y_ - e)) / (2 * e))
    Ev = E4(X_, Y_, 0.0)
    okp &= close(gr[0], Ev[0], 1e-6) and close(gr[1], Ev[1], 1e-6)
check("標準4 E = −∇Φ、Φ = κβ（y > 0）、−κβ（y < 0）。β は線分を見込む角", okp)
check("標準4 線分を上から下へ通ると Φ は κπ から −κπ へ、2πκ 跳ぶ", close(Phi4(0.2, 1e-7) - Phi4(0.2, -1e-7), 2 * math.pi, 1e-5))
check("標準4 原点で E = (0, 2κ/c)、y 軸の上で E_y = 2κc/(c²+y²)", close(E4(0.0, 0.0, 0)[1], 2) and close(E4(0.0, 1.7, 0)[1], 2 / (1 + 1.7**2)) and abs(E4(0.0, 1.7, 0)[0]) < 1e-12)
far = [math.hypot(*E4(200 * math.cos(q_), 200 * math.sin(q_), 0)[:2]) * 200**2 / 2 for q_ in (0.1, 0.9, 1.57, 2.5)]
check("標準4 遠くでは |E| ≈ 2cκ/s²（向きによらない）", all(close(f_, 1, 1e-3) for f_ in far))
Kc = sp.symbols("K_c", positive=True)
Phf = 2 * Kc * sp.sin(ph) / s
check("標準4 遠くの Φ ≈ 2cκ sinφ/s から |E|² = (2cκ/s²)²", zz(sp.simplify(sp.diff(Phf, s) ** 2 + (sp.diff(Phf, ph) / s) ** 2 - (2 * Kc / s**2) ** 2)))
check("標準4 遠くでは見込む角 β ≈ 2c sinφ/s（s = 200c、3つの向き）", all(close(beta_ang(200 * math.cos(q_), 200 * math.sin(q_)) * 200 / (2 * math.sin(q_)), 1, 1e-3) for q_ in (0.3, 1.2, 2.6)))
be = 1.1
yc0, rad = 1 / math.tan(be), 1 / math.sin(be)
pts = [(rad * math.cos(q_), yc0 + rad * math.sin(q_)) for q_ in (0.2, 1.3, 2.4)]
check("標準4 β = 一定の線は、2点を通る円（中心 (0, c cotβ)、半径 c/sinβ）の弧", all(close(beta_ang(*p_), be, 1e-9) for p_ in pts))

# ── 標準5 ─────────────────────────────────────────
Vw, Rs, H5 = sp.symbols("V R_s H", positive=True)
check("標準5 北向きの一様な速さの風 −V θ̂ の発散は −V cotθ/R", zz(sp.simplify(sp.diff(sp.sin(th) * (-Vw), th) / (Rs * sp.sin(th)) + Vw * sp.cot(th) / Rs)))
Rm = 6.4e6
w5 = 1.0e3 * 10 / Rm
check("標準5 V = 10 m/s、H = 1.0 km、45°で上昇は 1.6×10⁻³ m/s、1日に 135 m（約 1.4×10² m）", round(w5 * 1e3, 1) == 1.6 and close(w5 * 86400, 135, 1e-3))
rr5 = sp.diff(sp.sin(th) * Vw, th) / (Rs * sp.sin(th))
check("標準5 西風 V φ̂ の回転の r̂ 成分は V cotθ/R、45°で 1.6×10⁻⁶ /s、羽根車は 7.8×10⁻⁷ rad/s", zz(sp.simplify(rr5 - Vw * sp.cot(th) / Rs)) and round(10 / Rm * 1e6, 1) == 1.6 and round(10 / Rm / 2 * 1e7, 1) == 7.8)
tc = sp.symbols("theta_0", positive=True)
check("標準5 極を囲む面での面積分 = 緯線の循環 2πR sinθ₀ V", zz(sp.integrate(Vw * sp.cos(th) / (Rs * sp.sin(th)) * Rs**2 * sp.sin(th) * 2 * pi, (th, 0, tc)) - 2 * pi * Rs * sp.sin(tc) * Vw))
check("標準5 v_φ ∝ 1/sinθ なら r̂ 成分は 0、∝ sinθ なら (2V₀/R)cosθ", zz(sp.diff(sp.sin(th) * Vw / sp.sin(th), th)) and zz(sp.simplify(sp.diff(sp.sin(th) ** 2 * Vw, th) / (Rs * sp.sin(th)) - 2 * Vw * sp.cos(th) / Rs)))
check("標準5 幅 Δθ の帯に入る風と出る風の差の割合が −V cotθ/R（帯の数値）", close((-(math.sin(0.8 + 5e-6) - math.sin(0.8 - 5e-6))) * 1 / (math.sin(0.8) * 1e-5), -1 / math.tan(0.8), 1e-6))

# ── 標準6 ─────────────────────────────────────────
u, w_ = sp.symbols("u w", positive=True)
rp = sp.Matrix([(u**2 - w_**2) / 2, u * w_, z])
ru, rw = rp.diff(u), rp.diff(w_)
check("標準6 放物線の座標は直交し、h_u = h_w = √(u²+w²) = √(2s)、e_u×e_w = e_z", zz(ru.dot(rw)) and zz(ru.dot(ru) - (u**2 + w_**2)) and zz(rw.dot(rw) - (u**2 + w_**2)) and zz(ru.cross(rw)[2] - (u**2 + w_**2)) and zz(4 * (rp[0] ** 2 + rp[1] ** 2) - (u**2 + w_**2) ** 2))
f6 = sp.sqrt(2 * s) * sp.sin(ph / 2)
check("標準6 w = √(2s) sin(φ/2) で、x、y に戻る", close(((2 * 1.3 * math.cos(1.1) ** 2 - 2 * 1.3 * math.sin(1.1) ** 2) / 2), 1.3 * math.cos(2.2), 1e-12) and close(2 * 1.3 * math.cos(1.1) * math.sin(1.1), 1.3 * math.sin(2.2), 1e-12))
check("標準6 ∇²w = 0（円筒座標の式でも）", zz(sp.simplify(lap_cyl(f6))))
g6 = sp.simplify(sp.diff(f6, s) ** 2 + (sp.diff(f6, ph) / s) ** 2)
check("標準6 |∇w| = 1/√(2s)、s = 0.10 mm では s = 10 mm の10倍", zz(g6 - 1 / (2 * s)) and close(math.sqrt(10 / 0.10), 10))
check("標準6 w = 一定は x = y²/(2w²) − w²/2、u = 一定は x = u²/2 − y²/(2u²)", zz(rp[0] - (rp[1] ** 2 / (2 * w_**2) - w_**2 / 2)) and zz(rp[0] - (u**2 / 2 - rp[1] ** 2 / (2 * u**2))))
L6 = sp.symbols("L_6", positive=True)
plate = 2 * sp.integrate(1 / sp.sqrt(2 * x), (x, 0, L6))
circ6 = sp.integrate((sp.diff(f6, s) * s).subs(s, L6), (ph, 0, 2 * pi))
check("標準6 縁から L までの両面に入る熱は、奥行き 1 m あたり 2κC√(2L)（半径 L の円筒の流束とも一致）", zz(sp.simplify(plate - 2 * sp.sqrt(2 * L6))) and zz(sp.simplify(circ6 - 2 * sp.sqrt(2 * L6))))
check("標準6 φ → φ + 2π で sin(φ/2) は符号が変わる", zz(sp.sin(ph / 2 + pi) + sp.sin(ph / 2)))

# ── 標準7 ─────────────────────────────────────────
Q, D, tau = sp.symbols("Q D tau", positive=True)
ell = sp.sqrt(D * tau)
n7 = Q / (4 * pi * D * r) * sp.exp(-r / ell)
check("標準7 D∇²n − n/τ = 0（r > 0）、χ = rn は χ'' = χ/ℓ²", zz(sp.simplify(D * lap_sph(n7) - n7 / tau)) and zz(sp.simplify(sp.diff(r * n7, r, 2) - r * n7 / ell**2)))
fl = sp.simplify(-D * sp.diff(n7, r) * 4 * pi * r**2)
check("標準7 半径 r の球面を出ていく量は Q(1 + r/ℓ)e^(−r/ℓ)、r → 0 で Q", zz(sp.simplify(fl - Q * (1 + r / ell) * sp.exp(-r / ell))) and sp.limit(fl.subs({D: 1, tau: 1}), r, 0) == Q)
check("標準7 全体で消える量 ∫(n/τ)dV = Q", close(quad(lambda q_: q_ * math.exp(-q_), 0, np.inf)[0], 1, 1e-9))
check("標準7 D = 1.0×10⁻¹⁰、τ = 1.0×10² s で ℓ = 1.0×10⁻⁴ m", close(math.sqrt(1.0e-10 * 1.0e2), 1.0e-4, 1e-12))
check("標準7 n(2ℓ)/n(ℓ) = 1/(2e) ≈ 0.18、r = ℓ を越える割合は 2/e ≈ 0.74", round(math.exp(-1) / 2, 2) == 0.18 and round(2 * math.exp(-1), 2) == 0.74 and round(math.exp(-1), 2) == 0.37)

# ── 標準8 ─────────────────────────────────────────
f = sp.Function("f")(s)
Bz = curl_cyl([0, f, 0])[2]
cc8 = curl_cyl([0, 0, Bz])
check("標準8 rot(rot(f φ̂)) = −[(1/s)(sf)']' φ̂、div(f φ̂) = 0 なので ∇²(f φ̂) = (f'' + f'/s − f/s²) φ̂", zz(cc8[0]) and zz(sp.expand(-cc8[1] - (sp.diff(f, s, 2) + sp.diff(f, s) / s - f / s**2))) and zz(div_cyl([0, f, 0])))
f_cart = lambda g: sp.Matrix([-y / sp.sqrt(x**2 + y**2) * g, x / sp.sqrt(x**2 + y**2) * g, 0])
sv = sp.sqrt(x**2 + y**2)
lapv = f_cart(sv**2).applyfunc(lap)
check("標準8 直交座標の成分ごとの計算（f = s²）でも 4 − 1 = 3 倍の φ̂", vec0((lapv - 3 * f_cart(sp.Integer(1))).applyfunc(sp.simplify)))
Om8 = sp.symbols("Omega", positive=True)
A8, B8 = -(a**2) * Om8 / (b**2 - a**2), a**2 * b**2 * Om8 / (b**2 - a**2)
f8 = A8 * s + B8 / s
check("標準8 f = a²Ω/(b²−a²)·(b²/s − s) は f(a) = aΩ、f(b) = 0、∇²v = 0", zz(sp.simplify(f8.subs(s, a) - a * Om8)) and zz(sp.simplify(f8.subs(s, b))) and zz(sp.simplify(sp.diff(f8, s, 2) + sp.diff(f8, s) / s - f8 / s**2)) and zz(sp.simplify(f8 - a**2 * Om8 / (b**2 - a**2) * (b**2 / s - s))))
rot_8 = sp.simplify(curl_cyl([0, f8, 0])[2])
check("標準8 rot = −2a²Ω/(b²−a²)（どこでも同じ、b = 2a で −(2/3)Ω、羽根車 −Ω/3）", zz(sp.simplify(rot_8 + 2 * a**2 * Om8 / (b**2 - a**2))) and zz(sp.simplify(rot_8.subs(b, 2 * a) + Rat(2, 3) * Om8)))
check("標準8 循環は 2πa²Ω から 0 へ減り、差は rot × π(b²−a²) = −2πa²Ω", zz(sp.simplify(rot_8 * pi * (b**2 - a**2) + 2 * pi * a**2 * Om8)))
check("標準8 b → ∞ で f → a²Ω/s、rot → 0", zz(sp.limit(f8, b, sp.oo) - a**2 * Om8 / s) and sp.limit(rot_8, b, sp.oo) == 0)

# ── 標準9 ─────────────────────────────────────────
B1 = sp.Matrix([sp.sin(k * z), sp.cos(k * z), 0])
check("標準9 B = (sin kz, cos kz, 0) は rot B = kB、div B = 0、∇²B = −k²B", vec0(curl(B1) - k * B1) and zz(div(B1)) and vec0(B1.applyfunc(lap) + k**2 * B1))
check("標準9 向きは z = 0 で +y、π/(2k) で +x、π/k で −y、3π/(2k) で −x", [tuple(B1.subs(z, v / k)) for v in (0, pi / 2, pi, 3 * pi / 2)] == [(0, 1, 0), (1, 0, 0), (0, -1, 0), (-1, 0, 0)])
B0 = sp.Matrix([0, sp.cos(k * x), 0])
B2 = B0 + curl(B0) / k
check("標準9 B₁ = (0, cos kx, 0) から B₁ + (1/k)rot B₁ = (0, cos kx, −sin kx) で、rot B = kB", vec0(B2 - sp.Matrix([0, sp.cos(k * x), -sp.sin(k * x)])) and vec0(curl(B2) - k * B2) and vec0(B0.applyfunc(lap) + k**2 * B0) and zz(div(B0)))
check("標準9 2つの場を足しても rot B = kB", vec0(curl(B1 + B2) - k * (B1 + B2)))

# ── 発展1 ─────────────────────────────────────────
bA, LA = 16.0, 12.0
check("発展1 b = 16 cm、L = 12 cm で車輪が回らない円の半径は 20 cm", close(math.hypot(bA, LA), 20))


def joint(X, Y):
    """先端 P から継ぎ目 Q を決める（0 < ψ − β < π の側）"""
    rP = np.hypot(X, Y)
    gam = np.arccos((bA**2 + rP**2 - LA**2) / (2 * bA * rP))
    al = np.arctan2(Y, X)
    bet = al - gam
    qx, qy = bA * np.cos(bet), bA * np.sin(bet)
    psi = np.arctan2(Y - qy, X - qx)
    return bet, psi


def wheel(path, n=20000):
    q_ = np.linspace(0, 2 * np.pi, n + 1)
    X, Y = path(q_)
    bet, psi = joint(X, Y)
    bet, psi = np.unwrap(bet), np.unwrap(psi)
    db = np.diff(bet)
    mid = lambda v: (v[1:] + v[:-1]) / 2
    w = float((bA * np.cos(mid(psi) - mid(bet)) * db).sum())
    area = float((mid(X) * np.diff(Y) - mid(Y) * np.diff(X)).sum() / 2)
    return w, area, bet[-1] - bet[0], psi[-1] - psi[0]


w1, A1, db1, dp1 = wheel(lambda q_: (17 + 4 * np.cos(q_) + np.cos(2 * q_), 3 + 3 * np.sin(q_)))
check("発展1 支点が外にあると A = Lw、Δβ = Δψ = 0", close(A1, LA * w1, 1e-6) and abs(db1) < 1e-9 and abs(dp1) < 1e-9)
w2, A2, db2, dp2 = wheel(lambda q_: (1 + 17 * np.cos(q_), 0.5 + 15 * np.sin(q_)))
check("発展1 支点が中にあると A = π(b²+L²) + Lw、Δβ = Δψ = 2π", close(A2, math.pi * 400 + LA * w2, 1e-6) and close(db2, 2 * math.pi) and close(dp2, 2 * math.pi))
w3, A3, _, _ = wheel(lambda q_: (20 * np.cos(q_), 20 * np.sin(q_)))
check("発展1 半径 √(b²+L²) の円では w = 0", abs(w3) < 1e-9)
check("発展1 w = 5.0 cm なら 60 cm²、支点が中で w = −10 cm なら 400π − 120 ≈ 1.14×10³ cm²", LA * 5.0 == 60 and close(400 * math.pi - 120, 1.14e3, 5e-3))
w4, A4, _, _ = wheel(lambda q_: (15 + 0.01 * np.cos(q_), 9 + 0.01 * np.sin(q_)))
check("発展1 小さな道では w/A = 1/L（w を循環とする場の回転の z 成分が 1/L）", close(w4 / A4, 1 / LA, 1e-5))
bt, ps2 = sp.Function("beta")(t), sp.Function("psi")(t)
Qv, qv = b * sp.Matrix([sp.cos(bt), sp.sin(bt)]), L * sp.Matrix([sp.cos(ps2), sp.sin(ps2)])
cr = lambda p_, q_: p_[0] * q_[1] - p_[1] * q_[0]
Pv = Qv + qv
lhs = cr(Pv, Pv.diff(t))
rhs = b**2 * bt.diff(t) + L**2 * ps2.diff(t) + 2 * L * b * sp.cos(ps2 - bt) * bt.diff(t) + sp.diff(cr(Qv, qv), t)
check("発展1 P×dP = b²dβ + L²dψ + 2L·b cos(ψ−β)dβ + d(Q×q)", zz(sp.simplify(sp.expand_trig(sp.expand(lhs - rhs)))))
check("発展1 車輪の回り dw = b cos(ψ−β)dβ（Q の動きの、腕 QP に垂直な成分）", zz(sp.simplify(sp.expand_trig(cr(qv / L, Qv.diff(t)) - b * sp.cos(ps2 - bt) * bt.diff(t)))))

# ── 発展2 ─────────────────────────────────────────
# 同次3次の渦なしの場と、同次2次の湧き出しなしの場で、式を確かめる
phi3 = x**3 * y + 2 * y**2 * z**2 - x * y * z**2
Eh = -grad(phi3)
check("発展2 渦なしで n 次の同次な場は φ = −r·E/(n+1)（n = 3 の例）", vec0(-grad(-rv3.dot(Eh) / 4) - Eh))
Bh = curl(sp.Matrix([x * y * z, z**3 - x**2 * y, x**2 * z + y**3]))
check("発展2 湧き出しなしで n 次の同次な場は A = B×r/(n+2)（n = 2 の例）", zz(div(Bh)) and vec0(curl(Bh.cross(rv3) / 4) - Bh))
check("発展2 オイラーの関係 x∂E/∂x + y∂E/∂y + z∂E/∂z = nE（n = 3 の例）", vec0(x * Eh.diff(x) + y * Eh.diff(y) + z * Eh.diff(z) - 3 * Eh))
Bt = sp.Matrix([y, z, x])
At = Bt.cross(rv3) / 3
check("発展2 B = (y,z,x) では A = (1/3)(z²−xy, x²−yz, y²−zx)", vec0(At - sp.Matrix([z**2 - x * y, x**2 - y * z, y**2 - z * x]) / 3) and vec0(curl(At) - Bt))
Vv = sp.Matrix([-y, x, 0]) / (x**2 + y**2)
check("発展2 例外：渦の場（n = −1）は r·E = 0、r/r³（n = −2）は B×r = 0", zz(rv3.dot(Vv)) and vec0((rv3 / rr**3).cross(rv3)))
lam = sp.symbols("lambda", positive=True)
check("発展2 半径 R の円の循環は R^(n+1) 倍、球面の流束は R^(n+2) 倍になる（n = 1 の例）", zz(circ_sym([-y, x, 0], [lam * sp.cos(t), lam * sp.sin(t), 0], 0, 2 * pi) - lam**2 * 2 * pi) and zz(3 * Rat(4, 3) * pi * lam**3 - lam**3 * 4 * pi))
# 一様な場の確かめ：n = 0 で A = (1/2)B×r
Bu = sp.Matrix([wx, wy, wz])
check("発展2 n = 0 では φ = −E·r、A = (1/2)B×r に戻る", vec0(curl(Bu.cross(rv3) / 2) - Bu) and vec0(grad(Bu.dot(rv3)) - Bu))

# ── 発展3 ─────────────────────────────────────────
Ap = (1 - sp.cos(th)) / (r * sp.sin(th))
Am = -(1 + sp.cos(th)) / (r * sp.sin(th))
rp_, rm_ = curl_sph([0, 0, Ap]), curl_sph([0, 0, Am])
check("発展3 A_φ = (1−cosθ)/(r sinθ) も −(1+cosθ)/(r sinθ) も、回転が r̂/r²", all(zz(sp.simplify(e)) for e in (rp_[0] - 1 / r**2, rp_[1], rp_[2], rm_[0] - 1 / r**2, rm_[1], rm_[2])))
check("発展3 θ → 0 で A_φ → θ/(2r)、θ → π の細い輪の循環 → 4π", sp.limit(Ap * r / th, th, 0) == Rat(1, 2) and sp.limit(2 * pi * r * sp.sin(th) * Ap, th, pi) == 4 * pi)
check("発展3 緯線の循環 2π(1−cosθ) は、球面のかさの立体角", zz(sp.integrate(sp.sin(uu_) * 2 * pi, (uu_, 0, th)) - 2 * pi * (1 - sp.cos(th))))
check("発展3 2つの差は 2/(r sinθ) φ̂ = ∇(2φ)、1周で 4π", zz(sp.simplify(Ap - Am - 2 / (r * sp.sin(th)))) and zz(sp.diff(2 * ph, ph) / (r * sp.sin(th)) - 2 / (r * sp.sin(th))) and 2 * 2 * pi == 4 * pi)
Acart = sp.Matrix([-y, x, 0]) / (rr * (rr + z))
check("発展3 直交座標では A = (−y, x, 0)/(r(r+z)) で、rot A = r/r³", vec0((curl(Acart) - rv3 / rr**3).applyfunc(sp.simplify)))

# ── 発展4 ─────────────────────────────────────────
# 渦なし・湧き出しなしの場の例：調和関数の勾配
ph4 = x**3 - 3 * x * y**2 + 2 * y * z + x**2 - z**2
E4h = grad(ph4)
check("発展4 例の場は div = 0、rot = 0", zz(div(E4h)) and vec0(curl(E4h)))
check("発展4 ∇²|E|² = 2(|∇E_x|² + |∇E_y|² + |∇E_z|²)", zz(lap(E4h.dot(E4h)) - 2 * sum(grad(e).dot(grad(e)) for e in E4h)))
gl, wl = np.polynomial.legendre.leggauss(12)
E2f = sp.lambdify((x, y, z), E4h.dot(E4h))


def sph_avg(fn, cen, rad_):
    tot = 0.0
    for c_, w__ in zip(gl, wl):
        for q_ in np.arange(24) * 2 * np.pi / 24:
            s_ = math.sqrt(1 - c_**2)
            tot += w__ / 2 / 24 * fn(cen[0] + rad_ * s_ * math.cos(q_), cen[1] + rad_ * s_ * math.sin(q_), cen[2] + rad_ * c_)
    return tot


cen = (0.3, -0.2, 0.5)
vals = [sph_avg(E2f, cen, q_) for q_ in (1e-9, 0.2, 0.4, 0.6)]
check("発展4 球面の上の |E|² の平均は、半径とともに減らず、中心の値より小さくならない", close(vals[0], E2f(*cen)) and vals[0] < vals[1] < vals[2] < vals[3])
E4s = k * sp.Matrix([x, y, -2 * z])
check("発展4 E = κ(x, y, −2z) は div = 0、rot = 0、|E|² = κ²(x²+y²+4z²)", zz(div(E4s)) and vec0(curl(E4s)) and zz(E4s.dot(E4s) - k**2 * (x**2 + y**2 + 4 * z**2)))
gg, mm4 = sp.symbols("g m_4", positive=True)
U4 = c * k**2 * (x**2 + y**2 + 4 * z**2) + mm4 * gg * z
z0 = sp.solve(sp.diff(U4, z), z)[0]
check("発展4 つり合いは z₀ = −mg/(8|c|κ²)、ω_x² = 2|c|κ²/m、ω_z² = 8|c|κ²/m（ω_z = 2ω_x）", zz(z0 + mm4 * gg / (8 * c * k**2)) and zz(sp.diff(U4, x, 2) - 2 * c * k**2) and zz(sp.diff(U4, z, 2) - 8 * c * k**2))

# ── 発展5 ─────────────────────────────────────────
G5 = [sp.Function(f"G{i}")(x, y, z) for i in range(3)]
cx, cy, cz = sp.symbols("c_x c_y c_z", real=True)
cv = sp.Matrix([cx, cy, cz])
check("発展5 div(G×c) = c·rot G（c は定ベクトル）", zz(div(sp.Matrix(G5).cross(cv)) - cv.dot(curl(G5))))
n1, n2, n3 = sp.symbols("n1 n2 n3", real=True)
nv = sp.Matrix([n1, n2, n3])
Gc = sp.Matrix(sp.symbols("H1 H2 H3", real=True))
check("発展5 (G×c)·n̂ = c·(n̂×G)", zz(Gc.cross(cv).dot(nv) - cv.dot(nv.cross(Gc))))
pf = sp.Function("p")(x, y, z)
check("発展5 rot(p r) = ∇p × r", vec0(curl(pf * rv3) - grad(pf).cross(rv3)))
Bw, Hh, al = sp.symbols("B H alpha", positive=True)
xs = sp.symbols("xi", real=True)
area = Bw * Hh / 2
xcg = sp.integrate(xs * (-al * xs + Hh / 2), (xs, -Bw / 2, Bw / 2)) / area
ycg = sp.integrate(((al * xs) ** 2 - Hh**2 / 4) / 2, (xs, -Bw / 2, Bw / 2)) / area
check("発展5 傾き α で、水中の部分の重心は横に −αa²/(6h)、深さ h/4（α の1次まで。a は幅、h は高さ）", zz(xcg + al * Bw**2 / (6 * Hh)) and zz(ycg.subs(al, 0) + Hh / 4) and zz(sp.diff(ycg, al).subs(al, 0)))
Nz = sp.expand(xcg * 1 - ycg.subs(al, 0) * al)
check("発展5 トルクは −Wα(a²/(6h) − h/4)、戻る条件は a/h > √(3/2) ≈ 1.22", zz(Nz + al * (Bw**2 / (6 * Hh) - Hh / 4)) and close(math.sqrt(1.5), 1.22, 5e-3))
check("発展5 正方形（a = h）では a²/(6h) − h/4 = −h/12 < 0 で倒れる", zz((Bw**2 / (6 * Hh) - Hh / 4).subs(Bw, Hh) + Hh / 12))


# 傾けた角材のトルクを、面の圧力の積分で直接確かめる（2次元、重心まわり、ρg = 1）
def torque_num(BB, HH, al_):
    rot2 = np.array([[math.cos(al_), -math.sin(al_)], [math.sin(al_), math.cos(al_)]])
    cs = [rot2 @ np.array(p_) for p_ in ((-BB / 2, -HH / 2), (BB / 2, -HH / 2), (BB / 2, HH / 2), (-BB / 2, HH / 2))]
    N = Fy = 0.0
    for i in range(4):
        p0_, p1_ = cs[i], cs[(i + 1) % 4]
        d_ = p1_ - p0_
        nout = np.array([d_[1], -d_[0]])
        tt__ = (np.arange(20000) + 0.5) / 20000
        PX, PY = p0_[0] + d_[0] * tt__, p0_[1] + d_[1] * tt__
        pr = np.maximum(-PY, 0)
        fx, fy = -pr * nout[0], -pr * nout[1]
        N += float((PX * fy - PY * fx).mean())
        Fy += float(fy.mean())
    return N, Fy


N1, F1 = torque_num(1.0, 1.0, 0.01)
N2, F2 = torque_num(1.5, 1.0, 0.01)
check("発展5 圧力を面で足した数値：正方形は傾きを増す向き、a = 1.5h は戻す向き（1次の式と一致）", close(N1, F1 * 0.01 / 12, 1e-2) and N1 > 0 and close(N2, -F2 * 0.01 * (1.5**2 / 6 - 0.25), 1e-2) and N2 < 0)
check("発展5 浮力の大きさは水中の部分の重さ ah/2（ρg = 1）", close(F1, 0.5, 1e-6))

# ── 総合1 ─────────────────────────────────────────
kap = sp.symbols("kappa", positive=True)
vI, vII = [0, Om8 * s, 0], [0, kap / s, 0]
check("総合1 (1) div は0、回転は 2Ω e_z と 0", zz(div_cyl(vI)) and zz(div_cyl(vII)) and zz(curl_cyl(vI)[2] - 2 * Om8) and zz(curl_cyl(vII)[2]))
gs = sp.Function("g")
s1, s2, dph = sp.symbols("s1 s2 Delta", positive=True)
check("総合1 (2) 扇形のふちの循環 Δφ[s₂g(s₂) − s₁g(s₁)] は、回転の面積分", zz(sp.integrate(sp.diff(s * s**3, s) / s * s, (s, s1, s2)) * dph - dph * (s2 * s2**3 - s1 * s1**3)))
check("総合1 (3) v = −∇Φ、Φ = −κφ、1周で −2πκ 変わる", zz(-sp.diff(-kap * ph, ph) / s - kap / s))
A2z = -kap * sp.log(s / a)
check("総合1 (4) A = −κ ln(s/a) e_z の回転は (κ/s) φ̂", zz(curl_cyl([0, 0, A2z])[1] - kap / s))
QII = h * sp.integrate(kap / s, (s, a, b))
check("総合1 (4) 断面の流量は κh ln(b/a)、断面の縁での A の循環と一致", zz(sp.expand_log(sp.simplify(QII - kap * h * sp.log(b / a)), force=True)) and zz(A2z.subs(s, a) * h - A2z.subs(s, b) * h - kap * h * sp.log(b / a)))
rho = sp.symbols("rho", positive=True)
QI = h * sp.integrate(Om8 * s, (s, a, b))
KI = rho / 2 * h * 2 * pi * sp.integrate((Om8 * s) ** 2 * s, (s, a, b))
KII = rho / 2 * h * 2 * pi * sp.integrate((kap / s) ** 2 * s, (s, a, b))
ratio = sp.simplify((KI / QI**2) / (KII / QII**2))
check("総合1 (5) 同じ流量なら K_Ⅰ/K_Ⅱ = (b²+a²)/(b²−a²)·ln(b/a)、b = 2a で 1.16", zz(sp.simplify(sp.expand_log(ratio, force=True) - (b**2 + a**2) / (b**2 - a**2) * (sp.log(b) - sp.log(a)))) and round(5 / 3 * math.log(2), 2) == 1.16)
check("総合1 (6) K_Ⅱ = πρhκ² ln(b/a)", zz(sp.expand_log(sp.simplify(KII - pi * rho * h * kap**2 * sp.log(b / a)), force=True)))
KII_n, QII_n = math.pi * 1000 * 1.0 * 25 * math.log(2), 5.0 * 1.0 * math.log(2)
check("総合1 (6) a = 5.0 m、b = 10 m、h = 1.0 m、κ = 5.0 m²/s で Q = 3.5 m³/s、K_Ⅱ = 5.4×10⁴ J、K_Ⅰ = 6.3×10⁴ J", round(QII_n, 1) == 3.5 and round(KII_n / 1e4, 1) == 5.4 and round(KII_n * 5 / 3 * math.log(2) / 1e4, 1) == 6.3)
# (6) の直交：流量が0で、壁を通らず、発散0の w（s に依存する g(s)φ̂ と、断面の中を回る流れ）
g_w = s - (b**2 - a**2) / (2 * sp.log(b / a)) / s
check("総合1 (6) 流量0の流れ w と v_Ⅱ の内積の体積積分は 0（g(s)φ̂ の例）", zz(sp.simplify(sp.integrate(g_w, (s, a, b)))) and zz(sp.simplify(sp.integrate(kap / s * g_w * s, (s, a, b)))))
# 発散0・壁で接線の流れを A = F(s,φ,z) e_s·0 で作る：A = (0, 0, ψ)、ψ は壁で0 → w = (∂ψ/∂φ / s, −∂ψ/∂s, 0)
psi = (s - 1) * (2 - s) * z * (1 - z) * sp.sin(ph)
W = curl_cyl([0, 0, psi])
dot = sp.integrate(sp.integrate(sp.integrate(sp.expand(W[1] * kap / s * s), (ph, 0, 2 * pi)), (s, 1, 2)), (z, 0, 1))
check("総合1 (6) φ にもよる流量0の流れの例でも、∫ v_Ⅱ·w dV = 0", zz(dot) and zz(W[0].subs(s, 1)) and zz(W[0].subs(s, 2)) and zz(sp.simplify(div_cyl(W))))

Om_n = 2 * 5.0 * math.log(2) / (100 - 25)
check("総合1 (5)(7) 同じ流量なら Ω = 2κ ln(b/a)/(b²−a²)、数値では 0.092 rad/s、外の縁で 0.92 m/s、Ⅱ は内 1.0 m/s・外 0.50 m/s、2つの速さが等しいのは s = 7.4 m", zz(sp.simplify(sp.expand_log(QI.subs(Om8, 2 * kap * sp.log(b / a) / (b**2 - a**2)) - kap * h * sp.log(b / a), force=True))) and round(Om_n, 3) == 0.092 and round(Om_n * 10, 2) == 0.92 and close(5.0 / 5.0, 1) and close(5.0 / 10.0, 0.5) and round(math.sqrt(5.0 / Om_n), 1) == 7.4)

# ── 総合2 ─────────────────────────────────────────
U = sp.symbols("U", positive=True)
Aphi = k * s * (a**2 - s**2 - z**2)
v2 = [sp.expand(e) for e in curl_cyl([0, Aphi, 0])]
check("総合2 (1) v = 2ksz ŝ + 2k(a² − z² − 2s²) e_z、div v = 0", zz(v2[0] - 2 * k * s * z) and zz(v2[1]) and zz(v2[2] - 2 * k * (a**2 - z**2 - 2 * s**2)) and zz(div_cyl(v2)))
on = {s: a * sp.sin(th), z: a * sp.cos(th)}
check("総合2 (1) r = a の上で v の法線成分は 0、θ̂ の成分は 2ka² sinθ", zz(sp.simplify((v2[0] * sp.sin(th) + v2[2] * sp.cos(th)).subs(on))) and zz(sp.simplify((v2[0] * sp.cos(th) - v2[2] * sp.sin(th)).subs(on) - 2 * k * a**2 * sp.sin(th))))
rot2v = curl_cyl(v2)
check("総合2 (2) rot v = 10ks φ̂、いちばん速い羽根車は s = a で 5ka", zz(rot2v[0]) and zz(rot2v[2]) and zz(rot2v[1] - 10 * k * s))
axis = sp.integrate(v2[2].subs(s, 0), (z, -a, a))
arc = sp.integrate(2 * k * a**2 * sp.sin(th) * a, (th, 0, pi))
half = sp.integrate(sp.integrate(10 * k * r * sp.sin(th) * r, (r, 0, a)), (th, 0, pi))
check("総合2 (3) 軸 8ka³/3 + 半円 4ka³ = 20ka³/3 = 10k∫s dS（半円板で ∫s dS = 2a³/3）", zz(axis - Rat(8, 3) * k * a**3) and zz(arc - 4 * k * a**3) and zz(axis + arc - half) and zz(half - Rat(20, 3) * k * a**3))
check("総合2 (4) v = 0 は z = 0、s = a/√2。輪の中を上へ通る流量は πka⁴/2", zz(v2[2].subs({z: 0, s: a / sp.sqrt(2)})) and zz(2 * pi * sp.integrate(sp.expand(v2[2].subs(z, 0) * s), (s, 0, a / sp.sqrt(2))) - pi * k * a**4 / 2) and zz((2 * pi * s * Aphi).subs({z: 0, s: a / sp.sqrt(2)}) - pi * k * a**4 / 2))
check("総合2 (4) z 軸の上の端の点（s = 0、z = ±a）でも v = 0", all(zz(e.subs({s: 0, z: sg * a})) for e in v2 for sg in (1, -1)))
psi2 = s**2 * (a**2 - s**2 - z**2)
check("総合2 (4) 流線の上で s²(a² − r²) は一定（最大は a⁴/4）", zz(sp.expand(v2[0] * sp.diff(psi2, s) + v2[2] * sp.diff(psi2, z))) and zz(psi2.subs({z: 0, s: a / sp.sqrt(2)}) - a**4 / 4))
Phi = U * (r + a**3 / (2 * r**2)) * sp.cos(th)
vr, vth = -sp.diff(Phi, r), -sp.diff(Phi, th) / r
check("総合2 (5) Φ = U(r + a³/(2r²))cosθ は ∇²Φ = 0、r = a で v_r = 0、v_θ = (3/2)U sinθ", zz(sp.simplify(lap_sph(Phi))) and zz(sp.simplify(vr.subs(r, a))) and zz(sp.simplify(vth.subs(r, a) - Rat(3, 2) * U * sp.sin(th))))
nn_ = sp.symbols("n_", real=True)
check("総合2 (5) rⁿcosθ のラプラシアンは (n(n+1) − 2)rⁿ⁻²cosθ で、0 になるのは n = 1、−2", zz(sp.simplify(lap_sph(r**nn_ * sp.cos(th)) - (nn_ * (nn_ + 1) - 2) * r ** (nn_ - 2) * sp.cos(th))) and set(sp.solve(nn_ * (nn_ + 1) - 2, nn_)) == {1, -2})
kk_ = 3 * U / (4 * a**2)
check("総合2 (6) 表面で速さがつながるのは k = 3U/(4a²)", zz(2 * kk_ * a**2 - Rat(3, 2) * U))
check("総合2 (7) 遠くの水が止まって見える立場で、中心の水は 5U/2", zz(v2[2].subs({s: 0, z: 0}).subs(k, kk_) + U - Rat(5, 2) * U))
inside = sp.integrate(v2[2].subs(s, 0).subs(k, kk_) + U, (z, -a, a))
outside = 2 * sp.integrate((vr.subs(th, 0) + U).subs(r, z), (z, a, sp.oo))
check("総合2 (7) 軸を通り、遠くを回って戻る道の循環は 4Ua + Ua = 5Ua = 20ka³/3", zz(inside - 4 * U * a) and zz(outside - U * a) and zz(Rat(20, 3) * kk_ * a**3 - 5 * U * a))

# ── 目安の合計 ────────────────────────────────────
kihon = [15, 15, 20, 15, 15, 15, 20, 20, 20]
hyojun = [30, 35, 30, 40, 35, 40, 35, 35, 30]
hatten = [75, 70, 75, 70, 75]
sogo = [110, 120]
tot = sum(kihon) + sum(hyojun) + sum(hatten) + sum(sogo)
check("目安 基本 155分、標準 310分、発展 365分、総合 230分、合計 1060分（17時間40分）", (sum(kihon), sum(hyojun), sum(hatten), sum(sogo), tot) == (155, 310, 365, 230, 1060) and tot == 17 * 60 + 40)
check("問題の数 9 + 9 + 5 + 2 = 25", len(kihon + hyojun + hatten + sogo) == 25)
short = [kihon[0], kihon[2], kihon[4], kihon[6], hyojun[2], hyojun[7], hatten[2], sogo[1]]
check("時間がないときの道すじ（基本1・3・5・7、標準3・8、発展3、総合2）は 330分（5時間半）", sum(short) == 330)

# ── 読み物に出す数値と式 ──────────────────────────
check("読み物 第1章 岸から離れるほど速い川（a = 0.5 /s）の1辺 1 m の正方形で循環 −0.5 m²/s、羽根車は 0.25 rad/s で1回転に 25 s", close(-seg(lambda X, Y, Z: (0.5 * Y, 0 * X, 0 * X), (0, 1, 0), (1, 1, 0)), -0.5) and round(2 * math.pi / 0.25) == 25)
check("読み物 第1章 渦の場の円の循環は (1/R)·2πR = 2π", zz(1 / R * 2 * pi * R - 2 * pi))
check("読み物 第2章 半球と円板の回転の面積分はどちらも 2πaR²", zz(sp.integrate(sp.integrate(2 * a * sp.cos(th) * R**2 * sp.sin(th), (th, 0, pi / 2)), (ph, 0, 2 * pi)) - 2 * pi * a * R**2))
check("読み物 第2章 縁をたどる面積の例：横 40 m・縦 30 m の長方形で 1200 m²", shoelace([(0, 0), (40, 0), (40, 30), (0, 30)]) == 1200)
check("読み物 第3章 2つのベクトルポテンシャル (B/2)(−y,x,0) と (0,Bx,0) の回転は同じ (0,0,B)", vec0(curl([-c * y / 2, c * x / 2, 0]) - sp.Matrix([0, 0, c])) and vec0(curl([0, c * x, 0]) - sp.Matrix([0, 0, c])))
check("読み物 第4章 緯度60°の緯線の長さは赤道の半分、経度1°は赤道で約 112 km、緯度60°で約 56 km", close(math.sin(math.radians(30)), 0.5) and round(Rk * math.radians(1)) == 112 and round(Rk * math.radians(1) / 2) == 56)
check("読み物 第4章 渦の場の回転 (1/s)∂(s·1/s)/∂s = 0", zz(curl_cyl([0, 1 / s, 0])[2]))
check("読み物 第5章 一様に湧き出す球：中は cr/3、外は ca³/(3r²)、r = a でつながる", zz(sp.diff(r**2 * c * r / 3, r) / r**2 - c) and zz(sp.diff(r**2 * c * a**3 / (3 * r**2), r)) and zz(c * a / 3 - c * a**3 / (3 * a**2)))

print("すべて OK" if ok_all else "NG あり")
sys.exit(0 if ok_all else 1)
