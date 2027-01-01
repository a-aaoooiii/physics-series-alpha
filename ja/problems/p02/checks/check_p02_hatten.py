#!/usr/bin/env python3
"""問題集 第2巻「近似の技術」発展1〜5・総合1〜2 の検算。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・ヒントの中の数値を、解説の式をなぞらずに確かめる。
式は SymPy で、値は数値（運動を小さな刻みで追う計算、数値積分、数え上げ、乱数の抜き取り）で確かめる。
使い方: python3 -B ja/problems/p02/checks/check_p02_hatten.py   （各行が OK なら合格）"""
import cmath
import math
import random
from fractions import Fraction as Fr

import sympy as sp

random.seed(20261225)
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(a - b)) == 0


def close(a, b, rel=1e-6, abs_=1e-9):
    return abs(a - b) <= max(abs_, rel * abs(b))


def rk4(f, y0, t0, t1, n):
    """y' = f(t, y)（y は並び。複素数でもよい）を、4次のルンゲ-クッタで追う。"""
    h = (t1 - t0) / n
    y, t = list(y0), t0
    for _ in range(n):
        k1 = f(t, y)
        k2 = f(t + h / 2, [a + h / 2 * b for a, b in zip(y, k1)])
        k3 = f(t + h / 2, [a + h / 2 * b for a, b in zip(y, k2)])
        k4 = f(t + h, [a + h * b for a, b in zip(y, k3)])
        y = [a + h / 6 * (p + 2 * q + 2 * r + s) for a, p, q, r, s in zip(y, k1, k2, k3, k4)]
        t += h
    return y


def simpson(f, a, b, n=2000):
    h = (b - a) / n
    s = f(a) + f(b)
    for i in range(1, n):
        s += (4 if i % 2 else 2) * f(a + i * h)
    return s * h / 3


t, s, x, y, u, q = sp.symbols("t s x y u q", real=True)
I = sp.I
pi = math.pi

# ══ 発展1　のびるゴムひもの上のアリ ══════════════════════════════
L0, V, w, kap = sp.symbols("L_0 V w kappa", positive=True)
u1 = w / V * sp.log(1 + V * t / L0)
x1 = u1 * (L0 + V * t)
check("発展1 (1) x = uL は「足もとの速さ + w」の式 dx/dt = w + u dL/dt を満たし、x(0) = 0", eq(sp.diff(x1, t), w + u1 * V) and x1.subs(t, 0) == 0)
T1 = L0 / V * (sp.exp(V / w) - 1)
check("発展1 (1) 時刻 T = (L0/V)(e^(V/w) − 1) で u = 1", eq(sp.simplify(u1.subs(t, T1)), 1))
for Vn in (0.5, 2.0, 5.0):  # L0 = w = 1 で、アリの位置を小さな刻みで追う
    Tn = (math.exp(Vn) - 1) / Vn
    xe = rk4(lambda tt, yy: [1 + yy[0] / (1 + Vn * tt) * Vn], [0.0], 0.0, Tn, 4000)[0]
    check(f"発展1 (1) V = {Vn}w：dx/dt を追うと、時刻 T で右端にいる", close(xe, 1 + Vn * Tn, 1e-8))
check("発展1 (1) V が小さいとき T − L0/w ≈ L0 V/(2w²)", eq(sp.series(T1, V, 0, 2).removeO() - L0 / w, L0 * V / (2 * w**2)))
lg = 100 * 0.434
check("発展1 (2) log10 e^100 = 43.4、T は 10^43 s の桁（本当の値でも）", close(lg, 43.4) and int(100 * math.log10(math.e)) == 43 and round(math.log10(math.e), 3) == 0.434)
check("発展1 (2) 4×10^17 ≈ 10^17.6、比は 10^25.8、およそ 10^26 倍", round(math.log10(4e17), 1) == 17.6 and round(43.4 - 17.6, 1) == 25.8 and round(100 * math.log10(math.e) - math.log10(4e17)) == 26)
check("発展1 (2) V/w = 100、L0/V = 1 s", 1 / 0.01 == 100)
u2 = w / (kap * L0) * (1 - sp.exp(-kap * t))
check("発展1 (2) L = L0 e^(κt)：u' = w/L、行き先 w/(κL0)", eq(sp.diff(u2, t), w / (L0 * sp.exp(kap * t))) and sp.limit(u2, t, sp.oo) == w / (kap * L0))
t2 = -sp.log(1 - kap * L0 / w) / kap
check("発展1 (2) 着く時刻 −ln(1 − κL0/w)/κ で u = 1、κ → 0 で L0/w", eq(sp.simplify(u2.subs(t, t2)), 1) and sp.limit(t2, kap, 0) == L0 / w)
xe = rk4(lambda tt, yy: [1 + 0.6 * yy[0]], [0.0], 0.0, -math.log(1 - 0.6) / 0.6, 4000)[0]
check("発展1 (2) κL0 = 0.6w を小さな刻みで追うと、その時刻に右端", close(xe, math.exp(0.6 * (-math.log(0.4) / 0.6)), 1e-8))
check("発展1 (2) κL0 = w と 2w では、いくら待っても u < 1", all(1 / k_ * (1 - math.exp(-k_ * 30)) < 1 for k_ in (1.0, 2.0)))


def ants(a, grow, start=1, nmax=10**6):
    """a = L0/d。1回の歩きで割合が 1/(a·長さの倍率) 増える。右端に着く歩きの番号（着かなければ None）"""
    tot, ln_ = Fr(0), Fr(start)
    for n in range(1, nmax + 1):
        tot += 1 / (Fr(a) * ln_)
        if tot >= 1:
            return n, tot
        ln_ = grow(ln_)
    return None, tot


rng = True
for a in (Fr(3, 2), 2, 3, 4, 5, 6, 7):
    n, _ = ants(a, lambda L_: L_ + 1, nmax=3000)
    rng &= math.exp(float(a) - 1) <= n < math.exp(float(a))
check("発展1 (3) (ア) 数え上げた回数が e^(L0/d − 1) ≤ n < e^(L0/d) に入る（L0/d = 1.5〜7）", rng)
H = lambda n: sum(1.0 / k for k in range(1, n + 1))  # noqa: E731
check("発展1 (3) ln n ≤ H_(n−1)、H_n ≤ 1 + ln n", all(math.log(n) <= H(n - 1) and H(n) <= 1 + math.log(n) + 1e-15 for n in range(2, 400)))
check("発展1 (3) (イ) d = 0.6L0 なら着き、d = 0.5L0・0.4L0 では着かない（和は 2d/L0 より小さい）",
      ants(Fr(5, 3), lambda L_: 2 * L_, nmax=60)[0] is not None and all(ants(a, lambda L_: 2 * L_, nmax=200)[0] is None and ants(a, lambda L_: 2 * L_, nmax=200)[1] < 2 / Fr(a) for a in (2, Fr(5, 2))))
n4, tot4 = ants(2, lambda L_: L_ + 1)
check("発展1 確かめ L0/d = 2：3回で 11/12、4回で 25/24 → n = 4（e ≈ 2.7 と e² ≈ 7.4 のあいだ）",
      n4 == 4 and tot4 == Fr(25, 24) and Fr(1, 2) + Fr(1, 4) + Fr(1, 6) == Fr(11, 12) and round(math.e, 1) == 2.7 and round(math.e**2, 1) == 7.4)
check("発展1 図1 V = 2w で着く wt/L0 = (e² − 1)/2 = 3.19、κL0 = 2w の行き先は 1/2", round((math.e**2 - 1) / 2, 2) == 3.19)
check("発展1 誤り1 V = w/2：x = wt なら 2L0/w、正しくは 1.30L0/w", close(1 / (1 - 0.5), 2) and round((math.exp(0.5) - 1) / 0.5, 2) == 1.30)
check("発展1 誤り3 1回目の長さを 2L0 とすると n = 10（e² ≈ 7.4 をこえる）", ants(2, lambda L_: L_ + 1, start=2)[0] == 10 and 10 > math.e**2)

# ══ 発展2　ばねにならない谷 ════════════════════════════════════════
k, a, l0, m = sp.symbols("k a l_0 m", positive=True)
U = k * (sp.sqrt(a**2 + y**2) - l0) ** 2
check("発展2 (1) U' = 2k(√(a²+y²) − ℓ0) y/√(a²+y²)", eq(sp.diff(U, y), 2 * k * (sp.sqrt(a**2 + y**2) - l0) * y / sp.sqrt(a**2 + y**2)))
check("発展2 (1) 2次まで：k(a − ℓ0)² + k(1 − ℓ0/a)y²、K = 2k(1 − ℓ0/a)", eq(sp.series(U, y, 0, 3).removeO(), k * (a - l0) ** 2 + k * (1 - l0 / a) * y**2) and eq(sp.diff(U, y, 2).subs(y, 0), 2 * k * (1 - l0 / a)))
Us = U.subs(l0, a)
check("発展2 (1) a = ℓ0：U は ky⁴/(4a²) から始まり、次は y⁶。力は −ky³/a²", eq(sp.series(Us, y, 0, 6).removeO(), k * y**4 / (4 * a**2)) and sp.series(Us, y, 0, 8).removeO().coeff(y, 6) != 0 and eq(-sp.diff(k * y**4 / (4 * a**2), y), -k * y**3 / a**2))
check("発展2 (1) √(a²+y²) の展開の次の項は −y⁴/(8a³)", eq(sp.series(sp.sqrt(a**2 + y**2), y, 0, 6).removeO(), a + y**2 / (2 * a) - y**4 / (8 * a**3)))
Un = lambda yy, an: (math.sqrt(an * an + yy * yy) - 1) ** 2  # noqa: E731
ys = [i / 1000 for i in range(0, 2001)]
check("発展2 (1) a = 1.4、1 では y > 0 で増え続ける。a = 0.6 の底は 0.8（= √(1 − 0.36)）で U = 0、頂上の高さ 0.16",
      all(Un(b, an) > Un(c, an) for an in (1.4, 1.0) for c, b in zip(ys, ys[1:])) and min(ys, key=lambda v: Un(v, 0.6)) == 0.8 and close(Un(0.8, 0.6), 0, abs_=1e-12) and close(Un(0, 0.6), 0.16))
sol = sp.solve([x + y, -2 * y + s, -2 * y - 1], [x, y, s], dict=True)[0]
check("発展2 (2) 次元の式の解 p = 1/2、q = −1/2、r = −1", sol == {x: sp.Rational(1, 2), y: -sp.Rational(1, 2), s: -1})
Iex = simpson(lambda f: 1 / math.sqrt(1 + math.sin(f) ** 2), 0, pi / 2)
Cex = 4 * math.sqrt(2) * Iex
Iz = simpson(lambda z: 2 / math.sqrt((1 + (1 - z * z)) * (1 + (1 - z * z) ** 2)), 0, 1)  # s = 1 − z² とおいた別の置換
check(f"発展2 (3) I を別の置換 s = 1 − z² でも計算して一致（I = {Iex:.6f}）", close(Iz, Iex, 1e-9))
check("発展2 (3) 2π ≈ 6.3 ≤ C ≤ 2√2π ≈ 8.9", 2 * pi < Cex < 2 * math.sqrt(2) * pi and round(2 * pi, 1) == 6.3 and round(2 * math.sqrt(2) * pi, 1) == 8.9)
Cap = 4 * pi / math.sqrt(3) * 49 / 48
check("発展2 (3) 4√2·√(2/3)·π/2 = 4π/√3 ≈ 7.256、49/48 ≈ 1.021、積 ≈ 7.41（問題文の値 3.142・1.732 でも）",
      close(4 * math.sqrt(2) * math.sqrt(2 / 3) * pi / 2, 4 * pi / math.sqrt(3)) and round(4 * 3.142 / 1.732, 3) == 7.256 and round(49 / 48, 3) == 1.021 and round(Cap, 2) == 7.41 and round(4 * 3.142 / 1.732 * 49 / 48, 2) == 7.41)
check("発展2 (3) (1 − p)^(−1/2) = 1 + p/2 + 3p²/8 + 5p³/16 + 35p⁴/128", eq(sp.series((1 - x) ** sp.Rational(-1, 2), x, 0, 5).removeO(), 1 + x / 2 + sp.Rational(3, 8) * x**2 + sp.Rational(5, 16) * x**3 + sp.Rational(35, 128) * x**4))
c2 = sp.cos(2 * u)
check("発展2 (3) ∫cos2φ = 0、∫cos²2φ = π/4、∫cos³2φ = 0、cos⁴2φ の平均 3/8（0〜π/2）", [sp.integrate(c2**j, (u, 0, sp.pi / 2)) for j in (1, 2, 3)] == [0, sp.pi / 4, 0] and eq(sp.integrate(c2**4, (u, 0, sp.pi / 2)) / (sp.pi / 2), sp.Rational(3, 8)))
r4 = 35 / 128 / 81 * 3 / 8
check(f"発展2 (3) 捨てた項 ≈ 0.0013（0.13%、C では 0.01）、正確な C = {Cex:.4f} → 2けたで 7.4", round(r4, 4) == 0.0013 and round(r4 * 7.41, 2) == 0.01 and round(Cex, 1) == 7.4 and abs(Cex - Cap * (1 + r4)) < 2e-3)
kn, mn, an, An = 40.0, 0.10, 0.20, 0.020
Tf = Cex * an / An * math.sqrt(mn / kn)
check("発展2 (3) a/A = 10、√(m/k) = 0.050 s、T = 3.7 s", close(an / An, 10) and close(math.sqrt(mn / kn), 0.05) and round(7.4 * 10 * 0.05, 1) == 3.7 and round(Tf, 1) == 3.7)


def quarter(f, A_, dt):
    """y = A から静かに離して、y = 0 に着くまでの時間（正確な力 f で追う）"""
    st, tt = [A_, 0.0], 0.0
    while True:
        nx = rk4(lambda _t, z: [z[1], f(z[0]) / mn], st, 0, dt, 1)
        if nx[0] <= 0:
            return tt + dt * st[0] / (st[0] - nx[0])
        st, tt = nx, tt + dt


F2 = lambda yy: -2 * kn * (math.sqrt(an * an + yy * yy) - an) * yy / math.sqrt(an * an + yy * yy)  # noqa: E731
Tq = quarter(F2, An, 2e-4)
Tq2 = quarter(F2, An / 2, 2e-4)
check(f"発展2 (3) もとの U のまま運動を追うと T = {4 * Tq:.3f} s（1%以内）、A を半分にすると {Tq2 / Tq:.3f} 倍", close(4 * Tq, Tf, 0.01) and close(Tq2 / Tq, 2, 0.01))
check("発展2 確かめ 力 0.0080 N、加速度 0.080 m/s²、√(2·0.020/0.080) ≈ 0.71 s < T/4 ≈ 0.93 s", close(kn * An**3 / an**2, 0.0080) and close(0.0080 / mn, 0.080) and round(math.sqrt(2 * 0.020 / 0.080), 2) == 0.71 and round(Tf / 4, 2) == 0.93)
Tsp = 2 * pi * math.sqrt(mn / (2 * kn))
check("発展2 誤り1 2k なら 0.22 s で、3.7 s の17分の1。y = 2.0 cm でののびは 1.0 mm", round(Tsp, 2) == 0.22 and round(Tf / Tsp) == 17 and round((math.sqrt(an**2 + An**2) - an) * 1e3, 1) == 1.0 and close(An**2 / (2 * an) * 1e3, 1.0))
check("発展2 誤り3 3/2 でおきかえるだけなら 7.3、次の項 1/48 ≈ 2%", round(4 * pi / math.sqrt(3), 1) == 7.3 and round(100 / 48) == 2)
check("発展2 極限 a → ℓ0 で K → 0", sp.limit(2 * k * (1 - l0 / a), a, l0) == 0)

# ══ 発展3　円周率 ══════════════════════════════════════════════════
for n in (0, 1, 2, 3):
    part = sum((-1) ** j * s ** (2 * j) for j in range(n + 1))
    check(f"発展3 (1) n = {n}：1/(1+s²) = 部分和 + (−s²)^(n+1)/(1+s²)", eq(sp.simplify(1 / (1 + s**2) - part - (-(s**2)) ** (n + 1) / (1 + s**2)), 0))
good = True
for _ in range(300):
    xx, n = random.uniform(-1, 1), random.randint(0, 12)
    pr = sum((-1) ** j * xx ** (2 * j + 1) / (2 * j + 1) for j in range(n + 1))
    good &= abs(math.atan(xx) - pr) <= abs(xx) ** (2 * n + 3) / (2 * n + 3) + 1e-15
check("発展3 (1) 乱数 300 点で |差| ≤ |x|^(2n+3)/(2n+3)", good)
check("発展3 (1) 4/(2n+3) ≤ 10⁻⁵ となる最小の n は 199999（20万項）", Fr(4, 2 * 199999 + 3) <= Fr(1, 10**5) < Fr(4, 2 * 199998 + 3) and (4 * 10**5 - 3) / 2 == 199998.5)


def cmul(p, r):  # 整数のままの複素数のかけ算
    return (p[0] * r[0] - p[1] * r[1], p[0] * r[1] + p[1] * r[0])


z2 = cmul((5, 1), (5, 1))
z4 = cmul(z2, z2)
check("発展3 (2) (5+i)² = 24+10i、(5+i)⁴ = 476+480i = 2(1+i)(239+i)", z2 == (24, 10) and z4 == (476, 480) and cmul((2, 2), (239, 1)) == z4 and cmul((476, 480), (1, -1)) == (956, 4))
al3, be3 = math.atan(0.2), math.atan(1 / 239)
check("発展3 (2) 4α = π/4 + β（m = 0）、どちらも 0 と 1.01 のあいだ（4/5 と 4/4 + 1/239）", close(4 * al3, pi / 4 + be3, 1e-14) and 0 < 4 * al3 < 0.8 and 1 + 1 / 239 < 1.01)
check("発展3 図1 4α は 45° をわずかにこえる", 45 < math.degrees(4 * al3) < 45.3)
e3, e4, e1 = Fr(16, 7 * 5**7), Fr(16, 9 * 5**9), Fr(4, 3 * 239**3)
check("発展3 (3) 上限：3項で 2.9×10⁻⁵、4項で 9.1×10⁻⁷、arctan(1/239) は1項で 9.8×10⁻⁸", round(float(e3) * 1e5, 1) == 2.9 and round(float(e4) * 1e7, 1) == 9.1 and round(float(e1) * 1e8, 1) == 9.8 and e4 == Fr(16 * 512, 9 * 10**9))
ex = [Fr(16, 5), Fr(16, 375), Fr(16, 15625), Fr(16, 546875), Fr(4, 239)]
rd = ["3.2", "0.0426667", "0.0010240", "0.0000293", "0.0167364"]
check("発展3 (3) 5つの項の小数第7位までの値", all(round(float(v), 7) == float(r) for v, r in zip(ex, rd)) and ex[1] == Fr(128, 3000) and ex[2] == Fr(512, 500000) and ex[3] == Fr(2048, 7 * 10**7))
R_ = [Fr(r) for r in rd]
val = R_[0] - R_[1] + R_[2] - R_[3] - R_[4]
rnd = sum(abs(v - r) for v, r in zip(ex, R_))
check("発展3 (3) 和 3.1415916。丸めは3つの値で、合わせて 1.5×10⁻⁷ 以下", val == Fr("3.1415916") and sum(v != r for v, r in zip(ex, R_)) == 3 and rnd <= Fr(15, 10**8))
tot = e4 + e1 + Fr(15, 10**8)
check(f"発展3 (3) 止めた誤差 < 1.02×10⁻⁶、合計 {float(tot):.3e} < 1.2×10⁻⁶、3.14159 < 値 ∓ 1.2×10⁻⁶ < 3.14160", e4 + e1 < Fr(102, 10**8) and tot < Fr(12, 10**7) and Fr("3.14159") < val - Fr(12, 10**7) == Fr("3.1415904") and val + Fr(12, 10**7) == Fr("3.1415928") < Fr("3.14160"))
check("発展3 確かめ π との差 ≈ 1.1×10⁻⁶ < 1.2×10⁻⁶", round((pi - float(val)) * 1e6, 1) == 1.1 and pi - float(val) < 1.2e-6)
check("発展3 確かめ |5+i|⁴ = 676、4·2·(239²+1) = 456976 = 676²", 26**2 == 676 and 4 * 2 * (239**2 + 1) == 456976 == 676**2 == 476**2 + 480**2)
bad3 = R_[0] - R_[1] + R_[2] - R_[4]
check("発展3 誤り1 3項なら 3.1416209、ずれ 2.8×10⁻⁵、16 を忘れた上限 1.8×10⁻⁶", bad3 == Fr("3.1416209") and round((float(bad3) - pi) * 1e5, 1) == 2.8 and round(1 / (7 * 5**7) * 1e6, 1) == 1.8)
check("発展3 誤り2 β を足すと 3.1751", round(4 * (4 * al3 + be3), 4) == 3.1751)
check("発展3 もう一歩 (2+i)(3+i) = 5+5i、arctan(1/2) + arctan(1/3) = π/4", cmul((2, 1), (3, 1)) == (5, 5) and close(math.atan(0.5) + math.atan(1 / 3), pi / 4, 1e-14))

# ══ 発展4　虫の追いかけっこ ════════════════════════════════════════


def bugs(n, frac, steps=6000):
    """n 匹を全部、規則どおりに追う（r0 = v = 1）。1匹の (r, 回った角, 正 n 角形からのずれ)"""
    W = cmath.exp(2j * pi / n)
    T_ = 1 / math.sin(pi / n)
    zs = [W**j for j in range(n)]

    def f(_t, z):
        return [(z[(j + 1) % n] - z[j]) / abs(z[(j + 1) % n] - z[j]) for j in range(n)]

    ang, h = 0.0, frac * T_ / steps
    for _ in range(steps):
        z0 = zs[0]
        zs = rk4(f, zs, 0, h, 1)
        ang += cmath.phase(zs[0] / z0)
    dev = max(abs(zs[j] - zs[0] * W**j) for j in range(n))
    return abs(zs[0]), ang, dev


for n in (3, 4, 5, 12):
    r_, th_, dv = bugs(n, 0.9)
    check(f"発展4 n = {n}：0.9T で r = 0.1 r0、r = r0 e^(−θ tan(π/n))、いつも正多角形", close(r_, 0.1, 1e-6) and close(math.exp(-th_ * math.tan(pi / n)), r_, 1e-6) and dv < 1e-9)
r_, th_, dv = bugs(2, 0.9, 100)
check("発展4 n = 2：回らずに進み、0.9 r0/v で r = 0.1 r0", close(r_, 0.1) and abs(th_) < 1e-9)
check("発展4 (1) |i − 1| = √2、T = r0/(v/√2) = b/v（r0 = b/√2）、道のり b", close(abs(1j - 1), math.sqrt(2)) and close((1 / math.sqrt(2)) / (1 / math.sqrt(2)), 1))
th = sp.Function("theta")(t)
check("発展4 (1) (e^(iθ))' = iθ' e^(iθ)", eq(sp.simplify(sp.diff(sp.exp(I * th), t) - I * sp.diff(th, t) * sp.exp(I * th)), 0))
check("発展4 (2) e^(−π/2) ≈ 0.21、e^(−2π) ≈ 0.0019", round(math.exp(-pi / 2), 2) == 0.21 and round(math.exp(-2 * pi), 4) == 0.0019)
thv = 10 * 2.30 - 0.5 * 0.69
check("発展4 (2) 23.0 − 0.345 ≈ 22.7、3.6 周（正確な ln でも）", round(thv, 1) == 22.7 and round(thv / 6.28, 1) == 3.6 and round(math.log(1e10 / math.sqrt(2)) / (2 * pi), 1) == 3.6)
check("発展4 (3) e^(2πi/n) − 1 = 2 sin(π/n)·i e^(πi/n)", all(abs(cmath.exp(2j * pi / n) - 1 - 2 * math.sin(pi / n) * 1j * cmath.exp(1j * pi / n)) < 1e-12 for n in range(2, 40)))
check("発展4 (3) i e^(πi/n) = −sin(π/n) + i cos(π/n)", all(abs(1j * cmath.exp(1j * pi / n) - complex(-math.sin(pi / n), math.cos(pi / n))) < 1e-12 for n in range(2, 40)))
N_ = sp.symbols("N", positive=True)
check("発展4 (3) n が大きいとき T·πv/(n r0) → 1、1周で縮む割合·n → 2π²", sp.limit(sp.pi / (N_ * sp.sin(sp.pi / N_)), N_, sp.oo) == 1 and sp.limit(N_ * (1 - sp.exp(-2 * sp.pi * sp.tan(sp.pi / N_))), N_, sp.oo) == 2 * sp.pi**2)
check("発展4 (3) n = 1000 で2%", round(100 * (1 - math.exp(-2 * pi * math.tan(pi / 1000)))) == 2)
check("発展4 (3) n = 12 は1周で 0.19 倍（2π²/n は1をこえ、近似は使えない）", round(math.exp(-2 * pi * math.tan(pi / 12)), 2) == 0.19 and 2 * pi**2 / 12 > 1 and 19 < 2 * pi**2 < 20)
check("発展4 誤り2 n = 12：2 sin15° ≈ 0.52、正しくは 1/sin15° ≈ 3.9", round(2 * math.sin(pi / 12), 2) == 0.52 and round(1 / math.sin(pi / 12), 1) == 3.9)
check("発展4 誤り3 1周の時間は毎回 e^(−2π) 倍（等比）", close((math.exp(-2 * pi) - math.exp(-4 * pi)) / (1 - math.exp(-2 * pi)), math.exp(-2 * pi)))

# ══ 発展5　止まった地球 ════════════════════════════════════════════
al, x0 = sp.symbols("alpha x_0", positive=True)
xu = x0 * sp.cos(u) ** 2
tu = sp.sqrt(m * x0**3 / (2 * al)) * (u + sp.sin(u) * sp.cos(u))
vv2 = sp.simplify((sp.diff(xu, u) / sp.diff(tu, u)) ** 2)
check("発展5 (1) t(u) と x(u) は v² = (2α/m)(1/x − 1/x0) を満たす", eq(sp.simplify(sp.expand_trig(vv2 - 2 * al / m * (1 / xu - 1 / x0))), 0))
acc = sp.diff(sp.diff(xu, u) / sp.diff(tu, u), u) / sp.diff(tu, u)
check("発展5 (1) 運動方程式 m x'' = −α/x² も満たす（u = 0.3、0.9、1.4 で数値）", all(close(float((m * acc * xu**2 / al).subs({m: 2, al: 3, x0: 5, u: uu})), -1, 1e-9) for uu in (0.3, 0.9, 1.4)))
# ω = x0 = 1（α/m = 1）で運動を追う。T = π/(2√2)
Tn = pi / (2 * math.sqrt(2))
half = rk4(lambda _t, z: [z[1], -1 / z[0] ** 2], [1.0, 0.0], 0, Tn / 2, 4000)
z_, tt = [1.0, 0.0], 0.0
while z_[0] > 1e-3:
    dt_ = 1e-3 * z_[0] ** 1.5
    z_ = rk4(lambda _t, z: [z[1], -1 / z[0] ** 2], z_, 0, dt_, 1)
    tt += dt_
tt += 2 / 3 * z_[0] / abs(z_[1])
check(f"発展5 (1)(2) 運動を追うと着く時刻 {tt:.5f} = π/(2√2) = {Tn:.5f}（1周 2π の 1/(4√2)）", close(tt, Tn, 1e-4) and close(Tn / (2 * pi), 1 / (4 * math.sqrt(2)), 1e-12))
check("発展5 (2) 円運動 mω²x0 = α/x0² → √(mx0³/(2α)) = 1/(√2 ω) = P/(2√2 π)", eq(sp.sqrt(m * x0**3 / (2 * al)).subs(al, m * q**2 * x0**3).subs(q, sp.Symbol("w0", positive=True)), 1 / (sp.sqrt(2) * sp.Symbol("w0", positive=True))))
check("発展5 (2) 365/(4·1.414) ≈ 64.5 日、約65日", round(365 / (4 * 1.414), 1) == 64.5 and round(365 / (4 * math.sqrt(2))) == 65)
ser_t = sp.series((u + sp.sin(2 * u) / 2), u, 0, 5).removeO()
check("発展5 (3) u + sin2u/2 ≈ 2u − 2u³/3", eq(ser_t, 2 * u - sp.Rational(2, 3) * u**3))
uq = q + q**3 / 3
check("発展5 (3) u = q + q³/3 を入れると √2 ωt = 2q が3次まで合い、s = q² + q⁴/3", eq(sp.series(ser_t.subs(u, uq), q, 0, 5).removeO(), 2 * q) and eq(sp.series(sp.sin(uq) ** 2, q, 0, 6).removeO(), q**2 + q**4 / 3))
check("発展5 (3) q = ωt/√2 で (ωt)²/2 + (ωt)⁴/12", eq((q**2 + q**4 / 3).subs(q, t / sp.sqrt(2)), t**2 / 2 + t**4 / 12))
sf = t**2 / 2 + t**4 / 12
check("発展5 確かめ s'' = 1 + 2s（ω = 1）を、2s に t² を入れて2回積分しても同じ", eq(sp.integrate(sp.integrate(1 + t**2, t), t), sf) and eq(sp.series(1 / (1 - x) ** 2, x, 0, 2).removeO(), 1 + 2 * x))
w2 = 9.87 / 32
check(f"発展5 (3) (ωt)² = π²/32 ≈ 0.308、0.154 + 0.008 = 0.162、追った値 {1 - half[0]:.4f} も 16%", round(w2, 3) == 0.308 and round(w2 / 2, 3) == 0.154 and round(w2**2 / 12, 3) == 0.008 and round(w2 / 2 + w2**2 / 12, 3) == 0.162 and round(100 * (1 - half[0])) == 16)
check("発展5 図1 x(T/2)/x0 = 0.84、破線が0になるのは t/T = 4/π = 1.27", round(half[0], 2) == 0.84 and close(1 - pi**2 / 16 * (4 / pi) ** 2, 0))
check("発展5 確かめ はじめの加速度のままなら P/(√2π) = 82 日", round(365 / (math.sqrt(2) * pi)) == 82 and close(math.sqrt(2) / (2 * pi), 1 / (math.sqrt(2) * pi)))
check("発展5 誤り2 1次で止めると s = q² − q⁴/3（4次の符号が逆）、T/2 で 15%", eq(sp.series(sp.sin(q) ** 2, q, 0, 6).removeO(), q**2 - q**4 / 3) and round(100 * (w2 / 2 - w2**2 / 12)) == 15)
check("発展5 誤り3 ω = 1/P なら T = πP/(2√2) ≈ 1.1P", round(pi / (2 * math.sqrt(2)), 1) == 1.1)
check("発展5 誤り3 同じ ω = 1/P なら、はじめの加速度のままの時間も √2/ω = √2 P ≈ 1.4P で、T = 1.1P より長い。t = P では 1 rad しか回らない", round(math.sqrt(2), 1) == 1.4 and math.sqrt(2) > pi / (2 * math.sqrt(2)) and abs(cmath.exp(1j) - 1) > 0.9)
check("発展5 もう一歩 大きさが半分の軌道の1周の半分：(1/2)^(3/2)/2 = 1/(4√2)", close(0.5**1.5 / 2, 1 / (4 * math.sqrt(2))))

# ══ 総合1　振り子時計 ══════════════════════════════════════════════
day = 86400
per = lambda L_, g_: math.sqrt(L_ / g_)  # noqa: E731
da = per(1 + 1.2e-4, 1) - 1
db = per(1, (6.4e6 / (6.4e6 + 1000)) ** 2) - 1
check("総合1 (1) (a) 6.0×10⁻⁵、5.2 s（周期の式そのままでも）", round(da * 1e5, 1) == 6.0 and round(day * da, 1) == 5.2 and round(day * 6.0e-5, 1) == 5.2)
check("総合1 (1) (b) 1.56×10⁻⁴、13.5 s（周期の式そのままでも）", round(1000 / 6.4e6 * 1e4, 2) == 1.56 and close(day * 1000 / 6.4e6, 13.5) and round(day * db, 1) == 13.5)
th0, thx, w0 = sp.symbols("theta_0 theta omega_0", positive=True)
cs = lambda z: 1 - z**2 / 2 + z**4 / 24  # noqa: E731
check("総合1 (2) 2ω0²(cosθ − cosθ0) を4次まで = ω0²(θ0² − θ²)(1 − (θ0² + θ²)/12)", eq(2 * w0**2 * (cs(thx) - cs(th0)), w0**2 * (th0**2 - thx**2) * (1 - (th0**2 + thx**2) / 12)))
thf = sp.Function("vartheta")(t)
check("総合1 (2) (θ')²/2 − ω0² cosθ の微分は θ'(θ'' + ω0² sinθ)", eq(sp.diff(sp.diff(thf, t) ** 2 / 2 - w0**2 * sp.cos(thf), t), sp.diff(thf, t) * (sp.diff(thf, t, 2) + w0**2 * sp.sin(thf))))
corr = sp.integrate(1 + th0**2 / 24 * (1 + sp.sin(u) ** 2), (u, 0, sp.pi / 2)) / (sp.pi / 2)
check("総合1 (3) 積分すると 1 + θ0²/16", eq(corr, 1 + th0**2 / 16))


def Tex(A_):
    """正確な1往復の時間 ÷ T0（sin(θ/2) = sin(θ0/2) sinφ とおいた積分）"""
    kk = math.sin(A_ / 2) ** 2
    return 2 / pi * simpson(lambda f: 1 / math.sqrt(1 - kk * math.sin(f) ** 2), 0, pi / 2, 400)


def Tsim(A_):
    """振り子の式を小さな刻みで追って、1往復の時間 ÷ T0"""
    st, tt, h = [A_, 0.0], 0.0, 1e-3
    while True:
        nx = rk4(lambda _t, z: [z[1], -math.sin(z[0])], st, 0, h, 1)
        if nx[0] <= 0:
            return 4 * (tt + h * st[0] / (st[0] - nx[0])) / (2 * pi)
        st, tt = nx, tt + h


check(f"総合1 (3) θ0 = 0.10：正確な値 {Tex(0.1) - 1:.4e}、追った値 {Tsim(0.1) - 1:.4e}、式 6.25×10⁻⁴、1日 54 s", close(0.01 / 16, 6.25e-4) and close(day * 6.25e-4, 54) and abs(Tex(0.1) - 1 - 6.25e-4) < 1e-6 and abs(Tsim(0.1) - 1 - 6.25e-4) < 2e-6)
lb = 0.693 / 300
beta = 0.5 ** (1 / 300)
check("総合1 (4) ln β = −0.00231、β ≈ 0.99769 ≈ 0.9977、0.23% 小さくなる", round(lb, 5) == 0.00231 and round(1 - lb, 5) == 0.99769 and round(beta, 4) == 0.9977 and round(100 * (1 - beta), 2) == 0.23)
late = sum(2.0 * (0.1 * beta**j) ** 2 / 16 for j in range(20000))
check(f"総合1 (5) 1往復ずつ足した合計 {late:.4f} s = T0θ0²/(16(1 − β²)) ≈ 0.27 s", close(late, 0.02 / (16 * (1 - beta**2)), 1e-9) and round(late, 2) == 0.27 and round(0.02 / (16 * 0.00462), 2) == 0.27 and round(2 * lb, 5) == 0.00462)
tau, om = sp.symbols("tau omega", positive=True)
lam = -1 / tau + I * om
check("総合1 (6) λ² + (2/τ)λ + ω0² = ω0² − ω² − 1/τ²", eq(sp.expand(lam**2 + 2 / tau * lam + w0**2), w0**2 - om**2 - 1 / tau**2))
thr = sp.exp(-t / tau) * sp.cos(om * t)
check("総合1 (6) e^(−t/τ)cosωt が式を満たす（ω² = ω0² − 1/τ²）", eq(sp.simplify((sp.diff(thr, t, 2) + 2 / tau * sp.diff(thr, t) + (om**2 + 1 / tau**2) * thr)), 0))
tv = 2.0 / 0.00231
f6 = 1 / (2 * 9.87 * 866**2)
check("総合1 (6) τ ≈ 866 s、6.8×10⁻⁸、1日 0.006 s（正確な β でも）", round(tv) == 866 and round(f6 * 1e8, 1) == 6.8 and round(day * f6, 3) == 0.006 and round(1 / (2 * pi**2 * (2 / -math.log(beta)) ** 2) * 1e8, 1) == 6.8)
check("総合1 (6) ω ≈ ω0(1 − 1/(2ω0²τ²)) の展開", eq(sp.series(sp.sqrt(1 - x), x, 0, 2).removeO(), 1 - x / 2))
check("総合1 (6) (4) の振り子では 1/τ < ω0", 1 / 866 < pi)
check("総合1 (7) 1/(ω0τ) ≈ 3.7×10⁻⁴（高さの割合 1.56×10⁻⁴ より大きい）", round(1 / (pi * 866) * 1e4, 1) == 3.7)
ell = 9.8 * 4 / (4 * 9.87)
check("総合1 (7) ℓ ≈ 0.993 m、1.25×10⁻³ 倍で 1.2 mm。短くすると 54 s が消える", round(ell, 3) == 0.993 and round(ell * 1.25e-3 * 1e3, 1) == 1.2 and abs(day * (math.sqrt(1 - 1.25e-3) * Tex(0.1) - 1)) < 0.05)
check("総合1 (7) 振れ角 0.10 → 0.101 で 1.25×10⁻⁵、1日 1.1 s（正確な周期でも）", close(0.1 * 0.001 / 8, 1.25e-5) and round(day * 1.25e-5, 1) == 1.1 and round(day * (Tex(0.101) - Tex(0.1)), 1) == 1.1)
check("総合1 (7) 大きい順：54 > 13.5 > 5.2 > 0.006", 54 > 13.5 > 5.2 > 0.006)
check("総合1 確かめ ∫e^(−2t/τ)dt = τ/2 = 433 s、433·6.25×10⁻⁴ ≈ 0.27 s", sp.integrate(sp.exp(-2 * t / tau), (t, 0, sp.oo)) == tau / 2 and round(866 / 2) == 433 and round(433 * 6.25e-4, 2) == 0.27)
check("総合1 誤り2 θ0²/6 なら1日 144 s、54 s の約 2.7 倍", close(day * 0.01 / 6, 144) and round(144 / 54, 1) == 2.7)
check("総合1 誤り3 公比 β なら約 0.54 s（2倍）。300 往復で遅れは 1/4", round(0.02 / 16 / (1 - beta), 2) == 0.54 and round(0.02 / 16 / (1 - beta) / late, 1) == 2.0 and close(beta**600, 0.25))

# ══ 総合2　曲がりながら止まるロボット ══════════════════════════════


def walk(alp, n, bet=1.0, first_turn=False):
    """向き（角）と位置を1組ずつ動かして追う。ℓ = 1"""
    z, h, out = 0j, (alp if first_turn else 0.0), [0j]
    for j in range(n):
        z += bet**j * complex(math.cos(h), math.sin(h))
        h += alp
        out.append(z)
    return out


good1 = good2 = True
for _ in range(60):
    alp = random.uniform(0.05, 2 * pi - 0.05)
    Z = walk(alp, 25)
    cen = 1 / (1 - cmath.exp(1j * alp))
    for n, zz in enumerate(Z):
        good1 &= abs(zz - math.sin(n * alp / 2) / math.sin(alp / 2) * cmath.exp(1j * (n - 1) * alp / 2)) < 1e-9
        good2 &= abs(abs(zz - cen) - 1 / (2 * math.sin(alp / 2))) < 1e-9
check("総合2 (1) 1組ずつ動かした位置が式と一致（乱数の α 60 通り、25 組まで）", good1)
check("総合2 (2) どの z_n も、中心 ℓ/(1 − e^(iα))、半径 ℓ/(2 sin(α/2)) の円の上", good2)
S5 = walk(math.radians(144), 5)
check("総合2 (2) α = 144°：z_5 = 0、それまでは戻らない、半径 0.53ℓ", abs(S5[5]) < 1e-12 and all(abs(S5[j]) > 0.5 for j in range(1, 5)) and round(1 / (2 * math.sin(math.radians(72))), 2) == 0.53)
check("総合2 (2) 432° = 72°、576° = 216°（360° の違い）、5×144 = 720", 432 - 360 == 72 and 576 - 360 == 216 and 5 * 144 == 720)
c5 = 1 / (1 - cmath.exp(1j * math.radians(144)))
check("総合2 図1 中心 1/2 + (i/2)cot72°", abs(c5 - complex(0.5, 0.5 / math.tan(math.radians(72)))) < 1e-12)
check("総合2 (2) α = 1 rad では、5000 組まで出発点に戻らない（いちばん近いのは 710 組の倍数で、それでも 10⁻⁵ℓ より遠い）", min(abs(zz) for zz in walk(1.0, 5000)[1:]) > 1e-5)
Al = sp.symbols("alpha", positive=True)
check("総合2 (3) 半径·α/ℓ = 1 + α²/24 + …、道のり ÷ 円周 = 1 − α²/24 + …", eq(sp.series(Al / (2 * sp.sin(Al / 2)), Al, 0, 4).removeO(), 1 + Al**2 / 24) and eq(sp.series(2 * sp.sin(Al / 2) / Al, Al, 0, 4).removeO(), 1 - Al**2 / 24))
rt = 60 / (2 * pi / (2 * math.sin(pi / 60)))
check("総合2 (3) N = 60：4.6×10⁻⁴、0.046%（正確な比でも）", round(9.87 / (900 * 24) * 1e4, 1) == 4.6 and round(100 * 9.87 / (900 * 24), 3) == 0.046 and round(100 * (1 - rt), 3) == 0.046)
Z = walk(pi / 2, 80, 0.5)
check("総合2 (4) β = 1/2、α = 90°：0.8 + 0.4i、道のり 2ℓ", abs(Z[-1] - (0.8 + 0.4j)) < 1e-12 and close(sum(0.5**j for j in range(80)), 2))
check("総合2 (4) 乱数の β、α で ℓ/(1 − βe^(iα)) に近づく", all(abs(walk(a_, 800, b_)[-1] - 1 / (1 - b_ * cmath.exp(1j * a_))) < 1e-9 for a_, b_ in [(random.uniform(0.1, 6), random.uniform(0.1, 0.95)) for _ in range(20)]))
z5 = rk4(lambda tt, z: [2.0 * math.exp(-tt / 3) * complex(math.cos(tt / 3), math.sin(tt / 3))], [0j], 0, 100, 20000)[0]
check("総合2 (5) 動きを追うと 3.0 + 3.0i（m）、出発点から 4.2 m", abs(z5 - (3 + 3j)) < 1e-6 and round(3 * 1.41, 1) == 4.2 and round(abs(z5), 1) == 4.2)
v0, Om = sp.symbols("v_0 Omega", positive=True)
lm = -1 / tau + I * Om
check("総合2 (5) −v0/λ = v0τ/(1 − iΩτ)", eq(sp.simplify(-v0 / lm - v0 * tau / (1 - I * Om * tau)), 0))
errs = [abs(2.0 * dt_ / (1 - cmath.exp((-1 / 3 + 1j / 3) * dt_)) - (3 + 3j)) for dt_ in (0.1, 0.01, 0.001)]
check("総合2 (6) Δt = 0.1、0.01、0.001 s で (5) の点に近づく（ずれが 1/10 ずつ）", errs[2] < 2e-3 and all(9 < errs[j] / errs[j + 1] < 11 for j in (0, 1)))
check("総合2 (7) いろいろな Ωτ（負も）で |z − 1/2| = 1/2（v0τ = 1）", all(abs(abs(1 / (1 - 1j * q_) - 0.5) - 0.5) < 1e-12 for q_ in [random.uniform(-50, 50) for _ in range(300)] + [0]))
check("総合2 (7) 虚部 x/(1 + x²) の最大は x = 1 で 1/2、最小は x = −1 で −1/2", max((j / 1000 / (1 + (j / 1000) ** 2), j) for j in range(-5000, 5001)) == (0.5, 1000) and min((j / 1000 / (1 + (j / 1000) ** 2), j) for j in range(-5000, 5001)) == (-0.5, -1000))
check("総合2 (7) |z| = v0τ/√(1 + Ω²τ²)、道のり v0τ", all(close(abs(1 / (1 - 1j * q_)), 1 / math.sqrt(1 + q_ * q_)) for q_ in (0, 0.5, 1, 3)) and sp.integrate(v0 * sp.exp(-t / tau), (t, 0, sp.oo)) == v0 * tau)
exact = [1, 1 + 0.5j, 0.75 + 0.5j, 0.75 + 0.375j, 0.8125 + 0.375j]
check("総合2 確かめ はじめの5組の位置", all(abs(Z[j + 1] - exact[j]) < 1e-12 for j in range(5)))
Zb = walk(pi / 2, 80, 0.5, first_turn=True)
check("総合2 誤り1 回ってから進むと −0.4 + 0.8i。(2) の半径は同じ", abs(Zb[-1] - (-0.4 + 0.8j)) < 1e-12 and all(close(abs(zz - 1j * c_), abs(c_)) for c_ in [1 / (1 - 1j)] for zz in walk(pi / 2, 12, 1.0, True)))
check("総合2 誤り2 |0.8 + 0.4i| ≈ 0.89", round(abs(0.8 + 0.4j), 2) == 0.89)
check("総合2 誤り3 下の端の値を引き忘れると 0 に近づき、X = 0 では原点にいない", abs(2 * cmath.exp(60 * (-1 / 3 + 1j / 3)) / (-1 / 3 + 1j / 3)) < 1e-7 and abs(2 / (-1 / 3 + 1j / 3)) > 4)
check("総合2 誤り3 v0/λ なら −3.0 − 3.0i、Ω = 0 で −v0τ", abs(2 / (-1 / 3 + 1j / 3) - (-3 - 3j)) < 1e-12 and close(2 / (-1 / 3), -6))

print(("すべて OK" if ok_all else "NG があります"))
raise SystemExit(0 if ok_all else 1)
