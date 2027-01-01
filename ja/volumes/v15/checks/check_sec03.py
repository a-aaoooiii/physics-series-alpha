#!/usr/bin/env python3
"""第15巻 第3節「発散」の検算（審査役1の道具）。本文・図・確認問題・別冊の式と数値を、本文とは独立に SymPy で計算して確かめる。
使い方: python3 -B ja/volumes/v15/checks/check_sec03.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import sympy as sp
x,y,z = sp.symbols('x y z', real=True)
X,Y,Z = sp.symbols('X Y Z', real=True)      # center P
dx,dy,dz,L = sp.symbols('Delta_x Delta_y Delta_z L', positive=True)
a,b,c,E0 = sp.symbols('a b c E_0', positive=True)
def div(F): return sp.diff(F[0],x)+sp.diff(F[1],y)+sp.diff(F[2],z)
def box_flux(F, X, Y, Z, dx, dy, dz):
    tot = 0
    for i,q in enumerate((x,y,z)):
        hw = {x:dx/2, y:dy/2, z:dz/2}
        cen = {x:X, y:Y, z:Z}
        others = [w for w in (x,y,z) if w != q]
        for sgn in (1,-1):
            f = sp.sympify(F[i]).subs(q, cen[q]+sgn*hw[q])
            tot += sgn*sp.integrate(f, (others[0], cen[others[0]]-hw[others[0]], cen[others[0]]+hw[others[0]]),
                                       (others[1], cen[others[1]]-hw[others[1]], cen[others[1]]+hw[others[1]]))
    return sp.expand(tot)
ok=True
def chk(name, cond):
    global ok
    r = bool(cond); ok &= r
    print(("OK " if r else "NG ")+name)

# general cubic polynomial field
import itertools
coef = {}
def poly(tag):
    terms = 0
    for i,j,k in itertools.product(range(4),repeat=3):
        if i+j+k<=3:
            s = sp.Symbol(f'{tag}_{i}{j}{k}')
            terms += s*x**i*y**j*z**k
    return terms
F = [poly('p'), poly('q'), poly('r')]
Phi = box_flux(F, X,Y,Z, dx,dy,dz)
dV = dx*dy*dz
divP = div(F).subs({x:X,y:Y,z:Z})
err = sp.expand(Phi/dV - divP)
# err should be a polynomial of degree 2 in (dx,dy,dz) (no constant/linear terms)
P = sp.Poly(err, dx,dy,dz)
degs = [sum(m) for m in P.monoms()]
chk("一般の3次の場: Φ/ΔV − div E(P) は Δ の2次だけ（Δ→0 で 0）", min(degs)==2 and max(degs)==2)
# single-face flux error vs center-value*area (right x face)
Ex = F[0]
face = sp.integrate(Ex.subs(x, X+dx/2), (y, Y-dy/2, Y+dy/2), (z, Z-dz/2, Z+dz/2))
cent = Ex.subs({x:X+dx/2, y:Y, z:Z})*dy*dz
fe = sp.expand(face-cent)
Pf = sp.Poly(fe, dx,dy,dz)
print("  1枚の面の流束の誤差の次数:", sorted(set(sum(m) for m in Pf.monoms())))
chk("1枚の面の誤差は Δ の4次以上（3辺 L で L^4）", min(sum(m) for m in Pf.monoms())>=4)
# face-average minus center value: degree >=2 in (dy,dz)
avg_err = sp.expand(fe/(dy*dz))
chk("面の平均 − 真ん中の値 は Δy,Δz の2次以上", min(sum(m) for m in sp.Poly(avg_err,dx,dy,dz).monoms())>=2)
# step 4 error: [E(x+dx/2)-E(x-dx/2)] - dEx/dx * dx on the center line
s4 = sp.expand(Ex.subs({x:X+dx/2,y:Y,z:Z}) - Ex.subs({x:X-dx/2,y:Y,z:Z}) - sp.diff(Ex,x).subs({x:X,y:Y,z:Z})*dx)
print("  ステップ4の差の誤差の次数:", sorted(set(sp.Poly(s4,dx).monoms())))
chk("ステップ4: 差の誤差は Δx の3次（2次以下はない＝多くても (Δx)^2 くらい、は正しい上限）", min(m[0] for m in sp.Poly(s4,dx).monoms())>=3)
# each individual step4 approx error is order (dx/2)^2
s4p = sp.expand(Ex.subs({x:X+dx/2,y:Y,z:Z}) - Ex.subs({x:X,y:Y,z:Z}) - sp.diff(Ex,x).subs({x:X,y:Y,z:Z})*dx/2)
chk("ステップ4: 片方の近似の誤差は Δx の2次から", min(m[0] for m in sp.Poly(s4p,dx).monoms())==2)
# counterexample (0,y^3,0) at origin, only dx->0
F2=[0,y**3,0]
Phi2 = box_flux(F2,0,0,0,dx,dy,dz)
chk("反例: (0,y^3,0) で Φ/ΔV = (Δy)^2/4", sp.simplify(Phi2/dV - dy**2/4)==0)
# 1st order approx error for x^2: exactly h^2
h=sp.symbols('h')
chk("x^2 の1次の近似で捨てた分 = h^2", sp.expand((x+h)**2 - (x**2+2*x*h)) == h**2)
# 3.1
chk("3.1(1) div a(x,y,z)=3a", div([a*x,a*y,a*z])==3*a)
chk("3.1(2) div a(-y,x,0)=0", div([-a*y,a*x,0])==0)
# 3.1(2) box: flux through x faces cancel exactly for any box
Phi31 = box_flux([-a*y,a*x,0],X,Y,Z,dx,dy,dz)
chk("3.1(2) どの箱でも正味の流束 0", sp.simplify(Phi31)==0)
# 3.2
F3=[b*x**2,0,0]
chk("3.2(1) div = 2bx", div(F3)==2*b*x)
Phi32 = box_flux(F3,1,Y,Z,dx,dy,dz)
chk("3.2(2) Φ = 2bΔV (厳密)", sp.simplify(Phi32-2*b*dV)==0)
Exr = b*(1+dx/2)**2; Exl = b*(1-dx/2)**2
chk("3.2(2) 右: b + bΔx + b(Δx)^2/4", sp.expand(Exr-(b+b*dx+b*dx**2/4))==0)
chk("3.2(2) 左: b − bΔx + b(Δx)^2/4", sp.expand(Exl-(b-b*dx+b*dx**2/4))==0)
chk("3.2(2) 1次の近似: E(1±Δx/2) ≈ b ± 2b·Δx/2", sp.expand((b + 2*b*dx/2) - (b+b*dx))==0)
chk("3.2(3) Φ/ΔV = 2b = div(1)", sp.simplify(Phi32/dV - div(F3).subs(x,1))==0)
# readeq: (cx,0,0) div=c ; sec02 cube net flux / a^3 = c
aa=sp.symbols('aa',positive=True)
chk("確かめ: div (cx,0,0) = c", div([c*x,0,0])==c)
chk("確かめ: 第2節の立方体 [0,a]^3 で Φ/V = c", sp.simplify(box_flux([c*x,0,0],aa/2,aa/2,aa/2,aa,aa,aa)/aa**3 - c)==0)
chk("確かめ: 一様な場 div = 0", div([E0,0,0])==0)
# fig 3.2 (b) a(x,y,0): div 2a
chk("図3.2(b) div a(x,y,0) = 2a", div([a*x,a*y,0])==2*a)
print("ALL OK" if ok else "SOME NG")
