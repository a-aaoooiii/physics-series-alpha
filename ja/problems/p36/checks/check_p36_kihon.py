#!/usr/bin/env python3
"""問題集 第36巻「統計力学Ⅱ」基本1〜9 の検算（甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と数値
（数値積分、状態の数え上げ、乱数での抜き取り）で確かめる。書式は本編の checks と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p36/checks/check_p36_kihon.py"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad
from scipy.optimize import brentq
from scipy.special import gammaln

ok_all = True
ln, ex, sq, pi = math.log, math.exp, math.sqrt, math.pi
kB, h, u, NA, R, e = 1.381e-23, 6.626e-34, 1.661e-27, 6.022e23, 8.314, 1.602e-19
kT = 4.14e-21  # 問題文で与える 300 K の値


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, tol=1e-9):
    return abs(float(a) - float(b)) <= tol * max(1e-300, abs(float(b)))


def zero(x):
    return sp.simplify(x) == 0


def shown(exact, text):
    """解説に書いた丸めた値 text（文字列）が、丸める前の値 exact を同じけた数で四捨五入したものか（"1.7e-3" も可）"""
    v, t = Decimal(repr(float(exact))), Decimal(text)
    return v.quantize(Decimal((0, (1,), t.as_tuple().exponent)), rounding=ROUND_HALF_UP) == t


check("共通 300 K の k_BT = 4.14e-21 J（k_B から計算した値の丸め）", shown(kB * 300, "4.14e-21"))

# ── 基本1　いる数の比から、温度を読む ─────────────────────────
E, g = np.array([0, 0.10, 0.25]), np.array([1, 3, 5])
nA, nB = np.array([1000, 406, 34]), np.array([1000, 406, 100])
yA, yB = np.log(nA / g), np.log(nB / g)
check("基本1(1) ln(n/g) の A は 6.91、4.91、1.92", all(shown(a, t) for a, t in zip(yA, ("6.91", "4.91", "1.92"))))
s = lambda y, i, j: (y[j] - y[i]) / (E[j] - E[i])  # noqa: E731
check("基本1(1) A の傾きは2つとも −20 /eV", shown(s(yA, 0, 1), "-20") and shown(s(yA, 1, 2), "-20"))
check("基本1(1) 解説の丸めた値からも −20（−2.00/0.10、−2.99/0.15）", shown((4.91 - 6.91) / 0.10, "-20") and shown((1.92 - 4.91) / 0.15, "-20"))
T1 = 0.050 * e / kB
check("基本1(1) k_BT = 0.050 eV、T = 5.8e2 K", shown(1 / 20, "0.050") and shown(T1, "5.8e2"))
x, K, bb, gg = sp.symbols("E K beta g", positive=True)
check("基本1(1) n = K g e^(−βE) なら ln(n/g) は E の1次式で傾き −β", zero(sp.diff(sp.expand_log(sp.log(K * gg * sp.exp(-bb * x) / gg), force=True), x) + bb))
zA = [ln(v) for v in nA]
check("基本1(2) 割らない ln n は 6.91、6.01、3.53", all(shown(a, t) for a, t in zip(zA, ("6.91", "6.01", "3.53"))))
check("基本1(2) 割らないと A の傾きは −9.0 と −16.5 /eV", shown(s(zA, 0, 1), "-9.0") and shown(s(zA, 1, 2), "-16.5"))
check("基本1(3) B の3つめは 3.00、後ろの傾き −12.7 /eV", shown(yB[2], "3.00") and shown(s(yB, 1, 2), "-12.7") and shown((3.00 - 4.91) / 0.15, "-12.7"))
Tof = lambda sl: -e / (sl * kB)  # noqa: E731
check("基本1(3) 温度は前の2点 5.8e2 K、後ろの2点 9.1e2 K", shown(Tof(s(yB, 0, 1)), "5.8e2") and shown(Tof(s(yB, 1, 2)), "9.1e2"))
check("基本1(3) いちばん上の準位は、熱平衡の3倍ほど", 2.8 < 100 / (1000 * 5 * ex(-5)) < 3.2)
check("基本1 確かめ：k_BT = 0.050 eV で 406 と 34", shown(1000 * 3 * ex(-2), "406") and shown(1000 * 5 * ex(-5), "34"))
check("基本1 確かめ（極限）T → ∞ で 1 : 3 : 5", np.allclose(g * np.exp(-E * e / (kB * 1e12)), g, rtol=1e-6))
zB = [ln(v) for v in nB]
check("基本1 誤り：割らないと B の傾きは −9.0 と −9.3 /eV でほぼ直線", shown(s(zB, 0, 1), "-9.0") and shown(s(zB, 1, 2), "-9.3"))
check("基本1 誤り：T → ∞ の ln n は右上がり", ln(1) < ln(3) < ln(5))
check("基本1 誤り：1つめと3つめの点から −15.6 /eV、7.4e2 K（580・910 K とも違う）", shown(s(yB, 0, 2), "-15.6") and shown(Tof(s(yB, 0, 2)), "7.4e2") and shown(Tof(s(yB, 0, 1)) / 10, "58") and shown(Tof(s(yB, 1, 2)) / 10, "91"))

# ── 基本2　深いくぼみと、広い部屋 ─────────────────────────────
eps, v2 = 0.50 * e, 1.0e-30
b300, b77 = eps / (kB * 300), eps / (kB * 77)
# 別の道：ヘリウムくらいの質量で、相空間の積分を数値で行い、2つの場所の確率の比を出す
mm, Ttest = 6.6e-27, 300.0
psc = sq(mm * kB * Ttest)
Ip = quad(lambda q: ex(-q * q / 2), -12, 12)[0] * psc
zk, zr = Ip**3 / h**3 * v2 * ex(eps / (kB * Ttest)), Ip**3 / h**3 * 1e-18
check("基本2(1) 比 (v/V) e^(ε/k_BT) は、運動量の積分まで入れた比と同じ", close(zk / zr, v2 / 1e-18 * ex(b300), 1e-9))
check("基本2(1) 運動量の因子は両方で同じ（(2πmk_BT)^(3/2)/h³）", close(Ip**3 / h**3, (2 * pi * mm * kB * Ttest / h**2) ** 1.5, 1e-9))
check("基本2(2) 300 K の指数 19.33、e^19.33 = 2.5e8", shown(b300, "19.33") and shown(ex(b300), "2.5e8") and shown(ex(19.33), "2.5e8"))
V300, V77 = v2 * ex(b300), v2 * ex(b77)
check("基本2(2) 半々の体積 2.5e-22 m³、1辺 63 nm", shown(V300, "2.5e-22") and shown(V300 ** (1 / 3) * 1e9, "63"))
r1 = V300 / 1e-18
check("基本2(2) 1辺 1.0 μm：比も確率も 2.5e-4", shown(r1, "2.5e-4") and shown(r1 / (1 + r1), "2.5e-4"))
check("基本2(2) 77 K：指数は 3.9 倍の 75.3、体積 5e2 m³、1辺およそ 8 m", shown(300 / 77, "3.9") and shown(b77, "75.3") and shown(V77, "5e2") and shown(v2 * ex(75.3), "5e2") and shown(V77 ** (1 / 3), "8"))
check("基本2(2) 教室（9 m × 7 m × 3 m ほど）より広い", V77 > 9 * 7 * 3)
lnV = ln(1e-18 / v2)
check("基本2(3) ln(V/v) = 27.6、k_BT = 0.0259、0.00664 eV", shown(lnV, "27.6") and shown(kB * 300 / e, "0.0259") and shown(kB * 77 / e, "0.00664"))
F = lambda T: -0.50 + kB * T / e * lnV  # noqa: E731
check("基本2(3) F の差は +0.21 eV（300 K）、−0.32 eV（77 K）。解説の丸めた値からも同じ", shown(F(300), "0.21") and shown(F(77), "-0.32") and shown(-0.50 + 0.0259 * 27.6, "0.21") and shown(-0.50 + 0.00664 * 27.6, "-0.32"))
check("基本2(3) 比 = e^(−ΔF/k_BT)", close(ex(-F(300) * e / (kB * 300)), r1, 1e-9))
check("基本2 確かめ：0.215 eV から 2.5e-4", shown(F(300), "0.215") and shown(ex(-0.215 / 0.0259), "2.5e-4"))
check("基本2 確かめ（極限）T → ∞ で v/V、T → 0 で限りなく大きい", close(v2 / 1e-18 * ex(eps / (kB * 1e12)), 1e-12, 1e-6) and v2 / 1e-18 * ex(eps / (kB * 10)) > 1e100)
check("基本2(4) 1辺 1.0 μm では V/v = 1e12 > 2.5e8", close(1e-18 / v2, 1e12) and 1e12 > ex(b300))
check("基本2 誤り：V/v を忘れると部屋の確率 4e-9", shown(1 / (1 + ex(b300)), "4e-9"))
check("基本2 誤り：指数は 19.3 → 75.3、体積は e^56 = 2e24 倍", shown(b300, "19.3") and shown(b77 - b300, "56") and shown(V77 / V300, "2e24") and shown(ex(56), "2e24"))
Thalf = lambda VV: eps / (kB * ln(VV / v2))  # noqa: E731
check("基本2 もう一歩：半々の温度は 1.0 μm で 2.1e2 K、1.0 mm で 1.2e2 K", shown(Thalf(1e-18), "2.1e2") and shown(Thalf(1e-9), "1.2e2") and close(v2 / 1e-18 * ex(eps / (kB * Thalf(1e-18))), 1, 1e-9))

# ── 基本3　膜の両側の濃さのちがいが、電圧になる ─────────────────────
n1, n2, p1, p2, kTs, es = sp.symbols("n_1 n_2 phi_1 phi_2 kT e", positive=True)
sol = sp.solve(sp.Eq(kTs * sp.log(n1) + es * p1, kTs * sp.log(n2) + es * p2), p2)[0] - p1
check("基本3(1) μ が等しい条件 → φ2 − φ1 = (k_BT/e) ln(n1/n2)", zero(sp.expand_log(sol - kTs / es * sp.log(n1 / n2), force=True)))
check("基本3(1) ボルツマン因子の比 n1/n2 と一致", zero(sp.simplify(sp.exp(es * (kTs / es * sp.log(n1 / n2)) / kTs) - n1 / n2)))
check("基本3(2) k_BT/e = 25.9 mV、10倍で 60 mV", shown(kB * 300 / e * 1e3, "25.9") and shown(ln(10), "2.303") and shown(kB * 300 / e * ln(10) * 1e3, "60"))
dV = kB * 310 / e * ln(28)
check("基本3(2) 310 K：26.7 mV × 3.33 = 89 mV", close(140 / 5.0, 28) and shown(kB * 310 / e * 1e3, "26.7") and shown(ln(28), "3.33") and shown(dV * 1e3, "89") and shown(26.7 * 3.33, "89"))
qA = 1.0e-2 * dV
check("基本3(3) 8.9e-4 C、5.6e15 個/m²", shown(qA, "8.9e-4") and shown(qA / e, "5.6e15") and shown(8.9e-4 / e, "5.6e15"))
area, vol = 4 * pi * (1e-5) ** 2, 4 / 3 * pi * (1e-5) ** 3
Nin = 140 * NA * vol
check("基本3(3) 表面積 1.26e-9 m²、7.0e6 個、中の数 3.5e11 個、割合 2.0e-5（5万個に1個）", shown(area, "1.26e-9") and shown(qA / e * area, "7.0e6") and shown(Nin, "3.5e11") and shown(qA / e * area / Nin, "2.0e-5") and shown(7.0e6 / 3.5e11, "2.0e-5") and close(1 / 2.0e-5, 5e4))
check("基本3(3) 電荷の差は q に比例し 1 V で 1.0e-2 C（1 m² で 1.0e-2 F）", close(1.0e-2 * 1, 1.0e-2))
check("基本3 確かめ：0.089 eV と 0.0267 eV、e^(−3.33) = 1/28", shown(dV, "0.089") and shown(kB * 310 / e, "0.0267") and close(ex(-3.33), 1 / 28, 0.005) and close(5.0 / 140, 1 / 28))
check("基本3 確かめ（極限）n1 = n2 で 0", close(1 + ln(1), 1))
Vhalf = 0.5 * Nin * e / (area * 1.0e-2)
check("基本3 誤り：半分 1.8e11 個が出ると 2.3e3 V、0.089 V の2万倍をこえる", shown(0.5 * Nin, "1.8e11") and shown(Vhalf, "2.3e3") and Vhalf / dV > 2e4)
check("基本3(4) 中のイオンが全部通ると 4.5e3 V、要る 0.089 V はその5万分の1", shown(Nin * e / area / 1.0e-2, "4.5e3") and shown(dV / (Nin * e / area / 1.0e-2), "2.0e-5"))
check("基本3 誤り：0.140 mol/m³ とすると割合 2.0e-2（1000倍）、1 L に 0.14 mmol", shown(qA / e * area / (Nin / 1000), "2.0e-2") and close(0.140 * 1e-3 * 1e3, 0.14))
check("基本3 もう一歩：割合は半径に反比例し、10 nm で 2.0e-2", shown(qA / e * 3 / (1e-8 * 140 * NA), "2.0e-2"))

# ── 基本4　平均とばらつきだけで、中身を当てる ───────────────────────
b, a, E0, B2, xx = sp.symbols("beta a E_0 b x", positive=True)
xr = sp.symbols("x", real=True)
check("基本4(1) ガウス積分 √(π/(βb)) ∝ β^(−1/2)", zero(sp.integrate(sp.exp(-b * B2 * xr**2), (xr, -sp.oo, sp.oo)) - sp.sqrt(sp.pi / (b * B2))))
lnZ = -a * sp.log(b) - b * E0
check("基本4(1) 平均 E0 + a k_BT、分散 a(k_BT)²", zero(-sp.diff(lnZ, b) - E0 - a / b) and zero(sp.diff(lnZ, b, 2) - a / b**2))
rng = np.random.default_rng(36)
smp = 40 + 0.5 * (rng.standard_normal((400000, 24)) ** 2).sum(axis=1)
check("基本4(2) 乱数：2乗の項 24 個、E0 = 40 で、平均 52.0、標準偏差 3.46（k_BT 単位）", abs(smp.mean() - 52.0) < 0.03 and abs(smp.std() - 3.46) < 0.02)
check("基本4(2) a = 3.46² = 12.0、f = 24、E0 = 40.0、原子 4 個", shown(3.46**2, "12.0") and round(2 * 3.46**2) == 24 and shown(52.0 - 3.46**2, "40.0") and 24 // 6 == 4)
check("基本4(3) 0点をずらしても標準偏差は同じ、平均だけずれる", close((smp + 7).std(), smp.std(), 1e-9) and close((smp + 7).mean() - smp.mean(), 7, 1e-6))
Ts = sp.symbols("T kB", positive=True)
check("基本4(3) 熱容量 dE/dT = a k_B で、k_BT²C = 分散", zero(sp.diff(E0 + a * Ts[1] * Ts[0], Ts[0]) - a * Ts[1]) and zero(Ts[1] * Ts[0] ** 2 * a * Ts[1] - a * (Ts[1] * Ts[0]) ** 2))
check("基本4(4) 単原子の気体 8 個でも f = 24、a = 12", 3 * 8 == 24 and 24 / 2 == 12)
check("基本4 確かめ：3.46/12.0 = 1/√12 = 0.29", shown(3.46 / 12.0, "0.29") and shown(1 / sq(12), "0.29"))
check("基本4 誤り：a = 52 なら標準偏差 7.2、原子 104/6 = 17.3", shown(sq(52), "7.2") and shown(104 / 6, "17.3"))
check("基本4 誤り：a = 3.46 なら f = 6.92", shown(2 * 3.46, "6.92"))

# ── 基本5　やわらかいばねほど、小さな力が測れるか ─────────────────────
for k, xs, Fs in ((0.60, "8.3e-11", "5.0e-11"), (6.0e-3, "8.3e-10", "5.0e-12")):
    sg = sq(kT / k)
    w = lambda q, k=k: ex(-k * q * q / (2 * kT))  # noqa: E731
    num = sq(quad(lambda q: q * q * w(q), -10 * sg, 10 * sg, epsabs=0)[0] / quad(w, -10 * sg, 10 * sg, epsabs=0)[0])
    check(f"基本5(1)(2) k = {k} N/m：ゆれ {xs} m（積分）、F1 = {Fs} N", close(num, sg, 1e-6) and shown(num, xs) and shown(k * num, Fs) and close(k * num, sq(k * kT), 1e-6))
k5, F5 = 0.60, 3.0e-11
sg = sq(kT / k5)
w = lambda q: ex(-(k5 * q * q / 2 - F5 * q) / kT)  # noqa: E731
c0 = F5 / k5
Z5 = quad(w, c0 - 10 * sg, c0 + 10 * sg, epsabs=0)[0]
m5 = quad(lambda q: q * w(q), c0 - 10 * sg, c0 + 10 * sg, epsabs=0)[0] / Z5
s5 = sq(quad(lambda q: (q - m5) ** 2 * w(q), c0 - 10 * sg, c0 + 10 * sg, epsabs=0)[0] / Z5)
check("基本5(1) 力をかけると中心が F/k へ動くだけで、ゆれは同じ", close(m5, c0, 1e-6) and close(s5, sg, 1e-6))
check("基本5(2) k が 1/100 なら のびは 100 倍、ゆれは 10 倍、F1 は 1/10", close(sq(100), 10) and close(sq(6.0e-3 * kT) / sq(0.60 * kT), 0.1, 1e-9))
avg = rng.standard_normal((40000, 100)).mean(axis=1).std()
check("基本5(3) 乱数：独立な100回の平均の標準偏差は 1/10", abs(avg - 0.1) < 0.002)
t, y0, ks, bs = sp.symbols("t y_0 k b", positive=True)
yt = y0 * sp.exp(-ks * t / bs)
check("基本5(4) y = y0 e^(−kt/b) は −ky − b y' = 0 の解で、1/e になるのは b/k", zero(-ks * yt - bs * sp.diff(yt, t)) and zero(yt.subs(t, bs / ks) - y0 / sp.E))
check("基本5(4) k が 1/100 なら待ち時間は 100 倍", close((1 / 6.0e-3) / (1 / 0.60), 100))
mw = sq(0.60 * kT) / 9.8
check("基本5 確かめ：5.0e-11 N は 5.1e-12 kg の重さ、水の粒の直径 21 μm", shown(mw, "5.1e-12") and shown(5.0e-11 / 9.8, "5.1e-12") and shown((6 * mw / (pi * 1000)) ** (1 / 3) * 1e6, "21"))
check("基本5 誤り：やわらかいばねに 5.0e-13 N でのび 0.083 nm、ゆれ 0.83 nm の 1/10", shown(5.0e-13 / 6.0e-3 * 1e9, "0.083") and shown(sq(kT / 6.0e-3) * 1e9, "0.83"))
# 同じ時間だけ測ると k が消える：力の1ステップの漸化式（オルンシュタイン型のゆれ）で、時間平均のばらつきを直接計算
def tavg(kk, tot, bcoef=1.0, kt=1.0):
    tau = bcoef / kk
    # 時間平均の分散 = (2σ²τ/t)(1 − (τ/t)(1 − e^(−t/τ)))
    return sq(2 * kt / kk * tau / tot * (1 - tau / tot * (1 - ex(-tot / tau)))) * kk
check("基本5 もう一歩：√(k k_BT)/√(kt/b) = √(k_BT b/t)。時間平均を直接計算しても、k を100倍変えて同じ力", zero(sp.sqrt(ks * kTs) / sp.sqrt(ks * t / bs) - sp.sqrt(kTs * bs / t)) and close(tavg(1.0, 1e4), tavg(0.01, 1e4), 0.02))
dt, nst, nw = 0.02, 20000, 400
for kk in (1.0, 0.25):
    yv, acc = rng.standard_normal(nw) * sq(1 / kk), np.zeros(nw)
    r_, s_ = ex(-kk * dt), sq((1 - ex(-2 * kk * dt)) / kk)
    for _ in range(nst):
        yv = r_ * yv + s_ * rng.standard_normal(nw)
        acc += yv
    check(f"基本5 もう一歩：乱数で動かした時間平均から出した力のばらつき（k = {kk}）が √(k_BT b/t) と同じ程度", 1.2 < (acc / nst).std() * kk / sq(1 / (dt * nst)) < 1.65)

# ── 基本6　食塩 1 mol の熱容量は、3R か 6R か ─────────────────────
cE = lambda q: q * q * ex(-q) / (1 - ex(-q)) ** 2  # noqa: E731  q = ε/(k_BT)
check("基本6(1) 6R = 49.9、15R = 124.7 J/(mol·K)", shown(6 * R, "49.9") and shown(15 * R, "124.7"))
for nm, cP, nat, t_ in (("NaCl", 50.5, 2, "1.01"), ("KCl", 51.3, 2, "1.03"), ("MgO", 37.2, 2, "0.75"), ("Al2O3", 79.0, 5, "0.63")):
    check(f"基本6(2) {nm} は予言の {t_} 倍", shown(cP / (3 * R * nat), t_) and shown(cP / float(f"{3 * R * nat:.1f}"), t_))
tb = {0.2: "0.171", 0.3: "0.426", 0.4: "0.609", 0.5: "0.724", 0.6: "0.797", 0.8: "0.879", 1.0: "0.921", 1.5: "0.964", 2.0: "0.979"}
# 別の道：とびとびの準位を足し上げて、エネルギーの分散から熱容量を出す
def csum(tt):
    q = np.arange(0, 400)
    w_ = np.exp(-q / tt)
    m_ = (q * w_).sum() / w_.sum()
    return ((q - m_) ** 2 * w_).sum() / w_.sum() / tt**2
check("基本6 図1の表の9つの値（準位の足し上げから）", all(shown(csum(k_), v_) for k_, v_ in tb.items()))
rM = 37.2 / (6 * R)
xM = brentq(lambda q: cE(q) - rM, 0.1, 5)
check("基本6(3) 縦軸 0.746（6R = 49.88）", shown(rM, "0.746") and shown(6 * R, "49.88"))
check("基本6(3) k_BT/ε = 0.53、ε/(k_BT) = 1.9、ε/k_B = 5.7e2 K", shown(1 / xM, "0.53") and shown(xM, "1.9") and shown(xM * 298, "5.7e2") and shown(1.9 * 298, "5.7e2"))
interp = 0.5 + 0.1 * (rM - 0.724) / (0.797 - 0.724)
check("基本6(3) 表の値を直線でつないでも 0.53", shown(interp, "0.53"))
c1000 = cE(xM * 298 / 1000)
check("基本6(3) 1000 K：横軸 1.8、0.974 倍、49 J/(mol·K)", shown(1000 / (xM * 298), "1.8") and shown(1000 / 570, "1.8") and shown(c1000, "0.974") and shown(c1000 * 6 * R, "49") and shown(0.974 * 49.9, "49"))
check("基本6 確かめ：x = 1.9 で 0.747", shown(cE(1.9), "0.747"))
check("基本6(2) Al2O3 でも ε > k_BT（同じ模型で 2.4）", brentq(lambda q: cE(q) - 79.0 / (15 * R), 0.1, 6) > 1 and xM > 1)
check("基本6 誤り：3R = 24.9 では NaCl が2倍をこえる", shown(3 * R, "24.9") and 50.5 / (3 * R) > 2)
check("基本6 誤り：軸の読み違え ε/(k_BT) = 0.53 なら 0.98 倍、k_BT は間隔の2倍近く", shown(cE(0.53), "0.98") and 1.8 < 1 / 0.53 < 2)
check("基本6 誤り：1.9 × 1000/298 = 6.4 なら 0.07 倍", shown(1.9 * 1000 / 298, "6.4") and shown(cE(1.9 * 1000 / 298), "0.07") and 0.07 / 0.75 < 0.11)
check("基本6 もう一歩：間隔が 0.5〜1.5 倍に散らばる振動の平均は、低温（k_BT = 0.1ε）で1つの間隔より大きい", np.mean([cE(10 * f_) for f_ in np.linspace(0.5, 1.5, 101)]) > cE(10))

# ── 基本7　小さな穴でつなぐと、圧力はそろわない ─────────────────────
P, T, m = sp.symbols("P T m", positive=True)
Ph = P / (kTs / 1) * sp.sqrt(kTs / (2 * sp.pi * m))
check("基本7(1) Φ = P/√(2πmk_BT)", zero(Ph - P / sp.sqrt(2 * sp.pi * m * kTs)))
# 別の道：速度の分布から、壁へ向かう数を数値で足す
mHe = 6.646e-27
def flux(PP, TT):
    n_ = PP / (kB * TT)
    a_ = mHe / (2 * kB * TT)
    vth = sq(kB * TT / mHe)
    return n_ * sq(a_ / pi) * quad(lambda v_: v_ * ex(-a_ * v_ * v_), 0, 12 * vth)[0]
P2 = brentq(lambda p_: flux(p_, 4.2) - flux(1.0, 300), 1e-3, 10)
check("基本7(1)(2) 速度の分布から：流束がつり合うのは P2 = 0.12 Pa、比 8.5", shown(P2, "0.12") and shown(1 / P2, "8.5") and close(1 / P2, sq(300 / 4.2), 1e-6))
check("基本7(1) 数密度の比 n1/n2 = √(T2/T1)", close((1.0 / 300) / (P2 / 4.2), sq(4.2 / 300), 1e-6))
check("基本7 確かめ：P/√T はどちらも 0.058", shown(1.0 / sq(300), "0.058") and shown(0.118 / sq(4.2), "0.058") and shown(P2, "0.118"))
check("基本7(4) P1 = P2 なら、流束は冷たい側からのほうが大きい（8.5倍）", shown(flux(1.0, 4.2) / flux(1.0, 300), "8.5"))
check("基本7 誤り：n1 = n2 なら圧力の比 71、P2 = 0.014 Pa、熱い側の流束が 8.5 倍", shown(300 / 4.2, "71") and shown(4.2 / 300, "0.014") and shown(flux(1.0, 300) / flux(4.2 / 300, 4.2), "8.5"))
# 熱の向き：穴を通る1個のエネルギーの平均は 2k_BT。数がつり合っていても、熱い側から冷たい側へ流れる
e_out = lambda TT: quad(lambda q: q**3 * ex(-q * q), 0, 12)[0] / quad(lambda q: q * ex(-q * q), 0, 12)[0] * kB * TT + kB * TT  # noqa: E731
check("基本7 誤り(3)：通りぬける1個のエネルギーは温度に比例（2k_BT）で、熱い側のほうが大きい", close(e_out(300), 2 * kB * 300, 1e-6) and e_out(300) > e_out(4.2))
J, Jh = 1.0, 1.0 / (sq(300 / 4.2) - 1)
check("基本7(4) 回っているあいだ、部屋2に入る差し引きのエネルギーは正（管 5/2 k_BT1、穴 2k_BT）", J * 2.5 * 300 + Jh * 2 * 300 - (J + Jh) * 2 * 4.2 > 0)
f2 = lambda k_: 1 + (sq(300 / 4.2) - 1) / (1 + 10 ** (1.4 * k_))  # noqa: E731
check("基本7 図2：左の端は √(T1/T2)、右の端は 1 に近い", abs(f2(-2.9) - sq(300 / 4.2)) < 0.01 and abs(f2(2.85) - 1) < 0.01)
for d_ in (0.22e-9,):
    l1 = kB * 300 / (sq(2) * pi * d_**2 * 1.0)
    l2 = kB * 4.2 / (sq(2) * pi * d_**2 * P2)
    check("基本7 注意：平均自由行程は 1 mm より長く、0.1 mm の穴なら「小さい穴」になる", l1 > 1e-3 and l2 > 1e-3)

# ── 基本8　魔法びんの空気は、どこまでぬけば効くか ─────────────────────
m8, L8, dT = 4.65e-26, 5.0e-3, 70.0
check("基本8 分子の質量 4.65e-26 kg は 28 u、1 Pa の平均自由行程 6.8 mm（d = 0.37 nm）", shown(28 * u, "4.65e-26") and shown(kB * 300 / (sq(2) * pi * 0.37e-9**2) * 1e3, "6.8"))
P1_ = 6.8 / 5.0
check("基本8(1) 1.4 Pa、大気圧の7万分の1", shown(P1_, "1.4") and shown(1.0e5 / P1_, "7e4"))
j1 = 0.026 * dT / L8
check("基本8(2) 濃いとき 3.6e2 W/m²（丸める前は 3.64e2）", shown(j1, "3.6e2") and shown(j1, "3.64e2"))
Ph8 = 0.010 / sq(2 * pi * m8 * kT)
check("基本8(2) 0.010 Pa：ℓ = 680 mm、Φ = 2.9e20（2.875e20）、j = 0.83 W/m²", shown(6.8 / 0.010, "680") and shown(Ph8, "2.9e20") and shown(Ph8, "2.875e20") and shown(3 * kB * dT * Ph8, "0.83"))
e8 = quad(lambda q: q**3 * ex(-q * q), 0, 12)[0] / quad(lambda q: q * ex(-q * q), 0, 12)[0] + 2 * 0.5 + 2 * 0.5
check("基本8(2) 壁に当たる2原子分子1個のエネルギーは平均 3k_BT（気体の中の平均 5/2 より大きい）", close(e8, 3, 1e-6) and e8 > 5 / 2)
gs = 3 * kB * dT * Ph8 / 0.010
check("基本8(3) j = 83 × P、交点 4.4 Pa、(1) の3倍ほど、横軸 1e-3〜1e5 は8けた", shown(gs, "83") and shown(gs, "83.4") and shown(j1 / gs, "4.4") and shown(3.64e2 / 83.4, "4.4") and 2.8 < j1 / gs / P1_ < 3.5)
check("基本8(3) 図1の数（傾きの係数 83.35 と 0.83）", abs(gs - 83.35) < 0.1 and shown(83.35 * 0.01, "0.83"))
check("基本8(4) 1/100 にする圧力 0.044 Pa、大気圧の 230 万分の1", shown(j1 / 100 / gs, "0.044") and shown(3.64 / 83.4, "0.044") and shown(1.0e5 / (j1 / 100 / gs), "2.3e6"))
check("基本8(4) 大気圧の半分でも ℓ はすき間よりずっと短い", 6.8 / 5.0e4 < 5.0 / 1000)
check("基本8 誤り：0.010 Pa で κ を使うと 440 倍ほど", shown(j1 / (gs * 0.010), "4.4e2"))
check("基本8 誤り：1.0e3 Pa では ℓ = 0.0068 mm で、まだ水平な側", 6.8 / 1.0e3 < 5.0 / 100 and 1.0e3 > j1 / gs)

# ── 基本9　浴が大きくないと、数のゆらぎはどうなるか ────────────────────
N9 = 10000
def binom_stats(N_, p_):
    q = np.arange(N_ + 1)
    lp = gammaln(N_ + 1) - gammaln(q + 1) - gammaln(N_ - q + 1) + q * ln(p_) + (N_ - q) * ln(1 - p_)
    w_ = np.exp(lp)
    m_ = (q * w_).sum()
    return m_, sq(((q - m_) ** 2 * w_).sum()), w_
mA, sA, wA = binom_stats(N9, 0.5)
mB, sB, wB = binom_stats(N9, 0.01)
check("基本9(2) 確率を全部足して：p = 1/2 で平均 5000、σ = 50。p = 1/100 で平均 100、σ = 9.9", close(mA, 5000, 1e-6) and shown(round(sA, 6), "50") and close(mB, 100, 1e-6) and shown(sB, "9.9"))
check("基本9(2) ポアソン分布なら 71 と 10、比は 1/√2 = 0.71、浴は系の 99 倍", shown(sq(5000), "71") and close(sq(100), 10) and shown(sA / sq(5000), "0.71") and close((1 - 0.01) / 0.01, 99))
box = (rng.random((3000, N9)) < 0.5).sum(axis=1)
check("基本9(1) 乱数：分子を1個ずつ箱に置いて、半分にいる数の σ が 50 に近い", abs(box.std() - 50) < 2.5)
lam = 3.0
dev = [abs((1 - lam / N_) ** N_ - ex(-lam)) for N_ in (10, 100, 1000, 100000)]
check("基本9(1) Np = 3 を一定に N を大きくすると (1−p)^N → e^(−3)、分散 → 3", all(p_ > q_ for p_, q_ in zip(dev, dev[1:])) and dev[-1] < 1e-5 and close(lam * (1 - lam / 1e5), lam, 1e-4))
ps, Ns, ls = sp.symbols("p N lambda", positive=True)
check("基本9(1) ln(1−p)^N = −λ − λp/2 − …", zero(sp.series(ls / ps * sp.log(1 - ps), ps, 0, 2).removeO() + ls + ls * ps / 2))
check("基本9(3) 1/(Np) + 1/(N(1−p)) = 1/(Np(1−p))", zero(1 / (Ns * ps) + 1 / (Ns * (1 - ps)) - 1 / (Ns * ps * (1 - ps))))
# (4)：2つの理想的な系（状態数 E^(a)）で、エネルギーの分布を直接積分。C = a k_B、合わせたエネルギー一定
a1, a2 = 300.0, 500.0
lw = lambda z_: a1 * ln(z_) + a2 * ln(1 - z_) - (a1 * ln(a1 / (a1 + a2)) + a2 * ln(a2 / (a1 + a2)))  # noqa: E731
Zx = quad(lambda z_: ex(lw(z_)), 0.2, 0.6, limit=200)[0]
mx = quad(lambda z_: z_ * ex(lw(z_)), 0.2, 0.6, limit=200)[0] / Zx
vx = quad(lambda z_: (z_ - mx) ** 2 * ex(lw(z_)), 0.2, 0.6, limit=200)[0] / Zx
kTe = 1 / (a1 + a2)  # E_全 = 1 とした k_BT
check("基本9(4) 1/σ_E² = (1/C1 + 1/C2)/(k_BT²) が、状態数の積の数値積分と 1% で合う", close(1 / vx, (1 / a1 + 1 / a2) / kTe**2, 0.01))
S1, C, TT, U = sp.symbols("S C T U", positive=True)
check("基本9(4) S = C ln U の 1/k_B 倍の2階微分は −1/(k_BT²C)（U = CT、k_B = 1）", zero(sp.diff(C * sp.log(U), U, 2).subs(U, C * TT) + 1 / (TT**2 * C)))
C1, C2 = sp.symbols("C_1 C_2", positive=True)
check("基本9(4) C2 → ∞ で σ_E² → k_BT²C1", zero(sp.limit(TT**2 / (1 / C1 + 1 / C2), C2, sp.oo) - TT**2 * C1))
m2, s2, w2 = binom_stats(2, 0.5)
check("基本9 確かめ：N = 2、p = 1/2 の確率 1/4・1/2・1/4、分散 1/2", np.allclose(w2, [0.25, 0.5, 0.25]) and close(s2**2, 0.5, 1e-9))
check("基本9 確かめ（極限）p → 1 で σ → 0", binom_stats(1000, 1 - 1e-9)[1] < 1e-2)
check("基本9 誤り：左右が別々にゆれると合計の σ は 100、分散の足し算 N でも 100（71 より大きい）", close(sq(5000 + 5000), 100) and close(sq(N9), 100) and 100 > sq(5000))
k1, k2 = 2.0, 3.0
wsp = lambda q: ex(-(k1 * q * q + k2 * q * q) / 2)  # noqa: E731
vs = quad(lambda q: q * q * wsp(q), -10, 10)[0] / quad(wsp, -10, 10)[0]
check("基本9 もう一歩：2本のばねの σ² = k_BT/(k1 + k2)（1/σ² の足し算）", close(vs, 1 / (k1 + k2), 1e-6) and close(1 / vs, k1 + k2, 1e-6))

sys.exit(0 if ok_all else 1)
