#!/usr/bin/env python3
"""問題集 第31巻「電磁気学の共変形式」基本1〜11 の検算（甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の中の式と数値を、解説の式をなぞらずに確かめる：
4×4 の行列での変換（numpy）、式（SymPy）、数値積分、小さな時間の刻みで運動を追う計算、乱数での抜き取り。
各行が OK か NG で始まる。使い方: python3 -B ja/problems/p31/checks/check_p31_kihon.py"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal
from itertools import permutations

import numpy as np
import sympy as sp
from scipy.integrate import quad

c = 3.0e8
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, tol=1e-9):
    return bool(np.allclose(np.asarray(a, float), np.asarray(b, float), atol=tol, rtol=tol))


def zero(x):
    return sp.simplify(x) == 0


def shown(exact, text):
    """解説の丸めた値 text（"1.6e-13" など）が、丸める前の値を同じ有効数字で四捨五入したものか"""
    d = Decimal(text)
    v = Decimal(repr(float(exact)))
    return v.quantize(Decimal((0, (1,), d.as_tuple().exponent)), rounding=ROUND_HALF_UP) == d


def gam(b):
    return 1 / math.sqrt(1 - b * b)


eta = np.diag([-1.0, 1, 1, 1])


def boost(b, ax=1):
    g, L = gam(b), np.eye(4)
    L[0, 0] = L[ax, ax] = g
    L[0, ax] = L[ax, 0] = -g * b
    return L


def Fup(E, B):
    """F^{μν}（E は E/c を B と同じ単位で）"""
    (a, b, d), (p, q, r) = E, B
    return np.array([[0, a, b, d], [-a, 0, r, -q], [-b, -r, 0, p], [-d, q, -p, 0]], float)


def EB(F):
    return np.array([F[0, 1], F[0, 2], F[0, 3]]), np.array([F[2, 3], F[3, 1], F[1, 2]])


def tens(L, T):
    return L @ T @ L.T


def Tmn(F):
    """μ0 T^{μν} = F^{μα}F^ν_α − η F_{κλ}F^{κλ}/4"""
    return F @ eta @ F.T - 0.25 * eta * np.sum(F * (eta @ F @ eta))


EPS = np.zeros((4, 4, 4, 4))
for p in permutations(range(4)):
    EPS[p] = (-1) ** sum(p[i] > p[j] for i in range(4) for j in range(i + 1, 4))


def dual(F):
    return 0.5 * np.einsum("mnrs,rs->mn", EPS, eta @ F @ eta)


rng = np.random.default_rng(31)

# ── 基本1　電荷だけの系、電流だけの系 ─────────────────────
J = {"ア": np.array([5.0, 4, 0, 0]), "イ": np.array([4.0, 5, 0, 0]), "ウ": np.array([4.0, 4, 0, 0])}
sq = lambda v: float(v @ eta @ v)
check("基本1(1) J_μJ^μ は −9、9、0", close([sq(v) for v in J.values()], [-9, 9, 0]))
L8 = boost(0.8)
check("基本1(1) β=0.80：ア (3,0)、イ (0,3)、ウ (4/3,4/3)", close([(L8 @ v)[:2] for v in J.values()], [[3, 0], [0, 3], [4 / 3, 4 / 3]]))
check("基本1(1) 途中：γ=5/3、5−0.80×4=1.8", close(gam(0.8), 5 / 3) and close(5 - 0.8 * 4, 1.8))
bs = np.linspace(-0.999999, 0.999999, 4001)
A = np.array([(boost(b) @ J["ア"])[:2] for b in bs])
I = np.array([(boost(b) @ J["イ"])[:2] for b in bs])
U = np.array([(boost(b) @ J["ウ"])[:2] for b in bs])
check("基本1(2) ア：cρ'>0 の枝だけ（最小は3）、J' は大きな負から大きな正まで", A[:, 0].min() >= 3 - 1e-9 and A[:, 1].min() < -500 and A[:, 1].max() > 500)
check("基本1(2) ア・イは双曲線の上（(cρ')²−J'² = ±9。|β|≤0.99 で）", all(abs(sq(boost(b) @ J["ア"]) + 9) < 1e-9 and abs(sq(boost(b) @ J["イ"]) - 9) < 1e-9 for b in np.linspace(-0.99, 0.99, 199)))
check("基本1(2) イ：J'>0 の枝だけ（最小は3）、cρ' は正にも負にもなる", I[:, 1].min() >= 3 - 1e-9 and I[:, 0].min() < -500 and I[:, 0].max() > 500)
check("基本1(2) ウ：2成分は同じで 4√((1−β)/(1+β))、0に近い値から大きな値まで、0にはならない", close(U[:, 0], U[:, 1], 1e-6) and close(U[2500, 0], 4 * math.sqrt((1 - bs[2500]) / (1 + bs[2500]))) and 0 < U[:, 0].min() < 0.01 and U[:, 0].max() > 1000)
ok = okn = True
for _ in range(500):
    n = rng.integers(1, 7)
    r, v = rng.uniform(0.05, 3, n), rng.uniform(-0.999, 0.999, n)
    ok &= abs((r * v).sum()) < r.sum()
    okn &= abs((-r * v).sum()) < abs(-r.sum())
check("基本1(3) 同じ符号の電荷だけなら |J_x| < c|ρ|（乱数500組、正も負も）", ok and okn)
check("基本1(3) 負の電荷の分は (−2,1)、速度 −0.50c", (4 - 6, 5 - 4) == (-2, 1) and 1 / -2 == -0.5)
check("基本1 確かめ β=−0.60：ア (9.25,8.75)、9.25²−8.75²=0.50×18=9", close((boost(-0.6) @ J["ア"])[:2], [9.25, 8.75]) and close([1.25 * 7.4, 1.25 * 7.0], [9.25, 8.75]) and close([9.25**2 - 8.75**2, 0.50 * 18], [9, 9]))
check("基本1 誤り1：(cρ)²+J² は S で41、β=0.80 で9", 25 + 16 == 41 and close((L8 @ J["ア"])[:2] @ (L8 @ J["ア"])[:2], 9))
check("基本1 誤り3：イの J/(cρ)=1.25、正の電荷の平均の速さ 4/6≈0.67", 5 / 4 == 1.25 and shown(4 / 6, "0.67"))
check("基本1 もう一歩：ア β=4/5 で電流0、イ β=4/5 で電荷0", close((boost(4 / 5) @ J["ア"])[1], 0) and close((boost(4 / 5) @ J["イ"])[0], 0))

# ── 基本2　走る電流の輪 ───────────────────────────────
b, I0, a_, b_ = 0.60, 2.0, 0.050, 0.050
g, V = gam(b), b * c
# 線密度と電流：断面で足した4元電流を、逆向きのブーストで S へ戻す
low = boost(-b) @ np.array([0, I0, 0, 0])
up = boost(-b) @ np.array([0, -I0, 0, 0])
side = boost(-b) @ np.array([0, 0, I0, 0])
lam = low[0] / c
check("基本2(1) 下の辺 +5.0×10⁻⁹、上の辺 −5.0×10⁻⁹ C/m、横の辺は0", close(lam, 5.0e-9, 1e-15) and close(up[0] / c, -5.0e-9, 1e-15) and side[0] == 0 and side[1] == 0)
check("基本2(1) 長さ 4.0 cm、電荷 2.0×10⁻¹⁰ C = VIa/c²、合計0", close(a_ / g, 0.040) and close(lam * a_ / g / 2.0e-10, 1) and close(V * I0 * a_ / c**2 / 2.0e-10, 1) and lam + up[0] / c == 0)
check("基本2(2) 止まった断面の電流 2.5 A、λV = 0.90 A、差 1.6 A = I/γ", close(low[1], 2.5) and close(lam * V, 0.90) and close(low[1] - lam * V, 1.6) and close(I0 / g, 1.6))
# 横の辺：J_y は同じで、断面の x の幅が 1/γ
check("基本2(2) 横の辺の電流 I/γ = 1.6 A", close(side[2] / g, 1.6))
Q2 = lam * a_ / g
pvec = Q2 * np.array([0, 0.0, 0]) + (-Q2) * np.array([0, b_, 0])
mvec = I0 * a_ * b_ * np.array([0, 0, 1.0])
check("基本2(3) p = 1.0×10⁻¹¹ C·m、−y の向き、V×m/c² と同じ", close(pvec / 1e-11, [0, -1, 0]) and close(np.cross([V, 0, 0], mvec) / c**2 / 1e-11, [0, -1, 0]))
check("基本2 誤り：λa = 2.5×10⁻¹⁰ C、p は 1.25×10⁻¹¹", close(lam * a_ / 2.5e-10, 1) and close(lam * a_ * b_ / 1.25e-11, 1))
Bp = np.array([0.3, -0.2, 0.7])
Es, Bs = EB(tens(boost(-b), Fup([0, 0, 0], Bp)))
check("基本2 もう一歩：S′ で電場0なら、S で E = −V×B（E/c = −β×B）", close(Es, -np.cross([b, 0, 0], Bs)))

# ── 基本3　走るコンデンサー ─────────────────────────────
t, x, y, z, cs, Vs, E0 = sp.symbols("t x y z c V E0", positive=True)
gs = 1 / sp.sqrt(1 - Vs**2 / cs**2)


def fields(phi, A):
    E = [-sp.diff(phi, q) - sp.diff(A[i], t) for i, q in enumerate((x, y, z))]
    B = [sp.diff(A[2], y) - sp.diff(A[1], z), sp.diff(A[0], z) - sp.diff(A[2], x), sp.diff(A[1], x) - sp.diff(A[0], y)]
    return E, B


phi = gs * E0 * z
E3, B3 = fields(phi, [Vs / cs**2 * phi, 0, 0])
check("基本3(1) E=(0,0,−γE0)、B=(0,γVE0/c²,0)", all(zero(q) for q in (E3[0], E3[1], E3[2] + gs * E0, B3[0], B3[1] - gs * Vs * E0 / cs**2, B3[2])))
F3 = tens(boost(-0.6), Fup([0, 0, -1.0e4 / c], [0, 0, 0]))
check("基本3(1) 場の変換（行列）でも同じ：1.25×10⁴ V/m、B_y=2.5×10⁻⁵ T", close(EB(F3)[0] * c / 1.25e4, [0, 0, -1]) and close(EB(F3)[1] / 2.5e-5, [0, 1, 0]))
# 面電流の磁場の向き：上の極板 +x（下側の点）、下の極板 −x（上側の点）。B ∥ K × n（n は面から点へ）
check("基本3(2) 2枚とも +y の向き", close(np.cross([1, 0, 0], [0, 0, -1]), [0, 1, 0]) and close(np.cross([-1, 0, 0], [0, 0, 1]), [0, 1, 0]))
mu0 = 4e-7 * math.pi
eps0 = 1 / (mu0 * c**2)
K3 = gam(0.6) * eps0 * 1e4 * 0.6 * c
check("基本3(2) μ0K = 2.5×10⁻⁵ T", close(mu0 * K3 / 2.5e-5, 1))
Xp = gs * (x - Vs * t)
phi = gs * E0 * Xp
Ax = Vs / cs**2 * phi
E3, B3 = fields(phi, [Ax, 0, 0])
check("基本3(3) −∂φ/∂x=−γ²E0、−∂A_x/∂t=+γ²β²E0、和 −E0、B=0", zero(-sp.diff(phi, x) + gs**2 * E0) and zero(-sp.diff(Ax, t) - gs**2 * Vs**2 / cs**2 * E0) and zero(E3[0] + E0) and all(zero(q) for q in B3))
check("基本3(3) γ²=1.5625（約1.6）、γ²β²=0.5625、1.56−0.56=1", close([gam(.6)**2, gam(.6)**2 * .36], [1.5625, .5625]) and shown(1.5625, "1.6") and shown(1.5625, "1.56") and shown(0.5625, "0.56"))
check("基本3 ローレンツゲージの条件も満たす", zero(sp.diff(phi, t) / cs**2 + sp.diff(Ax, x)))
chi = -gs**2 * Vs * E0 * (x - Vs * t) ** 2 / (2 * cs**2)
check("基本3 もう一歩：χ で A_x→0、φ→E0(x−Vt)", zero(Ax + sp.diff(chi, x)) and zero(phi - sp.diff(chi, t) - E0 * (x - Vs * t)))
bad = gs * E0 * x
Eb, _ = fields(bad, [Vs / cs**2 * bad, 0, 0])
check("基本3 誤り2：x' を x のままにすると E_x=−γE0=−1.25E0", zero(Eb[0] + gs * E0) and gam(.6) == 1.25)

# ── 基本4　16マスの表 ──────────────────────────────────
F4 = Fup([1, 2, 0], [0, 0, 3])
check("基本4(1) 表の全体", close(F4, [[0, 1, 2, 0], [-1, 0, 3, 0], [-2, -3, 0, 0], [0, 0, 0, 0]]))
gu = gam(0.8)
Ud = gu * np.array([-1, 0, 0.8, 0])
K4 = F4 @ Ud
check("基本4(2) U_ν/c=(−5/3,0,4/3,0)、K^μ/(qc)=(8/3,17/3,10/3,0)", close(Ud, [-5 / 3, 0, 4 / 3, 0]) and close(K4, [8 / 3, 17 / 3, 10 / 3, 0]))
e = 1.6e-19
Fv = K4[1:] / gu * 1e-3 * e * c
check("基本4(2) 力 (3.4,2.0,0)、1.6×10⁻¹³ N、9.6×10⁻¹⁴ N、qc=4.8×10⁻¹¹", close(K4[1:] / gu, [3.4, 2.0, 0]) and shown(Fv[0], "1.6e-13") and shown(Fv[1], "9.6e-14") and close(e * c / 4.8e-11, 1))
Ev, Bv, uv = np.array([1, 2, 0]) * 1e-3 * c, np.array([0, 0, 3e-3]), np.array([0, 0.8 * c, 0])
check("基本4(2) q(E+u×B) と同じ、仕事率 2.3×10⁻⁵ W（1.6×10⁻³ T·qc·c）", close(e * (Ev + np.cross(uv, Bv)) / 1e-13, Fv / 1e-13) and shown(Fv @ uv, "2.3e-5") and close(c * K4[0] / gu * 1e-3 * e * c / (1.6e-3 * e * c * c), 1))
check("基本4(3) −40/9+40/9=0", close([8 / 3 * -5 / 3, 10 / 3 * 4 / 3], [-40 / 9, 40 / 9]) and close(K4 @ Ud, 0))
ok = True
for _ in range(200):
    w = rng.uniform(-0.57, 0.57, 3)
    ud = np.array([-1, *w]) / math.sqrt(1 - w @ w)
    F = Fup(rng.normal(size=3), rng.normal(size=3))
    ok &= abs((F @ ud) @ ud) < 1e-12
check("基本4(3) 反対称なら、どんな場・速度でも K^μU_μ=0（乱数200組）", ok)
# (4) 止まった粒子・軸の向き±・2軸のまん中の向き だけで、16個のうち10個の条件が独立に出る
vel = [np.zeros(3)] + [s * 0.5 * np.eye(3)[i] for i in range(3) for s in (1, -1)] + [0.5 * (np.eye(3)[i] + np.eye(3)[j]) for i, j in ((0, 1), (0, 2), (1, 2))]
rows = [np.outer([-1, *w], [-1, *w]).ravel() for w in vel]
check("基本4(4) 解説の10通りの速度で条件は10個、自由に選べるのは6個", np.linalg.matrix_rank(np.array(rows)) == 10 and 16 - 10 == 6)
null = np.linalg.svd(np.array(rows))[2][10:].reshape(6, 4, 4)
check("基本4(4) 残る G はどれも反対称", all(close(G, -G.T, 1e-9) for G in null))
check("基本4 確かめ E_y=6.0×10⁵ V/m、qE·u=2.3×10⁻⁵ W", close(Ev[1], 6.0e5) and shown(1.6e-19 * 6.0e5 * 2.4e8, "2.3e-5"))
Uw = gu * np.array([1, 0, 0.8, 0])
check("基本4 誤り1：U_0 を + にすると K²/(qc)=−10/3、(3) の和はそれでも0", close((F4 @ Uw)[2], -10 / 3) and close((F4 @ Uw) @ Uw, 0))
check("基本4 誤り2：K¹ のままだと 2.7×10⁻¹³ N", shown(17 / 3 * 1e-3 * e * c, "2.7e-13"))

# ── 基本5　入れかえ ───────────────────────────────────
F5 = Fup([.3, -1.1, .7], [.4, .2, -.9])
E_, B_ = EB(F5)
check("基本5(1) 双対は E/c→B、B→−E/c、2回で −F", close(EB(dual(F5))[0], B_) and close(EB(dual(F5))[1], -E_) and close(dual(dual(F5)), -F5))
ok = True
for al in rng.uniform(-math.pi, math.pi, 50):
    Fm = math.cos(al) * F5 + math.sin(al) * dual(F5)
    Em, Bm = EB(Fm)
    ok &= close(Em, E_ * math.cos(al) + B_ * math.sin(al)) and close(Bm, -E_ * math.sin(al) + B_ * math.cos(al))
    ok &= close(Em @ Em + Bm @ Bm, E_ @ E_ + B_ @ B_) and close(np.cross(Em, Bm), np.cross(E_, B_))
check("基本5(2) F cosα+F̃ sinα が E_α・B_α、エネルギー密度と流れは α によらない（乱数50）", ok)
X = sp.symbols("ct x y z", real=True)
al, k = sp.symbols("alpha k", real=True)


def div1(E, B):
    """∂_νF^{μν}（真空の1本目）と ∂_μF̃^{μν}（2本目）の8成分。E は E/c"""
    def T(E, B):
        return sp.Matrix([[0, E[0], E[1], E[2]], [-E[0], 0, B[2], -B[1]], [-E[1], -B[2], 0, B[0]], [-E[2], B[1], -B[0], 0]])
    F, Ft = T(E, B), T(B, [-q for q in E])
    return [sum(sp.diff(F[m, n], X[n]) for n in range(4)) for m in range(4)] + [sum(sp.diff(Ft[m, n], X[m]) for m in range(4)) for n in range(4)]


w = sp.cos(k * (X[3] - X[0]))
Ew, Bw = [w, 0, 0], [0, w, 0]
Ea = [q * sp.cos(al) + r * sp.sin(al) for q, r in zip(Ew, Bw)]
Ba = [-q * sp.sin(al) + r * sp.cos(al) for q, r in zip(Ew, Bw)]
check("基本5(2) 平面電磁波を回した場も8本の式を満たす。E_α=E1(cosα,sinα,0)、cB_α=E1(−sinα,cosα,0)", all(zero(q) for q in div1(Ea, Ba)) and all(zero(p - q) for p, q in zip(Ea + Ba, [w * sp.cos(al), w * sp.sin(al), 0, -w * sp.sin(al), w * sp.cos(al), 0])))
# (3)：(θ, φ) 成分で。1つ目 E=(1,0), cB=(0,1)。α=−90° で E=(0,−1), cB=(1,0)
mix = lambda E, B, a: (np.array(E) * math.cos(a) + np.array(B) * math.sin(a), -np.array(E) * math.sin(a) + np.array(B) * math.cos(a))
m1, p1 = mix([1, 0], [0, 1], -math.pi / 2), mix([1, 0], [0, 1], math.pi / 2)
check("基本5(3) α=−90° で E=−fφ̂、cB=+fθ̂。誤り：+90° では符号が両方逆", close(m1[0], [0, -1]) and close(m1[1], [1, 0]) and close(p1[0], [0, 1]) and close(p1[1], [-1, 0]))
hits = [d for d in range(0, 360) if close(mix([1, 0], [0, 1], math.radians(d))[0], [0, -1]) and close(mix([1, 0], [0, 1], math.radians(d))[1], [1, 0])]
check("基本5(3) 0°〜359° で、あてはまるのは270°（=−90°）だけ", hits == [270])
r0 = sp.symbols("rho0", positive=True)  # ρ/(ε0 c) = r0 の一様な電荷：E/c = r0 r/3
Ec, a5 = [r0 * q / 3 for q in X[1:]], al
divBa = sum(sp.diff(-Ec[i] * sp.sin(a5), X[i + 1]) for i in range(3))
check("基本5(4) div B_α = −ρ sinα/(ε0c)", zero(divBa + r0 * sp.sin(a5)))
check("基本5 確かめ φ̂×θ̂=−r̂ から −φ̂×θ̂=+r̂（θ̂=x, φ̂=y, r̂=z で）", close(np.cross([0, -1, 0], [1, 0, 0]), [0, 0, 1]))
sw = div1(Bw, Ew)  # 符号のない入れかえ
check("基本5 誤り1：符号のない入れかえは、流れが逆で、方程式を満たさない", close(np.cross([0, 1, 0], [1, 0, 0]), [0, 0, -1]) and not all(zero(q) for q in sw))

# ── 基本6　電場と磁場の「時空図」 ─────────────────────────
def tr6(b):
    E, B = EB(tens(boost(b), Fup([0, 3, 0], [0, 0, 5])))
    assert close([E[0], E[2], B[0], B[1]], 0)
    return B[2], E[1]


check("基本6(1) B_z=1.7×10⁻⁵ T、(cB_z,E_y) は (ct,x) と同じ変換", shown(5.0e3 / c, "1.7e-5") and all(close(tr6(b), (boost(b) @ [5, 3, 0, 0])[:2]) for b in (-.9, -.3, .4, .77)))
check("基本6(2) β=0.60 (4,0)、β=−0.60 (8.5,7.5)、β=0 (5,3)、不変量16", close(tr6(.6), (4, 0)) and close(tr6(-.6), (8.5, 7.5)) and close(tr6(0), (5, 3)) and close(tr6(.31)[0] ** 2 - tr6(.31)[1] ** 2, 16))
be = sp.symbols("beta")
check("基本6(2) 34β²−30β=0 の解は 0 と 15/17、15/17≈0.88 で (5,−3)", set(sp.solve(sp.Eq((3 - 5 * be) ** 2, 9 * (1 - be**2)), be)) == {0, sp.Rational(15, 17)} and close(tr6(15 / 17), (5, -3)) and shown(15 / 17, "0.88"))
vals = np.array([tr6(b) for b in np.linspace(-.9999999, .9999999, 2001)])
check("基本6(2) cB' は4より小さくならず（磁場は消えない）、E' は負から正まで", vals[:, 0].min() >= 4 - 1e-9 and vals[:, 1].min() < -100 and vals[:, 1].max() > 100)
r6 = tr6(1 - 1e-9)
check("基本6(3) β→1 で E'/(cB')→−1、流れは −x の向き", abs(r6[1] / r6[0] + 1) < 1e-6 and np.cross([0, r6[1], 0], [0, 0, r6[0]])[0] < 0)
D = math.sqrt((1 - 15 / 17) / (1 + 15 / 17))
check("基本6 確かめ D=1/4、和 8D=2、差 2/D=8、(0.60+0.60)/1.36=15/17", close([D, 8 * D, 2 / D], [.25, 2, 8]) and close(1.2 / 1.36, 15 / 17))
ok = True
for _ in range(100):
    E, B = rng.normal(size=3), rng.normal(size=3)
    E2, B2 = EB(tens(boost(1 - 1e-10), Fup(E, B)))
    ok &= np.linalg.norm(B2 - np.cross([-1, 0, 0], E2)) / np.linalg.norm(B2) < 1e-3
check("基本6 もう一歩：ふつうの場は β→1 で −x へ進む平面電磁波の形（cB=−x̂×E）に近づく", ok)
E2, B2 = EB(tens(boost(.99), Fup([0, 1, 0], [0, 0, 1])))
check("基本6 もう一歩：横向きの成分がない場は、どの β でも変わらない", all(close(tens(boost(b), Fup([2, 0, 0], [3, 0, 0])), Fup([2, 0, 0], [3, 0, 0])) for b in (-.9, .5, .999)))
check("基本6 もう一歩：同じ向きに進む平面電磁波は弱くなる", close(E2[1], math.sqrt(.01 / 1.99)) and E2[1] < 0.1)

# ── 基本7　電気力線の半分が入る円盤 ───────────────────────
check("基本7(1) 60°〜120° の帯に半分", close((math.cos(math.pi / 3) - math.cos(2 * math.pi / 3)) / 2, .5))


def share(b, al):
    """本編の電場の式を積分した、真横から ±al の帯の流束の割合"""
    f = lambda u: (1 - b * b) / (1 - b * b + b * b * u * u) ** 1.5
    return quad(f, -math.sin(al), math.sin(al), epsabs=1e-12)[0] / 2


for b7, deg, tn in ((.8, "19", "0.346"), (.99, "4.7", "0.081")):
    al7 = math.atan(1 / (math.sqrt(3) * gam(b7)))
    check(f"基本7(2) β={b7}：tanα={tn}、α={deg}°。電場の積分でも、流束の半分", shown(math.tan(al7), tn) and shown(math.degrees(al7), deg) and close(share(b7, al7), .5, 1e-7))
check("基本7(2) γ(0.99)=7.1、0.081 rad×57.3=4.7°（紙の上の計算）、√3/5≈0.346", shown(gam(.99), "7.1") and shown(1 / (1.73 * 7.1), "0.081") and shown(1 / (1.73 * 7.1) * 57.3, "4.7") and close(3 / (5 * math.sqrt(3)), math.sqrt(3) / 5))
check("基本7 与えた数：tanα=0.346 の角は約19°、sin19°≈0.33、1 rad≈57.3°", shown(math.degrees(1), "57.3") and shown(math.degrees(math.atan(.346)), "19") and shown(math.sin(math.radians(19)), "0.33"))
al7 = math.atan(1 / (math.sqrt(3) * gam(.8)))
avg = quad(lambda u: (1 - .64) / (1 - .64 + .64 * u * u) ** 1.5, -math.sin(al7), math.sin(al7))[0] / (2 * math.sin(al7))
check("基本7(3) 帯の上の電場の平均（直接の積分）は1.5倍で、1/(2 sinα) と同じ。真横は1.67倍", shown(avg, "1.5") and close(avg, 1 / (2 * math.sin(al7)), 1e-8) and shown(1 / (2 * .33), "1.5") and shown(gam(.8), "1.67"))
check("基本7(3) 帯の面積 4πR² sinα = 2πR²(cos(90°−α)−cos(90°+α))", close(2 * math.pi * (math.cos(math.pi / 2 - .3) - math.cos(math.pi / 2 + .3)), 4 * math.pi * math.sin(.3)))
check("基本7 確かめ γ=1 で30°・1倍、1/√3≈0.58、γ≫1 で 0.87γ", close(math.degrees(math.atan(1 / math.sqrt(3))), 30) and close(1 / (2 * math.sin(math.radians(30))), 1) and shown(1 / math.sqrt(3), "0.58") and shown(math.sqrt(3) / 2, "0.87"))
check("基本7 誤り1：45°〜135° には71%", shown((math.cos(math.pi / 4) - math.cos(3 * math.pi / 4)) / 2, "0.71"))
check("基本7 誤り2：tanα=γ/√3≈0.96、44°", shown(gam(.8) / math.sqrt(3), "0.96") and shown(math.degrees(math.atan(gam(.8) / math.sqrt(3))), "44"))
check("基本7 もう一歩：2 tanα = 1.2/γ", shown(2 / math.sqrt(3), "1.2"))
check("基本7 図：cosθ'=±1/8,±3/8 の4本が帯の中、±5/8,±7/8 が外", [abs(m / 8) < .5 for m in (1, 3, 5, 7)] == [True, True, False, False])

# ── 基本8　同じ電場を2通りに ─────────────────────────────
q, m, E = sp.symbols("q m E", positive=True)
xt = sp.Function("x")(t)
v = xt.diff(t)
La, Lb = m * v**2 / 2 + q * E * xt, m * v**2 / 2 - q * E * t * v
check("基本8(1) L_b−L_a = q d(−Ext)/dt、どちらも m x''=qE", zero(Lb - La - q * sp.diff(-E * xt * t, t)) and all(zero(sp.diff(L.diff(v), t) - L.diff(xt) - m * xt.diff(t, 2) + q * E) for L in (La, Lb)))
check("基本8 (b) の電場 −∂A_x/∂t = E、ゲージ変換 χ=−Ext で (a) から (b) へ", zero(-sp.diff(-E * t, t) - E) and zero(sp.diff(-E * x * t, x) + E * t) and zero(-E * x - sp.diff(-E * x * t, t)))
sol = {xt.diff(t, 2): q * E / m}
check("基本8(2) mv²/2−qEx と mv−qEt は、どちらも一定", zero(sp.diff(m * v**2 / 2 - q * E * xt, t).subs(sol)) and zero(sp.diff(m * v - q * E * t, t).subs(sol)))
check("基本8(2) h_a = v ∂L_a/∂v − L_a、p_b = ∂L_b/∂v", zero(v * La.diff(v) - La - (m * v**2 / 2 - q * E * xt)) and zero(Lb.diff(v) - (m * v - q * E * t)))
# (3) 数値：d(γv)/dt = a を小さな刻みで追い、x(t) の式と比べる（c=1, a=1）
dt, pp, xx = 1e-4, 0.0, 0.0
for i in range(7500):
    pm = pp + dt / 2
    xx += dt * pm / math.sqrt(1 + pm * pm)
    pp += dt
check("基本8(3) 運動を追った計算：at/c=3/4 で x=(c²/a)/4、v=0.60c", close(xx, math.sqrt(1 + .75**2) - 1, 1e-7) and close(xx, .25, 1e-7) and close(pp / math.sqrt(1 + pp * pp), .6, 1e-7))
a8 = 1.6e-13 / 9.1e-31
check("基本8(4) a=1.76×10¹⁷、t=1.3×10⁻⁹ s、x=0.13 m（0.128）", shown(a8, "1.76e17") and shown(.75 * c / a8, "1.3e-9") and shown(.25 * c**2 / a8, "0.13") and shown(.25 * c**2 / a8, "0.128") and shown(.75 * 3e8 / 1.76e17, "1.3e-9") and shown(9e16 / 1.76e17 / 4, "0.13"))
check("基本8 確かめ 仕事 2.0×10⁻¹⁴ J = (γ−1)mc²（mc²=8.19×10⁻¹⁴）", shown(1.6e-13 * .128, "2.0e-14") and shown(9.1e-31 * c**2, "8.19e-14") and shown(8.19e-14 / 4, "2.0e-14"))
T = sp.symbols("T", positive=True)
xs = sp.sqrt(1 + T**2) - 1
check("基本8 確かめ 小さい T で T²/2、大きい T で T−1（c=a=1）", sp.limit(xs / T**2, T, 0) == sp.Rational(1, 2) and sp.limit(xs - T, T, sp.oo) == -1)
check("基本8 誤り2：at=1.5c で γ≈1.80、v≈0.83c", shown(math.sqrt(1 + 9 / 4), "1.80") and shown(1.5 / math.sqrt(1 + 9 / 4), "0.83") and shown(1.5 / 1.80, "0.83"))
check("基本8 もう一歩：(x+c²/a)²−(ct)²=(c²/a)²", zero((xs + 1) ** 2 - T**2 - 1))

# ── 基本9　ケーブルを伝わる信号 ──────────────────────────
l1, c1, ra, rb, m0, e0 = sp.symbols("ell1 c1 a b mu0 epsilon0", positive=True)
Q = sp.Function("Q")(x, t)
Lq = l1 * Q.diff(t) ** 2 / 2 - Q.diff(x) ** 2 / (2 * c1)
eom = sp.diff(Lq.diff(Q.diff(t)), t) + sp.diff(Lq.diff(Q.diff(x)), x) - Lq.diff(Q)
check("基本9(1) λ_t+I_x=0（I=Q_t、λ=−Q_x）", zero(sp.diff(-Q.diff(x), t) + sp.diff(Q.diff(t), x)))
f = sp.Function("f")
vv = 1 / sp.sqrt(l1 * c1)
check("基本9(2) 方程式 ℓ1Q_tt−Q_xx/c1、f(x−vt) が解（v=1/√(ℓ1c1)）", zero(eom - l1 * Q.diff(t, 2) + Q.diff(x, 2) / c1) and zero(eom.subs(Q, sp.sin(x - vv * t)).doit()))
v9 = 1 / math.sqrt(2.5e-7 * 1.0e-10)
check("基本9(2) √(25×10⁻¹⁸)=5.0×10⁻⁹ s/m、100 m で 5.0×10⁻⁷ s、速さ 2.0×10⁸ m/s", close(v9 / 2.0e8, 1) and close(100 / v9 / 5.0e-7, 1) and close(math.sqrt(2.5e-17) / 5.0e-9, 1))
check("基本9(2) 真空の同軸：ℓ1c1=μ0ε0", zero(m0 / (2 * sp.pi) * sp.log(rb / ra) * 2 * sp.pi * e0 / sp.log(rb / ra) - m0 * e0))
P9 = Q.diff(t) * Lq.diff(Q.diff(x))
en = l1 * Q.diff(t) ** 2 / 2 + Q.diff(x) ** 2 / (2 * c1)
check("基本9(3) 流れ=I·λ/c1、エネルギーの保存 ∂e/∂t+∂P/∂x = Q_t·（方程式）", zero(P9 - Q.diff(t) * (-Q.diff(x)) / c1) and zero(sp.diff(en, t) + sp.diff(P9, x) - Q.diff(t) * eom))
uu, rho, S = sp.Function("u")(x, t), sp.symbols("rho", positive=True), sp.symbols("S", positive=True)
Lu = rho * uu.diff(t) ** 2 / 2 - S * uu.diff(x) ** 2 / 2
check("基本9(3) 弦で u→Q、ρ→ℓ1、S→1/c1 と置きかえると同じ式、−Su_x→λ/c1", zero(Lu.subs({rho: l1, S: 1 / c1}).subs(uu, Q).doit() - Lq))
fx = f(x - vv * t)
Iw, lw = sp.diff(fx, t), -sp.diff(fx, x)
check("基本9 確かめ 右へ進む信号：I=vλ、磁場と電場のエネルギーが等しい", zero((Iw - vv * lw).doit()) and zero((l1 * Iw**2 / 2 - lw**2 / (2 * c1)).doit()))
check("基本9 誤り1：λ=+Q_x なら左辺は 2Q_xt。誤り2：和にすると ω²=−k²/(ℓ1c1)", zero(sp.diff(Q.diff(x), t) + sp.diff(Q.diff(t), x) - 2 * Q.diff(x, t)))
w9, k9 = sp.symbols("omega k", positive=True)
bad9 = (l1 * Q.diff(t, 2) + Q.diff(x, 2) / c1).subs(Q, sp.sin(k9 * x - w9 * t)).doit()
check("基本9 誤り2 の方程式に正弦波を入れると ω²=−k²/(ℓ1c1)", zero(bad9 + (l1 * w9**2 + k9**2 / c1) * sp.sin(k9 * x - w9 * t)))
check("基本9 もう一歩：√(ℓ1/c1)=50 Ω", close(math.sqrt(2.5e-7 / 1.0e-10), 50))

# ── 基本10　磁場にそって走る ─────────────────────────────
T10 = 2 * Tmn(Fup([0, 0, 0], [0, 0, 1]))  # u = B²/2μ0 = 1
check("基本10 与えた成分 u·diag(1,1,1,−1)", close(T10, np.diag([1, 1, 1, -1])))
check("基本10(1) z の向きに走っても T'⁰⁰=u、T'⁰³=0（どの β でも）", all(close(tens(boost(b, 3), T10), T10) for b in (-.9, .3, .6, .99)))
dust = np.diag([1.0, 0, 0, 0])
Td = tens(boost(.6, 3), dust)
check("基本10(2) 粒子の集まり：γ²w=1.5625（約1.6倍）、T'⁰³=−γ²βw", close(Td[0, 0], 1.5625) and shown(1.5625, "1.6") and close(Td[0, 3], -1.5625 * .6))
t33 = tens(boost(.6, 3), np.diag([0, 0, 0, -1.0]))
check("基本10(2) T³³=−u の項：密度に −γ²β²u、流れに +γ²βu", close(t33[0, 0], -1.5625 * .36) and close(t33[0, 3], 1.5625 * .6))
T10z = {b: tens(boost(b, 3), T10) for b in (.1, .6, .99)}
check("基本10(2) 走る系でも密度は u、引っぱりは T'³³=−u。運ばれる分 −βcu と、引っぱりが渡す分 +βcu の和が cT'⁰³=0（どの β でも）", all(close(T[0, 0], 1) and close(T[3, 3], -1) and close(-b * T[0, 0] - b * T[3, 3], T[0, 3]) for b, T in T10z.items()))
check("基本10(2) 粒子の集まりでは、運ばれる分 −βc·γ²w だけで流れの全部", close(-.6 * Td[0, 0], Td[0, 3]))
Tx = tens(boost(.6), T10)
Ex, Bx = EB(tens(boost(.6), Fup([0, 0, 0], [0, 0, 1])))
check("基本10(3) T'⁰⁰=2.125u（2.1）、T'⁰¹=−1.875u（−1.9）", close([Tx[0, 0], Tx[0, 1]], [2.125, -1.875]) and shown(2.125, "2.1") and shown(1.875, "1.9"))
check("基本10(3) 場は E'_y/c=−0.75B、B'_z=1.25B、直接計算でも同じ", close(Ex, [0, -.75, 0]) and close(Bx, [0, 0, 1.25]) and close(Ex @ Ex + Bx @ Bx, 2.125) and close(2 * np.cross(Ex, Bx)[0], -1.875))
check("基本10 確かめ 小さい β で T'⁰¹≈−2βu、T'¹¹=2.125u、トレース0", close(tens(boost(1e-5), T10)[0, 1] / 1e-5, -2, 1e-6) and close(Tx[1, 1], 2.125) and close(np.trace(eta @ Tx), 0))
check("基本10 誤り：γ を1つだけなら1.25倍", gam(.6) == 1.25)

# ── 基本11　光の塊 ───────────────────────────────────
Fw = Fup([0, 1, 0], [0, 0, 1])
Tw = Tmn(Fw)
check("基本11 平面電磁波の T⁰⁰=T⁰¹=T¹¹", close([Tw[0, 1], Tw[1, 1]], [Tw[0, 0]] * 2))
D11 = math.sqrt(.2 / 1.8)
check("基本11(1) β=0.80 で D=1/3、u'=u/9。どの β でも D²", close(D11, 1 / 3) and all(close(tens(boost(b), Tw)[0, 0] / Tw[0, 0], (1 - b) / (1 + b)) for b in (-.7, .2, .8)))
check("基本11(1) 与えた変換の式 γ²(T⁰⁰−2βT⁰¹+β²T¹¹)", close(gam(.37)**2 * (T10[0, 0] - 2 * .37 * T10[0, 1] + .37**2 * T10[1, 1]), tens(boost(.37), T10)[0, 0]))
# 塊の前後の端の世界線を変換して、S′ の同時刻の長さを出す
b = .8
L_ = .30
ev = lambda ct, xx: (boost(b) @ [ct, xx, 0, 0])[:2]
f1, r1, r2 = ev(0, 0), ev(0, -L_), ev(1, 1 - L_)
s = (f1[0] - r1[0]) / (r2[0] - r1[0])
Lp = f1[1] - (r1[1] + s * (r2[1] - r1[1]))
check("基本11(2) 端の世界線から L'=L/D=0.90 mm", close(Lp, .90) and close(Lp, gam(b) * (1 + b) * L_))
check("基本11(2) W'=D²·(1/D)·3.0=1.0 mJ、波長 1.8 μm、山の数500", close(3.0 * D11**2 / D11, 1.0) and close(.60 / D11, 1.8) and close(.30e-3 / .60e-6, 500) and close(.90e-3 / 1.8e-6, 500))
check("基本11(3) (W/c,W/c,0,0) の変換は D 倍", close(boost(.8) @ [1, 1, 0, 0], [1 / 3, 1 / 3, 0, 0]))
check("基本11 図：電場の振れ幅は D 倍", close(EB(tens(boost(.8), Fw))[0][1], 1 / 3))
check("基本11 誤り1：L/γ=0.18 mm、山は100。誤り2：3.0/9≈0.33 mJ", close(.30 / gam(.8), .18) and close(.18e-3 / 1.8e-6, 100) and shown(3 / 9, "0.33"))

sys.exit(0 if ok_all else 1)
