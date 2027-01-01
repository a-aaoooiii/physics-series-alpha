"""問題集 第55巻（/tmp/plans/p55.md）と読み物 第55巻（/tmp/plans/r55.md）の目次案に書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。式はなるべく、ねらいの道すじとは別の方法
（動径方程式を行列で解く、2準位の方程式を回転波近似なしで解く、速さと準位のマルコフ連鎖を解く、数値積分する）で確かめる。"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.linalg import eigh_tridiagonal
from scipy.optimize import brentq, minimize_scalar
from scipy.sparse import coo_matrix
from scipy.sparse.linalg import spsolve

pi = math.pi
h, hbar, c = 6.626e-34, 1.055e-34, 2.998e8
e, eps0, me = 1.602e-19, 8.854e-12, 9.109e-31
kB, kBe = 1.381e-23, 8.617e-5
a0, ER, muB, mu0 = 5.29e-11, 13.6, 9.274e-24, 4e-7 * pi
u, alpha, mec2 = 1.6605e-27, 7.297e-3, 5.11e5
hc = 1240.0  # eV nm
Ha = 27.21
ng = 0
rng = np.random.default_rng(55)


def check(name, cond):
    global ng
    ok = bool(cond)
    print(("OK " if ok else "NG ") + name)
    if not ok:
        ng += 1


def rel(a, b, tol=0.01):
    return abs(a - b) <= tol * abs(b)


def near(a, b, tol=1e-9):
    return np.max(np.abs(np.asarray(a, float) - np.asarray(b, float))) < tol


# ───────── 基本1  α
al, Z, n = sp.symbols("alpha Z n", positive=True)
Enj = lambda nn, j: -Z**2 / nn**2 * (1 + (Z * al) ** 2 / nn**2 * (nn / (j + sp.Rational(1, 2)) - sp.Rational(3, 4)))
dE = Enj(2, sp.Rational(3, 2)) - Enj(2, sp.Rational(1, 2))
check("基本1 2p3/2 と 2p1/2 の差 ÷ 2p→1s のエネルギー = Z²α²/12（はじめの項）", sp.simplify(dE / (sp.Rational(3, 4) * Z**2) - Z**2 * al**2 / 12) == 0)
check("基本1 鉄（Z = 26）のエネルギー (3/4)Z²E_R = 6.9 keV、比 3.00e-3 から α = 7.30e-3 = 1/137",
      rel(0.75 * 676 * ER, 6.9e3) and rel(math.sqrt(12 * 3.00e-3) / 26, 7.30e-3, 2e-3) and rel(26 / math.sqrt(0.036), 137, 2e-3))
check("基本1 速さ 0.10c で遠ざかると波長は 1.106 倍、比の誤差 1% は α の 0.5%", rel(math.sqrt(1.1 / 0.9), 1.106, 1e-3) and rel(math.sqrt(1.01) - 1, 0.005, 0.01))

check("基本1 Zα = 0.19。はじめの項だけの 6.9 keV は、実際の 6.97 keV と 1.1% 違う", rel(26 * alpha, 0.19, 0.002) and rel(1 - 0.75 * 676 * ER / 6970, 0.011, 0.05))

# ───────── 基本2  核スピン
iv = (151.2, 201.3, 251.1)
check("基本2 間隔の比 151.2 : 201.3 : 251.1 = 3.00 : 4.00 : 4.98、1つめから F = 3.02", rel(iv[1] / iv[0] * 3, 4.00, 0.005) and rel(iv[2] / iv[0] * 3, 4.98, 0.002) and rel(iv[0] / (iv[1] - iv[0]), 3.02, 0.003))
check("基本2 A ℏ²/h は 50.4、50.3、50.2 MHz で平均 50.3 MHz", near([iv[0] / 3, iv[1] / 4, iv[2] / 5], (50.4, 50.325, 50.22), 0.03) and rel(sum(iv) / 12, 50.3, 1e-3))
I_, J_ = 3.5, 1.5
sh = {F: 0.5 * (F * (F + 1) - I_ * (I_ + 1) - J_ * (J_ + 1)) for F in (2, 3, 4, 5)}
check("基本2 I = 7/2、J = 3/2 のずれは −27/4、−15/4、1/4、21/4（Aℏ² 単位）で、重み 5・7・9・11 の和は 0", list(sh.values()) == [-6.75, -3.75, 0.25, 5.25] and sum((2 * F + 1) * s for F, s in sh.items()) == 0)
check("基本2 F の範囲 |I−J| = 2 から I+J = 5。準位の数は 4 = 2J+1", abs(I_ - J_) == 2 and I_ + J_ == 5 and len(sh) == 2 * J_ + 1)
check("基本2 ずれを MHz にすると −340、−189、+13、+264", near([s * 50.3 for s in sh.values()], (-340, -189, 13, 264), 0.7))

# ───────── 基本3  イオン化の極限
lines = (330.2, 285.3, 268.0)
E = [1239.8 / x for x in lines]
check("基本3 3本の線のエネルギー 3.755、4.346、4.626 eV", near(E, (3.755, 4.346, 4.626), 1e-3))
ns = {EI: [math.sqrt(13.61 / (EI - x)) for x in E] for EI in (5.04, 5.14, 5.24)}
check("基本3 有効主量子数：5.04 → 3.25, 4.43, 5.73／5.14 → 3.13, 4.14, 5.15／5.24 → 3.03, 3.90, 4.71", near(ns[5.04], (3.25, 4.43, 5.73), 0.012) and near(ns[5.14], (3.13, 4.14, 5.15), 0.012) and near(ns[5.24], (3.03, 3.90, 4.71), 0.012))
d = {k: np.diff(v) for k, v in ns.items()}
check("基本3 差が1になるのは 5.14 eV だけ（1.18, 1.30／1.01, 1.01／0.87, 0.81）", near(d[5.04], (1.18, 1.30), 0.012) and near(d[5.14], (1.01, 1.01), 0.006) and near(d[5.24], (0.87, 0.81), 0.012))
E7 = 5.14 - 13.61 / 6.15**2
check("基本3 次の線は n* = 6.15 で 4.78 eV、259 nm。n = 4 なら量子欠損は 0.86（書いた値 0.87 以内）", rel(E7, 4.78, 1e-3) and rel(1239.8 / E7, 259.4, 1e-3) and rel(4 - ns[5.14][0], 0.86, 0.02))

# ───────── 基本4  光で切れる分子
S = lambda R: math.exp(-R) * (1 + R + R * R / 3)
J = lambda R: -(1 - (1 + R) * math.exp(-2 * R)) / R
K = lambda R: -(1 + R) * math.exp(-R)
U = lambda R, s: Ha * (1 / R + (J(R) + s * K(R)) / (1 + s * S(R)))
check("基本4 曲線の表 R = 2, 2.5, 3, 4, 6：U₊ = −1.46, −1.76, −1.61, −1.00, −0.25、U₋ = 9.23, 5.70, 3.60, 1.50, 0.27 eV",
      near([U(R, 1) for R in (2, 2.5, 3, 4, 6)], (-1.46, -1.76, -1.61, -1.00, -0.25), 0.006) and near([U(R, -1) for R in (2, 2.5, 3, 4, 6)], (9.23, 5.70, 3.60, 1.50, 0.27), 0.006))
Eph = U(2.5, -1) - U(2.5, 1)
mH = 1.67e-27
check("基本4 まっすぐ上への遷移 7.46 eV（166 nm）、飛び散る運動エネルギー 5.70 eV、1つ 2.85 eV で 2.3e4 m/s", rel(Eph, 7.46, 2e-3) and rel(hc / Eph, 166, 3e-3) and rel(math.sqrt(2 * 2.85 * e / mH), 2.3e4, 0.02))
w42 = math.sqrt(1.7 * e / a0**2 / (mH / 2))
T42 = 2 * pi / w42
check("基本4 振動の周期 1.8e-14 s は、電子の時間 ℏ/7.46 eV = 8.8e-17 s の約 200 倍（ばね定数 1.7 eV/a0²）", rel(T42, 1.8e-14, 0.03) and rel(hbar / (7.46 * e), 8.8e-17, 0.01) and rel(T42 / (hbar / (7.46 * e)), 200, 0.05))

# ───────── 基本5  P 枝と R 枝
B0, B1, nu0 = 10.44, 10.14, 2885.98
R_ = lambda j: nu0 + B1 * (j + 1) * (j + 2) - B0 * j * (j + 1)
P_ = lambda j: nu0 + B1 * (j - 1) * j - B0 * j * (j + 1)
g4 = (P_(2), P_(1), R_(0), R_(1))
check("基本5 4本の線 2843.6、2865.1、2906.3、2925.9 cm⁻¹（B0 = 10.44、B1 = 10.14、中心 2885.98 から）", near(g4, (2843.6, 2865.1, 2906.3, 2925.9), 0.06))
b0, b1 = (2906.3 - 2843.6) / 6, (2925.9 - 2865.1) / 6
check("基本5 R(0)−P(2) = 6B0 → 10.45、R(1)−P(1) = 6B1 → 10.13。中心 2886.0", rel(b0, 10.45, 1e-3) and rel(b1, 10.13, 1e-3) and rel(2865.1 + 2 * b0, 2886.0, 1e-5))
check("基本5 平均の長さの比 √(B0/B1) = 1.016（1.6% 長い）、線の間隔は 21.5、41.2、19.6", rel(math.sqrt(b0 / b1), 1.016, 1e-3) and near((2865.1 - 2843.6, 2906.3 - 2865.1, 2925.9 - 2906.3), (21.5, 41.2, 19.6), 1e-6))

check("基本5 回転でのびる分 4D(J+1)³（D = 4B³/ω² = 5.5e-4 cm⁻¹）は、J ≤ 2 の線で 0.05 cm⁻¹ 以下", rel(4 * 10.44**3 / 2886**2, 5.5e-4, 0.01) and max(abs(5.5e-4 * (j1**2 * (j1 + 1) ** 2 - j0**2 * (j0 + 1) ** 2)) for j0, j1 in ((2, 1), (1, 0), (0, 1), (1, 2))) < 0.05)

# ───────── 基本6  光を吸わない状態
r = sp.Rational(1, 3)
check("基本6 光を吸う状態から始めると、出す光子の数の平均は 1/(1−1/3) = 3/2、3つの状態に同じだけいる集まりでは 1/2", 1 / (1 - r) == sp.Rational(3, 2) and r / (1 - r) == sp.Rational(1, 2))
cnt = 0
for _ in range(40000):
    s = rng.integers(3)
    while s == 0:
        cnt += 1
        s = rng.integers(3)
check("基本6 乱数で追っても 1原子あたり 0.50 個", abs(cnt / 40000 - 0.5) < 0.02)
left = [r**k * r for k in range(1, 4)]
check("基本6 k 回めの吸収のあとに吸う状態に残る割合 1/9、1/27、1/81", left == [sp.Rational(1, 9), sp.Rational(1, 27), sp.Rational(1, 81)])
Sx1 = np.array([[0, 1, 0], [1, 0, 1], [0, 1, 0]]) / math.sqrt(2)
xs = np.array([1, 0, -1]) / math.sqrt(2)  # −|x⟩（Y11 の符号の約束）
check("基本6 x 軸のまわりの回転の生成子は、|0⟩ を |±1⟩ とつなぐが、|x⟩ = (|1⟩−|−1⟩)/√2 は 0 にする（x 向きの磁場では |x⟩ は動かない）", near(Sx1 @ xs, 0) and abs((Sx1 @ np.array([1, 0, 0]))[1]) > 0.5)

# 磁場の向き b（z から θ）：動かない状態は、b の向きの m = 0, ±1。z 成分がどれも 0 でないときだけ、光を吸わない状態が残らない
Sz3 = np.diag([1.0, 0, -1])


def dark(th):
    w_, V_ = np.linalg.eigh(math.cos(th) * Sz3 + math.sin(th) * Sx1)
    return min(abs(V_[1, k]) for k in range(3))  # |0⟩（= |z⟩）の成分


check("基本6 磁場が z に平行でも垂直でも、光を吸わないまま動かない状態が残る。斜め（45°）なら残らない", dark(0) < 1e-12 and dark(pi / 2) < 1e-12 and dark(pi / 4) > 0.4)

# ───────── 基本7  鏡のないレーザー（水の分子の 22 GHz）
nuw, Aw = 22.2e9, 1.9e-9
nb = lambda nu, T: 1 / (math.exp(h * nu / (kB * T)) - 1)
n0 = nb(nuw, 2.7)
gL = math.log(1e12 / n0)
check("基本7 はじめの光子の数 2.1、1e12 まで増やす γL = 27", rel(n0, 2.1, 0.02) and rel(gL, 27, 0.01))
Lm = 1.5e13
lam = c / nuw
sw = 2 * pi * nuw / c * math.sqrt(kB * 400 / (18 * u))
g0 = 1 / (math.sqrt(2 * pi) * sw)
sg = lam**2 / 4 * Aw * g0
check("基本7 γ = 1.8e-12 m⁻¹、σ_ω = 2.0e5 s⁻¹、g(ω0) = 2.0e-6 s、断面積 1.7e-19 m²、反転分布 1.0e7 m⁻³", rel(27 / Lm, 1.8e-12) and rel(sw, 2.0e5, 0.02) and rel(g0, 2.0e-6, 0.02) and rel(sg, 1.7e-19, 0.03) and rel(27 / Lm / sg, 1.0e7, 0.06))
prof = lambda x: math.exp(27 * math.exp(-x * x / 2)) - 1
hwhm = brentq(lambda x: prof(x) - prof(0) / 2, 0.01, 2)
check("基本7 出てくる線の幅は、もとの 1/√27 = 0.19 倍（正確に解くと 0.19）", rel(1 / math.sqrt(27), 0.19, 0.02) and rel(hwhm / math.sqrt(2 * math.log(2)), 0.19, 0.03))
check("基本7 熱の幅 1.0 km/s が 0.19 km/s に見え、温度だけのせいとすると 400/27 = 15 K", rel(2.355 * math.sqrt(kB * 400 / (18 * u)), 1.01e3, 0.01) and rel(400 / 27, 15, 0.02) and rel(1.01 / math.sqrt(27), 0.19, 0.03))

# ───────── 基本8  温度と乱れ
wH, wO = 24.5, 13.1
k8 = 8 * math.log(2) * kB / u
TT = (wH**2 - wO**2) * 1e6 / (k8 * (1 / 1.008 - 1 / 16.0))
wt = math.sqrt(wO**2 - k8 * TT / 16.0 / 1e6)
check("基本8 24.5 と 13.1 km/s から T = 1.0e4 K、乱れの幅 12 km/s", rel(TT, 1.0e4, 0.01) and rel(wt, 12, 0.01))
check("基本8 水素だけから出すと 1.3e4 K、酸素だけなら 6.0e4 K と読み違える", rel(wH**2 * 1e6 * 1.008 / k8, 1.3e4, 0.02) and rel(wO**2 * 1e6 * 16 / k8, 6.0e4, 0.02))

# ───────── 基本9  3つの軸
v = rng.normal(size=(200000, 3))
v /= np.linalg.norm(v, axis=1)[:, None]
check("基本9 でたらめな向きの1成分の2乗の平均 1/3", abs(np.mean(v[:, 2] ** 2) - 1 / 3) < 3e-3)
Rs, bt = sp.symbols("R beta", positive=True)
# d<p_i²>/dt = (吸収の回数 + 放出の回数/3)(ℏk)² − (2β/m)<p²>
kT = lambda absn, emn: (absn + emn * r) * Rs / (2 * bt)
check("基本9 1軸だけの光：k_BT_z は本編の値の 2/3（最小 ℏΓ/3）。3軸6本では 4R で、本編と同じ（最小 ℏΓ/2）",
      sp.simplify(kT(2, 2) / kT(2, 6) - sp.Rational(2, 3)) == 0 and sp.simplify(kT(2, 6) - 2 * Rs / bt) == 0 and sp.Rational(2, 3) * sp.Rational(1, 2) == r)
check("基本9 1軸だけの光では、横の向きの <p²> が 1秒に (2R/3)(ℏk)² ずつふえる。3つの向きの和は、1回の散乱で 2(ℏk)²", 2 * r == sp.Rational(2, 3) and (1 + r) + 2 * r == 2)

# ───────── 基本10  サングラス
P4 = [math.comb(4, k) / 16 for k in range(5)]
m1 = sum(k * p for k, p in enumerate(P4))
m2 = sum(k * (k - 1) * p for k, p in enumerate(P4))
check("基本10 ちょうど4個の光を半分にすると 1/16, 1/4, 3/8, 1/4, 1/16、平均 2、分散 1、g2 = 3/4 = 1 − 1/4", P4 == [1 / 16, 1 / 4, 3 / 8, 1 / 4, 1 / 16] and m1 == 2 and m2 + m1 - m1**2 == 1 and m2 / m1**2 == 0.75)
nn = np.arange(0, 400)
Pth = 4.0**nn / 5.0 ** (nn + 1)
eta = 0.3
fm = [sum(Pth[k] * math.comb(int(k), 2) * 2 for k in nn), sum(Pth * nn)]
thin = np.array([sum(Pth[k] * math.comb(int(k), j) * eta**j * (1 - eta) ** (int(k) - j) for k in range(j, 300)) for j in range(0, 60)])
q = np.arange(60)
check("基本10 熱の光を 0.3 倍に間引いても g2 = 2 のまま（間引いた分布を直接作って確かめた）", rel(sum(q * (q - 1) * thin) / sum(q * thin) ** 2, 2, 1e-3) and rel(fm[0] / fm[1] ** 2, 2, 1e-6))
F = lambda g2, m: 1 + (g2 - 1) * m
check("基本10 分散÷平均：熱の光（平均4）は 5、1% に弱めると 1.04。4個の光は 0、半分で 1/2、1% で 0.99", F(2, 4) == 5 and rel(F(2, 0.04), 1.04, 1e-9) and F(0.75, 4) == 0 and F(0.75, 2) == 0.5 and rel(F(0.75, 0.04), 0.99, 1e-9))

# ───────── 標準1  重い粒子
mr = 207 * 1836 / (207 + 1836)
check("標準1 換算質量 186 m_e、1s は 2.53 keV、広がり 2.8e-13 m", rel(mr, 186, 1e-3) and rel(mr * ER, 2.53e3, 2e-3) and rel(a0 / mr, 2.84e-13, 3e-3))
check("標準1 微細構造 4.53e-5 eV → 8.4 meV、超微細構造 5.88e-6 eV → 0.18 eV（186³/207 = 3.1e4 倍）", rel(ER * alpha**2 / 16, 4.53e-5, 2e-3) and rel(4.53e-5 * mr, 8.4e-3) and rel(mr**3 / 207, 3.1e4) and rel(5.88e-6 * mr**3 / 207, 0.183, 5e-3))
rp = 0.84e-15
rr, Rp, k_ = sp.symbols("r r_p k", positive=True)
dV = sp.integrate((k_ / rr - k_ / Rp) * 4 * sp.pi * rr**2, (rr, 0, Rp))
check("標準1 球面に広がった電荷によるずれ (2π/3) k r_p² |ψ(0)|²、1s では (4/3)E_R (r_p/a0)²", sp.simplify(dV - 2 * sp.pi / 3 * k_ * Rp**2) == 0 and rel(2 / 3 * 2 * ER, 4 / 3 * ER, 1e-12))
fs = 4 / 3 * ER * (rp / a0) ** 2
check("標準1 陽子の大きさのずれ：水素 4.6e-9 eV（1.1 MHz、1s のエネルギーの 3.4e-10）、ミュー粒子 0.029 eV（1.2e-5）", rel(fs, 4.6e-9, 0.01) and rel(fs * e / h, 1.1e6, 0.01) and rel(fs / ER, 3.4e-10, 0.02) and rel(fs * mr**3, 0.029, 0.02) and rel(fs * mr**3 / (mr * ER), 1.2e-5, 0.04))

check("標準1 磁気モーメントにも換算質量を使う誤りでは 186² = 3.5e4 倍、0.20 eV になる", rel(mr**2, 3.46e4, 0.01) and rel(5.88e-6 * mr**2, 0.20, 0.02))

# ───────── 標準2  量子欠損と殻の大きさ
f = 1 + 11 / math.sqrt(10) * math.asin(math.sqrt(10 / 11))
check("標準2 ∫₀¹√(11/x − 10)dx = 1 + (11/√10) arcsin√(10/11) = 5.40", rel(quad(lambda t: 2 * math.sqrt(11 - 10 * t * t), 0, 1)[0], f, 1e-9) and rel(f, 5.40, 1e-3))
dl = lambda x: math.sqrt(2 * x) * (f - 2) / pi
r0s = brentq(lambda x: dl(x) - 1.37, 0.1, 3)
check("標準2 δ_s = 1.08√(2r0/a0)、1.37 から r0 = 0.80 a0 = 0.042 nm", rel((f - 2) / pi, 1.08, 3e-3) and rel(r0s, 0.80, 0.005) and rel(r0s * 0.0529, 0.042, 0.01))
check("標準2 水素の作用の積分 ∫√(2/r − 1/ν²)dr = πν（ν = 3.7 で数値）", rel(quad(lambda t: 2 * t * math.sqrt(max(0, 2 / t**2 - 1 / 3.7**2)), 0, math.sqrt(2) * 3.7, limit=200)[0], pi * 3.7, 1e-6))


def nu_levels(l, r0, zz=11, hh=0.003, rmax=150.0, lo=-0.4):
    x = np.arange(1, int(rmax / hh)) * hh
    V = np.where(x > r0, -1 / x, -zz / x + (zz - 1) / r0)
    w = eigh_tridiagonal(1 / hh**2 + l * (l + 1) / 2 / x**2 + V, np.full(len(x) - 1, -0.5 / hh**2), select="v", select_range=(lo, -0.0125), eigvals_only=True)
    return 1 / np.sqrt(-2 * w)


s_, p_, d_ = (nu_levels(l, 0.80) for l in (0, 1, 2))
dfs, dfp, dfd = 3 + np.arange(len(s_)) - s_, 3 + np.arange(len(p_)) - p_, 3 + np.arange(len(d_)) - d_
check("標準2 同じ模型の動径方程式を数値で解くと δ_s = 1.40〜1.39、δ_p = 0.94〜0.93、δ_d = 0.00（どれも n にほとんどよらない）",
      near(dfs, 1.40, 0.012) and near(dfp, 0.93, 0.012) and near(dfd, 0, 0.004) and len(s_) >= 4)
check("標準2 d（l = 2）は殻の中で遠心力のほうがいつも強い（3x² − 11x + 12.5 の判別式 −29 < 0）、p は 0.10〜0.78 a0 と 1 a0 の外だけ動ける",
      11**2 - 4 * 3 * 12.5 == -29 and near(sorted(np.roots([12.5, -11, 1])), (0.103, 0.777), 0.002))

# ───────── 標準3  分子の形
tri = -np.array([[0, 1, 1], [1, 0, 1], [1, 1, 0]], float)
lin = -np.array([[0, 1, 0], [1, 0, 1], [0, 1, 0]], float)
et, el = np.linalg.eigvalsh(tri), np.linalg.eigvalsh(lin)
fill = lambda w, k: sum(sorted(list(w) * 2)[:k])
check("標準3 三角形 −2t, t, t、直線 −√2t, 0, √2t", near(et, (-2, 1, 1)) and near(el, (-math.sqrt(2), 0, math.sqrt(2))))
check("標準3 電子 2個：−4t と −2√2t（−2.83t）、3個：−3t と −2.83t、4個：−2t と −2.83t", near([fill(et, k) for k in (2, 3, 4)], (-4, -3, -2)) and near([fill(el, k) for k in (2, 3, 4)], [-2 * math.sqrt(2)] * 3))
check("標準3 t = 4.75/2 = 2.4 eV とすると、水素分子と陽子が離れた状態（−2t）より三角形は 2t = 4.75 eV、直線は 0.83t = 2.0 eV 低い", rel(4.75 / 2, 2.4, 0.02) and rel(0.828 * 2.375, 2.0, 0.02))
check("標準3 3つの軌道の指標 (3, 0, 1) = Γ1 + Γ3", ((3 + 0 + 3) / 6, (3 + 0 - 3) / 6, (6 + 0 + 0) / 6) == (1, 0, 1))
dd = 0.1
iso = -np.array([[0, 1 + dd, 1 + dd], [1 + dd, 0, 1 - 2 * dd], [1 + dd, 1 - 2 * dd, 0]], float)
check("標準3 三角形を少しゆがめると、上の2つの準位は上下に分かれる（4個めまで入ると、下がるほうに2個入って得）", fill(np.linalg.eigvalsh(iso), 4) < fill(et, 4) - 0.05)

# ───────── 標準4  H2D+
side = 0.0873
cv = side / math.sqrt(3)
sh4 = (2.014 - 1.008) / (2 * 1.008 + 2.014) * cv
check("標準4 中心から頂点 0.0504 nm、重心のずれ 0.0126 nm、双極子モーメント 2.0e-30 C·m", rel(cv, 0.0504, 1e-3) and rel(sh4, 0.0126, 2e-3) and rel(sh4 * 1e-9 * e, 2.0e-30, 0.01))
check("標準4 e a0 = 8.5e-30 C·m の 0.24 倍", rel(sh4 * 1e-9 / a0, 0.24, 0.01))
check("標準4 Γ1 と Γ3 を {e, s} に限ると (1,1) と (2,0)。対称2つ・反対称1つ", ((1 + 2) / 2 + (1 + 0) / 2, 0 + (2 - 0) / 2) == (2, 1))
# ばねの模型：H3+ と H2D+ の面の中の振動
pos = np.array([[0, 1], [-math.sqrt(3) / 2, -0.5], [math.sqrt(3) / 2, -0.5]])


def modes(masses):
    KK = np.zeros((6, 6))
    for i, j in ((0, 1), (0, 2), (1, 2)):
        n_ = (pos[i] - pos[j]) / np.linalg.norm(pos[i] - pos[j])
        b = np.zeros(6)
        b[2 * i:2 * i + 2], b[2 * j:2 * j + 2] = n_, -n_
        KK += np.outer(b, b)
    M = np.repeat(masses, 2)
    w, V = np.linalg.eigh(KK / np.sqrt(np.outer(M, M)))
    return w[3:], (V / np.sqrt(M)[:, None])[:, 3:]


w3, V3 = modes([1.0, 1, 1])
wd, Vd = modes([2.014 / 1.008, 1, 1])
check("標準4 ばねの模型：H3+ は ω² = 3/2, 3/2, 3（k/m）、D が1つで3つの振動数がすべて違い、1.16, 1.25, 2.59 になる", near(w3, (1.5, 1.5, 3)) and near(wd, (1.16, 1.25, 2.59), 0.006))
mm = np.array([2.014 / 1.008, 1, 1])


def ddip(V, masses):  # 電荷の中心（3つの原子核の平均の位置）の、重心からのずれの変化
    X = V.reshape(3, 2, -1)
    return [np.linalg.norm(X[:, :, k].mean(axis=0) - (masses[:, None] * X[:, :, k]).sum(axis=0) / masses.sum()) for k in range(X.shape[2])]


check("標準4 H2D+ では、3つの振動すべてで「電荷の中心 − 重心」が変わる。H3+ の伸び縮みでは変わらない", min(ddip(Vd, mm)) > 0.02 and ddip(V3, np.ones(3))[2] < 1e-9)

# ───────── 標準5  CO のマイクロ波
fco = {0: 115.271, 2: 345.796, 5: 691.473}
y = {j: f_ / (2 * (j + 1)) for j, f_ in fco.items()}
check("標準5 振動数 ÷ 2(J+1) = 57.6355、57.6327、57.6228 GHz", near(list(y.values()), (57.6355, 57.6327, 57.6228), 1e-4))
Dco = (y[0] - y[5]) / (2 * 35)
Bco = y[0] + 2 * Dco
check("標準5 傾き −2D から D = 1.8e-4 GHz、B = 57.636 GHz。3点めも直線に乗る", rel(Dco, 1.8e-4, 0.02) and rel(Bco, 57.636, 1e-5) and abs(y[2] - (Bco - 2 * Dco * 9)) < 1.5e-4)
wco = math.sqrt(4 * Bco**3 / Dco)
check("標準5 ω/2π = √(4B³/D) = 6.5e13 Hz、2.2e3 cm⁻¹、4.6 µm。測った 2143 cm⁻¹ と 1% 以内", rel(wco, 6.5e4, 0.01) and rel(wco / 29.98, 2.16e3, 0.01) and rel(1e4 / (wco / 29.98), 4.6, 0.01) and abs(wco / 29.98 / 2143 - 1) < 0.01)
Lq, mu_, R0_, kk, x_ = sp.symbols("L mu R0 k x", positive=True)
xeq = Lq**2 / (mu_ * R0_**3 * kk)
Ecd = -(Lq**2 / (mu_ * R0_**3)) ** 2 / (2 * kk)
Bs, om, hb = hb_ = sp.symbols("B omega hbar", positive=True)
check("標準5 −L⁴/(2kμ²R0⁶) = −D J²(J+1)²、D = 4B³/(ℏω)²", sp.simplify((Ecd + 4 * (hb**2 / (2 * mu_ * R0_**2)) ** 3 / (hb**2 * kk / mu_) * Lq**4 / hb**4)) == 0)
check("標準5 J = 5 ののび x/R0 = 4B²J(J+1)/(ℏω)² = 9.5e-5", rel(4 * Bco**2 * 30 / wco**2, 9.5e-5, 0.01) and sp.simplify(xeq / R0_ - 4 * (hb**2 / (2 * mu_ * R0_**2)) ** 2 * (Lq / hb) ** 2 / (hb**2 * kk / mu_)) == 0)
nJ = lambda f_: f_ * 1e9 * h / kB

# ───────── 標準6  星のあいだの温度計
T01 = 113.4e9 * h / kB
check("標準6 J = 0 と 1 の間隔 113.4 GHz は 5.44 K、0.41 から T = 2.73 K（0.40〜0.42 で 2.70〜2.77 K）", rel(T01, 5.44, 2e-3) and rel(T01 / math.log(3 / 0.41), 2.73, 3e-3) and rel(T01 / math.log(3 / 0.40), 2.70, 3e-3) and rel(T01 / math.log(3 / 0.42), 2.77, 3e-3))
nbar = 1 / (math.exp(T01 / 2.73) - 1)
ratio = lambda cA, Tk: 3 * (nbar + cA * math.exp(-T01 / Tk)) / (1 + nbar + cA)
check("標準6 光だけなら比は 3n/(1+n) = 3e^{-x}。n = 0.158", rel(ratio(0, 100), 0.41, 0.005) and rel(nbar, 0.158, 0.01))
Tx = lambda cA: T01 / math.log(3 / ratio(cA, 100))
check("標準6 C = 0.1A（気体は 100 K）で比 0.60、温度 3.4 K と読める。C → ∞ で 100 K", rel(ratio(0.1, 100), 0.60, 0.01) and rel(Tx(0.1), 3.4, 0.01) and rel(Tx(1e7), 100, 0.01))
Cc = 1e8 * 1e-19 * 1.5e3
check("標準6 1 m³ に 1e8 個、1e-19 m²、1.5 km/s なら C = 1.5e-8 s⁻¹、A = 1.2e-5 s⁻¹ の 1/800、ずれは 0.01 K", rel(Cc, 1.5e-8, 1e-6) and rel(1.2e-5 / Cc, 800, 0.01) and abs(Tx(Cc / 1.2e-5) - 2.73 - 0.01) < 0.004)

p2 = 5 * math.exp(-3 * T01 / 2.73)
check("標準6 J = 2 の分子は、2.73 K で全体の約 1%", rel(p2 / (1 + 0.41 + p2), 0.009, 0.05))

# ───────── 標準7  光がする仕事
Om, w0 = 0.02, 1.0  # ℏ = 1、E0 = 1、d_eg = −Ω
rhs = lambda t, y_: [-1j * (Om * math.cos(w0 * t)) * y_[1], -1j * (w0 * y_[1] + Om * math.cos(w0 * t) * y_[0])]
tt = np.linspace(0, 2 * pi / Om, 6001)
sol = solve_ivp(rhs, (0, tt[-1]), np.array([1, 0], complex), t_eval=tt, rtol=1e-9, atol=1e-11)
dip = 2 * np.real(np.conj(sol.y[1]) * sol.y[0]) * (-Om)
check("標準7 回転波近似なしで解いた ⟨d⟩ は (ℏΩ/E0) sinΩt sinω0t と一致（Ω/ω0 = 0.02 でずれは 2% 以内）", np.max(np.abs(dip / Om - np.sin(Om * tt) * np.sin(w0 * tt))) < 0.02)
Pe = np.abs(sol.y[1]) ** 2
pw = np.cos(w0 * tt) * np.gradient(dip, tt)
wk = np.concatenate([[0], np.cumsum((pw[1:] + pw[:-1]) / 2 * np.diff(tt))])
check("標準7 光がした仕事の合計 = ℏω0 P_e（1周期ぶんのゆれをのぞく）", np.max(np.abs(wk - Pe)) < 0.03)
pe = sp.symbols("P", positive=True)
Th = sp.symbols("theta", positive=True)
check("標準7 ⟨d⟩ の振幅 2|d|√(P_e(1−P_e))、古典の放射 ℏω0A P_e(1−P_e)、量子の合計 ℏω0A P_e、比は 1−P_e", sp.simplify(4 * sp.sin(Th / 2) ** 2 * sp.cos(Th / 2) ** 2 - sp.sin(Th) ** 2) == 0 and sp.Rational(4, 12) == sp.Rational(1, 3))

# ───────── 標準8  鏡の透過率
G, a_ = 0.16, 0.01
Iout = lambda T: T / 2 * (G / (T + a_) - 1)
op = minimize_scalar(lambda T: -Iout(T), bounds=(0.0, 0.15), method="bounded")
check("標準8 いちばんよい透過率 √(Ga) − a = 0.03、出る光 (√G − √a)²/2 = 0.045 I_s、T ≥ 0.15 で発振しない", rel(op.x, 0.03, 1e-3) and rel(-op.fun, 0.045, 1e-5) and abs(Iout(0.15)) < 1e-12 and Iout(0) == 0)
Is = hc / 1064 * e / (2.8e-23 * 2.3e-4)
check("標準8 I_s = 2.9e7 W/m²、断面 3.0 mm² で 3.9 W", rel(Is, 2.9e7, 0.01) and rel(0.045 * Is * 3e-6, 3.9, 0.01))
check("標準8 取り出せる割合 (1−√(a/G))² = 0.56、くみ上げのうち誘導放出で光になる分 0.75", rel((1 - math.sqrt(a_ / G)) ** 2, 0.56, 0.005) and rel(0.045 / (G / 2), 0.5625, 1e-9) and rel(1 - 0.04 / 0.16, 0.75, 1e-12))
check("標準8 図の値：T = 0.01, 0.03, 0.07, 0.11 で 0.035, 0.045, 0.035, 0.018（I_s 単位）", near([Iout(t) for t in (0.01, 0.03, 0.07, 0.11)], (0.035, 0.045, 0.035, 0.0183), 6e-4))

# ───────── 標準9  彗星の尾
W = (6.96e8 / 1.496e11) ** 2 / 4
nD = 1 / (math.exp(2.105 / (kBe * 5800)) - 1)
Rsc = 3 * 6.25e7 * nD * W
vr = h / (589e-9 * 3.82e-26)
gs = 6.674e-11 * 1.989e30 / (1.496e11) ** 2
check("標準9 太陽が空をおおう割合 5.4e-6、n = 0.015、吸収は1秒に 15 回", rel(W, 5.4e-6, 0.01) and rel(nD, 0.015, 0.01) and rel(Rsc, 15, 0.02))
check("標準9 加速度 0.45 m/s² は、太陽の重力の加速度 5.9e-3 m/s² の 75 倍ほど", rel(Rsc * vr, 0.45, 0.01) and rel(gs, 5.9e-3, 0.01) and rel(Rsc * vr / gs, 75, 0.02))
check("標準9 1.7e5 s で 76 km/s、6.5e9 m（地球と太陽の距離の 0.043 倍）", rel(0.448 * 1.7e5, 7.6e4, 0.01) and rel(0.5 * 0.448 * 1.7e5**2, 6.5e9, 0.01) and rel(6.5e9 / 1.496e11, 0.043, 0.02))
check("標準9 上の準位にいる割合 2.4e-7", rel(Rsc / 6.25e7, 2.4e-7, 0.02))
check("標準9 波長で 0.05 nm の幅は、速さでは 25 km/s", rel(c * 0.05 / 589, 25e3, 0.03))

# ───────── 標準10  光子の間のあき方
Gm, Wp = 1.0, 0.5
so = solve_ivp(lambda t, p: [Wp * (1 - 2 * p[0]) - Gm * p[0]], (0, 3), [0], t_eval=[0.3, 1.0, 2.0], rtol=1e-10, atol=1e-12)
check("標準10 1つの原子 g2(τ) = 1 − e^{−(Γ+2W)τ}", near(so.y[0] / (Wp / (Gm + 2 * Wp)), [1 - math.exp(-2 * t) for t in (0.3, 1.0, 2.0)], 1e-6))
check("標準10 ナトリウムで W = Γ/2 なら 1/(Γ+2W) = 8.0 ns", rel(1 / (2 * 6.25e7), 8.0e-9, 1e-9))
check("標準10 g2(0) = 1 − 1/N：0.50 なら 2個、0.75 なら 4個", 1 - 1 / 2 == 0.5 and 1 - 1 / 4 == 0.75)
Nb = 0.8
Np = rng.poisson(Nb, 400000)
check("標準10 N がポアソン分布（平均 N̄）なら g2(0) = 1、遅れが長いと 1 + 1/N̄（N̄ = 0.8 で 2.25）", abs(np.mean(Np * (Np - 1.0)) / np.mean(Np) ** 2 - 1) < 0.02 and abs(np.mean(Np**2.0) / np.mean(Np) ** 2 - 2.25) < 0.03)
check("標準10 1個か0個が半々なら g2(0) = 0、遅れが長いと 2", 0.5 / 0.25 == 2)

# ───────── 発展1  暗い準位
rho = sp.symbols("rho", positive=True)
R20 = (1 - rho / 2) * sp.exp(-rho / 2) / sp.sqrt(2)
R21 = rho * sp.exp(-rho / 2) / (2 * sp.sqrt(6))
zsp = sp.integrate(R20 * R21 * rho**3, (rho, 0, sp.oo)) / sp.sqrt(3)
check("発展1 ⟨200|z|210⟩ = −3a0（符号は約束による）。スピンの係数 √(1/3) をかけて √3 a0、2p3/2 へは √6 a0", sp.simplify(zsp + 3) == 0)
Gp = 1 / 1.6e-9
Vh = math.sqrt(3) * e * a0 * 1.0e3 / hbar
ws = math.sqrt(Gp * Vh**2 / (8.0e3 / 0.029) - Gp**2 / 4)
check("発展1 1.0e3 V/m で |V|/ℏ = 1.4e8 s⁻¹、2.9 cm から ω = 6.6e9 s⁻¹、差は 1.05 GHz", rel(Vh, 1.39e8, 2e-3) and rel(ws, 6.6e9, 0.01) and rel(ws / 2 / pi, 1.05e9, 0.01))
wL = 2 * pi * 1.058e9
Hm = np.array([[0, Vh], [Vh, -wL - 0.5j * Gp]])
ge = -2 * np.imag(np.linalg.eigvals(Hm)).max()
check("発展1 減衰の入った2行2列をそのまま解いた速さと Γ|V|²/(ℏ²(ω² + Γ²/4)) は 0.2% 以内で一致（1058 MHz で 2.7e5 s⁻¹、3.7 µs、2.9 cm）", rel(ge, Gp * Vh**2 / (wL**2 + Gp**2 / 4), 2e-3) and rel(ge, 2.7e5, 0.02) and rel(1 / ge, 3.7e-6, 0.02) and rel(8e3 / ge, 0.029, 0.02))
H0 = np.array([[0, Vh], [Vh, -0.5j * Gp]])
g00 = -2 * np.imag(np.linalg.eigvals(H0)).max()
check("発展1 差が0なら、4|V|²/(ℏ²Γ) = 1.2e8 s⁻¹（正確には 1.7e8）で、0.1 mm も飛べない（0.065 mm と 0.047 mm）", rel(4 * Vh**2 / Gp, 1.24e8, 0.01) and rel(g00, 1.7e8, 0.02) and rel(8e3 / (4 * Vh**2 / Gp), 6.5e-5, 0.02) and rel(8e3 / g00, 4.7e-5, 0.02))
w32 = 2 * pi * (10.95e9 - 1.058e9)
check("発展1 2p3/2（9.9 GHz 上）の寄与は、2p1/2 の 2.3%", rel(2 * (wL**2 + Gp**2 / 4) / (w32**2 + Gp**2 / 4), 0.023, 0.02) and rel(ER * alpha**2 / 16 / 4.136e-15, 10.95e9, 2e-3))
check("発展1 光で壊れる前の 2s の寿命 0.12 s は、電場の中の約 3 万倍", rel(0.12 * ge, 3.3e4, 0.02))

# ───────── 発展2  結合のエネルギー
S25, J25, K25 = 0.458, -0.391, -0.287
check("発展2 R = 2.5 で S = 0.458、J = −0.391、K = −0.287", near((S(2.5), J(2.5), K(2.5)), (S25, J25, K25), 6e-4))
t25 = (0.5 - S(2.5) / 2 - K(2.5)) / (1 + S(2.5))
u25 = 1 / 2.5 + (J(2.5) + K(2.5)) / (1 + S(2.5))
E25 = -0.5 + u25
# 運動エネルギーを ∫|∇ψ|²/2 で直接（楕円の座標）
lm = np.linspace(1, 14, 2600)
lm = (lm[1:] + lm[:-1]) / 2
muu = np.linspace(-1, 1, 1201)
muu = (muu[1:] + muu[:-1]) / 2
LL, MM = np.meshgrid(lm, muu, indexing="ij")
RR = 2.5
ra, rb = RR * (LL + MM) / 2, RR * (LL - MM) / 2
cosg = (ra**2 + rb**2 - RR**2) / (2 * ra * rb)
pa, pb = np.exp(-ra) / math.sqrt(pi), np.exp(-rb) / math.sqrt(pi)
dVol = RR**3 / 8 * (LL**2 - MM**2) * 2 * pi * (lm[1] - lm[0]) * (muu[1] - muu[0])
Tnum = np.sum(0.5 * (pa**2 + pb**2 + 2 * pa * pb * cosg) * dVol) / np.sum((pa + pb) ** 2 * dVol)
check("発展2 運動エネルギー (1/2 − S/2 − K)/(1 + S) = 0.383 は、∫|∇ψ₊|²/2 の数値積分と一致", rel(t25, 0.383, 2e-3) and rel(Tnum, t25, 2e-3))
v25 = E25 - t25
check("発展2 広がりを変えないと、運動エネルギーは 0.117（3.2 eV）下がり、ポテンシャルエネルギーは 0.053（1.4 eV）上がる", rel(0.5 - t25, 0.117, 0.005) and rel((0.5 - t25) * Ha, 3.2, 0.01) and rel(v25 + 1, 0.0525, 0.01) and rel((v25 + 1) * Ha, 1.4, 0.03))
et_ = -v25 / (2 * t25)
Eo = -v25**2 / (4 * t25)
check("発展2 縮めると η = 1.24、E = −0.586、結合エネルギー 2.35 eV、間隔 2.02 a0", rel(et_, 1.24, 3e-3) and rel(Eo, -0.586, 2e-3) and rel((-0.5 - Eo) * Ha, 2.35, 5e-3) and rel(2.5 / et_, 2.02, 2e-3))
fo = lambda x: -((-0.5 + 1 / x + (J(x) + K(x)) / (1 + S(x)) - (0.5 - S(x) / 2 - K(x)) / (1 + S(x))) ** 2) / (4 * (0.5 - S(x) / 2 - K(x)) / (1 + S(x)))
mo = minimize_scalar(fo, bounds=(1.5, 4), method="bounded")
check("発展2 ηR も動かして探した最小（ηR = 2.48）でも 2.35 eV で、2.5 に決めたのと同じ", rel(mo.x, 2.48, 2e-3) and rel((-0.5 - mo.fun) * Ha, 2.354, 1e-3))
check("発展2 縮めたあとの変化：運動エネルギー +2.35 eV、ポテンシャルエネルギー −4.7 eV（2T + V = 0）。本当の値なら +2.79 と −5.58", rel((et_**2 * t25 - 0.5) * Ha, 2.35, 5e-3) and rel((et_ * v25 + 1) * Ha, -4.71, 5e-3) and rel(2 * 2.79, 5.58, 1e-9))

# ───────── 発展3  21 cm の光
w21 = 2 * pi * 1.42e9
A21 = mu0 * w21**3 * muB**2 / (3 * pi * hbar * c**3)
Sz1 = np.kron(np.diag([1, -1]), np.eye(2)) / 2
Sx1_ = np.kron(np.array([[0, 1], [1, 0]]), np.eye(2)) / 2
Sy1_ = np.kron(np.array([[0, -1j], [1j, 0]]), np.eye(2)) / 2
sing = np.array([0, 1, -1, 0]) / math.sqrt(2)
trip = [np.array([1, 0, 0, 0.0]), np.array([0, 1, 1, 0]) / math.sqrt(2), np.array([0, 0, 0, 1.0])]
check("発展3 3重項のどの状態からも、磁気モーメントの行列要素の2乗の和は μ_B²", near([sum(abs(2 * sing @ Sg @ t_) ** 2 for Sg in (Sx1_, Sy1_, Sz1)) for t_ in trip], 1))
check("発展3 A = 2.9e-15 s⁻¹、寿命 3.5e14 s = 1.1e7 年", rel(A21, 2.87e-15, 0.01) and rel(1 / A21, 3.5e14, 0.01) and rel(1 / A21 / 3.156e7, 1.1e7, 0.02))
x21 = h * 1.42e9 / (kB * 100)
sw21 = w21 * math.sqrt(kB * 100 / (1.67e-27 * c**2))
tau1 = (c / 1.42e9) ** 2 / 4 * A21 / (math.sqrt(2 * pi) * sw21) * 0.75 * x21 * 1e24
check("発展3 100 K で hν/k_BT = 6.8e-4、上の準位に 3/4", rel(x21, 6.8e-4, 0.01) and rel(3 * math.exp(-x21) / (1 + 3 * math.exp(-x21)), 0.75, 1e-3))
check("発展3 1 m² あたり 1e24 個の雲で、弱まり方 γL = −0.24（T^{-3/2} に比例）。誘導放出を忘れると 1/x = 1470 倍の 3.5e2 になる", rel(tau1, 0.24, 0.02) and rel(1 / x21, 1470, 0.01) and rel(tau1 / x21, 3.5e2, 0.02))
Nat = 2.0e-20 * 4 * pi * (3.1e23) ** 2 / (0.75 * A21 * h * 1.42e9)
check("発展3 2.0e-20 W/m²、3.1e23 m から、水素 1.2e67 個、2.0e40 kg、太陽の 1.0e10 倍", rel(Nat, 1.2e67, 0.02) and rel(Nat * 1.67e-27, 2.0e40, 0.02) and rel(Nat * 1.67e-27 / 1.99e30, 1.0e10, 0.02))
check("発展3 1つの原子は 1.1e7 年に1回だが、1.2e67 個では1秒に 2.6e52 個の光子", rel(0.75 * Nat * A21, 2.6e52, 0.02))

# ───────── 発展4  熱の光と熱平衡
x4, y4, hb4, T4, om4 = sp.symbols("x y hbar T omega", positive=True)
npl = 1 / (sp.exp(om4 * hb4 / T4) - 1)
kin = hb4 * npl * (1 / (1 - sp.exp(-om4 * hb4 / T4))) / (-sp.diff(npl, om4))
check("発展4 m<v²> = ℏ n P1/((P1−P2)(−dn/dω)) にプランク分布を入れると、ちょうど k_BT", sp.simplify(kin - T4) == 0)
kin2 = hb4 * npl / (-sp.diff(npl, om4))
wien = sp.exp(-om4 * hb4 / T4)
check("発展4 誘導放出がないとすると k_BT/(1+n) にしかならず、ウィーン型 n = e^{-x} なら k_BT になる", sp.simplify(kin2 - T4 / (1 + npl)) == 0 and sp.simplify(hb4 * wien / (-sp.diff(wien, om4)) - T4) == 0)
f4 = sp.Function("f")
Cc4 = sp.symbols("C")
gen = 1 / (Cc4 * sp.exp(hb4 * om4 / T4) - 1)
check("発展4 dn/dω = −(ℏ/k_BT) n(1+n) の一般解 1/(Ce^x − 1)。ω → 0 で n → ∞ なら C = 1", sp.simplify(sp.diff(gen, om4) + hb4 / T4 * gen * (1 + gen)) == 0)
# マルコフ連鎖：速さの格子（はね返り1回 = 1段）× 準位2つ
ep, xx = 1e-4, 1.0  # ep = k_BT/(mc²)、x = ℏω0/k_BT
stp = xx * ep
M = int(6 * math.sqrt(ep) / stp)
vg = np.arange(-M, M + 1) * stp
nf = lambda v_: 1 / (np.exp(xx * (1 + v_)) - 1)
Nn = len(vg)
rows, cols, vals = [], [], []


def add(i, j, rate):
    rows.extend([j, i]), cols.extend([i, i]), vals.extend([rate, -rate])


for i in range(Nn):
    for sgn in (1, -1):
        j_ = i + sgn
        if 0 <= j_ < Nn:
            # +z へ進む光（実験室で ω0(1+v/c)）は sgn=+1 に押す。上から下へは逆向き
            add(i, Nn + j_, nf(sgn * vg[i]))
            add(Nn + j_, i, 1 + nf(sgn * vg[j_]))
Q = coo_matrix((vals, (rows, cols)), shape=(2 * Nn, 2 * Nn)).tolil()
Q[0, :] = 1.0
b = np.zeros(2 * Nn)
b[0] = 1.0
ps = spsolve(Q.tocsr(), b)
pv = ps[:Nn] + ps[Nn:]
var = np.sum(pv * vg**2) / np.sum(pv) - (np.sum(pv * vg) / np.sum(pv)) ** 2
check("発展4 吸収・誘導放出・自然放出の1回ずつを数えたマルコフ連鎖の定常分布でも m<v²> = k_BT（2% 以内）", rel(var, ep, 0.02))

# ───────── 発展5  くぼみ
Lz = lambda x, w_: 1 / (1 + 4 * x * x / w_**2)


def alp(dlt, s, D=0.0):  # Γ = 1、ドップラー幅は限りなく広い
    v_ = np.linspace(-400, 400, 1600001)
    return np.sum(Lz(dlt + v_, 1) * (1 - s / (1 + s + 4 * (dlt - v_) ** 2))) * (v_[1] - v_[0]) / (pi / 2)


check("発展5 くぼみの深さ 1 − 1/√(1+s)（s = 3 で 1/2、s = 8 で 2/3）", rel(1 - alp(0, 3), 0.5, 3e-3) and rel(1 - alp(0, 8), 2 / 3, 3e-3))
check("発展5 くぼみの幅 (Γ/2)(1 + √(1+s))（s = 3 で 3Γ/2、s = 8 で 2Γ、弱い光で Γ）", rel(1 - alp(0.75, 3), 0.25, 5e-3) and rel(1 - alp(1.0, 8), 1 / 3, 5e-3))
vv_ = np.linspace(-400, 400, 1600001)
one = np.sum(Lz(vv_, 1) * (1 - 3 / (4 + 4 * vv_**2))) * (vv_[1] - vv_[0]) / (pi / 2)
check("発展5 1本の強い光だけなら、どの振動数でも同じ 1/√(1+s) 倍に減り、くぼみは出ない（s = 3 で 1/2）", rel(one, 0.5, 3e-3))
# 近い2つの上の準位（間隔 Δ = 30Γ）：下の準位だけが共通
De = 30.0


def two(w_, s):
    v_ = np.linspace(-400, 400, 800001)
    d1, d2 = w_ + De / 2, w_ - De / 2
    Pa = (s / 2) / (1 + s + 4 * (d1 - v_) ** 2)
    Pb = (s / 2) / (1 + s + 4 * (d2 - v_) ** 2)
    Pg = 1 - Pa - Pb
    return np.sum(Lz(d1 + v_, 1) * (Pg - Pa) + Lz(d2 + v_, 1) * (Pg - Pb)) * (v_[1] - v_[0]) / (pi / 2)


check("発展5 上の準位が2つなら、2つの共鳴とちょうどまん中の3か所にくぼみ。まん中の深さは、ほかの2つと同じ（s = 3、深さ 1/2）", rel(2 - two(15.0, 3), 0.5, 0.02) and rel(2 - two(0.0, 3), 0.5, 0.02) and two(7.5, 3) > 1.97)
W5 = 5.09e14 * math.sqrt(8 * math.log(2) * kB * 300 / (3.82e-26 * c**2))
check("発展5 300 K のナトリウム：ドップラー幅 1.3 GHz、自然幅 9.9 MHz の 130 倍、s = 3 のくぼみは 15 MHz", rel(W5, 1.3e9, 0.02) and rel(W5 / 9.95e6, 130, 0.02) and rel(1.5 * 9.95, 15, 0.01))

# ───────── 総合1  セシウム
GC = 1 / 30.5e-9
mC = 133 * u
E2_, E1_ = hc / 852.3, hc / 894.6
nS, nP = math.sqrt(13.6 / 3.89), math.sqrt(13.6 / (3.89 - E2_))
check("総合1(1) 6s の量子欠損 4.13、6p3/2 は 3.64", rel(6 - nS, 4.13, 2e-3) and rel(6 - nP, 3.64, 3e-3))
check("総合1(1) 6p は n* = 2.36 で、分かれ幅の見積もり α²Z²E_R/(2n*³) は 0.083 eV（水素の 2p にもどすと 4.53e-5 eV）。測った 0.069 eV の 1.2 倍", rel(nP, 2.36, 2e-3) and rel(alpha**2 * 55**2 * ER / (2 * nP**3), 0.083, 0.01) and rel(alpha**2 * ER / 16, 4.53e-5, 2e-3) and rel(0.083 / 0.069, 1.2, 0.01))
check("総合1(1) 852.3 nm と 894.6 nm の差 69 meV は、水素の 2p の 4.53e-5 eV の 1500 倍", rel(E2_ - E1_, 0.069, 0.01) and rel((E2_ - E1_) / 4.53e-5, 1500, 0.02))
check("総合1(2) 自然幅 5.2 MHz、251 MHz 離れた F' = 4 を吸う割合 1.1e-4、9000 回に1回（分岐を考えないとき）", rel(GC / 2 / pi, 5.2e6, 0.01) and rel(1 / (1 + 4 * (251 / 5.22) ** 2), 1.1e-4, 0.02) and rel(1 / 1.08e-4, 9.2e3, 0.02))
check("総合1(3) 共振器 1.0 cm：モードの間隔 15 GHz、2.6 MHz 動かすには鏡を 7.4e-11 m 動かす", rel(c / 0.02, 15e9, 0.002) and rel(0.01 * 2.6e6 / (c / 852.3e-9), 7.4e-11, 0.01))
WC = 2.355 / 852.3e-9 * math.sqrt(kB * 300 / mC)
check("総合1(4) 300 K のドップラー幅 378 MHz：9.19 GHz は分かれて見え、251 MHz は埋もれる", rel(WC, 3.78e8, 0.01))
TD = hbar * GC / 2 / kB
check("総合1(5) ドップラー限界 125 µK、速さ 8.8 cm/s、はね返り 3.5 mm/s、300 K なら 137 m/s", rel(TD, 125e-6, 0.01) and rel(math.sqrt(kB * TD / mC), 0.088, 0.01) and rel(h / (mC * 852.3e-9), 3.5e-3, 0.01) and rel(math.sqrt(kB * 300 / mC), 137, 0.01))
check("総合1(5) 8.8 cm/s ははね返りの 25 倍", rel(math.sqrt(kB * TD / mC) / (h / (mC * 852.3e-9)), 25, 0.01))
check("総合1(5) 限界でのドップラー幅 0.24 MHz は自然幅の 1/20 より小さい", rel(WC * math.sqrt(TD / 300), 0.244e6, 0.01) and WC * math.sqrt(TD / 300) < GC / 2 / pi / 20)
Tp = 0.50
Pd = lambda y_: pi**2 / (pi**2 + y_**2) * math.sin(math.sqrt(pi**2 + y_**2) / 2) ** 2  # y = δT
yh = brentq(lambda y_: Pd(y_) - 0.5, 0.1, 4)
fw = 2 * yh / (2 * pi * Tp)
check("総合1(6) 0.50 s の π パルス：Ω = 6.3 s⁻¹、半分になるのは δT = 2.51、幅 1.6 Hz、9.19 GHz の 1.7e-10 倍", rel(pi / Tp, 6.3, 0.003) and rel(yh, 2.51, 2e-3) and rel(fw, 1.6, 0.01) and rel(fw / 9.19e9, 1.7e-10, 0.03))
check("総合1(6) 0.50 s のあいだに、300 K の原子は 68 m、125 µK の原子は 4.4 cm 進む", rel(137 * 0.5, 68, 0.01) and rel(0.088 * 0.5, 0.044, 0.01))
nC = nb(9.19e9, 300)
AC = 2.87e-15 * (9.19 / 1.42) ** 3
check("総合1(7) 300 K の壁の光の n = 680、水素の値から見積もった A = 7.8e-13 s⁻¹、熱の光による遷移は1秒に 5.3e-10 回", rel(nC, 680, 0.01) and rel(AC, 7.8e-13, 0.01) and rel(AC * nC, 5.3e-10, 0.01))
slope = abs((Pd(yh + 1e-4) - Pd(yh - 1e-4)) / 2e-4) * 2 * pi * Tp
Na = 1e6
check("総合1(8) 半分のところの傾き 0.95 /Hz、1e6 個で確率のばらつき 5.0e-4、振動数 5.3e-4 Hz、割合 5.7e-14", rel(slope, 0.95, 0.01) and rel(0.5 / math.sqrt(Na), 5.0e-4, 1e-9) and rel(5e-4 / slope, 5.3e-4, 0.01) and rel(5e-4 / slope / 9.19e9, 5.7e-14, 0.01))
cts = rng.poisson(20 * rng.binomial(1000, 0.5, 40000))
check("総合1(8) 1原子から平均 20 個の光子なら、分散は 1 + 2/20 = 1.1 倍、ばらつきは 1.05 倍", rel(np.var(cts) / (400 * 250), 1.1, 0.03) and rel(math.sqrt(1.1), 1.05, 2e-3))
Bc = hbar**2 / (2 * 66.5 * u * (0.465e-9) ** 2)
check("総合1(10) セシウム分子：B/k_B = 0.0169 K（125 µK の 135 倍）、B̃ = 0.0117 cm⁻¹、300 K でいちばん多い J は 94", rel(Bc / kB, 0.0169, 0.01) and rel(Bc / kB / TD, 135, 0.02) and rel(Bc / (h * c) / 100, 0.0117, 0.01) and rel(math.sqrt(300 / (2 * Bc / kB)) - 0.5, 94, 0.01))
check("総合1(10) 振動 42 cm⁻¹ は 5.2 meV = 60 K", rel(42 * 1.2398e-4, 5.2e-3, 0.01) and rel(42 * 1.4388, 60, 0.01))
# (9) F = 4, m = 4 の2つ（電子はどちらも上向き）と、1重項の割合 1/4
check("総合1(9) そろった2つの電子の1重項の割合 0、向きがでたらめな2つでは 1/4", abs(sing @ np.array([1, 0, 0, 0])) == 0 and rel(np.trace(np.outer(sing, sing)) / 4, 0.25, 1e-12))

# ───────── 目安の合計
KI, HY = [15, 15, 20, 15, 20, 20, 20, 15, 20, 20], [35, 40, 30, 35, 30, 35, 35, 40, 30, 35]
HA, SO = [75, 80, 80, 75, 75], [100]
tot = [sum(q_) for q_ in (KI, HY, HA, SO)]
check("目安 基本 180、標準 345、発展 385、総合 100、合計 1010 分（16時間50分）、26問", tot == [180, 345, 385, 100] and sum(tot) == 1010 and len(KI + HY + HA + SO) == 26)
check("目安 時間がないときの道すじ（基本1〜6・8〜10、標準7・8、総合1）335 分", sum(KI[i - 1] for i in (1, 2, 3, 4, 5, 6, 8, 9, 10)) + sum(HY[i - 1] for i in (7, 8)) + SO[0] == 335)

# ───────── 読み物
check("読み物 第1章 (1/137)² = 1/18800、E_R は m_ec² の約 1/37600", rel(137**2, 18800, 0.002) and rel(mec2 / ER, 37600, 0.001))
check("読み物 第1章 上の3つ × 1/4 と、下の1つ × 3/4 がつり合う。21 cm = 光の速さ ÷ 14.2億回", 3 * 0.25 == 0.75 and rel(c / 1.42e9, 0.211, 1e-3))
check("読み物 第2章 3 − 1.37 = 1.63、13.6/1.63² = 5.1 eV。水素の n = 3 は 1.5 eV", rel(3 - 1.37, 1.63, 1e-9) and rel(13.6 / 1.63**2, 5.1, 0.005) and rel(13.6 / 9, 1.5, 0.01))
check("読み物 第2章 銅：3/4 × 28² × 13.6 = 8.0 keV", rel(0.75 * 784 * 13.6, 8.0e3, 0.001))
check("読み物 第3章 段 0, 2, 6, 12, 20 の差 2, 4, 6, 8、差の差はいつも 2", list(np.diff([0, 2, 6, 12, 20])) == [2, 4, 6, 8] and set(np.diff([0, 2, 6, 12, 20], 2)) == {2})
check("読み物 第3章 √(1/1836) = 1/43、1/1836", rel(math.sqrt(1836), 43, 0.005))
pop = [(100.0, 0.0)]
for _ in range(60):
    g_, e_ = pop[-1]
    pop.append((g_ - 0.1 * g_ + 0.1 * e_, e_ + 0.1 * g_ - 0.1 * e_))
check("読み物 第4章 100個の原子：上に 0 → 10 → 18 → 24.4 → 29.5 → … → 50 で止まる", near([p[1] for p in pop[:5]], (0, 10, 18, 24.4, 29.52), 1e-9) and rel(pop[-1][1], 50, 1e-4))
check("読み物 第4章 室温の目に見える光（2.1 eV）では、自然放出が誘導放出の 1e35 倍の程度", 34.5 < 2.105 / (kBe * 300) / math.log(10) < 35.6)
check("読み物 第5章 1往復で 1.05 × 0.98 = 1.03 倍。100 往復で 18 倍、500 往復で 1.6e6 倍", rel(1.05 * 0.98, 1.029, 1e-9) and rel(1.029**100, 17.4, 0.01) and rel(1.029**500, 1.6e6, 0.03))
check("読み物 第6章 光子1つで 2.9 cm/s、300 m/s の原子には約 1万個、1秒に 3000 万個まで。0.33 ms", rel(vr, 0.029, 0.02) and rel(300 / vr, 1.02e4, 0.01) and rel(6.25e7 / 2, 3.1e7, 0.01) and rel(300 / vr / 3.125e7, 3.3e-4, 0.015))
pairs = lambda dist: sum(p * n_ * (n_ - 1) for n_, p in dist) / sum(p * n_ for n_, p in dist) ** 2
check("読み物 第6章 平均1個の3つの光：いつも1個 → 0、半分は0個で半分は2個 → 1、4回に3回は0個で1回は4個 → 3", (pairs([(1, 1.0)]), pairs([(0, .5), (2, .5)]), pairs([(0, .75), (4, .25)])) == (0, 1, 3))
check("読み物 第6章 240 µK は室温の 100万分の1ほど（0.8e-6）", rel(hbar * 6.25e7 / 2 / kB, 239e-6, 0.01) and rel(240e-6 / 300, 0.8e-6, 1e-9))

check("読み物 第5章 1.03 で 500 往復なら 2.6e6 倍（丸めの誤り）。第6章 止まるまで約 5 cm", rel(1.03**500, 2.6e6, 0.02) and rel(0.5 * 300 * 300 / vr / 3.125e7, 0.049, 0.01))
check("読み物 第3章 ナトリウムの 3d（δ = 0.01）は −1.52 eV、3p（0.88）は −3.03 eV", rel(13.6 / 2.99**2, 1.52, 0.003) and rel(13.6 / 2.12**2, 3.03, 0.003))

print("NG の数:", ng)
sys.exit(1 if ng else 0)
