#!/usr/bin/env python3
"""問題集 第19巻「静磁場」基本1〜11 の検算（係 甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と数値
（運動を追う計算、ビオ-サバールの法則の数値積分、楕円積分による円電流の磁場、乱数での抜き取り）で確かめる。
書式は問題集 第1巻と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p19/checks/check_p19_kihon.py"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq
from scipy.special import ellipe, ellipk

ok_all = True
pi = math.pi
KM = 1.0e-7  # μ0/4π（N/A²）
E = 1.6e-19
MP = 1.67e-27
EPS0 = 8.85e-12


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(a, b, tol=1e-9):
    return abs(float(a) - float(b)) <= tol * max(abs(float(b)), 1e-300)


def zz(e):
    return sp.simplify(sp.expand(sp.simplify(e))) == 0


def shown(exact, text):
    """解説に書いた丸めた値 text（"7.4e-19" のような文字列）が、丸める前の値 exact を同じけた数で丸めたものか"""
    man, _, ex = text.partition("e")
    v = Decimal(repr(float(exact))).scaleb(-int(ex or 0))
    return v.quantize(Decimal(man), rounding=ROUND_HALF_UP) == Decimal(man)


# ── 共通の道具 ──────────────────────────────────────────────
def loop_axis(z, R=1.0, mu0I=1.0):
    return mu0I * R**2 / (2 * (R**2 + z**2) ** 1.5)


def loop_B(s, z, a=1.0, mu0I=1.0):
    """半径 a の円電流（中心原点、+z から見て反時計回り）の (B_s, B_z)。楕円積分。"""
    if s == 0:
        return 0.0, loop_axis(z, a, mu0I)
    al2 = a * a + s * s + z * z - 2 * a * s
    be2 = a * a + s * s + z * z + 2 * a * s
    k2 = 1 - al2 / be2
    K, Ee = ellipk(k2), ellipe(k2)
    C = mu0I / pi
    Bs = C * z / (2 * al2 * math.sqrt(be2) * s) * ((a * a + s * s + z * z) * Ee - al2 * K)
    Bz = C / (2 * al2 * math.sqrt(be2)) * ((a * a - s * s - z * z) * Ee + al2 * K)
    return Bs, Bz


def bs_path(p, pts, mu0I=1.0, n=400):
    """折れ線 pts（閉じた導線）の電流が p につくる磁場。各線分をガウスの点で積分する。"""
    xg, wg = np.polynomial.legendre.leggauss(n)
    p = np.asarray(p, float)
    B = np.zeros(3)
    for r1, r2 in zip(pts[:-1], pts[1:]):
        r1, r2 = np.asarray(r1, float), np.asarray(r2, float)
        d = r2 - r1
        t = (xg + 1) / 2
        R = p - (r1 + np.outer(t, d))
        c = np.cross(np.broadcast_to(d, R.shape), R) / np.linalg.norm(R, axis=1)[:, None] ** 3
        B += (wg[:, None] / 2 * c).sum(axis=0)
    return mu0I / (4 * pi) * B


# ══ 基本1　塩水の中の電流 ═════════════════════════════════════
n1, vp, vm, Ef = 6.0e25, 5.0e-6, 7.5e-6, 100.0


def J_of(u):
    """速度 u で動く人から見た電流密度（種類ごとに n q (v − u) を足す）"""
    return n1 * E * (vp - u) + n1 * (-E) * (-vm - u)


check("基本1(1) 電荷密度は0、n e = 9.6e6 C/m³", n1 * E + n1 * (-E) == 0 and shown(n1 * E, "9.6e6"))
check("基本1(1) J = 1.2e2 A/m²（電場の向き）", rel(J_of(0), 120))
check("基本1(1) 正イオンの割合 40%、電気伝導度 1.2 S/m", rel(n1 * E * vp / J_of(0), 0.40) and rel(J_of(0) / Ef, 1.2))
check("基本1(2) 正イオン 12.5e-6 m/s、負イオン 0、J は同じ 1.2e2", rel(vp + vm, 12.5e-6) and rel(J_of(-vm), J_of(0)) and rel(n1 * E * 12.5e-6, 120))
q1, q2, a1, a2 = sp.symbols("q1 q2 n1 n2", real=True)
v1, v2, uu = (sp.Matrix(sp.symbols(f"{c}x {c}y {c}z", real=True)) for c in ("v", "w", "u"))
Jp = a1 * q1 * (v1 - uu) + a2 * q2 * (v2 - uu)
Jr = a1 * q1 * v1 + a2 * q2 * v2 - (a1 * q1 + a2 * q2) * uu
check("基本1(3) J' = J − ρu（3成分）", all(zz(e) for e in (Jp - Jr)))
check("基本1(3) 中性（n1 q1 + n2 q2 = 0）なら J' = J、電子だけで u = v なら J' = 0",
      all(zz(e) for e in (Jp - (a1 * q1 * v1 + a2 * q2 * v2)).subs(q2, -a1 * q1 / a2)) and all(zz(e) for e in Jp.subs({a2: 0}).subs(dict(zip(uu, v1)))))
check("基本1 確かめ 1.0 cm² で 12 mA、100 V/m は 1 cm あたり 1 V", rel(J_of(0) * 1.0e-4, 1.2e-2) and rel(Ef * 0.01, 1.0))
check("基本1 誤り1 引き算だと J = −24 A/m²（電場と逆向き）", rel(n1 * E * (vp - vm), -24))
check("基本1 誤り2 正イオンの速さを変えないと 48 A/m²（40%）", rel(n1 * E * vp, 48) and rel(48 / 120, 0.40))

# ══ 基本2　継ぎ目にたまる電荷 ═══════════════════════════════════
s1, s2, A2, I2 = 6.0e7, 1.0e7, 1.0e-6, 1.0
E1c, E2c = I2 / A2 / s1, I2 / A2 / s2
Q2 = EPS0 * A2 * (E2c - E1c)
check("基本2(1) J = 1.0e6 A/m²、銅 0.017 V/m、鉄 0.10 V/m、比は6倍", rel(I2 / A2, 1.0e6) and shown(E1c, "0.017") and rel(E2c, 0.10) and rel(E2c / E1c, 6))
check("基本2(2) Q = ε0 I (1/σ2 − 1/σ1)。断面積を変えても同じ", all(rel(EPS0 * A * (I2 / A / s2 - I2 / A / s1), EPS0 * I2 * (1 / s2 - 1 / s1), 1e-12) for A in (1e-7, 1e-6, 4e-6)))
check("基本2(2) Q = 7.4e-19 C、1/σ1 = 0.167e-7、電気素量の 4.6 倍", shown(Q2, "7.4e-19") and shown(1 / s1, "0.167e-7") and shown(Q2 / E, "4.6"))
# (3) 継ぎ目の電荷 Q が、両側の電場を ∓Q/(2ε0A) だけ変えるとした簡単な模型を時間で追う（一方の端から端までのポテンシャルの差は一定）
E0 = (E1c + E2c) / 2
f2 = lambda Q: (s1 * (E0 - Q / (2 * EPS0 * A2)) - s2 * (E0 + Q / (2 * EPS0 * A2))) * A2
tau2 = 2 * EPS0 / (s1 + s2)
Qt, dt2 = 0.0, tau2 / 200
hist = [Qt]
for _ in range(4000):
    Qt += f2(Qt) * dt2
    hist.append(Qt)
check("基本2(3) 同じ電場から始めると、入る電流は6倍で dQ/dt > 0。Q は増えて (2) の値で止まる", rel(s1 / s2, 6) and f2(0) > 0 and rel(Qt, Q2, 1e-6) and all(b >= a for a, b in zip(hist, hist[1:])))
check("基本2(3) Q が (2) の値より多いと dQ/dt < 0（減って戻る）", f2(1.5 * Q2) < 0 and f2(0.5 * Q2) > 0)
check("基本2 確かめ（極限）σ1 = σ2 で0、σ1 → ∞ で Q/A = ε0 E2", EPS0 * I2 * (1 / s2 - 1 / s2) == 0 and rel(EPS0 * I2 * (1 / s2 - 0) / A2, EPS0 * E2c))
check("基本2 確かめ 1.0 A で1秒に 6.3e18 個", shown(1.0 / E, "6.3e18"))
check("基本2 誤り1 鉄の電流が 1/6 なら、1秒に 1.0 − 0.17 = 0.83 C", shown(1 / 6, "0.17") and shown(1 - 1 / 6, "0.83"))
xx_, yy_, zz_ = sp.symbols("x y z", real=True)
sg = sp.Function("sigma", positive=True)(xx_)
eps, Jx = sp.symbols("epsilon0 J_x", positive=True)
check("基本2 もう一歩 ρ = ε0 div(J/σ) = ε0 J·∇(1/σ)（div J = 0）", zz(eps * sp.diff(Jx / sg, xx_) - eps * Jx * sp.diff(1 / sg, xx_)))

# ══ 基本3　軌跡から読み取る ════════════════════════════════════
v3 = E * 1.0 * 0.20 / MP
KE3 = 0.5 * MP * v3**2


def orbit(q, v0, T, m=MP, B=1.0):
    """磁場 +z（裏から表）、はじめ原点で +y の向き"""
    f = lambda t, w: [w[2], w[3], q * B / m * w[3], -q * B / m * w[2]]
    return solve_ivp(f, [0, T], [0, 0, 0, v0], rtol=1e-10, atol=1e-14, max_step=T / 200)


sp3 = orbit(E, v3, 1e-9).y[:, -1]
sm3 = orbit(-E, v3, 1e-9).y[:, -1]
check("基本3(2) 上へ進むとき、正の電荷は右（x > 0）、負は左（x < 0）へ曲がる", sp3[0] > 0 and sm3[0] < 0)
check("基本3(1) 速さは変わらない、半径は速さに比例", rel(math.hypot(*sp3[2:]), v3, 1e-8) and rel(MP * (0.75 * v3) / (E * 1.0), 0.15))
check("基本3(3) v = 1.9e7 m/s、運動エネルギー 3.07e-13 J = 1.9 MeV", shown(v3, "1.9e7") and shown(KE3, "3.07e-13") and rel(KE3, (E * 0.20) ** 2 / (2 * MP), 1e-12) and shown(KE3 / 1.6e-13, "1.9"))
check("基本3(3) (15/20)² = 9/16 = 0.56、板のあとは 1.1 MeV、失うのは 7/16 = 0.44", rel(0.15 / 0.20, 0.75) and shown(9 / 16, "0.56") and shown(KE3 / 1.6e-13 * 9 / 16, "1.1") and shown(7 / 16, "0.44"))
T3 = pi * MP / (E * 1.0)
ep, em = orbit(E, v3, T3).y[:, -1], orbit(-E, v3, T3).y[:, -1]
check("基本3(4) 同じ時刻 πm/(eB) に、どちらも半周（y = 0 に戻り、下向き）。そのときの距離 4r = 0.80 m", all(abs(w[1]) < 1e-6 and rel(w[3], -v3, 1e-6) for w in (ep, em)) and rel(math.hypot(ep[0] - em[0], ep[1] - em[1]), 0.80, 1e-6) and ep[0] > 0 > em[0])
check("基本3 確かめ 光の速さの約6%", shown(v3 / 3.0e8 * 100, "6"))
check("基本3 確かめ（極限）上から下へ進む正の電荷と、下から上へ進む負の電荷は同じ側（左）へ曲がる", orbit(-E, v3, 1e-9).y[0, -1] < 0 and solve_ivp(lambda t, w: [w[2], w[3], E / MP * w[3], -E / MP * w[2]], [0, 1e-9], [0, 0, 0, -v3], rtol=1e-9).y[0, -1] < 0)
check("基本3 誤り2 B × v とすると左向き、正しい v × B は右向き", list(np.cross([0, 0, 1], [0, 1, 0])) == [-1, 0, 0] and list(np.cross([0, 1, 0], [0, 0, 1])) == [1, 0, 0])
check("基本3 誤り1 板のあとの速さ 1.4e7 m/s、1.9 MeV の 75% は約 1.4 MeV", shown(0.75 * v3, "1.4e7") and shown(0.75 * KE3 / 1.6e-13, "1.4") and shown(0.5 * MP * (0.75 * v3) ** 2 / 1.6e-13, "1.1"))

# ══ 基本4　電流計の目盛り ═════════════════════════════════════
N4, S4, B4, kap = 100, 4.0e-4, 0.20, 1.6e-5


def torque4(th, I, radial, a=0.02, b=0.02):
    """2つの長さ a の辺の力（ローレンツ力の和 N I a ẑ × B）から、軸のまわりのトルクを出す"""
    u = np.array([math.cos(th), math.sin(th), 0])
    tot = 0.0
    for s in (1, -1):
        r = s * b / 2 * u
        Bv = B4 * (u if radial else np.array([1.0, 0, 0]))
        F = N4 * I * a * np.cross([0, 0, s], Bv)
        tot += np.cross(r, F)[2]
    return tot


check("基本4(1) トルク N I S B cos θ（力から計算）", all(rel(torque4(t, 1e-3, False), N4 * 1e-3 * S4 * B4 * math.cos(t), 1e-12) for t in (0, 0.3, 0.45, 1.2)))
check("基本4(2) 半径の向きなら N I S B（θ によらない）", all(rel(torque4(t, 1e-3, True), N4 * 1e-3 * S4 * B4, 1e-12) for t in (0, 0.3, 1.0, 1.5)))
k4 = N4 * S4 * B4 / kap
check("基本4(2) 係数 5.0e2 rad/A、1.0 mA で 0.50 rad、2.0 mA で 1.0 rad", rel(k4, 500) and rel(k4 * 1e-3, 0.50) and rel(k4 * 2e-3, 1.0))
t4 = [brentq(lambda t: k4 * I * math.cos(t) - t, 0, 1.5) for I in (1e-3, 2e-3)]
check("基本4(3) 一様な磁場：1.0 mA で 0.45 rad、2.0 mA で 0.74 rad", shown(t4[0], "0.45") and shown(t4[1], "0.74"))
check("基本4(3) cos 0.45 = 0.90、cos 0.74 = 0.74、κ/(NSB) = 2.0 mA/rad", shown(math.cos(0.45), "0.90") and shown(math.cos(0.74), "0.74") and rel(1e3 / k4, 2.0) and rel(2.0 * 0.45 / 0.90, 1.0) and rel(2.0 * 0.74 / 0.74, 2.0))
g4 = lambda I: brentq(lambda t: k4 * I * math.cos(t) - t, 0, 1.6)
Is = np.linspace(1e-5, 2e-3, 60)
th4 = np.array([g4(i) for i in Is])
check("基本4(3)(4) 一様な磁場のグラフは直線より下で、増え方がだんだん小さい（小さな電流では重なる）", (th4 < k4 * Is).all() and (np.diff(th4, 2) < 0).all() and rel(th4[0], k4 * Is[0], 1e-4))
check("基本4 確かめ 1.0 mA のトルク 8.0e-6 N·m = ばね 1.6e-5 × 0.50", rel(torque4(0.5, 1e-3, True), 8.0e-6) and rel(kap * 0.50, 8.0e-6))
check("基本4 確かめ（極限）電流を大きくしても π/2 をこえない", pi / 2 - 1e-3 < g4(10.0) < pi / 2)
check("基本4 誤り1 sin θ とすると、1.0 mA でも 2.0 mA でも解は θ = 0 だけ", all((k4 * I * np.sin(np.linspace(1e-3, 6, 4000)) < np.linspace(1e-3, 6, 4000)).all() for I in (1e-3, 2e-3)))
check("基本4 誤り2 面積を 4.0e-2 m² にすると 50 rad、約8回転", rel(N4 * 1e-3 * 4.0e-2 * B4 / kap, 50) and shown(50 / (2 * pi), "8"))
check("基本4 もう一歩 一様な磁場で 1.0 rad には 3.7 mA（cos 1.0 = 0.54）", shown(2.0 / math.cos(1.0), "3.7") and shown(math.cos(1.0), "0.54") and shown(2.0 / 0.54, "3.7"))

# ══ 基本5　正多角形ではさむ ════════════════════════════════════


def poly_center(N, rho):
    pts = [(rho * math.cos(2 * pi * j / N), rho * math.sin(2 * pi * j / N), 0) for j in range(N + 1)]
    return bs_path((0, 0, 0), pts, n=60)[2]


for N in (3, 4, 6, 19):
    xN = pi / N
    check(f"基本5(1) N = {N}：内接 (μ0NI/2πR)tan(π/N)、外接 (μ0NI/2πR)sin(π/N)（ビオ-サバールの数値積分）",
          rel(poly_center(N, 1.0), N / (2 * pi) * math.tan(xN), 1e-9) and rel(poly_center(N, 1 / math.cos(xN)), N / (2 * pi) * math.sin(xN), 1e-9))
rin, rout = (lambda N: math.tan(pi / N) / (pi / N)), (lambda N: math.sin(pi / N) / (pi / N))
check("基本5(2) N = 6 で 1.10 倍と 0.955 倍（√3 = 1.73、π = 3.14 でも）", shown(rin(6), "1.10") and shown(rout(6), "0.955") and shown(6 / (1.73 * 3.14), "1.10") and shown(3 / 3.14, "0.955"))
check("基本5(3) N = 3〜200 で 外接 < 円 < 内接", all(rout(N) < 1 < rin(N) for N in range(3, 201)))
rng = np.random.default_rng(19)
good = True
for _ in range(200):
    p0 = rng.normal(size=2) + np.array([2.0, 0])
    d0 = rng.normal(size=2) * 1e-5
    el = np.linalg.norm(p0)
    if el < 0.5:      # 中心のすぐそばでは、有限の長さの部分とみなせない
        continue
    dB = abs(d0[0] * (-p0[1]) - d0[1] * (-p0[0])) / el**3
    p1 = p0 + d0
    da = abs(math.atan2(p0[0] * p1[1] - p0[1] * p1[0], p0 @ p1))
    good &= abs(dB - da / el) < 1e-4 * np.linalg.norm(d0)
check("基本5(3) 小さな部分の寄与 = dα/ℓ（乱数の200個）", good)
check("基本5(4) (tan x)/x ≈ 1 + x²/3、π²/0.03 = 329、18² = 324 < 329 < 361 = 19²", zz(sp.series(sp.tan(xx_) / xx_, xx_, 0, 3).removeO() - 1 - xx_**2 / 3) and shown(pi**2 / 0.03, "329") and 18**2 == 324 and 19**2 == 361 and 324 < pi**2 / 0.03 < 361)
check("基本5(4) 近似しない値でも N = 18 は1%をこえ、N = 19 は1%以内", rin(18) - 1 > 0.01 > rin(19) - 1)
check("基本5 確かめ N = 4：2μ0I/(πR) = 2√2 μ0I/(πa)、a = √2 R", rel(poly_center(4, 1.0), 2 / pi, 1e-9) and rel(2 * math.sqrt(2) / (pi * math.sqrt(2)), 2 / pi))
check("基本5 誤り2 (N/π)tan(2π/N) は N = 6 で 3.3 倍", shown(6 / pi * math.tan(2 * pi / 6), "3.3") and abs(math.tan(2 * pi / 4)) > 1e10)
avg5 = (rin(6) + 2 * rout(6)) / 3
check("基本5 もう一歩 sin x/x ≈ 1 − x²/6 で x² の項が消える、N = 6 で 1.004 倍（ずれ 0.4%）", zz(sp.series((sp.tan(xx_) + 2 * sp.sin(xx_)) / (3 * xx_), xx_, 0, 4).removeO() - 1) and shown(avg5, "1.004") and shown((avg5 - 1) * 100, "0.4") and shown(rin(6), "1.103") and shown((1.103 + 2 * 0.955) / 3, "1.004"))

# ══ 基本6　軸にそって足す ════════════════════════════════════
R, L, zs = sp.symbols("R L z", positive=True)
check("基本6 原始関数 z/(R²√(R²+z²)) を微分すると 1/(R²+z²)^(3/2)", zz(sp.diff(zs / (R**2 * sp.sqrt(R**2 + zs**2)), zs) - (R**2 + zs**2) ** sp.Rational(-3, 2)))
check("基本6(1) ∫B_z dz = μ0 I（半径 0.3、1、5）", all(rel(quad(lambda t: loop_axis(t, r), -np.inf, np.inf)[0], 1.0, 1e-7) for r in (0.3, 1.0, 5.0)))


def semicircle(ell):
    """半径 ell の半円（上から下へ）の線積分"""
    def f(a):  # a：z 軸からの角
        Bs, Bz = loop_B(ell * math.sin(a), ell * math.cos(a))
        return (Bs * math.cos(a) - Bz * math.sin(a)) * ell
    return quad(f, 0, pi, limit=400)[0]


for ell in (3.0, 10.0):
    ax = quad(loop_axis, -ell, ell)[0]
    check(f"基本6(2) ℓ = {ell:g}R：軸の部分 {ax:.4f} + 半円の部分 {semicircle(ell):.4f} = μ0 I", rel(ax + semicircle(ell), 1.0, 1e-7))
check("基本6(2) 半円の部分は 1/ℓ² で小さくなる", rel(semicircle(40.0) / semicircle(20.0), 0.25, 0.01))
check("基本6 確かめ ℓ = 10R：10/√101 = 0.995、残り 0.5%", shown(10 / math.sqrt(101), "0.995") and shown(semicircle(10.0) * 100, "0.5"))


def sol_axis(z, L_, R_=1.0):
    """0 <= z <= L のソレノイド（μ0 n I = 1）。円電流を並べた数値積分"""
    return quad(lambda t: loop_axis(z - t, R_), 0, L_, epsabs=1e-12)[0]


fs = lambda z, L_: 0.5 * (z / math.hypot(1, z) + (L_ - z) / math.hypot(1, L_ - z))
check("基本6 ソレノイドの軸の上の式（円電流の足し合わせと一致）", all(rel(sol_axis(z, 4.0), fs(z, 4.0), 1e-8) for z in (-3.0, 0.0, 1.0, 2.0, 7.0)))
for LL in (4 / 3, 10.0):
    tot = quad(fs, -np.inf, np.inf, args=(LL,))[0]
    ins = quad(fs, 0, LL, args=(LL,))[0]
    check(f"基本6(3)(4) L = {LL:.3g}R：全体 μ0 n I L、中の割合 {ins / tot:.4f} = (√(R²+L²) − R)/L", rel(tot, LL, 1e-6) and rel(ins / tot, (math.hypot(1, LL) - 1) / LL, 1e-6))
check("基本6(3) 位置と半径の違う3つの円電流でも、積分は 3μ0 I", rel(sum(quad(lambda t: loop_axis(t - c, r), -np.inf, np.inf)[0] for c, r in ((0, 1), (2.5, 0.4), (-1, 3))), 3.0, 1e-7))
check("基本6(4) L = 4R/3 で 1/2、L = 10R で 0.905（約 90%）、√101 = 10.05", rel((math.hypot(1, 4 / 3) - 1) / (4 / 3), 0.5) and shown((math.sqrt(101) - 1) / 10, "0.905") and shown(math.sqrt(101), "10.05"))
check("基本6(4) 5R/3 = √(R² + 16R²/9)", rel(math.sqrt(1 + 16 / 9), 5 / 3))
check("基本6 確かめ（極限）L → 0 で割合 ≈ L/(2R)", zz(sp.series((sp.sqrt(R**2 + L**2) - R) / L, L, 0, 2).removeO() - L / (2 * R)))
check("基本6 誤り2 L = 4R/3 の中の平均は μ0NI/(2L)", rel(quad(fs, 0, 4 / 3, args=(4 / 3,))[0] / (4 / 3), 0.5, 1e-9))
check("基本6 もう一歩 中心の磁場 × 2R = μ0 I", rel(loop_axis(0) * 2, 1.0))

# ══ 基本7　軸から離れると ═══════════════════════════════════
zr = sp.symbols("z", real=True)
Bf = (R**2 + zr**2) ** sp.Rational(-3, 2)
check("基本7(2) 問題文に与えた B'' = 3(4z²−R²)/(R²+z²)² × B", zz(sp.diff(Bf, zr, 2) - 3 * (4 * zr**2 - R**2) / (R**2 + zr**2) ** 2 * Bf) and zz(sp.simplify(sp.diff(Bf, zr, 2) * (R**2 + zr**2) ** sp.Rational(7, 2)) - 3 * (4 * zr**2 - R**2)))
check("基本7(2) 中心で B'' = −3B(0)/R²", zz(sp.simplify((sp.diff(Bf, zr, 2) + 3 * (R**2 + zr**2) ** sp.Rational(-5, 2) - 15 * zr**2 * (R**2 + zr**2) ** sp.Rational(-7, 2)))) and zz((sp.diff(Bf, zr, 2) / Bf).subs(zr, 0) + 3 / R**2))
B2 = lambda z: 3 * (4 * z * z - 1) / (2 * (1 + z * z) ** 3.5)
for z0 in (0.0, 0.2, 0.8, 2.0):
    e1 = loop_B(0.10, z0)[1] - (loop_axis(z0) - 0.10**2 / 4 * B2(z0))
    e2 = loop_B(0.05, z0)[1] - (loop_axis(z0) - 0.05**2 / 4 * B2(z0))
    check(f"基本7(1) z = {z0}R：楕円積分の B_z との差は s の4次（s を半分にすると約 1/16）", abs(e1) < 3e-4 and 12 < e1 / e2 < 20)
check("基本7(1) 与えた B_s ≈ −(s/2)B' （s = 0.05R、z = 0.8R）", rel(loop_B(0.05, 0.8)[0], -0.05 / 2 * (-3 * 0.8 / 2 * (1 + 0.64) ** -2.5), 5e-3))
r7 = loop_B(0.2, 0.0)[1] / loop_axis(0) - 1
check(f"基本7(2) s = R/5 で 3.0%（近似しない値は {100 * r7:.2f}%）", rel(0.75 * 0.04, 0.030) and abs(r7 - 0.030) < 0.0015)
check("基本7(2) 1/0.8 = 1.25、1/1.2 = 0.83、増える分のほうが大きい", rel(1 / 0.8, 1.25) and shown(1 / 1.2, "0.83") and (1.25 - 1) > (1 - 1 / 1.2))
ring7 = [abs(complex(math.cos(t), math.sin(t)) - 0.2) for t in np.linspace(0, 2 * pi, 100)]
B7 = quad(lambda a: 1 / (-0.2 * math.cos(a) + math.sqrt(1 - 0.04 * math.sin(a) ** 2)), 0, 2 * pi)[0] / (4 * pi)
check("基本7(2) 円の面の中の点で、∫dα/ℓ から出した磁場が楕円積分と一致", rel(B7, loop_B(0.2, 0.0)[1], 1e-9) and rel(min(ring7), 0.8, 1e-6))
sg7 = [(z, loop_B(0.05, z)[1] - loop_axis(z)) for z in (0, 0.3, 0.45, 0.55, 0.8, 2.0)]
check("基本7(3) |z| < R/2 で強くなり、|z| > R/2 で弱くなる（楕円積分）", all((d > 0) == (z < 0.5) for z, d in sg7))
two = lambda s, z: loop_B(s, z - 0.5)[1] + loop_B(s, z + 0.5)[1]
b0 = two(0, 0)
check("基本7(3) 距離 R の2つの円電流：中点から 0.1R 動いても（軸の上・横・ななめ）変化は 0.05% より小さい", all(abs(two(s, z) / b0 - 1) < 5e-4 for s, z in ((0, 0.1), (0.1, 0), (0.07, 0.07))))
check("基本7 確かめ z = 2R：B''/B = 3×15/25 = 1.8、s = R/5 で −1.8%", rel(B2(2.0) / loop_axis(2.0), 1.8) and rel(3 * 15 / 25, 1.8) and rel(-0.04 / 4 * 1.8, -0.018) and abs(loop_B(0.2, 2.0)[1] / loop_axis(2.0) - 1 + 0.018) < 0.0015)
ss = sp.symbols("s", positive=True)
BB = sp.Function("B")(zr)
check("基本7 確かめ 発散は s の1次まで0、回転は s の1次まで0", zz(sp.diff(ss * (-ss / 2 * sp.diff(BB, zr)), ss) / ss + sp.diff(BB, zr)) and zz(sp.diff(-ss / 2 * sp.diff(BB, zr), zr) - sp.diff(BB - ss**2 / 4 * sp.diff(BB, zr, 2), ss)))
check("基本7 誤り1 s を R に近づけると B_z は大きくなり続ける（0.9R、0.99R で中心の %.1f 倍、%.1f 倍）" % (loop_B(0.9, 0)[1] / 0.5, loop_B(0.99, 0)[1] / 0.5), loop_B(0.99, 0)[1] > 3 * loop_B(0.9, 0)[1] > 3 * 0.5)
check("基本7 誤り2 s²/2 とすると 6.0%", rel(3 * 0.04 / 2, 0.060))
check("基本7 もう一歩 ∇²B_z = 0（s の0次）", zz(sp.diff(ss * sp.diff(BB - ss**2 / 4 * sp.diff(BB, zr, 2), ss), ss) / ss + sp.diff(BB, zr, 2)))

# ══ 基本8　はさむだけの電流計 ══════════════════════════════════
PH = np.linspace(0, 2 * pi, 20000, endpoint=False)


def ring_t(x0, I=10.0, r0=0.020):
    """ずれ x0 の導線（電流は手前向き）が、輪の上につくる、輪にそう成分（反時計回りが正）"""
    X, Y = r0 * np.cos(PH) - x0, r0 * np.sin(PH)
    r2 = X**2 + Y**2
    Bx, By = -2e-7 * I * Y / r2, 2e-7 * I * X / r2
    return -Bx * np.sin(PH) + By * np.cos(PH)


check("基本8(1) 中心の導線 10 A で 1.0e-4 T（どこでも）", rel(ring_t(0).mean(), 1.0e-4) and rel(ring_t(0).max(), ring_t(0).min(), 1e-12))
check("基本8(2) 近い点 2.0e-4 T、遠い点 6.7e-5 T、約3倍、平均は 1.0e-4 T のまま", rel(ring_t(0.010)[0], 2.0e-4) and shown(ring_t(0.010)[10000], "6.7e-5") and rel(2.0e-4 / ring_t(0.010)[10000], 3) and rel(ring_t(0.010).mean(), 1.0e-4))
out8 = ring_t(0.030)
neg = (out8 < 0).mean() * 360
check(f"基本8(3) 外の導線：近い側で −2.0e-4 T、平均は0。負の範囲は {neg:.0f}°、正の範囲は {360 - neg:.0f}°（境目は cos φ = 2/3）", rel(out8[0], -2.0e-4) and abs(out8.mean()) < 1e-15 and neg < 180 and abs(neg / 2 - math.degrees(math.acos(2 / 3))) < 0.05 and abs(out8.min()) > out8.max())
check("基本8(4) 差 0.03 A で 3e-7 T、5回通すと 5.0e-4 T", rel(2e-7 * (10.00 - 9.97) / 0.020, 3e-7, 1e-9) and rel(ring_t(0, I=50).mean(), 5.0e-4))
check("基本8 確かめ 値から電流を逆算すると 10 A、地磁気 5e-5 T の2倍", rel(1.0e-4 * 0.020 / 2.0e-7, 10) and rel(1.0e-4 / 5e-5, 2))
m8 = (2.0e-4 + 2e-7 * 10 / 0.030) / 2
check("基本8 誤り1 2点の平均 1.3e-4 T、電流にすると 13 A", shown(m8, "1.3e-4") and shown(m8 * 0.020 / 2e-7, "13"))
check("基本8 誤り2 足すと 19.97 A で約 2.0e-4 T", shown(2e-7 * 19.97 / 0.020, "2.0e-4"))
bu = 3e-5 * (-np.sin(PH) * 0.6 + np.cos(PH) * 0.8)
check("基本8 もう一歩 一様な磁場の平均は0、3e-5 T は 3e-7 T の 100 倍", abs(bu.mean()) < 1e-18 and rel(3e-5 / 3e-7, 100))

# ══ 基本9　鏡に映すと電流が逆になるとき ════════════════════════════
A = sp.Matrix(sp.symbols("A1 A2 A3", real=True))
C = sp.Matrix(sp.symbols("C1 C2 C3", real=True))
Am, Cm = sp.Matrix([-A[0], A[1], -A[2]]), sp.Matrix([C[0], -C[1], C[2]])
o9, m9 = A.cross(C), Am.cross(Cm)
check("基本9(1) 外積の成分（解説の2行）", all(zz(x) for x in (o9 - sp.Matrix([A[1] * C[2] - A[2] * C[1], A[2] * C[0] - A[0] * C[2], A[0] * C[1] - A[1] * C[0]]))) and all(zz(x) for x in (m9 - sp.Matrix([A[1] * C[2] - A[2] * C[1], A[0] * C[2] - A[2] * C[0], A[0] * C[1] - A[1] * C[0]]))))
check("基本9(1) 和は、面に垂直な y 成分が0、x と z は2倍", zz((o9 + m9)[1]) and zz((o9 + m9)[0] - 2 * o9[0]) and zz((o9 + m9)[2] - 2 * o9[2]))


def wire2(p, w, sgn):
    """紙面に垂直な導線（sgn = +1 が手前向き）の磁場（μ0I/2π = 1）"""
    d = np.subtract(p, w)
    return sgn * np.array([-d[1], d[0]]) / (d @ d)


for y in (0.0, 0.7, -1.9):
    b = wire2((0, y), (1, 0), 1) + wire2((0, y), (-1, 0), -1)
    check(f"基本9(a) y = {y}：下向きに μ0Id/(π(d²+y²))、面に垂直な成分は0", abs(b[0]) < 1e-14 and rel(b[1], -2 / (1 + y * y), 1e-12))
circ = [(math.cos(t), math.sin(t), 0) for t in np.linspace(0, 2 * pi, 721)]
bb = [bs_path(p, circ, n=6) for p in ((0.0, 0.5, 0.0), (0.3, -0.8, 0.6), (0.0, 1.7, 0.0))]
eph = lambda p: np.array([-p[1], p[0], 0]) / math.hypot(p[0], p[1])
check("基本9(b)(3) 円電流の磁場に e_φ 成分はない。輪の内側で +z、外側で −z", abs(bb[0] @ eph((0, 0.5))) < 1e-10 and abs(bb[1] @ eph((0.3, -0.8))) < 1e-10 and bb[0][2] > 0 > bb[2][2])
check("基本9(c)(3) 輪を含む面の上では z 成分だけ", all(abs(loop_B(s, 0.0)[0]) < 1e-14 for s in (0.3, 0.8, 1.5, 4.0)) and np.hypot(*bb[0][:2]) < 1e-10)
okd = True
for h in (0.3, 0.6 / 0.72, 2.0):
    for s in (0.05, 0.5, 0.95, 1.05, 2.0, 6.0):
        up, dn = loop_B(s, -h), loop_B(s, h)      # 上の円電流（+）と下の円電流（−）
        okd &= abs(up[1] - dn[1]) < 1e-13 and up[0] - dn[0] < 0 and rel(up[0], -dn[0], 1e-9)
check("基本9(d) 鏡の面の上では、面に垂直な成分が0で、どこでも軸へ向かう（2つの寄与は等しい）", okd)
check("基本9(d) 軸の上は、面のすぐ上で上向き、すぐ下で下向き、面の上で0", loop_axis(0.1 - 0.6) - loop_axis(0.1 + 0.6) > 0 > loop_axis(-0.1 - 0.6) - loop_axis(-0.1 + 0.6))
qE = lambda p, w, q: q * np.subtract(p, w) / np.linalg.norm(np.subtract(p, w)) ** 3
p9 = (0.4, 0.0, -0.3)
e_same, e_opp = qE(p9, (0, 1, 0), 1) + qE(p9, (0, -1, 0), 1), qE(p9, (0, 1, 0), 1) + qE(p9, (0, -1, 0), -1)
check("基本9 もう一歩 電荷：変わらないなら電場は面に平行、符号が逆になるなら面に垂直", abs(e_same[1]) < 1e-14 and abs(e_opp[0]) < 1e-14 and abs(e_opp[2]) < 1e-14 and abs(e_opp[1]) > 0)

# ══ 基本10　面電流のベクトルポテンシャル ═══════════════════════════
m0, Ks, d, z10 = sp.symbols("mu_0 K d z", positive=True)
Ax_u, Ax_l = -m0 * Ks * z10 / 2, m0 * Ks * zr / 2       # z > 0、z < 0
check("基本10(1) B_y = ∂A_x/∂z は、上で −μ0K/2、下で +μ0K/2（(μ0/2)K×n̂ と一致）",
      zz(sp.diff(Ax_u, z10) + m0 * Ks / 2) and zz(sp.diff(Ax_l, zr) - m0 * Ks / 2) and sp.Matrix([1, 0, 0]).cross(sp.Matrix([0, 0, 1])) == sp.Matrix([0, -1, 0]))


def curl_num(Ax, p, h=1e-6):
    dz = (Ax(p[2] + h) - Ax(p[2] - h)) / (2 * h)
    return np.array([0, dz, 0])


A10 = lambda z, dd=1.0: -0.5 * abs(z + dd / 2) + 0.5 * abs(z - dd / 2)   # μ0K = 1
check("基本10(2) あいだ A_x = −μ0Kz・B_y = −μ0K、外側 A_x = ∓μ0Kd/2・B_y = 0", all(rel(A10(z), -z, 1e-12) and rel(curl_num(A10, (0, 0, z))[1], -1, 1e-6) for z in (-0.4, 0.1, 0.3)) and all(rel(A10(z), -0.5 * np.sign(z)) and abs(curl_num(A10, (0, 0, z))[1]) < 1e-9 for z in (-2.0, -0.7, 0.8, 3.0)))


def sheet_B(z, zs_, sgn, W=4000.0):
    """面電流を、x の向きの細い導線の集まりとして足した B_y（μ0K = 1）"""
    h = z - zs_
    return sgn * quad(lambda y: -h / (h * h + y * y), -W, W, points=[0], limit=2000)[0] / (2 * pi)


check("基本10(2) 導線の足し合わせでも、あいだ −μ0K、外側0", rel(sheet_B(0.2, -0.5, 1) + sheet_B(0.2, 0.5, -1), -1, 1e-3) and abs(sheet_B(1.4, -0.5, 1) + sheet_B(1.4, 0.5, -1)) < 1e-3)
ell10 = 1.7
circ10 = A10(0.5) * ell10 + A10(-0.5) * (-ell10)
check("基本10(3) 循環 = −μ0Kdℓ = B_y × 面積、e_z × e_x = e_y", rel(circ10, -ell10) and sp.Matrix([0, 0, 1]).cross(sp.Matrix([1, 0, 0])) == sp.Matrix([0, 1, 0]))
sig, e0 = sp.symbols("sigma epsilon_0", positive=True)
Eu, El = -sp.diff(-sig * z10 / (2 * e0), z10), -sp.diff(sig * zr / (2 * e0), zr)
check("基本10(4) E_z の跳び σ/ε0、φ の傾きの跳び −σ/ε0、B_y と A_x の傾きの跳び −μ0K", zz(Eu - El - sig / e0) and zz(-Eu + El + sig / e0) and zz(sp.diff(Ax_u, z10) - sp.diff(Ax_l, zr) + m0 * Ks))
check("基本10 誤り1 符号を落とすと、上側の B_y が +μ0K/2 になる", zz(sp.diff(m0 * Ks * z10 / 2, z10) - m0 * Ks / 2))
check("基本10 誤り2 外側を0とすると、面で μ0Kd/2 だけ跳ぶ。もう一歩：上下の差は μ0Kd", rel(abs(A10(0.5)), 0.5) and rel(A10(-2) - A10(2), 1.0))

# ══ 基本11　2つの方位磁針 ═══════════════════════════════════════


def dip(mv, r):
    r = np.asarray(r, float)
    rr = np.linalg.norm(r)
    rh = r / rr
    return (3 * (mv @ rh) * rh - mv) / rr**3


def U11(t1, t2):
    m1, m2 = (np.array([math.cos(t), math.sin(t), 0]) for t in (t1, t2))
    return -(m2 @ dip(m1, (1.0, 0, 0)))


rnd = rng.uniform(-pi, pi, size=(400, 2))
check("基本11(1) U = −U0(2cosθ1cosθ2 − sinθ1 sinθ2)（双極子の式から、乱数400組）", all(abs(U11(a, b) + 2 * math.cos(a) * math.cos(b) - math.sin(a) * math.sin(b)) < 1e-12 for a, b in rnd))
check("基本11(1) 1本目と2本目を入れかえても同じ", all(abs(U11(a, b) - U11(b, a)) < 1e-12 for a, b in rnd))
h9 = pi / 2
check("基本11(2) a −2、b −1、c +1、d +2", [round(U11(*t), 12) for t in ((0, 0), (h9, -h9), (h9, h9), (0, pi))] == [-2, -1, 1, 2])
check("基本11(2) 真横の磁場は逆向きで、軸の上の半分", np.allclose(dip(np.array([0, 1.0, 0]), (1, 0, 0)), [0, -1, 0]) and np.allclose(dip(np.array([1.0, 0, 0]), (1, 0, 0)), [2, 0, 0]))
t1s, t2s = sp.symbols("t1 t2", real=True)
check("基本11(2) 加法定理の書きかえ", zz(sp.expand_trig(2 * sp.cos(t1s) * sp.cos(t2s) - sp.sin(t1s) * sp.sin(t2s) - sp.cos(t1s + t2s) - sp.cos(t1s) * sp.cos(t2s))))
g = np.radians(np.arange(-180, 180, 2.0))
UU = -(2 * np.outer(np.cos(g), np.cos(g)) - np.outer(np.sin(g), np.sin(g)))
low = {(round(math.degrees(g[i])), round(math.degrees(g[j]))) for i, j in zip(*np.where(UU < UU.min() + 1e-9))}
check(f"基本11(2) いちばん低いのは −2U0 で、θ1 = θ2 = 0 と 180° だけ {sorted(low)}", rel(UU.min(), -2) and low == {(0, 0), (-180, -180)})
ep_ = np.linspace(0.01, h9, 50)
check("基本11(3) θ1 = 90° − ε、θ2 = −(90° − ε) で U = −U0(1 + sin²ε)、下がり続けて a（−2U0）へ", all(rel(U11(h9 - e, -(h9 - e)), -(1 + math.sin(e) ** 2), 1e-12) for e in ep_) and rel(U11(0, 0), -2))
tq = lambda t1, t2: np.cross([math.cos(t2), math.sin(t2), 0], dip(np.array([math.cos(t1), math.sin(t1), 0]), (1, 0, 0)))[2]
check("基本11(3)・誤り2 b でも d でもトルクは0", all(abs(tq(*t)) < 1e-12 for t in ((h9, -h9), (0, pi))) and all(abs(tq(b, a)) < 1e-12 for a, b in ((h9, -h9), (0, pi))))


def relax(t1, t2, n=20000, dt=2e-3):
    """トルクに比例した速さで回る（大きな摩擦）とみて、落ち着く先を追う"""
    f = lambda t1, t2: (-(2 * math.sin(t1) * math.cos(t2) + math.cos(t1) * math.sin(t2)), -(2 * math.cos(t1) * math.sin(t2) + math.sin(t1) * math.cos(t2)))
    for _ in range(n):
        a, b = f(t1, t2)
        t1, t2 = t1 + a * dt, t2 + b * dt
    return t1, t2


e11 = relax(h9 - 0.02, -(h9 - 0.02))
check("基本11(3) b から少し倒して放すと、a（0, 0）へ向かう", abs(e11[0]) < 1e-3 and abs(e11[1]) < 1e-3)
d3 = KM * 2 * 0.20 / 3.0e-5
d11 = d3 ** (1 / 3)
check("基本11(4) d³ = 1.33e-3、d = 0.11 m、2倍で 1/8 倍、0.11³ = 1.33e-3", shown(d3, "1.33e-3") and shown(d11, "0.11") and shown(0.11**3, "1.33e-3") and rel(KM * 2 * 0.20 / (2 * d11) ** 3 / 3.0e-5, 1 / 8))
r30 = (d11 / 0.30) ** 3
check("基本11(4) 30 cm では約 1/20 倍、ずれは大きくても3度ほど", shown(1 / r30, "20") and shown(math.degrees(math.asin(r30)), "3"))
U0 = KM * 0.20**2 / d3
check("基本11 確かめ U0 = 3.0e-6 J、2U0 = mB = 6.0e-6 J", shown(U0, "3.0e-6") and rel(2 * U0, 0.20 * 3.0e-5) and rel(0.20 * 3.0e-5, 6.0e-6))
check("基本11 確かめ（極限）θ1 = 0 では U = −2U0 cosθ2", all(rel(U11(0, t), -2 * math.cos(t), 1e-9) for t in (0.3, 1.0, 2.5)))
check("基本11 誤り1 c は b よりエネルギーが高い", U11(h9, h9) > U11(h9, -h9))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
