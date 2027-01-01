# 第59巻「流体と連続体」問題集・読み物の目次案の検算。各行 OK / NG。1つでも NG なら終了コード1。
import sys, math
import numpy as np
import sympy as sp
from math import pi, sqrt, sin, cos, tan, radians, degrees, log

NG = 0
def ok(name, cond, note=""):
    global NG
    if not bool(cond):
        NG += 1
    print(("OK " if cond else "NG ") + name + ((" : " + note) if note else ""))
def near(name, val, want, rel=0.01):
    ok(name, abs(val - want) <= rel * abs(want) + 1e-300, f"{val:.6g} (ねらい {want:g})")
def zero(name, e):
    ok(name, sp.simplify(e) == 0)
def simpson(f, a, b, n=2000):
    x = np.linspace(a, b, n + 1); y = np.array([f(t) for t in x]) if not hasattr(f, "__vec__") else f(x)
    h = (b - a) / n
    return h / 3 * (y[0] + y[-1] + 4 * y[1:-1:2].sum() + 2 * y[2:-1:2].sum())
def rk4(f, y, t0, t1, n):
    h = (t1 - t0) / n; t = t0; y = np.array(y, float)
    for _ in range(n):
        k1 = f(t, y); k2 = f(t + h/2, y + h/2*k1); k3 = f(t + h/2, y + h/2*k2); k4 = f(t + h, y + h*k3)
        y = y + h/6*(k1 + 2*k2 + 2*k3 + k4); t += h
    return y

g = 9.81; p0 = 1.013e5; rw = 1.0e3; ra = 1.2; ew = 1.0e-3; ea = 1.8e-5; nw = 1.0e-6; na = 1.5e-5
E_st = 2.0e11; nuP = 0.29; r_st = 7.85e3; mu_st = 7.75e10

# ---------------- 基本1
t, t0, w, U, V, X = sp.symbols("t t0 omega U V X", positive=True)
y_dye = sp.integrate(V*sp.cos(w*t), (t, t0, t)).doit() if False else V/w*(sp.sin(w*t) - sp.sin(w*t0))
yd = y_dye.subs(t0, t - X/U)
zero("基本1 色素の筋 y=(V/ω)[sin ωt − sin(ωt−ωx/U)]", yd - V/w*(sp.sin(w*t) - sp.sin(w*t - w*X/U)))
zero("基本1 ωt=π/2 の筋は (V/ω)(1−cos ωx/U)", yd.subs(t, sp.pi/2/w) - V/w*(1 - sp.cos(w*X/U)))
zero("基本1 ωt=π/2 の流線は水平（傾き0）", (V/U*sp.cos(w*t)).subs(t, sp.pi/2/w))
zero("基本1 時刻0に原点を出た粒子の道すじ y=(V/ω) sin(ωx/U)", (V/w*sp.sin(w*t)).subs(t, X/U) - V/w*sp.sin(w*X/U))
zero("基本1 加速度は ∂v/∂t だけ −Vω sin ωt", sp.diff(V*sp.cos(w*t), t) + V*w*sp.sin(w*t))

# ---------------- 基本2
p, R, d, th, be = sp.symbols("p R d theta beta", positive=True)
s1, s2 = p*R/(2*d), p*R/d
zero("基本2 軸に垂直な切り口のつり合い", s1*2*sp.pi*R*d - p*sp.pi*R**2)
zero("基本2 縦の切り口のつり合い", s2*2*d - p*2*R)
n = sp.Matrix([sp.cos(th), sp.sin(th)]); S = sp.diag(s1, s2); tt = S*n
zero("基本2 垂直応力 (pR/2d)(1+sin²θ)", (tt.T*n)[0] - p*R/(2*d)*(1 + sp.sin(th)**2))
zero("基本2 ずれの応力 (pR/4d) sin2θ", (tt.T*sp.Matrix([-sp.sin(th), sp.cos(th)]))[0] - p*R/(4*d)*sp.sin(2*th))
f1 = sp.Matrix([sp.cos(be), sp.sin(be)]); f2 = sp.Matrix([sp.cos(be), -sp.sin(be)])
ok("基本2 2組の糸の応力は対角で比 tan²β", sp.simplify(f1*f1.T + f2*f2.T - 2*sp.diag(sp.cos(be)**2, sp.sin(be)**2)) == sp.zeros(2))
near("基本2 tan²β=2 の角", degrees(math.atan(sqrt(2))), 54.7, 0.002)
near("基本2 缶の周の向き (MPa)", 2.5e5*33e-3/1.0e-4/1e6, 82.5, 0.001); near("基本2 缶の軸の向き (MPa)", 2.5e5*33e-3/2.0e-4/1e6, 41, 0.01)

# ---------------- 基本3
ac, m, Vo, rho = sp.symbols("a m V rho", positive=True)
gv = sp.Matrix([0, -sp.Symbol("g", positive=True)]); av = sp.Matrix([ac, 0])
T = -(rho*Vo - m)*(av - gv)   # 糸が風船を引く力
ok("基本3 風船の運動方程式", sp.simplify(T + rho*Vo*(av - gv) + m*gv - m*av) == sp.zeros(2, 1))
near("基本3 14 m/s・半径40 m の加速度", 14**2/40, 4.9, 0.001)
near("基本3 傾き (度)", degrees(math.atan(4.9/g)), 26.5, 0.005)
near("基本3 糸の力 (N)", (1.2*0.014 - 0.0070)*sqrt(g*g + 4.9**2), 0.11, 0.03)

# ---------------- 基本4
v, dd, wi, RR, B = 1.0, 2.0e-3, 1.0e-2, 2.0e-2, radians(60)
near("基本4 圧力の下がり ρv²d/R (Pa)", rw*v*v*dd/RR, 100, 1e-6)
F_p = simpson(lambda q: rw*v*v*dd/RR*RR*wi*cos(q), -B/2, B/2)
near("基本4 圧力の積分＝2ρv²dw sin(β/2)", F_p, 2*rw*v*v*dd*wi*sin(B/2), 1e-6)
near("基本4 力 (N)", F_p, 0.020, 0.001)
near("基本4 運動量の変化から", rw*v*dd*wi*2*v*sin(B/2), F_p, 1e-6)
near("基本4 力は水何 g の重さ", F_p/g*1e3, 2.0, 0.03)

# ---------------- 基本5
nn = sp.symbols("n", positive=True); om, a, H = sp.symbols("omega_0 a H", positive=True)
zero("基本5 のびて ω→nω（循環一定）", (nn*om)*sp.pi*(a/sp.sqrt(nn))**2 - om*sp.pi*a**2)
KE = lambda om_, a_, H_: sp.integrate(sp.Rational(1, 2)*rho*(om_*X/2)**2*2*sp.pi*X*H_, (X, 0, a_))
zero("基本5 回転のエネルギーは n 倍", KE(nn*om, a/sp.sqrt(nn), nn*H) - nn*KE(om, a, H))
Om = 7.3e-5; Gam = 2*Om*sin(radians(30))*pi*0.20**2
near("基本5 地球の自転の循環 (m²/s)", Gam, 9.2e-6, 0.01)
near("基本5 半径1 cm での速さ (m/s)", Gam/(2*pi*0.010), 1.5e-4, 0.03)
near("基本5 1周の時間 (分)", 2*pi*0.010/(Gam/(2*pi*0.010))/60, 7.2, 0.02)
near("基本5 手で残した流れの速さ 1 cm (m/s)", 1.0e-3*0.20/0.010, 0.020, 1e-9)
near("基本5 比", 0.020/(Gam/(2*pi*0.010)), 137, 0.01)
near("基本5 地球と等しくなる残り流れ (m/s, 半径20 cm)", Gam/(2*pi*0.20), 7.3e-6, 0.01)
near("基本5 粘性で消える時間 (h)", 0.20**2/nw/3600, 11, 0.02)

# ---------------- 基本6
Lp, U6, c6 = 360.0, 30.0, 1.0
G6 = Lp/(ra*U6); near("基本6 循環", G6, 10, 1e-9)
vu, vl = U6 + G6/c6/2, U6 - G6/c6/2
ok("基本6 上35 下25 m/s", abs(vu-35) < 1e-9 and abs(vl-25) < 1e-9)
near("基本6 上の時間 (ms)", 1e3*c6/vu, 28.6, 0.002); near("基本6 下の時間 (ms)", 1e3*c6/vl, 40, 1e-9)
near("基本6 上が着いたときの下の残り (m)", c6 - vl*c6/vu, 0.29, 0.02)
near("基本6 ベルヌーイの圧力の差 (Pa)", 0.5*ra*(vu**2 - vl**2), 360, 1e-9)
near("基本6 同時に着くのに要る道のりの比", vu/vl, 1.4, 1e-9)
near("基本6 道のり3%差で同時なら揚力 (N/m)", ra*U6*0.03*U6*c6, 32, 0.02); near("基本6 その比", 360/(ra*U6*0.03*U6*c6), 11, 0.02)

# ---------------- 基本7
h1, h2, e1, e2, u1 = sp.symbols("h1 h2 eta1 eta2 u1", positive=True)
sol = sp.solve(sp.Eq(e1*u1/h1, e2*(U - u1)/h2), u1)[0]
zero("基本7 境目の速さ", sol - U*(h1/e1)/(h1/e1 + h2/e2))
zero("基本7 応力", e1*sol/h1 - U/(h1/e1 + h2/e2))
r1, r2 = 1.0e-3/10, 1.0e-4/1.0e-3
near("基本7 応力 (Pa)", 0.10/(r1 + r2), 1.0, 0.002); near("基本7 境目の速さの割合", r1/(r1 + r2), 1.0e-3, 0.002)
near("基本7 水がないとき (Pa)", 0.10/(1.1e-3/10), 9.1e2, 0.002)
near("基本7 熱の割合（水の層）", r2/(r1 + r2), 0.999, 1e-4)
near("基本7 見かけの粘性率 (Pa·s)", 1.1e-3/(r1 + r2), 1.1e-2, 0.002)

# ---------------- 基本8
rs, rf, et, Ub, CD = sp.symbols("rho_s rho eta U_b C_D", positive=True)
tau = sp.Rational(4, 3)*sp.pi*a**3*rs/(6*sp.pi*et*a)
zero("基本8 τ=2ρs a²/(9η)", tau - 2*rs*a**2/(9*et))
zero("基本8 ℓ/a=(1/9)(ρs/ρ)Re", Ub*tau/a - sp.Rational(1, 9)*rs/rf*(rf*Ub*2*a/et))
lam = sp.Rational(4, 3)*sp.pi*a**3*rs/(CD*rf*sp.pi*a**2/2)
zero("基本8 λ/a=8ρs/(3C_Dρ)", lam/a - 8*rs/(3*CD*rf))
near("基本8 8/(3×0.45)", 8/(3*0.45), 5.9, 0.005)
near("基本8 細菌の Re", 2*1.0e-6*20e-6/nw, 4e-5, 1e-9); near("基本8 細菌の ℓ (m)", 2*rw*1e-12/(9*ew)*20e-6, 4.4e-12, 0.02)
near("基本8 空気中の石 λ (m)", 8/(3*0.45)*2.6e3/1.2*0.020, 2.6e2, 0.02)
near("基本8 細菌の止まる時間 (s)", 2*rw*1e-12/(9*ew), 2.2e-7, 0.02)

# ---------------- 基本9
l0, eps = sp.symbols("l0 epsilon", positive=True)
ell = (l0**sp.Rational(2, 3) + sp.Rational(2, 3)*eps**sp.Rational(1, 3)*t)**sp.Rational(3, 2)
zero("基本9 dℓ/dt=(εℓ)^(1/3) の解", sp.diff(ell, t) - eps**sp.Rational(1, 3)*(l0**sp.Rational(2, 3) + sp.Rational(2, 3)*eps**sp.Rational(1, 3)*t)**sp.Rational(1, 2))
LL = lambda l, T: (l**(2/3) + 2/3*0.1*T)**1.5
near("基本9 10分後 ℓ0=1 m", LL(1, 600), 262, 0.005); near("基本9 10分後 ℓ0=8 m", LL(8, 600), 292, 0.005)
near("基本9 比", LL(8, 600)/LL(1, 600), 1.11, 0.005)
near("基本9 0から2倍の時間で", 2**1.5, 2.8, 0.02)
near("基本9 分子の拡散 √(Dt) (m)", sqrt(2e-5*600), 0.11, 0.01)
near("基本9 コルモゴロフの長さ (m)", (na**3/1.0e-3)**0.25, 1.4e-3, 0.04)

# ---------------- 基本10
la, mu, nu = sp.symbols("lambda mu nu", positive=True)
Ey = mu*(3*la + 2*mu)/(la + mu); nP = la/(2*(la + mu))
zero("基本10 (λ+2μ)/E=(1−ν)/((1+ν)(1−2ν))", (la + 2*mu)/Ey - ((1 - nP)/((1 + nP)*(1 - 2*nP))))
zero("基本10 壁を押す応力 ν/(1−ν)", la/(la + 2*mu) - nP/(1 - nP))
Mr = lambda q: (1 - q)/((1 + q)*(1 - 2*q))
near("基本10 鋼 M/E", Mr(0.29), 1.31, 0.002); near("基本10 ν=0.49", Mr(0.49), 17, 0.01); near("基本10 ν=0.499", Mr(0.499), 167, 0.002)
ok("基本10 ν=0 で1", Mr(0) == 1)
near("基本10 棒の音 (km/s)", sqrt(E_st/r_st)/1e3, 5.05, 0.002); near("基本10 広いかたまり (km/s)", sqrt(E_st*Mr(0.29)/r_st)/1e3, 5.8, 0.005)
near("基本10 √1.31", sqrt(Mr(0.29)), 1.14, 0.005); near("基本10 ゴム ν=0.49 の速さの比", sqrt(Mr(0.49)), 4.1, 0.01)

# ---------------- 基本11
Z1, Z2 = 1.204*343, 1.0e3*1.5e3
near("基本11 空気の ρc", Z1, 413, 0.001); near("基本11 圧力の比（空気→水）", 2*Z2/(Z1 + Z2), 2.0, 0.001)
near("基本11 速度の比", 2*Z1/(Z1 + Z2), 5.5e-4, 0.005); near("基本11 透過率", 4*Z1*Z2/(Z1 + Z2)**2, 1.1e-3, 0.005)
near("基本11 圧力の比（水→空気）", 2*Z1/(Z1 + Z2), 5.5e-4, 0.005); near("基本11 速度の比（水→空気）", 2*Z2/(Z1 + Z2), 2.0, 0.001)
near("基本11 強さの比から", 4*Z1/Z2, 1.1e-3, 0.005)

# ---------------- 標準1
x, y, z, k, Og, ga = sp.symbols("x y z k Omega gamma", positive=True)
xs = (x, y, z)
psi = sp.Function("A")(x, y, z), sp.Function("B")(x, y, z), sp.Function("C")(x, y, z)
vv = [sp.diff(psi[2], y) - sp.diff(psi[1], z), sp.diff(psi[0], z) - sp.diff(psi[2], x), sp.diff(psi[1], x) - sp.diff(psi[0], y)]  # 発散0の一般の場
adv = [sum(vv[j]*sp.diff(vv[i], xs[j]) for j in range(3)) for i in range(3)]
lhs = sum(sp.diff(adv[i], xs[i]) for i in range(3))
om3 = [sp.diff(vv[2], y) - sp.diff(vv[1], z), sp.diff(vv[0], z) - sp.diff(vv[2], x), sp.diff(vv[1], x) - sp.diff(vv[0], y)]
e = lambda i, j: (sp.diff(vv[i], xs[j]) + sp.diff(vv[j], xs[i]))/2
rhs = sum(e(i, j)**2 for i in range(3) for j in range(3)) - sum(q**2 for q in om3)/2
ok("標準1 ∇·[(v·∇)v]=Σe²−ω²/2（縮まない流れ）", sp.expand((lhs - rhs).doit()) == 0)
lap2 = lambda f: sp.diff(f, x, 2) + sp.diff(f, y, 2)
zero("標準1 よどみ点 ∇²p=−2ρk²", lap2(-rho*k**2*(x**2 + y**2)/2) + 2*rho*k**2)
zero("標準1 剛体回転 ∇²p=2ρΩ²", lap2(rho*Og**2*(x**2 + y**2)/2) - 2*rho*Og**2)
zero("標準1 ずれる流れ ω²/2−Σe²=0", ga**2/2 - 2*(ga/2)**2)
near("標準1 円柱 U (m/s)", sqrt(2*(p0 - 2.3e3)/(3*rw)), 8.1, 0.01); near("標準1 円柱のいちばん速いところ", 2*sqrt(2*(p0 - 2.3e3)/(3*rw)), 16, 0.02)
near("標準1 渦のふちの速さ (m/s)", sqrt((p0 - 2.3e3)/rw), 9.9, 0.01)

# ---------------- 標準2
w2 = 0.10/3600; r_o = lambda h: sqrt(1.0e-6*sqrt(2*g*h)/w2)
near("標準2 穴の器 h=0.30 m の半径 (cm)", 100*r_o(0.30), 29.5, 0.005)
near("標準2 h=0.15 m では (2^-1/4 倍)", r_o(0.15)/r_o(0.30), 0.84, 0.002)
b, lt = 0.50e-3, 0.50
vm = lambda h, e=ew: rw*g*h*b*b/(8*e*lt)
r_t = lambda h: sqrt(vm(h)*b*b/w2)
near("標準2 管の器 h=0.30 m の半径 (cm)", 100*r_t(0.30), 4.1, 0.01); near("標準2 h=0.15 では 0.71 倍", r_t(0.15)/r_t(0.30), 0.71, 0.005)
near("標準2 管の中の平均の速さ (m/s)", vm(0.30), 0.18, 0.03); near("標準2 管の Re", vm(0.30)*2*b/nw, 1.8e2, 0.03)
near("標準2 運動エネルギーの分 (Pa)", 0.5*rw*vm(0.30)**2, 17, 0.02); near("標準2 ρgh (Pa)", rw*g*0.30, 2.9e3, 0.02)
near("標準2 5℃ の遅れ：1時間で進む目盛り (分)", 60/1.5, 40, 1e-9)
near("標準2 管が円筒なら：半分になる時間は ln2 倍", log(2), 0.69, 0.01)

# ---------------- 標準3
r, thh, A3 = sp.symbols("r theta A", positive=True)
ph = A3*sp.cos(thh)/r**2
lapS = sp.diff(r**2*sp.diff(ph, r), r)/r**2 + sp.diff(sp.sin(thh)*sp.diff(ph, thh), thh)/(r**2*sp.sin(thh))
zero("標準3 ∇²φ=0", lapS)
As = sp.solve(sp.diff(ph, r).subs(r, a) - V*sp.cos(thh), A3)[0] if False else -a**3*V/2
zero("標準3 表面の条件 A=−a³V/2", (sp.diff(A3*sp.cos(thh)/r**2, r).subs(r, a) - V*sp.cos(thh)).subs(A3, As))
q2 = sp.diff(ph, r)**2 + (sp.diff(ph, thh)/r)**2
KEs = sp.integrate(sp.integrate(sp.expand(rho/2*q2*r**2*sp.sin(thh)*2*sp.pi), (thh, 0, sp.pi)), (r, a, sp.oo)).subs(A3, As)
zero("標準3 流体の運動エネルギー (1/3)πρa³V²", KEs - sp.pi*rho*a**3*V**2/3)
acc = lambda s: (s - 1)*g/(s + 0.5)
near("標準3 泡 2g", -acc(0)/g, 2, 1e-9); near("標準3 木 0.50 → 上へ 0.50g", -acc(0.5)/g, 0.5, 1e-9); near("標準3 鋼 → 0.82g", acc(7.85)/g, 0.82, 0.002)
near("標準3 誤り：木で水の分を忘れると 1.0g", (1-0.5)/0.5, 1.0, 1e-9)
near("標準3 誤り：鋼で水の分を忘れると 0.87g", (7.85-1)/7.85, 0.87, 0.005)

# ---------------- 標準4
near("標準4 波の数をそろえる速さ", 10/sqrt(25), 2.0, 1e-9); near("標準4 Re をそろえる速さ", 10*25, 250, 1e-9)
near("標準4 要る動粘性率 (m²/s)", nw/125, 8e-9, 1e-9)
fm = 0.5*rw*2.0**2*4.0*3.1e-3; near("標準4 模型の摩擦 (N)", fm, 25, 0.01); wm = 60 - fm; near("標準4 模型の波の分 (N)", wm, 35, 0.01)
near("標準4 25³", 25**3, 15625, 1e-9); near("標準4 本物の波の分 (N)", wm*25**3, 5.5e5, 0.01)
fs = 0.5*rw*100*2500*1.5e-3; near("標準4 本物の摩擦 (N)", fs, 1.9e5, 0.02); near("標準4 合計 (N)", wm*25**3 + fs, 7.4e5, 0.01)
near("標準4 全部を波とみた誤り (N)", 60*25**3, 9.4e5, 0.01); near("標準4 その多すぎる割合", 60*25**3/(wm*25**3 + fs), 1.27, 0.01)
near("標準4 仕事率 (MW)", (wm*25**3 + fs)*10/1e6, 7.4, 0.01)
near("標準4 模型の Re", 2.0*4.0/nw, 8.0e6, 1e-9); near("標準4 本物の Re", 10*100/nw, 1.0e9, 1e-9)
near("標準4 摩擦の係数の目安（模型）", 0.075/(math.log10(8e6) - 2)**2, 3.1e-3, 0.02); near("標準4 摩擦の係数の目安（本物）", 0.075/(math.log10(1e9) - 2)**2, 1.5e-3, 0.03)

# ---------------- 標準5
Hh, Sl = 2.0, 1.0e-3
gs, Hs, ns = sp.symbols("g_S H_s nu_s", positive=True)
uu = gs/ns*(Hs*y - y**2/2)
zero("標準5 層流 u の式", ns*sp.diff(uu, y, 2) + gs); zero("標準5 水面で応力0", sp.diff(uu, y).subs(y, Hs))
zero("標準5 平均 gSH²/(3ν)", sp.integrate(uu, (y, 0, Hs))/Hs - gs*Hs**2/(3*ns))
um = g*Sl*Hh**2/(3*nw); near("標準5 層流の平均 (m/s)", um, 1.3e4, 0.01); near("標準5 その Re", um*Hh/nw, 2.6e10, 0.01)
ep = g*Sl*1.5; near("標準5 ε (W/kg)", ep, 1.5e-2, 0.02); near("標準5 η_K (m)", (nw**3/ep)**0.25, 9.1e-5, 0.01)
near("標準5 1 km での温度 (K)", g*1.0/4.2e3, 2.3e-3, 0.02); near("標準5 大きな渦の速さ (m/s)", (ep*Hh)**(1/3), 0.31, 0.01)
near("標準5 実際の Re", 1.5*Hh/nw, 3.0e6, 1e-9); near("標準5 底の応力 (Pa)", rw*g*Hh*Sl, 20, 0.02)
Cb = g*Hh*Sl/1.5**2; near("標準5 C", Cb, 8.7e-3, 0.01); near("標準5 H=4 m の速さ", sqrt(g*4*Sl/Cb), 2.1, 0.02)
near("標準5 深さ2倍の水量の比", 2**1.5, 2.8, 0.02)

# ---------------- 標準6
s = sp.symbols("s", positive=True)
def bl(f, smax=1):
    I = sp.integrate(f*(1 - f), (s, 0, smax)); sl = sp.diff(f, s).subs(s, 0)
    return I, sl, sp.sqrt(2*sl/I), sp.sqrt(2*sl*I)
I, sl, cd, cD = bl(2*s - s**2)
ok("標準6 放物線 ∫f(1−f)=2/15、勾配2、δ=√30", I == sp.Rational(2, 15) and sl == 2 and sp.simplify(cd - sp.sqrt(30)) == 0)
near("標準6 √30", float(cd), 5.48, 0.001); near("標準6 99% の高さ", 0.9*float(cd), 4.9, 0.01); near("標準6 力の係数", float(cD), 0.73, 0.001)
zero("標準6 f(0.9)=0.99", (2*s - s**2).subs(s, sp.Rational(9, 10)) - sp.Rational(99, 100))
I, sl, cd, cD = bl(s); near("標準6 直線 δ", float(cd), 3.46, 0.002); near("標準6 直線 99%", 0.99*float(cd), 3.4, 0.01); near("標準6 直線 力の係数", float(cD), 0.58, 0.005)
ok("標準6 直線の ∫f(1−f)=1/6", I == sp.Rational(1, 6))
D1 = float(sp.sqrt(sp.Rational(8, 15)))*ra*5.0**2*sqrt(na*0.30/5.0); near("標準6 片面の力 (N/m)", D1, 0.021, 0.02)
near("標準6 両面 (N/m)", 2*D1, 0.042, 0.02); near("標準6 流れに垂直に立てた板 (N/m)", 2.0*0.5*ra*25*0.30, 9.0, 1e-9); near("標準6 比", 9.0/(2*D1), 2.2e2, 0.03)
near("標準6 前の半分の分け前", sqrt(0.5), 0.71, 0.005); near("標準6 速さ4倍で8倍", 4**1.5, 8, 1e-9)
near("標準6 √(8/15)=(2/15)√30", 2/15*sqrt(30), sqrt(8/15), 1e-9)
# 数値の答え 0.664 と 5.0（ブラジウスの方程式を数値で）
f0 = lambda c: rk4(lambda q, Y: np.array([Y[1], Y[2], -Y[0]*Y[2]/2]), [0, 0, c], 0, 10, 1000)
near("標準6 正確な計算の力の係数 0.664", 2*0.33206, 0.664, 0.001); near("標準6 その f'(∞)=1", f0(0.33206)[1], 1.0, 0.001)
near("標準6 その 99%（η=4.91）", rk4(lambda q, Y: np.array([Y[1], Y[2], -Y[0]*Y[2]/2]), [0, 0, 0.33206], 0, 4.91, 600)[1], 0.99, 0.001)

# ---------------- 標準7
Th, L7, Rr, Nn, Ff = sp.symbols("Theta ell R N F", positive=True)
ux, uy = -Th*y*z/L7, Th*x*z/L7
uvec = [ux, uy, sp.Integer(0)]
E7 = sp.Matrix(3, 3, lambda i, j: (sp.diff(uvec[i], xs[j]) + sp.diff(uvec[j], xs[i]))/2)
S7 = 2*mu*E7 + la*E7.trace()*sp.eye(3)
ok("標準7 体積が変わらない・力がつり合う", E7.trace() == 0 and all(sp.simplify(sum(sp.diff(S7[i, j], xs[j]) for j in range(3))) == 0 for i in range(3)))
ok("標準7 側面に力がはたらかない", sp.simplify(S7*sp.Matrix([x, y, 0])) == sp.zeros(3, 1))
zero("標準7 ずれの応力の大きさ μrΘ/ℓ", sp.sqrt(S7[0, 2]**2 + S7[1, 2]**2) - mu*Th/L7*sp.sqrt(x**2 + y**2))
Tq = sp.integrate(X*mu*Th*X/L7*2*sp.pi*X, (X, 0, a)); zero("標準7 トルク πμa⁴Θ/(2ℓ)", Tq - sp.pi*mu*a**4*Th/(2*L7))
Tsol = Ff*Rr*2*L7/(sp.pi*mu*a**4); kk = Ff/(Rr*Tsol.subs(L7, 2*sp.pi*Rr*Nn)); zero("標準7 k=μa⁴/(4NR³)", kk - mu*a**4/(4*Nn*Rr**3))
k7 = 7.8e10*(0.50e-3)**4/(4*20*(5.0e-3)**3); near("標準7 k (N/m)", k7, 4.9e2, 0.01)
l7 = 2*pi*5.0e-3*20; near("標準7 針金の長さ (m)", l7, 0.63, 0.01); ks = E_st*pi*(0.5e-3)**2/l7; near("標準7 まっすぐ引く (N/m)", ks, 2.5e5, 0.01)
near("標準7 比", ks/k7, 5.1e2, 0.01); near("標準7 比 2ER²/(μa²)", 2*E_st/7.8e10*100, ks/k7, 1e-6)
near("標準7 10 N でのふちの応力 (Pa)", 2*10*5.0e-3/(pi*(0.5e-3)**3), 2.5e8, 0.03); near("標準7 10 N での伸び (cm)", 100*10/k7, 2.1, 0.03)

# ---------------- 標準8
A8, l8, V8, c0 = 2.8e-4, 0.080, 7.5e-4, 343.0
fH = lambda V: c0/(2*pi)*sqrt(A8/(l8*V)); near("標準8 びんの音 (Hz)", fH(V8), 118, 0.005); near("標準8 波長 (m)", c0/fH(V8), 2.9, 0.01)
near("標準8 同じ高さの管 (Hz)", c0/(4*0.23), 373, 0.002); near("標準8 半分の水 (Hz)", fH(V8/2), 167, 0.005)
Ab, Lb = 5.0e-3, 0.15; near("標準8 胴の体積", Ab*Lb, V8, 1e-9)
fun = lambda q: tan(q*l8)*tan(q*Lb) - A8/Ab
lo, hi = 0.1, 8.0
for _ in range(100):
    mid = (lo + hi)/2
    lo, hi = (mid, hi) if fun(mid) < 0 else (lo, mid)
near("標準8 tan kℓ tan kL=A/A' の音 (Hz)", lo*c0/2/pi, 115, 0.005); near("標準8 近似とのずれ", fH(V8)/(lo*c0/2/pi) - 1, 0.022, 0.02)
kk8 = pi/2/(l8 + Lb); near("標準8 太さが同じなら tan·tan=1 → c/4(ℓ+L)", tan(kk8*l8)*tan(kk8*Lb), 1.0, 1e-9)
P8, V9, A9, x9, ga9, r0 = sp.symbols("P_0 V_b A_n xi gamma_a rho_0", positive=True)
zero("標準8 ω²=γp0A/(ρ0ℓV)=c²A/(ℓV)", (ga9*P8*A9/V9*A9)/(r0*A9*L7) - (ga9*P8/r0)*A9/(L7*V9))

# ---------------- 発展1
M1, U1, b1 = 2.0e5, 70.0, 47.0
Gm = M1*g/(ra*U1*b1); near("発展1 Γ (m²/s)", Gm, 5.0e2, 0.01); wd = Gm/(2*pi*b1); near("発展1 沈む速さ (m/s)", wd, 1.7, 0.02)
def vort(t_, Y, G=Gm):
    X_, Y_ = Y
    vx = vy = 0.0
    for (qx, qy, qg) in ((-X_, Y_, -G), (X_, -Y_, -G), (-X_, -Y_, G)):
        dx, dy = X_ - qx, Y_ - qy; r2 = dx*dx + dy*dy
        vx += -qg*dy/(2*pi*r2); vy += qg*dx/(2*pi*r2)
    return np.array([vx, vy])
Y0 = np.array([b1/2, 20*b1]); Y1 = rk4(vort, Y0, 0, 1200, 24000)
inv = lambda Y: 1/Y[0]**2 + 1/Y[1]**2
near("発展1 1/x²+1/y² が保たれる", inv(Y1), inv(Y0), 1e-6); ok("発展1 十分あとの高さ≒b/2", abs(Y1[1] - b1/2) < 0.1 and Y1[0] > 8*b1, f"x={Y1[0]:.0f} y={Y1[1]:.2f}")
near("発展1 十分あとの横の速さ＝沈む速さ", vort(0, Y1)[0], wd, 0.01); near("発展1 渦のいちばん低い高さ (m)", b1/2, 23.5, 1e-9)
xx, yy, Gs = sp.symbols("x_v y_v G", positive=True)
dxv = Gs/(4*sp.pi)*(1/yy - yy/(xx**2 + yy**2)); dyv = Gs/(4*sp.pi)*(-1/xx + xx/(xx**2 + yy**2))
zero("発展1 dy/dx=−y³/x³", dyv/dxv + yy**3/xx**3)
near("発展1 渦の真下の地面の風 (m/s)", Gm/(pi*b1/2), 6.7, 0.01); near("発展1 それは沈む速さの4倍", Gm/(pi*b1/2)/wd, 4, 1e-9)
near("発展1 x=y の点は高さ b/√2 (m)", b1/sqrt(2), 33, 0.01)

# ---------------- 発展2
o, kq, U2, g2, rh1, rh2, Aq = sp.symbols("omega k U g rho_1 rho_2 A", positive=True)
Bq = -sp.I*o*Aq/kq; Cq = sp.I*(o - kq*U2)*Aq/kq
rel = rh1*(-sp.I*o*Bq + g2*Aq) - rh2*(-sp.I*(o - kq*U2)*Cq + g2*Aq)
zero("発展2 分散関係 ρ1ω²+ρ2(ω−kU)²=gk(ρ1−ρ2)", rel*kq/Aq - (g2*kq*(rh1 - rh2) - rh1*o**2 - rh2*(o - kq*U2)**2))
disc = sp.expand((2*rh2*kq*U2)**2 - 4*(rh1 + rh2)*(rh2*kq**2*U2**2 - g2*kq*(rh1 - rh2)))
zero("発展2 判別式", disc/4 - ((rh1 + rh2)*(rh1 - rh2)*g2*kq - rh1*rh2*kq**2*U2**2))
wo = sp.Symbol("w_o")
roots = sp.solve(rh1*wo**2 + rh1*(wo - kq*U2)**2, wo); ok("発展2 ρ1=ρ2 で ω=(kU/2)(1±i)", set(sp.simplify(q/(kq*U2)) for q in roots) == {sp.Rational(1, 2) - sp.I/2, sp.Rational(1, 2) + sp.I/2})
kn = 2*pi/1.0; near("発展2 波長1 m の風 (m/s)", sqrt(g*(1e6 - 1.2**2)/(kn*1e3*1.2)), 36, 0.01)
near("発展2 波長1 m の水の波の速さ (m/s)", sqrt(g/kn), 1.25, 0.005)
near("発展2 風 10 m/s で育つのは波長 (cm) より短い波", 100*2*pi*1e3*1.2*100/(g*1e6), 7.7, 0.01)
near("発展2 波長1 m・U=1 m/s の境目の育つ時間 (s)", 1/(kn*1.0/2), 0.32, 0.01)

# ---------------- 発展3
G3, h3, V3 = sp.symbols("G h V", positive=True)
uq = G3/(2*et)*y*(h3 - y); zero("発展3 すき間の流量 Gh³/(12η)", sp.integrate(uq, (y, 0, h3)) - G3*h3**3/(12*et))
Gr = 6*et*X*V3/h3**3; dp = sp.integrate(Gr, (X, X, a)); dp = 3*et*V3*(a**2 - X**2)/h3**3
zero("発展3 圧力の下がり 3ηV(a²−r²)/h³", -sp.diff(dp, X) - Gr)
Fz = sp.integrate(dp*2*sp.pi*X, (X, 0, a)); zero("発展3 力 3πηVa⁴/(2h³)", Fz - 3*sp.pi*et*V3*a**4/(2*h3**3))
a3, h0, F3 = 4.0e-2, 1.0e-4, 1.0
T3 = 3*pi*ew*a3**4/(4*F3*h0**2); near("発展3 はがれる時間 (s)", T3, 0.60, 0.01); near("発展3 すき間1/10で (s)", T3*100, 60, 0.01)
V0 = 2*h0**3*F3/(3*pi*ew*a3**4); near("発展3 はじめの速さ (m/s)", V0, 8.3e-5, 0.01); near("発展3 ρVh/η", rw*V0*h0/ew, 8.3e-3, 0.01)
near("発展3 すき間が10倍になるまでの割合", 1 - 1/100, 0.99, 1e-9)
near("発展3 引く力の上限 πa²p0 (N)", pi*a3**2*p0, 5.1e2, 0.01)
near("発展3 ずらす力 (0.10 m/s, N)", ew*0.10*pi*a3**2/h0, 5.0e-3, 0.01); near("発展3 引く力 (0.10 m/s, N)", 3*pi*ew*0.10*a3**4/(2*h0**3), 1.2e3, 0.01)
near("発展3 比 3a²/(2h²)", 1.5*(a3/h0)**2, 2.4e5, 1e-6); near("発展3 流れの速さの比 rV/2h（ふち）", a3/(2*h0), 200, 1e-9)
zero("発展3 誤り：中心の圧力の下がり×面積は力の2倍", dp.subs(X, 0)*sp.pi*a**2 - 2*Fz)
near("発展3 おもり 0.30 kg・10 s 後のすき間 (mm)", 1e3/sqrt(1/h0**2 + 4*0.30*g*10/(3*pi*ew*a3**4)), 0.014, 0.03)

# ---------------- 発展4
Kw = 2.2e9; q4 = 2*Kw*10e-3/(E_st*1.0e-3); near("発展4 2KR/(Ed)", q4, 0.22, 1e-9)
c4 = sqrt(Kw/rw/(1 + q4)); near("発展4 管の中の速さ (m/s)", c4, 1.34e3, 0.005); near("発展4 管がかたいとき (m/s)", sqrt(Kw/rw), 1.48e3, 0.005)
near("発展4 圧力の跳び (Pa)", rw*c4*1.0, 1.3e6, 0.04); near("発展4 2L/c (s)", 2*20/c4, 0.030, 0.01); near("発展4 くり返し (Hz)", c4/80, 17, 0.02)
near("発展4 0.50 s で閉めると (Pa)", rw*20*1.0/0.50, 4.0e4, 1e-9); near("発展4 壁の周の応力 (Pa)", rw*c4*10e-3/1.0e-3, 1.3e7, 0.04)
rb, Eb, R4, d4 = 1.05e3, 5.0e5, 12e-3, 1.5e-3
near("発展4 動脈 2KR/(Ed)", 2*Kw*R4/(Eb*d4), 7.0e4, 0.01); ca = sqrt(Eb*d4/(2*rb*R4)); near("発展4 脈の速さ (m/s)", ca, 5.5, 0.01)
near("発展4 0.80 m の時間 (s)", 0.80/ca, 0.15, 0.03); near("発展4 E が4倍 (s)", 0.80/(2*ca), 0.073, 0.01)
near("発展4 圧力の山 ρcU (Pa)", rb*ca*0.80, 4.6e3, 0.01)
# 特性線で弁の圧力の列：+,−,+,−（1区切り 2L/c）
P_, seq = 1.0, []
fwd = 0.0
# 弁での反射は+1、水槽での反射は−1。右（弁）へ来る波が −1 倍ずつ
vals = [1.0]; inc = 1.0
for _ in range(3):
    inc = -inc; vals.append(vals[-1] + 2*inc)
ok("発展4 弁の圧力の列 +1,−1,+1,−1（単位 ρcU）", vals == [1.0, -1.0, 1.0, -1.0], str(vals))

# ---------------- 総合1
M, bb, cc, Us = 400.0, 16.0, 0.80, 28.0
W = M*g; Lp = W/bb; near("総合1 重さ (N)", W, 3.9e3, 0.01); near("総合1 1 m あたり (N/m)", Lp, 245, 0.002)
Gg = Lp/(ra*Us); near("総合1 Γ (m²/s)", Gg, 7.3, 0.002); al = degrees(math.asin(Lp/(pi*ra*Us**2*cc))); near("総合1 迎え角 (度)", al, 6.0, 0.01)
near("総合1 迎え角 12° までなら、いちばん遅い速さ (m/s)", sqrt(Lp/(pi*ra*cc*sin(radians(12)))), 20, 0.02); near("総合1 28 m/s での揚力係数 (sinα×2π)", Lp/(0.5*ra*Us**2*cc), 0.65, 0.01)
near("総合1 速さの比 U/c", Us/343, 0.082, 0.01); near("総合1 動圧 (Pa)", 0.5*ra*Us**2, 470, 0.002); near("総合1 密度の変化", 0.5*ra*Us**2/(1.4*p0), 3.3e-3, 0.01)
Re1 = Us*cc/na; near("総合1 Re", Re1, 1.5e6, 0.01); near("総合1 層流の限り (m)", 5e5*na/Us, 0.27, 0.01); near("総合1 そこの厚さ (mm)", 5e3*sqrt(na*(5e5*na/Us)/Us), 1.9, 0.01)
near("総合1 摩擦 層流 (N)", 0.5*ra*Us**2*cc*bb*2*1.328/sqrt(Re1), 13, 0.02); near("総合1 摩擦の係数 層流", 1.328/sqrt(Re1), 1.1e-3, 0.02)
near("総合1 摩擦 乱流 (N)", 0.5*ra*Us**2*cc*bb*2*4.3e-3, 52, 0.01); near("総合1 摩擦の係数 乱流の目安", 0.074/Re1**0.2, 4.3e-3, 0.01)
Ev = ra*Gg**2/(2*pi)*log((bb - 0.40)/0.40); near("総合1 1 m あたり残す渦のエネルギー (N)", Ev, 37, 0.01); near("総合1 ln 39", log(39), 3.66, 0.001)
near("総合1 楕円の揚力の分布の値 (N)（もう一歩）", 2*W**2/(pi*ra*Us**2*bb**2), 41, 0.01)
D28, Dv = 75.0, 37.0; Dt = D28 + Dv; near("総合1 合計 (N)", Dt, 112, 1e-9); near("総合1 滑空の比", W/Dt, 35, 0.01); near("総合1 沈む速さ (m/s)", Us*Dt/W, 0.80, 0.005)
near("総合1 高さ1000 m で (km)", W/Dt, 35, 0.01); near("総合1 失う仕事率 (kW)", Dt*Us/1e3, 3.1, 0.02)
Ub1 = Us*(Dv/D28)**0.25; near("総合1 いちばん抵抗の小さい速さ (m/s)", Ub1, 23.5, 0.005); near("総合1 そのときの抵抗 (N)", 2*sqrt(D28*Dv), 105, 0.01); near("総合1 √√(37/75)", (Dv/D28)**0.25, 0.838, 0.001); near("総合1 そのときの滑空の比", W/(2*sqrt(D28*Dv)), 37, 0.01)
Mr1 = Lp*8.0**2/2; near("総合1 根もとのモーメント (N·m)", Mr1, 7.8e3, 0.01); tk = Mr1/(0.060*0.10*1.0e8); near("総合1 帯の厚さ (mm)", 1e3*tk, 13, 0.01)
I1 = 2*0.060*tk*0.05**2; near("総合1 I (m⁴)", I1, 3.9e-6, 0.01); EI = 7.0e10*I1; near("総合1 先のたわみ (m)", Lp*8.0**4/(8*EI), 0.46, 0.01)
hq = sqrt(2*0.060*tk); near("総合1 同じ断面積の正方形の辺 (mm)", 1e3*hq, 40, 0.01); near("総合1 その I", hq**4/12, 2.1e-7, 0.03); near("総合1 I の比", I1/(hq**4/12), 19, 0.02); near("総合1 その最大の応力 (Pa)", Mr1*hq/2/(hq**4/12), 7.6e8, 0.02)
ex = D28*Us/(ra*Us*bb*0.10); near("総合1 後ろの空気の ε (W/kg)", ex, 39, 0.01); near("総合1 η_K (m)", (na**3/ex)**0.25, 9.6e-5, 0.01)
near("総合1 渦のエネルギーの式：線分の積分", ra*Gg/2*2*Gg/(2*pi)*log((bb-0.4)/0.4), Ev, 1e-9)

# ---------------- 総合2
Rt = sp.Function("R")(t); rq = sp.symbols("r_q", positive=True)
vr = Rt**2*sp.diff(Rt, t)/rq**2
zero("総合2 連続の式 (r²v)'=0", sp.diff(rq**2*vr, rq))
integ = sp.integrate(sp.expand((sp.diff(vr, t) + vr*sp.diff(vr, rq)).doit()), (rq, Rt, sp.oo))
zero("総合2 積分 RR''+3/2 R'²", integ - (Rt*sp.diff(Rt, t, 2) + sp.Rational(3, 2)*sp.diff(Rt, t)**2))
zero("総合2 粘性の応力 2η∂v/∂r=−4ηR'/R", 2*et*sp.diff(vr, rq).subs(rq, Rt) + 4*et*sp.diff(Rt, t)/Rt)
w0R = sqrt(3*1.4*p0/rw); near("総合2 ω0R0 (m/s)", w0R, 20.6, 0.002); near("総合2 f0R0 (m/s)", w0R/2/pi, 3.3, 0.01); near("総合2 1.0 mm の音 (kHz)", w0R/2/pi/1e-3/1e3, 3.3, 0.01); near("総合2 1.0 cm の音 (Hz)", w0R/2/pi/1e-2, 3.3e2, 0.01)
def rp(t_, Y): return np.array([Y[1], ((p0*(1e-3/Y[0])**4.2 - p0 - 4*ew*Y[1]/Y[0])/rw - 1.5*Y[1]**2)/Y[0]])
Tper = 2*pi*1e-3/w0R; Yp = rk4(rp, [1.001e-3, 0], 0, Tper, 2000); near("総合2 数値で1周期後に戻る", Yp[0], 1.001e-3, 2e-5)
near("総合2 粘性で減る割合（エネルギー）4ν/R0² (1/s)", 4*nw/1e-6, 4, 1e-9)
Wd = w0R**2/1e-3/1.5e3; near("総合2 音で減る割合 ω0²R0/c (1/s)", Wd, 2.8e2, 0.02); near("総合2 1/e まで (ms)", 1e3/Wd, 3.5, 0.01); near("総合2 その間の振動の回数 c/(2πω0R0)", 1.5e3/(2*pi*w0R), 12, 0.04)
xi, R0s, cs, w0s, rs2 = sp.symbols("xi R_0 c omega_0 r_o", positive=True)
Ps = rho*R0s**3*w0s**2*xi/rs2; Ws = 4*sp.pi*rs2**2*Ps**2/(2*rho*cs); Es = sp.Rational(1, 2)*4*sp.pi*rho*R0s**3*(R0s*w0s*xi)**2
zero("総合2 出る音の仕事率 2πρR0⁶ω⁴ξ²/c", Ws - 2*sp.pi*rho*R0s**6*w0s**4*xi**2/cs); zero("総合2 W/E=ω0²R0/c", Ws/Es - w0s**2*R0s/cs)
near("総合2 1 m 先の圧力 ξ=0.010 (Pa)", rw*1e-9*(w0R/1e-3)**2*0.010/1.0, 4.3, 0.02)
near("総合2 熱の伝わる長さ (mm)", 1e3*sqrt(2e-5*0.5*Tper), 0.055, 0.02); near("総合2 半周期 (s)", 0.5*Tper, 1.5e-4, 0.02)
Us2 = 2*rw*g*(20e-6)**2/(9*ew); near("総合2 20 μm の泡の速さ (m/s)", Us2, 8.7e-4, 0.01); near("総合2 Re", Us2*40e-6/nw, 0.035, 0.01); near("総合2 10 cm のぼる時間 (分)", 0.10/Us2/60, 1.9, 0.02)
near("総合2 1分に5 cm澄む → 泡の半径 (μm)", 1e6*sqrt(9*ew*(0.050/60)/(2*rw*g)), 20, 0.03)
near("総合2 1.0 mm にストークスを使うと (m/s)", 2*rw*g*1e-6/(9*ew), 2.2, 0.01); near("総合2 その Re", 2*rw*g*1e-6/(9*ew)*2e-3/nw, 4.4e3, 0.01)
vc = lambda q: sqrt(2*p0/(3*rw)*(q**3 - 1)); near("総合2 つぶれる泡 1/10 で (m/s)", vc(10), 2.6e2, 0.01); near("総合2 音速に着く半径の比", (1/(1 + 1.5e3**2*3*rw/(2*p0)))**(1/3), 0.031, 0.01)
zero("総合2 つぶれる泡 R'²=(2p/3ρ)(R0³/R³−1)", (sp.Rational(1, 2)*4*sp.pi*rho*X**3*(2*p/(3*rho)*(R0s**3/X**3 - 1))) - sp.Rational(4, 3)*sp.pi*p*(R0s**3 - X**3))
# つぶれる時間：∫dR/|R'|。x=1−u² で端の特異点を消す
q = np.linspace(0, 1, 20001)[1:-1]; 
uu_ = (np.arange(20000) + 0.5)/20000; xr = 1 - uu_**2
tc = np.sum(2*uu_/np.sqrt(1/xr**3 - 1))/20000*sqrt(1.5); near("総合2 つぶれる時間の係数", tc, 0.915, 0.002)
near("総合2 1.0 mm がつぶれる時間 (s)", 0.915*1e-3*sqrt(rw/p0), 9.1e-5, 0.01)

near("総合2 泡は音の波長より小さい ω0R0/c", w0R/1.5e3, 0.014, 0.02)
near("基本4 スプーンの側の速さ（1割ほど速い）", sqrt(1 + 2*dd/RR), 1.10, 0.01)
near("発展4 水槽の圧力は跳びより大きい", max(0, 2.0e6 - rw*c4), 0.66e6, 0.02)
near("発展4 圧力の跳び（気圧）", rw*c4/p0, 13, 0.03)
near("基本8 原子（0.1 nm）の何分の1", 1e-10/4.4e-12, 23, 0.02)
# ---------------- よくある誤り
near("誤り 基本4 (1/2)ρv² を使うと (Pa)", 0.5*rw*v*v, 500, 1e-9)
near("誤り 標準6 上へ抜ける運動量を忘れると δ の係数", float(sp.sqrt(4/(1 - sp.Rational(8, 15)))), 2.9, 0.02)
zero("誤り 標準6 ∫(1−f²)=7/15", sp.integrate(1 - (2*s - s**2)**2, (s, 0, 1)) - sp.Rational(7, 15))
wdx, wdy = 1/yy, -1/xx
zero("誤り 発展1 もう一方の渦の鏡の分を忘れると xy が一定", sp.simplify(wdx*yy + wdy*xx))
near("誤り 発展4 面積の割合を半径の割合とすると (m/s)", sqrt(Kw/rw/(1 + q4/2)), 1.41e3, 0.01)
near("誤り 標準3 泡に水の分を忘れると限りなく大きい（比で 1/0.001）", (1 - 0.0012)/0.0012, 832, 0.01)
near("誤り 総合2 温度一定とすると f0R0 (m/s)", sqrt(3*p0/rw)/2/pi, 2.8, 0.01)
near("誤り 標準5 斜面の重力でなく g で割ると平均 (m/s)", g*4/(3*nw), 1.3e7, 0.01)

# ---------------- 本編・目次の合計
ti = {"基本": [15, 20, 15, 15, 15, 15, 15, 20, 15, 20, 15], "標準": [35, 35, 40, 30, 35, 40, 40, 35], "発展": [80, 85, 75, 85], "総合": [110, 105]}
ok("目安の合計 1010分", sum(map(sum, ti.values())) == 1010, str({k_: sum(v_) for k_, v_ in ti.items()})); ok("25問", sum(map(len, ti.values())) == 25)

# ---------------- 読み物
near("読み物 第1章 葉の加速度 (m/s²)", (2.0**2 - 1.0**2)/(2*10), 0.15, 1e-9)
near("読み物 第1章 μm の箱の分子", 2.45e25*1e-18, 2.5e7, 0.03)
near("読み物 第2章 1→3 m/s の圧力の差 (Pa)", 0.5*rw*(9 - 1), 4.0e3, 1e-9); near("読み物 第2章 水の高さ (cm)", 100*4.0e3/(rw*g), 41, 0.01)
near("読み物 第2章 深さ10 m (Pa)", rw*g*10, 9.8e4, 0.01)
Gr3 = pi*1.5*50*sin(radians(4)); near("読み物 第3章 Γ", Gr3, 16.4, 0.005); near("読み物 第3章 上下の速さの差 (m/s)", Gr3/1.5, 11, 0.01); near("読み物 第3章 揚力 (N)", ra*50*Gr3*11, 1.1e4, 0.02)
near("読み物 第3章 支える質量 (kg)", ra*50*Gr3*11/g, 1.1e3, 0.01)
near("読み物 第4章 水1 s (mm)", 1e3*sqrt(nw), 1.0, 1e-9); near("読み物 第4章 100 s (mm)", 1e3*sqrt(nw*100), 10, 1e-9); near("読み物 第4章 板 30 cm (mm)", 5e3*sqrt(na*0.30/5.0), 4.7, 0.01)
near("読み物 第4章 細菌の Re", 20e-6*2e-6/nw, 4e-5, 1e-9); near("読み物 第4章 ボールの Re", 40*0.07/na, 2e5, 0.1)
near("読み物 第5章 半分の渦の速さ", 0.5**(1/3), 0.79, 0.01); near("読み物 第5章 ひと回りの時間", 0.5**(2/3), 0.63, 0.001); near("読み物 第5章 足した和", 1/(1 - 0.5**(2/3)), 2.7, 0.001)
near("読み物 第5章 扇風機 ε", 1.0/0.5, 2, 1e-9); near("読み物 第5章 η_K (mm)", 1e3*(na**3/2)**0.25, 0.20, 0.02)
near("読み物 第6章 空気 (m/s)", sqrt(1.4*p0/1.204), 343, 0.002); near("読み物 第6章 熱が移るなら (m/s)", sqrt(p0/1.204), 290, 0.002)
near("読み物 第6章 鋼の縦波 (km/s)", sqrt(E_st*Mr(0.29)/r_st)/1e3, 5.8, 0.01); near("読み物 第6章 鋼の横波 (km/s)", sqrt(7.75e10/r_st)/1e3, 3.1, 0.02)
near("読み物 第6章 震源まで (km)", 10/(1/3.5 - 1/6.0), 84, 1e-3); near("読み物 第6章 大きな声の空気の速さ (mm/s)", 1e3/(1.204*343), 2.4, 0.01); near("読み物 第6章 変位 (μm)", 1e6/(1.204*343)/(2000*pi), 0.39, 0.02)
near("読み物 第6章 1.0 Pa は気圧の何分の1", 1/p0, 1.0e-5, 0.02)

print("NG", NG, "件")
sys.exit(1 if NG else 0)
