"""問題集・読み物 第31巻の目次案（/tmp/plans/p31.md・r31.md）に書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。"""
import math
import sys
import warnings

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq

warnings.filterwarnings("ignore")  # 点電荷のそばの積分の警告（結果は下で確かめる）
pi = math.pi
c = 3.0e8
mu0 = 4e-7 * pi
eps0 = 1 / (mu0 * c**2)
ke = 9.0e9
e = 1.6e-19
me = 9.1e-31
mp = 1.67e-27
ng = 0


def check(name, cond):
    global ng
    ok = bool(cond)
    print(("OK " if ok else "NG ") + name)
    if not ok:
        ng += 1


def rel(a, b, tol=0.02):
    return abs(a - b) <= tol * abs(b)


def close(a, b, tol=1e-9):
    return bool(np.allclose(np.asarray(a, float), np.asarray(b, float), atol=tol, rtol=tol))


def zero(x):
    return sp.simplify(x) == 0


def gam(b):
    return 1 / math.sqrt(1 - b * b)


eta = np.diag([-1.0, 1, 1, 1])


def boost(b, ax=1):
    g = gam(b)
    L = np.eye(4)
    L[0, 0] = L[ax, ax] = g
    L[0, ax] = L[ax, 0] = -g * b
    return L


def Fup(E, B):
    """F^{μν}。E は E/c（単位は B と同じ）。"""
    Ex, Ey, Ez = E
    Bx, By, Bz = B
    return np.array([[0, Ex, Ey, Ez], [-Ex, 0, Bz, -By], [-Ey, -Bz, 0, Bx], [-Ez, By, -Bx, 0]], float)


def EB(F):
    return np.array([F[0, 1], F[0, 2], F[0, 3]]), np.array([F[2, 3], F[3, 1], F[1, 2]])


def Tmn(F):
    """μ0 T^{μν}"""
    Fd = eta @ F @ eta
    s = np.sum(F * Fd)
    return F @ eta @ F.T - 0.25 * eta * s


def eps4():
    from itertools import permutations
    A = np.zeros((4, 4, 4, 4))
    for p in permutations(range(4)):
        inv = sum(p[i] > p[j] for i in range(4) for j in range(i + 1, 4))
        A[p] = (-1) ** inv
    return A


EPS = eps4()


def dual(F):
    return 0.5 * np.einsum("mnrs,rs->mn", EPS, eta @ F @ eta)


# ═════════ 基本1：電荷だけの系、電流だけの系
def sq(v):
    v = np.asarray(v, float)
    return float(v @ eta @ v)


A1, I1, U1 = np.array([5.0, 4, 0, 0]), np.array([4.0, 5, 0, 0]), np.array([4.0, 4, 0, 0])
check("基本1 J_μJ^μ は (5,4) で −9、(4,5) で +9、(4,4) で 0", close([sq(A1), sq(I1), sq(U1)], [-9, 9, 0]))
L8 = boost(0.8)
check("基本1 β=0.80 の系で (5,4) → (3,0)：電流が消える", close(L8 @ A1, [3, 0, 0, 0]))
check("基本1 β=0.80 の系で (4,5) → (0,3)：電荷が消える", close(L8 @ I1, [0, 3, 0, 0]))
check("基本1 (4,4) は β=0.80 で 1/3 倍、β=−0.80 で 3倍になるだけ", close(L8 @ U1, U1 / 3) and close(boost(-0.8) @ U1, 3 * U1))
check("基本1 正の電荷 (6,4) と負の電荷 (−2,1) の和が (4,5)。速さは 2c/3 と c/2（負の電荷は −x の向き）", (6 - 2, 4 + 1) == (4, 5) and close([4 / 6, 1 / (-2)], [2 / 3, -0.5]))
rng = np.random.default_rng(1)
ok = True
for _ in range(300):
    n = rng.integers(1, 6)
    r = rng.uniform(0.1, 3, n)
    v = rng.uniform(-0.99, 0.99, n)
    ok &= sq([r.sum(), (r * v).sum(), 0, 0]) < 0
check("基本1 同じ符号の電荷だけ（速さ<c）なら、何種類あっても J_μJ^μ < 0", ok)

# ═════════ 基本2：走る電流の輪
b, I0, a_, b_ = 0.60, 2.0, 0.050, 0.050
g, V = gam(b), b * c
lam = g * V * I0 / c**2
check("基本2 辺の電荷密度 λ = γVI/c² = 5.0×10⁻⁹ C/m、縮んだ辺 4.0 cm", rel(lam, 5.0e-9, 1e-9) and rel(a_ / g, 0.040, 1e-9))
check("基本2 辺の電荷 VIa/c² = 2.0×10⁻¹⁰ C（γ が消える）", rel(lam * a_ / g, V * I0 * a_ / c**2, 1e-12) and rel(V * I0 * a_ / c**2, 2.0e-10, 1e-9))
check("基本2 輪と一緒に動く断面を通る電流：γI − λV = 2.5 − 0.9 = 1.6 A = I/γ", rel(g * I0, 2.5, 1e-9) and rel(lam * V, 0.9, 1e-9) and rel(g * I0 - lam * V, I0 / g, 1e-9) and rel(I0 / g, 1.6, 1e-9))
p2 = V * I0 * a_ / c**2 * b_
check("基本2 p = 1.0×10⁻¹¹ C·m = V m/c²（m = Iab = 5.0×10⁻³ A·m²）", rel(p2, 1.0e-11, 1e-9) and rel(V * (I0 * a_ * b_) / c**2, p2, 1e-12) and rel(I0 * a_ * b_, 5.0e-3, 1e-9))
# 向き：輪は x′y′ 平面で反時計回り。下の辺（y=0）の電流は +x → +、上の辺は −。p は −y、V×m = x×z = −y
check("基本2 向き：p は −y で、V×m の向き（x×z = −y）と同じ", np.sign(b_ * (-1)) == np.cross([1, 0, 0], [0, 0, 1])[1])

# ═════════ 基本3：走るコンデンサーのポテンシャル
t, x, y, z, cc, VV, E0 = sp.symbols("t x y z c V E0", positive=True)
gg = 1 / sp.sqrt(1 - VV**2 / cc**2)


def fields(phi, A):
    E = [-sp.diff(phi, q) - sp.diff(A[i], t) for i, q in enumerate((x, y, z))]
    B = [sp.diff(A[2], y) - sp.diff(A[1], z), sp.diff(A[0], z) - sp.diff(A[2], x), sp.diff(A[1], x) - sp.diff(A[0], y)]
    return E, B


phi = gg * E0 * z
A = [VV / cc**2 * phi, 0, 0]
E3, B3 = fields(phi, A)
check("基本3 (1) 極板に平行に走る：E = (0,0,−γE0)、B = (0, γVE0/c², 0)", zero(E3[2] + gg * E0) and zero(E3[0]) and zero(B3[1] - gg * VV * E0 / cc**2) and zero(B3[0]) and zero(B3[2]))
check("基本3 (2) 面電流 K=σV、σ=γε0E0 から μ0K = γVE0/c²（μ0ε0=1/c²）", zero(gg * E0 * VV / cc**2 - B3[1]))
Xp = gg * (x - VV * t)
phi = gg * E0 * Xp
A = [VV / cc**2 * phi, 0, 0]
E3, B3 = fields(phi, A)
check("基本3 (3) 極板に垂直に走る：−∂φ/∂x = −γ²E0、−∂A_x/∂t = +γ²β²E0、和は −E0、B=0", zero(-sp.diff(phi, x) + gg**2 * E0) and zero(-sp.diff(A[0], t) - gg**2 * VV**2 / cc**2 * E0) and zero(E3[0] + E0) and all(zero(q) for q in B3))
check("基本3 数値 β=0.60：γ=1.25、γ²=1.5625、γ²β²=0.5625、差1", close([1.25, 1.5625, 0.5625], [gam(.6), gam(.6)**2, gam(.6)**2 * .36]))
check("基本3 数値 E0=1.0×10⁴ V/m：E=1.25×10⁴ V/m、B=2.5×10⁻⁵ T", rel(1.25e4, gam(.6) * 1e4, 1e-9) and rel(gam(.6) * .6 * 1e4 / c, 2.5e-5, 1e-9))

# ═════════ 基本4：16マスの表から力を読む（単位 10⁻³ T）
F4 = Fup([1, 2, 0], [0, 0, 3])
check("基本4 表：1行目 (0,1,2,0)、2行目 (−1,0,3,0)、3行目 (−2,−3,0,0)、4行目 0", close(F4, [[0, 1, 2, 0], [-1, 0, 3, 0], [-2, -3, 0, 0], [0, 0, 0, 0]]))
g4 = gam(0.8)
Ud = np.array([-g4, 0, g4 * 0.8, 0])
K4 = F4 @ Ud
check("基本4 K^μ/(qc) = (8/3, 17/3, 10/3, 0)", close(K4, [8 / 3, 17 / 3, 10 / 3, 0]))
check("基本4 K^μU_μ = −40/9 + 40/9 = 0", close(K4 @ Ud, 0) and close(8 / 3 * (-5 / 3) + 10 / 3 * 4 / 3, 0))
check("基本4 力は F=K/γ = (3.4, 2.0)×10⁻³qc、陽子で 1.6×10⁻¹³ N と 9.6×10⁻¹⁴ N", close(K4[1:3] / g4, [3.4, 2.0]) and rel(3.4e-3 * e * c, 1.6e-13, 0.03) and rel(2.0e-3 * e * c, 9.6e-14))
check("基本4 E/c + u×B/c の直接計算 (1+0.80×3, 2) と一致", close([1 + 0.8 * 3, 2], K4[1:3] / g4))
check("基本4 仕事率 F·u = 2.3×10⁻⁵ W = cK⁰/γ", rel(9.6e-14 * 0.8 * c, 2.3e-5, 0.01) and rel(c * K4[0] / g4 * 1e-3 * e * c, 2.3e-5, 0.01))
# 対称な部分 S が、すべての U で S^{μν}U_μU_ν = 0 なら S = 0（10個の U で連立）
rows = []
for _ in range(40):
    w = rng.uniform(-0.55, 0.55, 3)
    u4 = np.array([-1, *w]) / math.sqrt(1 - w @ w)
    rows.append([u4[i] * u4[j] * (1 if i == j else 2) for i in range(4) for j in range(i, 4)])
check("基本4 どんな速度でも K^μU_μ=0 なら、対称な10成分はすべて0（残りは6）", np.linalg.matrix_rank(np.array(rows)) == 10)

# ═════════ 基本5：電場と磁場を入れかえる
F5 = Fup([.3, -1.1, .7], [.4, .2, -.9])
check("基本5 双対を2回とると −F", close(dual(dual(F5)), -F5))
E_, B_ = EB(F5)
Ed, Bd = EB(dual(F5))
check("基本5 双対は E/c → B、B → −E/c", close(Ed, B_) and close(Bd, -E_))
al = 0.7
Fm = math.cos(al) * F5 + math.sin(al) * dual(F5)
Em, Bm = EB(Fm)
check("基本5 まぜた場 E'=E cosα+cB sinα、cB'=−E sinα+cB cosα", close(Em, E_ * math.cos(al) + B_ * math.sin(al)) and close(Bm, -E_ * math.sin(al) + B_ * math.cos(al)))
check("基本5 エネルギー密度・流れ・応力のすべて（T^μν）が α によらない", close(Tmn(Fm), Tmn(F5)))
Fw = Fup([1, 0, 0], [0, 1, 0])
Ew, Bw = EB(math.cos(al) * Fw + math.sin(al) * dual(Fw))
check("基本5 +z に進む平面電磁波（E∥x）では、偏光の向きが x から y へ角 α 回る", close(Ew, [math.cos(al), math.sin(al), 0]) and close(np.cross(Ew, Bw), [0, 0, 1]))
# 電気双極子の放射場 (θ,φ) 成分 E=(k,0), cB=(0,k) → α=90° で E=(0,k), cB=(−k,0)。28-7 は p→−m/c で一致：E_φ=−k, cB_θ=+k
Eth, Eph, Bth, Bph = 1, 0, 0, 1
check("基本5 α=−90° で双極子の放射場は E_φ=−、B_θ=+（28-7 の磁気双極子の向き）", (-Bth, -Bph) == (0, -1) and (Eth, Eph) == (1, 0))
# 電荷 ρ の一様な球の中 E/c=(ρ/3ε0c) r（係数1）、B=0 → まぜた磁場の発散を差分で求める
def mixB(p):
    return EB(math.cos(al) * Fup(p, [0, 0, 0]) + math.sin(al) * dual(Fup(p, [0, 0, 0])))[1]


dv = sum((mixB(np.eye(3)[i] * .1)[i] - mixB(-np.eye(3)[i] * .1)[i]) / .2 for i in range(3))
check("基本5 電荷があると、まぜた磁場の発散は −(ρ/ε0c) sinα で0でない", close(dv, -3 * math.sin(al)))

# ═════════ 基本6：電場と磁場の「時空図」
cB, E = 5.0, 3.0


def tr(E, cB, b):
    g = gam(b)
    return g * (E - b * cB), g * (cB - b * E)


check("基本6 (cB_z, E_y) は (ct, x) と同じ式で変わる", close(EB(boost(.37) @ Fup([0, E, 0], [0, 0, cB]) @ boost(.37).T)[0][1], tr(E, cB, .37)[0]) and close(EB(boost(.37) @ Fup([0, E, 0], [0, 0, cB]) @ boost(.37).T)[1][2], tr(E, cB, .37)[1]))
check("基本6 β=0.60 で (cB,E) = (4,0)、β=−0.60 で (8.5,7.5)、不変量 16", close(tr(E, cB, .6), (0, 4)) and close(tr(E, cB, -.6), (7.5, 8.5)) and close(8.5**2 - 7.5**2, 16))
bs = 15 / 17
check("基本6 E が逆向きで同じ大きさになるのは β=15/17≈0.88（(0.60+0.60)/(1+0.36)）", close(tr(E, cB, bs), (-3, 5)) and close(bs, 1.2 / 1.36) and rel(bs, 0.88, 0.005))
check("基本6 β→1 で E'/(cB') → −1、β→−1 で +1", abs(tr(E, cB, .999999)[0] / tr(E, cB, .999999)[1] + 1) < 1e-4 and abs(tr(E, cB, -.999999)[0] / tr(E, cB, -.999999)[1] - 1) < 1e-4)
check("基本6 cB = 5.0×10³ V/m は B = 1.7×10⁻⁵ T", rel(5e3 / c, 1.7e-5))

# ═════════ 基本7：電気力線の半分が入る円盤
check("基本7 止まった電荷：60°〜120° の帯に力線の半分（cos60°=1/2）", close((math.cos(pi / 3) - math.cos(2 * pi / 3)) / 2, 0.5))
g7 = gam(.8)
al7 = math.atan(1 / (math.sqrt(3) * g7))
check("基本7 β=0.80：tanα = 1/(√3γ) = 0.35、α = 19°", rel(math.tan(al7), 0.35, 0.02) and rel(math.degrees(al7), 19, 0.01))


def flux(b, a):  # 真横から ±a の中の流束の割合
    f = lambda u: (1 - b * b) / (1 - b * b + b * b * u * u) ** 1.5
    return quad(f, -math.sin(a), math.sin(a))[0] / 2


check("基本7 直接の積分でも、±19.1° の中の流束は半分", close(flux(.8, al7), 0.5, 1e-8))
g99 = gam(.99)
a99 = math.atan(1 / (math.sqrt(3) * g99))
check("基本7 β=0.99（γ=7.1）：α = 0.081 rad = 4.7°、流束も半分", rel(g99, 7.1, 0.005) and rel(a99, 0.081, 0.01) and rel(math.degrees(a99), 4.7, 0.01) and close(flux(.99, a99), .5, 1e-7))
check("基本7 γ≫1 で α ≈ 1/(√3γ) = 0.58/γ", rel(1 / math.sqrt(3), 0.58, 0.01) and rel(math.atan(1 / (math.sqrt(3) * 100)), 0.58 / 100, 0.01))

# ═════════ 基本8：同じ電場を、時刻で書くか、場所で書くか
q_, m_, Ef = sp.symbols("q m E", positive=True)
X = sp.Function("X")(t)
v = X.diff(t)
La = m_ * v**2 / 2 + q_ * Ef * X
Lb = m_ * v**2 / 2 - q_ * Ef * t * v
chi = -Ef * X * t
check("基本8 L_b − L_a = q dχ/dt、χ = −Ext", zero(Lb - La - q_ * chi.diff(t)))
xs = sp.symbols("xs")
ch = -Ef * xs * t
check("基本8 ゲージ変換：A_x = ∂χ/∂x = −Et、φ' = −Ex − ∂χ/∂t = 0", zero(ch.diff(xs) + Ef * t) and zero(-Ef * xs - ch.diff(t)))
check("基本8 どちらのラグランジュ方程式も m x'' = qE", zero(sp.diff(La.diff(v), t) - La.diff(X) - (m_ * v.diff(t) - q_ * Ef)) and zero(sp.diff(Lb.diff(v), t) - Lb.diff(X) - (m_ * v.diff(t) - q_ * Ef)))
aa = sp.symbols("a", positive=True)
G = 1 + aa * xs / cc**2
xsol = cc**2 / aa * (sp.sqrt(1 + (aa * t / cc) ** 2) - 1)
check("基本8 γ=1+ax/c²、γβ=at/c から (1+ax/c²)²−(at/c)²=1、x=(c²/a)(√(1+(at/c)²)−1)", zero(G.subs(xs, xsol) ** 2 - (aa * t / cc) ** 2 - 1))
vsol = xsol.diff(t)
check("基本8 その x(t) は γmv = qEt（a=qE/m）を満たす", zero(vsol / sp.sqrt(1 - vsol**2 / cc**2) - aa * t))
a8 = e * 1.0e6 / me
check("基本8 電子・1.0×10⁶ V/m：at/c=3/4 で γ=5/4、v=0.60c、t=1.3 ns、x=0.13 m", close(math.sqrt(1 + 9 / 16), 1.25) and close(.75 / 1.25, .6) and rel(.75 * c / a8, 1.3e-9, 0.02) and rel(.25 * c**2 / a8, 0.13, 0.02))
check("基本8 a = 1.76×10¹⁷ m/s²", rel(a8, 1.76e17, 0.005))

# ═════════ 基本9：ケーブルを伝わる信号
l1, c1, ub, ua = sp.symbols("ell1 c1 b a", positive=True)
Q = sp.Function("Q")(x, t)
Lq = l1 * Q.diff(t) ** 2 / 2 - Q.diff(x) ** 2 / (2 * c1)
eq = sp.diff(sp.diff(Lq, Q.diff(t)), t) + sp.diff(sp.diff(Lq, Q.diff(x)), x)
check("基本9 方程式 ℓ1 Q_tt = Q_xx/c1、速さ 1/√(ℓ1c1)", zero(eq - (l1 * Q.diff(t, 2) - Q.diff(x, 2) / c1)))
check("基本9 λ = −Q_x と I = Q_t は、連続の式 λ_t + I_x = 0 をいつも満たす", zero(sp.diff(-Q.diff(x), t) + sp.diff(Q.diff(t), x)))
P9 = Q.diff(t) * sp.diff(Lq, Q.diff(x))
check("基本9 エネルギーの流れ = −Q_tQ_x/c1 = I·(λ/c1)（電流×電圧）", zero(P9 - Q.diff(t) * (-Q.diff(x)) / c1))
e0s, m0s = sp.symbols("epsilon0 mu0", positive=True)
check("基本9 同軸：ℓ1c1 = μ0ε0（半径によらず速さ c）", zero(m0s / (2 * sp.pi) * sp.log(ub / ua) * 2 * sp.pi * e0s / sp.log(ub / ua) - m0s * e0s))
check("基本9 運動量の密度 ℓ1Iλ = 流れ/v²", zero(l1 * Q.diff(t) * (-Q.diff(x)) - P9 * (l1 * c1)))
check("基本9 弦との対応：ρ→ℓ1、S→1/c1 で √(S/ρ)=1/√(ℓ1c1)", zero(sp.sqrt((1 / c1) / l1) - 1 / sp.sqrt(l1 * c1)))

# ═════════ 基本10：磁力線にそって走る
T10 = Tmn(Fup([0, 0, 0], [0, 0, 1])) * 2  # u=1
check("基本10 T = u diag(1,1,1,−1)", close(T10, np.diag([1, 1, 1, -1])))
L3 = boost(.6, 3)
check("基本10 磁場の向き（z）に走っても T はそのまま（流れも0）", close(L3 @ T10 @ L3.T, T10))
dust = np.diag([1.0, 0, 0, 0])
check("基本10 押し合わない粒子の集まりなら γ²u = 1.6u", close((L3 @ dust @ L3.T)[0, 0], 1.5625) and rel(1.5625, 1.6, 0.03))
L1 = boost(.6, 1)
Tx = L1 @ T10 @ L1.T
check("基本10 磁場に垂直（x）に走ると γ²(1+β²)u = 2.125u、T^01 = −2γ²βu = −1.875u", close([Tx[0, 0], Tx[0, 1]], [2.125, -1.875]))
Ep, Bp = EB(L1 @ Fup([0, 0, 0], [0, 0, 1]) @ L1.T)
check("基本10 変換した場から直接計算しても同じ 2.125u（E'/c=−0.75B、B'=1.25B）", close((Ep @ Ep + Bp @ Bp), 2.125) and close([Ep[1], Bp[2]], [-.75, 1.25]))
check("基本10 流れ/(c×エネルギー密度) = 15/17", close(1.875 / 2.125, 15 / 17))

# ═════════ 標準1：動く導体のオームの法則
s0, r0 = 2.3, 1.7
for u in (np.array([.0, .0, .0]), np.array([.3, -.4, .2])):
    gu = gam(math.sqrt(u @ u))
    Uu = gu * np.array([1, *u])
    J = r0 * Uu + s0 * F5 @ (eta @ Uu)
    # 静止系へ戻して J'=σE' を確かめる
    n = u if u @ u > 0 else np.array([1., 0, 0])
    ub2 = u @ u
    Lg = np.eye(4)
    if ub2 > 0:
        Lg[0, 0] = gu
        Lg[0, 1:] = Lg[1:, 0] = -gu * u
        Lg[1:, 1:] = np.eye(3) + (gu - 1) * np.outer(u, u) / ub2
    Jr = Lg @ J
    Er = EB(Lg @ F5 @ Lg.T)[0]
    check(f"標準1 J^μ = ρ0U^μ + σF^μνU_ν は、導体の系で (cρ0, σE')（u={u.tolist()}）", close(Jr, [r0, *(s0 * Er)]))
    check("標準1 ρ0 = −U_μJ^μ/c²", close(-(eta @ Uu) @ J, r0))
u = np.array([.3, -.4, .2])
gu = gam(math.sqrt(u @ u))
J = r0 * gu * np.array([1, *u]) + s0 * F5 @ (eta @ (gu * np.array([1, *u])))
check("標準1 成分：cρ = γ(cρ0 + σE·u/c)、J = γρ0u + γσ(E+u×B)", close(J[0], gu * (r0 + s0 * E_ @ u)) and close(J[1:], gu * r0 * u + gu * s0 * (E_ + np.cross(u, B_))))
check("標準1 流量計：uBd = 0.50×0.10×0.020 = 1.0 mV", rel(.5 * .1 * .02, 1.0e-3, 1e-9))
uB, r1, R1 = 1.0e-3, 3.0, 5.0
Ic = uB / (r1 + R1)
check("標準1 抵抗をつなぐ：流体を止める力 IBd の仕事率 = 電力 (uBd)²/(R+r)", rel(Ic * .1 * .02 * .5, uB**2 / (r1 + R1), 1e-12))

# ═════════ 標準2：光の4つの成分
a0, ax, ay, az, k, w, bb = sp.symbols("a0 a1 a2 a3 k omega b", real=True)
co = (t, x, y, z)


def dlow(f, mu):  # ∂_μ（c=1 とする。t は ct）
    return sp.diff(f, co[mu])


def dup(f, mu):
    return (-1 if mu == 0 else 1) * sp.diff(f, co[mu])


av = [a0, ax, ay, az]
ph = k * z - w * t
Aw = [q * sp.cos(ph) for q in av]
box = lambda f: -sp.diff(f, t, 2) + sum(sp.diff(f, q, 2) for q in (x, y, z))
check("標準2 □A=0 から ω²=c²k²", zero(box(Aw[1]) - (w**2 - k**2) * Aw[1]))
div = sum(dlow(Aw[m], m) for m in range(4)).subs(w, k)
check("標準2 ω=ck のとき、ローレンツゲージの条件は a⁰=a³", zero(div - k * (a0 - az) * sp.sin(k * z - k * t)))
chi2 = bb * sp.sin(k * z - k * t)
check("標準2 χ=b sin(k_νx^ν) で a^μ → a^μ + bk^μ（k^μ=(k,0,0,k)）", all(zero(dup(chi2, m) - bb * kk * sp.cos(k * z - k * t)) for m, kk in enumerate((k, 0, 0, k))))
Aw2 = [q.subs({w: k, az: a0}) for q in Aw]
Fw2 = sp.Matrix(4, 4, lambda i, j: dup(Aw2[j], i) - dup(Aw2[i], j))
check("標準2 a⁰=a³ の分は F に入らず、E=cB、E⊥B、E∥(a¹,a²)", all(not Fw2[i, j].has(a0) for i in range(4) for j in range(4)) and zero(Fw2[0, 3]) and zero(Fw2[0, 1] ** 2 + Fw2[0, 2] ** 2 - Fw2[2, 3] ** 2 - Fw2[3, 1] ** 2) and zero(Fw2[0, 1] * Fw2[2, 3] + Fw2[0, 2] * Fw2[3, 1]) and zero(Fw2[0, 1] * ay - Fw2[0, 2] * ax))
kv, avn = np.array([1., 0, 0, 1]), np.array([.7, .2, -.5, .7])
Fn = -(np.outer(kv, avn) - np.outer(avn, kv))
check("標準2 F_μνF^μν = 2[(k·k)(a·a) − (k·a)²]sin² = 0", close(np.sum(Fn * (eta @ Fn @ eta)), 0) and close(kv @ eta @ avn, 0))
L2 = boost(.6)
a2 = L2 @ np.array([0, 1., 0, 0])
k2 = L2 @ np.array([1., 0, 0, 1])
check("標準2 横（x）に走る系では a'⁰ = −γβa ≠ 0。ゲージ変換 b=−a'⁰/k'⁰ で時間成分を消せる", close(a2[0], -.75) and close((a2 - a2[0] / k2[0] * k2)[0], 0))
a3 = a2 - a2[0] / k2[0] * k2
check("標準2 消したあとの a' は進む向き k' に垂直で、大きさは同じ1", close(a3[1:] @ k2[1:], 0) and close(a3[1:] @ a3[1:], 1))

# ═════════ 標準3：E·B は方程式に何も足さない
fs = [sp.Function(f"A{i}")(t, x, y, z) for i in range(4)]  # A^μ（c=1）
Aup = fs
Alow = [-fs[0], fs[1], fs[2], fs[3]]
Fu = sp.Matrix(4, 4, lambda i, j: dup(Aup[j], i) - dup(Aup[i], j))
Fl = sp.Matrix(4, 4, lambda i, j: dlow(Alow[j], i) - dlow(Alow[i], j))
Fd = sp.zeros(4, 4)
for i in range(4):
    for j in range(4):
        Fd[i, j] = sum(sp.Rational(1, 2) * int(EPS[i, j, r, s]) * Fl[r, s] for r in range(4) for s in range(4) if EPS[i, j, r, s])
FFd = sp.expand(sum(Fl[i, j] * Fd[i, j] for i in range(4) for j in range(4)))
Gm = [2 * sum(Alow[n] * Fd[m, n] for n in range(4)) for m in range(4)]
check("標準3 F_μνF̃^μν = ∂_μ(2A_νF̃^μν)", sp.expand(FFd - sum(dlow(Gm[m], m) for m in range(4)).doit()) == 0)
Es = [Fu[0, i] for i in (1, 2, 3)]
Bs = [Fu[2, 3], Fu[3, 1], Fu[1, 2]]
EdB = sum(p * q for p, q in zip(Es, Bs))
check("標準3 F_μνF̃^μν = −(4/c)E·B", sp.expand(FFd + 4 * EdB) == 0)
Av = fs[1:]
AB = sum(p * q for p, q in zip(Av, Bs))
ExA = [Es[1] * Av[2] - Es[2] * Av[1], Es[2] * Av[0] - Es[0] * Av[2], Es[0] * Av[1] - Es[1] * Av[0]]
rhs = -sp.Rational(1, 2) * (sp.diff(AB, t) + sum(sp.diff(fs[0] * Bs[i] + ExA[i], q) for i, q in enumerate((x, y, z))))
check("標準3 E·B = −½[∂(A·B)/∂t + div(φB + E×A)]", sp.expand(sp.expand(EdB) - sp.expand(rhs.doit())) == 0)
check("標準3 止まった場では E·B = −div(φB)（div B=0）", sp.expand(sum(-sp.diff(fs[0], q) * Bs[i] for i, q in enumerate((x, y, z))) + sum(sp.diff(fs[0] * Bs[i], q) for i, q in enumerate((x, y, z)))) == 0)
Rb = sp.symbols("R", positive=True)
check("標準3 遠くの球面の上の φB の流束（φ∝1/r、B∝1/r³、面積∝r²）は R→∞ で0", sp.limit(1 / Rb * 1 / Rb**3 * 4 * sp.pi * Rb**2, Rb, sp.oo) == 0)
# 例：原点の磁気双極子（z 向き）と、z=±h の ±q。無限に近い点を除いて、E·B の全空間の積分が0
h = 1.0


def EdotB_shell(r):
    def f(ct):
        s_ = r * math.sqrt(1 - ct * ct)
        z_ = r * ct
        Ez = (z_ - h) / ((z_ - h) ** 2 + s_**2) ** 1.5 - (z_ + h) / ((z_ + h) ** 2 + s_**2) ** 1.5
        Es_ = s_ / ((z_ - h) ** 2 + s_**2) ** 1.5 - s_ / ((z_ + h) ** 2 + s_**2) ** 1.5
        Br, Bt = 2 * ct / r**3, math.sqrt(1 - ct * ct) / r**3
        Bz, Bs_ = Br * ct - Bt * math.sqrt(1 - ct * ct), Br * math.sqrt(1 - ct * ct) + Bt * ct
        return Ez * Bz + Es_ * Bs_
    return 2 * pi * r * r * quad(f, -1, 1, limit=200)[0]


# 双極子の芯は、半径 d の一様に磁化した球（中の磁場 2m/d³ z、係数 μ0/4π）に置きかえる
d_ = 0.3
Ez0 = lambda s_, z_: (z_ - h) / ((z_ - h) ** 2 + s_**2) ** 1.5 - (z_ + h) / ((z_ + h) ** 2 + s_**2) ** 1.5
inn = 4 / 3 * pi * d_**3 * Ez0(0, 0) * 2 / d_**3  # 電荷のない球の中の平均は中心の値
out = quad(EdotB_shell, d_, h - 1e-6, limit=200)[0] + quad(EdotB_shell, h + 1e-6, 400, limit=400)[0]
check("標準3 例：磁石の球と、上下に置いた ±q。球の中の負の分と、外の正の分が打ち消し合って和は0", abs(inn + out) < 3e-3 * abs(inn) and inn < 0 < out)

# ═════════ 標準4：つぶれた電場を並べる
s, Xx, gs = sp.symbols("s X g", positive=True)
prim = Xx / (s**2 * sp.sqrt(gs**2 * Xx**2 + s**2))
check("標準4 ∫dX/(γ²X²+s²)^{3/2} の原始関数は X/(s²√(γ²X²+s²))", zero(sp.diff(prim, Xx) - (gs**2 * Xx**2 + s**2) ** sp.Rational(-3, 2)))
check("標準4 両側の無限まで足すと 2/(γs²) → E = λ/(2πε0s)、γ が消える", zero(2 * sp.limit(prim, Xx, sp.oo) - 2 / (gs * s**2)))
for b in (.3, .9):
    g = gam(b)
    val = g * 1.0 / (4 * pi) * quad(lambda X_: 1 / (g * g * X_ * X_ + 1) ** 1.5, -np.inf, np.inf)[0]
    check(f"標準4 数値積分 β={b}：λ/(2πε0s) と一致", close(val, 1 / (2 * pi), 1e-8))
check("標準4 半分を受けもつ長さは |X| < s/(√3γ)", zero(prim.subs(Xx, s / (sp.sqrt(3) * gs)) - 1 / (2 * gs * s**2)))
check("標準4 磁場 VE/c² = μ0λV/(2πs) = μ0I/(2πs)", rel((1.8e8 / c**2) * 1e-9 / (2 * pi * eps0 * .02), mu0 * 1e-9 * 1.8e8 / (2 * pi * .02), 1e-9))

# ═════════ 標準5：エネルギーの流れが止まる系
ev, bv = np.array([0, 1., 0]), np.array([0, .6, .8])
F0 = Fup(ev, bv)
T0 = Tmn(F0)
check("標準5 E=cB、間の角の sin が 0.80：S/(cu) = 0.80、T^11 = u", close(T0[0, 1] / T0[0, 0], .8) and close(T0[1, 1], T0[0, 0]))
check("標準5 2β/(1+β²)=0.80 の解（β<1）は β=0.50", close(2 * .5 / (1 + .25), .8))
Lh = boost(.5)
Eh, Bh = EB(Lh @ F0 @ Lh.T)
g5 = gam(.5)
check("標準5 その系で E'/c = B' = γ(0, 0.60, 0.30)（平行）", close(Eh, g5 * np.array([0, .6, .3])) and close(Bh, Eh))
Th = Tmn(Lh @ F0 @ Lh.T)
check("標準5 流れ T'^01 = 0、u' = 0.60u", close(Th[0, 1], 0) and close(Th[0, 0], .6 * T0[0, 0]))
ok = True
for _ in range(200):
    p, q = rng.normal(size=3), rng.normal(size=3)
    T_ = Tmn(Fup(p, q))
    S2 = T_[0, 1:] @ T_[0, 1:]
    ok &= abs(T_[0, 0] ** 2 - S2 - ((q @ q - p @ p) ** 2 + 4 * (p @ q) ** 2) / 4) < 1e-9
check("標準5 u² − S²/c² = [(B²−E²/c²)² + 4(E·B)²/c²]/(4μ0²)（どんな場でも）", ok)
B00 = 1.0e-4
u5 = B00**2 / mu0
check("標準5 B0=1.0×10⁻⁴ T、E=3.0×10⁴ V/m：u = 8.0×10⁻³ J/m³、u' = 4.8×10⁻³ J/m³、S = 1.9×10⁶ W/m²", rel(u5, 8.0e-3, 0.01) and rel(.6 * u5, 4.8e-3, 0.01) and rel(.8 * u5 * c, 1.9e6, 0.01) and rel(B00 * c, 3.0e4, 1e-9))
check("標準5 平行になる向きは y 軸から arctan(1/2)=27°", rel(math.degrees(math.atan(.5)), 27, 0.02))
check("標準5 走る系の速さ 0.50c は、流れの速さ S/u = 0.80c とはちがう", close(T0[0, 1] / T0[0, 0], .8))

# ═════════ 標準6：磁場は、回る台と同じ
rr, w0, Bz = sp.symbols("r omega0 B", positive=True)
rd, td, Om = sp.symbols("rd td Omega", real=True)
L6 = m_ / 2 * (rd**2 + rr**2 * td**2) + q_ * Bz * rr**2 * td / 2 - m_ * w0**2 * rr**2 / 2
L6p = L6.subs(td, td + Om).subs(Bz, -2 * m_ * Om / q_)
check("標準6 Ω=−qB/2m の回る系では L = m(r'²+r²θ'²)/2 − m(ω0²+Ω²)r²/2", zero(sp.expand(L6p - (m_ / 2 * (rd**2 + rr**2 * td**2) - m_ * (w0**2 + Om**2) * rr**2 / 2))))
# 複素表示 ζ=x+iy：m ζ'' = −mω0²ζ − i q B ζ'
wp, wO = 1.0, -0.1  # ω0=1, Ω=−0.1 → qB/m=0.2
wprime = math.sqrt(wp**2 + wO**2)
f6 = lambda tt, Y: [Y[2], Y[3], -Y[0] + .2 * Y[3], -Y[1] - .2 * Y[2]]
sol = solve_ivp(f6, (0, 40), [1, 0, 0, 0], rtol=1e-10, atol=1e-12, dense_output=True)
tt = np.linspace(0, 40, 4001)
zz = (np.cos(wprime * tt) - 1j * wO / wprime * np.sin(wprime * tt)) * np.exp(1j * wO * tt)
Y = sol.sol(tt)
check("標準6 (a,0) で静かに放すと、回る系では半径 a と a|Ω|/ω' の細い楕円（数値で運動を追って一致）", np.max(abs(Y[0] + 1j * Y[1] - zz)) < 1e-6)
rad = np.hypot(Y[0], Y[1])
i_ = np.argmin(abs(tt - pi / wprime))
check("標準6 中心にいちばん近い距離は a|Ω|/ω'、いちばん遠い所（t=π/ω'）で速さが0（とがる）", rel(rad.min(), .1 / wprime, 0.01) and np.hypot(*sol.sol(pi / wprime)[2:]) < 1e-6 and rel(rad[i_], 1, 1e-3))
check("標準6 円運動の角振動数は ω' ± |Ω|（Ω=0.1, ω0=1 で代入して確認）", all(abs(-(ww**2) + 1 - s_ * .2 * ww) < 1e-12 for ww, s_ in ((wprime + .1, -1), (wprime - .1, 1))))
Oe = e * 1.0 / (2 * me)
f0 = c / 600e-9
check("標準6 電子・1.0 T：|Ω| = 8.8×10¹⁰ rad/s、振動数のずれ ±1.4×10¹⁰ Hz、600 nm（5.0×10¹⁴ Hz）の 2.8×10⁻⁵", rel(Oe, 8.8e10, 0.01) and rel(Oe / (2 * pi), 1.4e10, 0.01) and rel(f0, 5.0e14, 1e-9) and rel(Oe / (2 * pi) / f0, 2.8e-5, 0.01))
check("標準6 波長のずれ ±0.017 nm", rel(600 * Oe / (2 * pi) / f0, 0.017, 0.02))

# ═════════ 標準7：曲げにくい弦
u7 = sp.Function("u")(x, t)
rho, S_, Kb, n_, ell = sp.symbols("rho S K n ell", positive=True)
eq7 = rho * u7.diff(t, 2) - S_ * u7.diff(x, 2) + Kb * u7.diff(x, 4)
# オイラー-ラグランジュ：∂t(∂L/∂u_t)+∂x(∂L/∂u_x)−∂x²(∂L/∂u_xx)=0
el = sp.diff(rho * u7.diff(t), t) + sp.diff(-S_ * u7.diff(x), x) - sp.diff(-Kb * u7.diff(x, 2), x, 2)
check("標準7 方程式 ρu_tt = Su_xx − Ku_xxxx", zero(el - eq7))
um = sp.sin(n_ * sp.pi * x / ell) * sp.cos(w * t)
w2 = sp.solve(sp.simplify(eq7.subs(u7, um).doit() / um), w**2)[0]
Bn = sp.pi**2 * Kb / (S_ * ell**2)
check("標準7 ω_n² = (nπ/ℓ)²(S/ρ)(1+Bn²)、B=π²K/(Sℓ²)", zero(w2 - (n_ * sp.pi / ell) ** 2 * S_ / rho * (1 + Bn * n_**2)))
check("標準7 端の条件 u=0、u_xx=0 を満たす", zero(um.subs(x, 0)) and zero(um.diff(x, 2).subs(x, 0)) and zero(um.diff(x, 2).subs(x, ell).subs(n_, 3)))
vg = (S_ * k + 2 * Kb * k**3) / sp.sqrt(rho * (S_ * k**2 + Kb * k**4))
wk = sp.sqrt((S_ * k**2 + Kb * k**4) / rho)
check("標準7 群速度 (Sk+2Kk³)/(ρω) は位相速度より大きい（差は Kk³/(ρω)）", zero((vg - wk.diff(k)).subs({S_: 2, rho: 3, Kb: 5, k: 1.3}).evalf(30).round(12)) and zero((S_ * k + 2 * Kb * k**3) - (S_ * k + Kb * k**3) - Kb * k**3))
check("標準7 B=4.0×10⁻⁴ で10倍音は 10f_1 より 2.0% 高い（√(1.04/1.0004)=1.0196）", rel(math.sqrt(1.04 / 1.0004) - 1, 0.020, 0.03) and rel(math.sqrt(1.04 / 1.0004), 1.0196, 1e-4))

# ═════════ 標準8：弦の上を走る力
F0_, S8, r8, k8 = 100.0, 1.0e4, 1.0, 1.0e2
v8 = math.sqrt(S8 / r8)
mu8 = math.sqrt(k8 / S8)
check("標準8 波の速さ 100 m/s、1/μ = 10 m、止まった力のもとの高さ F0/(2√(Sκ)) = 5.0 cm", rel(v8, 100, 1e-9) and rel(1 / mu8, 10, 1e-9) and rel(F0_ / (2 * math.sqrt(S8 * k8)), .05, 1e-9))
G8 = gam(.8)
check("標準8 V=80 m/s：Γ=5/3、高さ 8.3 cm、幅 6.0 m", rel(G8 * .05, .083, 0.01) and rel(1 / (G8 * mu8), 6.0, 1e-9))
Xs, Vs, vs, kap, F8 = sp.symbols("X V v kappa F0", positive=True)
Gs = 1 / sp.sqrt(1 - Vs**2 / vs**2)
rs = S_ / vs**2
us = Gs * F8 / (2 * sp.sqrt(S_ * kap)) * sp.exp(-Gs * sp.sqrt(kap / S_) * Xs)
check("標準8 力のない所の方程式 ρV²u''= Su'' − κu", zero((rs * Vs**2 * us.diff(Xs, 2) - S_ * us.diff(Xs, 2) + kap * us) / us))
check("標準8 力の所の傾きの跳び：(S−ρV²)(−2u'(0+)) = F0", zero((S_ - rs * Vs**2) * (-2 * us.diff(Xs).subs(Xs, 0)) - F8))
V9 = 125.0
k9 = math.sqrt(k8 / (r8 * (V9**2 - v8**2)))
w9 = k9 * V9
check("標準8 V=125 m/s > v：指数関数の解はなく、波数 √(κ/ρ(V²−v²)) = 0.13 /m（波長 47 m）、分散関係 ω²=v²k²+κ/ρ と合う", rel(k9, .13, 0.03) and rel(2 * pi / k9, 47, 0.01) and rel(w9**2, v8**2 * k9**2 + k8 / r8, 1e-9))
check("標準8 群速度 v²/V = 80 m/s < V なので、波は力の後ろに残る", rel(v8**2 * k9 / w9, 80, 1e-9) and rel(v8**2 / V9, 80, 1e-9))

# ═════════ 基本11：光の塊のエネルギーと振動数
Fw = Fup([0, 1, 0], [0, 0, 1])
D9 = gam(.8) * (1 - .8)
Tw = Tmn(boost(.8) @ Fw @ boost(.8).T)
check("基本11 平面電磁波では T^00=T^01=T^11=u", close([Tmn(Fw)[0, 0], Tmn(Fw)[0, 1], Tmn(Fw)[1, 1]], [Tmn(Fw)[0, 0]] * 3))
check("基本11 T'^00 = γ²(1−2β+β²)u = D²u、β=0.80 で D=1/3、u/9", close(D9, 1 / 3) and close(math.sqrt(.2 / 1.8), 1 / 3) and close(Tw[0, 0], Tmn(Fw)[0, 0] / 9))
check("基本11 長さ L/D=3L、エネルギー D²·(1/D)=D=1/3 倍 → 振動数と同じ割合", close(D9**2 / D9, D9) and close(1 / D9, 3))
check("基本11 (W/c, P)=(1,1) のローレンツ変換でも D 倍", close((boost(.8) @ [1, 1, 0, 0])[:2], [D9, D9]))

# ═════════ 標準9：時空の市松模様
kx, wt, aa_, bb_ = sp.symbols("X T a b", real=True)
aw, bw = sp.cos(kx - wt), sp.cos(kx + wt)
check("標準9 E_y=2E0 cos kx cos ωt、cB_z=2E0 sin kx sin ωt（a+b と a−b）", zero(sp.expand_trig(aw + bw) - 2 * sp.cos(kx) * sp.cos(wt)) and zero(sp.expand_trig(aw - bw) - 2 * sp.sin(kx) * sp.sin(wt)))
check("標準9 c²B²−E² = −4ab = −4E0² cos(kx−ωt)cos(kx+ωt)", zero(sp.expand((aa_ - bb_) ** 2 - (aa_ + bb_) ** 2) + 4 * aa_ * bb_))
rA, rB = .7, -.3
Fs = Fup([0, rA + rB, 0], [0, 0, rA - rB])
check("標準9 T^00=ε0(a²+b²)、T^01=ε0(a²−b²)（μ0T の単位で a²+b²、a²−b²）", close([Tmn(Fs)[0, 0], Tmn(Fs)[0, 1]], [rA**2 + rB**2, rA**2 - rB**2]))
for A_, B_9 in ((.7, -.3), (.7, .3), (-.2, .9)):
    D = math.sqrt(abs(B_9 / A_))
    b = (1 - D * D) / (1 + D * D)
    F_ = boost(b) @ Fup([0, A_ + B_9, 0], [0, 0, A_ - B_9]) @ boost(b).T
    E2, B2 = EB(F_)
    T2 = Tmn(F_)
    check(f"標準9 (a,b)=({A_},{B_9})：a'=Da, b'=b/D、D=√|b/a| の系で流れ0、密度 2|ab|、{'磁場が0' if A_ * B_9 > 0 else '電場が0'}", close(T2[0, 1], 0) and close(T2[0, 0], 2 * abs(A_ * B_9)) and close(B2[2] if A_ * B_9 > 0 else E2[1], 0))
check("標準9 磁場が0になる系の速さ β = cB/E = tan kx tan ωt", zero(sp.simplify(sp.sin(kx) * sp.sin(wt) / (sp.cos(kx) * sp.cos(wt)) - sp.tan(kx) * sp.tan(wt))))
uu = aw**2 + bw**2
SS = aw**2 - bw**2
check("標準9 u=E0²ε0(1+cos2kx cos2ωt)、S=ε0cE0² sin2kx sin2ωt、∂u/∂t+∂S/∂x=0", zero(sp.expand_trig(uu - 1 - sp.cos(2 * kx) * sp.cos(2 * wt))) and zero(sp.expand_trig(SS - sp.sin(2 * kx) * sp.sin(2 * wt))) and zero(sp.expand_trig(uu.diff(wt) + SS.diff(kx))))
check("標準9 2.45 GHz：波長 12 cm、電場の腹と磁場の腹の間隔 λ/4 = 3.1 cm、入れかわる時間 T/4 = 0.10 ns", rel(c / 2.45e9, .12, 0.03) and rel(c / 2.45e9 / 4, .031, 0.02) and rel(1 / 2.45e9 / 4, 1.0e-10, 0.03))

# ═════════ 発展1：1つの行列が、3種類の運動を生む
check("発展1 混合の表 M=F^μ_ν の固有方程式 λ⁴+(B²−E²/c²)λ²−(E·B)²/c²=0（どんな E,B でも）", all(close(np.poly(Fup(p, q) @ eta), [1, 0, q @ q - p @ p, 0, -(p @ q) ** 2], 1e-8) for p, q in ((rng.normal(size=3), rng.normal(size=3)) for _ in range(20))))
for p, q in ((.6, 1.0), (1.0, .6), (1.0, 1.0)):
    M = Fup([0, p, 0], [0, 0, q]) @ eta
    check(f"発展1 E/c={p}, B={q}：M³ = (E²/c²−B²)M", close(M @ M @ M, (p * p - q * q) * M))


def run(p, q, T):
    M = Fup([0, p, 0], [0, 0, q]) @ eta
    s_ = solve_ivp(lambda ta, Y: np.concatenate([Y[4:], M @ Y[4:]]), (0, T), [0, 0, 0, 0, 1, 0, 0, 0], rtol=1e-11, atol=1e-13, dense_output=True)
    return s_.sol


# (i) E<cB（c=1, q/m=1）
p, q = .6, 1.0
kq = math.sqrt(q * q - p * p)
Tp = 2 * pi / kq
Y = run(p, q, Tp)
g1 = gam(p / q)
check("発展1 E=0.60cB：固有時で1周期 2π/√(B²−E²/c²)、実験室の周期 γ³·2πm/(qB)=1.95倍", close(Y(Tp)[4:], [1, 0, 0, 0], 1e-7) and close(Y(Tp)[0], g1**3 * 2 * pi, 1e-7) and rel(g1**3, 1.95, 0.002))
check("発展1 1周期の平均の速さ = E/B", close(Y(Tp)[1] / Y(Tp)[0], p / q, 1e-8))
Ym = Y(Tp / 2)
check("発展1 y のいちばん大きい値 2γ²mE/(qB²) = 1.9 mc/(qB)、そこで γ=(B²+E²/c²)/(B²−E²/c²)=2.1、速さ 15c/17", close(Ym[2], 2 * g1**2 * p / q**2, 1e-8) and rel(Ym[2], 1.9, 0.02) and close(Ym[4], (q * q + p * p) / (q * q - p * p), 1e-8) and rel(Ym[4], 2.1, 0.02) and close(Ym[5] / Ym[4], 15 / 17, 1e-8))
check("発展1 遅い極限（E≪cB）で 到達テスト5 の 2E/(Bω)、2πm/(qB) に戻る", rel(2 * gam(.01) ** 2 * .01, 2 * .01, 1e-3) and rel(gam(.01) ** 3, 1, 1e-3))
# (ii) E=cB
Y = run(1.0, 1.0, 6.0)
ta = 5.0
check("発展1 E=cB：U/c=(1+w²/2, w²/2, w, 0)、w=qBτ/m", close(Y(ta)[4:], [1 + ta**2 / 2, ta**2 / 2, ta, 0], 1e-7))
check("発展1 E=cB：ct=(mc/qB)(w+w³/6)、x=(mc/qB)w³/6、y=(mc/qB)w²/2、y³=(9/2)(mc/qB)x²", close(Y(ta)[:3], [ta + ta**3 / 6, ta**3 / 6, ta**2 / 2], 1e-7) and close(Y(ta)[2] ** 3, 4.5 * Y(ta)[1] ** 2, 1e-7))
check("発展1 E=cB：γ − γv_x/c = 1 が一定", close(Y(ta)[4] - Y(ta)[5], 1, 1e-8))
# (iii) E>cB
p, q = 1.0, .6
kq = math.sqrt(p * p - q * q)
Y = run(p, q, 14.0)
ta = 14.0
check("発展1 E>cB（cB=0.60E）：γ = 1+(E²/c²)(cosh λτ' −1)/λ²、λ²=E²/c²−B²", close(Y(ta)[4], 1 + p * p * (math.cosh(kq * ta) - 1) / kq**2, 1e-6))
check("発展1 E>cB：進む向きは一定に近づき tan = √(E²/c²−B²)/B = 4/3（x軸から 53°）、γ/t → λ·q/m", rel(Y(ta)[6] / Y(ta)[5], 4 / 3, 1e-3) and rel(math.degrees(math.atan(4 / 3)), 53, 0.01) and rel(Y(ta)[4] / Y(ta)[0], kq, 1e-3))
lam_ = sp.symbols("lambda")
check("発展1 平行な系で読む：λ²=E0²/c² と −B0²。和は E0²/c²−B0²、積は −E0²B0²/c²", zero(sp.expand((lam_ - 9) * (lam_ + 4)) - (lam_**2 + (4 - 9) * lam_ - 36)))

# ═════════ 発展2：床のばねの項
kp, qs = sp.symbols("kappa q", positive=True)
rsy = sp.symbols("r", positive=True)
phs = qs * sp.exp(-kp * rsy) / (4 * sp.pi * e0s * rsy)
lap = lambda f: sp.diff(rsy**2 * sp.diff(f, rsy), rsy) / rsy**2
check("発展2 φ = q e^{−κr}/(4πε0r) は ∇²φ = κ²φ（r>0）、κ→0 でクーロン", zero(lap(phs) - kp**2 * phs) and zero(phs.subs(kp, 0) - qs / (4 * sp.pi * e0s * rsy)))
fl = 4 * sp.pi * rsy**2 * (-sp.diff(phs, rsy))
check("発展2 球面から出る流束 = (q/ε0)(1+κr)e^{−κr}", zero(fl - qs / e0s * (1 + kp * rsy) * sp.exp(-kp * rsy)))
check("発展2 −ε0κ²φ を全空間で足すと −q", zero(sp.integrate(-e0s * kp**2 * phs * 4 * sp.pi * rsy**2, (rsy, 0, sp.oo)) + qs))
# 場の方程式：L=−FF/4−κ²A_μA^μ/2（μ0=1,c=1）。変分で ∂_νF^{μν}+κ²A^μ=0
dF = [sum(dlow(Fu[m, n], n) for n in range(4)) for m in range(4)]
divA = sum(dlow(fs[m], m) for m in range(4))
check("発展2 ∂_νF^μν = ∂^μ(∂_νA^ν) − □A^μ なので、ゲージの条件が成り立てば □A^μ − κ²A^μ = −μ0J^μ", all(sp.expand(dF[m] - dup(divA, m) + box(fs[m])) == 0 for m in range(4)))
check("発展2 ∂_μ∂_νF^μν = 0 → κ²∂_μA^μ = μ0∂_μJ^μ = 0", sp.expand(sum(dlow(dF[m], m) for m in range(4))) == 0)
Lp = -sp.Rational(1, 4) * sum(Fl[i, j] * Fu[i, j] for i in range(4) for j in range(4)) - kp**2 / 2 * sum(Alow[i] * Aup[i] for i in range(4))
# A^1 についての変分（場のオイラー-ラグランジュ方程式）
f1 = fs[1]
EL1 = sum(sp.diff(sp.diff(Lp, sp.diff(f1, qv)), qv) for qv in co) - sp.diff(Lp, f1)
check("発展2 ラグランジアン密度からの方程式（A_x）：∂_νF^{1ν} + κ²A^1 = 0", sp.expand(sp.expand(EL1.doit()) - sp.expand(dF[1] + kp**2 * f1)) == 0)
# 磁気双極子：f=e^{−κr}/r、A=∇f×m、B=rot A=(m·∇)∇f − κ²f m（m=z、係数 μ0/4π）
rr3 = sp.sqrt(x**2 + y**2 + z**2)
ff = sp.exp(-kp * rr3) / rr3
Ad = [sp.diff(ff, y), -sp.diff(ff, x), sp.Integer(0)]
Bd3 = [-sp.diff(Ad[1], z), sp.diff(Ad[0], z), sp.diff(Ad[1], x) - sp.diff(Ad[0], y)]
ex = {x: .3, y: -.7, z: 1.1, kp: .8}
lap3 = lambda f: sum(sp.diff(f, q, 2) for q in (x, y, z))
check("発展2 双極子の A=(μ0/4π)∇f×m は ∇²A=κ²A と div A=0 を満たす", all(abs(sp.N((lap3(q) - kp**2 * q).subs(ex))) < 1e-10 for q in Ad[:2]) and zero(sp.diff(Ad[0], x) + sp.diff(Ad[1], y)))
R_ = rr3
rh = [x / R_, y / R_, z / R_]
okB = True
for i in range(3):
    mh = 1 if i == 2 else 0
    form = sp.exp(-kp * R_) / R_**3 * ((1 + kp * R_ + kp**2 * R_**2 / 3) * (3 * rh[2] * rh[i] - mh) - sp.Rational(2, 3) * kp**2 * R_**2 * mh)
    okB &= abs(sp.N((Bd3[i] - form).subs(ex))) < 1e-10
check("発展2 B=(μ0/4πr³)e^{−κr}[(1+κr+κ²r²/3)(3(m·r̂)r̂−m) − (2/3)κ²r² m]", okB)
xk = math.sqrt(1.5 * 1.5e-3)
check("発展2 R=6.4×10⁶ m、一様な部分が 1.5×10⁻³ 倍より小さい → κR<0.047、1/κ > 21R = 1.3×10⁸ m", rel(xk, .047, 0.01) and rel(1 / xk, 21, 0.01) and rel(6.4e6 / xk, 1.3e8, 0.04))
xe = brentq(lambda q: 2 / 3 * q * q / (1 + q + q * q / 3) - 1.5e-3, 1e-4, 1)
check("発展2 κR の1次の補正（分母）を入れても 3% しか変わらない", rel(xe, xk, 0.03))
check("発展2 同じ精度を 1 m の磁石で測ると 1/κ > 21 m どまり", rel(1.0 / xk, 21, 0.01))

# ═════════ 発展3：速い粒子が残すエネルギー
Vt = sp.symbols("tau", positive=True)
for b in (.1, .8, .96):
    g = gam(b)
    val = quad(lambda T: g / (g * g * b * b * T * T + 1) ** 1.5, -np.inf, np.inf)[0]  # b=1, c=1
    check(f"発展3 横向きの力積 2e²/(4πε0 bV) は γ によらない（β={b}）", close(val, 2 / b, 1e-7))
Ne, re_, mc2, wb = 3.3e29, 2.8e-15, .51, 1.1e17
C0 = 4 * pi * Ne * re_**2 * mc2  # MeV/m
check("発展3 4πN r_e² mc² = 17 MeV/m = 0.17 MeV/cm", rel(C0, 17, 0.03) and rel(C0 / 100, .17, 0.03))
check("発展3 c/(r_eω0) = 9.7×10⁵", rel(c / (re_ * wb), 9.7e5, 0.01))
# 最大のエネルギー：重い粒子の系で電子がはね返る
gV, bV = gam(.6), .6
pel = boost(-.6) @ np.diag([1, -1, 1, 1]) @ boost(.6) @ np.array([1., 0, 0, 0])
check("発展3 止まった電子が受けとる最大の運動エネルギー 2γ²β²mc²（重い粒子の系ではね返る）", close(pel[0] - 1, 2 * gV**2 * bV**2))
bmin = lambda b: re_ / (gam(b) * b * b)
check("発展3 b_min = r_e/(γβ²)：2r_e²mc²/(β²b²) = 2γ²β²mc² の解", all(rel(2 * re_**2 / (b * b * bmin(b) ** 2), 2 * gam(b) ** 2 * b * b, 1e-12) for b in (.1, .96)))


def dEdx(b):
    arg = gam(b) ** 2 * b**3 * c / (re_ * wb)
    return C0 / 100 / b**2 * math.log(arg), arg


d96, a96 = dEdx(.96)
d10, a10 = dEdx(.10)
check("発展3 β=0.96：比 1.1×10⁷、ln=16、残すエネルギー 2.9 MeV/cm", rel(a96, 1.1e7, 0.01) and rel(math.log(a96), 16.2, 0.005) and rel(d96, 2.9, 0.02))
check("発展3 β=0.10：比 9.8×10²、ln=6.9、1.1×10² MeV/cm（約40倍）", rel(a10, 9.8e2, 0.01) and rel(math.log(a10), 6.9, 0.005) and rel(d10, 1.1e2, 0.04) and rel(d10 / d96, 40, 0.05))
check("発展3 b_max=γV/ω0 = 9.3×10⁻⁹ m、b_min = 8.5×10⁻¹⁶ m（β=0.96）", rel(gam(.96) * .96 * c / wb, 9.3e-9, 0.01) and rel(bmin(.96), 8.5e-16, 0.01))
grid = np.linspace(.3, .9999, 4000)
vals = np.array([dEdx(b)[0] for b in grid])
bm = grid[vals.argmin()]
check("発展3 いちばん少ないのは βγ≈3 のあたりで、そのあとゆっくり増える", 2.0 < bm * gam(bm) < 5.0 and dEdx(.9999)[0] > vals.min())
check("発展3 10 cm では約 29 MeV", rel(10 * d96, 29, 0.02))

# ═════════ 発展4：4/3
for b in (.3, .8):
    g = gam(b)
    # 静止系の T' を角で積分（a=1、u ∝1/r⁴、全エネルギー U=1 に規格化）
    # ∫T'^{11}dV' = ∫u(1−2cos²θ)… T^{xx}=u(1−2 n_x²)
    mean = quad(lambda ct: (1 - 2 * ct * ct) / 2, -1, 1)[0]
    check(f"発展4 ∫T'^11 dV' = U/3（β={b}）", close(mean, 1 / 3))
    Px = g * g * b * (1 + mean) / g
    Ef_ = g * g * (1 + b * b * mean) / g
    check(f"発展4 場の運動量 (4/3)γUV/c²、エネルギー γU(1+β²/3)（β={b}）", close(Px, 4 / 3 * g * b) and close(Ef_, g * (1 + b * b / 3)))
    check(f"発展4 場だけでは E²−c²P² = U²(1−β²/9)（β={b}）", close(Ef_**2 - Px**2, 1 - b * b / 9))
    check(f"発展4 殻の引っぱりの分 ∫T_m'^11=−U/3 を足すと、P=γ(U+U_m)V/c²、E=γ(U+U_m)（β={b}）", close(g * b * (1 + mean + 7 - 1 / 3), g * b * 8) and close(g * (1 + 7 + b * b * (mean - 1 / 3)), g * 8))
# 直接の積分：β=0.6 の点電荷の場（殻は S では楕円体、γ²X²+s²>1 の外）
b = .6
g = gam(b)


def direct(kind):
    # S で X=X'/γ、座標 (X',s) で r'>1 を積分。E=γ(X,s)/r'³ → (X', γs)/r'³、B=βEs
    def f(r, ct):
        Xp_, sp_ = r * ct, r * math.sqrt(1 - ct * ct)
        Ex, Es1 = Xp_ / r**3, g * sp_ / r**3
        Bp1 = b * Es1
        dens = Es1 * Bp1 if kind == "P" else (Ex**2 + Es1**2 + Bp1**2) / 2
        return dens * 2 * pi * r * r / g
    return quad(lambda r: quad(lambda ct: f(r, ct), -1, 1)[0], 1, np.inf)[0]


U0 = quad(lambda r: 4 * pi * r * r / (2 * r**4), 1, np.inf)[0]
check("発展4 動く球の場を直接積分しても P=(4/3)γβU/c、E=γU(1+β²/3)", close(direct("P") / U0, 4 / 3 * g * b, 1e-7) and close(direct("E") / U0, g * (1 + b * b / 3), 1e-7))
as_ = sp.symbols("a", positive=True)
Us = qs**2 / (8 * sp.pi * e0s * as_)
pr = (qs / (4 * sp.pi * e0s * as_**2)) ** 2 * e0s / 2
ten = pr * as_ / 2
check("発展4 殻の引っぱり（単位長さあたり）q²/(64π²ε0a³)、∫ = −(2/3)·4πa²·引っぱり = −U/3", zero(ten - qs**2 / (64 * sp.pi**2 * e0s * as_**3)) and zero(-sp.Rational(2, 3) * 4 * sp.pi * as_**2 * ten + Us / 3))
check("発展4 β=0.60：場だけの E²−c²P² は U² の 0.96 倍", close(1 - .36 / 9, .96))
check("発展4 遅いとき P→(4/3)(U/c²)V = μ0q²V/(6πa)（問題集 第21巻 総合2 と同じ）", zero(sp.Rational(4, 3) * Us / cc**2 - qs**2 / (6 * sp.pi * e0s * cc**2 * as_)))

# ═════════ 発展5：磁石の端のそばを飛ぶ粒子
th, Ph = sp.symbols("theta Phi", positive=True)
Aph = Ph / (4 * sp.pi * rsy) * (1 - sp.cos(th)) / sp.sin(th)
check("発展5 A_φ=Φ(1−cosθ)/(4πr sinθ) の回転は B_r=Φ/(4πr²)、B_θ=0", zero(sp.diff(sp.sin(th) * Aph, th) / (rsy * sp.sin(th)) - Ph / (4 * sp.pi * rsy**2)) and zero(sp.diff(rsy * Aph, rsy)))
check("発展5 円の循環 2πr sinθA_φ は、θ→180° でソレノイドの磁束 Φ", sp.limit(2 * sp.pi * rsy * sp.sin(th) * Aph, th, sp.pi) == Ph)


def fly(gm, Lm, T=4000.0):
    # m=v=1, rmin=L。t=0 で最接近 r=(L,0,0)、v=(0,1,0)
    f = lambda tt, Y: np.concatenate([Y[3:], gm * np.cross(Y[3:], Y[:3]) / np.linalg.norm(Y[:3]) ** 3])
    out = []
    for sg in (1, -1):
        out.append(solve_ivp(f, (0, sg * T), [Lm, 0, 0, 0, 1, 0], rtol=1e-10, atol=1e-12, dense_output=True))
    return out


for gm, Lm in ((math.sqrt(8), 1.0), (math.sqrt(3), 1.0), (.05, 1.0)):
    S1, S2 = fly(gm, Lm)
    D = np.array([0, 0, Lm]) - gm * np.array([1., 0, 0])
    Dm = np.linalg.norm(D)
    ax3 = -D / Dm
    e1 = np.array([1., 0, 0]) - ax3[0] * ax3
    e1 /= np.linalg.norm(e1)
    e2 = np.cross(ax3, e1)
    tot = 0
    okc = True
    for S_s in (S1, S2):
        ts = np.concatenate([[0], np.sign(S_s.t[-1]) * np.geomspace(1e-3, abs(S_s.t[-1]), 6000)])
        P = S_s.sol(ts)[:3].T
        R = np.linalg.norm(P, axis=1)
        okc &= np.max(abs(P @ ax3 / R - gm / Dm)) < 1e-6 and np.max(abs(R**2 - Lm**2 - ts**2) / (1 + ts**2)) < 1e-6
        ang = np.unwrap(np.arctan2(P @ e2, P @ e1))
        tot += abs(ang[-1] - ang[0])
    check(f"発展5 g/L={gm / Lm:.3f}：r²=r_min²+v²t²、−D のまわりの円すい（cosψ=g/√(L²+g²)）の上を動く", okc)
    check(f"発展5 g/L={gm / Lm:.3f}：軸のまわりに回る角は全部で π√(1+g²/L²)", abs(tot - pi * math.sqrt(1 + (gm / Lm) ** 2)) < 5e-3)
    v1, v2 = -S2.y[3:, -1], S1.y[3:, -1]
    if gm > 2:
        defl = math.degrees(math.acos(np.dot(S2.y[3:, -1], S1.y[3:, -1])))
        check("発展5 g/L=√8：tanψ=1/√8、sinψ=1/3、ψ=19°、3π（1回転半）回り、曲がる角 180°−2ψ=141°", rel(math.degrees(math.asin(1 / 3)), 19, 0.03) and abs(defl - 141) < 1)
    if gm < .1:
        defl = math.acos(np.dot(S2.y[3:, -1], S1.y[3:, -1]))
        check("発展5 g≪L：曲がる角は 2g/L（力積の見積もりと一致）", rel(defl, 2 * gm / Lm, 0.01))
gE = e * 1.0e-4 / (4 * pi)
rmin = gE / math.sqrt(8) / (me * 1.0e7)
check("発展5 Φ=1.0×10⁻⁴ Wb、電子 1.0×10⁷ m/s：eΦ/4π=1.3×10⁻²⁴ J·s、g/L=√8 になる r_min=4.9 cm", rel(gE, 1.3e-24, 0.03) and rel(rmin, .049, 0.01))
check("発展5 g/L=√3 でちょうど1回転（2π）", close(math.sqrt(1 + 3), 2))

# ═════════ 総合1：1本の陽子ビーム
b, I_, a_ = .60, .10, 1.0e-3
g, V = gam(b), b * c
lam = I_ / V
rho0 = lam / (g * pi * a_**2)
check("総合1 (1) λ=I/V=5.6×10⁻¹⁰ C/m、ρ0=1.4×10⁻⁴ C/m³、静止系の線密度 λ/γ=4.4×10⁻¹⁰ C/m", rel(lam, 5.6e-10, 0.01) and rel(rho0, 1.4e-4, 0.02) and rel(lam / g, 4.4e-10, 0.02))
q0, r0s, ss = sp.symbols("q rho0 s", positive=True)
ph0 = -r0s * (y**2 + z**2) / (4 * e0s)
ph_l = gg * ph0
E13, B13 = fields(ph_l, [VV / cc**2 * ph_l, 0, 0])
check("総合1 (2) φ=−γρ0s²/(4ε0)、A_x=Vφ/c² から E_s=γρ0s/(2ε0)、B_φ=VE_s/c²", zero(E13[1] - gg * r0s * y / (2 * e0s)) and zero(B13[2] - VV / cc**2 * E13[1]) and zero(B13[1] + VV / cc**2 * E13[2]))
check("総合1 (2) □A^μ=−μ0J^μ：∇²φ=−γρ0/ε0、∇²A_x=−μ0γρ0V、ローレンツゲージ", zero(ph_l.diff(y, 2) + ph_l.diff(z, 2) + gg * r0s / e0s))
Es_ = 2 * ke * lam / a_
check("総合1 (3) 表面で E=1.0×10⁴ V/m、B=VE/c²=2.0×10⁻⁵ T=μ0I/(2πa)", rel(Es_, 1.0e4, 0.01) and rel(V * Es_ / c**2, 2.0e-5, 0.01) and rel(mu0 * I_ / (2 * pi * a_), 2.0e-5, 1e-9))
s2 = 2.0e-3
E1p = g * ke * e / s2**2
Eb = 2 * ke * lam / s2
check("総合1 (4) s=2.0 mm：陽子1個の最大 4.5×10⁻⁴ V/m、ビーム全体 5.0×10³ V/m、比 1.1×10⁷ = 長さ 2s/γ=3.2 mm の中の数", rel(E1p, 4.5e-4, 0.01) and rel(Eb, 5.0e3, 0.01) and rel(Eb / E1p, 1.1e7, 0.02) and rel(2 * s2 / g, 3.2e-3, 1e-9) and rel(lam / e * 2 * s2 / g, Eb / E1p, 1e-6))
wb2 = e * rho0 / (2 * eps0 * mp)
check("総合1 (5) 横の運動 s''=(qρ0/(2ε0mγ²))s、√(qρ0/2ε0m)=2.8×10⁷ /s、実験室では 1/γ の 2.2×10⁷ /s", rel(math.sqrt(wb2), 2.8e7, 0.02) and rel(math.sqrt(wb2) / g, 2.2e7, 0.02))
check("総合1 (5) γm s'' = qE(1−β²) と同じ：γρ0/γ²/γ = ρ0/γ²", close(g / g**2 / g, 1 / g**2))
t10 = math.sqrt(.2) * g / math.sqrt(wb2)
check("総合1 (5) 半径が1割ふえるまで 2.0×10⁻⁸ s、3.6 m 進む", rel(t10, 2.0e-8, 0.02) and rel(t10 * V, 3.6, 0.02))
so = solve_ivp(lambda tt, Y: [Y[1], wb2 / g**2 / Y[0]], (0, 3e-8), [1, 0], rtol=1e-10, dense_output=True).sol
tt10 = brentq(lambda T: so(T)[0] - 1.1, 1e-9, 3e-8)
check("総合1 (5) 広がるにつれて弱まる力（s''∝1/s）で追っても 2% 以内で同じ", rel(tt10, t10, 0.02))
check("総合1 (6) 止まった負の電荷の割合 f が 1−β²=1/γ² をこえるとしぼむ：β=0.60 で 0.64、β=0.99 で 0.020", close(1 - .36, .64) and rel(1 - .99**2, .020, 0.01))
psi = sp.Function("psi")(y, z)
sP = sp.symbols("dpsi2", positive=True)
Esq = gg**2 * sP
check("総合1 (7) (ε0/2)(E²−c²B²) = (ε0/2)|∇ψ|²、J^μA_μ=−ρ0ψ", zero(Esq - VV**2 / cc**2 * Esq - sP) and close(g * g * (-1 + b * b), -1))
Ptot = V * 2 * ke * lam**2 * (.25 + 3.0)
check("総合1 (8) 管の半径 b=20a=2.0 cm（ln20=3.0）：場が運ぶエネルギーの流れ Vλ²(1/4+ln(b/a))/(2πε0)=3.3 W", rel(math.log(20), 3.0, 0.002) and rel(Ptot, 3.3, 0.02))
num = quad(lambda s_: eps0 * V * (2 * ke * lam * s_ / a_**2) ** 2 * 2 * pi * s_, 0, a_)[0] + quad(lambda s_: eps0 * V * (2 * ke * lam / s_) ** 2 * 2 * pi * s_, a_, a_ * math.exp(3))[0]
check("総合1 (8) S=E×B/μ0 を直接積分して一致", rel(num, Ptot, 0.01))
Kp = (g - 1) * mp * c**2 / e * I_
check("総合1 (8) 陽子の運動エネルギーの流れ (γ−1)mc²I/e = 2.3×10⁷ W、比 1.4×10⁻⁷", rel(Kp, 2.3e7, 0.03) and rel(Ptot / Kp, 1.4e-7, 0.03))
check("総合1 (8) 長さあたりの場の運動量 3.3 W/c² = 3.6×10⁻¹⁷ kg/s", rel(Ptot / c**2, 3.6e-17, 0.02))
n0 = rho0 / e
check("総合1 粒の間隔 n0^{−1/3} ≈ 10 μm ≪ 1 mm", rel(n0 ** (-1 / 3), 1.0e-5, 0.06))

# ═════════ 読み物の数値
check("読み物1 銅線：導線の系の磁場 4.0×10⁻⁵ T、電子の系の電場 6.0×10⁻⁹ V/m（本編 第5節の例題）", rel(mu0 * 2.0 / (2 * pi * .01), 4.0e-5, 1e-6) and rel(1.5e-4 * 4.0e-5, 6.0e-9, 1e-6))
check("読み物1 電子の速さ 1.5×10⁻⁴ m/s の (u/c)² = 2.5×10⁻²⁵", rel((1.5e-4 / c) ** 2, 2.5e-25, 1e-6))
check("読み物1 導線の数：陽イオン 100→125 個/m、電子 100→80 個/m、差 45 個/m = γβ²×100", close([100 * gam(.6), 100 / gam(.6), 100 * gam(.6) - 100 / gam(.6)], [125, 80, 45]) and close(gam(.6) * .36 * 100, 45))
check("読み物1 4元電流の変換でも同じ：(cρ,J)=(0,−60) → cρ'=45", close(boost(.6) @ [0, -60, 0, 0], [45, -75, 0, 0]))
check("読み物1 図1.2：止まった電荷 (4,0) が、β=−0.60 の系では (5,3)", close((boost(-.6) @ [4, 0, 0, 0])[:2], [5, 3]))
check("読み物2 電場3、cB=5 を 0.60c で横切ると力 3−0.60×5=0", close(3 - .6 * 5, 0))
Bq, xa, ya = sp.symbols("B xa ya", positive=True)
check("読み物4 A=(0,Bx,0) を長方形で1周足すと B×面積（囲む磁束）", zero(Bq * xa * ya - 0 - Bq * xa * ya) and zero(sp.integrate(Bq * xa, (y, 0, ya)) + sp.integrate(0 * y, (y, ya, 0)) - Bq * xa * ya))
check("読み物4 円い軌道で、作用 ∮(p·dr) の磁場の項 q∮A·dr = −q×磁束（時計回り）と力の向きが合う：半径 r=mv/(qB) で S(r)=2πr mv − qBπr² が停留", zero(sp.diff(2 * sp.pi * rsy * m_ * VV - q_ * Bq * sp.pi * rsy**2, rsy).subs(rsy, m_ * VV / (q_ * Bq))))
check("読み物3 (cB,E)=(5,3) → 0.60c で走ると (4,0)、25−9=16=4²", close(tr(3, 5, .6), (0, 4)))
check("読み物3 電場4だけの場を 0.60c で走りながら測ると、電場5、cB=−3（大きさ3）", close(tr(4, 0, .6), (5, -3)))
check("読み物3 β=0.80 の動く電荷：前後 1/γ²=0.36倍、真横 γ=1.67倍", close(1 - .64, .36) and rel(gam(.8), 1.67, 0.002))
check("読み物3 遅れた位置：真横 3.0 m、β=0.60 で後ろに 2.25 m（到達テスト4）", close(gam(.6) * .6 * 3, 2.25))
check("読み物4 原点から走り出した陽子：0.50 T、1.0×10⁶ m/s で半径 2.1 cm（本編 第7節の例題）", rel(mp * 1e6 / (e * .5), .021, 0.01))
check("読み物5 2.0 T の磁場の圧力 1.6×10⁶ Pa、大気圧の約16倍（到達テスト6）", rel(4 / (2 * mu0), 1.6e6, 0.01) and rel(4 / (2 * mu0) / 1e5, 16, 0.01))
check("読み物5 太陽の光の圧力 4.7×10⁻⁶ Pa（本編 第9節の例題）", rel(1.4e3 / c, 4.7e-6, 0.01))
check("読み物の図3.4 力線の向き tanθ=γtanθ'：β=0.80、θ'=45° で 59°", rel(math.degrees(math.atan(gam(.8))), 59, 0.01))

# ═════════ 目安の合計
kihon = [15, 15, 20, 20, 15, 20, 15, 20, 20, 15, 15]
hyojun = [35, 35, 30, 30, 40, 35, 35, 35, 35]
hatten = [85, 90, 80, 75, 70]
sogo = [120]
S = [sum(q) for q in (kihon, hyojun, hatten, sogo)]
n = len(kihon + hyojun + hatten + sogo)
check(f"目安の合計 {S} 計 {sum(S)} 分、{n} 問", S == [190, 310, 400, 120] and sum(S) == 1020 and n == 26)
michi = [kihon[0], kihon[2], kihon[3], kihon[4], kihon[5], kihon[7], hyojun[3], hyojun[4], hyojun[7], sogo[0]]
check(f"時間がないときの道すじ {sum(michi)} 分", sum(michi) == 335)

print(f"---- NG {ng} 件")
sys.exit(1 if ng else 0)
