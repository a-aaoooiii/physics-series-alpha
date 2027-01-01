#!/usr/bin/env python3
"""問題集 第18巻「静電場Ⅱ」基本1〜10 の検算（甲）。
問題文・解説・確かめ・よくある誤り・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と数値（電荷を並べた直接の和、
数値積分、流線をたどる計算、連立方程式）で確かめる。書式は本編と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p18/checks/check_p18_kihon.py"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq, minimize_scalar

pi = sp.pi
Rat = sp.Rational
EPS0 = 8.85e-12
K = 8.99e9
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zz(e):
    return sp.simplify(sp.expand(e)) == 0


def close(u, v, tol=1e-6):
    return abs(float(u) - float(v)) <= tol * max(1.0, abs(float(v)))


def shown(exact, text):
    """書いた丸めた値 text が、丸める前の値 exact を同じけた数で四捨五入したものか"""
    v = Decimal(str(sp.N(sp.sympify(exact), 30)))
    return v.quantize(Decimal(text), rounding=ROUND_HALF_UP) == Decimal(text)


a, b, d, r, R, s, x, t, q, Q, A, V, S = sp.symbols("a b d r R s x t q Q A V S", positive=True)
e0, E0, lam, sg = sp.symbols("epsilon_0 E_0 lambda sigma", positive=True)
kc = 1 / (4 * pi * e0)

# ── 基本1　変わるもの、変わらないもの ─────────────────────
# 球形の空洞（半径 1、中心から h の q = 1）と、外の表面が半径 b の球、という場合で、像を使って表を確かめる
def wall(u, h):  # 壁の面電荷密度（空洞の中の像：1/h の点に −1/h）
    return -(1 - h**2) / (4 * math.pi * (1 + h**2 - 2 * h * u) ** 1.5)


tot = [quad(lambda u: wall(u, h) * 2 * math.pi, -1, 1)[0] for h in (0, 0.3, 0.7)]
check("基本1 壁の電荷の合計は、q の位置によらず −q", all(abs(v + 1) < 1e-9 for v in tot))
check("基本1 (ア) A は変わる（q に近い所と遠い所で違う値になる）", abs(wall(1, 0.3) - wall(1, 0)) > 0.05 and abs(wall(-1, 0.3) - wall(-1, 0)) > 0.02)
# (ア) C・D・E：q と壁の電荷を合わせた電場は、導体の中と外で0。壁の電荷を面で足して数で確かめる
gu, gw = np.polynomial.legendre.leggauss(80)
ph = np.linspace(0, 2 * np.pi, 160, endpoint=False)


def field_wall_plus_q(P, h):
    E = np.zeros(3)
    for u, w in zip(gu, gw):
        sn = math.sqrt(1 - u * u)
        pts = np.stack([sn * np.cos(ph), sn * np.sin(ph), np.full_like(ph, u)], 1)
        dq = wall(u, h) * w * (2 * np.pi / len(ph))
        dv = P - pts
        E += (dq * dv / np.linalg.norm(dv, axis=1)[:, None] ** 3).sum(0)
    dv = P - np.array([0, 0, h])
    return E + dv / np.linalg.norm(dv) ** 3


check("基本1 (ア) q と壁の電荷を合わせた電場は、空洞の外で0（q の位置が外へ伝わらない）",
      all(np.linalg.norm(field_wall_plus_q(np.array(P, float), h)) < 1e-6 for P in ((1.6, 0, 0.4), (0, 0, 1.7), (0, 0.5, -2.0)) for h in (0, 0.3, 0.6)))
Q0 = sp.symbols("Q_0", positive=True)
check("基本1(1) 外側の合計：全電荷 − 壁 = q、q、（大地）0、q + Q0", 0 - (-q) == q and zz(Q0 - (-q) - (q + Q0)))
check("基本1 (エ) C・D・E はそろって (q + Q0)/q 倍（球なら φ = (q + Q0)/(4πε0 r)）", zz(kc * (q + Q0) / r - (q + Q0) / q * kc * q / r))
# (イ) 半径 b の球（外側の合計 q）の外、距離 L に Q：像 −Qb/L（b²/L の点）と中心の q + Qb/L
L = sp.symbols("L", positive=True)
pot = kc * (q + Q * b / L) / b  # Q と像の分は球面の上で0
check("基本1 確かめ (イ) 球のポテンシャル (1/4πε0)(q/b + Q/L) で、はじめの q/(4πε0 b) より高い", zz(pot - kc * (q / b + Q / L)))
check("基本1 確かめ 1.0 nC、10 cm、30 cm：90 V から 120 V", shown(8.99e9 * 1e-9 / 0.10, "90") and shown(8.99e9 * 1e-9 * (1 / 0.10 + 1 / 0.30), "120"))
check("基本1 (イ) 外側の表面の電荷は、Q の分だけ正と負に分かれる（合計0）", zz(-Q * b / L + Q * b / L))
sig_ind = lambda u, b_, L_: (-(L_**2 - b_**2) / (4 * math.pi * b_ * (b_**2 + L_**2 - 2 * b_ * L_ * u) ** 1.5) + (b_ / L_) / (4 * math.pi * b_**2))
check("基本1 (イ) 近い側は負、遠い側は正、足すと0", sig_ind(1, 1, 3) < 0 < sig_ind(-1, 1, 3) and abs(quad(lambda u: sig_ind(u, 1, 3) * 2 * math.pi, -1, 1)[0]) < 1e-9)
check("基本1 誤り1 壁の電荷がないと、導体の中に q の電場が残る（q だけの電場は0でない）", np.linalg.norm(np.array([1.6, 0, 0.4])) ** -2 > 0.3 and np.linalg.norm(field_wall_plus_q(np.array([1.6, 0, 0.4]), 0.0)) < 1e-6)

# ── 基本2　大地につないでも、電荷は0とは限らない ─────────────
qi = sp.symbols("q_i")
phi_ball = sp.simplify((Q + qi) * kc / b + sp.integrate(qi * kc / r**2, (r, a, b)))
check("基本2(1) 球のポテンシャル (1/4πε0)(Q/b + q/a)", zz(phi_ball - kc * (Q / b + qi / a)))
sol = sp.solve(sp.Eq(phi_ball, 0), qi)[0]
check("基本2(1) q = −Qa/b", zz(sol + Q * a / b))
p0 = Q * kc / b
Em = (sol * kc / r**2).subs(b, 2 * a)
Eo = ((Q + sol) * kc / r**2).subs(b, 2 * a)
p02 = p0.subs(b, 2 * a)
check("基本2(2) E = −(a/r)² φ0/a（あいだ）、+(a/r)² φ0/a（外）", zz(Em + (a / r) ** 2 * p02 / a) and zz(Eo - (a / r) ** 2 * p02 / a))
check("基本2(2) E(a) = −1、E(2a∓) = ∓1/4（単位 φ0/a）", zz(Em.subs(r, a) / (p02 / a) + 1) and zz(Em.subs(r, 2 * a) / (p02 / a) + Rat(1, 4)) and zz(Eo.subs(r, 2 * a) / (p02 / a) - Rat(1, 4)))
rr = sp.symbols("rr", positive=True)
phm = sp.integrate(-Em.subs(r, rr), (rr, a, r))
pho = sp.integrate(Eo.subs(r, rr), (rr, r, sp.oo))
check("基本2(2) φ = φ0(1 − a/r)（あいだ）、φ0 a/r（外）。r = 2a でどちらも φ0/2", zz(phm - p02 * (1 - a / r)) and zz(pho - p02 * a / r) and zz(phm.subs(r, 2 * a) - p02 / 2) and zz(pho.subs(r, 2 * a) - p02 / 2))
check("基本2(2) 電荷の合計 Q − Q/2 = Q/2、Q/(4πε0) = 2aφ0", zz((Q + sol).subs(b, 2 * a) - Q / 2) and zz(Q * kc - 2 * a * p02))
Vs = (Q + sol) * kc / b
ratio = sp.simplify(Q / Vs)
check("基本2(3) Q/V = 4πε0 b²/(b − a)、中の球がないときの b/(b − a) 倍、b = 2a で2倍", zz(ratio - 4 * pi * e0 * b**2 / (b - a)) and zz(ratio / (4 * pi * e0 * b) - b / (b - a)) and zz((ratio / (4 * pi * e0 * b)).subs(b, 2 * a) - 2))
check("基本2(3) 並列 4πε0ab/(b − a) + 4πε0b と一致", zz(4 * pi * e0 * a * b / (b - a) + 4 * pi * e0 * b - ratio))
check("基本2 確かめ a → 0 で q → 0・比 → 4πε0b、a → b で q → −Q・比 → ∞", sp.limit(sol, a, 0) == 0 and zz(sp.limit(ratio, a, 0) - 4 * pi * e0 * b) and zz(sol.subs(a, b) + Q) and sp.limit(ratio.subs(b, a + x), x, 0, "+") == sp.oo)
check("基本2 確かめ 跳び 1/2 × φ0/a = Q/(4πε0b²) = σ/ε0", zz((Eo - Em).subs(r, 2 * a) - p02 / (2 * a)) and zz(p02 / (2 * a) - (Q * kc / b**2).subs(b, 2 * a)) and zz(Q / (4 * pi * b**2) / e0 - Q * kc / b**2))
check("基本2 誤り1 電荷0の球のポテンシャルは φ0（0でない）", zz(phi_ball.subs(qi, 0) - p0))
Qs = sp.symbols("Q_s")
check("基本2 もう一歩 球殻を大地につなぐと、球殻の電荷は −q で外側の面は0、あいだの静電容量 4πε0ab/(b − a)", sp.solve(sp.Eq(kc * (q + Qs) / b, 0), Qs) == [-q] and zz(q / sp.integrate(kc * q / r**2, (r, a, b)) - 4 * pi * e0 * a * b / (b - a)))

# ── 基本3　板を何枚も重ねたコンデンサー ───────────────────
def plates(n):
    """広い板 n+1 枚（面積1・間隔1・ε0 = 1）。1枚おきに V = 1、0。各板の合計の電荷を、面の電場の和（±σ/2）から連立で求める"""
    N = n + 1
    M = np.zeros((N + 1, N + 1))
    rhs = np.zeros(N + 1)
    pos = np.arange(N, dtype=float)
    want = np.array([1.0 if i % 2 == 0 else 0.0 for i in range(N)])
    # φ_i = Σ_j −σ_j |x_i − x_j|/2 + 定数、Σσ = 0
    for i in range(N):
        M[i, :N] = -np.abs(pos[i] - pos) / 2
        M[i, N] = 1
        rhs[i] = want[i]
    M[N, :N] = 1
    sol_ = np.linalg.solve(M, rhs)
    return sol_[:N]


s4 = plates(4)
Q4 = s4[0::2].sum()
check("基本3(2) n = 4：板の電荷は Q/4、−Q/2、Q/2、−Q/2、Q/4（連立方程式の解）", np.allclose(s4 / Q4, [0.25, -0.5, 0.5, -0.5, 0.25]))
check("基本3(2) C = nε0A/d（n = 1〜8）", all(abs(plates(n)[0::2].sum() - n) < 1e-9 for n in range(1, 9)))
check("基本3(2) 板の電荷の合計0なので、いちばん外の電場は0（外側の面の電荷は0）", all(abs(plates(n).sum()) < 1e-9 for n in range(1, 9)))
xs = np.linspace(0, 4, 401)
phx = np.array([(-np.abs(xx - np.arange(5)) * s4 / 2).sum() for xx in xs])
phx -= phx[100]
check("基本3(1) φ(x) は V と0を行き来する折れ線、電場の大きさはどこも V/d、向きは右左右左", np.allclose(phx[[0, 50, 100, 150, 200, 300, 400]], [1, 0.5, 0, 0.5, 1, 0, 1]) and [int(np.sign(-(phx[i + 60] - phx[i + 40]))) for i in (0, 100, 200, 300)] == [1, -1, 1, -1])
C1 = EPS0 * 0.010 / 5.0e-4
check("基本3(3) すき間1つ 1.77×10⁻¹⁰ F = 0.177 nF", shown(C1 * 1e10, "1.77") and shown(C1 * 1e9, "0.177"))
check("基本3(3) 5つで 0.885 nF（足りない）、6つで 1.062 nF、板は7枚", shown(5 * C1 * 1e9, "0.885") and 5 * C1 < 1e-9 < 6 * C1 and shown(6 * C1 * 1e9, "1.062") and shown(6 * C1 * 1e9, "1.06"))
check("基本3 確かめ 100 V：2.0×10⁵ V/m、面1つ 1.77×10⁻⁸ C、合計 1.06×10⁻⁷ C = CV", close(100 / 5e-4, 2.0e5) and shown(EPS0 * 2e5 * 0.01 * 1e8, "1.77") and shown(6 * EPS0 * 2e5 * 0.01 * 1e7, "1.06") and close(6 * EPS0 * 2e5 * 0.01, 6 * C1 * 100, 1e-12))
check("基本3 誤り1 (n+1)ε0A/d なら6枚と答える（6枚＝すき間5つは 0.885 nF）", math.ceil(1e-9 / C1) == 6)
check("基本3 誤り2 直列なら ε0A/(nd) で、n とともに小さくなり、1.0 nF に届かない", zz(1 / sum(d / (e0 * A) for _ in range(4)) - e0 * A / (4 * d)) and all(C1 / n > C1 / (n + 1) for n in range(1, 50)) and C1 < 1e-9)
check("基本3 もう一歩 面積が半分なら nε0A/(2d)", zz(4 * e0 * (A / 2) / d - 4 * e0 * A / (2 * d)))

# ── 基本4　エネルギーの半分は、どこまでにあるか ───────────────
u_ = lambda E: e0 / 2 * E**2
Us = sp.integrate(u_(kc * Q / rr**2) * 4 * pi * rr**2, (rr, R, r))
Ut = sp.integrate(u_(kc * Q / rr**2) * 4 * pi * rr**2, (rr, R, sp.oo))
check("基本4(1) 殻のエネルギー Q²/(8πε0 r²)、全体 Q²/(8πε0R)、割合 1 − R/r", zz(u_(kc * Q / r**2) * 4 * pi * r**2 - Q**2 / (8 * pi * e0 * r**2)) and zz(Ut - Q**2 / (8 * pi * e0 * R)) and zz(Us / Ut - (1 - R / r)))
check("基本4(1) 半分は 2R、9割は 10R", sp.solve(sp.Eq(1 - R / r, Rat(1, 2)), r) == [2 * R] and sp.solve(sp.Eq(1 - R / r, Rat(9, 10)), r) == [10 * R])
check("基本4(2) 円筒の殻のエネルギー λ²ℓ/(4πε0 s)（ℓ = 1）", zz(u_(lam / (2 * pi * e0 * s)) * 2 * pi * s - lam**2 / (4 * pi * e0 * s)))
half = brentq(lambda w: quad(lambda y: 1 / y, 0.5, w)[0] / quad(lambda y: 1 / y, 0.5, 2.0)[0] - 0.5, 0.5, 2.0)
check("基本4(2) 半分は √(ab) = 1.0 mm（数値積分）、体積の割合 0.20 = a/(a+b)", close(half, 1.0, 1e-9) and close((half**2 - 0.25) / (4 - 0.25), 0.20, 1e-9) and zz((a * b - a**2) / (b**2 - a**2) - a / (a + b)))
check("基本4(3) 半径あたり：球 (R/r)²、同軸 a/s（b = 4a で √(ab) = 2a）", zz(sp.sqrt(a * 4 * a) - 2 * a))
hh = sp.symbols("h", positive=True)
ser = sp.series(sp.sqrt(1 + hh), hh, 0, 2).removeO()
check("基本4 確かめ d ≪ a で √(ab) ≈ a + d/2、a/(a+b) → 1/2", zz(ser - (1 + hh / 2)) and sp.limit(a / (2 * a + hh), hh, 0) == Rat(1, 2))
check("基本4 確かめ エネルギー密度は16倍、半径あたりは4倍（右端の高さ 1/4）", (2.0 / 0.5) ** 2 == 16 and 2.0 / 0.5 == 4)
check("基本4 誤り1 s = 1.25 mm では ln2.5/ln4 ≈ 0.66", shown(math.log(2.5) / math.log(4), "0.66"))
fr = sp.integrate(1 / rr**4, (rr, R, r)) / sp.integrate(1 / rr**4, (rr, R, sp.oo))
check("基本4 誤り2 u をそのまま積分すると 1 − (R/r)³、半分は 1.26R", zz(fr - (1 - (R / r) ** 3)) and shown(2 ** Rat(1, 3), "1.26"))
check("基本4 もう一歩 ln(b/a) → ∞。2倍ごとに同じ量 ln 2 が足される", sp.limit(sp.log(b / a), b, sp.oo) == sp.oo and zz(sp.integrate(1 / rr, (rr, s, 2 * s)) - sp.log(2)))

# ── 基本5　電荷の分かれ方を、エネルギーで決める ───────────────
Q1, Ca, Cb = sp.symbols("Q_1 C_1 C_2", positive=True)
U5 = Q1**2 / (2 * Ca) + (Q - Q1) ** 2 / (2 * Cb)
s5 = sp.solve(sp.diff(U5, Q1), Q1)[0]
check("基本5(1) dU/dQ1 = V1 − V2、2階微分は正", zz(sp.diff(U5, Q1) - (Q1 / Ca - (Q - Q1) / Cb)) and zz(sp.diff(U5, Q1, 2) - (1 / Ca + 1 / Cb)))
check("基本5(1) Q1 = QC1/(C1+C2)、最小値 Q²/(2(C1+C2))", zz(s5 - Q * Ca / (Ca + Cb)) and zz(U5.subs(Q1, s5) - Q**2 / (2 * (Ca + Cb))))
f5 = lambda z_: z_**2 / 4 + (60 - z_) ** 2 / 8
mn = minimize_scalar(f5, bounds=(0, 60), method="bounded")
check("基本5(2) 数値の最小は 20 μC・300 μJ、残り 40 μC、どちらも 10 V", abs(mn.x - 20) < 1e-4 and abs(mn.fun - 300) < 1e-6 and 20 / 2 == 10 and 40 / 4 == 10)
check("基本5(2) つなぐ前 900 μJ、差 600 μJ は3分の2", f5(60) == 900 and f5(60) - f5(20) == 600 and Rat(600, 900) == Rat(2, 3))
check("基本5 図1 U(0) = 450", f5(0) == 450)
check("基本5(3) 底の右では V1 > V2、左では V1 < V2", 30 / 2 > 30 / 4 and 10 / 2 < 50 / 4)
check("基本5 確かめ C2 → 0 で Q1 → Q・損なし、C2 → ∞ で Q1・U → 0", sp.limit(s5, Cb, 0) == Q and zz(sp.limit(U5.subs(Q1, s5), Cb, 0) - Q**2 / (2 * Ca)) and sp.limit(s5, Cb, sp.oo) == 0 and sp.limit(U5.subs(Q1, s5), Cb, sp.oo) == 0)
check("基本5 確かめ CV²/2：900 と 300 μJ", 2.0 * 30**2 / 2 == 900 and 6.0 * 10**2 / 2 == 300)
v5 = math.sqrt(2 * 900 / 6)
check("基本5 誤り1 V ≈ 17.3 V、電荷 ≈ 104 μC", shown(v5, "17.3") and shown(6 * v5, "104") and shown(6.0 * 17.3, "104"))
check("基本5 誤り2 30/30 なら 15 V と 7.5 V、U = 337.5 μJ", 30 / 2 == 15 and 30 / 4 == 7.5 and f5(30) == 337.5)
check("基本5 もう一歩 減る割合 C2/(C1+C2)", zz((U5.subs(Q1, Q) - U5.subs(Q1, s5)) / U5.subs(Q1, Q) - Cb / (Ca + Cb)))

# ── 基本6　電荷の層に厚みがあっても、引っぱる力は同じ ─────────────
Eu = sp.integrate(sg / t, (rr, 0, x)) / e0
check("基本6(1) E = σx/(ε0t)、f = σ²/(2ε0)", zz(Eu - sg * x / (e0 * t)) and zz(sp.integrate(sg / t * Eu, (x, 0, t)) - sg**2 / (2 * e0)))
for nm, prof in (("外側ほど濃い x²", lambda X: 3 * X**2), ("内側ほど濃い", lambda X: 3 * (1 - X) ** 2), ("まん中が濃い", lambda X: 6 * X * (1 - X)), ("符号が入れかわる", lambda X: 1 + 3 * math.cos(2 * math.pi * X))):
    val = quad(lambda X: prof(X) * quad(prof, 0, X)[0], 0, 1)[0]
    check(f"基本6(2) 層の中の並び方が「{nm}」でも f = (1/2)σ²/ε0", abs(val - 0.5) < 1e-9)
f6 = EPS0 * (3.0e6) ** 2 / 2
check("基本6(3) 39.8 ≈ 40 N/m²、1.5 mm", shown(f6, "39.8") and shown(f6, "40") and shown(f6 / (2.7e3 * 9.8) * 1e3, "1.5") and shown(39.8 / (2.7e3 * 9.8) * 1e3, "1.5"))
check("基本6 確かめ 大気圧の約2500分の1", abs(1.0e5 / f6 - 2500) / 2500 < 0.02)
check("基本6 誤り1 2倍なら 80 N/m²、3.0 mm", shown(2 * f6, "80") and shown(2 * f6 / (2.7e3 * 9.8) * 1e3, "3.0"))
check("基本6 誤り2 一様な層のまん中は σ/(2ε0)、ρ ∝ x² のまん中は σ/(8ε0)", zz(Eu.subs(x, t / 2) - sg / (2 * e0)) and zz(sp.integrate(3 * sg * rr**2 / t**3, (rr, 0, t / 2)) / e0 - sg / (8 * e0)))
E1, E2 = sp.symbols("E_1 E_2")
check("基本6 もう一歩 (ε0/2)(E2² − E1²) = σ(E1 + E2)/2", zz(e0 / 2 * (E2**2 - E1**2) - e0 * (E2 - E1) * (E1 + E2) / 2))

# ── 基本7　真下の正方形に集まる電荷 ─────────────────────
ell = sp.sqrt(s**2 + d**2)
Ez_q = -q * kc * d / ell**3
Ez_i = -q * kc * d / ell**3          # −q（深さ d）：向きは下（像へ向かう）
phi7 = kc * q * (1 / sp.sqrt(s**2 + (x - d) ** 2) - 1 / sp.sqrt(s**2 + (x + d) ** 2))
check("基本7(1) 平面の上の E_z は、q だけの分の2倍（ポテンシャルを微分したものと一致）", zz(sp.simplify(-sp.diff(phi7, x).subs(x, 0)) - 2 * Ez_q) and zz(Ez_q - Ez_i))
check("基本7(1) −2ε0 × (q/ε0) × Ω/(4π) = −qΩ/(2π)", zz(-2 * e0 * (q / e0) * A / (4 * pi) + q * A / (2 * pi)))
sig7 = lambda X, Y: -1 / (2 * math.pi * (X * X + Y * Y + 1) ** 1.5)
gx, gww = np.polynomial.legendre.leggauss(60)
sq = sum(wi * wj * sig7(xi, xj) for xi, wi in zip(gx, gww) for xj, wj in zip(gx, gww))
check("基本7(2) 1辺 2d の正方形の電荷は −q/3（面電荷密度の数値積分）", abs(sq + 1 / 3) < 1e-10)
disc = lambda w: -quad(lambda y: sig7(y, 0) * 2 * math.pi * y, 0, w)[0]
check("基本7(3) 円の中の割合（数値積分）：d で 0.293、√2 d で 0.423、√3 d で 0.500", shown(disc(1), "0.293") and shown(disc(math.sqrt(2)), "0.423") and abs(disc(math.sqrt(3)) - 0.5) < 1e-9 and disc(1) < 1 / 3 < disc(math.sqrt(2)))
check("基本7(3) tan60° = √3 ≈ 1.73、1/3 ≈ 0.333", shown(math.tan(math.radians(60)), "1.73") and shown(Rat(1, 3), "0.333"))
check("基本7(3) 円錐の立体角 2π(1 − cosθ)", zz(sp.integrate(2 * pi * sp.sin(x), (x, 0, t)) - 2 * pi * (1 - sp.cos(t))))
check("基本7 確かめ 平面全体 −q、真下の面電荷密度 −q/(2πd²)", abs(disc(np.inf) - 1) < 1e-8 and abs(sig7(0, 0) + 1 / (2 * math.pi)) < 1e-12)
check("基本7 誤り1 −qΩ/(4π) なら全体 −q/2、正方形 −q/6（円の値も半分）", Rat(1, 2) * Rat(1, 3) == Rat(1, 6))
check("基本7 誤り2 0.293 × 4/π ≈ 0.373 > 1/3 で、円ではさむ確かめは通ってしまう", shown(0.293 * 4 / math.pi, "0.373") and shown(disc(1) * 4 / math.pi, "0.373") and disc(1) < disc(1) * 4 / math.pi < disc(math.sqrt(2)) and disc(1) * 4 / math.pi > 1 / 3)
check("基本7 誤り2 頂点を通る円から 0.423 × 2/π ≈ 0.269 で、内側の円の 0.293 より小さい", shown(0.423 * 2 / math.pi, "0.269") and shown(disc(math.sqrt(2)) * 2 / math.pi, "0.269") and disc(math.sqrt(2)) * 2 / math.pi < disc(1))
sqh = lambda hgt: -sum(wi * wj * -hgt / (2 * math.pi * (xi**2 + xj**2 + hgt**2) ** 1.5) for xi, wi in zip(gx, gww) for xj, wj in zip(gx, gww))
sq_exact = lambda hgt: 4 * math.asin(1 / (1 + hgt**2)) / (2 * math.pi)  # 正方形の立体角 4 arcsin(1/(1+h²)) を 2π で割ったもの
check("基本7 もう一歩 高さを0に近づけると、立体角は 2π に近づく（割合 → 1）", abs(sqh(1) - sq_exact(1)) < 1e-9 and sq_exact(0.01) > 0.99)

# ── 基本8　等ポテンシャル線の図を疑う ────────────────────
X, Y, Z = sp.symbols("X Y Z", real=True)
al, be, ga = sp.symbols("alpha beta gamma", real=True)
lap = lambda f: sp.expand(sum(sp.diff(f, w, 2) for w in (X, Y, Z)))
check("基本8(2) β = −α、x² − y² = (x − y)(x + y)、線は直角", sp.solve(lap(al * X**2 + be * Y**2), be) == [-al] and zz(X**2 - Y**2 - (X - Y) * (X + Y)) and 1 * (-1) == -1)
check("基本8(2) 電場 (−2αx, 2αy)、流線 xy = 一定", zz(-sp.diff(al * (X**2 - Y**2), X) + 2 * al * X) and zz(-sp.diff(al * (X**2 - Y**2), Y) - 2 * al * Y) and zz(sp.diff(X * Y, X) * (-2 * al * X) + sp.diff(X * Y, Y) * (2 * al * Y)))
check("基本8(3) γ = −2α、tan²θ = 2、θ ≈ 54.7°", sp.solve(lap(al * (X**2 + Y**2) + ga * Z**2), ga) == [-2 * al] and shown(math.degrees(math.atan(math.sqrt(2))), "54.7") and abs(math.tan(math.radians(54.7)) - math.sqrt(2)) < 0.005)
r2 = X**2 + Y**2 + Z**2
check("基本8(3) r²(3cos²θ − 1) = 2z² − x² − y²", zz(r2 * (3 * Z**2 / r2 - 1) - (2 * Z**2 - X**2 - Y**2)))
fb = al * (X**2 + Y**2 - 2 * Z**2)
check("基本8 図2の右 流線 x²z = 一定（x-z 断面）", zz((sp.diff(X**2 * Z, X) * -sp.diff(fb, X) + sp.diff(X**2 * Z, Z) * -sp.diff(fb, Z)).subs(Y, 0)))
P4 = lambda th, rr_: 1 / math.sqrt(rr_**2 + 1 - 2 * rr_ * math.cos(th)) + 1 / math.sqrt(rr_**2 + 1 + 2 * rr_ * math.cos(th)) - 2 / rr_
zero = brentq(lambda th: P4(th, 200.0), 0.5, 1.3)
check("基本8(3) q、−2q、q の遠くのポテンシャルが0になる向きは、直接の和でも約 54.7°", shown(math.degrees(zero), "54.7"))
check("基本8 確かめ x² − 3y² は ∇² = −4、x² + y² − z² は 2。線は ±30°", lap(X**2 - 3 * Y**2) == -4 and lap(X**2 + Y**2 - Z**2) == 2 and close(math.degrees(math.atan(1 / math.sqrt(3))), 30, 1e-9))
g8 = 1 / sp.sqrt(X**2 + Y**2 + (Z - 1) ** 2) + 1 / sp.sqrt(X**2 + Y**2 + (Z + 1) ** 2)
H = [sp.diff(g8, w, 2).subs({X: 0, Y: 0, Z: 0}) for w in (X, Y, Z)]
check("基本8 確かめ 等しい2つの電荷のまん中：2z² − x² − y² の正の定数倍", H[0] == H[1] and H[2] == -2 * H[0] and H[2] > 0 and sp.diff(g8, Z).subs({X: 0, Y: 0, Z: 0}) == 0)
check("基本8 誤り1 γ = −α なら ∇²φ = 2α", lap(al * (X**2 + Y**2 - Z**2)) == 2 * al)
check("基本8 もう一歩 x³ − 3xy² はラプラス方程式を満たし、線は x = 0 と x = ±√3 y（60° ずつ）", lap(X**3 - 3 * X * Y**2) == 0 and all(zz((X**3 - 3 * X * Y**2).subs(X, w * Y)) for w in (0, sp.sqrt(3), -sp.sqrt(3))) and close(math.degrees(math.atan2(1, math.sqrt(3))), 30, 1e-9))

# ── 基本9　形を見て、最初に残る項を当てる ──────────────────
def moments(ch):
    q0 = sp.expand(sum(w for w, _ in ch))
    p = [sp.expand(sum(w * v[i] for w, v in ch)) for i in range(3)]
    m = sp.Matrix(3, 3, lambda i, j: sp.expand(sum(w * (3 * v[i] * v[j] - (sum(c_**2 for c_ in v) if i == j else 0)) for w, v in ch)))
    return q0, p, m


sqr = [(q, (d, d, 0)), (q, (-d, -d, 0)), (-q, (-d, d, 0)), (-q, (d, -d, 0))]
cube = [(q * i * j * l, (i * d, j * d, l * d)) for i in (1, -1) for j in (1, -1) for l in (1, -1)]
tet = [(q, (d, d, d)), (q, (d, -d, -d)), (q, (-d, d, -d)), (q, (-d, -d, d)), (-4 * q, (0, 0, 0))]
q0, p_, Ma = moments(sqr)
check("基本9(1) (a) Q = 0、p = 0、Q_xy = Q_yx = 12qd² だけ", q0 == 0 and p_ == [0, 0, 0] and Ma == sp.Matrix([[0, 12 * q * d**2, 0], [12 * q * d**2, 0, 0], [0, 0, 0]]))
for nm, ch in (("(b)", cube), ("(c)", tet)):
    q0, p_, M_ = moments(ch)
    check(f"基本9(1) {nm} 全電荷・双極子・4重極がすべて0", q0 == 0 and p_ == [0, 0, 0] and M_ == sp.zeros(3, 3))
tv = {v for w, v in tet if v != (0, 0, 0)}
check("基本9(1) (c) の頂点の組は、z 軸・x 軸のまわりの 180° の回転と、x → y → z の入れかえで変わらない", all({f_(*v) for v in tv} == tv for f_ in (lambda x_, y_, z_: (-x_, -y_, z_), lambda x_, y_, z_: (x_, -y_, -z_), lambda x_, y_, z_: (y_, z_, x_))))
Pm = sp.Matrix([[1, -1, 0], [1, 1, 0], [0, 0, sp.sqrt(2)]]) / sp.sqrt(2)
check("基本9(2) P は直交行列、AP の途中の行列、PᵀAP = 12qd² diag(1, −1, 0)", sp.simplify(Pm.T * Pm) == sp.eye(3) and sp.simplify(Ma * Pm - 12 * q * d**2 / sp.sqrt(2) * sp.Matrix([[1, 1, 0], [1, -1, 0], [0, 0, 0]])) == sp.zeros(3, 3) and sp.simplify(Pm.T * Ma * Pm) == sp.diag(12 * q * d**2, -12 * q * d**2, 0))
new = [(w, tuple(sp.simplify(sum(Pm[i, k] * v[i] for i in range(3))) for k in range(3))) for w, v in sqr]
check("基本9(2) 新しい軸では、q が1つめの軸、−q が2つめの軸の上の距離 √2 d。直接の計算も同じ", all(sorted(map(abs, map(lambda c_: sp.simplify(c_ / d), v))) == [0, 0, sp.sqrt(2)] for _, v in new) and sp.simplify(moments(new)[2] - sp.diag(12 * q * d**2, -12 * q * d**2, 0)) == sp.zeros(3, 3))
check("基本9(2) 6qD² = 12qd²（D = √2 d）", zz(6 * q * (sp.sqrt(2) * d) ** 2 - 12 * q * d**2))
check("基本9(3) 固有値 12qd²、−12qd²、0", set(sp.simplify(k_) for k_ in Ma.eigenvals()) == {12 * q * d**2, -12 * q * d**2, sp.Integer(0)})
D2 = math.sqrt(2)
ex9 = 1 / (10 - D2) + 1 / (10 + D2) - 2 / math.sqrt(100 + 2)
check("基本9 確かめ r = 10d：4重極の項 6.00×10⁻³、直接の和 6.05×10⁻³、違い1%ほど", shown(6 / 1000 * 1e3, "6.00") and shown(ex9 * 1e3, "6.05") and 0.005 < ex9 / 0.006 - 1 < 0.015)
check("基本9 確かめ 対角の和はどちらの軸でも0", Ma.trace() == 0 and sp.simplify((Pm.T * Ma * Pm).trace()) == 0)
ex9b = 2 / math.sqrt(100 + 2) - 1 / (10 - D2) - 1 / (10 + D2)
check("基本9 誤り1 (1,1,0) の向きで正、(−1,1,0) の向きで負", ex9 > 0 > ex9b)
nod = lambda ch: sp.Matrix(3, 3, lambda i, j: sp.expand(sum(w * 3 * v[i] * v[j] for w, v in ch)))
check("基本9 誤り2 −r²δ を落とすと (c) は対角 12qd²・和 36qd²、(a)(b) と (2) は同じ答え", nod(tet)[0, 0] == 12 * q * d**2 and nod(tet).trace() == 36 * q * d**2 and nod(sqr) == Ma and nod(cube) == sp.zeros(3, 3) and sp.simplify(nod(new) - moments(new)[2]) == sp.zeros(3, 3))
far = lambda ch, n_, r_: sum(float(w.subs(q, 1)) / np.linalg.norm(r_ * n_ - np.array([float(sp.sympify(c_).subs(d, 1)) for c_ in v])) for w, v in ch)
nn = np.array([0.48, 0.6, 0.64])
for nm, ch in (("(b)", cube), ("(c)", tet)):
    r1, r2_ = far(ch, nn, 40.0), far(ch, nn, 80.0)
    check(f"基本9(1) {nm} 遠くのポテンシャルは、距離2倍で 1/8 より小さくなる（4重極より速く弱まる）", abs(r2_ / r1) < 0.08)
r1, r2_ = far(sqr, nn, 40.0), far(sqr, nn, 80.0)
check("基本9(1) (a) は、距離2倍で約 1/8（1/r³）", abs(r2_ / r1 - 1 / 8) < 0.002)

# ── 基本10　導体球に吸いこまれる流線の束 ──────────────────
ch = sp.symbols("chi", positive=True)
fl = sp.integrate(3 * E0 * sp.cos(ch) * 2 * pi * R**2 * sp.sin(ch), (ch, 0, pi / 2))
check("基本10(1) 半球に入る流束 3πR²E0（円板の3倍）", zz(fl - 3 * pi * R**2 * E0) and zz(fl / (pi * R**2 * E0) - 3))
check("基本10(2) 束の半径 √3 R ≈ 1.73R、着く点 s∞/√3", zz(sp.sqrt(fl / (pi * E0)) - sp.sqrt(3) * R) and shown(math.sqrt(3), "1.73"))
part = sp.integrate(3 * E0 * sp.cos(ch) * 2 * pi * R**2 * sp.sin(ch), (ch, 0, t))
check("基本10(2) 角 χ までの流束 3πE0(R sinχ)²", zz(part - 3 * pi * E0 * (R * sp.sin(t)) ** 2))
ring = sp.integrate(E0 * (1 - R**3 / s**3) * 2 * pi * s, (s, R, S))
check("基本10(3) 輪の流束 πE0(S² + 2R³/S − 3R²)、合計から s∞² = S² + 2R³/S", zz(ring - pi * E0 * (S**2 + 2 * R**3 / S - 3 * R**2)) and zz(ring + fl - pi * E0 * (S**2 + 2 * R**3 / S)))
check("基本10(3) S² + 2R³/S は S > R で増える（S = 2R のほかに答えはない）", zz(sp.diff(S**2 + 2 * R**3 / S, S) - 2 * (S**3 - R**3) / S**2))
check("基本10(3) S = R で 3R²、S = 2R で 5R²", (S**2 + 2 * R**3 / S).subs(S, R) == 3 * R**2 and (S**2 + 2 * R**3 / S).subs(S, 2 * R) == 5 * R**2)


def efield(z_, s_):
    rad = math.hypot(z_, s_)
    ct, st = z_ / rad, s_ / rad
    Er, Et = (1 + 2 / rad**3) * ct, -(1 - 1 / rad**3) * st
    return Er * ct - Et * st, Er * st + Et * ct


def follow(si):
    """遠く（z = −60）から流線をたどり、球に着いた点か、赤道の面を通った点の、軸からの距離を返す（R = 1）"""
    hit = lambda tt, y_: math.hypot(*y_) - 1.0005
    hit.terminal = True
    eq_ = lambda tt, y_: y_[0]
    eq_.terminal = True
    def rhs(tt, y_):
        u_x, u_s = efield(*y_)
        m_ = math.hypot(u_x, u_s)
        return [u_x / m_, u_s / m_]
    so = solve_ivp(rhs, (0, 200), [-60.0, si], events=(hit, eq_), rtol=1e-9, atol=1e-11)
    return ("球" if len(so.t_events[0]) else "赤道", so.y[1, -1])


w1, w2, w3 = follow(math.sqrt(3) / 2), follow(math.sqrt(5)), follow(1.0)
check("基本10 流線をたどる計算：s∞ = (√3/2)R は球の s = R/2 に着く", w1[0] == "球" and abs(w1[1] - 0.5) < 2e-3)
check("基本10 流線をたどる計算：s∞ = √5 R は赤道の面を 2R で通る", w2[0] == "赤道" and abs(w2[1] - 2) < 2e-3)
check("基本10 流線をたどる計算：s∞ = R は s = R/√3 に着く", w3[0] == "球" and abs(w3[1] - 1 / math.sqrt(3)) < 2e-3)
check("基本10 流線をたどる計算：1.72R は球に入り、1.75R は赤道の面を通りぬける（境目が √3 R）", follow(1.72)[0] == "球" and follow(1.75)[0] == "赤道")
zc = sp.symbols("z_c", real=True)
rs = sp.sqrt(s**2 + zc**2)
psi = s**2 * (1 + 2 * R**3 / rs**3)
Er_, Et_ = E0 * (1 + 2 * R**3 / rs**3) * zc / rs, -E0 * (1 - R**3 / rs**3) * s / rs
Ez_, Es_ = Er_ * zc / rs - Et_ * s / rs, Er_ * s / rs + Et_ * zc / rs
check("基本10 もう一歩・図2 s²(1 + 2R³/r³) は流線に沿って一定。r = R で 3s²、z = 0 で S² + 2R³/S", zz(sp.simplify(sp.diff(psi, zc) * Ez_ + sp.diff(psi, s) * Es_)) and zz(psi.subs(zc, sp.sqrt(R**2 - s**2)) - 3 * s**2) and zz(psi.subs(zc, 0) - (s**2 + 2 * R**3 / s)))
eq10 = lambda ep: brentq(lambda rd: (rd * math.cos(ep)) ** 2 * (1 + 2 / rd**3) - 3, 1 + 1e-9, 1.5) - 1  # 赤道から角 ep の所での、√3 R の流線の、球の面からの高さ（R = 1）
check("基本10(3) √3 R の流線は、電場が0の赤道に、面と 45° をなして近づく（高さ/横の比 → 1）", all(abs(eq10(ep) / ep - 1) < 0.01 for ep in (0.02, 0.005)) and efield(0.0, 1.0) == (0.0, 0.0))
check("基本10 赤道の面の E_z = E0(1 − R³/s³)", zz(Ez_.subs(zc, 0) - E0 * (1 - R**3 / s**3)))
check("基本10 E_z は z と −z で等しく、軸から離れる成分は逆", zz(Ez_.subs(zc, -zc) - Ez_) and zz(Es_.subs(zc, -zc) + Es_))
check("基本10 確かめ S → ∞ で s∞/S → 1、表面の電荷 3πε0R²E0", sp.limit(sp.sqrt(S**2 + 2 * R**3 / S) / S, S, sp.oo) == 1 and zz(e0 * fl - 3 * pi * e0 * R**2 * E0))
check("基本10 誤り2 6πR²E0 なら √6 R ≈ 2.45R", shown(math.sqrt(6), "2.45") and zz(2 * pi * R**2 * 3 * E0 - 6 * pi * R**2 * E0))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
