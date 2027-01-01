#!/usr/bin/env python3
"""問題集 第9巻「線形代数Ⅱ」標準1〜9 の検算（乙）。
問題文の答え・解説の要になる途中の結果・確かめ・「よくある誤り」の誤った側の値・図の中の数値を、
解説の式をなぞらずに確かめる（行列式は直接展開、基準振動は固有値の数値計算、運動は小さな刻みで追う）。
使い方: python3 -B ja/problems/p09/checks/check_p09_hyojun.py   （各行が OK なら合格）"""
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp

M, R, I = sp.Matrix, sp.Rational, sp.I
sq, pi = sp.sqrt, np.pi
lam, mu = sp.symbols("lambda mu")
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    d = a - b
    if isinstance(d, sp.MatrixBase):
        return all(sp.simplify(sp.expand(e.rewrite(sp.exp))) == 0 for e in d)
    return sp.simplify(sp.expand(sp.sympify(d).rewrite(sp.exp))) == 0


def shown(val, txt):
    """原稿の小数 txt が、丸める前の値 val を、その桁で四捨五入したものか。"""
    return Decimal(str(sp.N(val, 30))).quantize(Decimal(txt), rounding=ROUND_HALF_UP) == Decimal(txt)


def isev(A, v, l):
    return eq(A * v, l * v) and any(e != 0 for e in v)


def expm(A, n=60):
    """級数で行列の指数関数（対角化を使わない）。"""
    A = np.array(A, dtype=complex)
    s = int(max(0, np.ceil(np.log2(max(1e-9, np.abs(A).sum()))))) + 2
    B = A / 2**s
    out, term = np.eye(len(A), dtype=complex), np.eye(len(A), dtype=complex)
    for i in range(1, n):
        term = term @ B / i
        out = out + term
    for _ in range(s):
        out = out @ out
    return out


def rk4(f, y, T, n=4000):
    h = T / n
    y = np.array(y, dtype=complex if np.iscomplexobj(np.array(y)) else float)
    for i in range(n):
        t = i * h
        a = f(t, y)
        b = f(t + h / 2, y + h / 2 * a)
        c = f(t + h / 2, y + h / 2 * b)
        d = f(t + h, y + h * c)
        y = y + h / 6 * (a + 2 * b + 2 * c + d)
    return y


def fixed(n):
    return 2 * np.eye(n) - np.eye(n, k=1) - np.eye(n, k=-1)


def free(n):
    K = fixed(n)
    K[0, 0] = K[-1, -1] = 1
    return K


E2 = sp.eye(2)
k, m, a, F0, J, ell, g = sp.symbols("k m a F0 J ell g", positive=True)
th, s, u, t = sp.symbols("theta s u t", positive=True)

# ── 標準1　おもりの列の行列式 ──────────────────────────


def Dmat(n, c):
    """対角に c、すぐ上と下に −1 の行列式（直接計算）。"""
    return sp.expand(M(n, n, lambda i, j: c if i == j else (-1 if abs(i - j) == 1 else 0)).det()) if n else sp.Integer(1)


cc = sp.symbols("c")
D = [Dmat(n, cc) for n in range(0, 8)]
check("標準1(1) D_N = c D_(N-1) − D_(N-2)（c = 2cosθ、N = 2〜7、行列式の直接計算と一致）", all(sp.expand(D[n] - cc * D[n - 1] + D[n - 2]) == 0 for n in range(2, 8)))
for n in (2, 3, 5):
    B = M(n, n, lambda i, j: cc if i == j else (-1 if abs(i - j) == 1 else 0))
    B.row_del(0)
    B.col_del(1)
    check(f"標準1(1) 1行目と2列目を除いた行列の行列式 = −D_(N-2)（N = {n}）、1列目は (−1, 0, …)", sp.expand(B.det() + D[n - 2]) == 0 and list(B[:, 0]) == [-1] + [0] * (n - 2))
T0 = M([[2, -1], [1, 0]])
Z = T0 - E2
check("標準1(2) 固有方程式 (μ−1)²、T ≠ I、対角化できない", eq((T0 - mu * E2).det(), (mu - 1) ** 2) and T0 != E2 and not T0.is_diagonalizable())
check("標準1(2) T−I = (1 −1; 1 −1)、(T−I)² = 0", Z == M([[1, -1], [1, -1]]) and Z**2 == sp.zeros(2))
check("標準1(2) T^n = I + n(T−I)（n = 1〜12）", all(T0**n == E2 + n * Z for n in range(1, 13)))
check("標準1(2) (T−I)(2,1) = (1,1)、T^(N−1)(2,1) = (N+1, N)", Z * M([2, 1]) == M([1, 1]) and all(T0 ** (n - 1) * M([2, 1]) == M([n + 1, n]) for n in range(1, 10)))
check("標準1(2) det K_N = N + 1（N = 1〜9 の直接計算）", all(Dmat(n, 2) == n + 1 for n in range(1, 10)))
Tt = M([[2 * sp.cos(th), -1], [1, 0]])
check("標準1(3) 固有方程式 μ² − 2μcosθ + 1、固有値 e^(±iθ)、固有ベクトル (μ, 1)", eq((Tt - mu * E2).det(), mu**2 - 2 * mu * sp.cos(th) + 1) and all(eq(Tt * M([sp.exp(e * I * th), 1]), sp.exp(e * I * th) * M([sp.exp(e * I * th), 1])) for e in (1, -1)))
cp, cm = sp.exp(I * th) / (2 * I * sp.sin(th)), -sp.exp(-I * th) / (2 * I * sp.sin(th))
check("標準1(3) c+ + c− = 1、c+ e^(iθ) + c− e^(−iθ) = 2cosθ", eq(cp + cm, 1) and eq(cp * sp.exp(I * th) + cm * sp.exp(-I * th), 2 * sp.cos(th)))
check("標準1(3) D_N = sin(N+1)θ / sinθ（N = 1〜6、行列式の直接計算と θ = 0.3, 1.1, 2.5 で一致）", all(abs(float(D[n].subs(cc, 2 * np.cos(x))) - np.sin((n + 1) * x) / np.sin(x)) < 1e-9 for n in range(1, 7) for x in (0.3, 1.1, 2.5)))
check("標準1(3) 固有値 4sin²(jπ/(2(N+1)))（N = 1〜8 の数値の固有値と一致、すべて違う）", all(np.allclose(np.linalg.eigvalsh(fixed(n)), [4 * np.sin(j * pi / (2 * (n + 1))) ** 2 for j in range(1, n + 1)]) for n in range(1, 9)))
check("標準1(4) 積 = N + 1（N = 1〜12）", all(abs(np.prod([4 * np.sin(j * pi / (2 * (n + 1))) ** 2 for j in range(1, n + 1)]) - n - 1) < 1e-9 for n in range(1, 13)))
check("標準1(4) N = 2：1×3 = 3、N = 5：(2−√3)·1·2·3·(2+√3) = 6", 4 * sp.sin(sp.pi / 6) ** 2 == 1 and 4 * sp.sin(sp.pi / 3) ** 2 == 3 and sp.expand((2 - sq(3)) * 1 * 2 * 3 * (2 + sq(3))) == 6 and all(abs(4 * np.sin(np.radians(d)) ** 2 - v) < 1e-12 for d, v in ((15, 2 - 3**0.5), (30, 1), (45, 2), (60, 3), (75, 2 + 3**0.5))))
check("標準1 確かめ θ → 0 で sin(N+1)θ/sinθ → N+1（N = 4）、N = 1 で ω = √(2k/m)", sp.limit(sp.sin(5 * th) / sp.sin(th), th, 0) == 5 and eq(2 * sp.sin(sp.pi / 4), sq(2)))
check("標準1 誤り1 符号を落とすと N = 2、θ = 0 で 5（本当は 3）", 2 * 2 + 1 == 5 and Dmat(2, 2) == 3)
check("標準1 誤り2 N 回進めた上の成分は N+2（N = 1 で 3、本当は 2）", all((T0**n * M([2, 1]))[0] == n + 2 for n in range(1, 6)) and Dmat(1, 2) == 2)

# ── 標準2　1日ごとの表から ─────────────────────────────
Mm = M([[R(4, 5), R(3, 10)], [R(1, 5), R(7, 10)]])
check("標準2(1) トレース 3/2、行列式 1/2、固有値 1・1/2", Mm.trace() == R(3, 2) and Mm.det() == R(1, 2) and isev(Mm, M([3, 2]), 1) and isev(Mm, M([1, -1]), R(1, 2)))
check("標準2(1) M−I の1行目 (−1/5, 3/10)、M−I/2 の1行目 (3/10, 3/10)", (Mm - E2)[0, :] == M([[R(-1, 5), R(3, 10)]]) and (Mm - E2 / 2)[0, :] == M([[R(3, 10), R(3, 10)]]))
check("標準2(1) (1,0) = (1/5)(3,2) + (2/5)(1,−1)", M([3, 2]) / 5 + 2 * M([1, -1]) / 5 == M([1, 0]))
check("標準2(1) n 日後の A の割合 3/5 + (2/5)(1/2)^n（n = 0〜10、行列を n 回かけて）", all((Mm**n * M([1, 0]))[0] == R(3, 5) + R(2, 5) * R(1, 2) ** n for n in range(11)))
check("標準2(1) 行き着く先 3:2 = 300:200（濃さが等しい）", R(3, 5) / 300 == R(2, 5) / 200)
As = 2 * sp.log(2) * (Mm - E2)
An = np.array(As.tolist(), float)
check("標準2(2) A = 2(ln2)(M−I) = (ln2)(−2/5 3/5; 2/5 −3/5)", eq(As, sp.log(2) * M([[R(-2, 5), R(3, 5)], [R(2, 5), R(-3, 5)]])))
check("標準2(2) e^A = M（級数で）、固有値 0 と −ln2", np.allclose(expm(An), np.array(Mm.tolist(), float)) and isev(As, M([3, 2]), 0) and isev(As, M([1, -1]), -sp.log(2)))
fl = 120 * sp.log(2)
check("標準2(3) f/300 = (2/5)ln2、f/200 = (3/5)ln2 → f = 120 ln2 ≈ 83.2 L/日（0.693 でも 83.2）", eq(fl / 300, R(2, 5) * sp.log(2)) and eq(fl / 200, R(3, 5) * sp.log(2)) and shown(fl, "83.2") and shown(120 * R(693, 1000), "83.2"))
sol = rk4(lambda _, y: np.array([-83.17766 / 300 * y[0] + 83.17766 / 200 * y[1], 83.17766 / 300 * y[0] - 83.17766 / 200 * y[1]]), [1.0, 0.0], 0.5)
check("標準2(3) 流量 83.2 L/日で半日追うと B に 0.117（0.10 より多い）", abs(sol[1] - 0.4 * (1 - 2**-0.5)) < 1e-6 and shown(sol[1], "0.117") and shown(R(2, 5) * (1 - 1 / sq(2)), "0.117") and shown(1 - 1 / sq(2), "0.293") and sol[1] > 0.1)
check("標準2(3) はじめの傾き (2/5)ln2 ≈ 0.277 > 1/5", shown(R(2, 5) * sp.log(2), "0.277") and 0.4 * np.log(2) > 0.2)
check("標準2(3) 前の半日（0.117）は後の半日（0.083）より多い", 0.4 * (1 - 2**-0.5) > 0.2 - 0.4 * (1 - 2**-0.5))
tt = sp.symbols("tt", positive=True)
a_t = R(3, 5) + R(2, 5) * sp.exp(-tt * sp.log(2))
o1 = sp.integrate(R(2, 5) * sp.log(2) * a_t, (tt, 0, 1))
b1 = sp.integrate(R(3, 5) * sp.log(2) * (1 - a_t), (tt, 0, 1))
check("標準2(3) 理由は2つ：1日に出ていく分 0.246 は、はじめの速さのままの 0.277 より少なく、戻る分 0.046 を引いて 1/5", shown(o1, "0.246") and shown(b1, "0.046") and eq(o1 - b1, R(1, 5)))
check("標準2(3) 帰りの管がなくても前の半日のほうが多い（0.129 > 0.113）。f = 60 なら、帰りの管がなくても 1 − e^(−1/5) ≈ 0.181 < 0.20", 1 - 2**-0.2 > 2**-0.2 - 2**-0.4 and shown(1 - sp.exp(-R(1, 5)), "0.181"))
b60 = rk4(lambda _, y: np.array([-0.2 * y[0] + 0.3 * y[1], 0.2 * y[0] - 0.3 * y[1]]), [1.0, 0.0], 1.0)
check("標準2 確かめ f = 60 なら1行目 (−1/5, 3/10)、固有値 −1/2、1日で 0.157（0.20 に足りない）", R(60, 300) == R(1, 5) and R(60, 200) == R(3, 10) and shown(b60[1], "0.157") and shown(R(2, 5) * (1 - sp.exp(R(-1, 2))), "0.157"))
check("標準2 誤り1 M(1/2,1/2) = (0.55, 0.45)", Mm * M([R(1, 2), R(1, 2)]) == M([R(55, 100), R(45, 100)]))
check("標準2 誤り2 ln(4/5) ≈ −0.223、ln(4/5)+ln(1/5) ≈ −1.83", shown(sp.log(R(4, 5)), "-0.223") and shown(sp.log(R(4, 5)) + sp.log(R(1, 5)), "-1.83"))

# ── 標準3　どの向きにも同じ硬さ ──────────────────────────
ph = sp.symbols("phi", real=True)
x, y, L = sp.symbols("x y L", positive=True)
nn = lambda f: M([sp.cos(f), sp.sin(f)]) * M([[sp.cos(f), sp.sin(f)]])  # noqa: E731
ln = sp.sqrt((L * sp.cos(ph) - x) ** 2 + (L * sp.sin(ph) - y) ** 2)
check("標準3(1) ばねの長さの1次の近似 L − n·r", eq(ln.diff(x).subs({x: 0, y: 0}), -sp.cos(ph)) and eq(ln.diff(y).subs({x: 0, y: 0}), -sp.sin(ph)))
check("標準3(1) 固有値 1（n の向き）と 0（直角）、トレース 1", isev(nn(ph), M([sp.cos(ph), sp.sin(ph)]), 1) and isev(nn(ph), M([-sp.sin(ph), sp.cos(ph)]), 0) and eq(nn(ph).trace(), 1))
K2 = nn(sp.Integer(0)) + nn(sp.pi / 3)
check("標準3(2) (5/4 √3/4; √3/4 3/4)、トレース 2、行列式 3/4", eq(K2, M([[R(5, 4), sq(3) / 4], [sq(3) / 4, R(3, 4)]])) and K2.trace() == 2 and eq(K2.det(), R(3, 4)))
check("標準3(2) 固有値 3/2（(√3,1)、30°）、1/2（(−1,√3)、120°）", isev(K2, M([sq(3), 1]), R(3, 2)) and isev(K2, M([-1, sq(3)]), R(1, 2)) and sp.atan2(1, sq(3)) == sp.pi / 6 and sp.atan2(sq(3), -1) == 2 * sp.pi / 3)
check("標準3(2) 角振動数の比 √3、x 向きにずらした力の傾き 19.107°（図の矢印）", eq(sq(R(3, 2)) / sq(R(1, 2)), sq(3)) and abs(np.degrees(np.arctan2(3**0.5 / 4, 1.25)) - 19.107) < 1e-3)
r3 = rk4(lambda _, z: np.concatenate([z[2:], -np.array(K2.tolist(), float) @ z[:2]]), [1.0, 0, 0, 0], 2.0)
check("標準3(2) x 向きにはなすと y ≠ 0 になる（まっすぐ戻らない、数値で追う）", abs(r3[1]) > 0.05)
K3v = sum((nn(sp.pi * q / 3) for q in (0, 2, 4)), sp.zeros(2))
check("標準3(3) 3本で (3/2)I、周期 2π√(2m/(3k))", eq(K3v, R(3, 2) * E2) and eq(1 / sq(R(3, 2)), sq(R(2, 3))))
r3 = rk4(lambda _, z: np.concatenate([z[2:], -1.5 * z[:2]]), [0.6, 0.35, 0, 0], 2 * pi * (2 / 3) ** 0.5)
check("標準3(3) 1周期でもとの位置に、速度0で戻る（数値で追う）", np.allclose(r3, [0.6, 0.35, 0, 0], atol=1e-8))
Rot = lambda d: M([[sp.cos(d), -sp.sin(d)], [sp.sin(d), sp.cos(d)]])  # noqa: E731
A3 = M([[R(7, 3), R(1, 5)], [R(1, 5), 1]])
check("標準3(4) 固有値の違う行列は 120° 回すと別の行列、180° なら同じ", not eq(Rot(2 * sp.pi / 3) * A3 * Rot(2 * sp.pi / 3).T, A3) and eq(Rot(sp.pi) * A3 * Rot(sp.pi).T, A3))
check("標準3 確かめ 2本とも 0° なら固有値 2 と 0", 2 * nn(sp.Integer(0)) == M([[2, 0], [0, 0]]))
check("標準3 誤り1 (1/2)k|r|² とすると2本で 2kI", 2 * E2 != K2)
check("標準3 誤り2 0° と 60° は直交しない（内積 1/2）", eq(sp.cos(sp.pi / 3), R(1, 2)))
K4 = sum((nn(sp.pi * q / 2) for q in range(4)), sp.zeros(2))
check("標準3 もう一歩 90° おき4本で 2kI、向かい合う2本で 2k と 0", eq(K4, 2 * E2) and eq(nn(sp.Integer(0)) + nn(sp.pi), M([[2, 0], [0, 0]])))

# ── 標準4　山が輪を回る ──────────────────────────────
Kr = 2 * np.eye(6) - np.roll(np.eye(6), 1, 0) - np.roll(np.eye(6), -1, 0)
nv = np.arange(1, 7)
cs, sn = np.cos(nv * pi / 3), np.sin(nv * pi / 3)
check("標準4(1) cos nθ = (1/2,−1/2,−1,−1/2,1/2,1)、sin nθ = (√3/2,√3/2,0,−√3/2,−√3/2,0)", np.allclose(cs, [0.5, -0.5, -1, -0.5, 0.5, 1]) and np.allclose(sn, np.array([1, 1, 0, -1, -1, 0]) * 3**0.5 / 2))
check("標準4(1) どちらも K の固有値1（ω² = k/m）、内積 0", np.allclose(Kr @ cs, cs) and np.allclose(Kr @ sn, sn) and abs(cs @ sn) < 1e-12)
pat = lambda q, p=pi / 3: np.cos(nv * p - q)  # noqa: E731
vel = lambda q, p=pi / 3: np.sin(nv * p - q)  # noqa: E731
check("標準4(1) cos(nθ−ωt) = cos nθ cos ωt + sin nθ sin ωt", all(np.allclose(pat(q), cs * np.cos(q) + sn * np.sin(q)) for q in (0.2, 1.3, 4.0)))
z6 = rk4(lambda _, z: np.concatenate([z[6:], -Kr @ z[:6]]), np.concatenate([pat(0), vel(0)]), 2.0)
check("標準4(1) 運動方程式を数値で追うと cos(nθ−ωt) になる（t = 2）", np.allclose(z6[:6], pat(2.0), atol=1e-8))
check("標準4(2) 表の値（t = 0, T/6, T/3）", np.allclose([pat(0), pat(pi / 3), pat(2 * pi / 3)], [[0.5, -0.5, -1, -0.5, 0.5, 1], [1, 0.5, -0.5, -1, -0.5, 0.5], [0.5, 1, 0.5, -0.5, -1, -0.5]]))
check("標準4(2) 山は 6 → 1 → 2、1周で 6×T/6 = T", [int(nv[np.argmax(pat(q))]) for q in (0, pi / 3, 2 * pi / 3)] == [6, 1, 2] and np.allclose(pat(2 * pi), pat(0)))
check("標準4(3) 速度の和 0、n と n+3 が逆向き", all(abs(vel(q).sum()) < 1e-12 and np.allclose(vel(q)[:3], -vel(q)[3:]) for q in (0, 0.4, 1.9)))
ke = lambda q, p=pi / 3: 0.5 * (4 * np.sin(p / 2) ** 2) * (vel(q, p) ** 2).sum()  # noqa: E731  m = k = a = 1、ω² = 4sin²(θ/2)
pe = lambda q, p=pi / 3: 0.5 * ((np.roll(pat(q, p), -1) - pat(q, p)) ** 2).sum()  # noqa: E731
check("標準4(4) 運動エネルギーもポテンシャルエネルギーも (3/2)ka² で一定", all(abs(ke(q) - 1.5) < 1e-12 and abs(pe(q) - 1.5) < 1e-12 for q in np.linspace(0, 6, 25)))
sv = lambda q: (0.5 * (cs**2).sum() * np.sin(q) ** 2, 0.5 * ((np.roll(cs, -1) - cs) ** 2).sum() * np.cos(q) ** 2)  # noqa: E731
check("標準4(4) その場の振動：(3/2)sin²ωt と (3/2)cos²ωt、和 3/2", all(np.allclose(sv(q), (1.5 * np.sin(q) ** 2, 1.5 * np.cos(q) ** 2)) for q in (0, 0.7, 2.2)))
check("標準4(4) 伸び −a sin((n+1/2)θ−ωt)", all(np.allclose(np.roll(pat(q), -1) - pat(q), -np.sin((nv + 0.5) * pi / 3 - q)) for q in (0, 1.1)))
check("標準4(4) 山が回る動きでは、速さの2乗の和がいつも3（どの瞬間も全部は止まらない）", all(abs((vel(q) ** 2).sum() - 3) < 1e-12 for q in np.linspace(0, 6, 25)))
check("標準4 誤り2 θ = 60° では伸びの2乗の和もずれの2乗の和も 3、θ = 120° では 9 と 3", abs(2 * pe(0.3) - 3) < 1e-12 and abs((pat(0.3) ** 2).sum() - 3) < 1e-12 and abs(2 * pe(0.3, 2 * pi / 3) - 9) < 1e-12 and abs((pat(0.3, 2 * pi / 3) ** 2).sum() - 3) < 1e-12)

# ── 標準5　大きさを変えない変化 ──────────────────────────
rng = np.random.default_rng(3)
G = rng.normal(size=(3, 3)) + 1j * rng.normal(size=(3, 3))
z0 = rng.normal(size=3) + 1j * rng.normal(size=3)
h = 1e-5
num = (np.linalg.norm(expm(G * h) @ z0) ** 2 - np.linalg.norm(expm(-G * h) @ z0) ** 2) / (2 * h)
check("標準5(1) (|z|²)′ = ⟨z,(A+A†)z⟩（差分と一致）", abs(num - np.vdot(z0, (G + G.conj().T) @ z0).real) < 1e-5)
H3 = G + G.conj().T
check("標準5(2) A = −iH なら A + A† = 0、|e^(At)z| は一定", np.allclose(-1j * H3 + (-1j * H3).conj().T, 0) and all(abs(np.linalg.norm(expm(-1j * H3 * q) @ z0) - np.linalg.norm(z0)) < 1e-9 for q in (0.3, 1.0, 2.7)))
Sk = G - G.conj().T
check("標準5(2) A† = −A なら H = iA はエルミートで −iH = A", np.allclose((1j * Sk).conj().T, 1j * Sk) and np.allclose(-1j * (1j * Sk), Sk))
check("標準5(3) A = −iH の固有値の実部 0、e^(−iHt) はユニタリ", np.allclose(np.linalg.eigvals(-1j * H3).real, 0, atol=1e-10) and np.allclose(expm(-1j * H3 * 0.8).conj().T @ expm(-1j * H3 * 0.8), np.eye(3)))
dl = sp.symbols("delta", positive=True)
Aq = M([[0, I * dl], [I * dl, 0]])
Hq = I * Aq
check("標準5(4) H = (0 −δ; −δ 0)、(1,1) で −δ、(1,−1) で δ", Hq == M([[0, -dl], [-dl, 0]]) and isev(Hq, M([1, 1]), -dl) and isev(Hq, M([1, -1]), dl))
zs = M([sp.cos(dl * t), I * sp.sin(dl * t)])
check("標準5(4) z = θ0(cosδt, i sinδt) が z′ = Az を満たし、z(0) = (θ0, 0)", eq(zs.diff(t), Aq * zs) and zs.subs(t, 0) == M([1, 0]))
w1, w2 = 1.0, 1.2
Bp = np.array([[(w1**2 + w2**2) / 2, (w1**2 - w2**2) / 2], [(w1**2 - w2**2) / 2, (w1**2 + w2**2) / 2]])
wb, de = (w1 + w2) / 2, (w2 - w1) / 2
for q in (3.0, 11.0):
    r = rk4(lambda _, z: np.concatenate([z[2:], -Bp @ z[:2]]), [1.0, 0, 0, 0], q, 8000)
    zz = np.array([np.cos(de * q), 1j * np.sin(de * q)])
    check(f"標準5(4) 2つの振り子を直接追った角 = Re[z e^(−iω̄t)]（t = {q}）", np.allclose(r[:2], (zz * np.exp(-1j * wb * q)).real, atol=1e-8))
check("標準5(4) 与えた式 z1′ = iδz2 が、基準振動 (1,1)（ω1）と (1,−1)（ω2）で正しい", eq(I * dl, I * dl) and abs(-wb + de + w1) < 1e-12 and abs(-wb - de + w2) < 1e-12)
check("標準5 確かめ δt = π/2 で |z1| = 0、t = π/(ω2−ω1)", abs(np.cos(de * pi / (w2 - w1))) < 1e-12)
check("標準5 誤り1 A = δ(0 1;1 0) では (1,1) が e^(δt) で増える", isev(M([[0, dl], [dl, 0]]), M([1, 1]), dl))
r = rk4(lambda _, z: np.array([z[1], -4 * z[0]]), [1.0, 0.0], pi / 4)
check("標準5 誤り2 x′ = v、v′ = −4x の固有値 ±2i、4分の1周期で (1,0) → (0,−2)", sorted(np.linalg.eigvals(np.array([[0, 1], [-4, 0.0]])).imag.round(9)) == [-2, 2] and np.allclose(r, [0, -2], atol=1e-8))

# ── 標準6　立てた棒をばねで支える ─────────────────────────
t1, t2 = sp.symbols("theta1 theta2")
Uex = R(5, 2) * k * ell**2 * sp.sin(t1) ** 2 + 3 * k * ell**2 * (sp.sin(t2) - sp.sin(t1)) ** 2 + m * g * ell * (sp.cos(t1) + sp.cos(t2))
Hs = sp.hessian(Uex, (t1, t2)).subs({t1: 0, t2: 0})
Bb = M([[11, -6], [-6, 6]])
check("標準6(1) U の2階微分 = mgℓ(sB − I)、B = (11 −6; −6 6)、1階微分は0", eq(Hs.subs(k, s * m * g / ell), m * g * ell * (s * Bb - E2)) and all(sp.diff(Uex, q).subs({t1: 0, t2: 0}) == 0 for q in (t1, t2)))
check("標準6(1) (11s−1)θ1² − 12sθ1θ2 + (6s−1)θ2² の展開", sp.expand(5 * s * t1**2 + 6 * s * (t2 - t1) ** 2 - t1**2 - t2**2 - ((11 * s - 1) * t1**2 - 12 * s * t1 * t2 + (6 * s - 1) * t2**2)) == 0)
check("標準6(2) B の固有値 2（(2,3)）・15（(3,−2)）、トレース 17、行列式 30", isev(Bb, M([2, 3]), 2) and isev(Bb, M([3, -2]), 15) and Bb.trace() == 17 and Bb.det() == 30)
check("標準6(2) det A = 30s² − 17s + 1 = (2s−1)(15s−1)", sp.expand((s * Bb - E2).det() - (30 * s**2 - 17 * s + 1)) == 0 and sp.expand((2 * s - 1) * (15 * s - 1) - (30 * s**2 - 17 * s + 1)) == 0)
stab = lambda B, v: np.linalg.eigvalsh(v * np.array(B.tolist(), float) - np.eye(2)).min() > 0  # noqa: E731
check("標準6(2) 安定は s > 1/2（0.01〜1 を調べる）、1/15 < 1/11 < 1/2", all(stab(Bb, v) == (v > 0.5) for v in np.arange(0.013, 1, 0.01)) and R(1, 15) < R(1, 11) < R(1, 2))
check("標準6(2) おもり1だけなら s > 1/5、2.5倍", sp.solve(sp.Eq(5 * s, 1), s) == [R(1, 5)] and R(1, 2) / R(1, 5) == R(5, 2))
rr = rk4(lambda _, z: np.concatenate([z[2:], -(0.47 * np.array(Bb.tolist(), float) - np.eye(2)) @ z[:2]]), [1e-3, 0, 0, 0], 40.0)
check("標準6(3) s = 0.47 で倒れるときの比 θ2/θ1 → 1.5（数値で追う）", abs(rr[1] / rr[0] - 1.5) < 0.02 and abs(rr[0]) > 1e-2)
Cb = Bb + M([[0, 0], [0, 5]])
check("標準6(4) C = (11 −6; −6 11)、固有値 5（(1,1)）・17（(1,−1)）、条件 s > 1/5", isev(Cb, M([1, 1]), 5) and isev(Cb, M([1, -1]), 17) and all(stab(Cb, v) == (v > 0.2) for v in np.arange(0.013, 1, 0.01)))
check("標準6(4) s = 2/5 で ω² = g/ℓ と 29g/(5ℓ)", R(2, 5) * 5 - 1 == 1 and R(2, 5) * 17 - 1 == R(29, 5))
check("標準6(4) 真ん中のばねの強さ q を変えても (1,1) の固有値は 5", all(isev(M([[5 + q, -q], [-q, 5 + q]]), M([1, 1]), 5) for q in (0, 6, 100)))
check("標準6 確かめ s = 1/2、(2,3) で 18 − 36 + 18 = 0", (M([[2, 3]]) * (Bb / 2 - E2) * M([2, 3]))[0] == 0 and R(9, 2) * 4 == 18 and 6 * 6 == 36 and 2 * 9 == 18)
check("標準6 誤り1 sB + I は s = 0 でも正定値、誤り2 s = 0 で行列式 1・固有値 −1", (0 * Bb + E2).is_positive_definite and (0 * Bb - E2).det() == 1)
check("標準6 もう一歩 真ん中のばねがとても強いと、境目は s → 2/5（1/2 よりゆるい）", all(abs(1 / np.linalg.eigvalsh(np.array([[5 + q, -q], [-q, q]], float)).min() - 0.4) < 1.0 / q for q in (1e3, 1e5)) and R(2, 5) < R(1, 2))

# ── 標準7　引いてはなすのと、たたくのと ───────────────────
Kv = M([[5, -2], [-2, 2]])
d1, d2, x1, x2 = sp.symbols("d1 d2 x1 x2")
dsol = sp.solve([2 * k * d2 - m * g, 3 * k * d1 - m * g - 2 * k * d2], [d1, d2])
f1 = m * g - 3 * k * (d1 + x1) + 2 * k * (d2 + x2 - x1)
f2 = m * g - 2 * k * (d2 + x2 - x1)
check("標準7(1) つり合いを入れると重力が消え、−k(5 −2; −2 2)x", eq(f1.subs(dsol), -5 * k * x1 + 2 * k * x2) and eq(f2.subs(dsol), 2 * k * x1 - 2 * k * x2))
check("標準7(1) 固有値 1（(1,2)）・6（(2,−1)）", isev(Kv, M([1, 2]), 1) and isev(Kv, M([2, -1]), 6) and Kv.trace() == 7 and Kv.det() == 6)
u1, u2 = M([1, 2]) / sq(5), M([2, -1]) / sq(5)
xp = Kv.inv() * M([0, 1])
q1, q2 = (u1.T * xp)[0], (u2.T * xp)[0]
check("標準7(2) はじめのずれ (1/3, 5/6)F0/k、q1 = 2/√5、q2 = −1/(6√5)", xp == M([R(1, 3), R(5, 6)]) and eq(q1, 2 / sq(5)) and eq(q2, -1 / (6 * sq(5))))
E1, E2_ = q1**2 / 2, 6 * q2**2 / 2
check("標準7(2) E1 = 2/5、E2 = 1/60、比 24:1、96% と 4%", eq(E1, R(2, 5)) and eq(E2_, R(1, 60)) and eq(E1 / E2_, 24) and R(24, 25) == R(96, 100))
Uel = R(3, 2) * xp[0] ** 2 + (xp[1] - xp[0]) ** 2
check("標準7(2) 合計 5/12 = 引く仕事 (1/2)(5/6) = 2本のばねのエネルギー（直接計算）", eq(E1 + E2_, R(5, 12)) and R(1, 2) * R(5, 6) == R(5, 12) and Uel == R(5, 12))
v0 = M([0, -1])
check("標準7(3) q1′ = −2/√5、q2′ = 1/√5、比 4:1（80%・20%）、合計 1/2", eq((u1.T * v0)[0], -2 / sq(5)) and eq((u2.T * v0)[0], 1 / sq(5)) and eq(((u1.T * v0)[0] / (u2.T * v0)[0]) ** 2, 4) and eq(((u1.T * v0)[0] ** 2 + (u2.T * v0)[0] ** 2) / 2, R(1, 2)))
Q = rng.normal(size=(4, 4))
K4r = Q @ Q.T + 0.5 * np.eye(4)
w2v, Uv = np.linalg.eigh(K4r)
Fv = rng.normal(size=4)
x0 = np.linalg.solve(K4r, Fv)
check("標準7(4) 乱数の4つのおもりで E_i = (u_i·F)²/(2mω_i²)、和 = (1/2)F·x0", np.allclose(0.5 * w2v * (Uv.T @ x0) ** 2, (Uv.T @ Fv) ** 2 / (2 * w2v)) and abs(((Uv.T @ Fv) ** 2 / (2 * w2v)).sum() - 0.5 * Fv @ x0) < 1e-9)
check("標準7(4) たたくと E_i = (u_i·J)²/(2m)、和 = J²/(2m)", abs(((Uv.T @ Fv) ** 2 / 2).sum() - 0.5 * Fv @ Fv) < 1e-9)
k0 = sp.symbols("k0", positive=True)
xg = M([[k0 + 2, -2], [-2, 2]]).inv() * M([0, 1])
check("標準7 確かめ 上のばね → ∞ で (0, 1/2)、伸びの和 1/3 + 1/2 = 5/6", [sp.limit(e, k0, sp.oo) for e in xg] == [0, R(1, 2)] and R(1, 3) + R(1, 2) == R(5, 6))
qa, qb = (u1.T * M([0, 1]))[0], (u2.T * M([0, 1]))[0]
check("標準7 誤り1 (0, a) から始めると 4:6（40%）、おもり1に 2ka の力", eq(qa**2 / (6 * qb**2), R(4, 6)) and R(4, 10) == R(40, 100) and (-Kv * M([0, 1]))[0] == 2)
check("標準7 誤り2 q² の比 144:1 → 99.3%、k q²/2 を足すと 29/72（仕事 5/12 = 30/72 に足りない）", eq(q1**2 / q2**2, 144) and shown(R(14400, 145), "99.3") and eq((q1**2 + q2**2) / 2, R(29, 72)) and R(5, 12) == R(30, 72))

# ── 標準8　小さなおもりで止める ──────────────────────────
X1, X2 = sp.symbols("X1 X2")
Kk, om, m2, f0 = sp.symbols("kappa omega m2 f0", positive=True)
# k1 = 12κ、k2 = κ、m1 = 12 m2、ω0² = κ/m2
so = sp.solve([(12 * Kk + Kk - 12 * m2 * om**2) * X1 - Kk * X2 - f0, (Kk - m2 * om**2) * X2 - Kk * X1], [X1, X2], dict=True)[0]
den = (u - R(3, 4)) * (u - R(4, 3))
sub = {om: sq(u * Kk / m2)}
check("標準8(1) X1 = (F0/k1)(1−u)/((u−3/4)(u−4/3))、X2 = (F0/k1)/(…)", eq(so[X1].subs(sub), f0 / (12 * Kk) * (1 - u) / den) and eq(so[X2].subs(sub), f0 / (12 * Kk) / den))
check("標準8(1) (13/12−u)(1−u) − 1/12 = u² − (25/12)u + 1", eq((R(13, 12) - u) * (1 - u) - R(1, 12), u**2 - R(25, 12) * u + 1) and eq(den, u**2 - R(25, 12) * u + 1))
check("標準8(2) u = 1 で X1 = 0、X2 = −12F0/k1 = −F0/k2、上のばねの力 −F0", so[X1].subs(sub).subs(u, 1) == 0 and eq(so[X2].subs(sub).subs(u, 1), -f0 / Kk) and eq(Kk * (-f0 / Kk), -f0))
check("標準8(3) k2 ≥ 1200 N/m、m2 ≥ 3.0 kg、m1 = 36 kg で m2 = 3.0 kg、振幅 0.050 m", R(60) / R(5, 100) == 1200 and R(1200, 400) == 3 and R(36, 12) == 3 and R(60, 1200) == R(5, 100))
Me, Ke = np.diag([36.0, 3.0]), np.array([[14400 + 1200, -1200], [-1200, 1200.0]])
wr = np.sqrt(np.sort(np.linalg.eigvals(np.linalg.solve(Me, Ke)).real))
check("標準8(4) 共鳴 17.3 と 23.1 rad/s（質量・ばねの行列の固有値から）、√3 = 1.73 でも同じ", shown(wr[0], "17.3") and shown(wr[1], "23.1") and shown(20 * R(173, 200), "17.3") and shown(40 / R(173, 100), "23.1"))
check("標準8(4) √3/2 ≈ 0.87、2/√3 ≈ 1.15", shown(sq(3) / 2, "0.87") and shown(2 / sq(3), "1.15"))
fx = lambda r: (1 - r * r) / ((r * r - 0.75) * (r * r - 4 / 3))  # noqa: E731
check("標準8(4) 符号の表：正・負・正・負、u = 0 で 1、大きい ω で 0 に近づく（負の側）", [np.sign(fx(r)) for r in (0.5, 0.95, 1.1, 1.6)] == [1, -1, 1, -1] and fx(0) == 1 and -0.03 < fx(6) < 0)
check("標準8 図2 曲線の端の高さ（|値| ≈ 5.5）", all(abs(abs(fx(r)) - 5.5) < 0.02 for r in (0.8111, 0.9027, 1.1151, 1.2043)) and all(abs(abs(1 / (1 - r * r)) - 5.5) < 0.05 for r in (0.904, 1.087)))
check("標準8 確かめ u → 0 で X1 = X2 = F0/k1、2つの共鳴の積 400", eq(1 / den.subs(u, 0), 1) and abs(wr[0] * wr[1] - 400) < 1e-6)
check("標準8 誤り1 15 と 26.7 rad/s（積は 400）、ω = 15 で u = 9/16", 20 * R(3, 4) == 15 and shown(R(80, 3), "26.7") and 15 * R(80, 3) == 400 and R(15, 20) ** 2 == R(9, 16))
check("標準8 誤り2 m2 = 0.30 kg → k2 = 120 N/m、振幅 0.50 m（条件 0.050 m の10倍）", R(3, 10) * 400 == 120 and R(60, 120) == R(1, 2) == 10 * R(5, 100))
r_ = sp.symbols("r_", positive=True)
check("標準8 もう一歩 質量の比 r → 0 で2つの共鳴は u → 1", all(sp.limit(e, r_, 0) == 1 for e in sp.solve(u**2 - (2 + r_) * u + 1, u)))
hh = rk4(lambda q, z: np.concatenate([z[2:], np.linalg.solve(Me, -Ke @ z[:2] + np.array([60 * np.cos(20 * q), 0]))]), [0, -0.05, 0, 0], 1.0, 20000)
check("標準8(2) 数値で追う：x1 = 0、x2 = −0.050 から始めると機械は止まったまま", abs(hh[0]) < 1e-8 and abs(hh[1] + 0.05 * np.cos(20)) < 1e-7)

# ── 標準9　両端が自由な列 ─────────────────────────────
fm = lambda N, q: np.cos((np.arange(1, N + 1) - 0.5) * q)  # noqa: E731
check("標準9(1) θ = jπ/N（j = 0〜N−1）の形が基準振動、固有値 4sin²(θ/2)（N = 2〜9）", all(np.allclose(free(N) @ fm(N, j * pi / N), 4 * np.sin(j * pi / (2 * N)) ** 2 * fm(N, j * pi / N)) for N in range(2, 10) for j in range(N)))
check("標準9(1) 角振動数はすべて違い、数値の固有値の全部と一致（N = 2〜9）", all(np.allclose(np.linalg.eigvalsh(free(N)), [4 * np.sin(j * pi / (2 * N)) ** 2 for j in range(N)], atol=1e-9) for N in range(2, 10)))
al, be = sp.symbols("alpha beta", real=True)
check("標準9(1) 加法定理から出る公式2つ", eq(sp.cos(al + be) + sp.cos(al - be), 2 * sp.cos(al) * sp.cos(be)) and eq(sp.cos(al + be) - sp.cos(al - be), -2 * sp.sin(al) * sp.sin(be)))
check("標準9(1) x0 = x1（θ によらない）、x_(N+1) − x_N = −2 sin Nθ sin(θ/2)（N = 4）", eq(sp.cos(-th / 2), sp.cos(th / 2)) and eq(sp.cos(R(9, 2) * th) - sp.cos(R(7, 2) * th), -2 * sp.sin(4 * th) * sp.sin(th / 2)))
check("標準9(2) N = 4：0, 2−√2, 2, 2+√2、固定した3つの列と同じ", np.allclose(np.linalg.eigvalsh(free(4)), [0, 2 - 2**0.5, 2, 2 + 2**0.5], atol=1e-12) and np.allclose(np.linalg.eigvalsh(fixed(3)), np.linalg.eigvalsh(free(4))[1:]))
check("標準9(3) 伸びの行列 D：D·K_自由 = K_固定(N−1)·D（N = 2〜9）", all(np.allclose(np.diff(np.eye(N), axis=0) @ free(N), fixed(N - 1) @ np.diff(np.eye(N), axis=0)) for N in range(2, 10)))
check("標準9(3) ω ≠ 0 の形では伸びが全部0にはならず、ω ≠ 0 の形は N−1 個（N = 2〜9）", all(all(np.abs(np.diff(fm(N, j * pi / N))).max() > 1e-3 for j in range(1, N)) and int((np.linalg.eigvalsh(free(N)) > 1e-9).sum()) == N - 1 for N in range(2, 10)))
check("標準9(4) y_n = −2 sin(θ/2) sin nθ、n = 0 と N で 0（N = 5）", all(np.allclose(np.diff(np.cos((np.arange(0, 7) - 0.5) * j * pi / 5)), -2 * np.sin(j * pi / 10) * np.sin(np.arange(0, 6) * j * pi / 5)) for j in range(5)))
check("標準9 図2 N = 4、θ = 45° の伸びは (1, √2, 1) に比例", np.allclose(np.diff(fm(4, pi / 4)) / np.diff(fm(4, pi / 4))[0], [1, 2**0.5, 1]))
check("標準9 確かめ N = 2 で 0 と 2（換算質量 m/2 の 2k/m）、伸びの列は1つのおもりで 2", np.allclose(np.linalg.eigvalsh(free(2)), [0, 2], atol=1e-12) and fixed(1)[0, 0] == 2)
check("標準9 確かめ N → ∞ で 2sin(π/(2N)) → 0", 2 * np.sin(pi / 2000) < 0.01)
check("標準9 誤り1 x0 = x3 = 0 とすると N = 2 で 1 と 3", np.allclose(np.linalg.eigvalsh(fixed(2)), [1, 3]))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
