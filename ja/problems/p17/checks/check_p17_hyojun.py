#!/usr/bin/env python3
"""問題集 第17巻「静電場Ⅰ」標準1〜9 の検算（乙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・もう一歩・図の中の数値を、
解説の式をなぞらずに確かめる。式は SymPy で、値は数値（数値積分、小さな部分の和、運動を追う計算、乱数）で確かめる。
使い方: python3 -B ja/problems/p17/checks/check_p17_hyojun.py   （各行が OK なら合格）"""
import math
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp

ok_all = True
EPS0, K0, E_ = 8.85e-12, 8.99e9, 1.60e-19
pi = sp.pi


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(a - b)) == 0


def close(a, b, rel=1e-6, abs_=1e-12):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def shown(val, txt):
    """原稿に書いた小数 txt（文字列。"6.7e3" の形もよい）が、丸める前の値 val を、その桁で四捨五入したものか。"""
    d, t = Decimal(repr(float(val))), Decimal(txt)
    return d.quantize(Decimal((0, (1,), t.as_tuple().exponent)), rounding=ROUND_HALF_UP) == t


# ── 標準1　十字に渡した2本の糸 ─────────────────────────────
# (1) 次元：λ1 λ2 ε0^a d^b = 力。基本の次元 M, L, T, Q のべき
a_, b_ = sp.symbols("a b")
lam_, eps_, F_, L_ = sp.Matrix([0, -1, 0, 1]), sp.Matrix([-1, -3, 2, 2]), sp.Matrix([1, 1, -2, 0]), sp.Matrix([0, 1, 0, 0])
sol = sp.solve(list(2 * lam_ + a_ * eps_ + b_ * L_ - F_), [a_, b_], dict=True)
check("標準1(1) 次元のつり合いは a = −1、b = 0 だけ（M・L・T・Q の4つともそろう）", sol == [{a_: -1, b_: 0}])
check("標準1(1) [ε0] = Q²T²/(M L³)：クーロンの法則 Q²/(力·L²) から", list(sp.Matrix([0, 0, 0, 2]) - F_ - 2 * L_) == list(eps_))


def cross_force(d, th, lo=-np.inf, hi=np.inf):
    """糸 A（x 軸）の電場の中の、向き (cosθ, sinθ, 0)・高さ d の糸 B が受ける力。単位 λ1λ2/ε0。成分ごとに積分"""
    def comp(k):
        def f(t):
            y, z = t * math.sin(th), d
            s2 = y * y + z * z
            return (y, z)[k] / (2 * math.pi * s2)
        return f
    fz = quad(comp(1), lo, hi, limit=400)[0]
    fy = quad(comp(0), -50 * d, 50 * d, limit=400)[0]
    return fy, fz


vals = [cross_force(d, math.pi / 2) for d in (0.3, 1.0, 4.0)]
check("標準1(2) C = 1/2（d = 0.3、1、4 で同じ。横向きの成分は0）", all(close(v[1], 0.5, 1e-6) and abs(v[0]) < 1e-9 for v in vals))
check("標準1(3) 角 θ で 1/(2 sin θ) 倍（θ = 10°, 30°, 60°、d を変えても同じ）",
      all(close(cross_force(d, math.radians(t))[1], 1 / (2 * math.sin(math.radians(t))), 1e-6) for t in (10, 30, 60) for d in (0.5, 2.0)))
d_, th_ = sp.symbols("d theta", positive=True)
check("標準1(3) λλ/(2πε0 d) × πd/sinθ = λλ/(2ε0 sinθ)", eq(1 / (2 * pi * d_) * pi * d_ / sp.sin(th_), 1 / (2 * sp.sin(th_))))
check("標準1(4) |y| ≤ d の部分がちょうど半分（β は −π/4〜π/4）", close(cross_force(1.7, math.pi / 2, -1.7, 1.7)[1], 0.25, 1e-9))
F1 = (1.0e-6) ** 2 / (2 * EPS0)
check("標準1(5) 0.056 N", shown(F1, "0.056"))
fr = cross_force(1.0, math.pi / 2, -20, 20)[1] / 0.5
check("標準1(5) 両側 20d ずつなら 0.968 倍（97%）、arctan 20 = 1.52", shown(fr, "0.968") and shown(100 * fr, "97") and shown(math.atan(20), "1.52") and shown(2 * 1.52 / math.pi, "0.968"))
par = 2 * K0 * 1e-12 / 0.010
check("標準1 確かめ d = 1.0 cm で 1.8 N/m、πd = 0.031 m、積 0.056 N", shown(par, "1.8") and shown(math.pi * 0.01, "0.031") and shown(par * math.pi * 0.01, "0.056"))
bad = quad(lambda y: 1 / (2 * math.pi) / math.sqrt(1 + y * y), -20, 20)[0] * 2 * F1
check("標準1 誤り1 向きを考えずに足すと 20d まで で 0.13 N、正しい 0.055 N の2倍以上", shown(bad, "0.13") and shown(fr * F1, "0.055") and bad > 2 * fr * F1)
check("標準1 誤り1 糸が長いほど、いくらでも大きくなる（ln で増える）", quad(lambda y: 1 / math.sqrt(1 + y * y), 0, 1e6, limit=500)[0] > 14)
check("標準1 誤り2 距離を √(t²+d²) のままにすると θ によらず 1/2", close(quad(lambda t: 1 / (2 * math.pi * (1 + t * t)), -np.inf, np.inf)[0], 0.5))
check("標準1 誤り3 λλ/(ε0 d) は力より長さの次元が1つ少ない（N/m）", list(2 * lam_ - eps_ - L_) == list(F_ - L_))
# もう一歩：間隔 w で並べた糸の列の上の電場を、横へ1周期ぶん平均すると σ/(2ε0)（距離によらない）
w = 0.7
for zz_ in (0.2, 1.5):
    ys = (np.arange(400) + 0.5) / 400 * w
    n = np.arange(-20000, 20001) * w
    ez = np.mean([(zz_ / (2 * math.pi * ((y - n) ** 2 + zz_ ** 2))).sum() for y in ys])
    check(f"標準1 もう一歩 糸を並べた平面の電場の平均は λ/(2ε0 w)（高さ {zz_}）", close(ez, 1 / (2 * w), 1e-3))


# ── 標準2　三角形の針金 ────────────────────────────────
def seg(P, A, B, n=20000):
    """線分 AB（λ = 1）が P につくる電場を、小さな部分の和で。単位 λ/(2πε0)"""
    P, A, B = (np.array(v, float) for v in (P, A, B))
    t = (np.arange(n) + 0.5) / n
    dv = P - (A + np.outer(t, B - A))
    rr = np.linalg.norm(dv, axis=1)
    return (dv / rr[:, None] ** 3).sum(axis=0) * np.linalg.norm(B - A) / n / 2


def angle(P, A, B):
    u, v = np.array(A, float) - P, np.array(B, float) - P
    return math.acos(u @ v / np.linalg.norm(u) / np.linalg.norm(v))


rng = np.random.default_rng(3)
good = True
for _ in range(20):
    A, B, P = rng.uniform(-2, 2, (3, 2))
    ab = (B - A) / np.linalg.norm(B - A)
    s_ = abs(ab[0] * (P - A)[1] - ab[1] * (P - A)[0])
    if s_ < 0.3:
        continue
    f = seg(P, A, B)
    psi = angle(P, A, B)
    bis = -((A - P) / np.linalg.norm(A - P) + (B - P) / np.linalg.norm(B - P))
    good &= close(np.linalg.norm(f), math.sin(psi / 2) / s_, 1e-4) and close(f @ bis, np.linalg.norm(f) * np.linalg.norm(bis), 1e-6)
check("標準2(2) でたらめな線分と点で、大きさ sin(ψ/2)/s・向きは2等分線（垂線の足が線分の外でも）", good)
be, s = sp.symbols("beta s", positive=True)
ell = s / sp.cos(be)
check("標準2(1) 小さな部分：針金の (1/ℓ²)·(ℓ/cosβ) = 円弧の (1/s²)·s = 1/s", eq(ell / sp.cos(be) / ell**2, 1 / s) and eq(sp.diff(s * sp.tan(be), be), ell / sp.cos(be)))
ps = sp.symbols("psi", positive=True)
check("標準2(2) 円弧の積分 ∫cosγ dγ = 2 sin(ψ/2)", eq(sp.integrate(sp.cos(be), (be, -ps / 2, ps / 2)), 2 * sp.sin(ps / 2)))


def incenter(T):
    T = [np.array(v, float) for v in T]
    la, lb, lc = (np.linalg.norm(T[1] - T[2]), np.linalg.norm(T[2] - T[0]), np.linalg.norm(T[0] - T[1]))
    return (la * T[0] + lb * T[1] + lc * T[2]) / (la + lb + lc)


def closed(P, T):
    return sum(seg(P, T[i], T[(i + 1) % len(T)]) for i in range(len(T)))


tris = [[(0, 0), (4, 0), (0, 3)], [(0, 0), (5, 0.3), (1, 2)], [(0, 0), (1, 0), (3, 2.5)]]
check("標準2(3) 形の違う3つの三角形で、内側に接する円の中心の電場が0", all(np.linalg.norm(closed(incenter(T), T)) < 1e-5 for T in tris))
T345 = tris[0]
P345 = incenter(T345)
check("標準2(4) 3:4:5 の三角形：中心 (1, 1)、r0 = 1、斜辺を見込む角 135°", np.allclose(P345, (1, 1)) and close(math.degrees(angle(P345, (4, 0), (0, 3))), 135))
rest = seg(P345, (0, 0), (4, 0)) + seg(P345, (0, 3), (0, 0))
check("標準2(4) 残る2本の電場は 0.92 倍（sin 67.5° = 0.924）", shown(np.linalg.norm(rest), "0.92") and shown(math.sin(math.radians(67.5)), "0.924"))
dirn = math.degrees(math.atan2(rest[1], rest[0]))
check("標準2(4) 向きは 49.07°（135° の2等分線、図の値）、斜辺の垂線 53.13° から約 4° ずれ、斜辺のほうを向く",
      close(dirn, 49.07, 1e-3) and close(dirn, (math.degrees(math.atan2(-1, 3)) + math.degrees(math.atan2(2, -1))) / 2, 1e-4) and shown(math.degrees(math.atan2(4, 3)) - dirn, "4"))
check("標準2 図2 見込む角の境：−18.43°、116.57°、225°", shown(math.degrees(math.atan2(-1, 3)), "-18.43") and shown(math.degrees(math.atan2(2, -1)), "116.57") and close(math.degrees(math.atan2(-1, -1)) + 360, 225))
check("標準2 確かめ 残りの円弧は 225°、sin 112.5° = sin 67.5°", 360 - 135 == 225 and close(math.sin(math.radians(112.5)), math.sin(math.radians(67.5))))
rect = [(0, 0), (3, 0), (3, 1.4), (0, 1.4)]
check("標準2(5) 正方形でない長方形の中心でも0。4辺までの距離は等しくない", np.linalg.norm(closed(np.array([1.5, 0.7]), rect)) < 1e-6 and 1.5 != 0.7)
check("標準2 確かめ ψ → 180° で 1/s（無限に長い直線）", close(np.linalg.norm(seg((0, 1), (-3000, 0), (3000, 0), 3000000)), 1, 1e-3))
check("標準2 誤り1 3:4:5 の重心では 0.36 倍が残る", shown(np.linalg.norm(closed(np.array([4 / 3, 1.0]), T345)), "0.36"))
check("標準2 誤り2 sin ψ とすると 0.71 倍、ψ = 180° で0", shown(math.sin(math.radians(135)), "0.71") and abs(math.sin(math.pi)) < 1e-12)
rh = [(2, 0), (0, 1), (-2, 0), (0, -1)]
quad4 = [(math.cos(t) / 1, math.sin(t)) for t in np.radians([10, 95, 200, 290])]  # 接点の向き
tang = []
for i in range(4):  # となり合う接線の交点
    n1, n2 = np.array(quad4[i]), np.array(quad4[(i + 1) % 4])
    tang.append(tuple(np.linalg.solve(np.array([n1, n2]), np.array([1.0, 1.0]))))
check("標準2 もう一歩 ひし形と、円に接するでたらめな四角形の、円の中心で0", np.linalg.norm(closed(np.array([0.0, 0.0]), rh)) < 1e-6 and np.linalg.norm(closed(np.array([0.0, 0.0]), tang)) < 1e-5)


# ── 標準3　油の粒 ───────────────────────────────────
b3, E3, v0 = 3.2e-10, 1.0e5, 115e-6
W3 = b3 * v0
us = [-65e-6, 35e-6, 85e-6, 185e-6]
qs = [(W3 + b3 * u) / E3 for u in us]
check("標準3(1) W = 3.68e-14 N（≈ 3.7e-14）", close(W3, 3.68e-14) and shown(W3 * 1e14, "3.7"))
check("標準3(2) b/E = 3.2e-15 C·s/m（1 μm/s あたり 3.2e-21 C）、電荷 1.6, 4.8, 6.4, 9.6 e-19 C", close(b3 / E3, 3.2e-15) and all(close(q, x * 1e-19) for q, x in zip(qs, (1.6, 4.8, 6.4, 9.6))))
check("標準3(2) v0 + u = 50, 150, 200, 300、比 1:3:4:6", [round((v0 + u) * 1e6) for u in us] == [50, 150, 200, 300] and [round(q / qs[0], 6) for q in qs] == [1, 3, 4, 6])
check("標準3(3) 35 と 185 だけなら 4.8 と 9.6：公約数 4.8/n（n = 1, 2, 3, …）はどれも両方を割り切る", all(close(q / (4.8e-19 / n), round(q / (4.8e-19 / n))) for q in (qs[1], qs[3]) for n in range(1, 8)))
check("標準3(3) 1.6e-19 C を加えると n は3の倍数だけ残る（n ≤ 12）", [n for n in range(1, 13) if abs(qs[0] / (4.8e-19 / n) - round(qs[0] / (4.8e-19 / n))) < 1e-9] == [3, 6, 9, 12])
check("標準3(3) 4つとも 0.8e-19 C の整数倍でもある", all(close(q / 0.8e-19, round(q / 0.8e-19)) for q in qs))
m3 = W3 / 9.8
check("標準3(4) m/b = v0/g = 1.2e-5 s、そのあいだに 185 μm/s で約 2e-9 m", close(m3 / b3, v0 / 9.8) and shown(m3 / b3 * 1e5, "1.2") and shown(185e-6 * m3 / b3 * 1e9, "2"))
so = solve_ivp(lambda t, y: [(qs[1] * E3 - W3 - b3 * y[0]) / m3], (0, m3 / b3), [-65e-6], rtol=1e-10, atol=1e-16)
check("標準3(4) 運動を追うと、m/b 後のずれは 1/e 倍", close((so.y[0, -1] - 35e-6) / (-100e-6), math.exp(-1), 1e-6))
check("標準3(5) 2% のずれで正しい整数に丸まるのは n ≤ 24、n = 25 でちょうど半個", all(round(0.98 * n) == n == round(1.02 * n) for n in range(1, 25)) and close(0.02 * 25, 0.5) and round(1.02 * 26) != 26)
q10 = 1000 * W3 / E3
check("標準3(5) 半径10倍：重さ 3.7e-11 N、電荷 3.7e-16 C、約2300個ぶん、1個は 0.04%", shown(1000 * W3 * 1e11, "3.7") and shown(q10 * 1e16, "3.7") and round(q10 / E_, -2) == 2300 and shown(100 * E_ / q10, "0.04"))
check("標準3(5) eE = 1.6e-14 N は重さの約4割", close(E_ * E3, 1.6e-14) and shown(E_ * E3 / W3, "0.4"))
check("標準3 確かめ q = 0 なら u = −115 μm/s", close(-W3 / b3, -115e-6))
check("標準3 確かめ 1個ぶんの速さ eE/b = 5.0e-5 m/s = 50 μm/s、記録の差 100, 50, 100", close(E_ * E3 / b3, 5.0e-5) and [35 + 65, 85 - 35, 185 - 85] == [100, 50, 100])
check("標準3 図2 速さの目盛り −115, −65, …, 185 が 0〜6 個ぶん", [-115 + 50 * n for n in range(7)] == [-115, -65, -15, 35, 85, 135, 185] and all(close((W3 + b3 * (-115 + 50 * n) * 1e-6) / E3 + 1e-30, n * E_ + 1e-30, 1e-6, 1e-30) for n in range(7)))
qw = (W3 + b3 * 65e-6) / E3
check("標準3 誤り1 u = +65 とすると 5.8e-19 C、1.6e-19 の 3.6 倍", shown(qw * 1e19, "5.8") and shown(qw / E_, "3.6"))
qn = [b3 * u / E3 * 1e19 for u in us[1:]]
check("標準3 誤り2 重さを忘れると 1.1, 2.7, 5.9。差は 1.6, 3.2 で気づけない", [shown(x, t) for x, t in zip(qn, ("1.1", "2.7", "5.9"))] == [True] * 3 and close(qn[1] - qn[0], 1.6) and close(qn[2] - qn[1], 3.2))
check("標準3 誤り3 1.6e-19 C で 3個と6個", close(qs[1] / 1.6e-19, 3) and close(qs[3] / 1.6e-19, 6))

# ── 標準4　球を輪切り ─────────────────────────────────
rho, R, h, z, eps, Q, t_ = sp.symbols("rho R h z epsilon_0 Q t", positive=True)
F4 = sp.integrate(rho * rho * z / (3 * eps) * pi * (R**2 - z**2), (z, h, R))
F4s = pi * rho**2 * (R**2 - h**2) ** 2 / (12 * eps)
check("標準4(2) πρ²(R²−h²)²/(12ε0)", eq(F4, F4s))
check("標準4(2) h = 0 で 3Q²/(64πε0R²) = (3/16)·Q²/(4πε0R²)", eq(F4s.subs({h: 0, rho: 3 * Q / (4 * pi * R**3)}), 3 * Q**2 / (64 * pi * eps * R**2)) and eq(sp.Rational(3, 16) / (4 * pi), sp.Rational(3, 64) / pi))
check("標準4(3) 面積で割ると ρ²(R²−h²)/(12ε0)、h について減り、h = 0 で最大", eq(F4s / (pi * (R**2 - h**2)), rho**2 * (R**2 - h**2) / (12 * eps)) and sp.diff(rho**2 * (R**2 - h**2) / (12 * eps), h).is_negative)
# (1) 小さな電荷の集まりで：上の部分どうしの力の和は0、全体の電場で足しても下からの力だけ
rg = np.random.default_rng(5)
pts = rg.uniform(-1, 1, (900, 3))
pts = pts[(pts**2).sum(1) < 1]
up = pts[:, 2] > 0.2
D = pts[:, None, :] - pts[None, :, :]
r3 = ((D**2).sum(2) + np.eye(len(pts))) ** 1.5
f = D / r3[:, :, None]
np.einsum("iik->ik", f)[:] = 0
self_up = f[up][:, up].sum((0, 1))
check("標準4(1) 上の部分どうしの力の和は0（点電荷を数百個置いて直接足す）", np.abs(self_up).max() < 1e-8 and np.allclose(f[up].sum((0, 1)), f[up][:, ~up].sum((0, 1))))
b_s = sp.symbols("b_s", positive=True)
Eself = rho * sp.Rational(4, 3) * pi * b_s**3 / (4 * pi * eps * b_s**2)
check("標準4(1) 半径 b の小さな球が自分の中につくる電場は ρb/(3ε0) 以下。上の部分で全部足しても（電荷×この値）、b → 0 で0", eq(Eself, rho * b_s / (3 * eps)) and sp.limit(rho * sp.Rational(2, 3) * pi * R**3 * Eself, b_s, 0) == 0)
P = rg.uniform(-1, 1, (1600000, 3))
P = P[(P**2).sum(1) < 1]
u4, d4 = P[P[:, 2] > 0], P[P[:, 2] < 0]
n4 = min(len(u4), len(d4))
print(f"     （2つの半球から、点の組を {n4} 組とった）")
D4 = u4[:n4] - d4[:n4]
Fmc = (D4[:, 2] / (D4**2).sum(1) ** 1.5).mean() / 4
check("標準4 確かめ 乱数で選んだ点の組（何十万組、Q/2 ずつ）の力の平均は約 0.19（3/16 = 0.1875）", n4 > 200000 and shown(Fmc, "0.19") and 3 / 16 == 0.1875)
FU = 3 / 16 * 92**2 * 1.44 / 7.4**2
check("標準4(4) 42 MeV/fm、1 MeV/fm = 160 N、6.7e3 N、約 680 kg", shown(FU, "42") and close(1.60e-13 / 1e-15, 160) and shown(FU * 160 / 1e3, "6.7") and shown(FU * 160 / 9.8 / 100, "6.8"))
Fg = 3 / 16 * 6.67e-11 * (4.0e-25) ** 2 / (7.4e-15) ** 2
check("標準4(4) 質量約 4.0e-25 kg（核子238個）の万有引力は約 4e-32 N", shown(238 * 1.67e-27 * 1e25, "4.0") and shown(Fg * 1e32, "4"))
check("標準4 確かめ 薄いかけら：πρ²R²t²/(3ε0) = かけらの電荷 ρπRt² × 表面の電場", sp.limit(F4s.subs(h, R - t_) / (pi * rho**2 * R**2 * t_**2 / (3 * eps)), t_, 0) == 1
      and eq(rho * pi * R * t_**2 * rho * R / (3 * eps), pi * rho**2 * R**2 * t_**2 / (3 * eps)) and sp.limit(sp.integrate(pi * (R**2 - z**2), (z, R - t_, R)) / (pi * R * t_**2), t_, 0) == 1)
r = sp.symbols("r", positive=True)
Fmag = sp.integrate(rho * rho * r / (3 * eps) * 2 * pi * r**2, (r, 0, R))
check("標準4 誤り1 大きさのまま球の全体で足すと πρ²R⁴/(3ε0) が残る。正しい式は、球の全体（h = −R）で0", eq(sp.integrate(rho * rho * r / (3 * eps) * 4 * pi * r**2, (r, 0, R)), pi * rho**2 * R**4 / (3 * eps)) and F4s.subs(h, -R) == 0)
check("標準4 誤り1 大きさのまま足すと πρ²R⁴/(6ε0)（2倍）、83 MeV/fm", eq(Fmag, pi * rho**2 * R**4 / (6 * eps)) and eq(Fmag, 2 * F4s.subs(h, 0)) and shown(2 * FU, "83"))
zc = sp.integrate(z * pi * (R**2 - z**2), (z, 0, R)) / (sp.Rational(2, 3) * pi * R**3)
check("標準4 誤り3 半球の重心は 3R/8、点電荷とみなすと 0.44 倍", eq(zc, 3 * R / 8) and shown(0.25 / (0.75**2), "0.44"))

# ── 標準5　どこでも同じ強さの電場 ───────────────────────────
E0, al = sp.symbols("E_0 alpha", positive=True)
rA = eps / r**2 * sp.diff(r**2 * E0, r)
check("標準5(1) ρ = 2ε0E0/r、薄い殻の電荷 8πε0E0 r dr、全電荷 4πε0E0R²", eq(rA, 2 * eps * E0 / r) and eq(rA * 4 * pi * r**2, 8 * pi * eps * E0 * r) and eq(sp.integrate(rA * 4 * pi * r**2, (r, 0, R)), 4 * pi * eps * E0 * R**2))
Qs = 4 * pi * eps * E0 * R**2
phA = E0 * (2 * R - r)
phB = E0 * (3 * R**2 - r**2) / (2 * R)
phO = Qs / (4 * pi * eps * r)
check("標準5(2) φ_A = E0(2R−r)：傾き −E0、表面で外とつながり E0R、中心 2E0R（2倍）", eq(-sp.diff(phA, r), E0) and eq(phA.subs(r, R), phO.subs(r, R)) and eq(phO.subs(r, R), E0 * R) and phA.subs(r, 0) == 2 * E0 * R)
check("標準5(3) 球 B：E = E0 r/R、φ は表面で E0R、中心で 1.5E0R、中心の傾き0", eq(-sp.diff(phB, r), E0 * r / R) and eq(phB.subs(r, R), E0 * R) and eq(phB.subs(r, 0), sp.Rational(3, 2) * E0 * R) and sp.diff(phB, r).subs(r, 0) == 0)
check("標準5(3) 外は E0R²/r²、E0R²/r。r = R で E がつながり、φ は折れない", eq(-sp.diff(phO, r), E0 * R**2 / r**2) and eq(sp.diff(phO, r).subs(r, R), -E0) and eq(sp.diff(phB, r).subs(r, R), -E0))
# ポテンシャルを、電荷を殻に分けて足す別の道で（中心）
check("標準5(2) 中心のポテンシャルを殻の和で：∫ρ r dr/ε0 = 2E0R", eq(sp.integrate(rA * r / eps, (r, 0, R)), 2 * E0 * R))


def run(acc, T, x0=1.0):
    return solve_ivp(lambda t, y: [y[1], acc(y[0])], (0, T), [x0, 0.0], max_step=2e-3, dense_output=True)


sA = run(lambda x: -1.0 if x > 0 else 1.0, 6)
r2 = math.sqrt(2)
check("標準5(4) 運動を追う：中心まで √2、向かいの表面 2√2 で止まり、4√2 でもどる（単位 √(R/α)）", abs(sA.sol(r2)[0]) < 3e-3 and close(abs(sA.sol(r2)[1]), r2, 3e-3) and close(sA.sol(2 * r2)[0], -1, 3e-3) and abs(sA.sol(2 * r2)[1]) < 5e-3 and close(sA.sol(4 * r2)[0], 1, 5e-3))
sB = run(lambda x: -x, 6.4)
check("標準5(5) 球 B は周期 2π の単振動、中心の速さ1", close(sB.sol(2 * math.pi)[0], 1, 1e-4) and close(abs(sB.sol(math.pi / 2)[1]), 1, 1e-4))
check("標準5(5) 比 2√2/π = 0.90、速さの比 √2", shown(4 * r2 / (2 * math.pi), "0.90") and close(4 * r2 / (2 * math.pi), 2 * r2 / math.pi))
xa = lambda t: 1 - t * t / 2 if t < r2 else (-(1 - (t - 2 * r2) ** 2 / 2) if t < 3 * r2 else 1 - (t - 4 * r2) ** 2 / 2)  # noqa: E731
check("標準5 図2 球 A の放物線のつなぎが、運動を追った結果と重なる", max(abs(xa(t) - sA.sol(t)[0]) for t in np.linspace(0, 4 * r2, 200)) < 1e-2)
check("標準5 確かめ エネルギー：減る量 qE0R と qE0R/2、速さ √(2αR) と √(αR)", eq(phA.subs(r, 0) - phA.subs(r, R), E0 * R) and eq(phB.subs(r, 0) - phB.subs(r, R), E0 * R / 2))
check("標準5 確かめ 小さな球面の流束 E0·4πr² → 0", sp.limit(E0 * 4 * pi * r**2, r, 0) == 0)
check("標準5 誤り2 φ = −E0 r は表面で −E0R（外は +E0R）", eq((-E0 * r).subs(r, R), -E0 * R))
check("標準5 誤り3 2R を同じ向きに加速すると 2√(R/α)（正しい 2√2 より短い）", close(math.sqrt(2 * 2.0), 2) and 2 < 2 * r2)
sq = run(lambda x: -1.0 if x > 0 else 1.0, 3.2, 0.25)
check("標準5 もう一歩 R/4 から放すと1往復は半分（2√2）", close(sq.sol(2 * r2)[0], 0.25, 2e-2) and close(4 * math.sqrt(2 * 0.25), 0.5 * 4 * r2))


# ── 標準6　曲がった網 ─────────────────────────────────
def trace(hh, V1, V2):
    """軸に平行に高さ hh（R = 1）で来た粒が、球面の網（頂点 0、中心 1）で曲がり、軸を横切る位置。速度の成分で計算"""
    v1, v2 = math.sqrt(V1), math.sqrt(V2)
    P_ = np.array([1 - math.sqrt(1 - hh * hh), hh])
    nn = np.array([1.0, 0.0]) - P_
    v = np.array([v1, 0.0])
    vt = v - (v @ nn) * nn
    vn2 = v2 * v2 - vt @ vt
    if vn2 < 0:
        return None
    out = vt + math.sqrt(vn2) * nn
    return P_[0] - P_[1] * out[0] / out[1]


check("標準6(2)(3) 軸の近く（h = 0.001R）で 400 V → 2R、225 V → 3R", close(trace(1e-3, 100, 400), 2, 1e-5) and close(trace(1e-3, 100, 225), 3, 1e-5))
check("標準6(2) 一般の式 R√V2/(√V2−√V1)（V1, V2 をいくつか変えて）", all(close(trace(1e-4, a, b), math.sqrt(b) / (math.sqrt(b) - math.sqrt(a)), 1e-6) for a, b in ((50, 60), (100, 900), (7, 1000))))
h6, V1s, V2s = sp.symbols("h V_1 V_2", positive=True)
check("標準6(2) R/(1−√(V1/V2)) = R√V2/(√V2−√V1)", eq(sp.simplify(R / (1 - sp.sqrt(V1s) / sp.sqrt(V2s)) - R * sp.sqrt(V2s) / (sp.sqrt(V2s) - sp.sqrt(V1s))), 0))
check("標準6(2) 網の奥行きは h²/(2R)", sp.series(R - sp.sqrt(R**2 - h6**2), h6, 0, 4).removeO() == h6**2 / (2 * R))
check("標準6(4) 400 V → 100 V：sin α2 = 2 sin α1、境は 30°（29.9° は通り、30.1° は通らない）", trace(math.sin(math.radians(29.9)), 400, 100) is not None and trace(math.sin(math.radians(30.1)), 400, 100) is None)
check("標準6(4) 400 cos²30° = 300 eV", close(400 * math.cos(math.radians(30)) ** 2, 300))


# (5) すき間を細い一様な電場として、質量と電荷の違う粒を追う（平らな網・角 20° で曲がったあとの向き）
def gap(m, q, V1=100.0, V2=400.0, ang=math.radians(20), w_=1e-3):
    v = math.sqrt(2 * q * V1 / m)
    ax = q * (V2 - V1) / w_ / m
    vx, vy = v * math.cos(ang), v * math.sin(ang)
    vx2 = math.sqrt(vx * vx + 2 * ax * w_)
    return math.atan2(vy, vx2)


check("標準6(5) 電子と、質量も電荷も違うイオンで、曲がったあとの向きが同じ（sin の比は √(V1/V2)）", close(gap(9.11e-31, 1.6e-19), gap(5.9e-26, 3.2e-19), 1e-12) and close(math.sin(gap(9.11e-31, 1.6e-19)), 0.5 * math.sin(math.radians(20)), 1e-9))
check("標準6 確かめ h = 0.10R で 1.997R、ずれ約 0.1%", shown(trace(0.10, 100, 400), "1.997") and shown(100 * (2 - trace(0.10, 100, 400)) / 2, "0.1"))
check("標準6 確かめ V2 → V1 で f → ∞、V2 → ∞ で f → R", trace(1e-6, 100, 100.0001) > 1e5 and close(trace(1e-4, 100, 1e14), 1, 1e-5))
check("標準6 誤り1 V sin α = 一定 とすると、境の角は約 14°", shown(math.degrees(math.asin(100 / 400)), "14"))
check("標準6 誤り2 傾きを α2 とすると 400 V では同じ 2R、225 V では 1.5R、V2 → V1 で R", close(1 / math.sqrt(100 / 400), 2) and close(1 / math.sqrt(100 / 225), 1.5) and close(1 / math.sqrt(100 / 100.0), 1))
check("標準6 もう一歩 h = 0.50R で約 1.9R", shown(trace(0.50, 100, 400), "1.9"))
check("標準6 図2 sin α1 = 0.6、sin α2 = 0.3（36.87°、17.46°）、矢印の長さ 1.5 と 3.0 で網にそう成分が同じ", shown(math.degrees(math.asin(0.6)), "36.87") and shown(math.degrees(math.asin(0.3)), "17.46") and close(1.5 * 0.6, 3.0 * 0.3))
check("標準6 図3 h = 0.25R の道すじは 1.98R で軸を横切る（印の 2R とほぼ重なる）", shown(trace(0.25, 100, 400), "1.98"))

# ── 標準7　立方体 ───────────────────────────────────
gx, gw = np.polynomial.legendre.leggauss(60)
gu, gw = (gx + 1) / 2, gw / 2


def corner_box(A, B, C):
    """直方体 A×B×C の角での ∫dV/r（角錐に分けて特異点を消す）"""
    tot = 0.0
    U, V = np.meshgrid(gu, gu)
    WW = np.outer(gw, gw)
    for a, b, c in ((A, B, C), (B, C, A), (C, A, B)):
        tot += (WW * a * b * c / np.sqrt(a * a + (b * U) ** 2 + (c * V) ** 2)).sum() / 2
    return tot


def pot_box(p, L=(1, 1, 1)):
    return sum(corner_box(x, y, zz) for x in (p[0], L[0] - p[0]) for y in (p[1], L[1] - p[1]) for zz in (p[2], L[2] - p[2]) if min(x, y, zz) > 0)


Cc, Ck = pot_box((0.5, 0.5, 0.5)) / (4 * math.pi), pot_box((0, 0, 0)) / (4 * math.pi)
mc = rg.uniform(-0.5, 0.5, (2000000, 3))
check("標準7 立方体の中心の積分を、乱数でも（0.189）", shown((1 / np.linalg.norm(mc, axis=1)).mean() / (4 * math.pi), "0.189"))
check("標準7(2) 中心は角の2倍。C′ = 0.1894、C = 0.0947", close(Cc / Ck, 2, 1e-9) and shown(Cc, "0.1894") and shown(Ck, "0.0947") and shown(Cc, "0.189"))
check("標準7(1)(2) 1辺を半分にすると 1/4 倍", close(corner_box(0.5, 0.5, 0.5) / corner_box(1, 1, 1), 0.25, 1e-12))
check("標準7(3) 7つの小さな立方体が角につくるポテンシャルの和 = 7/4 φ角", close(7 * corner_box(0.5, 0.5, 0.5) / corner_box(1, 1, 1), 7 / 4, 1e-12))


def corner_rect(A, B):
    return quad(lambda t: A / math.cos(t), 0, math.atan2(B, A))[0] + quad(lambda t: B / math.cos(t), 0, math.atan2(A, B))[0]


check("標準7(4) 正方形の板：半分の大きさで 1/2 倍、中心は角の2倍", close(corner_rect(0.5, 0.5) / corner_rect(1, 1), 0.5, 1e-9) and close(4 * corner_rect(0.5, 0.5) / corner_rect(1, 1), 2, 1e-9))
x_, dd, aa = sp.symbols("x d a", positive=True)
check("標準7(4) 線の端から d の点：ln((a+d)/d)、d → 0 で無限大", eq(sp.simplify(sp.expand_log(sp.integrate(1 / (x_ + dd), (x_, 0, aa)) - sp.log((aa + dd) / dd), force=True)), 0) and sp.limit(sp.log((aa + dd) / dd), dd, 0) == sp.oo)
Rs = (3 / (4 * math.pi)) ** (1 / 3)
check("標準7(5) 1/8 < C′ < 3/8（半径 a/2 と √3a/2 の球）", close(0.5**2 / 2, 1 / 8) and close((math.sqrt(3) / 2) ** 2 / 2, 3 / 8) and 1 / 8 < Cc < 3 / 8)
check("標準7(5) 同じ体積の球：半径 0.62a、0.192。a/2 < 0.62a < √3a/2", shown(Rs, "0.62") and shown(Rs**2 / 2, "0.192") and 0.5 < Rs < math.sqrt(3) / 2)
inside = (np.abs(mc) < 0.5).all(1)
rr_ = np.linalg.norm(rg.uniform(-0.9, 0.9, (2000000, 3)), axis=1)
pp = rg.uniform(-0.9, 0.9, (2000000, 3))
rp = np.linalg.norm(pp, axis=1)
cu, sb = (np.abs(pp) < 0.5).all(1), rp < Rs
check("標準7(5) はみ出す体積は同じ。立方体だけの部分は必ず 0.62a より遠く、球だけの部分は近い", close((cu & ~sb).sum(), (sb & ~cu).sum(), 2e-2) and rp[cu & ~sb].min() >= Rs and rp[sb & ~cu].max() <= Rs)
check("標準7 確かめ 球の 0.192 より約2%小さい", shown(100 * (1 - Cc / (Rs**2 / 2)), "2"))
check("標準7 確かめ 別の道：1辺 2a の立方体の中心 4φ中 = 8φ角", close(pot_box((1, 1, 1), (2, 2, 2)) / (4 * math.pi), 8 * Ck, 1e-9) and close(8 * Ck, 4 * Cc, 1e-9))
check("標準7 誤り1 φ角/8 とすると φ中 = φ角（本当は中心のほうが高い）", 8 / 8 == 1 and Cc > Ck)
check("標準7 誤り2 中心の値 φ中/4 を引くと 3/2 倍、8つで −2 倍", 2 - 2 / 4 == 1.5 and 2 - 8 * 0.5 == -2)
check("標準7 もう一歩 直方体 1×2×0.6 でも中心は角の2倍、同じ体積の球より小さい", close(pot_box((0.5, 1, 0.3), (1, 2, 0.6)) / pot_box((0, 0, 0), (1, 2, 0.6)), 2, 1e-6) and pot_box((0.5, 1, 0.3), (1, 2, 0.6)) / (4 * math.pi) < (3 * 1.2 / (4 * math.pi)) ** (2 / 3) / 2)
check("標準7 図2 矢印の始点は球の中・立方体の外、終点は立方体の中・球の外（1辺3の図の座標）", math.hypot(0.1, 1.69) < 3 * Rs and 1.69 > 1.5 and math.hypot(1.4, 1.4) > 3 * Rs and 1.4 < 1.5)


# ── 標準8　箱の中心 ──────────────────────────────────
def top_only(x, y, zz, H=1.0, N=121):
    """[-1/2, 1/2]² × [-H/2, H/2] の箱で、上の面だけ1のときのポテンシャル（級数）"""
    s_ = 0.0
    for i in range(1, N, 2):
        for j in range(1, N, 2):
            g = math.pi * math.hypot(i, j)
            s_ += 16 / (math.pi**2 * i * j) * math.sin(i * math.pi * (x + .5)) * math.sin(j * math.pi * (y + .5)) * math.exp(g * (zz - H / 2)) * (1 - math.exp(-2 * g * (zz + H / 2))) / (1 - math.exp(-2 * g * H))
    return s_


def relax(faces, n=24, H=1):
    """差分で、6つの面の値を決めた箱を解き、中心の値を返す（級数とは別の道）。faces = 上, 下, 右, 左, 奥, 手前"""
    nz = n * H
    u_ = np.zeros((n + 1, n + 1, nz + 1))
    u_[:, :, -1], u_[:, :, 0], u_[-1, :, :], u_[0, :, :], u_[:, -1, :], u_[:, 0, :] = faces
    X, Y, Z = np.meshgrid(range(n + 1), range(n + 1), range(nz + 1), indexing="ij")
    inn = (X > 0) & (X < n) & (Y > 0) & (Y < n) & (Z > 0) & (Z < nz)
    red, blk = inn & ((X + Y + Z) % 2 == 0), inn & ((X + Y + Z) % 2 == 1)
    om = 2 / (1 + math.sin(math.pi / n))
    for _ in range(300):
        for mk in (red, blk):
            nb = np.zeros_like(u_)
            nb[1:-1, 1:-1, 1:-1] = (u_[2:, 1:-1, 1:-1] + u_[:-2, 1:-1, 1:-1] + u_[1:-1, 2:, 1:-1] + u_[1:-1, :-2, 1:-1] + u_[1:-1, 1:-1, 2:] + u_[1:-1, 1:-1, :-2]) / 6
            u_[mk] += om * (nb[mk] - u_[mk])
    return u_[n // 2, n // 2, nz // 2]


check("標準8(2) 1面だけ V0 なら中心は V0/6（級数と差分の両方）", close(top_only(0, 0, 0), 1 / 6, 1e-9) and close(relax((1, 0, 0, 0, 0, 0)), 1 / 6, 1e-6))
check("標準8(2) 図1の箱の中心は 30 V（差分で直接解く）", close(relax((60, 30, 90, 0, 0, 0)), 30, 1e-6) and (60 + 30 + 90) / 6 == 30)
vals8 = [top_only(0, 0, 0.25), top_only(0, 0, -0.25), top_only(0.25, 0, 0)]
check("標準8(3) ℓ = a/4：0.458、0.051、0.123、和は1", [shown(v, t) for v, t in zip(vals8, ("0.458", "0.051", "0.123"))] == [True] * 3 and close(vals8[0] + vals8[1] + 4 * vals8[2], 1, 1e-9) and shown(0.458 + 0.051 + 4 * 0.123, "1.00"))
check("標準8(3) ほかの ℓ（0.1a、0.4a）でも和は1、上の点は 1/6 ではない", all(close(top_only(0, 0, q) + top_only(0, 0, -q) + 2 * top_only(q, 0, 0) + 2 * top_only(0, q, 0), 1, 1e-6) for q in (0.1, 0.4)) and top_only(0, 0, 0.4) > 0.7)
check("標準8(3) 上の面の近くで V0 に近く、下の面の近くで0に近い", top_only(0, 0, 0.47) > 0.9 and top_only(0, 0, -0.47) < 0.02)
uu = 100 * top_only(0, 0, 0, 2.0)
check("標準8(4) 高さ 2a：上だけ 100 V で 1.9 V、側面1枚で 24 V（差分でも）", shown(uu, "1.9") and shown((100 - 2 * 1.9) / 4, "24") and shown((100 - 2 * uu) / 4, "24") and shown(relax((0, 0, 100, 0, 0, 0), 16, 2), "24"))
check("標準8 誤り1 (60 + 30)/2 = 45 V。側面が 0 V と 90 V で中心は違う（15 V と 75 V）", (60 + 30) / 2 == 45 and close(relax((60, 30, 0, 0, 0, 0)), 15, 1e-6) and close(relax((60, 30, 90, 90, 90, 90)), 75, 1e-6))
check("標準8 誤り2 100/6 ≈ 17 V、誤り3 面積の割合 1/10 と 2/10（10 V と 20 V）", shown(100 / 6, "17") and 1 / (2 * 1 + 4 * 2) == 1 / 10 and 2 / (2 * 1 + 4 * 2) == 2 / 10)
# もう一歩：正四面体。中心からでたらめに歩かせて、最初に着く面の割合（= 中心の値）が 1/4 ずつ
nrm = np.array([[1, 1, 1], [1, -1, -1], [-1, 1, -1], [-1, -1, 1]]) / math.sqrt(3)
pos = np.zeros((40000, 3))
for _ in range(400):
    dist = 1 - pos @ nrm.T
    rmin = dist.min(1)
    act = rmin > 1e-4
    if not act.any():
        break
    st = rg.normal(size=(act.sum(), 3))
    pos[act] += st / np.linalg.norm(st, axis=1)[:, None] * rmin[act][:, None]
frac = np.bincount((1 - pos @ nrm.T).argmin(1), minlength=4) / len(pos)
check("標準8 もう一歩 正四面体の中心は V0/4", np.abs(frac - 0.25).max() < 0.012)

# ── 標準9　まず向きをそろえ、それから引かれる ────────────────────
q9, E9, m9, dl, r9 = sp.symbols("q E m d r", positive=True)
I9 = 2 * m9 * (dl / 2) ** 2
om2 = q9 * dl * E9 / I9
A9 = 2 * q9 * dl * E9 / r9 / (2 * m9)
check("標準9(1) I = md²/2、ω² = 2qE/(md)", eq(I9, m9 * dl**2 / 2) and eq(om2, 2 * q9 * E9 / (m9 * dl)))
check("標準9(2) A = qdE/(mr)、力は qE の 2d/r 倍", eq(A9, q9 * dl * E9 / (m9 * r9)) and eq(2 * q9 * dl * E9 / r9 / (q9 * E9), 2 * dl / r9))
t0 = sp.sqrt(2 * r9 / A9)
check("標準9(3) t0 = r√(2m/(qdE))、ωt0 = 2r/d、回数 r/(πd)", eq(sp.simplify(t0 - r9 * sp.sqrt(2 * m9 / (q9 * dl * E9))), 0) and eq(sp.simplify(sp.sqrt(om2) * t0 - 2 * r9 / dl), 0))
check("標準9(3) r = 100d で約32回", shown(100 / math.pi, "32"))


def two(al0, T, r0=100.0, damp=0.0):
    """固定した Q（原点）と、棒でつないだ ±q の運動を、近似なしで追う。単位：q·Q/(4πε0) = 1、m = 1、d = 1。x が Q からの向き"""
    def rhs(t, y):
        x, yy, a, vx, vy, w9 = y
        u = np.array([math.cos(a), math.sin(a)]) / 2
        c9 = np.array([x, yy])
        rp_, rm_ = c9 + u, c9 - u
        fp = rp_ / np.linalg.norm(rp_) ** 3
        fm = -rm_ / np.linalg.norm(rm_) ** 3
        F = fp + fm
        N9 = u[0] * (fp - fm)[1] - u[1] * (fp - fm)[0]
        return [vx, vy, w9, F[0] / 2, F[1] / 2, N9 / 0.5 - damp * w9]
    return solve_ivp(rhs, (0, T), [r0, 0, al0, 0, 0, 0], rtol=1e-10, atol=1e-12, dense_output=True, max_step=T / 400)


Ef = 1 / 100.0**2
w_th = math.sqrt(2 * Ef)
s9 = two(0.02, 2.2 * 2 * math.pi / w_th)
ts = np.linspace(0, s9.t[-1], 40000)
al9 = s9.sol(ts)[2]
zc_ = ts[1:][(al9[:-1] > 0) != (al9[1:] > 0)]
# 近づくにつれて電場が強くなり、周期は少しずつ短くなるので、最初の半周期で比べる
check("標準9(1) 近似なしの運動でも、傾きの振動の（最初の）周期は 2π/ω", close(2 * (zc_[1] - zc_[0]), 2 * math.pi / w_th, 1e-3))
A_th = Ef / 100
check("標準9(2) 近似なしの運動でも、中心は Q のほうへ加速度 qdE/(mr)", close((100 - s9.sol(ts[-1])[0]) * 2 / ts[-1] ** 2, A_th, 5e-3))
ex9 = (1 / 99.5**2 - 1 / 100.5**2) / (2 / 100**3)
check("標準9 確かめ 力の式のずれは r = 100d で 0.005%", shown(100 * (ex9 - 1), "0.005"))
s_r = two(math.pi, 5 / w_th)
check("標準9(4) ちょうど逆向きなら、同じ大きさの加速度で遠ざかる", close((s_r.sol(5 / w_th)[0] - 100) * 2 / (5 / w_th) ** 2, A_th, 5e-3))
s_u = two(math.pi - 1e-3, 40 / w_th)
be9 = lambda t: abs(math.pi - s_u.sol(t)[2])  # noqa: E731
check("標準9(4) β = β0(e^{ωt}+e^{−ωt})/2 で増える（ωt = 5 まで追って比べる）", close(be9(5 / w_th), 1e-3 * math.cosh(5), 5e-3))
check("標準9(4) β0 = 0.001 で 1 rad になるのは ωt ≈ 7.6、中心の動きは r の 0.0014 倍", shown(math.acosh(1000), "7.6") and shown((7.6 / 200) ** 2, "0.0014") and 0.8 < be9(7.6 / w_th) < 1.1)
check("標準9(4) そのあいだに中心が動いた距離は（近似なしの運動で）r の 0.0015 倍以下", abs(s_u.sol(7.6 / w_th)[0] - 100) / 100 < 0.0015)
s_v = two(math.pi - 1e-2, 40 / w_th)
wz = [abs(q[5, np.argmax(q[2] < 0)]) / w_th for q in (s_u.sol(ts_) for ts_ in [np.linspace(0, 40 / w_th, 20000)])]
check("標準9 もう一歩 摩擦がないと、そろった向き（傾き0）を止まらずに通りすぎる（角速度は約 2ω）", close(wz[0], 2, 2e-2))
check("標準9 もう一歩 摩擦がないと、平均すると遠ざけられる（はじめの傾き 0.001 と 0.01 で、ωt = 40 での距離がはじめより大きい）", s_u.sol(40 / w_th)[0] > 101 and s_v.sol(40 / w_th)[0] > 101)
s_d = two(math.pi - 1e-3, 80 / w_th, damp=0.6 * w_th)
check("標準9 もう一歩 揺れが弱められると、そろった向きに落ち着き、Q のほうへ引かれる", abs(s_d.sol(80 / w_th)[2]) < 0.02 and s_d.sol(80 / w_th)[3] < s_d.sol(60 / w_th)[3] and all(close((s_d.sol((t + 1) / w_th)[3] - s_d.sol(t / w_th)[3]) * w_th, -A_th * (100 / s_d.sol((t + 0.5) / w_th)[0]) ** 3, 0.01) for t in (40, 60, 70)))
cube = solve_ivp(lambda t, y: [y[1], -1 / y[0] ** 3], (0, 1.2), [1.0, 0.0], events=lambda t, y: y[0] - 1e-3, rtol=1e-10, atol=1e-12)
check("標準9 もう一歩 力が r の3乗に反比例して増えると、届くまでの時間は 0.71 倍", shown(cube.t_events[0][0] / math.sqrt(2), "0.71") and shown(1 / math.sqrt(2), "0.71"))
check("標準9 誤り1 全体の力を qE とすると ωt0 = √(8r/d)、約4.5回", close(math.sqrt(2) * math.sqrt(2 * 100 / 0.5), math.sqrt(800)) and shown(math.sqrt(800) / (2 * math.pi), "4.5"))
check("標準9 誤り2 I = md² とすると ω は 1/√2 倍、約23回。粒1つの振り子 qE/(m d/2) = 2qE/(md)", shown(200 / math.sqrt(2) / (2 * math.pi), "23") and eq(q9 * E9 / (m9 * dl / 2), om2))
check("標準9 誤り3 2π ≈ 6.3、200回と数えると約6倍", shown(2 * math.pi, "6.3") and shown(200 / (100 / math.pi), "6"))

print("すべて OK" if ok_all else "NG があります")
raise SystemExit(0 if ok_all else 1)
