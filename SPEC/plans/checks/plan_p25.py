#!/usr/bin/env python3
"""問題集 第25巻・読み物 第25巻の目次案（p25.md、r25.md）に書いた式と数値の検算。
使い方: python3 /tmp/plans/checks/plan_p25.py   （すべて OK なら終了コード 0）
式は SymPy で、積分と流れは数値（mpmath・numpy）で、解き方とは別の道から確かめる。"""
import cmath
import sys

import mpmath as mp
import numpy as np
import sympy as sp

mp.mp.dps = 20
ok = True
I = sp.I
pi = sp.pi
z = sp.symbols("z")
x, y = sp.symbols("x y", real=True)


def show(tag, name, res):
    global ok
    print(("OK " if res else "NG ") + tag + " " + name)
    ok &= bool(res)


def near(tag, name, a, b, tol=1e-9):
    a, b = complex(a), complex(b)
    res = abs(a - b) <= tol * max(1.0, abs(b))
    show(tag, f"{name}（{a:.6g} と {b:.6g}）", res)


def zero(tag, name, e):
    e = sp.simplify(sp.sympify(e))
    res = e == 0
    if not res and not e.free_symbols:
        res = abs(complex(sp.N(e, 30))) < 1e-20
    show(tag, name, res)


def loop(f, c=0, r=1.0, n=2048):
    """円 |z-c|=r を反時計回りに1周する積分（等間隔の和。正則なら指数関数的に正確）"""
    t = 2 * np.pi * np.arange(n) / n
    w = c + r * np.exp(1j * t)
    return np.sum(f(w) * 1j * (w - c)) * 2 * np.pi / n


def seg(f, a, b, n=400):
    """線分 a→b の積分（ガウス求積）"""
    s, w = np.polynomial.legendre.leggauss(n)
    zz = (a + b) / 2 + (b - a) / 2 * s
    return np.sum(w * f(zz)) * (b - a) / 2


# ───────── 基本1
t = "基本1"
w3 = sp.exp(2 * pi * I / 3)
zero(t, "3本の矢印の和は0", sp.expand_complex(1 + w3 + w3**2))
zero(t, "差 1 - e^{2πi/3} = √3 e^{-iπ/6}", sp.expand_complex(1 - w3 - sp.sqrt(3) * sp.exp(-I * pi / 6)))
wt = np.linspace(0, 7, 50)
V = [np.cos(wt - 2 * np.pi * k / 3) for k in range(3)]
show(t, "V0 - V1 = √3 cos(ωt + π/6)", np.allclose(V[0] - V[1], np.sqrt(3) * np.cos(wt + np.pi / 6)))
show(t, "2乗の和は 3/2 で一定", np.allclose(sum(v**2 for v in V), 1.5))
show(t, "逆向きの2本では 2乗の和が 2cos² ωt", np.allclose(np.cos(wt) ** 2 + np.cos(wt - np.pi) ** 2, 2 * np.cos(wt) ** 2))
zero(t, "(Re w)² = |w|²/2 + Re(w²)/2", sp.expand(x**2 - ((x**2 + y**2) / 2 + sp.re(sp.expand((x + I * y) ** 2)) / 2)))

# ───────── 基本2
t = "基本2"
th = np.linspace(0, 2 * np.pi, 400)
c1 = 2 + np.exp(1j * th)
show(t, "|z-2|=1 の像は中心 2/3・半径 1/3", np.allclose(abs(1 / c1 - 2 / 3), 1 / 3))
show(t, "中心 2 の像は 1/2（2/3 ではない）", 1 / 2 != 2 / 3)
near(t, "点 2+i の像 (2-i)/5", 1 / (2 + 1j), (2 - 1j) / 5)
c2 = 1 + 2 * np.exp(1j * th)
show(t, "|z-1|=2 の像は中心 -1/3・半径 2/3", np.allclose(abs(1 / c2 + 1 / 3), 2 / 3))


def turns(w, c):
    return round(np.sum(np.diff(np.unwrap(np.angle(w - c)))) / (2 * np.pi))


show(t, "1つ目の像は反時計回り、2つ目は時計回り", turns(1 / c1, 2 / 3) == 1 and turns(1 / c2, -1 / 3) == -1)

# ───────── 基本3
t = "基本3"
A, B, C, D = sp.symbols("A B C D", real=True)
al = ((A + D) + I * (C - B)) / 2
be = ((A - D) + I * (C + B)) / 2
zz, zb = x + I * y, x - I * y
zero(t, "f = αz + β z̄ の分解", sp.expand(al * zz + be * zb - ((A * x + B * y) + I * (C * x + D * y))))
zero(t, "行列式 = |α|² - |β|²", sp.expand(al * sp.conjugate(al) - be * sp.conjugate(be) - (A * D - B * C)))
s1 = {A: 2, B: 0, C: 0, D: 1}
s2 = {A: 1, B: 1, C: 0, D: 1}
show(t, "x方向2倍：α=3/2, β=1/2", al.subs(s1) == sp.Rational(3, 2) and be.subs(s1) == sp.Rational(1, 2))
show(t, "ずらし変形：α=1-i/2, β=i/2", sp.simplify(al.subs(s2) - (1 - I / 2)) == 0 and sp.simplify(be.subs(s2) - I / 2) == 0)
u, v, thx = np.cos(th) + np.sin(th), np.sin(th), None
rr = np.hypot(np.cos(np.linspace(0, 2 * np.pi, 200001)) + np.sin(np.linspace(0, 2 * np.pi, 200001)), np.sin(np.linspace(0, 2 * np.pi, 200001)))
near(t, "だ円の長いほうの半径 (√5+1)/2", rr.max(), (np.sqrt(5) + 1) / 2, 1e-8)
near(t, "短いほうの半径 (√5-1)/2", rr.min(), (np.sqrt(5) - 1) / 2, 1e-8)

# ───────── 基本4
t = "基本4"
Q, G = 1.0, 2.7


def drain(p):
    c = np.conj(-(Q + 1j * G) / (2 * np.pi * p))
    return c


p = 2 * np.exp(0.7j)
F = drain(p) * np.exp(-0.7j)
near(t, "半径の向き -Q/2πr、回る向き Γ/2πr", F, (-Q + 1j * G) / (2 * np.pi * 2))
# 流線を時間で追い、r = r0 exp(-(Q/Γ)(θ-θ0)) と r² = r0² - Qt/π を確かめる
pt, T, n = 2 + 0j, 0.9 * np.pi * 4 / Q, 20000
ang, dt = 0.0, T / n
for _ in range(n):
    k1 = drain(pt); k2 = drain(pt + dt / 2 * k1); k3 = drain(pt + dt / 2 * k2); k4 = drain(pt + dt * k3)
    new = pt + dt / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
    ang += cmath.phase(new / pt)
    pt = new
near(t, "r² = r0² - Qt/π", abs(pt) ** 2, 4 - Q * T / np.pi, 1e-6)
near(t, "流線 r = r0 e^{-(Q/Γ)θ}", abs(pt), 2 * np.exp(-Q / G * ang), 1e-6)
near(t, "Γ=2πQ なら1周で半径が 1/e 倍", np.exp(-2 * np.pi * Q / (2 * np.pi * Q)), 1 / np.e)

# ───────── 基本5
t = "基本5"


def arc(f, a, b, n=300):
    s, w = np.polynomial.legendre.leggauss(n)
    tt = (a + b) / 2 + (b - a) / 2 * s
    return np.sum(w * f(tt) * 1j * np.exp(1j * tt)) * (b - a) / 2


near(t, "∫dz/z 上まわり iπ", arc(lambda q: np.exp(-1j * q), 0, np.pi), 1j * np.pi)
near(t, "∫dz/z 下まわり -iπ", arc(lambda q: np.exp(-1j * q), 0, -np.pi), -1j * np.pi)
near(t, "∫dz/z² 上まわり 2", arc(lambda q: np.exp(-2j * q), 0, np.pi), 2)
near(t, "∫dz/z² 下まわり 2", arc(lambda q: np.exp(-2j * q), 0, -np.pi), 2)
near(t, "∫√z dz 上まわり -(2/3)(1+i)", arc(lambda q: np.exp(0.5j * q), 0, np.pi), -2 / 3 * (1 + 1j))
near(t, "∫√z dz 下まわり -(2/3)(1-i)", arc(lambda q: np.exp(0.5j * q), 0, -np.pi), -2 / 3 * (1 - 1j))
show(t, "大きさ 2√2/3≈0.94 は ML=π 以下", abs(2 * np.sqrt(2) / 3 - 0.94) < 0.005 and 2 * np.sqrt(2) / 3 < np.pi)

# ───────── 基本6
t = "基本6"
inv = lambda q: 1 / q
sq = [1 - 1j, 1 + 1j, -1 + 1j, -1 - 1j]
for k in range(4):
    near(t, f"原点を囲む正方形の辺{k+1}は iπ/2", seg(inv, sq[k], sq[(k + 1) % 4]), 1j * np.pi / 2)
right, top, left, bot = seg(inv, 3 - 1j, 3 + 1j), seg(inv, 3 + 1j, 1 + 1j), seg(inv, 1 + 1j, 1 - 1j), seg(inv, 1 - 1j, 3 - 1j)
near(t, "外の正方形 右の辺 i arctan(3/4)", right, 1j * np.arctan(3 / 4))
near(t, "上の辺 -(1/2)ln5 + i arctan(1/2)", top, -0.5 * np.log(5) + 1j * np.arctan(0.5))
near(t, "下の辺 +(1/2)ln5 + i arctan(1/2)", bot, 0.5 * np.log(5) + 1j * np.arctan(0.5))
near(t, "左の辺 -iπ/2", left, -1j * np.pi / 2)
near(t, "4辺の和は0", right + top + left + bot, 0)

# ───────── 基本7
t = "基本7"
for n in range(0, 9):
    av = sum((0.7 * 1j**k) ** n for k in range(4)) / 4
    near(t, f"z^{n} の4点平均", av, 0.7**n if n % 4 == 0 else 0)
near(t, "e^z・半径1の4点平均 (cosh1+cos1)/2 ≈ 1.0417", (1.54308 + 0.54030) / 2, 1.0417, 2e-5)
near(t, "4点平均の式", sum(np.exp(1j**k) for k in range(4)) / 4, (np.cosh(1) + np.cos(1)) / 2)
near(t, "1+1/24 ≈ 1.0417", 1 + 1 / 24, 1.0417, 4e-5)
near(t, "半径1/2 のずれ ≈ 0.0026 = (1/2)^4/24", (np.cosh(0.5) + np.cos(0.5)) / 2 - 1, 0.5**4 / 24, 1e-5)
show(t, "ずれは約 1/16", abs(((np.cosh(1) + np.cos(1)) / 2 - 1) / ((np.cosh(0.5) + np.cos(0.5)) / 2 - 1) - 16) < 0.05)

# ───────── 基本8
t = "基本8"
f8 = z / (sp.exp(z) - 1)
ser = sp.series(f8, z, 0, 5).removeO()
zero(t, "展開 1 - z/2 + z²/12（z³ は0）", sp.expand(ser - (1 - z / 2 + z**2 / 12 - z**4 / 720)))
near(t, "z=2πi の留数 2πi", loop(lambda q: q / (np.exp(q) - 1), 2j * np.pi, 1.0) / (2j * np.pi), 2j * np.pi)
near(t, "z=-4πi の留数 -4πi", loop(lambda q: q / (np.exp(q) - 1), -4j * np.pi, 1.0) / (2j * np.pi), -4j * np.pi)
zero(t, "f(-z) = f(z) + z", sp.simplify(f8.subs(z, -z) - f8 - z))
co = [abs(sp.bernoulli(2 * k) / sp.factorial(2 * k)) for k in (10, 11)]
near(t, "係数の比から収束半径 2π", sp.sqrt(co[0] / co[1]), 2 * np.pi, 1e-5)

# ───────── 基本9
t = "基本9"
f9 = (z**2 + z + 2) / (z**2 * (z - 1))
zero(t, "f = -2/z² - 3/z + 4/(z-1)", sp.together(f9 - (-2 / z**2 - 3 / z + 4 / (z - 1))))
near(t, "|z|=2 の積分 2πi", loop(lambda q: (q**2 + q + 2) / (q**2 * (q - 1)), 0, 2.0), 2j * np.pi)
near(t, "|z|=1/2 の積分 -6πi", loop(lambda q: (q**2 + q + 2) / (q**2 * (q - 1)), 0, 0.5), -6j * np.pi)

# ───────── 基本10
t = "基本10"
for nm, wr, wi, w0s in (("A", 6, .5, 6.02), ("B", 6, 2, 6.32), ("C", 3, .5, 3.04)):
    near(t, f"{nm}: ω0 = 原点からの距離", np.hypot(wr, wi), w0s, 2e-3)
near(t, "A の周期 2π/6 ≈ 1.05 s", 2 * np.pi / 6, 1.05, 3e-3)
near(t, "1/e までに揺れる回数 A ≈ 1.9", 6 / .5 / (2 * np.pi), 1.9, 6e-3)
near(t, "B ≈ 0.48", 6 / 2 / (2 * np.pi), 0.48, 6e-3)
near(t, "C ≈ 0.95", 3 / .5 / (2 * np.pi), 0.95, 6e-3)
show(t, "D（-i, -4i）は γ=5, ω0=2", np.allclose(np.sort_complex(np.roots([1, 5j, -4])), np.sort_complex(np.array([-1j, -4j]))))
r = np.roots([1, 2j / 3, -((4 * np.pi) ** 2 + 1 / 9)])
show(t, "1秒2回・3秒で1/e → 極 ±4π - i/3", np.allclose(sorted(r.real), [-4 * np.pi, 4 * np.pi]) and np.allclose(r.imag, -1 / 3))

# ───────── 標準1（単位 λ/2πε0 = 1、a = 1）
t = "標準1"


def cage(p, N):
    return sum(1 / (p - np.exp(2j * np.pi * k / N)) for k in range(N))


for N in (5, 12):
    p = 0.4 + 0.3j
    near(t, f"和 = N z^(N-1)/(z^N - 1)（N={N}）", cage(p, N), N * p ** (N - 1) / (p**N - 1))
near(t, "N=12, r=a/2 の割合 ≈ 4.9e-4", abs(cage(0.5, 12)) / 12, 4.9e-4, 1e-5)
near(t, "その値は 2^{-11}/(1-2^{-12})", abs(cage(0.5, 12)) / 12, 2**-11 / (1 - 2**-12))
show(t, "1% 以下になる最小の N は 8（N=8 で 0.78%、N=7 で 1.6%）",
     abs(cage(0.5, 8)) / 8 < 0.01 < abs(cage(0.5 * np.exp(1j * np.pi / 7), 7)) / 7 and abs(abs(cage(.5, 8)) / 8 - .0078) < 5e-5 and abs(abs(cage(.5, 7)) / 7 - .016) < 3e-4)
near(t, "となりの線の真ん中では N/(2z)（ちょうど半分）", cage(np.exp(1j * np.pi / 12), 12), 12 / (2 * np.exp(1j * np.pi / 12)))
near(t, "外では中心に集めた線と同じ N/z（r=3a）", cage(3.0, 12), 12 / 3.0, 1e-5)

# ───────── 標準2（λ/2πε0 = 1、a = 1）
t = "標準2"


def g(q):
    return np.sqrt(abs(q - 1) * abs(q + 1)) * np.exp(0.5j * (np.angle(q - 1) + np.angle(q + 1)))


near(t, "g² = z² - a²", g(0.3 - 0.8j) ** 2, (0.3 - 0.8j) ** 2 - 1)
near(t, "x < -a をまたいでも続く", g(-2 + 1e-12j), g(-2 - 1e-12j), 1e-9)
near(t, "遠くで g ≈ z", g(1000 + 500j) / (1000 + 500j), 1, 1e-5)
near(t, "帯のすぐ上 E = (0, 1/√(a²-x²))", np.conj(1 / g(0.6 + 1e-13j)), 1j / 0.8, 1e-9)
near(t, "帯のすぐ下は下向き", np.conj(1 / g(0.6 - 1e-13j)), -1j / 0.8, 1e-9)
near(t, "囲む円の積分 2πi（流束 λ/ε0）", loop(lambda q: 1 / g(q), 0, 2.0), 2j * np.pi)
X = sp.symbols("X", positive=True)
zero(t, "全電荷 ∫ λ/(π√(a²-x²)) dx = λ", sp.integrate(1 / (pi * sp.sqrt(1 - x**2)), (x, -1, 1)) - 1)
zero(t, "|x| > (√3/2)a に 1/3", 1 - 2 * sp.asin(sp.sqrt(3) / 2) / pi - sp.Rational(1, 3))
zero(t, "|x| > a/√2 に 1/2", 1 - 2 * sp.asin(1 / sp.sqrt(2)) / pi - sp.Rational(1, 2))
near(t, "帯の幅の両端 約13%", 1 - np.sqrt(3) / 2, 0.134, 1e-3)

# ───────── 標準3
t = "標準3"
a0, k0 = 0.7, 1.3
near(t, "∫e^{-a(x+ib)²}dx は b によらず √(π/a)", mp.quad(lambda s: mp.e ** (-a0 * (s + 0.9j) ** 2), [-mp.inf, 0, mp.inf]), mp.sqrt(mp.pi / a0))
near(t, "変換 √(π/a) e^{-k²/4a}", mp.quad(lambda s: mp.e ** (-a0 * s**2 - 1j * k0 * s), [-mp.inf, 0, mp.inf]), mp.sqrt(mp.pi / a0) * mp.e ** (-k0**2 / (4 * a0)))
for b, val in ((0.5, mp.pi), (-0.8, mp.pi), (1.5, 0), (-2, 0)):
    near(t, f"∫dx/((x+ib)²+1)、b={b}", mp.quad(lambda s: 1 / ((s + 1j * b) ** 2 + 1), [-mp.inf, -5, 0, 5, mp.inf]), val)
show(t, "縦の辺の大きさ |e^{-a(R+iy)²}| = e^{-a(R²-y²)}", abs(abs(np.exp(-a0 * (3 + 0.4j) ** 2)) - np.exp(-a0 * (9 - 0.16))) < 1e-15)

# ───────── 標準4
t = "標準4"
f4 = lambda q: 1 / (q - 2j) + 1 / (q - (1 - 1j)) + 0.3 / (q - 5)  # 外の源を1つ足しても変わらない
M = [loop(lambda q, n=n: q**n * f4(q), 0, 3.0) / (2j * np.pi) for n in range(4)]
for n, val in enumerate((2, 1 + 1j, -4 - 2j, -2 - 10j)):
    near(t, f"M{n}", M[n], val)
show(t, "t² - (1+i)t + (2+2i) = 0 の解は 2i と 1-i", all(abs(q**2 - (1 + 1j) * q + 2 + 2j) < 1e-14 for q in (2j, 1 - 1j)))
near(t, "積 ab = ((M1/A)² - M2/A)/2 = 2+2i", ((1 + 1j) ** 2 - (-4 - 2j)) / 2, 2 + 2j)
near(t, "判別式 -8-6i = (1-3i)²", (1 - 3j) ** 2, -8 - 6j)

# ───────── 標準5（a = U = 1）
t = "標準5"
Gm = 2.0
Ph = lambda q: q + 1 / q - 1j * Gm / (2 * np.pi) * np.log(q)
vals = [Ph(np.exp(1j * s)).imag for s in np.linspace(-3, 3, 13)]
show(t, "円の上で ψ が一定", np.ptp(vals) < 1e-13)
q0 = 1.3 + 0.4j
near(t, "dΦ/dz = U(1-a²/z²) - iΓ/(2πz)", (Ph(q0 + 1e-5) - Ph(q0 - 1e-5)) / 2e-5, 1 - 1 / q0**2 - 1j * Gm / (2 * np.pi * q0), 1e-8)
stop = lambda Gg: np.roots([1, -1j * Gg / (2 * np.pi), -1])
r = stop(2 * np.pi)
show(t, "Γ=2πaU：円の上の 30° と 150°", np.allclose(np.sort(np.degrees(np.angle(r))), [30, 150]) and np.allclose(abs(r), 1))
r = stop(5 * np.pi)
show(t, "Γ=5πaU：虚軸の上の 2ia と ia/2", np.allclose(np.sort(r.imag), [0.5, 2]) and np.allclose(r.real, 0))
r = stop(4 * np.pi)
show(t, "Γ=4πaU で1点 ia に重なる", np.allclose(r, 1j, atol=1e-6))
near(t, "円を囲む循環 Γ・流束0", loop(lambda q: 1 - 1 / q**2 - 1j * Gm / (2 * np.pi * q), 0, 1.5), Gm)

# ───────── 標準6
t = "標準6"
for ec in (0.3, 0.6):
    near(t, f"∫dφ/(1+εcosφ)² = 2π/(1-ε²)^(3/2)（ε={ec}）", mp.quad(lambda s: 1 / (1 + ec * mp.cos(s)) ** 2, [0, mp.pi, 2 * mp.pi]), 2 * mp.pi / (1 - ec**2) ** 1.5)
ec, GMm = 0.6, 1.0
pp = 0.8
Lm = np.sqrt(GMm * pp)  # L/m
Tn = pp**2 / Lm * 2 * np.pi / (1 - ec**2) ** 1.5
aa = pp / (1 - ec**2)
near(t, "T² = 4π²a³/(GM)", Tn**2, 4 * np.pi**2 * aa**3 / GMm)
zs1, zs2 = (-1 + 0.8) / 0.6, (-1 - 0.8) / 0.6
show(t, "ε=0.6 の極は -1/3（内）と -3（外）、2位", abs(zs1 + 1 / 3) < 1e-12 and abs(zs2 + 3) < 1e-12)
near(t, "留数 1/(i(1-ε²)^(3/2))", loop(lambda q: 4 * q / (1j * 0.36 * (q + 1 / 3) ** 2 * (q + 3) ** 2), -1 / 3, 0.5) / (2j * np.pi), 1 / (1j * 0.64**1.5))
As, es = sp.symbols("As es", positive=True)
zero(t, "別の道：2π/√(A²-ε²) を A で微分", (-sp.diff(2 * pi / sp.sqrt(As**2 - es**2), As)).subs(As, 1) - 2 * pi / (1 - es**2) ** sp.Rational(3, 2))

# ───────── 標準7（m = 1, ω0 = 10）
t = "標準7"
pol = lambda gam: np.roots([1, 1j * gam, -100])
show(t, "γ=12：±8-6i、原点からの距離 10", np.allclose(np.sort_complex(pol(12)), [-8 - 6j, 8 - 6j]))
show(t, "γ=20：-10i（重なる）", np.allclose(pol(20), -10j, atol=1e-5))
show(t, "γ=25：-5i と -20i（積の大きさ 100）", np.allclose(np.sort(pol(25).imag), [-20, -5]))


def osc(gam, force, T, n=4000, w02=100.0, v0=0.0):
    h, X_ = T / n, np.array([0.0, v0], complex)
    f = lambda tt, X_: np.array([X_[1], force(tt) - gam * X_[1] - w02 * X_[0]])
    for i in range(n):
        tt = i * h
        a_ = f(tt, X_); b_ = f(tt + h / 2, X_ + h / 2 * a_); c_ = f(tt + h / 2, X_ + h / 2 * b_); d_ = f(tt + h, X_ + h * c_)
        X_ = X_ + h / 6 * (a_ + 2 * b_ + 2 * c_ + d_)
    return X_[0]


near(t, "臨界減衰 G = t e^{-ω0 t}/m", osc(20, lambda s: 0, 0.3, v0=1.0), 0.3 * np.exp(-3), 1e-8)
near(t, "過減衰 G = (e^{-5t}-e^{-20t})/(15m)", osc(25, lambda s: 0, 0.3, v0=1.0), (np.exp(-1.5) - np.exp(-6)) / 15, 1e-8)
near(t, "遅い極は γ が大きいと ω0²/γ=1 に近い（γ=100：1.01）", -max(pol(100).imag), 1.01, 1e-3)
show(t, "いちばん近い極が最も遠いのは γ=20", max(((-max(np.roots([1, 1j * q, -100]).imag), q) for q in np.arange(5, 60, 0.5)))[1] == 20)

# ───────── 標準8（m = F0 = 1）
t = "標準8"
gam, w0, Om, T = 12.0, 10.0, 3.0, 0.45
w1 = np.sqrt(w0**2 - gam**2 / 4)
wp, wm = w1 - 0.5j * gam, -w1 - 0.5j * gam
chi = lambda w: 1 / (w0**2 - w**2 - 1j * gam * w)
xt = chi(Om) * np.exp(-1j * Om * T) - np.exp(-1j * wp * T) / (2 * w1 * (wp - Om)) + np.exp(-1j * wm * T) / (2 * w1 * (wm - Om))
near(t, "3つの極の和（数値で解いた運動と）", osc(gam, lambda s: np.exp(-1j * Om * s), T), xt, 1e-8)
step = lambda s: 1 / w0**2 * (1 - np.exp(-gam * s / 2) * (np.cos(w1 * s) + gam / (2 * w1) * np.sin(w1 * s)))
near(t, "一定の力の答え", osc(gam, lambda s: 1.0, T), step(T), 1e-8)
ss = np.linspace(0, 2, 200001)
near(t, "最大は t=π/ω1 で 1+e^{-πγ/(2ω1)} 倍", step(ss).max() * 100, 1 + np.exp(-np.pi * gam / (2 * w1)), 1e-8)
near(t, "ω0=10, γ=12 では 1.09 倍", 1 + np.exp(-0.75 * np.pi), 1.09, 6e-3)

# ───────── 標準9
t = "標準9"
near(t, "曲がり角 (π/2)/ln2 ≈ 2.27", (np.pi / 2) / np.log(2), 2.27, 2e-3)
near(t, "真ん中の線での見積もり (π/2)×1.5 ≈ 2.36", np.pi / 2 * 1.5, 2.36, 2e-3)
near(t, "曲がり角を直接：1/∫dr/((π/2) r)", 1 / mp.quad(lambda r_: 1 / (mp.pi / 2 * r_), [1, 2]), (np.pi / 2) / np.log(2))
near(t, "輪を半径の向き：∫dr/(2πr) = ln2/(2π) ≈ 0.110", mp.quad(lambda r_: 1 / (2 * mp.pi * r_), [1, 2]), np.log(2) / (2 * np.pi))
near(t, "0.110", np.log(2) / (2 * np.pi), 0.110, 5e-4)
near(t, "向きを変えた2つの抵抗の積 = 1", (np.pi / 2) / np.log(2) * (np.log(2) / (np.pi / 2)), 1)

# ───────── 発展1（m = h = 1）
t = "発展1"
Ph1 = lambda q: np.log(np.exp(np.pi * q) - 1) / np.pi - q / 2
v1 = lambda q: 0.5 / np.tanh(np.pi * q / 2)
q0 = 0.4 + 0.3j
near(t, "dΦ/dz = (m/2h) coth(πz/2h)", (Ph1(q0 + 1e-5) - Ph1(q0 - 1e-5)) / 2e-5, v1(q0), 1e-8)
near(t, "上の壁では (m/2h) tanh(πx/2h)", v1(0.7 + 1j), 0.5 * np.tanh(np.pi * 0.7 / 2))
show(t, "下の壁でも上の壁でも縦の成分は0", abs(v1(0.7 + 0j).imag) < 1e-15 and abs(v1(0.7 + 1j).imag) < 1e-12)
near(t, "右の遠くの流量 m/2", seg(v1, 6.0 + 0j, 6.0 + 1j).imag, 0.5, 1e-7)
near(t, "源の近くの小さな半円から出る量 m", (lambda s: np.sum(v1(0.01 * np.exp(1j * s)) * 1j * 0.01 * np.exp(1j * s)) * (s[1] - s[0]))((np.arange(4000) + .5) * np.pi / 4000).imag, 1, 1e-4)
near(t, "下の壁で一様な値との差 1%：x = (h/π) ln201 ≈ 1.69h", v1(np.log(201) / np.pi) / 0.5, 1.01)
near(t, "上の壁では (h/π) ln199", v1(np.log(199) / np.pi + 1j) / 0.5, 0.99)
show(t, "どちらも約 1.7h（ln200 ≈ 5.30）", abs(np.log(201) / np.pi - 1.69) < 0.005 and abs(np.log(199) / np.pi - 1.68) < 0.006 and abs(np.log(200) - 5.30) < 0.005)
s_ = 0.35
near(t, "Σ1/(n²+s²) = (π/s) coth πs", mp.nsum(lambda n: 1 / (n**2 + s_**2), [-mp.inf, mp.inf]), mp.pi / s_ * mp.coth(mp.pi * s_), 1e-8)
near(t, "s→0 で Σ1/n² = π²/6", (np.pi / 1e-3 / np.tanh(np.pi * 1e-3) - 1e6) / 2, np.pi**2 / 6, 1e-5)
near(t, "鏡像の和 (m/π)Σ x/(x²+4n²h²) と一致", mp.nsum(lambda n: 0.7 / (0.49 + 4 * n**2), [-mp.inf, mp.inf]) / mp.pi, v1(0.7), 1e-8)
ed = [abs(1 / cmath.tan(cmath.pi * complex(*c))) for N in (1, 4) for q in np.linspace(-N - .5, N + .5, 400) for c in ((N + .5, q), (q, N + .5))]
show(t, "正方形の上で |cot πz| ≤ 2", max(ed) < 2)

# ───────── 発展2
t = "発展2"
for s_ in (0.3, 0.5):
    near(t, f"∫x^(s-1)/(1+x)dx = π/sin πs（s={s_}）", mp.quad(lambda q: mp.e ** (s_ * q) / (1 + mp.e**q), [-mp.inf, 0, mp.inf]), mp.pi / mp.sin(mp.pi * s_), 1e-8)
    near(t, f"Γ(s)Γ(1-s)（s={s_}）", mp.gamma(s_) * mp.gamma(1 - s_), mp.pi / mp.sin(mp.pi * s_))
near(t, "Γ(1/4)Γ(3/4) = √2 π", mp.gamma(0.25) * mp.gamma(0.75), mp.sqrt(2) * mp.pi)
for n in (2, 4, 7):
    near(t, f"∫dx/(1+x^{n}) = (π/n)/sin(π/n)", mp.quad(lambda q: 1 / (1 + q**n), [0, 1, mp.inf]), mp.pi / n / mp.sin(mp.pi / n), 1e-8)
near(t, "n=4 は π/(2√2)（本編の π/√2 の半分）", mp.pi / 4 / mp.sin(mp.pi / 4), mp.pi / (2 * mp.sqrt(2)))
lh = (1 - cmath.exp(2j * cmath.pi * (0.3 - 1))) * np.pi / np.sin(0.3 * np.pi)
near(t, "(1 - e^{2πi(s-1)}) I = 2πi e^{iπ(s-1)}", lh, 2j * np.pi * cmath.exp(1j * np.pi * (0.3 - 1)))

# ───────── 発展3
t = "発展3"
d, k = 1.0, 2.0
Xc, rho = d * (k**2 + 1) / (k**2 - 1), 2 * d * k / (k**2 - 1)
w = Xc + rho * np.exp(1j * th)
show(t, "|z+d| = k|z-d| は中心 d(k²+1)/(k²-1)・半径 2dk/(k²-1) の円", np.allclose(abs(w + d) / abs(w - d), k))
D_, a_ = 2.5, 1.0
d_ = np.sqrt((D_ / 2) ** 2 - a_**2)
near(t, "D=2.5a：d = 0.75a", d_, 0.75)
near(t, "k = 2", D_ / 2 / a_ + np.sqrt((D_ / 2 / a_) ** 2 - 1), 2)
near(t, "円の上の点で確かめる：|z+d|/|z-d| = 2", abs(1.25 + 1 + 0.75) / abs(1.25 + 1 - 0.75), 2)
eps0 = 8.854e-12
near(t, "C = πε0/ln2 ≈ 4.0e-11 F/m", np.pi * eps0 / np.log(2), 4.0e-11, 1e-12)
near(t, "細い線の近似 πε0/ln(D/a) ≈ 3.0e-11", np.pi * eps0 / np.log(2.5), 3.0e-11, 1e-12)
near(t, "近似は 24% 小さい", np.log(2) / np.log(2.5), 0.76, 5e-3)
near(t, "D=20a：正しい ln(10+√99)=2.993 と ln20=2.996", np.log(10 + np.sqrt(99)), 2.993, 1e-3)
show(t, "差は 0.1% 以下", abs(np.log(20) / np.log(10 + np.sqrt(99)) - 1) < 1e-3)
w1_, w2_ = (Xc + rho * np.exp(1j * th)), (-Xc + rho * np.exp(1j * th))
show(t, "w=(z+d)/(z-d) で |w|=k と 1/k の円に写る", np.allclose(abs((w1_ + d) / (w1_ - d)), 2) and np.allclose(abs((w2_ + d) / (w2_ - d)), 0.5))
near(t, "同軸の式 2πε0/ln(k²) と一致", 2 * np.pi / np.log(4), np.pi / np.log(2))
# 数値：円の上に線電荷を並べた解（重ね合わせ）で、静電容量を直接求める
Nn = 60
an = 2 * np.pi * np.arange(Nn) / Nn
src = np.concatenate([1.25 + 0.6 * np.exp(1j * an), -1.25 - 0.6 * np.exp(1j * an)])
obs = np.concatenate([1.25 + np.exp(1j * an), -1.25 - np.exp(1j * an)])
M_ = -np.log(abs(obs[:, None] - src[None, :])) / (2 * np.pi)
qv = np.linalg.lstsq(M_, np.concatenate([np.ones(Nn), -np.ones(Nn)]) * 0.5, rcond=1e-13)[0]
near(t, "数値で解いた C/ε0", qv[:Nn].sum(), np.pi / np.log(2), 1e-6)
H, a_ = 10.0, 1.0
near(t, "地面の上の導線は2本のときの2倍（鏡像）", 2 * np.pi / np.log((H + np.sqrt(H**2 - 1))), 2 * (np.pi / np.log(H + np.sqrt(H**2 - 1))))

# ───────── 発展4（m = 1）
t = "発展4"
for gam, w0 in ((0.8, 2.0), (5.0, 1.5)):
    f_ = lambda w: w * gam * w / ((w0**2 - w**2) ** 2 + gam**2 * w**2)
    near(t, f"∫ω Imχ dω = π/m（γ={gam}, ω0={w0}）", 2 * mp.quad(f_, [0, w0, 2 * w0, 20, mp.inf]), mp.pi, 1e-8)
gam, w0 = 0.8, 2.0
near(t, "山の高さ ω Imχ(ω0) = 1/(mγ)", w0 * (gam * w0) / (gam * w0) ** 2, 1 / gam)
near(t, "弱い減衰：高さ×幅γ×π/2 ×2つ = π/m", 1 / gam * gam * np.pi / 2 * 2, np.pi)
W = 1.7
Fo = 1.3
A_ = Fo / (w0**2 - W**2 - 1j * gam * W)
tt = np.linspace(0, 2 * np.pi / W, 20001)[:-1]
near(t, "平均の仕事率 (1/2)F0² ω Imχ", np.mean(Fo * np.cos(W * tt) * np.real(-1j * W * A_ * np.exp(-1j * W * tt))), 0.5 * Fo**2 * W * (gam * W) / ((w0**2 - W**2) ** 2 + (gam * W) ** 2))
near(t, "力積 J のとき (J²/2π)(π/m) = J²/2m", 1.4**2 / (2 * np.pi) * np.pi, 1.4**2 / 2)
Rb = 400.0
hs = np.linspace(0, np.pi, 20001)
wR = Rb * np.exp(1j * hs)
ig = wR / (w0**2 - wR**2 - 1j * gam * wR) * 1j * wR
near(t, "上の大きな半円の寄与 → -iπ/m", np.sum((ig[1:] + ig[:-1]) / 2) * (hs[1] - hs[0]), -1j * np.pi, 5e-3)

# ───────── 発展5（c = 1, ω0 = 1, ωp² = 1.25）
t = "発展5"
gam, wp2 = 0.3, 1.25
ro = np.roots([1, 1j * gam, -(1 + wp2)])
show(t, "ε_r の零点は -iγ/2 ± √(ω0²+ωp²-γ²/4)（下半分）", np.allclose(ro.imag, -gam / 2) and np.allclose(abs(ro.real), np.sqrt(1 + wp2 - gam**2 / 4)))
show(t, "減衰が強くても下半分（γ=10）", max(np.roots([1, 10j, -(1 + wp2)]).imag) < 0 and max(np.roots([1, 10j, -1]).imag) < 0)
near(t, "ω→0 で屈折率 √(1+ωp²/ω0²) = 1.5", np.sqrt(1 + wp2), 1.5)
er = lambda w: 1 + wp2 / (1 - w**2 - 1j * gam * w)
grid = [complex(a, b) for a in np.linspace(-6, 6, 121) for b in np.linspace(0, 6, 61)]
show(t, "上半分で ε_r は0にならず、負の実数にもならない（√を1価に選べる）", all(not (abs(er(w).imag) < 1e-9 and er(w).real <= 0) for w in grid if abs(w) > 1e-9))
big = 200 * np.exp(1j * np.linspace(0, np.pi, 50))
show(t, "大きな |ω| で (ñ-1)ω ≈ -ωp²/(2ω)", np.allclose((np.sqrt(er(big)) - 1) * big, -wp2 / (2 * big), atol=2e-5))
# x = 3 での電場。f(t) = θ(t) t² e^{-t}（変換 2/(1-iω)³）を使い、実軸から上へ平行移動せずに直接積分
ww = np.linspace(-4000, 4000, 1600001)
n_ = np.sqrt(er(ww))
sp0 = 2 / (1 - 1j * ww) ** 3
Ef = lambda xx, tt: np.sum(sp0 * np.exp(1j * ww * (n_ * xx - tt))) * (ww[1] - ww[0]) / (2 * np.pi)
near(t, "t = 0.8 x/c では0", Ef(3.0, 2.4), 0, 1e-5)
near(t, "t = 0.95 x/c でも0", Ef(3.0, 2.85), 0, 1e-5)
show(t, "t = 1.5 x/c では0でない", abs(Ef(3.0, 4.5)) > 1e-2)
near(t, "厚さ3.0 cm の先頭 1.0e-10 s", 0.030 / 3.0e8, 1.0e-10, 1e-12)
near(t, "n=1.5 で進む時間 1.5e-10 s", 1.5 * 0.030 / 3.0e8, 1.5e-10, 1e-12)

# ───────── 総合1（V0 = a = 1）
t = "総合1"
fT = lambda q: 1j / (q + 1j)
z0 = 0.6 + 0.8j
near(t, "f(z0) = (1/2πi)∫f(x)/(x-z0)dx", mp.quad(lambda s: fT(s) / (s - z0), [-mp.inf, -3, 0.6, 3, mp.inf]) / (2j * mp.pi), fT(z0), 1e-8)
near(t, "∫f(x)/(x-z̄0)dx = 0", mp.quad(lambda s: fT(s) / (s - z0.conjugate()), [-mp.inf, -3, 0.6, 3, mp.inf]), 0, 1e-8)
near(t, "V = (y0/π)∫V(x,0)/((x-x0)²+y0²)dx", z0.imag / mp.pi * mp.quad(lambda s: 1 / (1 + s**2) / ((s - z0.real) ** 2 + z0.imag**2), [-mp.inf, -3, 0.6, 3, mp.inf]), fT(z0).real, 1e-8)
near(t, "重みの和は1", 0.8 / mp.pi * mp.quad(lambda s: 1 / (s**2 + 0.64), [-mp.inf, 0, mp.inf]), 1, 1e-8)
near(t, "|x-x0| < y0 に重みの半分", 2 / np.pi * np.arctan(1), 0.5)
near(t, "V(0,y) = V0 a/(a+y)（y=1.7）", 1.7 / mp.pi * mp.quad(lambda s: 1 / ((1 + s**2) * (s**2 + 1.7**2)), [-mp.inf, 0, mp.inf]), 1 / 2.7, 1e-8)
Vr = sp.simplify(sp.re(sp.expand_complex(I / (x + I * y + I))))
zero(t, "Re[iaV0/(z+ia)] = a(y+a)/(x²+(y+a)²)", sp.simplify(Vr - (y + 1) / (x**2 + (y + 1) ** 2)))
near(t, "面の上で a²/(x²+a²)", fT(1.3).real, 1 / (1 + 1.69))
near(t, "|E| = aV0/|z+ia|²", abs((fT(z0 + 1e-5) - fT(z0 - 1e-5)) / 2e-5), 1 / abs(z0 + 1j) ** 2, 1e-7)
show(t, "V = V0/2 の線は半円 |z| = a", np.allclose(np.real(fT(np.exp(1j * np.linspace(0, np.pi, 30)))), 0.5))
near(t, "|x|<a から出る流束 V0", mp.quad(lambda s: (1 - s**2) / (1 + s**2) ** 2, [-1, 1]), 1)
near(t, "全体では0", mp.quad(lambda s: (1 - s**2) / (1 + s**2) ** 2, [-mp.inf, -1, 1, mp.inf]), 0, 1e-8)
f2 = lambda q: 1j / (q**2 + 1j)
near(t, "角：壁の上 V0L⁴/(s⁴+L⁴)", f2(0.7).real, 1 / (1 + 0.7**4))
near(t, "もう1つの壁でも同じ", f2(0.7j).real, 1 / (1 + 0.7**4))
near(t, "対角線の上 V0L²/(r²+L²)", f2(0.7 * np.exp(0.25j * np.pi)), 1 / (1 + 0.49))
near(t, "角の近く |E| ≈ 2V0 r/L²", abs(2 * 1e-3 / ((1e-3) ** 2 + 1j) ** 2) / 1e-3, 2, 1e-5)
show(t, "Φ の極 z² = -iL² は第1象限の外", all(not (np.sqrt(-1j).real * s > 0 and np.sqrt(-1j).imag * s > 0) for s in (1, -1)))

# ───────── 時間の合計
t = "時間"
T1 = [15, 20, 20, 20, 15, 15, 20, 20, 20, 15]
T2 = [35, 40, 35, 30, 40, 35, 35, 40, 35]
T3 = [80, 75, 70, 70, 80]
T4 = [120]
show(t, "基本180 標準325 発展375 総合120 合計1000分", (sum(T1), sum(T2), sum(T3), sum(T4), sum(T1 + T2 + T3 + T4)) == (180, 325, 375, 120, 1000))
show(t, "道すじ 基本3・5・7・8、標準2・3・6・7・9、発展4 = 325分", T1[2] + T1[4] + T1[6] + T1[7] + T2[1] + T2[2] + T2[5] + T2[6] + T2[8] + T3[3] == 325)

# ───────── 読み物 第25巻
t = "読み物"
near(t, "√z を1周追うと -1 倍、2周で戻る", np.exp(0.5j * 2 * np.pi), -1)
near(t, "z²（z0=1+i, h=0.1）の差の比 2z0+h", ((1 + 1j + 0.1) ** 2 - (1 + 1j) ** 2) / 0.1, 2 + 2j + 0.1)
near(t, "z̄ の差の比は 1 と -1", (np.conj(0.1) / 0.1 - np.conj(0.1j) / 0.1j), 2)
tt = np.linspace(0, 2 * np.pi, 9)[:-1]
zc = np.exp(1j * tt)
show(t, "円周の上の z^n dz = i z^{n+1} dθ：n=-1 は全部 i の向き、n=0 と -2 は一回りする",
     np.allclose(zc**-1 * 1j * zc, 1j) and turns(np.append(1j * zc, 1j * zc[0]), 0) == 1 and turns(np.append(1j / zc, 1j / zc[0]), 0) == -1)
near(t, "∮ 1/z の実部（循環）0・虚部（流束）2π", loop(lambda q: 1 / q, 0, 1.3), 2j * np.pi)
near(t, "円板の中心の値 = 縁の平均（u = Re e^z）", np.mean(np.real(np.exp(np.exp(1j * 2 * np.pi * np.arange(64) / 64)))), 1)
near(t, "z^n dz を円で足すと n=-1 だけ残る", loop(lambda q: q**2 + 1 / q**2 + 1 / q, 0, 1.0), 2j * np.pi)
near(t, "∫dx/(1+x²) = 2πi·1/(2i) = π", mp.quad(lambda s: 1 / (1 + s**2), [-mp.inf, 0, mp.inf]), 2j * mp.pi / 2j)
near(t, "図の例：極 ±6-0.5i の応答は約2秒で 1/e", 1 / 0.5, 2)
near(t, "板の縁：距離が 1/4 で電場は2倍", (1 / np.sqrt(0.25)), 2)
near(t, "e^z は左右に1進むごとに e ≈ 2.7 倍に伸ばす", np.e, 2.7, 1e-2)

print("すべて OK" if ok else "NG がある")
sys.exit(0 if ok else 1)
