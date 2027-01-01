#!/usr/bin/env python3
"""問題集 第16巻「ベクトル解析Ⅱ」標準1〜9 の検算（乙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・ヒント・図の数値を、
解説の式をなぞらずに確かめる。式は SymPy で、値は数値（数値積分、差分、運動を小さな刻みで追う計算）で確かめる。
使い方: python3 -B ja/problems/p16/checks/check_p16_hyojun.py   （各行が OK なら合格）"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name, flush=True)


def eq(a, b=0):
    return sp.simplify(sp.expand_trig(sp.expand(sp.sympify(a) - b))) == 0


def close(a, b, rel=1e-6, abs_=1e-9):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def shown(val, txt):
    """原稿に書いた小数 txt が、丸める前の値 val を、その桁で四捨五入したものか（txt は "1.6e-3" の形も可）。"""
    d = Decimal(repr(float(sp.N(val, 30))))
    t = Decimal(txt)
    return d.quantize(Decimal(1).scaleb(t.as_tuple().exponent), rounding=ROUND_HALF_UP) == t


x, y, z = sp.symbols("x y z", real=True)
s, r = sp.symbols("s r", positive=True)
th, ph = sp.symbols("theta phi", real=True)
pi = sp.pi


def curl(F):
    return sp.Matrix([sp.diff(F[2], y) - sp.diff(F[1], z), sp.diff(F[0], z) - sp.diff(F[2], x), sp.diff(F[1], x) - sp.diff(F[0], y)])


def div(F):
    return sp.diff(F[0], x) + sp.diff(F[1], y) + sp.diff(F[2], z)


def lap(f):
    return sum(sp.diff(f, v, 2) for v in (x, y, z))


def vec0(M):
    return all(eq(e) for e in M)


def circ(F, path, n=20000):
    """閉じた道 path(u)（0 ≤ u ≤ 1）にそった場 F の循環を、短い線分の和で"""
    u = np.linspace(0, 1, n + 1)
    P = np.array(path(u))
    mid, d = (P[:, 1:] + P[:, :-1]) / 2, np.diff(P, axis=1)
    return float((np.array(F(*mid)) * d).sum())


# ── 標準1　回す力の中の、輪に通した玉 ─────────────────
al = sp.symbols("alpha", real=True)
k, R, d, m, b, t = sp.symbols("k R d m b t", positive=True)
pos = sp.Matrix([d + R * sp.cos(al), R * sp.sin(al)])
F = k * sp.Matrix([-pos[1], pos[0]])
Ft = F.dot(pos.diff(al)) / R
check("標準1(1) 接線の成分 F_t = k(R + d cos α)", eq(Ft, k * (R + d * sp.cos(al))))
check("標準1(1) 1周の仕事 2πkR²（d によらない）", all(close(circ(lambda X, Y: (-0.7 * Y, 0.7 * X), lambda u, dd=dd: (dd + 1.3 * np.cos(2 * np.pi * u), 1.3 * np.sin(2 * np.pi * u))), 2 * math.pi * 0.7 * 1.3**2, 1e-6) for dd in (0, 0.8, 2.6)))
check("標準1(2) α = π で F_t = −k(d − R)、図1（R = 1.2、d = 1.7）で力は +y、進む向きは −y", eq(Ft.subs(al, pi), -k * (d - R)) and (1.7 - 1.2) > 0 and pos.diff(al).subs(al, pi)[1] == -R)
check("標準1(2) F_t < 0 ⇔ cos α < −R/d（R = 1、d = 2 で抜き取り）", all((1 + 2 * math.cos(a) < 0) == (math.cos(a) < -0.5) for a in np.linspace(0, 6.28, 101)))
check("標準1(2) rot F = (0, 0, 2k)", vec0(curl([-k * y, k * x, 0]) - sp.Matrix([0, 0, 2 * k])))
vt = k * R / b * (1 - sp.exp(-b * t / m))
check("標準1(3) v = (kR/b)(1 − e^(−bt/m)) は m v' = kR − bv、v(0) = 0", eq(m * sp.diff(vt, t), k * R - b * vt) and vt.subs(t, 0) == 0)
check("標準1 極限 b → 0 で v → kRt/m", eq(sp.limit(vt, b, 0), k * R * t / m))
kn, Rn, bn = 0.50, 0.20, 0.10
check("標準1 数値 kR/b = 1.0 m/s、1周の仕事 0.126 J、道のり 1.26 m、抵抗 0.10 N × 1.26 m も 0.126 J", close(kn * Rn / bn, 1.0) and shown(2 * math.pi * kn * Rn**2, "0.126") and shown(2 * math.pi * Rn, "1.26") and shown(bn * 1.0 * 2 * math.pi * Rn, "0.126"))


def ring(mm, dd, laps=40):
    """W = v²/2 を角の関数として追い、くり返しの運動になったあとの1周の (最小, 最大, 道のり平均, 時間平均, 周期)"""
    f = lambda u, W: [Rn / mm * (kn * (Rn + dd * math.cos(u)) - bn * math.sqrt(max(2 * W[0], 0)))]
    sol = solve_ivp(f, (0, laps * 2 * math.pi), [0.5], rtol=1e-9, atol=1e-12, dense_output=True, max_step=0.1)
    uu = np.linspace((laps - 1) * 2 * math.pi, laps * 2 * math.pi, 8001)
    v = np.sqrt(2 * sol.sol(uu)[0])
    T = float(((1 / v[1:] + 1 / v[:-1]) / 2 * np.diff(uu)).sum() * Rn)
    return v.min(), v.max(), float(((v[1:] + v[:-1]) / 2).mean()), 2 * math.pi * Rn / T, T


mn, mx, av, tav, T = ring(0.020, 0.16)
check("標準1(4) 運動を追っても、道のり平均の速さは kR/b = 1.0 m/s（d = 0.16、0.20 m）", close(av, 1.0, 1e-5) and close(ring(0.020, 0.20)[2], 1.0, 1e-5))
check("標準1 よくある誤り：速さは 0.33〜1.52 m/s、時間平均は 0.79 m/s", shown(mn, "0.33") and shown(mx, "1.52") and shown(tav, "0.79"))
check("標準1 もう一歩：1周の時間は d = 0 で 2πb/k = 1.26 s、d = 0.16 m で 1.59 s", shown(2 * math.pi * bn / kn, "1.26") and shown(T, "1.59"))
v_, V_ = sp.symbols("v V", positive=True)
check("標準1 もう一歩：1/v − 2/V + v/V² = (1/v)(1 − v/V)² ≥ 0", eq(1 / v_ - 2 / V_ + v_ / V_**2, (1 - v_ / V_) ** 2 / v_))
absF = quad(lambda a: math.sqrt(5 + 4 * math.cos(a)), 0, 2 * math.pi)[0]
check("標準1 よくある誤り：力の大きさを足すと d = 2R で約2.1倍、d = 0 では同じ値", shown(absF / (2 * math.pi), "2.1") and close(math.sqrt(1), 1))
check("標準1 よくある誤り：F_t の輪の上の平均は kR", eq(sp.integrate(Ft, (al, 0, 2 * pi)) / (2 * pi), k * R))

# ── 標準2　流れに浮かべた棒と十字 ─────────────────
ps = sp.symbols("psi", real=True)
a = sp.symbols("a", positive=True)
gxx, gxy, gyx, gyy = sp.symbols("g_xx g_xy g_yx g_yy", real=True)


def rate(M, q):
    """速度の1次の近似の行列 M の流れで、向き q の棒の角速度（差の、棒に垂直な成分 ÷ 長さ）"""
    return (sp.Matrix([[-sp.sin(q), sp.cos(q)]]) * M * sp.Matrix([sp.cos(q), sp.sin(q)]))[0]


Shear, Rot, Str = sp.Matrix([[0, a], [0, 0]]), sp.Matrix([[0, a / 2], [-a / 2, 0]]), sp.Matrix([[0, a / 2], [a / 2, 0]])
G = sp.Matrix([[gxx, gxy], [gyx, gyy]])
check("標準2(1) ずれの流れで dψ/dt = −a sin²ψ", eq(rate(Shear, ps), -a * sp.sin(ps) ** 2))
check("標準2(2) 棒の角速度の式", eq(rate(G, ps), gyx * sp.cos(ps) ** 2 - gxy * sp.sin(ps) ** 2 + (gyy - gxx) * sp.sin(ps) * sp.cos(ps)))
check("標準2(2) 直角な腕の式", eq(rate(G, ps + pi / 2), gyx * sp.sin(ps) ** 2 - gxy * sp.cos(ps) ** 2 - (gyy - gxx) * sp.sin(ps) * sp.cos(ps)))
check("標準2(2) 平均は向きによらず (∂v_y/∂x − ∂v_x/∂y)/2", eq((rate(G, ps) + rate(G, ps + pi / 2)) / 2, (gyx - gxy) / 2))
check("標準2(3) d(1/tanψ)/dψ = −1/sin²ψ", eq(sp.diff(sp.cos(ps) / sp.sin(ps), ps), -1 / sp.sin(ps) ** 2))
sol = solve_ivp(lambda tt, q: [-0.5 * math.sin(q[0]) ** 2], (0, 14), [math.pi / 2], rtol=1e-10, atol=1e-12, dense_output=True)
check("標準2(3) 運動を追うと 1/tanψ = at（t = 1、5、12 s）", all(close(1 / math.tan(sol.sol(tt)[0]), 0.5 * tt, 1e-6) for tt in (1, 5, 12)))
check("標準2(3) 45° まで 2.0 s、10° まで 11 s（1/tan10° = 5.67）", close(sol.sol(2.0)[0], math.pi / 4, 1e-7) and shown(1 / math.tan(math.radians(10)), "5.67") and shown(5.67 / 0.5, "11"))
check("標準2(4) 十字は −a/2 = −0.25 rad/s、1回転 8π ≈ 25 s", eq((gyx - gxy).subs({gyx: 0, gxy: a}) / 2, -a / 2) and close(2 * math.pi / 0.25, 8 * math.pi) and shown(8 * math.pi, "25"))
check("標準2(4) ずれ＝回す流れ＋伸び縮み、それぞれ −a/2 と (a/2)cos2ψ", (Rot + Str - Shear).is_zero_matrix and eq(rate(Rot, ps), -a / 2) and eq(rate(Str, ps), a / 2 * sp.cos(2 * ps)))
check("標準2(4) 伸び縮みの分：ψ = 90° で −a/2、0 で +a/2、45° で 0（45° へそろえる向き）、直角な腕では符号が逆", [sp.simplify(rate(Str, q)) for q in (pi / 2, 0, pi / 4)] == [-a / 2, a / 2, 0] and sp.diff(a / 2 * sp.cos(2 * ps), ps).subs(ps, pi / 4) == -a and eq(rate(Str, ps + pi / 2), -a / 2 * sp.cos(2 * ps)))
check("標準2 別の確かめ：点 (0,1) は時間 t のあと (at, 1)、1/tanψ = at", eq(sp.Matrix([a * t, 1])[0] / 1, a * t))
wr = solve_ivp(lambda tt, q: [-0.5 * math.sin(q[0])], (0, 5), [math.pi / 2], rtol=1e-10, atol=1e-12, events=lambda tt, q: q[0] - math.pi / 4)
check("標準2 よくある誤り：−a sinψ なら 45° まで約 1.8 s、ψ = 90° では同じ値", shown(wr.t_events[0][0], "1.8"))
check("標準2 よくある誤り：1.8 s 後の点は (0.90, 1) の向きで約 48°。誤った式も ψ → 0 で0に近づく", close(0.5 * 1.8, 0.90) and shown(math.degrees(math.atan2(1, 0.90)), "48") and sp.limit(-a * sp.sin(ps), ps, 0) == 0)
check("標準2 よくある誤り：−a/2 で回るなら 45° まで約 3.1 s、はじめの角速度は −a", shown(math.pi / 4 / 0.25, "3.1") and rate(Shear, pi / 2) == -a)
check("標準2 もう一歩：ψ が0を少し行きすぎても角速度は負", float(rate(Shear, sp.Rational(-1, 20)).subs(a, 1)) < 0)

# ── 標準3　楕円を1周すると、積分が1つ解ける ─────────────────
bb, c0 = sp.symbols("b_e c", positive=True)
E3 = lambda X, Y: (-Y / (X * X + Y * Y), X / (X * X + Y * Y))
P = sp.Matrix([a * sp.cos(t), bb * sp.sin(t)])
integ = (sp.Matrix([-P[1], P[0]]).dot(P.diff(t))) / (P.dot(P))
check("標準3(1) 楕円の上で E·r' = ab/(a²cos²t + b²sin²t)", eq(integ - a * bb / (a**2 * sp.cos(t) ** 2 + bb**2 * sp.sin(t) ** 2)))
D3 = lambda an, bn_, u: an**2 * math.cos(u) ** 2 + bn_**2 * math.sin(u) ** 2
okI = okJ = okC = okS = True
for an, bn_ in ((2.0, 1.0), (0.7, 1.9)):
    okI &= close(quad(lambda u: 1 / D3(an, bn_, u), 0, 2 * math.pi, limit=200)[0], 2 * math.pi / (an * bn_), 1e-8)
    okJ &= close(quad(lambda u: 1 / D3(an, bn_, u) ** 2, 0, 2 * math.pi, limit=200)[0], math.pi * (an**2 + bn_**2) / (an * bn_) ** 3, 1e-8)
    okC &= close(quad(lambda u: math.cos(u) ** 2 / D3(an, bn_, u) ** 2, 0, 2 * math.pi, limit=200)[0], math.pi / (an**3 * bn_), 1e-8)
    okS &= close(quad(lambda u: math.sin(u) ** 2 / D3(an, bn_, u) ** 2, 0, 2 * math.pi, limit=200)[0], math.pi / (an * bn_**3), 1e-8)
check("標準3(1) I = 2π/(ab)", okI)
check("標準3(2) J = π(a²+b²)/(a³b³)", okJ)
check("標準3(2) ∫cos²t/D² = π/(a³b)、∫sin²t/D² = π/(ab³)", okC and okS)
check("標準3(1) 小さな円の循環は 2π（半径 0.3 と 0.01）", all(close(circ(E3, lambda u, q=q: (q * np.cos(2 * np.pi * u), q * np.sin(2 * np.pi * u))), 2 * math.pi, 1e-6) for q in (0.3, 0.01)))
Q3 = sp.Matrix([c0 + R * sp.cos(t), R * sp.sin(t)])
check("標準3(3) 分子 R² + cR cos t、分母 R² + c² + 2cR cos t", eq(sp.Matrix([-Q3[1], Q3[0]]).dot(Q3.diff(t)), R**2 + c0 * R * sp.cos(t)) and eq(Q3.dot(Q3), R**2 + c0**2 + 2 * c0 * R * sp.cos(t)))
K3 = lambda cc: quad(lambda u: (1 + cc * math.cos(u)) / (1 + cc * cc + 2 * cc * math.cos(u)), 0, 2 * math.pi, limit=400)[0]
check("標準3(3) K = 2π（c < R）、0（c > R）", close(K3(0.6), 2 * math.pi, 1e-8) and close(K3(0.0), 2 * math.pi, 1e-9) and abs(K3(1.7)) < 1e-8)
check("標準3(3) c = R では被積分関数が 1/2（t ≠ π）で K = π", eq((R**2 + R**2 * sp.cos(t)) / (2 * R**2 + 2 * R**2 * sp.cos(t)) - sp.Rational(1, 2)) and close(0.5 * 2 * math.pi, math.pi))
check("標準3(3) 軸を通る円：軸から見た角は t/2（円周角）", all(close(math.atan2(math.sin(u), 1 + math.cos(u)), u / 2, 1e-9) for u in (-3.0, -1.2, 0.5, 2.9)))
tilt = lambda u: math.atan2(math.sin(u), 1 + math.cos(u))
check("標準3(3) 軸を通る円：α は t = π の前と後で π/2 ずつ増え、t = π で π/2 から −π/2 へとぶ", close(tilt(math.pi - 1e-7) - tilt(0), math.pi / 2, 1e-6) and close(tilt(2 * math.pi - 1e-7) - tilt(math.pi + 1e-7), math.pi / 2, 1e-6) and close(tilt(math.pi + 1e-7), -math.pi / 2, 1e-6))
check("標準3 極限 b = a で I = 2π/a²、J = 2π/a⁴", eq(2 * pi / (a * a), 2 * pi / a**2) and eq(pi * (2 * a**2) / a**6, 2 * pi / a**4))
vals = [1 / D3(2, 1, i * math.pi / 4) for i in range(8)]
check("標準3 数値 8等分の値 0.25、0.4、1、平均 0.5125、×2π ≈ 3.22、正しい値 π ≈ 3.14", np.allclose(vals, [.25, .4, 1, .4, .25, .4, 1, .4]) and close(sum(vals), 4.1) and close(sum(vals) / 8, 0.5125) and shown(0.5125 * 2 * math.pi, "3.22") and shown(math.pi, "3.14"))
an, bn_ = 2.0, 1.0
prim = lambda u: math.atan(bn_ / an * math.tan(u)) / (an * bn_)
check("標準3 よくある誤り：原始関数 arctan((b/a)tan t)/(ab) は t = 0 と 2π で同じ値で、微分は被積分関数", abs(prim(2 * math.pi) - prim(0)) < 1e-12 and all(close((prim(u + 1e-6) - prim(u - 1e-6)) / 2e-6, 1 / D3(an, bn_, u), 1e-6) for u in (0.4, 2.2, 4.0)))
check("標準3 よくある誤り：原始関数は t = π/2 でとぶ", prim(math.pi / 2 - 1e-9) - prim(math.pi / 2 + 1e-9) > 1.5)
check("標準3 よくある誤り：c が大きいと被積分関数は (R/c)cos t に近づく", close((1 + 1e4 * math.cos(1.0)) / (1 + 1e8 + 2e4 * math.cos(1.0)), math.cos(1.0) / 1e4, 1e-3))

# ── 標準4　2本の渦と、線分を見込む角 ─────────────────
cc4 = 1.0


def E4(X, Y):
    r1, r2 = (X + cc4) ** 2 + Y**2, (X - cc4) ** 2 + Y**2
    return (-Y / r1 + Y / r2, (X + cc4) / r1 - (X - cc4) / r2)


loop = lambda x0, ra, rb: (lambda u: (x0 + ra * np.cos(2 * np.pi * u), rb * np.sin(2 * np.pi * u)))
check("標準4(1) 循環は A だけ 2πκ、B だけ −2πκ、両方 0", close(circ(E4, loop(-1, .5, .5)), 2 * math.pi, 1e-6) and close(circ(E4, loop(1, .5, .5)), -2 * math.pi, 1e-6) and abs(circ(E4, loop(0, 2.5, 1.0))) < 1e-6)
check("標準4(1) 線分を横切らない2重の道でも 0", abs(circ(E4, lambda u: ((2.5 + 0.5 * np.cos(2 * np.pi * u)) * np.cos(4 * np.pi * u), (1.4 + 0.5 * np.cos(2 * np.pi * u)) * np.sin(4 * np.pi * u)))) < 1e-5)


def beta(X, Y):
    u, v = np.array([-cc4 - X, -Y]), np.array([cc4 - X, -Y])
    return math.acos(np.dot(u, v) / np.linalg.norm(u) / np.linalg.norm(v))


Phi = lambda X, Y: beta(X, Y) if Y > 0 else -beta(X, Y)
a1, a2 = lambda X, Y: math.atan2(Y, X + 1), lambda X, Y: math.atan2(Y, X - 1)
pts = ((0.3, 0.7), (2.2, 1.1), (-1.5, 0.4))
check("標準4(2) y > 0 で β = α₂ − α₁、y < 0 で β = α₁ − α₂（角は −π から 0）", all(close(beta(X, Y), a2(X, Y) - a1(X, Y)) and close(beta(X, -Y), a1(X, -Y) - a2(X, -Y)) for X, Y in pts))
h_ = 1e-5
okg = True
for X, Y in pts + tuple((p, -q) for p, q in pts):
    g = (-(Phi(X + h_, Y) - Phi(X - h_, Y)) / (2 * h_), -(Phi(X, Y + h_) - Phi(X, Y - h_)) / (2 * h_))
    okg &= close(g[0], E4(X, Y)[0], 1e-6, 1e-7) and close(g[1], E4(X, Y)[1], 1e-6, 1e-7)
check("標準4(2) E = −∇Φ（上半分は κβ、下半分は −κβ）", okg)
check("標準4(2) 線分のすぐ上 κπ、すぐ下 −κπ、x 軸の線分の外では 0", close(Phi(0.2, 1e-7), math.pi, 1e-5) and close(Phi(0.2, -1e-7), -math.pi, 1e-5) and abs(Phi(2.0, 1e-7)) < 1e-5 and abs(Phi(-1.7, -1e-7)) < 1e-5)
okc = True
for be in (math.pi / 3, math.pi / 2, 2 * math.pi / 3, 1.1):
    y0, r0 = 1 / math.tan(be), 1 / math.sin(be)
    for q in (0.6, 1.57, 2.4):
        okc &= close(beta(r0 * math.cos(q), y0 + r0 * math.sin(q)), be, 1e-9)
check("標準4(3) β = 一定の線は、中心 (0, c/tanβ)、半径 c/sinβ の円弧（図2の3本）", okc)
check("標準4(3) β = π/3、2π/3 で半径 2c/√3、中心 (0, ±c/√3)、π/2 で半径 c", close(1 / math.sin(math.pi / 3), 2 / math.sqrt(3)) and close(1 / math.tan(math.pi / 3), 1 / math.sqrt(3)) and close(1 / math.tan(2 * math.pi / 3), -1 / math.sqrt(3)) and close(1 / math.sin(math.pi / 2), 1))
half = lambda q: math.atan2(1, abs(1 / math.tan(q)))  # 中心 (0, c/tanβ) から AB の半分を見込む角
check("標準4(3) 中心から AB の半分を見込む角は、β < π/2 で β、β > π/2 で π − β（中心は x 軸の下側）。c/sin(π−β) = c/sinβ、−c/tan(π−β) = c/tanβ", all(close(half(q), q) for q in (0.4, 1.0, 1.5)) and all(close(half(q), math.pi - q) and 1 / math.tan(q) < 0 for q in (1.7, 2 * math.pi / 3, 2.8)) and eq(sp.sin(pi - ps), sp.sin(ps)) and eq(-1 / sp.tan(pi - ps), 1 / sp.tan(ps)))
okf = True
for u in (0.62, 1.05, 1.75):
    x0, r0 = -1 / math.tanh(u), 1 / math.sinh(u)
    for q in (0.3, 1.9, 4.0):
        Ev = E4(x0 + r0 * math.cos(q), r0 * math.sin(q))
        okf &= abs(Ev[0] * math.cos(q) + Ev[1] * math.sin(q)) < 1e-9 and -Ev[0] * math.sin(q) + Ev[1] * math.cos(q) > 0
check("標準4(3) 図2の流線は、場に接する円で、A のまわりは反時計回り", okf)
check("標準4(3) 原点で E = (0, 2κ/c)、線分の外側の x 軸では下向き", close(E4(0, 0)[1], 2) and abs(E4(0, 0)[0]) < 1e-15 and E4(2.0, 0)[1] < 0 and E4(-2.0, 0)[1] < 0)
check("標準4(4) 遠くで Φ ≈ 2cκ sinφ/s（s = 200c）", all(close(Phi(200 * math.cos(q), 200 * math.sin(q)), 2 * math.sin(q) / 200, 1e-3) for q in (0.3, 1.2, 2.6, -0.8, -2.0)))
Kap = sp.symbols("kappa", positive=True)
Phf = 2 * c0 * Kap * sp.sin(ph) / s
Es, Ep = -sp.diff(Phf, s), -sp.diff(Phf, ph) / s
check("標準4(4) E_s = 2cκ sinφ/s²、E_φ = −2cκ cosφ/s²、大きさ 2cκ/s²", eq(Es, 2 * c0 * Kap * sp.sin(ph) / s**2) and eq(Ep, -2 * c0 * Kap * sp.cos(ph) / s**2) and eq(Es**2 + Ep**2, (2 * c0 * Kap / s**2) ** 2))
check("標準4 極限 y 軸の上で E_y = 2κc/(c²+y²)、向きは上", all(close(E4(0, q)[1], 2 / (1 + q * q)) and abs(E4(0, q)[0]) < 1e-15 for q in (-3, -1, 0.5, 10)))
check("標準4 数値 y = 10c で 2/101 ≈ 0.0198、近似 0.0200（1%）、1本なら 0.10、約5分の1", shown(2 / 101, "0.0198") and close(2 / 100, 0.02) and shown((0.02 - 2 / 101) / 0.02 * 100, "1") and shown(E4(0, 10)[1] / 0.1, "0.2"))
check("標準4 よくある誤り：y 軸の上で、A の渦 (−y, c)/(c²+y²) と B の渦 (y, c)/(c²+y²) は、横の成分が打ち消し、上向きの成分は同じ", all(close(E4(0, q)[1], 2 * (1 / (1 + q * q))) and abs(-q / (1 + q * q) + q / (1 + q * q)) < 1e-15 and close(E4(0, q)[0], 0) for q in (0.5, 3, 10)))
check("標準4 よくある誤り：y = −c で −∇(κβ) は下向き", -(beta(0, -1 + h_) - beta(0, -1 - h_)) / (2 * h_) < 0)

# ── 標準5　地球の上では、同じ速さの風も集まり、回る ─────────────────
V, Rs, H = sp.symbols("V R_s H", positive=True)
div_t = lambda f: sp.diff(sp.sin(th) * f, th) / (Rs * sp.sin(th))
check("標準5(1) −Vθ̂ の発散は −V/(R tanθ)", eq(sp.simplify(div_t(-V) + V / (Rs * sp.tan(th)))))
# 直交座標の差分でも確かめる（球面にそう場を r 方向に一定でのばし、発散・回転を数値で）


def field(kind, X):
    rr = np.linalg.norm(X)
    ct, st = X[2] / rr, math.hypot(X[0], X[1]) / rr
    cp, sp_ = X[0] / (rr * st), X[1] / (rr * st)
    return -np.array([ct * cp, ct * sp_, -st]) if kind == "north" else np.array([-sp_, cp, 0.0])


def jac(kind, X, e=1e-5):
    return np.array([(field(kind, X + e * v) - field(kind, X - e * v)) / (2 * e) for v in np.eye(3)]).T


okd = True
for t0 in (0.5, math.pi / 4, 1.2):
    X = np.array([math.sin(t0) * math.cos(0.7), math.sin(t0) * math.sin(0.7), math.cos(t0)])
    Jn, Je = jac("north", X), jac("east", X)
    rot = np.array([Je[2, 1] - Je[1, 2], Je[0, 2] - Je[2, 0], Je[1, 0] - Je[0, 1]])
    okd &= close(np.trace(Jn), -1 / math.tan(t0), 1e-6) and close(rot @ X, 1 / math.tan(t0), 1e-6)
check("標準5(1)(3) 直交座標の差分でも、発散 −V/(R tanθ)、回転の r̂ 成分 V/(R tanθ)", okd)
De = sp.symbols("Delta", positive=True)
check("標準5(1) 帯の出入り ÷ 帯の面積 → −V/(R tanθ)", eq(sp.simplify(sp.limit((2 * pi * Rs * V * (sp.sin(th) - sp.sin(th + De))) / (2 * pi * Rs * sp.sin(th) * Rs * De), De, 0) + V / (Rs * sp.tan(th)))))
Rm = 6.4e6
w5 = 1.0e3 * 10 / Rm
check("標準5(2) w ≈ 1.6×10⁻³ m/s、1日で 135 m（約 1.4×10² m）、毎秒 1.6 mm", shown(w5 * 1e3, "1.6") and close(1.0e4 / 6.4e6, w5, 1e-12) and shown(w5 * 86400, "135") and shown(135 / 100, "1.4") and 24 * 3600 == 86400)
check("標準5(3) 回転 1.6×10⁻⁶ /s、羽根車 7.8×10⁻⁷ rad/s", shown(10 / Rm * 1e6, "1.6") and shown(10 / Rm / 2 * 1e7, "7.8"))
t0 = sp.symbols("theta_0", positive=True)
check("標準5(4) 面積分 = 循環 2πRV sinθ₀", eq(sp.integrate(V * sp.cos(th) / (Rs * sp.sin(th)) * Rs**2 * sp.sin(th) * 2 * pi, (th, 0, t0)), 2 * pi * Rs * V * sp.sin(t0)))
check("標準5(4) v_φ = C/sinθ で r̂ 成分 0、循環は 2πRC（θ によらない）", eq(div_t(V / sp.sin(th))) and eq(2 * pi * Rs * sp.sin(th) * V / sp.sin(th), 2 * pi * Rs * V))
check("標準5 数値 sin45° ≈ 0.7071、sin44° ≈ 0.6947、割合 0.0176、間隔 1.12×10⁵ m、1.6×10⁻⁶ /s", shown(math.sin(math.radians(45)), "0.7071") and shown(math.sin(math.radians(44)), "0.6947") and shown(1 - math.sin(math.radians(44)) / math.sin(math.radians(45)), "0.0176") and shown(Rm * math.radians(1) / 1e5, "1.12") and shown(0.0176 * 10 / 1.12e5 * 1e6, "1.6"))
check("標準5 よくある誤り：北緯60°で正しい値 1.7V/R、緯度を入れると 0.58V/R", shown(1 / math.tan(math.radians(30)), "1.7") and shown(1 / math.tan(math.radians(60)), "0.58"))
Om = 2 * math.pi / 86164
check("標準5 もう一歩：自転の回転の r̂ 成分 2Ωcosθ ≈ 1.0×10⁻⁴ /s、風の分の約66倍", shown(2 * Om * math.cos(math.pi / 4) * 1e4, "1.0") and shown(2 * Om * math.cos(math.pi / 4) / (10 / Rm), "66"))
check("標準5 よくある誤り：図2 の矢印は、(a) 入る 16・出る 10、(b) 外側 14・内側 9。緯線の循環は南ほど大きい", 16 > 10 and 14 > 9 and all(math.sin(q + 0.05) > math.sin(q) for q in (0.3, 0.8, 1.4)))
check("標準5 図2：矢印の間隔は、内と外の円でほぼ同じ", abs(1.6 / 16 - 1.05 / 10) < 0.006 and abs(1.6 / 14 - 1.05 / 9) < 0.004)

# ── 標準6　うすい板の縁に、熱が集まる ─────────────────
u, w = sp.symbols("u w", positive=True)
pos6 = sp.Matrix([(u**2 - w**2) / 2, u * w, z])
ru, rw = pos6.diff(u), pos6.diff(w)
check("標準6(1) ∂r/∂u = (u,w,0)、∂r/∂w = (−w,u,0)、直交、外積 (0,0,u²+w²)", vec0(ru - sp.Matrix([u, w, 0])) and vec0(rw - sp.Matrix([-w, u, 0])) and eq(ru.dot(rw)) and vec0(ru.cross(rw) - sp.Matrix([0, 0, u**2 + w**2])))
check("標準6(1) x² + y² = ((u²+w²)/2)²、h² = u²+w² = 2s", eq(pos6[0] ** 2 + pos6[1] ** 2, ((u**2 + w**2) / 2) ** 2) and eq(ru.dot(ru), u**2 + w**2) and eq(rw.dot(rw), u**2 + w**2))
f6 = sp.sqrt(2 * s) * sp.sin(ph / 2)
lapc = lambda f: sp.diff(s * sp.diff(f, s), s) / s + sp.diff(f, ph, 2) / s**2
check("標準6(2) 円筒座標でも ∇²(√(2s) sin(φ/2)) = 0", eq(sp.simplify(lapc(f6))))
check("標準6(2) |∇w| = 1/√(2s)、0.10 mm は 10 mm の10倍", eq(sp.simplify(sp.diff(f6, s) ** 2 + (sp.diff(f6, ph) / s) ** 2 - 1 / (2 * s))) and close(math.sqrt(10 / 0.10), 10))
check("標準6(3) w 一定 x = y²/(2w²) − w²/2、u 一定 x = u²/2 − y²/(2u²)", eq(pos6[0], pos6[1] ** 2 / (2 * w**2) - w**2 / 2) and eq(pos6[0], u**2 / 2 - pos6[1] ** 2 / (2 * u**2)))
okw = True
for q in (0.3, 1.9, 3.3, 5.9):
    ss = 1.7
    X, Y = ss * math.cos(q), ss * math.sin(q)
    wn = math.sqrt(2 * ss) * math.sin(q / 2)
    un = Y / wn
    okw &= wn >= 0 and close((un**2 - wn**2) / 2, X, 1e-9) and close(wn**2, ss - X, 1e-9)
check("標準6(4) w = √(2s) sin(φ/2) ≥ 0 が x、y を満たし、w² = s − x", okw)
L = sp.symbols("L", positive=True)
ep = sp.symbols("epsilon", positive=True)
heat = 2 * sp.integrate(1 / sp.sqrt(2 * x), (x, ep, L))
check("標準6(4) 両面に入る熱 2κC(√(2L) − √(2ε)) → 2κC√(2L)", eq(sp.simplify(heat - 2 * (sp.sqrt(2 * L) - sp.sqrt(2 * ep)))) and close(sp.limit(heat.subs(L, 3), ep, 0), 2 * math.sqrt(6)))
check("標準6 極限 板のすぐ上で w ≈ y/√(2x)", close(math.sqrt(2 * math.hypot(5, 0.01)) * math.sin(math.atan2(0.01, 5) / 2), 0.01 / math.sqrt(10), 1e-5))
check("標準6 数値 ∫sin(φ/2)dφ = 4、半径 L の円筒の流束 4κCL/√(2L) = 2κC√(2L)", sp.integrate(sp.sin(ph / 2), (ph, 0, 2 * pi)) == 4 and eq(sp.simplify(sp.integrate((sp.diff(f6, s) * s).subs(s, L), (ph, 0, 2 * pi)) - 2 * sp.sqrt(2 * L))) and eq(sp.simplify(sp.diff(f6, s).subs(s, L) - sp.sin(ph / 2) / sp.sqrt(2 * L))))
check("標準6 よくある誤り：∇²(w²) = 1/s = 2/h²（落とした式では 2）", eq(sp.simplify(lapc(s - s * sp.cos(ph)) - 1 / s)) and eq(sp.simplify(lap(sp.sqrt(x**2 + y**2) - x) - 1 / sp.sqrt(x**2 + y**2))))
check("標準6 よくある誤り：ε が100分の1で √ε は10分の1", close(math.sqrt(1 / 100), 1 / 10))
check("標準6 もう一歩：φ → φ + 2π で sin(φ/2) の符号が変わる", eq(sp.sin(ph / 2 + pi), -sp.sin(ph / 2)))

# ── 標準7　広がりながら消えていく物質 ─────────────────
Q, D, tau = sp.symbols("Q D tau", positive=True)
ell = sp.sqrt(D * tau)
ch = sp.Function("chi")(r)
check("標準7(2) n = χ/r で r²n' = rχ' − χ、∇²n = χ''/r", eq(r**2 * sp.diff(ch / r, r) - (r * sp.diff(ch, r) - ch)) and eq(sp.simplify(sp.diff(r**2 * sp.diff(ch / r, r), r) / r**2 - sp.diff(ch, r, 2) / r)))
n7 = Q / (4 * pi * D * r) * sp.exp(-r / ell)
check("標準7(1)(2) n = Q e^(−r/ℓ)/(4πDr) は D∇²n = n/τ（r > 0）", eq(sp.simplify(D * sp.diff(r**2 * sp.diff(n7, r), r) / r**2 - n7 / tau)))
rho = sp.sqrt(x**2 + y**2 + z**2)
check("標準7(2) 直交座標の数値（差分）でも ∇²(e^(−r)/r) = e^(−r)/r", close(sum((lambda g, e: (g(e) + g(-e) - 2 * g(0)) / e**2)(lambda q, v=v: math.exp(-np.linalg.norm(np.array([.5, .8, .3]) + q * v)) / np.linalg.norm(np.array([.5, .8, .3]) + q * v), 1e-4) for v in np.eye(3)), math.exp(-math.sqrt(.98)) / math.sqrt(.98), 1e-5))
N7 = sp.simplify(-D * sp.diff(n7, r) * 4 * pi * r**2)
check("標準7(3) N(r) = Q(1 + r/ℓ)e^(−r/ℓ)、r → 0 で Q", eq(sp.simplify(N7 - Q * (1 + r / ell) * sp.exp(-r / ell))) and sp.limit(N7.subs({D: 2, tau: 3}), r, 0) == Q)
check("標準7(3) 全体でこわれる数 = Q、∫r e^(−r/ℓ)dr = ℓ²", close(quad(lambda q: q * math.exp(-q / 0.7), 0, np.inf)[0], 0.49, 1e-9) and close(quad(lambda q: q * math.exp(-q), 0, np.inf)[0], 1, 1e-9))
check("標準7(4) ℓ = 1.0×10⁻⁴ m = 0.10 mm", close(math.sqrt(1.0e-10 * 1.0e2), 1.0e-4, 1e-12))
check("標準7(4) 1/e = 0.368、n(2ℓ)/n(ℓ) = 1/(2e) ≈ 0.18、2/e ≈ 0.74（0.368 からでも同じ）", shown(math.exp(-1), "0.368") and shown(math.exp(-1) / 2, "0.18") and shown(0.368 / 2, "0.18") and shown(2 * math.exp(-1), "0.74") and shown(2 * 0.368, "0.74"))
check("標準7(4) 差し引きで出ていく割合 74% は、r = ℓ より外でこわれる割合 ∫(r/ℓ²)e^(−r/ℓ)dr と同じ", close(quad(lambda q: q * math.exp(-q), 1, np.inf)[0], 2 / math.e, 1e-9))
okr = True
for n_c in (1e-6, 1e-2, 0.5, 20.0):
    def reach(q, lo=1e-9, hi=60.0):
        for _ in range(200):
            mid = (lo + hi) / 2
            lo, hi = (mid, hi) if q * math.exp(-mid) / mid > n_c else (lo, mid)
        return lo
    r1, r2 = reach(1.0), reach(10.0)
    okr &= 0 < r2 - r1 < math.log(10) and close(math.exp(r2 - r1), 10 * r1 / r2, 1e-6)
check("標準7(5) Q を10倍にしたのびは ℓ ln10 より小さい（4つの n_c で）、e^((r₂−r₁)/ℓ) = 10 r₁/r₂", okr)
check("標準7(5) Q を100倍、1000倍にしたのびは 2 ln10 = 4.6、3 ln10 = 6.9（ℓ を単位）まで", shown(2 * math.log(10), "4.6") and shown(3 * math.log(10), "6.9"))
check("標準7(5) ln10 = 2.30、のびは 0.23 mm まで", shown(math.log(10), "2.30") and close(2.3 * 0.10, 0.23))
check("標準7(5) こわれないとき n = Q/(4πDr) で、同じ密度の距離は10倍", eq(sp.solve(sp.Eq(10 * Q / (4 * pi * D * r), Q / (4 * pi * D * L)), r)[0], 10 * L))
check("標準7 極限 τ → ∞ で n → Q/(4πDr)、N → Q", eq(sp.limit(n7.subs({D: 1, Q: 1}), tau, sp.oo), 1 / (4 * pi * r)) and sp.limit(N7.subs({D: 1}), tau, sp.oo) == Q)
check("標準7 別の確かめ：N' = −Q r e^(−r/ℓ)/ℓ² = −(n/τ)4πr²", eq(sp.simplify(sp.diff(N7, r) + n7 / tau * 4 * pi * r**2)) and eq(sp.simplify(sp.diff(N7, r) + Q * r / ell**2 * sp.exp(-r / ell))))
Bq = sp.symbols("B", positive=True)
wrong = 4 * pi * r**2 * D * Bq / ell * sp.exp(-r / ell)
check("標準7 よくある誤り：n = Be^(−r/ℓ) では r → 0 の流束が 0", sp.limit(wrong.subs({D: 1, tau: 1}), r, 0) == 0 and eq(sp.simplify(-D * sp.diff(Bq * sp.exp(-r / ell), r) * 4 * pi * r**2 - wrong)))
check("標準7 よくある誤り：N = Qe^(−r/ℓ) なら r = ℓ で 37%", shown(math.exp(-1) * 100, "37"))

# ── 標準8　回る2つの円筒のあいだの水 ─────────────────
f = sp.Function("f")(s)
g = sp.diff(s * f, s) / s
check("標準8(1) g' = f'' + f'/s − f/s²", eq(sp.simplify(sp.diff(g, s) - (sp.diff(f, s, 2) + sp.diff(f, s) / s - f / s**2))))
sxy = sp.sqrt(x**2 + y**2)
okl = True
for fn in (lambda q: q**2, lambda q: 1 / q, lambda q: q**3 - 2 * q):
    q = sp.symbols("q", positive=True)
    coef = sp.diff(fn(q), q, 2) + sp.diff(fn(q), q) / q - fn(q) / q**2
    okl &= eq(sp.simplify(lap(-y / sxy * fn(sxy)) - (-y / sxy) * coef.subs(q, sxy))) and eq(sp.simplify(lap(x / sxy * fn(sxy)) - (x / sxy) * coef.subs(q, sxy)))
check("標準8(1) 直交座標の成分ごとの計算でも ∇²(fφ̂) = (f'' + f'/s − f/s²)φ̂（f = s²、1/s、s³ − 2s）", okl)
check("標準8(1) v_x = −f sinφ の φ の項は −(1/s²)v_x", eq(sp.diff(-f * sp.sin(ph), ph, 2) / s**2 + (-f * sp.sin(ph)) / s**2))
aa, bbb, Omg = sp.symbols("a b Omega", positive=True)
A8 = -(aa**2) * Omg / (bbb**2 - aa**2)
f8 = aa**2 * Omg / (bbb**2 - aa**2) * (bbb**2 / s - s)
check("標準8(2) f(a) = aΩ、f(b) = 0、方程式を満たし、f = As + B/s（B = −Ab²）", eq(sp.simplify(f8.subs(s, aa) - aa * Omg)) and eq(f8.subs(s, bbb)) and eq(sp.simplify(sp.diff(f8, s, 2) + sp.diff(f8, s) / s - f8 / s**2)) and eq(sp.simplify(f8 - A8 * s + A8 * bbb**2 / s)))
r8 = sp.simplify(sp.diff(s * f8, s) / s)
check("標準8(3) 回転 −2a²Ω/(b²−a²) = 2A、b = 2a で羽根車は −Ω/3", eq(sp.simplify(r8 - 2 * A8)) and eq(sp.simplify(r8.subs(bbb, 2 * aa) / 2 + Omg / 3)))
check("標準8(3) 循環は 2πa²Ω から 0 へ単調に減る（b = 2a）", eq(sp.simplify((2 * pi * s * f8).subs(s, aa) - 2 * pi * aa**2 * Omg)) and all(float(sp.diff(s * f8, s).subs({aa: 1, bbb: 2, Omg: 1, s: q})) < 0 for q in (1.0, 1.5, 2.0)))
check("標準8(3) 腕：f/s > 0、f' < 0 で |f'| のほうが大きい（1 ≤ s/a < 2）。水はどこでも反時計回り", all(0 < float((f8 / s).subs({aa: 1, bbb: 2, Omg: 1, s: q})) < -float(sp.diff(f8, s).subs({aa: 1, bbb: 2, Omg: 1, s: q})) for q in (1.0, 1.4, 1.8, 1.99)))
check("標準8(4) b → ∞ で f → a²Ω/s、回転 → 0", eq(sp.limit(f8, bbb, sp.oo), aa**2 * Omg / s) and sp.limit(r8, bbb, sp.oo) == 0 and eq(sp.simplify(f8 - aa**2 * Omg / (1 - aa**2 / bbb**2) * (1 / s - s / bbb**2))))
check("標準8 図2：b = 2a では b → ∞ より速く 0 へ減る", all((4 / q - q) / 3 < 1 / q for q in (1.1, 1.5, 1.9)))
check("標準8 極限 狭いすきまで f ≈ aΩ(b−s)/(b−a)", close(f8.subs({aa: 1, bbb: 1.001, Omg: 1, s: 1.0004}), 0.6, 2e-3))
check("標準8 数値 面積 3πa² × (−2Ω/3) = −2πa²Ω", eq(3 * pi * aa**2 * r8.subs(bbb, 2 * aa), -2 * pi * aa**2 * Omg))
wf = aa * Omg * sp.log(bbb / s) / sp.log(bbb / aa)
val = {aa: 1, bbb: 2, Omg: 1, s: sp.Rational(3, 2)}
check("標準8 よくある誤り：対数の解は f'' + f'/s = 0、s = 1.5a で 0.42aΩ、正しい値は 0.39aΩ", eq(sp.simplify(sp.diff(wf, s, 2) + sp.diff(wf, s) / s)) and eq(wf.subs(s, bbb)) and shown(wf.subs(val), "0.42") and shown(f8.subs(val), "0.39"))
check("標準8 よくある誤り：f = Ωs は f'' + f'/s = Ω/s ≠ 0、正しい方程式は満たす", eq(sp.diff(Omg * s, s, 2) + sp.diff(Omg * s, s) / s, Omg / s) and eq(sp.diff(Omg * s, s, 2) + sp.diff(Omg * s, s) / s - Omg * s / s**2))
check("標準8 もう一歩：同じ角速度なら回転 2Ω", eq(sp.diff(s * Omg * s, s) / s, 2 * Omg))

# ── 標準9　回転が、自分自身と同じ向きの場 ─────────────────
B2 = sp.Matrix([sp.sin(k * z), sp.cos(k * z), 0])
check("標準9(2) rot B = kB、div B = 0、∇²B = −k²B", vec0(curl(B2) - k * B2) and eq(div(B2)) and vec0(B2.applyfunc(lap) + k**2 * B2))
check("標準9(2) 4つの面での向き +y、+x、−y、−x（z が増えると時計回り）", [tuple(B2.subs(z, q / k)) for q in (0, pi / 2, pi, 3 * pi / 2)] == [(0, 1, 0), (1, 0, 0), (0, -1, 0), (-1, 0, 0)])
check("標準9(1) 一般の場で div(rot B) = 0、rot(rot B) = ∇(div B) − ∇²B", (lambda G: eq(div(curl(G))) and vec0(curl(curl(G)) - (sp.Matrix([sp.diff(div(G), v) for v in (x, y, z)]) - G.applyfunc(lap))))(sp.Matrix([sp.Function(nm)(x, y, z) for nm in "PQS"])))
dz, dx = 0.02, 0.03


def rect(u4):
    """z → x の順に回る長方形（原点が中心、y = 0）"""
    q = u4 * 4
    Z = np.where(q < 1, -dz / 2 + dz * q, np.where(q < 2, dz / 2, np.where(q < 3, dz / 2 - dz * (q - 2), -dz / 2)))
    X = np.where(q < 1, -dx / 2, np.where(q < 2, -dx / 2 + dx * (q - 1), np.where(q < 3, dx / 2, dx / 2 - dx * (q - 3))))
    return X, 0 * X, Z


kk = 1.7
Bn = lambda X, Y, Z: (np.sin(kk * Z), np.cos(kk * Z), 0 * Z)
check("標準9(3) 長方形の循環 2B₀ sin(kΔz/2)Δx ≈ kB₀ΔzΔx", close(circ(Bn, rect), 2 * math.sin(kk * dz / 2) * dx, 1e-6) and close(circ(Bn, rect) / (dz * dx), kk, 1e-3))
check("標準9(3) z 軸から x 軸へ回す向きと右手の関係の法線は +y", sp.Matrix([0, 0, 1]).cross(sp.Matrix([1, 0, 0])) == sp.Matrix([0, 1, 0]))
B1 = sp.Matrix([0, sp.cos(k * x), 0])
B4 = B1 + curl(B1) / k
check("標準9(4) B₁ は div 0、∇²B₁ = −k²B₁、作った場 (0, cos kx, −sin kx) は rot B = kB", eq(div(B1)) and vec0(B1.applyfunc(lap) + k**2 * B1) and vec0(B4 - sp.Matrix([0, sp.cos(k * x), -sp.sin(k * x)])) and vec0(curl(B4) - k * B4))
B5 = B1 - curl(B1) / k
check("標準9 よくある誤り：引いた場 (0, cos kx, sin kx) は rot B = −kB", vec0(B5 - sp.Matrix([0, sp.cos(k * x), sp.sin(k * x)])) and vec0(curl(B5) + k * B5))
check("標準9 よくある誤り：xy 平面の中の長方形では回転の z 成分が 0", curl(B2)[2] == 0)
check("標準9 極限 k → 0 で (0,1,0)、(sin kz)'' = −k² sin kz", tuple(B2.applyfunc(lambda q: sp.limit(q, k, 0))) == (0, 1, 0) and eq(sp.diff(sp.sin(k * z), z, 2), -(k**2) * sp.sin(k * z)))
turn = lambda B, v, e1, e2: sp.simplify(B.dot(e1) * sp.diff(B.dot(e2), v) - B.dot(e2) * sp.diff(B.dot(e1), v))
ex, ey, ez = sp.Matrix([1, 0, 0]), sp.Matrix([0, 1, 0]), sp.Matrix([0, 0, 1])
check("標準9 別の確かめ：(2) は z 軸の正の側から、(4) は x 軸の正の側から見て、どちらも時計回り（引いた場は反時計回り）", turn(B2, z, ex, ey) == -k and turn(B4, x, ey, ez) == -k and turn(B5, x, ey, ez) == k)
check("標準9 もう一歩：2つの場の和も rot B = kB", vec0(curl(B2 + B4) - k * (B2 + B4)))

print("ALL OK" if ok_all else "SOME NG")
sys.exit(0 if ok_all else 1)
