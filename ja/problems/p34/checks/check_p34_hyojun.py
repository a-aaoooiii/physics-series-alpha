#!/usr/bin/env python3
"""問題集 第34巻「確率と統計」標準1〜9 の検算（乙）。
問題文で与えた値・小問の答え・解説の要になる途中の結果・確かめと「よくある誤り」の値・図の中の数値を確かめる。
できるだけ、解説の式とは別の道（全部の数え上げ、正確な確率の足し算、数値積分、乱数の抜き取り）で確かめる。
使い方: python3 -B ja/problems/p34/checks/check_p34_hyojun.py   （各行が OK なら合格）"""
import itertools
import math
import random
import sys
from decimal import ROUND_HALF_UP, Decimal
from fractions import Fraction as Fr

import sympy as sp

ok_all = True
pi, sq, ln, exp = math.pi, math.sqrt, math.log, math.exp


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, rel=1e-6, abs_=1e-12):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def shown(val, txt):
    """原稿に書いた数 txt（"0.186"、"3.5e2" など）が、丸める前の値 val を、その桁で四捨五入したものか。"""
    m, _, e = txt.partition("e")
    d = Decimal(repr(float(val))) / (Decimal(10) ** int(e or 0))
    return d.quantize(Decimal(m), rounding=ROUND_HALF_UP) == Decimal(m)


def zero(x):
    return sp.simplify(x) == 0


def simpson(f, a, b, n=4000):
    h = (b - a) / n
    s = f(a) + f(b)
    for i in range(1, n):
        s += (4 if i % 2 else 2) * f(a + i * h)
    return s * h / 3


# ── 標準1　混ぜた名札 ─────────────────────────────────────
def fixed(N):
    cnt = [0] * (N + 1)
    for q in itertools.permutations(range(N)):
        cnt[sum(q[i] == i for i in range(N))] += 1
    return cnt


def mv(pairs):
    m = sum(Fr(p) * x for x, p in pairs)
    return m, sum(Fr(p) * x * x for x, p in pairs) - m * m


for N in range(2, 8):
    c, tot = fixed(N), math.factorial(N)
    check(f"標準1(1)(3) N = {N} の数え上げで、期待値1、分散1", mv([(k, Fr(v, tot)) for k, v in enumerate(c)]) == (1, 1))
check("標準1(2) N = 4 は 9, 8, 6, 0, 1 通り（合計24）", fixed(4) == [9, 8, 6, 0, 1])
check("標準1(2) ⟨n⟩ = 24/24 = 1、⟨n²⟩ = 48/24 = 2", Fr(8 + 12 + 4, 24) == 1 and Fr(8 + 24 + 16, 24) == 2)
check("標準1(2) 3人がだれも自分の名札を引かないのは2通り", fixed(3)[0] == 2)
p4 = list(itertools.permutations(range(4)))
check("標準1(1) 引く順番によらず P(X_i = 1) = 1/4", all(Fr(sum(q[i] == i for q in p4), 24) == Fr(1, 4) for i in range(4)))
Ns = sp.symbols("N", positive=True)
cov = 1 / (Ns * (Ns - 1)) - 1 / Ns**2
check("標準1(3) 共分散 1/(N²(N−1))", zero(cov - 1 / (Ns**2 * (Ns - 1))))
check("標準1(3) N = 4, 5 の数え上げの共分散が式と一致", all(Fr(sum(q[0] == 0 and q[1] == 1 for q in itertools.permutations(range(N))), math.factorial(N)) - Fr(1, N * N) == Fr(1, N * N * (N - 1)) for N in (4, 5)))
check("標準1(3) N·(N−1)/N² + N(N−1)·共分散 = 1、共分散の合計 1/N", zero(Ns * (Ns - 1) / Ns**2 + Ns * (Ns - 1) * cov - 1) and zero(Ns * (Ns - 1) * cov - 1 / Ns))
check("標準1(3) 独立だと思いこむと 1 − 1/N、N = 4 で 0.75", 4 * Fr(1, 4) * Fr(3, 4) == Fr(3, 4))
check("標準1(4) N = 5 は 44, 45, 20, 10, 0, 1 通り", fixed(5) == [44, 45, 20, 10, 0, 1])
check("標準1(4) 表 0.367, 0.375, 0.167, 0.083", all(shown(v / 120, t) for v, t in ((44, "0.367"), (45, "0.375"), (20, "0.167"), (10, "0.083"))))
check("標準1(4) 表 ポアソン 0.368, 0.368, 0.184, 0.061（e^(−1) ≈ 0.368）", all(shown(exp(-1) / math.factorial(k), t) for k, t in enumerate(("0.368", "0.368", "0.184", "0.061"))))
check("標準1(4) 差はどれも0.03より小さい（n = 0〜5 で）", max(abs(v / 120 - exp(-1) / math.factorial(k)) for k, v in enumerate(fixed(5))) < 0.03)
check("標準1(4) 相関係数 1/(N−1)²：N = 5 で 1/16、N = 101 で 1/10000", zero(cov / ((Ns - 1) / Ns**2) - 1 / (Ns - 1) ** 2) and Fr(1, 4**2) == Fr(1, 16) and Fr(1, 100**2) == Fr(1, 10000))
check("標準1(4) 全部の組の共分散の合計 1/N は、1人ぶんの分散の合計 1 − 1/N の 1/(N−1) 倍で、0に近づく", zero(Ns * (Ns - 1) * cov / (1 - 1 / Ns) - 1 / (Ns - 1)) and sp.limit(1 / (Ns - 1), Ns, sp.oo) == 0)
dif = [max(abs(v / math.factorial(N) - exp(-1) / math.factorial(k)) for k, v in enumerate(fixed(N))) for N in range(3, 9)]
check("標準1(4) N = 3〜8 で、N が大きいほどポアソン分布に近い（いちばん大きい差が減り続ける）", all(a > b for a, b in zip(dif, dif[1:])))
check("標準1 確かめ N = 5：(45+40+30+5)/120 = 1、(45+80+90+25)/120 = 2", 45 + 40 + 30 + 5 == 120 and 45 + 80 + 90 + 25 == 240)
check("標準1 確かめ N = 2：n は2か0、分散 1、2·1/4 + 2·1/4 = 1", fixed(2) == [1, 0, 1] and 2 * Fr(1, 4) + 2 * Fr(1, 4) == 1)
check("標準1 誤り1 n = 3 を4通りにすると n = 0 が5通り、期待値 1.5", 24 - (1 + 4 + 6 + 8) == 5 and Fr(8 + 12 + 12 + 4, 24) == Fr(3, 2))
check("標準1 誤り2 組を半分しか数えないと 1 − 1/(2N)、N = 4 で 0.875", zero((1 - 1 / Ns) + Ns * (Ns - 1) / 2 * cov - (1 - 1 / (2 * Ns))) and 1 - Fr(1, 8) == Fr(7, 8))
c5 = fixed(5)
check("標準1 もう一歩 N = 5 で ⟨n(n−1)…⟩ は5人まで選んでも 1（ポアソン分布 λ^k = 1 と一致）、6人では0", all(sum(Fr(v, 120) * math.perm(n, k) for n, v in enumerate(c5)) == (1 if k <= 5 else 0) for k in range(1, 7)))

# ── 標準2　いつ来ても、長い間隔に当たりやすい ────────────────────
t, tau, s_ = sp.symbols("t tau s", positive=True)
pt = sp.exp(-t / tau) / tau
ft = t * pt / tau
I = lambda g: sp.integrate(g, (t, 0, sp.oo))  # noqa: E731
check("標準2(1) f の積分は1（指数分布）", zero(I(ft) - 1))
check("標準2(2) ∫ t f dt = ⟨T²⟩/μ = μ + σ²/μ（指数分布で 2τ）、待つ時間 τ", zero(I(t * ft) - 2 * tau) and zero(I(t * ft) - (tau + tau**2 / tau)) and zero(I(t / 2 * ft) - tau))
ga = t**2 * sp.exp(-t) / 2  # 期待値3、分散3 の別の分布で (2) を確かめる
check("標準2(2) 別の分布（p = t²e^(−t)/2、μ = 3、σ² = 3）でも、当たる間隔の期待値 μ + σ²/μ = 4", I(t * ga) == 3 and I(t**2 * ga) - 9 == 3 and I(t * t * ga / 3) == 4)
wait = lambda var: (10 + Fr(var) / 10) / 2  # noqa: E731
check("標準2(3) ア 5分、イ 6.25分、ウ 10分", wait(0) == 5 and wait(25) == Fr(25, 4) and wait(100) == 10)
check("標準2(3) イ σ² = 25、当たる確率 750/1000 = 3/4", mv([(5, Fr(1, 2)), (15, Fr(1, 2))]) == (10, 25) and Fr(50 * 15, 50 * 5 + 50 * 15) == Fr(3, 4))
rng = random.Random(34)


def sim(draw, n=200000, riders=100000):
    ts, x = [], 0.0
    for _ in range(n):
        x += draw()
        ts.append(x)
    import bisect
    w = g = 0.0
    for _ in range(riders):
        u = rng.random() * x
        i = bisect.bisect_left(ts, u)
        w += ts[i] - u
        g += ts[i] - (ts[i - 1] if i else 0)
    return w / riders, g / riders


w, g = sim(lambda: rng.choice((5.0, 15.0)))
check("標準2(3) イを乱数で：待つ時間 ≈ 6.25、当たる間隔 ≈ 12.5", close(w, 6.25, 0.02) and close(g, 12.5, 0.02))
w, g = sim(lambda: rng.expovariate(0.1))
check("標準2(3)(4) ウを乱数で：待つ時間 ≈ 10、当たる間隔 ≈ 20", close(w, 10, 0.03) and close(g, 20, 0.03))
check("標準2(4) f'(t) = (1/τ²)(1 − t/τ)e^(−t/τ)、最大は t = τ で e^(−1)/τ", zero(sp.diff(ft, t) - (1 - t / tau) * sp.exp(-t / tau) / tau**2) and zero(ft.subs(t, tau) - sp.exp(-1) / tau))
P2 = lambda x: exp(-x / 10) / 10  # noqa: E731
F2 = lambda x: x * exp(-x / 10) / 100  # noqa: E731
check("標準2(4) p(0) = 0.10、f の最大 0.037、t = 20 で p ≈ 0.0135、f ≈ 0.027（2倍）", P2(0) == 0.1 and shown(F2(10), "0.037") and shown(P2(20), "0.0135") and shown(F2(20), "0.027") and close(F2(20) / P2(20), 2))
check("標準2(4) p と f の交点は t = τ", close(P2(10), F2(10)))
check("標準2 与えた値 e^(−1) ≈ 0.368、e^(−2) ≈ 0.135、e^(−3) ≈ 0.050", shown(exp(-1), "0.368") and shown(exp(-2), "0.135") and shown(exp(-3), "0.050"))
check("標準2(4) 2つの指数分布の和の確率密度関数 = f(t)", zero(sp.integrate(sp.exp(-s_ / tau) / tau * sp.exp(-(t - s_) / tau) / tau, (s_, 0, t)) - ft))
check("標準2 確かめ 7.5·3/4 + 2.5·1/4 = 6.25", Fr(15, 2) * Fr(3, 4) + Fr(5, 2) * Fr(1, 4) == Fr(25, 4))
check("標準2 誤り1 半分ずつ当たるなら (2.5 + 7.5)/2 = 5", (2.5 + 7.5) / 2 == 5)
check("標準2 誤り2 t p(t) の積分は ⟨T⟩（10分）", zero(I(t * pt) - tau))
m2, v2 = mv([(2, Fr(9, 10)), (82, Fr(1, 10))])
check("標準2 もう一歩 0.9で2分、0.1で82分：平均10分、待つ時間 33.8分、σ > μ、82分がしめる割合 0.82", m2 == 10 and wait(v2) == Fr(338, 10) and v2 > 100 and Fr(82, 100) == Fr(82) * Fr(1, 10) / 10)

# ── 標準3　空の小部屋 ───────────────────────────────────────
M = 20000
lam = ln(5)
check("標準3 与えた値 ln 5 ≈ 1.61、√2 ≈ 1.414、1/√1.6 ≈ 0.79", shown(lam, "1.61") and shown(sq(2), "1.414") and shown(1 / sq(1.6), "0.79"))
check("標準3(1) 空の割合 1/5、Mλ ≈ 3.2×10⁴、16000 はおよそ2分の1", Fr(4000, M) == Fr(1, 5) and shown(M * lam, "3.2e4") and close(16000 / (M * lam), 0.5, 0.01))
sd0 = sq(M * 0.2 * 0.8)
check("標準3(2) √3200 = 40√2 ≈ 56.6（約57）", close(sd0, 40 * sq(2)) and shown(sd0, "56.6") and shown(sd0, "57"))
sf = sd0 / M
check("標準3(2) σ_f ≈ 0.0028、σ_λ ≈ 0.014、Mσ_λ ≈ 280（約3×10²）", shown(sf, "0.0028") and shown(sf / 0.2, "0.014") and shown(M * sf / 0.2, "2.8e2") and shown(M * sf / 0.2, "3e2"))
check("標準3(2) Mλ = (3.22 ± 0.03)×10⁴、割合は1%以下", shown(M * lam, "3.22e4") and shown(M * sf / 0.2, "0.03e4") and sf / 0.2 / lam < 0.01)
check("標準3(2) 20000 × 0.014 = 280、0.0028/0.20 = 0.014", close(20000 * 0.014, 280) and close(0.0028 / 0.2, 0.014))
# 二項分布を正確に足して、−ln(空の割合) のばらつきを確かめる
lp = lambda k: math.lgamma(M + 1) - math.lgamma(k + 1) - math.lgamma(M - k + 1) + k * ln(0.2) + (M - k) * ln(0.8)  # noqa: E731
ks = range(3500, 4501)
ws = [exp(lp(k)) for k in ks]
ls = [-ln(k / M) for k in ks]
m_ = sum(a * b for a, b in zip(ws, ls))
sdl = sq(sum(a * (b - m_) ** 2 for a, b in zip(ws, ls)))
check("標準3(2) 二項分布で直接計算した −ln(空の割合) の標準偏差も 0.014", close(sum(ws), 1, 1e-6) and close(sdl, sf / 0.2, 0.002))
L_ = sp.symbols("L_", positive=True)
fL = sp.exp(-L_)
check("標準3(3) f(1−f)/f² = e^λ − 1", zero(fL * (1 - fL) / fL**2 - (sp.exp(L_) - 1)))
r3 = lambda x: sq(exp(x) - 1) / x  # noqa: E731
check("標準3(3) 表 3.24, 1.31, 1.24, 1.46, 3.34", all(shown(r3(a), b) for a, b in ((0.1, "3.24"), (1, "1.31"), (1.6, "1.24"), (3, "1.46"), (6, "3.34"))))
xs = [0.5 + 0.001 * i for i in range(4000)]
check("標準3(3) いちばん小さいのは λ ≈ 1.6 のあたり（1.59）", shown(min(xs, key=r3), "1.59"))
check("標準3(3) e^(−0.1) ≈ 0.90（光るのは1割ほど）、e^(−6) ≈ 0.0025 で空は約50個", shown(exp(-0.1), "0.90") and shown(exp(-6), "0.0025") and shown(M * exp(-6), "50"))
check("標準3(4) 1/√λ = 0.79（λ = 1.6）、比 1.24/0.79 ≈ 1.6", shown(1 / sq(1.6), "0.79") and shown(r3(1.6) * sq(1.6), "1.6") and shown(1.24 / 0.79, "1.6"))
check("標準3 確かめ λ → 0 で √(e^λ−1)/λ ÷ (1/√λ) → 1", sp.limit((sp.exp(L_) - 1) / L_, L_, 0) == 1)
check("標準3 確かめ √4/1.61 ≈ 1.24、√20000 ≈ 141、1.24/141 ≈ 0.009、0.014/1.61 ≈ 0.009", shown(2 / lam, "1.24") and shown(sq(M), "141") and shown(2 / lam / sq(M), "0.009") and shown(sf / 0.2 / lam, "0.009"))
check("標準3 確かめ 光った数の標準偏差も空の数と同じ", close(sq(M * 0.8 * 0.2), sd0))
check("標準3 誤り1 √4000 ≈ 63、√16000 ≈ 126", shown(sq(4000), "63") and shown(sq(16000), "126"))
check("標準3 誤り2 σ_λ = σ_f だと粒の数のばらつきは57個、全部数えても √32000 ≈ 179 個、1/f = 5", shown(M * sf, "57") and shown(sq(32000), "179") and 1 / 0.2 == 5)
# 粒の総数 K を決めたときの、空の数の分散（正確な式：M(M−1)(1−2/M)^K + M(1−1/M)^K − M²(1−1/M)^(2K)）
K = round(M * lam)
a1, a2 = (1 - 1 / M) ** K, (1 - 2 / M) ** K
check("標準3 もう一歩 粒の総数を決めると、空の数のばらつきは約44個", shown(sq(M * (M - 1) * a2 + M * a1 - M * M * a1 * a1), "44"))
rooms = (1, 0, 2, 1, 3, 0, 1, 2, 4, 2)
check("標準3 図1 10個の小部屋に16個、光るのは8個", len(rooms) == 10 and sum(rooms) == 16 and sum(k > 0 for k in rooms) == 8)

# ── 標準4　ガウス分布は、どこまで信じてよいか ─────────────────────
Pb = lambda N, n: math.exp(math.lgamma(N + 1) - math.lgamma(n + 1) - math.lgamma(N - n + 1) - N * ln(2))  # noqa: E731
PG = lambda N, n: sq(2 / (pi * N)) * exp(-2 * (n - N / 2) ** 2 / N)  # noqa: E731
g4 = lambda x: (1 + x) * ln(1 + x) + (1 - x) * ln(1 - x)  # noqa: E731
PS = lambda N, x: sq(2 / (pi * N * (1 - x * x))) * exp(-N / 2 * g4(x))  # noqa: E731
st = lambda n: sq(2 * pi * n) * n**n * exp(-n)  # noqa: E731
for N, n in ((20, 14), (40, 30), (60, 36)):
    check(f"標準4(1) スターリングの公式を直接入れた値と式が一致（N = {N}、n = {n}）", close(st(N) / (st(n) * st(N - n)) / 2**N, PS(N, 2 * n / N - 1), 1e-9))
check("標準4(1) N = 100、n = 75 で、正確な確率と1%以内", close(PS(100, 0.5), Pb(100, 75), 0.01))
x = sp.symbols("x")
ser = lambda f, n: sp.expand(sp.series(f, x, 0, n).removeO())  # noqa: E731
G4 = (1 + x) * sp.log(1 + x) + (1 - x) * sp.log(1 - x)
check("標準4(2) (1+x)ln(1+x) = x + x²/2 − x³/6 + x⁴/12", zero(ser((1 + x) * sp.log(1 + x), 5) - (x + x**2 / 2 - x**3 / 6 + x**4 / 12)))
check("標準4(2)(4) 角かっこの中 x² + x⁴/6 + x⁶/15、x²⁰ まで係数はすべて正", zero(ser(G4, 7) - (x**2 + x**4 / 6 + x**6 / 15)) and all(k > 0 for k in sp.Poly(ser(G4, 21), x).coeffs()))
check("標準4(4) g'' = 2/(1−x²)、g(0) = g'(0) = 0", zero(sp.diff(G4, x, 2) - 2 / (1 - x**2)) and G4.subs(x, 0) == 0 and sp.diff(G4, x).subs(x, 0) == 0)
cor = lambda N, k: k * k / (2 * N) - k**4 / (12 * N)  # noqa: E731
check("標準4(3) 標準偏差5、k = 2 と 5", sq(100) / 2 == 5 and (60 - 50) / 5 == 2 and (75 - 50) / 5 == 5)
check("標準4(3) k = 2：0.020 − 0.013 = 0.007、比 1.007", shown(4 / 200, "0.020") and shown(16 / 1200, "0.013") and shown(cor(100, 2), "0.007") and shown(exp(cor(100, 2)), "1.007"))
check("標準4(3) k = 5：0.125 − 0.521 ≈ −0.40、比 0.67", 25 / 200 == 0.125 and shown(625 / 1200, "0.521") and shown(-cor(100, 5), "0.40") and shown(exp(cor(100, 5)), "0.67") and shown(exp(-0.4), "0.67"))
check("標準4 与えた値 √(2/(100π)) ≈ 0.080、e^(−12.5) ≈ 3.7×10⁻⁶、e^(−50) ≈ 1.9×10⁻²²、2^(−100) ≈ 7.9×10⁻³¹", shown(sq(2 / (100 * pi)), "0.080") and shown(exp(-12.5), "3.7e-6") and shown(exp(-50), "1.9e-22") and shown(2.0**-100, "7.9e-31"))
check("標準4(3) P_G ≈ 3.0×10⁻⁷、正しい値 1.9×10⁻⁷、1.6倍、直した値 2.0×10⁻⁷（ずれ5%ほど）", shown(PG(100, 75), "3.0e-7") and shown(Pb(100, 75), "1.9e-7") and shown(PG(100, 75) / Pb(100, 75), "1.6") and shown(PG(100, 75) * exp(cor(100, 5)), "2.0e-7") and close(PG(100, 75) * exp(cor(100, 5)) / Pb(100, 75), 1.05, 0.01))
check("標準4(3) 与えた値どうしの計算でも 3.0×10⁻⁷ と 2.0×10⁻⁷", shown(0.080 * 3.7e-6, "3.0e-7") and shown(3.0e-7 * 0.67, "2.0e-7"))
check("標準4(4) ガウス近似 1.5×10⁻²³、2×10⁷ 倍", shown(PG(100, 100), "1.5e-23") and shown(0.080 * 1.9e-22, "1.5e-23") and shown(PG(100, 100) * 2.0**100, "2e7") and shown(1.5e-23 / 7.9e-31, "2e7"))
check("標準4(4) g(1) = 2 ln 2 ≈ 1.386、差 0.386 の50倍は19.3、0.080·e^19.3 ≈ 0.080 × 2.4×10⁸ ≈ 2×10⁷、2^(−100) = e^(−50g(1))", shown(2 * ln(2), "1.386") and shown(50 * (2 * ln(2) - 1), "19.3") and shown(50 * 0.386, "19.3") and shown(exp(19.3), "2.4e8") and shown(0.080 * 2.4e8, "2e7") and close(exp(-50 * 2 * ln(2)), 2.0**-100, 1e-9))
k_, N_ = 1000, 10**20
check("標準4(5) k²/(2N) = 5×10⁻¹⁵、k⁴/(12N) ≈ 8×10⁻¹⁰、x = 10⁻⁷", close(k_**2 / (2 * N_), 5e-15) and shown(k_**4 / (12 * N_), "8e-10") and close(k_ / sq(N_), 1e-7))
d_, NN = sp.symbols("d N", positive=True)
check("標準4(5) Nx⁴/12 = (4/3)(d/N^(3/4))⁴、x²/2 = 2d²/N²", zero(NN * (2 * d_ / NN) ** 4 / 12 - sp.Rational(4, 3) * d_**4 / NN**3) and zero((2 * d_ / NN) ** 2 / 2 - 2 * d_**2 / NN**2))
check("標準4 確かめ x = 0 で √(2/(πN))", close(PS(100, 0.0), sq(2 / (100 * pi))))
check("標準4 確かめ 100^(3/4) ≈ 32、d = 25 で 0.5、d = 10 で 0.01", shown(100**0.75, "32") and shown(4 / 3 * (25 / 32) ** 4, "0.5") and shown(4 / 3 * (10 / 32) ** 4, "0.01"))
check("標準4 確かめ x → 1 で角かっこの中 → 2 ln 2、e^(−N ln 2) = 2^(−N)", sp.limit(G4, x, 1, "-") == 2 * sp.log(2) and close(exp(-100 * ln(2)), 2.0**-100, 1e-9))
check("標準4 誤り1 平方根を落とすと 0.987（正しい比は 1.004）、k² < 6 で k²/(2N) のほうが大きい", shown(exp(-16 / 1200), "0.987") and shown(Pb(100, 60) / PG(100, 60), "1.004") and all((cor(100, k) > 0) == (k * k < 6) for k in (1, 2, 2.4, 2.5, 3)))
check("標準4 誤り2 割合0.75：N = 100 で 0.64、N = 1000 で 0.0035", shown(Pb(100, 75) / PG(100, 75), "0.64") and shown(Pb(1000, 750) / PG(1000, 750), "0.0035"))
v = -100 * math.log10(2)
okp = True
for i in range(50):
    n = 100 - i
    v += math.log10(n / (100 - n + 1))
    okp &= close(v, math.log10(Pb(100, n - 1)), 1e-6)
check("標準4 図1 比をかけて作った点が、正確な確率と一致", okp)

# ── 標準5　3乗と4乗 ─────────────────────────────────────────
a = sp.symbols("a", positive=True)
sg = sp.symbols("sigma", positive=True)
X = sp.symbols("X", real=True)
Ga = sp.exp(-a * X**2)
check("標準5(1) ∫x²e^(−ax²) = √π a^(−3/2)/2、∫x⁴e^(−ax²) = 3√π a^(−5/2)/4", zero(sp.integrate(X**2 * Ga, (X, -sp.oo, sp.oo)) - sp.sqrt(sp.pi) * a ** sp.Rational(-3, 2) / 2) and zero(sp.integrate(X**4 * Ga, (X, -sp.oo, sp.oo)) - 3 * sp.sqrt(sp.pi) * a ** sp.Rational(-5, 2) / 4))
check("標準5(1) 3/(4a²) に a = 1/(2σ²) を入れて 3σ⁴", zero((3 / (4 * a**2)).subs(a, 1 / (2 * sg**2)) - 3 * sg**4))


def dist_sum(d1, d2):
    out = {}
    for x1, p1 in d1.items():
        for x2, p2 in d2.items():
            out[x1 + x2] = out.get(x1 + x2, 0) + p1 * p2
    return out


def mom(d, k):
    m = sum(x_ * p for x_, p in d.items())
    return sum((x_ - m) ** k * p for x_, p in d.items())


D1 = {0: Fr(1, 2), 1: Fr(1, 3), 5: Fr(1, 6)}
D2 = {-2: Fr(1, 5), 3: Fr(4, 5)}
D12 = dist_sum(D1, D2)
check("標準5(2) でたらめに選んだ2つの分布で、3乗が足し算", mom(D12, 3) == mom(D1, 3) + mom(D2, 3))
check("標準5(2) 4乗は 6σ_X²σ_Y² が残り、⟨X'⁴⟩ − 3σ⁴ が足し算", mom(D12, 4) == mom(D1, 4) + mom(D2, 4) + 6 * mom(D1, 2) * mom(D2, 2) and mom(D12, 4) - 3 * mom(D12, 2) ** 2 == sum(mom(D, 4) - 3 * mom(D, 2) ** 2 for D in (D1, D2)))
A5 = lambda d: float(mom(d, 3)) / float(mom(d, 2)) ** 1.5  # noqa: E731
B5 = lambda d: float(mom(d, 4) / mom(d, 2) ** 2 - 3)  # noqa: E731
Dn = D1
for n in range(2, 7):
    Dn = dist_sum(Dn, D1)
check("標準5(3) 6個の和で A が 1/√6 倍、B が 1/6 倍", close(A5(Dn), A5(D1) / sq(6)) and close(B5(Dn), B5(D1) / 6))
check("標準5(3) 指数分布 ⟨T'³⟩ = 2τ³、⟨T'⁴⟩ = 9τ⁴", zero(I((t - tau) ** 3 * pt) - 2 * tau**3) and zero(I((t - tau) ** 4 * pt) - 9 * tau**4) and 6 - 6 + 3 - 1 == 2 and 24 - 24 + 12 - 4 + 1 == 9)
# 100個の和は p(s) = s^99 e^(−s)/99!（τ = 1）。数値積分で A、B を直接求める
q100 = lambda s: exp(99 * ln(s) - s - math.lgamma(100)) if s > 0 else 0.0  # noqa: E731
M3, M4 = (simpson(lambda s, k=k: (s - 100) ** k * q100(s), 1e-9, 300.0, 6000) for k in (3, 4))
check("標準5(3) 指数分布100個の和を数値積分：A = 0.20、B = 0.06、⟨X'³⟩ = 200、σ³ = 1000", close(M3, 200, 1e-5) and close(M3 / 1000, 0.20, 1e-5) and close(M4 / 10**4 - 3, 0.06, 1e-3))
W = {1: Fr(1, 2), -1: Fr(1, 2)}
Wn, okw = W, mom(W, 4) == 1
for n in range(2, 9):
    Wn = dist_sum(Wn, W)
    okw &= mom(Wn, 4) == 3 * n * n - 2 * n
check("標準5(3) ランダムウォーク ⟨X_N⁴⟩ = (3N² − 2N)a⁴（N = 1〜8）、1歩の B = −2", okw and B5(W) == -2)
k5, A_, B_ = sp.symbols("k A B")
ser5 = sp.expand(sp.series(sp.log(1 - k5**2 / 2 - sp.I * A_ * k5**3 / 6 + (B_ + 3) * k5**4 / 24), k5, 0, 5).removeO())
check("標準5(4) ln φ = −k²/2 − iAk³/6 + Bk⁴/24", zero(ser5 - (-(k5**2) / 2 - sp.I * A_ * k5**3 / 6 + B_ * k5**4 / 24)))
check("標準5(4) ln φ_Z = N ln φ(k/√N) の係数 1/√N と 1/N", zero(sp.expand(NN * ser5.subs(k5, k5 / sp.sqrt(NN))) - (-(k5**2) / 2 - sp.I * A_ * k5**3 / (6 * sp.sqrt(NN)) + B_ * k5**4 / (24 * NN))))
check("標準5 確かめ N = 2 で 8a⁴（分布 16·1/2）、N → ∞ で 3N²", Fr(16) * Fr(1, 2) == 8 == 12 - 4 and sp.limit((3 * NN**2 - 2 * NN) / (3 * NN**2), NN, sp.oo) == 1)
check("標準5 誤り1 足し算だとすると N = 2 で 2a⁴", 2 * mom(W, 4) == 2)
u5 = sp.symbols("u5")
b_u = sp.integrate(u5**4, (u5, -sp.Rational(1, 2), sp.Rational(1, 2))) / sp.integrate(u5**2, (u5, -sp.Rational(1, 2), sp.Rational(1, 2))) ** 2 - 3
check("標準5 もう一歩 一様分布の B = −1.2、3個で −0.4", b_u == -sp.Rational(6, 5) and b_u / 3 == -sp.Rational(2, 5))


# ── 標準6　前の1歩を覚えている歩み ───────────────────────────
def walk(N, p):
    """全部の歩みを、位置と最後の向きで正確に追う。"""
    st6 = {(1, 1): Fr(1, 2), (-1, -1): Fr(1, 2)}
    for _ in range(N - 1):
        nx = {}
        for (pos, e), pr in st6.items():
            for e2, q in ((e, p), (-e, 1 - p)):
                nx[(pos + e2, e2)] = nx.get((pos + e2, e2), 0) + pr * q
        st6 = nx
    return st6


def m2w(N, p):
    return sum(pos * pos * pr for (pos, _), pr in walk(N, p).items())


f6 = lambda N, g_: N * (1 + g_) / (1 - g_) - 2 * g_ * (1 - g_**N) / (1 - g_) ** 2  # noqa: E731
for p in (Fr(9, 10), Fr(1, 10), Fr(1, 3), Fr(1, 2)):
    check(f"標準6(2) ⟨X_N²⟩ の式が、全部の歩みの足し算と一致（p = {p}、N = 1〜12）", all(m2w(N, p) == f6(N, 2 * p - 1) for N in range(1, 13)))
# (1) 5歩の並びを全部数えて ⟨s_i s_j⟩ = γ^|i−j|
p6, okc = Fr(9, 10), True
seqs = []
for s1 in (1, -1):
    for fl in itertools.product((1, -1), repeat=4):
        pr, seq = Fr(1, 2), [s1]
        for e in fl:
            pr *= p6 if e == 1 else 1 - p6
            seq.append(seq[-1] * e)
        seqs.append((seq, pr))
for i in range(5):
    okc &= sum(q[i] * pr for q, pr in seqs) == 0
    for j in range(5):
        okc &= sum(q[i] * q[j] * pr for q, pr in seqs) == Fr(4, 5) ** abs(i - j)
check("標準6(1) 5歩の並び32通りで ⟨s_i⟩ = 0、⟨s_i s_j⟩ = γ^|i−j|（p = 0.9）", okc)
gm, Nn = sp.symbols("gamma N_n", positive=True)
okg = all(zero(sum((N - l) * gm**l for l in range(1, N)) - (N * gm / (1 - gm) - gm * (1 - gm**N) / (1 - gm) ** 2)) for N in (2, 3, 5, 8))
check("標準6(2) G = Nγ/(1−γ) − γ(1−γ^N)/(1−γ)²（N = 2, 3, 5, 8）", okg)
check("標準6(3) γ → 1 で N²（N = 7）、(1+γ)/(1−γ) = p/(1−p)", sp.limit(f6(7, gm), gm, 1) == 49 and zero((1 + (2 * gm - 1)) / (1 - (2 * gm - 1)) - gm / (1 - gm)))
check("標準6(4) 続く歩数の期待値 10歩", close(sum(m * 0.9 ** (m - 1) * 0.1 for m in range(1, 3000)), 10))
check("標準6(4) D は9倍、広がり3倍、p = 0.1 で1/9", Fr(9, 10) / Fr(1, 10) == 9 and sq(9) == 3 and Fr(1, 10) / Fr(9, 10) == Fr(1, 9))
check("標準6(4) N = 100 で 900 − 40 = 860", close(f6(100, 0.8), 860, 1e-9) and close(100 * 1.8 / 0.2, 900) and close(1.6 / 0.04, 40) and 0.8**100 < 1e-9)
check("標準6(5) 20歩あとに同じ向きの確率 0.506", shown((1 + 0.8**20) / 2, "0.506"))
cb = sum(0.8 ** (j - i) for i in range(1, 101) for j in range(101, 201))
check("標準6(5) となりの大きな1歩（m = 100）との共分散 ≈ 20a²、相関係数 ≈ 0.02、γ/(1−γ)² = 20", close(cb, 20, 1e-6) and shown(cb / 860, "0.02") and close(0.8 / 0.04, 20))
check("標準6(5) 境目をはさんで l 歩離れた組は l 組（l ≤ m）、Σ l γ^l = γ/(1−γ)²", all(sum(1 for i in range(1, 21) for j in range(21, 41) if j - i == l) == l for l in range(1, 21)) and close(sum(l * 0.8**l for l in range(1, 500)), 0.8 / 0.2**2, 1e-9))
cc = sum((-0.8) ** (j - i) for i in range(1, 101) for j in range(101, 201))
check("標準6(5) p = 0.1（γ = −0.8、1/(1−|γ|) = 5）でも、m = 100 で相関係数の大きさは 0.03 より小さい", abs(cc / f6(100, -0.8)) < 0.03 and close(1 / (1 - 0.8), 5))
wd = walk(400, 0.9)
pd = {}
for (pos, _), pr in wd.items():
    pd[pos] = pd.get(pos, 0) + pr
s2 = sum(q * q * pr for q, pr in pd.items())
check("標準6(5) p = 0.9、400歩で、標準偏差の1倍以内の確率はガウス分布の 0.683 に近い（差 0.02 以内）、4乗/分散² も 3 に近い（差 0.2 以内）", abs(sum(pr for q, pr in pd.items() if abs(q) < sq(s2)) - 0.683) < 0.02 and abs(sum(q**4 * pr for q, pr in pd.items()) / s2**2 - 3) < 0.2)
check("標準6 確かめ N = 2 で 2(1+γ) = 4p", zero(f6(2, gm) - 2 * (1 + gm)) and m2w(2, Fr(9, 10)) == 4 * Fr(9, 10))
check("標準6 確かめ γ = 0 で N", f6(17, 0) == 17)
check("標準6 誤り2 片方だけ数えて γ → 1 とすると N(N+1)/2", all(N + sum(N - l for l in range(1, N)) == N * (N + 1) // 2 for N in (2, 5, 10)))
vr = sum(m * m * 0.9 ** (m - 1) * 0.1 for m in range(1, 4000)) - 100
check("標準6 もう一歩 続く歩数の分散 p/(1−p)² = 90、10回分で 900a² = 9N a²", close(vr, 90, 1e-6) and 10 * 90 == 9 * 100)
check("標準6 図1 直線 9N − 40 に近づく（N = 30 で差 0.1 以下、N = 10 で差 5 以下）、はじめは N² に近い（N = 2 で 3.6）", abs(f6(30, 0.8) - 230) < 0.1 and 0 < f6(10, 0.8) - 50 < 5 and close(f6(2, 0.8), 3.6))

# ── 標準7　雨量計 ─────────────────────────────────────────
kk, lb, m1s, m2s = sp.symbols("k lambda m1 m2", positive=True)
lnS = sp.expand(lb * (sp.I * kk * m1s - kk**2 * m2s / 2))
check("標準7(2) ln φ_S の1次 iλ⟨m⟩、2次 −λ⟨m²⟩/2", zero(lnS.coeff(kk, 1) - sp.I * lb * m1s) and zero(lnS.coeff(kk, 2) + lb * m2s / 2))
gen = sp.expand(sp.series(sp.log(1 + sp.I * kk * m1s - kk**2 * m2s / 2), kk, 0, 3).removeO())
check("標準7(2) ln φ の展開 ik⟨X⟩ − k²(⟨X²⟩ − ⟨X⟩²)/2", zero(gen - (sp.I * kk * m1s - kk**2 * (m2s - m1s**2) / 2)))
# 質量が 1 か 3（確率 0.7, 0.3）、λ = 2.5 の S の分布を、個数で場合分けして直接作る
one = {1: 0.7, 3: 0.3}
cur, tot7, lam7 = {0: 1.0}, {}, 2.5
for n in range(0, 45):
    pn = exp(-lam7) * lam7**n / math.factorial(n)
    for z, pr in cur.items():
        tot7[z] = tot7.get(z, 0) + pn * pr
    cur = dist_sum(cur, one)
mm1, mm2 = 0.7 + 0.9, 0.7 + 2.7
check("標準7(2) 直接作った S の分布で、期待値 λ⟨m⟩、分散 λ⟨m²⟩", close(sum(z * p for z, p in tot7.items()), lam7 * mm1, 1e-9) and close(mom(tot7, 2), lam7 * mm2, 1e-9))
import cmath  # noqa: E402

okf = True
for kv in (0.3, 1.1, 2.4):
    lhs = sum(p * cmath.exp(1j * kv * z) for z, p in tot7.items())
    phm = sum(p * cmath.exp(1j * kv * z) for z, p in one.items())
    okf &= abs(lhs - cmath.exp(lam7 * (phm - 1))) < 1e-9
check("標準7(1) 直接作った S の特性関数が exp{λ(φ_m − 1)} と一致", okf)
check("標準7(2) λ⟨m²⟩ = λσ_m² + λ⟨m⟩²", close(lam7 * mm2, lam7 * (mm2 - mm1**2) + lam7 * mm1**2))
check("標準7(3) 1/√800 = 1/(20√2) ≈ 0.035、√(2/800) = 1/20 = 0.050", shown(1 / sq(800), "0.035") and close(1 / sq(800), 1 / (20 * sq(2))) and close(sq(2 / 800), 0.05) and shown(sq(2), "1.41"))
check("標準7(3) 指数分布では ⟨m²⟩ = 2⟨m⟩²", zero(I(t**2 * pt) - 2 * tau**2))
check("標準7(4) 0.20²/4.0 = 0.010 g、400個、5%", close(0.2**2 / 4.0, 0.010) and close(4.0 / 0.010, 400) and close(1 / sq(400), 0.05) and close(0.2 / 4.0, 0.05))
check("標準7 確かめ √400 = 20個 × 0.010 g = 0.20 g", close(sq(400) * 0.010, 0.20))
check("標準7 誤り1 指数分布で λσ_m² とすると 3.5%", shown(sq(800 * 1.0) / 800, "0.035"))
check("標準7 誤り2 指数分布なら 1粒の平均 0.0050 g、800個", close(0.010 / 2, 0.0050) and close(4.0 / 0.0050, 800))

# ── 標準8　絶対零度 ─────────────────────────────────────────
u8 = [-2, -1, 0, 1, 2]
T8 = [0, 25, 50, 75, 100]
P8 = [Fr(1003, 10), Fr(1092, 10), Fr(1186, 10), Fr(1274, 10), Fr(1370, 10)]
al, be = sum(u * p for u, p in zip(u8, P8)) / 10, sum(P8) / 5
check("標準8(1) α = 91.6/10 = 9.16、β = 592.5/5 = 118.5", al == Fr(916, 100) and be == Fr(1185, 10) and sum(P8) == Fr(5925, 10))
S8 = lambda a_, b_: sum((p - a_ * u - b_) ** 2 for u, p in zip(u8, P8))  # noqa: E731
check("標準8(1) 傾きと高さを少し変えると、残差の2乗の和が増える", all(S8(al + da, be + db) > S8(al, be) for da, db in ((Fr(1, 100), 0), (-Fr(1, 100), 0), (0, Fr(1, 100)), (0, -Fr(1, 100)), (Fr(1, 100), Fr(1, 100)))))
u0 = float(-be / al)
t0 = 25 * (u0 + 2)
check("標準8(1) u₀ ≈ −12.937（−12.94）、t₀ ≈ −273.4（−273）℃", shown(-u0, "12.937") and shown(-u0, "12.94") and shown(-t0, "273.4") and shown(-t0, "273"))
check("標準8(2) Σu = 0、Σu² = 10、Σu·(1/10)(1/5) = 0", sum(u8) == 0 and sum(u * u for u in u8) == 10)
sP = lambda u: 0.20 * sq(0.2 + u * u / 10)  # noqa: E731
check("標準8(2) 0.09, 0.15, 0.82 kPa（√0.2 ≈ 0.45、√0.6 ≈ 0.77、√16.9 ≈ 4.11、u₀²/10 ≈ 16.7）", shown(sP(0), "0.09") and shown(sP(2), "0.15") and shown(sP(u0), "0.82") and shown(sq(0.2), "0.45") and shown(sq(0.6), "0.77") and shown(sq(16.9), "4.11") and shown(u0**2 / 10, "16.7"))
sl = float(al) / 25
check("標準8(3) 傾き 0.366 kPa/℃、t₀ のばらつき 2.2 ℃", shown(sl, "0.366") and shown(sP(u0) / sl, "2.2") and shown(0.82 / 0.366, "2.2"))
rs = random.Random(8)
t0s = []
for _ in range(40000):
    q = [float(al) * u + float(be) + rs.gauss(0, 0.2) for u in u8]
    a_, b_ = sum(u * p for u, p in zip(u8, q)) / 10, sum(q) / 5
    t0s.append(25 * (2 - b_ / a_))
mt = sum(t0s) / len(t0s)
check("標準8(3) 乱数で4万回くり返した t₀ の標準偏差 ≈ 2.25 ℃", close(sq(sum((q - mt) ** 2 for q in t0s) / len(t0s)), sP(u0) / sl, 0.02))
check("標準8(4) 案ア 半分の 1.1 ℃", shown(sP(u0) / sl / 2, "1.1"))
uu = -273 / 50
sI = 0.20 * sq(0.2 + uu**2 / 10)
check("標準8(4) 案イ u'₀ = −5.46、u'₀²/10 ≈ 2.98、高さ 0.36 kPa、1.0 ℃（√3.18 ≈ 1.78）", close(uu, -5.46) and shown(uu**2 / 10, "2.98") and shown(sI, "0.36") and shown(sI / sl, "1.0") and shown(sq(3.18), "1.78") and shown(0.2 * 1.78 / 0.366, "1.0"))
check("標準8(4) 案イを正確な t₀ = −273.4 でも 1.0 ℃、案アより小さい", shown(0.2 * sq(0.2 + (t0 / 50) ** 2 / 10) / sl, "1.0") and sI / sl < sP(u0) / sl / 2)
check("標準8(4) 延ばす距離 323 ℃ は 50 ℃ の6.5倍、273 ℃ は 100 ℃ の2.7倍", 50 + 273 == 323 and shown(323 / 50, "6.5") and shown(273 / 100, "2.7"))
rr = [p - (al * u + be) for u, p in zip(u8, P8)]
check("標準8 確かめ 残差 0.12, −0.14, 0.10, −0.26, 0.18、合計0、2乗の和 0.144、0.048、0.22 kPa", rr == [Fr(12, 100), -Fr(14, 100), Fr(10, 100), -Fr(26, 100), Fr(18, 100)] and sum(rr) == 0 and sum(q * q for q in rr) == Fr(144, 1000) and shown(sq(0.048), "0.22"))
b0, sb, sa = float(be - 2 * al), sP(-2), 0.2 / sq(10) / 25
bad = sq((sb / sl) ** 2 + (b0 / sl**2 * sa) ** 2)
good = sq(bad**2 + 2 * (-1 / sl) * (b0 / sl**2) * (-50 * sa**2))
check("標準8 誤り1 切片と傾きを独立とみると 1.9 ℃、負の共分散（−50σ_a²）を入れると 2.2 ℃", shown(bad, "1.9") and close(good, sP(u0) / sl, 1e-6))
check("標準8 誤り2 0.20 kPa を傾きで割ると 約0.5 ℃", shown(0.20 / sl, "0.5"))
check("標準8 もう一歩 −273.15 ℃ は −273 ± 2 ℃ の中", -275 < -273.15 < -271)

# ── 標準9　周期の3つの方法 ──────────────────────────────────
N9 = sp.symbols("N", positive=True)


def wts(N):
    ia = [0] * (N + 1)
    for j in range(1, N, 2):
        ia[j] += Fr(2, N)
        ia[j - 1] -= Fr(2, N)
    ii_ = [0] * (N + 1)
    for j in range(1, N + 1):
        ii_[j] += Fr(1, N)
        ii_[j - 1] -= Fr(1, N)
    S = sum((Fr(j) - Fr(N, 2)) ** 2 for j in range(N + 1))
    return ia, ii_, [(j - Fr(N, 2)) / S for j in range(N + 1)]


ok9 = okw9 = True
for N in range(2, 31, 2):
    ia, ii_, iu = wts(N)
    v3 = [sum(q * q for q in z) for z in (ia, ii_, iu)]
    ok9 &= v3 == [Fr(4, N), Fr(2, N * N), Fr(12, N * (N + 1) * (N + 2))]
    okw9 &= all(sum(z) == 0 and sum(j * q for j, q in enumerate(z)) == 1 for z in (ia, ii_, iu))
check("標準9(1)(2)(4) 重みの2乗の和 4/N、2/N²、12/(N(N+1)(N+2))（N = 2〜30）", ok9)
check("標準9 どの方法も、重みの和0、Σj w_j = 1（本当の周期を正しく返す）", okw9)
check("標準9(2) 方法イの重みは両端だけ ∓1/N", wts(10)[1] == [-Fr(1, 10)] + [0] * 9 + [Fr(1, 10)])
check("標準9(3) 2Nσ² − 2(N−1)σ² = 2σ²", zero(2 * N9 - 2 * (N9 - 1) - 2))
cT = lambda i, j: 2 if i == j else (-1 if abs(i - j) == 1 else 0)  # noqa: E731
check("標準9(3) 共分散の行の足し算（N = 10）でも和の分散は 2σ²", sum(cT(i, j) for i in range(10) for j in range(10)) == 2)
rt = random.Random(9)
pr9 = [(lambda z: (z[1] - z[0]) * (z[2] - z[1]))([rt.gauss(0, 1) for _ in range(3)]) for _ in range(200000)]
check("標準9(3) 乱数でも、となりの差の共分散 ≈ −σ²", close(sum(pr9) / len(pr9), -1, 0.03))
check("標準9(4) N(N+1)(2N+1)/6 − (N+1)(N/2)² = N(N+1)(N+2)/12", zero(N9 * (N9 + 1) * (2 * N9 + 1) / 6 - (N9 + 1) * (N9 / 2) ** 2 - N9 * (N9 + 1) * (N9 + 2) / 12))
A9 = lambda N: 0.1 * 2 / sq(N)  # noqa: E731
I9 = lambda N: 0.1 * sq(2) / N  # noqa: E731
U9 = lambda N: 0.1 * sq(12 / (N * (N + 1) * (N + 2)))  # noqa: E731
check("標準9(5) N = 10：0.063、0.014、0.0095 s（√10 ≈ 3.16、√110 ≈ 10.5）", shown(A9(10), "0.063") and shown(I9(10), "0.014") and shown(U9(10), "0.0095") and shown(sq(10), "3.16") and shown(sq(110), "10.5") and 10 * 11 * 12 / 12 == 110)
check("標準9(5) 方法ウの重み (j − 5)/110、端で 0.045", wts(10)[2] == [Fr(j - 5, 110) for j in range(11)] and shown(5 / 110, "0.045"))
check("標準9 図1 方法アの重みは ∓0.2 が10個、t₁₀ は0", wts(10)[0] == [Fr(-1, 5), Fr(1, 5)] * 5 + [0])
check("標準9 確かめ N = 1 で √2σ", close(sq(12 / (1 * 2 * 3)), sq(2)))
check("標準9 確かめ N = 100：0.020、0.0014、0.00034 s", shown(A9(100), "0.020") and shown(I9(100), "0.0014") and shown(U9(100), "0.00034"))
check("標準9 確かめ 10倍で、アは約1/3、イは1/10、ウは約1/30（1/28）", close(A9(10) / A9(100), sq(10)) and close(I9(10) / I9(100), 10) and 27 < U9(10) / U9(100) < 32)
check("標準9 誤り1 符号を正にすると (4N − 2)σ²、N = 10 で 0.062 s", zero(2 * N9 + 2 * (N9 - 1) - (4 * N9 - 2)) and shown(0.1 * sq(38) / 10, "0.062"))
check("標準9 誤り2 点の数を N 個とすると N(N²−1)/12、N = 1 で0", all(sum((j - Fr(N - 1, 2)) ** 2 for j in range(N)) == Fr(N * (N * N - 1), 12) for N in (1, 2, 5, 10)))
# もう一歩：周期 T_j のほうが独立にばらつく（分散1）とき、t_j = T_1 + … + T_j。重み w_j から T_j の係数は Σ_{i≥j} w_i
okz = True
for N in range(4, 31, 2):
    vv = [sum(sum(z[j:]) ** 2 for j in range(1, N + 1)) for z in wts(N)]
    okz &= vv[1] == Fr(1, N) and vv[0] == Fr(2, N) and vv[1] < vv[2] and vv[1] < vv[0]
check("標準9 もう一歩 周期のほうがばらつくときは、イがいちばん小さい（1/N。N = 4〜30）", okz)

sys.exit(0 if ok_all else 1)
