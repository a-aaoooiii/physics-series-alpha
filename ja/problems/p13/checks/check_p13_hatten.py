#!/usr/bin/env python3
"""問題集 第13巻「解析力学Ⅱ」発展1〜5・総合1〜2 の検算（丙）。
答え・解説の要になる途中の結果・確かめ・よくある誤りの値・図の数値を、解説の式をなぞらずに確かめる。
式は SymPy で、値は数値（運動方程式を追う計算、行列の固有値、質点の集まりの直接の和）で確かめる。
≈ の値は、丸める前の値を四捨五入して比べる（rnd）。
使い方: python3 -B ja/problems/p13/checks/check_p13_hatten.py   （各行が OK なら合格）"""
import math
import pathlib
import re
import sys

import numpy as np
import sympy as sp
from scipy.integrate import solve_ivp

HERE = pathlib.Path(__file__).resolve().parent.parent
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


def close(a, b, rel=1e-9, abs_=1e-12):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def rnd(x, shown, digits):
    """x を有効数字 digits 桁に四捨五入すると shown になるか"""
    x = float(x)
    e = digits - 1 - math.floor(math.log10(abs(x)))
    return abs(math.floor(abs(x) * 10**e + 0.5) / 10**e - abs(shown)) < 1e-9 * abs(shown) and (x > 0) == (shown > 0)


def ivp(f, y0, t1, n=2001, rtol=1e-11, atol=1e-13, t0=0.0):
    r = solve_ivp(f, (t0, t1), y0, rtol=rtol, atol=atol, dense_output=True)
    ts = np.linspace(t0, t1, n)
    return ts, r.sol(ts)


t = sp.symbols("t", real=True)
m, k, g = sp.symbols("m k g", positive=True)


def d(f, n=1):
    return sp.diff(f, t, n)


def dL(L, qs, xis):
    """微小変換 q → q + ε ξ での δL/ε（運動方程式は使わない）"""
    return sum(sp.diff(L, q) * x + sp.diff(L, d(q)) * d(x) for q, x in zip(qs, xis))


# ══ 発展1　楕円の向き ═══════════════════════════════════════
X, Y = sp.Function("x")(t), sp.Function("y")(t)
L1 = m / 2 * (d(X) ** 2 + d(Y) ** 2) - k / 2 * (X**2 + Y**2)
zer = sp.Integer(0)
A11, A12, A22 = m * d(X) ** 2 + k * X**2, m * d(X) * d(Y) + k * X * Y, m * d(Y) ** 2 + k * Y**2
for nm, xi, Lam, Q in (
    ("δx=εy', δy=εx'", (d(Y), d(X)), m * d(X) * d(Y) - k * X * Y, A12),
    ("δx=εx', δy=0", (d(X), zer), m * d(X) ** 2 / 2 - k * X**2 / 2, A11 / 2),
    ("δx=0, δy=εy'", (zer, d(Y)), m * d(Y) ** 2 / 2 - k * Y**2 / 2, A22 / 2),
):
    check(f"発展1(1) {nm}：どんな動きでも δL = ε dΛ/dt", zero((dL(L1, (X, Y), xi) - d(Lam)).doit()))
    check(f"発展1(1) {nm}：Q = Σpξ − Λ が A の成分", zero(m * d(X) * xi[0] + m * d(Y) * xi[1] - Lam - Q))
eom = {d(X, 2): -k / m * X, d(Y, 2): -k / m * Y}
check("発展1(1) 運動方程式の上で A11, A12, A22 の時間微分は0", all(zero(d(q).subs(eom)) for q in (A11, A12, A22)))
xs, ys, vx, vy, b = sp.symbols("xs ys vx vy b", real=True)
rv, vv = sp.Matrix([xs, ys]), sp.Matrix([vx, vy])
A = m * vv * vv.T + k * rv * rv.T
R = sp.Matrix([[sp.cos(b), sp.sin(b)], [-sp.sin(b), sp.cos(b)]])
Ap = m * (R * vv) * (R * vv).T + k * (R * rv) * (R * rv).T
check("発展1(2) A' = R A R^T", sp.simplify(Ap - R * A * R.T) == sp.zeros(2, 2))
E1 = m / 2 * (vx**2 + vy**2) + k / 2 * (xs**2 + ys**2)
lz = m * (xs * vy - ys * vx)
check("発展1(2) tr A = 2E、det A = (k/m) ℓz²", zero(A.trace() - 2 * E1) and zero(A.det() - k / m * lz**2))
l1, l2, xp, yp = sp.symbols("l1 l2 xp yp", positive=True)
el = sp.expand((l1 - k * xp**2) * (l2 - k * yp**2) - k**2 * xp**2 * yp**2)
check("発展1(2) 速度を消すと λ1λ2 − λ2 k x'² − λ1 k y'² = 0、割ると x'²/(λ1/k)+y'²/(λ2/k) = 1",
      zero(el - (l1 * l2 - l2 * k * xp**2 - l1 * k * yp**2)) and zero(el / (l1 * l2) - (1 - xp**2 / (l1 / k) - yp**2 / (l2 / k))))
A0 = np.outer([1, 2], [1, 2]) + np.outer([2, 1], [2, 1])
ev, U = np.linalg.eigh(A0)
check("発展1(3) A = kc²[[5,4],[4,5]]、固有値 9 と 1、長軸は 45°", np.allclose(A0, [[5, 4], [4, 5]]) and np.allclose(ev, [1, 9]) and close(abs(U[0, 1]), abs(U[1, 1])) and U[0, 1] * U[1, 1] > 0)
ts, w = ivp(lambda _, z: [z[2], z[3], -z[0], -z[1]], [2, 1, 1, 2], 2 * np.pi, 20001)
rr = np.hypot(w[0], w[1])
i = np.argmax(rr)
check("発展1(3) 数値：いちばん遠い点は 3c（45° か 225° の向き）、近い点は c", close(rr.max(), 3, 1e-6) and close(rr.min(), 1, 1e-6) and abs((np.degrees(np.arctan2(w[1, i], w[0, i])) % 180) - 45) < 0.05)
check("発展1(3) 反時計回り（ℓz > 0）で、図1の x' = 3c cos, y' = c sin の楕円の上", close(2 * 2 - 1 * 1, 3) and np.allclose(((w[0] + w[1]) / np.sqrt(2)) ** 2 / 9 + ((w[1] - w[0]) / np.sqrt(2)) ** 2, 1, atol=1e-8))
check("発展1(3) E = 5kc²、ℓz = 3mωc²、固有値の和 10、積 9 = (k/m)ℓz²/(k²c⁴)", close((1 + 4) / 2 + (4 + 1) / 2, 5) and close(ev.sum(), 10) and close(ev.prod(), 9) and close(3**2, 9))
check("発展1 確かめ：面積 3πc² = 面積速度 (3/2)ωc² × 周期 2π/ω", close(np.pi * 3, 1.5 * 2 * np.pi))
check("発展1 確かめ：出発点は x'=3c/√2, y'=−c/√2 で 1/2+1/2=1", close((2 + 1) / np.sqrt(2), 3 / np.sqrt(2)) and close((1 - 2) / np.sqrt(2), -1 / np.sqrt(2)))
check("発展1 誤り1：運動方程式を入れると、どんな ξ でも δL = ε d(Σpξ)/dt",
      zero(((dL(L1, (X, Y), (X * Y, Y**2)) - d(m * d(X) * X * Y + m * d(Y) * Y**2)).doit()).subs(eom)))
check("発展1 誤り2：r·v = 4ωc² ≠ 0、√5 = 2.24、3/√5 = 1.34、E = 3.4kc²", 2 * 1 + 1 * 2 == 4 and rnd(np.sqrt(5), 2.24, 3) and rnd(3 / np.sqrt(5), 1.34, 3) and close((5 + 9 / 5) / 2, 3.4))
check("発展1 誤り3：半軸9とすると (1/2)k·81c² = 40.5kc² > 5kc²", close(81 / 2, 40.5))
ts, w3 = ivp(lambda _, z: [z[3], z[4], z[5], -z[0], -z[1], -z[2]], [2, 1, 0.5, 1, 2, -0.7], 6, 7)
A3 = [np.outer(w3[3:, j], w3[3:, j]) + np.outer(w3[:3, j], w3[:3, j]) for j in range(7)]
check("発展1 もう一歩：3次元でも A は一定", all(np.allclose(q, A3[0], atol=1e-8) for q in A3))

# ══ 発展2　三角形の分子 ════════════════════════════════════════
ang = np.radians([90, 210, 330])
pos = np.array([[np.cos(q), np.sin(q)] for q in ang])  # 原子1（上）、2（左下）、3（右下）
prs = [(0, 1), (1, 2), (2, 0)]


def bvec(i, j):
    e = (pos[j] - pos[i]) / np.linalg.norm(pos[j] - pos[i])
    v = np.zeros(6)
    v[2 * j:2 * j + 2], v[2 * i:2 * i + 2] = e, -e
    return v


B = [bvec(i, j) for i, j in prs]
K = sum(np.outer(v, v) for v in B)
w2 = np.sort(np.linalg.eigvalsh(K))
check("発展2 ω²（k/m が単位）は 0, 0, 0, 3/2, 3/2, 3", np.allclose(w2, [0, 0, 0, 1.5, 1.5, 3]))
out = pos.flatten()
tx, ty = np.array([1, 0] * 3), np.array([0, 1] * 3)
rot = np.array([[-p[1], p[0]] for p in pos]).flatten()
check("発展2(1) 平行移動2つと回転1つは K a = 0", all(np.allclose(K @ v, 0) for v in (tx, ty, rot)))
check("発展2(1) 外へ動く形：K a = 3k a、どの辺も √3 r 伸びる", np.allclose(K @ out, 3 * out) and all(close(v @ out, np.sqrt(3)) for v in B))


def edge(r):
    q = pos * (1 + r)
    return np.linalg.norm(q[0] - q[1]) - np.linalg.norm(pos[0] - pos[1])


check("発展2(1) 中心から r 外へ：辺の伸びは √3 r（1次の近似でなく正確）、力は 2·√3 cos30° = 3", close(edge(0.1), np.sqrt(3) * 0.1) and close(2 * np.sqrt(3) * np.cos(np.pi / 6), 3))
c, s = np.cos(2 * np.pi / 3), np.sin(2 * np.pi / 3)
S = np.zeros((6, 6))
for i in range(3):
    j = (i + 1) % 3
    S[2 * j:2 * j + 2, 2 * i:2 * i + 2] = [[c, -s], [s, c]]
check("発展2(2) 120° 回す操作 S：原子1→2→3→1、S^T K S = K、S^T S = 1、S³ = 1", np.allclose(np.array([[c, -s], [s, c]]) @ pos[0], pos[1]) and np.allclose(S.T @ K @ S, K) and np.allclose(S.T @ S, np.eye(6)) and np.allclose(S @ S @ S, np.eye(6)))
check("発展2(2) S で変わらない形は、外へ動く形と回転の形の線形結合だけ（2次元）", np.linalg.matrix_rank(S - np.eye(6)) == 4 and np.allclose(S @ out, out) and np.allclose(S @ rot, rot))
bb = sp.symbols("beta", real=True)
xi_, yi_, xj_, yj_ = sp.symbols("xi yi xj yj", real=True)
Ub = sp.Rational(1, 2) * k * ((xj_ - xi_) * sp.cos(bb) + (yj_ - yi_) * sp.sin(bb)) ** 2
check("発展2(2) ばね1本の対角の分は 2k（向きによらない）、K のトレースは 6k", zero(sum(sp.diff(Ub, q, 2) for q in (xi_, yi_, xj_, yj_)) - 2 * k) and close(np.trace(K), 6))
check("発展2(2) 0+0+0+3+2ω_E² = 6 → ω_E² = 3/2", close((6 - 3) / 2, 1.5))
h = np.sqrt(3) / 2
f = np.array([0, 1, h, -0.5, -h, -0.5])
check("発展2(3) 形 (0,1),(√3/2,−1/2),(−√3/2,−1/2) は、平行移動・回転・外へ動く形と直交し、K a = (3/2)k a", all(abs(f @ v) < 1e-12 for v in (tx, ty, rot, out)) and np.allclose(K @ f, 1.5 * f))
check("発展2(3) ばねの伸びは 1-2：√3/2、2-3：−√3、3-1：√3/2（和は0）", np.allclose([v @ f for v in B], [h, -np.sqrt(3), h]) and abs(sum(v @ f for v in B)) < 1e-12)
check("発展2(3) U の係数 3+3/4+3/4 = 9/2、T の係数 3 → ω² = 3/2", close(3 + 0.75 + 0.75, 4.5) and close(f @ f, 3) and close(4.5 / 3, 1.5))
check("発展2 別の道：外へ動く形の U の係数 9、T の係数 3 → 3", close(out @ K @ out, 9) and close(out @ out, 3))
Fw = -sum(((v @ out) / abs(v @ out)) * v[:2] for v in B)  # 伸びを r = 1 とみなしたときの、原子1にはたらく力
check("発展2 誤り1：伸びを r とすると、中心の向きの力は √3、ω_A² = √3、トレースから ω_E² = (6−√3)/2 = 2.1", close(-Fw @ pos[0], np.sqrt(3)) and abs(Fw @ [1, 0]) < 1e-12 and rnd((6 + Fw @ pos[0]) / 2, 2.1, 2))
check("発展2 誤り2：どれも2つずつなら7つ、ω² の和は 9", 3 + 2 + 2 == 7 and close(2 * 3 + 2 * 1.5, 9))
one = np.array([0, 1, 0, 0, 0, 0.0])
check("発展2 誤り3：原子1だけが動く形はエネルギーの比が 3/2 だが、基準振動ではない（原子2に力、外へ動く形との内積 ≠ 0）", close(one @ K @ one, 1.5) and np.linalg.norm((K @ one)[2:4]) > 0.1 and abs(one @ out) > 0.1)
on = [ty / np.linalg.norm(ty), out / np.linalg.norm(out), f / np.linalg.norm(f)]
check("発展2 誤り3：それは平行移動・外へ動く形・(3)の形の3つの混ざり", np.allclose(sum((one @ v) * v for v in on), one))
check("発展2 もう一歩：0°・120°・240° 回した形の和は0、独立なのは2つ", np.allclose(f + S @ f + S @ S @ f, 0) and np.linalg.matrix_rank(np.array([f, S @ f, S @ S @ f])) == 2)
# 面に垂直な向き：ばねの1次の伸びに入らない → 3つとも角振動数0。分子の振動の数 3·3 − 6 = 3
check("発展2 確かめ：3×3 − 6 = 3 は、面の中で見つけた振動の数と同じ", 9 - 6 == int(np.sum(w2 > 1e-9)))

# ══ 発展3　裏返る時刻 ═════════════════════════════════════════
o1, o2, o3, i0, Om, dl = sp.symbols("o1 o2 o3 I_0 Omega delta", positive=True)
Lsq = i0**2 * (o1**2 + 4 * o2**2 + 9 * o3**2)
T2 = i0 * (o1**2 + 2 * o2**2 + 3 * o3**2)
check("発展3(1) |L|² − 2 I2 T = I0²(3ω3² − ω1²)", zero(Lsq - 2 * i0 * T2 - i0**2 * (3 * o3**2 - o1**2)))
eul = (-o2 * o3, o3 * o1, -o1 * o2 / 3)
I123 = (1, 2, 3)
check("発展3 1:2:3 のオイラーの運動方程式", zero(I123[0] * eul[0] + (3 - 2) * o2 * o3) and zero(I123[1] * eul[1] + (1 - 3) * o3 * o1) and zero(I123[2] * eul[2] + (2 - 1) * o1 * o2))
check("発展3(1) W = 3ω3² − ω1² は一定", zero(sum(sp.diff(3 * o3**2 - o1**2, q) * e for q, e in zip((o1, o2, o3), eul))))
r3 = sp.sqrt(3)
lam = Om / r3
w1t = dl * Om / 2 * (-(r3 - 1) * sp.exp(lam * t) + (r3 + 1) * sp.exp(-lam * t))
w3t = dl * Om / (2 * r3) * ((r3 - 1) * sp.exp(lam * t) + (r3 + 1) * sp.exp(-lam * t))
check("発展3(1) 小さなずれの解が dω1=−Ωω3, dω3=−Ωω1/3 と、はじめの値 δΩ を満たす", zero(d(w1t) + Om * w3t) and zero(d(w3t) + Om * w1t / 3) and zero(w1t.subs(t, 0) - dl * Om) and zero(w3t.subs(t, 0) - dl * Om))
check("発展3(1) 大きくなる部分は ω1 = −√3 ω3", zero(-(r3 - 1) / 2 / ((r3 - 1) / (2 * r3)) + r3))
S2, S1 = -Om * sp.tanh(lam * t), -Om / sp.cosh(lam * t)
S3 = -S1 / r3
res = [d(S1) + S2 * S3, d(S2) - S3 * S1, d(S3) + S1 * S2 / 3]
check("発展3(2) ω2=−Ω tanh, ω1=−Ω/cosh, ω3=−ω1/√3 はオイラーの運動方程式の解で W=0", all(sp.simplify(e.rewrite(sp.exp)) == 0 for e in res) and zero(3 * S3**2 - S1**2))
check("発展3(2) t→−∞ で Ω、t→+∞ で −Ω、符号が変わるのは1回", sp.limit(S2.subs(Om, 1), t, -sp.oo) == 1 and sp.limit(S2.subs(Om, 1), t, sp.oo) == -1 and sp.solve(S2.subs(Om, 1), t) == [0])
check("発展3(2) 問題文で除いた回転 (0, Ω, 0) も、W=0 の解（裏返らない）", all(e.subs({o1: 0, o3: 0}) == 0 for e in eul) and (3 * o3**2 - o1**2).subs({o1: 0, o3: 0}) == 0)
z = sp.symbols("z", real=True)
check("発展3(2) 部分分数と、z = e^(−2λs) から −Ω(1−z)/(1+z) = −Ω tanh λs", zero(1 / (Om**2 - z**2) - (1 / (Om + z) + 1 / (Om - z)) / (2 * Om)) and sp.simplify((-(1 - sp.exp(-2 * z)) / (1 + sp.exp(-2 * z)) + sp.tanh(z)).rewrite(sp.exp)) == 0)
aa, bbb, ss = sp.symbols("aa bbb ss", positive=True)
u1 = r3 * (-aa * sp.exp(-lam * ss) + bbb * sp.exp(lam * ss))
u3 = aa * sp.exp(-lam * ss) + bbb * sp.exp(lam * ss)
check("発展3(3) ω2=−Ω の近くの1次式 dω1=Ωω3, dω3=Ωω1/3 の解で、W = 12ab", zero(sp.diff(u1, ss) - Om * u3) and zero(sp.diff(u3, ss) - Om * u1 / 3) and zero(3 * u3**2 - u1**2 - 12 * aa * bbb))
a_ = 2 * Om / r3
b_ = 2 * dl**2 * Om**2 / (12 * a_)
check("発展3(3) b = √3 δ²Ω/12、√3 b = δ²Ω/4", zero(b_ - r3 * dl**2 * Om / 12) and zero(r3 * b_ - dl**2 * Om / 4))
T1 = lambda q: math.sqrt(3) * math.log(4 / ((math.sqrt(3) - 1) * q))
DT = lambda q: math.sqrt(3) * math.log(8 / q**2)
check("発展3(3) 2e^(−λt1) = (√3−1)δ/2、δ²/4 = 2e^(−λΔ)", close(2 * math.exp(-T1(0.02) / math.sqrt(3)), (math.sqrt(3) - 1) * 0.01) and close(2 * math.exp(-DT(0.02) / math.sqrt(3)), 0.0001))
check("発展3(3) 4/((√3−1)·0.02) = 273、√3−1 = 0.732、8/0.02² = 20000", rnd(4 / ((math.sqrt(3) - 1) * 0.02), 273, 3) and rnd(math.sqrt(3) - 1, 0.732, 3) and close(8 / 0.02**2, 20000))
check("発展3 与えた値：√3=1.73、ln10=2.30、ln273=5.61、ln20000=9.90", rnd(math.sqrt(3), 1.73, 3) and rnd(math.log(10), 2.30, 3) and rnd(math.log(273), 5.61, 3) and rnd(math.log(20000), 9.90, 3))
check("発展3(3) t1 = 9.7/Ω、間隔 17/Ω、図2の 26.9/Ω（与えた値で計算しても同じ）", rnd(T1(0.02), 9.7, 2) and rnd(DT(0.02), 17, 2) and rnd(T1(0.02) + DT(0.02), 26.9, 3) and rnd(1.73 * 5.61, 9.7, 2) and rnd(1.73 * 9.90, 17, 2))
check("発展3(3) δ を1/10 にすると 4.0/Ω 遅れる、1回転は 6.3/Ω、9.7 は1回転半、4.0 は 0.6 回転", rnd(T1(0.002) - T1(0.02), 4.0, 2) and rnd(1.73 * 2.30, 4.0, 2) and rnd(2 * math.pi, 6.3, 2) and rnd(T1(0.02) / (2 * math.pi), 1.5, 2) and rnd(3.99 / (2 * math.pi), 0.6, 1))


def flips(del_, T_=45):
    ff = lambda _, q: [-q[1] * q[2], q[2] * q[0], -q[0] * q[1] / 3]
    tt, w_ = ivp(ff, [del_, 1, del_], T_, 450001)
    return tt, w_, tt[np.where(np.diff(np.sign(w_[1])))[0]]


tt, wn, cr = flips(0.02)
check("発展3 確かめ：数値の解の裏返りは 9.71、26.86（式では 9.72、26.87）", rnd(cr[0], 9.71, 3) and rnd(cr[1], 26.86, 4) and rnd(T1(0.02), 9.72, 3) and rnd(T1(0.02) + DT(0.02), 26.87, 4))
_, _, cr2 = flips(0.002)
check("発展3 数値：δ=0.002 では 9.71 + 3.99 くらい", abs(cr2[0] - cr[0] - math.sqrt(3) * math.log(10)) < 0.01)
src = (HERE / "hatten03-ans.typ").read_text()
fig = [float(q) for q in re.search(r"#let num = \(([^)]*)\)", src)[1].split(",")]
val = np.interp(np.arange(len(fig)), tt, wn[1])
check(f"発展3 図2の点 {len(fig)} 個は、数値の解の ω2", np.max(np.abs(val - fig)) < 6e-4)
tm = T1(0.02) + DT(0.02) / 2
pas = np.where(tt < tm, -np.tanh((tt - T1(0.02)) / math.sqrt(3)), np.tanh((tt - T1(0.02) - DT(0.02)) / math.sqrt(3)))
check("発展3 図2の2つの tanh は、数値の解と 0.01 以内で合う（つなぎ目は 18.3）", np.max(np.abs(pas - wn[1])[tt < 31]) < 0.01 and abs(tm - 18.3) < 0.05)
check("発展3 誤り1：2/δ とすると 8.0/Ω で、2割近く早い。(√3−1)/2 = 0.37", rnd(math.sqrt(3) * math.log(100), 8.0, 2) and 0.17 < 1 - math.sqrt(3) * math.log(100) / T1(0.02) < 0.2 and rnd((math.sqrt(3) - 1) / 2, 0.37, 2))
check("発展3 誤り2：2 t1 = 19/Ω、間隔の半分は 8.6/Ω", rnd(2 * T1(0.02), 19, 2) and rnd(DT(0.02) / 2, 8.6, 2))
tau = math.sqrt(3) / 2 * math.log((math.sqrt(3) + 1) / (math.sqrt(3) - 1))
check("発展3 誤り2：ずれがいちばん小さくなるまでの時間 = t1 − 間隔/2", close(tau, T1(0.02) - DT(0.02) / 2, 1e-9))
check("発展3 誤り3：ω·L = 2T はいつも同じ正の値", np.ptp(wn[0] ** 2 + 2 * wn[1] ** 2 + 3 * wn[2] ** 2) < 1e-8)
i1, i2, i3 = 1.0, 1.7, 3.1
J = np.array([[0, (i2 - i3) / i1], [(i1 - i2) / i3, 0]])
check("発展3 もう一歩：λ = Ω√((I3−I2)(I2−I1)/(I1I3))", close(max(np.linalg.eigvals(J).real), math.sqrt((i3 - i2) * (i2 - i1) / (i1 * i3))))

# ══ 発展4　手を放したこま ══════════════════════════════════════
I1, I3, D, p, th1, u, ee = sp.symbols("I_1 I_3 D p theta_1 u epsilon", positive=True)
th, ph, ps = (sp.Function(q)(t) for q in ("theta", "phi", "psi"))
om3 = d(ps) + d(ph) * sp.cos(th)
Lt = I1 / 2 * (d(th) ** 2 + d(ph) ** 2 * sp.sin(th) ** 2) + I3 / 2 * om3**2 - D * sp.cos(th)
check("発展4 p_ψ = I3ω3、p_φ = I1φ'sin²θ + pcosθ", zero(sp.diff(Lt, d(ps)) - I3 * om3) and zero(sp.diff(Lt, d(ph)) - I1 * d(ph) * sp.sin(th) ** 2 - I3 * om3 * sp.cos(th)))
check("発展4(2) θ の式 I1θ'' = I1φ'²sinθcosθ − pφ'sinθ + Mgd sinθ", zero(sp.diff(Lt, th) - (I1 * d(ph) ** 2 * sp.sin(th) * sp.cos(th) - I3 * om3 * d(ph) * sp.sin(th) + D * sp.sin(th))))


def top(I1_, p_, D_, a1, T_, n=4001, wrong=False):
    pf = p_ * math.cos(a1)

    def ff(_, q):
        fd = (pf - p_ * math.cos(q[0])) / (I1_ * math.sin(q[0]) ** 2)
        return [q[1], (I1_ * fd**2 * math.sin(q[0]) * math.cos(q[0]) - p_ * fd * math.sin(q[0]) + D_ * math.sin(q[0])) / I1_, fd]
    return ivp(ff, [a1, 0, 0], T_, n)


ts, w = top(1.0, 2.0, 1.0, math.pi / 3, 12, 40001)
check("発展4(1) θ1=60°、p²=4I1Mgd：数値で追っても、いちばん沈んだ傾きは 90°", abs(np.degrees(w[0].max()) - 90) < 1e-4)
ts, w = top(1.0, 3.0, 1.0, math.radians(40), 12, 40001)
c2 = math.cos(w[0].max())
check("発展4(1) ほかの値でも p²(cosθ1−cosθ2) = 2I1Mgd sin²θ2", close(9 * (math.cos(math.radians(40)) - c2), 2 * (1 - c2**2), 1e-6))
q = sp.symbols("q")
check("発展4(1) 2(1/2 − z) = 1 − z² の解は 0 と 2", sorted(sp.solve(2 * (sp.Rational(1, 2) - q) - 1 + q**2, q)) == [0, 2])
phd = p * (sp.cos(th1) - sp.cos(th1 + ee * u)) / (I1 * sp.sin(th1 + ee * u) ** 2)
check("発展4(2) φ' ≈ pu/(I1 sinθ1)", zero(sp.diff(phd, ee).subs(ee, 0) - p * u / (I1 * sp.sin(th1))))
rhs = I1 * phd**2 * sp.sin(th1 + ee * u) * sp.cos(th1 + ee * u) - p * phd * sp.sin(th1 + ee * u) + D * sp.sin(th1 + ee * u)
check("発展4(2) u の1次：−p²u/I1 + Mgd cosθ1 u、0次：Mgd sinθ1（落とす項の比は I1Mgd cosθ1/p²）", zero(sp.diff(rhs, ee).subs(ee, 0) - (-p**2 / I1 + D * sp.cos(th1)) * u) and zero(rhs.subs(ee, 0) - D * sp.sin(th1)))
wn_, u0s = p / I1, I1 * D * sp.sin(th1) / p**2
us = u0s * (1 - sp.cos(wn_ * t))
fs = u0s * (wn_ * t - sp.sin(wn_ * t)) / sp.sin(th1)
check("発展4(2) u と φ の解が、方程式とはじめの条件を満たす", zero(I1 * d(us, 2) + p**2 / I1 * us - D * sp.sin(th1)) and us.subs(t, 0) == 0 and d(us).subs(t, 0) == 0 and zero(d(fs) * sp.sin(th1) - wn_ * us) and fs.subs(t, 0) == 0)
I1v, pv, Dv, a1 = 7.0e-4, 4.0e-4 * 250, 0.20 * 9.8 * 0.050, math.radians(30)
u0, wnv = I1v * Dv * math.sin(a1) / pv**2, pv / I1v
check("発展4(3) p=0.10、Mgd=0.098、I1Mgd/p²=6.86e-3、u0=3.43e-3、2u0=6.86e-3 rad=0.39°", close(pv, 0.10) and close(Dv, 0.098) and close(I1v * Dv / pv**2, 6.86e-3) and close(u0, 3.43e-3) and rnd(math.degrees(2 * u0), 0.39, 2) and rnd(180 / math.pi, 57.3, 3))
check("発展4(3) ω_n=143 rad/s、23回/s、平均 0.98 rad/s、1周 6.4 s", rnd(wnv, 143, 3) and rnd(wnv / 2 / math.pi, 23, 2) and close(Dv / pv, 0.98) and rnd(2 * math.pi / 0.98, 6.4, 2))
Tn = 2 * math.pi / wnv
ts, w = top(I1v, pv, Dv, a1, 10.5 * Tn, 42001)
top_i = np.where((w[1][:-1] < 0) & (w[1][1:] >= 0))[0][-1]  # 章動がちょうど何回か終わった時刻（軸がいちばん上にもどったとき）
check("発展4(3) 数値：厳密な解の φ' の平均（章動のちょうど何回分か）は 0.98 rad/s から 1% 以内、φ' は 0 と約2倍のあいだ", abs(w[2, top_i] / ts[top_i] / 0.98 - 1) < 0.01 and np.gradient(w[2], ts).min() > -1e-3 and abs(np.gradient(w[2], ts).max() / 1.96 - 1) < 0.02)
dep = math.degrees(w[0].max()) - 30
check("発展4 確かめ：近似しない沈む角度は 0.40°、近似とのずれは2%ほど", rnd(dep, 0.40, 2) and 0.01 < 1 - math.degrees(2 * u0) / dep < 0.025)
check("発展4(3) 失った位置の分 2Mgd u0 sinθ1 = 首振りの (1/2)I1(2ω_n u0)²、I1ω_n²u0 = Mgd sinθ1", close(2 * Dv * u0 * math.sin(a1), 0.5 * I1v * (2 * wnv * u0) ** 2) and close(I1v * wnv**2 * u0, Dv * math.sin(a1)))
check("発展4(3) 10 cm 先での上下の幅 7e-4 m", rnd(0.10 * 2 * u0, 7e-4, 1))
wr = u0 * (math.cosh(wnv * 0.04) - 1)
check("発展4 誤り1：符号が逆だと u''=+ω_n²(u+u0) で、0.04 s に約30°", rnd(math.degrees(wr), 30, 2))
Uw = -(p * (sp.cos(th1) - sp.cos(th1 + ee * u))) ** 2 / (2 * I1 * sp.sin(th1 + ee * u) ** 2) + D * sp.cos(th1 + ee * u)
check("発展4 誤り1：先に入れたときの1次の力は +p²u/I1（符号が逆）", zero(-sp.diff(Uw, u).diff(ee).subs(ee, 0) - D * sp.sin(th1)) and zero(sp.diff(-sp.diff(Uw, u), ee, 2).subs(ee, 0) / 2 - (p**2 / I1 + D * sp.cos(th1)) * u))
a60 = 2 * math.sin(math.pi / 3) / 4
check("発展4 誤り2：2u0 = √3/4 = 0.43 rad = 25°、θ2 ≈ 85°", close(a60, math.sqrt(3) / 4) and rnd(a60, 0.43, 2) and rnd(math.degrees(a60), 25, 2) and rnd(60 + math.degrees(a60), 85, 2))
ts, w = ivp(lambda _, q_: [q_[1], (I1v * ((pv * math.cos(a1) + I1v * (Dv / pv) * math.sin(a1) ** 2 - pv * math.cos(q_[0])) / (I1v * math.sin(q_[0]) ** 2)) ** 2 * math.sin(q_[0]) * math.cos(q_[0]) - pv * ((pv * math.cos(a1) + I1v * (Dv / pv) * math.sin(a1) ** 2 - pv * math.cos(q_[0])) / (I1v * math.sin(q_[0]) ** 2)) * math.sin(q_[0]) + Dv * math.sin(q_[0])) / I1v], [a1, 0], 5 * Tn, 4001)
check("発展4 もう一歩：φ'=Mgd/p をつけてはなすと、傾きの変化は 2u0 の 2% 以下", np.max(np.abs(w[0] - a1)) < 0.02 * 2 * u0)

# ══ 発展5　月の長い軸 ═════════════════════════════════════════
rng = np.random.default_rng(13)
pts = rng.normal(size=(14, 3)) * np.array([1.0, 0.7, 0.4])
ms = rng.uniform(1, 2, 14)
pts -= (ms[:, None] * pts).sum(0) / ms.sum()
nv = np.array([2.0, -1, 2]) / 3
In = np.sum(ms * (np.sum(pts**2, 1) - (pts @ nv) ** 2))
r2 = np.sum(ms * np.sum(pts**2, 1))
J = sum(mm * (q_ @ q_ * np.eye(3) - np.outer(q_, q_)) for mm, q_ in zip(ms, pts))


def Uex(eps_):
    return -np.sum(ms / np.linalg.norm(nv + eps_ * pts, axis=1))


e_ = 1e-3
num2 = (Uex(e_) + Uex(-e_) - 2 * Uex(0)) / (2 * e_**2)
check("発展5(1) U の2次の項 = (GM/2R³)Σm(r²−3s²) = (GM/2R³)(3I_n − 2Σmr²)（質点14個の直接の和と比べる）", close(num2, 0.5 * np.sum(ms * (np.sum(pts**2, 1) - 3 * (pts @ nv) ** 2)), 1e-4) and close(num2, 1.5 * In - r2, 1e-4))
check("発展5(1) I_n = n^T I n、Σmr² = (I1+I2+I3)/2、1次の項は0", close(nv @ J @ nv, In) and close(np.trace(J) / 2, r2) and abs(Uex(e_) - Uex(-e_)) / (2 * e_) < 1e-4)
xx = sp.symbols("xx")
check("発展5(1) (1+x)^(−1/2) ≈ 1 − x/2 + 3x²/8", zero(sp.series((1 + xx) ** sp.Rational(-1, 2), xx, 0, 3).removeO() - (1 - xx / 2 + 3 * xx**2 / 8)))
al = sp.Function("alpha")(t)
Ia, Ib, Ic = sp.symbols("Ia Ib Ic", positive=True)
Lm = Ic / 2 * (Om + d(al)) ** 2 - sp.Rational(3, 2) * Om**2 * (Ib - Ia) * sp.sin(al) ** 2
check("発展5(2) I_n = I1cos²α + I2sin²α（主軸1が線から α 進む）", zero((sp.Matrix([[sp.cos(b), -sp.sin(b), 0]]) * sp.diag(Ia, Ib, Ic) * sp.Matrix([sp.cos(b), -sp.sin(b), 0]))[0] - Ia * sp.cos(b) ** 2 - Ib * sp.sin(b) ** 2))
check("発展5(2) I3α'' = −(3/2)Ω²(I2−I1) sin2α", zero(sp.expand_trig(d(sp.diff(Lm, d(al))) - sp.diff(Lm, al) - Ic * d(al, 2) - sp.Rational(3, 2) * Om**2 * (Ib - Ia) * sp.sin(2 * al))))
hm = d(al) * sp.diff(Lm, d(al)) - Lm
check("発展5(3) h = I3α'²/2 + V − I3Ω²/2", zero(hm - (Ic / 2 * d(al) ** 2 + sp.Rational(3, 2) * Om**2 * (Ib - Ia) * sp.sin(al) ** 2 - Ic * Om**2 / 2)))
V = sp.Rational(3, 2) * Om**2 * (Ib - Ia) * sp.sin(b) ** 2
check("発展5(2) V''(0) = 3Ω²(I2−I1) > 0、V''(90°) < 0", zero(sp.diff(V, b, 2).subs(b, 0) - 3 * Om**2 * (Ib - Ia)) and zero(sp.diff(V, b, 2).subs(b, sp.pi / 2) + 3 * Om**2 * (Ib - Ia)))
rat = math.sqrt(3 * 2.3e-4)
check("発展5(3) √6.9=2.63、比 2.63e-2、周期 1040 日 = 2.8 年", rnd(math.sqrt(6.9), 2.63, 3) and rnd(rat, 2.63e-2, 3) and rnd(27.3 / rat, 1040, 3) and rnd(27.3 / 0.0263, 1040, 3) and rnd(27.3 / rat / 365.25, 2.8, 2))
check("発展5(3) 境目は 2.6%", rnd(rat * 100, 2.6, 2) and rnd(rat, 0.026, 2))


def moon(v0):
    _, q_ = ivp(lambda _, q__: [q__[1], -1.5 * 2.3e-4 * math.sin(2 * q__[0])], [0, v0], 2000, 20001)
    return np.abs(q_[0]).max()


check("発展5(3) 数値：α' = 0.0260Ω なら 90° をこえず、0.0266Ω なら回り続ける", moon(0.0260) < math.pi / 2 and moon(0.0266) > 2 * math.pi)
# 地球の引力を質点ごとに計算して、月の形の剛体の向きの運動を直接追う（Ω=1、R=1）
aR = 2e-3
msm = np.array([1.0, 1, 1, 1])
ptm = aR * np.array([[1.3, 0], [-1.3, 0], [0, 1.0], [0, -1.0]])
I3m = np.sum(msm * np.sum(ptm**2, 1))
I1m, I2m = np.sum(msm * ptm[:, 1] ** 2), np.sum(msm * ptm[:, 0] ** 2)


def torque(q_):
    c_, s_ = math.cos(q_), math.sin(q_)
    r_ = ptm @ np.array([[c_, s_], [-s_, c_]])
    P_ = r_ + np.array([1.0, 0])
    F = -msm[:, None] * P_ / np.linalg.norm(P_, axis=1)[:, None] ** 3
    return np.sum(r_[:, 0] * F[:, 1] - r_[:, 1] * F[:, 0])


check("発展5(2) 質点ごとの引力のトルクの和が −(3/2)Ω²(I2−I1) sin2α（重心のまわり）", all(close(torque(q_), -1.5 * (I2m - I1m) * math.sin(2 * q_), 2e-2) for q_ in (0.3, 0.8, 1.2)))
check("発展5(2) トルクは長い軸を線にそろえる向き", I1m < I2m and torque(0.3) < 0 and torque(-0.3) > 0)
Rr, rr_ = 1.0, 1e-2
Upa, Upe = -(1 / (Rr + rr_) + 1 / (Rr - rr_)), -2 / math.sqrt(Rr**2 + rr_**2)
check("発展5 確かめ：棒を縦と横に置いた差 3GMm'r²/R³、それぞれの近似", close(Upe - Upa, 3 * rr_**2, 1e-3) and close(Upa, -2 * (1 + rr_**2), 1e-6) and close(Upe, -2 * (1 - rr_**2 / 2), 1e-6) and close(1.5 * 2 * rr_**2, 3 * rr_**2))
check("発展5 誤り3：sin2α≈α とすると周期は √2 倍の 1470 日", rnd(27.3 / rat * math.sqrt(2), 1470, 3))
check("発展5 もう一歩：棒（I1=0, I2=I3）では √3Ω、周期は 0.58 倍", rnd(1 / math.sqrt(3), 0.58, 2))

# ══ 総合1　二酸化炭素 ═════════════════════════════════════════
m1, r, l, pp, W0 = sp.symbols("m_1 r ell p_p Omega_0", positive=True)
Jm = sum((mm * (v_.dot(v_) * sp.eye(3) - v_ * v_.T) for mm, v_ in ((m1, sp.Matrix([0, 0, l])), (m1, sp.Matrix([0, 0, -l])))), sp.zeros(3, 3))
check("総合1(2) 慣性テンソルは diag(2m1ℓ², 2m1ℓ², 0)", Jm == sp.diag(2 * m1 * l**2, 2 * m1 * l**2, 0))
vb = np.array([1.0, -2, 1])
kx = np.array([[1.0, -1, 0], [-1, 2, -1], [0, -1, 1]])
KK = np.zeros((9, 9))
for j_, Kj in enumerate((0.1 * np.outer(vb, vb), 0.1 * np.outer(vb, vb), kx)):
    KK[np.ix_([j_, j_ + 3, j_ + 6], [j_, j_ + 3, j_ + 6])] = Kj
mi = np.repeat(1 / np.sqrt([16.0, 12, 16]), 3)
ev = np.linalg.eigvalsh(KK * np.outer(mi, mi))
check("総合1(2) 9個のうち角振動数0が5（平行移動3・回転2）、振動4", np.sum(np.abs(ev) < 1e-10) == 5 and np.sum(ev > 1e-10) == 4)
# (3)：軸の向き e3 = (sinφ sinθ, −cosφ sinθ, cosθ) を直接微分して T を出す
e3 = sp.Matrix([sp.sin(ph) * sp.sin(th), -sp.cos(ph) * sp.sin(th), sp.cos(th)])
v_ = e3.applyfunc(d) * l
check("総合1(3) O の速度から直接 T = m1ℓ²(θ'²+φ'²sin²θ)", zero(sp.trigsimp(sp.expand(2 * m1 / 2 * v_.dot(v_))) - m1 * l**2 * (d(th) ** 2 + d(ph) ** 2 * sp.sin(th) ** 2)))
check("総合1(3) θ=90° で p_φ = 2m1ℓ²φ' = |L|（O の位置と速度の外積）", zero(sp.simplify((2 * m1 * (l * e3).cross(v_)).subs(th, sp.pi / 2).doit()[2] - 2 * m1 * l**2 * d(ph))))
rt = sp.Function("r")(t)
xo = sp.Matrix([rt * sp.cos(ph), rt * sp.sin(ph)])
Lr = 2 * m1 / 2 * xo.diff(t).dot(xo.diff(t)) - 2 * k / 2 * (rt - l) ** 2
check("総合1(4) L = m1r'² + m1r²φ'² − k(r−ℓ)²", zero(sp.trigsimp(sp.expand(Lr)) - (m1 * d(rt) ** 2 + m1 * rt**2 * d(ph) ** 2 - k * (rt - l) ** 2)))
Ue = pp**2 / (4 * m1 * r**2) + k * (r - l) ** 2
check("総合1(5) m1r²φ'² = p²/(4m1r²)", zero(m1 * r**2 * (pp / (2 * m1 * r**2)) ** 2 - pp**2 / (4 * m1 * r**2)))
check("総合1(5) r=ℓ で U_eff の傾きは負（底は r>ℓ）", sp.simplify(sp.diff(Ue, r).subs(r, l) + pp**2 / (2 * m1 * l**3)) == 0)
pO = 2 * m1 * r**2 * W0
check("総合1(6) U_eff'=0 は k(r*−ℓ) = m1r*Ω²", zero(sp.diff(Ue, r).subs(pp, pO) - 2 * (k * (r - l) - m1 * r * W0**2)))
x_ = (2.0e12 / 2.5e14) ** 2
check("総合1(6) (Ω/ω_s)² = 6.4e-5、ℓ に対する伸び 6.4004e-5", close(x_, 6.4e-5) and f"{x_ / (1 - x_) * 1e5:.4f}" == "6.4004")
check("総合1(7) ω² = U_eff''/(2m1) = k/m1 + 3Ω²、U_eff'' = 6m1Ω² + 2k", zero(sp.diff(Ue, r, 2).subs(pp, pO) - 6 * m1 * W0**2 - 2 * k))


def co2(Om_, amp):
    """m1=k=ℓ=1 で、r* から少しずらして追い、r の振動の角振動数を測る"""
    rs = 1 / (1 - Om_**2)
    p_ = 2 * rs**2 * Om_
    ts_, q_ = ivp(lambda _, z_: [z_[1], p_**2 / (4 * z_[0] ** 3) - (z_[0] - 1)], [rs + amp, 0], 60, 600001)
    y = q_[0] - rs
    zc = ts_[np.where((y[:-1] > 0) & (y[1:] <= 0))[0]]
    return 2 * math.pi * (len(zc) - 1) / (zc[-1] - zc[0])


check("総合1(7) 数値：Ω=0.4ω_s でも ω² = 1 + 3Ω²（近似なし）", close(co2(0.4, 1e-4) ** 2, 1 + 3 * 0.16, 1e-4))
e0 = sp.symbols("e0", positive=True)
q = sp.symbols("q", positive=True)
x1 = q  # E0/(kℓ²) = q
umin = lambda qq: min((qq / (1 + xx_) ** 2 + xx_**2) for xx_ in np.linspace(0, 3 * qq, 30001))
check("総合1(8) 数値：いちばん低いエネルギー ≈ E0 − E0²/(kℓ²)（E0/(kℓ²) = 1e-3 で確かめる）", close((1e-3 - umin(1e-3)) / 1e-3, 1e-3, 2e-2))
check("総合1(8) E0/(kℓ²) = m1Ω²/k = 6.4e-5（E0 = m1ℓ²Ω²）、1.5×6.4e-5 = 9.6e-5、ω_s/Ω = 125", zero((2 * m1 * l**2 * W0) ** 2 / (4 * m1 * l**2) / (k * l**2) - m1 * W0**2 / k) and close(1.5 * x_, 9.6e-5) and close(2.5e14 / 2.0e12, 125) and rnd(math.sqrt(1 + 3 * x_) - 1, 9.6e-5, 2))
check("総合1(8) 落とした 3E0x² は、残した kℓ²x² の 2e-4 倍以下。1/(1+x)² の x² の係数は 3", 3 * x_ < 2e-4 and sp.series((1 + xx) ** -2, xx, 0, 3).coeff(xx, 2) == 3)
check("総合1 確かめ：1回転 3.1e-12 s、1回の振動 2.5e-14 s", rnd(2 * math.pi / 2.0e12, 3.1e-12, 2) and rnd(2 * math.pi / 2.5e14, 2.5e-14, 2))
Uwr = -pp**2 / (4 * m1 * r**2) + k * (r - l) ** 2
check("総合1 誤り1：先に入れると k(r*−ℓ) = −m1r*Ω²（縮む）", zero(sp.diff(Uwr, r).subs(pp, pO) - 2 * (k * (r - l) + m1 * r * W0**2)))
Ufx = -m1 * r**2 * W0**2 + k * (r - l) ** 2
check("総合1 誤り2：φ'=Ω に固定すると、つり合いは同じ式、ω² = ω_s² − Ω²", zero(sp.diff(Ufx, r) - 2 * (k * (r - l) - m1 * r * W0**2)) and zero(sp.diff(Ufx, r, 2) / (2 * m1) - (k / m1 - W0**2)))
check("総合1 誤り3：m1 で割ると 2ω_s² + 6Ω²", zero((6 * m1 * W0**2 + 2 * k) / m1 - (2 * k / m1 + 6 * W0**2)))
rs_ = [float(q_.real) for q_ in np.roots([2, -2, 0, 0, -0.6]) if abs(q_.imag) < 1e-9 and q_.real > 0]
check("総合1 図2（ε=0.3）の谷の底は r = 1.182ℓ", rnd(rs_[0], 1.182, 4))

# ══ 総合2　ジャイロコンパス ══════════════════════════════════════
la = sp.symbols("lambda", positive=True)
H = Om * sp.cos(la)
OmV = sp.Matrix([H, 0, Om * sp.sin(la)])
E3 = sp.Matrix([sp.cos(al), sp.sin(al), 0])
Eh = sp.Matrix([-sp.sin(al), sp.cos(al), 0])
Ez = sp.Matrix([0, 0, 1])
omg = OmV + d(al) * Ez + d(ps) * E3
check("総合2(1) 3つの成分", zero(omg.dot(E3) - (d(ps) + H * sp.cos(al))) and zero(omg.dot(Eh) + H * sp.sin(al)) and zero(omg.dot(Ez) - d(al) - Om * sp.sin(la)))
# 車輪を質点の輪とみなし、慣性系での速度から T を直接計算する
rng = np.random.default_rng(2)


def Tdirect(a_, ad, psi, psd, Om_, la_, n=12):
    """半径1の輪（I3 = 1、I1 = 1/2、質量1）。重心のまわり。地面の軸の成分で速度 = Ω×r + dr/dt"""
    O_ = Om_ * np.array([math.cos(la_), 0, math.sin(la_)])
    T_, L_ = 0.0, np.zeros(3)

    def pos_(a__, ps__, j):
        q_ = ps__ + 2 * math.pi * j / n
        eh, ez = np.array([-math.sin(a__), math.cos(a__), 0]), np.array([0, 0, 1.0])
        return math.cos(q_) * eh + math.sin(q_) * ez  # e_横 × e_z = e_3 なので、ψ は e_3 に右ねじの向き

    for j in range(n):
        h_ = 1e-6
        rj = pos_(a_, psi, j)
        vj = (pos_(a_ + ad * h_, psi + psd * h_, j) - pos_(a_ - ad * h_, psi - psd * h_, j)) / (2 * h_) + np.cross(O_, rj)
        T_ += 0.5 / n * vj @ vj
        L_ += np.cross(rj, vj) / n
    return T_, L_, O_


okT = okh = True
for _ in range(5):
    a_, ad, psi, psd, Om_, la_ = rng.uniform(0.1, 1.4, 6)
    T_, L_, O_ = Tdirect(a_, ad, psi, psd, Om_, la_)
    H_ = Om_ * math.cos(la_)
    w3_ = psd + H_ * math.cos(a_)
    okT &= close(T_, 0.25 * (H_**2 * math.sin(a_) ** 2 + (ad + Om_ * math.sin(la_)) ** 2) + 0.5 * w3_**2, 1e-7)
    h1 = 0.25 * ad**2 - w3_ * H_ * math.cos(a_) - 0.25 * H_**2 * math.sin(a_) ** 2 + w3_**2 / 2 - 0.25 * (Om_ * math.sin(la_)) ** 2
    okh &= close(T_ - O_ @ L_, h1, 1e-7)
check("総合2(2) 質点の輪で直接計算した T が、ラグランジアンの式と一致", okT)
check("総合2(4)(5) T − Ω·L（質点の輪で直接計算）= I1α'²/2 + U_eff + p²/(2I3) − I1Ω²sin²λ/2", okh)
Lg = I1 / 2 * (H**2 * sp.sin(al) ** 2 + (d(al) + Om * sp.sin(la)) ** 2) + I3 / 2 * (d(ps) + H * sp.cos(al)) ** 2
hg = d(al) * sp.diff(Lg, d(al)) + d(ps) * sp.diff(Lg, d(ps)) - Lg
pc = sp.symbols("p_c", positive=True)
sb = pc / I3 - H * sp.cos(al)
check("総合2(5) h から ψ' を消した式", zero(hg.subs(d(ps), sb) - (I1 / 2 * d(al) ** 2 - pc * H * sp.cos(al) - I1 / 2 * H**2 * sp.sin(al) ** 2 + pc**2 / (2 * I3) - I1 / 2 * Om**2 * sp.sin(la) ** 2)))
ea = (d(sp.diff(Lg, d(al))) - sp.diff(Lg, al)).doit().subs(d(ps), sb)
check("総合2(5) ラグランジュ方程式とも一致：I1α'' = −dU_eff/dα", zero(ea - (I1 * d(al, 2) + pc * H * sp.sin(al) - I1 * H**2 * sp.sin(al) * sp.cos(al))))
O0, lv = 7.3e-5, math.radians(60)
wc = math.sqrt(2 * 2.0e3 * O0 * math.cos(lv))
check("総合2(6) 0.146、√0.146=0.382、周期 16 s", close(wc**2, 0.146) and rnd(wc, 0.382, 3) and rnd(2 * math.pi / wc, 16, 2) and rnd(6.28 / 0.382, 16, 2))
I3v, I1v2 = 2.0e-3, 1.0e-3
pv2 = I3v * 2.0e3
Lv = np.array([pv2, 0, I1v2 * O0 * math.sin(lv)])
Ov = O0 * np.array([math.cos(lv), 0, math.sin(lv)])
N = np.cross(Ov, Lv)
check("総合2(7) p=4.0、トルクは西向き 2.5e-4 N·m、第2項は無視できる", close(pv2, 4.0) and rnd(N[1], 2.5e-4, 2) and N[0] == 0 and N[2] == 0 and rnd(pv2 * O0 * math.sin(lv), 2.5e-4, 2) and rnd(math.sin(lv), 0.866, 3) and I1v2 * O0 / pv2 < 1e-7)
dr = -np.cross(Ov, [1.0, 0, 0])
check("総合2(7) 自由にすると東向き（−Ω sinλ）に動きだす", close(dr[1], -O0 * math.sin(lv)) and dr[0] == 0 and dr[2] == 0)
tn = 10 / (6.4e6 * O0 * math.cos(lv))
check("総合2(8) RΩcosλ=234 m/s、tanδ=0.043、2.5°", rnd(6.4e6 * O0 * math.cos(lv), 234, 3) and rnd(tn, 0.043, 2) and rnd(math.degrees(math.atan(tn)), 2.5, 2))
# 船の場所の鉛直を直接微分：緯度 λ(t)=λ0+vt/R、経度は自転
eps_ = 1e-5
up = lambda q_: np.array([math.cos(lv + 0.0428 * O0 * math.cos(lv) * q_) * math.cos(O0 * q_), math.cos(lv + 0.0428 * O0 * math.cos(lv) * q_) * math.sin(O0 * q_), math.sin(lv + 0.0428 * O0 * math.cos(lv) * q_)])
north = np.array([-math.sin(lv), 0, math.cos(lv)])
west = np.array([0, -1.0, 0])
dup = (up(1.0) - up(-1.0)) / 2
wh = np.cross(up(0), dup)  # 鉛直の向きを動かす角速度の水平な成分
check("総合2(8) 鉛直の向きの動きから求めた水平な角速度は、北に Ωcosλ、西に v/R", close(wh @ north, O0 * math.cos(lv), 1e-6) and close(wh @ west, 0.0428 * O0 * math.cos(lv), 1e-6))
check("総合2 確かめ：落とした項の割合 H/(4ω3) = 5e-9、1 g を 2.6 cm につるすと 2.5e-4 N·m", rnd(O0 * math.cos(lv) / (4 * 2.0e3), 5e-9, 1) and rnd(1e-3 * 9.8 * 0.026, 2.5e-4, 2))
Hv = O0 * math.cos(lv)
Lw = I1 / 2 * (H**2 * sp.sin(al) ** 2 + (d(al) + Om * sp.sin(la)) ** 2) + pc**2 / (2 * I3)
check("総合2 誤り1：先に入れると I1α'' = +I1H² sinαcosα（安定は東西）", zero((d(sp.diff(Lw, d(al))) - sp.diff(Lw, al)).doit() - I1 * d(al, 2) + I1 * H**2 * sp.sin(al) * sp.cos(al)))
check("総合2 誤り1：周期 2π/H = 1.7e5 s（約2日）", rnd(2 * math.pi / Hv, 1.7e5, 2) and rnd(2 * math.pi / Hv / 86400, 2, 1))
check("総合2 誤り3：tanδ = v/(RΩ) なら 1.2°", rnd(math.degrees(math.atan(10 / (6.4e6 * O0))), 1.2, 2))
# 枠の拘束つきの運動を数値で追う（p を大きくしすぎず、北のまわりの揺れの周期を確かめる）
ts, w = ivp(lambda _, q_: [q_[1], -wc**2 * math.sin(q_[0])], [0.05, 0], 40, 40001)
zc = ts[np.where((w[0][:-1] > 0) & (w[0][1:] <= 0))[0]]
check("総合2(6) 数値：揺れの周期は 16.4 s", rnd(zc[1] - zc[0], 16.4, 3))
# 自由な軸：慣性系で向きを保つ軸を地面から見ると、1恒星日で地軸のまわりを1周
Rm = lambda q_: np.eye(3) * math.cos(q_) + math.sin(q_) * np.array([[0, -Ov[2], Ov[1]], [Ov[2], 0, -Ov[0]], [-Ov[1], Ov[0], 0]]) / O0 + (1 - math.cos(q_)) * np.outer(Ov, Ov) / O0**2
check("総合2 もう一歩：自由な軸は、2π/Ω ≈ 23.9 時間で地軸のまわりを1周", np.allclose(Rm(-2 * math.pi) @ [1, 0, 0], [1, 0, 0]) and rnd(2 * math.pi / O0 / 3600, 23.9, 3))

print("----")
print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
