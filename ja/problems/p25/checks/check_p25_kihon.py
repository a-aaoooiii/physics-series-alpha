#!/usr/bin/env python3
"""問題集 第25巻「複素関数論」基本1〜10 の検算（甲）。
問題文・解説・確かめ・よくある誤り・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と数値（道に沿った数値積分、
流れに乗った点を追う計算、円の上の点の抜き取り）で確かめる。書式は本編と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p25/checks/check_p25_kihon.py"""
import cmath
import math
from decimal import ROUND_HALF_UP, Decimal

import mpmath as mp
import numpy as np
import sympy as sp

I, pi = sp.I, sp.pi
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(e):
    e = sp.simplify(sp.expand_complex(sp.sympify(e)))
    return e == 0 or (not e.free_symbols and abs(complex(sp.N(e, 30))) < 1e-20)


def close(a, b, tol=1e-9):
    return abs(complex(a) - complex(b)) <= tol * max(1.0, abs(complex(b)))


def shown(exact, text):
    """解説に書いた丸めた値 text が、丸める前の値 exact を同じけた数で丸めたものか"""
    v = Decimal(str(sp.N(sp.sympify(exact), 30)))
    return v.quantize(Decimal(text), rounding=ROUND_HALF_UP) == Decimal(text)


GX, GW = np.polynomial.legendre.leggauss(200)


def path(f, z, t0, t1, m=8):
    """道 z(t) に沿った積分（細かく分けたガウス求積。dz は数値微分）"""
    tot = 0
    for k in range(m):
        a, b = t0 + (t1 - t0) * k / m, t0 + (t1 - t0) * (k + 1) / m
        t = (a + b) / 2 + (b - a) / 2 * GX
        h = 1e-5
        dz = (8 * (z(t + h) - z(t - h)) - (z(t + 2 * h) - z(t - 2 * h))) / (12 * h)
        tot += np.sum(GW * f(z(t)) * dz) * (b - a) / 2
    return tot


def seg(f, a, b):
    return path(f, lambda t: a + (b - a) * t, 0, 1)


def loop(f, c=0, r=1.0, n=4096):
    w = c + r * np.exp(2j * np.pi * np.arange(n) / n)
    return np.sum(f(w) * 1j * (w - c)) * 2 * np.pi / n


# ── 基本1　3本の回る矢印 ───────────────────────────────
T = "基本1"
wt = np.linspace(0, 7, 141)
V = [np.cos(wt - 2 * np.pi * k / 3) for k in range(3)]
A = [np.exp(2j * np.pi * k / 3) for k in range(3)]
check(T + "(1) V_k = Re[A_k e^{-iωt}]、A_k = A e^{2πik/3}", all(np.allclose(V[k], (A[k] * np.exp(-1j * wt)).real) for k in range(3)))
check(T + "(1) A1 = −1/2 + (√3/2)i、A2 = −1/2 − (√3/2)i", zero(sp.exp(2 * pi * I / 3) - (-sp.Rational(1, 2) + sp.sqrt(3) / 2 * I)) and zero(sp.exp(4 * pi * I / 3) - (-sp.Rational(1, 2) - sp.sqrt(3) / 2 * I)))
check(T + "(1) 3つの電圧の和はいつも0", np.allclose(sum(V), 0))
B = 1 - sp.exp(2 * pi * I / 3)
check(T + "(2) B = 3/2 − (√3/2)i = √3 e^{−iπ/6}", zero(B - (sp.Rational(3, 2) - sp.sqrt(3) / 2 * I)) and zero(B - sp.sqrt(3) * sp.exp(-I * pi / 6)))
check(T + "(2) V0 − V1 = √3 cos(ωt + π/6)", np.allclose(V[0] - V[1], np.sqrt(3) * np.cos(wt + np.pi / 6)))
p, q = sp.symbols("p q", real=True)
check(T + "(3) (Re w)² = |w|²/2 + Re(w²)/2", zero(p**2 - ((p**2 + q**2) / 2 + sp.re(sp.expand((p + I * q) ** 2)) / 2)))
check(T + "(3) 2乗の和は 3/2 で一定", np.allclose(sum(v**2 for v in V), 1.5))
check(T + "(3) A_k² の和は0、偏角は 0、4π/3、2π/3", abs(sum(a**2 for a in A)) < 1e-14 and close(A[2] ** 2, np.exp(2j * np.pi / 3)) and close(A[1] ** 2, np.exp(4j * np.pi / 3)))
check(T + "(4) 2つでは 2cos²ωt。0 と 2 のあいだ", np.allclose(np.cos(wt) ** 2 + np.cos(wt - np.pi) ** 2, 2 * np.cos(wt) ** 2))
d = np.linspace(0, np.pi, 50)
check(T + " 確かめ 差の振幅 |1 − e^{iδ}| = 2 sin(δ/2)、δ = 2π/3 で √3、π で 2", np.allclose(abs(1 - np.exp(1j * d)), 2 * np.sin(d / 2)) and close(2 * math.sin(math.pi / 3), math.sqrt(3)))
v = [math.cos(math.pi / 2 - 2 * math.pi * k / 3) for k in range(3)]
check(T + " 確かめ ωt = π/2 の値 0、√3/2、−√3/2、2乗の和 3/2、差 −√3/2", close(v[0], 0) and close(v[1], math.sqrt(3) / 2) and close(v[2], -math.sqrt(3) / 2) and close(sum(x * x for x in v), 1.5) and close(math.sqrt(3) * math.cos(2 * math.pi / 3), v[0] - v[1]))
wr = lambda s: math.sqrt(3) * math.cos(s - math.pi / 6)
check(T + " 誤り1 偏角の符号が逆：t = 0 では同じ 3/2、ωt = π/2 で +√3/2", close(wr(0), 1.5) and close(np.sqrt(3) * np.cos(np.pi / 6), 1.5) and close(wr(math.pi / 2), math.sqrt(3) / 2))
check(T + " 誤り2 t = 0 の値 1、−1/2、−1/2 の2乗の和は 3/2（3 ではない）", close(1 + 0.25 + 0.25, 1.5))
check(T + " もう一歩 N 個（3〜9）なら 2乗の和 N/2、N = 2 は一定でない", all(np.allclose(sum(np.cos(wt - 2 * np.pi * k / N) ** 2 for k in range(N)), N / 2) for N in range(3, 10)) and np.ptp(2 * np.cos(wt) ** 2) > 1.9)

# ── 基本2　1/z で円を写す ─────────────────────────────
T = "基本2"
th = np.linspace(0, 2 * np.pi, 721)
C1, C2 = 2 + np.exp(1j * th), 1 + 2 * np.exp(1j * th)
check(T + "(1) C1 の上で z z̄ − 2(z+z̄) + 3 = 0", np.allclose(abs(C1) ** 2 - 4 * C1.real + 3, 0))
check(T + "(1) C1 の像は中心 2/3・半径 1/3", np.allclose(abs(1 / C1 - 2 / 3), 1 / 3))
check(T + "(1) (2/3)² − 1/3 = 1/9、逆向き：像の円の点の 1/w は C1 の上", sp.Rational(4, 9) - sp.Rational(1, 3) == sp.Rational(1, 9) and np.allclose(abs(1 / (2 / 3 + np.exp(1j * th) / 3) - 2), 1))
check(T + "(2) C2 の上で z z̄ − (z+z̄) − 3 = 0、像は中心 −1/3・半径 2/3", np.allclose(abs(C2) ** 2 - 2 * C2.real - 3, 0) and np.allclose(abs(1 / C2 + 1 / 3), 2 / 3) and sp.Rational(1, 9) + sp.Rational(1, 3) == sp.Rational(4, 9))
check(T + "(2) 逆向き：像の円の点の 1/w は C2 の上", np.allclose(abs(1 / (-1 / 3 + 2 * np.exp(1j * th) / 3) - 1), 2))
rng = np.random.default_rng(25)
r_, t_ = np.sqrt(rng.random(4000)), 2 * np.pi * rng.random(4000)
in1, in2 = 2 + 0.999 * r_ * np.exp(1j * t_), 1 + 1.999 * r_ * np.exp(1j * t_)
check(T + "(3) C1 の内側は像の内側へ、C2 の内側は像の外側へ", np.all(abs(1 / in1 - 2 / 3) < 1 / 3) and np.all(abs(1 / in2 + 1 / 3) > 2 / 3))
check(T + "(4) 4点の像", all(close(1 / a, b) for a, b in ((3, 1 / 3), (2 + 1j, (2 - 1j) / 5), (1, 1), (2 - 1j, (2 + 1j) / 5), (1 + 2j, (1 - 2j) / 5), (-1, -1), (1 - 2j, (1 + 2j) / 5))))


def turns(w, c):
    return round(np.sum(np.diff(np.unwrap(np.angle(w - c)))) / (2 * np.pi))


check(T + "(4) C1 の像は反時計回り、C2 の像は時計回り", turns(1 / C1, 2 / 3) == 1 and turns(1 / C2, -1 / 3) == -1)
okc = True
for cc, rr in ((2, 1), (1, 2), (3, 0.4), (0.5, 1.7)):
    okc &= np.allclose(abs(1 / (cc + rr * np.exp(1j * th)) - cc / (cc**2 - rr**2)), rr / abs(cc**2 - rr**2))
check(T + " 確かめ 一般の像の中心 c/(c²−ρ²)。(2,1) で 2/3、(1,2) で −1/3", okc and close(2 / 3, 2 / (4 - 1)) and close(1 / (1 - 4), -1 / 3))
check(T + " 確かめ (2−i)/5 − 2/3 = (−4−3i)/15（大きさ 1/3）、(1−2i)/5 + 1/3 = (8−6i)/15（大きさ 2/3）", close((2 - 1j) / 5 - 2 / 3, (-4 - 3j) / 15) and close(abs(-4 - 3j) / 15, 1 / 3) and close((1 - 2j) / 5 + 1 / 3, (8 - 6j) / 15) and close(abs(8 - 6j) / 15, 2 / 3))
check(T + " 誤り1 1/2 から 1 と 1/3 までの距離 1/2 と 1/6 は違う", close(1 - 1 / 2, 1 / 2) and close(1 / 2 - 1 / 3, 1 / 6))
uu = sp.symbols("uu", real=True)
check(T + " 誤り2 符号を忘れると中心 1/3・半径 2/3 で、w = −1 を通らない", zero((uu**2 - 2 * uu / 3 - sp.Rational(1, 3)) - ((uu - sp.Rational(1, 3)) ** 2 - sp.Rational(4, 9))) and not close(abs(-1 - 1 / 3), 2 / 3))
tt = th[1:-1]
z3 = 1 + np.exp(1j * tt)
z3 = z3[abs(z3) > 1e-3]
check(T + " もう一歩 |z − 1| = 1 の像は Re w = 1/2", np.allclose((1 / z3).real, 0.5))

# ── 基本3　1次の写像 ─────────────────────────────────
T = "基本3"
a_, b_, c_, d_, x, y = sp.symbols("A B C D x y", real=True)
al = ((a_ + d_) + I * (c_ - b_)) / 2
be = ((a_ - d_) + I * (c_ + b_)) / 2
zz, zb = x + I * y, x - I * y
check(T + "(1) αz + βz̄ = (Ax+By) + i(Cx+Dy)", sp.expand(al * zz + be * zb - ((a_ * x + b_ * y) + I * (c_ * x + d_ * y))) == 0)
check(T + "(1) y = −(i/2)(z − z̄)", sp.expand(-I / 2 * (zz - zb) - y) == 0)
check(T + "(1) β = 0 ⇔ A = D、B = −C", sp.solve([sp.re(be), sp.im(be)], [a_, b_], dict=True) == [{a_: d_, b_: -c_}])
s1, s2 = {a_: 2, b_: 0, c_: 0, d_: 1}, {a_: 1, b_: 1, c_: 0, d_: 1}
check(T + "(2) α = 3/2、β = 1/2", al.subs(s1) == sp.Rational(3, 2) and be.subs(s1) == sp.Rational(1, 2))
f3 = lambda t: sp.Rational(3, 2) * sp.exp(I * t) + sp.Rational(1, 2) * sp.exp(-I * t)
check(T + "(2) θ = 0、π/3、π/2 の像 2、1 + (√3/2)i、i", zero(f3(0) - 2) and zero(f3(pi / 3) - 1 - sp.sqrt(3) / 2 * I) and zero(f3(pi / 2) - I))
u2 = 1.5 * np.exp(1j * th) + 0.5 * np.exp(-1j * th)
check(T + "(2) w = 2cosθ + i sinθ、だ円 u²/4 + v² = 1、距離の最大2・最小1", np.allclose(u2, 2 * np.cos(th) + 1j * np.sin(th)) and np.allclose(u2.real**2 / 4 + u2.imag**2, 1) and close(abs(u2).max(), 2) and close(abs(u2).min(), 1))
check(T + "(3) α = 1 − i/2、β = i/2、|α| = √5/2、|β| = 1/2", zero(al.subs(s2) - 1 + I / 2) and zero(be.subs(s2) - I / 2) and zero(sp.Abs(1 - I / 2) - sp.sqrt(5) / 2))
fine = np.linspace(0, 2 * np.pi, 400001)
R3 = np.hypot(np.cos(fine) + np.sin(fine), np.sin(fine))
check(T + "(3) 軸の半分 (√5±1)/2 ≈ 1.62、0.62、積1", close(R3.max(), (np.sqrt(5) + 1) / 2, 1e-8) and close(R3.min(), (np.sqrt(5) - 1) / 2, 1e-8) and shown((sp.sqrt(5) + 1) / 2, "1.62") and shown((sp.sqrt(5) - 1) / 2, "0.62") and zero((sp.sqrt(5) + 1) * (sp.sqrt(5) - 1) / 4 - 1))
X3, Y3 = np.cos(th) + np.sin(th), np.sin(th)
check(T + "(3) 像の面積は π（折れ線の面積を細かくした値）", close(0.5 * abs(np.sum(X3[:-1] * Y3[1:] - X3[1:] * Y3[:-1])), np.pi, 1e-4))
check(T + " 確かめ |α|² − |β|² = AD − BC、(2) は2、(3) は1", zero(sp.expand(al * sp.conjugate(al) - be * sp.conjugate(be) - (a_ * d_ - b_ * c_))) and sp.Rational(9, 4) - sp.Rational(1, 4) == 2 and sp.Rational(5, 4) - sp.Rational(1, 4) == 1)
k = sp.symbols("k", real=True)
sk = {a_: 1, b_: k, c_: 0, d_: 1}
check(T + " 確かめ ずらす量 k で α = 1 − ik/2、β = ik/2", zero(al.subs(sk) - 1 + I * k / 2) and zero(be.subs(sk) - I * k / 2))
wrong = sp.expand(x + I * (zz - zb) / 2)
check(T + " 誤り1 i を忘れると、何もしない写像の α = (1+i)/2、β = (1−i)/2", sp.expand((zz + zb) / 2 + I * (zz - zb) / 2 - ((1 + I) / 2 * zz + (1 - I) / 2 * zb)) == 0 and sp.expand(wrong - zz) != 0)
check(T + " 誤り2 z = 1、i の像 1、1 + i の長さの積 √2", close(abs(1 + 0j) * abs(1 + 1j), math.sqrt(2)))
aa, bb = cmath.phase(1 - 0.5j), cmath.phase(0.5j)
check(T + " もう一歩 a ≈ −27°、b = 90°、長い軸は約 32°", shown(math.degrees(aa), "-27") and close(math.degrees(bb), 90) and shown(math.degrees((aa + bb) / 2), "32"))
im = fine[R3.argmax()]
check(T + " もう一歩・図1(b) 長い軸の向きは (a+b)/2", close(math.atan2(math.sin(im), math.cos(im) + math.sin(im)) % math.pi, (aa + bb) / 2, 1e-4))

# ── 基本4　排水口に吸い込まれる渦 ─────────────────────────
T = "基本4"
Q, G = 1.0, 2.7
vel = lambda z, Q=Q, G=G: np.conj(-(Q + 1j * G) / (2 * np.pi * z))
z0 = 2 * np.exp(0.7j)
check(T + "(1) 成分 −Q/(2πr)、Γ/(2πr)", close(vel(z0) * np.exp(-0.7j), (-Q + 1j * G) / (4 * np.pi)))
pts4 = [z0, 0.3 - 1.1j, -2.5 + 0.2j, -0.04 - 0.03j]
check(T + "(1) 流速の大きさ √(Q²+Γ²)/(2πr)、中心への向きとのなす角の正接 Γ/Q（どの点でも同じ）", all(close(abs(vel(w)), math.hypot(Q, G) / (2 * np.pi * abs(w))) and close(abs(math.tan(cmath.phase(vel(w) / -w))), G / Q) for w in pts4))
Phi = lambda z: -(Q + 1j * G) / (2 * np.pi) * cmath.log(z)
h = 1e-5
check(T + "(1) dΦ/dz = Fx − iFy", close((Phi(z0 + h) - Phi(z0 - h)) / (2 * h), np.conj(vel(z0)), 1e-8))
rs, ts = 1.7, 0.4
check(T + "(2) ψ = −(Γ ln r + Qθ)/(2π)", close(Phi(rs * cmath.exp(1j * ts)).imag, -(G * math.log(rs) + Q * ts) / (2 * math.pi)))


def follow(Q, G, r0, T_, n=20000):
    z, ang, dt = complex(r0), 0.0, T_ / n
    for _ in range(n):
        k1 = vel(z, Q, G); k2 = vel(z + dt / 2 * k1, Q, G); k3 = vel(z + dt / 2 * k2, Q, G); k4 = vel(z + dt * k3, Q, G)
        w = z + dt / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        ang += cmath.phase(w / z)
        z = w
    return z, ang


Tm = 0.9 * np.pi * 4 / Q
zt, an = follow(Q, G, 2.0, Tm)
check(T + "(2) 追った点は r = r0 e^{−(Q/Γ)(θ−θ0)} の上", close(abs(zt), 2 * math.exp(-Q / G * an), 1e-6))
check(T + "(4) 追った点の r² = r0² − Qt/π（t* の9割まで）", close(abs(zt) ** 2, 4 - Q * Tm / np.pi, 1e-6))
zt, an = follow(1.0, 2 * np.pi, 1.0, np.pi * (1 - math.exp(-2)))
check(T + "(2) Γ = 2πQ なら1周で 1/e 倍（≈ 0.37）", close(abs(zt), 1 / math.e, 1e-6) and close(an, 2 * np.pi, 1e-5) and shown(sp.exp(-1), "0.37"))
check(T + " 図1 橙の流線（θ = π で r0 を通る）は、θ = 2π で ln(r/r0) = −1/2。(b) の太い橙の下の端と同じ", close(math.log(math.exp(-(2 * math.pi - math.pi) / (2 * math.pi))), -0.5))
check(T + "(4) 円の面積 ÷ Q で r² = 0", close(4 - Q * (np.pi * 4 / Q) / np.pi, 0))
check(T + " 誤り1 等ポテンシャル線は r = r0 e^{(Γ/Q)(θ−θ0)}（実部が一定）", close(Phi(rs * math.exp(G / Q * 0.3) * cmath.exp(1j * (ts + 0.3))).real, Phi(rs * cmath.exp(1j * ts)).real))
check(T + " 誤り2 r0 ÷ (Q/2πr0) = 2πr0²/Q は、正しい時間の2倍", close(2.0 / (Q / (2 * np.pi * 2.0)), 2 * np.pi * 4 / Q))
t1 = np.pi * (1 - math.exp(-2)); t2 = np.pi * math.exp(-2) * (1 - math.exp(-2))
check(T + " 誤り3 1周の時間の比は 1/e²、足すと π r0²/Q", close(t2 / t1, math.exp(-2)) and close(t1 / (1 - math.exp(-2)), np.pi))
check(T + " もう一歩 (Γ/Q) ln 20/(2π) = ln 20 ≈ 3.0 回", shown(sp.log(20), "3.0"))

# ── 基本5　上を通るか、下を通るか ─────────────────────────
T = "基本5"


def arc(f, sgn, R=1.0):
    """f(θ, z) を、θ = 0 → ±π の半円に沿って積分"""
    t = sgn * (np.pi / 2 + np.pi / 2 * GX)
    z = R * np.exp(1j * t)
    return np.sum(GW * f(t, z) * 1j * z) * sgn * np.pi / 2


inv, inv2, rt = (lambda t, z: 1 / z), (lambda t, z: 1 / z**2), (lambda t, z: np.sqrt(abs(z)) * np.exp(0.5j * t))
check(T + "(1) ±iπ、差 2πi", close(arc(inv, 1), 1j * np.pi) and close(arc(inv, -1), -1j * np.pi) and close(arc(inv, 1) - arc(inv, -1), loop(lambda w: 1 / w)))
check(T + "(2) どちらも2", close(arc(inv2, 1), 2) and close(arc(inv2, -1), 2))
check(T + "(3) −(2/3)(1 ± i)", close(arc(rt, 1), -2 / 3 * (1 + 1j)) and close(arc(rt, -1), -2 / 3 * (1 - 1j)))
check(T + "(3) 終点の √z は i と −i、原始関数 (2/3)z√z は −(2/3)i、+(2/3)i、始点は 2/3", close(cmath.exp(0.5j * math.pi), 1j) and close(cmath.exp(-0.5j * math.pi), -1j) and close(2 / 3 * -1 * 1j - 2 / 3, arc(rt, 1)) and close(2 / 3 * -1 * -1j - 2 / 3, arc(rt, -1)))
check(T + "(4) 大きさ π、2、2√2/3 ≈ 0.94 は π ≈ 3.14 以下", close(abs(arc(inv, 1)), np.pi) and shown(2 * sp.sqrt(2) / 3, "0.94") and close(abs(arc(rt, 1)), 2 * np.sqrt(2) / 3) and close(abs(arc(rt, -1)), 2 * np.sqrt(2) / 3) and shown(pi, "3.14") and 2 < np.pi)
check(T + " 確かめ 半径 R：1/z は ±iπ、1/z² は 2/R", all(close(arc(inv, 1, R), 1j * np.pi) and close(arc(inv2, 1, R), 2 / R) and 2 / R <= np.pi / R for R in (0.5, 3, 40)))
check(T + " 確かめ 2つの道の積分は互いに共役", all(close(arc(f, -1), np.conj(arc(f, 1))) for f in (inv, inv2, rt)))
check(T + " 誤り2 下でも終点を i とすると −(2/3)(1+i)（共役にならない）", close(2 / 3 * (-1) * 1j - 2 / 3, -2 / 3 * (1 + 1j)))
check(T + " もう一歩 整数のべきで違うのは n = −1 だけ", all((abs(arc(lambda t, z: z**n, 1) - arc(lambda t, z: z**n, -1)) > 1e-9) == (n == -1) for n in range(-5, 6)))

# ── 基本6　四角い窓を通り抜ける流れ ───────────────────────
T = "基本6"
f6 = lambda w: 1 / w
sq = [1 - 1j, 1 + 1j, -1 + 1j, -1 - 1j]
check(T + "(1) S1 の4辺はどれも iπ/2、1周 2πi", all(close(seg(f6, sq[k], sq[(k + 1) % 4]), 0.5j * np.pi) for k in range(4)))
cur = lambda t: (1 + 0.8 * t) * np.exp(1j * (0.3 + 4 * t))
check(T + "(2) 曲がった道でも ln(r_Q/r_P) + i(角の増え方)", close(path(f6, cur, 0, 1), math.log(1.8) + 4j, 1e-7))
a6 = math.atan(1 / 3)
right, top, left, bot = seg(f6, 3 - 1j, 3 + 1j), seg(f6, 3 + 1j, 1 + 1j), seg(f6, 1 + 1j, 1 - 1j), seg(f6, 1 - 1j, 3 - 1j)
check(T + "(3) 右 2ai", close(right, 2j * a6))
check(T + "(3) 上 −(1/2)ln5 + i(π/4 − a)", close(top, -0.5 * math.log(5) + 1j * (math.pi / 4 - a6)))
check(T + "(3) 左 −iπ/2", close(left, -0.5j * math.pi))
check(T + "(3) 下 +(1/2)ln5 + i(π/4 − a)", close(bot, 0.5 * math.log(5) + 1j * (math.pi / 4 - a6)))
check(T + "(3) 1周は0、ln(√2/√10) = −(1/2)ln5", abs(right + top + left + bot) < 1e-9 and close(math.log(math.sqrt(2) / math.sqrt(10)), -0.5 * math.log(5)))
check(T + "(4) a ≈ 0.322、1/π ≈ 0.318、右 10.2%（0.102）、上下 7.4%（0.074）、合計 25.0%", shown(sp.atan(sp.Rational(1, 3)), "0.322") and shown(1 / pi, "0.318") and shown(100 * sp.atan(sp.Rational(1, 3)) / pi, "10.2") and shown(100 * (sp.Rational(1, 8) - sp.atan(sp.Rational(1, 3)) / (2 * pi)), "7.4") and shown(sp.atan(sp.Rational(1, 3)) / pi, "0.102") and shown(sp.Rational(1, 8) - sp.atan(sp.Rational(1, 3)) / (2 * pi), "0.074") and close(10.2 + 7.4 + 7.4, 25.0))
check(T + "(4) 与えた値で計算しても 10.2%、7.4%", shown(100 * sp.Rational("0.322") * sp.Rational("0.318"), "10.2") and shown(12.5 - 50 * sp.Rational("0.322") * sp.Rational("0.318"), "7.4"))
far = [seg(f6, a + 200, b + 200) for a, b in ((-1 - 1j, 1 - 1j), (1 - 1j, 1 + 1j), (1 + 1j, -1 + 1j), (-1 + 1j, -1 - 1j))]
check(T + " 確かめ 遠い窓では、どの辺の流束も小さく、和は0", max(abs(w.imag) for w in far) < 0.011 and abs(sum(far)) < 1e-10)
check(T + " 確かめ 上の辺の虚部 arctan3 − π/4 = π/4 − a、実部 (ln2 − ln10)/2", close(math.atan(3) - math.pi / 4, math.pi / 4 - a6) and close((math.log(2) - math.log(10)) / 2, -0.5 * math.log(5)))
check(T + " 誤り1 左の辺を +iπ/2 とすると和は iπ", close(right + top + 0.5j * np.pi + bot, 1j * np.pi))
F6 = lambda w: np.conj(1 / w)
check(T + " 誤り2 上の辺で流れは上向き（Fy > 0）、左向きの成分は負", all(F6(s + 1j).imag > 0 and -F6(s + 1j).real < 0 for s in np.linspace(1, 3, 21)))
check(T + " もう一歩 3回まわると 6πi", close(path(f6, lambda t: (2 + np.cos(t)) * np.exp(3j * t), 0, 2 * np.pi, 24), 6j * np.pi, 1e-6))

# ── 基本7　4点の平均 ─────────────────────────────────
T = "基本7"
av4 = lambda f, z0, r: sum(f(z0 + r * 1j**k) for k in range(4)) / 4
zc = 0.3 - 0.8j
check(T + "(1) (z−z0)^n の4点平均は n が4の倍数で r^n、ほかは0", all(close(av4(lambda w: (w - zc) ** n, zc, 0.7), 0.7**n if n % 4 == 0 else 0, 1e-12) for n in range(0, 13)))
cub = lambda w: (2 - 1j) + 3j * w - 1.5 * w**2 + (0.4 + 1j) * w**3
check(T + "(1) 3次式ではぴったり、4次式ではずれる", close(av4(cub, zc, 1.3), cub(zc), 1e-12) and abs(av4(lambda w: w**4, zc, 1.3) - zc**4) > 1)
check(T + "(2) (cosh1 + cos1)/2、与えた値、1.04169 → 1.0417", close(av4(np.exp, 0, 1.0), (math.cosh(1) + math.cos(1)) / 2) and shown(sp.cosh(1), "1.54308") and shown(sp.cos(1), "0.54030") and close((1.54308 + 0.54030) / 2, 1.04169) and shown((sp.cosh(1) + sp.cos(1)) / 2, "1.0417"))
check(T + "(3) ずれ 1/24 ≈ 0.0417、(2) のずれも 0.0417", shown(sp.Rational(1, 24), "0.0417") and shown((sp.cosh(1) + sp.cos(1)) / 2 - 1, "0.0417"))
check(T + "(3) 次の項 1/8! = 1/40320", math.factorial(8) == 40320)
half = (sp.cosh(sp.Rational(1, 2)) + sp.cos(sp.Rational(1, 2))) / 2 - 1
check(T + "(3) r = 1/2 のずれ 1/384 ≈ 0.0026（本当の値も 0.0026）、比は約16", shown(sp.Rational(1, 384), "0.0026") and shown(half, "0.0026") and shown(((sp.cosh(1) + sp.cos(1)) / 2 - 1) / half, "16"))
uh = lambda X, Y: math.exp(X) * math.cos(Y) + 0.3 * (X**5 - 10 * X**3 * Y**2 + 5 * X * Y**4)
err = lambda f, r: (f(0.4 + r, 0.3) + f(0.4 - r, 0.3) + f(0.4, 0.3 + r) + f(0.4, 0.3 - r)) / 4 - f(0.4, 0.3)
check(T + "(4) 調和関数のずれは、幅を半分にすると約 1/16", abs(err(uh, 0.1) / err(uh, 0.05) - 16) < 0.05)
check(T + " 確かめ x² + y² のずれは r²（1/4 になる）、x² − y² は0", close(err(lambda X, Y: X * X + Y * Y, 0.2), 0.04) and close(err(lambda X, Y: X * X + Y * Y, 0.2) / err(lambda X, Y: X * X + Y * Y, 0.1), 4) and abs(err(lambda X, Y: X * X - Y * Y, 0.2)) < 1e-15)
check(T + " 誤り1 r²/2 なら r = 1 で 0.5", close(1**2 / 2, 0.5))
check(T + " 誤り2 cosh1 ≈ 1.54", shown(sp.cosh(1), "1.54"))
av8 = sum(cmath.exp(cmath.exp(2j * math.pi * k / 8)) for k in range(8)) / 8
check(T + " もう一歩 N = 8 のずれ 1/8! ≈ 0.000025", close(av8 - 1, 1 / 40320, 1e-8) and shown(sp.Rational(1, 40320), "0.000025"))

# ── 基本8　z/(e^z − 1) ────────────────────────────────
T = "基本8"
z = sp.symbols("z")
f8 = z / (sp.exp(z) - 1)
n8 = lambda w: w / (np.exp(w) - 1)
co = [loop(lambda w: n8(w) / w ** (m + 1), 0, 2.0) / (2j * np.pi) for m in range(8)]
check(T + "(1) 係数 1、−1/2、1/12、0", all(close(c, v, 1e-11) for c, v in zip(co, (1, -0.5, 1 / 12, 0))))
check(T + "(1) b3 の計算 −1/24 + 1/12 − 1/24 = 0", -sp.Rational(1, 24) + sp.Rational(1, 12) - sp.Rational(1, 24) == 0 and sp.Rational(1, 4) - sp.Rational(1, 6) == sp.Rational(1, 12))
okp = True
for m in (-3, -2, -1, 1, 2, 3):
    s = 2j * np.pi * m
    okp &= close(loop(n8, s, 1.0) / (2j * np.pi), s, 1e-9) and abs(loop(lambda w: n8(w) * (w - s), s, 1.0)) < 1e-8
check(T + "(2) z = 2πin は1位の極で、(z − a)^{−1} の係数は 2πin", okp)
check(T + "(2) 高さ 2πn のほかに e^z = 1 の点はない（原点は係数0）", abs(loop(n8, 0, 1.0)) < 1e-12 and abs(loop(lambda w: n8(w), 4 + 3j, 2.0)) < 1e-10)
b20, b22 = (abs(sp.bernoulli(m) / sp.factorial(m)) for m in (20, 22))
check(T + "(3) 係数の比から収束半径 2π ≈ 6.28", close(sp.sqrt(b20 / b22), 2 * np.pi, 1e-5) and shown(2 * pi, "6.28"))
check(T + "(4) f(−z) = f(z) + z", sp.simplify(f8.subs(z, -z) - f8 - z) == 0)
check(T + "(4) 奇数次の係数は −1/2 のほか0", close(co[5], 0, 1e-11) and close(co[7], 0, 1e-11))
check(T + " 確かめ x = 1：0.583 と 0.582、e − 1 ≈ 1.718", shown(sp.Rational(7, 12), "0.583") and shown(1 / (sp.E - 1), "0.582") and shown(sp.E - 1, "1.718"))
check(T + " 確かめ x が大きいと f(x) → 0、f(−x) ≈ x", n8(30.0) < 1e-11 and close(n8(-30.0), 30.0, 1e-11))
big = [abs(float(sp.bernoulli(2 * m) / sp.factorial(2 * m))) * 7.0 ** (2 * m) for m in range(2, 20)]
check(T + " 誤り2 x = 7 では、0でない項の大きさが、4次から先は増えていく（2次から4次では減る）", all(b > a for a, b in zip(big, big[1:])) and big[0] < 49 / 12)
check(T + " 誤り3 1 − 1/2 − 1/6 ≈ 0.33", shown(sp.Rational(1, 3), "0.33") and 1 - sp.Rational(1, 2) - sp.Rational(1, 6) == sp.Rational(1, 3))
check(T + " もう一歩 f + z/2 = (z/2)(e^z+1)/(e^z−1) = (z/2)cosh(z/2)/sinh(z/2)", sp.simplify(f8 + z / 2 - z / 2 * (sp.exp(z) + 1) / (sp.exp(z) - 1)) == 0 and all(close(n8(w) + w / 2, w / 2 * cmath.cosh(w / 2) / cmath.sinh(w / 2)) for w in (0.7 + 0.2j, -1.3j, 2.0)))

# ── 基本9　主要部を引くと、何が残るか ───────────────────────
T = "基本9"
f9 = (z**2 + z + 2) / (z**2 * (z - 1))
n9 = sp.lambdify(z, f9, "numpy")
check(T + "(1) 原点の係数 −2、−3、−4、z = 1 の係数 4", close(loop(lambda w: n9(w) * w, 0, 0.5) / (2j * np.pi), -2) and close(loop(n9, 0, 0.5) / (2j * np.pi), -3) and close(loop(lambda w: n9(w) / w, 0, 0.5) / (2j * np.pi), -4) and close(loop(n9, 1, 0.5) / (2j * np.pi), 4))
check(T + "(1) (z² + z + 2)/(z − 1) = −2 − 3z − 4z² − …", sp.expand(sp.series((z**2 + z + 2) / (z - 1), z, 0, 3).removeO() + 2 + 3 * z + 4 * z**2) == 0)
check(T + "(2)(3) f = −2/z² − 3/z + 4/(z − 1)、分子 z² + z + 2", sp.simplify(f9 - (-2 / z**2 - 3 / z + 4 / (z - 1))) == 0 and sp.expand(-2 * (z - 1) - 3 * z * (z - 1) + 4 * z**2 - (z**2 + z + 2)) == 0)
check(T + "(4) |z| = 1/2 で −6πi、|z| = 2 で 2πi", close(loop(n9, 0, 0.5), -6j * np.pi) and close(loop(n9, 0, 2.0), 2j * np.pi))
check(T + "(4) −2/z² の1周は0", abs(loop(lambda w: -2 / w**2, 0, 0.5)) < 1e-12)
check(T + " 確かめ z f(z) → 1", sp.limit(z * f9, z, sp.oo) == 1 and close(1e6 * n9(1e6 + 0j), 1, 1e-5))
check(T + " 確かめ f(−1) = −1、主要部の和 −2 + 3 − 2", f9.subs(z, -1) == -1 and -2 + 3 - 2 == -1)
check(T + " 誤り1 −3/z を落とすと、残り −3/z、|z| = 2 の流束 8π", sp.simplify(f9 + 2 / z**2 - 4 / (z - 1) + 3 / z) == 0 and close(loop(lambda w: -2 / w**2 + 4 / (w - 1), 0, 2.0), 8j * np.pi))

# ── 基本10　極の地図 ─────────────────────────────────
T = "基本10"
poles = {"A": (6 - 0.5j, -6 - 0.5j), "B": (6 - 2j, -6 - 2j), "C": (3 - 0.5j, -3 - 0.5j), "D": (-1j, -4j)}
want = {"A": (1, 36.25), "B": (4, 40), "C": (1, 9.25), "D": (5, 4)}
check(T + "(3) 和 −iγ、積 −ω0² から γ と ω0²", all(close(sum(p_), -1j * want[n][0]) and close(p_[0] * p_[1], -want[n][1]) for n, p_ in poles.items()))
check(T + "(3) その γ と ω0 の分母の根が、もとの極に戻る", all(np.allclose(np.sort_complex(np.roots([1, 1j * want[n][0], -want[n][1]])), np.sort_complex(np.array(p_))) for n, p_ in poles.items()))
check(T + "(3) √36.25 ≈ 6.02、√40 ≈ 6.32、√9.25 ≈ 3.04、D は 2", shown(sp.sqrt(sp.Rational(145, 4)), "6.02") and shown(sp.sqrt(40), "6.32") and shown(sp.sqrt(sp.Rational(37, 4)), "3.04") and math.sqrt(4) == 2)
check(T + "(3) A・B・C では距離 = ω0、D では距離 1 と 4（積が ω0²）", all(close(abs(poles[n][0]), math.sqrt(want[n][1])) for n in "ABC") and abs(poles["D"][0]) * abs(poles["D"][1]) == 4)
check(T + "(1) 回数 6/π ≈ 1.9、3/(2π) ≈ 0.48、3/π ≈ 0.95、1/π ≈ 0.318（与えた値でも同じ）", shown(6 / pi, "1.9") and shown(3 / (2 * pi), "0.48") and shown(3 / pi, "0.95") and shown(1 / pi, "0.318") and shown(sp.Rational("0.318") * 6, "1.9") and shown(sp.Rational("0.318") * sp.Rational(3, 2), "0.48") and shown(sp.Rational("0.318") * 3, "0.95"))


def impulse(g, w2, T_=4.0, n=40000):
    """運動方程式 x'' + γx' + ω0²x = 0 を、x = 0、x' = 1（m = 1）から追う"""
    s, dt = np.array([0.0, 1.0]), T_ / n
    F = lambda s: np.array([s[1], -g * s[1] - w2 * s[0]])
    out = [0.0]
    for _ in range(n):
        k1 = F(s); k2 = F(s + dt / 2 * k1); k3 = F(s + dt / 2 * k2); k4 = F(s + dt * k3)
        s = s + dt / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        out.append(s[0])
    return np.array(out)


tg = np.linspace(0, 4, 4001)
curves = {"A": np.exp(-0.5 * tg) * np.sin(6 * tg) / 6, "B": np.exp(-2 * tg) * np.sin(6 * tg) / 6, "C": np.exp(-0.5 * tg) * np.sin(3 * tg) / 3, "D": (np.exp(-tg) - np.exp(-4 * tg)) / 3}
sim = {n: impulse(want[n][0], want[n][1], n=4000) for n in "ABCD"}
check(T + "(2) 図2 の4つの曲線は、運動方程式を追った結果と一致", all(np.allclose(sim[n], curves[n], atol=1e-7) for n in "ABCD"))
check(T + "(2) D は t > 0 で正のまま、山は1つ", np.all(curves["D"][1:] > 0) and np.sum(np.diff(np.sign(np.diff(curves["D"]))) != 0) == 1)
check(T + "(2) C の振れ幅は A より大きい、図の縦の範囲 −0.2〜0.3 に入る", curves["C"].max() > curves["A"].max() and all(-0.2 < curves[n].min() and curves[n].max() < 0.3 for n in "ABCD"))
check(T + "(2) B は1回揺れる 2π/6 s のあいだに e^{−2.1} ≈ 1/8 まで弱まる", abs(math.exp(-2 * 2 * math.pi / 6) - 1 / 8) < 0.003)
check(T + "(4) 極 ±4π − i/3（≈ 12.6、0.33）：1秒に2回、3秒で 1/e、A より実軸に近い", shown(4 * pi, "12.6") and shown(sp.Rational(1, 3), "0.33") and close(4 * math.pi / (2 * math.pi), 2) and close(math.exp(-3 / 3), 1 / math.e) and 1 / 3 < 0.5 and shown(4 * sp.Rational("3.14"), "12.6"))
check(T + " 確かめ A：−0.5i ± √(36.25 − 0.25) = ±6 − 0.5i、D：(−i)² + 5i(−i) − 4 = 0", math.sqrt(36.25 - 0.25) == 6 and (-1j) ** 2 + 5j * (-1j) - 4 == 0)
r1 = np.roots([1, 0.5j, -36.25])
check(T + " 誤り1 γ = 0.5 とすると虚部は −0.25", np.allclose(r1.imag, -0.25))
r2 = np.roots([1, 4j, -4])
check(T + " もう一歩 ω0 = 2、γ = 4 なら極は −2i で重なる", np.allclose(r2, -2j, atol=1e-6))
s4 = impulse(4, 4, T_=8.0, n=8000)
s5 = impulse(5, 4, T_=8.0, n=8000)
check(T + " もう一歩 γ = 4 のほうが、あとで速く0に近づく（t = 5〜8 s）", np.all(abs(s4[5000:]) < abs(s5[5000:])))

print("すべて OK" if ok_all else "NG があります")
raise SystemExit(0 if ok_all else 1)
