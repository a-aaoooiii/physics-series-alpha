#!/usr/bin/env python3
"""第9巻「線形代数Ⅱ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy で計算して確かめる。
使い方: python3 -B ja/volumes/v09/checks/check_v09.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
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


lam = sp.symbols("lambda")
I_ = sp.I
def charpoly(A):
    return sp.expand((A - lam * sp.eye(A.shape[0])).det())
def is_eig(A, v, l):
    return sp.simplify(A * v - l * v) == sp.zeros(A.shape[0], 1) and v != sp.zeros(A.shape[0], 1)

# ── 第1節 ─────────────────────────────────────────
A1 = M([[2, 1], [1, 2]])
check("1 step1 A(1,0) = (2,1)、A(1,1) = 3(1,1)、A(1,−1) = (1,−1)", A1 * M([1, 0]) == M([2, 1]) and is_eig(A1, M([1, 1]), 3) and is_eig(A1, M([1, -1]), 1))
a_, b_, c_, d_ = sp.symbols("a b c d")
check("1 式を読む 2行2列の固有多項式 λ² − (a + d)λ + (ad − bc)、det(I − λI) = (1 − λ)^3", sp.expand(charpoly(M([[a_, b_], [c_, d_]])) - (lam**2 - (a_ + d_) * lam + (a_ * d_ - b_ * c_))) == 0 and sp.expand(charpoly(sp.eye(3)) - (1 - lam)**3) == 0)
check("1 step3・図1.2 (2 − λ)² − 1 = λ² − 4λ + 3 = (λ − 1)(λ − 3)", sp.expand(charpoly(A1) - (lam**2 - 4 * lam + 3)) == 0 and sp.factor(charpoly(A1)) == (lam - 3) * (lam - 1))
check("1 step4 A − 3I = (−1 1; 1 −1)、A − I の行はどちらも (1, 1)", A1 - 3 * sp.eye(2) == M([[-1, 1], [1, -1]]) and A1 - sp.eye(2) == M([[1, 1], [1, 1]]))
K3 = M([[2, -1, 0], [-1, 2, -1], [0, -1, 2]])
r2 = sp.sqrt(2)
check("1 例題 K3：det(K − λI) = (2 − λ)[(2 − λ)² − 2]、固有値 2, 2 ± √2、固有ベクトル (1,0,−1)、(1,√2,1)、(1,−√2,1)、K(1,√2,1) = (2 − √2)(1,√2,1)", sp.expand(charpoly(K3) - (2 - lam) * ((2 - lam)**2 - 2)) == 0 and is_eig(K3, M([1, 0, -1]), 2) and is_eig(K3, M([1, r2, 1]), 2 - r2) and is_eig(K3, M([1, -r2, 1]), 2 + r2) and sp.simplify(K3 * M([1, r2, 1]) - M([2 - r2, 2 * r2 - 2, 2 - r2])) == sp.zeros(3, 1))
R90 = M([[0, -1], [1, 0]])
check("1 step5 R(90°)：λ² + 1、λ = i の固有ベクトル (1, −i)、R(1, −i) = (i, 1)", sp.expand(charpoly(R90) - (lam**2 + 1)) == 0 and R90 * M([1, -I_]) == M([I_, 1]) and is_eig(R90, M([1, -I_]), I_))
check("1 誤解 F = diag(1, −1)：F(0,1) = −(0,1)", is_eig(M([[1, 0], [0, -1]]), M([0, 1]), -1))
A11 = M([[4, 1], [2, 3]])
check("1.1 λ² − 7λ + 10 = (λ − 5)(λ − 2)、(1,1)、(1,−2)、A(1,−2) = (2,−4)", sp.expand(charpoly(A11) - (lam**2 - 7 * lam + 10)) == 0 and is_eig(A11, M([1, 1]), 5) and is_eig(A11, M([1, -2]), 2) and A11 * M([1, -2]) == M([2, -4]))
G12 = M([[0, 1], [1, 0]])
check("1.2 λ² − 1、λ = 1 で (1,1)、λ = −1 で (1,−1)", sp.expand(charpoly(G12) - (lam**2 - 1)) == 0 and is_eig(G12, M([1, 1]), 1) and is_eig(G12, M([1, -1]), -1))
A13 = M([[2, 1, 0], [0, 3, 1], [0, 0, 1]])
check("1.3 (2 − λ)(3 − λ)(1 − λ)、(1,0,0)、(1,1,0)、(1,−1,2)", sp.expand(charpoly(A13) - (2 - lam) * (3 - lam) * (1 - lam)) == 0 and is_eig(A13, M([1, 0, 0]), 2) and is_eig(A13, M([1, 1, 0]), 3) and is_eig(A13, M([1, -1, 2]), 1))
thq = sp.symbols("theta", real=True)
Rq = M([[sp.cos(thq), -sp.sin(thq)], [sp.sin(thq), sp.cos(thq)]])
check("1.4 λ² − 2λcosθ + 1、λ = cosθ ± i sinθ、θ = 0, π で R = ±I", sp.simplify(charpoly(Rq) - (lam**2 - 2 * lam * sp.cos(thq) + 1)) == 0 and all(sp.simplify(charpoly(Rq).subs(lam, sp.cos(thq) + sg * I_ * sp.sin(thq))) == 0 for sg in (1, -1)) and Rq.subs(thq, 0) == sp.eye(2) and Rq.subs(thq, sp.pi) == -sp.eye(2))

# ── 第2節 ─────────────────────────────────────────
P2 = M([[1, 1], [1, -1]])
check("2 例題 P^(-1) = (1/2)(1 1; 1 −1)、AP = (3 1; 3 −1)、P^(-1)AP = diag(3, 1)", P2.inv() == R(1, 2) * M([[1, 1], [1, -1]]) and A1 * P2 == M([[3, 1], [3, -1]]) and P2.inv() * A1 * P2 == M([[3, 0], [0, 1]]))
kk = sp.symbols("k", positive=True, integer=True)
Ak = P2 * M([[3**kk, 0], [0, 1]]) * P2.inv()
check("2 step2 A^k = (1/2)(3^k + 1, 3^k − 1; 3^k − 1, 3^k + 1)、A² = (5 4; 4 5)", sp.simplify(Ak - R(1, 2) * M([[3**kk + 1, 3**kk - 1], [3**kk - 1, 3**kk + 1]])) == sp.zeros(2, 2) and A1**2 == M([[5, 4], [4, 5]]) and Ak.subs(kk, 2) == A1**2)
S2 = M([[1, 1], [0, 1]])
check("2 step4 S = (1 1; 0 1)：(1 − λ)²、固有ベクトルは (1, 0) の向きだけ、対角化できない", sp.expand(charpoly(S2) - (1 - lam)**2) == 0 and (S2 - sp.eye(2)).nullspace() == [M([1, 0])] and not S2.is_diagonalizable())
aa = M(3, 3, sp.symbols("e0:9"))
check("2 step5 2行2列：det(A − λI) = λ² − (tr A)λ + det A、3行3列：固有多項式の λ² の係数は tr、定数項は det", sp.expand(charpoly(M([[a_, b_], [c_, d_]])) - (lam**2 - (a_ + d_) * lam + (a_ * d_ - b_ * c_))) == 0 and sp.expand(sp.Poly(charpoly(aa), lam).coeff_monomial(lam**2) - aa.trace()) == 0 and sp.expand(sp.Poly(charpoly(aa), lam).coeff_monomial(1) - aa.det()) == 0)
X_ = M(2, 2, sp.symbols("x0:4")); Y_ = M(2, 2, sp.symbols("y0:4"))
check("2 step6 tr(XY) = tr(YX)、det(P^(-1)AP − λI) = det(A − λI)（例で）", sp.expand((X_ * Y_).trace() - (Y_ * X_).trace()) == 0 and sp.expand(charpoly(P2.inv() * A11 * P2) - charpoly(A11)) == 0)
A21 = M([[5, -2], [1, 2]]); P21 = M([[1, 2], [1, 1]])
check("2.1 λ² − 7λ + 12、(1,1)・(2,1)、P^(-1) = (−1 2; 1 −1)、AP = (3 8; 3 4)、P^(-1)AP = diag(3, 4)", sp.expand(charpoly(A21) - (lam**2 - 7 * lam + 12)) == 0 and is_eig(A21, M([1, 1]), 3) and is_eig(A21, M([2, 1]), 4) and P21.inv() == M([[-1, 2], [1, -1]]) and A21 * P21 == M([[3, 8], [3, 4]]) and P21.inv() * A21 * P21 == M([[3, 0], [0, 4]]))
nn = sp.symbols("n", positive=True, integer=True)
An = P21 * M([[3**nn, 0], [0, 4**nn]]) * P21.inv()
check("2.2 A^n の式、n = 1 で A、n = 2 で (23 −14; 7 2)", sp.simplify(An - M([[-3**nn + 2 * 4**nn, 2 * 3**nn - 2 * 4**nn], [-3**nn + 4**nn, 2 * 3**nn - 4**nn]])) == sp.zeros(2, 2) and An.subs(nn, 1) == A21 and A21**2 == M([[23, -14], [7, 2]]) and An.subs(nn, 2) == A21**2)
check("2.3 (2 1; 0 2) は対角化できない、2I はできる", not M([[2, 1], [0, 2]]).is_diagonalizable() and (2 * sp.eye(2)).is_diagonalizable())
check("2.4 tr K = 6、det K = 4（8 − 2 − 2）、固有値の和と積、λ² − λ − 6 → 3, −2", K3.trace() == 6 and K3.det() == 4 and sp.simplify(2 + (2 - r2) + (2 + r2) - 6) == 0 and sp.expand(2 * (2 - r2) * (2 + r2) - 4) == 0 and set(sp.solve(lam**2 - lam - 6, lam)) == {3, -2})

# ── 第3節 ─────────────────────────────────────────
k_, x1_, x2_, x3_ = sp.symbols("k x1 x2 x3")
xs = M(sp.symbols("x1:3")); ys = M(sp.symbols("y1:3"))
Asym = M([[a_, b_], [b_, d_]])
check("3 step1 対称なら x·(Ay) = (Ax)·y（2行2列）", sp.expand((xs.T * Asym * ys)[0] - ((Asym * xs).T * ys)[0]) == 0)
Q31 = M([[1, 1], [1, -1]]) / r2
check("3 例題 Q = (1/√2)(1 1; 1 −1) は直交、Q^T = Q、Q^T A Q = diag(3, 1)、AQ の中身 (3 1; 3 −1)/√2", sp.simplify(Q31.T * Q31 - sp.eye(2)) == sp.zeros(2, 2) and Q31.T == Q31 and sp.simplify(Q31.T * A1 * Q31 - M([[3, 0], [0, 1]])) == sp.zeros(2, 2) and sp.simplify(A1 * Q31 - M([[3, 1], [3, -1]]) / r2) == sp.zeros(2, 2))
Kr = M([[2, -1, -1], [-1, 2, -1], [-1, -1, 2]])
uu = sp.symbols("u")
check("3 step5 輪の K：u = 2 − λ で det = u³ − 3u − 2 = (u+1)(u²−u−2) = (u+1)²(u−2)、固有値 0, 3, 3", sp.expand(charpoly(Kr).subs(lam, 2 - uu) - (uu**3 - 3 * uu - 2)) == 0 and sp.expand((uu + 1) * (uu**2 - uu - 2) - (uu**3 - 3 * uu - 2)) == 0 and sp.expand((uu + 1)**2 * (uu - 2) - (uu**3 - 3 * uu - 2)) == 0 and Kr.eigenvals() == {0: 1, 3: 2})
check("3 step5 輪の運動方程式：おもり1の力 k(x2 − x1) − k(x1 − x3) = −k(2x1 − x2 − x3)", sp.expand(k_ * (x2_ - x1_) - k_ * (x1_ - x3_) + k_ * (2 * x1_ - x2_ - x3_)) == 0)
w_ = M([1, 0, -1]); v2_ = M([1, -1, 0]); v3_ = M([1, 1, -2])
check("3 step5 (1,1,1)→0、K − 3I の行は (−1,−1,−1)、w − (1/2)v2 = (1/2, 1/2, −1)、v3 = (1,1,−2) は固有値3で v2 と直交", is_eig(Kr, M([1, 1, 1]), 0) and all(list((Kr - 3 * sp.eye(3)).row(i)) == [-1, -1, -1] for i in range(3)) and (w_.dot(v2_) == 1 and v2_.dot(v2_) == 2) and w_ - R(1, 2) * v2_ == M([R(1, 2), R(1, 2), -1]) and is_eig(Kr, v2_, 3) and is_eig(Kr, v3_, 3) and v2_.dot(v3_) == 0)
Q35 = M([[1 / sp.sqrt(3), 1 / r2, 1 / sp.sqrt(6)], [1 / sp.sqrt(3), -1 / r2, 1 / sp.sqrt(6)], [1 / sp.sqrt(3), 0, -2 / sp.sqrt(6)]])
check("3 step5 Q は直交、Q^T K Q = diag(0, 3, 3)", sp.simplify(Q35.T * Q35 - sp.eye(3)) == sp.zeros(3, 3) and sp.simplify(Q35.T * Kr * Q35 - sp.diag(0, 3, 3)) == sp.zeros(3, 3))
check("3 誤解・Q&A (1,0,−1) も固有値3、(1,−1,0) との内積は1；(1,0,−1) と (1,−2,1) は直交する固有値3の組", is_eig(Kr, w_, 3) and w_.dot(v2_) == 1 and is_eig(Kr, M([1, -2, 1]), 3) and w_.dot(M([1, -2, 1])) == 0)
Bn = M([[1, 1], [0, 2]])
check("3 図3.1 B = (1 1; 0 2)：(1,0)→1、(1,1)→2、内積1で直交しない（45°）", is_eig(Bn, M([1, 0]), 1) and is_eig(Bn, M([1, 1]), 2) and M([1, 0]).dot(M([1, 1])) == 1 and sp.acos(M([1, 0]).dot(M([1, 1])) / r2) == sp.pi / 4)
# step6 の論法を例で：A1（2行2列）では q1 から作った Q1 で Q1^T A Q1 が対角；3行3列で一般の対称行列のブロック形
Ag = M([[2, 2, 2], [2, 5, 4], [2, 4, 5]])
q1g = M([1, 2, 2]) / 3
U = sp.Matrix.hstack(q1g, M([1, 0, 0]), M([0, 1, 0]))
GS = sp.GramSchmidt([U.col(i) for i in range(3)], True)
Q1g = sp.Matrix.hstack(*GS)
Bl = sp.simplify(Q1g.T * Ag * Q1g)
check("3 step6 q1 から作った Q1 で Q1^T A Q1 の1行目・1列目は (λ1, 0, 0)、右下は対称", sp.simplify(Q1g.col(0) - q1g) == sp.zeros(3, 1) and sp.simplify(Q1g.T * Q1g - sp.eye(3)) == sp.zeros(3, 3) and list(Bl.row(0)) == [10, 0, 0] and list(Bl.col(0)) == [10, 0, 0] and sp.simplify(Bl[1, 2] - Bl[2, 1]) == 0)
A31 = M([[1, 2], [2, -2]]); Q3a = M([[2, 1], [1, -2]]) / sp.sqrt(5)
check("3.1 λ² + λ − 6、(2,1)→2、(1,−2)→−3、直交、A(2,1) = (4,2)、A(1,−2) = (−3,6)、Q^T A Q = diag(2, −3)", sp.expand(charpoly(A31) - (lam**2 + lam - 6)) == 0 and is_eig(A31, M([2, 1]), 2) and is_eig(A31, M([1, -2]), -3) and M([2, 1]).dot(M([1, -2])) == 0 and A31 * M([2, 1]) == M([4, 2]) and A31 * M([1, -2]) == M([-3, 6]) and Q3a.T == Q3a and sp.simplify(Q3a.T * A31 * Q3a - M([[2, 0], [0, -3]])) == sp.zeros(2, 2) and M([[2, 1], [1, -2]]) * M([[4, -3], [2, 6]]) == M([[10, 0], [0, -15]]))
cc_ = sp.symbols("c_", real=True)
check("3.2 判別式 (a+c)² − 4(ac − b²) = (a − c)² + 4b²", sp.expand((a_ + cc_)**2 - 4 * (a_ * cc_ - b_**2) - ((a_ - cc_)**2 + 4 * b_**2)) == 0 and sp.expand(charpoly(M([[a_, b_], [b_, cc_]])) - (lam**2 - (a_ + cc_) * lam + (a_ * cc_ - b_**2))) == 0)
check("3.3 固有値 10, 1, 1、(1,2,2)→10、A(1,2,2) = (10,20,20)、A − 10I の3行目−2行目 = (0,9,−9)", Ag.eigenvals() == {10: 1, 1: 2} and Ag * M([1, 2, 2]) == M([10, 20, 20]) and list((Ag - 10 * sp.eye(3)).row(1)) == [2, -5, 4] and list((Ag - 10 * sp.eye(3)).row(2) - (Ag - 10 * sp.eye(3)).row(1)) == [0, 9, -9])
v2g = M([2, -1, 0]); wg = M([2, 0, -1]); v3g = M([2, 4, -5])
check("3.3 (2) A − I の行は (1,2,2) の1・2・2倍、w·v2 = 4、|v2|² = 5、w − (4/5)v2 = (2/5, 4/5, −1)、(2,4,−5) は固有値1で v2 と直交、(1,2,2) とも直交", list((Ag - sp.eye(3)).row(0)) == [1, 2, 2] and list((Ag - sp.eye(3)).row(1)) == [2, 4, 4] and list((Ag - sp.eye(3)).row(2)) == [2, 4, 4] and wg.dot(v2g) == 4 and v2g.dot(v2g) == 5 and wg - R(4, 5) * v2g == M([R(2, 5), R(4, 5), -1]) and is_eig(Ag, v2g, 1) and is_eig(Ag, v3g, 1) and v2g.dot(v3g) == 0 and M([1, 2, 2]).dot(v2g) == 0 and M([1, 2, 2]).dot(v3g) == 0)
s5 = sp.sqrt(5)
Q33 = M([[R(1, 3), 2 / s5, 2 / (3 * s5)], [R(2, 3), -1 / s5, 4 / (3 * s5)], [R(2, 3), 0, -5 / (3 * s5)]])
check("3.3 (3) |v3| = √45 = 3√5、Q は直交、Q^T A Q = diag(10, 1, 1)", sp.sqrt(v3g.dot(v3g)) == 3 * s5 and sp.simplify(Q33.T * Q33 - sp.eye(3)) == sp.zeros(3, 3) and sp.simplify(Q33.T * Ag * Q33 - sp.diag(10, 1, 1)) == sp.zeros(3, 3))
An_ = M(3, 3, sp.symbols("g0:9"))
check("3.4 (2) e_i·(A e_j) = a_ij、(A e_i)·e_j = a_ji", all(sp.eye(3).col(i).dot(An_ * sp.eye(3).col(j)) == An_[i, j] and (An_ * sp.eye(3).col(i)).dot(sp.eye(3).col(j)) == An_[j, i] for i in range(3) for j in range(3)))
mm = sp.symbols("m1:4", positive=True)
Mm = sp.diag(*mm); Mh = sp.diag(*[1 / sp.sqrt(t) for t in mm])
Kg = M([[2, -1, 0], [-1, 2, -1], [0, -1, 2]])
check("3 深追い M^(-1)K は一般に対称でない、M^(-1/2) K M^(-1/2) は対称、y = √m x で y'' = −M^(-1/2)KM^(-1/2) y", (Mm.inv() * Kg).T != Mm.inv() * Kg and sp.simplify((Mh * Kg * Mh).T - Mh * Kg * Mh) == sp.zeros(3, 3) and sp.simplify(sp.diag(*[sp.sqrt(t) for t in mm]) * Mm.inv() * Kg - (Mh * Kg * Mh) * sp.diag(*[sp.sqrt(t) for t in mm])) == sp.zeros(3, 3))

# ── 第4節 ─────────────────────────────────────────
H4 = M([[0, -I_], [I_, 0]])
def herm_ip(z, w): return sp.expand(sum(sp.conjugate(z[i]) * w[i] for i in range(len(z))))
check("4 確かめ H = (0 −i; i 0) はエルミート、転置すると −H", H4.H == H4 and H4.T == -H4)
z4 = M([1, 1 + I_])
check("4 step1 Hz = (1 − i, i)、⟨z, Hz⟩ = 2", sp.expand(H4 * z4 - M([1 - I_, I_])) == sp.zeros(2, 1) and herm_ip(z4, H4 * z4) == 2)
zz1, zz2 = sp.symbols("zz1 zz2")
zc = M([zz1, zz2])
check("4 step1 ⟨z, Hz⟩ は実数（一般の z で、共役と等しい）", sp.simplify(sp.conjugate(herm_ip(zc, H4 * zc)) - herm_ip(zc, H4 * zc)) == 0)
U4 = M([[1, 1], [I_, -I_]]) / r2
check("4 例題 λ² − 1、(1, i)→1、(1, −i)→−1、U^† = (1/√2)(1 −i; 1 i)、U はユニタリ、HU の列、U^† H U = diag(1, −1)", sp.expand(charpoly(H4) - (lam**2 - 1)) == 0 and is_eig(H4, M([1, I_]), 1) and is_eig(H4, M([1, -I_]), -1) and sp.simplify(U4.H - M([[1, -I_], [1, I_]]) / r2) == sp.zeros(2, 2) and sp.simplify(U4.H * U4 - sp.eye(2)) == sp.zeros(2, 2) and sp.expand(H4 * M([1, -I_]) - M([-1, I_])) == sp.zeros(2, 1) and sp.simplify(U4.H * H4 * U4 - sp.diag(1, -1)) == sp.zeros(2, 2) and sp.expand(M([[1, -I_], [1, I_]]) * M([[1, -1], [I_, I_]]) - M([[2, 0], [0, -2]])) == sp.zeros(2, 2))
check("4 例題 λ = 1 の 1行目 (−1, −i) → v = (−i, 1) ∝ (1, i)", list((H4 - sp.eye(2)).row(0)) == [-1, -I_] and sp.expand(I_ * M([-I_, 1]) - M([1, I_])) == sp.zeros(2, 1))
tt = sp.symbols("theta", real=True)
Rt = M([[sp.cos(tt), -sp.sin(tt)], [sp.sin(tt), sp.cos(tt)]])
check("4 step6 cos θ I − i sin θ H = R(θ)、R u1 = e^{−iθ} u1、R u2 = e^{iθ} u2、θ = 90° で (1, −i) の固有値 i", sp.simplify(sp.cos(tt) * sp.eye(2) - I_ * sp.sin(tt) * H4 - Rt) == sp.zeros(2, 2) and sp.simplify(Rt * M([1, I_]) - sp.exp(-I_ * tt) * M([1, I_])).rewrite(sp.cos).expand(complex=True) == sp.zeros(2, 1) and sp.simplify((Rt * M([1, -I_]) - sp.exp(I_ * tt) * M([1, -I_])).expand(complex=True)) == sp.zeros(2, 1) and sp.exp(I_ * sp.pi / 2) == I_)
om, tm = sp.symbols("omega t", positive=True)
rt = [sp.re(sp.expand_complex(cmp * sp.exp(-I_ * om * tm))) for cmp in (1, I_)]
check("4 step6 Re[(1, i) e^{−iωt}] = (cos ωt, sin ωt)、回すと時間を θ/ω 進めたもの", sp.simplify(rt[0] - sp.cos(om * tm)) == 0 and sp.simplify(rt[1] - sp.sin(om * tm)) == 0 and sp.simplify(Rt * M([sp.cos(om * tm), sp.sin(om * tm)]) - M([sp.cos(om * tm + tt), sp.sin(om * tm + tt)])) == sp.zeros(2, 1))
check("4 Q&A U^T を使うと 1行1列 (1·1 + i·i)/2 = 0", sp.simplify((U4.T * H4 * U4)[0, 0]) == 0)
check("4.1 (a) 非エルミート、(b) エルミート、(c) エルミート、(d) 非エルミート", M([[1, I_], [I_, 1]]).H != M([[1, I_], [I_, 1]]) and M([[1, I_], [-I_, 1]]).H == M([[1, I_], [-I_, 1]]) and M([[2, 3], [3, -1]]).H == M([[2, 3], [3, -1]]) and M([[I_, 0], [0, 1]]).H != M([[I_, 0], [0, 1]]))
H42 = M([[2, 1 - I_], [1 + I_, 3]])
u1_ = M([1 - I_, -1]); u2_ = M([1 - I_, 2])
U42 = sp.Matrix.hstack(u1_ / sp.sqrt(3), u2_ / sp.sqrt(6))
check("4.2 λ² − 5λ + 4、(1 − i, −1)→1、(1 − i, 2)→4、直交、長さ² 3 と 6、U^† H U = diag(1, 4)", H42.H == H42 and sp.expand(charpoly(H42) - (lam**2 - 5 * lam + 4)) == 0 and sp.expand(H42 * u1_ - u1_) == sp.zeros(2, 1) and sp.expand(H42 * u2_ - 4 * u2_) == sp.zeros(2, 1) and herm_ip(u1_, u2_) == 0 and herm_ip(u1_, u1_) == 3 and herm_ip(u2_, u2_) == 6 and sp.simplify(U42.H * U42 - sp.eye(2)) == sp.zeros(2, 2) and sp.simplify(U42.H * H42 * U42 - sp.diag(1, 4)) == sp.zeros(2, 2))
aa_, bb_, cc2_, dd_ = sp.symbols("a b c d", real=True)
Hg = M([[aa_ + dd_, bb_ - I_ * cc2_], [bb_ + I_ * cc2_, aa_ - dd_]])
check("4.3 一般の2行2列エルミート行列：固有値 a ± √(b² + c² + d²)", Hg.H == Hg and sp.expand(charpoly(Hg) - ((aa_ - lam)**2 - dd_**2 - bb_**2 - cc2_**2)) == 0 and set(sp.solve(charpoly(Hg), lam)) == {aa_ - sp.sqrt(bb_**2 + cc2_**2 + dd_**2), aa_ + sp.sqrt(bb_**2 + cc2_**2 + dd_**2)})
check("4.4 R(θ) はユニタリ、|e^{∓iθ}| = 1", sp.simplify(Rt.H * Rt - sp.eye(2)) == sp.zeros(2, 2) and sp.simplify(sp.Abs(sp.exp(I_ * tt))) == 1)

# ── 第5節 ─────────────────────────────────────────
x_, y_ = sp.symbols("x y", real=True)
X2 = M([x_, y_])
A5 = M([[5, -2], [-2, 8]])
check("5 step1 (x y)A(x y)^T = a11x² + (a12 + a21)xy + a22y²、q = 5x² − 4xy + 8y²", sp.expand((X2.T * M([[a_, b_], [c_, d_]]) * X2)[0] - (a_ * x_**2 + (b_ + c_) * x_ * y_ + d_ * y_**2)) == 0 and sp.expand((X2.T * A5 * X2)[0] - (5 * x_**2 - 4 * x_ * y_ + 8 * y_**2)) == 0)
Bq = M([[1, 3], [-1, 2]])
check("5 step1 x^T B x = x^T ((B + B^T)/2) x", sp.expand((X2.T * Bq * X2)[0] - (X2.T * ((Bq + Bq.T) / 2) * X2)[0]) == 0)
k5 = sp.symbols("k", positive=True)
x1s, x2s = sp.symbols("x1 x2", real=True)
Xs = M([x1s, x2s])
U5 = R(1, 2) * k5 * (x1s**2 + (x2s - x1s)**2 + x2s**2)
check("5 step2 U = (1/2)k(2x1² − 2x1x2 + 2x2²) = (1/2)k x^T K x、F = −∇U = −kKx", sp.expand(U5 - R(1, 2) * k5 * (2 * x1s**2 - 2 * x1s * x2s + 2 * x2s**2)) == 0 and sp.expand(U5 - R(1, 2) * k5 * (Xs.T * M([[2, -1], [-1, 2]]) * Xs)[0]) == 0 and sp.expand(M([-sp.diff(U5, x1s), -sp.diff(U5, x2s)]) + k5 * M([[2, -1], [-1, 2]]) * Xs) == sp.zeros(2, 1))
x3s = sp.symbols("x3", real=True); X3s = M([x1s, x2s, x3s])
Sg = M(3, 3, lambda i, j: sp.Symbol(f"s{min(i, j)}{max(i, j)}"))
qg = (X3s.T * Sg * X3s)[0]
check("5 step2 ∂q/∂x_i = 2(Ax)_i（対称な3行3列で）", all(sp.expand(sp.diff(qg, X3s[i]) - 2 * (Sg * X3s)[i]) == 0 for i in range(3)))
r5 = sp.sqrt(5)
Q5 = M([[2, -1], [1, 2]]) / r5
check("5 step3 λ² − 13λ + 36 = (λ − 4)(λ − 9)、(2,1)→4、(−1,2)→9、det Q = 1、Q^T A Q = diag(4, 9)", sp.expand(charpoly(A5) - (lam**2 - 13 * lam + 36)) == 0 and is_eig(A5, M([2, 1]), 4) and is_eig(A5, M([-1, 2]), 9) and list((A5 - 4 * sp.eye(2)).row(0)) == [1, -2] and list((A5 - 9 * sp.eye(2)).row(0)) == [-4, -2] and sp.simplify(Q5.det()) == 1 and sp.simplify(Q5.T * A5 * Q5 - sp.diag(4, 9)) == sp.zeros(2, 2))
xp = (2 * x_ + y_) / r5; yp = (-x_ + 2 * y_) / r5
check("5 step3 4x'² + 9y'² = (4/5)(4x² + 4xy + y²) + (9/5)(x² − 4xy + 4y²) = 5x² − 4xy + 8y²、x' = Q^T x", sp.expand(4 * xp**2 + 9 * yp**2 - (R(4, 5) * (4 * x_**2 + 4 * x_ * y_ + y_**2) + R(9, 5) * (x_**2 - 4 * x_ * y_ + 4 * y_**2))) == 0 and sp.expand(4 * xp**2 + 9 * yp**2 - (5 * x_**2 - 4 * x_ * y_ + 8 * y_**2)) == 0 and sp.simplify(Q5.T * X2 - M([xp, yp])) == sp.zeros(2, 1))
check("5 図5.1 主軸の角 atan(1/2) ≈ 26.6°、だ円の半分の長さ 3 と 2（4·9 = 36、9·4 = 36）", abs(float(sp.atan(R(1, 2)) * 180 / sp.pi) - 26.57) < 0.01 and 4 * 3**2 == 36 and 9 * 2**2 == 36)
check("5 step4 det A = 36、a11 = 5", A5.det() == 36)
check("5 step5 2つのおもりの K：固有値 1, 3、det 3", M([[2, -1], [-1, 2]]).eigenvals() == {1: 1, 3: 1} and M([[2, -1], [-1, 2]]).det() == 3)
check("5 誤解 x² + 4xy + y²：(1, −1) で −2、固有値 3, −1、det −3", (1 + 4 * 1 * (-1) + 1) == -2 and M([[1, 2], [2, 1]]).eigenvals() == {3: 1, -1: 1} and M([[1, 2], [2, 1]]).det() == -3)
check("5 Q&A (5 −4; 0 8) の固有値は 5 と 8、同じ 2 次形式", M([[5, -4], [0, 8]]).eigenvals() == {5: 1, 8: 1} and sp.expand((X2.T * M([[5, -4], [0, 8]]) * X2)[0] - (X2.T * A5 * X2)[0]) == 0)
A51 = M([[3, 1], [1, 3]])
x51 = (x_ + y_) / r2; y51 = (-x_ + y_) / r2
check("5.1 固有値 4 (1,1)、2 (−1,1)、4x'² + 2y'² = 3x² + 2xy + 3y²、半分の長さ 1 と √2", is_eig(A51, M([1, 1]), 4) and is_eig(A51, M([-1, 1]), 2) and sp.expand(4 * x51**2 + 2 * y51**2 - (3 * x_**2 + 2 * x_ * y_ + 3 * y_**2)) == 0 and sp.expand(2 * (x_ + y_)**2 + (y_ - x_)**2 - (3 * x_**2 + 2 * x_ * y_ + 3 * y_**2)) == 0 and 4 * 1**2 == 4 and 2 * sp.sqrt(2)**2 == 4)
check("5.2 (a) det 1、x² + (x+y)²；(b) det −3、(1,−1)→−2；(c) det 0、固有値 2, 0", M([[2, 1], [1, 1]]).det() == 1 and sp.expand(x_**2 + (x_ + y_)**2 - (2 * x_**2 + 2 * x_ * y_ + y_**2)) == 0 and M([[1, 1], [1, 1]]).eigenvals() == {2: 1, 0: 1})
kp = sp.symbols("kp", positive=True)
A53 = M([[k5 + kp, -kp], [-kp, k5 + kp]])
U53 = R(1, 2) * (k5 * x1s**2 + kp * (x2s - x1s)**2 + k5 * x2s**2)
check("5.3 U = (1/2)x^T A x、固有値 k (1,1)、k + 2k' (1,−1)、k = 0 で 0", sp.expand(U53 - R(1, 2) * (Xs.T * A53 * Xs)[0]) == 0 and is_eig(A53, M([1, 1]), k5) and is_eig(A53, M([1, -1]), k5 + 2 * kp) and A53.subs(k5, 0) * M([1, 1]) == sp.zeros(2, 1))
mg, ll, gg = sp.symbols("m l g", positive=True)
t1, t2 = sp.symbols("theta1 theta2", real=True)
A54 = M([[mg * gg * ll + k5 * ll**2, -k5 * ll**2], [-k5 * ll**2, mg * gg * ll + k5 * ll**2]])
U54 = R(1, 2) * mg * gg * ll * (t1**2 + t2**2) + R(1, 2) * k5 * ll**2 * (t1 - t2)**2
check("5.4 U = (1/2)θ^T A θ、固有値 mgl (1,1)、mgl + 2kl² (1,−1)", sp.expand(U54 - R(1, 2) * (M([t1, t2]).T * A54 * M([t1, t2]))[0]) == 0 and sp.simplify(A54 * M([1, 1]) - mg * gg * ll * M([1, 1])) == sp.zeros(2, 1) and sp.simplify(A54 * M([1, -1]) - (mg * gg * ll + 2 * k5 * ll**2) * M([1, -1])) == sp.zeros(2, 1))

# ── 第6節 ─────────────────────────────────────────
kap, tt6 = sp.symbols("kappa t", positive=True)
A6 = kap * M([[-1, 1], [1, -1]])
check("6 例題 固有値 0 (1,1)、−2κ (1,−1)、(−κ − λ)² − κ²", sp.expand(charpoly(A6) - ((-kap - lam)**2 - kap**2)) == 0 and is_eig(A6, M([1, 1]), 0) and is_eig(A6, M([1, -1]), -2 * kap))
T6 = M([50 + 30 * sp.exp(-2 * kap * tt6), 50 - 30 * sp.exp(-2 * kap * tt6)])
check("6 例題 T1 = 50 + 30e^{−2κt}、T2 = 50 − 30e^{−2κt} が方程式と初期条件を満たす", sp.simplify(sp.diff(T6, tt6) - A6 * T6) == sp.zeros(2, 1) and T6.subs(tt6, 0) == M([80, 20]))
E6 = R(1, 2) * M([[1 + sp.exp(-2 * kap * tt6), 1 - sp.exp(-2 * kap * tt6)], [1 - sp.exp(-2 * kap * tt6), 1 + sp.exp(-2 * kap * tt6)]])
P6 = M([[1, 1], [1, -1]])
check("6 step4 e^{At} = P e^{Dt} P^{-1} = (1/2)(1 + e, 1 − e; 1 − e, 1 + e)、P^{-1} = P/2、(80, 20) にかけて T1", P6.inv() == P6 / 2 and sp.simplify(P6 * sp.diag(1, sp.exp(-2 * kap * tt6)) * P6.inv() - E6) == sp.zeros(2, 2) and sp.simplify((A6 * tt6).exp() - E6) == sp.zeros(2, 2) and sp.simplify((E6 * M([80, 20]))[0] - (50 + 30 * sp.exp(-2 * kap * tt6))) == 0)
check("6 step3 (e^{At})' = A e^{At}（例題の A で）", sp.simplify(sp.diff(E6, tt6) - A6 * E6) == sp.zeros(2, 2))
om6 = sp.symbols("omega", positive=True); x06, v06 = sp.symbols("x0 v0", real=True)
A65 = M([[0, 1], [-om6**2, 0]])
check("6 step5 λ² + ω² = 0、(1, iω)→iω、(1, −iω)→−iω", sp.expand(charpoly(A65) - (lam**2 + om6**2)) == 0 and sp.expand(A65 * M([1, I_ * om6]) - I_ * om6 * M([1, I_ * om6])) == sp.zeros(2, 1) and sp.expand(A65 * M([1, -I_ * om6]) + I_ * om6 * M([1, -I_ * om6])) == sp.zeros(2, 1))
sol65 = (x06 / 2) * sp.exp(I_ * om6 * tt6) * M([1, I_ * om6]) + (x06 / 2) * sp.exp(-I_ * om6 * tt6) * M([1, -I_ * om6])
check("6 step5 c1 = c2 = x0/2 で x = x0 cos ωt、v = −ω x0 sin ωt", sp.simplify(sp.expand_complex(sol65[0]) - x06 * sp.cos(om6 * tt6)) == 0 and sp.simplify(sp.expand_complex(sol65[1]) + om6 * x06 * sp.sin(om6 * tt6)) == 0)
check("6 誤解 e^{At} の1行2列は (1 − e^{−2κt})/2 で e^{κt} ではない", sp.simplify(E6[0, 1] - (1 - sp.exp(-2 * kap * tt6)) / 2) == 0 and sp.simplify(E6[0, 1] - sp.exp(kap * tt6)) != 0)
A61 = M([[-3, 1], [1, -3]])
T61 = M([40 * sp.exp(-2 * tt6) + 20 * sp.exp(-4 * tt6), 40 * sp.exp(-2 * tt6) - 20 * sp.exp(-4 * tt6)])
check("6.1 固有値 −2 (1,1)、−4 (1,−1)、c1 = 40、c2 = 20、解が方程式と初期条件を満たす", is_eig(A61, M([1, 1]), -2) and is_eig(A61, M([1, -1]), -4) and sp.simplify(sp.diff(T61, tt6) - A61 * T61) == sp.zeros(2, 1) and T61.subs(tt6, 0) == M([60, 20]))
N0 = sp.symbols("N0", positive=True)
A62 = M([[-2, 0], [2, -1]])
N62 = M([N0 * sp.exp(-2 * tt6), 2 * N0 * (sp.exp(-tt6) - sp.exp(-2 * tt6))])
check("6.2 固有値 −2 (1,−2)、−1 (0,1)、解、N_B' = 2N0 e^{−2t}(2 − e^t)、t = ln 2 で N0/2", is_eig(A62, M([1, -2]), -2) and is_eig(A62, M([0, 1]), -1) and sp.simplify(sp.diff(N62, tt6) - A62 * N62) == sp.zeros(2, 1) and N62.subs(tt6, 0) == M([N0, 0]) and sp.simplify(sp.diff(N62[1], tt6) - 2 * N0 * sp.exp(-2 * tt6) * (2 - sp.exp(tt6))) == 0 and sp.simplify(N62[1].subs(tt6, sp.log(2)) - N0 / 2) == 0)
N63 = M([[0, 1], [0, 0]])
check("6.3 N² = O、e^{Nt} = (1 t; 0 1)、(x0 + v0 t, v0)", N63**2 == sp.zeros(2, 2) and (N63 * tt6).exp() == M([[1, tt6], [0, 1]]) and (N63 * tt6).exp() * M([x06, v06]) == M([x06 + v06 * tt6, v06]))
E64 = sp.cos(om6 * tt6) * sp.eye(2) + sp.sin(om6 * tt6) / om6 * A65
check("6.4 A² = −ω²I、e^{At} = cos ωt I + (sin ωt/ω) A（微分方程式と初期値で確認）、(x0, v0) にかけて単振動", A65**2 == -om6**2 * sp.eye(2) and sp.simplify(sp.diff(E64, tt6) - A65 * E64) == sp.zeros(2, 2) and E64.subs(tt6, 0) == sp.eye(2) and sp.simplify(E64 * M([x06, v06]) - M([x06 * sp.cos(om6 * tt6) + v06 / om6 * sp.sin(om6 * tt6), v06 * sp.cos(om6 * tt6) - om6 * x06 * sp.sin(om6 * tt6)])) == sp.zeros(2, 1))
w0 = sp.symbols("omega0", positive=True)
Acd = M([[0, 1], [-w0**2, -2 * w0]]); Ncd = Acd + w0 * sp.eye(2)
check("6 深追い 臨界減衰：固有値 −ω0 が2重、固有ベクトル1つ、N² = O、e^{At} = e^{−ω0 t}(I + Nt)", Acd.eigenvals() == {-w0: 2} and len(Acd.eigenvects()[0][2]) == 1 and sp.simplify(Ncd**2) == sp.zeros(2, 2) and sp.simplify(sp.diff(sp.exp(-w0 * tt6) * (sp.eye(2) + Ncd * tt6), tt6) - Acd * sp.exp(-w0 * tt6) * (sp.eye(2) + Ncd * tt6)) == sp.zeros(2, 2))

# ── 第7節 ─────────────────────────────────────────
mm7, kk7, gg7, ll7, tt7 = sp.symbols("m k g ell t", positive=True)
th1, th2 = sp.Function("th1")(tt7), sp.Function("th2")(tt7)
B7 = M([[gg7 / ll7 + kk7 / mm7, -kk7 / mm7], [-kk7 / mm7, gg7 / ll7 + kk7 / mm7]])
eq1 = mm7 * ll7 * th1.diff(tt7, 2) - (-mm7 * gg7 * th1 + kk7 * ll7 * (th2 - th1))
check("7 step2 mℓθ1'' = −mgθ1 + kℓ(θ2 − θ1) を mℓ で割ると θ'' = −Bθ の1行目", sp.simplify(eq1 / (mm7 * ll7) - (th1.diff(tt7, 2) + (B7 * M([th1, th2]))[0])) == 0)
pp, qq = sp.symbols("p q")
Bpq = M([[pp, qq], [qq, pp]])
check("7 step2 (p q; q p)(1,1) = (p+q)(1,1)、(1,−1) → p − q、固有値 g/ℓ と g/ℓ + 2k/m", sp.expand(Bpq * M([1, 1]) - (pp + qq) * M([1, 1])) == sp.zeros(2, 1) and sp.expand(Bpq * M([1, -1]) - (pp - qq) * M([1, -1])) == sp.zeros(2, 1) and sp.simplify(B7 * M([1, 1]) - gg7 / ll7 * M([1, 1])) == sp.zeros(2, 1) and sp.simplify(B7 * M([1, -1]) - (gg7 / ll7 + 2 * kk7 / mm7) * M([1, -1])) == sp.zeros(2, 1))
th0 = sp.symbols("theta0", positive=True)
w1, w2 = sp.symbols("omega1 omega2", positive=True)
wb = (w1 + w2) / 2; dl = (w2 - w1) / 2
check("7 step4 和積：cos ω1t + cos ω2t = 2 cos δt cos ω̄t、cos ω1t − cos ω2t = 2 sin δt sin ω̄t", sp.simplify(sp.expand_trig(sp.cos((wb - dl) * tt7) + sp.cos((wb + dl) * tt7) - 2 * sp.cos(dl * tt7) * sp.cos(wb * tt7))) == 0 and sp.simplify(sp.expand_trig(sp.cos((wb - dl) * tt7) - sp.cos((wb + dl) * tt7) - 2 * sp.sin(dl * tt7) * sp.sin(wb * tt7))) == 0)
check("7 step4 a1 = a2 = θ0/2、t = π/(ω2 − ω1) で θ1 = 0、θ2 の振れ幅 θ0", sp.simplify(th0 * sp.cos(dl * sp.pi / (w2 - w1))) == 0 and sp.simplify(sp.sin(dl * sp.pi / (w2 - w1)) - 1) == 0)
eps = sp.symbols("epsilon", positive=True)
check("7 式を読む √(1 + ε) ≈ 1 + ε/2、ω2 ≈ ω1 + k/(mω1)", sp.series(sp.sqrt(1 + eps), eps, 0, 2).removeO() == 1 + eps / 2 and sp.simplify(sp.series(sp.sqrt(w1**2 + 2 * eps), eps, 0, 2).removeO() - (w1 + eps / w1)) == 0)
kk2 = sp.symbols("kp", positive=True)
A71 = M([[kk7 + kk2, -kk2], [-kk2, kk7 + kk2]]) / mm7
check("7.1 B = A/m：(1,1)→k/m、(1,−1)→(k + 2k')/m", sp.simplify(A71 * M([1, 1]) - kk7 / mm7 * M([1, 1])) == sp.zeros(2, 1) and sp.simplify(A71 * M([1, -1]) - (kk7 + 2 * kk2) / mm7 * M([1, -1])) == sp.zeros(2, 1))
aa7 = sp.symbols("a", positive=True)
wA, wB = sp.sqrt(kk7 / mm7), sp.sqrt(3 * kk7 / mm7)
x72 = M([aa7 / 2 * (sp.cos(wA * tt7) + sp.cos(wB * tt7)), aa7 / 2 * (sp.cos(wA * tt7) - sp.cos(wB * tt7))])
check("7.2 解が m x'' = −kKx と初期条件 (a, 0)、速度 0 を満たす", sp.simplify(mm7 * x72.diff(tt7, 2) + kk7 * M([[2, -1], [-1, 2]]) * x72) == sp.zeros(2, 1) and x72.subs(tt7, 0) == M([aa7, 0]) and x72.diff(tt7).subs(tt7, 0) == sp.zeros(2, 1))
check("7.3 ω ≈ 0.77, 1.41, 1.85 (√(k/m) 単位)、固有ベクトルの確認", abs(float(sp.sqrt(2 - r2)) - 0.765) < 0.005 and abs(float(sp.sqrt(2)) - 1.414) < 0.005 and abs(float(sp.sqrt(2 + r2)) - 1.848) < 0.005 and is_eig(K3, M([1, r2, 1]), 2 - r2) and is_eig(K3, M([1, 0, -1]), 2) and is_eig(K3, M([1, -r2, 1]), 2 + r2))
check("7.4 π/0.10 ≈ 31.4 s、442 − 440 = 2、周期 0.5 s", abs(float(sp.pi / sp.Rational(1, 10)) - 31.4) < 0.05 and 442 - 440 == 2 and sp.Rational(2, 1) * sp.pi / (2 * sp.pi * 2) == R(1, 2))

# ── 第8節 ─────────────────────────────────────────
mm8, kk8, tt8 = sp.symbols("m k t", positive=True)
x1f, x2f = sp.Function("x1")(tt8), sp.Function("x2")(tt8)
rhs1 = -(kk8 / mm8) * (2 * x1f - x2f); rhs2 = -(kk8 / mm8) * (2 * x2f - x1f)
check("8 step1 和：(x1 + x2)'' = −(k/m)(x1 + x2)、差：(x1 − x2)'' = −(3k/m)(x1 − x2)", sp.expand(rhs1 + rhs2 + (kk8 / mm8) * (x1f + x2f)) == 0 and sp.expand(rhs1 - rhs2 + (3 * kk8 / mm8) * (x1f - x2f)) == 0)
qs = sp.symbols("qa qb", real=True); qd = sp.symbols("qda qdb", real=True)
Q8 = M([[1, 1], [1, -1]]) / r2
K8 = kk8 * M([[2, -1], [-1, 2]])
xq = Q8 * M(qs); xd = Q8 * M(qd)
check("8 step2 T = (m/2)|x'|² = (m/2)(q1'² + q2'²)、U = (1/2)x^T K x = (m/2)(ω1² q1² + ω2² q2²)", sp.simplify(mm8 / 2 * (xd.T * xd)[0] - mm8 / 2 * (qd[0]**2 + qd[1]**2)) == 0 and sp.simplify((xq.T * K8 * xq)[0] / 2 - mm8 / 2 * ((kk8 / mm8) * qs[0]**2 + (3 * kk8 / mm8) * qs[1]**2)) == 0)
w8 = sp.symbols("w", positive=True); qf = sp.Function("q")(tt8)
check("8 step2 E_i' = m q'(q'' + ω² q)", sp.expand(sp.diff(mm8 / 2 * (qf.diff(tt8)**2 + w8**2 * qf**2), tt8) - mm8 * qf.diff(tt8) * (qf.diff(tt8, 2) + w8**2 * qf)) == 0)
th0_, w1_, w2_ = sp.symbols("theta0 omega1 omega2", positive=True)
th1b = th0_ / 2 * (sp.cos(w1_ * tt8) + sp.cos(w2_ * tt8)); th2b = th0_ / 2 * (sp.cos(w1_ * tt8) - sp.cos(w2_ * tt8))
q1b = (th1b + th2b) / r2; q2b = (th1b - th2b) / r2
ml2 = sp.symbols("ml2", positive=True)
E1b = ml2 / 2 * (q1b.diff(tt8)**2 + w1_**2 * q1b**2); E2b = ml2 / 2 * (q2b.diff(tt8)**2 + w2_**2 * q2b**2)
check("8 例題 q1 = (θ0/√2)cos ω1t、q2 = (θ0/√2)cos ω2t、E1 = mℓ²ω1²θ0²/4、E2 = mℓ²ω2²θ0²/4（一定）", sp.simplify(q1b - th0_ / r2 * sp.cos(w1_ * tt8)) == 0 and sp.simplify(q2b - th0_ / r2 * sp.cos(w2_ * tt8)) == 0 and sp.simplify(E1b - ml2 * w1_**2 * th0_**2 / 4) == 0 and sp.simplify(E2b - ml2 * w2_**2 * th0_**2 / 4) == 0)
gl, km = 1.0, (1.44 - 1.0) / 2
import math
def Ep(t):
    d, w = 0.1, 1.1
    th1 = math.cos(d * t) * math.cos(w * t); th2 = math.sin(d * t) * math.sin(w * t)
    dth1 = -d * math.sin(d * t) * math.cos(w * t) - w * math.cos(d * t) * math.sin(w * t)
    dth2 = d * math.cos(d * t) * math.sin(w * t) + w * math.sin(d * t) * math.cos(w * t)
    E1 = 0.5 * dth1**2 + 0.5 * gl * th1**2; E2 = 0.5 * dth2**2 + 0.5 * gl * th2**2
    Es = 0.5 * km * (th1 - th2)**2
    return E1, E2, Es
okE = all(abs(sum(Ep(t)) - (0.25 + 0.36)) < 1e-9 for t in [0, 3.3, 7.7, 15.7, 22.1, 31.0])
check("8 図8.1 ω1 = 1、ω2 = 1.2（k/m = 0.22）で、振り子1・2・ばねのエネルギーの和 = 0.25 + 0.36（一定）、t = 0 で振り子1 = 0.5", okE and abs(Ep(0)[0] - 0.5) < 1e-12 and abs(1.0 + 2 * km - 1.44) < 1e-12)
m1s, m2s, ks = sp.symbols("m1 m2 k", positive=True)
K8b = ks * M([[1, -1], [-1, 1]]); M8b = sp.diag(m1s, m2s)
om2 = sp.symbols("Om2")
mu8 = m1s * m2s / (m1s + m2s)
check("8 例題 det(K − ω²M) = ω²(m1m2ω² − k(m1 + m2))、ω² = 0 と k/μ、形 (1,1)、(m2, −m1)", sp.expand((K8b - om2 * M8b).det() - om2 * (m1s * m2s * om2 - ks * (m1s + m2s))) == 0 and sp.simplify((K8b - ks / mu8 * M8b) * M([m2s, -m1s])) == sp.zeros(2, 1) and K8b * M([1, 1]) == sp.zeros(2, 1))
check("8 例題 質量をかけた内積 0、ふつうの内積 m2 − m1", sp.expand((M([1, 1]).T * M8b * M([m2s, -m1s]))[0]) == 0 and M([1, 1]).dot(M([m2s, -m1s])) == m2s - m1s)
X1, X2 = sp.symbols("X1 X2", real=True)
xx = M([X1, X2])
qq1 = (M([1, 1]).T * M8b * xx)[0] / (M([1, 1]).T * M8b * M([1, 1]))[0]
qq2 = (M([m2s, -m1s]).T * M8b * xx)[0] / (M([m2s, -m1s]).T * M8b * M([m2s, -m1s]))[0]
check("8 step4 q1 = (m1x1 + m2x2)/(m1 + m2)、q2 = (x1 − x2)/(m1 + m2)、x = q1(1,1) + q2(m2, −m1)", sp.simplify(qq1 - (m1s * X1 + m2s * X2) / (m1s + m2s)) == 0 and sp.simplify(qq2 - (X1 - X2) / (m1s + m2s)) == 0 and sp.simplify(qq1 * M([1, 1]) + qq2 * M([m2s, -m1s]) - xx) == sp.zeros(2, 1))
check("8 step4 M2 = m1m2(m1 + m2)、(M2/2)q2'² = (μ/2)((x1 − x2)')²", sp.expand((M([m2s, -m1s]).T * M8b * M([m2s, -m1s]))[0] - m1s * m2s * (m1s + m2s)) == 0 and sp.simplify(m1s * m2s * (m1s + m2s) / 2 / (m1s + m2s)**2 - mu8 / 2) == 0)
Kg3 = M([[3, -1, 0], [-1, 2, -1], [0, -1, 1]]); Mg3 = sp.diag(1, 2, 3)
vals = sp.solve((Kg3 - om2 * Mg3).det(), om2)
vecs = [((Kg3 - v * Mg3).nullspace())[0] for v in vals]
check("8 step3 一般の例（3行3列）で、違う ω² の形は質量をかけた内積で直交", all(sp.simplify((vecs[i].T * Mg3 * vecs[j])[0]) == 0 for i in range(3) for j in range(3) if i < j))
Mh3 = sp.diag(1, 1 / sp.sqrt(2), 1 / sp.sqrt(3))
check("8 step3 M^(-1/2) K M^(-1/2) は対称で、固有値は det(K − ω²M) = 0 の解と同じ", sp.simplify((Mh3 * Kg3 * Mh3).T - Mh3 * Kg3 * Mh3) == sp.zeros(3, 3) and sp.expand(sp.Poly((Mh3 * Kg3 * Mh3 - om2 * sp.eye(3)).det(), om2).monic().as_expr() - sp.Poly((Kg3 - om2 * Mg3).det(), om2).monic().as_expr()) == 0)
Q81 = sp.symbols("kp", positive=True)
r1 = -(kk8 + Q81) * x1f + Q81 * x2f; r2_ = Q81 * x1f - (kk8 + Q81) * x2f
check("8.1 和：m(x1 + x2)'' = −k(x1 + x2)、差：m(x1 − x2)'' = −(k + 2k')(x1 − x2)", sp.expand(r1 + r2_ + kk8 * (x1f + x2f)) == 0 and sp.expand(r1 - r2_ + (kk8 + 2 * Q81) * (x1f - x2f)) == 0)
check("8.2 t = 0 と t = π/(ω2 − ω1)：cos δt = 1, 0、sin δt = 0, 1", sp.cos(0) == 1 and sp.simplify(sp.cos((w2_ - w1_) / 2 * sp.pi / (w2_ - w1_))) == 0 and sp.simplify(sp.sin((w2_ - w1_) / 2 * sp.pi / (w2_ - w1_))) == 1)
check("8.3 μ = 2m/3、ω² = 3k/(2m)、(1,1)·M·(2,−1) = 0、ふつうの内積 1", sp.simplify(mm8 * 2 * mm8 / (3 * mm8) - 2 * mm8 / 3) == 0 and sp.simplify(kk8 / (2 * mm8 / 3) - 3 * kk8 / (2 * mm8)) == 0 and (M([1, 1]).T * sp.diag(mm8, 2 * mm8) * M([2, -1]))[0] == 0 and M([1, 1]).dot(M([2, -1])) == 1)
u8 = sp.symbols("u")
check("8.4 (2 − u)(2 − 2u) − 1 = 2u² − 6u + 3、u = (3 ± √3)/2、ω ≈ 0.80, 1.54", sp.expand((2 - u8) * (2 - 2 * u8) - 1 - (2 * u8**2 - 6 * u8 + 3)) == 0 and set(sp.solve(2 * u8**2 - 6 * u8 + 3, u8)) == {(3 - sp.sqrt(3)) / 2, (3 + sp.sqrt(3)) / 2} and abs(float(sp.sqrt((3 - sp.sqrt(3)) / 2)) - 0.796) < 0.005 and abs(float(sp.sqrt((3 + sp.sqrt(3)) / 2)) - 1.538) < 0.005)
K84 = kk8 * M([[2, -1], [-1, 2]]); M84 = sp.diag(mm8, 2 * mm8)
v84a = M([2, 1 + sp.sqrt(3)]); v84b = M([2, 1 - sp.sqrt(3)])
check("8.4 (2, 1 ± √3) が基準振動の形、質量をかけた内積 0、ふつうの内積 2", sp.simplify((K84 - (3 - sp.sqrt(3)) / 2 * kk8 / mm8 * M84) * v84a) == sp.zeros(2, 1) and sp.simplify((K84 - (3 + sp.sqrt(3)) / 2 * kk8 / mm8 * M84) * v84b) == sp.zeros(2, 1) and sp.expand((v84a.T * M84 * v84b)[0]) == 0 and sp.expand(v84a.dot(v84b)) == 2)

# ── 第9節 ─────────────────────────────────────────
nn9, th9 = sp.symbols("n theta", real=True)
check("9 step2 sin((n+1)θ) + sin((n−1)θ) = 2 sin nθ cos θ、x_{n+1} − 2x_n + x_{n−1} = −4 sin²(θ/2) x_n", sp.simplify(sp.expand_trig(sp.sin((nn9 + 1) * th9) + sp.sin((nn9 - 1) * th9) - 2 * sp.sin(nn9 * th9) * sp.cos(th9))) == 0 and sp.simplify(sp.expand_trig(sp.sin((nn9 + 1) * th9) - 2 * sp.sin(nn9 * th9) + sp.sin((nn9 - 1) * th9) + 4 * sp.sin(th9 / 2)**2 * sp.sin(nn9 * th9))) == 0)
def Kfix(N): return M(N, N, lambda i, j: 2 if i == j else (-1 if abs(i - j) == 1 else 0))
def Kring(N): return M(N, N, lambda i, j: 2 if i == j else (-1 if (i - j) % N in (1, N - 1) else 0))
okfix = True
for N in (2, 3, 4, 6, 7):
    for j in range(1, N + 1):
        t = j * sp.pi / (N + 1)
        v = M([sp.sin(n * t) for n in range(1, N + 1)])
        okfix &= max(abs(complex(sp.N(e, 30))) for e in (Kfix(N) * v - 4 * sp.sin(t / 2)**2 * v)) < 1e-20
check("9 step2 両端固定：sin(n jπ/(N+1)) は固有値 4 sin²(θ_j/2) の固有ベクトル（N = 2, 3, 4, 6, 7）", okfix)
check("9 例題 N = 2：4 sin² 30° = 1、4 sin² 60° = 3；N = 3：2(1 − cos θ) = 2 − √2, 2, 2 + √2", 4 * sp.sin(sp.pi / 6)**2 == 1 and 4 * sp.sin(sp.pi / 3)**2 == 3 and sp.simplify(2 * (1 - sp.cos(sp.pi / 4)) - (2 - r2)) == 0 and sp.simplify(2 * (1 - sp.cos(3 * sp.pi / 4)) - (2 + r2)) == 0 and sp.simplify(M([sp.sin(sp.pi / 4), 1, sp.sin(3 * sp.pi / 4)]) - M([1, r2, 1]) / r2) == sp.zeros(3, 1))
N6 = 6
check("9 step3 j = N + 1 で sin nπ = 0、j = N + 2 は j = N の符号違い", all(sp.sin(n * sp.pi) == 0 for n in range(1, N6 + 1)) and all(sp.simplify(sp.sin(n * (N6 + 2) * sp.pi / (N6 + 1)) + sp.sin(n * N6 * sp.pi / (N6 + 1))) == 0 for n in range(1, N6 + 1)))
okring = True
for N in (3, 4, 5, 6):
    for j in range(N):
        t = 2 * sp.pi * j / N
        v = M([sp.exp(I_ * n * t) for n in range(1, N + 1)])
        okring &= max(abs(complex(sp.N(e, 30))) for e in (Kring(N) * v - 4 * sp.sin(t / 2)**2 * v)) < 1e-20
check("9 step5 輪：e^{inθ_j}（θ_j = 2πj/N）は固有値 4 sin²(θ_j/2) の固有ベクトル（N = 3〜6）、N = 3 で 0, 3, 3", okring and Kring(3) == Kr and [4 * sp.sin(sp.pi * j / 3)**2 for j in range(3)] == [0, 3, 3])
okort = True
for N in (3, 4, 5):
    es = [M([sp.exp(I_ * n * 2 * sp.pi * j / N) for n in range(1, N + 1)]) for j in range(N)]
    for j in range(N):
        for l in range(N):
            ip = complex(sp.N(sum(sp.conjugate(es[j][n]) * es[l][n] for n in range(N)), 30))
            okort &= abs(ip - (N if j == l else 0)) < 1e-20
check("9 step6 輪の基準振動はエルミート内積で直交、自分とは N（N = 3, 4, 5）", okort)
rr = sp.symbols("r")
check("9 step6 Σ_{n=1}^N r^n = r(1 − r^N)/(1 − r)（N = 5 で確認）", sp.simplify(sum(rr**n for n in range(1, 6)) - rr * (1 - rr**5) / (1 - rr)) == 0)
check("9 step4 θ 小で 2 sin(θ/2) ≈ θ、最大 2（θ = π）", sp.series(2 * sp.sin(th9 / 2), th9, 0, 2).removeO() == th9 and 2 * sp.sin(sp.pi / 2) == 2)
vals91 = [2 * sp.sin(sp.pi * j / 10) for j in range(1, 5)]
check("9.1 N = 4：2 sin 18°, 36°, 54°, 72° = 0.618, 1.176, 1.618, 1.902", all(abs(float(v) - w) < 0.001 for v, w in zip(vals91, [0.618, 1.176, 1.618, 1.902])) and all(sp.simplify(Kfix(4) * M([sp.sin(n * j * sp.pi / 5) for n in range(1, 5)]) - 4 * sp.sin(j * sp.pi / 10)**2 * M([sp.sin(n * j * sp.pi / 5) for n in range(1, 5)])) == sp.zeros(4, 1) for j in range(1, 5)))
check("9.2 cos((n+1)θ) + cos((n−1)θ) = 2 cos nθ cos θ", sp.simplify(sp.expand_trig(sp.cos((nn9 + 1) * th9) + sp.cos((nn9 - 1) * th9) - 2 * sp.cos(nn9 * th9) * sp.cos(th9))) == 0)
v4 = [M([1, 1, 1, 1]), M([0, -1, 0, 1]), M([1, 0, -1, 0]), M([-1, 1, -1, 1])]
ev4 = [0, 2, 2, 4]
check("9.3 輪 N = 4：固有値 0, 2, 2, 4（ω = 0, √2, √2, 2）、実数の形はどれも直交", all(Kring(4) * v4[i] == ev4[i] * v4[i] for i in range(4)) and all(v4[i].dot(v4[j]) == 0 for i in range(4) for j in range(i + 1, 4)) and [2 * sp.sin(sp.pi * j / 4) for j in range(4)] == [0, r2, 2, r2])
check("9.4 3.0e-10 × 1.0e13 = 3.0e3 m/s、ω_max = 2.0e13、λ = 6.0e-10 m", abs(3.0e-10 * 1.0e13 - 3.0e3) < 1e-9 and 2 * 1.0e13 == 2.0e13 and abs(2 * 3.0e-10 - 6.0e-10) < 1e-20)

# ── 第10節 ────────────────────────────────────────
mm0, kk0, F0s, ww = sp.symbols("m k F0 omega", positive=True)
w1s, w2s = kk0 / mm0, 3 * kk0 / mm0
u1v = M([1, 1]) / r2; u2v = M([1, -1]) / r2
def xs_of(F):
    f1 = u1v.dot(F) / mm0; f2 = u2v.dot(F) / mm0
    return f1 / (w1s - ww**2) * u1v + f2 / (w2s - ww**2) * u2v
x10 = xs_of(M([F0s, 0]))
check("10 例題 x1 = (F0/2m)(1/(ω1² − ω²) + 1/(ω2² − ω²))、x2 は差", sp.simplify(x10[0] - F0s / (2 * mm0) * (1 / (w1s - ww**2) + 1 / (w2s - ww**2))) == 0 and sp.simplify(x10[1] - F0s / (2 * mm0) * (1 / (w1s - ww**2) - 1 / (w2s - ww**2))) == 0)
Kc = kk0 * M([[2, -1], [-1, 2]])
check("10 例題 x が運動方程式 m x'' = −Kx + F cos ωt の定常解（振幅で −mω² X = −K X + F）", sp.simplify(-mm0 * ww**2 * x10 + Kc * x10 - M([F0s, 0])) == sp.zeros(2, 1))
check("10 例題 ω → 0 で x1 = 2F0/(3k)、x2 = F0/(3k)", sp.simplify(x10.subs(ww, 0) - M([2 * F0s / (3 * kk0), F0s / (3 * kk0)])) == sp.zeros(2, 1))
check("10 step3 ω² = 2k/m で x1 = 0、x2 = −F0/k、ばねの力 k(x2 − x1) = −F0", sp.simplify(x10[0].subs(ww, sp.sqrt(2 * kk0 / mm0))) == 0 and sp.simplify(x10[1].subs(ww, sp.sqrt(2 * kk0 / mm0)) + F0s / kk0) == 0)
xs4 = xs_of(M([F0s, F0s]))
check("10 step4 F = (F0, F0)：f2 = 0、x1 = x2 = (F0/m)/(ω1² − ω²)", u2v.dot(M([F0s, F0s])) == 0 and sp.simplify(xs4[0] - F0s / mm0 / (w1s - ww**2)) == 0 and sp.simplify(xs4[1] - xs4[0]) == 0)
gg0 = sp.symbols("gamma", positive=True)
qf10 = sp.Function("q")(sp.symbols("t"))
import math
def amp(w, s, g=0.1):
    z1 = 1 / complex(1 - w * w, -g * w); z2 = 1 / complex(3 - w * w, -g * w)
    return abs(0.5 * (z1 + s * z2))
check("10 図10.1 ω = 1 で |x1| ≈ 5.0、ω = √3 で ≈ 2.9、ω = √2 で |x1| が小さい（< 0.3）", abs(amp(1.0, 1) - 5.0) < 0.1 and abs(amp(math.sqrt(3), 1) - 2.9) < 0.1 and amp(math.sqrt(2), 1) < 0.3 and abs(amp(0, 1) - 2 / 3) < 1e-9 and abs(amp(0, -1) - 1 / 3) < 1e-9)
x101 = xs_of(M([0, F0s]))
check("10.1 x1 は差、x2 は和、ω² = 2k/m で x2 = 0", sp.simplify(x101[0] - F0s / (2 * mm0) * (1 / (w1s - ww**2) - 1 / (w2s - ww**2))) == 0 and sp.simplify(x101[1] - F0s / (2 * mm0) * (1 / (w1s - ww**2) + 1 / (w2s - ww**2))) == 0 and sp.simplify(x101[1].subs(ww, sp.sqrt(2 * kk0 / mm0))) == 0)
check("10.2 (1, √2, 1)·F = √2F0、(1, 0, −1)·F = 0、(1, −√2, 1)·F = −√2F0", M([1, r2, 1]).dot(M([0, F0s, 0])) == r2 * F0s and M([1, 0, -1]).dot(M([0, F0s, 0])) == 0 and M([1, -r2, 1]).dot(M([0, F0s, 0])) == -r2 * F0s)
Kb = M([[2, -1], [-1, 1]])
s5 = sp.sqrt(5)
vb1 = M([1, (1 + s5) / 2]); vb2 = M([1, (1 - s5) / 2])
check("10.3 λ² − 3λ + 1、固有値 (3 ∓ √5)/2、(1, (1 ± √5)/2)、内積/長さ ≈ 1.38 と 0.32", sp.expand(charpoly(Kb) - (lam**2 - 3 * lam + 1)) == 0 and sp.simplify(Kb * vb1 - (3 - s5) / 2 * vb1) == sp.zeros(2, 1) and sp.simplify(Kb * vb2 - (3 + s5) / 2 * vb2) == sp.zeros(2, 1) and abs(float(vb1.dot(M([1, 1])) / vb1.norm()) - 1.38) < 0.01 and abs(float(vb2.dot(M([1, 1])) / vb2.norm()) - 0.32) < 0.01 and abs(float(vb1.norm()) - 1.902) < 0.001 and abs(float(vb2.norm()) - 1.176) < 0.001)
check("10.4 Q1 = 10、Q2 = √3/0.1 ≈ 17", abs(1 / 0.1 - 10) < 1e-9 and abs(math.sqrt(3) / 0.1 - 17.3) < 0.05)

# ── 入口テスト ─────────────────────────────────────
Ae = M([[2, 1], [1, 3]]); Be = M([[1, -1], [0, 2]])
check("入口1 AB = (2 0; 1 5)、BA = (1 −2; 2 6)、det A = 5、A^{-1} = (1/5)(3 −1; −1 2)、det(AB) = 10", Ae * Be == M([[2, 0], [1, 5]]) and Be * Ae == M([[1, -2], [2, 6]]) and Ae.det() == 5 and Ae.inv() == M([[3, -1], [-1, 2]]) / 5 and (Ae * Be).det() == 10 and Be.det() == 2)
cc = sp.symbols("c")
check("入口2 (3 − c)² − 1 = 0 → c = 2, 4、解 (s, −s)、(s, s)", set(sp.solve((3 - cc)**2 - 1, cc)) == {2, 4} and M([[1, 1], [1, 1]]) * M([1, -1]) == sp.zeros(2, 1) and M([[-1, 1], [1, -1]]) * M([1, 1]) == sp.zeros(2, 1))
e1e = M([1, 1, 0]) / r2
u2e = M([1, 0, 1]) - M([1, 0, 1]).dot(e1e) * e1e
check("入口3 (1) (1,0,1) − (1/2)(1,1,0) = (1/2, −1/2, 1)、長さ √(3/2)、e2 = (1,−1,2)/√6；(2) P^{-1}AP = diag(1, −1)", sp.simplify(u2e - M([R(1, 2), -R(1, 2), 1])) == sp.zeros(3, 1) and sp.simplify(u2e.norm() - sp.sqrt(R(3, 2))) == 0 and sp.simplify(u2e / u2e.norm() - M([1, -1, 2]) / sp.sqrt(6)) == sp.zeros(3, 1) and M([[1, 1], [1, -1]]).inv() * M([[0, 1], [1, 0]]) * M([[1, 1], [1, -1]]) == sp.diag(1, -1) and M([[0, 1], [1, 0]]) * M([[1, 1], [1, -1]]) == M([[1, -1], [1, 1]]))
ze = 2 - I_
check("入口4 conj(2 − i) = 2 + i、|z|² = 5、1/z = (2 + i)/5、⟨(1,i), (1,−i)⟩ = 0、|(1,i)|² = 2", sp.conjugate(ze) == 2 + I_ and sp.expand(ze * sp.conjugate(ze)) == 5 and sp.simplify(1 / ze - (2 + I_) / 5) == 0 and herm_ip(M([1, I_]), M([1, -I_])) == 0 and herm_ip(M([1, I_]), M([1, I_])) == 2)
xe, ye = sp.symbols("x y", real=True); te = sp.symbols("t", real=True)
Ue = xe**2 - xe * ye + ye**2
check("入口5 cos 2t、2e^{−3t}、∂Fx/∂y = ∂Fy/∂x = 1、U = x² − xy + y²", sp.simplify(sp.diff(sp.cos(2 * te), te, 2) + 4 * sp.cos(2 * te)) == 0 and sp.simplify(sp.diff(2 * sp.exp(-3 * te), te) + 3 * 2 * sp.exp(-3 * te)) == 0 and sp.diff(-2 * xe + ye, ye) == 1 and sp.diff(xe - 2 * ye, xe) == 1 and sp.expand(-sp.diff(Ue, xe) - (-2 * xe + ye)) == 0 and sp.expand(-sp.diff(Ue, ye) - (xe - 2 * ye)) == 0)
# ── 到達テスト ─────────────────────────────────────
At1 = M([[1, 1], [-2, 4]]); Pt1 = M([[1, 1], [1, 2]])
nt = sp.symbols("n", positive=True, integer=True)
Ant = Pt1 * sp.diag(2**nt, 3**nt) * Pt1.inv()
check("到達1 λ² − 5λ + 6、(1,1)→2、(1,2)→3、P^{-1} = (2 −1; −1 1)、AP = (2 3; 2 6)、P^{-1}AP = diag(2,3)、A^n の式、tr 5、det 6", sp.expand(charpoly(At1) - (lam**2 - 5 * lam + 6)) == 0 and is_eig(At1, M([1, 1]), 2) and is_eig(At1, M([1, 2]), 3) and Pt1.inv() == M([[2, -1], [-1, 1]]) and At1 * Pt1 == M([[2, 3], [2, 6]]) and Pt1.inv() * At1 * Pt1 == sp.diag(2, 3) and sp.simplify(Ant - M([[2**(nt + 1) - 3**nt, -2**nt + 3**nt], [2**(nt + 1) - 2 * 3**nt, -2**nt + 2 * 3**nt]])) == sp.zeros(2, 2) and Ant.subs(nt, 1) == At1 and At1.trace() == 5 and At1.det() == 6)
Bt2 = M([[2, 1, 0], [0, 2, 0], [0, 0, 3]]); Ct2 = sp.diag(2, 2, 3)
check("到達2 B：固有値 2(2重), 3、固有ベクトル (1,0,0)・(0,0,1) だけで対角化できない；C はできる", Bt2.eigenvals() == {2: 2, 3: 1} and (Bt2 - 2 * sp.eye(3)).nullspace() == [M([1, 0, 0])] and (Bt2 - 3 * sp.eye(3)).nullspace() == [M([0, 0, 1])] and not Bt2.is_diagonalizable() and len((Ct2 - 2 * sp.eye(3)).nullspace()) == 2)
Jt = sp.ones(3, 3)
Qt3 = sp.Matrix.hstack(M([1, 1, 1]) / sp.sqrt(3), M([1, -1, 0]) / r2, M([1, 1, -2]) / sp.sqrt(6))
check("到達3 J の固有値 3, 0, 0、(1,1,1)・(1,−1,0)・(1,1,−2) が固有ベクトルで直交、Q^T J Q = diag(3,0,0)", Jt.eigenvals() == {3: 1, 0: 2} and is_eig(Jt, M([1, 1, 1]), 3) and is_eig(Jt, M([1, -1, 0]), 0) and is_eig(Jt, M([1, 1, -2]), 0) and sp.simplify(Qt3.T * Qt3 - sp.eye(3)) == sp.zeros(3, 3) and sp.simplify(Qt3.T * Jt * Qt3 - sp.diag(3, 0, 0)) == sp.zeros(3, 3))
Ht4 = M([[1, I_], [-I_, 1]])
z1r, z1i, z2r, z2i = sp.symbols("a b c d", real=True)
zt = M([z1r + I_ * z1i, z2r + I_ * z2i])
ip4 = herm_ip(zt, Ht4 * zt)
Ut4 = M([[1, 1], [I_, -I_]]) / r2
check("到達4 H はエルミート、⟨z,Hz⟩ = |z1|² + |z2|² − 2 Im(conj(z1) z2)（実数）、固有値 0 (1,i)、2 (1,−i)、U^†HU = diag(0,2)、R(θ)(1,i) = e^{−iθ}(1,i)", Ht4.H == Ht4 and sp.simplify(sp.im(ip4)) == 0 and sp.simplify(ip4 - (z1r**2 + z1i**2 + z2r**2 + z2i**2 - 2 * sp.im(sp.expand((z1r - I_ * z1i) * (z2r + I_ * z2i))))) == 0 and sp.expand(Ht4 * M([1, I_])) == sp.zeros(2, 1) and sp.expand(Ht4 * M([1, -I_]) - 2 * M([1, -I_])) == sp.zeros(2, 1) and sp.simplify(Ut4.H * Ht4 * Ut4 - sp.diag(0, 2)) == sp.zeros(2, 2) and sp.simplify((Rt * M([1, I_]) - sp.exp(-I_ * tt) * M([1, I_])).expand(complex=True)) == sp.zeros(2, 1))
At5 = M([[2, 2], [2, -1]])
xp5 = (2 * x_ + y_) / r5; yp5 = (-x_ + 2 * y_) / r5
ss = sp.symbols("s", real=True)
x1t, x2t = sp.symbols("x1 x2", real=True)
U5t = (3 * x1t**2 - 2 * x1t * x2t + ss * x2t**2) / 2
check("到達5 固有値 3 (2,1)、−2 (−1,2)、3x'² − 2y'² = 2x² + 4xy − y²、(0,1) で −1、F = −(3 −1; −1 s)x、正定値 ⇔ s > 1/3", is_eig(At5, M([2, 1]), 3) and is_eig(At5, M([-1, 2]), -2) and sp.expand(3 * xp5**2 - 2 * yp5**2 - (2 * x_**2 + 4 * x_ * y_ - y_**2)) == 0 and (M([0, 1]).T * At5 * M([0, 1]))[0] == -1 and sp.expand(M([-sp.diff(U5t, x1t), -sp.diff(U5t, x2t)]) + M([[3, -1], [-1, ss]]) * M([x1t, x2t])) == sp.zeros(2, 1) and sp.solve(sp.Gt(3 * ss - 1, 0), ss) == (sp.Rational(1, 3) < ss))
At6 = M([[-1, 2], [2, -1]])
x6t = M([sp.exp(te) + sp.exp(-3 * te), sp.exp(te) - sp.exp(-3 * te)])
E6t = R(1, 2) * M([[sp.exp(te) + sp.exp(-3 * te), sp.exp(te) - sp.exp(-3 * te)], [sp.exp(te) - sp.exp(-3 * te), sp.exp(te) + sp.exp(-3 * te)]])
check("到達6 固有値 1 (1,1)、−3 (1,−1)、解と初期値、e^{At}、x'' + 2x' + 5x：λ = −1 ± 2i", is_eig(At6, M([1, 1]), 1) and is_eig(At6, M([1, -1]), -3) and sp.simplify(x6t.diff(te) - At6 * x6t) == sp.zeros(2, 1) and x6t.subs(te, 0) == M([2, 0]) and sp.simplify((At6 * te).exp() - E6t) == sp.zeros(2, 2) and set(sp.solve(lam**2 + 2 * lam + 5, lam)) == {-1 + 2 * I_, -1 - 2 * I_} and sp.expand(charpoly(M([[0, 1], [-5, -2]])) - (lam**2 + 2 * lam + 5)) == 0)
kk_, kp_, mm_ = sp.symbols("k kp m", positive=True)
q1s, q2s = sp.symbols("q1 q2", real=True)
x1q = (q1s + q2s) / r2; x2q = (q1s - q2s) / r2
U7 = (kk_ * x1q**2 + kp_ * (x1q - x2q)**2 + kk_ * x2q**2) / 2
check("到達7 U = (m/2)(ω1²q1² + ω2²q2²)（ω1² = k/m、ω2² = (k + 2k')/m）、x1² + x2² = q1² + q2²、t = π/0.5 ≈ 6.3 s", sp.simplify(U7 - mm_ / 2 * (kk_ / mm_ * q1s**2 + (kk_ + 2 * kp_) / mm_ * q2s**2)) == 0 and sp.simplify(x1q**2 + x2q**2 - (q1s**2 + q2s**2)) == 0 and abs(float(sp.pi / sp.Rational(1, 2)) - 6.28) < 0.01)
K8t = kk_ * M([[1, -1], [-1, 1]]); M8t = sp.diag(mm_, 3 * mm_)
check("到達8 det = mω²(3mω² − 4k)、ω² = 4k/(3m) = k/μ（μ = 3m/4）、形 (3,−1)、質量をかけた内積 0、重心", sp.expand((K8t - om2 * M8t).det() - mm_ * om2 * (3 * mm_ * om2 - 4 * kk_)) == 0 and sp.simplify((K8t - 4 * kk_ / (3 * mm_) * M8t) * M([3, -1])) == sp.zeros(2, 1) and (M([1, 1]).T * M8t * M([3, -1]))[0] == 0 and sp.simplify(kk_ / (mm_ * 3 * mm_ / (4 * mm_)) - 4 * kk_ / (3 * mm_)) == 0)
vals9 = [2 * sp.sin(sp.pi * j / 12) for j in range(1, 6)]
check("到達9 N = 5：0.518, 1, 1.414, 1.732, 1.932、j = 5 の形 (0.5, −0.866, 1, −0.866, 0.5)", all(abs(float(v) - w) < 0.001 for v, w in zip(vals9, [0.518, 1.0, 1.414, 1.732, 1.932])) and all(abs(float(sp.sin(5 * n * sp.pi / 6)) - w) < 0.001 for n, w in zip(range(1, 6), [0.5, -0.866, 1, -0.866, 0.5])))
x10t = xs_of(M([F0s, -F0s]))
check("到達10 F = (F0, 0) の振幅（例題と同じ）、ω² = 2k/m で x1 = 0、F = (F0, −F0) では u1·F = 0", u1v.dot(M([F0s, -F0s])) == 0 and sp.simplify(u2v.dot(M([F0s, -F0s])) - r2 * F0s) == 0 and sp.simplify(x10t[0] + x10t[1]) == 0)

# ── 審査のあとに足した検算（役1〜6・役7の申し送り）──────────────
import numpy as np
kk_, mm_ = sp.symbols("k_s m_s", positive=True)
# 第2節：トレースと行列式は基底によらない（2-9）
A2 = sp.Matrix([[2, 1], [1, 2]]); P2 = sp.Matrix([[1, 2], [3, 1]])
B2 = P2.inv() * A2 * P2
check("2-9 P⁻¹AP でトレースと行列式が変わらない", B2.trace() == A2.trace() and sp.simplify(B2.det() - A2.det()) == 0)
for nn in (2, 4):
    lmb = sp.symbols("lmb")
    check(f"1 det(I − λI) = (1 − λ)^{nn}（n = {nn}）", sp.expand((sp.eye(nn) - lmb * sp.eye(nn)).det() - (1 - lmb)**nn) == 0)
# 第3節 式を読む：例題の Q で QᵀQ = I、D の対角の和 = A の対角の和
Q3 = sp.Matrix([[1, 1], [1, -1]]) / sp.sqrt(2)
check("3 式を読む：例題の Q は QᵀQ = Q² = I、tr D = 3 + 1 = tr A = 4", sp.simplify(Q3.T * Q3 - sp.eye(2)) == sp.zeros(2) and sp.simplify(Q3 * Q3 - sp.eye(2)) == sp.zeros(2) and (Q3.T * A2 * Q3).applyfunc(sp.simplify) == sp.diag(3, 1))
# 第5節：5.3(1) の力は保存力で、∂F1/∂x2 = ∂F2/∂x1 = k_c
kc_, x1_, x2_ = sp.symbols("k_c x_1 x_2", real=True)
U53 = (kk_ * x1_**2 + kc_ * (x2_ - x1_)**2 + kk_ * x2_**2) / 2
F1 = -sp.diff(U53, x1_); F2 = -sp.diff(U53, x2_)
check("5.3(1) F_i = −∂U/∂x_i、∂F1/∂x2 = ∂F2/∂x1 = k_c", sp.simplify(sp.diff(F1, x2_) - kc_) == 0 and sp.simplify(sp.diff(F2, x1_) - kc_) == 0)
# 第6節：e^{Dt} は対角行列（対角でない成分は0のまま）
D6 = sp.diag(-1, 3)
check("6 e^{Dt} の対角でない成分は0", sp.simplify((D6 * t).exp() - sp.diag(sp.exp(-t), sp.exp(3 * t))) == sp.zeros(2))
# 第8節 式を読む：U = (k/2)(x1² + (x1 − x2)² + x2²) = (k/2)(q1² + 3q2²)
q1_, q2_ = sp.symbols("q_1 q_2", real=True)
xs = {x1_: (q1_ + q2_) / sp.sqrt(2), x2_: (q1_ - q2_) / sp.sqrt(2)}
check("8 式を読む：U = (k/2)(q1² + 3q2²)", sp.simplify(((kk_ / 2) * (x1_**2 + (x1_ - x2_)**2 + x2_**2)).subs(xs) - (kk_ / 2) * (q1_**2 + 3 * q2_**2)) == 0)
# 第9節：長い波長で λ/T = a√(k/m)、j と N − j（輪）の縮退、両端固定で ω_N < 2√(k/m)
th_ = sp.symbols("theta", positive=True)
check("9 長い波長：ω ≈ √(k/m) θ、λ/T = λω/2π = a√(k/m)", sp.limit(2 * sp.sin(th_ / 2) / th_, th_, 0) == 1)
NN = 7
check("9 輪の列：θ_j と θ_{N−j} で sin²(θ/2) が等しい（N = 7）", all(abs(math.sin(math.pi * j / NN)**2 - math.sin(math.pi * (NN - j) / NN)**2) < 1e-12 for j in range(1, NN)))
check("9 両端固定：ω_N = 2√(k/m) sin(Nπ/(2(N+1))) < 2√(k/m)", all(math.sin(N * math.pi / (2 * (N + 1))) < 1 for N in range(1, 30)))
check("9 j = N の形 sin(nNπ/(N+1)) の符号が交互（N = 6）", all(math.sin(n * 6 * math.pi / 7) * math.sin((n + 1) * 6 * math.pi / 7) < 0 for n in range(1, 6)))
# 第10節 式を読む：n = 1 で第3巻の強制振動の振幅に戻る
w1_, w_ = sp.symbols("omega_1 omega", positive=True)
F1_ = sp.symbols("F_1", positive=True)
check("10 式を読む：n = 1 で f_1/(ω1² − ω²) = F1/(m(ω1² − ω²))", sp.simplify((F1_ / mm_) / (w1_**2 - w_**2) - F1_ / (mm_ * (w1_**2 - w_**2))) == 0)

print("すべて OK" if ok_all else "NG があります")
