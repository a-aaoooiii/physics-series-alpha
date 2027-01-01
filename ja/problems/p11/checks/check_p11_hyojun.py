#!/usr/bin/env python3
"""問題集 第11巻「粒子から場へ」標準1〜8 の検算（乙）。
問題文の答え・解説の要になる途中の結果・確かめとよくある誤りの数値・図の中の数値を、解説の式をなぞらずに確かめる。
式は SymPy で、値は数値（連立方程式を直接解く、数値積分、波を小さな刻みで追う計算、固有値の直接計算）で確かめる。
使い方: python3 -B ja/problems/p11/checks/check_p11_hyojun.py   （各行が OK なら合格）"""
import cmath
import math
import sys
from decimal import ROUND_HALF_UP, Decimal
from fractions import Fraction as Fr

import numpy as np
import sympy as sp

ok_all = True
pi = math.pi


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(a - b)) == 0


def near(a, b, rel=1e-9, abs_=1e-12):
    return abs(a - b) <= max(abs_, rel * abs(b))


def shown(val, txt):
    """原稿に書いた数 txt（文字列。1.8e10 の形も可）が、丸める前の値 val を、その桁で四捨五入したものになっているか。"""
    t = Decimal(txt)
    d = Decimal(repr(float(val)))
    q = Decimal((0, (1,), t.as_tuple().exponent))
    return (d / q).quantize(Decimal(1), rounding=ROUND_HALF_UP) * q == t


def bisect(f, lo, hi, n=200):
    flo = f(lo)
    for _ in range(n):
        mid = (lo + hi) / 2
        if (f(mid) > 0) == (flo > 0):
            lo = mid
        else:
            hi = mid
    return (lo + hi) / 2


x, y, t, s = sp.symbols("x y t s", real=True)
a, k, v, tau, L, S, Z, b, g, be = sp.symbols("a k v tau L S Z b g beta", positive=True)

# ── 標準1　ひし形の規則 ───────────────────────────────
f, gg = sp.Function("f"), sp.Function("g")
U = lambda X, T: f(X - v * T) + gg(X + v * T)  # noqa: E731
u0_, u1_, up, um, ul = sp.symbols("u0 u1 up um ul")
check("標準1(1) vτ=a のとき、差分の式を u(x,t+τ) について解くと u(x+a)+u(x−a)−u(x,t−τ)",
      eq(sp.solve(sp.Eq((u1_ - 2 * u0_ + um) / tau**2, (a / tau) ** 2 * (up - 2 * u0_ + ul) / a**2), u1_)[0], up + ul - um))
check("標準1(1) f(x−vt)+g(x+vt) は vτ=a の式をちょうど満たす",
      sp.simplify(sp.expand(U(x, t + a / v) + U(x, t - a / v) - U(x + a, t) - U(x - a, t))) == 0)
row0 = [0, 4, 8, 6, 4, 2, 0]


def step_table(first_from_zero=False):
    rows = [row0[:]]
    fac = 1 if first_from_zero else Fr(1, 2)
    rows.append([0] + [fac * (row0[i - 1] + row0[i + 1]) for i in range(1, 6)] + [0])
    for _ in range(5):
        p, q = rows[-2], rows[-1]
        rows.append([0] + [q[i - 1] + q[i + 1] - p[i] for i in range(1, 6)] + [0])
    return rows


tab = step_table()
want = [(0, 4, 8, 6, 4, 2, 0), (0, 4, 5, 6, 4, 2, 0), (0, 1, 2, 3, 4, 2, 0), (0, -2, -1, 0, 1, 2, 0),
        (0, -2, -4, -3, -2, -1, 0), (0, -2, -4, -6, -5, -4, 0), (0, -2, -4, -6, -8, -4, 0)]
check("標準1(2) 6歩ぶんの表（解説の表・図2の値）", [tuple(int(q) for q in r) for r in tab] == want)


def dal(xx, tt):
    """ダランベールの解：はじめの形を奇関数・周期 12（=2L、a=1）にのばして、半分ずつ左右へ。"""
    def ext(z):
        z = z % 12
        return np.interp(z, range(7), row0) if z <= 6 else -np.interp(12 - z, range(7), row0)
    return 0.5 * (ext(xx - tt) + ext(xx + tt))


check("標準1(2) 表は、端で逆さにはね返るダランベールの解と、全部の点で一致", all(near(dal(i, j), want[j][i]) for i in range(7) for j in range(7)))
check("標準1(2) 点と点のあいだも、直線で結んだ値が本当の形（刻みの中点で確かめ）",
      all(near(dal(i + .5, j), (want[j][i] + want[j][i + 1]) / 2) for i in range(6) for j in range(7)))
check("標準1(2) 例：1歩目 x=2a は (4+6)/2=5、2歩目 x=2a は 4+6−8=2", (4 + 6) / 2 == 5 and 4 + 6 - 8 == 2 and want[1][2] == 5 and want[2][2] == 2)
check("標準1(3) u(L−x, L/v) = −u0(x)（上下と左右が逆）", all(want[6][6 - i] == -row0[i] for i in range(7)))
check("標準1(3) 道のり：右へ L−x 進んで残り x、左へ x 進んで残り L−x。どちらも場所 L−x に着く", all((6 - (6 - q)) == q and 6 - q == 0 + (6 - q) for q in range(7)))
# (4) 分散関係：正弦波を直接入れる
C, ep = sp.symbols("C epsilon", positive=True)
kx, wt = sp.symbols("kx wt", real=True)
lhs = sp.cos(kx - wt) + sp.cos(kx + wt) - 2 * sp.cos(kx)
check("標準1(4) cos(θ−β)+cos(θ+β)−2cosθ = −4 sin²(β/2) cosθ", eq(sp.expand_trig(lhs + 4 * sp.sin(wt / 2) ** 2 * sp.cos(kx)).rewrite(sp.exp), 0) or
      all(abs(complex((lhs + 4 * sp.sin(wt / 2) ** 2 * sp.cos(kx)).subs({kx: p, wt: q}))) < 1e-12 for p, q in ((.3, 1.1), (2.2, .7), (-1.4, 2.9))))
for C0, kd in ((.7, 1.1), (.5, 2.0), (1.0, 1.7)):
    w0 = 2 * math.asin(C0 * math.sin(kd / 2))
    r_ = [math.cos(p - w0) + math.cos(p + w0) - 2 * math.cos(p) - C0**2 * (math.cos(p + kd) + math.cos(p - kd) - 2 * math.cos(p)) for p in (.2, 1.3, 2.9)]
    check(f"標準1(4) sin(ωτ/2)=(vτ/a) sin(ka/2) の ω を差分の式に直接入れて残り0（vτ/a={C0}）", max(map(abs, r_)) < 1e-12)
ratio = 2 * sp.asin(C * sp.sin(ep / 2)) / (C * ep)
check("標準1(4) ω/(vk) ≈ 1−[1−(vτ/a)²]k²a²/24", eq(sp.series(ratio, ep, 0, 4).removeO(), 1 - (1 - C**2) * ep**2 / 24))
yy = C * ep / 2 * (1 - ep**2 / 24 + C**2 * ep**2 / 24)
check("標準1(4) 途中：y−y³/6 = C(ε/2−ε³/48) が ε³ まで成り立つ", eq(sp.series(yy - yy**3 / 6 - C * (ep / 2 - ep**3 / 48), ep, 0, 5).removeO(), 0))
check("標準1(4) vτ=a なら ω=vk がちょうど（ka=0.3〜3）", all(near(2 * math.asin(math.sin(q / 2)), q) for q in (.3, 1.1, 2.0, 3.0)))
check("標準1(4) vτ>a（1.01a、2a）、ka=π では sin(ωτ/2)>1", all(q * math.sin(pi / 2) > 1 for q in (1.01, 2)))
check("標準1 確かめ vτ→0 で 1−k²a²/24 ＝ sin(ka/2)/(ka/2) の2次まで", eq(sp.series(sp.sin(ep / 2) / (ep / 2), ep, 0, 4).removeO(), sp.limit(1 - (1 - C**2) * ep**2 / 24, C, 0)))
check("標準1 確かめ x=3a、t=3τ は (0+0)/2=0", (row0[0] + row0[6]) / 2 == 0 == want[3][3])
bad = [int(q) for q in step_table(True)[1][1:6]]
check("標準1 誤り1 u(x,−τ)=0 とすると1歩目は 8,10,12,8,4（正しい値の2倍）で、角の点が 8→10 mm", bad == [8, 10, 12, 8, 4] and bad == [2 * q for q in want[1][1:6]])
r05 = 2 * math.asin(.5 * math.sin(pi / 6)) / (.5 * pi / 3)
check("標準1 誤り2 波長 6a（ka=π/3）、vτ=a/2 で ω/(vk)≈0.97、約3%おそい", near(2 * pi / 6, pi / 3) and shown(r05, "0.97") and shown(100 * (1 - r05), "3"))
p2 = [1.0, 2 - 4 * 4.0 / 2]  # q(t+τ) = (2−4C²)q(t) − q(t−τ)、C=2
qs = [1.0, -7.0]
for _ in range(20):
    qs.append((2 - 4 * 4) * qs[-1] - qs[-2])
check("標準1 もう一歩 vτ=2a のジグザグは1歩ごとに約14倍（差分の式を20歩進めて確かめ）", shown(abs(qs[-1] / qs[-2]), "14") and near(abs(qs[-1] / qs[-2]), 7 + math.sqrt(48), 1e-6))

# ── 標準2　山の形は、どこまで保たれるか ──────────────────
Om = sp.symbols("Omega", positive=True)
wl = 2 * Om * sp.sin(k * a / 2)
check("標準2(1) v_g = aΩ cos(ka/2) ≈ v(1−k²a²/8)", eq(sp.diff(wl, k), a * Om * sp.cos(k * a / 2)) and eq(sp.series(sp.diff(wl, k), k, 0, 4).removeO(), a * Om * (1 - k**2 * a**2 / 8)))
D = sp.symbols("D", positive=True)
lag = D - (v * (1 - a**2 / (8 * b**2))) * D / v
check("標準2(2) おくれ D a²/(8b²)、b に等しいのは D*=8b³/a²", eq(lag, D * a**2 / (8 * b**2)) and eq(sp.solve(sp.Eq(lag, b), D)[0], 8 * b**3 / a**2))
Ds = lambda b_, a_: 8 * b_**3 / a_**2  # noqa: E731
Di = Ds(1.0e-2, 3e-10)
check("標準2(3) ア 160 m、イ 8.9e13 ≈ 9e13 m", near(Ds(.20, .020), 160) and shown(Di, "8.9e13") and shown(Di, "9e13"))
check("標準2(3) 太陽と地球の距離の約600倍、1.8e10 s、約560年", shown(Di / 1.5e11, "6e2") and abs(Di / 1.5e11 - 600) < 10 and shown(Di / 5000, "1.8e10") and shown(Di / 5000 / 3.2e7, "5.6e2"))
check("標準2(3) 1年は約 3.2e7 s", shown(365.25 * 86400, "3.2e7"))
N = 2**16
bb = 10.0  # b = 10a の列で、分散関係を近似せずに山を進める（山といっしょに速さ v で動く目で見る）
X = np.arange(N) - N / 2
uh = np.fft.fft(np.exp(-X**2 / (2 * bb**2)))
kv = 2 * pi * np.fft.fftfreq(N)


def shape_at(q):
    y_ = np.real(np.fft.ifft(uh * np.exp(-1j * (2 * np.sin(kv / 2) - kv) * q * 8 * bb**3)))
    return y_


def summary(q):
    y_ = shape_at(q)
    return y_.max(), y_.min(), X[y_.argmin()] - X[y_.argmax()]


s01, s1, s4 = summary(.1), summary(1), summary(4)
check("標準2(4) D* で高さ約9割、すぐ後ろに深さ約2割の谷", shown(s1[0], "0.9") and shown(-s1[1], "0.2") and s1[2] < 0)
check("標準2 確かめ D*/10 で高さ 99% より高く、谷は1%未満。4D* で高さ約7割", s01[0] > .99 and s01[1] > -.01 and shown(s4[0], "0.7"))
qg = np.linspace(-6, 6, 4001)


def univ(Xb, gam):  # 図1の式：exp(−q²/2) の成分に位相 γq³/3
    return np.sum(np.exp(-qg**2 / 2) * np.cos(qg * Xb + gam * qg**3 / 3)) * (qg[1] - qg[0]) / math.sqrt(2 * pi)


i_ = [int(N / 2 + bb * q) for q in (-5, -3, -1, 0, 2)]
check("標準2 図1の曲線の式が、列を直接進めた形と合う（差 0.01 以下）", all(abs(univ(q, gam) - shape_at(gam)[j]) < .01 for gam in (0, 1, 4) for q, j in zip((-5, -3, -1, 0, 2), i_)))
fig = lambda Xb, gam: (0.5 + sum(math.exp(-(i * .06) ** 2 / 2) * math.cos(i * .06 * Xb + gam * (i * .06) ** 3 / 3) for i in range(1, 80))) * .06 * math.sqrt(2 / pi)  # noqa: E731
check("標準2 図1の描き方（刻み 0.06 の和）の誤差は 0.001 以下", all(abs(fig(q, gam) - univ(q, gam)) < 1e-3 for gam in (0, 1, 4) for q in np.linspace(-9, 4.4, 30)))
check("標準2 図1 exp(−x²/2b²) の高さ 0.6 のところの幅は約 2b", shown(math.exp(-.5), "0.6"))
check("標準2 誤り1 位相速度 1−k²a²/24 なら 24b³/a²=480 m（3倍）", eq(sp.series(wl / k, k, 0, 4).removeO(), a * Om * (1 - k**2 * a**2 / 24)) and near(24 * .2**3 / .02**2, 480))
check("標準2 誤り2 k=2π/b なら約 4 m（約40分の1）、その成分は1億分の1より小さい", shown(160 / (2 * pi) ** 2, "4") and shown((2 * pi) ** 2, "39") and math.exp(-(2 * pi) ** 2 / 2) < 1e-8)
check("標準2 もう一歩 幅を半分にすると D* は 1/8", near(Ds(.1, .02) / Ds(.2, .02), 1 / 8))

# ── 標準3　ばねで留めた端 ─────────────────────────────
K, A, ph, w = sp.symbols("K A phi omega", positive=True)
u3 = A * sp.sin(k * x) * sp.cos(w * t - ph)
cond = (-S * sp.diff(u3, x) - K * u3).subs(x, L) / (A * sp.cos(w * t - ph))
check("標準3(2) 端の条件から −Sk cos kL = K sin kL", eq(cond, -S * k * sp.cos(k * L) - K * sp.sin(k * L)))
root = lambda beta, n: bisect(lambda q: math.sin(q) + beta * q * math.cos(q), (n - .5) * pi, n * pi)  # noqa: E731
r1 = [root(1, n) for n in (1, 2, 3)]
check("標準3(2) S/(KL)=1 の解 2.0288, 4.9132, 7.9787（図2の赤い点）、1つ目は約2.0", all(shown(p, q) for p, q in zip(r1, ("2.0288", "4.9132", "7.9787"))) and shown(r1[0], "2.0"))


def count(beta, lo, hi, n=20000):
    q = np.linspace(lo + 1e-9, hi - 1e-9, n)
    h = np.sin(q) + beta * q * np.cos(q)
    return int(np.sum(h[1:] * h[:-1] < 0))


check("標準3(2) どの S/(KL) でも ((n−1/2)π, nπ) に1つずつ、(nπ, (n+1/2)π) には0", all(count(be_, (n - .5) * pi, n * pi) == 1 and count(be_, (n - 1) * pi, (n - .5) * pi) == 0 for be_ in (1 / 64, .15, 1, 8) for n in (1, 2, 3, 4)))
check("標準3(2) π≈3.1、π/2≈1.6", shown(pi, "3.1") and shown(pi / 2, "1.6"))
bt = 1 / 64
ex, apx = root(bt, 1), pi / (1 + bt)
check("標準3 確かめ tan y=−y/64 の根 3.0933、近似 π/(1+1/64)=3.0933", shown(ex, "3.0933") and shown(apx, "3.0933"))
check("標準3(3) k_nS/K → 0 で、根と nπ/(1+β) の差は β の3乗で小さくなる", all(abs(root(q, 1) - pi / (1 + q)) < 15 * q**3 for q in (.1, .03, .01)))
XX = sp.symbols("XX", positive=True)
uL = sp.symbols("uL", real=True, nonzero=True)
check("標準3(3) 端での接線は S/K 先で0", eq(sp.solve(sp.Eq(uL - K / S * uL * XX, 0), XX)[0], S / K))
check("標準3 図3 S/(KL)=0.15 の n=1 は kL=2.7503、sin の形は 1.142L で0（接線は 1.15L）", shown(root(.15, 1), "2.7503") and shown(pi / root(.15, 1), "1.142"))
check("標準3(4) S/K=0.010 m、250 Hz → 246.2 Hz、差 3.8 Hz、k1S/K≈0.05", near(60 / 6.0e3, .010) and near(320 / 1.28, 250) and shown(320 / 1.30, "246.2") and shown(250 - 320 / 1.30, "3.8") and shown(pi * .010 / .65, "0.05"))
check("標準3(4) 正確な根でも 246.2 Hz、近似との差 0.01 Hz 未満", shown(ex / pi * 250, "246.2") and abs(ex / pi * 250 - 320 / 1.30) < .01)
wr = bisect(lambda q: math.sin(q) - bt * q * math.cos(q), pi, 1.5 * pi)
check("標準3 誤り1 符号を逆にすると約 254 Hz（正確な根でも、近似 320/(2×0.63) でも）", shown(wr / pi * 250, "254") and shown(320 / 1.26, "254"))
r20 = root(bt, 20)
check("標準3 誤り2 20番目の基準振動：k_nS/K≈0.97、本当 4939 Hz、近似 4923 Hz、差 16 Hz", shown(r20 * bt, "0.97") and shown(r20 / pi * 250, "4939") and shown(20 * 320 / 1.30, "4923") and shown(r20 / pi * 250 - 20 * 320 / 1.30, "16"))
check("標準3 もう一歩 f_n/(n f_1) は n とともに増える", all(root(bt, n + 1) / (n + 1) > root(bt, n) / n for n in range(1, 25)))

# ── 標準4　四角い膜の、動かない線 ────────────────────────
m_, n_ = sp.symbols("m n", integer=True, positive=True)
um4 = sp.sin(m_ * sp.pi * x / L) * sp.sin(n_ * sp.pi * y / L) * sp.cos(sp.pi * v / L * sp.sqrt(m_**2 + n_**2) * t - ph)
check("標準4(1) (m,n) が2次元の波動方程式を満たし、4辺で0", eq(sp.diff(um4, t, 2) - v**2 * (sp.diff(um4, x, 2) + sp.diff(um4, y, 2)), 0) and all(sp.simplify(um4.subs(q)) == 0 for q in ({x: 0}, {x: L}, {y: 0}, {y: L})))
fr = sorted((100 * math.sqrt((p * p + q * q) / 2), p, q) for p in range(1, 7) for q in range(p, 7))
check("標準4(2) 低いほうから 100, 158, 200, 224, 255 Hz、組は (1,1)(1,2)(2,2)(1,3)(2,3)、次は (1,4)", [shown(r[0], q) for r, q in zip(fr, ("100", "158", "200", "224", "255"))] == [True] * 5 and [r[1:] for r in fr[:6]] == [(1, 1), (1, 2), (2, 2), (1, 3), (2, 3), (1, 4)])
check("標準4(2) 与えた平方根で計算しても同じ：50×3.16=158、100×2.24=224、50×5.10=255", near(50 * 3.16, 158) and near(100 * 2.24, 224) and near(50 * 5.10, 255) and shown(math.sqrt(5), "2.24") and shown(math.sqrt(10), "3.16") and shown(math.sqrt(26), "5.10"))
al, bl = sp.symbols("alpha beta_", real=True)
md = lambda p, q: sp.sin(p * al) * sp.sin(q * bl)  # noqa: E731
check("標準4(3) 差 = 2 sinα sinβ (cosβ−cosα)、和 = 2 sinα sinβ (cosα+cosβ)", eq(sp.expand_trig(md(1, 2) - md(2, 1)), 2 * sp.sin(al) * sp.sin(bl) * (sp.cos(bl) - sp.cos(al))) and eq(sp.expand_trig(md(1, 2) + md(2, 1)), 2 * sp.sin(al) * sp.sin(bl) * (sp.cos(al) + sp.cos(bl))))
F13 = sp.lambdify((al, bl), md(1, 3) + md(3, 1))
G13 = lambda p, q: math.sin(p) * math.sin(q) * (6 - 4 * math.sin(p) ** 2 - 4 * math.sin(q) ** 2)  # noqa: E731
rng = np.random.default_rng(11)
pts = rng.uniform(0, pi, (200, 2))
check("標準4(3) (1,3)+(3,1) = sinα sinβ (6−4sin²α−4sin²β)（乱数200点）", all(abs(F13(p, q) - G13(p, q)) < 1e-12 for p, q in pts))
D12, S12 = sp.lambdify((al, bl), md(1, 2) - md(2, 1)), sp.lambdify((al, bl), md(1, 2) + md(2, 1))
check("標準4(3) 符号：差は y<x で正、和は x+y<L で正（図2の＋−）", all((D12(p, q) > 0) == (q < p) and (S12(p, q) > 0) == (p + q < pi) for p, q in pts))
nodes = [(1 / 2, 1 / 4), (1 / 2, 3 / 4), (1 / 4, 1 / 2), (3 / 4, 1 / 2), (1 / 3, 1 / 3), (2 / 3, 1 / 3), (1 / 3, 2 / 3), (2 / 3, 2 / 3)]
check("標準4(3) 輪の上の8点（図2の赤い点）で0。輪の中（中央）で負、すみの近くで正", all(abs(F13(p * pi, q * pi)) < 1e-12 for p, q in nodes) and F13(pi / 2, pi / 2) < 0 and F13(.14 * pi, .14 * pi) > 0)
check("標準4(3) x<L/4 には動かない点がない（sin²α<1/2 なら sin²β>1 が要る）", all(G13(p, q) > 0 for p in np.linspace(.01, pi / 4 - .001, 40) for q in np.linspace(.01, pi - .01, 60)))
n4 = 36  # 直角二等辺三角形 0<y<x<L の内部の格子点で、2階差分の行列の固有値を直接求める
idx = {}
for i in range(1, n4):
    for j in range(1, i):
        idx[(i, j)] = len(idx)
Mt = np.zeros((len(idx), len(idx)))
for (i, j), q in idx.items():
    Mt[q, q] = 4
    for d4 in ((1, 0), (-1, 0), (0, 1), (0, -1)):
        z4 = idx.get((i + d4[0], j + d4[1]))
        if z4 is not None:
            Mt[q, z4] = -1
f_tri = 100 * math.sqrt(np.linalg.eigvalsh(Mt)[0] * n4**2 / (2 * pi**2))
check("標準4(4) 三角形の膜のいちばん低い振動数は 158 Hz（格子で固有値を直接計算、差1%以内）", abs(f_tri - 158.1) < 1.6)
check("標準4 確かめ 極限：長方形で L'→∞ なら mv/(2L)", eq(sp.limit(v / 2 * sp.sqrt((m_ / L) ** 2 + (n_ / s) ** 2), s, sp.oo), m_ * v / (2 * L)))
check("標準4 確かめ (L/2, L/4)：sin90 sin135 + sin270 sin45 = 0", eq(sp.sin(sp.pi / 2) * sp.sin(3 * sp.pi / 4) + sp.sin(3 * sp.pi / 2) * sp.sin(sp.pi / 4), 0))
check("標準4 誤り1 m+n なら (1,2)=150 Hz、(2,2)=200 Hz（気づけない）", near(100 * 3 / 2, 150) and near(100 * 4 / 2, 200))
z_t = [math.acos(max(-1, min(1, -math.cos(q) / (2 * math.cos(math.sqrt(2.5) * q))))) for q in (0.0, .4, .8)]
check("標準4 誤り2 (1,1)+(1,2) の0の線は時刻で動く", len({round(q, 3) for q in z_t}) == 3)
check("標準4 誤り3 √2×100 ≈ 141 Hz で、正方形の膜の振動数にない", shown(100 * math.sqrt(2), "141") and all(abs(r[0] - 141.4) > 10 for r in fr))

# ── 標準5　波を吸いこむ端 ────────────────────────────
fp = sp.symbols("f_p", positive=True)
gp = sp.symbols("g_p", real=True)
rr = (Z - b) / (Z + b)
sol = sp.solve(sp.Eq(-Z * v * (fp + gp) - b * (-v * fp + v * gp), 0), gp)[0]
check("標準5(1) 端の条件（S=Zv）から g' = −r f'、r=(Z−b)/(Z+b)", eq(sol, -rr * fp))
fs = sp.Function("f")
usol = fs(x - v * t) + rr * fs(-x - v * t)
res = (-Z * v * sp.diff(usol, x) - b * sp.diff(usol, t)).subs(x, 0).doit()
gau = lambda q: sp.exp(-q**2) * (1 + q / 3)  # noqa: E731
ug = gau(x - v * t) + rr * gau(-x - v * t)
check("標準5(1) 左右非対称な山でも、f(x−vt)+r f(−x−vt) が端の条件を全時刻で満たす", eq((-Z * v * sp.diff(ug, x) - b * sp.diff(ug, t)).subs(x, 0), 0))
Zn, vn, bn = .20, 50.0, .13
ff = lambda q: math.exp(-(q + 3) ** 2) * (1 + (q + 3) / 3)  # noqa: E731
dff = lambda q: (ff(q + 1e-5) - ff(q - 1e-5)) / 2e-5  # noqa: E731
rn = (Zn - bn) / (Zn + bn)
tt = np.linspace(-.2, .35, 60001)
vel = np.array([-vn * (1 + rn) * dff(-vn * q) for q in tt])
absb = np.trapezoid(bn * vel**2, tt)
xx = np.linspace(-12, 6, 60001)
inc = np.trapezoid(Zn * vn * np.array([dff(q) for q in xx]) ** 2, xx)
check("標準5(2) 数値積分：∫b u_t² dt ÷ 運ばれたエネルギー = 4Zb/(Z+b)² = 1−r²", near(absb / inc, 4 * Zn * bn / (Zn + bn) ** 2, 1e-6) and eq(4 * Z * b / (Z + b) ** 2, 1 - rr**2))
check("標準5(2) 右へ進む山のエネルギー密度 ρv²f'²/2 + Sf'²/2 = Sf'²（ρv²=S）、S=Zv", eq((S / v**2) * (v * fp) ** 2 / 2 + S * fp**2 / 2, S * fp**2))
check("標準5(2) 1+r = 2Z/(Z+b)", eq(1 + rr, 2 * Z / (Z + b)))
check("標準5(3) b→∞ で力の大きさは 2Zv|f'|、速さと仕事率は0", eq(sp.limit(b * v * (1 + rr) * fp, b, sp.oo), 2 * Z * v * fp) and sp.limit(v * (1 + rr) * fp, b, sp.oo) == 0 and sp.limit(b * (v * (1 + rr) * fp) ** 2, b, sp.oo) == 0)
b1, b2 = .20 * .9 / 1.1, .20 * 1.1 / .9
check("標準5(4) b は 0.164〜0.244 kg/s。書いた両端の値でも |r|≤0.1、吸いこみ 99% 以上", shown(b1, "0.164") and shown(b2, "0.244") and all(abs((.2 - q) / (.2 + q)) <= .1 for q in (.164, .244)) and near(1 - .1**2, .99))
check("標準5 確かめ b=Z/2 で r=1/3、b=2Z で r=−1/3、どちらも 8/9", rr.subs(b, Z / 2) == sp.Rational(1, 3) and rr.subs(b, 2 * Z) == -sp.Rational(1, 3) and all(sp.simplify((1 - rr**2).subs(b, q)) == sp.Rational(8, 9) for q in (Z / 2, 2 * Z)))
check("標準5 確かめ b=0 で r=1、b→∞ で r=−1", rr.subs(b, 0) == 1 and sp.limit(rr, b, sp.oo) == -1)
check("標準5 誤り1 輪の速度を −vf' とすると割合は b/Z（b=2Z で2倍、b=Z で1）", eq(b * v**2 * fp**2 / v / (Z * v * fp**2), b / Z))
check("標準5 誤り2 b=9Z で r=−0.8、36%", near((1 - 9) / (1 + 9), -.8) and near(1 - .8**2, .36))
check("標準5 図2 1−r² は b=Z で最大1", sp.solve(sp.diff(4 * Z * b / (Z + b) ** 2, b), b) == [Z])
M5 = sp.symbols("M", positive=True)
sc = sp.symbols("s_c")
rM = (Z - b + sp.I * w * M5) / (Z + b - sp.I * w * M5)
check("標準5 もう一歩 輪に質量があると、b=Z でも振動数が高いほど反射が残る", all(abs(complex(rM.subs({Z: 1, b: 1, M5: 1, w: p}))) < abs(complex(rM.subs({Z: 1, b: 1, M5: 1, w: q}))) for p, q in ((.1, .5), (.5, 2), (2, 9))) and
      eq(sp.solve(sp.Eq(-Z * sp.I * w * (1 - sc) + b * sp.I * w * (1 + sc), -M5 * w**2 * (1 + sc)), sc)[0], rM))


# ── 標準6　間に1本はさんで、反射を消す ─────────────────────
def four(Z1, Z2, Z3, d):
    """d = k2·ℓ。つなぎ目の4つの条件を連立して (r, p, q, s) を求める（公式を使わない）。"""
    e = cmath.exp(1j * d)
    Mx = np.array([[1, -1, -1, 0], [-Z1, -Z2, Z2, 0], [0, e, 1 / e, -1], [0, Z2 * e, -Z2 / e, -Z3]], dtype=complex)
    return np.linalg.solve(Mx, np.array([-1, -Z1, 0, 0], dtype=complex))


ok = True
for z1, z2, z3, d_ in ((1, 2, 4, .3), (1, 3, .5, 1.7), (2, .7, 5, 2.2)):
    r12, r23 = (z1 - z2) / (z1 + z2), (z2 - z3) / (z2 + z3)
    E2 = cmath.exp(2j * d_)
    r_, p_, q_, s_ = four(z1, z2, z3, d_)
    ok &= abs(r_ - (r12 + r23 * E2) / (1 + r12 * r23 * E2)) < 1e-12 and abs(q_ - r23 * E2 * p_) < 1e-12 and abs(r_ - (r12 * p_ + q_) / (p_ + r12 * q_)) < 1e-12
check("標準6(1) 4元連立を数値で解いた r, p, q が、解説の式と一致", ok)
Z1, Z2, Z3 = sp.symbols("Z1 Z2 Z3", positive=True)
rij = lambda p, q: (p - q) / (p + q)  # noqa: E731
check("標準6(2) E²=1 のとき r=0 は 2Z2(Z1−Z3)=0", eq(sp.expand((Z1 - Z2) * (Z2 + Z3) + (Z2 - Z3) * (Z1 + Z2)), 2 * Z2 * (Z1 - Z3)))
check("標準6(2) E²=−1 のとき r=0 は Z2²=Z1Z3", eq(sp.expand((Z1 - Z2) * (Z2 + Z3) - (Z2 - Z3) * (Z1 + Z2)), 2 * (Z1 * Z3 - Z2**2)))
grid = [(abs(four(.2, z2, .8, d_)[0]), z2, d_) for z2 in np.linspace(.1, 1.2, 111) for d_ in np.linspace(.02, pi - .02, 158)]
mn = min(grid)
check("標準6(2) Z2 と ℓ を広く動かすと、|r| が最小になるのは Z2=0.40、k2ℓ=π/2 のあたりだけ", abs(mn[1] - .4) < .011 and abs(mn[2] - pi / 2) < .021 and all(q[0] > .03 for q in grid if abs(q[1] - .4) > .05 or abs(q[2] - pi / 2) > .12))
Za, Zb, Zc = (math.sqrt(40 * q) for q in (1.0e-3, 4.0e-3, 16e-3))
v2_ = math.sqrt(40 / 4.0e-3)
check("標準6(3) Z=0.20, 0.40, 0.80 kg/s、直接つなぐと r=−0.60、R=0.36", near(Za, .2) and near(Zb, .4) and near(Zc, .8) and near((Za - Zc) / (Za + Zc), -.6) and near(.6**2, .36))
check("標準6(3) Z2=√(0.20×0.80)=0.40、ρ2=4.0e−3 kg/m、v2=100 m/s、λ2=1.0 m、ℓ=0.25 m", near(math.sqrt(.2 * .8), .4) and near(.4**2 / 40, 4.0e-3) and near(v2_, 100) and near(v2_ / 100 / 4, .25))
rf = lambda fq: four(Za, Zb, Zc, 2 * pi * fq / v2_ * .25)[0]  # noqa: E731
check("標準6(3)(4) 100, 300, 500 Hz で R=0、200, 400 Hz で r=−0.60、R=0.36", all(abs(rf(q)) < 1e-12 for q in (100, 300, 500)) and all(near(rf(q).real, -.6) and near(abs(rf(q)) ** 2, .36) for q in (200, 400)))
check("標準6(3) −1/3 + 8/27 + 1/27 = 0、8/27 = (2/3)(−1/3)(−1)(4/3)、2往復以上の和が 1/27", Fr(2, 3) * Fr(-1, 3) * -1 * Fr(4, 3) == Fr(8, 27) and Fr(-1, 3) + Fr(8, 27) + Fr(1, 27) == 0 and Fr(8, 27) * (Fr(1, 9) / (1 - Fr(1, 9))) == Fr(1, 27))
check("標準6(3) 通り抜けの割合 2Z1/(Z1+Z2)=2/3、2Z2/(Z1+Z2)=4/3", near(2 * Za / (Za + Zb), 2 / 3) and near(2 * Zb / (Za + Zb), 4 / 3))
r2, p2_, q2_, s2_ = four(Za, Zb, Zc, pi)
check("標準6(4) 半波長では、弦2の両端のずれ (p+q, s) と力 (Z1(1−r), Z3 s) が符号だけ逆", near(abs(p2_ + q2_ + s2_), 0, abs_=1e-12) and near(abs(Za * (1 - r2) + Zc * s2_), 0, abs_=1e-12))
figR = lambda fq: (2 + 2 * math.cos(pi * fq / 100)) / 9 / (1 + 1 / 81 + 2 / 9 * math.cos(pi * fq / 100))  # noqa: E731
check("標準6 図2の曲線の式が、連立で解いた反射率と一致（0〜520 Hz）", all(abs(figR(q) - abs(rf(q)) ** 2) < 1e-12 for q in np.linspace(0, 520, 53)))
check("標準6 確かめ ℓ→0 で (Z1−Z3)/(Z1+Z3)", eq((rij(Z1, Z2) + rij(Z2, Z3)) / (1 + rij(Z1, Z2) * rij(Z2, Z3)), rij(Z1, Z3)))
r1_, p1_, q1_, s1_ = four(Za, Zb, Zc, pi / 2)
check("標準6 確かめ 100 Hz で p=0.75、q=0.25、|s|=0.50、エネルギーの比 4×0.25=1", near(abs(p1_ - .75), 0, abs_=1e-12) and near(abs(q1_ - .25), 0, abs_=1e-12) and near(abs(s1_), .5) and near(Zc / Za * abs(s1_) ** 2, 1))
v1_ = math.sqrt(40 / 1.0e-3)
check("標準6 誤り1 弦1の波長 2.0 m の 1/4 = 0.50 m なら、R は 0.36 のまま", near(v1_, 200) and near(v1_ / 100 / 4, .5) and near(abs(four(Za, Zb, Zc, 2 * pi * 100 / v2_ * .5)[0]) ** 2, .36))
check("標準6 誤り2 Z2=0.50：r12≈−0.43、r23≈−0.23、R≈0.05", shown((.2 - .5) / .7, "-0.43") and shown((.5 - .8) / 1.3, "-0.23") and shown(abs(four(.2, .5, .8, pi / 2)[0]) ** 2, "0.05"))
check("標準6 もう一歩 Z1=Z3 なら、半波長の弦はどんな Z2 でも反射しない", all(abs(four(1, q, 1, pi)[0]) < 1e-12 for q in (.2, 3.7, 9)))

# ── 標準7　流れの中に立つさざ波 ─────────────────────────
g_, be_ = 9.8, 7.4e-5
k0, vm = math.sqrt(g_ / be_), (4 * g_ * be_) ** .25
check("標準7 与えた値：√(g/β)≈364 rad/m、(4gβ)^(1/4)≈0.232 m/s", shown(k0, "364") and shown(vm, "0.232"))
kap = sp.symbols("kappa", positive=True)
w7 = sp.sqrt(g * k + be * k**3)
kz = sp.sqrt(g / be)
check("標準7(1) v_p²=(v_min²/2)(κ+1/κ)", eq((w7**2 / k**2).subs(k, kap * kz), sp.sqrt(4 * g * be) / 2 * (kap + 1 / kap)))
w7n = lambda q: math.sqrt(g_ * q + be_ * q**3)  # noqa: E731
kg = np.linspace(20, 3000, 200001)
vpn = np.sqrt(g_ / kg + be_ * kg)
check("標準7(1) もとの分散関係で探しても、いちばんおそい波は λ≈1.7 cm、0.23 m/s", shown(2 * pi / kg[vpn.argmin()] * 100, "1.7") and shown(vpn.min(), "0.23") and shown(6.28 / 364, "0.017"))
vgr = sp.simplify((sp.diff(w7, k) / (w7 / k)).subs(k, kap * kz))
rat = lambda q: 1 + (q * q - 1) / (2 * (q * q + 1))  # noqa: E731
check("標準7(2) v_g/v_p=1+(κ²−1)/(2(κ²+1))。κ<1 で1より小さく、κ>1 で大きい", all(abs(float(vgr.subs({kap: q, g: 9.8, be: 7.4e-5})) - rat(q)) < 1e-9 for q in (1., 2., .5, 3.3)) and rat(.7) < 1 == rat(1.) < rat(1.4))
check("標準7(2) v_g = v_p + k dv_p/dk", eq(sp.diff(w7, k), w7 / k + k * sp.diff(w7 / k, k)))
Uf = math.sqrt(1.25) * vm
check("標準7(3) U=√(5/4) v_min≈0.26 m/s、κ+1/κ=5/2 の解は 2 と 1/2", shown(Uf, "0.26") and sorted(sp.solve(2 * kap**2 - 5 * kap + 2, kap)) == [sp.Rational(1, 2), 2])
ks = [bisect(lambda q: w7n(q) / q - Uf, lo, hi) for lo, hi in ((20, k0), (k0, 3000))]
check("標準7(3) もとの分散関係で v_p=U を数値で解くと、波長 3.5 cm と 0.86 cm", shown(200 * pi / ks[0], "3.5") and shown(200 * pi / ks[1], "0.86"))
check("標準7(3) 解説の計算 k0κ=728、182 で 6.28/728≈0.0086 m、6.28/182≈0.035 m が、数値で解いた波長とも合う", shown(6.28 / 728, "0.0086") and shown(6.28 / 182, "0.035") and 364 * 2 == 728 and 364 / 2 == 182 and shown(2 * pi / ks[1], "0.0086") and shown(2 * pi / ks[0], "0.035"))
dw = lambda q: (w7n(q * (1 + 1e-6)) - w7n(q * (1 - 1e-6))) / (2e-6 * q)  # noqa: E731
check("標準7(4) 群速度は、長い波 0.7U、短い波 1.3U（数値微分）", near(dw(ks[0]) / Uf, .7, 1e-6) and near(dw(ks[1]) / Uf, 1.3, 1e-6))
check("標準7(4) U<v_min では v_p=U となる波がない（κ+1/κ≥2）", vpn.min() > .99 * vm)
check("標準7 確かめ κ→0 で v_g/v_p→1/2、κ→∞ で 3/2", sp.limit(vgr, kap, 0) == sp.Rational(1, 2) and sp.limit(vgr, kap, sp.oo) == sp.Rational(3, 2))
k7 = 728
check("標準7 確かめ k=728：gk≈7.1e3、βk³≈2.86e4、ω≈189 rad/s、ω/k≈0.26 m/s", shown(g_ * k7, "7.1e3") and shown(be_ * k7**3, "2.86e4") and shown(w7n(k7), "189") and shown(w7n(k7) / k7, "0.26") and 2 * 364 == 728)
kb = [bisect(lambda q: dw(q) - Uf, lo, hi) for lo, hi in ((10, 143), (143, 3000))]
check("標準7 誤り1 v_g=U なら波長は約 16 cm と約 1.4 cm で、v_p は U と違う", shown(200 * pi / kb[0], "16") and shown(200 * pi / kb[1], "1.4") and all(abs(w7n(q) / q / Uf - 1) > .05 for q in kb))
check("標準7 誤り2 v_g=v_p/2 なら、どちらも 0.5U<U", .5 < 1)
check("標準7 図2 κ=2 と 1/2 で v_g/v_min = 1.45, 0.78、波長の比 1:4", shown(math.sqrt(1.25) * 1.3, "1.45") and shown(math.sqrt(1.25) * .7, "0.78") and near(ks[1] / ks[0], 4, 1e-6))

# ── 標準8　うなりと縞を、1つの式で見る ─────────────────────
k_a, k_b = np.array([3.0, 1.0]), np.array([1.5, -2.0])
wA, wB = 2 * pi * 100, 2 * pi * 100.4
pos = np.array([.7, -.4])
ok = True
for T0 in (3.0, 3.6, 4.4):
    tq = np.linspace(T0 - .02, T0 + .02, 80001)  # 4周期ぶん（うなりは 2.5 s ごと）
    sig = np.cos(k_a @ pos - wA * tq) + np.cos(k_b @ pos - wB * tq)
    ok &= abs(np.trapezoid(sig**2, tq) / .04 - (1 + math.cos((k_a - k_b) @ pos - (wA - wB) * T0))) < .01
check("標準8(1) 4周期の平均が 2I0{1+cos[(k1−k2)·r−(ω1−ω2)t]}（I0=1/2、3つの時刻）", ok)
Kv = k_a - k_b
nh = Kv / np.linalg.norm(Kv)
spd = (wA - wB) / np.linalg.norm(Kv)
ph8 = lambda r, T: Kv @ r - (wA - wB) * T  # noqa: E731
check("標準8(2) K の向きに速さ Δω/|K| で動く点では位相の差が一定（Δω<0 なら逆向き）", all(near(ph8(pos + nh * spd * q, q), ph8(pos, 0), 1e-9) for q in (.3, 1.7)) and spd < 0)
lam = 340 / 680
c30 = math.cos(pi / 6)
K1 = 2 * pi / lam * np.array([c30, .5])
K2 = 2 * pi / lam * np.array([c30, -.5])
sep = 2 * pi / np.linalg.norm(K1 - K2)
check("標準8(3) λ=0.50 m、60° で |K|=k、間隔 0.50 m", near(lam, .5) and near(np.linalg.norm(K1 - K2), 2 * pi / lam) and near(sep, .5))
K1x = K1 * 682 / 680
ex8 = 2 * pi * 2 / np.linalg.norm(K1x - K2)
check("標準8(3) 682 Hz にすると 1.0 m/s（波数の違いを入れても 1.0）、毎秒2回、波数の違い 0.3%", near(2 * sep, 1.0) and shown(ex8, "1.0") and near(1.0 / .5, 2) and shown(200 / 680, "0.3"))
check("標準8(4) 止まった縞を 1.0 m/s で横切ると毎秒2回。動く縞と同じ速度なら位相の差は一定", near(1.0 / sep, 2) and near(np.linalg.norm(K1 - K2) * 1.0 - 2 * pi * 2, 0, abs_=1e-9))
check("標準8 図1 k1 のほうを 682 Hz にすると、縞は k1−k2 の向き（図の上）へ動き、k2 のほうなら逆", (2 * pi * (682 - 680)) / np.linalg.norm(K1 - K2) > 0 > (2 * pi * (680 - 682)) / np.linalg.norm(K1 - K2) and (K1 - K2)[1] > 0)
check("標準8 図1 0.125 s で縞は 0.125 m＝間隔の 1/4 動く。強さの最大は 4I0", near(1.0 * .125 / sep, .25) and 2 * (1 + 1) == 4)
check("標準8 図1 山どうしの重なり：x cos30°±y/2 = nλ の交点は y=(m−n)λ", all(near(((m8 - n8) * lam), (m8 * lam - n8 * lam) / (2 * .5)) for m8 in range(4) for n8 in range(4)))
check("標準8 確かめ 180° で |K|=2k、間隔 λ/2", near(2 * pi / np.linalg.norm(2 * pi / lam * np.array([1, 0]) - 2 * pi / lam * np.array([-1, 0])), lam / 2))
Kh = (K1 - K2) / np.linalg.norm(K1 - K2)
ang = [math.degrees(math.acos(Kh @ q / np.linalg.norm(q))) for q in (K1, K2)]
fd = [680 * (340 - 1.0 * math.cos(math.radians(q))) / 340 for q in ang]
check("標準8 確かめ ドップラー：K と k1、k2 の角 60°、120°。679 Hz と 681 Hz、差 2 Hz", near(ang[0], 60) and near(ang[1], 120) and near(fd[0], 679) and near(fd[1], 681) and near(680 * 339.5 / 340, 679) and near(680 * 340.5 / 340, 681))
tm = np.linspace(0, 1, 200001)
env = np.cos(2 * pi * tm) ** 2  # Δω t/2 = 2π t（Δf=2 Hz）
peaks = int(np.sum((env[1:-1] > env[:-2]) & (env[1:-1] >= env[2:]))) + 1  # t=0 と t=1 の山は合わせて1回
check("標準8 誤り1 包絡線は毎秒1回だが、2乗は毎秒2回強くなる", peaks == 2)
check("標準8 誤り2 λ/(2 sin60°)≈0.29 m", shown(.5 / (2 * math.sin(pi / 3)), "0.29"))
avg = lambda P, Tm: 1 + math.sin(2 * pi * 2 * Tm / 2) / (2 * pi * 2 * Tm / 2) * math.cos(P)  # noqa: E731  平均の時間 Tm での I/(2I0)
check("標準8 誤り3 10 s の平均はどこでも 2I0、0.01 s（約7周期）の平均では縞が残る", all(abs(avg(q, 10) - 1) < 1e-9 for q in (0, 1, 3)) and avg(0, .01) > 1.99 and shown(680 * .01, "7") and near(1 / 2, .5))

print("ALL OK" if ok_all else "SOME NG")
sys.exit(0 if ok_all else 1)
