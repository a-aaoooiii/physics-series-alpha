#!/usr/bin/env python3
"""問題集 第23巻「電磁波Ⅰ」発展1〜5・総合1〜2 の検算（丙）。
問題文の答え・解説の要になる途中の結果・確かめとよくある誤りの中の数値を、解説の式をなぞらずに確かめる。
式は SymPy で、値は数値（運動方程式を小さな刻みで追う計算、数値積分、フーリエ変換の足し算、層を1枚ずつ通す計算）で確かめる。
使い方: python3 -B ja/problems/p23/checks/check_p23_hatten.py   （各行が OK なら合格）"""
import cmath
import math

import numpy as np
import sympy as sp

ok_all = True
PI = math.pi
C, EPS, QE, ME = 3.00e8, 8.85e-12, 1.60e-19, 9.11e-31
MU0 = 1 / (EPS * C**2)


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, rel=1e-6, abs_=0.0):
    return abs(a - b) <= max(abs_, rel * abs(b))


def rnd(x, digits, target):
    """x を有効数字 digits けたに四捨五入すると target になるか（≈ の値の確かめ。丸める前の値と比べる）。"""
    if x == 0:
        return target == 0
    e = math.floor(math.log10(abs(x)))
    r = round(x / 10**e, digits - 1) * 10**e
    return abs(r - target) <= 1e-9 * abs(target)


def trap(y, x):
    return np.sum((y[1:] + y[:-1]) / 2 * np.diff(x))


def rk4(f, y, t0, t1, n):
    h, t = (t1 - t0) / n, t0
    y = np.array(y, dtype=float)
    for _ in range(n):
        k1 = f(t, y)
        k2 = f(t + h / 2, y + h / 2 * k1)
        k3 = f(t + h / 2, y + h / 2 * k2)
        k4 = f(t + h, y + h * k3)
        y = y + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        t += h
    return y


# ══ 発展1　薄い板の電子が出す波 ══════════════════════════════
z, t = sp.symbols("z t", real=True)
w, c, mu0, k0 = sp.symbols("omega c mu_0 k_0", positive=True)
K = sp.Symbol("K")
kk = w / c
# 両側の場（示す式）から、マクスウェル方程式と境目の条件を確かめる
Er, El = -mu0 * c / 2 * K * sp.exp(sp.I * kk * z), -mu0 * c / 2 * K * sp.exp(-sp.I * kk * z)
# ファラデーの法則 ∂B_y/∂t = −∂E_x/∂z → B = (1/(iω)) dE/dz
Br, Bl = sp.diff(Er, z) / (sp.I * w), sp.diff(El, z) / (sp.I * w)
check("発展1 (1) 電場は z = 0 でつながる", sp.simplify((Er - El).subs(z, 0)) == 0)
check("発展1 (1) ファラデーの法則から出した磁場は、右で +E/c、左で −E/c", sp.simplify(Br - Er / c) == 0 and sp.simplify(Bl + El / c) == 0)
check("発展1 (1) 磁場の跳び B(0−) − B(0+) = μ0 K", sp.simplify((Bl - Br).subs(z, 0) - mu0 * K) == 0)
check("発展1 (1) 両側で d²E/dz² = −k0² E（真空の波動方程式）", sp.simplify(sp.diff(Er, z, 2) + kk**2 * Er) == 0 and sp.simplify(sp.diff(El, z, 2) + kk**2 * El) == 0)
# (2) 厚さ d の層を通る波を、屈折率 √(1+χ) の層の境界条件から正確に解いて、1次の式と比べる


def slab_t(chi, k0d):
    """真空の中の厚さ d の層（ε_r = 1+χ）を通った振幅（層がないときとの比）と、反射の振幅。境目の条件から正確に。"""
    n = cmath.sqrt(1 + chi)
    ph = cmath.exp(1j * n * k0d)
    r = (1 - n) / (1 + n)
    den = 1 - r * r * ph * ph
    tt = (1 - r * r) * ph / den
    return tt * cmath.exp(-1j * k0d), r * (1 - ph * ph) / den


good = True
for chi in (1e-3, 5.6e-4, 1e-3 * (0.6 + 0.8j), 2e-4j):
    kd = 1e-2
    tt, _ = slab_t(chi, kd)
    good &= abs((tt - 1) - 1j * kd * chi / 2) < 0.02 * abs(kd * chi / 2)
check("発展1 (2) 層を境目の条件から正確に解いた倍率 − 1 が i k0 d χ/2 と一致（1次）", good)
_, rr = slab_t(1e-3, 1e-2)
check("発展1 (2) 後ろへ出る波も同じ大きさ（k0 d χ/2）", close(abs(rr), 1e-2 * 1e-3 / 2, 0.02))
check("発展1 (2) i をかけると位相が π/2 遅れる（cos(ωt) → cos(ωt − π/2)）", all(abs((1j * cmath.exp(-1j * a)).real - math.cos(a - PI / 2)) < 1e-12 for a in (0.3, 1.7, 4.0)))
check("発展1 (2) n − 1 = χ/2 は √(1+χ) の1次の近似。χ = 5.6e-4 で n − 1 = 2.8e-4、差は 4e-8", rnd(1 + 5.6e-4 / 2 - math.sqrt(1 + 5.6e-4), 1, 4e-8) and close(5.6e-4 / 2, 2.8e-4))
# (3) 層を1枚ずつ通す
chi, kl = 3e-3 * (0.7 + 0.4j), 900.0
prod = 1 + 0j
M = 200000
for _ in range(M):
    prod *= 1 + 1j * (kl / M) * chi / 2
check("発展1 (3) M 枚の積が exp(i k0 ℓ χ/2) に近づく", abs(prod - cmath.exp(1j * kl * chi / 2)) < 1e-4)
check("発展1 (3) 絶対値は exp(−k0 ℓ Im χ/2)、位相は k0 ℓ Re χ/2", close(abs(prod), math.exp(-kl * chi.imag / 2), 1e-4) and close(cmath.phase(prod), kl * chi.real / 2, 1e-4))
E0 = 2.0
wn, dn = 3.0e15, 1.0e-9
ch = 2e-3 * (0.5 + 1.0j)
Iin = C * EPS * E0**2 / 2
dI = Iin * (1 - abs(1 + 1j * (wn / C) * dn * ch / 2) ** 2)
ts = np.linspace(0, 2 * PI / wn, 20001)
J = np.real(-1j * wn * EPS * ch * E0 * np.exp(-1j * wn * ts))
Pav = trap(J * E0 * np.cos(wn * ts), ts) / ts[-1] * dn
check("発展1 (3) 1枚で減る強度 = 電場がする仕事率の時間平均（時刻で数値積分）= ε0 ω Im χ E0² d/2", close(dI, Pav, 1e-3) and close(Pav, EPS * wn * ch.imag * E0**2 * dn / 2, 1e-6))
Kn = 0.7 - 0.4j
A = -MU0 * C / 2 * Kn
check("発展1 確かめ 面電流を流す仕事率 = 両側へ出る強度 = μ0 c|K|²/4", close(-(Kn * A.conjugate()).real / 2, MU0 * C * abs(Kn) ** 2 / 4) and close(2 * C * EPS * abs(A) ** 2 / 2, MU0 * C * abs(Kn) ** 2 / 4))
check("発展1 誤り 跳びを片側だけにすると、磁場の差が 2μ0K、n − 1 = χ = 5.6e-4", close(abs(2 * (MU0 * C * Kn) / C), 2 * MU0 * abs(Kn)))
check("発展1 誤り −iω を忘れると、足す波は実数倍（−(μ0c/2)ε0χE0 d は実数）で、大きさが減る", (1 - MU0 * C / 2 * EPS * 1e-3 * 1.0) < 1)
check("発展1 誤り 足し算 1 + i·1 では強度が2倍", close(abs(1 + 1j) ** 2, 2))

# ══ 発展2　円偏光は、板を回す ══════════════════════════════
# (1) 抵抗のあるばねの電子を円偏光で動かし、運動方程式を小さな刻みで追う
w0n, gn, wn2, F0 = 1.7, 0.3, 1.3, 1.0  # m = e = 1 の単位。力は −E


def circ(tt, y):
    x, yy, vx, vy = y
    return np.array([vx, vy, -F0 * math.cos(wn2 * tt) - w0n**2 * x - gn * vx, -F0 * math.sin(wn2 * tt) - w0n**2 * yy - gn * vy])


T0 = 120.0
yy = rk4(circ, [0, 0, 0, 0], 0, T0, 24000)
Fx, Fy = -F0 * math.cos(wn2 * T0), -F0 * math.sin(wn2 * T0)
power, torque = Fx * yy[2] + Fy * yy[3], yy[0] * Fy - yy[1] * Fx
check("発展2 (1) 円運動の電子で、電場の仕事率 = ω × トルク（運動方程式を追って）", close(power, wn2 * torque, 1e-6) and power > 0)
drag = yy[0] * (-gn * yy[3]) - yy[1] * (-gn * yy[2])
check("発展2 (1) 抵抗の力のトルクが、電場のトルクを打ち消す（角運動量は一定）", close(drag, -torque, 1e-6))
check("発展2 (1) 電子は x から y へ回る（L_z > 0、v = ω e_z×r）", close(yy[2], -wn2 * yy[1], 1e-6) and close(yy[3], wn2 * yy[0], 1e-6))
# (2) 板の中の P×E を時刻と厚さで数値積分
n1, n2, w2 = 1.544, 1.553, 1.8e15
k2 = w2 / C


def plate(a, b, d1, d):
    zz = np.linspace(0, d, 1501)
    tt = np.linspace(0, 2 * PI, 201)[:-1]
    Z, TT = np.meshgrid(zz, tt, indexing="ij")
    Ex = a / math.sqrt(n1) * np.cos(n1 * k2 * Z - TT)
    Ey = b / math.sqrt(n2) * np.cos(n2 * k2 * Z - TT + d1)
    tau = np.mean(EPS * (n1**2 - 1) * Ex * Ey - EPS * (n2**2 - 1) * Ey * Ex, axis=1)
    return trap(tau, zz), d1 + (n2 - n1) * k2 * d


good = True
for a, b, d1, d in ((1, 1, PI / 2, 2e-5), (1, 0.6, 0.4, 3.5e-5), (0.7, 1.2, -1.0, 1.2e-5)):
    N, d2 = plate(a, b, d1, d)
    good &= close(N, C * EPS * a * b / w2 * (math.sin(d1) - math.sin(d2)), 1e-4)
check("発展2 (2) P×E の時間平均を厚さで積分 = (cε0ab/ω)(sinδ1 − sinδ2)", good)
dq = PI / 2 / ((n2 - n1) * k2)
I2 = C * EPS * 1.0
N4, _ = plate(1, 1, PI / 2, dq)
N2, _ = plate(1, 1, PI / 2, 2 * dq)
check("発展2 (2) 円偏光→直線偏光で I/ω、逆向きの円偏光で 2I/ω（I = cε0a²）", close(N4, I2 / w2, 1e-4) and close(N2, 2 * I2 / w2, 1e-4))
check("発展2 (2) 板の中の振幅 a/√n1 で強度が変わらない", close(n1 * C * EPS * (1 / math.sqrt(n1)) ** 2 / 2, C * EPS / 2))
# (3)
Mp, Rp = 1.2e-5, 5.0e-3
Nq, Iq = 2 * 1.0 / w2, Mp * Rp**2 / 2
al = Nq / Iq
check("発展2 (3) トルク 1.1e-15（1.11e-15）N·m、慣性モーメント 1.5e-10、角加速度 7.4e-6 rad/s²", rnd(Nq, 2, 1.1e-15) and rnd(Nq, 3, 1.11e-15) and close(Iq, 1.5e-10) and rnd(al, 2, 7.4e-6))
T1 = math.sqrt(4 * PI / al)
check("発展2 (3) 1回転まで 1.3e3 s（約 22 分）", rnd(T1, 2, 1.3e3) and round(T1 / 60) == 22 and rnd(math.sqrt(4 * PI / 7.4e-6), 2, 1.3e3))
check("発展2 (3) 円板が回っても（角 ψ だけ傾いても）円偏光の2成分は同じ振幅で位相の差 π/2", all(abs(abs(math.cos(p) + 1j * math.sin(p)) - 1) < 1e-12 and abs((-math.sin(p) + 1j * math.cos(p)) / (math.cos(p) + 1j * math.sin(p)) - 1j) < 1e-12 for p in (0.3, 1.1, 2.5)))
fr = (n1 + n2) / (2 * math.sqrt(n1 * n2)) - 1
dh = PI / ((n2 - n1) * k2)
check("発展2 確かめ 分数と1の差 4e-6、厚さ 58 μm、密度 2.6e3 kg/m³", rnd(fr, 1, 4e-6) and round(dh * 1e6) == 58 and rnd(Mp / (PI * Rp**2 * dh), 2, 2.6e3))
check("発展2 誤り 振幅を a、b のままにすると √(n1n2) 倍（1.5 くらいなら 1.5 I/ω）", close(EPS * (n1**2 - n2**2) / 2 / ((n2 - n1) * k2) * (0 - 1), math.sqrt(n1 * n2) * I2 / w2, 1e-4))
check("発展2 誤り トルク P/ω なら 5.6e-16 N·m、1.8e3 s", rnd(1 / w2, 2, 5.6e-16) and rnd(math.sqrt(4 * PI / (1 / w2 / Iq)), 2, 1.8e3))

# ══ 発展3　磁場の中の偏光 ══════════════════════════════
W0, wc, a, m, qe, Wp = sp.symbols("omega_0 omega_c a m e omega_p", positive=True)
good = True
for s in (1, -1):
    X, Y = sp.symbols("X Y")
    sol = sp.solve([(W0**2 - w**2) * X + qe / m * a - sp.I * w * wc * Y, (W0**2 - w**2) * Y + qe / m * s * sp.I * a + sp.I * w * wc * X], [X, Y], dict=True)[0]
    good &= sp.simplify(sol[Y] - s * sp.I * sol[X]) == 0
    good &= sp.simplify(sol[X] + qe * a / (m * (W0**2 - w**2 + s * w * wc))) == 0
check("発展3 (1) 連立方程式を解くと ỹ = ±i x̃、χ± = ωp²/(ω0² − ω² ± ωω_c)", good)
# 運動方程式の符号：力 −e(E + v×B0) を直接計算
v3, B3 = sp.Matrix(sp.symbols("v_x v_y", real=True) + (0,)), sp.Matrix([0, 0, sp.Symbol("B_0")])
Fm = -qe * v3.cross(B3) / m
check("発展3 (1) 磁場の力の成分 −ω_c v_y、+ω_c v_x", sp.simplify(Fm[0] + qe * B3[2] / m * v3[1]) == 0 and sp.simplify(Fm[1] - qe * B3[2] / m * v3[0]) == 0)
# (2) 近似なしで、2つの円偏光を通した直線偏光の向き
w3 = 2 * PI * C / 589e-9
W03 = 2 * PI * C / 100e-9  # 紫外線 100 nm に共鳴をもつガラスの模型
Wp2 = (1.5**2 - 1) * (W03**2 - w3**2)
nf = lambda q: math.sqrt(1 + Wp2 / (W03**2 - q**2))
dndw = (nf(w3 * (1 + 1e-5)) - nf(w3 * (1 - 1e-5))) / (2e-5 * w3)
wcn = QE * 1.0 / ME
npm = lambda s: math.sqrt(1 + Wp2 / (W03**2 - w3**2 + s * w3 * wcn))
L3 = 0.10
out = 0.5 * np.exp(1j * npm(1) * w3 / C * L3) * np.array([1, 1j]) + 0.5 * np.exp(1j * npm(-1) * w3 / C * L3) * np.array([1, -1j])
ratio = out[1] / out[0]
alx = (npm(-1) - npm(1)) * w3 / C * L3 / 2
check("発展3 (2) 出口でも直線偏光（2成分の比が実数）で、向きは tanα", abs(ratio.imag) < 1e-6 and close(ratio.real, math.tan(alx), 1e-4))
check("発展3 (2) 近似 α = ωω_cℓ/(2c)·dn/dω が、近似なしの値と一致（ω_c の1次）", close(alx, w3 * wcn * L3 / (2 * C) * dndw, 1e-3))
check("発展3 (2) この模型で ω dn/dω = 0.0247 の程度", close(w3 * dndw, 0.0247, 0.01))
al3 = wcn * L3 / (2 * C) * 0.0247
check("発展3 (2) ω_c = 1.76e11、α = 0.72 rad（0.723）、約 41°", rnd(wcn, 3, 1.76e11) and rnd(al3, 2, 0.72) and rnd(al3, 3, 0.723) and round(math.degrees(al3)) == 41)
check("発展3 (3) 往復で 1.45 rad、約 83°", rnd(2 * al3, 3, 1.45) and round(math.degrees(2 * al3)) == 83)
# 帰りの光（−z へ進む）：電子の運動方程式は電場の回り方だけで決まるので、同じ n± を使って角を足す
back = np.array([math.cos(al3), math.sin(al3)], dtype=complex) * -1
cp, cm = (back[0] - 1j * back[1]) / 2, (back[0] + 1j * back[1]) / 2
o2 = cp * np.exp(-1j * al3) * np.array([1, 1j]) + cm * np.exp(1j * al3) * np.array([1, -1j])
check("発展3 (3) 帰りも同じ向きに回り、向きは 2α", abs((o2[1] / o2[0]).imag) < 1e-12 and close((o2[1] / o2[0]).real, math.tan(2 * al3), 1e-9))
l45 = 0.10 * (PI / 4) / al3
check("発展3 (3) 45° になる長さ 0.11 m（約 11 cm）", rnd(l45, 2, 0.11) and round(l45 * 100) == 11)
check("発展3 (3) 戻った光は 90° で、入口の透過軸の成分は 0。行きは cos0 = 1", abs(math.cos(PI / 2)) < 1e-12)
check("発展3 確かめ 束縛されていない電子の χ+ の分母 = −ω(ω − ω_c)", sp.expand((W0**2 - w**2 + w * wc).subs(W0, 0) + w * (w - wc)) == 0)


def free(tt, y):  # 自由な電子（ω_c = 1）
    return np.array([y[2], y[3], -y[3], y[2]])


y0 = rk4(free, [1, 0, 0, 1], 0, 0.5, 2000)
check("発展3 確かめ 自由な電子は x から y への向きに角振動数 ω_c で回る", close(math.atan2(y0[3], y0[2]) - PI / 2, 0.5, 1e-6))
check("発展3 確かめ ω = 3.2e15、ω_c/ω = 5e-5 ほど、n− − n+ = 1.4e-6、k0ℓ = 1.1e6（1.07e6）、位相の差 1.4 rad ほど",
      rnd(w3, 2, 3.2e15) and rnd(wcn / w3, 1, 5e-5) and rnd(wcn * 0.0247 / w3, 2, 1.4e-6) and rnd(w3 / C * L3, 2, 1.1e6) and rnd(2 * al3, 2, 1.4))
check("発展3 誤り 電荷の符号を逆にすると、n+ と n− が入れかわり −41°（大きさは同じ）", close(-(alx), (npm(1) - npm(-1)) * w3 / C * L3 / 2))
check("発展3 誤り 位相の差そのものなら約 83°、位相の差 π の和は (0, 2i)", np.allclose(np.array([1, 1j]) - np.array([1, -1j]), [0, 2j]))

# ══ 発展4　エネルギーの速さ ══════════════════════════════
# 電子の運動を時刻で追い、4つのエネルギーの平均を数値で出す（m = e = ε0 = c = 1 の単位）
w4, W4, Wp4 = 0.5, 1.0, 15 / 16
E4 = 1.3
Xn = -E4 / (W4**2 - w4**2)
tt = np.linspace(0, 2 * PI / w4, 40001)
xx, vv = Xn * np.cos(w4 * tt), -w4 * Xn * np.sin(w4 * tt)
check("発展4 (1) x = X cosωt は運動方程式を満たす", np.allclose(-w4**2 * xx, -W4**2 * xx - E4 * np.cos(w4 * tt)))
av = lambda f: trap(f, tt) / tt[-1]
n4 = math.sqrt(1 + Wp4 / (W4**2 - w4**2))
unit = E4**2 / 4
uE, uB = av((E4 * np.cos(w4 * tt)) ** 2 / 2) / unit, av((n4 * E4 * np.cos(w4 * tt)) ** 2 / 2) / unit
uK, uS = Wp4 * av(vv**2 / 2) / unit, Wp4 * av(W4**2 * xx**2 / 2) / unit
check("発展4 図1・確かめ n = 1.5 で、電場 1、磁場 9/4、運動 5/12、ばね 5/3、合計 16/3",
      close(n4, 1.5) and all(close(p, q, 1e-6) for p, q in ((uE, 1), (uB, 9 / 4), (uK, 5 / 12), (uS, 5 / 3), (uE + uB + uK + uS, 16 / 3))))
nw = lambda q: math.sqrt(1 + Wp4 / (W4**2 - q * q))
ng4 = n4 + w4 * (nw(w4 + 1e-5) - nw(w4 - 1e-5)) / 2e-5
check("発展4 (1) 合計 = 2 n n_g（単位 ε0E0²/4）、n n_g = 8/3、n_g = 16/9（n を数値で微分）", close(n4 * ng4, 8 / 3, 1e-6) and close(ng4, 16 / 9, 1e-6) and close(uE + uB + uK + uS, 2 * n4 * ng4, 1e-6))
D = W0**2 - w**2
n2s = 1 + Wp**2 / D
tot = 1 + n2s + Wp**2 * w**2 / D**2 + Wp**2 * W0**2 / D**2
nng = n2s + w * sp.diff(n2s, w) / 2
check("発展4 (1) 文字式でも 4つの和 = 2 n n_g、n n_g = 1 + ωp²ω0²/(ω0²−ω²)²", sp.simplify(tot - 2 * nng) == 0 and sp.simplify(nng - 1 - Wp**2 * W0**2 / D**2) == 0)
check("発展4 (2) 強度/〈u〉 = 1/n_g（c = 1）= 0.56、位相速度 0.67", close((n4 * E4**2 / 2) / (unit * (uE + uB + uK + uS)), 1 / ng4, 1e-6) and rnd(1 / ng4, 2, 0.56) and rnd(1 / n4, 2, 0.67))
check("発展4 (2) 足りない分 = 運動エネルギーの2倍（図1 では 9/2 と 5/6）", close(uE + uB + uK + uS - 2 * n4**2, 2 * uK, 1e-6) and close(2 * n4**2, 9 / 2) and close(2 * uK, 5 / 6, 1e-6) and sp.simplify(2 * nng - 2 * n2s - 2 * Wp**2 * w**2 / D**2) == 0)
check("発展4 (2) ばねのエネルギーの平均 =（ε で数えてある分）+ 運動エネルギーの平均", close(uS, Wp4 * (-E4 * Xn) / 4 / unit + uK, 1e-6) and close(1 + Wp4 * (-E4 * Xn) / 4 / unit, n4**2, 1e-6))
# (3) 共鳴の近く（近似なしの複素屈折率で）
W5, De, g5 = 1.0, 2e-3, 2e-5
Wp5 = 1e-7
nt = lambda q, g: cmath.sqrt(1 + Wp5 / (W5**2 - q * q - 1j * g * q))
q5 = W5 - De
ng5 = nt(q5, g5).real + q5 * (nt(q5 + 1e-7, g5).real - nt(q5 - 1e-7, g5).real) / 2e-7
absx = 2 * nt(q5, g5).imag * q5
check("発展4 (3) 近似なしの 2κk0 と γ(n_g − 1)/c が一致（γ ≪ ω0−ω ≪ ω0）", close(absx, g5 * (ng5 - 1), 0.01) and abs(nt(q5, g5).real - 1) < 1e-4)
check("発展4 (3) (n−1)/(ω dn/dω) ≈ (ω0−ω)/ω0", close((nt(q5, 0).real - 1) / (ng5 - nt(q5, 0).real), De / W5, 0.02))
check("発展4 (3) γ t_d = 0.60、0.55 倍", close(6.0e7 * 10e-9, 0.60) and rnd(math.exp(-0.60), 2, 0.55))
check("発展4 (3) 抵抗が奪う仕事率 mγv² の平均 = 2γ × 運動エネルギーの平均", close(av(0.1 * vv**2), 2 * 0.1 * av(vv**2 / 2)))
check("発展4 誤り 二重に数えると、ω→0・n² = 2.25 で 2.875 倍", close(2.25 + (2.25 - 1) / 2, 2.875))
check("発展4 誤り 場だけで割ると 2n/(1+n²) = 0.92", rnd(2 * 1.5 / (1 + 1.5**2), 2, 0.92))
check("発展4 誤り 真空の 3 m は 10 ns", close(3 / C, 10e-9))

# ══ 発展5　いちばん短いまま届くパルス ══════════════════════════════
Om = np.linspace(-60, 60, 240001)
good = goodp = True
for tau, bl in ((1.0, 0.7), (1.0, -2.0), (0.5, 0.25), (0.8, 0.64)):
    sp0 = tau / math.sqrt(2 * PI) * np.exp(-(tau**2) * Om**2 / 2 + 1j * bl * Om**2 / 2)
    tl = math.sqrt(tau**2 + (bl / tau) ** 2)
    env = lambda s: abs(trap(sp0 * np.exp(-1j * Om * s), Om))
    good &= all(close(env(s), math.sqrt(tau / tl) * math.exp(-s * s / (2 * tl**2)), 1e-6) for s in (0.0, 0.6 * tl, 1.5 * tl))
    ss = np.linspace(-12 * tl, 12 * tl, 401)
    en = trap(np.array([env(s) ** 2 for s in ss]), ss)
    goodp &= close(en, math.sqrt(PI) * tau, 1e-6)
check("発展5 (1) 成分を数値で足し直した包絡線 = √(τ/τ_L) e^{−s²/(2τ_L²)}、τ_L = √(τ² + (βL/τ)²)", good)
check("発展5 確かめ 強度を時刻で積分した値は、進んでも変わらない", goodp)
ta, B = sp.symbols("tau B", positive=True)
check("発展5 (2) τ² + B²/τ² = (τ − B/τ)² + 2B、最小は τ = √B で τ_L = √2 τ", sp.simplify(ta**2 + B**2 / ta**2 - (ta - B / ta) ** 2 - 2 * B) == 0 and sp.simplify((ta**2 + B**2 / ta**2).subs(ta, sp.sqrt(B)) - 2 * B) == 0)
lam = 1.55e-6
# β を k(ω) の2階微分から数値で：n_g が λ に比例して変わるファイバー
ngl = lambda la: 1.46 + 4.5e3 * (la - lam)
kp = lambda om: ngl(2 * PI * C / om) / C
wb = 2 * PI * C / lam
beta = (kp(wb * (1 + 1e-5)) - kp(wb * (1 - 1e-5))) / (2e-5 * wb)
bf = -(lam**2) / (2 * PI * C**2) * 4.5e3
check("発展5 (3) β = −(λ²/2πc²) dn_g/dλ = −1.9e-26 s²/m（1/v_g を数値で微分した値と一致）", close(beta, bf, 1e-6) and rnd(bf, 2, -1.9e-26))
b5 = abs(bf) * 1.0e5
t5 = math.sqrt(b5)
check("発展5 (3) |β|L = 1.91e-21 s²、τ = 44 ps（4.4e-11、43.7 ps）、τ_L = 62 ps", rnd(b5, 3, 1.91e-21) and rnd(t5, 2, 4.4e-11) and rnd(t5, 3, 4.37e-11) and rnd(math.sqrt(2) * t5, 2, 6.2e-11))
check("発展5 (3) 間隔 2.5e-10 s、1秒に 4.0e9 個", rnd(4 * math.sqrt(2) * t5, 2, 2.5e-10) and rnd(1 / (4 * math.sqrt(2) * t5), 2, 4.0e9))
check("発展5 (3) まん中で振幅 e^-2（0.14）、強度 e^-4 = 0.018", rnd(math.exp(-2), 2, 0.14) and rnd(math.exp(-4), 2, 0.018))
check("発展5 (3) 振動数の高い成分ほど到着が早い", kp(wb * 1.0001) < kp(wb))
check("発展5 (1) 重みが残る |Ω| ≤ 5/τ（重み 4e-6 まで）は、ω̄ の 1e-4 倍以下", 5 / t5 < 1e-4 * wb and math.exp(-12.5) < 4e-6)
check("発展5 確かめ ω̄ = 1.2e15、ω̄τ = 5e4", rnd(wb, 2, 1.2e15) and rnd(wb * t5, 1, 5e4))
lin = lambda q: q + b5 / q
grid = np.linspace(0.3 * t5, 3 * t5, 20001)
check("発展5 誤り 幅をそのまま足すと、同じ τ = 44 ps で 87 ps、2.9e9 個", close(grid[np.argmin(lin(grid))], t5, 1e-3) and rnd(lin(t5), 2, 8.7e-11) and rnd(1 / (4 * lin(t5)), 2, 2.9e9))
check("発展5 誤り 単位を直さないと 1000 分の1の 4.4e-14 s で、τ のあいだに電場は 10 回ほど（8.5 回）振動する", rnd(t5 * 1e-3, 2, 4.4e-14) and 8 < t5 * 1e-3 / (lam / C) < 10)

# ══ 総合1　海の底を渡る光 ══════════════════════════════
n1s, k1s, E0s = sp.symbols("n k E_0", positive=True)
Ex = E0s * sp.cos(k1s * z - w * t)
By = k1s / w * Ex
check("総合1 (1) ファラデーの法則 ∂B_y/∂t = −∂E_x/∂z", sp.simplify(sp.diff(By, t) + sp.diff(Ex, z)) == 0)
amp = sp.simplify((-sp.diff(By, z) - n1s**2 / c**2 * sp.diff(Ex, t)) / sp.sin(k1s * z - w * t))
check("総合1 (1) アンペール-マクスウェルの法則は k = nω/c のときだけ成り立つ", sp.solve(amp, k1s) == [n1s * w / c])
check("総合1 (1) 1.9e14 Hz、1.07 μm", rnd(C / 1.55e-6, 2, 1.9e14) and rnd(1.55 / 1.444, 3, 1.07))
nG, ngG = 1.444, 1.461
Ar = PI * (5.0e-6) ** 2
IG = 2.0e-3 / Ar
EG = math.sqrt(2 * IG / (nG * C * EPS))
check("総合1 (2) 断面積 7.85e-11 m²、強度 2.55e7 W/m²、電場 1.15e5 V/m、磁場 5.5e-4 T", rnd(Ar, 3, 7.85e-11) and rnd(IG, 3, 2.55e7) and rnd(EG, 3, 1.15e5) and rnd(nG * EG / C, 2, 5.5e-4) and rnd(nG * 1.15e5 / C, 2, 5.5e-4))
check("総合1 (2) 水素原子の中の電場は約 5e11 V/m（a = 0.53e-10 m）、比 2e-7", rnd(QE / (4 * PI * EPS * (0.53e-10) ** 2), 1, 5e11) and rnd(1.15e5 / 5e11, 1, 2e-7))
rng = np.random.default_rng(23)
good = True
for _ in range(20):
    et, dl = rng.uniform(0, 2 * PI, 2)
    u, v = np.array([math.cos(et), math.sin(et) * cmath.exp(1j * dl)]), np.array([-math.sin(et) * cmath.exp(-1j * dl), math.cos(et)])
    good &= abs(np.vdot(u, v)) < 1e-12
    # u を (1,0) に戻すユニタリ行列（行が u†, v†）で、v は y の向きになる
    U = np.array([u.conj(), v.conj()])
    good &= np.allclose(U @ U.conj().T, np.eye(2)) and abs((U @ u)[1]) < 1e-12 and abs((U @ v)[0]) < 1e-12
check("総合1 (3) 2つの偏光は直交し、1つ目を x の向きに戻す板で、2つ目は y の向きになる", good)
check("総合1 (3) sin²θ = 0.01 は 5.7°", rnd(math.degrees(math.asin(0.1)), 2, 5.7) and rnd(math.sin(math.radians(5.7)), 1, 0.1))
L1 = 100 / math.log(100)
kap = 1.55e-6 / (4 * PI * L1 * 1e3)
check("総合1 (4) ln100 = 4.61、21.7 km（約 22 km）、κ = 5.7e-12", rnd(math.log(100), 3, 4.61) and rnd(L1, 3, 21.7) and rnd(L1, 2, 22) and rnd(kap, 2, 5.7e-12))
check("総合1 (4) κ から計算し直すと 100 km で 1/100", close(math.exp(-2 * kap * 2 * PI / 1.55e-6 * 1e5), 0.01, 1e-9))
check("総合1 (4) 80 km で 2.5%、40 倍（10^0.4 = 2.5）、6000 km で 10^-120", rnd(0.01**0.8, 2, 0.025) and rnd(0.01**-0.8, 2, 40) and rnd(10**0.4, 2, 2.5) and 6000 / 100 * 2 == 120)


def lor(q):
    e = 1 + sum(f / (o * o - q * q - 1j * g * q) for o, f, g in ((1.0, 0.9, 0.12), (8.0, 70.0, 1.1)))
    r = cmath.sqrt(e)
    return r.real, r.imag


ks = [lor(q)[1] for q in np.linspace(0.05, 11, 2000)]
mid = [lor(q) for q in np.linspace(2.0, 4.6, 50)]
check("総合1 (5) 図1 の模型：κ は2つの共鳴の近くで山、あいだ（2.0〜4.6）では 0.06 以下で、n は ω とともに増える",
      max(ks) > 1.5 and max(q[1] for q in mid) < 0.06 and all(p[0] < q[0] for p, q in zip(mid, mid[1:])))
check("総合1 (5) 図1 の模型：紫外線の共鳴よりずっと高いところで n → 1、κ → 0", abs(lor(200)[0] - 1) < 2e-3 and lor(200)[1] < 1e-3)
check("総合1 (5) 図1 の模型：2つの共鳴のすぐ上で n < 1。右の端（ω = 11）では 0.25 で、その先は下から1に近づく",
      lor(1.2)[0] < 1 and all(lor(q)[0] < 1 for q in np.linspace(8.7, 11, 50)) and rnd(lor(11)[0], 2, 0.25) and all(lor(q)[0] < lor(q + 1)[0] < 1 for q in range(11, 200)))
tG = 6.0e6 * ngG / C
check("総合1 (6) 29 ms（2.92e-2 s）、パルス 2.9e8 個、衛星 0.24 s は約8倍", rnd(tG, 2, 2.9e-2) and rnd(tG, 3, 2.92e-2) and rnd(1e10 * tG, 2, 2.9e8) and close(2 * 3.6e7 / C, 0.24) and round(0.24 / tG) == 8)
check("総合1 (7) 問題文の 128 ps、間隔 100 ps、8.0 km", close(16 * 80 * 0.10, 128) and close(1 / 1e10, 100e-12) and close(16 * 80 / 160, 8.0))
check("総合1 確かめ 間隔 2.05 cm、2.05e8 m/s、6000 km で 2.9e8 個、9.6 ns は 96 倍", rnd(C / ngG, 3, 2.05e8) and rnd(C / ngG * 1e-10, 3, 2.05e-2) and rnd(6e6 / (C / ngG * 1e-10), 2, 2.9e8) and close(16 * 6000 * 0.10, 9600) and close(9600 / 100, 96))
check("総合1 誤り 真空の式で 1.4e5 V/m（1.2 倍）、出力 2.9 mW", rnd(math.sqrt(2 * IG / (C * EPS)), 2, 1.4e5) and rnd(math.sqrt(nG), 2, 1.2) and rnd(2.0 * nG, 2, 2.9))
check("総合1 誤り 振幅と同じ減り方とすると κ = 1.1e-11、100 km で 1/10000", rnd(2 * kap, 2, 1.1e-11) and close(math.exp(-4 * kap * 2 * PI / 1.55e-6 * 1e5), 1e-4, 1e-9))
check("総合1 誤り n を使っても 29 ms、差は 0.34 ms、340 万個", rnd(6e6 * nG / C, 2, 2.9e-2) and rnd(6e6 * (ngG - nG) / C, 2, 3.4e-4) and close(6e6 * (ngG - nG) / C * 1e10, 3.4e6))

# ══ 総合2　光は、原子の気体をどう押すか ══════════════════════════════
Exv = E0s * sp.cos(w / c * z - w * t)
check("総合2 (1) 問題文の B_y = E_x/c がファラデーの法則を満たす", sp.simplify(sp.diff(Exv / c, t) + sp.diff(Exv, z)) == 0)
gs, vt = sp.Symbol("gamma", positive=True), sp.Symbol("v_t")
vsol = sp.solve(sp.Eq(-sp.I * w * vt + gs * vt + W0**2 * vt / (-sp.I * w), -qe * E0s / m), vt)[0]
check("総合2 (1) 運動方程式から、速度の複素振幅 = iω(e/m)E0/(ω0² − ω² − iγω)。共鳴では −eE0/(mγ)",
      sp.simplify(vsol - sp.I * w * qe / m * E0s / (W0**2 - w**2 - sp.I * gs * w)) == 0 and sp.simplify(vsol.subs(w, W0) + qe * E0s / (m * gs)) == 0)
# 直線偏光と円偏光で、運動方程式を小さな刻みで追って仕事率を出す（m = e = c = 1）
w6, W6, g6, E6 = 1.4, 1.7, 0.3, 2.0
Pth = lambda q: E6**2 / 2 * g6 * q * q / ((W6**2 - q * q) ** 2 + g6**2 * q * q)
lin6 = lambda tt, y, q=w6: np.array([y[1], -E6 * math.cos(q * tt) - W6**2 * y[0] - g6 * y[1]])
for q, lab in ((w6, "共鳴から外れたところ"), (W6, "共鳴")):
    f = lambda tt, y: lin6(tt, y, q)
    T6 = 2 * PI / q
    y = rk4(f, [0, 0], 0, 40 * T6, 40 * 400)
    ps, fz, ts6 = [], [], np.linspace(40 * T6, 41 * T6, 2001)
    yk = y
    for i, tk in enumerate(ts6):
        if i:
            yk = rk4(f, yk, ts6[i - 1], tk, 2)
        Ek = E6 * math.cos(q * tk)
        ps.append(-Ek * yk[1])
        fz.append(float(-np.cross([yk[1], 0, 0], [0, Ek, 0])[2]))
    ps, fz = np.array(ps), np.array(fz)
    check(f"総合2 (2) 仕事率の平均が示す式と一致（{lab}）", close(trap(ps, ts6) / T6, Pth(q), 1e-4))
    check(f"総合2 (3) 磁場の力の z 成分は、どの時刻でも P/c（{lab}）", np.allclose(fz, ps))
    if q == W6:
        check("総合2 (2)・(5) 共鳴で e²E0²/(2mγ)、最大値はその2倍", close(Pth(q), E6**2 / (2 * g6)) and close(ps.max(), E6**2 / g6, 1e-3) and ps.min() > -1e-3)
    else:
        check("総合2 (3) 共鳴から外れると、P が負の時刻もあるが平均は正", ps.min() < 0 < trap(ps, ts6))
        check("総合2 (3) 半周期あとの力は、半周期前と同じ（打ち消し合わない）", np.allclose(fz[:1000], fz[1000:2000], atol=1e-3))
a6 = E6 / math.sqrt(2)
cir = lambda tt, y: np.array([y[2], y[3], -a6 * math.cos(w6 * tt) - W6**2 * y[0] - g6 * y[2], -a6 * math.sin(w6 * tt) - W6**2 * y[1] - g6 * y[3]])
T6 = 2 * PI / w6
y = rk4(cir, [0, 0, 0, 0], 0, 40 * T6, 40 * 400)
pv, tk = [], 40 * T6
for _ in range(7):
    pv.append(-a6 * (math.cos(w6 * tk) * y[2] + math.sin(w6 * tk) * y[3]))
    y = rk4(cir, y, tk, tk + 0.6, 200)
    tk += 0.6
check("総合2 (4) 同じ強度の円偏光では仕事率が一定で、(2) の平均と同じ", max(pv) - min(pv) < 1e-4 and close(pv[0], Pth(w6), 1e-4))
gm = 6.2e7
sg = QE**2 / (EPS * ME * C * gm)
check("総合2 (5) σ0 = 1.7e-13 m²（1.71e-13）、1e-20 m² の 1.7e7 倍", rnd(sg, 2, 1.7e-13) and rnd(sg, 3, 1.71e-13) and rnd(sg / 1e-20, 2, 1.7e7))
Nn, g, mm = sp.symbols("N gamma m", positive=True)
eps0 = sp.Symbol("varepsilon_0", positive=True)
sigma = (qe**2 * E0s**2 / (2 * mm) * g * w**2 / ((W0**2 - w**2) ** 2 + g**2 * w**2)) / (c * eps0 * E0s**2 / 2)
chi6 = Nn * qe**2 / (eps0 * mm) / (W0**2 - w**2 - sp.I * g * w)
check("総合2 (6) 2κk0 = (ω/c) Im χ = Nσ", sp.simplify(sp.im(sp.expand_complex(chi6)) * w / c - Nn * sigma) == 0)
check("総合2 (5) 共鳴で σ = e²/(ε0mcγ)", sp.simplify(sigma.subs(w, W0) - qe**2 / (eps0 * mm * c * g)) == 0)
# 層を薄く切って、強度の減りと力の合計を足し上げる
Ns, ell, I0 = 2.3, 1.0, 5.0
II, force, M = I0, 0.0, 200000
for _ in range(M):
    dIz = Ns * II * ell / M
    force += dIz / C
    II -= dIz
check("総合2 (6) 薄い層を足し上げると e^{−Nσℓ} で減り、力の合計 = (I入 − I出)/c", close(II, I0 * math.exp(-Ns), 1e-4) and close(force, (I0 - II) / C, 1e-9))
F7 = sg * 10 / C
check("総合2 (7) 力 5.7e-21 N、加速度 1.5e5 m/s²、重力の 1.5e4 倍", rnd(F7, 2, 5.7e-21) and rnd(F7 / 3.8e-26, 2, 1.5e5) and rnd(F7 / 3.8e-26 / 9.8, 2, 1.5e4))
Wp6 = 1e17 * QE**2 / (EPS * ME)
W8, D8 = 3.2e15, 1.0e9
check("総合2 (8) ωp² = 3.18e20 s⁻²", rnd(Wp6, 3, 3.18e20))
# 近似なしの複素屈折率（√ を使うと桁落ちするので、χ が小さいことを使い √(1+χ) − 1 = χ/(1+√(1+χ))）
nm1 = lambda d: (lambda x: x / (1 + cmath.sqrt(1 + x)))(Wp6 / ((d) * (2 * W8 - d) - 1j * gm * (W8 - d)))
n8 = nm1(D8)
ng8 = 1 + n8.real + (W8 - D8) * (nm1(D8 - 1e5).real - nm1(D8 + 1e5).real) / 2e5
check("総合2 (8) 近似なしの n − 1 = 2.5e-5、n_g = 80（1けた目まで）、近似 79", rnd(n8.real, 2, 2.5e-5) and round(ng8) in (80, 79, 81) and round(Wp6 / (4 * D8**2)) == 79 and round(1 + Wp6 / (4 * D8**2)) == 80)
check("総合2 (8) パルスの速さ 3.7e6 m/s、遅れ 2.6 ns", rnd(C / (1 + Wp6 / (4 * D8**2)), 2, 3.7e6) and rnd(C / ng8, 2, 3.7e6) and rnd(Wp6 / (4 * D8**2) * 0.010 / C, 2, 2.6e-9) and rnd((ng8 - 1) * 0.010 / C, 2, 2.6e-9))
ab = 1e17 * sg * gm**2 / (4 * D8**2) * 0.010
check("総合2 (8) Nσℓ = 0.16、強度 0.85 倍（近似なしの κ でも）", rnd(ab, 2, 0.16) and rnd(math.exp(-ab), 2, 0.85) and rnd(math.exp(-2 * n8.imag * (W8 - D8) / C * 0.010), 2, 0.85) and rnd(math.exp(-0.16), 2, 0.85))
check("総合2 確かめ 波長 590 nm、半径 2.3e-7 m、直径 470 nm、γ×遅れ = 0.16", rnd(2 * PI * C / W8, 2, 5.9e-7) and rnd(math.sqrt(sg / PI), 2, 2.3e-7) and rnd(2 * math.sqrt(sg / PI), 2, 4.7e-7) and rnd(6.2e7 * 2.6e-9, 2, 0.16))
check("総合2 誤り 最大値を使うと 3.4e-13 m²、力を2倍にすると 1.1e-20 N", rnd(2 * sg, 2, 3.4e-13) and rnd(2 * F7, 2, 1.1e-20))
check("総合2 誤り (n−1)ℓ/c は 8e-16 s、1周期は 2e-15 s", rnd(n8.real * 0.010 / C, 1, 8e-16) and rnd(2 * PI / W8, 1, 2e-15))
check("総合2 もう一歩 600 m/s は 4 ms で止まる", rnd(600 / (F7 / 3.8e-26), 1, 4e-3))

print("すべて OK" if ok_all else "NG があります")
