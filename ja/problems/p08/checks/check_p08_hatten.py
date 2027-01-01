#!/usr/bin/env python3
"""問題集 第8巻「線形代数Ⅰ」発展1〜5・総合1〜2 の検算（丙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・ヒントの中の数値を、解説の式をなぞらずに確かめる。
行列と積分は SymPy で、運動・衝突・範囲は数値（小さな時間の刻み、1回ずつの追跡、乱数の抜き取り）で確かめる。
≈ の値は、丸める前の値を四捨五入して比べる。
使い方: python3 -B ja/problems/p08/checks/check_p08_hatten.py   （各行が OK なら合格）"""
import itertools
import math
import random

import sympy as sp

random.seed(20261226)
ok_all = True
M, R = sp.Matrix, sp.Rational
s2, s3, s6 = sp.sqrt(2), sp.sqrt(3), sp.sqrt(6)
I3 = sp.eye(3)
ii = sp.I


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(e):
    if isinstance(e, sp.MatrixBase):
        return all(zero(q) for q in e)
    return sp.simplify(sp.expand(e)) == 0


def rnd(a, b, nd):
    """丸める前の値 a を小数第 nd 位まで四捨五入すると b になるか。"""
    return round(float(a), nd) == round(float(b), nd)


def close(a, b, tol=1e-9):
    return abs(complex(a) - complex(b)) <= tol


def simpson(f, a, b, n=2000):
    h = (b - a) / n
    s = f(a) + f(b)
    for k in range(1, n):
        s += (4 if k % 2 else 2) * f(a + k * h)
    return s * h / 3


def rk4(f, y, t1, n):
    h = t1 / n
    y = list(y)
    for _ in range(n):
        k1 = f(y)
        k2 = f([a + h / 2 * b for a, b in zip(y, k1)])
        k3 = f([a + h / 2 * b for a, b in zip(y, k2)])
        k4 = f([a + h * b for a, b in zip(y, k3)])
        y = [a + h / 6 * (p + 2 * q + 2 * r + s) for a, p, q, r, s in zip(y, k1, k2, k3, k4)]
    return y


# ══ 発展1　4本脚の机は、いつ1本浮くか ══════════════════════════════
W, X, Y, s = sp.symbols("W xi eta s", real=True)  # xi = x/L、eta = y/L
legs = [(1, 1), (-1, 1), (-1, -1), (1, -1)]
A1 = M([[1, 1, 1, 1], [1, -1, -1, 1], [1, 1, -1, -1]])
b1 = M([W, W * X, W * Y])
L_, Fi = sp.symbols("L F_i")
tq = [M([p * L_, q * L_, 0]).cross(M([0, 0, Fi])) for p, q in legs]
check("発展1 (1) (x_i, y_i, 0) × (0, 0, F_i) = (y_i F_i, −x_i F_i, 0)、係数行列の行は x_i/L と y_i/L",
      all(zero(t - M([q * L_ * Fi, -p * L_ * Fi, 0])) for t, (p, q) in zip(tq, legs))
      and list(A1.row(1)) == [p for p, _ in legs] and list(A1.row(2)) == [q for _, q in legs])
check("発展1 (1) 階数3、つり合いを変えない向きは (1, −1, 1, −1) の数倍だけ", A1.rank() == 3 and len(A1.nullspace()) == 1 and zero(A1 * M([1, -1, 1, -1])))
gen = M([W / 2 * (1 + X), W / 2 * (Y - X), W / 2 * (1 - Y), 0]) + s * M([-1, 1, -1, 1])
check("発展1 (1) 解 F = (W/2)(1 + x/L, (y − x)/L, 1 − y/L, 0) + s(−1, 1, −1, 1)", zero(A1 * gen - b1))
mid1 = M([[1, 1, 1, 1, W], [0, 1, 1, 0, W / 2 * (1 - X)], [0, 0, 1, 1, W / 2 * (1 - Y)]])
aug = A1.row_join(b1)
check("発展1 (1) 掃き出しの途中の表", zero(M([aug.row(0), (aug.row(1) - aug.row(0)) / -2, (aug.row(2) - aug.row(0)) / -2]) - mid1))
bad = 0
for _ in range(20000):
    x, y = random.uniform(-1.6, 1.6), random.uniform(-1.6, 1.6)
    lo, hi = max(0, (x - y) / 2), min((1 + x) / 2, (1 - y) / 2)
    exists = lo <= hi
    if exists:
        t = (lo + hi) / 2
        f = [(1 + x) / 2 - t, (y - x) / 2 + t, (1 - y) / 2 - t, t]
        bad += min(f) < -1e-12 or abs(sum(f) - 1) > 1e-12 or abs(f[0] - f[1] - f[2] + f[3] - x) > 1e-12 or abs(f[0] + f[1] - f[2] - f[3] - y) > 1e-12
    bad += exists != (abs(x) <= 1 and abs(y) <= 1)
check("発展1 (1) 0以上の解があるのは |x| ≤ L かつ |y| ≤ L（乱数2万点）", bad == 0)
al, be, ga = sp.symbols("alpha beta gamma", real=True)
d = [al + be * p + ga * q for p, q in legs]
check("発展1 (2) 平らな板の4つの角の下がりは d1 − d2 + d3 − d4 = 0、d1 + d3 = 2α", zero(d[0] - d[1] + d[2] - d[3]) and zero(d[0] + d[2] - 2 * al))
rows = [M([1, 1, 1, 1]), M([1, -1, -1, 1]), M([1, 1, -1, -1]), M([1, -1, 1, -1])]
check("発展1 (2) a1〜a4 はたがいに直交し、大きさの2乗は4", all(rows[p].dot(rows[q]) == (4 if p == q else 0) for p in range(4) for q in range(4)))
F4 = M([sp.expand(e) for e in A1.col_join(M([[1, -1, 1, -1]])).LUsolve(b1.col_join(M([0])))])
check("発展1 (2) 4つの式を連立方程式として解くと F_i = (W/4)(1 ± x/L ± y/L)", zero(F4 - M([W / 4 * (1 + X * p + Y * q) for p, q in legs])))
bad = 0
for _ in range(20000):
    x, y = random.uniform(-1, 1), random.uniform(-1, 1)
    bad += (min(1 + x * p + y * q for p, q in legs) >= 0) != (abs(x) + abs(y) <= 1)
check("発展1 (3) 4本とも床につくのは |x| + |y| ≤ L", bad == 0)
hit = sum(abs(random.uniform(-1, 1)) + abs(random.uniform(-1, 1)) <= 1 for _ in range(200000)) / 200000
check("発展1 (3) 面積は (1) の範囲の半分（2L² と 4L²。乱数の割合でも約 0.5）", abs(hit - 0.5) < 0.006)
pt = {X: R(3, 4), Y: R(1, 2)}
f4 = F4.subs(pt) / W
check("発展1 (3) (3L/4, L/2) の4本の式：9/16、3/16、−1/16、5/16。F3 を0に直すだけだと和が 17/16", list(f4) == [R(9, 16), R(3, 16), -R(1, 16), R(5, 16)] and f4[0] + f4[1] + f4[3] == R(17, 16))


def solve_table(x, y, k=1.0):
    """床の上の机を、板の (α, β, γ) について直接解く：脚の力は max(0, k·下がり)。どの脚が浮くかを、16通りすべて試す。"""
    sols = []
    for up in itertools.product([0, 1], repeat=4):
        K = sp.zeros(3, 3)
        for u, (p, q) in zip(up, legs):
            if not u:
                v = M([1, p, q])
                K += v * v.T
        if K.det() == 0:
            continue
        c = K.LUsolve(M([1, x, y]))
        dn = [c[0] + c[1] * p + c[2] * q for p, q in legs]
        if all((dd >= 0 and not u) or (dd <= 0 and u) for dd, u in zip(dn, up)):
            sols.append((up, [0 if u else dd for dd, u in zip(dn, up)], dn))
    return sols


sol = solve_table(R(3, 4), R(1, 2))
check("発展1 (3) 浮き方を16通りすべて試すと、答えは脚3だけが浮く1通り：F = (5/8, 1/8, 0, 1/4)W、脚3の角の下がり −W/(4k)",
      len(sol) == 1 and sol[0][0] == (0, 0, 1, 0) and sol[0][1] == [R(5, 8), R(1, 8), 0, R(1, 4)] and sol[0][2][2] == -R(1, 4))
c1, c4, c2 = (sp.solve(gen.subs(pt)[k], s)[0] for k in (0, 3, 1))
g0 = lambda c: list((gen.subs(pt).subs(s, c) / W).applyfunc(sp.simplify))
check("発展1 (3) 脚1が浮くとすると F3 = −5W/8、脚4なら F2 = −W/8、脚2なら (3/4, 0, 1/8, 1/8)W で脚2の角の下がり +3W/(4k)",
      g0(c1)[2] == -R(5, 8) and g0(c4)[1] == -R(1, 8) and g0(c2) == [R(3, 4), 0, R(1, 8), R(1, 8)] and g0(c2)[0] + g0(c2)[2] - g0(c2)[3] == R(3, 4))
check("発展1 (3) となり合う2本の和は s によらず 3/4、1/8、1/4、7/8（W 倍）", [sp.simplify((gen[p] + gen[q]).subs(pt) / W) for p, q in ((0, 1), (1, 2), (2, 3), (3, 0))] == [R(3, 4), R(1, 8), R(1, 4), R(7, 8)])
check("発展1 確かめ：x + y = L の上で4本の式も3本の式も F1 = W/2、(L, L) で F1 = W", zero(F4[0].subs(Y, 1 - X) - W / 2) and all(zero((W - W / 2 * (1 - X) - W / 2 * (1 - Y)).subs(q) - f) for q, f in (({Y: 1 - X}, W / 2), ({X: 1, Y: 1}, W))))
check("発展1 確かめ：(5+1+2)/8 = 1、(5−1+2)/8 = 3/4、(5+1−2)/8 = 1/2", (R(8, 8), R(6, 8), R(4, 8)) == (1, R(3, 4), R(1, 2)) and list(A1 * M([R(5, 8), R(1, 8), 0, R(1, 4)])) == [1, R(3, 4), R(1, 2)])
kd = sp.symbols("kd", positive=True)
Fs = A1.col_join(M([[1, -1, 1, -1]])).LUsolve(M([W, 0, 0, -kd]))
check("発展1 もう一歩：脚3が d 短く、重心がまん中なら F1 = F3 = (W − kd)/4、W < kd で負（2本は同時につかない）", zero(Fs - M([(W - kd) / 4, (W + kd) / 4, (W - kd) / 4, (W + kd) / 4])))
check("発展1 もう一歩：3本脚の係数行列は階数3", A1[:, :3].rank() == 3)

# ══ 発展2　2回続けて回すと、どの軸のまわりに何度か ══════════════════
th, a_, b_ = sp.symbols("theta alpha beta", real=True)
n1, n2, n3, x, y, z = sp.symbols("n1 n2 n3 x y z", real=True)
Nm = lambda n: M([[0, -n[2], n[1]], [n[2], 0, -n[0]], [-n[1], n[0], 0]])
Rot = lambda n, t: I3 + sp.sin(t) * Nm(n) + (1 - sp.cos(t)) * Nm(n) ** 2
nn, rr = M([n1, n2, n3]), M([x, y, z])
check("発展2 (1) N r = n × r、N^T = −N、(N²)^T = N²、N² r = n(n·r) − r（|n| = 1 のとき）",
      zero(Nm(nn) * rr - nn.cross(rr)) and zero(Nm(nn).T + Nm(nn)) and zero((Nm(nn) ** 2).T - Nm(nn) ** 2) and zero(Nm(nn) ** 2 * rr - (nn * nn.dot(rr) - rr * nn.dot(nn))))


def rot_num(n, t, v):
    """回転を、角速度 n の微分方程式 v' = n × v を細かく追って求める（公式を使わない）。"""
    f = lambda q: [n[1] * q[2] - n[2] * q[1], n[2] * q[0] - n[0] * q[2], n[0] * q[1] - n[1] * q[0]]
    return rk4(f, v, t, 400)


ok = True
for _ in range(6):
    q = [random.gauss(0, 1) for _ in range(3)]
    l = math.sqrt(sum(c * c for c in q))
    q = [c / l for c in q]
    t = random.uniform(0.1, 3.0)
    Rn = Rot([sp.Float(c, 30) for c in q], sp.Float(t, 30))
    for e in range(3):
        v = rot_num(q, t, [1.0 if k == e else 0.0 for k in range(3)])
        ok &= all(abs(float(Rn[k, e]) - v[k]) < 1e-8 for k in range(3))
    ok &= abs(float(Rn.trace()) - (1 + 2 * math.cos(t))) < 1e-12
    ax = [float(Rn[2, 1] - Rn[1, 2]), float(Rn[0, 2] - Rn[2, 0]), float(Rn[1, 0] - Rn[0, 1])]
    ok &= all(abs(ax[k] / (2 * math.sin(t)) - q[k]) < 1e-12 for k in range(3))
check("発展2 (1) R = I + sinθ N + (1 − cosθ)N² は、v' = n × v を追った回転と一致し、対角の和 1 + 2cosθ、軸の読み方も正しい（乱数6組）", ok)
Rx = lambda t: M([[1, 0, 0], [0, sp.cos(t), -sp.sin(t)], [0, sp.sin(t), sp.cos(t)]])
Ry = lambda t: M([[sp.cos(t), 0, sp.sin(t)], [0, 1, 0], [-sp.sin(t), 0, sp.cos(t)]])
check("発展2 x 軸・y 軸のまわりの行列は公式と一致", zero(Rx(th) - Rot([1, 0, 0], th)) and zero(Ry(th) - Rot([0, 1, 0], th)))
q90 = sp.pi / 2
YX, XY = Ry(q90) * Rx(q90), Rx(q90) * Ry(q90)
check("発展2 確かめ：(2) の2つの行列は直交行列", YX.T * YX == I3 and XY.T * XY == I3)
check("発展2 (2) R_y R_x = (0 1 0; 0 0 −1; −1 0 0) = (1, 1, −1)/√3 のまわりの120°", YX == M([[0, 1, 0], [0, 0, -1], [-1, 0, 0]]) and zero(YX - Rot(M([1, 1, -1]) / s3, 2 * sp.pi / 3)))
check("発展2 (2) R_x R_y = (0 0 1; 1 0 0; 0 1 0) = (1, 1, 1)/√3 のまわりの120°、(x, y, z) → (z, x, y)、3回で I", XY == M([[0, 0, 1], [1, 0, 0], [0, 1, 0]]) and zero(XY - Rot(M([1, 1, 1]) / s3, 2 * sp.pi / 3)) and XY * rr == M([z, x, y]) and XY**3 == I3)
n111 = M([1, 1, 1]) / s3
pr = [M(I3[:, k]) - n111 * n111.dot(I3[:, k]) for k in range(3)]
check("発展2 (2) (1,1,1) の先から見ると e_x → e_y は反時計回りに120°", zero(pr[0].dot(pr[1]) / pr[0].dot(pr[0]) + R(1, 2)) and n111.dot(pr[0].cross(pr[1])) > 0)
Rg = Ry(b_) * Rx(a_)
check("発展2 (3) 積の行列と、対角の和 cosα + cosβ + cosα cosβ、(1 + cosα)(1 + cosβ) = 2(1 + cosθ)",
      zero(Rg - M([[sp.cos(b_), sp.sin(b_) * sp.sin(a_), sp.sin(b_) * sp.cos(a_)], [0, sp.cos(a_), -sp.sin(a_)], [-sp.sin(b_), sp.cos(b_) * sp.sin(a_), sp.cos(b_) * sp.cos(a_)]]))
      and zero(Rg.trace() + 1 - (1 + sp.cos(a_)) * (1 + sp.cos(b_))))
ok = True
for _ in range(200):
    u, v = random.uniform(0.01, 3.1), random.uniform(0.01, 3.1)
    t = math.acos((math.cos(u) + math.cos(v) + math.cos(u) * math.cos(v) - 1) / 2)
    ok &= abs(math.cos(t / 2) - math.cos(u / 2) * math.cos(v / 2)) < 1e-9 and 0 < t < math.pi
    nx = [math.sin(u) * (1 + math.cos(v)), math.sin(v) * (1 + math.cos(u)), -math.sin(u) * math.sin(v)]
    l = 2 * math.sin(t)
    tt = [math.tan(u / 2), math.tan(v / 2), -math.tan(u / 2) * math.tan(v / 2)]
    ok &= all(abs(c / l * math.tan(t / 2) - w) < 1e-6 * max(1, abs(w)) for c, w in zip(nx, tt)) and abs(math.hypot(*nx) / l - 1) < 1e-6
check("発展2 (3) cos(θ/2) = cos(α/2)cos(β/2) と、もう一歩の n tan(θ/2) の式（乱数200組）", ok)
D = Rg - Rg.T
check("発展2 (3) R − R^T の成分 (sinα(1+cosβ), sinβ(1+cosα), −sinα sinβ)", zero(M([D[2, 1], D[0, 2], D[1, 0]]) - M([sp.sin(a_) * (1 + sp.cos(b_)), sp.sin(b_) * (1 + sp.cos(a_)), -sp.sin(a_) * sp.sin(b_)])))
Dr = Rx(a_) * Ry(b_) - (Rx(a_) * Ry(b_)).T
check("発展2 (3) 順番を逆にすると、3つ目の成分の符号だけが変わる", zero(M([Dr[2, 1], Dr[0, 2], Dr[1, 0]]) - M([D[2, 1], D[0, 2], -D[1, 0]])))
e_ = sp.symbols("epsilon", positive=True)
ser = [sp.series(c.subs({a_: a_ * e_, b_: b_ * e_}), e_, 0, 3).removeO() for c in (D[2, 1], D[0, 2], D[1, 0])]
check("発展2 (3) 小さい角では (2α, 2β, −αβ) に近づく", zero(ser[0] - 2 * a_ * e_) and zero(ser[1] - 2 * b_ * e_) and zero(ser[2] + a_ * b_ * e_**2))
thf = lambda u, v: 2 * math.degrees(math.acos(math.cos(math.radians(u) / 2) * math.cos(math.radians(v) / 2)))
check("発展2 (3) 90°と90°：矢印の長さ 127°、正しくは120°。10°と10°：14.133° と 14.142°、差は約 0.01°", rnd(90 * math.sqrt(2), 127, 0) and close(thf(90, 90), 120, 1e-9) and rnd(thf(10, 10), 14.133, 3) and rnd(10 * math.sqrt(2), 14.142, 3) and rnd(10 * math.sqrt(2) - thf(10, 10), 0.01, 2))
check("発展2 (3) 軸が同じなら、どんな角でも R(n, α)R(n, β) = R(n, α + β)", zero(Rot(M([2, 3, 6]) / 7, a_) * Rot(M([2, 3, 6]) / 7, b_) - Rot(M([2, 3, 6]) / 7, a_ + b_)))
check("発展2 確かめ：n = e_z で平面の回転行列、β → 0 で θ → α と x 軸、(1, 1, −1) は動かない", Rot([0, 0, 1], th)[:2, :2] == M([[sp.cos(th), -sp.sin(th)], [sp.sin(th), sp.cos(th)]]) and close(thf(50, 1e-9), 50, 1e-6) and YX * M([1, 1, -1]) == M([1, 1, -1]))
check("発展2 誤り：R_x R_y の1列目は e_y（正しくは −e_z）、(1, 1, 0) は (1, 0, −1) に移る", XY[:, 0] == M([0, 1, 0]) and YX[:, 0] == M([0, 0, -1]) and YX * M([1, 1, 0]) == M([1, 0, -1]))
check("発展2 誤り：θ = 180° では R − R^T = 0、対角の和は −1（回転なしなら3）", zero(Rot(M([2, 3, 6]) / 7, sp.pi) - Rot(M([2, 3, 6]) / 7, sp.pi).T) and zero(Rot(M([2, 3, 6]) / 7, sp.pi).trace() + 1))

# ══ 発展3　壁と2つの物体 ════════════════════════════════════════
Mb, ms, V, v = sp.symbols("M m V v", positive=True)
Vn, vn = sp.symbols("V_n v_n", real=True)
el = sp.solve([Mb * V + ms * v - Mb * Vn - ms * vn, (V - v) + (Vn - vn)], [Vn, vn], dict=True)[0]
Dg = sp.diag(sp.sqrt(Mb), sp.sqrt(ms))
Cm = M([[sp.diff(el[Vn], V), sp.diff(el[Vn], v)], [sp.diff(el[vn], V), sp.diff(el[vn], v)]])
co, si = sp.sqrt(Mb) / sp.sqrt(Mb + ms), sp.sqrt(ms) / sp.sqrt(Mb + ms)
check("発展3 (1) 運動量と運動エネルギーが保存する衝突は、(X, Y) では tanθ = √(m/M) の直線についての折り返し", zero(sp.simplify(Dg * Cm * Dg.inv() - M([[co**2 - si**2, 2 * si * co], [2 * si * co, si**2 - co**2]]))) and zero(Mb * V**2 + ms * v**2 - Mb * el[Vn] ** 2 - ms * el[vn] ** 2))
check("発展3 (1) 運動量の和 = √(M+m) c1、c2 は速度の差 v − V に比例", zero(sp.sqrt(Mb + ms) * (sp.sqrt(Mb) * V * co + sp.sqrt(ms) * v * si) - (Mb * V + ms * v)) and zero(sp.simplify((-sp.sqrt(Mb) * V * si + sp.sqrt(ms) * v * co) / (v - V) - sp.sqrt(Mb * ms) / sp.sqrt(Mb + ms))))


def simulate(ratio, x_a, x_b):
    """位置と時刻を追って、衝突を1回ずつ起こす（A の質量1、B の質量 ratio、壁は x = 0）。"""
    xa, xb, va, vb, cnt, seq = x_a, x_b, 0.0, -1.0, 0, []
    while True:
        tw = -xa / va if va < -1e-12 else math.inf
        tb = (xb - xa) / (va - vb) if va - vb > 1e-12 else math.inf
        if min(tw, tb) == math.inf:
            return cnt, va, vb, seq
        t = min(tw, tb)
        xa, xb = xa + va * t, xb + vb * t
        if tw < tb:
            va, xa = -va, 0.0
        else:
            va, vb = ((1 - ratio) * va + 2 * ratio * vb) / (1 + ratio), ((ratio - 1) * vb + 2 * va) / (1 + ratio)
            xa = xb
        cnt += 1
        seq.append((vb, va))


def count_rule(ratio):
    t = math.atan(1 / math.sqrt(ratio))
    n = 1
    while (n + 1) * t < math.pi - 1e-9:
        n += 1
    return n


check("発展3 (2) 回数は (N + 1)θ ≥ 180° のいちばん小さい N（位置と時刻を追う計算と、質量比と位置を変えて一致）",
      all(simulate(q, xa, xb)[0] == count_rule(q) for q in (1.0, 1.7, 2.0, 3.0, 5.3, 10.0, 36.0, 77.0) for xa, xb in ((1.0, 2.0), (0.3, 5.0))))
n3_, va3, vb3, seq3 = simulate(3.0, 1.0, 2.0)
want = [(-0.5, -1.5), (-0.5, 1.5), (0.5, -1.5), (0.5, 1.5), (1.0, 0.0)]
check("発展3 (3) M = 3m：5回、最後は V = V0、v = 0、途中の速度", n3_ == 5 and close(va3, 0) and close(vb3, 1) and all(close(p[0], q[0]) and close(p[1], q[1]) for p, q in zip(seq3, want)))
angs = [math.degrees(math.atan2(va, math.sqrt(3) * vb)) for vb, va in [(-1, 0)] + want]
check("発展3 図2：点の角は 180°、−120°、120°、−60°、60°、0°", all(abs(p - q) < 1e-9 for p, q in zip(angs, (180, -120, 120, -60, 60, 0))))
check("発展3 (3) M = 36m：19回", simulate(36.0, 1.0, 2.0)[0] == 19)
u = R(1, 6)
lo, hi = u - u**3 / 3, u - u**3 / 3 + u**5 / 5
t36 = math.atan(1 / 6)
check("発展3 (3) 107/648 = 0.165123…、1/38880 = 0.000025…、0.16512 < θ < 0.16515", lo == R(107, 648) and u**5 / 5 == R(1, 38880) and math.floor(float(lo) * 1e6) == 165123 and math.floor(1e6 / 38880) == 25 and 0.16512 < lo < t36 < hi < 0.16515)
check("発展3 (3) 19 × 0.16515 = 3.13785 < π < 20 × 0.16512 = 3.3024、19/6 = 3.166… > π", round(19 * 0.16515, 5) == 3.13785 < math.pi < 3.3024 == round(20 * 0.16512, 4) and math.floor(19 / 6 * 1000) == 3166 and 18 / 6 < math.pi < 19 / 6)
uu = sp.symbols("u", positive=True)
check("発展3 問題文の不等式 u − u³/3 < arctan u < u − u³/3 + u⁵/5（0 < u < 1）", all(q - q**3 / 3 < math.atan(q) < q - q**3 / 3 + q**5 / 5 for q in [k / 200 for k in range(4, 200)]))
check("発展3 確かめ：M = m で θ = 45°、3回。もう一歩：M/m = 10000 で回数は π√(M/m) に近い", count_rule(1.0) == 3 and simulate(1.0, 1, 2)[0] == 3 and abs(count_rule(1e4) - math.pi * 100) < 1.5)
check("発展3 確かめ：壁の力積は 3mV0 が2回で 6mV0 = 2MV0（M = 3m）", close(2 * 1.5 + 2 * 1.5, 2 * 3 * 1.0))
check("発展3 誤り：(V, v) の平面では原点からの距離が 1 → √10/2 ≈ 1.58、180°/30° = 6回", close(math.hypot(0.5, 1.5), math.sqrt(10) / 2) and rnd(math.sqrt(10) / 2, 1.58, 2) and 180 / 30 == 6)
check("発展3 誤り：18回のあとの角 π − 18θ ≈ 0.169 > θ ≈ 0.165", rnd(math.pi - 18 * t36, 0.169, 3) and rnd(t36, 0.165, 3) and math.pi - 18 * t36 > t36 and 0 < 20 * t36 - math.pi < t36)

# ══ 発展4　光を失わない鏡が、位相を決める ════════════════════════
cx = lambda: complex(random.gauss(0, 1), random.gauss(0, 1))
hin = lambda p, q: sum(a.conjugate() * b for a, b in zip(p, q))
nr2 = lambda p: hin(p, p).real
mul = lambda A, p: tuple(sum(A[i][j] * p[j] for j in range(2)) for i in range(2))
ok = True
for _ in range(200):
    zz, ww = (cx(), cx()), (cx(), cx())
    plus = tuple(a + b for a, b in zip(zz, ww))
    ipl = tuple(a + 1j * b for a, b in zip(zz, ww))
    ok &= abs((nr2(plus) - nr2(zz) - nr2(ww)) / 2 - hin(zz, ww).real) < 1e-12
    ok &= abs(-(nr2(ipl) - nr2(zz) - nr2(ww)) / 2 - hin(zz, ww).imag) < 1e-12
check("発展4 (1) 内積の実部は |z + w|²、虚部は |z + iw|² から決まる（乱数200組）", ok)
ok = True
for _ in range(400):
    P, d1 = random.uniform(0.02, 0.98), random.uniform(0, 2 * math.pi)
    for dl in (math.pi / 2, -math.pi / 2, random.uniform(0.2, 1.3)):
        p, q = math.sqrt(P) * complex(math.cos(d1), math.sin(d1)), math.sqrt(1 - P) * complex(math.cos(d1 + dl), math.sin(d1 + dl))
        U = ((p, q), (q, p))
        same = all(abs(nr2(mul(U, zz)) - nr2(zz)) < 1e-10 for zz in ((1, 0), (0, 1), (1, 1), (1, 1j), (cx(), cx())))
        ok &= same == (abs(abs(dl) - math.pi / 2) < 1e-12)
check("発展4 (2) |p|² + |q|² = 1 の鏡が、どんな光でも強さの和を変えないのは、位相の差が ±90° のとき（乱数）", ok)
h = 1 / math.sqrt(2)
Ur = ((h, h), (h, h))
check("発展4 (2) p = q = 1/√2 では、(1, 1)/√2 → (1, 1)（強さ1 → 2）、(1, −1)/√2 → (0, 0)", all(close(a, b) for a, b in zip(mul(Ur, (h, h)), (1, 1))) and close(nr2((h, h)), 1) and close(nr2(mul(Ur, (h, -h))), 0))


def two(P, ph, sg=1):
    p, q = math.sqrt(P), sg * 1j * math.sqrt(1 - P)
    U = ((p, q), (q, p))
    m1 = mul(U, (1, 0))
    return mul(U, (m1[0] * complex(math.cos(ph), math.sin(ph)), m1[1]))


check("発展4 (3) 道2の割合 4|p|²|q|²cos²(φ/2)、道1は残り", all(close(nr2(two(P, ph, sg)), 1) and close(abs(two(P, ph, sg)[1]) ** 2, 4 * P * (1 - P) * math.cos(ph / 2) ** 2) for P in (0.1, 0.5, 0.8) for ph in (0, 0.7, 2.0, math.pi, 4.0) for sg in (1, -1)))
gridmax = lambda P: max(abs(two(P, k * 2 * math.pi / 720)[1]) ** 2 for k in range(720))
check("発展4 (3) 最大は φ = 0。|p|² = 0.80 で 64%、全部を出せるのは |p|² = 1/2 だけ（0.01刻み）", close(gridmax(0.8), 0.64) and [P for P in (k / 100 for k in range(1, 100)) if gridmax(P) > 1 - 1e-9] == [0.5])
check("発展4 (3) φ = 180° では、どんな鏡でも道2に何も出ない", all(abs(two(P, math.pi)[1]) < 1e-12 for P in (0.1, 0.5, 0.8)))
P = sp.symbols("P")
check("発展4 (3) 4P(1 − P) = 1 − (1 − 2P)²、|1 + e^{iφ}|² = 4cos²(φ/2)", zero(4 * P * (1 - P) - 1 + (1 - 2 * P) ** 2) and zero(sp.expand_trig((1 + sp.cos(2 * th)) ** 2 + sp.sin(2 * th) ** 2 - 4 * sp.cos(th) ** 2)))
check("発展4 図2：道2の2本はどちらも 0.4、道1は 0.8 と 0.2（q² は −1 の向き）", close(math.sqrt(0.8 * 0.2), 0.4) and close((1j * math.sqrt(0.2)) ** 2, -0.2))
check("発展4 確かめ：半分ずつ・φ = 0 で (0, i)、|p|² = 0.80・φ = 0 で道1 0.36", all(close(a, b) for a, b in zip(two(0.5, 0), (0, 1j))) and close(abs(two(0.8, 0)[0]) ** 2, 0.36) and abs(two(0.999999, 0.3)[1]) ** 2 < 1e-5 and abs(two(0.000001, 0.3)[1]) ** 2 < 1e-5)
Ub = ((h, 1j * h), (h, 1j * h))
check("発展4 誤り：列の内積が i（実部0）の行列で、(1, i) → (0, 0)", close(hin((h, h), (1j * h, 1j * h)), 1j) and close(nr2(mul(Ub, (1, 1j))), 0))
check("発展4 誤り：強さを足すと道2 2|p|²|q|²、道1 |p|⁴ + |q|⁴ で和は1（気づけない）、半分ずつで50%", all(close(2 * P * (1 - P) + P**2 + (1 - P) ** 2, 1) for P in (0.2, 0.5, 0.8)) and 2 * 0.5 * 0.5 == 0.5)

# ══ 発展5　いちばん近い2次式と、テイラー展開 ══════════════════════
xs = sp.symbols("x", real=True)
fx = sp.cos(sp.pi * xs / 2)
ip = lambda f, g: sp.integrate(sp.expand(f * g), (xs, -1, 1))
ph2 = xs**2 - R(1, 3)
check("発展5 (2) 1、x、x² − 1/3 は直交し、大きさの2乗は 2、2/3、8/45", ip(1, xs) == 0 and ip(1, ph2) == 0 and ip(xs, ph2) == 0 and ip(1, 1) == 2 and ip(ph2, ph2) == R(8, 45))
fn = lambda q: math.cos(math.pi * q / 2)
I0, I1, I2 = simpson(fn, -1, 1), simpson(lambda q: q * fn(q), -1, 1), simpson(lambda q: q * q * fn(q), -1, 1)
check("発展5 (2) ⟨1, f⟩ = 4/π、⟨x, f⟩ = 0、∫x²f = 4/π − 32/π³、∫x sin(πx/2) = 8/π²（数値積分）", close(I0, 4 / math.pi, 1e-10) and abs(I1) < 1e-12 and close(I2, 4 / math.pi - 32 / math.pi**3, 1e-10) and close(simpson(lambda q: q * math.sin(math.pi * q / 2), -1, 1), 8 / math.pi**2, 1e-10))
# 正規方程式（1, x, x² の内積）を直接解いて、いちばん近い2次式を求める
G = [[2, 0, 2 / 3], [0, 2 / 3, 0], [2 / 3, 0, 2 / 5]]
det = G[0][0] * G[2][2] - G[0][2] ** 2
ca, cc = (I0 * G[2][2] - I2 * G[0][2]) / det, (G[0][0] * I2 - G[0][2] * I0) / det
A5 = 15 / math.pi - 180 / math.pi**3
check("発展5 (2) p = 2/π + (15/π − 180/π³)(x² − 1/3) ≈ 0.980 − 1.031x²（1、x、x² の連立方程式を解いた答えと一致）", close(cc, A5, 1e-8) and close(ca, 2 / math.pi - A5 / 3, 1e-8) and rnd(ca, 0.980, 3) and rnd(cc, -1.031, 3))
pf, tf = (lambda q: ca + cc * q * q), (lambda q: 1 - math.pi**2 / 8 * q * q)
e0 = simpson(lambda q: (fn(q) - pf(q)) ** 2, -1, 1)
ok = all(simpson(lambda q: (fn(q) - pf(q) - da - db * q - dc * q * q) ** 2, -1, 1, 400) > e0 for da, db, dc in [(random.uniform(-.1, .1), random.uniform(-.1, .1), random.uniform(-.1, .1)) for _ in range(60)])
check("発展5 (1)(2) p から係数を動かすと、|f − g|² は必ず大きくなる（乱数60組）", ok)
check("発展5 (3) 値：p(0) = 0.980、p(1) = −0.050、t(1) = −0.234、π²/8 ≈ 1.234", rnd(pf(0), 0.980, 3) and rnd(pf(1), -0.050, 3) and rnd(tf(1), -0.234, 3) and rnd(math.pi**2 / 8, 1.234, 3) and rnd(1 / (8 * 0.101321), 1.234, 3))
eT = simpson(lambda q: (fn(q) - tf(q)) ** 2, -1, 1)
check("発展5 (3) |f|² = 1、|f − p|² ≈ 0.0006、|f − t|² ≈ 0.0125、比はおよそ20", close(simpson(lambda q: fn(q) ** 2, -1, 1), 1, 1e-10) and rnd(e0, 0.0006, 4) and rnd(eT, 0.0125, 4) and 19.5 < eT / e0 < 22)
p1, p2, p3 = 0.318310, 0.101321, 0.0322515
inn = 8 / 3 * p1 - 32 * p3
check("発展5 問題文の数値と、途中の数（4.774650 − 5.805270 = −1.030620、0.636620、0.980160、0.810568、0.848827 − 1.032048 = −0.183221、0.188831）", rnd(1 / math.pi, p1, 6) and rnd(1 / math.pi**2, p2, 6) and rnd(1 / math.pi**3, p3, 7) and rnd(15 * p1, 4.774650, 6) and rnd(180 * p3, 5.805270, 6) and rnd(2 * p1, 0.636620, 6) and rnd(0.636620 + 1.030620 / 3, 0.980160, 6) and rnd(8 * p2, 0.810568, 6) and rnd(8 / 3 * p1, 0.848827, 6) and rnd(32 * p3, 1.032048, 6) and rnd(inn, -0.183221, 6) and rnd(45 / 8 * 0.183221**2, 0.188831, 6) and rnd(1 - 0.810568 - 0.188831, 0.0006, 4))
check("発展5 (3) t は x = 0 のそばで正確、ずれは x⁴ に比例（π⁴/384）、x = 0 で p は 0.020 ずれる", abs(fn(0.1) - tf(0.1)) < abs(fn(0.1) - pf(0.1)) and close((fn(0.01) - tf(0.01)) / 1e-8, math.pi**4 / 384, 1e-3) and rnd(1 - pf(0), 0.020, 3) and rnd(fn(1) - tf(1), 0.234, 3))
check("発展5 確かめ：∫p = 1.27324 = 4/π、f = x² なら p = x²", rnd(2 * 0.980160 - 2 / 3 * 1.030620, 1.27324, 5) and rnd(4 / math.pi, 1.27324, 5) and ip(xs**2, 1) / 2 == R(1, 3) and ip(xs**2, ph2) / R(8, 45) == 1)
sgn = [fn(q) - pf(q) for q in (0.0, 0.6, 1.0)]
check("発展5 図1の右：f − p は正 → 負 → 正と振れる", sgn[0] > 0 > sgn[1] and sgn[2] > 0)
c5 = 8 / (3 * math.pi) - 32 / math.pi**3
check("発展5 誤り：割らないと x = 0 で 1.273 + 0.061 = 1.334、x² を使うと 0.637 + 0.603x²", rnd(4 / math.pi, 1.273, 3) and rnd(-c5 / 3, 0.061, 3) and rnd(4 / math.pi - c5 / 3, 1.334, 3) and rnd(I0 / 2, 0.637, 3) and rnd(I2 / (2 / 5), 0.603, 3) and ip(1, xs**2) == R(2, 3))
check("発展5 誤り：成分の2乗の和 0.9994、1/π³ = 0.0323 とすると −0.003", rnd(1 - e0, 0.9994, 4) and rnd(1 - 8 * p2 - 45 / 8 * (8 / 3 * p1 - 32 * 0.0323) ** 2, -0.003, 3))
P4 = xs**4 - R(6, 7) * xs**2 + R(3, 35)
c44 = simpson(lambda q: (q**4 - 6 / 7 * q * q + 3 / 35) * fn(q), -1, 1, 4000)
e4 = e0 - c44**2 / float(ip(P4, P4))
check("発展5 もう一歩：x⁴ まで入れると約 3×10⁻⁷", ip(P4, 1) == 0 and ip(P4, ph2) == 0 and round(e4 * 1e7) == 3)

# ══ 総合1　輪につながれた3つのおもり ══════════════════════════════
u1, u2, u3, F, k, m, v0, t, L, Am = sp.symbols("u1 u2 u3 F k m v0 t L A", positive=True)
K = M([[2, -1, -1], [-1, 2, -1], [-1, -1, 2]])
U = k / 2 * ((u2 - u1) ** 2 + (u3 - u2) ** 2 + (u1 - u3) ** 2)
uv = M([u1, u2, u3])
check("総合1 (1) ばねのエネルギーの傾きから、力は −kKu", zero(M([-sp.diff(U, q) for q in uv]) + k * K * uv))
be1, be2, be3 = sp.symbols("beta1 beta2 beta3")
g = M([[1, -2, 1, -be2], [2, -1, -1, be1], [-1, -1, 2, be3]])
g1 = M([g.row(0), g.row(1) - 2 * g.row(0), g.row(2) + g.row(0)])
g2 = M([g1.row(0), g1.row(1) / 3, g1.row(2) + g1.row(1)])
g2[0, :] = g2.row(0) + 2 * g2.row(1)
check("総合1 (2) 掃き出しの表", zero(g1 - M([[1, -2, 1, -be2], [0, 3, -3, be1 + 2 * be2], [0, -3, 3, be3 - be2]])) and zero(g2 - M([[1, 0, -1, (2 * be1 + be2) / 3], [0, 1, -1, (be1 + 2 * be2) / 3], [0, 0, 0, be1 + be2 + be3]])))
check("総合1 (2) (F, −F, 0) の解 (F/3k)(1, −1, 0) + s(1, 1, 1)、det K = 0、階数2、(F, 0, 0) は解なし", zero(k * K * (F / (3 * k) * M([1, -1, 0]) + s * M([1, 1, 1])) - M([F, -F, 0])) and K.det() == 0 and K.rank() == 2 and K.row_join(M([1, 0, 0])).rank() == 3)
gs = sp.GramSchmidt([M([1, 1, 1]), M([1, 0, 0]), M([0, 1, 0])], True)
e0v, e1v, e2v = M([1, 1, 1]) / s3, M([2, -1, -1]) / s6, M([0, 1, -1]) / s2
check("総合1 (3) 次元 1 と 2（K u の全体＝和が0のベクトルの全体）、直交化で e0、e1、e2", len(K.nullspace()) == 1 and K.rank() == len(M([[1, 1, 1]]).nullspace()) == 2 and zero(M([[1, 1, 1]]) * K) and all(zero(p - q) for p, q in zip(gs, (e0v, e1v, e2v))))
check("総合1 (3) 途中：(1,0,0) − (1/3)(1,1,1) = (2,−1,−1)/3、(0,1,0) − … = (0,1,−1)/2", M([1, 0, 0]) - M([1, 1, 1]) / 3 == M([2, -1, -1]) / 3 and M([0, 1, 0]) - M([1, 1, 1]) / 3 + M([2, -1, -1]) / 6 == M([0, 1, -1]) / 2)
Q = e0v.row_join(e1v).row_join(e2v)
check("総合1 (4) Ku = 3u − (和)(1,1,1)、Q^T K Q は対角に 0、3、3", zero(K * uv - 3 * uv + (u1 + u2 + u3) * M([1, 1, 1])) and zero(Q.T * K * Q - sp.diag(0, 3, 3)))
# (5) 小さい時間の刻みで運動を追う（k = m = v0 = 1）
f5 = lambda q: q[3:] + [-(2 * q[0] - q[1] - q[2]), -(-q[0] + 2 * q[1] - q[2]), -(-q[0] - q[1] + 2 * q[2])]
om = math.sqrt(3)
ok = True
for T in (0.4, 1.3, 2.6, 5.0):
    y5 = rk4(f5, [0, 0, 0, 1, 0, 0], T, 2000)
    w1, w2 = T / 3 + 2 / (3 * om) * math.sin(om * T), T / 3 - 1 / (3 * om) * math.sin(om * T)
    ok &= all(abs(p - q) < 1e-9 for p, q in zip(y5, (w1, w2, w2, (1 + 2 * math.cos(om * T)) / 3, (1 - math.cos(om * T)) / 3, (1 - math.cos(om * T)) / 3)))
check("総合1 (5) u1、u2 = u3 とその速度の式（運動方程式を細かく追った値と一致）", ok)
q0 = Q.T * M([v0, 0, 0])
check("総合1 (5) q'(0) = (v0/√3, 2v0/√6, 0)", zero(q0 - M([v0 / s3, 2 * v0 / s6, 0])))
neg = [d for d in range(360) if 1 + 2 * math.cos(math.radians(d)) < -1e-12]
check("総合1 (5) おもり1の速度が負なのは 120° < ωt < 240°、いちばん小さいのは 180° で −v0/3、おもり2は負にならない", (min(neg), max(neg)) == (121, 239) and close((1 + 2 * math.cos(math.pi)) / 3, -1 / 3) and min(1 - math.cos(math.radians(d)) for d in range(360)) >= 0)
S = M([[0, 0, 1], [1, 0, 0], [0, 1, 0]])
check("総合1 (6) S u = (u3, u1, u2)、S^T S = I、det S = 1、S³ = I、SK = KS", S * uv == M([u3, u1, u2]) and S.T * S == I3 and S.det() == 1 and S**3 == I3 and S * K == K * S)
w = -R(1, 2) + ii * s3 / 2
cp, cm_ = M([1, w, w**2]).applyfunc(sp.expand) / s3, M([1, w**2, w]).applyfunc(sp.expand) / s3
Uu = e0v.row_join(cp).row_join(cm_)
check("総合1 (7) w = e^{2πi/3}、w³ = 1、共役 = w²、1 + w + w² = 0、w − w² = √3 i", close(complex(w), complex(math.cos(2 * math.pi / 3), math.sin(2 * math.pi / 3))) and zero(w**3 - 1) and zero(sp.conjugate(w) - w**2) and zero(1 + w + w**2) and zero(w - w**2 - s3 * ii))
check("総合1 (7) U†U = I、U†KU は対角に 0、3、3", zero(Uu.H * Uu - I3) and zero(Uu.H * K * Uu - sp.diag(0, 3, 3)))
un = lambda n, q: (complex(s3 * cp[n]) * complex(math.cos(q), -math.sin(q))).real
check("総合1 (8) u_n = A cos(ωt − 2π(n − 1)/3)、山は ωt = 0°、120°、240°（1 → 2 → 3）", all(close(un(n, q), math.cos(q - 2 * math.pi * n / 3)) for n in range(3) for q in (0.3, 1.9, 4.4)) and [max(range(360), key=lambda d: un(n, math.radians(d))) for n in range(3)] == [0, 120, 240])
check("総合1 (8) ⟨e1, c+⟩ = 1/√2、⟨e2, c+⟩ = i/√2、⟨e0, c+⟩ = 0", zero((e1v.T * cp)[0] - 1 / s2) and zero((e2v.T * cp)[0] - ii / s2) and zero((e0v.T * cp)[0]))
rad = math.sqrt(1.5)
qq = lambda q: [sum(float(e[n]) * un(n, q) for n in range(3)) for e in (e1v, e2v)]
check("総合1 (8) (q1, q2) = √(3/2)A(cos ωt, sin ωt)（反時計回りの円）", all(close(qq(q)[0], rad * math.cos(q)) and close(qq(q)[1], rad * math.sin(q)) for q in (0.2, 1.7, 3.9)))
fs = [lambda q: 1.0, lambda q: math.cos(2 * math.pi * q), lambda q: math.sin(2 * math.pi * q)]
check("総合1 (9) 3つの関数の内積は L、L/2、L/2 と 0（数値積分）", all(close(simpson(lambda q: fs[a](q) * fs[b](q), 0, 1, 400), (1, .5, .5)[a] if a == b else 0, 1e-9) for a in range(3) for b in range(3)))
val = lambda f: M([f(R(0)), f(R(1, 3)), f(R(2, 3))])
check("総合1 (9) 3点での値は √3 e0、(√6/2)e1、(√6/2)e2、cos(4πx/L) は (1, −1/2, −1/2)", zero(val(lambda q: sp.Integer(1)) - s3 * e0v) and zero(val(lambda q: sp.cos(2 * sp.pi * q)) - s6 / 2 * e1v) and zero(val(lambda q: sp.sin(2 * sp.pi * q)) - s6 / 2 * e2v) and zero(val(lambda q: sp.cos(4 * sp.pi * q)) - M([1, -R(1, 2), -R(1, 2)])))
check("総合1 (9) cos(4πx/L) と cos(2πx/L) は関数としては直交", close(simpson(lambda q: math.cos(4 * math.pi * q) * math.cos(2 * math.pi * q), 0, 1, 400), 0, 1e-9))
check("総合1 確かめ：ωt = 180° の速度 (−1/3, 2/3, 2/3)、和1、2乗の和1、ずれは等しい", sum((-R(1, 3), R(2, 3), R(2, 3))) == 1 and R(1, 9) + R(4, 9) * 2 == 1 and close(math.sin(math.pi), 0, 1e-12))
check("総合1 誤り：e0 を忘れると t = 0 の速度は 2v0/3 と −v0/3、位相を逆に読むと ωt = 120° で −A/2", zero((2 * v0 / s6 * e1v) - M([2 * v0 / 3, -v0 / 3, -v0 / 3])) and close(math.cos(math.radians(240)), -0.5) and close(un(1, math.radians(120)), 1))
ok = True
for N in (4, 5, 7):
    KN = [[2 if a == b else -1 if (a - b) % N in (1, N - 1) else 0 for b in range(N)] for a in range(N)]
    for p in range(N):
        cv = [complex(math.cos(2 * math.pi * p * n / N), math.sin(2 * math.pi * p * n / N)) for n in range(N)]
        kv = [sum(KN[a][b] * cv[b] for b in range(N)) for a in range(N)]
        ok &= all(abs(kv[a] - kv[0] * cv[a]) < 1e-9 for a in range(N))
check("総合1 もう一歩：N 個の輪でも (1, w, w², …) の形は K をかけても数倍になるだけ（N = 4、5、7）", ok)

# ══ 総合2　4つの明るさを、少ない数で送る ══════════════════════════
H = M([[1, 1, 1, 0], [1, 1, -1, 0], [1, -1, 0, 1], [1, -1, 0, -1]])
bb = M([9, 7, 4, 0])
check("総合2 (1) 連立方程式の解 (5, 3, 1, 2)、平均5、(8 − 2)/2 = 3", list(H.LUsolve(bb)) == [5, 3, 1, 2] and R(20, 4) == 5 and (R(16, 2) - R(4, 2)) / 2 == 3)
g = H.row_join(bb)
g1 = M([g.row(0), g.row(2) - g.row(0), g.row(1) - g.row(0), g.row(3) - g.row(0)])
check("総合2 (1) 掃き出しの途中の表", g1 == M([[1, 1, 1, 0, 9], [0, -2, -1, 1, -5], [0, 0, -2, 0, -2], [0, -2, -1, -1, -9]]) and g1.row(3) - g1.row(1) == M([[0, 0, 0, -2, -4]]) and g.rref()[0][:, 4] == M([5, 3, 1, 2]))
check("総合2 (2) 6組とも直交、大きさの2乗 4、4、2、2、内積で (5, 3, 1, 2)", H.T * H == sp.diag(4, 4, 2, 2) and [H[:, j].dot(bb) / H[:, j].dot(H[:, j]) for j in range(4)] == [5, 3, 1, 2])
Qh = H * sp.diag(R(1, 2), R(1, 2), 1 / s2, 1 / s2)
cv = Qh.T * bb
check("総合2 (3) Q^T Q = I、成分 (10, 6, √2, 2√2)、2乗の和 146", zero(Qh.T * Qh - sp.eye(4)) and zero(cv - M([10, 6, s2, 2 * s2])) and bb.dot(bb) == 146 == 100 + 36 + 2 + 8)
dv = M(sp.symbols("d0:4", real=True))
check("総合2 (3) |Qd|² = |d|²", zero((Qh * dv).dot(Qh * dv) - dv.dot(dv)))
err = {}
for keep in itertools.combinations(range(4), 2):
    r_ = Qh * M([cv[j] if j in keep else 0 for j in range(4)])
    err[keep] = (sp.simplify((bb - r_).dot(bb - r_)), list(r_.applyfunc(sp.simplify)))
best = min(err, key=lambda q: err[q][0])
check("総合2 (4) 6通りの選び方で、いちばんよいのは e0 と e1：(8, 8, 2, 2)、差の2乗 10。ほかはすべて大きい", best == (0, 1) and err[best] == (10, [8, 8, 2, 2]) and sorted(q[0] for q in err.values())[1] > 10)
check("総合2 (4) そのまま2つ送ると、いちばんよくて 16", min(sum(bb[j] ** 2 for j in range(4) if j not in keep) for keep in itertools.combinations(range(4), 2)) == 16)
Dm = sp.diag(1, 1, 0, 0)
Pm = M([[R(1, 2), R(1, 2), 0, 0], [R(1, 2), R(1, 2), 0, 0], [0, 0, R(1, 2), R(1, 2)], [0, 0, R(1, 2), R(1, 2)]])
check("総合2 (5) 平均の行列 P = QDQ^T、P² = P、階数2、(9,7,4,0) も (8,8,2,2) も (8,8,2,2) に移る", zero(Qh * Dm * Qh.T - Pm) and Pm**2 == Pm and Pm.rank() == 2 and Pm * bb == M([8, 8, 2, 2]) and Pm * M([8, 8, 2, 2]) == M([8, 8, 2, 2]))
phi = [lambda q: 1, lambda q: 1 if q < .5 else -1, lambda q: (math.sqrt(2) if q < .25 else -math.sqrt(2)) if q < .5 else 0, lambda q: 0 if q < .5 else (math.sqrt(2) if q < .75 else -math.sqrt(2))]
N4 = 4000
mid = [(j + .5) / N4 for j in range(N4)]
check("総合2 (6) 4つの階段の関数は正規直交（まん中の点の和）、値の組は 2e_i", all(close(sum(phi[a](q) * phi[b](q) for q in mid) / N4, 1 if a == b else 0, 1e-9) for a in range(4) for b in range(4)) and all(close(phi[a]((j + .5) / 4), 2 * float(Qh[j, a])) for a in range(4) for j in range(4)))
xi = [sp.integrate(xs, (xs, R(j, 4), R(j + 1, 4))) for j in range(4)]
cf = [sum(2 * Qh[j, a] * xi[j] for j in range(4)) for a in range(4)]
check("総合2 (7) 区間ごとの積分 1/32、3/32、5/32、7/32、成分 1/2、−1/4、−√2/16、−√2/16", xi == [R(1, 32), R(3, 32), R(5, 32), R(7, 32)] and cf[0] == R(1, 2) and cf[1] == -R(1, 4) and zero(cf[2] + s2 / 16) and zero(cf[3] + s2 / 16))
hts = [sp.simplify(sum(cf[a] * 2 * Qh[j, a] for a in range(4))) for j in range(4)]
dire = sum(sp.integrate((xs - hts[j]) ** 2, (xs, R(j, 4), R(j + 1, 4))) for j in range(4))
check("総合2 (7) 段の高さ 1/8、3/8、5/8、7/8、ずれの2乗は直接の積分でも 1/192 = 1/3 − 21/64、1段 1/768", hts == [R(1, 8), R(3, 8), R(5, 8), R(7, 8)] and dire == R(1, 192) == R(1, 3) - R(21, 64) and R(1, 4) + R(1, 16) + R(4, 256) == R(21, 64) and R(1, 4) ** 3 / 12 == R(1, 768))
ok = True
for n in range(0, 7):
    N = 2**n
    direct = sum(sp.integrate((xs - R(2 * j + 1, 2 * N)) ** 2, (xs, R(j, N), R(j + 1, N))) for j in range(N))
    ok &= direct == R(1, 12 * 4**n)
    ok &= R(1, 4) + sum(R(1, 16 * 4**j) for j in range(n)) == R(1, 3) - R(1, 12 * 4**n)
check("総合2 (8) 2^n 段で |f − g|² = 1/(12·4^n)（直接の積分、n = 0〜6）と、等比級数の和", ok)
ok = True
for n in range(0, 6):
    N = 2**n
    fs = [[1.0] * N]
    for j in range(n):
        w = N // 2**j
        fs += [[0.0] * (q * w) + [2 ** (j / 2)] * (w // 2) + [-(2 ** (j / 2))] * (w // 2) + [0.0] * (N - (q + 1) * w) for q in range(2**j)]
    ok &= len(fs) == N and all(close(sum(p * q for p, q in zip(fs[a], fs[b])) / N, 1 if a == b else 0) for a in range(N) for b in range(N))
check("総合2 (8) n 回くり返してできる 2^n 個の関数は、大きさ1で、どの2つも直交（n = 0〜5）", ok)
hh, a0, cc0 = sp.symbols("h a c0", positive=True)
dif = a0 * (sp.integrate(xs, (xs, cc0, cc0 + hh / 2)) - sp.integrate(xs, (xs, cc0 + hh / 2, cc0 + hh)))
check("総合2 (8) 1つの段の成分 −a h²/4、2乗は h³/16（a²h = 1）、足し合わせて h²/16", zero(dif + a0 * hh**2 / 4) and zero((dif**2).subs(a0, 1 / sp.sqrt(hh)) - hh**3 / 16))
check("総合2 (8) 1000/√12 = 288.6…、256段では足りず512段、512段のずれは約0.0006", math.floor(1000 / math.sqrt(12) * 10) == 2886 and 1 / math.sqrt(12) / 256 > .001 >= 1 / math.sqrt(12) / 512 and rnd(1 / math.sqrt(12) / 512, 0.0006, 4))
l1 = s3 * (2 * xs - 1)
ip1 = lambda f, g: sp.integrate(sp.expand(f * g), (xs, 0, 1))
check("総合2 (9) √3(2x − 1) は大きさ1で1と直交、x = 1/2 + (1/(2√3))√3(2x − 1)、2乗の和 1/4 + 1/12 = 1/3", ip1(l1, l1) == 1 and ip1(l1, 1) == 0 and zero(R(1, 2) + l1 / (2 * s3) - xs) and zero(ip1(l1, xs) - 1 / (2 * s3)) and R(1, 4) + R(1, 12) == R(1, 3))
check("総合2 確かめ：同じ明るさ a が4つなら、成分は (2a, 0, 0, 0)", zero(Qh.T * M([1, 1, 1, 1]) - M([2, 0, 0, 0])))
check("総合2 誤り：係数の2乗では 1² + 2² = 5（本当は10）で、残す2つは同じ", 1 + 4 == 5 and sorted(range(4), key=lambda j: -(5, 3, 1, 2)[j])[:2] == [0, 1])
check("総合2 誤り：高さ1のままだと大きさの2乗 1/2、成分 −1/16、左端の段が 3/16（平均は 1/8）", R(1, 2) * 1 == R(1, 2) and xi[0] - xi[1] == -R(1, 16) and R(1, 2) - R(1, 4) - R(1, 16) == R(3, 16) and xi[0] * 4 == R(1, 8))
n16 = next(n for n in range(20) if 1 / (12 * 4**n) <= .001)
check("総合2 誤り：|f − g|² ≤ 0.001 なら16段で、そのときの大きさは約0.018", 2**n16 == 16 and rnd(1 / math.sqrt(12) / 16, 0.018, 3))

print("\n" + ("すべて OK" if ok_all else "NG があります"))
raise SystemExit(0 if ok_all else 1)
