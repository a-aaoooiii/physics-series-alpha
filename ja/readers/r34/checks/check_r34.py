#!/usr/bin/env python3
"""読み物 第34巻「確率と統計」の検算。本文の式と数値、図の曲線のもとの式と図に書いた数を、
原稿とは独立に SymPy と数値で確かめる。図の乱数のデータは figs.typ から読み取り、本文に書いた数と照らす。
図の式は readers/r34/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r34/checks/check_r34.py   （各行が OK なら合格）"""
import itertools
import math
import pathlib
import re
from collections import Counter
from fractions import Fraction as F

import sympy as sp

HERE = pathlib.Path(__file__).resolve().parent.parent
FIGS = (HERE / "figs.typ").read_text()
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(a, b, tol):
    return abs(float(a) - float(b)) <= tol


def numbers(name):
    """figs.typ の「#let 名前 = (…)」の数の並び（入れ子なら並びの並び）"""
    m = re.search(rf"#let {re.escape(name)} = \((.*?)\n?\)\n", FIGS, re.S)
    body = m[1]
    rows = re.findall(r"\(([^()]*)\)", body)
    conv = lambda t: [float(v) for v in t.split(",") if v.strip()]  # noqa: E731
    return [conv(r) for r in rows] if rows else conv(body)


def gauss(x, mu=0.0, s=1.0):
    return math.exp(-((x - mu) ** 2) / (2 * s * s)) / (s * math.sqrt(2 * math.pi))


def integrate(f, a, b, n=4000):
    h = (b - a) / n
    return h / 3 * sum((1 if i in (0, n) else 4 if i % 2 else 2) * f(a + i * h) for i in range(n + 1))


# ── はじめに・おわりに ─────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", FIGS))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])

# ── 第1章 ─────────────────────────────────────────
check("第1章 1万個：信号 100・雑音 9900、知らせ 95 と 198、合わせて 293", (10000 * F(1, 100), 10000 * F(99, 100), 100 * F(95, 100), 9900 * F(2, 100), 95 + 198) == (100, 9900, 95, 198, 293))
check("第1章 95/293 = 0.324（約 0.32、3割ほど、3分の1ほど）", near(95 / 293, 0.32, 0.005))
check("第1章 半分が信号なら 4750 と 100、4750/4850 = 0.979（約 0.98）", 5000 * F(95, 100) == 4750 and 5000 * F(2, 100) == 100 and near(4750 / 4850, 0.98, 0.005))
PB = F(1, 100) * F(95, 100) + F(99, 100) * F(2, 100)
check("第1章 条件付き確率の式でも同じ：P(知らせる) = 0.0293、0.0095/0.0293 = 95/293", PB == F(293, 10000) and F(95, 10000) / PB == F(95, 293))
dice2 = list(itertools.product(range(1, 7), repeat=2))
for name, hit, allp, rowp in (("和が10以上", lambda i, j: i + j >= 10, F(1, 6), F(1, 2)), ("和が7", lambda i, j: i + j == 7, F(1, 6), F(1, 6))):
    A = [d for d in dice2 if hit(*d)]
    B = [d for d in dice2 if d[0] == 6]
    AB = [d for d in A if d[0] == 6]
    check(f"第1章・図1.2 {name}：全体で {len(A)}/36 = {allp}、1つ目が6の行で {len(AB)}/6 = {rowp}", F(len(A), 36) == allp and F(len(AB), 36) / F(len(B), 36) == rowp)
check("第1章 和が10以上で1つ目が6なら、2つ目は 4、5、6", [j for j in range(1, 7) if 6 + j >= 10] == [4, 5, 6])
check("第1章 和が7：1つ目が何の目でも、勝てる2つ目は1つずつ", all(sum(i + j == 7 for j in range(1, 7)) == 1 for i in range(1, 7)))
check("第1章 独立なら P(A∩B) = P(A)P(B)：和が7 と 1つ目が6 で 1/36 = 1/6 × 1/6（和が10以上では成り立たない）", F(1, 36) == F(1, 6) * F(1, 6) and F(3, 36) != F(1, 6) * F(1, 6))
check("図1.1 帯の幅：信号 0.118 cm・雑音 11.682 cm の比は 1 : 99、下の帯 0.03 cm × 293 = 8.79 cm", near(0.01 * 11.8 * 99, 11.8 - 0.118, 1e-9) and near(0.03 * 293, 8.79, 1e-9))

# ── 第2章 ─────────────────────────────────────────
tau = 10
S = lambda t: math.exp(-t / tau)  # noqa: E731
check("第2章 平均寿命 10 s：5 s 残る 0.61、はじめの 5 s で 0.39、次の 5 s で 0.24、1秒あたり 0.08", near(S(5), 0.61, 0.005) and near(1 - S(5), 0.39, 0.005) and near(S(5) - S(10), 0.24, 0.005) and near(0.39 / 5, 0.08, 0.005))
check("第2章・図2.1 10 s から 20 s の面積 0.233（約 0.23）", near(S(10) - S(20), 0.23, 0.005) and near(integrate(lambda t: math.exp(-t / tau) / tau, 10, 20), S(10) - S(20), 1e-9))
check("図2.1 柱の高さ（幅 5 s で 0.0787、幅 1 s で 0.0952）は、縦軸の 0.115 より下で、せまいほど p(0) = 0.1 に近い", near((1 - S(5)) / 5, 0.0787, 1e-4) and near(1 - S(1), 0.0952, 1e-4))
x, t, T0 = sp.symbols("x t tau", positive=True)
pt = sp.exp(-t / T0) / T0
check("第2章 指数分布：全体の面積 1、期待値 τ", sp.integrate(pt, (t, 0, sp.oo)) == 1 and sp.simplify(sp.integrate(t * pt, (t, 0, sp.oo)) - T0) == 0)
check("第2章 平均寿命が過ぎても 37% が残る", near(math.exp(-1), 0.37, 0.005))
check("第2章 サイコロの期待値 3.5", F(sum(range(1, 7)), 6) == F(7, 2))
check("第2章 ±1 のコイン：平均 0、分散 1", (1 - 1) / 2 == 0 and (1 + 1) / 2 == 1)
check("第2章 0か2が半々：平均の2乗 1、2乗の平均 2、差 1 = 分散", (0 + 2) / 2 == 1 and (0 + 4) / 2 == 2 and ((0 - 1) ** 2 + (2 - 1) ** 2) / 2 == 1)
coins4 = Counter(sum(c) for c in itertools.product((1, -1), repeat=4))
check("第2章・図2.3 4枚の和：±4 が1通りずつ、±2 が4通りずつ、0 が6通り", dict(coins4) == {4: 1, 2: 4, 0: 6, -2: 4, -4: 1})
check("第2章 16×2 + 4×8 = 64、64/16 = 4、標準偏差 2", 16 * 2 + 4 * 8 == 64 == sum(s * s * m for s, m in coins4.items()) and 64 / 16 == 4)
check("第2章 2枚の積は +1、−1、−1、+1 で、足すと 0", [a * b for a, b in itertools.product((1, -1), repeat=2)] == [1, -1, -1, 1])
check("第2章 分散の足し算：和の2乗の平均は、4通りでは 2 = 1 + 1、そろえて置くと 4", sum((a + b) ** 2 for a, b in itertools.product((1, -1), repeat=2)) / 4 == 2 and ((2) ** 2 + (-2) ** 2) / 2 == 4)
check("第2章・図2.4 100 枚でばらつき 10、平均のばらつき 0.1、1万枚の平均で 0.01", math.sqrt(100) == 10 and 1 / math.sqrt(100) == 0.1 and 1 / math.sqrt(10000) == 0.01)
check("図2.2 2つの山（σ = 0.6、1.4）は、どちらも面積 1、頂上 0.665 と 0.285 は縦の線 0.72 より下", near(integrate(lambda v: gauss(v, 0, 0.6), -8, 8), 1, 1e-8) and near(integrate(lambda v: gauss(v, 0, 1.4), -14, 14), 1, 1e-8) and gauss(0, 0, 0.6) < 0.72)

# ── 第3章 ─────────────────────────────────────────
c31 = [int(v) for v in numbers("counts31")]
check(f"図3.1 60 個、平均 {sum(c31) / 60:.2f}（4 くらい）、はじめは 6, 2, 1, 2, 3, 0, 7", len(c31) == 60 and near(sum(c31) / 60, 4, 0.1) and c31[:7] == [6, 2, 1, 2, 3, 0, 7])
check("第3章 60 秒のうち、2〜6個が 48 回（80%）、10 個の秒も 0 個の秒もある", sum(2 <= v <= 6 for v in c31) == 48 and 48 / 60 == 0.8 and max(c31) == 10 and min(c31) == 0)
binom = lambda N, p, n: math.comb(N, n) * p**n * (1 - p) ** (N - n)  # noqa: E731
pois = lambda lam, n: lam**n * math.exp(-lam) / math.factorial(n)  # noqa: E731
check("第3章 0.2 × 0.8³ = 0.1024、4通りで 0.41", near(0.2 * 0.8**3, 0.1024, 1e-12) and near(4 * 0.1024, 0.41, 0.0005) and near(binom(4, 0.2, 1), 0.4096, 1e-12))
q, n_, N_ = sp.symbols("q n N", positive=True)
check("第3章 0か1の分散 p(1 − p)、コイン 100 枚で平均 50・分散 25・標準偏差 5", sp.expand(q - q**2 - q * (1 - q)) == 0 and 100 * 0.5 == 50 and 100 * 0.25 == 25)
check("第3章 二項分布の平均 Np・分散 Np(1−p)（N = 100, p = 0.5 で直接足す）", near(sum(n * binom(100, 0.5, n) for n in range(101)), 50, 1e-9) and near(sum((n - 50) ** 2 * binom(100, 0.5, n) for n in range(101)), 25, 1e-9))
check("第3章 100 枚でちょうど 50 枚 0.0796（約 8%）、400 枚で 200 枚、1万枚で 5000 枚はもっと小さい", near(binom(100, 0.5, 50), 0.08, 0.001) and binom(100, 0.5, 50) > math.comb(400, 200) / 2**400 > math.comb(10000, 5000) / 2**10000)
check("第3章 (1 − 4/N)^N：10 個 0.006、100 個 0.017、1000 個 0.018、行き先 e^−4 = 0.018", near(0.6**10, 0.006, 5e-4) and near(0.96**100, 0.017, 5e-4) and near(0.996**1000, 0.018, 5e-4) and near(math.exp(-4), 0.018, 5e-4))
check("第3章 (1 + x/N)^N の行き先は e^x：第2巻の貯金の x = 1（2、2.25、2.71、… → e）と、x = −4", f"{1.5**2:.2f}" == "2.25" and f"{(1 + 1 / 365)**365:.2f}" == "2.71" and all(near((1 + v / 1e7) ** 1e7, math.exp(v), 1e-5) for v in (1, -4)))
check("第3章 10²⁰ 個でも 0.0183：ln(1 − p) の1次の近似で −4（ずれは 16/(2N)）", near(math.exp(1e20 * math.log1p(-4e-20)), math.exp(-4), 1e-9))
check("第3章 ポアソン分布は二項分布の行き先（N = 10⁶、n = 0〜10 で 1e-5 以内）", all(near(math.comb(10**6, n) * (4e-6) ** n * (1 - 4e-6) ** (10**6 - n), pois(4, n), 1e-5) for n in range(11)))
check("第3章 平均4：0個 2%、4個 20%、2〜6個 0.798（約 80%）", near(pois(4, 0), 0.02, 0.005) and near(pois(4, 4), 0.20, 0.005) and near(sum(pois(4, n) for n in range(2, 7)), 0.80, 0.02))
check("第3章 ポアソン分布の平均も分散も λ（λ = 4）", near(sum(n * pois(4, n) for n in range(80)), 4, 1e-9) and near(sum((n - 4) ** 2 * pois(4, n) for n in range(80)), 4, 1e-9))
check("第3章 100 個で ±10（10%）、1万個で ±100（1%）、割合で10倍確かにするには100倍", math.sqrt(100) / 100 == 0.1 and math.sqrt(1e4) / 1e4 == 0.01 and 1e4 / 100 == 100)
t33 = numbers("times33")
check(f"図3.3 10 s のあいだに {len(t33)} 個（1秒に平均4個）、時刻は増える順で 0〜10 s", len(t33) == 39 and t33 == sorted(t33) and 0 < t33[0] and t33[-1] < 10)
check("第3章・図3.3 待ち時間：平均 0.25 s、0.1 s 以内に次が来る 33%", 1 / 4 == 0.25 and near(1 - math.exp(-0.4), 0.33, 0.005))
check("図3.3 1個も来ない確率 e^−4t は、平均 4t のポアソン分布の n = 0（t = 0.3）", near(pois(4 * 0.3, 0), math.exp(-1.2), 1e-12))

# ── 第4章 ─────────────────────────────────────────


def ways(m):
    return Counter(sum(d) for d in itertools.product(range(1, 7), repeat=m))


w2, w3 = ways(2), ways(3)
check("第4章・図4.1 2個：7 が6通り、2 と 12 が1通り。3個：216 通り、3 と 18 が1通り、10 と 11 が 27 通り", (w2[7], w2[2], w2[12], sum(w3.values()), w3[3], w3[18], w3[10], w3[11]) == (6, 1, 1, 216, 1, 1, 27, 27))
check("図4.1 3個の和の平均 10.5、分散 35/4", F(sum(s * m for s, m in w3.items()), 216) == F(21, 2) and F(sum(s * s * m for s, m in w3.items()), 216) - F(21, 2) ** 2 == F(35, 4))
check("図4.1 3個の和とガウス分布の差は、どの棒でも 0.009 以内", max(abs(w3[s] / 216 - gauss(s, 10.5, math.sqrt(35 / 4))) for s in range(3, 19)) < 0.009)
sg = sp.symbols("sigma", positive=True)
mu = sp.symbols("mu", real=True)
xr = sp.symbols("xr", real=True)
pg = sp.exp(-((xr - mu) ** 2) / (2 * sg**2)) / sp.sqrt(2 * sp.pi * sg**2)
check("第4章 ガウス分布の面積 1、平均 μ、分散 σ²", sp.simplify(sp.integrate(pg, (xr, -sp.oo, sp.oo))) == 1 and sp.simplify(sp.integrate(xr * pg, (xr, -sp.oo, sp.oo)) - mu) == 0 and sp.simplify(sp.integrate((xr - mu) ** 2 * pg, (xr, -sp.oo, sp.oo)) - sg**2) == 0)
check("第4章 ±σ に 68%、±2σ に 95%", near(math.erf(1 / math.sqrt(2)), 0.68, 0.005) and near(math.erf(2 / math.sqrt(2)), 0.95, 0.005))
check("第4章 コイン 100 枚：40〜60 枚は 0.965（96%）", int(100 * sum(binom(100, 0.5, n) for n in range(40, 61))) == 96)
check("第4章 100! は 158 けた、10! = 3628800、スターリングの公式は 0.8% 小さい", len(str(math.factorial(100))) == 158 and math.factorial(10) == 3628800 and near(1 - math.sqrt(20 * math.pi) * 10**10 * math.exp(-10) / math.factorial(10), 0.008, 5e-4))
st = [1 - math.exp(0.5 * math.log(2 * math.pi * n) + n * math.log(n) - n - math.lgamma(n + 1)) for n in (5, 10, 50, 100)]
check("第4章 スターリングの公式のずれの割合は、n が大きいほど小さい", st == sorted(st, reverse=True) and st[-1] > 0)
coin = lambda N: math.cos(1 / math.sqrt(N)) ** N  # noqa: E731
flat = lambda N: (math.sin(math.sqrt(3 / N)) / math.sqrt(3 / N)) ** N  # noqa: E731
check("第4章 コイン1枚の矢印2本（±1 rad）の平均は cos 1 = 0.540、10 枚なら cos(1/√10) の 10 乗で 0.601", near(abs((complex(math.cos(1), math.sin(1)) + complex(math.cos(1), -math.sin(1))) / 2 - 0.540), 0, 5e-4) and near(math.cos(1 / math.sqrt(10)) ** 10, 0.601, 5e-4))
check("第4章 表：コイン 0.540、0.601、0.606", [f"{coin(N):.3f}" for N in (1, 10, 100)] == ["0.540", "0.601", "0.606"])
check("第4章 表：平らな分布（幅 2√3 で標準偏差1）0.570、0.603、0.606", [f"{flat(N):.3f}" for N in (1, 10, 100)] == ["0.570", "0.603", "0.606"])
check("第4章 表：行き先 e^(−1/2) = 0.607", f"{math.exp(-0.5):.3f}" == "0.607")
k = sp.symbols("k", real=True)
check("第4章 平らな分布の標準偏差 1：∫x²/(2√3) dx = 1、特性関数 sin(√3k)/(√3k)", sp.integrate(xr**2 / (2 * sp.sqrt(3)), (xr, -sp.sqrt(3), sp.sqrt(3))) == 1 and near(integrate(lambda v: math.cos(v) / (2 * math.sqrt(3)), -math.sqrt(3), math.sqrt(3)), flat(1), 1e-9))
kp = sp.symbols("kp", positive=True)
check("第4章 e^(ikX) の展開は 1 + ikX − k²X²/2 + …", sp.expand(sp.series(sp.exp(sp.I * kp * xr), kp, 0, 3).removeO() - (1 + sp.I * kp * xr - kp**2 * xr**2 / 2)) == 0)
for nm, ph in (("コイン cos k", sp.cos(kp)), ("平ら sin(√3k)/(√3k)", sp.sin(sp.sqrt(3) * kp) / (sp.sqrt(3) * kp)), ("指数分布（平均を引いたもの）e^(−ik)/(1 − ik)", sp.exp(-sp.I * kp) / (1 - sp.I * kp))):
    check(f"第4章 {nm} は 1 − k²/2 から始まる", sp.simplify(sp.series(ph, kp, 0, 3).removeO() - (1 - kp**2 / 2)) == 0)
    val = complex(ph.subs(kp, sp.Rational(1, 1000)).evalf(40)) ** (10**6)
    check(f"第4章 {nm}：[φ(k/√N)]^N は N = 10⁶ で e^(−1/2) に近い（ずれ {abs(val - math.exp(-0.5)):.1e}）", abs(val - math.exp(-0.5)) < 1e-3)
check("第4章 ガウス分布の特性関数は e^(−k²/2)（k = 1 を数値で）", near(integrate(lambda v: gauss(v) * math.cos(v), -12, 12), math.exp(-0.5), 1e-9))


def uni_sum(N, v):
    if v <= 0 or v >= N:
        return 0.0
    y = min(v, N - v)
    return sum((-1) ** j * math.comb(N, j) * (y - j) ** (N - 1) for j in range(int(y) + 1)) / math.factorial(N - 1)


def exp_sum(N, v):
    return 0.0 if v < 0 else math.exp(-v) if N == 1 else 0.0 if v == 0 else math.exp((N - 1) * math.log(v) - v - math.lgamma(N))


for nm, dens, mean, sd in (("平ら", uni_sum, lambda N: N / 2, lambda N: math.sqrt(N / 12)), ("指数分布", exp_sum, lambda N: N, lambda N: math.sqrt(N))):
    gaps = []
    for N in (4, 30):
        f = lambda z, N=N: sd(N) * dens(N, mean(N) + sd(N) * z)  # noqa: E731
        lo, hi = -mean(N) / sd(N), (mean(N) / sd(N) if nm == "平ら" else 16)
        m0, m1, m2 = (integrate(lambda z, j=j: z**j * f(z), lo, hi) for j in range(3))
        gaps.append(max(abs(f(z / 20) - gauss(z / 20)) for z in range(-64, 65)))
        check(f"図4.2 {nm} {N} 個：面積 1、平均 0、分散 1", near(m0, 1, 2e-3) and near(m1, 0, 5e-3) and near(m2, 1, 2e-2))
    check(f"図4.2 {nm}：ガウス分布とのずれ {gaps[0]:.3f}（4個）→ {gaps[1]:.3f}（30 個）", gaps[1] < gaps[0] and gaps[1] < 0.04)
bin30 = max(abs(binom(30, 0.5, n) * math.sqrt(30) / 2 - gauss((n - 15) / (math.sqrt(30) / 2))) for n in range(31))
check(f"図4.2 0か1 の 30 個：棒の高さとガウス分布のずれ {bin30:.3f}", bin30 < 0.01)
b = sp.symbols("b", positive=True)
th = sp.symbols("theta", real=True)
check("第4章 壁の光：x = b tan θ、θ が一様なら p(x) = (1/π) b/(x² + b²)", sp.simplify(sp.diff(sp.atan(xr / b), xr) / sp.pi - b / (sp.pi * (xr**2 + b**2))) == 0)
far = 1 - 2 / math.pi * math.atan(100)
check(f"第4章 100 m より遠くは {1 / far:.0f} 回に1回（およそ 160 回）", near(1 / far, 160, 5))
check("第4章 半分は正面から 1 m 以内（たいていは正面の近く）", near(2 / math.pi * math.atan(1), 0.5, 1e-12))
L = sp.symbols("L", positive=True)
check("第4章 ローレンツ型：∫x²p は、範囲を広げると限りなく大きくなる", sp.limit(sp.integrate(xr**2 / (sp.pi * (1 + xr**2)), (xr, -L, L)), L, sp.oo) == sp.oo)
check("第4章 ローレンツ型の特性関数 e^(−b|k|)：N 個の平均は [e^(−b|k|/N)]^N = e^(−b|k|) で、1個と同じ", sp.simplify(sp.exp(-b * kp / N_) ** N_ - sp.exp(-b * kp)) == 0 and sp.simplify(sp.integrate(sp.exp(-b * kp) * sp.cos(kp * L), (kp, 0, sp.oo)) / sp.pi - b / (sp.pi * (L**2 + b**2))) == 0)
mg, ml = numbers("mean-gauss"), numbers("mean-lorentz")
ns = [1, 2, 3, 5, 7] + list(range(10, 1001, 5))
check("図4.3 データは3本ずつ、204 点ずつ、枠 ±5 の中", len(mg) == len(ml) == 3 and all(len(r) == len(ns) == 204 for r in mg + ml) and max(abs(v) for r in mg + ml for v in r) < 5)
check("図4.3 ガウス分布は 200 個から先で 0 から 0.2 以内（ばらつきの目安 1/√200 = 0.07 の3倍）", all(abs(v) <= 0.21 for r in mg for n, v in zip(ns, r) if n >= 200))
check("図4.3 ローレンツ型は 200 個から先でも、となりの点へ 1 以上跳ぶところがある", all(any(abs(r[i + 1] - r[i]) > 0.3 for i in range(len(ns) - 1) if ns[i] >= 100) for r in ml) and any(abs(r[i + 1] - r[i]) > 1 for r in ml for i in range(len(ns) - 1) if ns[i] >= 200))
try:
    import numpy as np
    same = True
    for seed, rg, rl in zip((3408, 3416, 3403), mg, ml):
        rng = np.random.default_rng(seed)
        g = np.cumsum(rng.normal(0, 1, 1000)) / np.arange(1, 1001)
        lo_ = np.cumsum(np.tan(np.pi * (rng.random(1000) - 0.5))) / np.arange(1, 1001)
        same &= all(near(g[n - 1], v, 0.0051) for n, v in zip(ns, rg)) and all(near(lo_[n - 1], v, 0.0051) for n, v in zip(ns, rl))
    check("図4.3 データは、決めた種の乱数から作り直した平均と同じ", same)
except ImportError:
    pass

# ── 第5章 ─────────────────────────────────────────
wk = re.findall(r'"([+-]{100})"', FIGS)
orig = re.findall(r'"([+-]{100})"', (HERE.parent.parent / "volumes" / "v34" / "sec08.typ").read_text())
ends = [sum(1 if ch == "+" else -1 for ch in w) for w in wk]
ext = max(abs(sum(1 if ch == "+" else -1 for ch in w[:i])) for w in wk for i in range(101))
check(f"図5.1 3本の歩みは本編と同じ並び、終わりは {ends}、いちばん遠くて {ext}（縦軸の ±21 の中）", wk == orig and len(wk) == 3 and ext <= 20)
check("第5章 4歩：出発点に戻るのは 16 通りのうち6通り、2乗の平均 4 = 歩数（2歩ぶん）", coins4[0] == 6 and sum(s * s * m for s, m in coins4.items()) / 16 == 4)
check("第5章 100 歩で 10 歩ぶん、1万歩で 100 歩ぶん", math.sqrt(100) == 10 and math.sqrt(10**4) == 100)
aa, ta, D, tt = sp.symbols("a tau D t", positive=True)
check("第5章 N a² = 2 D t（N = t/τ、D = a²/(2τ)）", sp.simplify((tt / ta) * aa**2 - 2 * (aa**2 / (2 * ta)) * tt) == 0)
G = sp.exp(-(xr**2) / (4 * D * tt)) / sp.sqrt(4 * sp.pi * D * tt)
check("第5章 ガウス分布で μ = 0、σ² = 2Dt とすると熱核", sp.simplify(pg.subs({mu: 0, sg: sp.sqrt(2 * D * tt)}) - G) == 0)
check("第5章 熱核は拡散方程式を満たし、2乗の平均は 2Dt", sp.simplify(sp.diff(G, tt) - D * sp.diff(G, xr, 2)) == 0 and sp.simplify(sp.integrate(xr**2 * G, (xr, -sp.oo, sp.oo)) - 2 * D * tt) == 0)
check("第5章・図5.2 20 歩で出発点：0.176、熱核 × 2 で 0.178、√20 = 4.5", near(math.comb(20, 10) / 2**20, 0.176, 5e-4) and near(2 * gauss(0, 0, math.sqrt(20)), 0.178, 5e-4) and near(math.sqrt(20), 4.5, 0.05))
check("図5.2 棒と曲線の差は、どの位置でも 0.003 以内", max(abs(math.comb(20, n) / 2**20 - 2 * gauss(2 * n - 20, 0, math.sqrt(20))) for n in range(21)) < 0.003)
check("第5章 勘定：100/2 + 60/2 = 80 = (100 + 60)/2、90 より少ない", 100 / 2 + 60 / 2 == 80 == (100 + 60) / 2 and 80 < 90)
P = sp.Function("P")
h = sp.symbols("h", positive=True)
poly = 3 + 2 * xr + 5 * xr**2 - xr**3 + xr**4
check("第5章 両どなりの平均との差は (a²/2) P'' に近づく（4次の多項式で）", sp.simplify(sp.limit(((poly.subs(xr, xr - h) + poly.subs(xr, xr + h)) / 2 - poly) / h**2, h, 0) - sp.diff(poly, xr, 2) / 2) == 0)
Ds = 5e-10
check("第5章 砂糖：10 μm に 0.1 s、1 cm に 10⁵ s（1日あまり）、距離 1000 倍で時間 100 万倍", near(1e-10 / (2 * Ds), 0.1, 1e-9) and near(1e-4 / (2 * Ds), 1e5, 1e-3) and 1 < 1e5 / 86400 < 1.5 and near(1e-2 / 1e-5, 1000, 1e-6) and near(1e5 / 0.1, 1e6, 1e-3))
check("第5章 時間2倍で距離 1.4 倍、距離2倍に時間4倍", near(math.sqrt(2), 1.4, 0.02) and 2**2 == 4)

# ── 第6章 ─────────────────────────────────────────
check("第6章 正方形：10.1² = 102.0、9.9² = 98.0、傾き 2x = 20、0.1 × 20 = 2", near(10.1**2, 102, 0.05) and near(9.9**2, 98, 0.05) and 2 * 10 == 20 and near(0.1 * 20, 2, 1e-12))
check("第6章・図6.1 独立 √(3² + 4²) = 5、相関係数 1 で 7、−1 で 1", math.hypot(3, 4) == 5 and [math.sqrt(9 + 16 + 2 * r * 12) for r in (1, 0, -1)] == [7, 5, 1])
rel = math.sqrt((0.002 / 1.000) ** 2 + (2 * 0.005 / 2.007) ** 2)
g0 = 4 * math.pi**2 * 1.000 / 2.007**2
check(f"第6章 振り子：g = {g0:.2f}、周期 0.005/2.007 = 0.25%、√(0.2² + 0.5²) = 0.54%、±{g0 * rel:.3f}（0.05）", near(g0, 9.80, 0.005) and near(0.005 / 2.007 * 100, 0.25, 0.005) and near(0.2**2 + 0.5**2, 0.29, 1e-12) and near(math.sqrt(0.29), 0.54, 0.005) and near(rel * 100, 0.54, 0.005) and near(g0 * rel, 0.05, 0.005))
check("第6章 振り子：2乗してくらべると、周期の分は長さの分の6倍", round((2 * 0.005 / 2.007) ** 2 / 0.002**2) == 6 and round(0.5**2 / 0.2**2) == 6)
Ls, Ts = sp.symbols("L T", positive=True)
gs = 4 * sp.pi**2 * Ls / Ts**2
check("第6章 g の式の「どれだけ効くか」：長さは割合の1倍、周期は2倍", sp.simplify(sp.diff(gs, Ls) * Ls / gs) == 1 and sp.simplify(sp.diff(gs, Ts) * Ts / gs) == -2)
check("第6章 0.1 s を 4回で 0.05 s、100 回で 0.01 s", 0.1 / math.sqrt(4) == 0.05 and near(0.1 / math.sqrt(100), 0.01, 1e-12))
pts = [(1, F("2.0")), (2, F("4.3")), (3, F("6.0"))]
xb, yb = F(6, 3), sum(y for _, y in pts) / 3
A = sum((X - xb) * (Y - yb) for X, Y in pts) / sum((X - xb) ** 2 for X, _ in pts)
Bc = yb - A * xb
res = [Y - (A * X + Bc) for X, Y in pts]
check("第6章・図6.3 直線 y = 2.0x + 0.1、残差 −0.1、+0.2、−0.1、2乗の和 0.06", (A, Bc) == (2, F("0.1")) and res == [F("-0.1"), F("0.2"), F("-0.1")] and sum(r * r for r in res) == F("0.06"))
res2 = [Y - (F("2.2") * (X - xb) + yb) for X, Y in pts]
check("第6章 まん中の高さ 4.1 のまま傾きを 2.2 にすると、2乗の和 0.14", yb == F("4.1") and sum(r * r for r in res2) == F("0.14"))
check("第6章 まん中の点の高さを変えても、傾きは変わらず、高さの平均だけが変わる（x − x̄ = 0）", all(sum((X - xb) * v for (X, _), v in zip(pts, (F(2), m, F(6)))) / 2 == 2 for m in (F(4), F("4.3"), F(7))))
check("第6章 3点の傾きは (6.0 − 2.0)/2 = 2.0", (pts[2][1] - pts[0][1]) / 2 == A)
check("第6章 傾きのばらつき：差は 0.2 × √2 = 0.28、2で割って 0.14（σ/√Σ(x − x̄)² とも同じ）", near(0.2 * math.sqrt(2), 0.28, 0.005) and near(0.2 * math.sqrt(2) / 2, 0.14, 0.005) and near(0.2 / math.sqrt(2), 0.2 * math.sqrt(2) / 2, 1e-12))
check("第6章 ばねのつり合い：残差の和 0（力）と x × 残差の和 0（回すはたらき）", sum(res) == 0 and sum(X * r for (X, _), r in zip(pts, res)) == 0)
check("第6章 棒に重さ w があると、力のつり合い（残差の和 = w/k）で、棒は w/(3k) だけ下がる（w/k = 0.3 で 0.1）", sum(Y - (A * X + Bc - F(1, 10)) for X, Y in pts) == F(3, 10))
check("図6.3 点は、直線から 10 倍に引きのばした高さで、枠（0〜7.6）の中", all(0 < 2 * X + 0.1 + 10 * float(r) < 7.6 for (X, _), r in zip(pts, res)) and "let mag = 10" in FIGS)

cases = [v for v in itertools.product((0, 1), repeat=4) if sum(v) == 1]
prob_one = sum(math.prod(F(1 if bit else 4, 5) for bit in row) for row in cases)
check("図3.2 1個だけが崩壊する排反な4通りを足す",
      len(cases) == 4 and prob_one == F("0.4096") and "0.4096" in FIGS)
check("図5.3 拡散距離が1、2、3倍なら時間は1、4、9倍",
      [round((k * 1e-5)**2 / (2 * Ds) / 0.1) for k in (1, 2, 3)] == [1, 4, 9])
check("図6.2 独立な測定の平均で標準偏差だけが縮み、共通の遅れは残る",
      all(near(math.sqrt(n * .1**2) / n, sd, 1e-12) and n * F(1, 5) / n == F("0.2")
          for n, sd in ((1, .1), (4, .05), (100, .01))))

print("すべて OK" if ok_all else "NG があります")
raise SystemExit(0 if ok_all else 1)
