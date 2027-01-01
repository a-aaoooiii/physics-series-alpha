#!/usr/bin/env python3
"""問題集 第38巻「量子力学Ⅰ」基本1〜10 の検算（甲）。
問題文・解説・確かめ・よくある誤り・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と数値（数値積分、
細かい格子でのフーリエ変換、方程式を数値で追う計算）で確かめる。各行が OK か NG で始まり、1つでも NG なら終了コード1。
使い方: python3 -B ja/problems/p38/checks/check_p38_kihon.py"""
import cmath
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp

pi = math.pi
ng = 0


def check(name, cond):
    global ng
    ok = bool(cond)
    print(("OK  " if ok else "NG  ") + name)
    ng += 0 if ok else 1


def close(a, b, tol=1e-6):
    return abs(a - b) <= tol * max(1.0, abs(b))


def shown(exact, text):
    """解説に書いた丸めた値 text が、丸める前の値 exact を同じけた数で四捨五入したものか（text は "2.2e-14" の形でもよい）"""
    t = Decimal(text)
    q = Decimal(1).scaleb(t.as_tuple().exponent)
    return Decimal(repr(float(exact))).quantize(q, rounding=ROUND_HALF_UP) == t


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


h, hbar, me, qe = 6.63e-34, 1.055e-34, 9.11e-31, 1.60e-19
hc = 1240.0  # eV·nm
rad = math.radians

# ═════════ 基本1　同じ電力の光、色だけちがう
W = 2.5
ev = {"A": hc / 310, "B": hc / 310, "C": hc / 248, "D": hc / 620}
pw = {"A": 1.0e-6, "B": 2.0e-6, "C": 1.0e-6, "D": 10e-6}
check("基本1(1) 光子 4.0、4.0、5.0、2.0 eV", [ev[k] for k in "ABCD"] == [4.0, 4.0, 5.0, 2.0])
Nph = {k: pw[k] / (ev[k] * qe) for k in "ABCD"}
cur = {k: (Nph[k] / 100 * qe if ev[k] > W else 0.0) for k in "ABCD"}
check("基本1(1) A の光子1個 6.4×10⁻¹⁹ J、毎秒 1.56×10¹² 個、電子 1.56×10¹⁰ 個", close(4.0 * qe, 6.4e-19, 1e-9) and shown(Nph["A"], "1.56e12") and shown(Nph["A"] / 100, "1.56e10"))
check("基本1(1) 電流 2.5、5.0、2.0、0 nA", close(cur["A"], 2.5e-9) and close(cur["B"], 5.0e-9) and close(cur["C"], 2.0e-9) and cur["D"] == 0)
check("基本1(1) C は A の 0.80 倍（光子の数 4.0/5.0）", close(Nph["C"] / Nph["A"], 0.80) and close(2.5 * 0.80, 2.0))
check("基本1(2) 左端 −1.5 V（A・B）、−2.5 V（C）", ev["A"] - W == 1.5 and ev["B"] - W == 1.5 and ev["C"] - W == 2.5)


def curve1(i0, v0, v):  # 図1 の線（途中の形の1つの例）
    if v <= -v0:
        return 0.0
    if v >= 1:
        return i0
    u = (v + v0) / (1 + v0)
    return i0 * u * u * (3 - 2 * u)


vs = np.linspace(-3, 2.6, 5601)
dAC = np.array([curve1(2.5, 1.5, v) - curve1(2.0, 2.5, v) for v in vs])
check("基本1(2) 図1：−1.5 V では C が上、右端では A が上、途中で1回交わる",
      curve1(2.5, 1.5, -1.5) == 0 and curve1(2.0, 2.5, -1.5) > 0 and dAC[-1] > 0
      and int(np.sum((dAC[:-1] < 0) & (dAC[1:] >= 0))) == 1)
check("基本1(2) 図1の線は減らずに増える", all(np.diff([curve1(i, v0, v) for v in vs]).min() >= -1e-12 for i, v0 in ((2.5, 1.5), (5, 1.5), (2, 2.5))))
check("基本1(3) K_max の差は 1.0 eV、電力の比 D/A は 10", (ev["C"] - W) - (ev["A"] - W) == 1.0 and close(pw["D"] / pw["A"], 10))
check("基本1 確かめ（極限）496 nm で 2.5 eV、620 nm はそれより長い", close(hc / 496, 2.5) and 620 > 496)
check("基本1 確かめ（数値）電子が持ち出すのは A 3.75 nW、C 5.0 nW で、1.0 μW の 1% より小さい", close(2.5 * 1.5, 3.75) and close(2.0 * 2.5, 5.0) and 5.0e-9 < 0.01 * 1.0e-6)
check("基本1 誤り C の光子 8.0×10⁻¹⁹ J、毎秒 1.25×10¹² 個", close(5.0 * qe, 8.0e-19, 1e-9) and close(Nph["C"], 1.25e12))
check("基本1 誤り B の左端 −3.0 V なら 5.5 eV が要る（4.0 eV では足りない）", 3.0 + W == 5.5 and 4.0 < 5.5)

# ═════════ 基本2　同じエネルギーなら、どちらの波が短いか
mce, mcn = 5.1e5, 9.4e8


def lam(E, mc2):  # E ≪ mc² の式
    return hc / math.sqrt(2 * mc2 * E)


def lam_true(E, mc2):  # いつでも成り立つ式から
    return hc / math.sqrt((E + mc2) ** 2 - mc2**2)


check("基本2 与えた値 √1.02 ≈ 1.01、√18.8 ≈ 4.34、log 2・log 3", shown(math.sqrt(1.02), "1.01") and shown(math.sqrt(18.8), "4.34") and shown(math.log10(2), "0.30") and shown(math.log10(3), "0.48"))
check("基本2 2mc² は電子 1.02×10⁶ eV、中性子 18.8×10⁸ eV", close(2 * mce, 1.02e6) and close(2 * mcn, 18.8e8))
check("基本2(1) 比 = √(E/2mc²)", all(close(lam(E, m) / (hc / E), math.sqrt(E / 2 / m), 1e-12) for E in (1e-3, 1, 100, 1e4) for m in (mce, mcn)))
check("基本2(1) 100 eV：光子 12.4 nm、電子 0.12 nm（正しい式でも）、およそ 1/100", close(hc / 100, 12.4) and shown(lam(100, mce), "0.12") and shown(lam_true(100, mce), "0.12") and shown(lam(100, mce) / 12.4, "0.01"))
check("基本2(1) 電子の pc = 1.01×10⁴ eV", shown(math.sqrt(2 * mce * 100), "1.01e4"))
check("基本2(2) 1 eV での波長 1240、1.2、0.029 nm、対数 3.1、0.1、−1.5", shown(lam(1, mce), "1.2") and shown(lam(1, mcn), "0.029") and shown(math.log10(1240), "3.1") and shown(math.log10(lam(1, mce)), "0.1") and shown(math.log10(lam(1, mcn)), "-1.5"))
check("基本2(2) 与えた log 2 ≈ 0.30・log 3 ≈ 0.48 だけで出した対数 3.08、0.08、−1.52、1.60 が、3.1、0.1、−1.5、1.6 に合う", all(shown(v, t) for v, t in ((0.48 + 0.60 + 2, "3.1"), (0.48 + 0.60 - 1, "0.1"), (0.48 - 2, "-1.5"), (0.60 + 1, "1.6"))) and close(0.48 - 1, -0.52))
sl = lambda f, a, b: (math.log10(f(10**b)) - math.log10(f(10**a))) / (b - a)
check("基本2(2) 傾き −1、−1/2、−1/2", close(sl(lambda E: hc / E, -3, 4), -1) and close(sl(lambda E: lam(E, mce), -3, 4), -0.5) and close(sl(lambda E: lam(E, mcn), -3, 4), -0.5))
check("基本2(2) 43 倍ずれて平行、log 43 ≈ 1.6", shown(lam(1, mce) / lam(1, mcn), "43") and shown(math.log10(43), "1.6") and shown(4.34e4 / 1.01e3, "43"))
pc3 = hc / 0.30
check("基本2(2) 0.30 nm：log = −0.52、pc = 4.13×10³ eV、2乗 1.71×10⁷", shown(math.log10(0.30), "-0.52") and shown(pc3, "4.13e3") and shown(pc3**2, "1.71e7"))
check("基本2(2) 光子 4.1 keV、電子 17 eV、中性子 9.1 meV", shown(pc3 / 1e3, "4.1") and shown(pc3**2 / 2 / mce, "17") and shown(pc3**2 / 2 / mcn * 1e3, "9.1"))
check("基本2(2) 横軸の読み 3.6、1.2、−2.0（図の点 3.616、1.224、−2.042）", all(shown(math.log10(v), t) for v, t in ((pc3, "3.6"), (pc3**2 / 2 / mce, "1.2"), (pc3**2 / 2 / mcn, "-2.0"), (pc3, "3.616"), (pc3**2 / 2 / mce, "1.224"), (pc3**2 / 2 / mcn, "-2.042"))))
check("基本2 図1(a) 中性子の線が枠の下（log λ = −2）を出る横軸 0.913", shown(math.log10(hc**2 / 2 / mcn / 0.01**2), "0.913"))
check("基本2(3) (1) の式の交点 E = 2mc² = 1.02×10⁶ eV（図の横軸 6.0086）", close(lam(2 * mce, mce), hc / (2 * mce)) and shown(math.log10(2 * mce), "6.0086"))
Es, Ms, pcs = sp.symbols("E M pc", positive=True)
check("基本2(3) (pc)² = E² + 2E·mc²", zero(sp.solve(sp.Eq((Es + Ms) ** 2, pcs**2 + Ms**2), pcs)[0] ** 2 - (Es**2 + 2 * Es * Ms)))
check("基本2(3) 正しい式では、どのエネルギーでも電子の波長のほうが短い", all(lam_true(10**x, mce) < hc / 10**x for x in np.linspace(-3, 12, 200)))
check("基本2 確かめ（極限）比 1/√(1 + 2mc²/E) は、低いと √(E/2mc²)、高いと 1", close(lam_true(1e-2, mce) / (hc / 1e-2) / math.sqrt(1e-2 / 2 / mce), 1, 1e-6) and close(lam_true(1e12, mce) / (hc / 1e12), 1, 1e-5) and close(lam_true(3e5, mce) / (hc / 3e5), 1 / math.sqrt(1 + 2 * mce / 3e5)))
check("基本2 確かめ（数値）E = 2mc² で (pc)² = 2E²、比 0.71", close((hc / lam_true(2 * mce, mce)) ** 2, 2 * (2 * mce) ** 2) and shown(lam_true(2 * mce, mce) / (hc / 2 / mce), "0.71"))
check("基本2 誤り 波長 12.4 nm は間隔 0.2 nm より長く、d sin φ = λ の角がない", 12.4 / 0.2 > 1)
check("基本2 誤り 54 eV の電子：hc/E なら 23 nm で角がなく、正しい式の 0.167 nm なら間隔 0.215 nm で角がある", shown(hc / 54, "23") and hc / 54 > 0.215 and shown(lam(54, mce), "0.167") and lam(54, mce) < 0.215)
check("基本2 もう一歩 0.10 nm：光子 12 keV、電子 150 eV、中性子 0.08 eV", shown(hc / 0.10 / 1e3, "12") and shown((hc / 0.10) ** 2 / 2 / mce, "1.5e2") and shown((hc / 0.10) ** 2 / 2 / mcn, "0.08"))

# ═════════ 基本3　スリットを1つ閉じると、明るくなる場所
def P(slits, d):  # 開いたスリット（0,1,2）の波を足して2乗（P₀ = 1）
    return abs(sum(cmath.exp(1j * s * d) for s in slits)) ** 2


ds = np.linspace(0, 2 * pi, 3601)
check("基本3(1) 3つ開けると (1 + 2cosδ)²", all(close(P((0, 1, 2), d), (1 + 2 * math.cos(d)) ** 2) for d in ds[::10]))
check("基本3(1) 0・90・120・180° で 9、1、0、1 倍", all(close(P((0, 1, 2), rad(a)), v) for a, v in ((0, 9), (90, 1), (120, 0), (180, 1))))
check("基本3(2) 真ん中を閉じると 4cos²δ、4、0、1、4 倍", all(close(P((0, 2), d), 4 * math.cos(d) ** 2) for d in ds[::10]) and all(close(P((0, 2), rad(a)), v) for a, v in ((0, 4), (90, 0), (120, 1), (180, 4))))
check("基本3(3) δ = 180° の和の長さは c から 2c（4倍）", close(abs(sum(cmath.exp(1j * s * pi) for s in (0, 1, 2))), 1) and close(abs(1 + cmath.exp(2j * pi)), 2))
check("基本3(4) 明るくなるのは cosδ < −1/4", all((P((0, 2), d) > P((0, 1, 2), d)) == (math.cos(d) < -0.25) for d in ds if abs(math.cos(d) + 0.25) > 1e-9))
a0 = math.degrees(math.acos(-0.25))
check("基本3(4) δ は 104°〜256°（図の帯 104.48〜255.52）", shown(a0, "104") and shown(360 - a0, "256") and shown(a0, "104.48") and shown(360 - a0, "255.52"))
m3 = quad(lambda d: P((0, 1, 2), d), 0, 2 * pi)[0] / 2 / pi
m2 = quad(lambda d: P((0, 2), d), 0, 2 * pi)[0] / 2 / pi
check("基本3(4) 1周の平均 3P₀ と 2P₀", close(m3, 3) and close(m2, 2))
check("基本3 確かめ（極限）δ = 0 で N²", close(P((0, 1, 2), 0), 9) and close(P((0, 2), 0), 4))
check("基本3 図2 δ = 120° で3つの矢印は閉じ、ψ₁ + ψ₃ = −ψ₂", abs(sum(cmath.exp(1j * s * rad(120)) for s in (0, 1, 2))) < 1e-12 and abs(1 + cmath.exp(2j * rad(120)) + cmath.exp(1j * rad(120))) < 1e-12)
check("基本3 誤り 4P₀cos²(δ/2) は δ = 180° で0（本当は 4P₀）", close(4 * math.cos(pi / 2) ** 2, 0) and close(P((0, 2), pi), 4))
check("基本3 もう一歩 端を閉じると 4P₀cos²(δ/2)、180° で0、平均 2P₀", all(close(P((0, 1), d), 4 * math.cos(d / 2) ** 2) for d in ds[::50]) and close(P((0, 1), pi), 0) and close(quad(lambda d: P((0, 1), d), 0, 2 * pi)[0] / 2 / pi, 2))

# ═════════ 基本4　波の形から、ポテンシャルを読む
K2, K1 = 1.50, 0.0381  # h²/2m、ℏ²/2m（eV·nm²）
check("基本4 与えた定数：h²/2m ≈ 1.5、ℏ²/2m ≈ 0.038 eV·nm²（電子）", shown(h * h / 2 / me / qe * 1e18, "1.5") and shown(hbar**2 / 2 / me / qe * 1e18, "0.038"))
E4 = K2 / 0.50**2
VB = E4 - K2 / 1.0**2
kap = 1 / (2 * 0.098)
VC = E4 + K1 * kap**2
check("基本4(1) E = 6.0 eV、V_B = 4.5 eV", close(E4, 6.0) and close(VB, 4.5))
check("基本4(2) κ = 5.1 nm⁻¹、V_C − E = 1.0 eV、V_C = 7.0 eV", shown(kap, "5.1") and shown(K1 * kap**2, "1.0") and shown(K1 * 5.1**2, "1.0") and shown(VC, "7.0"))
check("基本4(3) 8.0 eV の波長 0.43、0.65、1.2 nm", shown(math.sqrt(K2 / 8.0), "0.43") and shown(math.sqrt(K2 / 3.5), "0.65") and shown(math.sqrt(K2 / 1.0), "1.2") and close(math.sqrt(1.5 / 8), math.sqrt(3) / 4) and close(1.5 / 3.5, 3 / 7) and shown(1.73 / 4, "0.43"))
kA, kB = 2 * pi / 0.5, 2 * pi
fA = lambda x: math.cos(kA * x) - kap / kA * math.sin(kA * x)
fB = lambda x: math.cos(kB * x) - kap / kB * math.sin(kB * x)
# 方程式 φ'' = (V − E)φ/K1' を数値で追って図1の形を確かめる（K1' = K2/4π² とし、波長がちょうど 0.50・1.0 nm になるようにする）
K1e = K2 / (4 * pi**2)
Vf = lambda x: 0.0 if x < 0 else (4.5 if x < 1.0 else E4 + K1e * kap**2)
s1 = solve_ivp(lambda x, y: [y[1], (4.5 - E4) / K1e * y[0]], (1.0, 0.0), [1.0, -kap], rtol=1e-10, atol=1e-12, dense_output=True)
s0 = solve_ivp(lambda x, y: [y[1], (0 - E4) / K1e * y[0]], (0.0, -1.12), list(s1.y[:, -1]), rtol=1e-10, atol=1e-12, dense_output=True)
check("基本4 図1：C で減る解を左へ追うと、図の A・B の線になる", all(close(s1.sol(x)[0], fB(x), 1e-6) for x in np.linspace(0, 1, 21)) and all(close(s0.sol(x)[0], fA(x), 1e-6) for x in np.linspace(-1.12, 0, 21)))
check("基本4 図1：A の山は x = −0.031 nm（となりは 0.50 nm 左）、B の節は 0.1415 と 0.6415 nm（半波長 0.50 nm）",
      all(close(fA(-math.atan(kap / kA) / kA - 0.5 * j), math.hypot(1, kap / kA)) for j in (0, 1)) and abs(fB(math.atan(kB / kap) / kB)) < 1e-12 and abs(fB(math.atan(kB / kap) / kB + 0.5)) < 1e-12 and shown(math.atan(kB / kap) / kB, "0.1415"))
check("基本4 もう一歩 振れ幅は B のほうが大きい", math.hypot(1, kap / kB) > math.hypot(1, kap / kA))
check("基本4 確かめ 間隔 6.0 → 1.5 は 1/4、波長は2倍", close(1.5 / 6.0, 0.25) and close(1.0 / 0.50, 2))
check("基本4 誤り 運動エネルギー 3.0 eV なら波長 0.71 nm、V_B = 3.0 eV", shown(math.sqrt(1.5 / 3.0), "0.71") and E4 - 3.0 == 3.0)
check("基本4 誤り 1/κ = 0.098 nm とすると κ = 10.2、V_C − E = 4.0、V_C ≈ 10 eV", shown(1 / 0.098, "10.2") and shown(K1 / 0.098**2, "4.0") and shown(E4 + K1 / 0.098**2, "10"))
check("基本4 誤り φ が 1/e（0.37）になる距離は 0.196 nm", close(1 / kap, 0.196) and shown(math.exp(-1), "0.37"))

# ═════════ 基本5　位相の曲がり方で、流れの向きが決まる
x, b = sp.symbols("x beta", real=True)
sg, m, hb, A, a, dt = sp.symbols("sigma m hbar A a Dt", positive=True)
psi = A * sp.exp(-x**2 / (4 * sg**2) + sp.I * b * x**2)
psic = A * sp.exp(-x**2 / (4 * sg**2) - sp.I * b * x**2)
rho = sp.simplify(psi * psic)
j5 = sp.simplify(hb / (2 * sp.I * m) * (psic * sp.diff(psi, x) - psi * sp.diff(psic, x)))
check("基本5 |ψ|² = A²e^(−x²/2σ²)", zero(rho - A**2 * sp.exp(-x**2 / (2 * sg**2))))
check("基本5(1) j = (2ℏβx/m)|ψ|²", zero(j5 - 2 * hb * b * x / m * rho))
check("基本5(2) ∂j/∂x = (2ℏβ/m)(1 − x²/σ²)|ψ|²", zero(sp.simplify((sp.diff(j5, x) - 2 * hb * b / m * (1 - x**2 / sg**2) * rho) / rho)))
drho = sp.simplify((psic * sp.I * hb / (2 * m) * sp.diff(psi, x, 2) - psi * sp.I * hb / (2 * m) * sp.diff(psic, x, 2)) / rho)
check("基本5(2) シュレディンガー方程式から直接：∂|ψ|²/∂t = (2ℏβ/m)(x²/σ² − 1)|ψ|²", zero(drho - 2 * hb * b / m * (x**2 / sg**2 - 1)))
check("基本5(2) j は左右で符号が逆、−a〜a の確率は 2j(a) の割合で減る", zero(j5.subs(x, -a) + j5.subs(x, a)) and zero(sp.simplify(j5.subs(x, -a) - j5.subs(x, a) + 2 * j5.subs(x, a))))
u = np.linspace(-3.2, 3.2, 6401)
jj = u * np.exp(-u * u / 2)
check("基本5(2) 図1：j の山と谷は ±σ、値は ±0.607（A²·2ℏβσ/m を単位）", abs(u[jj.argmax()] - 1) < 2e-3 and abs(u[jj.argmin()] + 1) < 2e-3 and shown(jj.max(), "0.607"))
psi0 = psi.subs(b, 0)
check("基本5(3) ψ'' = (x²/4σ⁴ − 1/2σ²)ψ（β = 0）", zero(sp.simplify(sp.diff(psi0, x, 2) / psi0 - (x**2 / (4 * sg**4) - 1 / (2 * sg**2)))))
ph = sp.expand(hb * dt / (2 * m) * (x**2 / (4 * sg**4) - 1 / (2 * sg**2)))
check("基本5(3) Δt のあとの位相の x² の係数は ℏΔt/(8mσ⁴)", zero(ph.coeff(x, 2) - hb * dt / (8 * m * sg**4)))


def evolve(psi_x, xs, t):  # 自由な粒子（ℏ = m = 1）を FFT で進める
    kk = 2 * pi * np.fft.fftfreq(len(xs), xs[1] - xs[0])
    return np.fft.ifft(np.fft.fft(psi_x) * np.exp(-1j * kk**2 * t / 2))


xs = np.linspace(-60, 60, 8192, endpoint=False)
dx = xs[1] - xs[0]
sd = lambda f: math.sqrt(np.sum(xs**2 * np.abs(f) ** 2) / np.sum(np.abs(f) ** 2))
g1 = np.exp(-xs**2 / 4).astype(complex)
w = {bt: sd(evolve(g1 * np.exp(1j * bt * xs**2), xs, 0.05)) for bt in (-0.5, 0.0, 0.5)}
check("基本5(3) 数値：β > 0 は広がり始め、β < 0 はすぼまり始める", w[0.5] > 1.01 and w[-0.5] < 0.99)
f0 = evolve(g1, xs, 0.02)
i1 = np.argmin(np.abs(xs - 1.0))
phs = np.unwrap(np.angle(f0[i1 - 200:i1 + 200]))
cf = np.polyfit(xs[i1 - 200:i1 + 200], phs, 2)[0]
check("基本5(3) 数値：β = 0 から短い時間 t のあとの位相の x² の係数 ≈ t/8（ℏ = m = σ = 1）", close(cf / (0.02 / 8), 1, 1e-3))
check("基本5 確かめ（数値）∫(x²/σ² − 1)|ψ|²dx = 0", zero(sp.integrate((x**2 / sg**2 - 1) * sp.exp(-x**2 / (2 * sg**2)), (x, -sp.oo, sp.oo))))
check("基本5 確かめ（極限）a → ∞ で j(a) → 0", sp.limit(j5.subs({b: 1, sg: 1, m: 1, hb: 1, A: 1}), x, sp.oo) == 0)
check("基本5 もう一歩 d⟨x²⟩/dt = 4ℏβσ²/m（符号と大きさは β で決まる）", zero(sp.integrate(x**2 * 2 * hb * b / m * (x**2 / sg**2 - 1) * sp.exp(-x**2 / (2 * sg**2)) / sp.sqrt(2 * sp.pi) / sg, (x, -sp.oo, sp.oo)) - 4 * hb * b * sg**2 / m))

# ═════════ 基本6　4枚のスケッチの、どこがおかしいか（a = 1、ℏ²/2m = 1）
V1, V2 = 90.0, 115.1698


def step(p, d, k, s):  # 波数 k の波を s だけ進める
    return p * math.cos(k * s) + d / k * math.sin(k * s), -p * k * math.sin(k * s) + d * math.cos(k * s)


def left(E):
    k1 = math.sqrt(E)
    return k1, math.sqrt(E - V1), math.sqrt(V2 - E), math.sin(k1), k1 * math.cos(k1)


k1, k2, ka, p1, d1 = left(110.25)
p2, d2 = step(p1, d1, k2, 1)
check("基本6 図2：k₁ = 10.5、k₂ = 4.5、κ = 2.218 で、x = 2a でもなめらかにつながる", close(k1, 10.5) and close(k2, 4.5) and shown(ka, "2.218") and abs(d2 / p2 + 2.218070) < 1e-5 and abs(ka - 2.218070) < 1e-5)
# 図2を、方程式を数値で追って確かめる
s6 = solve_ivp(lambda q, y: [y[1], ((0 if q < 1 else V1 if q < 2 else V2) - 110.25) * y[0]], (0, 3.0), [0, 10.5], rtol=1e-10, atol=1e-12, max_step=0.01)
check("基本6 図2：左の壁から数値で追うと、x = 3a で x = 2a の e^(−κa) = 0.11 倍まで減る", abs(s6.y[0, -1] / p2 - math.exp(-ka)) < 5e-3)
B2 = math.hypot(p1, d1 / k2)
check("基本6 図2：波長 0.60a と 1.40a、B₂ = 1.416、k₁/k₂ = 2.3 とのあいだ", shown(2 * pi / k1, "0.60") and shown(2 * pi / k2, "1.40") and shown(B2, "1.416") and shown(k1 / k2, "2.3") and 1 <= B2 <= k1 / k2)
check("基本6 確かめ sin 10.5 = −0.88、cos 10.5 = −0.48、2乗 0.77・0.23、B₂ ≈ 1.4", shown(math.sin(10.5), "-0.88") and shown(math.cos(10.5), "-0.48") and shown(math.sin(10.5) ** 2, "0.77") and shown(math.cos(10.5) ** 2, "0.23") and shown(math.sqrt(0.77 + 0.23 * (10.5 / 4.5) ** 2), "1.4") and shown(B2, "1.4"))


def right(E):
    kk1, kk2, kka = math.sqrt(E), math.sqrt(E - V1), math.sqrt(V2 - E)
    q1, e1 = step(1, -kka, kk2, -1)
    q0, e0 = step(q1, e1, kk1, -1)
    return kk1, kk2, kka, q1, e1, q0, e0


r = right(107)
n7 = math.hypot(r[3], r[4] / r[0])
check("基本6 (ア)：E = 107、x = 0 の値は振れ幅の 0.48 倍（0でない）。ほかの境目はつながる", shown(r[5] / n7, "0.48") and V1 < 107 < V2)
k93, _, ka93, p93, d93 = left(93)
q93, e93 = step(p93, d93, 14.143205, 1)
check("基本6 (イ)：E = 93、波数 14.143 で x = 2a もつながる。波長 0.44a は左の 0.65a より短い（正しい波数は √3）", abs(e93 / q93 + ka93) < 1e-4 and shown(2 * pi / 14.143205, "0.44") and shown(2 * pi / k93, "0.65") and close(math.sqrt(93 - V1), math.sqrt(3)))
k108, k2108, _, p108, d108 = left(108)
q108, e108 = step(p108, d108, k2108, 1)
s0_ = math.atan(-q108 * 2.5 / e108) / 2.5
check("基本6 (ウ)：E = 108、x = 2a までは正しく、x = 2.58a で軸に着く", q108 > 0 and e108 < 0 and shown(2 + s0_, "2.58") and abs(step(q108, e108, 2.5, s0_)[0]) < 1e-9)
r99 = right(99)
cc = r99[3] / math.sin(r99[0])
check("基本6 (エ)：E = 99、x = a で値は同じ、傾きは符号が逆（折れている）", close(cc * math.sin(r99[0]), r99[3]) and cc * r99[0] * math.cos(r99[0]) * r99[4] < 0)
Bs, ks, de, xx = sp.symbols("B k delta x", real=True)
ff = Bs * sp.sin(ks * xx + de)
check("基本6(3) φ² + φ'²/k² = B²", sp.simplify(ff**2 + sp.diff(ff, xx) ** 2 / ks**2 - Bs**2) == 0)
fa, ga, K1s, K2s = sp.symbols("f g k1 k2", positive=True)
B1q, B2q = fa**2 + ga**2 / K1s**2, fa**2 + ga**2 / K2s**2
check("基本6(3) B₂² − B₁² と (k₁/k₂)²B₁² − B₂² の式", zero(B2q - B1q - ga**2 * (1 / K2s**2 - 1 / K1s**2)) and zero(K1s**2 / K2s**2 * B1q - B2q - fa**2 * (K1s**2 / K2s**2 - 1)))
rng = np.random.default_rng(38)
ok = True
for _ in range(3000):
    kk = rng.uniform(1, 9)
    kk2 = kk * rng.uniform(0.05, 1)
    f_, g_ = rng.normal(), rng.normal() * kk
    q_ = math.sqrt((f_**2 + g_**2 / kk2**2) / (f_**2 + g_**2 / kk**2))
    ok &= 1 - 1e-12 <= q_ <= kk / kk2 + 1e-9
check("基本6(3) 振れ幅の比は 1 以上 k₁/k₂ 以下（乱数3000組）", ok)
check("基本6 もう一歩 φ' = 0 なら B₂ = B₁、φ = 0 なら B₂ = (k₁/k₂)B₁", zero((B2q - B1q).subs(ga, 0)) and zero((K1s**2 / K2s**2 * B1q - B2q).subs(fa, 0)))

# ═════════ 基本7　真ん中に薄い壁を立てる（L = 1、E₁ = 1）
phi = lambda n, q: math.sqrt(2) * math.sin(n * pi * q)
check("基本7(1) 偶数番目は中央で0、奇数番目は0でない", all(abs(phi(2 * j, 0.5)) < 1e-12 for j in range(1, 6)) and all(abs(phi(2 * j - 1, 0.5)) > 1 for j in range(1, 6)))
check("基本7(1) 幅 L/2 の井戸は 4j²E₁ = E_2j", all(close(j**2 / 0.5**2, (2 * j) ** 2) for j in range(1, 8)))
no_wall = sorted(n * n for n in range(1, 9))[:4]
wall = sorted(4 * j * j for j in range(1, 5) for _ in (0, 1))[:4]
check("基本7(2) 低い順に 1、4、9、16 と 4、4、16、16（1番目と3番目だけ上がる）", no_wall == [1, 4, 9, 16] and wall == [4, 4, 16, 16] and [q > p for p, q in zip(no_wall, wall)] == [True, False, True, False])
# 強い細い壁を入れた井戸を、格子で直接解いて確かめる
N = 799
H = np.zeros((N, N))
dd = 1 / (N + 1)
np.fill_diagonal(H, 2 / dd**2 / pi**2)
np.fill_diagonal(H[1:], -1 / dd**2 / pi**2)
np.fill_diagonal(H[:, 1:], -1 / dd**2 / pi**2)
e_no = np.linalg.eigvalsh(H)[:4]
H[N // 2, N // 2] += 1e9
e_w, v_w = np.linalg.eigh(H)
check("基本7(2) 数値：格子で解いたエネルギーも 1、4、9、16 と 4、4、16、16", np.allclose(e_no, [1, 4, 9, 16], rtol=1e-3) and np.allclose(e_w[:4], [4, 4, 16, 16], rtol=2e-2))
check("基本7(3) S と T：左で足すと √2φ₂、右で0、直交して規格化されている", all(close((abs(phi(2, q)) + phi(2, q)) / math.sqrt(2), math.sqrt(2) * phi(2, q) if q < 0.5 else 0.0) for q in np.linspace(0.01, 0.99, 50)) and close(quad(lambda q: phi(2, q) ** 2, 0, 1)[0], 1) and abs(quad(lambda q: abs(phi(2, q)) * phi(2, q), 0, 1, points=[0.5])[0]) < 1e-9)
check("基本7(3) 壁のない井戸：差 3E₁、半周期後に φ₁ + φ₂ が φ₁ − φ₂ の形", 2**2 - 1**2 == 3 and close(cmath.exp(-2j * pi * 3 * (1 / 6)).real, -1))
pl = lambda s: quad(lambda q: (phi(1, q) + s * phi(2, q)) ** 2 / 2, 0, 0.5)[0]
check("基本7(3) 左半分の確率は 0.92 → 0.08", shown(pl(1), "0.92") and shown(pl(-1), "0.08"))
check("基本7 別の確かめ 幅 L/2 のいちばん低い状態 √(4/L) sin(2πx/L) = √2φ₂", all(close(2 * math.sin(2 * pi * q), math.sqrt(2) * phi(2, q)) for q in np.linspace(0, 0.5, 11)) and close(quad(lambda q: 4 * math.sin(2 * pi * q) ** 2, 0, 0.5)[0], 1))
# もう一歩：少し通す壁では、S の側がわずかに低い
H[N // 2, N // 2] -= 1e9 - 3e4
e_t, v_t = np.linalg.eigh(H)
sym = lambda v: float(np.sum(v * v[::-1]))
check("基本7 もう一歩 少し通す壁では、左右で同じ符号の状態がわずかに低く、差が小さい", sym(v_t[:, 0]) > 0.99 and sym(v_t[:, 1]) < -0.99 and 0 < e_t[1] - e_t[0] < 1.0)

# ═════════ 基本8　左右対称な形は、8倍早く元に戻る
check("基本8(2) 奇数 n で n² − 1 は8の倍数", all((n * n - 1) % 8 == 0 for n in range(1, 400, 2)))
fac = lambda n, frac: cmath.exp(-2j * pi * ((n * n) % 840) * frac)
check("基本8(2) T/8 での因子は、奇数ならどれも e^(−iπ/4)", all(abs(cmath.exp(-2j * pi * n * n / 8) - cmath.exp(-1j * pi / 4)) < 1e-8 for n in range(1, 60, 2)))
check("基本8(3) T/4 での因子は、偶数なら1、奇数なら −i", all(abs(cmath.exp(-2j * pi * n * n / 4) - 1) < 1e-8 for n in range(2, 60, 2)) and all(abs(cmath.exp(-2j * pi * n * n / 4) + 1j) < 1e-8 for n in range(1, 60, 2)))
check("基本8(3) T/8 での偶数 n = 2j の因子は (−1)^j", all(abs(cmath.exp(-2j * pi * (2 * j) ** 2 / 8) - (-1) ** j) < 1e-8 for j in range(1, 30)))
q8 = np.linspace(0, 1, 1601)
ns = np.arange(1, 121)
S8 = np.sqrt(2) * np.sin(np.outer(ns, q8) * pi)


def coef(f):
    return np.trapezoid(S8 * f, q8, axis=1) if hasattr(np, "trapezoid") else np.trapz(S8 * f, q8, axis=1)


def at(cn, frac):
    return (cn * np.exp(-2j * pi * ns.astype(float) ** 2 * frac)) @ S8


bump = lambda c0, s: np.exp(-(q8 - c0) ** 2 / (4 * s * s))
fs = {"左右対称": bump(0.3, 0.04) + bump(0.7, 0.04), "符号が逆": bump(0.3, 0.04) - bump(0.7, 0.04), "進む波束": bump(0.35, 0.05) * np.exp(1j * 20 * pi * q8)}
dif = lambda f, frac: float(np.max(np.abs(np.abs(at(coef(f), frac)) ** 2 - np.abs(at(coef(f), 0)) ** 2)))
check("基本8(1) 左右対称な形では偶数 n の係数が0、符号が逆の形では奇数 n が0", np.max(np.abs(coef(fs["左右対称"])[1::2])) < 1e-9 and np.max(np.abs(coef(fs["符号が逆"])[0::2])) < 1e-9)
check("基本8(2) 数値：左右対称な形の確率密度は T/8 ごとに戻る（T/16 では戻らない）", dif(fs["左右対称"], 1 / 8) < 1e-6 and dif(fs["左右対称"], 3 / 8) < 1e-6 and dif(fs["左右対称"], 1 / 16) > 0.1)
check("基本8(3) 数値：符号が逆の形は T/4 で戻り、T/8 では戻らない", dif(fs["符号が逆"], 1 / 4) < 1e-6 and dif(fs["符号が逆"], 1 / 8) > 0.1)
check("基本8(3) 数値：進む波束は T/8 でも T/4 でも戻らず、T で戻る", dif(fs["進む波束"], 1 / 8) > 0.1 and dif(fs["進む波束"], 1 / 4) > 0.1 and dif(fs["進む波束"], 1.0) < 1e-6)
T8 = me * (4.0e-9) ** 2 / h
check("基本8(2) T_rev/8 = mL²/h = 2.2×10⁻¹⁴ s（幅 4.0 nm の電子）", shown(T8, "2.2e-14") and close(8 * me * (4.0e-9) ** 2 / h / 8, T8, 1e-12))
check("基本8 確かめ φ₁ と φ₃ の周期 h/(8E₁) = T_rev/8", 3**2 - 1**2 == 8)
check("基本8 確かめ 1・9・25 の π/4 の差は 2π と 4π", close((9 - 1) * pi / 4, 2 * pi) and close((25 - 9) * pi / 4, 4 * pi))
d24 = lambda s, q: (math.sin(2 * pi * q) * s + math.sin(4 * pi * q)) ** 2
check("基本8 誤り φ₂ + φ₄ は T/8 で −φ₂ + φ₄：壁の側に多かった確率密度が中央の側へ移る", quad(lambda q: d24(1, q), 0, 0.25)[0] > 2 * quad(lambda q: d24(1, q), 0.25, 0.5)[0] and quad(lambda q: d24(-1, q), 0.25, 0.5)[0] > 2 * quad(lambda q: d24(-1, q), 0, 0.25)[0])

# ═════════ 基本9　写真は同じ、運動エネルギーはちがう
k = sp.symbols("k", positive=True)
bp = sp.symbols("beta_p", positive=True)
R = (2 * sp.pi * sg**2) ** sp.Rational(-1, 4) * sp.exp(-x**2 / (4 * sg**2))
I = lambda e: sp.simplify(sp.integrate(sp.simplify(e), (x, -sp.oo, sp.oo)))
check("基本9 ∫R² = 1、∫x²R² = σ²、∫R'² = 1/(4σ²)", zero(I(R**2) - 1) and zero(I(x**2 * R**2) - sg**2) and zero(I(sp.diff(R, x) ** 2) - 1 / (4 * sg**2)))
form = hb**2 / (8 * m * sg**2)
flow = {"ア": sp.Integer(0), "イ": hb**2 * k**2 / (2 * m), "ウ": 2 * hb**2 * bp**2 * sg**2 / m}
theta = {"ア": sp.Integer(0), "イ": k * x, "ウ": bp * x**2}
pbar = {"ア": 0, "イ": hb * k, "ウ": 0}
for nm, th in theta.items():
    ps, pc = R * sp.exp(sp.I * th), R * sp.exp(-sp.I * th)
    Kq = I(pc * (-hb**2 / (2 * m)) * sp.diff(ps, x, 2))          # −ℏ²ψ''/(2m) の期待値（与えた式とは別の道）
    pv = I(pc * (-sp.I * hb) * sp.diff(ps, x))
    vv = hb * sp.diff(th, x) / m
    check(f"基本9(1)(2)(3) {nm}：⟨K⟩ = 形の分 ℏ²/8mσ² + 流れの分、流れの分 = ∫½mv²R²、⟨p⟩", zero(Kq - form - flow[nm]) and zero(I(m * vv**2 / 2 * R**2) - flow[nm]) and zero(pv - pbar[nm]))
check("基本9(2) 形の分 0.95 eV、イの流れの分 3.81 eV、イは 4.8 eV", shown(K1 / (4 * 0.10**2), "0.95") and close(K1 * 10**2, 3.81) and shown(K1 / 0.04 + K1 * 100, "4.8"))
check("基本9(2) β = k/(2σ) = 50 nm⁻² で流れの分が同じ、ウも 4.8 eV", zero(flow["ウ"].subs(bp, k / (2 * sg)) - flow["イ"]) and close(10 / (2 * 0.10), 50) and shown(K1 / 0.04 + K1 * 4 * 50**2 * 0.10**2, "4.8"))
th9 = sp.Function("theta")(x)
check("基本9(1) |ψ'|² = R'² + R²θ'²", zero(sp.simplify(sp.diff(R * sp.exp(sp.I * th9), x) * sp.diff(R * sp.exp(-sp.I * th9), x) - sp.diff(R, x) ** 2 - R**2 * sp.diff(th9, x) ** 2)))
# (4) 無限井戸の φ₁ に位相をつけると、⟨H⟩ は必ず上がる
Hq = lambda fth: quad(lambda q: 2 * (pi * math.cos(pi * q)) ** 2 + 2 * math.sin(pi * q) ** 2 * fth(q) ** 2, 0, 1)[0] / pi**2
check("基本9(4) 無限井戸の φ₁ は E₁、位相 kx・βx² をつけると E₁ より大きい", close(Hq(lambda q: 0), 1) and Hq(lambda q: 1.0) > 1.05 and Hq(lambda q: 2 * q) > 1.05)
# 途中で R が0になると、流れの分が0でも、左右の位相は違ってよい：まん中に壁のある井戸の (|φ₂| + iφ₂)/√2（エネルギーは 4E₁ でいちばん低い）
gw = lambda q: (abs(phi(2, q)) + 1j * phi(2, q)) / math.sqrt(2)
dgw = lambda q: (gw(q + 1e-6) - gw(q - 1e-6)) / 2e-6
check("基本9(4) 壁で仕切られた井戸：流れは0、⟨H⟩ = 4E₁ のまま、左右の位相は 90° 違う", all(abs((gw(q).conjugate() * dgw(q)).imag) < 1e-6 for q in (0.1, 0.2, 0.4, 0.6, 0.7, 0.9)) and close(2 * quad(lambda q: abs(dgw(q)) ** 2, 1e-5, 0.5 - 1e-5)[0] / pi**2, 4, 1e-3) and close(cmath.phase(gw(0.2)) - cmath.phase(gw(0.7)), pi / 2))
check("基本9 別の確かめ ⟨p²⟩ = ℏ²k² + ℏ²/(4σ²)（平均の2乗 + 分散）", zero(2 * m * (form + flow["イ"]) - (hb**2 * k**2 + (hb / (2 * sg)) ** 2)))
check("基本9 確かめ（極限）σ → ∞ で形の分 → 0", sp.limit(form, sg, sp.oo) == 0)
check("基本9 もう一歩 σ を半分にすると形の分は4倍", zero(form.subs(sg, sg / 2) / form - 4))

# ═════════ 基本10　波束の絵と、運動量の分布を組にする（σ = 1、k₀σ = 3、x₀ = 3σ、ℏ = m = 1 → t₀ = 2）
N0 = (2 * pi) ** -0.25
gA = lambda q, s=1.0: (2 * pi * s * s) ** -0.25 * np.exp(-q**2 / (4 * s * s))
st = {"ア": gA(xs), "イ": gA(xs, 2.0), "ウ": gA(xs) * np.exp(3j * xs), "エ": math.sqrt(2) * gA(xs) * np.cos(3 * xs), "オ": gA(xs - 3)}
kk = np.fft.fftshift(2 * pi * np.fft.fftfreq(len(xs), dx))
dk = kk[1] - kk[0]
mt = {n: np.abs(np.fft.fftshift(np.fft.fft(f)) * dx) ** 2 for n, f in st.items()}
nrm = {n: float(np.sum(v) * dk / 2 / pi) for n, v in mt.items()}
check("基本10 どの状態も規格化されている（エはほぼ）", all(close(v, 1, 1e-6) for v in nrm.values()))
pk = float(mt["ア"].max())
check("基本10(1) アの山は √(8π)σ、イは2倍、ウ・オは1倍、エは半分", close(pk, math.sqrt(8 * pi), 1e-5) and close(mt["イ"].max() / pk, 2, 1e-5) and close(mt["ウ"].max() / pk, 1, 1e-3) and close(mt["オ"].max() / pk, 1, 1e-6) and close(mt["エ"].max() / pk, 0.5, 2e-3))
mean = lambda v, f: float(np.sum(f(kk) * v) / np.sum(v))
kb = {n: mean(v, lambda q: q) for n, v in mt.items()}
k2b = {n: mean(v, lambda q: q * q) for n, v in mt.items()}
check("基本10(1) 標準偏差：ア・ウ・オ 1/2σ、イ 1/4σ", all(close(math.sqrt(k2b[n] - kb[n] ** 2), v, 1e-5) for n, v in (("ア", 0.5), ("イ", 0.25), ("ウ", 0.5), ("オ", 0.5))))
pos = kk > 0
kp = float(np.sum(kk[pos] * mt["エ"][pos]) / np.sum(mt["エ"][pos]))
check("基本10(1) エの右の山は k₀ が中心、標準偏差 1/2σ、確率は半分", close(kp, 3, 1e-4) and close(math.sqrt(float(np.sum((kk[pos] - kp) ** 2 * mt["エ"][pos]) / np.sum(mt["エ"][pos]))), 0.5, 1e-3) and close(float(np.sum(mt["エ"][pos]) / np.sum(mt["エ"])), 0.5, 1e-6))
check("基本10(2) ⟨p⟩ はウだけ ℏk₀、ほかは0", close(kb["ウ"], 3, 1e-6) and all(abs(kb[n]) < 1e-9 for n in ("ア", "イ", "エ", "オ")))
check("基本10(2) ⟨p²⟩：ア 1/(4σ²)、エ k₀² + 1/(4σ²)", close(k2b["ア"], 0.25, 1e-6) and close(k2b["エ"], 9.25, 1e-3))
fin = {n: evolve(f.astype(complex), xs, 6.0) for n, f in st.items()}  # t = 3t₀ = 6
mx = lambda f: float(np.sum(xs * np.abs(f) ** 2) / np.sum(np.abs(f) ** 2))
sx = lambda f: math.sqrt(float(np.sum((xs - mx(f)) ** 2 * np.abs(f) ** 2) / np.sum(np.abs(f) ** 2)))
check("基本10(3) 図2：t = 3t₀ の標準偏差 ア・ウ・オ √10σ、イ 2.5σ、ウの中心 18σ、オの中心 3σ", close(sx(fin["ア"]), math.sqrt(10), 1e-4) and close(sx(fin["ウ"]), math.sqrt(10), 1e-3) and close(sx(fin["オ"]), math.sqrt(10), 1e-4) and close(sx(fin["イ"]), 2.5, 1e-4) and close(mx(fin["ウ"]), 18, 1e-4) and close(mx(fin["オ"]), 3, 1e-6))
wt = lambda s0, tt: s0 * math.sqrt(1 + (tt / s0**2) ** 2)  # σ_t（σ = 1、tt は t₀ = 2mσ²/ℏ を単位）
check("基本10(3) イの幅：t = 3t₀ では初めの 1.25 倍で、まだアの半分でない。十分あとではアの半分（速さのばらつきの比と同じ）", close(sx(fin["イ"]) / 2, 1.25, 1e-4) and sx(fin["イ"]) / sx(fin["ア"]) > 0.75 and close(wt(2, 3), sx(fin["イ"]), 1e-4) and close(wt(2, 1e3) / wt(1, 1e3), 0.5, 1e-5) and close(math.sqrt(k2b["イ"] / k2b["ア"]), 0.5, 1e-5))
rgt = xs > 0
check("基本10(3) エは半分ずつ ±18σ へ分かれ、平均は0、まん中（|x| < 5σ）にはほとんどいない", close(float(np.sum(xs[rgt] * np.abs(fin["エ"][rgt]) ** 2) / np.sum(np.abs(fin["エ"][rgt]) ** 2)), 18, 1e-2) and abs(mx(fin["エ"])) < 1e-9 and float(np.sum(np.abs(fin["エ"][np.abs(xs) < 5]) ** 2) * dx) < 0.01)
check("基本10(3) 運動量の分布は、時間がたっても変わらない", all(np.allclose(np.abs(np.fft.fftshift(np.fft.fft(fin[n])) * dx) ** 2, mt[n], atol=1e-6) for n in st))
check("基本10 確かめ（数値）高さ × 標準偏差 はどれも同じ（1、2 × 1/2、1/2 + 1/2）", 2 * 0.5 == 1 and 0.5 + 0.5 == 1)
fw = np.ones(int(round(2 * pi / 3 / dx))) / round(2 * pi / 3 / dx)
sm = np.convolve(np.abs(st["エ"]) ** 2, fw, "same")
sa = np.convolve(np.abs(st["ア"]) ** 2, fw, "same")
check("基本10 もう一歩 ウの |ψ|² はアと同じ。エも縞をならすとアに近い（差は山の 1 割より小さい）", np.allclose(np.abs(st["ウ"]) ** 2, np.abs(st["ア"]) ** 2) and np.max(np.abs(sm - sa)) < 0.1 * sa.max())

print("── すべて OK" if ng == 0 else f"── NG {ng} 件")
sys.exit(1 if ng else 0)
