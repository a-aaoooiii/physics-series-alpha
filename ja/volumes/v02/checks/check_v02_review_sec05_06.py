#!/usr/bin/env python3
"""第2巻 審査（sec05_06）の直し方の案に入れた式と数値の検算。審査役が書き、直したあとの本文の確かめとして残す。"""
"""審査ログの「どう直すか」に入れた式と数値の検算（第2巻 第5・6節）。"""
import sympy as sp
from sympy import Rational as Q, sqrt, I, log, oo, Sum, symbols, integrate, limit, simplify, Abs, arg

res = []


def ok(name, cond, note=""):
    res.append(bool(cond))
    print(("OK   " if cond else "NG   ") + name + ("  # " + note if note else ""))


x, s = symbols("x s", real=True)
n = symbols("n", integer=True, positive=True)
k = symbols("k", integer=True, positive=True)

# 第5節 確認問題5.1(4) の案：Σ 1/√k は項が0に近づくのに発散する
ok("案5.1(4) 1/√k -> 0", limit(1 / sqrt(k), k, oo) == 0)
ok("案5.1(4) k<=x<=k+1 で 1/√x <= 1/√k、よって 1/√k >= ∫_k^(k+1) dx/√x（k=1..40）",
   all(1 / sqrt(j) >= integrate(1 / sqrt(x), (x, j, j + 1)) for j in range(1, 41)))
ok("案5.1(4) ∫_1^(n+1) dx/√x = 2√(n+1) - 2", simplify(integrate(1 / sqrt(x), (x, 1, n + 1)) - (2 * sqrt(n + 1) - 2)) == 0)
ok("案5.1(4) 部分和 >= 2√(n+1) - 2（n = 1..300）",
   all(sum(1 / sp.sqrt(j) for j in range(1, N + 1)).evalf() >= (2 * sp.sqrt(N + 1) - 2).evalf() for N in (1, 2, 5, 10, 50, 300)))
ok("案5.1(4) 2√(n+1) - 2 は限りなく大きくなる", limit(2 * sqrt(n + 1) - 2, n, oo) == oo)

# 第5節 確認問題5.4(2) の案（-1 < x < 0 の剰余）
for xv in (Q(-1, 2), Q(-1, 3), Q(-3, 4)):
    for N in (2, 6, 15):
        lhs = abs(sp.N(integrate((-s) ** (N + 1) / (1 + s), (s, 0, xv)), 30))
        mid = sp.N(1 / (1 + xv) * integrate(Abs(s) ** (N + 1), (s, xv, 0)), 30)
        rhs = sp.N(abs(xv) ** (N + 2) / ((N + 2) * (1 + xv)), 30)
        ok(f"案5.4(2) |∫_0^x (-s)^(n+1)/(1+s) ds| <= ∫_x^0 |s|^(n+1) ds/(1+x) = |x|^(n+2)/((n+2)(1+x))（x={xv}, n={N}）",
           lhs <= mid + 1e-25 and abs(mid - rhs) < 1e-25)
ok("案5.4(2) 上限は n -> ∞ で 0（x = -0.9）", limit(Q(9, 10) ** (n + 2) / ((n + 2) * Q(1, 10)), n, oo) == 0)
# 一致の確認：ln(1+x) の部分和が x=-1/2 で ln(1/2) に近づく
part = sum(Q((-1) ** j, j + 1) * Q(-1, 2) ** (j + 1) for j in range(60))
ok("案5.4(2) x=-1/2 でテイラー級数の部分和（n=59）が ln(1/2) に近い", abs(float(part) - float(log(Q(1, 2)))) < 1e-15)

# 第5節 ステップ4の案：|x| > R では項が0に近づかない
ok("案ステップ4 Σ k x^k（R=1）は x=1.5 で項 k 1.5^k が限りなく大きい", limit(k * Q(3, 2) ** k, k, oo) == oo)
ok("案ステップ4 Σ x^k/k^2（R=1）は x=1.1 で項が限りなく大きい", limit(Q(11, 10) ** k / k ** 2, k, oo) == oo)

# 第5節 ステップ3の案：部分和全体の上限 S_n <= a_0 + ... + a_(N-1) + a_N/(1-q)
ak = lambda j: Q(j ** 2, 3 ** j)       # 比 -> 1/3、q = 1/2、N = 5 から比 <= 1/2（(1+1/k)^2 <= 3/2 は k >= 5）
qq, NN = Q(1, 2), 5
ok("案ステップ3 例 a_k = k^2/3^k で k>=5 なら a_(k+1) <= a_k/2", all(ak(j + 1) <= qq * ak(j) for j in range(NN, 80)))
bound = sum(ak(j) for j in range(0, NN)) + ak(NN) / (1 - qq)
ok("案ステップ3 部分和 <= a_0+…+a_(N-1) + a_N/(1-q)", all(sum(ak(j) for j in range(0, M)) <= bound for M in (5, 20, 80)), f"上限 {float(bound):.4f}、和 {float(sum(ak(j) for j in range(0, 80))):.4f}")

# 第5節 別冊5.4(3)：差の値
d = log(2) - 2 * (Q(1, 3) + Q(1, 81) + Q(1, 1215))
ok("案 別冊5.4(3) 差 = 1.4×10^-4（有効数字2けた）", f"{float(d):.1e}" == "1.4e-04", f"{float(d):.4e}")

# 第5節 誤解の箱の案：e^(-1/x^2) は x のどんなべきよりも速く 0 に近づく
ok("案 誤解の箱 e^(-1/x^2)/x^m -> 0（m = 1..8）", all(limit(sp.exp(-1 / x ** 2) / x ** m, x, 0, "+") == 0 for m in range(1, 9)))

# 第5節 例題 ln の案（「整理すると」の1行）
r = symbols("r")
ok("案 例題ln 1/(1-r) = S_n + r^(n+1)/(1-r)（n = 6）", simplify(1 / (1 - r) - (sum(r ** j for j in range(7)) + r ** 7 / (1 - r))) == 0)

# 第6節 確認問題6.2(3) の案：割り算の式
zz, ww = 3 - 2 * I, -1 + 4 * I
ok("案6.2(3) |z| = |z/w||w| から |z/w| = |z|/|w|", simplify(Abs(zz) - Abs(zz / ww) * Abs(ww)) == 0)
dd = float(arg(zz) - (arg(zz / ww) + arg(ww)))
ok("案6.2(3) arg z = arg(z/w) + arg w（2π の整数倍を除く）", abs(dd / (2 * float(sp.pi)) - round(dd / (2 * float(sp.pi)))) < 1e-12, f"差 {dd:.4f}")

# 第6節 確認問題6.1 の案：z、w、z+w の平行四辺形
z1, w1 = 2 + 3 * I, 1 - I
ok("案6.1(3) z + w = 3 + 2i は z と w の矢印の平行四辺形の対角線（成分の和）", sp.re(z1) + sp.re(w1) == 3 and sp.im(z1) + sp.im(w1) == 2)

# 第6節 誤解の箱の案：どちらも負のときだけ成り立たない
ok("案 誤解 a<0, b<0 で √a√b != √(ab)", sp.sqrt(-4) * sp.sqrt(-9) != sp.sqrt((-4) * (-9)))
ok("案 誤解 a<0, b>0 では √a√b = √(ab)", sp.sqrt(-4) * sp.sqrt(9) == sp.sqrt(-4 * 9) and sp.sqrt(-2) * sp.sqrt(5) == sp.sqrt(-10))

# 第6節 1 の n 乗根：k が n 増えると偏角が 2π 増えて同じ点
for N in (3, 5, 8):
    ok(f"案 1 の {N} 乗根：k と k+n は同じ点、k = 0..n-1 は互いに異なる",
       len({complex(sp.N(sp.exp(2 * sp.pi * I * j / N))).__round__() if False else (round(float(sp.cos(2 * sp.pi * j / N)), 12), round(float(sp.sin(2 * sp.pi * j / N)), 12)) for j in range(N)}) == N
       and all(abs(complex(sp.N(sp.exp(2 * sp.pi * I * (j + N) / N) - sp.exp(2 * sp.pi * I * j / N)))) < 1e-12 for j in range(N)))

# 第6節：|w| < 1 なら縮む（例 w = (1/2) i で |zw| = |z|/2）
ok("案 |w|<1 の w をかけると縮む（|z w| = |z|/2）", simplify(Abs((3 + 4 * I) * (I / 2)) - Abs(3 + 4 * I) / 2) == 0)

# 第6節：z = 0 は偏角が決まらない（どの θ でも 0·(cos θ + i sin θ) = 0）
th = symbols("theta", real=True)
ok("案 z = 0 はどの θ でも 0(cos θ + i sin θ) = 0", simplify(0 * (sp.cos(th) + I * sp.sin(th))) == 0)

# 第5節 確認問題5.1(3) の案：0.999... の部分和
Sn = sum(Q(9, 10 ** (j + 1)) for j in range(0, 6))
ok("案5.1(3) S_n = (9/10)(1-(1/10)^(n+1))/(1-1/10) = 1 - 1/10^(n+1)（n = 5）", Sn == Q(9, 10) * (1 - Q(1, 10) ** 6) / (1 - Q(1, 10)) == 1 - Q(1, 10 ** 6))
ok("案5.1(3) S_n -> 1", limit(1 - Q(1, 10) ** (n + 1), n, oo) == 1)
# 第5節 手が止まりやすいところの案：1 + ∫_1^n dx/x^2 = 2 - 1/n、部分和はそれ以下
ok("案147 1 + ∫_1^n dx/x^2 = 2 - 1/n", simplify(1 + integrate(1 / x ** 2, (x, 1, n)) - (2 - 1 / n)) == 0)
ok("案147 Σ_(k=1)^n 1/k^2 <= 2 - 1/n（n = 1..200）", all(sum(Q(1, j * j) for j in range(1, N + 1)) <= 2 - Q(1, N) for N in range(1, 201)))
# 第5節 ステップ1の案：|r| > 1 で |S_n| は限りなく大きい（r = -2, 3）
ok("案ステップ1 r = -2 で |S_n| = |1 - (-2)^(n+1)|/3 >= (2^(n+1) - 1)/3 で限りなく大きい", all(abs(Q(1 - (-2) ** (N + 1), 3)) >= Q(2 ** (N + 1) - 1, 3) for N in range(0, 60)) and limit((2 ** (n + 1) - 1) / 3, n, oo) == oo)
ok("案ステップ1 r = 3 で S_n -> ∞", limit((1 - 3 ** (n + 1)) / (1 - 3), n, oo) == oo)

print(f"\n案の検算 {len(res)} 項目、一致 {sum(res)}、不一致 {len(res) - sum(res)}")
