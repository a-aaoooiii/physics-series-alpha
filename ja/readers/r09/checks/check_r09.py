#!/usr/bin/env python3
"""読み物 第9巻「線形代数Ⅱ」の検算。本文と図に出した式と数値を、SymPy と数値計算で確かめる。
使い方: python3 -B ja/readers/r09/checks/check_r09.py   （各行が OK なら合格。1つでも NG なら終了コード1）"""
import cmath
import math
import pathlib
import re
import sys

import numpy as np
import sympy as sp

M, R, I = sp.Matrix, sp.Rational, sp.I
bad = 0


def ck(name, cond):
    global bad
    g = bool(cond)
    bad += not g
    print(("OK " if g else "NG ") + name)


def zero(e):
    if isinstance(e, sp.MatrixBase):
        return all(sp.simplify(x) == 0 for x in e)
    return sp.simplify(e) == 0


def near(a, b, tol):
    return abs(float(a) - float(b)) <= tol


def isev(A, v, lam):
    """A v = lam v で、v が 0 でない"""
    return zero(A * v - lam * v) and any(x != 0 for x in v)


lam, th, w, t, k, m, F0 = sp.symbols("lambda theta omega t k m F_0", positive=True)
x1, x2 = sp.symbols("x_1 x_2", real=True)
v11, v1m = M([1, 1]), M([1, -1])
E2 = sp.eye(2)

# ── 見取り図 ─────────────────────────────────────────
HERE = pathlib.Path(__file__).resolve().parent.parent
tags = sorted(int(x) for x in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", (HERE / "figs.typ").read_text()))
ck("図0.2 章の番号の丸は、第1〜5章がそろっている", sorted(set(tags)) == [1, 2, 3, 4, 5])

# ── 第1章 ───────────────────────────────────────────
A = M([[2, 1], [1, 2]])
ck("1-1 膜：(1,0)→(2,1)、(0,1)→(1,2)、(1,1)→(3,3)、(1,-1)→(1,-1)",
   A * M([1, 0]) == M([2, 1]) and A * M([0, 1]) == M([1, 2]) and A * v11 == M([3, 3]) and A * v1m == v1m)
u, n = v11 / sp.sqrt(2), v1m / sp.sqrt(2)
ck("1-1 斜め45°の向きに3倍、垂直な向きに1倍の操作は、この A", zero(3 * u * u.T + n * n.T - A))
ck("1-1 (2,2) も3倍", A * M([2, 2]) == 3 * M([2, 2]))
same = 0
for j in range(16):
    a = 2 * math.pi * j / 16
    p = np.array([math.cos(a), math.sin(a)])
    q = np.array([[2, 1], [1, 2]]) @ p
    same += abs(p[0] * q[1] - p[1] * q[0]) < 1e-9
ck("図1.1 16本のうち、同じ直線の上に残るのは4本", same == 4)
B = A - lam * E2
ck("1-2 (1,0)→(2-λ,1)、(0,1)→(1,2-λ)、行列式 (2-λ)²-1、解は1と3",
   B * M([1, 0]) == M([2 - lam, 1]) and B * M([0, 1]) == M([1, 2 - lam]) and zero(B.det() - ((2 - lam)**2 - 1)) and sorted(sp.solve(B.det(), lam)) == [1, 3])
C = A - 3 * E2
ck("1-2 λ=3：(1,0)→(-1,1)、(0,1)→(1,-1)、(1,1)→0", C * M([1, 0]) == M([-1, 1]) and C * M([0, 1]) == M([1, -1]) and C * v11 == M([0, 0]))
Rot = M([[sp.cos(th), -sp.sin(th)], [sp.sin(th), sp.cos(th)]])
ck("1-2 90°の回転には、実数の固有値がない（±i）", set(Rot.subs(th, sp.pi / 2).eigenvals()) == {I, -I})
ck("1-3 (1,0)→(2,1)→(5,4)→(14,13)", A**2 * M([1, 0]) == M([5, 4]) and A**3 * M([1, 0]) == M([14, 13]))
ck("1-3 (1,0)=(1,1)/2+(1,-1)/2、3^10=59049、10回先は (29525, 29524)",
   v11 / 2 + v1m / 2 == M([1, 0]) and 3**10 == 59049 and A**10 * M([1, 0]) == M([29525, 29524]))
P = M([[1, 1], [1, -1]])
ck("1-3 P^(-1) A P = diag(3, 1)", P.inv() * A * P == sp.diag(3, 1))
ck("1-3 トレース 4=3+1、行列式 3=3×1", A.trace() == 4 and A.det() == 3)
L = M([[1, 1], [0, 2]])
ck("図1.4 左：(1,0)→(1,0)、(0,1)→(1,2)、(1,1)→(2,2)、2本の角は45°",
   L * M([1, 0]) == M([1, 0]) and L * M([0, 1]) == M([1, 2]) and L * v11 == M([2, 2]) and near(math.degrees(math.atan2(1, 1)), 45, 1e-9))
S = M([[1, 1], [0, 1]])
ck("図1.4 右：横ずらしの固有値は1が2つ重なり、固有ベクトルは (1,0) の向きだけ",
   S.eigenvals() == {1: 2} and len((S - E2).nullspace()) == 1 and isev(S, M([1, 0]), 1) and not S.is_diagonalizable())
ck("1-4 何も動かさない行列は、固有値1が重なるが、固有ベクトルは2本そろう", E2.eigenvals() == {1: 2} and E2.is_diagonalizable())

# ── 第2章 ───────────────────────────────────────────
K = M([[2, -1], [-1, 2]])
ck("2-1 1を1 cmずらすと2が受ける力は +1 N、2を1 cmずらすと1が受ける力も +1 N", (-K * M([1, 0]))[1] == 1 and (-K * M([0, 1]))[0] == 1)
ck("2-1 同じ向きに1 cmずつで戻す力は1 N、逆向きで3 N（固有値1と3）", isev(K, v11, 1) and isev(K, v1m, 3))
ck("2-2 (1,1)·(1,-1)=0、どちらに A をかけても内積は1", v11.dot(v1m) == 0 and (A * M([1, 0])).dot(M([0, 1])) == 1 and M([1, 0]).dot(A * M([0, 1])) == 1)
a, b, c, p1, p2, q1, q2 = sp.symbols("a b c p1 p2 q1 q2", real=True)
G = M([[a, b], [b, c]])
ck("2-2 対称なら、いつでも (Gp)·q = p·(Gq)", zero((G * M([p1, p2])).dot(M([q1, q2])) - M([p1, p2]).dot(G * M([q1, q2]))))
ck("2-2 対称な2行2列の固有方程式の判別式は (a-c)²+4b² で、固有値は実数", zero((a + c)**2 - 4 * G.det() - ((a - c)**2 + 4 * b**2)))
Q = M([[1, 1], [1, -1]]) / sp.sqrt(2)
ck("2-2 Q は直交行列で、Q^T A Q = diag(3, 1)", zero(Q.T * Q - E2) and zero(Q.T * A * Q - sp.diag(3, 1)))
g3 = np.random.default_rng(1).normal(size=(5, 5))
g3 = g3 + g3.T
val, vec = np.linalg.eigh(g3)
wv = np.random.default_rng(2).normal(size=5)
wv -= wv @ vec[:, 0] * vec[:, 0]
ck("2-2 固有ベクトルに直角な矢印は、対称な行列で動かしても直角なまま（5行5列の例）", abs((g3 @ wv) @ vec[:, 0]) < 1e-10)
Kr = M([[2, -1, -1], [-1, 2, -1], [-1, -1, 2]])
w0, wa, wb, wc = M([1, 1, 1]), M([1, -1, 0]), M([1, 1, -2]), M([0, 1, -1])
ck("2-3 輪：(1,1,1) は0倍、(1,-1,0)・(1,1,-2)・(0,1,-1) は3倍", isev(Kr, w0, 0) and isev(Kr, wa, 3) and isev(Kr, wb, 3) and isev(Kr, wc, 3))
ck("2-3 (1,-1,0) で戻す力は (3,-3,0)（差2と1の和）", Kr * wa == M([3, -3, 0]))
ck("2-3 混ぜても3倍", zero(Kr * (a * wa + b * wb) - 3 * (a * wa + b * wb)))
ck("2-3 (1,-1,0)·(0,1,-1)=-1、(1,-1,0)·(1,1,-2)=0", wa.dot(wc) == -1 and wa.dot(wb) == 0)
cp, cm = M([1, I]), M([1, -I])
ck("2-4 回転で (1,i) は e^(-iθ) 倍、(1,-i) は e^(iθ) 倍（大きさ1）",
   zero((Rot * cp - sp.exp(-I * th) * cp).applyfunc(lambda e: e.rewrite(sp.cos))) and zero((Rot * cm - sp.exp(I * th) * cm).applyfunc(lambda e: e.rewrite(sp.cos))))
om = 1.0
ok = True
for tt in np.linspace(0, 6, 13):
    r0 = np.array([(z * cmath.exp(-1j * om * tt)).real for z in (1, 1j)])
    ok &= np.allclose(r0, [math.cos(om * tt), math.sin(om * tt)])
ck("図2.4 (1,i) は反時計回り（e^(-iωt) をかけて実部をとる約束）", ok)
H = M([[0, -I], [I, 0]])
ck("2-4 H は行と列を入れかえて共役をとると元に戻り、転置だけでは戻らない", H.H == H and H.T != H)
ck("2-4 H は (1,i) に1倍、(1,-i) に -1 倍、2つは複素数の内積で直角", isev(H, cp, 1) and isev(H, cm, -1) and zero((cp.H * cm)[0]))

# ── 第3章 ───────────────────────────────────────────
U = x1**2 + 4 * x1 * x2 + x2**2
S3 = M([[1, 2], [2, 1]])
ck("3-1 U(x1,0)=x1²、U(0,x2)=x2²、U(1,-1)=-2", U.subs(x2, 0) == x1**2 and U.subs(x1, 0) == x2**2 and U.subs({x1: 1, x2: -1}) == -2)
ck("3-1 (1,-1) での力は外向き", M([-sp.diff(U, x1), -sp.diff(U, x2)]).subs({x1: 1, x2: -1}).dot(v1m) > 0)
ck("3-1 x1 だけのずれで、x1 の向きの力は引きもどす向き", sp.simplify(-sp.diff(U, x1).subs(x2, 0) / x1) == -2)
ck("3-1 対称な行列 (1 2; 2 1) で、固有値は3（(1,1)）と -1（(1,-1)）", sp.expand((M([[x1, x2]]) * S3 * M([x1, x2]))[0] - U) == 0 and isev(S3, v11, 3) and isev(S3, v1m, -1))
ck("3-1 (1,-1) に行列をかけると (-1,1)、もとと内積をとると -2。固有ベクトルの向きでは U = 固有値×長さの2乗",
   S3 * v1m == M([-1, 1]) and (S3 * v1m).dot(v1m) == -2 and U.subs({x1: 1, x2: 1}) == 3 * v11.dot(v11) and U.subs({x1: 1, x2: -1}) == -1 * v1m.dot(v1m))
y1, y2 = (x1 + x2) / sp.sqrt(2), (x1 - x2) / sp.sqrt(2)
ck("3-1 U = 3x1'² - x2'²", zero(3 * y1**2 - y2**2 - U))
ck("3-1 3本のばね：x1²+(x2-x1)²+x2² = x1'²+3x2'²（図3.1 左の等高線）", zero(x1**2 + (x2 - x1)**2 + x2**2 - (y1**2 + 3 * y2**2)))
ck("3-1 真ん中のばねだけ：(x2-x1)² = 0·x1'²+2x2'²（図3.1 右の等高線）", zero((x2 - x1)**2 - 2 * y2**2))
kap = R(3, 60)
Ah = kap * M([[-1, 1], [1, -1]])
ck("3-2 行列は、1行目 (-0.05, 0.05)、2行目 (0.05, -0.05)", Ah == M([[R(-5, 100), R(5, 100)], [R(5, 100), R(-5, 100)]]))
ck("3-2 はじめの速さ：お湯 -3℃/分、水 +3℃/分", Ah * M([80, 20]) == M([-3, 3]))
ck("3-2 差は1分あたり6℃で60℃の1割、差30℃なら3℃", 6 / 60 == 0.1 and (Ah * M([65, 35]))[0] - (Ah * M([65, 35]))[1] == -3)
ck("3-2 (80,20)=50(1,1)+30(1,-1)、固有値は0と-0.1", 50 * v11 + 30 * v1m == M([80, 20]) and isev(Ah, v11, 0) and isev(Ah, v1m, R(-1, 10)))
sol = 50 * v11 + 30 * sp.exp(-t / 10) * v1m
ck("3-2 解 50±30e^(-0.1t) は x'=Ax を満たし、差は 60e^(-0.1t)", zero(sol.diff(t) - Ah * sol) and zero(sol[0] - sol[1] - 60 * sp.exp(-t / 10)))
ck("3-2 20分後：差の半分は約4℃、お湯は約54℃、水は約46℃", near(30 * math.exp(-2), 4, .1) and near(50 + 30 * math.exp(-2), 54, .1) and near(50 - 30 * math.exp(-2), 46, .1))
Pm = np.array([[1, 1], [1, -1]], float)
eAt = Pm @ np.diag([1, math.exp(-2)]) @ np.linalg.inv(Pm)
ser, term = np.eye(2), np.eye(2)
An = np.array(Ah, float) * 20
for j in range(1, 40):
    term = term @ An / j
    ser = ser + term
ck("3-2 e^(At) は級数で作ったものと一致し、成分ごとの指数関数とは違う", np.allclose(eAt, ser) and not np.allclose(eAt, np.exp(An)))
Z = M([[0, 1], [-w**2, 0]])
ck("3-3 (x,v) の行列の固有値は ±iω", set(Z.eigenvals()) == {I * w, -I * w})
ck("3-3 e^(iωt)+e^(-iωt)=2cosωt", zero((sp.exp(I * w * t) + sp.exp(-I * w * t)).rewrite(sp.cos) - 2 * sp.cos(w * t)))
ck("3-3 -0.1±2i：1 s ごとに約1割小さくなる", near(1 - math.exp(-0.1), 0.1, 0.006))

# ── 第4章 ───────────────────────────────────────────
Ta, Tb = 2.00, 1.92
wa_, wb_ = 2 * math.pi / Ta, 2 * math.pi / Tb
ck("4-1 長さ約1 mの振り子の周期は約2.00 s", near(2 * math.pi * math.sqrt(1.0 / 9.8), 2.0, 0.01))
km = (wb_**2 - wa_**2) / 2
ck("4-1 逆向きの揺れの周期 1.92 s は、k/m が正のばねで実現でき、g/ℓ より弱い", 0 < km < 0.1 * wa_**2)
f1 = -k * x1 + k * (x2 - x1)
f2 = -k * x2 - k * (x2 - x1)
ck("4-2 和の運動方程式：-(k/m)(x1+x2)、差：-(3k/m)(x1-x2)", zero(f1 + f2 + k * (x1 + x2)) and zero(f1 - f2 + 3 * k * (x1 - x2)))
ck("4-2 振り子でも和と差にほどける", zero((-a * x1 + b * (x2 - x1)) + (-a * x2 - b * (x2 - x1)) + a * (x1 + x2)) and zero((-a * x1 + b * (x2 - x1)) - (-a * x2 - b * (x2 - x1)) + (a + 2 * b) * (x1 - x2)))
ck("4-2 基準座標 (x1±x2)/2", zero((x1 + x2) / 2 * v11 + (x1 - x2) / 2 * v1m - M([x1, x2])))
ck("4-3 (4,0)=2(1,1)+2(1,-1)、24 s で12往復と12.5往復、48 s で24往復と25往復",
   2 * v11 + 2 * v1m == M([4, 0]) and near(24 / Ta, 12, 1e-9) and near(24 / Tb, 12.5, 1e-9) and near(48 / Ta, 24, 1e-9) and near(48 / Tb, 25, 1e-9))
X = lambda s, tt: 2 * math.cos(wa_ * tt) + s * 2 * math.cos(wb_ * tt)  # noqa: E731
ck("4-3 24 s 後のずれは (0, 4)、48 s 後は (4, 0)", near(X(1, 24), 0, 1e-9) and near(X(-1, 24), 4, 1e-9) and near(X(1, 48), 4, 1e-9) and near(X(-1, 48), 0, 1e-9))
ck("4-3 2(1,1)-2(1,-1)=(0,4)", 2 * v11 - 2 * v1m == M([0, 4]))
ck("4-3 うなりの周期 2π/(ω2-ω1)=48 s、移りきる時間はその半分の 24 s", near(2 * math.pi / (wb_ - wa_), 48, 1e-6))


def energies(tt):
    """質量1、ばねの分は km。振り子ごと（ばねを除く）と、基準振動ごと"""
    xs = [X(1, tt), X(-1, tt)]
    vs = [-2 * wa_ * math.sin(wa_ * tt) - s * 2 * wb_ * math.sin(wb_ * tt) for s in (1, -1)]
    e = [0.5 * v * v + 0.5 * wa_**2 * x * x for x, v in zip(xs, vs)]
    tot = sum(e) + 0.5 * km * (xs[0] - xs[1])**2
    qs = [(xs[0] + xs[1]) / 2, (xs[0] - xs[1]) / 2]
    qv = [(vs[0] + vs[1]) / 2, (vs[0] - vs[1]) / 2]
    m_ = [qv[0]**2 + wa_**2 * qs[0]**2, qv[1]**2 + wb_**2 * qs[1]**2]
    return e, m_, tot


es = [energies(tt) for tt in np.linspace(0, 48, 961)]
tot0 = es[0][2]
ck("図4.3 基準振動ごとのエネルギーは一定で、その和が全体", all(near(q[0], es[0][1][0], 1e-8) and near(q[1], es[0][1][1], 1e-8) and near(q[0] + q[1], T_, 1e-8) for _, q, T_ in es))
ck("図4.3 基準振動の分は 4ω1²・4ω2²（全体の48%と52%）", near(es[0][1][0], 4 * wa_**2, 1e-9) and near(es[0][1][1], 4 * wb_**2, 1e-9) and near(es[0][1][0] / tot0, 0.48, 0.005))
ck("図4.3 振り子ごとのエネルギーは入れかわる（24 s で振り子1の分は0）", near(energies(24)[0][0], 0, 1e-9) and near(energies(24)[0][1], es[0][0][0], 1e-8))
s_ = [sum(e) / T_ for e, _, T_ in es]
ck("4-3 たとえの限界：2つの振り子の和は、ほぼ一定だが、ぴったり一定ではない（ばねの分）", 0.0005 < max(s_) - min(s_) < 0.06)
Md, Kd = sp.diag(1, 2), M([[1, -1], [-1, 1]])
v21 = M([2, -1])
Bd = Md.inv() * Kd
ck("4-4 質量1対2：(1,1) は ω=0、(2,-1) は ω²=3k/(2m)=k/μ", isev(Bd, v11, 0) and isev(Bd, v21, R(3, 2)) and R(3, 2) == 1 / R(1 * 2, 1 + 2))
ck("4-4 加速度を決める行列は対称でない", Bd != Bd.T)
ck("4-4 ふつうの内積は1、質量をかけた内積は0（重心が動かない）", v11.dot(v21) == 1 and (v11.T * Md * v21)[0] == 0)

# ── 第5章 ───────────────────────────────────────────
s30 = [math.sin(math.radians(30 * j)) for j in range(7)]
ck("5-1 sin 0°〜180°（30°ごと）は 0, 0.500, 0.866, 1, 0.866, 0.500, 0", all(near(x, y, 5e-4) for x, y in zip(s30, [0, .5, .866, 1, .866, .5, 0])))
ck("5-1 両どなりの和は、どのおもりでも約1.73倍", all(near((s30[j - 1] + s30[j + 1]) / s30[j], 1.73, .005) for j in range(1, 6)))
ck("5-1 sin(α+θ)+sin(α-θ)=2cosθ sinα、2cos30°≈1.73", zero(sp.expand_trig(sp.sin(a + th) + sp.sin(a - th) - 2 * sp.cos(th) * sp.sin(a))) and near(2 * math.cos(math.pi / 6), 1.73, .003))
sh = lambda d: np.array([math.sin(math.radians(d * j)) for j in range(1, 6)])  # noqa: E731
ck("5-1 6θ が180°の倍数で、180°では全部0、210°は150°の逆符号", all(abs(math.sin(math.radians(6 * 30 * j))) < 1e-9 for j in range(1, 6)) and np.allclose(sh(180), 0) and np.allclose(sh(210), -sh(150)))
ring4 = 2 * np.eye(4) - np.roll(np.eye(4), 1, 0) - np.roll(np.eye(4), -1, 0)
ck("5-1 0° でも全部0。5-2 両端が壁の列のいちばん上の θ は 180° に届かず、近づく。4つの輪では (1,-1,1,-1) が4倍（ω=2√(k/m)）",
   np.allclose(sh(0), 0) and 150 < 180 * 20 / 21 < 180 * 100 / 101 < 180 and np.allclose(ring4 @ [1, -1, 1, -1], [4, -4, 4, -4]))
K5 = 2 * np.eye(5) - np.eye(5, k=1) - np.eye(5, k=-1)
w5 = np.sqrt(np.linalg.eigvalsh(K5))
ck("図5.1 5つのおもりの角振動数は 0.52, 1.00, 1.41, 1.73, 1.93（固有値を直接計算）", all(near(x, y, .005) for x, y in zip(w5, [.52, 1.00, 1.41, 1.73, 1.93])))
ck("5-2 ω=2√(k/m) sin(θ/2) と一致", all(near(2 * math.sin(math.radians(15 * j)), w5[j - 1], 1e-9) for j in range(1, 6)))
ck("5-2 2-2cosθ=4sin²(θ/2)", zero(sp.simplify(2 - 2 * sp.cos(th) - 4 * sp.sin(th / 2)**2)))
ck("5-2 θ=60° で ω=√(k/m)、まん中のおもりは動かず、左の2つは (1,1) の形", near(2 * math.sin(math.radians(30)), 1, 1e-12) and near(sh(60)[2], 0, 1e-12) and near(sh(60)[0], sh(60)[1], 1e-12))
ck("図5.2 波長は 360°/θ × a：12, 6, 4, 3, 2.4, 2", [round(360 / d, 6) for d in (30, 60, 90, 120, 150, 180)] == [12, 6, 4, 3, 2.4, 2])
ck("5-2 上限は 2√(k/m)（θ=180°）、θ が小さいと ω≈√(k/m) θ", near(2 * math.sin(math.pi / 2), 2, 1e-12) and near(2 * math.sin(.05) / .1, 1, .001))
ck("5-2 輪の3つ：θ=0°,120° で 2-2cosθ は 0, 3。240° は 120° の逆符号", all(near(2 - 2 * math.cos(math.radians(d)), y, 1e-9) for d, y in ((0, 0), (120, 3))) and np.allclose(sh(240), -sh(120)))
ck("5-2 輪の 120° の形 (0,1,-1)（正弦）と (2,-1,-1)（余弦）は、どちらも3倍で、たがいに直角",
   isev(Kr, M([0, 1, -1]), 3) and isev(Kr, M([2, -1, -1]), 3) and M([0, 1, -1]).dot(M([2, -1, -1])) == 0
   and np.allclose([math.sin(math.radians(120 * j)) / math.sin(math.radians(120)) for j in range(3)], [0, 1, -1]) and np.allclose([2 * math.cos(math.radians(120 * j)) for j in range(3)], [2, -1, -1]))
ck("5-3 (F0,0)=F0/2 (1,1)+F0/2 (1,-1)、(F0,F0)·(1,-1)=0", zero(F0 / 2 * v11 + F0 / 2 * v1m - M([F0, 0])) and M([F0, F0]).dot(v1m) == 0)
us = [v11 / sp.sqrt(2), v1m / sp.sqrt(2)]
ws = [k / m, 3 * k / m]
F = M([F0, 0])
sol5 = sum((ui.dot(F) / m / (wi - w**2) * ui for ui, wi in zip(us, ws)), sp.zeros(2, 1))
ck("5-3 重ね合わせの式は m x''=-kKx+F cosωt を満たす", zero(-m * w**2 * sol5 + k * K * sol5 - F))
at2 = sol5.subs(w, sp.sqrt(2 * k / m)).applyfunc(sp.simplify)
ck("5-3 ω²=2k/m で (0, -F0/k)：1/(1-2)=-1、1/(3-2)=1、おもり1は止まる", zero(at2 - M([0, -F0 / k])) and 1 / (1 - 2) == -1 and 1 / (3 - 2) == 1)
ck("5-3 そのとき、真ん中のばねの力 k(x2-x1) は -F0 で、押す力を打ち消す", zero(k * (at2[1] - at2[0]) + F0))


def amp(x, s, g=0.1):
    return abs(0.5 / (1 - x * x - 1j * g * x) + s * 0.5 / (3 - x * x - 1j * g * x))


ck("5-3 ぴったり ω=ω1 で押したときの振れ幅は、抵抗で決まる（抵抗が半分なら、ほぼ2倍）", near(amp(1, 1), 5, .05) and near(amp(1, 1, .05) / amp(1, 1), 2, .02))
gr = np.linspace(0.01, 2.3, 4001)
A1 = np.array([amp(x, 1) for x in gr])
pk = [gr[j] for j in range(1, len(gr) - 1) if A1[j] > A1[j - 1] and A1[j] > A1[j + 1]]
lo = gr[(gr > 1.1) & (gr < 1.65)][np.argmin(A1[(gr > 1.1) & (gr < 1.65)])]
ck("図5.3 おもり1の山は 1 と 1.73 の近く、谷は 1.41 の近く", len(pk) == 2 and near(pk[0], 1, .01) and near(pk[1], 1.73, .01) and near(lo, 1.41, .01))
ck("図5.3 1.41 で、おもり1の振幅はおもり2の6分の1より小さい", amp(math.sqrt(2), 1) < amp(math.sqrt(2), -1) / 6 and near(amp(math.sqrt(2), -1), 1, .05))

film = M([[2, 1], [1, 2]])
for val, vec in [(1, v1m), (3, v11)]:
    ck(f"図1.2 倍率 {val}", (film-val*E2).det() == 0 and isev(film, vec, val))
horiz, vert = M([1, 0]), M([0, 1])
ck("図2.2 どちらに行列をかけても内積は1", (film*horiz).dot(vert) == horiz.dot(film*vert) == 1)
ck("図4.2 同じ向きと逆向きの変位の和", 2*v11 + 2*v1m == M([4, 0]))

print("すべて OK" if bad == 0 else f"合わない項目が {bad} 件あります")
sys.exit(1 if bad else 0)
