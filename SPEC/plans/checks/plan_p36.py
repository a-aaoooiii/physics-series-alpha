# 問題集 第36巻・読み物 第36巻の目次案の検算。ねらいに書いた式と数値を、SymPy か数値で1つずつ確かめる。
import sys
import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq
from scipy.special import ive, gammaln

NG = 0


def ok(name, cond, note=""):
    global NG
    cond = bool(cond)
    if not cond:
        NG += 1
    print(("OK " if cond else "NG ") + name + ("　" + note if note else ""), flush=True)


def near(val, shown, tol=0.01):
    """val が、目次案に書いた値 shown と相対 tol の中で合うか"""
    return abs(val - shown) <= tol * abs(shown)


def g(x, n=4):
    return f"{x:.{n}g}"


pi = np.pi
kB, h, u, NA, R, e = 1.381e-23, 6.626e-34, 1.661e-27, 6.022e23, 8.314, 1.602e-19
kT300 = kB * 300
mN2 = 28 * u


def vbar(m, T):
    return np.sqrt(8 * kB * T / (pi * m))


def ein(x):
    """等間隔の準位の熱容量 C/k_B"""
    return x * x * np.exp(-x) / (1 - np.exp(-x)) ** 2


ok("共通 k_BT(300 K) = 4.14e-21 J、1 Pa·300 K の平均自由行程 6.8 mm（d = 0.37 nm）",
   near(kT300, 4.14e-21) and near(kT300 / (np.sqrt(2) * pi * 0.37e-9**2), 6.8e-3))

# ───────── 基本 ─────────
E = np.array([0, 0.10, 0.25])
gg = np.array([1, 3, 5])
nA = np.round(1000 * gg * np.exp(-E / 0.05))
ok("基本1 気体 A の数 1000 : 406 : 34", list(nA) == [1000, 406, 34], str(nA))
yA = np.log(np.array([1000, 406, 34]) / gg)
yB = np.log(np.array([1000, 406, 100]) / gg)
ok("基本1 ln(n/g) は A: 6.91, 4.91, 1.92、B の3つめは 3.00",
   near(yA[0], 6.91, .001) and near(yA[1], 4.91, .001) and near(yA[2], 1.92, .002) and near(yB[2], 3.00, .002))
sA1, sA2 = (yA[1] - yA[0]) / .1, (yA[2] - yA[1]) / .15
sB2 = (yB[2] - yB[1]) / .15
ok("基本1 A の傾きは2つとも −20 /eV、k_BT = 0.050 eV、T = 5.8e2 K",
   near(sA1, -20, .005) and near(sA2, -20, .005) and near(.05 * e / kB, 5.8e2), g(sA2))
ok("基本1 B の後ろの傾きは −13 /eV、温度にすると 9.1e2 K",
   near(sB2, -13, .03) and near(-1 / sB2 * e / kB, 9.1e2), g(-1 / sB2 * e / kB))
ok("基本1 誤り：g で割らないと、A の傾きが −9.0 と −17 /eV で直線にならない",
   near(np.log(.406) / .1, -9.0, .01) and near(np.log(34 / 406) / .15, -17, .03))

eps2, v2 = 0.50 * e, 1.0e-30
bf = np.exp(eps2 / kT300)
ok("基本2 300 K：e^(βε) = 2.5e8、半々になる部屋は 2.5e-22 m³（1辺 63 nm）", near(bf, 2.5e8) and near(v2 * bf, 2.5e-22) and near((v2 * bf)**(1 / 3), 63e-9), g(bf))
ok("基本2 1辺 1.0 μm の部屋で、くぼみにいる割合 2.5e-4", near(v2 * bf / 1e-18 / (1 + v2 * bf / 1e-18), 2.5e-4))
ok("基本2 77 K では、半々になる部屋は 5.2e2 m³", near(v2 * np.exp(eps2 / (kB * 77)), 5.2e2), g(v2 * np.exp(eps2 / (kB * 77))))

cell = v2 * (2 * pi * mN2 * kT300 / h**2)**1.5
ok("注意 基本2：くぼみの中の微視状態の数の目安は 28 u で 300 K に 1.5e2、77 K に 19。ヘリウムなら 300 K でも 8 ほど",
   near(cell, 1.5e2, .05) and near(cell * (77 / 300)**1.5, 19, .02) and near(cell * (6.646e-27 / mN2)**1.5, 8, .05), g(cell * (6.646e-27 / mN2)**1.5))
ok("基本3 濃さ10倍で (k_BT/e) ln 10 = 60 mV（300 K）", near(kT300 / e * np.log(10), 0.060))
dV = kB * 310 / e * np.log(140 / 5.0)
ok("基本3 140 と 5.0 mmol/L、310 K で 89 mV", near(dV, 0.089), g(dV))
nion = 1.0e-2 * dV / e
ok("基本3 1 m² あたり 5.6e15 個、半径 10 μm の球の中の K+ の 2.0e-5",
   near(nion, 5.6e15) and near(nion * 3 / (1e-5 * 140 * NA), 2.0e-5, .015), g(nion * 3 / (1e-5 * 140 * NA)))

b, a, E0 = sp.symbols("beta a E_0", positive=True)
lnZ = -a * sp.log(b) - b * E0
ok("基本4 Z ∝ β^(−a) e^(−βE0) なら ⟨E⟩ = E0 + a k_BT、分散 a (k_BT)²",
   sp.simplify(-sp.diff(lnZ, b) - (E0 + a / b)) == 0 and sp.simplify(sp.diff(lnZ, b, 2) - a / b**2) == 0)
ok("基本4 ⟨E⟩ = 52.0、σ = 3.46（k_BT 単位）から a = 12、E0 = 40、2乗の項 24、原子4個",
   near(3.46**2, 12, .003) and near(52.0 - 3.46**2, 40, .002) and 24 / 6 == 4 and 8 * 1.5 == 12)

ok("基本5 いちばん小さい力 √(k k_BT)：0.10 N/m で 2.0e-11 N、1.0e-3 N/m で 2.0e-12 N",
   near(np.sqrt(.1 * kT300), 2.0e-11, .02) and near(np.sqrt(1e-3 * kT300), 2.0e-12, .02))
ok("基本5 ゆれは 0.20 nm と 2.0 nm、2.0e-11 N は 2.1e-12 kg の重さ",
   near(np.sqrt(kT300 / .1), 2.0e-10, .02) and near(np.sqrt(kT300 / 1e-3), 2.0e-9, .02) and near(np.sqrt(.1 * kT300) / 9.8, 2.1e-12, .015))

for nm, cP, n_at, ratio in (("NaCl", 50.5, 2, 1.01), ("KCl", 51.3, 2, 1.03), ("MgO", 37.2, 2, .75), ("Al2O3", 79.0, 5, .63)):
    r = cP / (3 * R * n_at)
    ok(f"基本6 {nm}：c_P は予言 {3*R*n_at:.1f} J/(mol·K) の {ratio} 倍", near(r, ratio, .006), g(r))
xM = brentq(lambda x: ein(x) - .75, .1, 5)
ok("基本6 0.75 になるのは x = 1.9、ε/k_B = 5.6e2 K、1000 K では 0.97 で 49 J/(mol·K)",
   near(xM, 1.9, .02) and near(xM * 298, 5.6e2, .01) and near(ein(xM * 298 / 1000), .97, .005) and near(ein(xM * .298) * 6 * R, 49, .01),
   g(xM) + " " + g(xM * 298))

ok("基本7 300 K と 4.2 K：圧力の比 8.5、数密度の比（冷たい側が）8.5 倍、1.0 Pa の計器なら 0.12 Pa",
   near(np.sqrt(300 / 4.2), 8.5) and near(1 / np.sqrt(300 / 4.2), .12, .015))
ok("基本7 誤り：圧力がそろうとすると数密度の比は 71 倍", near(300 / 4.2, 71))

Phi8 = 0.010 / np.sqrt(2 * pi * mN2 * kT300)
ok("基本8 ℓ = 5.0 mm になるのは 1.4 Pa", near(6.8e-3 / 5e-3, 1.4, .03))
ok("基本8 濃いとき 3.6e2 W/m²（κ = 0.026、70 K、5.0 mm）", near(.026 * 70 / 5e-3, 3.6e2, .015))
ok("基本8 0.010 Pa：流束 2.9e20 /(m² s)、熱の流れ 3k_BΔT × 流束 = 0.83 W/m²",
   near(Phi8, 2.9e20) and near(3 * kB * 70 * Phi8, .83), g(3 * kB * 70 * Phi8))
ok("基本8 2本の直線の交わりは 4.4 Pa", near(.026 * 70 / 5e-3 / (3 * kB * 70 * Phi8 / .010), 4.4, .01))

ok("基本9 N = 1.0e4：半分なら σ = 50（ポアソンなら 71）、1/100 なら 9.9（ポアソンなら 10）",
   near(np.sqrt(1e4 * .25), 50) and near(np.sqrt(5e3), 71, .005) and near(np.sqrt(1e4 * .01 * .99), 9.9, .006))
N_, p_ = sp.symbols("N p", positive=True)
ok("基本9 1/σ² = 1/(Np) + 1/(N(1−p))", sp.simplify(1 / (N_ * p_ * (1 - p_)) - 1 / (N_ * p_) - 1 / (N_ * (1 - p_))) == 0)
# エネルギーの場合：S1 + S2 の2階微分 −(1/T²)(1/C1 + 1/C2) から 1/σ_E²
ok("基本9 エネルギーでも同じ形：1/σ_E² = (1/(k_BT²))(1/C1 + 1/C2)（単振動の集まりで数値確認）",
   (lambda n1, n2: near((n1 * n2 / (n1 + n2)**2 / (n1 + n2 + 1)) * (n1 + n2)**2, 1 / (1 / n1 + 1 / n2), .01))(400., 800.))

# ───────── 標準 ─────────
v1, dm = 400.0, 2 * u
ex = dm * v1**2 / (2 * kT300)
ok("標準1 壁と中心で比が 1.066 倍（Δm = 2 u、壁の速さ 400 m/s、300 K）", near(np.exp(ex), 1.066, .001), g(np.exp(ex)))
ok("標準1 穴の方法の1回は 1.0068 倍、円筒1回は穴の 9.4 回分",
   near(np.sqrt(148 / 146), 1.0068, .0001) and near(ex / np.log(np.sqrt(148 / 146)), 9.4, .01))
ok("標準1 壁と中心の圧力の比は 1.2e2 倍", near(np.exp(148 * u * v1**2 / (2 * kT300)), 1.2e2, .05), g(np.exp(148 * u * v1**2 / (2 * kT300))))
s_, m_, w_, n0 = sp.symbols("s m omega n_0", positive=True)
ns = n0 * sp.exp(b * m_ * w_**2 * s_**2 / 2)
ok("標準1 力のつり合い dP/ds = n m ω² s（P = n k_BT）と一致", sp.simplify(sp.diff(ns / b, s_) - ns * m_ * w_**2 * s_) == 0)

cnt = {-60: 271, -50: 1213, -40: 2000, -30: 1213, -20: 271, -10: 80, 0: 37, 10: 110, 20: 446, 30: 650, 40: 736, 50: 650, 60: 446, 70: 239, 80: 100}
Uk = {x: np.log(2000 / c) for x, c in cnt.items()}
ok("標準2 U/k_BT：左の底 0、山 4.0、右の底 1.0、左の底から ±10 nm で 0.50、右の底から ±20 nm で 0.50 増える",
   near(Uk[0], 4.0, .005) and near(Uk[40], 1.0, .002) and near(Uk[-50], .50, .002) and near(Uk[-30], .5, .002) and near(Uk[20] - Uk[40], .5, .005) and near(Uk[60] - Uk[40], .5, .005))
ok("標準2 ばね定数は左 4.1e-5 N/m、右 1.0e-5 N/m（4分の1）",
   near(kT300 / 1e-16, 4.1e-5, .015) and near(kT300 / 4e-16, 1.0e-5, .04))
Lc, Rc = sum(c for x, c in cnt.items() if x < 0), sum(c for x, c in cnt.items() if x > 0)
ok("標準2 右にいる割合 0.40（左 5048、右 3377）。底の深さだけなら 0.27",
   Lc == 5048 and Rc == 3377 and near(Rc / (Lc + Rc), .40, .005) and near(np.exp(-1) / (1 + np.exp(-1)), .27, .005))
ok("標準2 自由エネルギーの差は 0.40 k_BT、広さの分 ln 2 = 0.69 を引いた目安は 0.31 k_BT",
   near(-np.log(Rc / Lc), .40, .01) and near(1 - np.log(2), .31, .015))

eps0 = 8.854e-12
ok("標準3 1.0 pF、300 K：電圧のゆれ 64 μV、電子 4.0e2 個分", near(np.sqrt(kT300 / 1e-12), 64e-6, .006) and near(np.sqrt(kT300 * 1e-12) / e, 4.0e2))
Cs_, V0 = sp.symbols("C V_0", positive=True)
Qr = sp.symbols("Q_r", real=True)
wq = sp.exp(-b * (Qr**2 / (2 * Cs_) - Qr * V0))
Zq = sp.integrate(wq, (Qr, -sp.oo, sp.oo))
mq = sp.simplify(sp.integrate(Qr * wq, (Qr, -sp.oo, sp.oo)) / Zq)
vq = sp.simplify(sp.integrate(Qr**2 * wq, (Qr, -sp.oo, sp.oo)) / Zq - mq**2)
ok("標準3 平均 CV0、分散 Ck_BT、∂⟨Q⟩/∂V0 = σ_Q²/(k_BT)", sp.simplify(mq - Cs_ * V0) == 0 and sp.simplify(vq - Cs_ / b) == 0 and sp.simplify(sp.diff(mq, V0) - b * vq) == 0)
ok("標準3 e²/(2C) = k_BT になる球の半径 28 nm", near(e * e / (2 * kT300) / (4 * pi * eps0), 28e-9))


def nsq(uq):
    nq = np.arange(-60, 61)
    w = np.exp(-nq * nq * uq)
    return (nq * nq * w).sum() / w.sum(), w[61] / w.sum()


uq = e * e / (2 * 4 * pi * eps0 * 4.5e-9 * kT300)
ok("標準3 4.5 nm の球：e²/(2C) = 6.2 k_BT、±1 個の確率 2.0e-3、⟨Q²⟩ = 4.1e-3 e²、式なら 0.081 e²、20 分の 1",
   near(uq, 6.2, .005) and near(nsq(uq)[1], 2.0e-3, .03) and near(nsq(uq)[0], 4.1e-3) and near(1 / (2 * uq), .081) and near(2 * uq * nsq(uq)[0], 1 / 20, .02), g(uq))
ok("注意 標準3：28 nm（u = 1）ではずれは 0.2%、14 nm（u = 2）では 14%", near(1 - 2 * nsq(1)[0], .002, .05) and near(1 - 4 * nsq(2)[0], .14, .02))

y = sp.symbols("y", positive=True)
Nn = 7
c_ = sp.symbols("c", positive=True)
I0 = sp.integrate(y**Nn * sp.exp(-c_ * y), (y, 0, sp.oo))
I1 = sp.integrate(y**(Nn + 1) * sp.exp(-c_ * y), (y, 0, sp.oo))
I2 = sp.integrate(y**(Nn + 2) * sp.exp(-c_ * y), (y, 0, sp.oo))
ok("標準4 高さの平均 (N+1)k_BT/(Mg)、分散 (N+1)(k_BT/(Mg))²、相対 1/√(N+1)（N = 7 で積分）",
   sp.simplify(I1 / I0 - (Nn + 1) / c_) == 0 and sp.simplify(I2 / I0 - (I1 / I0)**2 - (Nn + 1) / c_**2) == 0)
ok("標準4 いちばん起こりやすい高さは N k_BT/(Mg)", sp.solve(sp.diff(Nn * sp.log(y) - c_ * y, y), y)[0] == Nn / c_)
ok("標準4 分配関数で N! が消える（∫ y^N e^(−cy) dy = N!/c^(N+1)）", sp.simplify(I0 - sp.factorial(Nn) / c_**(Nn + 1)) == 0)
Pq = sp.symbols("P_q", positive=True)
Vq = N_ / (b * Pq)
ok("標準4 κ_T = 1/P、σ_V² ≈ N(k_BT/P)² = k_BT V κ_T", sp.simplify(-sp.diff(Vq, Pq) / Vq - 1 / Pq) == 0 and sp.simplify(N_ / (b * Pq)**2 - Vq / b / Pq) == 0)
ok("標準4 平均のエネルギー (3/2 N + N + 1 + 1/2) k_BT = (5N+3)/2 k_BT",
   sp.simplify(sp.Rational(3, 2) * N_ + N_ + 1 + sp.Rational(1, 2) - (5 * N_ + 3) / 2) == 0)
ok("標準4 N = 24 で 0.20、N = 2.4e19 で 2.0e-10", near(1 / np.sqrt(25), .20) and near(1 / np.sqrt(2.4e19), 2.0e-10, .025))

K5, g5, a5 = 20.0, 5.0e10, 0.25e-9
ok("標準5 ⟨x⟩ = 3g k_BT/K²：300 K で 1.6e-12 m、伸びの割合は 1 K あたり 2.1e-5",
   near(3 * g5 * kT300 / K5**2, 1.6e-12, .03) and near(3 * g5 * kB / (K5**2 * a5), 2.1e-5, .015))
ok("標準5 ゆれの幅 √(k_BT/K) = 1.4e-11 m で間隔の 5.8%", near(np.sqrt(kT300 / K5), 1.4e-11, .03) and near(np.sqrt(kT300 / K5) / a5, .058, .01))
sg = np.sqrt(kT300 / K5)
U5 = lambda xx: (.5 * K5 * xx**2 - g5 * xx**3) / kT300
num = quad(lambda t: t * np.exp(-U5(t * sg)), -6, 6)[0] / quad(lambda t: np.exp(-U5(t * sg)), -6, 6)[0] * sg
ok("標準5 1次の近似と、積分そのままの値の差は 7% ほど（1.66e-12 m）", near(num, 1.66e-12, .005) and abs(num / (3 * g5 * kT300 / K5**2) - 1) < .08, g(num))
K_ = sp.symbols("K", positive=True)
Xr = sp.symbols("Xr", real=True)
m4 = sp.integrate(Xr**4 * sp.exp(-K_ * Xr**2 / 2), (Xr, -sp.oo, sp.oo)) / sp.integrate(sp.exp(-K_ * Xr**2 / 2), (Xr, -sp.oo, sp.oo))
ok("標準5 ⟨x⁴⟩ = 3(k_BT/K)²（K を βK と読む）", sp.simplify(m4 - 3 / K_**2) == 0)
ok("標準5 もう一歩：平均のエネルギーのずれは g² から始まる（15 g²(k_BT)²/(2K³)）",
   (lambda t_: near((lambda f: -(f(1 / t_ * 1.0005) - f(1 / t_ * .9995)) / (1 / t_ * .001))(
       lambda be: np.log(quad(lambda q: np.exp(-be * (.5 * q * q - .02 * q**3)), -8 * np.sqrt(t_), 8 * np.sqrt(t_), epsabs=1e-13, epsrel=1e-12)[0])) - t_ / 2,
       7.5 * .02**2 * t_**2, .05))(.5))

th, I_, h_ = sp.symbols("theta I h", positive=True)
# φ の積分 2π、p_θ と p_φ のガウス積分 √(2πI/β)·√(2πI sin²θ/β)（0 < θ < π で sin θ > 0）
zrot = 2 * sp.pi / h_**2 * (2 * sp.pi * I_ / b) * sp.integrate(sp.sin(th), (th, 0, sp.pi))
ok("標準6 回転の分配関数 8π²I k_BT/h²", sp.simplify(zrot - 8 * sp.pi**2 * I_ / (b * h_**2)) == 0)
mH = 1.674e-27
IH, IN = mH * (7.4e-11)**2 / 2, 14 * u * (1.10e-10)**2 / 2
Tr = lambda I: h**2 / (8 * pi**2 * I * kB)
Tv = lambda ks, mu: h * np.sqrt(ks / mu) / (2 * pi * kB)
ok("標準6 z = 1 の温度：回転は水素 88 K、窒素 2.9 K", near(Tr(IH), 88) and near(Tr(IN), 2.9, .015), g(Tr(IH)) + " " + g(Tr(IN)))
ok("標準6 z = 1 の温度：振動は水素 6.3e3 K（575 N/m）、窒素 3.4e3 K（2.29e3 N/m）",
   near(Tv(575, mH / 2), 6.3e3) and near(Tv(2290, 7 * u), 3.4e3), g(Tv(575, mH / 2)) + " " + g(Tv(2290, 7 * u)))
ok("標準6 分子の軸のまわり：電子2個が 0.05 nm なら I = 4.6e-51、目安の温度は 8.8e4 K",
   near(2 * 9.11e-31 * (5e-11)**2, 4.6e-51, .015) and near(Tr(2 * 9.11e-31 * (5e-11)**2), 8.8e4))
ok("標準6 水素の I = 4.6e-48、窒素の I = 1.4e-46 kg m²", near(IH, 4.6e-48) and near(IN, 1.4e-46))

vx = sp.symbols("v_x", positive=True)
al = sp.symbols("alpha", positive=True)
J1 = sp.integrate(vx * sp.exp(-al * vx**2), (vx, 0, sp.oo))
J3 = sp.integrate(vx**3 * sp.exp(-al * vx**2), (vx, 0, sp.oo))
ok("標準7 穴から出る分子の m v_x²/2 の平均は k_BT、全体で 2k_BT", sp.simplify((J3 / J1).subs(al, m_ * b / 2) * m_ / 2 - 1 / b) == 0)
ok("標準7 T ∝ N^(1/3)：半分で 0.79 倍（300 → 238 K）、大きな穴では N^(2/3) で 0.63 倍（189 K）",
   near(.5**(1 / 3), .79, .006) and near(300 * .5**(1 / 3), 238, .002) and near(.5**(2 / 3), .63, .002) and near(300 * .5**(2 / 3), 189, .002))
sol = solve_ivp(lambda t, Y: [-Y[0] * np.sqrt(Y[1]), -Y[1] / 3 * np.sqrt(Y[1])], (0, 5), [1, 1], rtol=1e-10, atol=1e-12, dense_output=True)
ok("標準7 N = N0(1 + t/6τ)^(−6)、T = T0(1 + t/6τ)^(−2)（微分方程式を数値で解いて確認）",
   all(near(sol.sol(t)[0], (1 + t / 6)**-6, 1e-6) and near(sol.sol(t)[1], (1 + t / 6)**-2, 1e-6) for t in (.5, 2, 5)))
ok("標準7 半分になる時間は 0.73τ（温度一定なら 0.69τ）", near(6 * (2**(1 / 6) - 1), .73, .008) and near(np.log(2), .69, .005))
ok("標準7 1個が持ち出すエネルギー c k_BT なら T ∝ N^((c − 3/2)/(3/2))：c = 2 で 1/3、c = 5/2 で 2/3、c = 3/2 で変わらない",
   (2 - 1.5) / 1.5 == 1 / 3 and near((2.5 - 1.5) / 1.5, 2 / 3, 1e-12))

rho, eta, rl = 1.14, 1.79e-5, 807.0
v8 = np.sqrt(8 * 1.013e5 / (pi * rho))
l8 = 3 * eta / (rho * v8)
d8 = np.sqrt(2) * pi * l8 * rho / rl
n8 = rho / (rl * d8**3)
ok("標準8 ⟨v⟩ = √(8P/(πρ)) = 4.8e2 m/s、ℓ = 9.9e-8 m、d = 0.62 nm", near(v8, 4.8e2) and near(l8, 9.9e-8) and near(d8, .62e-9), g(l8) + " " + g(d8))
ok("標準8 数密度 5.9e24 /m³、アボガドロ定数 1.4e23 /mol（本当の値の 1/4）",
   near(n8, 5.9e24) and near(n8 * R * 300 / 1.013e5, 1.4e23, .04) and near(NA / (n8 * R * 300 / 1.013e5), 4, .06), g(n8 * R * 300 / 1.013e5))
ok("標準8 係数を 1/3 から 1/2 にすると d は 0.41 nm、個数は 27/8 = 3.4 倍で 4.9e23 /mol",
   near(d8 * 2 / 3, .41e-9, .015) and near(27 / 8, 3.4, .01) and near(n8 * 27 / 8 * R * 300 / 1.013e5, 4.9e23, .015), g(n8 * 27 / 8 * R * 300 / 1.013e5))
ok("標準8 気体の密度 1.14 kg/m³（28 g/mol、300 K、1.013e5 Pa）", near(1.013e5 * .028 / (R * 300), 1.14, .005))

D1_, D2_ = 1.33e-9, 2.03e-9
n9 = 0.10e3 * NA
cond = n9 * e * e * (D1_ + D2_) / (kB * 298)
ok("標準9 0.10 mol/L、298 K の電気伝導度の予言 1.3 S/m、実測 1.07 S/m は予言の 0.85 倍", near(cond, 1.3, .03) and near(1.07 / cond, .85, .005), g(cond))
r9 = [kB * 298 / (6 * pi * .89e-3 * D) for D in (D1_, D2_)]
ok("標準9 b = 6πηa とみた半径：Na+ 0.18 nm、Cl− 0.12 nm", near(r9[0], .18e-9, .03) and near(r9[1], .12e-9, .01))
ok("標準9 1 V/m での速さ：Na+ 5.2e-8 m/s、熱運動の速さ 4e2〜6e2 m/s", near(e * D1_ / (kB * 298), 5.2e-8) and 4e2 < vbar(23 * u, 298) < 6e2, g(vbar(23 * u, 298)))

yy, q = sp.symbols("y q", positive=True)
xi = 1 + 2 * yy + q * yy**2
N2_ = yy * sp.diff(sp.log(xi), yy)
ok("標準10 θ = (y + qy²)/(1 + 2y + qy²)、半分になるのは y = 1/√q",
   sp.simplify(N2_ / 2 - (yy + q * yy**2) / xi) == 0 and sp.simplify((N2_ / 2).subs(yy, 1 / sp.sqrt(q)) - sp.Rational(1, 2)) == 0)
var = sp.simplify(yy * sp.diff(N2_, yy))
ok("標準10 半分のところの分散 √q/(1+√q)、傾き dθ/d ln y はその半分（q = 1 で 1/4、q → ∞ で 1/2）",
   sp.simplify(var.subs(yy, 1 / sp.sqrt(q)) - sp.sqrt(q) / (1 + sp.sqrt(q))) == 0)
thq = lambda s, qq: (s / np.sqrt(qq) + s * s) / (1 + 2 * s / np.sqrt(qq) + s * s)
r10 = np.sqrt(13 / 4.0)
ok("標準10 13 kPa と 4.0 kPa：半分の圧力 7.2 kPa、q = 1 で 0.64 → 0.36（差 0.29）、q = 100 で 0.74 → 0.26（差 0.49）",
   near(np.sqrt(52), 7.2, .003) and near(thq(r10, 1), .64, .006) and near(thq(1 / r10, 1), .36, .01) and near(thq(r10, 1) - thq(1 / r10, 1), .29, .015)
   and near(thq(r10, 100), .74, .006) and near(thq(1 / r10, 100), .26, .016) and near(thq(r10, 100) - thq(1 / r10, 100), .49, .006))
ok("標準10 q → ∞ の差は 0.53、310 K で q = 100 は 0.12 eV",
   near(thq(r10, 1e14) - thq(1 / r10, 1e14), .53, .002) and near(kB * 310 * np.log(100) / e, .12, .03))

# ───────── 発展 ─────────
m, w, T, P, e0 = sp.symbols("m omega T P epsilon_0", positive=True)
k_ = sp.symbols("k", positive=True)
zs = sp.exp(e0 / (k_ * T)) * (2 * sp.pi * k_ * T / (h_ * w))**3
Pcl = sp.simplify(k_ * T * (2 * sp.pi * m * k_ * T / h_**2)**sp.Rational(3, 2) / zs)
ok("発展1 高温の蒸気圧 (mω²/2π)^(3/2) (k_BT)^(−1/2) e^(−ε0/k_BT)（h が消える）",
   sp.simplify(Pcl / ((m * w**2 / (2 * sp.pi))**sp.Rational(3, 2) * (k_ * T)**sp.Rational(-1, 2) * sp.exp(-e0 / (k_ * T))) - 1) == 0 and not Pcl.has(h_))
ok("発展1 k_BT/v × e^(−ε0/k_BT)、v = (2πk_BT/(mω²))^(3/2) と書ける",
   sp.simplify(Pcl / (k_ * T / (2 * sp.pi * k_ * T / (m * w**2))**sp.Rational(3, 2) * sp.exp(-e0 / (k_ * T))) - 1) == 0)
ok("発展1 昇華熱（1個あたり）は高温で ε0 − k_BT/2", sp.simplify(k_ * T**2 * sp.diff(sp.log(Pcl), T) - (e0 - k_ * T / 2)) == 0)
Plow = k_ * T * (2 * sp.pi * m * k_ * T / h_**2)**sp.Rational(3, 2) * sp.exp(-e0 / (k_ * T))
ok("発展1 低温では h が残り、昇華熱は ε1 + 5k_BT/2", Plow.has(h_) and sp.simplify(k_ * T**2 * sp.diff(sp.log(Plow), T) - (e0 + sp.Rational(5, 2) * k_ * T)) == 0)
mAr, LAr, PAr, TAr = 6.634e-26, 7.75e3, 6.89e4, 83.8
e0A = LAr / NA + kB * TAr / 2
wA = (PAr * np.sqrt(kB * TAr) * (2 * pi / mAr)**1.5 * np.exp(e0A / (kB * TAr)))**(1 / 3)
ok("発展1 アルゴン：ε0 = 1.34e-20 J（11.6 k_BT）、ω = 6.2e12 rad/s", near(e0A, 1.34e-20, .005) and near(e0A / (kB * TAr), 11.6, .003) and near(wA, 6.2e12), g(wA))
ok("発展1 ゆれの幅 √(k_BT/(mω²)) = 0.021 nm（間隔 0.38 nm の 5.6%）、hω/(2πk_B) = 47 K",
   near(np.sqrt(kB * TAr / (mAr * wA**2)), 2.1e-11, .015) and near(np.sqrt(kB * TAr / (mAr * wA**2)) / .38e-9, .056, .01) and near(h * wA / (2 * pi * kB), 47, .015))
xx = sp.symbols("xx", positive=True)
ok("発展1 とびとびの式 1/(1 − e^(−x)) は x → 0 で 1/x + 1/2 + …（間隔 ε = hω/2π なら古典の答えに合う）",
   sp.series(1 / (1 - sp.exp(-xx)), xx, 0, 1).removeO() == 1 / xx + sp.Rational(1, 2))
ok("発展1 1個あたりの昇華熱の温度変化：高温 5k_B/2 − 3k_B = −k_B/2、低温 5k_B/2 − 0",
   sp.simplify(sp.diff(k_ * T**2 * sp.diff(sp.log(Pcl), T), T) - (sp.Rational(5, 2) - 3) * k_) == 0
   and sp.simplify(sp.diff(k_ * T**2 * sp.diff(sp.log(Plow), T), T) - sp.Rational(5, 2) * k_) == 0)


def Crot(t):
    X = 1 / t
    r = ive(1, X) / ive(0, X)
    return .5 + X * X * (1 - r / X - r * r)


ok("発展2 低温 C/k_B ≈ 1 + k_BT/(4U0)（t = 0.02 で比べる）", near(Crot(.02) - 1, .02 / 4, .04), g(Crot(.02)))
ok("発展2 高温 C/k_B ≈ 1/2 + (U0/k_BT)²/2（t = 8 で比べる）", near(Crot(8) - .5, .5 / 64, .02), g(Crot(8)))
ts = np.linspace(.05, 3, 6000)
cs = np.array([Crot(t) for t in ts])
ok("発展2 最大は k_BT = 0.40U0 で 1.18k_B、k_BT = U0 で 0.85k_B", near(cs.max(), 1.18, .003) and near(ts[cs.argmax()], .40, .02) and near(Crot(1), .85, .006))
area = quad(lambda t: Crot(t) - .5, 2e-3, 60, limit=300)[0] + .5 / 60 + .5 * 2e-3
ok("発展2 C 曲線と k_B/2 の線のあいだの面積は U0", near(area, 1, .002), g(area, 5))
ok("発展2 ⟨E⟩：低温 k_BT + (k_BT)²/(8U0)、高温 k_BT/2 + U0 − U0²/(2k_BT)",
   near((1 - ive(1, 50) / ive(0, 50)) - .01, .02**2 / 8, .05) and near(1 - ive(1, .1) / ive(0, .1), 1 - .05, .001))

n_ = np.arange(1, 200001)
for fr in (.1, .37, .5):
    ok(f"発展3 Σ sin²(nπx/L)/n² = π²x(L−x)/(2L²)（x = {fr}L）", near((np.sin(n_ * pi * fr)**2 / n_**2).sum(), pi**2 * fr * (1 - fr) / 2, 1e-4))
ok("発展3 真ん中のゆれの 81% は n = 1", near(8 / pi**2, .81, .001))
ok("発展3 1.0 pN、1.0 μm の糸：真ん中のゆれ 32 nm、弦（100 N、0.65 m）：2.6e-12 m",
   near(np.sqrt(kT300 * 1e-6 / 4e-12), 32e-9, .01) and near(np.sqrt(kT300 * .65 / 400), 2.6e-12, .01))
xs, L_, F_, g_ = sp.symbols("x_s L F g", positive=True)
ok("発展3 1点を力 g で押した三角の形：g x(L−x)/(FL)（F(u/x + u/(L−x)) = g）",
   sp.simplify(sp.solve(sp.Eq(F_ * (yy / xs + yy / (L_ - xs)), g_), yy)[0] - g_ * xs * (L_ - xs) / (F_ * L_)) == 0)
ns_ = sp.symbols("n_s", integer=True, positive=True)
xq = sp.symbols("x_q", real=True)
an, bn = sp.symbols("a_n a_dot", real=True)
Ut = sp.integrate(F_ / 2 * sp.diff(an * sp.sin(ns_ * sp.pi * xq / L_), xq)**2, (xq, 0, L_))
ok("発展3 モード1つのエネルギー Fn²π²a_n²/(4L)、等分配則で ⟨a_n²⟩ = 2Lk_BT/(Fn²π²)",
   sp.simplify(Ut - F_ * ns_**2 * sp.pi**2 * an**2 / (4 * L_)) == 0 and sp.simplify((F_ * ns_**2 * sp.pi**2 / (4 * L_)) * (2 * L_ / (b * F_ * ns_**2 * sp.pi**2)) - 1 / (2 * b)) == 0)
Lq, Fq = 1.7, 2.3
ok("発展3 モードの和 = k_BT x(L−x)/(FL)（L = 1.7、F = 2.3、x = 0.6 で数値確認）",
   near((2 * Lq / (Fq * n_**2 * pi**2) * np.sin(n_ * pi * .6 / Lq)**2).sum(), .6 * (Lq - .6) / (Fq * Lq), 1e-4))

mm, nn, VV = sp.symbols("m n V", positive=True)
f1 = lambda v: sp.sqrt(mm * b / (2 * sp.pi)) * sp.exp(-mm * b * v**2 / 2)
Sv = lambda pw: sp.simplify(sp.integrate(vx**pw * f1(vx), (vx, 0, sp.oo)))
vb = sp.sqrt(8 / (sp.pi * mm * b))
bcoef = sp.simplify(2 * mm * nn * 4 * Sv(1))
ok("発展4 抵抗の係数 b/A = 2 m n ⟨v⟩", sp.simplify(bcoef - 2 * mm * nn * vb) == 0)
var_rate = sp.simplify(2 * nn * 4 * mm**2 * Sv(3))
ok("発展4 運動量の2乗の平均が増える割合 = 2 b k_BT", sp.simplify(var_rate - 2 * bcoef / b) == 0)
ok("発展4 落ち着いた先 ⟨V²⟩ = k_BT/M、近づき方 1 − e^(−2bt/M)",
   (lambda tt, Mm, bb, kk: sp.simplify(sp.diff(kk / Mm * (1 - sp.exp(-2 * bb * tt / Mm)), tt) + 2 * bb / Mm * (kk / Mm * (1 - sp.exp(-2 * bb * tt / Mm))) - 2 * bb * kk / Mm**2) == 0)(*sp.symbols("t M b_0 kappa", positive=True)))
n4 = 1.0 / kT300
b4 = 2 * mN2 * n4 * 1e-6 * vbar(mN2, 300)
ok("発展4 1.0 Pa、1.0 mm²、1.0e-9 kg：b = 1.1e-8 kg/s、M/b = 0.094 s、速さのゆれ 2.0e-6 m/s、1秒に 5.7e16 回",
   near(b4, 1.1e-8, .03) and near(1e-9 / b4, .094, .006) and near(np.sqrt(kT300 / 1e-9), 2.0e-6, .02) and near(2 * n4 * vbar(mN2, 300) / 4 * 1e-6, 5.7e16, .01), g(b4))
ok("発展4 圧力を 1/10 にすると M/b は 10 倍の 0.94 s、⟨V²⟩ は同じ", near(1e-9 / (b4 / 10), .94, .006))
rng = np.random.default_rng(3)
# 乱数：1次元の簡単な模型（両側から流束の重み v f(v) で当たる軽い粒。板 M = 200m）で ⟨V²⟩ = k_BT/M を確かめる
Mr, Vs, acc = 200.0, np.zeros(4000), []
for step in range(3000):
    v = np.sqrt(-2 * np.log(rng.random(4000)))
    side = rng.integers(0, 2, 4000) * 2 - 1
    rel = v * side - Vs
    hit = rng.random(4000) < np.clip(np.abs(rel) / 6, 0, 1) * (np.sign(rel) == side)
    # v は流束の重み v e^(−v²/2) で引いているので、板の動きの分だけ |rel|/v を重みにかける
    hit = rng.random(4000) < np.clip(side * rel / v, 0, 2) / 2
    Vs = np.where(hit, Vs + 2 * rel / (Mr + 1), Vs)
    if step > 1500:
        acc.append((Vs**2).mean())
ok("発展4 乱数の衝突でも M⟨V²⟩ = k_BT（5% 以内）", near(Mr * np.mean(acc), 1, .05), g(Mr * np.mean(acc)))

cc = sp.symbols("c", positive=True)
xiB = 1 + cc * yy / (1 - yy)
thB = yy * sp.diff(sp.log(xiB), yy)
ok("発展5 θ = cy/((1−y)(1−y+cy))", sp.simplify(thB - cc * yy / ((1 - yy) * (1 - yy + cc * yy))) == 0)
ok("発展5 y/(θ(1−y)) = 1/c + (c−1)y/c（傾きと切片の和が1）", sp.simplify(yy / (thB * (1 - yy)) - (1 + (cc - 1) * yy) / cc) == 0)
for yv, qv, lin in ((.05, .885, 59.5), (.10, 1.019, 109), (.20, 1.202, 208), (.30, 1.396, 307)):
    t = 100 * yv / ((1 - yv) * (1 + 99 * yv))
    ok(f"発展5 y = {yv}：量 {qv}e-3 mol、縦軸 {lin} /mol", near(t, qv, .001) and near(yv / (qv * 1e-3 * (1 - yv)), lin, .002))
ok("発展5 切片 10、傾き 990 /mol から、1層分 1.0e-3 mol、c = 100、面積 96 m²（1分子 0.16 nm²）",
   near(1 / (10 + 990), 1.0e-3) and near((10 + 990) / 10, 100) and near(1e-3 * NA * .16e-18, 96, .005))
ok("発展5 77 K で ε1 − ε2 = k_BT ln 100 = 4.9e-21 J（0.031 eV）", near(77 * kB * np.log(100), 4.9e-21) and near(77 * kB * np.log(100) / e, .031, .015))
ok("発展5 c ≫ 1、y ≪ 1 では cy/(1 + cy)。c = 1 では 1/(1−y) − 1 = y/(1−y)",
   sp.simplify(thB.subs(cc, 1) - yy / (1 - yy)) == 0 and near(100 * .01 / ((.99) * (1 - .01 + 1)), 1 / 2, .02))
e2w = 5.6e3 / NA - 2.5 * kB * 77
Pst = kB * 77 * (2 * pi * mN2 * kB * 77)**1.5 / h**3 * np.exp(-e2w / (kB * 77))
ok("発展5 注意：模型の P* の絶対値は実測 1e5 Pa の数百倍（使うのは P/P* だけ）", 100 < Pst / 1e5 < 1000, g(Pst / 1e5))

# ───────── 総合 ─────────
mw, ss, Aw, Ap = 18 * u, 1.0e19, 6.0, 1.0e-2
P0 = lambda T: kB * T * (2 * pi * mw * kB * T)**1.5 / h**3 * np.exp(-e / (kB * T))
tau = lambda T: ss * np.sqrt(2 * pi * mw * kB * T) / P0(T)
thw = lambda P, T=300: P / (P + P0(T))
ok("総合1(1) P0(300 K) = 5.0e-6 Pa。θ は 1.0e-3 Pa で 0.995、1.0e-5 Pa で 0.67、1.0e-7 Pa で 0.020",
   near(P0(300), 5.0e-6) and near(thw(1e-3), .995, .001) and near(thw(1e-5), .67, .006) and near(thw(1e-7), .020, .02), g(P0(300)))
ok("総合1(2) 1.0e-3 Pa の流束 3.6e19 /(m² s)、壁にいる時間の平均 56 s",
   near(1e-3 / np.sqrt(2 * pi * mw * kT300), 3.6e19) and near(tau(300), 56, .005), g(tau(300)))
zh = sp.symbols("sigma_s", positive=True)
ok("総合1(2) τ = σ_s h³ e^(ε0/k_BT)/(2πm(k_BT)²) と同じ",
   near(ss * h**3 * np.exp(e / kT300) / (2 * pi * mw * kT300**2), tau(300), 1e-9))
ok("総合1(3) 平均自由行程は 1.0e-3 Pa で 6.8 m（容器 1.0 m より長い）、平均の速さ 5.9e2 m/s", near(6.8e-3 / 1e-3, 6.8) and near(vbar(mw, 300), 5.9e2, .01))
tp = 4 * 1.0 / (vbar(mw, 300) * Ap)
ok("総合1(4) 壁がなければ時定数 0.67 s、1.0e-3 → 1.0e-7 Pa は 6.2 s", near(tp, .67, .006) and near(tp * np.log(1e4), 6.2, .005))
ratio = ss * Aw * kT300 / (P0(300) * 1.0)
ok("総合1(5) 壁と空間の分子の数の比（θ ≪ 1）は 5.0e4 倍", near(ratio, 5.0e4), g(ratio))
Ng3, Nw3 = 1e-3 / kT300, ss * Aw * thw(1e-3)
ok("総合1(5) 1.0e-3 Pa では、空間 2.4e17 個、壁 6.0e19 個", near(Ng3, 2.4e17) and near(Nw3, 6.0e19))
Tw = Aw / Ap * tau(300)
ta, tb = thw(1e-3), thw(1e-7)
tt = Tw * (np.log(ta / tb) - (ta - tb))
ok("総合1(6) (A壁/A穴)τ = 600 × 56 s = 3.4e4 s、1.0e-3 → 1.0e-7 Pa に 9.9e4 s = 28 時間",
   near(Tw, 3.4e4, .015) and near(tt, 9.9e4) and near(tt / 3600, 28, .02), g(tt))
solw = solve_ivp(lambda t, Y: [-(1 - 0) * P0(300) * Y[0] / (1 - Y[0]) * Ap / np.sqrt(2 * pi * mw * kT300) / (ss * Aw)], (0, tt), [ta], rtol=1e-9, atol=1e-14, method="LSODA")
ok("総合1(6) 微分方程式を数値で解いても同じ θ に着く", near(solw.y[0, -1], tb, .001), g(solw.y[0, -1]))
t1, t2 = sp.symbols("theta_1 theta_2", positive=True)
ok("総合1(6) ∫(1−θ)/θ dθ = ln(θ1/θ2) − (θ1 − θ2)",
   sp.simplify(sp.diff(sp.log(t1) - t1, t1) - (1 - t1) / t1) == 0)
ok("総合1(7) 450 K：P0 = 5.4 Pa、いる時間 6.3e-5 s、600 倍しても 0.038 s", near(P0(450), 5.4) and near(tau(450), 6.3e-5) and near(600 * tau(450), .038, .01))
Nend = 1e-6 / (kB * 450) + ss * Aw * thw(1e-6, 450)
ok("総合1(7) 450 K で 1.0e-6 Pa まで引いて閉じ、300 K にもどすと 1.4e-11 Pa", near(Nend / (ss * Aw) * P0(300), 1.4e-11, .025), g(Nend / (ss * Aw) * P0(300)))
ok("総合1(8) 200 kg の鉄を 150 K 温める熱 1.3e7 J、分子を引き離すエネルギー 9.6 J",
   near(200 / .0558 * 3 * R * 150, 1.3e7, .035) and near(ss * Aw * e, 9.6))
n7 = 1e-7 / kT300
ok("総合1(9) 1.0e-7 Pa でも 1 cm³ に 2.4e7 個（ゆらぎ 2.0e-4）、1辺 0.10 mm には 24 個（0.20）",
   near(n7 * 1e-6, 2.4e7) and near(1 / np.sqrt(n7 * 1e-6), 2.0e-4, .02) and near(n7 * 1e-12, 24, .01) and near(1 / np.sqrt(n7 * 1e-12), .20, .02))

# ───────── 読み物 ─────────
half = np.array([1, 3 / 2, 3 / 4, 1 / 8])
ok("読み物 第1章 重み 1/2 の要素3個：和 27/8、確率 8/27, 12/27, 6/27, 1/27", near(half.sum(), 27 / 8, 1e-12) and np.allclose(half / half.sum(), np.array([8, 12, 6, 1]) / 27))
ok("読み物 第1章 窒素の大気 250 K：高さ 7.6 km ごとに 1/e、10 km で 0.27 倍",
   near(kB * 250 / (4.65e-26 * 9.8), 7.6e3) and near(np.exp(-1e4 / (kB * 250 / (4.65e-26 * 9.8))), .27, .015))
ok("読み物 第2章 要素1個の和 3/2、3個の和 (3/2)³ = 27/8。平均のエネルギーは 1個 ε/3、3個 ε",
   near(1.5**3, 27 / 8, 1e-12) and near((half / half.sum() * np.arange(4)).sum(), 1, 1e-12))
Vs_ = sp.symbols("V_s", positive=True)
ok("読み物 第2章 Z ∝ V^N から P = Nk_BT/V、体積2倍で ln Z は N ln 2 増える",
   sp.simplify(sp.diff(N_ * sp.log(Vs_) / b, Vs_) - N_ / (b * Vs_)) == 0 and sp.simplify(sp.expand_log(sp.log((2 * Vs_)**N_ / Vs_**N_), force=True) - N_ * sp.log(2)) == 0)
for N0, mean, sd, rel in ((9, 3, 1.41, .47), (900, 300, 14.1, .047), (90000, 30000, 141, .0047)):
    s = np.sqrt(N0 * 2 / 9)
    ok(f"読み物 第3章 要素 {N0} 個：上にいる数 {mean} ± {sd}（相対 {rel}）", near(N0 / 3, mean) and near(s, sd, .005) and near(s / (N0 / 3), rel, .005))
ok("読み物 第4章 水素：273 K で 2.44R、35 K で 1.50R（本編の値）。z = 1 の目安 88 K はその間", 35 < Tr(IH) < 273)
ok("読み物 第5章 300 K の窒素の平均の速さ 476 m/s、2倍（952 m/s）より速い割合 1.7%",
   near(vbar(4.65e-26, 300), 476, .002) and near(quad(lambda t: 4 / np.sqrt(pi) * t * t * np.exp(-t * t), 2 * 2 / np.sqrt(pi), 10)[0], .017, .01),
   g(quad(lambda t: 4 / np.sqrt(pi) * t * t * np.exp(-t * t), 4 / np.sqrt(pi), 10)[0]))
Dair = 476 * 6.7e-8 / 3
ok("読み物 第5章 空気の D = 1.1e-5 m²/s、1 m 広がる時間 L²/(2D) は 4.7e4 s（約13時間）", near(Dair, 1.1e-5, .04) and near(1 / (2 * Dair), 4.7e4, .01) and near(1 / (2 * Dair) / 3600, 13, .02))
ok("読み物 第5章 平均自由行程 67 nm、分子の大きさの約180倍、1秒に 7e9 回ぶつかる", near(6.7e-8 / .37e-9, 180, .01) and near(476 / 6.7e-8, 7e9, .02))
Dp = kB * 293 / (6 * pi * 1e-3 * .5e-6)
ok("読み物 第5章 半径 0.50 μm の粒：1秒で 0.93 μm、100秒で 9.3 μm、1 cm には 3.7 年",
   near(np.sqrt(2 * Dp), .93e-6, .005) and near(np.sqrt(200 * Dp), 9.3e-6, .005) and near(1e-4 / (2 * Dp) / 3.156e7, 3.7, .01))
lam = 2.45e25 * 2.7e-26
ok("読み物 第6章 1辺 3.0 nm の立方体：平均 0.66 個、0個 0.52、1個 0.34、2個以上 0.14",
   near(lam, .66, .005) and near(np.exp(-lam), .52, .01) and near(lam * np.exp(-lam), .34, .01) and near(1 - np.exp(-lam) * (1 + lam), .14, .03))
ok("読み物 第6章 1辺 1 mm の立方体では平均 2.45e16 個で、相対 6.4e-9", near(1 / np.sqrt(2.45e16), 6.4e-9, .01))

# ───────── 書き手への注意に書いた数 ─────────
ok("注意 標準5：山の高さ K³/(54g²) は k_BT の14倍（x = K/(3g) で U が最大）",
   near(K5**3 / (54 * g5**2) / kT300, 14, .03) and near(.5 * K5 * (K5 / (3 * g5))**2 - g5 * (K5 / (3 * g5))**3, K5**3 / (54 * g5**2), 1e-9))
ok("注意 発展3：1.0 pN で k_BT/F = 4.1 nm", near(kT300 / 1e-12, 4.1e-9, .015))
ok("注意 標準9・基本3：小さな数の再確認（k_BT/e = 27 mV、310 K）", near(kB * 310 / e, .027, .015))
ok("時間：基本 165、標準 340、発展 390、総合 120、合計 1015 分",
   sum([15, 20, 20, 15, 15, 20, 20, 20, 20]) == 165 and sum([30, 30, 35, 40, 30, 40, 40, 35, 30, 30]) == 340 and sum([75, 80, 75, 90, 70]) == 390 and 165 + 340 + 390 + 120 == 1015)
ok("時間がないときの道すじ：110 + 95 + 120 = 325 分", 15 + 20 + 15 + 20 + 20 + 20 == 110 and 30 + 35 + 30 == 95)

ok("読み物 第3章 1個の分散 2/9、第4章 谷が4倍急なら幅は半分で a x² は同じ", near(1 / 3 * 2 / 3, 2 / 9, 1e-12) and np.sqrt(1 / 4) == .5 and 4 * .5**2 == 1)
ok("読み物 第4章 ダイヤモンド 0.73R は 3R の約4分の1、2原子の気体 2.5R", near(.73 / 3, .25, .03))
ok("読み物 第5章 100倍の距離に1万倍の時間（t ∝ x²）、第6章 P = P0 で 1/2、9P0 で 0.9", 100**2 == 10**4 and 1 / (1 + 1) == .5 and near(9 / 10, .9, 1e-12))
ok("読み物 第2章 要素2個の正方形 (3/2)² = 1 + 1/2 + 1/2 + 1/4", 1.5**2 == 1 + .5 + .5 + .25)

print("NG の数:", NG)
sys.exit(1 if NG else 0)
