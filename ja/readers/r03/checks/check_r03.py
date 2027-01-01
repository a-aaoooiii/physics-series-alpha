#!/usr/bin/env python3
"""読み物 第3巻「運動方程式を解く」の検算。本文の式と数値、たとえの中の数値、図の曲線のもとの式と図に書いた数を、
本文とは独立に SymPy と数値で確かめる。図の式は readers/r03/figs.typ と同じものをここに書き写している
（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r03/checks/check_r03.py   （各行が OK なら合格）"""
import math
import pathlib
import re

import numpy as np
import sympy as sp

t, s, x, y, lam = sp.symbols("t s x y lambda", real=True)
ok_all = True
G = 9.8


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


def near(a, b, tol):
    return abs(float(a) - float(b)) <= tol


HERE = pathlib.Path(__file__).resolve().parent.parent
FIGS = (HERE / "figs.typ").read_text()

# ── はじめに・おわりに ─────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", FIGS))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])

# ── 第1章：台車（2 kg、8 N/m。読み物 第2巻と同じ）と、冷めるお茶 ─────────────
m, k = 2, 8
w0 = math.sqrt(k / m)
check("第1章 台車：x = 1 m で力 −8 N、加速度 −4 m/s²", -k * 1 == -8 and -k * 1 / m == -4)


def step(p, v, dt):
    """加速度がそのあいだ変わらないとみなして dt だけ進める"""
    a = -k * p / m
    return p + v * dt + a * dt * dt / 2, v + a * dt


p1, v1 = step(1, 0, 0.1)
p2, v2 = step(p1, v1, 0.1)
check(f"第1章 0.1 s 後：速度 −0.4 m/s、位置 1 − 4 × 0.1²/2 = {p1:.3f} m、力 {-k * p1:.2f} N", near(v1, -0.4, 1e-12) and near(p1, 0.98, 1e-12) and near(-k * p1, -7.84, 1e-12))
check(f"第1章 0.2 s 後：速度 {v2:.3f} m/s（約 −0.79）、位置 {p2:.4f} m（約 0.92）", round(v2, 2) == -0.79 and round(p2, 2) == 0.92)
check(f"第1章 cos 0.4 = {math.cos(0.4):.4f} ≈ 0.92 で、少しずつ進めた値と合う", round(math.cos(0.4), 2) == 0.92)


def march(T, n):
    p, v = 1.0, 0.0
    for _ in range(n):
        p, v = step(p, v, T / n)
    return p


errs = [abs(march(2, n) - math.cos(4)) for n in (20, 40, 80, 160)]
check(f"第1章 刻みを細かくするほど、2 s 後の位置は cos 4 に近づく（ずれ {', '.join(f'{e:.4f}' for e in errs)}）", errs == sorted(errs, reverse=True) and errs[-1] < 0.02)
check(f"第1章 2 s 後：cos 4 = {math.cos(4):.4f} ≈ −0.65（反対側に 65 cm）。そのあいだに位置 0 を通りすぎる", round(math.cos(4), 2) == -0.65 and math.cos(2 * 0.5) > 0 > math.cos(2 * 1.0))
X = sp.cos(2 * t)
check("第1章 cos 2t は x'' = −4x を満たし、t = 0 で位置 1・速度 0", zero(sp.diff(X, t, 2) + 4 * X) and X.subs(t, 0) == 1 and sp.diff(X, t).subs(t, 0) == 0)
check("第1章 cos t は2回微分すると −1 倍で、x'' = −4x の解ではない", zero(sp.diff(sp.cos(t), t, 2) + sp.cos(t)) and not zero(sp.diff(sp.cos(t), t, 2) + 4 * sp.cos(t)))
A, B = sp.symbols("A B")
gen = A * sp.cos(2 * t) + B * sp.sin(2 * t)
check("第1章 A cos 2t + B sin 2t も解で、はじめの位置 A・速度 2B のどんな組にも合わせられる", zero(sp.diff(gen, t, 2) + 4 * gen) and gen.subs(t, 0) == A and sp.diff(gen, t).subs(t, 0) == 2 * B)
v0 = sp.Symbol("v0")
X12 = sp.cos(2 * t) + v0 / 2 * sp.sin(2 * t)
check("図1.3 cos 2t + (v0/2) sin 2t：位置 1 m、速度 v0、x'' = −4x。v0 = ±2 で振れ幅 √2 ≈ 1.41（縦軸の 1.5 より下）", X12.subs(t, 0) == 1 and sp.diff(X12, t).subs(t, 0) == v0 and zero(sp.diff(X12, t, 2) + 4 * X12) and math.sqrt(2) < 1.5)
check("副題 位置 1 m と速さ 2 m/s が同じでも、向きが逆（v0 = ±2）なら 1 s 後の位置が違う（要るのは速さではなく速度）", abs(float((X12.subs(v0, 2) - X12.subs(v0, -2)).subs(t, 1))) > 1)

T13 = lambda tt, T0: 20 + (T0 - 20) * 0.5 ** (tt / 10)
check("図1.4・第1章 お茶：80 → 50 → 35 ℃、差 60 → 30 → 15 ℃（10分ごとに半分）、20 ℃ は変わらない", [T13(q, 80) for q in (0, 10, 20)] == [80, 50, 35] and T13(33, 20) == 20)
kk = sp.log(2) / 10
Td = 20 + 60 * sp.exp(-kk * t)
check("図1.4 傾きの線 dT/dt = −(ln 2/10)(T − 20) に、解がそっている。80 ℃ より上で下り、20 ℃ で水平、0 ℃ で上り", zero(sp.diff(Td, t) + kk * (Td - 20)) and -math.log(2) / 10 * (80 - 20) < 0 and -math.log(2) / 10 * (0 - 20) > 0)
lg = [math.log(q) for q in (60, 30, 15)]
check(f"第1章 ln 60 = {lg[0]:.2f}、ln 30 = {lg[1]:.2f}、ln 15 = {lg[2]:.2f}。差は 0.69 ずつ", [round(q, 2) for q in lg] == [4.09, 3.40, 2.71] and all(round(lg[i] - lg[i + 1], 2) == 0.69 for i in (0, 1)))
yy = sp.Function("y")
check("第1章 変数分離：y' = f(t) g(y) の例 y' = −k y で ln y = −kt + C、つまり y = y0 e^(−kt)", sp.dsolve(sp.Eq(yy(t).diff(t), -3 * yy(t)), yy(t), ics={yy(0): 60}).rhs.equals(60 * sp.exp(-3 * t)))
check("第1章 g(y) = 0 の「変わらない解」：y = 0（室温ちょうど）は y' = −k y を満たす", sp.diff(sp.Integer(0), t) == -3 * 0)

# ── 第2章 ─────────────────────────────────────────
vfree = math.sqrt(2 * G * 1000)
check(f"第2章 抵抗がなければ 1000 m で √(2gh) = {vfree:.0f} m/s = 時速 {vfree * 3.6:.0f} km（500 km をこえる）", round(vfree) == 140 and vfree * 3.6 > 500)
check(f"第2章 140 m/s は、音の速さ（15 ℃ の空気で約 340 m/s）の {vfree / 340:.2f} 倍（4割）", round(vfree / 340, 1) == 0.4)
r = 1e-3
mass = 1e3 * 4 / 3 * math.pi * r**3
c2 = 0.8 * 1.2 * r * r
vt = math.sqrt(mass * G / c2)
check(f"第2章 半径 1 mm の雨つぶ：v_t = {vt:.2f} m/s（約 6.5）、時間の目安 v_t/g = {vt / G:.3f} s（約 0.67）", round(vt, 1) == 6.5 and round(vt / G, 2) == 0.67)
check(f"第2章 雨つぶは 2 s で tanh(2g/v_t) = {math.tanh(2 * G / vt):.4f}（99% をこえる）", math.tanh(2 * G / vt) > 0.99)
fall = vt**2 / G * math.log(math.cosh(2 * G / vt))
check(f"第2章 はじめの 2 s に落ちるのは {fall:.1f} m で、1000 m のほとんどは終端速度で落ちる", fall < 20)
mf, bf = 4.2e-12, 3.4e-9
check(f"第2章 霧のつぶ（半径 0.01 mm）：質量 {1e3 * 4 / 3 * math.pi * 1e-15:.2e} kg、v_t = {mf * G / bf * 100:.2f} cm/s（約 1.2）、τ = {mf / bf:.5f} s（約 0.0012）、1 m に {1 / (mf * G / bf):.0f} s（80秒ほど）",
      near(1e3 * 4 / 3 * math.pi * 1e-15, 4.2e-12, 2e-14) and round(mf * G / bf * 100, 1) == 1.2 and round(mf / bf, 4) == 0.0012 and 75 < 1 / (mf * G / bf) < 90)
check("第2章 v が v_t の半分なら加速度は g/2、差が4分の1なら g/4（m v' = mg − bv）", all(near(G * (1 - q), G * a, 1e-12) for q, a in ((0.5, 0.5), (0.75, 0.25))))
tau, vts, g_, m_, b_ = sp.symbols("tau v_t g m b", positive=True)
vlin = vts * (1 - sp.exp(-t / tau))
check("第2章 v = v_t(1 − e^(−t/τ)) は m v' = mg − bv（v_t = mg/b、τ = m/b）の解で、v(0) = 0", zero((m_ * sp.diff(vlin, t) - m_ * g_ + b_ * vlin).subs({vts: m_ * g_ / b_, tau: m_ / b_})) and vlin.subs(t, 0) == 0)
check("第2章 τ = m/b は v_t/g と同じ（v_t = mg/b）", zero((m_ * g_ / b_) / g_ - m_ / b_))
check(f"第2章 τ で {100 * (1 - math.exp(-1)):.0f}%、3τ で {100 * (1 - math.exp(-3)):.0f}%", round(100 * (1 - math.exp(-1))) == 63 and round(100 * (1 - math.exp(-3))) == 95)
vq = vts * sp.tanh(g_ * t / vts)
check("図2.2 速さの2乗に比例：v = v_t tanh(gt/v_t) は v' = g(1 − v²/v_t²) の解", zero((sp.diff(vq, t) - g_ * (1 - vq**2 / vts**2)).rewrite(sp.exp)))
check("図2.2 3本の曲線は t = 0 で同じ傾き（1）で、tanh s > 1 − e^(−s)、どちらも1をこえない", sp.diff(1 - sp.exp(-s), s).subs(s, 0) == 1 == sp.diff(sp.tanh(s), s).subs(s, 0) and all(1 > math.tanh(q) > 1 - math.exp(-q) for q in np.linspace(0.05, 4.2, 60)))
check("図2.1 抵抗力の矢印は重力の 0、0.6、1 倍で、速度の矢印も 0、0.6、1 倍（抵抗力が速さに比例する場合）", re.search(r"\(\(0\.0, .*\(0\.6, .*\(1\.0, ", FIGS) is not None)
# ボート
T5, V2 = 5, 2
dist = lambda va, vb: T5 * (va - vb)
check("第2章 ボート（τ = 5 s、2 m/s）：2 → 1 → 0.5 → 0.25 m/s のあいだに 5、2.5、1.25 m。合計は 10 m をこえない", [dist(2, 1), dist(1, .5), dist(.5, .25)] == [5, 2.5, 1.25] and T5 * V2 == 10 and near(T5 * math.log(2 / 1), T5 * math.log(1 / .5), 1e-12) and near(sum(5 / 2**i for i in range(50)), 10, 1e-9))
xb = sp.integrate(V2 * sp.exp(-s / 5), (s, 0, t))
check("第2章 進む距離 ∫v dt = v0 τ(1 − e^(−t/τ)) = τ(v0 − v)、行き先は 10 m", zero(xb - 5 * (2 - 2 * sp.exp(-t / 5))) and sp.limit(xb, t, sp.oo) == 10)
check("第2章 v = 2e^(−t/5) では、1 s あたりに減る速さ −v' が v/τ で、1 s あたりに進む距離は v（比はいつも τ = 5 s）", zero(-sp.diff(V2 * sp.exp(-t / 5), t) - V2 * sp.exp(-t / 5) / 5))
L = 5 / math.log(2)  # m/c：はじめの半分で 5 m になる値
xq = lambda va, vb: L * math.log(va / vb)
tq = lambda va, vb: L * (1 / vb - 1 / va)
check("第2章 速さの2乗に比例：半分になるたびに同じ 5 m ずつ、かかる時間は2倍ずつ", near(xq(2, 1), 5, 1e-9) and near(xq(1, .5), 5, 1e-9) and near(xq(.5, .25), 5, 1e-9) and near(tq(1, .5) / tq(2, 1), 2, 1e-9) and near(tq(.5, .25) / tq(1, .5), 2, 1e-9))
check("第2章 速さが半分になると、2乗に比例する抵抗力は4分の1。減らす分が半分なので、時間は 0.5/0.25 = 2倍", 0.5**2 == 0.25 and 0.5 / 0.25 == 2)
# 遅れて追いかける
V23 = sp.Rational(1, 10) * (t - 5 + 5 * sp.exp(-t / 5))
check("図2.3 v = 0.1(t − 5 + 5e^(−t/5)) は v' + v/5 = 0.1t/5（つり合いの速さ 0.1t）の解で、v(0) = 0", zero(sp.diff(V23, t) + V23 / 5 - sp.Rational(1, 10) * t / 5) and V23.subs(t, 0) == 0)
check(f"第2章 20 s 後：つり合いの速さ 2 m/s、実際 {float(V23.subs(t, 20)):.3f} m/s（約 1.5）＝ 5 s 前のつり合いの速さ 1.5 m/s", 0.1 * 20 == 2 and round(float(V23.subs(t, 20)), 1) == 1.5 and near(0.1 * 15, 1.5, 1e-12))
check("第2章 積分因子：(e^(t/τ) v)' = e^(t/τ)(v' + v/τ)", zero(sp.diff(sp.exp(t / tau) * sp.Function("v")(t), t) - sp.exp(t / tau) * (sp.Function("v")(t).diff(t) + sp.Function("v")(t) / tau)))
C = sp.Symbol("C")
vg = V23 + C * sp.exp(-t / 5)
check("第2章 名残 C e^(−t/τ) を足しても同じ式の解で、名残は消える", zero(sp.diff(vg, t) + vg / 5 - t / 50) and sp.limit(sp.exp(-t / 5), t, sp.oo) == 0)
amp1 = lambda wt: 1 / math.sqrt(1 + wt**2)
check("第2章 たとえの限界：周期的な力では、速く変わるほど速さの振れ幅が小さく、遅れが大きい", amp1(5) < amp1(1) < amp1(.1) and math.atan(5) > math.atan(1) > math.atan(.1))

# ── 第3章 ─────────────────────────────────────────
a_, w_, ph = sp.symbols("a omega phi", positive=True)
xs = a_ * sp.cos(w_ * t - ph)
check("第3章 a cos(ωt − φ) を2回微分すると −ω² 倍。−k/m 倍と比べて ω = √(k/m)", zero(sp.diff(xs, t, 2) + w_**2 * xs))
check(f"第3章 台車：ω = √(8/2) = 2 rad/s、周期 2π/2 = {math.pi:.2f} s（約 3.1）", w0 == 2 and round(2 * math.pi / w0, 1) == 3.1)
check("第3章 2 m 引いて離すと、位置も速度も加速度も、どの時刻でも2倍（周期は同じ）", zero(sp.diff(2 * X, t, 2) + 4 * 2 * X) and zero(sp.diff(2 * X, t) - 2 * sp.diff(X, t)))
check("第3章 エネルギー：端で 8 × 1²/2 = 4 J、真ん中の速さ 2 m/s で 2 × 2²/2 = 4 J、和はいつも 4 J", k * 1 / 2 == 4 == m * 2**2 / 2 and zero(m * sp.diff(X, t) ** 2 / 2 + k * X**2 / 2 - 4))
th = math.radians(50)
check("図3.1 影の高さ cos 50° は、右のグラフの点（t = φ + 50°）の高さと同じ。点は φ/ω で最大、周期は 2π/ω", near(math.cos((0.9 + th) - 0.9), math.cos(th), 1e-12) and 0.9 + 2 * math.pi < 7.4)
kap = math.sqrt(G / 1.0)
check(f"第3章 長さ 1 m の振り子の周期 {2 * math.pi / kap:.3f} s（約 2.0）", round(2 * math.pi / kap, 1) == 2.0)
check(f"第3章 逆さの振り子：1/κ = {1 / kap:.3f} s（約 0.32）、e ≈ 2.7、100倍になるまで {math.acosh(100) / kap:.2f} s（1.7 s ほど）", round(1 / kap, 2) == 0.32 and round(math.e, 1) == 2.7 and round(math.acosh(100) / kap, 1) == 1.7)
check("第3章 先が 1 mm ずれた 1 m の棒は 0.001 rad。100倍で 0.1 rad（10 cm）で、まだ sin θ ≈ θ が使える（ずれ 0.2%）", near(1e-3 * 100, 0.1, 1e-12) and abs(math.sin(.1) / .1 - 1) < 0.002)
ks = sp.Symbol("kappa", positive=True)
check("図3.2 左 cos(√(g/ℓ)t) は θ'' = −(g/ℓ)θ、右 cosh(√(g/ℓ)t) は θ'' = +(g/ℓ)θ の解（どちらも静かに離す）", zero(sp.diff(sp.cos(ks * t), t, 2) + ks**2 * sp.cos(ks * t)) and zero(sp.diff(sp.cosh(ks * t), t, 2) - ks**2 * sp.cosh(ks * t)) and sp.diff(sp.cosh(ks * t), t).subs(t, 0) == 0)
check("図3.2 右のグラフの右端 t = 1.7 s で、縦軸の 100 のすぐ上", 100 < math.cosh(kap * 1.7) < 106)
p_, q_ = sp.symbols("p q")
E = sp.exp(lam * t)
check("第3章 組み立て：e^(λt) を x'' + px' + qx に入れると (λ² + pλ + q)e^(λt)", zero(sp.diff(E, t, 2) + p_ * sp.diff(E, t) + q_ * E - (lam**2 + p_ * lam + q_) * E))
check("第3章 x'' = 4x → λ² = 4 → λ = ±2。x'' = −4x → λ² = −4 に実数の解はない", set(sp.solve(lam**2 - 4, lam)) == {2, -2} and sp.solve(lam**2 + 4, lam) == [])
C1, C2 = sp.symbols("C1 C2")
xx = C1 * sp.exp(2 * t) + C2 * sp.exp(-2 * t)
check("第3章 重ね合わせ C1 e^(2t) + C2 e^(−2t) は解。積 e^(2t)·e^(−2t) = 1 は x'' = 4x の解ではない", zero(sp.diff(xx, t, 2) - 4 * xx) and 0 - 4 * 1 != 0)
check("第3章 時刻だけの項がある式（第2章のボート v' + v/5 = t/50）では、解を2つ足すと右辺が2倍になり、解ではない", zero(sp.diff(2 * V23, t) + 2 * V23 / 5 - 2 * t / 50))
check("第3章 静かに離すと C1 = C2 = 1/2（0ではない）。C1 = 0 になるのは速度が −2 × 位置のときだけ", sp.solve([C1 + C2 - 1, 2 * C1 - 2 * C2], [C1, C2]) == {C1: sp.Rational(1, 2), C2: sp.Rational(1, 2)} and sp.solve([C1 + C2 - 1, 2 * C1 - 2 * C2 + 2], [C1, C2])[C1] == 0)

# ── 第4章 ─────────────────────────────────────────
z = sp.exp(-2 * sp.I * t)
check("第4章 e^(−2it) = cos 2t − i sin 2t。実部は台車の動き、実部も虚部も x'' = −4x の解", zero(sp.re(z.rewrite(sp.cos)) - sp.cos(2 * t)) and zero(sp.im(z.rewrite(sp.cos)) + sp.sin(2 * t)) and zero(sp.diff(z, t, 2) + 4 * z))
check("第4章 時計回り：角は t とともに −2t に減り、長さは1のまま", near(np.angle(np.exp(-2j * 0.1)), -0.2, 1e-12) and near(abs(np.exp(-2j * 0.7)), 1, 1e-12))
Ac = 1.7 * np.exp(1j * 0.6)
check("第4章 Re[A e^(−iωt)]（A = a e^(iφ)）= a cos(ωt − φ)。反時計回りの Re[Ā e^(iωt)] も同じ影", all(near((Ac * np.exp(-2j * q)).real, 1.7 * math.cos(2 * q - .6), 1e-12) and near((Ac.conjugate() * np.exp(2j * q)).real, 1.7 * math.cos(2 * q - .6), 1e-12) for q in (0, .3, 1.1, 2.9)))
check("第4章 微分は −iω をかけること。−i は時計回りに 90°", zero(sp.diff(sp.exp(-sp.I * w_ * t), t) + sp.I * w_ * sp.exp(-sp.I * w_ * t)) and near(np.degrees(np.angle(-1j)), -90, 1e-9))
z3 = np.exp(-2j * 0.3)
V3, A3 = -2j * z3, (-2j) ** 2 * z3
check(f"図4.1 長さ 1、2、4。t = 0.3 s の影は 位置 {z3.real:.2f}、速度 {V3.real:.2f}、加速度 {A3.real:.2f} で、cos 2t とその微分に一致", near(abs(V3), 2, 1e-12) and near(abs(A3), 4, 1e-12) and near(V3.real, -2 * math.sin(.6), 1e-12) and near(A3.real, -4 * math.cos(.6), 1e-12) and near((A3 / z3).real, -4, 1e-12))
check("第4章 3 cos 2t + 4 sin 2t の矢印は 3 + 4i、長さ 5（4 sin 2t の矢印は 4i で直角）", abs(3 + 4j) == 5 and all(near(3 * math.cos(2 * q) + 4 * math.sin(2 * q), ((3 + 4j) * np.exp(-2j * q)).real, 1e-12) for q in (.2, 1.3, 2.7)))
check("第4章 たとえの限界：矢印のままかけると違う（(Re z)² = cos² ωt と Re(z²) = cos 2ωt）", not near(math.cos(.6) ** 2, (z3 * z3).real, 1e-3))
g0 = 0.4
roots = np.roots([1, g0, 4])
w1 = math.sqrt(4 - g0**2 / 4)
check(f"第4章 λ² + 0.4λ + 4 = 0 の解は −0.2 ± {w1:.3f}i（約 1.99）", all(near(q.real, -0.2, 1e-12) and near(abs(q.imag), w1, 1e-9) for q in roots) and round(w1, 2) == 1.99)
gs, wss = sp.symbols("gamma omega_0", positive=True)
w1s = sp.sqrt(wss**2 - gs**2 / 4)
xd = sp.exp(-gs * t / 2) * sp.cos(w1s * t - ph)
check("第4章 a e^(−γt/2) cos(ω1 t − φ) は x'' + γx' + ω0² x = 0 の解（ω1 = √(ω0² − γ²/4)）", zero(sp.diff(xd, t, 2) + gs * sp.diff(xd, t) + wss**2 * xd))
check(f"第4章 振れ幅は 5 s で e^(−1) = {math.exp(-g0 / 2 * 5):.3f} 倍、エネルギーは 2.5 s で {math.exp(-g0 * 2.5):.3f} 倍（約 0.37）", round(math.exp(-g0 / 2 * 5), 2) == 0.37 == round(math.exp(-g0 * 2.5), 2))
check("第4章 抵抗があると角振動数は少し小さい：1.99 < 2", w1 < 2)
# 図4.4
lam43 = lambda g: np.roots([1, g, 4])
check("図4.4 λ の場所：γ = 1 で −0.5 ± 1.94i、γ = 4 で −2（重解）、γ = 10 で −0.417 と −9.583", near(lam43(1)[0].real, -.5, 1e-9) and near(abs(lam43(1)[0].imag), math.sqrt(3.75), 1e-9) and np.allclose(lam43(4), -2, atol=1e-6) and np.allclose(sorted(lam43(10)), [-5 - math.sqrt(21), -5 + math.sqrt(21)]))
check("第4章 γ を大きくすると、2つの λ は左へ動き、実軸に近づく（γ < 2ω0）。γ > 2ω0 では右の λ が 0 に近づく", all(lam43(a)[0].real > lam43(b)[0].real and abs(lam43(a)[0].imag) > abs(lam43(b)[0].imag) for a, b in ((.5, 1), (1, 2), (2, 3.5))) and max(lam43(5)) < max(lam43(10)) < max(lam43(40)) < 0)


def damp(g, tt):
    """x(0) = 1、x'(0) = 0 の解を、数値積分（ルンゲ・クッタ）で求める"""
    n = 4000
    h = tt / n
    f = lambda q: np.array([q[1], -g * q[1] - 4 * q[0]])
    q = np.array([1.0, 0.0])
    for _ in range(n):
        k1 = f(q); k2 = f(q + h / 2 * k1); k3 = f(q + h / 2 * k2); k4 = f(q + h * k3)
        q = q + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
    return q[0]


Lp, Lm = -5 + math.sqrt(21), -5 - math.sqrt(21)
Xa = lambda tt: math.exp(-tt / 2) * (math.cos(math.sqrt(3.75) * tt) + 1 / (2 * math.sqrt(3.75)) * math.sin(math.sqrt(3.75) * tt))
Xb = lambda tt: (1 + 2 * tt) * math.exp(-2 * tt)
Xc = lambda tt: (Lm * math.exp(Lp * tt) - Lp * math.exp(Lm * tt)) / (Lm - Lp)
check(f"図4.4 3つの曲線は数値解と一致。2 s 後：臨界減衰 {100 * Xb(2):.1f} cm（9 cm）、過減衰 {100 * Xc(2):.1f} cm（45 cm）", all(near(f(q), damp(g, q), 1e-8) for f, g in ((Xa, 1), (Xb, 4), (Xc, 10)) for q in (1, 2, 4.5)) and round(100 * Xb(2)) == 9 and round(100 * Xc(2)) == 45)
check("第4章 揺れずに戻る動きの中で臨界減衰がいちばん速い（γ = 4 と 5、6、10、20 を 0.5〜5 s で比べる）。γ < 4 は0をこえて行き過ぎる", all(damp(4, q) < damp(g, q) for g in (5, 6, 10, 20) for q in (.5, 1, 2, 5)) and min(damp(3.0, q) for q in np.linspace(.5, 5, 40)) < 0)
check(f"第4章 過減衰の戻る速さ {-Lp:.3f} 1/s は、ばねの力と抵抗力のつり合い k/b = 8/20 = 0.4 1/s に近い", k / (m * 10) == 0.4 and near(-Lp, 0.4, 0.02))

# ── 第5章 ─────────────────────────────────────────
F0 = 0.8
f0 = F0 / m
amp = lambda w, g: f0 / math.sqrt((4 - w * w) ** 2 + (g * w) ** 2)
lag = lambda w, g: math.degrees(math.atan2(g * w, 4 - w * w))


def steady(w, g):
    """押し続けて時間がたったときの振れ幅を、運動方程式の数値積分から求める"""
    n = 24000
    T = 80 + 2 * math.pi / w
    h = T / n
    f = lambda tt, q: np.array([q[1], -g * q[1] - 4 * q[0] + f0 * math.cos(w * tt)])
    q, best = np.array([0.0, 0.0]), 0
    for i in range(n):
        tt = i * h
        k1 = f(tt, q); k2 = f(tt + h / 2, q + h / 2 * k1); k3 = f(tt + h / 2, q + h / 2 * k2); k4 = f(tt + h, q + h * k3)
        q = q + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        if tt > 80:
            best = max(best, abs(q[0]))
    return best


check(f"第5章 数値積分の振れ幅：ω = 2 で {100 * steady(2, .4):.1f} cm、ω = 1 で {100 * steady(1, .4):.1f} cm（図5.2 の式と一致）", near(steady(2, .4), amp(2, .4), 1e-4) and near(steady(1, .4), amp(1, .4), 1e-4))
check(f"第5章 ゆっくり押す：0.8/8 = 0.1 m（10 cm）。ω = ω0：{100 * amp(2, .4):.0f} cm で5倍", near(F0 / k, .1, 1e-12) and near(amp(1e-6, .4), .1, 1e-9) and near(amp(2, .4), .5, 1e-12))
check("第5章 ω = ω0 では抵抗力 bv = 押す力：b = mγ = 2 × 0.4 = 0.8 kg/s、速さの振れ幅 0.8/0.8 = 1 m/s、位置の振れ幅 1/2 = 0.5 m", near(m * .4, .8, 1e-12) and near(F0 / (m * .4), 1, 1e-12) and near(2 * amp(2, .4), 1, 1e-12))
check(f"第5章 遅れ：ゆっくりで {lag(.01, .4):.1f}°、ω0 でちょうど 90°、とても速いと {lag(40, .4):.1f}°（力と逆）で振れ幅 {100 * amp(40, .4):.2f} cm", lag(.01, .4) < .1 and near(lag(2, .4), 90, 1e-9) and lag(40, .4) > 179 and amp(40, .4) < .001)
check("第5章 速度は位置より 90° 先：ω = ω0 では遅れ 90° と打ち消し合って、力と同じタイミング", near((-2j * (f0 / (4 - 4 - 1j * .4 * 2))).imag, 0, 1e-12) and (-2j * (f0 / (-1j * .8))).real > 0)
wpk = math.sqrt(4 - .4**2 / 2)
ws = np.linspace(.5, 4, 35001)
check(f"図5.2 振れ幅の山は ω0 より少し低い {wpk:.3f} rad/s、高さ {100 * amp(wpk, .4):.1f} cm（縦軸の 54 cm より下）。γ = 1 では ω0 で 20 cm", near(ws[np.argmax([amp(q, .4) for q in ws])], wpk, 2e-4) and wpk < 2 and 100 * amp(wpk, .4) < 54 and near(amp(2, 1), .2, 1e-12))
check(f"図5.2 両端では γ によらない：ω = 0.2 で {100 * amp(.2, .4):.2f} と {100 * amp(.2, 1):.2f} cm、ω = 4.3 で {100 * amp(4.3, .4):.2f} と {100 * amp(4.3, 1):.2f} cm", near(amp(.2, .4) / amp(.2, 1), 1, .01) and near(amp(4.3, .4) / amp(4.3, 1), 1, .06))
th_ = np.linspace(0, 2 * np.pi, 20001)[:-1]
check("図5.1 そろっているとき cos² ≥ 0、90° ずれると −cos·sin の平均は0（入れる分と取り返す分が同じ）", min(np.cos(th_) ** 2) >= 0 and abs(np.mean(-np.cos(th_) * np.sin(th_))) < 1e-9)
check("第5章 ω = ω0 で、入る仕事率の平均 F0 v/2 = 奪われる仕事率の平均 b v²/2 = 0.4 W", near(.5 * F0 * 1, .4, 1e-12) and near(.5 * (m * .4) * 1**2, .4, 1e-12))
check(f"第5章 ゆっくり（ω = 0.05）押すと、位置の遅れは {lag(.05, .4):.2f}° で力とほぼそろい、仕事率の平均は ω0 のときの {(.05 * amp(.05, .4)) ** 2:.5f} 倍（ほとんど0）。速度は {.05 * amp(.05, .4):.3f} m/s で、図5.1 の右では大きくして描いている", lag(.05, .4) < 1 and 0 < (.05 * amp(.05, .4)) ** 2 < 1e-3 and .05 * amp(.05, .4) < .01)
P = lambda w: (.4 * w) ** 2 / ((4 - w * w) ** 2 + (.4 * w) ** 2)
wm, wp = math.sqrt(4 + .04) - .2, math.sqrt(4 + .04) + .2
check(f"図5.3 仕事率の平均は ω0 で最大1、半分になるのは {wm:.2f} と {wp:.2f} rad/s（およそ 1.8 と 2.2）、幅はちょうど γ = 0.4", near(P(2), 1, 1e-12) and near(P(wm), .5, 1e-12) and near(P(wp), .5, 1e-12) and near(wp - wm, .4, 1e-12) and round(wm, 1) == 1.8 and round(wp, 1) == 2.2)
check("図5.3 右：エネルギーは 1/γ = 2.5 s で e^(−1) ≈ 0.37 倍", near(1 / .4, 2.5, 1e-12) and round(math.exp(-1), 2) == .37)
check(f"第5章 覚えている時間 2/γ = 5 s。その間に 1 rad たまる外れ方は γ/2 = 0.2 rad/s で、半分の高さの外れ方（{2 - wm:.3f}、{wp - 2:.3f}）とほぼ同じ", 2 / .4 == 5 and near(1 / 5, .2, 1e-12) and near(2 - wm, .2, .011) and near(wp - 2, .2, .011))
check("第5章 台車の Q = 2/0.4 = 5 は、ω0 で押したときとゆっくり押したときの振れ幅の比と同じ", near(2 / .4, amp(2, .4) / .1, 1e-9))
check("第5章 抵抗が強い（γ = 2ω0 = 4）と、ω = ω0 で押しても、ゆっくり押したときの半分しか揺れない（大きく揺れるのは抵抗が弱いとき）", near(amp(2, 4) / .1, .5, 1e-9))
Qs = 10 * math.pi
check(f"第5章 10回揺れて振れ幅が 1/e のブランコ：Q = 10π = {Qs:.1f}（約31）", near(math.exp(-(1 / Qs) / 2 * 2 * math.pi * 10), math.exp(-1), 1e-12) and round(Qs) == 31)
Qf = 2 * math.pi * 440 / .1
check(f"第5章 おんさ 440 Hz・10 s：Q = {Qf:.0f}（約2万8千）、共鳴の幅 {.1 / (2 * math.pi):.4f} Hz（0.016）", round(Qf, -3) == 28000 and round(.1 / (2 * math.pi), 3) == .016)
wf, df = 2 * math.pi * 440, 2 * math.pi * .1
Pf = (.1 * (wf + df)) ** 2 / ((wf**2 - (wf + df) ** 2) ** 2 + (.1 * (wf + df)) ** 2)
check(f"第5章 0.1 Hz 外れると、仕事率の平均は最大の {100 * Pf:.1f}%（ほとんど応えない）", Pf < .01)

# ── 第6章 ─────────────────────────────────────────
U = sp.Function("U")
x0 = sp.Symbol("x0")
ut = 1 - sp.cos(x)
check("図6.1 振り子 1 − cos θ：谷 θ = 0 で傾き0・曲がり方 +1、山 θ = π で傾き0・曲がり方 −1。底の放物線は θ²/2", sp.diff(ut, x).subs(x, 0) == 0 == sp.diff(ut, x).subs(x, sp.pi) and sp.diff(ut, x, 2).subs(x, 0) == 1 and sp.diff(ut, x, 2).subs(x, sp.pi) == -1 and sp.series(ut, x, 0, 3).removeO() == x**2 / 2)
rr = sp.Symbol("r", positive=True)
ua = rr**-12 - 2 * rr**-6
check("図6.1 2つの原子 r^(−12) − 2r^(−6)：r = 1 が谷（傾き0、U = −1）、曲がり方 72 なので放物線は −1 + 36(r − 1)²", sp.diff(ua, rr).subs(rr, 1) == 0 and ua.subs(rr, 1) == -1 and sp.diff(ua, rr, 2).subs(rr, 1) == 72)
xi, rho, S, d = sp.symbols("xi rho S d", positive=True)
check("第6章 板：沈み ξ で浮力は ρSgξ 増え、U = ρSgξ²/2（放物線そのもの）。ω = √(ρSg/(ρSd)) = √(g/d)", zero(sp.diff(rho * S * g_ * xi**2 / 2, xi) - rho * S * g_ * xi) and zero(sp.sqrt(rho * S * g_ / (rho * S * d)) - sp.sqrt(g_ / d)))
Tb = 2 * math.pi * math.sqrt(.10 / G)
check(f"第6章 10 cm 沈んだ板の周期 {Tb:.3f} s（約 0.63）は、長さ 10 cm の振り子の小さな揺れの周期と同じ式", round(Tb, 2) == .63)
gs8, l8 = sp.symbols("g8 l8", positive=True)
check("第6章 振り子（質量で割った U）：円にそった長さ s なら √U'' = √(g/ℓ)。角 θ のまま2回微分すると √(gℓ) になって合わない", zero(sp.sqrt(sp.diff(gs8 * l8 * (1 - sp.cos(x / l8)), x, 2).subs(x, 0)) - sp.sqrt(gs8 / l8)) and not zero(sp.sqrt(sp.diff(gs8 * l8 * (1 - sp.cos(x)), x, 2).subs(x, 0)) - sp.sqrt(gs8 / l8)))
check("第6章 台車：U = 8x²/2 の曲がり方は8で、√(8/2) = 2 rad/s", sp.diff(k * x**2 / 2, x, 2) == 8 and math.sqrt(8 / m) == 2)
check(f"第6章 θ = 0.1：1 − cos = {1 - math.cos(.1):.6f}、放物線 0.005、違い {100 * (.005 / (1 - math.cos(.1)) - 1):.2f}%（0.1% より小さい）", round(1 - math.cos(.1), 6) == .004996 and .005 / (1 - math.cos(.1)) - 1 < .001)
check(f"第6章 θ = 1：1 − cos = {1 - math.cos(1):.3f}（0.46）と 0.5、違い {100 * (1 - (1 - math.cos(1)) / .5):.0f}%（1割近く）", round(1 - math.cos(1), 2) == .46 and .07 < 1 - (1 - math.cos(1)) / .5 < .1)
check(f"第6章 0.1 rad = {math.degrees(.1):.1f}°、1 rad = {math.degrees(1):.1f}°", round(math.degrees(.1)) == 6 and round(math.degrees(1)) == 57)


def agm(a, b):
    for _ in range(30):
        a, b = (a + b) / 2, math.sqrt(a * b)
    return a


rT = 1 / agm(1, math.cos(.5))
check(f"第6章 1 rad まで振る振り子の周期は、小さな揺れの {rT:.4f} 倍（約7%のびる）", round(rT, 3) == 1.066 and round(100 * (rT - 1)) == 7)
check("第6章 放物線 θ²/2 は 1 − cos θ より上（谷のほうがなだらか）", all(q * q / 2 > 1 - math.cos(q) for q in np.linspace(.05, 3, 40)))
u4 = x**4
check("第6章 平らにつぶれた谷の例 U = x⁴：底で傾きも曲がり方も0", sp.diff(u4, x).subs(x, 0) == 0 == sp.diff(u4, x, 2).subs(x, 0))


step, phasor = FIGS.split("#let fig12 =")[-1].split("#let fig42 =")
phasor, wells = phasor.split("#let fig62 =")
check("図1.2 列と単位、更新の順序", all(w in step for w in
      ("時刻（s）", "位置（m）", "速度（m/s）", "3.7 * j", "(1.0, 0.0, 0.1)", "let a = -4*x",
       "x += v*h + a*h*h/2", "v += a*h", "digits: 4", "digits: 3")))
pos, vel = 1, 0
for j, (px, pv) in enumerate([(1, 0), (.98, -.4), (.9204, -.792)]):
    check(f"図1.2 {j/10} 秒後の位置と速度", round(pos, 4)==px and round(vel, 3)==pv)
    pos, vel = pos + vel/10 - pos/50, vel - 0.4*pos
check("図4.2 位相・長さ・表示", all(w in phasor for w in
      ("[初め]", "-90deg", "[周期の4分の1の後]", "p(3, 0)", "p(3, 4)", "[$3$]", "[$4$]", "[$5$]")))
for angle, end in [(0, 3+4j), (-math.pi/2, 4-3j)]:
    a, b = np.exp(1j*angle)*np.array([3,4j])
    check(f"図4.2 回転角 {angle:.2f} での頂点、直角と合成振幅", abs((a+b)-end)<1e-10 and
          abs((a.conjugate()*b).real)<1e-10 and near(.55*abs(a+b), 2.75, 1e-10))
check("図6.2 谷と山の表示と力の座標", all(w in wells for w in
      ("[谷底　安定]", "[山頂　不安定]", "[平衡点]", "0.4*x*x - 0.65", "u+x - 0.8*s*x", "(-1.15, 1.15)")))
for sign in [1,-1]:
    pot = 1.27 + sign*(0.4*x**2-.65)
    for dx in [-1.15,1.15]:
        force = -float(pot.diff(x).subs(x,dx))
        check(f"図6.2 符号{sign}・ずれ{dx}の力の終点", near(dx+force, dx*(1-.8*sign), 1e-10)
              and (force*dx<0)==(sign==1) and abs(dx+force)<2.2)
check("第5・6章 Q値・音の幅・浮く板", round(10*math.pi)==31 and round(.1/(2*math.pi),3)==.016
      and round(2*math.pi/math.sqrt(98),2)==.63)
print("すべて OK" if ok_all else "NG があります")
raise SystemExit(0 if ok_all else 1)
