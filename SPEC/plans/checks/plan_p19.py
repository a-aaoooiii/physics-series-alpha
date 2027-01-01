#!/usr/bin/env python3
"""問題集 第19巻「静磁場」の目次案（/tmp/plans/p19.md）と読み物の目次案（r19.md）の検算。
ねらいに書いた答えの式と数値を、SymPy か数値（運動を追う計算、数値積分、楕円積分による磁場）で確かめる。
使い方: python3 /tmp/plans/checks/plan_p19.py   （各行が OK なら合格。1つでも NG なら終了コード1）"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq, minimize_scalar
from scipy.special import ellipe, ellipk

ok_all = True
MU0 = 1.257e-6
KM = 1.0e-7  # μ0/4π
EPS0 = 8.85e-12
E = 1.6e-19
ME = 9.1e-31
MP = 1.67e-27
pi = math.pi


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(a, b, tol=1e-6):
    return abs(float(a) - float(b)) <= tol * abs(float(b))


def zz(e):
    return sp.simplify(sp.expand(sp.simplify(e))) == 0


# ── 共通の道具 ──────────────────────────────────────────────
def loop_A(s, z, a=1.0, mu0I=1.0):
    """半径 a の円電流（中心原点、z 軸まわり）の A_φ（楕円積分）。"""
    k2 = 4 * a * s / ((a + s) ** 2 + z**2)
    k = np.sqrt(k2)
    return mu0I / (2 * pi * k) * np.sqrt(a / s) * ((2 - k2) * ellipk(k2) - 2 * ellipe(k2))


def loop_axis(z, R=1.0, mu0I=1.0):
    return mu0I * R**2 / (2 * (R**2 + z**2) ** 1.5)


def bs_segment(p, r1, r2, mu0I=1.0):
    """線分 r1→r2 の電流が点 p につくる磁場（ビオ-サバールの数値積分）。"""
    r1, r2, p = map(np.asarray, (r1, r2, p))
    d = r2 - r1

    def comp(i):
        def f(t):
            R = p - (r1 + d * t)
            return np.cross(d, R)[i] / np.linalg.norm(R) ** 3

        return quad(f, 0, 1, limit=200)[0]

    return mu0I / (4 * pi) * np.array([comp(i) for i in range(3)])


x, y, z = sp.symbols("x y z", real=True)
s, R, a, b, d, L, h, th, u, n, I, mu0, B, q, m, v, J, K0, k, ell, g = sp.symbols(
    "s R a b d L h theta u n I mu_0 B q m v J K_0 k ell g", positive=True)
Rat = sp.Rational

# ══ 基本1　塩水の中の電流 ═════════════════════════════════════
nn, vp, vm, Ef = 6.0e25, 5.0e-6, 7.5e-6, 100.0
J1 = nn * E * vp + nn * (-E) * (-vm)
check("基本1 電流密度 J = n e (v₊ + v₋) = 1.2e2 A/m²", rel(J1, 120, 1e-9))
check("基本1 正イオンの割合 v₊/(v₊+v₋) = 40%", rel(nn * E * vp / J1, 0.40, 1e-9))
check("基本1 σ = J/E = 1.2 S/m", rel(J1 / Ef, 1.2, 1e-9))
uu = -vm  # 負イオンと一緒に動く人
J1b = nn * E * (vp - uu) + nn * (-E) * (-vm - uu)
check("基本1 負イオンと一緒に動く人が見る J も同じ 1.2e2（正イオンの速さは 12.5e-6 m/s）", rel(J1b, J1, 1e-12) and rel(vp - uu, 12.5e-6, 1e-12))
q1, q2, n1, n2, w1, w2, U_ = sp.symbols("q1 q2 n1 n2 w1 w2 U", real=True)
check("基本1 一般に J' = J − ρ u（中性なら見る人によらない）", zz(n1 * q1 * (w1 - U_) + n2 * q2 * (w2 - U_) - (n1 * q1 * w1 + n2 * q2 * w2 - (n1 * q1 + n2 * q2) * U_)))

# ══ 基本2　継ぎ目にたまる電荷 ═══════════════════════════════════
s1, s2, A2, I2 = 6.0e7, 1.0e7, 1.0e-6, 1.0
E1c, E2c = I2 / A2 / s1, I2 / A2 / s2
Q2 = EPS0 * A2 * (E2c - E1c)
check("基本2 銅の中 E = 0.017 V/m、鉄の中 E = 0.10 V/m", rel(E1c, 0.0167, 0.003) and rel(E2c, 0.10, 1e-9))
check("基本2 Q = ε0 I (1/σ2 − 1/σ1) = 7.4e-19 C（断面積によらない）", rel(Q2, EPS0 * I2 * (1 / s2 - 1 / s1), 1e-12) and rel(Q2, 7.4e-19, 0.005))
check("基本2 電気素量の約4.6倍", rel(Q2 / E, 4.6, 0.005))

# ══ 基本3　軌跡から読み取る ════════════════════════════════════
v3 = E * 1.0 * 0.20 / MP
check("基本3 v = qBr/m = 1.9e7 m/s（光の速さの約6%）", rel(v3, 1.9e7, 0.01) and rel(v3 / 3.0e8, 0.064, 0.01))
check("基本3 運動エネルギーの比 (15/20)² = 0.5625、失う割合 44%", rel((0.15 / 0.20) ** 2, 0.5625, 1e-12) and rel(1 - 0.5625, 0.44, 0.01))
KE3 = 0.5 * MP * v3**2
check("基本3 3.1e-13 J = 1.9 MeV → 1.1 MeV", rel(KE3, 3.1e-13, 0.02) and rel(KE3 / 1.6e-13, 1.9, 0.02) and rel(KE3 / 1.6e-13 * 0.5625, 1.1, 0.03))
check("基本3 半周の時間 πm/(eB) = 3.3e-8 s、同じ点から出た正負の粒子の距離 4r = 0.80 m", rel(pi * MP / (E * 1.0), 3.3e-8, 0.01) and rel(4 * 0.20, 0.80, 1e-12))


def cyc(sign, v0=1.0):
    # B = +e_z（裏から表）、はじめ +y 向き。x>0 側が「右」
    f = lambda t, w: [w[2], w[3], sign * w[3], -sign * w[2]]
    return solve_ivp(f, [0, 0.5], [0, 0, 0, v0], rtol=1e-9).y[:, -1]


check("基本3 磁場が裏から表のとき、正は進む向きの右へ、負は左へ曲がる", cyc(1)[0] > 0 and cyc(-1)[0] < 0)

# ══ 基本4　電流計の目盛り ═════════════════════════════════════
kap = 1.6e-5
c1 = 100 * 1.0e-3 * 4.0e-4 * 0.20 / kap
check("基本4 放射状の磁場：θ = NISB/κ、1.0 mA で 0.50 rad、2.0 mA で 1.0 rad", rel(c1, 0.50, 1e-9) and rel(2 * c1, 1.0, 1e-9))
t4a = brentq(lambda t: 0.5 * math.cos(t) - t, 0, 1.5)
t4b = brentq(lambda t: 1.0 * math.cos(t) - t, 0, 1.5)
check("基本4 一様な磁場：θ = (NISB/κ)cosθ、1.0 mA で 0.45 rad、2.0 mA で 0.74 rad（2倍にならない）", rel(t4a, 0.45, 0.002) and rel(t4b, 0.74, 0.002))
check("基本4 一様な磁場で θ = 1.0 rad にする電流は 2.0/cos1.0 = 3.7 mA", rel(2.0 / math.cos(1.0), 3.7, 0.002))

# ══ 基本5　正多角形ではさむ ════════════════════════════════════


def poly_center(N, rho):
    """中心から頂点までの距離 rho の正 N 角形、中心の磁場（数値積分、μ0 I = 1）。"""
    tot = np.zeros(3)
    for j in range(N):
        p1 = (rho * math.cos(2 * pi * j / N), rho * math.sin(2 * pi * j / N), 0)
        p2 = (rho * math.cos(2 * pi * (j + 1) / N), rho * math.sin(2 * pi * (j + 1) / N), 0)
        tot += bs_segment((0, 0, 0), p1, p2)
    return tot[2]


for N in (3, 6):
    xN = pi / N
    check(f"基本5 N = {N}：内接 (μ0NI/2πR)tan(π/N)、外接 (μ0NI/2πR)sin(π/N)",
          rel(poly_center(N, 1.0), N / (2 * pi) * math.tan(xN), 1e-7) and rel(poly_center(N, 1 / math.cos(xN)), N / (2 * pi) * math.sin(xN), 1e-7))
check("基本5 N = 6 で円電流の 0.955 倍と 1.103 倍", rel(math.sin(pi / 6) / (pi / 6), 0.955, 0.001) and rel(math.tan(pi / 6) / (pi / 6), 1.103, 0.001))
xx = sp.symbols("xx", positive=True)
check("基本5 tan x/x ≈ 1 + x²/3、sin x/x ≈ 1 − x²/6、極限は μ0I/(2R)", zz(sp.series(sp.tan(xx) / xx, xx, 0, 3).removeO() - 1 - xx**2 / 3) and zz(sp.series(sp.sin(xx) / xx, xx, 0, 3).removeO() - 1 + xx**2 / 6))
rat5 = lambda N: math.tan(pi / N) / (pi / N) - 1
check("基本5 内接のずれが1%より小さくなるのは N ≥ 19（π²/(3N²) ≤ 0.01 → N ≥ 18.1）", rat5(18) > 0.01 > rat5(19) and rel(math.sqrt(pi**2 / 0.03), 18.1, 0.003))

# ══ 基本6　軸にそって足す ════════════════════════════════════
check("基本6 ∫B_z dz = μ0 I（半径によらない）", all(rel(quad(lambda t: loop_axis(t, RR), -np.inf, np.inf)[0], 1.0, 1e-7) for RR in (0.3, 1.0, 5.0)))


def sol_axis(z_, L_, R_=1.0):
    """長さ L、半径 R（中心原点）、μ0 n I = 1 のソレノイドの軸の上。"""
    up, dn = L_ / 2 - z_, -L_ / 2 - z_
    return 0.5 * (up / math.hypot(R_, up) - dn / math.hypot(R_, dn))


for LL in (4 / 3, 10.0):
    tot = quad(sol_axis, -np.inf, np.inf, args=(LL,))[0]
    ins = quad(sol_axis, -LL / 2, LL / 2, args=(LL,))[0]
    check(f"基本6 L/R = {LL:.3g}：全体の積分は μ0 n I L、中の割合は (√(R²+L²) − R)/L = {ins / tot:.3f}", rel(tot, LL, 1e-6) and rel(ins / tot, (math.hypot(1, LL) - 1) / LL, 1e-7))
check("基本6 L = 4R/3 でちょうど半分、L = 10R で約 90%", rel((math.hypot(1, 4 / 3) - 1) / (4 / 3), 0.5, 1e-12) and rel((math.hypot(1, 10) - 1) / 10, 0.90, 0.006))

# ══ 基本7　軸から離れると ═══════════════════════════════════
Bz0 = 1 / (R**2 + z**2) ** Rat(3, 2)
check("基本7 円電流の中心で B''/B = −3/R² → B_z ≈ B(0)(1 + 3s²/(4R²))", zz((sp.diff(Bz0, z, 2) / Bz0).subs(z, 0) + 3 / R**2))
for zz0 in (0.0, 0.5, 2.0):
    ss = 0.1
    e_ = 1e-4
    Bz_num = ((ss + e_) * loop_A(ss + e_, zz0) - (ss - e_) * loop_A(ss - e_, zz0)) / (2 * e_ * ss)
    f0 = lambda t: loop_axis(t)
    B2 = (f0(zz0 + 1e-3) - 2 * f0(zz0) + f0(zz0 - 1e-3)) / 1e-6
    check(f"基本7 z = {zz0}R、s = 0.1R：B_z ≈ B(z) − (s²/4)B''(z)（楕円積分の値と比べる）", rel(Bz_num, f0(zz0) - ss**2 / 4 * B2, 3e-4))
check("基本7 s = R/5 で 3.0% 増える", rel(3 * 0.2**2 / 4, 0.030, 1e-9))
hh = lambda t, dd: loop_axis(t - dd / 2) + loop_axis(t + dd / 2)
check("基本7 2つの円電流を距離 R だけ離すと、中点で B'' = 0（軸の外でも s² の項が消える）", abs((hh(1e-3, 1.0) - 2 * hh(0, 1.0) + hh(-1e-3, 1.0)) / 1e-6) < 1e-4)
check("基本7 軸の上の遠く（z = 2R）では B'' > 0 なので、軸から離れると弱くなる", float((sp.diff(Bz0, z, 2)).subs({R: 1, z: 2})) > 0)

# ══ 基本8　はさむだけの電流計 ══════════════════════════════════


def ring_avg(x0, r0=0.020, I_=10.0, N_=4000):
    """ずれ x0 の導線が、半径 r0 の輪の上につくる、輪にそう磁場の成分の平均。"""
    ph = np.linspace(0, 2 * pi, N_, endpoint=False)
    X, Y = r0 * np.cos(ph) - x0, r0 * np.sin(ph)
    r2 = X**2 + Y**2
    Bx, By = -2e-7 * I_ * Y / r2, 2e-7 * I_ * X / r2
    return np.mean(-Bx * np.sin(ph) + By * np.cos(ph))


check("基本8 中心の導線 10 A で 1.0e-4 T", rel(ring_avg(0.0), 1.0e-4, 1e-9))
check("基本8 1.0 cm ずらしても平均は同じ 1.0e-4 T、輪の外の導線では平均0", rel(ring_avg(0.010), 1.0e-4, 1e-9) and abs(ring_avg(0.035)) < 1e-12)
check("基本8 ずらしたとき、いちばん近い点 2.0e-4 T、いちばん遠い点 6.7e-5 T", rel(2e-7 * 10 / 0.010, 2.0e-4, 1e-9) and rel(2e-7 * 10 / 0.030, 6.7e-5, 0.006))
check("基本8 行き 10.00 A・帰り 9.97 A をはさむと 3.0e-7 T、導線を5回通すと5倍", rel(2e-7 * 0.03 / 0.020, 3.0e-7, 1e-9))

# ══ 基本9　鏡に映すと電流が逆になるとき ════════════════════════════
A1, A2_, A3, C1, C2, C3 = sp.symbols("A1 A2 A3 C1 C2 C3", real=True)
orig = sp.Matrix([A1, A2_, A3]).cross(sp.Matrix([C1, C2, C3]))
mirr = -sp.Matrix([A1, -A2_, A3]).cross(sp.Matrix([C1, -C2, C3]))
summ = (orig + mirr).applyfunc(sp.expand)
check("基本9 映して逆向きにした組の和は、鏡の面に垂直な成分が0（面に平行）", zz(summ[1]) and zz(summ[0] - 2 * orig[0]) and zz(summ[2] - 2 * orig[2]))


def wire2d(px, py, wx, wy, c=1.0):
    dx, dy = px - wx, py - wy
    r2 = dx * dx + dy * dy
    return np.array([-c * dy / r2, c * dx / r2])


Bm = wire2d(0, 0.7, -1, 0, 1) + wire2d(0, 0.7, 1, 0, -1)
check("基本9 往復2本の導線の中央の面では、磁場は面に平行", abs(Bm[0]) < 1e-12 and abs(Bm[1]) > 0.1)


def Bloop_full(p, zc=0.0, sgn=1.0, N_=2000):
    ph = np.linspace(0, 2 * pi, N_, endpoint=False)
    src = np.stack([np.cos(ph), np.sin(ph), np.full(N_, zc)], 1)
    dl = np.stack([-np.sin(ph), np.cos(ph), np.zeros(N_)], 1) * (2 * pi / N_) * sgn
    Rv = np.asarray(p) - src
    return (np.cross(dl, Rv) / np.linalg.norm(Rv, axis=1)[:, None] ** 3).sum(0) / (4 * pi)


Bp = Bloop_full((0.5, 0, 0.4))
check("基本9 円電流：軸を含む面の上で e_φ の成分は0、輪の面の上では面に垂直", abs(Bp[1]) < 1e-12 and np.linalg.norm(Bloop_full((0.5, 0, 0))[:2]) < 1e-12)
Bq = Bloop_full((0.5, 0, 0), 0.5, 1) + Bloop_full((0.5, 0, 0), -0.5, -1)
check("基本9 逆向きの2つの円電流の中央の面：軸に垂直な成分だけ、中心では0", abs(Bq[2]) < 1e-12 and abs(Bq[0]) > 1e-2 and np.linalg.norm(Bloop_full((0, 0, 0), 0.5, 1) + Bloop_full((0, 0, 0), -0.5, -1)) < 1e-12)

# ══ 基本10　面電流のベクトルポテンシャル ════════════════════════════
Kf = sp.symbols("K", positive=True)
Aup, Adn = -mu0 * Kf * z / 2, mu0 * Kf * z / 2
check("基本10 A_x = −μ0K|z|/2 の回転 B_y = ∂A_x/∂z は、上で −μ0K/2、下で +μ0K/2", zz(sp.diff(Aup, z) + mu0 * Kf / 2) and zz(sp.diff(Adn, z) - mu0 * Kf / 2))


def A2s(zv, dv=1.0):
    return -abs(zv + dv / 2) / 2 + abs(zv - dv / 2) / 2  # μ0K = 1、下の面 +K、上の面 −K


check("基本10 2枚の面：あいだで A_x = −μ0Kz、外で ∓μ0Kd/2（一定）", rel(A2s(0.3), -0.3, 1e-12) and rel(A2s(2.0), -0.5, 1e-12) and rel(A2s(-2.0), 0.5, 1e-12))
check("基本10 あいだの B_y = −μ0K、長方形（長さ ℓ、高さ d、法線 +e_y）の磁束 −μ0Kdℓ は A の循環と一致", rel((A2s(0.4) - A2s(-0.4)) / 0.8, -1.0, 1e-12) and rel(A2s(0.5) - A2s(-0.5), -1.0, 1e-12))

# ══ 基本11　2つの方位磁針 ═════════════════════════════════════


def dip(mv, r):
    r = np.asarray(r, float)
    rr = np.linalg.norm(r)
    rh = r / rr
    return (3 * np.dot(mv, rh) * rh - mv) / rr**3


def U11(t1, t2):
    m1 = np.array([math.cos(t1), math.sin(t1)])
    m2 = np.array([math.cos(t2), math.sin(t2)])
    return -np.dot(m2, dip(m1, (1, 0)))


f11 = lambda t1, t2: -(2 * math.cos(t1) * math.cos(t2) - math.sin(t1) * math.sin(t2))
check("基本11 U = −(μ0m²/4πd³)(2cosθ1cosθ2 − sinθ1sinθ2)", all(rel(U11(p, q_), f11(p, q_), 1e-9) for p, q_ in ((0.3, 1.1), (2.0, -0.7), (1.0, 2.5))))
H = pi / 2
check("基本11 →→ −2、↑↓ −1、↑↑ +1、→← +2、→↑ 0（μ0m²/4πd³ を単位）", rel(U11(0, 0), -2) and rel(U11(H, -H), -1) and rel(U11(H, H), 1) and rel(U11(0, pi), 2) and abs(U11(0, H)) < 1e-12)
grid = np.linspace(-pi, pi, 181)
Umin = min(f11(p, q_) for p in grid for q_ in grid)
check("基本11 いちばん低いのは一直線に頭と尾をそろえた並び。↑↓ は 2本を同じ角 ε ずつ直線の向きへ倒すと −(1 + sin²ε) と下がる", rel(Umin, -2, 1e-9) and rel(f11(H - 0.2, -H + 0.2), -(1 + math.sin(0.2) ** 2), 1e-9))
d11 = (KM * 2 * 0.20 / 3.0e-5) ** (1 / 3)
check("基本11 m = 0.20 A·m² の針の軸の上の磁場が 3.0e-5 T になる距離は 11 cm、2倍の 22 cm では 1/8", rel(d11, 0.11, 0.002))

# ══ 標準1　電荷の流れは引き合うのか ═════════════════════════════════
v0c = 1 / math.sqrt(MU0 * EPS0)
check("標準1 磁場の力/電場の力 = μ0 ε0 v²、1/√(μ0ε0) = 3.0e8 m/s", rel((MU0 / (2 * pi)) / (1 / (2 * pi * EPS0)), MU0 * EPS0, 1e-12) and rel(v0c, 3.0e8, 0.002))
vd = 7.4e-5
check("標準1 銅線（1.0 A、1.0 mm²、7.4e-5 m/s）では v/v0 = 2.5e-13、比は 6.1e-26", rel(vd / v0c, 2.5e-13, 0.015) and rel((vd / v0c) ** 2, 6.1e-26, 0.005))
lam = 8.5e28 * E * 1.0e-6
check("標準1 1 m あたりの動く電荷 1.4e4 C/m、2.5e-13 の割合のずれは 3.3e-9 C/m = I/v0", rel(lam, 1.4e4, 0.03) and rel(lam * vd / v0c, 3.3e-9, 0.02) and rel(1.0 / v0c, 3.3e-9, 0.012))
check("標準1 電場の力 f²λ²/(2πε0d) と磁場の力 μ0I²/(2πd) が等しいのは f = v/v0", rel(((vd / v0c) * lam) ** 2 / EPS0, MU0 * (lam * vd) ** 2, 1e-9))

# ══ 標準2　向かいの極板に届かない電子 ═══════════════════════════════
V2, d2 = 320.0, 5.0e-3
Bc = math.sqrt(2 * ME * V2 / E) / d2
check("標準2 B_c = (1/d)√(2mV/e) = 1.2e-2 T", rel(Bc, 1.2e-2, 0.01))


def ymax(prof, B_):
    """無次元（y/d、時間の単位 √(m d²/(eV))）で電子を追い、届いた高さの最大を返す。prof(y) は平均1の磁場の形。"""
    # Y'' = 1 + X' β b(Y)、X'' = −Y' β b(Y)、β = B d √(e/(mV))；B_c は β² = 2
    be = B_ * math.sqrt(2)
    f = lambda t, w: [w[2], w[3], -w[3] * be * prof(w[1]), 1 + w[2] * be * prof(w[1])]
    ev = lambda t, w: w[1] - 1
    ev.terminal = True
    ev2 = lambda t, w: w[3] if t > 1e-3 else 1.0
    ev2.terminal = True
    so = solve_ivp(f, [0, 60], [0, 0, 0, 0], rtol=1e-9, atol=1e-11, max_step=0.01, events=(ev, ev2))
    return so.y[1].max()


uni = lambda yv: 1.0
upp = lambda yv: 2.0 if yv > 0.5 else 0.0
low = lambda yv: 2.0 if yv <= 0.5 else 0.0
check("標準2 一様：0.99B_c で届き、1.01B_c で届かない。1.5B_c では y_max = d(B_c/B)² = 0.444d", ymax(uni, 0.99) > 0.9999 and ymax(uni, 1.01) < 0.99 and rel(ymax(uni, 1.5), 1 / 1.5**2, 1e-3))
check("標準2 正の極板の側の半分に2倍の磁場：境目は同じ B_c", ymax(upp, 0.98) > 0.9999 and ymax(upp, 1.02) < 0.995)
check("標準2 負の極板の側の半分に2倍の磁場：境目は B_c/√2 = 0.71B_c", ymax(low, 0.70) > 0.9999 and ymax(low, 0.72) < 0.6)
Ys = np.linspace(1e-6, 1, 2001)
check("標準2 上半分に集めたとき、途中の高さでも v_y² ≥ 0（u ≥ (2u − 1)²、1/2 ≤ u ≤ 1）", np.all(Ys[Ys >= 0.5] - (2 * Ys[Ys >= 0.5] - 1) ** 2 >= -1e-12))

# ══ 標準3　粒子の軌道を導線でまねる ══════════════════════════════
pq = MP * 1.2e7 / E
check("標準3 mv/q = 0.125 T·m、0.25 T で半径 0.50 m", rel(pq, 0.125, 0.003) and rel(pq / 0.25, 0.50, 0.003))
check("標準3 I = 2.0 A なら張力 T = I mv/q = 0.25 N（おもり 26 g）", rel(2.0 * pq, 0.25, 0.003) and rel(2.0 * pq / 9.8, 0.026, 0.02))
# 一様でない磁場 B(x) = 1 + 0.5x の中で、導線の形（T t' + I t×B = 0、電流は粒子と逆向き）と粒子の軌道を別々に追う
fw = lambda l, w: [w[2], w[3], -(-1.0) * w[3] * (1 + 0.5 * w[0]), -(-1.0) * (-w[2]) * (1 + 0.5 * w[0])]
fp = lambda t, w: [w[2], w[3], 0.7 * w[3] * (1 + 0.5 * w[0]), 0.7 * (-w[2]) * (1 + 0.5 * w[0])]
wa = solve_ivp(fw, [0, 2.0], [0, 0, 0, 1], rtol=1e-10, atol=1e-12).y[:, -1]
pa = solve_ivp(fp, [0, 2.0 / 0.7], [0, 0, 0, 0.7], rtol=1e-10, atol=1e-12).y[:, -1]
check("標準3 一様でない磁場でも、T/I = mv/q で電流が粒子と逆向きなら、導線の形と軌道が一致", np.allclose(wa[:2], pa[:2], atol=1e-7))

# ══ 標準4　一方をしぼると、もう一方が広がる ═══════════════════════════
Bq4 = sp.Matrix([g * y, g * x, 0])
check("標準4 B = g(y, x, 0) は div B = 0、rot B = 0", zz(sp.diff(Bq4[0], x) + sp.diff(Bq4[1], y)) and zz(sp.diff(Bq4[1], x) - sp.diff(Bq4[0], y)))
F4 = (q * sp.Matrix([0, 0, v])).cross(Bq4)
check("標準4 v e_z の粒子の力は qvg(−x, y, 0)", zz(F4[0] + q * v * g * x) and zz(F4[1] - q * v * g * y))
k4 = math.sqrt(2.0 / pq)
check("標準4 g = 2.0 T/m、陽子 1.2e7 m/s：k = 4.0 /m、焦点まで π/(2k) = 0.39 m、y は cosh(π/2) = 2.5 倍", rel(k4, 4.0, 0.002) and rel(pi / 2 / k4, 0.39, 0.01) and rel(math.cosh(pi / 2), 2.5, 0.004))
# 運動方程式を直接追う（v_z も変化させる）
so4 = solve_ivp(lambda t, w: [w[3], w[4], w[5], -k4**2 * w[0] * w[5], k4**2 * w[1] * w[5], k4**2 * (w[3] * w[0] - w[4] * w[1])],
                [0, pi / 2 / k4], [1e-3, 1e-3, 0, 0, 0, 1.0], rtol=1e-10, atol=1e-13).y[:, -1]
check("標準4 運動を直接追っても、x は 0 に、y は 2.5 倍になる", abs(so4[0]) < 1e-6 and rel(so4[1] / 1e-3, math.cosh(pi / 2), 1e-3))
f_, l_ = sp.symbols("f l", positive=True)
for sg in (1, -1):
    xp = -sg * x / f_
    x2 = x + xp * l_
    check(f"標準4 2つの薄いレンズ（±f、間隔 ℓ、順番 {sg:+d}）：傾きは −xℓ/f²（どちらの向きもしぼる）", zz(xp + sg * x2 / f_ + x * l_ / f_**2))
check("標準4 f = 0.50 m、ℓ = 0.10 m で f²/ℓ = 2.5 m", rel(0.50**2 / 0.10, 2.5, 1e-12))
Bx, By = sp.Function("B_x")(x, y), sp.Function("B_y")(x, y)
check("標準4 一般に ∂F_x/∂x + ∂F_y/∂y = −qv(rot B)_z", zz(sp.diff(-q * v * By, x) + sp.diff(q * v * Bx, y) + q * v * (sp.diff(By, x) - sp.diff(Bx, y))))

# ══ 標準5　電流の板は、自分をしめつける ═════════════════════════════
check("標準5 一様な J の板：B_y = −μ0Jz（|z| ≤ a）、外で ∓μ0Ja、面積あたりの力は μ0J²a²/2 = B0²/(2μ0)",
      zz(sp.integrate(J * mu0 * J * z, (z, 0, a)) - (mu0 * J * a) ** 2 / (2 * mu0)))
Jz = J * (1 - z**2 / a**2)
Byz = -mu0 * sp.integrate(Jz.subs(z, u), (u, 0, z))
Fz = sp.integrate(Jz * Byz, (z, 0, a))
Ktot = 2 * sp.integrate(Jz, (z, 0, a))
check("標準5 J が一様でない板（J(1 − z²/a²)）でも、上半分は中央へ μ0K²/8 = B0²/(2μ0)（B0 = μ0K/2）", zz(Fz + mu0 * Ktot**2 / 8) and zz(mu0 * Ktot**2 / 8 - (mu0 * Ktot / 2) ** 2 / (2 * mu0)))
p5 = 10.0**2 / (2 * MU0)
check("標準5 10 T のソレノイドの巻き線は外向きに 4.0e7 Pa（1気圧 1.0e5 Pa の約400倍）", rel(p5, 4.0e7, 0.01))
check("標準5 半径 0.30 m なら円周の向きの張力 pR = 1.2e7 N/m、4.0e8 Pa まで耐える鋼で厚さ 3.0 cm", rel(p5 * 0.30, 1.2e7, 0.01) and rel(p5 * 0.30 / 4.0e8, 0.030, 0.01))

# ══ 標準6　いちばん強く引かれる場所 ═════════════════════════════
F6 = z * R**2 / (R**2 + z**2) ** Rat(5, 2) * Rat(3, 2)
check("標準6 引く力 (3/2)μ0Im R²z/(R²+z²)^(5/2) は z = R/2 で最大", zz(sp.diff(F6, z).subs(z, R / 2)) and rel(minimize_scalar(lambda t: -1.5 * t / (1 + t * t) ** 2.5, bounds=(0, 2), method="bounded").x, 0.5, 1e-4))
check("標準6 最大値 (24√5/125) μ0Im/R² = 0.429 μ0Im/R²", zz(F6.subs(z, R / 2) - 24 * sp.sqrt(5) / (125 * R**2)) and rel(24 * math.sqrt(5) / 125, 0.429, 0.001))
an = lambda t: loop_axis(t - 0.5) - loop_axis(t + 0.5)
check("標準6 逆向きの電流の2つの輪（間隔 R）：中点で B = 0、傾きは 0.859 μ0I/R²", abs(an(0)) < 1e-14 and rel((an(1e-4) - an(-1e-4)) / 2e-4, 0.859, 0.001))
dB6 = 24 * math.sqrt(5) / 125 * MU0 * 200 / 0.10**2
check("標準6 R = 0.10 m、NI = 200 A で dB/dz の最大 1.1e-2 T/m、m = 0.20 A·m² なら 2.2e-3 N", rel(dB6, 1.1e-2, 0.02) and rel(0.20 * dB6, 2.2e-3, 0.02))

# ══ 標準7　ソレノイドの端から出ていく流線 ═══════════════════════════


def flux_half(sv, zv):
    """半分だけ無限に長いソレノイド（z ≤ 0、半径1、μ0nI = 1）の、半径 sv の円を通る磁束 2πsA_φ。"""
    fine = np.linspace(-5, 0, 20001)
    mid = 0.5 * (fine[1:] + fine[:-1])
    t1 = loop_A(sv, zv - mid).sum() * (5 / 20000)
    lg = np.geomspace(5, 1e5, 4001)
    mids = np.sqrt(lg[1:] * lg[:-1])
    t2 = (loop_A(sv, zv + mids) * np.diff(lg)).sum()
    return 2 * pi * sv * (t1 + t2)


check("標準7 端の面の磁束は、奥の磁束 πR² の半分（s = 0.5R、0.9R で B_z = μ0nI/2 のとおり）", rel(flux_half(0.5, 0.0), pi * 0.25 / 2, 2e-3) and rel(flux_half(0.9, 0.0), pi * 0.81 / 2, 2e-3))
check("標準7 端の面の s > R では B_z = 0（s = 1.5R と 3R の円の磁束がどちらも πR²/2）", rel(flux_half(1.5, 0.0), pi / 2, 2e-3) and rel(flux_half(3.0, 0.0), pi / 2, 2e-3))
check("標準7 奥で軸から 0.5R の流線は、端の面で √2 倍の 0.707R を通る", rel(flux_half(0.5, -40.0), flux_half(0.5 * math.sqrt(2), 0.0), 3e-3))
check("標準7 端から出ていくのは奥で s0 < R/√2 = 0.71R の流線だけ", rel(1 / math.sqrt(2), 0.71, 0.005))
check("標準7 軸の上の遠く：(μ0nI/2)(1 − z/√(R²+z²)) → Φ/(4πz²)（Φ = μ0nIπR²）", zz(sp.limit((1 - z / sp.sqrt(1 + z**2)) / 2 * z**2, z, sp.oo) - Rat(1, 4)) and rel(0.5 * (1 - 10 / math.sqrt(101)) * 4 * pi * 100 / pi, 1.0, 0.01))

# ══ 標準8　磁場の流線は、A の等高線 ═══════════════════════════════
Az = sp.Function("A_z")(x, y)
Bv = sp.Matrix([sp.diff(Az, y), -sp.diff(Az, x)])
check("標準8 B = ∇A_z × e_z は ∇A_z と垂直（流線は A_z の等高線）", zz(Bv[0] * sp.diff(Az, x) + Bv[1] * sp.diff(Az, y)))
kk = sp.symbols("kk", positive=True)
xc, rc = d * (kk**2 + 1) / (kk**2 - 1), 2 * d * kk / (kk**2 - 1)
tt = sp.symbols("t", real=True)
X8, Y8 = xc + rc * sp.cos(tt), rc * sp.sin(tt)
check("標準8 往復の電流：s₋/s₊ = k の等高線は、中心 d(k²+1)/(k²−1)、半径 2dk/(k²−1) の円", zz(sp.simplify((X8 + d) ** 2 + Y8**2 - kk**2 * ((X8 - d) ** 2 + Y8**2))))
check("標準8 k = 2：中心 5d/3・半径 4d/3、k = 3：5d/4・3d/4、k = 4：17d/15・8d/15", xc.subs(kk, 2) == 5 * d / 3 and rc.subs(kk, 2) == 4 * d / 3 and xc.subs(kk, 3) == 5 * d / 4 and rc.subs(kk, 3) == 3 * d / 4 and xc.subs(kk, 4) == 17 * d / 15 and rc.subs(kk, 4) == 8 * d / 15)
fl8 = lambda k1, k2: quad(lambda t: 1 / (1 + t) + 1 / (1 - t), (k1 - 1) / (k1 + 1), (k2 - 1) / (k2 + 1))[0] / (2 * pi)
check("標準8 k = 1〜2 と 2〜4 のあいだの磁束（1 m あたり）は、どちらも (μ0I/2π)ln2", rel(fl8(1, 2), math.log(2) / (2 * pi), 1e-9) and rel(fl8(2, 4), math.log(2) / (2 * pi), 1e-9))
check("標準8 同じ向きの電流：中点を通る等高線 s₊s₋ = d² は (x²+y²)² = 2d²(x²−y²)", zz(((x - d) ** 2 + y**2) * ((x + d) ** 2 + y**2) - d**4 - ((x**2 + y**2) ** 2 - 2 * d**2 * (x**2 - y**2))))
h8 = sp.log(((x - d) ** 2 + y**2) * ((x + d) ** 2 + y**2) / d**4)
check("標準8 中点の近くで ln(s₊²s₋²/d⁴) ≈ −2(x²−y²)/d² なので、2本の流線が直角に交わり、そこで B = 0", zz(sp.diff(h8, x, 2).subs({x: 0, y: 0}) + 4 / d**2) and zz(sp.diff(h8, y, 2).subs({x: 0, y: 0}) - 4 / d**2) and zz(sp.diff(h8, x).subs({x: 0, y: 0})))

# ══ 標準9　磁束の輪がつくるベクトルポテンシャル ═════════════════════════


def A_toroid_axis(z_, r1, r2, h_):
    """断面が長方形の芯の、軸の上の A_z を、巻き線の電流から直接求める（μ0NI = 1）。"""
    f = lambda t: 1 / math.hypot(r1, z_ - t) - 1 / math.hypot(r2, z_ - t)
    return quad(f, -h_ / 2, h_ / 2)[0] / (4 * pi)


Phi9 = 0.02 / (2 * pi) * math.log(1.01 / 0.99)
check("標準9 細い芯：軸の上の A_z = ΦR²/(2(R²+z²)^(3/2))（巻き線の電流から直接求めた値と比べる）", all(rel(A_toroid_axis(zz1, 0.99, 1.01, 0.02), Phi9 / (2 * (1 + zz1**2) ** 1.5), 1e-3) for zz1 in (0.0, 0.7, 2.0)))
check("標準9 軸の上で ∫A_z dz = Φ（B = 0 の道の上でも）", rel(quad(lambda t: 0.5 / (1 + t * t) ** 1.5, -np.inf, np.inf)[0], 1.0, 1e-9))
B9 = MU0 * 1000 / (2 * pi * 0.10)
check("標準9 R = 0.10 m、NI = 1000 A、断面 1.0 cm²：芯の B = 2.0e-3 T、Φ = 2.0e-7 T·m²、中心の A = Φ/(2R) = 1.0e-6 T·m", rel(B9, 2.0e-3, 0.002) and rel(B9 * 1e-4, 2.0e-7, 0.002) and rel(B9 * 1e-4 / 0.20, 1.0e-6, 0.002))

# ══ 発展1　軸対称な磁場は、電子のレンズになる ═════════════════════════
v1 = math.sqrt(2 * 1.6e-16 / ME)
check("発展1 1.0 keV の電子の速さ 1.9e7 m/s", rel(v1, 1.9e7, 0.015))
zf = pi * ME * v1 / (E * 1.0e-2)
check("発展1 B = 1.0e-2 T の長いソレノイドで、軸を通るのは入口から πmv/(eB) = 3.4 cm", rel(zf, 3.4e-2, 0.02))
c1e = -E / ME


def lens(Bf, dBf, s0, z0, z1, qm=c1e, v_=v1):
    """軸に平行に入る電子を、軸の近くの磁場 B_z = Bf(z)、B_s = −(s/2)dBf(z) の中で直接追う。"""

    def f(t, w):
        X, Y, Z, vx, vy, vz = w
        b_, db = Bf(Z), dBf(Z)
        bx, by, bz = -X / 2 * db, -Y / 2 * db, b_
        return [vx, vy, vz, qm * (vy * bz - vz * by), qm * (vz * bx - vx * bz), qm * (vx * by - vy * bx)]

    return solve_ivp(f, [0, (z1 - z0) / v_], [s0, 0, z0, 0, 0, v_], rtol=1e-9, atol=1e-13, dense_output=True)


Rs = 5.0e-4
Bf = lambda zv: 1.0e-2 / 2 * (1 + zv / math.hypot(Rs, zv))
dBf = lambda zv: 1.0e-2 / 2 * Rs**2 / math.hypot(Rs, zv) ** 3
hit = []
for s0 in (2.0e-5, 1.0e-4):
    so = lens(Bf, dBf, s0, -0.02, 0.045)
    tt_ = np.linspace(0, 0.065 / v1, 6001)
    W = so.sol(tt_)
    i = np.argmin(np.hypot(W[0], W[1]))
    hit.append((W[2][i], np.hypot(W[0], W[1])[i] / s0))
check("発展1 入口のはしの磁場も入れて直接追うと、軸からの距離によらず z ≈ 3.35 cm で軸を通る", all(rel(z_, zf, 0.02) and f_r < 0.05 for z_, f_r in hit))
so = lens(Bf, dBf, 1.0e-4, -0.02, 0.01)
w = so.y[:, -1]
Lz = ME * (w[0] * w[4] - w[1] * w[3])
check("発展1 L_z + qΦ/(2π) = 一定（中で L_z = −qBs²/2、qは電子で負）", rel(Lz, E * Bf(w[2]) * (w[0] ** 2 + w[1] ** 2) / 2, 5e-3))
check("発展1 入った直後の角速度の大きさ eB/(2m) はサイクロトロン運動の半分、円の半径は s0/2", rel((E * 1e-2 / (2 * ME) * 1.0) / (E * 1e-2 / ME), 0.5, 1e-12))
R1, B1 = 1.0e-2, 5.0e-3
finv = (E / (2 * ME * v1)) ** 2 * quad(lambda t: (B1 / (1 + t * t / R1**2) ** 1.5) ** 2, -np.inf, np.inf)[0]
check("発展1 円電流のレンズ：∫B²dz = 3πRB0²/8 で、1/f = (eB0/2mv)²·3πR/8 → R = 1.0 cm、B0 = 5.0e-3 T で f = 15 cm", rel(finv, (E * B1 / (2 * ME * v1)) ** 2 * 3 * pi * R1 / 8, 1e-6) and rel(1 / finv, 0.15, 0.04))
Bl = lambda zv: B1 / (1 + zv**2 / R1**2) ** 1.5
dBl = lambda zv: -3 * zv / R1**2 * B1 / (1 + zv**2 / R1**2) ** 2.5
res = {}
for sg in (1, -1):
    so = lens(lambda t: sg * Bl(t), lambda t: sg * dBl(t), 1.0e-4, -0.10, 0.10)
    w = so.y[:, -1]
    sr = math.hypot(w[0], w[1])
    res[sg] = -v1 * sr / ((w[0] * w[3] + w[1] * w[4]) / sr) + 0.10
check("発展1 直接追って軸を通る位置は 15 cm ほどで、磁場の向きを逆にしても同じ", rel(res[1], 1 / finv, 0.08) and rel(res[-1], res[1], 1e-6))
check("発展1 B0 = 5.0e-3 T をつくる巻き数×電流は 2RB0/μ0 = 80 A", rel(2 * R1 * B1 / MU0, 80, 0.01))
sd, Bs = sp.symbols("s_d B_s", real=True)
check("発展1 s'' = sω² + (q/m)sωB で ω = −qB/(2m) とすると s'' = −(qB/2m)² s", zz(s * (-q * B / (2 * m)) ** 2 + q / m * s * (-q * B / (2 * m)) * B + (q * B / (2 * m)) ** 2 * s))

# ══ 発展2　地面に広がる電流の磁場 ══════════════════════════════════
Ig, sg_ = 1.0e3, 1.0e-2
check("発展2 地面の抵抗 1/(2πσa)（半径 a の半球の電極）", zz(sp.integrate(1 / (2 * sp.pi * u**2), (u, a, sp.oo)) - 1 / (2 * sp.pi * a)))
dV = Ig / (2 * pi * sg_) * (1 / 10 - 1 / 10.5)
check("発展2 1.0e3 A、1.0e-2 S/m、10 m の地点で E = 1.6e2 V/m、歩幅 0.50 m で 76 V", rel(Ig / (2 * pi * sg_ * 100), 1.6e2, 0.01) and rel(dV, 76, 0.005))
# 円板を通る電流と、rot B = μ0 J の確かめ
hh_, ss_ = 0.8, 1.3
rr_ = math.hypot(hh_, ss_)
thru = quad(lambda t: hh_ / (2 * pi * (t * t + hh_**2) ** 1.5) * 2 * pi * t, 0, ss_)[0]
check("発展2 深さ h の円板（半径 s）を通る電流は I(1 − h/r)", rel(thru, 1 - hh_ / rr_, 1e-9))
zn = sp.symbols("z_n", negative=True)
r_ = sp.sqrt(s**2 + zn**2)
Bphi = -(1 / (2 * sp.pi * s)) * (1 + zn / r_)  # μ0I = 1、電流は下向き
check("発展2 地面の中の B_φ = −(μ0I/2πs)(1 − |z|/r) の回転は μ0J（J = I r̂/(2πr²)）", zz(sp.diff(s * Bphi, s) / s - zn / (2 * sp.pi * r_**3)) and zz(-sp.diff(Bphi, zn) - s / (2 * sp.pi * r_**3)))


def wire_half(sv, zv):
    """z ≥ 0 の半直線（電流は下向き）だけの B_φ の大きさ（μ0I = 1）。"""
    return quad(lambda t: sv / (sv**2 + (zv - t) ** 2) ** 1.5, 0, np.inf)[0] / (4 * pi)


def ground_part(sv, zv):
    """地面の中の電流だけの B_φ の大きさを、ビオ-サバールの体積積分で直接求める（μ0I = 1）。球座標で u の積分を先に解く。"""
    P = np.array([sv, 0.0, zv])
    ct, wt = np.polynomial.legendre.leggauss(160)
    ct = (ct - 1) / 2  # cosθ：−1〜0（地面の中）
    wt = wt / 2
    ph = np.linspace(0, 2 * pi, 240, endpoint=False) + pi / 240
    C, PH = np.meshgrid(ct, ph, indexing="ij")
    S = np.sqrt(1 - C**2)
    e_ = np.stack([S * np.cos(PH), S * np.sin(PH), C], -1)
    # J dV = I ê/(2π) du dΩ、∫0^∞ du (ê × P)/|P − uê|³ = (ê × P)(1/(P²−p²))(1 + p/|P|)、p = ê·P
    p = e_ @ P
    Pn = np.linalg.norm(P)
    ker = (1 + p / Pn) / (Pn**2 - p**2)
    cr = np.cross(e_, np.broadcast_to(P, e_.shape))[..., 1]
    return abs((cr * ker * wt[:, None]).sum() * (2 * pi / 240) / (2 * pi) / (4 * pi))


for sv, zv in ((1.0, 0.5), (1.0, -0.5), (0.6, 1.4)):
    want = (1 / (4 * pi * sv)) * (1 - abs(zv) / math.hypot(sv, zv))
    check(f"発展2 地面の電流だけの磁場 (μ0I/4πs)(1 − |z|/r)（s = {sv}, z = {zv}。体積積分で直接）", rel(ground_part(sv, zv), want, 0.01))
tot_up = 1 / (2 * pi * 1.0)
check("発展2 上（z = 0.5）で、導線の分＋地面の分 = μ0I/(2πs)、地表では導線の分がちょうど半分", rel(wire_half(1.0, 0.5) + (1 / (4 * pi)) * (1 - 0.5 / math.hypot(1, 0.5)), tot_up, 1e-7) and rel(wire_half(1.0, 0.0), tot_up / 2, 1e-8))
check("発展2 地表の s = 10 m で B = 2.0e-5 T", rel(2e-7 * Ig / 10, 2.0e-5, 1e-9))

# ══ 発展3　導線を磁場で浮かせられるか ═══════════════════════════════
Cc, X3, Y3 = sp.symbols("C X Y", positive=True)
xr, yr = sp.symbols("x_r y_r", real=True)
U1 = -Cc * sp.log(xr**2 + yr**2) / 2 + Cc / h * yr  # λg = C/h
check("発展3 1本：つり合いの高さ h = μ0I1I2/(2πλg)、上下は安定で ω² = g/h、左右は不安定", zz(sp.diff(U1, yr).subs({xr: 0, yr: h})) and zz(sp.diff(U1, yr, 2).subs({xr: 0, yr: h}) - Cc / h**2) and zz(sp.diff(U1, xr, 2).subs({xr: 0, yr: h}) + Cc / h**2))
h3 = 2e-7 * 50 * 50 / (5.0e-3 * 9.8)
check("発展3 50 A どうし、5.0 g/m で h = 1.0 cm、周期 2π√(h/g) = 0.20 s", rel(h3, 1.0e-2, 0.03) and rel(2 * pi * math.sqrt(h3 / 9.8), 0.20, 0.02))
U2 = -Cc * (sp.log((xr - a) ** 2 + yr**2) + sp.log((xr + a) ** 2 + yr**2)) / 2
Uxx = sp.simplify(sp.diff(U2, xr, 2).subs({xr: 0, yr: h}))
Uyy = sp.simplify(sp.diff(U2, yr, 2).subs({xr: 0, yr: h}))
check("発展3 2本（±a）：U_yy = −U_xx = 2C(h² − a²)/(h² + a²)²（h > a で上下だけ、h < a で左右だけ安定）", zz(Uyy - 2 * Cc * (h**2 - a**2) / (h**2 + a**2) ** 2) and zz(Uxx + Uyy))
check("発展3 支える力 2Ch/(h² + a²) の最大は h = a で C/a、同じ重さでつり合う2つの高さは h1h2 = a²", zz(sp.diff(2 * Cc * h / (h**2 + a**2), h).subs(h, a)) and zz((2 * Cc * h / (h**2 + a**2)).subs(h, a) - Cc / a) and zz((2 * Cc * h / (h**2 + a**2)) - (2 * Cc * h / (h**2 + a**2)).subs(h, a**2 / h)))
Cn, an3 = 2e-7 * 50 * 50, 0.010
fh = lambda hv: 2 * Cn * hv / (hv**2 + an3**2)
check("発展3 a = 1.0 cm、50 A どうし：支えられるのは 5.0e-2 N/m まで。4.0e-2 N/m なら高さ 2.0 cm（上下だけ安定）と 0.50 cm（左右だけ安定）", rel(Cn / an3, 5.0e-2, 1e-9) and rel(fh(0.020), 4.0e-2, 1e-9) and rel(fh(0.0050), 4.0e-2, 1e-9))
ez = sp.Matrix([0, 0, 1])
gA = sp.Matrix([sp.diff(Az, x), sp.diff(Az, y), 0])
check("発展3 1 m あたりの力 I e_z × B = I∇A_z、ln s はラプラス方程式を満たす", all(zz(c_) for c_ in (ez.cross(gA.cross(ez)) - gA)) and zz(sp.diff(sp.log(x**2 + y**2), x, 2) + sp.diff(sp.log(x**2 + y**2), y, 2)))

# ══ 発展4　回る球面の電流がつくる一様な磁場 ═════════════════════════════
rho3 = sp.sqrt(x**2 + y**2 + z**2)


def rot(Fv):
    return sp.Matrix([sp.diff(Fv[2], y) - sp.diff(Fv[1], z), sp.diff(Fv[0], z) - sp.diff(Fv[2], x), sp.diff(Fv[1], x) - sp.diff(Fv[0], y)])


Ain = mu0 * K0 / 3 * sp.Matrix([-y, x, 0])
Aout = Ain * R**3 / rho3**3
check("発展4 中の A = (μ0K0/3) e_z × r の回転は (2/3)μ0K0 e_z", all(zz(c_) for c_ in rot(Ain) - sp.Matrix([0, 0, 2 * mu0 * K0 / 3])))
mm = 4 * sp.pi * R**3 * K0 / 3
rvec = sp.Matrix([x, y, z])
Bd = mu0 / (4 * sp.pi) * (3 * mm * z * rvec / rho3**5 - sp.Matrix([0, 0, mm]) / rho3**3)
check("発展4 外の場は m = (4π/3)R³K0 の磁気双極子の場と、表面のすぐ外からちょうど一致", all(zz(sp.simplify(c_)) for c_ in rot(Aout) - Bd))
check("発展4 K0 = σωR、Q = 4πR²σ とすると m = QωR²/3", zz((mm.subs(K0, u * v * R) - 4 * sp.pi * R**2 * u * v * R**2 / 3)))
check("発展4 中心の磁場を輪に分けて足すと (μ0K0/2)∫sin³θdθ = (2/3)μ0K0", zz(sp.integrate(sp.sin(tt) ** 3, (tt, 0, sp.pi)) / 2 - Rat(2, 3)))
num4 = quad(lambda t: math.sin(t) * loop_A(0.5, 0.3 - math.cos(t), math.sin(t)), 0, pi, limit=200)[0]
check("発展4 中の点（s = 0.5R、z = 0.3R）の A_φ を、輪の重ね合わせで直接求めても μ0K0 s/3", rel(num4, 0.5 / 3, 1e-6))
num4b = quad(lambda t: math.sin(t) * loop_A(1.2, 0.9 - math.cos(t), math.sin(t)), 0, pi, limit=200)[0]
check("発展4 外の点（s = 1.2R、z = 0.9R）でも μ0K0R³s/(3r³)", rel(num4b, 1.2 / 3 / (1.2**2 + 0.9**2) ** 1.5, 1e-6))
check("発展4 表面での跳び：外−中の θ 成分 (1/3 + 2/3)μ0K0 sinθ = μ0K、r 成分は (2/3)μ0K0cosθ でつながる", zz(Rat(1, 3) + Rat(2, 3) - 1) and zz(2 * Rat(4, 3) / 4 - Rat(2, 3)))
E0s, r0s = sp.symbols("E_0 r", positive=True)
check("発展4 対応：面電荷 σ0cosθ（σ0 = 3ε0E0）の球面のポテンシャルは、中 E0 r cosθ = σ0 r cosθ/(3ε0)、外 E0R³cosθ/r² = σ0R³cosθ/(3ε0r²)", zz((3 * E0s) * r0s / 3 - E0s * r0s) and zz((3 * E0s) * R**3 / (3 * r0s**2) - E0s * R**3 / r0s**2))
sig4 = EPS0 * 3.0e6
K4n = sig4 * 2 * pi * 100 * 0.10
check("発展4 半径 10 cm、表面の電場 3e6 V/m、毎秒100回転：σ = 2.7e-5 C/m²、K0 = 1.7e-3 A/m、中の磁場 1.4e-9 T", rel(sig4, 2.7e-5, 0.02) and rel(K4n, 1.7e-3, 0.02) and rel(2 / 3 * MU0 * K4n, 1.4e-9, 0.02))

# ══ 発展5　磁石の両端は、なぜ「極」に見えるのか ═════════════════════════
zp = sp.symbols("z_p", real=True)
ell_ = sp.sqrt(x**2 + y**2 + (z - zp) ** 2)
sep = sp.Matrix([x, y, z - zp])
dipd = 3 * (z - zp) * sep / ell_**5 - sp.Matrix([0, 0, 1]) / ell_**3
check("発展5 双極子の場は、逆2乗の場を z' で微分したもの：3(e_z·u)u/u⁵ − e_z/u³ = ∂/∂z'(u/u³)", all(zz(sp.simplify(c_)) for c_ in dipd - (sep / ell_**3).diff(zp)))
p0 = np.array([0.4, 0.0, 0.9])
num5 = np.array([quad(lambda t: (3 * (p0[2] - t) * (p0 - np.array([0, 0, t]))[i] / np.linalg.norm(p0 - np.array([0, 0, t])) ** 5 - (1.0 if i == 2 else 0.0) / np.linalg.norm(p0 - np.array([0, 0, t])) ** 3), -0.5, 0.5)[0] for i in range(3)])
up_, um_ = p0 - np.array([0, 0, 0.5]), p0 + np.array([0, 0, 0.5])
check("発展5 足し合わせると B = (μ0κ/4π)(u₊/u₊³ − u₋/u₋³)（両端の逆2乗の場）", np.allclose(num5, up_ / np.linalg.norm(up_) ** 3 - um_ / np.linalg.norm(um_) ** 3, atol=1e-9))
dd, LL5 = sp.symbols("dd LL", positive=True)
Bax = lambda zv: 1 / zv**2 - 1 / (zv + LL5) ** 2
F5 = Bax(dd + LL5) - Bax(dd)
G5 = 1 / dd**2 - 2 / (dd + LL5) ** 2 + 1 / (dd + 2 * LL5) ** 2
check("発展5 同じ向きの2本（すき間 d）は (μ0κ²/4π)(1/d² − 2/(d+L)² + 1/(d+2L)²) で引き合う", zz(sp.simplify(F5 + G5)))
check("発展5 d ≫ L では 6L²/d⁴、つまり 3μ0m²/(2πd⁴)（m = κL。双極子どうしの力）", sp.limit(G5 * dd**4 / LL5**2, dd, sp.oo) == 6 and zz(Rat(6, 4) - Rat(3, 2)))
# 半径 b の輪を並べた2本のソレノイドの力を、直接足す（B_s をベクトルポテンシャルの微分から）
b5, L5, d5 = 0.02, 1.0, 0.25
N5 = 160
z1s = -L5 + (np.arange(N5) + 0.5) * L5 / N5
z2s = d5 + (np.arange(N5) + 0.5) * L5 / N5
Z1, Z2 = np.meshgrid(z1s, z2s)
eps = 1e-4
Bs5 = -(loop_A(b5, Z2 - Z1 + eps, b5) - loop_A(b5, Z2 - Z1 - eps, b5)) / (2 * eps)
Fnum = (-2 * pi * b5 * Bs5).sum() * (L5 / N5) ** 2 / (pi * b5**2) ** 2 * 4 * pi
G5n = 1 / d5**2 - 2 / (d5 + L5) ** 2 + 1 / (d5 + 2 * L5) ** 2
check("発展5 太さのある2本（半径 0.02、長さ 1、すき間 0.25）の力を輪どうしで足した値と 3% 以内で一致し、引力", rel(-Fnum, G5n, 0.03))
check("発展5 κ = 1.0e2 A·m（nI = 1.0e6 A/m、断面 1.0 cm²）、d = 5.0 cm で 0.40 N", rel(1.0e6 * 1.0e-4, 1.0e2, 1e-9) and rel(KM * 1.0e4 / 0.05**2, 0.40, 1e-9))
check("発展5 端を囲む面：外へ出る μ0κ と、中を通って入る μ0nI·S = μ0κ が打ち消す", rel(MU0 * 1.0e6 * 1.0e-4, MU0 * 1.0e2, 1e-12))

# ══ 総合1　電磁石を1つ設計する ════════════════════════════════════
R0, L0, N0, I0, S0 = 0.050, 0.24, 1200, 2.0, 1.0e-6
n0 = N0 / L0
len0 = N0 * 2 * pi * R0
Re = len0 / (6.0e7 * S0)
check("総合1 導線の長さ 377 m、抵抗 6.3 Ω、電池 13 V、発熱 25 W", rel(len0, 377, 0.001) and rel(Re, 6.3, 0.005) and rel(Re * I0, 13, 0.04) and rel(Re * I0**2, 25, 0.01))
vdr = I0 / (8.5e28 * E * S0)
check("総合1 電流密度 2.0e6 A/m²、電子の速さ 1.5e-4 m/s、端から端まで約30日", rel(vdr, 1.5e-4, 0.03) and rel(len0 / vdr / 86400, 30, 0.02))
B00 = MU0 * n0 * I0
num0 = sum(MU0 * I0 * R0**2 / (2 * (R0**2 + zz2**2) ** 1.5) for zz2 in (-L0 / 2 + (j + 0.5) * L0 / N0 for j in range(N0)))
check("総合1 μ0nI = 1.26e-2 T、中心は 12/13 倍の 1.16e-2 T（1200個の輪を足した値と比べる）", rel(B00, 1.26e-2, 0.003) and rel(num0, B00 * 12 / 13, 1e-4) and rel(num0, 1.16e-2, 0.002))
Bend = B00 / 2 * L0 / math.hypot(R0, L0)
check("総合1 端の中心は 0.49 倍の 6.2e-3 T、中心から 24 cm では 0.034 倍", rel(Bend / B00, 0.49, 0.002) and rel(Bend, 6.2e-3, 0.01) and rel(0.5 * (0.36 / math.hypot(0.05, 0.36) - 12 / 13), 0.034, 0.012))
dBend = B00 / 2 * (1 / R0 - R0**2 / math.hypot(R0, L0) ** 3)
check("総合1 端での dB_z/dz の大きさ 0.12 T/m、軸から 1.0 cm で B_s = 6.2e-4 T（B_z の 0.10 倍）", rel(dBend, 0.125, 0.005) and rel(0.005 * dBend, 6.2e-4, 0.006) and rel(0.005 * dBend / Bend, 0.10, 0.015))
Bc0 = B00 * 12 / 13
check("総合1 巻き線を外へ押す力は 1 m² あたり B²/(2μ0) = 54 N、1.2 T にすると電流 2.1e2 A・発熱 2.7e5 W・力 5.7e5 N/m²", rel(Bc0**2 / (2 * MU0), 54, 0.01) and rel(I0 * 1.2 / Bc0, 2.1e2, 0.02) and rel(Re * (I0 * 1.2 / Bc0) ** 2, 2.7e5, 0.02) and rel(1.2**2 / (2 * MU0), 5.7e5, 0.01))
check("総合1 中央の断面の磁束 BπR² = 9.1e-5 T·m²、巻き線のところの A_φ = BR/2 = 2.9e-4 T·m", rel(Bc0 * pi * R0**2, 9.1e-5, 0.002) and rel(Bc0 * R0 / 2, 2.9e-4, 0.002))
m0 = N0 * I0 * pi * R0**2
Bex = B00 / 2 * (1.12 / math.hypot(R0, 1.12) - 0.88 / math.hypot(R0, 0.88))
check("総合1 磁気モーメント 19 A·m²、中心から 1.0 m で双極子の式 3.8e-6 T（正しい値 3.9e-6 T より 3% 小さい）", rel(m0, 19, 0.01) and rel(2 * KM * m0, 3.8e-6, 0.01) and rel(Bex, 3.9e-6, 0.01) and rel(1 - 2 * KM * m0 / Bex, 0.03, 0.2))
check("総合1 m = 0.20 A·m² の小さな磁石を端で引く力 2.5e-2 N", rel(0.20 * dBend, 2.5e-2, 0.005))
check("総合1 遠くから中心まで引きこまれるエネルギー mB = 2.3e-3 J、質量 10 g なら 0.68 m/s", rel(0.20 * Bc0, 2.3e-3, 0.01) and rel(math.sqrt(2 * 0.20 * Bc0 / 0.010), 0.68, 0.005))
check("総合1 1.0 keV の電子は軸の上に 2πmv/(eB) = 5.8 cm ごとに集まる", rel(2 * pi * ME * v1 / (E * Bc0), 5.8e-2, 0.005))

# ══ 総合2　地球の磁場を、1つの円電流とみる ═══════════════════════════════
RE, mE, aE = 6.4e6, 8.0e22, 3.2e6
IE = mE / (pi * aE**2)
check("総合2 半径 3.2e6 m の円電流なら I = 2.5e9 A、断面の半径 1.0e6 m なら J = 7.9e-4 A/m²", rel(IE, 2.5e9, 0.01) and rel(IE / (pi * 1e12), 7.9e-4, 0.005))
check("総合2 極の地表：円電流の正しい値は双極子の式の (5/4)^(−3/2) = 0.72 倍（4.4e-5 T と 6.1e-5 T）", rel(1.25**-1.5, 0.72, 0.007) and rel(2 * KM * mE / RE**3, 6.1e-5, 0.002) and rel(MU0 * IE * aE**2 / (2 * (RE**2 + aE**2) ** 1.5), 4.4e-5, 0.01))
check("総合2 ずれが5%より小さくなるのは半径の約5.5倍より遠く（1次の近似 (3/2)(a/r)² = 0.05）", rel(math.sqrt(30), 5.5, 0.005) and rel((1 + 1 / 30) ** -1.5, 0.95, 0.003))
lamL = math.radians(45)
mhat = np.array([0, 0, -1.0])
rh = np.array([math.cos(lamL), 0, math.sin(lamL)])
north = np.array([-math.sin(lamL), 0, math.cos(lamL)])
Be = KM * mE / RE**3 * (3 * np.dot(mhat, rh) * rh - mhat)
check("総合2 緯度45°：下向き成分/北向き成分 = 2tanλ = 2（63°）、大きさ 3.1e-5√(1+3sin²λ) = 4.8e-5 T", rel(-np.dot(Be, rh) / np.dot(Be, north), 2.0, 1e-9) and rel(math.degrees(math.atan(2)), 63, 0.01) and rel(np.linalg.norm(Be), 4.8e-5, 0.01))
fl = quad(lambda t: KM * 2 * mE * math.cos(t) / RE**3 * 2 * pi * RE**2 * math.sin(t), 0, 0.6)[0]
check("総合2 極を囲む円を通る磁束は (μ0m/2)sin²θ/r（A の循環と面積分が一致）", rel(fl, 2 * pi * KM * mE * math.sin(0.6) ** 2 / RE, 1e-9))
check("総合2 流線 r = C sin²θ：緯度60°を出た流線は赤道の上空 4R_E = 2.6e7 m", rel(1 / math.cos(math.radians(60)) ** 2, 4, 1e-12) and rel(4 * RE, 2.6e7, 0.02))
fs = solve_ivp(lambda t, w: [w[0] * 2 * math.cos(t) / math.sin(t)], [math.radians(30), pi / 2], [1.0], rtol=1e-10).y[0, -1]
check("総合2 流線を磁場の向きにそって直接たどっても4倍になる", rel(fs, 4.0, 1e-7))
Beq = KM * mE / RE**3 / 64
vpk = math.sqrt(2 * 1.6e-15 / MP)
check("総合2 そこの磁場 4.8e-7 T、10 keV の陽子は速さ 1.4e6 m/s、半径 3.0e4 m（4R_E の約 1/850）、1周 0.14 s", rel(Beq, 4.8e-7, 0.01) and rel(vpk, 1.4e6, 0.012) and rel(MP * vpk / (E * Beq), 3.0e4, 0.015) and rel(4 * RE / (MP * vpk / (E * Beq)), 850, 0.01) and rel(2 * pi * MP / (E * Beq), 0.14, 0.02))
check("総合2 緯度60°の地表の磁場 5.5e-5 T は、赤道上空の約115倍", rel(KM * mE / RE**3 * math.sqrt(1 + 3 * 0.75), 5.5e-5, 0.005) and rel(64 * math.sqrt(3.25), 115, 0.005))
check("総合2 半径 4R_E の輪の電流が地球の中心に 1.0e-7 T をつくるには 4.1e6 A（地表の赤道の磁場の 0.3%）", rel(1.0e-7 * 2 * 4 * RE / MU0, 4.1e6, 0.01) and rel(1.0e-7 / (KM * mE / RE**3), 0.003, 0.1))

check("問題文で与える値：cos0.45 = 0.90、cos0.74 = 0.74、1.25^(3/2) = 1.40、√2.5 = 1.58、√13 = 3.61", rel(math.cos(0.45), 0.90, 0.001) and rel(math.cos(0.74), 0.74, 0.003) and rel(1.25**1.5, 1.40, 0.002) and rel(math.sqrt(2.5), 1.58, 0.001) and rel(math.sqrt(13), 3.61, 0.002))
check("総合1 グラフの点：中心 0.923、±12 cm で 0.49、±24 cm で 0.034（μ0nI を単位）", rel(12 / 13, 0.923, 1e-3) and rel(sol_axis(0.12, 0.24, 0.05), 0.49, 0.002) and rel(sol_axis(0.24, 0.24, 0.05), 0.034, 0.012))
check("与える平方根：√36.4 = 6.03、√5 = 2.24、√3.52 = 1.88、√601 = 24.5、√1321 = 36.3", rel(math.sqrt(36.4), 6.03, 0.001) and rel(math.sqrt(5), 2.24, 0.002) and rel(math.sqrt(3.52), 1.88, 0.003) and rel(math.sqrt(601), 24.5, 0.001) and rel(math.sqrt(1321), 36.3, 0.002) and rel(2 * ME * 320 / E, 36.4e-10, 0.001) and rel(2 * 1.6e-16 / ME, 3.52e14, 0.002))
check("総合1 (7) は z/√(R²+z²) ≈ 1 − R²/2z² でも 3.9e-6 T", rel(B00 / 2 * R0**2 / 2 * (1 / 0.88**2 - 1 / 1.12**2), 3.9e-6, 0.01))
check("基本1 0.1 mol/L の食塩水のイオンは 1 m³ あたり 6.0e25 個", rel(0.1 * 1000 * 6.02e23, 6.0e25, 0.005))

# ══ 読み物（r19.md）の数値 ═══════════════════════════════════════
print("── 読み物")
check("読み物 第1章 1 mm²・1 A の銅線の電子は1秒に 0.07 mm、1 m に約3時間45分", rel(1.0e6 / (8.5e28 * E), 7.4e-5, 0.01) and rel(1 / 7.4e-5 / 3600, 3.75, 0.002))
check("読み物 第2章 地磁気 5.0e-5 T の中の電子（1.0e6 m/s）の円は半径 11 cm、速さ2倍で 23 cm、1周はどちらも 7.1e-7 s", rel(ME * 1e6 / (E * 5e-5), 0.11, 0.04) and rel(ME * 2e6 / (E * 5e-5), 0.23, 0.02) and rel(2 * pi * ME / (E * 5e-5), 7.1e-7, 0.01))
check("読み物 第3章 1.0 A の導線から 1.0 cm で 2.0e-5 T、50 cm に 1000 回巻いた 2.0 A のソレノイドで 5.0e-3 T", rel(2e-7 / 0.01, 2.0e-5, 1e-9) and rel(MU0 * 2000 * 2, 5.0e-3, 0.01))
check("読み物 第4章 直線電流の循環 (μ0I/2πs)·2πs = μ0I は半径によらない", zz(mu0 * I / (2 * sp.pi * s) * 2 * sp.pi * s - mu0 * I))
check("読み物 第5章 ソレノイドの外の A_φ = μ0nIR²/(2s)：循環は s によらず μ0nIπR²、回転は0", zz(2 * sp.pi * s * mu0 * n * I * R**2 / (2 * s) - mu0 * n * I * sp.pi * R**2) and zz(sp.diff(s * mu0 * n * I * R**2 / (2 * s), s)))
check("読み物 第6章 双極子の磁場は軸の上で真横の2倍、逆向き。流線 r = C sin²θ", rel(dip(np.array([0, 1.0]), (0, 1))[1], 2, 1e-12) and rel(dip(np.array([0, 1.0]), (1, 0))[1], -1, 1e-12))
check("読み物 第6章 円電流の軸の上で、双極子の式との比は (1 + R²/z²)^(−3/2)：z = 5R で 0.94、z = 10R で 0.985", rel((1 + 1 / 25) ** -1.5, 0.94, 0.005) and rel((1 + 1 / 100) ** -1.5, 0.985, 0.001))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
