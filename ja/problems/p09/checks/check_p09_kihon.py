#!/usr/bin/env python3
"""問題集 第9巻「線形代数Ⅱ」基本1〜11 の検算（係 甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と
数値（細かい刻みで運動や温度を追う計算、固有値の数値計算、角の走査）で確かめる。
書式は第1巻と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p09/checks/check_p09_kihon.py"""
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp

M, R, I = sp.Matrix, sp.Rational, sp.I
sq = sp.sqrt
lam, t = sp.symbols("lambda t", real=True)
E2, E3 = sp.eye(2), sp.eye(3)
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    d = a - b
    if isinstance(d, sp.MatrixBase):
        return all(sp.simplify(sp.expand(e)) == 0 for e in d)
    return sp.simplify(sp.expand(d)) == 0


def close(a, b, tol=1e-9):
    return np.allclose(np.array(a, dtype=float), np.array(b, dtype=float), atol=tol, rtol=0)


def shown(exact, text):
    """丸めた値 text が、丸める前の値 exact を同じけた数で四捨五入したものか"""
    v = Decimal(str(sp.N(sp.sympify(exact), 30)))
    return v.quantize(Decimal(text), rounding=ROUND_HALF_UP) == Decimal(text)


def isev(A, v, l):
    return eq(A * v, l * v) and any(e != 0 for e in v)


def cp(A):
    return sp.expand((A - lam * sp.eye(A.shape[0])).det())


# ── 基本1　2つの矢印だけで、行列がわかる ─────────────────
p, q = M([2, 1]), M([-1, 1])
P = p.row_join(q)
A = M([[4, 1], [2, -1]]) * P.inv()      # 行き先の2つから行列を決める（解説とは別の道）
check("基本1(1) 固有値2（(2,1)）と −1（(−1,1)）", isev(A, p, 2) and isev(A, q, -1))
check("基本1(2) e_x = (1/3)(2,1) − (1/3)(−1,1)、e_y = (1/3)(2,1) + (2/3)(−1,1)", P.inv() * M([1, 0]) == M([R(1, 3), R(-1, 3)]) and P.inv() * M([0, 1]) == M([R(1, 3), R(2, 3)]))
check("基本1(2) 行き先 (1,1)、(2,0)、A = (1 2; 1 0)、図2の途中の点 (4/3, 2/3)", A == M([[1, 2], [1, 0]]) and A * p / 3 == M([R(4, 3), R(2, 3)]) and A * p / 3 - A * q / 3 == M([1, 1]))
check("基本1(2) 固有方程式 λ² − λ − 2 = (λ−2)(λ+1)", eq(cp(A), lam**2 - lam - 2) and eq(cp(A), (lam - 2) * (lam + 1)))
pts = [M([1, 0])]
for _ in range(10):
    pts.append(A * pts[-1])
check("基本1(3) 1〜5回の点 (1,1),(3,1),(5,3),(11,5),(21,11)、10回で (683,341)", [tuple(v) for v in pts[1:6]] == [(1, 1), (3, 1), (5, 3), (11, 5), (21, 11)] and tuple(pts[10]) == (683, 341))
check("基本1(3) n 回の式 (2^n/3)(2,1) − ((−1)^n/3)(−1,1)", all(pts[n] == R(2**n, 3) * p - R((-1)**n, 3) * q for n in range(11)))
check("基本1(3) 直線 x = 2y からの距離はどれも同じで、両側にかわるがわる（x − 2y = 1, −1, 1, …）", [v[0] - 2 * v[1] for v in pts] == [(-1)**n for n in range(11)])
check("基本1(3) (−1,1) の直線の上からは、その直線を出ない。少しでもずれると (2,1) の直線へ", all((A**n * q)[0] + (A**n * q)[1] == 0 for n in range(8)) and abs(float((A**40 * (q + p / 1000))[1] / (A**40 * (q + p / 1000))[0]) - .5) < 1e-6)
check("基本1 確かめ y/x = 1, 1/3, 3/5, 5/11, 11/21（0.524）、10回で 0.4993", [v[1] / v[0] for v in pts[1:6]] == [1, R(1, 3), R(3, 5), R(5, 11), R(11, 21)] and shown(R(11, 21), "0.524") and shown(R(341, 683), "0.4993"))
check("基本1 確かめ トレース 1 = 2 − 1、行列式 −2 = 2×(−1)", A.trace() == 1 and A.det() == -2)
check("基本1 誤り 行に並べた (1 1; 2 0) も固有方程式は同じ、(2,1) は (3,4) に移る", eq(cp(A.T), cp(A)) and A.T == M([[1, 1], [2, 0]]) and A.T * p == M([3, 4]))

# ── 基本2　固有値だけが動く操作 ─────────────────
G = M([[4, 1], [2, 3]])                 # 固有値 2, 5 の例で (1) を確かめる
c = sp.Symbol("c")
check("基本2(1) λ²、λ + c、1/λ（例：固有値 2, 5 の行列）", all(isev(G, v, l) and isev(G**2, v, l**2) and isev(G + c * E2, v, l + c) and isev(G.inv(), v, R(1, l)) for v, l in ((M([1, -2]), 2), (M([1, 1]), 5))))
J = sp.ones(3, 3)
B = M([[5, 2, 2], [2, 5, 2], [2, 2, 5]])
check("基本2(2) J の固有値 3, 0, 0、B = 3I + 2J の固有値 9, 3, 3", J.eigenvals() == {3: 1, 0: 2} and B == 3 * E3 + 2 * J and B.eigenvals() == {9: 1, 3: 2})
check("基本2(2) (1,1,1)、(1,−1,0)、(1,0,−1) は1次独立で、固有ベクトル", M([[1, 1, 1], [1, -1, 0], [1, 0, -1]]).det() != 0 and isev(B, M([1, 1, 1]), 9) and isev(B, M([1, -1, 0]), 3) and isev(B, M([1, 0, -1]), 3))
aa, bb = sp.symbols("a b")
s = sp.solve([aa - R(1, 3), aa + 3 * bb - R(1, 9)], [aa, bb])
check("基本2(3) a = 1/3、b = −2/27、B^(−1) は対角 7/27、ほか −2/27", s == {aa: R(1, 3), bb: R(-2, 27)} and B.inv() == M(3, 3, lambda i, j: R(7, 27) if i == j else R(-2, 27)) and B.inv() == E3 / 3 - 2 * J / 27)
check("基本2(3) 逆行列をもたない c は −9 と −3 だけ", set(sp.solve((B + c * E3).det(), c)) == {-9, -3})
check("基本2 確かめ (5·7−2·2−2·2)/27 = 1、(−5·2+2·7−2·2)/27 = 0、トレース 15、B − 3I = 2J", R(35 - 8, 27) == 1 and -10 + 14 - 4 == 0 and B.trace() == 15 and B - 3 * E3 == 2 * J)
check("基本2 誤り J の行列式は0、c = 9 では固有値 18, 12, 12 で行列式 2592", J.det() == 0 and (B + 9 * E3).eigenvals() == {18: 1, 12: 2} and (B + 9 * E3).det() == 2592)
pp, rr = sp.symbols("p r")
check("基本2 もう一歩 固有値 p + (n−1)r と p − r（n−1 個）、n = 2..6", all(eq(cp((pp - rr) * sp.eye(n) + rr * sp.ones(n, n)), (pp + (n - 1) * rr - lam) * (pp - rr - lam)**(n - 1)) for n in range(2, 7)))

# ── 基本3　行列を、自分の固有方程式に入れてみる ─────────────────
A = M([[3, 1], [-2, 0]])
S = M([[1, 1], [0, 1]])
Z = sp.zeros(2)
check("基本3(1) 固有方程式 λ² − 3λ + 2 = 0、固有値 1, 2", eq(cp(A), lam**2 - 3 * lam + 2) and A.eigenvals() == {1: 1, 2: 1})
Pm, Dm = A.diagonalize()
check("基本3(1) A² − 3A + 2I = P(D² − 3D + 2I)P^(−1) = 零行列", A**2 - 3 * A + 2 * E2 == Z and Dm**2 - 3 * Dm + 2 * E2 == Z and eq(Pm * Dm * Pm.inv(), A))
check("基本3(2) tr S = 2、det S = 1、S² − 2S + I = 零行列、S は対角化できない", S.trace() == 2 and S.det() == 1 and S**2 == M([[1, 2], [0, 1]]) and S**2 - 2 * S + E2 == Z and not S.is_diagonalizable())
check("基本3(3) A³ = 7A − 6I = (15 7; −14 −6)", A**3 == 7 * A - 6 * E2 == M([[15, 7], [-14, -6]]))
check("基本3(3) A^(−1) = −(1/2)A + (3/2)I = (0 −1/2; 1 3/2)", A.inv() == -A / 2 + R(3, 2) * E2 == M([[0, R(-1, 2)], [1, R(3, 2)]]))
check("基本3(3) トレース 9 = 1 + 8、3/2 = 1 + 1/2", (A**3).trace() == 9 == 1 + 8 and A.inv().trace() == R(3, 2))
check("基本3 確かめ A·A^(−1) = I、det A³ = 15·(−6) − 7·(−14) = 8 = 2³、p + r = 1 と 2p + r = 8 から 7, −6", A * A.inv() == E2 and 15 * -6 - 7 * -14 == 8 == A.det()**3 and sp.solve([pp + rr - 1, 2 * pp + rr - 8], [pp, rr]) == {pp: 7, rr: -6})
check("基本3 誤り tr(A − λI) = 3 − 2λ、3I − 2A の1行目は (−3, −2)", eq((A - lam * E2).trace(), 3 - 2 * lam) and (3 * E2 - 2 * A).row(0) == M([[-3, -2]]))
check("基本3 誤り A² − 3A = −2I、すべての成分に2を足すと対角でないところに2が残る", A**2 - 3 * A == -2 * E2 and A**2 - 3 * A + 2 * sp.ones(2, 2) == M([[0, 2], [2, 0]]))
check("基本3 もう一歩 A^n = (2^n − 1)A − (2^n − 2)I（n = −1..8）", all(A**n == (sp.Integer(2)**n - 1) * A - (sp.Integer(2)**n - 2) * E2 for n in range(-1, 9)))

# ── 基本4　最後の固有ベクトルは、行列を見なくてもわかる ─────────────────
u6, u0, u3 = M([2, 2, 1]), M([2, -1, -2]), M([1, -2, 2])
sy = sp.symbols("s11 s12 s13 s22 s23 s33")
Sg = M([[sy[0], sy[1], sy[2]], [sy[1], sy[3], sy[4]], [sy[2], sy[4], sy[5]]])
sol = sp.solve(list(Sg * u6 - 6 * u6) + list(Sg * u0) + [Sg.trace() - 9], sy, dict=True)
A = Sg.subs(sol[0])
check("基本4 対称行列の6つの成分を未知数にして解くと、1つに決まり (3 2 2; 2 4 0; 2 0 2)", len(sol) == 1 and not A.free_symbols and A == M([[3, 2, 2], [2, 4, 0], [2, 0, 2]]))
check("基本4(1) 固有値 6, 0, 3、固有値3の固有ベクトル (1,−2,2)、2つと直交", A.eigenvals() == {6: 1, 0: 1, 3: 1} and isev(A, u3, 3) and u3.dot(u6) == 0 and u3.dot(u0) == 0)
Q = u6.row_join(u0).row_join(u3) / 3
D = sp.diag(6, 0, 3)
check("基本4(2) Q は直交行列で転置しても同じ、QD の3倍 (12 0 3; 12 0 −6; 6 0 6)、QDQ^T の9倍 (27 18 18; 18 36 0; 18 0 18)", Q.T * Q == E3 and Q.T == Q and 3 * Q * D == M([[12, 0, 3], [12, 0, -6], [6, 0, 6]]) and 9 * Q * D * Q.T == M([[27, 18, 18], [18, 36, 0], [18, 0, 18]]) and Q * D * Q.T == A)
Bn = M([[3, 2, 2], [0, 8, -4], [0, 4, -2]])
check("基本4(3) B も3つのことを満たす：B(2,2,1) = (12,12,6)、B(2,−1,−2) = 0、tr B = 9", Bn * u6 == M([12, 12, 6]) and Bn * u0 == sp.zeros(3, 1) and Bn.trace() == 9)
check("基本4(3) B は対称でなく、固有値3の固有ベクトルは (1,0,0)、(2,2,1) との内積は2", Bn != Bn.T and isev(Bn, M([1, 0, 0]), 3) and Bn.eigenvals() == {6: 1, 0: 1, 3: 1} and len((Bn - 3 * E3).nullspace()) == 1 and M([1, 0, 0]).dot(u6) == 2)
wv = M([1, 5, 1])
Pw = u6.row_join(u0).row_join(wv)
Bw = Pw * D * Pw.inv()
check("基本4(3) 1次独立なら、ほかの向き（例 (1,5,1)）でも3つのことを満たす行列が作れる", Pw.det() != 0 and Bw * u6 == 6 * u6 and Bw * u0 == sp.zeros(3, 1) and Bw.trace() == 9)
check("基本4 確かめ A(1,−2,2) = (3,−6,6)、外積 (−3,6,−6)、det A = 3·8 − 2·4 + 2·(−8) = 0", A * u3 == M([3, -6, 6]) and u6.cross(u0) == M([-3, 6, -6]) and 24 - 8 - 16 == 0 == A.det())
check("基本4 誤り 長さ1にそろえないと成分が9倍、トレース81", (3 * Q) * D * (3 * Q).T == 9 * A and (9 * A).trace() == 81)

# ── 基本5　対角の成分は、固有値の重みつき平均 ─────────────────
H = M([[3, 2 - I], [2 + I, -1]])
u1, u2 = M([2 - I, 1]) / sq(6), M([2 - I, -5]) / sq(30)
ip = lambda z, w: sp.simplify((z.H * w)[0])
check("基本5(1) エルミート行列で、固有方程式 λ² − 2λ − 8、固有値 4, −2", H.H == H and eq(cp(H), lam**2 - 2 * lam - 8) and H.eigenvals() == {4: 1, -2: 1})
check("基本5(1) u1 = (2−i,1)/√6、u2 = (2−i,−5)/√30：固有ベクトル・長さ1・直交", isev(H, u1, 4) and isev(H, u2, -2) and ip(u1, u1) == 1 and ip(u2, u2) == 1 and ip(u1, u2) == 0)
e1, e2 = M([1, 0]), M([0, 1])
w1 = [sp.simplify(sp.Abs(ip(u, e1))**2) for u in (u1, u2)]
w2 = [sp.simplify(sp.Abs(ip(u, e2))**2) for u in (u1, u2)]
check("基本5(2) 係数 (2+i)/√6、(2+i)/√30、重み 5/6, 1/6 と 1/6, 5/6", eq(ip(u1, e1), (2 + I) / sq(6)) and eq(ip(u2, e1), (2 + I) / sq(30)) and w1 == [R(5, 6), R(1, 6)] and w2 == [R(1, 6), R(5, 6)])
check("基本5(2) 平均は 3 と −1", 4 * w1[0] - 2 * w1[1] == 3 and 4 * w2[0] - 2 * w2[1] == -1)
rng = np.random.default_rng(9)
good = True
for _ in range(300):
    n = int(rng.integers(2, 7))
    X = rng.normal(size=(n, n)) + 1j * rng.normal(size=(n, n))
    X = X + X.conj().T
    ev, V = np.linalg.eigh(X)
    d = np.diag(X).real
    good &= bool((d >= ev[0] - 1e-9).all() and (d <= ev[-1] + 1e-9).all() and np.allclose((abs(V)**2) @ ev, d))
check("基本5(3) 乱数のエルミート行列300個で、対角の成分 = Σ|c|²λ、最小と最大の固有値のあいだ", good)
ep = sp.Symbol("epsilon", positive=True)
He = M([[3, ep * (2 - I)], [ep * (2 + I), -1]])
ev = sorted((sp.limit(x, ep, 0) for x in sp.solve(cp(He), lam)))
check("基本5 確かめ 対角でない成分を0に近づけると固有値は 3, −1、和2、行列式 −8", ev == [-1, 3] and H.trace() == 2 and sp.expand(H.det()) == -8)
check("基本5 誤り 共役を忘れると (2−i)² − 5 = −2 − 4i、|c1|² は同じ 5/6", sp.expand((2 - I)**2 - 5) == -2 - 4 * I and sp.simplify(sp.Abs((2 - I) / sq(6))**2) == R(5, 6))
check("基本5 誤り |c| の和 1.32、|c| を重みにした平均 2.8", shown(sq(R(5, 6)) + sq(R(1, 6)), "1.32") and shown(4 * sq(R(5, 6)) - 2 * sq(R(1, 6)), "2.8"))

# ── 基本6　円の上を1周しながら、2次形式を読む ─────────────────
th = sp.Symbol("theta", real=True)
q6 = lambda x, y: 6 * x**2 + 4 * x * y + 3 * y**2
al = sp.atan2(4, 3)
qt = q6(sp.cos(th), sp.sin(th))
check("基本6(1) q = 9/2 + (3/2)cos2θ + 2sin2θ = 9/2 + (5/2)cos(2θ − α)", eq(sp.expand_trig(qt - (R(9, 2) + R(3, 2) * sp.cos(2 * th) + 2 * sp.sin(2 * th))), 0) and eq(sp.expand_trig(R(5, 2) * sp.cos(2 * th - al)), sp.expand_trig(R(3, 2) * sp.cos(2 * th) + 2 * sp.sin(2 * th))))
ts = np.linspace(0, 2 * np.pi, 720001)
qn = 6 * np.cos(ts)**2 + 4 * np.cos(ts) * np.sin(ts) + 3 * np.sin(ts)**2
imx, imn = ts[np.argmax(qn[:360000])], ts[np.argmin(qn[:360000])]
check("基本6(1) 角を細かく動かして、最大7・最小2、最大の向き tanθ = 1/2、最小はそこから90°", close([qn.max(), qn.min()], [7, 2], 1e-8) and close(np.tan(imx), .5, 1e-4) and close(abs(imn - imx), np.pi / 2, 1e-4))
check("基本6(1) 0°, 45°, 90°, 135° の値 6, 6.5, 3, 2.5、α は約53°、山は約27°と約207°", [sp.simplify(qt.subs(th, k * sp.pi / 4)) for k in range(4)] == [6, R(13, 2), 3, R(5, 2)] and shown(sp.deg(al), "53") and shown(sp.deg(al) / 2, "27") and shown(sp.deg(al) / 2 + 180, "207"))
A = M([[6, 2], [2, 3]])
check("基本6(2) 固有方程式 λ² − 9λ + 14、固有値 7（(2,1)）、2（(1,−2)）", eq(cp(A), lam**2 - 9 * lam + 14) and isev(A, M([2, 1]), 7) and isev(A, M([1, -2]), 2))
good = True
for _ in range(200):
    a_, b_, c_ = rng.normal(size=3) * 3
    f = lambda x: a_ * np.cos(x)**2 + 2 * b_ * np.cos(x) * np.sin(x) + c_ * np.sin(x)**2
    r_ = np.hypot((a_ - c_) / 2, b_)
    x0 = np.arctan2(b_, (a_ - c_) / 2) / 2      # α/2
    good &= bool(np.isclose(np.cos(2 * x0), (a_ - c_) / (2 * r_)) and np.isclose(np.sin(2 * x0), b_ / r_))
    g = np.linspace(0, np.pi, 2001)
    ev = np.linalg.eigvalsh([[a_, b_], [b_, c_]])
    good &= bool(np.allclose(f(g), (a_ + c_) / 2 + r_ * np.cos(2 * (g - x0))) and np.isclose(f(x0), ev[1]) and np.isclose(f(x0 + np.pi / 2), ev[0]))
check("基本6(3) 文字の式 (a+c)/2 + R cos(2θ−α)（cosα = (a−c)/(2R)、sinα = b/R）、最大・最小 = 固有値、向きは90°離れる（乱数200組）", good)
check("基本6 確かめ まざった項なし：R = 3/2、最大6（x 軸）・最小3（y 軸）。(24+8+3)/5 = 7、(6−8+12)/5 = 2", R(6 - 3, 2) == R(3, 2) and R(9, 2) + R(3, 2) == 6 and R(9, 2) - R(3, 2) == 3 and q6(sp.Integer(2), 1) / 5 == 7 == R(24 + 8 + 3, 5) and q6(sp.Integer(1), -2) / 5 == 2 == R(6 - 8 + 12, 5))
check("基本6 誤り θ = α（(3,4)/5）では (54+48+48)/25 = 6", q6(R(3, 5), R(4, 5)) == 6 == R(54 + 48 + 48, 25))
check("基本6 もう一歩 9/2 は固有値の平均（トレースの半分）、5/2 は差の半分", R(7 + 2, 2) == R(9, 2) == A.trace() / 2 and R(7 - 2, 2) == R(5, 2))

# ── 基本7　真ん中の温度が、いちばん早く落ち着く ─────────────────
K = M([[1, -1, 0], [-1, 2, -1], [0, -1, 1]])
T1, T2, T3 = sp.symbols("T1 T2 T3")
rhs = M([T2 - T1, (T1 - T2) + (T3 - T2), T2 - T3])
check("基本7(1) 「隣との差」の式が −Kx、固有値 0, 1, 3", eq(rhs, -K * M([T1, T2, T3])) and isev(K, M([1, 1, 1]), 0) and isev(K, M([1, 0, -1]), 1) and isev(K, M([1, -2, 1]), 3))
check("基本7(2) 係数 30, 45, 15、内積 90 = 3c1 = 2c2 = 6c3", 30 * M([1, 1, 1]) + 45 * M([1, 0, -1]) + 15 * M([1, -2, 1]) == M([90, 0, 0]) and 3 * 30 == 2 * 45 == 6 * 15 == 90)
Ts = M([30 + 45 * sp.exp(-t) + 15 * sp.exp(-3 * t), 30 - 30 * sp.exp(-3 * t), 30 - 45 * sp.exp(-t) + 15 * sp.exp(-3 * t)])
check("基本7(2) 解が微分方程式と (90,0,0) を満たし、30 に近づく", eq(Ts.diff(t), -K * Ts) and Ts.subs(t, 0) == M([90, 0, 0]) and [sp.limit(x, t, sp.oo) for x in Ts] == [30, 30, 30])
x = np.array([90., 0, 0])
Kn = np.array(K.tolist(), float)
h = 1e-4
snap = {}
for i in range(20000):
    k1 = -Kn @ x
    x = x + h * (-Kn @ (x + h / 2 * k1))
    if i + 1 in (10000, 20000):
        snap[(i + 1) // 10000] = x.copy()
check("基本7(3) 細かい刻みで追った温度も κt = 1 で 47, 29, 14、κt = 2 で 36, 30, 24", all(shown(float(snap[1][i]), v) for i, v in enumerate(("47", "29", "14"))) and all(shown(float(snap[2][i]), v) for i, v in enumerate(("36", "30", "24"))))
g = {1: Decimal("0.37"), 2: Decimal("0.14"), 3: Decimal("0.050"), 6: Decimal("0.0025")}
val = lambda n: [30 + 45 * g[n] + 15 * g[3 * n], 30 - 30 * g[3 * n], 30 - 45 * g[n] + 15 * g[3 * n]]
rd = lambda v: int(v.quantize(Decimal("1"), rounding=ROUND_HALF_UP))
check("基本7(3) 与えた値で計算しても同じ表になり、和はどれも90", [rd(v) for v in val(1)] == [47, 29, 14] and [rd(v) for v in val(2)] == [36, 30, 24] and 47 + 29 + 14 == 36 + 30 + 24 == 90)
check("基本7(3) 与えた値 e^(−1)=0.37、e^(−2)=0.14、e^(−3)=0.050、e^(−6)=0.0025", shown(sp.exp(-1), "0.37") and shown(sp.exp(-2), "0.14") and shown(sp.exp(-3), "0.050") and shown(sp.exp(-6), "0.0025"))
check("基本7(3) はじめの傾き T3' = 0", Ts[2].diff(t).subs(t, 0) == 0)
check("基本7 誤り 対角を 2,2,2 にすると (1,1,1) が (1,0,1) になる（0でない）", M([[2, -1, 0], [-1, 2, -1], [0, -1, 2]]) * M([1, 1, 1]) == M([1, 0, 1]))
check("基本7 誤り κt = 1 での30からのずれ 約17, 1.5, 16", shown(float(snap[1][0] - 30), "17") and shown(float(30 - snap[1][1]), "1.5") and shown(float(30 - snap[1][2]), "16"))
check("基本7 もう一歩 和が一定なら T2' = −3(T2 − 平均)", eq(rhs[1], -3 * (T2 - (T1 + T2 + T3) / 3)))

# ── 基本8　うなりの記録から、ばねの強さを読む ─────────────────
wb, dw = sp.pi, sp.pi / 50
o1, o2 = wb - dw / 2, wb + dw / 2
check("基本8(1) 25回、ω̄ = π、Δω = π/50（(Δω/2)·50 = π/2）", 50 / 2.0 == 25 and eq(2 * sp.pi / 2, wb) and eq(dw / 2 * 50, sp.pi / 2))
km = sp.simplify((o2**2 - o1**2) / 2)
check("基本8(2) k/m = ω̄Δω = π²/50 = 0.197、k = 0.099 N/m（π² = 9.87）", eq(km, sp.pi**2 / 50) and shown(km, "0.197") and shown(km / 2, "0.099") and shown(sp.pi**2, "9.87") and shown(R(987, 5000), "0.197") and shown(R(987, 10000), "0.099"))
# 運動方程式を細かく追って、振り子1の振れ幅がはじめて0になる時刻を確かめる
g_l, kk = float(o1**2), float(km)


def first_stop(kk):
    """2つの振り子を数値で追い、θ1 の極大の大きさが最小になる時刻（振れ幅がはじめて0になる時刻）"""
    h, n = 1e-3, int(130 / 1e-3)
    x = np.array([1., 0.]); v = np.zeros(2)
    B = np.array([[g_l + kk, -kk], [-kk, g_l + kk]])
    a = -B @ x
    xs = np.empty(n)
    for i in range(n):
        v = v + h / 2 * a
        x = x + h * v
        a = -B @ x
        v = v + h / 2 * a
        xs[i] = x[0]
    s = np.abs(xs)
    pk = np.where((s[1:-1] > s[:-2]) & (s[1:-1] >= s[2:]))[0] + 1
    env = s[pk]
    return (pk[np.argmin(env)] + 1) * h, env


tt, env = first_stop(kk)
check("基本8 k/m = 0.197 で運動を追うと、振れ幅がはじめて0になるのは約50 s", abs(tt - 50) < 1.1 and env.min() < .05)
check("基本8(3) ω1 = 0.99π、近似の k/m は (2) の0.99倍（1%小さい）", eq(o1, R(99, 100) * sp.pi) and eq(o1 * dw / km, R(99, 100)))
dhalf = float(sp.sqrt(o1**2 + km) - o1)
check("基本8(3) k を半分にすると、止まる時刻は正しくは 99.5 s（約100 s、およそ2倍）", shown(np.pi / dhalf, "99.5"))
tt2, env2 = first_stop(kk / 2)
check("基本8(3) 運動を追っても約100 s", abs(tt2 - 100) < 1.1 and env2.min() < .05)
check("基本8 確かめ g/ℓ = 9.67、ℓ = 1.0 m、2k/m = 0.39（g/ℓ の約4%）", shown(o1**2, "9.67") and shown(9.8 / float(o1**2), "1.0") and shown(2 * km, "0.39") and shown(2 * km / o1**2 * 100, "4"))
check("基本8 誤り 50 s を1周期 2π/Δω とみると Δω も k も2倍、cos π = −1", eq(2 * sp.pi / 50, 2 * dw) and eq(sp.cos(2 * dw / 2 * 50), -1) and eq(wb * 2 * dw, 2 * km))
check("基本8 誤り ω1 = π とすると k/m は1%大きい", eq(((sp.pi + dw)**2 - sp.pi**2) / 2 / km, R(101, 100)))

# ── 基本9　たたく場所で、動きだす基準振動が決まる ─────────────────
K3 = M([[2, -1, 0], [-1, 2, -1], [0, -1, 2]])
U = [M([1, sq(2), 1]) / 2, M([1, 0, -1]) / sq(2), M([1, -sq(2), 1]) / 2]
L3 = [2 - sq(2), 2, 2 + sq(2)]
check("基本9 与えた形と角振動数（長さ1・直交・固有値）", all(isev(K3, U[i], L3[i]) for i in range(3)) and all(eq(U[i].dot(U[j]), int(i == j)) for i in range(3) for j in range(3)))
share = lambda v: [sp.simplify(u.dot(M(v))**2) for u in U]
check("基本9(1) 真ん中 1/2, 0, 1/2、端 1/4, 1/2, 1/4（おもり3でも同じ）", share([0, 1, 0]) == [R(1, 2), 0, R(1, 2)] and share([1, 0, 0]) == share([0, 0, 1]) == [R(1, 4), R(1, 2), R(1, 4)])
check("基本9(1) 内積の値（真ん中 1/√2, 0, −1/√2、端 1/2, 1/√2, 1/2）", [sp.simplify(u[1]) for u in U] == [sq(2) / 2, 0, -sq(2) / 2] and [sp.simplify(u[0]) for u in U] == [R(1, 2), sq(2) / 2, R(1, 2)])
va, vb, vc = sp.symbols("va vb vc", real=True)
vv = M([va, vb, vc])
check("基本9(2) どんな速度でも Σ(u·v)² = |v|²", eq(sum(sp.expand(u.dot(vv)**2) for u in U), va**2 + vb**2 + vc**2))
x = np.zeros(3); v = np.array([0., 1, 0]); K3n = np.array(K3.tolist(), float)
h = 1e-3
a = -K3n @ x
good = True
o = [float(sq(l)) for l in L3]
for i in range(12000):
    v = v + h / 2 * a
    x = x + h * v
    a = -K3n @ x
    v = v + h / 2 * a
    if (i + 1) % 500 == 0:
        T = (i + 1) * h
        good &= abs(x[1] - .5 * (np.sin(o[0] * T) / o[0] + np.sin(o[2] * T) / o[2])) < 1e-5
check("基本9(3) 運動を追った x2 が (v0/2)(sinω1t/ω1 + sinω3t/ω3) と一致（k/m = 1、v0 = 1、t = 12 まで）", good)
check("基本9(3) (1,0,−1) の速度なら2番目だけ", share([1, 0, -1]) == [0, 2, 0])
check("基本9 確かめ (1/√2)u1 − (1/√2)u3 = (0,1,0)", eq((U[0] - U[2]) / sq(2), M([0, 1, 0])))
check("基本9 誤り 内積の大きさの和 1/2 + 1/√2 + 1/2 = 1.71", shown(1 + 1 / sq(2), "1.71"))

# ── 基本10　動かないおもりは、壁と同じ ─────────────────
fixed = lambda n: 2 * np.eye(n) - np.eye(n, k=1) - np.eye(n, k=-1)
thj = lambda N: [R(j, N + 1) for j in range(1, N + 1)]      # π の何倍か
mode = lambda N, j: np.sin(np.arange(1, N + 1) * j * np.pi / (N + 1))
check("基本10(1) θ/π：N=1 は 1/2、N=3 は 1/4,1/2,3/4、N=7 は 1/8〜7/8。N=1 ⊂ N=3 ⊂ N=7", thj(1) == [R(1, 2)] and thj(3) == [R(1, 4), R(1, 2), R(3, 4)] and thj(7) == [R(j, 8) for j in range(1, 8)] and set(thj(1)) < set(thj(3)) < set(thj(7)))
check("基本10 与えた式の角振動数が、行列の固有値と一致（N = 1, 3, 7）", all(close(np.linalg.eigvalsh(fixed(N)), [4 * np.sin(j * np.pi / (N + 1) / 2)**2 for j in range(1, N + 1)]) for N in (1, 3, 7)))
check("基本10(1) N = 3 の点は N = 7 の点の1つおき（j = 2, 4, 6）", [thj(7)[k] for k in (1, 3, 5)] == thj(3))
check("基本10(2) N=7 の j=2,4,6 で x4 = 0、左の3つは N=3 の j=1,2,3 と同じ形、x5 = −x3", all(abs(mode(7, 2 * j)[3]) < 1e-12 and close(mode(7, 2 * j)[:3], mode(3, j)) and close(mode(7, 2 * j)[4], -mode(7, 2 * j)[2]) for j in (1, 2, 3)))
check("基本10(3) j=4 のずれは 1,0,−1,0,1,0,−1、ω² = 2k/m", close(mode(7, 4), [1, 0, -1, 0, 1, 0, -1]) and close(fixed(7) @ mode(7, 4), 2 * mode(7, 4)) and close(4 * np.sin(np.pi / 4)**2, 2))
check("基本10 確かめ ω² = 2(1 − cosθ)：45°, 90°, 135° で 2−√2, 2, 2+√2（3つのおもりの固有値）", all(eq(2 * (1 - sp.cos(sp.pi * k / 4)), v) for k, v in zip((1, 2, 3), L3)))
check("基本10 誤り j が奇数では x4 = ±1、x3 と x5 は同じ向き、合力は0でない", all(close(abs(mode(7, j)[3]), 1) and close(mode(7, j)[2], mode(7, j)[4]) and abs(mode(7, j)[2] + mode(7, j)[4] - 2 * mode(7, j)[3]) > .1 for j in (1, 3, 5, 7)))
check("基本10 誤り N=3 の1つ目 π/4、N=7 の1つ目 π/8 はそれより左", thj(3)[0] == R(1, 4) and thj(7)[0] == R(1, 8) < min(thj(3)))
check("基本10 もう一歩 N → 2N+1：1→3→7→15、前の角振動数はすべて残る", all(set(thj(N)) < set(thj(2 * N + 1)) for N in (1, 3, 7)) and [2 * N + 1 for N in (1, 3, 7)] == [3, 7, 15])

# ── 基本11　ゆっくり押すと、逆行列になる ─────────────────
F = M([1, 0, 0])
co = [sp.radsimp(sp.simplify(U[i].dot(F) / L3[i])) for i in range(3)]
check("基本11(1) 係数 (2+√2)/4、√2/4、(2−√2)/4", eq(co[0], (2 + sq(2)) / 4) and eq(co[1], sq(2) / 4) and eq(co[2], (2 - sq(2)) / 4))
xs = sum((co[i] * U[i] for i in range(3)), sp.zeros(3, 1)).applyfunc(sp.simplify)
check("基本11(1) 振幅 (3/4, 1/2, 1/4)", xs == M([R(3, 4), R(1, 2), R(1, 4)]))
check("基本11(1) 係数の比 0.85 : 0.35 : 0.15（√2 = 1.41 でも同じ）", all(shown(v, s) for v, s in zip(co, ("0.85", "0.35", "0.15"))) and shown(R(341, 400), "0.85") and shown(R(141, 400), "0.35") and shown(R(59, 400), "0.15"))
check("基本11(1) 内積 1/2, 1/√2, 1/2 では2番目が最大", [sp.simplify(u.dot(F)) for u in U] == [R(1, 2), sq(2) / 2, R(1, 2)])
check("基本11(2) つり合いの連立方程式の解も (3/4, 1/2, 1/4)、縮みはどれも 1/4", K3.LUsolve(F) == M([R(3, 4), R(1, 2), R(1, 4)]) and R(3, 4) - R(1, 2) == R(1, 2) - R(1, 4) == R(1, 4))
w = sp.Symbol("w", positive=True)
xw = sum((U[i] * (U[i].dot(F) / (L3[i] - w**2)) for i in range(3)), sp.zeros(3, 1))
check("基本11 与えた強制振動の式が (K − ω²)x = F を満たし、ω → 0 で (1) に近づく", eq((K3 - w**2 * E3) * xw, F) and [sp.simplify(sp.limit(e, w, 0)) for e in xw] == [R(3, 4), R(1, 2), R(1, 4)])
good = True
for _ in range(100):
    n = int(rng.integers(2, 7))
    X = rng.normal(size=(n, n))
    X = X @ X.T + .1 * np.eye(n)
    f = rng.normal(size=n)
    ev, V = np.linalg.eigh(X)
    good &= bool(np.allclose(sum((V[:, i] @ f) / ev[i] * V[:, i] for i in range(n)), np.linalg.solve(X, f)))
check("基本11(3) 乱数の正定値の対称行列100個で Σ(u·F)/λ u = K^(−1)F", good)
check("基本11 確かめ 左の壁 3/4 + 右の壁 1/4 = 1", R(3, 4) + R(1, 4) == 1)
check("基本11 誤り 2番目の係数 0.35 は1番目 0.85 の半分より小さい", co[1] < co[0] / 2)
check("基本11 もう一歩 壁のない列の K は (1,1,1) が固有値0で、逆行列がない。おもり1だけを押すと Kx = F に解がない", K.det() == 0 and isev(K, M([1, 1, 1]), 0) and K.rank() == 2 and K.row_join(F).rank() == 3)

print("すべて合格" if ok_all else "不合格あり")
sys.exit(0 if ok_all else 1)
