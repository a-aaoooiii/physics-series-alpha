#!/usr/bin/env python3
"""問題集 第35巻「統計力学Ⅰ」標準1〜10 の検算（乙）。
問題文で与えた値・小問の答え・解説の要になる途中の結果・確かめと「よくある誤り」の値・図の中の数値を確かめる。
できるだけ、解説の式とは別の道（全部を数え上げる、数値積分、乱数での抜き取り、動きを追う計算）で確かめる。
使い方: python3 -B ja/problems/p35/checks/check_p35_hyojun.py   （各行が OK なら合格）"""
import itertools
import math
import random
import sys
from decimal import ROUND_HALF_UP, Decimal
from fractions import Fraction as Fr
from math import comb, exp, lgamma, pi, sqrt

import numpy as np
import sympy as sp

ok_all = True
ln = math.log
kB, NA, R = 1.381e-23, 6.022e23, 8.314
random.seed(35)
rng = np.random.default_rng(35)


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, rel=1e-6, abs_=1e-9):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def shown(val, txt):
    """原稿に書いた数 txt（"0.186"、"3.5e2" など）が、丸める前の値 val を、その桁で四捨五入したものか。"""
    m, _, e = txt.partition("e")
    d = Decimal(repr(float(val))) / (Decimal(10) ** int(e or 0))
    return d.quantize(Decimal(m), rounding=ROUND_HALF_UP) == Decimal(m)


def simpson(f, a, b, n=2000):
    h = (b - a) / n
    s = f(a) + f(b)
    for i in range(1, n):
        s += (4 if i % 2 else 2) * f(a + i * h)
    return s * h / 3


def bisect(f, a, b, n=200):
    fa = f(a)
    for _ in range(n):
        c = (a + b) / 2
        if (f(c) > 0) == (fa > 0):
            a = c
        else:
            b = c
    return (a + b) / 2


def s(x):
    return 0.0 if x <= 0 or x >= 1 else -x * ln(x) - (1 - x) * ln(1 - x)


def lnC(n, r):
    return lgamma(n + 1) - lgamma(r + 1) - lgamma(n - r + 1)


def zero(x):
    return sp.simplify(x) == 0


# ── 標準1　0が9割の記録 ─────────────────
check("標準1 与える値 s(0.1) = 0.325、ln2 = 0.693", shown(s(0.1), "0.325") and shown(ln(2), "0.693"))
check("標準1(1) 標準偏差 √(N·0.1·0.9) = 0.3√N、N = 10⁶ で期待値10万・標準偏差300", close(sqrt(1e6 * 0.1 * 0.9), 300) and close(0.1 * 1e6, 1e5))
cnt = rng.binomial(10**6, 0.1, 20000)
check("標準1(1) 乱数で作った記録（N = 10⁶）の1の数の平均と幅", close(cnt.mean(), 1e5, 1e-3) and close(cnt.std(), 300, 0.03))
check("標準1(1) 0.9^(0.9N)·0.1^(0.1N) = e^(−N s(0.1))（N = 100）", close(0.9**90 * 0.1**10, exp(-100 * s(0.1))))
check("標準1(1) 1つ変わるごとに 1/9 倍。N = 10⁶ で標準偏差の3倍ずれても、確率の対数の変化は 1% 以下", close(0.1 / 0.9, 1 / 9) and 3 * 300 * ln(9) / (1e6 * s(0.1)) < 0.01)
Nn = 10**6
tail = [lnC(Nn, k) + k * ln(0.1) + (Nn - k) * ln(0.9) for k in range(100000 - 1500, 100000 + 1501)]
check("標準1(1) 標準偏差の5倍以内の並びの確率の合計はほぼ1（N = 10⁶）", close(sum(exp(t) for t in tail), 1, 1e-5))
check("標準1(1) W の対数は N s(0.1) とほぼ同じ（N = 10⁶ で差は 0.01% 以下）", close(lnC(Nn, Nn // 10), Nn * s(0.1), 1e-4))
check("標準1(2) 下限 0.325/0.693 = 0.469 倍（丸める前でも同じ）", shown(0.325 / 0.693, "0.469") and shown(s(0.1) / ln(2), "0.469"))
check("標準1(2) 0.46N けたなら 2^(−0.009N) 倍、N = 10⁶ で 2^(−9000)", shown(0.469 - 0.46, "0.009") and shown(s(0.1) / ln(2) - 0.46, "0.009") and close(0.009 * 1e6, 9000))
code = {"000": "0", "001": "100", "010": "101", "100": "110", "011": "11100", "101": "11101", "110": "11110", "111": "11111"}


def decode(t):
    out, i, inv = "", 0, {v: k for k, v in code.items()}
    while i < len(t):
        n = 1 if t[i] == "0" else (3 if t[i:i + 3] != "111" else 5)
        out += inv[t[i:i + n]]
        i += n
    return out


check("標準1(3) 01010 は 0・101・0 と切れて 000 010 000 にもどる", decode("01010") == "000010000" and code["000"] + code["010"] + code["000"] == "01010")
rec = "".join("1" if random.random() < 0.1 else "0" for _ in range(300000))
enc = "".join(code[rec[i:i + 3]] for i in range(0, len(rec), 3))
check("標準1(3) 30万けたの記録を書きかえて、もとにもどせる", decode(enc) == rec)
p3 = {w: 0.9 ** w.count("0") * 0.1 ** w.count("1") for w in code}
avg = sum(p3[w] * len(code[w]) for w in code)
check("標準1(3) 確率 0.729・0.081・0.009・0.001、平均 1.598 けた、0.533 倍", close(p3["000"], 0.729) and close(p3["001"], 0.081) and close(p3["011"], 0.009) and close(p3["111"], 0.001) and close(avg, 1.598) and shown(avg / 3, "0.533"))
check("標準1(3) 0.729 + 0.729 + 0.140", close(3 * 3 * 0.081, 0.729) and close(5 * (3 * 0.009 + 0.001), 0.140))
check("標準1(3) 実際に縮めた割合も 0.533 倍に近く、下限より大きい", close(len(enc) / len(rec), 0.533, 0.01) and avg / 3 > s(0.1) / ln(2))
check("標準1(4) けた数 R/k = 6.0×10²³、7.5×10¹⁰ 台、R ln2 = 5.76 J/K", shown(R / kB, "6.0e23") and shown(6.022e23 / 8.0e12, "7.5e10") and shown(R * ln(2), "5.76"))
check("標準1(4) s(1/2)/ln2 = 1", close(s(0.5) / ln(2), 1))
c2 = {"00": "0", "01": "10", "10": "110", "11": "111"}
a2 = sum(0.9 ** w.count("0") * 0.1 ** w.count("1") * len(c2[w]) for w in c2)
check("標準1 確かめ：2けたずつなら 1.29 けた、0.645 倍", close(a2, 1.29) and close(a2 / 2, 0.645) and avg / 3 < a2 / 2)
check("標準1 誤り：1の場所を書く。1000 ≤ 2¹⁰ = 1024、100×10 = 1000 けた", 2**9 < 1000 <= 2**10 == 1024 and 100 * 10 == 1000)
check("標準1 誤り：そのまま平均 30/8 = 3.75 けた、1.25 倍", sum(len(v) for v in code.values()) == 30 and close(30 / 8, 3.75) and close(3.75 / 3, 1.25))


# ── 標準2　段差のある箱 ─────────────────
U0, E = 3.0, 4.0
vr = sqrt((E - U0) / E)
check("標準2(1) 速さは 1/2 倍、1次元で右の時間は2倍", close(vr, 0.5) and close(1 / vr, 2))
check("標準2(2) (1/4)^(d/2−1) = (1/2)^(d−2)：2、1、1/2", [round((1 / 4) ** (d / 2 - 1), 12) for d in (1, 2, 3)] == [2.0, 1.0, 0.5] == [round(0.5 ** (d - 2), 12) for d in (1, 2, 3)])
for d in (1, 2, 3):
    pts = rng.uniform(-1, 1, (4_000_000, d))
    r2 = (pts**2).sum(1)
    eps = 0.02
    left = np.mean((r2 > 1 - eps) & (r2 <= 1))
    right = np.mean((r2 > 0.25 - eps / 2) & (r2 <= 0.25 + eps / 2))
    check(f"標準2(2) 運動量をでたらめに選んで殻に入る割合をくらべる（d = {d}）", close(right / left, 0.5 ** (d - 2), 0.03))
th = math.acos(sqrt(U0 / E))
check("標準2(3) 越えられるのは 30° 以内", close(math.degrees(th), 30))
f2 = simpson(math.cos, 0, th) / simpson(math.cos, 0, pi / 2)
f3 = simpson(lambda t: math.cos(t) * math.sin(t), 0, th) / simpson(lambda t: math.cos(t) * math.sin(t), 0, pi / 2)
check("標準2(3) 入れる割合 1/2（2次元）、1/4（3次元）、2f = 2, 1, 1/2", close(f2, 0.5) and close(f3, 0.25) and close(2 * f2, 1) and close(2 * f3, 0.5))


def billiard(dim, steps=300000):
    """1辺1の部屋2つ（x = 0〜1 が左、1〜2 が右）。壁では、殻の一様さを保つ余弦の重みで向きを引き直す。いる時間を数える。"""
    x = np.full(dim, 0.4)
    side = 0
    v = np.zeros(dim)
    v[0] = sqrt(2 * E) if dim == 1 else sqrt(2 * E) * 0.6
    if dim > 1:
        v[1] = sqrt(2 * E) * 0.8
    tm = [0.0, 0.0]
    for _ in range(steps):
        lo = [side] + [0] * (dim - 1)
        hi = [side + 1] + [1] * (dim - 1)
        best, ax = 1e18, 0
        for a in range(dim):
            if v[a] > 0:
                t = (hi[a] - x[a]) / v[a]
            elif v[a] < 0:
                t = (lo[a] - x[a]) / v[a]
            else:
                continue
            if t < best:
                best, ax = t, a
        tm[side] += best
        x = x + v * best
        up = v[ax] > 0
        if ax == 0 and side == 0 and up:
            if v[0] ** 2 / 2 > U0:
                v[0] = sqrt(v[0] ** 2 - 2 * U0)
                side = 1
            else:
                v[0] = -v[0]
            x[0] = 1.0
            continue
        if ax == 0 and side == 1 and not up:
            v[0] = -sqrt(v[0] ** 2 + 2 * U0)
            side = 0
            x[0] = 1.0
            continue
        sp_ = sqrt(2 * E) if side == 0 else sqrt(2 * (E - U0))
        if dim == 1:
            v[0] = -v[0]
        else:
            if dim == 2:
                sn = 2 * random.random() - 1
                tang = [sn]
            else:
                sn, ph = sqrt(random.random()), 2 * pi * random.random()
                tang = [sn * math.cos(ph), sn * math.sin(ph)]
            cs = sqrt(max(0.0, 1 - sum(q * q for q in tang)))
            w = [0.0] * dim
            w[ax] = -cs if up else cs
            for q, a in zip(tang, [a for a in range(dim) if a != ax]):
                w[a] = q
            v = np.array(w) * sp_
        x[ax] = hi[ax] if up else lo[ax]
    return tm[1] / tm[0]


# 抜き取りのばらつきは、2次元・3次元とも2%くらい（種を変えて30回で確かめた）。許す幅は、その3倍の6%にする
for dim, want in ((1, 2.0), (2, 1.0), (3, 0.5)):
    check(f"標準2(3) 粒子の動きを追って、右と左の時間の比が {want}（{dim}次元。ばらつきの範囲で）", close(billiard(dim, 1000 if dim == 1 else 200000), want, 0.06))
check("標準2(4) (1/4)^10 = 1/1048576 ≈ 1×10⁻⁶、成分は22個", 4**10 == 1048576 and shown(0.25**10, "1e-6") and 2 * 11 == 22 and 22 // 2 - 1 == 10)
check("標準2 確かめ：(sin30°)^(d−1)·2 = (1/2)^(d−2)", all(close(2 * math.sin(pi / 6) ** (d - 1), 0.5 ** (d - 2)) for d in range(1, 8)))
check("標準2 誤り：cosθ を忘れる → 1/3・2/3 倍、0.13・0.27 倍", close(30 / 90 * 2, 2 / 3) and shown(1 - math.cos(pi / 6), "0.13") and shown(2 * (1 - math.cos(pi / 6)), "0.27"))
check("標準2 誤り：球の内側全体 → 1/2、1/4、1/8", [0.25 ** (d / 2) for d in (1, 2, 3)] == [0.5, 0.25, 0.125])
check("標準2 図2：20° で当たると右では約43°、50° は30° より外", shown(math.degrees(math.asin(2 * math.sin(math.radians(20)))), "43"))
check("標準2 もう一歩：1個あたりのエネルギーを決めて粒子を増やすと e の指数へ", close((1 - 1 / (1.5 * 1e6)) ** (1.5 * 1e6 - 1), exp(-1), 1e-4))


# ── 標準3　体積は変わらないのに、なぜ広がるのか ─────────────────
def left_direct(z, n=400000):
    """箱の中の動きを、壁で折り返しながら直接追う（輪に開かない）。L = m = 1、p_m = 1、t = z。"""
    q0 = rng.uniform(0, 0.5, n)
    p = rng.uniform(-1, 1, n)
    y = np.abs(q0 + p * z)
    y = np.mod(y, 2.0)
    q = np.where(y <= 1, y, 2 - y)
    return np.mean(q <= 0.5)


def f_z(z, n=20000):
    w = (np.arange(n) + 0.5) / n * z
    m = np.mod(w, 2.0)
    return np.mean(np.abs(1 - m))


check("標準3(2) f(z) = 1 − z/2（z = 0.3, 0.8, 1）を、動きを直接追って確かめる", all(close(left_direct(z), 1 - z / 2, 0.01) for z in (0.3, 0.8, 1.0)))
check("標準3(2) z = 1, 2, 3, 7 でちょうど 1/2", all(close(f_z(z), 0.5, 1e-6) for z in (1, 2, 3, 7)))
check("標準3(2) 折り返して追った割合と、弧の重なりの平均が一致（z = 1.5, 2.7, 6.4）", all(close(left_direct(z), f_z(z), 0.01) for z in (1.5, 2.7, 6.4)))
check("標準3(2) ずれはいつも 1/(8z) 以下", all(abs(f_z(z) - 0.5) <= 1 / (8 * z) + 1e-6 for z in np.linspace(0.05, 40, 1500)))
y = sp.symbols("y", positive=True)
w = sp.symbols("w")
check("標準3(2) ∫₀^y(1/2−w)dw = y(1−y)/2、最大 1/8", zero(sp.integrate(sp.Rational(1, 2) - w, (w, 0, y)) - y * (1 - y) / 2) and sp.Rational(1, 2) * sp.Rational(1, 2) / 2 == sp.Rational(1, 8))
# しま：1つの位置 q で、運動量の軸のうち埋まっている割合と間隔（z = 200）
z = 200
pp = (np.arange(400000) + 0.5) / 400000


def filled(q, p, z):
    """位置 q・運動量 p の点が、時刻0に左半分にいたか（時間をさかのぼって折り返す）"""
    back = np.mod(np.abs(q - p * z), 2.0)
    q0 = np.where(back <= 1, back, 2 - back)
    return q0 <= 0.5


occ = [np.mean(filled(q, pp, z)) for q in (0.05, 0.3, 0.5, 0.77, 0.95)]
check("標準3(3) どの位置でも、しまは半分だけ埋まる", all(close(o, 0.5, 0.005) for o in occ))
edges = np.flatnonzero(np.diff(filled(0.3, pp, z).astype(int)) == 1)
check("標準3(3) しまの間隔は 2mL/t = (2/z)p_m（z = 200 で p_m の1%）", close(np.mean(np.diff(pp[edges])), 2 / z, 1e-3) and close(2 / z, 0.01))
check("標準3(3) t = 200·0.10/400 = 0.050 s、z = 400·0.050/0.10 = 200、ずれは 1/1600 以下", close(200 * 0.10 / 400, 0.050) and close(400 * 0.050 / 0.10, 200) and close(1 / (8 * 200), 1 / 1600))
check("標準3(1) 面積：(L/2)·2p_m = L·p_m、粗く数えると 2L·p_m で2倍", 0.5 * 2 == 1 and 1 * 2 == 2)
q0 = rng.uniform(0, 0.5, 1000)
p0 = rng.uniform(-1, 1, 1000)
yy = np.mod(q0 + p0 * 13.7, 2.0)
q1, p1 = np.where(yy <= 1, yy, 2 - yy), np.where(yy <= 1, p0, -p0)
yy = np.mod(q1 - p1 * 13.7, 2.0)
q2 = np.where(yy <= 1, yy, 2 - yy)
check("標準3(4) 運動量を逆にすると、同じ時間で全部が左半分にもどる", np.allclose(q2, q0, atol=1e-9))
check("標準3 確かめ：z = 1.5 で 0.625/1.5 = 0.42、ずれ 0.083 = 1/(8·1.5)", shown(0.625 / 1.5, "0.42") and close(f_z(1.5), 0.625 / 1.5, 1e-5) and shown(0.5 - 0.625 / 1.5, "0.083") and close(0.5 - 0.625 / 1.5, 1 / 12))
check("標準3 誤り：1 − z/2 を使い続けると z = 2 で 0、z = 3 で −1/2", 1 - 2 / 2 == 0 and 1 - 3 / 2 == -0.5)


# ── 標準4　氷の中の水素 ─────────────────
check("標準4 与える値 ln(3/2) = 0.405、ln2 = 0.693", shown(ln(1.5), "0.405") and shown(ln(2), "0.693"))
ok4 = [c for c in itertools.product((0, 1), repeat=4) if sum(c) == 2]
check("標準4(1) 16通りのうち6通り", len(ok4) == 6 and 2**4 == 16)
check("標準4(2) 4·6/16 = 3/2、6/4 = 3/2、S = 3.37 J/(mol·K)", Fr(4 * 6, 16) == Fr(3, 2) == Fr(6, 4) and shown(R * 0.405, "3.37") and shown(R * ln(1.5), "3.37"))
own = [(a, b) for a in (0, 1) for b in (0, 1)]
check("標準4(2) 両端のうち片方だけが水素を持つのは4通り中2通り。1本に注目すると半分の割合", sum(1 for a, b in own if a + b == 1) == 2 and sum(c[0] for c in ok4) == 3)
check("標準4(3) 決まりがないと R ln4 = 11.5 J/(mol·K)", shown(R * ln(4), "11.5") and shown(R * 2 * 0.693, "11.5"))
two = sum(1 for c in itertools.product((0, 1), repeat=4) if sum(c) == 2 and 4 - sum(c) == 2)
check("標準4(4) 2つの酸素を4本で結ぶと正しくは6通り、見積もりは 16·(6/16)² = 2.25", two == 6 and close(16 * (6 / 16) ** 2, 2.25))
check("標準4(4) 1本だけでつながる酸素：どちらの場合も 3/8 = 6/16", all(sum(1 for c in itertools.product((0, 1), repeat=3) if sum(c) + first == 2) == 3 for first in (0, 1)) and Fr(3, 8) == Fr(6, 16))
# 輪のない枝分かれ（中心の酸素と、そこにつながる4つの酸素。端の結びつきは自由）を全部数える：16 本 → 5個
cnt5 = 0
for c in itertools.product((0, 1), repeat=4):  # 1 = 中心に近い
    if sum(c) == 2:
        m = 1
        for x in c:
            m *= sum(1 for d in itertools.product((0, 1), repeat=3) if sum(d) + (1 - x) == 2)
        cnt5 += m
check("標準4(4) 輪のないつながり（酸素5つ・結びつき16本）では、見積もり 2¹⁶(6/16)⁵ と正しい数が一致", cnt5 == Fr(2**16) * Fr(6, 16) ** 5)
near1, near0 = ([c[1] for c in ok4 if c[0] == a] for a in (1, 0))
check("標準4(4) 1つが近い側なら別の1つは 1/3、遠い側なら 2/3。1/2 からのずれは 1/2 → 1/6 で 1/3 倍、6つで 1/729", Fr(sum(near1), len(near1)) == Fr(1, 3) and Fr(sum(near0), len(near0)) == Fr(2, 3) and Fr(1, 6) / Fr(1, 2) == Fr(1, 3) and Fr(1, 3) ** 6 == Fr(1, 729))


def ring_ice(n):
    '''酸素 n 個の輪（1つにつき外へ2本）で、決まりに合う置き方を全部数える（3n 本の結びつき）'''
    return sum(1 for r in itertools.product((0, 1), repeat=n) for o in itertools.product((0, 1, 1, 2), repeat=n) if all(r[i - 1] + (1 - r[i]) + o[i] == 2 for i in range(n)))


check("標準4 確かめ：酸素2つの輪は 9 と 10（約1割）、6つの輪は 729 と 730（0.14%）", 2**6 * (6 / 16) ** 2 == 9 and ring_ice(2) == 10 == 1 + 8 + 1 and 2**18 * (6 / 16) ** 6 == 729 and ring_ice(6) == 730 and shown(100 / 9, "11") and shown(100 / 729, "0.14"))
check("標準4 誤り：4N 本と数えると 6^N、R ln6 = 14.9 > 11.5", Fr(2**4 * 6, 16) == 6 and shown(R * ln(6), "14.9"))


def square_ice(Lx):
    """幅 Lx の輪になった正方形の格子で、1段あたりの数え上げの行列のいちばん大きい固有値（たての結びつきの向きが状態）"""
    st = list(itertools.product((0, 1), repeat=Lx))
    M = np.zeros((2**Lx, 2**Lx))
    for i, a in enumerate(st):
        for j, b in enumerate(st):
            if sum(a) != sum(b):
                continue
            # 横の結びつき h_k ∈{0,1}：酸素 k の近い側の数 = a_k + (1 − b_k) + h_k + (1 − h_{k−1}) = 2
            n = 0
            for h0 in (0, 1):
                h, good = h0, True
                for k in range(Lx):
                    nh = 2 - a[k] - (1 - b[k]) - (1 - h)
                    if nh not in (0, 1):
                        good = False
                        break
                    h = nh
                n += good and h == h0
            M[i, j] = n
    return max(abs(np.linalg.eigvals(M)))


la, lb = (ln(square_ice(n)) / n for n in (6, 8))
wsq = exp((lb * 64 - la * 36) / (64 - 36))
check("標準4 もう一歩：正方形の格子を行列で数えると (4/3)^(3/2) = 1.54 に近づく（1.5 より大きい）", close(wsq, (4 / 3) ** 1.5, 0.003) and shown((4 / 3) ** 1.5, "1.54"))
# 図1：4×3 の酸素のどれも、近い側の水素が2つ（原稿の rowdir・coldir と、左下の四角の逆転）
rowdir, coldir = (1, -1, 1), (-1, 1, 1, -1)
deg = {(i, j): 0 for i in range(4) for j in range(3)}
for j in range(3):
    for i in range(3):
        o = (rowdir[j] == 1) != (i == 0 and j <= 1)
        deg[(i, j) if o else (i + 1, j)] += 1
    deg[(0, j)] += rowdir[j] == -1
    deg[(3, j)] += rowdir[j] == 1
for i in range(4):
    for j in range(2):
        o = (coldir[i] == 1) != (j == 0 and i <= 1)
        deg[(i, j) if o else (i, j + 1)] += 1
    deg[(i, 0)] += coldir[i] == -1
    deg[(i, 2)] += coldir[i] == 1
check("標準4 図1：どの酸素も、近い側の水素がちょうど2つ", all(v == 2 for v in deg.values()))


# ── 標準5　エネルギーの粒と、相空間の区画 ─────────────────
check("標準5 与える値 e = 2.72、e⁵ = 148", shown(math.e, "2.72") and shown(exp(5), "148"))
N5, q5 = 400000, 700000
S_ex = lnC(q5 + N5 - 1, N5 - 1)
check("標準5(1) S/k = (N+q)ln(N+q) − N ln N − q ln q（N = 4×10⁵ の正確な値と 0.01% 以内）", close(S_ex, (N5 + q5) * ln(N5 + q5) - N5 * ln(N5) - q5 * ln(q5), 1e-4))
check("標準5(1) 1粒加えたときの増え方 = ln(1 + N/q)", close(lnC(q5 + N5, N5 - 1) - S_ex, ln(1 + N5 / q5), 1e-4))
yy_ = sp.symbols("yy", positive=True)
check("標準5(2) ε/(e^y − 1) = ε(1/y − 1/2 + …)", sp.series(1 / (sp.exp(yy_) - 1), yy_, 0, 1).removeO() == 1 / yy_ - sp.Rational(1, 2))
check("標準5(3) kT = ε で 0.58ε、0.2ε で 0.0068ε（与えた値でも、丸める前でも）", shown(1 / 1.72, "0.58") and shown(1 / (math.e - 1), "0.58") and shown(1 / 147, "0.0068") and shown(1 / (exp(5) - 1), "0.0068"))
check("標準5(3) 0.2ε の約 1/29、147個に1粒", shown(0.2 * 147, "29") and shown(0.2 * (exp(5) - 1), "29") and shown(exp(5) - 1, "147"))
check("標準5(3) q/N = 0.2 なら ln6 = 1.8、kT = 0.56ε", shown(ln(6), "1.8") and shown(1 / ln(6), "0.56"))


def dist(n, q):
    return sum(1 for c in itertools.product(range(q + 1), repeat=n) if sum(c) <= q)


check("標準5(4) 粒の合計が q 以下は C(q+N, N)：(N,q) = (3,2) で 10、(4,5) で 126", dist(3, 2) == 10 == comb(5, 3) and dist(4, 5) == comb(9, 4))
check("標準5(4) C(q+N, N) → q^N/N!（N = 4、q = 10⁶）", close(comb(10**6 + 4, 4), (10**6) ** 4 / 24, 1e-4))
# 相空間の体積：m = 2、ω = 3、E = 1.7 で、2個の振動子（4次元）をでたらめに選んで数える
m_, om_, E_ = 2.0, 3.0, 1.7
pm, xm = sqrt(2 * m_ * E_), sqrt(2 * E_ / (m_ * om_**2))
P_ = rng.uniform(-pm, pm, (3_000_000, 2))
X_ = rng.uniform(-xm, xm, (3_000_000, 2))
inside = ((P_**2).sum(1) / (2 * m_) + m_ * om_**2 * (X_**2).sum(1) / 2) <= E_
vol = inside.mean() * (2 * pm) ** 2 * (2 * xm) ** 2
check("標準5(4) 相空間の体積 (2πE/ω)²/2!（抜き取り、4次元）", close(vol, (2 * pi * E_ / om_) ** 2 / 2, 0.01))
check("標準5(4) 振動子1個の変数の置きかえは 2/ω 倍", close(sqrt(2 * m_) * sqrt(2 / m_) / om_, 2 / om_))
hh, omg, EE = sp.symbols("h omega E", positive=True)
check("標準5(4) ε = hω/2π で (E/ε)^N/N! = (2πE/hω)^N/N!、面積の増え方は h", zero(EE / (hh * omg / (2 * sp.pi)) - 2 * sp.pi * EE / (hh * omg)) and zero(2 * sp.pi * (hh * omg / (2 * sp.pi)) / omg - hh))
check("標準5 確かめ：1 + 3 + 6 = 10、C(102,2) = 5151、5000 との差は約3%", 1 + 3 + 6 == 10 and comb(102, 2) == 5151 and shown((5151 / 5000 - 1) * 100, "3"))
check("標準5 誤り：kT − ε/2 は kT = 0.2ε で −0.3ε、kT = ε で 0.5ε", close(0.2 - 0.5, -0.3) and close(1 - 0.5, 0.5))
check("標準5 もう一歩：hω/2π = hf", zero(hh * omg / (2 * sp.pi) - hh * (omg / (2 * sp.pi))))


# ── 標準6　ゆっくり押すと、状態数は変わらない ─────────────────
def push(u, v=1.0, L=1.0, Lend=0.5, gain=2.0):
    """右の壁に当たった直後から、1往復ずつ追う（近似なし）。gain·u だけ速くなる。"""
    while L > Lend:
        t = 2 * L / (v + u)
        L -= u * t
        v += gain * u
    return v, L


v_, L_ = push(1e-5)
check("標準6(1) 壁を速さ u でゆっくり押して長さを半分にすると、vL は変わらない（u/v = 10⁻⁵）", close(v_ * L_, 1, 1e-4) and close(v_, 2, 1e-3))
v2, L2 = push(1e-2)
check("標準6(1) ずれは u/v の程度（u/v = 0.01 で 1% ほど）", 1e-3 < abs(v2 * L2 - 1) < 2e-2)
u_s, v_s, L_s = sp.symbols("u v L", positive=True)
Ln = L_s - u_s * 2 * L_s / (v_s + u_s)
dv = sp.series((v_s + 2 * u_s) * Ln - v_s * L_s, u_s, 0, 3).removeO()
check("標準6(1) 1往復で Δ(vL) は u の1次で0、2次は −2(u/v)²·vL", zero(dv + 2 * u_s**2 / v_s**2 * v_s * L_s))
check("標準6(1) ΔL = −2Lu/v（1次）", zero(sp.series(Ln - L_s, u_s, 0, 2).removeO() + 2 * L_s * u_s / v_s))
V, En, N6, d6, s6, C6 = sp.symbols("V E N d s C", positive=True)
S6 = N6 * sp.log(V) + d6 * N6 / s6 * sp.log(En) + sp.log(C6)
Tk = 1 / sp.diff(S6, En)
check("標準6(2) E = (d/s)NkT、PV = NkT = (s/d)E", zero(En - d6 / s6 * N6 * Tk) and zero(sp.diff(S6, V) * Tk * V - N6 * Tk) and zero(N6 * Tk - s6 / d6 * En))
for d, ss in ((2, 1), (3, 1), (2, 2)):
    pts = rng.uniform(-1, 1, (3_000_000, 2 * d))  # 粒子2個
    e = sum(np.sqrt((pts[:, i * d:(i + 1) * d] ** 2).sum(1)) ** ss for i in range(2))
    r = np.mean(e <= 0.9) / np.mean(e <= 0.6)
    check(f"標準6(2) 運動量の体積は E^(dN/s) に比例（d = {d}、s = {ss}、N = 2、抜き取り）", close(r, 1.5 ** (d * 2 / ss), 0.04))
g6 = 1 + s6 / d6
Ead = C6 * V ** (-s6 / d6)
check("標準6(3) Ω 一定のとき PV^(1+s/d) 一定", zero(sp.diff(sp.log(s6 / d6 * Ead / V * V**g6), V)) and zero(sp.diff(S6.subs(En, Ead), V)))
check("標準6(3) γ = 5/3、4/3、3/2", [1 + Fr(ss, d) for d, ss in ((3, 2), (3, 1), (2, 1))] == [Fr(5, 3), Fr(4, 3), Fr(3, 2)])
check("標準6(4) 2^(2/3) = 1.59", shown(2 ** (2 / 3), "1.59"))
check("標準6(4) n 番目の状態のエネルギー（V^N E^(3N/2) = n）は、体積を半分にすると、どの n でも 1.59 倍", all(shown((n / 0.5**M) ** (2 / (3 * M)) / n ** (2 / (3 * M)), "1.59") for n in (2, 30, 1e5) for M in (1, 2, 9)))
check("標準6 確かめ：L = 99/101 = 0.980、102 m/s、積 99.98、ずれ 0.02%", shown(99 / 101, "0.980") and shown(99 / 101, "0.9802") and shown(0.9802 * 102, "99.98") and shown(102 * 99 / 101, "99.98") and shown((100 - 102 * 99 / 101), "0.02"))
check("標準6 確かめ：d = 1、s = 2 で EV² 一定", 2 / 1 == 2)
v3, L3 = push(1e-5, gain=1.0)
check("標準6 誤り：速さが u だけ増えるとすると、EL が一定になる", close(v3**2 * L3, 1, 1e-3) and not close(v3 * L3, 1, 0.1))
check("標準6 もう一歩：(3,1) では TV^(1/3) 一定、1辺2倍（体積8倍）で温度は半分", close(8 ** (-1 / 3), 0.5))


# ── 標準7　番号をつけたまま、まじめに数える ─────────────────
check("標準7 与える値 ln(9.4×10²³) = 55.2、πN/2 = 9.4×10²³", shown(ln(9.4e23), "55.2") and shown(pi * 6.0e23 / 2, "9.4e23") and shown(ln(pi * 6.0e23 / 2), "55.2"))
check("標準7(1) 2^N/C(N,N/2) ≈ √(πN/2)（N = 10⁴ で 0.01% 以内）", close(10**4 * ln(2) - lnC(10**4, 5000), 0.5 * ln(pi * 1e4 / 2), 1e-4, 1e-4))
check("標準7(1) ΔS = 27.6 k = 3.8×10⁻²² J/K、Nk ln2 = 5.7 J/K、10²² 分の1ほど", shown(55.2 / 2, "27.6") and shown(27.6 * kB, "3.8e-22") and shown(6.0e23 * kB * 0.693, "5.7") and 1e21 < 5.7 / 3.8e-22 < 1e23)
# 番号つきの微視状態を、区画に分けて全部数える（N = 4、左右に区画2つずつ）
cells = range(4)
allst = list(itertools.product(cells, repeat=4))
half = [c for c in allst if sum(1 for x in c if x < 2) == 2]
check("標準7(1) N = 4、区画4つで全部数える：左右2個ずつは C(4,2)·2⁴ = 96、全部で 4⁴ = 256", len(half) == comb(4, 2) * 2**4 == 96 and len(allst) == 256)
check("標準7(2) C(N,N/2)W半² = N![W半/(N/2)!]²", all(comb(2 * n, n) * 7**2 == math.factorial(2 * n) * Fr(7, math.factorial(n)) ** 2 for n in range(1, 8)))
fixed = [c for c in allst if c[0] < 2 and c[1] < 2 and c[2] >= 2 and c[3] >= 2]
check("標準7(3) 番号の分け方が1通りなら (V/2)^N：N = 4 で 16、比は 2^N", len(fixed) == 2**4 and len(allst) // len(fixed) == 2**4)
Nt, V1, V2 = 6000, 2.0, 1.0
good = [lnC(Nt, n) + n * ln(V1) + (Nt - n) * ln(V2) for n in range(Nt + 1)]
bad = [n * ln(V1) + (Nt - n) * ln(V2) for n in range(Nt + 1)]
n_best = max(range(Nt + 1), key=lambda n: good[n])
check("標準7(4) 正しく数えると n₁/n₂ = V₁/V₂ = 2、数え落とすと n₁ = N", close(n_best / (Nt - n_best), 2, 2e-3) and max(range(Nt + 1), key=lambda n: bad[n]) == Nt)
check("標準7 確かめ：1024/252 = 4.06、√(10π/2) = 3.96、約2.5%の違い", shown(1024 / comb(10, 5), "4.06") and shown(sqrt(10 * pi / 2), "3.96") and shown((1 - sqrt(5 * pi) / (1024 / 252)) * 100, "2.5"))
check("標準7 誤り：√(πN/2) ≈ 10¹²、N ln2 ≈ 4×10²³", shown(sqrt(pi * 6.0e23 / 2), "1e12") and shown(6.0e23 * ln(2), "4e23"))


# ── 標準8　空気から二酸化炭素を取り出す ─────────────────
RT = R * 298 / 1000
xa, xg = 4.2e-4, 0.12
wm = lambda x: RT * (ln(1 / x) + (1 - x) / x * ln(1 / (1 - x)))  # noqa: E731
check("標準8 与える値 RT = 2.478 kJ/mol、対数 7.775・2.120・0.1278", shown(RT, "2.478") and shown(ln(1 / xa), "7.775") and shown(ln(1 / xg), "2.120") and shown(ln(1 / 0.88), "0.1278"))
# 別の道：少しずつ取り出す仕事 RT ln(1/x) を、残りの割合を変えながら足す
nc, no = xg, 1 - xg
tot = simpson(lambda c: RT * ln((c + no) / c), 1e-9, nc, 200000) / nc
check("標準8(2) 少しずつ取り出す仕事 RT ln(1/割合) を足しても、同じ下限になる（x = 0.12）", close(tot, wm(xg), 1e-3))
xs = sp.symbols("x", positive=True)
check("標準8(2) x → 0 で ((1−x)/x)ln(1/(1−x)) → 1", sp.limit((1 - xs) / xs * sp.log(1 / (1 - xs)), xs, 0) == 1)
check("標準8(3) 空気 21.7、排ガス 7.6 kJ/mol（与えた値でも、丸める前でも）", shown(2.478 * 8.775, "21.7") and shown(wm(xa), "21.7") and shown(0.88 / 0.12, "7.333") and shown(2.478 * (2.120 + 7.333 * 0.1278), "7.6") and shown(wm(xg), "7.6"))
check("標準8(3) x の比は約290倍、仕事の比は約2.9倍、RT ln10 = 5.7", shown(xg / xa / 10, "29") and shown(wm(xa) / wm(xg), "2.9") and shown(RT * ln(10), "5.7"))
mol = 1000 / 0.044
check("標準8(3) 1 t = 2.27×10⁴ mol、4.9×10⁸ J、1.7×10⁸ J", shown(mol, "2.27e4") and shown(mol * wm(xa) * 1000, "4.9e8") and shown(mol * wm(xg) * 1000, "1.7e8"))
check("標準8(3) 394 kJ の 5.5%、1.9%", shown(wm(xa) / 394 * 100, "5.5") and shown(wm(xg) / 394 * 100, "1.9"))
check("標準8(4) 1%足りないと 0.73 J/K 減り、状態数は e^(−5.3×10²²) 倍", shown(217 / 298, "0.73") and shown(wm(xa) * 10 / 298, "0.73") and shown(217 / 298 / kB, "5.3e22"))
check("標準8 確かめ：x = 1/2 で 2 ln2、x → 1 で0", close(wm(0.5) / RT, 2 * ln(2)) and wm(1 - 1e-9) < 1e-6)
check("標準8 誤り：RT ln(1/x) だけだと 19.3（約1割小さい）、5.3（約3割小さい）", shown(RT * ln(1 / xa), "19.3") and shown(RT * ln(1 / xg), "5.3") and shown(1 - RT * ln(1 / xa) / wm(xa), "0.1") and shown(1 - RT * ln(1 / xg) / wm(xg), "0.3"))
check("標準8 誤り：空気 1 mol あたり 9.1 J", shown(21.7 * xa * 1000, "9.1") and shown(wm(xa) * xa * 1000, "9.1"))
check("標準8 もう一歩：全部だと平均で RT だけ余分", close(wm(xa) - RT * ln(1 / xa), RT, 1e-3))


# ── 標準9　すき間へ逃げた原子 ─────────────────
check("標準9 与える値 e⁻⁵、e⁻¹⁰、ln(3.0×10³) = 8.0", shown(exp(-5), "6.74e-3") and shown(exp(-10), "4.54e-5") and shown(ln(3.0e3), "8.0"))
N9, M9 = 10**8, 4 * 10**8


def n_best9(T, eps=1.2e4):
    """S/k − nε/(kT) が最大になる n を、二項係数の対数から直接探す（微分の式は使わない）"""
    f = lambda n: lnC(N9, n) + lnC(M9, n) - n * eps / T  # noqa: E731
    lo, hi = 0, N9 // 2
    while hi - lo > 2:
        a, b = lo + (hi - lo) // 3, hi - (hi - lo) // 3
        if f(a) < f(b):
            lo = a
        else:
            hi = b
    return (lo + hi) // 2


check("標準9(3) 状態数の最大から直接探した n/N：600 K で 9.1×10⁻⁵、1200 K で 1.3×10⁻²", shown(n_best9(600) / N9, "9.1e-5") and shown(n_best9(1200) / N9, "1.3e-2"))
check("標準9(3) 近似の式：2e⁻¹⁰ = 9.1×10⁻⁵、2e⁻⁵ = 1.3×10⁻²（与えた値でも）", shown(2 * 4.54e-5, "9.1e-5") and shown(2 * exp(-10), "9.1e-5") and shown(2 * 6.74e-3, "1.3e-2") and shown(2 * exp(-5), "1.3e-2"))
check("標準9(3) 別の結晶：ε/2k = 8.0/(1/500−1/1000) = 8.0×10³ K、ε/k = 1.6×10⁴ K", close(8.0 / (1 / 500 - 1 / 1000), 8.0e3) and shown(2 * ln(3.0e3) * 1000, "1.6e4"))
check("標準9 手順：1つ増やすと C(N,n) は (N−n)/(n+1) 倍", all(Fr(comb(20, n + 1), comb(20, n)) == Fr(20 - n, n + 1) for n in range(20)))
small = {n: comb(4, n) * comb(6, n) for n in range(4)}
cntd = {}
for vac in itertools.chain.from_iterable(itertools.combinations(range(4), r) for r in range(4)):
    for it in itertools.combinations(range(6), len(vac)):
        cntd[len(vac)] = cntd.get(len(vac), 0) + 1
check("標準9(1) 小さな結晶（場所4・すき間6）で W = C(4,n)C(6,n) を数え上げ", cntd == small)
xe = bisect(lambda x: x * x - (1 - x) * (4 - x) * exp(-10), 1e-6, 0.5)
check("標準9 確かめ：近似しない式で 0.0134、近似は 0.0135、1%以内", shown(xe, "0.0134") and shown(2 * exp(-5), "0.0135") and abs(2 * exp(-5) / xe - 1) < 0.01)
check("標準9 確かめ：N' を4倍にすると n は2倍", close(sqrt(4), 2))
check("標準9 誤り：e⁻²⁰ = 2.1×10⁻⁹、4万分の1以下", shown(exp(-20), "2.1e-9") and 2 * exp(-10) / exp(-20) > 4e4)
check("標準9 誤り：ε/k = 8.0×10³ K とすると比は e⁴ = 55 倍", close(8.0e3 / 2 * (1 / 500 - 1 / 1000), 4) and shown(exp(4), "55"))
check("標準9 もう一歩：ln(NN') = 103、12000/103 = 117 K", shown(ln(1.0e22) + ln(4.0e22), "103") and shown(12000 / 103, "117") and shown(12000 / (ln(1.0e22) + ln(4.0e22)), "117"))


# ── 標準10　準位の差がちがう2つの組 ─────────────────
check("標準10 与える値 s(1/3)、s(1/5)、s(11/15)、ln2、ln(11/4)", shown(s(1 / 3), "0.637") and shown(s(0.2), "0.500") and shown(s(11 / 15), "0.580") and shown(ln(11 / 4), "1.01"))
Wn = [comb(15, 11 - 2 * k) * comb(15, k) for k in range(6)]
check("標準10 確かめ：N = 15 の状態数 1365、75075、675675、1366365、621075、45045。最大は n₂ = 3、n₁ = 5", Wn == [1365, 75075, 675675, 1366365, 621075, 45045] and Wn.index(max(Wn)) == 3)
Nz = 30000
b2 = max(range(11 * Nz // 30 + 1), key=lambda k: lnC(Nz, 11 * Nz // 15 - 2 * k) + lnC(Nz, k))
check("標準10(2) N = 3×10⁴ の数え上げでも、最大は n₁ = N/3、n₂ = N/5", close((11 * Nz // 15 - 2 * b2) / Nz, 1 / 3, 1e-3) and close(b2 / Nz, 0.2, 1e-3))
check("標準10(1)(2) (1/2)² = 1/4、1/3 + 2/5 = 11/15", (Fr(1, 3) / Fr(2, 3)) ** 2 == Fr(1, 5) / Fr(4, 5) == Fr(1, 4) and Fr(1, 3) + Fr(2, 5) == Fr(11, 15))
T_of = lambda x, e=1.0: e / ln((1 - x) / x)  # noqa: E731
check("標準10(2) はじめ −0.99、つり合い 1.44（組2からも同じ）", shown(T_of(11 / 15), "-0.99") and shown(-1 / 1.01, "-0.99") and shown(T_of(1 / 3), "1.44") and close(T_of(0.2, 2.0), T_of(1 / 3)) and shown(1 / 0.693, "1.44"))
check("標準10(2) ΔS = 0.557 Nk", close(0.637 + 0.500 - 0.580, 0.557) and shown(s(1 / 3) + s(0.2) - s(11 / 15), "0.557"))
eu = lambda u: u / (1 + u) + 2 * u * u / (1 + u * u)  # noqa: E731
us = np.linspace(0, 5, 2001)
check("標準10(3) 全体のエネルギーは u とともに増え、u = 1 で 1.5Nε", all(np.diff([eu(u) for u in us]) > 0) and close(eu(1), 1.5) and close(eu(0.5), 11 / 15))
check("標準10(3) 組1を全部上げても（Nε）、つり合いは u < 1", bisect(lambda u: eu(u) - 1.0, 0, 5) < 1)
check("標準10(4) 0.33ε と 0.40ε、0.091ε と 0.020ε", shown(1 / 3, "0.33") and close(2 / 5, 0.40) and shown(0.1 / 1.1, "0.091") and shown(0.02 / 1.01, "0.020"))
check("標準10 誤り：n₁ = n₂ = 11N/30 ならエネルギー 1.1Nε（はじめは 0.73Nε）", close(3 * 11 / 30, 1.1) and shown(11 / 15, "0.73"))
check("標準10 誤り：1個あたり 11ε/30 ずつなら、温度は 1.83 と 1.34", shown(T_of(11 / 30), "1.83") and shown(T_of(11 / 60, 2.0), "1.34"))
uq = sqrt(2) - 1
check("標準10 もう一歩：u = √2 − 1 で1個あたりのエネルギーが等しく、kT = 1.13ε", close(uq / (1 + uq), 2 * uq**2 / (1 + uq**2)) and shown(-1 / ln(uq), "1.13"))
check("標準10 もう一歩：0 < u < 1 で等しくなるのは1つだけ", sum(1 for a, b in zip(us[1:400], us[2:401]) if (a / (1 + a) - 2 * a * a / (1 + a * a)) * (b / (1 + b) - 2 * b * b / (1 + b * b)) < 0) == 1)

sys.exit(0 if ok_all else 1)
