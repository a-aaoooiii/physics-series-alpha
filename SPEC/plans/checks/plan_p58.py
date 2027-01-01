"""問題集・読み物 第58巻の目次案（/tmp/plans/p58.md・r58.md）に書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq, minimize_scalar

pi = math.pi
G, c, hbar = 6.674e-11, 2.998e8, 1.055e-34
kB, sig, sT = 1.381e-23, 5.670e-8, 6.65e-29
mp, me, mu_u = 1.673e-27, 9.109e-31, 1.661e-27
Ms, Rs, Ls, Ts = 1.989e30, 6.957e8, 3.828e26, 5772.0
au, pc, ly, yr = 1.496e11, 3.086e16, 9.461e15, 3.156e7
eV = 1.602e-19
keVK = 8.617e-5  # k_B [eV/K]
arad = 4 * sig / c
uMeV = 931.494
arcsec = 4.848e-6
day = 86400.0
ng = 0


def check(name, cond):
    global ng
    ok = bool(cond)
    print(("OK " if ok else "NG ") + name)
    if not ok:
        ng += 1


def rel(a, b, tol=0.02):
    return abs(a - b) <= tol * abs(b)


def zero(x):
    return sp.simplify(x) == 0


# ───────── 基本1：食連星（小さい星 R・2T、大きい星 3R・T。明るさは R²T⁴ に比例）
hot, cool = 1 * 2**4, 3**2 * 1
check("基本1 明るさは 16：9 で、小さくて熱い星のほうが明るい", (hot, cool) == (16, 9))
check("基本1 熱い星が隠れると 9/25（1.11 等暗い）、熱い星が前を通ると 24/25（0.044 等暗い）", rel(2.5 * math.log10(25 / 9), 1.11, 0.003) and rel(2.5 * math.log10(25 / 24), 0.044, 0.01))
check("基本1 与える対数 log10(25/9)=0.444、log10(25/24)=0.0177、log10(41/25)=0.215", rel(math.log10(25 / 9), 0.444, 0.001) and rel(math.log10(25 / 24), 0.0177, 0.003) and rel(math.log10(41 / 25), 0.215, 0.002))
check("基本1 失う明るさの比 16：1 = (2T/T)⁴ で、大きい星の半径によらない", hot / 1 == 2**4)
check("基本1 大きい星が 5R なら 25 > 16 で大きい星が明るいのに、深い食は熱い星が隠れるとき（0.54 等と 0.027 等）", 25 > 16 and rel(2.5 * math.log10(41 / 25), 0.54, 0.01) and rel(2.5 * math.log10(41 / 40), 0.027, 0.01))

# ───────── 基本2：太陽のふち
g_s = G * Ms / Rs**2
H_s = kB * Ts / (1.3 * mp * g_s)
check("基本2 太陽の表面の重力 274 m/s²、高さの目盛り H = 1.3e5 m（130 km）、R の 1/5000", rel(g_s, 274, 0.003) and rel(H_s, 1.34e5, 0.01) and rel(Rs / H_s, 5200, 0.02))
check("基本2 地球から見た角は 0.18 秒角、太陽の直径は 1.9e3 秒角", rel(H_s / au / arcsec, 0.185, 0.02) and rel(2 * Rs / au / arcsec, 1919, 0.01))
check("基本2 κρH = 1 から P = g/κ = 9e3 Pa（κ = 0.03）、大気圧の約 1/10、中心の圧力 2.5e16 Pa の 4e-13 倍、ρ = 2.5e-4", rel(g_s / 0.03, 9.1e3, 0.01) and rel(g_s / 0.03 / 1.013e5, 0.09, 0.02) and rel(g_s / 0.03 / 2.5e16, 3.7e-13, 0.03) and rel(1 / (0.03 * H_s), 2.5e-4, 0.02))
Rg = 800 * Rs
g_g = G * 16 * Ms / Rg**2
H_g = kB * 3600 / (1.3 * mp * g_g)
check("基本2 赤い超巨星（16 M、800 R、3600 K）：g = 6.9e-3、H = 3.3e9 m = 0.6% R", rel(g_g, 6.9e-3, 0.01) and rel(H_g, 3.3e9, 0.02) and rel(H_g / Rg, 0.006, 0.02))
check("基本2 H/R = kTR/(μ m_p G M) = (1/2)(T表面/Tc)（同じ μ、一様な星の Tc = μ m_p GM/(2kR)）", rel(kB * Ts / (0.6 * mp * g_s) / Rs, 0.5 * Ts / (0.6 * mp * G * Ms / (2 * kB * Rs)), 1e-9))

# ───────── 基本3：核融合がいま止まったら
V_s = 4 * pi / 3 * Rs**3
Urad = arad * (3e6) ** 4 * V_s
Egas = 0.3 * G * Ms**2 / Rs
check("基本3 光のエネルギー a T⁴ V = 8.6e37 J、ガスの熱 1.1e41 J の約 1/1300", rel(Urad, 8.6e37, 0.02) and rel(Egas, 1.14e41, 0.01) and rel(Egas / Urad, 1320, 0.03))
check("基本3 光の分は 7e3 年、ガスの分は 9e6〜1e7 年で L に使われる", rel(Urad / Ls / yr, 7.2e3, 0.02) and rel(Egas / Ls / yr, 9.4e6, 0.02))
check("基本3 ニュートリノは中心から (R+1au)/c = 501 s（8.4 分）", rel((Rs + au) / c, 501, 0.005))

# ───────── 基本4：2つの炉
check("基本4 交わる温度の比 100^(1/16) = 1.33 → 2.1e7 K", rel(100 ** (1 / 16), 1.334, 0.001) and rel(1.57e7 * 100 ** (1 / 16), 2.1e7, 0.01))
check("基本4 炭素などが 1/100 の星では 10^(1/4) = 1.78 → 2.8e7 K", rel(10**0.25, 1.778, 0.001) and rel(1.57e7 * 10**0.25, 2.8e7, 0.01))
check("基本4 全体の傾き：太陽で 4.16、交わる点で 12", rel((4 * 1 + 20 * 0.01) / 1.01, 4.16, 0.001) and (4 + 20) / 2 == 12)


def eps_exact(T, tau, off):
    r = 1.57e7 / T
    return off * r ** (2 / 3) * math.exp(-tau * (r ** (1 / 3) - 1))


Tx = brentq(lambda T: eps_exact(T, 13.5, 1) - eps_exact(T, 60.8, 0.01), 1.6e7, 4e7)
Tx2 = brentq(lambda T: eps_exact(T, 13.5, 1) - eps_exact(T, 60.8, 1e-4), 1.6e7, 6e7)
check("基本4 べきを一定とみない計算では 2.1e7 K と 3.0e7 K（注意に書く値）", rel(Tx, 2.13e7, 0.02) and rel(Tx2, 3.0e7, 0.03))

# ───────── 基本5：ちょうどよい惑星から見た星（M = 1/4、L = 1/64、T = Ts/√2）
Lh, Mh = 1 / 64, 1 / 4
Th = Ts / math.sqrt(2)
dh = math.sqrt(Lh)
Rh = math.sqrt(Lh) * (Ts / Th) ** 2
check("基本5 距離 1/8 au、表面 4081 K、半径 R/4、見える大きさは太陽の2倍 = (Ts/T)²", dh == 0.125 and rel(Th, 4081, 0.001) and rel(Rh, 0.25, 1e-9) and rel(Rh / dh, 2, 1e-9))
check("基本5 1年は (d³/M)^(1/2) = 0.0884 年 = 32 日、光れる時間は太陽の16倍（1600億年）、山の波長 710 nm", rel(math.sqrt(dh**3 / Mh), 0.0884, 0.002) and rel(math.sqrt(dh**3 / Mh) * 365.25, 32.3, 0.003) and Mh / Lh == 16 and rel(2.898e-3 / Th, 7.1e-7, 0.002))
check("基本5 赤色巨星の太陽（2000 L、3100 K）：距離 45 au、見える大きさ 3.5倍、半径 155 R = 0.72 au", rel(math.sqrt(2000), 44.7, 0.002) and rel((Ts / 3100) ** 2, 3.47, 0.002) and rel(math.sqrt(2000) * (Ts / 3100) ** 2, 155, 0.003) and rel(155 * Rs / au, 0.72, 0.005))

# ───────── 基本6：中性子星は、大きな原子核か（1.4 M、11 km）
Mn, Rn, mn = 1.4 * Ms, 1.1e4, 1.675e-27
Nn = Mn / mn
En = 0.6 * G * Mn**2 / Rn
perN = En / Nn / (1e6 * eV)
check("基本6 中性子 1.7e57 個、平均の密度 5.0e17（原子核の 2.2 倍）、重力のエネルギー 2.8e46 J", rel(Nn, 1.66e57, 0.005) and rel(Mn / (4 * pi / 3 * Rn**3), 5.0e17, 0.005) and rel(5.0e17 / 2.3e17, 2.2, 0.02) and rel(En, 2.8e46, 0.01))
check("基本6 中性子1個あたり 1.1e2 MeV で、原子核の約 8 MeV の約 13 倍、静止エネルギー 940 MeV の 11%", rel(perN, 106, 0.002) and rel(perN / 8, 13, 0.03) and rel(perN / 940, 0.11, 0.03))
Nmin = (10 / perN) ** 1.5 * Nn
check("基本6 同じ密度なら1個あたりは N^{2/3} に比例。10 MeV になるのは 4.8e55 個、0.04 M", rel(Nmin, 4.8e55, 0.01) and rel(Nmin * mn / Ms, 0.0406, 0.01))
check("基本6 1000 個のかたまりなら 7e-35 MeV ほど（核力の約 1e-35 倍）", rel(perN * (1000 / Nn) ** (2 / 3), 7.6e-35, 0.01))

# ───────── 基本7：光が勝つ相手
Ledd = lambda kap, M=Ms: 4 * pi * G * M * c / kap
check("基本7 水素 κ = σT/m_p = 0.040 で 3.3e4 L、ヘリウム 0.020 で 6.6e4 L（1 M）", rel(sT / mp, 0.0397, 0.002) and rel(Ledd(sT / mp) / Ls, 3.3e4, 0.005) and rel(Ledd(sT / (2 * mp)) / Ls, 6.6e4, 0.005))
kd = 3 / (4 * 1e-7 * 3e3)
check("基本7 ちり（1e-7 m、3e3 kg/m³）κ = 2.5e3、ガスに 1% まじると 25 m²/kg", rel(kd, 2.5e3, 1e-9))
LM = 4 * pi * G * c / 25
check("基本7 境目 L/M = 0.0101 W/kg = 52 L/M（太陽の単位）", rel(LM, 0.01006, 0.002) and rel(LM / (Ls / Ms), 52, 0.01))
check("基本7 1 M・5000 L の巨星は境目の約 96 倍、L = M³ なら 7.2 M で境目", rel(5000 / 52.3, 96, 0.01) and rel(math.sqrt(52.3), 7.2, 0.01))
Mdot = 5000 * Ls / c / 1e4
check("基本7 Mdot v = L/c：10 km/s で 6.4e17 kg/s = 1.0e-5 M/年、0.5 M は 5e4 年", rel(Mdot, 6.4e17, 0.01) and rel(Mdot * yr / Ms, 1.0e-5, 0.02) and rel(0.5 / (Mdot * yr / Ms), 5e4, 0.02))

# ───────── 基本8：ものさしの目盛り
check("基本8 0.1 等 → 距離 4.7%（10^0.02 = 1.047、1次の近似 0.46Δm = 4.6%）", rel(10**0.02, 1.047, 0.001) and rel(math.log(10) / 5, 0.46, 0.002))
check("基本8 73 と 67.7 の比 1.078 は 0.16 等", rel(73 / 67.7, 1.078, 0.001) and rel(5 * math.log10(73 / 67.7), 0.164, 0.005))
check("基本8 H0 = 500 なら 1/H0 = 2.0e9 年、距離は 7.1 倍短く、4.3 等ぶん", rel(3.086e22 / 5.0e5 / yr, 1.96e9, 0.005) and rel(500 / 70, 7.1, 0.01) and rel(5 * math.log10(500 / 70), 4.27, 0.002))
check("基本8 年齢 1/H0：73 で 1.34e10 年、67.7 で 1.44e10 年", rel(3.086e22 / 7.3e4 / yr, 1.34e10, 0.003) and rel(3.086e22 / 6.77e4 / yr, 1.44e10, 0.004))

# ───────── 基本9：夜空の光とヘリウム
Mpc = 3.086e22
ustar = 2e8 * Ls * 1e10 * yr / Mpc**3
ucmb = arad * 2.725**4
check("基本9 星の光 8.2e-16 J/m³、背景放射 4.2e-14 J/m³ の約 2%", rel(ustar, 8.2e-16, 0.01) and rel(ucmb, 4.2e-14, 0.01) and rel(ustar / ucmb, 0.0197, 0.02))
check("基本9 その密度の黒体の温度は 1.0 K", rel((ustar / arad) ** 0.25, 1.02, 0.005))
rho_b = 0.049 * 8.6e-27
uHe = 0.25 * rho_b * 0.0071 * c**2
check("基本9 ヘリウム 25% を全部星で作ると 6.7e-14 J/m³（背景放射の 1.6倍、星の光の 82倍）、星の分は 0.3%", rel(rho_b, 4.2e-28, 0.005) and rel(uHe, 6.7e-14, 0.01) and rel(uHe / ucmb, 1.6, 0.02) and rel(uHe / ustar, 82, 0.02) and rel(25 / (uHe / ustar), 0.3, 0.03))

# ───────── 基本10：太陽系で暗黒物質に気づかないわけ
rdm = 6e-22
Min = 4 * pi / 3 * au**3 * rdm
check("基本10 地球の軌道の中の暗黒物質 8.4e12 kg = 太陽の 4e-18 倍、直径 2.0 km の岩（2e3 kg/m³）", rel(Min, 8.4e12, 0.005) and rel(Min / Ms, 4.2e-18, 0.01) and rel(2 * (3 * Min / (4 * pi * 2e3)) ** (1 / 3), 2.0e3, 0.01))
req = (3 * Ms / (4 * pi * rdm)) ** (1 / 3)
check("基本10 太陽と同じになる半径 9.3e16 m = 3.0 pc", rel(req, 9.25e16, 0.005) and rel(req / pc, 3.0, 0.01))
rhoL = 0.69 * 8.6e-27
rbal = lambda M: (3 * M / (8 * pi * rhoL)) ** (1 / 3)
check("基本10 暗黒エネルギーとつり合う半径：太陽 110 pc、1e12 M で 1.1 Mpc", rel(rbal(Ms) / pc, 111, 0.01) and rel(rbal(1e12 * Ms) / Mpc, 1.11, 0.01) and rel(rhoL, 5.9e-27, 0.01))
check("基本10 1 au での外向きの加速度は太陽の引力の 8.4e-23 倍", rel(8 * pi * G / 3 * rhoL * au / (G * Ms / au**2), 8.4e-23, 0.01))

# ───────── 標準1：密度の形を変えても、中心の温度は変わりにくい
x, M, R, Gs, rc = sp.symbols("x M R G rho_c", positive=True)
rho = rc * (1 - x**2)
Mr = sp.integrate(4 * sp.pi * (x * R) ** 2 * rho * R, (x, 0, x))
rcv = sp.solve(sp.Eq(Mr.subs(x, 1), M), rc)[0]
check("標準1 ρc = 15M/(8πR³)（平均の 2.5 倍）、M(r)/M = (5x³−3x⁵)/2", zero(rcv - 15 * M / (8 * sp.pi * R**3)) and zero(Mr.subs(rc, rcv) / M - (5 * x**3 - 3 * x**5) / 2) and zero(rcv / (3 * M / (4 * sp.pi * R**3)) - sp.Rational(5, 2)))
dP = (-Gs * Mr * rho / (x * R) ** 2 * R).subs(rc, rcv)
xx = sp.symbols("s", positive=True)
Pr = sp.integrate(sp.expand(-dP.subs(x, xx)), (xx, x, 1))
Pc = Pr.subs(x, 0)
check("標準1 Pc = 15GM²/(16πR⁴)（一様の 2.5 倍）、P/Pc = (1−x²)²(1−x²/2)", zero(Pc - 15 * Gs * M**2 / (16 * sp.pi * R**4)) and zero(sp.expand(Pr / Pc - (1 - x**2) ** 2 * (1 - x**2 / 2))) and zero(Pc / (3 * Gs * M**2 / (8 * sp.pi * R**4)) - sp.Rational(5, 2)))
check("標準1 Pc/ρc = GM/(2R) で一様な星と同じ。T/Tc = (1−x²)(1−x²/2)", zero(Pc / rcv - Gs * M / (2 * R)) and zero(sp.simplify(Pr / Pc / (1 - x**2) - (1 - x**2) * (1 - x**2 / 2))))
Om = -sp.integrate(sp.expand((Gs * Mr.subs(rc, rcv) / (x * R)) * (4 * sp.pi * (x * R) ** 2 * rho.subs(rc, rcv) * R)), (x, 0, 1))
threeP = 3 * sp.integrate(sp.expand(Pr * 4 * sp.pi * (x * R) ** 2 * R), (x, 0, 1))
check("標準1 Ω = −(5/7)GM²/R、3∫P dV = (5/7)GM²/R（ビリアル定理で確かめ）", zero(Om + sp.Rational(5, 7) * Gs * M**2 / R) and zero(threeP + Om))
# ρ = ρc(1 − x)
rho1 = rc * (1 - x)
M1 = sp.integrate(4 * sp.pi * (x * R) ** 2 * rho1 * R, (x, 0, x))
rc1 = sp.solve(sp.Eq(M1.subs(x, 1), M), rc)[0]
P1 = sp.integrate(sp.expand((Gs * M1 * rho1 / (x * R) ** 2 * R).subs(rc, rc1)), (x, 0, 1))
check("標準1 ρ = ρc(1−r/R) では Pc/ρc = (5/12)GM/R で、一様な星の 5/6 倍（ρc は平均の4倍、Pc は 10/3 倍）", zero(P1 / rc1 - sp.Rational(5, 12) * Gs * M / R) and zero(rc1 - 3 * M / (sp.pi * R**3)) and zero(P1 / (3 * Gs * M**2 / (8 * sp.pi * R**4)) - sp.Rational(10, 3)))
Tc_u = 0.6 * mp * G * Ms / (2 * kB * Rs)
check("標準1 太陽：Tc = 6.9e6 K（本当の値 1.57e7 の約半分）、Pc = 3.4e14 Pa、平均の温度 (5/21)μm_pGM/(kR) = 3.3e6 K", rel(Tc_u, 6.9e6, 0.01) and rel(15 * G * Ms**2 / (16 * pi * Rs**4), 3.4e14, 0.02) and rel(5 / 21 * 0.6 * mp * G * Ms / (kB * Rs), 3.3e6, 0.01))
check("標準1 本当の太陽でも Pc/ρc は一様な星の約 1.8 倍だけ（Pc 186 倍、ρc 106 倍）", rel(2.5e16 / 1.345e14, 186, 0.01) and rel(1.5e5 / 1.41e3, 106, 0.01) and rel((2.5e16 / 1.345e14) / (1.5e5 / 1.41e3), 1.75, 0.02))

# ───────── 標準2：もし反応が10倍起こりやすかったら
nu, q, lm = sp.symbols("nu q lm", positive=True)  # lm = ln M
lR = ((nu - 1) * lm + sp.log(q)) / (nu + 3)
# L = M³、 L ∝ q M ρ T^ν、ρ ∝ M/R³、T ∝ M/R
check("標準2 R ∝ q^{1/(ν+3)} M^{(ν−1)/(ν+3)} は L = M³ と L = qMρT^ν を両方満たす", zero(sp.expand(sp.simplify(3 * lm - (sp.log(q) + lm + (lm - 3 * lR) + nu * (lm - lR))))))
ex = lambda n: ((n - 1) / (n + 3), 4 / (n + 3), (3 - 2 * (n - 1) / (n + 3)) / 4)
e4, e20 = ex(4), ex(20)
check("標準2 ν=4：R ∝ M^{3/7=0.43}、Tc ∝ M^{0.57}、T表面 ∝ M^{0.54}、L ∝ T^{5.6}", rel(e4[0], 3 / 7, 1e-9) and rel(e4[1], 0.571, 0.002) and rel(e4[2], 0.536, 0.002) and rel(3 / e4[2], 5.6, 0.001))
check("標準2 ν=20：R ∝ M^{19/23=0.83}、Tc ∝ M^{0.17}、T表面 ∝ M^{0.34}、L ∝ T^{8.9}", rel(e20[0], 0.826, 0.001) and rel(e20[1], 0.174, 0.002) and rel(e20[2], 0.337, 0.002) and rel(3 / e20[2], 8.9, 0.001))
f7 = 10 ** (1 / 7)
check("標準2 q=10、ν=4：R 1.39 倍、中心の温度 0.72 倍、光度は同じ、表面 0.85 倍 = 4.9e3 K。ν=20 なら R は 1.11 倍", rel(f7, 1.39, 0.002) and rel(1 / f7, 0.72, 0.002) and rel(f7**-0.5, 0.848, 0.001) and rel(Ts * f7**-0.5, 4.9e3, 0.003) and rel(10 ** (1 / 23), 1.105, 0.002))
check("標準2 確かめ：qMρT⁴ の中の ρT⁴ は 1/10（0.72^7）", rel((1 / f7) ** 7, 0.1, 1e-9))

# ───────── 標準3：光は重い星が、重さは軽い星が
Nf = lambda a, b: quad(lambda m: m**-2.5, a, b)[0]
Mf = lambda a, b: quad(lambda m: m**-1.5, a, b)[0]
Lf = lambda a, b: quad(lambda m: m**0.5, a, b)[0]
check("標準3 C=1 で 数 21.1、質量 5.69、光 21.1、平均の質量 0.27 M", rel(Nf(0.1, 10), 21.06, 0.001) and rel(Mf(0.1, 10), 5.69, 0.001) and rel(Lf(0.1, 10), 21.06, 0.001) and rel(Mf(0.1, 10) / Nf(0.1, 10), 0.27, 0.002))
check("標準3 1 M 以上：数の 3.1%、質量の 24%、光の 97%", rel(Nf(1, 10) / Nf(0.1, 10), 0.031, 0.02) and rel(Mf(1, 10) / Mf(0.1, 10), 0.24, 0.01) and rel(Lf(1, 10) / Lf(0.1, 10), 0.969, 0.001))
check("標準3 上の端が 1 M に下がると光は 3.1% に、M/L は 0.27 から 6.7 に", rel(Lf(0.1, 1) / Lf(0.1, 10), 0.0307, 0.005) and rel(Mf(0.1, 10) / Lf(0.1, 10), 0.27, 0.002) and rel(Mf(0.1, 1) / Lf(0.1, 1), 6.7, 0.002))
mlow = brentq(lambda m: Mf(m, 1) / Lf(m, 1) - 230, 1e-6, 0.1)
check("標準3 M/L = 230 には下の端が 1.7e-4 M（木星 9.5e-4 M の 0.17 倍）まで要る", rel(mlow, 1.66e-4, 0.01) and rel(mlow / 9.5e-4, 0.17, 0.04))
check("標準3 近似 2 m^{-1/2} ≈ 230×2/3 + 2 でも 1.66e-4", rel((1 + 230 / 3) ** -2, 1.66e-4, 0.01))

# ───────── 標準4：水素の線がいちばん濃い星（P_e = 20 Pa）
Ssaha = lambda T, Pe=20.0: kB * T / Pe * (me * kB * T / (2 * pi * hbar**2)) ** 1.5 * math.exp(-13.6 / (keVK * T))
f2 = lambda T: 4 * math.exp(-10.2 / (keVK * T)) / (1 + Ssaha(T))
tab = {T: Ssaha(T) for T in (5772, 8000, 9000, 10000, 11000, 12000)}
print("   S の表", {k: f"{v:.3g}" for k, v in tab.items()})
print("   f2 の表", {k: f"{f2(k):.3g}" for k in tab})
S_given = {5772: 5.6e-6, 8000: 0.026, 9000: 0.31, 10000: 2.3, 11000: 12, 12000: 51}
e_given = {5772: 1.2e-9, 8000: 3.7e-7, 9000: 1.9e-6, 10000: 7.2e-6, 11000: 2.1e-5, 12000: 5.2e-5}
f_given = {5772: 5e-9, 8000: 1.5e-6, 9000: 5.9e-6, 10000: 8.7e-6, 11000: 6.3e-6, 12000: 4.0e-6}
check("標準4 S の表（5772 K 5.6e-6、8000 K 0.026、9000 K 0.31、10000 K 2.3、11000 K 12、12000 K 51）", all(rel(tab[k], v, 0.04) for k, v in S_given.items()))
check("標準4 e^{-10.2 eV/kT} の表（1.2e-9、3.7e-7、1.9e-6、7.2e-6、2.1e-5、5.2e-5）", all(rel(math.exp(-10.2 / (keVK * k)), v, 0.035) for k, v in e_given.items()))
check("標準4 f2 = 4e^{-10.2/kT}/(1+S)：5e-9、1.5e-6、5.9e-6、8.7e-6、6.3e-6、4.0e-6。表の値からでも同じ", all(rel(f2(k), v, 0.03) for k, v in f_given.items()) and all(rel(4 * e_given[k] / (1 + S_given[k]), v, 0.05) for k, v in f_given.items()))
Tm = minimize_scalar(lambda T: -f2(T), bounds=(7000, 13000), method="bounded").x
check("標準4 いちばん濃いのは 9.9e3 K、そこで S = 1.9。太陽の表面は 1/1700 ほど", rel(Tm, 9.87e3, 0.003) and rel(Ssaha(Tm), 1.9, 0.03) and rel(f2(1e4) / f2(5772), 1.75e3, 0.01))
TS1 = brentq(lambda T: Ssaha(T) - 1, 7000, 12000)
ne_star, ne_uni = 20 / (kB * 1e4), 0.5 * 0.25 * (3760 / 2.725) ** 3
print("   標準4 S=1 の T", TS1, ne_star, ne_uni)
check("標準4 電離が半分になるのは星の表面で 9.6e3 K、宇宙では 3.8e3 K。電子の数の密度は 1.4e20 と 3.3e8 個/m³（4e11 倍）", rel(TS1, 9.56e3, 0.002) and rel(ne_star, 1.45e20, 0.01) and rel(ne_uni, 3.3e8, 0.01) and rel(ne_star / ne_uni, 4.4e11, 0.02))
check("標準4 9600 K と 3800 K は 2.5 倍ちがう", rel(TS1 / 3760, 2.54, 0.005))
check("標準4 べきの釣り合い：10.2/kT = [S/(1+S)](5/2 + 13.6/kT) が最大の条件", rel(10.2 / (keVK * Tm), Ssaha(Tm) / (1 + Ssaha(Tm)) * (2.5 + 13.6 / (keVK * Tm)), 1e-3))

# ───────── 標準5：パルサーの生年月日
P, Pd, I = 0.0334, 4.2e-13, 1e38
tau_c = P / (2 * Pd)
check("標準5 P/(2Pdot) = 4.0e10 s = 1260 年", rel(tau_c, 3.98e10, 0.002) and rel(tau_c / yr, 1260, 0.002))
t_age = 950 * yr
P0 = math.sqrt(P**2 - 2 * P * Pd * t_age)
check("標準5 950 年なら生まれたときの周期 16.5 ms", rel(P0, 0.0165, 0.005))
E = lambda p: 0.5 * I * (2 * pi / p) ** 2
check("標準5 自転のエネルギー 7.2e42 J → 1.8e42 J、減った 5.4e42 J、今 4.5e31 W", rel(E(P0), 7.2e42, 0.01) and rel(E(P), 1.77e42, 0.01) and rel(E(P0) - E(P), 5.4e42, 0.01) and rel(4 * pi**2 * I * Pd / P**3, 4.45e31, 0.01))
mu0 = 4e-7 * pi
m_dip = math.sqrt(4.45e31 * 6 * pi * c**3 / (mu0 * (2 * pi / P) ** 4))
Bp = mu0 * m_dip / (2 * pi * 1.1e4**3)
check("標準5 磁気モーメント 3.8e27 A m²、極の磁場 5.7e8 T", rel(m_dip, 3.8e27, 0.01) and rel(Bp, 5.7e8, 0.01))
check("標準5 周期が 1 s になるのは 1.1e6 年後", rel(1 / (2 * P * Pd) / yr, 1.13e6, 0.005))
sol = solve_ivp(lambda t, y: [P * Pd / y[0]], (0, t_age), [P0], rtol=1e-10, atol=1e-14)
check("標準5 PPdot = 一定を時間で追っても、950年後に 0.0334 s", rel(sol.y[0, -1], P, 1e-6))

# ───────── 標準6：若い宇宙の、重すぎるブラックホール
t0E = sT * c / (4 * pi * G * mp)
check("標準6 σT c/(4πG m_p) = 1.42e16 s = 4.5e8 年", rel(t0E, 1.42e16, 0.003) and rel(t0E / yr, 4.5e8, 0.002))
tE = lambda eta: eta / (1 - eta) * t0E / yr
check("標準6 η=0.1 で e 倍に 5.0e7 年、100 → 1e9 M（ln 1e7 = 16.1）で 8.1e8 年", rel(tE(0.1), 5.0e7, 0.002) and rel(math.log(1e7), 16.1, 0.002) and rel(16.12 * tE(0.1), 8.06e8, 0.003))
H0i = 1.44e10
age7 = 2 / 3 / math.sqrt(0.31) * H0i * 8**-1.5
age7ex = H0i * 2 / (3 * math.sqrt(0.69)) * math.asinh(math.sqrt(0.69 / 0.31) * 8**-1.5)
check("標準6 z=7 の年齢 7.6e8 年（暗黒エネルギー込みでも 0.1% 以内で同じ。密度の比 230）", rel(age7, 7.6e8, 0.005) and rel(age7, age7ex, 0.001) and rel(0.31 * 512 / 0.69, 230, 0.001))
check("標準6 種が 1e5 M なら 4.6e8 年、η=0.057 なら 4.4e8 年、η=0.3 なら 3.1e9 年", rel(math.log(1e4) * tE(0.1), 4.6e8, 0.005) and rel(16.12 * tE(0.057), 4.4e8, 0.005) and rel(16.12 * tE(0.3), 3.1e9, 0.005))

# ───────── 標準7：暗すぎる超新星（z = 0.50。長さは c/H0 を単位）
cH = 2.998e5 / 70
zz = 0.5
Dmat = 2 * (1 - 1 / math.sqrt(1 + zz))
Demp = math.sinh(math.log(1 + zz))
Dlam = quad(lambda y: 1 / math.sqrt(0.31 * (1 + y) ** 3 + 0.69), 0, zz)[0]
check("標準7 D = ∫dz/H：物質だけ 0.367、空っぽ（k=−1、a ∝ t）sinh ln(1+z) = 0.417、暗黒エネルギー 0.69 で 0.439", rel(Dmat, 0.367, 0.001) and rel(Dmat, quad(lambda y: (1 + y) ** -1.5, 0, zz)[0], 1e-9) and rel(Demp, 0.417, 0.001) and rel(Dlam, 0.439, 0.002))
check("標準7 空っぽの宇宙：(1+z) sinh ln(1+z) = z + z²/2 = 0.625", rel(1.5 * Demp, zz + zz**2 / 2, 1e-12) and rel(1.5 * Demp, 0.625, 1e-12))
Dopen = math.sinh(math.sqrt(0.69) * quad(lambda y: 1 / math.sqrt(0.31 * (1 + y) ** 3 + 0.69 * (1 + y) ** 2), 0, zz)[0]) / math.sqrt(0.69)
check("標準7 物質 0.31 だけの開いた宇宙は、空っぽより近く（明るく）、観測には合わない", Dmat < Dopen < Demp)
mm = [-19.3 + 5 * math.log10((1 + zz) * d * cH * 1e6 / 10) for d in (Dmat, Demp, Dlam)]
check("標準7 (1+z)D は 2.36e3、2.68e3、2.82e3 Mpc、見かけの等級は 22.56、22.84、22.95", all(rel((1 + zz) * d * cH, v, 0.002) for d, v in zip((Dmat, Demp, Dlam), (2.36e3, 2.68e3, 2.82e3))) and all(abs(a - b) < 0.006 for a, b in zip(mm, (22.56, 22.84, 22.95))))
check("標準7 観測 22.95 は、物質だけより 0.39 等暗く（距離 1.20 倍）、空っぽより 0.11 等暗い（1.05 倍）", rel(22.95 - 22.56, 0.39, 0.001) and rel(10 ** (0.39 / 5), 1.20, 0.003) and rel(22.95 - 22.84, 0.11, 0.001) and rel(10 ** (0.11 / 5), 1.05, 0.003))
check("標準7 z=0.50 での H/H0：物質だけ 1.84、空っぽ 1.50、暗黒エネルギー 1.32", rel(1.5**1.5, 1.84, 0.002) and rel(math.sqrt(0.31 * 1.5**3 + 0.69), 1.32, 0.002))
check("標準7 (1+z)² を忘れると 0.88 等明るく見積もり、22.95 等は物質だけの宇宙より 1.27 等も暗いことになる", rel(5 * math.log10(1.5), 0.88, 0.002) and rel(22.95 - (22.56 - 0.88), 1.27, 0.001))

# ───────── 標準8：もう1種類のニュートリノ
g3, g4 = 1 + 2 * 7 / 8 + 3 * 7 / 8, 1 + 2 * 7 / 8 + 4 * 7 / 8
check("標準8 5.375 → 6.25（1.16 倍）、凍りつく温度は 1.16^{1/6} = 1.025 倍で 0.820 MeV", g3 == 5.375 and g4 == 6.25 and rel(g4 / g3, 1.163, 0.001) and rel((g4 / g3) ** (1 / 6), 1.0255, 0.0005) and rel(0.8 * (g4 / g3) ** (1 / 6), 0.820, 0.001))
r3, r4 = math.exp(-1.293 / 0.8), math.exp(-1.293 / 0.8204)
X3, X4 = r3 / (1 + r3), r4 / (1 + r4)
check("標準8 n/p 0.199 → 0.207、Xn 0.166 → 0.171", rel(r3, 0.199, 0.003) and rel(r4, 0.207, 0.002) and rel(X3, 0.166, 0.002) and rel(X4, 0.171, 0.003))
af3 = 1 + 3 * 7 / 8 * (4 / 11) ** (4 / 3)
af4 = 1 + 4 * 7 / 8 * (4 / 11) ** (4 / 3)
check("標準8 電子と陽電子が消えたあとは 1.68 → 1.91 で、同じ温度になる時刻は 0.94 倍（250 → 235 s）", rel(af3, 1.68, 0.002) and rel(af4, 1.91, 0.002) and rel(math.sqrt(af3 / af4), 0.939, 0.001) and rel(250 * math.sqrt(af3 / af4), 235, 0.002))
Y3, Y4 = 2 * X3 * math.exp(-250 / 880), 2 * X4 * math.exp(-235 / 880)
check("標準8 Y 0.249 → 0.262 で 0.013 増える（凍りつく温度 0.009、時刻 0.004）", rel(Y3, 0.249, 0.003) and rel(Y4, 0.262, 0.003) and rel(Y4 - Y3, 0.013, 0.03) and rel(2 * (X4 - X3) * math.exp(-250 / 880), 0.0086, 0.05) and rel(2 * X4 * (math.exp(-235 / 880) - math.exp(-250 / 880)), 0.0044, 0.05))
check("標準8 測定の誤差 0.003 の 4 倍あまり", rel((Y4 - Y3) / 0.003, 4.4, 0.05))

# ───────── 標準9：膨張から取り残された球
th, A, B = sp.symbols("theta A B", positive=True)
rr, tt = A * (1 - sp.cos(th)), B * (th - sp.sin(th))
rdot = sp.diff(rr, th) / sp.diff(tt, th)
rddot = sp.diff(rdot, th) / sp.diff(tt, th)
check("標準9 r = A(1−cosθ)、t = B(θ−sinθ) は r'' = −GM/r²（GM = A³/B²）を満たす", zero(sp.simplify(rddot + A**3 / B**2 / rr**2)))
ratio_ta = (3 * A**3 / B**2 / (4 * sp.pi * (2 * A) ** 3)) * 6 * sp.pi * (sp.pi * B) ** 2
check("標準9 広がりきったとき、まわりの 9π²/16 = 5.55 倍", zero(ratio_ta - 9 * sp.pi**2 / 16) and rel(float(ratio_ta), 5.55, 0.001))
check("標準9 半分に縮んで8倍、まわりは4分の1で、18π² = 178 倍", zero(ratio_ta * 32 - 18 * sp.pi**2) and rel(18 * pi**2, 178, 0.003))
ser = sp.series((1 - sp.cos(th)) ** 3 / (th - sp.sin(th)) ** 2, th, 0, 4).removeO()
check("標準9 はじめは密度の比が1（(1−cosθ)³/(θ−sinθ)² → 9/2）、ずれは θ² で育つ", zero(ser.subs(th, 0) - sp.Rational(9, 2)))
dl0 = sp.series(sp.Rational(9, 2) * (th - sp.sin(th)) ** 2 / (1 - sp.cos(th)) ** 3 - 1, th, 0, 4).removeO()
check("標準9 はじめの濃さのずれは 3θ²/20 で、t^{2/3} つまりスケール因子に比例して育つ", zero(dl0 - 3 * th**2 / 20))
Mcl = 5 * (1e6) ** 2 * 2 * Mpc / G
rhocl = Mcl / (4 * pi / 3 * (2 * Mpc) ** 3)
check("標準9 銀河団 2.3e15 M、平均の密度 4.7e-24 kg/m³、今の物質の平均の 1.8e3 倍", rel(Mcl / Ms, 2.3e15, 0.02) and rel(rhocl, 4.7e-24, 0.01) and rel(rhocl / (0.31 * 8.6e-27), 1760, 0.01))
check("標準9 (1+z)³ = 1760/178 = 9.9 で z ≈ 1.1、そのとき物質は暗黒エネルギーの 4.4 倍", rel(1760 / 178, 9.9, 0.005) and rel((1760 / 177.7) ** (1 / 3) - 1, 1.15, 0.01) and rel(0.31 * 9.9 / 0.69, 4.4, 0.02))

# ───────── 発展1：星になれるガス、なれないガス
K1 = (3 * pi**2) ** (2 / 3) * hbar**2 / (5 * me)
alp = lambda M: 0.48 * G * M ** (2 / 3)
bet = lambda mue: K1 / (mue * mu_u) ** (5 / 3)
Tmax = lambda M, mu, mue: mu * mp / kB * alp(M) ** 2 / (4 * bet(mue))
rs, al, be = sp.symbols("rho alpha beta", positive=True)
fT = al * rs ** sp.Rational(1, 3) - be * rs ** sp.Rational(2, 3)
rstar = sp.solve(sp.diff(fT, rs), rs)[0]
check("発展1 kT/(μm_p) = αρ^{1/3} − βρ^{2/3} は ρ = (α/2β)³ で最大 α²/(4β)、T=0 になる密度はその8倍", zero(rstar - (al / (2 * be)) ** 3) and zero(sp.simplify(fT.subs(rs, rstar) - al**2 / (4 * be))) and zero(sp.simplify(fT.subs(rs, 8 * (al / (2 * be)) ** 3))))
T1 = Tmax(Ms, 0.6, 1.2)
check("発展1 最高の温度 6.3e7 K × (M/M☉)^{4/3}（μ=0.6、μe=1.2）", rel(T1, 6.3e7, 0.01))
Mmin = (4e6 / T1) ** 0.75
check("発展1 4e6 K に届くのは 0.13 M 以上（くわしい計算では約 0.08 M）", rel(Mmin, 0.127, 0.02))
THe = Tmax(Ms, 4 / 3, 2.0)
MHe = (1e8 / THe) ** 0.75
check("発展1 ヘリウムの芯：3.3e8 K × (M/M☉)^{4/3}、1e8 K に届くのは 0.41 M 以上", rel(THe, 3.3e8, 0.01) and rel(MHe, 0.41, 0.01))
rhom = lambda M, mue: (alp(M) / (2 * bet(mue))) ** 3
xF = lambda r_, mue: hbar * (3 * pi**2 * r_ / (mue * mu_u)) ** (1 / 3) / (me * c)
print("   発展1 密度", rhom(Mmin * Ms, 1.2), rhom(MHe * Ms, 2.0), xF(rhom(Mmin * Ms, 1.2), 1.2), xF(rhom(MHe * Ms, 2.0), 2.0))
check("発展1 そのときの密度 6.4e5 と 8.7e7 kg/m³、電子の p_F/(m_e c) は 0.08 と 0.35（非相対論でよい）", rel(rhom(Mmin * Ms, 1.2), 6.4e5, 0.03) and rel(rhom(MHe * Ms, 2.0), 8.7e7, 0.03) and rel(xF(rhom(Mmin * Ms, 1.2), 1.2), 0.082, 0.03) and rel(xF(rhom(MHe * Ms, 2.0), 2.0), 0.355, 0.02))
check("発展1 最高の温度は M^{4/3} に比例、終わりの密度は M² に比例（R ∝ M^{-1/3}）", rel(Tmax(8 * Ms, 0.6, 1.2) / T1, 16, 1e-9) and rel(rhom(2 * Ms, 2.0) / rhom(Ms, 2.0), 4, 1e-9))
check("発展1 最高の温度では、縮退圧はガスの圧力とちょうど同じ（全体の半分）", zero(sp.simplify((be * rs ** sp.Rational(2, 3) / (al * rs ** sp.Rational(1, 3))).subs(rs, rstar) - sp.Rational(1, 2))))

# ───────── 発展2：光で支えられる星
c1 = pi / (4 * pi * 2.018) ** (2 / 3)
check("発展2 与える係数 0.364 は、本編 第7節の 2.018 と同じ計算の結果（π/(4π·2.018)^{2/3}）", rel(c1, 0.364, 0.001))
fac = arad / 3 * (0.6 * mp / kB) ** 4 * (0.364 * G) ** 3
M0 = fac**-0.5 / Ms
check("発展2 (1−β)/β⁴ = (a/3)(μm_p/k)⁴(0.364G)³M² = (M/50M☉)²", rel(M0, 50, 0.01))
bsol = lambda m: brentq(lambda b: 1 - b - (m / 50) ** 2 * b**4, 0.01, 1)
Lm = lambda m, kap=0.040: (1 - bsol(m)) * 4 * pi * G * m * Ms * c / kap / Ls
print("   発展2 β", {m: round(bsol(m), 4) for m in (1, 10, 50, 100, 200)}, {m: f"{Lm(m):.3g}" for m in (1, 10, 50, 100, 200)})
check("発展2 1−β：1 M 4.0e-4、10 M 0.035、50 M 0.28、100 M 0.43、200 M 0.57", rel(1 - bsol(1), 4.0e-4, 0.01) and rel(1 - bsol(10), 0.035, 0.02) and rel(1 - bsol(50), 0.276, 0.01) and rel(1 - bsol(100), 0.430, 0.02) and rel(1 - bsol(200), 0.569, 0.02))
check("発展2 L：軽い星で 13 L (M/M☉)³（κ=0.040）、50 M で 4.5e5 L、100 M で 1.4e6 L（M³ のままなら 1.3e7 L）", rel(Lm(1), 13, 0.02) and rel(Lm(50), 4.5e5, 0.02) and rel(Lm(100), 1.4e6, 0.02) and rel(Ledd(0.040) / Ls / 2500 * 1e6, 1.3e7, 0.02))
dlnL = lambda m: math.log(Lm(m * 1.001) / Lm(m)) / math.log(1.001)
check("発展2 100 M に M³ をそのまま使うと、エディントン光度の 4 倍。M/M0 = 2 で (1−β)/β⁴ = 4、β = 0.57", (100 / 50) ** 2 == 4 and rel(bsol(100), 0.572, 0.002) and rel((1 - 0.57) / 0.57**4, 4, 0.02))
check("発展2 L のべき：1 M で 3.0、50 M で 1.8、1000 M で 1.1", rel(dlnL(1), 3.0, 0.01) and rel(dlnL(50), 1.8, 0.01) and rel(dlnL(1000), 1.1, 0.03))
print("   発展2 べき", dlnL(1), dlnL(10), dlnL(50), dlnL(100), dlnL(1000))
b_, Ug, Ur, Omg = sp.symbols("beta U_g U_r Omega")
sE = sp.solve([2 * Ug + Ur + Omg, Ug - sp.Rational(3, 2) * b_ * (-Omg / 3), Ur - 3 * (1 - b_) * (-Omg / 3)], [Ug, Ur, Omg], dict=True)
Etot = (sp.Rational(3, 2) * b_ + 3 * (1 - b_)) * (-Omg / 3) + Omg
check("発展2 全エネルギー E = βΩ/2（ガスの U_g = β|Ω|/2、光の U_r = (1−β)|Ω|）", zero(Etot - b_ * Omg / 2))
check("発展2 100 M：β = 0.57 なので、ばらばらにするエネルギーは |Ω| の 28%（太陽ほどの星は 50%）", rel(bsol(100) / 2, 0.285, 0.02))

# ───────── 発展3：Ia型超新星は、なぜ同じ明るさか
mC, mO, mNi = 12.0, 15.994915, 55.942129
frac = 0.5 * 1 + 0.5 * mO / 16 - mNi / 56
check("発展3 炭素と酸素（半分ずつ）→ ニッケル56：質量の 8.7e-4、7.9e13 J/kg、1.0 M で 1.6e44 J", rel(frac, 8.74e-4, 0.003) and rel(frac * c**2, 7.86e13, 0.003) and rel(frac * c**2 * Ms, 1.56e44, 0.005))
Mch = 1.4 * Ms
vej = math.sqrt(2 * (1.56e44 - 0.5e44) / Mch)
check("発展3 残り 1.1e44 J で、飛び散る速さ 8.7e6 m/s", rel(vej, 8.7e6, 0.005))
tesc = math.sqrt(3 * 0.010 * Mch / (4 * pi * c * vej))
check("発展3 光が出てくる時刻 √(3κM/(4πcv)) = 1.6e6 s = 18 日、そのときの半径 1.4e13 m（約 93 au）", rel(tesc, 1.6e6, 0.01) and rel(tesc / day, 18.5, 0.01) and rel(vej * tesc, 1.39e13, 0.01) and rel(vej * tesc / au, 93, 0.01))
check("発展3 爆発の熱は断熱膨張で R に反比例：2e6 m から 7e6 倍で 1.6e44 → 2.2e37 J", rel(vej * tesc / 2e6, 7.0e6, 0.01) and rel(1.56e44 / (vej * tesc / 2e6), 2.2e37, 0.02))
NNi = 0.6 * Ms / (56 * mu_u)
l1, l2 = math.log(2) / (6.1 * day), math.log(2) / (77 * day)
E1, E2 = 1.7e6 * eV, 3.7e6 * eV


def Lrad(t):
    n1 = NNi * math.exp(-l1 * t)
    n2 = NNi * l1 / (l1 - l2) * (math.exp(-l2 * t) - math.exp(-l1 * t))
    return n1 * l1 * E1, n2 * l2 * E2


La, Lb = Lrad(tesc)
Lt = La + Lb
print("   発展3 L", La, Lb, Lt / Ls, 4.83 - 2.5 * math.log10(Lt / Ls), "e", math.exp(-l1 * tesc), math.exp(-l2 * tesc))
check("発展3 ニッケル56 の数 1.3e55、光度 1.2e36 W = 3.1e9 L、絶対等級 −18.9", rel(NNi, 1.28e55, 0.01) and rel(Lt, 1.19e36, 0.01) and rel(Lt / Ls, 3.1e9, 0.01) and rel(4.83 - 2.5 * math.log10(Lt / Ls), -18.9, 0.003))
check("発展3 与える値：2^{-18.5/6.1} = 0.12、2^{-18.5/77} = 0.85", rel(2 ** (-18.5 / 6.1), 0.122, 0.005) and rel(2 ** (-18.5 / 77), 0.847, 0.002))
check("発展3 途中の値：18.5 日で ニッケル 0.12、コバルトの割合 0.79", rel(math.exp(-l1 * tesc), 0.122, 0.02) and rel(l1 / (l1 - l2) * (math.exp(-l2 * tesc) - math.exp(-l1 * tesc)), 0.787, 0.01))
check("発展3 出てくる光 L t = 1.9e42 J は、爆発の熱の残り 2e37 J の約 1e5 倍", rel(Lt * tesc, 1.9e42, 0.01) and rel(Lt * tesc / 2.2e37, 8.7e4, 0.02))
check("発展3 ニッケルが 20% ちがうと 0.20 等、距離で 10%", rel(2.5 * math.log10(1.2), 0.20, 0.02) and rel(math.sqrt(1.2) - 1, 0.095, 0.01))
check("発展3 縮む前後の重力のエネルギー 1.5GM²/R（R=2e6 m）は 3.9e44 J で、ばらばらに要る 0.5e44 J の約8倍", rel(1.5 * G * Mch**2 / 2e6, 3.9e44, 0.01) and rel(3.9 / 0.5, 7.8, 0.01))

# ───────── 発展4：背景放射のむらの目盛りで、宇宙の形を量る（長さは c/H0 を単位、今の長さで）
xr, xe = 1 / 1101, 1 / 3400
Om, OL = 0.31, 0.69
rad = 180 / pi
F = lambda x: math.sqrt(x + xe)
s_num = lambda om: quad(lambda x: 1 / math.sqrt(om * (x + xe)), 0, xr)[0] / math.sqrt(3)
s = lambda om: 2 / math.sqrt(3 * om) * (F(xr) - math.sqrt(xe))
check("発展4 波が進む距離 (2/√(3Ωm))(√(xr+xe) − √xe)c/H0：Ωm=1 で 0.0203、0.31 で 0.0364", rel(s(1), s_num(1), 1e-6) and rel(s(1), 0.0203, 0.005) and rel(s(Om), 0.0364, 0.005))
Da = 2 * (math.sqrt(1 + xe) - F(xr))
th_a = s(1) / Da
check("発展4 (a) 平ら・物質だけ：距離 1.93、角 0.0105 rad = 0.60°。放射を忘れると 0.0179 rad = 1.03°", rel(Da, 1.931, 0.002) and rel(th_a, 0.0105, 0.005) and rel(th_a * rad, 0.60, 0.01) and rel(math.sqrt(xr) / math.sqrt(3) / (1 - math.sqrt(xr)) * rad, 1.03, 0.005))
Ok = 1 - Om
chi0 = math.acosh(1 + 2 * Ok / Om) - math.acosh(1 + 2 * Ok / Om * xr)
chi_num = quad(lambda x: math.sqrt(Ok) / math.sqrt(Om * x + Ok * x**2), xr, 1)[0]
Db = math.sinh(chi0) / math.sqrt(Ok)
check("発展4 (b) k=−1、Ωm=0.31 だけ：χ = 2.38 − 0.09 = 2.29、距離 5.9、角 0.0062 rad = 0.35°", rel(chi0, chi_num, 1e-6) and rel(chi0, 2.29, 0.002) and rel(math.acosh(1 + 2 * Ok / Om), 2.38, 0.002) and rel(Db, 5.9, 0.005) and rel(s(Om) / Db, 0.0062, 0.01) and rel(s(Om) / Db * rad, 0.35, 0.02))
Dc = quad(lambda x: 1 / math.sqrt(Om * (x + xe) + OL * x**4), xr, 1)[0]
check("発展4 (c) 平ら・暗黒エネルギー 0.69：与える距離 3.1、角 0.0117 rad = 0.66〜0.67°", rel(Dc, 3.13, 0.005) and rel(s(Om) / 3.1, 0.0117, 0.01) and 0.655 < s(Om) / Dc * rad < 0.675 + 0.005)
check("発展4 与える値：arcosh 5.45 = 2.38、arcosh 1.0040 = 0.090、sinh 2.29 = 4.89、√(xr+xe) = 0.0347、√xe = 0.0171、√0.69 = 0.831", rel(1 + 2 * Ok / Om, 5.45, 0.001) and rel(math.acosh(5.45), 2.38, 0.001) and rel(1 + 2 * Ok / Om * xr, 1.0040, 0.0001) and rel(math.acosh(1 + 2 * Ok / Om * xr), 0.090, 0.002) and rel(math.sinh(2.29), 4.89, 0.001) and rel(F(xr), 0.0347, 0.002) and rel(math.sqrt(xe), 0.0171, 0.005) and rel(math.sqrt(0.69), 0.831, 0.001))
check("発展4 観測 0.60° とのずれ：(a) 1% 以内、(b) 0.59 倍、(c) 1.1 倍", rel(th_a * rad / 0.60, 1.0, 0.01) and rel(s(Om) / Db * rad / 0.60, 0.59, 0.02) and rel(s(Om) / Dc * rad / 0.60, 1.11, 0.02))
check("発展4 (b) で放射を距離の計算に入れても 0.35° のまま（1% ほど）", rel(quad(lambda x: math.sqrt(Ok) / math.sqrt(Om * (x + xe) + Ok * x**2), xr, 1)[0], chi0, 0.02))

# ───────── 総合1：星のとなりで光る、見えない相棒
d1 = 1 / 0.50e-3 * pc
mabs = 13.7 - 5 * math.log10(2000 / 10)
Lc = 10 ** (0.4 * (4.83 - mabs))
Tc_ = 2.898e-3 / 361e-9
Rc_ = math.sqrt(Lc) * (Ts / Tc_) ** 2
check("総合1(1) 2.0 kpc、絶対等級 2.2、光度 11 L、8.0e3 K、半径 1.7 R", rel(d1 / pc, 2000, 1e-6) and rel(mabs, 2.2, 0.005) and rel(Lc, 11.3, 0.01) and rel(Tc_, 8.03e3, 0.002) and rel(Rc_, 1.74, 0.01))
check("総合1(2) 質量 11.3^{1/3.5} = 2.0 M、寿命 1.8e9 年", rel(11.3 ** (1 / 3.5), 2.0, 0.003) and rel(1e10 * 2**-2.5, 1.8e9, 0.02))
Pb = 1.5 * day
fm = (1.15e5) ** 3 * Pb / (2 * pi * G) / Ms
check("総合1(3) K³P/(2πG) = 0.236 M、M1 = 1.4 で 1.4³/3.4² = 0.237", rel(fm, 0.236, 0.003) and rel(1.4**3 / 3.4**2, 0.237, 0.002))
M1s = brentq(lambda m: m**3 / (m + 2) ** 2 - fm, 0.1, 10)
asep = (3.4 * (1.5 / 365.25) ** 2) ** (1 / 3) * au
check("総合1(3) 解は 1.4 M、2つの星の間隔 5.8e9 m = 8.3 R", rel(M1s, 1.40, 0.01) and rel(asep, 5.77e9, 0.005) and rel(asep / Rs, 8.3, 0.005))
GMn = G * 1.4 * Ms
check("総合1(4) 0.10 s で回って飛び散らない半径は 360 km 以下", rel((GMn * 0.1**2 / (4 * pi**2)) ** (1 / 3), 3.6e5, 0.005))
LX = 4.2e-11 * 4 * pi * d1**2
Md = LX * 1.1e4 / GMn
check("総合1(5) X線の光度 2.0e30 W = エディントン光度 1.8e31 W の 11%、落ちる質量 1.2e14 kg/s = 1.9e-9 M/年", rel(LX, 2.0e30, 0.01) and rel(1.4 * 1.26e31, 1.76e31, 0.005) and rel(LX / 1.76e31, 0.114, 0.01) and rel(Md, 1.19e14, 0.01) and rel(Md * yr / Ms, 1.9e-9, 0.01))
Rb = math.sqrt(1.8e31 / (4 * pi * sig * 2.1e7**4))
check("総合1(6) 1.8e31 W、2.1e7 K の黒体の半径 11 km", rel(Rb, 1.14e4, 0.005))
mass3h = Md * 3 * 3600
check("総合1(7) 3.0 時間にたまる 1.3e18 kg、2.0e32 J なら 1.6e14 J/kg = 静止エネルギーの 0.17%", rel(mass3h, 1.28e18, 0.01) and rel(2.0e32 / mass3h, 1.56e14, 0.01) and rel(2.0e32 / mass3h / c**2, 0.00173, 0.01))
check("総合1(7) ヘリウム → ニッケル56 は 0.17%（1.5e14 J/kg）、水素なら 0.71%。待つあいだの X線は爆発の約 110 倍", rel((14 * 4.002603 - mNi) / (14 * 4.002603), 0.00168, 0.005) and rel(0.00168 * c**2, 1.5e14, 0.01) and rel(LX * 1.08e4 / 2.0e32, 110, 0.02))
check("総合1(8) 0.6〜1.1 M 足されるのは 3e8〜6e8 年後", rel(0.6 / 1.9e-9, 3.2e8, 0.02) and rel(1.1 / 1.9e-9, 5.8e8, 0.02))
check("総合1(6) 爆発の頂点を 1.4 M のエディントン光度とみれば、距離は 2.0 kpc（F = 3.8e-10 W/m²）", rel(math.sqrt(1.76e31 / (4 * pi * 3.76e-10)) / pc, 1.98e3, 0.01) and rel(1.8e31 / (4 * pi * d1**2), 3.76e-10, 0.005))

# ───────── 総合2：コップ1杯の水の来歴（180 g = 10 mol）
NA = 6.022e23
nb0 = 0.25
T4 = 0.07e6 / keVK
nb4 = nb0 * (T4 / 2.725) ** 3
check("総合2(1) 8.1e8 K のとき 6.6e24 個/m³、0.011 kg/m³（空気 1.2 の約 1/110）、180 g は 16 m³", rel(T4, 8.1e8, 0.005) and rel(nb4, 6.6e24, 0.01) and rel(nb4 * mp, 0.0111, 0.01) and rel(1.2 / (nb4 * mp), 108, 0.01) and rel(0.18 / (nb4 * mp), 16, 0.02))
rhorad4 = 1.68 * arad * T4**4 / c**2
check("総合2(1) そのとき放射の密度は 6e3 kg/m³ で、物質の 5e5 倍", rel(rhorad4, 6.2e3, 0.02) and rel(rhorad4 / (nb4 * mp), 5.6e5, 0.03))
check("総合2(1) 別の道：3/(32πG t²)、t = 270 s でも 6.1e3 kg/m³", rel(3 / (32 * pi * G * 270**2), 6.1e3, 0.01))
nbr = nb0 * 1101**3
lfree = 1 / (nbr * sT)
ctr = 3.8e5 * ly
check("総合2(2) z=1100：3.3e8 個/m³、電離したままなら平均自由行程 4.5e19 m = 4.8e3 光年", rel(nbr, 3.3e8, 0.015) and rel(lfree, 4.5e19, 0.005) and rel(lfree / ly, 4.76e3, 0.01))
check("総合2(2) 透明になるのは電離度が 1/80 = 0.0125 を下まわるとき（38万光年とくらべる）", rel(lfree / ctr, 0.0125, 0.005))


def saha_x(T, eta=6.1e-10):
    kT = keVK * T
    rhs = pi**2 / (2 * 1.202 * eta) * (511e3 / (2 * pi * kT)) ** 1.5 * math.exp(-13.6 / kT)
    return (-rhs + math.sqrt(rhs**2 + 4 * rhs)) / 2


T_dec = brentq(lambda T: saha_x(T) - 0.0125, 2500, 4000)
print("   サハの式で x = 0.0125 の温度", T_dec)
check("総合2(2) サハの式で x = 0.0125 になるのは 3.1e3 K（x=1/2 の 3760 K より低く、約 3000 K に近い）", rel(T_dec, 3.14e3, 0.005) and rel(saha_x(3760), 0.5, 0.03))
NO = 10 * NA
Qpp = (4 * 1.007825 - 4.002603) * uMeV
QO = (16 * 1.007825 - mO) * uMeV
QOg = (12 * 1.007825 + 4.002603 - mO) * uMeV
check("総合2(3) 水素12個とヘリウム4 1個 → 酸素16：94.7 MeV、ヘリウムにする段 3×26.73 = 80.2 MeV（85%）、ヘリウム4つ → 酸素 14.4 MeV", rel(QOg, 94.7, 0.001) and rel(3 * Qpp, 80.2, 0.001) and rel(3 * Qpp / QOg, 0.85, 0.005) and rel((4 * 4.002603 - mO) * uMeV, 14.4, 0.004))
check("総合2(3) コップの酸素（6.0e24 個、160 g）を作るとき 9.1e13 J。水を 80 K 温める 6.0e4 J の 1.5e9 倍", rel(NO, 6.02e24, 0.001) and rel(NO * mO * mu_u, 0.160, 0.002) and rel(NO * QOg * 1e6 * eV, 9.1e13, 0.005) and rel(0.18 * 4.19e3 * 80, 6.0e4, 0.01) and rel(9.13e13 / 6.03e4, 1.5e9, 0.01))
check("総合2(3) 20 M の星の寿命 5.6e6 年", rel(1e10 * 20**-2.5, 5.6e6, 0.005))
v5 = math.sqrt(2 * 3e44 / (10 * Ms))
rsw = (3 * 10 * Ms / (4 * pi * 1e6 * mp)) ** (1 / 3)
check("総合2(4) 3e46 J の 1% で 10 M を飛ばす速さ 5.5e6 m/s、同じ質量のガス（1 cm³ に陽子1個）を集める半径 4.6 pc、時間 約 800 年", rel(v5, 5.5e6, 0.005) and rel(rsw / pc, 4.6, 0.005) and rel(rsw / v5 / yr, 820, 0.01))
Rcl = 2.3 * mp * G * Ms / (5 * kB * 10)
rhc = Ms / (4 * pi / 3 * Rcl**3)
tff = math.sqrt(3 * pi / (32 * G * rhc))
check("総合2(5) 10 K・1 M の雲がつり合う半径 7.4e14 m = 4.9e3 au、太陽の 1.1e6 倍、落ちる時間 6e4 年", rel(Rcl, 7.4e14, 0.005) and rel(Rcl / au, 4.95e3, 0.005) and rel(Rcl / Rs, 1.06e6, 0.01) and rel(tff / yr, 6.2e4, 0.02))
Vw = 0.18 / (nb0 * mp)
check("総合2(6) 今の宇宙で 180 g の取り分は 4.3e26 m³（1辺 7.5e8 m、地球と月の距離の約2倍）", rel(Vw, 4.3e26, 0.005) and rel(Vw ** (1 / 3), 7.55e8, 0.005) and rel(Vw ** (1 / 3) / 3.84e8, 1.97, 0.005))
check("総合2(6) その中の暗黒物質 0.96 kg、暗黒エネルギー 2.5 kg、背景放射 0.2 g・1.8e35 個", rel(0.18 * (0.31 - 0.049) / 0.049, 0.96, 0.005) and rel(rhoL * Vw, 2.55, 0.01) and rel(ucmb / c**2 * Vw, 2.0e-4, 0.02) and rel(4.1e8 * Vw, 1.76e35, 0.01))
check("総合2(6) z=1100 では 180 g が 3.2e17 m³（1辺 690 km）", rel(Vw / 1101**3, 3.2e17, 0.01) and rel((Vw / 1101**3) ** (1 / 3), 6.86e5, 0.005))
check("総合2(7) 分子1つに陽子10・中性子8。酸素の8個の中性子のうち2個は宇宙のはじめの生き残り、6個は星の中で陽子から", 2 + 8 == 10 and 12 + 4 == 16 and 8 - 2 == 6 and rel(4 / 16, 0.25, 1e-9))
check("総合2(7) そのとき出たニュートリノは、コップ全体で 6×6.0e24 = 3.6e25 個", rel(6 * NO, 3.6e25, 0.005))
check("総合2(8) 16 m³ → 4.3e26 m³ は 2.7e25 倍、コップの水 1.8e-4 m³ は今の取り分の 2.4e30 分の1", rel(Vw / 16.2, 2.65e25, 0.01) and rel(Vw / 1.8e-4, 2.4e30, 0.01) and rel(nb4 / nb0, 2.65e25, 0.01))
check("総合2(8) 時刻：270 s、1.2e13 s（38万年）、4.4e17 s（138億年）", rel(3.8e5 * yr, 1.2e13, 0.001) and rel(1.38e10 * yr, 4.4e17, 0.011))

# ───────── 読み物 第58巻（/tmp/plans/r58.md）の数
check("読み物1章 シリウス：1361 W/m² の太陽と比べる距離 2.64 pc = 5.4e5 au", rel(2.64 * pc / au, 5.4e5, 0.01))
check("読み物1章 太陽の光度を 1 au の球で：4π(1.496e11)² × 1361 = 3.8e26 W", rel(4 * pi * au**2 * 1361, 3.83e26, 0.002))
check("読み物1章 100 W の電球を 10 m と 20 m で：0.080 と 0.020 W/m²", rel(100 / (4 * pi * 100), 0.080, 0.006) and rel(100 / (4 * pi * 400), 0.020, 0.006))
check("読み物1章 ベテルギウス √(1e5)×(5772/3600)² = 810 ≈ 800 倍", rel(math.sqrt(1e5) * (Ts / 3600) ** 2, 813, 0.002))
check("読み物2章 太陽は支えがなければ約 30 分でつぶれる", rel(math.sqrt(3 * pi / (32 * G * 1.41e3)) / 60, 29.5, 0.01))
check("読み物2章 衛星：全エネルギー −10 が −11 になると、運動 10 → 11、位置 −20 → −22", 10 - 20 == -10 and 11 - 22 == -11)
check("読み物2章 重力だけなら約 1000 万年", rel(Egas / Ls / yr, 1e7, 0.07))
check("読み物3章 歩幅 1.8 cm、7e8 m まで：1.5e21 歩、2.7e19 m、9e10 s = 2.9e3 年", rel((Rs / 0.018) ** 2, 1.5e21, 0.01) and rel(Rs**2 / 0.018, 2.7e19, 0.01) and rel(Rs**2 / 0.018 / c / yr, 2.85e3, 0.01))
check("読み物3章 100 歩で 10 歩ぶん", math.sqrt(100) == 10)
check("読み物3章 1 kg あたり：太陽 1.9e-4 W、人 1.4 W（約 7000 倍）", rel(Ls / Ms, 1.92e-4, 0.005) and rel(100 / 70, 1.43, 0.005) and rel(100 / 70 / (Ls / Ms), 7400, 0.01))
check("読み物3章 10% × 0.7% で約 100 億年", rel(0.1 * 0.0071 * Ms * c**2 / Ls / yr, 1.05e10, 0.01))
check("読み物3章 1.01^4 = 1.04、1.01^20 = 1.22", rel(1.01**4, 1.04, 0.001) and rel(1.01**20, 1.22, 0.001))
check("読み物4章 10倍重い星：燃料10倍・光度 3200 倍で寿命 1/320 → 約 3000 万年", rel(10**3.5, 3160, 0.002) and rel(1e10 * 10**-2.5, 3.2e7, 0.02))
check("読み物4章 角砂糖（1 cm³）：白色矮星 2.4 t、中性子星 5e8 t（5億トン）", rel(2.4e9 * 1e-6, 2.4e3, 1e-9) and rel(1.4 * Ms / (4 * pi / 3 * 1.1e4**3) * 1e-6, 5.0e11, 0.01))
check("読み物4章 静止エネルギーのうち：核融合 0.7%、降着 5.7%、約 8 倍", rel(5.7 / 0.71, 8.0, 0.01))
Mch_c = 2.018 * math.sqrt(3 * pi) / 2
check("読み物4章 質量の上限：3.1(ℏc/G)^{3/2}/(2m_u)² = 1.46 M", rel(Mch_c, 3.1, 0.002) and rel(Mch_c * (hbar * c / G) ** 1.5 / (2 * mu_u) ** 2 / Ms, 1.46, 0.01))
check("読み物3章 まっすぐなら 2.3 秒", rel(Rs / c, 2.32, 0.002))
check("読み物6章 昔（z=1100）の割合：物質 + 放射 + 暗黒エネルギー、暗黒エネルギーは 1e-9 ほど", rel(0.69 / (0.31 * 1101**3), 1.7e-9, 0.02))
check("読み物5章 100 Mpc で 7000 km/s、200 Mpc で 14000 km/s、どちらも 140 億年", 70 * 100 == 7000 and rel(3.086e22 / 7e4 / yr, 1.40e10, 0.003))
check("読み物5章 z=1100 で 3000 K", rel(2.725 * 1101, 3000, 0.001))
check("読み物5章 16 個のうち中性子 2・陽子 14 → ヘリウム4 が 1 個（質量4）、4/16 = 1/4", 2 / 14 == 1 / 7 and 4 / 16 == 0.25)
check("読み物5章 光子は 1 cm³ に 410 個、陽子1個に 16 億個", rel(2 * 1.202 / pi**2 * (kB * 2.725 / (hbar * c)) ** 3 / 1e6, 410, 0.01) and rel(1 / 6.1e-10, 1.6e9, 0.03))
check("読み物6章 太陽系：30 au の海王星は 1 au の地球の 1/√30 = 0.18 倍（30 km/s → 5.4 km/s）", rel(1 / math.sqrt(30), 0.183, 0.005) and rel(29.8 / math.sqrt(30), 5.4, 0.01))
check("読み物6章 平らな回転曲線：2倍遠くなら中の質量も2倍", rel(230**2 * 16.4 / (230**2 * 8.2), 2, 1e-9))
check("読み物6章 8.2 kpc の中 1.0e11 M、光る星は全部で 6e10 M", rel((2.3e5) ** 2 * 8.2e3 * pc / G / Ms, 1.0e11, 0.02))
check("読み物6章 割合 5 + 26 + 69 = 100、暗黒物質はふつうの物質の約5倍", 5 + 26 + 69 == 100 and rel(26 / 5, 5.2, 1e-9))

print("NG の数:", ng)
sys.exit(1 if ng else 0)
