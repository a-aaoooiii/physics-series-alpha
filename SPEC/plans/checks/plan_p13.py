# 問題集 第13巻の目次案（p13.md）と読み物の目次案（r13.md）の式と数値を確かめる
# 使い方： python3 plan_p13.py   （1つでも合わなければ終了コード1）
import sys
import numpy as np
import sympy as sp
from scipy.integrate import solve_ivp

NG = 0


def ok(name, cond):
    global NG
    good = bool(cond)
    print(("OK " if good else "NG ") + name)
    if not good:
        NG += 1


def close(a, b, tol=1e-9):
    return abs(a - b) <= tol * max(1.0, abs(a), abs(b))


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


t = sp.symbols("t", real=True)
m, k, g, ell = sp.symbols("m k g ell", positive=True)
eps = sp.symbols("epsilon", real=True)


def d(f, n=1):
    return sp.diff(f, t, n)


# ── 基本1 等高線の地図から保存量を読む ───────────────────────
x, y = sp.symbols("x y", real=True)
al, a, U0, lam0 = sp.symbols("alpha a U_0 lambda_0", positive=True)
pots = {
    "a": al * (3 * x + 4 * y),
    "b": k / 2 * (x**2 + 4 * y**2),
    "c": k / 2 * ((x - a) ** 2 + y**2),
    "d": U0 * sp.cos(2 * sp.pi * x / lam0),
}


def shift(U, vx, vy):
    return sp.simplify(sp.diff(U, x) * vx + sp.diff(U, y) * vy)


ok("基本1(a) 向き (4,-3)/5 にずらすと U は不変、m(4vx-3vy)/5 が一定", shift(pots["a"], 4, -3) == 0)
ok("基本1(c) 点 (a,0) のまわりの回転で U は不変、m[(x-a)vy - y vx] が一定", shift(pots["c"], -y, x - a) == 0)
ok("基本1(d) y の向きにずらすと U は不変、m vy が一定。x の向きでは変わる", shift(pots["d"], 0, 1) == 0 and shift(pots["d"], 1, 0) != 0)
c0, c1, c2 = sp.symbols("c0 c1 c2", real=True)
# 平面のずらしと回転の一般の形： (c0 - c2 y, c1 + c2 x)
gen = sp.Poly(sp.expand(sp.diff(pots["b"], x) * (c0 - c2 * y) + sp.diff(pots["b"], y) * (c1 + c2 * x)), x, y).coeffs()
ok("基本1(b) ずらす・回す変換では保存量なし", sp.solve(gen, [c0, c1, c2], dict=True) == [{c0: 0, c1: 0, c2: 0}])
gen = sp.Poly(sp.expand(sp.diff(pots["c"], x) * (c0 - c2 * y) + sp.diff(pots["c"], y) * (c1 + c2 * x)), x, y).coeffs()
s = sp.solve(gen, [c0, c1], dict=True)[0]
ok("基本1(c) 使えるのは中心 (a,0) の回転だけ", s[c0] == 0 and sp.simplify(s[c1] + a * c2) == 0)

# ── 基本2 保存量だけで放物線を描く ───────────────────────────
X = sp.Function("x")(t)
Z = sp.Function("z")(t)
L = m / 2 * (d(X) ** 2 + d(Z) ** 2) - m * g * Z


def dL(L, coords, xis):
    """微小変換 q -> q + eps xi での δL/eps（どんな動きに対しても）"""
    r = 0
    for q, xi in zip(coords, xis):
        r += sp.diff(L, q) * xi + sp.diff(L, d(q)) * d(xi)
    return r


cons = []
for xi, Lam, Q in (
    ((1, 0), 0, m * d(X)),
    ((t, 0), m * X, m * d(X) * t - m * X),
    ((0, 1), -m * g * t, m * d(Z) + m * g * t),
    ((0, t), m * Z - m * g * t**2 / 2, m * d(Z) * t - m * Z + m * g * t**2 / 2),
):
    xi = [sp.sympify(q) for q in xi]
    good = zero(dL(L, (X, Z), xi) - d(sp.sympify(Lam)))
    QQ = m * d(X) * xi[0] + m * d(Z) * xi[1] - Lam
    cons.append((good, zero(QQ - Q)))
ok("基本2 4つの変換の Λ と保存量 Q1〜Q4", all(p and q for p, q in cons))
Q1, Q2, Q3, Q4 = sp.symbols("Q1:5")
sol = sp.solve([m * a - Q1 for a in (d(X),)], [d(X)])
xs = (Q1 * t - Q2) / m
zs = (Q3 * t - Q4) / m - g * t**2 / 2
q1, q2 = m * d(X), m * d(X) * t - m * X
q3, q4 = m * d(Z) + m * g * t, m * d(Z) * t - m * Z + m * g * t**2 / 2
ok("基本2 x=(Q1 t-Q2)/m, z=(Q3 t-Q4)/m - g t²/2", zero(xs.subs({Q1: q1, Q2: q2}) - X) and zero(zs.subs({Q3: q3, Q4: q4}) - Z))

# ── 基本3 走る電車の中の振り子 ───────────────────────────
th = sp.Function("theta")(t)
u = sp.symbols("u", positive=True)
px, pz = u * t + ell * sp.sin(th), -ell * sp.cos(th)
T = sp.expand(m / 2 * (d(px) ** 2 + d(pz) ** 2))
T2, T1, T0 = m / 2 * ell**2 * d(th) ** 2, m * u * ell * d(th) * sp.cos(th), m / 2 * u**2
U = m * g * pz
ok("基本3 T = T2 + T1 + T0", zero(T - T2 - T1 - T0))
Lg = T - U
h = sp.expand(d(th) * sp.diff(Lg, d(th)) - Lg)
ok("基本3 h = mℓ²θ'²/2 - mu²/2 - mgℓcosθ", zero(h - (T2 - T0 + U)))
ok("基本3 E = h + muℓθ'cosθ + mu²", zero(T + U - h - m * u * ell * d(th) * sp.cos(th) - m * u**2))
eom = sp.solve(d(sp.diff(Lg, d(th))) - sp.diff(Lg, th), d(th, 2))[0]
ok("基本3 運動方程式は θ'' = -(g/ℓ) sinθ", zero(eom + g / ell * sp.sin(th)))
ok("基本3 dE/dt = u × (水平な力 m x'')", zero((d(T + U) - u * m * d(px, 2)).doit()) or zero(sp.simplify((d(T + U) - u * m * d(px, 2)).subs(d(th, 2), eom))))
# 60° で（電車に対して）静かにはなす → 最下点で前向きに通るとき E の変化 = + m u sqrt(gℓ)
w = sp.sqrt(2 * g * ell * (1 - sp.cos(sp.pi / 3)))
ok("基本3 60°ではなすと最下点での電車に対する速さは √(gℓ)、E の増えた分は ±mu√(gℓ)", zero(w - sp.sqrt(g * ell)))

# ── 基本4 座標を取りかえても角振動数は変わらない ─────────────
W = sp.symbols("W")  # ω² (k/m が単位)
K1, M1 = sp.Matrix([[2, -1], [-1, 1]]), sp.eye(2)
P = sp.Matrix([[1, 0], [1, 1]])
M2, K2 = P.T * M1 * P, P.T * K1 * P
ok("基本4 M' = m[[2,1],[1,1]], K' = k[[1,0],[0,1]]", M2 == sp.Matrix([[2, 1], [1, 1]]) and K2 == sp.eye(2))
p1, p2 = sp.expand((K1 - W * M1).det()), sp.expand((K2 - W * M2).det())
ok("基本4 どちらも W² - 3W + 1 = 0、W = (3±√5)/2 ≈ 0.38, 2.62", zero(p1 - (W**2 - 3 * W + 1)) and zero(p2 - p1)
   and close(float((3 - sp.sqrt(5)) / 2), 0.382, 1e-3) and close(float((3 + sp.sqrt(5)) / 2), 2.618, 1e-3))
r = [2 - w_ for w_ in sp.solve(p1, W)]
ok("基本4 形 x2/x1 = (1±√5)/2 ≈ 1.62, -0.62", sorted(round(float(v), 3) for v in r) == [-0.618, 1.618])

# ── 基本5 炭素だけを重くする ─────────────────────────────
fac = sp.sqrt((1 + sp.Rational(32, 13)) / (1 + sp.Rational(32, 12)))
ok("基本5 ω_a・ω_b は √(135/143) ≈ 0.972 倍（ω_s は変わらない）", sp.simplify(fac**2 - sp.Rational(135, 143)) == 0 and close(float(fac), 0.972, 1e-3))
ok("基本5 1次の近似 1 - 4/143 = 0.972", close(1 - 4 / 143, 0.972, 1e-3))
ok("基本5 反対称 7.04 → 6.84（×10^13 Hz。実測 6.85）", close(7.04 * float(fac), 6.84, 1e-3) and abs(2283.49 * 2.99792458e-3 - 6.85) < 0.006 and abs(2349.14 * 2.99792458e-3 - 7.04) < 0.006)
ok("基本5 曲がり 2.00 → 1.94（実測 1.94）", close(2.00 * float(fac), 1.94, 2e-3) and abs(648.5 * 2.99792458e-3 - 1.94) < 0.006 and abs(667.4 * 2.99792458e-3 - 2.00) < 0.006)
fs = sp.sqrt(sp.Rational(16, 18))
fa = sp.sqrt((sp.Rational(1, 18) * (1 + sp.Rational(36, 12))) / (sp.Rational(1, 16) * (1 + sp.Rational(32, 12))))
ok("基本5 O を2つとも18にすると ω_s は √(8/9)≈0.943 倍、ω_a は √(32/33)≈0.985 倍", close(float(fs), 0.943, 1e-3) and fa**2 == sp.Rational(32, 33) and close(float(fa), 0.985, 1e-3))

# ── 基本6 2つの90°回転 ─────────────────────────────


def Rz(q):
    return sp.Matrix([[sp.cos(q), -sp.sin(q), 0], [sp.sin(q), sp.cos(q), 0], [0, 0, 1]])


def Rx(q):
    return sp.Matrix([[1, 0, 0], [0, sp.cos(q), -sp.sin(q)], [0, sp.sin(q), sp.cos(q)]])


h90 = sp.pi / 2
B = Rx(h90) * Rz(h90)
A = Rz(h90) * Rx(h90)
ok("基本6 B=Rx(90°)Rz(90°) の列は (0,0,1),(-1,0,0),(0,-1,0)", B == sp.Matrix([[0, -1, 0], [0, 0, -1], [1, 0, 0]]))
nB = sp.Matrix([1, -1, 1])
nA = sp.Matrix([1, 1, 1])
ok("基本6 軸は (1,-1,1)、トレース0で角は120°", B * nB == nB and B.trace() == 0)
v = sp.Matrix([0, 0, 1])
ok("基本6 回る向きは (1,-1,1) に右ねじの向き", nB.dot(v.cross(B * v)) > 0 and nA.dot(v.cross(A * v)) > 0)
ok("基本6 逆の順 A = Rz B Rz^T。軸は Rz(90°)(1,-1,1) = (1,1,1)、角は同じ120°", A == Rz(h90) * B * Rz(h90).T and Rz(h90) * nB == nA and A * nA == nA and A.trace() == 0)
ok("基本6 B のオイラー角は (0,90°,90°)", Rz(0) * Rx(h90) * Rz(h90) == B)

# ── 基本7 主慣性モーメントに何でも選べるか ─────────────────────
aa, bb, cc = sp.symbols("aa bb cc", nonnegative=True)  # a², b², c²（2m をかけたもの）
I = (bb + cc, aa + cc, aa + bb)
ok("基本7 I1 + I2 - I3 = 2Σ m x3²（6点では 2・2mc²）", sp.expand(I[0] + I[1] - I[2] - 2 * cc) == 0)
s = sp.solve([I[0] - 2, I[1] - 3, I[2] - 4], [aa, bb, cc], dict=True)[0]
ok("基本7 2:3:4 は a²:b²:c² = 5:3:1", s[aa] / s[cc] == 5 and s[bb] / s[cc] == 3)
s = sp.solve([I[0] - 1, I[1] - 2, I[2] - 3], [aa, bb, cc], dict=True)[0] if False else sp.linsolve([I[0] - 1, I[1] - 2, I[2] - 3], [aa, bb, cc])
ok("基本7 1:2:3 は c=0（平たい）で a²=2b²", list(s)[0] == (2, 1, 0))
ok("基本7 1:1:3 は 1+1<3 で不可能", 1 + 1 < 3)

# ── 基本8 タイヤのバランス ─────────────────────────────


def inertia(pts):
    J = np.zeros((3, 3))
    for mm, r_ in pts:
        r_ = np.array(r_, float)
        J += mm * (r_ @ r_ * np.eye(3) - np.outer(r_, r_))
    return J


mu, R_, h_, w_ = 0.020, 0.20, 0.10, 100.0
J = inertia([(mu, (R_, 0, h_)), (mu, (-R_, 0, -h_))])
ok("基本8 反対側の内側に貼ると I_xz = -2μRh", close(J[0, 2], -2 * mu * R_ * h_) and close(J[1, 2], 0))
om = np.array([0, 0, w_])
N = np.cross(om, J @ om)
ok("基本8 トルクの大きさ 2μRhω² = 8.0 N·m、貼る前の力 μRω² = 40 N", close(np.linalg.norm(N), 8.0) and close(mu * R_ * w_**2, 40))
J = inertia([(mu, (R_, 0, h_ / 2)), (0.75 * mu, (-R_, 0, h_)), (0.25 * mu, (-R_, 0, -h_))])
cm = mu * R_ - 0.75 * mu * R_ - 0.25 * mu * R_
ok("基本8 高さ h/2 のずれは 3μ/4 と μ/4 で、重心も I_xz も直る", close(J[0, 2], 0) and close(cm, 0))

# ── 基本9 細長い人工衛星 ─────────────────────────────
rad, b_ = 0.10, 2.0
Imin, Imax = rad**2 / 2, rad**2 / 4 + b_**2 / 12
ok("基本9 ω'/ω = 6a²/(3a²+b²) = 0.0149", close(Imin / Imax, 6 * rad**2 / (3 * rad**2 + b_**2)) and close(Imin / Imax, 0.0149, 2e-3))
ok("基本9 毎分600回転 → 毎分8.9回転、失う運動エネルギーは98.5%", close(600 * Imin / Imax, 8.9, 5e-3) and close(1 - Imin / Imax, 0.985, 1e-3))
qa, qb = sp.symbols("qa qb", positive=True)
ok("基本9 軸が最大になる条件 b < √3 a", sp.simplify((qa**2 / 2 - qa**2 / 4 - qb**2 / 12) - (3 * qa**2 - qb**2) / 12) == 0)

# ── こまのラグランジアン（基本10・標準8・発展4で使う） ─────────────
I1, I3, Mgd = sp.symbols("I_1 I_3 D", positive=True)
ph = sp.Function("phi")(t)
ps = sp.Function("psi")(t)
Ltop = I1 / 2 * (d(th) ** 2 + d(ph) ** 2 * sp.sin(th) ** 2) + I3 / 2 * (d(ps) + d(ph) * sp.cos(th)) ** 2 - Mgd * sp.cos(th)
w3 = d(ps) + d(ph) * sp.cos(th)
eq_th = d(sp.diff(Ltop, d(th))) - sp.diff(Ltop, th)
ok("こま θ の式 I1θ'' = I1φ'²sinθcosθ - I3ω3φ'sinθ + Mgd sinθ",
   zero(eq_th - (I1 * d(th, 2) - I1 * d(ph) ** 2 * sp.sin(th) * sp.cos(th) + I3 * w3 * d(ph) * sp.sin(th) - Mgd * sp.sin(th))))

# ── 基本10 軸が水平のこま ─────────────────────────────
q, pf, pp = sp.symbols("q p_phi p_psi", real=True)
Ueff = (pf - pp * sp.cos(q)) ** 2 / (2 * I1 * sp.sin(q) ** 2) + Mgd * sp.cos(q)
U1 = sp.simplify(sp.diff(Ueff, q).subs(q, sp.pi / 2))
U2 = sp.simplify(sp.diff(Ueff, q, 2).subs(q, sp.pi / 2))
ok("基本10 θ=90° の条件は φ'=p_φ/I1=Mgd/p_ψ（近似なし）", zero(U1 - (pf * pp / I1 - Mgd)))
ok("基本10 U_eff''(90°) = (p_φ²+p_ψ²)/I1 > 0", zero(U2 - (pf**2 + pp**2) / I1))
I1n, I3n, w3n, Dn = 0.0125, 4.9e-3, 100.0, 1.0 * 9.8 * 0.10
pn = I3n * w3n
ok("基本10 数値：p_ψ=0.49、φ'=2.0 rad/s、章動の角振動数 ≈39 rad/s", close(pn, 0.49) and close(Dn / pn, 2.0) and close(np.hypot(I1n * 2.0, pn) / I1n, 39.2, 3e-3))
ok("基本10 I1 = Ma²/4 + Md² の大きさ（a≈0.099 m の円板、d=0.10 m）", close(I3n / 2 + 1.0 * 0.10**2, 0.0125, 5e-3))

# ── 標準1 進む山に押された物体 ───────────────────────────
Uf = sp.Function("U")
uu = sp.symbols("u", positive=True)
Lw = m / 2 * d(X) ** 2 - Uf(X - uu * t)
xi = d(X) - uu
ok("標準1 ξ = x' - u で δL = ε dL/dt", zero((dL(Lw, (X,), (xi,)) - d(Lw)).doit()))
Q = m * d(X) * xi - Lw
hw = m * d(X) ** 2 - Lw
ok("標準1 Q = h - u p", zero(Q - (hw - uu * m * d(X))))
ok("標準1 後の速さは 0 か 2u、仕事 2mu² = u × 2mu", sp.solve(m / 2 * q**2 - uu * m * q, q) == [0, 2 * uu])


def hill(U0u, uval=1.0):
    # 幅1くらいのなめらかな山 U0/(cosh((x-ut)))²、m=1
    f = lambda tt, s_: [s_[1], 2 * U0u / np.cosh(s_[0] - uval * tt) ** 2 * np.tanh(s_[0] - uval * tt)]
    r_ = solve_ivp(f, (0, 80), [12.0, 0.0], rtol=1e-9, atol=1e-11)
    return r_.y[1, -1], r_.y[0, -1] - 12.0


vlow, slow = hill(0.3)
vhigh, _ = hill(0.7)
ok("標準1 数値：U0<mu²/2 なら置いていかれて止まり（前へずれる）、U0>mu²/2 なら 2u", abs(vlow) < 1e-5 and slow > 0 and close(vhigh, 2.0, 1e-5))
ok("標準1 平らな山 U0=(3/4)(mu²/2)、幅 w：山の上の速さ u/2、物体は w だけ前へ運ばれる", close(np.sqrt(1 - 0.75), 0.5) and close(1 / np.sqrt(1 - 0.75) - 1, 1.0))

# ── 標準2 抵抗のある振動に、変わらない量を作る ─────────────────
gam, w0 = sp.symbols("gamma omega_0", positive=True)
Ld = sp.exp(gam * t) * (m / 2 * d(X) ** 2 - m / 2 * w0**2 * X**2)
eomd = sp.simplify((d(sp.diff(Ld, d(X))) - sp.diff(Ld, X)) * sp.exp(-gam * t) / m)
ok("標準2 運動方程式は x''+γx'+ω0²x=0", zero(eomd - (d(X, 2) + gam * d(X) + w0**2 * X)))
xi = d(X) + gam * X / 2
ok("標準2 ξ = x' + γx/2 で δL = ε dL/dt", zero((dL(Ld, (X,), (xi,)) - d(Ld)).doit()))
Qd = sp.exp(gam * t) * (m / 2 * d(X) ** 2 + m * gam / 2 * X * d(X) + m / 2 * w0**2 * X**2)
ok("標準2 Q = e^{γt}(mx'²/2 + mγxx'/2 + mω0²x²/2)", zero(m * sp.exp(gam * t) * d(X) * xi - Ld - Qd))
ok("標準2 運動の上で dQ/dt = 0", zero(sp.expand(d(Qd)).subs(d(X, 2), -gam * d(X) - w0**2 * X)))
ok("標準2 エネルギー関数は e^{γt}E、E' = -mγx'²", zero(d(X) * sp.diff(Ld, d(X)) - Ld - sp.exp(gam * t) * (m / 2 * d(X) ** 2 + m / 2 * w0**2 * X**2)))
s_ = solve_ivp(lambda tt, z: [z[1], -0.2 * z[1] - z[0]], (0, 40), [1.0, 0.0], rtol=1e-10, atol=1e-12, dense_output=True)
tt = np.linspace(0, 40, 2001)
xx, vv = s_.sol(tt)
E_ = 0.5 * vv**2 + 0.5 * xx**2
ratio = E_ * np.exp(0.2 * tt) / 0.5
ok("標準2 γ=0.2ω0 なら E は Qe^{-γt}/1.1 と Qe^{-γt}/0.9 のあいだ", ratio.min() >= 1 / 1.1 - 1e-6 and ratio.max() <= 1 / 0.9 + 1e-6 and ratio.max() > 1.10 and ratio.min() < 0.92)
l1, l2, Ac, Bc = sp.symbols("l1 l2 A B", positive=True)
xo = Ac * sp.exp(-l1 * t) + Bc * sp.exp(-l2 * t)
Qo = sp.exp((l1 + l2) * t) * m / 2 * (sp.diff(xo, t) ** 2 + (l1 + l2) * xo * sp.diff(xo, t) + l1 * l2 * xo**2)
ok("標準2（もう一歩）過減衰では Q = -m(λ1-λ2)²AB/2", zero(sp.expand(Qo) + m * (l1 - l2) ** 2 * Ac * Bc / 2))

# ── 標準3 台車の上の2つの振り子 ───────────────────────────
m0 = sp.symbols("m_0", positive=True)
Mm = sp.Matrix([[m0 + 2 * m, m * ell, m * ell], [m * ell, m * ell**2, 0], [m * ell, 0, m * ell**2]])
Km = sp.diag(0, m * g * ell, m * g * ell)
a0 = sp.Matrix([1, 0, 0])
a1 = sp.Matrix([0, 1, -1])
a2 = sp.Matrix([-2 * m * ell / (m0 + 2 * m), 1, 1])
w1, w2 = g / ell, g * (m0 + 2 * m) / (ell * m0)
ok("標準3 逆向きの振れ ω²=g/ℓ、同じ向きの振れ ω²=(g/ℓ)(m0+2m)/m0", sp.simplify(Km * a1 - w1 * Mm * a1) == sp.zeros(3, 1) and sp.simplify(Km * a2 - w2 * Mm * a2) == sp.zeros(3, 1))
ok("標準3 M をはさんだ内積で3つとも直交", all(sp.simplify((p.T * Mm * q_)[0]) == 0 for p, q_ in ((a0, a1), (a0, a2), (a1, a2))))
et = sp.Matrix([0, 1, 0])
Q_ = [sp.simplify((v_.T * Mm * et)[0] / (v_.T * Mm * v_)[0]) for v_ in (a0, a1, a2)]
ok("標準3 片方だけ θ0 ずらすと Q_逆=Q_同=θ0/2", Q_[1] == sp.Rational(1, 2) and Q_[2] == sp.Rational(1, 2))
rr = np.sqrt(52 / 50)
ok("標準3 m0=50m, 周期2.0 s：振れが移るまで ≈50 s（1次の近似 π m0/(mω)）", close(np.pi / (np.pi * 1 / 50), 50) and abs(np.pi / (np.pi * (rr - 1)) - 50.5) < 0.1)

# ── 標準4 アセチレン ─────────────────────────────
mH, mC, kp = sp.symbols("m_H m_C k_p", positive=True)
Ks = sp.Matrix([[k, -k], [-k, k + 2 * kp]])
Ms = sp.diag(mH, mC)
poly = sp.Poly(sp.expand((Ks - W * Ms).det() / (mH * mC)), W).all_coeffs()
sumw, prodw = -poly[1], poly[2]
ok("標準4 左右逆向き：和 k(1/m_H+1/m_C)+2k'/m_C、積 2kk'/(m_H m_C)", zero(sumw - (k / mH + k / mC + 2 * kp / mC)) and zero(prodw - 2 * k * kp / (mH * mC)))
w3s = k * (1 / mH + 1 / mC)
ok("標準4 左右同じ向き：ω3² = k(1/m_H+1/m_C) と 0", zero(sp.Matrix([[k - w3s * mH, -k], [-k, k - w3s * mC]]).det()))
ok("標準4 関係式 ω1²ω2² = (m_C/(m_H+m_C)) ω3²(ω1²+ω2²-ω3²)", zero(prodw - mC / (mH + mC) * w3s * (sumw - w3s)))
c_ = 12 / 13 * 9.86**2
f1 = np.sqrt(c_ * (9.86**2 - 5.92**2) / (c_ - 5.92**2))
ok("標準4 f2=5.92, f3=9.86 → f1=10.1（×10^13 Hz。実測 10.1）", close(f1, 10.10, 1e-3) and abs(3374 * 2.99792458e-3 - 10.11) < 0.01 and abs(1974 * 2.99792458e-3 - 5.92) < 0.005 and abs(3289 * 2.99792458e-3 - 9.86) < 0.005)

# ── 標準5 ひねらずに一周 ─────────────────────────────


def Ry(q_):
    return sp.Matrix([[sp.cos(q_), 0, sp.sin(q_)], [0, 1, 0], [-sp.sin(q_), 0, sp.cos(q_)]])


ez = sp.Matrix([0, 0, 1])
steps = [Ry(h90), Rz(h90) * Ry(h90), Rx(h90) * Rz(h90) * Ry(h90)]
ok("標準5 腕：上→x→y→上 と動かすと、腕のまわりに90°回っている", steps[0] * ez == sp.Matrix([1, 0, 0]) and steps[1] * ez == sp.Matrix([0, 1, 0]) and steps[2] == Rz(h90))
th0 = sp.symbols("theta_0", positive=True)
tot = 2 * sp.pi - 2 * sp.pi * sp.cos(th0)
ok("標準5 円錐を一周：ψ のずれ -2πcosθ0、2π を足すと立体角 2π(1-cosθ0)。θ0=60° で 180°", zero(sp.integrate(sp.sin(q), (q, 0, th0)) * 2 * sp.pi - tot) and tot.subs(th0, sp.pi / 3) == sp.pi)
# 数値：ω3=0 を保って φ を一周させたときの回転行列


def Rnum(f, t_, p):
    c, s = np.cos, np.sin
    z_ = lambda q_: np.array([[c(q_), -s(q_), 0], [s(q_), c(q_), 0], [0, 0, 1]])
    x_ = lambda q_: np.array([[1, 0, 0], [0, c(q_), -s(q_)], [0, s(q_), c(q_)]])
    return z_(f) @ x_(t_) @ z_(p)


R0 = Rnum(0, 1.1, 0.3)
R1 = Rnum(2 * np.pi, 1.1, 0.3 - 2 * np.pi * np.cos(1.1))
rel = R0.T @ R1
ang = np.arctan2(rel[1, 0], rel[0, 0]) % (2 * np.pi)
ok("標準5 一周後の物体は e3 のまわりに 2π(1-cosθ0) 回っている", close(ang, 2 * np.pi * (1 - np.cos(1.1)), 1e-9) and close(rel[2, 2], 1))
ok("標準5 フーコー：θ0=90°-λ とすると ψ' = -Ω sinλ", zero(-sp.cos(sp.pi / 2 - q) + sp.sin(q)))

# ── 標準6 空中のひねり ─────────────────────────────
Lz = sp.symbols("L", positive=True)
phd, thd = sp.symbols("phid thetad")
s = sp.solve([phd * sp.sin(q) * sp.sin(c1) + thd * sp.cos(c1) - Lz / I1 * sp.sin(q) * sp.sin(c1),
              phd * sp.sin(q) * sp.cos(c1) - thd * sp.sin(c1) - Lz / I1 * sp.sin(q) * sp.cos(c1)], [phd, thd], dict=True)[0]
ok("標準6 θ'=0、φ'=L/I1", zero(s[phd] - Lz / I1) and zero(s[thd]))
psd = Lz * sp.cos(q) * (1 / I3 - 1 / I1)
ok("標準6 ψ' = ω3 - φ'cosθ = L cosθ (1/I3-1/I1)", zero(Lz * sp.cos(q) / I3 - Lz / I1 * sp.cos(q) - psd))
ok("標準6 薄い円板（I3=2I1、傾き小）：φ'≈2ω3、ψ'=-ω3", zero((Lz / I1).subs(Lz, I3 * c0).subs(I3, 2 * I1) - 2 * c0) and zero((1 - I3 / I1).subs(I3, 2 * I1) + 1))
ok("標準6 ψ' = -Ω_b（Ω_b=(I3-I1)ω3/I1）", zero(psd.subs(Lz, I3 * c0 / sp.cos(q)) + (I3 - I1) / I1 * c0))
ok("標準6 I1/I3=16、傾き0.10 rad：宙返り1回あたりひねり1.5回", close(np.sin(0.10) * 15, 1.5, 3e-3))

# ── 標準7 中の見えない箱 ─────────────────────────────
Ixx, Iyy, Ixy = sp.symbols("Ixx Iyy Ixy")
n = sp.Matrix([sp.cos(q), sp.sin(q)])
Iq = (n.T * sp.Matrix([[Ixx, Ixy], [Ixy, Iyy]]) * n)[0]
ok("標準7 I(β) = (Ixx+Iyy)/2 + (Ixx-Iyy)/2 cos2β + Ixy sin2β", zero(sp.simplify(Iq - ((Ixx + Iyy) / 2 + (Ixx - Iyy) / 2 * sp.cos(2 * q) + Ixy * sp.sin(2 * q)))))
Jb = np.array([[5.0, 5.73 - 4.0], [5.73 - 4.0, 3.0]])
ev, vec = np.linalg.eigh(Jb)
b0 = np.degrees(np.arctan2(vec[1, 1], vec[0, 1])) % 180
ok("標準7 I(β) = 4 + 2cos(2β-60°) が 5, 4+√3, 3 を通る", [sp.nsimplify(4 + 2 * sp.cos(2 * b_v - sp.pi / 3)) for b_v in (0, sp.pi / 4, sp.pi / 2)] == [5, 4 + sp.sqrt(3), 3])
ok("標準7 5.0, 5.73, 3.0 → Ixy=1.73、主慣性モーメント 6.0 と 2.0、軸は 30° と 120°", close(ev[1], 6.0, 1e-3) and close(ev[0], 2.0, 1e-2) and abs(b0 - 30) < 0.1)
ok("標準7 Izz=7.0：6+2-7=1.0 → Σmz²=0.50×10^-3、M=0.50 kg で z の広がり 0.032 m", close(np.sqrt(0.5e-3 / 0.50), 0.0316, 1e-3))
ok("標準7 中間の 6.0（30°の軸）が不安定：λ/Ω = √((7-6)(6-2)/(2·7)) = 0.53", close(np.sqrt(1 * 4 / 14), 0.53, 1e-2))

# ── 標準8 つるしたこま ─────────────────────────────
C = sp.symbols("C", positive=True)  # C = |cosθ0|
p = sp.symbols("p", positive=True)
roots = sp.solve(I1 * C * q**2 + p * q - Mgd, q)
ok("標準8 φ' = [-p ± √(p²+4 I1 C Mgd)]/(2I1C)、和 -p/(I1C)、積 -Mgd/(I1C)", zero(sum(roots) + p / (I1 * C)) and zero(roots[0] * roots[1] + Mgd / (I1 * C)))
ok("標準8 p=0 なら φ'²=Mgd/(I1C)（円錐振り子）", all(zero(r_.subs(p, 0) ** 2 - Mgd / (I1 * C)) for r_ in roots))
O1, O2 = sp.symbols("O1 O2", real=True)
ok("標準8 2つの円運動の和は、向き (Ω1+Ω2)t/2 の直線の上の往復", zero(sp.expand_trig(sp.cos(O1 * t) + sp.cos(O2 * t) - 2 * sp.cos((O1 - O2) * t / 2) * sp.cos((O1 + O2) * t / 2)).rewrite(sp.exp)) and
   zero(sp.expand_trig(sp.sin(O1 * t) + sp.sin(O2 * t) - 2 * sp.cos((O1 - O2) * t / 2) * sp.sin((O1 + O2) * t / 2)).rewrite(sp.exp)))
ok("標準8 I1=1.0, I3=5.0e-3, ω3=20：回る速さ 0.050 rad/s、1周 126 s", close(5e-3 * 20 / 2, 0.05) and close(2 * np.pi / 0.05, 126, 3e-3))
# 数値：こまの厳密な方程式で、つるしたこまの振動面が -I3ω3/(2I1) で回ることを確かめる（I1=1, Mgd=9.8, p=0.10）
pval, Dv = 0.10, 9.8


def hang(tt, z):
    # 軸の先の位置 n（単位ベクトル）と n' で書いた式： I1 n×n'' + p n' = トルク
    n_, v_ = z[:3], z[3:]
    rhs = Dv * np.cross(n_, [0, 0, -1.0]) - pval * v_
    acc = -np.cross(n_, rhs) - (v_ @ v_) * n_
    return np.concatenate([v_, acc])


z0 = np.array([np.sin(0.05), 0, -np.cos(0.05), 0, 0, 0])
r_ = solve_ivp(hang, (0, 20), z0, rtol=1e-9, atol=1e-11, max_step=0.02)
X_, Y_ = r_.y[0], r_.y[1]
late = r_.t > 19.0
i_ = np.argmax(np.hypot(X_, Y_) * late)
direc = np.arctan2(Y_[i_], X_[i_])
direc = (direc + np.pi / 2) % np.pi - np.pi / 2
ok("標準8 数値：振動面の向きは t=20 s ころ -0.05 t（-I3ω3/(2I1)）", abs(direc + 0.05 * r_.t[i_]) < 0.02)

# ── 発展1 楕円の向き ─────────────────────────────
Y = sp.Function("y")(t)
Lo = m / 2 * (d(X) ** 2 + d(Y) ** 2) - k / 2 * (X**2 + Y**2)
ok("発展1 δx=εy', δy=εx' で δL = ε d(mx'y' - kxy)/dt", zero((dL(Lo, (X, Y), (d(Y), d(X))) - d(m * d(X) * d(Y) - k * X * Y)).doit()))
ok("発展1 Q = mx'y' + kxy", zero(2 * m * d(X) * d(Y) - (m * d(X) * d(Y) - k * X * Y) - (m * d(X) * d(Y) + k * X * Y)))
ok("発展1 δx=εx', δy=0 で Λ=mx'²/2 - kx²/2、Q=mx'²/2 + kx²/2", zero((dL(Lo, (X, Y), (d(X), sp.Integer(0))) - d(m * d(X) ** 2 / 2 - k * X**2 / 2)).doit()))
vx, vy = sp.symbols("vx vy", real=True)
Am = sp.Matrix([[m * vx**2 + k * x**2, m * vx * vy + k * x * y], [m * vx * vy + k * x * y, m * vy**2 + k * y**2]])
ok("発展1 tr A = 2E、det A = (k/m)ℓz²", zero(Am.trace() - (m * (vx**2 + vy**2) + k * (x**2 + y**2))) and zero(Am.det() - k / m * (m * (x * vy - y * vx)) ** 2))
A0 = sp.Matrix([[5, 4], [4, 5]])
ok("発展1 r0=(2,1)c, v0=ω(1,2)c：A=kc²[[5,4],[4,5]]、固有値9,1、半軸 3c と c、長軸は45°", sp.Matrix([[2 * 2 + 1 * 1, 2 * 1 + 1 * 2], [4, 1 + 4]]) == A0 and A0.eigenvals() == {9: 1, 1: 1} and A0 * sp.Matrix([1, 1]) == 9 * sp.Matrix([1, 1]))
tt = np.linspace(0, 2 * np.pi, 20001)
rr = np.hypot(2 * np.cos(tt) + np.sin(tt), np.cos(tt) + 2 * np.sin(tt))
ok("発展1 数値：軌道の最も遠い点は3c、近い点はc", close(rr.max(), 3, 1e-6) and close(rr.min(), 1, 1e-6))

# ── 発展2 三角形の分子 ─────────────────────────────
angs = np.radians([90, 210, 330])
pos = np.array([[np.cos(q_), np.sin(q_)] for q_ in angs])
K6 = np.zeros((6, 6))
for i in range(3):
    for j in range(i + 1, 3):
        e = pos[i] - pos[j]
        e /= np.linalg.norm(e)
        b6 = np.zeros(6)
        b6[2 * i:2 * i + 2], b6[2 * j:2 * j + 2] = e, -e
        K6 += np.outer(b6, b6)
ev = np.sort(np.linalg.eigvalsh(K6))
ok("発展2 ω² は 0,0,0,3k/2m,3k/2m,3k/m、和（トレース）は 6k/m", np.allclose(ev, [0, 0, 0, 1.5, 1.5, 3]) and close(np.trace(K6), 6))
br = pos.flatten()
ok("発展2 息をする形 ω²=3k/m（辺は √3 r のびる）", np.allclose(K6 @ br, 3 * br) and close(np.linalg.norm(2 * pos[0] - 2 * pos[1]) - np.linalg.norm(pos[0] - pos[1]), np.sqrt(3)))
s3 = np.sqrt(3) / 2
form = np.array([0, 1, s3, -0.5, -s3, -0.5])
ok("発展2 直交から作った形 (0,1),(√3/2,-1/2),(-√3/2,-1/2)（番号は上・左下・右下）は ω²=3k/2m", np.allclose(K6 @ form, 1.5 * form))
S = np.zeros((6, 6))
c12, s12 = -0.5, s3
for i in range(3):
    S[2 * ((i + 1) % 3):2 * ((i + 1) % 3) + 2, 2 * i:2 * i + 2] = [[c12, -s12], [s12, c12]]
ok("発展2 120°回す行列 S は SᵀKS=K、S³=1、S で変わらない形は2次元（息をする形と回転）", np.allclose(S.T @ K6 @ S, K6) and np.allclose(np.linalg.matrix_power(S, 3), np.eye(6)) and np.sum(np.isclose(np.linalg.eigvals(S), 1)) == 2)

# ── 発展3 裏返る時刻 ─────────────────────────────


def euler(I_, w_, T_, n_=200001):
    f = lambda tt, z: [(I_[1] - I_[2]) * z[1] * z[2] / I_[0], (I_[2] - I_[0]) * z[2] * z[0] / I_[1], (I_[0] - I_[1]) * z[0] * z[1] / I_[2]]
    r_ = solve_ivp(f, (0, T_), w_, rtol=1e-10, atol=1e-12, dense_output=True)
    ts = np.linspace(0, T_, n_)
    return ts, r_.sol(ts)


ts, ws = euler((1, 2, 3), (0.02, 1, 0.02), 40)
sg = np.where(np.diff(np.sign(ws[1])))[0]
cross = ts[sg]
t1 = np.sqrt(3) * np.log(2 / (0.02 * (np.sqrt(3) - 1) / 2))
dt = np.sqrt(3) * np.log(8 / 0.02**2)
ok(f"発展3 裏返る時刻：式 {t1:.2f}, {t1 + dt:.2f}（1/Ω が単位）、数値 {cross[0]:.2f}, {cross[1]:.2f}", abs(t1 - 9.72) < 0.01 and abs(t1 + dt - 26.87) < 0.01 and abs(cross[0] - t1) < 0.02 and abs(cross[1] - t1 - dt) < 0.03)
ok("発展3 ln 20000 ≈ 9.90、間隔 ≈17.2/Ω", close(np.log(20000), 9.90, 1e-3) and close(dt, 17.15, 1e-3))
ok("発展3 はじめのずれを1/10にしても、最初の裏返りは √3 ln10 ≈ 4.0/Ω おそくなるだけ", close(np.sqrt(3) * np.log(10), 3.99, 1e-3))
lam = 1 / sp.sqrt(3)
gro = sp.Matrix([[0, -1], [-sp.Rational(1, 3), 0]])  # (ε1', ε3') = Ω gro (ε1, ε3)
ok("発展3 大きくなる組は ω1=-√3ω3（λ=Ω/√3）", sp.simplify(gro * sp.Matrix([-sp.sqrt(3), 1]) - lam * sp.Matrix([-sp.sqrt(3), 1])) == sp.zeros(2, 1))
dl_ = sp.symbols("delta", positive=True)
ok("発展3 t1 = √3 ln[4/((√3-1)δ)] の形", zero(sp.simplify(2 / (dl_ * (sp.sqrt(3) - 1) / 2) - 4 / ((sp.sqrt(3) - 1) * dl_))))
w1s, w2s, w3s_ = -1 / sp.cosh(lam * t), -sp.tanh(lam * t), lam / sp.cosh(lam * t)
eqs = [d(w1s) - (2 - 3) * w2s * w3s_, 2 * d(w2s) - (3 - 1) * w3s_ * w1s, 3 * d(w3s_) - (1 - 2) * w1s * w2s]
ok("発展3 ω2=-tanh(Ωt/√3), ω1=-1/cosh, ω3=1/(√3cosh) は 1:2:3 のオイラーの運動方程式の解", all(sp.simplify(e.rewrite(sp.exp)) == 0 for e in eqs))
ok("発展3 W = |L|²-2I2T = 3ω3²-ω1²（I0 が単位）は一定で、はじめ 2δ²", np.allclose(3 * ws[2] ** 2 - ws[0] ** 2, 2 * 0.02**2, atol=1e-8))
i1, i2, i3 = sp.symbols("i1 i2 i3", positive=True)
o1, o2, o3 = sp.symbols("o1 o2 o3")
ok("発展3 一般の形 |L|²-2I2T = I3(I3-I2)ω3² - I1(I2-I1)ω1²", zero(i1**2 * o1**2 + i2**2 * o2**2 + i3**2 * o3**2 - i2 * (i1 * o1**2 + i2 * o2**2 + i3 * o3**2) - (i3 * (i3 - i2) * o3**2 - i1 * (i2 - i1) * o1**2)))

# ── 発展4 サイクロイドを描くこま ───────────────────────────
aq, cq = sp.symbols("aq cq", positive=True)  # aq = p²/(2I1Mgd), cq = cosθ1
c2s = (aq - sp.sqrt(aq**2 - 4 * aq * cq + 4)) / 2
ok("発展4 cosθ2 = [a-√(a²-4a cosθ1+4)]/2（a=p²/(2I1Mgd)）", zero(sp.expand(aq * (cq - c2s) - (1 - c2s**2))))
ok("発展4 θ1=60°、a=2（p²=4I1Mgd）なら、ちょうど水平（θ2=90°）まで倒れる", c2s.subs({aq: 2, cq: sp.Rational(1, 2)}) == 0)
ok("発展4 本編 図9.3(c)（a=4.5、θ1=50°）は 62°", close(np.degrees(np.arccos(float(c2s.subs({aq: 4.5, cq: np.cos(np.radians(50))})))), 62.0, 1e-3))
ok("発展4 遅い歳差の式と合う：u0 ω_n/sinθ1 = Mgd/p、エネルギーのつり合い", zero((I1 * Mgd * sp.sin(q) / p**2) * (p / I1) / sp.sin(q) - Mgd / p) and zero(Mgd * sp.sin(q) * 2 * (I1 * Mgd * sp.sin(q) / p**2) - I1 / 2 * (2 * (I1 * Mgd * sp.sin(q) / p**2) * p / I1) ** 2))
uu_, t1_ = sp.symbols("uu theta_1", positive=True)
phd_ = p * (sp.cos(t1_) - sp.cos(t1_ + eps * uu_)) / (I1 * sp.sin(t1_ + eps * uu_) ** 2)
ph1 = sp.simplify(sp.diff(phd_, eps).subs(eps, 0))
ok("発展4 φ'sinθ1 = (p/I1)u（u の1次）", zero(ph1 * sp.sin(t1_) - p / I1 * uu_))
rhs_ = I1 * phd_**2 * sp.sin(t1_ + eps * uu_) * sp.cos(t1_ + eps * uu_) - p * phd_ * sp.sin(t1_ + eps * uu_)
ok("発展4 I1u'' = -(p²/I1)u + Mgd sinθ1（重力の項の変わり分 Mgd cosθ1 u は p²/I1 にくらべて小さい）", zero(sp.diff(rhs_, eps).subs(eps, 0) + p**2 / I1 * uu_))
I1v, pv, Dv4 = 7.0e-4, 4.0e-4 * 250, 0.20 * 9.8 * 0.050
u0 = I1v * Dv4 * 0.5 / pv**2
ok("発展4 数値：p=0.10、Mgd=0.098、沈む深さ 2u0=6.9e-3 rad=0.39°、ω_n=143 rad/s(23 Hz)、平均0.98 rad/s", close(pv, 0.10) and close(Dv4, 0.098) and close(2 * u0, 6.9e-3, 1e-2) and close(np.degrees(2 * u0), 0.39, 1e-2) and close(pv / I1v, 143, 2e-3) and close(pv / I1v / 2 / np.pi, 22.7, 3e-3) and close(Dv4 / pv, 0.98))


def topf(tt, z):
    th_, w_, f_ = z
    pf_ = pv * np.cos(np.radians(30))
    fd = (pf_ - pv * np.cos(th_)) / (I1v * np.sin(th_) ** 2)
    return [w_, (I1v * fd**2 * np.sin(th_) * np.cos(th_) - pv * fd * np.sin(th_) + Dv4 * np.sin(th_)) / I1v, fd]


Tn = 2 * np.pi * I1v / pv
r_ = solve_ivp(topf, (0, Tn), [np.radians(30), 0, 0], rtol=1e-10, atol=1e-13, dense_output=True)
tt = np.linspace(0, Tn, 401)
zz = r_.sol(tt)
s0 = np.sin(np.radians(30))
ok("発展4 数値：厳密な解は、サイクロイド u0(τ-sinτ), u0(1-cosτ) と 5% 以内で合う", np.max(np.abs(zz[0] - np.radians(30) - u0 * (1 - np.cos(pv / I1v * tt)))) < 0.05 * 2 * u0 and np.max(np.abs(zz[2] * s0 - u0 * (pv / I1v * tt - np.sin(pv / I1v * tt)))) < 0.05 * 2 * np.pi * u0)

# ── 発展5 月の長い軸 ─────────────────────────────
rng = np.random.default_rng(1)
pts = rng.normal(size=(12, 3)) * np.array([1.0, 0.7, 0.4]) * 1e-2
ms = rng.uniform(1, 2, 12)
pts -= (ms[:, None] * pts).sum(0) / ms.sum()
J = inertia(list(zip(ms, pts)))
e = np.array([1.0, 0, 0])
Uex = -sum(mm / np.linalg.norm(e + r0) for mm, r0 in zip(ms, pts))
Uap = -ms.sum() - 0.5 * (np.trace(J) - 3 * e @ J @ e)
quad = 0.5 * (np.trace(J) - 3 * e @ J @ e)
ok("発展5 U ≈ -GM m/R - (GM/2R³)(I1+I2+I3-3I_rr)", abs(Uex - Uap) < 0.03 * abs(quad) + 1e-5 and abs(quad) > 1e-4)
al_ = sp.Function("alpha")(t)
Ia, Ib, Ic, Om = sp.symbols("Ia Ib Ic Omega", positive=True)
Lm = Ic / 2 * (Om + d(al_)) ** 2 - sp.Rational(3, 2) * Om**2 * (Ia * sp.cos(al_) ** 2 + Ib * sp.sin(al_) ** 2)
ok("発展5 I3α'' = -(3/2)Ω²(I2-I1) sin2α", zero(sp.expand_trig(d(sp.diff(Lm, d(al_))) - sp.diff(Lm, al_) - (Ic * d(al_, 2) + sp.Rational(3, 2) * Om**2 * (Ib - Ia) * sp.sin(2 * al_)))))
rat = np.sqrt(3 * 2.3e-4)
ok("発展5 (I2-I1)/I3=2.3e-4、27.3日 → 揺れの周期 約1040日=2.8年", close(rat, 0.0263, 2e-3) and close(27.3 / rat, 1040, 2e-3) and close(27.3 / rat / 365.25, 2.8, 2e-2))
ok("発展5 α'の上限 Ω√(3(I2-I1)/I3) = 2.6% Ω", close(rat * 100, 2.6, 2e-2))
ok("発展5 棒（I1=0, I2=I3）では √3Ω、周期は公転の 1/√3=0.58倍", close(1 / np.sqrt(3), 0.577, 1e-3))

# ── 総合1 二酸化炭素分子 ─────────────────────────────
r, pfs = sp.symbols("r p", positive=True)
m1 = sp.symbols("m_1", positive=True)
l0 = sp.symbols("l_0", positive=True)
Ur = pfs**2 / (4 * m1 * r**2) + k * (r - l0) ** 2
pO = 2 * m1 * r**2 * Om
ok("総合1 つり合い k(r*-ℓ)=m1 r*Ω²", zero(sp.diff(Ur, r).subs(pfs, pO) - 2 * (k * (r - l0) - m1 * r * Om**2)))
ok("総合1 回りながらの対称な伸び縮み ω²=k/m1+3Ω²", zero(sp.diff(Ur, r, 2).subs(pfs, pO) / (2 * m1) - (k / m1 + 3 * Om**2)))
e0 = sp.symbols("e0", positive=True)  # p²/(4m1ℓ²)
Um = lambda rr_: e0 / (1 + rr_) ** 2 + (1 / eps) * rr_**2 * 1  # kℓ²=1/eps
del_ = eps * e0
ser = sp.series(e0 / (1 + del_) ** 2 + del_**2 / eps, eps, 0, 2).removeO()
ok("総合1 最低のエネルギー ≈ E0 - E0²/(kℓ²)", zero(ser - (e0 - eps * e0**2)))
ok("総合1 (Ω/ω_s)² = (2.0e12/2.5e14)² = 6.4e-5、ω_s=2π×4.0e13=2.5e14", close((2.0e12 / 2.5e14) ** 2, 6.4e-5) and close(2 * np.pi * 4.0e13, 2.5e14, 6e-3))
ok("総合1 慣性モーメント 2m1ℓ² = 7.2e-46 kg·m²（m1=2.66e-26, ℓ=1.16e-10）、k=m1ω_s²≈1.7e3 N/m", close(2 * 2.66e-26 * 1.16e-10**2, 7.2e-46, 1e-2) and close(2.66e-26 * 2.5e14**2, 1.7e3, 3e-2))
kx = np.array([[1, -1, 0], [-1, 2, -1], [0, -1, 1.0]])
vb = np.array([1, -2, 1.0])
KK = np.zeros((9, 9))
for j_, Kj in enumerate((np.outer(vb, vb) * 0.1, np.outer(vb, vb) * 0.1, kx)):
    KK[np.ix_([j_, j_ + 3, j_ + 6], [j_, j_ + 3, j_ + 6])] = Kj
mi = np.repeat(1 / np.sqrt([16.0, 12.0, 16.0]), 3)
nz = np.sum(np.abs(np.linalg.eigvalsh(KK * np.outer(mi, mi))) < 1e-12)
ok("総合1 自由度 9 = 角振動数0の動き5（平行移動3・回転2）+ 振動4", nz == 5)

# ── 総合2 ジャイロコンパス ─────────────────────────────
la = sp.symbols("lambda", positive=True)
wn, wu = Om * sp.cos(la), Om * sp.sin(la)  # 北と上の成分（x=北, y=西, z=上）
omv = sp.Matrix([wn, 0, wu + d(al_)])
e3 = sp.Matrix([sp.cos(al_), sp.sin(al_), 0])
eh = sp.Matrix([-sp.sin(al_), sp.cos(al_), 0])
omv = omv + d(ps) * e3
ok("総合2 ω の成分：軸の向き ψ'+Ωcosλcosα、横 -Ωcosλ sinα、上 α'+Ωsinλ", zero(omv.dot(e3) - (d(ps) + Om * sp.cos(la) * sp.cos(al_))) and zero(omv.dot(eh) + Om * sp.cos(la) * sp.sin(al_)) and zero(omv[2] - d(al_) - Om * sp.sin(la)))
Lgy = I1 / 2 * (omv.dot(eh) ** 2 + omv[2] ** 2) + I3 / 2 * omv.dot(e3) ** 2
pg = sp.diff(Lgy, d(ps))
ea = d(sp.diff(Lgy, d(al_))) - sp.diff(Lgy, al_)
pc = sp.symbols("p_c", positive=True)
ps_sub = pc / I3 - Om * sp.cos(la) * sp.cos(al_)
tar = I1 * d(al_, 2) - I1 * Om**2 * sp.cos(la) ** 2 * sp.sin(al_) * sp.cos(al_) + pc * Om * sp.cos(la) * sp.sin(al_)
ok("総合2 I1α'' = -pΩcosλ sinα + I1Ω²cos²λ sinαcosα", zero(sp.expand(ea.doit().subs(d(ps), ps_sub) - tar)))
hg = sp.expand(d(al_) * sp.diff(Lgy, d(al_)) + d(ps) * pg - Lgy)
Leff = I1 / 2 * d(al_) ** 2 - pc * Om * sp.cos(la) * sp.cos(al_) - I1 / 2 * Om**2 * sp.cos(la) ** 2 * sp.sin(al_) ** 2 + pc**2 / (2 * I3) - I1 / 2 * Om**2 * sp.sin(la) ** 2
ok("総合2 h = I1α'²/2 + U_eff(α) + 定数、U_eff = -pΩcosλcosα - I1Ω²cos²λsin²α/2", zero(hg.subs(d(ps), ps_sub) - Leff))
Lvec = I1 * (omv.dot(eh) * eh + omv[2] * sp.Matrix([0, 0, 1])) + I3 * omv.dot(e3) * e3
ok("総合2 E - Ω·L = h（増えた分は地球を回す側の仕事）", zero(Lgy - (sp.Matrix([wn, 0, wu]).dot(Lvec)) - hg))
Ov, lv = 7.3e-5, np.radians(60)
wc = np.sqrt(2 * 2000 * Ov * np.cos(lv))
ok("総合2 I3=2I1、ω3=2000 rad/s、λ=60°：角振動数0.38 rad/s、周期 16 s", close(wc, 0.382, 1e-3) and close(2 * np.pi / wc, 16.4, 3e-3))
Lv = np.array([4.0, 0, 0])
N = np.cross(Ov * np.array([np.cos(lv), 0, np.sin(lv)]), Lv)
ok("総合2 枠のトルク pΩsinλ = 2.5e-4 N·m（I3=2.0e-3、西の向き）", close(N[1], 2.5e-4, 2e-2) and abs(N[0]) < 1e-12 and abs(N[2]) < 1e-12)
beta = np.degrees(np.arctan(10 / (6.4e6 * Ov * np.cos(lv))))
ok("総合2 北へ 10 m/s で進む船では 2.5° 西にずれる（RΩ=467 m/s）", close(beta, 2.45, 5e-3) and close(6.4e6 * Ov, 467, 1e-3))
ok("総合2 p/(I1Ω cosλ) は 1 よりずっと大きい（1e8 くらい）", 2 * 2000 / (Ov * np.cos(lv)) > 1e7)

# ── 差しかえの候補（拡大の対称性） ───────────────────────────
nn = sp.symbols("n", positive=True)
Ls = m / 2 * d(X) ** 2 - al / X**nn
xi = 2 * t * d(X) - X
ok("候補 U=α/x^n：δL = ε[d(2tL)/dt + (2-n)α/x^n]", zero(sp.powsimp(sp.expand((dL(Ls, (X,), (xi,)) - d(2 * t * Ls)).doit() - (2 - nn) * al / X**nn))))
x0, v0 = sp.symbols("x_0 v_0", positive=True)
En = m * v0**2 / 2 + al / x0**2
xt = sp.sqrt(x0**2 + 2 * x0 * v0 * t + 2 * En / m * t**2)
ok("候補 n=2：x² = x0²+2x0v0t+(2E/m)t² は運動方程式の解", zero(sp.simplify(m * sp.diff(xt, t, 2) - 2 * al / xt**3)))

# ── 読み物の数値 ─────────────────────────────
ok("読み物 直方体 a>b>c（スマートフォン 15×7×0.8 cm）の比 I1:I2:I3 = 1:4.5:5.5", abs((15**2 + 0.8**2) / (7**2 + 0.8**2) - 4.5) < 0.05 and abs((15**2 + 7**2) / (7**2 + 0.8**2) - 5.5) < 0.05)
ok("読み物 おもちゃのこま（本編 9.2 の値）Mgd/(I3ω3)=4.2 rad/s、1周1.5 s", close(0.1 * 9.8 * 0.04 / (5e-5 * 188), 4.17, 2e-3) and close(2 * np.pi / 4.17, 1.5, 6e-3))
ok("読み物 CO2 の伸び縮みの角振動数の比 √(11/3)≈1.9、C の動く大きさは O の 8/3 倍", close(np.sqrt(11 / 3), 1.91, 3e-3) and close(2 * 16 / 12, 8 / 3))
# 本編 第9節のこま（I1=Mgd=1、p_ψ=3、はじめ50°で静かにはなす）の傾きの両端
ok("読み物 図6.1 の章動の両端 50° と 62°", close(np.degrees(np.arccos((4.5 - np.sqrt(4.5**2 - 18 * np.cos(np.radians(50)) + 4)) / 2)), 62.0, 1e-3))
# 回る輪のビーズ（Ω²R/g=2、θ=0.4 rad で静止）の h と、はじめの E（mgR が単位）
ok("読み物 図2.1 のビーズ：h=-1.07、はじめの E=-0.77", close(-np.sin(0.4) ** 2 - np.cos(0.4), -1.073, 1e-3) and close(np.sin(0.4) ** 2 - np.cos(0.4), -0.769, 1e-3))
ok("読み物 図3.1 の U=5x²-4xy+8y²+6x³：K=[[10,-4],[-4,16]]、固有値 8 と 18", sorted(np.linalg.eigvalsh(np.array([[10.0, -4], [-4, 16]])).round(9)) == [8, 18])
ok("読み物 台車と振り子の形 (-m2ℓ/(m1+m2),1)：重心が水平に動かない", zero((I1 + I3) * (-I3 * ell / (I1 + I3)) + I3 * ell))

print("----")
print("NG の数:", NG)
sys.exit(1 if NG else 0)
