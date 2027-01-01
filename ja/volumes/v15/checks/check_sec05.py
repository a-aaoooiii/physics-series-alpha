#!/usr/bin/env python3
"""第15巻 第5節「曲がった面の面積分」の検算（審査役1の道具）。本文・図・確認問題・別冊の式と数値を、本文とは独立に SymPy で計算して確かめる。
使い方: python3 -B ja/volumes/v15/checks/check_sec05.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import sympy as sp
a, R, s, h, A0, z = sp.symbols("a R s h A_0 z", positive=True)
th, ph, u, v = sp.symbols("theta phi u v", real=True)
ok = True
def chk(name, cond):
    global ok
    r = bool(cond)
    print(("OK  " if r else "NG  ") + name); ok &= r
Z = sp.zeros(3, 1)
# 球面
P = sp.Matrix([R*sp.sin(th)*sp.cos(ph), R*sp.sin(th)*sp.sin(ph), R*sp.cos(th)])
rt, rp = P.diff(th), P.diff(ph)
N = rt.cross(rp)
chk("球: r_θ の成分", sp.simplify(rt - sp.Matrix([R*sp.cos(th)*sp.cos(ph), R*sp.cos(th)*sp.sin(ph), -R*sp.sin(th)])) == Z)
chk("球: r_φ の成分", sp.simplify(rp - sp.Matrix([-R*sp.sin(th)*sp.sin(ph), R*sp.sin(th)*sp.cos(ph), 0])) == Z)
# 本文の成分の式のとおり（x: a_y b_z - a_z b_y など）
ax, ay, az = rt; bx, by, bz = rp
manual = sp.Matrix([ay*bz - az*by, az*bx - ax*bz, ax*by - ay*bx])
chk("球: 外積の成分（本文の3行）", sp.simplify(manual - sp.Matrix([R**2*sp.sin(th)**2*sp.cos(ph), R**2*sp.sin(th)**2*sp.sin(ph), R**2*sp.sin(th)*sp.cos(th)])) == Z)
chk("球: r_θ×r_φ = R² sinθ r̂（r̂ = r/R）", sp.simplify(N - R**2*sp.sin(th)*P/R) == Z)
chk("球: r_θ・r_φ = 0（経線と緯線は直角）", sp.simplify(rt.dot(rp)) == 0)
chk("球: 極で r_φ = 0", rp.subs(th, 0) == Z and sp.simplify(rp.subs(th, sp.pi)) == Z)
chk("球: |r_θ| = R、|r_φ| = R|sinθ|", sp.simplify(rt.dot(rt) - R**2) == 0 and sp.simplify(rp.dot(rp) - R**2*sp.sin(th)**2) == 0)
chk("球: 外積が外向き（r との内積 = R³ sinθ）", sp.simplify(N.dot(P) - R**3*sp.sin(th)) == 0)
chk("球: 表面積 4πR²", sp.integrate(R**2*sp.sin(th), (th, 0, sp.pi), (ph, 0, 2*sp.pi)) == 4*sp.pi*R**2)
A = sp.Matrix([0, 0, P[2]])
chk("なぜ: A=(0,0,z) の A·n̂ は極で R、赤道で 0", sp.simplify((A.dot(P/R)).subs(th, 0) - R) == 0 and sp.simplify((A.dot(P/R)).subs(th, sp.pi) - R) == 0 and sp.simplify((A.dot(P/R)).subs(th, sp.pi/2)) == 0)
chk("例題: d/dθ(-cos³θ/3) = sinθ cos²θ", sp.simplify(sp.diff(-sp.cos(th)**3/3, th) - sp.sin(th)*sp.cos(th)**2) == 0)
chk("例題: (0,0,z) の流束 4πR³/3、div = 1", sp.simplify(sp.integrate(A.dot(N), (th, 0, sp.pi), (ph, 0, 2*sp.pi)) - 4*sp.pi*R**3/3) == 0)
chk("極での A·(r_θ×r_φ) = 0", sp.simplify(A.dot(N).subs(th, 0)) == 0)
# 平らな面
F = sp.Matrix([u, v, 0])
chk("式を読む 確かめ: (1,0,0)×(0,1,0) = (0,0,1)", F.diff(u).cross(F.diff(v)) == sp.Matrix([0, 0, 1]))
chk("式を読む 符号: r_v×r_u = -r_u×r_v（球で）", sp.simplify(rp.cross(rt) + N) == Z)
# 円筒
C = sp.Matrix([a*sp.cos(ph), a*sp.sin(ph), z])
cp, cz = C.diff(ph), C.diff(z)
chk("円筒: r_φ, r_z の成分", sp.simplify(cp - sp.Matrix([-a*sp.sin(ph), a*sp.cos(ph), 0])) == Z and cz == sp.Matrix([0, 0, 1]))
ax, ay, az = cp; bx, by, bz = cz
manual = sp.Matrix([ay*bz - az*by, az*bx - ax*bz, ax*by - ay*bx])
chk("円筒: 外積の3行（解答5.2）", sp.simplify(manual - sp.Matrix([a*sp.cos(ph), a*sp.sin(ph), 0])) == Z and sp.simplify(cp.cross(cz) - manual) == Z)
chk("円筒: 大きさ a、外向き", sp.simplify(sp.sqrt(manual.dot(manual)) - a) == 0 and sp.simplify(manual.dot(sp.Matrix([C[0], C[1], 0])) - a**2) == 0)
chk("円筒: 側面積 2πah", sp.integrate(a, (ph, 0, 2*sp.pi), (z, 0, h)) == 2*sp.pi*a*h)
Ac = sp.Matrix([C[0], C[1], 0])
chk("5.2: A·(r_φ×r_z) = a²、流束 2πa²h、div=2 で 2·πa²h", sp.simplify(Ac.dot(manual) - a**2) == 0 and sp.integrate(a**2, (ph, 0, 2*sp.pi), (z, 0, h)) == 2*sp.pi*a**2*h)
# 平面の極座標 5.1
Q = sp.Matrix([s*sp.cos(ph), s*sp.sin(ph), 0])
qs, qp = Q.diff(s), Q.diff(ph)
chk("5.1: r_s, r_φ の成分", qs == sp.Matrix([sp.cos(ph), sp.sin(ph), 0]) and qp == sp.Matrix([-s*sp.sin(ph), s*sp.cos(ph), 0]))
chk("5.1: r_s×r_φ = (0,0,s)、r_φ×r_s = (0,0,-s)", sp.simplify(qs.cross(qp) - sp.Matrix([0, 0, s])) == Z and sp.simplify(qp.cross(qs) - sp.Matrix([0, 0, -s])) == Z)
chk("5.1: n̂ = e_z（s>0）", sp.simplify(qs.cross(qp)/s - sp.Matrix([0, 0, 1])) == Z)
chk("5.1: s=0 で r_φ = 0", qp.subs(s, 0) == Z)
chk("5.1: 円の面積 πa²", sp.integrate(s, (s, 0, a), (ph, 0, 2*sp.pi)) == sp.pi*a**2)
# 5.3
chk("5.3: d/dθ(sin²θ/2) = sinθ cosθ", sp.simplify(sp.diff(sp.sin(th)**2/2, th) - sp.sin(th)*sp.cos(th)) == 0)
chk("5.3: [sin²θ/2]_0^{π/2} = 1/2", (sp.sin(sp.pi/2)**2/2 - sp.sin(0)**2/2) == sp.Rational(1, 2))
chk("5.3: 上半球の流束 πR²A0", sp.simplify(sp.integrate(A0*N[2], (th, 0, sp.pi/2), (ph, 0, 2*sp.pi)) - sp.pi*R**2*A0) == 0)
chk("5.3: 下半球（外向き）は -πR²A0", sp.simplify(sp.integrate(A0*N[2], (th, sp.pi/2, sp.pi), (ph, 0, 2*sp.pi)) + sp.pi*R**2*A0) == 0)
# 解答5.3の確かめたかったことの条件（r̂/r² では上半球 2π、原点を通る円板 0 で一致しない）
chk("条件: r̂/r² の上半球の流束 2π", sp.simplify(sp.integrate((1/R**2)*(P/R).dot(N), (th, 0, sp.pi/2), (ph, 0, 2*sp.pi)) - 2*sp.pi) == 0)
print("すべて OK" if ok else "NG があります")
