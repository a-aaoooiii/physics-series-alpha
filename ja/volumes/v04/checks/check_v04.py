#!/usr/bin/env python3
"""第4巻「空間へ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy で計算して確かめる。
使い方: python3 -B ja/volumes/v04/checks/check_v04.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import sympy as sp
import math

t, x, y, z, s, u = sp.symbols("t x y z s u", real=True)
om, g, m, k, R = sp.symbols("omega g m k R", positive=True)
I = sp.I
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, tol):
    return abs(float(a) - float(b)) <= tol


V = sp.Matrix
dot = lambda a, b: (a.T * b)[0]
cross = lambda a, b: a.cross(b)
norm = lambda a: sp.sqrt(dot(a, a))


# ── 第1節 ─────────────────────────────────────────
d1 = V([5, 5, 12]) - V([2, 1, 0])
check("1 例題 ドローン (3, 4, 12)、13 m、単位ベクトル", d1 == V([3, 4, 12]) and norm(d1) == 13 and d1 / norm(d1) == V([sp.Rational(3, 13), sp.Rational(4, 13), sp.Rational(12, 13)]))
F1, F2 = V([2, -1, 3]), V([1, 4, -1])
check("1 例題 合力 (3, 3, 2)、√22 ≈ 4.7 N、つり合いの力 (−3, −3, −2)", F1 + F2 == V([3, 3, 2]) and norm(F1 + F2) == sp.sqrt(22) and close(sp.sqrt(22), 4.7, 0.05) and F1 + F2 + V([-3, -3, -2]) == V([0, 0, 0]))
check("1 よくある誤解 (3, 4, 0) の大きさは5", norm(V([3, 4, 0])) == 5)
A1, B1 = V([1, -2, 2]), V([2, 1, -2])
check("1.1 和・差・3A − 2B、|A| = |B| = 3、|A + B| = √10 ≈ 3.2、単位ベクトル", A1 + B1 == V([3, -1, 0]) and A1 - B1 == V([-1, -3, 4]) and 3 * A1 - 2 * B1 == V([-1, -8, 10]) and norm(A1) == 3 and norm(B1) == 3 and norm(A1 + B1) == sp.sqrt(10) and close(sp.sqrt(10), 3.2, 0.05) and A1 / norm(A1) == V([sp.Rational(1, 3), -sp.Rational(2, 3), sp.Rational(2, 3)]))
PQ = V([4, 6, 3]) - V([1, 2, 3])
check("1.2 PQ = (3, 4, 0)、5 m、1/3 の点 (2, 10/3, 3)", PQ == V([3, 4, 0]) and norm(PQ) == 5 and V([1, 2, 3]) + PQ / 3 == V([2, sp.Rational(10, 3), 3]))
T1s, T2s = sp.symbols("T1 T2")
u1, u2 = V([-3, 0, 4]) / 5, V([3, 0, 4]) / 5
sol13 = sp.solve(list(T1s * u1 + T2s * u2 + V([0, 0, -sp.Rational(98, 10)])), [T1s, T2s], dict=True)
check("1.3 単位ベクトル、T1 = T2 = 6.125 ≈ 6.1 N", norm(u1) == 1 and norm(u2) == 1 and len(sol13) == 1 and sol13[0][T1s] == sol13[0][T2s] == sp.Rational(49, 8) and close(sp.Rational(49, 8), 6.1, 0.05))
C14 = V([2, -1, 2])
check("1.4 大きさ6で同じ向き (4, −2, 4)、逆向き (−4, 2, −4)", 6 * C14 / norm(C14) == V([4, -2, 4]) and -6 * C14 / norm(C14) == V([-4, 2, -4]))


# ── 第2節 ─────────────────────────────────────────
a = V(sp.symbols("a_x a_y a_z", real=True)); b = V(sp.symbols("b_x b_y b_z", real=True)); cc = V(sp.symbols("c_x c_y c_z", real=True))
kk = sp.symbols("k", real=True)
check("2 step1 内積の決まり（入れかえ・分配・実数倍・A·A = |A|²）", sp.expand(dot(a, b) - dot(b, a)) == 0 and sp.expand(dot(a, b + cc) - dot(a, b) - dot(a, cc)) == 0 and sp.expand(dot(kk * a, b) - kk * dot(a, b)) == 0 and sp.expand(dot(a, a) - norm(a) ** 2) == 0)
check("2 step2 |A − B|² = |A|² + |B|² − 2A·B", sp.expand(dot(a - b, a - b) - (dot(a, a) + dot(b, b) - 2 * dot(a, b))) == 0)
A2, B2 = V([1, 1, 0]), V([1, 0, 1])
check("2 例題 なす角 cos θ = 1/2、θ = π/3", dot(A2, B2) / (norm(A2) * norm(B2)) == sp.Rational(1, 2) and sp.acos(sp.Rational(1, 2)) == sp.pi / 3)
check("2 直交の例 (1, 2, 2)·(2, −2, 1) = 0", dot(V([1, 2, 2]), V([2, -2, 1])) == 0)
nn = V([sp.symbols("n_x", real=True), sp.symbols("n_y", real=True), sp.symbols("n_z", real=True)])
Bp = dot(b, nn) * nn
check("2 step3 B⊥·n = (B·n)(1 − n·n)、|n| = 1 なら0", sp.expand(dot(b - Bp, nn) - dot(b, nn) * (1 - dot(nn, nn))) == 0)
F23 = V([20 * sp.cos(sp.pi / 3), 0, 20 * sp.sin(sp.pi / 3)])
check("2 例題 斜めに引く力 F ≈ (10, 0, 17) N、W = 30 J、斜面で重力の仕事 −3.0mg", close(F23[2], 17, 0.5) and dot(F23, V([3, 0, 0])) == 30 and dot(V([0, 0, -m * g]), V([4, 0, 3])) == -3 * m * g)
A21, B21 = V([2, -1, 2]), V([1, 2, 2])
Bpar = dot(B21, A21 / norm(A21)) * A21 / norm(A21)
check("2.1 A·B = 4、cos θ = 4/9（≈ 64°）、成分 4/3、B∥ = (8/9, −4/9, 8/9)、B⊥ = (1/9, 22/9, 10/9) ⊥ A", dot(A21, B21) == 4 and dot(A21, B21) / (norm(A21) * norm(B21)) == sp.Rational(4, 9) and close(sp.acos(sp.Rational(4, 9)) * 180 / sp.pi, 64, 0.5) and dot(B21, A21 / norm(A21)) == sp.Rational(4, 3) and Bpar == V([sp.Rational(8, 9), -sp.Rational(4, 9), sp.Rational(8, 9)]) and B21 - Bpar == V([sp.Rational(1, 9), sp.Rational(22, 9), sp.Rational(10, 9)]) and dot(B21 - Bpar, A21) == 0)
check("2.2 k = −3、(0, ±1/√2, ∓1/√2)", sp.solve(dot(V([1, kk, 2]), V([3, -1, kk])), kk) == [-3] and dot(V([0, 1, -1]) / sp.sqrt(2), V([1, 0, 0])) == 0 and dot(V([0, 1, -1]) / sp.sqrt(2), V([0, 1, 1])) == 0 and norm(V([0, 1, -1]) / sp.sqrt(2)) == 1)
check("2.3 W_F = 150 J、摩擦 −125 J、重力・垂直抗力は0", dot(V([30, 0, 40]), V([5, 0, 0])) == 150 and dot(V([-25, 0, 0]), V([5, 0, 0])) == -125 and dot(V([0, 0, -m * g]), V([5, 0, 0])) == 0)
check("2.4 |A + B|² = |A|² + |B|² + 2A·B、平行四辺形の式", sp.expand(dot(a + b, a + b) - dot(a, a) - dot(b, b) - 2 * dot(a, b)) == 0 and sp.expand(dot(a + b, a + b) + dot(a - b, a - b) - 2 * (dot(a, a) + dot(b, b))) == 0)


# ── 第3節 ─────────────────────────────────────────
ex, ey, ez = V([1, 0, 0]), V([0, 1, 0]), V([0, 0, 1])
AxB = cross(a, b)
check("3 step2 定義の成分と、A·(A×B) = B·(A×B) = 0", AxB == V([a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]]) and sp.expand(dot(a, AxB)) == 0 and sp.expand(dot(b, AxB)) == 0)
check("3 step3 |A×B|² = |A|²|B|² − (A·B)²", sp.expand(dot(AxB, AxB) - (dot(a, a) * dot(b, b) - dot(a, b) ** 2)) == 0)
check("3 step4 基本ベクトル ex×ey = ez、ey×ez = ex、ez×ex = ey、B×A = −A×B、A×A = 0", cross(ex, ey) == ez and cross(ey, ez) == ex and cross(ez, ex) == ey and sp.expand(cross(b, a) + AxB) == V([0, 0, 0]) and cross(a, a) == V([0, 0, 0]))
check("3 分配と実数倍", sp.expand(cross(a, b + cc) - cross(a, b) - cross(a, cc)) == V([0, 0, 0]) and sp.expand(cross(kk * a, b) - kk * AxB) == V([0, 0, 0]))
ab = cross(V([-1, 2, 0]), V([-1, 0, 3]))
check("3 例題 三角形 (6, 3, 2)、大きさ7、面積 3.5", ab == V([6, 3, 2]) and norm(ab) == 7 and norm(ab) / 2 == sp.Rational(7, 2))
check("3 step5 スカラー三重積の巡回", sp.expand(dot(a, cross(b, cc)) - dot(b, cross(cc, a))) == 0 and sp.expand(dot(a, cross(b, cc)) - dot(cc, cross(a, b))) == 0)
check("3 step6 ベクトル三重積 A×(B×C) = B(A·C) − C(A·B)", sp.expand(cross(a, cross(b, cc)) - (b * dot(a, cc) - cc * dot(a, b))) == V([0, 0, 0]))
check("3 例題 平行六面体 B×C = (6, −3, −1)、体積6", cross(V([1, 2, 0]), V([1, 1, 3])) == V([6, -3, -1]) and dot(V([1, 0, 0]), cross(V([1, 2, 0]), V([1, 1, 3]))) == 6)
A31, B31 = V([1, 2, 0]), V([0, 1, 3])
check("3.1 A×B = (6, −3, 1)、B×A = (−6, 3, −1)、直交、面積 √46 ≈ 6.8", cross(A31, B31) == V([6, -3, 1]) and cross(B31, A31) == V([-6, 3, -1]) and dot(cross(A31, B31), A31) == 0 and dot(cross(A31, B31), B31) == 0 and norm(cross(A31, B31)) == sp.sqrt(46) and close(sp.sqrt(46), 6.8, 0.05))
check("3.2 (2ex + ey)×(ex − 3ez) = (−3, 6, −1)", cross(2 * ex + ey, ex - 3 * ez) == V([-3, 6, -1]))
check("3.3 OB×OC = (6, −2, −2)、体積12、四面体2", cross(V([1, 3, 0]), V([1, 1, 2])) == V([6, -2, -2]) and dot(V([2, 0, 0]), cross(V([1, 3, 0]), V([1, 1, 2]))) == 12)
check("3.4 ex×(ey×ex) = ey = 公式の右辺、(ex×ex)×ey = 0、ex×(ex×ey) = −ey", cross(ex, cross(ey, ex)) == ey and ey * dot(ex, ex) - ex * dot(ex, ey) == ey and cross(cross(ex, ex), ey) == V([0, 0, 0]) and cross(ex, cross(ex, ey)) == -ey)


# ── 第4節 ─────────────────────────────────────────
v0, al = sp.symbols("v_0 alpha", positive=True)
r4 = V([v0 * sp.cos(al) * t, 0, v0 * sp.sin(al) * t - g * t**2 / 2])
check("4 例題 ボール v = (v0 cos α, 0, v0 sin α − gt)、a = (0, 0, −g)", r4.diff(t) == V([v0 * sp.cos(al), 0, v0 * sp.sin(al) - g * t]) and r4.diff(t, 2) == V([0, 0, -g]))
rc = V([R * sp.cos(om * t), R * sp.sin(om * t), 0])
vc, ac = rc.diff(t), rc.diff(t, 2)
check("4 step4 等速円運動：速さ Rω、v·r = 0、a = −ω²r、|a| = Rω² = v²/R", sp.simplify(norm(vc) - R * om) == 0 and sp.simplify(dot(vc, rc)) == 0 and sp.simplify(ac + om**2 * rc) == V([0, 0, 0]) and sp.simplify(norm(ac) - R * om**2) == 0)
check("4 例題 カーブ 8.0 m/s²、0.40 rad/s", sp.Rational(20**2, 50) == 8 and sp.Rational(20, 50) == sp.Rational(2, 5))
r41 = V([2 * t, t**2 - 1, 3])
check("4.1 v = (2, 2t, 0)、a = (0, 2, 0)、t = 1 で 2√2 ≈ 2.8 m/s、y = x²/4 − 1", r41.diff(t) == V([2, 2 * t, 0]) and r41.diff(t, 2) == V([0, 2, 0]) and norm(r41.diff(t).subs(t, 1)) == 2 * sp.sqrt(2) and close(2 * sp.sqrt(2), 2.8, 0.05) and sp.expand(r41[1] - (r41[0] ** 2 / 4 - 1)) == 0)
w42 = 2 * sp.pi * 2
check("4.2 ω = 4π ≈ 12.6 rad/s、v = 2π ≈ 6.3 m/s、a = 8π² ≈ 79 m/s²", close(w42, 12.6, 0.05) and sp.Rational(1, 2) * w42 == 2 * sp.pi and close(2 * sp.pi, 6.3, 0.05) and sp.Rational(1, 2) * w42**2 == 8 * sp.pi**2 and close(8 * sp.pi**2, 79, 0.5))
cH = sp.symbols("c", positive=True)
rh = V([R * sp.cos(om * t), R * sp.sin(om * t), cH * t])
check("4.3 らせん：速さ √(R²ω² + c²)、v·a = 0", sp.simplify(norm(rh.diff(t)) - sp.sqrt(R**2 * om**2 + cH**2)) == 0 and sp.simplify(dot(rh.diff(t), rh.diff(t, 2))) == 0)
th = sp.Function("theta")(t)
rv = V([R * sp.cos(th), R * sp.sin(th), 0])
wv = th.diff(t)
a44 = -R * wv**2 * V([sp.cos(th), sp.sin(th), 0]) + R * wv.diff(t) * V([-sp.sin(th), sp.cos(th), 0])
check("4.4 速さが変わる円運動の加速度 = −Rω²(cos, sin) + R ω'(−sin, cos)", sp.simplify(rv.diff(t, 2) - a44) == V([0, 0, 0]))


# ── 第5節 ─────────────────────────────────────────
r5 = V([v0 * sp.cos(al) * t, 0, v0 * sp.sin(al) * t - g * t**2 / 2])
check("5 step2 放物運動の解は x'' = 0、z'' = −g、初期条件を満たす", r5.diff(t, 2) == V([0, 0, -g]) and r5.subs(t, 0) == V([0, 0, 0]) and r5.diff(t).subs(t, 0) == V([v0 * sp.cos(al), 0, v0 * sp.sin(al)]))
X = sp.symbols("X", positive=True)
check("5 step3 軌道 z = x tan α − g x²/(2v0² cos²α)、H、R = v0² sin 2α/g", sp.simplify(r5[2].subs(t, X / (v0 * sp.cos(al))) - (X * sp.tan(al) - g * X**2 / (2 * v0**2 * sp.cos(al) ** 2))) == 0 and sp.simplify(r5[2].subs(t, v0 * sp.sin(al) / g) - v0**2 * sp.sin(al) ** 2 / (2 * g)) == 0 and sp.simplify(r5[0].subs(t, 2 * v0 * sp.sin(al) / g) - v0**2 * sp.sin(2 * al) / g) == 0)
check("5 例題 H ≈ 5.1 m、R ≈ 35 m、2.0 s、45° で ≈ 41 m", close(400 * 0.25 / 19.6, 5.1, 0.05) and close(400 * float(sp.sin(sp.pi / 3)) / 9.8, 35, 0.5) and close(2 * 20 * 0.5 / 9.8, 2.0, 0.05) and close(400 / 9.8, 41, 0.5))
ta = sp.symbols("tau", positive=True); vt5 = g * ta
vx5 = v0 * sp.cos(al) * sp.exp(-t / ta); vz5 = -vt5 + (v0 * sp.sin(al) + vt5) * sp.exp(-t / ta)
x5 = v0 * sp.cos(al) * ta * (1 - sp.exp(-t / ta)); z5 = (v0 * sp.sin(al) + vt5) * ta * (1 - sp.exp(-t / ta)) - vt5 * t
check("5 step4 抵抗あり：v_x、v_z は方程式と初期条件を満たし、x・z はその積分", sp.simplify(vx5.diff(t) + vx5 / ta) == 0 and sp.simplify(vz5.diff(t) + g + vz5 / ta) == 0 and vx5.subs(t, 0) == v0 * sp.cos(al) and sp.simplify(vz5.subs(t, 0) - v0 * sp.sin(al)) == 0 and sp.simplify(x5.diff(t) - vx5) == 0 and sp.simplify(z5.diff(t) - vz5) == 0 and x5.subs(t, 0) == 0 and sp.simplify(z5.subs(t, 0)) == 0)
check("5 step4のあと τ → ∞ で放物運動に戻る", sp.limit(x5, ta, sp.oo) == v0 * sp.cos(al) * t and sp.simplify(sp.limit(z5, ta, sp.oo) - (v0 * sp.sin(al) * t - g * t**2 / 2)) == 0)
import math as _m
_vx = _vz = 20 / _m.sqrt(2); _vt = 9.8
_f = lambda tt: (_vz + _vt) * (1 - _m.exp(-tt)) - _vt * tt
_lo, _hi = 1.0, 3.0
for _ in range(60):
    _mid = (_lo + _hi) / 2
    _lo, _hi = (_mid, _hi) if _f(_mid) > 0 else (_lo, _mid)
_tt = _m.log(1 + _vz / _vt)
check("5 図5.2 の数値：着地 ≈ 2.2 s、x ≈ 12.5 m、x の上限 ≈ 14 m、最高点 0.89 s・5.4 m（抵抗なし 10.2 m、41 m）", close(_lo, 2.16, 0.01) and close(_vx * (1 - _m.exp(-_lo)), 12.5, 0.05) and close(_vx, 14.1, 0.05) and close(_tt, 0.89, 0.005) and close((_vz + _vt) * (1 - _m.exp(-_tt)) - _vt * _tt, 5.4, 0.05) and close(_vz**2 / 19.6, 10.2, 0.05))
check("5.1 2.5 s、7.5 m、17 m", close(2 * 14 * 0.866 / 9.8, 2.5, 0.03) and close((14 * 0.866) ** 2 / 19.6, 7.5, 0.05) and close(196 * 0.866 / 9.8, 17, 0.4))
check("5.2 sin 2(90° − α) = sin 2α、sin 2α = 0.49 で α ≈ 14.7°・75.3°", sp.simplify(sp.sin(2 * (sp.pi / 2 - al)) - sp.sin(2 * al)) == 0 and close(20 * 9.8 / 400, 0.49, 1e-12) and close(_m.degrees(_m.asin(0.49)) / 2, 14.7, 0.05) and close(90 - _m.degrees(_m.asin(0.49)) / 2, 75.3, 0.05))
check("5.3 2.0 s、20 m、(10, 0, −19.6)、22 m/s、tan 1.96（≈ 63°）", close((2 * 19.6 / 9.8) ** 0.5, 2.0, 1e-12) and close(10 * 2.0, 20, 1e-12) and close((100 + 19.6**2) ** 0.5, 22, 0.05) and close(_m.degrees(_m.atan(1.96)), 63, 0.5))
check("5.4 x → v0 cos α τ、v_z → −v_t、v_z = 0 の時刻 τ ln(1 + v0 sin α/v_t)", sp.limit(x5, t, sp.oo) == v0 * sp.cos(al) * ta and sp.limit(vz5, t, sp.oo) == -vt5 and sp.simplify(vz5.subs(t, ta * sp.log(1 + v0 * sp.sin(al) / vt5))) == 0)


# ── 第6節 ─────────────────────────────────────────
x, y, z = sp.symbols("x y z", real=True)
h6 = 100 - sp.Rational(1, 1000) * x**2 - sp.Rational(2, 1000) * y**2
check("6 step1 h(60,40) = 93.2、等高線 0.001x² + 0.002y² = 100 − h、点は 90 m と 95 m の等高線のあいだ", h6.subs({x: 60, y: 40}) == sp.Rational(932, 10) and sp.expand((100 - h6) - (sp.Rational(1, 1000) * x**2 + sp.Rational(2, 1000) * y**2)) == 0 and 5 < 100 - 93.2 < 10)
check("6 step2 h(x,40) = 96.8 − 0.001x²、傾き −0.12（1 m で ≈ 0.12 m 下がる）；h(60,y) = 96.4 − 0.002y²、傾き −0.16", sp.expand(h6.subs(y, 40)) == sp.Rational(968, 10) - sp.Rational(1, 1000) * x**2 and h6.diff(x).subs({x: 60, y: 40}) == sp.Rational(-12, 100) and close(float(h6.subs({x: 61, y: 40}) - h6.subs({x: 60, y: 40})), -0.121, 1e-9) and sp.expand(h6.subs(x, 60)) == sp.Rational(964, 10) - sp.Rational(2, 1000) * y**2 and h6.diff(y).subs({x: 60, y: 40}) == sp.Rational(-16, 100))
tg = sp.Rational(932, 10) - sp.Rational(12, 100) * (x - 60)
check("6 図6.2 接線 93.2 − 0.12(x − 60) は x = 60 で h(x,40) に接する；曲線は 0 ≤ x ≤ 150 で 70 m より上", (h6.subs(y, 40) - tg).subs(x, 60) == 0 and sp.diff(h6.subs(y, 40) - tg, x).subs(x, 60) == 0 and h6.subs({x: 150, y: 40}) > 70 and tg.subs(x, 115) > 70)
f6 = x**2 * y + sp.sin(x * y)
check("6 本文 f = x²y + sin(xy) の偏微分", sp.simplify(f6.diff(x) - (2 * x * y + y * sp.cos(x * y))) == 0 and sp.simplify(f6.diff(y) - (x**2 + x * sp.cos(x * y))) == 0)
check("6 step3 2回の偏微分 = 2x + cos(xy) − xy sin(xy)（順序によらない）", sp.simplify(f6.diff(x).diff(y) - (2 * x + sp.cos(x * y) - x * y * sp.sin(x * y))) == 0 and sp.simplify(f6.diff(y).diff(x) - (2 * x + sp.cos(x * y) - x * y * sp.sin(x * y))) == 0)
hh, kk = sp.symbols("h k")
F = sp.Function("F")
D = F(x + hh, y + kk) - F(x + hh, y) - F(x, y + kk) + F(x, y)
gg = lambda u: F(u, y + kk) - F(u, y)
GG = lambda v: F(x + hh, v) - F(x, v)
check("6 step4 Δ = g(x+h) − g(x) = G(y+k) − G(y)", sp.expand(gg(x + hh) - gg(x) - D) == 0 and sp.expand(GG(y + kk) - GG(y) - D) == 0)
fd = sp.exp(x) * sp.sin(2 * y) + x**3 * y**2
Dn = (fd.subs({x: 0.3 + 1e-3, y: 0.4 + 1e-3}) - fd.subs({x: 0.3 + 1e-3, y: 0.4}) - fd.subs({x: 0.3, y: 0.4 + 1e-3}) + fd.subs({x: 0.3, y: 0.4})) / 1e-6
check("6 step4 Δ/(hk) は2回の偏微分に近づく（例 e^x sin 2y + x³y²）", close(float(Dn), float(fd.diff(x).diff(y).subs({x: 0.3, y: 0.4})), 5e-3))
f61 = x**3 * y**2 - 2 * x * y + y
check("6.1(1) f_x = 3x²y² − 2y、f_y = 2x³y − 2x + 1", sp.expand(f61.diff(x) - (3 * x**2 * y**2 - 2 * y)) == 0 and sp.expand(f61.diff(y) - (2 * x**3 * y - 2 * x + 1)) == 0)
check("6.1(2) f_xx = 6xy²、f_yy = 2x³、混合 = 6x²y − 2", sp.expand(f61.diff(x, 2) - 6 * x * y**2) == 0 and sp.expand(f61.diff(y, 2) - 2 * x**3) == 0 and sp.expand(f61.diff(x).diff(y) - (6 * x**2 * y - 2)) == 0 and sp.expand(f61.diff(y).diff(x) - (6 * x**2 * y - 2)) == 0)
T62 = 20 + 3 * x - x**2 + sp.Rational(1, 2) * x * y
check("6.2(1) ∂T/∂x = 3 − 2x + 0.5y → 2 ℃/cm、∂T/∂y = 0.5x → 0.5 ℃/cm", T62.diff(x).subs({x: 1, y: 2}) == 2 and T62.diff(y).subs({x: 1, y: 2}) == sp.Rational(1, 2))
check("6.2(2) 見積もり 0.2 ℃、実際 23.19 − 23 = 0.19 ℃、差 0.01 = (M/2)h²", T62.subs({x: 1, y: 2}) == 23 and T62.subs({x: sp.Rational(11, 10), y: 2}) == sp.Rational(2319, 100) and sp.Rational(2, 10) - sp.Rational(19, 100) == sp.Rational(1, 100) and abs(T62.diff(x, 2)) == 2)
check("6.2(3) 等温線 3x − x² + 0.5xy = 3（点 (1,2) を通る）", sp.expand(T62 - 23 - (3 * x - x**2 + sp.Rational(1, 2) * x * y - 3)) == 0 and (3 * x - x**2 + sp.Rational(1, 2) * x * y).subs({x: 1, y: 2}) == 3)
rr = sp.sqrt(x**2 + y**2 + z**2)
check("6.3(1) ∂r/∂x = x/r、∂(1/r)/∂x = −x/r³", sp.simplify(rr.diff(x) - x / rr) == 0 and sp.simplify((1 / rr).diff(x) + x / rr**3) == 0)
check("6.3(2) ∂²(1/r)/∂x² = −1/r³ + 3x²/r⁵、ラプラシアン = 0", sp.simplify((1 / rr).diff(x, 2) - (-1 / rr**3 + 3 * x**2 / rr**5)) == 0 and sp.simplify((1 / rr).diff(x, 2) + (1 / rr).diff(y, 2) + (1 / rr).diff(z, 2)) == 0)
Xf, Yf = sp.Function("X"), sp.Function("Y")
Dp = (Xf(x + hh) * Yf(y + kk) - Xf(x + hh) * Yf(y) - Xf(x) * Yf(y + kk) + Xf(x) * Yf(y))
check("6.4 積の形で Δ = (X(x+h) − X(x))(Y(y+k) − Y(y))", sp.expand(Dp - (Xf(x + hh) - Xf(x)) * (Yf(y + kk) - Yf(y))) == 0)
check("6.4 数値 Δ ≈ 6.09×10⁻⁴、Δ/(hk) ≈ 6.09、f_yx(1,1) = 6", close((1.01**2 - 1) * (1.01**3 - 1), 6.09e-4, 5e-7) and close((1.01**2 - 1) * (1.01**3 - 1) / 1e-4, 6.09, 0.005) and (x**2 * y**3).diff(x).diff(y).subs({x: 1, y: 1}) == 6)


# ── 第7節 ─────────────────────────────────────────
a_, b_, hh_, kk_ = sp.symbols("a b h k", real=True)
Fn = sp.Function("f")
check("7 step1 角を回る分け方（角の点の値は打ち消し合う）", sp.expand((Fn(a_ + hh_, b_ + kk_) - Fn(a_, b_ + kk_)) + (Fn(a_, b_ + kk_) - Fn(a_, b_)) - (Fn(a_ + hh_, b_ + kk_) - Fn(a_, b_))) == 0)
# 1次の近似のずれ／距離 → 0（例：f = e^x sin y + x²y、点 (0.3, 0.7)、方向 (cos 1, sin 1)）
fE = sp.exp(x) * sp.sin(y) + x**2 * y
x0_, y0_ = 0.3, 0.7
fx0 = float(fE.diff(x).subs({x: x0_, y: y0_})); fy0 = float(fE.diff(y).subs({x: x0_, y: y0_}))
ratios = []
for d in (1e-1, 1e-2, 1e-3):
    hx, ky = d * math.cos(1.0), d * math.sin(1.0)
    E = float(fE.subs({x: x0_ + hx, y: y0_ + ky})) - float(fE.subs({x: x0_, y: y0_})) - fx0 * hx - fy0 * ky
    ratios.append(abs(E) / d)
check("7 定理 多変数の1次の近似：ずれ／距離 → 0（例で 0.1, 0.01, 0.001 と縮む）", ratios[0] > ratios[1] > ratios[2] and ratios[2] < 1e-2 * ratios[0] * 1.5)
# ステップ2 の E の積分表示（例 f = x²y³ で確かめる）
uu, vv = sp.symbols("u v", real=True)
fs2 = x**2 * y**3
Eint = sp.integrate(fs2.diff(x).subs({x: uu, y: b_ + kk_}) - fs2.diff(x).subs({x: a_, y: b_}), (uu, a_, a_ + hh_)) + sp.integrate(fs2.diff(y).subs({x: a_, y: vv}) - fs2.diff(y).subs({x: a_, y: b_}), (vv, b_, b_ + kk_))
Edir = fs2.subs({x: a_ + hh_, y: b_ + kk_}) - fs2.subs({x: a_, y: b_}) - fs2.diff(x).subs({x: a_, y: b_}) * hh_ - fs2.diff(y).subs({x: a_, y: b_}) * kk_
check("7 step2 E = ∫(∂f/∂x(u, b+k) − ∂f/∂x(a,b))du + ∫(∂f/∂y(a,v) − ∂f/∂y(a,b))dv（例 x²y³）", sp.expand(Eint - Edir) == 0)
S_ = x * y
dx_, dy_ = sp.symbols("dx dy")
check("7 長方形 ΔS − dS = dx dy", sp.expand((x + dx_) * (y + dy_) - x * y - (S_.diff(x) * dx_ + S_.diff(y) * dy_) - dx_ * dy_) == 0)
ell_, T_ = sp.symbols("ell T", positive=True)
g_ = 4 * sp.pi**2 * ell_ / T_**2
check("7 例題 ∂g/∂ℓ = g/ℓ、∂g/∂T = −2g/T、dg/g = dℓ/ℓ − 2dT/T", sp.simplify(g_.diff(ell_) - g_ / ell_) == 0 and sp.simplify(g_.diff(T_) + 2 * g_ / T_) == 0)
gtrue = float(g_.subs({ell_: 1, T_: 2})); gmeas = float(g_.subs({ell_: 1.005, T_: 1.996}))
check("7 例題 数値：dg/g = 0.009、g = π² ≈ 9.87、ずれ ≈ 0.089（実際 0.0891）、逆向きなら 0.001", close(0.005 - 2 * (-0.002), 0.009, 1e-12) and close(gtrue, 9.87, 0.005) and close(0.009 * gtrue, 0.089, 0.0005) and close(gmeas - gtrue, 0.0891, 0.0005) and close(0.005 - 2 * 0.002, 0.001, 1e-12))
tt_ = sp.symbols("t", real=True)
hpath = h6.subs({x: 60 - sp.Rational(3, 10) * tt_, y: 40 - sp.Rational(4, 10) * tt_})
check("7 例題 山道：dh/dt = (−0.12)(−0.3) + (−0.16)(−0.4) = 0.10 m/s（直接の微分と一致）、水平の速さ 0.5 m/s", h6.diff(x).subs({x: 60, y: 40}) * sp.Rational(-3, 10) + h6.diff(y).subs({x: 60, y: 40}) * sp.Rational(-4, 10) == sp.Rational(1, 10) and hpath.diff(tt_).subs(tt_, 0) == sp.Rational(1, 10) and sp.expand(hpath.diff(tt_) - (sp.Rational(6, 10000) * (60 - sp.Rational(3, 10) * tt_) + sp.Rational(16, 10000) * (40 - sp.Rational(4, 10) * tt_))) == 0 and sp.sqrt(sp.Rational(9, 100) + sp.Rational(16, 100)) == sp.Rational(1, 2))
check("7 図7.3 破線の道は点 (60,40) を通り、向き (−0.6, −0.8)", (96 - 60) * 4 - (88 - 40) * 3 == 0 and (12 - 60) * 4 - (-24 - 40) * 3 == 0)
r_, th_ = sp.symbols("r theta", positive=True)
xp, yp = r_ * sp.cos(th_), r_ * sp.sin(th_)
fxy = x * y
dFdth = (fxy.diff(x) * sp.diff(xp, th_) + fxy.diff(y) * sp.diff(yp, th_)).subs({x: xp, y: yp})
check("7 step5 f = xy：∂F/∂θ = r² cos 2θ（直接 (r²/2) sin 2θ の微分と一致）", sp.simplify(dFdth - r_**2 * sp.cos(2 * th_)) == 0 and sp.simplify(sp.diff(r_**2 / 2 * sp.sin(2 * th_), th_) - r_**2 * sp.cos(2 * th_)) == 0)
fz = x * y / (x**2 + y**2)
check("7 深追い xy/(x²+y²)：軸の上で0、y = x の上で 1/2", fz.subs(y, 0) == 0 and fz.subs(x, 0) == 0 and sp.simplify(fz.subs(y, x)) == sp.Rational(1, 2))
rr7, HH7 = sp.symbols("r H", positive=True)
V7 = sp.pi * rr7**2 * HH7
check("7.1 ∂V/∂r = 2πrH → 60π、∂V/∂H = πr² → 9π、dV = 7.8π ≈ 24.5、実際 8.022π ≈ 25.2、差 0.222π", V7.diff(rr7).subs({rr7: 3, HH7: 10}) == 60 * sp.pi and V7.diff(HH7).subs({rr7: 3, HH7: 10}) == 9 * sp.pi and close(float(60 * 0.1 + 9 * 0.2), 7.8, 1e-12) and close(7.8 * math.pi, 24.5, 0.05) and close(3.1**2 * 10.2 - 90, 8.022, 1e-9) and close(8.022 * math.pi, 25.2, 0.05) and close(8.022 - 7.8, 0.222, 1e-9) and close(0.222 / 8.022, 0.028, 0.002))
m7, v7 = sp.symbols("m v", positive=True)
K7 = m7 * v7**2 / 2
check("7.2 dK/K = dm/m + 2dv/v、0.01 − 0.04 = −0.03、実際 1.01 × 0.98² ≈ 0.970", sp.simplify(K7.diff(m7) / K7 - 1 / m7) == 0 and sp.simplify(K7.diff(v7) / K7 - 2 / v7) == 0 and close(1.01 * 0.98**2, 0.970, 0.0005) and close(1.01 * 0.9604, 0.970004, 1e-9))
check("7.3(1) 速度 (0.4, −0.3) で dh/dt = 0（等高線の向き）", h6.diff(x).subs({x: 60, y: 40}) * sp.Rational(4, 10) + h6.diff(y).subs({x: 60, y: 40}) * sp.Rational(-3, 10) == 0)
k1, k2, R7, w7 = sp.symbols("k_1 k_2 R omega", positive=True)
U7 = (k1 * x**2 + k2 * y**2) / 2
xc, yc = R7 * sp.cos(w7 * tt_), R7 * sp.sin(w7 * tt_)
dU = (U7.diff(x) * xc.diff(tt_) + U7.diff(y) * yc.diff(tt_)).subs({x: xc, y: yc})
check("7.3(2) dU/dt = (k2 − k1)R²ω sin ωt cos ωt（直接の微分と一致）、k1 = k2 で0", sp.simplify(dU - (k2 - k1) * R7**2 * w7 * sp.sin(w7 * tt_) * sp.cos(w7 * tt_)) == 0 and sp.simplify(sp.diff(U7.subs({x: xc, y: yc}), tt_) - dU) == 0 and sp.simplify(dU.subs(k2, k1)) == 0)
f74 = x**2 - y**2
dFr = (f74.diff(x) * sp.diff(xp, r_) + f74.diff(y) * sp.diff(yp, r_)).subs({x: xp, y: yp})
dFt = (f74.diff(x) * sp.diff(xp, th_) + f74.diff(y) * sp.diff(yp, th_)).subs({x: xp, y: yp})
check("7.4 ∂F/∂r = 2r cos 2θ、∂F/∂θ = −2r² sin 2θ、F = r² cos 2θ", sp.simplify(dFr - 2 * r_ * sp.cos(2 * th_)) == 0 and sp.simplify(dFt + 2 * r_**2 * sp.sin(2 * th_)) == 0 and sp.simplify(f74.subs({x: xp, y: yp}) - r_**2 * sp.cos(2 * th_)) == 0)


# ── 第8節 ─────────────────────────────────────────
gh = (h6.diff(x), h6.diff(y))
g60 = (gh[0].subs({x: 60, y: 40}), gh[1].subs({x: 60, y: 40}))
check("8 例題 ∇h = (−0.002x, −0.004y)、(60,40) で (−0.12, −0.16)、∇h·(−0.3, −0.4) = 0.10", sp.expand(gh[0] + sp.Rational(2, 1000) * x) == 0 and sp.expand(gh[1] + sp.Rational(4, 1000) * y) == 0 and g60 == (sp.Rational(-12, 100), sp.Rational(-16, 100)) and g60[0] * sp.Rational(-3, 10) + g60[1] * sp.Rational(-4, 10) == sp.Rational(1, 10))
mag60 = sp.sqrt(g60[0]**2 + g60[1]**2)
check("8 例題 |∇h| = √0.04 = 0.20、向き (−0.6, −0.8)、直交 (0.8, −0.6)、0.5 × 0.20 = 0.10", mag60 == sp.Rational(1, 5) and (g60[0] / mag60, g60[1] / mag60) == (sp.Rational(-3, 5), sp.Rational(-4, 5)) and g60[0] * sp.Rational(4, 5) + g60[1] * sp.Rational(-3, 5) == 0 and sp.Rational(1, 2) * mag60 == sp.Rational(1, 10))
check("8 誤解 ∇h·(3, 4) = −1.0、∇h·(0.6, 0.8) = −0.20", g60[0] * 3 + g60[1] * 4 == -1 and g60[0] * sp.Rational(3, 5) + g60[1] * sp.Rational(4, 5) == sp.Rational(-1, 5))
# 方向微分の定義（極限）＝ ∇f·û を数値で（f = x²y + yz³、点 (1,2,1)、û = (2,1,−2)/3）
f81 = x**2 * y + y * z**3
u81 = (2 / 3, 1 / 3, -2 / 3)
fn81 = sp.lambdify((x, y, z), f81)
lim81 = (fn81(1 + 1e-6 * u81[0], 2 + 1e-6 * u81[1], 1 + 1e-6 * u81[2]) - fn81(1, 2, 1)) / 1e-6
gr81 = [f81.diff(v).subs({x: 1, y: 2, z: 1}) for v in (x, y, z)]
check("8.1 ∇f = (2xy, x² + z³, 3yz²) → (4, 2, 6)、方向微分 −2/3（極限の定義とも一致）", sp.expand(f81.diff(x) - 2 * x * y) == 0 and sp.expand(f81.diff(y) - (x**2 + z**3)) == 0 and sp.expand(f81.diff(z) - 3 * y * z**2) == 0 and gr81 == [4, 2, 6] and sp.Rational(4 * 2 + 2 * 1 + 6 * (-2), 3) == sp.Rational(-2, 3) and close(lim81, -2 / 3, 1e-4))
check("8.1(3) |∇f| = √56 = 2√14 ≈ 7.48、向き (2, 1, 3)/√14", sp.sqrt(16 + 4 + 36) == 2 * sp.sqrt(14) and close(float(2 * sp.sqrt(14)), 7.48, 0.005) and all(sp.simplify(sp.Integer(a) / (2 * sp.sqrt(14)) - sp.Integer(b) / sp.sqrt(14)) == 0 for a, b in ((4, 2), (2, 1), (6, 3))))
g82 = (gh[0].subs({x: -50, y: 50}), gh[1].subs({x: -50, y: 50}))
check("8.2 ∇h(−50, 50) = (0.1, −0.2)、|∇h| = √0.05 ≈ 0.22、向き (1, −2)/√5 ≈ (0.45, −0.89)、等高線 (2, 1)/√5 ≈ (0.89, 0.45)", g82 == (sp.Rational(1, 10), sp.Rational(-2, 10)) and close(float(sp.sqrt(g82[0]**2 + g82[1]**2)), 0.224, 0.0005) and close(1 / 5**0.5, 0.45, 0.005) and close(2 / 5**0.5, 0.89, 0.005) and 2 * 1 + 1 * (-2) == 0)
check("8 図8.2 矢印の点は等高線の上か間：(100,−50)・(0,−86.6) は 85 m、(−100,0) は 90 m、(−60,70) は 86.6 m", h6.subs({x: 100, y: -50}) == 85 and close(float(h6.subs({x: 0, y: -86.6})), 85, 0.01) and h6.subs({x: -100, y: 0}) == 90 and close(float(h6.subs({x: -60, y: 70})), 86.6, 1e-9))
rr8 = sp.sqrt(x**2 + y**2 + z**2)
check("8 例題 ∇r = r/r（大きさ1）", all(sp.simplify(rr8.diff(v) - v / rr8) == 0 for v in (x, y, z)) and sp.simplify(sum((v / rr8) ** 2 for v in (x, y, z))) == 1)
check("8.3 ∇r² = 2r、∇(1/r) = −r/r³（大きさ 1/r²）", all(sp.simplify((rr8**2).diff(v) - 2 * v) == 0 for v in (x, y, z)) and all(sp.simplify((1 / rr8).diff(v) + v / rr8**3) == 0 for v in (x, y, z)) and sp.simplify(sp.sqrt(sum((v / rr8**3) ** 2 for v in (x, y, z))) - 1 / rr8**2) == 0)
rho_ = sp.symbols("rho", positive=True)
ok83 = True
for gexpr in (rho_**3, sp.sin(rho_), sp.exp(-rho_) / rho_):
    gp = sp.diff(gexpr, rho_)
    for v in (x, y, z):
        ok83 = ok83 and sp.simplify(gexpr.subs(rho_, rr8).diff(v) - gp.subs(rho_, rr8) * v / rr8) == 0
check("8.3(3) ∇g(r) = g'(r) r/r（g = r³、sin r、e^(−r)/r で）", ok83)
check("8.4 ∇f(1,2,2) = (2,4,4) = 2(1,2,2)、平面 x + 2y + 2z = 9", [(x**2 + y**2 + z**2).diff(v).subs({x: 1, y: 2, z: 2}) for v in (x, y, z)] == [2, 4, 4] and sp.expand((2 * (x - 1) + 4 * (y - 2) + 4 * (z - 2)) / 2 - (x + 2 * y + 2 * z - 9)) == 0)
check("8 深追い ∇(mgz) = (0, 0, mg)", [(m7 * 9.8 * z).diff(v) for v in (x, y, z)] == [0, 0, 9.8 * m7])

# ── 第9節 ─────────────────────────────────────────
R9 = sp.symbols("R", positive=True)
rc = sp.Matrix([R9 * sp.cos(tt_), R9 * sp.sin(tt_), 0])
check("9 円 r' は r と直交", sp.simplify(rc.dot(rc.diff(tt_))) == 0)
Fr = lambda X, Y: sp.Matrix([-Y, X, 0])
W1 = sp.integrate(Fr(rc[0], rc[1]).dot(rc.diff(tt_)), (tt_, 0, sp.pi / 2))
rs = sp.Matrix([R9 * (1 - tt_), R9 * tt_, 0])
W2 = sp.integrate(Fr(rs[0], rs[1]).dot(rs.diff(tt_)), (tt_, 0, 1))
check("9 例題 回る力：円弧 πR²/2 ≈ 1.57R²、線分 R²", sp.simplify(W1 - sp.pi * R9**2 / 2) == 0 and sp.simplify(W2 - R9**2) == 0 and close(math.pi / 2, 1.57, 0.005))
sv = sp.symbols("s", real=True)
rc2 = sp.Matrix([R9 * sp.cos(2 * sv), R9 * sp.sin(2 * sv), 0])
check("9 本文 パラメータを 2s にしても円弧の仕事は同じ πR²/2", sp.simplify(sp.integrate(Fr(rc2[0], rc2[1]).dot(rc2.diff(sv)), (sv, 0, sp.pi / 4)) - sp.pi * R9**2 / 2) == 0)
zf = sp.Function("z")
check("9 例題 重力の仕事 −mg(z(b) − z(a))、20 × 9.8 × 2.0 = 392 ≈ 3.9×10² J", sp.simplify(sp.integrate(-m7 * 9.8 * sp.diff(zf(tt_), tt_), (tt_, 0, 1)) - (-m7 * 9.8 * (zf(1) - zf(0)))) == 0 and close(20 * 9.8 * 2.0, 392, 1e-9))
r91 = sp.Matrix([1 + 2 * tt_, 4 * tt_, 2 - 2 * tt_])
r912 = sp.Matrix([3 * sp.cos(tt_), 3 * sp.sin(tt_), 0])
check("9.1 線分 (1 + 2t, 4t, 2 − 2t)、r' = (2, 4, −2)；半径3の円で r·r' = 0", r91.subs(tt_, 0) == sp.Matrix([1, 0, 2]) and r91.subs(tt_, 1) == sp.Matrix([3, 4, 0]) and r91.diff(tt_) == sp.Matrix([2, 4, -2]) and sp.simplify(r912.dot(r912.diff(tt_))) == 0)
F92 = lambda X, Y: sp.Matrix([2 * X * Y, X**2, 0])
ra, rb = sp.Matrix([tt_, tt_, 0]), sp.Matrix([tt_, tt_**2, 0])
check("9.2 どちらの道でも仕事は 1（被積分関数 3t²、4t³）", sp.integrate(F92(ra[0], ra[1]).dot(ra.diff(tt_)), (tt_, 0, 1)) == 1 and sp.integrate(F92(rb[0], rb[1]).dot(rb.diff(tt_)), (tt_, 0, 1)) == 1 and sp.expand(F92(ra[0], ra[1]).dot(ra.diff(tt_)) - 3 * tt_**2) == 0 and sp.expand(F92(rb[0], rb[1]).dot(rb.diff(tt_)) - 4 * tt_**3) == 0)
sv92 = sp.symbols("s", positive=True)
rs92 = sp.Matrix([sv92**2, sv92**2, 0])
check("9.2 (3) r(s) = (s², s², 0) でも被積分関数 6s⁵、仕事 1", sp.expand(F92(rs92[0], rs92[1]).dot(rs92.diff(sv92)) - 6 * sv92**5) == 0 and sp.integrate(F92(rs92[0], rs92[1]).dot(rs92.diff(sv92)), (sv92, 0, 1)) == 1)
r93 = sp.Matrix([2 * sp.cos(tt_), 2 * sp.sin(tt_), 0])
check("9.3 ∮(−y, x)·dr = 8π、∮(x, y)·dr = 0、逆向き −8π", sp.simplify(sp.integrate(Fr(r93[0], r93[1]).dot(r93.diff(tt_)), (tt_, 0, 2 * sp.pi)) - 8 * sp.pi) == 0 and sp.simplify(sp.integrate(sp.Matrix([r93[0], r93[1], 0]).dot(r93.diff(tt_)), (tt_, 0, 2 * sp.pi))) == 0 and sp.simplify(sp.integrate(Fr(r93[0], r93[1]).dot(r93.diff(tt_)), (tt_, 2 * sp.pi, 0)) + 8 * sp.pi) == 0)
check("9.4 長さ 5.0 m → −50 J、4.0 + 3.0 = 7.0 m → −70 J", close((4.0**2 + 3.0**2) ** 0.5, 5.0, 1e-12) and close(-10 * 5.0, -50, 1e-12) and close(-10 * 7.0, -70, 1e-12))


# ── 第10節 ────────────────────────────────────────
F10 = sp.Matrix([2 * x * y, x**2, 0])
tp = sp.symbols("tp", positive=True)
U10 = -sp.integrate((F10.subs({x: tp * x, y: tp * y, z: tp * z}).T * sp.Matrix([x, y, z]))[0], (tp, 0, 1))
check("10 step2 原点からの直線の線積分で U = −x²y（例題の力）", sp.expand(U10 + x**2 * y) == 0)
check("10 step3 −∇U が力に戻る（例題の力）", all(sp.expand(-U10.diff(v) - F10[i]) == 0 for i, v in enumerate((x, y, z))))
# 経路によらない：放物線の道でも U(A) − U(B)
pb = sp.Matrix([tt_, tt_**3, 0])
check("10 定理 F = −∇U なら仕事は U(A) − U(B)（例：(0,0)→(1,1) を y = x³ の道で 1）", sp.integrate((F10.subs({x: pb[0], y: pb[1], z: 0}).T * pb.diff(tt_))[0], (tt_, 0, 1)) == 1 and (U10.subs({x: 0, y: 0}) - U10.subs({x: 1, y: 1})) == 1)
g9 = 9.8
check("10 例題(1) −∇(mgz) = (0, 0, −mg)", [-(m7 * g9 * z).diff(v) for v in (x, y, z)] == [0, 0, -g9 * m7])
k10 = sp.symbols("k", positive=True)
check("10 例題(2) −∇(kr²/2) = −k r", all(sp.simplify(-(k10 * rr8**2 / 2).diff(v) + k10 * v) == 0 for v in (x, y, z)))
check("10 例題(3) −∇(−k/r) = −k r/r³（大きさ k/r²）", all(sp.simplify(-(-k10 / rr8).diff(v) + k10 * v / rr8**3) == 0 for v in (x, y, z)))
check("10 step4 回る力 (−y, x, 0)：∂F_x/∂y = −1、∂F_y/∂x = 1", sp.diff(-y, y) == -1 and sp.diff(x, x) == 1)
check("10 図10.2 矢印の点は U = 1.5 の線の上（±0.02 以内）、力 (−x, −2y)", all(abs((px**2 + 2 * py**2) / 2 - 1.5) < 0.02 for px, py in ((1.73, 0), (1.22, 0.866), (0, 1.22), (-1.22, 0.866), (-1.73, 0), (-1.22, -0.866), (0, -1.22), (1.22, -0.866))) and [-(sp.Rational(1, 2) * (x**2 + 2 * y**2)).diff(v) for v in (x, y)] == [-x, -2 * y])
def curl_ok(F):
    return sp.simplify(F[0].diff(y) - F[1].diff(x)) == 0 and sp.simplify(F[1].diff(z) - F[2].diff(y)) == 0 and sp.simplify(F[2].diff(x) - F[0].diff(z)) == 0
Fa, Fb, Fc = sp.Matrix([y * z, x * z, x * y]), sp.Matrix([x, x, 0]), sp.Matrix([2 * x * y + z, x**2, x])
check("10.1 (1) 満たす、(2) ∂F_x/∂y = 0 ≠ 1 で満たさない、(3) 満たす", curl_ok(Fa) and not curl_ok(Fb) and curl_ok(Fc))
Ua, Uc = -x * y * z, -x**2 * y - x * z
check("10.2 U = −xyz、U = −x²y − xz、−∇U が力；仕事 6 と 5", all(sp.expand(-Ua.diff(v) - Fa[i]) == 0 for i, v in enumerate((x, y, z))) and all(sp.expand(-Uc.diff(v) - Fc[i]) == 0 for i, v in enumerate((x, y, z))) and -Ua.subs({x: 1, y: 2, z: 3}) == 6 and -Uc.subs({x: 1, y: 2, z: 3}) == 5)
tl = sp.symbols("t_l", positive=True)
Fline = Fa.subs({x: tl * x, y: tl * y, z: tl * z}, simultaneous=True)
check("10.2 (1) 線分 (tx, ty, tz) に沿った線積分：被積分関数 3t²xyz、U = −xyz", sp.expand(Fline.dot(sp.Matrix([x, y, z])) - 3 * tl**2 * x * y * z) == 0 and sp.expand(-sp.integrate(Fline.dot(sp.Matrix([x, y, z])), (tl, 0, 1)) - Ua) == 0)
R10 = sp.symbols("R", positive=True)
check("10.3 仕事 −k/(2R) − (−k/R) = k/(2R) > 0", sp.simplify(-k10 / (2 * R10) - (-k10 / R10) - k10 / (2 * R10)) == 0)
def square_loop(F):
    tot = 0
    tot += sp.integrate(F[0].subs({y: 0}), (x, 0, 1))
    tot += sp.integrate(F[1].subs({x: 1}), (y, 0, 1))
    tot += sp.integrate(F[0].subs({y: 1}), (x, 1, 0))
    tot += sp.integrate(F[1].subs({x: 0}), (y, 1, 0))
    return sp.simplify(tot)
check("10.4 正方形1周：(2xy, x², 0) で 0、(−y, x, 0) で 2", square_loop([2 * x * y, x**2]) == 0 and square_loop([-y, x]) == 2)
Fh = sp.Matrix([-y / (x**2 + y**2), x / (x**2 + y**2), 0])
cc = sp.Matrix([sp.cos(tt_), sp.sin(tt_), 0])
check("10 深追い (−y, x, 0)/(x² + y²)：∂F_x/∂y = ∂F_y/∂x、単位円1周で 2π", sp.simplify(Fh[0].diff(y) - Fh[1].diff(x)) == 0 and sp.simplify(sp.integrate(sp.simplify((Fh.subs({x: cc[0], y: cc[1]}).T * cc.diff(tt_))[0]), (tt_, 0, 2 * sp.pi)) - 2 * sp.pi) == 0)


# ── 第11節 ────────────────────────────────────────
vx_, vy_, vz_ = [sp.Function(n)(tt_) for n in ("v_x", "v_y", "v_z")]
K11 = m7 * (vx_**2 + vy_**2 + vz_**2) / 2
check("11 step1 dK/dt = m v·dv/dt", sp.simplify(K11.diff(tt_) - m7 * (vx_ * vx_.diff(tt_) + vy_ * vy_.diff(tt_) + vz_ * vz_.diff(tt_))) == 0)
# step2：保存力の例（U = kr²/2、楕円軌道）で E が一定
A11, B11 = sp.symbols("A B", positive=True)
w11 = sp.sqrt(k10 / m7)
r11 = sp.Matrix([A11 * sp.cos(w11 * tt_), B11 * sp.sin(w11 * tt_), 0])
v11 = r11.diff(tt_)
E11 = m7 * v11.dot(v11) / 2 + k10 * r11.dot(r11) / 2
check("11.3 (A cos ωt, B sin ωt) は m r'' = −k r の解、E = k(A² + B²)/2 で一定", sp.simplify(m7 * r11.diff(tt_, 2) + k10 * r11) == sp.zeros(3, 1) and sp.simplify(E11 - k10 * (A11**2 + B11**2) / 2) == 0)
K11 = m7 * dot(r11.diff(tt_), r11.diff(tt_)) / 2
FV11 = dot(-k10 * r11, r11.diff(tt_))
w11 = sp.sqrt(k10 / m7)
check("11.3 (3) dK/dt = F·v（k = mω²）、t = 0〜π/(2ω) の仕事 = k(A² − B²)/2", sp.simplify((K11.diff(tt_) - FV11).subs(k10, m7 * w11**2)) == 0 and sp.simplify(sp.integrate(FV11, (tt_, 0, sp.pi / (2 * w11))) - k10 * (A11**2 - B11**2) / 2) == 0)
check("11 確かめ 等速円運動では F·v = 0（中心向きの力と接線の速度）", sp.simplify((-r11.subs(B11, A11)).dot(r11.subs(B11, A11).diff(tt_))) == 0)
check("11 例題 投げたボール：h = 10 m で √(400 − 196) = √204 ≈ 14 m/s、成分でも v² = v0² − 2gh", close((400 - 196) ** 0.5, 14.28, 0.01) and sp.simplify((v0 * sp.cos(al)) ** 2 + (v0 * sp.sin(al)) ** 2 - 2 * g * X - (v0**2 - 2 * g * X)) == 0)
check("11 例題 振り子：ℓ(1 − cos60°) = 0.50 m、v = √9.8 ≈ 3.1 m/s", close(1.0 * (1 - math.cos(math.radians(60))), 0.50, 1e-12) and close(9.8**0.5, 3.13, 0.005))
check("11.1 √394 ≈ 19.8 ≈ 20 m/s、H = (100 − 75)/19.6 ≈ 1.3 m（= v0² sin²30°/2g）", close(394**0.5, 19.85, 0.01) and close((10 * math.cos(math.radians(30))) ** 2, 75, 1e-9) and close(25 / 19.6, 1.28, 0.005) and close(100 * 0.25 / 19.6, 25 / 19.6, 1e-12))
check("11.2 v = √15.68 ≈ 4.0 m/s、T = 3mg ≈ 5.9 N", close(15.68**0.5, 3.96, 0.005) and close(3 * 0.20 * 9.8, 5.88, 1e-9))
check("11.4 √29.4 ≈ 5.4 m/s、失われたエネルギー 29.4 − 16 = 13.4 ≈ 13 J", close(29.4**0.5, 5.42, 0.005) and close(2.0 * 9.8 * 1.5, 29.4, 1e-9) and close(0.5 * 2.0 * 16, 16, 1e-12) and close(29.4 - 16, 13.4, 1e-9))


# ── 入口テスト ──────────────────────────────────────
tau4 = sp.symbols("tau", positive=True)
check("入口1 (x² sin x)'、(√(1+x²))' = x/√(1+x²)、(e^(−t/τ))' = −e^(−t/τ)/τ", sp.simplify(sp.diff(x**2 * sp.sin(x), x) - (2 * x * sp.sin(x) + x**2 * sp.cos(x))) == 0 and sp.simplify(sp.diff(sp.sqrt(1 + x**2), x) - x / sp.sqrt(1 + x**2)) == 0 and sp.simplify(sp.diff(sp.exp(-tt_ / tau4), tt_) + sp.exp(-tt_ / tau4) / tau4) == 0)
check("入口2(2) U = x²（x = 0 が基準）、−U' = −2x = F、U(1) − U(3) = −8", sp.integrate(-(-2 * x), (x, 0, x)) == x**2 and -sp.diff(x**2, x) == -2 * x and (1 - 9) == -8)
check("入口2 ∫₀¹ x√(1+x²) = (2√2 − 1)/3 ≈ 0.609、∫₁³ (−2x) dx = −8", sp.simplify(sp.integrate(x * sp.sqrt(1 + x**2), (x, 0, 1)) - (2 * sp.sqrt(2) - 1) / 3) == 0 and close(float((2 * sp.sqrt(2) - 1) / 3), 0.609, 0.0005) and sp.integrate(-2 * x, (x, 1, 3)) == -8)
check("入口3 |(3,4)| = 5、c² = 13（c ≈ 3.6）、面積 3√3 ≈ 5.2、合力 5.0 N・tan θ = 4/3（≈ 53°）", sp.sqrt(9 + 16) == 5 and 9 + 16 - 2 * 3 * 4 * sp.cos(sp.pi / 3) == 13 and close(13**0.5, 3.6, 0.01) and sp.simplify(sp.Rational(1, 2) * 3 * 4 * sp.sin(sp.pi / 3) - 3 * sp.sqrt(3)) == 0 and close(3 * 3**0.5, 5.2, 0.01) and close(math.degrees(math.atan(4 / 3)), 53, 0.2))
check("入口4 2.01³ ≈ 8.12（真値 8.120601）、体積は約 3%", close(8 + 12 * 0.01, 8.12, 1e-12) and close(2.01**3, 8.120601, 1e-9) and close(1.01**3 - 1, 0.0303, 0.0001))
zz5 = sp.Rational(49, 5) * tt_ - sp.Rational(49, 10) * tt_**2
check("入口5 v = 9.8 − 9.8t、z = 9.8t − 4.9t²、最高点 4.9 m（エネルギーでも 4.9 m）、v0 e^(−t/τ) は mv' = −bv", sp.diff(zz5, tt_).subs(tt_, 1) == 0 and zz5.subs(tt_, 1) == sp.Rational(49, 10) and close(9.8**2 / (2 * 9.8), 4.9, 1e-12) and sp.simplify(m7 * sp.diff(v0 * sp.exp(-tt_ / tau4), tt_) + (m7 / tau4) * v0 * sp.exp(-tt_ / tau4)) == 0)

# ── 到達テスト ──────────────────────────────────────
A_ = sp.Matrix([2, -1, 2]); B_ = sp.Matrix([0, 3, 4]); C_ = sp.Matrix([1, 0, 1])
check("到達1(1) A = Q − P = (2,−1,2)、A + B、2A − B、|A| = √(√5² + 2²) = 3、単位ベクトル", sp.Matrix([3, -1, 5]) - sp.Matrix([1, 0, 3]) == A_ and A_ + B_ == sp.Matrix([2, 2, 6]) and 2 * A_ - B_ == sp.Matrix([4, -5, 0]) and sp.sqrt(5 + 4) == 3 and A_.norm() == 3 and A_ / 3 == sp.Matrix([sp.Rational(2, 3), sp.Rational(-1, 3), sp.Rational(2, 3)]))
par = (A_.dot(B_) / A_.dot(A_)) * A_
check("到達1(2) A·B = 5、|B| = 5、cos θ = 1/3、平行 (10,−5,10)/9、垂直 (−10,32,26)/9", A_.dot(B_) == 5 and B_.norm() == 5 and sp.Rational(1, 3) == A_.dot(B_) / (A_.norm() * B_.norm()) and par == sp.Matrix([10, -5, 10]) / 9 and B_ - par == sp.Matrix([-10, 32, 26]) / 9 and A_.dot(B_ - par) == 0)
check("到達1(3) |B − A|² = |A|² + |B|² − 2A·B（成分で）", sp.expand(sum((sp.Symbol(f"b{i}") - sp.Symbol(f"a{i}")) ** 2 for i in range(3)) - (sum(sp.Symbol(f"a{i}") ** 2 for i in range(3)) + sum(sp.Symbol(f"b{i}") ** 2 for i in range(3)) - 2 * sum(sp.Symbol(f"a{i}") * sp.Symbol(f"b{i}") for i in range(3)))) == 0)
F1_, F2_ = sp.Matrix([3, 0, 4]), sp.Matrix([-1, 2, -2])
check("到達1(4) 合力 (2,2,2)、仕事 6 J、つり合う力 (−2,−2,−2)", F1_ + F2_ == sp.Matrix([2, 2, 2]) and (F1_ + F2_).dot(A_) == 6 and -(F1_ + F2_) == sp.Matrix([-2, -2, -2]))
AxB = A_.cross(B_)
check("到達2(1)(2) A × B = (−10,−8,6)、A・B と直交、|A × B| = 10√2、三角形 5√2 ≈ 7.1", AxB == sp.Matrix([-10, -8, 6]) and AxB.dot(A_) == 0 and AxB.dot(B_) == 0 and AxB.norm() == 10 * sp.sqrt(2) and close(5 * 2**0.5, 7.1, 0.05))
check("到達2(3) B × C = (3,4,−3)、A·(B × C) = −4（体積 4）、A × (B × C) = (−5,12,11) = 4B − 5C、A·C = 4", B_.cross(C_) == sp.Matrix([3, 4, -3]) and A_.dot(B_.cross(C_)) == -4 and A_.cross(B_.cross(C_)) == sp.Matrix([-5, 12, 11]) and A_.dot(C_) == 4 and B_ * A_.dot(C_) - C_ * A_.dot(B_) == sp.Matrix([-5, 12, 11]))
r3_ = sp.Matrix([2 * sp.cos(3 * tt_), 2 * sp.sin(3 * tt_), 0])
v3_ = r3_.diff(tt_); a3_ = v3_.diff(tt_)
check("到達3(1) v = (−6 sin3t, 6 cos3t, 0)、速さ 6、v ⟂ r、a = −9r、|a| = 18 = v²/R、ω = 3", sp.simplify(v3_ - sp.Matrix([-6 * sp.sin(3 * tt_), 6 * sp.cos(3 * tt_), 0])) == sp.zeros(3, 1) and sp.simplify(v3_.dot(v3_)) == 36 and sp.simplify(v3_.dot(r3_)) == 0 and sp.simplify(a3_ + 9 * r3_) == sp.zeros(3, 1) and sp.Rational(36, 2) == 18)
check("到達3(3) r = (t, t², 0) の t = 1 の速度 (1, 2, 0)、y = x² の傾き 2", sp.Matrix([tt_, tt_**2, 0]).diff(tt_).subs(tt_, 1) == sp.Matrix([1, 2, 0]) and sp.diff(x**2, x).subs(x, 1) == 2)
gq4 = sp.symbols("g", positive=True)
xx4 = v0 * sp.cos(al) * tt_; zz4 = v0 * sp.sin(al) * tt_ - gq4 * tt_**2 / 2
check("到達4(1) 軌道 z = x tan α − g x²/(2 v0² cos²α)", sp.simplify(zz4 - (xx4 * sp.tan(al) - gq4 * xx4**2 / (2 * v0**2 * sp.cos(al)**2))) == 0)
check("到達4(2) H = 14²·0.25/19.6 = 2.5 m、R = 196 sin60°/9.8 ≈ 17 m", close(196 * 0.25 / 19.6, 2.5, 1e-12) and close(196 * math.sin(math.radians(60)) / 9.8, 17.3, 0.05))
xd4 = v0 * sp.cos(al) * tau4 * (1 - sp.exp(-tt_ / tau4))
check("到達4(3) v_x = v0 cos α e^(−t/τ)、x = v0τ cos α (1 − e^(−t/τ)) < v0τ cos α、τ → ∞ で v0 cos α t", sp.simplify(sp.diff(xd4, tt_) - v0 * sp.cos(al) * sp.exp(-tt_ / tau4)) == 0 and sp.limit(xd4, tt_, sp.oo) == v0 * sp.cos(al) * tau4 and sp.limit(xd4, tau4, sp.oo) == v0 * sp.cos(al) * tt_)
f5 = x**2 * y + y**3
check("到達5(1)(2) f_x = 2xy → 4、f_y = x² + 3y² → 13、f(x,2) = 2x² + 8、等高線 = 10、f_xx = 2y、f_yy = 6y、混合 2x", f5.diff(x).subs({x: 1, y: 2}) == 4 and f5.diff(y).subs({x: 1, y: 2}) == 13 and sp.expand(f5.subs(y, 2) - (2 * x**2 + 8)) == 0 and f5.subs({x: 1, y: 2}) == 10 and f5.diff(x, 2) == 2 * y and f5.diff(y, 2) == 6 * y and f5.diff(x).diff(y) == 2 * x and f5.diff(y).diff(x) == 2 * x)
check("到達5(3) 近似 9.69、真値 ≈ 9.6950、差 ≈ 0.005", close(10 + 4 * 0.02 + 13 * (-0.03), 9.69, 1e-12) and close(float(f5.subs({x: 1.02, y: 1.97})), 9.69496, 1e-5) and close(float(f5.subs({x: 1.02, y: 1.97})) - 9.69, 0.005, 0.0002))
ell5, g5 = sp.symbols("ell g", positive=True)
T5 = 2 * sp.pi * sp.sqrt(ell5 / g5)
check("到達5(4) dT/T = dℓ/(2ℓ) − dg/(2g) = 0.01 − 0.005 = 0.005（ℓ の項 +1%、g の項 −0.5%）", sp.simplify(T5.diff(ell5) - T5 / (2 * ell5)) == 0 and sp.simplify(T5.diff(g5) + T5 / (2 * g5)) == 0 and close(0.5 * 0.02 - 0.5 * 0.01, 0.005, 1e-12) and close(0.5 * 0.02, 0.01, 1e-12) and close(-0.5 * 0.01, -0.005, 1e-12))
ch5 = (f5.diff(x) * sp.diff(sp.cos(tt_), tt_) + f5.diff(y) * sp.diff(sp.sin(tt_), tt_)).subs({x: sp.cos(tt_), y: sp.sin(tt_)})
check("到達5(5) 連鎖律で cos t、直接 f(cos t, sin t) = sin t", sp.simplify(ch5 - sp.cos(tt_)) == 0 and sp.simplify(f5.subs({x: sp.cos(tt_), y: sp.sin(tt_)}) - sp.sin(tt_)) == 0)
T6 = 20 + x**2 - 2 * y**2 + y * z
gT = sp.Matrix([T6.diff(v) for v in (x, y, z)]).subs({x: 1, y: 1, z: 2})
check("到達6 ∇T(1,1,2) = (2,−2,1)、|∇T| = 3、dT = −0.01、方向微分 4/3、急な向き (2,−2,1)/3、(1,1,0) は直交", gT == sp.Matrix([2, -2, 1]) and gT.norm() == 3 and close(float(gT.dot(sp.Matrix([0.01, 0.02, 0.01]))), -0.01, 1e-12) and gT.dot(sp.Matrix([2, 1, 2])) / 3 == sp.Rational(4, 3) and gT.dot(sp.Matrix([1, 1, 0])) == 0)
F7 = sp.Matrix([2 * x * z + y, x, x**2])
r7 = sp.Matrix([tt_, tt_, tt_])
U7 = -x**2 * z - x * y
check("到達7(1)(2) 線分で 3t² + 2t → 2、条件3つ、U = −x²z − xy、−∇U = F、U(O) − U(P) = 2", sp.integrate(F7.subs({x: tt_, y: tt_, z: tt_}).dot(r7.diff(tt_)), (tt_, 0, 1)) == 2 and sp.expand(F7.subs({x: tt_, y: tt_, z: tt_}).dot(r7.diff(tt_)) - (3 * tt_**2 + 2 * tt_)) == 0 and curl_ok(F7) and all(sp.expand(-U7.diff(v) - F7[i]) == 0 for i, v in enumerate((x, y, z))) and -U7.subs({x: 1, y: 1, z: 1}) == 2)
ss7 = sp.symbols("s", positive=True)
r7s = sp.Matrix([ss7**2, ss7**2, ss7**2])
ig7s = sp.expand(F7.subs({x: ss7**2, y: ss7**2, z: ss7**2}).dot(r7s.diff(ss7)))
check("到達7(1) (s², s², s²) で 6s⁵ + 4s³ → 2", sp.expand(ig7s - (6 * ss7**5 + 4 * ss7**3)) == 0 and sp.integrate(ig7s, (ss7, 0, 1)) == 2)
def square2(F):
    return sp.integrate(F[0].subs({y: 0}), (x, 0, 2)) + sp.integrate(F[1].subs({x: 2}), (y, 0, 2)) + sp.integrate(F[0].subs({y: 2}), (x, 2, 0)) + sp.integrate(F[1].subs({x: 0}), (y, 2, 0))
check("到達7(3) 一辺2の正方形1周で (xy, x², 0) は 0 + 8 − 4 + 0 = 4、逆向き −4、∂G_x/∂y = x ≠ 2x = ∂G_y/∂x", square2([x * y, x**2]) == 4 and sp.integrate((x**2).subs(x, 2), (y, 0, 2)) == 8 and sp.integrate((x * y).subs(y, 2), (x, 2, 0)) == -4 and -square2([x * y, x**2]) == -4 and sp.diff(x * y, y) == x and sp.diff(x**2, x) == 2 * x)
check("到達8(2)(3) √(225 + 392) = √617 ≈ 25 m/s、√7.84 = 2.8 m/s（ℓ = 0.40 m）、T = mg + mv²/ℓ = 3mg ≈ 2.9 N", close((225 + 2 * 9.8 * 20) ** 0.5, 24.84, 0.01) and close((2 * 9.8 * 0.40) ** 0.5, 2.8, 1e-9) and close(0.10 * 9.8 + 0.10 * 7.84 / 0.40, 2.94, 1e-9) and close(3 * 0.10 * 9.8, 2.94, 1e-9))
tq8 = sp.symbols("t"); mq8 = sp.symbols("m", positive=True)
X8 = [sp.Function(n)(tq8) for n in ("X", "Y", "Z")]
U8 = sp.Function("U")
Ut8 = U8(*X8)
K8 = mq8 / 2 * sum(sp.diff(q, tq8)**2 for q in X8)
gradU8 = [sp.diff(U8(*sp.symbols("p0 p1 p2")), s_).subs(dict(zip(sp.symbols("p0 p1 p2"), X8))) for s_ in sp.symbols("p0 p1 p2")]
ma8 = {sp.diff(X8[i], tq8, 2): -gradU8[i] / mq8 for i in range(3)}
check("到達8(1) dK/dt = F·v、F = −∇U なら d(K + U)/dt = 0", sp.simplify(sp.diff(K8, tq8) - sum(mq8 * sp.diff(X8[i], tq8, 2) * sp.diff(X8[i], tq8) for i in range(3))) == 0 and sp.simplify((sp.diff(K8, tq8) + sp.diff(Ut8, tq8)).subs(ma8)) == 0)


# ── 審査で足した問いの検算（第2・5節）──────────────
thq = sp.symbols("theta_q")
Aq, Bq = sp.symbols("A_q B_q", positive=True)
check("2.4(2) はさむ角 π − θ の余弦定理：|A+B|² = A² + B² + 2AB cos θ", sp.simplify((Aq**2 + Bq**2 - 2 * Aq * Bq * sp.cos(sp.pi - thq)) - (Aq**2 + Bq**2 + 2 * Aq * Bq * sp.cos(thq))) == 0)
tq = sp.symbols("t_q", positive=True); xq = sp.symbols("x_q")
check("5.3(1) x = 10t、z = −4.9t²、軌道 z = −0.049x²", sp.simplify((-sp.Rational(49, 10) * tq**2).subs(tq, xq / 10) + sp.Rational(49, 1000) * xq**2) == 0)
v0q, alq, tauq, gq = sp.symbols("v_0 alpha tau g", positive=True)
vtq = gq * tauq
vxq = v0q * sp.cos(alq) * sp.exp(-tq / tauq); vzq = (v0q * sp.sin(alq) + vtq) * sp.exp(-tq / tauq) - vtq
check("5.4(1) v_x、v_z は v' = −v/τ、v_z' = −g − v_z/τ を満たし、t = 0 で v0 cos α、v0 sin α", sp.simplify(vxq.diff(tq) + vxq / tauq) == 0 and sp.simplify(vzq.diff(tq) + gq + vzq / tauq) == 0 and sp.simplify(vxq.subs(tq, 0) - v0q * sp.cos(alq)) == 0 and sp.simplify(vzq.subs(tq, 0) - v0q * sp.sin(alq)) == 0)
uq = sp.symbols("u_q", positive=True)
tstar = tauq * sp.log(1 + v0q * sp.sin(alq) / vtq)
check("5.4(3) v_z = 0 の時刻 τ ln(1 + v0 sin α/v_t)、u ≪ 1 で τu = v0 sin α/g", sp.simplify(vzq.subs(tq, tstar)) == 0 and sp.series(sp.log(1 + uq), uq, 0, 2).removeO() == uq and sp.simplify(tauq * v0q * sp.sin(alq) / vtq - v0q * sp.sin(alq) / gq) == 0)


# ── 審査で足した問いの検算（第7・8節）──────────────
rq, Hq, drq, dHq = sp.symbols("r_q H_q Dr_q DH_q", positive=True)
exact = sp.pi * ((rq + drq)**2 * (Hq + dHq) - rq**2 * Hq)
check("7.1(2) 実際の増加 = π(2rHΔr + r²ΔH + H(Δr)² + 2rΔrΔH + (Δr)²ΔH)、差 0.222π（約3%）", sp.expand(exact - sp.pi * (2 * rq * Hq * drq + rq**2 * dHq + Hq * drq**2 + 2 * rq * drq * dHq + drq**2 * dHq)) == 0 and close(10 * 0.01 + 2 * 3 * 0.1 * 0.2 + 0.01 * 0.2, 0.222, 1e-12) and abs(0.222 / 8.022 - 0.03) < 0.005)
xh, yh = sp.symbols("x_h y_h")
hh8 = 100 - sp.Rational(1, 1000) * xh**2 - sp.Rational(2, 1000) * yh**2
gh = [sp.diff(hh8, xh).subs({xh: -50, yh: 50}), sp.diff(hh8, yh).subs({xh: -50, yh: 50})]
check("8.2(3) ∇h = (0.1, −0.2)、∇h·(0.3, −0.4) = 0.11 m/s", gh == [sp.Rational(1, 10), sp.Rational(-1, 5)] and gh[0] * sp.Rational(3, 10) + gh[1] * sp.Rational(-2, 5) == sp.Rational(11, 100))


# ── 審査で足した問いの検算（第3・4節）──────────────
check("3.2(2) (1,3,0)×(2,1,0) = (0,0,−5)：右ねじは z の負の向き", cross(sp.Matrix([1, 3, 0]), sp.Matrix([2, 1, 0])) == sp.Matrix([0, 0, -5]))
tq4 = sp.symbols("t_4", real=True)
r41 = sp.Matrix([2 * tq4, tq4**2 - 1, 3]); v41 = r41.diff(tq4)
xq4 = sp.symbols("x_4", real=True)
check("4.1(3) 軌道 y = x²/4 − 1、t = 1 で速度 (2, 2, 0)、接線の傾き x/2 = 1 = 2/2", sp.simplify((r41[0]**2 / 4 - 1) - r41[1]) == 0 and v41.subs(tq4, 1) == sp.Matrix([2, 2, 0]) and sp.diff(xq4**2 / 4 - 1, xq4).subs(xq4, 2) == 1)

print("すべて OK" if ok_all else "NG があります")
