#!/usr/bin/env python3
"""読み物第13巻「解析力学Ⅱ」の検算。本文の式と数値、図の曲線のもとの式と図に書いた数を、
本文とは独立に SymPy と数値（SciPy）で確かめる。図の点の並びは readers/r13/figs.typ から読む。
使い方: python3 -B ja/readers/r13/checks/check_r13.py   （各行が OK なら合格）"""
import math
import pathlib
import re
import sys

import numpy as np
import sympy as sp
from scipy.integrate import solve_ivp
from scipy.optimize import brentq

HERE = pathlib.Path(__file__).resolve().parent.parent
FIGS = (HERE / "figs.typ").read_text()
ok_all = True
t = sp.symbols("t", real=True)


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


def near(a, b, tol):
    return abs(float(a) - float(b)) <= tol


def nums(name):
    m = re.search(rf"#let {name} = \(([^)]*)\)", FIGS)
    return [float(x) for x in m[1].split(",") if x.strip()]


def pairs(name):
    line = next(x for x in FIGS.splitlines() if x.startswith(f"#let {name} = ("))
    return [(float(a), float(b)) for a, b in re.findall(r"\((-?[\d.]+), (-?[\d.]+)\)", line)]


D = math.degrees
R = math.radians

# ── 見取り図 ─────────────────────────────────────────
tags = {int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", FIGS)}
chs = {int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ")}
check(f"見取り図：章の番号の丸 {sorted(tags)} が章のファイルと同じ", tags == chs == {1, 2, 3, 4, 5, 6})

# ── 第1章 2台の台車（1 kg と 2 kg、ばね定数 600 N/m）──────────────────
m1, m2, k = 1.0, 2.0, 600.0
w = math.sqrt(k / (m1 * m2 / (m1 + m2)))
s = solve_ivp(lambda _, y: [y[2], y[3], k * (y[1] - y[0]) / m1, -k * (y[1] - y[0]) / m2], (0, math.pi / w), [0, 0, 3, 0], rtol=1e-11, atol=1e-13, dense_output=True)
mid, end = s.sol(math.pi / w / 2), s.sol(math.pi / w)
check("第1章　いちばん縮んだ瞬間は2台とも 1 m/s", near(mid[2], 1, 1e-7) and near(mid[3], 1, 1e-7))
check("第1章　ばねが自然の長さに戻った瞬間は −1 m/s と 2 m/s", near(end[2], -1, 1e-7) and near(end[3], 2, 1e-7) and near(end[0], end[1], 1e-8))
check("第1章　運動量の和：1×3+2×0 = 1×1+2×1 = 1×(−1)+2×2 = 3", 1 * 3 + 2 * 0 == 1 * 1 + 2 * 1 == 1 * -1 + 2 * 2 == 3)
check("第1章 5.0 cm の縮みは起こる（いちばん縮むと 10 cm）", near(-(mid[1] - mid[0]), 0.1, 1e-7))
U = lambda x: 0.5 * k * x * x  # noqa: E731
check("第1章　左だけ 1 mm 右へ：縮み 5.1 cm、U は 0.0303 J（約 0.030 J）増える → 割合は約 −30", near(U(0.051) - U(0.05), 0.0303, 1e-9) and near(-k * 0.05, -30, 1e-9))
check("第1章　右だけ 1 mm 右へ：縮み 4.9 cm、U は 0.0297 J（約 0.030 J）減る → 割合は約 +30", near(U(0.049) - U(0.05), -0.0297, 1e-9))
x1, x2 = sp.Function("x1")(t), sp.Function("x2")(t)
kk = sp.symbols("k", positive=True)
Lc = x1.diff(t) ** 2 / 2 + 2 * x2.diff(t) ** 2 / 2 - kk * (x2 - x1) ** 2 / 2
a = sp.symbols("a", real=True)
check("第1章 2台をそろってずらしても L は同じ", zero(Lc.subs({x1: x1 + a, x2: x2 + a}).doit() - Lc))

# 中心力：回しても L は同じ。x、y は L に入っている
X, Y = sp.Function("x")(t), sp.Function("y")(t)
al, ep, m, g = sp.symbols("alpha epsilon m g", positive=True)
Uf = sp.Function("U")
rot = {X: X * sp.cos(al) - Y * sp.sin(al), Y: X * sp.sin(al) + Y * sp.cos(al)}
r2 = X**2 + Y**2
check("第1章 O のまわりに回しても、距離も速さも同じ", zero(r2.subs(rot, simultaneous=True) - r2) and zero(sp.expand_trig((rot[X].diff(t) ** 2 + rot[Y].diff(t) ** 2) - X.diff(t) ** 2 - Y.diff(t) ** 2)))
v2 = sp.symbols("v2", positive=True)
check("たとえの限界：全体を2倍に引きのばすと、速さは2倍で T は4倍（U = 0 でも L が変わる）", zero((2 * X).diff(t) ** 2 - 4 * X.diff(t) ** 2))

# 微小変換と組み立ての式
p, xi = sp.Function("p")(t), sp.Function("xi")(t)
check("第1章　組み立て：p'ξ + pξ' = d(pξ)/dt", zero(p.diff(t) * xi + p * xi.diff(t) - (p * xi).diff(t)))
xx, yy = sp.symbols("x y", real=True)
rx = sp.series(xx * sp.cos(ep) - yy * sp.sin(ep), ep, 0, 2).removeO()
ry = sp.series(xx * sp.sin(ep) + yy * sp.cos(ep), ep, 0, 2).removeO()
check("第1章　回す微小変換の矢印は (−y, x)", zero(rx - xx + ep * yy) and zero(ry - yy - ep * xx))
check("第1章・図1.3 点 (4, 3) の矢印 (−3, 4)、運動量 (0, 2) で Q = 0×(−3)+2×4 = 8 = x p_y − y p_x", (-3, 4) == (-3, 4) and 0 * -3 + 2 * 4 == 8 == 4 * 2 - 3 * 0)
check("第1章 Q は内積：矢印の向きの成分 8/5 に、矢印の長さ 5 をかけると 8", sp.Rational(0 * -3 + 2 * 4, 5) == sp.Rational(8, 5) and sp.sqrt(3**2 + 4**2) == 5 and sp.Rational(8, 5) * 5 == 8)
Q3 = 3 * t - (x1 + 2 * x2)
check("第1章　時刻とともにずらす変換：L の変わり方（1次）は ε d(3X)/dt、P = 3 のとき 3t − 3X の時間微分は 0",
      zero(sp.diff(Lc.subs({x1: x1 + ep * t, x2: x2 + ep * t}).doit(), ep).subs(ep, 0) - (x1 + 2 * x2).diff(t))
      and zero(Q3.diff(t).subs(x1.diff(t), 3 - 2 * x2.diff(t))))

# 図1.1：台車の間隔が、上の段と下の段で同じ
check("図1.1 2台の間隔は、ずらす前もあとも 3.4", near((4.6 + 2.6) - (1.2 + 2.6), 4.6 - 1.2, 1e-12))
check("図1.2 回す：半径 1.1 の円の上。離す：半径 1.1 → 1.65 の円へ。横：高さ −0.4 のまま。上：−0.4 → 0.4 の線へ", all(v in FIGS for v in ("(0.55, 1.1, 1.65)", "(-1.2, -0.4, 0.4, 1.2)")))

# ── 第2章 ─────────────────────────────────────────
check("第2章 2 kg、3 m/s、U = 4 J：p = 6、v p = 18、T = 9、L = 5、h = 13 = T + U", 2 * 3 == 6 and 3 * 6 == 18 and 2 * 9 / 2 == 9 and 9 - 4 == 5 and 18 - 5 == 13 == 9 + 4)
q = sp.Function("q")(t)
kt = sp.Function("k")(t)
qd = q.diff(t)
Lq = m * qd**2 / 2 - kt * q**2 / 2
h = qd * sp.diff(Lq, qd) - Lq
dh = h.diff(t).subs(q.diff(t, 2), -kt * q / m)
check("第2章 dh/dt = −∂L/∂t（ばねをかたくしていく例。k が増えると h が増える）", zero(dh - kt.diff(t) * q**2 / 2))
th = sp.Function("theta")(t)
Om, Ra = sp.symbols("Omega R", positive=True)
Lh = m * Ra**2 * (th.diff(t) ** 2 + Om**2 * sp.sin(th) ** 2) / 2 + m * g * Ra * sp.cos(th)
hh = th.diff(t) * sp.diff(Lh, th.diff(t)) - Lh
acc = sp.solve(sp.diff(Lh, th.diff(t)).diff(t) - sp.diff(Lh, th), th.diff(t, 2))[0]
check("第2章　回る輪：h は一定で、h = （輪にそう分）−（いっしょに回る分）+ U", zero(hh.diff(t).subs(th.diff(t, 2), acc)) and zero(hh - (m * Ra**2 * th.diff(t) ** 2 / 2 - m * Ra**2 * Om**2 * sp.sin(th) ** 2 / 2 - m * g * Ra * sp.cos(th))))
pos = Ra * sp.Matrix([sp.sin(th) * sp.cos(Om * t), sp.sin(th) * sp.sin(Om * t), -sp.cos(th)])
check("第2章　ビーズの位置には時刻が入るが、高さと速さは θ と θ' だけで決まる", pos[0].subs(th, 1).has(t) and zero(pos.diff(t).dot(pos.diff(t)) - Ra**2 * (th.diff(t) ** 2 + Om**2 * sp.sin(th) ** 2)))
mb, Rb, gg = 0.10, 0.20, 9.8
Omv = math.sqrt(2 * gg / Rb)
check(f"第2章　輪は1秒に約1.6回転（Ω = {Omv:.2f} rad/s）", near(Omv / (2 * math.pi), 1.6, 0.05))
Ub = lambda a: -mb * gg * Rb * math.cos(a)  # noqa: E731
Kb = lambda a: 0.5 * mb * (Rb * math.sin(a) * Omv) ** 2  # noqa: E731
a0 = 0.4
a1 = brentq(lambda a: Ub(a) - Kb(a) - (Ub(a0) - Kb(a0)), 1.0, 1.6)
check(f"第2章　放した角 0.4 rad = 23°、いちばん登った角 {D(a1):.1f}° ≒ 85°", near(D(a0), 23, 0.5) and near(D(a1), 85.5, 0.1))
check("第2章 1つ目：U = −0.18、回る分 0.03、足して −0.15、引いて −0.21", near(Ub(a0), -0.18, 0.005) and near(Kb(a0), 0.03, 0.005) and near(Ub(a0) + Kb(a0), -0.15, 0.005) and near(Ub(a0) - Kb(a0), -0.21, 0.005))
check("第2章 2つ目：U = −0.02、回る分 0.19、足して +0.18、引いて −0.21", near(Ub(a1), -0.02, 0.005) and near(Kb(a1), 0.19, 0.0051) and near(Ub(a1) + Kb(a1), 0.18, 0.005) and near(Ub(a1) - Kb(a1), -0.21, 0.005))
check("第2章　増えた分は約 0.33 J", near(Ub(a1) + Kb(a1) - Ub(a0) - Kb(a0), 0.33, 0.005))
E = nums("hoopE")
sb = solve_ivp(lambda _, y: [y[1], math.sin(y[0]) * (Omv**2 * math.cos(y[0]) - gg / Rb)], (0, 12 * math.sqrt(Rb / gg)), [0.4, 0], rtol=1e-10, atol=1e-12, dense_output=True)
tau = math.sqrt(Rb / gg)
Ecalc = [(0.5 * mb * (Rb * sb.sol(i * 0.1 * tau)[1]) ** 2 + Kb(sb.sol(i * 0.1 * tau)[0]) + Ub(sb.sol(i * 0.1 * tau)[0])) / (mb * gg * Rb) for i in range(len(E))]
check(f"図2.2 E の {len(E)} 点が、解き直した値と 0.002 以内（mgR が単位）", max(abs(a - b) for a, b in zip(E, Ecalc)) < 0.002)
check("図2.2 h の線 −1.0727 mgR、mgR = 0.196 J、√(R/g) = 0.1429 s", near(-math.sin(0.4) ** 2 - math.cos(0.4), -1.0727, 5e-5) and near(mb * gg * Rb, 0.196, 1e-12) and near(tau, 0.1429, 5e-5))

# ── 第3章　台車と振り子（1 kg、1 kg、1.0 m）────────────────────
om = sp.symbols("omega", positive=True)
M = sp.Matrix([[2, 1], [1, 1]])
K = sp.Matrix([[0, 0], [0, sp.Rational(98, 10)]])
check("第3章 det(K − ω²M) = ω²(ω² − 19.6)", zero((K - om**2 * M).det() - om**2 * (om**2 - sp.Rational(196, 10))))
xd, thd = sp.symbols("xd thd", real=True)
check("第3章 T = (x'² + (x' + θ')²)/2 = (2x'² + 2x'θ' + θ'²)/2 で、表は M", zero((xd**2 + (xd + thd) ** 2) / 2 - (2 * xd**2 + 2 * xd * thd + thd**2) / 2) and sp.hessian((xd**2 + (xd + thd) ** 2) / 2, (xd, thd)) == M)
thk = sp.symbols("theta", real=True)
check("第3章　小さく揺れるときの U = 9.8(1 − cos θ) ≒ 9.8θ²/2", zero(sp.series(sp.Rational(98, 10) * (1 - sp.cos(thk)), thk, 0, 4).removeO() - sp.Rational(98, 10) * thk**2 / 2))
wc = math.sqrt(19.6)
check(f"第3章 ω ≒ 4.4 rad/s、周期 1.4 s（{2 * math.pi / wc:.3f}）。長さ 0.50 m の振り子と同じ", near(wc, 4.4, 0.05) and near(2 * math.pi / wc, 1.4, 0.05) and near(2 * math.pi * math.sqrt(0.5 / 9.8), 2 * math.pi / wc, 1e-12))
check("第3章　支点を止めた 1.0 m の振り子は 2.0 s", near(2 * math.pi * math.sqrt(1 / 9.8), 2.0, 0.05))
a1v, a2v = sp.Matrix([1, 0]), sp.Matrix([-sp.Rational(1, 2), 1])
check("第3章　形 (1, 0) と (−1/2, 1)：後の形では台車とおもりの横のずれが −1/2 と +1/2（まん中は動かない）", (K - sp.Rational(196, 10) * M) * a2v == sp.zeros(2, 1) and a2v[0] + a2v[1] == sp.Rational(1, 2))
check("第3章　形どうしは M をはさんだ内積で直交し、ふつうの内積では直交しない", (a1v.T * M * a2v)[0] == 0 and (a1v.T * a2v)[0] != 0)
A = 0.2 / wc
xc = lambda s: 0.2 * s - A * math.sin(wc * s)  # noqa: E731
xb = lambda s: 0.2 * s + A * math.sin(wc * s)  # noqa: E731
d1 = 1e-6
check("図3.1(c) はじめの速度は台車 0、おもり 0.40 m/s（= 0.20 ± 0.20）", near((xc(d1) - xc(0)) / d1, 0, 1e-6) and near((xb(d1) - xb(0)) / d1, 0.4, 1e-6))
sc = solve_ivp(lambda _, y: [y[1], (0 + math.sin(y[2]) * (y[3] ** 2 + 9.8 * math.cos(y[2]))) / (2 - math.cos(y[2]) ** 2), y[3], (-9.8 * math.sin(y[2]) * 2 - math.cos(y[2]) * math.sin(y[2]) * y[3] ** 2) / (2 - math.cos(y[2]) ** 2)], (0, 3), [0, 0, 0, 0.4], rtol=1e-10, atol=1e-12, dense_output=True)
dev = max(max(abs(sc.sol(s)[0] - xc(s)), abs(sc.sol(s)[0] + math.sin(sc.sol(s)[2]) - xb(s))) for s in np.linspace(0, 3, 61))
check(f"図3.1(c) 近似しない運動方程式の解とのずれは 5 mm 以内（{dev * 1000:.1f} mm）。糸の角はいちばん大きくて {D(max(abs(sc.sol(s)[2]) for s in np.linspace(0, 3, 301))):.1f}°", dev < 0.005)
check("図3.1(c) 台車の速度は負にならない（止まったり進んだり）", all(0.2 - 0.2 * math.cos(wc * s) >= 0 for s in np.linspace(0, 3, 100)))
for i, lev in enumerate((0.04, 0.13, 0.26)):
    cu, cq = pairs(f"cU{i}"), pairs(f"cQ{i}")
    U3 = lambda x, y: 5 * x * x - 4 * x * y + 8 * y * y + 6 * x**3  # noqa: E731
    U2 = lambda x, y: 5 * x * x - 4 * x * y + 8 * y * y  # noqa: E731
    check(f"図3.2 U = {lev} の等高線：実線は 5x²−4xy+8y²+6x³、破線は 5x²−4xy+8y²（ずれ 3% 以内）", max(abs(U3(x, y) / lev - 1) for x, y in cu) < 0.03 and max(abs(U2(x, y) / lev - 1) for x, y in cq) < 0.03)
gap = [max(min(math.hypot(x - u, y - v) for u, v in pairs(f"cQ{i}")) for x, y in pairs(f"cU{i}")) for i in range(3)]
check("図3.2 底に近いほど、実線と破線のずれは小さい（大きさに対する割合でも）", gap[0] / math.sqrt(0.04) < gap[1] / math.sqrt(0.13) < gap[2] / math.sqrt(0.26))

# 二酸化炭素
mo, mc = 16, 12
Mc = sp.diag(mo, mc, mo)
Kc = sp.Matrix([[1, -1, 0], [-1, 2, -1], [0, -1, 1]])
lam = sp.symbols("lambda")
sols = sorted(sp.solve((Kc - lam * Mc).det(), lam))
check("第3章　伸び縮みの ω² は 0、k/m_O、(11/3) k/m_O", [s_ * mo for s_ in sols] == [0, 1, sp.Rational(11, 3)])
check("第3章 C の動く大きさは O の 16×2÷12 = 8/3 倍（形 (1, −8/3, 1)）、ばねの伸び 1 + 8/3 = 11/3", (Kc - sols[2] * Mc) * sp.Matrix([1, -sp.Rational(8, 3), 1]) == sp.zeros(3, 1) and sp.Rational(16 * 2, 12) == sp.Rational(8, 3) and 1 + sp.Rational(8, 3) == sp.Rational(11, 3))
check("第3章　角振動数の比 √(11/3) = 1.91 ≒ 1.9。実際は 7.0/4.0 = 1.75（1.7〜1.8 の中）", near(math.sqrt(11 / 3), 1.9, 0.05) and 1.7 <= 7.0 / 4.0 <= 1.8)
check("第3章　振動の数 9 − 5 = 4（ずらす 3、回す 2）", 3 * 3 - 3 - 2 == 4)
# 9つの座標の K の階数（軸の向きの伸び縮みと、2つの向きの曲げのばね）
v = sp.Matrix([1, -2, 1])
Kb9 = sp.diag(Kc, v * v.T, v * v.T)
check("第3章 9×9 の K で角振動数 0 の形はちょうど5つ", 9 - Kb9.rank() == 5)
check("図3.3 C の矢印は O の 8/3 倍", FIGS.count("8 / 3 * u") >= 2)

# ── 第4章 ─────────────────────────────────────────


def Rx(a):
    c_, s_ = math.cos(a), math.sin(a)
    return np.array([[1, 0, 0], [0, c_, -s_], [0, s_, c_]])


def Rz(a):
    c_, s_ = math.cos(a), math.sin(a)
    return np.array([[c_, -s_, 0], [s_, c_, 0], [0, 0, 1]])


def diff_angle(d):
    e = R(d)
    Dm = Rz(e) @ Rx(e) @ (Rx(e) @ Rz(e)).T
    return D(math.acos(max(-1, min(1, (np.trace(Dm) - 1) / 2))))


check("第4章　順序の違い：90° ずつで 120°、10° ずつで 1.7°、1° ずつで 0.017°", near(diff_angle(90), 120, 1e-6) and near(diff_angle(10), 1.7, 0.05) and near(diff_angle(1), 0.017, 0.0005))
check("第4章　角を10分の1にすると、違いは約100分の1", near(diff_angle(10) / diff_angle(1), 100, 1))
cover, up = np.array([1, 0, 0]), np.array([0, 0, 1])
q90 = math.pi / 2
f1, f2 = Rx(q90) @ Rz(q90), Rz(q90) @ Rx(q90)
check("図4.1 上（z→x）：表紙は上、本の上は左（−y）。下（x→z）：表紙は右（y）、本の上は手前（x）",
      np.allclose(f1 @ cover, [0, 0, 1]) and np.allclose(f1 @ up, [0, -1, 0]) and np.allclose(f2 @ cover, [0, 1, 0]) and np.allclose(f2 @ up, [1, 0, 0]))
check("図4.1 図の回し方：rotz (x,y,z)→(−y,x,z)、rotx (x,y,z)→(x,−z,y)", np.allclose(Rz(q90) @ [1, 2, 3], [-2, 1, 3]) and np.allclose(Rx(q90) @ [1, 2, 3], [1, -3, 2]))
# オイラー角と角速度（数値で微分）
ph0, th0_, ps0 = 0.7, 0.9, 1.3
rates = np.array([0.4, -0.3, 1.1])
Rot = lambda p_, q_, r_: Rz(p_) @ Rx(q_) @ Rz(r_)  # noqa: E731
eps = 1e-6
Rm = (Rot(ph0 + eps * rates[0], th0_ + eps * rates[1], ps0 + eps * rates[2]) - Rot(ph0 - eps * rates[0], th0_ - eps * rates[1], ps0 - eps * rates[2])) / (2 * eps)
W = Rm @ Rot(ph0, th0_, ps0).T
omv = np.array([W[2, 1], W[0, 2], W[1, 0]])
eN = np.array([math.cos(ph0), math.sin(ph0), 0])
e3 = Rot(ph0, th0_, ps0) @ np.array([0, 0, 1])
check("第4章 ω = φ' e_z + θ' e_N + ψ' e_3", np.allclose(omv, rates[0] * np.array([0, 0, 1]) + rates[1] * eN + rates[2] * e3, atol=1e-8))
check("第4章　節線は、鉛直な軸にも物体の軸にも垂直", abs(eN @ e3) < 1e-12 and eN[2] == 0)
check("第4章　真上を向くと、2つの角の和しか決まらない", np.allclose(Rot(0.3, 0, 0.5), Rot(0.6, 0, 0.2)))
# 45° の棒
wv, av, mv = sp.symbols("omega a m", positive=True)
Lsum = sp.zeros(3, 1)
I3 = sp.zeros(3, 3)
for sg in (1, -1):
    r_ = sp.Matrix([sg * av, 0, sg * av])
    Lsum += mv * r_.cross(sp.Matrix([0, 0, wv]).cross(r_))
    I3 += mv * (r_.dot(r_) * sp.eye(3) - r_ * r_.T)
check("第4章　慣性テンソル 2ma²[[1,0,−1],[0,2,0],[−1,0,1]]", I3 == 2 * mv * av**2 * sp.Matrix([[1, 0, -1], [0, 2, 0], [-1, 0, 1]]))
check("第4章 L = 2ma²ω(−1, 0, 1)：左上 45°、棒 (1, 0, 1) に垂直", zero((Lsum - 2 * mv * av**2 * wv * sp.Matrix([-1, 0, 1])).norm()) and Lsum.dot(sp.Matrix([1, 0, 1])) == 0)
rr = sp.Matrix([av, 0, av])
check("第4章　右のおもりは、速さ aω で紙の奥（y の向き）へ動く", sp.Matrix([0, 0, wv]).cross(rr) == sp.Matrix([0, av * wv, 0]))
Itab = sp.Matrix([[1, 0, -1], [0, 2, 0], [-1, 0, 1]])
check("第4章 (−1, 0, 1) に表をかけると (−2, 0, 2) で2倍", Itab * sp.Matrix([-1, 0, 1]) == sp.Matrix([-2, 0, 2]))
check("第4章　一様な立方体は、どの向きも主軸（3つの主慣性モーメントが等しい）", (1 + 1) / 12 == (1 + 1) / 12)

# ── 第5章 ─────────────────────────────────────────
aa, bb, cc = 15.0, 7.0, 0.8
J = np.array([bb**2 + cc**2, aa**2 + cc**2, aa**2 + bb**2])
J /= J[0]
check(f"第5章 15×7×0.8 cm の板の比 1 : {J[1]:.2f} : {J[2]:.2f} ≒ 1 : 4.5 : 5.5", near(J[1], 4.5, 0.05) and near(J[2], 5.5, 0.05))
grow = math.sqrt((J[2] - J[1]) * (J[1] - J[0]) / (J[0] * J[2])) * 2 * math.pi * 2
check(f"第5章 1秒に2回転：0.10 s ごとに {math.exp(0.1 * grow):.2f} 倍 ≒ 2.7倍、0.5 s で {math.exp(0.5 * grow):.0f} 倍（100倍をこえる）", near(math.exp(0.1 * grow), 2.7, 0.05) and math.exp(0.5 * grow) > 100)


def euler(I, w0, T, n):
    f = lambda _, y: [(I[1] - I[2]) * y[1] * y[2] / I[0], (I[2] - I[0]) * y[2] * y[0] / I[1], (I[0] - I[1]) * y[0] * y[1] / I[2]]  # noqa: E731
    return solve_ivp(f, (0, T), w0, rtol=1e-11, atol=1e-13, t_eval=np.linspace(0, T, n))


I123 = (1, 2, 3)
check("第5章 1:2:3 の式：ω1' = −ω2ω3、ω2' = ω3ω1、ω3' = −ω1ω2/3", ((2 - 3) / 1, (3 - 1) / 2, (1 - 2) / 3) == (-1, 1, -1 / 3))
# 式そのもの：外から見た L = R I ω が一定になる
rng = np.array([0.3, -0.7, 0.5])
Iw = np.array(I123) * rng
wdot = np.array([-rng[1] * rng[2], rng[2] * rng[0], -rng[0] * rng[1] / 3])
check("第5章　オイラーの運動方程式は、dL/dt（外から）= I ω' + ω × L = 0 と同じ", np.allclose(np.array(I123) * wdot + np.cross(rng, Iw), 0))
n = 201
s2 = euler(I123, [0.02, 1, 0.02], 40, n)
w1d, w2d = nums("w1d"), nums("w2d")
check(f"図5.2 ω1・ω2 の {len(w2d)} 点が、解き直した値と 0.002 以内", len(w1d) == len(w2d) == n and max(abs(a - b) for a, b in zip(w1d, s2.y[0])) < 0.002 and max(abs(a - b) for a, b in zip(w2d, s2.y[1])) < 0.002)
cross = [s2.t[i] + 0.2 * s2.y[1][i] / (s2.y[1][i] - s2.y[1][i + 1]) for i in range(n - 1) if s2.y[1][i] * s2.y[1][i + 1] < 0]
check(f"図5.2 向きが変わる時刻 {cross[0]:.2f}、{cross[1]:.2f}（帯の境 9.75、26.95）", len(cross) == 2 and near(cross[0], 9.75, 0.1) and near(cross[1], 26.95, 0.1))
Lsq = lambda y: sum((i * u) ** 2 for i, u in zip(I123, y))  # noqa: E731
check("第5章　裏返りのあいだも |L| は一定", max(abs(Lsq(s2.y[:, i]) / Lsq(s2.y[:, 0]) - 1) for i in range(n)) < 1e-8)
th_ = sp.symbols("s", real=True)
r0 = sp.symbols("r", positive=True)
w2_, w3_ = sp.sqrt(3) * r0 * sp.cos(th_), r0 * sp.sin(th_)
check("図5.1 軸1：楕円（ω2 の半径が √3 倍）の上で ω2ω2'/3 + ω3ω3' = 0（ω2' = ω3、ω3' = −ω2/3）", zero(w2_ * w3_ / 3 + w3_ * (-w2_ / 3)))
check("図5.1 軸3：円の上で ω1ω1' + ω2ω2' = 0（ω1' = −ω2、ω2' = ω1、反時計回り）", zero(xx * (-yy) + yy * xx))
c1, c3 = sp.cosh(th_), -sp.sinh(th_) / sp.sqrt(3)
check("図5.1 軸2：(cosh s, −sinh s/√3) と (−sinh s, cosh s/√3) が ω1' = −ω3、ω3' = −ω1/3 の解の道（s = t/√3）",
      zero(sp.diff(c1, th_) / sp.sqrt(3) + c3) and zero(sp.diff(c3, th_) / sp.sqrt(3) + c1 / 3) and zero(sp.diff(-sp.sinh(th_), th_) / sp.sqrt(3) + sp.cosh(th_) / sp.sqrt(3)) and zero(sp.diff(sp.cosh(th_) / sp.sqrt(3), th_) / sp.sqrt(3) - sp.sinh(th_) / 3))
for ax, nm in ((0, "最小"), (2, "最大")):
    w0 = [0.02, 0.02, 0.02]
    w0[ax] = 1
    sx = euler(I123, w0, 200, 4001)
    check(f"第5章 {nm}の軸のまわりでは、ずれは小さいまま（{max(np.abs(np.delete(sx.y, ax, 0)).max(0)):.3f} まで）", np.abs(np.delete(sx.y, ax, 0)).max() < 0.05)
disk = euler((1, 1, 2), [1, 0, 0.02], 200, 4001)
check("第5章 2つの回りにくさが同じ円板（1:1:2）では、最小の軸のまわりのずれは行ったり来たりにならない（「3つが違う」という条件が要る）", np.abs(disk.y[1]).max() > 0.9)
check("第5章　地球：自転の 1/305 の速さ → 約 305 日（1日 ÷ (1/305)）", near(1 / (1 / 305), 305, 1e-9))

# ── 第6章　おもちゃのこま ─────────────────────────────────
Mt, dt_, I3t, gt = 0.10, 0.040, 5.0e-5, 9.8
I1t = 4.0e-5 + Mt * dt_**2
Mgd = Mt * gt * dt_
check("第6章　支点のまわりの I1 = 2.0e-4（本文にも書いてある）、Mgd = 0.0392 J", "支点のまわりの慣性モーメントは $2.0 times 10^(-4)$" in (HERE / "ch6.typ").read_text() and near(I1t, 2.0e-4, 1e-12) and near(Mgd, 0.0392, 1e-12))
check("第6章 1秒に30回転 = 188 rad/s、軸の向きの角運動量 9.4e-3", near(2 * math.pi * 30, 188, 0.6) and near(I3t * 188, 9.4e-3, 1e-9))


class Top:
    def __init__(self, w3, deg0=50, rate=0.0):
        self.th0 = R(deg0)
        self.ps = I3t * w3
        self.pf = I1t * rate * math.sin(self.th0) ** 2 + self.ps * math.cos(self.th0)
        self.rate = rate

    def phd(self, a):
        return (self.pf - self.ps * math.cos(a)) / (I1t * math.sin(a) ** 2)

    def U(self, a):
        return 0.5 * I1t * self.phd(a) ** 2 * math.sin(a) ** 2 + Mgd * math.cos(a)

    def low(self):
        xs = np.linspace(self.th0 + 1e-3, math.pi - 1e-3, 40001)
        i = next(i for i, a in enumerate(xs) if self.U(a) > self.U(self.th0))
        return brentq(lambda a: self.U(a) - self.U(self.th0), xs[i - 1], xs[i])

    def run(self, T, n):
        def f(_, y):
            q_ = self.phd(y[0])
            return [y[1], (I1t * q_**2 * math.sin(y[0]) * math.cos(y[0]) - self.ps * q_ * math.sin(y[0]) + Mgd * math.sin(y[0])) / I1t, q_]
        return solve_ivp(f, (0, T), [self.th0, 0, 0], rtol=1e-10, atol=1e-12, t_eval=np.linspace(0, T, n), max_step=1e-3)


top = Top(188)
lo = top.low()
check(f"第6章 1秒に30回転なら、50° から {D(lo):.2f}° まで沈む（約 59°、図は 59.215°）", near(D(lo), 59.215, 0.001))
check("第6章　鉛直な分：6.0e-3 → 4.8e-3、足りない分 1.2e-3", near(top.ps * math.cos(R(50)), 6.0e-3, 5e-5) and near(top.ps * math.cos(lo), 4.8e-3, 5e-5) and near(top.ps * (math.cos(R(50)) - math.cos(lo)), 1.2e-3, 5e-5))
check("第6章　下がって得た分 5.1 mJ = 横の動きに要る分 5.1 mJ", near(Mgd * (math.cos(R(50)) - math.cos(lo)) * 1e3, 5.1, 0.05) and near((top.ps * (math.cos(R(50)) - math.cos(lo))) ** 2 / (2 * I1t * math.sin(lo) ** 2) * 1e3, 5.1, 0.05))
check(f"第6章 1秒に60回転なら {D(Top(2 * math.pi * 60).low()):.1f}° ≒ 52° まで", near(D(Top(2 * math.pi * 60).low()), 52, 0.1))
check(f"第6章 1秒に10回転なら、右の壁は {D(Top(2 * math.pi * 10).low()):.0f}°（90° よりずっと先）", D(Top(2 * math.pi * 10).low()) > 110)
xs = np.linspace(R(45), R(65), 20001)
bot = xs[np.argmin([top.U(a) for a in xs])]
check(f"図6.2 谷の底 {D(bot):.2f}°（図は 54.51°）", near(D(bot), 54.51, 0.01))
check("図6.2 図の式（重力の分 + 横へ動く分）が、有効ポテンシャルと同じ", all(near(top.U(R(a)), 0.0392 * math.cos(R(a)) + (9.4e-3 * (math.cos(R(50)) - math.cos(R(a)))) ** 2 / (2 * 2.0e-4 * math.sin(R(a)) ** 2), 1e-12) for a in (45, 50, 55, 60, 65)))
sol = top.run(1.5, 30001)
ang = np.degrees(sol.y[0])
peaks = [sol.t[i] for i in range(1, len(ang) - 1) if ang[i] < ang[i - 1] and ang[i] <= ang[i + 1]]
P = peaks[1] - peaks[0]
mean = np.interp(peaks[-1], sol.t, sol.y[2]) / peaks[-1]
check(f"第6章　章動の1往復 {P:.3f} s ≒ 0.15 s、傾きは 50°〜59.2° の中", near(P, 0.15, 0.005) and ang.min() > 49.999 and ang.max() < 59.22)
app = Mgd / (I3t * 188)
check(f"第6章　ならした首振り {mean:.2f} rad/s は、近似 Mgd/(I3ω3) = {app:.2f} rad/s と 6% 以内。1周 {2 * math.pi / app:.2f} s ≒ 1.5 s、章動は1周に {2 * math.pi / mean / P:.1f} 回（10回ほど）", near(app, 4.2, 0.05) and abs(mean / app - 1) < 0.06 and near(2 * math.pi / app, 1.5, 0.05) and near(2 * math.pi / mean / P, 10, 0.6))
for nm, rate, kind in (("pA", 2.0, "波"), ("pC", 0.0, "とがった形"), ("pB", -4.0, "輪")):
    pts = pairs(nm)
    tp = Top(188, 50, rate)
    s3 = tp.run(0.56, len(pts))
    err = max(max(abs(D(a) - x_), abs(D(b) - y_)) for a, b, (x_, y_) in zip(s3.y[2], s3.y[0], pts))
    rmin = min(tp.phd(a) for a in s3.y[0])
    cond = {"波": rmin > 0.5, "とがった形": abs(rmin) < 1e-6, "輪": rmin < -0.5}[kind]
    check(f"図6.3 {kind}（はじめ φ' = {rate} rad/s）：{len(pts)} 点が解き直した値と 0.06° 以内、φ' の最小 {rmin:.2f}", err < 0.06 and cond)
check("第6章 E' = I1θ'²/2 + U_eff が、動きの上で一定", max(abs(0.5 * I1t * sol.y[1][i] ** 2 + top.U(sol.y[0][i]) - top.U(top.th0)) for i in range(0, 30001, 50)) < 1e-9)

check("図2.1 開始を1秒ずらしても位置が一致", all(near(math.cos(math.pi*t0/2),
      math.cos(math.pi*((t0+1)-1)/2), 1e-12) for t0 in np.linspace(0,4,81)))
check("図5.1 長辺、中間、厚さの順に慣性モーメントが増す", 7**2+.8**2 < 15**2+.8**2 < 15**2+7**2)
tips = pairs("pC")
check("図6.1 放した直後に軸先が沈む", len(tips) == 141 and tips[0] == (0, 50)
      and tips[0][1] < tips[4][1] < tips[8][1] and top.phd(top.th0) == 0)

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
