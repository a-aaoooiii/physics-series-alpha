#!/usr/bin/env python3
"""第15巻 第4節「ガウスの定理」の検算（審査役1の道具）。本文・図・確認問題・別冊の式と数値を、本文とは独立に SymPy で計算して確かめる。
使い方: python3 -B ja/volumes/v15/checks/check_sec04.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import sympy as sp
x, y, z = sp.symbols("x y z", real=True)
def div(F): return sp.diff(F[0], x) + sp.diff(F[1], y) + sp.diff(F[2], z)
def flux_box(F, xr, yr, zr):
    """[x0,x1]x[y0,y1]x[z0,z1] の表面から出ていく正味の流束（面ごとの重積分）"""
    tot = 0
    rng = {x: xr, y: yr, z: zr}
    for i, q in enumerate((x, y, z)):
        o = [w for w in (x, y, z) if w != q]
        for val, sgn in ((rng[q][1], 1), (rng[q][0], -1)):
            tot += sgn * sp.integrate(sp.sympify(F[i]).subs(q, val), (o[0], *rng[o[0]]), (o[1], *rng[o[1]]))
    return sp.simplify(tot)
def vol_int(f, xr, yr, zr): return sp.integrate(f, (x, *xr), (y, *yr), (z, *zr))
ok = True
def chk(name, cond):
    global ok
    print(("OK  " if cond else "NG  ") + name); ok &= bool(cond)

# 例題（立方体）
F = [x*y, y*z, z*x]
chk("例題: div = x+y+z", sp.expand(div(F) - (x+y+z)) == 0)
chk("例題: ∫x dV = 1/2", vol_int(x, (0,1),(0,1),(0,1)) == sp.Rational(1,2))
chk("例題: 両辺 3/2", flux_box(F,(0,1),(0,1),(0,1)) == sp.Rational(3,2) and vol_int(div(F),(0,1),(0,1),(0,1)) == sp.Rational(3,2))
# 面ごと
chk("例題: x=1 の面 1/2", sp.integrate((x*y).subs(x,1),(y,0,1),(z,0,1)) == sp.Rational(1,2))
# 式を読む：第2節の (cx,0,0)
c, a = sp.symbols("c a", positive=True)
chk("式を読む: (cx,0,0) 立方体 a で両辺 c a^3", flux_box([c*x,0,0],(0,a),(0,a),(0,a)) == c*a**3 and vol_int(div([c*x,0,0]),(0,a),(0,a),(0,a)) == c*a**3)
# 4.1
F = [2*x, -y, 3*z]
chk("4.1(1): div = 4", div(F) == 4)
chk("4.1(2)(3): 立方体[0,2]^3 で 32（両辺）", flux_box(F,(0,2),(0,2),(0,2)) == 32 and vol_int(div(F),(0,2),(0,2),(0,2)) == 32)
# 4.1(3) 面ごと
faces = {"x=2": 4*4, "x=0": 0, "y=2": -2*4, "y=0": 0, "z=2": 6*4, "z=0": 0}
chk("4.1(3): 16-8+24 = 32", sum(faces.values()) == 32)
# 4.1(4) L字形：B1=[0,2]x[0,1]x[0,1], B2=[0,1]x[0,1]x[1,2]
B1 = ((0,2),(0,1),(0,1)); B2 = ((0,1),(0,1),(1,2))
L_gauss = vol_int(div(F),*B1) + vol_int(div(F),*B2)
L_boxes = flux_box(F,*B1) + flux_box(F,*B2)
# 8 枚の面を直接
def face(Fc, fixed, val, r1, r2, sgn):
    q1, q2 = [w for w in (x,y,z) if w != fixed]
    return sgn*sp.integrate(sp.sympify(Fc).subs(fixed,val),(q1,*r1),(q2,*r2))
d = 0
d += face(F[0], x, 0, (0,1), (0,2), -1)          # x=0（y∈[0,1], z∈[0,2]）
d += face(F[0], x, 2, (0,1), (0,1), +1)          # x=2（z∈[0,1]）
d += face(F[0], x, 1, (0,1), (1,2), +1)          # x=1（上の立方体の右の面, z∈[1,2]）
d += face(F[1], y, 0, (0,2), (0,1), -1) + face(F[1], y, 0, (0,1), (1,2), -1)  # y=0（L字形）
d += face(F[1], y, 1, (0,2), (0,1), +1) + face(F[1], y, 1, (0,1), (1,2), +1)  # y=1（L字形）
d += face(F[2], z, 0, (0,2), (0,1), -1)          # z=0
d += face(F[2], z, 1, (1,2), (0,1), +1)          # z=1（x∈[1,2] の段の上）
d += face(F[2], z, 2, (0,1), (0,1), +1)          # z=2
chk(f"4.1(4): L字形 = 4×3 = 12（体積積分 {L_gauss}、箱の和 {L_boxes}、8枚の面 {d}）", L_gauss == 12 and L_boxes == 12 and d == 12)
# 4.2 2つの箱
G = [x**2, 0, 0]
b1 = flux_box(G,(0,1),(0,1),(0,1)); b2 = flux_box(G,(1,2),(0,1),(0,1)); bb = flux_box(G,(0,2),(0,1),(0,1))
chk(f"4.2: 箱1 = 1, 箱2 = 3, 合わせて 4（{b1}, {b2}, {bb}）", (b1, b2, bb) == (1, 3, 4))
shared = sp.integrate(G[0].subs(x,1),(y,0,1),(z,0,1))
chk("4.2: 共有面 x=1 の流束 = 1（箱1 で +1、箱2 で −1）", shared == 1 and b1 + b2 == bb)
chk("4.2: 発散 2x の体積積分 1, 3", vol_int(div(G),(0,1),(0,1),(0,1)) == 1 and vol_int(div(G),(1,2),(0,1),(0,1)) == 3)
# 4.3
chk("4.3(1): div = 2x", div(G) == 2*x)
chk("4.3(2): [-1,1]^3 両辺 0", flux_box(G,(-1,1),(-1,1),(-1,1)) == 0 and vol_int(div(G),(-1,1),(-1,1),(-1,1)) == 0)
chk("4.3(2): x=1 の面 4、x=-1 の面 -4", sp.integrate(G[0].subs(x,1),(y,-1,1),(z,-1,1)) == 4 and -sp.integrate(G[0].subs(x,-1),(y,-1,1),(z,-1,1)) == -4)
chk("4.3(3): x=0 の面の流束 0", sp.integrate(G[0].subs(x,0),(y,-1,1),(z,-1,1)) == 0)
chk("4.3(3): 右半分 +4、左半分 -4（発散の体積積分）", vol_int(2*x,(0,1),(-1,1),(-1,1)) == 4 and vol_int(2*x,(-1,0),(-1,1),(-1,1)) == -4)
chk("4.3(3): 右半分の箱の流束 4、左半分の箱の流束 -4", flux_box(G,(0,1),(-1,1),(-1,1)) == 4 and flux_box(G,(-1,0),(-1,1),(-1,1)) == -4)
print("すべて OK" if ok else "NG あり")
