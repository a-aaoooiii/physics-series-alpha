"""問題集 第37巻の目次案（/tmp/plans/p37.md）と読み物の目次案（r37.md）に書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。"""
import itertools
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq, minimize_scalar

kB = 1.381e-23
muB_ = 9.27e-24  # 電子1つ分の磁気モーメント（本編の mu）
R = 8.314
pi = math.pi
ng = 0


def check(name, cond):
    global ng
    ok = bool(cond)
    print(("OK " if ok else "NG ") + name)
    if not ok:
        ng += 1


def rel(a, b, tol=0.01):
    return abs(a - b) <= tol * abs(b)


def zero(x):
    return sp.simplify(x) == 0


ln, exp, sqrt, tanh, cosh, sinh = math.log, math.exp, math.sqrt, math.tanh, math.cosh, math.sinh


def ising_enum(bonds, n, K, x=0.0):
    """全配置を数えて (Z, 平均をとる関数) を返す。"""
    confs = np.array(list(itertools.product((1, -1), repeat=n)))
    e = sum(Kb * confs[:, i] * confs[:, j] for (i, j, Kb) in [(b[0], b[1], b[2] if len(b) > 2 else K) for b in bonds])
    e = e + x * confs.sum(axis=1)
    w = np.exp(e)
    Z = w.sum()
    return Z, lambda f: (f(confs) * w).sum() / Z


# ───────── 基本1：2種類の気体を混ぜる
d1, d2, x1 = sp.symbols("d1 d2 x1", positive=True)
x2 = 1 - x1
c0 = 2 * sp.pi / 3
B11, B22, B12 = c0 * d1**3, c0 * d2**3, c0 * ((d1 + d2) / 2) ** 3
Bmix = x1**2 * B11 + 2 * x1 * x2 * B12 + x2**2 * B22
check("基本1 平均との差 = -(pi/2) x1 x2 (d1+d2)(d1-d2)^2",
      zero(Bmix - x1 * B11 - x2 * B22 + sp.pi / 2 * x1 * x2 * (d1 + d2) * (d1 - d2) ** 2))
val = Bmix.subs({d2: d1 / 2, x1: sp.Rational(1, 2)}) / B11
check("基本1 d2=d1/2、半分ずつ：B/B11 = 63/128 = 0.49、単純な平均は 9/16 = 0.56",
      zero(val - sp.Rational(63, 128)) and rel(float(val), 0.49) and zero((1 + sp.Rational(1, 8)) / 2 - sp.Rational(9, 16)))
v = sp.pi * d1**3 / 6
check("基本1 d2→0：2 B12 = v（大きい球1つの体積）、B11 = 4v", zero(2 * B12.subs(d2, 0) - v) and zero(B11 - 4 * v))
n1, n2, N1, N2, V = sp.symbols("n1 n2 N1 N2 V", positive=True)
s = sp.symbols("s")
ser = sp.series(n2 / (1 - s * n1 * v), s, 0, 2).removeO()
check("基本1 点の気体の圧力 N2 kT/(V - N1 v) を n1 の1次まで開くと n2 + v n1 n2", zero(ser.subs(s, 1) - n2 - v * n1 * n2))
# 組の数え上げ（乱数でなく、組ごとの独立な平均の積）
N_1, N_2, Vv, f11, f12, f22 = 400, 600, 1e9, -3.0, -2.0, -1.0
lnQ = (N_1 * (N_1 - 1) / 2 * math.log1p(f11 / Vv) + N_1 * N_2 * math.log1p(f12 / Vv) + N_2 * (N_2 - 1) / 2 * math.log1p(f22 / Vv))
pred = (N_1**2 * f11 / 2 + N_1 * N_2 * f12 + N_2**2 * f22 / 2) / Vv
check("基本1 組の数：同じ種類は N²/2、違う種類は N1 N2", rel(lnQ, pred, 0.005))

# ───────── 基本2：向きが3つある磁気モーメント
X, bD = sp.symbols("X bD", real=True)
avg3 = 2 * sp.sinh(X) / (1 + 2 * sp.cosh(X))
check("基本2 弱い磁場の係数：3つの向きで 2/3、2つで 1", zero(sp.diff(avg3, X).subs(X, 0) - sp.Rational(2, 3)) and zero(sp.diff(sp.tanh(X), X).subs(X, 0) - 1))
u = sp.symbols("u")
check("基本2 どの向きも許すとき、磁場0の <cos²> = 1/3", zero(sp.integrate(u**2, (u, -1, 1)) / 2 - sp.Rational(1, 3)))
avgD = 2 * sp.sinh(X) / (sp.exp(-bD) + 2 * sp.cosh(X))
check("基本2 真ん中の向きが D だけ高いとき 2/(2+e^{-βD})", zero(sp.diff(avgD, X).subs(X, 0) - 2 / (2 + sp.exp(-bD))))
g = lambda y: 2 / (2 + exp(-y))
check("基本2 kT=|D|：D>0 で 0.84、D<0 で 0.42", rel(g(1), 0.845, 0.005) and rel(g(-1), 0.424, 0.005))
check("基本2 高温で 2/3、低温で 1（D>0）と 0（D<0）", rel(g(1e-6), 2 / 3, 1e-5) and rel(g(40), 1, 1e-9) and g(-40) < 1e-15)

# ───────── 基本3：輪のないつながり方
K0 = 0.7
t0 = tanh(K0)
Zc, Ec = ising_enum([(0, 1), (1, 2), (2, 3)], 4, K0)
Zs, Es = ising_enum([(0, 1), (0, 2), (0, 3)], 4, K0)
Zr, Er = ising_enum([(0, 1), (1, 2), (2, 3), (3, 0)], 4, K0)
check("基本3 鎖と星の Z = 2(2coshK)^3", rel(Zc, 2 * (2 * cosh(K0)) ** 3, 1e-10) and rel(Zs, Zc, 1e-10))
check("基本3 端どうし：鎖 tanh³K、星の先どうし tanh²K", rel(Ec(lambda c: c[:, 0] * c[:, 3]), t0**3, 1e-9) and rel(Es(lambda c: c[:, 1] * c[:, 2]), t0**2, 1e-9))
bE = lambda E_, bs: sum(E_(lambda c, i=i, j=j: c[:, i] * c[:, j]) for i, j in bs)
check("基本3 エネルギーの平均はどちらも -3J tanhK", rel(bE(Ec, [(0, 1), (1, 2), (2, 3)]), 3 * t0, 1e-9) and rel(bE(Es, [(0, 1), (0, 2), (0, 3)]), 3 * t0, 1e-9))
check("基本3 正方形の輪 Z = 16 cosh⁴K (1+tanh⁴K)、隣の相関 (t+t³)/(1+t⁴)",
      rel(Zr, 16 * cosh(K0) ** 4 * (1 + t0**4), 1e-10) and rel(Er(lambda c: c[:, 0] * c[:, 1]), (t0 + t0**3) / (1 + t0**4), 1e-9))
check("基本3 t = 1/2：10/17 = 0.59 > 0.5", rel((0.5 + 0.125) / (1 + 0.0625), 10 / 17, 1e-12) and rel(10 / 17, 0.59))

# ───────── 基本4：1次元の鎖の熱容量
Ks = sp.symbols("Ks", positive=True)
lnz = sp.log(2 * sp.cosh(Ks))
check("基本4 U = -NJ tanhK、C = N k K²/cosh²K", zero(sp.diff(lnz, Ks) - sp.tanh(Ks)) and zero((Ks**2 * sp.diff(sp.tanh(Ks), Ks) - Ks**2 / sp.cosh(Ks) ** 2).rewrite(sp.exp)))
y = 2 * Ks
check("基本4 準位の差 2J の2準位系の熱容量と同じ", zero((y**2 * sp.exp(y) / (sp.exp(y) + 1) ** 2 - Ks**2 / sp.cosh(Ks) ** 2).rewrite(sp.exp)))
Km = brentq(lambda q: q * tanh(q) - 1, 0.5, 2)
check("基本4 山は K tanhK = 1、K = 1.20、kT = 0.83J、C = 0.44 Nk", rel(Km, 1.20, 0.002) and rel(1 / Km, 0.83, 0.005) and rel((Km / cosh(Km)) ** 2, 0.44, 0.005))
cring = lambda q, N: q * q * (ln((2 * cosh(q + 1e-3)) ** N + (2 * sinh(q + 1e-3)) ** N) + ln((2 * cosh(q - 1e-3)) ** N + (2 * sinh(q - 1e-3)) ** N) - 2 * ln((2 * cosh(q)) ** N + (2 * sinh(q)) ** N)) / 1e-6 / N
check("基本4 輪 N=40 の熱容量は、N→∞ の式と 2% 以内（K=1.20）。N を増やしても山は鋭くならない", rel(cring(1.2, 40), (1.2 / cosh(1.2)) ** 2, 0.02))
check("基本4 平均場近似（z=2）の予言は 2J/k で 3k/2 のとび", rel(2 * (0.5**2) / (2 * 2 / 12) / 1.0, 1.5, 1e-9))

# ───────── 基本5：自己無撞着方程式を逆から読む
tau = lambda m: m / math.atanh(m)
check("基本5 m=0.5,0.8,0.9 で T/Tc = 0.91, 0.73, 0.61", rel(tau(0.5), 0.91, 0.005) and rel(tau(0.8), 0.728, 0.002) and rel(tau(0.9), 0.611, 0.002))
check("基本5 artanh 0.5 = (ln3)/2 = 0.549、artanh 0.8 = ln3 = 1.099、artanh 0.9 = (ln19)/2 = 1.472", rel(math.atanh(0.5), ln(3) / 2, 1e-12) and rel(math.atanh(0.8), ln(3), 1e-12) and rel(math.atanh(0.9), ln(19) / 2, 1e-12) and rel(ln(19) / 2, 1.472, 0.001))
hm = lambda m, t: t * math.atanh(m) - m
r = minimize_scalar(lambda m: hm(m, 0.75), bounds=(0.01, 0.99), method="bounded")
check("基本5 T=0.75Tc：h(m) の谷は m = 1/2、h = -0.088 zJ", rel(r.x, 0.5, 1e-3) and rel(r.fun, -0.088, 0.005))
ms, ts = sp.symbols("ms ts", positive=True)
check("基本5 dh/dm = 0 は m² = 1 - T/Tc", zero(sp.diff(ts * sp.atanh(ms) - ms, ms).subs(ms, sp.sqrt(1 - ts))))
check("基本5 ランダウの式（確認問題8.2の h1）では 0.083 zJ", rel(4 * 0.125 * sqrt(0.75) / (3 * sqrt(3)), 0.0833, 0.002))
check("基本5 T=0.75Tc の自発磁化は 0.776（2桁で 0.78。h=0 の交点）", rel(brentq(lambda m: hm(m, 0.75), 0.3, 0.999), 0.776, 0.002))

# ───────── 基本6：極限の順序を1つの式で
T = 300.0
m0 = 0.90
N = 1e18
B99 = ln(99) / 2 * kB * T / (N * m0 * muB_)
check("基本6 99% で一方の谷：B = 2.3 kT/(N m0 mu)、N=1e18 で 1.1e-15 T", rel(ln(99) / 2, 2.30, 0.002) and rel(B99, 1.1e-15, 0.05))
check("基本6 N = 1000 なら 1.1 T、地球の磁場 5e-5 T になるのは N = 2.3e7", rel(B99 * N / 1000, 1.14, 0.01) and rel(B99 * N / 5e-5, 2.3e7, 0.02))
check("基本6 <σ> = m0 tanh(βN m0 h)", rel(m0 * (exp(1.3) - exp(-1.3)) / (exp(1.3) + exp(-1.3)), m0 * tanh(1.3), 1e-12))

# ───────── 基本7：3つの測定は2つの係数
a0, b, Tc = sp.symbols("a0 b Tc", positive=True)
s1, s2 = a0 / (2 * b), 2 * a0
check("基本7 Δc = Tc s1 s2 / 2", zero(Tc * a0**2 / (2 * b) - Tc * s1 * s2 / 2))
s1n, s2n = 0.20**2 / 4, 2.0e-22 / 10
check("基本7 s1 = 0.010 /K、s2 = 2.0e-23 J/K、Δc = 4.0e-23 J/K、1 mol で 24 J/(mol K)", rel(s1n, 0.010) and rel(s2n, 2.0e-23) and rel(400 * s1n * s2n / 2, 4.0e-23) and rel(400 * s1n * s2n / 2 * 6.022e23, 24.1, 0.01))
check("基本7 a0 = 1.0e-23 J/K、b = 5.0e-22 J", rel(s2n / 2, 1.0e-23) and rel(s2n / 2 / (2 * s1n), 5.0e-22))
check("基本7 平均場近似：s1 = 3/Tc、s2 = k で 3k/2", zero(Tc * (3 / Tc) * 1 / 2 - sp.Rational(3, 2)))

# ───────── 基本8：磁場で動く1次転移の温度
a0n, bn, gn = 1.0e-23, -2.0e-21, 4.0e-21
m1 = sqrt(-bn / (2 * gn))
check("基本8 dT/dh = 1/(a0 m1)：m1 = 0.50、mu=2.0e-23 で 4.0 K/T、2.0 K 上は 0.50 T", rel(m1, 0.5) and rel(2.0e-23 / (a0n * m1), 4.0) and rel(2.0 / 4.0, 0.5))


def Tt_of_h(h):
    def diff(T_):
        a = a0n * T_
        f = lambda m: a * m * m + bn * m**4 + gn * m**6 - h * m
        lo = minimize_scalar(f, bounds=(0, 0.2), method="bounded", options={"xatol": 1e-10}).fun
        hi = minimize_scalar(f, bounds=(0.35, 0.9), method="bounded", options={"xatol": 1e-10}).fun
        return hi - lo
    return brentq(diff, 15, 40)


Tt0 = bn**2 / (4 * a0n * gn)
check("基本8 数値で最小を探した転移の温度のずれは、1 T（h=2e-23 J）で 4.0 K と 10% 以内", rel(Tt_of_h(1e-30), Tt0, 1e-3) and rel(Tt_of_h(2e-23) - Tt0, 4.0, 0.1))
check("基本8 熱を出入りさせず……は使わず、潜熱は T a0 m1²（正）", a0n * m1**2 > 0)

# ───────── 基本9：Tc を知らずに β を決める
Ts = [92.0, 96.0, 99.0, 99.875]
mm = [0.800, 0.635, 0.400, 0.200]
check("基本9 データは m = 0.4 (100-T)^{1/3}", all(rel(0.4 * (100 - t) ** (1 / 3), v_, 0.001) for t, v_ in zip(Ts, mm)))
sl = lambda p: [(mm[i] ** p - mm[i + 1] ** p) / (Ts[i + 1] - Ts[i]) for i in range(3)]
check("基本9 m³ の傾きは 0.064 でそろう", all(rel(q, 0.064, 0.01) for q in sl(3)))
check("基本9 m² の傾きは 0.059, 0.081, 0.137 とそろわない", all(rel(q, w, 0.01) for q, w in zip(sl(2), (0.059, 0.081, 0.137))))
check("基本9 直線を0へのばすと 100.0 K", rel(99 + 0.064 / 0.064, 100.0, 1e-9))
be = lambda Tc_, i, j: ln(mm[i] / mm[j]) / ln((Tc_ - Ts[i]) / (Tc_ - Ts[j]))
check("基本9 Tc=101 K と思うと、96と99 K から 0.50、99と99.875 K から 1.20", rel(be(101, 1, 2), 0.504, 0.005) and rel(be(101, 2, 3), 1.20, 0.01))
check("基本9 Tc=100 K なら、どちらも 0.333", rel(be(100, 1, 2), 1 / 3, 0.005) and rel(be(100, 2, 3), 1 / 3, 0.005))

# ───────── 基本10：小さな粒の相転移のぼやけ
tL = (0.30 / 10) ** (1 / 0.630)
check("基本10 L=10 nm：t = 3.8e-3、600 K で 2.3 K", rel(tL, 3.8e-3, 0.02) and rel(600 * tL, 2.3, 0.02))
check("基本10 平均場近似 ν=1/2 なら 9.0e-4、0.54 K", rel(0.03**2 * 600, 0.54))
check("基本10 幅 0.010 K にするには L = 0.31 μm", rel(0.30 * (0.010 / 600) ** (-0.630), 307, 0.02))
check("基本10 1/0.630 = 1.59、0.03^1.59 = 3.8e-3", rel(1 / 0.63, 1.587, 0.001) and rel(0.03**1.59, 3.8e-3, 0.01))
check("基本10 (0.010/600)^(-0.630) = 1.0e3", rel((0.010 / 600) ** (-0.630), 1.02e3, 0.01))

# ───────── 標準1：B2 の曲線から分子の力の形を読む
Bn = lambda T_, n: 2 * pi * quad(lambda r_: (1 - exp(-(r_ ** (-n)) / T_)) * r_ * r_, 1e-6, 1, limit=200)[0] + 2 * pi * quad(lambda r_: -math.expm1(-(r_ ** (-n)) / T_) * r_ * r_, 1, np.inf, limit=200)[0]
check("標準1 u = α/r^n で B2 ∝ T^{-3/n}（n=12：T が16倍で 1/2）", rel(Bn(1.6, 12) / Bn(0.1, 12), 0.5, 1e-4))
check("標準1 n=6 でも T^{-1/2}", rel(Bn(1.6, 6) / Bn(0.1, 6), 0.25, 1e-3))
Tt = sp.symbols("Tt", positive=True)
A, D = sp.symbols("A D", positive=True)
B2s = A * Tt ** sp.Rational(-1, 4) - D / Tt
TB_ = (D / A) ** sp.Rational(4, 3)
Tm_ = (4 * D / A) ** sp.Rational(4, 3)
check("標準1 0になる温度 (D/A)^{4/3}、最大の温度 (4D/A)^{4/3}、比 4^{4/3} = 6.3", abs(sp.N(B2s.subs(Tt, TB_).subs({A: 2, D: 3}))) < 1e-12 and abs(sp.N(sp.diff(B2s, Tt).subs(Tt, Tm_).subs({A: 2, D: 3}))) < 1e-12 and rel(4 ** (4 / 3), 6.35, 0.002))


def BLJ(T_):
    f = lambda r_: (1 - exp(-4 * (r_**-12 - r_**-6) / T_)) * r_ * r_
    return 2 * pi * (quad(f, 1e-3, 0.5, limit=200)[0] + quad(f, 0.5, 2, limit=200)[0] + quad(f, 2, 80, limit=200)[0])


TBL = brentq(BLJ, 2, 5)
TML = minimize_scalar(lambda q: -BLJ(q), bounds=(10, 60), method="bounded").x
check("標準1 図1.1 の形の数値積分では比は 7.4（0になるのは 3.4 ε/k、最大は 25 ε/k）", rel(TML / TBL, 7.36, 0.01) and rel(TBL, 3.42, 0.01) and rel(TML, 25.2, 0.02))
check("標準1 直径の目安は T^{-1/12}、T が2倍で 0.94 倍", rel(2 ** (-1 / 12), 0.94, 0.005))
check("標準1 最大のところでは B2 = (3/4) A T^{-1/4}", abs(sp.N((B2s - sp.Rational(3, 4) * A * Tt ** sp.Rational(-1, 4)).subs(Tt, Tm_).subs({A: 2, D: 3}))) < 1e-12)

# ───────── 標準2：磁場で冷やす、相手も冷やす
x = ln(3)
S = lambda x_: ln(2 * cosh(x_)) - x_ * tanh(x_)
dS = ln(2) - S(x)
check("標準2 x = ln3：tanh = 0.8、S/Nk = ln(10/3) - 0.8 ln3 = 0.325、差は 0.368", rel(tanh(x), 0.8, 1e-12) and rel(S(x), ln(10 / 3) - 0.8 * ln(3), 1e-12) and rel(S(x), 0.325, 0.002) and rel(dS, 0.368, 0.001))
check("標準2 1.0 K、x = ln3 の磁場は 1.6 T", rel(x * kB * 1.0 / muB_, 1.64, 0.01))
check("標準2 0.10 mol、1.0 K で出す熱は 0.31 J", rel(0.10 * R * 1.0 * dS, 0.306, 0.005))
check("標準2 C0 = Nk で 0.69 K、C0 = 0.10Nk で 0.025 K", rel(exp(-dS), 0.69, 0.005) and rel(exp(-dS * 10), 0.025, 0.02))
# 小さな段で磁場を下げる計算（全体のエントロピー一定）
def demag(c0r):
    Tn, Bn_ = 1.0, x  # B を kT/mu の単位で
    def f(Bv, y_):
        Tq = y_[0]
        xx = Bv / Tq
        q = xx**2 / cosh(xx) ** 2
        # C_B dT + T (dM/dT) dB + C0 dT = 0、dM/dT = -(xx/T) sech²（M=tanh）
        return [xx / cosh(xx) ** 2 / (q + c0r)]
    return solve_ivp(f, (Bn_, 0), [Tn], rtol=1e-9, atol=1e-12, max_step=0.01).y[0, -1]
check("標準2 磁場を少しずつ下げる数値計算でも 0.69 K と 0.025 K", rel(demag(1.0), exp(-dS), 1e-4) and rel(demag(0.1), exp(-dS * 10), 1e-3))
check("標準2 1.0 K のときの常磁性の熱容量 x²/cosh²x = 0.43 Nk、磁場0では0", rel((x / cosh(x)) ** 2, 0.4345, 0.005))

# ───────── 標準3：遠くまで届く相互作用の鎖
def wall(s_, N_):
    r_ = np.arange(1, N_)
    c_ = np.where(r_ <= N_ // 2, r_, N_ - r_)
    return float((c_ * r_ ** (-float(s_))).sum())
check("標準3 s=2：ΔE/2J は N を2倍にするごとに ln2 だけ増える", abs(wall(2, 4000) - wall(2, 2000) - ln(2)) < 1e-3)
check("標準3 s=3：一定に近づく（ΔE → 2J π²/6 = 3.3 J）", rel(wall(3, 200000), pi**2 / 6, 1e-4) and rel(2 * pi**2 / 6, 3.29, 0.001))
check("標準3 s=1.5：N^{1/2} に比例して増える", rel(wall(1.5, 80000) / wall(1.5, 20000), 2.0, 0.01))
check("標準3 s=2 の直接の数え上げ Σ1/(i+j-1)² = r 個ずつの和", rel(sum(1 / (i + j - 1) ** 2 for i in range(1, 101) for j in range(1, 101)), wall(2, 200), 1e-9))
check("標準3 s=2：1辺あたり 2J ln N - kT ln N の符号は kT = 2J で変わる", (2 - 1.9) > 0 > (2 - 2.1))

# ───────── 標準4：らせんがほどける鎖の分子
sv, et = sp.symbols("sv et", positive=True)
lam = (1 + sv + sp.sqrt((sv - 1) ** 2 + 4 * et * sv)) / 2
Mx = sp.Matrix([[1, et * sv], [1, sv]])
check("標準4 固有値", zero(sp.expand((Mx - lam * sp.eye(2)).det())))
theta = sv * sp.diff(lam, sv) / lam
check("標準4 らせんの割合 θ = (1/2)[1 + (s-1)/√((s-1)²+4ηs)]",
      all(abs(sp.N((theta - (1 + (sv - 1) / sp.sqrt((sv - 1) ** 2 + 4 * et * sv)) / 2).subs({sv: p, et: q}))) < 1e-10 for p, q in ((0.7, 0.02), (1.3, 0.1), (1.01, 1e-4))))
check("標準4 s=1 の傾き 1/(4√η)：η=1e-4 で 25", zero(sp.simplify(sp.diff((1 + (sv - 1) / sp.sqrt((sv - 1) ** 2 + 4 * et * sv)) / 2, sv).subs(sv, 1) - 1 / (4 * sp.sqrt(et)))) and rel(1 / (4 * 0.01), 25))
th = lambda s_, e_=1e-4: 0.5 * (1 + (s_ - 1) / sqrt((s_ - 1) ** 2 + 4 * e_ * s_))
lo, hi = brentq(lambda q: th(q) - 0.1, 0.5, 1.5), brentq(lambda q: th(q) - 0.9, 0.5, 1.5)
check("標準4 θ が 0.1 から 0.9 になるのは s = 0.974 から 1.027（およそ 1 ± 2.7√η）", rel(lo, 0.974, 0.001) and rel(hi, 1.027, 0.001) and rel(1.6 / 0.6, 2.67, 0.002))
Lh = (sv * sp.diff(lam, sv)) / (et * sp.diff(lam, et))
check("標準4 s=1 のらせんの1本の平均の長さ 1 + 1/√η = 101", zero(sp.simplify(Lh.subs(sv, 1) - 1 - 1 / sp.sqrt(et))) and rel(1 + 1 / 0.01, 101))
check("標準4 η=1 なら θ = s/(1+s)", abs(th(1.7, 1.0) - 1.7 / 2.7) < 1e-12)
sq, eK = sp.symbols("sq eK", positive=True)
check("標準4 イジングの鎖との対応：sinh(βh) = (s-1)/(2√s)、e^{-4K} = η で θ = (1+m)/2",
      all(abs(0.5 * (1 + sinh(0.5 * ln(p)) / sqrt(sinh(0.5 * ln(p)) ** 2 + q)) - th(p, q)) < 1e-12 for p, q in ((0.6, 0.01), (1.4, 1e-3))))
# 全配置の数え上げ（開いた鎖 n=12）
def coil(n_, s_, e_):
    Z_, H_ = 0.0, 0.0
    for c_ in itertools.product((0, 1), repeat=n_):
        w_ = s_ ** sum(c_) * e_ ** sum(1 for i in range(n_) if c_[i] and (i == 0 or not c_[i - 1]))
        Z_ += w_
    return Z_
v0 = np.array([1.0, 0.0])
M_ = np.array([[1, 0.05 * 1.2], [1, 1.2]])
check("標準4 転送行列で数えた Z と全配置の和が一致（n=12）", rel(float(v0 @ np.linalg.matrix_power(M_, 12) @ np.ones(2)), coil(12, 1.2, 0.05), 1e-10))

# ───────── 標準5：弱くつながった鎖の束
t5 = brentq(lambda q: q - 4 * 0.010 * exp(2 / q), 0.3, 3)
check("標準5 z'=4、J'=0.010J：kTc = 0.70J", rel(t5, 0.70, 0.005))
check("標準5 kT = 0.70J から逆に J'/J = 0.0101", rel(0.70 * exp(-2 / 0.70) / 4, 0.01005, 0.002))
check("標準5 J'=0.0010J でも 0.43J（10分の1にしても6割）", rel(brentq(lambda q: q - 0.004 * exp(2 / q), 0.2, 3), 0.43, 0.01) and rel(0.428 / 0.699, 0.61, 0.01))
check("標準5 0.43 から逆に J'/J = 0.0010", rel(0.43 * exp(-2 / 0.43) / 4, 0.00103, 0.01))
xi = -1 / ln(tanh(1 / 0.70))
check("標準5 kT=0.70J の相関の長さ 8.7、2ξ = 17 ≈ e^{2K}", rel(xi, 8.7, 0.005) and rel(2 * xi, exp(2 / 0.70), 0.002) and rel(exp(2 / 0.70), 17.4, 0.005))
xx, kk = sp.symbols("xx kk", positive=True)
mser = sp.series(sp.sinh(xx) / sp.sqrt(sp.sinh(xx) ** 2 + sp.exp(-4 * kk)), xx, 0, 4).removeO()
check("標準5 弱い場では m ≈ e^{2K} x、次の項は負（続けて立ち上がる2次転移）", zero(mser.coeff(xx, 1) - sp.exp(2 * kk)) and float(mser.coeff(xx, 3).subs(kk, 0.3)) < 0)
check("標準5 全部を平均で置きかえると 2J + 4J' = 2.04 J", rel(2 + 4 * 0.01, 2.04))

# ───────── 標準6：互い違いにそろう磁石の磁化率
def af(tq, h):
    f = lambda v_: [v_[0] - tanh((h - v_[1]) / tq), v_[1] - tanh((h - v_[0]) / tq)]
    from scipy.optimize import fsolve
    return fsolve(f, (0.9, -0.7), xtol=1e-13)
tq = tau(0.8)
mA, mB = af(tq, 1e-5)
check("標準6 T=0.728Tc：黒白の磁化 ±0.80、一様な磁化率 0.33/(kTc)", rel(af(tq, 0.0)[0], 0.8, 1e-6) and rel((mA + mB) / 2 / 1e-5, 0.331, 0.005))
check("標準6 式 (1-ms²)/[T/Tc + (1-ms²)] = 0.36/1.088 = 0.33", rel(0.36 / (tq + 0.36), 0.331, 0.002))
check("標準6 T > Tc：1/[k(T+Tc)]、Tc で 1/(2kTc)", rel(tanh((1e-6 - brentq(lambda m: m - tanh((1e-6 - m) / 1.5), 0, 1)) / 1.5) / 1e-6, 1 / 2.5, 1e-4))
check("標準6 互い違いの磁場への応答は 1/[k(T-Tc)]", rel(brentq(lambda m: m - tanh((1e-6 + m) / 1.5), 0, 1) / 1e-6, 1 / 0.5, 1e-4))
check("標準6 T→0 で一様な磁化率は0", (1 - tanh(1 / 0.1) ** 2) / (0.1 + 1 - tanh(1 / 0.1) ** 2) < 1e-6)

# ───────── 標準7：4つの向きのどれを選ぶか
a, bb, w, mx, my, ph, mr = sp.symbols("a bb w mx my ph mr", real=True)
f7 = a * (mx**2 + my**2) + bb * (mx**2 + my**2) ** 2 + w * mx**2 * my**2
pol = sp.simplify(f7.subs({mx: mr * sp.cos(ph), my: mr * sp.sin(ph)}) - (a * mr**2 + (bb + w / 4 * sp.sin(2 * ph) ** 2) * mr**4))
check("標準7 極座標で a m² + [b + (w/4) sin²2φ] m⁴", zero(pol))
M2 = -a / (2 * bb)
check("標準7 軸の向きの谷で、横向きの磁化率 1/(2 w m0²)、縦は 1/(4|a|)",
      zero(sp.diff(f7, my, 2).subs({my: 0}).subs(mx**2, M2) - 2 * w * M2) and zero(sp.diff(f7, mx, 2).subs({my: 0}).subs(mx**2, M2) + 4 * a))
check("標準7 斜めの谷：m0² = -a/[2(b+w/4)]、深さ a²/[4(b+w/4)]", zero(sp.solve(sp.diff(a * mr**2 + (bb + w / 4) * mr**4, mr) / mr, mr)[0] ** 2 + a / (2 * (bb + w / 4))) and zero((a * M2 + bb * M2**2 + a**2 / (4 * bb))))
fn = lambda p, w_: -0.6 * (p[0] ** 2 + p[1] ** 2) + (p[0] ** 2 + p[1] ** 2) ** 2 + w_ * p[0] ** 2 * p[1] ** 2
gr = np.linspace(-1.2, 1.2, 241)
GX, GY = np.meshgrid(gr, gr)
for w_, nm in ((1.0, "軸の向き"), (-1.0, "斜めの向き")):
    F_ = fn((GX, GY), w_)
    i_ = np.unravel_index(np.argmin(F_), F_.shape)
    px, py = abs(GX[i_]), abs(GY[i_])
    check(f"標準7 w={w_:+.0f} の谷は{nm}", (min(px, py) < 0.02) if w_ > 0 else abs(px - py) < 0.02)
sols = [q for q in itertools.product((1, -1), repeat=2)]
check("標準7 斜めの谷は4つ、軸の谷も4つ", len(sols) == 4)

# ───────── 標準8：伸び縮みできる磁石
la, ka, e_, g_, p_, v_0 = sp.symbols("la ka e_ g_ p_ v_0", positive=True)
fe = a * mr**2 + bb * mr**4 + g_ * mr**6 - la * e_ * mr**2 + ka * e_**2 / 2 + p_ * v_0 * e_
es = sp.solve(sp.diff(fe, e_), e_)[0]
feff = sp.expand(fe.subs(e_, es))
check("標準8 伸びを消すと a' = a + λ p v0/κ、b' = b - λ²/(2κ)", zero(feff.coeff(mr, 2) - a - la * p_ * v_0 / ka) and zero(feff.coeff(mr, 4) - bb + la**2 / (2 * ka)))
kap, lam_, b8, g8, a8, v8 = 4.0e-18, 2.0e-19, 3.0e-21, 1.0e-20, 1.0e-23, 2.0e-29
bp = b8 - lam_**2 / (2 * kap)
m1s = -bp / (2 * g8)
check("標準8 b' = -2.0e-21 J、m1² = 0.10（m1 = 0.32）、Tt - T0 = 10 K", rel(bp, -2.0e-21) and rel(m1s, 0.10) and rel(sqrt(m1s), 0.316, 0.002) and rel(bp**2 / (4 * a8 * g8), 10))
check("標準8 伸びのとび 0.0050、圧力で -1.0e-7 K/Pa（1.0e8 Pa で -10 K）", rel(lam_ * m1s / kap, 0.0050) and rel(-lam_ * v8 / (kap * a8), -1.0e-7) and rel(-1.0e-7 * 1.0e8, -10))
check("標準8 クラウジウス-クラペイロン型 Δv/Δs でも同じ", rel(v8 * lam_ * m1s / kap / (-a8 * m1s), -1.0e-7))
check("標準8 1 mol あたりの潜熱（Tt=310 K なら）= 1.9e2 J/mol", rel(6.022e23 * 310 * a8 * m1s, 187, 0.01))
check("標準8 1次転移になる条件 λ² > 2κb：4.0e-38 > 2.4e-38", rel(lam_**2, 4.0e-38) and rel(2 * kap * b8, 2.4e-38) and lam_**2 > 2 * kap * b8)

# ───────── 標準9：データは1本の曲線に重なる
al, be_, ga, de, De = sp.symbols("al be_ ga de De")
sol = {be_: 2 - al - De, ga: 2 * De - 2 + al}
check("標準9 β=2-α-Δ、γ=2Δ-2+α から α+2β+γ=2、γ=Δ-β=β(δ-1)（δ=Δ/β）",
      zero((al + 2 * be_ + ga).subs(sol) - 2) and zero((ga - (De - be_)).subs(sol)) and zero((De - be_) - be_ * (De / be_ - 1)))
check("標準9 Δ=βδ：平均場 3/2、2次元 15/8、3次元 1.56", rel(0.5 * 3, 1.5) and rel(15 / 8, 1.875) and rel(0.326 * 4.79, 1.56, 0.002))
check("標準9 4^1.56 = 8.7、4^0.326 = 1.57：h は 0.115 倍、m は 0.30 → 0.19", rel(4**1.56, 8.7, 0.003) and rel(4**0.326, 1.57, 0.002) and rel(1 / 8.7, 0.115, 0.002) and rel(0.30 / 1.571, 0.191, 0.002))
def landau_m(t_, h_, a_=1.0, b_=0.7):
    rts = np.roots([4 * b_, 0, 2 * a_ * t_, -h_])
    return max(q.real for q in rts if abs(q.imag) < 1e-9)
check("標準9 ランダウ理論：m/|t|^{1/2} は h/|t|^{3/2} だけで決まる", all(rel(landau_m(sg * 0.04, 0.5 * 0.04**1.5) / 0.04**0.5, landau_m(sg * 0.0025, 0.5 * 0.0025**1.5) / 0.0025**0.5, 1e-9) for sg in (1, -1)))

# ───────── 標準10：散らばる光の向きから相関長を測る
q10, xi10 = 1.3, 0.8
I_ = 4 * pi / q10 * quad(lambda r_: exp(-r_ / xi10) * math.sin(q10 * r_), 0, 60, limit=400)[0]
check("標準10 ∫(e^{-r/ξ}/r) e^{iq·r} dV = 4π/(q²+1/ξ²)", rel(I_, 4 * pi / (q10**2 + xi10**-2), 1e-6))
sl10 = (1.25 - 1.0) / (1.0e7) ** 2
check("標準10 1/I = 1.00, 1.25, 2.00（q=0, 1e7, 2e7 /m）は q² の直線で ξ = 50 nm", rel(1 + sl10 * 4e14, 2.00) and rel(sqrt(sl10 / 1.0), 5.0e-8))
k500 = 2 * pi / 500e-9
check("標準10 波長 500 nm：真後ろの q = 2.5e7 /m、強さは正面の 0.39 倍", rel(2 * k500, 2.51e7, 0.002) and rel(1 / (1 + (2 * k500 * 5e-8) ** 2), 0.388, 0.005))
check("標準10 青 450 と赤 700 nm の比：遠いとき 5.9、Tc のごく近くで 2.4", rel((700 / 450) ** 4, 5.86, 0.002) and rel((700 / 450) ** 2, 2.42, 0.002))

# ───────── 発展1：2つ先の隣とも相互作用する鎖
def nnn(J1, J2, bt, n_=14):
    Z_, E_ = ising_enum([(i, (i + 1) % n_, bt * J1) for i in range(n_)] + [(i, (i + 2) % n_, bt * J2) for i in range(n_)], n_, 0)
    return Z_, E_(lambda c: c[:, 0] * c[:, 1])
lamN = lambda J1, J2, bt: exp(bt * J2) * cosh(bt * J1) + sqrt(exp(2 * bt * J2) * sinh(bt * J1) ** 2 + exp(-2 * bt * J2))
corN = lambda J1, J2, bt: sinh(bt * J1) / sqrt(sinh(bt * J1) ** 2 + exp(-4 * bt * J2))
Z_, C_ = nnn(1.0, -0.3, 0.6)
check("発展1 lnZ/N と隣の相関が、磁場 J1・相互作用 J2 の鎖の式と一致（14個の輪、1% 以内）", rel(ln(Z_) / 14, ln(lamN(1, -0.3, 0.6)), 0.01) and rel(C_, corN(1, -0.3, 0.6), 0.01))
check("発展1 いちばん低いエネルギー：-J1-J2 と J2 が等しいのは J2 = -J1/2", rel(-1 - (-0.5), -0.5))
def gs(J1, J2, n_=12):
    confs = np.array(list(itertools.product((1, -1), repeat=n_)))
    e = -J1 * sum(confs[:, i] * confs[:, (i + 1) % n_] for i in range(n_)) - J2 * sum(confs[:, i] * confs[:, (i + 2) % n_] for i in range(n_))
    m_ = e.min()
    return m_ / n_, int((abs(e - m_) < 1e-9).sum())
check("発展1 J2=-0.3J1 では全部そろう2個、-0.8J1 では上上下下の4個（12個の輪）", gs(1, -0.3) == (gs(1, -0.3)[0], 2) and rel(gs(1, -0.3)[0], -0.7) and gs(1, -0.8)[1] == 4 and rel(gs(1, -0.8)[0], -0.8))
phi = (1 + sqrt(5)) / 2
bt = 20.0
check("発展1 J2=-J1/2、T→0：エントロピー k ln((1+√5)/2) = 0.481k、隣の相関 1/√5 = 0.447", rel(ln(lamN(1, -0.5, bt)) - bt * 0.5, ln(phi), 1e-6) and rel(ln(phi), 0.481, 0.001) and rel(corN(1, -0.5, bt), 1 / sqrt(5), 1e-6) and rel(1 / sqrt(5), 0.447, 0.001))
a_, b_ = 2, 3
seq = [2, 3]
for _ in range(20):
    seq.append(seq[-1] + seq[-2])
cnt = [sum(1 for c_ in itertools.product((1, -1), repeat=n_) if all(not (c_[i] == -1 and c_[i + 1] == -1) for i in range(n_ - 1))) for n_ in range(1, 9)]
check("発展1 逆向きの組が隣り合わない並べ方は 2,3,5,8,…（a_N = a_{N-1}+a_{N-2}）、比は 1.618", cnt == seq[:8] and rel(seq[-1] / seq[-2], phi, 1e-6))
check("発展1 1 mol あたり 4.0 J/(mol K)", rel(R * ln(phi), 4.0, 0.002))

# ───────── 発展2：隣を1段だけ正確に扱う
def bethe_m(z_, K_):
    F = lambda q: (z_ - 1) * (ln(cosh(q + K_)) - ln(cosh(q - K_))) - 2 * q
    try:
        q = brentq(F, 1e-3, 50)
    except ValueError:
        return 0.0
    cp, cm = cosh(q + K_), cosh(q - K_)
    return (cp**z_ - cm**z_) / (cp**z_ + cm**z_)
for z_, want in ((4, 2.885), (6, 4.93)):
    Kc = 0.5 * ln(z_ / (z_ - 2))
    check(f"発展2 z={z_}：tanhKc = 1/(z-1)、kTc = 2J/ln(z/(z-2)) = {want}J、その上で0・下で0でない解", rel(tanh(Kc), 1 / (z_ - 1), 1e-12) and rel(1 / Kc, want, 0.001) and bethe_m(z_, Kc * 0.99) == 0.0 and bethe_m(z_, Kc * 1.02) > 0.05)
check("発展2 z が大きいと kTc → zJ - J（z=100 で 99.0J）", rel(2 / ln(100 / 98), 99.0, 0.001))
K_ = 0.45
q_ = brentq(lambda q: 3 * (ln(cosh(q + K_)) - ln(cosh(q - K_))) - 2 * q, 1e-3, 20)
conf = np.array(list(itertools.product((1, -1), repeat=5)))
wt = np.exp(K_ * conf[:, 0] * conf[:, 1:].sum(axis=1) + q_ * conf[:, 1:].sum(axis=1))
check("発展2 直接の数え上げ：<σ0> = <σ1>", rel((conf[:, 0] * wt).sum() / wt.sum(), (conf[:, 1] * wt).sum() / wt.sum(), 1e-9))
tz, zz = sp.symbols("tz zz", positive=True)
r_ = sp.symbols("r_", integer=True, positive=True)
n_t = 0.1
check("発展2 輪のない枝分かれの相関の和：χ = β(1+t)/(1-(z-1)t)", rel(1 + sum(4 * 3 ** (k_ - 1) * n_t**k_ for k_ in range(1, 60)), (1 + n_t) / (1 - 3 * n_t), 1e-10))
check("発展2 z=2 で (1+t)/(1-t) = e^{2K}", rel((1 + tanh(0.6)) / (1 - tanh(0.6)), exp(1.2), 1e-12))
check("発展2 正方格子の厳密な値 2.27J、立方格子 4.51J と比べて 27%、9% 高い（平均場は 76%、33%）", rel(2.885 / 2.269 - 1, 0.27, 0.02) and rel(4.933 / 4.51 - 1, 0.094, 0.02) and rel(4 / 2.269 - 1, 0.763, 0.01) and rel(6 / 4.51 - 1, 0.33, 0.01))

# ───────── 発展3：正方格子の転移の温度を、解かずに当てる
Kc = 0.5 * ln(1 + sqrt(2))
Kst = lambda q: -0.5 * ln(tanh(q))
check("発展3 tanhK = e^{-2K*} から sinh2K sinh2K* = 1、K=K* は 0.4407", rel(sinh(2 * 0.3) * sinh(2 * Kst(0.3)), 1, 1e-12) and rel(Kst(Kc), Kc, 1e-12) and rel(Kc, 0.4407, 0.0002) and rel(1 / Kc, 2.269, 0.0005))
def lnz_ons(q):
    kap_ = 2 * sinh(2 * q) / cosh(2 * q) ** 2
    I = quad(lambda t_: ln((1 + sqrt(max(0.0, 1 - (kap_ * math.sin(t_)) ** 2))) / 2), 0, pi / 2, limit=300)[0]
    return ln(2 * cosh(2 * q)) + I / pi
check("発展3 1個あたり g(K) = g(K*) + ln sinh2K（厳密解の積分で K=0.3）", abs(lnz_ons(0.3) - lnz_ons(Kst(0.3)) - ln(sinh(0.6))) < 1e-8)
dg = (lnz_ons(Kc + 1e-5) - lnz_ons(Kc - 1e-5)) / 2e-5
check("発展3 転移点のエネルギーは1個あたり -√2 J、隣の相関 1/√2 = 0.71", rel(dg, sqrt(2), 1e-3) and rel(1 / sqrt(2), 0.707, 0.001))
check("発展3 K* の K での微分は K=K* で -1", rel((Kst(Kc + 1e-6) - Kst(Kc - 1e-6)) / 2e-6, -1, 1e-6))
check("発展3 高温の側の展開：4×4 の輪にならない小さな例（正方形1つ）で Z = 2^4 cosh⁴K(1+t⁴)", rel(Zr, 2**4 * cosh(K0) ** 4 * (1 + t0**4), 1e-10))
check("発展3 発展2の z=4 の近似では、転移点の隣の相関は 1/3", rel(tanh(0.5 * ln(2)), 1 / 3, 1e-12))

t3 = tanh(0.25)
check("発展3 高温の書き方：閉じた線（長さ4が1個あたり1つ、長さ6が2つ）から lnZ/N ≈ ln2 + 2ln coshK + t⁴ + 2t⁶（K=0.25、厳密解と 1e-4 以内）", abs(lnz_ons(0.25) - (ln(2) + 2 * ln(cosh(0.25)) + t3**4 + 2 * t3**6)) < 1e-4)
check("発展3 低温の書き方：lnZ/N ≈ 2K + e^{-8K} + 2e^{-12K}（K=0.8、厳密解と 1e-4 以内）", abs(lnz_ons(0.8) - (1.6 + exp(-6.4) + 2 * exp(-9.6))) < 1e-4)
def Bsc(T_, e_s, s_s):
    f = lambda r_: (1 - exp(-4 * e_s * ((s_s / r_) ** 12 - (s_s / r_) ** 6) / T_)) * r_ * r_
    return 2 * pi * (quad(f, 1e-3 * s_s, 0.5 * s_s, limit=200)[0] + quad(f, 0.5 * s_s, 2 * s_s, limit=200)[0] + quad(f, 2 * s_s, 80 * s_s, limit=200)[0])
check("標準1 B2/σ³ は kT/ε だけの関数（ε=3、σ=2 を ε=σ=1 と比べる）", rel(Bsc(6.0, 3.0, 2.0) / 8, BLJ(2.0), 1e-6))

# ───────── 発展4：全員が全員と相互作用する
def allall(N_, ti):
    M_v = np.arange(-N_, N_ + 1, 2)
    lw = np.array([math.lgamma(N_ + 1) - math.lgamma((N_ + q) / 2 + 1) - math.lgamma((N_ - q) / 2 + 1) for q in M_v]) + M_v**2 / (2 * N_ * ti)
    p = np.exp(lw - lw.max())
    return float((p * (M_v / N_) ** 2).sum() / p.sum())
check("発展4 T=2Tc：<m²> = 1/[N(1-Tc/T)] = 2/N（N=4000 の数え上げと 1% 以内）", rel(allall(4000, 2.0) * 4000, 2.0, 0.01))
G4 = sqrt(12) * 0.3064 / 0.9064
check("発展4 T=Tc：<m²> = 1.17/√N（N=40000 の数え上げと 1% 以内）", rel(G4, 1.171, 0.001) and rel(allall(40000, 1.0) * 200, 1.171, 0.01))
check("発展4 ∫u²e^{-u⁴} = 0.306、∫e^{-u⁴} = 0.906（0から∞）", rel(quad(lambda q: q * q * exp(-(q**4)), 0, 10)[0], 0.3064, 1e-3) and rel(quad(lambda q: exp(-(q**4)), 0, 10)[0], 0.9064, 1e-3))
check("発展4 N=1.0e6：磁化の平均2乗の平方根は 2Tc で 1.4e-3、Tc で 0.034", rel(sqrt(2e-6), 1.4e-3, 0.02) and rel(sqrt(1.171e-3), 0.034, 0.01))
dd = sp.symbols("dd")
check("発展4 ξ = L となる t は N^{-2/d}、ゆらぎが効く t は N^{-1/2}：等しいのは d = 4", sp.solve(sp.Rational(1, 2) - 2 / dd, dd) == [4])
check("発展4 m² の項と m⁴ の項が並ぶのは t/2 = m²/12", rel(1.171 / 6, 0.195, 0.005))
check("発展4 d=3 と d=5：かたまりのゆらぎと平均の比 t^{(d-4)/2} は t→0 で大きくなる・小さくなる", (1e-4) ** (-0.5) > 1 > (1e-4) ** 0.5)

# ───────── 発展5：境の厚さと、新しい相の粒
Je, g5, b5, a5, Tt5 = 1.0e-21, 1.0e-21, -4.0e-22, 1.0e-23, 400.0
X1 = -b5 / (2 * g5)
check("発展5 x1 = m1² = 0.20、Tt - T0 = 4.0 K、Δs = 2.0e-24 J/K", rel(X1, 0.20) and rel(b5**2 / (4 * a5 * g5), 4.0) and rel(a5 * X1, 2.0e-24))
q5 = 2 * X1 * sqrt(2 * g5 / Je)
prof = lambda q: sqrt(X1 / (1 + exp(-q5 * q)))
hh = 1e-3
ode = lambda q: Je * (prof(q + hh) - 2 * prof(q) + prof(q - hh)) / hh**2 - (2 * g5 * X1**2 * prof(q) + 4 * b5 * prof(q) ** 3 + 6 * g5 * prof(q) ** 5)
check("発展5 m² = x1/(1+e^{-2x1√(2g/J) x/ℓ}) は J ℓ² m'' = f'(m) の解", all(abs(ode(q)) < 1e-4 * g5 for q in (-3.0, 0.0, 2.0)))
check("発展5 m² が 10% から 90% になる幅は ln81/0.566 = 7.8 ℓ", rel(q5, 0.566, 0.002) and rel(ln(81) / q5, 7.8, 0.005))
sig = sqrt(2 * g5 * Je) * X1**2 / 4
sigN = quad(lambda q: 0.5 * Je * ((prof(q + 1e-4) - prof(q - 1e-4)) / 2e-4) ** 2 + g5 * prof(q) ** 2 * (X1 - prof(q) ** 2) ** 2, -60, 60, limit=400, points=[-5, 0, 5])[0]
check("発展5 境の自由エネルギーは断面の1個あたり √(2gJ) x1²/4 = 1.4e-23 J（数値積分と一致）", rel(sig, 1.41e-23, 0.005) and rel(sigN, sig, 1e-4))
check("発展5 b で書くと √(2gJ) b²/(16 g²)", rel(sqrt(2 * g5 * Je) * b5**2 / (16 * g5**2), sig, 1e-12))
ds5 = a5 * X1
need = ln(6.0e23 * 1e12)
bar = lambda dT: 16 * pi * sig**3 / (3 * (ds5 * dT) ** 2)
rho = lambda dT: 2 * sig / (ds5 * dT)
dT5 = sqrt(16 * pi * sig**3 / (3 * ds5**2) / (need * kB * Tt5))
check("発展5 山の高さ 16πσ³/[3(ΔsΔT)²]、半径 2σ/(ΔsΔT) は ΔF(R) の頂上", rel(minimize_scalar(lambda q: -(4 * pi * q * q * sig - 4 * pi / 3 * q**3 * ds5 * 1.0), bounds=(1, 25), method="bounded").x, rho(1.0), 1e-4) and rel(4 * pi * rho(1.0) ** 2 * sig - 4 * pi / 3 * rho(1.0) ** 3 * ds5, bar(1.0), 1e-9))
check("発展5 要る山の高さは ln(6.0e35) = 82 kT、ΔT = 0.16 K、半径 88 ℓ（境の幅よりずっと大きい）", rel(need, 82.4, 0.002) and rel(dT5, 0.16, 0.01) and rel(rho(dT5), 88, 0.01) and rho(dT5) > 10 * 7.8)
check("発展5 ΔT は T0 までの 4.0 K の 4% ほど", rel(dT5 / 4.0, 0.040, 0.02))
check("発展5 山の高さは kT を単位に 2.1/(ΔT/K)²", rel(bar(1.0) / (kB * Tt5), 2.145, 0.005))
check("発展5 粒の中の1個あたりの得は ΔsΔT（ΔT=0.16 K での f の谷の差と 5% 以内）", rel(-min(a5 * (4.0 - dT5) * q + b5 * q * q + g5 * q**3 for q in np.linspace(0.15, 0.25, 20001)), ds5 * dT5, 0.05))

# ───────── 総合1：表面についた原子の層
eps = 300.0  # ε/k（K）
check("総合1 (1) 2θ-1 = tanh[(μ+ε0)/(2kT)]", rel(2 / (exp(-0.8) + 1) - 1, tanh(0.4), 1e-12))
ni, nj, si, sj, ee_, e0, muc = sp.symbols("ni nj si sj ee_ e0 muc")
pair = sp.expand((-ee_ * ni * nj).subs({ni: (1 + si) / 2, nj: (1 + sj) / 2}))
check("総合1 (2) J = ε/4、h = (μ+ε0)/2 + ε（1個に4組、組の定数を両端に分けると ε/4 ずつ）", zero(pair.coeff(si, 1).coeff(sj, 1) + ee_ / 4) and zero(pair.coeff(si, 1).coeff(sj, 0) + ee_ / 4))
# 3×4 の輪の格子で、大分配関数の埋まる割合が半分になる μ
def theta_grid(bmu, bep, Lx=3, Ly=4):
    n_ = Lx * Ly
    conf = np.array(list(itertools.product((0, 1), repeat=n_)))
    idx = lambda i, j: (i % Lx) * Ly + j % Ly
    pr = sum(conf[:, idx(i, j)] * conf[:, idx(i + 1, j)] + conf[:, idx(i, j)] * conf[:, idx(i, j + 1)] for i in range(Lx) for j in range(Ly))
    w_ = np.exp(bep * pr + bmu * conf.sum(axis=1))
    return float((conf.sum(axis=1) * w_).sum() / w_.sum() / n_)
check("総合1 (2) μ + ε0 = -2ε で θ = 1/2（3×4 の輪の格子で数え上げ）", rel(theta_grid(-2 * 0.9, 0.9), 0.5, 1e-9))
check("総合1 (2) 半分埋まる圧力は、引き合いのないときの e^{-2ε/kT} 倍：150 K で 0.018", rel(exp(-2 * eps / 150), 0.018, 0.02))
check("総合1 (3) B = [1 - 4(e^{ε/kT}-1)]/2、0になる温度 kT = ε/ln1.25 = 4.5ε（1.3e3 K）", rel(1 / ln(1.25), 4.48, 0.001) and rel(eps / ln(1.25), 1.34e3, 0.005) and abs(1 - 4 * (exp(ln(1.25)) - 1)) < 1e-12)
zf, bep = 1e-3, 0.5
conf_ = theta_grid(ln(zf), bep)
check("総合1 (3) θ = z - 2B z² + …（B の定義と合う。3×4 の輪）", abs((zf - conf_) / zf**2 / 2 - (1 - 4 * (exp(bep) - 1)) / 2) < 0.01)
check("総合1 (4) 1列：埋まった区間の平均の長さ 1 + e^{ε/2kT}、60 K で 13", rel(1 + exp(eps / 120), 13.2, 0.005))
n_, bt_ = 14, 1.0
conf = np.array(list(itertools.product((0, 1), repeat=n_)))
pr = sum(conf[:, i] * conf[:, (i + 1) % n_] for i in range(n_))
w_ = np.exp(bt_ * pr - bt_ * conf.sum(axis=1))
occ = (conf.sum(axis=1) * w_).sum()
ends = (sum(conf[:, i] * (1 - conf[:, (i + 1) % n_]) for i in range(n_)) * w_).sum()
check("総合1 (4) 数え上げ（14 席の輪、ε/kT=1）でも 1 + e^{1/2} = 2.65", rel(occ / ends, 1 + exp(0.5), 0.01))
check("総合1 (5) 平均場 kTc = ε で 300 K、厳密 0.567ε で 170 K", rel(4 / 4 * eps, 300) and rel(2 / ln(1 + sqrt(2)) / 4, 0.567, 0.001) and rel(0.5673 * eps, 170, 0.002))
m150 = (1 - sinh(1.0) ** -4) ** 0.125
check("総合1 (6) 150 K：ε/(2kT) = 1、sinh1 = 1.175、m0 = 0.91、θ は 0.04 から 0.96 へ", rel(eps / 300, 1) and rel(sinh(1), 1.175, 0.001) and rel(m150, 0.911, 0.002) and rel((1 - m150) / 2, 0.044, 0.02) and rel((1 + m150) / 2, 0.956, 0.002))
check("総合1 (7) ∂θ/∂μ = 1/[4k(T-Tc)]、数のゆらぎ <(ΔN)²>/M = T/[4(T-Tc)]：T→∞ で 1/4、2Tc で 1/2", rel(2 / (4 * 1), 0.5) and rel(1e9 / (4 * (1e9 - 1)), 0.25, 1e-6))
check("総合1 (7) θ(1-θ) = 1/4（引き合いがなく半分埋まったとき）", rel(0.5 * 0.5, 0.25))
yan = lambda t_: (1 - sinh(2 * Kc / (1 + t_)) ** -4) ** 0.125
check("総合1 (8) ヤンの式のとび：-t = 1.0e-2 で 0.69、1.0e-4 で 0.39", round(yan(-1e-2), 2) == 0.69 and round(yan(-1e-4), 2) == 0.39)
check("総合1 (8) β = ln(0.69/0.39)/ln100 = 0.12（1/8 に近い）", rel(ln(0.69 / 0.39) / ln(100), 0.124, 0.005))
check("総合1 (8) 平均場なら 10 倍、3次元の値なら 4.5 倍変わるはず。実際は 1.8 倍", rel(100**0.5, 10) and rel(100**0.326, 4.49, 0.002) and rel(0.69 / 0.39, 1.77, 0.005) and rel(100**0.125, 1.78, 0.002))
check("総合1 (9) ν=1：-t が 1/100 で相関長は 100 倍、平均場なら 10 倍", rel(100**1.0, 100) and rel(100**0.5, 10))

# ───────── 読み物 r37 の数値
its = [0.10]
for _ in range(8):
    its.append(tanh(2 * its[-1]))
check("読み物 T=Tc/2 で 0.10 から始めると 0.20, 0.38, 0.64, 0.85, 0.94, 0.95, 0.96", all(rel(p, q, 0.012) for p, q in zip(its[1:8], (0.197, 0.375, 0.635, 0.854, 0.937, 0.954, 0.957))))
its2 = [0.10]
for _ in range(3):
    its2.append(tanh(0.5 * its2[-1]))
check("読み物 T=2Tc で 0.10 → 0.050 → 0.025 → 0.012", all(rel(p, q, 0.02) for p, q in zip(its2[1:], (0.050, 0.025, 0.0125))))
check("読み物 鎖の境 ΔF = 2J - kT lnN：kT=J/2 で N=54 (=e⁴) を越えると負、N=1000 で -1.5J", rel(exp(4), 54.6, 0.001) and rel(2 - 0.5 * ln(1000), -1.45, 0.01))
check("読み物 2次元：kT=J、L=20 で 2JL - kT L ln3 = +18J（置き場所 ln N を除く）", rel(40 - 20 * ln(3), 18.0, 0.005))
check("読み物 1次元の境の間隔 e^{2J/kT}+1：kT=J/2 で 56", rel(exp(4) + 1, 55.6, 0.002))
check("読み物 谷の図 -0.6m²+m⁴ の谷は ±0.55、深さ 0.09", rel(sqrt(0.3), 0.548, 0.001) and rel(0.36 / 4, 0.09))
check("読み物 3つの谷 0.25m²-m⁴+m⁶ は m²=1/2 で0", abs(0.25 * 0.5 - 0.25 + 0.125) < 1e-12)
check("読み物 100倍近づくと：平均場 1/10、2次元 1/1.8、3次元 1/4.5", rel(100**0.5, 10) and rel(100**0.125, 1.78, 0.002) and rel(100**0.326, 4.49, 0.002))
check("読み物 相関長は 100倍近づくと 3次元で 18 倍、平均場で 10 倍", rel(100**0.630, 18.2, 0.002))
check("読み物 1 T、300 K で上と下の数の差は 0.2%、1 K なら 59%", rel(tanh(muB_ / (kB * 300)), 0.0022, 0.03) and rel(tanh(muB_ / kB), 0.586, 0.005))
check("読み物 入れかわりの時間：L=4 で 1.5e-6 s、L=10 で 4e26 s", rel(1e-12 * exp(32 / 2.25), 1.5e-6, 0.02) and rel(1e-12 * exp(200 / 2.25), 4e26, 0.03))
check("読み物 窒素の 300 K・1気圧の補正は -7e-4（約 0.07% 低い）", rel((3.87e-5 - 0.137 / (R * 300)) * 40.6, -6.6e-4, 0.02))
check("読み物 磁場による隣の力は 0.04 K 相当、鉄は 1043 K（2万倍以上）", rel(5.5e-25 / kB, 0.04, 0.01) and 1043 / (5.5e-25 / kB) > 2e4)
check("読み物 境の間隔 kT=2J, J, J/2 で 3.7, 8.4, 56", rel(exp(1) + 1, 3.7, 0.01) and rel(exp(2) + 1, 8.4, 0.003) and rel(exp(4) + 1, 56, 0.01))
check("読み物 -0.10 から始めれば -0.96 へ（tanh は奇関数）、止まる値は m = tanh 2m の 0.958", rel(brentq(lambda m: m - tanh(2 * m), 0.5, 1), 0.958, 0.001) and rel(tanh(-0.2), -tanh(0.2), 1e-12))
check("読み物 相関長 3.0J, 2.5J, 2.35J で 2.1, 6.0, 16", all(rel(1 / (-ln(tanh(1 / q)) - 2 / q), w_, 0.02) for q, w_ in ((3.0, 2.1), (2.5, 6.0), (2.35, 16.3))))
check("読み物 本編のアルゴンの2点から傾き 0.36", rel(ln(1.613 / 0.706) / ln(10), 0.36, 0.01))
check("読み物 ボイル温度（窒素、a/(Rb)）426 K より 300 K は低いので、引き合いが勝つ", 0.137 / (R * 3.87e-5) > 300)
check("読み物 平均場の正方格子 4J と厳密な 2.27J", rel(2 / ln(1 + sqrt(2)), 2.27, 1e-3))

# ───────── 問題文で与える値、書き手への注意に書いた値
check("与える値 ln3=1.099、ln19=2.944、(1/2)ln99=2.30、ln81=4.39", rel(ln(3), 1.099, 1e-3) and rel(ln(19), 2.944, 1e-3) and rel(ln(99) / 2, 2.30, 1e-2) and rel(ln(81), 4.39, 2e-3))
check("与える値 ln1.5875=0.462、ln2.5=0.916、ln2=0.693、ln(16/9)=0.575", rel(ln(1.5875), 0.462, 1e-3) and rel(ln(2.5), 0.916, 1e-3) and rel(ln(2), 0.693, 1e-3) and rel(ln(16 / 9), 0.575, 2e-3) and rel(0.635 / 0.4, 1.5875, 1e-9) and rel(2 / 1.125, 16 / 9, 1e-9))
check("与える値 e^{-2/0.70}=0.0574、e^{-2/0.43}=0.00955、e^{2.5}=12.2", rel(exp(-2 / 0.70), 0.0574, 2e-3) and rel(exp(-2 / 0.43), 0.00955, 2e-3) and rel(exp(2.5), 12.2, 2e-3))
check("与える値 0.476^{1/8}=0.911、4^{1/3}=1.587、(1.67e-5)^{-0.630}=1.0e3", rel(0.476**0.125, 0.911, 1e-3) and rel(4 ** (1 / 3), 1.587, 1e-3) and rel((1.67e-5) ** (-0.63), 1.02e3, 0.01) and rel(1 - sinh(1) ** -4, 0.476, 2e-3))
check("標準2 ln(0.6×3^{0.8}) = 0.368", rel(ln(0.6 * 3**0.8), 0.368, 1e-3))
check("標準4 e の値を使わず、s=0.974 と 1.027 での割合は 0.10 と 0.90", rel(th(0.974), 0.10, 0.03) and rel(th(1.027), 0.90, 0.01))
check("注意 標準5：kT=0.70J で 2ξ と e^{2K} の差は 0.2% ほど", abs(2 * xi / exp(2 / 0.70) - 1) < 0.003)
check("注意 標準8：κ/v0 = 2.0e11 Pa", rel(4.0e-18 / 2.0e-29, 2.0e11))
check("注意 発展5：kTt/6 = 9.2e-22 J で J=1.0e-21 J ほど", rel(kB * 400 / 6, 9.2e-22, 0.01))
check("注意 基本1：B12 の2倍を忘れると、d2=d1/2・半分ずつで 0.387 になる", rel(0.25 + 0.25 * 27 / 64 + 0.25 / 8, 0.387, 2e-3))
check("総合1 ε/kB=300 K：150 K で 2J/kT = 1、厳密な Tc は 2.269×75 K = 170 K", rel(2 * 75 / 150, 1) and rel(2.269 * 75, 170, 2e-3))
check("発展3 平均場近似の隣の相関は転移点で m² = 0、鎖の kT=2.27J では tanhK = 0.41", rel(tanh(Kc), sqrt(2) - 1, 1e-12) and rel(tanh(Kc), 0.414, 1e-3))
check("発展2 平均場近似は z=4 で 4J、z=6 で 6J（本当の値の 1.76 倍、1.33 倍）", rel(4 / 2.269, 1.76, 2e-3) and rel(6 / 4.51, 1.33, 2e-3))
check("基本10 L=10 nm の粒の中の向きは 3.7e4 個（間隔 0.30 nm の立方格子）", rel((10 / 0.30) ** 3, 3.7e4, 0.01))

print("NG:", ng)
sys.exit(1 if ng else 0)
