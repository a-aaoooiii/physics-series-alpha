#!/usr/bin/env python3
"""問題集 第18巻「静電場Ⅱ」標準1〜9 の検算。
問題文の答え・解説の途中の結果・よくある誤りの値・確かめの極限・図の中の数を、解説の式をなぞらずに確かめる。
式は SymPy で、値は数値（積分、像の電場の直接の足し算、連立方程式、くり返しの計算）で確かめる。
使い方: python3 -B ja/problems/p18/checks/check_p18_hyojun.py   （各行が OK なら合格）"""
import math
import sys
from fractions import Fraction as Fr

import numpy as np
import sympy as sp
from scipy.integrate import quad
from scipy.optimize import brentq, minimize_scalar

Rat = sp.Rational
pi = sp.pi
EPS0 = 8.85e-12
KE = 8.99e9
QE = 1.6e-19
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(a - b)) == 0


def close(a, b, rel=1e-6, abs_=1e-12):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def sig(u, n, s):
    """丸める前の値 u を有効数字 n けたに四捨五入すると s になるか"""
    return math.isclose(float(f"{float(u):.{n - 1}e}"), float(s), rel_tol=1e-9)


a, b, c, d, h, r, R, s, q, Q, V, x, y, z, k, A, n, m = sp.symbols("a b c d h r R s q Q V x y z k A n m", positive=True)
e0, lam, rho, g, gam, ee, E0 = sp.symbols("epsilon_0 lambda rho g gamma e E_0", positive=True)
kc = 1 / (4 * pi * e0)

# ══ 標準1　外からふれる、中からふれる ═════════════════════════════
# つなぐたびに、ポテンシャルが等しくなるように分ける操作を、分数でそのままくり返す（R = 9、r = 1、q = 1）
QQ, hist = Fr(0), []
for _ in range(60):
    tot = QQ + 1
    big = sp.symbols("big")
    QQ = tot * Fr(9, 10)
    assert QQ / 9 == (tot - QQ) / 1  # ポテンシャルが等しい
    hist.append(QQ)
check("標準1 (1) Q_n = (qR/r)(1 − (R/(R+r))^n) が、1回ずつ分ける計算と一致（R = 9r、n = 1〜60）", all(hist[i] == 9 * (1 - Fr(9, 10) ** (i + 1)) for i in range(60)))
check("標準1 (1) 行き先のポテンシャル (qR/r)/(4πε0R) = q/(4πε0r) = V0", eq(q * R / r * kc / R, kc * q / r))
check("標準1 (1) 行き先の9割（8.1q）をはじめてこえるのは22回目", next(i + 1 for i, v in enumerate(hist) if v > Fr(81, 10)) == 22)
check("標準1 (1) log10 0.90 = −0.0458、1/0.0458 ≈ 21.8", sig(math.log10(0.9), 3, -0.0458) and sig(1 / 0.0458, 3, 21.8))
check("標準1 (2) V_n = nq/(4πε0R) = n(r/R)V0", eq(n * q * kc / R, n * r / R * (kc * q / r)))
# 空洞の中心に小さな球を置いたとき：無限遠から電場を積分してポテンシャルを求める（壁はうすい）
phi_ball = kc * (sp.integrate((Q + q) / s**2, (s, R, sp.oo)) + q * (1 / r - 1 / R))
phi_shell = kc * (Q + q) / R
check("標準1 (2) 中心に置いた小さな球のポテンシャル = q/(4πε0r) + Q/(4πε0R)、大きな球との差 (q/4πε0)(1/r − 1/R) は Q によらない",
      eq(phi_ball, kc * (q / r + Q / R)) and eq(phi_ball - phi_shell, kc * q * (1 / r - 1 / R)))
# (3) 仕事：電場のエネルギーの差（小さな球の外から壁まで、大きな球の外）で確かめる
Uf = lambda ch, lo, hi: sp.integrate(e0 / 2 * (kc * ch / s**2) ** 2 * 4 * pi * s**2, (s, lo, hi))
W1 = Uf(q, r, R) + Uf(Q + q, R, sp.oo) - Uf(q, r, sp.oo) - Uf(Q, R, sp.oo)
check("標準1 (3) 運ぶ仕事 = 電場のエネルギーの差 = qQ/(4πε0R)", eq(W1, kc * q * Q / R))
check("標準1 (3) 目安に達する V = 4.5e5 V、405回目", close(3.0e6 * 0.15, 4.5e5) and round(4.5e5 / 1.0e4 * 9) == 405 and close(4.5e5 / 1.0e4 * 9, 405))
N = 405
check("標準1 (3) 仕事の合計 N(N−1)q²/(8πε0R) は、たまったエネルギー (Nq)²/(8πε0R) の 404/405", Fr(sum(2 * (i - 1) for i in range(1, N + 1)), N * N) == Fr(404, 405))
q1 = 0.15 / 9 * 1.0e4 / KE
QN = 0.15 * 4.5e5 / KE
check("標準1 確かめ 1回分 1.85e-8 C、405回後 7.5e-6 C（1回分の405倍も）、エネルギー 1.7 J", sig(q1, 3, 1.85e-8) and sig(QN, 2, 7.5e-6) and close(405 * q1, QN) and sig(QN * 4.5e5 / 2, 2, 1.7))
check("標準1 確かめ r ≪ R、n ≪ R/r で 1 − k^n ≈ n r/R（R/r = 1000、n = 10 で 1% 以内）", close(1 - (1000 / 1001) ** 10, 10 / 1000, 1e-2))
rod = [(0.38 + t * (-0.594 - 0.38), 1.75 + t * (-0.126 - 1.75)) for t in np.linspace(0, 1, 2001)]
check("標準1 図1(b) 柄は壁の厚さ（1.0〜1.12）のところで穴（±17°）の中を通り、小さな球（直径0.46）は穴の幅より小さい", all(abs(math.degrees(math.atan2(px, py))) < 15 for px, py in rod if 1.0 <= math.hypot(px, py) <= 1.12) and 0.46 < 2 * math.sin(math.radians(17)))
check("標準1 誤り1 表面積の比で分けると行き先 qR²/r²、R = 9r でポテンシャル 9V0", eq(q * R**2 / r**2 * kc / R / (kc * q / r), R / r) and close((81 / 82) / (1 - 81 / 82), 81))
check("標準1 誤り2 1 − 0.90^21 ≈ 0.891、1 − 0.90^22 ≈ 0.902", sig(1 - 0.9**21, 3, 0.891) and sig(1 - 0.9**22, 3, 0.902))

# ══ 標準2　空洞の中の電荷 ═══════════════════════════════════════
def phi_cav(p, cc):  # R = 1、q = 1、4πε0 = 1
    return 1 / np.linalg.norm(p - np.array([0, 0, cc])) - (1 / cc) / np.linalg.norm(p - np.array([0, 0, 1 / cc]))


def wall_pt(t):
    return np.array([math.sin(t), 0, math.cos(t)])


check("標準2 (1) 壁の上のどこでもポテンシャルが0（c = 0.1〜0.9、13方向）", all(abs(phi_cav(wall_pt(t), cc)) < 1e-12 for cc in (0.1, 0.4, 0.9) for t in np.linspace(0, math.pi, 13)))
check("標準2 (1) 像の位置 R²/c は空洞の外（c < R）、ℓ2 = (R/c)ℓ1", 1 / 0.4 > 1 and all(close(np.linalg.norm(wall_pt(t) - np.array([0, 0, 2.5])), 2.5 * np.linalg.norm(wall_pt(t) - np.array([0, 0, 0.4]))) for t in (0.3, 1.2, 2.8)))


def sigma_cav(t, cc, dr=1e-5):  # 4πσ（ε0 = 1/4π）：空洞へ向かう電場 = 内側へ進んだときの −dφ/dn
    return (phi_cav(wall_pt(t), cc) - phi_cav((1 - dr) * wall_pt(t), cc)) / dr


def sig_exact(cc, near):
    return -(1 + cc) / (1 - cc) ** 2 if near else -(1 - cc) / (1 + cc) ** 2


check("標準2 (2) σ近 = −q(R+c)/(4πR(R−c)²)、σ遠 = −q(R−c)/(4πR(R+c)²)（差分と一致）", close(sigma_cav(0, 0.4), sig_exact(0.4, True), 1e-3) and close(sigma_cav(math.pi, 0.4), sig_exact(0.4, False), 1e-3))
check("標準2 (2) 比 ((R+c)/(R−c))³、c = 0.40R で 343/27 ≈ 12.7", close(sig_exact(0.4, True) / sig_exact(0.4, False), Fr(343, 27)) and sig(343 / 27, 3, 12.7))
# 壁の面電荷を足し合わせた合計と、q が受ける力（像を使わず、面電荷のクーロン力を積分）
cc = 0.4
sg = lambda t: -(1 - cc**2) / (4 * math.pi * (1 + cc**2 - 2 * cc * math.cos(t)) ** 1.5)
check("標準2 壁の面電荷密度の式（軸の外も）が差分と一致し、合計が −q", all(close(4 * math.pi * sg(t), sigma_cav(t, cc), 1e-3) for t in (0.5, 1.5, 2.5)) and close(quad(lambda t: sg(t) * 2 * math.pi * math.sin(t), 0, math.pi)[0], -1, 1e-8))
Fz = quad(lambda t: sg(t) * 2 * math.pi * math.sin(t) * (cc - math.cos(t)) / (1 + cc**2 - 2 * cc * math.cos(t)) ** 1.5, 0, math.pi)[0]
check("標準2 (3) 壁の面電荷から直接足した力 = R c/(R²−c²)²（近い壁へ向かう +）、c = 0.40R で 0.567", close(Fz, cc / (1 - cc**2) ** 2, 1e-7) and Fz > 0 and sig(Fz, 3, 0.567) and sig(2.5 / 2.1**2, 3, 0.567) and close(2.5 - 0.4, 2.1))
Fc = q**2 * R * c * kc / (R**2 - c**2) ** 2
check("標準2 (3) c が小さいとき F ≈ q²c/(4πε0R³)", eq(sp.limit(Fc / c, c, 0), kc * q**2 / R**3))
dl = sp.symbols("delta", positive=True)
check("標準2 確かめ 壁に近いとき F → q²/(16πε0δ²)、c = 0 で σ = −q/(4πR²)", eq(sp.limit(Fc.subs(c, R - dl) * dl**2, dl, 0), q**2 / (16 * pi * e0)) and sig_exact(0, True) == sig_exact(0, False) == -1)
check("標準2 (4) 一様な −q の球面のままなら、中の電荷は力を受けない", abs(quad(lambda t: -0.5 * math.sin(t) * (cc - math.cos(t)) / (1 + cc**2 - 2 * cc * math.cos(t)) ** 1.5, 0, math.pi)[0]) < 1e-10)
check("標準2 もう一歩 U = −q²R/(8πε0(R²−c²)) で −dU/dc = F、q×像のポテンシャルの半分", eq(-sp.diff(-q**2 * R / (8 * pi * e0 * (R**2 - c**2)), c), Fc) and eq(q * (-q * R / c) * kc / (R**2 / c - c) / 2, -q**2 * R / (8 * pi * e0 * (R**2 - c**2))))
check("標準2 誤り1 像を −qc/R とすると、いちばん近い壁の点に q だけの 1 − c²/R² 倍（0.84倍）が残る", close((1 / (1 - cc) - cc / (1 / cc - 1)) * (1 - cc), 0.84))
check("標準2 誤り2 q の電場だけなら比 (7/3)² ≈ 5.4 で、合計は −q（気づけない）", sig((7 / 3) ** 2, 2, 5.4) and close(quad(lambda t: -(1 - cc * math.cos(t)) / (1 + cc**2 - 2 * cc * math.cos(t)) ** 1.5 / 2 * math.sin(t), 0, math.pi)[0], -1, 1e-8))

# ══ 標準3　帯電した水滴 ════════════════════════════════════════
Ue = sp.integrate(e0 / 2 * (kc * Q / s**2) ** 2 * 4 * pi * s**2, (s, R, sp.oo))
check("標準3 (1) U電 = Q²/(8πε0R)（電場のエネルギーの積分）", eq(Ue, Q**2 / (8 * pi * e0 * R)))
Us = 4 * pi * R**2 * gam
drop = lambda QQ_, RR_: 4 * pi * RR_**2 * gam + QQ_**2 / (8 * pi * e0 * RR_)
two = 2 * drop(Q / 2, R * 2 ** Rat(-1, 3))
check("標準3 (1) 2つの和 = 2^{1/3}U表 + 2^{−2/3}U電", eq(two, 2 ** Rat(1, 3) * Us + 2 ** Rat(-2, 3) * Ue))
x0 = (2 ** (1 / 3) - 1) / (1 - 2 ** (-2 / 3))
check("標準3 (1) 境目 U電/U表 ≈ 0.70（0.26/0.37 も本当の値も）、2^{1/3} = 1.26、2^{−2/3} = 0.63", sig(x0, 2, 0.70) and sig(0.26 / 0.37, 2, 0.70) and sig(2 ** (1 / 3), 3, 1.26) and sig(2 ** (-2 / 3), 2, 0.63))
check("標準3 (1) U電/U表 = Q²/(32π²ε0γR³)", eq(Ue / Us, Q**2 / (32 * pi**2 * e0 * gam * R**3)))
nd = n * drop(Q / n, R * n ** Rat(-1, 3))
check("標準3 (2) n 個の和 = n^{1/3}U表 + n^{−2/3}U電", eq(sp.powsimp(sp.expand(nd)), n ** Rat(1, 3) * Us + n ** Rat(-2, 3) * Ue))
for xx in (0.9, 3.0, 20.0):
    res = minimize_scalar(lambda t: t ** (1 / 3) + xx * t ** (-2 / 3), bounds=(0.1, 200), method="bounded", options={"xatol": 1e-10})
    check(f"標準3 (2) U電/U表 = {xx} で、和が最小の n = 2U電/U表 = {2 * xx}、小さな水滴の比は 1/2", close(res.x, 2 * xx, 1e-5) and close(xx / res.x, 0.5, 1e-5))
Q3 = math.sqrt(0.70 * 32 * math.pi**2 * EPS0 * 0.073 * 1e-9)
check("標準3 (3) 32π² ≈ 316、Q² ≈ 1.43e-19、Q ≈ 3.8e-10 C、E ≈ 3.4e6 V/m（目安の約1.1倍）", sig(32 * math.pi**2, 3, 316) and sig(0.70 * 316 * EPS0 * 0.073 * 1e-9, 3, 1.43e-19) and sig(Q3, 2, 3.8e-10) and sig(KE * Q3 / 1e-6, 2, 3.4e6) and sig(KE * 3.8e-10 / 1e-6, 2, 3.4e6) and sig(KE * Q3 / 1e-6 / 3e6, 2, 1.1))
# (4) ふれ合う2つの一様な球面：組のエネルギーを、一方の球面の上の平均ポテンシャルから数値で
Rp = 2 ** (-1 / 3)
pair = 0.25 * quad(lambda t: 0.5 * math.sin(t) / math.sqrt(Rp**2 + 4 * Rp**2 - 4 * Rp**2 * math.cos(t)), 0, math.pi)[0]  # Q²/(4πε0R)
check("標準3 (4) 組のエネルギー = 2^{1/3}/4 U電 ≈ 0.315 U電（球面の上で積分）", close(pair / 0.5, 2 ** (1 / 3) / 4, 1e-9) and sig(pair / 0.5, 3, 0.315))
touch = 2 ** (1 / 3) + (2 ** (-2 / 3) + pair / 0.5) * x0
check("標準3 (4) ふれ合う形は、もとより 0.22 U表 だけ高い", sig(touch - (1 + x0), 2, 0.22) and sig(0.315 * 0.70, 2, 0.22))
check("標準3 確かめ 境目で n = 2×0.70 = 1.4（1と2のあいだ）、n = 1 と 2 の和が等しい", sig(2 * x0, 2, 1.4) and close(1 + x0, 2 ** (1 / 3) + 2 ** (-2 / 3) * x0))
check("標準3 誤り1 一様な球の式では U電 が 6/5 倍、電荷は √(5/6) ≈ 0.91 倍", eq(3 * Q**2 / (20 * pi * e0 * R) / Ue, Rat(6, 5)) and sig(math.sqrt(5 / 6), 2, 0.91))
check("標準3 誤り2 半径を R/2 とすると、2つ分の表面のエネルギーは U表/2、体積は合計 1/4", eq(2 * Us.subs(R, R / 2), Us / 2))
# もう一歩 U電/U表 = 2 で山がなくなる：小さな変形（l = 2）のエネルギーの2次の係数 ∝ 2U表 − U電（知られている結果）を、回転楕円体で確かめる
def spheroid(e, xx):  # 体積一定、のびた回転楕円体。戻り値は (表面 + 静電)/U表
    al = (1 - e * e) ** (-1 / 3)
    be = al * math.sqrt(1 - e * e)
    S = 2 * math.pi * be**2 * (1 + al / (be * e) * math.asin(e)) / (4 * math.pi)
    C = al * e / math.atanh(e)
    return S + xx / C
check("標準3 もう一歩 少しのびた形は、U電/U表 = 1.9 なら球より高く、2.1 なら低い", spheroid(0.2, 1.9) > 2.9 and spheroid(0.2, 2.1) < 3.1)

# ══ 標準4　引き合う板とばね ═══════════════════════════════════
Fel = e0 / 2 * (V / (d - x)) ** 2 * A
Cx = e0 * A / (d - x)
check("標準4 (1) 面積あたりの力 ε0E²/2 と、仮想仕事 (V²/2)dC/dx が一致", eq(Fel, V**2 / 2 * sp.diff(Cx, x)))
V2 = 2 * k * x * (d - x) ** 2 / (e0 * A)
check("標準4 (1) つり合い V² = 2kx(d−x)²/(ε0A)、x(d−x)² の微分 = (d−x)(d−3x)", eq(Fel.subs(V, sp.sqrt(V2)), k * x) and eq(sp.diff(x * (d - x) ** 2, x), (d - x) * (d - 3 * x)))
check("標準4 (1) x = d/3 で Vc² = 8kd³/(27ε0A)", eq(V2.subs(x, d / 3), 8 * k * d**3 / (27 * e0 * A)))
W4 = k * x**2 / 2 - e0 * A * V**2 / (2 * (d - x))
check("標準4 (2) −dW/dx = −kx + ε0AV²/(2(d−x)²)、2階微分はつり合いで k(d−3x)/(d−x)", eq(-sp.diff(W4, x), -k * x + Fel) and eq(sp.diff(W4, x, 2).subs(V, sp.sqrt(V2)), k * (d - 3 * x) / (d - x)))
check("標準4 (2) 静電エネルギーと電池の変化の和 V²dC/2 − V²dC = −V²dC/2 が W の2項目の変化", eq(sp.diff(-Cx * V**2 / 2, x), sp.diff(Cx * V**2 / 2, x) - V**2 * sp.diff(Cx, x)))
ff = lambda u: 6.75 * u * (1 - u) ** 2
u1, u2 = brentq(lambda u: ff(u) - 0.75, 0, 1 / 3), brentq(lambda u: ff(u) - 0.75, 1 / 3, 1)
check("標準4 図2 0.75Vc² のつり合いは x ≈ 0.156d（0.16d）と 0.551d（0.55d）", sig(u1, 3, 0.156) and sig(u2, 3, 0.551))
gg = lambda v, u: 0.5 * u * u - 4 / 27 * v * u / (1 - u)
check("標準4 図2 (b) W(x)−W(0) = kd²[ξ²/2 − (4/27)(V²/Vc²)ξ/(1−ξ)]", eq((W4 - W4.subs(x, 0)).subs(V, sp.sqrt(m * 8 * k * d**3 / (27 * e0 * A))), k * d**2 * ((x / d) ** 2 / 2 - Rat(4, 27) * m * (x / d) / (1 - x / d))))
check("標準4 図2 (b) 0.75Vc² は谷 0.156・山 0.551、1.3Vc² は減り続ける", gg(0.75, u1) < min(gg(0.75, u1 - 0.02), gg(0.75, u1 + 0.02)) and gg(0.75, u2) > max(gg(0.75, u2 - 0.02), gg(0.75, u2 + 0.02)) and all(np.diff([gg(1.3, u) for u in np.linspace(0, 0.9, 200)]) < 0))
check("標準4 (3) 電荷一定の力 Q²/(2ε0A) は x によらず、つり合い x = Q²/(2ε0Ak)", eq(-sp.diff(Q**2 * (d - x) / (2 * e0 * A), x), Q**2 / (2 * e0 * A)) and eq(sp.diff(k * x**2 / 2 + Q**2 * (d - x) / (2 * e0 * A), x, 2), k))
Vc2 = 8 * 1.0 * (3.0e-6) ** 3 / (27 * EPS0 * 1.0e-8)
check("標準4 (4) 2.16e-16/2.39e-18 ≈ 90、Vc ≈ 9.5 V、√90 ≈ 9.5", sig(8 * 27e-18, 3, 2.16e-16) and sig(27 * EPS0 * 1e-8, 3, 2.39e-18) and sig(Vc2, 2, 90) and sig(math.sqrt(Vc2), 2, 9.5) and sig(math.sqrt(90), 2, 9.5))
check("標準4 確かめ Vc で電気の力も ばねの力も 1.0e-6 N（間隔 2.0 μm）", sig(8.85e-20 * 90 / (2 * (2.0e-6) ** 2), 2, 1.0e-6) and close(1.0 * 1.0e-6, 1.0e-6))
check("標準4 確かめ V が小さいとき x ≈ ε0AV²/(2kd²)", eq(sp.limit(V2 / x, x, 0), 2 * k * d**2 / (e0 * A)))
check("標準4 誤り1 力を QV/(d−x) とすると2倍、Vc は 1/√2 倍の約 6.7 V", eq(Cx * V * V / (d - x) / Fel, 2) and sig(math.sqrt(Vc2 / 2), 2, 6.7))

# ══ 標準5　地面の上の長い電線 ═══════════════════════════════════
xr = sp.symbols("x_r", real=True)
phi5 = lam / (2 * pi * e0) * sp.log(sp.sqrt(xr**2 + (z + h) ** 2) / sp.sqrt(xr**2 + (z - h) ** 2))
check("標準5 (1) 地面の上で φ = 0、ラプラス方程式を満たす", eq(phi5.subs(z, 0), 0) and sp.simplify(sp.diff(phi5, xr, 2) + sp.diff(phi5, z, 2)) == 0)
sg5 = sp.simplify(-e0 * sp.diff(phi5, z).subs(z, 0))
check("標準5 (2) σ = −λh/(π(x²+h²))、合計 −λ、|x| < h に半分", eq(sg5, -lam * h / (pi * (xr**2 + h**2))) and eq(sp.integrate(sg5, (xr, -sp.oo, sp.oo)), -lam) and eq(sp.integrate(sg5, (xr, -h, h)), -lam / 2))
aw, hh = 1e-3, 1.0
vals = [math.log(math.hypot(aw * math.cos(t), 2 * hh + aw * math.sin(t)) / aw) for t in np.linspace(0, 2 * math.pi, 50)]
check("標準5 (1) 導線の表面のポテンシャルは、どこでもほぼ ln(2h/a)（a/h = 1/1000 で 0.01% 以内）", all(close(v, math.log(2 * hh / aw), 1e-4) for v in vals))
C5 = 2 * pi * e0 / sp.log(2 * h / a)
check("標準5 (3) 像からの力 λ²/(4πε0h) = −(V²/2)dC/dh", eq(-(lam / (2 * pi * e0) * sp.log(2 * h / a)) ** 2 / 2 * sp.diff(C5, h), lam**2 / (4 * pi * e0 * h)))
# 地面の電荷が導線を引く力を直接積分
check("標準5 (3) 地面の面電荷が導線を引く力を直接足しても λ²/(4πε0h)", eq(sp.integrate(-sg5 * lam / (2 * pi * e0) * h / (xr**2 + h**2), (xr, -sp.oo, sp.oo)), lam**2 / (4 * pi * e0 * h)))
L5 = 0.693 + 3 * 2.303
check("標準5 (4) ln 2000 ≈ 7.60、C ≈ 7.3 pF/m", sig(L5, 3, 7.60) and sig(math.log(2000), 3, 7.60) and sig(2 * math.pi * EPS0 / 7.60, 2, 7.3e-12))
check("標準5 (4) 地面 2.6e3 V/m、導線の表面 1.3e6 V/m、比 h/(2a) = 500", sig(2e5 / (10 * 7.60), 2, 2.6e3) and sig(1e5 / (0.010 * 7.60), 2, 1.3e6) and close((1e5 / 0.010) / (2e5 / 10), 500))
check("標準5 確かめ h = 100 m で静電容量は約 0.77 倍、像の電場は表面の a/(2h) = 1/2000", sig(math.log(2000) / math.log(20000), 2, 0.77) and close(0.010 / 20, 1 / 2000))
check("標準5 誤り1 ln(h/a) では約 8.0 pF/m で、力は同じになる", sig(2 * math.pi * EPS0 / math.log(1000), 2, 8.0e-12) and eq(sp.diff(sp.log(h / a), h), sp.diff(sp.log(2 * h / a), h)))
check("標準5 誤り3 2V で割ると約 3.7 pF/m", sig(math.pi * EPS0 / 7.60, 2, 3.7e-12))

# ══ 標準6　強い電場は、金属の壁を下げる ═══════════════════════════
z1s = sp.sqrt(ee / (16 * pi * e0 * E0))
U6 = -ee**2 / (16 * pi * e0 * z) - ee * E0 * z
check("標準6 (1) −dU/dz = −（像 +e、距離 2z のクーロン力）+ eE0、1つ目の項は (−e)×(像のポテンシャル) の半分", eq(-sp.diff(U6, z), -kc * ee**2 / (2 * z) ** 2 + ee * E0) and eq(-ee * kc * ee / (2 * z) / 2, -ee**2 / (16 * pi * e0 * z)))
check("標準6 (2) z1 で傾き0、U(z1) = −2eE0z1 = −e√(eE0/(4πε0))", eq(sp.diff(U6, z).subs(z, z1s), 0) and eq(U6.subs(z, z1s), -2 * ee * E0 * z1s) and eq(U6.subs(z, z1s), -ee * sp.sqrt(ee * E0 / (4 * pi * e0))))
u6 = lambda zz, F: -0.36 / zz - F * zz
res = minimize_scalar(lambda t: -u6(t, 1.0), bounds=(0.1, 3), method="bounded", options={"xatol": 1e-10})
check("標準6 (3) z1 = 0.60 nm、ΔW = 1.2 eV（数値で山を探す）", close(res.x, 0.60, 1e-5) and close(res.fun, 1.2, 1e-9))
check("標準6 e²/(4πε0) = 1.44 eV·nm、1.0e9 V/m = 1.0 V/nm", sig(KE * QE * 1e9, 3, 1.44) and close(1.0e9 * 1e-9, 1.0))
check("標準6 (1) 外からの電場の分は z = 0 で0（像の項を除いた残り）で、傾きは −eE0", eq((U6 + ee**2 / (16 * pi * e0 * z)).subs(z, 0), 0) and eq(sp.diff(U6 + ee**2 / (16 * pi * e0 * z), z), -ee * E0))
check("標準6 (3) 針の V = E0R = 100 V", close(1.0e9 * 100e-9, 100))
need = [aa * math.log((aa + math.sqrt(aa * aa - aa * 1e-7)) ** 2 / (aa * 1e-7)) / (2 * math.sqrt(aa * aa - aa * 1e-7)) for aa in (1e-4, 1e-3, 1e-2)]
check("標準6 (3) 実際の針は数倍：先の曲がりの半径 100 nm、半分の長さ 0.1〜10 mm の細長い回転楕円体の導体では、E0R の約 4〜6.5 倍", sig(need[0], 1, 4) and sig(need[1], 2, 5.3) and 6.4 < need[2] < 6.5)
F6 = 4.5**2 / 1.44
check("標準6 (4) eE0 ≈ 14 eV/nm、E0 ≈ 1.4e10 V/m、z1 = 0.16 nm、そこで U = −4.5 eV", sig(F6, 2, 14) and sig(F6 * 1e9, 2, 1.4e10) and close(0.72 / 4.5, 0.16) and close(math.sqrt(0.36 / F6), 0.16) and close(u6(0.16, F6), -4.5))
check("標準6 確かめ U(0.50) = −1.22、U(0.72) = −1.22 eV", close(u6(0.50, 1.0), -1.22) and close(u6(0.72, 1.0), -1.22))
check("標準6 誤り1 半分にしないと z1 ≈ 0.85 nm、ΔW ≈ 1.7 eV（√2 倍）", sig(math.sqrt(0.72), 2, 0.85) and sig(2 * math.sqrt(0.72), 2, 1.7) and close(2 * math.sqrt(0.72) / 1.2, math.sqrt(2)))

# ══ 標準7　外の電場の中の4重極 ═══════════════════════════════════
rng = np.random.default_rng(18)
# 全電荷・双極子が0の、対称性のない電荷の集まり（8個）を作り、直接の和と (1/6)ΣQ∂∂φ をくらべる
pos = rng.normal(size=(8, 3))
M7 = np.vstack([np.ones(8), pos.T])
chg = np.linalg.svd(M7)[2][4:].T @ np.array([0.7, -0.4, 0.9, 0.3])
ion = np.array([0.6, -0.5, 1.1]) * 1.0
sc = 1e-3
direct = sum(cq / np.linalg.norm(sc * p - ion) for cq, p in zip(chg, pos))
Qjk = sum(cq * (3 * np.outer(p, p) - p @ p * np.eye(3)) for cq, p in zip(chg, pos)) * sc**2
L7 = np.linalg.norm(ion)
Hs = 3 * np.outer(ion, ion) / L7**5 - np.eye(3) / L7**3
check("標準7 (1) でたらめな集まり（全電荷・双極子0）で U ≈ (1/6)ΣQ_jk∂_j∂_kφ", abs(chg.sum()) < 1e-10 and np.allclose(chg @ pos, 0, atol=1e-10) and close(direct, (Qjk * Hs).sum() / 6, 2e-2))
check("標準7 (1) Σq x_j x_k = Q_jk/3 + (Σq r²)δ_jk/3、∇²φ = 0（対角の和が0）", np.allclose(sum(cq * np.outer(p, p) for cq, p in zip(chg, pos)) * sc**2, Qjk / 3 + np.eye(3) * sum(cq * p @ p for cq, p in zip(chg, pos)) * sc**2 / 3) and abs(np.trace(Hs)) < 1e-12)
al, Q0, qi = sp.symbols("alpha Q_0 q_i", real=True)
X_, Y_, Z_ = sp.symbols("X_ Y_ Z_", real=True)
f7 = 1 / sp.sqrt((X_ - r * sp.sin(al)) ** 2 + Y_**2 + (Z_ - r * sp.cos(al)) ** 2)
H7 = [sp.diff(f7, w, 2).subs({X_: 0, Y_: 0, Z_: 0}) for w in (X_, Y_, Z_)]
check("標準7 (2) ∂²(1/ℓ)/∂z² = (3cos²α − 1)/r³、3つの2階微分の和は0", eq(sp.trigsimp(H7[2] - (3 * sp.cos(al) ** 2 - 1) / r**3), 0) and sp.simplify(sum(H7)) == 0)
Uq = sp.simplify(qi * kc * Q0 / 6 * (H7[2] - H7[0] / 2 - H7[1] / 2))
check("標準7 (2) U = q'Q0(3cos²α−1)/(16πε0r³)、q'φ4 とも一致", eq(sp.trigsimp(Uq - qi * Q0 * (3 * sp.cos(al) ** 2 - 1) / (16 * pi * e0 * r**3)), 0) and eq(sp.trigsimp(qi * kc / (2 * r**3) * (Q0 * sp.cos(al) ** 2 - Q0 / 2 * sp.sin(al) ** 2) - Uq), 0))
u7 = KE * (-2.9e-39) / (4 * (0.40e-9) ** 3)
check("標準7 (3) −2.61e-29/2.56e-28 ≈ −0.102 V、軸 −0.20 eV、真横 +0.10 eV、差 0.31 eV", sig(KE * -2.9e-39, 3, -2.61e-29) and sig(4 * 0.4**3 * 1e-27, 3, 2.56e-28) and sig(u7, 3, -0.102) and sig(2 * u7, 2, -0.20) and sig(-u7, 2, 0.10) and sig(-3 * u7, 2, 0.31))
q17 = 2.9e-39 / (4 * 0.116e-9**2)
axis7 = KE * q17 * (2 / 0.40e-9 - 1 / (0.40e-9 - 0.116e-9) - 1 / (0.40e-9 + 0.116e-9))
side7 = KE * q17 * (2 / 0.40e-9 - 2 / math.hypot(0.40e-9, 0.116e-9))
check("標準7 確かめ q1 ≈ 0.34e、3つの点電荷を直接足して 軸 −0.22 eV、真横 +0.096 eV、(0.116/0.40)² ≈ 0.084", sig(q17 / QE, 2, 0.34) and sig(axis7, 2, -0.22) and sig(side7, 2, 0.096) and sig((0.116 / 0.40) ** 2, 2, 0.084))
check("標準7 確かめ ずれは1割ほど（軸 9%、真横 6%）", 0.05 < axis7 / (2 * u7) - 1 < 0.12 and 0.04 < 1 - side7 / (-u7) < 0.12)
check("標準7 誤り 半分 −0.10、Qxx = Qyy = 0 で 2/3 倍 −0.14、3倍 −0.61 eV", sig(u7, 2, -0.10) and sig(2 * u7 * 2 / 3, 2, -0.14) and sig(6 * u7, 2, -0.61) and eq((Q0 / 6) / (Q0 / 4), Rat(2, 3)))

# ══ 標準8　小さな金属の球を引きよせる ═════════════════════════════
F8 = -(q**2 * R) * kc / a * (a**2 / (a**2 - R**2) ** 2 - 1 / a**2)
lead = sp.limit(F8 / R**3, R, 0)
check("標準8 (1) R/a の最初の項 −q²R³/(2πε0a⁵)", eq(lead * R**3, -q**2 * R**3 / (2 * pi * e0 * a**5)))
im = lambda aa, RR: (-RR / aa) / (aa - RR**2 / aa) ** 2 + (RR / aa) / aa**2
check("標準8 与えた式は、2つの像（−qR/a と +qR/a）からのクーロン力の和", close(im(3.0, 0.7), float(F8.subs({q: 1, R: 0.7, a: 3.0, e0: 1 / (4 * math.pi)}))))
E8 = kc * q / a**2
p8 = 4 * pi * e0 * R**3 * E8
check("標準8 (2) p dE/da = 2πε0R³ d(E²)/da = (1) の力", eq(p8 * sp.diff(E8, a), lead * R**3) and eq(2 * pi * e0 * R**3 * sp.diff(E8**2, a), lead * R**3))
check("標準8 (3) U = −2πε0R³E² = −pE/2 で −dU/da = 力、−pE からは2倍", eq(-sp.diff(-p8 * E8 / 2, a), lead * R**3) and eq(-sp.diff(-p8 * E8, a), 2 * lead * R**3))
# 双極子を作るエネルギー +pE/2：極に寄った電荷 σ = 3ε0E cosθ の自分のエネルギー
th = sp.symbols("theta", positive=True)
Es = sp.symbols("E_s", positive=True)
self_ = sp.integrate((3 * e0 * Es * sp.cos(th)) * (Es * R * sp.cos(th)) / 2 * 2 * pi * R**2 * sp.sin(th), (th, 0, pi))
check("標準8 (3) 電荷を引き離して双極子を作るエネルギーは +pE/2", eq(self_, (4 * pi * e0 * R**3 * Es) * Es / 2))
a5s = 3 * q**2 / (8 * pi**2 * e0 * rho * g)
check("標準8 (4) a⁵ = 3q²/(8π²ε0ρg)、R によらない", eq(q**2 * R**3 / (2 * pi * e0 * a5s), Rat(4, 3) * pi * R**3 * rho * g))
a5 = 3 * KE * (7.5e-8) ** 2 / (2 * math.pi * 1.0e2 * 9.8)
check("標準8 (4) a⁵ ≈ 2.46e-8 m⁵ = 246 cm⁵、a ≈ 3.0 cm（3⁵ = 243）", sig(a5, 3, 2.46e-8) and sig(a5 * 1e10, 3, 246) and sig(a5**0.2, 2, 3.0e-2) and 3**5 == 243)
E8n = KE * 7.5e-8 / 0.030**2
check("標準8 (4) E ≈ 7.5e5 V/m、3E ≈ 2.2e6 V/m < 3e6（丸める前の a でも）", sig(E8n, 2, 7.5e5) and sig(3 * E8n, 2, 2.2e6) and 3 * E8n < 3e6 and sig(3 * KE * 7.5e-8 / a5**0.4, 2, 2.2e6))
rat8 = im(1.0, 1 / 15) / (-2 * (1 / 15) ** 3)
check("標準8 確かめ R = 2.0 mm、a = 3.0 cm で R/a = 1/15、展開前の式は近似の約1.007倍", close(2.0 / 30, 1 / 15) and sig(rat8, 4, 1.007))
check("標準8 誤り1 力が2倍なら約 3.5 cm", sig((2 * a5) ** 0.2, 2, 3.5e-2))
check("標準8 誤り2 接地した球の像だけなら、最初の項は −q²R/(4πε0a³)", eq(sp.limit(-(q**2 * R * a) * kc / (a**2 - R**2) ** 2 / R, R, 0), -kc * q**2 / a**3))

# ══ 標準9　ほこりの舞う箱 ═══════════════════════════════════════
# (1) 一様な電荷の中の、球対称でないポテンシャル φ = −ρ(x²+2y²+3z²)/(12ε0)+… で、球面の平均を直接計算
u_, v_ = sp.symbols("u_ v_", real=True)
r1 = sp.symbols("r_1", positive=True)
cx, cy, cz = Rat(1, 3), Rat(-1, 2), Rat(2, 5)
P9 = lambda X, Y, Z: -rho / (12 * e0) * (X**2 + 2 * Y**2 + 3 * Z**2) + X * Y - 2 * Z
pt9 = (cx + r1 * sp.sin(u_) * sp.cos(v_), cy + r1 * sp.sin(u_) * sp.sin(v_), cz + r1 * sp.cos(u_))
av9 = sp.integrate(sp.integrate(sp.expand(P9(*pt9)) * sp.sin(u_), (v_, 0, 2 * pi)), (u_, 0, pi)) / (4 * pi)
check("標準9 (1) 球面の平均 = φ(c) − ρr²/(6ε0)（球対称でない例で直接積分）", eq(sp.expand(av9), sp.expand(P9(cx, cy, cz) - rho * r1**2 / (6 * e0))))
X, Y, Z = sp.symbols("X Y Z", real=True)
six = sum(P9(X + i * h, Y, Z) + P9(X, Y + i * h, Z) + P9(X, Y, Z + i * h) for i in (1, -1)) / 6
check("標準9 (2) φ = (6つのとなりの平均) + ρh²/(6ε0)（2次式では差なし）", eq(six + rho * h**2 / (6 * e0), P9(X, Y, Z)))
# (3) 対称性を使わず、27元の連立方程式を分数で解く
pts = [(i, j, l) for i in (-1, 0, 1) for j in (-1, 0, 1) for l in (-1, 0, 1)]
idx = {p: i for i, p in enumerate(pts)}
M9 = sp.zeros(27, 27)
for p, i in idx.items():
    M9[i, i] = 6
    for ax in range(3):
        for sgn in (1, -1):
            w = list(p)
            w[ax] += sgn
            if tuple(w) in idx:
                M9[i, idx[tuple(w)]] = -1
sol9 = M9.LUsolve(sp.ones(27, 1))
want = [Rat(14, 17), Rat(67, 102), Rat(9, 17), Rat(22, 51)]
check("標準9 (3) 27元の連立方程式の解は4種類で、14/17、67/102、9/17、22/51", all(sol9[i] == want[sum(map(abs, p))] for p, i in idx.items()))
check("標準9 (3) 点の数 1・6・12・8", [sum(1 for p in pts if sum(map(abs, p)) == j) for j in range(4)] == [1, 6, 12, 8])
p0, p1, p2, p3 = want
check("標準9 (3) 途中の式 5φ1 = 4φ2 + 7/6、2φ3 = φ2 + 1/3、5φ2 = 2φ1 + 4/3、25φ2 = 8φ2 + 9", 5 * p1 == 4 * p2 + Rat(7, 6) and 2 * p3 == p2 + Rat(1, 3) and 5 * p2 == 2 * p1 + Rat(4, 3) and 25 * p2 == 8 * p2 + 9)
unit9 = 1.0e-7 / EPS0
check("標準9 (3) 単位 1.13e4 V、中心 9.3e3 V", sig(unit9, 3, 1.13e4) and sig(14 / 17 * unit9, 2, 9.3e3))
check("標準9 (4) 下限 (2h)²/6 = 2/3 ≈ 0.67、約 7.5e3 V、14/17 ≈ 0.82 > 2/3", Rat(4, 6) == Rat(2, 3) and sig(2 / 3 * unit9, 2, 7.5e3) and sig(14 / 17, 2, 0.82) and p0 > Rat(2, 3))
check("標準9 確かめ 6φ1 + 24φ2 + 24φ3 = 67/17 + 216/17 + 176/17 = 27", 6 * p1 == Rat(67, 17) and 24 * p2 == Rat(216, 17) and 24 * p3 == Rat(176, 17) and 6 * p1 + 24 * p2 + 24 * p3 == 27)
exact = 16 * sum((-1) ** ((i + j + l - 3) // 2) * 64 / (math.pi**5 * i * j * l * (i * i + j * j + l * l)) for i in range(1, 80, 2) for j in range(1, 80, 2) for l in range(1, 80, 2))
check("標準9 もう一歩 細かい格子の行き先（級数）は 0.90 で、14/17 はそれより1割近く小さい（下限 2/3 より大きい）", sig(exact, 2, 0.90) and 0.07 < 1 - 14 / 17 / exact < 0.10 and exact > 2 / 3)
check("標準9 誤り1 符号を逆にすると中心は −9.3e3 V", sig(-14 / 17 * unit9, 2, -9.3e3))
f0, f1, f2, f3 = sp.symbols("f0:4")
t6 = Rat(1, 6)
check("標準9 誤り2 壁を数えずに内部のとなりだけで平均すると、4つの式に解がない", sp.solve([f0 - f1 - t6, f1 - (f0 + 4 * f2) / 5 - t6, f2 - (2 * f1 + 2 * f3) / 4 - t6, f3 - f2 - t6], [f0, f1, f2, f3]) == [])
g0, g1, g2 = sp.symbols("g0:3")
sq = sp.solve([4 * g0 - 4 * g1 - 1, 4 * g1 - g0 - 2 * g2 - 1, 4 * g2 - 2 * g1 - 1], [g0, g1, g2])
check("標準9 誤り3 平面の格子（4つのとなり）では中心 9/8、約 1.3e4 V", sq[g0] == Rat(9, 8) and sig(9 / 8 * unit9, 2, 1.3e4))

sys.exit(0 if ok_all else 1)
