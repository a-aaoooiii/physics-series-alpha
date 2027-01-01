#!/usr/bin/env python3
"""問題集 第24巻「電磁波Ⅱ」標準1〜10 の検算（乙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・ヒント・図の中の数値を、
解説の式をなぞらずに確かめる。式は SymPy、値は数値（境界条件の連立方程式、往復の足し算、数値積分、細かい刻みで追う計算）で。
使い方: python3 -B ja/problems/p24/checks/check_p24_hyojun.py   （各行が OK なら合格）"""
import cmath
import math
import sys
from decimal import ROUND_HALF_UP, Decimal
from fractions import Fraction as Fr

import numpy as np
import sympy as sp

ok_all = True
pi = math.pi
c = 3.00e8
mu0 = 4e-7 * pi
eps0 = 1 / (mu0 * c**2)
DEG = 180 / pi


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, rel=1e-9, abs_=1e-12):
    return abs(a - b) <= max(abs_, rel * abs(b))


def eq(a, b=0):
    return sp.simplify(sp.expand(a - b)) == 0


def shown(val, txt):
    """原稿に書いた数 txt（"0.0126"、"8.0e-3" など）が、丸める前の値 val をその桁で四捨五入したものか。"""
    d = Decimal(repr(float(val))) if not isinstance(val, Fr) else Decimal(val.numerator) / Decimal(val.denominator)
    t = Decimal(txt)
    return d.quantize(t, rounding=ROUND_HALF_UP) == t


def simpson(f, a, b, n=4000):
    x = np.linspace(a, b, n + 1)
    y = f(x)
    return (b - a) / n / 3 * (y[0] + y[-1] + 4 * y[1:-1:2].sum() + 2 * y[2:-1:2].sum())


# ══ 標準1　熱い道路の逃げ水 ══════════════════════════════════════════
ne, dn, h = 1.00027, 3.2e-5, 1.2
nr = ne - dn
phm = math.acos(nr / ne)
check("標準1(2) φm = arccos(n_r/n_e) ≈ √(2Δn) = 8.0×10⁻³ rad、約 0.46°", shown(phm, "8.0e-3") and close(math.sqrt(2 * dn), 8.0e-3) and shown(phm * DEG, "0.46") and shown(8.0e-3 * 57.3, "0.46"))
check("標準1(2) cosφ ≧ n_r/n_e = 1 − Δn/n_e、Δn を n_e で割っても割らなくても有効数字2桁は同じ", close(nr / ne, 1 - dn / ne) and shown(math.sqrt(2 * dn / ne), "8.0e-3"))


def lowest(phi, layers=4000, t=0.05):
    """うすい層に分け、境目ごとにスネルの法則を使って下へ追う。水平になって（全反射して）もどれば、いちばん低い高さを返す。路面に届けば None。"""
    s = math.cos(phi)  # 鉛直からの角の sin
    n0 = ne
    for i in range(1, layers + 1):
        n1 = ne - dn * i / layers  # 層の中では屈折率が高さの1次式
        s = n0 * s / n1
        if s >= 1:
            return t * (1 - i / layers)
        n0 = n1
    return None


check("標準1(2) 層ごとのスネルの法則で追うと、φ < 8.0×10⁻³ ではもどり、φ > 8.0×10⁻³ では路面に届く", lowest(7.98e-3) is not None and lowest(8.02e-3) is None and lowest(2e-3) is not None)
check("標準1(4) φ が小さい光ほど、高いところでもどる", lowest(3e-3) > lowest(6e-3) > lowest(7.9e-3))
check("標準1(3) 1.2/φm = 150 m（tan のままでも 150 m）", shown(h / 8.0e-3, "150") and shown(h / math.tan(phm), "150"))
check("標準1(4) Δn が 1/4 なら φm = 4.0×10⁻³、300 m", close(math.sqrt(2 * dn / 4), 4.0e-3) and shown(h / math.acos((ne - dn / 4) / ne), "300"))
check("標準1 満月の見かけの直径は約 0.5°（3474 km / 38.4 万 km）で、0.46° より大きい", shown(3474 / 384400 * DEG, "0.5") and 3474 / 384400 > phm)
check("標準1 確かめ n_r/n_e ≈ 0.999968、臨界角 89.54°、水平から 0.46°", shown(nr / ne, "0.999968") and shown(math.asin(nr / ne) * DEG, "89.54") and shown(90 - math.asin(nr / ne) * DEG, "0.46"))
bad = math.asin(nr / ne)
check("標準1 誤り1 φ を法線からの角とみると 89.5°、D ≈ 1 cm", shown(bad * DEG, "89.5") and shown(h / math.tan(bad) * 100, "1"))
check("標準1 誤り2 √Δn = 5.7×10⁻³ rad、212 m。夕方は、この誤りでも2倍", shown(math.sqrt(dn), "5.7e-3") and shown(h / math.sqrt(dn), "212") and close(math.sqrt(dn) / math.sqrt(dn / 4), 2))
check("標準1 もう一歩 目の高さ 0.60 m で 75 m", close(0.60 / 8.0e-3, 75))
check("標準1 極限 Δn → 0 で D → ∞（Δn を 1/100 にすると D は 10 倍）", close(h / math.sqrt(2 * dn / 100), 1500))

# ══ 標準2　ガラス板を何枚重ねると、光は半分になるか ═════════════════════
R = Fr(1, 25)
check("標準2 R = ((1.5 − 1)/(1.5 + 1))² = 1/25", (Fr(1, 2) / Fr(5, 2)) ** 2 == R)
rt = sum((1 - R) ** 2 * R ** (2 * k) for k in range(20))
check("標準2(1) 往復を1つずつ足した和 → 12/13、はね返す割合 1/13 ≈ 7.7%", abs(float(rt - Fr(12, 13))) < 1e-15 and shown(Fr(100, 13), "7.7"))
rr = R + sum((1 - R) ** 2 * R ** (2 * k + 1) for k in range(20))
check("標準2(1) 前へもどる光の和も 1/13、はじめの2つで 0.0769、次の項は 0.00006", abs(float(rr - Fr(1, 13))) < 1e-15 and shown(R + (1 - R) ** 2 * R, "0.0769") and shown((1 - R) ** 2 * R**3, "0.00006"))


def stack_faces(ts):
    """面（または板の組）の列 ts を通る光。各すき間の右向き・左向きの強度の連立方程式を解いて、全体の透過率を返す。"""
    n = len(ts)  # すき間 0..n（0 は手前、n は奥）。未知数：右向き p1..pn、左向き q0..q(n−1)（p0 = 1、qn = 0）
    A, b = np.zeros((2 * n, 2 * n)), np.zeros(2 * n)
    P = lambda i: i - 1  # noqa: E731
    Q = lambda i: n + i  # noqa: E731
    for i, t in enumerate(ts):
        r = 1 - t
        A[i, P(i + 1)] = 1
        if i == 0:
            b[i] += t
        else:
            A[i, P(i)] -= t
        if i + 1 < n:
            A[i, Q(i + 1)] -= r
        A[n + i, Q(i)] = 1
        if i + 1 < n:
            A[n + i, Q(i + 1)] -= t
        if i == 0:
            b[n + i] += r
        else:
            A[n + i, P(i)] -= r
    return float(np.linalg.solve(A, b)[P(n)])


ta, tb = 0.37, 0.82
check("標準2(2) 2つの組の連立方程式の解で 1/T − 1 が足し算になる", close(1 / stack_faces([ta, tb]) - 1, 1 / ta - 1 + 1 / tb - 1))
check("標準2(2) T = TaTb/(1 − (1−Ta)(1−Tb)) = TaTb/(Ta+Tb−TaTb)", close(stack_faces([ta, tb]), ta * tb / (ta + tb - ta * tb)))
check("標準2(3) 面を 2N 個並べた連立方程式の解が 12/(12+N)（N = 1, 2, 5, 12, 120）", all(close(stack_faces([0.96] * (2 * N)), 12 / (12 + N), 1e-9) for N in (1, 2, 5, 12, 120)))
check("標準2(3) 半分になるのは 12 枚（11 枚では半分より多い）", close(12 / 24, 0.5) and 12 / 23 > 0.5)
check("標準2(4) 0.96^24 ≈ 0.375、0.96^240 ≈ 5.6×10⁻⁵、1/11 ≈ 0.091 の1000分の1より小さい", shown(0.96**24, "0.375") and shown(0.96**240, "5.6e-5") and shown(Fr(1, 11), "0.091") and 0.96**240 < 1 / 11 / 1000)
check("標準2 確かめ 2枚で 144/168 = 6/7 = 12/14", Fr(12, 13) ** 2 / (1 - Fr(1, 13) ** 2) == Fr(6, 7) == Fr(12, 14))
check("標準2 確かめ 1つの面で 1/T − 1 = 1/24、2N 個で N/12", 1 / Fr(24, 25) - 1 == Fr(1, 24) and 2 * Fr(1, 24) == Fr(1, 12))
check("標準2 誤り1 (12/13)^12 ≈ 0.383、^120 ≈ 6.7×10⁻⁵、2枚で 144/169 ≈ 0.852 と 6/7 ≈ 0.857", shown((12 / 13) ** 12, "0.383") and shown((12 / 13) ** 120, "6.7e-5") and shown(Fr(144, 169), "0.852") and shown(Fr(6, 7), "0.857"))


def film_r(layers, ns, lam=1.0):
    """真空から垂直に当たる光の反射の振幅の比。各層に右向き・左向きの波を置き、E と H の連続を全部まとめて連立方程式で解く。"""
    n = len(layers)
    N = 2 * n + 2  # r, (A1, B1), …, (An, Bn), t
    A, b = np.zeros((N, N), complex), np.zeros(N, complex)
    ns_ = [1.0] + [q for q, _ in layers] + [ns]
    row = 0
    for i in range(n + 1):
        nl, nr_ = ns_[i], ns_[i + 1]
        if i == 0:
            el, bl = [(0, 1.0, -nl)], (1.0, nl)
        else:
            ph = 2 * pi * layers[i - 1][0] * layers[i - 1][1] / lam
            el, bl = [(2 * i - 1, cmath.exp(1j * ph), nl * cmath.exp(1j * ph)), (2 * i, cmath.exp(-1j * ph), -nl * cmath.exp(-1j * ph))], (0, 0)
        er = [(N - 1, 1.0, nr_)] if i == n else [(2 * i + 1, 1.0, nr_), (2 * i + 2, 1.0, -nr_)]
        for k, e, m in el:
            A[row, k] += e
            A[row + 1, k] += m
        for k, e, m in er:
            A[row, k] -= e
            A[row + 1, k] -= m
        b[row], b[row + 1] = -bl[0], -bl[1]
        row += 2
    return np.linalg.solve(A, b)[0]


sl = [abs(film_r([(1.5, d)], 1.0)) ** 2 for d in np.linspace(0, 1 / 3, 201)]
check("標準2 誤り2 往復を全部、電場で足すと、板の厚さで反射は 0% から 14.8% まで変わる", min(sl) < 1e-12 and shown(max(sl) * 100, "14.8"))

# ══ 標準3　厚さ4分の1波長の膜 ═════════════════════════════════════════
qw = lambda n: (n, 1 / (4 * n))  # noqa: E731
A_, B_, k_, z_, Zs_, Zf = sp.symbols("A B k z Z_s Z")
E = lambda s: A_ * sp.exp(sp.I * s) + B_ * sp.exp(-sp.I * s)  # noqa: E731
H = lambda s: (A_ * sp.exp(sp.I * s) - B_ * sp.exp(-sp.I * s)) / Zf  # noqa: E731
sol = sp.solve(sp.Eq(E(sp.pi / 2), Zs_ * H(sp.pi / 2)), B_)[0]
check("標準3(1) kd = π/2 で E(0)/H(0) = Z²/Zs、E(d) = iZH(0)、H(d) = iE(0)/Z", eq(sp.simplify((E(0) / H(0)).subs(B_, sol)), Zf**2 / Zs_) and eq(E(sp.pi / 2), sp.I * Zf * H(0)) and eq(H(sp.pi / 2), sp.I * E(0) / Zf))
rf = lambda n: (1 - n) / (1 + n)  # noqa: E731
check("標準3(1)(2) 膜1枚の連立方程式の r が (1 − n')/(1 + n')、n' = n²/ns と一致", all(abs(film_r([qw(n)], 1.52) - rf(n * n / 1.52)) < 1e-12 for n in (1.2, 1.38, 2.3)))
check("標準3(2) √1.52 ≈ 1.23 で R = 0", shown(math.sqrt(1.52), "1.23") and abs(film_r([qw(math.sqrt(1.52))], 1.52)) < 1e-12)
r230 = film_r([qw(2.30)], 1.52)
check("標準3(2) n = 2.30：2.30² = 5.29、r ≈ −0.554、R ≈ 0.306。膜なしは 0.043 で、その約7倍", close(2.30**2, 5.29) and close(1.52 - 5.29, -3.77) and close(1.52 + 5.29, 6.81) and shown(r230.real, "-0.554") and shown(abs(r230) ** 2, "0.306") and shown((0.52 / 2.52) ** 2, "0.043") and shown(abs(r230) ** 2 / (0.52 / 2.52) ** 2, "7"))
check("標準3(3) (2.30/1.38)² = 25/9", Fr(230, 138) ** 2 == Fr(25, 9))
stackHL = lambda N: [qw(2.30), qw(1.38)] * N  # noqa: E731
RN = {N: abs(film_r(stackHL(N), 1.52)) ** 2 for N in range(0, 11)}
nN = lambda N: 1.52 * (25 / 9) ** N  # noqa: E731
check("標準3(3) 全部の層の連立方程式の R が、n' = 1.52(25/9)^N の (1−n')²/(1+n')² と一致（N = 0〜10）", all(abs(RN[N] - rf(nN(N)) ** 2) < 1e-9 for N in RN))
check("標準3(3) log₁₀(25/9) ≈ 0.444、log₁₀1.52 ≈ 0.182、log₁₀4000 ≈ 3.602、3.420/0.444 ≈ 7.7", shown(math.log10(25 / 9), "0.444") and shown(math.log10(1.52), "0.182") and shown(math.log10(4000), "3.602") and close(3.602 - 0.182, 3.420) and shown(3.420 / 0.444, "7.7") and shown(math.log10(4000 / 1.52) / math.log10(25 / 9), "7.7"))
check("標準3(3) 7組で n' ≈ 1.9×10³、1 − R ≈ 0.0021（99.8%）、8組で 5.4×10³、0.0007（99.93%）。0.999 をこえるのは8組から", shown(nN(7), "1.9e3") and shown(1 - RN[7], "0.0021") and shown(RN[7] * 100, "99.8") and shown(nN(8), "5.4e3") and shown(1 - RN[8], "0.0007") and shown(RN[8] * 100, "99.93") and RN[7] < 0.999 < RN[8])
check("標準3(3) 1 − R = 4n'/(1+n')²、4/n' との違いは 0.1% ほど", eq(1 - ((1 - k_) / (1 + k_)) ** 2, 4 * k_ / (1 + k_) ** 2) and abs((1 - RN[7]) / (4 / nN(7)) - 1) < 2e-3)
ns_all = [1.0] + [2.30, 1.38] * 8 + [1.52]
sg = [(ns_all[j] - ns_all[j + 1]) * (-1) ** j for j in range(17)]
check("標準3(4) 8組の17の面で、反射の符号 × (−1)^j はすべて負（同じ位相）", all(s < 0 for s in sg))
check("標準3(4) H と L の境目の振幅の比は 0.92/3.68 = 0.25、強度で約 6%", close(0.92 / 3.68, 0.25) and shown(0.25**2 * 100, "6"))
check("標準3 確かめ n = ns の膜は、ないのと同じ", abs(film_r([qw(1.52)], 1.52) - rf(1.52)) < 1e-12)
ra, rb, tt3 = -1.30 / 3.30, 0.78 / 3.82, (2 / 3.30) * (4.60 / 3.30)
check("標準3 確かめ 2.30 の膜の往復を1つずつ足すと −0.554（−0.394、0.204、0.845、−0.080。丸めた値でも）", shown(ra, "-0.394") and shown(rb, "0.204") and shown(tt3, "0.845") and shown(ra * rb, "-0.080") and close(ra + sum(-tt3 * rb * (ra * rb) ** k for k in range(40)), r230.real) and shown(-0.394 - 0.845 * 0.204 / 1.080, "-0.554"))
rev = {N: abs(film_r([qw(1.38), qw(2.30)] * N, 1.52)) ** 2 for N in (1, 8, 9)}
check("標準3 誤り1 並び順を逆にすると8組で 99.83%、9組で 99.9% をこえる。1組で n' は 9/25 倍", shown(rev[8] * 100, "99.83") and rev[8] < 0.999 < rev[9] and abs(math.sqrt(rev[1]) - abs(rf(1.52 * 9 / 25))) < 1e-9)
fT = lambda a, b: 1 - ((a - b) / (a + b)) ** 2  # noqa: E731
inc = 1 - stack_faces([fT(ns_all[j], ns_all[j + 1]) for j in range(17)])
check("標準3 誤り2 強度で（往復まで）足すと、8組で約 54%", shown(inc * 100, "54"))
check("標準3 もう一歩 波長が半分なら、膜はないのと同じで R ≈ 4%", abs(film_r(stackHL(8), 1.52, lam=0.5) - rf(1.52)) < 1e-9 and shown(rf(1.52) ** 2 * 100, "4"))

# ══ 標準4　偏光板で縞を消し、また出す ═══════════════════════════════════
tt = np.linspace(0, 2 * pi, 20001)[:-1]
av = lambda f: float(np.mean(f))  # noqa: E731


def screen(dphi, ax=None):
    """点 P の実際の電場 (cos ωt, cos(ωt − Δφ)) を時間で追い、偏光板（透過軸の角 ax）を通した強度（I0 = 1）を返す。"""
    ex, ey = np.cos(tt), np.cos(tt - dphi)
    if ax is None:
        return 2 * av(ex**2 + ey**2)
    return 2 * av((ex * math.cos(ax) + ey * math.sin(ax)) ** 2)


DD = np.linspace(0, 2 * pi, 17)
check("標準4(1) 偏光板がなければ、どの Δφ でも 2I0", all(close(screen(d), 2, 1e-9) for d in DD))
check("標準4(3) +45° で 1 + cosΔφ、−45° で 1 − cosΔφ、和は 2", all(close(screen(d, pi / 4), 1 + math.cos(d), 1e-9, 1e-9) and close(screen(d, -pi / 4), 1 - math.cos(d), 1e-9, 1e-9) for d in DD))


def shape(d):
    ex, ey = np.cos(tt), np.cos(tt - d)
    rot = np.mean(ex[:-1] * np.diff(ey) - ey[:-1] * np.diff(ex))
    if abs(rot) < 1e-9:
        return "+45" if np.allclose(ex, ey) else "-45" if np.allclose(ex, -ey) else "?"
    return ("circ" if np.allclose(ex**2 + ey**2, 1) else "ell") + ("+" if rot > 0 else "-")


check("標準4(2) Δφ = 0, π/2, π, 3π/2 で +45° 直線、x → y の円、−45° 直線、逆の円。π/4 などは楕円、2π でもどる", [shape(k * pi / 4) for k in range(9)] == ["+45", "ell+", "circ+", "ell+", "-45", "ell-", "circ-", "ell-", "+45"])
rng = np.random.default_rng(24)
al, chi = rng.uniform(0, 2 * pi, 400000), rng.uniform(0, 2 * pi, 400000)
nat = lambda d: np.mean(np.abs((1 + np.exp(1j * (d + chi))) / math.sqrt(2)) ** 2)  # noqa: E731
nat2 = lambda d: np.mean(np.abs(math.sqrt(2) * (np.cos(al) + np.sin(al) * np.exp(1j * d)) / math.sqrt(2)) ** 2)  # noqa: E731
check("標準4(4) 自然光（位相の差がでたらめ、または直線偏光の向きがでたらめ）では +45° の板のあとも一様に I0", all(abs(nat(d) - 1) < 0.01 and abs(nat2(d) - 1) < 0.01 for d in (0, pi / 2, pi)))
check("標準4 確かめ Δφ = 0 で 2 と 0、π/2 でどちらも 1、縞の平均は 1", close(screen(0, pi / 4), 2) and abs(screen(0, -pi / 4)) < 1e-12 and close(screen(pi / 2, pi / 4), 1, 1e-9) and close(screen(pi / 2, -pi / 4), 1, 1e-9) and close(np.mean([screen(d, pi / 4) for d in DD[:-1]]), 1, 1e-9))
check("標準4 誤り2 4cos²(Δφ/2) をならすと 2 で、偏光板の前と同じになる", close(np.mean([4 * math.cos(d / 2) ** 2 for d in DD[:-1]]), 2, 1e-9))
one = lambda d: np.mean(np.abs(np.cos(al - pi / 4) * (1 + np.exp(1j * d))) ** 2)  # noqa: E731
check("標準4 もう一歩 自然光でも、スリットの前に +45° の板を置けば縞がもどる", abs(one(pi)) < 1e-12 and one(0) > 1)

# ══ 標準5　2本の黄色い線 ═══════════════════════════════════════════════
l1, l2 = 589.0, 589.6  # nm
k1, k2 = 2 * pi / l1, 2 * pi / l2
X = np.linspace(0, 8e5, 100001)
I2 = 2 * (1 + np.cos(k1 * X)) + 2 * (1 + np.cos(k2 * X))
check("標準5(1) 2本の縞の和 = 4[1 + cos(k̄x)cos(Δk x/2)]", np.allclose(I2, 4 * (1 + np.cos((k1 + k2) / 2 * X) * np.cos((k1 - k2) / 2 * X)), atol=1e-8))
df = c / (l1 * 1e-9) - c / (l2 * 1e-9)
check("標準5(1) 振動数の差は約 5×10¹¹ Hz", shown(df, "5e11"))


def clear(x0):
    """x0 のまわりの縞2本ぶんの最大と最小から、振れ幅（I0 の単位）を求める。"""
    x = np.linspace(x0 - 600, x0 + 600, 4001)
    I = 2 * (1 + np.cos(k1 * x)) + 2 * (1 + np.cos(k2 * x))
    return (I.max() - I.min()) / 2


xs = np.arange(0, 7.0e5, 500.0)
cl = np.array([clear(x) for x in xs])
i0 = int(np.argmin(cl[: int(4e5 / 500)]))
i1 = i0 + int(np.argmax(cl[i0:]))
check("標準5(2) 縞が消える x ≈ 0.29 mm、もどる x ≈ 0.58 mm（振れ幅を数値で追った）", shown(xs[i0] * 1e-6, "0.29") and shown(xs[i1] * 1e-6, "0.58") and cl[i0] < 0.02 and cl[i1] > 3.999)
check("標準5(2) 589.0 × 589.6 ≈ 3.473×10⁵、2.89×10⁵ nm、2倍で 0.58 mm", shown(l1 * l2, "3.473e5") and shown(l1 * l2 / 1.2, "2.89e5") and shown(3.473e5 / 1.2, "2.89e5") and shown(l1 * l2 / 0.6 * 1e-6, "0.58"))
xm = l1 * l2 / (l2 - l1)
Xf = np.linspace(0, xm, 400001)
If = 2 * (1 + np.cos(k1 * Xf)) + 2 * (1 + np.cos(k2 * Xf))
mx = np.count_nonzero((If[1:-1] > If[:-2]) & (If[1:-1] >= If[2:]))
check(f"標準5(3) もどるまでの明るい縞を数えると {mx} 本で、約 980 本", 970 <= mx <= 990 and shown(589.3 / 0.6, "9.8e2"))
Ng, m = 982, 1
check("標準5(4) mN = 982 の格子の両端の道のりの差 (N−1)mλ ≈ mNλ ≈ 0.58 mm = λ²/Δλ", shown((Ng - 1) * m * 589.3e-6, "0.58") and shown(589.3**2 / 0.6 * 1e-6, "0.58"))
g5 = lambda lam: abs(sum(cmath.exp(2j * pi * j * l1 / lam) for j in range(Ng)))  # noqa: E731  λ1 の1次の向き（となりとの道のりの差 λ1）
check("標準5(4) λ1 の1次の線の向きで、982 本の和は λ1 なら 982、λ2 ならほぼ0。(2) の縞は差 0.5 で消え、1でもどる", close(g5(l1), Ng) and g5(l2) < 1e-3 * Ng and close(math.cos(pi * 0.5), 0) and close(abs(math.cos(pi)), 1))
check("標準5(4) x = λ1λ2/Δλ で波の数の差がちょうど1", close(xm / l1 - xm / l2, 1))
check("標準5 確かめ x = 2.894×10⁵ nm の波の数は 491.3 と 490.8、差は 0.5", shown(xm / 2, "2.894e5") and shown(xm / 2 / l1, "491.3") and shown(xm / 2 / l2, "490.8") and close(xm / 2 / l1 - xm / 2 / l2, 0.5))
check("標準5 誤り1 cos(Δk x/2) の1周期は 1.16 mm で、消える x の4倍", shown(4 * pi / (k1 - k2) * 1e-6, "1.16") and close(4 * pi / (k1 - k2), 4 * xm / 2))
check("標準5 誤り2 x = 0 で4つの電場を足すと 16I0、正しくは 4I0 + 4I0 = 8I0", (1 + 1 + 1 + 1) ** 2 == 16 and close(I2[0], 8))

# ══ 標準6　ラッパの口から広がる電波 ═══════════════════════════════════════
Ft = lambda s: simpson(lambda x: np.cos(pi * x) * np.cos(2 * pi * s * x), -0.5, 0.5)  # noqa: E731  a = 1、s = a sinθ/λ
Fu = lambda s: simpson(lambda x: np.cos(2 * pi * s * x), -0.5, 0.5)  # noqa: E731
form = lambda s: 2 / pi * math.cos(pi * s) / (1 - 4 * s * s)  # noqa: E731
check("標準6(1) 数値積分の変換 = (2a/π)cos u/(1 − (2u/π)²)", all(close(Ft(s), form(s), 1e-8, 1e-10) for s in (0, 0.2, 0.77, 1.0, 1.9, 3.3)))
u, ep = sp.symbols("u epsilon", real=True)
kx, a_ = sp.symbols("k_x a", positive=True)
Fs = lambda q: 2 * sp.sin(q * a_ / 2) / q  # noqa: E731
check("標準6(1) ずらした2つの変換の和を通分すると cos u · (2π/a)/((π/a)² − kx²)", eq(sp.expand_trig((Fs(kx - sp.pi / a_) + Fs(kx + sp.pi / a_)) / 2), sp.cos(kx * a_ / 2) * (2 * sp.pi / a_) / ((sp.pi / a_) ** 2 - kx**2)))
check("標準6(2) u → π/2 の極限は π/4、振幅は a/2（中央の 0.79 倍）", sp.limit(sp.cos(u) / (1 - (2 * u / sp.pi) ** 2), u, sp.pi / 2) == sp.pi / 4 and close(Ft(0.5), 0.5, 1e-8) and shown(Ft(0.5) / Ft(0), "0.79"))
check("標準6(2) 1 − (1 + 2ε/π)² = −4ε/π − 4ε²/π²", eq(1 - (1 + 2 * ep / sp.pi) ** 2, -4 * ep / sp.pi - 4 * ep**2 / sp.pi**2))
check("標準6(2) 最初に暗いのは s = 1.5（それより手前で0にならない）、一様なら s = 1", abs(Ft(1.5)) < 1e-9 and min(abs(form(s)) for s in np.linspace(0.0013, 1.49, 500)) > 1e-3 and abs(Fu(1.0)) < 1e-9 and all(Fu(s) > 0 for s in np.linspace(0, 0.99, 50)))
tabF = [(Ft(s) / Ft(0)) ** 2 for s in (0, 0.5, 1, 1.5, 2, 2.5)]
tabU = [(Fu(s) / Fu(0)) ** 2 for s in (0, 0.5, 1, 1.5, 2, 2.5)]
check("標準6(3) 表：ラッパの口 1, 0.62, 1/9 ≈ 0.11, 0, 1/225 ≈ 0.0044, 0", close(tabF[0], 1) and shown(tabF[1], "0.62") and close(tabF[2], 1 / 9, 1e-7) and shown(1 / 9, "0.11") and tabF[3] < 1e-15 and close(tabF[4], 1 / 225, 1e-6) and shown(1 / 225, "0.0044") and tabF[5] < 1e-15)
check("標準6(3) 表：一様なすき間 1, 0.41, 0, 0.045, 0, 0.016", close(tabU[0], 1) and shown(tabU[1], "0.41") and tabU[2] < 1e-15 and shown(tabU[3], "0.045") and tabU[4] < 1e-15 and shown(tabU[5], "0.016") and close(tabU[3], (2 / (3 * pi)) ** 2, 1e-7))
ss = np.linspace(1.5, 2.5, 100001)
f2 = (np.cos(pi * ss) / (1 - 4 * ss**2)) ** 2
su = np.linspace(1.0001, 2, 100001)
g2 = (np.sin(pi * su) / (pi * su)) ** 2
check("標準6 確かめ 2番目の山：口は s ≈ 1.89 で 0.5%、一様は s ≈ 1.43 で 4.7%、比は約 1/10", shown(ss[f2.argmax()], "1.89") and shown(f2.max() * 100, "0.5") and shown(su[g2.argmax()], "1.43") and shown(g2.max() * 100, "4.7") and shown(g2.max() / f2.max() / 10, "1"))
check("標準6(4) sin = 0.15 で 8.6°、0.10 で 5.7°、a²/λ = 3.0 m", shown(math.asin(0.15) * DEG, "8.6") and shown(math.asin(0.10) * DEG, "5.7") and close(0.30**2 / 0.030, 3.0))
check("標準6 極限 ∫cos(πx/a)dx = 2a/π", close(Ft(0), 2 / pi, 1e-9))
check("標準6 誤り1 u = π/2 とすると s = 0.5、sinθ = 0.05、約 2.9°", shown(math.asin(0.05) * DEG, "2.9"))

# ══ 標準7　1本おきに細工をした格子 ════════════════════════════════════════
M = 6
N = 2 * M


def S2(phi, chi, block=False):
    s = sum(cmath.exp(-1j * j * phi) * ((0 if block else cmath.exp(1j * chi)) if j % 2 else 1) for j in range(N))
    return abs(s) ** 2


F7 = lambda phi, chi: 4 * math.cos((phi - chi) / 2) ** 2 * (math.sin(M * phi) / math.sin(phi)) ** 2  # noqa: E731
check("標準7(1) すき間を1本ずつ足した |S|² が 4cos²((φ−χ)/2) sin²Mφ/sin²φ", all(close(S2(p, x), F7(p, x), 1e-9, 1e-9) for p in (0.3, 1.1, 2.0, 4.4) for x in (0, 0.7, 2.5, pi)))
check("標準7(2) φ = πq で、偶数は N²cos²(χ/2)、奇数は N²sin²(χ/2)", all(close(S2(pi * q, x), N * N * (math.cos(x / 2) if q % 2 == 0 else math.sin(x / 2)) ** 2, 1e-9, 1e-9) for q in range(-2, 4) for x in (0.4, pi / 2, 2.2, pi)))
check("標準7(2) χ = 0, π/2, π で (N², 0), (N²/2, N²/2), (0, N²)", all(close(S2(2 * pi, x), N * N * e, 1e-9, 1e-9) and close(S2(pi, x), N * N * o, 1e-9, 1e-9) for x, e, o in ((0, 1, 0), (pi / 2, 0.5, 0.5), (pi, 0, 1))))
check("標準7(2) となりの0は φ = πq ± π/M", all(abs(S2(pi * q + s * pi / M, x)) < 1e-9 for q in (0, 1, 2) for s in (1, -1) for x in (0.4, 2.0)))
check("標準7(2) φ = πq は d sinθ/λ = q/2（偶数で m、奇数で m + 1/2）", all(close(2 * pi * (q / 2), pi * q) for q in range(5)))
ph7 = lambda s, n: 2 * pi * (n - 1) * s / 600  # noqa: E731  nm
check("標準7(3) 600 nm の膜（n = 1.5）で遅れは π、θ = 0 の光が消える", close(ph7(600, 1.5), pi) and S2(0, ph7(600, 1.5)) < 1e-9)
check("標準7(4) 1本おきにふさぐと、どちらの線も N²/4、和は N²/2", close(S2(0, 0, True), N * N / 4) and close(S2(pi, 0, True), N * N / 4))
grid = np.linspace(0, 2 * pi, 4001)[:-1]
mean = lambda chi, b=False: np.mean([S2(p, chi, b) for p in grid])  # noqa: E731
check("標準7 確かめ φ の1周期の平均は、膜では χ によらず N、ふさぐと N/2", all(close(mean(x), N, 1e-6) for x in (0, 1.0, pi)) and close(mean(0, True), N / 2, 1e-6))
check("標準7 確かめ χ = 0 で sin²(Nφ/2)/sin²(φ/2)、N = 2・χ = π で 4sin²(φ/2)", all(close(S2(p, 0), (math.sin(N * p / 2) / math.sin(p / 2)) ** 2, 1e-9) and close(abs(1 - cmath.exp(-1j * p)) ** 2, 4 * math.sin(p / 2) ** 2, 1e-9) for p in (0.3, 1.7, 2.9)))
check("標準7 誤り1 どちらの線も N²/2 なら、和は N² で減らない", N * N / 2 * 2 == N * N)
check("標準7 誤り2 ns = λ0/2 なら 200 nm、遅れは π/3、θ = 0 の光が 3/4 残る", close(600 / (2 * 1.5), 200) and close(ph7(200, 1.5), pi / 3) and close(S2(0, pi / 3) / N**2, 0.75, 1e-9))
check("標準7 もう一歩 sinθ = ±λ/(2d) の2本を重ねた縞の間隔は λ/(2 sinθ) = d", close(1 / (2 * (1 / 2)), 1))

# ══ 標準8　地面の温度と、銅の中の磁場 ══════════════════════════════════════
z, t, mu, sg, om, D = sp.symbols("z t mu sigma omega D", positive=True)
Bf = sp.Function("B")(z, t)
Ey = sp.diff(Bf, z) / (mu * sg)  # (rot H)_y = σE_y
check("標準8(1) −∂Ey/∂z = −∂B/∂t から ∂B/∂t = (1/μσ)∂²B/∂z²", eq(sp.diff(Ey, z), sp.diff(Bf, z, 2) / (mu * sg)))
xx, yy = sp.symbols("x y")


def rot(V):
    return [sp.diff(V[2], yy) - sp.diff(V[1], z), sp.diff(V[0], z) - sp.diff(V[2], xx), sp.diff(V[1], xx) - sp.diff(V[0], yy)]


rB = rot([Bf / mu, 0, 0])
rE = rot([0, Ey, 0])
check("標準8(1) rot H は y 成分だけ、rot E は x 成分だけ（−∂Ey/∂z）", rB[0] == 0 and rB[2] == 0 and eq(rB[1], sg * Ey) and rE[1] == 0 and rE[2] == 0 and eq(rE[0], -sp.diff(Ey, z)))
el = sp.sqrt(2 * D / om)
uu = sp.exp(-z / el) * sp.cos(z / el - om * t)
check("標準8(2) u は拡散方程式の解で、両辺は ωe^(−z/ℓ) sin(z/ℓ − ωt)、表面で cos ωt", eq(sp.diff(uu, t), D * sp.diff(uu, z, 2)) and eq(sp.diff(uu, t), om * sp.exp(-z / el) * sp.sin(z / el - om * t)) and eq(uu.subs(z, 0), sp.cos(om * t)))
check("標準8(2) D = 1/(μσ) で ℓ = √(2/(μσω)) = δ", eq(el.subs(D, 1 / (mu * sg)), sp.sqrt(2 / (mu * sg * om))))
Dg = 5.0e-7
wy, wd = 2 * pi / 3.15e7, 2 * pi / 8.64e4
ly, ld = math.sqrt(2 * Dg / wy), math.sqrt(2 * Dg / wd)
check("標準8(3) ω = 1.99×10⁻⁷、7.27×10⁻⁵ rad/s。ℓ ≈ 2.2 m（√5.0 ≈ 2.24）、0.12 m（√1.38 ≈ 1.17）", shown(wy, "1.99e-7") and shown(wd, "7.27e-5") and shown(ly, "2.2") and shown(2 * Dg / wy, "5.0") and shown(math.sqrt(5), "2.24") and shown(ly, "2.24") and shown(ld, "0.12") and shown(2 * Dg / wd, "1.38e-2") and shown(math.sqrt(1.38), "1.17"))
check("標準8(3) πℓ ≈ 7.0 m、e^(−π) ≈ 0.043（約 4%）、±10 度なら ±0.4 度", shown(pi * ly, "7.0") and shown(3.14 * 2.24, "7.0") and shown(math.exp(-pi), "0.043") and shown(math.exp(-pi) * 100, "4") and shown(10 * math.exp(-pi), "0.4"))
u8 = lambda zz, w, tm, l: math.exp(-zz / l) * math.cos(zz / l - w * tm)  # noqa: E731
check("標準8(3) 地上が真夏（t = 0）のとき、深さ πℓ は1年でいちばん低い", close(u8(pi * ly, wy, 0, ly), -math.exp(-pi)) and min(u8(pi * ly, wy, q * 3.15e7 / 365, ly) for q in range(365)) >= -math.exp(-pi) - 1e-12)
sc = 6.0e7
tL = mu0 * sc * (1.0e-2) ** 2
check("標準8(4) μ0σL² ≈ 7.5×10⁻³ s（約 8 ms）、光は 3.3×10⁻¹¹ s、比は約2億倍", shown(tL, "7.5e-3") and shown(tL * 1e3, "8") and shown(1e-2 / c, "3.3e-11") and shown(tL / (1e-2 / c), "2e8"))
# 厚さ L の板の表側を急に1へ上げ、裏側は磁場が逃げない壁として、拡散方程式を細かい刻みで追う（L²/D が時間の目安になること）
nx = 60
b8 = np.zeros(nx + 1)
b8[0] = 1.0
dx, dtt, tm = 1.0 / nx, 0.4 / nx**2, 0.0
while b8[-1] < 0.5:
    b8[1:-1] += dtt / dx**2 * (b8[2:] - 2 * b8[1:-1] + b8[:-2])
    b8[-1] = b8[-2]
    tm += dtt
check(f"標準8(4) 板の中の拡散を追うと、裏側が表側の半分になるのは {tm:.2f} L²/D（同じ桁）", 0.1 < tm < 1)
check("標準8 確かめ 比 √365 ≈ 19、2.24/0.117 ≈ 19", shown(math.sqrt(365), "19") and shown(ly / ld, "19") and shown(2.24 / 0.117, "19") and shown(ld, "0.117"))
f8 = 1 / (pi * mu0 * sc * 1e-4)
check("標準8 確かめ δ = 1.0 cm になる振動数は約 42 Hz、周期は約 24 ms", shown(f8, "42") and shown(1e3 / f8, "24") and close(math.sqrt(2 / (mu0 * sc * 2 * pi * f8)), 1e-2))
check("標準8 誤り1 0.117 × 365 ≈ 43 m", shown(0.117 * 365, "43") and shown(ld * 365, "43"))
check("標準8 誤り2 ω に f を入れると ℓ ≈ 5.6 m、πℓ ≈ 18 m", shown(math.sqrt(2 * Dg * 3.15e7), "5.6") and shown(pi * math.sqrt(2 * Dg * 3.15e7), "18"))

# ══ 標準9　導波管の中の栓 ════════════════════════════════════════════════
er = 2.08
n9 = math.sqrt(er)


def plug(k1_, k2_):
    """E_y と H_x の連続 1 + r = E2、k1(1 − r) = k2 E2 を連立方程式で解く。"""
    s = np.linalg.solve(np.array([[1, -1], [-k1_, -k2_]], complex), np.array([-1, -k1_], complex))
    return s[0], s[1]


r9, e9 = plug(0.6, 1.2)
check("標準9(1)(2) k1 = 0.60k0、k2 = 1.2k0 で r = −1/3、R = 1/9 ≈ 0.11", close(math.sqrt(1 - 0.64), 0.6) and close(math.sqrt(er - 0.64), 1.2) and abs(r9 + 1 / 3) < 1e-12 and shown(1 / 9, "0.11"))
check("標準9(2) 通りぬける割合 (k2/k1)|E2/E0|² = 8/9 で、R との和が1", close(1.2 / 0.6 * abs(e9) ** 2 + abs(r9) ** 2, 1))
th1 = math.asin(0.8)
th2 = math.asin(0.8 / n9)
frs = lambda n1, n2, a1, a2: (n1 * math.cos(a1) - n2 * math.cos(a2)) / (n1 * math.cos(a1) + n2 * math.cos(a2))  # noqa: E731
check("標準9(1) フレネルの r_s（sinθ1 = 0.80、約 53°）と一致", close(frs(1, n9, th1, th2), -1 / 3) and shown(th1 * DEG, "53"))
check("標準9(2) √2.08 ≈ 1.44、垂直なら約 0.033、管の中は3倍以上", shown(n9, "1.44") and shown(((1 - n9) / (1 + n9)) ** 2, "0.033") and shown((0.44 / 2.44) ** 2, "0.033") and (1 / 9) / ((1 - n9) / (1 + n9)) ** 2 > 3)
check("標準9(2) s 偏光の反射率は、斜めに当たるほど大きい", all(np.diff([frs(1, n9, a, math.asin(math.sin(a) / n9)) ** 2 for a in np.linspace(0, 1.55, 60)]) > 0))
a9 = 2.0e-2
f0 = c / (2 * a9)
check("標準9(3) 遮断振動数 7.5 GHz、つめた側 5.2 GHz", close(f0, 7.5e9) and shown(f0 / n9 / 1e9, "5.2") and shown(7.5 / 1.44, "5.2"))
k0 = 2 * pi * 6.0e9 / c
kap = math.sqrt((pi / a9) ** 2 - k0**2)
kd = math.sqrt(er * k0**2 - (pi / a9) ** 2)
check("標準9(3) 6.0 GHz で k0 = 0.80π/a、κ = 0.60π/a ≈ 94 /m、1/κ ≈ 1.1 cm、|r| = 1", close(k0, 0.8 * pi / a9) and close(kap, 0.6 * pi / a9) and shown(kap, "94") and shown(0.60 * 3.14 / 0.020, "94") and shown(100 / kap, "1.1") and close(abs(plug(kd, 1j * kap)[0]), 1))
check("標準9(3) 振動数を変えても、「k0 < π/a」と「入射角 > 臨界角」はいつも同時に成り立つ", all((2 * pi * f / c < pi / a9) == ((pi / a9) / (n9 * 2 * pi * f / c) > 1 / n9) for f in np.linspace(5.3e9, 12e9, 200)))
check("標準9 確かめ a → ∞ で r → (1 − n)/(1 + n)", close(plug(math.sqrt(1 - 1e-12), math.sqrt(er - 1e-12))[0].real, (1 - n9) / (1 + n9), 1e-9))
check("標準9 確かめ sinθ2 ≈ 0.555、cosθ2 ≈ 0.832、n cosθ2 ≈ 1.2", shown(math.sin(th2), "0.555") and shown(math.cos(th2), "0.832") and shown(n9 * math.cos(th2), "1.2"))
sin9 = (pi / a9) / (n9 * k0)
check("標準9 確かめ sinθ ≈ 0.87（約 60°）、臨界角 sin ≈ 0.69（約 44°）", shown(sin9, "0.87") and shown(math.asin(sin9) * DEG, "60") and shown(1 / n9, "0.69") and shown(math.asin(1 / n9) * DEG, "44"))
check("標準9 誤り2 6.0 GHz の空の側で k1² = (0.64 − 1)(π/a)² < 0", close(k0**2 - (pi / a9) ** 2, (0.64 - 1) * (pi / a9) ** 2))

# ══ 標準10　エネルギーは、本当に群速度で進むか ══════════════════════════════
a10, b10, ck = 2.0e-2, 1.0e-2, 0.60
w10 = c * (pi / a10) / math.sqrt(1 - ck**2)
kz = ck * w10 / c


def fields(x, zz, tm, E0=1.0):
    ph = kz * zz - w10 * tm
    s, co = np.sin(pi * x / a10), np.cos(pi * x / a10)
    return E0 * s * np.cos(ph), -kz / w10 * E0 * s * np.cos(ph), pi / (w10 * a10) * E0 * co * np.sin(ph)


xg = (np.arange(400) + 0.5) / 400 * a10
tg = np.arange(64) / 64 * 2 * pi / w10
XX, TT = np.meshgrid(xg, tg)
ey, bx, bz = fields(XX, 0.013, TT)
WE = eps0 / 2 * np.mean(ey**2) * a10 * b10
WBx, WBz = np.mean(bx**2) / (2 * mu0) * a10 * b10, np.mean(bz**2) / (2 * mu0) * a10 * b10
P10 = np.mean(-ey * bx) / mu0 * a10 * b10
check("標準10(1) 実際の場を時間と断面で平均して、W_E = W_B = ε0E0²ab/8", close(WE, eps0 * a10 * b10 / 8, 1e-9) and close(WBx + WBz, WE, 1e-9))
hh = 1e-7
f_ = lambda x, zz, tm: [float(q) for q in fields(np.float64(x), zz, tm)]  # noqa: E731
x0, zz0, t0 = 0.0071, 0.013, 3.3e-11
dEz = (f_(x0, zz0 + hh, t0)[0] - f_(x0, zz0 - hh, t0)[0]) / (2 * hh)
dEx = (f_(x0 + hh, zz0, t0)[0] - f_(x0 - hh, zz0, t0)[0]) / (2 * hh)
ht = 1e-15
dB = [(p - q) / (2 * ht) for p, q in zip(f_(x0, zz0, t0 + ht)[1:], f_(x0, zz0, t0 - ht)[1:])]
check("標準10 問題文の場は、rot E = −∂B/∂t を満たす（差分で）", close(-dEz, -dB[0], 1e-5) and close(dEx, -dB[1], 1e-5))
check("標準10(2) P = kzE0²ab/(4μ0ω)", close(P10, kz * a10 * b10 / (4 * mu0 * w10), 1e-9))
vg = (c * math.hypot(kz + 0.01, pi / a10) - c * math.hypot(kz - 0.01, pi / a10)) / 0.02
check("標準10(3) P/W = c²kz/ω = 分散関係の差分で出した群速度 = 0.60c", close(P10 / (2 * WE), c * c * kz / w10, 1e-9) and close(vg, P10 / (2 * WE), 1e-6) and close(vg / c, 0.60, 1e-6))
E10 = math.sqrt(4 * 377 * 1.0e3 / (0.60 * 2.0e-4))
check("標準10(4) E0² ≈ 1.26×10¹⁰、E0 ≈ 1.12×10⁵（1.1×10⁵）V/m、放電の目安の約 1/27、約 7×10² kW", shown(E10**2, "1.26e10") and shown(math.sqrt(1.26), "1.12") and shown(E10, "1.12e5") and shown(E10, "1.1e5") and shown(3e6 / E10, "27") and shown((3e6 / E10) ** 2, "7e2") and shown((3e6 / 1.12e5) ** 2, "7e2") and shown(mu0 * c, "377"))
check("標準10 確かめ 磁場のエネルギーの割合は B_x が 0.36、B_z が 0.64", close(WBx / WE, 0.36, 1e-9) and close(WBz / WE, 0.64, 1e-9))
dB10 = lambda ck_, x_: ck_**2 * math.sin(pi * x_) ** 2 + (1 - ck_**2) * math.cos(pi * x_) ** 2  # noqa: E731
check("標準10(1) 磁場のエネルギーは、0.60 では壁の近くに多く、k_z > π/a（c k_z/ω > 1/√2）ではまん中に多い", dB10(0.60, 0) > dB10(0.60, 0.5) and all((dB10(q, 0.5) > dB10(q, 0)) == (q / math.sqrt(1 - q * q) > 1) for q in (0.3, 0.6, 0.70, 0.71, 0.8, 0.95)))
check("標準10 誤り1 B_x だけなら 0.36 倍で、速さは約 0.88c", shown(P10 / (WE + WBx) / c, "0.88"))
check("標準10 誤り2 P で 1/2 を忘れると 1.2c", close(2 * P10 / (2 * WE) / c, 1.2, 1e-9))
check("標準10 もう一歩 横向きの流れ E_yB_z/μ0 の時間平均は、どの x でも0", np.max(np.abs(np.mean(ey * bz, axis=0))) / mu0 < 1e-9 * P10 / (a10 * b10))

sys.exit(0 if ok_all else 1)
