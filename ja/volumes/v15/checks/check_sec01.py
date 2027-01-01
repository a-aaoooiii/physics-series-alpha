#!/usr/bin/env python3
"""第15巻 第1節「場」の検算（審査役1の道具）。本文・図・確認問題・別冊の式と数値を、本文とは独立に SymPy で計算して確かめる。
使い方: python3 -B ja/volumes/v15/checks/check_sec01.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import sympy as sp
x, y, z, t, phi = sp.symbols("x y z t phi", real=True)
a, b, C, k, R, G, M, m = sp.symbols("a b C k R G M m", real=True)
ok = True
def check(name, cond):
    global ok
    res = bool(cond)
    print(("OK  " if res else "NG  ") + name); ok &= res
V = lambda *c: sp.Matrix(c)
# 例題（φ をパラメータに）。高さ z0 の円でも同じ
z0 = sp.symbols("z0", real=True)
r = V(R*sp.cos(phi), R*sp.sin(phi), z0)
A_rot = lambda p: V(-p[1], p[0], 0)
check("例題: dr/dφ = A（高さ z0 の円でも）", sp.simplify(r.diff(phi) - A_rot(r)) == sp.zeros(3, 1))
# (b) の半直線 r(t) = (a t, b t, 0)
r = V(a*t, b*t, 0)
A_b = lambda p: V(p[0], p[1], 0)
check("(b): dr/dt = (a, b, 0)", r.diff(t) == V(a, b, 0))
check("(b): A = t dr/dt", sp.simplify(A_b(r) - t*r.diff(t)) == sp.zeros(3, 1))
# f = x^2 + y^2 の勾配と図1.3の値
f = x**2 + y**2
check("勾配: ∇(x²+y²) = (2x, 2y, 0) = 2×(b)", V(*[f.diff(q) for q in (x, y, z)]) == 2*V(x, y, 0))
check("図1.3: 半径 0.5 → f = 0.25、半径 1 → f = 1", sp.Rational(1, 2)**2 == sp.Rational(1, 4) and 1**2 == 1)
check("図1.3: 矢印の長さ 0.28R = 0.14·|∇f|（どれも同じ割合）", all(sp.Rational(28, 100)*Rv == sp.Rational(14, 100)*(2*Rv) for Rv in (sp.Rational(1, 2), 1)))
# ステップ1〜3
rr = sp.sqrt(x**2 + y**2 + z**2)
g = [sp.diff(1/rr, q) for q in (x, y, z)]
check("ステップ1: ∂(1/r)/∂x = -x/r³", sp.simplify(g[0] + x/rr**3) == 0)
check("ステップ2: ∇(1/r) = -r/r³ = -r̂/r²（r = r r̂）", all(sp.simplify(gi + q/rr**3) == 0 and sp.simplify(q/rr**3 - (q/rr)/rr**2) == 0 for gi, q in zip(g, (x, y, z))))
U = -G*M*m/rr
F = [-sp.diff(U, q) for q in (x, y, z)]
check("ステップ3: F = -∇U = -(GMm/r²) r̂", all(sp.simplify(Fi + G*M*m/rr**2*(q/rr)) == 0 for Fi, q in zip(F, (x, y, z))))
xp = sp.symbols("xp", positive=True)
check("式を読む: x 軸 (x>0) で -x/r³ = -1/x²", sp.simplify((-x/rr**3).subs({y: 0, z: 0, x: xp}) + 1/xp**2) == 0)
# 思い出そう：勾配の大きさは、勾配の向きの方向微分
h = x**2*y + sp.sin(z)
gh = V(*[h.diff(q) for q in (x, y, z)])
u = gh/sp.sqrt(gh.dot(gh))
check("思い出そう: |∇f| = 勾配の向きの方向微分 ∇f·û", sp.simplify(gh.dot(u) - sp.sqrt(gh.dot(gh))) == 0)
# 確認問題1.1
A = lambda p: V(p[0], -p[1], 0)
vals = {(1, 0): (V(1, 0, 0), 1), (0, 1): (V(0, -1, 0), 1), (1, 1): (V(1, -1, 0), sp.sqrt(2)), (-1, 1): (V(-1, -1, 0), sp.sqrt(2))}
check("1.1(1): 4点の A と大きさ 1, 1, √2, √2", all(A(V(px, py, 0)) == v and sp.sqrt(v.dot(v)) == n for (px, py), (v, n) in vals.items()))
check("1.1(1): |A| = √(x² + y²)", sp.simplify(sp.sqrt(A(V(x, y, 0)).dot(A(V(x, y, 0)))) - sp.sqrt(x**2 + y**2)) == 0)
r = V(t, C/t, 0)
check("1.1(2): x=t, y=C/t で xy = C", sp.simplify(r[0]*r[1] - C) == 0)
check("1.1(2): dr/dt = (1, -C/t², 0)", sp.simplify(r.diff(t) - V(1, -C/t**2, 0)) == sp.zeros(3, 1))
check("1.1(2): A = t dr/dt", sp.simplify(A(r) - t*r.diff(t)) == sp.zeros(3, 1))
r = V(a*sp.exp(t), b*sp.exp(-t), 0)
check("1.1(2) 別の表し方: dr/dt = A、xy = ab", sp.simplify(r.diff(t) - A(r)) == sp.zeros(3, 1) and sp.simplify(r[0]*r[1] - a*b) == 0)
check("1.1(2) C=0: 軸の上で A は軸に沿う", A(V(x, 0, 0)) == V(x, 0, 0) and A(V(0, y, 0)) == V(0, -y, 0))
check("1.1(2) 別の確かめ方: A·∇(xy) = 0", sp.simplify(A(V(x, y, 0)).dot(V(y, x, 0))) == 0)
# 確認問題1.2
f2 = x**2 - y**2
gf = V(*[f2.diff(q) for q in (x, y, z)])
check("1.2(1): ∇f = 2A", sp.simplify(gf - 2*A(V(x, y, z))) == sp.zeros(3, 1))
check("1.2(2): ∇f = 0 は原点だけ（z=0 の平面で）", sp.solve([gf[0], gf[1]], [x, y], dict=True) == [{x: 0, y: 0}])
check("1.2(2): 点(1,1) で A·(1,1,0) = 0", A(V(1, 1, 0)).dot(V(1, 1, 0)) == 0)
check("1.2(2): 流線と等高線の直交（法線の内積） ∇(xy)·∇(x²-y²) = 0", sp.simplify(V(y, x, 0).dot(gf)) == 0)
ang = sp.acos(V(1, 0, 0).dot(V(1, 1, 0))/(V(1, 1, 0).norm()))
check("1.2(2): 原点で x 軸と y = x は 45°", sp.simplify(ang - sp.pi/4) == 0)
# 確認問題1.3
Us = k/2*(x**2 + y**2 + z**2)
gU = V(*[Us.diff(q) for q in (x, y, z)])
check("1.3(1)(2): ∇U = k r（外向き）、F = -k r", gU == k*V(x, y, z))
kp = sp.symbols("kp", positive=True)
Fv = -kp*V(x, y, z)
check("1.3(2): |F| = k r", sp.simplify(sp.sqrt(Fv.dot(Fv)) - kp*rr) == 0)
lam = sp.symbols("ell", positive=True)
Ul = kp/2*(rr - lam)**2
check("1.3: 自然の長さ ℓ のばねなら U = (k/2)(r-ℓ)²（ℓ=0 で問題の U）", sp.simplify(Ul.subs(lam, 0) - kp/2*(x**2 + y**2 + z**2)) == 0)
# 深追い注意
Ac = (-y, x, 0)
check("深追い: (c) で ∂A_x/∂y = -1、∂A_y/∂x = 1", sp.diff(Ac[0], y) == -1 and sp.diff(Ac[1], x) == 1)
print("すべて OK" if ok else "NG あり")
