#!/usr/bin/env python3
"""問題集 第10巻「フーリエ解析」の目次案（/tmp/plans/p10.md）の検算。
ねらいに書いた式と数値を、書いた道すじとは別の計算（数値積分・時間を刻む計算・SymPy）で確かめる。
使い方: python3 plan_p10.py   （1行ずつ OK / NG。NG が1つでもあれば終了コード1）"""
import sys
import numpy as np
import mpmath as mp
import sympy as sp

mp.mp.dps = 20
BAD = 0


def ok(tag, cond):
    global BAD
    if not bool(cond):
        BAD += 1
    print(("OK " if cond else "NG ") + tag)


def near(a, b, rel=1e-6, ab=1e-9):
    return abs(complex(a) - complex(b)) <= rel * max(abs(complex(a)), abs(complex(b))) + ab


def trap(y, x):
    return np.sum((y[1:] + y[:-1]) * np.diff(x)) / 2


pi = np.pi
x, k, t, u, n = sp.symbols("x k t u n", real=True)
a, s = sp.symbols("a s", positive=True)

# ───────── 基本1
f = lambda v: (np.asarray(v) + pi) % (2 * pi) - pi          # のこぎりの歯
xs = np.linspace(0.05, pi - 0.05, 40)
g = lambda v: (f(v) - f(v + pi)) / 2
h = lambda v: (f(v) + f(v + pi)) / 2
ok("基本1 g = π/2 (0<x<π)、−π/2 (−π<x<0)", np.allclose(g(xs), pi / 2) and np.allclose(g(-xs), -pi / 2))
ok("基本1 h = x − π/2 (0<x<π)、x + π/2 (−π<x<0)", np.allclose(h(xs), xs - pi / 2) and np.allclose(h(-xs), -xs + pi / 2))
ok("基本1 g(x+π) = −g(x)、h(x+π) = h(x)", np.allclose(g(xs + pi), -g(xs)) and np.allclose(h(xs + pi), h(xs)))
X = np.linspace(-pi, pi, 400001)
cf = lambda F, m, fn: trap(F(X) * fn(m * X), X) / pi
ok("基本1 g は奇数だけ（b_n = 2/n）、h は偶数だけ（b_n = −2/n）",
   all(near(cf(g, m, np.sin), (2 / m if m % 2 else 0), ab=1e-4) and near(cf(h, m, np.sin), (0 if m % 2 else -2 / m), ab=1e-4) for m in range(1, 7)))
ok("基本1 x = π/2 で 2(1 − 1/3 + 1/5 − …) = π/2", near(2 * mp.nsum(lambda j: (-1) ** int(j) / (2 * j + 1), [0, mp.inf]), pi / 2))

# ───────── 基本2
m = sp.symbols("m", integer=True, positive=True)
A2 = lambda q: 2 / pi * float(mp.quad(lambda v: mp.sin(v) * mp.cos(q * v), [0, mp.pi / 2, mp.pi]))
ok("基本2 a_0/2 = 2/π", near(A2(0) / 2, 2 / pi))
ok("基本2 a_{2m} = −4/(π(4m²−1))、奇数は0", all(near(A2(2 * q), -4 / (pi * (4 * q * q - 1))) for q in range(1, 6)) and all(near(A2(2 * q + 1), 0) for q in range(0, 4)))
ok("基本2 x = 0：Σ 1/(4m²−1) = 1/2（部分分数でも）", sp.summation(1 / (4 * m**2 - 1), (m, 1, sp.oo)) == sp.Rational(1, 2)
   and sp.simplify(1 / (4 * m**2 - 1) - sp.Rational(1, 2) * (1 / (2 * m - 1) - 1 / (2 * m + 1))) == 0)
ok("基本2 平均 2/π に対する cos 2x の係数の大きさは 2/3", near(abs(A2(2)) / (A2(0) / 2), 2 / 3))

# ───────── 基本3
N = 4
U = lambda w: np.array([sum(w[q] * np.exp(-2j * pi * j * q / len(w)) for q in range(len(w))) for j in range(len(w))])
sm = lambda w: (np.roll(w, 1) + 2 * w + np.roll(w, -1)) / 4
rng = np.random.default_rng(1)
w8 = rng.normal(size=8)
th = 2 * pi * np.arange(8) / 8
ok("基本3 1つずらすと U_j に e^{−iθ_j} がかかる", np.allclose(U(np.roll(w8, 1)), np.exp(-1j * th) * U(w8)))
ok("基本3 ならすと U_j に cos²(θ_j/2) がかかる", np.allclose(U(sm(w8)), np.cos(th / 2) ** 2 * U(w8)))
w = np.array([4., 0, 0, 0])
ok("基本3 (4,0,0,0) → (2,1,0,1) → (3/2,1,1/2,1)", np.allclose(sm(w), [2, 1, 0, 1]) and np.allclose(sm(sm(w)), [1.5, 1, .5, 1]))
ok("基本3 N=4 の倍率は 1, 1/2, 0, 1/2", np.allclose(np.cos(pi * np.arange(4) / 4) ** 2, [1, .5, 0, .5]))
v = w.copy()
hist = []
for q in range(10):
    v = sm(v); hist.append(v[0])
ok("基本3 M 回後の u_0 = 1 + 2^{1−M}（10回で 1.002）", all(near(hist[q], 1 + 2.0 ** (-q)) for q in range(10)) and round(hist[9], 3) == 1.002)

# ───────── 基本4
sod = lambda p, fn, y, M=4001: sum(fn(q * y) / q**p for q in range(1, M, 2))
ys = [0.0, 0.7, 1.3, 2.4, 3.0]
ok("基本4 Σ cos nx/n² = π²/8 − πx/4 (0≤x≤π)", all(near(sod(2, np.cos, y), pi**2 / 8 - pi * y / 4, ab=3e-4) for y in ys))
ok("基本4 Σ sin nx/n³ = πx(π−x)/8", all(near(sod(3, np.sin, y), pi * y * (pi - y) / 8, ab=1e-6) for y in ys))
ok("基本4 1 − 1/3³ + 1/5³ − … = π³/32 ≈ 0.969、はじめの2項は 0.963、3項は 0.971",
   near(mp.nsum(lambda j: (-1) ** int(j) / (2 * j + 1) ** 3, [0, mp.inf]), pi**3 / 32) and round(pi**3 / 32, 3) == .969
   and round(1 - 1 / 27, 3) == .963 and round(1 - 1 / 27 + 1 / 125, 3) == .971)

# ───────── 基本5
Si = mp.si
ok("基本5 ∫ sin u/u du = π（−∞〜∞）", near(2 * Si(mp.inf), pi))
# ∫_{-∞}^{∞} sin(ka)cos(kx)/k dk = Si 型：sin(a+x)k + sin(a−x)k の半分ずつ
J5 = lambda aa, xx: sum((0 if c == 0 else (1 if c > 0 else -1)) * mp.pi / 2 for c in (aa + xx, aa - xx))
num5 = lambda aa, xx, K=4000: float(Si(K * (aa + xx)) + (1 if aa > xx else (-1 if aa < xx else 0)) * (Si(K * abs(aa - xx)) if aa != xx else 0))
ok("基本5 ∫ sin(ka)cos(kx)/k dk = π, π/2, 0（|x|<a, =a, >a）",
   near(num5(1, .4), pi, rel=1e-3) and near(num5(1, 1), pi / 2, rel=1e-3) and abs(num5(1, 2)) < 1e-3
   and near(J5(1, .4), pi) and near(J5(1, 1), pi / 2) and near(J5(1, 2), 0))
ok("基本5 ∫_0^∞ cos(kx)/(a²+k²) dk = π e^{−a|x|}/(2a)",
   near(mp.quadosc(lambda q: mp.cos(1.5 * q) / (4 + q * q), [0, mp.inf], omega=1.5), pi * np.exp(-3) / 4))

# ───────── 基本6
wd, d = sp.symbols("w d", positive=True)
kk = sp.symbols("kappa", positive=True)
F6 = sp.integrate(2 * sp.cos(kk * x), (x, (d - wd) / 2, (d + wd) / 2))
ok("基本6 f̃ = (4 sin(kw/2)/k) cos(kd/2)", sp.simplify(sp.expand_trig(F6 - 4 * sp.sin(kk * wd / 2) / kk * sp.cos(kk * d / 2))) == 0
   or all(abs(float((F6 - 4 * sp.sin(kk * wd / 2) / kk * sp.cos(kk * d / 2)).subs({wd: 1, d: 3, kk: q}))) < 1e-12 for q in (.3, 1.7, 4.2)))
ok("基本6 d = 3w の零点は kw = π/3, π, 5π/3, 2π（0 < kw ≤ 2π）、f̃(0) = 2w",
   [r for r in range(1, 13) if abs(np.sin(r * pi / 12) * np.cos(3 * r * pi / 12)) < 1e-12] == [2, 6, 10, 12] and sp.limit(F6, kk, 0) == 2 * wd)
F6b = lambda q, w0, d0: mp.quad(lambda v: mp.e ** (-1j * q * v), [(d0 - w0) / 2, (d0 + w0) / 2]) - mp.quad(lambda v: mp.e ** (-1j * q * v), [-(d0 + w0) / 2, -(d0 - w0) / 2])
ok("基本6 片方を裏返すと −4i sin(kw/2) sin(kd/2)/k", all(near(F6b(q, 1, 3), -4j * np.sin(q / 2) * np.sin(3 * q / 2) / q) for q in (.4, 1.9, 5.)))
ok("基本6 d = w なら幅 2w の1つの山 2 sin(kw)/k", near(4 * np.sin(.65) / 1.3 * np.cos(.65), 2 * np.sin(1.3) / 1.3))

# ───────── 基本7
ln2 = np.log(2)
sg = .7
Wx = 2 * sg * np.sqrt(2 * ln2); Wk = 2 * np.sqrt(2 * ln2) / sg
ok("基本7 ガウス関数：W_x W_k = 8 ln 2 ≈ 5.5", near(np.exp(-(Wx / 2) ** 2 / 2 / sg**2), .5) and near(np.exp(-sg**2 * (Wk / 2) ** 2 / 2), .5) and near(Wx * Wk, 8 * ln2) and round(8 * ln2, 1) == 5.5)
ok("基本7 指数関数の山：W_x W_k = 4 ln 2 ≈ 2.8", near(np.exp(-3 * ln2 / 3), .5) and near(1 / (1 + 1), .5) and round(4 * ln2, 1) == 2.8)
u0 = float(mp.findroot(lambda q: mp.sin(q) / q - .5, 1.9))
ok("基本7 四角い山：sin u/u = 1/2 は u ≈ 1.90、W_x W_k = 4u ≈ 7.6", round(u0, 2) == 1.90 and round(4 * u0, 1) == 7.6)
ok("基本7 半分の高さになる k の5倍で、指数関数の山は中央の 1/26、ガウス関数は 2^{−25} ≈ 3.0×10^{−8}",
   near(1 / (1 + 25), 1 / 26) and near(np.exp(-25 * ln2), 2.0**-25) and round(2.0**-25 * 1e8, 1) == 3.0)

# ───────── 基本8
ph = lambda v: np.exp(-(v - .3) ** 2)
phpp = lambda v: ((2 * (v - .3)) ** 2 - 2) * np.exp(-(v - .3) ** 2)
a0 = 1.3
L8 = mp.quad(lambda v: mp.e ** (-a0 * abs(v)) * ((2 * (v - mp.mpf('.3'))) ** 2 - 2) * mp.e ** (-(v - mp.mpf('.3')) ** 2), [-12, 0, 12])
R8 = a0**2 * mp.quad(lambda v: mp.e ** (-a0 * abs(v)) * mp.e ** (-(v - mp.mpf('.3')) ** 2), [-12, 0, 12]) - 2 * a0 * ph(0)
ok("基本8 e^{−a|x|} の2階微分 = a² e^{−a|x|} − 2a δ(x)（試しの関数をかけて積分）", near(L8, R8))
ok("基本8 (k² + a²) f̃ = 2a", near(2 * mp.quad(lambda v: mp.e ** (-a0 * v) * mp.cos(.8 * v), [0, 40]), 2 * a0 / (.64 + a0**2)))
b0, c0 = .8, 2.0
trz = lambda v: 1 if abs(v) <= b0 else (0 if abs(v) >= c0 else (c0 - abs(v)) / (c0 - b0))
ok("基本8 台形の山 f̃ = 2(cos kb − cos kc)/((c−b)k²)", all(near(2 * mp.quad(lambda v: trz(v) * mp.cos(q * v), [0, b0, c0]), 2 * (np.cos(q * b0) - np.cos(q * c0)) / ((c0 - b0) * q * q)) for q in (.5, 1.7, 3.1)))
b, c = sp.symbols("b c", positive=True)
T8 = 2 * (sp.cos(kk * b) - sp.cos(kk * c)) / ((c - b) * kk**2)
ok("基本8 b→0 で三角形 2(1−cos kc)/(ck²)、c→b で四角い山 2 sin(kb)/k、k→0 で面積 b + c",
   sp.simplify(T8.subs(b, 0) - 2 * (1 - sp.cos(kk * c)) / (c * kk**2)) == 0 and sp.simplify(sp.limit(T8, c, b) - 2 * sp.sin(kk * b) / kk) == 0 and sp.simplify(sp.limit(T8, kk, 0) - (b + c)) == 0)

# ───────── 基本9
w0 = 1.4
hh = lambda v: max(0, (w0 - abs(v)) / w0**2)
Sg = lambda v: 0 if v <= -w0 else ((v + w0) ** 2 / (2 * w0**2) if v <= 0 else (1 - (w0 - v) ** 2 / (2 * w0**2) if v < w0 else 1))
ok("基本9 段差の像 S の傾きは三角形 (w − |x|)/w²", all(near((Sg(v + 1e-6) - Sg(v - 1e-6)) / 2e-6, hh(v), rel=1e-5) for v in (-1.1, -.4, .3, .9)))
ok("基本9 S = θ * h", all(near(mp.quad(hh, [-w0, min(0, v), v]) if v > -w0 else 0, Sg(v)) for v in (-.9, .5, 1.2)))
ok("基本9 三角形の山の面積は1", near(mp.quad(hh, [-w0, 0, w0]), 1))
ok("基本9 幅 w の帯の像のまん中は 3/4、幅 2w で1", near(Sg(w0 / 2) - Sg(-w0 / 2), .75) and near(Sg(w0) - Sg(-w0), 1))

# ───────── 基本10
r = .5
ok("基本10 倍率 |1 + r e^{iωT}|² = 1 + r² + 2r cos ωT", all(near(abs(1 + r * np.exp(1j * q)) ** 2, 1 + r * r + 2 * r * np.cos(q)) for q in (.3, 2., 5.)))
T10 = 1.7 / 340
fr = np.arange(0, 501)
val = 1 + r * r + 2 * r * np.cos(2 * pi * fr * T10)
ok("基本10 T = 5.0 ms。弱いのは 100, 300, 500 Hz、強いのは 0, 200, 400 Hz", near(T10, 5e-3) and list(fr[val < .25 + 1e-9]) == [100, 300, 500] and list(fr[val > 2.25 - 1e-9]) == [0, 200, 400])
ok("基本10 r = 1/2 で倍率は 9/4 と 1/4（比は9）、平均は 1 + r² = 5/4", near(val.max(), 2.25) and near(val.min(), .25) and near(np.mean(1 + r * r + 2 * r * np.cos(np.linspace(0, 2 * pi, 1000, endpoint=False))), 1.25))

# ───────── 基本11
m11, k11, J11 = .20, 80., .040
w011 = np.sqrt(k11 / m11)
ok("基本11 ω0 = 20 rad/s、1回目の振れ幅 J/(mω0) = 1.0 cm", near(w011, 20) and near(J11 / (m11 * w011), .010))
A11 = lambda T: 2 * J11 / (m11 * w011) * abs(np.cos(w011 * T / 2))
tt = np.linspace(1, 2, 20001)
ok("基本11 2回目のあとの振れ幅 2(J/mω0)|cos(ω0T/2)|", all(near(np.max(np.abs(J11 / (m11 * w011) * (np.sin(w011 * tt) + np.sin(w011 * (tt - T))))), A11(T), rel=1e-5) for T in (.05, .11, .29)))
ok("基本11 止まるのは T = π/20 ≈ 0.16 s（半周期）、2倍の 2.0 cm は 0.31 s、逆向きの2回目なら 0.31 s で止まる",
   abs(A11(pi / 20)) < 1e-12 and round(pi / 20, 2) == .16 and near(A11(pi / 10), .020) and round(pi / 10, 2) == .31
   and np.max(np.abs(np.sin(w011 * tt) - np.sin(w011 * (tt - pi / 10)))) < 1e-9)

# ───────── 標準1
V, tau, Tq = 1.0, .6, 1.0
q1 = np.exp(-Tq / tau)
vex = lambda y: V * (1 - 2 * np.exp(-y / tau) / (1 + q1))
# 時間を刻んで、長くたったあとの1周期を見る（刻みごとに正確な式で進める）
dt = 1e-3; vv = 0.; out = []
nst = int(round(2 * Tq / dt))
for cyc in range(30):
    for i in range(nst):
        F = V if i < nst // 2 else -V
        if cyc == 29: out.append(vv)
        vv = F + (vv - F) * np.exp(-dt / tau)
out = np.array(out)
ok("標準1 v = V[1 − 2e^{−t/τ}/(1+e^{−T/τ})]（0<t<T）、後半は符号が逆", np.allclose(out[:nst // 2], vex(np.arange(nst // 2) * dt), atol=1e-9) and np.allclose(out[nst // 2:], -out[:nst // 2], atol=1e-9))
ok("標準1 v(T) = V tanh(T/2τ)", near(vex(Tq), V * np.tanh(Tq / 2 / tau)))
ser = lambda y, M=20001: 4 * V / pi * sum((np.sin(q * pi * y / Tq) - (q * pi / Tq) * tau * np.cos(q * pi * y / Tq)) / (q * (1 + (q * pi * tau / Tq) ** 2)) for q in range(1, M, 2))
ok("標準1 級数 (4V/π)Σ[sin ω_n t − ω_nτ cos ω_n t]/(n(1+ω_n²τ²)) と一致", all(near(ser(y), vex(y), rel=1e-3) for y in (.2, .55, .9)))
ok("標準1 tanh z = Σ_odd 8z/(n²π² + 4z²)", all(near(mp.nsum(lambda j: 8 * z / ((2 * j + 1) ** 2 * mp.pi**2 + 4 * z * z), [0, mp.inf]), np.tanh(z)) for z in (.3, 1., 2.5)))
ok("標準1 z→0 で Σ_odd 1/n² = π²/8。速い入れかわりの最大の速さは V T/(2τ)", near(mp.nsum(lambda j: 1 / (2 * j + 1) ** 2, [0, mp.inf]), pi**2 / 8) and near(np.tanh(1e-3) / 1e-3, 1, rel=1e-5))

# ───────── 標準2
g0, T2, m2, wc = 9.8, .80, .10, 8.0e-3
ok("標準2 力積 mgT = 0.784 N·s、高さ H = gT²/8 = 0.784 m", near(m2 * g0 * T2, .784) and near(g0 * T2**2 / 8, .784) and near(m2 * (g0 * T2 / 2 - (-g0 * T2 / 2)), m2 * g0 * T2))
gs, Ts = sp.symbols("g T", positive=True); nn = sp.symbols("n", integer=True, positive=True)
z2 = gs * t * (Ts - t) / 2
ok("標準2 平均の高さ gT²/12 = (2/3)H", sp.simplify(sp.integrate(z2, (t, 0, Ts)) / Ts - gs * Ts**2 / 12) == 0 and sp.simplify(gs * Ts**2 / 12 - sp.Rational(2, 3) * gs * Ts**2 / 8) == 0)
an = sp.simplify(2 / Ts * sp.integrate(z2 * sp.cos(2 * sp.pi * nn * t / Ts), (t, 0, Ts)))
ok("標準2 z の係数 a_n = −gT²/(2π²n²) = −2g/ω_n²", sp.simplify(an + gs * Ts**2 / (2 * sp.pi**2 * nn**2)) == 0)
ok("標準2 z(0)=0 から Σ1/n² = π²/6", near(sum(1 / (2 * pi**2 * q * q) for q in range(1, 200001)), 1 / 12, rel=1e-4))
f0 = m2 * g0 * T2 / wc
a2 = lambda q: 2 / T2 * 2 * f0 * np.sin(2 * pi * q / T2 * wc / 2) / (2 * pi * q / T2)
ok("標準2 触れる時間 w のとき a_n = 2mg sin(nπw/T)/(nπw/T)、力は 98 N", near(f0, 98) and all(near(a2(q), 2 * m2 * g0 * np.sin(q * pi * wc / T2) / (q * pi * wc / T2)) for q in (1, 7, 60)) and near(a2(1), 2 * m2 * g0, rel=1e-3))
ok("標準2 最初に0になるのは n = T/w = 100（125 Hz）、n = 50 で 0.64 倍", near(T2 / wc, 100) and near(100 / T2, 125) and round(a2(50) / (2 * m2 * g0), 2) == .64)

# ───────── 標準3
ok("標準3 e^{ikx} を g_σ でぼかすと e^{−σ²k²/2} 倍", near(mp.quad(lambda v: mp.e ** (-v * v / 2 / .49) / (.7 * mp.sqrt(2 * mp.pi)) * mp.cos(1.9 * v), [-8, 0, 8]), np.exp(-.49 * 1.9**2 / 2)))
ck = lambda q: 2 * float(mp.quad(lambda v: mp.cos(2 * mp.pi * q * v), [0, .25])) * 2
ok("標準3 縞 f = 1/2 + (2/π)(cos k₁x − cos 3k₁x/3 + …)", near(ck(1), 2 / pi) and near(ck(3), -2 / (3 * pi)) and near(ck(2), 0))
ok("標準3 k₁σ = 1：1番目 0.61 倍、3番目 0.011 倍、C = (4/π)e^{−1/2} ≈ 0.77", round(np.exp(-.5), 2) == .61 and round(np.exp(-4.5), 3) == .011 and round(4 / pi * np.exp(-.5), 2) == .77)


def img3(kx, ks):
    return .5 + 2 / pi * sum((-1) ** ((q - 1) // 2) / q * np.exp(-(q * ks) ** 2 / 2) * np.cos(q * kx) for q in range(1, 60, 2))


C3 = lambda ks: (img3(0, ks) - img3(pi, ks)) / (img3(0, ks) + img3(pi, ks))
ok("標準3 全部の成分を入れても C ≈ 0.77（k₁σ = 1）", round(C3(1.0), 2) == .77)
kc = np.sqrt(2 * np.log(4 / (.05 * pi)))
ok("標準3 C ≤ 0.05 になるのは k₁σ ≥ 2.54、p ≤ 2.47σ（ln 25.5 ≈ 3.24）", round(kc, 2) == 2.54 and round(2 * pi / kc, 2) == 2.47 and round(np.log(25.5), 2) == 3.24 and near(C3(kc), .05, rel=1e-4))
ok("標準3 σ₁ = 30 μm と σ₂ = 40 μm で σ = 50 μm、p ≤ 0.12 mm", near(np.hypot(30, 40), 50) and round(2 * pi / kc * .050, 2) == .12)

# ───────── 標準4
e0 = sp.exp(-x**2 / 2)
gs_ = [e0]
for _ in range(3):
    gs_.append(sp.expand(x * gs_[-1] - sp.diff(gs_[-1], x)))
ok("標準4 g → xg − g′ で 1, 2x, 4x²−2, 8x³−12x（× e^{−x²/2}）", all(sp.simplify(gs_[i] / e0 - p) == 0 for i, p in enumerate([1, 2 * x, 4 * x**2 - 2, 8 * x**3 - 12 * x])))
lam = [np.sqrt(2 * pi) * (-1j) ** i for i in range(4)]
Xg = np.linspace(-14, 14, 56001)
gn = [sp.lambdify(x, e, "numpy") for e in gs_]
ft = lambda F, q: trap(F(Xg) * np.exp(-1j * q * Xg), Xg)
ok("標準4 変換の倍率 λ = √(2π)·(1, −i, −1, i)", all(near(ft(gn[i], q), lam[i] * gn[i](q), ab=1e-7) for i in range(4) for q in (.4, 1.3, 2.2)))
F4 = lambda v: (1 + v + .3 * v**2) * np.exp(-v * v)
K4 = np.linspace(-14, 14, 2801)
F4t = np.array([ft(F4, q) for q in K4])
ok("標準4 2回変換すると 2π f(−x)、倍率は λ⁴ = 4π²", all(near(trap(F4t * np.exp(-1j * K4 * y), K4), 2 * pi * F4(-y), ab=1e-6) for y in (.3, -.8)) and all(near(l**4, 4 * pi**2) for l in lam))
ok("標準4 倍率の違う g_i, g_j は直交", all(abs(trap(gn[i](Xg) * gn[j](Xg), Xg)) < 1e-8 for i in range(4) for j in range(i)))

# ───────── 標準5
Bt = lambda p, q: mp.quad(lambda y: mp.cos(y) ** (2 * p - 1) * mp.sin(y) ** (2 * q - 1), [0, mp.pi / 4, mp.pi / 2])
ok("標準5 Γ(p) = 2∫x^{2p−1}e^{−x²}dx", all(near(2 * mp.quad(lambda y: y ** (2 * p - 1) * mp.e ** (-y * y), [0, 1, 9]), mp.gamma(p)) for p in (1, 1.5, 2.7)))
ok("標準5 Γ(p)Γ(q) = 2Γ(p+q)∫cos^{2p−1}φ sin^{2q−1}φ dφ", all(near(mp.gamma(p) * mp.gamma(q), 2 * mp.gamma(p + q) * Bt(p, q)) for p, q in ((1.5, 2), (.5, .5), (2, 3))))
I5 = mp.quad(lambda y: 1 / mp.sqrt((1 + y) * (1 + y * y)) * 1 / mp.sqrt(1 - y), [0, 1])
ok("標準5 ∫_0^1 du/√(1−u⁴) = √π Γ(1/4)/(4Γ(3/4)) ≈ 1.31", near(I5, mp.sqrt(mp.pi) * mp.gamma(.25) / 4 / mp.gamma(.75), rel=1e-6) and round(float(I5), 2) == 1.31)
ok("標準5 Γ(1/4) ≈ 3.63、Γ(3/4) ≈ 1.23", round(float(mp.gamma(.25)), 2) == 3.63 and round(float(mp.gamma(.75)), 2) == 1.23)


def period(A, mm, cc):  # x'' = −(4c/m) x³ を4次の方法で追い、1/4 周期を測る
    y, vv, tt_, hs = A, 0., 0., 1e-4 / A
    ac = lambda q: -4 * cc / mm * q**3
    while y > 0:
        k1, l1 = vv, ac(y); k2, l2 = vv + hs * l1 / 2, ac(y + hs * k1 / 2)
        k3, l3 = vv + hs * l2 / 2, ac(y + hs * k2 / 2); k4, l4 = vv + hs * l3, ac(y + hs * k3)
        yo, vo = y, vv
        y += hs * (k1 + 2 * k2 + 2 * k3 + k4) / 6; vv += hs * (l1 + 2 * l2 + 2 * l3 + l4) / 6; tt_ += hs
    return 4 * (tt_ - hs * (0 - y) / (yo - y))


P1, P2 = period(1., 1.5, .8), period(2., 1.5, .8)
ok("標準5 T = (4/A)√(m/2c)·1.311 ≈ 3.71√(m/c)/A、A を2倍にすると半分", near(P1, 4 * float(I5) * np.sqrt(1.5 / 1.6), rel=1e-4) and near(P2, P1 / 2, rel=1e-4) and round(4 * float(I5) / np.sqrt(2), 2) == 3.71)

# ───────── 標準6
ph6 = np.linspace(0, 2 * pi, 2000001)
xx6 = np.cos(ph6)
fr6 = lambda lo, hi: np.mean((xx6 > lo) & (xx6 < hi))
rho = lambda y: 1 / (pi * np.sqrt(1 - y * y))
ok("標準6 ρ(x) = 1/(π√(A²−x²))（時間の割合を数える）", all(near(fr6(y - .005, y + .005) / .01, rho(y), rel=1e-3) for y in (0., .5, -.8)))
ok("標準6 ∫ρ dx = 1、x² の平均 = A²/2", near(mp.quad(lambda y: 1 / (mp.pi * mp.sqrt(1 - y * y)), [-1, 0, 1]), 1) and near(mp.quad(lambda y: y * y / (mp.pi * mp.sqrt(1 - y * y)), [-1, 0, 1]), .5))
ok("標準6 |x| < A/2 にいる割合は 1/3（一定の速さの往復なら 1/2）", near(fr6(-.5, .5), 1 / 3, rel=1e-5) and near(2 / pi * np.arcsin(.5), 1 / 3))

# ───────── 標準7
l7 = .8
h7 = lambda y: np.exp(-abs(y) / l7) / 2 / l7
ok("標準7 h̃ = 1/(1+ℓ²k²)", near(2 * mp.quad(lambda y: mp.e ** (-y / l7) / 2 / l7 * mp.cos(1.7 * y), [0, 30]), 1 / (1 + (l7 * 1.7) ** 2)))
g7 = lambda y: 1 - np.exp(-y / l7) / 2 if y > 0 else np.exp(y / l7) / 2
ok("標準7 段差の像 g = 1 − e^{−x/ℓ}/2 (x>0)、e^{x/ℓ}/2 (x<0)", near(mp.quad(lambda y: mp.e ** (-abs(y) / l7) / 2 / l7, [-40, 0, .5]), g7(.5)) and near(mp.quad(lambda y: mp.e ** (-abs(y) / l7) / 2 / l7, [-40, -.5]), g7(-.5)))
g7pp = lambda y: (g7(y + 1e-3) - 2 * g7(y) + g7(y - 1e-3)) / 1e-6
ok("標準7 g − ℓ²g″ = θ(x)、g′ は x = 0 でつながる", near(g7(.6) - l7**2 * g7pp(.6), 1, rel=1e-5) and abs(g7(-.6) - l7**2 * g7pp(-.6)) < 1e-5 and near((g7(1e-6) - g7(0)) / 1e-6, (g7(0) - g7(-1e-6)) / 1e-6, rel=1e-4))
ok("標準7 ℓ = 0.20 mm、誤差の波長 0.10 mm で倍率 1 + ℓ²q² ≈ 1.6×10²", near(1 + (.20 * 2 * pi / .10) ** 2, 158.9, rel=1e-3))
ok("標準7 幅 a の平均では波長 a/m の成分が消える", all(abs(np.sin(q * pi)) < 1e-12 for q in (1, 2, 3)) and abs(mp.quad(lambda y: mp.cos(2 * mp.pi * y), [.2 - .5, .2 + .5])) < 1e-12)

# ───────── 標準8
F8 = lambda ff, TT: sum(np.sin(2 * pi * (ff - fi) * TT / 2) / (2 * pi * (ff - fi)) if abs(ff - fi) > 1e-12 else TT / 2 for fi in (440., 444.))
ok("標準8 T = 0.50 s で 438, 442, 446 Hz が0、440 と 444 で T/2", all(abs(F8(q, .5)) < 1e-12 for q in (438., 442., 446.)) and near(F8(440., .5), .25) and near(F8(444., .5), .25))
ok("標準8 T = 2/|f₁−f₂| = 0.50 s はうなり（1秒に4回）の2回分", near(2 / 4, .5) and near(.5 * 4, 2))
ok("標準8 T = 0.25 s では、まん中 442 Hz の値 2T/π が 440 Hz の値 T/2 より大きく、1つの山に見える", near(F8(442., .25), 2 * .25 / pi) and near(F8(440., .25), .125) and F8(442., .25) > F8(440., .25))
ok("標準8 T = 0.050 s では振れ幅の変化が5%以内", round(np.cos(2 * pi * 4 * .025 / 2), 2) == .95)
ok("標準8 スペクトルの幅 γ が間隔 8π rad/s 以下 ⇔ Q ≥ 110、2/γ ≥ 0.080 s", near(440 / 4, 110) and round(2 / (8 * pi), 3) == .080)

# ───────── 標準9
m9, w9 = .5, 3.0
Fq = lambda F, lo, hi: mp.quad(lambda y: F(y) * mp.e ** (1j * w9 * y), mp.linspace(lo, hi, 9))
Fa = lambda y: mp.sin(mp.pi * y / 1.7) * (1 + y)
xt = lambda T: mp.quad(lambda y: mp.sin(w9 * (T - y)) / (m9 * w9) * Fa(y), mp.linspace(0, 1.7, 9))
amp = float(mp.sqrt(xt(2.0) ** 2 + xt(2.0 + pi / 2 / w9) ** 2))
ok("標準9 残る振れ幅 = |F̃(ω₀)|/(mω₀)、エネルギー = |F̃(ω₀)|²/(2m)", near(amp, abs(Fq(Fa, 0, 1.7)) / (m9 * w9)) and near(m9 * w9**2 * amp**2 / 2, abs(Fq(Fa, 0, 1.7)) ** 2 / (2 * m9)))
ok("標準9 一定の力 F₀ を T だけ：(2F₀/k)|sin(ω₀T/2)|", all(near(abs(Fq(lambda y: 1, 0, T)) / (m9 * w9), 2 / (m9 * w9**2) * abs(np.sin(w9 * T / 2))) for T in (.4, 1.1, 2 * pi / w9)))
s9 = .31
ok("標準9 ガウス形の力：(J/mω₀)e^{−ω₀²σ²/2}", near(Fq(lambda y: mp.e ** (-y * y / 2 / s9**2) / (s9 * mp.sqrt(2 * mp.pi)), -4, 4), np.exp(-(w9 * s9) ** 2 / 2)))
ok("標準9 σ = 周期/2 で e^{−π²/2} ≈ 0.0072、σ = 周期/10 で 0.82", round(np.exp(-pi**2 / 2), 4) == .0072 and round(np.exp(-(2 * pi / 10) ** 2 / 2), 2) == .82)

# ───────── 発展1
N1 = 8
uu = np.linspace(.01, 3.1, 50)
D = lambda q, y: np.sin((q + .5) * y) / np.sin(y / 2)
KN = lambda q, y: (np.sin(q * y / 2) / np.sin(y / 2)) ** 2 / q
ok("発展1 D_N = Σ e^{inu} = sin((N+½)u)/sin(u/2)", np.allclose(sum(np.exp(1j * q * uu) for q in range(-N1, N1 + 1)), D(N1, uu)))
ok("発展1 K_N = (1/N)Σ D_j = (1/N)[sin(Nu/2)/sin(u/2)]²（≥ 0）", np.allclose(sum(D(q, uu) for q in range(N1)) / N1, KN(N1, uu)))
yy = np.linspace(-pi, pi, 200002)
ok("発展1 ∫K_N du = 2π、D_N には負のところがある", near(trap(KN(N1, yy), yy), 2 * pi, rel=1e-6) and D(N1, uu).min() < 0)
sqS = lambda q, y: 4 / pi * sum(np.sin(p * y) / p for p in range(1, q + 1, 2))
sqA = lambda q, y: 4 / pi * sum((1 - p / q) * np.sin(p * y) / p for p in range(1, q, 2))
yy = np.linspace(0, pi, 20001)
ok("発展1 四角い波：部分和の平均 A_N は1をこえない（部分和は約1.18）", sqA(200, yy).max() <= 1 + 1e-12 and round(sqS(199, yy).max(), 2) == 1.18)


def E1(q):
    es = 2 * pi - pi * sum((4 / (pi * p)) ** 2 for p in range(1, q, 2))
    ea = es + pi * sum((4 / (pi * p)) ** 2 * (p / q) ** 2 for p in range(1, q, 2))
    return es, ea


es, ea = E1(200)
ok("発展1 E[A_N] − E[S_{N−1}] = 8/(πN)（N は偶数）", all(near(E1(q)[1] - E1(q)[0], 8 / (pi * q)) for q in (4, 10, 200)))
ok("発展1 E[S_{N−1}] ≈ 8/(πN)、だから平均をとると2乗の誤差は約2倍", near(es, 8 / (pi * 200), rel=1e-3) and near(ea / es, 2, rel=1e-3))
yy = np.linspace(0, pi, 400001)
ok("発展1 S_{N−1} の2乗の誤差 = (16/π)Σ_{n>N, 奇数} 1/n²", near(es, 16 / pi * float(mp.psi(1, mp.mpf("100.5"))) / 4))
ok("発展1 2乗の誤差を直接の積分でも確かめる（N = 20）", near(2 * trap((1 - sqS(19, yy)) ** 2, yy), E1(20)[0], rel=1e-3) and near(2 * trap((1 - sqA(20, yy)) ** 2, yy), E1(20)[1], rel=1e-3))
ok("発展1 |f|² = 2π に対する割合：N = 20 で約2%と約4%", round(E1(20)[0] / 2 / pi * 100) == 2 and round(E1(20)[1] / 2 / pi * 100) == 4)

# ───────── 発展2
def poly(M):  # 正 M 角形（1周の長さ1）を一定の速さで回る z(t) の係数 c_n を、辺ごとに正確に積分
    V = np.exp(2j * pi * np.arange(M) / M) / (2 * M * np.sin(pi / M))
    return V


def coef(M, q):
    V = poly(M); tot = 0
    for j in range(M):
        z0, z1 = V[j], V[(j + 1) % M]; t0, t1 = 2 * pi * j / M, 2 * pi * (j + 1) / M
        sl = (z1 - z0) / (t1 - t0)
        if q == 0:
            tot += (z0 + z1) / 2 * (t1 - t0)
        else:
            F = lambda y, z: np.exp(-1j * q * y) * (z / (-1j * q) - sl / (-1j * q) ** 2)
            tot += F(t1, z1) - F(t0, z0)
    return tot / 2 / pi


qs = [q for q in range(-801, 802)]
c4 = np.array([coef(4, q) for q in qs]); qa = np.array(qs)
ok("発展2 正方形：n を4で割った余りが1の c_n だけが残り、|c_n| は 1/n² に比例", max(abs(c4[i]) for i, q in enumerate(qs) if q % 4 != 1) < 1e-12 and np.allclose([abs(c4[i]) * q * q for i, q in enumerate(qs) if q % 4 == 1], abs(coef(4, 1)), rtol=1e-9))
ok("発展2 |c_n| = √2 ℓ/(π² n²)", near(abs(coef(4, 1)), np.sqrt(2) / pi**2))
ok("発展2 ℓ² = 4π²Σn²|c_n|²、A = πΣn|c_n|²（ℓ = 1、A = 1/16）", near(4 * pi**2 * np.sum(qa**2 * abs(c4) ** 2), 1, rel=1e-3) and near(pi * np.sum(qa * abs(c4) ** 2), 1 / 16, rel=1e-6))
ok("発展2 (π²/8)/(π³/32) = 4/π = ℓ²/(4πA)（正方形）", near((pi**2 / 8) / (pi**3 / 32), 4 / pi) and near(1 / (4 * pi / 16), 4 / pi))
c3 = np.array([coef(3, q) for q in qs])
ok("発展2 ℓ² − 4πA = 4π²Σ(n²−n)|c_n|² ≥ 0（正三角形でも確かめる）", near(4 * pi**2 * np.sum((qa**2 - qa) * abs(c3) ** 2), 1 - 4 * pi * np.sqrt(3) / 36, rel=2e-3))

# ───────── 発展3
KK = 2.0
f3 = lambda y: (np.sinc(y / pi)) ** 2
ft3 = lambda q: pi * max(0, 1 - abs(q) / 2)
ok("発展3 (sin x/x)² の変換は |k|<2 の三角形 π(1−|k|/2)", all(near(mp.quad(lambda q: mp.pi * (1 - q / 2) * mp.cos(q * y), [0, 2]) / mp.pi, f3(y)) for y in (.3, 1.7, 4.)))
rec = lambda y, M=4000: sum(f3(q * pi / KK) * np.sinc((KK * y - q * pi) / pi) for q in range(-M, M + 1))
ok("発展3 とびとびの値 f(nπ/K) から f(x) が戻る", all(near(rec(y), f3(y), ab=1e-6) for y in (.3, 1.1, 2.9)))
S3 = pi / KK * sum(f3(q * pi / KK) for q in range(-200000, 200001))
ok("発展3 長方形の和 (π/K)Σf(x_n) = ∫f dx = f̃(0) = π（誤差なし）", near(S3, pi, rel=1e-5) and near(1 + 8 / pi**2 * pi**2 / 8, 2))
ok("発展3 (π/K)Σf(x_n)² = ∫f²dx（= 2π/3）", near(pi / KK * sum(f3(q * pi / KK) ** 2 for q in range(-2000, 2001)), 2 * pi / 3) and near(2 * mp.quad(lambda q: (mp.pi * (1 - q / 2)) ** 2, [0, 2]) / 2 / mp.pi, 2 * pi / 3))
ok("発展3 cos((K+q)x) と cos((K−q)x) は x_n = nπ/K で同じ値", all(near(np.cos((KK + .37) * q * pi / KK), np.cos((KK - .37) * q * pi / KK)) for q in range(12)))
ok("発展3 20 kHz までなら1秒に4万回（25 μs ごと）。30 kHz は 10 kHz と区別できない", near(1 / (2 * 20e3), 25e-6) and all(near(np.cos(2 * pi * 30e3 * q / 40e3), np.cos(2 * pi * 10e3 * q / 40e3)) for q in range(9)))

# ───────── 発展4
Sg4, K4s, P4, L4 = 3., 5., 2., .9
kp = np.sqrt(K4s / Sg4)
y1 = lambda y: P4 / (2 * Sg4 * kp) * np.exp(-kp * abs(y))
ok("発展4 y₁ = P e^{−κ|x|}/(2Sκ)：x≠0 で Sy″ = Ky、傾きの飛びは −P/S", near(Sg4 * kp**2, K4s) and near((y1(1e-7) - y1(0)) / 1e-7 - (y1(0) - y1(-1e-7)) / 1e-7, -P4 / Sg4, rel=1e-5))
cop = lambda y: sum(y1(y - 2 * L4 * q) for q in range(-60, 61))
fser = lambda y, M=20000: P4 / (2 * L4) * sum(np.cos(q * pi * y / L4) / (Sg4 * (q * pi / L4) ** 2 + K4s) for q in range(-M, M + 1))
ok("発展4 y(0) = P/(2Sκ tanh κL)、y(L) = P/(2Sκ sinh κL)、比は 1/cosh κL", near(cop(0), P4 / (2 * Sg4 * kp * np.tanh(kp * L4))) and near(cop(L4), P4 / (2 * Sg4 * kp * np.sinh(kp * L4))) and near(cop(L4) / cop(0), 1 / np.cosh(kp * L4)))
ok("発展4 波数の和とも一致", near(fser(0), cop(0), rel=1e-4) and near(fser(L4), cop(L4), rel=1e-4))
ok("発展4 Σ 1/(n²+s²) = π/(s tanh πs)", all(near(mp.nsum(lambda q: 1 / (q * q + z * z), [-mp.inf, mp.inf]), pi / (z * np.tanh(pi * z))) for z in (.4, 1.3)))
z = sp.symbols("z", positive=True)
ok("発展4 κL が小さいとき y(0) ≈ (P/2LK)(1 + (κL)²/3)", sp.series(z / sp.tanh(z), z, 0, 4).removeO() == 1 + z**2 / 3)
ok("発展4 へこみの差が1%以下になるのは κL ≤ 0.14", round(float(mp.acosh(1 / mp.mpf('.99'))), 2) == .14)
gsum = lambda hh_: hh_ * float(mp.nsum(lambda q: mp.e ** (-(q * hh_) ** 2 / 2), [-mp.inf, mp.inf]))
mp.mp.dps = 30
e1 = mp.nsum(lambda q: mp.e ** (-q * q / mp.mpf(2)), [-mp.inf, mp.inf]) / mp.sqrt(2 * mp.pi) - 1
e2 = 2 * mp.nsum(lambda q: mp.e ** (-(2 * q) ** 2 / mp.mpf(2)), [-mp.inf, mp.inf]) / mp.sqrt(2 * mp.pi) - 1
ok("発展4 ガウス関数を幅 h の長方形で足した誤差 2e^{−2π²σ²/h²}：h = σ で 5.3×10^{−9}、h = 2σ で 1.4%",
   near(e1, 2 * mp.e ** (-2 * mp.pi**2), rel=1e-6, ab=1e-15) and abs(float(e1) * 1e9 - 5.35) < .02 and round(float(e2) * 100, 1) == 1.4)
mp.mp.dps = 20
ok("発展4 e^{−a|x|} では誤差が (ah)²/12（ah = 1 で約8%）", near(.05 / np.tanh(.05), 1 + .1**2 / 12, rel=1e-5) and round(.5 / np.tanh(.5) - 1, 2) == .08)

# ───────── 発展5
m5, g5, w5 = 1.4, .5, 3.0
Rv = lambda q: g5 * q * q / (m5 * ((q * q - w5 * w5) ** 2 + (g5 * q) ** 2))
chiv = lambda q: -1j * q / (m5 * (w5**2 - q * q - 1j * g5 * q))
ok("発展5 Re χ_v = γω²/(m[(ω²−ω₀²)²+γ²ω²])", all(near(chiv(q).real, Rv(q)) for q in (.4, 2.9, 7.)))
pts = [0, 2, 2.8, 3.2, 4, 10, 100, 1e4]
ok("発展5 ∫γω²dω/((ω²−ω₀²)²+γ²ω²) = π（γ, ω₀ によらない）",
   near(2 * m5 * (mp.quad(Rv, pts) + g5 / m5 / 1e4), pi, rel=1e-5) and near(2 * mp.quad(lambda q: 2.3 * q * q / ((q * q - 1) ** 2 + (2.3 * q) ** 2), [0, .5, 1, 2, 10, 1e3, 1e5]) + 2 * 2.3 / 1e5, pi, rel=1e-5))


def work(F, tmax, gam, w0_, mm, hs):  # 運動方程式を刻んで、力がした仕事 ∫Fv dt を直接求める
    y = vv = W = 0.; nn_ = int(tmax / hs)
    for i in range(nn_):
        t0 = i * hs
        ac = lambda tt_, y_, v_: F(tt_) / mm - gam * v_ - w0_ * w0_ * y_
        k1, l1 = vv, ac(t0, y, vv); k2, l2 = vv + hs * l1 / 2, ac(t0 + hs / 2, y + hs * k1 / 2, vv + hs * l1 / 2)
        k3, l3 = vv + hs * l2 / 2, ac(t0 + hs / 2, y + hs * k2 / 2, vv + hs * l2 / 2); k4, l4 = vv + hs * l3, ac(t0 + hs, y + hs * k3, vv + hs * l3)
        W += hs / 6 * (F(t0) * k1 + 2 * F(t0 + hs / 2) * k2 + 2 * F(t0 + hs / 2) * k3 + F(t0 + hs) * k4)
        y += hs * (k1 + 2 * k2 + 2 * k3 + k4) / 6; vv += hs * (l1 + 2 * l2 + 2 * l3 + l4) / 6
    return W


Fp = lambda y: np.exp(-(y - 4) ** 2 / 2 / .25)
Ft2 = lambda q: 2 * pi * .25 * np.exp(-q * q * .25)
W1 = work(Fp, 9, g5, w5, m5, 2e-3)
ok("発展5 W = ∫|F̃|² Re χ_v dω/2π（ガウス形の力で、刻んだ計算と比べる）", near(W1, 2 * mp.quad(lambda q: Ft2(float(q)) * Rv(q), [0, 1, 2, 3, 4, 6, 12]) / 2 / pi, rel=1e-5))
Js = 1.0; sgs = 1e-3
Fs = lambda y: Js * np.exp(-(y - .01) ** 2 / 2 / sgs**2) / (sgs * np.sqrt(2 * pi))
ok("発展5 とても短い力の仕事は J²/(2m)（ばねと抵抗によらない）", near(work(Fs, .02, g5, w5, m5, 1e-5), Js**2 / 2 / m5, rel=2e-3) and near(work(Fs, .02, 5., 9., m5, 1e-5), Js**2 / 2 / m5, rel=2e-2))
gam5, wb = .02, 20.
Wf = lambda T: work(lambda y: np.cos(wb * y) if y <= T else 0., T, gam5, wb, 1., 4e-3)
Wnar = lambda T: (T - 2 / gam5 * (1 - np.exp(-gam5 * T / 2))) / (2 * gam5)
ok("発展5 F₀cos ω₀t を T だけ：T≪1/γ で F₀²T²/(8m)、T≫1/γ で F₀²T/(2mγ)、入れかわりは T = 4/γ",
   near(Wf(5.), 25 / 8, rel=.04) and near(Wnar(1.), 1 / 8, rel=.01) and near(Wnar(1e5), 1e5 / 2 / gam5, rel=2e-3) and near((4 / gam5) ** 2 / 8, (4 / gam5) / 2 / gam5))
ok("発展5 ∫sin²(uT/2)/u² du = πT/2", near(2 * (mp.quad(lambda y: mp.sin(y * 1.5) ** 2 / y**2, mp.linspace(0, 200, 401)) + 1 / (2 * mp.mpf(200))), pi * 3 / 2, rel=1e-4))
ok("発展5 γ→0 で ω₀ のまわりの山の面積は π/(2m)", near(mp.quad(lambda q: .001 * q * q / ((q * q - 9) ** 2 + (.001 * q) ** 2), [0, 2, 2.99, 3, 3.01, 4, 50, 1e4]) , pi / 2, rel=2e-3))

# ───────── 総合1
w0s = 2.0e3; gam = np.sqrt(2) * w0s
R = lambda r_: 1 / (1 - r_**2 - 1j * np.sqrt(2) * r_)
ok("総合1 |R|² = 1/(1+r⁴)（γ = √2 ω₀）", all(near(abs(R(q)) ** 2, 1 / (1 + q**4)) for q in (.2, 1., 3.)))
ok("総合1 r が小さいとき R の偏角 ≈ √2 r：遅れの時間 √2/ω₀ ≈ 0.71 ms", near(np.angle(R(.01)), np.sqrt(2) * .01, rel=1e-3) and round(np.sqrt(2) / w0s * 1e3, 2) == .71)
P15 = 8 / pi**2 * sum(1 / q**2 for q in range(1, 16, 2))
ok("総合1 四角い加速度の n ≤ 15 の成分で a² の平均の 97%", round(P15 * 100) == 97 and near(abs(R(1.)) ** 2, .5))
stp = lambda y: 1 - np.exp(-y) * (np.cos(y) + np.sin(y))
ys = np.linspace(0, 12, 120001)
Gs = lambda y: np.sqrt(2) * np.exp(-y) * np.sin(y)     # ω₀G m（y = ω₀t/√2）
ok("総合1 G = (√2/(mω₀))e^{−u}sin u、段差への応答 1 − e^{−u}(cos u + sin u)", all(near(mp.quad(lambda y: mp.sqrt(2) * mp.e ** (-y) * mp.sin(y) * mp.sqrt(2), [0, q]), stp(q)) for q in (.5, 2., 5.)))
ok("総合1 飛び出しは u = π で e^{−π} ≈ 4.3%", near(ys[np.argmax(stp(ys))], pi, rel=1e-4) and round((stp(pi) - 1) * 100, 1) == 4.3 and near(stp(pi) - 1, np.exp(-pi)))
ok("総合1 短い衝撃：最大のずれ e^{−π/4}ΔV/ω₀ ≈ 0.456ΔV/ω₀ = 0.46 mm（ΔV = 2.0 m/s）", near(Gs(ys).max(), np.exp(-pi / 4), rel=1e-6) and round(np.exp(-pi / 4), 3) == .456 and round(np.exp(-pi / 4) * 2.0 / w0s * 1e3, 2) == .46)
ok("総合1 記録の面積 ∫ω₀²x dt = −ΔV（R(0) = 1）、記録の最大は 1.8×10³ m/s²", near(mp.quad(lambda y: 2 * mp.e ** (-y) * mp.sin(y), [0, 3, 30]), 1) and abs(np.exp(-pi / 4) * w0s * 2.0 - 1.8e3) < 50)
r1 = (1 / .99**2 - 1) ** .25
ok("総合1 1%の精度で読めるのは r ≤ 0.38、ガウス形なら σ ≥ 2/(0.38ω₀) ≈ 2.6 ms", round(r1, 2) == .38 and round(2 / (.38 * w0s) * 1e3, 1) == 2.6 and round(np.exp(-2), 2) == .14)
ok("総合1 r = 10 で |R| ≈ 1/100、ω = 2.0×10⁴ rad/s、読み取りの間隔 π/ω ≈ 0.16 ms", near(abs(R(10.)), .01, rel=1e-3) and round(pi / 2.0e4 * 1e3, 2) == .16)
ok("総合1 0.10 s の記録で約640個、成分の間隔は 10 Hz", round(.10 / (pi / 2e4)) in range(630, 645) and near(1 / .10, 10))
ok("総合1 重力の加速度でのずれ g/ω₀² ≈ 2.5 μm、もとに戻すと r = 10 の誤差は約100倍", round(9.8 / w0s**2 * 1e6, 2) == 2.45 and near(1 / abs(R(10.)), 100, rel=1e-3))

# ───────── 書き手への注意に書いた、問題文で与える数値
ok("与える数値：e^{−1/2} ≈ 0.61、e^{−π} ≈ 0.043、e^{−π/4} ≈ 0.456、e^{−π²/2} ≈ 0.0072、e^{−2π²} ≈ 2.7×10^{−9}",
   round(np.exp(-.5), 2) == .61 and round(np.exp(-pi), 3) == .043 and round(np.exp(-pi / 4), 3) == .456 and round(np.exp(-pi**2 / 2), 4) == .0072 and round(np.exp(-2 * pi**2) * 1e9, 1) == 2.7)
ok("与える数値：1/n² の和（n ≤ 15 の奇数）= 1.202、√π ≈ 1.77", round(sum(1 / q**2 for q in range(1, 16, 2)), 3) == 1.202 and round(np.sqrt(pi), 2) == 1.77)
ok("標準3 k₁σ ≥ 1 なら3番目は1番目の1%以下、σ→0 で 1番目だけの C は 4/π > 1", np.exp(-4) / 3 < .01 and 4 / pi > 1)
ok("総合1 ω₁ = γ/2 = ω₀/√2", near(np.sqrt(w0s**2 - gam**2 / 4), w0s / np.sqrt(2)) and near(gam / 2, w0s / np.sqrt(2)))

# ───────── 読み物 第10巻（r10.md）の数値
ok("読み物 四角い波：n = 1 で81%、n = 3 までで90%、飛び出しは飛びの約9%（山の高さ約1.18）", round(800 / pi**2) == 81 and round(800 / pi**2 * (1 + 1 / 9)) == 90 and round(2 / pi * float(mp.si(mp.pi)), 2) == 1.18 and round((2 / pi * float(mp.si(mp.pi)) - 1) / 2 * 100) == 9)
ok("読み物 ぼやけ 3 と 4 で 5、0.010 s だけ鳴る音の広がりは約 100 Hz", near(np.hypot(3, 4), 5) and near(1 / .010, 100))

print()
print("合わないもの:", BAD)
sys.exit(1 if BAD else 0)
