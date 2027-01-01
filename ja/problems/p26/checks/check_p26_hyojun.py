#!/usr/bin/env python3
"""問題集 第26巻「偏微分方程式Ⅰ」標準1〜8 の検算（乙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・もう一歩・図と表の数値を、
解説の式をなぞらずに確かめる。式は SymPy、値は数値（差分で追う計算、数値積分、連立方程式、級数の足し上げ、乱数）で。
使い方: python3 -B ja/problems/p26/checks/check_p26_hyojun.py   （各行が OK なら合格）"""
import math
import sys
from decimal import ROUND_CEILING, ROUND_FLOOR, ROUND_HALF_UP, Decimal
from fractions import Fraction as Fr

import numpy as np
import sympy as sp
from numpy.polynomial.legendre import leggauss, legval

ok_all = True
pi, e = math.pi, math.e


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, rel=1e-9, abs_=1e-12):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def zero(ex):
    return sp.simplify(sp.expand(ex)) == 0


def dec(val):
    return Decimal(val.numerator) / Decimal(val.denominator) if isinstance(val, Fr) else Decimal(repr(float(val)))


def shown(val, txt):
    """原稿に書いた数 txt が、丸める前の値 val をその桁で四捨五入したものか。"""
    t = Decimal(txt)
    return dec(val).quantize(t, rounding=ROUND_HALF_UP) == t


GX, GW = leggauss(400)


def quad(f, a, b):
    q = 0.5 * (b - a) * GX + 0.5 * (a + b)
    return 0.5 * (b - a) * float(np.sum(GW * f(q)))


def P(l, q):
    c = np.zeros(l + 1)
    c[l] = 1
    return legval(q, c)


def G(q, t, D=1.0):
    return np.exp(-np.asarray(q, dtype=float) ** 2 / (4 * D * t)) / np.sqrt(4 * pi * D * t)


x, y, z, t, D, V, U, k, s = sp.symbols("x y z t D V U k s", positive=True)
X, T = sp.symbols("X T", real=True)


def rod_fd(u0, tend, n):
    """長さ1、D = 1 の棒（両端 0）を陰解法の差分（クランク-ニコルソン）で追う。u0 は内側の n−1 点の値。"""
    h = 1 / n
    steps = 1500
    dt = tend / steps
    A = (np.diag(-2 * np.ones(n - 1)) + np.diag(np.ones(n - 2), 1) + np.diag(np.ones(n - 2), -1)) / h**2
    I_ = np.eye(n - 1)
    M = np.linalg.solve(I_ - dt / 2 * A, I_ + dt / 2 * A)
    u = u0.copy()
    for _ in range(steps):
        u = M @ u
    return u


# ══ 標準1　今の温度から、過去はどこまで読めるか ══════════════════════════
tau = 1 / pi**2  # L = D = 1
xg = np.arange(1, 200) / 200
u_later = rod_fd(np.sin(3 * pi * xg), tau / 2, 200)
b3 = 2 / 200 * np.sum(u_later * np.sin(3 * pi * xg))
check("標準1(1) 差分で τ1/2 だけ進めた n = 3 の係数に e^{n²t/τ1} をかけると、初めの係数1にもどる", close(b3 * math.exp(9 * 0.5), 1, 2e-3))


def readable(eps, tr, lim=1.0):
    return [n for n in range(1, 11) if eps * math.exp(n * n * tr) <= lim]


check("標準1(2) ε = 0.01：τ1/2 で n = 1,2,3、τ1 で n = 1,2、5τ1 で1つもない", [readable(0.01, q) for q in (0.5, 1, 5)] == [[1, 2, 3], [1, 2], []])
check("標準1(2) ln100 ≈ 4.61、4.61/0.5 = 9.22、4.61/5 ≈ 0.92", shown(math.log(100), "4.61") and close(4.61 / 0.5, 9.22) and shown(math.log(100) / 5, "0.92"))
check("標準1(3) ε = 0.001 でも τ1/2 では n ≤ 3。ln1000 ≈ 6.91、6.91/0.5 = 13.82", readable(0.001, 0.5) == [1, 2, 3] and shown(math.log(1000), "6.91") and close(6.91 / 0.5, 13.82))
check("標準1(3) n = 4 には ε ≦ e^{-8} ≈ 3.4×10⁻⁴、0.01/3.4e-4 ≈ 29、およそ30倍", shown(math.exp(-8), "3.4e-4") and shown(0.01 / 3.4e-4, "29") and shown(0.01 / math.exp(-8), "30") and readable(3.35e-4, 0.5) == [1, 2, 3, 4] and readable(3.36e-4, 0.5) == [1, 2, 3])
ph = np.linspace(0, 20, 200001)
check("標準1(4) 弦の誤差の最大は √2 εA0（|cos| + |sin| の最大）", close(np.max(np.abs(np.cos(ph)) + np.abs(np.sin(ph))), math.sqrt(2), 1e-6))
q0, v0, w = 0.7, -1.3, 2.9
f_ = lambda tt: q0 * math.cos(w * tt) + v0 / w * math.sin(w * tt)  # noqa: E731
tt, xx = sp.symbols("t x", real=True)
ph1 = sp.sin(3 * xx) * sp.exp(-9 * D * tt)
ph2 = sp.sin(3 * xx) * sp.cos(3 * V * tt + 1)
check("標準1(4) q(t) = q0 cos ωt + (q̇0/ω) sin ωt は、値と速度が合う。t → −t で波動方程式は同じ形、拡散方程式は符号が変わる",
      close((f_(1e-6) - f_(-1e-6)) / 2e-6, v0, 1e-6) and zero(sp.diff(ph2.subs(tt, -tt), tt, 2) - V**2 * sp.diff(ph2.subs(tt, -tt), xx, 2)) and zero(sp.diff(ph1.subs(tt, -tt), tt) + D * sp.diff(ph1.subs(tt, -tt), xx, 2)))
check("標準1 数値 e^{4.5} ≈ 90、n = 3 の誤差 0.90U0、n = 4 は 30U0", shown(math.exp(4.5), "90") and shown(0.01 * math.exp(4.5), "0.90") and shown(0.01 * math.exp(8), "30"))
check("標準1 誤り2 √9.22 ≈ 3.04、√13.82 ≈ 3.72、比は1.2", shown(math.sqrt(9.22), "3.04") and shown(math.sqrt(13.82), "3.72") and shown(math.sqrt(13.82 / 9.22), "1.2"))
check("標準1 もう一歩 基準 0.1U0：ln10 ≈ 2.30、τ1/2 で n = 1,2、τ1 で n = 1", shown(math.log(10), "2.30") and readable(0.01, 0.5, 0.1) == [1, 2] and readable(0.01, 1, 0.1) == [1])

# ══ 標準2　動く炎の前とうしろ ════════════════════════════════════════
xi = sp.symbols("xi", real=True)
w_ = sp.exp(-(xi**2) - 3 * t) * sp.sin(xi) + xi * t  # 見本の w(ξ, t)
u_ = w_.subs(xi, x - V * t)
res = (sp.diff(w_, t) - D * sp.diff(w_, xi, 2) - V * sp.diff(w_, xi)).subs(xi, x - V * t)
check("標準2(1) u_t − D u_xx = w_t − D w_ξξ − V w_ξ（見本の関数で）", zero(sp.diff(u_, t) - D * sp.diff(u_, x, 2) - res))
wf = U * sp.exp(-V * xi / D)
check("標準2(2) 前 U0e^{-Vξ/D}、うしろ U0 が Dw'' + Vw' = 0 を満たし、ξ = 0 でつながる", zero(D * sp.diff(wf, xi, 2) + V * sp.diff(wf, xi)) and wf.subs(xi, 0) == U)
tk = np.exp(np.linspace(math.log(1e-10), math.log(600.0), 400001))


def flame(q):  # 別の道：過去に置いた熱の熱核の足し算（D = V = 1、U0 = 1。1秒に与える熱は CS0V U0 ぶん）
    f = np.exp(-((q + tk) ** 2) / (4 * tk)) / np.sqrt(4 * pi * tk)
    return float(np.sum(0.5 * (f[1:] + f[:-1]) * np.diff(tk)))


check("標準2(2)(3) 1秒に CS0VU0 の熱を与え続けた熱核の足し算が、前 e^{-Vξ/D}、炎の位置1、うしろ1になる", close(flame(0.7), math.exp(-0.7), 1e-4) and close(flame(0), 1, 1e-4) and close(flame(-0.7), 1, 1e-4))
Dfe, Vf = 2.0e-5, 1.0e-3
check("標準2(4) D/V = 2.0 cm、t = 2D/V² = 40 s、そのとき √(2Dt) = Vt = 4.0 cm", close(Dfe / Vf, 0.020) and close(2 * Dfe / Vf**2, 40) and close(math.sqrt(2 * Dfe * 40), 0.040) and close(Vf * 40, 0.040))
check("標準2(4) 40 s より前は熱の広がりが長く、あとは炎の進みが長い。dℓ/dt = D/ℓ は ℓ = D/V で V", math.sqrt(2 * Dfe * 20) > Vf * 20 and math.sqrt(2 * Dfe * 80) < Vf * 80 and close((math.sqrt(2 * Dfe * 10.001) - math.sqrt(2 * Dfe * 9.999)) / 0.002, Dfe / math.sqrt(2 * Dfe * 10), 1e-6))
check("標準2 図2 1/e ≈ 0.37", shown(1 / e, "0.37"))
check("標準2 熱核での確かめ ∫ s^{-1/2} e^{-V²s/4D} ds = √(4πD)/V", sp.simplify(sp.integrate(s ** sp.Rational(-1, 2) * sp.exp(-(V**2) * s / (4 * D)), (s, 0, sp.oo)) - sp.sqrt(4 * sp.pi * D) / V) == 0)
wb = U * sp.exp(V * xi / D)
check("標準2 誤り2 符号を逆にすると e^{+Vξ/D} が解になる", zero(D * sp.diff(wb, xi, 2) - V * sp.diff(wb, xi)))
rt = np.roots([1.0, 1.0, -0.3])
check("標準2 もう一歩 Dp² + Vp − γ = 0 の根は1つが正、1つが負（積 −γ/D）", rt.min() < 0 < rt.max() and close(rt.prod(), -0.3))

# ══ 標準3　レンガはどの向きから冷めるか ═══════════════════════════════
fa = lambda q, ss: 4 / pi * sum(math.sin((2 * j + 1) * pi * q) / (2 * j + 1) * math.exp(-((2 * j + 1) ** 2) * ss) for j in range(200))  # noqa: E731
a_, b_, c_ = sp.symbols("a b c", positive=True)
F1, F2, F3 = [sp.sin(sp.pi * q / wd) * sp.exp(-sp.pi**2 * D * t / wd**2) + sp.sin(3 * sp.pi * q / wd) * sp.exp(-9 * sp.pi**2 * D * t / wd**2) / 3 for q, wd in ((x, a_), (y, b_), (z, c_))]
pr = F1 * F2 * F3
check("標準3(1) 1次元の解の積が3次元の拡散方程式を満たす（2項ずつの級数で）", sp.simplify(sp.diff(pr, t) - D * (sp.diff(pr, x, 2) + sp.diff(pr, y, 2) + sp.diff(pr, z, 2))) == 0)
Db = 5.0e-7
tb = 0.10**2 / (pi**2 * Db)
check("標準3(2) τa:τb:τc = 16:4:1、τb ≈ 2.03×10³ s（π² ≈ 9.87）、τc ≈ 500 s（5.1×10²）", (Fr(400), Fr(100), Fr(25)) == (16 * Fr(25), 4 * Fr(25), Fr(25)) and shown(0.01 / (9.87 * Db), "2.03e3") and shown(tb, "2.03e3") and shown(tb / 4, "5.1e2") and shown(tb / 4, "5e2"))
check("標準3(2) e^{-2.3} ≈ 1/10、薄い向きだけで中心が 1/10 になるのは τc の2〜3倍で 1000 s あまり", shown(math.exp(-2.3), "0.10") and 2 < math.log(40 / pi) < 3 and 1000 < math.log(40 / pi) * tb / 4 < 1300)
check("標準3(2) 1000 s で広がる幅 √(2Dt) ≈ 0.032 m、長い向きの面から中心まで 10 cm の3分の1ほど", shown(math.sqrt(2 * Db * 1000), "0.032"))
check("標準3(2) (4/π)² ≈ 1.62、ln16.2 ≈ 2.79、s = 0.558、t ≈ 1.13×10³ s、約19分", shown((4 / pi) ** 2, "1.62") and shown(math.log(16.2), "2.79") and close(2.79 / 5, 0.558) and shown(0.558 * 2.03e3, "1.13e3") and shown(0.558 * 2.03e3 / 60, "19") and shown(1130, "1.1e3"))
lo, hi = 0.0, 2.0
for _ in range(60):
    mid = (lo + hi) / 2
    lo, hi = (mid, hi) if fa(0.5, mid / 4) * fa(0.5, mid) * fa(0.5, 4 * mid) > 0.1 else (lo, mid)
check("標準3(2) 近似なしの級数で解いた時刻も約19分（見積もりとの差は 0.5% 以内）", shown(lo * tb / 60, "19") and abs(lo * tb / 1130 - 1) < 5e-3)
check("標準3(2) f_b の第2項は第1項の (1/3)e^{-4.5} ≈ 0.004 倍", shown(8 * 0.558, "4.5") and shown(math.exp(-8 * 0.558) / 3, "0.004") and shown(math.exp(-4.5) / 3, "0.004"))
check("標準3(3) t/τa ≈ 0.14、e^{-0.14} ≈ 0.869、e^{-1.26} ≈ 0.284、e^{-3.5} ≈ 0.030", shown(0.558 / 4, "0.14") and shown(math.exp(-0.14), "0.869") and shown(math.exp(-1.26), "0.284") and shown(math.exp(-3.5), "0.030") and close(9 * 0.14, 1.26) and close(25 * 0.14, 3.5))
br = 0.869 - 0.284 / 3 + 0.030 / 5
check("標準3(3) かっこの中 0.780、1.273 倍して約0.99（本当の値も0.99）。第1項だけなら1.11", shown(br, "0.780") and shown(4 / pi, "1.273") and shown(4 / pi * br, "0.99") and shown(fa(0.5, 0.558 / 4), "0.99") and shown(4 / pi * 0.869, "1.11"))
check("標準3 図1 中央の値 0.99・0.73・0.14、積 ≈ 0.10。確かめの 0.099", shown(fa(0.5, 0.558 / 4), "0.99") and shown(fa(0.5, 0.558), "0.73") and shown(fa(0.5, 4 * 0.558), "0.14") and shown(0.99 * 0.73 * 0.14, "0.10") and shown(fa(0.5, 0.558 / 4) * fa(0.5, 0.558) * fa(0.5, 4 * 0.558), "0.099"))


def bar_fd(ss, n=400):  # 長さ1の棒を差分で：t/τ = ss のときの中央の値
    return rod_fd(np.ones(n - 1), ss / pi**2, n)[n // 2 - 1]


check("標準3(3) 差分で追った棒の中央の値も、f_a = 0.994、f_b = 0.726、f_c = 0.137", all(abs(bar_fd(q) - fa(0.5, q)) < 2e-3 for q in (0.1395, 0.558, 2.232)))
rng = np.random.default_rng(26)
abc = np.exp(rng.uniform(-1, 1, (50000, 3)))
check("標準3(4) 1/a² + 1/b² + 1/c² ≧ 3/(abc)^{2/3}（乱数5万組）、立方体で等号", np.all((1 / abc**2).sum(1) >= 3 / abc.prod(1) ** (2 / 3) - 1e-12) and close(3 / 2.0**2, 3 / 8 ** (2 / 3)))
check("標準3(4) (1/400 + 1/100 + 1/25)/(3/100) = 21/12 = 1.75、体積 1000 cm³", (Fr(1, 400) + Fr(1, 100) + Fr(1, 25)) / Fr(3, 100) == Fr(21, 12) == Fr(7, 4) and 20 * 10 * 5 == 10**3)
t1 = tb / 4 * math.log(40 / pi)
check("標準3 誤り1 薄い向きだけなら約 1.3×10³ s（21分）、1割あまり長い。そのとき f_b ≈ 0.67", shown(t1, "1.3e3") and shown(t1 / 60, "21") and 0.10 < t1 / 1130 - 1 < 0.20 and shown(fa(0.5, t1 / tb), "0.67"))
check("標準3 誤り2 時定数の和は約 1.1×10⁴ s（3時間）、正しくは約 3.9×10² s", shown(5.25 * tb, "1.1e4") and shown(5.25 * tb / 3600, "3") and shown(tb / 5.25, "3.9e2"))
Rs = (3 / (4 * pi)) ** (1 / 3)
check("標準3 もう一歩 球の 1/τ は、同じ体積の立方体の約0.87倍（ru = sin(πr/R) が棒の式の解）", shown((1 / Rs**2) / 3, "0.87") and zero(sp.diff(x**2 * sp.diff(sp.sin(sp.pi * x / a_) / x, x), x) / x**2 + (sp.pi / a_) ** 2 * sp.sin(sp.pi * x / a_) / x))

# ══ 標準4　壁のそばに置いた熱 ════════════════════════════════════════
b = sp.symbols("b", positive=True)
Gs = lambda q: sp.exp(-(q**2) / (4 * D * t)) / sp.sqrt(4 * sp.pi * D * t)  # noqa: E731
ua, ub = Gs(xi - b) + Gs(xi + b), Gs(xi - b) - Gs(xi + b)
heat = lambda uu: sp.simplify((sp.diff(uu, t) - D * sp.diff(uu, xi, 2)) / Gs(xi)) == 0  # noqa: E731
check("標準4(1) 和も差も拡散方程式を満たし、端の傾きと端の温度が0", heat(ua) and heat(ub) and zero(sp.diff(ua, xi).subs(xi, 0)) and zero(ub.subs(xi, 0)))


def half_rod_fd(kind, tend, n=1000, Lx=20.0, steps=3000):
    """x ≧ 0 の棒を差分で追う。初めは b = 1 のまわりの細い山（幅 0.05）。熱の量と端の温度を返す。"""
    h = Lx / n
    q = np.arange(n + 1) * h
    u = np.exp(-((q - 1) ** 2) / (2 * 0.05**2)) / (0.05 * math.sqrt(2 * pi))
    main = -2 * np.ones(n + 1)
    up, lw = np.ones(n), np.ones(n)
    if kind == "a":
        up[0] = 2
    A = (np.diag(main) + np.diag(up, 1) + np.diag(lw, -1)) / h**2
    if kind == "b":
        A[0, :] = 0
        u[0] = 0
    dt = tend / steps
    I_ = np.eye(n + 1)
    M = np.linalg.solve(I_ - dt / 2 * A, I_ + dt / 2 * A)
    M2 = np.linalg.matrix_power(M, steps)
    u = M2 @ u
    wgt = np.ones(n + 1) * h
    wgt[0] = wgt[-1] = h / 2
    return float(wgt @ u), float(u[0]), float(wgt @ (q * u))


Ntot = lambda tv: math.erf(1 / (2 * math.sqrt(tv)))  # noqa: E731
qa, end_a, _ = half_rod_fd("a", 3.0)
qb, _, mom_b = half_rod_fd("b", 3.0)
check("標準4(1)(3) 差分で追っても、断熱の端では熱が減らず端の温度は 2A0G(b,t)、冷たい端では残りが N(t)", close(qa, 1, 2e-3) and close(end_a, 2 * float(G(1, 3.0)), 5e-3) and close(qb, Ntot(3.0), 5e-3))
tg = np.linspace(0.01, 3, 300000)
check("標準4(2) (a) の端の温度は t = b²/(2D)、(b) の流れ (b/t)G は t = b²/(6D) で最大（数値で探す）", abs(tg[np.argmax(G(1, tg))] - 0.5) < 2e-5 and abs(tg[np.argmax(G(1, tg) / tg)] - 1 / 6) < 2e-5)
check("標準4(2) (b) の端の傾きは (b/(Dt))G(b,t)", sp.simplify(sp.diff(ub, xi).subs(xi, 0) - b / (D * t) * Gs(b)) == 0)
check("標準4(3) N(t) = ∫_{-b}^{b}G dx は、棒の中の積分と同じ", close(quad(lambda q: G(q - 1, 2.0) - G(q + 1, 2.0), 0, 40), quad(lambda q: G(q, 2.0), -1, 1), 1e-8) and close(quad(lambda q: G(q, 2.0), -1, 1), Ntot(2.0), 1e-9))
check("標準4(3) N ≈ b/√(πDt)、10% は 100/π ≈ 32 倍。そのときの正確な N は 0.0997 で、差は 0.3%ほど", shown(100 / pi, "32") and close(1 / math.sqrt(pi * 100 / pi), 0.1) and shown(Ntot(100 / pi), "0.0997") and shown((0.1 / Ntot(100 / pi) - 1) * 100, "0.3"))
check("標準4(3) 鉄：b²/D = 5.0 s、最大 0.83 s、10% は 1.6×10² s。誤り3 の 2.5 s は3倍", close(1e-4 / 2e-5, 5.0) and shown(5 / 6, "0.83") and shown(500 / pi, "1.6e2") and close(2.5 / (5 / 6), 3))
check("標準4(4) 長い時間のあと、N は 1/√t に比例（4倍の時刻で半分）", close(Ntot(4e4) / Ntot(1e4), 0.5, 1e-4))
check("標準4(4) 形 sin kx ごとの熱 (2/π)·sin(kb)/k を足すと N になり、kb が小さければ k によらない", all(close(quad(lambda q, tv=tv: 2 / pi * np.sin(q) / q * np.exp(-q * q * tv), 0, 9 / math.sqrt(tv)), Ntot(tv), 1e-6) for tv in (0.5, 3.0, 40.0)) and all(close(math.sin(q) / q, 1, 0.02) for q in (0.01, 0.1, 0.3)) and close(quad(lambda q: np.sin(0.7 * q), 0, pi / 0.7), 2 / 0.7))
check("標準4 誤り1 断熱の端に逆の符号の像を置くと、∫u dx は A0 より小さい。誤り2 本物の山だけだと 1/2 に近づく", Ntot(1.0) < 1 and abs(quad(lambda q: G(q, 1e6), -1, 2e4) - 0.5) < 1e-3)
check("標準4 極限 (b) で b → 0 なら N → 0", math.erf(1e-6) < 1e-5)
check("標準4 もう一歩 ∫_0^∞ x u dx は A0b のまま（差分と積分で）", close(mom_b, 1, 5e-3) and all(close(quad(lambda q, tv=tv: q * (G(q - 1, tv) - G(q + 1, tv)), 0, 60), 1, 1e-8) for tv in (0.3, 2.0, 9.0)))

# ══ 標準5　細かい模様は、波長くらいの奥で見えなくなる ═════════════════════
lam = sp.symbols("lambda", positive=True)
u1 = sp.cos(2 * sp.pi * x / lam) * sp.exp(-2 * sp.pi * y / lam)
u3 = sp.cos(6 * sp.pi * x / lam) * sp.exp(-6 * sp.pi * y / lam)
check("標準5(1) 2つの解がラプラス方程式を満たす", zero(sp.diff(u1 + u3, x, 2) + sp.diff(u1 + u3, y, 2)))
check("標準5(1) 与えた値 0.533、0.285、0.152、0.023", shown(math.exp(-0.2 * pi), "0.533") and shown(math.exp(-0.4 * pi), "0.285") and shown(math.exp(-0.6 * pi), "0.152") and shown(math.exp(-1.2 * pi), "0.023"))
uw = lambda q, d: math.cos(2 * pi * q) * math.exp(-2 * pi * d) + math.cos(6 * pi * q) * math.exp(-6 * pi * d)  # noqa: E731
tab = {0: ["2", "-0.5", "0.0", "0.5", "-2"], 0.1: ["0.69", "0.11", "0.00", "-0.11", "-0.69"], 0.2: ["0.31", "0.12", "0.00", "-0.12", "-0.31"]}
check("標準5(1) 表の15個の値（丸める前の値から）", all(abs(uw(q, d) - float(v)) <= 0.5 * 10 ** Decimal(v).as_tuple().exponent + 1e-9 for d, vs in tab.items() for q, v in zip((0, 1 / 6, 1 / 4, 1 / 3, 1 / 2), vs)))
m_, d_ = sp.symbols("m d", positive=True)
aa = m_ * lam / (2 * sp.pi)
check("標準5(2) (1 ∓ d/a)^{±m} は、λ と d を止めて m → ∞ で e^{-2πd/λ}", sp.simplify(sp.limit((1 - d_ / aa) ** m_, m_, sp.oo) / sp.exp(-2 * sp.pi * d_ / lam)) == 1 and sp.simplify(sp.limit((1 + d_ / aa) ** (-m_), m_, sp.oo) / sp.exp(-2 * sp.pi * d_ / lam)) == 1)
r_, p_ = sp.symbols("r phi", positive=True)
lapol = lambda f: sp.simplify(sp.diff(r_ * sp.diff(f, r_), r_) / r_ + sp.diff(f, p_, 2) / r_**2)  # noqa: E731
check("標準5(2) r^{±m} cos mφ が平面のラプラス方程式を満たす", lapol(r_**m_ * sp.cos(m_ * p_)) == 0 and lapol(r_ ** (-m_) * sp.cos(m_ * p_)) == 0)
check("標準5 数値 m = 10、d = 0.1a：0.349、0.386、0.368 をはさみ、差は5%ほど", shown(0.9**10, "0.349") and shown(1.1**-10, "0.386") and shown(1 / e, "0.368") and 0.9**10 < 1 / e < 1.1**-10 and shown((1 - 0.9**10 * e) * 100, "5") and shown((1.1**-10 * e - 1) * 100, "5"))
check("標準5(3) 2π/ln100 ≈ 1.4、2π/ln10⁴ ≈ 0.68", shown(2 * pi / math.log(100), "1.4") and shown(6.28 / 4.61, "1.4") and shown(2 * pi / math.log(1e4), "0.68") and shown(2 * pi, "6.28"))
check("標準5(3) 距離を半分にすると、下限の波長も半分", close((2 * pi * 0.5 / math.log(100)) / (2 * pi / math.log(100)), 0.5))
check("標準5(4) 波長が 1/3 なら曲がりは9倍", zero(sp.diff(u3, x, 2).subs({x: 0, y: 0}) / sp.diff(u1, x, 2).subs({x: 0, y: 0}) - 9))
check("標準5 誤り1 同じ指数をかけると x = λ/6 で −0.27、正しくは +0.11", shown(-0.5 * math.exp(-0.2 * pi), "-0.27") and shown(uw(1 / 6, 0.1), "0.11"))
check("標準5 誤り3 下限 0.014d の模様は e^{-450} 倍ほど", shown(2 * pi / math.log(100) / 100, "0.014") and shown(2 * pi / 0.014, "4.5e2"))

# ══ 標準6　円の cos mφ と、球の P_l を並べる ══════════════════════════════
smp = X**4 + 2 * X**3 - X  # 見本の Φ(x)
lhs = sp.diff(smp.subs(X, sp.cos(p_)), p_, 2)
rhs = ((1 - X**2) * sp.diff(smp, X, 2) - X * sp.diff(smp, X)).subs(X, sp.cos(p_))
check("標準6(1) d²Φ/dφ² = (1−x²)Φ'' − xΦ'（見本の多項式で）", sp.simplify(lhs - rhs) == 0)


def cheb(m):
    cf = [sp.Integer(0)] * (m + 3)
    cf[m % 2] = sp.Integer(1)
    for kk in range(m % 2, m + 1, 2):
        cf[kk + 2] = sp.Rational(kk**2 - m**2, (kk + 1) * (kk + 2)) * cf[kk]
    poly = sum(ci * X**i for i, ci in enumerate(cf))
    return sp.expand(poly / poly.subs(X, 1)), cf


check("標準6(2) m = 2：a2 = −2a0、2x²−1。m = 3：a3 = −(4/3)a1、4x³−3x。cos 2φ・cos 3φ と同じ", cheb(2)[0] == 2 * X**2 - 1 and cheb(3)[0] == 4 * X**3 - 3 * X and cheb(2)[1][2] == -2 and cheb(3)[1][3] == -sp.Rational(4, 3) and all(close(cheb(m)[0].subs(X, math.cos(0.7)), math.cos(m * 0.7), 1e-9) for m in (2, 3, 4, 5)))
check("標準6(2) その多項式が (1−x²)Φ'' − xΦ' + m²Φ = 0 を満たし、P_2・P_3 はルジャンドル方程式を満たす", all(zero((1 - X**2) * sp.diff(cheb(m)[0], X, 2) - X * sp.diff(cheb(m)[0], X) + m**2 * cheb(m)[0]) for m in (2, 3)) and all(zero((1 - X**2) * sp.diff(sp.legendre(l, X), X, 2) - 2 * X * sp.diff(sp.legendre(l, X), X) + l * (l + 1) * sp.legendre(l, X)) for l in (2, 3)))
hf = sp.sqrt((1 + X) / 2)
check("標準6(3) √((1+x)/2) は m = 1/2 の式を満たす。Φ' = 1/(4Φ)、Φ'' = −1/(16Φ³)、端は1と0", sp.simplify((1 - X**2) * sp.diff(hf, X, 2) - X * sp.diff(hf, X) + hf / 4) == 0 and sp.simplify(sp.diff(hf, X) - 1 / (4 * hf)) == 0 and sp.simplify(sp.diff(hf, X, 2) + 1 / (16 * hf**3)) == 0 and hf.subs(X, 1) == 1 and hf.subs(X, -1) == 0)
check("標準6(3) 0 ≦ φ ≦ π で √((1+cosφ)/2) = cos(φ/2)", all(close(math.sqrt((1 + math.cos(q)) / 2), math.cos(q / 2), 1e-9, 1e-9) for q in np.linspace(0, pi, 41)))
fold = lambda q: math.cos(q / 2) if q <= pi else math.cos((2 * pi - q) / 2)  # noqa: E731
hh = 1e-6
check("標準6(4) φ = π の両側の傾きは −1/2 と +1/2（値は0でつながる）", close((fold(pi) - fold(pi - hh)) / hh, -0.5, 1e-5) and close((fold(pi + hh) - fold(pi)) / hh, 0.5, 1e-5) and abs(fold(pi)) < 1e-15)
check("標準6(4) 流れ −dΦ/dφ は、上で +（φ がふえる向き）、下で −：どちらも半直線へ入る", -(fold(pi) - fold(pi - hh)) > 0 > -(fold(pi + hh) - fold(pi)))
check("標準6(4) 一般の m：φ = π の傾き −m sin mπ は、m が整数のときだけ0", all(abs(m * math.sin(m * pi)) < 1e-12 for m in (1, 2, 3)) and all(abs(m * math.sin(m * pi)) > 0.1 for m in (0.5, 1.5, 2.3)))
check("標準6(4) 球の軸のまわり：sinθ·dΘ/dθ = 一定（流れ ≠ 0）の解は、軸で限りなく大きくなる", quad(lambda q: 1 / np.sin(q), pi / 2, pi - 1e-3) > 7 and quad(lambda q: 1 / np.sin(q), pi / 2, pi - 1e-3) > quad(lambda q: 1 / np.sin(q), pi / 2, pi - 1e-2) + 2)
check("標準6 数値 φ = 60°：4/8 − 3/2 = −1 = cos180°、P3(1/2) = −7/16", cheb(3)[0].subs(X, sp.Rational(1, 2)) == -1 and sp.legendre(3, sp.Rational(1, 2)) == -sp.Rational(7, 16))
check("標準6 もう一歩 ∫_0^π cos2φ cos3φ dφ = 0、x で書くと 1/√(1−x²) がかかる", sp.integrate(sp.cos(2 * p_) * sp.cos(3 * p_), (p_, 0, sp.pi)) == 0 and close(quad(lambda q: np.cos(2 * q) ** 2, 0, pi), sp.integrate((2 * X**2 - 1) ** 2 / sp.sqrt(1 - X**2), (X, -1, 1)), 1e-9))

# ══ 標準7　段の係数を、積分せずに全部求める ═════════════════════════════
cL, dP = {}, {}
for l in range(1, 12):
    pl = sp.legendre(l, X)
    dP[l] = sp.diff(pl, X).subs(X, 0)
    I = sp.integrate(pl, (X, 0, 1))
    cL[l] = sp.Rational(2 * l + 1, 2) * (I - sp.integrate(pl, (X, -1, 0)))
    if I != dP[l] / sp.Integer(l * (l + 1)):
        check(f"標準7(1) l = {l}", False)
check("標準7(1) l = 1〜11 で ∫_0^1 P_l dx = P_l'(0)/(l(l+1))、偶数の l では0", all(sp.integrate(sp.legendre(l, X), (X, 0, 1)) == dP[l] / sp.Integer(l * (l + 1)) for l in range(1, 12)) and all(cL[l] == 0 for l in (2, 4, 6, 8, 10)))
gs = sp.series(T * (1 + T**2) ** sp.Rational(-3, 2), T, 0, 11).removeO()
check("標準7(2) P_l'(0) = 1、−3/2、15/8、−35/16、315/128（直接の微分と、t(1+t²)^{-3/2} の展開）", [dP[l] for l in (1, 3, 5, 7, 9)] == [1, -sp.Rational(3, 2), sp.Rational(15, 8), -sp.Rational(35, 16), sp.Rational(315, 128)] == [gs.coeff(T, l) for l in (1, 3, 5, 7, 9)])
check("標準7(2) c_l = 3/2、−7/8、11/16、−75/128、133/256（段との積分から）", [cL[l] for l in (1, 3, 5, 7, 9)] == [sp.Rational(3, 2), -sp.Rational(7, 8), sp.Rational(11, 16), -sp.Rational(75, 128), sp.Rational(133, 256)])
terms = [Fr(int(cL[l].p), int(cL[l].q)) / 2**l for l in (1, 3, 5, 7, 9)]
check("標準7(3) 項の値 0.75000、−0.10938、0.02148、−0.00458、0.00101", all(shown(q, v) for q, v in zip(terms, ("0.75000", "-0.10938", "0.02148", "-0.00458", "0.00101"))))
s4, s5 = float(sum(terms[:4])), float(sum(terms))


def axis_direct(tv):
    """別の道：球面の値から、軸の上の値を級数を使わずに求める。重みは、球面の点までの距離から決まる（数値で確かめる）。"""
    ker = lambda q: 0.5 * (1 - tv * tv) / (1 - 2 * q * tv + tv * tv) ** 1.5  # noqa: E731
    return quad(ker, 0, 1) - quad(ker, -1, 0)


check("標準7(3) 部分和 0.6575、0.6585。級数を使わない値 0.6584 はそのあいだ", shown(s4, "0.6575") and shown(s5, "0.6585") and s4 < axis_direct(0.5) < s5 and close(axis_direct(0.5), sum(float((2 * l + 1) / (l * (l + 1)) * dP[l]) * 0.5**l for l in range(1, 12, 2)), 1e-3))
rat = [abs(cL[l + 2] / cL[l]) == sp.Rational(2 * l * l + 5 * l, 2 * l * l + 7 * l + 3) for l in (1, 3, 5, 7, 9)]
check("標準7(3) |c_{l+2}/c_l| = (2l²+5l)/(2l²+7l+3) < 1、P'_{l+2}(0) = −(l+2)/(l+1) P'_l(0)", all(rat) and all(dP[l + 2] == -sp.Rational(l + 2, l + 1) * dP[l] for l in (1, 3, 5, 7, 9)))
keep = lambda q: len([l for l in range(1, 400, 2) if q**l >= 0.001])  # noqa: E731
check("標準7(4) 残す項は 5個（l ≦ 9）と 33個（l ≦ 65）。9.97 と 65.8", keep(0.5) == 5 and keep(0.9) == 33 and shown(6.91 / 0.693, "9.97") and shown(6.91 / 0.105, "65.8") and shown(math.log(10 / 9), "0.105") and shown(math.log(2), "0.693"))
check("標準7(4) c9 ≈ 0.52 は c1 = 1.5 の約3分の1", shown(float(cL[9]), "0.52") and shown(float(cL[9] / cL[1]) * 3, "1"))
P7 = (429 * X**7 - 693 * X**5 + 315 * X**3 - 35 * X) / 16
check("標準7 数値 P7 の式、∫_0^1 P7 dx = −5/128、15倍で −75/128", zero(P7 - sp.legendre(7, X)) and sp.integrate(P7, (X, 0, 1)) == -sp.Rational(5, 128) and 15 * sp.Rational(-5, 128) == cL[7])
check("標準7 誤り1 (1+t²)^{-1/2} には偶数のべきしかない", all(sp.series((1 + T**2) ** sp.Rational(-1, 2), T, 0, 9).removeO().coeff(T, l) == 0 for l in (1, 3, 5, 7)))
check("標準7 もう一歩 上半分だけ1の関数の係数は c0 = 1/2 と c_l/2", all(sp.Rational(2 * l + 1, 2) * sp.integrate(sp.legendre(l, X), (X, 0, 1)) == (sp.Rational(1, 2) if l == 0 else cL[l] / 2) for l in range(0, 8)))

# ══ 標準8　誘電体の球は、外の場のどの形をどれだけ通すか ═════════════════════
l_, er, R, AA = sp.symbols("l epsilon_r R A", positive=True)


def solve_l(lv, ev, Rv=1.3, Av=0.7):
    """球面の2つの条件を数値の連立方程式で解く：中の倍率 α と、外の係数 B。"""
    M = np.array([[Av * Rv**lv, -(Rv ** -(lv + 1))], [ev * lv * Av * Rv ** (lv - 1), (lv + 1) * Rv ** -(lv + 2)]])
    return np.linalg.solve(M, [Av * Rv**lv, lv * Av * Rv ** (lv - 1)])


alf = lambda lv, ev: (2 * lv + 1) / (lv * ev + lv + 1)  # noqa: E731
check("標準8(1) α_l = (2l+1)/(lε+l+1)、外の係数 −l(ε−1)/(lε+l+1)·AR^{2l+1}（l = 1〜6、ε = 1, 2.5, 4, 80）",
      all(close(solve_l(lv, ev)[0], alf(lv, ev), 1e-9) and close(solve_l(lv, ev)[1], -lv * (ev - 1) / (lv * ev + lv + 1) * 0.7 * 1.3 ** (2 * lv + 1), 1e-9, 1e-9) for lv in range(1, 7) for ev in (1.0, 2.5, 4.0, 80.0)))
check("標準8(2) ε = 4：1/2、5/11 ≈ 0.455、7/16 ≈ 0.438、l → ∞ で 2/5。一般に 2/(ε+1)", [Fr(2 * j + 1, 5 * j + 1) for j in (1, 2, 3)] == [Fr(1, 2), Fr(5, 11), Fr(7, 16)] and shown(Fr(5, 11), "0.455") and shown(Fr(7, 16), "0.438") and sp.limit((2 * l_ + 1) / (l_ * er + l_ + 1), l_, sp.oo) == 2 / (er + 1) and all(alf(j + 1, 4) < alf(j, 4) and alf(j, 4) > 0.4 for j in range(1, 60)))
bq = 1.7
phi_out = lambda zz, ss: 1 / math.hypot(zz - bq, ss)  # noqa: E731
ser = lambda zz, ss: sum(math.hypot(zz, ss) ** j / bq ** (j + 1) * float(P(j, zz / math.hypot(zz, ss))) for j in range(80))  # noqa: E731
check("標準8(3) 与えた展開は点電荷のポテンシャルに等しい", close(phi_out(0.4, 0.3), ser(0.4, 0.3), 1e-9))


def inside(zz, ss, ev, Rv):
    """数値の連立方程式で決めた倍率を使って、球の中のポテンシャル（q/(4πε0) = 1）。"""
    rr = math.hypot(zz, ss)
    cth = zz / rr if rr > 0 else 1.0
    tot = 1 / bq
    for j in range(1, 60):
        tot += solve_l(j, ev, Rv, 1.0)[0] * rr**j / bq ** (j + 1) * float(P(j, cth))
    return tot


def Ez(zz, ev, Rv):
    return -(inside(zz + 1e-4, 0, ev, Rv) - inside(zz - 1e-4, 0, ev, Rv)) / 2e-4


check("標準8(3) 中心：ポテンシャルは 1/b のまま、電場は −(3/(ε+2))/b²（ε = 4 と 2.5、R = 0.5 と 1.5）", all(close(inside(0, 0, ev, Rv), 1 / bq) and close(Ez(0.0, ev, Rv), -3 / (ev + 2) / bq**2, 1e-6) for ev in (4.0, 2.5) for Rv in (0.5, 1.5)))
check("標準8(4) 中心以外では倍率が 3/(ε+2) と違う（z = b/4、ε = 4 で約 0.477）", shown(Ez(bq / 4, 4.0, 0.8) / (-1 / (bq - bq / 4) ** 2), "0.477"))
check("標準8(4) 球の中の電場は、同じ点なら R によらない（R = 0.6, 1.0, 1.6）", close(Ez(0.45, 4.0, 0.6), Ez(0.45, 4.0, 1.6), 1e-6) and close(Ez(0.45, 4.0, 1.0), Ez(0.45, 4.0, 1.6), 1e-6))
Rv, ev = 0.9, 4.0
outf = lambda zz, ss: phi_out(zz, ss) + sum(solve_l(j, ev, Rv, 1 / bq ** (j + 1))[1] / math.hypot(zz, ss) ** (j + 1) * float(P(j, zz / math.hypot(zz, ss))) for j in range(1, 60))  # noqa: E731
th0, hr = 0.8, 1e-5
pt = lambda rr: (rr * math.cos(th0), rr * math.sin(th0))  # noqa: E731
dout = (outf(*pt(Rv + 2 * hr)) - outf(*pt(Rv))) / (2 * hr)
din = (inside(*pt(Rv), ev, Rv) - inside(*pt(Rv - 2 * hr), ev, Rv)) / (2 * hr)
check("標準8(3) 点電荷と球の全体の解が、球面でポテンシャルと電束密度の法線成分をつなぐ", close(outf(*pt(Rv)), inside(*pt(Rv), ev, Rv), 1e-8) and close(dout, ev * din, 1e-3))
check("標準8 極限 ε → 1 で1倍、ε → ∞ で中は0、外は −AR^{2l+1}", all(close(solve_l(j, 1.0)[0], 1) and abs(solve_l(j, 1.0)[1]) < 1e-12 and solve_l(j, 1e9)[0] < 1e-8 and close(solve_l(j, 1e9)[1], -0.7 * 1.3 ** (2 * j + 1), 1e-8) for j in (1, 2, 3)))
check("標準8 数値 ε = 4、l = 1 の外の係数は −1/2 で、球面で 1 − 1/2 = 1/2", close(-(4 - 1) / (4 + 2), -0.5) and close(alf(1, 4), 0.5))
wr = lambda lv, ev: ev * (2 * lv + 1) / (lv + ev * (lv + 1))  # noqa: E731
be = sp.symbols("beta")
al_w = sp.solve([sp.Symbol("al") - 1 - be, sp.Symbol("al") - er * (1 - 2 * be)], (sp.Symbol("al"), be), dict=True)[0][sp.Symbol("al")]
check("標準8 誤り2 ε を外の式にかけると l = 1 で 3ε/(2ε+1)、ε = 4 で 4/3 倍", sp.simplify(al_w - 3 * er / (2 * er + 1)) == 0 and close(wr(1, 4.0), 4 / 3))
check("標準8 もう一歩 すき間（ε → 1/ε）は l = 1 で 3ε/(2ε+1) 倍（1より大きい）", sp.simplify((3 / (1 / er + 2)) - 3 * er / (2 * er + 1)) == 0 and 3 * 4 / 9 > 1)

sys.exit(0 if ok_all else 1)
