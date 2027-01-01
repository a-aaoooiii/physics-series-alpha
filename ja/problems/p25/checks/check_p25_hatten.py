#!/usr/bin/env python3
"""問題集 第25巻「複素関数論」発展1〜5・総合1 の検算（丙）。
答え、解説の要になる途中の結果、「確かめ」「よくある誤り」「もう一歩」の数値を、解説の式をなぞらずに確かめる。
式は SymPy、値は数値（数値積分、有限の差、和の直接計算、円の上に並べた線電荷の連立方程式）で。
使い方: python3 -B ja/problems/p25/checks/check_p25_hatten.py   （各行が OK なら合格）"""
import cmath
import math
import sys

import mpmath as mp
import numpy as np
import sympy as sp

mp.mp.dps = 20
ok_all = True
rng = np.random.default_rng(20261226)
pi = math.pi
eps0 = 8.85e-12


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(u, v, rel=1e-6, abs_=0.0):
    return abs(u - v) <= max(abs_, rel * abs(v))


def rnd(x, s):
    """丸める前の値 x を四捨五入すると、本文に書いた値 s（"2.5e-5" のような文字列。書いた桁まで）に一致するか。"""
    m, _, e = s.lower().partition("e")
    e = int(e) if e else 0
    nd = len(m.split(".")[1]) if "." in m else 0
    return abs(math.floor(abs(x) / 10.0**e * 10**nd + 0.5) / 10**nd - abs(float(m))) < 1e-9 and (x < 0) == (float(m) < 0)


GX, GW = np.polynomial.legendre.leggauss(40)


def panels(n):
    """区間 0〜1 を等分し、それぞれに40点のガウス求積を置く（全部で約 n 点）"""
    k = max(1, n // 40)
    x = ((np.arange(k)[:, None] + (GX[None, :] + 1) / 2) / k).ravel()
    return x, np.tile(GW / (2 * k), k)


def seg(f, a, b, n=400):
    """線分 a→b にそった積分"""
    x, w = panels(n)
    return np.sum(w * f(a + (b - a) * x)) * (b - a)


def arc(f, R, t0, t1, n=4000):
    """原点が中心の円弧 R e^{iθ}（θ: t0→t1）にそった積分"""
    x, w = panels(n)
    q = R * np.exp(1j * (t0 + (t1 - t0) * x))
    return np.sum(w * f(q) * 1j * q) * (t1 - t0)


def deriv(f, q, h=1e-5):
    return (f(q + h) - f(q - h)) / (2 * h)


# ══ 発展1　溝の底から湧き出す水（m = h = 1 で数値） ══════════════════
T = "発展1"
Phi1 = lambda q: np.log(np.exp(pi * q) - 1) / pi - np.log(np.exp(pi * q)) / (2 * pi)
f1 = lambda q: 0.5 / np.tanh(pi * q / 2)
pts = [complex(a, b) for a, b in zip(rng.uniform(-1.5, 1.5, 20), rng.uniform(0.05, 0.95, 20))]
check(T + "(1) Φ を有限の差で微分すると (m/2h)coth(πz/2h)", all(near(deriv(Phi1, q), f1(q), 1e-7) for q in pts))
check(T + "(1) f = (m/2h)(w+1)/(w−1)", all(near(0.5 * (cmath.exp(pi * q) + 1) / (cmath.exp(pi * q) - 1), f1(q), 1e-12) for q in pts))
check(T + "(1) 溝は上半分の平面へ写る", all(cmath.exp(pi * q).imag > 0 for q in pts))
check(T + "(1) 下の壁・上の壁で F_y = 0", all(abs(f1(x + 0j).imag) < 1e-14 and abs(f1(x + 1j).imag) < 1e-13 for x in (-1.3, -0.2, 0.4, 2.0)))
check(T + "(1) すき間の近くの半円から出る量は m", near(arc(f1, 0.01, 0, pi).imag, 1, 1e-3))
check(T + "(1) すき間の近くで m/(πz)", near(f1(0.002 + 0.001j), 1 / (pi * (0.002 + 0.001j)), 1e-4))
check(T + "(1) 右の断面を通る量 m/2、左も m/2（虚部が流束）", near(seg(f1, 2 + 0j, 2 + 1j).imag, 0.5, 1e-9) and near(seg(f1, -2 + 1j, -2 + 0j).imag, 0.5, 1e-9))
check(T + "(1) 遠くの速さ ±m/(2h)", near(f1(8 + 0.3j), 0.5, 1e-9) and near(f1(-8 + 0.3j), -0.5, 1e-9))
check(T + "(2) 上の壁の速さ (m/2h)tanh(πx/2h)、真上で0", all(near(f1(x + 1j).real, 0.5 * math.tanh(pi * x / 2), 1e-12) for x in (-0.8, 0.3, 1.7)) and abs(f1(1j)) < 1e-15)
check(T + "(2) 差は (m/2h)·2/(w−1)", all(near(f1(q) - 0.5, 0.5 * 2 / (cmath.exp(pi * q) - 1), 1e-10) for q in pts))
xc = math.log(201) / pi
ys = np.linspace(0, 1, 201)
dev = lambda x: np.max(np.abs(f1(x + 1j * ys) - 0.5)) / 0.5
check(T + "(2) x = (h/π)ln201 で、溝の中の差の最大がちょうど1%（下の壁）", near(dev(xc), 0.01, 1e-9) and np.argmax(np.abs(f1(xc + 1j * ys) - 0.5)) == 0 and dev(xc * 0.999) > 0.01 > dev(xc * 1.001))
check(T + "(2) ln200 = ln2 + 2ln10 ≈ 5.30、ln201 との差は約0.005、x ≈ 1.7h（図の 1.688）", rnd(0.693 + 2 * 2.303, "5.30") and rnd(math.log(201 / 200), "0.005") and rnd(xc, "1.7") and rnd(xc, "1.688"))


def img(q, N=20000):
    n = np.arange(1, N + 1)
    return (1 / q + np.sum(2 * q / (q * q + 4.0 * n * n))) / pi + 2 * q / (4 * pi * N)  # 残りは ∫ で足す


check(T + "(3) 強さ 2m の湧き出しを 2inh に並べた和が、溝の中のどこでも (1) と一致", all(near(img(q), f1(q), 1e-7) for q in pts))
check(T + "(3) 組にした項 2z/(z²+4n²h²) = c/(h(c²+n²))", all(near(1 / (q - 2j * n) + 1 / (q + 2j * n), (q / 2) / ((q / 2) ** 2 + n * n), 1e-12) for q in pts for n in (1, 3)))
cc = 0.35 + 0.2j
check(T + "(3) Σ1/(n²+c²) = (π/c)coth(πc)（c は複素数）", near(complex(mp.nsum(lambda n: 1 / (n**2 + mp.mpc(cc) ** 2), [-mp.inf, mp.inf])), complex(mp.pi / mp.mpc(cc) * mp.coth(mp.pi * mp.mpc(cc))), 1e-8))
g1 = lambda s: pi / np.tan(pi * s) / (s * s + cc * cc)
small = lambda a, r=0.05: arc(lambda q: g1(q + a), r, 0, 2 * pi, 200) / (2j * pi)
check(T + "(3) 留数：n で 1/(n²+c²)", all(near(small(n), 1 / (n * n + cc * cc), 1e-9) for n in (0, 1, -3)))
check(T + "(3) 留数：±ic で −(π/2c)coth(πc)", all(near(small(s * 1j * cc), -pi / (2 * cc) / np.tanh(pi * cc), 1e-9) for s in (1, -1)))
sq = lambda N: [(N + 0.5) * complex(a, b) for a, b in ((-1, -1), (1, -1), (1, 1), (-1, 1), (-1, -1))]
per = lambda N: sum(seg(g1, p, q, 1200) for p, q in zip(sq(N)[:-1], sq(N)[1:]))
check(T + "(3) 正方形の積分は 8ℓ·2π/(ℓ²−|c|²) 以下で、0に近づく", all(abs(per(N)) <= 16 * pi * (N + .5) / ((N + .5) ** 2 - abs(cc) ** 2) for N in (1, 4, 12)) and abs(per(12)) < abs(per(1)))
ed = [abs(1 / cmath.tan(pi * complex(*p))) for N in (1, 2, 6) for q in np.linspace(-N - .5, N + .5, 801) for p in ((N + .5, q), (q, N + .5))]
check(T + "(3) 正方形の上で |cot πζ| ≤ 2（問題文で与えた）", max(ed) < 2)
check(T + "(3) 図2の流線：tan(πy/2) = tan(k)tanh(πx/2) の上で ψ = mk/π", all(near(Phi1(complex(x, 2 / pi * math.atan(math.tan(k) * math.tanh(pi * x / 2)))).imag, k / pi, 1e-9) for x in (0.2, 0.9) for k in (0.3, 1.1)))
u = sp.symbols("u")
check(T + " 確かめ：coth u ≈ 1/u + u/3、係数 πm z/(12h²) と (mz/2πh²)Σ1/n² から π²/6", sp.series(sp.coth(u), u, 0, 3).removeO().equals(1 / u + u / 3) and near((pi / 12) * 2 * pi, pi**2 / 6))
f_a = lambda q: cmath.exp(pi * q) / (cmath.exp(pi * q) - 1)
check(T + " 誤り1：吸いこみを忘れると、右の遠く m/h（2倍）、左の遠く0", near(f_a(8), 1, 1e-9) and abs(f_a(-8)) < 1e-9)
check(T + " 誤り2：係数 m/(2π)、−m/(4π) だと遠くの速さ m/(4h)、左右の合計 m/2", near(f1(8) / 2, 0.25, 1e-9) and near(2 * 0.25 * 1, 0.5))
one = lambda q: (1 / q + 1 / (q - 2j)) / pi
check(T + " 誤り3：像が1つだけだと、下の壁に下向き m/(2πh)、一様な速さの0.32倍", near(-one(0.001 + 0j).imag, -1 / (2 * pi), 1e-4) and rnd((1 / (2 * pi)) / 0.5, "0.32"))
f_b = lambda q: 1 / np.sinh(pi * q)
Phi_b = lambda q: (np.log(np.exp(pi * q) - 1) - np.log(np.exp(pi * q) + 1)) / pi
check(T + " もう一歩：真上に吸いこみを開けると (m/h)/sinh(πz/h)、遠くで0", all(near(deriv(Phi_b, q), f_b(q), 1e-6) for q in pts) and abs(f_b(6)) < 1e-7)
check(T + " もう一歩：一様な流れとの差は e^{−πx/h} の割合で消える", near((f1(3) - 0.5) / (f1(2) - 0.5), math.exp(-pi), 5e-3))

# ══ 発展2　切れ目をはさんで、行きと帰り ═══════════════════════════════
T = "発展2"
I2 = lambda s: mp.quad(lambda q: mp.e ** (s * q) / (1 + mp.e**q), [-mp.inf, 0, mp.inf])
check(T + "(1) I(s) = π/sin(πs)（s = 0.2, 0.5, 0.83）", all(near(I2(s), mp.pi / mp.sin(mp.pi * s), 1e-9) for s in (0.2, 0.5, 0.83)))


def zpow(q, s):
    th = np.angle(q) % (2 * pi)
    return np.abs(q) ** (s - 1) * np.exp(1j * (s - 1) * th)


s_ = 0.3
R_, e_ = 30.0, 0.02
f2 = lambda q: zpow(q, s_) / (1 + q)
big, sml = arc(f2, R_, 1e-12, 2 * pi - 1e-12), arc(f2, e_, 2 * pi - 1e-12, 1e-12)
ln = mp.quad(lambda x: x ** (s_ - 1) / (1 + x), [e_, 1, R_])
tot = (1 - cmath.exp(2j * pi * s_)) * float(ln) + big + sml
check(T + "(1) 4つの道の和は −2πi e^{iπs}", near(tot, -2j * pi * cmath.exp(1j * pi * s_), 1e-6))
check(T + "(1) 円の寄与は 2πR^s/(R−1)、2πε^s/(1−ε) 以下", abs(big) <= 2 * pi * R_**s_ / (R_ - 1) and abs(sml) <= 2 * pi * e_**s_ / (1 - e_))
check(T + "(1) 下側の値は上側の e^{2πis} 倍", near(zpow(2 * cmath.exp(-1e-9j), s_), 2 ** (s_ - 1) * cmath.exp(2j * pi * s_), 1e-7))
check(T + "(1) 留数 −e^{iπs}", near(zpow(np.complex128(-1), s_), -cmath.exp(1j * pi * s_), 1e-12))
check(T + "(2) Γ(s)Γ(1−s) = π/sin(πs)", all(near(mp.gamma(s) * mp.gamma(1 - s), mp.pi / mp.sin(mp.pi * s), 1e-12) for s in (0.1, 0.25, 0.6)))
check(T + "(2) Γ(1/4)Γ(3/4) = √2π ≈ 4.44", near(mp.gamma(0.25) * mp.gamma(0.75), math.sqrt(2) * pi, 1e-12) and rnd(math.sqrt(2) * pi, "4.44"))
J2 = lambda p: mp.quad(lambda x: 1 / (1 + x**p), [0, 1, 4, mp.inf])
check(T + "(3) J(p) = (π/p)/sin(π/p)（p = 1.6, 2, 3, 4, 9）", all(near(J2(p), mp.pi / p / mp.sin(mp.pi / p), 1e-7) for p in (1.6, 2, 3, 4, 9)))
Jc = lambda p: pi / p / math.sin(pi / p)
check(T + "(3) p→∞ で1、p→1 で 1/(p−1)", near(Jc(1e4), 1, 1e-6) and near(Jc(1.0001) * 0.0001, 1, 1e-3))
check(T + "(3) 1 より先の裾が面積のほとんど（p = 1.01）", near(mp.quad(lambda t: mp.e ** (-0.01 * t) / (1 + mp.e ** (-1.01 * t)), [0, 5, 100, mp.inf]) / Jc(1.01), 1, 1.5e-2))
check(T + " 確かめ（単位）：∫x^{s−1}/(a+x)dx = a^{s−1}I(s)", near(mp.quad(lambda q: mp.e ** (s_ * q) / (2.7 + mp.e**q), [-mp.inf, 0, mp.inf]), 2.7 ** (s_ - 1) * pi / math.sin(pi * s_), 1e-8))
check(T + " 確かめ（極限）：s→0 で 1/s、I(1−s) = I(s)", near(pi / math.sin(pi * 1e-4) * 1e-4, 1, 1e-6) and near(I2(0.2), I2(0.8), 1e-9))
check(T + " 確かめ（数値）：s=1/2 で π、p=4 は π/√2 の半分", near(I2(0.5), pi, 1e-9) and near(Jc(4), pi / (2 * math.sqrt(2)), 1e-12) and near(mp.quad(lambda x: 1 / (1 + x**4), [-mp.inf, 0, mp.inf]), pi / math.sqrt(2), 1e-9))
s = s_
wr1 = -2j * pi * cmath.exp(-1j * pi * s) / (1 - cmath.exp(2j * pi * s))
check(T + " 誤り1：偏角 −π だと e^{−2πis} 倍、s=1/2 で −π", near(wr1, pi / math.sin(pi * s) * cmath.exp(-2j * pi * s), 1e-12) and near(-2j * pi * cmath.exp(-0.5j * pi) / (1 - cmath.exp(1j * pi)), -pi, 1e-12))
check(T + " 誤り3：符号を忘れると −πi/cos(πs)", near(-2j * pi * cmath.exp(1j * pi * s) / (1 + cmath.exp(2j * pi * s)), -1j * pi / math.cos(pi * s), 1e-12))
p = 5
check(T + " もう一歩：扇形の道 (1−e^{2πi/p})J = 2πi·Res(e^{iπ/p})", near(2j * pi / (p * cmath.exp(1j * pi / p) ** (p - 1)) / (1 - cmath.exp(2j * pi / p)), Jc(p), 1e-12))

# ══ 発展3　平行な2本の導線の静電容量 ══════════════════════════════════
T = "発展3"
th = np.linspace(0, 2 * pi, 400, endpoint=False)
okc = True
for k in (0.4, 1.5, 3.2):
    d = 0.8
    w = d * (k * k + 1) / (k * k - 1) + 2 * d * k / abs(k * k - 1) * np.exp(1j * th)
    okc &= np.allclose(abs(w + d) / abs(w - d), k)
check(T + "(1) 中心 d(k²+1)/(k²−1)、半径 2dk/|k²−1| の円の上で比が k", okc)
V3 = lambda q, d: np.log(abs(q + d) / abs(q - d)) / (2 * pi)  # λ/ε0 = 1
E3 = lambda q, d: (1 / (q - d) - 1 / (q + d)) / (2 * pi)
q = 1.1 + 0.7j
check(T + "(1) V = (λ/2πε0)ln k は、線電荷2本の場のポテンシャル", near(-(V3(q + 1e-6, .8) - V3(q - 1e-6, .8)) / 2e-6, E3(q, .8).real, 1e-6))
kD = lambda r: r / 2 + math.sqrt((r / 2) ** 2 - 1)  # r = D/a
for r in (2.2, 2.5, 7.0):
    k, d = kD(r), math.sqrt((r / 2) ** 2 - 1)
    check(T + f"(2) D={r}a：中心 D/2・半径 a に合い、d < D/2、もう1つの解は 1/k", near(d * (k * k + 1) / (k * k - 1), r / 2, 1e-12) and near(2 * d * k / (k * k - 1), 1, 1e-12) and d < r / 2 and near(r / 2 - math.sqrt((r / 2) ** 2 - 1), 1 / k, 1e-12))
check(T + "(2) D=2.5a：√(1.25²−1) = 0.75、k = 2、d = 0.75a", near(kD(2.5), 2, 1e-12) and near(math.sqrt(1.25**2 - 1), 0.75, 1e-12))


def cap(r, N=60):
    """2本の円の中に線電荷を並べて、表面を等ポテンシャルにする連立方程式から C/ε0 を求める"""
    a = 2 * pi * np.arange(N) / N
    rr = 0.6 if r > 2.4 else 0.75
    src = np.concatenate([r / 2 + rr * np.exp(1j * a), -r / 2 - rr * np.exp(1j * a)])
    obs = np.concatenate([r / 2 + np.exp(1j * a), -r / 2 - np.exp(1j * a)])
    M = -np.log(abs(obs[:, None] - src[None, :])) / (2 * pi)
    qv = np.linalg.lstsq(M, np.concatenate([np.ones(N), -np.ones(N)]) / 2, rcond=1e-13)[0]
    return qv[:N].sum()


check(T + "(2) 連立方程式で求めた C と π ε0/ln k が一致（D = 2.5a、4a）", near(cap(2.5), pi / math.log(2), 1e-6) and near(cap(4.0), pi / math.log(kD(4.0)), 1e-6))
Cc, Cu = pi * eps0 / math.log(2), pi * eps0 / math.log(2.5)
check(T + "(2) πε0 ≈ 2.78e-11、C ≈ 4.0e-11、C′ ≈ 3.0e-11 F/m", rnd(pi * eps0, "2.78e-11") and rnd(Cc, "4.0e-11") and rnd(Cu, "3.0e-11"))
check(T + "(2) 比 0.76、約24% 小さい", rnd(math.log(2) / math.log(2.5), "0.76") and rnd(0.693 / 0.916, "0.76") and rnd(100 * (1 - Cu / Cc), "24"))
surf = 1.25 + np.exp(1j * th)
mean = np.mean(np.log(abs(surf + 1.25)) - np.log(abs(surf - 1.25)))
check(T + "(2) 一様な電荷の、右の表面の平均は (λ/2πε0)ln(D/a)", near(mean, math.log(2.5), 1e-9))
check(T + "(2) いつも k < D/a、C > C′", all(kD(r) < r for r in np.linspace(2.0001, 60, 50)))
w3 = lambda q, d: (q + d) / (q - d)
out = [complex(a, b) for a, b in zip(rng.uniform(-6, 6, 400), rng.uniform(-6, 6, 400))]
out = [q for q in out if abs(q - 1.25) > 1 and abs(q + 1.25) > 1]
check(T + "(3) 導線の外は輪 1/k < |w| < k へ写る（k = 2）、逆は z = d(w+1)/(w−1)", all(0.5 < abs(w3(q, .75)) < 2 for q in out) and all(near(.75 * (w3(q, .75) + 1) / (w3(q, .75) - 1), q, 1e-9) for q in out[:50]))
check(T + "(3) 表面は |w| = k、1/k へ、遠くは w = 1 へ", np.allclose(abs(w3(surf, .75)), 2) and np.allclose(abs(w3(-surf, .75)), .5) and near(w3(1e9, .75), 1, 1e-8))
check(T + "(3) 同軸の式 2π/ln k² = π/ln k", near(2 * pi / math.log(4), pi / math.log(2), 1e-12))
H = 1.25
check(T + "(3) 面の上の導線：D = 2H の2倍で、2π/ln[(H+√(H²−a²))/a]", near(2 * cap(2.5), 2 * pi / math.log(H + math.sqrt(H * H - 1)), 1e-6))
check(T + "(3) 虚軸の上で V = 0", all(abs(V3(1j * y, .75)) < 1e-14 for y in (0, .4, 3)))
check(T + " 確かめ（極限）：D→2a で ln k→0、D = 20a で差 0.1% 以下", math.log(kD(2.000001)) < 2e-3 and abs(math.log(20) / math.log(kD(20)) - 1) < 1e-3)
check(T + " 確かめ（数値）：x = 0.25a で 1.0/0.5 = 2、x = 2.25a で 3.0/1.5 = 2", near(abs(w3(.25, .75)), 2, 1e-12) and near(abs(w3(2.25, .75)), 2, 1e-12))
check(T + " 誤り1：中心に置くと比は 1.5 と 3.5", near(abs(w3(.25, 1.25)), 1.5, 1e-12) and near(abs(w3(2.25, 1.25)), 3.5, 1e-12))
check(T + " 誤り2・3：8.0e-11 と −4.0e-11 F/m", rnd(2 * Cc, "8.0e-11") and rnd(pi * eps0 / math.log(0.5), "-4.0e-11"))
# もう一歩：半径の違う2つの円
d, k1, k2 = 1.0, 3.0, 0.6
ra, rb = 2 * d * k1 / (k1**2 - 1), 2 * d * k2 / abs(k2**2 - 1)
DD = d * (k1**2 + 1) / (k1**2 - 1) - d * (k2**2 + 1) / (k2**2 - 1)
chx = (DD**2 - ra**2 - rb**2) / (2 * ra * rb)
check(T + " もう一歩：半径の違う2本でも 2πε0/ln(k1/k2)（知られた式と照らす）", near(math.log(chx + math.sqrt(chx**2 - 1)), math.log(k1 / k2), 1e-12))

# ══ 発展4　吸収の総量は、ばねにも摩擦にもよらない ══════════════════════
T = "発展4"
chi = lambda w, w0, g, m=1.0: 1 / (m * (w0**2 - w**2 - 1j * g * w))
m_, w0, g_, F0, W = 1.3, 2.0, 0.7, 1.4, 1.7
# 運動方程式を小さな刻みで追って、定常になってからの仕事率の平均を求める
nper, npp = 40, 400
dt = 2 * pi / W / npp


def rhs(t, y):
    return np.array([y[1], F0 * math.cos(W * t) / m_ - g_ * y[1] - w0**2 * y[0]])


y, t, acc = np.zeros(2), 0.0, 0.0
for i in range(nper * npp):
    if i >= (nper - 1) * npp:
        acc += F0 * math.cos(W * t) * y[1] / npp
    k1_ = rhs(t, y); k2_ = rhs(t + dt / 2, y + dt / 2 * k1_); k3_ = rhs(t + dt / 2, y + dt / 2 * k2_); k4_ = rhs(t + dt, y + dt * k3_)
    y = y + dt / 6 * (k1_ + 2 * k2_ + 2 * k3_ + k4_); t += dt
Pw = lambda w, w0, g, m=1.0, F=1.0: 0.5 * F**2 * w * chi(w, w0, g, m).imag
check(T + "(1) 運動を追って求めた仕事率の平均 = (1/2)F0²ω Imχ", near(acc, Pw(W, w0, g_, m_, F0), 1e-5))
check(T + "(1) Im χ と P の式", all(near(Pw(w, w0, g_, m_, F0), F0**2 / (2 * m_) * g_ * w * w / ((w0**2 - w**2) ** 2 + g_**2 * w * w), 1e-12) for w in (0.3, 2.2, 7)))
check(T + "(1) 山の高さ F0²/(2mγ)、半分の高さは √(ω0²+γ²/4)∓γ/2、幅 γ", near(Pw(w0, w0, g_, m_, F0), F0**2 / (2 * m_ * g_), 1e-12) and all(near(Pw(math.sqrt(w0**2 + g_**2 / 4) + s * g_ / 2, w0, g_, m_, F0), F0**2 / (4 * m_ * g_), 1e-12) for s in (1, -1)))
check(T + "(1) γ = 0.2ω0 と ω0 の高さの比 5（図2の 5 と 1）", near(Pw(1, 1, 0.2) / Pw(1, 1, 1.0), 5, 1e-12) and near(Pw(1, 1, 0.2), 5 / 2, 1e-12))
check(T + "(1) P = (1/2)mγv0²、v0 = ω|χ|F0（抵抗が奪う分）", all(near(Pw(w, w0, g_, m_, F0), 0.5 * m_ * g_ * (w * abs(chi(w, w0, g_, m_)) * F0) ** 2, 1e-12) for w in (0.4, 2.0, 5.5)))
check(T + "(1) γ を5倍にすると、ω0 では1/5、遠く離れると約5倍", near(Pw(1, 1, 1.0) / Pw(1, 1, 0.2), 0.2, 1e-12) and all(near(Pw(w, 1, 1.0) / Pw(w, 1, 0.2), 5, 5e-3) for w in (0.05, 20.0)))
Iw = lambda w0, g, lo=None: mp.quad(lambda w: w * g * w / ((w0**2 - w**2) ** 2 + g**2 * w**2), [0, w0 / 2, w0, 2 * w0, 20, mp.inf]) * 2
check(T + "(2) ∫ω Imχ dω = π/m（γ の大小、過減衰でも）", all(near(Iw(a, b), pi, 1e-8) for a, b in ((1, 0.2), (1, 1), (1.5, 5), (3, 20))))
check(T + "(2) 極はどの γ > 0 でも下半分", all(max(np.roots([1, 1j * g, -1]).imag) < 0 for g in (0.05, 1, 2, 2.5, 40)))
hc = lambda R: arc(lambda w: w * chi(w, 2.0, 0.8), R, 0, pi)
check(T + "(2) 上の半円の寄与 → −iπ/m、ずれは見積もり以下", all(abs(hc(R) + 1j * pi) <= pi * R * (4 + 0.8 * R) / (R * (R * R - 0.8 * R - 4)) for R in (10, 50, 400)) and near(hc(4000), -1j * pi, 1e-3))
check(T + "(2) 半円と実軸の和は0", abs(hc(50) + seg(lambda w: w * chi(w, 2.0, 0.8), -50 + 0j, 50 + 0j, 4000)) < 1e-8)
w = sp.symbols("w")
W0, G = sp.symbols("W0 G", positive=True)
check(T + "(2) ωχ + 1/(mω) の式", sp.simplify(w / (W0**2 - w**2 - sp.I * G * w) + 1 / w - (W0**2 - sp.I * G * w) / (w * (W0**2 - w**2 - sp.I * G * w))) == 0)
check(T + "(2) 速い力では χ ≈ −1/(mω²)", near(chi(1e4, 2, 0.8), -1e-8, 1e-3))
# (3) 図1と同じ2つの山から、数の比と総数を読む（e = m = E0 = 1）
N1, N2, w1, w2, ga, gb = 2.0, 1.0, 2.6, 6.4, 0.66, 0.11
A3 = lambda w: N1 * Pw(w, w1, ga) + N2 * Pw(w, w2, gb)
check(T + "(3) 高さの比 1:3、幅の比 6:1 のとき N1:N2 = 2:1", near(Pw(w1, w1, ga) * N1 / (Pw(w2, w2, gb) * N2), 1 / 3, 1e-12) and near(ga / gb, 6, 1e-12) and (1 * 6) / (3 * 1) == 2)
check(T + "(3) h_j g_j = N_j e²E0²/(2m)", near(N1 * Pw(w1, w1, ga) * ga, N1 / 2, 1e-12))
tot3 = mp.quad(lambda w: N1 * 0.5 * ga * w * w / ((w1**2 - w**2) ** 2 + ga**2 * w * w) + N2 * 0.5 * gb * w * w / ((w2**2 - w**2) ** 2 + gb**2 * w * w), [0, 2, 2.6, 3.2, 6, 6.4, 6.8, 20, mp.inf])
check(T + "(3) N1+N2 = (4m/πe²E0²)∫A dω", near(4 / pi * tot3, N1 + N2, 1e-8))
check(T + " 確かめ（極限）：ばねなしでも π/m", near(mp.quad(lambda w: 0.7 / (w * w + 0.49), [-mp.inf, 0, mp.inf]), pi, 1e-9))
check(T + " 確かめ（数値）：細い山1つ = 高さ×幅×π/2 = π/(2m)", near(mp.quad(lambda w: 0.01 * w * w / ((1 - w * w) ** 2 + 1e-4 * w * w), [0, 0.9, 0.99, 1, 1.01, 1.1, mp.inf]), pi / 2, 1e-6) and near((1 / 0.01) * 0.01 * pi / 2, pi / 2))
check(T + " 誤り3：π/m をそのまま使うと、総数が半分", near((2 / pi) * tot3, (N1 + N2) / 2, 1e-8))

# ══ 発展5　信号の先頭は、光より速く進まない（c = ω0 = 1、ωp² = 1.25） ══
T = "発展5"
wp2 = 1.25
ok5 = True
for g in (0.05, 0.7, 2.0, 3.5, 30):
    for B in (1.0, 2.25):
        r = np.roots([1, 1j * g, -B])
        ex = [-0.5j * g + s * cmath.sqrt(B - g * g / 4) for s in (1, -1)]
        ok5 &= max(r.imag) < 0 and all(min(abs(a - b) for b in ex) < 1e-7 for a in r)
check(T + "(1) 極（B = ω0²）も零点（B = ω0²+ωp²）も、どの γ > 0 でも下半分", ok5)
g5 = 0.7
P5, Z5 = np.roots([1, 1j * g5, -1.0]), np.roots([1, 1j * g5, -(1 + wp2)])
check(T + "(1) 図1の位置 0.9367、1.4586、−0.35", near(max(P5.real), 0.9367, 1e-4) and near(max(Z5.real), 1.4586, 1e-4) and np.allclose(np.concatenate([P5, Z5]).imag, -0.35))
er = lambda w: 1 + wp2 / (1 - w * w - 1j * g5 * w)


def rt(q):
    t = np.angle(q)
    return np.sqrt(np.abs(q)) * np.exp(0.5j * t)


def nt(w):
    w = np.asarray(w, dtype=complex)
    return rt(w - Z5[0]) * rt(w - Z5[1]) / (rt(w - P5[0]) * rt(w - P5[1]))


grid = np.array([complex(a, b) for a in np.linspace(-6, 6, 121) for b in np.linspace(0, 6, 61)])
check(T + "(1) 選んだ ñ は、2乗すると ε_r、偏角は 0〜π", np.allclose(nt(grid) ** 2, er(grid)) and all(np.all((np.angle(grid - a) > 0) & (np.angle(grid - a) < pi)) for a in list(P5) + list(Z5)))
check(T + "(1) 上半分で正則（x の向きと y の向きの微分が一致）", all(near(deriv(nt, q), (nt(q + 1e-5j) - nt(q - 1e-5j)) / 2e-5j, 1e-6) for q in (0.3 + 0.2j, -1.2 + 0.05j, 0.01 + 2j)))
far = 300 * np.exp(1j * np.linspace(0, pi, 40))
check(T + "(1) 遠くで ñ → 1", np.max(abs(nt(far) - 1)) < 1e-4)
rl = np.linspace(0.001, 50, 5000)
check(T + "(2) 実軸：ω>0 で Im ñ>0、ω<0 で Im ñ<0、Im(ωñ) > 0", np.all(nt(rl).imag > 0) and np.all(nt(-rl).imag < 0))
check(T + "(2) ω(ñ−1) ≈ −ωp²/(2ω)", np.allclose((nt(far) - 1) * far, -wp2 / (2 * far), rtol=2e-2))
eta, Om = 0.05, 0.3
check(T + "(2) 変換 iE0/(ω−Ω+iη)", near(complex(mp.quad(lambda t: mp.e ** (mp.mpc(0, 1) * (1.1 - Om) * t - eta * t), mp.linspace(0, 400, 81))), 1j / (1.1 - Om + 1j * eta), 1e-8))


def E5(x, t, h=0.3, L=1500.0, n=300001):
    """積分路を Im ω = h に平行にずらして E(x,t) を求める。1/ω でしか小さくならない分（真空の波）は、先に引いて別に足す"""
    u = np.linspace(-L, L, n) + 1j * h
    ft = 1j / (u - Om + 1j * eta)
    y = ft * (np.exp(1j * u * (nt(u) - 1) * x) - 1) * np.exp(1j * u * (x - t))
    v = np.sum((y[1:] + y[:-1]) / 2) * (2 * L / (n - 1)) / (2 * pi)
    tr = t - x
    return v + (cmath.exp(-1j * Om * tr - eta * tr) if tr > 0 else 0)


check(T + "(2) t < x/c では電場は0（x = 3、t = 1.5, 2.7, 2.97）", all(abs(E5(3.0, t)) < 1e-4 for t in (1.5, 2.7, 2.97)))
check(T + "(2) t > x/c では0ではない（先頭は x/c に届く）", abs(E5(3.0, 3.01)) > 0.9 and abs(E5(3.0, 5.0)) > 1e-2)
check(T + "(3) 先頭 1.0e-10 s、おもな波 1.5e-10 s、差 5e-11 s", rnd(0.030 / 3.0e8, "1.0e-10") and rnd(1.5 * 0.030 / 3.0e8, "1.5e-10") and rnd(0.5 * 0.030 / 3.0e8, "5e-11"))
nr = lambda w: math.sqrt(1 + wp2 / (1 - w * w))
ng = lambda w: nr(w) + w * (nr(w + 1e-6) - nr(w - 1e-6)) / 2e-6
check(T + "(3) Ω ≪ ω0 で群屈折率も約 1.5", near(ng(0.05), 1.5, 5e-3))
lor = lambda w: 1 + wp2 / (1 - w * w - 0.1j * w)
nn = lambda w: cmath.sqrt(lor(w)).real
check(T + "(3) 群速度が c をこえる振動数がある（n_g < 1）", min(nn(w) + w * (nn(w + 1e-5) - nn(w - 1e-5)) / 2e-5 for w in np.linspace(0.9, 1.6, 200)) < 1)
check(T + " 確かめ（数値）：√2.25 = 1.5、ω = 100ω0 で ñ−1 ≈ −6e-5", near(math.sqrt(1 + 1.25), 1.5) and rnd(-1.25 / 2e4, "-6e-5") and near(nt(100.0 + 0j).real - 1, -1.25 / 2e4, 1e-3))
tt = np.linspace(0, 2 * pi, 2001)
lp = (1j + 0.4 * np.exp(1j * tt)) - 1j
check(T + " 誤り2：√(ω−i) は i を1周すると −1 倍", near(np.exp(0.5j * (np.unwrap(np.angle(lp))[-1] - np.unwrap(np.angle(lp))[0])), -1, 1e-9))
tr = 0.02
check(T + " もう一歩：先頭のすぐあとは E0·(1 − ωp²x t′/(2c))", near(E5(3.0, 3.0 + tr) * cmath.exp((1j * Om + eta) * tr), 1 - wp2 * 3 * tr / 2, 4e-3))
w0uv = 2 * pi * 3.0e8 / 100e-9
check(T + " もう一歩：3 cm のガラス（共鳴 100 nm）で 2c/(ωp²x) < 1e-22 s", 2 * 3.0e8 / (1.25 * w0uv**2 * 0.030) < 1e-22)

# ══ 総合1　縁の静電ポテンシャルから、中の電場を組み立てる（V0 = a = L = 1） ══
T = "総合1"
Ph = lambda q: 1j / (q + 1j)
brk = [-mp.inf, -30, -3, -1, 0, 0.6, 1, 3, 30, mp.inf]
z0 = 0.6 + 0.8j
check(T + "(1) Φ(z0) = (1/2πi)∫Φ(x)/(x−z0)dx", near(complex(mp.quad(lambda s: Ph(s) / (s - z0), brk)) / (2j * pi), Ph(z0), 1e-8))
K = 2.0
Rb = 40.0
check(T + "(1) 半円の寄与は πK/(R−|z0|) 以下", abs(arc(lambda q: Ph(q) / (q - z0), Rb, 0, pi)) <= pi * K / (Rb - 1) and all(abs(Ph(q)) <= K / abs(q) for q in 2.001 * np.exp(1j * np.linspace(0, pi, 50))))
check(T + "(2) ∫Φ(x)/(x−z̄0)dx = 0", abs(complex(mp.quad(lambda s: Ph(s) / (s - z0.conjugate()), brk))) < 1e-9)
pw = lambda s, q: q.imag / (pi * ((s - q.real) ** 2 + q.imag**2))
check(T + "(2) V(x0,y0) = ∫p(x)V(x,0)dx", all(near(mp.quad(lambda s: pw(s, q) / (1 + s * s), brk), Ph(q).real, 1e-8) for q in (z0, -1.7 + 0.3j)))
q8 = 1.2 + 0.5j  # 極が2つある別の分布でも成り立つか
Ph8 = lambda q: 1j / (q + 1j) - 0.5j / (q - 2 + 0.7j)
check(T + "(2) 別の分布でも、実部だけで中が決まる", near(mp.quad(lambda s: pw(s, q8) * Ph8(s).real, [-mp.inf, -3, 0, 1.2, 2, 4, mp.inf]), Ph8(q8).real, 1e-8))
check(T + "(3) 重みの和は1、|x−x0| < y0 に半分", near(mp.quad(lambda s: pw(s, z0), brk), 1, 1e-9) and near(mp.quad(lambda s: pw(s, z0), [z0.real - z0.imag, z0.real + z0.imag]), 0.5, 1e-12))
check(T + "(3) 高さ3倍で、山の高さ 1/3・幅3倍（図2の 0.5 と 1.5）", near(pw(0, 1.5j) * 3, pw(0, 0.5j), 1e-12) and near(pw(1.5, 1.5j) / pw(0, 1.5j), 0.5, 1e-12) and near(pw(0.5, 0.5j) / pw(0, 0.5j), 0.5, 1e-12))
check(T + "(4) V(0,y) = V0a/(y+a)（y = 0.3, 1, 2.6）", all(near(mp.quad(lambda s: pw(s, 1j * y) / (1 + s * s), brk), 1 / (1 + y), 1e-9) for y in (0.3, 1.0, 2.6)))
aa, yy = sp.symbols("a y", positive=True)
r4 = 1 / (2 * sp.I * aa * (yy**2 - aa**2)) + 1 / (2 * sp.I * yy * (aa**2 - yy**2))
check(T + "(4) 留数の和 = 1/(2i a y (y+a))", sp.simplify(r4 - 1 / (2 * sp.I * aa * yy * (yy + aa))) == 0)
X, Y = sp.symbols("X Y", real=True)
P5s = sp.I * aa / (X + sp.I * Y + sp.I * aa)
check(T + "(5) V = a(y+a)/(x²+(y+a)²)、W = ax/(x²+(y+a)²)", sp.simplify(sp.expand_complex(P5s) - (aa * (Y + aa) + sp.I * aa * X) / (X**2 + (Y + aa) ** 2)) == 0)
check(T + "(5) |E| = aV0/|z+ia|²（差分）", near(abs(deriv(Ph, z0)), 1 / abs(z0 + 1j) ** 2, 1e-7))
for kp in (0.8, 0.65, 0.5, 0.35):
    r = 1 / (2 * kp)
    c_ = 1j * (r - 1) + r * np.exp(1j * th)
    c_ = c_[abs(c_ + 1j) > 1e-6]
    check(T + f"(6) V = {kp}V0 の線は、−ia を通る中心 a/(2κ)−a、半径 a/(2κ) の円", np.allclose(Ph(c_).real, kp) and near(abs(-1j - 1j * (r - 1)), r, 1e-12))
r = 1 / (2 * 0.3)
c_ = (r - 1j) + r * np.exp(1j * th)
c_ = c_[abs(c_ + 1j) > 1e-6]
check(T + "(6) W = κV0 の線は、中心 (a/2κ, −a)、半径 a/(2κ) の円", np.allclose(Ph(c_).imag, 0.3))
check(T + "(6) W = 0 の線は y 軸（直線）", all(abs(Ph(1j * y).imag) < 1e-15 for y in (0, 0.7, 30)) and all(abs(Ph(s + 0.7j).imag) > 1e-3 for s in (-1.0, 0.2)))
check(T + "(6) V = V0/2 は半径 a の半円", np.allclose(Ph(np.exp(1j * np.linspace(0.01, pi - 0.01, 40))).real, 0.5))
Ey = lambda s, a=1.0: (-(1j * a) / (s + 1j * a) ** 2 * -1).conjugate().imag
check(T + "(6) 極が1つの場：E_y(0,0) > 0（面のまん中から出る）", Ey(0.0) > 0)
fl = lambda lo, hi, a=1.0: mp.quad(lambda s: Ey(complex(s), a), [lo, hi] if hi != mp.inf else [lo, 10 * a, mp.inf])
check(T + "(7) |x| < a から出る流束は V0（a = 1、0.4、3）", all(near(fl(-a, a, a), 1, 1e-9) for a in (1.0, 0.4, 3.0)))
check(T + "(7) x > a へ V0/2 戻る、左も同じ", near(fl(1.0, mp.inf), -0.5, 1e-7) and near(mp.quad(lambda s: Ey(complex(s)), [-mp.inf, -10, -1]), -0.5, 1e-7))
P8 = lambda q: 1j / (q * q + 1j)
check(T + "(8) 壁の上 V0L⁴/(s⁴+L⁴)（2つの壁とも）", all(near(P8(s).real, 1 / (1 + s**4), 1e-12) and near(P8(1j * s).real, 1 / (1 + s**4), 1e-12) for s in (0.2, 0.9, 2.4)))
check(T + "(8) まん中の線 V0L²/(r²+L²)、W = 0", all(near(P8(r * cmath.exp(0.25j * pi)), 1 / (1 + r * r), 1e-12) for r in (0.3, 1, 2)))
check(T + "(8) 極 ±L e^{−iπ/4} は第1象限の外", all(abs((s * cmath.exp(-0.25j * pi)) ** 2 + 1j) < 1e-12 and not ((s * cmath.exp(-0.25j * pi)).real > 0 and (s * cmath.exp(-0.25j * pi)).imag > 0) for s in (1, -1)))
check(T + "(8) |E| = 2rL²V0/|z²+iL²|²、角の近くで 2V0r/L²", near(abs(deriv(P8, 0.5 + 0.3j)), 2 * abs(0.5 + 0.3j) / abs((0.5 + 0.3j) ** 2 + 1j) ** 2, 1e-7) and near(2e-3 / abs(1e-6 + 1j) ** 2 / 1e-3, 2, 1e-5))
check(T + "(8) 図4：V0/2 の線は半径 L の円の4分の1", np.allclose(P8(np.exp(1j * np.linspace(0.01, pi / 2 - 0.01, 30))).real, 0.5))
check(T + " 確かめ（極限）：a が大きいと V → V0、遠くで |E| ≈ aV0/|z|²", near((1j * 1e6 / (z0 + 1j * 1e6)).real, 1, 1e-5) and near(1 / abs(1e4 + 1j) ** 2, 1e-8, 1e-6))
check(T + " 確かめ（数値）：V(0,a) = V0/2", near(Ph(1j).real, 0.5))
c1 = lambda s: (1 / (2j * pi * (s - z0))).real
check(T + " 誤り1：(1) の実部で V にかかる重みは p(x) の半分", all(near(c1(s), pw(s, z0) / 2, 1e-12) for s in (-2, 0.1, 5)))
y_ = 2.6
res4 = [1 / (2j * s * (y_**2 - 1)) for s in (1, -1)] + [1 / (2j * s * y_ * (1 - y_**2)) for s in (1, -1)]
check(T + " 誤り2：4つの留数の和は0", abs(sum(res4)) < 1e-15)

print("── 発展・総合：" + ("すべて OK" if ok_all else "NG あり"))
sys.exit(0 if ok_all else 1)
