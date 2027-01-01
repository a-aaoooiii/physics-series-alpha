#!/usr/bin/env python3
"""問題集 第6巻・読み物 第6巻「惑星の軌道」の目次案（p06.md・r06.md）に書いた式と数値の検算。
式は SymPy、運動は小さな時間の刻みで追う計算（scipy の solve_ivp）で、できるだけ別の道から確かめる。
使い方: python3 /tmp/plans/checks/plan_p06.py　（各行が OK なら合格。1つでも NG なら終了コード1）"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import minimize_scalar

pi = math.pi
bad = 0


def ok(name, *conds):
    global bad
    good = all(bool(c) for c in conds)
    bad += (not good)
    print(("OK " if good else "NG ") + name)


def near(a, b, rel=0.01):
    """b に対する相対のずれが rel 以下"""
    return abs(float(a) - float(b)) <= rel * abs(float(b))


def zero(e):
    return sp.simplify(e) == 0


G = 6.67e-11
RE, gE = 6.37e6, 9.8
GME = gE * RE**2
vescE = math.sqrt(2 * gE * RE)
MS = 2.0e30


def orbit(f, r0, v0, tmax, n=4001, events=None, rtol=1e-10):
    """平面の運動 r'' = f(r) r̂（f は 1 kg あたりの力）。初めの位置 r0・速度 v0（2成分）"""
    def rhs(t, s):
        r = math.hypot(s[0], s[1])
        a = f(r) / r
        return [s[2], s[3], a * s[0], a * s[1]]
    return solve_ivp(rhs, (0, tmax), [*r0, *v0], method="DOP853", rtol=rtol, atol=1e-12,
                     t_eval=np.linspace(0, tmax, n), events=events, dense_output=True)


# ───────────────────────── 基本 ─────────────────────────
# 基本1　浮くのはなぜか
ok("基本1 (1) r = 1.1R の重力は地表の 1/1.21 ≈ 0.83 倍、高さは 637 km（約 640 km）",
   near(1 / 1.1**2, 0.83, 0.005), near(0.1 * RE, 6.4e5, 0.01), round(0.1 * RE / 1000) == 637)
# (2) 衛星（質量 Ms）と人（m）を別々に運動方程式で：どちらも加速度 GM/r²、間の力 N は0
Ms_, m_, N_, a_, GM_, r_ = sp.symbols("M_s m N a GM r", positive=True)
Nr = sp.symbols("N", real=True)
sol = sp.solve([m_ * a_ - (GM_ * m_ / r_**2 - Nr), a_ - GM_ / r_**2], [Nr, a_], dict=True)[0]
ok("基本1 (2) 人の加速度が衛星と同じ GM/r² なら、床が押す力 N = 0", sol[Nr] == 0)
# (3) 厚い球殻の空洞の中：数値積分で0（内半径1、外半径2、空洞の中の点 r = 0.6）
def shell_force(a, r):  # 質量1、GMm=1 の薄い殻が r の点におよぼす中心向きの力
    th = (np.arange(20000) + 0.5) * pi / 20000
    l2 = r * r + a * a - 2 * a * r * np.cos(th)
    return float(np.sum(0.5 * np.sin(th) * (r - a * np.cos(th)) / l2**1.5) * pi / 20000)
ok("基本1 (3) 厚い球殻の空洞の中（中心からずれた点）でも引力は0",
   all(abs(shell_force(a, 0.6)) < 1e-6 for a in (1.0, 1.3, 1.7, 2.0)))

# 基本2　トンネルと、地表すれすれの衛星
w2 = gE / RE
T2 = pi / math.sqrt(w2)
ok("基本2 (1) 反対側に着く時間 π√(R/g) ≈ 2.5×10³ s ≈ 42 分、衛星の速さ √(gR) ≈ 7.9 km/s",
   near(T2, 2.5e3, 0.02), near(T2 / 60, 42, 0.01), near(math.sqrt(gE * RE), 7.9e3, 0.005))
s2 = orbit(lambda r: -GME / r**2, (RE, 0), (0, math.sqrt(gE * RE)), T2)
ok("基本2 (1) 衛星の x 成分は R cos ωt（トンネルの物体と同じ）",
   np.max(np.abs(s2.y[0] - RE * np.cos(math.sqrt(w2) * s2.t))) < 1e-5 * RE)
# (2) 弦のトンネル：球の中の引力 −(g/R) r⃗ の、トンネルの向きの成分は −(g/R)s（h によらない）
h_, s_, g_, R_ = sp.symbols("h s g R", positive=True)
F_vec = -(g_ / R_) * sp.Matrix([s_, h_])
ok("基本2 (2) 弦のトンネル：トンネルの向きの成分は −(g/R)s、壁の向きの成分は s によらず −(g/R)h",
   zero(F_vec[0] + g_ * s_ / R_), zero(F_vec[1] + g_ * h_ / R_))
s0_ = sp.symbols("s0", positive=True)
ok("基本2 (3) 真ん中での速さは √(g/R)×(トンネルの半分の長さ)。中心を通るときは √(gR) で衛星と同じ",
   zero(sp.sqrt(g_ / R_) * R_ - sp.sqrt(g_ * R_)))

# 基本3　脱出速度をこえた分
ok("基本3 (1)(2) v∞ = √(v0² − v_esc²)：1.25 倍なら 0.75 倍", near(math.sqrt(1.25**2 - 1), 0.75, 1e-12))
ok("基本3 (2) 地球では v_esc ≈ 11.2 km/s → 14.0 km/s で打ち出して 8.4 km/s",
   near(vescE, 1.12e4, 0.005), near(1.25 * 11.2, 14.0, 1e-9), near(0.75 * 11.2, 8.4, 1e-9))
e_ = sp.symbols("epsilon", positive=True)
ok("基本3 (3) v∞/v_esc ≈ √(2ε)：ε = 0.02 で 0.20（正しくは 0.201）",
   sp.limit(sp.sqrt((1 + e_)**2 - 1) / sp.sqrt(2 * e_), e_, 0) == 1, near(math.sqrt(0.04), 0.20, 1e-9),
   round(math.sqrt(1.02**2 - 1), 3) == 0.201)

# 基本4　ジャンプで飛び出せる小惑星
rho4 = 3.0e3
k4 = math.sqrt(8 * pi * G * rho4 / 3)
ok("基本4 (1) v_esc = R√(8πGρ/3)、√(8πGρ/3) ≈ 1.3×10⁻³ /s",
   near(k4, 1.3e-3, 0.01), near(math.sqrt(2 * G * (4 / 3 * pi * 1000**3 * rho4) / 1000), 1000 * k4, 1e-9))
v4 = math.sqrt(2 * gE * 0.50)
ok("基本4 (2) 0.50 m 跳ぶ人の踏み切りの速さ √9.8 ≈ 3.1 m/s → R ≈ 2.4 km",
   near(v4, 3.1, 0.015), near(v4 / k4, 2.4e3, 0.01))
T4 = math.sqrt(3 * pi / (G * rho4))
ok("基本4 (3) 表面すれすれの周期 √(3π/(Gρ)) ≈ 6.9×10³ s ≈ 1.9 時間（R によらない）、速さは v_esc/√2",
   near(T4, 6.9e3, 0.01), near(T4 / 3600, 1.9, 0.01),
   all(near(2 * pi * math.sqrt(R**3 / (G * 4 / 3 * pi * R**3 * rho4)), T4, 1e-9) for R in (1e3, 2.4e3, 1e6)),
   near(2 * pi * 2400 / T4, 2400 * k4 / math.sqrt(2), 1e-9))

# 基本5　離して止めた2つの星（m1 = 2m, m2 = m、G = m = d = 1）
def two(t, s):
    x1, x2, v1, v2 = s
    r = x2 - x1
    return [v1, v2, 1 / r**2, -2 / r**2]
ev = lambda t, s: (s[1] - s[0]) - 0.5
ev.terminal = True
r5 = solve_ivp(two, (0, 5), [0, 1, 0, 0], rtol=1e-11, atol=1e-13, events=ev)
x1, x2, v1, v2 = r5.y[:, -1]
ok("基本5 (1) 重心は重い星から d/3 のまま（出会う場所）", near((2 * x1 + x2) / 3, 1 / 3, 1e-8))
ok("基本5 (2) 距離 d/2 での相対の速さ √(6Gm/d)、重い星 √(2Gm/(3d))、軽い星 √(8Gm/(3d))",
   near(v1 - v2, math.sqrt(6), 1e-7), near(v1, math.sqrt(2 / 3), 1e-7), near(-v2, math.sqrt(8 / 3), 1e-7))
ok("基本5 (3) 重い星を止めたままとすると軽い星は √(4Gm/d) で、約 1.22 倍も速く出る。エネルギーの和は 2Gm²/d",
   near(math.sqrt(4) / math.sqrt(8 / 3), 1.22, 0.005), near(0.5 * 2 * v1**2 + 0.5 * v2**2, 2.0, 1e-7))

# 基本6　円の上の点を原点に
t, w, R = sp.symbols("t omega R", positive=True)
rr = 2 * R * sp.cos(w * t)
vr, vp = sp.diff(rr, t), rr * w
ar, ap = sp.diff(rr, t, 2) - rr * w**2, sp.diff(rr**2 * w, t) / rr
ok("基本6 (1) r = 2R cos ωt：速さは一定の 2Rω", zero(vr**2 + vp**2 - 4 * R**2 * w**2))
ok("基本6 (2) 加速度の成分 −4Rω² cos ωt、−4Rω² sin ωt、大きさ 4Rω²",
   zero(ar + 4 * R * w**2 * sp.cos(w * t)), zero(ap + 4 * R * w**2 * sp.sin(w * t)),
   zero(ar**2 + ap**2 - 16 * R**2 * w**4))
er, ep = sp.Matrix([sp.cos(w * t), sp.sin(w * t)]), sp.Matrix([-sp.sin(w * t), sp.cos(w * t)])
toC = sp.Matrix([R, 0]) - rr * er
ok("基本6 (3) 加速度は円の中心 (R, 0) を向く。中心のまわりの角速度は 2ω、(2ω)²R = 4Rω²",
   zero((ar * er + ap * ep - 4 * w**2 * toC)[0]), zero((ar * er + ap * ep - 4 * w**2 * toC)[1]))
ok("基本6 (3) r²φ′ = 4R²ω cos²ωt は一定でない（力は原点を向かない）",
   not zero(sp.diff(rr**2 * w, t)), zero(rr**2 * w - 4 * R**2 * w * sp.cos(w * t)**2))

# 基本7　力がなくても近づけない
m, b, v0 = sp.symbols("m b v_0", positive=True)
r = sp.symbols("r", positive=True)
E7, L7 = m * v0**2 / 2, m * b * v0
ok("基本7 (1) U_eff = (1/2)m v0² b²/r²、折り返し点 r = b",
   zero(L7**2 / (2 * m * r**2) - m * v0**2 * b**2 / (2 * r**2)), sp.solve(L7**2 / (2 * m * r**2) - E7, r) == [b])
rl = sp.sqrt(b**2 + v0**2 * t**2)
ok("基本7 (2) まっすぐ進む物体の r = √(b² + v0²t²) は r′² = v0²(1 − b²/r²) を満たす",
   zero(sp.diff(rl, t)**2 - v0**2 * (1 - b**2 / rl**2)))
k7 = sp.Rational(3, 4) * m * v0**2 * b
ok("基本7 (3) k = (3/4)m v0² b の引力を加えると r_min = b/2、そこでの速さ 2v0",
   sp.solve(-k7 / r + L7**2 / (2 * m * r**2) - E7, r) == [b / 2], zero(L7 / (m * b / 2) - 2 * v0),
   zero(m * (2 * v0)**2 / 2 - k7 / (b / 2) - E7))

# 基本8　楕円の上の4つの点（a = 5d, e = 0.6）
a8, e8 = 5.0, 0.6
b8, p8 = a8 * math.sqrt(1 - e8**2), a8 * (1 - e8**2)
rf = lambda c: p8 / (1 + e8 * c)
sp8 = lambda q: math.sqrt(2 * a8 / q - 1)  # √(GM/a) で割った速さ
ok("基本8 (1) b = 4d、p = 3.2d、r = 2d（φ=0）、3.2d（90°）、5d（cosφ = −0.6）、8d（180°）",
   near(b8, 4), near(p8, 3.2), near(rf(1), 2), near(rf(0), 3.2), near(rf(-0.6), 5), near(rf(-1), 8))
ok("基本8 (2) 速さは近点で 2v_c、短軸の端で v_c、遠点で v_c/2（v_c = √(GM/a)）",
   near(sp8(2), 2, 1e-9), near(sp8(5), 1, 1e-9), near(sp8(8), 0.5, 1e-9))
ok("基本8 (2) 角運動量は3点とも 4d·v_c（2×2、4×1、8×1/2）、√(GMp) とも一致",
   near(2 * 2, 4), near(b8 * 1, 4), near(8 * 0.5, 4), near(math.sqrt(p8 * a8), 4, 1e-9))

# 基本9　3つの軌道をくらべる
def ell(rn, rx):
    a = (rn + rx) / 2
    e = (rx - rn) / (rx + rn)
    return a, e, a * (1 - e * e)
A9, B9, C9 = ell(4, 4), ell(2, 6), ell(2.5, 10)
ok("基本9 (1) a：4d, 4d, 6.25d、e：0, 1/2, 3/5、p：4d, 3d, 4d",
   np.allclose(A9, (4, 0, 4)), np.allclose(B9, (4, 0.5, 3)), np.allclose(C9, (6.25, 0.6, 4)))
ok("基本9 (2) 周期の比 1 : 1 : 125/64（≈1.95）、|E| の比 1 : 1 : 16/25、L の比 1 : √3/2 : 1",
   near((C9[0] / 4)**1.5, 125 / 64, 1e-9), near(125 / 64, 1.95, 0.005), near(4 / C9[0], 16 / 25, 1e-9),
   near(math.sqrt(B9[2] / 4), math.sqrt(3) / 2, 1e-9), near(C9[2] / 4, 1, 1e-9))
ok("基本9 (3) A と B は B の短軸の端（r = 4d）、A と C は φ = ±90°（r = 4d）で交わる",
   near(B9[2] / (1 + 0.5 * -0.5), 4, 1e-9), near(C9[2], 4, 1e-9))

# 基本10　1/r の引力
c, L = sp.symbols("c L", positive=True)
Ue10 = c * sp.log(r) + L**2 / (2 * m * r**2)
r010 = sp.solve(sp.diff(Ue10, r), r)[0]
ok("基本10 (1)(2) 円軌道の速さ √(c/m) は半径によらない。r0 = L/√(mc)",
   zero(r010 - L / sp.sqrt(m * c)), zero(L / (m * r010) - sp.sqrt(c / m)))
rat = sp.simplify(sp.diff(Ue10, r, 2).subs(r, r010) / m / (L / (m * r010**2))**2)
ok("基本10 (3) ω_r/ω_φ = √2、次の近点まで 360°/√2 ≈ 255°（1周に約105°たりない）",
   rat == 2, near(360 / math.sqrt(2), 255, 0.002), near(360 - 360 / math.sqrt(2), 105, 0.005))
s10 = orbit(lambda q: -1 / q, (0.97, 0), (0, 1.0 / 0.97), 12, 60001)
q10 = np.hypot(s10.y[0], s10.y[1]); ph10 = np.unwrap(np.arctan2(s10.y[1], s10.y[0]))
i10 = [i for i in range(1, len(q10) - 1) if q10[i] < q10[i - 1] and q10[i] < q10[i + 1]]
ok("基本10 (3) 運動を追っても、近点から次の近点まで約255°（円からのずれ 3%）",
   near(math.degrees(ph10[i10[0]] - 0), 254.6, 0.003))

# ───────────────────────── 標準 ─────────────────────────
# 標準1　地面を掘ると
Gs, r1s, rho1 = sp.symbols("G r rho_1", positive=True)
rhof, Mf = sp.Function("rho"), sp.Function("M")
gexp = Gs * Mf(r1s) / r1s**2
dg = sp.diff(gexp, r1s).subs(sp.Derivative(Mf(r1s), r1s), 4 * sp.pi * r1s**2 * rhof(r1s))
rbar = Mf(r1s) / (sp.Rational(4, 3) * sp.pi * r1s**3)
ok("標準1 (1)(2) dg/dr = 4πGρ − 2g/r = 4πG(ρ − (2/3)ρ̄)",
   zero(dg - (4 * sp.pi * Gs * rhof(r1s) - 2 * gexp / r1s)), zero(dg - 4 * sp.pi * Gs * (rhof(r1s) - sp.Rational(2, 3) * rbar)))
ok("標準1 (2) 地球：(2/3)×5.5×10³ ≈ 3.7×10³ > 3.0×10³ kg/m³（掘ると強くなる）",
   near(2 / 3 * 5.5e3, 3.7e3, 0.01), 2 / 3 * 5.5e3 > 3.0e3)
def g1(q):  # 芯（r<1/2）の密度3、外の層1、単位 (4/3)πGρ1R
    return 3 * q if q <= 0.5 else (1 / 4) / q**2 + q
gs1 = g1(1.0)
mn = minimize_scalar(g1, bounds=(0.5, 1), method="bounded", options={"xatol": 1e-10})
ok("標準1 (3) 芯との境で地表の 1.2 倍、外の層で最小は r = R/2^{1/3} ≈ 0.79R で 0.95 倍",
   near(gs1, 1.25, 1e-9), near(g1(0.5) / gs1, 1.2, 1e-9), near(mn.x, 2**(-1 / 3), 1e-5), near(2**(-1 / 3), 0.79, 0.01),
   near(mn.fun / gs1, 1.2 * 2**(-1 / 3), 1e-9), near(mn.fun / gs1, 0.95, 0.005))
ok("標準1 (3) 最小の点は、内側の平均の密度が 3ρ1/2 になるところ（ρ1 = (2/3)ρ̄）",
   near((1 / 4 + mn.x**3) / mn.x**3, 1.5, 1e-4))

# 標準2　地球と月のあいだの峠（長さは R、エネルギーは GMm/R）
U2 = lambda x: -(1 / x + (1 / 81) / (60 - x))
top = minimize_scalar(lambda x: -U2(x), bounds=(2, 59), method="bounded", options={"xatol": 1e-10})
ok("標準2 (1) 引力がつり合い U が最大になるのは x = 54R", near(top.x, 54, 1e-5))
q2 = 1 - 1 / 54 - (1 / 81) * (1 / 6 - 1 / 59)
ok("標準2 (2) v0²/v_esc² ≈ 0.980、v0 ≈ 0.990 v_esc ≈ 11.1 km/s",
   near(q2, U2(54) - U2(1), 1e-9), near(q2, 0.980, 0.001), near(math.sqrt(q2), 0.990, 0.001), near(math.sqrt(q2) * 11.2, 11.1, 0.003))
q2m = U2(54) - U2(60 - 0.27)
vem = math.sqrt(1 / (81 * 0.27))
ok("標準2 (3) 月面に着く速さ ≈ 0.205 v_esc ≈ 2.3 km/s、月の脱出速度 ≈ 0.214 v_esc ≈ 2.4 km/s",
   near(math.sqrt(q2m), 0.205, 0.003), near(math.sqrt(q2m) * 11.2, 2.3, 0.01), near(vem, 0.214, 0.003), near(vem * 11.2, 2.4, 0.01))

# 標準3　抵抗を受けると速くなる衛星
GMs, mm, D, rt = sp.symbols("GM m D r", positive=True)
rs = sp.Function("r")(t)
vs = sp.sqrt(GMs / rs)
Es = -GMs * mm / (2 * rs)
rdot = sp.solve(sp.diff(Es, t) + D * vs, sp.diff(rs, t))[0]
ok("標準3 (1)(2) dE/dt = −Dv から dv/dt = +D/m", zero(sp.diff(vs, t).subs(sp.diff(rs, t), rdot) - D / mm))
T3s = 2 * sp.pi * sp.sqrt(rs**3 / GMs)
rp_ = sp.symbols("r_p", positive=True)
ok("標準3 (3) 1周での半径の変化 r′T = −(D/m)T²/π", zero((rdot * T3s + D / mm * T3s**2 / sp.pi).subs(rs, rp_)))
ok("標準3 (4) 引力の、進む向きの成分 (GMm/r²)|r′|/v = 2D", zero(GMs * mm / rs**2 * (-rdot) / vs - 2 * D))
T3 = 2 * pi * math.sqrt(6.8e6**3 / 3.98e14)
d3 = 5.0e-7 * 5.6e3**2 / pi
ok("標準3 (3) r = 6.8×10⁶ m で T ≈ 5.6×10³ s、D/m = 5.0×10⁻⁷ m/s² なら1周に約 5.0 m、1日に約 77 m",
   near(T3, 5.6e3, 0.005), near(d3, 5.0, 0.01), near(d3 * 86400 / 5.6e3, 77, 0.01))
s3 = solve_ivp(lambda tt, s: [s[2], s[3], -s[0] / math.hypot(s[0], s[1])**3 - 1e-5 * s[2] / math.hypot(s[2], s[3]),
                              -s[1] / math.hypot(s[0], s[1])**3 - 1e-5 * s[3] / math.hypot(s[2], s[3])],
               (0, 2 * pi * 20), [1, 0, 0, 1], method="DOP853", rtol=1e-11, atol=1e-13)
ok("標準3 (2) 運動を追っても、速さは (D/m)t だけ増える（20周、D/m = 10⁻⁵）",
   near(math.hypot(s3.y[2, -1], s3.y[3, -1]) - 1, 1e-5 * 40 * pi, 0.03))

# 標準4　正三角形の3つの星
rng = np.random.default_rng(6)
good = True
for _ in range(5):
    M3 = rng.uniform(0.5, 5, 3)
    P3 = np.array([[0, 0], [1, 0], [0.5, math.sqrt(3) / 2]])
    CM = (M3[:, None] * P3).sum(0) / M3.sum()
    for i in range(3):
        acc = sum(M3[j] * (P3[j] - P3[i]) / np.linalg.norm(P3[j] - P3[i])**3 for j in range(3) if j != i)
        good &= np.allclose(acc, -M3.sum() * (P3[i] - CM))
ok("標準4 (1)(2) 一辺 d の正三角形なら、どんな質量でも a_i = −(G(m1+m2+m3)/d³)(r_i − R)、等質量なら ω² = 3Gm/d³", good)
def line3(ms, xs):
    cm = sum(a * b for a, b in zip(ms, xs)) / sum(ms)
    out = []
    for i in range(3):
        acc = sum(ms[j] * (xs[j] - xs[i]) / abs(xs[j] - xs[i])**3 for j in range(3) if j != i)
        out.append(-acc / (xs[i] - cm) if abs(xs[i] - cm) > 1e-12 else 0)
    return out
ok("標準4 (3) 一直線に等間隔：等質量なら ω² = 5Gm/(4d³)、質量 m, m, 2m では必要な ω² が 6/5, 4, 5/3（×Gm/d³）とばらばら",
   np.allclose(line3((1, 1, 1), (-1, 0, 1)), (1.25, 0, 1.25)), np.allclose(line3((1, 1, 2), (-1, 0, 1)), (6 / 5, 4, 5 / 3)))

# 標準5　レーダーの画面から
rA, vrA, wA = 5000.0, -200.0, 0.030
vpA = rA * wA
ok("標準5 (1) 速度の成分 (−200, 150) m/s、速さ 250 m/s", near(vpA, 150, 1e-9), near(math.hypot(vrA, vpA), 250, 1e-9))
acc5 = lambda r2, w2: (r2 - rA * wA**2, 2 * vrA * wA + rA * w2)
ok("標準5 (2) A：r″ = 4.5、φ″ = 2.4×10⁻³ なら加速度は (0, 0)", all(abs(x) < 1e-9 for x in acc5(4.5, 2.4e-3)))
# 直交座標でまっすぐ飛ばして、r(t)・φ(t) を数値で微分し、最も近づく時刻と距離を出す
xA = lambda tt: np.array([rA + vrA * tt, vpA * tt])
hh = 1e-2
rn = lambda tt: np.hypot(*xA(tt)); pn = lambda tt: math.atan2(xA(tt)[1], xA(tt)[0])
ok("標準5 (2) まっすぐ飛ぶ飛行機を数値で追っても r″ = 4.5 m/s²、φ″ = 2.4×10⁻³ rad/s²",
   near((rn(hh) - 2 * rn(0) + rn(-hh)) / hh**2, 4.5, 1e-3), near((pn(hh) - 2 * pn(0) + pn(-hh)) / hh**2, 2.4e-3, 1e-3))
mA = minimize_scalar(rn, bounds=(0, 60), method="bounded", options={"xatol": 1e-9})
ok("標準5 (2) 最も近づくのは 16 s 後、距離 3.0 km（r²φ′/v とも一致）", near(mA.x, 16, 1e-5), near(mA.fun, 3000, 1e-6), near(rA**2 * wA / 250, 3000, 1e-9))
aB = acc5(0, 0); par = (aB[0] * vrA + aB[1] * vpA) / 250
ok("標準5 (3) B：加速度 (−4.5, −12) m/s²、大きさ ≈ 12.8、進む向き −3.6、垂直 12.3 m/s²",
   near(aB[0], -4.5, 1e-9), near(aB[1], -12, 1e-9), near(math.hypot(*aB), 12.8, 0.002), near(par, -3.6, 1e-9),
   near(math.sqrt(aB[0]**2 + aB[1]**2 - par**2), 12.3, 1e-9))

# 標準6　どこで加速するのが得か
e6 = 0.28
ok("標準6 (1) r_min = 9d、r_max = 16d で e = 0.28、近点の速さは脱出速度の 0.8 倍、遠点は 0.6 倍",
   near((16 - 9) / 25, e6, 1e-9), near(math.sqrt((1 + e6) / 2), 0.8, 1e-9), near(math.sqrt((1 - e6) / 2), 0.6, 1e-9))
ok("標準6 (2) 足りない速さ：近点 0.20 v1、遠点 0.30 v1（v1 = 近点での脱出速度、遠点の脱出速度は 0.75 v1）",
   near(math.sqrt(9 / 16), 0.75, 1e-9), near(0.4 * 0.75, 0.30, 1e-9), near(9 * 0.8, 16 * 0.6 * 0.75, 1e-9))
v6 = 0.45 + 0.20
E6 = v6**2 - 0.75**2  # (1/2)v² − GM/r を v1²/2 で割ったもの。GM/(9d) = 1/2 v1²
a6 = -9 / E6 / 2
ok("標準6 (3) 遠点で 0.20 v1 足しても v = 0.65 v1 < 0.75 v1 でとらわれたまま。新しい遠点は約 48d",
   v6 < 0.75, near(2 * a6 - 16, 48, 0.01), v6 > 0.75 / math.sqrt(2))
ok("標準6 (3) 同じ 0.20 v1 で増える 1 kg あたりのエネルギー：近点 0.18 v1²、遠点 0.11 v1²",
   near((1 - 0.64) / 2, 0.18, 1e-9), near((0.65**2 - 0.45**2) / 2, 0.11, 1e-9))

# 標準7　3回の観測
A7 = np.array([[1, 1, 0], [1, 0, 1], [1, -1, 0]], float)
c7 = np.linalg.solve(A7, [1 / 1.40, 1 / 1.30, 1 / 2.60])
p7 = 1 / c7[0]; e7 = math.hypot(c7[1], c7[2]) * p7; th7 = math.degrees(math.atan2(c7[2], c7[1])); a7 = p7 / (1 - e7**2)
ok("標準7 (2) p = 1.82 au、e = 0.50、近点の向き cosθ0 = 3/5・sinθ0 = 4/5（θ0 ≈ 53°）",
   near(p7, 1.82, 1e-9), near(e7, 0.5, 1e-9), near(c7[1] * p7 / e7, 0.6, 1e-9), near(c7[2] * p7 / e7, 0.8, 1e-9), near(th7, 53, 0.003))
ok("標準7 (3) a ≈ 2.43 au、周期 ≈ 3.8 年、近点 ≈ 1.21 au、遠点 3.64 au、θ = 270° では ≈ 3.03 au",
   near(a7, 2.43, 0.002), near(a7**1.5, 3.8, 0.006), near(p7 / (1 + e7), 1.21, 0.003), near(p7 / (1 - e7), 3.64, 1e-9),
   near(1 / (c7[0] - c7[2]), 3.03, 0.002))

# 標準8　春分から秋分まで
e8s = 0.017
fr = 0.5 - 2 * e8s / pi
ex = quad(lambda f: 1 / (1 + e8s * math.cos(f))**2, -pi / 2, pi / 2)[0] / quad(lambda f: 1 / (1 + e8s * math.cos(f))**2, -pi, pi)[0]
ok("標準8 (2) 近点側の半分にかかる時間は T(1/2 − 2e/π)：約 179 日と 186 日、差 4eT/π ≈ 7.9 日（正しい積分とも合う）",
   near(fr, ex, 1e-4), near(365 * fr, 179, 0.003), near(365 * (1 - fr), 186, 0.003), near(4 * e8s * 365 / pi, 7.9, 0.001))
ok("標準8 (1) 近点と遠点での角速度の比 ((1+e)/(1−e))² ≈ 1 + 4e ≈ 1.07",
   near(((1 + e8s) / (1 - e8s))**2, 1 + 4 * e8s, 0.003), near(1 + 4 * e8s, 1.07, 0.003))

# 標準9　台の上の球と、穴の下のおもり
M_, g0, r1_ = sp.symbols("M g r_1", positive=True)
U9 = L**2 / (2 * m * r**2) + M_ * g0 * r
L2 = sp.solve(U9.subs(r, r1_) - U9.subs(r, 2 * r1_), L)[0]**2
ok("標準9 (2) r1 と 2r1 のあいだを行き来する速さ v1 = √(8Mgr1/(3m))", zero(L2 / (m * r1_)**2 - sp.Rational(8, 3) * M_ * g0 * r1_ / m))
v9 = math.sqrt(8 / 3 * 2 * 9.8 * 0.30)
ok("標準9 (2) m = 0.10 kg、M = 0.20 kg、r1 = 0.30 m で v1 ≈ 4.0 m/s、遠いところで ≈ 2.0 m/s、円軌道の半径は (8/3)^{1/3} r1 ≈ 0.42 m",
   near(v9, 4.0, 0.011), near(v9 / 2, 2.0, 0.011), near((8 / 3)**(1 / 3) * 0.30, 0.42, 0.01))
r09 = sp.symbols("r_0", positive=True)
Lc2 = m * M_ * g0 * r09**3
wr2 = sp.diff(U9, r, 2).subs(r, r09).subs(L**2, Lc2) / (m + M_)
wp2 = Lc2 / (m**2 * r09**4)
ok("標準9 (3) ω_r² = 3Mg/((m+M)r0)、ω_φ² = Mg/(mr0)、比 √(3m/(m+M))、M = 2m で1",
   zero(sp.simplify(wr2) - 3 * M_ * g0 / ((m + M_) * r09)), zero(wp2 - M_ * g0 / (m * r09)),
   zero((wr2 / wp2).subs(M_, 2 * m) - 1))
s9 = solve_ivp(lambda tt, s: [s[1], (0.10 * 0.30**2 * v9**2 * 0.30**2 / s[0]**3 / 0.30**2 * 1 - 0.20 * 9.8) / 0.30], (0, 1.0), [0.30, 0],
               rtol=1e-10, atol=1e-12, dense_output=True, max_step=0.001)
ok("標準9 (2) 運動を追っても r は 0.30 m と 0.60 m のあいだ", near(s9.y[0].max(), 0.60, 1e-4), near(s9.y[0].min(), 0.30, 1e-4))

# 標準10　太陽のまわりのちり
de = sp.symbols("delta", positive=True)
k_, ka = sp.symbols("k kappa", positive=True)
f10 = -k_ / r**2 - ka * r
ratio10 = sp.simplify((3 + r * sp.diff(f10, r) / f10).subs(ka, de * k_ / r**3))
ok("標準10 (1)(2) ω_r²/ω_φ² = (1+4δ)/(1+δ)、δ = κr0³/k = （軌道の内側のちりの質量）/（太陽の質量）",
   zero(ratio10 - (1 + 4 * de) / (1 + de)),
   zero(sp.Rational(4, 3) * sp.pi * Gs * rho1 * m * r**3 / (Gs * M_ * m) - (sp.Rational(4, 3) * sp.pi * rho1 * r**3) / M_))
D10 = 2 * sp.pi * (sp.sqrt((1 + de) / (1 + 4 * de)) - 1)
ok("標準10 (2) 1周あたり Δ ≈ −3πδ（近点は逆向きにもどる）", sp.series(D10, de, 0, 2).removeO().coeff(de, 1) == -3 * sp.pi)
dl = 5.0e-7 / (3 * pi)
ok("標準10 (3) 43秒角/100年 ÷ 415周 ≈ 5.0×10⁻⁷ rad/周。大きさを合わせるちりは δ ≈ 5.3×10⁻⁸、約 1.1×10²³ kg（月の約 1.4 倍）",
   near(43 / 415 / 206265, 5.0e-7, 0.006), near(dl, 5.3e-8, 0.002), near(dl * MS, 1.1e23, 0.04), near(dl * MS / 7.35e22, 1.4, 0.04))

# ───────────────────────── 発展 ─────────────────────────
# 発展1　いちばん小さな速さで届く
B = sp.symbols("beta", positive=True)
sb, cb = sp.sin(B), sp.cos(B)
aa = R * (1 + sb) / 2
v02 = GMs * (2 / R - 1 / aa)
ok("発展1 (1) a = R(1+sinβ)/2、v0² = (2GM/R) sinβ/(1+sinβ)", zero(v02 - 2 * GMs / R * sb / (1 + sb)))
def reach(v0sq, al, R0=1.0):  # GM = R = 1、鉛直から al の向きに速さ √v0sq。着地までの中心角
    a = 1 / (2 - v0sq); p = v0sq * math.sin(al)**2; e = math.sqrt(max(0.0, 1 - p / a))
    if e == 0: return 2 * pi
    cf = (p - 1) / e
    return 2 * (pi - math.acos(max(-1, min(1, cf))))
okk = True
for be in (0.2, pi / 6, 0.9, 1.3):
    vv = 2 * math.sin(be) / (1 + math.sin(be))
    als = np.linspace(0.02, pi / 2 - 0.0005, 6001)
    rmax = max(reach(vv, al) for al in als); ibest = als[int(np.argmax([reach(vv, al) for al in als]))]
    okk &= abs(rmax - 2 * be) < 1e-5 and abs(ibest - (pi / 4 + be / 2)) < 2e-3
ok("発展1 (1)(2) 向きを変えて調べると、その速さで届くいちばん遠い点の中心角が 2β、向きは鉛直から 45° + β/2（水平から 45° − β/2）", okk)
ee = R * cb / (2 * aa)
ok("発展1 (2) p = R sinβ、sin²α = (1+sinβ)/2、最高点の高さ (R/2)(sinβ + cosβ − 1)",
   zero(aa * (1 - ee**2) - R * sb), zero(sp.simplify(GMs * R * sb / (R**2 * v02)) - (1 + sb) / 2),
   zero(aa * (1 + ee) - R - R / 2 * (sb + cb - 1)))
ok("発展1 (2) β = 30°：v0 = v_esc/√3 ≈ 6.5 km/s、水平から 30°、高さ ≈ 0.18R ≈ 1.2×10³ km",
   near(vescE / math.sqrt(3), 6.5e3, 0.01), near((0.5 + math.cos(pi / 6) - 1) / 2, 0.18, 0.02), near((0.5 + math.cos(pi / 6) - 1) / 2 * RE, 1.2e6, 0.03))
g__ = sp.symbols("g", positive=True)
ok("発展1 (3) β → 0：v0² ≈ g×(2Rβ)、高さ ≈ (距離)/4、45°。β = 90°：v0² = GM/R、高さ0、水平（すれすれの円軌道）",
   sp.limit(v02.subs(GMs, g__ * R**2) / (g__ * 2 * R * B), B, 0) == 1,
   sp.limit(R / 2 * (sb + cb - 1) / (2 * R * B / 4), B, 0) == 1,
   zero(v02.subs(B, sp.pi / 2) - GMs / R), zero((sb + cb - 1).subs(B, sp.pi / 2)))

# 発展2　星が突然軽くなる
Mt, Dl, d = sp.symbols("M Delta d", positive=True)
Mp = Mt - Dl
v2s = Gs * Mt / d
E2 = v2s / 2 - Gs * Mp / d
ok("発展2 (1) 質量 1 kg あたりの E′ = G(2ΔM − M)/(2d)：ΔM < M/2 ならとらわれたまま", zero(E2 - Gs * (2 * Dl - Mt) / (2 * d)))
ap2 = sp.simplify(-Gs * Mp / (2 * E2)); ep2 = sp.simplify(v2s * d / (Gs * Mp) - 1)
ok("発展2 (2) a′ = d(M−ΔM)/(M−2ΔM)、e = ΔM/(M−ΔM)、近点は d", zero(ap2 - d * Mp / (Mt - 2 * Dl)), zero(ep2 - Dl / Mp), zero(ap2 * (1 - ep2) - d))
ok("発展2 (2) 5・3（失う 3）：e = 0.6、a′ = 2.5d、遠点 4d、周期は 5 倍",
   near(3 / 5, 0.6), near(5 / 2, 2.5), near(2.5 * 1.6, 4), near(math.sqrt(2.5**3 * 8 / 5), 5, 1e-9))
# 2つの星を直接追う（G=1, 質量 5→2 と 3、d=1）
Mt0 = 8.0; v00 = math.sqrt(Mt0)
def two2(tt, s):
    x = s[:2] - s[2:4]; q = np.linalg.norm(x); 
    return np.concatenate([s[4:6], s[6:8], -3 * x / q**3, 2 * x / q**3])
y0 = [3 / 8, 0, -5 / 8, 0, 0, 3 / 8 * v00, 0, -5 / 8 * v00]
Tn = 5 * 2 * pi / v00
z2 = solve_ivp(two2, (0, Tn), y0, method="DOP853", rtol=1e-11, atol=1e-13, t_eval=np.linspace(0, Tn, 5001))
sep = np.hypot(z2.y[0] - z2.y[2], z2.y[1] - z2.y[3])
Vcm = (2 * z2.y[5] + 3 * z2.y[7]) / 5
ok("発展2 (2) 2つの星の運動を直接追っても、最も離れて 4d、5周期分でもとの距離",
   near(sep.max(), 4, 1e-5), near(sep[-1], 1, 1e-5))
ok("発展2 (3) 残った2つの重心の速さ ΔM·m2 v/(MM′) = 9v/40 = 0.225v（軽くなった星の速度と逆向き）",
   near(-Vcm[0], 3 * 3 / (8 * 5) * v00, 1e-9), near(9 / 40, 0.225, 1e-9), Vcm[0] < 0)
ok("発展2 (3) M′ = 3M/8 まで減ると、遠く離れたときの相対の速さは v√(1 − 2M′/M) = v/2",
   near(math.sqrt(1 - 2 * 3 / 8), 0.5, 1e-9), zero(2 * E2 - v2s * (1 - 2 * Mp / Mt)))

# 発展3　中心を通る円
ph = sp.symbols("phi", real=True)
u3 = 1 / (2 * R * sp.cos(ph))
f3 = -(L**2 * u3**2 / m) * (sp.diff(u3, ph, 2) + u3)
ok("発展3 (1) f(r) = −8R²L²/(m r⁵)", zero(f3 + 8 * R**2 * L**2 * u3**5 / m))
U3 = -2 * R**2 * L**2 / (m * r**4)
ok("発展3 (2) U = −2R²L²/(m r⁴)、速さ 2RL/(m r²)、E = 0",
   zero(-sp.diff(U3, r) + 8 * R**2 * L**2 / (m * r**5)), zero(m * (2 * R * L / (m * r**2))**2 / 2 + U3))
ok("発展3 (2) 最も遠い点から中心まで πmR²/L（有限）。半円の面積 ÷ 面積速度とも同じ",
   zero(sp.integrate(m * (2 * R * sp.cos(ph))**2 / L, (ph, 0, sp.pi / 2)) - sp.pi * m * R**2 / L), zero((sp.pi * R**2 / 2) / (L / (2 * m)) - sp.pi * m * R**2 / L))
Ue3 = U3 + L**2 / (2 * m * r**2)
rc = sp.solve(sp.diff(Ue3, r), r)[0]
ok("発展3 (3) 円軌道の半径 2√2 R、山の高さ L²/(32mR²) > 0、不安定。U_eff = 0 は r = 2R",
   zero(rc - 2 * sp.sqrt(2) * R), zero(Ue3.subs(r, rc) - L**2 / (32 * m * R**2)), sp.simplify(sp.diff(Ue3, r, 2).subs(r, rc)).is_negative,
   sp.solve(Ue3, r) == [2 * R])
s33 = orbit(lambda q: -8 / q**5, (2, 0), (0, 0.5), pi * 0.95, 2001)
ok("発展3 (1) 運動を追っても、中心 (R, 0)・半径 R の円の上（R = m = L = 1）", np.max(np.abs(np.hypot(s33.y[0] - 1, s33.y[1]) - 1)) < 1e-5)

# 発展4　速度の矢印の先が描く円
ec, kL = sp.symbols("e V", positive=True)  # V = k/L
vx, vy = -kL * sp.sin(ph), kL * (ec + sp.cos(ph))
ok("発展4 (1) dv/dφ = −(k/L)e_r、速度の先は中心 (0, ek/L)・半径 k/L の円",
   zero(sp.diff(vx, ph) + kL * sp.cos(ph)), zero(sp.diff(vy, ph) + kL * sp.sin(ph)), zero(vx**2 + (vy - ec * kL)**2 - kL**2))
rphi = (L / m) / (vy * sp.cos(ph) - vx * sp.sin(ph))
ok("発展4 (2) L = m r v_φ から r = (L²/(mk))/(1 + e cosφ)", zero(rphi.subs(kL, k_ / L) - (L**2 / (m * k_)) / (1 + ec * sp.cos(ph))))
ok("発展4 (3) E = (m/2){(ek/L)² − (k/L)²} が mk²(e²−1)/(2L²) と一致。e > 1 では接線の長さ = 遠くでの速さ",
   zero((m / 2 * (ec**2 - 1) * kL**2).subs(kL, k_ / L) - m * k_**2 * (ec**2 - 1) / (2 * L**2)))
s44 = orbit(lambda q: -1 / q**2, (1 / 1.6, 0), (0, 1.6), 30, 3001)
ok("発展4 (3) e = 0.6 の運動を追っても、速度の先は中心 (0, 0.6)・半径 1 の円（k/L = 1）。近点 1.6、遠点 0.4",
   np.max(np.abs(np.hypot(s44.y[2], s44.y[3] - 0.6) - 1)) < 1e-7, near(np.hypot(s44.y[2], s44.y[3]).min(), 0.4, 1e-4))
s45 = orbit(lambda q: -1 / q**2, (1 / 2.25, 0), (0, 2.25), 3e5, 11)
ok("発展4 (3) e = 5/4 の遠くでの速さは (3/4)k/L（接線の長さ √(e²−1)）", near(math.hypot(s45.y[2, -1], s45.y[3, -1]), 0.75, 1e-3), near(math.sqrt(1.25**2 - 1), 0.75, 1e-9))

# 発展5　花びら
nu, C = sp.symbols("nu C", positive=True)
cc = (1 - nu**2) * L**2 / m
u5 = m * k_ / (nu**2 * L**2) + C * sp.cos(nu * ph)
ok("発展5 (1) f = −k/r² − c/r³、ν² = 1 − mc/L²：1/r = mk/(ν²L²) + C cos νφ、p = (L² − mc)/(mk)",
   zero(-(L**2 * u5**2 / m) * (sp.diff(u5, ph, 2) + u5) - (-k_ * u5**2 - cc * u5**3)), zero(nu**2 * L**2 / (m * k_) - (L**2 - m * cc) / (m * k_)))
c5 = sp.symbols("c", positive=True)
nn = sp.sqrt(1 - m * c5 / L**2)
ok("発展5 (2) Δ = 2π(1/ν − 1) ≈ πmc/L²", zero(sp.series(2 * sp.pi * (1 / nn - 1), c5, 0, 2).removeO().coeff(c5, 1) - sp.pi * m / L**2))
f5 = -k_ / r**2 - c5 / r**3
r05 = (L**2 - m * c5) / (m * k_)
ok("発展5 (2) 円に近い軌道の ω_r²/ω_φ² も ν² = 1 − mc/L² と一致", zero((3 + r * sp.diff(f5, r) / f5).subs(r, r05) - (1 - m * c5 / L**2)))
# ν = 4/5、p = 1、e = 1/2、k = m = 1：L² = p k/ν² = 25/16、c = (9/25)L² = 9/16
L5 = 1.25; cn = 9 / 16
s55 = orbit(lambda q: -1 / q**2 - cn / q**3, (1 / 1.5, 0), (0, L5 * 1.5), 60, 200001)
q5b = np.hypot(s55.y[0], s55.y[1]); f5b = np.unwrap(np.arctan2(s55.y[1], s55.y[0]))
idx = [i for i in range(1, len(q5b) - 1) if q5b[i] < q5b[i - 1] and q5b[i] < q5b[i + 1]]
a5 = 1 / (1 - 0.25)
ok("発展5 (2)(3) mc/L² = 9/25：ν = 4/5、近点は 1.25 周（450°）ごと、Δ = 90°。5周で閉じ、近点は4か所",
   near(cn / L5**2, 9 / 25, 1e-9), near(math.degrees(f5b[idx[0]]), 450, 1e-3), near(math.degrees(f5b[idx[3]]), 1800, 1e-3))
ok("発展5 (3) 近点から次の近点までの時間 2π√(ma³/k) は c によらない（a = p/(1−e²)）", near(s55.t[idx[0]], 2 * pi * a5**1.5, 1e-3))

# ───────────────────────── 総合 ─────────────────────────
# 総合1　木星に助けてもらう
VE, au, yr = 30.0, 1.50e11, 1.0
VJ = VE / math.sqrt(5)
ok("総合1 (1) 木星の速さ 30/√5 ≈ 13.4 km/s、周期 5√5 ≈ 11.2 年", near(VJ, 13.4, 0.002), near(5**1.5, 11.2, 0.003))
vp1 = VE * math.sqrt(2 - 1 / 5)
vinf = vp1 - VE
ok("総合1 (2) a = 5 au、e = 0.8：近点で 30√(9/5) ≈ 40.2 km/s、地球に対して 10.2 km/s、地表から ≈ 15.2 km/s",
   near(1 - 1 / 5, 0.8), near(vp1, 40.2, 0.002), near(vinf, 10.2, 0.006), near(math.hypot(11.2, vinf), 15.2, 0.002))
p1 = 5 * (1 - 0.64)
cf = (p1 / 5 - 1) / 0.8
vphi = VE * math.sqrt(p1) / 5 / VJ; vrr = VE * 0.8 / math.sqrt(p1) * math.sqrt(1 - cf**2) / VJ
ok("総合1 (3) 木星の軌道では cosφ = −4/5（短軸の端、φ ≈ 143°）、速度は (4/5, 3/5)V_J で、速さは木星と同じ",
   near(cf, -0.8, 1e-9), near(math.degrees(math.acos(cf)), 143, 0.002), near(vrr, 0.8, 1e-9), near(vphi, 0.6, 1e-9))
fr1 = 0.25 - 0.8 / (2 * pi)
num = quad(lambda f: (p1 / (1 + 0.8 * math.cos(f)))**2, 0, math.acos(-0.8))[0] / 2 / (pi * 25 * 0.6)
ok("総合1 (4) かかる時間 T(1/4 − e/(2π)) ≈ 1.4 年（面積を直接積分しても同じ）、そのあいだに木星は約 44° 進み、出発のとき木星は 99° 先",
   near(fr1, num, 1e-9), near(5**1.5 * fr1, 1.4, 0.03), near(360 * fr1, 44, 0.005), near(math.degrees(math.acos(-0.8)) - 360 * fr1, 99, 0.002))
u1 = np.array([0.8, 0.6 - 1.0]) * VJ
ok("総合1 (5) 木星から見た速度 (4/5, −2/5)V_J、速さ 12.0 km/s", near(np.hypot(*u1), 12.0, 1e-9))
GMJ, RJ = 1.27e17, 7.1e7
rp = (math.sqrt(2) - 1) * GMJ / 12.0e3**2
ok("総合1 (5)(6) e_J = 1 + r_p u²/(GM_J)、sin(χ/2) = 1/e_J：χ = 90° なら e_J = √2、r_p ≈ 3.7×10⁸ m ≈ 5.1 R_J",
   near(2 * math.asin(1 / math.sqrt(2)), pi / 2, 1e-9), near(rp, 3.7e8, 0.015), near(rp / RJ, 5.1, 0.01))
uh = 1.0; rpn = math.sqrt(2) - 1  # GM = 1, u = 1
vpn = math.sqrt(uh**2 + 2 / rpn)
s1a = orbit(lambda q: -1 / q**2, (rpn, 0), (0, vpn), 4e4, 11)
ang = 2 * (math.atan2(s1a.y[3, -1], s1a.y[2, -1]) - pi / 2)
ok("総合1 (5) 双曲線の運動を追っても、向きの変わる角は 90°", near(abs(math.degrees(ang)), 90, 1e-3))
w1 = np.array([0.4, 0.8 + 1.0]) * VJ
v2e = math.sqrt(2) * VJ
ok("総合1 (7) 通りすぎたあと (2/5, 9/5)V_J ≈ 24.7 km/s > √2 V_J ≈ 19.0 km/s、太陽から遠く離れて ≈ 15.9 km/s",
   near(np.hypot(*w1), 24.7, 0.003), near(v2e, 19.0, 0.003), near(np.hypot(*w1)**2, 612, 1e-9), near(math.sqrt(612 - 360), 15.9, 0.003))
vd = math.sqrt(252 + 2 * VE**2)
ok("総合1 (7) 木星なしで同じ速さを残すには、地表から ≈ 19.0 km/s が要る", near(math.hypot(11.2, vd - VE), 19.0, 0.003))
ok("総合1 (8) 1 kg あたり V_J·Δu = (6/5)V_J² ≈ 2.2×10⁸ J 増える（運動エネルギーの差 (612 − 180)/2 = 216 と一致）。1000 kg の探査機で木星は ≈ 8.5×10⁻²¹ m/s 遅くなる",
   near(1.2 * VJ**2, 216, 1e-9), near((612 - 180) / 2, 216, 1e-9), near(216e6, 2.2e8, 0.02), near(1000 * 1.2 * VJ * 1e3 / 1.9e27, 8.5e-21, 0.01))

# 総合2　星の揺れと影
Td = 2.92
ok("総合2 (1) T = 2.92 日 = 1/125 年 → a = 1/25 au = 6.0×10⁹ m、速さ 5×30 = 150 km/s",
   near(Td / 365, 1 / 125, 1e-9), near((1 / 125)**(2 / 3), 1 / 25, 1e-9), near(au / 25, 6.0e9, 1e-9), near(2 * pi * 6.0e9 / (Td * 86400), 1.5e5, 0.005),
   near((G * MS * (Td * 86400)**2 / (4 * pi**2))**(1 / 3), 6.0e9, 0.003))
ok("総合2 (2) 150 m/s ÷ 150 km/s = 1/1000 → m = 2.0×10²⁷ kg、重心は星の中心から ≈ 6.0×10⁶ m、M + m にしても a は 0.03% しか変わらない",
   near(MS / 1000, 2.0e27), near(6.0e9 / 1001, 6.0e6, 0.002), near((1.001**(1 / 3) - 1) * 100, 0.03, 0.12))
Rp = 7.0e8 / 10; mp = 2.0e27
rhop = mp / (4 / 3 * pi * Rp**3)
ok("総合2 (3) 影 1/100 → 半径 7.0×10⁷ m、密度 ≈ 1.4×10³ kg/m³（星と同じ）、表面の重力 ≈ 27 m/s²、脱出速度 ≈ 62 km/s",
   near(rhop, 1.4e3, 0.01), near(MS / (4 / 3 * pi * 7.0e8**3), rhop, 1e-9), near(G * mp / Rp**2, 27, 0.01), near(math.sqrt(2 * G * mp / Rp), 6.2e4, 0.005))
tau = 2 * 7.0e8 / 1.5e5
rs2 = 3 * (Td * 86400) / (pi**2 * G * tau**3)
ok("総合2 (4) かげる時間 τ = 2R/v ≈ 9.3×10³ s ≈ 2.6 時間、ρ = 3T/(π²Gτ³) ≈ 1.4×10³ kg/m³（星の質量も半径も使わない）",
   near(tau, 9.3e3, 0.005), near(tau / 3600, 2.6, 0.003), near(rs2, 1.4e3, 0.02))
Rst, Tst, tst, Mst, ast = sp.symbols("R T tau M a", positive=True)
ok("総合2 (4) 式：M = 4π²a³/(GT²)、R = πaτ/T から ρ = 3T/(π²Gτ³)",
   zero((4 * sp.pi**2 * ast**3 / (Gs * Tst**2)) / (sp.Rational(4, 3) * sp.pi * (sp.pi * ast * tst / Tst)**3) - 3 * Tst / (sp.pi**2 * Gs * tst**3)))
e2 = (165 - 135) / (165 + 135)
ok("総合2 (5) +165 と −135 m/s → e = 0.10、近点 5.4×10⁹ m、遠点 6.6×10⁹ m（k/L にあたる平均の幅は 150 m/s のまま）",
   near(e2, 0.10, 1e-9), near(6.0e9 * 0.9, 5.4e9, 1e-9), near(6.0e9 * 1.1, 6.6e9, 1e-9), near((165 + 135) / 2, 150, 1e-9))
def ring(rho):  # 質量1、半径1の輪が、面の中の r = rho の点を外向きに引く力（G = 1）
    return quad(lambda q: (math.cos(q) - rho) / (1 + rho**2 - 2 * rho * math.cos(q))**1.5, 0, 2 * pi)[0] / (2 * pi)
ok("総合2 (6) 半径 b の輪の内側では、外向きに Gm₂m r/(2b³)（r = 0.05b で 1% 以内、r = b/5 では約 5% 大きい）",
   near(ring(0.05), 0.025, 0.01), 1.03 < ring(0.2) / 0.1 < 1.08)
f26 = -k_ / r**2 + ka * r
ra = sp.simplify((3 + r * sp.diff(f26, r) / f26).subs(ka, de * k_ / r**3))
D26 = 2 * sp.pi * (sp.sqrt(1 / ra) - 1)
ok("総合2 (6) ω_r²/ω_φ² = (1−4δ)/(1−δ)、Δ ≈ +3πδ、δ = (m₂/2M)(a/b)³",
   zero(ra - (1 - 4 * de) / (1 - de)), sp.series(D26, de, 0, 2).removeO().coeff(de, 1) == 3 * sp.pi)
m2 = math.radians(0.27) / 125 / (3 * pi) * 2 * 125
ok("総合2 (7) 1年（125周）に 0.27° 進み、b = 5a（T₂ = 5√5 T ≈ 33 日）なら m₂/M ≈ 1.0×10⁻³、m₂ ≈ 2.0×10²⁷ kg。近点が1周するのに約 1300 年",
   near(m2, 1.0e-3, 0.005), near(5**1.5 * Td, 33, 0.012), near(m2 * MS, 2.0e27, 0.005), near(360 / 0.27, 1300, 0.03))

# 問題文で与える数と、「書き手への注意」の数
ok("注意 与える値：√5 ≈ 2.236、2^{1/3} ≈ 1.26、(8/3)^{1/3} ≈ 1.39、cos143° ≈ −0.80",
   near(math.sqrt(5), 2.236, 1e-4), near(2**(1 / 3), 1.26, 1e-3), near((8 / 3)**(1 / 3), 1.39, 0.003), near(math.cos(math.radians(143)), -0.80, 0.003))
ok("注意 標準7：1/1.40 = 1.3/1.82、1/1.30 = 1.4/1.82、1/2.60 = 0.7/1.82", near(1 / 1.40, 1.3 / 1.82, 1e-9), near(1 / 1.30, 1.4 / 1.82, 1e-9), near(1 / 2.60, 0.7 / 1.82, 1e-9))
ok("注意 標準8：本当の軌道（e = 0.0167、線と長い軸の角 77°）では差は約 7.6 日", near(4 * 0.0167 / pi * math.sin(math.radians(77)) * 365.25, 7.6, 0.01))
ok("注意 標準4：2つの星でも ω² = G(m1+m2)/d³ と同じ形", near(line3((3, 2, 1e-15), (0, 1, 1e6))[0], 5, 1e-6))
ok("注意 発展2：2.5³×8/5 = 25、総合1：V_J² = 180、その 4/5 が 144", near(2.5**3 * 8 / 5, 25, 1e-9), near(VJ**2, 180, 1e-9), near(0.8 * 180, 144, 1e-9))
ok("注意 総合2 (6) r = b/5 では輪の本当の力が約 5% 大きい", near(ring(0.2) / 0.1, 1.05, 0.01))
ok("注意 総合2 e = 0.10 のとき k/L にあたる速さは円軌道の値と 0.5% しか違わない", near(1 / math.sqrt(1 - 0.01) - 1, 0.005, 0.02))

# ───────────────────────── 時間の合計 ─────────────────────────
kihon = [15, 20, 15, 20, 15, 15, 20, 20, 20, 20]
hyojun = [35, 35, 30, 30, 30, 30, 30, 30, 35, 35]
hatten = [70, 65, 60, 60, 75]
sogo = [120, 110]
ok("時間 基本180・標準320・発展330・総合230、合計1060分 ≈ 17時間40分、27問",
   sum(kihon) == 180, sum(hyojun) == 320, sum(hatten) == 330, sum(sogo) == 230, sum(kihon + hyojun + hatten + sogo) == 1060, len(kihon + hyojun + hatten + sogo) == 27)
ok("時間がないときの道すじ（基本3・5・6・7・8、標準8・10、発展2、総合1）335分 ≈ 5時間35分",
   15 + 15 + 15 + 20 + 20 + 30 + 35 + 65 + 120 == 335)

import os, re
fn = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "p06.md")
if os.path.exists(fn):
    rows = re.findall(r"^\| ((?:基本|標準|発展|総合)\d+) \| ([^|]*) \| ([^|]*) \| ([^|]*) \| (\d+)分 \|", open(fn, encoding="utf-8").read(), re.M)
    cnt = {str(i): 0 for i in range(1, 9)}
    for q in rows:
        for x in re.findall(r"\d", re.sub(r"（.*", "", q[2])):
            cnt[x] += 1
    ok("表 p06.md の問題の数27・目安の合計1060分・節ごとの数 7,9,5,6,7,12,8,6",
       len(rows) == 27, sum(int(q[4]) for q in rows) == 1060, list(cnt.values()) == [7, 9, 5, 6, 7, 12, 8, 6])

# ───────────────────────── 読み物 ─────────────────────────
ok("読み物1章 月までの距離は地球の半径の約60倍、引力は 1/3600、9.8/3600 ≈ 2.7×10⁻³ m/s²、月の加速度とも一致",
   near(3.84e8 / RE, 60, 0.01), near(9.8 / 3600, 2.7e-3, 0.01), near(3.84e8 * (2 * pi / 2.36e6)**2, 2.7e-3, 0.01))
ok("読み物1章 60 kg の2人が 1 m 離れて引き合う力 ≈ 2.4×10⁻⁷ N", near(G * 3600, 2.4e-7, 0.005))
ok("読み物2章 地球の脱出速度 ≈ 11 km/s、5.0 km/s で真上に打つと約 1600 km（mgh の式では約 1300 km）",
   near(vescE, 1.1e4, 0.02), near(RE / (1 - 25e6 / (2 * gE * RE)) - RE, 1.6e6, 0.005), near(25e6 / 19.6, 1.3e6, 0.02))
ok("読み物2章 円軌道の速さの √2 倍が脱出速度", near(vescE / math.sqrt(gE * RE), math.sqrt(2), 1e-9))
ok("読み物3章 地球と月の重心は地球の中心から ≈ 4.7×10³ km（地表から約 1700 km の深さ）",
   near(7.35e22 / (5.97e24 + 7.35e22) * 3.84e8, 4.7e6, 0.01), near(RE - 7.35e22 / (5.97e24 + 7.35e22) * 3.84e8, 1.7e6, 0.01))
ok("読み物3章 月の質量は地球の約 1/81", near(5.97e24 / 7.35e22, 81, 0.005))
v7 = 7.9e3
ok("読み物4章 秒速 7.9 km の物体は1秒に 4.9 m 落ち、7.9 km 先の地面も 4.9 m 低い",
   near(0.5 * 9.8, 4.9, 1e-9), near(v7**2 / (2 * RE), 4.9, 0.005))
ok("読み物4章 月は1秒に約 1.0 km 進み、約 1.4 mm 落ちる",
   near(2 * pi * 3.84e8 / 2.36e6, 1.0e3, 0.03), near(0.5 * 2.72e-3, 1.4e-3, 0.03))
ok("読み物4章 図の U_eff/|U_min| = −2/x + 1/x²：最小は x = 1 で −1、E = −0.5 の折り返しは 2 ± √2",
   near(-2 + 1, -1), near(-2 / (2 - math.sqrt(2)) + 1 / (2 - math.sqrt(2))**2, -0.5, 1e-9), near(-2 / (2 + math.sqrt(2)) + 1 / (2 + math.sqrt(2))**2, -0.5, 1e-9))
ok("読み物5章 地球 e ≈ 0.017（近点と遠点の速さの差は約 3%）、ハレー彗星 e ≈ 0.97 で約 60 倍",
   near((1.52 - 1.47) / 2.99, 0.017, 0.02), near((1.017 / 0.983 - 1) * 100, 3.5, 0.02), near(1.967 / 0.033, 60, 0.01))
Ma = 2 * pi / 16
Ek = 1.0
for _ in range(60): Ek = Ek - (Ek - 0.5 * math.sin(Ek) - Ma) / (1 - 0.5 * math.cos(Ek))
f1 = 2 * math.degrees(math.atan(math.sqrt(1.5 / 0.5) * math.tan(Ek / 2)))
Mb = pi - 2 * pi / 16; Eb = 3.0
for _ in range(60): Eb = Eb - (Eb - 0.5 * math.sin(Eb) - Mb) / (1 - 0.5 * math.cos(Eb))
f2 = 180 - 2 * math.degrees(math.atan(math.sqrt(3) * math.tan(Eb / 2)))
ok("読み物5章 図の扇形（e = 0.5、周期の 1/8）：近点 ±66.5°、遠点 ±8.7°", near(f1, 66.5, 0.001), near(f2, 8.7, 0.005))
ok("読み物5章 火星 1.52 au → 約 1.9 年", near(1.52**1.5, 1.9, 0.015))
ok("読み物6章 逆2乗から 0.01 ずれると1周に約 1.8°、図の ω_r/ω_φ = 0.88 では約 49°",
   near(math.degrees(pi * 0.01), 1.8, 0.001), near(360 * (1 / 0.88 - 1), 49, 0.003))
ok("読み物6章 水星：100年に約574秒角、そのうち約43秒角（574 − 43 = 531）", 574 - 43 == 531)

print(f"── {'すべて OK' if bad == 0 else f'NG が {bad} 件'}")
sys.exit(1 if bad else 0)
