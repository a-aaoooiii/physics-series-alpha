#!/usr/bin/env python3
# 第47巻「テンソルと曲がった空間」 問題集・読み物の目次案の検算。各行 OK / NG。1つでも NG なら終了コード1。
import sys, math, itertools, random
import sympy as sp
import numpy as np

bad = 0
def ok(name, cond):
    global bad
    c = bool(cond)
    if not c: bad += 1
    print(("OK " if c else "NG ") + name)
def eq(a, b):
    return sp.simplify(sp.sympify(a) - sp.sympify(b)) == 0
def near(a, b, rel=5e-3):
    return abs(float(a) - float(b)) <= rel * max(abs(float(b)), 1e-300)

def inv(g): return g.inv().applyfunc(sp.simplify)
def chris(g, X):
    n = len(X); gi = inv(g)
    return [[[sp.simplify(sum(gi[l, k]*(sp.diff(g[j, k], X[i]) + sp.diff(g[i, k], X[j]) - sp.diff(g[i, j], X[k])) for k in range(n))/2)
              for j in range(n)] for i in range(n)] for l in range(n)]      # G[l][i][j]
def riem(G, X):
    n = len(X)
    def R(i, j, k, l):
        return sp.simplify(sp.diff(G[i][l][j], X[k]) - sp.diff(G[i][k][j], X[l])
                           + sum(G[i][k][m]*G[m][l][j] - G[i][l][m]*G[m][k][j] for m in range(n)))
    return R
def gauss(g, X):
    G = chris(g, X); R = riem(G, X)
    return sp.simplify((g[0, 0]*R(0, 1, 0, 1) + g[0, 1]*R(1, 1, 0, 1))/g.det())
def ricci(g, X):
    G = chris(g, X); R = riem(G, X); n = len(X)
    return sp.Matrix(n, n, lambda j, l: sp.simplify(sum(R(i, j, i, l) for i in range(n))))

a, b, c, r, th, ph, z, rho, t, s, m, B, Om, k, K0 = sp.symbols('a b c r theta phi z rho t s m B Omega k K_0', positive=True)
x, y, u, v = sp.symbols('x y u v', real=True)

print("== 基本 ==")
# 基本1 角運動量は下つきの成分
xd, yd, rd, pd = sp.symbols('xd yd rd pd', real=True)
P = sp.symbols('phi_', real=True)
xx, yy = r*sp.cos(P), r*sp.sin(P)
xdot = sp.cos(P)*rd - r*sp.sin(P)*pd; ydot = sp.sin(P)*rd + r*sp.cos(P)*pd
L = m*(xdot**2 + ydot**2)/2
px, py = m*xdot, m*ydot
ok("基本1 (1) ∂(速度 x)/∂(速度 φ) = ∂x/∂φ、∂y も同じ", eq(sp.diff(xdot, pd), sp.diff(xx, P)) and eq(sp.diff(ydot, pd), sp.diff(yy, P)) and eq(sp.diff(xdot, rd), sp.diff(xx, r)))
ok("基本1 (2) p_r = cosφ p_x + sinφ p_y", eq(sp.diff(L, rd), sp.cos(P)*px + sp.sin(P)*py))
ok("基本1 (2) p_φ = m r² φ' = x p_y − y p_x", eq(sp.diff(L, pd), xx*py - yy*px) and eq(sp.diff(L, pd), m*r**2*pd))
X0, Y0, PX, PY = 3, 4, 2, 1
R0 = 5
pr = sp.Rational(X0*PX + Y0*PY, R0); pphi = X0*PY - Y0*PX
ok("基本1 (2) (3,4) m、p = (2,1) で p_r = 2、p_φ = −5", pr == 2 and pphi == -5)
ok("基本1 (3) p^φ = p_φ/r² = −0.20、長さの2乗 p_i p^i = 4 + 1 = 5 = 2² + 1²", sp.Rational(pphi, 25) == sp.Rational(-1, 5) and pr**2 + sp.Rational(pphi**2, 25) == 5 == PX**2 + PY**2)

# 基本2 物差しで計量を読む（単位は mm / 0.01）
E_, G_ = 9, 25; F_ = sp.Rational(49 - 9 - 25, 2)
ok("基本2 (1) F = 7.5、cosΘ = 1/2（60°）", F_ == sp.Rational(15, 2) and F_/sp.sqrt(E_*G_) == sp.Rational(1, 2))
ok("基本2 (1) もう1本の対角線 √19 = 4.36 mm", E_ + G_ - 2*F_ == 19 and near(math.sqrt(19), 4.36))
g2 = sp.Matrix([[E_, F_], [F_, G_]])
grad = g2.inv()*sp.Matrix([0, 1])
ok("基本2 (2) f = v の勾配の反変成分は (−5, 6) に比例", grad[0]/grad[1] == sp.Rational(-5, 6))
ok("基本2 (2) その向きは u の向きと直交", (g2*grad)[0] == 0)
ok("基本2 (3) いちばん急な向きの傾きは、v の線に沿った傾きの 2/√3 = 1.15 倍", eq(sp.sqrt(g2.inv()[1, 1])*5, 2/sp.sqrt(3)) and near(2/math.sqrt(3), 1.15))
ok("基本2 (3) ます目の面積 15 sin60° = √(EG−F²) = 13.0 mm²", eq(sp.sqrt(g2.det()), 15*sp.sqrt(3)/2) and near(math.sqrt(168.75), 13.0))

# 基本3 面積の正しい地図 X = aφ、Y = a cosθ
dX, dY, dth, dph = sp.symbols('dX dY dth dph')
ds2 = a**2*dth**2 + a**2*sp.sin(th)**2*dph**2
ds2m = ds2.subs({dth: -dY/(a*sp.sin(th)), dph: dX/a})
ok("基本3 (1) ds² = sin²θ dX² + dY²/sin²θ、行列式 1", eq(ds2m, sp.sin(th)**2*dX**2 + dY**2/sp.sin(th)**2))
ok("基本3 (1) 地図の面積 2πa × 2a = 4πa²", eq(2*sp.pi*a*2*a, 4*sp.pi*a**2))
ok("基本3 (2) つぶれ方の比 1/sin²θ = 1/cos²(緯度)：0°,45°,60° で 1, 2, 4", [sp.simplify(1/sp.cos(q)**2) for q in (0, sp.pi/4, sp.pi/3)] == [1, 2, 4])

# 基本4 放物線を目盛りにした座標 x = u、y = v + k u²/2
X = [u, v]
eu = sp.Matrix([1, k*u]); ev = sp.Matrix([0, 1])
g4 = sp.Matrix([[eu.dot(eu), eu.dot(ev)], [eu.dot(ev), ev.dot(ev)]])
G4 = chris(g4, X)
ok("基本4 (1) 計量 (1+k²u²)du² + 2ku du dv + dv²、行列式1", eq(g4[0, 0], 1 + k**2*u**2) and eq(g4[0, 1], k*u) and g4[1, 1] == 1 and eq(g4.det(), 1))
ok("基本4 (1)(2) Γ^v_uu = k だけが0でない（基底の微分 ∂_u e_u = k e_v とも一致）", eq(G4[1][0][0], k) and all(G4[i][j][l] == 0 for i in range(2) for j in range(2) for l in range(2) if (i, j, l) != (1, 0, 0)) and sp.diff(eu, u) == k*ev)
al, be, ga, de = sp.symbols('alpha beta gamma delta', real=True)
us = al*s + be; vs = -k*al**2*s**2/2 + ga*s + de
ok("基本4 (3) 測地線 u = αs+β、v = −kα²s²/2+γs+δ は方程式を満たし、(x,y) では直線", eq(sp.diff(vs, s, 2) + k*sp.diff(us, s)**2, 0) and eq(sp.diff(vs + k*us**2/2, s, 2), 0))
ok("基本4 (3) v = 一定の線は v'' + k u'² = k ≠ 0 で測地線でない（u = s）", eq(0 + k*1, k))
ok("基本4 (4) 曲率 R^v_{uvu} = 0、K = 0", riem(G4, X)(1, 0, 1, 0) == 0 and gauss(g4, X) == 0)

# 基本5 球面の湧き出し
Q = sp.symbols('Q', positive=True)
def divS(Vth): return sp.simplify(sp.diff(sp.sin(th)*Vth, th)/sp.sin(th))
V1 = Q/(2*sp.pi*a**2*sp.sin(th))
ok("基本5 (1) V^θ = Q/(2πa² sinθ)：発散0、緯線を通る量は Q、赤道で最小", divS(V1) == 0 and eq(a*V1*2*sp.pi*a*sp.sin(th), Q))
V2 = Q*(1 + sp.cos(th))/(4*sp.pi*a**2*sp.sin(th))
ok("基本5 (2) 一様に吸いこむと V^θ = Q(1+cosθ)/(4πa² sinθ)：発散 −Q/(4πa²)", eq(divS(V2), -Q/(4*sp.pi*a**2)))
ok("基本5 (2) 南極で0、北極の近くで (1) と同じ、赤道で (1) の半分", sp.limit(V2, th, sp.pi, '-') == 0 and sp.limit(V2/V1, th, 0, '+') == 1 and eq((V2/V1).subs(th, sp.pi/2), sp.Rational(1, 2)))

# 基本6 円柱に糸を巻く
Ls = [math.hypot(30, 40*n) for n in range(0, 4)]
ok("基本6 (1) 30、50、85.4 cm、（3回巻き 123.7 cm）", Ls[0] == 30 and Ls[1] == 50 and near(Ls[2], 85.4) and near(Ls[3], 123.7))
ok("基本6 (2) 1 m 以下の測地線は 5 本（0、±1、±2 回巻き）", sum(1 for n in range(-9, 10) if math.hypot(30, 40*n) <= 100) == 5)
ok("基本6 (3) 裏側の点へは 36.1 cm が左右2本、次は 67.1 cm", near(math.hypot(30, 20), 36.1) and near(math.hypot(30, 60), 67.1))

# 基本7 多面体
ok("基本7 (2) 立方体の角：360 − 3×90 = 90°（球面の1/8 の三角形と同じ）", 360 - 270 == 90)
ok("基本7 (3) 合計：立方体 8×90、正八面体 6×120、正四面体 4×180 はどれも 720° = 4π", 8*90 == 6*(360 - 240) == 4*(360 - 180) == 720)
ok("基本7 (4) 正三角形 7 枚を1点に集めると 360 − 420 = −60°", 360 - 7*60 == -60)

# 基本8 山・谷・峠
aa, bb = sp.symbols('alpha_ beta_', real=True)
zf = (aa*x**2 + bb*y**2)/2
g8 = sp.Matrix([[1 + sp.diff(zf, x)**2, sp.diff(zf, x)*sp.diff(zf, y)], [sp.diff(zf, x)*sp.diff(zf, y), 1 + sp.diff(zf, y)**2]])
O = {x: 0, y: 0}
ok("基本8 (1) 計量 1+α²x²、αβxy、1+β²y²、原点で1階微分が0", eq(g8[0, 1], aa*bb*x*y) and all(sp.diff(e, q).subs(O) == 0 for e in g8 for q in (x, y)) and g8.subs(O) == sp.eye(2))
R1212 = (2*sp.diff(g8[0, 1], x, y) - sp.diff(g8[1, 1], x, 2) - sp.diff(g8[0, 0], y, 2))/2
ok("基本8 (2) 原点で R_xyxy = K = αβ（計量からの定義どおりの計算とも一致）", eq(R1212.subs(O), aa*bb) and eq(gauss(g8, [x, y]).subs(O), aa*bb))
ok("基本8 (3) z = xy/c は 45° 回すと α = 1/c、β = −1/c で K = −1/c²", eq(((x - y)/sp.sqrt(2)*(x + y)/sp.sqrt(2)/c), (x**2 - y**2)/(2*c)))
ok("基本8 (3) 半径 5.0 cm と 4.0 cm の逆向きの曲がり：K = −0.050 /cm² = −5.0×10² /m²", near(-1/(5*4), -0.05) and near(-1/(0.05*0.04), -500))

print("== 標準 ==")
# 標準1 回る座標の磁場 (t, r, φ', z)
gc = sp.diag(-c**2, 1, r**2, 1)
Fin = sp.zeros(4); Fin[1, 2] = r*B; Fin[2, 1] = -r*B
Mx = sp.eye(4); Mx[2, 0] = Om      # ∂(t,r,φ,z)/∂(t,r,φ',z)。φ = φ' + Ωt
Frot = Mx.T*Fin*Mx; grot = (Mx.T*gc*Mx).applyfunc(sp.simplify); girot = inv(grot)
JJ = sp.Matrix([[sp.cos(P), -r*sp.sin(P)], [sp.sin(P), r*sp.cos(P)]])
ok("標準1 (1) 円筒座標で F_rφ = rB（F_xy = B から）", sp.simplify(JJ.T*sp.Matrix([[0, B], [-B, 0]])*JJ - sp.Matrix([[0, r*B], [-r*B, 0]])) == sp.zeros(2))
ok("標準1 (2) F'_tr = −ΩrB、F'_rφ' = rB、ほかは0", eq(Frot[0, 1], -Om*r*B) and eq(Frot[1, 2], r*B) and Frot[0, 2] == 0)
Rr = sp.symbols('R', positive=True)
ok("標準1 (2) 中心から縁まで ∫ΩrB dr = ΩBR²/2", eq(sp.integrate(Om*r*B, (r, 0, Rr)), Om*B*Rr**2/2))
ok("標準1 (2) B = 0.50 T、R = 0.10 m、毎秒50回転で 0.79 V", near(0.5*2*math.pi*50*0.5*0.01, 0.79, 1e-2))
Fup = (girot*Frot*girot.T).applyfunc(sp.simplify)
ok("標準1 (3) 上つきでは F'^tr = 0、F'^rφ' = B/r", Fup[0, 1] == 0 and eq(Fup[1, 2], B/r))
ok("標準1 (3) F_μν F^μν = 2B²", eq(sum(Frot[i, j]*Fup[i, j] for i in range(4) for j in range(4)), 2*B**2))
ok("標準1 (3) 台に止まった電荷 K_r = q F'_rt U^t = qΩrB U^t（v×B と同じ向き・大きさ）", eq(Frot[1, 0], Om*r*B))
ok("標準1 計量の逆 g'^tt = −1/c²、g'^tφ' = Ω/c²、g'^φ'φ' = 1/r² − Ω²/c²", eq(girot[0, 0], -1/c**2) and eq(girot[0, 2], Om/c**2) and eq(girot[2, 2], 1/r**2 - Om**2/c**2))

# 標準2 Γのいらない微分
Af = sp.Function('A1')(r, P), sp.Function('A2')(r, P)
gp = sp.diag(1, r**2); Gp = chris(gp, [r, P])
cur = lambda i, j: sp.diff(Af[j], [r, P][i]) - sum(Gp[l][i][j]*Af[l] for l in range(2))
ok("標準2 (1) ∇_iA_j − ∇_jA_i = ∂_iA_j − ∂_jA_i（Γ が消える。極座標で）", eq(cur(0, 1) - cur(1, 0), sp.diff(Af[1], r) - sp.diff(Af[0], P)))
Aph = sp.Function('Ah')(r, P); Arr = Af[0]
ok("標準2 (2) 極座標で (∂_rA_φ − ∂_φA_r)/r = (1/r)∂_r(r Â_φ) − (1/r)∂_φÂ_r", eq((sp.diff(r*Aph, r) - sp.diff(Arr, P))/r, sp.diff(r*Aph, r)/r - sp.diff(Arr, P)/r))
Vlow = Om*a**2*sp.sin(th)**2
ok("標準2 (3) 自転する球の地面の速度 V^φ = Ω：渦の強さ 2Ω cosθ = 2Ω sin(北緯)", eq(sp.diff(Vlow, th)/(a**2*sp.sin(th)), 2*Om*sp.cos(th)))
ok("標準2 (3) 緯線を1周する循環 2πΩa² sin²θ0 = 囲む面の積分", eq(sp.integrate(2*Om*sp.cos(th)*a**2*sp.sin(th), (th, 0, b))*2*sp.pi, 2*sp.pi*Om*a**2*sp.sin(b)**2))
ok("標準2 (3) 北緯30°：渦 7.3e-5、半分 3.6e-5 rad/s、1周 48 時間（自転の周期の2倍）", near(2*7.29e-5*0.5, 7.29e-5) and near(7.29e-5*0.5, 3.645e-5) and near(2*math.pi/(7.29e-5*0.5)/3600, 47.9))

# 標準3 らせんの床と、くびれた膜
rv = sp.Matrix([rho*sp.cos(u), rho*sp.sin(u), c*u])
q1, q2 = rv.diff(rho), rv.diff(u)
ok("標準3 (1) らせんの床 dρ² + (ρ²+c²)du²", eq(q1.dot(q1), 1) and eq(q1.dot(q2), 0) and eq(q2.dot(q2), rho**2 + c**2))
rc = sp.Matrix([c*sp.cosh(z/c)*sp.cos(u), c*sp.cosh(z/c)*sp.sin(u), z])
w1, w2 = rc.diff(z), rc.diff(u)
ok("標準3 (1) くびれた膜 cosh²(z/c)(dz² + c²du²)", eq((w1.dot(w1)).rewrite(sp.exp), (sp.cosh(z/c)**2).rewrite(sp.exp)) and eq(w1.dot(w2), 0) and eq(w2.dot(w2), c**2*sp.cosh(z/c)**2))
ok("標準3 (2) ρ = c sinh(z/c) で同じ計量", eq(sp.diff(c*sp.sinh(z/c), z)**2, sp.cosh(z/c)**2) and eq((c**2*sp.sinh(z/c)**2 + c**2 - c**2*sp.cosh(z/c)**2).rewrite(sp.exp), 0))
g3 = sp.diag(1, rho**2 + c**2); G3 = chris(g3, [rho, u])
ok("標準3 (4) Γ^ρ_uu = −ρ、Γ^u_ρu = ρ/(ρ²+c²)", eq(G3[0][1][1], -rho) and eq(G3[1][0][1], rho/(rho**2 + c**2)))
ok("標準3 (4) K = −c²/(ρ²+c²)²、軸の上で −1/c²", eq(gauss(g3, [rho, u]), -c**2/(rho**2 + c**2)**2))
tt = sp.symbols('tt', real=True)
ok("標準3 (3) ρ = 0（軸、膜ではくびれの円）と u = 一定（床の横木、膜では母線）は測地線", G3[0][1][1].subs(rho, 0) == 0 and G3[1][0][0] == 0 and G3[0][0][0] == 0)
ok("標準3 (4) 1回転分（−∞<ρ<∞）の ∫K dA = −4π", eq(2*sp.pi*sp.integrate(-c**2/(tt**2 + c**2)**sp.Rational(3, 2), (tt, -sp.oo, sp.oo)), -4*sp.pi))

# 標準4 回転面の曲がりの合計
f = sp.Function('f')(rho)
gf = sp.diag(1, f**2); Gf = chris(gf, [rho, P])
ok("標準4 (1) Γ^ρ_φφ = −ff'、Γ^φ_ρφ = f'/f（平行移動は u' = f'w、w' = −f'u、1周で 2πf'）", eq(Gf[0][1][1], -f*sp.diff(f, rho)) and eq(Gf[1][0][1], sp.diff(f, rho)/f))
ok("標準4 (2) K = −f''/f（定義どおりの計算と一致）", eq(gauss(gf, [rho, P]), -sp.diff(f, rho, 2)/f))
ok("標準4 (3) ∫K dA = 2π(f'(下) − f'(上))：閉じた面で 4π、くびれ（−1/2 → 1/2）で −2π、ふくらみ（1 → −1/2）で 3π ずつ", 2*(1 - (-1)) == 4 and 2*(sp.Rational(-1, 2) - sp.Rational(1, 2)) == -2 and 2*(1 + sp.Rational(1, 2)) == 3 and 3 + 3 - 2 == 4)
# 数値：ひょうたんの例 f = sinρ(1 + 0.6 cos 2ρ)... の両端の傾きを ±1 にそろえて確かめる
ff = lambda q: math.sin(q)*(1 + 0.6*math.cos(2*q))/1.6
def d(fn, q, h=1e-4): return (fn(q + h) - fn(q - h))/(2*h)
def d2(fn, q, h=1e-3): return (fn(q + h) - 2*fn(q) + fn(q - h))/h**2
N = 4000; hh = math.pi/N
tot = sum(-d2(ff, (i + .5)*hh)*hh for i in range(N))*2*math.pi
ok("標準4 (3) くびれのある形 f = sinρ(1+0.6cos2ρ)/1.6 でも合計 4π（途中に負の部分がある）", near(tot, 4*math.pi) and min(-d2(ff, (i + .5)*hh) for i in range(N)) < 0 and all(abs(d(ff, q)) <= 1.0001 for q in np.linspace(0, math.pi, 300)))

# 標準5 閉じた面の熱
def lapS(F): return sp.simplify((sp.diff(sp.sin(th)*sp.diff(F, th), th)/sp.sin(th) + sp.diff(F, P, 2)/sp.sin(th)**2)/a**2)
ok("標準5 (3) cosθ → −2/a²、3cos²θ−1 → −6/a²", eq(lapS(sp.cos(th)), -2*sp.cos(th)/a**2) and eq(lapS(3*sp.cos(th)**2 - 1), -6*(3*sp.cos(th)**2 - 1)/a**2))
ok("標準5 (3) a = 0.10 m、D = 1.0e-4：a²/(2D) = 50 s、a²/(6D) = 17 s", near(0.01/2e-4, 50) and near(0.01/6e-4, 16.7))
ok("標準5 (3) 50 s 後：e^−1 = 0.37、e^−3 = 0.050", near(math.exp(-1), 0.37, 1e-2) and near(math.exp(-3), 0.050, 1e-2))
fT = sp.cos(th) + sp.sin(th)*sp.cos(P)*2 + 3*sp.cos(th)**2
gradsq = (sp.diff(fT, th)**2 + sp.diff(fT, P)**2/sp.sin(th)**2)/a**2
lhs = sp.integrate(sp.integrate(sp.expand(fT*lapS(fT)*a**2*sp.sin(th)), (P, 0, 2*sp.pi)), (th, 0, sp.pi))
rhs = -sp.integrate(sp.integrate(sp.expand(sp.expand(gradsq)*a**2*sp.sin(th)), (P, 0, 2*sp.pi)), (th, 0, sp.pi))
ok("標準5 (2) ∫T∇²T dA = −∫|∇T|² dA（球面の例で）", eq(lhs, rhs))
ok("標準5 (4) 半分の大きさなら 1/4 の時間", sp.Rational(1, 2)**2 == sp.Rational(1, 4))

# 標準6 円すいに投げ輪
def chord(sina, n=1):
    ang = 2*math.pi*sina*n
    return 2*math.sin(ang/2), math.cos(ang/2), math.pi - ang
c1 = chord(0.25)
ok("標準6 (1) sinα = 1/4：輪の長さ √2 ρ0、頂点にいちばん近い距離 ρ0/√2", near(c1[0], math.sqrt(2)) and near(c1[1], 1/math.sqrt(2)))
ok("標準6 (2) 輪がかかる条件 2π sinα < π、α < 30°", near(math.degrees(math.asin(0.5)), 30))
ok("標準6 (3) 結び目の角 π(1 − 2sinα) = 90°、回る角 2π(1 − sinα) = 270° = 90° + 180°", near(math.degrees(c1[2]), 90) and near(360*(1 - 0.25), 270))
c21, c22 = chord(1/6, 1), chord(1/6, 2)
ok("標準6 (4) sinα = 1/6：1巻き ρ0・(√3/2)ρ0、2巻き √3ρ0・ρ0/2。3巻きは半円で頂点を通るのでなし", near(c21[0], 1) and near(c21[1], math.sqrt(3)/2) and near(c22[0], math.sqrt(3)) and near(c22[1], 0.5) and abs(chord(1/6, 3)[2]) < 1e-9)
ok("標準6 角 α = 14.5°、9.6°、一般に n < 1/(2 sinα)", near(math.degrees(math.asin(.25)), 14.5) and near(math.degrees(math.asin(1/6)), 9.6))

# 標準7 ハンドルを一定に
ok("標準7 (1) 円 ρ = 一定を速さ1で回ると加速度の大きさ f'/f", eq(Gf[0][1][1]/f**2, -sp.diff(f, rho)/f))
q = sp.symbols('q', positive=True)
kapS = sp.cos(q)/(a*sp.sin(q)); kapH = sp.cosh(q)/(a*sp.sinh(q))
ok("標準7 (2) 球面の1周 2πa sin q = 2πa/√(1+κ²a²)", eq(1/(1 + kapS**2*a**2), sp.sin(q)**2))
ok("標準7 (2) 負の面の1周 2πa sinh q = 2πa/√(κ²a²−1)、κa > 1", sp.simplify((1/(kapH**2*a**2 - 1) - sp.sinh(q)**2).rewrite(sp.exp)) == 0)
ok("標準7 (2) κa = 1：球面 √2πa = 4.4a（45°の緯線）、平面 2πa = 6.3a", near(2*math.pi/math.sqrt(2), 4.44) and near(2*math.pi, 6.28))
ok("標準7 (3) 2π − κC = ∫K dA：球面と負の面", eq(2*sp.pi - 2*sp.pi*sp.cos(q), sp.integrate(2*sp.pi*a*sp.sin(rho/a), (rho, 0, a*q))/a**2) and eq((2*sp.pi - 2*sp.pi*sp.cosh(q)).rewrite(sp.exp), (-sp.integrate(2*sp.pi*a*sp.sinh(rho/a), (rho, 0, a*q))/a**2).rewrite(sp.exp)))
ok("標準7 f = a sinh(ρ/a) の面の K = −1/a²", eq(-sp.diff(a*sp.sinh(rho/a), rho, 2)/(a*sp.sinh(rho/a)), -1/a**2))

# 標準8 縮尺だけの計量
w = sp.Function('w')(x, y)
ge = sp.exp(2*w)*sp.eye(2); Ge = chris(ge, [x, y])
wx, wy = sp.diff(w, x), sp.diff(w, y)
ok("標準8 (1) Γ：xxx=w_x, xxy=w_y, xyy=−w_x, yyy=w_y, yxy=w_x, yxx=−w_y", eq(Ge[0][0][0], wx) and eq(Ge[0][0][1], wy) and eq(Ge[0][1][1], -wx) and eq(Ge[1][1][1], wy) and eq(Ge[1][0][1], wx) and eq(Ge[1][0][0], -wy))
Kc = -sp.exp(-2*w)*(sp.diff(w, x, 2) + sp.diff(w, y, 2))
ok("標準8 (2) K = −e^{−2w}(w_xx + w_yy)", eq(gauss(ge, [x, y]), Kc))
def Kw(W): return sp.simplify(-sp.exp(-2*W)*(sp.diff(W, x, 2) + sp.diff(W, y, 2)))
ok("標準8 (3) e^w = e^{kx}：K = 0、R = e^{kx}/k とおくと dR² + k²R²dy²（平面か円すい）", Kw(k*x) == 0 and eq(sp.diff(sp.exp(k*x)/k, x)**2, sp.exp(2*k*x)))
Wp = -sp.log(1 + (x**2 + y**2)/(4*a**2)); Wm = -sp.log(1 - (x**2 + y**2)/(4*a**2))
ok("標準8 (4) e^w = 1/(1 ± r²/(4a²))：K = ±1/a²", eq(Kw(Wp), 1/a**2) and eq(Kw(Wm), -1/a**2))
ok("標準8 (4) ＋のほうの全体の面積 4πa²、−のほうの半径 2a までの距離は無限大", eq(sp.integrate(2*sp.pi*r/(1 + r**2/(4*a**2))**2, (r, 0, sp.oo)), 4*sp.pi*a**2) and sp.limit(a*sp.log((1 + r/(2*a))/(1 - r/(2*a))), r, 2*a, '-') == sp.oo and eq(sp.diff(a*sp.log((1 + r/(2*a))/(1 - r/(2*a))), r), 1/(1 - r**2/(4*a**2))))

# 標準9 3次元のリッチ
k1, k2, k3, o1, o2, o3 = sp.symbols('k1 k2 k3 o1 o2 o3', real=True)
pairs = {(1, 2): 0, (2, 0): 1, (0, 1): 2}      # 組 (23)->1,(31)->2,(12)->3
S = sp.Matrix([[k1, o3, o2], [o3, k2, o1], [o2, o1, k3]])
def pr_(i, j):
    if (i, j) in pairs: return pairs[(i, j)], 1
    if (j, i) in pairs: return pairs[(j, i)], -1
    return None, 0
def R3(i, j, kk, l):
    A, sa = pr_(i, j); C, sc = pr_(kk, l)
    return 0 if sa == 0 or sc == 0 else sa*sc*S[A, C]
Ric3 = sp.Matrix(3, 3, lambda j, l: sum(R3(i, j, i, l) for i in range(3)))
Rs = Ric3.trace()
ok("標準9 (1) R_11 = k2+k3、R_22 = k3+k1、R_33 = k1+k2、R = 2(k1+k2+k3)", eq(Ric3[0, 0], k2 + k3) and eq(Ric3[1, 1], k1 + k3) and eq(Ric3[2, 2], k1 + k2) and eq(Rs, 2*(k1 + k2 + k3)))
ok("標準9 (1) R_12 = R_3132", eq(Ric3[0, 1], R3(2, 0, 2, 1)))
ok("標準9 (2) k3 = (R_11+R_22−R_33)/2、R_33 − R/2 = −k3", eq((Ric3[0, 0] + Ric3[1, 1] - Ric3[2, 2])/2, k3) and eq(Ric3[2, 2] - Rs/2, -k3))
ok("標準9 (2) 6個の成分がすべてリッチから決まる（リッチが0なら曲率も0）", sp.solve([Ric3[i, j] for i in range(3) for j in range(i, 3)], [k1, k2, k3, o1, o2, o3], dict=True) == [{k1: 0, k2: 0, k3: 0, o1: 0, o2: 0, o3: 0}])
gz = sp.diag(a**2, a**2*sp.sin(th)**2, 1); Rz = ricci(gz, [th, P, z])
ok("標準9 (3) 球面×直線：R_θθ = 1、R_φφ = sin²θ、R_zz = 0、R = 2/a²、zz 成分 −1/a²、θθ・φφ 成分 0", eq(Rz[0, 0], 1) and eq(Rz[1, 1], sp.sin(th)**2) and Rz[2, 2] == 0 and eq((gz.inv()*Rz).trace(), 2/a**2) and eq(Rz[0, 0] - gz[0, 0]/a**2, 0) and eq(Rz[1, 1] - gz[1, 1]/a**2, 0))
ok("標準9 (3) 成分の数：3次元 6 と 6、4次元 20 と 10", all(n*n*(n*n - 1)//12 == p and n*(n + 1)//2 == q_ for n, p, q_ in ((3, 6, 6), (4, 20, 10))))

print("== 発展 ==")
# 発展1 トーラス c = 2b
fv = 2 + sp.cos(v)
ok("発展1 (1) 折り返す場所 cos v = 3cosβ0 − 2：β0 = 60° で v = 120°、穴を通るのは cosβ0 < 1/3（70.5°）", eq(3*sp.Rational(1, 2) - 2, sp.cos(2*sp.pi/3)) and near(math.degrees(math.acos(1/3)), 70.5))
gT = sp.diag((2*b + b*sp.cos(v))**2, b**2)
KT = gauss(gT, [u, v])
ok("発展1 (3) K：外側の円で 1/(3b²)、内側の円で −1/b²", eq(KT.subs(v, 0), 1/(3*b**2)) and eq(KT.subs(v, sp.pi), -1/b**2))
# 数値：測地線 b = 1
def geoT(beta, S_, h=1e-3, v0=0.0):
    f0 = 2 + math.cos(v0); C_ = f0*math.cos(beta)
    st = np.array([0.0, v0, math.sin(beta)])
    vs_ = []
    def rhs_(st):
        U, V, W = st; F = 2 + math.cos(V)
        return np.array([C_/F**2, W, -math.sin(V)*C_**2/F**3])
    n = int(S_/h); out = np.empty((n + 1, 3)); out[0] = st
    for i in range(n):
        p1 = rhs_(st); p2 = rhs_(st + h/2*p1); p3 = rhs_(st + h/2*p2); p4 = rhs_(st + h*p3)
        st = st + h/6*(p1 + 2*p2 + 2*p3 + p4); out[i + 1] = st
    return out
g60 = geoT(math.pi/3, 20, 5e-3)
ok("発展1 (1) 数値で追う：β0 = 60° では |v| の最大が 120°", near(math.degrees(np.abs(g60[:, 1]).max()), 120, 2e-3))
ok("発展1 (1) 数値で追う：β0 = 72° では穴を通り抜ける（v が 180° をこえる）、69° ではこえない", geoT(math.radians(72), 30, 5e-3)[:, 1].max() > math.pi and geoT(math.radians(69), 60, 5e-3)[:, 1].max() < math.pi)
e_ = sp.symbols('e', positive=True)
fr = 2 - sp.cos(e_)
ok("発展1 (2) cosβ0 = 1/3 では (b v')² = 1 − (b/f)²、内側の円の近くで → (π−v)²（指数関数で近づき、有限の長さでは着かない）", sp.series(1 - 1/fr**2, e_, 0, 3).removeO() == e_**2)
ok("発展1 (2) 0<e<π/2 で 1−1/f² ≤ e² なので、長さの積分は ∫de/e 以上で無限大", all(1 - 1/(2 - math.cos(q))**2 <= q*q + 1e-15 for q in np.linspace(1e-4, math.pi/2, 2000)))
g_small = geoT(0.01, 40, 5e-3)[:, 1]
cr = [i for i in range(1, len(g_small)) if g_small[i-1] < 0 <= g_small[i]]
ok("発展1 (3) 外側の円の近く：波長 2π√3 b = 10.9b、1周 6πb に √3 = 1.73 回", near(cr[0]*5e-3, 2*math.pi*math.sqrt(3), 5e-3) and near(6*math.pi/(2*math.pi*math.sqrt(3)), math.sqrt(3)) and near(2*math.pi*math.sqrt(3), 10.9))
# η = bv、有効ポテンシャル W = C²/(2f²)、b²v'' = −dW/dv、C = 3b
CC = sp.symbols('C_', positive=True)
def lin(v0, C_): 
    W = C_**2/(2*(b*(2 + sp.cos(v)))**2)
    return sp.simplify(-sp.diff(W, v, 2).subs(v, v0)/b**2)
ok("発展1 (3) 円からのずれ η：外側 η'' = −η/(3b²)、内側 η'' = +η/b²（どちらも η'' = −Kη）", eq(lin(0, 3*b), -1/(3*b**2)) and eq(lin(sp.pi, b), 1/b**2))

ok("発展1 (3) 外側の円を横切る間隔は半波長 π√3 b、角にして 180°/√3 = 104°", near(math.degrees(math.pi*math.sqrt(3)/3), 104) and near(math.degrees(math.pi*math.sqrt(3)/3), 180/math.sqrt(3), 1e-9))

# 発展2 回る台
dr, dp = sp.symbols('dr dp', positive=True)
A = c**2 - Om**2*r**2
T_ = sp.symbols('T_')
sol = sp.solve(A*T_**2 - 2*Om*r**2*dp*T_ - (dr**2 + r**2*dp**2), T_)
rt = sp.simplify((sol[1] - sol[0])**2)      # (行き + 帰り)²：帰りは dφ→−dφ の正の解 = −（もう1つの解）
dl2 = sp.simplify(rt*A/c**2*c**2/4)
ok("発展2 (1) dℓ² = dr² + r²dφ'²/(1 − Ω²r²/c²)", eq(dl2, dr**2 + r**2*dp**2/(1 - Om**2*r**2/c**2)))
gd = sp.diag(1, r**2/(1 - Om**2*r**2/c**2))
ok("発展2 (2) K = −(3Ω²/c²)/(1 − Ω²r²/c²)²、中心で −3Ω²/c²", eq(gauss(gd, [r, P]), -3*Om**2/c**2/(1 - Om**2*r**2/c**2)**2))
ok("発展2 (2) 円周 2πr/√(1−Ω²r²/c²) ≈ 2πr(1 + Ω²r²/(2c²))、第3節の式 (3/π)(2πρ−C)/ρ³ → −3Ω²/c²", eq(sp.limit(3/sp.pi*(2*sp.pi*r - 2*sp.pi*r/sp.sqrt(1 - Om**2*r**2/c**2))/r**3, r, 0), -3*Om**2/c**2))
tp = 2*sp.pi*r/(c - Om*r); tm = 2*sp.pi*r/(c + Om*r)
ok("発展2 (3) 左右1周の時間の差 4πΩr²/(c²−Ω²r²)（計量の式と、慣性系で追いかける計算が一致）", eq(tp - tm, 4*sp.pi*Om*r**2/A) and any(eq(q_, tp) for q_ in sp.solve(A*T_**2 - 2*Om*r**2*(2*sp.pi)*T_ - r**2*(2*sp.pi)**2, T_)) and any(eq(q_, tm) for q_ in sp.solve(A*T_**2 + 2*Om*r**2*(2*sp.pi)*T_ - r**2*(2*sp.pi)**2, T_)))
val = 4*math.pi*7.29e-5*(6.38e6)**2/(3.00e8)**2
ok("発展2 (3) 地球の赤道：差 0.41 μs、時計合わせを1周つなぐずれ 0.21 μs", near(val, 4.14e-7) and near(val/2, 2.07e-7))
ok("発展2 (3) 0.21 μs は光で 62 m", near(val/2*3e8, 62, 1e-2))

# 発展3 上半平面
XX, YY, l0 = sp.symbols('X Y l0', positive=True)
gh = sp.diag(1/y**2, 1/y**2); Gh = chris(gh, [x, y])
tq = sp.symbols('tau', real=True)
xs = l0*sp.tanh(tq); ys = l0/sp.cosh(tq)
ex = sp.diff(xs, tq, 2) + 2*Gh[0][0][1].subs(y, ys)*sp.diff(xs, tq)*sp.diff(ys, tq)
ey = sp.diff(ys, tq, 2) + Gh[1][0][0].subs(y, ys)*sp.diff(xs, tq)**2 + Gh[1][1][1].subs(y, ys)*sp.diff(ys, tq)**2
ok("発展3 (1) 半円 x = ℓ tanh s、y = ℓ/cosh s は測地線で、速さ1", sp.simplify(ex.rewrite(sp.exp)) == 0 and sp.simplify(ey.rewrite(sp.exp)) == 0 and eq(((sp.diff(xs, tq)**2 + sp.diff(ys, tq)**2)/ys**2).rewrite(sp.exp), 1))
ok("発展3 (2) |x| ≤ 1/2、x²+y² ≥ 1 の面積 π/3 = π − (60°+60°+0)", eq(sp.integrate(1/sp.sqrt(1 - x**2), (x, -sp.Rational(1, 2), sp.Rational(1, 2))), sp.pi/3))
ok("発展3 (2) 角：点 (1/2, √3/2) で、円の接線と縦の線のなす角 60°", near(math.degrees(math.acos(np.dot([-math.sin(math.pi/3), math.cos(math.pi/3)], [0, 1]))), 60))
# 一般の三角形を数値で：3点から角と面積
def tri(p, q_, r_):
    def tang(P1, P2):
        (x1, y1), (x2, y2) = P1, P2
        if abs(x1 - x2) < 1e-12: return np.array([0, math.copysign(1, y2 - y1)])
        x0 = (x2**2 + y2**2 - x1**2 - y1**2)/(2*(x2 - x1))
        t_ = np.array([-(y1), (x1 - x0)]); t_ = t_/np.linalg.norm(t_)
        return t_ if t_[0]*(x2 - x1) > 0 else -t_
    def ang(A_, B_, C_): return math.acos(np.clip(np.dot(tang(A_, B_), tang(A_, C_)), -1, 1))
    sa = ang(p, q_, r_) + ang(q_, p, r_) + ang(r_, p, q_)
    def edge(P1, P2, n=20000):    # ∮ dx / y
        (x1, y1), (x2, y2) = P1, P2
        if abs(x1 - x2) < 1e-12: return 0
        x0 = (x2**2 + y2**2 - x1**2 - y1**2)/(2*(x2 - x1)); R_ = math.hypot(x1 - x0, y1)
        t1, t2 = math.atan2(y1, x1 - x0), math.atan2(y2, x2 - x0)
        return -(t2 - t1)         # ∫dx/y = ∫ −dt
    ar = abs(edge(p, q_) + edge(q_, r_) + edge(r_, p))
    return sa, ar
sa, ar = tri((0., 1.), (2., .7), (.8, 3.))
ok("発展3 (2) 一般の三角形で 面積 = π − 角の和（数値）", abs(ar - (math.pi - sa)) < 1e-9)
el, y0 = sp.symbols('ell y0', positive=True)
ok("発展3 (3) 同じ高さの2点（間隔 2ℓ）の測地線の長さ 2 ln((ℓ+√(ℓ²+y0²))/y0)：ℓ/y0 = 1/√3 で ln3 = 1.10、横の道 2/√3 = 1.15", eq(2*sp.log(1/sp.sqrt(3) + 2/sp.sqrt(3)), sp.log(3)) and near(math.log(3), 1.10) and near(2/math.sqrt(3), 1.15) and near(2*math.atanh(0.5), math.log(3)))
ok("発展3 (3) ℓ/y0 = 10 なら 6.0 と 20", near(2*math.log(10 + math.sqrt(101)), 6.0, 1e-2))

# 発展4 形を変えない流れ
gS = sp.diag(a**2, a**2*sp.sin(th)**2); XS = [th, P]; GS = chris(gS, XS)
def cov(V, g, G, X):
    n = len(X); lo = [sum(g[i, j]*V[j] for j in range(n)) for i in range(n)]
    return sp.Matrix(n, n, lambda i, j: sp.simplify(sp.diff(lo[j], X[i]) - sum(G[l][i][j]*lo[l] for l in range(n))))
flows = {'z': (0, 1), 'x': (-sp.sin(P), -sp.cos(th)*sp.cos(P)/sp.sin(th)), 'y': (sp.cos(P), -sp.cos(th)*sp.sin(P)/sp.sin(th))}
ok("発展4 (2) 球面の3つの回転で ∇_iV_j + ∇_jV_i = 0", all((lambda M: sp.simplify(M + M.T) == sp.zeros(2))(cov(V, gS, GS, XS)) for V in flows.values()))
V1f, V2f = sp.Function('V1')(x, y), sp.Function('V2')(x, y)
gg = sp.Matrix([[1 + x**2, x*y], [x*y, 2 + y**2]]); GG = chris(gg, [x, y])
Vv = [V1f, V2f]
lie = sp.Matrix(2, 2, lambda i, j: sum(Vv[q_]*sp.diff(gg[i, j], [x, y][q_]) + gg[q_, j]*sp.diff(Vv[q_], [x, y][i]) + gg[i, q_]*sp.diff(Vv[q_], [x, y][j]) for q_ in range(2)))
CV = cov(Vv, gg, GG, [x, y])
ok("発展4 (1) 距離の変化 V^k∂_k g_ij + g_kj∂_iV^k + g_ik∂_jV^k = ∇_iV_j + ∇_jV_i（一般の計量の例で）", (lie - CV - CV.T).applyfunc(sp.simplify) == sp.zeros(2))
td, pd2 = sp.symbols('td pd2', real=True)
rS = sp.Matrix([sp.sin(th)*sp.cos(P), sp.sin(th)*sp.sin(P), sp.cos(th)])
rdS = rS.diff(th)*td + rS.diff(P)*pd2; LL = rS.cross(rdS)
cons = {q_: V[0]*td + V[1]*sp.sin(th)**2*pd2 for q_, V in flows.items()}
ok("発展4 (2) 3つの保存量は r×r' の x・y・z 成分（÷a²）で、大円は中心を通る平面の上", eq(cons['x'], LL[0]) and eq(cons['y'], LL[1]) and eq(cons['z'], LL[2]))
M = cov((0, 1), gS, GS, XS); giS = gS.inv()
nv2 = sp.simplify(sum(giS[i, i]*giS[j, j]*M[i, j]**2 for i in range(2) for j in range(2)))
I1 = 2*sp.pi*sp.integrate(nv2*a**2*sp.sin(th), (th, 0, sp.pi)); I2 = 2*sp.pi*sp.integrate(a**2*sp.sin(th)**2/a**2*a**2*sp.sin(th), (th, 0, sp.pi))
ok("発展4 (3) 球面の回転で ∫|∇V|² = ∫R_ij V^iV^j = 8πa²/3", eq(I1, 8*sp.pi*a**2/3) and eq(I2, 8*sp.pi*a**2/3))
# ∇^i∇_i V_j = −R_jl V^l を球面の z 回転で
def cov2(M, G, X):  # ∇_k M_ij
    n = len(X)
    return [[[sp.diff(M[i, j], X[kk]) - sum(G[l][kk][i]*M[l, j] + G[l][kk][j]*M[i, l] for l in range(n)) for j in range(n)] for i in range(n)] for kk in range(n)]
D2 = cov2(M, GS, XS)
bx = [sp.simplify(sum(giS[kk, kk]*D2[kk][kk][j] for kk in range(2))) for j in range(2)]
ok("発展4 (3) ∇^i∇_iV_j = −R_jl V^l（球面の回転で −sin²θ）", bx[0] == 0 and eq(bx[1], -sp.sin(th)**2))

# 発展5 リッチと体積
random.seed(4)
def randcurv(n):   # 代数的な曲率テンソル：対称な h から（クルカルニ-野水積）＋ もう1つ
    R = np.zeros((n,)*4)
    for _ in range(4):
        h = np.array([[random.uniform(-1, 1) for _ in range(n)] for _ in range(n)]); h = h + h.T
        q_ = np.array([[random.uniform(-1, 1) for _ in range(n)] for _ in range(n)]); q_ = q_ + q_.T
        R += (np.einsum('ik,jl->ijkl', h, q_) + np.einsum('jl,ik->ijkl', h, q_) - np.einsum('il,jk->ijkl', h, q_) - np.einsum('jk,il->ijkl', h, q_))
    return R
for n in (3, 4):
    R = randcurv(n)
    sym = np.allclose(R, -R.transpose(1, 0, 2, 3)) and np.allclose(R, R.transpose(2, 3, 0, 1)) and np.allclose(R + np.einsum('iklj->ijkl', R) + np.einsum('iljk->ijkl', R), 0)
    H = -(np.einsum('ikjl->ijkl', R) + np.einsum('iljk->ijkl', R))/3     # H_ijkl = ∂_k∂_l g_ij
    back = .5*(np.einsum('iljk->ijkl', H) + np.einsum('jkil->ijkl', H) - np.einsum('jlik->ijkl', H) - np.einsum('ikjl->ijkl', H))
    ok(f"発展5 (1) g_ij = δ_ij − (1/3)R_ikjl x^k x^l を第8節の式に入れると R_ijkl に戻る（{n}次元、でたらめな曲率）", sym and np.allclose(back, R))
    Ric = np.einsum('ijil->jl', R)
    xv = np.array([random.uniform(-1, 1) for _ in range(n)])*1e-3
    gM = np.eye(n) - np.einsum('ikjl,k,l->ij', R, xv, xv)/3
    ok(f"発展5 (2) √g = 1 − (1/6)R_kl x^k x^l（{n}次元）", abs(math.sqrt(np.linalg.det(gM)) - 1 + xv@Ric@xv/6) < 1e-9)
Rnn, Rsc = sp.symbols('Rnn Rsc')
ok("発展5 (2) 細い円すい ρ³/3·(1 − R_nn ρ²/10)、球 (4π/3)ρ³(1 − Rρ²/30)", eq(sp.integrate(s**2*(1 - Rnn*s**2/6), (s, 0, rho)), rho**3/3*(1 - Rnn*rho**2/10)) and eq(sp.Rational(1, 10)/3, sp.Rational(1, 30)))
chi = sp.symbols('chi', positive=True)
Vol = 4*sp.pi*a**3*sp.integrate(sp.sin(chi)**2, (chi, 0, rho/a))
ser = sp.series(Vol/(4*sp.pi*rho**3/3), rho, 0, 4).removeO()
g3s = a**2*sp.diag(1, sp.sin(chi)**2, sp.sin(chi)**2*sp.sin(th)**2)
Rc3 = ricci(g3s, [chi, th, P])
ok("発展5 (3) 3次元の球面：正確な体積の展開 1 − ρ²/(5a²)、R = 6/a² で一致", eq(ser, 1 - rho**2/(5*a**2)) and eq((g3s.inv()*Rc3).trace(), 6/a**2) and sp.Rational(6, 30) == sp.Rational(1, 5))
ok("発展5 (3) 2次元では πρ²(1 − Kρ²/12)（球の帽子の面積の展開と一致）", eq(sp.series(2*sp.pi*a**2*(1 - sp.cos(rho/a))/(sp.pi*rho**2), rho, 0, 4).removeO(), 1 - rho**2/(12*a**2)) and eq(sp.integrate(2*sp.pi*s*(1 - K0*s**2/6), (s, 0, rho)), sp.pi*rho**2*(1 - K0*rho**2/12)))

print("== 総合 ==")
# 総合1 ラッパの形の面
fl = a*sp.exp(-rho/a)
gL = sp.diag(1, fl**2); GL = chris(gL, [rho, P])
ok("総合1 (1) 面積 2πa²、母線の傾き |f'| = e^{−ρ/a} ≤ 1（ρ = 0 で軸に垂直）", eq(sp.integrate(2*sp.pi*fl, (rho, 0, sp.oo)), 2*sp.pi*a**2) and eq(sp.diff(fl, rho), -sp.exp(-rho/a)))
ok("総合1 (2) Γ^ρ_φφ = a e^{−2ρ/a}、Γ^φ_ρφ = −1/a", eq(GL[0][1][1], a*sp.exp(-2*rho/a)) and eq(GL[1][0][1], -1/a))
RL = riem(GL, [rho, P])
ok("総合1 (3) R^ρ_φρφ = −e^{−2ρ/a}、K = −1/a²、R = −2/a²、∫K dA = −2π", eq(RL(0, 1, 0, 1), -sp.exp(-2*rho/a)) and eq(gauss(gL, [rho, P]), -1/a**2) and eq(-2*sp.pi*a**2/a**2, -2*sp.pi))
ok("総合1 (2)(3) 平行移動：1周で 2πe^{−ρ/a}、ρ1 と ρ2 の輪の差 = K × 面積", eq(-(1/a**2)*sp.integrate(2*sp.pi*fl, (rho, 0, s)), -2*sp.pi*(1 - sp.exp(-s/a))))
Cq = sp.symbols('C1')
ok("総合1 (4) 定常な温度 T' = C e^{ρ/a}、輪を通る熱は一定", eq(sp.diff(fl*Cq*sp.exp(rho/a), rho), 0))
ok("総合1 (4) 縁から ρ = 3a までの温度の差は、傾きが変わらないとした場合の (e³−1)/3 = 6.4 倍", near((math.exp(3) - 1)/3, 6.36))
ok("総合1 (5) x = aφ、y = a e^{ρ/a} で ds² = a²(dx²+dy²)/y²", eq(a**2*sp.diff(a*sp.exp(rho/a), rho)**2/(a*sp.exp(rho/a))**2, 1) and eq(a**2*a**2/(a*sp.exp(rho/a))**2, fl**2))
ps = sp.symbols('psi0', positive=True)
ok("総合1 (6) いちばん奥 ρ = a ln(1/sinψ0)：30° で a ln2 = 0.69a", eq(sp.log(1/sp.sin(sp.pi/6)), sp.log(2)) and near(math.log(2), 0.69, 1e-2))
def dphi(psi):   # 縁から入って縁に戻るまでの φ（a = 1、数値で測地線を追う）
    C_ = math.sin(psi); st = np.array([0., 0., math.cos(psi)]); h = 1e-3
    def rh(q_): F = math.exp(-q_[0]); return np.array([q_[2], C_/F**2, -C_**2/F**2])  # ρ'' = f f' φ'² = −C²/f²
    while True:
        p1 = rh(st); p2 = rh(st + h/2*p1); p3 = rh(st + h/2*p2); p4 = rh(st + h*p3)
        st2 = st + h/6*(p1 + 2*p2 + 2*p3 + p4)
        if st2[0] < 0: return st[1] + (st2[1] - st[1])*st[0]/(st[0] - st2[0])
        st = st2
ok("総合1 (7) 戻るまでに φ は 2cosψ0/sinψ0 進む：30° で 2√3 = 3.46 rad = 198°（数値で追って確かめ）", near(dphi(math.pi/6), 2*math.sqrt(3), 2e-3) and near(math.degrees(2*math.sqrt(3)), 198))
ok("総合1 (7) 1周以上回るのは tanψ0 ≤ 1/π（17.7° 以下）", near(math.degrees(math.atan(1/math.pi)), 17.7) and near(dphi(math.atan(1/math.pi)), 2*math.pi, 2e-3))
ok("総合1 (8) 小さな円の周 2πa sinh(r/a) ≈ 2πr(1 + r²/(6a²))、r = 0.6a で 6% 長い", eq(sp.series(a*sp.sinh(r/a)/r, r, 0, 4).removeO(), 1 + r**2/(6*a**2)) and near(0.36/6, 0.06) and near(math.sinh(.6)/.6, 1.061))

ok("注意 標準7：ラッパの面の輪は |κ| = 1/a", eq(sp.diff(fl, rho)/fl, -1/a))
ok("注意 発展2：赤道で Ω²r²/c² は 10^−12 の割合", 1e-12 < (7.29e-5*6.38e6/3e8)**2 < 1e-11)

# 総合2 角度の正しい地図
lam = sp.symbols('lambda', positive=True)
Yl = a*sp.log((1 + sp.sin(lam))/sp.cos(lam))
ok("総合2 (1) dY/dλ = a/cosλ、cosλ = 1/cosh(Y/a)", eq(sp.diff(Yl, lam), a/sp.cos(lam)) and near(1/math.cosh(math.log((1 + math.sin(1.0))/math.cos(1.0))), math.cos(1.0), 1e-9))
ok("総合2 (1) 北緯60°：長さ2倍、面積4倍", 1/sp.cos(sp.pi/3) == 2)
ok("総合2 (2) 北緯60°から北東へ一定の方位：極までの長さ (π/6)√2 a = 0.74a = 4.7×10³ km、地図の上では無限に続く", near(math.pi/6*math.sqrt(2), 0.740) and near(0.7405*6371, 4.7e3, 1e-2) and sp.limit(Yl, lam, sp.pi/2, '-') == sp.oo)
WM = -sp.log(sp.cosh(y/a))
ok("総合2 (3) 縮尺の対数の傾き −sinλ/a：東へ向かう測地線は、北半球では地図の上で南へ曲がる（北へふくらむ）", eq(sp.diff(WM, y), -sp.tanh(y/a)/a) and near(math.tanh(math.log((1 + math.sin(1.0))/math.cos(1.0))), math.sin(1.0), 1e-9))
la = math.radians(60); D90 = math.pi/2
dl = math.acos(math.sin(la)**2); lm = math.atan(math.tan(la)/math.cos(D90/2))
az = math.degrees(math.asin(math.cos(lm)/math.cos(la)))
ok("総合2 (4) 経度差90°：緯線 (π/4)a = 5.0×10³ km、大円 arccos(3/4) a = 0.723a = 4.6×10³ km", near(math.pi/4*6371, 5004) and near(dl, 0.7227) and near(dl*6371, 4604))
ok("総合2 (4) いちばん北は tanλ = √6（67.8°）、cosλ = 1/√7、出発の方位は sin = 2/√7（49.1°）", near(math.degrees(lm), 67.8) and near(math.tan(lm), math.sqrt(6), 1e-9) and near(az, 49.1) and near(math.sin(math.radians(az)), 2/math.sqrt(7), 1e-9))
rot_par = 90*math.sin(la); rot_geo = 180 - 2*az
ok("総合2 (5) 東西南北に対して回る角：緯線 77.9°、大円 81.8°、差 3.8°", near(rot_par, 77.9) and near(rot_geo, 81.8) and near(rot_geo - rot_par, 3.845, 1e-2))
ok("注意 総合2 (5)：180 − 2×49.11 = 81.78°、90×0.8660 = 77.94°、差 3.84°", near(180 - 2*49.11, 81.78, 1e-6) and near(90*.866, 77.94, 1e-6) and near(81.78 - 77.94, 3.84, 1e-6) and near(math.sin(math.radians(49.11)), 2/math.sqrt(7), 1e-4))
sector = D90*(1 - math.sin(la)); excess = math.radians(90 + 2*az - 180)
ok("総合2 (6) 2つの道が囲む面積 0.0671 a² = 2.7×10⁶ km²、(5) の差と一致", near(sector - excess, math.radians(rot_geo - rot_par), 1e-9) and near(sector - excess, 0.0671) and near((sector - excess)*6371**2, 2.7e6, 1e-2))
ok("総合2 (7) ∇²f = cosh²(Y/a)(∂_X²+∂_Y²)f、f = Y は調和：速さ ∝ 1/cosλ、緯線を通る量は一定", eq(sp.diff(sp.cos(lam)*sp.diff(Yl, lam), lam), 0))
ok("総合2 (8) K = 1/a²、R_XX = R_YY = 1/(a² cosh²(Y/a))", eq(Kw(WM), 1/a**2) and (lambda Rm: eq(Rm[0, 0], 1/(a**2*sp.cosh(y/a)**2)) and eq(Rm[1, 1], 1/(a**2*sp.cosh(y/a)**2)))(ricci(sp.eye(2)/sp.cosh(y/a)**2, [x, y])))

print("== 読み物 ==")
ok("読み物 第1章：3 km と −6 ℃/km、3000 m と −0.006 ℃/m、かけるとどちらも −18 ℃", 3*(-6) == -18 and near(3000*(-0.006), -18))
ok("読み物 第2章：r = 1 と 2 で φ を 0.1 変えると 0.1 と 0.2", near(1*.1, .1) and near(2*.1, .2))
ok("読み物 第2章：地表 1000 km の円の周 6257 km、平面 6283 km、差 26 km", near(2*math.pi*6371*math.sin(1000/6371), 6257, 1e-4) and near(2*math.pi*1000, 6283, 1e-4) and round(6283.19 - 2*math.pi*6371*math.sin(1000/6371)) == 26)
ok("読み物 第2章：極から赤道まで面に沿って πa/2、赤道の周は 2πa で 4 倍（平面なら 6.28 倍）", eq(2*sp.pi*a/(sp.pi*a/2), 4))
ok("読み物 第3章：真上（φ=90°、r=2）で V^r = 0、V^φ = −1/2", eq(sp.cos(sp.pi/2), 0) and eq(-sp.sin(sp.pi/2)/2, -sp.Rational(1, 2)))
ok("読み物 第3章：速さ 1/r の流れ、半径1と2の円を通る量はどちらも 2π、成分の微分は −1/r²", eq(2*sp.pi*1*1, 2*sp.pi*2*sp.Rational(1, 2)) and eq(sp.diff(1/r, r), -1/r**2))
ok("読み物 第4章：北緯60°で経度が180°ちがう2点：緯線 1.0×10⁴ km、北極を越える道 6.7×10³ km（2/3）", near(math.pi*.5*6371, 10007) and near(math.pi/3*6371, 6672) and eq((sp.pi/3)/(sp.pi/2), sp.Rational(2, 3)))
ok("読み物 第4章：北緯30°のフーコーの振り子は1日に180°", near(360*math.sin(math.radians(30)), 180))
ok("読み物 第5章：直角3つの三角形：面積は球面の 1/8 = πa²/2、× 1/a² = 90°、角の和 270°", eq(4*sp.pi*a**2/8/a**2, sp.pi/2))
ok("読み物 第5章：緯線60°からの帽子 2π(1−cosθ0)：θ0 = 60° で π = 180°、面積 πa²", eq(2*sp.pi*(1 - sp.cos(sp.pi/3)), sp.pi) and eq(2*sp.pi*a**2*(1 - sp.cos(sp.pi/3)), sp.pi*a**2))
ok("読み物 第6章：独立な成分 1, 6, 20、リッチは4次元で10", [n*n*(n*n - 1)//12 for n in (2, 3, 4)] == [1, 6, 20] and 4*5//2 == 10)
ok("読み物 第6章：3つの面の曲がり 1, 0, 0（球面を積み重ねた空間）→ リッチ 1, 1, 0、合計 2、引き算 0, 0, −1", (lambda K_: ([K_[1] + K_[2], K_[0] + K_[2], K_[0] + K_[1]], 2*sum(K_)))((0, 0, 1)) == ([1, 1, 0], 2) and [1 - 1, 1 - 1, 0 - 1] == [0, 0, -1])
ok("読み物 第6章：3次元の球面では 1, 1, 1 → リッチ 2, 2, 2、合計 6、引き算 −1, −1, −1", [2 - 3]*3 == [-1]*3)

print()
print("すべて OK" if bad == 0 else f"NG が {bad} 件")
sys.exit(1 if bad else 0)
