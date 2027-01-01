#!/usr/bin/env python3
"""読み物第23巻「電磁波Ⅰ」の検算。本文の式と数値、図の曲線のもとの式と図に書いた数を、SymPy と数値で確かめる。
図の式は readers/r23/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r23/checks/check_r23.py   （各行が OK なら合格）"""
import math
import pathlib
import re
import sys

import sympy as sp

HERE = pathlib.Path(__file__).resolve().parent.parent
ok_all = True
c0 = 2.99792458e8
c3 = 3.00e8
eps0, mu0 = 8.8541878e-12, 1.25663706e-6
e_, m_ = 1.602177e-19, 9.10938e-31
PI = math.pi


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(a, b, rel=0.005):
    return abs(float(a) - float(b)) <= rel * abs(float(b))


def eq(a, b):
    return sp.simplify(sp.expand(a - b)) == 0


FIGS = (HERE / "figs.typ").read_text()
TXT = {f.stem: f.read_text() for f in HERE.glob("*.typ")}


def has(stem, *parts):
    return all(p in TXT[stem] for p in parts)


# ── はじめに・おわりに ───────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", FIGS))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])

# ── 第1章 ─────────────────────────────────────────
check("第1章太陽の光は 8 分あまり（1.5e11 m ÷ c ≈ 500 s = 8.3 分）", 8 < 1.496e11 / c0 / 60 < 9)
z, t, v, E, B, mu, ep, k, w, w0, g, cc, r, n_ = sp.symbols("z t v E B mu epsilon k omega omega_0 gamma c r n", positive=True)
# 目印の枠：1周の合計 = 磁束の増える割合（枠の高さ・奥行きは 1 m）
check("第1章縦の枠：E·1 = B·v·1 から E = vB", eq(sp.solve(sp.Eq(E * 1, B * v * 1), E)[0], v * B))
sol = sp.solve([sp.Eq(E, v * B), sp.Eq(B, mu * ep * v * E)], [B, v], dict=True)
check("第1章 2つの条件が両立する速さは v = 1/√(μ₀ε₀) だけ（E は消える）", len(sol) == 1 and eq(sol[0][v], 1 / sp.sqrt(mu * ep)))
# 段の形でなくても：f(z − vt) の電場と磁場が、2つの微分の形の法則を満たす（E は上 x、B は手前 y）
f = sp.Function("f")
Ex = f(z - v * t)
By = Ex / v
check("第1章ファラデー ∂B_y/∂t = −∂E_x/∂z を、B = E/v が満たす", eq(sp.diff(By, t).doit(), -sp.diff(Ex, z).doit()))
u = sp.symbols("u")
res = -sp.diff(By, z) - mu * ep * sp.diff(Ex, t)
res = sp.simplify(res.doit().subs(v, 1 / sp.sqrt(mu * ep)).doit())
check("第1章アンペール-マクスウェル −∂B_y/∂z = μ₀ε₀∂E_x/∂t は v = 1/√(μ₀ε₀) で成り立つ（形 f によらない）", res == 0)
check("第1章向き：x（上）× y（手前）= z（右）で、右手系", tuple(sp.Matrix([1, 0, 0]).cross(sp.Matrix([0, 1, 0]))) == (0, 0, 1))
me = mu0 * eps0
check("第1章 μ₀ε₀ ≈ 1.11e-17 s²/m²", near(me, 1.11e-17, 0.003))
check("第1章 v = 1.0e8：要る磁場 3.0e-6 T、できる磁場 3.3e-7 T（9分の1ほど）", near(300 / 1e8, 3.0e-6) and near(me * 1e8 * 300, 3.3e-7, 0.02) and near((300 / 1e8) / (me * 1e8 * 300), 9, 0.01))
check("第1章 v = 6.0e8：要る磁場 5.0e-7 T、できる磁場 2.0e-6 T", near(300 / 6e8, 5.0e-7) and near(me * 6e8 * 300, 2.0e-6))
check("第1章 v = 3.0e8：どちらも 1.0e-6 T", near(300 / 3e8, 1.0e-6) and near(me * 3e8 * 300, 1.0e-6))
check("第1章 1/√(μ₀ε₀) = 3.00e8 m/s", near(1 / math.sqrt(me), 3.00e8, 0.001))
B12a = lambda x: 3 / x
B12b = lambda x: 3 * x / 2.99792458**2
check("図1.2 曲線の式は E/v と μ₀ε₀vE（10⁻⁶ T、10⁸ m/s の目盛り）", all(near(B12a(x), 300 / (x * 1e8) * 1e6, 1e-9) and near(B12b(x), me * x * 1e8 * 300 * 1e6, 1e-6) for x in (1, 2, 4, 6)))
check("図1.2 交点は 2.998（1 か所）、足りない v = 1、余る v = 6", near(B12a(2.99792458), B12b(2.99792458), 1e-12) and B12a(1) > B12b(1) and B12a(6) < B12b(6))
X, Y, Z = sp.symbols("x y z", real=True)
Ev = [sp.Function(q)(X, Y, Z, t) for q in ("Ex", "Ey", "Ez")]


def rot(F):
    return [sp.diff(F[2], Y) - sp.diff(F[1], Z), sp.diff(F[0], Z) - sp.diff(F[2], X), sp.diff(F[1], X) - sp.diff(F[0], Y)]


div = sum(sp.diff(Ev[i], q) for i, q in enumerate((X, Y, Z)))
lap = [sum(sp.diff(F, q, 2) for q in (X, Y, Z)) for F in Ev]
RR = rot(rot(Ev))
check("第1章 rot rot E = ∇(div E) − ∇²E（div E = 0 なら −∇²E）", all(sp.simplify(RR[i] - (sp.diff(div, q) - lap[i])) == 0 for i, q in enumerate((X, Y, Z))))
check("第1章 FM 80 MHz の波長 3.8 m（3.75 m）、8000 万回", near(c3 / 80e6, 3.75, 1e-9) and round(c3 / 80e6, 1) == 3.8 and 80e6 == 8000e4)
check("第1章緑の光 530 nm は 5.7e14 Hz（570 兆回）、1 mm の 2000 分の1（500 nm）より少し長い", near(c3 / 530e-9, 5.7e14, 0.01) and 500 < 530 < 600)
# 図1.3：平面波が真空中を右へ進む場合。図の横座標から距離を読む。
pulse = FIGS.split("#let fig13 =")[1].split("#let fig14 =")[0]
dx13 = float(re.search(r"let dx = ([\d.]+)", pulse)[1])
dt13 = float(re.search(r"\[([\d.]+) ns 後\]", pulse)[1]) * 1e-9
ds13 = float(re.search(r"\[([\d.]+) m\]", pulse)[1])
check("図1.3 真空では 10 ns で約 3 m 進む",
      near(299792458 * dt13, ds13, 0.001) and "10 ns で約 3 m" in TXT["ch1"])
for mode in ("段", "滑らかな山"):
    def height13(x, shift):
        z = abs(x - shift)
        if mode == "段":
            return 0.94 if z <= 1 else 0
        return 0.47 * (1 + math.cos(math.pi * z / 2)) if z <= 2 else 0
    check(f"図1.3 {mode}の高さと形を保って同じ距離だけ進む",
          dx13 > 4 and "for x in (0, dx)" in pulse and "circle((x, y + 0.94)" in pulse
          and height13(dx13, dx13) == 0.94
          and all(abs(height13(j / 20, 0) - height13(j / 20 + dx13, dx13)) < 1e-12
                  for j in range(-45, 46)))

check("図1.4 目に見える光の帯 10^−6.42 = 380 nm、10^−6.11 = 776 nm（およそ 780 nm）", near(10**-6.42, 380e-9, 0.01) and near(10**-6.11, 780e-9, 0.01))

# ── 第2章 ─────────────────────────────────────────
check("第2章 1000 V/m の光の磁場は 3.3e-6 T、地球の磁場（4.6e-5 T）の 10 分の1より小さい", near(1000 / c0, 3.3e-6, 0.012) and 1000 / c0 < 4.6e-5 / 10)
a, b, de = sp.symbols("a b delta", positive=True)
# 前後に揺れる電場は、湧き出しをもつ
check("第2章進む向きに揺れる電場 E_z = cos(kz − ωt) は、湧き出し ∂E_z/∂z が 0 でない", sp.simplify(sp.diff(sp.cos(k * z - w * t), z)) != 0)
kh, Eh = sp.Matrix([0, 0, 1]), sp.Matrix([E, 0, 0])
check("第2章 B = k̂ × E/c：電場 x・進む向き z なら磁場は y、大きさ E/c", tuple(kh.cross(Eh) / cc) == (0, E / cc, 0))
# 定在波（行き x̂ cos(kz − ωt)、帰り −x̂ cos(kz + ωt)）
E1, E2 = sp.cos(k * z - w * t), -sp.cos(k * z + w * t)
B1, B2 = E1, -E2      # c を掛けた磁場。逆向きの波では向きが逆
check("図2.2 行きと帰りの和：E = 2 sin kz sin ωt、cB = 2 cos kz cos ωt（4分の1周期ずれ）", eq(sp.expand_trig(E1 + E2), sp.expand_trig(2 * sp.sin(k * z) * sp.sin(w * t))) and eq(sp.expand_trig(B1 + B2), sp.expand_trig(2 * sp.cos(k * z) * sp.cos(w * t))))
check("図2.2 kz = π/4 では E と cB の振幅が同じ", eq(sp.sin(sp.pi / 4), sp.cos(sp.pi / 4)))
check("第2章縦が δ 遅れ：z = 0 で cos(−ωt + δ) = cos(ωt − δ)", eq(sp.cos(-w * t + de), sp.cos(w * t - de)))
q8 = math.cos(PI / 4), math.cos(PI / 4 - PI / 2)
check("第2章 8分の1周期後：横も縦も 0.71、長さは 1（0.71² × 2 = 1.008 の平方根で約 1）", near(q8[0], 0.71, 0.005) and near(q8[1], 0.71, 0.005) and near(math.sqrt(2 * 0.71**2), 1, 0.005))
check("図2.3 円：どの時刻でも長さ 1", all(abs(math.hypot(math.cos(s), math.cos(s - PI / 2)) - 1) < 1e-12 for s in [i * PI / 6 for i in range(12)]))
check("図2.3 楕円（6分の1周期 = π/3）：半径 √1.5 = 1.22 と √0.5 = 0.71", near(max(math.hypot(math.cos(s / 500), math.cos(s / 500 - PI / 3)) for s in range(3142)), math.sqrt(1.5), 1e-4) and near(min(math.hypot(math.cos(s / 500), math.cos(s / 500 - PI / 3)) for s in range(3142)), math.sqrt(0.5), 1e-4))
check("第2章半周期ずれると、縦 = −横で逆に傾いた直線。4分の3周期ずれると、逆回りの円", all(abs(math.cos(s - PI) + math.cos(s)) < 1e-12 and abs(math.hypot(math.cos(s), math.cos(s - 1.5 * PI)) - 1) < 1e-12 for s in [i * PI / 6 for i in range(12)]))
check("第2章・図2.4 振幅 1 → 0.71 → 0.5、明るさは4分の1", near(math.cos(PI / 4), 0.71, 0.005) and near(math.cos(PI / 4) ** 2, 0.5, 1e-9) and near(0.5**2, 1 / 4, 1e-9))
check("図2.4 はさまないとき cos 90° = 0", abs(math.cos(PI / 2)) < 1e-12)

# ── 第3章 ─────────────────────────────────────────
B0 = 1000 / c0
check("第3章 1000 V/m：電場 4.4e-6 J/m³、磁場 4.4e-6 J/m³（半分ずつ）", near(eps0 * 1e6 / 2, 4.4e-6, 0.01) and near(B0**2 / 2 / mu0, 4.4e-6, 0.01) and near(eps0 * 1e6 / 2, B0**2 / 2 / mu0, 1e-5))
check("第3章 1秒の光の柱の長さ 3.0e8 m", near(c0, 3.0e8, 0.001))
check("第3章揺れの2乗の平均は最大の半分", eq(sp.integrate(sp.cos(t) ** 2, (t, 0, 2 * sp.pi)) / (2 * sp.pi), sp.Rational(1, 2)))
check("第3章強度 c ε₀ E₀²/2 = 1.3e3 W/m²（日光 1.36e3 に近い）", near(c0 * eps0 * 1e6 / 2, 1.3e3, 0.025) and near(c0 * eps0 * 1e6 / 2, 1.36e3, 0.03))
check("第3章振幅 2 倍で強度 4 倍、0.5 倍で4分の1", 2**2 == 4 and 0.5**2 == 0.25)
# 電子にはたらく磁場からの力の向き：q v × B
q, W_ = sp.symbols("q W", positive=True)
F1 = -q * sp.Matrix([-W_, 0, 0]).cross(sp.Matrix([0, B, 0]))   # 電場 +x、磁場 +y、電子の速度 −x
F2 = -q * sp.Matrix([W_, 0, 0]).cross(sp.Matrix([0, -B, 0]))   # 半周期あと
check("図3.1 磁場からの力は、どちらの瞬間も +z（光の進む向き）で大きさ e w B", tuple(F1) == (0, 0, q * W_ * B) and tuple(F2) == (0, 0, q * W_ * B))
check("第3章前へ押す力 e w B = （仕事 e E w）÷ c（B = E/c）", eq((q * W_ * B).subs(B, E / cc), q * E * W_ / cc))
check("第3章はね返る面：p − (−p) = 2p", eq(sp.Symbol("p") - (-sp.Symbol("p")), 2 * sp.Symbol("p")))
Pr = 2 * 1.36e3 / c3
check("第3章はね返す面の放射圧 9.1e-6 Pa、大気の圧力の 100 億分の1くらい", near(Pr, 9.1e-6, 0.005) and 0.5e-10 < Pr / 1.013e5 < 1.5e-10)
check("第3章 20 m 四方で 400 m²、力 3.6e-3 N、0.37 g の重さ", 20 * 20 == 400 and near(400 * Pr, 3.6e-3, 0.01) and near(400 * Pr / 9.8 * 1e3, 0.37, 0.005))
check("第3章 300 kg で 1.2e-5 m/s²、1年で約 380 m/s", near(400 * Pr / 300, 1.2e-5, 0.01) and near(400 * Pr / 300 * 3.156e7, 380, 0.01))

# ── 第4章 ─────────────────────────────────────────
check("第4章水の中の速さは真空のおよそ4分の3", near(1 / 1.33, 0.75, 0.01))
check("第4章水：2.26e8 m/s、589 nm は 443 nm", near(c3 / 1.33, 2.26e8, 0.003) and near(589 / 1.33, 443, 0.001))
check("第4章 443 nm は青紫（目に見える光の短いほう 380〜450 nm の中）", 380 < 589 / 1.33 < 450)
check("第4章 cos θ + 0.1 cos(θ − 90°)：山の遅れ 5.7°（約 6°）、高さ 1.005", near(math.degrees(math.atan(0.1)), 6, 0.05) and near(math.hypot(1, 0.1), 1.005, 1e-4))
# 広い層の電子が、もとの波と同じタイミングで出す波 e^{ikr}/r を、層全体で足す（ρdρ/r = dr。遠くはゆっくり弱める）。e^{−iωt} の約束では、偏角が正なら遅れ
layer = sum(math.exp(-0.01 * s * 0.005) * complex(math.cos(s * 0.005), math.sin(s * 0.005)) for s in range(200000)) * 0.005
check(f"第4章薄い層の電子の波を全部足すと、もとの波より {math.degrees(math.atan2(layer.imag, layer.real)):.0f}° 遅れる（4分の1周期）", near(math.degrees(math.atan2(layer.imag, layer.real)), 90, 0.01))
th = sp.symbols("theta", real=True)
A42 = sp.Rational(35, 100)
check("図4.2 cos θ + 0.35 sin θ = √(1 + 0.35²) cos(θ − 19.3°)", eq(sp.expand_trig(sp.sqrt(1 + A42**2) * sp.cos(th - sp.atan(A42))), sp.cos(th) + A42 * sp.sin(th)) and near(math.degrees(math.atan(0.35)), 19.3, 0.002))
check("図4.1 波長は 1.8 と 1.2（n = 1.5）。境目で電場がつながる（どちらも頂上）", near(1.8 / 1.5, 1.2, 1e-12))
check("第4章 √80 = 8.9、測った 1.33 の 6 倍以上", near(math.sqrt(80), 8.9, 0.006) and math.sqrt(80) / 1.33 > 6)
check("第4章ダイヤモンド：√5.7 = 2.4（比誘電率 5.7）、屈折率 2.42", near(math.sqrt(5.7), 2.4, 0.01) and near(2.42, 2.4, 0.01))
check("第4章 ε₀ を ε_r ε₀ に取りかえると、速さは c/√ε_r", eq(1 / sp.sqrt(mu * r * ep), 1 / sp.sqrt(mu * ep) / sp.sqrt(r)))

# ── 第5章 ─────────────────────────────────────────
amp = lambda x: 1 / (1 - x * x)
check("第5章 ω₀ の半分で 1.33、0.9 倍で 5.3、3 倍で −1/8", near(amp(0.5), 1.33, 0.003) and near(amp(0.9), 5.3, 0.01) and near(amp(3), -1 / 8, 1e-12))
xs = sp.symbols("A", complex=True)
lag = lambda x, G=0.1: math.degrees(math.atan2(G * x, 1 - x * x))
amg = lambda x, G=0.1: 1 / math.hypot(1 - x * x, G * x)
check("図5.1 γ = 0.1ω₀：遅れ 1.2°・90°・177.9°、大きさ 1.04・10・0.125 倍", near(lag(0.2), 1.2, 0.01) and near(lag(1), 90, 1e-9) and near(lag(3), 177.9, 0.001) and near(amg(0.2), 1.04, 0.003) and near(amg(1), 10, 1e-9) and near(amg(3), 0.125, 0.002))
x0 = sp.symbols("x0", positive=True)
ph = sp.symbols("phi", real=True)
power = sp.integrate(sp.cos(t) * sp.diff(sp.cos(t - ph), t), (t, 0, 2 * sp.pi)) / (2 * sp.pi)
check("第5章仕事の平均は sin φ に比例：遅れ 90° で最大、0° と 180° で 0", eq(sp.simplify(power), sp.sin(ph) / 2))
check("第5章遅れ 90° のとき、速度は力と同じタイミング（−sin(t − π/2) = cos t）", eq(sp.diff(sp.cos(t - sp.pi / 2), t), sp.cos(t)))
CC = (1.5**2 - 1) * (1 / 100**2 - 1 / 589**2)
gl = lambda L: math.sqrt(1 + CC / (1 / 100**2 - 1 / L**2))
check("第5章ガラスの模型 n(700) = 1.496、n(400) = 1.515（n(589) = 1.50、共鳴 100 nm）", near(gl(700), 1.496, 0.0004) and near(gl(400), 1.515, 0.0004) and near(gl(589), 1.5, 1e-9))
chi = lambda x: 1 / (-x - 1j)          # ω₀ − ω − iγ/2 を γ/2 で割ったもの（x = (ω − ω₀)/(γ/2)）
check("図5.2 曲線 −x/(x² + 1) と 1/(x² + 1) は、共鳴の近くの χ の実部と虚部", all(abs(chi(x).real - (-x / (x * x + 1))) < 1e-12 and abs(chi(x).imag - 1 / (x * x + 1)) < 1e-12 for x in (-5, -1, 0, 0.5, 2)))
check("第5章複素誘電率 1 + χ の平方根の、実部 − 1 が屈折率の曲線、虚部が吸収の曲線（χ が小さいとき、どちらも χ の半分）", all(abs((1 + 1e-4 * chi(x)) ** 0.5 - 1 - 0.5e-4 * chi(x)) < 1e-8 for x in (-5, -1, 0, 0.5, 2)))
wp2 = sp.symbols("W2", positive=True)
fn = wp2 / (2 * (w0**2 - w**2))
check("第5章 n − 1 の式：ω とともに増える（微分が ωp²ω/(ω₀² − ω²)² > 0）、ω > ω₀ で負", eq(sp.diff(fn, w), wp2 * w / (w0**2 - w**2) ** 2) and fn.subs({w0: 1, w: 2, wp2: 1}) < 0)
check("第5章 1.33² = 1.77", near(1.33**2, 1.77, 0.002))
check("第5章光の電場は1秒に 10^15 回ほど向きを変える（550 nm で 2f = 1.1e15）", 0.7e15 < 2 * c3 / 550e-9 < 1.6e15)
check("図5.3 目に見える光は1秒に 3.8e14〜7.9e14 回", near(c3 / 780e-9, 3.8e14, 0.02) and near(c3 / 380e-9, 7.9e14, 0.002))

# ── 第6章 ─────────────────────────────────────────
check("第6章山の速さ 20/10 = 2.0、21/11 = 約 1.9 m/s", 20 / 10 == 2 and near(21 / 11, 1.9, 0.01))
xx = sp.symbols("xx")
check("第6章 1秒後に足並みがそろうのは x = 1 m（10x − 20 = 11x − 21）", sp.solve(sp.Eq(10 * xx - 20, 11 * xx - 21), xx) == [1] and (21 - 20) / (11 - 10) == 1)
nw = sp.Function("n")(w)
check("第6章 dk/dω = (n + ω dn/dω)/c（k = nω/c）", eq(sp.diff(nw * w / cc, w), (nw + w * sp.diff(nw, w)) / cc))


def ng(L, h=0.01):
    return gl(L) - L * (gl(L + h) - gl(L - h)) / (2 * h)


check("第6章 589 nm：山 2.00e8、かたまり 1.97e8 m/s、1.6% 遅い", near(c3 / gl(589), 2.00e8, 1e-6) and near(c3 / ng(589), 1.97e8, 0.002) and near(1 - gl(589) / ng(589), 0.016, 0.02))
check("第6章光ファイバー 100 km：0.49 ms（n_g = 1.462）、山の速さ（n = 1.444）では 6 μs 短い", near(1e5 * 1.462 / c3, 0.49e-3, 0.006) and near(1e5 * (1.462 - 1.444) / c3, 6e-6, 1e-6))
check("第6章光ファイバーの n = 1.444、n_g = 1.462 が本文にある（ガラスの模型の速さなら 0.51 ms・8 μs で、別の値になる）", has("ch6", "$n = 1.444$", '$n_"g" = 1.462$') and near(1e5 * ng(589) / c3, 0.51e-3, 0.01) and near(1e5 * (ng(589) - gl(589)) / c3, 8e-6, 0.05))
dt = (ng(450) - ng(650)) / c3 * 1e9
check(f"第6章 1 m で青（450 nm）は赤（650 nm）より 0.12 ns 遅れる（{dt:.3f} ns）、1秒 100 億個なら間隔 0.10 ns", near(dt, 0.12, 0.04) and dt > 0.10 and near(1 / 100e8 * 1e9, 0.10, 1e-9))
check("図6.1 かたまりは 3.0、同じ山は 3.6 進む。赤い点は、かたまりの形の上", near(5.0 - 2.0, 3.0) and near(5.6 - 2.0, 3.6) and "k * 5.6" in FIGS and "circle((5.6, 0.7 * calc.exp(-calc.pow(0.6 / 0.9, 2)))" in FIGS)
check("図6.2 遅れは距離に比例（途中 0.55、出口 1.1）", "panel(4.2, 0.55," in FIGS and "panel(8.4, 1.1," in FIGS and near(1.1 / 2, 0.55, 1e-12))
# 本文の数が、確かめた数のまま書かれているか
check("本文の数：第1章", has("ch1", "$1.11 times 10^(-17)$~s²/m²", "$3.3 times 10^(-7)$~T", "約 3.8 m", "$5.7 times 10^14$"))
check("本文の数：第2・3章", has("ch2", "$3.3 times 10^(-6)$~T", "約 0.71") and has("ch3", "$4.4 times 10^(-6)$~J", "$9.1 times 10^(-6)$~Pa", "$3.6 times 10^(-3)$~N", "0.37 g", "約 380 m/s"))
check("本文の数：第4・5章", has("ch4", "約 443 nm", "1.005", "約 8.9") and has("ch5", "約 1.33", "約 5.3", "約8分の1", "1.496", "1.515", "約 1.77"))
check("本文の数：第6章", has("ch6", "$1.97 times 10^8$~m/s", "約 0.49 ms", "約 6 μs", "約 0.12 ns", "0.10 ns"))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
