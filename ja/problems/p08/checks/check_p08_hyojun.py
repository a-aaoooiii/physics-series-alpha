#!/usr/bin/env python3
"""問題集 第8巻「線形代数Ⅰ」標準1〜9 の検算（乙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・もう一歩・図の中の数値を、
解説の式をなぞらずに確かめる。式は SymPy で、値は数値（光を追う計算、運動を追う計算、数値積分、乱数の抜き取り）で確かめる。
使い方: python3 -B ja/problems/p08/checks/check_p08_hyojun.py   （各行が OK なら合格）"""
import math
import random
import sys
from decimal import ROUND_HALF_UP, Decimal

import sympy as sp

M, R = sp.Matrix, sp.Rational
random.seed(808)
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(E):
    """式、または行列のすべての成分が0か"""
    es = list(E) if isinstance(E, sp.MatrixBase) else [E]
    return all(sp.simplify(sp.expand(e)) == 0 for e in es)


def shown(val, txt):
    """原稿に書いた小数 txt（文字列）が、丸める前の値 val を、その桁で四捨五入したものになっているか。"""
    d = Decimal(str(sp.N(val, 30)))
    return d.quantize(Decimal(txt), rounding=ROUND_HALF_UP) == Decimal(txt)


def near(a, b, tol=1e-9):
    return abs(float(a) - float(b)) <= tol


def rot(a):
    return M([[sp.cos(a), -sp.sin(a)], [sp.sin(a), sp.cos(a)]])


assert zero(sp.zeros(2)) and not zero(sp.eye(2)) and shown(R(42, 85), "0.494") and not shown(R(42, 85), "0.495")
I3 = sp.eye(3)
x, y, z, t = sp.symbols("x y z t", real=True)

# ── 標準1　2つの影から、高さを言い当てる ───────────────────


def shadow(p, d):
    """点 p から向き d に進んだ光が、床 z = 0 と交わる点（光を追う計算）"""
    s = -sp.sympify(p[2]) / d[2]
    q = [p[i] + s * d[i] for i in range(3)]
    assert sp.simplify(q[2]) == 0
    return sp.simplify(q[0]), sp.simplify(q[1])


d1, d2 = (1, 0, -1), (0, 2, -1)
check("標準1(1)(2) 影は (x + z, y) と (x, y + 2z)", shadow((x, y, z), d1) == (x + z, y) and shadow((x, y, z), d2) == (x, y + 2 * z))
A1 = M([[1, 0, 1], [0, 1, 0]])
A = M([[1, 0, 1], [0, 1, 0], [1, 0, 0], [0, 1, 2]])
check("標準1(1) A1 (x, y, z) が影、階数2、同じ影になる向きは光の向き (1, 0, −1) だけ", tuple(A1 * M([x, y, z])) == shadow((x, y, z), d1) and A1.rank() == 2 and len(A1.nullspace()) == 1 and A1 * M(d1) == sp.zeros(2, 1))
s_ = sp.symbols("s", positive=True)
X1, Y1, X2, Y2 = sp.symbols("X1 Y1 X2 Y2", real=True)
check("標準1(1) (X1 − s, Y1, s) の影は、どの s でも (X1, Y1)", shadow((X1 - s_, Y1, s_), d1) == (X1, Y1))
check("標準1(2) A の階数3、左から零になる行の組は1つで、条件は 2(X1 − X2) = Y2 − Y1", A.rank() == 3 and len(A.T.nullspace()) == 1 and A.T * M([2, 1, -2, -1]) == sp.zeros(3, 1))
aug = A.row_join(M([X1, Y1, X2, Y2]))
s1 = aug.copy(); s1[2, :] = s1[2, :] - s1[0, :]; s1[3, :] = s1[3, :] - s1[1, :]
check("標準1(2) 掃き出しの1つ目の表", zero(s1 - M([[1, 0, 1, X1], [0, 1, 0, Y1], [0, 0, -1, X2 - X1], [0, 0, 2, Y2 - Y1]])))
s2 = s1.copy(); s2[2, :] = -s2[2, :]; s2[0, :] = s2[0, :] - s2[2, :]; s2[3, :] = s2[3, :] - 2 * s2[2, :]
check("標準1(2) 掃き出しの最後の表：解は (X2, Y1, X1 − X2)、4行目の右辺は (Y2 − Y1) − 2(X1 − X2)", zero(s2 - M([[1, 0, 0, X2], [0, 1, 0, Y1], [0, 0, 1, X1 - X2], [0, 0, 0, (Y2 - Y1) - 2 * (X1 - X2)]])))
check("標準1(3) (a) 点 (2, 1, 3) の影は (5, 1) と (2, 7)", shadow((2, 1, 3), d1) == (5, 1) and shadow((2, 1, 3), d2) == (2, 7))
check("標準1(3) (b) (5, 1) と (2, 6) では 6 ≠ 5 で、拡大した表の階数が4（解なし）", 2 * (5 - 2) == 6 and 6 - 1 == 5 and A.row_join(M([5, 1, 2, 6])).rank() == 4 and A.row_join(M([5, 1, 2, 7])).rank() == 3)
a1, b1, a2, b2 = sp.symbols("a1 b1 a2 b2", real=True)
sh1, sh2 = shadow((x, y, z), (a1, b1, -1)), shadow((x, y, z), (a2, b2, -1))
check("標準1(4) 影から影へのベクトルは z(a2 − a1, b2 − b1)、ここでは z(−1, 2)、(a) で (−3, 6)、(b) で (−3, 5)", zero(sh2[0] - sh1[0] - z * (a2 - a1)) and zero(sh2[1] - sh1[1] - z * (b2 - b1)) and (0 - 1, 2 - 0) == (-1, 2) and (2 - 5, 7 - 1) == (-3, 6) and (2 - 5, 6 - 1) == (-3, 5) and (-3) * 2 - 5 * (-1) != 0)
Ag = M([[1, 0, a1], [0, 1, b1], [1, 0, a2], [0, 1, b2]])
check("標準1(4) 同じ向きの光では階数2、違う向きなら階数3", Ag.subs({a2: a1, b2: b1}).rank() == 2 and Ag.subs({a1: 1, b1: 0, a2: 1, b2: 5}).rank() == 3 and Ag.subs({a1: 1, b1: 2, a2: 3, b2: 2}).rank() == 3)
check("標準1 確かめ z → 0 で2つの影は (x, y)", tuple(q.subs(z, 0) for q in shadow((x, y, z), d1)) == (x, y) == tuple(q.subs(z, 0) for q in shadow((x, y, z), d2)))
check("標準1 確かめ 光をさかのぼると (a) は s = t = 3、(b) は s = 3、t = 2.5", 5 - 3 == 2 and 7 - 2 * 3 == 1 and 6 - 2 * R(5, 2) == 1)
wrong = sp.solve([x - z - 5, y - 1, x - 2], [x, y, z])
check("標準1 誤り1 (x − z, y)、(x, y − 2z) とすると条件は同じ、(a) の高さは −3 m", wrong == {x: 2, y: 1, z: -3} and 1 - 2 * (-3) == 7 and zero(2 * ((x - z) - x) - ((y - 2 * z) - y)))
check("標準1 誤り2 (b) で3つの式だけ使うと (2, 1, 3)、2つ目の影の Y2 は 7 ≠ 6", A[:3, :].solve(M([5, 1, 2])) == M([2, 1, 3]) and 1 + 2 * 3 == 7)
check("標準1 図2 真下 (2, 1) から影まで 3(1, 0) と 3(0, 2)", (5 - 2, 1 - 1) == (3, 0) and (2 - 2, 7 - 1) == (0, 6))

# ── 標準2　力は、ばねの列をどこまで届くか ──────────────────
k, d = sp.symbols("k d", positive=True)
um, u0, up = sp.symbols("um u0 up", real=True)
U = k * (up - u0) ** 2 / 2 + k * (u0 - um) ** 2 / 2 + (k / 2) * u0**2 / 2  # ばねのエネルギーから力を出す（別の道）
check("標準2(1) つり合い −∂U/∂u_n = k[u_(n+1) − (5/2)u_n + u_(n−1)]", zero(-sp.diff(U, u0) - k * (up - R(5, 2) * u0 + um)))


def seq(p0, p1, n):
    out = [sp.sympify(p0), sp.sympify(p1)]
    while len(out) <= n:
        out.append(R(5, 2) * out[-1] - out[-2])
    return out


pp, qq = seq(1, 0, 8), seq(0, 1, 8)
check("標準2(1) p = (1, 0, −1, …)、q = (0, 1, 5/2, …)、どの数列も u0 p + u1 q", pp[:3] == [1, 0, -1] and qq[:3] == [0, 1, R(5, 2)] and all(zero(e - (x * a + y * b)) for e, a, b in zip(seq(x, y, 8), pp, qq)))
r = sp.symbols("r")
check("標準2(2) r² − (5/2)r + 1 = 0 の解は 2 と 1/2、2r² − 5r + 2 = (2r − 1)(r − 2)", set(sp.solve(r**2 - R(5, 2) * r + 1, r)) == {2, R(1, 2)} and zero(2 * r**2 - 5 * r + 2 - (2 * r - 1) * (r - 2)))
check("標準2(2) 2^n と (1/2)^n は1次独立（n = 0, 1 の行列式が 0 でない）", M([[1, 1], [2, R(1, 2)]]).det() != 0)
T3 = M([[R(5, 2), -1, 0], [-1, R(5, 2), -1], [0, -1, R(5, 2)]])
direct = T3.solve(M([1, 0, 0]))
u4 = lambda n: (R(256, 2**n) - 2**n) / 255
check("標準2(3) 3つの未知数を直接解いて u = 42/85、4/17、8/85（d の倍数）、公式とも一致", list(direct) == [R(42, 85), R(4, 17), R(8, 85)] == [u4(1), u4(2), u4(3)] and u4(0) == 1 and u4(4) == 0)
check("標準2(3) かっこの中は 126、60、24。a = −1/255、b = 256/255", [R(256, 2**n) - 2**n for n in (1, 2, 3)] == [126, 60, 24] and sp.solve([x + y - 1, 16 * x + y / 16], [x, y]) == {x: -R(1, 255), y: R(256, 255)})
N = sp.symbols("N", positive=True)
aN, bN = -1 / (4**N - 1), 4**N / (4**N - 1)
check("標準2(4) a = −d/(4^N − 1)、b = 4^N d/(4^N − 1) が両端の条件を満たし、a → 0、b → d", zero(aN + bN - 1) and all(aN.subs(N, q) * 2**q + bN.subs(N, q) / 2**q == 0 for q in range(1, 12)) and sp.limit(aN, N, sp.oo) == 0 and sp.limit(bN, N, sp.oo) == 1)


def chain(n):
    """おもり n を固定した列を、直接の連立方程式で解く"""
    T = sp.zeros(n - 1)
    for i in range(n - 1):
        T[i, i] = R(5, 2)
        if i:
            T[i, i - 1] = T[i - 1, i] = -1
    return T.LUsolve(M([1] + [0] * (n - 2)))


c12 = chain(12)
check("標準2(4) N = 12 を直接解くと u1〜u4 は 1/2、1/4、1/8、1/16 に 10^-5 より近い", all(near(c12[i], 0.5 ** (i + 1), 1e-5) for i in range(4)))
check("標準2(4) u1 と d/2 の比は 84/85、違いは 1/85 ≈ 0.012（約1.2%）", R(42, 85) / R(1, 2) == R(84, 85) and shown(R(1, 85), "0.012") and shown(R(100, 85), "1.2"))
ui = lambda n: R(1, 2**n)
check("標準2(5) 手の力 k(u0 − u1) + (k/2)u0 = kd", (ui(0) - ui(1)) + ui(0) / 2 == 1)
check("標準2(5) ばねの伝える力 kd/2^(n+1) は床の力 (k/2)u_n と等しく、合わせて手前から受けた力", all(ui(n) - ui(n + 1) == R(1, 2 ** (n + 1)) == ui(n) / 2 for n in range(8)) and all((ui(n - 1) - ui(n)) == (ui(n) - ui(n + 1)) + ui(n) / 2 for n in range(1, 8)))
check("標準2(5) 床の力を全部足すと kd（手の力に等しい）", sp.summation(R(1, 2) ** (sp.Symbol("j", integer=True) + 1), (sp.Symbol("j", integer=True), 0, sp.oo)) == 1)
al = sp.symbols("alpha", positive=True)
check("標準2 確かめ 床のばねを αk とすると r + 1/r = 2 + α、α = 1/2 で 5/2、α → 0 で r → 1", R(1, 2) + 2 == 2 + R(1, 2) and all(sp.limit(q, al, 0) == 1 for q in sp.solve(r + 1 / r - 2 - al, r)))
check("標準2 確かめ 85, 42, 20, 8, 0 が漸化式を満たす（105、50、20）", 85 + 20 == 105 == R(5, 2) * 42 and 42 + 8 == 50 == R(5, 2) * 20 and 20 + 0 == R(5, 2) * 8 and [85 * u4(n) for n in range(5)] == [85, 42, 20, 8, 0])
check("標準2 誤り1 (0, 0, 1, …) は n = 1 の式の左辺が 1 で、成り立たない", 1 - R(5, 2) * 0 + 0 == 1)
check("標準2 誤り2 d/2^n では u4 = d/16、u3 は正しい値の約1.33倍、u1 は約1%", ui(4) == R(1, 16) and shown(ui(3) / R(8, 85), "1.33") and shown(100 * (ui(1) / R(42, 85) - 1), "1"))
kp = sp.symbols("kappa", positive=True)
check("標準2 もう一歩 e^(κx)、e^(−κx) は u'' = κ²u の解", all(zero(sp.diff(sp.exp(q * kp * x), x, 2) - kp**2 * sp.exp(q * kp * x)) for q in (1, -1)))

# ── 標準3　模型の船 ───────────────────────────────
dim = {"F": M([1, 1, -2]), "l": M([1, 0, 0]), "v": M([1, 0, -1]), "rho": M([-3, 1, 0]), "g": M([1, 0, -2])}
check("標準3(1) 力 = 質量 × 加速度、密度 = 質量 ÷ 長さ³ から指数のベクトル", dim["F"] == M([0, 1, 0]) + dim["g"] and dim["rho"] == M([0, 1, 0]) - 3 * dim["l"] and dim["v"] == dim["l"] - M([0, 0, 1]) and dim["g"] == dim["v"] - M([0, 0, 1]))
E = sp.Matrix.hstack(*[dim[q] for q in ("F", "l", "v", "rho", "g")])
check("標準3(1) E は (1,1,1,−3,1; 1,0,0,1,0; −2,0,−1,0,−2)", E == M([[1, 1, 1, -3, 1], [1, 0, 0, 1, 0], [-2, 0, -1, 0, -2]]))
e1 = E.copy(); e1[1, :] = e1[1, :] - e1[0, :]; e1[2, :] = e1[2, :] + 2 * e1[0, :]
e2 = e1.copy(); e2[1, :] = -e2[1, :]; e2[0, :] = e2[0, :] - e2[1, :]; e2[2, :] = e2[2, :] - 2 * e2[1, :]
e3 = e2.copy(); e3[2, :] = -e3[2, :]; e3[1, :] = e3[1, :] - e3[2, :]
check("標準3(2) 掃き出しの3つの表", e1 == M([[1, 1, 1, -3, 1], [0, -1, -1, 4, -1], [0, 2, 1, -6, 0]]) and e2 == M([[1, 0, 0, 1, 0], [0, 1, 1, -4, 1], [0, 0, -1, 2, -2]]) and e3 == M([[1, 0, 0, 1, 0], [0, 1, 0, -2, -1], [0, 0, 1, -2, 2]]) == E.rref()[0])
p3, q3 = M([0, -1, 2, 0, -1]), M([1, -2, -2, -1, 0])
check("標準3(2) 階数3、解の次元 5 − 3 = 2、a = −d、b = 2d + e、c = 2d − 2e", E.rank() == 3 and len(E.nullspace()) == 2 and all(zero(E * M([-q, 2 * q + w, 2 * q - 2 * w, q, w])) for q, w in ((1, 0), (0, 1))))
check("標準3(2) v²/(gℓ) と F/(ρv²ℓ²) は解で、1次独立（基底）", zero(E * p3) and zero(E * q3) and p3.row_join(q3).rank() == 2)
check("標準3(3) 模型の速さ 8.0 × √(1/16) = 2.0 m/s、力の比 4² × 16² = 4096、10 N → 40960 N ≈ 4.1×10⁴ N", 8 * sp.sqrt(R(1, 16)) == 2 and 4**2 * 16**2 == 4096 and 10 * 4096 == 40960 and shown(R(40960, 10**4), "4.1"))
check("標準3(4) p + q = (1, −3, 0, −1, −1) は F/(ρgℓ³)、p との組も基底、16³ = 4096", p3 + q3 == M([1, -3, 0, -1, -1]) and zero(E * (p3 + q3)) and p3.row_join(p3 + q3).rank() == 2 and 16**3 == 4096)
wm, wr = 1000 * R(98, 10) * 5**3, 1000 * R(98, 10) * 80**3
check("標準3 確かめ ρgℓ³ は模型（5.0 m）約 1.2×10⁶ N、実物約 5.0×10⁹ N、比はどちらも約 8.2×10⁻⁶", R(80, 16) == 5 and wm == 1225000 and shown(wm / 10**6, "1.2") and shown(wr / 10**9, "5.018") and shown(wr / 10**9, "5.0") and 10 / wm == 40960 / wr and shown(10 / wm * 10**6, "8.2"))
check("標準3 誤り1 0.50 m/s では v²/(gℓ) が実物の 1/16 倍", (R(1, 2) ** 2 / 5) / (R(8) ** 2 / 80) == R(1, 16) and R(8, 16) == R(1, 2))
check("標準3 誤り2 256 倍の 2560 N では F/(ρgℓ³) が模型の 1/16 倍、抜けた分は 4² = 16 倍", 10 * 256 == 2560 and (2560 / wr) / (10 / wm) == R(256, 4096) == R(1, 16))
visc = M([-1, 1, -1])  # ねばりの強さ（圧力 × 時間）の次元 L^-1 M T^-1
check("標準3 もう一歩 ねばりを加えると量6、階数3、次元をもたない組3つ。ρvℓ/η は次元をもたない（v ∝ 1/ℓ）", E.row_join(visc).rank() == 3 and dim["rho"] + dim["v"] + dim["l"] - visc == sp.zeros(3, 1))

# ── 標準4　光線を、行列のかけ算で追う ─────────────────────
a, b, f, th, L, f1, f2 = sp.symbols("a b f theta L f1 f2", positive=True)
D = lambda q: M([[1, q], [0, 1]])
S = lambda q: M([[1, 0], [-1 / sp.sympify(q), 1]])


def go(y0, th0, q):
    """まっすぐ進む（小さい角）"""
    return y0 + q * th0, th0


def lens(y0, th0, q):
    """うすいレンズ：中心を通る平行な光が焦点面で交わる点に向かう（別の道）"""
    yf = q * th0  # 同じ角で中心に入る光が、後ろ f のところで通る高さ
    return y0, (yf - y0) / q


yy, tt = go(*lens(*go(y, th, a), f), b)
G = D(b) * S(f) * D(a)
check("標準4(1) 焦点面での作図と S(f)、D(a) が一致", zero(M(lens(y, th, f)) - S(f) * M([y, th])) and zero(M(go(y, th, a)) - D(a) * M([y, th])))
check("標準4(1) (y, 0) → (y, −y/f)、(0, θ) → (0, θ)", zero(S(f) * M([y, 0]) - M([y, -y / f])) and zero(S(f) * M([0, th]) - M([0, th])))
check("標準4(2) 光を追った結果と G が一致。G = (1 − b/f, a + b − ab/f; −1/f, 1 − a/f)", zero(M([yy, tt]) - G * M([y, th])) and zero(G - M([[1 - b / f, a + b - a * b / f], [-1 / f, 1 - a / f]])))
check("標準4(2) S(f)D(a) = (1, a; −1/f, 1 − a/f)", zero(S(f) * D(a) - M([[1, a], [-1 / f, 1 - a / f]])))
check("標準4(2) 右上 ÷ ab = 1/a + 1/b − 1/f", zero(G[0, 1] / (a * b) - (1 / a + 1 / b - 1 / f)))
fl = 1 / (1 / a + 1 / b)
check("標準4(3) レンズの式のとき 1 − b/f = −b/a、1 − a/f = −a/b、積は1 = det G", zero(1 - b / fl + b / a) and zero(1 - a / fl + a / b) and zero(G.det() - 1) and D(a).det() == 1 and S(f).det() == 1)
check("標準4(3) レンズの式のとき、出る角は −y/f − (a/b)θ（1点から出た光どうしの差は −(a/b)Δθ）", zero((G.subs(f, fl) * M([y, th]))[1] - (-y / fl - a / b * th)))
check("標準4(3) f = 10、a = 12 で b = 60 cm、倍率 −5 と −1/5", 1 / (R(1, 10) - R(1, 12)) == 60 and -R(60, 12) == -5 and -R(12, 60) == -R(1, 5))
Tel = S(f2) * D(L) * S(f1)
check("標準4(4) D(L)S(f1) = (1 − L/f1, L; −1/f1, 1)、左下 (L − f1 − f2)/(f1 f2)、右下 1 − L/f2", zero(D(L) * S(f1) - M([[1 - L / f1, L], [-1 / f1, 1]])) and zero(Tel[1, 0] - (L - f1 - f2) / (f1 * f2)) and zero(Tel[1, 1] - (1 - L / f2)))
check("標準4(4) L = f1 + f2 で左下 0、角 −f1/f2 倍。80 と 2.0 で L = 82 cm、−40 倍", zero(Tel.subs(L, f1 + f2)[1, 0]) and zero(Tel.subs(L, f1 + f2)[1, 1] + f1 / f2) and 80 + 2 == 82 and -R(80, 2) == -40)
check("標準4 確かめ f → ∞ で G → D(a + b)", zero(G.applyfunc(lambda q: sp.limit(q, f, sp.oo)) - D(a + b)))
r1 = go(*lens(*go(R(1), R(0), 12), 10), 60)
r2 = go(*lens(*go(R(1), -R(1, 12), 12), 10), 60)
check("標準4 確かめ 高さ 1 cm の点から出た2本の光が、どちらも −5 cm に届く", r1 == (-5, -R(1, 10)) and r2 == (-5, -R(1, 12)))
Gr = D(a) * S(f) * D(b)
check("標準4 誤り1 順を逆にすると右上は同じ（気づけない）、左上は 1 − a/f = −a/b", zero(Gr[0, 1] - G[0, 1]) and zero(Gr[0, 0] - (1 - a / f)))
Sp = M([[1, 0], [1 / f, 1]])
check("標準4 誤り2 左下を +1/f とすると右上は a + b + ab/f（いつも正）", zero((D(b) * Sp * D(a))[0, 1] - (a + b + a * b / f)))
ys = []
for y0 in (-R(1, 2), R(0), R(1, 2)):
    c1_ = lens(y0, R(1, 10), 4)
    ym = go(*c1_, 4)[0]
    o = lens(*go(*c1_, 5), 1)
    ys.append((ym, o[1]))
check("標準4 図2 f1 = 4、f2 = 1、角 0.1：3本とも焦点面の高さ 0.4 で交わり、出る角は −0.4（−4倍）", all(q == (R(2, 5), -R(2, 5)) for q in ys))

# ── 標準5　楕円を回る点の、変わらない2つの量 ─────────────────
om, m = sp.symbols("omega m", positive=True)
a11, a12, a21, a22 = sp.symbols("a11 a12 a21 a22", real=True)
Mm = M([[a11, a12], [a21, a22]])
rr = Mm * M([sp.cos(om * t), sp.sin(om * t)])
vv = rr.diff(t)
ss = sp.expand_trig(rr.subs(t, t + sp.pi / (2 * om)).applyfunc(sp.expand))
check("標準5 r(t) は m r'' = −k r（ω² = k/m）を満たす", zero(rr.diff(t, 2) + om**2 * rr))
check("標準5(1) det(r v) = ω det M、右の行列の行列式は ω", zero(rr.row_join(vv).det() - om * Mm.det()) and zero(M([[sp.cos(om * t), -om * sp.sin(om * t)], [sp.sin(om * t), om * sp.cos(om * t)]]).det() - om))
check("標準5(2) (2π/ω)(ω|det M|/2) = π|det M|", zero(2 * sp.pi / om * om * sp.Abs(Mm.det()) / 2 - sp.pi * sp.Abs(Mm.det())))
check("標準5(3) (r s) = M R(ωt)、行列式は det M、2乗の和は |a|² + |b|²", zero(rr.row_join(ss) - Mm * rot(om * t)) and zero(rr.row_join(ss).det() - Mm.det()) and zero(rr.dot(rr) + ss.dot(ss) - (a11**2 + a12**2 + a21**2 + a22**2)))
pq = M([[a11, a12]]) * rot(om * t)
check("標準5(3) M R(ωt) の1行目は、(p, q) を −ωt 回したもの", zero(pq.T - rot(-om * t) * M([a11, a12])))
check("標準5(4) v = ω s、運動エネルギー = k|s|²/2（k = mω²）", zero(vv - om * ss) and zero(m * vv.dot(vv) / 2 - m * om**2 * ss.dot(ss) / 2))
num = {a11: 3, a21: 0, a12: 1, a22: 2}
pos = [Mm.subs(num) * M([sp.cos(q), sp.sin(q)]) for q in (0, sp.pi / 4, sp.pi / 2, 3 * sp.pi / 4)]
check("標準5(5) 位置 (3, 0)、(4, 2)/√2 ≈ (2.83, 1.41)、(1, 2)、(−2, 2)/√2 ≈ (−1.41, 1.41)", pos[0] == M([3, 0]) and zero(pos[1] - M([4, 2]) / sp.sqrt(2)) and pos[2] == M([1, 2]) and zero(pos[3] - M([-2, 2]) / sp.sqrt(2)) and shown(pos[1][0], "2.83") and shown(pos[1][1], "1.41") and shown(-pos[3][0], "1.41"))
# 数値：速度を少しずつ変えて運動を追い、面積を足す
w = 1.7
px, py, vx, vy = 3.0, 0.0, 1.0 * w, 2.0 * w
nst = 200000
dt = 2 * math.pi / w / nst
area, traj = 0.0, []
for i in range(nst):
    vx -= w * w * px * dt / 2; vy -= w * w * py * dt / 2
    qx, qy = px + vx * dt, py + vy * dt
    area += (px * qy - py * qx) / 2
    px, py = qx, qy
    vx -= w * w * px * dt / 2; vy -= w * w * py * dt / 2
    traj.append((px, py))
quarter = nst // 4
inv = [(p_[0] ** 2 + p_[1] ** 2 + q_[0] ** 2 + q_[1] ** 2, p_[0] * q_[1] - p_[1] * q_[0]) for p_, q_ in ((traj[i], traj[i + quarter]) for i in range(0, 3 * quarter, 997))]
check("標準5(5) 運動を追った計算：1周の面積 6π ≈ 18.8 cm²、どの時刻でも2乗の和 14、行列式 6", near(area, 6 * math.pi, 1e-4) and shown(6 * sp.pi, "18.8") and all(near(p_, 14, 1e-4) and near(q_, 6, 1e-4) for p_, q_ in inv))
check("標準5(5) det M = 6、|a|² + |b|² = 9 + 5 = 14", Mm.subs(num).det() == 6 and 9 + (1 + 4) == 14)
check("標準5 確かめ 45°：2乗の和 20/2 + 8/2 = 14、行列式 (8 + 4)/2 = 6", R(20, 2) + R(8, 2) == 14 and R(4 * 2 + 2 * 2, 2) == 6 and zero(pos[1].row_join(pos[3]).det() - 6))
check("標準5 誤り1 |r|² は 9、10、5、4 と変わる", [sp.simplify(q.dot(q)) for q in pos] == [9, 10, 5, 4])
wr5 = rot(sp.pi / 4) * Mm.subs(num)
check("標準5 誤り2 R(45°)M の1列目 ≈ (2.12, 2.12)、面積と2乗の和は同じ 6 と 14（気づけない）", shown(wr5[0, 0], "2.12") and shown(wr5[1, 0], "2.12") and zero(wr5.det() - 6) and zero(sum(q**2 for q in wr5) - 14))
AA, BB = (sp.sqrt(26) + sp.sqrt(2)) / 2, (sp.sqrt(26) - sp.sqrt(2)) / 2
ds = [math.hypot(3 * math.cos(q * 1e-4) + math.sin(q * 1e-4), 2 * math.sin(q * 1e-4)) for q in range(62832)]
check("標準5 もう一歩 |r|² の時刻での微分は 2ω r·s（r と s が直交するとき、O からの距離が最大か最小）", zero(rr.dot(rr).diff(t) - 2 * om * rr.dot(ss)))
check("標準5 もう一歩 A² + B² = 14、AB = 6 から A ≈ 3.26、B ≈ 1.84 cm。原点からの距離の最大・最小と一致", zero(AA**2 + BB**2 - 14) and zero(AA * BB - 6) and shown(AA, "3.26") and shown(BB, "1.84") and near(max(ds), AA, 1e-6) and near(min(ds), BB, 1e-6))

# ── 標準6　斜めの基底の相棒 ──────────────────────────
F1, F2 = M([1, 1]), M([-1, 2])
P = F1.row_join(F2)
g1, g2 = M([2, 1]) / 3, M([-1, 1]) / 3
check("標準6(1) g1 = (2, 1)/3、g2 = (−1, 1)/3 が4つの条件を満たし、P⁻¹ の行。det P = 3", [g1.dot(F1), g1.dot(F2), g2.dot(F1), g2.dot(F2)] == [1, 0, 0, 1] and P.inv() == M([g1.T, g2.T]) and P.det() == 3)
X = M([1, 4])
check("標準6(2) x = (1, 4)：c1 = 2、c2 = 1、2f1 + f2 = x", (g1.dot(X), g2.dot(X)) == (2, 1) and 2 * F1 + F2 == X)
c1s, c2s = sp.symbols("c1 c2", real=True)
check("標準6(2) f1·x = 2c1 + c2（f1·f2 = 1）", zero(F1.dot(c1s * F1 + c2s * F2) - (2 * c1s + c2s)) and F1.dot(F2) == 1)
fs = sp.symbols("p1 p2 q1 q2", real=True)
ff1, ff2 = M(fs[:2]), M(fs[2:])
check("標準6(3) det(x, f2) = c1 det(f1, f2)（文字のまま）", zero((c1s * ff1 + c2s * ff2).row_join(ff2).det() - c1s * ff1.row_join(ff2).det()))
check("標準6(3) 面積 6 と 3、比 2", X.row_join(F2).det() == 6 and P.det() == 3)
nrm = M([2, 1]) / sp.sqrt(5)
check("標準6 図2 底辺 f2 からの高さ：f1 は 3/√5、x は 6/√5（2倍）。高さの足は (1.2, 0.6) と (2.4, 1.2)", nrm.dot(F2) == 0 and zero(nrm.dot(X) - 2 * nrm.dot(F1)) and zero(nrm.dot(F1) * nrm - M([R(6, 5), R(3, 5)])) and zero(nrm.dot(X) * nrm - M([R(12, 5), R(6, 5)])))
Q1, Q2, Q3 = M([1, 0, 1]), M([1, 2, 0]), M([0, 1, 1])
cr = Q2.cross(Q3)
sol6 = Q1.row_join(Q2).row_join(Q3).solve(M([1, 1, 5]))
check("標準6(4) f2 × f3 = (2, −1, 1)、体積 3、x との内積 6、c1 = 2。全部解いても (2, −1, 3)", cr == M([2, -1, 1]) and Q1.dot(cr) == 3 and M([1, 1, 5]).dot(cr) == 6 and sol6 == M([2, -1, 3]))
check("標準6(4) 空間の相棒 g1 = (2, −1, 1)/3 は、逆行列の1行目", Q1.row_join(Q2).row_join(Q3).inv()[0, :] == cr.T / 3)
ang = sp.symbols("phi", real=True)
O2 = rot(ang)
check("標準6(5) 正規直交基底なら P⁻¹ = Pᵀ（相棒は自分自身）", zero(O2.T * O2 - sp.eye(2)) and zero(sp.simplify(O2.inv()) - O2.T))
check("標準6 確かめ x − 2f1 = (−1, 1, 3) = −f2 + 3f3", M([1, 1, 5]) - 2 * Q1 == M([-1, 1, 3]) == -Q2 + 3 * Q3)
eps = sp.symbols("epsilon", positive=True)
Fe = M([1, 1]) * sp.cos(eps) + M([-1, 1]) * sp.sin(eps)  # f1 から角 ε だけ離れた、同じ大きさのベクトル
ge = F1.row_join(Fe).inv()[0, :]
check("標準6 確かめ f2 を f1 の向きに近づけると、行列式 → 0、相棒の大きさ → ∞", sp.limit(F1.row_join(Fe).det(), eps, 0) == 0 and sp.limit(sum(q**2 for q in ge), eps, 0, "+") == sp.oo)
check("標準6 誤り1 f1·x/|f1|² = 5/2、f2·x/|f2|² = 7/5、組み立てると (1.1, 5.3)", F1.dot(X) / F1.dot(F1) == R(5, 2) and F2.dot(X) / F2.dot(F2) == R(7, 5) and R(5, 2) * F1 + R(7, 5) * F2 == M([R(11, 10), R(53, 10)]))
check("標準6 誤り2 P⁻¹ の列 (2, −1)/3 と f2 の内積は −4/3", P.inv()[:, 0] == M([2, -1]) / 3 and (M([2, -1]) / 3).dot(F2) == -R(4, 3))

# ── 標準7　重心の運動と、三平方の定理 ─────────────────────
ms = sp.symbols("m1:4", positive=True)
vs = sp.symbols("v1:4", real=True)
ip = lambda u, w_, mm=ms: sum(p_ * q_ * r_ for p_, q_, r_ in zip(mm, u, w_))
V = ip((1, 1, 1), vs) / sum(ms)
rest = [q - V for q in vs]
check("標準7(1) 係数 V は重心の速度、残りは w1 に直交（運動量の和が 0）", zero(ip((1, 1, 1), rest)) and zero(V - sum(p_ * q_ for p_, q_ in zip(ms, vs)) / sum(ms)))
check("標準7(2) K = MV²/2 + K'（文字のまま）", zero(ip(vs, vs) / 2 - sum(ms) * V**2 / 2 - ip(rest, rest) / 2))
mm = (1, 2, 3)
w1, w2, w3 = (1, 1, 1), (2, -1, 0), (1, 1, -1)
check("標準7(3) たがいに直交、大きさの2乗はどれも6", [ip(p_, q_, mm) for p_, q_ in ((w1, w2), (w1, w3), (w2, w3))] == [0, 0, 0] and [ip(p_, p_, mm) for p_ in (w1, w2, w3)] == [6, 6, 6])
v7 = (7, 1, -1)
cs = [R(ip(p_, v7, mm), 6) for p_ in (w1, w2, w3)]
check("標準7(3) 係数 (1, 2, 2)、組み立てると (7, 1, −1)、K = 27 J", cs == [1, 2, 2] and M(w1) + 2 * M(w2) + 2 * M(w3) == M(v7) and 3 * (1 + 4 + 4) == 27 == R(ip(v7, v7, mm), 2))


def stick(vel, idx):
    """くっつく衝突：運動量の保存から共通の速度"""
    v_ = R(sum(mm[i] * vel[i] for i in idx), sum(mm[i] for i in idx))
    return tuple(v_ if i in idx else vel[i] for i in range(3))


va = stick(v7, (0, 1))
vb = stick(va, (0, 1, 2))
Kin = lambda u: R(ip(u, u, mm), 2)
check("標準7(4) 1回目のあと (3, 3, −1) = w1 + 2w3、2回目のあと (1, 1, 1)", va == (3, 3, -1) and M(w1) + 2 * M(w3) == M(va) and vb == (1, 1, 1))
check("標準7(4) 失うのは 12 J と 12 J、残り 3 J（27 → 15 → 3）", (Kin(v7), Kin(va), Kin(vb)) == (27, 15, 3) and 3 * 2**2 == 12)
J = sp.symbols("J", real=True)
check("標準7(4) 速度の変化 (−J, J/2, 0) = −(J/2)w2、(−J'/3, −J'/3, J'/3) = −(J'/3)w3", zero(M([-J, J / 2, 0]) + J / 2 * M(w2)) and zero(M([-J / 3, -J / 3, J / 3]) + J / 3 * M(w3)))
check("標準7 確かめ 直接の計算 (49 + 2 + 3)/2、(27 + 3)/2、6/2。3つの速度が等しければ K' = 0", (R(49 + 2 + 3, 2), R(27 + 3, 2), R(6, 2)) == (27, 15, 3) and all(q.subs({vs[1]: vs[0], vs[2]: vs[0]}).simplify() == 0 for q in rest))
check("標準7 誤り1 ふつうの平均 7/3 では MV = 14、本当の運動量は 6", R(7 + 1 - 1, 3) == R(7, 3) and 6 * R(7, 3) == 14 and 7 + 2 - 3 == 6)
check("標準7 誤り2 割り忘れると係数 6、12、12、1つ目の成分は 42", [ip(p_, v7, mm) for p_ in (w1, w2, w3)] == [6, 12, 12] and 6 + 2 * 12 + 12 == 42)
ve = M(w1) - 2 * M(w2) + 2 * M(w3)
check("標準7 もう一歩 弾性衝突では係数が 2 → −2：相対速度が逆、運動量とエネルギーは同じ", ve[0] - ve[1] == -(7 - 1) and ve[2] == -1 and ip(ve, w1, mm) == 6 and Kin(tuple(ve)) == 27)

# ── 標準8　色のつまみを、行列で作る ─────────────────────
s8, t8 = sp.symbols("s8 t8", real=True)
xs = M(sp.symbols("x1:4", real=True))
one = M([1, 1, 1])
n = one / sp.sqrt(3)


def knob(vec, q):
    """操作の言葉どおり：平均の灰色はそのまま、残りを q 倍"""
    mean = (vec[0] + vec[1] + vec[2]) / 3
    return mean * one + q * (vec - mean * one)


As = lambda q: q * I3 + (1 - q) / sp.Integer(3) * sp.ones(3)
check("標準8(1) (n·x)n は平均を3つ並べたもの、残りの和は 0", zero(n.dot(xs) * n - (sum(xs) / 3) * one) and zero(sum(xs - n.dot(xs) * n)))
cc = M([R(9, 10), R(3, 10), R(3, 10)])
check("標準8(1) (0.9, 0.3, 0.3) = (0.5, 0.5, 0.5) + (0.4, −0.2, −0.2)", knob(cc, 0) == one / 2 and cc - one / 2 == M([R(4, 10), -R(2, 10), -R(2, 10)]))
check("標準8(2) A_s は操作の言葉と一致、対角 (1 + 2s)/3、ほか (1 − s)/3", zero(As(s8) * xs - knob(xs, s8)) and zero(As(s8)[0, 0] - (1 + 2 * s8) / 3) and zero(As(s8)[0, 1] - (1 - s8) / 3))
P1 = n.row_join(M([1, -1, 0]) / sp.sqrt(2)).row_join(M([1, 1, -2]) / sp.sqrt(6))
turn = sp.eye(3); turn[1:, 1:] = rot(ang)
check("標準8(2) P diag(1, s, s) Pᵀ = A_s（加えた2つを好きな角だけ回しても同じ）", zero((P1 * turn).T * (P1 * turn) - I3) and zero((P1 * turn) * sp.diag(1, s8, s8) * (P1 * turn).T - As(s8)))
check("標準8(2) s = 1/2：(4 1 1; 1 4 1; 1 1 4)/6、(0.9, 0.3, 0.3) → (0.7, 0.4, 0.4)、6倍は (4.2, 2.4, 2.4)", As(R(1, 2)) == M([[4, 1, 1], [1, 4, 1], [1, 1, 4]]) / 6 and As(R(1, 2)) * cc == M([R(7, 10), R(4, 10), R(4, 10)]) and M([[4, 1, 1], [1, 4, 1], [1, 1, 4]]) * cc == M([R(42, 10), R(24, 10), R(24, 10)]))
check("標準8(3) A_s A_t = A_(st)、A_s⁻¹ = A_(1/s)、det = s²、A_0 の階数1、零になる組は2次元", zero(As(s8) * As(t8) - As(s8 * t8)) and zero(As(s8) * As(1 / s8) - I3) and zero(As(s8).det() - s8**2) and As(0).rank() == 1 and len(As(0).nullspace()) == 2 and As(0) == sp.ones(3) / 3)
wv = M([R(2, 10), R(7, 10), R(1, 10)])
W = M([wv.T, wv.T, wv.T])
Bs = lambda q: q * I3 + (1 - q) * W
check("標準8(4) B_s は「同じ明るさの灰色 + s × 残り」と一致し、明るさを変えない。重みの和は1", zero(Bs(s8) * xs - (wv.dot(xs) * one + s8 * (xs - wv.dot(xs) * one))) and zero(wv.dot(Bs(s8) * xs) - wv.dot(xs)) and sum(wv) == 1)
check("標準8(4) s = 0：赤 → 0.2、緑 → 0.7 の灰色、A_0 ではどちらも 1/3", Bs(0) * M([1, 0, 0]) == R(2, 10) * one and Bs(0) * M([0, 1, 0]) == R(7, 10) * one and As(0) * M([1, 0, 0]) == one / 3 == As(0) * M([0, 1, 0]))
r7 = M([7, -2, 0])
Pw = one.row_join(r7).row_join(M([1, 0, -2]))
check("標準8(4) (7, −2, 0) は明るさ 0、(1, 1, 1) との内積 5。P⁻¹ B_s P = diag(1, s, s)、PᵀP は単位行列でない", wv.dot(r7) == 0 and one.dot(r7) == 5 and zero(Pw.inv() * Bs(s8) * Pw - sp.diag(1, s8, s8)) and Pw.T * Pw != I3)
check("標準8 確かめ 行ごとの和が1、s = 1 で I、重みを 1/3 にすると A_s", zero(As(s8) * one - one) and zero(Bs(s8) * one - one) and As(1) == I3 == Bs(1) and zero(s8 * I3 + (1 - s8) * sp.ones(3) / 3 - As(s8)))
nb = Bs(R(1, 2)) * cc
check("標準8 確かめ 明るさ 0.42、B_(1/2) で (0.66, 0.36, 0.36)・明るさ 0.42、(0.7, 0.4, 0.4) は 0.46", wv.dot(cc) == R(42, 100) and nb == M([R(66, 100), R(36, 100), R(36, 100)]) and wv.dot(nb) == R(42, 100) and wv.dot(M([R(7, 10), R(4, 10), R(4, 10)])) == R(46, 100))
wr8 = P1.T * sp.diag(1, 0, 0) * P1 * one
check("標準8 誤り1 Pᵀ A' P とすると、灰色 (1, 1, 1) は約 (0.98, 1.20, 0.69)", shown(wr8[0], "0.98") and shown(wr8[1], "1.20") and shown(wr8[2], "0.69"))
check("標準8 誤り2 縦横逆の行列では、s = 0 で赤が (0.2, 0.7, 0.1)", W.T * M([1, 0, 0]) == wv)
perp = cc - n.dot(cc) * n
check("標準8 図1 n の向きの成分 0.866、直交する向き 0.490、(4) の灰色は 0.727", shown(n.dot(cc), "0.866") and shown(sp.sqrt(perp.dot(perp)), "0.490") and shown(R(42, 100) * sp.sqrt(3), "0.727"))

# ── 標準9　高い次数の x^n どうしは、ほとんど平行 ───────────────
X9 = sp.symbols("X", positive=True)
inn = lambda f_, g_: sp.integrate(sp.expand(f_ * g_), (X9, 0, 1))
good = True
for _i in range(40):
    pf = sum(random.randint(-5, 5) * X9**q for q in range(4))
    pg = sum(random.randint(-5, 5) * X9**q for q in range(4)) + 7 * X9**4
    h = pf - inn(pg, pf) / inn(pg, pg) * pg
    good &= inn(h, pg) == 0 and inn(h, h) == inn(pf, pf) - inn(pf, pg) ** 2 / inn(pg, pg) and inn(pf, pg) ** 2 <= inn(pf, pf) * inn(pg, pg)
check("標準9(1) 残り h は g に直交、|h|² = |f|² − ⟨f, g⟩²/|g|²、不等式（多項式40組）", good)
check("標準9(1) f = −3g なら等号", inn(-3 * X9**2, X9**2) ** 2 == inn(-3 * X9**2, -3 * X9**2) * inn(X9**2, X9**2))
check("標準9(2) ⟨x^m, x^n⟩ = 1/(m + n + 1)（m, n ≤ 12）", all(inn(X9**p_, X9**q_) == R(1, p_ + q_ + 1) for p_ in range(13) for q_ in range(13)))
nn = sp.symbols("n", nonnegative=True)
cos2 = lambda q: inn(X9**q, X9 ** (q + 1)) ** 2 / (inn(X9**q, X9**q) * inn(X9 ** (q + 1), X9 ** (q + 1)))
check("標準9(2) sin²θ_n = 1/(2n + 2)²（積分から n ≤ 12、文字でも）", all(1 - cos2(q) == R(1, (2 * q + 2) ** 2) for q in range(13)) and zero(1 - (2 * nn + 1) * (2 * nn + 3) / (2 * nn + 2) ** 2 - 1 / (2 * nn + 2) ** 2))
check("標準9(2) θ_0 = 30°、三角形の辺 1/√3、1/2、1/(2√3)", sp.asin(R(1, 2)) == sp.pi / 6 and inn(X9, X9) == R(1, 3) and inn(1, X9) == R(1, 2) and inn(X9 - R(1, 2), X9 - R(1, 2)) == R(1, 12) and zero(sp.sqrt(R(1, 12)) - 1 / (2 * sp.sqrt(3))) and R(1, 4) + R(1, 12) == R(1, 3))
check("標準9(3) sin θ_9 = 1/20、0.050 × 57.3 ≈ 2.9°、近似なしでも 2.9°", shown(R(1, 20) * R(573, 10), "2.9") and shown(sp.asin(R(1, 20)) * 180 / sp.pi, "2.9") and shown(180 / sp.pi, "57.3"))
dd = inn(X9**9 - X9**10, X9**9 - X9**10)
check("標準9(3) |x⁹ − x¹⁰|² = 1/19 − 2/20 + 1/21 = 1/3990、分子 210 − 399 + 190 = 1", dd == R(1, 3990) == R(1, 19) - R(2, 20) + R(1, 21) and 19 * 210 == 3990 and (R(3990, 19), 3990 * R(2, 20), R(3990, 21)) == (210, 399, 190))
check("標準9(3) 比の2乗 1/210、√210 ≈ 14.5、1/√210 ≈ 0.069（約7%）", dd / R(1, 19) == R(1, 210) and shown(sp.sqrt(210), "14.5") and shown(1 / sp.sqrt(210), "0.069") and shown(100 / sp.sqrt(210), "7") and shown(1 / R(145, 10), "0.069"))
e1f = sp.sqrt(19) * X9**9
hh = X9**10 - inn(e1f, X9**10) * e1f
e2f = hh / sp.sqrt(inn(hh, hh))
dc1, dc2 = sp.symbols("dc1 dc2", real=True)
check("標準9(4) 正規直交基底では |Δc1 e1 + Δc2 e2|² = Δc1² + Δc2²", zero(inn(dc1 * e1f + dc2 * e2f, dc1 * e1f + dc2 * e2f) - dc1**2 - dc2**2))
check("標準9(4) ずれ 10% は、係数を (1, −1) 動かした変化 7% より大きい（1.4 倍ほどまで動ける）", R(1, 10) > 1 / sp.sqrt(210) and near(0.1 * math.sqrt(210), 1.449, 1e-3))
check("標準9(4) α = β = 1 と (−0.4, 2.4) の違いは |x⁹| の10% より小さい（符号が逆でも見分けられない）", inn(R(14, 10) * (X9**9 - X9**10), R(14, 10) * (X9**9 - X9**10)) < R(1, 100) * inn(X9**9, X9**9) and 1 - R(14, 10) == -R(4, 10) and 1 + R(14, 10) == R(24, 10))
L9, L10 = 1 / sp.sqrt(19), 1 / sp.sqrt(21)
co = sp.sqrt(399) / 20
check("標準9 確かめ 0.2294 − 0.2179 = 0.0115、0.0109、合わせて 0.0158 = 1/√3990", shown(L9, "0.2294") and shown(L10 * co, "0.2179") and shown(L9 - L10 * co, "0.0115") and shown(L10 / 20, "0.0109") and shown(sp.sqrt((L9 - L10 * co) ** 2 + (L10 / 20) ** 2), "0.0158") and shown(1 / sp.sqrt(3990), "0.0158"))
check("標準9 確かめ n → ∞ で sin θ_n → 0", sp.limit(1 / (2 * nn + 2), nn, sp.oo) == 0)
check("標準9 誤り1 ⟨x⁹, x¹⁰⟩ = 1/20、大きさ約 0.23 と 0.22、cos θ_9 = √399/20 ≈ 0.9987", inn(X9**9, X9**10) == R(1, 20) and shown(L9, "0.23") and shown(L10, "0.22") and shown(co, "0.9987") and zero(co - R(1, 20) / (L9 * L10)))
check("標準9 誤り2 平方根を忘れると n = 0 で cos θ_0 = 3/2 > 1", R(1, 2) / (1 * R(1, 3)) == R(3, 2))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
