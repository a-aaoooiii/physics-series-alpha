#!/usr/bin/env python3
"""問題集 第36巻「統計力学Ⅱ」発展1〜5・総合1 の検算（丙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・もう一歩・図とヒントの中の数値を、解説の式をなぞらずに確かめる。
式は SymPy で、値は数値（相空間の数値積分、モードの和、乱数の抜き取り、衝突を1回ずつ起こす計算、微分方程式の数値解）で確かめる。
「≈」の値は、丸める前の値を四捨五入して比べる（関数 rd）。
使い方: python3 -B ja/problems/p36/checks/check_p36_hatten.py   （各行が OK なら合格）"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq, minimize_scalar

pi = math.pi
KB, H, U, NA, R, QE = 1.381e-23, 6.626e-34, 1.661e-27, 6.022e23, 8.314, 1.602e-19
ng = 0


def check(name, cond):
    global ng
    good = bool(cond)
    ng += not good
    print(("OK  " if good else "NG  ") + name)


def rd(x, s):
    """x を、文字列 s と同じ桁まで四捨五入すると s になるか（例 rd(5.053, "5.1")、rd(2.12e-9, "2.1e-9")）。"""
    t = Decimal(s)
    return Decimal(repr(float(x))).quantize(Decimal(1).scaleb(t.as_tuple().exponent), rounding=ROUND_HALF_UP) == t


def close(a, b, rel=1e-6, abs_=0.0):
    return abs(a - b) <= max(abs_, rel * abs(b))


def zero(x):
    return sp.simplify(sp.expand(x)) == 0


# ══ 発展1　固体の蒸気の圧力に、プランク定数は現れるか ══════════════════════
m, w, kT, h, e0, e1, T, k, P = sp.symbols("m omega kT h epsilon_0 epsilon_1 T k P", positive=True)
p, q = sp.symbols("p q", real=True)
Ip = sp.integrate(sp.exp(-p**2 / (2 * m * kT)), (p, -sp.oo, sp.oo))
Iq = sp.integrate(sp.exp(-m * w**2 * q**2 / (2 * kT)), (q, -sp.oo, sp.oo))
check("発展1 (1) 運動量のガウス積分 √(2πm k_BT)、位置のガウス積分 √(2πk_BT/(mω²))",
      zero(Ip**2 - 2 * sp.pi * m * kT) and zero(Iq**2 - 2 * sp.pi * kT / (m * w**2)))
zs = (Ip * Iq / h) ** 3 * sp.exp(e0 / kT)
v = (2 * sp.pi * kT / (m * w**2)) ** sp.Rational(3, 2)
check("発展1 (1) z_固 = (2πmk_BT)^{3/2} v e^{ε0/k_BT}/h³", sp.simplify(zs / ((2 * sp.pi * m * kT) ** sp.Rational(3, 2) / h**3 * v * sp.exp(e0 / kT)) - 1) == 0)
Pc = kT * (2 * sp.pi * m * kT) ** sp.Rational(3, 2) / h**3 / zs  # z_固 = (k_BT/P)(…)^{3/2}/h³ を P について解いたもの
check("発展1 (1) P = (k_BT/v) e^{−ε0/k_BT} = (mω²/2π)^{3/2} e^{−ε0/k_BT}/√(k_BT)",
      sp.simplify(Pc / (kT / v * sp.exp(-e0 / kT)) - 1) == 0 and sp.simplify(Pc / ((m * w**2 / (2 * sp.pi)) ** sp.Rational(3, 2) * sp.exp(-e0 / kT) / sp.sqrt(kT)) - 1) == 0)
check("発展1 (1) h が消える（式に h が残らない）", not sp.simplify(Pc).has(h))
lam = lambda PP: sp.simplify(k * T**2 * sp.diff(sp.log(PP.subs(kT, k * T)), T))
check("発展1 (2) 昇華熱 λ = ε0 − k_BT/2", zero(lam(Pc) - (e0 - k * T / 2)))
Pl = kT * (2 * sp.pi * m * kT) ** sp.Rational(3, 2) / h**3 * sp.exp(-e1 / kT)
check("発展1 (3) P に h が残り、λ = ε1 + (5/2)k_BT", Pl.has(h) and zero(lam(Pl) - (e1 + sp.Rational(5, 2) * k * T)))
check("発展1 (3) λ = (3/2 + 1)k_BT − u_固：高温 u_固 = −ε0 + 3k_BT、低温 −ε1 で、どちらも上の λ と一致",
      zero(sp.Rational(5, 2) * k * T - (-e0 + 3 * k * T) - lam(Pc)) and zero(sp.Rational(5, 2) * k * T + e1 - lam(Pl)))
check("発展1 (3) dλ/dT：高温 −k_B/2、低温 +(5/2)k_B", zero(sp.diff(lam(Pc), T) + k / 2) and zero(sp.diff(lam(Pl), T) - sp.Rational(5, 2) * k))
# 数値
TA, mA, PA = 83.8, 6.634e-26, 6.89e4
kTA = KB * TA
lA = 7.75e3 / NA
check("発展1 (2) k_BT = 1.157e-21 J、1原子あたりの昇華熱 1.287e-20 J、k_BT/2 = 0.058e-20 J", rd(kTA, "1.157e-21") and rd(lA, "1.287e-20") and rd(kTA / 2, "0.058e-20"))
eA = lA + kTA / 2
check("発展1 (2) ε0 = 1.34e-20 J、k_BT の 11.6 倍（11.62）", rd(eA, "1.34e-20") and rd(eA / kTA, "11.6") and rd(eA / kTA, "11.62"))
check("発展1 (2) k_BT/P = 1.68e-26 m³、e^{−11.62} = 8.98e-6", rd(kTA / PA, "1.68e-26") and rd(math.exp(-eA / kTA), "8.98e-6"))
vA = kTA / PA * math.exp(-eA / kTA)
qA = vA ** (1 / 3) / math.sqrt(2 * pi)
wA = math.sqrt(kTA / mA) / qA
check("発展1 (2) v = 1.51e-31 m³、3乗根 5.32e-11 m、ずれの幅 2.12e-11 m（0.021 nm、間隔 0.38 nm の 5.6%）",
      rd(vA, "1.51e-31") and rd(vA ** (1 / 3), "5.32e-11") and rd(qA, "2.12e-11") and rd(qA * 1e9, "0.021") and rd(qA / 0.38e-9 * 100, "5.6"))
check("発展1 (2) ω = 6.2e12 rad/s（丸めた値の途中の式でも同じ）", rd(wA, "6.2e12") and rd(math.sqrt(1.157e-21 / 6.634e-26) / 2.12e-11, "6.2e12"))
f_sol = lambda ww: (mA * ww**2 / (2 * pi)) ** 1.5 * math.exp(-eA / kTA) / math.sqrt(kTA) - PA
check("発展1 (2) (1) の P の式を ω について数値で解いても同じ", close(brentq(f_sol, 1e11, 1e14), wA, 1e-6))
# 相空間の数値積分から μ_固、理想気体の μ から P
zq = quad(lambda x: math.exp(-x * x / 2), -12, 12)[0]
zn = (zq * math.sqrt(mA * kTA) * zq * math.sqrt(kTA / (mA * wA**2)) / H) ** 3 * math.exp(eA / kTA)
check("発展1 (1) 数値積分の z_固 から求めた P が 6.89e4 Pa に戻る", close(kTA * (2 * pi * mA * kTA) ** 1.5 / H**3 / zn, PA, 1e-6))
check("発展1 確かめ 1原子あたりの広さは1辺 2.6 nm、v は1辺 0.053 nm、体積の比 1.1e5 = e^{11.62}",
      rd((kTA / PA) ** (1 / 3) * 1e9, "2.6") and rd(vA ** (1 / 3) * 1e9, "0.053") and rd(kTA / PA / vA, "1.1e5") and rd(math.exp(11.62), "1.1e5"))
check("発展1 確かめ 2πk_BT/(hω) = 1 の温度 47 K < 83.8 K", rd(H * wA / (2 * pi * KB), "47") and 2 * pi * kTA / (H * wA) > 1)
check("発展1 確かめ 極限：ε0 → ∞ で P → 0、ω を大きくすると P が増える、(3) で T → 0 で λ → ε1",
      sp.limit(Pc.subs({m: 1, w: 1, kT: 1}), e0, sp.oo) == 0 and sp.simplify(sp.diff(sp.log(Pc), w) * w) == 3 and sp.limit(lam(Pl), T, 0) == e1)
vB = kTA / PA * math.exp(-lA / kTA)
qB = vB ** (1 / 3) / math.sqrt(2 * pi)
wB = math.sqrt(kTA / mA) / qB
check("発展1 誤り1 λ をそのまま ε0 とすると 1.29e-20 J（4% 小さい）、ずれ 0.025 nm、ω = 5.3e12 rad/s（15% ほど小さい）",
      rd(lA, "1.29e-20") and rd((1 - lA / eA) * 100, "4") and rd(qB * 1e9, "0.025") and rd(wB, "5.3e12") and 0.14 < 1 - wB / wA < 0.17)
N = sp.symbols("N", positive=True)
muN = -kT * (sp.log(zs) - sp.log(N) + 1)  # F = −k_BT(N ln z − N ln N + N) を N で割ったもの
PN = kT * (2 * sp.pi * m * kT) ** sp.Rational(3, 2) / h**3 * sp.exp(muN / kT)
check("発展1 誤り2 固体も N! で割ると、P が N に比例する", sp.simplify(sp.diff(sp.log(PN), N) * N) == 1)
check("発展1 誤り3 エネルギーの差だけなら ε1 + (3/2)k_BT で、正しい値と k_BT 違う", zero(lam(Pl) - (e1 + sp.Rational(3, 2) * k * T) - k * T))
zp = 3 * H * wA / (4 * pi)
check("発展1 もう一歩 3つの向きで 3hω/(4π) = 9.8e-22 J、ε0 の 7%", rd(zp, "9.8e-22") and rd(zp / eA * 100, "7"))

# ══ 発展2　谷の中でゆれるか、ぐるぐる回るか ══════════════════════════════
a, x = sp.symbols("a x", positive=True)
ph = sp.symbols("phi", real=True)


def rot(t):
    """t = k_BT/U0。角の分布を数値積分して (⟨U⟩/U0, C/k_B) を返す"""
    A = 1 / t
    W = lambda f: math.exp(-A * (1 - math.cos(f)))
    lim = min(pi, 12 / math.sqrt(A)) if A > 20 else pi
    s0 = quad(W, -lim, lim, epsabs=0, epsrel=1e-12, limit=200)[0]
    s1 = quad(lambda f: W(f) * (1 - math.cos(f)), -lim, lim, epsabs=0, epsrel=1e-12, limit=200)[0] / s0
    s2 = quad(lambda f: W(f) * (1 - math.cos(f)) ** 2, -lim, lim, epsabs=0, epsrel=1e-12, limit=200)[0] / s0
    return s1, 0.5 + A * A * (s2 - s1 * s1)


check("発展2 準備 ⟨E⟩ = k_BT/2 + ⟨U⟩ の温度での差分が、ゆらぎから求めた C と一致（t = 0.7）",
      close(0.5 + (rot(0.7005)[0] - rot(0.6995)[0]) / 0.001, rot(0.7)[1], 1e-5))
check("発展2 (1) a(1 − cos φ) ≈ aφ²/2 − aφ⁴/24", zero(sp.series(1 - sp.cos(ph), ph, 0, 6).removeO() - (ph**2 / 2 - ph**4 / 24)))
J = sp.sqrt(2 * sp.pi / a)
check("発展2 (1) J''(a) = (3/4)√(2π) a^{−5/2} = ∫φ⁴e^{−aφ²/2}/4、⟨φ⁴⟩ = 3/a²",
      zero(sp.diff(J, a, 2) - sp.Rational(3, 4) * sp.sqrt(2 * sp.pi) * a ** sp.Rational(-5, 2))
      and zero(sp.integrate(ph**4 * sp.exp(-a * ph**2 / 2), (ph, -sp.oo, sp.oo)) / 4 - sp.diff(J, a, 2)) and zero(4 * sp.diff(J, a, 2) / J - 3 / a**2))
U0 = sp.symbols("U_0", positive=True)
lq1 = -sp.log(a) / 2 + 1 / (8 * a)
E1 = sp.simplify((k * T / 2 - U0 * sp.diff(lq1, a)).subs(a, U0 / (k * T)))
check("発展2 (1) ⟨E⟩ ≈ k_BT + (k_BT)²/(8U0)、C ≈ k_B(1 + k_BT/(4U0))", zero(E1 - (k * T + (k * T) ** 2 / (8 * U0))) and zero(sp.diff(E1, T) - k * (1 + k * T / (4 * U0))))
for t in (0.02, 0.01):
    check(f"発展2 (1) 数値積分の C/k_B − 1 が t/4 に近づく（t = {t}、比 {(rot(t)[1] - 1) / (t / 4):.3f}）", close((rot(t)[1] - 1) / (t / 4), 1, 3 * t))
check("発展2 (1) φ = ±π のボルツマン因子は e^{−2a}", zero(sp.exp(-a * (1 - sp.cos(sp.pi))) - sp.exp(-2 * a)))
check("発展2 (1) 1 − cos φ の谷は放物線 φ²/2 より外側でゆるい（下にある）", all(1 - math.cos(f) < f * f / 2 for f in np.linspace(0.05, pi, 60)))
Qh = sp.integrate(1 + a * sp.cos(ph) + a**2 * sp.cos(ph) ** 2 / 2, (ph, -sp.pi, sp.pi))
check("発展2 (2) ∫e^{a cos φ}dφ ≈ 2π(1 + a²/4)", zero(Qh - 2 * sp.pi * (1 + a**2 / 4)))
E2 = sp.expand((k * T / 2 - U0 * sp.diff(-a + a**2 / 4, a)).subs(a, U0 / (k * T)))
check("発展2 (2) ⟨E⟩ ≈ k_BT/2 + U0 − U0²/(2k_BT)、C ≈ k_B[1/2 + (U0/k_BT)²/2]",
      zero(E2 - (k * T / 2 + U0 - U0**2 / (2 * k * T))) and zero(sp.diff(E2, T) - k * (sp.Rational(1, 2) + (U0 / (k * T)) ** 2 / 2)))
for t in (10, 30):
    check(f"発展2 (2) 数値積分の C/k_B − 1/2 が 1/(2t²) に近づく（t = {t}）", close((rot(t)[1] - 0.5) * 2 * t * t, 1, 1 / t))
top = minimize_scalar(lambda t: -rot(t)[1], bounds=(0.2, 0.8), method="bounded", options={"xatol": 1e-6})
check("発展2 (3) 山の頂上 k_BT = 0.40U0、C = 1.18k_B。k_BT = U0 で 0.85k_B", rd(top.x, "0.40") and rd(-top.fun, "1.18") and rd(rot(1)[1], "0.85"))
area = quad(lambda t: rot(t)[1] - 0.5, 1e-3, 40, limit=300, epsabs=1e-7)[0] + 0.5 * 1e-3 + 1 / (2 * 40)
check(f"発展2 (3) C と k_B/2 の線にはさまれた面積 = U0（数値 {area:.4f}）", close(area, 1, 1e-3))
check("発展2 (3) 端の値：T → 0 で ⟨U⟩ → 0、T → ∞ で ⟨U⟩ → U0（1 − cos φ の1周の平均は1）",
      rot(1e-3)[0] < 1e-3 and close(rot(2000)[0], 1, 1e-3) and sp.integrate(1 - sp.cos(ph), (ph, -sp.pi, sp.pi)) == 2 * sp.pi)
check("発展2 確かめ k_BT = 0.1U0：式 1.025、数値 1.030。k_BT = 3U0：式 0.556、数値 0.553",
      rd(1 + 0.1 / 4, "1.025") and rd(rot(0.1)[1], "1.030") and rd(0.5 + 0.5 / 9, "0.556") and rd(rot(3)[1], "0.553"))
check("発展2 誤り1 符号を逆にすると k_BT = 0.1U0 で 0.975", rd(1 - 0.1 / 4, "0.975"))
check("発展2 誤り3 運動エネルギーを忘れると、低温 k_B/2・高温 0、面積 ∫C dT は同じ U0", close(rot(1e-2)[1] - 0.5, 0.5, 1e-2) and rot(100)[1] - 0.5 < 1e-3)


def rotn(t, n):
    f = np.linspace(-pi, pi, 24001)[:-1]
    g = 1 - np.cos(n * f)
    W = np.exp(-g / t)
    m1 = (W * g).sum() / W.sum()
    return 0.5 + ((W * g * g).sum() / W.sum() - m1 * m1) / t**2


check("発展2 もう一歩 谷が n 個でも C は同じ（n = 1, 2, 3、t = 0.3, 1）", all(close(rotn(t, n), rot(t)[1], 1e-6) for t in (0.3, 1) for n in (1, 2, 3)))


def crot_fig(t, n=160):  # 図の原稿と同じ計算
    A = 1 / t
    s0 = s1 = s2 = 0.0
    for i in range(n):
        c = math.cos(2 * pi * i / n)
        ww = math.exp(A * (c - 1))
        s0, s1, s2 = s0 + ww, s1 + ww * c, s2 + ww * c * c
    return 0.5 + A * A * (s2 / s0 - (s1 / s0) ** 2)


check("発展2 図1 の曲線の計算が、数値積分と一致（t = 0.03, 0.4, 1, 3）", all(close(crot_fig(t), rot(t)[1], 1e-6) for t in (0.03, 0.4, 1, 3)))

# ══ 発展3　張ったひもは、温度だけでゆれる ══════════════════════════════
L, F, rho, xs, g, y = sp.symbols("L F rho x_s g y", positive=True)
n = sp.symbols("n", integer=True, positive=True)
s = sp.symbols("s", real=True)
an, vn = sp.symbols("a_n v_n", real=True)
Un = sp.integrate(F / 2 * sp.diff(an * sp.sin(n * sp.pi * s / L), s) ** 2, (s, 0, L))
Kn = sp.integrate(rho / 2 * (vn * sp.sin(n * sp.pi * s / L)) ** 2, (s, 0, L))
check("発展3 (1) モード1つのエネルギー Fn²π²a²/(4L) と (ρL/4)(da/dt)²", zero(Un - F * n**2 * sp.pi**2 * an**2 / (4 * L)) and zero(Kn - rho * L * vn**2 / 4))
check("発展3 (1) sin・cos の直交（n = 2, m = 5 で0、同じなら L/2）",
      all(sp.integrate(f(2 * sp.pi * s / L) * f(5 * sp.pi * s / L), (s, 0, L)) == 0 and zero(sp.integrate(f(2 * sp.pi * s / L) ** 2, (s, 0, L)) - L / 2) for f in (sp.sin, sp.cos)))
an2 = 2 * L * kT / (F * n**2 * sp.pi**2)
check("発展3 (1) ⟨a_n²⟩ = 2Lk_BT/(Fn²π²) のとき、a_n の項の平均が k_BT/2", zero(Un.subs(an**2, an2) - kT / 2) or zero(Un / an**2 * an2 - kT / 2))
ysol = sp.solve(sp.Eq(F * y / xs + F * y / (L - xs), g), y)[0]
check("発展3 (2) つり合いの高さ y = g x(L − x)/(FL)、g で微分して k_BT をかけると答え", zero(ysol - g * xs * (L - xs) / (F * L)) and zero(kT * sp.diff(ysol, g) - kT / F * xs * (L - xs) / L))
bn = 2 / L * (sp.integrate(s * (L - xs) / L * sp.sin(n * sp.pi * s / L), (s, 0, xs)) + sp.integrate(xs * (L - s) / L * sp.sin(n * sp.pi * s / L), (s, xs, L)))
check("発展3 (2) 三角の形のフーリエ係数 b_n = (2L/(n²π²)) sin(nπx/L)", zero(sp.simplify(bn - 2 * L / (n**2 * sp.pi**2) * sp.sin(n * sp.pi * xs / L))))
nn = np.arange(1, 400001)
check("発展3 (2) モードの和 Σ(2L/(n²π²))sin² = x(L − x)/L（L = 1.7、x = 0.3, 0.6, 1.4 で数値）",
      all(close((2 * 1.7 / (nn**2 * pi**2) * np.sin(nn * pi * xx / 1.7) ** 2).sum(), xx * (1.7 - xx) / 1.7, 1e-5) for xx in (0.3, 0.6, 1.4)))
# 別の道：ひもを Np 個のおもりの列にして、力の定数の行列の逆行列でゆれを求める（⟨u_i u_j⟩ = k_BT K^{-1}）
Np = 399
K = (np.diag(2 * np.ones(Np)) - np.diag(np.ones(Np - 1), 1) - np.diag(np.ones(Np - 1), -1)) * (Np + 1)  # F = 1、L = 1、間隔 1/(Np+1)
cov = np.linalg.inv(K)
xi = np.arange(1, Np + 1) / (Np + 1)
check("発展3 (2) おもりの列の逆行列でも ⟨u²⟩ = k_BT x(L − x)/(FL)", np.allclose(np.diag(cov), xi * (1 - xi), rtol=1e-9))
rng = np.random.default_rng(36)
modes = np.arange(1, 201)
amp = rng.standard_normal((40000, 200)) * np.sqrt(2 / (modes**2 * pi**2))
uu = amp @ np.sin(modes * pi * 0.3)
check(f"発展3 (2) 乱数で a_n を引いても合う（x = 0.3L、比 {uu.var() / 0.21:.3f}）", close(uu.var(), 0.21, 0.03))
# 力 g を加えたときの応答とゆらぎ：∂⟨u⟩/∂g = β(⟨u²⟩ − ⟨u⟩²)（a_n が3つの場合を直接積分）
bb, gg = 1.3, 0.4
cs = [0.5 * nn_**2 * pi**2 / 2 for nn_ in (1, 2, 3)]
ss = [math.sin(nn_ * pi * 0.3) for nn_ in (1, 2, 3)]


def mean_u(gv):
    tot = 0.0
    for ci, si in zip(cs, ss):
        w_ = 8 / math.sqrt(2 * bb * ci)  # 幅の8倍までで積分する
        z0 = quad(lambda q_: math.exp(-bb * (ci * q_ * q_ - gv * si * q_)), -w_, w_, epsabs=1e-13)[0]
        tot += si * quad(lambda q_: q_ * math.exp(-bb * (ci * q_ * q_ - gv * si * q_)), -w_, w_, epsabs=1e-13)[0] / z0
    return tot


check("発展3 (2) ∂⟨u⟩/∂g = β⟨u²⟩（g = 0、3つのモードを数値積分）", close((mean_u(1e-2) - mean_u(-1e-2)) / 2e-2, bb * sum(si**2 / (2 * bb * ci) for ci, si in zip(cs, ss)), 1e-5))
KT3 = 4.14e-21
u1, u2 = math.sqrt(KT3 * 1.0e-6 / (4 * 1.0e-12)), math.sqrt(KT3 * 0.65 / (4 * 100))
check("発展3 (3) 細い糸 3.2e-8 m = 32 nm（長さの 3%）、弦 2.6e-12 m", rd(u1, "3.2e-8") and rd(u1 * 1e9, "32") and rd(u1 / 1e-6 * 100, "3") and rd(u2, "2.6e-12"))
check("発展3 (3) 弦のゆれは原子の大きさ（0.2〜0.3 nm）の 100 分の1くらい", 0.005 < u2 / 0.25e-9 < 0.02)
check("発展3 (3) 真ん中のゆれのうち n = 1 の分は 8/π² = 0.81（81%）", rd(8 / pi**2, "0.81") and zero(an2.subs(n, 1) / (kT * L / (4 * F)) - 8 / sp.pi**2))
odd = np.arange(1, 101, 2)
check("発展3 (3) n = 100 までのモードで、真ん中のゆれの 99.6%", rd((8 / (pi**2 * odd**2)).sum() * 100, "99.6"))
wn2 = sp.simplify((Un / an**2) / (Kn / vn**2))
check("発展3 (3) 角振動数 ω_n = (nπ/L)√(F/ρ)", zero(wn2 - n**2 * sp.pi**2 * F / (rho * L**2)))
check("発展3 (3) 2πk_BT/(hω_n) > 1 ⇔ n < 2πk_BT/(hω_1)（ω_n = nω_1）", all((2 * pi * 5.5 / (nn_ * 1.0) > 1) == (nn_ < 2 * pi * 5.5) for nn_ in range(1, 80)))
check("発展3 確かめ k_BT/F = 4.1 nm、x ≪ L で ⟨u²⟩ → k_BT x/F（L によらない）", rd(KT3 / 1e-12 * 1e9, "4.1") and sp.limit(kT / F * xs * (L - xs) / L / xs, xs, 0) == kT / F)
gA = 4 * 1e-12 * u1 / 1e-6
check("発展3 確かめ 真ん中を 32 nm 動かす力 4Fy/L = 1.3e-13 N、仕事 gy/2 = 2.1e-21 J = k_BT/2", rd(gA, "1.3e-13") and rd(gA * u1 / 2, "2.1e-21") and close(gA * u1 / 2, KT3 / 2, 1e-9))
check("発展3 誤り1 a_n の項を k_BT とすると、ゆれは √2 倍（2乗の平均は2倍）", zero(sp.sqrt(2 * an2 / an2) - sp.sqrt(2)))
harm = [sum(1 / i for i in range(1, M, 2)) for M in (10**2, 10**4, 10**6)]
check("発展3 誤り2 1 + 1/3 + 1/5 + … は限りなく増える（100倍ごとに (ln 100)/2 ずつ）", all(close(b_ - a_, math.log(100) / 2, 1e-2) for a_, b_ in zip(harm, harm[1:])))
check("発展3 誤り3 F⟨a_n²⟩ は F によらない", not (F * an2).has(F))

# ══ 発展4　押しもどす衝突と、ゆらす衝突は同じもの ══════════════════════════
nd, A, vx, V, M, b, t, dt = sp.symbols("n_d A v_x V M b t Delta_t", positive=True)
fv = sp.sqrt(m / (2 * sp.pi * kT)) * sp.exp(-m * vx**2 / (2 * kT))
vb = sp.sqrt(8 * kT / (sp.pi * m))
I1 = sp.integrate(vx * fv, (vx, 0, sp.oo))
I3 = sp.integrate(vx**3 * fv, (vx, 0, sp.oo))
check("発展4 (1) ∫vf dv = √(k_BT/(2πm)) = ⟨v⟩/4、∫v e^{…}dv = k_BT/m", zero(I1 - vb / 4) and zero(I1 - sp.sqrt(kT / (2 * sp.pi * m))) and zero(sp.integrate(vx * sp.exp(-m * vx**2 / (2 * kT)), (vx, 0, sp.oo)) - kT / m))
force = sp.integrate(sp.expand(nd * A * (2 * m * (vx - V) ** 2 - 2 * m * (vx + V) ** 2)) * fv, (vx, 0, sp.oo))
check("発展4 (1) 力 = −2mnA⟨v⟩V（b = 2mnA⟨v⟩）", zero(force + 2 * m * nd * A * vb * V))


def force_num(Vv):  # m = k_BT = n = A = 1。積分の端を正しくとった力（後ろ：v > V、前：v > −V）
    ff = lambda q_: math.exp(-q_ * q_ / 2) / math.sqrt(2 * pi)
    return quad(lambda q_: 2 * (q_ - Vv) ** 2 * ff(q_), Vv, 12)[0] - quad(lambda q_: 2 * (q_ + Vv) ** 2 * ff(q_), -Vv, 12)[0]


b1 = 2 * math.sqrt(8 / pi)
check("発展4 (1) 端を正しくとった力も −bV に近づき、ずれは V³ の程度（V = 0.02 と 0.04 で8倍）",
      close(force_num(1e-3) / (-b1 * 1e-3), 1, 1e-5) and close((force_num(0.04) + b1 * 0.04) / (force_num(0.02) + b1 * 0.02), 8, 0.02))
check("発展4 (2) ∫v³f dv = k_BT⟨v⟩/(2m)、∫v³e^{−cv²}dv = 1/(2c²) = 2(k_BT/m)²",
      zero(I3 - kT * vb / (2 * m)) and zero(sp.integrate(vx**3 * sp.exp(-m * vx**2 / (2 * kT)), (vx, 0, sp.oo)) - 2 * (kT / m) ** 2))
xi2 = 2 * 4 * m**2 * nd * A * dt * I3
bs = 2 * m * nd * A * vb
check("発展4 (2) ⟨ξ²⟩ = 4mnA⟨v⟩k_BT Δt = 2bk_BT Δt", zero(xi2 - 4 * m * nd * A * vb * kT * dt) and zero(xi2 - 2 * bs * kT * dt))
# 乱数：ポアソン分布で当たる数を引き、流束の重み v f(v) の速さで当てる（m = k_BT = 1、片側の平均の数 lamc）
lamc = 6.0
trial = 200000
xiv = np.zeros(trial)
for sgn in (1, -1):
    cnt = rng.poisson(lamc, trial)
    sp_ = np.sqrt(-2 * np.log(rng.random(cnt.sum())))
    idx = np.repeat(np.arange(trial), cnt)
    xiv += sgn * np.bincount(idx, weights=2 * sp_, minlength=trial)
# 片側の数 = n⟨v⟩AΔt/4 → nA Δt = 4 lamc/⟨v⟩、2bk_BTΔt = 4 nAΔt⟨v⟩ = 16 lamc
check(f"発展4 (2) 乱数の衝突でも ⟨ξ⟩ = 0、⟨ξ²⟩ = 2bk_BTΔt（比 {(xiv**2).mean() / (16 * lamc):.3f}）", abs(xiv.mean()) < 0.1 and close((xiv**2).mean(), 16 * lamc, 0.02))
V2 = kT / M * (1 - sp.exp(-2 * b * t / M))
check("発展4 (3) ⟨V²⟩ の式が微分方程式と初期条件を満たし、行き先が k_BT/M",
      zero(sp.diff(V2, t) + 2 * b / M * V2 - 2 * b * kT / M**2) and V2.subs(t, 0) == 0 and sp.limit(V2, t, sp.oo) == kT / M)
V0 = sp.symbols("V_0", real=True)
new = V0**2 * (1 - b * dt / M) ** 2 + 2 * b * kT * dt / M**2
check("発展4 (3) Δt のあとの ⟨V²⟩ の変化を Δt で割って Δt → 0 とすると、微分方程式の右辺", zero(sp.limit((new - V0**2) / dt, dt, 0) - (-2 * b / M * V0**2 + 2 * b * kT / M**2)))
# 衝突を1回ずつ起こして追う（M = 200m、m = k_BT = 1）
Mr, Vs, acc = 200.0, np.zeros(4000), []
for step in range(3000):
    vf = np.sqrt(-2 * np.log(rng.random(4000)))
    side = rng.integers(0, 2, 4000) * 2 - 1  # +1：後ろの面に +x へ、−1：前の面に −x へ
    rel = vf * side - Vs
    hit = rng.random(4000) < np.clip(side * rel / vf, 0, 2) / 2
    Vs = np.where(hit, Vs + 2 * rel / (Mr + 1), Vs)
    if step > 1500:
        acc.append((Vs**2).mean())
check(f"発展4 (3) 衝突を1回ずつ起こした板でも M⟨V²⟩ = k_BT（比 {Mr * np.mean(acc):.3f}）", close(Mr * np.mean(acc), 1, 0.05))
mN = 28 * U
vN = math.sqrt(8 * KT3 / (pi * mN))
nN = 1.0 / KT3
bN = 2 * mN * nN * 1.0e-6 * vN
check("発展4 (3) n = 2.42e20 /m³、m = 4.65e-26 kg、⟨v⟩ = 476 m/s、b = 1.1e-8 kg/s", rd(nN, "2.42e20") and rd(mN, "4.65e-26") and rd(vN, "476") and rd(bN, "1.1e-8"))
MN = 2.0e-9
check("発展4 (3) M/b = 0.19 s、√⟨V²⟩ = 1.4e-6 m/s、圧力 1/10 で 1.9 s", rd(MN / bN, "0.19") and rd(math.sqrt(KT3 / MN), "1.4e-6") and rd(10 * MN / bN, "1.9"))
check("発展4 問題文 1.0 Pa の平均自由行程（d = 0.37 nm で 6.8 mm）は板の1辺 1.0 mm より長い", rd(KT3 / (math.sqrt(2) * pi * 0.37e-9**2) * 1e3, "6.8"))
rate = nN * vN * 1.0e-6 / 4
ncol = 2 * rate * MN / bN
dV = 2 * mN * vN / MN
check("発展4 確かめ 片面に毎秒 2.9e16 個、両面で 0.19 s に 1.1e16 回、1回で 2.2e-14 m/s、平方根 1.0e8 倍、約 2e-6 m/s",
      rd(rate, "2.9e16") and rd(ncol, "1.1e16") and rd(dV, "2.2e-14") and rd(math.sqrt(ncol), "1.0e8") and rd(dV * math.sqrt(ncol), "2e-6"))
check("発展4 確かめ 短い時間では ⟨V²⟩ ≈ 2bk_BT t/M²", zero(sp.series(V2, t, 0, 2).removeO() - 2 * b * kT * t / M**2))
fw = sp.integrate(nd * A * vx * fv * sp.expand(2 * m * (vx - V) - 2 * m * (vx + V)), (vx, 0, sp.oo))
check("発展4 誤り2 当たる数の変化を忘れると b は半分の mnA⟨v⟩、行き先は 2k_BT/M", zero(fw + m * nd * A * vb * V) and zero(2 * bs * kT / (2 * M * (bs / 2)) - 2 * kT / M))
check("発展4 誤り3 行き先 k_BT/M に n が入っていない", not sp.limit(V2.subs(b, bs), t, sp.oo).has(nd))

# ══ 発展5　粉 1 g の広さを、気体で測る ══════════════════════════════════
yy, c, q1, mu, be, ep1, ep2 = sp.symbols("y c q_1 mu beta epsilon_a epsilon_b", positive=True)
kk = sp.symbols("k", integer=True, positive=True)
th = c * yy / ((1 - yy) * (1 - yy + c * yy))
xi = 1 + c * yy / (1 - yy)
check("発展5 (1) k 個の項 e^{β(ε1 + (k−1)ε2 + kμ)} = c y^k", sp.simplify(sp.exp(be * (ep1 + (kk - 1) * ep2 + kk * mu)) / (sp.exp(be * (ep1 - ep2)) * sp.exp(be * (ep2 + mu)) ** kk) - 1) == 0)
check("発展5 (1) θ = y d ln ξ/dy = cy/[(1 − y)(1 − y + cy)]", zero(sp.simplify(yy * sp.diff(sp.log(xi), yy) - th)))


def th_num(yv, cv, nmax=4000):
    ks = np.arange(1, nmax + 1)
    w_ = cv * yv**ks
    return (ks * w_).sum() / (1 + w_.sum())


check("発展5 (1) 確率を直接足した平均の数とも一致", all(close(th_num(yv, cv), float(th.subs({yy: yv, c: cv})), 1e-9) for yv in (0.05, 0.3, 0.8, 0.95) for cv in (1, 7, 100)))
check("発展5 (1) 通分した分子 (c − 1)(1 − y) + (1 − y + cy) = c", zero((c - 1) * (1 - yy) + (1 - yy + c * yy) - c))
ebm = P * h**3 / (kT * (2 * sp.pi * m * kT) ** sp.Rational(3, 2))
Pst = kT * (2 * sp.pi * m * kT) ** sp.Rational(3, 2) / h**3 * sp.exp(-ep2 / kT)
check("発展5 (1) y = P/P*、y = 1 で μ = −ε2", sp.simplify(sp.exp(ep2 / kT) * ebm / (P / Pst) - 1) == 0 and sp.solve(sp.Eq(ep2 + mu * 0 + sp.Symbol("mu_r", real=True), 0), sp.Symbol("mu_r", real=True)) == [-ep2])
tv = lambda yv, cv: float(th.subs({yy: yv, c: cv}))
check("発展5 (2) c = 1 で y/(1 − y)、原点の傾き1。c = 100 の値：0.01 で約 0.5、0.1 で 1.02、0.5 で 2.0、0.8 で 5.0",
      zero(sp.simplify(th.subs(c, 1) - yy / (1 - yy))) and sp.diff(th.subs(c, 1), yy).subs(yy, 0) == 1 and rd(tv(0.01, 100), "0.5") and rd(tv(0.1, 100), "1.02") and rd(tv(0.5, 100), "2.0") and rd(tv(0.8, 100), "5.0"))
P0s = kT * (2 * sp.pi * m * kT) ** sp.Rational(3, 2) / h**3 * sp.exp(-ep1 / kT)
check("発展5 (2) P*/c = エネルギー −ε1 の席の P0", sp.simplify(Pst / sp.exp((ep1 - ep2) / kT) / P0s - 1) == 0)
check("発展5 (2) c ≫ 1、y ≪ 1 で cy/(1 + cy)（c = 1e4、y = 1e-4 で 0.1% 以内）、y → 1 で (1 − y)θ → 1", close(tv(1e-4, 1e4), 0.5, 1e-3) and sp.limit((1 - yy) * th, yy, 1) == 1)
check("発展5 (3) y/[q(1 − y)] = 1/(q1 c) + (c − 1)y/(q1 c)", zero(sp.simplify(yy / (q1 * th * (1 - yy)) - (1 / (q1 * c) + (c - 1) * yy / (q1 * c)))))
ys, qs = np.array([0.05, 0.10, 0.20, 0.30]), np.array([0.885, 1.019, 1.202, 1.396]) * 1e-3
lin = ys / (qs * (1 - ys))
check("発展5 (3) 測定値は q1 = 1.0e-3 mol、c = 100 から作った値", all(rd(tv(float(yv), 100), f"{qv * 1e3:.3f}") for yv, qv in zip(ys, qs)))
check("発展5 (3) 縦軸の値 59.5、109、208、307", all(rd(l_, t_) for l_, t_ in zip(lin, ("59.5", "109", "208", "307"))))
check("発展5 (3) 傾き (307 − 59.5)/0.25 = 990、切片 59.5 − 990×0.05 = 10", close((307 - 59.5) / 0.25, 990, 1e-12) and close(59.5 - 990 * 0.05, 10, 1e-12))
sl, ic = np.polyfit(ys, lin, 1)
check(f"発展5 (3) 最小2乗でも傾き 990・切片 10（{sl:.1f}、{ic:.2f}）、点のずれは 0.3 以内", rd(sl, "990") and rd(ic, "10") and np.abs(lin - (ic + sl * ys)).max() < 0.3)
check("発展5 (3) q1 = 1.0e-3 mol、c = 100", close(1 / (10 + 990), 1.0e-3) and 990 / 10 + 1 == 100)
area1 = 1.0e-3 * NA * 0.16e-18
dE = KB * 77 * math.log(100)
check("発展5 (3) 表面積 96 m²（1辺 9.8 m の正方形）、ε1 − ε2 = 4.9e-21 J = 0.031 eV", rd(area1, "96") and 9.5 < math.sqrt(area1) < 10 and rd(dE, "4.9e-21") and rd(dE / QE, "0.031"))
check("発展5 確かめ y = 0.20：20/(0.80×20.8) = 1.202、c → ∞ で 1/(1 − y)、y → 0 で cy", rd(20 / (0.80 * 20.8), "1.202") and zero(sp.limit(th, c, sp.oo) - 1 / (1 - yy)) and zero(sp.limit(th / yy, yy, 0) - c))
rr = 3 / (2.0e3 * area1 * 1e3)
check("発展5 確かめ 密度 2.0e3 kg/m³ の球の粒なら半径 16 nm", rd(rr * 1e9, "16"))
a_w = 1.396e-3 * NA * 0.16e-18
check("発展5 誤り1 1.396e-3 mol を1層分とすると約 135 m²（4割大きい）", rd(a_w, "135") and rd((a_w / area1 - 1) * 10, "4"))
xw = 1 / (1 - c * yy)
check("発展5 誤り2 2個目からも −ε1 なら ξ = 1/(1 − cy) で、c = 100 では y = 0.01 で無限大", zero(sp.simplify(1 + c * yy / (1 - c * yy) - xw)) and sp.solve(1 - 100 * yy, yy) == [sp.Rational(1, 100)])
bad = ys / qs
sb = np.diff(bad) / np.diff(ys)
check("発展5 誤り3 y/q は 56.5、98.1、166、215、傾きは 830、680、490", all(rd(b_, t_) for b_, t_ in zip(bad, ("56.5", "98.1", "166", "215"))) and all(rd(s_ / 10, t_) for s_, t_ in zip(sb, ("83", "68", "49"))))

# ══ 総合1　真空をつくる ════════════════════════════════════════════
mW, eW, sS, Aw, Ao, Vol = 18 * U, QE, 1.0e19, 6.0, 1.0e-2, 1.0
K3, K4, P3, P4 = 4.14e-21, 6.21e-21, 5.0e-6, 5.4
pz = lambda TT: KB * TT * (2 * pi * mW * KB * TT) ** 1.5 / H**3 * math.exp(-eW / (KB * TT))
check("総合1 問題文 P0 = 5.0e-6 Pa（300 K）、5.4 Pa（450 K）は模型の値。k_BT = 4.14e-21、6.21e-21 J", rd(pz(300), "5.0e-6") and rd(pz(450), "5.4") and rd(KB * 300, "4.14e-21") and rd(KB * 450, "6.21e-21"))
thw = lambda PP, P0=P3: PP / (PP + P0)
check("総合1 (1) θ = 0.995、0.67、0.020（P0/P = 0.0050、0.50、50）", rd(thw(1e-3), "0.995") and rd(thw(1e-5), "0.67") and rd(thw(1e-7), "0.020") and close(P3 / 1e-3, 0.005) and close(P3 / 1e-7, 50))
check("総合1 (1) 450 K の曲線は右へ約6桁", rd(math.log10(P4 / P3), "6"))
check("総合1 (2) n√(k_BT/(2πm)) = P/√(2πmk_BT)", zero(P / kT * sp.sqrt(kT / (2 * sp.pi * m)) - P / sp.sqrt(2 * sp.pi * m * kT)))
P0y, sg, thy = sp.symbols("P_0 sigma_s theta", positive=True)
Phi = P / sp.sqrt(2 * sp.pi * m * kT)
thP = P / (P + P0y)
tauS = sp.simplify(sg * thP / (Phi * (1 - thP)))
check("総合1 (2) τ = σ_s√(2πmk_BT)/P0（P が消える）", zero(tauS - sg * sp.sqrt(2 * sp.pi * m * kT) / P0y) and not tauS.has(P))
r3, r4 = math.sqrt(2 * pi * mW * K3), math.sqrt(2 * pi * mW * K4)
tau3, tau4 = sS * r3 / P3, sS * r4 / P4
check("総合1 (2) m = 2.99e-26 kg、√(2πmk_BT) = 2.79e-23、τ = 56 s（55.8）", rd(mW, "2.99e-26") and rd(r3, "2.79e-23") and rd(tau3, "56") and rd(tau3, "55.8"))
vW = math.sqrt(8 * K3 / (pi * mW))
vel = np.abs(np.random.default_rng(363).normal(size=(200000, 3))) * math.sqrt(K3 / mW)  # 1辺 1 m の立方体では、1個が1秒あたりに壁に当たる回数は |v_x| + |v_y| + |v_z|
check("総合1 (3) 平均自由行程 6.8 m、壁との衝突 ÷ 分子どうしの衝突 = ℓA壁/(4V) = 約10（乱数でも同じ）、圧力に反比例",
      close(6.8e-3 / 1e-3, 6.8) and rd(6.8 * Aw / (4 * Vol), "10") and close(vel.sum(axis=1).mean() / (vW / 6.8), 6.8 * Aw / (4 * Vol), 0.01)
      and close((1e-3 / r3) * Aw / (1e-3 * Vol / K3), vW * Aw / (4 * Vol), 1e-9))
t0 = 4 * Vol / (Ao * vW)
check("総合1 (4) ⟨v⟩ = 594 m/s、時定数 0.67 s（0.674）、ln 10⁴ = 9.21、6.2 s（約 6 s）", rd(vW, "594") and rd(t0, "0.67") and rd(t0, "0.674") and rd(math.log(1e4), "9.21") and rd(t0 * math.log(1e4), "6.2"))
Ng, Nw = 1e-3 * Vol / K3, sS * Aw * thw(1e-3)
check("総合1 (5) 空間 2.4e17 個、壁 6.0e19 個（約 250 倍）", rd(Ng, "2.4e17") and rd(Nw, "6.0e19") and 240 < Nw / Ng < 255)
ratio = sS * Aw * K3 / (P3 * Vol)
check("総合1 (5) θ ≪ 1 の比 5.0e4", rd(ratio, "5.0e4"))
th1, th2 = thw(1e-3), thw(1e-7)
br = math.log(th1 / th2) - (th1 - th2)
tw = Aw / Ao * tau3 * br
check("総合1 (6) θ2 = 1/51 = 0.0196、角かっこ 3.927 − 0.975 = 2.951、t = 9.9e4 s（約 27 時間）",
      close(th2, 1 / 51) and rd(th2, "0.0196") and rd(math.log(th1 / th2), "3.927") and rd(th1 - th2, "0.975") and rd(br, "2.951") and rd(tw, "9.9e4") and rd(tw / 3600, "27"))
check("総合1 (6) ∫(1/θ − 1)dθ = ln θ − θ", zero(sp.diff(sp.log(thy) - thy, thy) - (1 / thy - 1)))
sol = solve_ivp(lambda t_, Y: [-(sS / tau3) * Y[0] / (1 - Y[0]) * Ao / (sS * Aw)], (0, tw), [th1], method="LSODA", rtol=1e-10, atol=1e-14)
check("総合1 (6) 微分方程式を数値で解いても、同じ時間に θ2 に着く", close(sol.y[0, -1], th2, 1e-3))
# つり合いの仮定をおかず、空間の数 Ng と壁の θ を別々に追う
flux = lambda Ngas: Ngas / Vol * vW / 4


def two(t_, Y):
    ng_, th_ = Y
    on, off = flux(ng_) * Aw * (1 - th_), sS * Aw * th_ / tau3
    return [off - on - flux(ng_) * Ao, (on - off) / (sS * Aw)]


sol2 = solve_ivp(two, (0, 1.2 * tw), [Ng, th1], method="LSODA", rtol=1e-9, atol=[1e3, 1e-13], dense_output=True)
t_hit = brentq(lambda t_: sol2.sol(t_)[0] * K3 / Vol - 1e-7, 1e3, 1.2 * tw)
check(f"総合1 (6) 空間と壁を別々に追っても、1.0e-7 Pa になるのは約 9.9e4 s（{t_hit:.3e} s）", close(t_hit, tw, 5e-3))
check("総合1 (6) 壁なしの 6.2 s の1万倍以上、600τ は約9時間", tw / (t0 * math.log(1e4)) > 1e4 and rd(600 * tau3 / 3600, "9") and close(Aw / Ao, 600))
hits = rng.geometric(1 / 601, 200000) - 1
check(f"総合1 (6) 面積の比で当たる所を選ぶと、口を見つけるまでに壁に当たる回数の平均は約 600（{hits.mean():.0f}）", close(hits.mean(), 600, 0.02))
check("総合1 (7) √ = 3.42e-23、τ(450 K) = 6.3e-5 s、600τ = 0.038 s、約 90 万分の1", rd(r4, "3.42e-23") and rd(tau4, "6.3e-5") and rd(600 * tau4, "0.038") and rd(tau3 / tau4 / 1e5, "9"))
Na, Nb = 1e-6 * Vol / K4, sS * Aw * thw(1e-6, P4)
check("総合1 (7) 空間 1.6e14 個、壁 1.1e13 個、合わせて 1.7e14 個", rd(Na, "1.6e14") and rd(Nb, "1.1e13") and rd(Na + Nb, "1.7e14"))
Pend = brentq(lambda PP: PP * Vol / K3 + sS * Aw * thw(PP) - (Na + Nb), 1e-16, 1e-6)
check("総合1 (7) θ = 2.9e-6、圧力 1.4e-11 Pa（空間の分も入れて解いた値）", rd(thw(Pend), "2.9e-6") and rd(Pend, "1.4e-11") and rd(5.0e-6 * 2.9e-6 * 0.99, "1.4e-11"))
check("総合1 (7) ポンプで引いた 1.0e-6 Pa より5桁近く下", 4.5 < math.log10(1e-6 / Pend) < 5)
nFe = 200 / 0.0558
QF = nFe * 3 * R * 150
check("総合1 (8) 鉄 3.58e3 mol、熱 1.3e7 J、引き離すエネルギー 9.6 J（100 万分の1より小さい）、9.6 J で 1.1e-4 K",
      rd(nFe, "3.58e3") and rd(QF, "1.3e7") and rd(6.0e19 * QE, "9.6") and 6.0e19 * QE / QF < 1e-6 and rd(9.6 / (nFe * 3 * R), "1.1e-4"))
n9 = 1e-7 / K3
check("総合1 (9) 2.4e13 /m³、1 cm³ に 2.4e7 個（ゆらぎ 2.0e-4）、1辺 0.10 mm に 24 個（0.20）",
      rd(n9, "2.4e13") and rd(n9 * 1e-6, "2.4e7") and rd(1 / math.sqrt(n9 * 1e-6), "2.0e-4") and rd(n9 * 1e-12, "24") and rd(1 / math.sqrt(n9 * 1e-12), "0.20"))
fl = 4 * Vol / (Aw * vW)
check("総合1 確かめ 壁に当たるまで 1.1e-3 s、τ ÷ これ = 5.0e4（数の比と一致）", rd(fl, "1.1e-3") and rd(tau3 / fl, "5.0e4") and close(tau3 / fl, ratio, 1e-9))
t10 = 600 * tau3 * (math.log(th1 / thw(10 * P3)) - (th1 - thw(10 * P3)))
check("総合1 確かめ θ = 0.91（P0 の10倍）までは数分", rd(thw(10 * P3), "0.91") and 60 < t10 < 300)
check("総合1 誤り1 空間は全体の 0.4%、口を2倍にすると 14 時間", rd(Ng / (Ng + Nw) * 100, "0.4") and rd(tw / 2 / 3600, "14"))
tb = 600 * tau3 * math.log(th1 / th2)
check("総合1 誤り2 1 − θ を忘れると 1.3e5 s（3割ほど長い）", rd(tb, "1.3e5") and 1.28 < tb / tw < 1.36)
thk = thw(1e-6, P4)
check("総合1 誤り3 θ = 1.9e-7 のままなら 9.3e-13 Pa（15 分の1ほど）", rd(thk, "1.9e-7") and rd(thk * P3, "9.3e-13") and 15 <= Pend / (thk * P3) < 16)
check("総合1 図2 の曲線の式（つり合い＋空間の分）が、別々に追った計算と合う（t = 10、1e3、1e4 s で 3% 以内）",
      all(close(brentq(lambda PP: 600 * tau3 * (math.log(th1 / thw(PP)) - (th1 - thw(PP))) + t0 * math.log(1e-3 / PP) - t_, 1e-8, 1e-3), sol2.sol(t_)[0] * K3 / Vol, 0.03) for t_ in (10, 1e3, 1e4)))
check("総合1 図2 の定数 t0 = 0.6737 s、600τ = 33465 s", close(t0, 0.6737, 1e-3) and close(600 * tau3, 33465, 1e-3))

print(f"（発展・総合：NG {ng} 件）")
sys.exit(1 if ng else 0)
