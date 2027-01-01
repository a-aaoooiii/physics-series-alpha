# 問題集・読み物 第53巻の目次案の検算（ねらいに書いた式と数値を1つずつ確かめる）
import sys
import numpy as np
import sympy as sp
from scipy import integrate, optimize

hbar, me, e, kB = 1.055e-34, 9.109e-31, 1.602e-19, 1.381e-23
eps0, c, h = 8.854e-12, 2.998e8, 6.626e-34
H2 = 0.0381          # hbar^2/(2 m_e)  eV nm^2
kT = 0.0259          # 300 K, eV
N0 = 2.51e25         # 300 K, m = m_e の有効状態密度
KE = 1.44            # e^2/(4 pi eps0) eV nm
pi = np.pi
bad = 0


def ok(name, cond, info=""):
    global bad
    good = bool(cond)
    if not good:
        bad += 1
    print(("OK " if good else "NG ") + name + (f"  [{info}]" if info != "" else ""))


def near(name, val, target, rel=0.02):
    ok(name, abs(val - target) <= rel * abs(target) + 1e-300, f"{val:.5g} / {target:.5g}")


# ───────── 基本1 衝突の記録
s, tau, a = sp.symbols("s tau a", positive=True)
P = sp.exp(-s / tau) / tau
ok("基本1(1) 前の衝突からの時間の平均 = tau", sp.simplify(sp.integrate(s * P, (s, 0, sp.oo)) - tau) == 0)
ok("基本1(1) 別の道：<t^2>/2 / <t> = tau", sp.simplify(sp.integrate(s**2 * P, (s, 0, sp.oo)) / 2 / tau - tau) == 0)
ok("基本1(2) <t^2> = 2 tau^2", sp.simplify(sp.integrate(s**2 * P, (s, 0, sp.oo)) - 2 * tau**2) == 0)
n_, E_, m_, e_ = sp.symbols("n E m e", positive=True)
gain = m_ * (e_ * E_ / m_) ** 2 * 2 * tau**2 / 2
ok("基本1(2) 1回の衝突のあいだにもらう e^2E^2tau^2/m", sp.simplify(gain - e_**2 * E_**2 * tau**2 / m_) == 0)
ok("基本1(2) 体積・時間あたり n gain/tau = sigma E^2", sp.simplify(n_ * gain / tau - n_ * e_**2 * tau / m_ * E_**2) == 0)
nCu, sCu, tCu = 8.47e28, 5.96e7, 2.5e-14
vd = 1e6 / (nCu * e)
near("基本1(3) 銅 J=1e6 の流れの速さ 7.4e-5", vd, 7.4e-5)
near("基本1(3) 1回の衝突で渡す m vd^2 = 3.1e-20 eV", me * vd**2 / e, 3.1e-20)
near("基本1(3) J^2/sigma = 1.7e4 W/m^3", 1e12 / sCu, 1.7e4)
near("基本1(3) n/tau = 3.4e42", nCu / tCu, 3.4e42)
near("基本1(3) かけると一致", nCu / tCu * me * vd**2, 1.7e4, 0.03)
rng = np.random.default_rng(1)
# 乱数：衝突を起こし続け、ある時刻に見た「前の衝突からの時間」
ts = rng.exponential(1.0, size=(20000, 60)).cumsum(axis=1)
T0 = 20.0
last = np.where(ts < T0, ts, 0).max(axis=1)
near("基本1 乱数で確かめ（平均 = tau）", (T0 - last).mean(), 1.0, 0.03)

# ───────── 基本2 ブロッホ関数
x, A = sp.symbols("x a", positive=True)
I = sp.I
f1 = sp.exp(I * sp.pi * x / (2 * A)) * (2 + sp.cos(2 * sp.pi * x / A))
f2 = sp.sin(3 * sp.pi * x / A)
f3 = sp.cos(sp.pi * x / (2 * A))
f4 = sp.exp(I * sp.pi * x / (2 * A)) - sp.exp(-3 * I * sp.pi * x / (2 * A))
sh = lambda f: f.subs(x, x + A)
xs = {A: 1.0}


def ratio(f):
    F = sp.lambdify(x, f.subs(A, 1), "numpy")
    X = np.array([0.13, 0.37, 0.71, 1.9])
    return np.array(F(X + 1), dtype=complex) / np.array(F(X), dtype=complex)


ok("基本2 ア：a ずらすと i 倍（k=pi/2a）", np.allclose(ratio(f1), 1j))
ok("基本2 イ：a ずらすと -1 倍（k=pi/a）", np.allclose(ratio(f2), -1))
ok("基本2 ウ：決まった倍にならない", np.ptp(ratio(f3).real) > 0.5)
ok("基本2 エ：a ずらすと i 倍（k=pi/2a）", np.allclose(ratio(f4), 1j))
X = np.linspace(0, 2, 9)
F4 = sp.lambdify(x, f4.subs(A, 1), "numpy")
ok("基本2 エ：|psi|^2 = 4 sin^2(pi x/a)", np.allclose(abs(F4(X)) ** 2, 4 * np.sin(pi * X) ** 2))
ok("基本2 ウ：|psi|^2 の周期は 2a（a では変わる）", abs(np.cos(pi * 0.1 / 2) ** 2 - np.cos(pi * 1.1 / 2) ** 2) > 0.5
   and np.allclose(np.cos(pi * 0.1 / 2) ** 2, np.cos(pi * 2.1 / 2) ** 2))
near("基本2 ウ：空の格子でのエネルギー E1/4", (0.5) ** 2, 0.25)

# ───────── 基本3 四角いくぼみ
V0s, b = sp.symbols("V0 b", positive=True)
nn = sp.symbols("n", integer=True, positive=True)
VG = sp.integrate(-V0s * sp.cos(2 * sp.pi * nn * x / A), (x, -b / 2, b / 2)) / A
ok("基本3(1) V_G = -(V0/(pi n)) sin(n pi b/a)", sp.simplify(VG + V0s / (sp.pi * nn) * sp.sin(nn * sp.pi * b / A)) == 0)
gapn = lambda n, r: 2 / (pi * n) * abs(np.sin(n * pi * r))
near("基本3(2) b=a/2 の1番目 2V0/pi=0.637V0", gapn(1, 0.5), 0.637)
ok("基本3(2) b=a/2 の2番目は0", gapn(2, 0.5) < 1e-12)
near("基本3(2) くぼみの中の割合 cos^2(2pi x/a)=1/2", integrate.quad(lambda u: 2 * np.cos(2 * pi * u) ** 2, -0.25, 0.25)[0], 0.5)
near("基本3(2) 同 sin^2 も 1/2", integrate.quad(lambda u: 2 * np.sin(2 * pi * u) ** 2, -0.25, 0.25)[0], 0.5)
rr = np.linspace(0.01, 0.99, 981)
ok("基本3(3) 2番目が最大になるのは b=a/4, 3a/4", abs(gapn(2, 0.25) - gapn(2, rr).max()) < 1e-6 and abs(gapn(2, 0.75) - gapn(2, 0.25)) < 1e-12)
near("基本3(3) その値 V0/pi=0.318V0", gapn(2, 0.25), 0.318)
near("基本3(3) そのときの1番目 0.450V0", gapn(1, 0.25), 0.450)
ok("基本3(3) b と a-b で同じ", np.allclose([gapn(n, 0.3) for n in (1, 2, 3)], [gapn(n, 0.7) for n in (1, 2, 3)]))


# くぼみと壁をその場で入れかえると V_G の符号がすべて逆。原子の上に幅 a-b を置くと偶数番目だけ逆
vg = lambda n, r: -np.sin(n * pi * r) / (pi * n)
vswap = lambda n, r: integrate.quad(lambda u: -np.cos(2 * pi * n * u), r / 2, 1 - r / 2)[0]
ok("基本3(3) その場で入れかえると V_G の符号が全部逆", all(abs(vswap(n, 0.3) + vg(n, 0.3)) < 1e-9 for n in (1, 2, 3)))
ok("基本3 注意：原子の上に幅 a-b なら偶数番目だけ逆", all(abs(vg(n, 0.7) + (-1) ** n * vg(n, 0.3)) < 1e-12 for n in (1, 2, 3)))


# 平面波で数値（V0=0.02E1、b=a/2 と a/4）
def bands(VGf, k, M=12):
    G = np.arange(-M, M + 1)
    Hm = np.diag((k + 2 * G) ** 2.0).astype(complex)
    for i in range(len(G)):
        for j in range(len(G)):
            if i != j:
                Hm[i, j] += VGf(G[i] - G[j])
    return np.linalg.eigvalsh(Hm)


for r, t1, t2 in ((0.5, 0.637, 0.0), (0.25, 0.450, 0.318)):
    f = lambda n, r=r: -0.02 / (pi * n) * np.sin(n * pi * r)
    e1, e0 = bands(f, 1.0), bands(f, 0.0)
    ok(f"基本3 平面波25個の数値 b/a={r}", abs((e1[1] - e1[0]) / 0.02 - t1) < 0.01 and abs((e0[2] - e0[1]) / 0.02 - t2) < 0.01)

# ───────── 基本4 輪


def ring(N):
    Hm = np.zeros((N, N))
    for i in range(N):
        Hm[i, (i + 1) % N] -= 1
        Hm[(i + 1) % N, i] -= 1
    return np.linalg.eigvalsh(Hm)


def fill(ev, ne):
    lv = np.sort(np.repeat(ev, 2))
    return lv[:ne].sum()


ok("基本4(1) 6つの輪の準位 -2,-1,-1,1,1,2", np.allclose(ring(6), [-2, -1, -1, 1, 1, 2]))
near("基本4(1) 6つの輪の合計 -8t", fill(ring(6), 6), -8, 1e-9)
near("基本4(1) 4つの輪の合計 -4t", fill(ring(4), 4), -4, 1e-9)
near("基本4(2) 組3つ -6t（差 2t）", fill(ring(6), 6) + 6, -2, 1e-9)
near("基本4(3) 8つの輪 -4(1+√2)t = -9.66t", fill(ring(8), 8), -4 * (1 + 2**0.5), 1e-9)
near("基本4(3) 1つあたり 8: -1.207", fill(ring(8), 8) / 8, -1.207, 1e-3)
near("基本4(3) 1つあたり 6: -1.333", fill(ring(6), 6) / 6, -1.333, 1e-3)
near("基本4(3) 長い鎖 -4/pi = -1.273", -4 / pi, -1.273, 1e-3)
near("基本4 もう一歩：10 では -1.294", fill(ring(10), 10) / 10, -1.294, 1e-3)
near("基本4 もう一歩：4m+2 は -4/sin(pi/N)", fill(ring(14), 14), -4 / np.sin(pi / 14), 1e-9)
near("基本4 もう一歩：4m は -4/tan(pi/N)", fill(ring(12), 12), -4 / np.tan(pi / 12), 1e-9)

# ───────── 基本5 符号の変わる軌道
kk = np.linspace(-pi, pi, 2001)
Ep, Es = -3.0 + 0.8 * np.cos(kk), 0 - 1.0 * np.cos(kk)
near("基本5(2) p の帯の上端 -2.2", Ep.max(), -2.2, 1e-9)
near("基本5(2) s の帯の下端 -1.0", Es.min(), -1.0, 1e-9)
near("基本5(2) すき間 1.2 eV", Es.min() - Ep.max(), 1.2, 1e-9)
ok("基本5(2) どちらも k=0", abs(kk[Ep.argmax()]) < 1e-9 and abs(kk[Es.argmin()]) < 1e-9)
Epy = -3.0 - 0.8 * np.cos(kk)
ok("基本5(3) 鎖に垂直な p は上端が k=pi/a", abs(abs(kk[Epy.argmax()]) - pi) < 1e-9)
near("基本5(3) 1.2 eV の光の波数 6.1e-3 /nm", 1.2 / 197.3, 6.1e-3, 0.01)
near("基本5(3) pi/a（a=0.30）は 10.5 /nm", pi / 0.30, 10.5, 0.01)
near("基本5(3) 比 約1700分の1", (pi / 0.30) / (1.2 / 197.3), 1700, 0.02)
# 符号：重なる場所で phi_n phi_{n+1} V の符号（p: 向かい合う耳は逆符号）
g = np.linspace(-8, 9, 4001)
pz = lambda u: u * np.exp(-abs(u))
well = lambda u: -np.exp(-(u**2))
ok("基本5(1) 鎖にそう p の行列要素は正", np.trapezoid(pz(g) * well(g) * pz(g - 2), g) + np.trapezoid(pz(g) * well(g - 2) * pz(g - 2), g) > 0)

# ───────── 基本6 8つの席
ka8 = np.array([0, 1, -1, 2, -2, 3, -3, 4]) * pi / 4
v = np.sin(ka8)
near("基本6(1) 残り7つの速度の和 -1/√2", v.sum() - np.sin(3 * pi / 4), -1 / 2**0.5, 1e-9)
near("基本6(2) 1歩ずらすと空席は pi、和は0", abs(v.sum() - np.sin(pi)) + 1, 1, 1e-9)
near("基本6(2) もう1歩で和は +1/√2（電流は -e 倍で -0.71）", v.sum() - np.sin(5 * pi / 4), 1 / 2**0.5, 1e-9)
Eh = lambda q: -(-2 * np.cos(q))
near("基本6(3) 空席が 3pi/4a と pi/a のエネルギーの差 (2-√2)t=0.586t", Eh(3 * pi / 4) - Eh(pi), 2 - 2**0.5, 1e-9)

# ───────── 基本7 ドナーが近づきすぎると
aSi = 0.0529 * 11.7 / 0.26
aGa = 0.0529 * 12.9 / 0.067
near("基本7 ケイ素の a* 2.4 nm", aSi, 2.4, 0.01)
near("基本7 ヒ化ガリウムの a* 10.2 nm", aGa, 10.2, 0.01)
near("基本7(1) N=1e22 の平均の間隔 46 nm", (1e22) ** (-1 / 3) * 1e9, 46, 0.02)
near("基本7(1) a* の 19 倍", (1e22) ** (-1 / 3) * 1e9 / 2.4, 19, 0.02)
near("基本7(2) ケイ素の境 1/(4a*)^3 = 1.1e24", (4 * 2.4e-9) ** -3, 1.1e24, 0.03)
near("基本7(2) ヒ化ガリウムの境 1.5e22", (4 * 10.2e-9) ** -3, 1.5e22, 0.03)
near("基本7(2) 比 約77", (10.2 / 2.4) ** 3, 77, 0.01)
near("基本7 測った値 3.7e24 との比 約3", 3.7e24 / 1.1e24, 3.4, 0.02)
near("基本7 間隔にすると 1.5 倍の違い", (3.7e24 / 1.13e24) ** (1 / 3), 1.5, 0.02)

# ───────── 基本8 n 型どうし
near("基本8(1) 100倍で 0.119 V", kT * np.log(100), 0.119, 0.01)
near("基本8(1) 10倍ごとに 60 mV", kT * np.log(10) * 1e3, 60, 0.01)
ni = 9e15
near("基本8 右の正孔 n_i^2/N2 = 8.1e8", ni**2 / 1e23, 8.1e8)
near("基本8 左の正孔 8.1e10", ni**2 / 1e21, 8.1e10)

# ───────── 基本9 電極のずれ
Vp, Vm = 0.90e-3, -1.50e-3
VH, Voff = (Vp - Vm) / 2, (Vp + Vm) / 2
near("基本9(1) V_H = 1.20 mV", VH, 1.20e-3, 1e-9)
near("基本9(1) ずれの分 -0.30 mV", Voff, -0.30e-3, 1e-9)
RH9 = VH * 0.5e-3 / (2e-3 * 0.4)
near("基本9(1) R_H = 7.5e-4", RH9, 7.5e-4, 1e-3)
near("基本9(1) p = 8.3e21", 1 / (e * RH9), 8.3e21, 0.01)
Ey = VH / 2e-3
near("基本9(2) E_y = 0.60 V/m", Ey, 0.60, 1e-9)
near("基本9(2) mu B = 0.018", 0.045 * 0.40, 0.018, 1e-9)
Ex = Ey / 0.018
near("基本9(2) E_x = 33 V/m", Ex, 33.3, 0.01)
near("基本9(2) ずれ 9.0 um", 0.30e-3 / Ex, 9.0e-6, 1e-3)
near("基本9(3) 傾きの角 1.0 度", np.degrees(np.arctan(0.018)), 1.03, 0.01)

# ───────── 標準1 透明な導体
n1, m1, t1, eb = 1.0e27, 0.35 * me, 8.0e-15, 4.0
wp2 = n1 * e**2 / (eps0 * m1)
wp = wp2**0.5
near("標準1(1) omega_p = 3.0e15", wp, 3.0e15, 0.01)
near("標準1(1) omega_0 = omega_p/√eb = 1.5e15", wp / 2, 1.5e15, 0.01)
lam0 = 2 * pi * c / (wp / 2)
near("標準1(1) 境の波長 1.25 um", lam0 * 1e6, 1.25, 0.01)
near("標準1(1) すき間 3.6 eV は 344 nm", 1240 / 3.6, 344, 0.01)
w = 3.4e15
near("標準1 w=3.4e15 の波長 554 nm", 2 * pi * c / w * 1e9, 554, 0.01)
epsc = eb - wp2 / (w**2 + 1j * w / t1)
nc = np.sqrt(epsc)
al_exact = 2 * nc.imag * w / c
nr = (eb - wp2 / w**2) ** 0.5
al = wp2 / (nr * c * w**2 * t1)
near("標準1(2) 強さの減り方 alpha = wp^2/(n_r c w^2 tau)（複素屈折率と一致）", al, al_exact, 0.005)
near("標準1(2) n_r = 1.79", nr, 1.79, 0.005)
near("標準1(2) alpha = 1.8e5 /m", al, 1.8e5, 0.03)
near("標準1(2) omega tau = 27", w * t1, 27.2, 0.01)
sig = n1 * e**2 * t1 / m1
near("標準1(3) sigma = 6.4e5 S/m", sig, 6.4e5, 0.02)
prod = 1 / (sig * 2e-7) * al * 2e-7
near("標準1(3) 積 = 1/(eps0 c n_r (w tau)^2)", prod, 1 / (eps0 * c * nr * (w * t1) ** 2), 1e-6)
near("標準1(3) 積 0.28 ohm", prod, 0.284, 0.01)
near("標準1(3) 1/(eps0 c)=376.7", 1 / (eps0 * c), 376.7, 0.001)
near("標準1(3) 吸収 2.0% なら 14 ohm", prod / 0.02, 14.2, 0.01)
near("標準1(3) そのときの厚さ 0.11 um", 0.02 / al * 1e6, 0.11, 0.03)
nmax = n1 * (lam0 * 1e9 / 800) ** 2
near("標準1(4) 境を 800 nm より長くする n の上限 2.4e27", nmax, 2.4e27, 0.02)

# ───────── 標準4 粒子と反粒子
a30 = 0.30e-9
v0 = hbar * pi / (me * a30)
near("標準4(2) v0 = hbar pi/(m a) = 1.21e6", v0, 1.21e6, 0.01)
E1_30 = H2 * (pi / 0.30) ** 2
near("標準4 E1 = 4.18 eV", E1_30, 4.18, 0.005)
near("標準4 E1 = m v0^2/2", 0.5 * me * v0**2 / e, E1_30, 0.005)
near("標準4(2) m* = U/v0^2 = 0.060 m_e（U=0.50）", 0.5 * e / v0**2 / me, 0.060, 0.01)
near("標準4(2) m*/m = U/(2E1)", 0.5 / (2 * E1_30), 0.060, 0.01)
near("標準4(2) 本編の式 1/(1+2E1/U)=0.056", 1 / (1 + 2 * E1_30 / 0.5), 0.056, 0.01)
near("標準4(2) hv0D=0.75U で E=1.25U、速さ 0.60 v0", 0.75 / (1 + 0.75**2) ** 0.5, 0.60, 1e-9)
near("標準4(1) 捨てた項の割合 Delta a/(2pi)", (hbar**2 * 1e8**2 / (2 * me)) / (hbar * v0 * 1e8), 1e8 * a30 / (2 * pi), 1e-6)
for nm, Eg, ms, tv in (("InSb", 0.17, 0.014, 1.03e6), ("InAs", 0.354, 0.023, 1.16e6), ("GaAs", 1.42, 0.067, 1.37e6)):
    near(f"標準4(3) {nm} の v0 = √(Eg/2m*)", (Eg * e / (2 * ms * me)) ** 0.5, tv, 0.01)
near("標準4(3) 光の速さの約 290 分の1（InSb）", c / 1.03e6, 290, 0.01)
near("標準4(4) 2 m c^2 = 1.02 MeV", 2 * me * c**2 / e / 1e6, 1.02, 0.01)
near("標準4(4) InSb のすき間の 600 万倍", 2 * me * c**2 / e / 0.17, 6.0e6, 0.01)

near("標準4(3) すき間は 8 倍", 1.42 / 0.17, 8.35, 0.002)
near("標準4(3) v0 は 3 割の差", 1.37 / 1.03, 1.33, 0.002)

# ───────── 標準2 円を切って貼り直す
kF = 2 * pi**0.5
near("標準2(1) k_F a = 3.545", kF, 3.545, 1e-3)
ok("標準2(1) pi < k_F a < √2 pi", pi < kF < 2**0.5 * pi)
near("標準2(1) 円の面積 = ゾーンの面積", pi * kF**2, 4 * pi**2, 1e-9)
th = np.arccos(pi / kF)
near("標準2(2) theta0 = 0.482 rad", th, 0.482, 2e-3)
near("標準2(2) 27.6 度", np.degrees(th), 27.6, 2e-3)
near("標準2(2) sin(theta0) = 0.463", np.sin(th), 0.463, 2e-3)
near("標準2(2) cos(theta0) = √pi/2 = 0.886", np.cos(th), 0.886, 1e-3)
caps = 4 * kF**2 * (th - np.sin(th) * np.cos(th))
near("標準2(2) はみ出した4つの弓形の面積 3.58/a^2", caps, 3.58, 0.003)
near("標準2(2) ゾーンの 9.1%", caps / (4 * pi**2), 0.0906, 0.003)
near("標準2(2) 単位胞あたり電子0.18個、正孔0.18個", 2 * caps / (4 * pi**2), 0.18, 0.01)
gx = np.linspace(-pi, pi, 1501)
KX, KY = np.meshgrid(gx, gx)
near("標準2(2) 角の空き（格子点で数える）", (KX**2 + KY**2 > kF**2).mean(), 0.0906, 0.02)
near("標準2(4) 電子1つなら k_F a = √(2pi) = 2.51 < pi", (2 * pi) ** 0.5, 2.51, 0.002)

# ───────── 標準3 混ぜる割合
zf, zb = 3**0.5 * pi / 4, 2**0.5 * pi / 3
near("標準3(1) 面心 √3pi/4 = 1.36", zf, 1.36, 0.001)
near("標準3(1) 体心 √2pi/3 = 1.48", zb, 1.48, 0.001)
near("標準3(1) 面心 k_F = √3pi/a", (3 * pi**2 * 4 * zf) ** (1 / 3), 3**0.5 * pi, 1e-9)
near("標準3(1) 体心 k_F = √2pi/a", (3 * pi**2 * 2 * zb) ** (1 / 3), 2**0.5 * pi, 1e-9)
near("標準3(3) 銅 k_F/境目 = 0.90", (1 / zf) ** (1 / 3), 0.902, 0.002)
near("標準3(3) 境目の自由電子のエネルギー 8.6 eV", 7.0 / (1 / zf) ** (2 / 3), 8.6, 0.003)
near("標準3(3) 触れるのに要る |V_G| 1.6 eV", 7.0 / (1 / zf) ** (2 / 3) - 7.0, 1.6, 0.01)

# ───────── 標準5 強く押すほど流れなくなる
w5, t5 = sp.symbols("omega tau5", positive=True)
ok("標準5(1) ∫e^{-s/tau}/tau sin(ws) ds = w tau/(1+w²tau²)", sp.simplify(sp.integrate(sp.exp(-s / t5) / t5 * sp.sin(w5 * s), (s, 0, sp.oo)) - w5 * t5 / (1 + w5**2 * t5**2)) == 0)
Ws, as5, F5, hb5 = sp.symbols("W a5 F hbar5", positive=True)
vbar = Ws * as5 / (2 * hb5) * (F5 * as5 * t5 / hb5) / (1 + (F5 * as5 * t5 / hb5) ** 2)
ok("標準5(1) 弱い力で F tau/m*、m*=2hbar²/(W a²)", sp.simplify(sp.limit(vbar / F5, F5, 0) - t5 / (2 * hb5**2 / (Ws * as5**2))) == 0)
ok("標準5(2) 最大は F a tau/hbar = 1", sp.solve(sp.diff(vbar, F5), F5) == [hb5 / (as5 * t5)])
ok("標準5(2) 最大の速さ W a/(4 hbar)", sp.simplify(vbar.subs(F5, hb5 / (as5 * t5)) - Ws * as5 / (4 * hb5)) == 0)
ES = hbar / (e * 10e-9 * 2.0e-13)
near("標準5(2) 超格子の電場 3.3e5 V/m", ES, 3.3e5, 0.01)
near("標準5(2) 周期1つあたり 3.3 mV", ES * 10e-9 * 1e3, 3.3, 0.01)
near("標準5(2) 最大の速さ 7.6e4 m/s", 0.020 * e * 10e-9 / (4 * hbar), 7.6e4, 0.005)
near("標準5(2) 有効質量 0.076 m_e", 2 * hbar**2 / (0.020 * e * (10e-9) ** 2) / me, 0.076, 0.01)
near("標準5(2) 3倍の電場で最大の 0.60 倍", 2 * 3 / (1 + 9), 0.60, 1e-9)
near("標準5(2) そのとき T_B = 2 pi tau", 2 * pi * hbar / (e * ES * 10e-9) / 2.0e-13, 2 * pi, 1e-9)
kf5, q5, k05 = sp.symbols("kf q k0", positive=True)
avg = sp.integrate(sp.sin((k05 + q5) * as5), (k05, -kf5, kf5)) / (2 * kf5)
ok("標準5(3) |k0|<k_F の平均 = sin(qa) sin(k_F a)/(k_F a)", sp.simplify(sp.expand_trig(avg - sp.sin(q5 * as5) * sp.sin(kf5 * as5) / (kf5 * as5))) == 0)
near("標準5(3) 1/4 と 3/4 まで埋めたときが同じ", np.sin(pi / 4), np.sin(3 * pi / 4), 1e-9)
near("標準5(3) 満ちた帯は0", np.sin(pi) + 1, 1, 1e-9)
near("標準5(3) 半分の 0.71 倍", np.sin(pi / 4), 0.71, 0.005)
ECu = hbar / (e * 0.26e-9 * tCu)
near("標準5(4) 銅で要る電場 1.0e8 V/m", ECu, 1.0e8, 0.02)
near("標準5(4) そのときの発熱 6e23 W/m³", sCu * ECu**2, 6.1e23, 0.02)
# 乱数：衝突のたびに k=0 に戻る電子の平均の速度（w tau = 1.5）
sfl = rng.exponential(1.0, 400000)
near("標準5(1) 乱数で確かめ", ((1 - np.cos(1.5 * sfl)) / 1.5).mean() / sfl.mean(), 1.5 / (1 + 1.5**2), 0.01)

# ───────── 標準6 粒の大きさと色
me6, mh6, er6, Eg6 = 0.13, 0.45, 10.0, 1.74
Aq = H2 * pi**2 * (1 / me6 + 1 / mh6)
Bq = 1.79 * KE / er6
near("標準6(1) 閉じこめ 3.73/R^2", Aq, 3.73, 0.003)
near("標準6(2) 引き合い 0.258/R", Bq, 0.258, 0.003)
EQ = lambda R: Eg6 + Aq / R**2 - Bq / R
near("標準6(3) R=2.0: 2.54 eV", EQ(2.0), 2.54, 0.002)
near("標準6(3) 488 nm", 1240 / EQ(2.0), 488, 0.002)
near("標準6(3) R=3.0: 2.07 eV", EQ(3.0), 2.07, 0.002)
near("標準6(3) 600 nm", 1240 / EQ(3.0), 600, 0.002)
near("標準6(3) 大きな粒 1.74 eV は 713 nm", 1240 / 1.74, 713, 0.002)
mu6 = me6 * mh6 / (me6 + mh6)
near("標準6(2) 電子と正孔の対の半径 5.2 nm", 0.0529 * er6 / mu6, 5.2, 0.01)
near("標準6(3) R=2.5 で 2.23 eV", EQ(2.5), 2.23, 0.003)
dE = (-2 * Aq / 2.5**2 + Bq / 2.5) * 0.05
near("標準6(3) 5% の大きさのばらつきで 0.054 eV", abs(dE), 0.054, 0.02)
near("標準6(3) 波長で 14 nm", 1240 / EQ(2.5) ** 2 * abs(dE), 13.6, 0.03)
near("標準6(4) R=2.0, a=0.60 で k a = pi a/R = 0.94", pi * 0.6 / 2, 0.94, 0.005)
near("標準6(4) コサインの帯なら約7%小さい", 2 * (1 - np.cos(0.942)) / 0.942**2, 0.93, 0.005)


# クーロンの平均 1.79/R の確かめ
def coul():
    # 半径1の球の中の sin(pi r)/r の密度 2 sin^2(pi r) が作るポテンシャル
    q = lambda r: 2 * np.sin(pi * r) ** 2
    Q = lambda r: r - np.sin(2 * pi * r) / (2 * pi)
    return 2 * integrate.quad(lambda r: q(r) * Q(r) / r, 1e-9, 1)[0]


near("標準6(2) <1/|r1-r2|> = 1.79/R", coul(), 1.79, 0.003)

# ───────── 標準7 光と運び手
r7, Nd7, ni7 = 1.0e-16, 1.0e22, 1.0e16
tau7 = 1 / (r7 * Nd7)
near("標準7(1) 暗いときの正孔 1e10", ni7**2 / Nd7, 1e10, 1e-9)
near("標準7(2) 寿命 1/(r N_d) = 1.0 us", tau7, 1.0e-6, 1e-9)
g7 = 1e26
d7 = (-Nd7 + (Nd7**2 + 4 * g7 / r7) ** 0.5) / 2
near("標準7(2) g=1e26 で増えた分 1.0e20", d7, 1.0e20, 0.011)
near("標準7(2) 電子は1%増", d7 / Nd7, 0.01, 0.011)
near("標準7(2) 正孔は 1e10 倍", d7 / 1e10, 1e10, 0.011)
near("標準7(3) g=6 r N_d^2 で増えた分 2N_d", (-1 + (1 + 24) ** 0.5) / 2, 2, 1e-9)
near("標準7(3) その g は 6.0e28", 6 * r7 * Nd7**2, 6.0e28, 1e-9)
sol = integrate.solve_ivp(lambda t, y: -y * (1 + y), (0, 3), [2.0], rtol=1e-9, atol=1e-12, dense_output=True)
dl = lambda t: 1 / (1.5 * np.exp(t) - 1)
ok("標準7(3) 消えかた N_d/(1.5 e^{t/tau}-1)", all(abs(sol.sol(t)[0] - dl(t)) < 1e-6 for t in (0.2, 1, 2.5)))
near("標準7(3) はじめの半減 ln(4/3)=0.288 tau", np.log(4 / 3), 0.288, 0.002)
near("標準7(3) そのとき N_d", dl(np.log(4 / 3)), 1, 1e-9)
near("標準7(3) あとの半減 0.693 tau", np.log(2), 0.693, 0.001)
near("標準7(4) kT ln(np/n_i^2) = 0.60 eV", kT * np.log(1e22 * 1e20 / 1e32), 0.596, 0.002)

# ───────── 標準8 C-V
W_, ep, AA, B_, mm = sp.symbols("W epsilon S B m", positive=True)
xx = sp.symbols("xx", positive=True)
Nx = B_ * xx**sp.Rational(1, 3)  # 例の分布
Vt = e_ / ep * sp.integrate(xx * Nx, (xx, 0, W_))
Q_ = e_ * AA * sp.integrate(Nx, (xx, 0, W_))
CV = sp.simplify(sp.diff(Q_, W_) / sp.diff(Vt, W_))
ok("標準8(2) C = eps S/W（分布によらない）", sp.simplify(CV - ep * AA / W_) == 0)
slope = sp.diff((W_ / (ep * AA)) ** 2, W_) / sp.diff(Vt, W_)
ok("標準8(3) N(W) = 2/(e eps S^2 d(1/C^2)/dV)", sp.simplify(2 / (e_ * ep * AA**2 * slope) - Nx.subs(xx, W_)) == 0)
epSi = 11.7 * eps0
near("標準8 eps = 1.036e-10", epSi, 1.036e-10, 0.001)
near("標準8(3) 傾き 1.2e19 -> N=1.0e22", 2 / (e * epSi * 1e-12 * 1.2e19), 1.0e22, 0.01)
near("標準8(3) 傾き 2.4e18 -> N=5.0e22", 2 / (e * epSi * 1e-12 * 2.4e18), 5.0e22, 0.01)
near("標準8(3) 折れ目 1/C^2=2.3e19 の深さ 0.50 um", (2.3e19) ** 0.5 * epSi * 1e-6 * 1e6, 0.50, 0.01)
Vb = 2.3e19 / 1.2e19
near("標準8(3) 折れ目の V_bi-V = 1.9 V", Vb, 1.9, 0.01)
near("標準8(3) 折れ目の C = 0.21 nF", (2.3e19) ** -0.5, 2.1e-10, 0.01)
m8 = sp.symbols("m8")
ok("標準8(4) N=B x^m なら C ∝ V^{-1/(m+2)}：m=-3/2 で -2 乗", sp.solve(-1 / (m8 + 2) + 2, m8) == [sp.Rational(-3, 2)])
for q8, ex8 in ((0, -sp.Rational(1, 2)), (1, -sp.Rational(1, 3)), (sp.Rational(-3, 2), -2)):
    V8 = sp.integrate(xx * xx**q8, (xx, 0, W_))
    ok(f"標準8(4) N ∝ x^{q8} で C ∝ V^{ex8}", sp.simplify((V8.subs(W_, 2 * W_) / V8) ** ex8 - sp.Rational(1, 2)) == 0)

# ───────── 標準9 動くかたまり
t, D, vv, tp, NN = sp.symbols("t D v tau_p N", positive=True)
xr = sp.symbols("xr", real=True)
sol9 = NN / sp.sqrt(4 * sp.pi * D * t) * sp.exp(-((xr - vv * t) ** 2) / (4 * D * t) - t / tp)
res = sp.diff(sol9, t) - D * sp.diff(sol9, xr, 2) + vv * sp.diff(sol9, xr) + sol9 / tp
ok("標準9(1) 解が方程式を満たす", sp.simplify(res / sol9) == 0)
d9, V9, t9, s9 = 10e-3, 10.0, 53e-6, 3.8e-6
mu9 = d9 / t9 / (V9 / d9)
near("標準9(3) 移動度 0.19", mu9, 0.19, 0.01)
D9 = (d9 / t9 * s9) ** 2 / (2 * t9)
near("標準9(3) D = 4.8e-3", D9, 4.85e-3, 0.01)
near("標準9(3) D/mu = 0.026 V", D9 / mu9, 0.0257, 0.01)
near("標準9(2) sigma_t/t0 = √(2kT/eV) = 0.072", (2 * kT / V9) ** 0.5, 0.072, 0.001)
near("標準9(2) 実測 3.8/53", 3.8 / 53, 0.072, 0.01)
ok("標準9(2) 文字の式 sigma_t/t0", sp.simplify(sp.sqrt(2 * D * d9 / vv) / vv / (d9 / vv) - sp.sqrt(2 * D / (vv * d9))) == 0)
near("標準9(4) 面積の比 0.59 で寿命 100 us", 53e-6 / np.log(1 / 0.59), 100e-6, 0.01)
near("標準9(4) ln(1/0.59)=0.53", np.log(1 / 0.59), 0.53, 0.01)

# ───────── 発展1 表面の電子
E1 = E1_30
U = 0.50
near("発展1(1) まん中での q = (U/2E1) pi/a = 0.626 /nm", U / (2 * E1) * pi / 0.30, 0.626, 0.005)
near("発展1(1) 1/q = 1.6 nm", 1 / (U / (2 * E1) * pi / 0.30), 1.60, 0.005)
near("発展1(1) a の 5.3 倍", 1 / (U / (2 * E1) * pi / 0.30) / 0.30, 5.3, 0.01)
Es_f = lambda V0: E1 + U * (1 - 2 * E1 / V0)
near("発展1(3) V0=2E1 で E=E1", Es_f(2 * E1), E1, 1e-9)
near("発展1 V0→E1 で下の端", Es_f(E1), E1 - U, 1e-9)
near("発展1 V0→∞ で上の端", Es_f(1e12), E1 + U, 1e-6)
near("発展1(3) 外の減り方 1/kappa = a/pi = 0.095 nm", (H2 / E1) ** 0.5, 0.0955, 0.002)
near("発展1(3) V0 = 2E1 = 8.4 eV", 2 * E1, 8.4, 0.006)
near("発展1(2) V0=3E1 なら上から 2U/3 = E1+U/3", Es_f(3 * E1) - E1, U / 3, 1e-9)


# 数値：x>0 の結晶を転送行列で1周期進め、減る解の対数微分を外の kappa と合わせる
def decay_logder(E, Uu, sgn=-1):
    a = 0.30
    M = np.eye(2)
    N = 600
    dx = a / N
    for i in range(N):
        xm = (i + 0.5) * dx
        Vx = sgn * 2 * Uu * np.cos(2 * pi * xm / a)
        q2 = (E - Vx) / H2
        k = np.sqrt(complex(q2))
        cc, ss = np.cos(k * dx), np.sin(k * dx) / k
        M = np.array([[cc, ss], [-(k**2) * ss, cc]]).real @ M
    ev, vec = np.linalg.eig(M)
    if np.iscomplex(ev).any() and abs(ev[0].imag) > 1e-9:
        return None
    i = np.argmin(abs(ev))
    return (vec[1, i] / vec[0, i]).real, abs(ev[i].real)


def surface(Uu, V0, sgn=-1):
    f = lambda E: decay_logder(E, Uu, sgn)[0] - np.sqrt((V0 - E) / H2)
    Eg = np.linspace(E1 - 0.97 * Uu, E1 + 0.97 * Uu, 61)
    vals = []
    for E in Eg:
        d = decay_logder(E, Uu, sgn)
        vals.append(np.nan if d is None else d[0] - np.sqrt((V0 - E) / H2))
    vals = np.array(vals)
    for i in range(60):
        if np.isfinite(vals[i]) and np.isfinite(vals[i + 1]) and vals[i] * vals[i + 1] < 0 and abs(vals[i]) + abs(vals[i + 1]) < 60:
            return optimize.brentq(f, Eg[i], Eg[i + 1])
    return None


for Uu in (0.05, 0.10):
    for q in (1.5, 2.0, 3.0):
        E = surface(Uu, q * E1)
        ok(f"発展1(2) 数値 U={Uu} V0={q}E1：(E-E1)/U = 1-2E1/V0", E is not None and abs((E - E1) / Uu - (1 - 2 / q)) < 0.06,
           None if E is None else f"{(E-E1)/Uu:.3f} / {1-2/q:.3f}")
ok("発展1(2) 表面がイオンのあいだ（符号が逆）なら解なし", surface(0.10, 2 * E1, +1) is None)
E05 = surface(0.50, 2 * E1)
ok("発展1(3) U=0.50 でも (E-E1)/U のずれは 0.2 以下", E05 is not None and abs((E05 - E1) / 0.5) < 0.2, None if E05 is None else f"{(E05-E1)/0.5:.3f}")

# ───────── 発展2 ゆがむ列
dl_ = 0.0733
kq = np.linspace(-pi / 2, pi / 2, 20001)
band = lambda q, d: 2 * np.sqrt(np.cos(q) ** 2 + d**2 * np.sin(q) ** 2)
Hk = np.array([[0, -(1.2 + 0.8 * np.exp(-2j * 0.7))], [-(1.2 + 0.8 * np.exp(2j * 0.7)), 0]])
near("発展2(1) 帯 ±2t√(cos²ka+δ² sin²ka)", np.linalg.eigvalsh(Hk)[1], band(0.7, 0.2), 1e-9)
near("発展2(1) すき間 4tδ", 2 * band(pi / 2, 0.1), 0.4, 1e-9)
Iex = lambda d: integrate.quad(lambda th: np.sqrt(np.cos(th) ** 2 + d**2 * np.sin(th) ** 2), 0, pi / 2, limit=200)[0]
Iap = lambda d: 1 + d**2 / 2 * (np.log(4 / d) - 0.5)
for d in (0.03, 0.0733, 0.2):
    ok(f"発展2 与える近似の積分 δ={d}", abs(Iex(d) - Iap(d)) < 0.02 * (Iex(d) - 1), f"{Iex(d)-1:.5g} / {Iap(d)-1:.5g}")
near("発展2(2) 4 e^{-4} = 0.0733", 4 * np.exp(-4), 0.0733, 0.001)
Kt = 12 / pi  # pi K/(4t) = 3
ftot = lambda d: -4 / pi * Iex(d) + Kt * d**2 / 2
opt = optimize.minimize_scalar(ftot, bounds=(0.005, 0.5), method="bounded", options={"xatol": 1e-7})
near("発展2(2) 正確な積分で最小にした δ0（piK/4t=3）", opt.x, 4 * np.exp(-4), 0.015)
near("発展2(2) 得 = t δ0²/pi", ftot(1e-9) - ftot(opt.x), opt.x**2 / pi, 0.02)
near("発展2(2) K/t = 12/pi = 3.8", Kt, 3.82, 0.002)
near("発展2(2) t=2.5 eV ですき間 0.73 eV", 4 * 2.5 * 0.0733, 0.733, 0.001)
near("発展2(2) 得は 4.3 meV", 2.5 * 0.0733**2 / pi * 1e3, 4.28, 0.005)
near("発展2(2) 0.73 eV の光は 1700 nm", 1240 / 0.733, 1700, 0.01)
near("発展2 e^{-4}=0.0183", np.exp(-4), 0.0183, 0.002)
near("発展2(2) K を2倍（piK/4t=6）で δ0 = 4e^{-7} = 0.0036", 4 * np.exp(-7), 0.00365, 0.002)
near("発展2(3) 原子1つに電子 2/3 個なら k_F = pi/(3a)", (2 / 3) * pi / 2, pi / 3, 1e-9)
near("発展2(3) 新しい周期 pi/k_F = 3a", pi / (pi / 3), 3, 1e-9)

# ───────── 発展3 等エネルギー線
ml, mt = 0.98, 0.19
near("発展3(2) √(ml mt) = 0.43", (ml * mt) ** 0.5, 0.431, 0.002)
fc = e * 1.0 / (2 * pi * me) / 1e9
near("発展3(2) m_e, 1 T で 28.0 GHz", fc, 28.0, 0.002)
near("発展3(2) 0.19 で 147 GHz", fc / 0.19, 147, 0.004)
near("発展3(2) 0.43 で 65 GHz", fc / 0.4315, 65, 0.005)
m111 = (1 / 3 / mt**2 + 2 / 3 / (ml * mt)) ** -0.5
near("発展3(2) (111) では1本 0.28", m111, 0.279, 0.003)
near("発展3(2) 100 GHz", fc / m111, 100, 0.005)


def mc_num(Bdir):  # 楕円体の谷（軸 x）で運動方程式の固有角振動数
    B = np.array(Bdir, float)
    B /= np.linalg.norm(B)
    Mi = np.diag([1 / ml, 1 / mt, 1 / mt])
    X = np.array([[0, B[2], -B[1]], [-B[2], 0, B[0]], [B[1], -B[0], 0]])
    ev = np.linalg.eigvals(X @ Mi)
    return 1 / max(abs(ev.imag))


near("発展3 運動方程式の固有値：軸に垂直", mc_num([0, 0, 1]), (ml * mt) ** 0.5, 1e-9)
near("発展3 運動方程式の固有値：軸に平行", mc_num([1, 0, 0]), mt, 1e-9)
near("発展3 運動方程式の固有値：(111)", mc_num([1, 1, 1]), m111, 1e-9)


# 正方格子：周期と dA/dE（t=1, a=1, hbar=eB=1）
def area(E):
    f = lambda kx: np.arccos(np.clip(-E / 2 - np.cos(kx), -1, 1))
    km = np.arccos(-E / 2 - 1) if E < 0 else pi
    return 4 * integrate.quad(f, 0, km, limit=300)[0]


def period(E):
    km = np.arccos(-E / 2 - 1)

    def rhs(t, y):
        vx, vy = 2 * np.sin(y[0]), 2 * np.sin(y[1])
        return [-vy, vx]

    ev = lambda t, y: y[1] if t > 1e-6 else 1.0
    ev.terminal, ev.direction = False, 0
    s = integrate.solve_ivp(rhs, (0, 200), [km, 0.0], events=lambda t, y: y[1], rtol=1e-10, atol=1e-12)
    tz = [q for q in s.t_events[0] if q > 1e-3]
    return tz[1]


for E in (-3.5, -2.0, -0.5):
    dA = (area(E + 1e-3) - area(E - 1e-3)) / 2e-3
    near(f"発展3(1) T = (hbar²/eB) dA/dE（E={E}t）", period(E), dA, 0.002)
near("発展3(3) 底の近くの周期 2pi m*/(eB)、m*=hbar²/(2ta²)", period(-3.999), pi, 0.002)
ok("発展3(3) まん中に近づくと周期が長くなる", period(-1e-3) > 1.5 * period(-0.1) > 1.5 * period(-2.0), f"{period(-2.0):.2f},{period(-0.1):.2f},{period(-1e-3):.2f}")
near("発展3(1) 1 T で hbar/(eB) = 6.6e-16 m^2", hbar / e, 6.59e-16, 0.002)
near("発展3(3) k の pi/a（a=0.30）は 6.9 um", hbar / e * pi / 0.3e-9 * 1e6, 6.9, 0.003)

# ───────── 発展5 2種類の運び手
n4, p4, u1, u2, Bz = sp.symbols("n p mu_e mu_h B", positive=True)
# J = Jx + iJy、E = Ex + iEy。v = s mu (E + v×B)、v×B -> -i B v
Ec = sp.symbols("Ec")
vof = lambda sgn, mu: sgn * mu / (1 + I * sgn * mu * Bz)
S_ = e_ * (p4 * vof(1, u2) - n4 * vof(-1, u1))
rho = sp.simplify(1 / S_)
Rxx = e_**-1 * ((n4 * u1 + p4 * u2) + (n4 * u1 * u2**2 + p4 * u2 * u1**2) * Bz**2) / ((n4 * u1 + p4 * u2) ** 2 + (p4 - n4) ** 2 * u1**2 * u2**2 * Bz**2)
RHf = e_**-1 * (p4 * u2**2 - n4 * u1**2 + (p4 - n4) * u1**2 * u2**2 * Bz**2) / ((n4 * u1 + p4 * u2) ** 2 + (p4 - n4) ** 2 * u1**2 * u2**2 * Bz**2)
num = {n4: 1.3, p4: 2.1, u1: 0.7, u2: 0.4, Bz: 1.9, e_: 1.0}
rv = complex(rho.subs(num))
near("発展5(1) 抵抗率の式", rv.real, float(Rxx.subs(num)), 1e-9)
near("発展5(1) ホール係数の式", rv.imag / 1.9, float(RHf.subs(num)), 1e-9)
ok("発展5(2) 弱い磁場で本編の定理", sp.simplify(sp.limit(RHf, Bz, 0) - (p4 * u2**2 - n4 * u1**2) / (e_ * (n4 * u1 + p4 * u2) ** 2)) == 0)
ok("発展5(2) 強い磁場で 1/(e(p-n))", sp.simplify(sp.limit(RHf, Bz, sp.oo) - 1 / (e_ * (p4 - n4))) == 0)
ok("発展5(2) 抵抗率は (n/mu_e+p/mu_h)/(e(p-n)²) で頭打ち", sp.simplify(sp.limit(Rxx, Bz, sp.oo) - (n4 / u1 + p4 / u2) / (e_ * (p4 - n4) ** 2)) == 0)
ok("発展5(2) n=p なら (1+mu_e mu_h B²)/(en(mu_e+mu_h))", sp.simplify(Rxx.subs(p4, n4) - (1 + u1 * u2 * Bz**2) / (e_ * n4 * (u1 + u2))) == 0)
ok("発展5(2) n=p なら R_H は B によらない", sp.simplify(RHf.subs(p4, n4) - (u2 - u1) / (e_ * n4 * (u1 + u2))) == 0)
nAl = 1.81e29 / 3
near("発展5(3) アルミニウムの原子の数密度 6.0e28", nAl, 6.03e28, 0.002)
near("発展5(3) 強い磁場の R_H = +1.0e-10", 1 / (e * nAl), 1.035e-10, 0.005)
near("発展5(3) 自由電子の値 -3.4e-11 の -3 倍", 1 / (e * 3 * nAl), 3.45e-11, 0.005)
near("発展5(3) p=1.5n, mu_e=2mu_h で符号が変わる mu_h B = √5/2 = 1.12", 1.25**0.5, 1.118, 0.001)
near("発展5(3) 式に入れて0", float((p4 * u2**2 - n4 * u1**2 + (p4 - n4) * u1**2 * u2**2 * Bz**2).subs({p4: 1.5, n4: 1, u1: 2, u2: 1, Bz: 1.25**0.5})) + 1, 1, 1e-9)

# ───────── 発展4 トランジスタ
xw, Wd, Ln = sp.symbols("x_ W_ L_n", positive=True)
dn = sp.sinh((Wd - xw) / Ln) / sp.sinh(Wd / Ln)
ok("発展4(1) 拡散の方程式を満たす", sp.simplify(sp.diff(dn, xw, 2) - dn / Ln**2) == 0 and sp.simplify(dn.subs(xw, Wd)) == 0)
al5 = sp.simplify(sp.diff(dn, xw).subs(xw, Wd) / sp.diff(dn, xw).subs(xw, 0))
near("発展4(1) 届く割合 1/cosh(W/L)", float(al5.subs({Wd: 1.0, Ln: 0.8})), 1 / np.cosh(1.25), 1e-9)
WL = 1 / 59
near("発展4(2) 途中で消える割合 W²/(2L²) = 1.4e-4", np.cosh(WL) - 1, WL**2 / 2, 1e-3)
near("発展4(3) 1.4e-4", WL**2 / 2, 1.44e-4, 0.005)
inj = 1.2e-3 * 1e22 * 1.0 / (3.5e-3 * 1e24 * 1.0)
near("発展4(3) 正孔の逆の注入 3.4e-3", inj, 3.43e-3, 0.002)
near("発展4(3) 増幅 280 倍", 1 / (WL**2 / 2 + inj), 280, 0.005)
near("発展4(3) W=10 um なら L_n=59 um で 21 倍", 1 / ((10 / 59) ** 2 / 2 + 10 * inj), 20.6, 0.005)
rev = 1.2e-3 * 1e22 * 1.0 / (3.5e-3 * 1e21 * 35)
near("発展4(3) 逆につなぐと 1/beta=0.098、約10倍", 1 / (rev + WL**2 / 2), 10.2, 0.005)
near("発展4(3) V_B が 60 mV 増えると電流 10 倍", kT * np.log(10) * 1e3, 59.6, 0.002)
near("発展4(1) W>>L（W=5L）なら 1.3% しか届かない", 1 / np.cosh(5), 0.0135, 0.01)

# ───────── 総合1 名前のわからない半導体
near("総合1(1) 3.5 um -> 0.354 eV", 1240 / 3500, 0.354, 0.002)
RHs = -0.312e-3 * 0.10e-3 / (1.0e-3 * 0.050)
near("総合1(2) R_H = -6.24e-4", RHs, -6.24e-4, 1e-3)
near("総合1(2) n = 1.0e22", 1 / (e * abs(RHs)), 1.0e22, 0.002)
mu_s = abs(RHs) / 1.9e-4
near("総合1(3) 移動度 3.3", mu_s, 3.28, 0.002)
near("総合1(3) mu B = 0.16", mu_s * 0.05, 0.164, 0.01)
w_s = 2 * pi * c / 178e-6
ms = 1e22 * e**2 / (eps0 * 12.3 * w_s**2) / me
near("総合1(4) m* = 0.023 m_e", ms, 0.023, 0.01)
tau_s = mu_s * 0.023 * me / e
near("総合1(4) 緩和時間 4.3e-13 s", tau_s, 4.3e-13, 0.01)
near("総合1(4) omega tau = 4.5", w_s * tau_s, 4.5, 0.02)
near("総合1(4) omega = 1.06e13", w_s, 1.06e13, 0.003)
as_ = 0.0529 * 15.1 / 0.023
near("総合1(5) E_d = 1.4 meV", 13.6 * 0.023 / 15.1**2 * 1e3, 1.37, 0.005)
near("総合1(5) a* = 35 nm", as_, 34.7, 0.002)
near("総合1(5) 間隔 46 nm は a* の 1.3 倍", 46.4 / as_, 1.34, 0.005)
Nc_s, Nv_s = N0 * 0.023**1.5, N0 * 0.41**1.5
near("総合1(6) N_c = 8.8e22", Nc_s, 8.76e22, 0.005)
near("総合1(6) N_v = 6.6e24", Nv_s, 6.59e24, 0.005)
nis = (Nc_s * Nv_s) ** 0.5 * np.exp(-0.354 / (2 * kT))
near("総合1(6) 300 K の n_i = 8.2e20", nis, 8.2e20, 0.01)
near("総合1(6) 与える e^{-6.83} = 1.08e-3", np.exp(-0.354 / (2 * kT)), 1.08e-3, 0.005)
near("総合1(6) 正孔は n の 0.7%", nis**2 / 1e22 / 1e22, 0.0067, 0.02)
near("総合1(6) mu は E_c の 0.056 eV 下", kT * np.log(Nc_s / 1e22), 0.056, 0.01)
kT5 = kT * 500 / 300
near("総合1(7) 500 K の kT 0.0432", kT5, 0.0432, 0.002)
nis5 = (Nc_s * Nv_s) ** 0.5 * (5 / 3) ** 1.5 * np.exp(-0.354 / (2 * kT5))
near("総合1(7) 500 K の n_i = 2.7e22", nis5, 2.7e22, 0.01)
near("総合1(7) (5/3)^1.5 = 2.15", (5 / 3) ** 1.5, 2.15, 0.002)
near("総合1(7) e^{-4.10} = 0.0166", np.exp(-0.354 / (2 * kT5)), 0.0166, 0.005)
n5 = 5e21 + (25e42 + nis5**2) ** 0.5
near("総合1(7) n = 3.3e22", n5, 3.25e22, 0.01)
p5 = n5 - 1e22
near("総合1(7) p = 2.3e22", p5, 2.25e22, 0.01)
b5 = 3.3 / 0.05
RH5 = (p5 - b5**2 * n5) / (e * (p5 + b5 * n5) ** 2)
near("総合1(7) R_H = -1.9e-4", RH5, -1.88e-4, 0.01)
near("総合1(7) -1/(ne) とのずれ 2%", RH5 * e * n5, -0.98, 0.005)
near("総合1(7) 300 K の約 0.30 倍", RH5 / RHs, 0.30, 0.01)
kFs = (3 * pi**2 * 1e22) ** (1 / 3) * 1e-9
near("総合1(5) 低温のフェルミエネルギー 7.4 meV", H2 / 0.023 * kFs**2 * 1e3, 7.35, 0.005)
near("総合1(5) 4 K の kT 0.34 meV", kB * 4 / e * 1e3, 0.345, 0.005)

# ───────── 総合2 太陽電池
ex = 2.0 - 1.42
near("総合2(1) 余り 0.58 eV", ex, 0.58, 1e-9)
near("総合2(1) 電子 0.51 eV", ex * 0.50 / 0.567, 0.51, 0.005)
near("総合2(1) 正孔 0.07 eV", ex * 0.067 / 0.567, 0.0685, 0.005)
near("総合2(1) 熱になる割合 29%", ex / 2.0, 0.29, 1e-9)
JL = e * 2.0e25 * (59 + 0.43 + 35) * 1e-6
near("総合2(2) J_L = 300 A/m²", JL, 302, 0.005)
gs, Dn, tn = sp.symbols("g D_n tau_n", positive=True)
Lq = sp.sqrt(Dn * tn)
dq = gs * tn * (1 - sp.exp(-xw / Lq))
ok("総合2(2) 端に届く流れ g L_n", sp.simplify(Dn * sp.diff(dq, xw).subs(xw, 0) - gs * Lq) == 0 and sp.simplify(Dn * sp.diff(dq, xw, 2) - dq / tn + gs) == 0)
near("総合2(3) 光を100倍で +0.12 V", kT * np.log(100), 0.119, 0.005)
near("総合2(3) 10分の1で -60 mV", kT * np.log(10), 0.0596, 0.005)
J00 = 1.2e-7 * np.exp(1.12 / kT)
Vloss = kT * np.log(J00 / 300)
near("総合2(4) E_g/e - V_oc = 0.56 V", Vloss, 0.56, 0.005)
near("総合2(4) V_oc(Si) = 0.56 V", kT * np.log(1 + 300 / 1.2e-7), 0.56, 0.005)
tab = {0.66: 600, 1.12: 438, 1.42: 320, 1.90: 167, 2.40: 72}
out = {g: J * (g - 0.56) for g, J in tab.items()}
for g, v_ in ((0.66, 60), (1.12, 245), (1.42, 275), (1.90, 224), (2.40, 132)):
    near(f"総合2(5) E_g={g}: 電流×電圧 = {v_}", out[g], v_, 0.01)
ok("総合2(5) 最大は 1.42 eV", max(out, key=out.get) == 1.42)
near("総合2(6) 重ねる：下の分 438-167=271", 438 - 167, 271, 1e-9)
near("総合2(6) 電圧の和 1.90 V", (1.90 - 0.56) + (1.12 - 0.56), 1.90, 1e-9)
near("総合2(6) 317 W/m²", 167 * 1.90, 317, 0.002)
# 熱放射の下限
x0 = 1.12 / kT
pref = 2 * pi / (h**3 * c**2)
exact = pref * integrate.quad(lambda u: u**2 / (np.exp(u) - 1), x0, x0 + 40)[0] * (kT * e) ** 3
appr = pref * kT * e * (1.12 * e) ** 2 * np.exp(-x0)
near("総合2(7) 近似 (2pi/h³c²) kT E_g² e^{-E_g/kT} は 5% 以内", appr, exact, 0.05)
Jrad = e * appr
near("総合2(7) J_s の下限 8.5e-13 A/m²", Jrad, 8.5e-13, 0.01)
Vlim = kT * np.log(300 / Jrad)
near("総合2(7) 電圧の上限 0.87 V", Vlim, 0.87, 0.005)
near("総合2(7) 300/8.5e-13 の対数 33.5", np.log(300 / Jrad), 33.5, 0.005)
near("総合2(7) e^{-43.24} = 1.66e-19", np.exp(-x0), 1.66e-19, 0.01)
near("総合2(7) 前の係数 2pi e kT E_g²/(h³c²) = 5.1e6 A/m²", Jrad / np.exp(-x0), 5.1e6, 0.01)
near("総合2(8) 0.56 V との差 0.31 V", Vlim - 0.56, 0.31, 0.02)
near("総合2(8) J_s は下限の 14 万倍", 1.2e-7 / Jrad, 1.4e5, 0.02)

near("総合2 注意：最大の電力 138 は 0.56×300 より 2 割ほど小さい", 138 / (0.56 * 300), 0.82, 0.005)

# ───────── 読み物
kFCu = (3 * pi**2 * nCu) ** (1 / 3) * 1e-9  # 銅のフェルミ波数 /nm
near("読み物1 銅：原子の間隔 0.26 nm の 150 倍", 40 / 0.26, 150, 0.04)
near("読み物1 流れの速さ 0.07 mm/s", vd * 1e3, 0.07, 0.06)
near("読み物1 電子の速さ 1.6e6 は秒速 1600 km", hbar * kFCu * 1e9 / me / 1e3, 1573, 0.005)
near("読み物1 流れの速さとの比 200億倍", hbar * kFCu * 1e9 / me / vd, 2.1e10, 0.03)
near("読み物1 1 m 進むのに 約4時間", 1 / vd / 3600, 3.8, 0.02)
near("読み物2 半分ずつ混ぜる：平均 -U", integrate.quad(lambda u: -2 * np.cos(2 * pi * u) * 2 * np.cos(pi * u) ** 2, 0, 1)[0], -1, 1e-6)
near("読み物2 例：U=0.5 で 3.7 と 4.7 eV、すき間 1.0", (E1 + 0.5) - (E1 - 0.5), 1.0, 1e-9)
near("読み物2 4つの輪 -2t,0,0,2t", ring(4)[0], -2, 1e-9)
near("読み物3 満席 8 個の速度の和は0", abs(v.sum()) + 1, 1, 1e-9)
near("読み物3 ダイヤモンド e^{-106}=1e-46", np.log10(np.exp(-5.5 / (2 * kT))), -46, 0.01)
near("読み物3 ケイ素 4e-10", np.exp(-1.12 / (2 * kT)), 4.1e-10, 0.02)
near("読み物4 最大の速さ 460 km/s（W=2.0, a=0.30）", 2.0 * e * a30 / (2 * hbar) / 1e3, 456, 0.005)
near("読み物4 ブロッホ振動 1e4 V/m で 1.4 ns", 2 * pi * hbar / (e * 1e4 * a30), 1.4e-9, 0.02)
near("読み物4 散乱までに進むのはゾーンの幅の5万5千分の1", 2 * pi / a30 / (e * 1e4 * tCu / hbar), 5.5e4, 0.01)
near("読み物5 原子500万個に1つで電子100万倍", 1e22 / 9e15, 1.1e6, 0.02)
near("読み物5 500万個に1つ", 5e28 / 1e22, 5e6, 1e-9)
near("読み物5 正孔 8e9", ni**2 / 1e22, 8.1e9, 0.01)
near("読み物6 0.72 V / 0.43 um", kT * np.log(1e44 / ni**2), 0.72, 0.005)
near("読み物6 60 mV で10倍、0.6 V で 1e10 倍", np.log10(np.exp(0.6 / kT)), 10.06, 0.005)
near("読み物6 ホール係数の比 250万倍", 2.53e28 / 1e22, 2.5e6, 0.02)

near("読み物2 3.7 eV", E1 - 0.5, 3.7, 0.006)
near("読み物2 4.7 eV", E1 + 0.5, 4.7, 0.006)
near("読み物5 原子 1e13 個に 2 個", ni / 5e28 * 1e13, 1.8, 0.01)
near("読み物5 結びつきは水素の 500 分の 1", 11.7**2 / 0.26, 526, 0.01)
near("読み物5 軌道は原子の間隔 0.24 nm の約10倍", 2.4 / 0.24, 10, 0.01)
near("読み物5 正孔は約100万分の1", ni / (ni**2 / 1e22), 1.1e6, 0.02)
five = np.array([0, 1, -1, 2, -2]) * pi / 4
near("読み物3 5人：つり合いの並びは和0", abs(np.sin(five).sum()) + 1, 1, 1e-9)
near("読み物3 5人：1つずれると和は 1+1/√2 = 1.71（0でない）", np.sin(five + pi / 4).sum(), 1 + 0.5**0.5, 1e-9)
near("読み物3 満席：1つずれても和は0", abs(np.sin(ka8 + pi / 4).sum()) + 1, 1, 1e-9)

print(f"--- NG {bad} 件")
sys.exit(1 if bad else 0)
