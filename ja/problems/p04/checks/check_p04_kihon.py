#!/usr/bin/env python3
"""問題集 第4巻「空間へ」基本1〜11 の検算（甲）。
問題文・解説・確かめ・よくある誤り・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と数値（数値積分、差分、
微分方程式を細かく追う計算）で確かめる。書式は本編 volumes/v01/checks/check_v01.py と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p04/checks/check_p04_kihon.py"""
import itertools
import math
import re
import sys
from decimal import ROUND_HALF_UP, Decimal
from pathlib import Path

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq

HERE = Path(__file__).resolve().parent.parent
ok_all = True
G = 9.8


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(sp.sympify(a) - sp.sympify(b))) == 0


def close(a, b, tol=1e-9):
    return bool(np.all(np.abs(np.asarray(a, float) - np.asarray(b, float)) <= tol * np.maximum(1.0, np.abs(np.asarray(b, float)))))


def shown(exact, text):
    """解説に書いた丸めた値 text（文字列）が、丸める前の値 exact を同じけた数で四捨五入したものか"""
    v = Decimal(str(sp.N(sp.sympify(exact), 30)))
    return v.quantize(Decimal(text), rounding=ROUND_HALF_UP) == Decimal(text)


def src(name):
    return (HERE / name).read_text()


t = sp.symbols("t", real=True)

# ── 基本1　横風の中を往復するドローン ─────────────────────────
u, D = 13.0, 600.0
w1 = np.array([0.0, -5.0])
for nm, sgn in (("行き", 1), ("帰り", -1)):
    # 機首の角を数値で解いて（V の y 成分 = 0、x 成分の符号が sgn）、成分の答えと比べる
    th = brentq(lambda a: (u * math.sin(a) + w1[1]), -1.2, 1.2)
    uu = np.array([sgn * u * math.cos(th), u * math.sin(th)])
    check(f"基本1(1) {nm}：u = ({sgn * 12}, 5.0)、V = ({sgn * 12}, 0) m/s、50 s", close(uu, [sgn * 12, 5.0]) and close(uu + w1, [sgn * 12, 0]) and close(D / abs((uu + w1)[0]), 50))
check("基本1(1) 往復 100 s", close(2 * D / 12, 100))
go, back = D / (13 + 5), D / (13 - 5)
check("基本1(2) V = 18、−8.0 m/s、33.3 s、75 s、往復 108 s", shown(go, "33.3") and close(back, 75) and shown(go + back, "108"))
check("基本1(2) 書いた和 33.3 + 75 も 108 に丸まる", shown(33.3 + 75, "108"))
check("基本1(2) 風なし 1200/13 ≈ 92.3 s、差は約 16 s", shown(1200 / 13, "92.3") and shown(go + back - 1200 / 13, "16"))
check("基本1(3) 5.0 × 33.3 ≈ 167 m、5.0 × 75 = 375 m、差 208 m", shown(5 * go, "167") and close(5 * back, 375) and shown(5 * back - 5 * go, "208"))
check("基本1(3) 余分の 208 m を 13 m/s で飛ぶ時間 = (2) の差（文字でもちょうど一致）", shown((5 * back - 5 * go) / 13, "16") and close((5 * back - 5 * go) / 13, go + back - 1200 / 13))
U_, W_, D_ = sp.symbols("u w D", positive=True)
Tc = 2 * D_ / sp.sqrt(U_**2 - W_**2)
Tp = D_ / (U_ + W_) + D_ / (U_ - W_)
check("基本1 確かめ（極限）(2) の式 = 2Du/(u² − w²)、w = 0 でどちらも 2D/u", eq(Tp, 2 * D_ * U_ / (U_**2 - W_**2)) and eq(Tc.subs(W_, 0), 2 * D_ / U_) and eq(Tp.subs(W_, 0), 2 * D_ / U_))
check("基本1 確かめ（極限）w → u でどちらも限りなく長い", eq(sp.limit(1 / Tc.subs({U_: 13, D_: 600}), W_, 13, "-"), 0) and eq(sp.limit(1 / Tp.subs({U_: 13, D_: 600}), W_, 13, "-"), 0) and all(float(q.subs({U_: 13, D_: 600, W_: 12.9999})) > 2e4 for q in (Tc, Tp)))
check("基本1 確かめ（数値）比 u/√(u² − w²) = 13/12 ≈ 1.08、108/100 と合う", close((go + back) / 100, 13 / 12) and shown(sp.Rational(13, 12), "1.08"))
check("基本1 誤り1：機首を東に向けると、600/13 ≈ 46 s で南へ約 231 m 流される", shown(600 / 13, "46") and shown(5 * 600 / 13, "231"))
check("基本1 誤り2：√(13² + 5²) ≈ 13.9 m/s、往復 約 86 s で風なしの 92.3 s より短い", shown(math.sqrt(194), "13.9") and shown(1200 / math.sqrt(194), "86") and 1200 / math.sqrt(194) < 1200 / 13)

# ── 基本2　3枚の鏡で、来たほうへもどる光 ─────────────────────
ax, ay, az, n1, n2 = sp.symbols("a_x a_y a_z n_1 n_2", real=True)
A = sp.Matrix([ax, ay, az])
nn = sp.Matrix([sp.sin(n1) * sp.cos(n2), sp.sin(n1) * sp.sin(n2), sp.cos(n1)])  # 一般の単位ベクトル
b = A - 2 * A.dot(nn) * nn
check("基本2(1) b の n の向きの成分は −a・n、n に直交する部分は a と同じ", eq(b.dot(nn), -A.dot(nn)) and all(eq(c, 0) for c in (b - b.dot(nn) * nn) - (A - A.dot(nn) * nn)))
check("基本2(1) |b| = |a|", eq(b.dot(b), A.dot(A)))
E = [sp.eye(3).col(i) for i in range(3)]
ref = lambda v, n: v - 2 * v.dot(n) * n  # noqa: E731
check("基本2(2) x 軸に垂直な鏡：(−ax, ay, az)", ref(A, E[0]) == sp.Matrix([-ax, ay, az]))
check("基本2(2) 3枚に当たる順番6通りのどれでも −a", all((ref(ref(ref(A, p[0]), p[1]), p[2]) + A).norm() == 0 for p in itertools.permutations(E)))
a0 = sp.Matrix([2, 1, 2]) / 3
out = ref(ref(a0, E[0]), E[1])
check("基本2(3) 出ていく向き (−2, −1, 2)/3、cosθ = 1/9、θ ≈ 84°", out == sp.Matrix([-2, -1, 2]) / 3 and out.dot(-a0) == sp.Rational(1, 9) and shown(math.degrees(math.acos(1 / 9)), "84"))
check("基本2(3) 2枚でもどるのは az = 0 のときだけ", sp.solve(list(ref(ref(A, E[0]), E[1]) + A), az) == {az: 0})
check("基本2 確かめ：a・n = 0 なら b = a、a = −n なら b = n", all(eq(c, 0) for c in ref(sp.Matrix([1, 2, 0]), E[2]) - sp.Matrix([1, 2, 0])) and all(eq(c, 0) for c in ref(-nn, nn) - nn))
check("基本2 確かめ：z 軸に垂直な鏡にも当たると −a、cosθ = 1", ref(out, E[2]) == -a0 and ref(out, E[2]).dot(-a0) == 1)
bad = a0 - a0.dot(E[0]) * E[0]
check("基本2 誤り：2 を落とすと (0, 1, 2)/3、大きさ √5/3 ≈ 0.75", bad == sp.Matrix([0, 1, 2]) / 3 and eq(bad.norm(), sp.sqrt(5) / 3) and shown(sp.sqrt(5) / 3, "0.75"))
# 図1右の光の道：折り返す前の直線 P − s d の絶対値で、3枚に1回ずつ、鏡の範囲（0〜L）の中で当たる
m = re.search(r"let P = \(([^)]*)\)\s*\n\s*let d = \(([^)]*)\)", src("kihon02.typ"))
P, d = (np.array([float(q) for q in m[i].split(",")]) for i in (1, 2))
L2 = float(re.search(r"let L = ([\d.]+)", src("kihon02.typ"))[1])
hits = [np.abs(P - s * d) for s in sorted(P / d)]
check("基本2 図1：3回の当たる点が、どれも鏡の範囲の中で、1回に1枚だけ", all(max(h) < L2 and sum(h < 1e-9) == 1 for h in hits) and len({int(np.argmin(h)) for h in hits}) == 3)

# ── 基本3　三平方の定理の、面積版 ─────────────────────────────
a, bb, c = sp.symbols("a b c", positive=True)
PA, PB, PC = sp.Matrix([a, 0, 0]), sp.Matrix([0, bb, 0]), sp.Matrix([0, 0, c])
S = (PB - PA).cross(PC - PA) / 2
check("基本3(1) p × q = (bc, ca, ab)、S はその半分", 2 * S == sp.Matrix([bb * c, c * a, a * bb]))
ex3, ey3, ez3 = (sp.eye(3).col(i) for i in range(3))
check("基本3(1) p = −a ex + b ey、q = −a ex + c ez、分配した4つの項の和も (bc, ca, ab)", PB - PA == -a * ex3 + bb * ey3 and PC - PA == -a * ex3 + c * ez3 and a**2 * ex3.cross(ex3) - a * c * ex3.cross(ez3) - a * bb * ey3.cross(ex3) + bb * c * ey3.cross(ez3) == 2 * S)
check("基本3(1) ex × ex = 0、ex × ez = −ey、ey × ex = −ez、ey × ez = ex", ex3.cross(ex3) == sp.zeros(3, 1) and ex3.cross(ez3) == -ey3 and ey3.cross(ex3) == -ez3 and ey3.cross(ez3) == ex3)
check("基本3(1) 外向き：OA との内積 p×q・OA = abc > 0", eq((2 * S).dot(PA), a * bb * c))
# ヘロンの公式（別の道）で斜めの面の面積
e1, e2, e3 = (PB - PA).norm(), (PC - PA).norm(), (PC - PB).norm()
her = (2 * (e1**2 * e2**2 + e2**2 * e3**2 + e3**2 * e1**2) - (e1**4 + e2**4 + e3**4)) / 16
S1, S2, S3 = bb * c / 2, c * a / 2, a * bb / 2
check("基本3(2) S² = S1² + S2² + S3²（ヘロンの公式の面積とも一致）", eq(her, S1**2 + S2**2 + S3**2) and eq(S.dot(S), her))
h = PA.dot(S) / S.norm()
check("基本3(3) ア：h = abc/(2S)、B や C への矢印でとっても同じ", eq(h, a * bb * c / (2 * S.norm())) and eq(PB.dot(S), PA.dot(S)) and eq(PC.dot(S), PA.dot(S)))
check("基本3(3) イ：abc/6 = Sh/3 と一致、1/h² = 1/a² + 1/b² + 1/c²", eq(a * bb * c / 6, S.norm() * h / 3) and eq(1 / h**2, 1 / a**2 + 1 / bb**2 + 1 / c**2))
sb = {a: 2, bb: 3, c: 6}
check("基本3(3) S1, S2, S3 = 9, 6, 3、S = 3√14 ≈ 11.2 cm²、h = 36/(6√14) = 6/√14 ≈ 1.60 cm", [q.subs(sb) for q in (S1, S2, S3)] == [9, 6, 3] and eq(S.norm().subs(sb), 3 * sp.sqrt(14)) and eq(h.subs(sb), 6 / sp.sqrt(14)) and shown(3 * sp.sqrt(14), "11.2") and shown(6 / sp.sqrt(14), "1.60") and shown(sp.sqrt(14), "3.74"))
check("基本3(3) 与えた √14 ≈ 3.74 で計算しても 11.2、1.60", shown(3 * 3.74, "11.2") and shown(6 / 3.74, "1.60"))
hn = min(np.linalg.norm(np.array([2 * p, 3 * q, 6 * (1 - p - q)])) for p in np.linspace(0, 1, 401) for q in np.linspace(0, 1 - p, 201))
check("基本3(3) 数値：面の上の点までの距離の最小が 1.60 cm", abs(hn - 6 / math.sqrt(14)) < 1e-4)
check("基本3 確かめ（極限）c → ∞ で h → ab/√(a² + b²)", eq(sp.limit(h.subs({a: 2, bb: 3}), c, sp.oo), 6 / sp.sqrt(13)))
check("基本3 確かめ（数値）1/4 + 1/9 + 1/36 = 14/36、h² = 36/14", sp.Rational(1, 4) + sp.Rational(1, 9) + sp.Rational(1, 36) == sp.Rational(14, 36) and eq(h.subs(sb) ** 2, sp.Rational(36, 14)))
Sx2 = 6 * sp.sqrt(14)
check("基本3 誤り1：外積の大きさ 6√14 ≈ 22.4、（イ）の h は約 0.80（半分）、（ア）の h は変わらない", shown(Sx2, "22.4") and shown(36 / (2 * Sx2), "0.80") and eq(PA.dot(2 * S) / (2 * S).norm(), h))
check("基本3 誤り2：足すと 18 cm²。a = b = c では (√3/2)a² ≈ 0.87a²、足し算は 1.5a²", 9 + 6 + 3 == 18 and eq(S.norm().subs({bb: a, c: a}), sp.sqrt(3) / 2 * a**2) and shown(sp.sqrt(3) / 2, "0.87") and eq((S1 + S2 + S3).subs({bb: a, c: a}), sp.Rational(3, 2) * a**2) and eq(e1.subs(bb, a), sp.sqrt(2) * a))

# ── 基本4　速さを変える加速度、向きを変える加速度 ───────────────
r = sp.Matrix([t**3 / 3 - t, t**2, 0])
v, acc = r.diff(t), r.diff(t, 2)
sp_ = t**2 + 1
check("基本4(1) v = (t² − 1, 2t, 0)、a = (2t, 2, 0)、|v|² = (t² + 1)²", v == sp.Matrix([t**2 - 1, 2 * t, 0]) and acc == sp.Matrix([2 * t, 2, 0]) and eq(v.dot(v), sp_**2))
check("基本4(2) a・v = 2t(t² + 1)、a・v̂ = 2t = d|v|/dt", eq(acc.dot(v), 2 * t * sp_) and eq(acc.dot(v) / sp_, sp.diff(sp_, t)))
fx, fy, fz = (sp.Function(q)(t) for q in ("x", "y", "z"))
R = sp.Matrix([fx, fy, fz])
sg = sp.sqrt(R.diff(t).dot(R.diff(t)))
check("基本4(2) 一般：d|v|/dt = a・v/|v|（3次元の任意の運動）", eq(sp.diff(sg, t), R.diff(t, 2).dot(R.diff(t)) / sg))
perp = sp.simplify(acc - 2 * t * v / sp_)
check("基本4(2) 直交する部分の大きさ：|a|² − (2t)² = 4、いつも 2", eq(acc.dot(acc) - (2 * t) ** 2, 4) and eq(perp.dot(perp), 4) and eq(perp.dot(v), 0))
pts = {-2: (sp.Rational(-2, 3), 4), -1: (sp.Rational(2, 3), 1), 0: (0, 0), 1: (sp.Rational(-2, 3), 1), 2: (sp.Rational(2, 3), 4)}
check("基本4(3) 5つの時刻の位置", all(r.subs(t, k) == sp.Matrix([*p, 0]) for k, p in pts.items()))
check("基本4(3) 矢印：t = 0 で v = (−1, 0)、a = (0, 2)、t = 1 で v = (0, 2)、a = (2, 2)", v.subs(t, 0) == sp.Matrix([-1, 0, 0]) and acc.subs(t, 0) == sp.Matrix([0, 2, 0]) and v.subs(t, 1) == sp.Matrix([0, 2, 0]) and acc.subs(t, 1) == sp.Matrix([2, 2, 0]))
check("基本4(3) 左右対称：x(−t) = −x(t)、y(−t) = y(t)", eq(r[0].subs(t, -t), -r[0]) and eq(r[1].subs(t, -t), r[1]))
sv = sp.lambdify(t, sg.subs({fx: r[0], fy: r[1], fz: 0}).doit())
ts = np.linspace(-2, 2, 4001)
check("基本4(3) 数値：速さは t < 0 で減り、t > 0 で増え、最小は t = 0 の 1 m/s", np.all(np.diff(sv(ts[ts <= 0])) < 0) and np.all(np.diff(sv(ts[ts >= 0])) > 0) and close(sv(0.0), 1))
s3 = sp.sqrt(3)
vp, vm = v.subs(t, s3), v.subs(t, -s3)
check("基本4(4) t = ±√3 で (0, 3, 0)、v = (2, ±2√3, 0)、速さ 4、なす角 120°", all(r.subs(t, q) == sp.Matrix([0, 3, 0]) for q in (s3, -s3)) and vp == sp.Matrix([2, 2 * s3, 0]) and vm == sp.Matrix([2, -2 * s3, 0]) and vp.norm() == 4 and vm.norm() == 4 and vp.dot(vm) / 16 == sp.Rational(-1, 2) and sp.acos(sp.Rational(-1, 2)) == 2 * sp.pi / 3)
check("基本4(4) 同じ場所を通るのはこの組だけ（x(t) = x(−t) → t = 0, ±√3）", set(sp.solve(r[0], t)) == {0, s3, -s3})
check("基本4 確かめ（数値）t = 0.9 で 1.81、1.1 で 2.21、割合 2.0", close(0.9**2 + 1, 1.81) and close(1.1**2 + 1, 2.21) and close((2.21 - 1.81) / 0.2, 2.0))
check("基本4 確かめ：直交する部分 = 2(2t, 1 − t², 0)/(t² + 1)、(2t)² + (1 − t²)² = (t² + 1)²", all(eq(q, 0) for q in perp - 2 * sp.Matrix([2 * t, 1 - t**2, 0]) / sp_) and eq((2 * t) ** 2 + (1 - t**2) ** 2, sp_**2))
check("基本4 誤り：|a(0)| = 2 だが速さの変化は 0、|a(1)| = 2√2 ≈ 2.8", acc.subs(t, 0).norm() == 2 and acc.subs(t, 1).norm() == 2 * sp.sqrt(2) and shown(2 * sp.sqrt(2), "2.8"))
kap = sp.simplify(sp.sqrt(v.cross(acc).dot(v.cross(acc))) / sp_**3)
check("基本4 もう一歩：曲率の公式からも半径 (t² + 1)²/2、t = 0 で 0.5 m（最小）", eq(1 / kap, sp_**2 / 2) and (sp_**2 / 2).subs(t, 0) == sp.Rational(1, 2))

# ── 基本5　3枚の写真から、時間の間隔と速度を読む ─────────────────
x0, vx, ac, hh = sp.symbols("x_0 v_x a_c h", real=True)
f5 = lambda s: x0 + vx * s + ac * s**2 / 2  # noqa: E731
check("基本5(1) 2つの式がちょうど成り立つ（加速度が一定なら）", eq(f5(t + hh) - 2 * f5(t) + f5(t - hh), ac * hh**2) and eq((f5(t + hh) - f5(t - hh)) / (2 * hh), vx + ac * t))
check("基本5(1) 展開 r(t ± h) = r(t) ± v h + (1/2) g h²", all(eq(f5(t + s * hh), f5(t) + s * (vx + ac * t) * hh + ac * hh**2 / 2) for s in (1, -1)))
P1, P2, P3 = np.array([0, 0.0]), np.array([0.80, 0.784]), np.array([1.60, 1.176])
dd = P3 - 2 * P2 + P1
H5 = math.sqrt(0.392 / 9.8)
V2 = (P3 - P1) / (2 * H5)
check("基本5(2) 差の差 (0, −0.392) m、h² = 0.040、h = 0.20 s", close(dd, [0, -0.392]) and close(0.392 / 9.8, 0.040) and close(H5, 0.20))
check("基本5(2) 2枚目の速度 (4.0, 2.94) m/s", close(V2, [4.0, 2.94]))
check("基本5(2) 0.20 s で 4.0 m/s も、0.40 s で 2.0 m/s も、間隔 0.80 m", close(0.20 * 4.0, 0.80) and close(0.40 * 2.0, 0.80))
traj = lambda s: np.array([4.0 * s, 4.9 * s - 4.9 * s**2])  # 1枚目を s = 0 とする運動  # noqa: E731
check("基本5 運動 (4.0 s, 4.9 s − 4.9 s²) が3枚の写真をちょうど通る", close(traj(0.0), P1) and close(traj(0.2), P2) and close(traj(0.4), P3))
ss = np.linspace(0, 1, 100001)
top = ss[np.argmax(traj(ss)[1])]
check("基本5(3) 数値：最高点は1枚目の 0.50 s 後（2枚目の 0.30 s 後）、(2.0, 1.225) m", abs(top - 0.5) < 1e-4 and close(traj(0.5), [2.0, 1.225]) and close(2.94 / 9.8, 0.30))
check("基本5(3) 途中 0.882、0.441", close(2.94 * 0.30, 0.882) and close(0.5 * 9.8 * 0.09, 0.441) and close(0.784 + 0.882 - 0.441, 1.225))
check("基本5 確かめ：1枚目の vz = 4.9 m/s、4.9²/19.6 = 1.225 m", close(2.94 + 9.8 * 0.20, 4.9) and close(4.9**2 / 19.6, 1.225))
check("基本5 誤り1：片側の差 (4.0, 3.92)、もう一方 (4.0, 1.96)、z の平均 2.94、中間の時刻の速度", close((P2 - P1) / 0.2, [4.0, 3.92]) and close((P3 - P2) / 0.2, [4.0, 1.96]) and close((3.92 + 1.96) / 2, 2.94) and close(4.9 - 9.8 * 0.1, 3.92))
hb = math.sqrt(0.392 * 2 / 9.8)
v1b = 1.176 / (2 * hb) + G * hb
check("基本5 誤り2：h = √0.080 ≈ 0.28 s、2枚目の高さが (0 + 1.176 + 9.8 × 0.080)/2 = 0.98 m になる", close(hb**2, 0.080) and shown(hb, "0.28") and close(v1b * hb - 0.5 * G * hb**2, 0.98) and close((0 + 1.176 + 9.8 * 0.080) / 2, 0.98))

# ── 基本6　数の表から、東の坂と北の坂を読む ───────────────────
rows = re.findall(r"\[\$y = (\d+)\$\], \[([\d.]+)\], \[([\d.]+)\], \[([\d.]+)\]", src("kihon06.typ"))
T = {(x, int(y)): float(v_) for y, *vs in rows for x, v_ in zip((0, 10, 20), vs)}
hf = lambda x, y: 50 + 0.30 * x + 0.10 * y + 0.004 * x * y - 0.005 * x**2  # 書き手用の式（問題文には出さない）  # noqa: E731
check("基本6 問題文の表の9つの値が、書き手用の式と一致", len(T) == 9 and all(close(T[k], hf(*k)) for k in T))
check("基本6(1) 東へ 0.24、北へ 0.14", close((T[20, 10] - T[0, 10]) / 20, 0.24) and close((T[10, 20] - T[10, 0]) / 20, 0.14))
wst, est = (T[10, 10] - T[0, 10]) / 10, (T[20, 10] - T[10, 10]) / 10
check("基本6(1) 西側 0.29、東側 0.19、平均 0.24", close(wst, 0.29) and close(est, 0.19) and close((wst + est) / 2, 0.24))
X, Y = sp.symbols("x y", real=True)
hs = sp.nsimplify(hf(X, Y))
at = {X: 10, Y: 10}
check("基本6(1) 本当の傾き（式の微分）0.24、0.14。片側の差は x = 5、15 での傾きで、0.05 ずれる", close(sp.diff(hs, X).subs(at), 0.24) and close(sp.diff(hs, Y).subs(at), 0.14) and close(sp.diff(hs, X).subs({X: 5, Y: 10}), wst) and close(sp.diff(hs, X).subs({X: 15, Y: 10}), est))
sS, sN = (T[20, 0] - T[0, 0]) / 20, (T[20, 20] - T[0, 20]) / 20
sW, sE = (T[0, 20] - T[0, 0]) / 20, (T[20, 20] - T[20, 0]) / 20
check("基本6(2) 東への傾き 南 0.20・北 0.28、北への傾き 西 0.10・東 0.18", close([sS, sN, sW, sE], [0.20, 0.28, 0.10, 0.18]))
check("基本6(2) どちらの順でも 0.0040 /m、4つの角の差の差 1.6 m ÷ 400 m²", close((sN - sS) / 20, 0.0040) and close((sE - sW) / 20, 0.0040) and close(57.6 - 54.0 - 52.0 + 50.0, 1.6) and close(1.6 / 400, 0.0040) and close(sp.diff(hs, X, Y), 0.0040))
check("基本6(3) ∂²h/∂x² ≈ −0.010 /m（10 m で 0.10 ゆるむ）", close((est - wst) / 10, -0.010) and close(sp.diff(hs, X, 2), -0.010) and close(wst - est, 0.10))
check("基本6 確かめ：53.9 + 2.4 − 0.5 = 55.8 m", close(53.9 + 0.24 * 10 - 0.5 * 0.010 * 100, 55.8) and close(T[20, 10], 55.8))
check("基本6 誤り：4.8/10 = 0.48（0.29 と 0.19 の外）、傾きの差はどちらの順も 0.08", close((T[20, 10] - T[0, 10]) / 10, 0.48) and not (est <= 0.48 <= wst) and close(sN - sS, 0.08) and close(sE - sW, 0.08))
gs = lambda q: sp.exp(q)  # noqa: E731
one = [float((gs(sp.Float(k, 30)) - 1) / k - 1) for k in (0.1, 0.05)]
two = [float((gs(sp.Float(k, 30)) - gs(sp.Float(-k, 30))) / (2 * k) - 1) for k in (0.1, 0.05)]
check("基本6 もう一歩：間隔を半分にすると、片側の差のずれは約 1/2、両どなりの差のずれは約 1/4（e^x で）", abs(one[0] / one[1] - 2) < 0.05 and abs(two[0] / two[1] - 4) < 0.05)

# ── 基本7　並列の抵抗：ずれは、重みをつけた平均になる ─────────────
R1, R2 = sp.symbols("R_1 R_2", positive=True)
Rp = R1 * R2 / (R1 + R2)
check("基本7(1) ∂R/∂R1 = R2²/(R1 + R2)² = (R/R1)²、∂R/∂R2 = (R/R2)²", eq(Rp.diff(R1), R2**2 / (R1 + R2) ** 2) and eq(Rp.diff(R1), (Rp / R1) ** 2) and eq(Rp.diff(R2), (Rp / R2) ** 2))
check("基本7(1) 重みの和 R/R1 + R/R2 = 1", eq(Rp / R1 + Rp / R2, 1))
check("基本7(2) どちらも 1.01 倍なら R も 1.01 倍", eq(Rp.subs({R1: sp.Rational(101, 100) * R1, R2: sp.Rational(101, 100) * R2}, simultaneous=True), sp.Rational(101, 100) * Rp))
check("基本7(3) R = 12 Ω、重み 0.60 と 0.40、1次は 1.2 − 1.2 = 0%", Rp.subs({R1: 20, R2: 30}) == 12 and close([12 / 20, 12 / 30], [0.60, 0.40]) and close(0.60 * 2.0 - 0.40 * 3.0, 0))
Rt = 20.4 * 29.1 / (20.4 + 29.1)
check("基本7(3) 20.4 Ω と 29.1 Ω、593.64/49.5 ≈ 11.993 Ω、−0.06%", close([20 * 1.02, 30 * 0.97], [20.4, 29.1]) and close(20.4 * 29.1, 593.64) and close(20.4 + 29.1, 49.5) and shown(Rt, "11.993") and shown((Rt / 12 - 1) * 100, "-0.06"))
check("基本7 確かめ（極限）R2 → ∞ で R/R1 → 1、R/R2 → 0、R → R1", sp.limit(Rp / R1, R2, sp.oo) == 1 and sp.limit(Rp / R2, R2, sp.oo) == 0 and eq(sp.limit(Rp, R2, sp.oo), R1))
check("基本7 確かめ（数値）分子 1 − 0.010 − 0.0006 倍、分母 1 − 0.010 倍、違いは −0.0006 = −0.06%", close(1.02 * 0.97, 1 - 0.010 - 0.0006) and close(49.5 / 50, 1 - 0.010) and close(0.020 * -0.030, -0.0006) and shown((1.02 * 0.97 / 0.99 - 1) * 100, "-0.06"))
check("基本7 誤り1：割合をそのまま足すと、どちらも 1% で 2%", close(1.0 + 1.0, 2.0))
check("基本7 誤り2：重みを逆にすると (3) は −1.0%、どちらも 1% なら逆でも 1%", close(0.40 * 2.0 - 0.60 * 3.0, -1.0) and close(0.40 + 0.60, 1.0))
fl = lambda p, q: 1 / (1 / p + 1 / q)  # noqa: E731
check("基本7 もう一歩：レンズの式でも、f のずれの割合は重み f/a・f/b の平均（数値）", abs((fl(20 * (1 + 1e-6), 30) / fl(20, 30) - 1) / 1e-6 - 12 / 20) < 1e-5)

# ── 基本8　等高線の地図だけで、山を歩く ─────────────────────────
hm = lambda x, y: 300 - 100 * ((x / 500) ** 2 - 1) ** 2 - 100 * (y / 500) ** 2  # noqa: E731
xs, ys = sp.symbols("x y", real=True)
hms = 300 - 100 * ((xs / 500) ** 2 - 1) ** 2 - 100 * (ys / 500) ** 2
gx, gy = (sp.lambdify((xs, ys), hms.diff(q)) for q in (xs, ys))
grad = lambda x, y: np.array([float(gx(x, y)), float(gy(x, y))])  # noqa: E731
check("基本8 A(0, −250) は 175 m、勾配 (0, 0.20)。B(500, −100) は 296 m、勾配 (0, 0.080)", close(hm(0, -250), 175) and close(grad(0, -250), [0, 0.20]) and close(hm(500, -100), 296) and close(grad(500, -100), [0, 0.080]))
check("基本8(1) 1/5.0 = 0.20、1/12.5 = 0.080、比 5 : 2", close(1 / 5.0, 0.20) and close(1 / 12.5, 0.080) and close(0.20 / 0.080, 5 / 2))
ya = [-500 * math.sqrt((200 - q) / 100) for q in (173, 174, 175, 176, 177)]
yb = [-500 * math.sqrt((300 - q) / 100) for q in (295, 296, 297)]
check("基本8 図1：本当の等高線の間隔は、A で 4.9〜5.2 m、B で 11.8〜13.4 m（拡大図は、平均の 5.0 m と 12.5 m で等間隔に描く）", all(4.85 < q < 5.25 for q in np.diff(ya)) and all(11.7 < q < 13.5 for q in np.diff(yb)))
check("基本8 図1：峠 P は 200 m、山頂 (±500, 0) は 300 m で、どちらも勾配 0。東西対称", close(hm(0, 0), 200) and close(grad(0, 0), [0, 0]) and close(hm(500, 0), 300) and close(grad(500, 0), [0, 0]) and close(grad(-500, 0), [0, 0]) and eq(hms.subs(xs, -xs), hms))
labs = re.search(r"for \(x, y, h\) in \((.*?)\) \{", src("kihon08.typ"), re.S)[1]
trip = [tuple(map(float, q)) for q in re.findall(r"\((-?\d+), (-?\d+), (\d+)\)", labs)]
check("基本8 図1：等高線の数字の位置の標高が、数字と 2 m 以内で合う", len(trip) == 7 and all(abs(hm(x, y) - q) < 2 for x, y, q in trip))
# 図の等高線の描き方（角 φ で表す）が本当に等しい標高になる
okc = True
for q0 in (280, 260, 240, 220, 200, 180, 160):
    q = (300 - q0) / 100
    fm = 2 * math.pi if q < 1 else math.acos(max(-1.0, -1 / math.sqrt(q)))
    for k in np.linspace(0 if q < 1 else -fm, fm, 41):
        XX = math.sqrt(max(0, 1 + math.sqrt(q) * math.cos(k)))
        okc &= abs(hm(500 * XX, 500 * math.sqrt(q) * math.sin(k)) - q0) < 1e-6
check("基本8 図1：等高線を描く式の上の点が、すべてその標高", okc)


def flow(p0, T_=60):
    s = solve_ivp(lambda _, p: grad(*p) * 1000, (0, T_), p0, rtol=1e-9, atol=1e-9, dense_output=True)
    return s


check("基本8(2) A → 峠 P、10 m 東の点と 1 m 東の点 → 東の山頂、C → 東の山頂", close(flow([0, -250]).y[:, -1], [0, 0], 0.5) and all(np.allclose(flow([q, -250]).y[:, -1], [500, 0], atol=0.5) for q in (10, 1)) and np.allclose(flow([250, -250]).y[:, -1], [500, 0], atol=0.5))
for nm, (X0, Y0) in {"C": (0.5, -0.5), "A の 10 m 東": (0.02, -0.5)}.items():
    s = flow([500 * X0, 500 * Y0], 3)
    good = True
    for q in np.linspace(0, 3, 13):
        x_, y_ = s.sol(q)
        w0 = X0**2 / (1 - X0**2) * (Y0 * 500 / y_) ** 4
        good &= abs(500 * math.sqrt(w0 / (1 + w0)) - x_) < 0.05
    check(f"基本8 図2：{nm} からの道の式が、いちばん急な登りを数値で追った道と一致", good)
gC = grad(250, -250)
check("基本8(2) C の勾配は (0.30, 0.20) で北東向き、山頂をまっすぐ指す向き (1, 1) とは違う（約 34° と 45°）", close(gC, [0.30, 0.20]) and gC[0] > 0 and gC[1] > 0 and shown(math.degrees(math.atan2(0.2, 0.3)), "34"))
check("基本8(3) P は東西の断面で最小、南北の断面で最大", all(hm(x, 0) > 200 for x in (-300, -10, 10, 300)) and all(hm(0, y) < 200 for y in (-300, -10, 10, 300)))
check("基本8(4) cosθ = 0.050/0.20 = 1/4、θ ≈ 76°、cos 76° ≈ 1/4", close(0.050 / 0.20, 0.25) and shown(math.degrees(math.acos(0.25)), "76") and shown(math.cos(math.radians(76)), "0.24") and abs(math.cos(math.radians(76)) - 0.25) < 0.01)
ang = math.acos(0.25)
u4 = np.array([math.sin(ang), math.cos(ang)])
check("基本8(4) 数値：A からその向きに 0.1 m 進むと、傾き 0.050", abs((hm(0.1 * u4[0], -250 + 0.1 * u4[1]) - hm(0, -250)) / 0.1 - 0.050) < 1e-3)
check("基本8(4) 10 m 進むと 0.50 m 登り、いちばん急な向きへは 2.5 m だけ、横へは約 9.7 m", close(10 * 0.050, 0.50) and close(10 * math.cos(ang), 2.5) and shown(10 * math.sin(ang), "9.7"))
check("基本8 確かめ（数値）A と P の平均の傾き 25/250 = 0.10", close((hm(0, 0) - hm(0, -250)) / 250, 0.10))
check("基本8 もう一歩：P で ∂²h/∂x² > 0、∂²h/∂y² < 0", hms.diff(xs, 2).subs({xs: 0, ys: 0}) > 0 and hms.diff(ys, 2).subs({xs: 0, ys: 0}) < 0)
check("基本8 誤り：P から東へ 220 m、240 m の等高線に出会う", hm(150, 0) < 220 < hm(500, 0) and hm(150, 0) > 200 and brentq(lambda x: hm(x, 0) - 220, 1, 499) < brentq(lambda x: hm(x, 0) - 240, 1, 499))

# ── 基本9　滑車ごしに引く：仕事は、たぐった長さで決まる ───────────
hp, T0 = 1.2, 50.0
pull = np.array([0.0, 0.0, hp])
Fv = lambda p: T0 * (pull - p) / np.linalg.norm(pull - p)  # noqa: E731


def line(F, rr, s0, s1):
    def f(s):
        e = 1e-6
        return float(np.dot(F(rr(s)), (rr(s + e) - rr(s - e)) / (2 * e)))
    return quad(f, s0, s1, epsabs=1e-10, epsrel=1e-10)[0]


check("基本9(1) まっすぐな道の線積分（数値）35 J", abs(line(Fv, lambda s: np.array([1.6 - s, 0, 0]), 0, 1.1) - 35) < 1e-6)
xx = sp.symbols("x", positive=True)
check("基本9(1) 原始関数 50√(x² + 1.44)、W = 50(2.0 − 1.3) = 35 J", eq(sp.diff(50 * sp.sqrt(xx**2 + sp.Rational(36, 25)), xx), 50 * xx / sp.sqrt(xx**2 + sp.Rational(36, 25))) and close(math.hypot(1.6, 1.2), 2.0) and close(math.hypot(0.5, 1.2), 1.3) and close(50 * 0.7, 35))
curvy = [lambda s: np.array([1.6 - 1.1 * s, 0.7 * math.sin(math.pi * s), 0]),
         lambda s: (1.6 - 1.1 * s) * np.array([math.cos(3 * s), math.sin(3 * s), 0])]
check("基本9(3) 曲がった道2通り（終わりの場所が違っても、O からの距離が 0.50 m なら）でも 35 J", all(abs(line(Fv, q, 0, 1) - 35) < 1e-6 for q in curvy))
lx, ly = sp.Function("X")(t), sp.Function("Y")(t)
ell = sp.sqrt(lx**2 + ly**2 + sp.Rational(36, 25))
check("基本9(3) dℓ/dt = û・v", eq(ell.diff(t), (lx * lx.diff(t) + ly * ly.diff(t)) / ell))
check("基本9 確かめ（極限）滑車の高さ 0 なら W = 55 J", close(quad(lambda q: 50 * q / math.hypot(q, 0), 0.5, 1.6)[0], 55))
f1, f2 = 50 * 1.6 / 2.0, 50 * 0.50 / 1.3
hx = [50 * q / math.hypot(q, 1.2) for q in np.linspace(0.5, 1.6, 101)]
check("基本9 確かめ（数値）水平成分 40 N → 約 19 N（19.2 N）で減り続ける", close(f1, 40) and shown(f2, "19") and shown(f2, "19.2") and np.all(np.diff(hx) > 0))
check("基本9 確かめ（数値）21 J（切り捨て）< 35 J < 44 J", math.floor(f2 * 1.1) == 21 and close(f1 * 1.1, 44) and f2 * 1.1 < 35 < 44)
check("基本9 確かめ：張力の上向きの成分は最大 約 46 N < 196 N", shown(50 * 1.2 / 1.3, "46") and close(20 * G, 196) and 50 * 1.2 / 1.3 > 50 * 1.2 / 2.0)
check("基本9 誤り：55 J、44 J、−35 J", close(50 * 1.1, 55) and close(40 * 1.1, 44) and abs(line(Fv, lambda s: np.array([0.5 + s, 0, 0]), 0, 1.1) + 35) < 1e-6)
q1, q2, q3 = sp.symbols("x y z", real=True)
le = sp.sqrt(q1**2 + q2**2 + (q3 - sp.Rational(6, 5)) ** 2)
check("基本9 もう一歩：U = 50ℓ で −∇U = −50 û", all(eq(-sp.diff(50 * le, q), -50 * w_ / le) for q, w_ in ((q1, q1), (q2, q2), (q3, q3 - sp.Rational(6, 5)))))

# ── 基本10　矢印の図だけで、保存力でないと見抜く ───────────────
c0 = 20.0
loop = [((0.10, 0), (0.30, 0)), ((0.30, 0), (0.30, 0.50)), ((0.30, 0.50), (0.10, 0.50)), ((0.10, 0.50), (0.10, 0))]


def around(F, segs):
    return [quad(lambda s: float(np.dot(F(np.array(p) + s * (np.array(q) - np.array(p))), np.array(q) - np.array(p))), 0, 1)[0] for p, q in segs]


Fa = lambda p: np.array([0, c0 * p[0]])  # noqa: E731
Fi = lambda p: c0 * p  # noqa: E731
Fu = lambda p: np.array([c0 * p[0], 0])  # noqa: E731
check("基本10(1) 下・右・上・左の辺：0、+3.0、0、−1.0 J、合計 2.0 J", close(around(Fa, loop), [0, 3.0, 0, -1.0]) and close(sum(around(Fa, loop)), 2.0))
check("基本10(1) 右の辺の力 6.0 N、左の辺の力 2.0 N", close([c0 * 0.30, c0 * 0.10], [6.0, 2.0]))
rng = np.random.default_rng(4)
boxes = [sorted(rng.uniform(0.05, 1, 2)) + sorted(rng.uniform(-1, 1, 2)) for _ in range(20)]
rect = lambda x1, x2, y1, y2: [((x1, y1), (x2, y1)), ((x2, y1), (x2, y2)), ((x2, y2), (x1, y2)), ((x1, y2), (x1, y1))]  # noqa: E731
check("基本10(1) どんな長方形でも、アの反時計回りの仕事は c × 面積（正）", all(close(sum(around(Fa, rect(*q))), c0 * (q[1] - q[0]) * (q[3] - q[2]), 1e-8) for q in boxes))
check("基本10(2) イとウは、20通りの長方形で1周の仕事が0。ウは左右の辺で0、上と下で打ち消す", all(abs(sum(around(F, rect(*q)))) < 1e-9 for q in boxes for F in (Fi, Fu)) and all(abs(around(Fu, rect(*q))[1]) < 1e-12 and abs(around(Fu, rect(*q))[3]) < 1e-12 for q in boxes))
kc = sp.symbols("c", positive=True)
Ui, Uu = -kc * (q1**2 + q2**2) / 2, -kc * q1**2 / 2
check("基本10(2) −∇U：イ (cx, cy, 0)、ウ (cx, 0, 0)", [eq(-Ui.diff(q), e) for q, e in ((q1, kc * q1), (q2, kc * q2), (q3, 0))] == [True] * 3 and [eq(-Uu.diff(q), e) for q, e in ((q1, kc * q1), (q2, 0), (q3, 0))] == [True] * 3)
Ug = sp.Function("U")(q1, q2, q3)
Fg = [-Ug.diff(q) for q in (q1, q2, q3)]
check("基本10(3) 使った必要条件：∂Fx/∂y = ∂Fy/∂x、∂Fy/∂z = ∂Fz/∂y、∂Fz/∂x = ∂Fx/∂z", eq(Fg[0].diff(q2), Fg[1].diff(q1)) and eq(Fg[1].diff(q3), Fg[2].diff(q2)) and eq(Fg[2].diff(q1), Fg[0].diff(q3)))
Fyy = sp.Function("F")(q2)
Uy = -sp.Integral(Fyy, q2)
check("基本10(3) 逆に、Fy が y だけの関数なら U が作れる（条件に無理がない）", eq(-sp.diff(Uy, q2).doit(), Fyy) and sp.diff(Uy, q1) == 0 and sp.diff(Uy, q3) == 0)
dd_, LL = sp.symbols("d L", positive=True)
xl = sp.symbols("x_1", positive=True)
Wc = kc * (xl + dd_) * LL - kc * xl * LL
check("基本10 確かめ（極限）1周の仕事 c d L → 0、数値 20 × 0.20 × 0.50 = 2.0", eq(Wc, kc * dd_ * LL) and sp.limit(Wc, dd_, 0) == 0 and close(20 * 0.20 * 0.50, 2.0))
check("基本10 誤り：足すと 4.0 J。その式は d → 0 で 2 c x1 L が残る", close(3.0 + 1.0, 4.0) and eq(sp.limit(kc * (xl + dd_) * LL + kc * xl * LL, dd_, 0), 2 * kc * xl * LL))

# ── 基本11　坂を登る自転車の仕事率 ─────────────────────────────
mm, cd, sb_ = 80.0, 0.25, 0.050
# (1) 曲がった登り道で、こぐ力を時刻で変えながら運動を追い、F v = dK/dt + dU/dt + c v³ を数値で確かめる
sl = lambda s: 0.05 + 0.03 * math.sin(0.1 * s)  # 道のり s での sin β  # noqa: E731
Ft = lambda q: 60 + 30 * math.sin(0.5 * q)  # noqa: E731
sol = solve_ivp(lambda q, y: [y[1], (Ft(q) - mm * G * sl(y[0]) - cd * y[1] ** 2) / mm, sl(y[0]) * y[1]], (0, 20), [0, 5.0, 0], rtol=1e-10, atol=1e-10, dense_output=True)
good = True
for q in np.linspace(1, 19, 10):
    e = 1e-4
    K = lambda z: 0.5 * mm * sol.sol(z)[1] ** 2  # noqa: E731
    U = lambda z: mm * G * sol.sol(z)[2]  # noqa: E731
    vv = sol.sol(q)[1]
    good &= abs(Ft(q) * vv - ((K(q + e) - K(q - e)) / (2 * e) + (U(q + e) - U(q - e)) / (2 * e) + cd * vv**3)) < 1e-3
check("基本11(1) Fv = dK/dt + dU/dt + cv³（傾きと力が変わる登りを数値で追って確かめる）", good)
check("基本11(2) 1秒に 0.25 m 登る、重力 196 W、空気 31.25 ≈ 31 W、合計 約 227 W", close(5.0 * sb_, 0.25) and close(mm * G * 0.25, 196) and shown(cd * 125, "31") and shown(196 + cd * 125, "227"))
check("基本11(2) 重力の割合 約 86%（0.86）", shown(196 / (196 + cd * 125) * 100, "86") and shown(196 / 227, "0.86"))
check("基本11(3) 平らな道 v³ = 1000、10 m/s、2倍には8倍の 2000 W", close(250 / cd, 1000) and close(cd * 20**3, 2000) and close(2000 / 250, 8))
flat = solve_ivp(lambda q, y: [(250 / y[0] - cd * y[0] ** 2) / mm], (0, 400), [2.0], rtol=1e-9)
check("基本11(3) 数値：250 W でこぎ続けると、平らな道で 10 m/s に近づく", abs(flat.y[0, -1] - 10) < 1e-4)
down = solve_ivp(lambda q, y: [G * sb_ - cd * y[0] ** 2 / mm], (0, 600), [0.0], rtol=1e-9)
vd = math.sqrt(mm * G * sb_ / cd)
check("基本11(3) 下り v² = 39.2/0.25 = 156.8 ≈ 157、約 12.5 m/s（数値でも）、√157 ≈ 12.5", close(mm * G * sb_, 39.2) and close(vd**2, 156.8) and shown(156.8, "157") and shown(vd, "12.5") and shown(math.sqrt(157), "12.5") and abs(down.y[0, -1] - vd) < 1e-3)
frac = lambda q: mm * G * sb_ * q / (mm * G * sb_ * q + cd * q**3)  # noqa: E731
check("基本11 確かめ（極限）v → 0 で重力の割合 → 100%", frac(1e-3) > 0.999999 and frac(1.0) > frac(5.0) > frac(10.0))
check("基本11 確かめ（数値）12.5 m/s の下り：490 W と 約 488 W", close(39.2 * 12.5, 490) and shown(cd * 12.5**3, "488"))
check("基本11 誤り1：mgv = 3920 W", close(mm * G * 5.0, 3920))
check("基本11 誤り2：cv² = 6.25、合計 202 W", close(cd * 25, 6.25) and shown(196 + 6.25, "202"))
check("基本11 誤り3：1000 W では v³ = 4000、v ≈ 16 m/s < 20 m/s", close(1000 / cd, 4000) and shown(4000 ** (1 / 3), "16"))
climb = lambda M: brentq(lambda q: M * G * sb_ * q + cd * q**3 - 250, 0.1, 10)  # noqa: E731
check("基本11 もう一歩：250 W で坂を登る速さ 約 5.4 m/s、8 kg 軽いと約 5.7 m/s、平らな道は変わらない", shown(climb(80), "5.4") and shown(climb(72), "5.7"))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
