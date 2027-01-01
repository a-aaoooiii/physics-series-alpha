#!/usr/bin/env python3
"""問題集 第37巻「相転移」基本1〜10 の検算（甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と数値
（数値積分、全配置の数え上げ、谷の高さの直接の比べ合わせ、輪の分配関数の差分）で確かめる。
書式は本編 volumes/v01/checks/check_v01.py と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p37/checks/check_p37_kihon.py"""
import itertools
import math
import sys
from decimal import ROUND_HALF_UP, Decimal
from fractions import Fraction as Fr

import numpy as np
import sympy as sp
from scipy.integrate import quad
from scipy.optimize import brentq, minimize_scalar

ok_all = True
kB, mu, NA = 1.381e-23, 9.27e-24, 6.02e23
ln, exp, sqrt = math.log, math.exp, math.sqrt
tanh, cosh, sinh, atanh, pi = math.tanh, math.cosh, math.sinh, math.atanh, math.pi


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(a, b, tol=1e-9):
    return abs(float(a) - float(b)) <= tol * abs(float(b))


def zero(x):
    return sp.simplify(x) == 0


def shown(exact, text):
    """解説に書いた丸めた値 text が、丸める前の値 exact を同じけた数で四捨五入したものか（"1.7e-3" も可）"""
    v = Decimal(repr(float(exact)))
    t = Decimal(text)
    return v.quantize(Decimal((0, (1,), t.as_tuple().exponent)), rounding=ROUND_HALF_UP) == t


def enum(bonds, n, K):
    """全配置を数えて (Z, 平均をとる関数)"""
    s = np.array(list(itertools.product((1, -1), repeat=n)))
    w = np.exp(K * sum(s[:, i] * s[:, j] for i, j in bonds))
    return w.sum(), lambda f: float((f(s) * w).sum() / w.sum())


# ── 基本1　大きい球と小さい球を混ぜる ─────────────────────────
rng = np.random.default_rng(37)
kinds = [1] * 30 + [2] * 50
cnt = {(1, 1): 0, (1, 2): 0, (2, 2): 0}
for a, b in itertools.combinations(kinds, 2):
    cnt[(a, b)] += 1
check("基本1(1) 組の数え上げ：同じ種類 N(N−1)/2、違う種類 N1N2", cnt == {(1, 1): 30 * 29 // 2, (1, 2): 30 * 50, (2, 2): 50 * 49 // 2})
V, N1, N2, B11, B12, B22, x1 = sp.symbols("V N_1 N_2 B_11 B_12 B_22 x_1", positive=True)
lnQ = (N1 + N2) * sp.log(V) - 2 / V * (N1**2 / 2 * B11 + N1 * N2 * B12 + N2**2 / 2 * B22)
P = sp.diff(lnQ, V)
N = N1 + N2
want = N / V + (N / V) ** 2 * ((N1 / N) ** 2 * B11 + 2 * (N1 / N) * (N2 / N) * B12 + (N2 / N) ** 2 * B22)
check("基本1(1) P/(k_BT) = n + B2 n²、B2 = x1²B11 + 2x1x2B12 + x2²B22", zero(P - want))
Bhs = lambda r0: -0.5 * quad(lambda r: -4 * pi * r * r, 0, r0)[0]  # f = −1（r < r0）を数値積分
check("基本1(2) 剛体球の B = 2πr0³/3", all(rel(Bhs(r0), 2 * pi * r0**3 / 3) for r0 in (0.7, 1.0, 1.6)))
D1, D2 = sp.symbols("d_1 d_2", positive=True)
c0 = 2 * sp.pi / 3
b11, b22, b12 = c0 * D1**3, c0 * D2**3, c0 * ((D1 + D2) / 2) ** 3
Bm = x1**2 * b11 + 2 * x1 * (1 - x1) * b12 + (1 - x1) ** 2 * b22
check("基本1(2) 単純な平均との差 (π/2)x1x2(d1+d2)(d1−d2)²", zero(x1 * b11 + (1 - x1) * b22 - Bm - sp.pi / 2 * x1 * (1 - x1) * (D1 + D2) * (D1 - D2) ** 2))
check("基本1(2) 途中：d1²−d1d2+d2² − (d1+d2)²/4 = (3/4)(d1−d2)²", zero(D1**2 - D1 * D2 + D2**2 - (D1 + D2) ** 2 / 4 - sp.Rational(3, 4) * (D1 - D2) ** 2))
hf = Fr(1, 2)
r12 = Fr(3, 4) ** 3
v = hf**2 + 2 * hf**2 * r12 + hf**2 * Fr(1, 8)
check("基本1(2) d2 = d1/2・半分ずつ：B12 = 27/64、B2 = 63/128 = 0.49、平均 9/16 = 0.56", r12 == Fr(27, 64) and v == Fr(63, 128) and shown(v, "0.49") and hf * (1 + Fr(1, 8)) == Fr(9, 16) and shown(9 / 16, "0.56"))
check("基本1(2) 数値でも、平均をこえない（乱数 2000 組）", all((lambda a, b, x: x * a**3 + (1 - x) * b**3 + 1e-12 >= x * x * a**3 + 2 * x * (1 - x) * ((a + b) / 2) ** 3 + (1 - x) ** 2 * b**3)(*rng.uniform(0.01, 2, 2), rng.uniform(0, 1)) for _ in range(2000)))
v1 = sp.pi * D1**3 / 6
check("基本1(3) d2→0：2B12 = v1、B11 = 4v1、同じ球どうしの入れない範囲は 8v1", zero(2 * b12.subs(D2, 0) - v1) and zero(b11 - 4 * v1) and zero(4 * sp.pi * D1**3 / 3 - 8 * v1))
vv = sp.symbols("v", positive=True)
eps = sp.symbols("epsilon")
dP = sp.series(sp.diff(N2 * sp.log(V - eps * N1 * vv), V), eps, 0, 2).removeO().subs(eps, 1)
check("基本1(3) 点の分子による増え方は n2 + v1n1n2（1次まで）", zero(dP - N2 / V - vv * N1 * N2 / V**2))
check("基本1(3) (1) の式で B22 = 0：種類2による増え方は n2 + 2B12n1n2", zero((P - P.subs(N2, 0)).subs(B22, 0) - N2 / V - 2 * B12 * N1 * N2 / V**2))
check("基本1 確かめ d1 = d2 で B2 = B11。差は (3π/64)d1³ = (9/128)B11 = 9/16 − 63/128", zero(Bm.subs(D2, D1) - b11) and zero(sp.pi / 2 * sp.Rational(1, 4) * sp.Rational(3, 2) * D1 * (D1 / 2) ** 2 - 3 * sp.pi / 64 * D1**3) and zero(3 * sp.pi / 64 * D1**3 / b11 - sp.Rational(9, 128)) and Fr(9, 16) - Fr(63, 128) == Fr(9, 128))
check("基本1 誤り 2を忘れると 99/256 = 0.39、同じ分子で 3/4", hf**2 + hf**2 * r12 + hf**2 * Fr(1, 8) == Fr(99, 256) and shown(99 / 256, "0.39") and 3 * hf**2 == Fr(3, 4))
check("基本1 誤り B12 を平均にすると差は0、点の分子で 2B12 = B11 = 4v1", zero((x1 * B11 + (1 - x1) * B22 - (x1**2 * B11 + 2 * x1 * (1 - x1) * (B11 + B22) / 2 + (1 - x1) ** 2 * B22))) and zero(2 * (b11 + 0) / 2 - 4 * v1))
check("基本1 もう一歩 半分ずつなら B12 = 2B2 − (B11+B22)/2", zero(2 * (B11 / 4 + B12 / 2 + B22 / 4) - (B11 + B22) / 2 - B12))

# ── 基本2　向きが3つある磁気モーメント ─────────────────────────
X, d = sp.symbols("x d", real=True)
w3 = [sp.exp(X), 1, sp.exp(-X)]
av3 = (w3[0] - w3[2]) / sum(w3)
check("基本2(1) ⟨μz⟩ = 2μ sinh x/(1 + 2cosh x)、弱い磁場で 2/3", zero((av3 - 2 * sp.sinh(X) / (1 + 2 * sp.cosh(X))).rewrite(sp.exp)) and zero(sp.diff(av3, X).subs(X, 0) - sp.Rational(2, 3)))
good = True
for _ in range(300):  # 値の数も重みもばらばらの模型（磁場0の平均が0）で、傾きが ⟨μz²⟩0 になるか
    m_ = rng.uniform(-1, 1, 5)
    p_ = rng.uniform(0.1, 1, 5)
    vals = np.concatenate([m_, -m_])
    p_ = np.concatenate([p_, p_])
    h_ = 1e-4
    g_ = lambda y: float((p_ * vals * np.exp(y * vals)).sum() / (p_ * np.exp(y * vals)).sum())
    good &= abs((g_(h_) - g_(-h_)) / (2 * h_) - float((p_ * vals**2).sum() / p_.sum())) < 1e-6
check("基本2(2) 弱い磁場の傾きは、磁場0の ⟨μz²⟩（乱数で作った模型 300 個）", good)
check("基本2(2) 係数：2つ 1、3つ 2/3、どの向きも 1/3", rel(tanh(1e-5) / 1e-5, 1, 1e-8) and Fr(1 + 0 + 1, 3) == Fr(2, 3) and rel(quad(lambda th: math.cos(th) ** 2 * math.sin(th) / 2, 0, pi)[0], 1 / 3) and rel((1 / tanh(1e-2) - 1e2) / 1e-2, 1 / 3, 1e-4))
avD = (sp.exp(X) - sp.exp(-X)) / (sp.exp(X) + sp.exp(-X) + sp.exp(-d))
check("基本2(3) c = 2/(2 + e^(−D/k_BT))", zero(sp.diff(avD, X).subs(X, 0) - 2 / (2 + sp.exp(-d))))
cD = lambda t, s: 2 / (2 + exp(-s / t))
check("基本2(3) 与える値 2.72、1.65、0.607、0.368", shown(exp(1), "2.72") and shown(exp(0.5), "1.65") and shown(exp(-0.5), "0.607") and shown(exp(-1), "0.368"))
check("基本2(3) 表：0.84・0.42（k_BT = |D|）、0.77・0.55（2|D|）。与えた値で計算しても同じ", all(shown(a_, t_) for a_, t_ in ((cD(1, 1), "0.84"), (2 / 2.368, "0.84"), (cD(1, -1), "0.42"), (2 / 4.72, "0.42"), (cD(2, 1), "0.77"), (2 / 2.607, "0.77"), (cD(2, -1), "0.55"), (2 / 3.65, "0.55"))))
check("基本2(3) 高温 2/3、低温で D>0 は1、D<0 は0", rel(cD(1e8, 1), 2 / 3, 1e-6) and rel(cD(1e8, -1), 2 / 3, 1e-6) and rel(cD(0.02, 1), 1, 1e-12) and cD(0.02, -1) < 1e-20)
check("基本2 確かめ x = 0.10 で 0.0666、1次の近似 0.0667、差は 0.2% ほど", shown(2 * sinh(0.1) / (1 + 2 * cosh(0.1)), "0.0666") and shown(0.2 / 3, "0.0667") and shown(100 * (1 - 2 * sinh(0.1) / (1 + 2 * cosh(0.1)) / (0.2 / 3)), "0.2"))
check("基本2 誤り 0 の状態を落とすと tanh x。強い磁場ではどちらも1に近づく", rel(2 * sinh(20) / (1 + 2 * cosh(20)), 1, 1e-8) and rel((exp(1.3) - exp(-1.3)) / (exp(1.3) + exp(-1.3)), tanh(1.3)))
check("基本2 誤り D の符号を逆にすると、D>0 の低温で0", 2 / (2 + exp(1 / 0.02)) < 1e-20)
ch = lambda t: cD(t, -1) / t
tp = minimize_scalar(lambda t: -ch(t), bounds=(0.05, 5), method="bounded").x
check("基本2 もう一歩 D<0 の磁化率 c/T は途中で山になり、低温で0。D>0 では低温ほど大きい", 0.1 < tp < 4 and ch(tp) > ch(0.1) and ch(tp) > ch(5) and ch(0.03) < 1e-10 and all(cD(t, 1) / t > cD(t + 0.05, 1) / (t + 0.05) for t in np.arange(0.05, 4, 0.05)))

# ── 基本3　輪のないつながり方 ─────────────────────────────
chain, star, ring = [(0, 1), (1, 2), (2, 3)], [(0, 1), (0, 2), (0, 3)], [(0, 1), (1, 2), (2, 3), (3, 0)]
fine = True
for K in (0.2, 0.7, 1.5):
    t = tanh(K)
    (Zc, Ec), (Zs, Es), (Zr, Er) = enum(chain, 4, K), enum(star, 4, K), enum(ring, 4, K)
    fine &= rel(Zc, 2 * (2 * cosh(K)) ** 3) and rel(Zs, Zc)
    fine &= rel(sum(Ec(lambda s, i=i, j=j: s[:, i] * s[:, j]) for i, j in chain), 3 * t) and rel(sum(Es(lambda s, i=i, j=j: s[:, i] * s[:, j]) for i, j in star), 3 * t)
    fine &= rel(Ec(lambda s: s[:, 0] * s[:, 3]), t**3) and rel(Es(lambda s: s[:, 1] * s[:, 2]), t**2)
    fine &= rel(Zr, 16 * cosh(K) ** 4 * (1 + t**4)) and rel(Er(lambda s: s[:, 0] * s[:, 1]), (t + t**3) / (1 + t**4))
    fine &= rel(Zr, 2 * exp(4 * K) + 12 + 2 * exp(-4 * K)) and rel(Ec(lambda s: s[:, 0] * s[:, 1]), t)
check("基本3(1)〜(3) 16通りの数え上げと一致：鎖・星の Z、エネルギー −3Jt、t³・t²、輪の Z と隣の相関", fine)
tree = True
for _ in range(30):  # でたらめに作った、輪のないつながり方
    n_ = int(rng.integers(3, 9))
    b_ = [(int(rng.integers(0, k)), k) for k in range(1, n_)]
    tree &= rel(enum(b_, n_, 0.6)[0], 2 * (2 * cosh(0.6)) ** (n_ - 1))
check("基本3(1) 輪のない形 30 個で Z = 2(2cosh K)^(N−1)", tree)
Kq = sp.symbols("K", real=True)
check("基本3(3) e^(Kσσ′) = cosh K(1 + tσσ′)", all(zero((sp.cosh(Kq) * (1 + s_ * sp.tanh(Kq)) - sp.exp(s_ * Kq)).rewrite(sp.exp)) for s_ in (1, -1)))
check("基本3(3) t = 1/2：輪 10/17 = 0.59、鎖 0.50", Fr(5, 8) / Fr(17, 16) == Fr(10, 17) and shown(10 / 17, "0.59"))
check("基本3 確かめ 低温で鎖・星 2e^(3K)、輪 2e^(4K)", rel(2 * (2 * cosh(12)) ** 3, 2 * exp(36), 1e-9) and rel(16 * cosh(12) ** 4 * (1 + tanh(12) ** 4), 2 * exp(48), 1e-9))
check("基本3 確かめ 高温で 16", rel(enum(ring, 4, 1e-9)[0], 16, 1e-8) and rel(enum(star, 4, 1e-9)[0], 16, 1e-8))
Kh = atanh(0.5)
nb = [sum(1 for k in range(4) if s_[k] != s_[(k + 1) % 4]) for s_ in itertools.product((1, -1), repeat=4)]
check("基本3 確かめ 逆向きの組 0・2・4 か所が 2・12・2 個。t = 1/2 で e^(2K) = 3、Z = 272/9", [nb.count(k) for k in (0, 1, 2, 3, 4)] == [2, 0, 12, 0, 2] and rel(exp(2 * Kh), 3) and 18 + 12 + Fr(2, 9) == Fr(272, 9) and 16 * Fr(16, 9) * Fr(17, 16) == Fr(272, 9) and rel(enum(ring, 4, Kh)[0], 272 / 9) and rel(cosh(Kh) ** 2, 4 / 3))
check("基本3 誤り (2cosh K)⁴ は低温で e^(4K)（半分）、高温で16", rel((2 * cosh(12)) ** 4 / (2 * exp(48)), 0.5, 1e-9) and rel((2 * cosh(1e-9)) ** 4, 16))
check("基本3 誤り t + t³ は t → 1 で2", rel(tanh(20) + tanh(20) ** 3, 2, 1e-12))

# ── 基本4　山があっても、相転移ではない ─────────────────────────
b_s, J, T_ = sp.symbols("beta J T", positive=True)
us = sp.diff(-sp.log(2 * sp.cosh(b_s * J)), b_s)
check("基本4(1) u = −J tanh K", zero(us + J * sp.tanh(b_s * J)))
kb = sp.symbols("k", positive=True)
cs = sp.diff(-J * sp.tanh(J / (kb * T_)), T_)
check("基本4(1) c = k_B K²/cosh²K", zero((cs - kb * (J / (kb * T_)) ** 2 / sp.cosh(J / (kb * T_)) ** 2).rewrite(sp.exp)))
u2 = lambda K: (-exp(K) + exp(-K)) / (exp(K) + exp(-K))
check("基本4(1) −J と +J の2準位系の平均も −J tanh K", all(rel(u2(K), -tanh(K)) for K in (0.1, 1, 3)))
Km = minimize_scalar(lambda K: -((K / cosh(K)) ** 2), bounds=(0.3, 3), method="bounded").x
check("基本4(2) 最大は K tanh K = 1、K = 1.20、k_BT = 0.83J、c = 0.44k_B", abs(Km * tanh(Km) - 1) < 1e-5 and shown(Km, "1.20") and shown(1 / Km, "0.83") and shown(1 / 1.20, "0.83") and shown((Km / cosh(Km)) ** 2, "0.44") and shown(1.2**2 - 1, "0.44"))
check("基本4(2) cosh 2 = 3.76、cosh 1 = 1.54、cosh 0.5 = 1.13 と、c = 0.28、0.42、0.20", shown(cosh(2), "3.76") and shown(cosh(1), "1.54") and shown(cosh(0.5), "1.13") and all(shown(a_, t_) for a_, t_ in (((2 / cosh(2)) ** 2, "0.28"), (4 / 3.76**2, "0.28"), ((1 / cosh(1)) ** 2, "0.42"), (1 / 1.54**2, "0.42"), ((0.5 / cosh(0.5)) ** 2, "0.20"), (0.25 / 1.13**2, "0.20"))))


def c_open(K, n_):  # 開いた鎖の、組1つあたりの熱容量（全配置の数え上げ。エネルギーのゆらぎから）
    b = [(k, k + 1) for k in range(n_ - 1)]
    _, A = enum(b, n_, K)
    e = lambda s: sum(s[:, i] * s[:, j] for i, j in b)
    return K * K * (A(lambda s: e(s) ** 2) - A(e) ** 2) / (n_ - 1)


check("基本4(3) 数を増やしても（4、8、12 個）、組1つあたりの熱容量は同じ曲線", all(rel(c_open(K, n_), (K / cosh(K)) ** 2, 1e-8) for K in (0.5, 1.2, 2) for n_ in (4, 8, 12)))
# 図1・図2 の平均場近似の曲線（隣の数2）：m から T と c を出す式を、u = −J m² の数値微分で確かめる
msol = lambda tau: brentq(lambda m: m - tanh(m / tau), 0.3 * sqrt(3 * (1 - tau)), 1)
cmf = lambda m: (lambda tau: m * m * (1 - m * m) / tau**2 / (1 - (1 - m * m) / tau))(m / atanh(m))
fok = True
for tau in (0.3, 0.5, 0.75, 0.95):
    num = -(msol(tau + 1e-5) ** 2 - msol(tau - 1e-5) ** 2) / 2e-5 / 2  # c/k_B = d(−J m²)/d(k_BT)、k_BT = 2Jτ
    fok &= rel(cmf(msol(tau)), num, 1e-5)
mm_ = np.linspace(0.999, 0.02, 400)
tt_ = np.array([m / atanh(m) for m in mm_])
cc_ = np.array([cmf(m) for m in mm_])
check("基本4 図1 平均場近似の熱容量：式と数値微分が合い、k_BT = 2J まで増え続けて 1.5k_B に着く", fok and np.all(np.diff(tt_) > 0) and np.all(np.diff(cc_) > 0) and rel(cc_[-1], 1.5, 1e-3))
xf_ = [12 * (1 - 0.96 * i / 120) ** 2 for i in range(121)]  # 図の点の取り方
pf_ = [(2 * tanh(x) / x, tanh(x) ** 2 / cosh(x) ** 2 * (x / tanh(x)) ** 2 / (1 - x / tanh(x) / cosh(x) ** 2)) for x in xf_]
check("基本4 図1・図2 の折れ線は、本当の曲線から 0.002k_B より離れない", max(abs(float(np.interp(2 * tau, *zip(*pf_))) - cmf(msol(tau))) for tau in np.arange(0.2, 0.995, 0.005)) < 2e-3)
check("基本4 確かめ 低温 4K²e^(−2K)、高温 K²。山のところの相関の長さ 5.5", rel((15 / cosh(15)) ** 2, 4 * 225 * exp(-30), 1e-9) and rel((1e-3 / cosh(1e-3)) ** 2, 1e-6, 1e-5) and shown(1 / ln(1.2), "5.5") and shown(-1 / ln(tanh(Km)), "5.5"))
e2 = minimize_scalar(lambda t: -((1 / t) ** 2 * exp(1 / t) / (exp(1 / t) + 1) ** 2), bounds=(0.1, 2), method="bounded")
check("基本4(2) 2準位系の山は 0.417ε。ε = 2J で 0.83J。K = 1/0.834 = 1.20、tanh 1.20 = 0.834、積は1", shown(e2.x, "0.417") and shown(0.417 * 2, "0.83") and shown(1 / 0.834, "1.20") and shown(tanh(1.20), "0.834") and shown(1.20 * 0.834, "1.00"))
check("基本4 誤り 差を J とすると山は 0.42J、高さは 0.44 のまま。c は J/2 から J へ増えるので、山は J/2 より上", (2 / cosh(2)) ** 2 < (1 / cosh(1)) ** 2 and shown(e2.x, "0.42") and shown(-e2.fun, "0.44") and shown(1 / Km / 2, "0.42"))

# ── 基本5　解けない式を、逆から読む ─────────────────────────
tau_ = lambda m: m / atanh(m)
check("基本5(1) ln3 = 1.099、ln19 = 2.944、artanh = 0.5495（与えた値から）、1.099、1.472", shown(ln(3), "1.099") and shown(ln(19), "2.944") and rel(1.099 / 2, 0.5495) and rel(2.944 / 2, 1.472) and rel(atanh(0.8), ln(3)))
check("基本5(1) T/T_c = 0.91、0.73、0.61（与えた値で計算しても同じ）", all(shown(a_, t_) for a_, t_ in ((tau_(0.5), "0.91"), (tau_(0.8), "0.73"), (tau_(0.9), "0.61"), (0.5 / 0.5495, "0.91"), (0.8 / 1.099, "0.73"), (0.9 / 1.472, "0.61"))))
check("基本5(1) その T で、もとの式を数値で解くと m = 0.5、0.8、0.9 に戻る", all(rel(msol(tau_(m)), m, 1e-9) for m in (0.5, 0.8, 0.9)))
hh = lambda m, t: t * atanh(m) - m
check("基本5(2) h/(zJ) の式は、もとの式を満たす", all(rel(tanh((m + hh(m, t)) / t), m) for m in (-0.9, 0.3, 0.8) for t in (1.25, 1, 0.75)))
check("基本5(2) 表：0.19・0.05・−0.088、0.57・0.30・0.024", all(shown(hh(m, t), s_) for m, t, s_ in ((0.5, 1.25, "0.19"), (0.5, 1, "0.05"), (0.5, 0.75, "-0.088"), (0.8, 1.25, "0.57"), (0.8, 1, "0.30"), (0.8, 0.75, "0.024"))) and shown(0.75 * 0.5495 - 0.5, "-0.088"))
r = minimize_scalar(lambda m: hh(m, 0.75), bounds=(0.01, 0.99), method="bounded")
check("基本5(2) 0.75T_c で傾きが0になるのは m = ±1/2、h = ∓0.088zJ", rel(r.x, 0.5, 1e-4) and shown(r.fun, "-0.088") and shown(hh(-0.5, 0.75), "0.088"))
fm = lambda m, t, h: -0.5 * m * m + t * ((1 + m) / 2 * ln((1 + m) / 2) + (1 - m) / 2 * ln((1 - m) / 2)) - h * m
d2 = lambda m, t, h: (fm(m + 1e-4, t, h) - 2 * fm(m, t, h) + fm(m - 1e-4, t, h)) / 1e-8
check("基本5(3) f″ = zJ × グラフの傾き。|m| < 1/2 で山、その外で谷", all(abs(d2(m, 0.75, hh(m, 0.75)) - (0.75 / (1 - m * m) - 1)) < 1e-5 for m in (0.0, 0.3, 0.6, 0.9)) and d2(0.4, 0.75, hh(0.4, 0.75)) < 0 < d2(0.6, 0.75, hh(0.6, 0.75)))
grid = np.linspace(-0.9999, 0.9999, 40001)
low = lambda h: grid[np.argmin([fm(m, 0.75, h) for m in grid])]
check("基本5(3) いちばん低い谷は、h が0をまたぐと −0.78 から +0.78 へ", abs(low(-1e-5) + 0.776) < 2e-3 and abs(low(1e-5) - 0.776) < 2e-3 and shown(msol(0.75), "0.78"))
Pw = lambda v: 8 * 0.9 / (3 * v - 1) - 3 / v**2  # ファン・デル・ワールス、0.9T_c（臨界点の値が単位）
rho = np.linspace(0.05, 2.5, 4000)
dP_ = np.diff([Pw(1 / q) for q in rho])
check("基本5(3) 等温線にも、密度が増えると圧力が減る部分がある（0.9T_c）", dP_.min() < 0 < dP_.max() and dP_[0] > 0 and dP_[-1] > 0)
check("基本5 確かめ 小さい m で 1 − m²/3。tanh 1.099 = 8/10", abs(tau_(0.05) - (1 - 0.05**2 / 3)) < 2e-6 and rel(tanh(ln(3)), 0.8) and shown(0.8 / ln(3), "0.728"))
check("基本5 誤り m = 1/2 で h = 0 になるのは 0.91T_c", shown(tau_(0.5), "0.91"))
check("基本5 誤り m = −0.78 の谷に h > 0 なら、反対側の谷のほうが低い", fm(0.776, 0.75, 0.05) < fm(-0.776, 0.75, 0.05))
m0q = msol(0.75)
check("基本5 もう一歩 h = 0 の横線は、くねりを面積の等しい2つに分ける", rel(quad(lambda m: -hh(m, 0.75), 0, m0q)[0], quad(lambda m: hh(m, 0.75), -m0q, 0)[0]) and quad(lambda m: -hh(m, 0.75), 0, m0q)[0] > 0)

# ── 基本6　極限の順序を、1つの式で見る ─────────────────────────
T0, m0 = 300.0, 0.90
y_ = lambda n_, B: n_ * m0 * mu * B / (kB * T0)
two = lambda y: (m0 * exp(y) - m0 * exp(-y)) / (exp(y) + exp(-y))
check("基本6(1) 2つの谷の平均は m0 tanh y、比は e^(2y)", all(rel(two(y), m0 * tanh(y)) and rel(exp(y) / exp(-y), exp(2 * y)) for y in (0.1, 1, 3)))
check("基本6(2) 先に N → ∞ なら m0、先に h → 0 なら0", rel(m0 * tanh(y_(1e40, 1e-15)), m0) and m0 * tanh(y_(1e18, 1e-40)) < 1e-20)
B99 = lambda n_: brentq(lambda q: exp(q) / (exp(q) + exp(-q)) - 0.99, 0, 20) * kB * T0 / (n_ * m0 * mu)
check("基本6(3) ln99 = 4.60、y = 2.30、B = 1.14e3/N T", shown(ln(99), "4.60") and shown(ln(99) / 2, "2.30") and shown(B99(1.0), "1.14e3") and shown(2.30 * kB * T0 / (m0 * mu), "1.14e3"))
check("基本6(3) 1.1e-15 T（N = 1e18）、1.1 T（N = 1e3）", shown(B99(1e18), "1.1e-15") and shown(B99(1e3), "1.1"))
check("基本6(3) 地球の磁場では N = 2e7、1辺およそ 280 個", shown(B99(1.0) / 5e-5, "2e7") and shown((B99(1.0) / 5e-5) ** (1 / 3), "2.8e2"))
check("基本6 確かめ N = 1、m0 = 1 で tanh。99% で平均は 0.98m0、tanh 2.30 = 98/100", rel(tanh(ln(99) / 2), 0.98) and rel(0.99 - 0.01, 0.98) and shown(tanh(2.30), "0.98"))
check("基本6 誤り 比を e^y とすると 2.3e-15 T、平均は m0 tanh(y/2)", shown(2 * B99(1e18), "2.3e-15") and rel((exp(1.4) - 1) / (exp(1.4) + 1), tanh(0.7)))
check("基本6 図1 の係数 2.0138（N/1000 と B にかける）と、もう一歩の 810 倍", shown(1000 * m0 * mu / (kB * T0), "2.0138") and rel(1000 * m0**2, 810))
check("基本6(2) 原点の傾き N m0²/(k_BT)", rel(m0 * tanh(1e-6) / 1e-6 * m0, m0**2, 1e-9))

# ── 基本7　3つの測定、2つの係数 ─────────────────────────────
a0, bb, Tc, T, h, m, lam = sp.symbols("a_0 b T_c T h m lambda", positive=True)
f = a0 * (T - Tc) * m**2 + bb * m**4
msq = a0 * (Tc - T) / (2 * bb)
check("基本7(1) m0² = (a0/2b)(T_c − T) は谷", zero(sp.diff(f, m).subs(m, sp.sqrt(msq))) and zero(sp.diff(f, m, 2).subs(m, sp.sqrt(msq)) - 4 * a0 * (Tc - T)))
fmin = sp.simplify(f.subs(m, sp.sqrt(msq)))
check("基本7(1) 谷の底は −a0²(T_c − T)²/4b、熱容量のとび T_c a0²/2b", zero(fmin + a0**2 * (Tc - T) ** 2 / (4 * bb)) and zero((-T * sp.diff(fmin, T, 2)).subs(T, Tc) - Tc * a0**2 / (2 * bb)))
s1, s2 = a0 / (2 * bb), sp.diff(sp.diff(f, m, 2).subs(m, 0), T)
check("基本7(1) s2 = 2a0、Δc = T_c s1 s2/2", zero(s2 - 2 * a0) and zero(Tc * a0**2 / (2 * bb) - Tc * s1 * s2 / 2))
S1, S2 = 0.20**2 / (400 - 396), 2.0e-22 / (410 - 400)
dc = 0.5 * 400 * S1 * S2
check("基本7(2) s1 = 0.010 /K、s2 = 2.0e-23 J/K、Δc = 4.0e-23 J/K、1 mol で 24 J/(mol·K)", rel(S1, 0.010) and rel(S2, 2.0e-23) and rel(dc, 4.0e-23) and shown(dc * NA, "24"))
# 係数を数値にして、谷を数値で探した自由エネルギーの2階差分からも、とびを出す
an, bn = S2 / 2, S2 / 2 / (2 * S1)
Fm = lambda T__: -an * an * (400 - T__) ** 2 / (4 * bn) if T__ < 400 else 0.0
Fnum = lambda T__: minimize_scalar(lambda q: (an * (T__ - 400) * q * q + bn * q**4) * 1e24, bounds=(1e-3, 0.6), method="bounded", options={"xatol": 1e-12}).fun / 1e24
check("基本7(2) 谷を数値で探しても、396 K で m0 = 0.20、2階差分からの c は 396 K で 3.96e-23 J/K", rel(sqrt(an * 4 / (2 * bn)), 0.20) and rel(Fnum(396.0), Fm(396.0), 1e-6) and rel(-396 * (Fnum(397.0) - 2 * Fnum(396.0) + Fnum(395.0)), 396 / 400 * 4.0e-23, 1e-4))
mp, hp = sp.symbols("mp hp", positive=True)
f2 = (f - h * m).subs({m: mp / lam, h: lam * hp})
check("基本7(3) m′ = λm、h′ = h/λ で、s1 は λ² 倍、s2 は 1/λ² 倍、積は不変", zero(sp.expand(f2).coeff(hp) + mp) and zero(sp.Rational(1, 1) * (sp.expand(f2).coeff(mp, 2) / (T - Tc)) / (2 * sp.expand(f2).coeff(mp, 4)) - lam**2 * s1) and zero(2 * sp.expand(f2).coeff(mp, 2) / (T - Tc) - s2 / lam**2))
check("基本7 確かめ 平均場近似 s1 = 3/T_c、s2 = k_B で (3/2)k_B", Fr(1, 2) * 3 == Fr(3, 2))
check("基本7 誤り m0 の傾き 0.050 なら 2.0e-22 J/K（5倍）、下側の傾きなら2倍で 3k_B", rel(0.5 * 400 * 0.20 / 4 * S2, 2.0e-22) and rel(0.05 / 0.01, 5) and zero(sp.diff(sp.diff(f, m, 2).subs(m, sp.sqrt(msq)), T) + 4 * a0))
check("基本7 もう一歩 2β + γ = 2 − α（平均場近似 1/2、1、0）", Fr(1, 2) * 2 + 1 == 2)

# ── 基本8　磁場をかけると、転移の温度が動く ─────────────────────
dT, dh, s_, Ds, M1 = sp.symbols("dT dh s Ds m_1", positive=True)
sol = sp.solve(sp.Eq(-s_ * dT, -(s_ - Ds) * dT - M1 * dh), dT)[0]
check("基本8(1) dT_t/dh = m1/Δs = 1/(a0 m1)", zero(sol / dh - M1 / Ds) and zero((M1 / Ds).subs(Ds, a0 * M1**2) - 1 / (a0 * M1)))
check("基本8(2) 1 T あたり 4.0 K、2.0 K には 0.50 T", rel(2.0e-23 / (1.0e-23 * 0.50), 4.0) and rel(2.0 / 4.0, 0.50))
A0, B4, G6 = 1.0e-23, -2.0e-21, 4.0e-21


def tr(hq):  # 2つの谷の高さが等しくなる T − T_0（磁場つきの谷を直接比べる）
    def diff(dT_):
        fq = lambda q: (A0 * dT_ * q * q + B4 * q**4 + G6 * q**6 - hq * q) * 1e24
        lo = minimize_scalar(fq, bounds=(0, 0.2), method="bounded", options={"xatol": 1e-12}).fun
        hi = minimize_scalar(fq, bounds=(0.35, 0.9), method="bounded", options={"xatol": 1e-12}).fun
        return hi - lo
    return brentq(diff, 15, 45)


check("基本8 確かめ m1 = 0.50。谷を直接比べると、0.50 T で転移の温度が 2.0 K 上がる", rel(sqrt(-B4 / (2 * G6)), 0.50) and rel(tr(0.0), B4**2 / (4 * A0 * G6), 1e-6) and shown(tr(0.5 * 2.0e-23) - tr(0.0), "2.0"))
check("基本8 確かめ 弱い磁場での傾きは 4.0 K/T", rel((tr(0.01 * 2.0e-23) - tr(0.0)) / 0.01, 4.0, 5e-3))
check("基本8 誤り 1/(a0m1) = 2.0e23 K/J", rel(1 / (1.0e-23 * 0.5), 2.0e23))


def jump(hq):  # 転移の線の上での、2つの相の磁化の差
    dT_ = tr(hq)
    fq = lambda q: (A0 * dT_ * q * q + B4 * q**4 + G6 * q**6 - hq * q) * 1e24
    return minimize_scalar(fq, bounds=(0.35, 0.9), method="bounded").x - minimize_scalar(fq, bounds=(0, 0.2), method="bounded").x


wm = sqrt(-B4 / (5 * G6))
aw = -(12 * B4 * wm**2 + 30 * G6 * wm**4) / 2
check("基本8 もう一歩 磁場が強いほど磁化の差は小さく、f″ = f‴ = 0 になる磁場（この例で約 10 T）で0", jump(0.0) > jump(1e-23) > jump(3e-23) and 24 * B4 * wm + 120 * G6 * wm**3 < 1e-30 and shown((2 * aw * wm + 4 * B4 * wm**3 + 6 * G6 * wm**5) / 2.0e-23, "1.0e1"))

# ── 基本9　転移の温度を知らずに、指数を決める ─────────────────────
Ts, ms = [92.0, 96.0, 99.0, 99.875], [0.800, 0.635, 0.400, 0.200]
check("基本9 表：m0 = 0.40(100 − T)^(1/3)、m0²、m0³ の値", all(shown(0.4 * (100 - t) ** (1 / 3), f"{q:.3f}") for t, q in zip(Ts, ms)) and all(shown(q**2, w) for q, w in zip(ms, ("0.640", "0.403", "0.160", "0.040"))) and all(shown(q**3, w) for q, w in zip(ms, ("0.512", "0.256", "0.064", "0.008"))))
q2, q3 = [0.640, 0.403, 0.160, 0.040], [0.512, 0.256, 0.064, 0.008]
sl = lambda q: [(q[i] - q[i + 1]) / (Ts[i + 1] - Ts[i]) for i in range(3)]
check("基本9(2) 傾き m0²：0.059、0.081、0.137。m0³：どれも 0.064", all(shown(a_, w) for a_, w in zip(sl(q2), ("0.059", "0.081", "0.137"))) and all(rel(a_, 0.064) for a_ in sl(q3)))
check("基本9(2) 直線を0までのばすと 100.0 K", rel(99 + 0.064 / 0.064, 100.0))
gs = lambda Tq, i, j: ln(ms[i] / ms[j]) / ln((Tq - Ts[i]) / (Tq - Ts[j]))
check("基本9(3) 与える対数 0.462、0.916、0.693、0.575", shown(ln(0.635 / 0.4), "0.462") and shown(ln(2.5), "0.916") and shown(ln(2), "0.693") and shown(ln(16 / 9), "0.575"))
check("基本9(3) T_c = 101 K なら傾き 0.50 と 1.2（2/1.125 = 16/9）", shown(gs(101, 1, 2), "0.50") and shown(gs(101, 2, 3), "1.2") and shown(0.462 / 0.916, "0.50") and shown(0.693 / 0.575, "1.2") and Fr(2) / Fr(9, 8) == Fr(16, 9))
check("基本9 確かめ T_c = 100 K なら 0.33 と 1/3（ln4 = 1.386）", shown(ln(4), "1.386") and shown(0.462 / 1.386, "0.33") and rel(gs(100, 2, 3), 1 / 3) and shown(gs(100, 1, 2), "0.33") and rel(0.4 * 8 ** (1 / 3), 0.80))
check("基本9 誤り 99.875 K から 0.125 K 先に0。m0² の2点では 101 K と 100.2 K", rel(0.008 / 0.064, 0.125) and shown(99 + 0.160 / 0.081, "101") and shown(99.875 + 0.040 / sl(q2)[2], "100.2"))
check("基本9 もう一歩 0.326 と 1/3 の差は 2% ほど", shown(100 * (1 / 3 - 0.326) / 0.326, "2"))

# ── 基本10　小さな粒の相転移は、どれだけぼやけるか ─────────────────
sq = [(i + 3 * j, (i + 1) % 3 + 3 * j) for i in range(3) for j in range(3)] + [(i + 3 * j, i + 3 * ((j + 1) % 3)) for i in range(3) for j in range(3)]
g10 = True
for K in (0.05, 0.3, 0.44, 0.8, 3):
    _, A = enum(sq, 9, K)
    G = [A(lambda s, j=j: s[:, 0] * s[:, j]) for j in range(9)]
    g10 &= abs(A(lambda s: s[:, 0])) < 1e-12 and max(G) <= 1 + 1e-12 and sum(G) <= 9 + 1e-9 and rel(sum(G), A(lambda s: s.sum(axis=1) ** 2) / 9)
check("基本10(1) 3×3 の粒の数え上げ：⟨σ⟩ = 0、G ≤ 1、和は N 以下（低温で N に近づく）", g10 and sum(G) > 8.99)
nu = 0.630
tL = (0.30 / 10) ** (1 / nu)
check("基本10(2) t = 3.8e-3、2.3 K。平均場近似で 9.0e-4、0.54 K（4分の1ほど）", shown(tL, "3.8e-3") and shown(600 * tL, "2.3") and shown(600 * 3.8e-3, "2.3") and rel(0.03**2, 9.0e-4) and rel(600 * 0.03**2, 0.54) and shown(2.3 / 0.54, "4"))
check("基本10(3) (6.0e4)^0.630 = 1.02e3、L = 3.1e2 nm = 0.31 μm、1 mm は約 3e3 倍", shown(6.0e4**nu, "1.02e3") and shown(0.30 * 6.0e4**nu, "3.1e2") and shown(0.30 * 1.02e3, "3.1e2") and rel(600 / 0.010, 6.0e4) and shown(1e6 / (0.30 * 6.0e4**nu), "3e3"))
check("基本10(3) 1 mm の試料の幅は、0.010 K の 3e3 分の1（約 3e-6 K）より狭い", shown(0.010 / 3e3, "3e-6") and 600 * (0.30 / 1e6) ** (1 / nu) < 1e-7 < 0.010 / (1e6 / (0.30 * 6.0e4**nu)))
check("基本10 確かめ t = 3.8e-3 で ξ = 0.30 × 33 = 10 nm、粒の中は 3.7e4 個", shown(3.8e-3**-nu, "33") and shown(0.30 * 3.8e-3**-nu, "10") and shown((10 / 0.30) ** 3, "3.7e4"))
tw = 0.03**nu
check("基本10 誤り 指数を逆数にし忘れると t = 0.11、66 K、ξ = 1.2 nm", shown(tw, "0.11") and shown(600 * tw, "66") and shown(0.30 * tw**-nu, "1.2"))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
