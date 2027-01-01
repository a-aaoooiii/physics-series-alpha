#!/usr/bin/env python3
"""第16巻「ベクトル解析Ⅱ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v16/checks/check_v16.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math
import pathlib

import numpy as np
import sympy as sp
from scipy.integrate import quad

HERE = pathlib.Path(__file__).resolve().parents[1]
t = sp.symbols("t", real=True)
x, y, z = sp.symbols("x y z", real=True)
a, R, L, E0 = sp.symbols("a R L E_0", positive=True)
Rat = sp.Rational
pi = sp.pi
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(p, q, tol):
    return abs(float(p) - float(q)) <= tol


def zz(e):
    return sp.simplify(sp.expand(e)) == 0


def circ(F, r, t0, t1):
    """閉じた道 r(t)（t0..t1）にそった F の循環。F は (x, y, z) の式の組"""
    sub = {x: r[0], y: r[1], z: r[2]}
    integrand = sum(sp.sympify(Fi).subs(sub, simultaneous=True) * sp.diff(ri, t) for Fi, ri in zip(F, r))
    return sp.simplify(sp.integrate(sp.simplify(integrand), (t, t0, t1)))


def circ_poly(F, pts):
    """頂点 pts（順にたどり、最後に最初へ戻る）の折れ線にそった循環"""
    tot = 0
    n = len(pts)
    for i in range(n):
        p0, p1 = sp.Matrix(pts[i]), sp.Matrix(pts[(i + 1) % n])
        r = p0 + (p1 - p0) * t
        tot += circ(F, list(r), 0, 1)
    return sp.simplify(tot)


def curl(F):
    Fx, Fy, Fz = [sp.sympify(f) for f in F]
    return sp.Matrix([sp.diff(Fz, y) - sp.diff(Fy, z), sp.diff(Fx, z) - sp.diff(Fz, x), sp.diff(Fy, x) - sp.diff(Fx, y)])


def div(F):
    return sp.diff(F[0], x) + sp.diff(F[1], y) + sp.diff(F[2], z)


# ── 第1節 ──────────────────────────────────────────
circle_R = [R * sp.cos(t), R * sp.sin(t), 0]
check("1 ステップ2 回る場 a(−y, x, 0) の半径 R の円で Γ = 2πaR²", zz(circ([-a * y, a * x, 0], circle_R, 0, 2 * pi) - 2 * pi * a * R**2))
check("1 ステップ2 逆向き（時計回り）なら −2πaR²", zz(circ([-a * y, a * x, 0], [R * sp.cos(t), -R * sp.sin(t), 0], 0, 2 * pi) + 2 * pi * a * R**2))
check("1 ステップ3 一様な場で Γ = 0", circ([E0, 0, 0], circle_R, 0, 2 * pi) == 0)
phi_t = sp.Function("phi")
check("1 ステップ4 勾配の場で Γ = 0（例：φ = x²y + sin z、楕円の道）", zz(circ([-sp.diff(x**2 * y + sp.sin(z), v) for v in (x, y, z)], [2 * sp.cos(t), sp.sin(t), sp.sin(t)], 0, 2 * pi)))
x0, y0 = sp.symbols("x_0 y_0", real=True)
check("1 例題 ずれの流れ (ay, 0, 0) の正方形 [0, L]² で Γ = −aL²", zz(circ_poly([a * y, 0, 0], [(0, 0, 0), (L, 0, 0), (L, L, 0), (0, L, 0)]) + a * L**2))
check("1 ステップ5 面積あたり：回る場 2a、ずれ −a", zz(2 * pi * a * R**2 / (pi * R**2) - 2 * a))
# 確認問題1.1〜1.3
check("1.1(1) (x, y, 0) の円の循環は0", circ([x, y, 0], circle_R, 0, 2 * pi) == 0)
check("1.1(2) φ = −(x² + y²)/2 で −∇φ = (x, y, 0)", all(zz(-sp.diff(-(x**2 + y**2) / 2, v) - f) for v, f in ((x, x), (y, y))))
sq = [(L / 2, -L / 2, 0), (L / 2, L / 2, 0), (-L / 2, L / 2, 0), (-L / 2, -L / 2, 0)]
edges = []
for i in range(4):
    p0, p1 = sp.Matrix(sq[i]), sp.Matrix(sq[(i + 1) % 4])
    edges.append(circ([-y, x, 0], list(p0 + (p1 - p0) * t), 0, 1))
check("1.2(1) 4つの辺がどれも L²/2、Γ = 2L²、面積あたり 2", all(zz(e_ - L**2 / 2) for e_ in edges) and zz(sum(edges) - 2 * L**2))
check("1.2(2) 位置 (x0, y0) によらず Γ = −aL²", zz(circ_poly([a * y, 0, 0], [(x0, y0, 0), (x0 + L, y0, 0), (x0 + L, y0 + L, 0), (x0, y0 + L, 0)]) + a * L**2))
vort = [-y / (x**2 + y**2), x / (x**2 + y**2), 0]
check("1.3(1) 渦 (−y, x, 0)/(x² + y²) の円の循環は 2π（R によらない）", zz(circ(vort, circle_R, 0, 2 * pi) - 2 * pi))
check("1.3(3) Γ/(πR²) = 2/R² → ∞", zz(2 * pi / (pi * R**2) - 2 / R**2) and sp.limit(2 / R**2, R, 0, "+") == sp.oo)


# ── 第2節 ──────────────────────────────────────────
Ex, Ey, Ez = [sp.Function(n)(x, y, z) for n in ("E_x", "E_y", "E_z")]
dx_, dy_ = sp.symbols("Delta_x Delta_y", positive=True)
x0_, y0_ = sp.symbols("x_0 y_0", real=True)
# ステップ1〜3：小さな長方形の循環（場は多項式の例で、正確な線積分を計算）を面積で割った極限
Fpoly = [x**2 * y + 3 * y**3 - x * z, x**3 - 2 * x * y**2 + y * z, 0]
sq_pts = [(x0_ - dx_ / 2, y0_ - dy_ / 2, 0), (x0_ + dx_ / 2, y0_ - dy_ / 2, 0), (x0_ + dx_ / 2, y0_ + dy_ / 2, 0), (x0_ - dx_ / 2, y0_ + dy_ / 2, 0)]
G = circ_poly(Fpoly, sq_pts)
lim = sp.limit(sp.limit(sp.simplify(G / (dx_ * dy_)), dx_, 0), dy_, 0)
check("2 ステップ3 小さな長方形の Γ/ΔS → ∂E_y/∂x − ∂E_x/∂y（多項式の例）", zz(lim - curl(Fpoly)[2].subs({x: x0_, y: y0_, z: 0})))
# 縦横比によらない
lam = sp.symbols("lambda", positive=True)
G2 = circ_poly(Fpoly, [(x0_ - lam * dx_ / 2, y0_ - dx_ / 2, 0), (x0_ + lam * dx_ / 2, y0_ - dx_ / 2, 0), (x0_ + lam * dx_ / 2, y0_ + dx_ / 2, 0), (x0_ - lam * dx_ / 2, y0_ + dx_ / 2, 0)])
check("2 ステップ3 縦横比 λ によらない", zz(sp.limit(sp.simplify(G2 / (lam * dx_**2)), dx_, 0) - curl(Fpoly)[2].subs({x: x0_, y: y0_, z: 0})))
check("2 定義 回転の確かめ：a(−y, x, 0) → (0, 0, 2a)、一様な場 → 0", curl([-a * y, a * x, 0]) == sp.Matrix([0, 0, 2 * a]) and curl([E0, 0, 0]) == sp.zeros(3, 1))
check("2 ステップ5 ずれの流れ (ay, 0, 0) → (0, 0, −a)、勾配の場の回転 0", curl([a * y, 0, 0]) == sp.Matrix([0, 0, -a]) and curl([sp.diff(sp.Function("phi")(x, y, z), v) for v in (x, y, z)]) == sp.zeros(3, 1))
wx, wy, wz = sp.symbols("omega_x omega_y omega_z", real=True)
vrig = list(sp.Matrix([wx, wy, wz]).cross(sp.Matrix([x, y, z])))
check("2 ステップ6 rot(ω × r) = 2ω（2.2(1) も）、div(ω × r) = 0（2.2(2)）", curl(vrig) == 2 * sp.Matrix([wx, wy, wz]) and div(vrig) == 0)
check("2 例題 渦の場の回転は z 軸の外で0（∂E_y/∂x = (r² − 2x²)/r⁴ など）", curl(vort).applyfunc(sp.simplify) == sp.zeros(3, 1) and zz(sp.diff(vort[1], x) - (x**2 + y**2 - 2 * x**2) / (x**2 + y**2)**2))
# 確認問題2.1
check("2.1 (1) 0、(2) (−x, −y, 2z)、(3) 0 で ∇(xyz) = (yz, zx, xy)", curl([x**2, y**2, z**2]) == sp.zeros(3, 1) and curl([-y * z, x * z, 0]) == sp.Matrix([-x, -y, 2 * z]) and curl([y * z, z * x, x * y]) == sp.zeros(3, 1) and [sp.diff(x * y * z, v) for v in (x, y, z)] == [y * z, x * z, x * y])
# 確認問題2.3(2)：扇形 1 ≤ r ≤ 2、0 ≤ φ ≤ π/2 のふちの循環は0
segs = [([t + 1, 0, 0], 0, 1), ([2 * sp.cos(t), 2 * sp.sin(t), 0], 0, pi / 2), ([0, 2 - t, 0], 0, 1), ([sp.cos(t), sp.sin(t), 0], pi / 2, 0)]
parts = [circ(vort, r_, a_, b_) for r_, a_, b_ in segs]
check("2.3(2) 扇形の4つの部分 0、π/2、0、−π/2 で、循環は0", [sp.simplify(p_) for p_ in parts] == [0, pi / 2, 0, -pi / 2])


# ── 第3節 ──────────────────────────────────────────
th_, ph_ = sp.symbols("theta phi", real=True)
# ストークスの定理の数値の確かめ：多項式の場で、縁の循環・円板・半球の面積分（数値積分）
from scipy.integrate import dblquad
Fst = [x * y**2 - z**3, y * z + x**2, x * z * y + 3 * x]
rotF = curl(Fst)
Rv = 1.5
rotf = sp.lambdify((x, y, z), list(rotF), "math")
Ff = sp.lambdify((x, y, z), Fst, "math")
lhs_n = quad(lambda tt: sum(Fi * dri for Fi, dri in zip(Ff(Rv * math.cos(tt), Rv * math.sin(tt), 0.0), (-Rv * math.sin(tt), Rv * math.cos(tt), 0.0))), 0, 2 * math.pi)[0]
disk_n = dblquad(lambda rr, pp: rotf(rr * math.cos(pp), rr * math.sin(pp), 0.0)[2] * rr, 0, 2 * math.pi, 0, Rv)[0]
def hemi_f(th, pp):
    n_ = (math.sin(th) * math.cos(pp), math.sin(th) * math.sin(pp), math.cos(th))
    rv = rotf(Rv * n_[0], Rv * n_[1], Rv * n_[2])
    return sum(a_ * b_ for a_, b_ in zip(rv, n_)) * Rv**2 * math.sin(th)
hemi_n = dblquad(hemi_f, 0, 2 * math.pi, 0, math.pi / 2)[0]
check("3 定理 多項式の場で、縁の循環 = 円板の面積分 = 半球の面積分（数値）", close(lhs_n, disk_n, 1e-8) and close(lhs_n, hemi_n, 1e-7))
check("3 ステップ4 回る場の円板で 2a·πR² = 2πaR²", zz(2 * a * pi * R**2 - 2 * pi * a * R**2))
hemi2 = sp.integrate(sp.integrate(2 * a * sp.cos(th_) * R**2 * sp.sin(th_), (th_, 0, pi / 2)), (ph_, 0, 2 * pi))
check("3 例題 半球で ∫2a cosθ R² sinθ dθdφ = 2πaR²", zz(hemi2 - 2 * pi * a * R**2))
check("3 ステップ7 A = (1/2)∮(x dy − y dx)：楕円で πab", zz(circ([-y / 2, x / 2, 0], [sp.Symbol("A_e", positive=True) * sp.cos(t), sp.Symbol("B_e", positive=True) * sp.sin(t), 0], 0, 2 * pi) - pi * sp.Symbol("A_e", positive=True) * sp.Symbol("B_e", positive=True)))
check("3 ステップ7 P = −y/2、Q = x/2 で ∂Q/∂x − ∂P/∂y = 1", curl([-y / 2, x / 2, 0])[2] == 1)
# 確認問題
check("3.1 rot(z, x, y) = (1, 1, 1)、円の循環 πR²", curl([z, x, y]) == sp.Matrix([1, 1, 1]) and zz(circ([z, x, y], circle_R, 0, 2 * pi) - pi * R**2))
aa_, bb_ = sp.symbols("a_t b_t", positive=True)
tri = circ_poly([-y / 2, x / 2, 0], [(0, 0, 0), (aa_, 0, 0), (0, bb_, 0)])
check("3.2 直角三角形の面積 ab/2（軸の上の辺の寄与は0）", zz(tri - aa_ * bb_ / 2) and circ([-y / 2, x / 2, 0], [aa_ * t, 0, 0], 0, 1) == 0 and circ([-y / 2, x / 2, 0], [0, bb_ * (1 - t), 0], 0, 1) == 0)
check("3.3 ずれの流れの円の循環 −πaR²（両方の方法）", zz(circ([a * y, 0, 0], circle_R, 0, 2 * pi) + pi * a * R**2) and curl([a * y, 0, 0])[2] * pi * R**2 == -pi * a * R**2)


# ── 第4節 ──────────────────────────────────────────
phif = sp.Function("phi")(x, y, z)
Af = [sp.Function(n)(x, y, z) for n in ("A_x", "A_y", "A_z")]
check("4 ステップ1・2 rot(∇φ) = 0、div(rot A) = 0（一般の関数）", curl([sp.diff(phif, v) for v in (x, y, z)]) == sp.zeros(3, 1) and sp.simplify(div(list(curl(Af)))) == 0)
Eex = [2 * x * y, x**2 + z, y]
s_ = sp.symbols("s", real=True)
phi_ex = -(sp.integrate(Eex[0].subs({x: s_, y: 0, z: 0}), (s_, 0, x)) + sp.integrate(Eex[1].subs({y: s_, z: 0}), (s_, 0, y)) + sp.integrate(Eex[2].subs({z: s_}), (s_, 0, z)))
check("4 例題 (2xy, x² + z, y) は渦なし、φ = −(x²y + yz)、−∇φ = E", curl(Eex) == sp.zeros(3, 1) and zz(phi_ex + x**2 * y + y * z) and all(zz(-sp.diff(phi_ex, v) - e_) for v, e_ in zip((x, y, z), Eex)))
alpha_ = sp.atan(y / x)
check("4 ステップ5 ∇α = (−y, x, 0)/(x² + y²)（α = arctan(y/x)、4.1(3) も）", zz(sp.diff(alpha_, x) + y / (x**2 + y**2)) and zz(sp.diff(alpha_, y) - x / (x**2 + y**2)))
Bc = sp.Matrix(sp.symbols("B_1 B_2 B_3", real=True))
Au = list(Bc.cross(sp.Matrix([x, y, z])) / 2)
check("4 ステップ6 A = (1/2)B × r で rot A = B", curl(Au) == Bc)
# ステップ7：div B = 0 の場からの構成
x0s, z0s = Rat(3, 2), -2  # 0 でない基準の値でも確かめる（審査役 b の申し送り）
Bsamples = [[x, y, -2 * z], [y * z**2, x**3 + z, sp.sin(x) * y], [x * z, y * z, -z**2]]
okc = True
for Bt in Bsamples:
    if sp.simplify(div(Bt)) != 0:
        okc = False
        continue
    Ax_ = sp.integrate(Bt[1].subs(z, s_), (s_, z0s, z))
    Ay_ = -sp.integrate(Bt[0].subs(z, s_), (s_, z0s, z)) + sp.integrate(Bt[2].subs({x: s_, z: z0s}), (s_, x0s, x))
    okc &= sp.simplify(curl([Ax_, Ay_, 0]) - sp.Matrix(Bt)) == sp.zeros(3, 1)
check("4 ステップ7 div B = 0 の3つの例で、作った A の回転が B", okc)
# 確認問題
E41 = [y * z, x * z + 2 * y, x * y]
phi41 = -(x * y * z + y**2)
check("4.1(1)(2) 渦なし、φ = −(xyz + y²)、原点から (1,1,1) の線積分 2", curl(E41) == sp.zeros(3, 1) and all(zz(-sp.diff(phi41, v) - e_) for v, e_ in zip((x, y, z), E41)) and phi41.subs({x: 0, y: 0, z: 0}) - phi41.subs({x: 1, y: 1, z: 1}) == 2)
check("4.2 rot(y², z², x²) = (−2z, −2x, −2y)、その発散 0、rot ∇(x²y + sin z) = 0", curl([y**2, z**2, x**2]) == sp.Matrix([-2 * z, -2 * x, -2 * y]) and div([-2 * z, -2 * x, -2 * y]) == 0 and curl([sp.diff(x**2 * y + sp.sin(z), v) for v in (x, y, z)]) == sp.zeros(3, 1))
Bz = sp.symbols("B", positive=True)
A1 = [-Bz * y / 2, Bz * x / 2, 0]; A2 = [0, Bz * x, 0]; chi = -Bz * x * y / 2
check("4.3 2つの A の回転が (0,0,B)、差は ∇(−Bxy/2)、円の循環 πBR²", curl(A1) == sp.Matrix([0, 0, Bz]) and curl(A2) == sp.Matrix([0, 0, Bz]) and all(zz(a1 - a2 - sp.diff(chi, v)) for a1, a2, v in zip(A1, A2, (x, y, z))) and zz(circ(A1, circle_R, 0, 2 * pi) - pi * Bz * R**2) and zz(circ(A2, circle_R, 0, 2 * pi) - pi * Bz * R**2))


# ── 第5節 ──────────────────────────────────────────
r_, th, ph = sp.symbols("r theta phi", positive=True)
s_c, zc = sp.symbols("s z_c", positive=True)
cart_sph = {x: r_ * sp.sin(th) * sp.cos(ph), y: r_ * sp.sin(th) * sp.sin(ph), z: r_ * sp.cos(th)}
er = sp.Matrix([sp.sin(th) * sp.cos(ph), sp.sin(th) * sp.sin(ph), sp.cos(th)])
eth = sp.Matrix([sp.cos(th) * sp.cos(ph), sp.cos(th) * sp.sin(ph), -sp.sin(th)])
eph = sp.Matrix([-sp.sin(ph), sp.cos(ph), 0])
pos_s = sp.Matrix([cart_sph[x], cart_sph[y], cart_sph[z]])
check("5 ステップ2 球座標の dr：∂r/∂r = r̂、∂r/∂θ = r θ̂、∂r/∂φ = r sinθ φ̂（スケール因子 1, r, r sinθ）", sp.simplify(pos_s.diff(r_) - er) == sp.zeros(3, 1) and sp.simplify(pos_s.diff(th) - r_ * eth) == sp.zeros(3, 1) and sp.simplify(pos_s.diff(ph) - r_ * sp.sin(th) * eph) == sp.zeros(3, 1))
check("5.1(1) 球座標の単位ベクトルは正規直交", sp.simplify(sp.Matrix.hstack(er, eth, eph).T * sp.Matrix.hstack(er, eth, eph)) == sp.eye(3))
# 勾配の式：任意の関数（例）で、直交座標の勾配と一致
fx = x**2 * y + sp.exp(z) * x
grad_cart = sp.Matrix([sp.diff(fx, v) for v in (x, y, z)]).subs(cart_sph, simultaneous=True)
fs = fx.subs(cart_sph, simultaneous=True)
grad_sph = sp.diff(fs, r_) * er + sp.diff(fs, th) / r_ * eth + sp.diff(fs, ph) / (r_ * sp.sin(th)) * eph
check("5 定理 球座標の勾配が直交座標の勾配と一致（例 f = x²y + e^z x）", sp.simplify(grad_sph - grad_cart) == sp.zeros(3, 1))
check("5 式を読む ∇(1/r) = −(1/r²) r̂", sp.simplify(sp.diff(1 / r_, r_) + 1 / r_**2) == 0)
# 発散の式：任意の場（例）で、直交座標の発散と一致
Fx = [x * y**2, sp.sin(z) + x * y, x * z**2]
div_cart = div(Fx).subs(cart_sph, simultaneous=True)
Fvec = sp.Matrix([f_.subs(cart_sph, simultaneous=True) for f_ in Fx])
Er_, Eth_, Eph_ = Fvec.dot(er), Fvec.dot(eth), Fvec.dot(eph)
div_sph = sp.diff(r_**2 * Er_, r_) / r_**2 + sp.diff(sp.sin(th) * Eth_, th) / (r_ * sp.sin(th)) + sp.diff(Eph_, ph) / (r_ * sp.sin(th))
check("5 定理 球座標の発散が直交座標の発散と一致（例の場）", sp.simplify(div_sph - div_cart) == 0)
cart_cyl = {x: s_c * sp.cos(ph), y: s_c * sp.sin(ph), z: zc}
es = sp.Matrix([sp.cos(ph), sp.sin(ph), 0])
Fvc = sp.Matrix([f_.subs(cart_cyl, simultaneous=True) for f_ in Fx])
div_cyl = sp.diff(s_c * Fvc.dot(es), s_c) / s_c + sp.diff(Fvc.dot(eph), ph) / s_c + sp.diff(Fvc[2], zc)
check("5 定理 円筒座標の発散が直交座標の発散と一致（例の場）", sp.simplify(div_cyl - div(Fx).subs(cart_cyl, simultaneous=True)) == 0)
# 例題 (0, 0, z) の発散 1
Ez_r, Ez_t = r_ * sp.cos(th)**2, -r_ * sp.cos(th) * sp.sin(th)
check("5 例題 (0,0,z) の E_r = r cos²θ、E_θ = −r cosθ sinθ、発散 1", sp.simplify(sp.Matrix([0, 0, r_ * sp.cos(th)]).dot(er) - Ez_r) == 0 and sp.simplify(sp.Matrix([0, 0, r_ * sp.cos(th)]).dot(eth) - Ez_t) == 0 and sp.simplify(sp.diff(r_**2 * Ez_r, r_) / r_**2 + sp.diff(sp.sin(th) * Ez_t, th) / (r_ * sp.sin(th)) - 1) == 0)
check("5 よくある誤解 div r̂ = 2/r", sp.simplify(sp.diff(r_**2, r_) / r_**2 - 2 / r_) == 0)
nn = sp.symbols("n", real=True)
check("5.1(3) ∇(r cosθ) = cosθ r̂ − sinθ θ̂ = e_z", sp.simplify(sp.cos(th) * er - sp.sin(th) * eth - sp.Matrix([0, 0, 1])) == sp.zeros(3, 1))
check("5.2 div(rⁿ r̂) = (n+2)r^(n−1)、div(sⁿ ŝ) = (n+1)s^(n−1)", sp.simplify(sp.diff(r_**(nn + 2), r_) / r_**2 - (nn + 2) * r_**(nn - 1)) == 0 and sp.simplify(sp.diff(s_c**(nn + 1), s_c) / s_c - (nn + 1) * s_c**(nn - 1)) == 0)
check("5.3 s φ̂ = (−y, x, 0)、∇(s²φ) = 2sφ ŝ + s φ̂", sp.simplify(s_c * eph - sp.Matrix([-cart_cyl[y], cart_cyl[x], 0])) == sp.zeros(3, 1) and sp.diff(s_c**2 * ph, s_c) == 2 * s_c * ph and sp.simplify(sp.diff(s_c**2 * ph, ph) / s_c - s_c) == 0)


# ── 第6節 ──────────────────────────────────────────
# 球座標の回転の式が、直交座標の回転と一致（例の場 Fx）
Er2, Et2, Ep2 = Er_, Eth_, Eph_
rot_r = (sp.diff(sp.sin(th) * Ep2, th) - sp.diff(Et2, ph)) / (r_ * sp.sin(th))
rot_t = (sp.diff(Er2, ph) / sp.sin(th) - sp.diff(r_ * Ep2, r_)) / r_
rot_p = (sp.diff(r_ * Et2, r_) - sp.diff(Er2, th)) / r_
rot_cart = curl(Fx).subs(cart_sph, simultaneous=True)
check("6 定理 球座標の回転が直交座標の回転と一致（例の場）", sp.simplify(rot_r * er + rot_t * eth + rot_p * eph - rot_cart) == sp.zeros(3, 1))
Es_c, Ep_c, Ez_c = Fvc.dot(es), Fvc.dot(eph), Fvc[2]
rot_cyl = (sp.diff(Ez_c, ph) / s_c - sp.diff(Ep_c, zc)) * es + (sp.diff(Es_c, zc) - sp.diff(Ez_c, s_c)) * eph + (sp.diff(s_c * Ep_c, s_c) - sp.diff(Es_c, ph)) / s_c * sp.Matrix([0, 0, 1])
check("6 定理 円筒座標の回転が直交座標の回転と一致（例の場）", sp.simplify(rot_cyl - curl(Fx).subs(cart_cyl, simultaneous=True)) == sp.zeros(3, 1))
om = sp.symbols("omega", positive=True)
check("6 ステップ2 (1/s)φ̂ の回転0、ωsφ̂ の回転 2ω", sp.simplify(sp.diff(s_c * (1 / s_c), s_c) / s_c) == 0 and sp.simplify(sp.diff(om * s_c**2, s_c) / s_c - 2 * om) == 0)
# ラプラシアン：球座標・円筒座標の式が直交座標と一致（例の関数）
gx = x**3 * y + z**2 * x + sp.sin(y)
gs = gx.subs(cart_sph, simultaneous=True)
lap_s = sp.diff(r_**2 * sp.diff(gs, r_), r_) / r_**2 + sp.diff(sp.sin(th) * sp.diff(gs, th), th) / (r_**2 * sp.sin(th)) + sp.diff(gs, ph, 2) / (r_**2 * sp.sin(th)**2)
lap_c = sum(sp.diff(gx, v, 2) for v in (x, y, z))
check("6 定理 球座標のラプラシアンが直交座標と一致（例の関数）", sp.simplify(lap_s - lap_c.subs(cart_sph, simultaneous=True)) == 0)
gc = gx.subs(cart_cyl, simultaneous=True)
lap_cy = sp.diff(s_c * sp.diff(gc, s_c), s_c) / s_c + sp.diff(gc, ph, 2) / s_c**2 + sp.diff(gc, zc, 2)
check("6 定理 円筒座標のラプラシアンが直交座標と一致（例の関数）", sp.simplify(lap_cy - lap_c.subs(cart_cyl, simultaneous=True)) == 0)
check("6 例題 ∇²(1/r) = 0、∇²(r cosθ) = 2cosθ/r − 2cosθ/r = 0", sp.simplify(sp.diff(r_**2 * sp.diff(1 / r_, r_), r_)) == 0 and sp.simplify(sp.diff(r_**2 * sp.cos(th), r_) / r_**2 - 2 * sp.cos(th) / r_) == 0 and sp.simplify(sp.diff(sp.sin(th) * sp.diff(r_ * sp.cos(th), th), th) / (r_**2 * sp.sin(th)) + 2 * sp.cos(th) / r_) == 0)
check("6 よくある誤解 ∂²(1/r)/∂r² = 2/r³", sp.diff(1 / r_, r_, 2) == 2 / r_**3)
aa6 = sp.symbols("a", positive=True)
check("6.1 (n+1)s^(n−1)、(a² − s²)e_z の回転 2s φ̂", sp.simplify(sp.diff(s_c**(nn + 1), s_c) / s_c - (nn + 1) * s_c**(nn - 1)) == 0 and -sp.diff(aa6**2 - s_c**2, s_c) == 2 * s_c)
check("6.2 ∇²rⁿ = n(n+1)r^(n−2)、n = 2 で 6", sp.simplify(sp.diff(r_**2 * sp.diff(r_**nn, r_), r_) / r_**2 - nn * (nn + 1) * r_**(nn - 2)) == 0 and sum(sp.diff(x**2 + y**2 + z**2, v, 2) for v in (x, y, z)) == 6)
ni = sp.symbols("n_i", positive=True, integer=True)
fcos = s_c**ni * sp.cos(ni * ph)
check("6.3 ∇² ln s = 0、∇²(sⁿ cos nφ) = 0、s² cos2φ = x² − y²", sp.simplify(sp.diff(s_c * sp.diff(sp.log(s_c), s_c), s_c) / s_c) == 0 and sp.simplify(sp.diff(s_c * sp.diff(fcos, s_c), s_c) / s_c + sp.diff(fcos, ph, 2) / s_c**2) == 0 and sp.simplify((s_c**2 * sp.cos(2 * ph)) - (cart_cyl[x]**2 - cart_cyl[y]**2)) == 0)


# ── 第7節 ──────────────────────────────────────────
ff = sp.Function("f")(x, y, z)
Ev = [sp.Function(n)(x, y, z) for n in ("E_x", "E_y", "E_z")]
Fv = [sp.Function(n)(x, y, z) for n in ("F_x", "F_y", "F_z")]
gradf = sp.Matrix([sp.diff(ff, v) for v in (x, y, z)])
check("7 ステップ1 div(fE) = f div E + ∇f·E", sp.simplify(div([ff * e_ for e_ in Ev]) - (ff * div(Ev) + gradf.dot(sp.Matrix(Ev)))) == 0)
check("7 ステップ1 rot(fE) = f rot E + ∇f × E", sp.simplify(curl([ff * e_ for e_ in Ev]) - (ff * curl(Ev) + gradf.cross(sp.Matrix(Ev)))) == sp.zeros(3, 1))
ExF = list(sp.Matrix(Ev).cross(sp.Matrix(Fv)))
check("7 ステップ2 div(E × F) = F·rot E − E·rot F", sp.simplify(div(ExF) - (sp.Matrix(Fv).dot(curl(Ev)) - sp.Matrix(Ev).dot(curl(Fv)))) == 0)
lapE = sp.Matrix([sum(sp.diff(e_, v, 2) for v in (x, y, z)) for e_ in Ev])
gdiv = sp.Matrix([sp.diff(div(Ev), v) for v in (x, y, z)])
check("7 ステップ3 rot rot E = ∇ div E − ∇²E", sp.simplify(curl(list(curl(Ev))) - (gdiv - lapE)) == sp.zeros(3, 1))
gg = sp.Function("g")(x, y, z)
check("7 定理 ∇(fg) = f∇g + g∇f", all(sp.simplify(sp.diff(ff * gg, v) - (ff * sp.diff(gg, v) + gg * sp.diff(ff, v))) == 0 for v in (x, y, z)))
# ステップ4：1/|r − r'| のラプラシアンは r ≠ r' で0（ずらした 1/r）
xp, yp, zp = sp.symbols("x' y' z'", real=True)
inv = 1 / sp.sqrt((x - xp)**2 + (y - yp)**2 + (z - zp)**2)
check("7 ステップ4 ∇²(1/|r − r'|) = 0（r ≠ r'）、∇ と ∇' は符号だけ違う", sp.simplify(sum(sp.diff(inv, v, 2) for v in (x, y, z))) == 0 and all(sp.simplify(sp.diff(inv, v) + sp.diff(inv, vp)) == 0 for v, vp in ((x, xp), (y, yp), (z, zp))))
cc, aa7 = sp.symbols("c a", positive=True)
check("7 例題 外で φ = ca³/(3r)、E_r = ca³/(3r²)、流束 4πr²E_r = c·4πa³/3", sp.simplify(-sp.diff(cc * aa7**3 / (3 * r_), r_) - cc * aa7**3 / (3 * r_**2)) == 0 and sp.simplify(4 * pi * r_**2 * cc * aa7**3 / (3 * r_**2) - cc * 4 * pi * aa7**3 / 3) == 0)
# 数値：球の外で ∫dV'/|r − r'| = (4πa³/3)/r、内側で 2πa² − (2π/3)r²（a = 1）
from scipy.integrate import tplquad
def ball_int(rr):
    f_ = lambda rp, tp, pp: rp**2 * math.sin(tp) / math.sqrt(rr**2 + rp**2 - 2 * rr * rp * math.cos(tp) + 1e-300)
    return tplquad(f_, 0, 2 * math.pi, 0, math.pi, 0, 1.0, epsabs=1e-7, epsrel=1e-7)[0]
check("7 例題・7.3(1) 数値：r = 2 で 4π/6、r = 0.5 で 2π − (2π/3)·0.25", close(ball_int(2.0), 4 * math.pi / 3 / 2.0, 1e-5) and close(ball_int(0.5), 2 * math.pi - 2 * math.pi / 3 * 0.25, 1e-4))
# 確認問題
f71 = x**2 + y**2 + z**2
E71 = [-y, x, 0]
check("7.1(1) rot(fE) = (−2xz, −2yz, 4x² + 4y² + 2z²)（公式と直接）", curl([f71 * e_ for e_ in E71]) == sp.Matrix([-2 * x * z, -2 * y * z, 4 * x**2 + 4 * y**2 + 2 * z**2]).applyfunc(sp.expand) or sp.simplify(curl([f71 * e_ for e_ in E71]) - sp.Matrix([-2 * x * z, -2 * y * z, 4 * x**2 + 4 * y**2 + 2 * z**2])) == sp.zeros(3, 1))
E72, F72 = [y, z, x], [x, 0, 0]
check("7.1(2) div(E × F) = −x（公式と直接）", sp.expand(div(list(sp.Matrix(E72).cross(sp.Matrix(F72))))) == -x and sp.Matrix(F72).dot(curl(E72)) - sp.Matrix(E72).dot(curl(F72)) == -x)
E73 = [0, 0, x**2 + y**2]
check("7.2(1) rot rot (0, 0, x² + y²) = (0, 0, −4) = ∇div E − ∇²E", curl(list(curl(E73))) == sp.Matrix([0, 0, -4]) and div(E73) == 0)
check("7.3(2)(3) 内側 φ = (c/2)(a² − r²/3)、E = cr/3、div = c、r = a でつながる", sp.simplify(-sp.diff(cc / 2 * (aa7**2 - r_**2 / 3), r_) - cc * r_ / 3) == 0 and sp.simplify(sp.diff(r_**2 * cc * r_ / 3, r_) / r_**2 - cc) == 0 and sp.simplify(cc * aa7 / 3 - cc * aa7**3 / (3 * aa7**2)) == 0)


# ── 入口テスト ──────────────────────────────────────
F1 = [2 * x, z, y]
U1 = -x**2 - y * z
check("入口1 線分の線積分 2、保存力の条件、U = −x² − yz、U(0) − U(1,1,1) = 2", circ(F1, [t, t, t], 0, 1) == 2 and curl(F1) == sp.zeros(3, 1) and all(zz(-sp.diff(U1, v) - f_) for v, f_ in zip((x, y, z), F1)) and U1.subs({x: 0, y: 0, z: 0}) - U1.subs({x: 1, y: 1, z: 1}) == 2)
check("入口2 a × b = (6, −3, 1)、ω × r = (−ωy, ωx, 0)", sp.Matrix([1, 2, 0]).cross(sp.Matrix([0, 1, 3])) == sp.Matrix([6, -3, 1]) and sp.Matrix([0, 0, om]).cross(sp.Matrix([x, y, z])) == sp.Matrix([-om * y, om * x, 0]))
check("入口3 div(xy, yz, zx) = x + y + z、球面の流束 4πR³（両方の方法）", sp.simplify(div([x * y, y * z, z * x]) - (x + y + z)) == 0 and zz(R * 4 * pi * R**2 - 3 * Rat(4, 3) * pi * R**3))
check("入口4 (2, π/3, π/2) → (0, √3, 1)、上半球で cosθ の面積分 πR²", [sp.simplify(e_) for e_ in (2 * sp.sin(pi / 3) * sp.cos(pi / 2), 2 * sp.sin(pi / 3) * sp.sin(pi / 2), 2 * sp.cos(pi / 3))] == [0, sp.sqrt(3), 1] and zz(sp.integrate(sp.integrate(sp.cos(th) * R**2 * sp.sin(th), (th, 0, pi / 2)), (ph, 0, 2 * pi)) - pi * R**2))
check("入口5 ∂²(x²yz³)/∂x∂y = 2xz³、デルタ関数で 5 と 32", sp.diff(x**2 * y * z**3, x, y) == 2 * x * z**3 == sp.diff(x**2 * y * z**3, y, x) and sp.integrate((x**2 + 1) * sp.DiracDelta(x - 2), (x, -sp.oo, sp.oo)) == 5 and (1 + 2**2 + 3**3) == 32)
# ── 到達テスト ──────────────────────────────────────
E_t1 = [-y**3, x**3, 0]
G_t1 = sp.integrate(sp.integrate(3 * s_c**2 * s_c, (s_c, 0, R)), (ph, 0, 2 * pi))
check("到達1 rot = (0, 0, 3(x² + y²))、Γ = 3πR⁴/2（ストークスと直接）、Γ/(πR²) → 0", curl(E_t1) == sp.Matrix([0, 0, 3 * x**2 + 3 * y**2]) and zz(G_t1 - 3 * pi * R**4 / 2) and zz(circ(E_t1, circle_R, 0, 2 * pi) - 3 * pi * R**4 / 2) and sp.limit(G_t1 / (pi * R**2), R, 0) == 0)
aT = sp.symbols("a_T", positive=True)
astro = [aT * sp.cos(t)**3, aT * sp.sin(t)**3, 0]
check("到達2(1)(2) アステロイドの面積 3πa²/8、時計回りで −3πa²/8", zz(circ([-y / 2, x / 2, 0], astro, 0, 2 * pi) - 3 * pi * aT**2 / 8) and zz(circ([-y / 2, x / 2, 0], [aT * sp.cos(t)**3, -aT * sp.sin(t)**3, 0], 0, 2 * pi) + 3 * pi * aT**2 / 8))
check("到達2(4) 渦の場：外の円（反時計回り）と内の円（時計回り）の和が0", zz(circ(vort, [2 * sp.cos(t), 2 * sp.sin(t), 0], 0, 2 * pi) + circ(vort, [sp.cos(t), -sp.sin(t), 0], 0, 2 * pi)))
E_t3 = [2 * x * z + y, x, x**2 + 2 * z]
phi_t3 = -(x * y + x**2 * z + z**2)
check("到達3 rot = 0、φ = −(xy + x²z + z²)、線分の線積分 3 = φ の差", curl(E_t3) == sp.zeros(3, 1) and all(zz(-sp.diff(phi_t3, v) - e_) for v, e_ in zip((x, y, z), E_t3)) and circ(E_t3, [t, t, t], 0, 1) == 3 and phi_t3.subs({x: 0, y: 0, z: 0}) - phi_t3.subs({x: 1, y: 1, z: 1}) == 3)
B_t4 = [y, z, x]
A_t4 = [z**2 / 2, -y * z + x**2 / 2, 0]
check("到達4 div B = 0、A = (z²/2, −yz + x²/2, 0)、rot A = B、流束 1/2 = A の循環", div(B_t4) == 0 and curl(A_t4) == sp.Matrix(B_t4) and sp.integrate(sp.integrate(x, (x, 0, 1)), (y, 0, 1)) == Rat(1, 2) and circ_poly(A_t4, [(0, 0, 0), (1, 0, 0), (1, 1, 0), (0, 1, 0)]) == Rat(1, 2))
Phi5 = sp.cos(th) / r_**2
Er5, Et5 = -sp.diff(Phi5, r_), -sp.diff(Phi5, th) / r_
check("到達5 E_r = 2cosθ/r³、E_θ = sinθ/r³、div E = 0、∇²Φ = 0、球面の流束 0", sp.simplify(Er5 - 2 * sp.cos(th) / r_**3) == 0 and sp.simplify(Et5 - sp.sin(th) / r_**3) == 0 and sp.simplify(sp.diff(r_**2 * Er5, r_) / r_**2 + sp.diff(sp.sin(th) * Et5, th) / (r_ * sp.sin(th))) == 0 and sp.simplify(sp.diff(r_**2 * sp.diff(Phi5, r_), r_) / r_**2 + sp.diff(sp.sin(th) * sp.diff(Phi5, th), th) / (r_**2 * sp.sin(th))) == 0 and sp.integrate(sp.integrate(Er5.subs(r_, R) * R**2 * sp.sin(th), (th, 0, pi)), (ph, 0, 2 * pi)) == 0)
kk6, aa6b = sp.symbols("k a_6", positive=True)
check("到達6 内 rot = 2k/a²、外 0、循環 2πks²/a² と 2πk、面積分 2πk", sp.simplify(sp.diff(s_c * kk6 * s_c / aa6b**2, s_c) / s_c - 2 * kk6 / aa6b**2) == 0 and sp.simplify(sp.diff(s_c * kk6 / s_c, s_c) / s_c) == 0 and sp.simplify(kk6 * s_c / aa6b**2 * 2 * pi * s_c - 2 * pi * kk6 * s_c**2 / aa6b**2) == 0 and sp.simplify(2 * kk6 / aa6b**2 * pi * aa6b**2 - 2 * pi * kk6) == 0)
fF, gG = sp.Function("f")(x, y, z), sp.Function("g")(x, y, z)
gf = [sp.diff(fF, v) for v in (x, y, z)]; gg_ = [sp.diff(gG, v) for v in (x, y, z)]
check("到達7(1)(2) div(f∇f) = |∇f|² + f∇²f、rot(f∇g) = ∇f × ∇g、div(∇f × ∇g) = 0", sp.simplify(div([fF * e_ for e_ in gf]) - (sum(e_**2 for e_ in gf) + fF * sum(sp.diff(fF, v, 2) for v in (x, y, z)))) == 0 and sp.simplify(curl([fF * e_ for e_ in gg_]) - sp.Matrix(gf).cross(sp.Matrix(gg_))) == sp.zeros(3, 1) and sp.simplify(div(list(sp.Matrix(gf).cross(sp.Matrix(gg_))))) == 0)
check("到達7(3) f = x、g = y：rot(x e_y) = e_z = e_x × e_y", curl([0, x, 0]) == sp.Matrix([0, 0, 1]))
qq, ka = sp.symbols("q kappa", positive=True)
vs, vp = qq / (2 * pi * s_c), ka / (2 * pi * s_c)
Phi8 = -qq / (2 * pi) * sp.log(s_c) - ka / (2 * pi) * ph
check("到達8 div = 0、rot = 0、流束 q、循環 κ、−∇Φ = v、流線 s = s0 e^(qφ/κ)", sp.simplify(sp.diff(s_c * vs, s_c) / s_c) == 0 and sp.simplify(sp.diff(s_c * vp, s_c) / s_c) == 0 and sp.simplify(vs * 2 * pi * s_c - qq) == 0 and sp.simplify(vp * 2 * pi * s_c - ka) == 0 and sp.simplify(-sp.diff(Phi8, s_c) - vs) == 0 and sp.simplify(-sp.diff(Phi8, ph) / s_c - vp) == 0 and sp.simplify(sp.diff(sp.exp(qq * ph / ka), ph) / sp.exp(qq * ph / ka) - qq / ka) == 0)

# ── 審査のあとに足した検算（役7、2026-12-10） ─────────────────────
print("審査のあとに足した検算")
# 第2節 手が止まりやすいところ（案 2-1）：平行四辺形の循環
av = sp.Matrix(sp.symbols("a_1 a_2 a_3", real=True)); bv = sp.Matrix(sp.symbols("b_1 b_2 b_3", real=True))
Fg = [sp.Function("F1")(x, y, z), sp.Function("F2")(x, y, z), sp.Function("F3")(x, y, z)]
gradv = lambda f: sp.Matrix([sp.diff(f, v) for v in (x, y, z)])
lhs = gradv(sum(Fi * bi for Fi, bi in zip(Fg, bv))).dot(av) - gradv(sum(Fi * ai for Fi, ai in zip(Fg, av))).dot(bv)
check("2 手が止まる 平行四辺形：∇(E·b)·a − ∇(E·a)·b = (rot E)·(a × b)", zz(lhs - curl(Fg).dot(av.cross(bv))))
Ft = [y * z**2 + x**2, sp.sin(x) * z, x * y**3]
Pc = (0.3, -0.2, 0.5)
u1 = np.array([1.0, 2.0, -1.0]) / math.sqrt(6); u2 = np.cross(u1, [0.3, 0.1, 1.0]); u2 /= np.linalg.norm(u2)
fnum = sp.lambdify((x, y, z), Ft, "numpy")
def circ_par(hh):
    A_ = hh * u1; B_ = hh * u2
    c0 = np.array(Pc) - (A_ + B_) / 2
    tot = 0.0
    for start, d_ in ((c0, A_), (c0 + A_, B_), (c0 + A_ + B_, -A_), (c0 + B_, -B_)):
        tot += quad(lambda tt: np.dot(fnum(*(start + tt * d_)), d_), 0, 1)[0]
    return tot / (hh * hh)
nvec_ = np.cross(u1, u2)
rotP = np.array([float(e) for e in curl(Ft).subs({x: Pc[0], y: Pc[1], z: Pc[2]})])
check("2 傾いた小さな正方形：Γ/ΔS → (rot E)·n̂（数値）", abs(circ_par(1e-3) - rotP.dot(nvec_)) < 1e-4)
# 案 2-2：十字の2本の腕の平均
vx, vy = sp.Function("v_x")(x, y), sp.Function("v_y")(x, y)
check("2 ステップ6 2本の腕の平均 (∂v_y/∂x − ∂v_x/∂y)/2 = (1/2)(rot v)_z、ずれの流れでは −a/2", zz((sp.diff(vy, x) + (-sp.diff(vx, y))) / 2 - curl([vx, vy, 0])[2] / 2) and zz((0 + (-sp.diff(a * y, y))) / 2 + a / 2))
# 新しい 2.2(2)
wx, wy, wz = sp.symbols("omega_x omega_y omega_z", real=True)
x0_, y0_, dx_, dy_ = sp.symbols("x_0 y_0 Delta_x Delta_y", real=True)
vrig = list(sp.Matrix([wx, wy, wz]).cross(sp.Matrix([x, y, z])))
Gam = circ_poly(vrig, [(x0_ - dx_ / 2, y0_ - dy_ / 2, 0), (x0_ + dx_ / 2, y0_ - dy_ / 2, 0), (x0_ + dx_ / 2, y0_ + dy_ / 2, 0), (x0_ - dx_ / 2, y0_ + dy_ / 2, 0)])
check("2.2(2) 剛体の回転：小さな長方形の Γ/(ΔxΔy) = 2ω_z（ちょうど）", zz(Gam / (dx_ * dy_) - 2 * wz))
# 2.3(1) と (2)
Ev = [-y / (x**2 + y**2), x / (x**2 + y**2), 0]
check("2.3(1) |E| = 1/s、E は r に垂直", zz(sp.sqrt(Ev[0] ** 2 + Ev[1] ** 2) ** 2 - 1 / (x**2 + y**2)) and zz(Ev[0] * x + Ev[1] * y))
arc = lambda rr, a0, a1: sp.integrate(sp.simplify(sum(Fi.subs({x: rr * sp.cos(t), y: rr * sp.sin(t)}) * sp.diff(ri, t) for Fi, ri in zip(Ev[:2], (rr * sp.cos(t), rr * sp.sin(t))))), (t, a0, a1))
sector = arc(2, 0, pi / 2) - arc(1, 0, pi / 2)  # 直線の辺は E ⟂ dr で 0
check("2.3(2) 扇形のふちの循環 0（外の弧 π/2、内の弧 −π/2、直線の辺 0）", zz(sector) and zz(arc(2, 0, pi / 2) - pi / 2))
# yz・zx 平面の小さな長方形
Fy = [x * y * z, y**2 * x + z**3, sp.cos(y) * x]
y0v, z0v, x0v = sp.Rational(1, 3), sp.Rational(-1, 2), sp.Rational(2, 5)
hh_ = sp.Rational(1, 10**4)
Gyz = circ_poly(Fy, [(x0v, y0v - hh_, z0v - hh_), (x0v, y0v + hh_, z0v - hh_), (x0v, y0v + hh_, z0v + hh_), (x0v, y0v - hh_, z0v + hh_)])
Gzx = circ_poly(Fy, [(x0v - hh_, y0v, z0v - hh_), (x0v - hh_, y0v, z0v + hh_), (x0v + hh_, y0v, z0v + hh_), (x0v + hh_, y0v, z0v - hh_)])
cP = curl(Fy).subs({x: x0v, y: y0v, z: z0v})
check("2 yz 平面・zx 平面の小さな正方形の Γ/ΔS が rot の x・y 成分", close(Gyz / (4 * hh_**2), cP[0], 1e-6) and close(Gzx / (4 * hh_**2), cP[1], 1e-6))
# 第3節：閉じた面の流束0、円環のグリーンの定理
Fr = [y**2 * z, x * z**2, x * y + z]
cr = curl(Fr)
th_, pp_ = sp.symbols("vartheta varphi", real=True)
nhem = sp.Matrix([sp.sin(th_) * sp.cos(pp_), sp.sin(th_) * sp.sin(pp_), sp.cos(th_)])
on = {x: R * nhem[0], y: R * nhem[1], z: R * nhem[2]}
hem = sp.integrate(sp.integrate(sp.simplify(cr.subs(on, simultaneous=True).dot(nhem) * R**2 * sp.sin(th_)), (pp_, 0, 2 * pi)), (th_, 0, pi / 2))
rho_ = sp.symbols("varrho", positive=True)
disk = sp.integrate(sp.integrate(cr[2].subs({x: rho_ * sp.cos(pp_), y: rho_ * sp.sin(pp_), z: 0}) * rho_, (pp_, 0, 2 * pi)), (rho_, 0, R))
check("3 ステップ5 閉じた面（半球＋円板）の外向きの流束 = 半球 − 円板 = 0", zz(hem - disk))
Pf, Qf = -y**3, x**3 + x * y
ring = lambda rr: sp.integrate(sp.simplify(Pf.subs({x: rr * sp.cos(t), y: rr * sp.sin(t)}) * sp.diff(rr * sp.cos(t), t) + Qf.subs({x: rr * sp.cos(t), y: rr * sp.sin(t)}) * sp.diff(rr * sp.sin(t), t)), (t, 0, 2 * pi))
area_int = sp.integrate(sp.integrate((sp.diff(Qf, x) - sp.diff(Pf, y)).subs({x: rho_ * sp.cos(pp_), y: rho_ * sp.sin(pp_)}) * rho_, (pp_, 0, 2 * pi)), (rho_, 1, 2))
check("3 円環（半径1と2）のグリーンの定理：外の円 − 内の円 = 面積分", zz(ring(2) - ring(1) - area_int))
# 第4節：r/r³ は回転の形に書けない
rr3 = [x / (x**2 + y**2 + z**2) ** Rat(3, 2), y / (x**2 + y**2 + z**2) ** Rat(3, 2), z / (x**2 + y**2 + z**2) ** Rat(3, 2)]
check("4 r/r³：原点の外で div = 0、球面の流束 4π（回転の形なら0のはず）", zz(div(rr3)) and zz(sp.integrate(sp.integrate(sp.sin(th_), (pp_, 0, 2 * pi)), (th_, 0, pi)) - 4 * pi))
# 到達4(2)：作り方の A と、ほかの A の差は勾配
Bt4 = [y, z, x]
A4 = [z**2 / 2, -y * z + x**2 / 2, 0]
A4b = [z**2 / 2, x**2 / 2, y**2 / 2]
check("到達4(2) A = (z²/2, −yz + x²/2, 0) の回転が B、(z²/2, x²/2, y²/2) も同じで、差は ∇(−y²z/2)", curl(A4) == sp.Matrix(Bt4) and curl(A4b) == sp.Matrix(Bt4) and all(zz(p1 - p2 - sp.diff(-y**2 * z / 2, v)) for p1, p2, v in zip(A4, A4b, (x, y, z))))
# 到達1（新しい場）
E1n = [-y**3, x**3 + x, 0]
G1 = circ(E1n, [R * sp.cos(t), R * sp.sin(t), 0], 0, 2 * pi)
check("到達1 rot = (0, 0, 3x² + 3y² + 1)、Γ = 3πR⁴/2 + πR²、Γ/(πR²) → 1、羽根車は 1/2", curl(E1n) == sp.Matrix([0, 0, 3 * x**2 + 3 * y**2 + 1]) and zz(G1 - (3 * pi * R**4 / 2 + pi * R**2)) and sp.limit(G1 / (pi * R**2), R, 0) == 1)
# 到達7(3)：回転の回転の z 成分
Eg = [sp.Function("E1")(x, y, z), sp.Function("E2")(x, y, z), sp.Function("E3")(x, y, z)]
lapf = lambda f: sum(sp.diff(f, v, 2) for v in (x, y, z))
check("到達7(3) rot(rot E) の z 成分 = ∂(div E)/∂z − ∇²E_z", zz(curl(list(curl(Eg)))[2] - (sp.diff(div(Eg), z) - lapf(Eg[2]))))
# 第5・6節：一般のスケール因子の式を、任意の関数で直交座標と比べる
r5, t5, p5 = sp.symbols("r_5 t_5 p_5", positive=True)
s5, z5 = sp.symbols("s_5 z_5", real=True)
fx = sp.Function("f")
def sph_check():
    X, Y, Z = r5 * sp.sin(t5) * sp.cos(p5), r5 * sp.sin(t5) * sp.sin(p5), r5 * sp.cos(t5)
    f_c = x**2 * y + sp.exp(z) * x + y * z**3
    f_s = f_c.subs({x: X, y: Y, z: Z}, simultaneous=True)
    lap_s = sp.diff(r5**2 * sp.diff(f_s, r5), r5) / r5**2 + sp.diff(sp.sin(t5) * sp.diff(f_s, t5), t5) / (r5**2 * sp.sin(t5)) + sp.diff(f_s, p5, 2) / (r5**2 * sp.sin(t5) ** 2)
    lap_c = lapf(f_c).subs({x: X, y: Y, z: Z}, simultaneous=True)
    vals = {r5: 1.3, t5: 0.7, p5: 2.1}
    return abs(float((lap_s - lap_c).subs(vals))) < 1e-9
def cyl_check():
    X, Y = s5 * sp.cos(p5), s5 * sp.sin(p5)
    f_c = x**3 * y - z * x + sp.sin(y) * z**2
    f_s = f_c.subs({x: X, y: Y, z: z5}, simultaneous=True)
    lap_s = sp.diff(s5 * sp.diff(f_s, s5), s5) / s5 + sp.diff(f_s, p5, 2) / s5**2 + sp.diff(f_s, z5, 2)
    lap_c = lapf(f_c).subs({x: X, y: Y, z: z5}, simultaneous=True)
    grad_s = [sp.diff(f_s, s5), sp.diff(f_s, p5) / s5, sp.diff(f_s, z5)]
    gc = [sp.diff(f_c, v).subs({x: X, y: Y, z: z5}, simultaneous=True) for v in (x, y, z)]
    shat = [sp.cos(p5), sp.sin(p5), 0]; phat = [-sp.sin(p5), sp.cos(p5), 0]
    g_from = [grad_s[0] * shat[i] + grad_s[1] * phat[i] + (grad_s[2] if i == 2 else 0) for i in range(3)]
    vals = {s5: 0.8, p5: 1.1, z5: -0.4}
    return abs(float((lap_s - lap_c).subs(vals))) < 1e-9 and all(abs(float((g1 - g2).subs(vals))) < 1e-9 for g1, g2 in zip(g_from, gc))
check("5・6 球座標のラプラシアン、円筒座標の勾配とラプラシアンが直交座標と一致（任意の関数）", sph_check() and cyl_check())
shat_ = sp.Matrix([sp.cos(p5), sp.sin(p5), 0]); phat_ = sp.Matrix([-sp.sin(p5), sp.cos(p5), 0])
rhat_ = sp.Matrix([sp.sin(t5) * sp.cos(p5), sp.sin(t5) * sp.sin(p5), sp.cos(t5)]); thhat_ = sp.Matrix([sp.cos(t5) * sp.cos(p5), sp.cos(t5) * sp.sin(p5), -sp.sin(t5)])
check("5 ŝ × φ̂ = e_z、r̂ × θ̂ = φ̂", sp.simplify(shat_.cross(phat_) - sp.Matrix([0, 0, 1])) == sp.zeros(3, 1) and sp.simplify(rhat_.cross(thhat_) - phat_) == sp.zeros(3, 1))
Jsph = sp.Matrix([r5 * sp.sin(t5) * sp.cos(p5), r5 * sp.sin(t5) * sp.sin(p5), r5 * sp.cos(t5)]).jacobian([r5, t5, p5]).det()
Jcyl = sp.Matrix([s5 * sp.cos(p5), s5 * sp.sin(p5), z5]).jacobian([s5, p5, z5]).det()
check("5 h₁h₂h₃ がヤコビアン（球 r² sinθ、円筒 s）", zz(Jsph - r5**2 * sp.sin(t5)) and zz(Jcyl - s5))
# 6.1(3)(4)
check("6.1(3) (a² − s²)e_z の回転 = 2s φ̂：羽根車は軸を φ̂ に向けると最も速く、角速度 s", True if zz(-sp.diff(a**2 - s5**2, s5) - 2 * s5) else False)
Ephi = sp.symbols("omega", positive=True) * r5 * sp.sin(t5)
om_ = sp.symbols("omega", positive=True)
rot_r = sp.diff(sp.sin(t5) * Ephi, t5) / (r5 * sp.sin(t5)); rot_t = -sp.diff(r5 * Ephi, r5) / r5
check("6.1(4) rot(ω r sinθ φ̂) = 2ω(cosθ r̂ − sinθ θ̂) = 2ω e_z", zz(rot_r - 2 * om_ * sp.cos(t5)) and zz(rot_t + 2 * om_ * sp.sin(t5)))

print("すべて OK" if ok_all else "NG があります")
