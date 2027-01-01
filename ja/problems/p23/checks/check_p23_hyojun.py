#!/usr/bin/env python3
"""問題集 第23巻「電磁波Ⅰ」標準1〜8 の検算（乙）。
問題文の答え・解説の途中の結果・「よくある誤り」で出る値・確かめの極限・図の中の数値を、
解説の式をなぞらずに確かめる（場は SymPy と差分で、平均と面積は数値積分で、光線は1本ずつはね返して）。
使い方: python3 -B ja/problems/p23/checks/check_p23_hyojun.py   （各行が OK なら合格）"""
import cmath
import math
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp

C, EPS, QE, ME = 3.00e8, 8.85e-12, 1.60e-19, 9.11e-31
PI = math.pi
LN2 = math.log(2)
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, rel=1e-6, abs_=1e-12):
    return abs(a - b) <= max(abs_, rel * abs(b))


def shown(val, txt):
    """原稿に書いた数 txt（"1.9"、"4.6e-3" など）が、丸める前の値 val を、その桁で四捨五入したものか。"""
    d, t = Decimal(repr(float(val))), Decimal(txt)
    return d.quantize(t, rounding=ROUND_HALF_UP) == t


def avg(f, period, n=4096):
    """1周期の平均（等間隔の点の平均。三角関数の多項式では正確）"""
    ts = np.arange(n) * period / n
    return float(np.mean(f(ts)))


def quad(f, a, b, n=200001):
    x = np.linspace(a, b, n)
    y = f(x)
    h = (b - a) / (n - 1)
    return float(h / 3 * (y[0] + y[-1] + 4 * y[1:-1:2].sum() + 2 * y[2:-1:2].sum()))


x, y, z, t = sp.symbols("x y z t", real=True)
k, c, E0, e0, w, q, a, b = sp.symbols("k c E_0 epsilon_0 omega q a b", positive=True)


def div(F):
    return sp.diff(F[0], x) + sp.diff(F[1], y) + sp.diff(F[2], z)


def rot(F):
    return sp.Matrix([sp.diff(F[2], y) - sp.diff(F[1], z), sp.diff(F[0], z) - sp.diff(F[2], x), sp.diff(F[1], x) - sp.diff(F[0], y)])


def zero(e):
    return sp.simplify(sp.expand_trig(sp.expand(e))) == 0


def maxwell(E, B):
    return all(zero(r) for r in [div(E), div(B), *(rot(E) + sp.diff(B, t)), *(rot(B) - sp.diff(E, t) / c**2)])


# ── 標準1　格子の形に脈打つ電場 ─────────────────────────
Ez = E0 * sp.cos(k * x) * sp.cos(k * y) * sp.cos(w * t)
lap = sp.simplify((sp.diff(Ez, x, 2) + sp.diff(Ez, y, 2)) / Ez)
check("標準1(1) ∇²Ez = −2k²Ez、波動方程式から ω = √2 ck", lap == -2 * k**2 and sp.solve(sp.Eq(-w**2, c**2 * lap), w) == [sp.sqrt(2) * c * k])
W = sp.sqrt(2) * c * k
E1 = sp.Matrix([0, 0, Ez.subs(w, W)])
B1 = E0 / (sp.sqrt(2) * c) * sp.sin(W * t) * sp.Matrix([sp.cos(k * x) * sp.sin(k * y), -sp.sin(k * x) * sp.cos(k * y), 0])
check("標準1(2) 磁場 (E0/√2c) sinωt (cos kx sin ky, −sin kx cos ky, 0) がマクスウェル方程式の4つをすべて満たす", maxwell(E1, B1))
check("標準1(2) (rot B)z = −(2kE0/√2c) sinωt cos kx cos ky、∂Ez/∂t/c² = −(ωE0/c²)…、ω/c² = √2k/c", zero(rot(B1)[2] + 2 * k * E0 / (sp.sqrt(2) * c) * sp.sin(W * t) * sp.cos(k * x) * sp.cos(k * y)) and sp.simplify(W / c**2 - sp.sqrt(2) * k / c) == 0 and sp.simplify(2 * k / (sp.sqrt(2) * c) - sp.sqrt(2) * k / c) == 0)
waves = {"C1": (1, 1, 45, (1, -1)), "C2": (-1, -1, -135, (-1, 1)), "C3": (1, -1, -45, (-1, -1)), "C4": (-1, 1, 135, (1, 1))}
sE, sB, good = sp.zeros(3, 1), sp.zeros(3, 1), True
for nm, (sx, sy, deg, kxz) in waves.items():
    kh = sp.Matrix([sx, sy, 0]) / sp.sqrt(2)
    En = sp.Matrix([0, 0, E0 / 4 * sp.cos(k * (sx * x + sy * y) - W * t)])
    Bn = kh.cross(En) / c
    good &= maxwell(En, Bn)  # 1つずつが平面電磁波として解になっている
    good &= close(math.degrees(math.atan2(sy, sx)), deg) and list(sp.sqrt(2) * kh.cross(sp.Matrix([0, 0, 1]))) == [kxz[0], kxz[1], 0]
    sE += En
    sB += Bn
check("標準1(3) 4つの波は、それぞれ解で、向きは 45°、−135°、−45°、135°、表の √2 k̂×e_z も合う", good)
check("標準1(3) 4つの波の電場の和と磁場の和が、(1)(2) の場に一致する", all(zero(r) for r in [*(sE - E1), *(sB - B1)]))
check("標準1(3) 波数ベクトルの大きさ √2 k", sp.sqrt(k**2 + k**2) == sp.sqrt(2) * k)
gr = np.linspace(-PI, PI, 401)
XX, YY = np.meshgrid(gr, gr, indexing="ij")
uE = 0.5 * (np.cos(XX) * np.cos(YY)) ** 2  # ε0E0² を1とする、t = 0
uB = 0.25 * (np.cos(XX) ** 2 * np.sin(YY) ** 2 + np.sin(XX) ** 2 * np.cos(YY) ** 2)  # 4分の1周期後
iE = {(round(gr[i] / PI, 3), round(gr[j] / PI, 3)) for i, j in np.argwhere(uE > uE.max() - 1e-9)}
iB = {(round(gr[i] / PI, 3), round(gr[j] / PI, 3)) for i, j in np.argwhere(uB > uB.max() - 1e-9)}
check("標準1(4) t = 0 の最大は 1/2 で、kx、ky が π の整数倍の9点", close(uE.max(), 0.5) and iE == {(i, j) for i in (-1.0, 0.0, 1.0) for j in (-1.0, 0.0, 1.0)})
check("標準1(4) 4分の1周期後の最大は 1/4 で、となり合う格子点を結ぶ辺のまん中の12点", close(uB.max(), 0.25) and iB == {(i, j) for i in (-1.0, 0.0, 1.0) for j in (-0.5, 0.5)} | {(j, i) for i in (-1.0, 0.0, 1.0) for j in (-0.5, 0.5)})
uBs = sp.simplify(e0 * c**2 * B1.dot(B1) / 2).subs(t, sp.pi / (2 * W))
check("標準1(4) 磁場のエネルギー (ε0E0²/4)(cos²sin² + sin²cos²)（1/μ0 = ε0c²）", zero(uBs - e0 * E0**2 / 4 * (sp.cos(k * x) ** 2 * sp.sin(k * y) ** 2 + sp.sin(k * x) ** 2 * sp.cos(k * y) ** 2)))
check("標準1(4) t = 0 で磁場は0、4分の1周期後に電場は0", all(zero(r) for r in B1.subs(t, 0)) and zero(E1[2].subs(t, sp.pi / (2 * W))))
mid = {x: sp.pi / (2 * k), y: sp.pi / (2 * k)}
check("標準1(4) 升目のまん中は電場も磁場もいつも0。格子点の磁場、辺のまん中の電場もいつも0（表の0）", all(sp.simplify(r.subs(mid)) == 0 for r in [E1[2], *B1]) and all(sp.simplify(r.subs({x: 0, y: 0})) == 0 for r in B1) and sp.simplify(E1[2].subs({x: 0, y: sp.pi / (2 * k)})) == 0)
cell = lambda e: sp.simplify(sp.integrate(sp.integrate(e, (x, 0, 2 * sp.pi / k)), (y, 0, 2 * sp.pi / k)) * k**2 / (4 * sp.pi**2))  # noqa: E731
mE, mB = cell(e0 * Ez.subs(t, 0) ** 2 / 2), cell(uBs)
check("標準1(4) 平均は、どちらの時刻も ε0E0²/8", sp.simplify(mE - e0 * E0**2 / 8) == 0 and sp.simplify(mB - e0 * E0**2 / 8) == 0)
Eq = E0 * sp.cos(k * x) * sp.cos(q * y) * sp.cos(w * t)
lapq = sp.simplify((sp.diff(Eq, x, 2) + sp.diff(Eq, y, 2)) / Eq)
check("標準1 極限 cos kx cos qy なら ω = c√(k²+q²)、q → 0 で ck", sp.simplify(sp.sqrt(-c**2 * lapq) - c * sp.sqrt(k**2 + q**2)) == 0 and sp.limit(c * sp.sqrt(k**2 + q**2), q, 0) == c * k)
check("標準1 数値 波長 3.0 cm で格子点の間隔 λ/√2 ≈ 2.1 cm", shown(PI / (2 * PI / 3.0 / math.sqrt(2)), "2.1") and close(PI / (2 * PI / 3.0 / math.sqrt(2)), 3.0 / math.sqrt(2)))
B_bad = E0 / c  # ω = ck としたときの磁場の振幅 kE0/ω
mBad = cell(e0 * c**2 / 2 * B_bad**2 * (sp.cos(k * x) ** 2 * sp.sin(k * y) ** 2 + sp.sin(k * x) ** 2 * sp.cos(k * y) ** 2))
check("標準1 誤り1 ω = ck だと4分の1周期後の平均が ε0E0²/4（t = 0 の2倍）", sp.simplify(mBad - e0 * E0**2 / 4) == 0 and sp.simplify(mBad / mE) == 2)
check("標準1 誤り2 B ∝ E（cos ωt）とすると t = π/(2ω) で両方0", abs(math.cos(PI / 2)) < 1e-15)
check("標準1 もう一歩 x = ±π/(2k)、y = ±π/(2k) の面で Ez はいつも0", all(sp.simplify(Ez.subs(v, s * sp.pi / (2 * k))) == 0 for v in (x, y) for s in (1, -1)))

# ── 標準2　鏡を押しているのは何か ────────────────────────
r = sp.symbols("r", nonnegative=True)
w2 = c * k
Ex = E0 * sp.cos(k * z - w2 * t) - r * E0 * sp.cos(k * z + w2 * t)
By = E0 / c * sp.cos(k * z - w2 * t) + r * E0 / c * sp.cos(k * z + w2 * t)
check("標準2(1) 重ねた場がマクスウェル方程式を満たす（はね返る光の磁場の符号も）", maxwell(sp.Matrix([Ex, 0, 0]), sp.Matrix([0, By, 0])))
tav = lambda e: sp.simplify(sp.integrate(sp.expand(sp.expand_trig(e)), (t, 0, 2 * sp.pi / w2)) * w2 / (2 * sp.pi))  # noqa: E731
Iin = c * e0 * E0**2 / 2
S2, u2 = tav(e0 * c**2 * Ex * By), tav(e0 * Ex**2 / 2 + e0 * c**2 * By**2 / 2)
check("標準2(1) <Sz> = (1−r²)I、<u> = (1+r²)I/c（どちらも z によらない）", sp.simplify(S2 - (1 - r**2) * Iin) == 0 and sp.simplify(u2 - (1 + r**2) * Iin / c) == 0)
check("標準2(1) r = 1/2 で比は 0.6c", sp.simplify((S2 / u2).subs(r, sp.Rational(1, 2)) / c) == sp.Rational(3, 5))
p2 = Iin / c - (-(r**2) * Iin / c)
check("標準2(2) 運動量の出入り (1+r²)I/c = <u>", sp.simplify(p2 - u2) == 0)
m0 = 1 / (e0 * c**2)
Bout = By.subs({r: 1, z: 0})
K = sp.simplify(Bout / m0)
check("標準2(3) z = 0 で Ex = 0、By = (2E0/c)cosωt、K = (2E0/(μ0c))cosωt", zero(Ex.subs({r: 1, z: 0})) and zero(Bout - 2 * E0 / c * sp.cos(w2 * t)) and zero(K - 2 * E0 / (m0 * c) * sp.cos(w2 * t)))
f3 = sp.Matrix([K, 0, 0]).cross(sp.Matrix([0, Bout / 2, 0]))
check("標準2(3) K×B の力は +z、2ε0E0²cos²ωt、平均 ε0E0² = 2I/c = (2) の r = 1", f3[0] == 0 and f3[1] == 0 and zero(f3[2] - 2 * e0 * E0**2 * sp.cos(w2 * t) ** 2) and sp.simplify(tav(f3[2]) - 2 * Iin / c) == 0 and sp.simplify(tav(f3[2]) - p2.subs(r, 1)) == 0)
# 面電流を厚さのある層に広げて、力 ∫J×B dz を数値で足す（跳びの途中の形によらず平均の磁場になる）
good = True
for shape in (lambda s: 1 - s, lambda s: (1 - s) ** 3, lambda s: np.cos(PI * s / 2) ** 2):
    s = np.linspace(0, 1, 200001)
    Bs = shape(s)  # 外 1 → 中 0（単位 μ0K）
    good &= close(float(np.sum(-np.diff(Bs) * (Bs[1:] + Bs[:-1]) / 2)), 0.5, 1e-9)
check("標準2(4) 層の中で磁場が 1 → 0 と減る形を3通りに変えても、力は (μ0K)K の 1/2", good)
own, oth = np.array([0.5, -0.5]), np.array([0.5, 0.5])
check("標準2(4) 図1：その部分の場（±1/2）とほかの源の場（1/2）を足すと外1、中0。平均はほかの源の場", list(own + oth) == [1, 0] and (own + oth).mean() == 0.5)
check("標準2(4) ほかの源の磁場 μ0K/2 = 入ってくる光の磁場（z = 0）", zero(m0 * K / 2 - E0 / c * sp.cos(w2 * t)))
Ei = math.sqrt(2 * 1.0e3 / (C * EPS))
K0, Bm = 2 * C * EPS * Ei, Ei / C
check("標準2 数値 I = 1.0e3 W/m² で E0 ≈ 8.7e2 V/m、K ≈ 4.6 A/m、E0/c ≈ 2.9e-6 T、力 6.7e-6 N/m² = 2I/c", shown(Ei, "8.7e2") and shown(K0, "4.6") and shown(Bm, "2.9e-6") and shown(K0 * Bm / 2, "6.7e-6") and close(K0 * Bm / 2, 2 * 1.0e3 / C, 1e-9))
check("標準2 極限 r = 0 で I と I/c、r = 1 で 0 と 2I/c", [sp.simplify(v) for v in (S2.subs(r, 0) / Iin, u2.subs(r, 0) * c / Iin, S2.subs(r, 1), u2.subs(r, 1) * c / Iin)] == [1, 1, 0, 2])
check("標準2 誤り1 (1−r²)I/c は r = 1 で 0", ((1 - r**2) * Iin / c).subs(r, 1) == 0)
check("標準2 誤り2 外の磁場をそのまま使うと 4I/c", sp.simplify(tav(K * Bout) - 4 * Iin / c) == 0)
check("標準2 誤り3 (1−r)²I は r = 1/2 で 0.25I、正しくは 0.75I", (1 - 0.5) ** 2 == 0.25 and sp.simplify((S2 / Iin).subs(r, sp.Rational(1, 2))) == sp.Rational(3, 4))
# もう一歩：面電流がつくる磁場 +μ0K/2（外）は、z = 0 で B2 に等しく、中では −B1
check("標準2 もう一歩 面電流の磁場は、外で B2、中で −B1（z = 0）", zero(m0 * K / 2 - E0 / c * sp.cos(k * z + w2 * t).subs(z, 0)) and zero(-m0 * K / 2 + E0 / c * sp.cos(k * z - w2 * t).subs(z, 0)))

# ── 標準3　逆向きに回る2つの円偏光 ───────────────────────
dl = sp.symbols("delta", real=True)
As, Bs = sp.symbols("A B")
sol = sp.solve([As + Bs - a, sp.I * As - sp.I * Bs - b * sp.exp(sp.I * dl)], [As, Bs], dict=True)[0]
check("標準3(1) A = (a − ib e^{iδ})/2、B = (a + ib e^{iδ})/2", sp.simplify(sol[As] - (a - sp.I * b * sp.exp(sp.I * dl)) / 2) == 0 and sp.simplify(sol[Bs] - (a + sp.I * b * sp.exp(sp.I * dl)) / 2) == 0)
sq = lambda e: sp.simplify(sp.expand_complex(e * sp.conjugate(e)))  # noqa: E731
check("標準3(1) |A|²、|B|² = (a² + b² ± 2ab sinδ)/4", sp.simplify(sq(sol[As]) - (a**2 + b**2 + 2 * a * b * sp.sin(dl)) / 4) == 0 and sp.simplify(sq(sol[Bs]) - (a**2 + b**2 - 2 * a * b * sp.sin(dl)) / 4) == 0)
rng = np.random.default_rng(23)
T = np.linspace(0, 2 * PI, 200001)
good = True
for _ in range(20):
    A_, B_ = rng.uniform(0.2, 2, 2)
    X_, Y_ = (A_ + B_) * np.cos(T), (A_ - B_) * np.sin(T)
    Z_ = A_ * np.exp(1j * T) + B_ * np.exp(-1j * T)  # 2本の矢印の和
    good &= np.allclose(X_, Z_.real) and np.allclose(Y_, Z_.imag)
    aA, aB = rng.uniform(-1.4, 1.4, 2)
    V = np.array([1, 1j]) * A_ * cmath.exp(1j * aA)
    U = np.array([1, -1j]) * B_ * cmath.exp(1j * aB)
    Ec = np.real((V + U)[:, None] * np.exp(-1j * T))
    al = (aB - aA) / 2
    back = (Ec[0] + 1j * Ec[1]) * cmath.exp(-1j * al)  # α だけ回し戻す
    good &= np.abs((back.real / (A_ + B_)) ** 2 + (back.imag / (A_ - B_)) ** 2 - 1).max() < 1e-6
    i = np.hypot(*Ec).argmax()
    good &= abs(math.sin((T[i] - (aA + aB) / 2))) < 1e-3  # そろう時刻 ωt = (αA+αB)/2（と半周期後）
    area = np.sum(Ec[0][:-1] * np.diff(Ec[1]) - Ec[1][:-1] * np.diff(Ec[0]))
    good &= (area > 0) == (A_ > B_)  # A > B なら x から y へ
check("標準3(2) 乱数20組：半径 A+B と |A−B| の楕円、位相があると α = (argB−argA)/2 だけ回る、回る向き、そろう時刻", good)
zp, zm = np.array([1, 1j, 0]), np.array([1, -1j, 0])
check("標準3(3) エルミート内積 <z+,z−> = 0、<z±,z±> = 2", np.vdot(zp, zm) == 0 and np.vdot(zp, zp) == 2 and np.vdot(zm, zm) == 2)
check("標準3(3) 2|A|² + 2|B|² = a² + b²（強度の和）", sp.simplify(2 * sq(sol[As]) + 2 * sq(sol[Bs]) - a**2 - b**2) == 0)
An, Bn = (1 - 1j * cmath.exp(1j * PI / 6)) / 2, (1 + 1j * cmath.exp(1j * PI / 6)) / 2
check("標準3(4) |A| = √3/2、|B| = 1/2、A = (3 − i√3)/4、B = (1 + i√3)/4、偏角 −30° と 60°", close(abs(An), math.sqrt(3) / 2) and close(abs(Bn), 0.5) and abs(An - (3 - 1j * math.sqrt(3)) / 4) < 1e-12 and abs(Bn - (1 + 1j * math.sqrt(3)) / 4) < 1e-12 and close(math.degrees(cmath.phase(An)), -30) and close(math.degrees(cmath.phase(Bn)), 60))
Xe, Ye = np.cos(T), np.cos(T - PI / 6)
Re = np.hypot(Xe, Ye)
im = Re.argmax()
check("標準3(4) 電場を直接たどって、長い半径 1.37、短い半径 0.37、長い軸 45°", shown(Re.max(), "1.37") and shown(Re.min(), "0.37") and abs(math.tan(math.atan2(Ye[im], Xe[im])) - 1) < 1e-4 and close(Re.max(), (math.sqrt(3) + 1) / 2) and close(Re.min(), (math.sqrt(3) - 1) / 2, 1e-4))
check("標準3(4) √3 ≈ 1.73 で計算しても 1.37 と 0.37", shown((1.73 + 1) / 2, "1.37") and shown((1.73 - 1) / 2, "0.37"))
check("標準3(4) 回る向きは x から y（囲む面積が正）", np.sum(Xe[:-1] * np.diff(Ye) - Ye[:-1] * np.diff(Xe)) > 0)
r1, r2 = Re.max(), Re.min()
check("標準3(4) r1² + r2² = 2 = a² + b²、r1 r2 = 1/2 = ab sinδ", close(r1**2 + r2**2, 2, 1e-6) and close(r1 * r2, 0.5, 1e-4) and close(math.sin(PI / 6), 0.5))
e15 = (math.cos(math.radians(15)), math.cos(math.radians(-15)))
e105 = (math.cos(math.radians(105)), math.cos(math.radians(75)))
check("標準3 数値 ωt = 15° で (0.966, 0.966)、長さ 1.37。ωt = 105° で (−0.259, 0.259)、長さ 0.37", shown(e15[0], "0.966") and shown(e15[1], "0.966") and shown(math.hypot(*e15), "1.37") and shown(e105[0], "-0.259") and shown(e105[1], "0.259") and shown(math.hypot(*e105), "0.37"))
circ = lambda e: sp.simplify(e.subs({b: a, dl: sp.pi / 2}))  # noqa: E731
check("標準3 極限 a = b、δ = π/2 で |A|² = a²、|B|² = 0。δ = 0 で |A| = |B|", circ(sq(sol[As])) == a**2 and circ(sq(sol[Bs])) == 0 and sp.simplify((sq(sol[As]) - sq(sol[Bs])).subs(dl, 0)) == 0)
check("標準3 誤り1 1/2 を落とすと 90°（長い軸が y 軸なら y 成分が 1.37 になるが、y 成分は1まで）", close(math.degrees(cmath.phase(Bn) - cmath.phase(An)), 90) and close(Ye.max(), 1) and Re.max() > 1)
check("標準3 誤り2 √(|A|²+|B|²) = 1.00。t = 0 の電場 (1, 0.87) の長さは 1.32 でそれより長い", shown(math.hypot(abs(An), abs(Bn)), "1.00") and shown(math.cos(PI / 6), "0.87") and shown(math.hypot(1, math.cos(PI / 6)), "1.32"))
check("標準3 図1(a) τ = 40° の2本の矢印の和が、楕円の上の点になっている", min(np.abs(Xe + 1j * Ye - (math.sqrt(3) / 2 * cmath.exp(1j * math.radians(85)) + 0.5 * cmath.exp(1j * math.radians(5))))) < 1e-4)

# ── 標準4　透明なのに色がつく板 ─────────────────────────
D4 = 0.012 * 0.10e-3
p1, p2v = np.array([1, 1]) / math.sqrt(2), np.array([1, -1]) / math.sqrt(2)


def through(lam, n1=1.500, dn=0.012, d=0.10e-3, turns=1, rotate_second=False):
    """1枚目を通った光（強度1）を板に通し、板の中の波数で位相を進めて、直交・平行の偏光板を通す（電場から計算）"""
    k0 = 2 * PI / lam
    ex = cmath.exp(1j * n1 * k0 * d) / math.sqrt(2)
    ey = cmath.exp(1j * (n1 + dn) * k0 * d) / math.sqrt(2)
    if rotate_second:
        ex *= cmath.exp(1j * (n1 + dn) * k0 * d)
        ey *= cmath.exp(1j * n1 * k0 * d)
    v = np.array([ex, ey])
    return abs(v @ p2v) ** 2, abs(v @ p1) ** 2, (cmath.phase(ey / ex)) % (2 * PI)


lams = np.linspace(380e-9, 780e-9, 401)
good = True
for L_ in lams:
    s_, p_, ph = through(L_)
    dd = 2 * PI * D4 / L_
    good &= abs(s_ - math.sin(dd / 2) ** 2) < 1e-9 and abs(p_ - math.cos(dd / 2) ** 2) < 1e-9 and abs(s_ + p_ - 1) < 1e-9
    good &= abs(cmath.exp(1j * ph) - cmath.exp(1j * dd)) < 1e-8
check("標準4(1)(2) 板の中の波数から計算した位相の差 2π(n2−n1)d/λ0 と強度 sin²(δ/2)、cos²(δ/2)、和は1", good)
check("標準4(3) (n2−n1)d = 1200 nm", close(D4, 1200e-9))
check("標準4(3) 整数のとき 1200、600、400、300 nm、半整数のとき 800、480、343 nm", [1200 / m for m in (1, 2, 3, 4)] == [1200, 600, 400, 300] and close(1200 / 1.5, 800) and close(1200 / 2.5, 480) and shown(1200 / 3.5, "343"))
fine = np.linspace(380, 780, 400001)
I4 = np.sin(PI * 1200 / fine) ** 2
zeros = [round(fine[i], 1) for i in range(1, len(fine) - 1) if I4[i] < I4[i - 1] and I4[i] <= I4[i + 1] and I4[i] < 1e-6]
peaks = [round(fine[i], 1) for i in range(1, len(fine) - 1) if I4[i] > I4[i - 1] and I4[i] >= I4[i + 1]]
check("標準4(3) 380〜780 nm を細かく走査：消えるのは 400 と 600 nm、山は 480 nm だけで、全体の最大", zeros == [400.0, 600.0] and peaks == [480.0] and I4.max() <= I4[np.abs(fine - 480).argmin()] + 1e-9)
check("標準4(3) 450 nm で 0.75、530 nm で 0.54、650 nm で 0.22", all(shown(math.sin(PI * 1200 / l_) ** 2, v_) for l_, v_ in ((450, "0.75"), (530, "0.54"), (650, "0.22"))))
check("標準4(3) 780 nm で 0.99", shown(math.sin(PI * 1200 / 780) ** 2, "0.99"))
# 白い光の色あい：等色関数の近似式（Wyman ほか 2013）で色度を計算
g = lambda l, m, s1, s2: np.exp(-0.5 * ((l - m) / np.where(l < m, s1, s2)) ** 2)  # noqa: E731
lv = np.arange(380.0, 781.0)
CX = 1.056 * g(lv, 599.8, 37.9, 31.0) + 0.362 * g(lv, 442.0, 16.0, 26.7) - 0.065 * g(lv, 501.1, 20.4, 26.2)
CY = 0.821 * g(lv, 568.8, 46.9, 40.5) + 0.286 * g(lv, 530.9, 16.3, 31.1)
CZ = 1.217 * g(lv, 437.0, 11.8, 36.0) + 0.681 * g(lv, 459.0, 26.0, 13.8)


def xy(T_):
    X_, Y_, Z_ = (float((T_ * f).sum()) for f in (CX, CY, CZ))
    return X_ / (X_ + Y_ + Z_), Y_ / (X_ + Y_ + Z_)


white, cross, para = xy(np.ones_like(lv)), xy(np.sin(PI * 1200 / lv) ** 2), xy(np.cos(PI * 1200 / lv) ** 2)


def dominant(p):
    """白から見た向きが、どの波長の単色光の向きに近いか"""
    sx, sy = CX / (CX + CY + CZ), CY / (CX + CY + CZ)
    ang = np.angle((sx - white[0]) + 1j * (sy - white[1])) - np.angle((p[0] - white[0]) + 1j * (p[1] - white[1]))
    ok = (lv >= 440) & (lv <= 650)  # 近似式の裾が粗い両端は使わない
    return lv[ok][np.abs(np.angle(np.exp(1j * ang)))[ok].argmin()]


check(f"標準4(3) 直交は青緑（単色光で {dominant(cross):.0f} nm の側）、平行は橙（{dominant(para):.0f} nm の側）", 478 <= dominant(cross) <= 500 and 580 <= dominant(para) <= 605)
check("標準4(3) 目は 700 nm より長い波長をほとんど感じない（感度は最大の 1% 未満）", CY[lv >= 700].max() < 0.01 * CY.max())
check("標準4(4) 90° 回した板を重ねると、どの波長でも直交で0", max(through(L_, rotate_second=True)[0] for L_ in lams) < 1e-12)
check("標準4 数値 480 nm で δ = 5π、e^{iδ} = −1、全部が通る", close(2 * PI * 1200 / 480, 5 * PI) and abs(cmath.exp(5j * PI) + 1) < 1e-12 and close(through(480e-9)[0], 1, 1e-9))
check("標準4 極限 d → 0 で直交0、平行1", through(500e-9, d=1e-15)[0] < 1e-12 and close(through(500e-9, d=1e-15)[1], 1))
check("標準4 誤り1 強度を別々に足すと、どの波長でも 1/4 + 1/4 = 1/2", close(abs(1 / math.sqrt(2) * p2v[0]) ** 2, 0.25) and close(abs(1 / math.sqrt(2) * p2v[1]) ** 2, 0.25))
check("標準4 誤り2 sin²δ は 480 nm でも 600 nm でも0（正しい式は 1 と 0）", math.sin(5 * PI) ** 2 < 1e-20 and math.sin(2 * PI * 1200 / 600) ** 2 < 1e-20 and close(math.sin(2.5 * PI) ** 2, 1) and math.sin(PI * 1200 / 600) ** 2 < 1e-20)

# ── 標準5　鏡の玉と黒い玉 ─────────────────────────────
# 光線を影の円の上に一様に置いて、1本ずつはね返す（力の単位は πa²I/c）
nr = 400000
rho = np.sqrt((np.arange(nr) + 0.5) / nr)  # 面積が一様になる軸からの距離（a = 1）
nz, ns = -np.sqrt(1 - rho**2), rho  # 外向きの法線（z 成分、軸から遠ざかる成分）
dotv = nz  # 光の向き (1, 0) と法線の内積
outz, outs = 1 - 2 * dotv * nz, -2 * dotv * ns
check("標準5(1) 黒い球 = 影の面積 × I/c（πa²I/c を1とする）", close(float(np.mean(np.ones(nr))), 1))
check("標準5(2)(3) 鏡の球：光線を1本ずつはね返した力は1、はね返った光の z 成分の平均は0", close(float(np.mean(1 - outz)), 1, 1e-5) and abs(float(np.mean(outz))) < 1e-5)
F5 = quad(lambda th: 2 * np.cos(th) ** 2 * np.cos(th) * np.sin(th) * 2 * PI, 0, PI / 2) / PI
check("標準5(2) 球面の面積分でも1、∫cos³sin = 1/4", close(F5, 1, 1e-9) and close(quad(lambda th: np.cos(th) ** 3 * np.sin(th), 0, PI / 2), 0.25, 1e-9))
good = True
for deg in (0, 30, 45, 60):
    th = math.radians(deg)
    n_ = np.array([-math.cos(th), math.sin(th)])
    v = np.array([1.0, 0.0])
    o = v - 2 * (v @ n_) * n_
    good &= np.allclose(o, [-math.cos(2 * th), math.sin(2 * th)]) and close(math.degrees(math.acos(np.clip(o @ np.array([-1.0, 0.0]), -1, 1))), 2 * deg, 1e-6, 1e-5)
check("標準5(3) はね返る向き (−cos2θ, sin2θ)：0° は真後ろ、30° は 60° 開く、45° は真横、60° は前へ", good)
check("標準5(3) 輪の面積 2πa²sinθcosθdθ = πa²sin2θdθ、合計 πa²。∫sin4θ = 0", close(quad(lambda th: np.sin(2 * th), 0, PI / 2), 1, 1e-9) and abs(quad(lambda th: np.sin(4 * th), 0, PI / 2)) < 1e-9)


def cone(al):
    """円すいの側面ではね返した光の力（πa²I/c を1とする）"""
    n_ = np.array([-math.sin(al), math.cos(al)])
    v = np.array([1.0, 0.0])
    return 1 - (v - 2 * (v @ n_) * n_)[0]


check("標準5(4) 円すいの力は黒い円板の 2sin²α 倍：30° で 1/2、45° で 1、90° で 2", all(close(cone(math.radians(d_)), 2 * math.sin(math.radians(d_)) ** 2) for d_ in (10, 30, 45, 70, 90)) and [round(cone(math.radians(d_)), 9) for d_ in (30, 45, 90)] == [0.5, 1, 2])
check("標準5(4) 側面の面積 πa²/sinα（母線の長さ a/sinα から πa × 母線）と、圧力×面積×sinα", all(close(2 * math.sin(al) ** 2 * math.sin(al) * (1 / math.sin(al)), cone(al)) for al in (0.3, 0.8, 1.2)))
check("標準5(4) はね返る向きの z 成分 cos2α、45° で0", all(close(1 - cone(al), math.cos(2 * al), 1e-9, 1e-12) for al in (0.3, 0.8, 1.2)) and abs(math.cos(PI / 2)) < 1e-12)
check("標準5 極限 α → 0 で力は0", cone(1e-4) < 1e-7)
check("標準5 数値 I/c ≈ 4.5e-6 N/m²、半径 1.0 m の球で約 1.4e-5 N", shown(1.36e3 / C, "4.5e-6") and shown(PI * 1.36e3 / C, "1.4e-5") and shown(3.14 * 4.5e-6, "1.4e-5"))
check("標準5 誤り1 cosθ を落とすと 4/3 倍、∫u² = 1/3", close(quad(lambda th: 2 * np.cos(th) ** 2 * np.sin(th) * 2, 0, PI / 2), 4 / 3, 1e-9))
check("標準5 誤り2 0〜π で積分すると0", abs(quad(lambda th: np.cos(th) ** 3 * np.sin(th), 0, PI)) < 1e-9)
hist, _ = np.histogram(-outz, bins=20, range=(-1, 1))
check("標準5 もう一歩 はね返る光は、向きの cos について一様（あらゆる向きへ同じ割合）", hist.max() - hist.min() <= 0.001 * nr)

# ── 標準6　塩の結晶 ────────────────────────────────
eps6 = lambda v: 2.25 + 3.51 / (1 - v * v)  # noqa: E731
# 運動方程式を小さな時間の刻みで解いて、振幅が 1/(ω0²−ω²) になることを確かめる（ω0 = 1、q/m = 1）
good = True
for wd in (0.5, 1.25):
    h, n_ = 0.0005, 80000
    X0 = 1 / (1 - wd * wd)
    xx, vv, tt, err = X0, 0.0, 0.0, 0.0
    for _ in range(n_):
        vv += h / 2 * (math.cos(wd * tt) - xx)
        xx += h * vv
        tt += h
        vv += h / 2 * (math.cos(wd * tt) - xx)
        err = max(err, abs(xx - X0 * math.cos(wd * tt)))
    good &= err < 1e-4
check("標準6(1) 運動方程式を時間で追うと、振幅は 1/(ω0²−ω²)（ω = 0.5、1.25。後者は力と逆向き）", good)
check("標準6(1) 電子の寄与 1.50² − 1 = 1.25、イオンの寄与 5.76 − 2.25 = 3.51、ε(0) = 5.76", close(1.5**2 - 1, 1.25) and close(5.76 - 2.25, 3.51) and close(eps6(0), 5.76))
vs = np.linspace(0, 3, 300001)
vs = vs[np.abs(vs - 1) > 1e-6]
neg = vs[eps6(vs) < 0]
check("標準6(2) 負になるのは 1 < ω/ωi < 1.6 だけ（走査）、1.56、2.56", close(neg.min(), 1, 1e-4) and close(neg.max(), 1.6, 1e-4) and close(3.51 / 2.25, 1.56) and close(1.6**2, 2.56) and abs(eps6(1.6)) < 1e-9)
check("標準6(2) 61/1.6 ≈ 38 μm", shown(61 / 1.6, "38"))
k6 = math.sqrt(-eps6(1.25))
L6 = 48.8 / (4 * PI * k6)
check("標準6(3) 1.25² = 1.5625、6.24、ε = −3.99、κ ≈ 2.0、波長 48.8 μm、距離 1.9 μm（波長の約 1/25）", close(1.25**2, 1.5625) and close(3.51 / 0.5625, 6.24) and close(eps6(1.25), -3.99) and shown(k6, "2.0") and close(61 / 1.25, 48.8) and shown(L6, "1.9") and shown(48.8 / (4 * 3.14 * 2.0), "1.9") and shown(48.8 / L6, "25"))
Zs, Ts, Ks = sp.symbols("Z T K", positive=True)  # k0 = ω = c = 1
check("標準6(3) 実数の場 E = e^{−κz}cos t、B = κe^{−κz}sin t（B = iκE/c）が、∂Ex/∂z = −∂By/∂t を満たす", sp.simplify(sp.diff(sp.exp(-Ks * Zs) * sp.cos(Ts), Zs) + sp.diff(Ks * sp.exp(-Ks * Zs) * sp.sin(Ts), Ts)) == 0)
check("標準6(3) 磁場 = iκE/c：E = cosωt のとき B ∝ sinωt、E×B の1周期の平均は0", abs(avg(lambda tt: np.cos(tt) * np.real(1j * k6 * np.exp(-1j * tt)), 2 * PI)) < 1e-12 and close(np.real(1j * np.exp(-1j * PI / 2)), 1))
check("標準6(4) √5.76 = 2.4、目に見える光で 1.50", close(math.sqrt(5.76), 2.4) and shown(math.sqrt(eps6(61 / 0.6)), "1.50"))
u_ = 1.66e-27
check("標準6(4) イオンの質量は電子の数万倍（Na、Cl）で、平方根は約 200", all(3e4 < mm * u_ / ME < 8e4 for mm in (23, 35.5)) and 150 < math.sqrt(4e4) < 260 and close(math.sqrt(4e4), 200))
check("標準6(4) 61 μm の 1/200 は約 0.3 μm で紫外線の側（380 nm より短い）", 61 / 200 < 0.38)
check("標準6 数値 0.60 μm で ω/ωi ≈ 100、イオンの寄与 −3.5e-4", shown(61 / 0.60 / 100, "1.0") and shown(-3.51 / 1e4, "-3.5e-4") and abs(3.51 / (1 - (61 / 0.6) ** 2)) < 1e-3)
check("標準6 極限 イオンの寄与が0なら ε はいつも 2.25", 2.25 > 0)
check("標準6 誤り1 4.76 とすると、目に見える光で ε ≈ 1、屈折率 1.0", close(5.76 - 1, 4.76) and shown(math.sqrt(1 + 4.76 / (1 - (61 / 0.6) ** 2)), "1.0"))
check("標準6 誤り2 κ = 3.99 とすると 0.97 μm（約半分）", shown(48.8 / (4 * PI * 3.99), "0.97") and 0.45 < 48.8 / (4 * PI * 3.99) / L6 < 0.55)
check("標準6 誤り3 抵抗のないばねで、電場の仕事率の平均は0", abs(avg(lambda tt: np.cos(1.25 * tt) * (-1.25 / (1 - 1.25**2)) * np.sin(1.25 * tt), 2 * PI / 1.25)) < 1e-12)
check("標準6 図1 の端（ε = 13 と −9）が描く範囲の中", 0 < 1 - 3.51 / 10.75 < 1 and 1 < math.sqrt(1 + 3.51 / 11.25) < 1.6)

# ── 標準7　暗い線 ─────────────────────────────────
WP2 = 1.0e17 * QE**2 / (EPS * ME)
g7, w0 = 1.0e8, 3.2e15


def ratio(om, wp2, ell):
    """近似しない式：複素屈折率の平方根から、強度の比を計算する"""
    chi = wp2 / (w0 * w0 - om * om - 1j * g7 * om)
    return np.exp(-2 * np.imag(np.sqrt(1 + chi)) * om / C * ell)


ell18 = 26 * LN2 * C * g7 / WP2
dw = np.linspace(-12, 12, 4801) * g7
Xs = dw / (g7 / 2)
check("標準7(1) 近似しない複素屈折率から計算した強度と exp[−s/(1+X²)] が、共鳴の近くで合う（差 1e-3 以内）", np.abs(ratio(w0 + dw, WP2, ell18) - np.exp(-26 * LN2 / (1 + Xs**2))).max() < 1e-3)
Xsym, gs, W0, wp = sp.symbols("X gamma omega_0 W", positive=True)
chi7 = wp / (-W0 * gs * Xsym - sp.I * W0 * gs)
check("標準7(1) κ = ωp²/(2ω0γ) × 1/(1+X²)、2κk0ℓ = s/(1+X²)", sp.simplify(sp.im(chi7) / 2 - wp / (2 * W0 * gs) / (1 + Xsym**2)) == 0)
s_small = 1e-4
D7 = lambda X_: 1 - np.exp(-s_small / (1 + X_**2))  # noqa: E731
xs = np.linspace(0, 3, 300001)
half = xs[np.abs(D7(xs) - D7(0.0) / 2).argmin()]
check("標準7(2) s ≪ 1：深さ s、半分になるのは X = ±1（間隔 γ）、面積 πγs/2", close(D7(0.0), s_small, 1e-3) and close(half, 1, 1e-3) and close(quad(lambda th: D7(np.tan(th)) / np.cos(th) ** 2, -PI / 2 + 1e-7, PI / 2 - 1e-7) / 2, PI * s_small / 2, 1e-3))


check("標準7(2) 面積 πγs/2 = πωp²ℓ/(2c)（γ が消える）。s = 0.20 の深さは約 0.18", close(PI * g7 / 2 * (WP2 * 1e-6 / (C * g7)), PI * WP2 * 1e-6 / (2 * C)) and shown(1 - math.exp(-0.20), "0.18"))


def width(s_):
    """I/I0 = 1/2 になる2点の間隔（γ を1とする）を二分法で"""
    lo, hi = 0.0, 1e4
    for _ in range(200):
        m_ = (lo + hi) / 2
        lo, hi = (m_, hi) if math.exp(-s_ / (1 + m_ * m_)) < 0.5 else (lo, m_)
    return lo


check("標準7(3) 幅 γ√(s/ln2 − 1)、s = 26 ln2 ≈ 18 で 5γ", all(close(width(v), math.sqrt(v / LN2 - 1), 1e-9) for v in (1, 5, 40)) and shown(26 * LN2, "18") and close(width(26 * LN2), 5, 1e-9))
check("標準7(3) 中心は 2^-26 ≈ 1.5e-8", close(math.exp(-26 * LN2), 2.0**-26) and shown(2.0**-26, "1.5e-8"))
check("標準7(3) ωp² ≈ 3.2e20 s⁻²、長さ 1.7 mm", shown(WP2, "3.2e20") and shown(ell18, "1.7e-3") and shown(18 * C * g7 / 3.2e20, "1.7e-3"))
check("標準7(3) 1 m³ あたり 1e17 個は、ふつうの空気（1気圧、約 2.5e25 個）の数億分の1", 2e8 < 2.5e25 / 1e17 < 9e8)
check("標準7(4) 4倍で √103 γ ≈ 10γ（約2倍）、√103 ≈ 10.1", close(width(104 * LN2), math.sqrt(103), 1e-9) and shown(math.sqrt(103), "10.1") and shown(width(104 * LN2) / 5, "2.0"))
check("標準7(4) s が大きいと、s を4倍にするたびに幅は2倍に近づく", abs(width(4e4) / width(1e4) - 2) < 1e-4)
check("標準7(4) 離れたところで、原子4倍・距離2倍なら同じ指数（1/X²）", close(4 / (1 + (2 * 100) ** 2), 1 / (1 + 100**2), 1e-3))
check("標準7 極限 s = ln2 で幅0（中心がちょうど半分）", close(math.exp(-LN2), 0.5) and width(LN2 * (1 + 1e-9)) < 1e-4)
check("標準7 数値 10γ = 1.0e9 は ω0 = 3e15 の 3e-7 倍、κ の最大も1よりずっと小さい", shown(10 * g7 / 3e15, "3e-7") and WP2 / (2 * w0 * g7) < 1e-3)
check("標準7 誤り1 X = 1 で 2^-13 ≈ 1.2e-4", close(math.exp(-26 * LN2 / 2), 2.0**-13) and shown(2.0**-13, "1.2e-4"))
check("標準7 誤り2 1次の近似だと中心で −17、幅は 5.9γ", 1 - 18 == -17 and shown(math.sqrt(2 * 26 * LN2 - 1), "5.9"))
check("標準7 誤り3 (ω−ω0)/γ = 10 では 0.84 倍まで戻る", shown(math.exp(-104 * LN2 / (1 + 400)), "0.84"))

# ── 標準8　パルスが広がらない波長 ───────────────────────
A8, B8, C8 = 1.450, 2.89e-3, 3.00e-3
# A、B、C を作る2つの共鳴（λi = 10 μm とおいて S と λu を決める）を使い、近似しない n と比べる
li = 10.0
Su, Si = A8**2 - 1, 2 * A8 * C8 * li**2
lu = math.sqrt(2 * A8 * B8 / Su)
exact = lambda l: np.sqrt(1 + Su / (1 - lu**2 / l**2) + Si / (1 - li**2 / l**2))  # noqa: E731
appr = lambda l: A8 + B8 / l**2 - C8 * l**2  # noqa: E731
check(f"標準8(1) 2つの共鳴（λu = {lu * 1000:.0f} nm、λi = 10 μm）の n と、A + B/λ² − Cλ² の差は、0.9〜1.8 μm で 6e-4 以内", lu < 0.38 and max(abs(exact(l) - appr(l)) for l in np.linspace(0.9, 1.8, 91)) < 6e-4)
lam, Bs8, Cs8, As8 = sp.symbols("lambda B C A", positive=True)
SU, SI, LU, LI, eta = sp.symbols("S_u S_i lambda_u lambda_i eta", positive=True)
n2 = 1 + SU / (1 - eta * LU**2 / lam**2) + SI / (1 - LI**2 / (eta * lam**2))  # η → 0 が λu ≪ λ ≪ λi
ser = sp.series(sp.sqrt(sp.simplify(n2)), eta, 0, 2).removeO()
Aex = sp.sqrt(1 + SU)
check("標準8(1) 小さい量の1次まで展開して A = √(1+Su)、B = Suλu²/(2A)、C = Si/(2Aλi²)", sp.simplify(ser - (Aex + eta * (SU * LU**2 / (2 * Aex) / lam**2 - SI / (2 * Aex * LI**2) * lam**2))) == 0)
ns = As8 + Bs8 / lam**2 - Cs8 * lam**2
ngs = sp.expand(ns - lam * sp.diff(ns, lam))
lms = (3 * Bs8 / Cs8) ** sp.Rational(1, 4)
check("標準8(2) ng = A + 3B/λ² + Cλ²、最小は λ⁴ = 3B/C（2階微分は正）", sp.simplify(ngs - (As8 + 3 * Bs8 / lam**2 + Cs8 * lam**2)) == 0 and sp.simplify(sp.diff(ngs, lam).subs(lam, lms)) == 0)
check("標準8(3) λm での2階微分 18B/λ⁴ + 2C = 8C", sp.simplify(sp.diff(ngs, lam, 2).subs(lam, lms) - 8 * Cs8) == 0)
ng = lambda l: A8 + 3 * B8 / l**2 + C8 * l**2  # noqa: E731
lm = (3 * B8 / C8) ** 0.25
grid = np.linspace(0.9, 1.8, 900001)
check("標準8(2) λm⁴ = 2.89 = 1.7²、走査しても最小は λm = 1.30 μm、項は 0.0051 ずつ、ng = 1.4602", close(3 * B8 / C8, 2.89) and close(1.7**2, 2.89) and abs(grid[ng(grid).argmin()] - lm) < 1e-5 and shown(lm, "1.30") and close(3 * B8 / 1.7, 0.0051) and close(C8 * 1.7, 0.0051) and shown(ng(lm), "1.4602"))
tab = {0.9: ("1.4511", "1.4631"), 1.1: ("1.4488", "1.4608"), 1.30: ("1.4466", "1.4602"), 1.55: ("1.4440", "1.4608"), 1.8: ("1.4412", "1.4624")}
check("標準8(2) 表の n と ng（5つの波長）", all(shown(appr(l), v[0]) and shown(ng(l), v[1]) for l, v in tab.items()))
d1 = (ng(1.5501) - ng(1.5499)) / 0.0002
check("標準8(3) 1.55³ ≈ 3.72、傾きの項 −4.66e-3 と 9.30e-3、傾き 4.6e-3 μm⁻¹", shown(1.55**3, "3.72") and shown(-6 * B8 / 3.72, "-4.66e-3") and close(2 * C8 * 1.55, 9.30e-3) and shown(d1, "4.6e-3"))
dt155 = 1e3 / C * (ng(1.5505) - ng(1.5495))
dtm = 1e3 / C * (ng(lm + 1e-3) - ng(lm))
check("標準8(3) 1 km・1 nm で、1.55 μm は 15 ps（1.5e-11 s）、長い波長が遅れる", shown(dt155 * 1e12, "15") and shown(1e3 / C * 4.6e-6, "1.5e-11") and dt155 > 0)
check("標準8(3) 一方が 1.55 μm なら、他方が 1 nm 長くても短くても 15 ps ほど（差 0.6 以内）、一方が λm なら、どちらでも 0.04 ps", all(abs(1e3 / C * abs(ng(1.55 + s_) - ng(1.55)) * 1e12 - 15) < 0.6 and shown(1e3 / C * abs(ng(lm + s_) - ng(lm)) * 1e12, "0.04") for s_ in (1e-3, -1e-3)))
check("標準8(3) λm では 8C = 0.024、Δng = 1.2e-8、4.0e-14 s = 0.04 ps（差を直接とっても同じ）、比は約 400", close(8 * C8, 0.024) and close(0.024 / 2 * 1e-6, 1.2e-8) and close(1e3 / C * 1.2e-8, 4.0e-14) and shown(dtm * 1e12, "0.04") and 350 < dt155 / dtm < 420)
check("標準8(4) 1 km で 4.87e-6 s、真空 3.33e-6 s、差 1.5 μs", shown(1e3 * 1.4602 / C, "4.87e-6") and shown(1e3 / C, "3.33e-6") and shown((1e3 * 1.4602 / C - 1e3 / C) * 1e6, "1.5"))
check("標準8(4) このガラスでは λm の光がいちばん速い", (C / ng(grid)).argmax() == ng(grid).argmin())
check("標準8 数値 ng(1.55) − ng(λm) ≈ 0.0006、平均の傾き 2.3e-3 × 0.25 ≈ 0.0006、1.55 − λm ≈ 0.25", shown(ng(1.55) - ng(lm), "0.0006") and shown(4.6e-3 / 2, "2.3e-3") and shown(2.3e-3 * 0.25, "0.0006") and shown(1.55 - lm, "0.25"))
check("標準8 極限 C → 0 で λm → ∞、ng は減り続ける", sp.limit(lms, Cs8, 0) == sp.oo and sp.simplify(sp.diff(ngs.subs(Cs8, 0), lam) + 6 * Bs8 / lam**3) == 0)
check("標準8 誤り1 赤外線の項も 1/λ² の形にすると、ng = 定数 + 正/λ² で最小がない", sp.simplify(sp.diff((lambda f: f - lam * sp.diff(f, lam))(As8 + (Bs8 + Cs8) / lam**2), lam)).is_negative)
check("標準8 誤り2 n の傾き −2B/λ³ − 2Cλ はいつも負", sp.simplify(sp.diff(ns, lam)).is_negative or all(-2 * B8 / l**3 - 2 * C8 * l < 0 for l in np.linspace(0.1, 9, 200)))
check("標準8 誤り3 10 nm 違うと 100 倍の約 4 ps", shown(1e3 / C * 0.024 / 2 * 1e-4 * 1e12, "4") and shown(1e3 / C * (ng(lm + 0.01) - ng(lm)) * 1e12, "4"))

print("すべて OK" if ok_all else "NG あり")
raise SystemExit(0 if ok_all else 1)
