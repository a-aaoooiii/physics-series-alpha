#!/usr/bin/env python3
"""問題集 第27巻「偏微分方程式Ⅱ」発展1〜5・総合1〜2 の検算（丙）。
問題文で与えた値、答え、解説の要になる途中の結果、「確かめ」「よくある誤り」「もう一歩」の数値を、
解説の式をなぞらずに確かめる。式は SymPy、値は数値（方程式の差分、数値積分、零点から直接足した和）で。
使い方: python3 -B ja/problems/p27/checks/check_p27_hatten.py   （各行が OK なら合格）"""
import math
import sys

import numpy as np
import sympy as sp
from scipy import integrate, linalg, optimize, special

ok_all = True
pi = math.pi


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(u, v, rel=1e-6, abs_=0.0):
    return abs(u - v) <= max(abs_, rel * abs(v))


def rnd(x, s):
    """丸める前の値 x を四捨五入すると、本文に書いた値 s（書いた桁まで。"2.5e-5" の形も可）に一致するか。"""
    m, _, e = s.lower().partition("e")
    e = int(e) if e else 0
    nd = len(m.split(".")[1]) if "." in m else 0
    return abs(math.floor(abs(x) / 10.0**e * 10**nd + 0.5) / 10**nd - abs(float(m))) < 1e-9 and (x < 0) == (float(m) < 0)


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


def quad(f, a, b, **k):
    k.setdefault("limit", 400)
    return integrate.quad(f, a, b, **k)[0]


# ══ 発展1　太さが変わる弦の、いちばん低い音 ══════════════════════════════
def zeros_J(nu, count):
    f = lambda q: special.jv(nu, q)  # noqa: E731
    out, q = [], 0.3
    while len(out) < count:
        if f(q) * f(q + 0.2) < 0:
            out.append(optimize.brentq(f, q, q + 0.2))
        q += 0.2
    return np.array(out)


zz = zeros_J(1 / 3, 1500)
Lam = 2.25 * zz**2
# 弦を細かい差分に分けた固有値の問題（ベッセル関数を使わない道）
M = 1500
h = 1 / M
xg = np.arange(1, M) * h
ev = linalg.eigh_tridiagonal(2 / h**2 / xg, -1 / h**2 / np.sqrt(xg[1:] * xg[:-1]), select="i", select_range=(0, 2))[0]
check("発展1(1) Λ_n = (9/4)α_n² が、弦を差分に分けた固有値と一致", all(near(ev[i], Lam[i], 1e-3) for i in range(3)))
xs, b, kap = sp.symbols("x b kappa", positive=True)
sv = sp.symbols("s", positive=True)
# v に具体的な関数（s², s³, e^s）を入れて、本文の s の式と比べる
good = True
for vf in (sv**2, sv**3, sp.exp(sv)):
    sx = b * xs ** sp.Rational(3, 2)
    L = sp.diff(sp.sqrt(xs) * vf.subs(sv, sx), xs, 2) + kap**2 * xs * sp.sqrt(xs) * vf.subs(sv, sx)
    R = (sv**2 * sp.diff(vf, sv, 2) + sv * sp.diff(vf, sv) + (4 * kap**2 / (9 * b**2) * sv**2 - sp.Rational(1, 9)) * vf).subs(sv, sx)
    good &= zero(L * sp.Rational(4, 9) * xs ** sp.Rational(3, 2) - R)
    X1 = sp.diff(sp.sqrt(xs) * vf.subs(sv, sx), xs)
    good &= zero(X1 - (vf / (2 * sp.sqrt(xs)) + 3 * b / 2 * xs * sp.diff(vf, sv)).subs(sv, sx))
    X2 = sp.diff(X1, xs)
    good &= zero(X2 - (-vf / (4 * xs ** sp.Rational(3, 2)) + 9 * b / 4 * sp.diff(vf, sv) + 9 * b**2 / 4 * xs ** sp.Rational(3, 2) * sp.diff(vf, sv, 2)).subs(sv, sx))
check("発展1(1) X′、X″ と、(4/9)x^{3/2} をかけた s の式", good)
lo = 1e-6
check("発展1(1) 左の端で √x J_{1/3} ∝ x、√x N_{1/3} → 0でない定数",
      near(math.sqrt(2 * lo) * special.jv(1 / 3, (2 * lo) ** 1.5) / (math.sqrt(lo) * special.jv(1 / 3, lo**1.5)), 2, 1e-4)
      and near(math.sqrt(2 * lo) * special.yv(1 / 3, (2 * lo) ** 1.5) / (math.sqrt(lo) * special.yv(1 / 3, lo**1.5)), 1, 1e-4))
xi, et = sp.symbols("xi eta", positive=True)
S1 = sp.integrate(xi * (1 - xi) * xi, (xi, 0, 1))
half = sp.integrate(sp.integrate((xi * (1 - et)) ** 2 * xi * et, (xi, 0, et)), (et, 0, 1))
check("発展1(2) S_1 = 1/12、S_2 = 1/336（積分）", S1 == sp.Rational(1, 12) and 2 * half == sp.Rational(1, 336))
rng = np.random.default_rng(27)
P, Q = rng.random(400000), rng.random(400000)
G2 = (np.minimum(P, Q) * (1 - np.maximum(P, Q))) ** 2 * P * Q
check("発展1(2) S_2 を乱数の点の平均で（1% 以内）", near(G2.mean(), 1 / 336, 1.5e-2))
tail = 1 / (2.25 * pi**2 * 1500)
check("発展1(2) 零点から直接足した和とも一致", near((1 / Lam).sum() + tail, 1 / 12, 1e-5) and near((1 / Lam**2).sum(), 1 / 336, 1e-6))
check("発展1(2) (28 − 48 + 21)/168 = 1/168", sp.Rational(1, 6) - sp.Rational(2, 7) + sp.Rational(1, 8) == sp.Rational(1, 168) == sp.Rational(28 - 48 + 21, 168))
L1 = Lam[0]
check("発展1(3) 与えた値：√336 = 18.33、α_1 = 2.903、2.903² = 8.427、π² = 9.870", rnd(math.sqrt(336), "18.33") and rnd(zz[0], "2.903") and rnd(2.903**2, "8.427") and rnd(pi**2, "9.870"))
check("発展1(3) Λ_1 = 18.96、18.33 < Λ_1 < 28、Λ_1 > 12", rnd(L1, "18.96") and rnd(2.25 * 8.427, "18.96") and math.sqrt(336) < L1 < 28 and 336 / 12 == 28)
check("発展1(3) 下限は角振動数で 0.983 倍（2%）、上限は 1.22 倍（22%）", rnd(math.sqrt(math.sqrt(336) / L1), "0.983") and rnd(math.sqrt(28 / L1), "1.22"))
check("発展1(3) 捨てた分 0.07 倍、あとの項 0.58 倍", rnd(L1**2 / 336 - 1, "0.07") and rnd(L1 / 12 - 1, "0.58") and rnd(18.96**2 / 336 - 1, "0.07") and rnd(18.96 / 12 - 1, "0.58"))
check("発展1(3) 同じ全質量の一様な弦 2π² = 19.74、振動数の比 0.980", rnd(2 * pi**2, "19.74") and rnd(math.sqrt(L1 / (2 * pi**2)), "0.980"))
pk = optimize.minimize_scalar(lambda q: -math.sqrt(q) * special.jv(1 / 3, 2 / 3 * math.sqrt(L1) * q**1.5), bounds=(0.2, 0.9), method="bounded").x
check("発展1 図1：山は 0.57L（0.568）", rnd(pk, "0.57") and rnd(pk, "0.568"))


def ser(q):
    s, t = 0.0, 1.0
    for k in range(30):
        s += t
        t *= -(18.95627 * q**3 / 9) / ((k + 1) * (k + 4 / 3))
    return q * s


cst = ser(0.5) / (math.sqrt(0.5) * special.jv(1 / 3, 2 / 3 * math.sqrt(L1) * 0.5**1.5))
check("発展1 図1：級数の曲線 = √x J_{1/3}、右端で0", all(near(ser(q), cst * math.sqrt(q) * special.jv(1 / 3, 2 / 3 * math.sqrt(L1) * q**1.5), 1e-4) for q in (0.1, 0.3, 0.7, 0.9)) and abs(ser(1.0)) < 1e-5)
check("発展1 確かめ（極限）：ω_n の間隔 (3π/2) = π ÷ 片道の時間 2/3", near(quad(lambda q: math.sqrt(q), 0, 1), 2 / 3) and near(1.5 * (zz[-1] - zz[-2]), 1.5 * pi, 1e-6))
check("発展1 確かめ（数値）：α_2 = 6.033、Λ_2 = 81.9、2項で 0.002931（98% をこえる）、1/336 = 0.002976",
      rnd(zz[1], "6.033") and rnd(Lam[1], "81.9") and rnd(1 / 18.96**2 + 1 / 81.9**2, "0.002931") and rnd(1 / 336, "0.002976") and 0.98 < 336 * (1 / L1**2 + 1 / Lam[1] ** 2) < 1)
check("発展1 誤り：2倍を忘れると S_2 = 1/672、下限 25.9 > 18.96", half == sp.Rational(1, 672) and rnd(math.sqrt(672), "25.9"))
check("発展1 誤り：重みなしの ∫G(x,x)dx = L²/(6T)", sp.integrate(xi * (1 - xi), (xi, 0, 1)) == sp.Rational(1, 6))

# ══ 発展2　引き戻されながら広がる粒 ══════════════════════════════════
D, al, x0, t = sp.symbols("D alpha x_0 t", positive=True)
x = sp.symbols("x", real=True)
op = lambda u: D * sp.diff(u, x, 2) + al * sp.diff(x * u, x)  # noqa: E731
us = sp.sqrt(al / (2 * sp.pi * D)) * sp.exp(-al * x**2 / (2 * D))
check("発展2(1) u_s は時刻によらず、流れが0、全体の量が1", zero(op(us) / us) and zero((-D * sp.diff(us, x) - al * x * us) / us) and sp.simplify(sp.integrate(us, (x, -sp.oo, sp.oo))) == 1)
xx = x * sp.sqrt(al / (2 * D))
check("発展2(1) e^{−ξ²}H_n(ξ)e^{−nαt} が解（n = 0〜4）", all(zero((op(sp.exp(-xx**2) * sp.hermite(n, xx)) + n * al * sp.exp(-xx**2) * sp.hermite(n, xx)) * sp.exp(xx**2)) for n in range(5)))
z = sp.symbols("z", real=True)
yf = z**3 + 2 * z
check("発展2(1) (e^{−ξ²}y)″ と (ξe^{−ξ²}y)′ の式", zero(sp.diff(sp.exp(-z**2) * yf, z, 2) * sp.exp(z**2) - (sp.diff(yf, z, 2) - 4 * z * sp.diff(yf, z) + (4 * z**2 - 2) * yf))
      and zero(sp.diff(z * sp.exp(-z**2) * yf, z) * sp.exp(z**2) - (z * sp.diff(yf, z) + (1 - 2 * z**2) * yf)))
c1 = x0 * sp.exp(-al * t)
u2 = us.subs(x, x - c1)
check("発展2(2) ずらした山 u_s(x − x0e^{−αt}) が解", zero((sp.diff(u2, t) - op(u2)) / u2))
s_ = 0.7
check("発展2(2) 母関数の和 = e^{−(ξ−s)²}", all(near(math.exp(-w * w) * sum(special.eval_hermite(n, w) * s_**n / math.factorial(n) for n in range(50)), math.exp(-((w - s_) ** 2)), 1e-10) for w in (-1.2, 0.3, 1.9)))
V = D / al * (1 - sp.exp(-2 * al * t))
u3 = sp.exp(-((x - c1) ** 2) / (2 * V)) / sp.sqrt(2 * sp.pi * V)
check("発展2(3) 中心 x0e^{−αt}、幅の2乗 (D/α)(1−e^{−2αt}) の山が解（1点から）", zero((sp.diff(u3, t) - op(u3)) / u3))
check("発展2(3) 短い時間 2Dt、長い時間 D/α", sp.limit(V / t, t, 0) == 2 * D and sp.limit(V, t, sp.oo) == D / al)
check("発展2 確かめ：dV/dt = 2D − 2αV = 2De^{−2αt}", zero(sp.diff(V, t) - (2 * D - 2 * al * V)) and zero(sp.diff(V, t) - 2 * D * sp.exp(-2 * al * t)))
check("発展2(3) ξ² = (H_2 + 2H_0)/4、ξ = H_1/2", zero(z**2 - (sp.hermite(2, z) + 2) / 4) and zero(z - sp.hermite(1, z) / 2))
# 粒を1つずつ動かす計算（引き戻しとでたらめな一歩）でも平均と幅を確かめる
N, dt, T_ = 200000, 2e-3, 0.6
pos = np.full(N, 1.5)
for _ in range(int(T_ / dt)):
    pos += -pos * dt + math.sqrt(2 * 0.4 * dt) * rng.standard_normal(N)
check("発展2(3) 粒を動かす計算：中心と幅の2乗（1% 以内、α = 1、D = 0.4、t = 0.6）", near(pos.mean(), 1.5 * math.exp(-T_), 1e-2) and near(pos.var(), 0.4 * (1 - math.exp(-2 * T_)), 1.2e-2))
xp, qq, mm = sp.symbols("x q mu", positive=True)
opp = D * sp.diff(xp ** (-qq), xp, 2) + al * sp.diff(xp * xp ** (-qq), xp) + mm * xp ** (-qq)
check("発展2 誤り：止まらない解は遠くで |ξ|^{−1−μ/α}", sp.simplify((sp.expand(sp.simplify(opp * xp**qq)).coeff(xp, 0)).subs(qq, 1 + mm / al)) == 0)
# n = 0.5（μ = 0.5α）の偶関数の解が、べきで減ることを数値で
kum = lambda w, m_: math.exp(-w * w) * special.hyp1f1(-m_ / 2, 0.5, w * w)  # noqa: E731
check("発展2 誤り：μ = 0.5α では u ∝ |ξ|^{−1.5}", near(math.log(kum(20, 0.5) / kum(10, 0.5)) / math.log(2), -1.5, 1e-2))

# ══ 発展3　接地した2枚の板のあいだの線電荷（d = 1、λ/ε0 = 1）═══════════════
z0 = 0.3
ser3 = lambda p, w: sum(math.sin(m * pi * z0) * math.sin(m * pi * w) * math.exp(-m * pi * abs(p)) / (m * pi) for m in range(1, 600))  # noqa: E731
clo = lambda p, w, a=z0: math.log((math.cosh(pi * p) - math.cos(pi * (w + a))) / (math.cosh(pi * p) - math.cos(pi * (w - a)))) / (4 * pi)  # noqa: E731
check("発展3(1)(2) 級数 = 閉じた形", all(near(ser3(*p), clo(*p), 1e-9) for p in ((0.2, 0.6), (0.7, 0.25), (-0.4, 0.9))))
p_, w_, a_ = sp.symbols("p w a", real=True)
F = sp.log((sp.cosh(sp.pi * p_) - sp.cos(sp.pi * (w_ + a_))) / (sp.cosh(sp.pi * p_) - sp.cos(sp.pi * (w_ - a_)))) / (4 * sp.pi)
lap = sp.lambdify((p_, w_, a_), sp.diff(F, p_, 2) + sp.diff(F, w_, 2))
check("発展3(2) 閉じた形はラプラス方程式を満たし、板で0", all(abs(lap(*p, 0.3)) < 1e-9 for p in ((0.2, 0.6), (0.7, 0.25))) and abs(clo(0.4, 0.0)) < 1e-12 and abs(clo(0.4, 1.0)) < 1e-12)
rr = 1e-3
flux = quad(lambda th: -(clo((rr + 1e-6) * math.cos(th), z0 + (rr + 1e-6) * math.sin(th)) - clo((rr - 1e-6) * math.cos(th), z0 + (rr - 1e-6) * math.sin(th))) / 2e-6 * rr, 0, 2 * pi)
check("発展3(2) 線のまわりの流束が λ/ε0", near(flux, 1.0, 1e-4))
check("発展3(2) 近く：−ln s/(2π) + ln((2d/π) sin(πz0/d))/(2π)", all(abs(clo(1e-4 * math.cos(u), z0 + 1e-4 * math.sin(u)) - (-math.log(1e-4) + math.log(2 / pi * math.sin(pi * z0))) / (2 * pi)) < 1e-3 for u in (0.2, 1.5, 4.0)))
check("発展3(2) 遠く：(1/π) sin sin e^{−π|x|/d}、e^{−π} = 0.043", near(clo(3.0, 0.45), math.sin(pi * z0) * math.sin(pi * 0.45) * math.exp(-3 * pi) / pi, 1e-3) and rnd(math.exp(-pi), "0.043"))
f2 = lambda u: 0.5 * math.log((math.cosh(pi * u) + 1) / (math.cosh(pi * u) - 1))  # noqa: E731
check("発展3 図2：z0 = d/2 の3本の曲線（x = 0.5d で遠くの形と 2% 以内、x = 0.05d で近くの形と 1% 以内）",
      near(f2(0.3), 2 * pi * clo(0.3, 0.5, 0.5), 1e-12) and near(2 * math.exp(-pi * 0.5), f2(0.5), 0.02) and near(math.log(2 / (pi * 0.05)), f2(0.05), 0.01))
sig = lambda u, a=z0: -(clo(u, 1e-5, a) - clo(u, 0.0, a)) / 1e-5  # noqa: E731
tot = quad(sig, -10, 10, points=[0])
check("発展3(3) 下の板の電荷の合計 −(1 − z0/d) = −0.7", near(tot, -0.7, 1e-4))
check("発展3(3) Σ sin(nθ)/n = (π−θ)/2", all(abs(sum(math.sin(n * th) / n for n in range(1, 200001)) - (pi - th) / 2) < 1e-4 for th in (0.4, pi * z0, 2.7)))
check("発展3(3) 項ごと：σ の級数と、∫e^{−nπ|x|/d}dx = 2d/(nπ)", near(sig(0.3), -sum(math.sin(n * pi * z0) * math.exp(-n * pi * 0.3) for n in range(1, 200)), 1e-4) and near(2 * quad(lambda u: math.exp(-3 * pi * u), 0, 10), 2 / (3 * pi)))
big = 400.0
one = lambda u, w, a: math.log((u * u + (w + a) ** 2) / (u * u + (w - a) ** 2)) / (4 * pi)  # noqa: E731
check("発展3 確かめ（極限）：d → ∞ で1枚の板の像", near(clo(1.1 / big, 0.7 / big, 0.5 / big), one(1.1, 0.7, 0.5), 1e-4))
check("発展3 確かめ（数値）：まん中で −1/2、2枚の合計は −1", near(quad(lambda u: sig(u, 0.5), -10, 10, points=[0]), -0.5, 1e-4) and near(quad(lambda u: sig(u, 0.7), -10, 10, points=[0]) + tot, -1, 1e-4))

# ══ 発展4　点・線・面のせん光（c = 1.7）══════════════════════════════
c = 1.7
line = lambda s, tt: c / (2 * pi * math.sqrt(c * c * tt * tt - s * s)) if c * tt > s else 0.0  # noqa: E731
sg = 0.004
gau = lambda u: math.exp(-u * u / (2 * sg * sg)) / (sg * math.sqrt(2 * pi))  # noqa: E731  δ を細い山でならす


def line_num(s, tt):
    zc = math.sqrt(max((c * tt) ** 2 - s * s, 0))
    return 2 * quad(lambda w: gau(tt - math.hypot(s, w) / c) / (4 * pi * math.hypot(s, w)), 0, 6, points=[zc] if zc else None, limit=2000)


def plane_num(h_, tt):
    sc = math.sqrt(max((c * tt) ** 2 - h_ * h_, 0))
    return quad(lambda w: gau(tt - math.hypot(h_, w) / c) / (4 * pi * math.hypot(h_, w)) * 2 * pi * w, 0, 6, points=[sc] if sc else None, limit=2000)


check("発展4(1) 線：点の波を直接足した値と一致（届く前は0）", near(line_num(0.6, 1.0), line(0.6, 1.0), 1e-3) and abs(line_num(1.2, 0.5)) < 1e-9)
check("発展4(1) 面：c/2（届く前は0）", near(plane_num(0.6, 1.0), c / 2, 1e-3) and abs(plane_num(1.2, 0.5)) < 1e-9)
check("発展4(2) 線の尾：ct = 1.1s → 1.5s で ψ は 0.41 倍。1/R の分は 0.73 倍だけで、残りは同じ時間に届く長さ dz'/dR = R/z' の分",
      rnd(line(1.0, 1.5 / c) / line(1.0, 1.1 / c), "0.41") and rnd(1.1 / 1.5, "0.73") and near(line(1.0, 1.5 / c) / line(1.0, 1.1 / c), 1.1 / 1.5 * (1.5 / math.sqrt(1.25)) / (1.1 / math.sqrt(0.21)), 1e-9))
check("発展4(2) 線の尾：ct ≫ s で 1/(2πt)", near(line(0.5, 60), 1 / (2 * pi * 60), 1e-4))
check("発展4(3) ∬ψ dxdy = c²t", near(quad(lambda s: 2 * pi * s * line(s, 1.0), 0, c * (1 - 1e-12), limit=2000), c * c, 1e-4))
Ts, k_, cs = sp.symbols("t k c", positive=True)
pt = cs * sp.sin(cs * k_ * Ts) / k_
check("発展4(3) ψ̃ = c sin(ckt)/k：式を満たし、直後の速さ c²、k → 0 で c²t", zero(sp.diff(pt, Ts, 2) + cs**2 * k_**2 * pt) and sp.diff(pt, Ts).subs(Ts, 0) == cs**2 and sp.limit(pt, k_, 0) == cs**2 * Ts)


def Jint(s, ct, dl=0.03):
    """弱い減衰 e^{−δk} をかけた ∫J_0(ks) sin(kct) dk を、周期ごとに数値で足す。"""
    ks = np.linspace(0, 20 / dl, 2000001)
    y = special.j0(ks * s) * np.sin(ks * ct) * np.exp(-dl * ks)
    return integrate.simpson(y, x=ks)


v0 = [2 * Jint(s, ct, 0.02) - Jint(s, ct, 0.04) for s, ct in ((1.1, 2.3), (1.1, 0.6))]
check("発展4(3) 積分の値：ct > s で 1/√(c²t²−s²)、ct < s で0", near(v0[0], 1 / math.sqrt(2.3**2 - 1.1**2), 2e-3) and abs(v0[1]) < 2e-3)
check("発展4(3) J_0 の向きの積分", all(near(quad(lambda a: math.cos(w * math.cos(a)), 0, 2 * pi) / (2 * pi), special.j0(w), 1e-9) for w in (0.7, 3.1, 8.0)))
dl, A = sp.symbols("delta A", positive=True)
K = sp.symbols("K", positive=True)
check("発展4 確かめ（極限）：∫sin(kct)e^{−δk}dk = ct/(c²t²+δ²)", zero(sp.integrate(sp.sin(K * A) * sp.exp(-dl * K), (K, 0, sp.oo)) - A / (A**2 + dl**2)))
check("発展4 誤り：片側だけなら ∬ψ = c²t/2", near(0.5 * c * c, c * c / 2))
check("発展4 もう一歩：点 ∫G dV = c²t、面 (c/2)·2ct = c²t", near(quad(lambda r: 4 * pi * r * r * gau(1.0 - r / c) / (4 * pi * r), 0, 4, points=[c]), c * c, 1e-4) and near(c / 2 * 2 * c, c * c))

# ══ 発展5　球の中のこだまと共鳴（a = 1、c = 1）═══════════════════════════
r, a, k = sp.symbols("r a k", positive=True)
Gk = sp.sin(k * (a - r)) / (4 * sp.pi * r * sp.sin(k * a))
check("発展5(1) G_k：r > 0 の式、球面で0、中心で 1/(4πr)", zero(sp.diff(r * Gk, r, 2) + k**2 * r * Gk) and Gk.subs(r, a) == 0 and sp.limit(r * Gk, r, 0) == 1 / (4 * sp.pi))
check("発展5(1) k → 0 で (1/4π)(1/r − 1/a)", zero(sp.limit(Gk, k, 0) - (1 / r - 1 / a) / (4 * sp.pi)))
kc, rq = 2.7 + 0.4j, 0.35
Gc = np.sin(kc * (1 - rq)) / (4 * pi * rq * np.sin(kc))
ech = sum(np.exp(1j * kc * (rq + 2 * j)) - np.exp(1j * kc * (2 * (j + 1) - rq)) for j in range(200)) / (4 * pi * rq)
check("発展5(2) 等比級数に開いた G_k（虚部が正の k）", abs(Gc - ech) < 1e-12)
sg5 = 0.03


def shells(rq, tq):
    gg = lambda u: math.exp(-u * u / (2 * sg5**2)) / (sg5 * math.sqrt(2 * pi))  # noqa: E731
    return sum(gg(tq - (rq + 2 * j)) - gg(tq - (2 * (j + 1) - rq)) for j in range(6)) / (4 * pi * rq)


def modes(rq, tq):
    return sum(math.sin(m * pi * rq) * math.sin(m * pi * tq) * math.exp(-((m * pi * sg5) ** 2) / 2) for m in range(1, 200)) / (2 * pi * rq)


check("発展5(3) モードの和 = 殻の列（7つの時刻）", all(abs(shells(rq, q_) - modes(rq, q_)) < 1e-9 for rq in (0.35, 0.8) for q_ in (0.36, 0.81, 1.2, 1.66, 2.34, 3.63, 4.4)))


def fd_ball(tq, n=2000):
    """χ = rψ の弦の式を差分で追う。中心の源は、はじめの速度 (1/4πr)·… を、細い山のはじめの形として与える（t = 0.2 の殻から出発）。"""
    x_ = np.linspace(0, 1, n + 1)
    dx = x_[1]
    pul = lambda u: np.exp(-(u**2) / (2 * sg5**2)) / (sg5 * math.sqrt(2 * pi)) / (4 * pi)  # noqa: E731
    old, cur = pul(0.2 - x_), pul(0.2 + dx - x_)
    for _ in range(int(round((tq - 0.2) / dx)) - 1):
        new = np.zeros_like(cur)
        new[1:-1] = cur[2:] + cur[:-2] - old[1:-1]
        old, cur = cur, new
    return x_, cur


ok5 = True
for tq in (1.5, 2.6, 3.4):
    x_, ch = fd_ball(tq)
    ref = np.array([w * shells(w, tq) for w in x_[1:]])
    ok5 &= np.max(np.abs(ch[1:] - ref)) < 2e-2 * np.max(np.abs(ref))
check("発展5(2) 波動方程式を差分で追った殻（はね返りの符号つき、t = 1.5, 2.6, 3.4）", ok5)
check("発展5(3) N_n = 2πa、φ_n(0) = nπ/a", near(4 * pi * quad(lambda s: math.sin(3 * pi * s) ** 2, 0, 1), 2 * pi, 1e-9) and near(math.sin(3 * pi * 1e-6) / 1e-6, 3 * pi, 1e-9))
check("発展5(3) 水の球：2a/c = 0.20 ms、f_1 = 5.0×10³ Hz", near(2 * 0.15 / 1500, 2.0e-4) and near(1500 / (2 * 0.15), 5.0e3))
check("発展5(3) 膜の振動の回数：2a/c で 0.766・1.757・2.755、4a/c で 1.531・3.514・5.509",
      all(rnd(z / pi, s) and rnd(z * 0.3183, s) and rnd(2 * z / pi, s2) for z, s, s2 in ((2.405, "0.766", "1.531"), (5.520, "1.757", "3.514"), (8.654, "2.755", "5.509"))))
zm = special.jn_zeros(0, 300)
rm = np.linspace(0, 1, 1001)
phm = special.j0(np.outer(zm, rm))
mem = lambda q: (2 * special.j1(zm * 0.1) / (zm * 0.1) / (zm * special.j1(zm) ** 2) * np.sin(zm * q)) @ phm  # 半径 0.1a のばちでたたいた膜（q = ct/a）
cor = lambda f, g: np.sum(f * g * rm) / math.sqrt(np.sum(f * f * rm) * np.sum(g * g * rm))  # 形の一致（1 なら同じ、−1 なら上下が逆）
check("発展5(3) 膜の形を直接くらべる：4a/c 後は上下が逆でほぼ同じ（−0.98 より −1 に近い）、2a/c 後は違う形、くり返すとくずれる",
      all(cor(mem(q), mem(q + 4)) < -0.98 and abs(cor(mem(q), mem(q + 2))) < 0.6 for q in (0.15, 0.3, 0.5, 0.8)) and abs(cor(mem(0.5), mem(48.5))) < 0.5)
check("発展5(3) 与えた零点", all(rnd(u, s) for u, s in zip(special.jn_zeros(0, 3), ("2.405", "5.520", "8.654"))))
kn, dk = 2 * pi, 1e-5
check("発展5 確かめ（数値）：共鳴の近くで −sin(k_n r)/(4πra(k−k_n))", near(math.sin((kn + dk) * (1 - rq)) / (4 * pi * rq * math.sin(kn + dk)), -math.sin(kn * rq) / (4 * pi * rq * dk), 1e-3)
      and near(2 * pi * math.sin(kn * rq) / rq / (2 * pi * (kn**2 - (kn + dk) ** 2)), -math.sin(kn * rq) / (4 * pi * rq * dk), 1e-3))
alt = -sum(np.exp(1j * np.conj(kc) * (rq - 2 * (j + 1))) - np.exp(-1j * np.conj(kc) * (rq + 2 * j)) for j in range(200)) / (4 * pi * rq)
check("発展5 誤り：逆のべき（虚部が負の k）に開くと、殻は t < 0（r − 2(j+1)a < 0、−(r+2ja) < 0）", abs(alt - np.conj(Gc)) < 1e-10)

# ══ 総合1　球形の部屋は、どの音に響くか ═══════════════════════════════
jl = lambda l, w, d=False: special.spherical_jn(l, w, d)  # noqa: E731


def roots(l, hi, n=4000):
    g_ = np.linspace(0.3, hi, n)
    f = jl(l, g_, True)
    return [optimize.brentq(lambda w: jl(l, w, True), g_[i], g_[i + 1]) for i in range(n - 1) if f[i] * f[i + 1] < 0]


R0, R1, R2 = roots(0, 12), roots(1, 12), roots(2, 12)
check("総合1(1) 端の項：Σ 直交 ∫R_1R_2r²dr = 0（l = 0 の一様な形と 4.493、l = 1 の2つ）", abs(quad(lambda s: jl(0, R0[0] * s) * s * s, 0, 1)) < 1e-12 and abs(quad(lambda s: jl(1, R1[0] * s) * jl(1, R1[1] * s) * s * s, 0, 1)) < 1e-12)
check("総合1(1) j_l(kr) が R の式を満たす（l = 0〜3、差分）", all(abs(((w + 1e-4) ** 0 * ((w + 5e-5) ** 2 * (jl(l, w + 1e-4) - jl(l, w)) - (w - 5e-5) ** 2 * (jl(l, w) - jl(l, w - 1e-4))) / 1e-8) - l * (l + 1) * jl(l, w) + w * w * jl(l, w)) < 1e-5 for l in range(4) for w in (0.8, 2.3)))
check("総合1(2) 最初の解 4.493・2.082・3.342", rnd(R0[0], "4.493") and rnd(R1[0], "2.082") and rnd(R2[0], "3.342"))
check("総合1(2) l ≧ 3 と、2番目からあとの解は 4.5 より大きい", R0[1] > 4.5 and R1[1] > 4.5 and R2[1] > 4.5 and all(roots(l, 12)[0] > 4.5 for l in range(3, 9)))
check("総合1(2) tan x = x、tan x = 2x/(2−x²)", near(math.tan(R0[0]), R0[0], 1e-8) and near(math.tan(R1[0]), 2 * R1[0] / (2 - R1[0] ** 2), 1e-8))
w = sp.symbols("w", positive=True)
j1 = sp.sin(w) / w**2 - sp.cos(w) / w
check("総合1(2) j_1′ = (2x cos x − (2−x²) sin x)/x³、j_0′ = (x cos x − sin x)/x²", zero(sp.diff(j1, w) - (2 * w * sp.cos(w) - (2 - w**2) * sp.sin(w)) / w**3) and zero(sp.diff(sp.sin(w) / w, w) - (w * sp.cos(w) - sp.sin(w)) / w**2))
fa = 340 / (2 * pi * 0.5)
check("総合1(2) c/(2πa) = 108.2 Hz、225・362・486 Hz", rnd(fa, "108.2") and [round(108.2 * float(s)) for s in ("2.082", "3.342", "4.493")] == [225, 362, 486] == [round(fa * u) for u in (R1[0], R2[0], R0[0])])
check("総合1(3) j_1 は壁まで増え続け、壁で傾き0", all(jl(1, u, True) > 0 for u in np.linspace(0.01, 2.08, 300)) and abs(jl(1, R1[0], True)) < 1e-12)
nv = np.array([0.36, 0.48, 0.8])
pt3 = np.array([0.2, -0.5, 0.3])
rad = np.linalg.norm(pt3)
check("総合1(3) x, y, z の形の和 = 軸 n の同じ形", near(sum(nv * pt3) * jl(1, 2.082 * rad) / rad, jl(1, 2.082 * rad) * (nv @ pt3) / (np.linalg.norm(nv) * rad), 1e-12) and near(np.linalg.norm(nv), 1))


def Ylm(l, m, th, ph):
    am = abs(m)
    p = (-1) ** am * special.lpmv(am, l, math.cos(th))  # (−1)^m をはずした P_l^m
    y = (-1) ** am * math.sqrt((2 * l + 1) / (4 * pi) * math.factorial(l - am) / math.factorial(l + am)) * p * np.exp(1j * am * ph)
    return y if m >= 0 else (-1) ** am * np.conj(y)


q1, q2 = (0.8, 0.5), (1.9, 3.7)
cg = math.cos(q1[0]) * math.cos(q2[0]) + math.sin(q1[0]) * math.sin(q2[0]) * math.cos(q1[1] - q2[1])
check("総合1(4) 加法定理（l = 0〜4）", all(abs(sum(np.conj(Ylm(l, m, *q2)) * Ylm(l, m, *q1) for m in range(-l, l + 1)) - (2 * l + 1) / (4 * pi) * special.eval_legendre(l, cg)) < 1e-12 for l in range(5)))
# (4) 中心の源：閉じた形（壁で傾き0）と、固有関数の和
kv, rv = 1.3, 0.45
B = (math.cos(kv) + kv * math.sin(kv)) / (kv * math.cos(kv) - math.sin(kv))
Gv = lambda s: (math.cos(kv * s) + B * math.sin(kv * s)) / (4 * pi * s)  # noqa: E731
xr = [optimize.brentq(lambda u: math.sin(u) - u * math.cos(u), (m + 0.5) * pi - 0.35, (m + 0.5) * pi) for m in range(1, 3000)]
Nl = lambda u: 0.5 * (1 - math.sin(2 * u) / (2 * u)) / u**2  # noqa: E731
summ = 1 / (4 * pi) / (1 / 3 * (0 - kv**2)) + sum(math.sin(u * rv) / (u * rv) * math.exp(-((u * 1e-3) ** 2)) / (4 * pi * Nl(u) * (u * u - kv * kv)) for u in xr)
check("総合1(4) 固有関数の和（一様な形を含む）= 中心の源の解", abs((Gv(1 + 1e-5) - Gv(1 - 1e-5)) / 2e-5) < 1e-6 and near(summ, Gv(rv), 5e-3))


def green_l(l, rp, rq, kq):
    """l ごとの r の部分のグリーン関数：つなぎの条件で（固有関数の和を使わない）。"""
    yl = lambda u, d=False: special.spherical_yn(l, u, d)  # noqa: E731
    lo_, hi_ = min(rp, rq), max(rp, rq)
    be = -jl(l, kq, True) / yl(kq, True)
    outer = lambda s: jl(l, kq * s) + be * yl(kq * s)  # noqa: E731
    return -jl(l, kq * lo_) * outer(hi_) / (be / kq)


for l in (1, 2):
    rt = roots(l, 700, 60000)
    s4 = sum(jl(l, u * 0.7) * jl(l, u * 0.4) / (quad(lambda s: jl(l, u * s) ** 2 * s * s, 0, 1, limit=800) if u < 40 else 0.5 * (1 - l * (l + 1) / u**2) * jl(l, u) ** 2) / (u * u - 2.6**2) for u in rt)
    check(f"総合1(4) l = {l} の和 = つなぎの条件で作った解", near(s4, green_l(l, 0.7, 0.4, 2.6), 3e-3))
check("総合1(5) j_l(0) = 0（l ≧ 1）で、1/(k_11²−k²) の項の大きさは壁ぎわで最大", all(abs(jl(l, 0.0)) < 1e-15 for l in range(1, 6)) and jl(1, R1[0]) > max(jl(1, R1[0] * u) for u in np.linspace(0, 0.99, 50)))
check("総合1(6) k²∫ψ dV = −1、低い振動数で ψ ≈ −1/(k²V)", near(kv**2 * quad(lambda s: 4 * pi * s * s * Gv(s), 0, 1), -1, 1e-8))
ks = 0.03
Bs = (math.cos(ks) + ks * math.sin(ks)) / (ks * math.cos(ks) - math.sin(ks))
check("総合1(6) k = 0.03/a で、−1/(k²V) と 0.5% 以内", near((math.cos(ks * 0.8) + Bs * math.sin(ks * 0.8)) / (4 * pi * 0.8), -3 / (4 * pi * ks**2), 5e-3))
k9 = 0.1
B9 = (math.cos(k9) + k9 * math.sin(k9)) / (k9 * math.cos(k9) - math.sin(k9))
G9 = lambda s: (math.cos(k9 * s) + B9 * math.sin(k9 * s)) / (4 * pi * s)  # noqa: E731
U9 = -3 / (4 * pi * k9**2)
check("総合1(6) 源の近く：1/(4πr) を引けば −1/(k²V) と 2% 以内（r = 0.003a〜a）、距離 k²V/(4π) では2つの分が同じ大きさ",
      all(near(G9(s) - 1 / (4 * pi * s), U9, 2e-2) for s in (0.003, 0.01, 0.1, 1.0)) and near(1 / (4 * pi * (k9**2 / 3)), -U9) and near(G9(0.3), U9, 2e-2) and not near(G9(0.01), U9, 0.2))
s3, sb = 30 ** (1 / 3), (90 / (4 * pi)) ** (1 / 3)
check("総合1(7) 3.11 m・1.93 m、55 Hz・58 Hz", rnd(s3, "3.11") and rnd(sb, "1.93") and rnd(340 / (2 * 3.11), "55") and rnd(340 / (2 * s3), "55") and rnd(2.082 * 340 / (2 * pi * 1.93), "58") and rnd(R1[0] * 340 / (2 * pi * sb), "58"))
rb, rs = 1 / (2 * (4 * pi / 3) ** (1 / 3)), R1[0] / (2 * pi)
check("総合1 確かめ：1辺 1.61a、0.310・0.331（7% 以内）、2.5×3×4 m で 43 Hz", rnd((4 * pi / 3) ** (1 / 3), "1.61") and rnd(rb, "0.310") and rnd(rs, "0.331") and 1 - rb / rs < 0.07 and rnd(340 / 8, "43") and near(3 * 4 * 2.5, 30))
check("総合1 確かめ（極限）：tan x と 2x/(2−x²) の x³ の係数 1/3・1/2", sp.series(sp.tan(w), w, 0, 5).removeO().coeff(w, 3) == sp.Rational(1, 3) and sp.series(2 * w / (2 - w**2), w, 0, 5).removeO().coeff(w, 3) == sp.Rational(1, 2))
check("総合1 誤り：ψ = 0 の壁なら x = π で 340 Hz（l = 1 の 4.493 より低い）", rnd(108.2 * pi, "340") and near(jl(0, pi), 0, abs_=1e-12) and pi < 4.493)
inv = [optimize.brentq(lambda u: jl(1, R1[0] * u) - C * jl(1, R1[0]), 1e-6, 1) for C in (0.2, 0.4, 0.6, 0.8)]
check("総合1 図1：等しい線の始まり（z 軸の上）が増える順で、部屋の中にある", all(0 < u < 1 for u in inv) and inv == sorted(inv) and rnd(R1[0], "2.0816"))

# ══ 総合2　太鼓を押す・はなす・たたく（a = S = ρ = 1）═══════════════════
al0 = special.jn_zeros(0, 5000)
J1 = special.j1(al0)
check("総合2 与えた値：2.405・5.520・0.5191・−0.3403・3.832", rnd(al0[0], "2.405") and rnd(al0[1], "5.520") and rnd(J1[0], "0.5191") and rnd(J1[1], "-0.3403") and rnd(special.jn_zeros(1, 1)[0], "3.832"))
check("総合2 与えた積分2つ", all(near(quad(lambda s: special.j0(al0[i] * s) ** 2 * s, 0, 1), J1[i] ** 2 / 2, 1e-9) for i in range(4)) and near(quad(lambda s: special.j0(3.3 * s) * s, 0, 0.6), 0.6 / 3.3 * special.j1(3.3 * 0.6), 1e-9))
bb, Fs, Ss = sp.symbols("b F S", positive=True)
uo = Fs / (2 * sp.pi * Ss) * sp.log(a / r)
ui = Fs / (2 * sp.pi * Ss) * (sp.log(a / bb) + sp.Rational(1, 2) - r**2 / (2 * bb**2))
check("総合2(1)(2) つり合い、つながり、中心のずれ", zero(Fs + 2 * sp.pi * r * Ss * sp.diff(uo, r)) and zero(Ss / r * sp.diff(r * sp.diff(ui, r), r) + Fs / (sp.pi * bb**2)) and zero((ui - uo).subs(r, bb)) and zero(sp.diff(ui - uo, r).subs(r, bb)) and zero(ui.subs(r, 0) - Fs / (2 * sp.pi * Ss) * (sp.log(a / bb) + sp.Rational(1, 2))))
Cn = 1 / (pi * al0**2 * J1**2)
check("総合2(3) Σ C_nφ_n(r) = ln(a/r)/(2π)", all(near(float(np.sum(Cn * special.j0(al0 * s))), math.log(1 / s) / (2 * pi), 2e-3) for s in (0.25, 0.4, 0.75)))
check("総合2(3) C_1 を、ln(1/r) の積分を直接計算した値と比べる", near(quad(lambda s: math.log(1 / s) / (2 * pi) * special.j0(al0[0] * s) * 2 * pi * s, 0, 1) / (pi * J1[0] ** 2), Cn[0], 1e-8))
rC, rBn = Cn[1] / Cn[0], (al0[0] / al0[1]) * (J1[0] / J1[1]) ** 2
check("総合2(4) C_2/C_1 = 0.665² = 0.44", rnd(rC, "0.44") and rnd(math.sqrt(rC), "0.665") and rnd(2.405 * 0.5191 / (5.520 * 0.3403), "0.665"))
check("総合2(5) B_2/B_1 = 1.01、比の比 α_2/α_1 = 2.30、1.01/0.44 = 2.3", rnd(rBn, "1.01") and near(rBn / rC, al0[1] / al0[0], 1e-12) and rnd(5.520 / 2.405, "2.30") and rnd(1.01 / 0.44, "2.3"))


def strike(tq, eps, n=1500):
    """膜の式を差分で追う（半径 eps の円に一様な速度、力積1）。中心の近くを避けた半径でのずれを返す。"""
    dr = 1 / n
    rc = (np.arange(n) + 0.5) * dr
    rf = np.arange(n + 1) * dr
    vel = np.where(rc < eps, 1.0, 0.0)
    vel /= np.sum(vel * 2 * pi * rc * dr)
    dtt = 0.4 * dr
    u = np.zeros(n)
    steps = int(round(tq / dtt))
    for i in range(steps):
        gr = np.zeros(n + 1)
        gr[1:-1] = (u[1:] - u[:-1]) / dr
        gr[-1] = -u[-1] / (dr / 2)
        acc = (rf[1:] * gr[1:] - rf[:-1] * gr[:-1]) / (rc * dr)
        vel = vel + acc * dtt * (0.5 if i == 0 else 1.0)
        u = u + vel * dtt
    return rc, u, steps * dtt


rc, u_, te = strike(0.9, 0.2)
fac = lambda y: 2 * special.j1(y) / y  # noqa: E731
Bn = fac(al0[:400] * 0.2) / (pi * al0[:400] * J1[:400] ** 2)
mod = np.array([float(np.sum(Bn * special.j0(al0[:400] * s) * np.sin(al0[:400] * te))) for s in rc[::100]])
check("総合2(5)(7) B_n·2J_1(x)/x の和 = 膜の式を差分で追ったずれ（b = 0.2a、t = 0.9）", np.max(np.abs(u_[::100] - mod)) < 0.02 * np.max(np.abs(mod)))
check("総合2(6) J_m(0) = 0、r_0 = 0.436a で φ_2 = 0", all(special.jv(m, 0.0) == 0 for m in range(1, 7)) and rnd(al0[0] / al0[1], "0.436") and abs(special.j0(al0[1] * 2.405 / 5.520)) < 1e-3)
En = [0.5 * (1 / (pi * al0[i] * J1[i] ** 2) * al0[i]) ** 2 * quad(lambda s: special.j0(al0[i] * s) ** 2 * 2 * pi * s, 0, 1) for i in range(3)]
check("総合2(7) E_n = I²/(2πa²ρJ_1²)、E_2/E_1 = 2.33、n とともに増える", all(near(En[i], 1 / (2 * pi * J1[i] ** 2), 1e-9) for i in range(3)) and rnd(En[1] / En[0], "2.33") and rnd((0.5191 / 0.3403) ** 2, "2.33") and all(np.diff(1 / J1[:200] ** 2) > 0))
check("総合2(7) J_1(α_n)² ≈ 2/(πα_n)", near(J1[9] ** 2, 2 / (pi * al0[9]), 1e-3))
check("総合2(7) 面の中の平均 2J_1(x)/x", all(near(quad(lambda s: special.j0(al0[i] * s) * 2 * s, 0, 0.1) / 0.1**2, fac(al0[i] * 0.1), 1e-9) for i in range(4)))
check("総合2(7) 38.32、n ≦ 1 + 35.9/3.14 = 12.4", rnd(3.832 / 0.1, "38.32") and rnd(38.32 - 2.405, "35.9") and rnd(1 + 35.9 / 3.14, "12.4") and rnd(1 + (38.32 - 2.405) / pi, "12.4"))
check("総合2(7) 13番目からあとの係数は、大きさが 0.14 より小さいが、0ではない（いちばん大きいところで 0.13）", 0.125 < max(abs(fac(al0[12:400] * 0.1))) < 0.14 and min(fac(al0[:12] * 0.1)) > 0 > fac(al0[12] * 0.1))
check("総合2 確かめ：α_12 = 36.9、α_13 = 40.1 のあいだ", rnd(al0[11], "36.9") and rnd(al0[12], "40.1") and al0[11] < 38.32 < al0[12])
check("総合2 確かめ（極限）：b → a で F/(4πS)", zero(ui.subs(r, 0).subs(bb, a) - Fs / (4 * sp.pi * Ss)))
check("総合2 誤り：ω² の比 5.27、N の比 0.430、1.01² = 1.03、かけて 2.33", rnd((al0[1] / al0[0]) ** 2, "5.27") and rnd((J1[1] / J1[0]) ** 2, "0.430") and rnd(rBn**2, "1.03") and rnd(rBn**2 * (al0[1] / al0[0]) ** 2 * (J1[1] / J1[0]) ** 2, "2.33"))
f_C = (1.0, 0.442, 0.282, 0.207, 0.164, 0.135, 0.115)
f_B = (1.0, 1.014, 1.016, 1.017, 1.018, 1.018, 1.018)
f_M = (1.0, 0.983, 0.931, 0.857, 0.765, 0.660, 0.547)
bB = 1 / (al0 * J1**2)
check("総合2 図2 の棒の高さ", all(abs(Cn[i] / Cn[0] - f_C[i]) < 6e-4 and abs(bB[i] / bB[0] - f_B[i]) < 6e-4 and abs(bB[i] * fac(al0[i] * 0.1) / (bB[0] * fac(al0[0] * 0.1)) - f_M[i]) < 6e-4 for i in range(7)))

sys.exit(0 if ok_all else 1)
