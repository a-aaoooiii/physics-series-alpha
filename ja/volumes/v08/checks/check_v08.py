#!/usr/bin/env python3
"""第8巻「線形代数Ⅰ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy で計算して確かめる。
使い方: python3 -B ja/volumes/v08/checks/check_v08.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import sympy as sp
import math

t, x, y, z = sp.symbols("t x y z", real=True)
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, tol):
    return abs(float(a) - float(b)) <= tol


M = sp.Matrix
R = sp.Rational

# ── 第1節 ─────────────────────────────────────────
check("1 step1 板：F1 + F2 = 800、4.0F2 = 400 + 600 = 1000 → (550, 250)", M([[1, 1], [0, 4]]).solve(M([800, 1000])) == M([550, 250]))
check("1 step5 掃き出し：[1 1|800; 0 4|1000] の行簡約 = [1 0|550; 0 1|250]", M([[1, 1, 800], [0, 4, 1000]]).rref()[0] == M([[1, 0, 550], [0, 1, 250]]))
A3 = M([[1, 1, 1], [2, -1, 1], [1, 2, -1]]); b3 = M([6, 3, 2])
aug = A3.row_join(b3)
s1 = M([[1, 1, 1, 6], [0, -3, -1, -9], [0, 1, -2, -4]])
s2 = M([[1, 0, 3, 10], [0, 1, -2, -4], [0, 0, -7, -21]])
check("1 例題 3元：途中の表（R2−2R1、R3−R1 → 入れかえ・R1−R2・R3+3R2）と解 (1, 2, 3)", aug.copy().row_insert(0, M([[0, 0, 0, 0]]))[1:, :] == aug and M([aug.row(0), aug.row(1) - 2 * aug.row(0), aug.row(2) - aug.row(0)]) == s1 and M([s1.row(0) - s1.row(2), s1.row(2), s1.row(1) + 3 * s1.row(2)]) == s2 and A3.solve(b3) == M([1, 2, 3]))
check("1 step6 x + y = 2、2x + 2y = 5 → 0 = 1（解なし）、= 4 なら無数", M([[1, 1, 2], [2, 2, 5]]).rref()[0] == M([[1, 1, 0], [0, 0, 1]]) and M([[1, 1, 2], [2, 2, 4]]).rref()[0] == M([[1, 1, 2], [0, 0, 0]]))
r3 = sp.sqrt(3)
T = M([[-r3 / 2, R(1, 2)], [R(1, 2), r3 / 2]]).solve(M([0, 100]))
check("1 例題 糸：T1 = 50、T2 = 50√3 ≈ 87、途中の行 [0 4|200√3]", sp.simplify(T[0] - 50) == 0 and sp.simplify(T[1] - 50 * r3) == 0 and sp.simplify((M([[-r3, 1, 0]]) + r3 * M([[1, r3, 200]])) - M([[0, 4, 200 * r3]])) == sp.zeros(1, 3))
check("1.1 (1, 2, 1)、途中の行 [0 3 −5|1]・[0 5 −5|5]・[1 0 1|2]・[0 0 −2|−2]", M([[2, 1, -1], [1, -1, 2], [3, 2, 1]]).solve(M([3, 1, 8])) == M([1, 2, 1]) and M([[2, 1, -1, 3]]) - 2 * M([[1, -1, 2, 1]]) == M([[0, 3, -5, 1]]) and M([[3, 2, 1, 8]]) - 3 * M([[1, -1, 2, 1]]) == M([[0, 5, -5, 5]]) and M([[1, -1, 2, 1]]) + M([[0, 1, -1, 1]]) == M([[1, 0, 1, 2]]) and M([[0, 3, -5, 1]]) - 3 * M([[0, 1, -1, 1]]) == M([[0, 0, -2, -2]]))
cq, sq = sp.symbols("c s")
red = M([[1, 2, 1, 4], [2, 4, 3, 9], [1, 2, 2, cq]])
r2 = red.row(1) - 2 * red.row(0); r3_ = red.row(2) - red.row(0)
check("1.2 R2−2R1 = [0 0 1|1]、R3−R1 = [0 0 1|c−4]、c = 5、解 (3 − 2s, s, 1)", r2 == M([[0, 0, 1, 1]]) and r3_ == M([[0, 0, 1, cq - 4]]) and sp.solve((r3_ - r2)[3], cq) == [5] and all(sp.simplify(e) == 0 for e in (M([[1, 2, 1], [2, 4, 3], [1, 2, 2]]) * M([3 - 2 * sq, sq, 1]) - M([4, 9, 5]))))
check("1.3 F1 + F2 = 500、2.5F2 = 1600 → F2 = 640、F1 = −140", M([[1, 1], [0, R(5, 2)]]).solve(M([500, 1600])) == M([-140, 640]) and 200 * 2 + 300 * 4 == 1600)
Wq, Lq = sp.symbols("W L", positive=True)
check("1.4 [1 1 1|W; 0 1 2|W] → [1 0 −1|0; 0 1 2|W]、(s, W − 2s, s) はどの s でもつり合う", M([[1, 1, 1, Wq], [0, 1, 2, Wq]]).rref()[0] == M([[1, 0, -1, 0], [0, 1, 2, Wq]]) and sp.simplify(sq + (Wq - 2 * sq) + sq - Wq) == 0 and sp.simplify(Lq * (Wq - 2 * sq) + 2 * Lq * sq - Wq * Lq) == 0)

# ── 第2節 ─────────────────────────────────────────
x_, y_, th, al, be, om, tq = sp.symbols("x y theta alpha beta omega t", real=True)
uq = sp.symbols("u", positive=True)
def Rm(a):
    return M([[sp.cos(a), -sp.sin(a)], [sp.sin(a), sp.cos(a)]])
def zero(E):
    return all(sp.simplify(sp.expand_trig(e)) == 0 for e in E)
check("2 step1 diag(2, 1/2)(x, y) = (2x, y/2)", M([[2, 0], [0, R(1, 2)]]) * M([x_, y_]) == M([2 * x_, y_ / 2]))
A21 = M([[2, 1], [R(1, 2), R(3, 2)]])
check("2 図2.1 A = (2 1; 0.5 1.5)：A e_x = (2, 0.5)、A e_y = (1, 1.5)", A21 * M([1, 0]) == M([2, R(1, 2)]) and A21 * M([0, 1]) == M([1, R(3, 2)]))
check("2 思い出そう 複素数の回転：(x + iy)(cos θ + i sin θ) = (x cos θ − y sin θ) + i(x sin θ + y cos θ) = R(θ)(x, y)", zero([sp.re(sp.expand((x_ + sp.I * y_) * (sp.cos(th) + sp.I * sp.sin(th)))) - (Rm(th) * M([x_, y_]))[0], sp.im(sp.expand((x_ + sp.I * y_) * (sp.cos(th) + sp.I * sp.sin(th)))) - (Rm(th) * M([x_, y_]))[1]]))
check("2 step3 R(θ) の列 = e_x、e_y の行き先 (cos θ, sin θ)、(−sin θ, cos θ)", Rm(th) * M([1, 0]) == M([sp.cos(th), sp.sin(th)]) and Rm(th) * M([0, 1]) == M([-sp.sin(th), sp.cos(th)]))
a_ = M(2, 2, sp.symbols("a11 a12 a21 a22")); b_ = M(2, 3, sp.symbols("b11 b12 b13 b21 b22 b23")); xv = M(sp.symbols("x1 x2 x3"))
check("2 step4 A(Bx) = (AB)x（2×2 と 2×3 で記号のまま）", sp.expand(a_ * (b_ * xv) - (a_ * b_) * xv) == sp.zeros(2, 1))
P = Rm(al) * Rm(be)
check("2 例題 R(α)R(β) の成分と、R(α + β) との一致（加法定理）", zero(list(P - M([[sp.cos(al) * sp.cos(be) - sp.sin(al) * sp.sin(be), -sp.cos(al) * sp.sin(be) - sp.sin(al) * sp.cos(be)], [sp.sin(al) * sp.cos(be) + sp.cos(al) * sp.sin(be), -sp.sin(al) * sp.sin(be) + sp.cos(al) * sp.cos(be)]]))) and zero(list(P - Rm(al + be))))
S5 = M([[2, 0], [0, 1]]); R90 = M([[0, -1], [1, 0]])
check("2 step5 SR = (0 −2; 1 0)、RS = (0 −1; 2 0)、1列目 (0, 1) と (0, 2)、AI = IA = A", S5 * R90 == M([[0, -2], [1, 0]]) and R90 * S5 == M([[0, -1], [2, 0]]) and R90 == Rm(sp.pi / 2) and a_ * sp.eye(2) == a_ and sp.eye(2) * a_ == a_)
check("2 step6 R(θ)^T = R(−θ)、R(−θ)R(θ) = I", Rm(th).T == Rm(-th) and zero(list(Rm(-th) * Rm(th) - sp.eye(2))))
check("2 誤解 R(90°)^2 = −I、成分どうしの積は (0 1; 1 0)", R90 * R90 == -sp.eye(2) and R90.multiply_elementwise(R90) == M([[0, 1], [1, 0]]))
A1 = M([[1, 2], [3, 4]]); B1 = M([[0, 1], [-1, 2]])
check("2.1 AB = (−2 5; −4 11)、BA = (3 4; 5 6)、(AB)^T = B^T A^T = (−2 −4; 5 11)", A1 * B1 == M([[-2, 5], [-4, 11]]) and B1 * A1 == M([[3, 4], [5, 6]]) and (A1 * B1).T == B1.T * A1.T == M([[-2, -4], [5, 11]]))
F2 = M([[1, 0], [0, -1]]); G2 = M([[0, 1], [1, 0]])
check("2.2 F = (1 0; 0 −1)、G = (0 1; 1 0)、GF = R(90°)", F2 * M([0, 1]) == M([0, -1]) and G2 * M([1, 0]) == M([0, 1]) and G2 * F2 == R90)
v23 = Rm(sp.pi / 6) * M([2, 0])
check("2.3 (1) R(30°)(2, 0) = (√3, 1) ≈ (1.73, 1.00)、大きさ2", v23 == M([sp.sqrt(3), 1]) and abs(float(v23[0]) - 1.73) < 0.005 and sp.sqrt(v23.dot(v23)) == 2)
check("2.3 (2) R(θ)^2 = (cos²−sin², −2 sin cos; 2 sin cos, cos²−sin²) = R(2θ)", zero(list(Rm(th) * Rm(th) - M([[sp.cos(th) ** 2 - sp.sin(th) ** 2, -2 * sp.sin(th) * sp.cos(th)], [2 * sp.sin(th) * sp.cos(th), sp.cos(th) ** 2 - sp.sin(th) ** 2]]))) and zero(list(Rm(th) * Rm(th) - Rm(2 * th))))
r24 = M([uq * tq, 0])
ex_ = M([sp.cos(om * tq), sp.sin(om * tq)]); ey_ = M([-sp.sin(om * tq), sp.cos(om * tq)])
check("2.4 R(−ωt)(ut, 0) = (ut cos ωt, −ut sin ωt)、内積 r·e_x′、r·e_y′ と一致、ωt = 90° で (0, −ut)", zero(list(Rm(-om * tq) * r24 - M([uq * tq * sp.cos(om * tq), -uq * tq * sp.sin(om * tq)]))) and zero([r24.dot(ex_) - uq * tq * sp.cos(om * tq), r24.dot(ey_) + uq * tq * sp.sin(om * tq)]) and (Rm(-sp.pi / 2) * r24) == M([0, -uq * tq]))

# ── 第3節 ─────────────────────────────────────────
xs, Lq2 = sp.symbols("x L", positive=True)
f31 = sp.sin(sp.pi * xs / Lq2); g31 = R(1, 2) * sp.sin(2 * sp.pi * xs / Lq2)
check("3 図3.1 f + g は両端で0（x = 0, L）、x = L/4 で f = √2/2、g = 1/2", (f31 + g31).subs(xs, 0) == 0 and sp.simplify((f31 + g31).subs(xs, Lq2)) == 0 and sp.simplify(f31.subs(xs, Lq2 / 4) - sp.sqrt(2) / 2) == 0 and sp.simplify(g31.subs(xs, Lq2 / 4) - R(1, 2)) == 0)
check("3 step4 直線 y = 2x + 1 は (0, 0) を通らない", 0 != 2 * 0 + 1)
v1, v2 = M([1, 1]), M([1, -1])
check("3 step6・図3.2 2v1 + v2 = (3, 1)", 2 * v1 + v2 == M([3, 1]))
c1s, c2s = sp.symbols("c1 c2")
V7 = M([[1, 0], [0, 1], [1, 1]])
check("3 step7 (1, 2, 3) = v1 + 2v2、(1, 2, 4) は書けない", V7 * M([1, 2]) == M([1, 2, 3]) and sp.solve(list(V7 * M([c1s, c2s]) - M([1, 2, 4])), [c1s, c2s]) == [])
c1_, c2_, c3_ = sp.symbols("c1 c2 c3")
qx = 2 * xs**2 + 3 * xs + 1
sol = sp.solve(sp.Poly(sp.expand(c1_ + c2_ * (xs - 1) + c3_ * (xs - 1)**2 - qx), xs).all_coeffs(), [c1_, c2_, c3_])
check("3 例題 2x² + 3x + 1 = 6 + 7(x − 1) + 2(x − 1)²、係数は q(1)、q'(1)、q''(1)/2", sol == {c1_: 6, c2_: 7, c3_: 2} and sp.expand(sp.expand((c3_ * xs**2 + (c2_ - 2 * c3_) * xs + (c1_ - c2_ + c3_)) - (c1_ + c2_ * (xs - 1) + c3_ * (xs - 1)**2))) == 0 and qx.subs(xs, 1) == 6 and sp.diff(qx, xs).subs(xs, 1) == 7 and sp.diff(qx, xs, 2).subs(xs, 1) / 2 == 2)
check("3 誤解 (1,0,0)、(0,1,0)、(1,1,0) の線形結合で (0,0,1) は書けない", sp.solve(list(M([[1, 0, 1], [0, 1, 1], [0, 0, 0]]) * M([c1_, c2_, c3_]) - M([0, 0, 1])), [c1_, c2_, c3_]) == [])
_u = M(sp.symbols("u1:4")); _w = M(sp.symbols("w1:4")); _c = sp.symbols("c_")
check("3.1 (1) 和と数倍が x + y + z = 0 を保つ（成分の和は線形）", sp.expand(sum(_u + _w) - (sum(_u) + sum(_w))) == 0 and sp.expand(sum(_c * _u) - _c * sum(_u)) == 0)
check("3.2 b = v1 + 4v3、途中の行 [0 1 −1|−4]・[0 0 2|8]", M([[1, 0, 1], [1, 1, 0], [0, 1, 1]]).solve(M([5, 1, 4])) == M([1, 0, 4]) and M([[1, 1, 0, 1]]) - M([[1, 0, 1, 5]]) == M([[0, 1, -1, -4]]) and M([[0, 1, 1, 4]]) - M([[0, 1, -1, -4]]) == M([[0, 0, 2, 8]]))
check("3.3 (1) (2.0, −0.40) = 0.80 w1 + 1.2 w2", M([[1, 1], [1, -1]]).solve(M([R(2), R(-2, 5)])) == M([R(4, 5), R(6, 5)]))
u1s, u2s = sp.symbols("u1 u2")
check("3.3 (2) c1 = (u1 + u2)/2、c2 = (u1 − u2)/2（ただ1つ）", M([[1, 1], [1, -1]]).solve(M([u1s, u2s])) == M([(u1s + u2s) / 2, (u1s - u2s) / 2]) and M([[1, 1], [1, -1]]).det() != 0)
ws = sp.symbols("omega", positive=True); ts = sp.symbols("t", real=True)
check("3.4 0.10 sin(ωt + π/3) = 0.050 sin ωt + 0.050√3 cos ωt ≈ 0.050 sin + 0.087 cos", sp.simplify(sp.expand_trig(R(1, 10) * sp.sin(ws * ts + sp.pi / 3)) - (R(1, 20) * sp.sin(ws * ts) + R(1, 20) * sp.sqrt(3) * sp.cos(ws * ts))) == 0 and abs(0.05 * 3**0.5 - 0.087) < 0.0005)

# ── 第4節 ─────────────────────────────────────────
def nullity(Mx):
    return len(Mx.nullspace())
check("4 step1 (1,0,0) + (0,1,0) − (1,1,0) = 0、3つとも z = 0", M([1, 0, 0]) + M([0, 1, 0]) - M([1, 1, 0]) == sp.zeros(3, 1))
A43 = M([[1, 2, 1], [2, 1, -1], [1, -1, -2]])
check("4 step3 途中の表と、c = s(1, −1, 1)、v3 = v2 − v1", M([A43.row(0), A43.row(1) - 2 * A43.row(0), A43.row(2) - A43.row(0)]) == M([[1, 2, 1], [0, -3, -3], [0, -3, -3]]) and A43.rref()[0] == M([[1, 0, -1], [0, 1, 1], [0, 0, 0]]) and A43 * M([1, -1, 1]) == sp.zeros(3, 1) and M([1, -1, -2]) == M([2, 1, -1]) - M([1, 2, 1]))
E4 = M([[1, 0, 1], [1, 1, 0], [0, 1, 1]])
check("4 例題 途中の表 [0 1 −1]・[0 0 2] と、rref = I（1次独立）", E4.row(1) - E4.row(0) == M([[0, 1, -1]]) and E4.row(2) - (E4.row(1) - E4.row(0)) == M([[0, 0, 2]]) and E4.rref()[0] == sp.eye(3))
check("4 図4.2 (3, 1) = 2 w1 + w2", 2 * M([1, 1]) + M([1, -1]) == M([3, 1]))
A41 = M([[1, 0, 2], [0, 1, 1], [2, 1, 5]])
check("4.1 (1) 途中の表、−2v1 − v2 + v3 = 0", M([A41.row(0), A41.row(1), A41.row(2) - 2 * A41.row(0)]) == M([[1, 0, 2], [0, 1, 1], [0, 1, 1]]) and A41 * M([-2, -1, 1]) == sp.zeros(3, 1) and nullity(A41) == 1)
A42 = M([[1, 1, 1], [1, 2, 3], [1, 3, 6]])
check("4.1 (2) 途中の表 [0 1 2]・[0 2 5]・[0 0 1]、1次独立", A42.row(1) - A42.row(0) == M([[0, 1, 2]]) and A42.row(2) - A42.row(0) == M([[0, 2, 5]]) and M([[0, 2, 5]]) - 2 * M([[0, 1, 2]]) == M([[0, 0, 1]]) and A42.rref()[0] == sp.eye(3) and A42.row(0) - M([[0, 1, 2]]) == M([[1, 0, -1]]))
k1, k2, k3 = sp.symbols("k1 k2 k3")
check("4.2 (1) c2 + c3 = 0、−c2 + c3 = 0 → 0", sp.solve([k2 + k3, -k2 + k3], [k2, k3]) == {k2: 0, k3: 0})
check("4.2 (3) x² + x = 2 + 3(x − 1) + (x − 1)²、テイラー係数と一致", sp.expand(2 + 3 * (xs - 1) + (xs - 1)**2 - (xs**2 + xs)) == 0 and (xs**2 + xs).subs(xs, 1) == 2 and sp.diff(xs**2 + xs, xs).subs(xs, 1) == 3 and sp.diff(xs**2 + xs, xs, 2) / 2 == 1)
ys, zs = sp.symbols("y z")
check("4.3 (1,−1,0)、(1,0,−1) は x + y + z = 0 の基底：−y(1,−1,0) − z(1,0,−1) = (−y − z, y, z)、法線 (1,1,1)", -ys * M([1, -1, 0]) - zs * M([1, 0, -1]) == M([-ys - zs, ys, zs]) and M([[1, 1], [-1, 0], [0, -1]]).rank() == 2 and M([1, 1, 1]).dot(M([1, -1, 0])) == 0 and M([1, 1, 1]).dot(M([1, 0, -1])) == 0)
check("4.4 (3) sin ωt + cos ωt − √2 sin(ωt + π/4) = 0", sp.simplify(sp.expand_trig(sp.sin(ws * ts) + sp.cos(ws * ts) - sp.sqrt(2) * sp.sin(ws * ts + sp.pi / 4))) == 0)

# ── 第5節 ─────────────────────────────────────────
a11, a12, a13, a21, a22, a23, a31, a32, a33 = sp.symbols("a11 a12 a13 a21 a22 a23 a31 a32 a33")
G2 = M([[a11, a12], [a21, a22]]); G3 = M([[a11, a12, a13], [a21, a22, a23], [a31, a32, a33]])
c1v, c2v, c3v = G3.col(0), G3.col(1), G3.col(2)
check("5 step1 (a11, a21, 0) × (a12, a22, 0) の z 成分 = a11 a22 − a12 a21 = det", M([a11, a21, 0]).cross(M([a12, a22, 0]))[2] == G2.det() and sp.expand(G2.det() - (a11 * a22 - a12 * a21)) == 0)
check("5 図5.1 det(3 1; 1 2) = 5、列を入れかえると −5", M([[3, 1], [1, 2]]).det() == 5 and M([[1, 3], [2, 1]]).det() == -5)
check("5 step2 図2.1 の行列 2.5、det R(θ) = 1、det F = −1", M([[2, 1], [R(1, 2), R(3, 2)]]).det() == R(5, 2) and sp.simplify(Rm(th).det()) == 1 and M([[1, 0], [0, -1]]).det() == -1)
rr, ph = sp.symbols("r phi", positive=True)
check("5 式を読む 極座標のヤコビアン det(cos φ, −r sin φ; sin φ, r cos φ) = r", sp.simplify(M([[sp.cos(ph), -rr * sp.sin(ph)], [sp.sin(ph), rr * sp.cos(ph)]]).det()) == rr and M([[sp.cos(ph), -rr * sp.sin(ph)], [sp.sin(ph), rr * sp.cos(ph)]]) == M([rr * sp.cos(ph), rr * sp.sin(ph)]).jacobian([rr, ph]))
six = a11 * a22 * a33 + a12 * a23 * a31 + a13 * a21 * a32 - a13 * a22 * a31 - a12 * a21 * a33 - a11 * a23 * a32
check("5 3行3列の定義：6項 = a1·(a2 × a3) = sympy の det、展開の形とも一致", sp.expand(six - G3.det()) == 0 and sp.expand(six - c1v.dot(c2v.cross(c3v))) == 0 and sp.expand(six - (a11 * (a22 * a33 - a23 * a32) - a12 * (a21 * a33 - a23 * a31) + a13 * (a21 * a32 - a22 * a31))) == 0)
Ax_, Ay_, Az_, Bx_, By_, Bz_, Cx_, Cy_, Cz_ = a11, a21, a31, a12, a22, a32, a13, a23, a33
v04six = Ax_ * By_ * Cz_ - Ax_ * Bz_ * Cy_ + Ay_ * Bz_ * Cx_ - Ay_ * Bx_ * Cz_ + Az_ * Bx_ * Cy_ - Az_ * By_ * Cx_
check("5 step3 第4巻の6項の式（A = a1、B = a2、C = a3）を並べかえると定義の式", sp.expand(v04six - six) == 0)
kq = sp.symbols("k")
swap23 = M.hstack(c1v, c3v, c2v); add12 = M.hstack(c1v + kq * c2v, c2v, c3v); sc = M.hstack(kq * c1v, c2v, c3v)
check("5 step4 列の入れかえで −1 倍、c 倍で c 倍、列に別の列の k 倍を足しても不変", sp.expand(swap23.det() + G3.det()) == 0 and sp.expand(sc.det() - kq * G3.det()) == 0 and sp.expand(add12.det() - G3.det()) == 0 and sp.expand(M.hstack(c2v, c1v, c3v).det() + G3.det()) == 0)
check("5 step5 det A^T = det A（3行3列・記号のまま）", sp.expand(G3.T.det() - G3.det()) == 0)
check("5 step6 上三角の行列式 = 対角の積", sp.expand(M([[a11, a12, a13], [0, a22, a23], [0, 0, a33]]).det() - a11 * a22 * a33) == 0)
A5 = M([[0, 1, 2], [1, 0, 1], [2, 1, 0]])
st1 = M([A5.row(1), A5.row(0), A5.row(2)]); st2 = M([st1.row(0), st1.row(1), st1.row(2) - 2 * st1.row(0)]); st3 = M([st2.row(0), st2.row(1), st2.row(2) - st2.row(1)])
check("5 例題 途中の表と det A = 4（入れかえ1回、対角の積 −4）、0 でない2つの項 2 + 2", st1 == M([[1, 0, 1], [0, 1, 2], [2, 1, 0]]) and st2 == M([[1, 0, 1], [0, 1, 2], [0, 1, -2]]) and st3 == M([[1, 0, 1], [0, 1, 2], [0, 0, -4]]) and A5.det() == 4 and A5[0, 1] * A5[1, 2] * A5[2, 0] == 2 and A5[0, 2] * A5[1, 0] * A5[2, 1] == 2)
Bg = M(3, 3, sp.symbols("b0:9"))
check("5 定理 det(AB) = det A det B（3行3列・記号のまま）、det(cA) = c^n det A", sp.expand((G3 * Bg).det() - G3.det() * Bg.det()) == 0 and sp.expand((kq * G3).det() - kq**3 * G3.det()) == 0 and (2 * sp.eye(2)).det() == 4)
check("5.1 10 と 0（2列目 = −2 × 1列目）", M([[3, 1], [2, 4]]).det() == 10 and M([[2, -4], [-1, 2]]).det() == 0 and M([-4, 2]) == -2 * M([2, -1]))
check("5.2 (1) 0（5 − 4 − 1）、(2) 1（12 + 3 + 3 − 2 − 6 − 9）", M([[1, 0, 2], [0, 1, 1], [2, 1, 5]]).det() == 0 and M([[1, 1, 1], [1, 2, 3], [1, 3, 6]]).det() == 1 and 12 + 3 + 3 - 2 - 6 - 9 == 1 and 5 - 4 - 1 == 0)
check("5.3 det(r v) = −5.0、面積速度 2.5 m²/s、時計回り", M([[R(3), R(2)], [R(4), R(1)]]).det() == -5 and M([3, 4, 0]).cross(M([2, 1, 0]))[2] == -5)
ea, eb, ec, ed, ee, ef, eg, eh = sp.symbols("a b c d e f g h")
Pm = M([[ea, eb], [ec, ed]]); Qm = M([[ee, ef], [eg, eh]])
check("5.4 (1) det A = −2、det B = 1、det AB = det BA = −2", A1.det() == -2 and B1.det() == 1 and (A1 * B1).det() == -2 and (B1 * A1).det() == -2)
check("5.4 (2) PQ の成分、2つの積の展開、(ad − bc)(eh − fg)", Pm * Qm == M([[ea * ee + eb * eg, ea * ef + eb * eh], [ec * ee + ed * eg, ec * ef + ed * eh]]) and sp.expand((ea * ee + eb * eg) * (ec * ef + ed * eh) - (ea * ec * ee * ef + ea * ed * ee * eh + eb * ec * ef * eg + eb * ed * eg * eh)) == 0 and sp.expand((ea * ef + eb * eh) * (ec * ee + ed * eg) - (ea * ec * ee * ef + ea * ed * ef * eg + eb * ec * ee * eh + eb * ed * eg * eh)) == 0 and sp.expand((Pm * Qm).det() - (ea * ed - eb * ec) * (ee * eh - ef * eg)) == 0)

# ── 第6節 ─────────────────────────────────────────
check("6 step1 diag(1/2, 1) は diag(2, 1) の逆（左右どちらからでも）", M([[R(1, 2), 0], [0, 1]]) * M([[2, 0], [0, 1]]) == sp.eye(2) and M([[2, 0], [0, 1]]) * M([[R(1, 2), 0], [0, 1]]) == sp.eye(2))
check("6 step3 (a b; c d)(d −b; −c a) = (ad − bc) I（両順）、逆行列の公式", sp.expand(Pm * M([[ed, -eb], [-ec, ea]]) - (ea * ed - eb * ec) * sp.eye(2)) == sp.zeros(2, 2) and sp.expand(M([[ed, -eb], [-ec, ea]]) * Pm - (ea * ed - eb * ec) * sp.eye(2)) == sp.zeros(2, 2) and sp.simplify(Pm.inv() - M([[ed, -eb], [-ec, ea]]) / (ea * ed - eb * ec)) == sp.zeros(2, 2))
check("6 式を読む R(θ)^(-1) = R(−θ)、det A^(-1) = 1/det A", sp.simplify(Rm(th).inv() - Rm(-th)) == sp.zeros(2, 2) and sp.simplify(Pm.inv().det() - 1 / Pm.det()) == 0)
Ap = M([[1, 1], [0, R(4)]])
check("6 例題 板：A^(-1) = (1 −0.25; 0 0.25)、A^(-1) b = (550, 250)", Ap.inv() == M([[1, -R(1, 4)], [0, R(1, 4)]]) and Ap.inv() * M([800, 1000]) == M([550, 250]))
check("6 例題 3行3列：途中の表と A^(-1) = (1/2)(1 1 −1; −1 1 1; 1 −1 1)、A^(-1)(5, 1, 4) = (1, 0, 4)", M.hstack(E4, sp.eye(3)).rref()[0] == M.hstack(sp.eye(3), E4.inv()) and E4.inv() == R(1, 2) * M([[1, 1, -1], [-1, 1, 1], [1, -1, 1]]) and E4.inv() * M([5, 1, 4]) == M([1, 0, 4]) and (M.hstack(E4, sp.eye(3)).row(1) - M.hstack(E4, sp.eye(3)).row(0)) == M([[0, 1, -1, -1, 1, 0]]) and M([[0, 1, 1, 0, 0, 1]]) - M([[0, 1, -1, -1, 1, 0]]) == M([[0, 0, 2, 1, -1, 1]]))
Pq = M([[2, 1], [1, 3]]); Qq = M([[1, 2], [0, 1]])
check("6 step5 (AB)^(-1) = B^(-1)A^(-1)、(A^T)^(-1) = (A^(-1))^T（例で）、(SR)^(-1) = R^(-1)S^(-1)", (Pq * Qq).inv() == Qq.inv() * Pq.inv() and (Pq * Qq).inv() != Pq.inv() * Qq.inv() and Pq.T.inv() == Pq.inv().T and (S5 * R90).inv() == R90.inv() * S5.inv())
check("6 step6 x + y = 2、2x + 2y = 4 の係数の階数1", M([[1, 1], [2, 2]]).rank() == 1)
A61 = M([[3, 1], [5, 2]])
check("6.1 (1) A^(-1) = (2 −1; −5 3)、(2) (1, 1)、(3) det = 0", A61.det() == 1 and A61.inv() == M([[2, -1], [-5, 3]]) and A61.inv() * M([4, 7]) == M([1, 1]) and M([[2, 4], [1, 2]]).det() == 0)
A62 = M([[1, 1, 0], [0, 1, 1], [0, 0, 1]])
check("6.2 逆行列 (1 −1 1; 0 1 −1; 0 0 1) と途中の表", A62.inv() == M([[1, -1, 1], [0, 1, -1], [0, 0, 1]]) and M([[0, 1, 1, 0, 1, 0]]) - M([[0, 0, 1, 0, 0, 1]]) == M([[0, 1, 0, 0, 1, -1]]) and M([[1, 1, 0, 1, 0, 0]]) - M([[0, 1, 0, 0, 1, -1]]) == M([[1, 0, 0, 1, -1, 1]]))
r3_ = sp.sqrt(3); Wq_ = sp.symbols("W", positive=True)
A63 = M([[-r3_ / 2, R(1, 2)], [R(1, 2), r3_ / 2]])
check("6.3 det A = −1、A^(-1) = A、75° の直線について折り返す行列、T = (W/2, √3W/2)、W = 100 で (50, 50√3)", sp.simplify(A63.det() + 1) == 0 and sp.simplify(A63.inv() - A63) == sp.zeros(2, 2) and sp.simplify(A63 - M([[sp.cos(sp.pi * 5 / 6), sp.sin(sp.pi * 5 / 6)], [sp.sin(sp.pi * 5 / 6), -sp.cos(sp.pi * 5 / 6)]])) == sp.zeros(2, 2) and sp.simplify(A63 * M([0, Wq_]) - M([Wq_ / 2, r3_ * Wq_ / 2])) == sp.zeros(2, 1))
A64 = M([[1, 2, 1], [2, 4, 3], [1, 2, 2]])
check("6.4 (1) rank A = 2、c = 5 で rank [A|b] = 2、c = 6 で 3、途中の表 / (2) rank = 2", A64.rank() == 2 and M.hstack(A64, M([4, 9, 5])).rank() == 2 and M.hstack(A64, M([4, 9, 6])).rank() == 3 and M([[0, 0, 1, cq - 4]]) - M([[0, 0, 1, 1]]) == M([[0, 0, 0, cq - 5]]) and M([[1, 1, 1], [0, 1, 2]]).rank() == 2 and M([[1, 1, 1]]) - M([[0, 1, 2]]) == M([[1, 0, -1]]))

# ── 第7節 ─────────────────────────────────────────
t30 = sp.pi / 6
epar = M([sp.cos(t30), sp.sin(t30)]); eperp = M([-sp.sin(t30), sp.cos(t30)]); mg = M([0, R(-98, 10)])
check("7 例題 斜面：正規直交、成分 −4.9 と −8.5、4.9² + 8.5² ≈ 96 ≈ 9.8²", sp.simplify(epar.dot(epar) - 1) == 0 and sp.simplify(eperp.dot(eperp) - 1) == 0 and sp.simplify(epar.dot(eperp)) == 0 and mg.dot(epar) == R(-49, 10) and abs(float(mg.dot(eperp)) + 8.5) < 0.05 and round(4.9**2 + 8.5**2) == 96 and round(9.8**2) == 96)
e1g = M([1, 1, 0]) / sp.sqrt(2)
u2g = M([1, 0, 1]) - e1g.dot(M([1, 0, 1])) * e1g
e2g = u2g / sp.sqrt(u2g.dot(u2g))
u3g = M([0, 1, 1]) - e1g.dot(M([0, 1, 1])) * e1g - e2g.dot(M([0, 1, 1])) * e2g
e3g = u3g / sp.sqrt(u3g.dot(u3g))
check("7 例題 直交化：u2 = (1/2, −1/2, 1)、|u2|² = 3/2、e2 = (1, −1, 2)/√6、u3 = (−2/3, 2/3, 2/3)、e3 = (−1, 1, 1)/√3、正規直交", sp.simplify(u2g - M([R(1, 2), R(-1, 2), 1])) == sp.zeros(3, 1) and sp.simplify(u2g.dot(u2g) - R(3, 2)) == 0 and sp.simplify(e2g - M([1, -1, 2]) / sp.sqrt(6)) == sp.zeros(3, 1) and sp.simplify(u3g - M([R(-2, 3), R(2, 3), R(2, 3)])) == sp.zeros(3, 1) and sp.simplify(e3g - M([-1, 1, 1]) / sp.sqrt(3)) == sp.zeros(3, 1) and sp.simplify(M.hstack(e1g, e2g, e3g).T * M.hstack(e1g, e2g, e3g) - sp.eye(3)) == sp.zeros(3, 3) and sp.simplify(e2g.dot(M([0, 1, 1])) - 1 / sp.sqrt(6)) == 0)
check("7 誤解 w1·x = 4、c1 = 4/2 = 2", M([1, 1]).dot(M([3, 1])) == 4 and R(4, 2) == 2)
m1s, m2s = sp.symbols("m1 m2", positive=True)
check("7.1 (2) (0,1) で −1、(1,1) で 0", 0 * 0 - 1 * 1 == -1 and 1 * 1 - 1 * 1 == 0)
e71 = M([R(3, 5), R(4, 5)]); e72 = M([R(-4, 5), R(3, 5)])
check("7.2 正規直交、成分 (2, −1)、|x|² = 5", e71.dot(e71) == 1 and e72.dot(e72) == 1 and e71.dot(e72) == 0 and e71.dot(M([2, 1])) == 2 and e72.dot(M([2, 1])) == -1 and 2 * e71 - e72 == M([2, 1]))
e1h = M([1, 1, 1]) / sp.sqrt(3); u2h = M([1, 2, 3]) - e1h.dot(M([1, 2, 3])) * e1h
check("7.3 e1·v2 = 2√3、u2 = (−1, 0, 1)、e2 = (−1, 0, 1)/√2", sp.simplify(e1h.dot(M([1, 2, 3])) - 2 * sp.sqrt(3)) == 0 and sp.simplify(u2h - M([-1, 0, 1])) == sp.zeros(3, 1))
ipm = lambda u, w: 1 * u[0] * w[0] + 2 * u[1] * w[1]
aa, bb = sp.symbols("a b")
vv = aa * M([1, 1]) + bb * M([2, -1])
check("7.4 質量をかけた内積で直交（ふつうは 1）、⟨w1,w1⟩ = 3、⟨w2,w2⟩ = 6、K = 1.5a² + 3b²、重心が動かない", ipm(M([1, 1]), M([2, -1])) == 0 and M([1, 1]).dot(M([2, -1])) == 1 and ipm(M([1, 1]), M([1, 1])) == 3 and ipm(M([2, -1]), M([2, -1])) == 6 and sp.expand(ipm(vv, vv) / 2 - (R(3, 2) * aa**2 + 3 * bb**2)) == 0 and 1 * 2 + 2 * (-1) == 0)

# ── 第8節 ─────────────────────────────────────────
P8 = M([[1, 1], [1, -1]])
check("8 例題 P^(-1) = (1/2)(1 1; 1 −1)、x′ = (2, 1)、誤解の Px = (4, 2)", P8.inv() == R(1, 2) * M([[1, 1], [1, -1]]) and P8.det() == -2 and P8.inv() * M([3, 1]) == M([2, 1]) and P8 * M([3, 1]) == M([4, 2]))
K8 = M([[2, -1], [-1, 2]])
x1f, x2f = sp.Function("x1"), sp.Function("x2")
kk, mm = sp.symbols("k m", positive=True)
check("8 例題 運動方程式の行列 K = (2 −1; −1 2)、P^(-1) K P = diag(1, 3)、ω = √(k/m)、√(3k/m)", sp.expand(-kk * x1f(ts) + kk * (x2f(ts) - x1f(ts)) - (-kk * (K8 * M([x1f(ts), x2f(ts)]))[0])) == 0 and sp.expand(-kk * x2f(ts) - kk * (x2f(ts) - x1f(ts)) - (-kk * (K8 * M([x1f(ts), x2f(ts)]))[1])) == 0 and P8.inv() * K8 * P8 == M([[1, 0], [0, 3]]) and K8 * P8 == M([[1, 3], [1, -3]]))
check("8 step3 正規直交な列なら P^T P = I（回転で）", sp.simplify(Rm(th).T * Rm(th) - sp.eye(2)) == sp.zeros(2, 2))
Qs = M(2, 2, sp.symbols("q0:4"))
check("8 step4 (Qx)·(Qy) = x^T Q^T Q y、det Q = ±1（例：R(θ) は 1、6.3 の行列は −1）", sp.simplify(Rm(th).det()) == 1 and sp.simplify(A63.det()) == -1 and sp.simplify((Rm(th) * M([x_, y_])).dot(Rm(th) * M([xs, ys])) - M([x_, y_]).dot(M([xs, ys]))) == 0)
r81 = M([R(2), R(5, 2)])
check("8 step5・図8.2 x′ = R(θ)^T x = R(−θ)x（θ = 30° で r = (2.0, 2.5) → (2.98, 1.17)）", sp.simplify(Rm(th).T - Rm(-th)) == sp.zeros(2, 2) and abs(float((Rm(sp.pi / 6).T * r81)[0]) - 2.982) < 0.002 and abs(float((Rm(sp.pi / 6).T * r81)[1]) - 1.165) < 0.002)
P81 = M([[2, 1], [1, 1]])
check("8.1 P^(-1) = (1 −1; −1 2)、x′ = (2, 1)、2f1 + f2 = (5, 3)", P81.inv() == M([[1, -1], [-1, 2]]) and P81.inv() * M([5, 3]) == M([2, 1]) and 2 * M([2, 1]) + M([1, 1]) == M([5, 3]))
A82 = M([[4, 1], [2, 3]]); P82 = M([[1, 1], [1, -2]])
check("8.2 det P = −3、P^(-1) = (1/3)(2 1; 1 −1)、AP = (5 2; 5 −4)、A′ = diag(5, 2)", P82.det() == -3 and P82.inv() == R(1, 3) * M([[2, 1], [1, -1]]) and A82 * P82 == M([[5, 2], [5, -4]]) and P82.inv() * A82 * P82 == M([[5, 0], [0, 2]]) and A82 * M([1, 1]) == M([5, 5]) and A82 * M([1, -2]) == M([2, -4]))
Q83 = R(1, 3) * M([[1, 2, 2], [2, 1, -2], [2, -2, 1]])
nn = M([1, -1, -1]) / sp.sqrt(3)
check("8.3 Q^T Q = I、Q^(-1) = Q、det Q = −1（6項で −27）、|Qx|² = 3、Q = I − 2nn^T", Q83.T * Q83 == sp.eye(3) and Q83.inv() == Q83 and Q83.det() == -1 and (3 * Q83).det() == -27 and Q83 * M([1, 1, 1]) == M([5, 1, 1]) / 3 and (Q83 * M([1, 1, 1])).dot(Q83 * M([1, 1, 1])) == 3 and sp.simplify(sp.eye(3) - 2 * nn * nn.T - Q83) == sp.zeros(3, 3))
F84 = Rm(sp.pi / 6).T * M([10, 0])
check("8.4 P = R(30°)、P^T F = (10 cos 30°, −10 sin 30°) ≈ (8.7, −5.0)、8.7² + 5.0² ≈ 100", abs(float(F84[0]) - 8.66) < 0.01 and F84[1] == -5 and abs(8.7**2 + 5.0**2 - 100) < 1 and sp.simplify(F84.dot(F84) - 100) == 0)

# ── 第9節 ─────────────────────────────────────────
I_ = sp.I
def herm(z, w):
    return sp.expand(sum(sp.conjugate(a) * b for a, b in zip(z, w)))
wt = sp.symbols("tau", real=True)
def traj(Ax, Ay):
    return (sp.re(sp.expand(Ax * sp.exp(-I_ * wt))), sp.re(sp.expand(Ay * sp.exp(-I_ * wt))))
tr1 = traj(1, I_); tr2 = traj(1, -I_); tr0 = traj(1, 1)
check("9 step1・図9.1 (1, i) → (cos, sin) 反時計回り、(1, −i) → (cos, −sin)、(1, 1) → 直線", sp.simplify(tr1[0] - sp.cos(wt)) == 0 and sp.simplify(tr1[1] - sp.sin(wt)) == 0 and sp.simplify(tr2[1] + sp.sin(wt)) == 0 and sp.simplify(tr0[0] - tr0[1]) == 0)
check("9 step2 (1, i) の z·z = 0、(i, 0) で −1、共役をとると 2", sp.expand(1 + I_**2) == 0 and sp.expand(I_ * I_) == -1 and herm([1, I_], [1, I_]) == 2)
ep = M([1, I_]) / sp.sqrt(2); em = M([1, -I_]) / sp.sqrt(2)
check("9 例題 ⟨(1,i),(1,−i)⟩ = 0、e± は正規直交、(1,0) の成分 1/√2 ずつ、(e+ + e−)/√2 = (1, 0)", herm([1, I_], [1, -I_]) == 0 and sp.simplify(herm(ep, ep) - 1) == 0 and sp.simplify(herm(em, em) - 1) == 0 and sp.simplify(herm(ep, [1, 0]) - 1 / sp.sqrt(2)) == 0 and sp.simplify(herm(em, [1, 0]) - 1 / sp.sqrt(2)) == 0 and sp.simplify((ep + em) / sp.sqrt(2) - M([1, 0])) == sp.zeros(2, 1))
zc = M(sp.symbols("z1 z2")); wc = M(sp.symbols("w1 w2")); Ac = M(2, 2, sp.symbols("c0:4"))
check("9 step3 ⟨z, Aw⟩ = ⟨A†z, w⟩、(AB)† = B†A†（記号のまま）", sp.expand(herm(zc, Ac * wc) - herm(Ac.H * zc, wc)) == 0 and sp.expand((Ac * Pm).H - Pm.H * Ac.H) == sp.zeros(2, 2))
U9 = M([[1, 1], [I_, -I_]]) / sp.sqrt(2)
check("9 例題 U = (1/√2)(1 1; i −i)：U† = (1/√2)(1 −i; 1 i)、U†U = I、U†(1, 0) = (1, 1)/√2、|det U| = 1", sp.simplify(U9.H - M([[1, -I_], [1, I_]]) / sp.sqrt(2)) == sp.zeros(2, 2) and sp.simplify(U9.H * U9 - sp.eye(2)) == sp.zeros(2, 2) and sp.simplify(U9.H * M([1, 0]) - M([1, 1]) / sp.sqrt(2)) == sp.zeros(2, 1) and sp.simplify(sp.Abs(U9.det()) - 1) == 0)
check("9 誤解 ⟨(1,0),(i,0)⟩ = i、入れかえると −i", herm([1, 0], [I_, 0]) == I_ and herm([I_, 0], [1, 0]) == -I_)
z91 = [1 + I_, 2]; w91 = [I_, 1 - I_]
check("9.1 ⟨z,w⟩ = 3 − i、⟨w,z⟩ = 3 + i、|z|² = 6、|w|² = 3", herm(z91, w91) == 3 - I_ and herm(w91, z91) == 3 + I_ and herm(z91, z91) == 6 and herm(w91, w91) == 3)
A92 = M([[1, I_], [2 - I_, 3 * I_]])
check("9.2 A† = (1 2+i; −i −3i)、⟨z, Aw⟩ = ⟨A†z, w⟩ = i（z = (1,0)、w = (0,1)）", A92.H == M([[1, 2 + I_], [-I_, -3 * I_]]) and herm([1, 0], A92 * M([0, 1])) == I_ and herm(A92.H * M([1, 0]), [0, 1]) == I_)
U93 = M([[1, I_], [I_, 1]]) / sp.sqrt(2)
check("9.3 U†U = I、U(1,0) = (1, i)/√2 で強さ 1/2 ずつ、UU = (0 i; i 0)、UU(1,0) = (0, i)", sp.simplify(U93.H * U93 - sp.eye(2)) == sp.zeros(2, 2) and sp.simplify(U93 * M([1, 0]) - M([1, I_]) / sp.sqrt(2)) == sp.zeros(2, 1) and sp.simplify(herm(U93 * M([1, 0]), U93 * M([1, 0])) - 1) == 0 and sp.simplify(U93 * U93 - M([[0, I_], [I_, 0]])) == sp.zeros(2, 2))
check("9.4 (1, −i) → (cos ωt, −sin ωt)、半径1、時計回り", sp.simplify(tr2[0] - sp.cos(wt)) == 0 and sp.simplify(tr2[0]**2 + tr2[1]**2 - 1) == 0)

# ── 第10節 ────────────────────────────────────────
xq, Lp = sp.symbols("x L", positive=True)
uu = sp.symbols("u", positive=True)
def ipf(f, g, a, b):
    return sp.simplify(sp.integrate(f * g, (xq, a, b)))
check("10 step2 ⟨1, x⟩ = 1/2（[0,1]）、x − 1/2 は 1 に直交", ipf(1, xq, 0, 1) == R(1, 2) and ipf(1, xq - R(1, 2), 0, 1) == 0)
def sn(n):
    return sp.sin(n * sp.pi * xq / Lp)
ok10 = all(ipf(sn(m), sn(n), 0, Lp) == (Lp / 2 if m == n else 0) for m in range(1, 5) for n in range(1, 5))
check("10 step3 ⟨s_m, s_n⟩ = (L/2) δ_mn（m, n = 1〜4）、積を和に直す式", ok10 and sp.simplify(sp.expand_trig(sp.sin(al) * sp.sin(be) - (sp.cos(al - be) - sp.cos(al + be)) / 2)) == 0)
check("10 式を読む s1 s2 は L/2 について点対称", sp.simplify((sn(1) * sn(2)).subs(xq, Lp - xq) + sn(1) * sn(2)) == 0)
f10 = 2 * sn(1) + R(1, 2) * sn(3)
check("10 例題 ⟨s3, f⟩ = L/4、b3 = 0.5、⟨s2, f⟩ = 0、|f|² = 2.125L", ipf(sn(3), f10, 0, Lp) == Lp / 4 and ipf(sn(2), f10, 0, Lp) == 0 and ipf(f10, f10, 0, Lp) == R(17, 8) * Lp)
check("10 困りどころ [0, L/2] では ⟨s1, s2⟩ = 2L/(3π)", sp.simplify(sp.integrate(sn(1) * sn(2), (xq, 0, Lp / 2)) - 2 * Lp / (3 * sp.pi)) == 0)
check("10.1 ⟨1,x⟩ = 1/2、|x|² = 1/3、c = 1/2、|x − 1/2|² = 1/12、√3(2x − 1) は大きさ1", ipf(xq, xq, 0, 1) == R(1, 3) and ipf(xq - R(1, 2), xq - R(1, 2), 0, 1) == R(1, 12) and ipf(sp.sqrt(3) * (2 * xq - 1), sp.sqrt(3) * (2 * xq - 1), 0, 1) == 1)
check("10.2 ⟨s1, s3⟩ = 0、|s3|² = L/2", ipf(sn(1), sn(3), 0, Lp) == 0 and ipf(sn(3), sn(3), 0, Lp) == Lp / 2)
xr = sp.symbols("xr", real=True)
def ipr(f, g):
    return sp.integrate(f * g, (xr, -1, 1))
check("10.3 ⟨1,x⟩ = 0、⟨1,1⟩ = 2、⟨x,x⟩ = ⟨1,x²⟩ = 2/3、⟨x,x²⟩ = 0、x² − 1/3 は 1 と x に直交", ipr(1, xr) == 0 and ipr(1, 1) == 2 and ipr(xr, xr) == R(2, 3) and ipr(1, xr**2) == R(2, 3) and ipr(xr, xr**2) == 0 and ipr(1, xr**2 - R(1, 3)) == 0 and ipr(xr, xr**2 - R(1, 3)) == 0)
fpar = xq * (Lp - xq)
b1 = sp.simplify(2 / Lp * sp.integrate(fpar * sn(1), (xq, 0, Lp)))
check("10.4 b2 = 0、∫u sin u = π、∫u² sin u = π² − 4、b1 = 8L²/π³ ≈ 0.258L²、32/π³ ≈ 1.03", ipf(fpar, sn(2), 0, Lp) == 0 and sp.integrate(uu * sp.sin(uu), (uu, 0, sp.pi)) == sp.pi and sp.simplify(sp.integrate(uu**2 * sp.sin(uu), (uu, 0, sp.pi)) - (sp.pi**2 - 4)) == 0 and sp.simplify(b1 - 8 * Lp**2 / sp.pi**3) == 0 and abs(8 / 3.141592653589793**3 - 0.258) < 0.0005 and abs(32 / 3.141592653589793**3 - 1.03) < 0.005 and sp.simplify((fpar).subs(xq, Lp * uu / sp.pi) - Lp**2 / sp.pi**2 * uu * (sp.pi - uu)) == 0)

# ── 入口テスト ─────────────────────────────────────
aT = M([1, 2, 2]); bT = M([2, -2, 1])
check("入口1 a·b = 0、|a| = 3、a × b = (6, 3, −6)、c·a/|a| = 1", aT.dot(bT) == 0 and sp.sqrt(aT.dot(aT)) == 3 and aT.cross(bT) == M([6, 3, -6]) and M([3, 0, 0]).dot(aT) / 3 == 1)
check("入口2 zw = 3 + i、|z|² = 2、i(1 + i) = −1 + i、加法定理", sp.expand((1 + I_) * (2 - I_)) == 3 + I_ and sp.expand((1 + I_) * (1 - I_)) == 2 and sp.expand(I_ * (1 + I_)) == -1 + I_ and sp.simplify(sp.expand(sp.expand_complex(sp.exp(I_ * al) * sp.exp(I_ * be))) - (sp.cos(al + be) + I_ * sp.sin(al + be)).expand(trig=True)) == 0)
check("入口3 (2, 1)、F2 = 65、F1 = 95", M([[2, 1], [1, -1]]).solve(M([5, 1])) == M([2, 1]) and M([[1, 1], [0, R(2)]]).solve(M([160, 130])) == M([95, 65]) and 100 * 1 + 60 * R(1, 2) == 130)
_r, _p = sp.symbols("r phi", positive=True)
_X = _r * sp.cos(_p); _Y = _r * sp.sin(_p)
check("入口4 ∫sin² = π/2、∫x e^x = 1、極座標の J = r", sp.integrate(sp.sin(xq)**2, (xq, 0, sp.pi)) == sp.pi / 2 and sp.integrate(xq * sp.exp(xq), (xq, 0, 1)) == 1 and sp.simplify(sp.diff(_X, _r) * sp.diff(_Y, _p) - sp.diff(_X, _p) * sp.diff(_Y, _r) - _r) == 0)
C1s, C2s, aq_, bq_ = sp.symbols("C1 C2 a b")
x1s, x2s = sp.Function("x1")(ts), sp.Function("x2")(ts)
lin = lambda x: x.diff(ts, 2) + aq_ * x.diff(ts) + bq_ * x
check("入口5 x'' = −9x の解、重ね合わせ、Re[2i e^{−iωt}] = 2 sin ωt", sp.simplify(sp.diff(C1s * sp.cos(3 * ts) + C2s * sp.sin(3 * ts), ts, 2) + 9 * (C1s * sp.cos(3 * ts) + C2s * sp.sin(3 * ts))) == 0 and sp.expand(lin(C1s * x1s + C2s * x2s) - C1s * lin(x1s) - C2s * lin(x2s)) == 0 and sp.simplify(sp.re(sp.expand(2 * I_ * sp.exp(-I_ * wt))) - 2 * sp.sin(wt)) == 0)

# ── 到達テスト ─────────────────────────────────────
T1 = M([[1, 2, 1, 4], [2, 1, 1, 3], [1, 1, 2, 5]])
s1_ = M([T1.row(0), T1.row(1) - 2 * T1.row(0), T1.row(2) - T1.row(0)])
s2_ = M([s1_.row(0), -s1_.row(2), s1_.row(1)])
s3_ = M([s2_.row(0) - 2 * s2_.row(1), s2_.row(1), s2_.row(2) + 3 * s2_.row(1)])
check("到達1 (1) 途中の表と解 (0, 1, 2)", s1_ == M([[1, 2, 1, 4], [0, -3, -1, -5], [0, -1, 1, 1]]) and s2_ == M([[1, 2, 1, 4], [0, 1, -1, -1], [0, -3, -1, -5]]) and s3_ == M([[1, 0, 3, 6], [0, 1, -1, -1], [0, 0, -4, -8]]) and T1.rref()[0] == M([[1, 0, 0, 0], [0, 1, 0, 1], [0, 0, 1, 2]]))
kT = sp.symbols("k")
A1T = M([[1, 1, 1], [1, 2, 3], [2, 3, 4]])
check("到達1 (2) rank A = 2、k = 3 で解あり、(s, 1 − 2s, s)、途中の行 [0 0 0 | k − 3]", A1T.rank() == 2 and M.hstack(A1T, M([1, 2, 3])).rank() == 2 and M.hstack(A1T, M([1, 2, 4])).rank() == 3 and sp.expand(A1T * M([sq, 1 - 2 * sq, sq]) - M([1, 2, 3])) == sp.zeros(3, 1) and (M([[2, 3, 4, kT]]) - 2 * M([[1, 1, 1, 1]])) - (M([[1, 2, 3, 2]]) - M([[1, 1, 1, 1]])) == M([[0, 0, 0, kT - 3]]))
A2T = M([[2, 1], [1, 2]])
check("到達2 det = 3、A R(90°) = (1 −2; 2 −1)、R(90°) A = (−1 −2; 2 1)、det(A R(θ)) = 3", A2T.det() == 3 and A2T * R90 == M([[1, -2], [2, -1]]) and R90 * A2T == M([[-1, -2], [2, 1]]) and sp.simplify((A2T * Rm(th)).det()) == 3)
c1p, c2p = sp.symbols("c1p c2p")
check("到達3 (2) b(x − 1) + c(x² − 1) = p（a = −b − c）、(3) −(1,1,0) + (1,0,1) + (0,1,−1) = 0、rank 2", sp.expand(bb * (xs - 1) + cq * (xs**2 - 1) - ((-bb - cq) + bb * xs + cq * xs**2)) == 0 and -M([1, 1, 0]) + M([1, 0, 1]) + M([0, 1, -1]) == sp.zeros(3, 1) and M([[1, 1, 0], [1, 0, 1], [0, 1, -1]]).rank() == 2 and M([[1, 1, 0], [1, 0, 1], [0, 1, -1]]).rref()[0] == M([[1, 0, 1], [0, 1, -1], [0, 0, 0]]))
A4T = M([[2, 1, 0], [1, 2, 1], [0, 1, 2]])
check("到達4 det = 4、A^(-1) = (1/4)(3 −2 1; −2 4 −2; 1 −2 3)、x = (1, −1, 1)、det(2A) = 32、det A^(-1) = 1/4、途中の表", A4T.det() == 4 and A4T.inv() == R(1, 4) * M([[3, -2, 1], [-2, 4, -2], [1, -2, 3]]) and A4T.inv() * M([1, 0, 1]) == M([1, -1, 1]) and (2 * A4T).det() == 32 and A4T.inv().det() == R(1, 4) and M([[1, 2, 1, 0, 1, 0]]) * 0 + (M([[2, 1, 0, 1, 0, 0]]) - 2 * M([[1, 2, 1, 0, 1, 0]])) == M([[0, -3, -2, 1, -2, 0]]) and M([[1, 2, 1, 0, 1, 0]]) - 2 * M([[0, 1, 2, 0, 0, 1]]) == M([[1, 0, -3, 0, 1, -2]]) and M([[0, -3, -2, 1, -2, 0]]) + 3 * M([[0, 1, 2, 0, 0, 1]]) == M([[0, 0, 4, 1, -2, 3]]))
e1T = M([1, 0, 1]) / sp.sqrt(2); u2T = M([1, 1, 0]) - e1T.dot(M([1, 1, 0])) * e1T; e2T = u2T / sp.sqrt(u2T.dot(u2T)); e3T = M([-1, 1, 1]) / sp.sqrt(3); xT = M([1, 2, 3])
check("到達5 u2 = (1/2, 1, −1/2)、e2 = (1, 2, −1)/√6、正規直交、成分 (2√2, 2/√6, 4/√3)、2乗の和 14", sp.simplify(u2T - M([R(1, 2), 1, R(-1, 2)])) == sp.zeros(3, 1) and sp.simplify(e2T - M([1, 2, -1]) / sp.sqrt(6)) == sp.zeros(3, 1) and sp.simplify(M.hstack(e1T, e2T, e3T).T * M.hstack(e1T, e2T, e3T) - sp.eye(3)) == sp.zeros(3, 3) and sp.simplify(e1T.dot(xT) - 2 * sp.sqrt(2)) == 0 and sp.simplify(e2T.dot(xT) - 2 / sp.sqrt(6)) == 0 and sp.simplify(e3T.dot(xT) - 4 / sp.sqrt(3)) == 0 and sp.simplify((e1T.dot(xT))**2 + (e2T.dot(xT))**2 + (e3T.dot(xT))**2 - 14) == 0)
K6 = M([[3, -1], [-1, 3]])
x6a, x6b = sp.Function("xa")(ts), sp.Function("xb")(ts)
a6 = sp.symbols("a6")
w1_, w2_ = sp.sqrt(2 * kk / mm), 2 * sp.sqrt(kk / mm)
X6 = M([a6 / 2 * (sp.cos(w1_ * ts) + sp.cos(w2_ * ts)), a6 / 2 * (sp.cos(w1_ * ts) - sp.cos(w2_ * ts))])
check("到達6 K = (3 −1; −1 3)、KP = (2 4; 2 −4)、P^(-1)KP = diag(2, 4)、P/√2 は直交、x(t) は運動方程式と初めの条件を満たす", sp.expand(-2 * kk * x6a + kk * (x6b - x6a) - (-kk * (K6 * M([x6a, x6b]))[0])) == 0 and sp.expand(-2 * kk * x6b - kk * (x6b - x6a) - (-kk * (K6 * M([x6a, x6b]))[1])) == 0 and K6 * P8 == M([[2, 4], [2, -4]]) and P8.inv() * K6 * P8 == M([[2, 0], [0, 4]]) and (P8 / sp.sqrt(2)).T * (P8 / sp.sqrt(2)) == sp.eye(2) and sp.simplify(mm * X6.diff(ts, 2) + kk * K6 * X6) == sp.zeros(2, 1) and X6.subs(ts, 0) == M([a6, 0]) and X6.diff(ts).subs(ts, 0) == sp.zeros(2, 1))
U7 = M([[1, -I_], [-I_, 1]]) / sp.sqrt(2)
check("到達7 (1) ⟨z, w⟩ = 0、|z|² = 2、(2) U†U = I、|U(1,0)| = 1", herm([1, I_], [I_, 1]) == 0 and herm([1, I_], [1, I_]) == 2 and sp.simplify(U7.H * U7 - sp.eye(2)) == sp.zeros(2, 2) and sp.simplify(herm(U7 * M([1, 0]), U7 * M([1, 0])) - 1) == 0)
f7 = sp.sin(xq) * sp.cos(xq)
check("到達7 (3)(4) ⟨sin x, sin 2x⟩ = 0、|sin x|² = |sin 2x|² = π/2、b1 = 0、b2 = 1/2、⟨sin 2x, f⟩ = π/4", ipf(sp.sin(xq), sp.sin(2 * xq), 0, sp.pi) == 0 and ipf(sp.sin(xq), sp.sin(xq), 0, sp.pi) == sp.pi / 2 and ipf(sp.sin(2 * xq), sp.sin(2 * xq), 0, sp.pi) == sp.pi / 2 and ipf(sp.sin(xq), f7, 0, sp.pi) == 0 and ipf(sp.sin(2 * xq), f7, 0, sp.pi) == sp.pi / 4 and sp.simplify(f7 - sp.sin(2 * xq) / 2) == 0)

F8 = M([[1, 1], [0, R(2)]]).solve(M([160, 300]))
x81, x82, y81, y82 = sp.symbols("x81 x82 y81 y82", real=True)
ip8 = lambda a, b: 2 * a[0] * b[0] + a[0] * b[1] + a[1] * b[0] + a[1] * b[1]
check("到達8 (1) 160 と 300（= 180 + 120）、F1 = 10、F2 = 150、(2) 対称、2x1² + 2x1x2 + x2² = x1² + (x1 + x2)²、行列は正定値", F8 == M([10, 150]) and 120 * R(3, 2) + 40 * 3 == 300 and sp.expand(ip8((x81, x82), (y81, y82)) - ip8((y81, y82), (x81, x82))) == 0 and sp.expand(ip8((x81, x82), (x81, x82)) - (x81**2 + (x81 + x82)**2)) == 0 and all(e > 0 for e in M([[2, 1], [1, 1]]).eigenvals()))

# ── 審査のあとに足した検算（役7） ──────────────────────
import random
random.seed(8)
# 第1節：解の数の判定（式が未知数より多いとき・少ないとき）
check("審査 1 式が多い例 x + y = 2、x − y = 0、2x + 2y = 4：0 = 0 の行が出ても解はただ1つ (1, 1)", M([[1, 1, 2], [1, -1, 0], [2, 2, 4]]).rref()[0] == M([[1, 0, 1], [0, 1, 1], [0, 0, 0]]))
check("審査 1 式が少ない例（未知数3、式2）：1を作れない列があり、解は無数", M([[1, 1, 1, 3], [1, -1, 2, 1]]).rref()[1] == (0, 1))
# 3本脚・4本脚の机：つり合いの式は3つ（鉛直の力、2つの軸のまわりのトルク）
legs3 = M([[1, 1, 1], [0, 1, 0], [0, 0, 1]])
legs4 = M([[1, 1, 1, 1], [0, 1, 1, 0], [0, 0, 1, 1]])
check("審査 1 3本脚の机は係数行列の階数3 = 未知数3（力が決まる）、4本脚は階数3 < 未知数4（決まらない）", legs3.rank() == 3 and legs4.rank() == 3 and legs4.shape[1] == 4)
check("審査 1 図1.2 の糸の力の比 T1 : T2 = 1 : √3", sp.simplify(T[1] / T[0] - sp.sqrt(3)) == 0)
# 第2節：積の転置、回転の転置
_A = M(3, 3, sp.symbols("a0:9")); _B = M(3, 3, sp.symbols("b0:9")); _C = M(3, 3, sp.symbols("c0:9"))
check("審査 2 (AB)^T = B^T A^T（3行3列の文字で）", sp.expand((_A * _B).T - _B.T * _A.T) == sp.zeros(3, 3))
_w = sp.symbols("w", real=True)
Rw = lambda a: M([[sp.cos(a), -sp.sin(a)], [sp.sin(a), sp.cos(a)]])
check("審査 2 R(−ωt) = R(ωt)^T、R^T R = I", sp.simplify(Rw(-_w) - Rw(_w).T) == sp.zeros(2, 2) and sp.simplify(Rw(_w).T * Rw(_w) - sp.eye(2)) == sp.zeros(2, 2))
# 第5節：行列式の符号と向き（右手系なら正）
okdet = True
for _ in range(300):
    cols = [M([random.randint(-5, 5) for _ in range(3)]) for _ in range(3)]
    D = sp.Matrix.hstack(*cols).det()
    if D != 0:
        okdet &= ((D > 0) == (cols[0].cross(cols[1]).dot(cols[2]) > 0))
check("審査 5 3行3列の行列式の符号 = (a1 × a2)·a3 の符号（無作為 300 個）", okdet)
check("審査 5 列を入れかえると符号が変わる（3行3列の文字で）", sp.expand(sp.Matrix.hstack(_A.col(1), _A.col(0), _A.col(2)).det() + _A.det()) == 0)
# 第6節：かっこの付けかえ、積の逆行列
check("審査 6 (AB)C = A(BC)（3行3列の文字で）", sp.expand((_A * _B) * _C - _A * (_B * _C)) == sp.zeros(3, 3))
_P = M([[2, 1], [1, 1]]); _Q = M([[1, 2], [0, 1]])
check("審査 6 (PQ)^{-1} = Q^{-1}P^{-1} で、P^{-1}Q^{-1} とは一般に違う", (_P * _Q).inv() == _Q.inv() * _P.inv() and (_P * _Q).inv() != _P.inv() * _Q.inv())
# 第7節：右側の線形性
_x, _y, _z = (M(sp.symbols(f"{c}1:4")) for c in "xyz")
_a, _b = sp.symbols("alpha beta")
check("審査 7 ⟨z, ax + by⟩ = a⟨z, x⟩ + b⟨z, y⟩（入れかえと左側の決まりから）", sp.expand(_z.dot(_a * _x + _b * _y) - (_a * _z.dot(_x) + _b * _z.dot(_y))) == 0)
check("審査 7 グラム-シュミットの例：(1,0,1) − (1/√2)(1/√2)(1,1,0) = (1/2, −1/2, 1)", sp.simplify(M([1, 0, 1]) - (1 / sp.sqrt(2)) * (1 / sp.sqrt(2)) * M([1, 1, 0]) - M([R(1, 2), -R(1, 2), 1])) == sp.zeros(3, 1) and M([1, 2, 3]) - 2 * sp.sqrt(3) * (1 / sp.sqrt(3)) * M([1, 1, 1]) == M([-1, 0, 1]))
# 第8節：例題の角振動数を運動方程式で
_m, _k = sp.symbols("m k", positive=True)
_K = _k * M([[2, -1], [-1, 2]])
_t = sp.symbols("t", real=True)
okmode = all(sp.simplify(_m * sp.diff(v * sp.cos(sp.sqrt(lv) * _t), _t, 2) + _K * v * sp.cos(sp.sqrt(lv) * _t)) == sp.zeros(2, 1) for v, lv in ((M([1, 1]), _k / _m), (M([1, -1]), 3 * _k / _m)))
check("審査 8 (1,1)cos(√(k/m) t)、(1,−1)cos(√(3k/m) t) は m x'' = −Kx を満たす", okmode)
# 第9節：エルミート共役と行列式、ユニタリ行列
okU = True
for _ in range(20):
    Z = M(2, 2, [complex(random.randint(-3, 3), random.randint(-3, 3)) for _ in range(4)])
    okU &= abs(complex(Z.H.det()) - complex(Z.det()).conjugate()) < 1e-9
check("審査 9 det(A^†) = conj(det A)（無作為の複素2行2列）", okU)
_U = M([[3, 4 * sp.I], [4 * sp.I, 3]]) / 5
check("審査 9 到達テスト7(2) の U：U^†U = I、UU^† = I、|det U| = 1", sp.simplify(_U.H * _U - sp.eye(2)) == sp.zeros(2, 2) and sp.simplify(_U * _U.H - sp.eye(2)) == sp.zeros(2, 2) and sp.simplify(sp.Abs(_U.det())) == 1)
check("審査 9 (1, i) の y の振動は x より 1/4 周期おくれる：Re[i e^{−iωt}] = sin ωt = cos(ωt − π/2)", sp.simplify(sp.re(sp.expand_complex(sp.I * sp.exp(-sp.I * _w * _t))) - sp.sin(_w * _t)) == 0)
# 第10節・到達テスト7(3)
_xx = sp.symbols("x", real=True)
check("審査 10 到達7(3) ⟨sin x, sin 2x⟩ = 0、⟨sin x, sin x⟩ = π/2（0 ≤ x ≤ π）", sp.integrate(sp.sin(_xx) * sp.sin(2 * _xx), (_xx, 0, sp.pi)) == 0 and sp.integrate(sp.sin(_xx)**2, (_xx, 0, sp.pi)) == sp.pi / 2)

print("すべて OK" if ok_all else "NG があります")
