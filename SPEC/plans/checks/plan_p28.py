"""問題集 第28巻の目次案（/tmp/plans/p28.md）のねらいに書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import dblquad, quad, solve_ivp
from scipy.optimize import brentq, minimize_scalar

pi = math.pi
c = 3.00e8
eps0 = 8.85e-12
mu0 = 4e-7 * pi
e = 1.60e-19
m = 9.11e-31
re_ = 2.82e-15
tau = 6.27e-24
sT = 6.65e-29
Z0 = mu0 * c
ng = 0


def check(name, cond):
    global ng
    ok = bool(cond)
    print(("OK " if ok else "NG ") + name)
    if not ok:
        ng += 1


def rel(a, b, tol=0.02):
    return abs(a - b) <= tol * abs(b)


def zero(x):
    return sp.simplify(x) == 0


# ───────── 基本1：スイッチを入れた輪（D = 2b）
b = 0.30
check("基本1 近い点 b/c = 1.0 ns", rel(b / c, 1.0e-9))
check("基本1 近い半分が届く √5 b/c = 2.2 ns", rel(math.sqrt(5) * b / c, 2.2e-9))
check("基本1 遠い点 3b/c = 3.0 ns", rel(3 * b / c, 3.0e-9))


def Ay(T):  # b=1, D=2, c=1、係数 mu0 I0/4pi は略。T = ct/b
    if T <= 1:
        return 0.0
    ca = (5 - T * T) / 4
    al = pi if ca <= -1 else math.acos(ca)
    return 2 * quad(lambda f: math.cos(f) / math.sqrt(5 - 4 * math.cos(f)), 0, al)[0]


Ts = np.linspace(1.01, 2.99, 397)
vals = [Ay(T) for T in Ts]
check("基本1 A の最大は ct = √5 b のとき（電場の向きがそこで逆になる）", abs(Ts[int(np.argmax(vals))] - math.sqrt(5)) < 0.01)
check("基本1 ct > 3b では A は一定で、はじめの向きと同じ正の値が残る", abs(Ay(3.2) - Ay(5)) < 1e-9 and 0 < Ay(5) < max(vals))
check("基本1 中心角の半分 α：cosα = (D²+b²−c²t²)/(2Db)、ct=√5b で 90°", abs(math.acos((4 + 1 - 5) / 4) - pi / 2) < 1e-12)

# ───────── 基本2：近くでは遅れがほとんど見えない
x, t, th, r, w, p0, cc, e0 = sp.symbols("x t theta r omega p0 c epsilon0", positive=True)
k = w / cc
p = p0 * sp.cos(w * (t - r / cc))
phi = sp.cos(th) / (4 * sp.pi * e0) * (p / r**2 + sp.diff(p, t) / (r * cc))
psi = k * r - sp.atan(k * r)
phi2 = p0 * sp.cos(th) / (4 * sp.pi * e0 * r**2) * sp.sqrt(1 + k**2 * r**2) * sp.cos(w * t - psi)
f = sp.lambdify((r, t), (phi - phi2).subs({p0: 1, e0: 1, w: 1.3, cc: 1, th: 0.7}))
check("基本2 φ = (p0cosθ/4πε0r²)√(1+k²r²)cos(ωt−ψ)、ψ = kr − arctan kr", all(abs(f(a, s)) < 1e-12 for a in (0.1, 1.0, 7.0) for s in (0.0, 0.8, 2.9)))
check("基本2 kr ≪ 1 で ψ ≈ (kr)³/3", sp.series(x - sp.atan(x), x, 0, 5).removeO() == x**3 / 3)
check("基本2 ψ(0.1) = 3.3×10⁻⁴、ψ(1) = 0.215、ψ(10) = 8.53", rel(0.1 - math.atan(0.1), 3.3e-4, 0.01) and rel(1 - pi / 4, 0.215, 0.005) and rel(10 - math.atan(10), 8.53, 0.001))
check("基本2 kr ≫ 1 で ψ → kr − π/2", sp.limit(x - sp.atan(x) - (x - sp.pi / 2), x, sp.oo) == 0)
s = sp.symbols("s", positive=True)
g = sp.Function("g")
check("基本2 p(t−ε)+εp'(t−ε) は ε の1次を含まない（2次は −ε²p''/2）", zero(sp.series(sp.cos(t - s) + s * (-sp.sin(t - s)), s, 0, 3).removeO() - (sp.cos(t) + s**2 * sp.cos(t) / 2)))

# ───────── 基本3：見る向きで届く振動数が変わる
T = sp.symbols("T", real=True)
pdd = sp.Matrix([sp.diff(sp.cos(T), T, 2), 0, sp.diff(sp.cos(2 * T), T, 2)])  # qaω² を単位


def Efar(n):
    n = sp.Matrix(n)
    return sp.simplify(n * n.dot(pdd) - pdd)


check("基本3 x軸上：E ∝ (0,0,4cos2ωt)", Efar([1, 0, 0]) == sp.Matrix([0, 0, 4 * sp.cos(2 * T)]))
check("基本3 z軸上：E ∝ (cosωt,0,0)", Efar([0, 0, 1]) == sp.Matrix([sp.cos(T), 0, 0]))
Ey = Efar([0, 1, 0])
check("基本3 y軸上：Z = 8X²−4 の放物線の弧", zero(sp.expand_trig(Ey[2] - (8 * Ey[0] ** 2 - 4))))
check("基本3 電荷の道すじは z/a = 2(x/a)²−1", zero(sp.expand_trig(sp.cos(2 * T) - (2 * sp.cos(T) ** 2 - 1))))
av = lambda q: sp.integrate(sp.expand(q), (T, 0, 2 * sp.pi)) / (2 * sp.pi)
check("基本3 <|p̈|²> = 17/2、2つの振動数の電力の比 1:16、全体 17μ0q²a²ω⁴/(12πc)", av(pdd.dot(pdd)) == sp.Rational(17, 2) and av(sp.cos(T) * 4 * sp.cos(2 * T)) == 0 and av(16 * sp.cos(2 * T) ** 2) / av(sp.cos(T) ** 2) == 16)

# ───────── 基本4：そろえて置いた2本
d_ = sp.symbols("delta", real=True)
P2 = 2 * av((sp.cos(T) + sp.cos(T - d_)) ** 2)  # P1 = 2·<cos²> = 1 に規格化
check("基本4 P = 2P1(1+cosδ)：同位相 4P1、逆位相 0、δ の平均 2P1", zero(P2 - 2 * (1 + sp.cos(d_))) and P2.subs(d_, 0) == 4 and sp.simplify(P2.subs(d_, sp.pi)) == 0 and sp.simplify(sp.integrate(P2, (d_, 0, 2 * sp.pi)) / (2 * sp.pi)) == 2)
check("基本4 1本あたり 2P1（放射抵抗が2倍に見える）、N本なら N²P1・1本あたり NP1", 4 / 2 == 2 and all((N * 1.0) ** 2 / N == N for N in (2, 3, 10)))

# ───────── 基本5：放射する動き・しない動き
h, L, a0 = sp.symbols("h L a0", positive=True)
pa = (h + a0 * sp.cos(T)) + (-(h + a0 * sp.cos(T)))
check("基本5 (ア) 鏡のように動く同じ電荷2つ：p = 0", pa == 0)
R1 = sp.Matrix([sp.cos(T), sp.sin(T)]) * L / 2
pb = R1 - (-R1)
check("基本5 (イ) ±q の棒：|p̈| = qℓω²、P = μ0q²ℓ²ω⁴/(6πc)", sp.simplify(sp.diff(pb, T, 2).norm() - L) == 0)
check("基本5 (ウ) +q,+q の棒：p = 0", (R1 + (-R1)) == sp.zeros(2, 1))
check("基本5 (エ) 等間隔に並べた N 個の円運動は、N=1 を除き Σr = 0", all(abs(sum(np.exp(2j * pi * j / N) for j in range(N))) < 1e-12 for N in (2, 3, 7)))

# ───────── 基本6：2回の散乱
ps = sp.symbols("psi", real=True)
n2 = sp.Matrix([0, sp.sin(ps), sp.cos(ps)])
check("基本6 y方向に偏った光の真横散乱：sin²Θ = cos²ψ（±z で最大、±y で0、45°で半分）", zero(1 - n2.dot(sp.Matrix([0, 1, 0])) ** 2 - sp.cos(ps) ** 2) and sp.cos(sp.pi / 4) ** 2 == sp.Rational(1, 2))
check("基本6 1回目の微分断面積は真横で r_e²/2、自然光を直接当てると ψ によらず r_e²/2", (1 + sp.cos(sp.pi / 2) ** 2) / 2 == sp.Rational(1, 2) and zero((sp.cos(ps) ** 2 + sp.sin(ps) ** 2) / 2 - sp.Rational(1, 2)))

# ───────── 基本7：棒と輪
ex, ey, ez = sp.eye(3).col(0), sp.eye(3).col(1), sp.eye(3).col(2)


def tx(pv, mv, n=ex):  # 遠くの場の向き（E は μ0/4πr、cB の形）
    E = n * n.dot(pv) - pv + n.cross(mv)
    return E, n.cross(E)


tab = []
for pv, mv in ((ez, 0 * ez), (0 * ez, ez)):
    E, B = tx(pv, mv)
    tab.append([abs(E.dot(ez)), abs(E.dot(ey)), abs(B.dot(ez)), abs(B.dot(ey))])
check("基本7 受信の表：棒z→(1,0,0,1)、輪z→(0,1,1,0)", tab == [[1, 0, 0, 1], [0, 1, 1, 0]])
check("基本7 棒z の放射場では、軸を x（送信側）に向けた輪は 0（方向がわかる）", tx(ez, 0 * ez)[1].dot(ex) == 0)
check("基本7 軸を y に向けた輪は、x 軸の上で z 向きの電場を出す", tx(0 * ez, ey)[0] == ez)

# ───────── 基本8：輪とコンデンサーの回路
lam = 3.0
Rr = 8 * pi**5 / 3 * Z0 * (0.050 / lam) ** 4
w0 = 2 * pi * 1.0e8
Lc = 2.5e-7
gam = Rr / Lc
check("基本8 (b/λ) = 1/60 で R_rad = 0.024 Ω", rel(Rr, 0.024))
check("基本8 γ = R_rad/L = 9.5×10⁴ /s、1/γ = 11 μs（1.1×10⁻⁵ s）", rel(gam, 9.5e4) and rel(1 / gam, 1.06e-5, 0.01))
check("基本8 Q = ω0L/R_rad = 6.6×10³", rel(w0 / gam, 6.6e3))
check("基本8 1周期に失う割合 2π/Q = 9.5×10⁻⁴、コンデンサー C = 10 pF", rel(2 * pi * gam / w0, 9.5e-4) and rel(1 / (w0**2 * Lc), 1.0e-11, 0.03))
check("基本8 コンデンサーのすき間 1 mm の双極子放射は輪の 0.4%（無視できる）", rel((1e-3 * c / (pi * 0.05**2 * w0)) ** 2, 0.0037, 0.02))
I0 = sp.symbols("I0", positive=True)
Ls, Rs = sp.symbols("L R", positive=True)
check("基本8 (R I0²/2)/(L I0²/2) = R/L", zero((Rs * I0**2 / 2) / (Ls * I0**2 / 2) - Rs / Ls))

# ───────── 基本9：止まったことを、まだ知らない
v = 0.60 * c
X = 3.0


def tr_line(X, t):  # 遅れた時刻：w(t')=vt'（t'<0）、0（t'≥0）
    pos = lambda s: v * s if s < 0 else 0.0
    return brentq(lambda s: s - t + abs(X - pos(s)) / c, t - 1e-5, t, xtol=1e-22, rtol=1e-15)


def ph(X, t):
    s = tr_line(X, t)
    pos, vel = (v * s, v) if s < 0 else (0.0, 0.0)
    Rv = X - pos
    return 1 / (abs(Rv) - Rv * vel / c)


check("基本9 知らせが届くのは X/c = 10 ns", rel(X / c, 1.0e-8))
check("基本9 t<X/c：φ ∝ 1/(X−vt)（t = −5, 0, 9 ns）", all(rel(ph(X, tt), 1 / (X - v * tt), 1e-6) for tt in (-5e-9, 0.0, 9e-9)))
check("基本9 直前は 1/1.2 m で静止の 2.5 倍、直後は 1/3.0 m", rel(ph(X, 9.99999e-9) * 3.0, 2.5, 1e-4) and rel(ph(X, 1.001e-8) * 3.0, 1.0, 1e-9))
check("基本9 2.5 = 1/(1−0.60)、今の位置と思った点は x = 1.8 m", rel(1 / (1 - 0.6), 2.5, 1e-9) and rel(v * 1e-8, 1.8, 1e-9))
check("基本9 後ろの点 X=−3.0 m では直前 0.625 倍、直後 1 倍", rel(ph(-3.0, 9.99999e-9) * 3.0, 0.625, 1e-4) and rel(ph(-3.0, 1.001e-8) * 3.0, 1.0, 1e-9))

# ───────── 標準1：輪の中心の磁場
# 中心の近くの A_φ から数値で B を出し、式と比べる（b=1, c=1, mu0 I0=1, I = cos ωt）
kb = 0.9


def Aphi(sv, tt):
    fn = lambda q: math.cos(q) * math.cos(kb * (tt - math.sqrt(1 + sv * sv - 2 * sv * math.cos(q)))) / math.sqrt(1 + sv * sv - 2 * sv * math.cos(q))
    return quad(fn, 0, 2 * pi)[0] / (4 * pi)


ok = True
for tt in (0.0, 1.1, 2.7):
    sv = 1e-3
    Bnum = 2 * Aphi(sv, tt) / sv  # A_φ ∝ s なので B_z = 2A_φ/s
    I, Id = math.cos(kb * (tt - 1)), -kb * math.sin(kb * (tt - 1))
    ok &= abs(Bnum - 0.5 * (I + Id)) < 1e-5
check("標準1 B(0,t) = (μ0/2b)[I(t−b/c) + (b/c)İ(t−b/c)]", ok)
al = sp.symbols("alpha", positive=True)
bs = sp.symbols("b", positive=True)
check("標準1 I = αt なら B = μ0αt/(2b)（今の電流の値そのもの）", zero(al * (t - bs / cc) + bs / cc * al - al * t))
check("標準1 一般には今の値からのずれは −(1/2)(b/c)²Ï（1次は打ち消す）", zero(sp.series(sp.sin(t - s) + s * sp.cos(t - s), s, 0, 3).removeO() - (sp.sin(t) + s**2 * sp.sin(t) / 2)))
kbn = 2 * pi * 0.10 / 10.0
check("標準1 b=0.10 m、30 MHz：kb = 0.063。遅れた電流だけのずれ 6%、今の電流のずれ 0.2%", rel(kbn, 0.063, 0.01) and rel(abs(np.exp(1j * kbn) * (1 - 1j * kbn) - np.exp(1j * kbn)), 0.063, 0.01) and rel(abs(np.exp(1j * kbn) * (1 - 1j * kbn) - 1), 0.0020, 0.02))
check("標準1 振幅は √(1+(kb)²) 倍", rel(abs((1 - 1j * kbn) * np.exp(1j * kbn)), math.sqrt(1 + kbn**2), 1e-12))

# ───────── 標準2：どの球面でも平均の電力は同じ
A0 = 1 / (4 * sp.pi * e0 * cc**2)  # mu0/4π
pf = sp.Function("p")
ptr = pf(t - r / cc)
P_ = lambda n: sp.diff(ptr, t, n)
phig = sp.cos(th) / (4 * sp.pi * e0) * (ptr / r**2 + P_(1) / (r * cc))
Az = A0 * P_(1) / r
Eth = sp.expand(sp.simplify((-sp.diff(phig, th) / r + sp.diff(Az, t) * sp.sin(th)).doit()))
Eform = sp.sin(th) / (4 * sp.pi * e0) * (ptr / r**3 + P_(1) / (r**2 * cc) + P_(2) / (r * cc**2))
check("標準2 E_θ = (sinθ/4πε0)(p/r³ + ṗ/(r²c) + p̈/(rc²))", zero(Eth - Eform))
Psi = sp.sin(th) ** 2 / (4 * sp.pi * e0) * (ptr / r + P_(1) / cc)
Erad = -sp.diff(phig, r) - sp.diff(Az, t) * sp.cos(th)
check("読み物 図2.3 電気力線は sin²θ(p/r + ṗ/c) の等しい線（E_r = ∂_θΨ/(r²sinθ)、E_θ = −∂_rΨ/(r sinθ)）", zero((sp.diff(Psi, th) / (r**2 * sp.sin(th)) - Erad).doit()) and zero((-sp.diff(Psi, r) / (r * sp.sin(th)) - Eform).doit()))
xx, q = sp.symbols("x q", positive=True)
# q = ωt_r、x = kr。電力 P(r,t)/平均
Eq = sp.cos(q) / xx**3 - sp.sin(q) / xx**2 - sp.cos(q) / xx
Bq = -sp.sin(q) / xx**2 - sp.cos(q) / xx
Pq = sp.expand(2 * Eq * Bq * xx**2)
check("標準2 時間平均はどの r でも μ0p0²ω⁴/(12πc)（比 1）", sp.simplify(sp.integrate(Pq, (q, 0, 2 * sp.pi)) / (2 * sp.pi)) == 1)
c2 = sp.simplify(sp.integrate(Pq * sp.cos(2 * q), (q, 0, 2 * sp.pi)) / sp.pi)
s2 = sp.simplify(sp.integrate(Pq * sp.sin(2 * q), (q, 0, 2 * sp.pi)) / sp.pi)
check("標準2 P(r,t) = <P>{1 + √(1+(kr)⁻⁶) cos(2ωt_r+δ)}", zero(c2**2 + s2**2 - (1 + xx**-6)))
check("標準2 kr = 0.1 では振れ幅が平均の約 1000 倍", rel(math.sqrt(1 + 1e6), 1000, 1e-3))

# ───────── 標準3：折れた電気力線
q_, a_, D_t = sp.symbols("q a Delta", positive=True)
Er = q_ / (4 * sp.pi * e0 * r**2)
ratio = a_ * r * sp.sin(th) / cc**2
Ek = sp.simplify(Er * ratio)
mu = 1 / (e0 * cc**2)
check("標準3 E_θ/E_r = vt sinθ/(cΔt) = a r sinθ/c²", zero((a_ * D_t) * (r / cc) * sp.sin(th) / (cc * D_t) - ratio))
check("標準3 E_θ = μ0 q a sinθ/(4πr)（第3節の放射場と一致）", zero(Ek - mu * q_ * a_ * sp.sin(th) / (4 * sp.pi * r)))
U = sp.integrate(sp.integrate(e0 * Ek**2 * r**2 * sp.sin(th), (th, 0, sp.pi)), (sp.symbols("f"), 0, 2 * sp.pi)) * cc * D_t
check("標準3 殻のエネルギー/Δt = q²a²/(6πε0c³)", zero(U / D_t - q_**2 * a_**2 / (6 * sp.pi * e0 * cc**3)))

# ───────── 標準4：電荷を静かに運ぶ
u, D, TT = sp.symbols("u D T_0", positive=True)
ast = 6 * D / TT**2 * (1 - 2 * u / TT)
vst = sp.integrate(ast.subs(u, s), (s, 0, u))
check("標準4 a* = (6D/T²)(1−2t/T) は端で止まり、進む距離 D", zero(vst.subs(u, TT)) and zero(sp.integrate(vst, (u, 0, TT)) - D))
J = sp.integrate(ast**2, (u, 0, TT))
check("標準4 ∫a*²dt = 12D²/T³、加速と減速を半分ずつ（4D/T²）なら 16D²/T³ で 4/3 倍", zero(J - 12 * D**2 / TT**3) and zero((4 * D / TT**2) ** 2 * TT - 16 * D**2 / TT**3) and sp.Rational(16, 12) == sp.Rational(4, 3))
rng = np.random.default_rng(1)
tt = np.linspace(0, 1, 4001)
ok = True
for _ in range(20):
    eta = sum(rng.normal() * np.cos(n * pi * tt) for n in range(0, 6))
    G = np.array([np.ones_like(tt), 1 - tt])
    M = np.array([[np.trapezoid(gi * gj, tt) for gj in G] for gi in G])
    eta = eta - np.linalg.solve(M, [np.trapezoid(gi * eta, tt) for gi in G]) @ G
    ok &= np.trapezoid((6 * (1 - 2 * tt) + eta) ** 2, tt) >= 12 - 1e-5
check("標準4 条件を満たす乱数のずれを足しても 12 より小さくならない", ok)
check("標準4 最大の速さ 3D/(2T)、W/K_max = (32/3)τ/T", zero(vst.subs(u, TT / 2) - 3 * D / (2 * TT)) and zero(12 * s * D**2 / TT**3 / (sp.Rational(1, 2) * (3 * D / (2 * TT)) ** 2) - sp.Rational(32, 3) * s / TT))
check("標準4 電子、D=1.0 μm、T=1.0 ps：W/K_max = 6.7×10⁻¹¹、最大の速さ 1.5×10⁶ m/s", rel(32 / 3 * tau / 1e-12, 6.7e-11) and rel(1.5 * 1e-6 / 1e-12, 1.5e6))

# ───────── 標準5：2つの粒子の衝突
q1, q2, m1, m2, F = sp.symbols("q1 q2 m1 m2 F", real=True)
check("標準5 p̈ = (q1/m1 − q2/m2)F", zero(q1 * F / m1 + q2 * (-F) / m2 - (q1 / m1 - q2 / m2) * F))
check("標準5 電子と陽子：陽子と重水素の原子核 = (1837/0.5)² = 1.35×10⁷（同じ力で）", rel((1837 / 0.5) ** 2, 1.35e7, 0.005))
check("標準5 重水素とヘリウムの原子核（q/m が同じ）：0", 1 / 2 - 2 / 4 == 0)
vv, bb = sp.symbols("v b", positive=True)
Iint = sp.integrate(sp.cos(th) ** 2, (th, -sp.pi / 2, sp.pi / 2)) / (vv * bb**3)  # vt = b tanθ
check("標準5 ∫dt/(b²+v²t²)² = π/(2vb³)", zero(Iint - sp.pi / (2 * vv * bb**3)) and rel(quad(lambda y: 1 / (1 + y * y) ** 2, -np.inf, np.inf)[0], pi / 2, 1e-8))
v5, b5 = 1.0e7, 1.0e-10
kap = e**2 / (4 * pi * eps0)
W5 = m * tau * (kap / m) ** 2 * pi / (2 * v5 * b5**3)
K5 = 0.5 * m * v5**2
check("標準5 W = 5.8×10⁻²⁶ J", rel(W5, 5.8e-26, 0.02))
check("標準5 W/K = (2π/3)(r_e c/(b v))³ = 1.3×10⁻⁹", rel(2 * pi / 3 * (re_ * c / (b5 * v5)) ** 3, 1.3e-9, 0.03) and rel(W5 / K5, 2 * pi / 3 * (re_ * c / (b5 * v5)) ** 3, 0.02))
check("標準5 曲がる角 2r_e c²/(b v²) = 0.05 rad（まっすぐとみてよい）", rel(2 * re_ * c**2 / (b5 * v5**2), 0.05, 0.03))
check("標準5 v/c = 1/30", rel(v5 / c, 1 / 30, 1e-9))

# ───────── 標準6：空気の分子を数える
als, Ns, E0s, nn = sp.symbols("alpha N E0 n1", positive=True)
P6 = mu * (als * E0s) ** 2 * w**4 / (12 * sp.pi * cc)
sig = P6 / (cc * e0 * E0s**2 / 2)
check("標準6 σ = k⁴α²/(6πε0²)", zero(sig - (w / cc) ** 4 * als**2 / (6 * sp.pi * e0**2)))
check("標準6 n−1 = Nα/(2ε0) から σ = 2k⁴(n−1)²/(3πN²)", zero(sig.subs(als, 2 * e0 * nn / Ns) - 2 * (w / cc) ** 4 * nn**2 / (3 * sp.pi * Ns**2)))
k6 = 2 * pi / 550e-9
N6 = 2 * k6**4 * (2.8e-4) ** 2 * 8.9e4 / (3 * pi)
check("標準6 N = 2k⁴(n−1)²h/(3π) = 2.5×10²⁵ /m³", rel(N6, 2.5e25, 0.02))
check("標準6 σ = 1/(Nh) = 4.5×10⁻³¹ m²（本編 到達テスト4の値と合う）", rel(1 / (N6 * 8.9e4), 4.5e-31, 0.02))
Nd = 4 / 3 * pi * (10e-9) ** 3 * 3.3e28
check("標準6 半径 10 nm の水滴の分子 1.4×10⁵ 個、同じ水の量で散乱は N_d 倍", rel(Nd, 1.4e5, 0.02))
check("標準6 10 nm は λ/2π = 88 nm より十分小さい", rel(550 / (2 * pi), 88, 0.01))

# ───────── 標準7：どの向きにも円偏光
I0s, dd, bbb = sp.symbols("I_0 d b_0", positive=True)
Icur = I0s * sp.cos(w * t)
Et = mu * sp.diff(Icur * dd, t) / (4 * sp.pi * r) * sp.sin(th)
Ep = -mu * sp.diff(Icur * sp.pi * bbb**2, t, 2) / (4 * sp.pi * r * cc) * sp.sin(th)
sol = sp.solve(sp.Eq(w * dd, w**2 * sp.pi * bbb**2 / cc), dd)[0]
check("標準7 振幅がそろう条件 d = ωπb²/c = 2π²b²/λ", zero(sol.subs(w, 2 * sp.pi * cc / s) - 2 * sp.pi**2 * bbb**2 / s))
check("標準7 そのとき E_θ²+E_φ² は時刻によらない（どの θ でも円偏光）", zero(sp.diff((Et**2 + Ep**2).subs(dd, sol), t)))
check("標準7 λ = 6.0 m、b = 0.10 m で d = 3.3 cm、b/λ = 1/60", rel(2 * pi**2 * 0.01 / 6.0, 0.033, 0.01) and rel(0.10 / 6.0, 1 / 60, 1e-9))
Etn, Epn = [sp.lambdify(t, z.subs(dd, sol).subs({w: 1, cc: 1, e0: 1, r: 1, th: 1, I0s: 1, bbb: 1})) for z in (Et, Ep)]
check("標準7 右巻きでは E は φ̂ → −θ̂ と回り、受ける側から見て反時計回り（θ̂→φ̂ の向き）", Epn(0) > 0 and abs(Etn(0)) < 1e-15 and Etn(pi / 2) < 0 and Etn(0.1) * (Epn(0.2) - Epn(0.0)) - Epn(0.1) * (Etn(0.2) - Etn(0.0)) > 0)
Pe = mu * (I0s * dd * w) ** 2 / (12 * sp.pi * cc)
Pm = mu * (I0s * sp.pi * bbb**2 * w**2) ** 2 / (12 * sp.pi * cc**3)
check("標準7 電力は棒だけの2倍（P_m = P_e）", zero((Pm / Pe).subs(dd, sol) - 1))

# ───────── 標準8：光が電子を前へ押すしくみ
ms, es, ts = sp.symbols("m e tau", positive=True)
X8 = sp.symbols("X8")
xt = sp.solve(sp.Eq(ms * (-w**2) * X8, -es * E0s + ms * ts * (-sp.I * w) ** 3 * X8), X8)[0]
vt = -sp.I * w * xt
Pw = sp.simplify(sp.re(sp.expand_complex(-es * E0s * vt)) / 2)
sTs = sp.Rational(8, 3) * sp.pi * (es**2 / (4 * sp.pi * e0 * ms * cc**2)) ** 2
tau_s = es**2 / (6 * sp.pi * e0 * ms * cc**3)
check("標準8 反作用がなければ <−eE·v> = 0", zero(Pw.subs(ts, 0)))
check("標準8 1次で <−eE·v> = e²E0²τ/(2m) = σ_T I", zero(sp.series(Pw, ts, 0, 2).removeO() - es**2 * E0s**2 * ts / (2 * ms)) and zero((es**2 * E0s**2 * tau_s / (2 * ms)) - sTs * cc * e0 * E0s**2 / 2))
check("標準8 強度 1.0×10¹⁸ W/m² で力 σ_T I/c = 2.2×10⁻¹⁹ N、加速度 2.4×10¹¹ m/s²", rel(sT * 1e18 / c, 2.2e-19, 0.02) and rel(sT * 1e18 / c / m, 2.4e11, 0.02))
E18 = math.sqrt(2 * 1e18 / (c * eps0))
check("標準8 波長 1.0 μm でも v/c は 0.01 より小さい（近似が使える）", e * E18 / (m * 2 * pi * c / 1.0e-6) / c < 0.01)

# ───────── 標準9：1本の線が散らす光の総量
g9, w9 = sp.symbols("gamma omega0", positive=True)
S9 = sTs * w9**2 / 4 * (2 * sp.pi / g9)
rs = es**2 / (4 * sp.pi * e0 * ms * cc**2)
check("標準9 ∫σdω = 2π² r_e c（ω0 によらない）", zero(S9.subs(g9, w9**2 * tau_s) - 2 * sp.pi**2 * rs * cc))
gq = 1e-4
num = quad(lambda y: 1 / ((1 - y * y) ** 2 / gq**2 + y * y) * y**4, 1 - 0.02, 1 + 0.02, points=[1], limit=400)[0]
check("標準9 もとの式を共鳴のまわりで数値積分しても πγ/2 と 1% で一致", rel(num, pi * gq / 2, 0.01))
check("標準9 2π²r_e c = 1.7×10⁻⁵ m²/s", rel(2 * pi**2 * re_ * c, 1.7e-5, 0.02))
Aq = sp.symbols("Aq", positive=True)
check("標準9 別の道：E = 𝒜δ(t) でたたくと エネルギー e²𝒜²/(2m)、光は1 rad/s あたり cε0𝒜²/π → 同じ 2π²r_e c", zero((es**2 * Aq**2 / (2 * ms)) / (cc * e0 * Aq**2 / sp.pi) - 2 * sp.pi**2 * rs * cc))
check("標準9 1 rad/s あたり 3.3×10⁻¹³ W/m² の光から 5.5×10⁻¹⁸ W", rel(2 * pi**2 * re_ * c * 3.3e-13, 5.5e-18, 0.01))

# ───────── 標準10：光より速く見える
be, ap = sp.symbols("beta alpha_", positive=True)
Dn = 1.0e3  # 十分遠い観測者（c=1）
bet, cosa = 0.8, 0.8
arr = lambda s: s + math.hypot(Dn - bet * s * cosa, bet * s * math.sqrt(1 - cosa**2))
check("標準10 dt/dt_r = 1 − (v/c)cosα", rel((arr(1e-3) - arr(-1e-3)) / 2e-3, 1 - bet * cosa, 1e-6))
vap = lambda A, B: B * math.sin(A) / (1 - B * math.cos(A))
check("標準10 v = 0.80c、cosα = 0.80 で 1.33c", rel(vap(math.acos(0.8), 0.8), 4 / 3, 1e-9))
res = minimize_scalar(lambda A: -vap(A, 0.8), bounds=(0.01, 3.1), method="bounded")
check("標準10 最大は cosα = v/c のとき v/√(1−v²/c²)", abs(math.cos(res.x) - 0.8) < 1e-4 and rel(-res.fun, 0.8 / 0.6, 1e-9))
va = 4.8e23 * 1.0e-7 / 3.2e7
check("標準10 4.8×10²³ m、1年（3.2×10⁷ s）に 1.0×10⁻⁷ rad → 1.5×10⁹ m/s = 5.0c", rel(va, 1.5e9, 1e-6) and rel(va / c, 5.0, 1e-6))
check("標準10 v ≥ 5c/√26 = 0.98c。c をこえて見えるには v > c/√2", rel(5 / math.sqrt(26), 0.98, 0.002) and rel((1 / math.sqrt(2)) / math.sqrt(1 - 0.5), 1.0, 1e-9))

# ───────── 発展1：自分の出した光に引きもどされる
X1, Y1, Z1, d1 = sp.symbols("X Y Z d", real=True)
qf = sp.Function("q")
R2 = lambda zz: X1**2 + Y1**2 + (Z1 - zz) ** 2
third = -(1 / (4 * sp.pi * e0)) * sp.diff(qf(t), t, 3) / (6 * cc**3) * (R2(d1 / 2) - R2(-d1 / 2))
Aodd = -(mu / (4 * sp.pi * cc)) * sp.diff(qf(t), t, 2) * d1
Eodd = -sp.diff(third, Z1) - sp.diff(Aodd, t)
pt3 = d1 * sp.diff(qf(t), t, 3)
check("発展1 1/c の1次の φ は −(1/4πε0c)d(全電荷)/dt = 0、3次の φ から −p⃛/(12πε0c³)", zero(-sp.diff(third, Z1) + pt3 / (12 * sp.pi * e0 * cc**3)) and zero(sp.diff(third, X1)))
check("発展1 A から +p⃛/(4πε0c³)、合わせて一様な E = p⃛/(6πε0c³)", zero(-sp.diff(Aodd, t) - pt3 / (4 * sp.pi * e0 * cc**3)) and zero(Eodd - pt3 / (6 * sp.pi * e0 * cc**3)))
check("発展1 qE = mτȧ（p⃛ = qȧ）", zero(q_ * q_ / (6 * sp.pi * e0 * cc**3) - ms * (q_**2 / (6 * sp.pi * e0 * ms * cc**3))))
# 独立な確かめ：短い棒と両端の球の、源の側から出る電力（位相のそろう分 sin(kR)/R だけを使う）
kd = 0.05
i1 = dblquad(lambda y, z: math.sin(abs(y - z)) / abs(y - z) if abs(y - z) > 1e-12 else 1.0, 0, kd, 0, kd)[0]
Psrc = (i1 - 2 * (1 - math.sin(kd) / kd)) / (8 * pi)  # μ0 I0² ω k ... を単位（k=1）
check("発展1 源の側の仕事率 −∫J·E の平均が μ0I0²d²ω²/(12πc) に一致（数値）", rel(Psrc, kd**2 / (12 * pi), 1e-3))
check("発展1 <ṗ·p⃛> = −<p̈²>", av(-sp.sin(T) * sp.diff(sp.cos(T), T, 3)) == -av(sp.diff(sp.cos(T), T, 2) ** 2))

# ───────── 発展2：2本のアンテナの向きと電力
Ff = lambda y: 1.5 * (math.sin(y) / y + math.cos(y) / y**2 - math.sin(y) / y**3)
pat = lambda nx, kD, de: 1 + math.cos(kD * nx - de)


def Ptot(kD, de):
    g = lambda ph_, th_: math.sin(th_) ** 3 * pat(math.sin(th_) * math.cos(ph_), kD, de)
    return 2 * dblquad(g, 0, pi, 0, 2 * pi, epsabs=1e-8)[0] / (8 * pi / 3)


check("発展2 kD = π/2、δ = π/2：+x で 4倍、−x で 0", rel(2 * pat(1, pi / 2, pi / 2), 4, 1e-12) and abs(pat(-1, pi / 2, pi / 2)) < 1e-12)
check("発展2 P = 2P1[1+F(kD)cosδ]、F = (3/2)(sinx/x + cosx/x² − sinx/x³)", all(rel(Ptot(y, de), 2 * (1 + Ff(y) * math.cos(de)), 1e-6) for y, de in ((0.7, 0.0), (pi, 0.0), (5.0, 1.1))))
check("発展2 F(0) = 1、F(∞) = 0、D = λ/2 で F = −0.15、P = 1.70P1", sp.limit(sp.Rational(3, 2) * (sp.sin(x) / x + sp.cos(x) / x**2 - sp.sin(x) / x**3), x, 0) == 1 and abs(Ff(1e4)) < 1e-3 and rel(Ff(pi), -3 / (2 * pi**2), 1e-9) and rel(2 * (1 + Ff(pi)), 1.70, 0.003))
check("発展2 作図の点（xy 平面、φ = 0,60,90,120,180°）で 1+cos = 2, 1.71, 1, 0.29, 0", all(abs(pat(math.cos(math.radians(a)), pi / 2, pi / 2) - z) < 0.005 for a, z in ((0, 2), (60, 1.707), (90, 1), (120, 0.293), (180, 0))))
check("発展2 片側へ向ける組（δ = π/2）は、全電力が 2P1 のまま", rel(Ptot(pi / 2, pi / 2), 2.0, 1e-6))

# ───────── 発展3：金属の小さな球
check("発展3 例：1.0 GHz（λ = 0.30 m）の電波と半径 1.0 mm の銅の球では、表皮の深さ 2 μm ≪ a ≪ λ", rel(math.sqrt(2 / (2 * pi * 1e9 * mu0 * 6.0e7)), 2.05e-6, 0.02))
B0s, asph, M3 = sp.symbols("B0 a_s M", real=True)
mm = sp.solve(sp.Eq(B0s + mu / (4 * sp.pi) * 2 * M3 / asph**3, 0), M3)[0]
check("発展3 m0 = −2πa³B0/μ0", zero(mm + 2 * sp.pi * asph**3 * B0s / mu))
check("発展3 m0/c = −p0/2（p0 = 4πε0a³E0）", zero(mm.subs(B0s, E0s / cc) / cc + 4 * sp.pi * e0 * asph**3 * E0s / 2))
ph_ = sp.symbols("varphi", real=True)
n3 = sp.Matrix([sp.sin(th) * sp.cos(ph_), sp.sin(th) * sp.sin(ph_), sp.cos(th)])


def amp(p3, m3):  # E ∝ p_⊥ − n×(m/c)
    return p3 - n3 * n3.dot(p3) - n3.cross(m3)


A1 = amp(ex, -ey / 2)
par = sp.simplify(A1.subs(ph_, 0).dot(sp.Matrix([sp.cos(th), 0, -sp.sin(th)])))
per = sp.simplify(A1.subs(ph_, sp.pi / 2).norm() ** 2)
check("発展3 面の中の偏光 (cosθ−1/2)²、垂直な偏光 (1−cosθ/2)²", zero(par**2 - (sp.cos(th) - sp.Rational(1, 2)) ** 2) and zero(per - (1 - sp.cos(th) / 2) ** 2))
ds = ((sp.cos(th) - sp.Rational(1, 2)) ** 2 + (1 - sp.cos(th) / 2) ** 2) / 2
check("発展3 dσ/dΩ = k⁴a⁶[(5/8)(1+cos²θ) − cosθ]", zero(ds - (sp.Rational(5, 8) * (1 + sp.cos(th) ** 2) - sp.cos(th))))
check("発展3 前 1/4、後ろ 9/4 で 1:9、θ = 60° で完全な直線偏光", ds.subs(th, 0) == sp.Rational(1, 4) and ds.subs(th, sp.pi) == sp.Rational(9, 4) and par.subs(th, sp.pi / 3) == 0)
tot = 2 * sp.pi * sp.integrate(sp.expand(ds * sp.sin(th)), (th, 0, sp.pi))
check("発展3 σ = (10π/3)k⁴a⁶（電気 8π/3、磁気 2π/3、混ざる項は 0）", zero(tot - 10 * sp.pi / 3) and sp.Rational(8, 3) / 4 == sp.Rational(2, 3))

# ───────── 発展4：楕円軌道は丸くなる
ep, ks, Ls4, ells = sp.symbols("varepsilon kappa L4 ell", positive=True)
i3 = sp.integrate(1 + ep * sp.cos(T), (T, 0, 2 * sp.pi))
i4 = sp.integrate(sp.expand((1 + ep * sp.cos(T)) ** 2), (T, 0, 2 * sp.pi))
ell_ = Ls4**2 / (ms * ks)
dE4 = -(ts * ks**2 / ms) * (ms / Ls4) * i4 / ell_**2
dL4 = -(ts * ks * Ls4 / ms) * (ms / Ls4) * i3 / ell_
check("発展4 1周で ΔE = −(2πτκ²/(Lℓ²))(1+ε²/2)、ΔL = −2πτκ/ℓ", zero(dE4 + 2 * sp.pi * ts * ks**2 / (Ls4 * ell_**2) * (1 + ep**2 / 2)) and zero(dL4 + 2 * sp.pi * ts * ks / ell_))
En = -ms * ks**2 * (1 - ep**2) / (2 * Ls4**2)
de2 = 2 / (ms * ks**2) * (Ls4**2 * dE4 + 2 * En * Ls4 * dL4)
check("発展4 Δ(ε²) = 3ε²ΔL/L、つまり ε ∝ L^(3/2) ∝ ℓ^(3/4)", zero(de2 - 3 * ep**2 * dL4 / Ls4))
check("発展4 ε = 0.50 の軌道は、ℓ が 1/16 になると ε = 0.063（1/8）", rel(0.5 * (1 / 16) ** 0.75, 0.0625, 1e-9))


def rhs(_, y, tq=4e-4):  # κ=m=1。反作用は τ d/dt(−r/r³)
    rv, vvv = y[:2], y[2:]
    R = math.hypot(*rv)
    ad = -vvv / R**3 + 3 * rv * (rv @ vvv) / R**5
    return np.concatenate([vvv, -rv / R**3 + tq * ad])


def elem(y):
    rv, vvv = y[:2], y[2:]
    Lz = rv[0] * vvv[1] - rv[1] * vvv[0]
    En_ = 0.5 * vvv @ vvv - 1 / math.hypot(*rv)
    return math.sqrt(max(0, 1 + 2 * En_ * Lz**2)), Lz


y0 = np.array([1.0, 0, 0, math.sqrt(1.5)])  # 近点、ε = 0.5
so = solve_ivp(rhs, (0, 1000), y0, rtol=1e-9, atol=1e-11, method="DOP853")
e0_, L0_ = elem(y0)
e1_, L1_ = elem(so.y[:, -1])
check(f"発展4 運動方程式を直接解いても ln(ε比)/ln(L比) = 1.5（{math.log(e1_ / e0_) / math.log(L1_ / L0_):.3f}）", L1_ < 0.95 * L0_ and rel(math.log(e1_ / e0_) / math.log(L1_ / L0_), 1.5, 0.01))

# ───────── 発展5：2倍の振動数
wt, B5 = sp.symbols("wt beta", real=True)
u5 = sp.symbols("u5", real=True)
tr5 = wt + B5 * sp.cos(wt)
Ay5 = sp.cos(tr5) / (1 + B5 * sp.sin(tr5))
ser = sp.simplify(sp.series(Ay5, B5, 0, 2).removeO() - (sp.cos(wt) - B5 * sp.sin(2 * wt)))
check("発展5 A_y ∝ cosωt' − (v/c)sin2ωt'（1次まで）", zero(ser))
check("発展5 E_y ∝ sinωt' + 2(v/c)cos2ωt'", zero(-sp.diff(sp.cos(wt) - B5 * sp.sin(2 * wt), wt) - (sp.sin(wt) + 2 * B5 * sp.cos(2 * wt))))
bn = 0.10
ta = np.linspace(0, 2 * pi, 4096, endpoint=False)
trr = np.array([brentq(lambda s: s - bn * math.cos(s) - a, a - 1, a + 1) for a in ta])
Aex = np.cos(trr) / (1 + bn * np.sin(trr))
Fc = np.fft.rfft(Aex) / len(ta)
rat = 2 * abs(Fc[2]) / abs(Fc[1])
check(f"発展5 v = 0.10c：厳密に解いた電場の2倍振動の振幅の比 0.20（{rat:.4f}）、強度で 4%", rel(rat, 0.20, 0.01) and rel(rat**2, 0.04, 0.02))
check("発展5 波形の点：ωt' = 0, 90, 180, 270° で 0.2, 0.8, 0.2, −1.2", all(abs(math.sin(a) + 0.2 * math.cos(2 * a) - z) < 1e-9 for a, z in ((0, 0.2), (pi / 2, 0.8), (pi, 0.2), (1.5 * pi, -1.2))))
check("発展5 電荷が近づく瞬間 |E| ∝ 1+2v/c = 1.2、遠ざかる瞬間 0.8", rel(abs(math.sin(-pi / 2) + 0.2 * math.cos(-pi)), 1.2, 1e-9) and rel(abs(math.sin(pi / 2) + 0.2 * math.cos(pi)), 0.8, 1e-9))

# ───────── 総合1：アンテナからアンテナへ、アンテナから原子へ
lam1, d11, I11, r11 = c / 60e6, 0.40, 2.0, 1.5e3
w11 = 2 * pi * 60e6
check("総合1 λ = 5.0 m、d/λ = 0.080、遅れ 5.0 μs、kr = 1.9×10³", rel(lam1, 5.0, 1e-9) and rel(d11 / lam1, 0.08, 1e-9) and rel(r11 / c, 5.0e-6, 1e-9) and rel(2 * pi * r11 / lam1, 1.9e3, 0.01))
check("総合1 p0 = I0d/ω = 2.1×10⁻⁹ C·m", rel(I11 * d11 / w11, 2.1e-9, 0.02))
E11 = mu0 * w11 * I11 * d11 / (4 * pi * r11)
check("総合1 E0 = μ0ωI0d/(4πr) = 2.0×10⁻² V/m", rel(E11, 2.0e-2, 0.01))
Rr1 = 2 * pi / 3 * Z0 * (d11 / lam1) ** 2
P11 = 0.5 * Rr1 * I11**2
check("総合1 R_rad = 5.0 Ω、<P> = 10 W", rel(Rr1, 5.05, 0.005) and rel(P11, 10, 0.02))
I1 = E11**2 / (2 * Z0)
check("総合1 強度 3<P>/(8πr²) = 5.4×10⁻⁷ W/m²", rel(I1, 5.4e-7, 0.01) and rel(3 * P11 / (8 * pi * r11**2), I1, 1e-3))
Rl = np.linspace(0.05, 50, 20000)
Prec = 0.5 * Rl * (E11 * d11) ** 2 / (Rl + Rr1) ** 2
check("総合1 受信棒の両端の電圧の振れ幅 V0 = E0d = 8.0 mV", rel(E11 * d11, 8.0e-3, 0.01))
check("総合1 受けとる電力は R = R_rad で最大、V0²/(8R_rad) = 1.6×10⁻⁶ W", rel(Rl[int(np.argmax(Prec))], Rr1, 1e-3) and rel(Prec.max(), 1.6e-6, 0.01))
check("総合1 有効な面積 3λ²/(8π) = 3.0 m²（d によらない）", rel(Prec.max() / I1, 3 * lam1**2 / (8 * pi), 1e-3) and rel(3 * lam1**2 / (8 * pi), 3.0, 0.01))
check("総合1 負荷をなくすと散乱断面積 3λ²/(2π) = 12 m²、受けとる最大の4倍", rel(0.5 * (E11 * d11) ** 2 / Rr1 / I1, 3 * lam1**2 / (2 * pi), 1e-3) and rel(3 * lam1**2 / (2 * pi), 12, 0.01))
check("総合1 対応 R_rad ↔ mγd²/e²（γ = ω²τ）", zero(mu * dd**2 * w**2 / (6 * sp.pi * cc) - ms * w**2 * tau_s * dd**2 / es**2))
check("総合1 対応から原子の共鳴の断面積 3λ0²/(2π)", zero((sTs * (w9 / (w9**2 * tau_s)) ** 2) - 3 * (2 * sp.pi * cc / w9) ** 2 / (2 * sp.pi)))
la = 780e-9
wa = 2 * pi * c / la
ga = wa**2 * tau
check("総合1 λ0 = 780 nm：σ = 2.9×10⁻¹³ m²、1/γ = 27 ns、Q = 6.6×10⁷", rel(3 * la**2 / (2 * pi), 2.9e-13, 0.01) and rel(1 / ga, 2.7e-8, 0.02) and rel(wa / ga, 6.6e7, 0.01))
vs = 7.5e3
check("総合1 近づく送信機（7.5 km/s）の振動数は f/(1−v/c) で 1.5 kHz 高い", rel(60e6 / (1 - vs / c) - 60e6, 1.5e3, 0.001))
gA = 2 * Rr1 / 1.0e-6
check("総合1 受信回路（L = 1.0 μH、R = R_rad）の幅 γ/2π = 1.6 MHz、Q = 37", rel(gA / (2 * pi), 1.6e6, 0.01) and rel(w11 / gA, 37, 0.01))
check("総合1 原子では v = c/Q = 4.5 m/s で幅の分だけずれる", rel(c * ga / wa, 4.5, 0.02))

# ───────── 目安の合計
kihon = [15, 20, 20, 15, 15, 15, 15, 20, 20]
hyojun = [30, 40, 35, 35, 35, 35, 35, 35, 40, 30]
hatten = [80, 75, 80, 85, 75]
sogo = [120]
S = [sum(z) for z in (kihon, hyojun, hatten, sogo)]
check(f"目安の合計 {S} 計 {sum(S)} 分、{len(kihon + hyojun + hatten + sogo)} 問", S == [155, 350, 395, 120] and sum(S) == 1020 and len(kihon + hyojun + hatten + sogo) == 25)
michi = [kihon[0], kihon[1], kihon[4], kihon[5], kihon[6], kihon[8], hyojun[1], hyojun[2], hyojun[7], sogo[0]]
check(f"時間がないときの道すじ {sum(michi)} 分", sum(michi) == 330)

print(f"---- NG {ng} 件")
sys.exit(1 if ng else 0)
