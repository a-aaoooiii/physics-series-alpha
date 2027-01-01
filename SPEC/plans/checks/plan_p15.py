#!/usr/bin/env python3
"""問題集 第15巻・読み物 第15巻の目次案の検算。
ねらいに書いた式と数値を、1つずつ SymPy か数値で確かめる（なるべく、ねらいとは別の道で）。
使い方: python3 -I /tmp/plans/checks/plan_p15.py   （1行でも NG なら終了コード1）"""
import sys
import numpy as np
import sympy as sp
from scipy.integrate import quad, dblquad, tplquad, solve_ivp
from scipy.optimize import brentq

ok = True


def check(name, cond):
    global ok
    res = bool(cond)
    ok &= res
    print(("OK  " if res else "NG  ") + name)


def near(a, b, rel=1e-6, abs_=1e-12):
    return abs(a - b) <= max(rel * max(abs(a), abs(b)), abs_)


def zero(e):
    return sp.simplify(e) == 0


x, y, z, t = sp.symbols("x y z t", real=True)
s, r, a, b, h, R = sp.symbols("s r a b h R", positive=True)
phi, th = sp.symbols("phi theta", real=True)
XYZ = (x, y, z)


def V(*c):
    return sp.Matrix(c)


def div(A):
    return sum(sp.diff(A[i], XYZ[i]) for i in range(3))


def grad(f):
    return V(*[sp.diff(f, q) for q in XYZ])


def lap(f):
    return sum(sp.diff(f, q, 2) for q in XYZ)


rr = sp.sqrt(x**2 + y**2 + z**2)

# ───────── 基本1 転がる車輪の速度の場 ─────────
V0, om, Rw = sp.symbols("V0 omega R_w", positive=True)
v = V(om * Rw + om * y, -om * x, 0)
check("基本1 接点 (0,-R) で速度0", v.subs({x: 0, y: -Rw}) == V(0, 0, 0))
check("基本1 上端 (0,R) で (2V,0)、前 (R,0) で (V,-V)、大きさ √2 V",
      v.subs({x: 0, y: Rw}) == V(2 * om * Rw, 0, 0) and v.subs({x: Rw, y: 0}) == V(om * Rw, -om * Rw, 0)
      and zero(sp.sqrt((om * Rw)**2 * 2) - sp.sqrt(2) * om * Rw))
check("基本1 流線：(x, y+R) と v が垂直 → 接点を中心とする円", zero(v.dot(V(x, y + Rw, 0))))
c1 = V(s * sp.sin(t), -Rw + s * sp.cos(t), 0)   # 接点のまわりの円（時計回り）
check("基本1 円 (R0 sin t, -R+R0 cos t) の接線 × ω = その点の場",
      sp.simplify(c1.diff(t) * om - v.subs({x: c1[0], y: c1[1]}, simultaneous=True)) == sp.zeros(3, 1))
check("基本1 一般：大きさは ω×(接点からの距離)", zero(v.dot(v) - om**2 * (x**2 + (y + Rw)**2)))
# ふちの点の道すじは円でない：接点から離れたあと、床に戻るまでに 2πR 進む
xc = lambda T: T - np.sin(T)
yc = lambda T: 1 - np.cos(T)
check("基本1 ふちの点の通り道：1周まわるあいだに 2πR 進み、高さは最大 2R（円ではない）",
      near(xc(2 * np.pi), 2 * np.pi) and near(max(yc(np.linspace(0, 2 * np.pi, 2001))), 2.0))

# ───────── 基本2 日なたの家 ─────────
d = V(-sp.Rational(4, 5), 0, -sp.Rational(3, 5))
faces = {"東の屋根": (V(sp.Rational(3, 5), 0, sp.Rational(4, 5)), 50), "西の屋根": (V(-sp.Rational(3, 5), 0, sp.Rational(4, 5)), 50),
         "東の壁": (V(1, 0, 0), 30), "西の壁": (V(-1, 0, 0), 30), "床": (V(0, 0, -1), 80), "南": (V(0, -1, 0), 1), "北": (V(0, 1, 0), 1)}
F = {k: d.dot(n) * A for k, (n, A) in faces.items()}
check("基本2 流束÷I：東の屋根 -48、西の屋根 0、東の壁 -24、西の壁 +24、床 +48（m²）",
      [F[k] for k in ("東の屋根", "西の屋根", "東の壁", "西の壁", "床", "南", "北")] == [-48, 0, -24, 24, 48, 0, 0])
check("基本2 正味は0", sum(F.values()) == 0)
check("基本2 屋根の斜面の長さ √(4²+3²) = 5 m、面積 50 m²", sp.sqrt(16 + 9) == 5)
check("基本2 受ける光 72 m² × 1000 W/m² = 72 kW", (48 + 24) * 1000 == 72000)
tip = 4 - 6 * sp.Rational(4, 3)
eave = 0 - 3 * sp.Rational(4, 3)
check("基本2 影は西の壁から 4 m 先まで（棟の影も軒の影も同じ所）", tip == -4 and eave == -4)
check("基本2 地面の影 12×10 = 120 m²、×(3/5) = 72 m² で一致", sp.Rational(3, 5) * 120 == 72)

# ───────── 基本3 ふくらむ生地 ─────────
al, be, ga = sp.symbols("alpha beta gamma", real=True)
dt = sp.symbols("dt", real=True)
vol = (1 + al * dt) * (1 + be * dt) * (1 + ga * dt)
check("基本3 (1/V)dV/dt = α+β+γ = div v", zero(sp.diff(vol, dt).subs(dt, 0) - (al + be + ga)) and zero(div(V(al * x, be * y, ga * z)) - (al + be + ga)))
check("基本3 押す速さ γ=-0.10/s なら α=β=0.05/s", near(0.05 + 0.05 - 0.10, 0, abs_=1e-15))
t_half = np.log(2) / 0.10
check("基本3 厚さが半分になるまで 6.9 s、そのとき横幅は √2 倍、体積は1倍",
      near(t_half, 6.9, rel=0.006) and near(np.exp(0.05 * t_half), np.sqrt(2)) and near(np.exp(0.05 * t_half)**2 * 0.5, 1))
check("基本3 焼くとき div v = 3.0e-4 /s：体積2倍まで 2.3e3 s（約39分）、各辺 1.26 倍",
      near(np.log(2) / 3.0e-4, 2310, rel=1e-3) and near(2310 / 60, 38.5) and near(2**(1 / 3), 1.26, rel=1e-3))

# ───────── 基本4 錐の 1/3 ─────────
check("基本4 div r = 3", div(V(x, y, z)) == 3)
# 四角錐（頂点 原点、底面 z=h の正方形 |x|,|y| ≤ w）の側面で r·n = 0
w = sp.symbols("w", positive=True)
p1, p2 = V(w, -w, h), V(w, w, h)
n1 = p1.cross(p2)
lam, mu = sp.symbols("lambda mu", real=True)
check("基本4 側面（頂点を通る平面）の上で r·n = 0", zero((lam * p1 + mu * p2).dot(n1)))
check("基本4 四角錐の体積（薄い板の和）= S h/3", zero(sp.integrate((2 * w * z / h)**2, (z, 0, h)) - (2 * w)**2 * h / 3))
check("基本4 内接球の半径 ρ の多面体 V = ρS/3：立方体（一辺 2ρ、S=24ρ²）で 8ρ³", R * 24 * R**2 / 3 == 8 * R**3)
check("基本4 球：R·4πR²/3 = 4πR³/3", zero(R * 4 * sp.pi * R**2 / 3 - sp.Rational(4, 3) * sp.pi * R**3))
check("基本4 平面の三角形：div(x,y) = 2 → 底辺×高さ/2", sp.diff(x, x) + sp.diff(y, y) == 2)

# ───────── 基本5 斜めに切った管 ─────────
k = sp.symbols("k", positive=True)
rv = V(s * sp.cos(phi), s * sp.sin(phi), k * s * sp.cos(phi))
cr = sp.simplify(rv.diff(s).cross(rv.diff(phi)))
check("基本5 r_s × r_φ = (-ks, 0, s)", sp.simplify(cr - V(-k * s, 0, s)) == sp.zeros(3, 1))
area = sp.integrate(sp.integrate(s * sp.sqrt(1 + k**2), (s, 0, a)), (phi, 0, 2 * sp.pi))
check("基本5 切り口の面積 πa²√(1+k²)、だ円の公式 π·a·a√(1+k²) と一致", zero(area - sp.pi * a**2 * sp.sqrt(1 + k**2)))
v0 = sp.symbols("v_0", positive=True)
fl = sp.integrate(sp.integrate(v0 * (1 - s**2 / a**2) * cr[2], (s, 0, a)), (phi, 0, 2 * sp.pi))
check("基本5 流束 πa²v0/2（k によらない）、一様な流れなら πa²v0",
      zero(fl - sp.pi * a**2 * v0 / 2) and zero(sp.integrate(sp.integrate(v0 * cr[2], (s, 0, a)), (phi, 0, 2 * sp.pi)) - sp.pi * a**2 * v0))
check("基本5 k=√3 なら面積は2倍、面に垂直な成分は半分", sp.sqrt(1 + 3) == 2 and zero((cr[2] / sp.sqrt(cr.dot(cr))).subs(k, sp.sqrt(3)) - sp.Rational(1, 2)))

# ───────── 基本6 流束のグラフ ─────────
K = sp.symbols("K", positive=True)
f1, f2, f3 = K * (r - a) / r**2, K * a / r**2, K * (4 * a - r) / r**2
sdiv = lambda f: sp.simplify(sp.diff(r**2 * f, r) / r**2)
check("基本6 発散：a<r<2a で K/r²、2a<r<3a で 0、3a<r<4a で -K/r²", zero(sdiv(f1) - K / r**2) and sdiv(f2) == 0 and zero(sdiv(f3) + K / r**2))
check("基本6 f は r=2a, 3a でつながる：K/(4a)、K/(9a)", zero(f1.subs(r, 2 * a) - f2.subs(r, 2 * a)) and zero(f2.subs(r, 2 * a) - K / (4 * a))
      and zero(f2.subs(r, 3 * a) - f3.subs(r, 3 * a)) and zero(f2.subs(r, 3 * a) - K / (9 * a)))
check("基本6 f の最大は r=2a（左からも右からも：2a で (r-a)/r² の傾きは0、その先は減る）",
      zero(sp.diff(f1, r).subs(r, 2 * a)) and all(sp.diff(f1, r).subs({r: q * a}).subs({a: 1, K: 1}) > 0 for q in (sp.Rational(11, 10), sp.Rational(3, 2), sp.Rational(19, 10))))
check("基本6 湧き出しの合計 4πKa、吸い込みの合計 -4πKa",
      zero(sp.integrate(K / r**2 * 4 * sp.pi * r**2, (r, a, 2 * a)) - 4 * sp.pi * K * a) and zero(sp.integrate(-K / r**2 * 4 * sp.pi * r**2, (r, 3 * a, 4 * a)) + 4 * sp.pi * K * a))

# ───────── 基本7 円板に届く光 ─────────
Om = lambda A_, D_: quad(lambda q: 2 * np.pi * q * D_ / (q * q + D_ * D_)**1.5, 0, A_)[0]
check("基本7 円板を直接足した立体角 = 2π(1 - d/√(a²+d²))", all(near(Om(A_, D_), 2 * np.pi * (1 - D_ / np.hypot(A_, D_)), rel=1e-8) for A_, D_ in ((3, 4), (1, 5), (7, 2))))
check("基本7 球の帽子の面積 ∫∫R² sinθ = 2πR²(1-cosθ0)", zero(sp.integrate(R**2 * sp.sin(th), (th, 0, phi)) * 2 * sp.pi - 2 * sp.pi * R**2 * (1 - sp.cos(phi))))
check("基本7 a=30 cm, d=40 cm：cos=0.80、割合 0.10", near(0.4 / np.hypot(0.3, 0.4), 0.8) and near((1 - 0.8) / 2, 0.10))
check("基本7 d→0 で 1/2、d≫a で a²/(4d²)（a/d=0.1 で 0.00248 と 0.0025）",
      near((1 - 1e-9) / 2, 0.5, rel=1e-6) and near((1 - 1 / np.sqrt(1.01)) / 2, 0.0025, rel=0.01))

# ───────── 基本8 球対称な調和関数 ─────────
f = sp.Function("f")
lhs = sp.diff(r**2 * sp.diff(f(r), r), r) / r**2
check("基本8 (1/r²)(r² f')' = (1/r)(r f)''（第11巻の形と同じ）", zero(lhs - sp.diff(r * f(r), r, 2) / r))
g = sp.exp(-rr) * rr**2     # 別の関数で、デカルト座標の直接計算と比べる
pt = {x: 0.3, y: -0.7, z: 1.1}
rval = float(rr.subs(pt))
check("基本8 ∇²f = (1/r²)(r² f')' をデカルト座標で確かめる（f = r²e^{-r}）",
      near(float(lap(g).subs(pt)), float((sp.diff(r**2 * sp.diff(sp.exp(-r) * r**2, r), r) / r**2).subs(r, rval)), rel=1e-9))
A_, B_ = sp.symbols("A B", real=True)
check("基本8 球：A+B/r、円筒：A+B ln s、平面：A+Bz が調和",
      zero(sp.diff(r**2 * sp.diff(A_ + B_ / r, r), r)) and zero(sp.diff(s * sp.diff(A_ + B_ * sp.log(s), s), s)) and sp.diff(A_ + B_ * z, z, 2) == 0)
check("基本8 まん中 1.5a の温度（内1、外0）：平面 1/2、円筒 0.42（0.29/0.69 でも 0.42）、球殻 1/3",
      round(np.log(2 / 1.5) / np.log(2), 2) == 0.42 and round(0.29 / 0.69, 2) == 0.42 and sp.Rational(2, 3) - sp.Rational(1, 2) == sp.Rational(1, 6) and sp.Rational(1, 6) / sp.Rational(1, 2) == sp.Rational(1, 3))

# ───────── 基本9 渋滞の最後尾 ─────────
check("基本9 流れ 20台/km × 60 km/h = 1200台/h、最後尾の速さ (0-1200)/(120-20) = -12 km/h", 20 * 60 == 1200 and (0 - 1200) / (120 - 20) == -12)
check("基本9 5分で列は 1.0 km のびる", near(12 * 5 / 60, 1.0))
check("基本9 数え直し：5分間に来た100台 + もともと区間にいた20台 = 列に加わった120台", 1200 * 5 / 60 + 20 * 1.0 == 120 * 1.0)

# ───────── 基本10 温度の山 ─────────
sg, Am, D = sp.symbols("sigma A_m D", positive=True)
T = Am * sp.exp(-x**2 / (2 * sg**2))
check("基本10 ∂²T/∂x² = A(x²-σ²)/σ⁴ e^{-x²/2σ²}（境目は x=±σ）", zero(sp.diff(T, x, 2) - Am * (x**2 - sg**2) / sg**4 * sp.exp(-x**2 / (2 * sg**2))))
check("基本10 熱の流れがいちばん強いのは x=±σ、いちばん速く温まるのは x=±√3σ",
      zero(sp.diff(T, x, 2).subs(x, sg)) and zero(sp.diff(T, x, 3).subs(x, sp.sqrt(3) * sg)))
check("基本10 A=40 K, σ=1.0 cm, D=2.0e-5：頂上 -8.0 K/s、±√3σ で +3.6 K/s（e^{-3/2}=0.223）", near(-2.0e-5 * 40 / 1e-4, -8.0) and round(2.0e-5 * 2 * 40 / 1e-4 * np.exp(-1.5), 1) == 3.6 and round(16 * 0.223, 1) == 3.6 and round(np.exp(-1.5), 3) == 0.223)
check("基本10 熱の合計は変わらない（∫∂²T/∂x² dx = 0）", zero(sp.integrate(sp.diff(T, x, 2), (x, -sp.oo, sp.oo))))

# ───────── 標準1 細くなる管 ─────────
L = sp.symbols("L", positive=True)
A1 = V(-v0 * x / (2 * L), -v0 * y / (2 * L), v0 * (1 + z / L))
check("標準1 v = -(v0 s/2L)ŝ + v0(1+z/L)e_z の発散は0", zero(div(A1)))
check("標準1 軸対称な式：(1/s)d(s g)/ds + v0/L = 0", zero(sp.diff(s * (-v0 * s / (2 * L)), s) / s + v0 / L))
wall = a / sp.sqrt(1 + z / L)
check("標準1 壁 b(z)=a/√(1+z/L) が流線（db/dz = v_s/v_z）", zero(sp.diff(wall, z) - (-v0 * wall / (2 * L)) / (v0 * (1 + z / L))))
check("標準1 断面積×速さ = πa²v0 で一定", zero(sp.pi * wall**2 * v0 * (1 + z / L) - sp.pi * a**2 * v0))
check("標準1 軸の上の加速度 v dv/dz = (v0²/L)(1+z/L)", zero(v0 * (1 + z / L) * sp.diff(v0 * (1 + z / L), z) - v0**2 / L * (1 + z / L)))
check("標準1 a=2.0cm, L=10cm, v0=1.0：z=30cm で半径1.0cm・速さ4.0m/s、加速度 10→40 m/s²、時間 (L/v0)ln4 = 0.14 s",
      near(2.0 / np.sqrt(4), 1.0) and near(1.0 / 0.1, 10) and near(1.0 / 0.1 * 4, 40) and near(quad(lambda q: 1 / (1 + q / 0.1), 0, 0.3)[0], 0.14, rel=0.012) and near(0.1 * np.log(4), quad(lambda q: 1 / (1 + q / 0.1), 0, 0.3)[0]))

# ───────── 標準2 相空間の流れ ─────────
q, p, m, bb, cc, oo_ = sp.symbols("q p m b_r c_r omega_0", real=True)
U = sp.Function("U")
H = p**2 / (2 * m) + U(q)
check("標準2 div(∂H/∂p, -∂H/∂q) = 0、流れは H の等高線に沿う（v·∇H=0）",
      zero(sp.diff(sp.diff(H, p), q) - sp.diff(sp.diff(H, q), p)) and zero(sp.diff(H, p) * sp.diff(H, q) - sp.diff(H, q) * sp.diff(H, p)))
rho = sp.Function("rho")(q, p, t)
vq, vp = p / m, -sp.diff(U(q), q)
check("標準2 連続の式 → ∂ρ/∂t + v·∇ρ = 0",
      zero(sp.diff(rho * vq, q) + sp.diff(rho * vp, p) - (vq * sp.diff(rho, q) + vp * sp.diff(rho, p))))
check("標準2 抵抗 -bp/m：div = -b/m、密度が2倍になる時間 (m/b)ln2", zero(sp.diff(vp - bb * p / m, p) + bb / m) and near(np.exp(0.3 * np.log(2) / 0.3), 2))
P = sp.symbols("P", positive=True)
check("標準2 抵抗 -c p|p|：div = -2c|p|", zero(sp.diff(-cc * P * P, P) + 2 * cc * P) and zero(sp.diff(cc * (-P) * (-P), P) - 2 * cc * P))
# 数値：減衰振動の点の集まりの面積が e^{-bt/m} で縮む（m=1, ω=2, b=0.3, t=3）
def flow(st, T_=3.0, br=0.3):
    return solve_ivp(lambda _, u: [u[1], -4 * u[0] - br * u[1]], (0, T_), st, rtol=1e-10, atol=1e-12).y[:, -1]
o_, e1, e2 = flow([1, 0]), flow([1.1, 0]), flow([1, 0.1])
check("標準2 点の集まりの面積は e^{-bt/m} 倍（数値で追って確かめ）", near(np.linalg.det(np.array([e1 - o_, e2 - o_])) / 0.01, np.exp(-0.9), rel=1e-6))

# ───────── 標準3 底に貼りついた半球 ─────────
rhow, gg, p0, Hd = 1.0e3, 9.8, 1.0e5, 2.0
aa = 0.30
Fz = -dblquad(lambda T_, f_: (p0 + rhow * gg * (Hd - aa * np.cos(T_))) * np.cos(T_) * aa**2 * np.sin(T_), 0, 2 * np.pi, 0, np.pi / 2)[0]
form = -np.pi * aa**2 * (p0 + rhow * gg * Hd) + 2 / 3 * np.pi * aa**3 * rhow * gg
check("標準3 F_z = -πa²(p0+ρgH) + (2/3)πa³ρg（面積分と一致）", near(Fz, form, rel=1e-9))
check("標準3 底の圧力 1.196e5 Pa、×πa² = 3.38e4 N、半球の浮力 5.5e2 N、合計 -3.3e4 N（約 3.4 t の重さ）",
      near(p0 + rhow * gg * Hd, 1.196e5) and near(np.pi * aa**2 * 1.196e5, 3.38e4, rel=2e-3) and near(2 / 3 * np.pi * aa**3 * rhow * gg, 5.5e2, rel=0.01) and near(Fz, -3.3e4, rel=0.01) and near(-Fz / gg, 3.4e3, rel=0.005))

# ───────── 標準4 ドーナツ ─────────
rt = V((a + b * sp.cos(th)) * sp.cos(phi), (a + b * sp.cos(th)) * sp.sin(phi), b * sp.sin(th))
ct = sp.simplify(rt.diff(phi).cross(rt.diff(th)))
nout = V(sp.cos(th) * sp.cos(phi), sp.cos(th) * sp.sin(phi), sp.sin(th))
check("標準4 r_φ × r_θ = b(a+b cosθ) × 外向きの単位ベクトル", sp.simplify(ct - b * (a + b * sp.cos(th)) * nout) == sp.zeros(3, 1))
dS = b * (a + b * sp.cos(th))
S_all = sp.integrate(dS, (th, 0, 2 * sp.pi)) * 2 * sp.pi
check("標準4 表面積 4π²ab", zero(S_all - 4 * sp.pi**2 * a * b))
Vz = sp.integrate(sp.expand(b * sp.sin(th) * sp.sin(th) * dS), (th, 0, 2 * sp.pi)) * 2 * sp.pi
Vr = sp.integrate(sp.expand(sp.simplify(rt.dot(nout)) * dS), (th, 0, 2 * sp.pi)) * 2 * sp.pi / 3
check("標準4 体積 2π²ab²（A=(0,0,z) でも A=r/3 でも）", zero(Vz - 2 * sp.pi**2 * a * b**2) and zero(sp.simplify(Vr - 2 * sp.pi**2 * a * b**2)))
check("標準4 輪切り：高さ z の円環の面積 4πa√(b²-z²) の積分でも 2π²ab²", near(quad(lambda q_: 4 * np.pi * 3 * np.sqrt(1 - q_ * q_), -1, 1)[0], 2 * np.pi**2 * 3, rel=1e-6))
So = sp.integrate(dS, (th, -sp.pi / 2, sp.pi / 2)) * 2 * sp.pi
Si = sp.integrate(dS, (th, sp.pi / 2, 3 * sp.pi / 2)) * 2 * sp.pi
check("標準4 外側半分 2πb(πa+2b)、内側半分 2πb(πa-2b)、a=2b で比 (π+1)/(π-1) = 1.93",
      zero(So - 2 * sp.pi * b * (sp.pi * a + 2 * b)) and zero(Si - 2 * sp.pi * b * (sp.pi * a - 2 * b)) and near((np.pi + 1) / (np.pi - 1), 1.93, rel=3e-3))

# ───────── 標準5 器の形 ─────────
alp, c0 = sp.symbols("alpha_v c_0", positive=True)
A5 = V(alp * x * z, alp * y * z, -alp * z**2)
check("標準5 v = α(xz, yz, -z²) の発散は0、床 z=0 で v=0", zero(div(A5)) and A5.subs(z, 0) == V(0, 0, 0))
bowl = V(s * sp.cos(phi), s * sp.sin(phi), h * s**2 / a**2)
nb = sp.simplify(bowl.diff(phi).cross(bowl.diff(s)))   # 器の外（下）向き
sub = {x: bowl[0], y: bowl[1], z: bowl[2]}
integrand = sp.simplify(A5.subs(sub, simultaneous=True).dot(nb))
check("標準5 放物面での被積分関数 3αh²s⁵/a⁴", zero(integrand - 3 * alp * h**2 * s**5 / a**4))
out = sp.integrate(sp.integrate(integrand, (s, 0, a)), (phi, 0, 2 * sp.pi))
check("標準5 放物面から出る量 παh²a² = 口の円板から入る量", zero(out - sp.pi * alp * h**2 * a**2))
A5b = A5 + V(0, 0, c0 * z)
out2 = sp.integrate(sp.simplify(sp.integrate(sp.simplify(A5b.subs(sub, simultaneous=True).dot(nb)), (s, 0, a))), (phi, 0, 2 * sp.pi))
check("標準5 (0,0,cz) を足す：放物面 πa²h(αh - c/2)", zero(out2 - sp.pi * a**2 * h * (alp * h - c0 / 2)))
cone = V(s * sp.cos(phi), s * sp.sin(phi), h * s / a)
nc = sp.simplify(cone.diff(phi).cross(cone.diff(s)))
subc = {x: cone[0], y: cone[1], z: cone[2]}
out3 = sp.integrate(sp.simplify(sp.integrate(sp.simplify(A5b.subs(subc, simultaneous=True).dot(nc)), (s, 0, a))), (phi, 0, 2 * sp.pi))
check("標準5 (0,0,cz) を足すと口から入る量は πa²(αh²-ch)、出る量との差は c×体積（放物面 πa²h/2、円錐 πa²h/3）",
      zero(out2 - sp.pi * a**2 * (alp * h**2 - c0 * h) - c0 * sp.pi * a**2 * h / 2) and zero(out3 - sp.pi * a**2 * (alp * h**2 - c0 * h) - c0 * sp.pi * a**2 * h / 3)
      and zero(sp.integrate(sp.pi * a**2 * z / h, (z, 0, h)) - sp.pi * a**2 * h / 2))
check("標準5 円錐の器 πa²h(αh - 2c/3)（差は体積 πa²h/2 と πa²h/3 の差から）", zero(out3 - sp.pi * a**2 * h * (alp * h - 2 * c0 / 3)))

# ───────── 標準6 太陽風 ─────────
n_, v_, r_, m_ = 5.0e6, 4.0e5, 1.5e11, 1.7e-27
Mdot = 4 * np.pi * r_**2 * n_ * v_ * m_
check("標準6 1秒に失う質量 9.6e8 kg/s", near(Mdot, 9.6e8, rel=0.005))
check("標準6 46億年（1.45e17 s）で 1.4e26 kg、太陽 2.0e30 kg の 7e-5 倍", near(Mdot * 1.45e17, 1.4e26, rel=0.01) and near(Mdot * 1.45e17 / 2.0e30, 7e-5, rel=0.01))
vv = sp.symbols("v_inf", positive=True)
C = sp.symbols("C", positive=True)
check("標準6 速さ一定：div v = 2v/r、div(n v) = 0（n = C/r²）", zero(sdiv(vv) - 2 * vv / r) and sdiv(C / r**2 * vv) == 0)
check("標準6 地球のところで div v = 5.3e-6 /s（1日で 0.46）", near(2 * v_ / r_, 5.3e-6, rel=0.01) and near(2 * v_ / r_ * 86400, 0.46, rel=0.005))
check("標準6 かたまりを追う：dn/dt = v dn/dr = -n div v", zero(vv * sp.diff(C / r**2, r) + C / r**2 * 2 * vv / r))
r0 = sp.symbols("r_0", positive=True)
vac = vv * (1 - r0 / r)
check("標準6 v = v∞(1-r0/r)：div v = v∞(2r-r0)/r²、n = C/(r(r-r0)) で div(nv)=0、2r0→4r0 で n は 1/6（1/r² なら 1/4）", zero(sdiv(vac) - vv * (2 * r - r0) / r**2) and zero(sdiv(C / (r * (r - r0)) * vac)) and sp.Rational(2 * 1, 4 * 3) == sp.Rational(1, 6))

# ───────── 標準7 霧の中の街灯 ─────────
mu_, Pw = sp.symbols("mu P_w", positive=True)
fj = Pw * sp.exp(-mu_ * r) / (4 * sp.pi * r**2)
check("標準7 I(r)=4πr² f が dI/dr = -μI を満たし、div j = -μ f（r>0）", zero(sp.diff(4 * sp.pi * r**2 * fj, r) + mu_ * 4 * sp.pi * r**2 * fj) and zero(sdiv(fj) + mu_ * fj))
check("標準7 吸われる量の合計 ∫μ f 4πr² dr = P", zero(sp.integrate(mu_ * fj * 4 * sp.pi * r**2, (r, 0, sp.oo)) - Pw))
check("標準7 半径 R の球面：P - ∫_0^R μ f 4πr²dr = P e^{-μR}", zero(Pw - sp.integrate(mu_ * fj * 4 * sp.pi * r**2, (r, 0, R)) - Pw * sp.exp(-mu_ * R)))
check("標準7 μ=0.020 /m：半分になる距離 35 m、2/μ = 100 m、50 m と 100 m の明るさの比 0.092（霧なしは 0.25）",
      near(np.log(2) / 0.020, 35, rel=0.012) and near(2 / 0.020, 100) and near(0.25 * np.exp(-1), 0.092, rel=2e-3) and round(np.exp(-1), 3) == 0.368)
check("標準7 d(ln f)/dr = -2/r - μ（2つが等しいのは r=2/μ）", zero(sp.diff(sp.log(fj), r) + 2 / r + mu_))

# ───────── 標準8 調和多項式 ─────────
def harmonic_dim(n):
    mons = [x**i * y**j * z**(n - i - j) for i in range(n + 1) for j in range(n + 1 - i)]
    cs = sp.symbols("u0:%d" % len(mons))
    eqs = sp.Poly(lap(sum(c_ * m__ for c_, m__ in zip(cs, mons))), x, y, z).coeffs() if n >= 2 else []
    return len(mons), len(mons) - (sp.Matrix([[sp.diff(e, c_) for c_ in cs] for e in eqs]).rank() if eqs else 0)
dims = [harmonic_dim(n) for n in range(0, 6)]
check("標準8 n次の単項式の数 (n+1)(n+2)/2 と、調和多項式の自由度 2n+1（n=0〜5）", all(dims[n] == ((n + 1) * (n + 2) // 2, 2 * n + 1) for n in range(6)))
check("標準8 (n+1)(n+2)/2 - n(n-1)/2 = 2n+1", zero(sp.expand((k + 1) * (k + 2) / 2 - k * (k - 1) / 2 - (2 * k + 1))))
M = sp.Matrix(3, 3, lambda i, j: sp.Symbol("M%d%d" % (min(i, j), max(i, j))))
rV = V(x, y, z)
check("標準8 ∇²(rᵀMr) = 2 tr M", zero(lap((rV.T * M * rV)[0]) - 2 * M.trace()))
check("標準8 2次の5つ xy, yz, zx, x²-y², 2z²-x²-y² は調和", all(lap(e) == 0 for e in (x * y, y * z, z * x, x**2 - y**2, 2 * z**2 - x**2 - y**2)))
check("標準8 z³ - (3/2)z(x²+y²) は調和、x² = (2x²-y²-z²)/3 + r²/3", zero(lap(z**3 - sp.Rational(3, 2) * z * (x**2 + y**2))) and zero(x**2 - (2 * x**2 - y**2 - z**2) / 3 - (x**2 + y**2 + z**2) / 3))

# ───────── 標準9 地球の熱 ─────────
qh, kap, Ts = sp.symbols("q_h kappa T_s", positive=True)
TE = Ts + qh * (R**2 - r**2) / (6 * kap)
check("標準9 κ∇²T + q = 0、T(R)=T_s、j(r) = qr/3", zero(kap * sdiv(sp.diff(TE, r)) + qh) and zero(TE.subs(r, R) - Ts) and zero(-kap * sp.diff(TE, r) - qh * r / 3))
check("標準9 中心と表面の差 qR²/(6κ) = jR/(2κ)（j = qR/3）", zero(TE.subs(r, 0) - Ts - (qh * R / 3) * R / (2 * kap)))
check("標準9 j=0.060 W/m², R=6.4e6 m, κ=3.0：q=2.8e-8 W/m³、差 6.4e4 K（6e3 K の約10倍）、深さ1 kmあたり 20 K",
      near(3 * 0.060 / 6.4e6, 2.8e-8, rel=0.006) and near(0.060 * 6.4e6 / (2 * 3.0), 6.4e4) and 10 < 6.4e4 / 6e3 < 11 and near(0.060 / 3.0 * 1000, 20))
check("標準9 D=1.0e-6：R²/D = 4.1e19 s = 1.3e12 年（46億年の約280倍）、46億年で届く深さ √(Dt) = 3.8e2 km",
      near((6.4e6)**2 / 1e-6, 4.1e19, rel=0.002) and near((6.4e6)**2 / 1e-6 / 3.156e7, 1.3e12, rel=0.002) and near(1.3e12 / 4.6e9, 280, rel=0.02) and near(np.sqrt(1e-6 * 1.45e17) / 1e3, 3.8e2, rel=0.005))

# ───────── 標準10 インクの広がり ─────────
# 数値：でこぼこした初めの分布を、流れ u をつけて差分で追い、合計・平均・広がりの2乗を見る
D_, u_ = 0.02, 0.3
xs = np.linspace(-6, 8, 1401)
dx = xs[1] - xs[0]
n0 = np.exp(-(xs + 1)**2 / 0.1) + 0.6 * np.exp(-(xs - 0.7)**2 / 0.3)
nn = n0.copy()
dtt = 0.2 * dx * dx / D_
Nt = int(round(1.0 / dtt))
for _ in range(Nt):
    def rhs(w_):
        return D_ * (np.roll(w_, -1) - 2 * w_ + np.roll(w_, 1)) / dx**2 - u_ * (np.roll(w_, -1) - np.roll(w_, 1)) / (2 * dx)
    k1 = rhs(nn)
    k2 = rhs(nn + 0.5 * dtt * k1)
    nn = nn + dtt * k2
T_ = Nt * dtt
mom = lambda w_: (w_.sum() * dx, (xs * w_).sum() / w_.sum(), ((xs - (xs * w_).sum() / w_.sum())**2 * w_).sum() / w_.sum())
(N0, X0, S0), (N1, X1, S1) = mom(n0), mom(nn)
check("標準10 合計 N は一定、中心は速さ u で進む、広がりの2乗は 2Dt だけふえる（数値で追跡）",
      near(N0, N1, rel=1e-8) and near(X1 - X0, u_ * T_, rel=1e-4) and near(S1 - S0, 2 * D_ * T_, rel=1e-3))
check("標準10 D=5.0e-10 m²/s：広がり 1.0 mm → 2.0 mm に 3.0e3 s（50分）", near(3e-6 / (2 * 5.0e-10), 3.0e3) and near(3000 / 60, 50))
check("標準10 3次元：<r²> は 6Dt ふえる（∇²r² = 6）", lap(x**2 + y**2 + z**2) == 6)

# ───────── 発展1 吸い込まれる流れ ─────────
dd = sp.symbols("d", positive=True)
Ax = lambda Z: 4 / Z**2 * sp.sign(Z) - sp.sign(Z - dd) / (Z - dd)**2
check("発展1 場が0の点は z=2d だけ（z=2d/3 では打ち消さない）", zero(Ax(2 * dd)) and not zero(Ax(sp.Rational(2, 3) * dd)))
check("発展1 z軸の z<0 には0の点がない（4(d-z)² = z² の解は 2d と 2d/3）", set(sp.solve(4 * (z - 1)**2 - z**2, z)) == {2, sp.Rational(2, 3)})
def fld(X):
    X = np.asarray(X)
    r1 = np.hypot(*X)
    Y = X - np.array([0, 1.0])
    r2 = np.hypot(*Y)
    return 4 * X / r1**3 - Y / r2**3
def trace(a0, smax=400):
    st = 1e-3 * np.array([np.sin(a0), np.cos(a0)])
    near_sink = lambda _, u: np.hypot(u[0], u[1] - 1) - 1e-2
    near_sink.terminal = True
    sol = solve_ivp(lambda _, u: fld(u) / np.linalg.norm(fld(u)), (0, smax), st, events=near_sink, rtol=1e-9, atol=1e-11)
    X = sol.y
    al_ = np.arctan2(X[0], X[1])
    be_ = np.arctan2(X[0], X[1] - 1)
    return len(sol.t_events[0]) > 0, 4 * np.cos(al_) - np.cos(be_), al_[-1]
hit, inv, _ = trace(np.radians(50))
check("発展1 流線に沿って 4cosα - cosβ が一定（4cosα0 + 1）、50° は吸い込まれる", hit and np.ptp(inv[1:]) < 2e-3 and near(inv[len(inv) // 2], 4 * np.cos(np.radians(50)) + 1, rel=2e-3))
hit2, inv2, ainf = trace(np.radians(90), smax=3000)
check("発展1 90° で出た流れは逃げて cosα∞ = 1/3（70.5°）へ", (not hit2) and np.ptp(inv2[1:]) < 6e-3 and near(np.degrees(ainf), 70.5, rel=2e-3))
check("発展1 境目は 60°（59.5° は吸い込まれ、60.5° は逃げる）、割合 (1-cos60°)/2 = 1/4", trace(np.radians(59.5))[0] and not trace(np.radians(60.5))[0] and (1 - 0.5) / 2 == 0.25)
check("発展1 cosα∞ = (4cosα0+1)/3：60° → 1、180° → -1", near((4 * 0.5 + 1) / 3, 1) and near((4 * -1 + 1) / 3, -1))
check("発展1 両方を囲む面の流束 4π(4-1) = 12π", 4 * (4 - 1) == 12)

# ───────── 発展2 銀河の円盤 ─────────
G = 6.67e-11
rh, hh = 7.0e-21, 1.0
# 板の重力を、無限平面（薄い板）の重ね合わせで別に求める：|z|<h では 2πG[ρ(h-z) - ρ(h+z)] = -4πGρz
plane = lambda D_: quad(lambda q_: 2 * np.pi * q_ * D_ / (q_ * q_ + D_ * D_)**1.5, 0, np.inf)[0]   # σ, G を1に
check("発展2 1枚の薄い平面の重力 2πGσ（輪を直接足す。距離によらない）", near(plane(0.7), 2 * np.pi, rel=1e-7) and near(plane(5.0), 2 * np.pi, rel=1e-7))
zz, hs, Gs, rhs_ = sp.symbols("z_s h_s G_s rho_s", positive=True)
check("発展2 板の中 g_z = -4πGρz、外 -4πGρh（平面の重ね合わせと一致）",
      zero(2 * sp.pi * Gs * rhs_ * ((hs - zz) - (hs + zz)) + 4 * sp.pi * Gs * rhs_ * zz) and zero(-2 * sp.pi * Gs * rhs_ * 2 * hs + 4 * sp.pi * Gs * rhs_ * hs))
Tyr = np.sqrt(np.pi / (G * rh)) / 3.156e7
check("発展2 T = √(π/(Gρ))、ρ=7.0e-21 で 2.6e15 s = 8.2e7 年", near(np.sqrt(np.pi / (G * rh)), 2.6e15, rel=0.003) and near(Tyr, 8.2e7, rel=0.003) and near(2 * np.pi / np.sqrt(4 * np.pi * G * rh), np.sqrt(np.pi / (G * rh))))
def period_num(Hm):        # h=1, ω=1。最高点から落として z=0 に着くまでの時間の4倍
    ev = lambda _, u: u[0]
    ev.terminal = True
    sol = solve_ivp(lambda _, u: [u[1], -min(max(u[0], -1), 1)], (0, 50), [Hm, 0], events=ev, rtol=1e-10, atol=1e-12, max_step=0.05)
    return 4 * sol.t_events[0][0]
per = lambda Hm: 4 * (np.arcsin(np.sqrt(1 / (2 * Hm - 1))) + np.sqrt(2 * (Hm - 1)))
check("発展2 T(H) = (4/ω)[arcsin√(h/(2H-h)) + √(2(H-h)/h)]（運動を直接追って確かめ）", all(near(period_num(q_), per(q_), rel=1e-5) for q_ in (1.0, 1.5, 2.0, 3.0)))
check("発展2 H=2h で 1.29 倍、H=h で 2π/ω、H≫h で 4√(2H/h)/ω に近づく", near(per(2) / (2 * np.pi), 1.29, rel=2e-3) and near(per(1), 2 * np.pi) and near(per(1e4), 4 * np.sqrt(2e4), rel=1e-2))
check("発展2 arcsin(1/√3) = 0.615、√2 = 1.41", near(np.arcsin(1 / np.sqrt(3)), 0.615, rel=1e-3))

# ───────── 発展3 ふくらむ雲 ─────────
Hh = sp.symbols("H_h", positive=True)
c3 = sp.symbols("c_3", real=True)
check("発展3 (1/r²)(r²f)' = 3H → f = Hr + c/r²（中心で有限なら c=0）", zero(sdiv(Hh * r + c3 / r**2) - 3 * Hh))
Rt = (t)**sp.Rational(2, 3)
tp = sp.symbols("tau", positive=True)
Rm = tp**sp.Rational(2, 3)
Hm_ = sp.diff(Rm, tp) / Rm
rho_m = 1 / (6 * sp.pi * Gs * tp**2)
check("発展3 境目の解 R∝t^{2/3}：H = 2/(3t)、ρ = 3H²/(8πG) = 1/(6πGt²)、dρ/dt = -3Hρ", zero(Hm_ - sp.Rational(2, 3) / tp) and zero(3 * Hm_**2 / (8 * sp.pi * Gs) - rho_m) and zero(sp.diff(rho_m, tp) + 3 * Hm_ * rho_m))
check("発展3 運動方程式 R'' = -(4πG/3)ρR", zero(sp.diff(Rm, tp, 2) + 4 * sp.pi * Gs / 3 * rho_m * Rm))
Hv = 1.0e3 / 1.0e17
rc = 3 * Hv**2 / (8 * np.pi * G)
Mc = 4 / 3 * np.pi * (1.0e17)**3 * rc
check("発展3 R=1.0e17 m, 表面 1.0 km/s：H=1.0e-14 /s、ρ_c=1.8e-19 kg/m³（水素原子 約1e8 個/m³）、時間 2/(3H) = 6.7e13 s = 2.1e6 年",
      near(Hv, 1e-14) and near(rc, 1.8e-19, rel=0.007) and near(rc / 1.67e-27, 1.07e8, rel=0.005) and near(2 / (3 * Hv), 6.7e13, rel=0.006) and near(2 / (3 * Hv) / 3.156e7, 2.1e6, rel=0.01))
check("発展3 質量 7.5e32 kg で、表面の脱出速度がちょうど 1.0 km/s（別の道）", near(Mc, 7.5e32, rel=0.005) and near(np.sqrt(2 * G * Mc / 1e17), 1.0e3, rel=1e-9))
# 密度が境目の2倍なら縮みに転じ、半分なら広がり続ける（数値）
def Rmax(fac):
    ev = lambda _, u: u[1]
    ev.terminal = True
    sol = solve_ivp(lambda _, u: [u[1], -fac * 0.5 / u[0]**2], (0, 200), [1, 1], events=ev, rtol=1e-9)
    return sol.y[0, -1] if len(sol.t_events[0]) else np.inf
check("発展3 ρ=2ρ_c なら半径 2R0 で縮みに転じる、ρ=ρ_c/2 なら転じない", near(Rmax(2.0), 2.0, rel=1e-6) and Rmax(0.5) == np.inf)

# ───────── 発展4 断熱材 ─────────
ka, hc, dT = 0.16, 8.0, 1.0
qb = lambda b_, a_=0.005: 2 * np.pi * dT / (np.log(b_ / a_) / ka + 1 / (hc * b_))
a_s, b_s, k_s, h_s = sp.symbols("a_s b_s k_s h_c", positive=True)
den = sp.log(b_s / a_s) / k_s + 1 / (h_s * b_s)
Tin = lambda S_: 1 - qb(0.02) / (2 * np.pi * ka) * np.log(S_ / 0.005)    # T1-T0 = 1
check("発展4 q = 2π(T1-T0)/[(1/κ)ln(b/a) + 1/(hb)]：表面の条件 q = 2πb·h(T(b)-T0) を満たす", near(2 * np.pi * 0.02 * hc * Tin(0.02), qb(0.02), rel=1e-12))
check("発展4 最大は b = κ/h（2階微分は正＝分母は最小）", zero(sp.diff(den, b_s).subs(b_s, k_s / h_s)) and sp.simplify(sp.diff(den, b_s, 2).subs(b_s, k_s / h_s)).is_positive)
check("発展4 κ=0.16, h=8.0：b* = 2.0 cm、a=0.50 cm では裸の約 1.7 倍（ln4=1.39 の手計算でも）", near(ka / hc, 0.02) and round(qb(0.02) / (2 * np.pi * hc * 0.005), 1) == 1.7 and round((1 / (hc * 0.005)) / (1.39 / ka + 1 / (hc * 0.02)), 1) == 1.7 and near(qb(0.005), 2 * np.pi * hc * 0.005))
root = brentq(lambda X: np.log(X) + 4 / X - 4, 2, 200)
check("発展4 裸と同じに戻る b/a：ln x + 4/x = 4 の大きい解 x≈50.4〜50.5（b≈25 cm）", near(root, 50.4, rel=3e-3) and near(root * 0.5, 25, rel=0.012))
check("発展4 手計算 54.6(1-4/54.6) = 50.6", near(54.6 * (1 - 4 / 54.6), 50.6))
densp = 1 / (4 * sp.pi * k_s) * (1 / a_s - 1 / b_s) + 1 / (4 * sp.pi * b_s**2 * h_s)
check("発展4 球では b* = 2κ/h、平らな壁では分母 d/κ+1/h が増えるだけ（最大なし）", zero(sp.diff(densp, b_s).subs(b_s, 2 * k_s / h_s)) and sp.diff(b_s / k_s + 1 / h_s, b_s).is_positive)

# ───────── 発展5 凹凸の消え方 ─────────
uf = sp.Function("u")(x, y, z)
check("発展5 div(u∇u) = |∇u|² + u∇²u", zero(div(uf * grad(uf)) - grad(uf).dot(grad(uf)) - uf * lap(uf)))
# 端を断熱した棒を、cos の級数で動かして J(t) の減り方を見る
Lb, Db = 1.0, 1.0
xg = np.linspace(0, Lb, 4001)
cof = {1: 1.0, 2: -0.7, 5: 0.4}
prof = lambda T__: sum(A__ * np.exp(-Db * (n__ * np.pi)**2 * T__) * np.cos(n__ * np.pi * xg) for n__, A__ in cof.items())
trap = lambda y_: np.trapezoid(y_, xg)
J = lambda T__: trap(prof(T__)**2)
dprof = lambda T__: sum(-A__ * n__ * np.pi * np.exp(-Db * (n__ * np.pi)**2 * T__) * np.sin(n__ * np.pi * xg) for n__, A__ in cof.items())
e_ = 1e-5
check("発展5 dJ/dt = -2D∫(∂u/∂x)²dx（差分と比べる）", near((J(0.01 + e_) - J(0.01 - e_)) / (2 * e_), -2 * trap(dprof(0.01)**2), rel=1e-5))
check("発展5 ∫(u')² ≥ (π/L)²∫u²、J(t) ≤ J(0)e^{-2π²Dt/L²}", trap(dprof(0)**2) >= np.pi**2 * J(0) and all(J(T__) <= J(0) * np.exp(-2 * np.pi**2 * T__) * (1 + 1e-9) for T__ in (0.01, 0.05, 0.1, 0.3)))
check("発展5 等号は cos(πx/L) だけ", near(np.pi**2 * trap(np.cos(np.pi * xg)**2), trap((np.pi * np.sin(np.pi * xg))**2), rel=1e-9))
check("発展5 L=0.10 m, D=2.0e-5：L²/(π²D) = 51 s、L²/D = 500 s", near(0.01 / (np.pi**2 * 2.0e-5), 51, rel=0.01) and near(0.01 / 2.0e-5, 500))

# ───────── 総合1 拡散で息をする球 ─────────
mm, cinf, Dd = sp.symbols("m_o c_inf D_o", positive=True)
cin = cinf - mm * a**2 / (2 * Dd) + mm * r**2 / (6 * Dd)
cout = cinf - mm * a**3 / (3 * Dd * r)
check("総合1 中：D∇²c = m、外：∇²c = 0", zero(Dd * sdiv(sp.diff(cin, r)) - mm) and zero(sdiv(sp.diff(cout, r))))
check("総合1 r=a で c と流れがつながる、c(a) = c∞ - ma²/(3D)", zero(cin.subs(r, a) - cout.subs(r, a)) and zero(sp.diff(cin, r).subs(r, a) - sp.diff(cout, r).subs(r, a)) and zero(cout.subs(r, a) - cinf + mm * a**2 / (3 * Dd)))
check("総合1 半径 r の球面を通って入る量 I(r)=(4/3)πr³m（中）、(4/3)πa³m（外）",
      zero(4 * sp.pi * r**2 * Dd * sp.diff(cin, r) - sp.Rational(4, 3) * sp.pi * r**3 * mm) and zero(4 * sp.pi * r**2 * Dd * sp.diff(cout, r) - sp.Rational(4, 3) * sp.pi * a**3 * mm))
Dn, cn, mn = 2.0e-9, 0.25, 0.020
check("総合1 a_max = √(2Dc∞/m) = 0.22 mm", near(np.sqrt(2 * Dn * cn / mn), 0.22e-3, rel=0.02))
check("総合1 点の吸い込み：平面 z=d を通る量は I/2（面積分でも立体角 2π でも）", near(plane(1.3) / (4 * np.pi), 0.5, rel=1e-7))
check("総合1 2匹：自分の分の a/d 倍だけ余分に下がる（d=10a で 10%）", zero((mm * a**3 / (3 * Dd * dd)) / (mm * a**2 / (3 * Dd)) - a / dd))
ex = sp.symbols("e_x", real=True)
twod = 1 / sp.sqrt((x - dd / 2)**2 + y**2 + z**2) + 1 / sp.sqrt((x + dd / 2)**2 + y**2 + z**2)
check("総合1 2匹のまん中の平面では、面に垂直な流れが0", zero(sp.diff(twod, x).subs(x, 0)))
check("総合1 かき混ぜた水（表面が c∞）：球 √(6Dc∞/m) = 0.39 mm、平たい体の半分の厚さ √(2Dc∞/m) = 0.22 mm",
      zero((cinf - mm * (a**2 - r**2) / (6 * Dd)).subs({r: 0, a: sp.sqrt(6 * Dd * cinf / mm)})) and near(np.sqrt(6 * Dn * cn / mn), 0.39e-3, rel=0.01)
      and zero((cinf - mm * (h**2 - z**2) / (2 * Dd)).subs({z: 0, h: sp.sqrt(2 * Dd * cinf / mm)})) and zero(Dd * sp.diff(cinf - mm * (h**2 - z**2) / (2 * Dd), z, 2) - mm))
check("総合1 時間 a²/D = 25 s（a=0.22 mm は √ の値で）、10 cm では 5.0e6 s = 58日、流れ 0.10 m/s なら 1 s", near(2 * cn / mn, 25) and near(0.1**2 / Dn, 5.0e6) and near(5.0e6 / 86400, 58, rel=0.003) and near(0.10 / 0.10, 1))

# ───────── 時間の合計（目次の表と同じ数） ─────────
kihon = [15, 20, 15, 15, 20, 20, 15, 20, 20, 20]
hyojun = [30, 35, 30, 40, 35, 30, 30, 30, 35, 35]
hatten = [75, 80, 80, 70, 80]
sogo = [120]
check("時間 基本 180分、標準 330分、発展 385分、総合 120分、合計 1015分（約17時間）", (sum(kihon), sum(hyojun), sum(hatten), sum(sogo)) == (180, 330, 385, 120) and 180 + 330 + 385 + 120 == 1015)
check("時間がないときの道すじ：基本2・4・7・8、標準1・3、発展4、総合1 = 320分", 20 + 15 + 15 + 20 + 30 + 30 + 70 + 120 == 320)

# ───────── 読み物に書く数値 ─────────
check("読み物 第1章 川の枠 2 m/s × 3 m² = 6 m³/s、60°傾けると半分の 3 m³/s", 2 * 3 == 6 and near(6 * np.cos(np.pi / 3), 3))
check("読み物 第3章 半径2倍で面積4倍・場は1/4、かけると同じ", 4 * sp.Rational(1, 4) == 1)
check("読み物 第3章 球面のかけら：赤道 sin90°=1、緯度60°（θ=30°）で半分", near(np.sin(np.pi / 6), 0.5))
check("読み物 第4章 半径 R の球面の流束 (1/R²)·4πR² = 4π", zero(1 / R**2 * 4 * sp.pi * R**2 - 4 * sp.pi))
fe = lambda e__: quad(lambda q_: 3 * e__**2 * q_**2 / (q_**2 + e__**2)**2.5, 0, np.inf)[0]
check("読み物 第4章 なまらせた場の発散の合計は ε によらず 4π（曲線の下の面積1）", near(fe(1.0), 1, rel=1e-6) and near(fe(0.25), 1, rel=1e-6))
check("読み物 第5章 6つのとなりの平均との差 = (h²/6)∇²f（2次式でちょうど）", zero(((x + h)**2 + (x - h)**2 + 4 * x**2 + 0) / 6 - x**2 - h**2 / 6 * 2))
check("読み物 第6章 静かな水で熱が 1 cm 広がる時間 約 7e2 s（10分あまり）、2倍の距離なら4倍", near(1e-4 / 1.4e-7, 7e2, rel=0.03) and (2**2 == 4))

kk = sp.symbols("k_w", positive=True)
wave = lambda n_: sp.exp(-D * (n_ * kk)**2 * t) * sp.sin(n_ * kk * x)
check("読み物 図6.2 sin kx は e^{-Dk²t}、sin 3kx は e^{-9Dk²t} で消える（拡散方程式の解）", all(zero(sp.diff(wave(n_), t) - D * sp.diff(wave(n_), x, 2)) for n_ in (1, 3)))
check("読み物 図1.3 影の割合：正面 1、60° で 1/2、平行で 0", near(np.cos(0), 1) and near(np.cos(np.pi / 3), 0.5) and near(np.cos(np.pi / 2), 0))
check("読み物 図5.2 鞍 x²-y² は x の向きに下に凸、y の向きに上に凸で、ラプラシアン0", sp.diff(x**2 - y**2, x, 2) == 2 and sp.diff(x**2 - y**2, y, 2) == -2 and lap(x**2 - y**2) == 0)

print("すべて OK" if ok else "NG あり")
sys.exit(0 if ok else 1)
