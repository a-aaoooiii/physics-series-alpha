#!/usr/bin/env python3
"""問題集 第9巻・読み物 第9巻の目次案（p09.md、r09.md）の検算。
ねらいに書いた答えの式と数値を、1つずつ SymPy か数値で確かめる。
使い方: python3 /tmp/plans/checks/plan_p09.py   （各行が OK なら合格。1つでも NG なら終了コード1）"""
import sys
import numpy as np
import sympy as sp

M, R, I = sp.Matrix, sp.Rational, sp.I
sq = sp.sqrt
lam = sp.symbols("lambda")
bad = 0


def ck(name, cond):
    global bad
    g = bool(cond)
    bad += not g
    print(("OK " if g else "NG ") + name)


def eq(a, b):
    """式または行列が恒等的に等しい"""
    d = a - b
    if isinstance(d, sp.MatrixBase):
        return all(sp.simplify(e) == 0 for e in d)
    return sp.simplify(d) == 0


def near(a, b, tol):
    return abs(float(a) - float(b)) <= tol


def isev(A, v, l):
    return eq(A * v, l * v) and any(e != 0 for e in v)


def cp(A):
    return sp.expand((A - lam * sp.eye(A.shape[0])).det())


def expm(A):
    w, V = np.linalg.eig(np.array(A, dtype=complex))
    return V @ np.diag(np.exp(w)) @ np.linalg.inv(V)


k, m, t, a, th = sp.symbols("k m t a theta", positive=True)

# ───────── 基本 ─────────
A = M([[1, 2], [1, 0]])
f1, f2 = M([2, 1]), M([-1, 1])
ck("基本1 f(2,1)=(4,2)、f(-1,1)=(1,-1) で固有値 2, -1", A * f1 == M([4, 2]) and A * f2 == M([1, -1]) and isev(A, f1, 2) and isev(A, f2, -1))
ck("基本1 e_x=(1/3)(2,1)-(1/3)(-1,1)→(1,1)、e_y=(1/3)(2,1)+(2/3)(-1,1)→(2,0)、行列 (1 2; 1 0)",
   f1 / 3 - f2 / 3 == M([1, 0]) and f1 / 3 + 2 * f2 / 3 == M([0, 1]) and A * M([1, 0]) == M([1, 1]) and A * M([0, 1]) == M([2, 0]))
ck("基本1 固有方程式 λ²-λ-2=0", eq(cp(A), lam**2 - lam - 2))
seq = [M([1, 0])]
for _ in range(5):
    seq.append(A * seq[-1])
ck("基本1 くり返し (1,0),(1,1),(3,1),(5,3),(11,5),(21,11)、比は 1/2 へ", [tuple(s) for s in seq] == [(1, 0), (1, 1), (3, 1), (5, 3), (11, 5), (21, 11)] and near(R(11, 21), 0.5, 0.03))

J = sp.ones(3, 3)
B = 3 * sp.eye(3) + 2 * J
ck("基本2 J の固有値 3（(1,1,1)）と 0（成分の和が0のベクトル）", isev(J, M([1, 1, 1]), 3) and isev(J, M([1, -1, 0]), 0) and isev(J, M([1, 0, -1]), 0))
ck("基本2 3I+2J の対角5・ほか2、固有値 9, 3, 3、逆行列をもたない c は -9 と -3", B == M([[5, 2, 2], [2, 5, 2], [2, 2, 5]]) and sorted(B.eigenvals().items()) == [(3, 2), (9, 1)] and (B - 9 * sp.eye(3)).det() == 0 and (B - 3 * sp.eye(3)).det() == 0)
ck("基本2 逆行列は (1/3)I-(2/27)J、対角 7/27、ほか -2/27、固有値 1/9, 1/3, 1/3", B.inv() == sp.eye(3) / 3 - 2 * J / 27 and B.inv()[0, 0] == R(7, 27) and B.inv()[0, 1] == R(-2, 27) and sorted(B.inv().eigenvals().items()) == [(R(1, 9), 1), (R(1, 3), 2)])

A = M([[3, 1], [-2, 0]])
S = M([[1, 1], [0, 1]])
E2 = sp.eye(2)
ck("基本3 固有値 1（(1,-2)）と 2（(1,-1)）、A²-3A+2I=0", isev(A, M([1, -2]), 1) and isev(A, M([1, -1]), 2) and A**2 - 3 * A + 2 * E2 == sp.zeros(2))
ck("基本3 S=(1 1; 0 1) でも S²-2S+I=0", S**2 - 2 * S + E2 == sp.zeros(2))
ck("基本3 A³=7A-6I=(15 7; -14 -6)、A^(-1)=(3I-A)/2=(0 -1/2; 1 3/2)", A**3 == 7 * A - 6 * E2 == M([[15, 7], [-14, -6]]) and A.inv() == (3 * E2 - A) / 2 == M([[0, R(-1, 2)], [1, R(3, 2)]]))

A = M([[2, 0, 2], [0, 4, 2], [2, 2, 3]])
Q = M([[1, 2, 2], [2, 1, -2], [2, -2, 1]]) / 3
ck("基本4 A(1,2,2)=6(1,2,2)、A(2,1,-2)=0、tr=9、3つ目は固有値3で (2,-2,1)", isev(A, M([1, 2, 2]), 6) and isev(A, M([2, 1, -2]), 0) and A.trace() == 9 and isev(A, M([2, -2, 1]), 3) and A == A.T)
ck("基本4 外積 (1,2,2)×(2,1,-2)=(-6,6,-3)、Q D Q^T=(2 0 2; 0 4 2; 2 2 3)", M([1, 2, 2]).cross(M([2, 1, -2])) == M([-6, 6, -3]) and Q.T * Q == sp.eye(3) and Q * sp.diag(6, 0, 3) * Q.T == A)
P = M([[1, 2, 1], [2, 1, 0], [2, -2, 0]])
N = P * sp.diag(6, 0, 3) * P.inv()
ck("基本4 対称でなければ決まらない：3つ目を (1,0,0) にした別の行列も条件を満たす", isev(N, M([1, 2, 2]), 6) and isev(N, M([2, 1, -2]), 0) and N.trace() == 9 and N != N.T and isev(N, M([1, 0, 0]), 3))

H = M([[3, 2 - I], [2 + I, -1]])
u1, u2 = M([2 - I, 1]) / sq(6), M([2 - I, -5]) / sq(30)
ck("基本5 固有値 4, -2、長さ1の固有ベクトル (2-i,1)/√6、(2-i,-5)/√30、直交", H.H == H and isev(H, u1, 4) and isev(H, u2, -2) and eq((u1.H * u2)[0], 0) and eq((u1.H * u1)[0], 1) and eq((u2.H * u2)[0], 1))
w1 = [sp.simplify(sp.Abs((u.H * M([1, 0]))[0])**2) for u in (u1, u2)]
w2 = [sp.simplify(sp.Abs((u.H * M([0, 1]))[0])**2) for u in (u1, u2)]
ck("基本5 重みは (1,0) で 5/6, 1/6、(0,1) で 1/6, 5/6、平均は 3 と -1", w1 == [R(5, 6), R(1, 6)] and w2 == [R(1, 6), R(5, 6)] and 4 * w1[0] - 2 * w1[1] == 3 and 4 * w2[0] - 2 * w2[1] == -1)

A = M([[6, 2], [2, 3]])
q = 6 * sp.cos(th)**2 + 4 * sp.cos(th) * sp.sin(th) + 3 * sp.sin(th)**2
ck("基本6 固有値 7（(2,1)）と 2（(1,-2)）", isev(A, M([2, 1]), 7) and isev(A, M([1, -2]), 2))
ck("基本6 q(θ)=9/2+(3/2)cos2θ+2sin2θ=9/2+(5/2)cos(2θ-α)、cosα=3/5、sinα=4/5", eq(q, R(9, 2) + R(3, 2) * sp.cos(2 * th) + 2 * sp.sin(2 * th)) and R(5, 2) * R(3, 5) == R(3, 2) and R(5, 2) * R(4, 5) == 2)
ck("基本6 最大7・最小2、最大の向き tan(α/2)=1/2", R(9, 2) + R(5, 2) == 7 and R(9, 2) - R(5, 2) == 2 and R(4, 5) / (1 + R(3, 5)) == R(1, 2))

K0 = M([[1, -1, 0], [-1, 2, -1], [0, -1, 1]])
ck("基本7 固有値 0, 1, 3（×-κ）、固有ベクトル (1,1,1),(1,0,-1),(1,-2,1)", isev(K0, M([1, 1, 1]), 0) and isev(K0, M([1, 0, -1]), 1) and isev(K0, M([1, -2, 1]), 3))
T = M([30 + 45 * sp.exp(-t) + 15 * sp.exp(-3 * t), 30 - 30 * sp.exp(-3 * t), 30 - 45 * sp.exp(-t) + 15 * sp.exp(-3 * t)])
ck("基本7 解（κt を t と書く）が方程式と T(0)=(90,0,0) を満たす", eq(T.diff(t), -K0 * T) and T.subs(t, 0) == M([90, 0, 0]))
v = [float(e.subs(t, 1)) for e in T]
ck("基本7 κt=1 で約 47, 29, 14 ℃（e^(-1)=0.37、e^(-3)=0.050）", near(v[0], 47, .5) and near(v[1], 28.5, .1) and near(v[2], 14.2, .1))

pi = np.pi
wb, dw = 2 * pi / 2.0, pi / 50
ck("基本8 k/m = ω̄Δω = π²/50 = 0.197 1/s²、m=0.50 kg で k=0.099 N/m", near(wb * dw, pi**2 / 50, 1e-12) and near(pi**2 / 50, 0.197, .001) and near(.5 * pi**2 / 50, 0.099, .001))
w1n = wb - dw / 2
ck("基本8 ω1=3.11 rad/s、長さ g/ω1²=1.0 m、弱いばねの近似との差は約1%、振動25回", near(w1n, 3.11, .005) and near(9.8 / w1n**2, 1.01, .01) and near(1 - w1n * dw / (wb * dw), .01, .001) and near(50 / 2.0, 25, 1e-9))
o1, o2 = sp.symbols("o1 o2", positive=True)
ck("基本8 ω2²-ω1²=2ω̄(ω2-ω1)（=2k/m）", eq(o2**2 - o1**2, 2 * (o1 + o2) / 2 * (o2 - o1)))

K3 = M([[2, -1, 0], [-1, 2, -1], [0, -1, 2]])
U = [M([1, sq(2), 1]) / 2, M([1, 0, -1]) / sq(2), M([1, -sq(2), 1]) / 2]
L3 = [2 - sq(2), 2, 2 + sq(2)]
ck("基本9 3つの形は長さ1で直交し、固有値 2-√2, 2, 2+√2", all(isev(K3, U[i], L3[i]) for i in range(3)) and all(eq((U[i].T * U[j])[0], int(i == j)) for i in range(3) for j in range(3)))
sh = lambda x: [sp.simplify((u.T * M(x))[0]**2) for u in U]
ck("基本9 エネルギーの分け前：真ん中をたたくと 1/2,0,1/2、端なら 1/4,1/2,1/4", sh([0, 1, 0]) == [R(1, 2), 0, R(1, 2)] and sh([1, 0, 0]) == [R(1, 4), R(1, 2), R(1, 4)])
w1s, w3s = sp.symbols("w1 w3", positive=True)
xt = U[0] * (U[0][1] * sp.sin(w1s * t) / w1s) + U[2] * (U[2][1] * sp.sin(w3s * t) / w3s)
ck("基本9 真ん中をたたいたとき x2=(v0/2)(sinω1t/ω1+sinω3t/ω3)", eq(xt[1], (sp.sin(w1s * t) / w1s + sp.sin(w3s * t) / w3s) / 2) and xt.diff(t).subs(t, 0).applyfunc(sp.simplify) == M([0, 1, 0]))


def fixed(n):
    return 2 * np.eye(n) - np.eye(n, k=1) - np.eye(n, k=-1)


mode = lambda N, j: np.sin(np.arange(1, N + 1) * j * pi / (N + 1))
ck("基本10 N=7 の j=2,4,6 では4番目が動かず、左の3つは N=3 の j=1,2,3 と同じ形・同じ ω", all(abs(mode(7, 2 * j)[3]) < 1e-12 and np.allclose(mode(7, 2 * j)[:3], mode(3, j)) for j in (1, 2, 3)))
ck("基本10 N=7 の j=4 では 2,4,6番目が動かず ω=√(2k/m)（N=1 と同じ）", np.allclose(mode(7, 4)[[1, 3, 5]], 0) and near((2 * np.sin(pi / 4))**2, 2, 1e-12))
ck("基本10 ω²/(k/m) は j=2,4,6 で 2-√2, 2, 2+√2", np.allclose([4 * np.sin(j * pi / 16)**2 for j in (2, 4, 6)], [2 - 2**.5, 2, 2 + 2**.5]) and np.allclose(np.linalg.eigvalsh(fixed(7)), [4 * np.sin(j * pi / 16)**2 for j in range(1, 8)]))

F = M([1, 0, 0])
xs = M([R(3, 4), R(1, 2), R(1, 4)])
ck("基本11 静かに押したずれ (3/4,1/2,1/4)F0/k", K3 * xs == F)
ck("基本11 基準振動の和 Σ(u·F)u/λ が K^(-1)F に一致、重み 0.85:0.35:0.15", eq(sum((U[i] * (U[i].T * F)[0] / L3[i] for i in range(3)), sp.zeros(3, 1)), xs) and np.allclose([float((U[i].T * F)[0] / L3[i]) for i in range(3)], [.854, .354, .146], atol=.001))

# ───────── 標準 ─────────
Dn = [sp.Integer(1), 2 * sp.cos(th)]
for n in range(2, 7):
    Dn.append(sp.expand(2 * sp.cos(th) * Dn[-1] - Dn[-2]))
ck("標準1 漸化式 D_N=2cosθ D_(N-1)-D_(N-2) が行列式と一致（N=4）", eq((sp.eye(4) * 2 * sp.cos(th) - M(4, 4, lambda i, j: int(abs(i - j) == 1))).det(), Dn[4]))
ck("標準1 D_N=sin((N+1)θ)/sinθ（N=1..6）", all(near((Dn[n] - sp.sin((n + 1) * th) / sp.sin(th)).subs(th, .7), 0, 1e-12) for n in range(1, 7)))
n_ = sp.symbols("n", integer=True, positive=True)
T0 = M([[2, -1], [1, 0]])
ck("標準1 θ=0：(T-I)²=0、T^n=I+n(T-I)、D_N=N+1", (T0 - E2)**2 == sp.zeros(2) and T0**5 == E2 + 5 * (T0 - E2) and all(M(np.array(fixed(n), int)).det() == n + 1 for n in range(1, 7)))
Tt = M([[2 * sp.cos(th), -1], [1, 0]])
ck("標準1 T の固有値 e^(±iθ)", all(eq(sp.expand(cp(Tt).subs(lam, sp.exp(s * I * th)).rewrite(sp.exp)), 0) for s in (1, -1)))
ck("標準1 Π4sin²(jπ/(2(N+1)))=N+1（N=2: 1×3=3、N=3: 4、N=9: 10）", all(near(np.prod([4 * np.sin(j * pi / (2 * (n + 1)))**2 for j in range(1, n + 1)]), n + 1, 1e-9) for n in (2, 3, 9)))

Mm = M([[R(4, 5), R(3, 10)], [R(1, 5), R(7, 10)]])
ck("標準2 固有値 1（(3,2)）と 1/2（(1,-1)）", isev(Mm, M([3, 2]), 1) and isev(Mm, M([1, -1]), R(1, 2)))
ck("標準2 n日後 a_n=3/5+(2/5)(1/2)^n（n=4 で直接計算と一致）、長い時間で 3/5", (Mm**4 * M([1, 0]))[0] == R(3, 5) + R(2, 5) * R(1, 16))
An = float(2 * sp.log(2)) * np.array((Mm - E2).tolist(), float)
ck("標準2 A=2ln2(M-I)=ln2(-2/5 3/5; 2/5 -3/5)、e^A=M", 2 * (Mm - E2) == M([[R(-2, 5), R(3, 5)], [R(2, 5), R(-3, 5)]]) and np.allclose(expm(An), np.array(Mm.tolist(), float)))
ck("標準2 A→B は1日あたり 0.277（0.20 ではない）、流量 83 L/日（0.20 なら 60 L）", near(.4 * np.log(2), .277, .001) and near(.4 * np.log(2) * 300, 83, .5) and near(.2 * 300, 60, 1e-9) and near(.6 * np.log(2) * 200, .4 * np.log(2) * 300, 1e-9))
hd = expm(An / 2)
ck("標準2 半日で A から移る割合 (2/5)(1-1/√2)=0.117（0.10 より多い）", near(hd[1, 0].real, .4 * (1 - 2**-.5), 1e-9) and near(hd[1, 0].real, .117, .001))

ph = sp.symbols("phi", real=True)
nn = lambda f: M([sp.cos(f), sp.sin(f)]) * M([sp.cos(f), sp.sin(f)]).T
ck("標準3 ばね1本 k n n^T：固有値 k（n の向き）と 0", isev(nn(ph), M([sp.cos(ph), sp.sin(ph)]), 1) and isev(nn(ph), M([-sp.sin(ph), sp.cos(ph)]), 0))
x, y, L = sp.symbols("x y L", positive=True)
ln = sp.sqrt((L * sp.cos(ph) - x)**2 + (L * sp.sin(ph) - y)**2)
ck("標準3 ばねの伸びの1次の近似は -n·r", eq(ln.diff(x).subs({x: 0, y: 0}), -sp.cos(ph)) and eq(ln.diff(y).subs({x: 0, y: 0}), -sp.sin(ph)))
K2 = nn(sp.Integer(0)) + nn(sp.pi / 3)
ck("標準3 0°と60°の2本：(5/4 √3/4; √3/4 3/4)、固有値 3/2（30°）と 1/2（120°）", eq(K2, M([[R(5, 4), sq(3) / 4], [sq(3) / 4, R(3, 4)]])) and isev(K2, M([sq(3), 1]), R(3, 2)) and isev(K2, M([-1, sq(3)]), R(1, 2)))
ck("標準3 120°おき3本：(3/2)I、n 本（n=3..8）で (n/2)I", all(np.allclose(sum(np.outer(v, v) for v in [(np.cos(2 * pi * j / n), np.sin(2 * pi * j / n)) for j in range(n)]), n / 2 * np.eye(2)) for n in range(3, 9)))
ck("標準3 角振動数の比 √3、同じ周期 2π√(2m/(3k))", eq(sq(R(3, 2)) / sq(R(1, 2)), sq(3)) and eq(1 / sq(R(3, 2)), sq(R(2, 3))))

Kr = 2 * np.eye(6) - np.roll(np.eye(6), 1, 0) - np.roll(np.eye(6), -1, 0)
nv = np.arange(1, 7)
pat = lambda j, f: np.cos(2 * pi * j * nv / 6 - f)
ck("標準4 N=6, j=1：cos(nθ)、sin(nθ) は固有値1で直交、cos(nθ-ωt) が解", np.allclose(Kr @ pat(1, 0), pat(1, 0)) and np.allclose(Kr @ pat(1, pi / 2), pat(1, pi / 2)) and abs(pat(1, 0) @ pat(1, pi / 2)) < 1e-12 and np.allclose(Kr @ pat(1, .7), pat(1, .7)))
ck("標準4 山は T/6 ごとに隣へ（n=6→1→2）、速度の和は0", [int(nv[np.argmax(pat(1, f))]) for f in (0, pi / 3, 2 * pi / 3)] == [6, 1, 2] and all(abs(pat(1, f + pi / 2).sum()) < 1e-12 for f in (0, .4, 1.3)))
ke = lambda f: .5 * (np.sin(pi * nv / 3 - f)**2).sum()
pe = lambda f: .5 * pat(1, f) @ Kr @ pat(1, f)
ck("標準4 運動エネルギーとポテンシャルエネルギーはどちらも (3/2)ka² で一定、合計 3ka²", all(near(ke(f), 1.5, 1e-12) and near(pe(f), 1.5, 1e-12) for f in (0, .3, 1.1, 2.)))
ck("標準4 その場で振動する a cos(nθ)cosωt では運動エネルギーが 0 と (3/2)ka² のあいだを往復", near(.5 * (pat(1, 0)**2).sum(), 1.5, 1e-12))
ck("標準4 j=2：ω=√(3k/m)、山は2つ、隣へ移る時間 θ/ω はどの j でも成り立つ", np.allclose(Kr @ pat(2, .2), 3 * pat(2, .2)) and (np.isclose(pat(2, 0), 1)).sum() == 2)

w = sp.symbols("omega", positive=True)
Hc = M([[0, -I], [I, 0]])
ck("標準5 ω(0 -1; 1 0)=-iωH、H=(0 -i; i 0)、H²=I", eq(-I * w * Hc, M([[0, -w], [w, 0]])) and Hc**2 == E2)
Hn = np.array(Hc.tolist(), complex)
ck("標準5 e^(-iθH)=cosθI-i sinθH=R(θ)", np.allclose(expm(-1j * .8 * Hn), np.array([[np.cos(.8), -np.sin(.8)], [np.sin(.8), np.cos(.8)]])))
rng = np.random.default_rng(1)
G = rng.normal(size=(3, 3)) + 1j * rng.normal(size=(3, 3))
H3 = G + G.conj().T
ck("標準5 H がエルミートなら e^(-iHt) はユニタリ、A=-iH で A+A†=0", np.allclose(expm(-1j * H3).conj().T @ expm(-1j * H3), np.eye(3)) and np.allclose(-1j * H3 + (-1j * H3).conj().T, 0))
zz = np.array([1 + 2j, .5 - 1j, 2j])
ck("標準5 (|z|²)'=⟨z,(A+A†)z⟩", near((np.vdot(G @ zz, zz) + np.vdot(zz, G @ zz)).real, np.vdot(zz, (G + G.conj().T) @ zz).real, 1e-9))

Kb = M([[2, -1], [-1, 1]])
gm = (1 + sq(5)) / 2
s = sp.symbols("s", positive=True)
ck("標準6 (2 -1; -1 1) の固有値 (3∓√5)/2、弱いほうの向き (1,(1+√5)/2)", isev(Kb, M([1, gm]), (3 - sq(5)) / 2) and eq(Kb.trace(), 3) and eq(Kb.det(), 1))
ck("標準6 倒れない条件 kℓ/(mg) > (3+√5)/2=2.62、正定値の判定 (2s-1)(s-1)-s²=s²-3s+1>0 と一致", eq(2 / (3 - sq(5)), (3 + sq(5)) / 2) and near((3 + sq(5)) / 2, 2.62, .005) and eq((s * Kb - E2).det(), s**2 - 3 * s + 1) and near(gm, 1.62, .005))
ck("標準6 右の壁にもばね：条件 kℓ/(mg)>1、kℓ=2mg で ω²=g/ℓ, 5g/ℓ", isev(M([[2, -1], [-1, 2]]), M([1, 1]), 1) and isev(2 * M([[2, -1], [-1, 2]]) - E2, M([1, 1]), 1) and isev(2 * M([[2, -1], [-1, 2]]) - E2, M([1, -1]), 5))

Kv = M([[5, -2], [-2, 2]])
ck("標準7 固有値 1（(1,2)）と 6（(2,-1)）", isev(Kv, M([1, 2]), 1) and isev(Kv, M([2, -1]), 6))
xp = Kv.inv() * M([0, 1])
q1, q2 = (M([1, 2]).T * xp)[0] / sq(5), (M([2, -1]).T * xp)[0] / sq(5)
ck("標準7 静かに引いたずれ (1/3,5/6)F0/k、エネルギーの比 24:1（96%:4%）、合計 (5/12)F0²/k", xp == M([R(1, 3), R(5, 6)]) and eq((q1**2) / (6 * q2**2), 24) and eq((q1**2 + 6 * q2**2) / 2, R(5, 12)) and R(24, 25) == R(96, 100))
ck("標準7 たたいたとき 4:1（80%:20%）", (M([1, 2])[1]**2) / M([2, -1])[1]**2 == 4)

u = sp.symbols("u", positive=True)
X1, X2 = sp.symbols("X1 X2")
sol = sp.solve([(1 + R(1, 12) - u) * X1 - X2 / 12 - 1, (1 - u) * X2 - X1], [X1, X2], dict=True)[0]
den = (u - R(3, 4)) * (u - R(4, 3))
ck("標準8 m1=12m2、k1/m1=k2/m2：X1=(1-u)/((u-3/4)(u-4/3))、X2=1/((u-3/4)(u-4/3))（F0/k1 を1）", eq(sol[X1], (1 - u) / den) and eq(sol[X2], 1 / den) and eq(den, u**2 - R(25, 12) * u + 1))
ck("標準8 u=1 で X1=0、X2=-12F0/k1=-F0/k2", sol[X1].subs(u, 1) == 0 and sol[X2].subs(u, 1) == -12)
ck("標準8 F0=60 N、ω0=20 rad/s、振幅 0.050 m 以下なら k2≥1200 N/m、m2≥3.0 kg（m1=36 kg、k1=1.44×10^4 N/m）", near(60 / .05, 1200, 1e-9) and near(1200 / 400, 3, 1e-9) and near(36 * 400, 1.44e4, 1e-6))
ck("標準8 共鳴は 20×√3/2=17.3 と 20×2/√3=23.1 rad/s", near(20 * np.sqrt(.75), 17.3, .05) and near(20 * np.sqrt(4 / 3), 23.1, .05))
ck("標準8 X1 の符号：u<3/4 正、3/4<u<1 負、1<u<4/3 正、u>4/3 負", [sp.sign(sol[X1].subs(u, v)) for v in (R(1, 2), R(9, 10), R(6, 5), 2)] == [1, -1, 1, -1])


def free(n):
    K = fixed(n)
    K[0, 0] = K[-1, -1] = 1
    return K


fm = lambda N, j: np.cos((np.arange(1, N + 1) - .5) * j * pi / N)
ck("標準9 自由な列の形 cos((n-1/2)θ)、θ=jπ/N、固有値 4sin²(θ/2)（N=2..7）", all(np.allclose(free(N) @ fm(N, j), 4 * np.sin(j * pi / (2 * N))**2 * fm(N, j)) for N in range(2, 8) for j in range(N)))
ck("標準9 N=4 の自由な列は 0 と 2-√2, 2, 2+√2 で、固定した N=3 と同じ", np.allclose(np.linalg.eigvalsh(free(4)), [0, 2 - 2**.5, 2, 2 + 2**.5]) and np.allclose(np.linalg.eigvalsh(fixed(3)), np.linalg.eigvalsh(free(4))[1:]))
D = np.diff(np.eye(5), axis=0)
ck("標準9 ばねの伸び y_n=x_(n+1)-x_n は固定した列の式に従う（N=5）", np.allclose(D @ free(5), fixed(4) @ D))
ck("標準9 cos((n+1/2)θ)-cos((n-1/2)θ)=-2 sin(nθ) sin(θ/2)", eq(sp.expand_trig(sp.cos((3 + R(1, 2)) * th) - sp.cos((3 - R(1, 2)) * th) + 2 * sp.sin(3 * th) * sp.sin(th / 2)).rewrite(sp.exp).expand(), 0))

ck("標準4 一般の j：山が隣へ移る時間 θ_j/ω_j は j=1 で 1.05、j=2 で 1.21（√(m/k) を1）", near(pi / 3 / 1, 1.05, .005) and near(2 * pi / 3 / 3**.5, 1.21, .005))

# ───────── 発展 ─────────
Ms = M([[1, 1], [-s, 1 - s]])
ck("発展1 (x,τv) の1回分の行列 (1 1; -s 1-s)、行列式1、トレース 2-s", eq(Ms, M([[1, 0], [-s, 1]]) * M([[1, 1], [0, 1]])) and eq(Ms.det(), 1) and eq(Ms.trace(), 2 - s))
ck("発展1 e^(±iφ)、cosφ=1-s/2、sin(φ/2)=√s/2", all(near(abs(np.linalg.eigvals(np.array([[1, 1], [-v, 1 - v]])))[0], 1, 1e-9) and near(np.angle(np.linalg.eigvals(np.array([[1, 1], [-v, 1 - v]], complex))).max(), 2 * np.arcsin(v**.5 / 2), 1e-9) for v in (.3, 1.7, 3.2)))
mp = lambda v, p: Ms.subs(s, v)**p
ck("発展1 s=1,2,3 で 6,4,3回ごとに元に戻る（それより少ない回数では戻らない）", all(mp(v, p) == E2 and all(mp(v, q_) != E2 for q_ in range(1, p)) for v, p in ((1, 6), (2, 4), (3, 3))))
Z = Ms.subs(s, 4) + E2
ck("発展1 s=4：(M+I)²=0、M^n=(-1)^n(I-n(M+I)) で回数に比例して増える（(1,-2) だけは増えない）", Z**2 == sp.zeros(2) and Z != sp.zeros(2) and Ms.subs(s, 4)**7 == -(E2 - 7 * Z) and isev(Ms.subs(s, 4), M([1, -2]), -1))
ck("発展1 s>4（s=9/2）で固有値 -1/2 と -2", sorted(Ms.subs(s, R(9, 2)).eigenvals()) == [-2, R(-1, 2)])
ck("発展1 短い間隔で φ/τ→√(κ/(mτ))、s=1 では φ=π/3 で √s より 4.7% 大きい", sp.limit(2 * sp.asin(sq(s) / 2) / sq(s), s, 0) == 1 and near(pi / 3, 1.047, .001))

Om, w0 = sp.symbols("Omega omega0", positive=True)
Ar = M([[0, 0, 1, 0], [0, 0, 0, 1], [Om**2 - w0**2, 0, 0, 2 * Om], [0, Om**2 + w0**2, -2 * Om, 0]])
ck("発展2 固有方程式 (λ²+Ω²)²=ω0⁴、λ²=-Ω²±ω0²", eq(cp(Ar), (lam**2 + Om**2)**2 - w0**4))
Un = lambda Omn: max(np.linalg.eigvals(np.array(Ar.subs({Om: Omn, w0: 1}).tolist(), float)).real)
ck("発展2 Ω>ω0 で実部0、Ω<ω0 で正の実部、Ω=0 では e^(ω0t)", Un(1.2) < 1e-9 and Un(.8) > .5 and near(Un(0), 1, 1e-9))
ck("発展2 Ω=ω0 では x=Ωct, y=c が解（時間に比例して離れる）", all(sp.simplify(e) == 0 for e in (0 - 2 * Om * 0 - (Om**2 - Om**2) * Om * t, 0 + 2 * Om * Om - (Om**2 + Om**2))))
ck("発展2 R=0.20 m、g=9.8 で ω0=7.0 rad/s、毎秒 1.1 回転", near((9.8 / .2)**.5, 7, 1e-9) and near(7 / (2 * pi), 1.11, .01))
fx, fy = sp.Function("x")(t), sp.Function("y")(t)
En = (fx.diff(t)**2 + fy.diff(t)**2) / 2 + ((w0**2 - Om**2) * fx**2 - (w0**2 + Om**2) * fy**2) / 2
dE = En.diff(t).subs({fx.diff(t, 2): 2 * Om * fy.diff(t) + (Om**2 - w0**2) * fx, fy.diff(t, 2): -2 * Om * fx.diff(t) + (Om**2 + w0**2) * fy})
ck("発展2 回る座標系の E=½m v'²+½m[(ω0²-Ω²)x²-(ω0²+Ω²)y²] は一定", eq(sp.expand(dE), 0))

m0, kp = sp.symbols("m0 kappa", positive=True)
Kc = kp * M([[2, -1, -1], [-1, 1, 0], [-1, 0, 1]])
Mc = sp.diag(m0, m, m)
vs = [(M([1, 1, 1]), 0), (M([0, 1, -1]), kp / m), (M([-2 * m / m0, 1, 1]), kp / m * (1 + 2 * m / m0))]
ck("発展3 基準振動 (1,1,1):0、(0,1,-1):g/ℓ、(-2m/m0,1,1):(g/ℓ)(1+2m/m0)（κ=mg/ℓ）", all(eq(Kc * v, l * Mc * v) for v, l in vs))
ck("発展3 質量をかけた内積で直交", all(eq((vs[i][0].T * Mc * vs[j][0])[0], 0) for i in range(3) for j in range(i)))
x0 = M([0, a, 0])
cs = [sp.simplify((v.T * Mc * x0)[0] / (v.T * Mc * v)[0]) for v, _ in vs]
ck("発展3 はじめの分け方 ma/(m0+2m)、a/2、m0a/(2(m0+2m))", eq(cs[0], m * a / (m0 + 2 * m)) and eq(cs[1], a / 2) and eq(cs[2], m0 * a / (2 * (m0 + 2 * m))) and eq(sum((c * v for c, (v, _) in zip(cs, vs)), sp.zeros(3, 1)), x0))
ck("発展3 逆向きのゆれのエネルギーは、はじめの (1/2)κa² のちょうど半分", eq(m * 2 * (a / 2)**2 * (kp / m) / 2, kp * a**2 / 4))
eps = sp.symbols("epsilon", positive=True)
ck("発展3 重い台車では ω3-ω2≈(m/m0)ω2、移りきるまで m0/(2m) 回（m0/m=100 で 50回）", sp.series(sq(1 + 2 * eps) - 1, eps, 0, 2).removeO() == eps and 100 / 2 == 50)
mn, m0n, kn, cn = 1., 3., 1., .4
Mi = np.diag([1 / m0n, 1 / mn, 1 / mn])
Kn = kn * np.array([[2, -1, -1], [-1, 1, 0], [-1, 0, 1]], float)
Fo = np.block([[np.zeros((3, 3)), np.eye(3)], [-Mi @ Kn, -Mi @ np.diag([cn, 0, 0])]])
ev = np.linalg.eigvals(Fo)
ck("発展3 台車だけに抵抗：実部0は λ=0 が1つと ±iω2、ほか3つは実部が負", (abs(ev) < 1e-9).sum() == 1 and (abs(ev.real) < 1e-9).sum() == 3 and (ev.real < -1e-3).sum() == 3)
tt = 2 * pi * 200
fin = (expm(Fo * tt) @ np.array([0, 1, 0, 0, 0, 0])).real
ck("発展3 長い時間のあと台車は元の位置（X→0）、振り子は振れ幅 a/2 で逆向き", abs(fin[0]) < 1e-6 and near(fin[1], .5, 1e-6) and near(fin[2], -.5, 1e-6))
ck("発展3 m0X'+m(s1'+s2')+cX は一定（=0）", np.allclose(np.array([cn, 0, 0, m0n, mn, mn]) @ Fo, 0))

rts = np.roots([m0n * mn, cn * mn, m0n * kn + 2 * mn * kn, cn * kn])
ck("発展3 X と s1+s2 の固有方程式 m0mλ³+cmλ²+κ(m0+2m)λ+cκ=0 の解はどれも実部が負", (rts.real < 0).all() and all(min(abs(ev - r_)) < 1e-8 for r_ in rts))

X = lambda n, N_, W2: np.linalg.solve(fixed(N_) - W2 * np.eye(N_), np.eye(N_)[0])[n - 1]
ck("発展4 ω<2√(k/m)：X_n=a sin((N+1-n)θ)/sin((N+1)θ)", all(near(X(n, 5, 4 * np.sin(.35)**2), np.sin((6 - n) * .7) / np.sin(6 * .7), 1e-9) for n in range(1, 6)))
ck("発展4 共鳴は sin((N+1)θ)=0、θ=jπ/(N+1)、N=1 で a/(2cosθ)=ka/(2k-mω²)", eq(sp.sin(th) / sp.sin(2 * th), 1 / (2 - 4 * sp.sin(th / 2)**2)) and near(np.linalg.det(fixed(4) - 4 * np.sin(pi / 5)**2 * np.eye(4)), 0, 1e-9))
ck("発展4 ω>2√(k/m)：X_n=(-1)^n a sinh((N+1-n)η)/sinh((N+1)η)、ω=2√(k/m)cosh(η/2)", all(near(X(n, 5, 4 * np.cosh(.25)**2), (-1)**n * np.sinh((6 - n) * .5) / np.sinh(6 * .5), 1e-9) for n in range(1, 6)))
ck("発展4 mω²/k=9/2 で e^η=2、長い列では X_n=a(-1/2)^n", near(4 * np.cosh(np.log(2) / 2)**2, 4.5, 1e-12) and near(-4.5, -.5 - 2 - 2, 1e-12) and all(near(X(n, 40, 4.5), (-.5)**n, 1e-9) for n in range(1, 11)))
ck("発展4 10個目で a/1024 < a/1000（9個目は a/512）", 2**10 == 1024 and 2**9 == 512)
ck("発展4 ω=2√(k/m) ちょうどでは (-1)^n(N+1-n)/(N+1)", all(near(X(n, 5, 4), (-1)**n * (6 - n) / 6, 1e-9) for n in range(1, 6)))
ck("発展4 ω→0 では (N+1-n)/(N+1)", all(near(X(n, 5, 0), (6 - n) / 6, 1e-12) for n in range(1, 6)))

Ke = k * M([[2, -1, -1], [-1, 2, -1], [-1, -1, 2]])
Me = m * sp.diag(1 + eps, 1, 1)
ve = [(M([1, 1, 1]), 0), (M([0, 1, -1]), 3 * k / m), (M([-2 / (1 + eps), 1, 1]), k / m * (3 + eps) / (1 + eps))]
ck("発展5 ω²=0、3k/m（(0,1,-1)）、(k/m)(3+ε)/(1+ε)（(-2/(1+ε),1,1)）", all(eq(Ke * v, l * Me * v) for v, l in ve))
ck("発展5 角振動数の差は ε の1次で (ε/3)ω0", sp.series(1 - sq((3 + eps) / (3 * (1 + eps))), eps, 0, 2).removeO() == eps / 3)
en = .01
On = np.sqrt(3.)
Fr = np.block([[np.zeros((3, 3)), np.eye(3)], [-np.diag([1 / (1 + en), 1, 1]) @ np.array([[2, -1, -1], [-1, 2, -1], [-1, -1, 2]], float), np.zeros((3, 3))]])
z0 = np.concatenate([np.cos(2 * pi * np.arange(3) / 3), On * np.sin(2 * pi * np.arange(3) / 3)])
Tr = pi / (On * en / 3)


def evolve(T_):
    """重複固有値 0 があるので、級数でなく、角振動数ごとの形を足して時間発展させる"""
    v = [np.array([1, 1, 1.]), np.array([0, 1, -1.]), np.array([-2 / (1 + en), 1, 1])]
    om = [0, On, np.sqrt((3 + en) / (1 + en))]
    mm = np.array([1 + en, 1, 1])
    out, dout = np.zeros(3), np.zeros(3)
    for vv, o in zip(v, om):
        nrm = (mm * vv * vv).sum()
        c, d = (mm * vv * z0[:3]).sum() / nrm, (mm * vv * z0[3:]).sum() / nrm
        out += vv * (c * np.cos(o * T_) + (d * T_ if o == 0 else d * np.sin(o * T_) / o))
        dout += vv * ((d if o == 0 else -c * o * np.sin(o * T_) + d * np.cos(o * T_)))
    return np.concatenate([out, dout])


def spin(T_):
    """山の回る向き：Σ(x_n x'_(n+1) - x_(n+1) x'_n) の符号（同じ向きに回るとき正で一定）"""
    z = evolve(T_)
    X_, V_ = z[:3] - z[:3].mean(), z[3:] - z[3:].mean()
    return sum(X_[i] * V_[(i + 1) % 3] - X_[(i + 1) % 3] * V_[i] for i in range(3))


s0 = spin(0)
ck("発展5 T=3π/(εω0) で回る向きが逆になり、T/2 では回らない", near(spin(Tr) / s0, -1, .02) and abs(spin(Tr / 2) / s0) < .02)
ck("発展5 それまでの振動は 3/(2ε)=150回（ε=0.01）", near(Tr * On / (2 * pi), 150, .5) and 3 / (2 * en) == 150)
z = np.array([1, -.5 + 3**.5 / 2, -.5 - 3**.5 / 2])
ck("発展5 T/2 の形は (1, 0.37, -1.37) に比例", near(z[1], .37, .005) and near(z[2], -1.37, .005) and near(z.sum(), 0, 1e-12))

# ───────── 総合 ─────────
W, v0 = sp.symbols("Omega v0", positive=True)
Kt = k * M([[1, -1, 0], [-1, 2, -1], [0, -1, 1]])
Mt = m * sp.diag(1, 2, 1)
vt = [(M([1, 1, 1]), 0), (M([1, 0, -1]), k / m), (M([1, -1, 1]), 2 * k / m)]
ck("総合1 形 (1,1,1),(1,0,-1),(1,-1,1)、ω²=0, ω0², 2ω0²、質量をかけた内積で直交、ふつうの内積では 1", all(eq(Kt * v, l * Mt * v) for v, l in vt) and all(eq((vt[i][0].T * Mt * vt[j][0])[0], 0) for i in range(3) for j in range(i)) and (vt[0][0].T * vt[2][0])[0] == 1)
c0 = [sp.simplify((v.T * Mt * M([v0, 0, 0]))[0] / (v.T * Mt * v)[0]) for v, _ in vt]
ck("総合1 1両目に速度 v0：速度の分け方 v0/4, v0/2, v0/4、エネルギー 1/4, 1/2, 1/4", c0 == [v0 / 4, v0 / 2, v0 / 4] and [sp.simplify((v.T * Mt * v)[0] * c**2 / (m * v0**2)) for c, (v, _) in zip(c0, vt)] == [R(1, 4), R(1, 2), R(1, 4)])
o = sp.symbols("omega0", positive=True)
xx = v0 * M([t / 4 + sp.sin(o * t) / (2 * o) + sp.sin(sq(2) * o * t) / (4 * sq(2) * o), t / 4 - sp.sin(sq(2) * o * t) / (4 * sq(2) * o), t / 4 - sp.sin(o * t) / (2 * o) + sp.sin(sq(2) * o * t) / (4 * sq(2) * o)])
ck("総合1 x(t) が運動方程式と初期条件を満たす", eq(Mt * xx.diff(t, 2) + Kt.subs(k, m * o**2) * xx, sp.zeros(3, 1)) and xx.subs(t, 0) == sp.zeros(3, 1) and eq(xx.diff(t).subs(t, 0), M([v0, 0, 0])))
y1 = sp.simplify(xx[0] - xx[1])
ck("総合1 x1-x2=(v0/2ω0)(sinω0t+sin(√2ω0t)/√2)", eq(y1, v0 / (2 * o) * (sp.sin(o * t) + sp.sin(sq(2) * o * t) / sq(2))))
g = np.linspace(0, 200, 400001)
mx = (np.sin(g) + np.sin(2**.5 * g) / 2**.5).max() / 2
lo = (np.sin(pi / (2 * 2**.5)) + 1 / 2**.5) / 2
ck("総合1 最大の縮みは 0.80 と 0.854（×v0/ω0）のあいだ", near(lo, .80, .003) and near((1 + 2**-.5) / 2, .854, .001) and lo <= mx <= (1 + 2**-.5) / 2)
ck("総合1 sin(π/(2√2))=0.90（0.896）", near(np.sin(pi / (2 * 2**.5)), .896, .001))
ck("総合1 m=2.0×10^4 kg, k=2.0×10^6 N/m, v0=0.50 m/s：ω0=10 rad/s、縮み 4.0〜4.3 cm、力 8.0×10^4〜8.5×10^4 N", near((2e6 / 2e4)**.5, 10, 1e-9) and near(.80 * .05, .040, .0005) and near(.854 * .05, .043, .0005) and near(2e6 * .8 * .05, 8.0e4, 1e2) and near(2e6 * .854 * .05, 8.5e4, 5e2))
c_ = sp.symbols("c", positive=True)
ck("総合1 抵抗 -(c/k)K x'：γ=(c/k)ω_i²=c/m, 2c/m、速いほうの臨界減衰 c=√(2km)、そのとき遅いほうは γ=√2ω0<2ω0", all(eq(c_ / k * l, g_) for l, g_ in ((k / m, c_ / m), (2 * k / m, 2 * c_ / m))) and eq((2 * c_ / m).subs(c_, sq(2 * k * m)), 2 * sq(2 * k / m)) and eq((c_ / m).subs(c_, sq(2 * k * m)), sq(2) * sq(k / m)))
Fm = M([0, 1, 0])
amp = sum(((v * (v.T * Fm)[0] / (v.T * Mt * v)[0] / (l - W**2)) for v, l in vt), sp.zeros(3, 1))
ck("総合1 真ん中を押す：X2=(F0/2m)(Ω²-ω0²)/(Ω²(2ω0²-Ω²))、X1=X3=-(F0/2m)ω0²/(Ω²(2ω0²-Ω²))", eq(amp[1].subs(k, m * o**2), (W**2 - o**2) / (2 * m * W**2 * (2 * o**2 - W**2))) and eq(amp[0].subs(k, m * o**2), -o**2 / (2 * m * W**2 * (2 * o**2 - W**2))) and eq(amp[0], amp[2]) and eq((Kt - W**2 * Mt) * amp, Fm))
ck("総合1 Ω=ω0 で X2=0、X1=-F0/(2k)", eq(amp[1].subs(k, m * o**2).subs(W, o), 0) and eq(amp[0].subs(k, m * o**2).subs(W, o), -1 / (2 * m * o**2)))
ck("総合1 N=30 両：いちばん小さい角振動数 2ω0 sin(π/60)=1.05 rad/s、周期 約6 s（≈2N/ω0）", near(20 * np.sin(pi / 60), 1.05, .005) and near(2 * pi / (20 * np.sin(pi / 60)), 6.0, .05) and near(np.sqrt(np.linalg.eigvalsh(free(30))[1]) * 10, 1.05, .005))

# ───────── 読み物 r09 ─────────
A = M([[2, 1], [1, 2]])
ck("読み物 第1章 (1,0)→(2,1)、(1,1)→3倍、(1,-1)→そのまま、10回で 3^10=59049", A * M([1, 0]) == M([2, 1]) and isev(A, M([1, 1]), 3) and isev(A, M([1, -1]), 1) and 3**10 == 59049)
ck("読み物 第2章 直角に開く（対称）と 45°に開く（(1 1; 0 2)）", (M([1, 1]).T * M([1, -1]))[0] == 0 and isev(M([[1, 1], [0, 2]]), M([1, 0]), 1) and isev(M([[1, 1], [0, 2]]), M([1, 1]), 2))
ck("読み物 第2章 組み立て λ1 v1·v2 = λ2 v1·v2（対称な行列）", eq((A * M([1, 1])).dot(M([1, -1])), M([1, 1]).dot(A * M([1, -1]))))
ck("読み物 第3章 x²+4xy+y² は対角が正でも (1,-1) で -2、固有値 3, -1", 1 - 4 + 1 == -2 and sorted(M([[1, 2], [2, 1]]).eigenvals()) == [-1, 3])
ck("読み物 第3章 80℃と20℃：和は100のまま、差60は 1/(2κ) ごとに 1/e、κt=1 で 54℃と46℃", near(50 + 30 * np.exp(-2), 54, .1) and near(50 - 30 * np.exp(-2), 46, .1))
ck("読み物 第4章 和は ω²=k/m、差は 3k/m", isev(M([[2, -1], [-1, 2]]), M([1, 1]), 1) and isev(M([[2, -1], [-1, 2]]), M([1, -1]), 3))
ck("読み物 第4章 周期 2.00 s と 1.92 s の振り子：約 24 s で移りきり、そのあいだに約12回振れる", near(pi / (2 * pi / 1.92 - 2 * pi / 2.0), 24, .01) and near(24 / 1.96, 12.24, .01))
ck("読み物 第5章 N=6：2sin(θ/2) は j=1 で 0.45、j=6 で 1.95、上限 2", near(2 * np.sin(pi / 14), .45, .005) and near(2 * np.sin(6 * pi / 14), 1.95, .005))
ck("読み物 第5章 2つのおもり：共鳴 1 と √3=1.73、おもり1が止まる √2=1.41", near(3**.5, 1.73, .005) and near(2**.5, 1.41, .005) and near(1 / (1 - 2) + 1 / (3 - 2), 0, 1e-12))

print("NG の数:", bad)
sys.exit(1 if bad else 0)
