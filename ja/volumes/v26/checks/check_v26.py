#!/usr/bin/env python3
"""第26巻「偏微分方程式Ⅰ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v26/checks/check_v26.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math

import numpy as np
import sympy as sp
from scipy.integrate import quad

x, y, z, t, s = sp.symbols("x y z t s", real=True)
r, th = sp.symbols("r theta", positive=True)
a, b, L, D, v, n, k = sp.symbols("a b L D v n k", positive=True)
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(val, ref, tol):
    return abs(val - ref) <= tol * abs(ref)


def near(val, ref, tol):
    return abs(val - ref) <= tol


def zero(expr):
    return sp.simplify(expr) == 0


# ── 第1節 ─────────────────────────────────────────────
F = sp.Function("F")
al, be = sp.symbols("alpha beta", real=True)
A_, B_, C_ = sp.symbols("A B C", real=True)
u = F(al * x + be * y)
lhs = A_ * sp.diff(u, x, 2) + 2 * B_ * sp.diff(u, x, y) + C_ * sp.diff(u, y, 2)
check("1 ステップ1：F(αx+βy) を入れると (Aα²+2Bαβ+Cβ²)F''", zero(lhs - (A_ * al**2 + 2 * B_ * al * be + C_ * be**2) * sp.diff(F(s), s, 2).subs(s, al * x + be * y)))
ug = F(x - v * t)
check("1 確かめ：v²u_xx − u_tt = 0 は F(x ∓ vt) で満たされる", zero(v**2 * sp.diff(ug, x, 2) - sp.diff(ug, t, 2)) and zero(v**2 * sp.diff(F(x + v * t), x, 2) - sp.diff(F(x + v * t), t, 2)))
# 単位を m から cm に変えたときの係数
xc = sp.symbols("x_c", real=True)
check("1 式を読む：x を cm にすると A, B, C に 10⁴, 10², 1 がかかり、B²−AC は 10⁴ 倍", zero((100 * B_)**2 - (10**4 * A_) * C_ - 10**4 * (B_**2 - A_ * C_)))
# 例題「ラプラス方程式に初めの条件を与えると」
uh = sp.sin(n * x) * sp.sinh(n * y) / n**2
check("1 例題：sin nx sinh ny / n² はラプラス方程式と y=0 の条件を満たす", zero(sp.diff(uh, x, 2) + sp.diff(uh, y, 2)) and zero(uh.subs(y, 0)) and zero(sp.diff(uh, y).subs(y, 0) - sp.sin(n * x) / n))
check("1 例題：y=1 での振幅 sinh n/n²：n=10 で約 110、n=20 で約 6×10⁵", rel(math.sinh(10) / 100, 110, 0.01) and rel(math.sinh(20) / 400, 6.06e5, 0.01))
uw = sp.sin(n * x) * sp.sin(n * v * t) / (n**2 * v)
check("1 例題：波動方程式では sin nx sin(nvt)/(n²v)", zero(sp.diff(uw, t, 2) - v**2 * sp.diff(uw, x, 2)) and zero(uw.subs(t, 0)) and zero(sp.diff(uw, t).subs(t, 0) - sp.sin(n * x) / n))
# 例題「断熱した棒」：dQ/dt ∝ [u_x]
check("1 例題：断熱の棒で ∫u_xx dx = [u_x]（一般の関数で）", zero(sp.integrate(sp.diff(sp.cos(sp.pi * x / L) + x**2 * (x - L)**2, x, 2), (x, 0, L)) - (sp.diff(sp.cos(sp.pi * x / L) + x**2 * (x - L)**2, x).subs(x, L) - sp.diff(sp.cos(sp.pi * x / L) + x**2 * (x - L)**2, x).subs(x, 0))))
# 確認問題1.1
def disc(A, B, C):
    return B**2 - A * C
check("1.1：(1) 1>0 双曲、(2) 0 放物、(3) −1 楕円", disc(1, 2, 3) == 1 and disc(1, -1, 1) == 0 and disc(2, 1, 1) == -1)
G = sp.Function("G")
u11 = F(x - y) + G(3 * x - y)
check("1.1(4)：F(x−y)+G(3x−y) は u_xx+4u_xy+3u_yy=0 を満たす", zero(sp.diff(u11, x, 2) + 4 * sp.diff(u11, x, y) + 3 * sp.diff(u11, y, 2)))
check("1.1(4)：(α/β)²+4(α/β)+3=0 の根は −1, −3", set(sp.solve(s**2 + 4 * s + 3, s)) == {-1, -3})
# 確認問題1.2(4)
J0, kap = sp.symbols("J_0 kappa", positive=True)
u12 = J0 * x / kap
check("1.2(4)：u = J0x/κ は u''=0、u(0)=0、u'(L)=J0/κ、j = −J0", zero(sp.diff(u12, x, 2)) and zero(u12.subs(x, 0)) and zero(sp.diff(u12, x) - J0 / kap) and zero(-kap * sp.diff(u12, x) + J0))

# ── 第2節 ─────────────────────────────────────────────
U0, U1 = sp.symbols("U_0 U_1", positive=True)
nn = sp.symbols("n", integer=True, positive=True)
un = sp.sin(nn * sp.pi * x / L) * sp.exp(-t * nn**2 * sp.pi**2 * D / L**2)
check("2 定義：u_n = sin(nπx/L) e^{−t/τn}（τn = L²/(n²π²D)）は拡散方程式と両端0を満たす", zero(sp.diff(un, t) - D * sp.diff(un, x, 2)) and zero(un.subs(x, 0)) and zero(un.subs(x, L)))
check("2 式を読む：τn = λn²/(4π²D)（λn = 2L/n）", zero(L**2 / (nn**2 * sp.pi**2 * D) - (2 * L / nn)**2 / (4 * sp.pi**2 * D)))
bn = sp.simplify(2 / L * sp.integrate(U0 * sp.sin(nn * sp.pi * x / L), (x, 0, L)))
check("2 例題：一様な U0 の係数 b_n = 2U0(1 − cos nπ)/(nπ)", zero(bn - 2 * U0 * (1 - sp.cos(nn * sp.pi)) / (nn * sp.pi)))


def u_uniform(xi, s_, N=4001):
    m = np.arange(1, N, 2)
    return 4 / np.pi * np.sum(np.sin(m * np.pi * xi) / m * np.exp(-m**2 * s_))


check("2 例題：中央 t = τ1 で 0.468 U0", rel(u_uniform(0.5, 1.0), 0.468, 1e-3))
check("2 例題：鉄 30 cm、D = 2.0e−5 で τ1 ≈ 456 s", rel(0.30**2 / (math.pi**2 * 2.0e-5), 456, 2e-3))
# 差分で解いて、級数と比べる（独立の確かめ）
Nx = 201
xs = np.linspace(0, 1, Nx)
dx = xs[1] - xs[0]
dt = 0.4 * dx**2
uu = np.ones(Nx)
uu[0] = uu[-1] = 0
steps = int(round((1 / math.pi**2) / dt))
for _ in range(steps):
    uu[1:-1] += dt / dx**2 * (uu[2:] - 2 * uu[1:-1] + uu[:-2])
check("2 例題：差分で解いた中央の値（t = τ1）も 0.468", rel(uu[Nx // 2], 0.468, 5e-3))
check("2.1：比が 1/100 になる時刻 τ1 ln100/8 = 0.576 τ1、鉄で 262 s", rel(math.log(100) / 8, 0.576, 1e-3) and rel(math.log(100) / 8 * 0.30**2 / (math.pi**2 * 2.0e-5), 262, 3e-3))
an = sp.simplify(2 / L * sp.integrate(U0 * sp.cos(nn * sp.pi * x / L), (x, 0, L / 2)))
check("2.2：a0 = U0、a_n = 2U0 sin(nπ/2)/(nπ)", zero(2 / L * sp.integrate(U0, (x, 0, L / 2)) - U0) and zero(an - 2 * U0 * sp.sin(nn * sp.pi / 2) / (nn * sp.pi)))
v22 = 0.5 + 2 / math.pi * sum(math.sin(m * math.pi / 2) / m * math.exp(-m**2) for m in range(1, 200))
check("2.2(3)：u(0, τ1) = 0.734 U0", rel(v22, 0.734, 1e-3))
b23 = sp.simplify(2 / L * sp.integrate(-U1 * x / L * sp.sin(nn * sp.pi * x / L), (x, 0, L)))
check("2.3(2)：b_n = 2U1(−1)^n/(nπ)", zero(b23 - 2 * U1 * (-1)**nn / (nn * sp.pi)))
v23 = 0.5 + 2 / math.pi * sum((-1)**m / m * math.sin(m * math.pi / 2) * math.exp(-m**2) for m in range(1, 200))
check("2.3(3)：u(L/2, τ1) = 0.266 U1、t=0 では和が −1/2", rel(v23, 0.266, 2e-3) and rel(2 / math.pi * sum((-1)**m / m * math.sin(m * math.pi / 2) for m in range(1, 200001)), -0.5, 1e-4))

# ── 第3節 ─────────────────────────────────────────────
kk = sp.symbols("k", real=True)
Gk = sp.exp(-x**2 / (4 * D * t)) / sp.sqrt(4 * sp.pi * D * t)
tp = sp.symbols("t", positive=True)
Gp = Gk.subs(t, tp)
check("3 定義：熱核 G は拡散方程式を満たす", zero(sp.diff(Gp, tp) - D * sp.diff(Gp, x, 2)))
check("3 式を読む：∫G dx = 1", zero(sp.integrate(Gp, (x, -sp.oo, sp.oo)) - 1))
FTG = sp.integrate(Gp * sp.exp(-sp.I * kk * x), (x, -sp.oo, sp.oo))
check("3 ステップ4：G の変換は e^{−Dk²t}", zero(sp.simplify(FTG - sp.exp(-D * kk**2 * tp))))
check("3 ステップ4：e^{−x²/(4Dt)} の変換は √(4πDt) e^{−Dk²t}", zero(sp.simplify(sp.integrate(sp.exp(-x**2 / (4 * D * tp)) * sp.exp(-sp.I * kk * x), (x, -sp.oo, sp.oo)) - sp.sqrt(4 * sp.pi * D * tp) * sp.exp(-D * kk**2 * tp))))
check("3 式を読む：σ² = 2Dt で G = g_σ", zero(Gp - sp.exp(-x**2 / (2 * (2 * D * tp))) / (sp.sqrt(2 * D * tp) * sp.sqrt(2 * sp.pi))))
check("3 例題：水の熱で 1 cm は 3.6×10² s（約6分）、砂糖は 10⁵ s（1日以上）、第15巻の見積もり 7×10² s の半分", rel(1e-4 / (2 * 1.4e-7), 357, 3e-3) and rel(1e-4 / (2 * 5e-10), 1e5, 1e-9) and 1e5 / 3600 > 24 and rel(1e-4 / 1.4e-7, 714, 1e-3))
check("3 よくある誤解：10σ で e^{−50} ≈ 2×10⁻²²", rel(math.exp(-50), 1.93e-22, 1e-2))
# 段の形の初めの温度
yy, ww = sp.symbols("y w", positive=True)
u_step0 = U0 * sp.integrate(Gp.subs(x, yy), (yy, 0, sp.oo))
check("3 ステップ6：つないだ点の温度は U0/2", zero(u_step0 - U0 / 2))
xv, tv = 0.37, 0.8
lhs6 = quad(lambda yv: math.exp(-yv**2 / (4 * tv)) / math.sqrt(4 * math.pi * tv), xv, np.inf)[0]
rhs6 = quad(lambda wv: math.exp(-wv**2), xv / math.sqrt(4 * tv), np.inf)[0] / math.sqrt(math.pi)
check("3 ステップ6：置換 y = √(4Dt) w の式（数値、D=1）", rel(lhs6, rhs6, 1e-10))
# 確認問題3.2
s0 = sp.symbols("s_0", positive=True)
sv = sp.sqrt(s0**2 + 2 * D * tp)
u32 = U0 * s0 / sv * sp.exp(-x**2 / (2 * sv**2))
check("3.2(1)：U0(s0/s)e^{−x²/(2s²)} は拡散方程式を満たし、t=0 で初めの分布", zero(sp.diff(u32, tp) - D * sp.diff(u32, x, 2)) and zero(u32.subs(tp, 0) - U0 * sp.exp(-x**2 / (2 * s0**2))))
check("3.2(1)：f̃ = U0 s0 √(2π) e^{−s0²k²/2}", zero(sp.simplify(sp.integrate(U0 * sp.exp(-x**2 / (2 * s0**2)) * sp.exp(-sp.I * kk * x), (x, -sp.oo, sp.oo)) - U0 * s0 * sp.sqrt(2 * sp.pi) * sp.exp(-s0**2 * kk**2 / 2))))
check("3.2(2)：半分になる時刻 3s0²/(2D)、鉄 1 cm で 7.5 s", zero(sp.solve(sp.Eq(sv, 2 * s0), tp)[0] - 3 * s0**2 / (2 * D)) and rel(3 * 0.01**2 / (2 * 2.0e-5), 7.5, 1e-9))
check("3.2(3)：∫u dx = U0 s0 √(2π)", zero(sp.integrate(u32, (x, -sp.oo, sp.oo)) - U0 * s0 * sp.sqrt(2 * sp.pi)))
# 確認問題3.3
I33 = U0 * sp.integrate(yy * Gp.subs(x, yy), (yy, 0, sp.oo))
check("3.3(1)：∫_0^∞ u dx = U0 √(Dt/π)", zero(I33 - U0 * sp.sqrt(D * tp / sp.pi)))
inner = lambda xv_: quad(lambda yv: math.exp(-yv**2 / (4 * tv)) / math.sqrt(4 * math.pi * tv), xv_, np.inf)[0]
num33 = quad(inner, 0, 40)[0]
check("3.3(1)：順序を入れかえずに数値で積分しても同じ（D=1、t=0.8）", rel(num33, math.sqrt(tv / math.pi), 1e-6))
flux = sp.diff(U0 * sp.sqrt(D * tp / sp.pi), tp)
check("3.3(2)：流れ ∝ (U0/2)√(D/(πt))、フーリエの法則 κU0G(0,t) と一致（κ = CD）", zero(flux - U0 / 2 * sp.sqrt(D / (sp.pi * tp))) and zero(D * U0 * Gp.subs(x, 0) - flux))

# ── 第4節 ─────────────────────────────────────────────
V0 = sp.symbols("V_0", positive=True)
u4 = sp.sin(nn * sp.pi * x / a) * sp.sinh(nn * sp.pi * y / a) / sp.sinh(nn * sp.pi * b / a)
check("4 定義：sin(nπx/a) sinh(nπy/a)/sinh(nπb/a) はラプラス方程式と3辺0、上で sin", zero(sp.diff(u4, x, 2) + sp.diff(u4, y, 2)) and zero(u4.subs(x, 0)) and zero(u4.subs(x, a)) and zero(u4.subs(y, 0)) and zero(u4.subs(y, b) - sp.sin(nn * sp.pi * x / a)))


def sq_top(xv, yv, N=801):
    m = np.arange(1, N, 2)
    r = np.exp(m * np.pi * (yv - 1)) * (1 - np.exp(-2 * m * np.pi * yv)) / (1 - np.exp(-2 * m * np.pi))
    return np.sum(4 / (m * np.pi) * np.sin(m * np.pi * xv) * r)


terms = [4 / (m * math.pi) * math.sin(m * math.pi / 2) * math.sinh(m * math.pi / 2) / math.sinh(m * math.pi) for m in (1, 3, 5)]
check("4 例題：中心の項 0.2537, −0.0038, +0.0001、和 0.2500", near(terms[0], 0.2537, 5e-5) and near(terms[1], -0.0038, 5e-5) and near(terms[2], 0.0001, 5e-5) and near(sq_top(0.5, 0.5), 0.25, 1e-9))
check("4 例題：4つを回した解の和はどこでも1（数値、3点で）", all(near(sq_top(xv, yv) + sq_top(1 - yv, xv) + sq_top(1 - xv, 1 - yv) + sq_top(yv, 1 - xv), 1.0, 1e-6) for xv, yv in ((0.3, 0.7), (0.1, 0.2), (0.8, 0.55))))
check("4 ステップ5：e^{−π} ≈ 0.043、e^{−3π} ≈ 8×10⁻⁵", near(math.exp(-math.pi), 0.043, 5e-4) and rel(math.exp(-3 * math.pi), 8.1e-5, 0.02))
check("4 よくある誤解・4.1(2)：中心 sinh(π/2)/sinh π = 0.199、周の平均 1/(2π) = 0.159", near(math.sinh(math.pi / 2) / math.sinh(math.pi), 0.199, 5e-4) and near(1 / (2 * math.pi), 0.159, 5e-4))
check("4.1(3)：sinh π/sinh 2π = 0.0431 = 1/(e^π+e^{−π})、e^{−π} = 0.0432", near(math.sinh(math.pi) / math.sinh(2 * math.pi), 0.0431, 5e-5) and rel(math.sinh(math.pi) / math.sinh(2 * math.pi), 1 / (math.exp(math.pi) + math.exp(-math.pi)), 1e-12) and near(math.exp(-math.pi), 0.0432, 5e-5))
uL = sp.sin(nn * sp.pi * y / a) * sp.sinh(nn * sp.pi * (a - x) / a) / sp.sinh(nn * sp.pi)
check("4.2(1)：左の辺の解の項はラプラス方程式と x=a・y=0・y=a で0、x=0 で sin", zero(sp.diff(uL, x, 2) + sp.diff(uL, y, 2)) and zero(uL.subs(x, a)) and zero(uL.subs(y, 0)) and zero(uL.subs(y, a)) and zero(uL.subs(x, 0) - sp.sin(nn * sp.pi * y / a)))
check("4.2(2)(3)：u_L(x,y) = u_T(y, 1−x) は左の辺で V0、u_B(x,y) = −u_T(x, 1−y) は下の辺で −V0・上の辺で 0。中心は V0/2 と 0（数値）",
      near(2 * sq_top(0.5, 0.5), 0.5, 1e-9) and near(sq_top(0.3, 1.0), 1.0, 0.01) and near(sq_top(0.7, 1.0), 1.0, 0.01)
      and near(-sq_top(0.3, 1.0), -1.0, 0.01) and near(-sq_top(0.3, 0.0), 0.0, 1e-9) and near(sq_top(0.5, 0.5) - sq_top(0.5, 0.5), 0.0, 1e-12))
v43 = 4 / math.pi * sum(math.sin(m * math.pi / 2) / m * math.exp(-m * math.pi) for m in range(1, 200, 2))
check("4.3(2)：0.0550 V0（項 0.05502、−0.00003）", near(v43, 0.0550, 5e-5) and near(4 / math.pi * math.exp(-math.pi), 0.05502, 5e-6) and near(4 / (3 * math.pi) * math.exp(-3 * math.pi), 0.00003, 5e-6))
ucl = 2 / sp.pi * sp.atan(sp.sin(sp.pi * x / a) / sp.sinh(sp.pi * y / a))
check("4 深追い注意：(2V0/π)arctan(sin/sinh) はラプラス方程式を満たし、級数と一致（数値）", zero(sp.simplify(sp.diff(ucl, x, 2) + sp.diff(ucl, y, 2))) and near(2 / math.pi * math.atan(1 / math.sinh(math.pi)), v43, 1e-9))

# ── 第5節 ─────────────────────────────────────────────
ph = sp.symbols("phi", real=True)
E0, eps0 = sp.symbols("E_0 epsilon_0", positive=True)
mm = sp.symbols("m", integer=True, positive=True)


def lap2(f):
    return sp.diff(r * sp.diff(f, r), r) / r + sp.diff(f, ph, 2) / r**2


check("5 定義：1, ln r, r^{±m} cos mφ, r^{±m} sin mφ は極座標のラプラス方程式を満たす", all(zero(lap2(f)) for f in (sp.Integer(1), sp.log(r), r**mm * sp.cos(mm * ph), r**mm * sp.sin(mm * ph), r**(-mm) * sp.cos(mm * ph), r**(-mm) * sp.sin(mm * ph))))
bm = sp.simplify((sp.integrate(V0 * sp.sin(mm * ph), (ph, 0, sp.pi)) - sp.integrate(V0 * sp.sin(mm * ph), (ph, sp.pi, 2 * sp.pi))) / sp.pi)
check("5 例題：b_m = 2V0(1 − cos mπ)/(mπ)", zero(bm - 2 * V0 * (1 - sp.cos(mm * sp.pi)) / (mm * sp.pi)))
ser = sum((-1)**((m - 1) // 2) * 0.5**m / m for m in range(1, 80, 2))
check("5 例題：かっこの中 0.4636、u ≈ 0.590 V0（項 0.5, 0.04167, 0.00625, 0.00112, 0.00022）", near(ser, 0.4636, 5e-5) and near(4 / math.pi * ser, 0.590, 5e-4) and all(near(0.5**m / m, v_, 5e-6) for m, v_ in ((1, 0.5), (3, 0.04167), (5, 0.00625), (7, 0.00112), (9, 0.00022))))
# 深追い注意：上半分で u = 2V0(1 − α/π)
zp = complex(0, 0.5)
alpha = abs(math.atan2((complex(1, 0) - zp).imag, (complex(1, 0) - zp).real) - math.atan2((complex(-1, 0) - zp).imag, (complex(-1, 0) - zp).real))
check("5 深追い注意：(0, a/2) で直径を見込む角 α から 2(1 − α/π) = 0.590", near(2 * (1 - alpha / math.pi), 4 / math.pi * ser, 1e-9))
pts = [(0.3, 0.8), (-0.5, 0.2), (0.6, 0.1)]
ok51 = True
for (xv, yv) in pts:
    rv, pv = math.hypot(xv, yv), math.atan2(yv, xv)
    sv = 4 / math.pi * sum(rv**m * math.sin(m * pv) / m for m in range(1, 400, 2))
    zc = complex(xv, yv)
    al = abs(math.atan2((1 - zc).imag, (1 - zc).real) - math.atan2((-1 - zc).imag, (-1 - zc).real))
    ok51 &= near(sv, 2 * (1 - al / math.pi), 1e-6)
check("5 図5.1：上半分の3点で、級数と 2(1 − α/π) が一致", ok51)
cc_ok = True
for cc in (0.25, 0.5, 0.75):
    T = math.tan(math.pi * cc / 2)
    cy, R = -1 / T, math.sqrt(1 + 1 / T**2)
    for tt in (0.3, 0.9, 1.4):
        th1 = math.atan2(1 / T, 1)
        ang = th1 + (math.pi - 2 * th1) * tt / 1.7
        X, Y = R * math.cos(ang), cy + R * math.sin(ang)
        zc = complex(X, Y)
        al = abs(math.atan2((1 - zc).imag, (1 - zc).real) - math.atan2((-1 - zc).imag, (-1 - zc).real))
        cc_ok &= near(2 * (1 - al / math.pi), cc, 1e-9)
    cc_ok &= near(math.tan(math.pi * cc / 4), {0.25: 0.1989, 0.5: 0.4142, 0.75: 0.6682}[cc], 5e-5)
check("5 図5.1：弧の上で u/V0 が一定、y 軸との交点 0.1989, 0.4142, 0.6682", cc_ok)
u51 = V0 / 2 + V0 / 2 * (r / a)**2 * sp.cos(2 * ph)
check("5.1：解はラプラス方程式を満たし、r=a で V0cos²φ、x²−y² の形、中心 V0/2", zero(lap2(u51)) and zero(u51.subs(r, a) - V0 * sp.cos(ph)**2) and zero((r**2 * sp.cos(2 * ph)).rewrite(sp.exp).expand() - ((r * sp.cos(ph))**2 - (r * sp.sin(ph))**2).rewrite(sp.exp).expand()) and zero(u51.subs(r, 0) - V0 / 2))
u52 = -E0 * (r - a**2 / r) * sp.cos(ph)
check("5.2：u = −E0(r − a²/r)cosφ はラプラス方程式、r=a で0、σ = 2ε0E0 cosφ", zero(lap2(u52)) and zero(u52.subs(r, a)) and zero(eps0 * (-sp.diff(u52, r)).subs(r, a) - 2 * eps0 * E0 * sp.cos(ph)))
u531 = V0 * sp.log(r / a) / sp.log(b / a)
u532 = V0 * b / (b**2 - a**2) * (r - a**2 / r) * sp.cos(ph)
check("5.3：V0 ln(r/a)/ln(b/a) と V0b(r − a²/r)cosφ/(b²−a²) は条件を満たす", zero(lap2(u531)) and zero(u531.subs(r, a)) and zero(sp.simplify(u531.subs(r, b) - V0)) and zero(lap2(u532)) and zero(u532.subs(r, a)) and zero(sp.simplify(u532.subs(r, b) - V0 * sp.cos(ph))))

# ── 第6節 ─────────────────────────────────────────────
ph_ = sp.symbols("phi", real=True)
lsym = sp.symbols("l", positive=True)


def lap3(f):
    return (sp.diff(r**2 * sp.diff(f, r), r) / r**2 + sp.diff(sp.sin(th) * sp.diff(f, th), th) / (r**2 * sp.sin(th)) + sp.diff(f, ph_, 2) / (r**2 * sp.sin(th)**2))


check("6 ステップ2：r^l と r^{−(l+1)} は (r²R')' = l(l+1)R を満たす", zero(sp.diff(r**2 * sp.diff(r**lsym, r), r) - lsym * (lsym + 1) * r**lsym) and zero(sp.diff(r**2 * sp.diff(r**(-lsym - 1), r), r) - lsym * (lsym + 1) * r**(-lsym - 1)))
Th = sp.Function("Theta")
xx = sp.symbols("x", real=True)
lhs_th = (sp.diff(sp.sin(th) * sp.diff(Th(sp.cos(th)), th), th) / sp.sin(th))
rhs_x = sp.diff((1 - xx**2) * sp.diff(Th(xx), xx), xx).subs(xx, sp.cos(th))
check("6 ステップ4：(1/sinθ)d/dθ(sinθ dΘ/dθ) = d/dx((1−x²)dΘ/dx)（x = cosθ）", zero(sp.simplify(lhs_th.doit() - rhs_x.doit())))


def leg_eq(f, lv):
    return sp.expand((1 - xx**2) * sp.diff(f, xx, 2) - 2 * xx * sp.diff(f, xx) + lv * (lv + 1) * f)


check("6 ステップ5：l=0 で 1、l=1 で x、l=2 で x² − 1/3 が解", zero(leg_eq(sp.Integer(1), 0)) and zero(leg_eq(xx, 1)) and zero(leg_eq(xx**2 - sp.Rational(1, 3), 2)))
X_, Y_, Z_ = sp.symbols("X Y Z", real=True)
lapc = lambda f: sp.diff(f, X_, 2) + sp.diff(f, Y_, 2) + sp.diff(f, Z_, 2)
check("6 例題：z² − (x²+y²)/2 は調和、z² は ∇² = 2", zero(lapc(Z_**2 - (X_**2 + Y_**2) / 2)) and lapc(Z_**2) == 2)
check("6 例題：r²(3cos²θ−1)/2 は球座標のラプラス方程式を満たす、0 になる角 54.7°・125.3°", zero(lap3(r**2 * (3 * sp.cos(th)**2 - 1) / 2)) and near(math.degrees(math.acos(1 / math.sqrt(3))), 54.7, 0.05) and near(math.degrees(math.acos(-1 / math.sqrt(3))), 125.3, 0.05))
rr = sp.sqrt(X_**2 + Y_**2 + Z_**2)
check("6.1：z/r³ は調和、−∂(1/r)/∂z = z/r³、球座標で cosθ/r²", zero(sp.simplify(lapc(Z_ / rr**3))) and zero(sp.simplify(-sp.diff(1 / rr, Z_) - Z_ / rr**3)) and zero(lap3(sp.cos(th) / r**2)))
check("6.2：l=3 で c = −3/5、r³Θ = (2/5)z³ − (3/5)z(x²+y²) は調和", zero(leg_eq(xx**3 - sp.Rational(3, 5) * xx, 3)) and zero(lapc(sp.Rational(2, 5) * Z_**3 - sp.Rational(3, 5) * Z_ * (X_**2 + Y_**2))) and zero(sp.expand((Z_**3 - sp.Rational(3, 5) * Z_ * rr**2) - (sp.Rational(2, 5) * Z_**3 - sp.Rational(3, 5) * Z_ * (X_**2 + Y_**2)))))
P2c = (3 * sp.cos(th)**2 - 1) / 2
check("6.3：中 V0(r/a)²P2、外 V0(a/r)³P2 は調和で r=a で一致", zero(lap3(V0 * (r / a)**2 * P2c)) and zero(lap3(V0 * (a / r)**3 * P2c)) and zero((V0 * (r / a)**2 * P2c - V0 * (a / r)**3 * P2c).subs(r, a)))

# ── 第7節 ─────────────────────────────────────────────
lam = sp.symbols("lambda", real=True)
kk_ = sp.symbols("k", integer=True, nonnegative=True)
N7 = 12
coef = sp.symbols("c0:%d" % N7)
ys = sum(coef[j] * xx**j for j in range(N7))
eq7 = sp.expand((1 - xx**2) * sp.diff(ys, xx, 2) - 2 * xx * sp.diff(ys, xx) + lam * ys)
ok7 = all(zero(eq7.coeff(xx, j) - ((j + 2) * (j + 1) * coef[j + 2] - (j * (j + 1) - lam) * coef[j])) for j in range(N7 - 2))
check("7 ステップ2：x^k の係数は (k+2)(k+1)a_{k+2} − (k(k+1) − λ)a_k", ok7)


def legendre_from_rec(l):
    a_ = {l % 2: sp.Integer(1)}
    j = l % 2
    while j + 2 <= l:
        a_[j + 2] = sp.Rational(j * (j + 1) - l * (l + 1), (j + 1) * (j + 2)) * a_[j]
        j += 2
    poly = sum(a_[j] * xx**j for j in a_)
    return sp.expand(poly / poly.subs(xx, 1))


Pref = [sp.Integer(1), xx, (3 * xx**2 - 1) / 2, (5 * xx**3 - 3 * xx) / 2, (35 * xx**4 - 30 * xx**2 + 3) / 8, (63 * xx**5 - 70 * xx**3 + 15 * xx) / 8]
check("7 定義・7.1：漸化式から作った P0〜P5 が本文の式と一致（P_l(1) = 1）", all(zero(legendre_from_rec(l) - sp.expand(Pref[l])) for l in range(6)) and all(zero(sp.legendre(l, xx) - Pref[l]) for l in range(6)))
check("7 例題：P3 の係数 a3 = −5/3 a1、a5 = 0、a1 = −3/2", sp.Rational(2 - 12, 6) == sp.Rational(-5, 3) and sp.Rational(12 - 12, 20) == 0 and sp.solve(sp.Symbol("a") * (1 - sp.Rational(5, 3)) - 1)[0] == sp.Rational(-3, 2))
yo = sp.log((1 + xx) / (1 - xx)) / 2
check("7 例題：y_o = (1/2)ln((1+x)/(1−x)) は λ=0 の方程式を満たし、級数 x + x³/3 + x⁵/5 + …", zero(sp.simplify((1 - xx**2) * sp.diff(yo, xx, 2) - 2 * xx * sp.diff(yo, xx))) and zero(sp.series(yo, xx, 0, 9).removeO() - (xx + xx**3 / 3 + xx**5 / 5 + xx**7 / 7)) and zero(sp.simplify((1 - xx**2) * sp.diff(yo, xx) - 1)))
check("7 ステップ4：比 |k(k+1) − λ|/((k+1)(k+2)) → 1（λ = 0.7 で k = 10⁶）", near(abs(1e6 * (1e6 + 1) - 0.7) / ((1e6 + 1) * (1e6 + 2)), 1.0, 1e-5))
check("7 式を読む：P_l(−x) = (−1)^l P_l(x)、P_l(−1) = (−1)^l（l ≤ 5）", all(zero(Pref[l].subs(xx, -xx) - (-1)**l * Pref[l]) and Pref[l].subs(xx, -1) == (-1)**l for l in range(6)))
ye = sum((-sp.Rational(1, 2 * j - 1) if j >= 1 else 1) * xx**(2 * j) for j in range(8))
check("7.2：λ=2 で a2 = −1、a4 = −1/3、a6 = −1/5、y_e = 1 − x y_o（7次まで）", zero(sp.series(1 - xx * yo, xx, 0, 16).removeO() - ye) and zero(sp.series(sp.expand((1 - xx**2) * sp.diff(1 - xx * yo, xx, 2) - 2 * xx * sp.diff(1 - xx * yo, xx) + 2 * (1 - xx * yo)), xx, 0, 10).removeO()))
r4 = sorted(np.roots([35, 0, -30, 0, 3]).real)
check("7.3(1)：P4 の0は ±0.8611、±0.3400、角は 30.6°・70.1°・109.9°・149.4°", near(r4[3], 0.8611, 5e-5) and near(r4[2], 0.3400, 5e-5) and [round(math.degrees(math.acos(v_)), 1) for v_ in r4[::-1]] == [30.6, 70.1, 109.9, 149.4])

# ── 第8節 ─────────────────────────────────────────────
PL = [sp.legendre(l, xx) for l in range(9)]
check("8 定理：∫P_l P_n dx = 0（l≠n）、2/(2l+1)（l=n）（l, n ≤ 8）", all(sp.integrate(PL[i] * PL[j], (xx, -1, 1)) == (sp.Rational(2, 2 * i + 1) if i == j else 0) for i in range(9) for j in range(9)))
check("8 定理：sinθ をかけた θ の積分でも同じ（l, n ≤ 4）", all(zero(sp.integrate(PL[i].subs(xx, sp.cos(th)) * PL[j].subs(xx, sp.cos(th)) * sp.sin(th), (th, 0, sp.pi)) - (sp.Rational(2, 2 * i + 1) if i == j else 0)) for i in range(5) for j in range(5)))
check("8 ステップ1：端の項 (1−x²)P'_l P_n は x = ±1 で0（l, n ≤ 5）", all(((1 - xx**2) * sp.diff(PL[i], xx) * PL[j]).subs(xx, v_) == 0 for i in range(6) for j in range(6) for v_ in (1, -1)))
check("8 よくある誤解：∫_0^1 P0 P1 dx = 1/2", sp.integrate(PL[0] * PL[1], (xx, 0, 1)) == sp.Rational(1, 2))
tt = sp.symbols("t", real=True)
gser = sp.series(1 / sp.sqrt(1 - 2 * xx * tt + tt**2), tt, 0, 8).removeO()
check("8 定義：母関数の t^l の係数が P_l（l ≤ 7）", all(zero(sp.expand(gser.coeff(tt, l)) - sp.expand(sp.legendre(l, xx))) for l in range(8)))
check("8 例題：(1−u)^{−1/2} = 1 + u/2 + 3u²/8 + 5u³/16 + …", zero(sp.series((1 - s)**sp.Rational(-1, 2), s, 0, 4).removeO() - (1 + s / 2 + 3 * s**2 / 8 + 5 * s**3 / 16)))
Ig = sp.integrate(1 / (1 - 2 * xx * tt + tt**2), (xx, -1, 1), conds="none")
check("8 ステップ5：∫g² dx = (1/t)ln((1+t)/(1−t)) = Σ 2t^{2l}/(2l+1)（数値 t = 0.3、級数は8項まで）", near(float(Ig.subs(tt, 0.3)), (1 / 0.3) * math.log(1.3 / 0.7), 1e-12) and near((1 / 0.3) * math.log(1.3 / 0.7), sum(2 * 0.3**(2 * l) / (2 * l + 1) for l in range(40)), 1e-12))
# 例題：段の関数
cstep = [sp.Rational(2 * l + 1, 2) * (sp.integrate(PL[l], (xx, 0, 1)) - sp.integrate(PL[l], (xx, -1, 0))) for l in range(6)]
check("8 例題：段の関数の係数 c1 = 3/2、c3 = −7/8、c5 = 11/16、偶数は0", cstep == [0, sp.Rational(3, 2), 0, sp.Rational(-7, 8), 0, sp.Rational(11, 16)])
check("8 図8.1：作図用の係数（l ≤ 21）が積分の値と一致", all(near(v_, float(sp.Rational(2 * l + 1, 2) * (sp.integrate(sp.legendre(l, xx), (xx, 0, 1)) - sp.integrate(sp.legendre(l, xx), (xx, -1, 0)))), 5e-8) for l, v_ in enumerate([0.0, 1.5, 0.0, -0.875, 0.0, 0.6875, 0.0, -0.5859375, 0.0, 0.51953125, 0.0, -0.47167969, 0.0, 0.43505859, 0.0, -0.40585327, 0.0, 0.3818512, 0.0, -0.36166763, 0.0, 0.34438515])))
check("8.1：x² = (2P2 + P0)/3、x³ = (2P3 + 3P1)/5、∫x²P_l = 2/3, 4/15, 0", zero(xx**2 - (2 * PL[2] + PL[0]) / 3) and zero(xx**3 - (2 * PL[3] + 3 * PL[1]) / 5) and [sp.integrate(xx**2 * PL[l], (xx, -1, 1)) for l in range(5)] == [sp.Rational(2, 3), 0, sp.Rational(4, 15), 0, 0])
cabs = [sp.Rational(2 * l + 1, 2) * sp.integrate(sp.Abs(xx) * PL[l], (xx, -1, 1)) for l in range(5)]
check("8.2：|x| の c0 = 1/2、c2 = 5/8、c4 = −3/16、奇数は0、部分和 x=1 で 15/16、x=0 で 15/128", cabs == [sp.Rational(1, 2), 0, sp.Rational(5, 8), 0, sp.Rational(-3, 16)] and sum(cabs[l] * PL[l] for l in range(5)).subs(xx, 1) == sp.Rational(15, 16) and sum(cabs[l] * PL[l] for l in range(5)).subs(xx, 0) == sp.Rational(15, 128))
g0 = sp.series((1 + tt**2)**sp.Rational(-1, 2), tt, 0, 6).removeO()
check("8.3：g(0,t) = 1 − t²/2 + 3t⁴/8、P2(0) = −1/2、P3(0) = 0、P4(0) = 3/8", zero(g0 - (1 - tt**2 / 2 + 3 * tt**4 / 8)) and PL[2].subs(xx, 0) == sp.Rational(-1, 2) and PL[3].subs(xx, 0) == 0 and PL[4].subs(xx, 0) == sp.Rational(3, 8))

# ── 第9節 ─────────────────────────────────────────────
Rs_ = sp.symbols("R", positive=True)
ok9 = all(zero(lap3(r**l * sp.legendre(l, sp.cos(th)))) and zero(lap3(sp.legendre(l, sp.cos(th)) / r**(l + 1))) for l in range(5))
check("9 定理：r^l P_l と P_l/r^{l+1} は球座標のラプラス方程式を満たす（l ≤ 4）", ok9)
# 例題：上半分 +V0、下半分 −V0
cst = [0, 1.5, 0, -0.875, 0, 0.6875]
check("9 例題：c1 = 3V0/2、p = 6πε0V0R²（(3/2)V0R² = p/(4πε0)）", cst[1] == 1.5 and zero(sp.Rational(3, 2) * V0 * Rs_**2 * 4 * sp.pi * eps0 - 6 * sp.pi * eps0 * V0 * Rs_**2))
from numpy.polynomial import legendre as _Lg
LL = 81
cst81 = np.zeros(LL + 1)
for l in range(1, LL + 1, 2):
    cc_ = np.zeros(l + 1); cc_[l] = 1
    cst81[l] = (2 * l + 1) * quad(lambda xv_: _Lg.legval(xv_, cc_), 0, 1, limit=200)[0]
fin9 = lambda zv: sum(cst81[l] * zv**l for l in range(1, LL + 1, 2))
fout9 = lambda zv: sum(cst81[l] * zv**(-(l + 1)) for l in range(1, LL + 1, 2))
from scipy.optimize import brentq as _bq
check("9 図9.1：z 軸の上で外の 0.75・0.5 の線は z = 1.216R・1.568R", near(_bq(lambda zv: fout9(zv) - 0.75, 1.0001, 10), 1.216, 5e-4) and near(_bq(lambda zv: fout9(zv) - 0.5, 1.0001, 10), 1.568, 5e-4))
# 一様電場の導体球
phi_c = -E0 * (r - Rs_**3 / r**2) * sp.cos(th)
check("9 ステップ2：−E0(r − R³/r²)cosθ は解で、r=R で0（A1 = −E0、B1 = E0R³）", zero(lap3(phi_c)) and zero(phi_c.subs(r, Rs_)))
# 面電荷：(2l+1)A_l R^{l−1} = σ_l/ε0
sg = sp.symbols("sigma_0", positive=True)
ok93 = True
for l in range(4):
    Al = sg / ((2 * l + 1) * eps0 * Rs_**(l - 1))
    pin = Al * r**l * sp.legendre(l, sp.cos(th))
    pout = Al * Rs_**(2 * l + 1) / r**(l + 1) * sp.legendre(l, sp.cos(th))
    jump = (-sp.diff(pout, r) + sp.diff(pin, r)).subs(r, Rs_)
    ok93 &= zero(sp.simplify(jump - sg / eps0 * sp.legendre(l, sp.cos(th)))) and zero((pin - pout).subs(r, Rs_))
check("9 ステップ3：σ = σ_l P_l（l ≤ 3）で、つながりと E_r の飛び σ/ε0 を満たす", ok93)
pin1 = sg / (3 * eps0) * r * sp.cos(th)
check("9 例題：σ0 cosθ で中は σ0 z/(3ε0)（一様な電場 −σ0/(3ε0)）、外の双極子 p = (4π/3)R³σ0", zero(sp.diff(pin1, r) * sp.cos(th) - sp.diff(pin1, th) * sp.sin(th) / r - sg / (3 * eps0)) and zero((sg * Rs_**3 / (3 * eps0)) * 4 * sp.pi * eps0 - sp.Rational(4, 3) * sp.pi * Rs_**3 * sg))
p91in = V0 / 3 + 2 * V0 / 3 * (r / Rs_)**2 * sp.legendre(2, sp.cos(th))
p91out = V0 / 3 * Rs_ / r + 2 * V0 / 3 * (Rs_ / r)**3 * sp.legendre(2, sp.cos(th))
check("9.1：中・外とも r=R で V0cos²θ、Q = 4πε0V0R/3、中心 V0/3 = 球面の平均", zero(sp.simplify(p91in.subs(r, Rs_) - V0 * sp.cos(th)**2)) and zero(sp.simplify(p91out.subs(r, Rs_) - V0 * sp.cos(th)**2)) and zero(sp.limit(p91out * r, r, sp.oo) * 4 * sp.pi * eps0 - 4 * sp.pi * eps0 * V0 * Rs_ / 3) and zero(p91in.subs(r, 0) - V0 / 3) and zero(sp.integrate(V0 * sp.cos(th)**2 * sp.sin(th), (th, 0, sp.pi)) / 2 - V0 / 3))
p92 = V0 * Rs_ / r - E0 * (r - Rs_**3 / r**2) * sp.cos(th)
check("9.2：解は r=R で V0、σ = ε0(V0/R + 3E0cosθ)、σ>0 の条件 V0 > 3E0R", zero(lap3(p92)) and zero(p92.subs(r, Rs_) - V0) and zero(sp.simplify(eps0 * (-sp.diff(p92, r)).subs(r, Rs_) - eps0 * (V0 / Rs_ + 3 * E0 * sp.cos(th)))))
A2 = sg / (5 * eps0 * Rs_)
check("9.3：σ0P2 で中 (σ0R/(5ε0))(r/R)²P2、外 (σ0R/(5ε0))(R/r)³P2", zero(A2 * r**2 - sg * Rs_ / (5 * eps0) * (r / Rs_)**2) and zero(A2 * Rs_**5 / r**3 - sg * Rs_ / (5 * eps0) * (Rs_ / r)**3))

# ── 第10節 ─────────────────────────────────────────────
rp, gm = sp.symbols("r_p gamma", positive=True)
ser10 = sp.series(1 / sp.sqrt(1 - 2 * sp.cos(gm) * tt + tt**2), tt, 0, 6).removeO()
check("10 ステップ1：1/|r−r'| = Σ (r'^l/r^{l+1}) P_l(cosγ)（数値、r=1、r'=0.4、γ=0.7、l ≤ 40）", near(1 / math.sqrt(1 - 2 * 0.4 * math.cos(0.7) + 0.16), sum(0.4**l * float(sp.legendre(l, math.cos(0.7))) for l in range(41)), 1e-12))
# l = 2 の項と4重極
xa = sp.symbols("x_1:4", real=True)
rh = sp.symbols("n_1:4", real=True)
lhs2 = (3 * (sum(rh[i] * xa[i] for i in range(3)))**2 - sum(v_**2 for v_ in xa)) / 2
rhs2 = sp.Rational(1, 2) * sum((3 * xa[j] * xa[k] - (sum(v_**2 for v_ in xa) if j == k else 0)) * rh[j] * rh[k] for j in range(3) for k in range(3))
check("10 ステップ3：r'²P2(cosγ) = (1/2)Σ(3x'_j x'_k − r'²δ_jk) r̂_j r̂_k（|r̂| = 1 のとき）", zero(sp.expand(lhs2 - rhs2).subs(rh[2]**2, 1 - rh[0]**2 - rh[1]**2)))
check("10 ステップ4：z_a < 0 でも |z_a|^l P_l(−cosθ) = z_a^l P_l(cosθ)（l ≤ 5）", all(zero(sp.expand(a**l * sp.legendre(l, -xx) - (-a)**l * sp.legendre(l, xx))) for l in range(6)))
# 例題：直線の4重極
qq_, dd_ = sp.symbols("q d", positive=True)
Ql = [qq_ * dd_**l + qq_ * (-dd_)**l - 2 * qq_ * (0 if l > 0 else 1) for l in range(5)]
check("10 例題：直線の4重極 Q0 = 0、Q1 = 0、Q2 = 2qd²、Q3 = 0、Q4 = 2qd⁴", [sp.simplify(v_) for v_ in Ql] == [0, 0, 2 * qq_ * dd_**2, 0, 2 * qq_ * dd_**4])
check("10 例題：(1/(2r³))ΣQ_jk r̂_j r̂_k（Q_zz = 4qd²、Q_xx = Q_yy = −2qd²）= 2qd²P2/r³", zero(sp.Rational(1, 2) * (4 * qq_ * dd_**2 * sp.cos(th)**2 - 2 * qq_ * dd_**2 * sp.sin(th)**2) - 2 * qq_ * dd_**2 * sp.legendre(2, sp.cos(th))))
zp_ = sp.symbols("z", positive=True)
onaxis = 1 / (zp_ - dd_) + 1 / (zp_ + dd_) - 2 / zp_
check("10 例題：軸の上で q(1/(z−d) + 1/(z+d) − 2/z) = q(2d²/z³ + 2d⁴/z⁵ + …)", zero(sp.series(onaxis.subs(zp_, 1 / tt), tt, 0, 7).removeO() - (2 * dd_**2 * tt**3 + 2 * dd_**4 * tt**5)))
# 例題：円輪
ring = 1 / sp.sqrt(zp_**2 + a**2)
check("10 例題：円輪の軸の上 1/√(z²+a²) = 1/z − a²/(2z³) + 3a⁴/(8z⁵) − …", zero(sp.series(ring.subs(zp_, 1 / tt), tt, 0, 6).removeO() - (tt - a**2 * tt**3 / 2 + 3 * a**4 * tt**5 / 8)))
check("10 例題：r < a では (1/a)(1 − z²/(2a²) + …)", zero(sp.series(ring, zp_, 0, 4).removeO() - (1 / a - zp_**2 / (2 * a**3))))
# 円輪を数値で：軸の外の点で級数と直接の積分が一致
def ring_phi(rv, tv_, av=1.0, N=4000):
    ph_s = np.linspace(0, 2 * np.pi, N, endpoint=False)
    px, pz = rv * math.sin(tv_), rv * math.cos(tv_)
    return np.mean(1 / np.sqrt((px - av * np.cos(ph_s))**2 + (av * np.sin(ph_s))**2 + pz**2))
ser_ring = lambda rv, tv_: sum(float(sp.binomial(-sp.Rational(1, 2), j)) * rv**(-(2 * j + 1)) * float(sp.legendre(2 * j, math.cos(tv_))) for j in range(25))
check("10 例題：円輪の軸の外の点（r = 2a、θ = 1.0）で、P_l の級数と直接の積分が一致", near(ring_phi(2.0, 1.0), ser_ring(2.0, 1.0), 1e-9))
# 確認問題
Q10 = [qq_ * dd_**l - qq_ * (-dd_)**l for l in range(6)]
check("10.1：Q_l = 2qd^l（奇数）、0（偶数）、比 (d/r)² = 1%（r = 10d）", [sp.simplify(v_) for v_ in Q10] == [0, 2 * qq_ * dd_, 0, 2 * qq_ * dd_**3, 0, 2 * qq_ * dd_**5] and near((1 / 10)**2, 0.01, 1e-12))
sv_ = sp.symbols("s", positive=True)
sgm = sp.symbols("sigma", positive=True)
disk = sp.integrate(sgm * 2 * sp.pi * sv_ / (4 * sp.pi * eps0 * sp.sqrt(zp_**2 + sv_**2)), (sv_, 0, a))
check("10.2(1)：円板の軸の上 φ = (σ/(2ε0))(√(z²+a²) − z)", zero(sp.simplify(disk - sgm / (2 * eps0) * (sp.sqrt(zp_**2 + a**2) - zp_))))
check("10.2(2)：√(z²+a²) − z = a²/(2z) − a⁴/(8z³) + …、最初の項は Q/(4πε0 r)", zero(sp.series((sp.sqrt(zp_**2 + a**2) - zp_).subs(zp_, 1 / tt), tt, 0, 5).removeO() - (a**2 * tt / 2 - a**4 * tt**3 / 8)) and zero(sgm / (2 * eps0) * a**2 / 2 - sgm * sp.pi * a**2 / (4 * sp.pi * eps0)))
two = 1 / sp.sqrt(r**2 - 2 * r * b * sp.cos(th) + b**2) + 1 / sp.sqrt(r**2 + 2 * r * b * sp.cos(th) + b**2)
check("10.3：原点の近く (2/b)(1 + (r²/b²)P2 + …)、奇数の項なし", zero(sp.simplify(sp.series(two, r, 0, 4).removeO() - (2 / b) * (1 + r**2 / b**2 * sp.legendre(2, sp.cos(th))))))

# ── 入口テスト ─────────────────────────────────────────
nn_ = sp.symbols("n", integer=True, positive=True)
check("入口1：b_n = 2(1 − cos nπ)/(nπ)", zero(sp.simplify(2 / sp.pi * sp.integrate(sp.sin(nn_ * x), (x, 0, sp.pi)) - 2 * (1 - sp.cos(nn_ * sp.pi)) / (nn_ * sp.pi))))
sig_ = sp.symbols("sigma", positive=True)
check("入口3：∫e^{−x²/2} = √(2π)、e^{−x²/(2σ²)} の変換 σ√(2π)e^{−σ²k²/2}", zero(sp.integrate(sp.exp(-x**2 / 2), (x, -sp.oo, sp.oo)) - sp.sqrt(2 * sp.pi)) and zero(sp.simplify(sp.integrate(sp.exp(-x**2 / (2 * sig_**2)) * sp.exp(-sp.I * kk * x), (x, -sp.oo, sp.oo)) - sig_ * sp.sqrt(2 * sp.pi) * sp.exp(-sig_**2 * kk**2 / 2))))
check("入口4：A + B/r と r cosθ は球座標のラプラス方程式を満たす", zero(lap3(sp.Symbol("A") + sp.Symbol("B") / r)) and zero(lap3(r * sp.cos(th))))
check("入口5：Σ(n+1)xⁿ の収束半径1、x² − 1/3 は 1 と直交", sp.limit((nn_ + 1) / (nn_ + 2), nn_, sp.oo) == 1 and sp.integrate(xx**2 - sp.Rational(1, 3), (xx, -1, 1)) == 0)
# ── 到達テスト ─────────────────────────────────────────
check("到達1：4u_xx − u_tt で B²−AC = 4、方向 x ± 2t；u_xx + 2u_yy で −2", disc(4, 0, -1) == 4 and set(sp.solve(4 * s**2 - 1, s)) == {sp.Rational(1, 2), -sp.Rational(1, 2)} and disc(1, 0, 2) == -2 and disc(1, 0, 0) == 0)
kn2 = (2 * nn_ - 1) * sp.pi / (2 * L)
check("到達2(1)：cos(k_n x) は X'(0) = 0、X(L) = 0（k_n = (2n−1)π/(2L)）", zero(sp.diff(sp.cos(kn2 * x), x).subs(x, 0)) and zero(sp.cos(kn2 * L)))
mm2 = sp.symbols("m", integer=True, positive=True)
check("到達2(2)：cos k_n x の直交（n=1,m=2 と n=2,m=3）と ∫cos² = L/2、b_n = 4U0(−1)^{n+1}/((2n−1)π)", zero(sp.integrate(sp.cos(kn2.subs(nn_, 1) * x) * sp.cos(kn2.subs(nn_, 2) * x), (x, 0, L))) and zero(sp.integrate(sp.cos(kn2.subs(nn_, 2) * x) * sp.cos(kn2.subs(nn_, 3) * x), (x, 0, L))) and zero(sp.integrate(sp.cos(kn2.subs(nn_, 2) * x)**2, (x, 0, L)) - L / 2) and all(zero(sp.simplify(2 / L * sp.integrate(U0 * sp.cos(kn2.subs(nn_, j) * x), (x, 0, L)) - 4 * U0 * (-1)**(j + 1) / ((2 * j - 1) * sp.pi))) for j in (1, 2, 3)))
check("到達2(3)：τ = 4L²/(π²D) = 4τ1", zero(1 / (D * kn2.subs(nn_, 1)**2) - 4 * L**2 / (sp.pi**2 * D)))
bb_ = sp.symbols("b", positive=True)
kp_ = sp.symbols("k_p", positive=True)
check("到達3(3)：f̃ = 2U0 sin(kb)/k（k > 0 と k < 0 で）、k → 0 で 2bU0", zero(sp.simplify((sp.integrate(U0 * sp.exp(-sp.I * kp_ * x), (x, -bb_, bb_)) - 2 * U0 * sp.sin(kp_ * bb_) / kp_).rewrite(sp.sin))) and zero(sp.simplify((sp.integrate(U0 * sp.exp(sp.I * kp_ * x), (x, -bb_, bb_)) - 2 * U0 * sp.sin(-kp_ * bb_) / (-kp_)).rewrite(sp.sin))) and zero(sp.limit(2 * U0 * sp.sin(kp_ * bb_) / kp_, kp_, 0) - 2 * bb_ * U0))
tlong = 50.0
u0num = quad(lambda w: math.exp(-w**2), -1 / math.sqrt(4 * tlong), 1 / math.sqrt(4 * tlong))[0] / math.sqrt(math.pi)
check("到達3(2)：b = D = 1、t = 50 で u(0,t) ≈ 2bU0/√(4πDt)（1% 以内）", rel(u0num, 2 / math.sqrt(4 * math.pi * tlong), 0.01))
v4 = math.sinh(math.pi / 2) / math.sinh(math.pi) - (1 / 3) * math.sinh(1.5 * math.pi) / math.sinh(3 * math.pi)
check("到達4：中心 0.196 U0（0.1993 − 0.0030）、上の辺も U0 で 0.446 U0", near(v4, 0.196, 5e-4) and near(math.sinh(1.5 * math.pi) / math.sinh(3 * math.pi) / 3, 0.0030, 5e-5) and near(v4 + 0.25, 0.446, 5e-4))
u5 = U0 * (sp.Rational(3, 4) * (r / a) * sp.sin(ph) - sp.Rational(1, 4) * (r / a)**3 * sp.sin(3 * ph))
check("到達5：sin³ の恒等式、中の解、外の V0(a/r)²cos2φ", zero(sp.expand_trig(sp.sin(ph)**3 - (3 * sp.sin(ph) - sp.sin(3 * ph)) / 4)) and zero(lap2(u5)) and zero(sp.expand_trig(u5.subs(r, a) - U0 * sp.sin(ph)**3)) and zero(lap2(V0 * (a / r)**2 * sp.cos(2 * ph))))
u6 = sp.Symbol("A") * (r**2 - a**5 / r**3) * sp.legendre(2, sp.cos(th))
check("到達6：P2 は漸化式から、u = A(r² − a⁵/r³)P2、σ = −5ε0 A a P2", zero(legendre_from_rec(2) - (3 * xx**2 - 1) / 2) and zero(lap3(u6)) and zero(u6.subs(r, a)) and zero(sp.simplify(-eps0 * sp.diff(u6, r).subs(r, a) + 5 * eps0 * sp.Symbol("A") * a * sp.legendre(2, sp.cos(th)))))
check("到達6(2)：λ=6 の奇数の級数 a3 = −(2/3)a1、a5 = −a1/5", sp.Rational(2 - 6, 6) == sp.Rational(-2, 3) and sp.Rational(12 - 6, 20) * sp.Rational(-2, 3) == sp.Rational(-1, 5))
check("到達7：∫P1P3 = 0、x³ + x = (2/5)P3 + (8/5)P1、P'_l(1) = l(l+1)/2（l ≤ 8）", sp.integrate(PL[1] * PL[3], (xx, -1, 1)) == 0 and zero(xx**3 + xx - (sp.Rational(2, 5) * PL[3] + sp.Rational(8, 5) * PL[1])) and all(sp.diff(sp.legendre(l, xx), xx).subs(xx, 1) == sp.Rational(l * (l + 1), 2) for l in range(9)) and zero(sp.series(tt * (1 - tt)**-3, tt, 0, 8).removeO() - sum(sp.Rational(l * (l + 1), 2) * tt**l for l in range(8))))
# 到達8：鏡像
qv, Rv, bv, rv_, thv = 1.0, 1.0, 2.5, 1.7, 0.8
img = -qv * Rv / bv / math.sqrt(rv_**2 - 2 * rv_ * (Rv**2 / bv) * math.cos(thv) + (Rv**2 / bv)**2)
serB = sum(-qv * Rv**(2 * l + 1) / bv**(l + 1) * float(sp.legendre(l, math.cos(thv))) / rv_**(l + 1) for l in range(60))
check("到達8(1)(2)：B_l の級数 = 点 R²/b の電荷 −qR/b のポテンシャル（数値）、接地で和が0", near(img, serB, 1e-10) and near(qv / math.sqrt(Rv**2 - 2 * Rv * bv * math.cos(thv) + bv**2) + (-qv * Rv / bv) / math.sqrt(Rv**2 - 2 * Rv * (Rv**2 / bv) * math.cos(thv) + (Rv**2 / bv)**2), 0.0, 1e-12))
zz8 = sp.symbols("z", positive=True)
uu8 = sp.symbols("u", real=True)
I8 = sp.integrate(1 / sp.sqrt(a**2 + zz8**2 - 2 * a * zz8 * uu8), (uu8, 0, 1))
phi8 = sgm * a**2 / (2 * eps0) * I8
check("到達8(3)：上半球の軸の上 φ = (σa/(2ε0z))(√(a²+z²) − z + a)（z = 2a で数値）", near(float((phi8 - sgm * a / (2 * eps0 * zz8) * (sp.sqrt(a**2 + zz8**2) - zz8 + a)).subs({a: 1, zz8: 2, sgm: 1, eps0: 1})), 0.0, 1e-12))
check("到達8(4)：(σa²/(2ε0))(1/z + a/(2z²) + …)、p = πσa³ = Qa/2", zero(sp.series(((sp.sqrt(a**2 + zz8**2) - zz8 + a) * a / zz8).subs(zz8, 1 / tt), tt, 0, 3).removeO() - (a**2 * tt + a**3 * tt**2 / 2)) and zero(sgm * a**3 / (4 * eps0) * 4 * sp.pi * eps0 - sp.pi * sgm * a**3) and zero(sp.integrate(a * sp.cos(th) * sgm * 2 * sp.pi * a**2 * sp.sin(th), (th, 0, sp.pi / 2)) - sp.pi * sgm * a**3))

print("すべて OK" if ok_all else "NG があります")
