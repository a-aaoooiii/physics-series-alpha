#!/usr/bin/env python3
"""問題集 第3巻の目次案（/tmp/plans/p03.md）の「ねらい」に書いた式と数値の検算。
式は SymPy、運動は時間の刻みで追う数値計算（SciPy）で、答えの式とは別の道から確かめる。
使い方: python3 -I plan_p03.py   （各行が OK なら合格。1つでも NG なら終了コード1）"""
import sys
import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK " if good else "NG ") + name)


def near(a, b, rel=1e-3):
    return abs(float(a) - float(b)) <= rel * max(abs(float(b)), 1e-300)


def zero(e):
    return sp.simplify(e) == 0


def run(f, y0, T, events=None, dense=True, rtol=1e-9, atol=1e-12, max_step=np.inf):
    return solve_ivp(f, (0, T), y0, method="DOP853", rtol=rtol, atol=atol, dense_output=dense, events=events, max_step=max_step)


t, s, x, y, u = sp.symbols("t s x y u", real=True)
tp, om, om0, om1, gam, g, m, k, a, d, l, al = sp.symbols("t omega omega0 omega1 gamma g m k a d l alpha", positive=True)
I, pi = sp.I, sp.pi
G = 9.8

# ── 基本1 ──────────────────────────────────────────
F1 = lambda v: 1 - v * abs(v)
check("基本1 傾き dy/ds = 1 − y|y|：y = −1, −0.5, 0, 0.5, 1, 1.5, 2 で 2, 1.25, 1, 0.75, 0, −1.25, −3",
      [F1(v) for v in (-1, -.5, 0, .5, 1, 1.5, 2)] == [2, 1.25, 1, .75, 0, -1.25, -3])
check("基本1 v = v_t y、s = gt/v_t、c = mg/v_t² で m dv/dt = mg − cv|v| が dy/ds = 1 − y|y| になる（数値で比べる）",
      all(near((9.8 - 9.8 / 400 * (20 * q) * abs(20 * q)) * (20 / 9.8) / 20, F1(q), 1e-12) for q in (-1.3, -.2, .4, .9, 1.7)))
r1 = run(lambda T, Y: [F1(Y[0])], [-1.0], 2, events=lambda T, Y: Y[0])
check("基本1 y(0) = −1 の解が y = 0 を通るのは s = π/4 ≈ 0.785（傾きだけからの幅 0.5〜1 に入る）",
      near(r1.t_events[0][0], np.pi / 4, 1e-6) and 0.5 < np.pi / 4 < 1)
check("基本1 y'' = −2|y|y'：0 < y < 1 と y < 0 で負、y > 1 で正（傾きの大きさはいつも減っていく）",
      all(np.sign(-2 * abs(v) * F1(v)) == sg for v, sg in ((-1, -1), (.5, -1), (2, 1))))

# ── 基本2 ──────────────────────────────────────────
r, T0, Ts, Tm, q = sp.symbols("r T_0 T_s T_m q", real=True)
first = Ts + ((1 - r) * T0 + r * Tm - Ts) * q
later = (1 - r) * (Ts + (T0 - Ts) * q) + r * Tm
check("基本2 先に入れる − あとに入れる = r(T_s − T_m)(1 − e^(−kt))（T_0 が消える）", zero(first - later - r * (Ts - Tm) * (1 - q)))
num = {r: sp.Rational(1, 5), T0: 90, Ts: 20, Tm: 5, q: sp.Rational(1, 2)}
check("基本2 90℃・室温20℃・牛乳5℃・4:1・15分で差が半分：46.5℃ と 45.0℃、差 1.5℃",
      first.subs(num) == sp.Rational(93, 2) and later.subs(num) == 45)

# ── 基本3 ──────────────────────────────────────────
be, cc, rw, ra = 3.4e-4, 0.8, 1000.0, 1.2
v1 = lambda R: 4 * np.pi / 3 * rw * R**3 * G / (be * R)
v2 = lambda R: np.sqrt(4 * np.pi / 3 * rw * R**3 * G / (cc * ra * R**2))
check("基本3 v_t = 1.2×10⁸ r²（速さに比例）、2.1×10² √r（2乗に比例）", near(v1(1.0), 1.2e8, .01) and near(v2(1.0), 2.1e2, .02))
rs = brentq(lambda R: v1(R) - v2(R), 1e-6, 1e-2)
check("基本3 2つが等しい半径 r ≈ 0.14 mm、そのときの式の値 ≈ 2.5 m/s。丸めた係数でも (1.75×10⁻⁶)^(2/3) = 1.45×10⁻⁴ m",
      near(rs, 1.43e-4, .01) and near(v1(rs), 2.5, .02) and near((2.1e2 / 1.2e8) ** (2 / 3), 1.45e-4, .005))
vb = brentq(lambda v: be * rs * v + cc * ra * rs**2 * v**2 - 4 * np.pi / 3 * rw * rs**3 * G, 1e-6, 100)
check("基本3 境目の大きさで抵抗力を足すと v = (√5 − 1)/2 倍 ≈ 0.62倍 ≈ 1.5 m/s", near(vb / v1(rs), (np.sqrt(5) - 1) / 2, 1e-6) and near(vb, 1.5, .03))
check("基本3 10倍の大きさで 100倍 と √10 ≈ 3.2倍。r = 0.010 mm では1つ目、1.0 mm では2つ目の式の値が小さい",
      near(v1(1e-3) / v1(1e-4), 100, 1e-9) and near(v2(1e-3) / v2(1e-4), 3.162, .001) and v1(1e-5) < v2(1e-5) and v2(1e-3) < v1(1e-3))

# ── 基本4 ──────────────────────────────────────────
S4 = 10 * (100 + tp) - sp.Integer(10) ** 7 / (100 + tp) ** 2
check("基本4 S' + 2S/(100+t) = 30、S(0) = 0 の解 S = 10(100+t) − 10⁷/(100+t)²",
      zero(sp.diff(S4, tp) + 2 * S4 / (100 + tp) - 30) and S4.subs(tp, 0) == 0)
C4 = 10 * (1 - (sp.Integer(100) / (100 + tp)) ** 3)
check("基本4 濃さ C = 10[1 − (100/(100+t))³] は (100+t)C' = 3(10 − C) の解で、S/(100+t) と同じ。t = 100 で 8.75 g/L、塩 1750 g",
      zero(S4 / (100 + tp) - C4) and zero((100 + tp) * sp.diff(C4, tp) - 3 * (10 - C4)) and C4.subs(tp, 100) == sp.Rational(35, 4) and S4.subs(tp, 100) == 1750)

# ── 基本5 ──────────────────────────────────────────
check("基本5 a = 2.0 mm、aω² = g から ω = 70 rad/s、f ≈ 11 Hz", near(np.sqrt(G / 2e-3), 70, 1e-9) and near(70 / 2 / np.pi, 11.1, .005))
xl = G / 70**2
vl = 70 * np.sqrt(4e-3**2 - xl**2)
check("基本5 a = 4.0 mm なら x = 2.0 mm（上向き）で離れ、速さ 0.24 m/s、さらに 3.0 mm 上がり、中心から 5.0 mm（= 5a/4）",
      near(xl, 2.0e-3, 1e-9) and near(vl, 0.2425, .001) and near(vl**2 / 2 / G, 3.0e-3, 1e-9) and near(xl + vl**2 / 2 / G, 5.0e-3, 1e-9))
# 離れたあと、砂がしばらく板より上にいること
tl = (2 * np.pi - np.arccos(0.5)) / 70      # 上向きに x = a/2 を通る時刻
tt = np.linspace(1e-5, 0.02, 400)
check("基本5 離れたあと、すぐには板に追いつかれない（離れてから 0.02 s のあいだ、砂が板より上）",
      np.all(xl + vl * tt - G * tt**2 / 2 - 4e-3 * np.cos(70 * (tl + tt)) > 0))

# ── 基本6 ──────────────────────────────────────────
v0 = sp.symbols("v0", real=True)
X6 = ((3 + v0) * sp.exp(-t) - (1 + v0) * sp.exp(-3 * t)) / 2
check("基本6 x = [(3+v0)e^(−t) − (1+v0)e^(−3t)]/2 は x'' + 4x' + 3x = 0、x(0) = 1、x'(0) = v0 の解",
      zero(sp.diff(X6, t, 2) + 4 * sp.diff(X6, t) + 3 * X6) and X6.subs(t, 0) == 1 and zero(sp.diff(X6, t).subs(t, 0) - v0))
check("基本6 v0 = −3 で e^(−3t) だけになる", zero(X6.subs(v0, -3) - sp.exp(-3 * t)))
grid = np.linspace(1e-4, 40, 40001)
cross = lambda v: np.any(np.diff(np.sign((3 + v) * np.exp(2 * grid) - (1 + v))) != 0)
check("基本6 0を横切るのは v0 < −3 のときだけ（v0 = −3.01、−5、−20 で横切り、−3、−2.99、−1、0、5 で横切らない）",
      all(cross(v) for v in (-3.01, -5, -20)) and not any(cross(v) for v in (-3, -2.99, -1, 0, 5)))
X65 = X6.subs(v0, -5)
check("基本6 v0 = −5：t = (ln 2)/2 ≈ 0.35 で0、t = (ln 6)/2 ≈ 0.90 で最小 −√6/9 ≈ −0.27",
      zero(X65.subs(t, sp.log(2) / 2)) and zero(sp.diff(X65, t).subs(t, sp.log(6) / 2)) and zero(X65.subs(t, sp.log(6) / 2) + sp.sqrt(6) / 9)
      and near(np.log(2) / 2, .35, .02) and near(np.log(6) / 2, .90, .01) and near(np.sqrt(6) / 9, .272, .002))

# ── 基本7 ──────────────────────────────────────────
F7 = lambda w: 25 - w**2 - 3j * w
check("基本7 x = cos ωt を続けるのに要る力の複素振幅 25 − ω² − 3iω：ω = 4 で 9 − 12i（15）、5 で −15i（15）、6 で −11 − 18i（√445 ≈ 21.1）",
      F7(4) == 9 - 12j and abs(F7(4)) == 15 and F7(5) == -15j and F7(6) == -11 - 18j and near(abs(F7(6)), 21.1, .001))
check("基本7 変位の遅れ 53°、90°、121°", all(near(-np.degrees(np.angle(F7(w))), v, .005) for w, v in ((4, 53.13), (5, 90), (6, 121.4))))
wm = np.linspace(3, 6, 300001)
check("基本7 力がいちばん小さくて済む ω² = 25 − 9/2 = 20.5（ω ≈ 4.5）で、力は √204.75 ≈ 14.3", near(wm[np.argmin(abs(F7(wm)))] ** 2, 20.5, 1e-4) and near(np.min(abs(F7(wm))), 14.31, .001))
check("基本7 √(ω0² − γ²/2)（本編 第9節）と一致", near(np.sqrt(25 - 9 / 2), np.sqrt(20.5), 1e-12))

# ── 基本8 ──────────────────────────────────────────
A8 = sp.exp(-gam * t / 2) * sp.cos(om1 * t)
tm = sp.atan(-gam / (2 * om1)) / om1
check("基本8 山では tan(ω1 t − φ) = −γ/(2ω1)（cos が1の時刻より少し前）", zero(sp.diff(A8, t).subs(t, tm)))
check("基本8 隣どうしの山の間隔は 2π/ω1、高さの比は e^(−γT1/2)（T1 = 2π/ω1）",
      zero(sp.diff(A8, t).subs(t, tm + 2 * pi / om1)) and zero(sp.expand_trig(A8.subs(t, tm + 2 * pi / om1)) / A8.subs(t, tm) - sp.exp(-gam * pi / om1)))
ga8 = 2 / 0.50 * np.log(10.0 / 8.0)
w18 = 2 * np.pi / 0.50
check("基本8 山 10.0→8.0→6.4 cm、間隔 0.50 s、m = 0.20 kg：γ ≈ 0.89 1/s、b ≈ 0.18 kg/s、ω1 = 4π ≈ 12.6 rad/s、k ≈ 32 N/m",
      near(ga8, .89, .005) and near(.2 * ga8, .18, .01) and near(w18, 12.57, .001) and near(.2 * (w18**2 + ga8**2 / 4), 31.6, .002) and near(8 / 10, 6.4 / 8, 1e-12))
check("基本8 ω0 と ω1 の差は約 0.06%、1往復で失うエネルギーは 36%", near(np.sqrt(w18**2 + ga8**2 / 4) / w18 - 1, 6.3e-4, .01) and near(1 - .8**2, .36, 1e-12))

# ── 基本9 ──────────────────────────────────────────
wpl = sp.sqrt(om0**2 + gam**2 / 4) + gam / 2
wmi = sp.sqrt(om0**2 + gam**2 / 4) - gam / 2
check("基本9 ω₊ω₋ = ω0²、ω₊ − ω₋ = γ", zero(sp.expand(wpl * wmi) - om0**2) and zero(wpl - wmi - gam))
w0, g9, F0, Pm = np.sqrt(8.1 * 10.0), 10.0 - 8.1, .38, .19
b9 = F0**2 / (2 * Pm)
check("基本9 ω₋ = 8.1、ω₊ = 10.0 rad/s、最大 0.19 W、F0 = 0.38 N：ω0 = 9.0、γ = 1.9、Q ≈ 4.7、b = 0.38 kg/s、m = 0.20 kg、k ≈ 16 N/m",
      near(w0, 9, 1e-9) and near(g9, 1.9, 1e-9) and near(w0 / g9, 4.7, .01) and near(b9, .38, 1e-9) and near(b9 / g9, .20, 1e-9) and near(b9 / g9 * 81, 16.2, 1e-9))
P9 = lambda w: F0**2 / (2 * .2) * g9 * w**2 / ((81 - w**2) ** 2 + g9**2 * w**2)
check("基本9 仕事率の式に入れ直すと、8.1 と 10.0 rad/s で 0.095 W、9.0 で 0.19 W。2つの真ん中は 9.05", near(P9(8.1), .095, 1e-9) and near(P9(10.), .095, 1e-9) and near(P9(9.), .19, 1e-9))
check("基本9 押すのをやめると、振れ幅は 2/γ ≈ 1.1 s で 1/e に", near(2 / 1.9, 1.05, .005))

# ── 基本10 ─────────────────────────────────────────
U10 = al / x + al / (d - x)
check("基本10 U = α/x + α/(d−x)：平衡点 d/2、U'' = 32α/d³、U''' = 0", zero(sp.diff(U10, x).subs(x, d / 2)) and zero(sp.diff(U10, x, 2).subs(x, d / 2) - 32 * al / d**3) and zero(sp.diff(U10, x, 3).subs(x, d / 2)))
xi = sp.symbols("xi", real=True)
check("基本10 U(d/2 + ξ) = (4α/d)/(1 − 4ξ²/d²)（等比級数。4次の項と2次の項の比は 4ξ²/d²）", zero(U10.subs(x, d / 2 + xi) - 4 * al / d / (1 - 4 * xi**2 / d**2)))
ser = sp.series(4 / (1 - 4 * xi**2), xi, 0, 6).removeO()
check("基本10 2次の項から ω² = 32α/(md³)。比が 1% になるのは |ξ| = 0.05d", ser.coeff(xi, 2) * 2 == 32 and ser.coeff(xi, 4) / ser.coeff(xi, 2) == 4 and near(4 * .05**2, .01, 1e-9))

# ── 標準1 ──────────────────────────────────────────
x0 = sp.symbols("x0", positive=True)
check("標準1 U = −mgx²/(2ℓ)（垂れた部分の積分）、力は mgx/ℓ", zero(sp.integrate(-(m / l) * g * s, (s, 0, x)) + m * g * x**2 / (2 * l)) and zero(-sp.diff(-m * g * x**2 / (2 * l), x) - m * g * x / l))
kap = sp.symbols("kappa", positive=True)
X1 = x0 * sp.cosh(kap * t)
check("標準1 x = x0 cosh κt は x'' = κ²x と x'² = κ²(x² − x0²) を満たす", zero(sp.diff(X1, t, 2) - kap**2 * X1) and zero(sp.diff(X1, t) ** 2 - kap**2 * (X1**2 - x0**2)))
xx = sp.symbols("xx", positive=True)
check("標準1 ln[(x + √(x²−x0²))/x0] を微分すると 1/√(x²−x0²)", zero(sp.diff(sp.log((xx + sp.sqrt(xx**2 - x0**2)) / x0), xx) - 1 / sp.sqrt(xx**2 - x0**2)))
K1 = np.sqrt(9.8 / .98)
tf = lambda n: np.log(n + np.sqrt(n * n - 1)) / K1
check("標準1 ℓ = 0.98 m、x0 = ℓ/10：κ ≈ 3.16 1/s、落ちきるまで ≈ 0.95 s、速さ ≈ 3.1 m/s。x0 を 1/10 にすると約 0.73 s 延びる",
      near(K1, 3.16, .001) and near(tf(10), .95, .005) and near(K1 * .98 * np.sqrt(.99), 3.08, .002) and near(tf(100) - tf(10), .73, .002) and near(np.log(10) / K1, .73, .004))
r1 = run(lambda T, Y: [Y[1], K1**2 * Y[0]], [.098, 0], 2, events=lambda T, Y: Y[0] - .98)
check("標準1 運動方程式を数値で追っても 0.95 s", near(r1.t_events[0][0], tf(10), 1e-6))

# ── 標準2 ──────────────────────────────────────────
V0, Vt = 40.0, 30.0
up = run(lambda T, Y: [Y[1], -G - G / Vt**2 * Y[1] * abs(Y[1])], [0, V0], 5, events=lambda T, Y: Y[1])
tu, H = up.t_events[0][0], up.y_events[0][0][0]
ev = lambda T, Y: Y[0]
ev.direction = -1
dn = run(lambda T, Y: [Y[1], -G - G / Vt**2 * Y[1] * abs(Y[1])], [H, 0], 9, events=ev)
td, vr = dn.t_events[0][0], -dn.y_events[0][0][1]
check("標準2 最高点 h = (v_t²/2g) ln(1 + v0²/v_t²)：v0 = 40、v_t = 30 m/s で 46.9 m（抵抗なし 81.6 m）", near(H, Vt**2 / 2 / G * np.log(1 + V0**2 / Vt**2), 1e-6) and near(H, 46.9, .001) and near(V0**2 / 2 / G, 81.6, .001))
check("標準2 1/v_r² = 1/v0² + 1/v_t² から v_r = 24 m/s（数値で追った値と一致）", near(vr, 24, 1e-6) and near(1 / 24**2, 1 / 40**2 + 1 / 30**2, 1e-12))
check("標準2 上り (v_t/g) arctan(4/3) ≈ 2.84 s、下り (v_t/g) ln 3 ≈ 3.36 s（抵抗なしはどちらも 4.08 s）",
      near(tu, Vt / G * np.arctan(4 / 3), 1e-6) and near(tu, 2.84, .001) and near(td, Vt / G * np.log(3), 1e-6) and near(td, 3.36, .001) and near(V0 / G, 4.08, .001))
check("標準2 使う値 ln(5/3) ≈ 0.511、arctan(4/3) ≈ 0.927、ln 3 ≈ 1.10", near(np.log(5 / 3), .511, .001) and near(np.arctan(4 / 3), .927, .001) and near(np.log(3), 1.10, .002))

# ── 標準3 ──────────────────────────────────────────
L1, L2, N0, L = sp.symbols("lambda1 lambda2 N0 lambda", positive=True)
N1 = N0 * sp.exp(-L1 * tp)
N2 = N0 * L1 / (L2 - L1) * (sp.exp(-L1 * tp) - sp.exp(-L2 * tp))
check("標準3 N2 は N2' = λ1N1 − λ2N2、N2(0) = 0 の解。最大は t = ln(λ2/λ1)/(λ2−λ1) で、そこで λ1N1 = λ2N2",
      zero(sp.diff(N2, tp) - L1 * N1 + L2 * N2) and N2.subs(tp, 0) == 0 and all(near((L1 * N1 - L2 * N2).subs({L1: p_, L2: q_, N0: 1, tp: np.log(q_ / p_) / (q_ - p_)}) + 1, 1, 1e-9) for p_, q_ in ((1., 2.), (3., .7))))
check("標準3 N2'' + (λ1+λ2)N2' + λ1λ2N2 = 0", zero(sp.expand(sp.diff(N2, tp, 2) + (L1 + L2) * sp.diff(N2, tp) + L1 * L2 * N2)))
lim = sp.limit(N2.subs(L1, L), L2, L)
check("標準3 λ2 → λ1 = λ で N2 → N0 λt e^(−λt)。最大は t = 1/λ で N0/e", zero(lim - N0 * L * tp * sp.exp(-L * tp)) and zero(sp.diff(lim, tp).subs(tp, 1 / L)) and zero(lim.subs(tp, 1 / L) - N0 / sp.E))
check("標準3 半減期 2.0 h → 1.0 h（λ2 = 2λ1）：t = 2.0 h で最大、N1 : N2 : N3 = 1/2 : 1/4 : 1/4",
      zero(N2.subs({L2: 2 * L1, tp: sp.log(2) / L1}) - N0 / 4) and zero(N1.subs(tp, sp.log(2) / L1) - N0 / 2) and zero(sp.log(2) / (2 * L1 - L1) - sp.log(2) / L1))

# ── 標準4 ──────────────────────────────────────────
wd = 2 * np.pi / 24
A4 = lambda w, ta: 1 / (1 - 1j * w * ta)
ta4 = np.sqrt(3) / wd
check("標準4 外 8.0℃・中 4.0℃・遅れ 4.0 h は、比 = cos φ（φ = 60°）をちょうど満たし、ωτ = √3、τ ≈ 6.6 h",
      near(abs(A4(wd, ta4)), .5, 1e-12) and near(np.angle(A4(wd, ta4)) / wd, 4, 1e-9) and near(ta4, 6.6, .003))
r4 = run(lambda T, Y: [(np.cos(wd * T) * 8 - Y[0]) / ta4, (Y[0] - Y[1]) / ta4], [0, 0], 240)
T4 = np.linspace(192, 216, 24001)
Y4 = r4.sol(T4)
check("標準4 中の箱：振れ幅 2.0℃、遅れ 8.0 h（数値で追って確かめる）",
      near(Y4[1].max(), 2.0, 1e-3) and near(T4[Y4[1].argmax()] - 192, 8.0, 1e-3) and near(Y4[0].max(), 4.0, 1e-3) and near(T4[Y4[0].argmax()] - 192, 4.0, 1e-3))
check("標準4 7日周期の変化：比 ≈ 0.97、遅れ ≈ 6.5 h（ほぼ τ）", near(abs(A4(wd / 7, ta4)), .971, .001) and near(np.angle(A4(wd / 7, ta4)) / (wd / 7), 6.5, .003))

# ── 標準5 ──────────────────────────────────────────
m5, k5, mu, mus = .50, 49., .20, .25
D5, Ds = mu * m5 * G / k5, mus * m5 * G / k5
pts, xc = [.15], .15
while abs(xc) > Ds + 1e-12:
    xc = 2 * D5 * np.sign(xc) - xc
    pts.append(xc)
check("標準5 d = μ'mg/k = 0.020 m、止まる範囲 0.025 m。折り返し点 0.15 → −0.11 → 0.07 → −0.03 → −0.01 m", near(D5, .02, 1e-9) and near(Ds, .025, 1e-9) and np.allclose(pts, [.15, -.11, .07, -.03, -.01]))
w5 = np.sqrt(k5 / m5)
check("標準5 半周期 π/√(k/m) ≈ 0.32 s、止まるまで4回で ≈ 1.27 s", near(w5, 9.90, .001) and near(np.pi / w5, .317, .002) and near(4 * np.pi / w5, 1.27, .001))
st = [.15, 0.]
seq = []
for _ in range(4):
    sg = np.sign(st[0])
    e5 = lambda T, Y: Y[1]
    e5.direction = sg
    q5 = run(lambda T, Y: [Y[1], (-k5 * Y[0] + sg * mu * m5 * G) / m5], st, 1, events=e5)
    te = [z for z in q5.t_events[0] if z > 1e-3][0]
    st = [q5.sol(te)[0], 0.]
    seq.append((te, st[0]))
check("標準5 摩擦の向きを切りかえながら数値で追っても同じ", np.allclose([z[1] for z in seq], [-.11, .07, -.03, -.01], atol=1e-6) and np.allclose([z[0] for z in seq], np.pi / w5, atol=1e-6))
dist = sum(abs(pts[i] - pts[i + 1]) for i in range(4))
check("標準5 道のり 0.56 m。失ったばねのエネルギー 0.549 J = 摩擦力 0.98 N × 道のり", near(dist, .56, 1e-9) and near(.5 * k5 * (.15**2 - .01**2), mu * m5 * G * dist, 1e-9) and near(.98 * .56, .549, .001))

pt = [.16]
while abs(pt[-1]) > Ds:
    pt.append(2 * D5 * np.sign(pt[-1]) - pt[-1])
check("標準5 注意書き：0.16 m から離すと、ちょうど x = 0 で止まってしまう", np.allclose(pt, [.16, -.12, .08, -.04, 0]))

# ── 標準6 ──────────────────────────────────────────
S6 = om0 * t / sp.sqrt(2)
X6s = 1 - sp.exp(-S6) * (sp.cos(S6) + sp.sin(S6))
check("標準6 γ = √2 ω0：x/x_e = 1 − e^(−s)(cos s + sin s)、s = ω0t/√2 は方程式と初期条件を満たす", zero(sp.expand(sp.diff(X6s, t, 2) + sp.sqrt(2) * om0 * sp.diff(X6s, t) + om0**2 * X6s - om0**2)) and X6s.subs(t, 0) == 0 and zero(sp.diff(X6s, t).subs(t, 0)))
f6 = lambda z: np.exp(-z) * (np.cos(z) + np.sin(z))
check("標準6 最初の最大は s = π で、行き過ぎは e^(−π) ≈ 4.3%", near(-f6(np.pi), np.exp(-np.pi), 1e-9) and near(np.exp(-np.pi), .0432, .001))
sa = brentq(lambda z: f6(z) - .05, 1, 2.5)
sb = brentq(lambda z: (1 + z) * np.exp(-z) - .05, 2, 8)
zz = np.linspace(sa, 40, 100000)
check("標準6 ±5% に入って出なくなるのは ω0t ≈ 2.9（√2 ω0）、4.7（臨界減衰）。比は約 0.62", near(sa * np.sqrt(2), 2.93, .002) and near(sb, 4.74, .002) and near(sa * np.sqrt(2) / sb, .62, .01) and np.all(abs(f6(zz)) <= .05 + 1e-9))
check("標準6 与える値：s = 2.0、2.1 で 0.067、0.044。ω0t = 4.7、4.8 で 0.052、0.048", near(f6(2.0), .067, .01) and near(f6(2.1), .044, .01) and near(5.7 * np.exp(-4.7), .052, .01) and near(5.8 * np.exp(-4.8), .048, .01))
lp, lm = -2 + np.sqrt(3), -2 - np.sqrt(3)
sc = brentq(lambda z: (lm * np.exp(lp * z) - lp * np.exp(lm * z)) / (lm - lp) - .05, 3, 40)
check("標準6 過減衰 γ = 4ω0 では ω0t ≈ 11.5", near(sc, 11.5, .005))

# ── 標準7 ──────────────────────────────────────────
R7 = lambda w, ga: abs((1 - 1j * ga * w) / (1 - w**2 - 1j * ga * w))
check("標準7 |X/Y|² = (ω0⁴ + γ²ω²)/((ω0² − ω²)² + γ²ω²) は、ω = √2 ω0 で γ によらず1", all(near(R7(np.sqrt(2), ga), 1, 1e-9) for ga in (.05, .2, 1, 3)) and all(near(R7(w, ga) ** 2, (1 + ga**2 * w**2) / ((1 - w**2) ** 2 + ga**2 * w**2), 1e-9) for w in (.5, 2.) for ga in (.1, 1.)))
check("標準7 ω > √2 ω0 では1より小さく、γ が大きいほど大きい。ω < √2 ω0（ω ≠ 0）では1より大きい",
      all(R7(w, .1) < R7(w, .5) < R7(w, 2) < 1 for w in (1.5, 2, 4)) and all(R7(w, 2) > 1 and R7(w, .1) > R7(w, .5) > R7(w, 2) for w in (.5, 1, 1.3)))
w7 = 20 * np.pi
f07 = w7 / np.sqrt(11) / 2 / np.pi
check("標準7 10 Hz の揺れを 1/10 に：ω0 = ω/√11、振動数 ≈ 3.0 Hz、沈み g/ω0² ≈ 2.7 cm", near(1 / (11 - 1), .1, 1e-12) and near(f07, 3.0, .006) and near(G * 11 / w7**2, .0273, .001))
check("標準7 そのばねに γ = 0.2ω0 の抵抗をつけると 0.12", near(R7(np.sqrt(11), .2), .12, .003))

# ── 標準8 ──────────────────────────────────────────
f0 = sp.symbols("f0", positive=True)
w1e = sp.sqrt(om0**2 - gam**2 / 4)
X8 = f0 / gam * (sp.sin(om0 * t) / om0 - sp.exp(-gam * t / 2) * sp.sin(w1e * t) / w1e)
check("標準8 静止から ω = ω0 で押すと x = (f0/γ)[sin ω0t/ω0 − e^(−γt/2) sin ω1t/ω1]",
      zero(sp.expand(sp.diff(X8, t, 2) + gam * sp.diff(X8, t) + om0**2 * X8 - f0 * sp.cos(om0 * t))) and X8.subs(t, 0) == 0 and zero(sp.diff(X8, t).subs(t, 0)))
Q8 = 50.
T8 = np.linspace(0, 8 * Q8, 200001)
g8 = 1 / Q8
w8 = np.sqrt(1 - g8**2 / 4)
ex = (np.sin(T8) - np.exp(-g8 * T8 / 2) * np.sin(w8 * T8) / w8) / g8
ap = Q8 * (1 - np.exp(-g8 * T8 / 2)) * np.sin(T8)
check("標準8 γ ≪ ω0 で x ≈ (f0/(γω0))(1 − e^(−γt/2)) sin ω0t（Q = 50 でも、ずれは最後の振れ幅の 0.3% 以下）", np.max(abs(ex - ap)) < .003 * Q8)
check("標準8 はじめは (f0/(2ω0)) t の割合で育ち、γ によらない", zero(sp.limit(f0 / (gam * om0) * (1 - sp.exp(-gam * t / 2)) / t, t, 0) - f0 / (2 * om0)))
check("標準8 90% になるまでの往復の回数は Q ln10/π ≈ 0.73 Q（Q = 200 で約 147 回）", near(np.log(10) / np.pi, .733, .001) and near(200 * np.log(10) / np.pi, 147, .003))

# ── 標準9 ──────────────────────────────────────────
th = sp.symbols("theta", real=True)
U9 = k * (l * sp.sin(th)) ** 2 / 2 + m * g * l * sp.cos(th)
check("標準9 U'' (0) = ℓ(kℓ − mg)。θ'' = −(k/m − g/ℓ)θ", zero(sp.diff(U9, th, 2).subs(th, 0) - l * (k * l - m * g)) and zero(l * (k * l - m * g) / (m * l**2) - (k / m - g / l)))
cth = sp.symbols("c0", positive=True)
U9c = U9.subs(k, m * g / (l * cth))
check("標準9 傾いた平衡点 cos θ0 = mg/(kℓ) では U'' = −kℓ² sin²θ0 < 0（不安定）で、山の高さは (1/2)kℓ²(1 − cos θ0)²",
      zero(sp.diff(U9, th).subs(k, m * g / (l * sp.cos(th)))) and
      zero(sp.simplify(sp.diff(U9, th, 2).subs(m, k * l * cth / g).subs(sp.cos(th), cth).subs(sp.sin(th) ** 2, 1 - cth**2) + k * l**2 * (1 - cth**2))) and
      zero(sp.simplify((k * l**2 * (1 - cth**2) / 2 + k * l**2 * cth**2 - k * l**2 * cth) - k * l**2 * (1 - cth) ** 2 / 2)))
Un = lambda q, ka: .5 * ka * np.sin(q) ** 2 + np.cos(q)      # mgℓ = 1、ka = kℓ/(mg)
check("標準9 kℓ = 2mg：θ0 = 60°、ω = √(g/ℓ)、ℓ = 1.0 m で周期 2.0 s（ふつうの振り子と同じ）", near(np.degrees(np.arccos(.5)), 60, 1e-9) and near(2 * np.pi / np.sqrt((2 - 1) * G), 2.007, .001))
check("標準9 kℓ = 1.02mg：θ0 ≈ 11°（0.20 rad）、周期 ≈ 14 s、山の高さは kℓ = 2mg のときの約 1/1300", near(np.arccos(1 / 1.02), .198, .002) and near(np.degrees(np.arccos(1 / 1.02)), 11.4, .004) and near(2 * np.pi / np.sqrt(.02 * G), 14.2, .001)
      and near((Un(np.pi / 3, 2) - 1) / (Un(np.arccos(1 / 1.02), 1.02) - 1), 1275, .01))
for q0, back in ((59.0, True), (61.0, False)):
    z9 = run(lambda T, Y: [Y[1], G * (np.sin(Y[0]) - 2 * np.sin(Y[0]) * np.cos(Y[0]))], [np.radians(q0), 0], 6, max_step=.05)
    check(f"標準9 kℓ = 2mg で {q0:.0f}° から静かに離すと{'戻る' if back else '倒れる'}", (np.max(abs(z9.y[0])) < np.radians(60)) == back)

check("問題文で与える値：ln 19.95 ≈ 2.99、√3/(2π) ≈ 0.276、1.75^(2/3) ≈ 1.45、ln 1.25 ≈ 0.223、ln(4/3) ≈ 0.288、ln(3/2) ≈ 0.405",
      near(np.log(10 + np.sqrt(99)), 2.99, .002) and near(np.sqrt(3) / 2 / np.pi, .276, .002) and near(1.75 ** (2 / 3), 1.45, .003) and near(np.log(1.25), .223, .002) and near(np.log(4 / 3), .288, .002) and near(np.log(1.5), .405, .002))

# ── 発展1 ──────────────────────────────────────────
al1 = sp.symbols("alpha1", real=True)
check("発展1 1周期の平均 ⟨sin²⟩ = 1/2、⟨|sin|³⟩ = 4/(3π)", zero(sp.integrate(sp.sin(al1) ** 2, (al1, 0, 2 * pi)) / (2 * pi) - sp.Rational(1, 2)) and zero(2 * sp.integrate(sp.sin(al1) ** 3, (al1, 0, pi)) / (2 * pi) - 4 / (3 * pi)))
a0, bb = sp.symbols("a0 beta", positive=True)
at = a0 * sp.exp(-gam * t / 2) / (1 + 2 * bb * a0 / gam * (1 - sp.exp(-gam * t / 2)))
check("発展1 a(t) = a0 e^(−γt/2)/[1 + (2βa0/γ)(1 − e^(−γt/2))] は a' = −(γ/2)a − βa² の解。u = 1/a なら u' = (γ/2)u + β",
      zero(sp.diff(at, t) + gam / 2 * at + bb * at**2) and at.subs(t, 0) == a0 and zero(sp.simplify(sp.diff(1 / at, t) - gam / 2 / at - bb)))
gg, ww, mm, ast = .020, 3.0, .50, .050
bt = gg / 2 / ast
cc1 = 3 * np.pi * mm * bt / (4 * ww)
check("発展1 γ/2 = 0.010 1/s、a* = γ/(2β) = 0.050 m：β = 0.20 1/(m·s)、m = 0.50 kg、ω0 = 3.0 rad/s で c ≈ 0.079 kg/m", near(bt, .20, 1e-9) and near(cc1, .0785, .001))
an = lambda T, A: A * np.exp(-gg * T / 2) / (1 + A / ast * (1 - np.exp(-gg * T / 2)))
half = lambda A: brentq(lambda T: an(T, A) - A / 2, 0, 200)
check("発展1 半分になる時間：0.20→0.10 m で 18 s、0.10→0.050 で 29 s、0.050→0.025 で 41 s、振れ幅が小さいと 69 s（e^0.182 = 1.20）",
      near(half(.20), 18.2, .002) and near(half(.10), 28.8, .002) and near(half(.05), 40.5, .002) and near(half(1e-6), 69.3, .001) and near(np.exp(.182), 1.20, .001))
check("発展1 弱い抵抗の条件：βa0 = 0.040 1/s、γ/2 = 0.010 1/s は ω0 = 3.0 1/s よりずっと小さい", near(bt * .20, .040, 1e-9))
check("発展1 逆算：e^(γt/2) = (2 + a0/a*)/(1 + a0/a*) = 1.20 から a0/a* = 4", near((2 + 4) / (1 + 4), 1.2, 1e-12))
check("発展1 どんな a0 でも a(t) < a*/(e^(γt/2) − 1)。69 s 後は 0.050 m より小さい", all(an(T, A) < ast / (np.exp(gg * T / 2) - 1) for T in (5, 30, 69.3, 200) for A in (.1, 1, 100)) and near(ast / (np.exp(gg * 69.315 / 2) - 1), .050, 1e-4))
z1 = run(lambda T, Y: [Y[1], -ww**2 * Y[0] - gg * Y[1] - cc1 / mm * Y[1] * abs(Y[1])], [.20, 0], 90, rtol=1e-8, atol=1e-10)


def env(T):      # T の近くで、いちばん振れた時刻とその振れ幅
    q_ = np.linspace(T - np.pi / ww / 2, T + np.pi / ww / 2, 4001)
    v_ = abs(z1.sol(q_)[0])
    return q_[v_.argmax()], v_.max()


check("発展1 もとの運動方程式を数値で追った振れ幅とのずれは 0.2% 以下（18、47、87 s の近く）", all(near(env(T)[1], an(env(T)[0], .20), .002) for T in (18.2, 47.0, 87.0)))

# ── 発展2 ──────────────────────────────────────────
per = lambda q0: 2 / np.pi * quad(lambda z: 1 / np.sqrt(1 - np.sin(q0 / 2) ** 2 * np.sin(z) ** 2), 0, np.pi / 2)[0]
z2 = run(lambda T, Y: [Y[1], -np.sin(Y[0])], [1.0, 0], 4, events=lambda T, Y: Y[0])
check("発展2 T = 4√(ℓ/g)∫₀^{π/2} du/√(1 − p² sin²u)、p = sin(θ0/2)（θ0 = 1 rad を運動方程式で追った値と一致）", near(z2.t_events[0][0] * 4 / 2 / np.pi, per(1.0), 1e-8))
q0s = sp.symbols("q0", positive=True)
avg = sp.integrate(1 + sp.sin(q0s / 2) ** 2 * sp.sin(u) ** 2 / 2, (u, 0, pi / 2)) * 2 / pi
check("発展2 θ0 について2次まで T ≈ T0(1 + θ0²/16)", zero(sp.series(avg, q0s, 0, 3).removeO() - 1 - q0s**2 / 16))
check("発展2 はさみうち T0 < T < T0/cos(θ0/2)", all(1 < per(z) < 1 / np.cos(z / 2) for z in (.05, .5, 1.5, 2.5)))
check("発展2 θ0 = 0.10 rad：0.0625%、1日 86400 s あたり約 54 s の遅れ。0.10 → 0.080 rad で、1日の遅れが約 19 s 小さくなる",
      near(per(.10) - 1, .000625, .002) and near((per(.10) - 1) * 86400, 54, .003) and near((per(.10) - per(.08)) * 86400, 19.4, .005))
check("発展2 θ0 = 90°：2次の式 1.154、本当の値 1.180（ずれ約 2%）", near(1 + (np.pi / 2) ** 2 / 16, 1.154, .001) and near(per(np.pi / 2), 1.180, .001))

# ── 発展3 ──────────────────────────────────────────
ep = sp.symbols("epsilon", positive=True)
w0s = sp.sqrt(om1**2 + gam**2 / 4)
xa = a * sp.exp(-gam * t / 2) * sp.cos(om1 * t)
xb = ep * w0s**2 * a / (2 * om1) * t * sp.exp(-gam * t / 2) * sp.sin(om1 * t)
check("発展3 x2 = (εω0²a/(2ω1)) t e^(−γt/2) sin ω1t は x2'' + γx2' + ω0²x2 = εω0²x1、x2(0) = x2'(0) = 0 の解",
      zero(sp.expand(sp.diff(xb, t, 2) + gam * sp.diff(xb, t) + w0s**2 * xb - ep * w0s**2 * xa)) and xb.subs(t, 0) == 0 and zero(sp.diff(xb, t).subs(t, 0)))
check("発展3 t e^(−γt/2) の最大は t = 2/γ で、振れ幅は a の約 εQ/e 倍（γ ≪ ω0）", zero(sp.diff(t * sp.exp(-gam * t / 2), t).subs(t, 2 / gam)) and zero(ep * om0**2 / (2 * om0) * 2 / gam / sp.E - ep * (om0 / gam) / sp.E))
Q3, e3 = 1000., 1e-4
w3 = 2 * np.pi * 440
check("発展3 Q = 1000、ε = 1.0×10⁻⁴、440 Hz：t = 2Q/ω0 ≈ 0.72 s で最大、比 ≈ 0.037", near(2 * Q3 / w3, .72, .006) and near(e3 * Q3 / np.e, .0368, .001))
# 高さのちがうおんさ
Om = om1 - I * gam / 2
w02 = sp.symbols("w02", positive=True)
check("発展3 2つ目の角振動数が ω0' なら、1つの解の振れ幅は εω0²a/(ω0'² − ω0²) e^(−γt/2)", zero(sp.expand(-Om**2 - I * gam * Om + w02**2 - (w02**2 - w0s**2))))
w1p = sp.sqrt(w02 - gam**2 / 4)
xd = ep * w0s**2 * a / (w02 - w0s**2) * sp.exp(-gam * t / 2) * (sp.cos(om1 * t) - sp.cos(w1p * t))
check("発展3 ずれた場合の解 x2 = εω0²a/(ω0'² − ω0²) e^(−γt/2)(cos ω1 t − cos ω1' t)（方程式と、静止の初期条件）",
      zero(sp.expand(sp.diff(xd, t, 2) + gam * sp.diff(xd, t) + w02 * xd - ep * w0s**2 * xa)) and xd.subs(t, 0) == 0 and zero(sp.diff(xd, t).subs(t, 0)))
B3 = e3 / (1.06**2 - 1)
check("発展3 ω0' = 1.06ω0（半音）：2倍してもおよそ 0.0016 a 以下で、そろったときの約 1/23", near(2 * B3, .0016, .02) and near(e3 * Q3 / np.e / (2 * B3), 22.7, .005))
gz = 1 / 60.
f3 = lambda wb: (lambda T, Y: [Y[1], -gz * Y[1] - Y[0], Y[3], -gz * Y[3] - wb**2 * Y[2] + e3 * Y[0]])
za = run(f3(1.0), [1, -gz / 2, 0, 0], 300)
zc = run(f3(1.06), [1, -gz / 2, 0, 0], 300)
TT = np.linspace(0, 300, 60001)
check("発展3 Q = 60 で2つの運動方程式を数値で追うと、最大は εQ/e（1%以内）、半音ずれたときは 2ε/(1.06² − 1) 以下", near(np.max(abs(za.sol(TT)[2])), e3 * 60 / np.e, .01) and .6 * 2 * B3 < np.max(abs(zc.sol(TT)[2])) <= 2 * B3 * 1.001)

# ── 発展4 ──────────────────────────────────────────
g4, w14, U4 = 2 * np.pi / 3 / 30, 0., .10
w04 = 2 * np.pi / 3
w14 = np.sqrt(w04**2 - g4**2 / 4)


def kick(tau_, n=2000):
    z = 0j      # x = Re z、z ∝ e^(−iΩt)。x' を u だけ増やすのは z に iu/ω1 を足すこと
    ph = np.exp(-1j * (w14 - 1j * g4 / 2) * tau_)
    for _ in range(n):
        z = z * ph + 1j * U4 / w14
    return abs(z)


def kick_xv(tau_, n=700):      # 位置と速度で1回ずつ追う
    xk, vk = 0., 0.
    e, co, si = np.exp(-g4 * tau_ / 2), np.cos(w14 * tau_), np.sin(w14 * tau_)
    for _ in range(n):
        vk += U4
        C1, C2 = xk, (vk + g4 / 2 * xk) / w14
        amp = np.hypot(C1, C2)
        xk, vk = e * (C1 * co + C2 * si), e * ((w14 * C2 - g4 / 2 * C1) * co - (w14 * C1 + g4 / 2 * C2) * si)
    return amp


A4f = lambda tau_: U4 / w14 / np.sqrt(1 - 2 * np.exp(-g4 * tau_ / 2) * np.cos(w14 * tau_) + np.exp(-g4 * tau_))
T14 = 2 * np.pi / w14
check("発展4 押した直後の振れ幅 A = (u/ω1)/√(1 − 2ρ cos ω1τ + ρ²)、ρ = e^(−γτ/2)（1回ずつ追った値と一致）", all(near(kick(z_), A4f(z_), 1e-6) and near(kick_xv(z_), A4f(z_), 1e-6) for z_ in (.7 * T14, T14, 1.02 * T14, 1.5 * T14, 2 * T14)))
check("発展4 T = 3.0 s、Q = 30、u = 0.10 m/s：毎回押すと ≈ (u/ω0)Q/π = 0.46 m（正確には 0.48 m）", near(U4 / w04 * 30 / np.pi, .456, .001) and near(A4f(T14), .480, .002))
check("発展4 2回に1回、3回に1回で、およそ 1/2、1/3 倍（正確には 0.53 倍、0.37 倍）。1.5周期ごとだと (u/ω1)/(1 + ρ) ≈ u/(2ω1) ≈ 0.02〜0.03 m まで小さい", near(A4f(2 * T14) / A4f(T14), .53, .01) and near(A4f(3 * T14) / A4f(T14), .37, .005) and near(A4f(1.5 * T14), .0257, .003) and near(U4 / 2 / w14, .0239, .002) and near(A4f(1.5 * T14), U4 / w14 / (1 + np.exp(-1.5 * g4 * T14 / 2)), 1e-9))
dT = brentq(lambda z_: A4f(T14 + z_) - A4f(T14) / np.sqrt(2), 0, .2 * T14)
check("発展4 間隔が T/(2Q) = 0.050 s ずれると、振れ幅は 1/√2 倍（正確には 0.049 s と 0.051 s）。角振動数の幅に直すと 2 × ω0/(2Q) = γ", near(3 / 60, .050, 1e-9) and near(dT, .0493, .002) and near(2 * w04 / 60, g4, 1e-9))

# ── 発展5 ──────────────────────────────────────────
U5 = k * x**2 / 2 - al / (d - x)
X = sp.symbols("X", positive=True)
check("発展5 平衡点は x(d−x)² = α/k。そこで U''/m = ω0²(d − 3x)/(d − x)", zero(sp.diff(U5, x).subs(al, k * x * (d - x) ** 2)) and zero(sp.diff(U5, x, 2).subs(al, k * x * (d - x) ** 2) - k * (d - 3 * x) / (d - x)))
f5 = x * (d - x) ** 2
check("発展5 x(d−x)² は x = d/3 で最大 4d³/27（α/k がこれより大きいと平衡点がない）。限りの距離 d_c = (27α/(4k))^(1/3)", zero(sp.diff(f5, x).subs(x, d / 3)) and zero(f5.subs(x, d / 3) - 4 * d**3 / 27) and zero(sp.diff(f5, x, 2).subs(x, d / 3) + 2 * d) and zero(sp.simplify(4 * (27 * al / (4 * k)) / 27 - al / k)))
rat = lambda e: (lambda z_: np.sqrt((1 - 3 * z_) / (1 - z_)))(brentq(lambda z_: z_ * (1 - z_) ** 2 - 4 / 27 * (1 - e), 0, 1 / 3))
check("発展5 α = (4kd³/27)(1 − ε) で、平衡点は d/3 から (2d/3)√(ε/3) だけ手前、ω ≈ ω0(3ε)^(1/4)。ε = 0.010 で 0.42（正確には 0.40）、ε = 10⁻⁴ で 0.13",
      near((3 * .01) ** .25, .416, .001) and near(rat(.01), .401, .002) and near(rat(1e-4), (3e-4) ** .25, .01) and near((3e-4) ** .25, .132, .005)
      and near((1 / 3 - brentq(lambda z_: z_ * (1 - z_) ** 2 - 4 / 27 * (1 - 1e-6), 0, 1 / 3)), 2 / 3 * np.sqrt(1e-6 / 3), .001))
xs5 = brentq(lambda z_: z_ * (1 - z_) ** 2 - 2 / 27, 0, 1 / 3)
xu5 = brentq(lambda z_: z_ * (1 - z_) ** 2 - 2 / 27, 1 / 3, .999)
check("発展5 α/k = 2d³/27（限りの半分）では平衡点は x ≈ 0.090d（安定）と 0.67d（不安定）で、後ろの値はちょうど 2d/3 ", near(xu5, 2 / 3, 1e-9) and near(xs5, (2 - np.sqrt(3)) / 3, 1e-9) and near(xs5, .0893, .001))
check("発展5 そのときの ω/ω0 = √(1 − 2x/(d−x)) ≈ 0.90", near(np.sqrt((1 - 3 * xs5) / (1 - xs5)), .8966, .001))

# ── 総合1 ──────────────────────────────────────────
M, gm = 500., 4.0
check("総合1(1) c = 5.0 kg/m：v_t = 20 m/s、ずれは時間の目安 v_t/(2g) = m/(2cv_t) = 2.5 s で減る", near(np.sqrt(M * gm / 5), 20, 1e-12) and near(20 / 2 / gm, 2.5, 1e-12) and near(M / (2 * 5 * 20), 2.5, 1e-12))
z = run(lambda T, Y: [gm - 5 / M * Y[0] ** 2], [21.0], 6)
check("総合1(1) 21 m/s から始めた数値計算で、ずれは 2.5 s 後に 1/e（3%以内）", near(z.sol(2.5)[0] - 20, np.exp(-1), .03))
tl_, aa, v10 = .75, 2.0, 20.
V2 = v10 - aa * tp + aa * sp.Rational(3, 4) * (1 - sp.exp(-tp / sp.Rational(3, 4)))
check("総合1(2) v = v_c + aτ(1 − e^(−t/τ)) は v' = −(v − v_c)/τ、v(0) = 20 の解。v_c = 0 の t = 10 s で 1.5 m/s",
      zero(sp.diff(V2, tp) + (V2 - (v10 - aa * tp)) / sp.Rational(3, 4)) and near(V2.subs(tp, 0), 20, 1e-12) and near(V2.subs(tp, 10), 1.5, 1e-5))
check("総合1(2) そのあいだに降りる高さ ≈ 114 m", near(sp.integrate(V2, (tp, 0, 10)), 113.9, .001))
check("総合1(3) k = 8.0×10³ N/m：x_e = 0.25 m、ω0 = 4.0 rad/s、臨界減衰の b = 2mω0 = 4.0×10³ kg/s", near(M * gm / 8000, .25, 1e-12) and near(np.sqrt(8000 / M), 4, 1e-12) and near(2 * M * 4, 4000, 1e-12))
X4 = sp.Rational(1, 4) + (t / 2 - sp.Rational(1, 4)) * sp.exp(-4 * t)
check("総合1(4) x = 0.25 + (0.50t − 0.25)e^(−4t) は解で、いちばん縮むのは t = 0.75 s、0.256 m",
      zero(sp.expand(sp.diff(X4, t, 2) + 8 * sp.diff(X4, t) + 16 * X4 - 4)) and X4.subs(t, 0) == 0 and sp.diff(X4, t).subs(t, 0) == sp.Rational(3, 2) and zero(sp.diff(X4, t).subs(t, sp.Rational(3, 4))) and near(X4.subs(t, .75), .256, .001))
Nf = sp.lambdify(t, M * (gm - sp.diff(X4, t, 2)))
Tn = np.linspace(0, 6, 60001)
check("総合1(5) 地面が押す力 N = m(g − x'')：触れた瞬間 6.0×10³ N = 3mg、x'' = 8(t − 1)e^(−4t) で、x'' の最大は 2e^(−5) ≈ 0.013 m/s² < g なので、離れない",
      near(Nf(0.), 6000, 1e-9) and np.min(Nf(Tn)) > 0 and zero(sp.diff(X4, t, 2) - 8 * (t - 1) * sp.exp(-4 * t)) and near(np.max(4 - Nf(Tn) / M), 2 * np.exp(-5), 1e-6))
amp5 = np.hypot(.25, 1.5 / 4)
check("総合1(5) 抵抗がないと、いちばん縮むのは 0.70 m、x = 0 に戻ったとき上向き 1.5 m/s で離れ、0.28 m はね上がる", near(.25 + amp5, .70, .002) and near(amp5, .4507, .001) and near(1.5**2 / 2 / gm, .28, .005))
g6 = 2 * np.log(2) / 5.0
Q6 = 2 * np.pi * 2.0 / g6
check("総合1(6) 2.0 Hz、5.0 s で振れ幅が半分：γ ≈ 0.28 1/s、Q ≈ 45。3.2 cm が 0.10 cm になるのは 25 s 後", near(g6, .277, .002) and near(Q6, 45, .01) and near(3.2 / .10, 2**5, 1e-12) and near(5 * 5.0, 25, 1e-12))
rr = lambda w: 1 / np.hypot(1 - w**2, w / Q6)
check("総合1(7) ゆっくり押したときとの比：ω0/2 で 1.33、ω0 で 45、2ω0 で 0.33。共鳴を 1.0 s で通り抜けても、育つのは約 6 倍まで",
      near(rr(.5), 1.33, .003) and near(rr(1.), 45, .01) and near(rr(2.), .333, .001) and near(Q6 * (1 - np.exp(-g6 * 1.0 / 2)), 5.9, .01))

check("総合1(7) 抵抗を無視した上の見積もり ω0t/2 でも、1.0 s で約 6.3 倍（1.0 s は 2/γ ≈ 7.2 s より短い）", near(2 * np.pi * 2.0 * 1.0 / 2, 6.3, .003) and near(2 / g6, 7.2, .003))

# ── 総合2 ──────────────────────────────────────────
rho, S, MB = 1000., 1.0, 4000.
K2 = rho * S * G
w2 = np.sqrt(K2 / MB)
check("総合2(1) k = ρSg = 9.8×10³ N/m、m = 4.0×10³ kg：ω0 ≈ 1.57 rad/s、周期 ≈ 4.0 s（断面積 S の筒なら沈む深さ 4.0 m のときの √(g/d) と同じ）", near(K2, 9800, 1e-12) and near(w2, 1.565, .001) and near(2 * np.pi / w2, 4.0, .005) and near(np.sqrt(G / 4.0), w2, 1e-12))
b2 = MB * 2 * np.log(2) / 13.9
check("総合2(2) 振れ幅が 13.9 s で半分：γ ≈ 0.10 1/s、b ≈ 4.0×10² kg/s、Q ≈ 16", near(2 * np.log(2) / 13.9, .10, .003) and near(b2, 400, .003) and near(w2 / .10, 15.65, .001))
b2 = 400.
h = .10
P2 = lambda w, B: .5 * B * (w * K2 * h) ** 2 / ((K2 - MB * w**2) ** 2 + ((b2 + B) * w) ** 2)
check("総合2(4) 取り出す仕事率は、ω = ω0 で βF0²/(2(b+β)²)、β = b で最大 F0²/(8b) = 3.0×10² W（F0 = ρSgh = 980 N）",
      near(P2(w2, 150.), 150 * 980**2 / (2 * 550**2), 1e-9) and near(P2(w2, b2), 980**2 / 3200, 1e-9) and near(980**2 / 3200, 300, .001) and all(P2(w2, B) < P2(w2, b2) for B in (100, 300, 500, 1200)))
Bs = sp.symbols("B", positive=True)
bs = sp.symbols("b", positive=True)
check("総合2(4) β/(b+β)² を β で微分して0になるのは β = b", sp.solve(sp.diff(Bs / (bs + Bs) ** 2, Bs), Bs) == [bs])
check("総合2(4) そのときのブイの振れ幅 F0/((b+β)ω0) ≈ 0.78 m", near(980 / (800 * w2), .783, .001))
GG = .20
wa, wb_ = np.sqrt(w2**2 + GG**2 / 4) - GG / 2, np.sqrt(w2**2 + GG**2 / 4) + GG / 2
check("総合2(5) β = b の幅は (b+β)/m = 0.20 rad/s、半分以上取り出せる波の周期は 3.8〜4.3 s", near(P2(wa, b2) / P2(w2, b2), .5, 1e-9) and near(P2(wb_, b2) / P2(w2, b2), .5, 1e-9) and near(2 * np.pi / wb_, 3.77, .002) and near(2 * np.pi / wa, 4.28, .002))
check("総合2(5) β = 3b にすると、山の高さは 3/4（約 225 W）、幅は2倍の 0.40 rad/s、振れ幅は半分の 0.39 m", near(P2(w2, 1200) / P2(w2, 400), .75, 1e-9) and near(P2(w2, 1200), 225, .001) and near(1600 / MB, .40, 1e-12) and near(980 / (1600 * w2), .391, .002))
check("総合2(5) 山の高さ × 幅は β/(b+β) に比例：β = b で 1/2、3b で 3/4", zero(Bs / (2 * (bs + Bs) ** 2) * (bs + Bs) - Bs / (bs + Bs) / 2))
z = run(lambda T, Y: [Y[1], (K2 * (h * np.cos(w2 * T) - Y[0]) - 800 * Y[1]) / MB, 400 * Y[1] ** 2], [0, 0, 0], 60 * 2 * np.pi / w2, rtol=1e-7, atol=1e-9)
pe = 2 * np.pi / w2
check("総合2(4)(6) 運動方程式を数値で追った1周期の平均も 300 W、振れ幅 0.78 m、水面が最も高いときブイは中央を上向きに通る",
      near((z.sol(59 * pe)[2] - z.sol(49 * pe)[2]) / (10 * pe), 300.1, .002) and near(np.max(z.sol(np.linspace(58 * pe, 59 * pe, 2000))[0]), .783, .002) and abs(z.sol(58 * pe)[0]) < .005 and z.sol(58 * pe)[1] > 1.2)

F8 = K2 * .30
B8 = F8 / (w2 * 1.0) - b2
check("総合2(8) h = 0.30 m のとき、β = b のままなら振れ幅 2.3 m。1.0 m に抑えるには b + β ≈ 1.9×10³、β ≈ 1.5×10³ kg/s、そのとき ≈ 1.8 kW", near(F8 / (800 * w2), 2.35, .003) and near(B8 + b2, 1.88e3, .002) and near(B8, 1.48e3, .002) and near(B8 * (w2 * 1.0) ** 2 / 2, 1.81e3, .003))
check("総合2 波の力学から見た上限（深い水の波、波長 gT²/2π、点とみなしたブイ：波の流れ × 波長/2π）より小さい：h = 0.10 m で 300 W < 6.1×10² W、0.30 m で 1.8 kW < 5.5 kW",
      all((lambda J: J * G * 4.0**2 / (4 * np.pi**2))(rho * G**2 * (2 * hh) ** 2 * 4.0 / (32 * np.pi)) > pw for hh, pw in ((.10, 300), (.30, 1810))))

# ── 読み物（r03.md）の数値と図の式 ───────────────────────
T_ = lambda T0_, z_: 20 + (T0_ - 20) * .5 ** (z_ / 10)
check("読み物 図1.2：室温 20℃、差は 10 分ごとに半分（80 → 50 → 35℃、0 → 10 → 15℃）", [T_(80, z_) for z_ in (0, 10, 20)] == [80, 50, 35] and [T_(0, z_) for z_ in (0, 10, 20)] == [0, 10, 15])
check("読み物 第2章：半径 1 mm の雨つぶ ≈ 6.5 m/s、目安の時間 ≈ 0.67 s。抵抗がなければ 1000 m で 140 m/s", near(v2(1e-3), 6.5, .01) and near(v2(1e-3) / G, .67, .005) and near(np.sqrt(2 * G * 1000), 140, 1e-9))
check("読み物 第2章：1 − e^(−1) ≈ 63%、3τ で 95%。tanh 1 ≈ 0.76", near(1 - np.exp(-1), .63, .005) and near(1 - np.exp(-3), .95, .001) and near(np.tanh(1), .76, .003))
check("読み物 第2章：時刻に比例する力への速さ aτ(t − τ + τe^(−t/τ)) は、aτt を時間 τ 遅れて追う", zero(sp.diff(s - 1 + sp.exp(-s), s) + (s - 1 + sp.exp(-s)) - s))
check("読み物 第3章：長さ 1.0 m の振り子の周期 ≈ 2.0 s。逆さに立てると、傾きは約 0.32 s ごとに e 倍、100倍になるまで約 1.7 s", near(2 * np.pi / np.sqrt(G), 2.0, .005) and near(1 / np.sqrt(G), .32, .003) and near(np.log(200) / np.sqrt(G), 1.7, .005))
check("読み物 第5章：10回揺れて振れ幅が 1/e になるなら Q = 10π ≈ 31", near(np.exp(-(1 / 31.4159) / 2 * 2 * np.pi * 10), np.exp(-1), 1e-5) and near(10 * np.pi, 31, .015))
check("読み物 図6.1・6.2：1 − cos θ ≈ θ²/2（谷）、山の頂上 θ = π で U'' = −1。U = r^(−12) − 2r^(−6) は r = 1 で U = −1、U'' = 72",
      zero(sp.series(1 - sp.cos(x), x, 0, 3).removeO() - x**2 / 2) and sp.diff(1 - sp.cos(x), x, 2).subs(x, pi) == -1 and sp.diff(x**-12 - 2 * x**-6, x, 2).subs(x, 1) == 72 and sp.diff(x**-12 - 2 * x**-6, x).subs(x, 1) == 0)

print("すべて OK" if ok_all else "NG あり")
sys.exit(0 if ok_all else 1)
