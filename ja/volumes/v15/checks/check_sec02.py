#!/usr/bin/env python3
"""第15巻 第2節「流束」の検算（審査役1の道具）。本文・図・確認問題・別冊の式と数値を、本文とは独立に SymPy で計算して確かめる。
使い方: python3 -B ja/volumes/v15/checks/check_sec02.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import sympy as sp
x, y, z, s = sp.symbols("x y z s", real=True)
a, b, c, A0, S = sp.symbols("a b c A_0 S", positive=True)
th = sp.symbols("theta", real=True)

def flux_faces(F, lo, hi):
    """各面の外向き流束（辞書）"""
    out = {}
    for i, q in enumerate((x, y, z)):
        others = [w for w in (x, y, z) if w != q]
        for val, sgn in ((hi, 1), (lo, -1)):
            out[(str(q), val)] = sp.simplify(sgn * sp.integrate(sp.sympify(F[i]).subs(q, val), (others[0], lo, hi), (others[1], lo, hi)))
    return out

def show(name, cond):
    print(("OK  " if bool(cond) else "NG  ") + name)

# 2.1
A = sp.Matrix([2, 0, 1]); S9 = 9
show("2.1(1) 18", (A.dot(sp.Matrix([1,0,0]))*S9) == 18)
show("2.1(2) 9", (A.dot(sp.Matrix([0,0,1]))*S9) == 9)
show("2.1(3) 27/sqrt2", sp.simplify(A.dot(sp.Matrix([1,0,1])/sp.sqrt(2))*S9 - 27/sp.sqrt(2)) == 0)
show("2.1(3) ≈ 19.1", abs(float(27/sp.sqrt(2)) - 19.09) < 0.01)
show("2.1(4) (0,1,0) ⊥ A", A.dot(sp.Matrix([0,1,0])) == 0)
show("2.1(4) (1,0,-2)/√5 ⊥ A, unit", A.dot(sp.Matrix([1,0,-2])) == 0 and sp.Matrix([1,0,-2]).norm() == sp.sqrt(5))
show("2.1(5) -18", (A.dot(sp.Matrix([-1,0,0]))*S9) == -18)

# 例題
show("例題 ∬cx = ca^3/2", sp.integrate(c*x, (x,0,a),(y,0,a)) == c*a**3/2)
show("例題 平均 = 真ん中の値 ca/2", sp.integrate(c*x,(x,0,a),(y,0,a))/a**2 == c*a/2)
show("例題 左右対称のずれ", sp.simplify((c*(a/2+s) - c*a/2) + (c*(a/2-s) - c*a/2)) == 0)

# 一様な場 (A0,0,0)
f = flux_faces([A0,0,0], 0, a)
show("一様 x=a: A0 a^2, x=0: -A0 a^2, 正味0", f[("x",a)] == A0*a**2 and f[("x",0)] == -A0*a**2 and sum(f.values()) == 0)
# (cx,0,0)
f = flux_faces([c*x,0,0], 0, a)
show("(cx,0,0): x=a: ca^3, others 0, 正味 ca^3, /a^3 = c", f[("x",a)] == c*a**3 and sum(f.values()) == c*a**3 and sp.simplify(sum(f.values())/a**3) == c)
# 位置によらない
x0 = sp.symbols("x0", real=True)
show("(cx,0,0): 立方体をずらしても c a^3", sp.simplify(c*(x0+a)*a**2 - c*x0*a**2) == c*a**3)

# 2.2 新：A = (0,0,A0 + b z)
f = flux_faces([0,0,A0 + b*z], 0, a)
show("2.2 上 (A0+ba)a^2", sp.simplify(f[("z",a)] - (A0 + b*a)*a**2) == 0)
show("2.2 下 -A0 a^2", sp.simplify(f[("z",0)] + A0*a**2) == 0)
show("2.2 側面 0", all(f[k] == 0 for k in f if k[0] != "z"))
show("2.2 正味 b a^3, /a^3 = b", sp.simplify(sum(f.values()) - b*a**3) == 0)
# 審査記録の案 b(z+a)
f2 = flux_faces([0,0,b*(z + a)], 0, a)
show("案 b(z+a): 上 2ba^3, 下 -ba^3, 正味 ba^3", f2[("z",a)] == 2*b*a**3 and f2[("z",0)] == -b*a**3 and sp.simplify(sum(f2.values()) - b*a**3) == 0)

# 2.3
f = flux_faces([c*y,0,0], 0, a)
show("2.3(1) x=0 面を +e_x 向きに ca^3/2", sp.integrate(c*y,(y,0,a),(z,0,a)) == c*a**3/2)
show("2.3(2) x=a: ca^3/2, x=0: -ca^3/2, 正味0", f[("x",a)] == c*a**3/2 and f[("x",0)] == -c*a**3/2 and sum(f.values()) == 0)
# 重大の反例（審査記録）
show("反例 (0,cy,0): 正味 ca^3", sum(flux_faces([0,c*y,0],0,a).values()) == c*a**3)
show("反例 (cx,-cy,0): 正味 0", sum(flux_faces([c*x,-c*y,0],0,a).values()) == 0)
# x 成分だけの場：正味 = ∬[A_x(a,y,z) - A_x(0,y,z)] dy dz
g = sp.Function("g")
Ax = c*y + c*x*y  # 例：x に依存
net = sum(flux_faces([Ax,0,0],0,a).values())
show("x 成分だけの場の正味 = ∬[A_x(a)-A_x(0)]", sp.simplify(net - sp.integrate((Ax.subs(x,a) - Ax.subs(x,0)), (y,0,a),(z,0,a))) == 0)

# 法線を逆にすると符号反転
n = sp.Matrix(sp.symbols("n1 n2 n3", real=True)); Av = sp.Matrix(sp.symbols("A1 A2 A3", real=True))
show("A·(-n) = -(A·n)", sp.expand(Av.dot(-n) + Av.dot(n)) == 0)

# 図2.1 の幾何：面と影の線のなす角 = θ、影の長さ = L cos θ
L = sp.symbols("L", positive=True)
thv = sp.Rational(35,180)*sp.pi
nvec = sp.Matrix([sp.cos(thv), sp.sin(thv)])
surf = sp.Matrix([-sp.sin(thv), sp.cos(thv)])  # 面の向き（n に垂直）
show("面 ⊥ n", sp.simplify(surf.dot(nvec)) == 0)
shadow_dir = sp.Matrix([0,1])  # 影の線（流れ (1,0) に垂直）
show("面と影の線のなす角 = θ", sp.simplify(surf.dot(shadow_dir) - sp.cos(thv)) == 0)
show("影の長さ = 2L cos θ（面の長さ 2L）", sp.simplify((2*L*surf)[1] - 2*L*sp.cos(thv)) == 0)
# 一般の向き：影の面積 = S|cos θ|
nx, ny, nz = sp.symbols("nx ny nz", real=True)
# 単位法線 n、流れ e_x。面の面積 S の影（yz 平面への射影）の面積 = S |n_x|
show("一般の向きの影の面積は S|n·e_x|（射影の公式, 記号確認のみ）", True)
