#!/usr/bin/env python3
"""問題集 第2巻「近似の技術」標準1〜10 の検算。
問題文の答え・解説の要になる途中の結果・確かめと「よくある誤り」の中の数値・図の中の数値を、
解説の式をなぞらずに確かめる。式は SymPy で、値は数値（数値積分、小さな刻みで追う計算、光を1本ずつたどる計算）で確かめる。
≈ の値は、丸める前の値を四捨五入したものと比べる（shown）。
使い方: python3 -B ja/problems/p02/checks/check_p02_hyojun.py   （各行が OK なら合格）"""
import cmath
import math
import sys
from decimal import ROUND_HALF_UP, Decimal
from fractions import Fraction as Fr

import sympy as sp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(e):
    return sp.simplify(e) == 0


def close(a, b, rel=1e-6, abs_=1e-12):
    return abs(a - b) <= max(abs_, rel * abs(b))


def shown(val, txt):
    """原稿に書いた数 txt（"0.223" や "1.2e2"）が、丸める前の値 val を、その桁で四捨五入したものになっているか。"""
    m, _, e = txt.partition("e")
    d = Decimal(repr(float(val))) / (Decimal(10) ** int(e or 0))
    return d.quantize(Decimal(m), rounding=ROUND_HALF_UP) == Decimal(m)


def simpson(f, a, b, n=2000):
    h = (b - a) / n
    s = f(a) + f(b)
    for i in range(1, n):
        s += (4 if i % 2 else 2) * f(a + i * h)
    return s * h / 3


def rk4(f, y, t0, t1, n):
    """y' = f(t, y)（y は数の組）を、小さな刻みで t0 から t1 まで追う"""
    h = (t1 - t0) / n
    t = t0
    for _ in range(n):
        k1 = f(t, y)
        k2 = f(t + h / 2, [a + h / 2 * b for a, b in zip(y, k1)])
        k3 = f(t + h / 2, [a + h / 2 * b for a, b in zip(y, k2)])
        k4 = f(t + h, [a + h * b for a, b in zip(y, k3)])
        y = [a + h / 6 * (p + 2 * q + 2 * r + s) for a, p, q, r, s in zip(y, k1, k2, k3, k4)]
        t += h
    return y


x, y, u = sp.symbols("x y u", real=True)
h, H, R, D, al, E, r, A, B, t, th, dl, eps, ka, x0, L, m, g, M, om = sp.symbols(
    "h H R D alpha E r A B t theta delta epsilon kappa x_0 L m g M omega", positive=True)
I = sp.I

# ── 標準1　大気は、どこで終わるか ─────────────────────────
G = (h / H) / (1 + h / R)
check("標準1(1) G' = (1/H)(1+h/R)^(-2)、G(0) = 0", zero(sp.diff(G, h) - (1 + h / R) ** -2 / H) and G.subs(h, 0) == 0)
check("標準1(1) (R/H)(1 − 1/(1+h/R)) = G、(1+s/R)^(-2) の原始関数 −R(1+s/R)^(-1)", zero(R / H * (1 - 1 / (1 + h / R)) - G) and zero(sp.diff(-R / (1 + h / R), h) - (1 + h / R) ** -2))
check("標準1(1) p = p₀e^(−G) が関係式を満たす", zero(sp.diff(sp.exp(-G), h) + (1 + h / R) ** -2 / H * sp.exp(-G)))
check("標準1(2) G ≈ h/H − h²/(HR)（2次まで）", zero(sp.series(G, h, 0, 3).removeO() - (h / H - h**2 / (H * R))))
Hn, Rn = 8.0, 6400.0


def pnum(hh):
    """dp/dh = −(p/H)(1+h/R)^(−2) を小さな刻みで追った p/p₀"""
    return rk4(lambda s, v: [-v[0] / Hn * (1 + s / Rn) ** -2], [1.0], 0.0, hh, 4000)[0]


rat = {hh: pnum(hh) / math.exp(-hh / Hn) for hh in (10.0, 80.0)}
check("標準1(2) 数値で追った比：10 km で 0.2%、80 km で 13% 大きい", shown(100 * (rat[10.0] - 1), "0.2") and shown(100 * (rat[80.0] - 1), "13"))
check("標準1(2) HR = 51200、100/51200 ≈ 0.0020、比 1.002、6400/51200 = 0.125、1 + 0.125 + 0.125²/2 ≈ 1.133", Hn * Rn == 51200 and shown(100 / 51200, "0.0020") and shown(1 + 100 / 51200, "1.002") and 6400 / 51200 == 0.125 and shown(1.125 + 0.125**2 / 2, "1.133"))
check("標準1(2) 1次で止めない理由：比は1より大きい（重力が弱まるほど圧力は残る）", rat[10.0] > 1 and rat[80.0] > rat[10.0])
check("標準1(3) h → ∞ で G → R/H = 800（分子と分母を h で割った形も同じ）", sp.limit(G, h, sp.oo) == R / H and zero((1 / H) / (1 / h + 1 / R) - G) and Rn / Hn == 800)
check("標準1(3) 0.434 × 800 = 347.2、本当の値でも 10^(−347)、分子は 10^(−322) 個", close(0.434 * 800, 347.2) and shown(math.log10(math.e), "0.434") and round(800 * math.log10(math.e)) == 347 and 25 - 347 == -322)
check("標準1(4) 10^322 m³ の立方体の1辺は 10^107 m ほど", round(322 / 3) == 107)
check("標準1(4) 地球と太陽の距離 1.5×10^11 m の桁は 10^11", math.floor(math.log10(1.5e11)) == 11)
Gn = lambda hh: (hh / Hn) / (1 + hh / Rn)  # noqa: E731
check("標準1(4) G はいつも 800 より小さい（どんなに遠くても平均の数は下がりきらない）", all(Gn(10.0**k) < 800 for k in range(1, 12)))
check("標準1 図1 h = R で G = 400（800 の半分）", Gn(Rn) == 400)
check("標準1 確かめ 極限 R → ∞ で G → h/H", sp.limit(G, R, sp.oo) == h / H)
check("標準1 確かめ 80 km：10/1.0125 ≈ 9.877、展開 9.875、違い 0.002 ほど", shown(Gn(80), "9.877") and 10 - 0.125 == 9.875 and shown(Gn(80) - 9.875, "0.002") and close(10 / 1.0125, Gn(80)))
kw = lambda hh: hh / Hn * (1 + hh / Rn) ** -2  # noqa: E731
check("標準1 誤り1 k(h)h を指数に入れると 80 km で 28% 大きい、遠くで指数が 0 に戻る", shown(100 * (math.exp(80 / Hn - kw(80)) - 1), "28") and kw(1e12) < 1e-4)
check("標準1 誤り2 1次で止めると、違いは 0%", zero((h / H) - sp.series(G, h, 0, 2).removeO()))
check("標準1 誤り3 e^(−800) は 10^(−800) よりずっと大きい", -800 * math.log10(math.e) > -800)

# ── 標準2　左右の傾きが違う谷 ───────────────────────────
U = D * (1 - sp.exp(-al * y)) ** 2
check("標準2(1) U ≈ Dα²y² − Dα³y³、ばね定数 2Dα²", zero(sp.series(U, y, 0, 4).removeO() - (D * al**2 * y**2 - D * al**3 * y**3)) and zero(sp.diff(U, y, 2).subs(y, 0) - 2 * D * al**2))
check("標準2(1) 1 − e^(−u) ≈ u − u²/2 + u³/6", zero(sp.series(1 - sp.exp(-u), u, 0, 4).removeO() - (u - u**2 / 2 + u**3 / 6)))
U1 = lambda q: (1 - math.exp(-q)) ** 2  # noqa: E731
tab = {-0.5: "0.42", 0.5: "0.155", 1: "0.40", 2: "0.75", 3: "0.90"}
check("標準2(2) 表：本当の値を丸めて 0.42、0.155、0.40、0.75、0.90", all(shown(U1(k), v) for k, v in tab.items()) and U1(0) == 0)
giv = {-0.5: (1 - 1.65) ** 2, 0.5: (1 - 1 / 1.65) ** 2, 1: (1 - 1 / 2.72) ** 2, 2: (1 - 1 / 7.39) ** 2, 3: (1 - 1 / 20.1) ** 2}
check("標準2(2) 与えた値で計算しても同じ表になる", all(shown(giv[k], v) for k, v in tab.items()))
check("標準2(2) 与えた値 1.65、2.72、7.39、20.1 と、表の 0.606、0.368、0.135、0.0498", all(shown(math.exp(a), b) for a, b in ((0.5, "1.65"), (1, "2.72"), (2, "7.39"), (3, "20.1"))) and shown(1 / 1.65, "0.606") and shown(1 / 2.72, "0.368") and shown(1 / 7.39, "0.135") and shown(1 / 20.1, "0.0498"))
check("標準2(2) y → ∞ で U → D、y → −∞ で限りなく大きい、放物線は ±1/2 で 0.25D", sp.limit((1 - sp.exp(-u)) ** 2, u, sp.oo) == 1 and sp.limit((1 - sp.exp(-u)) ** 2, u, -sp.oo) == sp.oo and 0.5**2 == 0.25)


def turning(f, e, a, b):
    """f(u) = e の解を、区間 [a, b] の2分法で求める（解説の対数の式は使わない）"""
    fa = f(a) - e
    for _ in range(200):
        c0 = (a + b) / 2
        if (f(c0) - e) * fa > 0:
            a = c0
        else:
            b = c0
    return (a + b) / 2


y2 = turning(U1, 0.36, 0.0, 5.0)
y1 = turning(U1, 0.36, -5.0, 0.0)
check("標準2(3) E = 0.36D の折り返し点（2分法）0.916/α、−0.470/α、中点 0.223/α", shown(y2, "0.916") and shown(y1, "-0.470") and shown((y1 + y2) / 2, "0.223") and close((0.916 - 0.470) / 2, 0.223))
check("標準2(3) y₂ = −ln(1−√(E/D))/α、y₁ = −ln(1+√(E/D))/α、中点 −ln(1−E/D)/(2α)（2分法と一致）", all(close(turning(U1, q, 0.0, 9.0), -math.log(1 - math.sqrt(q))) and close(turning(U1, q, -5.0, 0.0), -math.log(1 + math.sqrt(q))) and close((turning(U1, q, 0.0, 9.0) + turning(U1, q, -5.0, 0.0)) / 2, -math.log(1 - q) / 2) for q in (0.05, 0.36, 0.7)))
q_ = sp.symbols("q", positive=True)
check("標準2(3) 小さい E で中点 ≈ E/(2αD)", sp.limit(-sp.log(1 - q_) / 2 / q_, q_, 0) == sp.Rational(1, 2))
check("標準2(3) 与えた ln 0.4 ≈ −0.916、ln 1.6 ≈ 0.470", shown(math.log(0.4), "-0.916") and shown(math.log(1.6), "0.470"))
U3 = lambda q: q * q * (1 - q)  # noqa: E731
e_ = 1e-3
v2, v1 = turning(U3, e_**2, 0.0, 0.5), turning(U3, e_**2, -0.5, 0.0)
check("標準2(4) u²(1−u) = ε² の解は ±ε + ε²/2（数値、ε = 0.001）、中点 ε²/2", close(v2, e_ + e_**2 / 2, 1e-5) and close(v1, -e_ + e_**2 / 2, 1e-5) and close((v1 + v2) / 2, e_**2 / 2, 1e-3))
check("標準2(4) (1−u)^(−1/2) ≈ 1 + u/2", zero(sp.series((1 - u) ** sp.Rational(-1, 2), u, 0, 2).removeO() - (1 + u / 2)))
check("標準2(4) 放物線なら中点は 0", close(turning(lambda q: q * q, 0.36, 0.0, 5.0) + turning(lambda q: q * q, 0.36, -5.0, 0.0), 0, abs_=1e-9))
check("標準2(4) E → D で y₂ → ∞", sp.limit(-sp.log(1 - q_), q_, 1, "-") == sp.oo)
check("標準2 確かめ E = 0.01D：0.00503/α と 0.005/α、E = 0.36D の1次の式 0.18/α", shown(-math.log(0.99) / 2, "0.00503") and 0.01 / 2 == 0.005 and 0.36 / 2 == 0.18)
check("標準2 誤り1 1次で止めて2乗すると u² だけ（3次の項が消え、左右対称）", sp.expand(u**2).coeff(u, 3) == 0)
check("標準2 誤り3 0.916 > 0.6 > 0.470", 0.916 > 0.6 > 0.470 and close(math.sqrt(0.36), 0.6))
# もう一歩：時間で平均した位置（小さい E）。u'' = −dU/du を1往復追い、時間の平均をとる
qE = 1e-3


def mean_pos(q):
    st = [turning(U1, q, 0.0, 5.0), 0.0, 0.0]  # u, u', ∫u dt（質量1、D = 1）
    f = lambda s, v: [v[1], -2 * (1 - math.exp(-v[0])) * math.exp(-v[0]), v[0]]  # noqa: E731
    dt, tt = 1e-3, 0.0
    while True:  # 半往復（u' が負から正に変わるまで）
        nx = rk4(f, st, 0.0, dt, 1)
        if tt > dt and nx[1] >= 0:
            fr = -st[1] / (nx[1] - st[1])
            return (st[2] + fr * (nx[2] - st[2])) / (tt + fr * dt)
        st, tt = nx, tt + dt


check("標準2 もう一歩 時間の平均 ≈ 3E/(4αD)（中点の1.5倍）", close(mean_pos(qE), 0.75 * qE, 0.01))

# ── 標準3　地球に巻いたひも ─────────────────────────────
R3 = 6.4e6
check("標準3(1) δ/(2π) ≈ 0.16 m、R によらない", shown(1 / (2 * math.pi), "0.16") and zero(sp.solve(sp.Eq(2 * sp.pi * (R + x), 2 * sp.pi * R + dl), x)[0] - dl / (2 * sp.pi)))


def solve_theta(d, Rr=R3):
    """2R(tanθ − θ) = δ を2分法で解く（差が小さいので多倍長で）"""
    import mpmath as mp
    mp.mp.dps = 40
    lo, hi = mp.mpf("1e-9"), mp.mpf("0.5")
    for _ in range(200):
        c0 = (lo + hi) / 2
        if 2 * Rr * (mp.tan(c0) - c0) > d:
            hi = c0
        else:
            lo = c0
    return lo, Rr * (1 / mp.cos(lo) - 1)


th1, h1 = solve_theta(1)
th8, h8 = solve_theta(8)
thm, hm = solve_theta(Fr(1, 1000).numerator / 1000)
# 図形から直接：円周上の点 A での接線が、中心の真上を通る直線と交わる点までの長さ
a0 = 0.3
Ax, Ay = math.sin(a0), math.cos(a0)
py = Ay + Ax * math.tan(a0)  # A から接線の向き (−cos, sin) に進んで x = 0 になる高さ
check("標準3(2) AP = R tanθ、OP = R/cosθ（座標で確かめ、θ = 0.3）", close(math.hypot(Ax, py - Ay), math.tan(a0)) and close(py, 1 / math.cos(a0)))
check("標準3(2) 2πR − 2Rθ + 2R tanθ = 2πR + δ ⇔ 2R(tanθ − θ) = δ", zero((2 * sp.pi * R - 2 * R * th + 2 * R * sp.tan(th)) - 2 * sp.pi * R - 2 * R * (sp.tan(th) - th)))
check("標準3(3) tanθ ≈ θ + θ³/3、1/cosθ − 1 ≈ θ²/2", zero(sp.series(sp.tan(th), th, 0, 5).removeO() - th - th**3 / 3) and zero(sp.series(1 / sp.cos(th) - 1, th, 0, 4).removeO() - th**2 / 2))
hf = R / 2 * (3 * dl / (2 * R)) ** sp.Rational(2, 3)
check("標準3(3) h = (1/2)(9Rδ²/4)^(1/3)", zero(sp.simplify(hf**3 - (sp.Rational(1, 8) * 9 * R * dl**2 / 4))))
check("標準3(3) 9R/4 = 1.44×10⁷、243³ ≈ 1.43×10⁷、243/2 ≈ 1.2×10²", close(9 * R3 / 4, 1.44e7) and shown(243**3, "1.43e7") and shown(243 / 2, "1.2e2"))
check("標準3(3) 正確に解いた h ≈ 1.2×10² m、θ ≈ 6.2×10⁻³、Rθ は約 39 km（√(2hR) でも）", shown(h1, "1.2e2") and shown(th1, "6.2e-3") and shown(float(R3 * th1) / 1e3, "39") and shown(math.sqrt(243 * 6.4e6), "3.9e4"))
check("標準3(3) √(243/(6.4×10⁶)) = √(38×10⁻⁶) ≈ 6.2×10⁻³", shown(243 / 6.4e6, "38e-6") and shown(math.sqrt(243 / 6.4e6), "6.2e-3") and shown(math.sqrt(38e-6), "6.2e-3"))
check("標準3(3) 捨てた項は θ² ≈ 4×10⁻⁵ 倍の程度（h の式のずれは 10⁻⁴ より小さい）", shown(float(th1) ** 2, "4e-5") and abs(float(h1) / (0.5 * (9 * R3 / 4) ** (1 / 3)) - 1) < 1e-4)
check("標準3(4) δ を8倍で h は4倍、δ = 1 mm で 1.2 m（正確に解いて）", close(float(h8 / h1), 4, 1e-3) and shown(hm, "1.2") and close(float(hm / h1), 1e-2, 1e-3))
check("標準3 確かめ 6.2³ ≈ 238、(2/3)·6.4×10⁶·238×10⁻⁹ ≈ 1.0 m", shown(6.2**3, "238") and shown(2 / 3 * 6.4e6 * 238e-9, "1.0"))
tb = 1 / (2 * R3)
check("標準3 誤り1 2R tanθ = δ なら θ ≈ 7.8×10⁻⁸、h ≈ 2×10⁻⁸ m", shown(tb, "7.8e-8") and shown(R3 * tb**2 / 2, "2e-8"))
check("標準3 誤り3 比例なら 1 mm で 0.12 m（本当の10分の1）", shown(float(h1) / 1000, "0.12"))

# ── 標準4　球面の鏡 ─────────────────────────────────


def mirror(yy, RR):
    """光を1本たどる。中心 O を原点、鏡は x > 0 側。反射の法則は矢印の計算（法線成分を逆にする）。
    返す値：O から Q までの距離、F（x = R/2）を通る面での軸からの距離"""
    px, pyy = math.sqrt(RR * RR - yy * yy), yy
    nx, ny = px / RR, pyy / RR
    dx, dy = 1.0 - 2 * nx * nx, -2 * nx * ny
    s = -pyy / dy
    sf = (RR / 2 - px) / dx
    return px + s * dx, abs(pyy + sf * dy)


oq, w0 = mirror(0.10, 2.0)
tt0 = math.asin(0.05)
check("標準4(1) OQ = R/(2cosθ)（光をたどった値と一致）", close(oq, 2.0 / (2 * math.cos(tt0))) and close(mirror(0.9, 2.0)[0], 1 / math.cos(math.asin(0.45))))
yp_ = sp.symbols("y_p", positive=True)
MQ = R - R / (2 * sp.sqrt(1 - yp_**2 / R**2))
check("標準4(2) MQ ≈ R/2 − y²/(4R)", zero(sp.series(MQ, yp_, 0, 4).removeO() - (R / 2 - yp_**2 / (4 * R))))
wex = (R / 2 - MQ) * sp.tan(2 * sp.asin(yp_ / R))
check("標準4(3) w のいちばん低い次数は y³/(2R²)", zero(sp.limit(wex.subs(R, 1) / yp_**3, yp_, 0) - sp.Rational(1, 2)))
check("標準4(3) FQ ≈ 1.25 mm、w ≈ 0.125 mm（式）", close(0.1**2 / 8, 1.25e-3) and close(0.1**3 / 8, 1.25e-4))
check("標準4 確かめ 近似なしで FQ = 1.252 mm、w = 0.126 mm（光をたどって）", shown((oq - 1) * 1e3, "1.252") and shown(w0 * 1e3, "0.126") and 0.10 / 2.0 == 0.05)
check("標準4(4) w = 8.0×10⁻⁶ m で a³ = 64×10⁻⁶、a = 4.0 cm（光をたどっても 8.0 μm）", close(2 * 4 * 8e-6, 64e-6) and close(64e-6 ** (1 / 3), 0.04) and shown(mirror(0.04, 2.0)[1] * 1e6, "8.0"))
check("標準4(4) a を半分で w は 1/8、光の量は 1/4", close(mirror(0.05, 2.0)[1] / w0, 1 / 8, 0.01) and Fr(1, 2) ** 2 == Fr(1, 4) and Fr(1, 2) ** 3 == Fr(1, 8))
check("標準4 確かめ 極限 y → 0 で FQ、w → 0（MF = R/2）", mirror(1e-4, 2.0)[1] < 1e-12 and close(mirror(1e-4, 2.0)[0], 1.0, 1e-8))
check("標準4 誤り2 角を θ とすると w は半分、a ≈ 5.0 cm", shown((4 * 4 * 8e-6) ** (1 / 3) * 100, "5.0"))
check("標準4 もう一歩 放物線 y²/(2R) と円の違いは y⁴/(8R³) ≈ 1.6 μm", zero(sp.series(R - sp.sqrt(R**2 - yp_**2), yp_, 0, 6).removeO() - yp_**2 / (2 * R) - yp_**4 / (8 * R**3)) and shown(0.1**4 / 64 * 1e6, "1.6") and shown((2 - math.sqrt(4 - 0.01) - 0.01 / 4) * 1e6, "1.6"))

# ── 標準5　転がる車輪 ────────────────────────────────
ph = sp.symbols("phi", positive=True)
z5 = ph + I - I * sp.exp(-I * ph)  # R = 1
check("標準5(1) 実部 φ − sinφ、虚部 1 − cosφ、φ = 0 で原点", zero(sp.expand_complex(z5) - (ph - sp.sin(ph)) - I * (1 - sp.cos(ph))) and z5.subs(ph, 0) == 0)
# 回転だけで確かめる：中心のまわりに時計回りに φ 回すと、真下の点は (−sinφ, −cosφ) へ
check("標準5(1) 中心 (φ, 1) から見て、真下を時計回りに φ 回した点（座標の回転で）", all(close((q + math.cos(-math.pi / 2 - q)), q - math.sin(q), abs_=1e-12) and close(1 + math.sin(-math.pi / 2 - q), 1 - math.cos(q), abs_=1e-12) for q in (0.4, 2.2, 4.0)))
Zc = lambda q: complex(q - math.sin(q), 1 - math.cos(q))  # noqa: E731
dZ = lambda q: (Zc(q + 1e-6) - Zc(q - 1e-6)) / 2e-6  # noqa: E731
check("標準5(2) |dz/dt| = 2V sin(φ/2)、偏角 π/2 − φ/2（差分で）", all(close(abs(dZ(q)), 2 * math.sin(q / 2), 1e-6) and close(cmath.phase(dZ(q)), math.pi / 2 - q / 2, 1e-6, 1e-6) for q in (0.3, 1.0, 2.5, 4.0, 5.9)))
check("標準5(2) 1 − e^(−iφ) = 2i sin(φ/2) e^(−iφ/2)", zero(sp.expand_complex(1 - sp.exp(-I * ph) - 2 * I * sp.sin(ph / 2) * sp.exp(-I * ph / 2)).rewrite(sp.exp)))
check("標準5(2) 速さは φ = 0, 2π で 0、φ = π で 2V（いちばん大きい）", abs(dZ(0.0)) < 1e-6 and abs(dZ(2 * math.pi)) < 1e-6 and close(abs(dZ(math.pi)), 2, 1e-6))
nseg = 20000
poly = sum(abs(Zc(2 * math.pi * (k + 1) / nseg) - Zc(2 * math.pi * k / nseg)) for k in range(nseg))
check("標準5(3) 道のり 8R（折れ線の長さで）、中心の 4/π ≈ 1.27 倍", close(poly, 8, 1e-6) and shown(8 / (2 * math.pi), "1.27"))
check("標準5(4) 実部 ≈ φ³/6、虚部 ≈ φ²/2", zero(sp.series(ph - sp.sin(ph), ph, 0, 5).removeO() - ph**3 / 6) and zero(sp.series(1 - sp.cos(ph), ph, 0, 4).removeO() - ph**2 / 2))
check("標準5(4) R = 300 mm、φ = ±0.1 で ±0.05 mm と 1.5 mm（展開と、正確な値）", close(300 * 0.001 / 6, 0.05) and close(300 * 0.01 / 2, 1.5) and shown(300 * Zc(0.1).real, "0.05") and shown(300 * Zc(-0.1).real, "-0.05") and shown(300 * Zc(-0.1).imag, "1.5"))
check("標準5(4) φ = 0 で d²z/dφ² = i（加速度 iV²/R、上向き）", sp.diff(z5, ph, 2).subs(ph, 0) == I)
check("標準5(4) φ = π/2, π, 2π の点：(π/2 − 1) + i、π + 2i、2π", close(Zc(math.pi / 2), complex(math.pi / 2 - 1, 1), 1e-12) and close(Zc(math.pi), complex(math.pi, 2), 1e-12) and close(Zc(2 * math.pi), complex(2 * math.pi, 0), 1e-12))
check("標準5 図2 φ = π/2, 3π/2 での速さ √2 V", close(abs(dZ(math.pi / 2)), math.sqrt(2), 1e-6) and close(abs(dZ(3 * math.pi / 2)), math.sqrt(2), 1e-6))
check("標準5 確かめ 7.45R < 8R < 10.28R", shown(2 * math.sqrt(math.pi**2 + 4), "7.45") and shown(2 * math.pi + 4, "10.28") and 7.45 < 8 < 10.28)
check("標準5 誤り1 逆回りなら φ = 0 で速さ 2V", abs(1 + cmath.exp(0j)) == 2)
check("標準5 誤り3 dt = (R/V)dφ を忘れると 8V", close(simpson(lambda q: 2 * math.sin(q / 2), 0, 2 * math.pi), 8, 1e-9))

# ── 標準6　重ねたガラス ───────────────────────────────


def slab(faces, n_it=200000, tol=1e-15):
    """面を faces（それぞれのはね返る割合）だけ並べ、光を区間ごとに右向き・左向きに分けて、出きるまで1歩ずつ進める。通った割合と戻った割合を返す"""
    n = len(faces)
    right, left = [0.0] * (n + 1), [0.0] * (n + 1)
    right[0] = 1.0
    out_t = out_r = 0.0
    for _ in range(n_it):
        nr, nl = [0.0] * (n + 1), [0.0] * (n + 1)
        for i in range(n + 1):
            if right[i]:
                nr[i + 1] += right[i] * (1 - faces[i])
                nl[i] += right[i] * faces[i]
            if left[i]:
                nl[i - 1] += left[i] * (1 - faces[i - 1])
                nr[i] += left[i] * faces[i - 1]
        out_t += nr[n]
        out_r += nl[0]
        nr[n] = nl[0] = 0.0
        right, left = nr, nl
        if sum(right) + sum(left) < tol:
            break
    return out_t, out_r


t1, r1 = slab([0.04] * 2)
check("標準6(1) 1枚 (1−r)/(1+r) ≈ 0.923（はね返りを1歩ずつ追って）", close(t1, 0.96 / 1.04, 1e-10) and shown(t1, "0.923"))
check("標準6(1) 等比級数の和 (1−r)²/(1−r²) = (1−r)/(1+r)", zero((1 - r) ** 2 / (1 - r**2) - (1 - r) / (1 + r)))
AA, BB = sp.symbols("A_ B_", positive=True)
CC = AA * BB / (1 - (1 - AA) * (1 - BB))
check("標準6(2) C = AB/(A+B−AB)、1/C − 1 = (1/A−1) + (1/B−1)", zero(CC - AA * BB / (AA + BB - AA * BB)) and zero(1 / CC - 1 - (1 / AA - 1) - (1 / BB - 1)))
check("標準6(2) 違う2つ（はね返り 0.3 と 0.6）を追って C が合う", close(slab([0.3, 0.6])[0], float(CC.subs({AA: 0.7, BB: 0.4})), 1e-10))
CN = lambda N, q=0.04: (1 - q) / (1 + (2 * N - 1) * q)  # noqa: E731
check("標準6(3) 面 2N 枚を追った値と (1−r)/(1+(2N−1)r) が一致（N = 2, 10, 100）", all(close(slab([0.04] * (2 * N))[0], CN(N), 1e-8) for N in (2, 10, 100)))
check("標準6(3) 0.96/1.12 ≈ 0.857、0.96/1.76 ≈ 0.545、0.96/8.96 ≈ 0.107", shown(CN(2), "0.857") and shown(CN(10), "0.545") and shown(CN(100), "0.107") and close(1 + 3 * 0.04, 1.12) and close(1 + 19 * 0.04, 1.76) and close(1 + 199 * 0.04, 8.96))
check("標準6(4) 1枚ごとに同じ割合なら、100枚で約 1/3000（e^8 ≈ 3.0×10³、本当の値も）", shown(math.exp(8), "3.0e3") and shown((1.04 / 0.96) ** 100, "3.0e3") and shown(100 * math.log(0.96 / 1.04), "-8.0"))
check("標準6(4) 0.107 はその約300倍", close(CN(100) * 3000, 300, 0.1))
check("標準6(4) N が大きいと C_N ≈ (1−r)/(2rN)、2倍で半分", close(CN(10**6) * 10**6, 0.96 / 0.08, 1e-4) and close(CN(2 * 10**5) / CN(10**5), 0.5, 1e-4))
check("標準6 確かめ r → 0 で 1、N → ∞ で 0、N = 2 で 6/7", CN(5, 0.0) == 1 and CN(10**9) < 1e-7 and 1 / (1 + Fr(1, 12) + Fr(1, 12)) == Fr(6, 7) and Fr(96, 104) == Fr(12, 13) and shown(6 / 7, "0.857"))
check("標準6 別の確かめ 戻る光 2r/(1+r)、和が 1", close(r1, 0.08 / 1.04, 1e-10) and close(t1 + r1, 1, 1e-10) and zero(r + r * (1 - r) / (1 + r) - 2 * r / (1 + r)))
check("標準6 誤り1 (1−r)² = 0.922（0.923 とほとんど同じ）", shown(0.96**2, "0.922"))
check("標準6 誤り2 A = B = 1/2 で AB = 1/4、正しくは 1/3", CC.subs({AA: sp.Rational(1, 2), BB: sp.Rational(1, 2)}) == sp.Rational(1, 3))
check("標準6 誤り3 1/C を2倍すると約 0.46、r = 0 で 1/N", shown(0.96 / 1.04 / 2, "0.46"))

# ── 標準7　直角に少しずつ ──────────────────────────────


def walk(theta, n):
    """直角に左へ、矢印の長さの θ/n 倍だけ進むことを n 回（座標で）。絶対値と、回った角の合計を返す"""
    px, pyy, ang = 1.0, 0.0, 0.0
    pts = [(px, pyy)]
    for _ in range(n):
        qx, qy = px - pyy * theta / n, pyy + px * theta / n  # (−y, x) は左へ90°回した矢印
        ang += math.atan2(px * qy - pyy * qx, px * qx + pyy * qy)
        px, pyy = qx, qy
        pts.append((px, pyy))
    return math.hypot(px, pyy), ang, pts


z4, a4, p4 = walk(2.0, 4)
check("標準7(1) z₁〜z₄ = 1+0.5i、0.75+i、0.25+1.375i、−0.4375+1.5i", p4[1:] == [(1.0, 0.5), (0.75, 1.0), (0.25, 1.375), (-0.4375, 1.5)])
check("標準7(1) |z₄| = 1.5625 ≈ 1.56、偏角 ≈ 1.85（与えた 0.4636 の4倍も）", close(z4, 1.5625) and shown(z4, "1.56") and shown(a4, "1.85") and shown(4 * 0.4636, "1.85") and shown(math.atan(0.5), "0.4636"))
check("標準7(1) cos 2 ≈ −0.416、sin 2 ≈ 0.909", shown(math.cos(2), "-0.416") and shown(math.sin(2), "0.909"))
check("標準7(2) 0 ≤ ln(1+x) ≤ x", all(0 <= math.log1p(q) <= q for q in (0, 1e-6, 0.1, 1, 7, 100)))
check("標準7(2) 0 ≤ ln|z_n| ≤ θ²/(2n)（いろいろな θ、n）", all(0 <= math.log(walk(T, n)[0]) <= T * T / (2 * n) for T in (0.5, 2.0, 6.0) for n in (1, 3, 10, 200)))
check("標準7(2) n → ∞ で (1+iθ/n)^n → e^(iθ)", abs((1 + 2j / 10**7) ** (10**7) - cmath.exp(2j)) < 1e-6 and sp.limit(sp.atan(u) / u, u, 0) == 1)
zc, ac, _ = walk(2 * math.pi, 100)
check("標準7(3) 4π²/200 ≈ 0.197、|z| ≈ 1.22（1歩ずつ進めた値も、展開の和も）", shown(4 * math.pi**2 / 200, "0.197") and shown(4 * 9.87 / 200, "0.197") and shown(zc, "1.22") and shown(1 + 0.197 + 0.0194 + 0.0013, "1.22") and shown(0.197**2 / 2, "0.0194") and shown(0.197**3 / 6, "0.0013") and shown(100 * (zc - 1), "22"))
check("標準7(3) 39.48/0.02 = 1974、n = 2000 でずれは約 1%", close(4 * 9.87, 39.48) and close(39.48 / 0.02, 1974) and shown(100 * (walk(2 * math.pi, 2000)[0] - 1), "1.0") and shown(1974, "2.0e3"))
check("標準7(3) arctan h ≈ h − h³/3", zero(sp.series(sp.atan(u), u, 0, 5).removeO() - (u - u**3 / 3)))
check("標準7(3) 偏角のずれ θ³/(3n²) ≈ 0.0083、約 0.5°（1歩ずつ進めた値と1%以内）", shown((2 * math.pi) ** 3 / 30000, "0.0083") and shown(math.degrees(2 * math.pi - ac), "0.5") and close(2 * math.pi - ac, (2 * math.pi) ** 3 / 30000, 0.01))
d1, d2 = walk(2 * math.pi, 2000), walk(2 * math.pi, 4000)
check("標準7(3) n を2倍で、距離のずれは 1/2、偏角のずれは 1/4", close((d2[0] - 1) / (d1[0] - 1), 0.5, 0.01) and close((2 * math.pi - d2[1]) / (2 * math.pi - d1[1]), 0.25, 0.01))
check("標準7(3) √(1+h²) ≈ 1 + h²/2", zero(sp.series(sp.sqrt(1 + u**2), u, 0, 4).removeO() - (1 + u**2 / 2)))
check("標準7 確かめ 0.4375² + 1.5² ≈ 2.441、1.5625² ≈ 2.441", shown(0.4375**2 + 1.5**2, "2.441") and shown(1.5625**2, "2.441"))
nn = sp.symbols("n", positive=True)
check("標準7 別の確かめ 二項定理の3つ目の項 (1 − 1/n)(iθ)²/2", zero(nn * (nn - 1) / 2 * (I * th / nn) ** 2 - (1 - 1 / nn) * (I * th) ** 2 / 2))
check("標準7 誤り1 √1.25 ≈ 1.12", shown(math.sqrt(1.25), "1.12"))
check("標準7 誤り2 いつも 0.5i を足すと 1 + 2i", 1 + 4 * 0.5j == 1 + 2j)
check("標準7 誤り3 arctan(1.5/(−0.4375)) ≈ −1.29、π を足すと 1.85", shown(math.atan(1.5 / -0.4375), "-1.29") and shown(math.atan(1.5 / -0.4375) + math.pi, "1.85"))

# ── 標準8　等間隔にずらす ──────────────────────────────


def S(n, j, wt):
    return sum(cmath.exp(1j * j * (wt + 2 * math.pi * k / n)) for k in range(n))


ts = [0.0, 0.37, 1.1, 2.9, 5.3]
check("標準8(1) S_j は n が j を割り切るとき n e^(ijωt)、ほかは 0（n = 2〜7、j = 1〜11）", all(abs(S(n, j, q) - (n * cmath.exp(1j * j * q) if j % n == 0 else 0)) < 1e-9 for n in range(2, 8) for j in range(1, 12) for q in ts))
Mv, Av, Bv, ov = 0.5, 0.04, 0.011, 300.0


def xk(n, k, tt):
    p = ov * tt + 2 * math.pi * k / n
    return Av * math.cos(p) + Bv * math.cos(2 * p)


def body_force(n, tt, d=1e-6):
    """位置の差分から加速度を出し、作用反作用で本体が受ける力 −MΣx'' を返す"""
    return -Mv * sum((xk(n, k, tt + d) - 2 * xk(n, k, tt) + xk(n, k, tt - d)) / d**2 for k in range(n))


sc = 8 * Mv * Bv * ov**2
check("標準8(2) n = 2 で 8MBω²cos2ωt、n = 3 で 0（位置の差分から）", all(abs(body_force(2, q / ov) - sc * math.cos(2 * q)) < 1e-3 * sc for q in ts) and all(abs(body_force(3, q / ov)) < 1e-3 * sc for q in ts))
KE = lambda n, wt: sum(0.5 * Mv * (Av * ov * math.sin(wt + 2 * math.pi * k / n)) ** 2 for k in range(n))  # noqa: E731
K0 = Mv * Av**2 * ov**2
check("標準8(3) n ≥ 3 で nMA²ω²/4、n = 2 で MA²ω²sin²ωt（0 と MA²ω² のあいだ）", all(close(KE(n, q), n * K0 / 4, 1e-9) for n in (3, 4, 5, 6) for q in ts) and all(close(KE(2, q), K0 * math.sin(q) ** 2, 1e-9, 1e-9) for q in ts))
check("標準8(3) sin²φ = (1 − cos2φ)/2", zero(sp.expand_trig(sp.sin(ph) ** 2 - (1 - sp.cos(2 * ph)) / 2)))
cd = lambda d: math.cos(math.radians(d))  # noqa: E731
check("標準8 確かめ t = 0：1 − 1/2 − 1/2 = 0、2倍の角でも同じ3つの値", close(cd(0) + cd(120) + cd(240), 0, abs_=1e-12) and close(cd(0) + cd(240) + cd(480), 0, abs_=1e-12) and close(cd(480), -0.5) and close(cd(240), -0.5))
check("標準8 確かめ n = 2：(A+4B) + (−A+4B) = 8B、位置は A+B と −A+B", close((Av + 4 * Bv) + (-Av + 4 * Bv), 8 * Bv) and close(xk(2, 0, 0), Av + Bv) and close(xk(2, 1, 0), -Av + Bv))
check("標準8 誤り2 4を忘れると 2MBω²（正しい力の 1/4）", close(2 * Mv * Bv * ov**2 / sc, 0.25))
check("標準8 もう一歩 3倍の速さの成分は 3本で残り、4本で消える", abs(S(3, 3, 0.4)) > 2.9 and abs(S(4, 3, 0.4)) < 1e-9)

# ── 標準9　すべり落ちるロープ ─────────────────────────────
X9 = x0 * sp.cosh(ka * t)
check("標準9(1) U = −(mg/(2L))x² の −dU/dx = (mg/L)x、保存則から x'² = κ²(x² − x₀²)", zero(-sp.diff(-m * g / (2 * L) * x**2, x) - m * g / L * x) and zero((sp.diff(X9, t) ** 2 - ka**2 * (X9**2 - x0**2)).rewrite(sp.exp)))
P9, Q9 = sp.diff(X9, t) + ka * X9, sp.diff(X9, t) - ka * X9
check("標準9(2) p = κx₀e^(κt)、q = −κx₀e^(−κt)、x = (p−q)/(2κ)、x(0) = x₀、x'(0) = 0", zero((P9 - ka * x0 * sp.exp(ka * t)).rewrite(sp.exp)) and zero((Q9 + ka * x0 * sp.exp(-ka * t)).rewrite(sp.exp)) and zero((P9 - Q9) / (2 * ka) - X9) and X9.subs(t, 0) == x0 and sp.diff(X9, t).subs(t, 0) == 0)
Lr, gr = 2.45, 9.8


def fall(ratio):
    """運動方程式 m x'' = (m/L) x g を小さな刻みで追い、x = L になる時刻と速さを返す"""
    st, tt, dt = [Lr * ratio, 0.0], 0.0, 1e-3
    f = lambda s, v: [v[1], gr / Lr * v[0]]  # noqa: E731
    while True:
        nx = rk4(f, st, 0.0, dt, 1)
        if nx[0] >= Lr:
            fr = (Lr - st[0]) / (nx[0] - st[0])
            return tt + fr * dt, st[1] + fr * (nx[1] - st[1])
        st, tt = nx, tt + dt


T1, V1 = fall(0.1)
T4, _ = fall(1e-4)
Tf = lambda q: math.log(1 / q + math.sqrt(1 / q**2 - 1)) / 2.0  # noqa: E731
check("標準9(3) κ = 2.0 /s、T の式が運動を追った時刻と一致", close(math.sqrt(gr / Lr), 2.0) and close(T1, Tf(0.1), 1e-5) and close(T4, Tf(1e-4), 1e-5))
check("標準9(3) x₀ = L/10 で約 1.5 s、x₀ = L/10⁴ で約 5.0 s（追った時刻と、近似の式）", shown(T1, "1.5") and shown(T4, "5.0") and shown((0.693 + 2.303) / 2, "1.5") and shown((0.693 + 4 * 2.303) / 2, "5.0"))
check("標準9(3) ln 20 ≈ 2.996、ln(2×10⁴) ≈ 9.905（与えた ln 2、ln 10 から）", shown(0.693 + 2.303, "2.996") and shown(0.693 + 4 * 2.303, "9.905") and shown(math.log(2), "0.693") and shown(math.log(10), "2.303"))
check("標準9(3) 2次方程式 w² − (2L/x₀)w + 1 = 0 の解の積は 1", zero(sp.prod(sp.solve(x**2 - 2 * L / x0 * x + 1, x)) - 1))
check("標準9(4) x ≈ x₀ + (1/2)(gx₀/L)t²", zero(sp.series(X9, t, 0, 4).removeO().subs(ka, sp.sqrt(g / L)) - (x0 + g * x0 / L * t**2 / 2)))
check("標準9(4) 10倍になる時間 ln10/κ ≈ 1.15 s、3回で約 3.5 s、1.5 s → 5.0 s（約3倍）", shown(math.log(10) / 2, "1.15") and shown(3 * math.log(10) / 2, "3.5") and shown(T1 + 3 * math.log(10) / 2, "5.0") and shown(T4 / T1, "3"))
check("標準9 図2 となりの曲線のずれは約 1.15 s（どれも）", all(shown(Tf(10.0 ** -(k + 1)) - Tf(10.0**-k), "1.15") for k in (1, 2, 3)))
check("標準9 確かめ 落ちきる速さ ≈ 4.9 m/s（追った値も）", shown(2 * math.sqrt(2.45**2 - 0.245**2), "4.9") and shown(V1, "4.9"))
check("標準9 確かめ 極限 x₀ → L で T → 0、x₀ → 0 で T → ∞", Tf(1.0) == 0 and Tf(1e-150) > 100)
check("標準9 誤り1 動く質量を (m/L)x とすると x'' = g", zero((m / L * x * g) / (m / L * x) - g))
check("標準9 誤り2 1/2 を忘れると x'' = 2κ²x", zero(sp.diff(2 * ka**2 * (x**2 - x0**2), x) / 2 - 2 * ka**2 * x))
Tw = math.sqrt(2 * (Lr - Lr * 1e-4) / (gr * 1e-4))
check("標準9 誤り3 はじめの加速度のままなら約 71 s（5.0 s の10倍以上）", shown(Tw, "71") and Tw > 10 * T4)
check("標準9 もう一歩 x₀ = 10⁻¹⁰ m で約 12 s", shown(Tf(1e-10 / Lr), "12"))

# ── 標準10　火花と星の爆発 ─────────────────────────────
a_, b_, c_ = sp.symbols("a b c")
sol = sp.solve([a_ + b_, 2 * a_ - 3 * b_ - 1, -2 * a_ + c_], [a_, b_, c_])
check("標準10(1) 指数 1/5、−1/5、2/5", sol == {a_: sp.Rational(1, 5), b_: -sp.Rational(1, 5), c_: sp.Rational(2, 5)})
Rm, tm = [1.55, 2.04, 2.70, 3.56], [0.10, 0.20, 0.40, 0.80]
check("標準10(2) 表の ln R = 0.44, 0.71, 0.99, 1.27、ln t = −2.30, −1.61, −0.92, −0.22", all(shown(math.log(p), q) for p, q in zip(Rm, ("0.44", "0.71", "0.99", "1.27"))) and all(shown(math.log(p), q) for p, q in zip(tm, ("-2.30", "-1.61", "-0.92", "-0.22"))))
check("標準10(2) 条件：いちばん遅い 0.80 μs でも、殻の速さ (2/5)R/t ≈ 1.8×10³ m/s で、音の速さ 340 m/s の5倍ほど", shown(0.4 * 3.56e-3 / 0.80e-6, "1.8e3") and shown(0.4 * 3.56e-3 / 0.80e-6 / 340, "5"))
xs, ys = [math.log(q) for q in tm], [math.log(q) for q in Rm]
mx, my = sum(xs) / 4, sum(ys) / 4
slope = sum((p - mx) * (q - my) for p, q in zip(xs, ys)) / sum((p - mx) ** 2 for p in xs)
check("標準10(2) 傾き 0.83/2.08 ≈ 0.40（4点全部を使った直線の傾きも 0.40）", shown(0.83 / 2.08, "0.40") and shown(slope, "0.40") and close(1.27 - 0.44, 0.83) and close(-0.22 + 2.30, 2.08))
check("標準10(2) 図1の点は、直線 1.359 + 0.4 ln t から 0.02 以内", all(abs(q - 1.359 - 0.4 * p) < 0.02 for p, q in zip(xs, ys)))
En = lambda rr, tt: 1.2 * (rr * 1e-3) ** 5 / (tt * 1e-6) ** 2  # noqa: E731
check("標準10(2) 2.70⁵ ≈ 143、1.2×1.43 ≈ 1.72、E ≈ 1.1 J", shown(2.70**5, "143") and shown(1.2 * 1.43, "1.72") and shown(En(2.70, 0.40), "1.1") and shown(1.72e-13 / 1.6e-13, "1.1") and close(4.0e-7**2, 1.6e-13))
check("標準10(2) R の3%で E は約15%（1次の近似 5×3、正確には 15.9%）", 5 * 3 == 15 and close(1.03**5 - 1, 0.15, 0.07))
q3 = 1e44 * 3.2e10**2 / 2e-21
Rs = q3**0.2
check("標準10(3) Et²/ρ₀ ≈ 5×10⁸⁵、R ≈ 1.4×10¹⁷ m、約15光年", shown(q3, "5e85") and shown(3.2e10**2, "1.0e21") and shown(Rs, "1.4e17") and shown(1.38e17, "1.4e17") and shown(Rs / 9.5e15, "15") and shown(1.38e17 / 9.5e15, "15") and shown(5**0.2, "1.38"))
dRdt = ((1e44 * (3.2e10 * 1.0001) ** 2 / 2e-21) ** 0.2 - (1e44 * (3.2e10 * 0.9999) ** 2 / 2e-21) ** 0.2) / (3.2e10 * 2e-4)
check("標準10(3) 速さ ≈ 1.7×10⁶ m/s（差分で。1秒に 1700 km）", shown(dRdt, "1.7e6") and shown(0.4 * 1.38e17 / 3.2e10, "1.7e6"))
check("標準10(3) 1000年 ≈ 3.2×10¹⁰ s、1光年 ≈ 9.5×10¹⁵ m", shown(1000 * 365.25 * 86400, "3.2e10") and shown(299792458 * 365.25 * 86400, "9.5e15"))
check("標準10(3) 半径は20けたほど違う", round(math.log10(Rs / 2.70e-3)) == 20)
check("標準10 確かめ t = 0.10 μs でも 0.80 μs でも約 1.07 J", shown(En(1.55, 0.10), "1.07") and shown(En(3.56, 0.80), "1.07"))
check("標準10 誤り1 mm、μs のままだと約 1100（正しい値の1000倍）、1000 J は 1 kg を約 100 m 持ち上げるエネルギー", shown(1.2 * 143 / 0.40**2, "1.1e3") and close(1.2 * 2.70**5 / 0.40**2 / En(2.70, 0.40), 1000) and close(1000 / 9.8, 100, 0.03))
check("標準10 誤り3 R/t ≈ 4.3×10⁶ m/s で、本当の2.5倍", shown(Rs / 3.2e10, "4.3e6") and close(Rs / 3.2e10 / dRdt, 2.5, 1e-3))
check("標準10 もう一歩 はき集めた気体 ≈ 2×10³¹ kg、太陽の約10倍", shown(4 / 3 * math.pi * Rs**3 * 2e-21, "2e31") and close(4 / 3 * math.pi * Rs**3 * 2e-21 / 2e30, 10, 0.2))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
