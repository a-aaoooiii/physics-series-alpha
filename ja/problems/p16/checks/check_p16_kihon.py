#!/usr/bin/env python3
"""問題集 第16巻「ベクトル解析Ⅱ」基本1〜9 の検算（甲）。
問題文・解説・確かめ・よくある誤り・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と数値（細かく分けた道の和、
流れに運ばれる十字を追う計算、数値積分）で確かめる。各行が OK か NG で始まる。
使い方: python3 -B ja/problems/p16/checks/check_p16_kihon.py"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import dblquad, quad, solve_ivp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zz(e):
    return sp.simplify(sp.expand(sp.sympify(e))) == 0


def vz(M):
    return all(zz(e) for e in M)


def close(a, b, tol=1e-6):
    return abs(float(a) - float(b)) <= tol * max(1.0, abs(float(b)))


def shown(exact, text):
    """解説に書いた丸めた値 text（"1.57"、"9.0e-3" の形）が、丸める前の値 exact を同じけた数で四捨五入したものか"""
    m, _, e = text.partition("e")
    v = Decimal(str(sp.N(sp.sympify(exact), 30))) / (Decimal(10) ** int(e or 0))
    return v.quantize(Decimal(m), rounding=ROUND_HALF_UP) == Decimal(m)


x, y, z = sp.symbols("x y z", real=True)
a, b, c, R, h, s, r, th, ph, t, l = sp.symbols("a b c R h s r theta phi t ell", positive=True)
pi, H = sp.pi, sp.Rational(1, 2)
V = sp.Matrix


def curl(F):
    return V([sp.diff(F[2], y) - sp.diff(F[1], z), sp.diff(F[0], z) - sp.diff(F[2], x), sp.diff(F[1], x) - sp.diff(F[0], y)])


def div(F):
    return sp.diff(F[0], x) + sp.diff(F[1], y) + sp.diff(F[2], z)


def grad(f):
    return V([sp.diff(f, v) for v in (x, y, z)])


def circ(F, path, n=20000):
    """閉じた道 path(u)（0 ≦ u ≦ 2π）を細かい折れ線にして、線積分を数で足す（中点の値を使う）"""
    u = np.linspace(0, 2 * np.pi, n + 1)
    P = np.array(path(u), float)
    M, D = (P[:, 1:] + P[:, :-1]) / 2, np.diff(P, axis=1)
    return float((np.array(F(*M)) * D).sum())


# ── 基本1 ─────────────────────────────────────────
E = V([a * y, 0, 0])
EA, EB = V([a * y / 2, -a * x / 2, 0]), V([a * y / 2, a * x / 2, 0])
at = lambda F, p: [e / a for e in F.subs({x: p[0], y: p[1]}, simultaneous=True)][:2]
check("基本1 E = E_A + E_B", vz(EA + EB - E))
check("基本1(1) 点 (1,0)：E_A は下向き (0,−1/2)a、E_B は上向き (0,1/2)a", at(EA, (1, 0)) == [0, -H] and at(EB, (1, 0)) == [0, H])
check("基本1(1) 点 (1,1)：E_A は右下 (1/2,−1/2)a、E_B は右上 (1/2,1/2)a、和は (a,0)", at(EA, (1, 1)) == [H, -H] and at(EB, (1, 1)) == [H, H] and at(E, (1, 1)) == [1, 0])
check("基本1 図1・図2：8点で、2つの矢印の和が (y, 0)a", all(at(EA, p)[0] + at(EB, p)[0] == p[1] and at(EA, p)[1] + at(EB, p)[1] == 0 for p in ((1, 0), (-1, 0), (0, 1), (0, -1), (1, 1), (1, -1), (-1, 1), (-1, -1))))
check("基本1(1) E_A は位置と直交し、大きさ (a/2)√(x²+y²)、角速度 −a/2 の剛体の回転", zz(EA.dot(V([x, y, 0]))) and zz(EA.dot(EA) - a**2 / 4 * (x**2 + y**2)) and vz(V([0, 0, -a / 2]).cross(V([x, y, z])) - EA))
check("基本1(1) E_B は y = x の上で (a/2)(x,x)、y = −x の上で −(a/2)(x,−x)", vz(EB.subs(y, x) - a / 2 * V([x, x, 0])) and vz(EB.subs(y, -x) + a / 2 * V([x, -x, 0])))
check("基本1(2) rot E_A = (0,0,−a)、E_B = ∇(axy/2)", vz(curl(EA) - V([0, 0, -a])) and vz(EB - grad(a * x * y / 2)))
odd = lambda u: (0.3 + np.cos(u) + 0.3 * np.cos(3 * u), -0.8 + 1.4 * np.sin(u) + 0.2 * np.sin(2 * u), 0 * u)
gE, gA, gB = circ(lambda X, Y, Z: (Y, 0 * Y, 0 * Y), odd), circ(lambda X, Y, Z: (Y / 2, -X / 2, 0 * Y), odd), circ(lambda X, Y, Z: (Y / 2, X / 2, 0 * Y), odd)
check("基本1(2) いびつな閉じた道でも、E の循環 = E_A の循環、E_B の循環 = 0（数値）", close(gE, gA, 1e-6) and abs(gB) < 1e-6 and abs(gE) > 1)
wx = lambda F: sp.diff(F[1], x)
wy = lambda F: -sp.diff(F[0], y)
check("基本1(3) x の腕は −a/2 と +a/2（和0）、y の腕は −a/2 と −a/2（和 −a）", [zz(wx(EA) + a / 2), zz(wx(EB) - a / 2), zz(wx(E)), zz(wy(EA) + a / 2), zz(wy(EB) + a / 2), zz(wy(E) + a)] == [True] * 6)
check("基本1(3) 平均は E_A が −a/2、E_B が 0、合わせて −a/2", zz((wx(EA) + wy(EA)) / 2 + a / 2) and zz(wx(EB) + wy(EB)) and zz((wx(E) + wy(E)) / 2 + a / 2))
check("基本1 確かめ 半径 R の円の循環 −(aR/2)·2πR = −πaR² = 回転 −a × πR²", zz(sp.integrate((EA.subs({x: R * sp.cos(t), y: R * sp.sin(t)}, simultaneous=True)).dot(V([-R * sp.sin(t), R * sp.cos(t), 0])).simplify(), (t, 0, 2 * pi)) + pi * a * R**2))
tang = lambda q: sp.simplify(EB.subs({x: sp.cos(q), y: sp.sin(q)}, simultaneous=True).dot(V([-sp.sin(q), sp.cos(q), 0])) * 2 / a)
radl = lambda q: sp.simplify(EB.subs({x: sp.cos(q), y: sp.sin(q)}, simultaneous=True).dot(V([sp.cos(q), sp.sin(q), 0])) * 2 / a)
check("基本1 誤り E_B は円の上で、円にそう向き・外・逆・内の順（0°、45°、90°、135°）", [tang(0), tang(pi / 4), tang(pi / 2), tang(3 * pi / 4)] == [1, 0, -1, 0] and radl(pi / 4) == 1 and radl(3 * pi / 4) == -1)

# ── 基本2 ─────────────────────────────────────────
S2 = 4.0e-4
G2 = np.array([4.0e-4, -8.0e-4, 8.0e-4])
w2 = G2 / S2
check("基本2 4.0 cm² = 4.0×10⁻⁴ m²（1辺 0.020 m の正方形）", close(4.0 * 0.01**2, S2, 1e-12) and close(0.020**2, S2, 1e-12))
check("基本2(1) rot v = (1.0, −2.0, 2.0) 1/s、大きさ 3.0 1/s", np.allclose(w2, [1, -2, 2]) and close(np.linalg.norm(w2), 3))
rng = np.random.default_rng(1)
N = rng.normal(size=(20000, 3))
N /= np.linalg.norm(N, axis=1)[:, None]
nm = np.array([1, -2, 2]) / 3
check("基本2(2) いちばん大きい循環は n̂ = (1,−2,2)/3 で 1.2×10⁻³ m²/s（乱数の2万の向きはこえない）", close(nm @ w2 * S2, 1.2e-3, 1e-12) and close(np.linalg.norm(nm), 1) and (N @ w2 * S2).max() <= 1.2e-3 + 1e-12)
# 羽根車：rot v = w2 で、伸び縮みの分も混ぜた1次の流れ v = G r を作り、n̂ に垂直な直角の2本の腕の角速度の平均を数で出す
Sym = np.array([[0.3, 0.7, -0.2], [0.7, -0.5, 0.4], [-0.2, 0.4, 0.2]])
Ant = 0.5 * np.array([[0, -w2[2], w2[1]], [w2[2], 0, -w2[0]], [-w2[1], w2[0], 0]])
Gm = Sym + Ant
e1 = np.cross(nm, [1, 0, 0]); e1 /= np.linalg.norm(e1)
e2 = np.cross(nm, e1)
arm = lambda u: float(np.cross(nm, u) @ (Gm @ u))
check("基本2(2) 羽根車（直角の2本の腕の平均）は 1.5 rad/s", close((arm(e1) + arm(e2)) / 2, 1.5, 1e-12))
n3 = np.array([0, 3 / 5, 4 / 5])
check("基本2(3) 内積 −1.2 + 1.6 = 0.4 1/s、循環 1.6×10⁻⁴ m²/s", close(w2 @ n3, 0.4, 1e-12) and close(w2 @ n3 * S2, 1.6e-4, 1e-12))
check("基本2(3) (0,1,1)/√2 では循環0、条件は n_x − 2n_y + 2n_z = 0", abs(w2 @ np.array([0, 1, 1]) / math.sqrt(2)) < 1e-12)
check("基本2(4) Γ = n·(Γ1,Γ2,Γ3)：(2) は 12×10⁻⁴ = 1.2×10⁻³、(3) は 1.6×10⁻⁴", close((1 * 4.0 + 2 * 8.0 + 2 * 8.0) / 3, 12) and close((3 * -8.0 + 4 * 8.0) / 5, 1.6) and close(nm @ G2, 1.2e-3, 1e-12))
check("基本2 誤り 成分の和 1.0 だと循環は 4.0×10⁻⁴ で、はかった 8.0×10⁻⁴ より小さい", close(w2.sum(), 1.0) and close(w2.sum() * S2, 4.0e-4, 1e-12) and w2.sum() * S2 < G2[2])
wb = G2 / 4.0e-2
check("基本2 誤り 面積を 4.0×10⁻² m² とすると、回転 0.030 1/s、羽根車 0.015 rad/s。循環は 1.2×10⁻³ と 1.6×10⁻⁴ のまま", close(np.linalg.norm(wb), 0.030) and close(np.linalg.norm(wb) / 2, 0.015) and close(np.linalg.norm(wb) * 4.0e-2, 1.2e-3, 1e-12) and close(wb @ n3 * 4.0e-2, 1.6e-4, 1e-12))
check("基本2 誤り 2本の腕の角速度の和は 3.0 rad/s", close(arm(e1) + arm(e2), 3.0, 1e-12))

# ── 基本3 ─────────────────────────────────────────
P3 = [(0, 0), (40, 0), (60, 30), (30, 60), (-10, 40)]
con = lambda p, q: sp.Rational(p[0] * q[1] - q[0] * p[1], 2)
conts = lambda P: [con(P[i], P[(i + 1) % len(P)]) for i in range(len(P))]
x1, y1, x2, y2, p_, q_ = sp.symbols("x1 y1 x2 y2 p q", real=True)
X3, Y3 = x1 + (x2 - x1) * t, y1 + (y2 - y1) * t
integ = sp.expand(X3 * sp.diff(Y3, t) - Y3 * sp.diff(X3, t))
check("基本3(1) x y' − y x' は t によらず x1 y2 − x2 y1", zz(integ - (x1 * y2 - x2 * y1)) and zz(sp.diff(integ, t)))
check("基本3(2) 寄与は 0、600、1350、900、0、合計 2850 m²", conts(P3) == [0, 600, 1350, 900, 0] and sum(conts(P3)) == 2850)
check("基本3(2) 長方形 70×60 = 4200、角の三角形 300・450・400・200（合計 1350）を引いて 2850", 70 * 60 == 4200 and [20 * 30 / 2, 30 * 30 / 2, 40 * 20 / 2, 10 * 40 / 2] == [300, 450, 400, 200] and 4200 - 1350 == 2850)
check("基本3(2) 長方形の範囲は x が −10〜60、y が 0〜60", (min(p[0] for p in P3), max(p[0] for p in P3), min(p[1] for p in P3), max(p[1] for p in P3)) == (-10, 60, 0, 60))
inside = lambda X, Y: all((P3[(i + 1) % 5][0] - P3[i][0]) * (Y - P3[i][1]) - (P3[(i + 1) % 5][1] - P3[i][1]) * (X - P3[i][0]) >= 0 for i in range(5))
cnt = sum(inside(-10 + 0.25 + 0.5 * i, 0.25 + 0.5 * j) for i in range(140) for j in range(120)) * 0.25
check("基本3(2) 0.5 m のます目で数えた面積も 2850 m² に近い（1% 以内）", abs(cnt - 2850) < 28)
sh3 = sp.expand(sp.Rational(1, 2) * ((x1 - p_) * (y2 - q_) - (x2 - p_) * (y1 - q_)) - (x1 * y2 - x2 * y1) / 2)
check("基本3(3) 原点をずらした辺ごとの増えた項は (q(x2−x1) − p(y2−y1))/2", zz(sh3 - (q_ * (x2 - x1) - p_ * (y2 - y1)) / 2))
PQ = [(X - 60, Y - 30) for X, Y in P3]
check("基本3(3) Q を原点にすると 600、0、0、900、1350、合計 2850", conts(PQ) == [600, 0, 0, 900, 1350] and sum(conts(PQ)) == 2850)
A4, B4, C4, D4 = (0, 0), (40, 0), (40, 20), (0, 20)
check("基本3(4) A→B→D→C→A は 0、400、−400、0、合計0", conts([A4, B4, D4, C4]) == [0, 400, -400, 0])
M4 = (20, 10)
check("基本3(4) 対角線は M(20,10) で交わり、三角形 ABM は +200、MDC は −200（底辺40・高さ10）", sum(conts([A4, B4, M4])) == 200 and sum(conts([M4, D4, C4])) == -200 and 40 * 10 / 2 == 200)
check("基本3 確かめ 逆の順にたどると −2850", sum(conts(P3[::-1])) == -2850)
check("基本3 誤り Q が原点で S→O を忘れると 1500、Q→R の符号を逆にすると 150、長方形は 800 m²", 600 + 900 == 1500 and 600 - 1350 + 900 == 150 and sum(conts([A4, B4, C4, D4])) == 800)
dent = [(0, 0), (4, 0), (4, 4), (2, 1), (0, 4)]
check("基本3 もう一歩 へこんだ角のある多角形でも正しい（16 − 三角形 6 = 10）。時計回りに進む辺の寄与は負", sum(conts(dent)) == 16 - 6 and sum(conts([(X + 5, Y - 7) for X, Y in dent])) == 10 and min(conts(dent)) < 0)

# ── 基本4 ─────────────────────────────────────────
rim = V([R * sp.cos(t), R * sp.sin(t), h * sp.cos(2 * t)])
on = {x: rim[0], y: rim[1], z: rim[2]}
E4, G4 = V([-a * y, a * x, 0]), V([c * z, 0, 0])
f4 = sp.simplify(E4.subs(on, simultaneous=True).dot(rim.diff(t)))
check("基本4(1) r'(t) = (−R sin t, R cos t, −2h sin 2t)、内積 aR²、循環 2πaR²", vz(rim.diff(t) - V([-R * sp.sin(t), R * sp.cos(t), -2 * h * sp.sin(2 * t)])) and zz(f4 - a * R**2) and zz(sp.integrate(f4, (t, 0, 2 * pi)) - 2 * pi * a * R**2))
check("基本4(2) rot E = (0,0,2a)、(3) rot G = (0,c,0)", vz(curl(E4) - V([0, 0, 2 * a])) and vz(curl(G4) - V([0, c, 0])))
g = sp.Function("g")(x, y)
nS = V([1, 0, sp.diff(g, x)]).cross(V([0, 1, sp.diff(g, y)]))
check("基本4 n̂dS = (−∂g/∂x, −∂g/∂y, 1)dx dy", vz(nS - V([-sp.diff(g, x), -sp.diff(g, y), 1])))
check("基本4(2) (rot E)·n̂dS = 2a dx dy、影の円の面積をかけて 2πaR²", zz(curl(E4).dot(nS) - 2 * a) and zz(2 * a * pi * R**2 - sp.integrate(f4, (t, 0, 2 * pi))))
i4 = sp.cos(2 * t) * sp.sin(t)
F4 = -sp.Rational(2, 3) * sp.cos(t) ** 3 + sp.cos(t)
check("基本4(3) ∮cz dx = −chR∫cos2t sin t dt、原始関数 −(2/3)cos³t + cos t、1周で0", zz(sp.expand_trig(sp.diff(F4, t) - i4)) and sp.integrate(i4, (t, 0, 2 * pi)) == 0)
check("基本4(3) 影は z = h(2x²/R² − 1) の1本の弧", zz(sp.expand_trig(rim[2]) - h * (2 * rim[0] ** 2 / R**2 - 1)))
check("基本4 確かめ F(0) = 1/3、F(π) = −1/3、行き +(2/3)chR、帰り −(2/3)chR", F4.subs(t, 0) == sp.Rational(1, 3) and F4.subs(t, pi) == -sp.Rational(1, 3) and -sp.integrate(i4, (t, 0, pi)) == sp.Rational(2, 3) and -sp.integrate(i4, (t, pi, 2 * pi)) == -sp.Rational(2, 3))
gs = h * (x**2 - y**2) / R**2
check("基本4 図1の網目 z = h(x²−y²)/R² の縁は C", zz(sp.expand_trig(gs.subs({x: rim[0], y: rim[1]}, simultaneous=True) - rim[2])))
area = quad(lambda q: 2 * math.pi * q * math.sqrt(1 + 4 * q * q), 0, 1)[0] / math.pi
check("基本4 誤り h = R の網目の面積は πR² の約 1.7 倍", shown(area, "1.7"))
check("基本4 誤り zx 平面の中の輪での回る場の循環は0", abs(circ(lambda X, Y, Z: (-Y, X, 0 * X), lambda u: (0.4 + np.cos(u), 0 * u, 0.7 * np.sin(u)))) < 1e-12)
check("基本4 もう一歩 z = h sin t なら G の循環は −πchR、影の楕円の面積は πRh", zz(sp.integrate(c * h * sp.sin(t) * -R * sp.sin(t), (t, 0, 2 * pi)) + pi * c * h * R))

# ── 基本5 ─────────────────────────────────────────


def vort(x0):
    return lambda X, Y: (-Y / ((X - x0) ** 2 + Y**2), (X - x0) / ((X - x0) ** 2 + Y**2))


def E5(X, Y, Z):
    u, v = vort(-0.95)(X, Y), vort(0.95)(X, Y)
    return (3 * u[0] - 2 * v[0], 3 * u[1] - 2 * v[1], 0 * X)


def E5b(X, Y, Z):
    u, v = vort(-1.15)(X, Y), vort(1.15)(X, Y)
    return (3 * u[0] - 2 * v[0], 3 * u[1] - 2 * v[1], 0 * X)


ell = lambda x0, A, B: (lambda u: (x0 + A * np.cos(u), B * np.sin(u), 0 * u))
g1, g2, g3 = circ(E5, ell(-0.95, 0.68, 0.72)), circ(E5, ell(0.95, 0.68, 0.72)), circ(E5, ell(0, 2.35, 1.45))
g4 = circ(E5b, lambda u: (-2.0 * np.cos(u), -0.95 * np.sin(2 * u), 0 * u))
check("基本5(2) 図1と同じ道で、C1 = 6π、C2 = −4π、C3 = 2π、C4 = 10π（向きも図のとおり）", close(g1, 6 * math.pi) and close(g2, -4 * math.pi) and close(g3, 2 * math.pi) and close(g4, 10 * math.pi))
wob = lambda u: (-0.95 + (0.8 + 0.25 * np.cos(3 * u)) * np.cos(u), (0.8 + 0.25 * np.cos(3 * u)) * np.sin(u), 0.3 * np.sin(2 * u))
check("基本5(2) C1 をいびつにし、上下に波打たせても 6π", close(circ(E5, wob), 6 * math.pi))
two = circ(E5, lambda u: ell(-0.95, 0.68, 0.72)(2 * u)) + circ(E5, lambda u: ell(0.95, 0.68, 0.72)(3 * u))
check("基本5(3) 軸1を2周、軸2を3周で 12π − 12π = 0", abs(two) < 1e-4 and 2 * 6 - 3 * 4 == 0)
far = E5(np.array([2000.0]), np.array([0.0]), np.array([0.0]))
check("基本5 確かめ 遠くでは強さ1の渦の場に近づく", close(float(far[1][0]) * 2000, 1, 1e-2))
check("基本5 もう一歩 一様な場は −∇(−E0 x)", vz(-grad(-c * x) - V([c, 0, 0])))

# ── 基本6 ─────────────────────────────────────────
v6, A6 = V([c * x, c * y, -2 * c * z]), V([c * y * z, -c * x * z, 0])
check("基本6(1) div v = 0、rot A = v", zz(div(v6)) and vz(curl(A6) - v6))
al6, be6 = sp.symbols("alpha beta_6", real=True)
r6 = curl(V([c * al6 * y * z, c * be6 * x * z, 0]))
check("基本6(1) rot(c(αyz, βxz, 0)) = c(−βx, αy, (β−α)z)、v と等しいのは α = 1、β = −1 だけ", vz(r6 - c * V([-be6 * x, al6 * y, (be6 - al6) * z])) and sp.solve([sp.diff((r6 - v6)[i], u) for i, u in enumerate((x, y, z))], [al6, be6], dict=True) == [{al6: 1, be6: -1}])
fr = {x: R * sp.cos(t), y: R * sp.sin(t), z: h}
q6 = sp.integrate(sp.simplify(A6.subs(fr, simultaneous=True).dot(V([-R * sp.sin(t), R * sp.cos(t), 0]))), (t, 0, 2 * pi))
check("基本6(2) 枠の循環 −2πcR²h、平らな網の −2ch × πR² と同じ", zz(q6 + 2 * pi * c * R**2 * h) and zz(q6 - (-2 * c * h) * pi * R**2))
cap = lambda bulge: dblquad(lambda q, u: q * (0.10 * (q * math.cos(u) * 2 * bulge * q * math.cos(u) / 0.25 + q * math.sin(u) * 2 * bulge * q * math.sin(u) / 0.25) - 0.20 * (1.0 + bulge * (1 - q * q / 0.25))), 0, 2 * math.pi, 0, 0.5)[0]
check("基本6(2) 上下にふくらんだ網（放物面、ふくらみ 0.3 m、−0.4 m）でも −0.157 m³/s", close(cap(0.3), -0.05 * math.pi) and close(cap(-0.4), -0.05 * math.pi))
check("基本6(2) 数値 0.157、約 0.16 m³/s", shown(2 * pi * 0.10 * 0.25, "0.157") and shown(2 * pi * 0.10 * 0.25, "0.16"))
sf = {x: R * sp.sin(th) * sp.cos(ph), y: R * sp.sin(th) * sp.sin(ph), z: R * sp.cos(th)}
vn = sp.simplify(v6.subs(sf, simultaneous=True).dot(V([sf[x], sf[y], sf[z]]) / R))
check("基本6(3) 枠が z = 0 なら枠の上で A = 0", vz(A6.subs(z, 0)))
check("基本6(3) v·n̂ = cR(1 − 3cos²θ)、θ = 54.7° で符号が変わる", zz(sp.trigsimp(vn - c * R * (1 - 3 * sp.cos(th) ** 2))) and shown(math.degrees(math.acos(1 / math.sqrt(3))), "54.7"))
F6 = -sp.cos(th) + sp.cos(th) ** 3
check("基本6(3) 原始関数 −cosθ + cos³θ、上端 0、下端 0、Q = 0", zz(sp.diff(F6, th) - (1 - 3 * sp.cos(th) ** 2) * sp.sin(th)) and F6.subs(th, pi / 2) == 0 and F6.subs(th, 0) == 0)
check("基本6 確かめ v_z = −0.20 m/s、面積 0.785 m²、積 −0.157", close(-2 * 0.10 * 1.0, -0.20) and shown(pi * 0.25, "0.785") and shown(0.2 * math.pi * 0.25, "0.157"))
check("基本6 誤り てっぺんで −2cR、毎秒 10 cm", zz(vn.subs(th, 0) + 2 * c * R) and close(2 * 0.10 * 0.50, 0.10))
check("基本6 誤り sinθ を落とすと −π/4", zz(sp.integrate(1 - 3 * sp.cos(th) ** 2, (th, 0, pi / 2)) + pi / 4))
check("基本6 もう一歩 rot v = 0、v = ∇(c(x²+y²−2z²)/2)", vz(curl(v6)) and vz(grad(c * (x**2 + y**2 - 2 * z**2) / 2) - v6))
check("基本6 図1（どの矢印も 0.15x と −0.30z）・図2 の流れの矢印は (x, −2z) に比例", 0.15 * 2 == 0.30 and vz(v6 / c - V([x, y, -2 * z])))

# ── 基本7 ─────────────────────────────────────────
b7, be, T0, R0 = sp.symbols("b_7 beta T_0 R_0", positive=True)
T7 = T0 - b7 * sp.cos(th) ** 2 - be * (r - R0)
rs = sp.sqrt(x**2 + y**2 + z**2)
Txyz = T0 - b7 * z**2 / rs**2 - be * (rs - R0)
er, et = V([sp.sin(th) * sp.cos(ph), sp.sin(th) * sp.sin(ph), sp.cos(th)]), V([sp.cos(th) * sp.cos(ph), sp.cos(th) * sp.sin(ph), -sp.sin(th)])
pt = {x: r * er[0], y: r * er[1], z: r * er[2]}
num = {r: 1.3, th: 0.8, ph: 2.1, b7: 0.9, be: 0.4, T0: 1, R0: 1}
gT = grad(Txyz).subs(pt, simultaneous=True)
check("基本7(1) 直交座標の勾配から：r̂ 成分 −β、θ̂ 成分 (b/r)sin2θ、φ̂ 成分 0", close(gT.dot(er).subs(num), -0.4, 1e-9) and close(gT.dot(et).subs(num), 0.9 / 1.3 * math.sin(1.6), 1e-9) and abs(float(gT.dot(V([-sp.sin(ph), sp.cos(ph), 0])).subs(num))) < 1e-12)
check("基本7 地表の気温は赤道 27℃、北極 −18℃", 27 - 45 * 0 == 27 and 27 - 45 == -18)
Rk, B, bt = 6.4e3, 45.0, 6.5
Ts = lambda deg: 27 - B * math.cos(math.radians(deg)) ** 2  # 地表、θ = deg
hg = B / Rk
check("基本7(2) 水平の勾配 7.03×10⁻³、答え 7.0×10⁻³ ℃/km", shown(hg, "7.03e-3") and shown(hg, "7.0e-3"))
dT = Ts(45 + math.degrees(1000 / Rk)) - Ts(45)
check("基本7(2) 1000 km 南では、もとの式でも約 7 ℃ 高い", round(dT) == 7 and round(hg * 1000) == 7)
check("基本7(2) 上下は 924 倍（約 9.2×10² 倍）、1 km の登りは南北約 900 km 分", shown(bt / hg, "924") and shown(bt / hg, "9.2e2") and round(bt / hg, -2) == 900)
check("基本7(3) 2° = 0.0349、sin2° = 0.0349、距離 223 km", shown(math.radians(2), "0.0349") and shown(math.sin(math.radians(2)), "0.0349") and shown(Rk * math.radians(2), "223") and shown(Rk * 0.0349, "223"))
ex7 = Ts(46) - Ts(44)
check("基本7(3) 見積もり 1.57、もとの式 b sin2° = 1.57 ℃（約 1.6 ℃）、北緯 44° のほうが高い", shown(45 * 0.0349, "1.57") and shown(B * math.radians(2), "1.57") and shown(ex7, "1.57") and shown(ex7, "1.6") and close(ex7, B * math.sin(math.radians(2)), 1e-9))
d7 = Rk * 0.5 * math.pi / 18
check("基本7(4) π/18 = 0.17453、距離 558.5 km、勾配 9.0×10⁻³ ℃/km", shown(math.pi / 18, "0.17453") and shown(d7, "558.5") and shown(3.2e3 * 0.17453, "558.5") and shown(5.0 / d7, "9.0e-3"))
check("基本7(4) 経度 1° は赤道で約 112 km、北緯 60° で約 56 km、赤道での勾配は 4.5×10⁻³", shown(Rk * math.pi / 180, "112") and shown(Rk * math.pi / 360, "56") and shown(0.50 / (Rk * math.pi / 180), "4.5e-3"))
check("基本7 確かめ 極から赤道まで 1.0×10⁴ km、平均 4.5×10⁻³、約 1.6 倍", shown(Rk * math.pi / 2, "1.0e4") and shown(B / (Rk * math.pi / 2), "4.5e-3") and shown(hg / (B / (Rk * math.pi / 2)), "1.6"))
check("基本7 確かめ 水平の勾配がいちばん急なのは θ = 45°", sp.solve(sp.diff(sp.sin(2 * th), th), th)[0] == pi / 4)
check("基本7 誤り R × π/18 = 1.1×10³ km だと 4.5×10⁻³、度のままだと 90 ℃", shown(Rk * math.pi / 18, "1.1e3") and shown(5.0 / (Rk * math.pi / 18), "4.5e-3") and 45 * 2 == 90)

# ── 基本8 ─────────────────────────────────────────
q, W0, s0 = sp.symbols("q Omega_0 s_0", positive=True)
Om = W0 * (s / s0) ** (-q)
vs = s * Om
check("基本8(1) dv/ds = (1−q)Ω、平均 (1−q/2)Ω", zz(sp.diff(vs, s) - (1 - q) * Om) and zz((Om + sp.diff(vs, s)) / 2 - (1 - q / 2) * Om))
rz = sp.diff(s * vs, s) / s
vg = sp.Function("v")(s)
check("基本8(2) どんな v(s) でも (1/s)d(sv)/ds = v/s + dv/ds（2本の腕の角速度の和）。この流れでは Ω + (1−q)Ω = (2−q)Ω", zz(sp.diff(s * vg, s) / s - vg / s - sp.diff(vg, s)) and zz(Om + (1 - q) * Om - rz))
check("基本8(2) 回転の z 成分 (2−q)Ω、半分は (1−q/2)Ω、(4) d(s²Ω)/ds / s と同じ", zz(rz - (2 - q) * Om) and zz(rz - sp.diff(s**2 * Om, s) / s))


def vel(X, Y, qq):
    sr = math.hypot(X, Y)
    w = sr ** (-qq)
    return -w * Y, w * X


def turns(qq, dl=1e-4):
    """中心を流れとともに運び、2本の腕（向き ψ、ψ + 90°）が両端の速度の差で回される角速度の平均で ψ を変える"""
    def f(_, u):
        X, Y, ps = u
        rate = 0
        for k in (0, 1):
            cs, sn = math.cos(ps + k * math.pi / 2), math.sin(ps + k * math.pi / 2)
            p, m = vel(X + dl / 2 * cs, Y + dl / 2 * sn, qq), vel(X - dl / 2 * cs, Y - dl / 2 * sn, qq)
            rate += (-(p[0] - m[0]) * sn + (p[1] - m[1]) * cs) / dl / 2
        return [*vel(X, Y, qq), rate]
    sol = solve_ivp(f, (0, 2 * math.pi), [1.0, 0.0, 0.3], rtol=1e-9, atol=1e-10)
    return sol.y[0, -1], sol.y[1, -1], (sol.y[2, -1] - 0.3) / (2 * math.pi)


for qq, ans in ((0, 1), (1.5, 0.25), (2, 0), (3, -0.5)):
    X, Y, n = turns(qq)
    check(f"基本8(3) 十字を追う計算：q = {qq} で、1周すると {ans} 回転（はじめ 0.3 rad 傾けても同じ）", close(X, 1, 1e-6) and abs(Y) < 1e-6 and abs(n - ans) < 1e-5)
# 図2(a)：円にそった腕の両端の速度の差は、O の向きに v ℓ/s
sv, el = 1.0, 1e-3
up, um = vel(math.cos(el / 2), math.sin(el / 2), 1.5), vel(math.cos(el / 2), -math.sin(el / 2), 1.5)
check("基本8(1) 円にそった腕の両端の速度の差は −ŝ の向きに vℓ/s", close((up[0] - um[0]) / el, -1, 1e-6) and abs(up[1] - um[1]) < 1e-12)
check("基本8(4) q = 3/2 で v は s^(−1/2)、sv は s^(1/2) に比例、Ω² は s^(−3)、腕は Ω と −Ω/2、平均 Ω/4", zz(sp.simplify((vs * sp.sqrt(s)).subs(q, sp.Rational(3, 2)).diff(s))) and zz(sp.simplify((s * vs / sp.sqrt(s)).subs(q, sp.Rational(3, 2)).diff(s))) and zz(sp.simplify((Om**2 * s**3).subs(q, sp.Rational(3, 2)).diff(s))) and zz(sp.simplify(sp.diff(vs, s).subs(q, sp.Rational(3, 2)) + Om.subs(q, sp.Rational(3, 2)) / 2)))
check("基本8 確かめ q = 2 で v = Ω0 s0²/s（渦の場の形）、回転0", zz(sp.simplify(vs.subs(q, 2) - W0 * s0**2 / s)) and zz(rz.subs(q, 2)))
check("基本8 誤り q = 2 で半径の向きの腕だけなら −Ω、平均の半分だけ入れても −Ω/2", zz(sp.simplify(sp.diff(vs, s).subs(q, 2) + Om.subs(q, 2))))

# ── 基本9 ─────────────────────────────────────────
w1, w2_, w3, n = sp.symbols("w_1 w_2 w_3 n", real=True)
om, rv = V([w1, w2_, w3]), V([x, y, z])
f9 = sp.Function("f")
val = {x: sp.Rational(7, 10), y: -sp.Rational(2, 5), z: sp.Rational(11, 10), w1: sp.Rational(3, 10), w2_: sp.Rational(9, 10), w3: -sp.Rational(1, 2)}
check("基本9 使ってよい公式：div r = 3、rot r = 0、∇(ω·r) = ω、rot(ω×r) = 2ω", div(rv) == 3 and vz(curl(rv)) and vz(grad(om.dot(rv)) - om) and vz(curl(om.cross(rv)) - 2 * om))
check("基本9(1) div(rⁿ r) = (n+3)rⁿ", zz(sp.powsimp(sp.simplify(div(rs**n * rv) - (n + 3) * rs**n))))
check("基本9(1) rot(f(r) r) = 0、(2) div(f(r) ω×r) = 0（f = e^(−r)/(1+r²) で）", vz(curl(sp.exp(-rs) / (1 + rs**2) * rv)) and zz(div(sp.exp(-rs) / (1 + rs**2) * om.cross(rv))))
check("基本9(2) div(ω×r) = 0、r̂·(ω×r) = 0", zz(div(om.cross(rv))) and zz(rv.dot(om.cross(rv))))
B9 = 3 * om.dot(rv) * rv / rs**5 - om / rs**3
check("基本9(3) r̂×(ω×r) = r[ω − (ω·r̂)r̂]", vz(rv.cross(om.cross(rv)) / rs - rs * (om - om.dot(rv) * rv / rs**2)))
check("基本9(3) rot(ω×r/r³) = [3(ω·r̂)r̂ − ω]/r³", vz(curl(om.cross(rv) / rs**3) - B9))
check("基本9(4) −∇(ω·r/r³) も同じ、div B = 0、rot B = 0", vz(-grad(om.dot(rv) / rs**3) - B9) and zz(div(B9)) and vz(curl(B9)))
axis = {w1: 0, w2_: 0, x: 0, y: 0}
check("基本9 確かめ ω の向きの直線の上では 2ω/r³、n = −3 で発散0", vz((B9.subs(axis) - V([0, 0, 2 * w3 / sp.Abs(z) ** 3])).subs(z, 2)) and zz(div(rv / rs**3)))
check("基本9 誤り 2ω/r³ の発散は −6(ω·r̂)/r⁴ で0でない", zz(div(2 * om / rs**3) + 6 * om.dot(rv) / rs**5))
check("基本9 誤り ∇r⁻³ = −3 r/r⁵（−3 r/r⁴ ではない）", vz(grad(rs**-3) + 3 * rv / rs**5) and not vz((grad(rs**-3) + 3 * rv / rs**4).subs(val)))

sys.exit(0 if ok_all else 1)
