#!/usr/bin/env python3
"""問題集 第39巻「量子力学Ⅱ」標準1〜11 の検算（乙）。
問題文で与えた値・小問の答え・解説の要になる途中の結果・確かめと「よくある誤り」の値・図の中の数値を確かめる。
できるだけ、解説の式とは別の道（波束の重ね合わせ、微分方程式の数値解、格子の固有値、数値積分）で確かめる。
使い方: python3 -B ja/problems/p39/checks/check_p39_hyojun.py   （各行が OK なら合格）"""
import cmath
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.linalg import eigh_tridiagonal
from scipy.optimize import brentq

ok_all = True
pi = math.pi
C = 0.0381  # ħ²/(2m)（電子、eV·nm²）
HB, ME, EV = 1.055e-34, 9.11e-31, 1.60e-19
HBE = 6.58e-16  # ħ（eV·s）
V1EV = 5.93e5  # 1.0 eV の電子の速さ（m/s）


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, rel=1e-6, abs_=1e-9):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def shown(val, txt):
    """原稿に書いた数 txt（"0.186"、"3.5e2" など）が、丸める前の値 val を、その桁で四捨五入したものか。"""
    m, _, e = txt.partition("e")
    d = Decimal(repr(float(val))) / (Decimal(10) ** int(e or 0))
    return d.quantize(Decimal(m), rounding=ROUND_HALF_UP) == Decimal(m)


def zero(x):
    return sp.simplify(x) == 0


def levels(V, x, n):
    """−φ'' + Vφ = Eφ（両端で φ = 0）の低い準位と固有関数を、格子で求める。"""
    h = x[1] - x[0]
    return eigh_tridiagonal(2 / h**2 + V, -np.ones(len(x) - 1) / h**2, select="i", select_range=(0, n - 1))


check("定数　1.0 eV の電子の速さ 5.93×10⁵ m/s、ħ²/2m = 0.0381 eV·nm²", shown(math.sqrt(2 * EV / ME), "5.93e5") and close(HB**2 / (2 * ME) / EV * 1e18, C, 0.004))

# ── 標準1　はね返るまでの、わずかな遅れ ─────────────────
k, k0 = sp.symbols("k k_0", positive=True)
kap_ = sp.sqrt(k0**2 - k**2)
check("標準1(1) δ = arctan(κ/k) を k で微分すると −1/κ、cos δ = k/k0、sin δ = κ/k0", zero(sp.diff(sp.atan(kap_ / k), k) + 1 / kap_) and zero(sp.cos(sp.atan(kap_ / k)) - k / k0) and zero(sp.sin(sp.atan(kap_ / k)) - kap_ / k0))
# 波束を直接重ねて、はね返った山の位置を見る（ħ = 2m = 1、V0 = 1）
for kc in (0.6, 0.85):
    kk = np.linspace(kc - 0.06, kc + 0.06, 4001)
    amp = np.exp(-((kk - kc) ** 2) / (4 * 0.008**2))
    r = (kk - 1j * np.sqrt(1 - kk**2)) / (kk + 1j * np.sqrt(1 - kk**2))
    T0 = 1500.0
    X = np.linspace(-2 * kc * T0 - 350, -2 * kc * T0 + 350, 1401)
    psi = np.array([np.sum(amp * r * np.exp(-1j * kk**2 * T0 - 1j * kk * s)) for s in X])
    mean = np.sum(X * abs(psi) ** 2) / np.sum(abs(psi) ** 2)
    check(f"標準1(1) 数値の波束（k = {kc}）でも、山は −vt + 2/κ にいる", abs(mean - (-2 * kc * T0 + 2 / math.sqrt(1 - kc**2))) < 0.15)
E_, V_ = sp.symbols("E V_0", positive=True)
check("標準1(2)(3) 2/(κv) = ħ/√(E(V0−E))（ħ = 2m = 1、v = 2k）、最小は E = V0/2 で 2ħ/V0", all(close(2 / (math.sqrt(1 - e) * 2 * math.sqrt(e)), 1 / math.sqrt(e * (1 - e))) for e in (0.1, 0.5, 0.8)) and sp.solve(sp.diff(E_ * (V_ - E_), E_), E_) == [V_ / 2] and close(1 / math.sqrt(0.25), 2))


def tmp1(E, V0=8.0):
    """深さ 1/κ（nm）、速さ（m/s）、遅れ（s、道のり÷速さで）"""
    d, v = math.sqrt(C / (V0 - E)), V1EV * math.sqrt(E)
    return d, v, 2 * d * 1e-9 / v


check("標準1(3) V0 = 8.0 eV で 1.6e-16 s（道のり 0.195 nm ÷ 1.19e6 m/s でも同じ）、深さ 0.098 nm、速さ 1.2e6", shown(2 * HBE / 8, "1.6e-16") and shown(tmp1(4)[2], "1.6e-16") and shown(tmp1(4)[0], "0.098") and shown(tmp1(4)[1], "1.2e6") and shown(tmp1(4)[1], "1.19e6") and shown(2 * tmp1(4)[0], "0.195") and shown(tmp1(4)[0], "0.0976"))
check("標準1(4) 0.50 eV と 7.5 eV：E(V0−E) = 3.75、遅れ 3.4e-16 s で (3) の約2倍", close(0.5 * 7.5, 3.75) and shown(HBE / math.sqrt(3.75), "3.4e-16") and shown(tmp1(0.5)[2], "3.4e-16") and shown(tmp1(7.5)[2], "3.4e-16") and shown(HBE / math.sqrt(3.75) / (2 * HBE / 8), "2"))
check("標準1(4) 深さ 0.071 nm と 0.28 nm、速さ 4.2e5 と 1.6e6 m/s", shown(tmp1(0.5)[0], "0.071") and shown(tmp1(7.5)[0], "0.28") and shown(tmp1(0.5)[1], "4.2e5") and shown(tmp1(7.5)[1], "1.6e6"))
kk1 = math.sqrt(4 / C)
check("標準1 誤り2：定在波のずれ (π/2−δ)/k は E = 4.0 eV で 0.077 nm、遅れ 1.3e-16 s、E→V0 でも π/(2k) まで", shown(pi / 4 / kk1, "0.077") and shown(2 * pi / 4 / kk1 * 1e-9 / tmp1(4)[1], "1.3e-16") and math.atan(math.sqrt(7.999 / 0.001)) < pi / 2)
check("標準1 もう一歩：ΔE < min(E, V0−E) なら ħ/ΔE > Δt", all(1 / min(e, 1 - e) >= 1 / math.sqrt(e * (1 - e)) - 1e-12 for e in np.linspace(0.01, 0.99, 99)))

# ── 標準2　急な段と、ゆるやかな坂 ─────────────────────
def ramp(E, V0, w):
    """0<x<w で 0 から V0 へ直線で上がる坂の反射率（微分方程式を右から左へ数値で解く）。"""
    k1, k2 = math.sqrt(E / C), math.sqrt((E - V0) / C)
    s = solve_ivp(lambda z, y: [y[1], (V0 * z / w - E) / C * y[0]], (w, 0), [1 + 0j, 1j * k2], rtol=1e-11, atol=1e-13, max_step=0.05 / k1)
    a, b = s.y[:, -1]
    return abs((a - b / (1j * k1)) / (a + b / (1j * k1))) ** 2


check("標準2(1) 低い段の振幅の比 ≈ ΔV/(4E)（ΔV/E = 0.001 で 0.1% 以内）", close((1 - math.sqrt(0.999)) / (1 + math.sqrt(0.999)), 0.001 / 4, 0.001))
for kw in (0.3, 2.0, pi, 5.0):
    val = quad(lambda s: math.cos(2 * kw * s), 0, 1)[0] + 1j * quad(lambda s: math.sin(2 * kw * s), 0, 1)[0]
    check(f"標準2(2) (1/w)∫e^(2ikx)dx の絶対値 = |sin kw/kw|（kw = {kw:.2f}、数値積分）", close(abs(val), abs(math.sin(kw) / kw), 1e-9, 1e-12))
kk2 = math.sqrt(100 / C)
Rs = (4 / 400) ** 2
check("標準2(3) 数値で解いた坂：kw = 0.05 で急な段の値、kw = π/2・3π/2 で式と1割以内、kw = π でほぼ0", close(ramp(100, 4, 0.05 / kk2), Rs, 0.06) and all(close(ramp(100, 4, u / kk2), Rs * (math.sin(u) / u) ** 2, 0.1) for u in (pi / 2, 1.5 * pi)) and ramp(100, 4, pi / kk2) < 0.005 * Rs)
check("標準2(4) 急な段 1.0e-4、k = 51.2 /nm、kw = 15.4、上限 1/237 倍で 4.3e-7 より小さい、波長 0.12 nm の 2.4 倍", close(Rs, 1e-4) and shown(kk2, "51.2") and shown(kk2 * 0.3, "15.4") and shown(15.4**2, "237") and Rs / 15.4**2 < 4.3e-7 and Rs / (kk2 * 0.3) ** 2 < 4.3e-7 and shown(2 * pi / kk2, "0.12") and shown(0.3 / (2 * pi / kk2), "2.4") and ramp(100, 4, 0.30) < 4.3e-7)
q2 = math.sqrt(0.96)
check("標準2 確かめ：k'/k = 0.9798、R = (0.0202/1.9798)² = 1.04e-4", shown(q2, "0.9798") and shown(1 - q2, "0.0202") and shown(1 + q2, "1.9798") and shown(((1 - q2) / (1 + q2)) ** 2, "1.04e-4"))
check("標準2 誤り1：反射率を足すと N (V0/4EN)² → 0、誤り2：片道だと kw = π で 0.41 倍、0 は 2π", 1e4 * (Rs / 1e8) < 1e-3 * Rs and shown((math.sin(pi / 2) / (pi / 2)) ** 2, "0.41") and abs(math.sin(2 * pi / 2)) < 1e-12)

# ── 標準3　段を2つに分けると、はね返りが消える ────────────
def refl(E, V1, V2, d):
    """2段の段の反射率（4つのつなぎの条件を連立方程式として解く）。"""
    k1, k2, k3 = (cmath.sqrt((E - v) / C) for v in (0, V1, V2))
    c, s = cmath.cos(k2 * d), cmath.sin(k2 * d)
    m = np.array([[-1, 1, 0, 0], [1j * k1, 0, k2, 0], [0, c, s, -1], [0, -k2 * s, k2 * c, -1j * k3]], dtype=complex)
    return abs(np.linalg.solve(m, np.array([1, 1j * k1, 0, 0]))[0]) ** 2


q1, q3, qq, th = sp.symbols("k1 k3 k2 theta", positive=True)
diff3 = -qq * sp.sin(th) + sp.I * q1 * sp.cos(th) - sp.I * q3 * (sp.cos(th) + sp.I * q1 / qq * sp.sin(th))
check("標準3(1) 実部×k2 = −(k2² − k1k3) sin θ、虚部 = (k1 − k3) cos θ", zero(sp.expand(sp.re(diff3) * qq + (qq**2 - q1 * q3) * sp.sin(th))) and zero(sp.expand(sp.im(diff3) - (q1 - q3) * sp.cos(th))))
rng = np.random.default_rng(39)
bad = 0
for _ in range(3000):
    E, V1, V2, d = rng.uniform(5, 12), rng.uniform(-4, 4.9), rng.uniform(-4, 4.9), rng.uniform(0.02, 0.6)
    k1, k2, k3 = (math.sqrt((E - v) / C) for v in (0, V1, V2))
    miss = abs((k2**2 - k1 * k3) * math.sin(k2 * d)) / k1**2 + abs((k1 - k3) * math.cos(k2 * d)) / k1
    bad += (refl(E, V1, V2, d) < 1e-9) and miss > 1e-3
check("標準3(1) 乱数 3000 組で、2つの条件から外れて R = 0 になるものはない", bad == 0)
check("標準3(1) 2つの条件では R = 0（四角い壁で k2 d = π、2π／k2² = k1k3 で k2 d = π/2、3π/2）", max(refl(9, 3, 0, n * pi / math.sqrt(6 / C)) for n in (1, 2)) < 1e-18 and max(refl(9, 3, 5, (n - 0.5) * pi / math.sqrt(6 / C)) for n in (1, 2)) < 1e-18)
k2s = math.sqrt(6 / C)
d3 = pi / 2 / k2s
check("標準3(3) 層なし R = 1/25、V1 = 3.0 eV、k2 = 12.5 /nm、d = 0.13 nm", close(refl(9, 0, 5, 0.1), 0.04, 1e-9) and close(9 - math.sqrt(9 * 4), 3) and shown(k2s, "12.5") and shown(d3, "0.13") and shown(pi / 2, "1.571") and refl(9, 3, 5, d3) < 1e-20)
check("標準3(4) 厚さを2倍にすると R = 1/25 に戻る", close(refl(9, 3, 5, 2 * d3), 0.04, 1e-9))
check("標準3 確かめ：t = 3i/√6 = i√6/2 = 1.22i、(2/3)|t|² = 1", close(3 / math.sqrt(6), math.sqrt(6) / 2) and shown(math.sqrt(6) / 2, "1.22") and close(2 / 3 * 1.5, 1) and close((3 / math.sqrt(6)) ** 2, 1.5))
check("標準3 誤り1：V1 = 2.5 eV では 4分の1波長でも R = 0.0016", shown(refl(9, 2.5, 5, pi / 2 / math.sqrt(6.5 / C)), "0.0016"))
dw = pi / 2 / math.sqrt(9 / C)
check("標準3 誤り2：来る波の波長の 1/4 は 0.10 nm で k2 d = 1.28、R ≠ 0", shown(dw, "0.10") and shown(k2s * dw, "1.28") and refl(9, 3, 5, dw) > 1e-3)
check("標準3 もう一歩：E = 12 eV で 0.23%、層がないと 1.8%", shown(refl(12, 3, 5, d3) * 100, "0.23") and shown(refl(12, 0, 5, 0.1) * 100, "1.8"))

# ── 標準4　一方通行の壁は作れるか ──────────────────────
def scatter(V, E, b, V2):
    """でたらめな形の壁の t左, r左, t右, r右（微分方程式を数値で解く。ħ²/2m = 1）。"""
    k1, k2 = math.sqrt(E), math.sqrt(E - V2)
    f = lambda s, y: [y[1], (V(s) - E) * y[0]]
    y = solve_ivp(f, (b, 0), [cmath.exp(1j * k2 * b), 1j * k2 * cmath.exp(1j * k2 * b)], rtol=1e-11, atol=1e-13, max_step=0.01).y[:, -1]
    inc, ref = (y[0] + y[1] / (1j * k1)) / 2, (y[0] - y[1] / (1j * k1)) / 2
    z = solve_ivp(f, (0, b), [1 + 0j, -1j * k1], rtol=1e-11, atol=1e-13, max_step=0.01).y[:, -1]
    inc2, ref2 = (z[0] - z[1] / (1j * k2)) / 2 * cmath.exp(1j * k2 * b), (z[0] + z[1] / (1j * k2)) / 2 * cmath.exp(-1j * k2 * b)
    return 1 / inc, ref / inc, 1 / inc2, ref2 / inc2, k1, k2


wall = lambda s: 3.0 * s * math.exp(-s) - 1.1 * math.sin(3 * s) + 0.35 * s
tL, rL, tR, rR, k1, k2 = scatter(wall, 1.6, 2.0, 0.7)
TL, TR = k2 / k1 * abs(tL) ** 2, k1 / k2 * abs(tR) ** 2
check(f"標準4(2) 左右非対称の壁を数値で解いても k1 t右 = k2 t左、T左 = T右 = {TL:.3f}、|r|² も等しく R + T = 1", abs(k1 * tR - k2 * tL) < 1e-7 and close(TL, TR, 1e-7) and close(abs(rL) ** 2, abs(rR) ** 2, 1e-6) and close(TL + abs(rL) ** 2, 1, 1e-6) and 0.05 < TL < 0.95)
check("標準4 r左 と r右 の位相は等しいとは限らない（上の壁）", abs(rL - rR) > 0.05)
x, K1, K2, rl, tl, rr, tr = sp.symbols("x K1 K2 r_l t_l r_r t_r")
wron = lambda f, g: sp.simplify(sp.expand(f * sp.diff(g, x) - g * sp.diff(f, x)))
e = lambda q: sp.exp(sp.I * q * x)
check("標準4(2) 左端で W = −2i k1 t右、右端で W = −2i k2 t左", zero(wron(e(K1) + rl * e(-K1), tr * e(-K1)) + 2 * sp.I * K1 * tr) and zero(wron(tl * e(K2), e(-K2) + rr * e(K2)) + 2 * sp.I * K2 * tl))
kr1, kr2, xr = sp.symbols("kr1 kr2 xr", positive=True)
ra, rb, ta, tb = sp.symbols("ra rb ta tb", real=True)
wcc = lambda f: sp.simplify(sp.expand(f * sp.diff(sp.conjugate(f), xr) - sp.conjugate(f) * sp.diff(f, xr)))
fl = sp.exp(sp.I * kr1 * xr) + (ra + sp.I * rb) * sp.exp(-sp.I * kr1 * xr)
fr4 = (ta + sp.I * tb) * sp.exp(sp.I * kr2 * xr)
check("標準4(1) φ左 と φ左* の W：左端で −2i k1 (1 − |r|²)、右端で −2i k2 |t|²", zero(wcc(fl) + 2 * sp.I * kr1 * (1 - ra**2 - rb**2)) and zero(wcc(fr4) + 2 * sp.I * kr2 * (ta**2 + tb**2)))
rl4, tl4, rr4, tr4 = (1 - 1 / 3) / (4 / 3), 2 / (4 / 3), -(1 - 1 / 3) / (4 / 3), (2 / 3) / (4 / 3)
check("標準4(4) k2 = k1/3：r = ±1/2、t左 = 3/2、t右 = (1/3)(3/2) = 1/2、T = 3/4、R = 1/4、つなぎの条件も成り立つ", close(rl4, 1 / 2) and close(tl4, 3 / 2) and close(tr4, 1 / 2) and close(tr4, tl4 / 3) and close(rr4, tr4 - 1) and close(tl4**2 / 3, 3 / 4) and close(3 * tr4**2, 3 / 4) and close(1 + rl4, tl4) and close(1 - rl4, tl4 / 3) and close((1 - rr4) / 3, tr4))
check("標準4 誤り1：|t左|² = 9/4 > 1、誤り2：(1/3)(1/4) = 1/12 で 1/4 と足しても1でない", close(tl4**2, 9 / 4) and close(tr4**2 / 3, 1 / 12))
check("標準4 確かめ：k2 = 0.01 k1 で t左 = 1.98、t右 = 0.0198（100倍違う）、T はどちらも 0.039", shown(2 / 1.01, "1.98") and shown(0.02 / 1.01, "0.0198") and close((2 / 1.01) / (0.02 / 1.01), 100) and shown(0.01 * (2 / 1.01) ** 2, "0.039") and shown(100 * (0.02 / 1.01) ** 2, "0.039"))

# ── 標準5　もれ出すのに、何秒かかるか ───────────────────
V0 = 4.12
Ea = C * 9.87
ka = math.sqrt((V0 - Ea) / C)
Eb = Ea / 1.10**2
kb = math.sqrt((V0 - 0.31) / C)
check("標準5(1) 0.376 eV → κ = √98.3 = 9.9 /nm、1/κ = 0.10 nm → E1 = 0.31 eV → κ = 10.0 /nm", shown(Ea, "0.376") and shown((V0 - 0.376) / C, "98.3") and shown(ka, "9.9") and shown(1 / ka, "0.10") and shown(Eb, "0.31") and close(kb, 10.0, 1e-9))
Ex = brentq(lambda s: math.sqrt(s / C) / math.tan(math.sqrt(s / C)) + math.sqrt((V0 - s) / C), 0.2, 0.37)
check("標準5 確かめ：k cot kL = −κ の正確な E1 = 0.312 eV", shown(Ex, "0.312"))
v5 = V1EV * math.sqrt(0.31)
nu = v5 / 2.20e-9
pre = 16 * 0.31 * 3.81 / V0**2
check("標準5(2)(3) v = 3.3e5 m/s、1秒に 1.5e14 回、係数 1.1、νT = 1.7e14 e^(−20d)", shown(v5, "3.3e5") and shown(nu, "1.5e14") and shown(pre, "1.1") and shown(nu * pre, "1.7e14"))
tau = lambda d: 1 / (nu * pre * math.exp(-20 * d))
check("標準5(3) τ = 2.9e-6 s、1.4e3 s（23分）、7e11 s（2万年）、1.0 nm ごとに 4.9e8 倍", shown(tau(1), "2.9e-6") and shown(tau(2), "1.4e3") and shown(tau(2) / 60, "23") and shown(tau(3), "7e11") and shown(tau(3) / 3.156e7 / 1e4, "2") and shown(math.exp(-20), "2.06e-9") and shown(1 / 2.06e-9, "4.9e8") and shown(1.7e14 * 2.06e-9, "3.5e5"))


def leak(d):
    """もれ出す速さの正確な値：外へ出る波だけの解の、エネルギーの虚部から。"""
    def f(E):
        kk, q = cmath.sqrt(E / C), cmath.sqrt((V0 - E) / C)
        a, b = cmath.sin(kk), kk * cmath.cos(kk)
        ch, sh = cmath.cosh(q * d), cmath.sinh(q * d)
        return (a * q * sh + b * ch) - 1j * kk * (a * ch + b / q * sh)
    z0, z1 = Ex - 1e-4j, Ex + 1e-3 - 2e-4j
    for _ in range(100):
        f0, f1 = f(z0), f(z1)
        if abs(z1 - z0) < 1e-15 or f1 == f0:
            break
        z0, z1 = z1, z1 - f1 * (z1 - z0) / (f1 - f0)
    return -2 * z1.imag / HBE


check("標準5 方程式を直接解いたもれ出す速さ（厚さ 0.5 nm）と、回数×割合の差は 3% 以内", close(leak(0.5), nu * pre * math.exp(-10), 0.03))
check("標準5(4) √1.05 = 1.025、2κd は 40 → 41、e = 2.7 倍（係数の変化は数%）", shown(math.sqrt(1.05), "1.025") and close(40 * 1.025, 41) and shown(math.exp(40 * (math.sqrt(1.05) - 1)), "2.7") and abs((3.81 * 1.05 / (0.31 + 3.81 * 1.05) ** 2) / (3.81 / V0**2) - 1) < 0.06)
check("標準5 誤り1：e^(−κd) なら d = 2.0 nm で 2.9e-6 s", shown(1 / (nu * pre * math.exp(-20)), "2.9e-6"))
tn = 1 / (V1EV * math.sqrt(0.376) / 2e-9 * 16 * 0.376 * (V0 - 0.376) / V0**2 * math.exp(-4 * ka))
check("標準5 誤り2：幅 1.00 nm のままだと κ = 9.91、τ = 7e2 s で半分ほど、κ のずれは 1% 足らず", shown(ka, "9.91") and shown(tn, "7e2") and 0.4 < tn / tau(2) < 0.6 and 1 - ka / 10 < 0.01 and shown(math.exp(40 - 4 * ka), "1.4"))

# ── 標準6　しみ出す確率は、1本の式で書ける ────────────────
def well(R, j):
    """R の有限井戸の j 番目（1から）の ξ と η（エネルギーの条件を数値で解く）。"""
    lo, hi = (j - 1) * pi / 2, min(j * pi / 2, R)
    f = (lambda s: s * math.sin(s) - math.sqrt(max(R * R - s * s, 0)) * math.cos(s)) if j % 2 else (lambda s: s * math.cos(s) + math.sqrt(max(R * R - s * s, 0)) * math.sin(s))
    s = brentq(f, lo + 1e-9, hi - 1e-12)
    return s, math.sqrt(R * R - s * s)


for j, (ee, kaa, p) in enumerate((("0.0980", "3.799", "0.020"), ("0.3827", "3.143", "0.092"), ("0.8079", "1.753", "0.29")), 1):
    xi, et = well(4, j)
    fn = math.cos if j % 2 else math.sin
    inn = 2 * quad(lambda s: fn(xi * s) ** 2, 0, 1)[0]
    out = 2 * quad(lambda s: fn(xi) ** 2 * math.exp(-2 * et * (s - 1)), 1, 30)[0]
    check(f"標準6(1)(2) R = 4 の {j} 番目：∫φ² = a + 1/κ（数値積分）、E/V0 = {ee}、κa = {kaa}、P外 = {p}", close(inn + out, 1 + 1 / et, 1e-7) and shown(xi**2 / 16, ee) and shown(et, kaa) and shown(out / (inn + out), p) and shown(float(ee) / (1 + float(kaa)), p))
check("標準6(2) 割り算の分母 4.799、4.143、2.753", close(1 + 3.799, 4.799) and close(1 + 3.143, 4.143) and close(1 + 1.753, 2.753))
for R, j in ((1.5, 1), (4, 1), (4, 2), (4, 3), (7, 4)):
    h = 1e-5
    dE = (well(math.sqrt(R * R + h), j)[0] ** 2 - well(math.sqrt(R * R - h), j)[0] ** 2) / (2 * h)
    xi, et = well(R, j)
    check(f"標準6(3) R = {R}、{j} 番目：dE/dV0（数値の差）= P外（奇関数でも同じ）", close(dE, xi**2 / R**2 / (1 + et), 1e-5))
xi, et = well(4, 1)
x2 = well(4 * math.sqrt(1.01), 1)[0]
check("標準6 確かめ：V0 を 1% 高くすると E/V0 は約 0.0002 増える（P外 = 0.0204）", shown((x2**2 - xi**2) / 16, "0.0002") and shown(xi**2 / 16 / (1 + et), "0.0204"))
a_, b_ = well(0.05, 1), well(50, 1)
check("標準6(4) R → 0 で P外 → 1、R → ∞ で 0", a_[0] ** 2 / 0.05**2 / (1 + a_[1]) > 0.99 and b_[0] ** 2 / 2500 / (1 + b_[1]) < 1e-4)
half = xi**2 / 16 / et / 2
check("標準6 誤り1：E/V0 = 0.098 は 0.020 の約5倍、誤り2：外を片側だけ数えると約 1.0%", shown(xi**2 / 16, "0.098") and shown(xi**2 / 16 / (xi**2 / 16 / (1 + et)), "5") and shown(100 * half / (1 + et / 16 + half), "1.0"))

# ── 標準7　束縛状態を、相空間の面積で数える ───────────────
def area(V, E, x0, x1, pts=None):
    """p² + V(x) ≤ E（ħ = 2m = 1）の面積 ÷ h（h = 2π）を数値積分で。"""
    return quad(lambda s: 2 * math.sqrt(max(E - V(s), 0)), x0, x1, points=pts, limit=400)[0] / (2 * pi)


for n in (0, 1, 2):
    En = 2 * n + 1  # ħ = 2m = 1、V = x²（ħω = 2）で E = 2(n + 1/2)、ℓ = 1
    check(f"標準7(1) n = {n} の楕円の面積 ÷ h = {n + 0.5}、半径 √{2 * n + 1}", close(area(lambda s: s * s, En, -math.sqrt(En), math.sqrt(En)), n + 0.5, 1e-6))
check("標準7(1) √3 = 1.73、√5 = 2.24", shown(math.sqrt(3), "1.73") and shown(math.sqrt(5), "2.24"))
cnt = lambda R: sum(1 for j in range(200) if R > j * pi / 2)
check("標準7(2) 面積÷h = 2R/π、束縛状態の数との差は 0 以上 1 未満（R = 0.1〜40）", close(area(lambda s: 0.0 if abs(s) < 1 else 16.0, 16.0, -1, 1), 8 / pi, 1e-6) and all(0 <= cnt(r) - 2 * r / pi < 1 for r in np.linspace(0.1, 40, 777)))
check("標準7(3) V字の谷：面積÷h = (8/3)·15/(2π) = 20/π = 6.4（数値積分）", close(area(lambda s: 100 * abs(s) / 1.5, 100.0, -1.5, 1.5, [0]), 20 / pi, 1e-6) and shown(20 / pi, "6.4") and close(math.sqrt(3.81 / C) * 1.5, 15, 1e-9))
xs = np.linspace(-12, 12, 24001)[1:-1]
wv = levels(100 * np.minimum(np.abs(xs) / 1.5, 1.0), xs, 9)[0]
check(f"標準7(4) V字の谷を格子で解くと、V0 より低い準位は7つ（7番目 {wv[6] * C:.2f} eV、8番目は V0 より上）", wv[6] < 100 < wv[7])
check("標準7(4) デルタ関数の極限：2aV0 を保って a → 0 で R² ∝ a → 0、束縛状態は1つ", cnt(math.sqrt(1e-6)) == 1 and 2 * math.sqrt(1e-6) / pi < 1e-3)
check("標準7 確かめ：R = 4 で 2.5 と 3、R = 40 で 25.5 と 26", shown(8 / pi, "2.5") and cnt(4) == 3 and shown(80 / pi, "25.5") and cnt(40) == 26)
check("標準7 誤り1：半分だと R = 4 で 1.3、誤り2：ħ で割ると 40", shown(4 / pi, "1.3") and close(20 / pi * 2 * pi, 40))
check("標準7 もう一歩：無限井戸の E_n 以下の面積は nh", all(close(area(lambda s: 0.0, (n * pi) ** 2, 0, 1), n, 1e-9) for n in (1, 2, 3)))

# ── 標準8　箱の中に、引力の点を置く（L = 1、ħ²/2m = 1、E1 = π²） ─────
def even(kl):
    """偶の準位（E1 単位）：E < 0 の1つ（なければ None）と、E > 0 の低いほうから3つ。"""
    neg = -(brentq(lambda q: math.tanh(q / 2) - q / kl, 1e-6, kl) / pi) ** 2 if kl > 2.0001 else None
    f = lambda q: q * math.cos(q / 2) - kl * math.sin(q / 2)
    pos = []
    for j in range(4):
        lo, hi = max(2 * j * pi, 1e-3), (2 * j + 1) * pi
        if f(lo + 1e-9) * f(hi) < 0:
            pos.append((brentq(f, lo + 1e-9, hi) / pi) ** 2)
    return neg, pos


xb = np.linspace(-0.5, 0.5, 8001)[1:-1]
for kl in (1.0, 5.12, 10.0):
    Vd = np.zeros_like(xb)
    Vd[len(xb) // 2] = -2 * kl / (xb[1] - xb[0])
    num = levels(Vd, xb, 5)[0] / pi**2
    ng, ps = even(kl)
    want = ([ng] if ng is not None else [ps[0]]) + [4] + [ps[0 if ng is not None else 1]] + [16] + [ps[1 if ng is not None else 2]]
    check(f"標準8(1) κ0L = {kl}：格子で数値的に解いた下から5つの準位が、条件式と一致（{', '.join(f'{v:.2f}' for v in want)}）", all(close(p, q, 0.01, 0.02) for p, q in zip(num, want)))
check("標準8(2) 境目は κ0L = 2、L = 1.0 nm の電子で 4×0.0381 = 0.15 eV·nm", even(1.99)[0] is None and -0.05 < even(2.02)[0] < 0 and shown(4 * C, "0.15"))
E18 = C * pi**2
check("標準8(3) tanh 2.5275 = 0.9873 = 5.055/5.12、tan 4.16 = 1.62、8.32/5.12 = 1.63", shown(math.tanh(2.5275), "0.9873") and shown(5.055 / 5.12, "0.9873") and shown(math.tan(4.16), "1.62") and shown(8.32 / 5.12, "1.63"))
ng, ps = even(5.12)
check("標準8(3) −0.97 eV（−2.6E1）と 2.6 eV（7.0E1）。条件式の正確な解でも同じ", shown(-C * 5.055**2, "-0.97") and shown(C * 8.32**2, "2.6") and shown(E18, "0.376") and shown(ng * E18, "-0.97") and shown(ps[0] * E18, "2.6") and shown(-C * 5.055**2 / E18, "-2.6") and shown(C * 8.32**2 / E18, "7.0"))
check("標準8 図1 の点：−2.59 と 7.02（κ0L = 5.12）", shown(ng, "-2.59") and shown(ps[0], "7.02"))
ng, ps = even(5000)
check("標準8(4) 強い極限：偶の準位は 4E1、16E1 に上から、いちばん低い準位は −(κ0L/π)² E1", 4 < ps[0] < 4.01 and 16 < ps[1] < 16.03 and close(ng, -(5000 / pi) ** 2, 1e-9))
check("標準8(4) 3番目の節：α = 0 で L/6、強い極限で 0 へ", close(0.5 - pi / (3 * pi), 1 / 6) and 0 < 0.5 - pi / (math.sqrt(ps[0]) * pi) < 1e-3)
check("標準8 確かめ：弱い極限で E1、9E1、25E1、箱がなければ −1.00 eV、1/κ0 = 0.20 nm", all(close(p, q, 0.002) for p, q in zip(even(0.001)[1], (1, 9, 25))) and shown(-C * 5.12**2, "-1.00") and shown(1 / 5.12, "0.20"))
check("標準8 誤り1：k/(2κ0) = 0.81、境目は κ0L = 1", shown(8.32 / 5.12 / 2, "0.81"))
rep = even(-5000)
fr = lambda q: q * math.cos(q / 2) + 5000 * math.sin(q / 2)
check("標準8 もう一歩：強い斥力では E1、9E1 が 4E1、16E1 に下から近づく", 3.98 < (brentq(fr, 0.5 * pi, 2 * pi) / pi) ** 2 < 4 and 15.9 < (brentq(fr, 2.5 * pi, 4 * pi) / pi) ** 2 < 16)

# ── 標準9　冷やしても残るゆれ ────────────────────────
for q in (0.05, 0.368, 0.9):
    s = sum((1 - q) * q**n * (n + 0.5) for n in range(3000))
    check(f"標準9(1) q = {q}：Σ(1−q)qⁿ(n + 1/2) = (1/2)(1+q)/(1−q)、⟨n⟩ = q/(1−q)", close(s, 0.5 * (1 + q) / (1 - q), 1e-9) and close(s - 0.5, q / (1 - q), 1e-9))
g9 = lambda s: (1 + math.exp(-1 / s)) / (1 - math.exp(-1 / s))
check("標準9(2) 高温で 2kBT/ħω、低温で1、kBT = ħω で 2.16、古典の 1.08 倍", close(g9(50), 100, 1e-3) and close(g9(0.03), 1, 1e-9) and shown(g9(1), "2.16") and shown(1.368 / 0.632, "2.16") and shown(g9(1) / 2, "1.08") and shown(math.exp(-1), "0.368"))
KB, U = 1.38e-23, 1.66e-27
dat = {}
for nm, mu, a, Th, w, m, s_, pc, sp_ in (("ネオン", 20, 0.32, 60, "7.85e12", "3.32e-26", "1.4e-11", "4", "2.0"), ("ヘリウム", 4, 0.36, 25, "3.27e12", "6.64e-27", "4.9e-11", "14", "0.071")):
    om = KB * Th / HB
    sg = math.sqrt(HB / (2 * mu * U * om))
    dat[nm] = (sg, mu * U * om**2, sg / (a * 1e-9), om)
    check(f"標準9(3) {nm}：ω = {w}、m = {m} kg、σ = {s_} m、間隔の {pc}%、ばね定数 {sp_} N/m", shown(om, w) and shown(mu * U, m) and shown(sg, s_) and shown(100 * dat[nm][2], pc) and shown(dat[nm][1], sp_))
rk = dat["ネオン"][1] / dat["ヘリウム"][1]
check("標準9(3) ばね定数は 29 分の1、積の平方根は 12 分の1、σ は 3.5 倍", shown(rk, "29") and shown(math.sqrt(5 * rk), "12") and shown(dat["ヘリウム"][0] / dat["ネオン"][0], "3.5"))
check("標準9(4) 1割の目安：ネオン < 10% < ヘリウム", dat["ネオン"][2] < 0.1 < dat["ヘリウム"][2])
check("標準9 確かめ：kB×6.25 K = 8.6e-23 J、(1/2)·0.071·(4.9e-11)² = 8.5e-23 J", shown(KB * 6.25, "8.6e-23") and shown(0.5 * 0.071 * 4.9e-11**2, "8.5e-23") and close(0.5 * dat["ヘリウム"][1] * dat["ヘリウム"][0] ** 2, HB * dat["ヘリウム"][3] / 4, 1e-9))
check("標準9 誤り2：ℓ なら 6.3% と 19%（結論は同じ）", shown(141.4213562 * dat["ネオン"][2], "6.3") and shown(141.4213562 * dat["ヘリウム"][2], "19"))
check("標準9 誤り1：1−q を忘れると q/(1−q)² で、高温で (kBT/ħω)²", close(math.exp(-1 / 200) / (1 - math.exp(-1 / 200)) ** 2, 200**2, 1e-3))

# ── 標準10　壁を2つずつ寄せると、帯のまんなかが割れる ────────────
def M(kk, g, s):
    return np.array([[(1 - 1j * g) * cmath.exp(1j * kk * s), -1j * g * cmath.exp(-1j * kk * s)], [1j * g * cmath.exp(1j * kk * s), (1 + 1j * g) * cmath.exp(-1j * kk * s)]])


# 行列 M そのものを、つなぎの条件（値が続き、傾きが 2gk φ とぶ）から確かめる
A, B, kk, g, s = 0.7 + 0.2j, -0.3 + 0.9j, 1.7, 0.8, 1.3
lv, ld = A * cmath.exp(1j * kk * s) + B * cmath.exp(-1j * kk * s), 1j * kk * (A * cmath.exp(1j * kk * s) - B * cmath.exp(-1j * kk * s))
A2, B2 = M(kk, g, s) @ np.array([A, B])
check("標準10 問題文の M(s) は、壁で φ が続き、傾きが 2gkφ とぶ条件を満たす", abs(A2 + B2 - lv) < 1e-12 and abs(1j * kk * (A2 - B2) - ld - 2 * g * kk * lv) < 1e-12)
ok = True
for kk, g, a, b in ((1.1, 0.7, 1.3, 0.2), (2.3, 1.4, 0.9, 0.5), (0.4, 3.1, 2.0, 1.1), (5.2, 0.6, 1.0, 0.05)):
    t = np.trace(M(kk, g, a - b) @ M(kk, g, a + b)) / 2
    F = math.cos(kk * a) + g * math.sin(kk * a)
    mid = (1 - g * g) * math.cos(2 * kk * a) + 2 * g * math.sin(2 * kk * a) + g * g * math.cos(2 * kk * b)
    ok &= abs(t - (2 * F * F - 1 - 2 * g * g * math.sin(kk * b) ** 2)) < 1e-12 and abs(t - mid) < 1e-12
check("標準10(1) 行列を数値でかけたトレース/2 = 2F² − 1 − 2g² sin² kb = 途中の式", ok)
P = 3.0
F = lambda y: math.cos(y) + P * math.sin(y) / y
G = lambda y, b=0.05: np.trace(M(y, P / y, 1 - b) @ M(y, P / y, 1 + b)).real / 2
y0 = brentq(F, 2, 3)
dF = (F(y0 + 1e-5) - F(y0 - 1e-5)) / 2e-5
check("標準10(3) 問題文の値：帯 1.98〜π、禁制帯 〜4.35、F = 0 は 2.46、g = 1.22、傾き −1.89", shown(brentq(lambda y: F(y) - 1, 1.5, 2.5), "1.98") and shown(brentq(lambda y: F(y) + 1, pi + 0.01, 6), "4.35") and shown(y0, "2.46") and shown(P / y0, "1.22") and shown(dF, "-1.89"))
lo = brentq(lambda y: G(y) + 1, 2.0, y0 - 1e-6)
hi = brentq(lambda y: G(y) + 1, y0 + 1e-6, 3.0)
check("標準10(3) kb = 0.123、g sin kb = 0.150、ずれ 0.079 → 2.38〜2.54、幅 0.79E0（近似）", shown(0.05 * 2.46, "0.123") and shown(1.22 * 0.123, "0.150") and shown(0.150 / 1.89, "0.079") and shown(2.46 - 0.079, "2.38") and shown(2.46 + 0.079, "2.54") and shown(2.54**2 - 2.38**2, "0.79"))
check("標準10 確かめ：数値で解くと 2.378〜2.536、幅 0.78E0。もとの禁制帯は約 9E0 で、1割足らず", shown(lo, "2.378") and shown(hi, "2.536") and shown(hi**2 - lo**2, "0.78") and shown(4.35**2 - pi**2, "9") and 0.08 < (hi**2 - lo**2) / (4.35**2 - pi**2) < 0.1)
bot, top = brentq(lambda y: G(y) - 1, 1.8, 2.2), brentq(lambda y: G(y) - 1, 3.05, 3.4)
check("標準10 図2：下の枝 1.97147〜2.3782、上の枝 2.53646〜3.15332、E は 3.9〜9.9、すき間は 5.7〜6.4", close(bot, 1.97147, 1e-5) and close(lo, 2.3782, 1e-5) and close(hi, 2.53646, 1e-5) and abs(top - 3.15333) < 2e-5 and shown(1.98**2, "3.9") and shown(pi**2, "9.9") and shown(lo**2, "5.7") and shown(hi**2, "6.4"))
cK = lambda y, up: (pi - math.acos(G(y)) / 2) if up else math.acos(G(y)) / 2
check("標準10(3) Ka と π − Ka は cos 2Ka が同じ。動かす前の Ka に近いのは、下の枝で π/2 の左、上の枝で右", all(close(math.cos(2 * cK(y, u)), G(y), 1e-9) and close(math.cos(2 * (pi - cK(y, u))), G(y), 1e-9) and abs(cK(y, u) - math.acos(F(y))) < abs(cK(y, not u) - math.acos(F(y))) for y, u in ((2.0, False), (2.2, False), (2.37, False), (2.545, True), (2.8, True), (3.1, True))))
sh = []
for Kv in np.linspace(0.0, pi / 2 - 1e-3, 60):
    be = brentq(lambda y: F(y) - math.cos(Kv), 1.9, pi)
    af = brentq(lambda y: G(y) - math.cos(2 * Kv), bot - 1e-7, lo)
    sh.append(af**2 - be**2)
check(f"標準10(4) 下の半分では、どの K でもエネルギーが下がる（変化 {sh[0]:.3f}〜{sh[-1]:.3f} E0）。まんなかの近くがいちばん大きい", max(sh) < 0 and min(sh) == sh[-1])
check("標準10 誤り1：トレースの積だと F = 1 で cos 2Ka = 2、誤り2：片側だけだと 0.39E0", close(4 / 2, 2) and shown(2 * 2.46 * 0.079, "0.39"))
kk, g = 1.3, 0.9
check("標準10 確かめ：b = a で、間隔 2a・強さ2倍の列 cos 2ka + 2g sin 2ka", close(np.trace(M(kk, g, 0.0) @ M(kk, g, 2.0)).real / 2, math.cos(2.6) + 2 * g * math.sin(2.6)))

# ── 標準11　原子はなぜつぶれないのか ─────────────────────
A, B = C, 1.44
rr = np.linspace(0.005, 0.5, 200001)
Er = A / rr**2 - B / rr
check("標準11(1) E(r) の最小は r0 = 0.053 nm、−13.6 eV（格子で探しても同じ）", shown(2 * A / B, "0.053") and shown(-B * B / (4 * A), "-13.6") and shown(rr[Er.argmin()], "0.053") and shown(Er.min(), "-13.6"))
Gm = 6.67e-11 * ME * 1.67e-27
el = 1.44 * EV * 1e-9
check("標準11(3) GmM = 1.01e-67 J·m、電気は 2.30e-28 J·m、比 2.3e39、大きさ 1.2e29 m（ħ²/(Gm²M) とも一致）", shown(Gm, "1.01e-67") and shown(el, "2.30e-28") and shown(el / Gm, "2.3e39") and shown(2 * A / B * 1e-9 * el / Gm, "1.2e29") and shown(0.053e-9 * 2.3e39, "1.2e29") and shown(HB**2 / (6.67e-11 * ME**2 * 1.67e-27), "1.2e29"))
check("標準11(4) 運動量 ħ/(2r) なら 0.013 nm、−54 eV", shown(2 * A / 4 / B, "0.013") and shown(-B * B / A, "-54"))
r0 = 2 * A / B
check("標準11 確かめ：r0 = 0.0529 で 13.6 eV と −27.2 eV", shown(r0, "0.0529") and shown(A / 0.0529**2, "13.6") and shown(-B / 0.0529, "-27.2"))
check("標準11 誤り1：A/B = 0.026 nm で E = 0、誤り2：B² に反比例だと 3e68 m", shown(A / B, "0.026") and abs(A / (A / B) ** 2 - B / (A / B)) < 1e-12 and shown(r0 * 1e-9 * (el / Gm) ** 2, "3e68"))

sys.exit(0 if ok_all else 1)
