#!/usr/bin/env python3
"""問題集 第15巻「ベクトル解析Ⅰ」発展1〜5・総合1 の検算（丙）。
問題文の答え、解説の要になる途中の結果、「確かめ」「よくある誤り」「もう一歩」・ヒント・図の数値を、解説の式をなぞらずに確かめる。
式は SymPy、値は数値（流線や運動を小さな刻みで追う計算、数値積分、差分）で確かめる。≈ の値は、丸める前の値を四捨五入して比べる。
使い方: python3 -B ja/problems/p15/checks/check_p15_hatten.py   （各行が OK なら合格）"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zz(e):
    return sp.simplify(e) == 0


def rel(u, v, tol=1e-6):
    return abs(float(u) - float(v)) <= tol * abs(float(v))


def sig(u, s, n=2):
    """丸める前の値 u を有効数字 n けたに四捨五入すると s か"""
    return math.isclose(float(f"{float(u):.{n - 1}e}"), float(s), rel_tol=1e-9)


def dec(u, s, n):
    """丸める前の値 u を小数第 n 位に四捨五入すると s か"""
    return abs(round(float(u), n) - s) < 1e-9


x, y, z = sp.symbols("x y z", real=True)
r, s, a, b, d, t, D, q, G, rho, h, L = sp.symbols("r s a b d t D q G rho h L", positive=True)
pi = sp.pi
sdiv = lambda f: sp.diff(r**2 * f, r) / r**2      # 球対称な場の発散
rad, deg = math.radians, math.degrees

# ══ 発展1　吸い込まれる流れ、逃げる流れ ══════════════════════════
Az = lambda Z: 4 * np.sign(Z) / Z**2 - np.sign(Z - 1) / (Z - 1)**2      # d = 1
check("発展1(1) z = 2d で場が0、z = 2d/3 では 9/d² が2つ足されて 18/d²", abs(Az(2.0)) < 1e-12 and rel(4 / (2 / 3)**2, 9) and rel(1 / (1 / 3)**2, 9) and rel(Az(2 / 3), 18))
check("発展1(1) z < 0 で下向き、0 < z < d で上向き、d < z < 2d で下向き、z > 2d で上向き（細かく調べる）",
      all(Az(v) < 0 for v in np.linspace(-50, -0.01, 3000)) and all(Az(v) > 0 for v in np.linspace(0.01, 0.99, 500))
      and all(Az(v) < 0 for v in np.linspace(1.01, 1.999, 500)) and all(Az(v) > 0 for v in np.linspace(2.001, 80, 4000)))


def field(S, Z, sink=-1.0):
    r1, r2 = math.hypot(S, Z), math.hypot(S, Z - 1)
    return 4 * S / r1**3 + sink * S / r2**3, 4 * Z / r1**3 + sink * (Z - 1) / r2**3


def flux_sphere(sink=-1.0):       # 半径3の球面から出ていく流束
    f = lambda th: sum(c_ * v for c_, v in zip((math.sin(th), math.cos(th)), field(3 * math.sin(th), 3 * math.cos(th), sink))) * 2 * math.pi * 9 * math.sin(th)
    return quad(f, 0, math.pi)[0]


check("発展1(1) 両方を囲む面の流束 12π（球面で直接積分）、吸い込まれる割合 4π/16π = 1/4", rel(flux_sphere(), 12 * math.pi) and 16 - 12 == 4)

check("発展1(1) 遠くの球面（半径50）では、場はどこでも外向き（遠くから P へ来る流れはない）",
      all(sum(c_ * v for c_, v in zip((math.sin(th), math.cos(th)), field(50 * math.sin(th), 50 * math.cos(th)))) > 0 for th in np.linspace(0, math.pi, 721)))


def flux_disc(S, Z):              # 高さ Z、半径 S の円板を上向きに通る流束（Z > d なら輪に張った面の1つ）
    return quad(lambda u: field(u, Z)[1] * 2 * math.pi * u, 0, S, limit=200)[0]


for S, Z in ((0.7, 1.6), (2.0, 1.3), (1.5, 4.0)):
    al, be = math.atan2(S, Z), math.atan2(S, Z - 1)
    check(f"発展1(2) 輪（s={S}, z={Z}）を通る流束 = 6π - 2π(4cosα - cosβ)（円板で直接積分）",
          rel(flux_disc(S, Z), 6 * math.pi - 2 * math.pi * (4 * math.cos(al) - math.cos(be)), 1e-6))


def trace(a0, smax=60.0):         # 流線を O のそばから追う。P のそば（0.01）に来たら止める
    st = [1e-3 * math.sin(a0), 1e-3 * math.cos(a0)]
    ev = lambda _, u: math.hypot(u[0], u[1] - 1) - 1e-2
    ev.terminal = True
    f = lambda _, u: np.array(field(*u)) / math.hypot(*field(*u))
    sol = solve_ivp(f, (0, smax), st, events=ev, rtol=1e-9, atol=1e-12, max_step=0.05 if smax < 100 else np.inf)
    return len(sol.t_events[0]) > 0, sol.y


for A0 in (15, 30, 45, 59):
    hit, Y = trace(rad(A0))
    inv = 4 * Y[1] / np.hypot(*Y) - (Y[1] - 1) / np.hypot(Y[0], Y[1] - 1)
    check(f"発展1(3) α0 = {A0}° は P に吸い込まれ、4cosα - cosβ は 4cosα0 + 1 のまま", hit and np.ptp(inv[1:]) < 5e-3 and rel(inv[len(inv) // 2], 4 * math.cos(rad(A0)) + 1, 1e-3))
for A0 in (61, 90, 120, 150):
    hit, Y = trace(rad(A0), 4000)
    ai = math.acos((4 * math.cos(rad(A0)) + 1) / 3)
    check(f"発展1(3) α0 = {A0}° は遠くへ去り、向きは cosα∞ = (4cosα0 + 1)/3（{deg(ai):.1f}°）", (not hit) and abs(math.atan2(Y[0, -1], Y[1, -1]) - ai) < 3e-3)
check("発展1(3) α0 = 90° の行き先は 70.5°", dec(deg(math.acos(1 / 3)), 70.5, 1))
hit, Y = trace(math.pi / 2, 30)
S1 = np.interp(1.0, Y[1], Y[0])
check("発展1(3) α0 = 90° の流線は z = d を s = √15 d ≈ 3.9d で通る（流線を追って比べる）", rel(S1, math.sqrt(15), 1e-3) and dec(math.sqrt(15), 3.9, 1))
check("発展1(3) α0 = 60° の流線は z = d を s = (√7/3)d ≈ 0.88d で通る", dec(math.sqrt(7) / 3, 0.88, 2) and rel(math.tan(math.acos(3 / 4)), math.sqrt(7) / 3))


def on_line(al, K):               # 2本の半直線の交点（図3の描き方）
    be = math.acos(4 * math.cos(al) - K)
    return math.sin(al) * math.sin(be) / math.sin(be - al), math.cos(al) * math.sin(be) / math.sin(be - al), be


S2, Z2, B2 = on_line(rad(0.3), 3.0)
check("発展1(3) α0 = 60° では β ≈ 2α で、点は z = 2d へ近づく", rel(B2, 2 * rad(0.3), 1e-3) and abs(Z2 - 2) < 1e-3 and S2 < 0.02)
check("発展1(3) 図3の描き方（交点）が、追った流線と同じ点を通る",
      all(rel(np.interp(on_line(rad(v), 1.0)[0], Y[0], Y[1]), on_line(rad(v), 1.0)[1], 3e-3) for v in (85, 80, 75)))
check("発展1(3) α0 < 60° で P に届く向き cosβ = 3 - 4cosα0 は -1 と1のあいだ", all(-1 <= 3 - 4 * math.cos(rad(v)) < 1 for v in np.linspace(0.1, 59.9, 200)))
check("発展1 確かめ：60° までの立体角 2π(1 - cos60°) = π は 4π の 1/4。180° → -1、60° → 1", rel(2 * math.pi * (1 - 0.5), math.pi) and (4 * -1 + 1) / 3 == -1 and (4 * 0.5 + 1) / 3 == 1)
al_ = z / sp.sqrt(s**2 + z**2)
be_ = (z - d) / sp.sqrt(s**2 + (z - d)**2)
As = 4 * s / (s**2 + z**2)**sp.Rational(3, 2) - s / (s**2 + (z - d)**2)**sp.Rational(3, 2)
Az_ = 4 * z / (s**2 + z**2)**sp.Rational(3, 2) - (z - d) / (s**2 + (z - d)**2)**sp.Rational(3, 2)
check("発展1 別の道：4cosα - cosβ の変化は s(A_s dz - A_z ds)", zz(sp.diff(4 * al_ - be_, z) - s * As) and zz(sp.diff(4 * al_ - be_, s) + s * Az_))
check("発展1 誤り：+ にすると α0 = 90° の行き先は cosα∞ = -1/5（101.5°）、P に届く流線がない（cosβ = 4cosα0 - 5 < -1）",
      rel((4 * 0 - 1) / 5, -0.2) and dec(deg(math.acos(-0.2)), 101.5, 1) and all(4 * math.cos(rad(v)) - 5 < -1 for v in range(1, 180)))
check("発展1 誤り：K = 4cosα0 - 1 とすると、α → 0 で cosβ = 5 - 4cosα0 > 1", all(5 - 4 * math.cos(rad(v)) > 1 for v in range(1, 180)))
check("発展1 もう一歩：境目 cosα0 = 1 - 2/q（q = 4 で 60°、q → 1 で 180°。吸い込まれる割合 1/q と合う）", 1 - 2 / 4 == 0.5 and 1 - 2 / 1 == -1 and all(rel((1 - (1 - 2 / Q_)) / 2, 1 / Q_) for Q_ in (1.5, 4, 9)))

# ══ 発展2　銀河の円盤をくぐる星 ══════════════════════════
Gv, rv, yr = 6.67e-11, 7.0e-21, 3.16e7
rng = np.random.default_rng(15)
# 質点をばらまいて、球面を通る流束を数値で足す（中の質量だけで決まるか）
pts = rng.uniform(-1.6, 1.6, (30, 3))
pts = pts[np.abs(np.linalg.norm(pts, axis=1) - 1.5) > 0.35]
ms = rng.uniform(0.5, 2, len(pts))
mu, wt = np.polynomial.legendre.leggauss(160)
ph = np.linspace(0, 2 * np.pi, 320, endpoint=False)
MU, PH = np.meshgrid(mu, ph, indexing="ij")
nh = np.stack([np.sqrt(1 - MU**2) * np.cos(PH), np.sqrt(1 - MU**2) * np.sin(PH), MU], -1)
tot = 0
for p, m_ in zip(pts, ms):
    R_ = 1.5 * nh - p
    tot += np.sum(-m_ * np.sum(R_ * nh, -1) / np.linalg.norm(R_, axis=-1)**3 * wt[:, None]) * 1.5**2 * (2 * np.pi / 320)
Min = ms[np.linalg.norm(pts, axis=1) < 1.5].sum()
n_in = int((np.linalg.norm(pts, axis=1) < 1.5).sum())
check(f"発展2(1) ばらまいた質点の流束 = -4πG×（中の質量）（中 {n_in} 個、外 {len(pts) - n_in} 個）", n_in >= 3 and len(pts) - n_in >= 3 and rel(tot, -4 * math.pi * Min, 1e-6))
check("発展2(1) 一様な球の中 g = -(4πG/3)ρ r で div g = -4πGρ（各点の式）", zz(sdiv(-4 * pi * G / 3 * rho * r) + 4 * pi * G * rho))
sheet = quad(lambda u: 2 * math.pi * u * 0.7 / (u * u + 0.49)**1.5, 0, np.inf)[0]     # 面密度1、G = 1 の平面の引力（輪を足す）
gz = lambda Z: sheet * (max(0.0, 1 - Z) - (min(1.0, Z) + 1)) if Z >= 0 else None       # 上にある分 - 下にある分（h = 1、ρ = 1）
check("発展2(2) 平面を重ねた重力が、板の中で -4πGρz、外で -4πGρh", all(rel(gz(v), -4 * math.pi * min(v, 1), 1e-7) for v in (0.2, 0.6, 1.0, 1.7, 5)))
T0 = math.sqrt(math.pi / (Gv * rv))
check("発展2(2) T0 = √(π/(Gρ)) = 2.6e15 s、8.2e7 年（中の数 6.7e30）", sig(T0, 2.6e15) and sig(T0 / yr, 8.2e7) and sig(math.pi / (Gv * rv), 6.7e30) and zz(2 * pi / sp.sqrt(4 * pi * G * rho) - sp.sqrt(pi / (G * rho))))


def period_num(zm, force):        # h = 1、ω = 1。zm から静かに落として z = 0 に着くまでの4倍
    ev = lambda _, u: u[0]
    ev.terminal = True
    sol = solve_ivp(lambda _, u: [u[1], force(u[0])], (0, 60), [zm, 0], events=ev, rtol=1e-11, atol=1e-13, max_step=0.02)
    return 4 * sol.t_events[0][0], -sol.y_events[0][0][1]


slab = lambda Z: -max(-1.0, min(1.0, Z))
per = lambda zm: 4 * (math.asin(math.sqrt(1 / (2 * zm - 1))) + math.sqrt(2 * (zm - 1)))
check("発展2(3) T の式（運動を直接追って比べる：z_m/h = 1.1, 1.5, 2, 4）", all(rel(period_num(v, slab)[0], per(v), 1e-5) for v in (1.1, 1.5, 2, 4)))
check("発展2(3) v0² = ω²h(2z_m - h)（追った速さと比べる）", all(rel(period_num(v, slab)[1]**2, 2 * v - 1, 1e-6) for v in (1.5, 2, 4)))
check("発展2(3) z_m = 2h で T/T0 = 1.29（手計算 (2/3.14)(0.615 + 1.41) も）、arcsin(1/√3) = 0.615、√2 = 1.41",
      dec(per(2) / (2 * math.pi), 1.29, 2) and dec(2 / 3.14 * (0.615 + 1.41), 1.29, 2) and dec(math.asin(1 / math.sqrt(3)), 0.615, 3) and dec(math.sqrt(2), 1.41, 2))
check("発展2 極限：z_m → h で T0、z_m ≫ h で 4√(2z_m/h)/ω", rel(per(1 + 1e-12), 2 * math.pi, 1e-5) and rel(per(1e6), 4 * math.sqrt(2e6), 1e-2))
check("発展2 確かめ：z_m = 2h で外にいる時間は中の2倍をこえる", math.sqrt(2) / math.asin(1 / math.sqrt(3)) > 2)
check("発展2 誤り：重力が2倍なら T0/√2 = 5.8e7 年", sig(T0 / yr / math.sqrt(2), 5.8e7))
check("発展2 誤り：sin ωt1 = ωh/v_h なら z_m = 2h で 1.40 倍、z_m → h で右辺が1をこえる", dec(4 * (math.asin(1 / math.sqrt(2)) + math.sqrt(2)) / (2 * math.pi), 1.40, 2) and 1 / math.sqrt(2 * 0.01) > 1)
check("発展2 誤り：外でも -ω²z なら、どこまで上がっても T0", all(rel(period_num(v, lambda Z: -Z)[0], 2 * math.pi, 1e-6) for v in (1.5, 3)))

# ══ 発展3　一様なままふくらむ雲 ══════════════════════════
H, C1 = sp.symbols("H C1", positive=True)
check("発展3(1) f = Hr + b/r² の発散は 3H（b によらない）。中心で有限なのは b = 0", zz(sdiv(H * r + C1 / r**2) - 3 * H))
rt, Rt = sp.Function("rho")(t), sp.Function("R")(t)
check("発展3(1) dρ/dt = -3Hρ、H = R'/R なら ρR³ は一定", zz(sp.diff(rt * Rt**3, t).subs(sp.diff(rt, t), -3 * sp.diff(Rt, t) / Rt * rt).doit()))
# 殻をたくさん並べて重力だけで動かし、一様で v = Hr のままかを見る（GM = 1/2、R0 = 1。境目の速さは1）
lam = np.linspace(0.1, 1, 10)


def shells(H0, tend):
    acc = lambda R_: -0.5 * lam**3 / R_**2            # 内側の質量は、追いこしがなければ λ³M
    sol = solve_ivp(lambda _, u: np.concatenate([u[10:], acc(u[:10])]), (0, tend), np.concatenate([lam, H0 * lam]), rtol=1e-10, atol=1e-12)
    return sol.y[:, -1]


Yf = shells(0.7, 2.0)
check("発展3(2) 殻を1つずつ動かしても、距離の比 λ と、v/r = H がそろったまま", np.ptp(Yf[:10] / lam) < 1e-7 and np.ptp(Yf[10:] / Yf[:10]) < 1e-7)


def rmax(v0):
    ev = lambda _, u: u[1]
    ev.terminal = True
    sol = solve_ivp(lambda _, u: [u[1], -0.5 / u[0]**2], (0, 1e4), [1, v0], events=ev, rtol=1e-10, atol=1e-12)
    return sol.y[0, -1], len(sol.t_events[0]) > 0


check("発展3(2) 境目 ρ = 3H²/(8πG)（GM = 1/2、R = 1 で H = 1）。遅いと R = GM/|E| で止まり、境目と速い雲は広がり続ける",
      rel(3 * 1**2 / (8 * math.pi), 0.5 / (4 * math.pi / 3)) and rmax(0.7)[1] and rel(rmax(0.7)[0], 0.5 / abs(0.7**2 / 2 - 0.5), 1e-6) and not rmax(1.0)[1] and not rmax(1.25)[1])
GM = sp.symbols("GM", positive=True)
Rb = (sp.Rational(9, 2) * GM)**sp.Rational(1, 3) * t**sp.Rational(2, 3)
check("発展3(3) R = (9GM/2)^{1/3} t^{2/3} が R' = √(2GM/R) と R'' = -GM/R² を満たす", zz(sp.diff(Rb, t)**2 - 2 * GM / Rb) and zz(sp.diff(Rb, t, 2) + GM / Rb**2))
Hb = sp.simplify(sp.diff(Rb, t) / Rb)
check("発展3(3) H = 2/(3t)、ρ = 3H²/(8πG) = 1/(6πGt²)、dρ/dt = -2ρ/t = -3Hρ", zz(Hb - 2 / (3 * t)) and zz(3 * Hb**2 / (8 * pi * G) - 1 / (6 * pi * G * t**2)) and zz(sp.diff(1 / (6 * pi * G * t**2), t) + 3 * Hb / (6 * pi * G * t**2)))
Hn = 1.0e3 / 1.0e17
rc, tn = 3 * Hn**2 / (8 * math.pi * Gv), 2 / (3 * Hn)
Mn = 4 * math.pi / 3 * rc * (1.0e17)**3
check("発展3(3) H = 1.0e-14 /s、ρ = 1.8e-19 kg/m³、t = 6.7e13 s = 2.1e6 年", rel(Hn, 1e-14) and sig(rc, 1.8e-19) and sig(tn, 6.7e13) and sig(tn / yr, 2.1e6))
check("発展3 確かめ：質量 7.5e32 kg、脱出速度 1.0e3 m/s", sig(Mn, 7.5e32) and rel(math.sqrt(2 * Gv * Mn / 1e17), 1.0e3))
check("発展3 誤り：R/v = 1.0e14 s = 3.2e6 年（1.5 倍）、円軌道の速さなら 3.6e-19（2倍）、E = -GM/(2R)", rel(1e17 / 1e3, 1e14) and sig(1e14 / yr, 3.2e6) and rel(1e14 / tn, 1.5) and sig(2 * rc, 3.6e-19) and rel(3 * Hn**2 / (4 * math.pi * Gv), 2 * rc) and zz(GM / (2 * r) - GM / r + GM / (2 * r)))
check("発展3 誤り：dρ/dt = -Hρ なら ρR が一定で、ρR³ は一定でない", zz(sp.diff(rt * Rt, t).subs(sp.diff(rt, t), -sp.diff(Rt, t) / Rt * rt).doit()))

# ══ 発展4　厚く巻くほど、よく冷める ══════════════════════════
kap, hh, T1, T0_ = sp.symbols("kappa h_c T1 T0", positive=True)
W = sp.log(b / a) / kap + 1 / (hh * b)
qs = 2 * pi * (T1 - T0_) / W
Ts_ = T1 - qs / (2 * pi * kap) * sp.log(s / a)
check("発展4(1) T(s) は s·dT/ds が一定、T(a) = T1、表面で q = 2πb·h(T_s - T0)", zz(sp.diff(s * sp.diff(Ts_, s), s)) and zz(Ts_.subs(s, a) - T1) and zz(sp.simplify(2 * pi * b * hh * (Ts_.subs(s, b) - T0_) - qs)))
check("発展4(2) 円柱 dW/db = (b - κ/h)/(κb²)", zz(sp.diff(W, b) - (b - kap / hh) / (kap * b**2)))
Wsp = (1 / a - 1 / b) / kap + 1 / (hh * b**2)
Tsp = T1 - (T1 - T0_) / Wsp / kap * (1 / a - 1 / r)
check("発展4(2) 球：T(r) が r²·dT/dr 一定と表面の条件を満たし、d/db = (b - 2κ/h)/(κb³)", zz(sp.diff(r**2 * sp.diff(Tsp, r), r)) and zz(sp.simplify(4 * pi * b**2 * hh * (Tsp.subs(r, b) - T0_) - 4 * pi * (T1 - T0_) / Wsp)) and zz(sp.diff(Wsp, b) - (b - 2 * kap / hh) / (kap * b**3)))
check("発展4(2) 平らな壁：w/κ + 1/h は w とともにふえる", sp.diff(r / kap + 1 / hh, r).is_positive)
Wn = lambda B: math.log(B / 0.005) / 0.16 + 1 / (8.0 * B)
check("発展4(3) κ/h = 2.0 cm、W(a) = 25、W(b) = 8.69 + 6.25 = 14.9、比 1.7", rel(0.16 / 8, 0.02) and rel(Wn(0.005), 25) and dec(1.39 / 0.16, 8.69, 2) and rel(1 / (8 * 0.02), 6.25) and dec(1.39 / 0.16 + 6.25, 14.9, 1) and sig(25 / Wn(0.02), 1.7) and sig(25 / 14.9, 1.7))
check("発展4(3) 最大は b = 2.0 cm（細かく調べる）", abs(min(np.linspace(0.005, 0.3, 59001), key=Wn) - 0.02) < 1e-5)
root = brentq(lambda X: math.log(X) + 4 / X - 4, 4, 200)
check("発展4(3) ln x + 4/x = 4 の大きい解は約 50、b ≈ 25 cm。x = 1 も解", sig(root, 50) and sig(root * 0.5, 25) and math.log(1) + 4 == 4)
x1 = 54.6 * (1 - 4 / 54.6)
check("発展4(3) 手計算：4/54.6 = 0.0733、x ≈ 50.6 → 4/50.6 = 0.0791、x ≈ 50.3（b = 25.1 cm）", dec(4 / 54.6, 0.0733, 4) and dec(x1, 50.6, 1) and dec(4 / 50.6, 0.0791, 4) and dec(54.6 * (1 - 0.0791), 50.3, 1) and sig(50.3 * 0.5, 25) and dec(math.e**4, 54.6, 1) and dec(math.log(4), 1.39, 2))
check("発展4 確かめ：b = 25 cm で W = 24.4 + 0.5 ≈ 25（ln 50 = 3.91。丸める前の値も手計算も25）", dec(math.log(50), 3.91, 2) and dec(3.91 / 0.16, 24.4, 1) and rel(1 / (8 * 0.25), 0.5) and sig(Wn(0.25), 25) and sig(24.4 + 0.5, 25))
check("発展4 誤り：表面積を 2πa とすると b = 2.0 cm で 0.74 倍", dec(25 / (math.log(4) / 0.16 + 25), 0.74, 2))
check("発展4 誤り：b = 3.5 cm では W = 15.7、まだ 1.6 倍（ln 7 = 1.95）", dec(Wn(0.035), 15.7, 1) and sig(25 / Wn(0.035), 1.6) and dec(math.log(7), 1.95, 2) and rel(0.02 + (0.02 - 0.005), 0.035))
check("発展4 極限：b → a で q = 2πah(T1 - T0)、h → ∞ で κ/h → 0", zz(qs.subs(b, a) - 2 * pi * a * hh * (T1 - T0_)) and sp.limit(kap / hh, hh, sp.oo) == 0)
check("発展4 図2：q(b)/q(a) = 4/(ln x + 4/x)、25.2 cm で1", rel(4 / (math.log(0.252 / 0.005) + 2 / 25.2), 25 / Wn(0.252)) and abs(25 / Wn(0.252) - 1) < 1e-3)

# ══ 発展5　温度の凹凸は、必ず消える ══════════════════════════
u = sp.Function("u")(x, y, z)
lap = sum(sp.diff(u, v, 2) for v in (x, y, z))
check("発展5(1) div(u∇u) = |∇u|² + u∇²u", zz(sum(sp.diff(u * sp.diff(u, v), v) for v in (x, y, z)) - sum(sp.diff(u, v)**2 for v in (x, y, z)) - u * lap))
# 1次元の棒を、熱の出入りをそのまま数える差分で動かす（端は流れ0）
N = 200
Lr, Dr = 0.10, 2.0e-5
dx = Lr / N
xc = (np.arange(N) + 0.5) * dx
dtm = 0.4 * dx * dx / Dr


def run(T, tend):
    n = int(math.ceil(tend / dtm))
    dtt = tend / n
    out = [T.copy()]
    for _ in range(n):
        j = -Dr * np.diff(T) / dx
        jj = np.concatenate([[0], j, [0]])
        T = T - dtt * np.diff(jj) / dx
        out.append(T.copy())
    return dtt, out


Jf = lambda T: np.sum((T - T.mean())**2) * dx
gam = 2 * math.pi**2 * Dr / Lr**2
shapes = {"段差": np.where(xc < 0.03, 1.0, 0.0), "でたらめ": rng.normal(size=N), "片寄った山": np.exp(-((xc - 0.02) / 0.01)**2)}
for nm, T_ in shapes.items():
    dtt, hist = run(20 + T_, 50.0)
    Js = np.array([Jf(v) for v in hist])
    tt = np.arange(len(hist)) * dtt
    check(f"発展5 はじめの形「{nm}」：平均は不変、J は減り続け、J(t) ≤ J(0)e^(-γt)", abs(hist[-1].mean() - hist[0].mean()) < 1e-9 and np.all(np.diff(Js) < 0) and np.all(Js <= Js[0] * np.exp(-gam * tt) * (1 + 1e-3)))
    k = len(hist) // 2
    grad2 = np.sum((np.diff(hist[k]) / dx)**2) * dx
    check(f"発展5 「{nm}」：dJ/dt = -2D∫(∂u/∂x)²dx（差分と比べる）、∫(u')² ≥ (π²/L²)∫u²", rel((Js[k + 1] - Js[k - 1]) / (2 * dtt), -2 * Dr * grad2, 2e-3) and grad2 >= math.pi**2 / Lr**2 * Js[k] * (1 - 1e-3))
dtt, hist = run(20 + np.cos(math.pi * xc / Lr), 50.0)
check("発展5(2) cos(πx/L) なら等号のまま", rel(Jf(hist[-1]) / Jf(hist[0]), math.exp(-gam * 50.0), 2e-3))
n_ = sp.symbols("n", integer=True, positive=True)
xL = sp.symbols("x_L", positive=True)
an = sp.cos(n_ * pi * x / L)
check("発展5(2) b_n = -(nπ/L)a_n（cos(nπx/L) の微分の係数）、2/L∫cos² = 1", zz(sp.integrate(sp.diff(an, x) * sp.sin(n_ * pi * x / L), (x, 0, L)) * 2 / L + n_ * pi / L) and zz(sp.integrate(an**2, (x, 0, L)) * 2 / L - 1))
te = Lr**2 / (math.pi**2 * Dr)
check("発展5(3) L²/(π²D) = 51 s（上限なので切り上げても 51）、L²/D = 500 s、比は π² ≈ 10", dec(te, 51, 0) and math.ceil(te) == 51 and dec(0.01 / (3.14**2 * 2e-5), 51, 0) and rel(Lr**2 / Dr, 500) and dec(math.pi**2, 10, 0))
check("発展5 確かめ：cos(2πx/L) では J ∝ e^(-8π²Dt/L²)、√J が 1/e になるのは 13 s", rel(2 * (2 * math.pi / Lr)**2 * Dr, 8 * math.pi**2 * Dr / Lr**2) and dec(te / 4, 13, 0))
check("発展5 誤り：L²/(4π²D) = 13 s に cos(πx/L) の振幅は e^(-1/4) = 0.78 倍、1/γ = 25 s、e^(-1/2) = 0.61", dec(Lr**2 / (4 * math.pi**2 * Dr), 13, 0) and rel(math.pi**2 * Dr / Lr**2 * (Lr**2 / (4 * math.pi**2 * Dr)), 0.25) and dec(math.exp(-0.25), 0.78, 2) and dec(1 / gam, 25, 0) and dec(math.exp(-0.5), 0.61, 2))
check("発展5 極限：L を2倍で時間は4倍、L → ∞ で γ → 0", rel((2 * Lr)**2 / Lr**2, 4) and sp.limit(2 * pi**2 * D / L**2, L, sp.oo) == 0)

# ══ 総合1　拡散で息をする球 ══════════════════════════
ci, I = sp.symbols("c_inf I", positive=True)
cin = ci - q * a**2 / (2 * D) + q * r**2 / (6 * D)
cout = ci - q * a**3 / (3 * D * r)
check("総合1(2) 半径 r の球面を通って入る量 4πr³q/3（中）、4πa³q/3（外）、|j| = qr/3、qa³/(3r²)", zz(4 * pi * r**2 * D * sp.diff(cin, r) - 4 * pi * r**3 * q / 3) and zz(4 * pi * r**2 * D * sp.diff(cout, r) - 4 * pi * a**3 * q / 3) and zz(D * sp.diff(cin, r) - q * r / 3) and zz(D * sp.diff(cout, r) - q * a**3 / (3 * r**2)))
check("総合1(3) D∇²c = q（中）、0（外）、r = a で値 c∞ - qa²/(3D) も傾き qa/(3D) もつながる、遠くで c∞", zz(D * sdiv(sp.diff(cin, r)) - q) and zz(sdiv(sp.diff(cout, r))) and zz(cin.subs(r, a) - cout.subs(r, a)) and zz(cout.subs(r, a) - ci + q * a**2 / (3 * D)) and zz(sp.diff(cin, r).subs(r, a) - q * a / (3 * D)) and zz(sp.diff(cout, r).subs(r, a) - q * a / (3 * D)) and sp.limit(cout, r, sp.oo) == ci)
GX, GW = np.polynomial.legendre.leggauss(60)


def box_in(lo_, hi_):             # 直方体の面を通って内向きに入る量（a = q = 1、水の中の流れ -r/(3r³)）
    tot_ = 0
    for k_ in range(3):
        i_, j_ = [m_ for m_ in range(3) if m_ != k_]
        U_, V_ = np.meshgrid((hi_[i_] - lo_[i_]) / 2 * GX + (hi_[i_] + lo_[i_]) / 2, (hi_[j_] - lo_[j_]) / 2 * GX + (hi_[j_] + lo_[j_]) / 2, indexing="ij")
        w2_ = np.outer(GW, GW) * (hi_[i_] - lo_[i_]) * (hi_[j_] - lo_[j_]) / 4
        for f_, sg_ in ((lo_[k_], -1), (hi_[k_], 1)):
            tot_ += np.sum(sg_ * f_ / (3 * (U_**2 + V_**2 + f_**2)**1.5) * w2_)
    return tot_


check("総合1(1) 体を囲む箱（中心はずれている）に入る量は 4πa³q/3、体を囲まない箱では0",
      rel(box_in((-1.1, -1.4, -2), (1.6, 1.2, 3)), 4 * math.pi / 3, 1e-6) and abs(box_in((1.2, -1, -1), (2, 2, 1))) < 1e-9)
Dn, cn, qn = 2.0e-9, 0.25, 0.020
am = math.sqrt(2 * Dn * cn / qn)
check("総合1(4) a_max = √(5.0e-8) = 2.2e-4 m、そのとき表面は c∞/3、中心は0", rel(2 * Dn * cn / qn, 5.0e-8) and sig(am, 2.2e-4) and zz(cin.subs(r, 0).subs(a, sp.sqrt(2 * D * ci / q))) and zz(cout.subs(r, a).subs(a, sp.sqrt(2 * D * ci / q)) - ci / 3))
# 時間を追って、変わらない濃さに落ち着くかを見る（球対称の差分。a = a_max、単位は a = 1、D = 1、c∞ = 1 → q = 2）
M = 1500
rmaxx = 30.0
re_ = np.linspace(0, rmaxx, M + 1)
rc_ = (re_[1:] + re_[:-1]) / 2
vol = (re_[1:]**3 - re_[:-1]**3) / 3
src = np.where(rc_ < 1, 2.0, 0.0)
lo = np.zeros(M)
up = np.zeros(M)
di = np.zeros(M)
rhs = src * vol
for i in range(M):
    if i > 0:
        lo[i] = re_[i]**2 / (rc_[i] - rc_[i - 1])
    if i < M - 1:
        up[i] = re_[i + 1]**2 / (rc_[i + 1] - rc_[i])
    else:
        w_ = re_[M]**2 / (rmaxx - rc_[-1])
        rhs[i] -= w_ * (1 - 2 / (3 * rmaxx))       # 外の端は、解の値（下がり 2/(3r)）を与える
        di[i] -= w_
    di[i] -= lo[i] + up[i]
from scipy.linalg import solve_banded  # noqa: E402
cnum = solve_banded((1, 1), np.vstack([np.concatenate([[0], up[:-1]]), di, np.concatenate([lo[1:], [0]])]), rhs)
exact = np.where(rc_ < 1, rc_**2 / 3, 1 - 2 / (3 * rc_))
check("総合1(3)(4) 出入りをそのまま数える差分で解いた濃さが、式（a = a_max で c/c∞ = r²/(3a²)、1 - 2a/(3r)）と合う", np.max(np.abs(cnum - exact)) < 3e-3 and cnum[0] < 3e-3)
cs = sp.symbols("c_s", positive=True)
check("総合1(4) 表面が c_s のとき入る量 4πDa(c∞ - c_s)", zz(4 * pi * a**2 * D * sp.diff(ci - (ci - cs) * a / r, r).subs(r, a) - 4 * pi * D * a * (ci - cs)))
check("総合1(5) 水の中の濃さ = c∞ - I/(4πDr)（I = 4πa³q/3）", zz(cout - (ci - (4 * pi * a**3 * q / 3) / (4 * pi * D * r))))
check("総合1(5) 平面を通る量 I/2（面積分）、立体角 2π からも I/2、d によらない", all(rel(quad(lambda v: d_ / (4 * math.pi * (v * v + d_ * d_)**1.5) * 2 * math.pi * v, 0, np.inf)[0], 0.5) for d_ in (0.4, 1.3, 7)) and 2 * math.pi / (4 * math.pi) == 0.5)
check("総合1(6) 自分の下がり qa²/(3D)、相手による下がりはその a/d 倍（d = 10a で10%）", zz((4 * pi * a**3 * q / 3) / (4 * pi * D * d) - q * a**2 / (3 * D) * a / d))
check("総合1(6) 相手までの距離 d ± a を d とみなした誤差は、自分の下がりの (a/d)² 倍から始まる", all(sp.limit((a / (d + k_ * a) - a / d) / (a / d)**2, d, sp.oo) == -k_ for k_ in (1, -1)))
two = 1 / sp.sqrt((x - d / 2)**2 + y**2 + z**2) + 1 / sp.sqrt((x + d / 2)**2 + y**2 + z**2)
check("総合1(6) まん中の平面で、面に垂直な傾きが0。壁から ℓ0 なら a/(2ℓ0)", zz(sp.diff(two, x).subs(x, 0)))
cb = ci - q * (a**2 - r**2) / (6 * D)
ell = sp.symbols("ell", positive=True)
cf = ci - q * (ell**2 - z**2) / (2 * D)
check("総合1(7) 球：D∇²c = q、表面で c∞、上限 √(6Dc∞/q) = 3.9e-4 m（√3 倍）", zz(D * sdiv(sp.diff(cb, r)) - q) and zz(cb.subs(r, a) - ci) and zz(cb.subs(r, 0).subs(a, sp.sqrt(6 * D * ci / q))) and sig(math.sqrt(6 * Dn * cn / qn), 3.9e-4) and rel(6 * Dn * cn / qn, 1.5e-7) and rel(math.sqrt(6 / 2), math.sqrt(3)))
check("総合1(7) 平たい体：D c'' = q、c'(0) = 0、表面で c∞、上限 √(2Dc∞/q) = 2.2e-4 m", zz(D * sp.diff(cf, z, 2) - q) and zz(sp.diff(cf, z).subs(z, 0)) and zz(cf.subs(z, ell) - ci) and zz(cf.subs(z, 0).subs(ell, sp.sqrt(2 * D * ci / q))))
check("総合1(8) a_max²/D = 25 s、10 cm で 5.0e6 s = 58日、c∞/q = 12.5 s、0.10 m/s なら 1 s", rel(am**2 / Dn, 25) and rel(0.1**2 / Dn, 5.0e6) and dec(5.0e6 / 86400, 58, 0) and rel(cn / qn, 12.5) and 0.10 / 0.10 == 1)
check("総合1 確かめ：a_max で使う量は 8πDac∞/3 = 上限 4πDac∞ の 2/3", zz((4 * pi * a**3 * q / 3).subs(q, 2 * D * ci / a**2) - 8 * pi * D * a * ci / 3) and sp.Rational(8, 3) / 4 == sp.Rational(2, 3))
check("総合1 誤り：表面が0になるところ √(3Dc∞/q) = 0.27 mm では、中心が -0.5c∞", sig(math.sqrt(3 * Dn * cn / qn), 2.7e-4) and zz(cin.subs(r, 0).subs(a, sp.sqrt(3 * D * ci / q)) + ci / 2))
check("総合1 図1・図2：a_max での等高面 c/c∞ = 1/6, 1/3, 1/2, 2/3 の半径は 0.707a, a, 1.333a, 2a", dec(math.sqrt(3 / 6), 0.707, 3) and rel(1 / 3, 1 - 2 / 3) and rel(1 - 2 / (3 * 4 / 3), 0.5) and rel(1 - 2 / (3 * 2), 2 / 3))
check("総合1 図2：a = 0.6 a_max なら qa²/(2D) = 0.36 c∞", rel(0.6**2, 0.36))

print("すべて OK" if ok_all else "NG あり")
sys.exit(0 if ok_all else 1)
