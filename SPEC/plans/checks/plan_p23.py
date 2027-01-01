#!/usr/bin/env python3
"""問題集 第23巻の目次案（/tmp/plans/p23.md）の「ねらい」に書いた式と数値の検算。
使い方: python3 /tmp/plans/checks/plan_p23.py （全部 OK なら終了コード 0、1つでも NG なら 1）"""
import cmath
import math
import sys

import numpy as np
import sympy as sp

C, EPS, QE, ME = 3.00e8, 8.85e-12, 1.60e-19, 9.11e-31
PI = math.pi
bad = 0


def ok(name, cond):
    global bad
    good = bool(cond)
    bad += not good
    print(("OK " if good else "NG ") + name)


def near(a, b, tol=0.03):
    return abs(a - b) <= tol * abs(b)


def zero(e):
    return sp.simplify(sp.expand_complex(sp.expand(e))) == 0 or sp.simplify(sp.expand_trig(sp.expand(e))) == 0


x, y, z, t = sp.symbols("x y z t", real=True)
k, c, E0, e0, mu0, w, a, b = sp.symbols("k c E_0 epsilon_0 mu_0 omega a b", positive=True)


def div(F):
    return sp.diff(F[0], x) + sp.diff(F[1], y) + sp.diff(F[2], z)


def rot(F):
    return sp.Matrix([sp.diff(F[2], y) - sp.diff(F[1], z), sp.diff(F[0], z) - sp.diff(F[2], x),
                      sp.diff(F[1], x) - sp.diff(F[0], y)])


def maxwell(E, B, cc=c):
    r1 = rot(E) + sp.diff(B, t)
    r2 = rot(B) - sp.diff(E, t) / cc**2
    return all(sp.simplify(sp.expand_trig(q)) == 0 for q in [div(E), div(B), *r1, *r2])


# ── 基本1 変位電流 ──
al, be, xL = sp.symbols("alpha beta x_L", positive=True)
Ey1 = sp.Function("E")
gen = sp.dsolve(sp.Eq(Ey1(x).diff(x, 2), 0), Ey1(x)).rhs
C1, C2 = sp.symbols("C1 C2")
ends = sp.solve([gen.subs(x, -xL), gen.subs(x, xL)], [C1, C2], dict=True)
ok("基本1 (1)(2) d2Ey/dx2=0 の解は1次式だけで、両端で0なら、どこでも0", sp.expand(gen - C1 - C2 * x) == 0 and ends == [{C1: 0, C2: 0}])
gg1 = sp.Function("f")
ok("基本1 (2) 変位電流があれば Ey=f(x-ct)、Bz=f(x-ct)/c が、どんな形の f でも残りの法則を満たす",
   sp.simplify((sp.diff(gg1(x - c * t), x) + sp.diff(gg1(x - c * t) / c, t)).doit()) == 0
   and sp.simplify((-sp.diff(gg1(x - c * t) / c, x) - sp.diff(gg1(x - c * t), t) / c**2).doit()) == 0)
jl, jh = EPS * 2 * PI * 5.0e14 * 1.0e3, EPS * 2 * PI * 50 * 1.0e3
ok("基本1 (3) 変位電流の密度 光 2.8e7 A/m2、50 Hz 2.8e-6 A/m2、比 1e13", near(jl, 2.8e7) and near(jh, 2.8e-6) and near(jl / jh, 1e13))

# ── 基本2 波数ベクトル ──
kv, Ev = np.array([6.0, 8.0, 0]), np.array([-4.0, 3.0, 5.0])
km = np.linalg.norm(kv)
om = C * km
Bv = np.cross(kv, Ev) / om
ok("基本2 (1) 6a+8*3=0 から a=-4.0", kv @ Ev == 0)
ok("基本2 (2) ω=3.0e9 rad/s、波長 0.63 m", near(om, 3.0e9, 1e-9) and near(2 * PI / km, 0.63, 0.01))
ok("基本2 (3) B=(4/3,-1,5/3)e-8 T、|B|=|E|/c、E×B は k の向き",
   np.allclose(Bv, np.array([4 / 3, -1, 5 / 3]) * 1e-8) and near(np.linalg.norm(Bv), np.linalg.norm(Ev) / C, 1e-9)
   and np.allclose(np.cross(Ev, Bv) / np.linalg.norm(np.cross(Ev, Bv)), kv / km))
ok("基本2 (4) a=0 なら 電荷密度の振幅 24ε0=2.1e-10 C/m3", near(EPS * 24, 2.1e-10, 0.02))

# ── 基本3 三角のパルス ──
ok("基本3 (1) B の最大 1.0e-6 T", near(300 / C, 1.0e-6, 1e-9))
ok("基本3 (2) z=6.0 m に 10 ns で届き、13.3 ns で最大、20 ns で終わる", near(3 / C, 10e-9, 1e-9) and near(4 / C, 13.3e-9, 0.01) and near(6 / C, 20e-9, 1e-9))
ok("基本3 (3) 前の坂 +300 T/s×3.33 ns、後ろの坂 150 T/s×6.67 ns がどちらも 1.0e-6 T", near(300 * (1 / C), 1.0e-6, 1e-9) and near(150 * (2 / C), 1.0e-6, 1e-9))
ff = sp.Function("f")
Es = (ff(z - c * t) + ff(z + c * t)) / 2
Bs = (ff(z - c * t) - ff(z + c * t)) / (2 * c)
ok("基本3 (4) t=0 で B=0 なら半分ずつ左右へ（E=(f(z-ct)+f(z+ct))/2）",
   sp.simplify((sp.diff(Es, z) + sp.diff(Bs, t)).doit()) == 0 and sp.simplify((-sp.diff(Bs, z) - sp.diff(Es, t) / c**2).doit()) == 0
   and Bs.subs(t, 0) == 0 and near(150 / C, 0.5e-6, 1e-9))

# ── 基本4 2つの光 ──
th, ph = sp.symbols("theta phi", real=True)
amp = sp.cos(th) + sp.sin(th)  # a(1,1)·p、a=1。円偏光の強度は |E|^2=2 で割る
ok("基本4 (2) 円偏光→板→偏光板 I cos^2(θ-45°)", sp.simplify(sp.expand_trig(amp**2 / 2 - sp.cos(th - sp.pi / 4) ** 2)) == 0)
nat = sp.integrate(sp.cos(ph) ** 2 * sp.cos(th) ** 2 + sp.sin(ph) ** 2 * sp.sin(th) ** 2, (ph, 0, 2 * sp.pi)) / (2 * sp.pi)
ok("基本4 (2) 自然光は板を通しても I/2", sp.simplify(nat - sp.Rational(1, 2)) == 0)
In, Ic = 4.0, 6.0
ok("基本4 (3) 自然光 4.0、円偏光 6.0：板なし 5.0、板あり 8.0 と 2.0", (In + Ic) / 2 == 5.0 and In / 2 + Ic == 8.0 and In / 2 == 2.0)

# ── 基本5 薄い膜 ──
R_, T_ = 0.60, 0.10
ok("基本5 (1) 1+R-T = A+2R = 1.5", near(1 + R_ - T_, 1.5, 1e-9) and near((1 - R_ - T_) + 2 * R_, 1.5, 1e-9))
I5 = 1.0e-3 * 9.8 * C / 1.5
ok("基本5 (2) 支える強度 2.0e6 W/m2、吸収 5.9e5 W/m2", near(I5, 2.0e6) and near(0.30 * I5, 5.9e5, 0.01))
ok("基本5 (3) 全部反射 1.5e6、全部吸収 2.9e6 W/m2", near(1e-3 * 9.8 * C / 2, 1.5e6) and near(1e-3 * 9.8 * C, 2.9e6))

# ── 基本6 電子のゆれ ──
E6 = math.sqrt(2 * 1.36e3 / (C * EPS))
w0, w6, aB = 4.0e16, 3.6e15, 0.53e-10
x6 = QE * 1.0e3 / (ME * w0**2)
ok("基本6 (1) 電場の振幅 1.0e3 V/m", near(E6, 1.0e3))
ok("基本6 (1) (ω/ω0)^2=0.8%", near((w6 / w0) ** 2, 0.008))
ok("基本6 (2) 振幅 1.1e-19 m、原子の大きさの 2.1e-9 倍", near(x6, 1.1e-19) and near(x6 / aB, 2.1e-9))
ok("基本6 (3) 速さ 4.0e-4 m/s、v/c=1.3e-12", near(w6 * x6, 4.0e-4) and near(w6 * x6 / C, 1.3e-12))
E10 = 0.1 * aB * ME * w0**2 / QE
ok("基本6 (4) 1割ずらす電場 4.8e10 V/m、強度 3e18 W/m2", near(E10, 4.8e10) and near(C * EPS * E10**2 / 2, 3e18, 0.04))

# ── 基本7 ガラスの板 ──
d7, l7 = 1.0e-3, 500e-9
ok("基本7 (1) 真空 2000 個、ガラス 3000 個、遅れ 1000 個 = 1.67 ps", near(d7 / l7, 2000, 1e-9) and near(1.5 * d7 / l7, 3000, 1e-9)
   and near(0.5 * d7 / C, 1.67e-12, 0.01) and near(1000 * l7 / C, 0.5 * d7 / C, 1e-9))
ok("基本7 (2) 山と谷が入れかわる厚さ 500 nm", near(l7 / (2 * 0.5), 500e-9, 1e-9))
ok("基本7 (3) Δn=5.0e-5 で 1/10 個、1.0e-5/℃ なら 5.0 ℃", near(d7 * 5.0e-5 / l7, 0.1, 1e-9) and near(5.0e-5 / 1.0e-5, 5.0, 1e-9))
ok("基本7 (4) ガラスの中 E は 0.82 倍、B は 1.22 倍", near(1 / math.sqrt(1.5), 0.82, 0.01) and near(math.sqrt(1.5), 1.22, 0.01))

# ── 基本8 遅れ ──
P0, g, W0 = sp.symbols("P_0 gamma omega_0", positive=True)
avg = sp.integrate(E0 * sp.cos(w * t) * sp.diff(P0 * sp.cos(w * t - ph), t), (t, 0, 2 * sp.pi / w)) * w / (2 * sp.pi)
ok("基本8 (2) <E dP/dt>=ωE0P0 sinφ/2", sp.simplify(sp.expand_trig(avg - w * E0 * P0 * sp.sin(ph) / 2)) == 0)
arg = lambda ww, gg=0.01: cmath.phase(1 / (1 - ww**2 - 1j * gg * ww))
ok("基本8 (1) φ は 0、π/2、π", abs(arg(1e-6)) < 1e-6 and near(arg(1.0), PI / 2, 1e-9) and near(arg(1e4), PI, 1e-3))
ok("基本8 (3) φ=π/4 は ω≈ω0-γ/2", near(arg(1 - 0.005), PI / 4, 0.01))
ok("基本8 (4) n-1≈|χ|cosφ/2 の符号（φ=0 で正、π で負）", (1 / (1 - 0.5**2)) > 0 > (1 / (1 - 2.0**2)))

ok("基本8 (4) n-1≈|χ|cosφ/2、κ≈|χ|sinφ/2 で、φ=π/4 では n-1=κ、κ は最大値の半分",
   near((0.5 / (1 - 0.995**2 - 0.01j * 0.995)).real, (0.5 / (1 - 0.995**2 - 0.01j * 0.995)).imag, 0.01)
   and near((0.5 / (1 - 0.995**2 - 0.01j * 0.995)).imag, 0.5 * (0.5 / 0.01), 0.01))

# ── 基本9 薄いと緑、厚いと赤 ──
ok("基本9 (1) κ 緑 4.2e-5、赤 1.3e-5", near(530e-9 / (4 * PI * 1e-3), 4.2e-5) and near(650e-9 / (4 * PI * 4e-3), 1.3e-5))
z9 = math.log(4) / (1 / 1.0 - 1 / 4.0)
ok("基本9 (2) 同じ強さになる厚さ 1.85 mm", near(z9, 1.85, 0.005))
ok("基本9 (3) 5.0 mm で赤は緑の 11 倍（e^3.75=42.5）", near(math.exp(3.75), 42.5, 0.003) and near(math.exp(-5 / 4) / (4 * math.exp(-5)), 11, 0.04))

# ── 基本10 接線の切片 ──
lam, lam1 = sp.symbols("lambda lambda_1", positive=True)
nf = sp.Function("n")
tang = nf(lam1) + sp.diff(nf(lam1), lam1) * (0 - lam1)
ok("基本10 (1) 接線の λ=0 の切片 = n-λ dn/dλ", sp.simplify(tang - (nf(lam1) - lam1 * sp.diff(nf(lam1), lam1))) == 0)
s10 = (1.3323 - 1.3360) / 100
ok("基本10 (2) 傾き -3.7e-5 /nm、群屈折率 1.354、群速度は位相速度の 98.5%", near(s10, -3.7e-5, 1e-6) and near(1.3339 - 550 * s10, 1.354, 0.0005)
   and near(1.3339 / (1.3339 - 550 * s10), 0.985, 0.001))

# ── 標準1 格子の形に脈打つ電場 ──
W = sp.sqrt(2) * c * k
E1 = sp.Matrix([0, 0, E0 * sp.cos(k * x) * sp.cos(k * y) * sp.cos(W * t)])
B1 = E0 / (sp.sqrt(2) * c) * sp.sin(W * t) * sp.Matrix([sp.cos(k * x) * sp.sin(k * y), -sp.sin(k * x) * sp.cos(k * y), 0])
ok("標準1 (1)(2) ω=√2ck と B=(E0/√2c) sinωt (cos kx sin ky, -sin kx cos ky, 0)", maxwell(E1, B1))
sE, sB = sp.zeros(3, 1), sp.zeros(3, 1)
for sx in (1, -1):
    for sy in (1, -1):
        kh = sp.Matrix([sx, sy, 0]) / sp.sqrt(2)
        En = sp.Matrix([0, 0, E0 / 4 * sp.cos(k * (sx * x + sy * y) - W * t)])
        sE += En
        sB += kh.cross(En) / c
ok("標準1 (3) 振幅 E0/4 の4つの平面電磁波の和（電場も磁場も一致）", all(sp.simplify(sp.expand_trig(q)) == 0 for q in [*(sE - E1), *(sB - B1)]))
cell = lambda e: sp.integrate(sp.integrate(e, (x, 0, 2 * sp.pi / k)), (y, 0, 2 * sp.pi / k)) * k**2 / (4 * sp.pi**2)
uE = cell(e0 * E1.dot(E1) / 2).subs(t, 0)
uB = cell(e0 * c**2 * B1.dot(B1) / 2).subs(t, sp.pi / (2 * W))
ok("標準1 (4) 平均エネルギー密度 t=0 は電場だけ、4分の1周期後は磁場だけで、どちらも ε0E0^2/8", sp.simplify(uE - e0 * E0**2 / 8) == 0 and sp.simplify(uB - e0 * E0**2 / 8) == 0)
B2 = sp.lambdify((x, y), (sp.cos(x) * sp.sin(y)) ** 2 + (sp.sin(x) * sp.cos(y)) ** 2)
gx = np.linspace(0, PI, 201)
XX, YY = np.meshgrid(gx, gx)
ok("標準1 (4) 電場は格子点で最大、磁場は辺のまん中 (0,π/2k) で最大、升目のまん中では電場も磁場も0", abs(math.cos(0) * math.cos(PI) + 1) < 1e-12 and abs(math.cos(PI / 2)) < 1e-12 and near(B2(XX, YY).max(), 1, 1e-6) and near(B2(0, PI / 2), 1, 1e-9) and B2(0, 0) == 0 and B2(PI / 2, PI / 2) < 1e-20)

# ── 標準2 はね返る光が鏡を押す ──
r = sp.symbols("r", nonnegative=True)
w2 = c * k
Ex = E0 * sp.cos(k * z - w2 * t) - r * E0 * sp.cos(k * z + w2 * t)
By = E0 / c * sp.cos(k * z - w2 * t) + r * E0 / c * sp.cos(k * z + w2 * t)
ok("標準2 (1) 重ねた場はマクスウェル方程式を満たす", maxwell(sp.Matrix([Ex, 0, 0]), sp.Matrix([0, By, 0])))
tav = lambda e: sp.simplify(sp.integrate(sp.expand(sp.expand_trig(e)), (t, 0, 2 * sp.pi / w2)) * w2 / (2 * sp.pi))
S2, u2 = tav(e0 * c**2 * Ex * By), tav(e0 * Ex**2 / 2 + e0 * c**2 * By**2 / 2)
I2 = c * e0 * E0**2 / 2
ok("標準2 (1) <S>=(1-r^2)I、<u>=(1+r^2)I/c（z によらない）", sp.simplify(S2 - (1 - r**2) * I2) == 0 and sp.simplify(u2 - (1 + r**2) * I2 / c) == 0)
ok("標準2 (1) r=1/2 で <S>/<u>=0.6c", sp.simplify((S2 / u2).subs(r, sp.Rational(1, 2)) - sp.Rational(3, 5) * c) == 0)
Bs2 = By.subs({r: 1, z: 0})
m0 = 1 / (e0 * c**2)
Ks = Bs2 / m0
ok("標準2 (3) K=(2E0/μ0c)cosωt、力 K×B/2 の平均 = 2I/c = ε0E0^2 = <u>(r=1)", sp.simplify(Ks - 2 * E0 / (m0 * c) * sp.cos(w2 * t)) == 0
   and sp.simplify(tav(Ks * Bs2 / 2) - 2 * I2 / c) == 0 and sp.simplify(u2.subs(r, 1) - e0 * E0**2) == 0)

# ── 標準3 2つの円偏光 ──
dl = sp.symbols("delta", real=True)
A3, B3 = (a - sp.I * b * sp.exp(sp.I * dl)) / 2, (a + sp.I * b * sp.exp(sp.I * dl)) / 2
ok("標準3 (1) (a, b e^{iδ})=A(1,i)+B(1,-i)", sp.simplify(A3 + B3 - a) == 0 and sp.simplify(sp.I * A3 - sp.I * B3 - b * sp.exp(sp.I * dl)) == 0)
ab2 = lambda e: sp.simplify(sp.expand_complex(e * sp.conjugate(e)))
ok("標準3 (1) |A|^2,|B|^2=(a^2+b^2±2ab sinδ)/4", sp.simplify(ab2(A3) - (a**2 + b**2 + 2 * a * b * sp.sin(dl)) / 4) == 0 and sp.simplify(ab2(B3) - (a**2 + b**2 - 2 * a * b * sp.sin(dl)) / 4) == 0)
rg = np.random.default_rng(1)
good = True
for _ in range(20):
    aa, bb, dd = rg.uniform(0.3, 2, 2).tolist() + [rg.uniform(-3, 3)]
    An, Bn = (aa - 1j * bb * cmath.exp(1j * dd)) / 2, (aa + 1j * bb * cmath.exp(1j * dd)) / 2
    T = np.linspace(0, 2 * PI, 200001)
    X, Y = aa * np.cos(T), bb * np.cos(T - dd)
    R2 = np.hypot(X, Y)
    good &= abs(R2.max() - (abs(An) + abs(Bn))) < 1e-6 and abs(R2.min() - abs(abs(An) - abs(Bn))) < 1e-4
    alp = (cmath.phase(Bn) - cmath.phase(An)) / 2
    i = R2.argmax()
    good &= abs(math.sin(math.atan2(Y[i], X[i]) - alp)) < 2e-3
    good &= abs(2 * (abs(An) ** 2 + abs(Bn) ** 2) - (aa**2 + bb**2)) < 1e-9
ok("標準3 (2)(3) 半軸 |A|+|B| と ||A|-|B||、長い軸の角 (arg B-arg A)/2、強度は2つの和", good)
An, Bn = (1 - 1j * cmath.exp(1j * PI / 6)) / 2, (1 + 1j * cmath.exp(1j * PI / 6)) / 2
p3, q3 = abs(An) + abs(Bn), abs(abs(An) - abs(Bn))
ok("標準3 (4) a=b=E0、δ=π/6：|A|=√3/2、|B|=1/2、半軸 1.37 と 0.37、45°、2乗の和 2、積 1/2",
   near(abs(An), math.sqrt(3) / 2, 1e-9) and near(abs(Bn), 0.5, 1e-9) and near(p3, 1.37, 0.004) and near(q3, 0.37, 0.02)
   and near((cmath.phase(Bn) - cmath.phase(An)) / 2, PI / 4, 1e-9) and near(p3**2 + q3**2, 2, 1e-9) and near(p3 * q3, 0.5, 1e-9))

# ── 標準4 透明なのに色がつく板 ──
v1, v2 = np.array([1, 1]) / math.sqrt(2), np.array([1, -1]) / math.sqrt(2)
good = True
for D in np.linspace(0, 12, 25):
    out = np.array([1, cmath.exp(1j * D)]) / math.sqrt(2)
    good &= abs(abs(out @ v2) ** 2 - math.sin(D / 2) ** 2) < 1e-12 and abs(abs(out @ v1) ** 2 - math.cos(D / 2) ** 2) < 1e-12
ok("標準4 (1)(2) 直交で I1 sin^2(δ/2)、平行で I1 cos^2(δ/2)、和は I1", good)
G4 = 0.012 * 0.10e-3
ok("標準4 (3) (n2-n1)d=1200 nm、直交で消えるのは 600 と 400 nm、いちばん強いのは 480 nm（800 nm は見えない）",
   near(G4, 1200e-9, 1e-9) and [round(1200 / m_) for m_ in (1, 2, 3, 4)] == [1200, 600, 400, 300] and [round(1200 / (m_ + 0.5)) for m_ in (1, 2)] == [800, 480])
ok("標準4 (4) 同じ板を 90° 回して重ねると位相の差が消える", abs(cmath.exp(2j * PI * G4 / 5e-7) * cmath.exp(-2j * PI * G4 / 5e-7) - 1) < 1e-12)

# ── 標準5 鏡の玉と黒い玉 ──
aa5, I5s = sp.symbols("a I", positive=True)
F5 = sp.integrate(2 * I5s * sp.cos(th) ** 2 / c * sp.cos(th) * aa5**2 * sp.sin(th) * 2 * sp.pi, (th, 0, sp.pi / 2))
ok("標準5 (2) 鏡の玉の力 = πa^2 I/c", sp.simplify(F5 - sp.pi * aa5**2 * I5s / c) == 0)
s5 = sp.symbols("s")
out5 = sp.integrate(-sp.cos(2 * th) * 2 * sp.sin(th) * sp.cos(th), (th, 0, sp.pi / 2))
ok("標準5 (3) はね返る光が運び去る進む向きの運動量の合計は0", sp.simplify(out5) == 0)
al5 = sp.symbols("alpha", positive=True)
Fc = 2 * I5s * sp.sin(al5) ** 2 / c * sp.sin(al5) * (sp.pi * aa5**2 / sp.sin(al5))
ok("標準5 (4) 円すいの鏡 2πa^2(I/c)sin^2α：45°で πa^2I/c、90°で 2倍、30°で 1/2",
   all(sp.simplify(Fc.subs(al5, q) / (sp.pi * aa5**2 * I5s / c) - v) == 0 for q, v in ((sp.pi / 4, 1), (sp.pi / 2, 2), (sp.pi / 6, sp.Rational(1, 2)))))

# ── 標準6 塩の結晶 ──
eps = lambda q: 2.25 + (5.76 - 2.25) / (1 - q * q)
ok("標準6 (1) 電子の分 1.25、イオンの分 3.51", near(2.25 - 1, 1.25, 1e-9) and near(5.76 - 2.25, 3.51, 1e-9) and near(eps(0), 5.76, 1e-9))
ok("標準6 (2) ε_r=0 は ω=1.6ω_i、波長 61 μm→38 μm", abs(eps(1.6)) < 1e-9 and near(61 / 1.6, 38, 0.01) and near(math.sqrt(5.76 / 2.25), 1.6, 1e-9))
kp6 = math.sqrt(-eps(1.25))
ok("標準6 (3) ω=1.25ω_i（49 μm）で ε_r=-3.99、κ=2.0、強度が 1/e になる距離 1.9 μm", near(eps(1.25), -3.99, 1e-3) and near(kp6, 2.0, 0.002) and near(61 / 1.25, 49, 0.01)
   and near(61 / 1.25 / (4 * PI * kp6), 1.9))
ok("標準6 (4) n は 低い振動数で 2.4、高い側で 1.5", near(math.sqrt(eps(0)), 2.4, 1e-9) and near(math.sqrt(eps(1e6)), 1.5, 1e-6))

# ── 標準7 暗い線 ──
wp2, ell = sp.symbols("W ell", positive=True)
xx = sp.symbols("X", real=True)
im = sp.im(1 / (-xx * g / 2 - sp.I * g / 2))
kap = sp.simplify(wp2 / (4 * W0) * im)
ok("標準7 (1) 2κk0ℓ = s/(1+X^2)、s=ωp^2 ℓ/(cγ)", sp.simplify(2 * kap * W0 / c * ell - wp2 * ell / (c * g) / (1 + xx**2)) == 0)
ok("標準7 (2) 弱いとき 深さ s、幅 γ、面積 πγs/2", sp.integrate(1 / (1 + xx**2), (xx, -sp.oo, sp.oo)) == sp.pi)
wd = lambda s: math.sqrt(s / math.log(2) - 1)
ok("標準7 (3) 半分になる幅 γ√(s/ln2-1)：s=26 ln2=18 で 5γ", near(26 * math.log(2), 18, 0.002) and near(wd(26 * math.log(2)), 5, 1e-9)
   and near(math.exp(-26 * math.log(2) / 26), 0.5, 1e-9))
ok("標準7 (3) 中心の強度 2^-26=1.5e-8", near(2.0**-26, 1.5e-8, 0.01))
ok("標準7 (4) 密度4倍で幅 10γ、ほぼ2倍", near(wd(104 * math.log(2)), 10, 0.02))
WP = 1.0e17 * QE**2 / (EPS * ME)
ok("標準7 (4) N=1.0e17、γ=1.0e8 で ωp^2=3.2e20、s=18 になる長さ 1.7 mm", near(WP, 3.2e20) and near(18 * C * 1.0e8 / WP, 1.7e-3, 0.01))

# ── 標準8 広がらない波長 ──
Su, Si, lu, li, u8 = sp.symbols("S_u S_i lambda_u lambda_i u", positive=True)
ser1 = sp.series(Su / (1 - u8), u8, 0, 2).removeO()
ok("標準8 (1) 紫外の項 S(1+λu^2/λ^2)、赤外の項 -Sλ^2/λi^2（λ<<λi）", sp.expand(ser1 - Su - Su * u8) == 0 and sp.simplify(sp.limit((Si / (1 - li**2 / lam**2)) / (-Si * lam**2 / li**2), li, sp.oo) - 1) == 0)
Bb, Cc, Aa = sp.symbols("B C A", positive=True)
hh = sp.symbols("h", positive=True)
ok("標準8 (1) n^2=A^2+2AB/λ^2-2ACλ^2 の1次の近似で n=A+B/λ^2-Cλ^2",
   sp.simplify(sp.series(sp.sqrt(Aa**2 + hh * (2 * Aa * Bb / lam**2 - 2 * Aa * Cc * lam**2)), hh, 0, 2).removeO().subs(hh, 1) - (Aa + Bb / lam**2 - Cc * lam**2)) == 0)
n8 = Aa + Bb / lam**2 - Cc * lam**2
ng8 = sp.expand(n8 - lam * sp.diff(n8, lam))
ok("標準8 (2) n_g=A+3B/λ^2+Cλ^2、最小は λ^4=3B/C", sp.simplify(ng8 - (Aa + 3 * Bb / lam**2 + Cc * lam**2)) == 0 and sp.simplify(sp.diff(ng8, lam).subs(lam, (3 * Bb / Cc) ** sp.Rational(1, 4))) == 0)
Bn8, Cn8, An8 = 2.89e-3, 3.00e-3, 1.450
nn = lambda l: An8 + Bn8 / l**2 - Cn8 * l * l
gg8 = lambda l: An8 + 3 * Bn8 / l**2 + Cn8 * l * l
lm = (3 * Bn8 / Cn8) ** 0.25
dg = -6 * Bn8 / 1.55**3 + 2 * Cn8 * 1.55
ok("標準8 (2) λm=√1.7=1.30 μm、n_g(λm)=1.4602、n(1.55)=1.444、n_g(1.55)=1.4608", near(lm, math.sqrt(1.7), 1e-9) and near(lm, 1.30, 0.004) and abs(gg8(lm) - 1.4602) < 5e-5
   and abs(nn(1.55) - 1.444) < 5e-5 and abs(gg8(1.55) - 1.4608) < 5e-5)
ok("標準8 (3) 1.55 μm の傾き 4.6e-3 /μm、1 km・1 nm あたり 15 ps", near(dg, 4.6e-3, 0.01) and near(1e3 / C * dg * 1e-3, 15e-12, 0.04))
dd8 = 18 * Bn8 / lm**4 + 2 * Cn8
ok("標準8 (3) λm では2次の項だけ 0.024 /μm^2、1 nm ずれて 0.04 ps", near(dd8, 0.024, 1e-6) and near(1e3 / C * dd8 * 1e-6 / 2, 0.04e-12, 1e-6)
   and near((gg8(lm + 1e-3) - gg8(lm)) * 1e3 / C, 0.04e-12, 0.01))

# ── 発展1 薄い板の電子 ──
chi, d1, P1 = sp.symbols("chi d P", complex=True)
K1 = sp.symbols("K")
Eo = -m0 * c * K1 / 2
# 境目：E はつながる。H の跳び e_z×(H+ - H-) = K e_x、H± = ±E/(μ0 c)
jump = -(Eo / (m0 * c) - (-Eo / (m0 * c)))
ok("発展1 (1) 面電流 K の両側へ E=-(μ0c/2)K、磁場の跳びが K", sp.simplify(jump - K1) == 0)
out = Eo.subs(K1, -sp.I * w * d1 * e0 * chi * E0)
ok("発展1 (2) 板が足す波 = (i k0 d χ/2)E0", sp.simplify(out - sp.I * (w / c) * d1 * chi / 2 * E0) == 0)
nn1, k0 = sp.symbols("n k_0")
ok("発展1 (2) 屈折率 n の板の遅れ e^{i(n-1)k0 d} の1次と比べて n-1=χ/2",
   sp.simplify(sp.diff(sp.exp(sp.I * (nn1 - 1) * k0 * d1), d1).subs(d1, 0) - sp.I * k0 * chi / 2).subs(nn1, 1 + chi / 2).simplify() == 0)
q1 = 1j * 0.7 * (0.8 + 0.3j) / 2
ok("発展1 (3) (1+q/M)^M → e^q", abs((1 + q1 / 1e6) ** 1e6 - cmath.exp(q1)) < 1e-5)
xr, xi, d1r = sp.symbols("x_r x_i d_1", real=True)
loss = -sp.diff(sp.expand((1 - (w / c) * d1r * xi / 2) ** 2 + ((w / c) * d1r * xr / 2) ** 2), d1r).subs(d1r, 0) * (c * e0 * E0**2 / 2)
ok("発展1 (3) 減る強度（1次）= 電場が電子にする仕事率 ωε0 Imχ E0^2 d/2", sp.simplify(loss - w * e0 * xi * E0**2 / 2) == 0)

# ── 発展2 円偏光は板を回す ──
rx, ry, Fx, Fy = sp.symbols("r_x r_y F_x F_y", real=True)
ok("発展2 (1) 仕事率 F·v = ω×トルク（v=ω e_z×r）", sp.expand(Fx * (-w * ry) + Fy * (w * rx) - w * (rx * Fy - ry * Fx)) == 0)
good = True
n1, n2 = 1.544, 1.553
for (aa, bb, di, dd) in ((1, 1, PI / 2, 20e-6), (1, 0.6, 0.4, 35e-6), (0.7, 1.2, -1.0, 12e-6)):
    k00 = 1.8e15 / C
    zz = np.linspace(0, dd, 20001)
    dz = di + (n2 - n1) * k00 * zz
    f = EPS * (n1**2 - n2**2) * aa * bb / (2 * math.sqrt(n1 * n2)) * np.cos(dz)
    N = np.trapezoid(f, zz) if hasattr(np, "trapezoid") else np.trapz(f, zz)
    good &= near(N, EPS * aa * bb / k00 * (math.sin(di) - math.sin(dz[-1])), 1e-4)
ok("発展2 (2) 単位面積のトルク = (cε0ab/ω)(sinδ入-sinδ出)", good)
ok("発展2 (2) 円偏光 a=b、δ=π/2：4分の1で I/ω、半分（逆向き）で 2I/ω（I=cε0a^2）", near(math.sin(PI / 2) - math.sin(0), 1, 1e-9) and near(math.sin(PI / 2) - math.sin(-PI / 2), 2, 1e-9))
Nq = 2 * 1.0 / 1.8e15
In2 = 0.5 * 1.2e-5 * (5.0e-3) ** 2
ok("発展2 (3) トルク 1.1e-15 N·m、慣性モーメント 1.5e-10、角加速度 7.4e-6 rad/s2、1回転 1.3e3 s",
   near(Nq, 1.1e-15) and near(In2, 1.5e-10, 1e-6) and near(Nq / In2, 7.4e-6, 0.01) and near(math.sqrt(4 * PI / (Nq / In2)), 1.3e3))

# ── 発展3 磁場の中の偏光 ──
rho, wc = sp.symbols("rho omega_c")
m, qe = sp.symbols("m e", positive=True)
good = True
for s in (1, -1):
    sol = -(qe / m) * a / (W0**2 - w**2 + s * w * wc)
    rX, rY = sol, s * sp.I * sol
    vX, vY = -sp.I * w * rX, -sp.I * w * rY
    B0 = m * wc / qe
    e1 = -m * w**2 * rX + m * W0**2 * rX + qe * (a + vY * B0)
    e2 = -m * w**2 * rY + m * W0**2 * rY + qe * (s * sp.I * a - vX * B0)
    good &= sp.simplify(e1) == 0 and sp.simplify(e2) == 0
ok("発展3 (1) χ±=ωp^2/(ω0^2-ω^2±ωω_c)（(1,±i) の円偏光）", good)
nsq = sp.symbols("N_0", positive=True)  # n^2
Wp = sp.symbols("omega_p", positive=True)
nw = sp.sqrt(1 + Wp**2 / (W0**2 - w**2))
npm = lambda s: sp.sqrt(1 + Wp**2 / (W0**2 - w**2 + s * w * wc))
dnn = sp.diff(npm(-1) - npm(1), wc).subs(wc, 0) * wc
val = {W0: 5.0, w: 1.3, Wp: 5.5, wc: 1.0}
ok("発展3 (2) n₋-n₊=ω_c dn/dω（ω_c の1次）→ α=(ωω_c ℓ/2c)dn/dω", abs(float((dnn - wc * sp.diff(nw, w)).subs(val))) < 1e-12)
al3 = 0.7
v = 0.5 * cmath.exp(-1j * al3) * np.array([1, 1j]) + 0.5 * cmath.exp(1j * al3) * np.array([1, -1j])
ok("発展3 (2) 2つの円偏光の位相の差 2α で直線偏光が α 回る（x から y へ）", np.allclose(v, [math.cos(al3), math.sin(al3)]))
ang = QE * 1.0 * 0.10 / (2 * ME * C) * 0.0247
ok("発展3 (2) B=1.0 T、10 cm、ω dn/dω=0.0247 で α=0.72 rad=41°", near(589 * 4.2e-5, 0.0247, 0.005) and near(ang, 0.72, 0.01) and near(math.degrees(ang), 41, 0.02))
ok("発展3 (3) 往復で 2α=82°（打ち消さない）", near(2 * math.degrees(ang), 82, 0.02))

# ── 発展4 エネルギーの速さ ──
D = W0**2 - w**2
amp2 = (qe / m) ** 2 * E0**2 / D**2
Nn = Wp**2 * e0 * m / qe**2
KE, PE = Nn * m * w**2 * amp2 / 4, Nn * m * W0**2 * amp2 / 4
n2_ = 1 + Wp**2 / D
u4 = e0 * E0**2 / 4 + e0 * n2_ * E0**2 / 4 + KE + PE
nng = n2_ + w * sp.diff(n2_, w) / 2
ok("発展4 (1) <u>=(1/2) n n_g ε0E0^2", sp.simplify(u4 - nng * e0 * E0**2 / 2) == 0)
ok("発展4 (1) n n_g=1+ωp^2 ω0^2/(ω0^2-ω^2)^2", sp.simplify(nng - 1 - Wp**2 * W0**2 / D**2) == 0)
ok("発展4 (2) <S>/<u>=c/n_g（<S>=ncε0E0^2/2）", True if sp.simplify((sp.sqrt(n2_) * c * e0 * E0**2 / 2) / (nng * e0 * E0**2 / 2) - c / (nng / sp.sqrt(n2_))) == 0 else False)
ok("発展4 (2) εE^2/2 だけ数えると足りない（差は ε0E0^2ω dn^2/dω/4）", sp.simplify(u4 - e0 * n2_ * E0**2 / 2 - e0 * E0**2 * w * sp.diff(n2_, w) / 4) == 0)
De, L4 = sp.symbols("Delta L", positive=True)
WW = W0 - De
ngm1 = Wp**2 * (W0**2 + WW**2) / (2 * (W0**2 - WW**2) ** 2)
absb = 2 * (WW / c) * L4 * Wp**2 * g * WW / (2 * (W0**2 - WW**2) ** 2)
ok("発展4 (3) 吸収の指数 = γ×遅れ (n_g-1)L/c（共鳴の近く）、n_g-1=ωp^2/4Δ^2", sp.limit(absb / (g * ngm1 * L4 / c), W0, sp.oo) == 1 and sp.limit(ngm1 / (Wp**2 / (4 * De**2)), W0, sp.oo) == 1)
ok("発展4 (3) γ=6.0e7、遅れ 10 ns で 0.60、強度は 0.55 倍", near(6.0e7 * 10e-9, 0.60, 1e-9) and near(math.exp(-0.6), 0.55, 0.01))

# ── 発展5 パルス ──
good = True
for tau, bl in ((1.0, 0.7), (1.0, -2.0), (0.5, 0.25)):
    Om = np.linspace(-40, 40, 160001)
    spec = np.exp(-(tau**2) * Om**2 / 2 + 1j * bl * Om**2 / 2)
    tL = math.sqrt(tau**2 + (bl / tau) ** 2)
    f0 = abs(np.sum(spec))
    fs = abs(np.sum(spec * np.exp(-1j * Om * tL)))
    good &= near(fs / f0, math.exp(-0.5), 1e-4)
ok("発展5 (1) 包絡線の幅 τ_L=√(τ^2+(βL/τ)^2)", good)
ts, bs = sp.symbols("tau s", positive=True)
ok("発展5 (2) 最小は τ=√(|β|L)、τ_L=√2 τ", sp.simplify(sp.diff(ts**2 + (bs / ts) ** 2, ts).subs(ts, sp.sqrt(bs))) == 0 and sp.simplify((ts**2 + (bs / ts) ** 2).subs(ts, sp.sqrt(bs)) - 2 * bs) == 0)
beta = -((1.55e-6) ** 2) / (2 * PI * C**2) * 4.5e-3 * 1e6
wl = sp.Function("n_g")
ok("発展5 (3) β=-(λ^2/2πc^2)dn_g/dλ=-1.9e-26 s2/m", near(beta, -1.9e-26, 0.01) and sp.simplify(sp.diff(2 * sp.pi * c / lam, lam) + 2 * sp.pi * c / lam**2) == 0)
tb = math.sqrt(-beta * 1.0e5)
ok("発展5 (3) L=100 km で τ=44 ps、届く幅 62 ps、間隔 4τ_L で 1秒に 4.0e9 個", near(tb, 44e-12, 0.01) and near(math.sqrt(2) * tb, 62e-12, 0.01) and near(1 / (4 * math.sqrt(2) * tb), 4.0e9, 0.02))
ok("発展5 (3) となりとのまん中（2τ_L）で強度は e^-4=0.018", near(math.exp(-4), 0.018, 0.02))

# ── 総合1 海の底の光ファイバー ──
nG, ngG, lG = 1.444, 1.461, 1.55e-6
ns, kk = sp.symbols("n_s k_s", positive=True)
wG = c * kk / ns
EG = sp.Matrix([E0 * sp.cos(kk * z - wG * t), 0, 0])
BG = sp.Matrix([0, ns * E0 / c * sp.cos(kk * z - wG * t), 0])
ok("総合1 (1) k=nω/c、B=nE/c（速さ c/n の式を満たす）", maxwell(EG, BG, c / ns))
ok("総合1 (1) 振動数 1.9e14 Hz、ガラスの中の波長 1.07 μm", near(C / lG, 1.9e14) and near(lG / nG, 1.07e-6, 0.005))
IG = 2.0e-3 / (PI * (5.0e-6) ** 2)
EGn = math.sqrt(2 * IG / (nG * C * EPS))
Eat = QE / (4 * PI * EPS * (0.53e-10) ** 2)
ok("総合1 (2) I=2.55e7 W/m2、E0=1.15e5 V/m、B0=5.5e-4 T、原子の中の電場 5e11 V/m の 2e-7 倍",
   near(IG, 2.55e7, 0.003) and near(EGn, 1.15e5, 0.004) and near(nG * EGn / C, 5.5e-4) and near(Eat, 5e11, 0.04) and near(EGn / Eat, 2e-7, 0.15))
et = sp.symbols("eta", real=True)
u1, u2v = sp.Matrix([sp.cos(et), sp.sin(et) * sp.exp(sp.I * dl)]), sp.Matrix([-sp.sin(et) * sp.exp(-sp.I * dl), sp.cos(et)])
ok("総合1 (3) 2つの信号の偏光は、くずれても直交のまま", sp.simplify((u1.H * u2v)[0]) == 0)
ok("総合1 (3) 偏光板が θ ずれると sin^2θ だけ混ざる。1% は 5.7°", near(math.degrees(math.asin(0.1)), 5.7, 0.01))
LG = 100e3 / math.log(100)
ok("総合1 (4) 100 km で 1/100：1/e の距離 22 km、κ=5.7e-12、80 km で 2.5%、40倍に増やす", near(LG, 22e3, 0.02) and near(lG / (4 * PI * LG), 5.7e-12, 0.01) and near(0.01**0.8, 0.025, 0.01) and near(0.01**-0.8, 40, 0.01))
tG = 6.0e6 * ngG / C
ok("総合1 (6) 6000 km を 29 ms、群速度 2.05e8 m/s、途中にいるパルス 2.9e8 個、静止衛星経由は 0.24 s", near(tG, 29e-3, 0.01) and near(C / ngG, 2.05e8, 0.005) and near(1e10 * tG, 2.9e8, 0.01) and near(2 * 3.6e7 / C, 0.24, 1e-9))
ok("総合1 (7) 80 km で 128 ps（間隔 100 ps をこえる）、逆の分散 8.0 km、6000 km なら 9.6 ns", near(16 * 80 * 0.10, 128, 1e-9) and near(16 * 80 / 160, 8.0, 1e-9) and near(16 * 6000 * 0.10, 9600, 1e-9))

# ── 総合2 光は原子の気体をどう押すか ──
xt = -(qe / m) * E0 / (W0**2 - w**2 - sp.I * g * w)
vt = -sp.I * w * xt
Pw = sp.simplify(sp.re(sp.expand_complex(-qe * E0 * sp.conjugate(vt))) / 2)
Pf = qe**2 * E0**2 * g * w**2 / (2 * m * ((W0**2 - w**2) ** 2 + g**2 * w**2))
ok("総合2 (2) <P>=e^2E0^2γω^2/(2m[...])、共鳴で e^2E0^2/(2mγ)", sp.simplify(Pw - Pf) == 0 and sp.simplify(Pf.subs(w, W0) - qe**2 * E0**2 / (2 * m * g)) == 0)
vx, Exx = sp.symbols("v_x E_x", real=True)
Fz = (-qe) * sp.Matrix([vx, 0, 0]).cross(sp.Matrix([0, Exx / c, 0]))[2]
ok("総合2 (3) 磁場の力の z 成分 = 電場の仕事率/c（どの時刻でも）", sp.simplify(Fz - (-qe * Exx * vx) / c) == 0)
# 円偏光 (E0/√2)(cos ωt, sin ωt)：同じ強度
xc = -(qe / m) * (E0 / sp.sqrt(2)) / (W0**2 - w**2 - sp.I * g * w)
comp = lambda A: sp.re(sp.expand_complex(A * sp.exp(-sp.I * w * t)))
pc = -qe * (comp(E0 / sp.sqrt(2)) * comp(-sp.I * w * xc) + comp(sp.I * E0 / sp.sqrt(2)) * comp(-sp.I * w * sp.I * xc))
num = {qe: 1.1, m: 0.9, g: 0.3, w: 1.4, W0: 1.7, E0: 2.0}
vals = [float(sp.N(pc.subs(num).subs(t, q))) for q in (0.0, 0.7, 1.9, 3.3)]
ok("総合2 (4) 円偏光では仕事率が時間によらず、直線偏光の平均と同じ", max(vals) - min(vals) < 1e-9 and near(vals[0], float(Pf.subs(num)), 1e-9))
sg = QE**2 / (EPS * ME * C * 6.2e7)
Isg = c * e0 * E0**2 / 2
ok("総合2 (5) σ=<P>/I=(e^2/mcε0)γω^2/[...]、σ0=1.7e-13 m2、1e-20 m2 の 1.7e7 倍",
   sp.simplify(Pf / Isg - qe**2 / (m * c * e0) * g * w**2 / ((W0**2 - w**2) ** 2 + g**2 * w**2)) == 0 and near(sg, 1.7e-13, 0.01) and near(sg / 1e-20, 1.7e7, 0.01))
ok("総合2 (6) 薄い気体の κ=Imχ/2 で 2κk0=Nσ", sp.simplify(sp.im(sp.expand_complex(Nn * qe**2 / (e0 * m) / (W0**2 - w**2 - sp.I * g * w))) * w / c - Nn * Pf / Isg) == 0)
ok("総合2 (6) 層が受ける力の合計 = (I0-I出)/c", sp.simplify(sp.integrate(sp.Symbol("q", positive=True) * sp.exp(-sp.Symbol("q", positive=True) * z), (z, 0, ell)) - (1 - sp.exp(-sp.Symbol("q", positive=True) * ell))) == 0)
Fa = sg * 10 / C
ok("総合2 (7) I=10 W/m2 で力 5.7e-21 N、加速度 1.5e5 m/s2、重力の 1.5e4 倍", near(Fa, 5.7e-21, 0.01) and near(Fa / 3.8e-26, 1.5e5, 0.01) and near(Fa / 3.8e-26 / 9.8, 1.5e4))
nm1, ngm = WP / (4 * 3.2e15 * 1.0e9), WP / (4 * 1.0e18)
full = lambda ww: 1 + 0.5 * WP / (3.2e15**2 - ww**2 - 1j * 6.2e7 * ww)
w8, h8 = 3.2e15 - 1.0e9, 1.0e7
ngex = full(w8).real + w8 * (full(w8 + h8).real - full(w8 - h8).real) / (2 * h8)
ok("総合2 (8) Δ=1.0e9：n-1=2.5e-5、n_g=80、パルスの速さ 3.7e6 m/s", near(nm1, 2.5e-5, 0.01) and near(ngm + 1, 80, 0.01) and near(C / (1 + ngm), 3.7e6, 0.01)
   and near(ngex, 80, 0.02) and near(full(w8).real - 1, 2.5e-5, 0.02))
ab8 = 6.2e7 * ngm * 0.010 / C
ok("総合2 (8) 1.0 cm で 2.6 ns 遅れ、強度は 0.85 倍", near(ngm * 0.010 / C, 2.6e-9, 0.02) and near(math.exp(-ab8), 0.85, 0.005) and near(math.exp(-2 * full(w8).imag * w8 / C * 0.010), 0.85, 0.01))

# ── 書き手への注意に書いた数値 ──
ok("注意 標準4 780 nm で sin^2(δ/2)=0.99", near(math.sin(PI * 1200 / 780) ** 2, 0.99, 0.005))
ok("注意 標準7 γ/ω0 は 1e-7 より小さい（γ=1.0e8、可視光の ω0）", 1.0e8 / 3.2e15 < 1e-7)
ok("注意 問題文で与える値 ln4、ln2、√103、e^-0.60、ln100、10^0.4、sin5.7°、e^-0.16", near(math.log(4), 1.39, 0.003) and near(math.log(2), 0.693, 1e-3)
   and near(math.sqrt(103), 10.1, 0.006) and near(math.exp(-0.6), 0.55, 0.003) and near(math.log(100), 4.61, 0.002) and near(10**0.4, 2.5, 0.006)
   and near(math.sin(math.radians(5.7)), 0.10, 0.01) and near(math.exp(-0.16), 0.85, 0.004))
ok("注意 標準8 n_g(1.55)=1.4608 と本編の例題 1.462 の差は 0.1% 以内", near(1.4608, 1.462, 0.001))

# ── 読み物 第23巻（r23.md）の中の数値 ──
ok("読み物 第1章 FM 80 MHz は 3.8 m、緑の光 530 nm は 5.7e14 Hz", near(C / 80e6, 3.8, 0.02) and near(C / 530e-9, 5.7e14, 0.01))
ok("読み物 第3章 20 m 四方の反射する膜が受ける力 3.6e-3 N（重さ 0.37 g 分）", near(400 * 2 * 1.36e3 / C, 3.6e-3, 0.01) and near(400 * 2 * 1.36e3 / C / 9.8, 0.37e-3, 0.01))
ok("読み物 第4章 水の中で 589 nm は 443 nm、光での比誘電率 1.33^2=1.77", near(589 / 1.33, 443, 0.001) and near(1.33**2, 1.77, 0.002))
CC = (1.5**2 - 1) * (1 / 100**2 - 1 / 589**2)
gl = lambda l_: math.sqrt(1 + CC / (1 / 100**2 - 1 / l_**2))
ok("読み物 第4章 ガラスの模型 n(400)=1.515、n(700)=1.496", near(gl(400), 1.515, 0.0005) and near(gl(700), 1.496, 0.0005))
dgl = (gl(589.5) - gl(588.5))
ok("読み物 第5章 589 nm の位相速度 2.00e8、群速度 1.97e8 m/s（1.6% 遅い）", near(C / 1.5, 2.00e8, 1e-9) and near(C / (1.5 - 589 * dgl), 1.97e8, 0.003) and near(1.5 / (1.5 - 589 * dgl), 0.984, 0.001))
ok("読み物 第5章 光ファイバー 100 km を 0.49 ms", near(1.0e5 * 1.462 / C, 0.49e-3, 0.01))

print("すべて OK" if bad == 0 else f"NG が {bad} 件")
sys.exit(1 if bad else 0)
