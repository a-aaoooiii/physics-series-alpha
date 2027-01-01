#!/usr/bin/env python3
"""問題集 第8巻「線形代数Ⅰ」基本1〜10 の検算。
問題文・解説・確かめ・よくある誤り・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と数値（数値積分、
反復計算、乱数の抜き取り、細かい刻みの調べ上げ）で確かめる。書式は第1巻と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p08/checks/check_p08_kihon.py"""
import cmath
import math
import random
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp

M, R = sp.Matrix, sp.Rational
random.seed(8)
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(E):
    items = list(E) if isinstance(E, sp.MatrixBase) else [E]
    return all(sp.simplify(sp.expand(sp.expand_trig(e))) == 0 for e in items)


def close(a, b, tol=1e-9):
    return abs(float(a) - float(b)) <= tol * max(1.0, abs(float(b)))


def shown(exact, text):
    """解説に書いた丸めた値 text が、丸める前の値を同じけた数で四捨五入したものか"""
    v = Decimal(str(sp.N(sp.sympify(exact), 30)))
    return v.quantize(Decimal(text), rounding=ROUND_HALF_UP) == Decimal(text)


def integ(f, a, b, n=4000):
    """中点の和（解説の「3点の値から」の式とは別の数値積分）"""
    h = (b - a) / n
    return h * sum(f(a + (k + 0.5) * h) for k in range(n))


def rowops(A, ops):
    """掃き出しの操作を順に行い、途中の表を返す。("sw", i, j)、("mul", i, c)、("add", i, c, j)：i 行目に j 行目の c 倍を足す"""
    A = A.copy()
    for op in ops:
        if op[0] == "sw":
            A.row_swap(op[1] - 1, op[2] - 1)
        elif op[0] == "mul":
            A[op[1] - 1, :] = A[op[1] - 1, :] * op[2]
        else:
            A[op[1] - 1, :] = A[op[1] - 1, :] + op[2] * A[op[3] - 1, :]
    return A


x, y, a, b, h, t, s = sp.symbols("x y a b h t s", real=True)

# ── 基本1　となりの平均になる温度 ─────────────────────────
A = M([[2, -1, 0], [-1, 2, -1], [0, -1, 3]])
bv = M([90, 0, 40])
u = [0.0, 0.0, 0.0]
for _ in range(400):  # 「となりの平均」を何度もくり返して、変わらなくなった温度を見る（方程式を解かない道）
    u = [(90 + u[1]) / 2, (u[0] + u[2]) / 2, (u[1] + 30 + 10) / 3]
check("基本1(2) となりの平均をくり返すと (70, 50, 30) に落ち着く", all(close(p, q) for p, q in zip(u, (70, 50, 30))))
check("基本1(1) A (70, 50, 30) = (90, 0, 40)", A * M([70, 50, 30]) == bv)
u1, u2, u3 = sp.symbols("u1 u2 u3")
eqs = [2 * (u1 - (90 + u2) / 2), 2 * (u2 - (u1 + u3) / 2), 3 * (u3 - (u2 + 30 + 10) / 3)]
check("基本1(1) 平均の式に となりの数 をかけて整理すると A x − b", zero(M(eqs) - (A * M([u1, u2, u3]) - bv)))
T0 = A.row_join(bv)
T1 = rowops(T0, [("sw", 1, 2), ("mul", 1, -1)])
T2 = rowops(T1, [("add", 2, -2, 1)])
T3 = rowops(T2, [("sw", 2, 3), ("mul", 2, -1)])
T4 = rowops(T3, [("add", 1, 2, 2), ("add", 3, -3, 2)])
T5 = rowops(T4, [("mul", 3, R(1, 7))])
T6 = rowops(T5, [("add", 1, 5, 3), ("add", 2, 3, 3)])
check("基本1(2) 掃き出しの途中の表（6枚）", T1 == M([[1, -2, 1, 0], [2, -1, 0, 90], [0, -1, 3, 40]]) and T2 == M([[1, -2, 1, 0], [0, 3, -2, 90], [0, -1, 3, 40]]) and T3 == M([[1, -2, 1, 0], [0, 1, -3, -40], [0, 3, -2, 90]]) and T4 == M([[1, 0, -5, -80], [0, 1, -3, -40], [0, 0, 7, 210]]) and T5 == M([[1, 0, -5, -80], [0, 1, -3, -40], [0, 0, 1, 30]]) and T6 == M([[1, 0, 0, 70], [0, 1, 0, 50], [0, 0, 1, 30]]))
check("基本1(3) A x = 0 の解は 0 だけ（階数3）", A.rank() == 3 and A.nullspace() == [])
good = True
for _ in range(200):  # 端の温度をでたらめに選んでも解は1つで、3点の温度は端の最高と最低のあいだ
    e = [R(random.randint(-50, 150)) for _ in range(3)]
    sol = A.solve(M([e[0], 0, e[1] + e[2]]))
    good &= min(e) <= min(sol) and max(sol) <= max(e)
check("基本1(3) 端の温度を 200 通り変えても解は1つで、端の最高をこえず最低を下回らない", good)
nb = {1: {"端", 2}, 2: {1, 3}, 3: {2, "端"}}
check("基本1(3) どの点からも、多くて2回たどれば端に着く", all("端" in nb[p] or any("端" in nb[q] for q in nb[p] if q != "端") for p in nb))
ring = M([[2, -1, -1], [-1, 2, -1], [-1, -1, 2]])
check("基本1(4) 輪：解は (s, s, s) だけで階数2、1点を決めれば解は1つ", ring.nullspace() == [M([1, 1, 1])] and ring.rank() == 2 and ring.col_join(M([[1, 0, 0]])).rank() == 3)
check("基本1 誤り2 輪の3つの式を足すと 0 = 0", ring.row(0) + ring.row(1) + ring.row(2) == M([[0, 0, 0]]))
T = sp.symbols("T")
check("基本1 確かめ（極限）端がすべて T なら右辺 (T, 0, 2T) で解は (T, T, T)", zero(A * M([T, T, T]) - M([T, 0, 2 * T])))
check("基本1 確かめ（数値）(90+50)/2 = 70、(70+30)/2 = 50、(50+30+10)/3 = 30", (90 + 50) / 2 == 70 and (70 + 30) / 2 == 50 and (50 + 30 + 10) / 3 == 30)
bad = M([[2, -1, 0], [-1, 2, -1], [0, -1, 2]]).solve(bv)
check("基本1 誤り1 点3の係数を2にすると (77.5, 65, 52.5)、となりの平均は 35", bad == M([R(155, 2), 65, R(105, 2)]) and (65 + 30 + 10) / 3 == 35)
check("基本1 もう一歩 90、70、50、30 は 20 ずつ下がる", [90 - 70, 70 - 50, 50 - 30] == [20, 20, 20])

# ── 基本2　直角に立てた2枚の鏡 ───────────────────────────
al, be, ga = sp.symbols("alpha beta gamma", real=True)
S = lambda q: M([[sp.cos(2 * q), sp.sin(2 * q)], [sp.sin(2 * q), -sp.cos(2 * q)]])
Rot = lambda q: M([[sp.cos(q), -sp.sin(q)], [sp.sin(q), sp.cos(q)]])
par, per = M([sp.cos(al), sp.sin(al)]), M([-sp.sin(al), sp.cos(al)])
check("基本2(1) S(α) は、鏡に平行なベクトルを変えず、垂直なベクトルの符号を変える", zero(S(al) * par - par) and zero(S(al) * per + per))
check("基本2(1) e_y の行き先 (cos(2α−90°), sin(2α−90°)) = (sin 2α, −cos 2α)", zero(sp.cos(2 * al - sp.pi / 2) - sp.sin(2 * al)) and zero(sp.sin(2 * al - sp.pi / 2) + sp.cos(2 * al)))
check("基本2(2) S(β)S(α) = R(2(β−α))", zero(S(be) * S(al) - Rot(2 * be - 2 * al)))
fold = lambda z, q: cmath.exp(2j * q) * z.conjugate()  # 複素数での折り返し（別の道）
good = True
for _ in range(50):
    p, q, z = random.uniform(0, 3), random.uniform(0, 3), complex(random.uniform(-1, 1), random.uniform(-1, 1))
    good &= abs(fold(fold(z, p), q) - cmath.exp(2j * (q - p)) * z) < 1e-12
check("基本2(2) 複素数の折り返し z → e^{2iα} z̄ を2回して、2(β−α) の回転と一致（乱数50組）", good)


def ray(P, d):
    """直角の鏡（x 軸の x > 0 と y 軸の y > 0）で、光を実際に追う。(当たる点の並び, 最後の向き)"""
    hits = []
    P, d = list(map(sp.Rational, P)), list(d)
    for _ in range(5):
        c = []
        if d[1] < 0 and P[1] > 0:
            tt = -P[1] / R(d[1])
            if P[0] + tt * d[0] > 0:
                c.append((tt, "x"))
        if d[0] < 0 and P[0] > 0:
            tt = -P[0] / R(d[0])
            if P[1] + tt * d[1] > 0:
                c.append((tt, "y"))
        if not c:
            break
        tt, w = min(c)
        P = [P[0] + tt * d[0], P[1] + tt * d[1]]
        hits.append(tuple(P))
        d = [d[0], -d[1]] if w == "x" else [-d[0], d[1]]
    return hits, tuple(d)


check("基本2(3) 先に x 軸の鏡：(3, 0) → (0, 1.5)、最後の向き (2, 1)", ray((3 + 4, 2), (-2, -1)) == ([(3, 0), (0, R(3, 2))], (2, 1)))
check("基本2(3) 先に y 軸の鏡：(0, 1) → (2, 0)、最後の向き (2, 1)", ray((4, 3), (-2, -1)) == ([(0, 1), (2, 0)], (2, 1)))
good = True
for _ in range(200):
    d = (-random.randint(1, 9), -random.randint(1, 9))
    hits, out = ray((random.randint(1, 30), random.randint(1, 30)), d)
    if len(hits) == 2:
        good &= out == (-d[0], -d[1])
check("基本2(3) 向きと場所を 200 通り変えても、2枚に当たった光は逆向きに返る", good)
check("基本2(3) R(180°) = R(−180°) = −I", zero(Rot(sp.pi) + sp.eye(2)) and zero(Rot(-sp.pi) + sp.eye(2)))
check("基本2(4) 60° の鏡：x 軸が先なら R(120°)、逆なら R(−120°)、2つは違う", zero(S(sp.pi / 3) * S(0) - Rot(2 * sp.pi / 3)) and zero(S(0) * S(sp.pi / 3) - Rot(-2 * sp.pi / 3)) and not zero(Rot(2 * sp.pi / 3) - Rot(-2 * sp.pi / 3)))
same = [k for k in range(1, 1800) if abs(cmath.exp(2j * math.radians(k / 10)) - cmath.exp(-2j * math.radians(k / 10))) < 1e-9]
check("基本2(4) 0°〜180° を 0.1° きざみで調べて、R(2γ) = R(−2γ) は γ = 90° だけ", same == [900])
check("基本2 確かめ S(0) は (x, −y)、同じ直線で2回なら I", S(0) * M([x, y]) == M([x, -y]) and zero(S(al) * S(al) - sp.eye(2)))
check("基本2 確かめ S(45°) は (y, x)。x 軸 → y = x で (1,0) → (0,1)、(0,1) → (−1,0)", zero(S(sp.pi / 4) * M([x, y]) - M([y, x])) and zero(S(sp.pi / 4) * S(0) - M([[0, -1], [1, 0]])))
check("基本2 誤り1 (−sin 2α, cos 2α) は R(2α) の2列目で、α = 0 では (0, 1) のまま", zero(Rot(2 * al).col(1) - M([-sp.sin(2 * al), sp.cos(2 * al)])) and Rot(0).col(1) == M([0, 1]))
check("基本2 誤り2 S(α)S(β) = R(−2(β−α))。直角では同じ行列。(1,0) は x 軸 → 60° の直線で 120° の向き", zero(S(al) * S(be) - Rot(2 * al - 2 * be)) and zero(S(0) * S(sp.pi / 2) - S(sp.pi / 2) * S(0)) and S(0) * M([1, 0]) == M([1, 0]) and zero(S(sp.pi / 3) * M([1, 0]) - M([sp.cos(2 * sp.pi / 3), sp.sin(2 * sp.pi / 3)])))
check("基本2 もう一歩 3枚の直角の鏡の積は −I（3次元）", sp.diag(-1, 1, 1) * sp.diag(1, -1, 1) * sp.diag(1, 1, -1) == -sp.eye(3))
check("基本2 図1 角 25° の鏡で、進む向き −50° は 100° へ", abs(fold(cmath.exp(1j * math.radians(-50)), math.radians(25)) - cmath.exp(1j * math.radians(100))) < 1e-12)

# ── 基本3　2つの記録から、3つ目の運動を作る ───────────────────
c1, c2 = sp.symbols("c1 c2", real=True)
p, q = M([4, 0]), M([0, 2])
line = lambda v: v[0] + 2 * v[1]
pts = [ca * p + cb * q for ca, cb in ((R(1, 2), R(1, 2)), (-R(1, 2), R(3, 2)), (1, 1))]
check("基本3(1) 3つの点 (2, 1)、(−2, 3)、(4, 2)。x + 2y は 4、4、8", pts == [M([2, 1]), M([-2, 3]), M([4, 2])] and [line(v) for v in pts] == [4, 4, 8])
check("基本3(1) x + 2y = 4(c1 + c2)、p − q = (4, −2) は x + 2y = 0", zero(line(c1 * p + c2 * q) - 4 * (c1 + c2)) and p - q == M([4, -2]) and line(p - q) == 0)
w0, w, f0 = sp.symbols("omega0 omega f0", positive=True)
aa, bb, cc, dd = sp.symbols("aa bb cc dd", real=True)
part = f0 / (w0**2 - w**2) * sp.cos(w * t)
U1 = part + aa * sp.cos(w0 * t) + bb * sp.sin(w0 * t)
U2 = part + cc * sp.cos(w0 * t) + dd * sp.sin(w0 * t)
L = lambda v: sp.diff(v, t, 2) + w0**2 * v
check("基本3(2) 一般の2つの解で、左辺は (c1 + c2) f0 cos ωt。差は0", zero(L(c1 * U1 + c2 * U2) - (c1 + c2) * f0 * sp.cos(w * t)) and zero(L(U1 - U2)) and zero(L(U1) - f0 * sp.cos(w * t)))
sol = sp.solve([c1 + c2 - 1, 3 * c1 - c2], [c1, c2])
check("基本3(3) c1 = 1/4、c2 = 3/4、はじめの速度 −1 cm/s", sol == {c1: R(1, 4), c2: R(3, 4)} and 2 * sol[c1] - 2 * sol[c2] == -1)
v1 = sp.cos(t) + 2 * sp.cos(2 * t) + sp.sin(2 * t)
v2 = sp.cos(t) - 2 * sp.cos(2 * t) - sp.sin(2 * t)
v3 = sp.cos(t) - sp.cos(2 * t) - sp.sin(2 * t) / 2
ode = lambda v: sp.simplify(sp.diff(v, t, 2) + 4 * v - 3 * sp.cos(t)) == 0
ini = lambda v: (v.subs(t, 0), sp.diff(v, t).subs(t, 0))
check("基本3 確かめ 例の u1、u2、u は u'' + 4u = 3 cos t を満たし、はじめの値は (3, 2)、(−1, −2)、(0, −1)", ode(v1) and ode(v2) and ode(v3) and ini(v1) == (3, 2) and ini(v2) == (-1, -2) and ini(v3) == (0, -1))
check("基本3 確かめ u1/4 + 3u2/4 = u", zero(v1 / 4 + 3 * v2 / 4 - v3))
xx, vv, tt, dt = 0.0, -1.0, 0.0, 1e-4  # 別の道：運動を細かい刻みで追う
for _ in range(30000):
    acc = lambda X, TT: 3 * math.cos(TT) - 4 * X
    vm = vv + dt / 2 * acc(xx, tt)
    xx += dt * vm
    tt += dt
    vv = vm + dt / 2 * acc(xx, tt)
check("基本3 確かめ（数値）位置0・速度 −1 から運動を追った t = 3 s の値が、作った u と一致", abs(xx - float(v3.subs(t, 3.0))) < 1e-6)
check("基本3 図2 u は u1 と u2 を 3 : 1 に分ける（u1 − u = 3(u − u2)）", zero((v1 - v3) - 3 * (v3 - v2)))
check("基本3 誤り1 u1 + u2 の右辺は 2倍", zero(L(U1 + U2) - 2 * f0 * sp.cos(w * t)))
check("基本3 誤り2 c = (1, 3) は位置0、係数の和4、速度 −4 cm/s", 3 * 1 - 3 == 0 and 1 + 3 == 4 and 2 * 1 - 2 * 3 == -4)
check("基本3 もう一歩 3つの条件（和1、位置0、速度0）には解がない", sp.linsolve([c1 + c2 - 1, 3 * c1 - c2, 2 * c1 - 2 * c2], c1, c2) == sp.EmptySet)

# ── 基本4　成分が、測った値になる基底 ────────────────────────
H = sp.symbols("H", positive=True)
P1, P2, P3 = x * (x - H) / (2 * H**2), 1 - x**2 / H**2, x * (x + H) / (2 * H**2)
V = M([[pp.subs(x, k) for pp in (P1, P2, P3)] for k in (-H, 0, H)])
check("基本4(1)(2) 3点での値の表が単位行列", zero(V - sp.eye(3)))
aq, bq, cq = sp.symbols("aq bq cq", real=True)
Q = aq + bq * x + cq * x**2
check("基本4(2) どんな2次以下の多項式も、3点の値を成分にして書ける", zero(Q - (Q.subs(x, -H) * P1 + Q.subs(x, 0) * P2 + Q.subs(x, H) * P3)))
coef = M([[sp.Poly(sp.expand(pp * 2 * H**2), x).coeff_monomial(x**k) for pp in (P1, P2, P3)] for k in range(3)])
check("基本4(2) 1、x、x² の係数を並べた行列の行列式が0でない（1次独立）", sp.simplify(coef.det()) != 0)
Ia = [sp.simplify(sp.integrate(pp, (x, -H, H))) for pp in (P1, P2, P3)]
check("基本4(3) ∫p1 = h/3、∫p2 = 4h/3、∫p3 = h/3", Ia == [H / 3, 4 * H / 3, H / 3])
three = lambda qm, q0, qp, hh: hh / 3 * (qm + 4 * q0 + qp)
check("基本4(3) 一般の q で ∫ = (h/3)[q(−h) + 4q(0) + q(h)]", zero(sp.integrate(Q, (x, -H, H)) - three(Q.subs(x, -H), Q.subs(x, 0), Q.subs(x, H), H)))
qc = np.polyfit([-4, 0, 4], [6, 15, 18], 2)
check("基本4(4)ア 84 × 4/3 = 112 m（3点を通る2次式の数値積分でも 112）", 6 + 60 + 18 == 84 and three(6, 15, 18, R(4)) == 112 and close(integ(lambda k: np.polyval(qc, k), -4, 4), 112, 1e-6))
check("基本4(4)ア 図の2次式 15 + 1.5(t−4) − 0.1875(t−4)² が3点を通る", [15 + 1.5 * (k - 4) - 0.1875 * (k - 4) ** 2 for k in (0, 4, 8)] == [6, 15, 18] and np.allclose(qc, [-0.1875, 1.5, 15]))
check("基本4(4)ア 折れ線は 42 + 66 = 108 m、差 4 m、速くなり方は 9 と 3 m/s", (6 + 15) / 2 * 4 == 42 and (15 + 18) / 2 * 4 == 66 and 112 - 108 == 4 and (15 - 6, 18 - 15) == (9, 3))
est = three(R(1), R(2, 3), R(1, 2), R(1, 2))
check("基本4(4)イ 25/36 ≈ 0.694、ln 2 ≈ 0.693", est == R(25, 36) and shown(est, "0.694") and shown(sp.log(2), "0.693") and close(integ(lambda k: 1 / k, 1, 2), math.log(2), 1e-7))
check("基本4(4)イ ずれは約 0.001、約 0.2%", shown(est - sp.log(2), "0.001") and shown((est - sp.log(2)) / sp.log(2) * 100, "0.2"))
check("基本4 確かめ q = 1 で 2h、q = x² で 2h³/3", three(1, 1, 1, H) == 2 * H and zero(three(H**2, 0, H**2, H) - 2 * H**3 / 3))
check("基本4 誤り1 h = 8.0 では 224 m、18 × 8 = 144 m", three(6, 15, 18, R(8)) == 224 and 18 * 8 == 144)
check("基本4 誤り2 ふつうの平均 13 × 8 = 104 m。x² では 4h³/3（正しい値の2倍）", R(6 + 15 + 18, 3) == 13 and 13 * 8 == 104 and zero((2 * H**2) / 3 * 2 * H - 4 * H**3 / 3))
check("基本4 もう一歩 x³ では両辺とも0", sp.integrate(x**3, (x, -H, H)) == 0 and three(-H**3, 0, H**3, H) == 0)

# ── 基本5　3つの点と、行列式 ───────────────────────────
xs = sp.symbols("x1 x2 x3", real=True)
ys = sp.symbols("y1 y2 y3", real=True)
D = lambda *P: M([[1, *k] for k in P]).det()
gen = D(*zip(xs, ys))
check("基本5(1) D = (x2−x1)(y3−y1) − (y2−y1)(x3−x1)", zero(gen - ((xs[1] - xs[0]) * (ys[2] - ys[0]) - (ys[1] - ys[0]) * (xs[2] - xs[0]))))


def heron(P):
    l = [math.dist(P[i], P[(i + 1) % 3]) for i in range(3)]
    s_ = sum(l) / 2
    return math.sqrt(max(0, s_ * (s_ - l[0]) * (s_ - l[1]) * (s_ - l[2])))


good = all(abs(abs(float(D(*P))) / 2 - heron(P)) < 1e-6 for P in [[(random.randint(-9, 9), random.randint(-9, 9)) for _ in range(3)] for _ in range(100)])
check("基本5(1) |D|/2 が、3辺の長さから求めた面積と一致（乱数100組）", good)
tri = [(1, 1), (4, 2), (2, 5)]
check("基本5(1) 図1の3点：D = 11、面積 5.5", D(*tri) == 11 and close(heron(tri), 5.5))
check("基本5(2) (1,1)、(4,2)、(x,y) で D = −x + 3y − 2", zero(D((1, 1), (4, 2), (x, y)) - (-x + 3 * y - 2)))
check("基本5(2) 直線 x − 3y + 2 = 0 は2点を通り、(k, 5) では k = 13", all(m_ - 3 * n_ + 2 == 0 for m_, n_ in ((1, 1), (4, 2), (13, 5))) and D((1, 1), (4, 2), (13, 5)) == 0)
check("基本5(3) 3点を (a, b) ずらしても D は同じ", zero(D(*[(p_ + a, q_ + b) for p_, q_ in zip(xs, ys)]) - gen))
base = M([[1, p_, q_] for p_, q_ in zip(xs, ys)])
sh = base.copy()
sh[:, 1] = sh[:, 1] + a * sh[:, 0]
sh[:, 2] = sh[:, 2] + b * sh[:, 0]
check("基本5(3) ずらすことは、2・3列目に1列目の a 倍・b 倍を足すこと", zero(sh - M([[1, p_ + a, q_ + b] for p_, q_ in zip(xs, ys)])))
check("基本5 確かめ（極限）P1 が原点なら x2 y3 − y2 x3", zero(gen.subs({xs[0]: 0, ys[0]: 0}) - (xs[1] * ys[2] - ys[1] * xs[2])))
check("基本5 確かめ（数値）長方形 12 − (1.5 + 3 + 2) = 5.5", 3 * 4 - (3 * 1 / 2 + 2 * 3 / 2 + 1 * 4 / 2) == 5.5)
check("基本5 誤り1 (0,0)、(1,0)、(0,1) で D = 1、面積 1/2", D((0, 0), (1, 0), (0, 1)) == 1 and close(heron([(0, 0), (1, 0), (0, 1)]), 0.5))
one, two, thr = (M([[1, *k]]) for k in tri)
check("基本5 誤り2 2行目を（1行目 − 2行目）に置くと −11、3行目でも同じことをすると 11", M.vstack(one, one - two, thr).det() == -11 and M.vstack(one, one - two, one - thr).det() == 11)
sho = [tri[i][0] * tri[(i + 1) % 3][1] - tri[i][1] * tri[(i + 1) % 3][0] for i in range(3)]
check("基本5 もう一歩 1周の和 (−2 + 16 − 3)/2 = 5.5", sho == [-2, 16, -3] and sum(sho) / 2 == 5.5)
quad = [(0, 0), (4, 0), (5, 3), (1, 2)]
check("基本5 もう一歩 四角形でも、2つの三角形の面積の和と一致", close(sum(quad[i][0] * quad[(i + 1) % 4][1] - quad[i][1] * quad[(i + 1) % 4][0] for i in range(4)) / 2, heron([quad[0], quad[1], quad[2]]) + heron([quad[0], quad[2], quad[3]])))

# ── 基本6　混ざった2つの光を、もとに戻す ─────────────────────
ep = sp.symbols("epsilon", real=True)
Am = lambda e_: M([[1, e_], [e_, 1]])
inv = lambda e_: M([[1, -e_], [-e_, 1]]) / (1 - e_**2)
check("基本6(1) A · A⁻¹ = I、det A = 1 − ε²", zero(Am(ep) * inv(ep) - sp.eye(2)) and zero(Am(ep).det() - (1 - ep**2)))
check("基本6(1) ε = 1/2：(6, 4) の読みは (8, 7)", Am(R(1, 2)) * M([6, 4]) == M([8, 7]))
e9 = R(9, 10)
check("基本6(2) ε = 0.9：(6, 4) の読みは (9.6, 9.4)、1 − ε² = 0.19、分子は 1.14 と 0.76", Am(e9) * M([6, 4]) == M([R(96, 10), R(94, 10)]) and 1 - e9**2 == R(19, 100) and R(96, 10) - e9 * R(94, 10) == R(114, 100) and R(94, 10) - e9 * R(96, 10) == R(76, 100))
mis = Am(e9).LUsolve(M([R(96, 10), R(95, 10)]))
d9 = mis - M([6, 4])
check("基本6(2) 読みちがいのずれ −0.47、0.53、答え (5.53, 4.53)", shown(d9[0], "-0.47") and shown(d9[1], "0.53") and shown(mis[0], "5.53") and shown(mis[1], "4.53"))
check("基本6(2) 0.1 の 4.7 倍と 5.3 倍（約5倍）", shown(-d9[0] / R(1, 10), "4.7") and shown(d9[1] / R(1, 10), "5.3"))
d5 = Am(R(1, 2)).LUsolve(M([8, R(71, 10)])) - M([6, 4])
check("基本6(2) ε = 1/2 のずれ (−0.07, 0.13)、0.7 倍と 1.3 倍", shown(d5[0], "-0.07") and shown(d5[1], "0.13") and shown(-d5[0] * 10, "0.7") and shown(d5[1] * 10, "1.3"))
ang = math.degrees(math.atan2(1, 0.9) - math.atan2(0.9, 1))
check("基本6(3)ア 2つの列のなす角は約 6°、1/0.19 ≈ 5.3", round(ang) == 6 and shown(1 / R(19, 100), "5.3"))
check("基本6(3)イ p + q = (1+ε)(a+b)、p − q = (1−ε)(a−b)", zero((a + ep * b) + (ep * a + b) - (1 + ep) * (a + b)) and zero((a + ep * b) - (ep * a + b) - (1 - ep) * (a - b)))
check("基本6(3)イ a − b は 2 → 1、p − q は 0.2 → 0.1、a + b = 19.1/1.9 ≈ 10.05", mis[0] - mis[1] == 1 and R(96, 10) - R(94, 10) == R(2, 10) and mis[0] + mis[1] == R(191, 19) and shown(mis[0] + mis[1], "10.05"))
check("基本6(4) ε = 1：階数1、(s, −s) を足しても読みは同じ", Am(1).rank() == 1 and zero(Am(1) * M([a + s, b - s]) - Am(1) * M([a, b])) and zero(Am(1) * M([a, b]) - M([a + b, a + b])))
check("基本6 確かめ ε = 0 で A⁻¹ = I。(5.53, 4.53) の読みは 9.6 と 9.5", inv(0) == sp.eye(2) and shown(R("5.53") + e9 * R("4.53"), "9.6") and shown(e9 * R("5.53") + R("4.53"), "9.5"))
check("基本6 誤り1 割り忘れると (4.5, 3)、読みは p = 6", M([[1, -R(1, 2)], [-R(1, 2), 1]]) * M([8, 7]) == M([R(9, 2), 3]) and Am(R(1, 2)) [0, 0] * R(9, 2) + R(1, 2) * 3 == 6)
check("基本6 誤り2 読みちがいは約1%、a のずれ約8%、b のずれ約13%", shown(R(1, 10) / R(94, 10) * 100, "1") and shown(-d9[0] / 6 * 100, "8") and shown(d9[1] / 4 * 100, "13"))

# ── 基本7　平均は、内積で取り出した成分 ──────────────────────
xv = np.array([7, 9, 10, 14.0])
ev = np.ones(4) / 2
nv = np.ones(4)
rv = xv - (ev @ xv) * ev
check("基本7(1) |e| = 1、成分 20、その向きの部分 (10, 10, 10, 10)、平均 10", ev @ ev == 1 and ev @ xv == 20 and list(20 * ev) == [10] * 4 and xv.mean() == 10)
check("基本7(2) 残り (−3, −1, 0, 4)、直交、426 = 400 + 26", list(rv) == [-3, -1, 0, 4] and rv @ ev == 0 and xv @ xv == 426 and (20 * ev) @ (20 * ev) == 400 and rv @ rv == 26)
qs = sp.symbols("q1:5", real=True)
mm = sum(qs) / 4
check("基本7(3) Σ(x_i − a)² = 4(m − a)² + Σ(x_i − m)²、n·(x − m n) = 0", zero(sum((k - a) ** 2 for k in qs) - 4 * (mm - a) ** 2 - sum((k - mm) ** 2 for k in qs)) and zero(sum(k - mm for k in qs)))
grid = [k / 100 for k in range(0, 2001)]
check("基本7(3) a を 0.01 きざみで調べると、いちばん小さいのは a = 10 で 26", min(grid, key=lambda k: sum((xv - k) ** 2)) == 10 and sum((xv - 10) ** 2) == 26)
check("基本7(3) (2, 6) にいちばん近い y = x の点は (4, 4)", min(grid, key=lambda k: (2 - k) ** 2 + (6 - k) ** 2) == 4 and (2 - 4) + (6 - 4) == 0)
B7 = M([[1, 0, 0, -1], [0, 1, 0, -1], [0, 0, 1, -1]]).T
proj = sp.eye(4) - sp.ones(4, 4) / 4
check("基本7(4) ずれの組の全体の次元は3で、和が0の組の全体と同じ", proj.rank() == 3 and B7.rank() == 3 and zero(sp.ones(1, 4) * B7) and proj * B7 == B7 and len(sp.ones(1, 4).nullspace()) == 3)
check("基本7 確かめ すべて s なら残り0。a = 9 で 30 = 4 + 26", zero(proj * M([s] * 4)) and list((xv - 9) ** 2) == [4, 0, 1, 25] and sum((xv - 9) ** 2) == 30 and 4 * (10 - 9) ** 2 + 26 == 30)
wr = xv - 40 * nv
check("基本7 誤り1 (−33, −31, −30, −26)、n との内積 −120。40/4 = 10", list(wr) == [-33, -31, -30, -26] and wr @ nv == -120 and (nv @ xv) / (nv @ nv) == 10 and list(10 * nv) == list(20 * ev))
check("基本7 誤り2 a = 9.5 では 27", sum((xv - 9.5) ** 2) == 27 and 4 * 0.5**2 + 26 == 27)

# ── 基本8　斜めに引きのばす ─────────────────────────────
r5 = sp.sqrt(5)
f1, f2 = M([2, 1]) / r5, M([-1, 2]) / r5
A8 = M([[R(5, 2), 1], [1, 1]])
check("基本8(1) f1、f2 は大きさ1で直交、f2 は f1 を 90° 回したもの", f1.dot(f1) == 1 and f2.dot(f2) == 1 and f1.dot(f2) == 0 and zero(Rot(sp.pi / 2) * f1 - f2))
check("基本8(2) A f1 = 3 f1、A f2 = f2/2 となる行列は A = (5/2 1; 1 1) だけ", zero(M.hstack(3 * f1, f2 / 2) * M.hstack(f1, f2).inv() - A8))
Pm, Ap = M.hstack(f1, f2), sp.diag(3, R(1, 2))
check("基本8(2) P A′ Pᵀ と、途中の積 (6 3; −1/2 1)、(25/2 5; 5 5)/5", zero(Pm * Ap * Pm.T - A8) and Ap * M([[2, 1], [-1, 2]]) == M([[6, 3], [-R(1, 2), 1]]) and M([[2, -1], [1, 2]]) * M([[6, 3], [-R(1, 2), 1]]) == M([[R(25, 2), 5], [5, 5]]))
check("基本8(3) A(2,1) = (6,3)、A(−1,2) = (−1/2, 1)、det A = 3/2", A8 * M([2, 1]) == M([6, 3]) and A8 * M([-1, 2]) == M([-R(1, 2), 1]) and A8.det() == R(3, 2))
An = np.array([[2.5, 1], [1, 1]])
ph = np.linspace(0, 2 * np.pi, 200001)
im = An @ np.vstack([np.cos(ph), np.sin(ph)])
rad = np.hypot(*im)
k = rad.argmax()
area = 0.5 * abs(np.sum(im[0][:-1] * im[1][1:] - im[1][:-1] * im[0][1:]))
check("基本8(3) 円の行き先を点で追う：中心からの距離は最大3（(2,1) の向き）、最小 1/2、面積 3π/2", close(rad.max(), 3, 1e-8) and close(rad.min(), 0.5, 1e-8) and abs(abs(im[1][k] / im[0][k]) - 0.5) < 1e-4 and close(area, 1.5 * math.pi, 1e-7))
g1, g2, th = sp.symbols("g1 g2 theta", real=True)
gen8 = Rot(th) * sp.diag(g1, g2) * Rot(th).T
check("基本8(4) 向き θ と倍率 g1、g2 を変えても Aᵀ = A", zero(gen8 - gen8.T))
skew = M([[1, 1], [0, 1]])
check("基本8(4) 垂直でない2つの向きなら、転置して同じとは限らない（(1,0)、(1,1) の向きに 3 倍と 1/2 倍）", skew * Ap * skew.inv() != (skew * Ap * skew.inv()).T)
check("基本8 確かめ 倍率が1なら A = I", zero(Pm * Pm.T - sp.eye(2)))
check("基本8(3) 図形の形から π·3·(1/2)、行列式から π·(3/2) で、どちらも 3π/2", sp.pi * 3 * R(1, 2) == sp.pi * A8.det() == 3 * sp.pi / 2)
check("基本8 確かめ（数値）(1, 0) の新しい成分 (2, −1)/√5 → (6, −1/2)/√5、A(1, 0) = (5/2, 1)、大きさの2乗はどちらも 29/4", zero(Pm.T * M([1, 0]) - M([2, -1]) / r5) and zero(Ap * Pm.T * M([1, 0]) - M([6, -R(1, 2)]) / r5) and A8 * M([1, 0]) == M([R(5, 2), 1]) and (36 + R(1, 4)) / 5 == R(29, 4) and R(25, 4) + 1 == R(29, 4))
w1 = sp.simplify(Pm.T * Ap * Pm)
check("基本8 誤り1 Pᵀ A′ P = (5/2 −1; −1 1)、対称で行列式 3/2、(2,1) → (4, −1)", w1 == M([[R(5, 2), -1], [-1, 1]]) and w1.det() == R(3, 2) and w1 * M([2, 1]) == M([4, -1]))
Pb = M([[2, -1], [1, 2]])
check("基本8 誤り2 そろえない P では PᵀP = 5I、答えは5倍、(2,1) → (30, 15)", Pb.T * Pb == 5 * sp.eye(2) and Pb * Ap * Pb.T == 5 * A8 and Pb * Ap * Pb.T * M([2, 1]) == M([30, 15]))
good = True
for _ in range(100):  # もう一歩：対称な2行2列の行列には、いつも垂直な2つの向きがある
    S_ = np.array([[random.uniform(-3, 3), 0], [0, random.uniform(-3, 3)]])
    S_[0, 1] = S_[1, 0] = random.uniform(-3, 3)
    q_ = 0.5 * math.atan2(2 * S_[0, 1], S_[0, 0] - S_[1, 1])
    F = np.array([[math.cos(q_), -math.sin(q_)], [math.sin(q_), math.cos(q_)]])
    good &= abs((F.T @ S_ @ F)[0, 1]) < 1e-12
check("基本8 もう一歩 対称な行列は、どれも垂直な2つの向きの伸び縮み（乱数100組）", good)

# ── 基本9　楕円は、2つの円の足し算 ────────────────────────
z9 = np.array([2, 1j])
epl, emi = np.array([1, 1j]) / math.sqrt(2), np.array([1, -1j]) / math.sqrt(2)
mv = lambda z, wt: (z * cmath.exp(-1j * wt)).real
cp, cm = np.vdot(epl, z9), np.vdot(emi, z9)  # vdot は左の成分の共役をとる
wts = [0.1 * k_ for k_ in range(70)]
check("基本9(1) (2, i) の動きは (2cos ωt, sin ωt)、x²/4 + y² = 1", all(np.allclose(mv(z9, q_), [2 * math.cos(q_), math.sin(q_)]) and close((mv(z9, q_)[0] / 2) ** 2 + mv(z9, q_)[1] ** 2, 1) for q_ in wts))
turn = lambda z: [float(np.cross(np.append(mv(z, q_), 0), np.append(mv(z, q_ + 1e-3), 0))[2]) for q_ in wts]
check("基本9(1)(2) 回る向き：z と c₊e₊ は反時計回り、c₋e₋ は時計回り", min(turn(z9)) > 0 and min(turn(cp * epl)) > 0 and max(turn(cm * emi)) < 0)
check("基本9 e₊、e₋ は正規直交", close(np.vdot(epl, epl).real, 1) and close(np.vdot(emi, emi).real, 1) and abs(np.vdot(epl, emi)) < 1e-12)
check("基本9(2) c₊ = 3/√2、c₋ = 1/√2、c₊e₊ = (3/2)(1, i)、c₋e₋ = (1/2)(1, −i)", abs(cp - 3 / math.sqrt(2)) < 1e-12 and abs(cm - 1 / math.sqrt(2)) < 1e-12 and np.allclose(cp * epl, [1.5, 1.5j]) and np.allclose(cm * emi, [0.5, -0.5j]) and np.allclose(cp * epl + cm * emi, z9))
check("基本9(2) 2つの円の半径は 1.5 cm と 0.5 cm", all(close(np.hypot(*mv(cp * epl, q_)), 1.5) and close(np.hypot(*mv(cm * emi, q_)), 0.5) for q_ in wts))
hp = math.pi / 2
check("基本9(3) t = 0 は (3/2, 0) + (1/2, 0)、1/4 周期後は (0, 3/2) + (0, −1/2)", np.allclose(mv(cp * epl, 0), [1.5, 0]) and np.allclose(mv(cm * emi, 0), [0.5, 0]) and np.allclose(mv(cp * epl, hp), [0, 1.5]) and np.allclose(mv(cm * emi, hp), [0, -0.5]))
dist = [np.hypot(*mv(z9, 2 * math.pi * k_ / 3600)) for k_ in range(3600)]
check("基本9(3) 中心からの距離は、最大2、最小1", close(max(dist), 2) and close(min(dist), 1))
check("基本9(3) |z|² = 5 = 9/2 + 1/2", close(np.vdot(z9, z9).real, 5) and close(abs(cp) ** 2, 4.5) and close(abs(cm) ** 2, 0.5))
alp = 0.7
check("基本9(4) e^{iα}z は (2cos(ωt − α), sin(ωt − α))、2つの成分の絶対値は同じ", all(np.allclose(mv(cmath.exp(1j * alp) * z9, q_), mv(z9, q_ - alp)) for q_ in wts) and close(abs(np.vdot(epl, cmath.exp(1j * alp) * z9)), abs(cp)))
for_B = lambda B: (abs(np.vdot(epl, np.array([2, 1j * B]))) / math.sqrt(2), abs(np.vdot(emi, np.array([2, 1j * B]))) / math.sqrt(2))
check("基本9 確かめ（極限）(2, iB) の半径は (2 ± B)/2。B = 2 で (2, 0)、B = 0 で (1, 1)", all(np.allclose(for_B(B), ((2 + B) / 2, (2 - B) / 2)) for B in (0, 0.5, 1, 2)))
q45 = math.pi / 4
check("基本9 確かめ（数値）1/8 周期後は (√2, 1/√2)", np.allclose(mv(cp * epl, q45) + mv(cm * emi, q45), [math.sqrt(2), 1 / math.sqrt(2)]) and np.allclose([2 * math.cos(q45), math.sin(q45)], [math.sqrt(2), 1 / math.sqrt(2)]))
bp, bm = (epl * z9).sum(), (emi * z9).sum()
check("基本9 誤り1 共役をとらないと 1/√2 と 3/√2、2乗の和は5、組み立てると (2, −i)", abs(bp - 1 / math.sqrt(2)) < 1e-12 and abs(bm - 3 / math.sqrt(2)) < 1e-12 and close(abs(bp) ** 2 + abs(bm) ** 2, 5) and np.allclose(bp * epl + bm * emi, [2, -1j]))
check("基本9 誤り2 3/√2 ≈ 2.12、4/√2 ≈ 2.83", shown(3 / sp.sqrt(2), "2.12") and shown(4 / sp.sqrt(2), "2.83"))
bt = 0.8
zb = cp * epl + cmath.exp(1j * bt) * cm * emi
path = [mv(zb, 2 * math.pi * k_ / 20000) for k_ in range(20000)]
far = max(path, key=lambda P_: np.hypot(*P_))
check("基本9 もう一歩 c₋ に e^{iβ} をかけると、半径 2 と 1 のまま、長い軸が反時計回りに β/2 傾く", close(np.hypot(*far), 2, 1e-7) and close(min(np.hypot(*P_) for P_ in path), 1, 1e-7) and abs((math.atan2(far[1], far[0]) - bt / 2 + math.pi / 2) % math.pi - math.pi / 2) < 1e-3)

# ── 基本10　偶関数と奇関数に分ける ────────────────────────
F = sp.exp(x) * sp.cos(3 * x) + x**2 - 2 * x  # 一般の関数の代わりの例
G, K = (F + F.subs(x, -x)) / 2, (F - F.subs(x, -x)) / 2
check("基本10(1) g は偶関数、h は奇関数、和は f", zero(G.subs(x, -x) - G) and zero(K.subs(x, -x) + K) and zero(G + K - F))
g_, h_, fp, fm = sp.symbols("g_ h_ fp fm")
check("基本10(1) f(x) = g + h、f(−x) = g − h の解は1つ", sp.solve([g_ + h_ - fp, g_ - h_ - fm], [g_, h_]) == {g_: (fp + fm) / 2, h_: (fp - fm) / 2} and M([[1, 1], [1, -1]]).det() != 0)
Fn, Gn, Kn = (sp.lambdify(x, k_) for k_ in (F, G, K))
check("基本10(2) ⟨g, h⟩ = 0 と |f|² = |g|² + |h|²（例の関数で数値積分）", abs(integ(lambda k_: Gn(k_) * Kn(k_), -1, 1)) < 1e-12 and close(integ(lambda k_: Fn(k_) ** 2, -1, 1), integ(lambda k_: Gn(k_) ** 2, -1, 1) + integ(lambda k_: Kn(k_) ** 2, -1, 1), 1e-9))
sh2 = math.sinh(2)
nf, ng, nh = (integ(k_, -1, 1, 20000) for k_ in (lambda q_: math.exp(2 * q_), lambda q_: math.cosh(q_) ** 2, lambda q_: math.sinh(q_) ** 2))
check("基本10(3) |f|² = sinh 2、|g|² = 1 + (sinh 2)/2、|h|² = −1 + (sinh 2)/2", close(nf, sh2, 1e-7) and close(ng, 1 + sh2 / 2, 1e-7) and close(nh, -1 + sh2 / 2, 1e-7))
check("基本10(3) ∫e^{−2x} も sinh 2、cosh² = (e^{2x} + 2 + e^{−2x})/4", close(integ(lambda q_: math.exp(-2 * q_), -1, 1, 20000), sh2, 1e-7) and zero((sp.cosh(x) ** 2).rewrite(sp.exp) - (sp.exp(2 * x) + 2 + sp.exp(-2 * x)) / 4) and zero((sp.sinh(x) ** 2).rewrite(sp.exp) - (sp.exp(2 * x) - 2 + sp.exp(-2 * x)) / 4))
half = integ(lambda q_: math.cosh(q_) * math.sinh(q_), 0, 1, 20000)
check("基本10(4) 0〜1 では (sinh² 1)/2 > 0、−1〜1 では0", close(half, math.sinh(1) ** 2 / 2, 1e-7) and half > 0 and abs(integ(lambda q_: math.cosh(q_) * math.sinh(q_), -1, 1)) < 1e-12)
check("基本10 確かめ sinh 2 ≈ 3.63、2.81、0.81。丸めた値の和は 3.62", R("2.81") + R("0.81") == R("3.62") and shown(sp.sinh(2), "3.63") and shown(1 + sp.sinh(2) / 2, "2.81") and shown(-1 + sp.sinh(2) / 2, "0.81"))
check("基本10 誤り2 x = 1 で e² ≈ 7.39、cosh² 1 + sinh² 1 ≈ 3.76", shown(sp.exp(2), "7.39") and shown(sp.cosh(1) ** 2 + sp.sinh(1) ** 2, "3.76"))
even = lambda q_: math.exp(math.cos(2 * math.pi * q_))
check("基本10 もう一歩 偶関数の形では sin の成分が0（例：e^{cos 2πx}）", all(abs(integ(lambda q_: even(q_) * math.sin(math.pi * k_ * q_), -1, 1)) < 1e-12 for k_ in range(1, 5)))

if __name__ == "__main__":
    sys.exit(0 if ok_all else 1)
