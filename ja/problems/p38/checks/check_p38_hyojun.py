#!/usr/bin/env python3
"""問題集 第38巻「量子力学Ⅰ」標準1〜10 の検算（乙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤りの値・図の中の数値を、解説の式をなぞらずに確かめる。
式は SymPy で、値は数値（数値積分、差分での固有値、波動関数の時間発展、乱数）で確かめる。
使い方: python3 -B ja/problems/p38/checks/check_p38_hyojun.py   （各行が OK なら合格）"""
import cmath
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad
from scipy.linalg import eigh_tridiagonal
from scipy.optimize import minimize_scalar

pi = math.pi
h, hb, hbeV = 6.63e-34, 1.055e-34, 6.58e-16
me, mn, qe, c0 = 9.11e-31, 1.675e-27, 1.60e-19, 3.00e8
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, rel=1e-6, abs_=1e-12):
    return abs(a - b) <= max(abs_, rel * abs(b))


def shown(val, txt):
    """原稿に書いた数 txt（"4.4e-6" や "0.82"）が、丸める前の値 val をその桁で四捨五入したものか。"""
    t = Decimal(txt)
    q = Decimal(1).scaleb(t.as_tuple().exponent)
    return Decimal(repr(float(val))).quantize(q, rounding=ROUND_HALF_UP) == t


def zero(x):
    return sp.simplify(x) == 0


deg = math.radians
rng = np.random.default_rng(38)

# ── 標準1　速くなるのに、法線に近づく ─────────────────
U, E = 15.0, 30.0
n1 = math.sqrt((E + U) / E)
check("標準1(1) k2/k1 = √1.5 ≈ 1.22、波長は 0.82 倍", shown(n1, "1.22") and shown(1 / n1, "0.82"))
th2 = math.asin(math.sin(deg(60)) / n1)
check("標準1(1) θ2 = 45°（ちょうど）", close(math.degrees(th2), 45, 1e-9))
# 別の道：境目の上の点で、2つの平面波の位相の差が x によらないことを数で見る
K = 0.0381
k1, k2 = math.sqrt(E / K), math.sqrt((E + U) / K)
xs = np.linspace(-3, 3, 13)
d = (k1 * math.sin(deg(60)) - k2 * math.sin(th2)) * xs
check("標準1(1) 境目の上で、位相の差がどの x でも同じ", np.max(np.abs(d)) < 1e-9)
# 粒子の道：面に垂直な力だけで、薄い層の中を加速する運動を追う（m = 1、U を幅 1 で上る）
v = [math.sqrt(2 * E) * math.sin(deg(60)), math.sqrt(2 * E) * math.cos(deg(60))]
z, dt = 0.0, 1e-5
while z < 1:
    v[1] += U * dt
    z += v[1] * dt
check("標準1(1) 粒子：垂直な力だけで加速しても 45°", close(math.degrees(math.atan2(v[0], v[1])), 45, 1e-4))
check("標準1(1) 図2 波面：境目の上の山の間隔 λ/sinθ が両側で等しい（1.155λ1）", close(1 / math.sin(deg(60)), (1 / n1) / math.sin(th2)) and shown(1 / math.sin(deg(60)), "1.155"))
w = lambda k, V: k * k * K + V  # noqa: E731  ħω = E
check("標準1(2) 位相速度 0.82 倍（ω/k）、群速度 1.22 倍（dω/dk の差分）",
      close((w(k2, -U) / k2) / (w(k1, 0) / k1), 1 / n1) and close((w(k2 + 1e-5, -U) - w(k2 - 1e-5, -U)) / (w(k1 + 1e-5, 0) - w(k1 - 1e-5, 0)), n1, 1e-5))
check("標準1(3) sinθ' = 2 sinθ、θ < 30°、外の運動エネルギー 5 eV", close(math.sqrt(20 / 5), 2) and close(math.degrees(math.asin(0.5)), 30) and 20 - U == 5)
dirs = rng.normal(size=(400000, 3))
dirs /= np.linalg.norm(dirs, axis=1)[:, None]
up = np.abs(dirs[:, 2])
check("標準1(3) 割合 1 − cos30° ≈ 0.13（残り 87%）。乱数の向きで 20cos²θ > 15 の割合とも合う", shown(1 - math.cos(deg(30)), "0.13") and shown(100 * math.cos(deg(30)), "87") and abs(np.mean(20 * up**2 > 15) - 0.134) < 0.003)
kap = math.sqrt(5 / K)
check("標準1(3) 45°：面にそった分 10 eV、κ ≈ 11.5 /nm、1/(2κ) ≈ 0.044 nm", close(20 * math.sin(deg(45)) ** 2, 10) and shown(kap, "11.5") and shown(1 / (2 * kap), "0.044"))
check("標準1(4) θ = 15°：sin² ≈ 0.067、法線の向きの分 ≈ 3.7 eV", shown(math.sin(deg(15)) ** 2, "0.067") and shown(5 - 20 * math.sin(deg(15)) ** 2, "3.7") and close(5 - 20 * math.sin(deg(15)) ** 2, 20 * math.cos(deg(15)) ** 2 - 15))
check("標準1(4) 法線の向きの分は θ = 0 で最大の 5 eV", all(5 - 20 * math.sin(a) ** 2 < 5 for a in np.linspace(0.01, deg(30), 20)))
check("標準1 図3 15° の電子は外で 31°（31.17°）", close(math.degrees(math.asin(2 * math.sin(deg(15)))), 31.17, 1e-3))
check("標準1 確かめ U → 0 で θ2 = θ1、運動エネルギー 15 eV で出られる範囲は 0°、20cos²30° = 15", close(math.asin(math.sin(1.0) / math.sqrt(1 + 1e-12)), 1.0) and close(math.acos(math.sqrt(U / 15.0)), 0, abs_=1e-9) and close(20 * math.cos(deg(30)) ** 2, 15))
check("標準1 誤り 1.22×0.866 ≈ 1.06 > 1、2×0.707 ≈ 1.41 > 1、30/90 ≈ 0.33", shown(n1 * math.sin(deg(60)), "1.06") and shown(2 * math.sin(deg(45)), "1.41") and shown(30 / 90, "0.33"))
check("標準1 もう一歩 エネルギーの基準をずらしても位相速度の比は同じ", close(((E + 7) / k2) / ((E + 7) / k1), 1 / n1))

# ── 標準2　縞が見えてくるのは、電子が何個たまったときか ─────
eta, x, De = sp.symbols("eta x Delta", positive=True)
q = sp.integrate((1 + eta * sp.cos(2 * sp.pi * x / De)) / De, (x, -De / 4, De / 4))
check("標準2(1) q = 1/2 + η/π（η = 1 で 0.82、暗い側は 5 個に 1 個ほど）", zero(q - sp.Rational(1, 2) - eta / sp.pi) and shown(0.5 + 1 / pi, "0.82") and 0.15 < 0.5 - 1 / pi < 0.21)
n = sp.symbols("n", positive=True)
check("標準2(2) ⟨D⟩ = 2ηn/π", zero(2 * n * q - n - 2 * eta * n / sp.pi))
N0 = 40000
D0 = 2 * rng.binomial(100, 0.5, N0) - 100
check("標準2(2) 乱数：縞がないとき D の平均 0、標準偏差 √n", abs(D0.mean()) < 0.2 and close(D0.std(), 10, 0.02))
nmin = lambda e, a=3.0: (a * pi / (2 * e)) ** 2  # noqa: E731
check("標準2(2) n ≧ 9π²/(4η²) ≈ 22/η²", shown(nmin(1), "22") and close(nmin(1), 9 * pi**2 / 4))
check("標準2(3) 8本別々 ≈ 180、重ねて ≈ 22。η = 0.20 で25倍、≈ 4400 と ≈ 560", round(8 * nmin(1) / 10) * 10 == 180 and close(nmin(0.2) / nmin(1), 25) and round(8 * nmin(0.2) / 100) * 100 == 4400 and round(nmin(0.2) / 10) * 10 == 560)
u = rng.random(1200000)  # 縞の位置を確率密度から抜き取り（棄却法）
xx = rng.random(1200000) - 0.5
keep = xx[u * 2 < 1 + np.cos(2 * pi * xx)]
check("標準2(1) 乱数：確率密度から抜き取った点が明るい側に入る割合 0.818", abs(np.mean(np.abs(keep) < 0.25) - 0.8183) < 0.002)
check("標準2 確かめ 22×0.82 ≈ 18 と 4、差 ≈ 14、√22 ≈ 4.7、3倍は 14.1", shown(22 * (0.5 + 1 / pi), "18") and shown(22 * (0.5 - 1 / pi), "4") and shown(44 / pi, "14") and shown(math.sqrt(22), "4.7") and abs(44 / pi - 3 * math.sqrt(22)) < 0.1)
check("標準2 誤り √n/2 とすると (3π/4η)² ≈ 5.6/η²（4分の1）", shown((3 * pi / 4) ** 2, "5.6") and close((3 * pi / 4) ** 2 * 4, nmin(1)))
check("標準2 誤り n = 1 で D = ±1 の標準偏差は 1", close(np.std([1, -1]), 1))
check("標準2 誤り η = 0.20、n = 110 で期待値 ≈ 14、3√n ≈ 31", shown(0.4 * 110 / pi, "14") and shown(3 * math.sqrt(110), "31"))
check("標準2 もう一歩 2倍でよければ 4/9。3倍に届くのは約半分", close(nmin(1, 2.0) / nmin(1), 4 / 9) and 0.35 < np.mean(2 * rng.binomial(555, 0.5 + 0.2 / pi, N0) - 555 >= 3 * math.sqrt(555)) < 0.65)
check("標準2 図2 交点 n = 22.2 で 2n/π = 3√n", close(2 * nmin(1) / pi, 3 * math.sqrt(nmin(1))))

# ── 標準3　重力で動く縞 ────────────────────────────
lam, H, ell, g = 0.14e-9, 0.020, 0.050, 9.8
vn = h / (mn * lam)
Kn = 0.5 * mn * vn**2
mgH = mn * g * H
check("標準3(2) v ≈ 2.83×10³（2.8×10³）m/s、K ≈ 6.7×10⁻²¹ J ≈ 0.042 eV", shown(vn / 1e3, "2.83") and shown(vn / 1e3, "2.8") and shown(Kn / 1e-21, "6.7") and shown(Kn / qe, "0.042"))
check("標準3(2) mgH ≈ 3.28×10⁻²⁸ J ≈ 2.1×10⁻⁹ eV", shown(mgH / 1e-28, "3.28") and shown(mgH / qe / 1e-9, "2.1"))
mq, gq, Hq, hq, vq, eps = sp.symbols("m g H hbar v epsilon", positive=True)
kq = mq * vq / hq
kp = sp.sqrt(2 * mq * (mq * vq**2 / 2 - eps * mq * gq * Hq)) / hq
check("標準3(1) k − k' の1次の項が mgH/(ħv)", zero(sp.diff(kq - kp, eps).subs(eps, 0) - mq * gq * Hq / (hq * vq)))
dph = mgH * ell / (hb * vn)
check("標準3(2) Δφ ≈ 55 rad（途中の丸めた数でも 55）", shown(dph, "55") and shown(3.28e-28 * 0.05 / (1.055e-34 * 2.83e3), "55"))
exact = float(sp.N((1 - sp.sqrt(1 - sp.Float(mgH / Kn, 40))) * sp.Float(2 * math.pi / lam, 40), 30)) * ell
check("標準3(2) 近似しない波数の差（40桁）でも 55 rad", abs(exact - dph) < 0.2)
al = np.linspace(0, pi / 2, 200001)
inten = 1 + np.cos(dph * np.sin(al))
peaks = np.sum((inten[1:-1] > inten[:-2]) & (inten[1:-1] >= inten[2:]))
check("標準3(3) 55/2π ≈ 8.8。傾けながら数えた明るい山は、はじめの1つのあと 8 回", shown(dph / (2 * pi), "8.8") and shown(55 / (2 * pi), "8.8") and peaks == 8)
check("標準3(4) mgH/K ≈ 4.9×10⁻⁸、波数の差の割合 ≈ 2.45×10⁻⁸、ℓ/λ ≈ 3.6×10⁸、積 ≈ 8.8（丸めた数でも）", shown(mgH / Kn / 1e-8, "4.9") and shown(mgH / Kn / 2e-8, "2.45") and shown(ell / lam / 1e8, "3.6") and shown(mgH / Kn / 2 * ell / lam, "8.8") and shown(2.45 * 3.6, "8.8"))
check("標準3(4) 時間 ≈ 1.8×10⁻⁵ s、落下 ≈ 1.5×10⁻⁹ m", shown(ell / vn / 1e-5, "1.8") and shown(0.5 * g * (ell / vn) ** 2 / 1e-9, "1.5"))
tilt = g * ell / vn**2
check("標準3(4) 落下は波長の約11倍、傾き ≈ 6×10⁻⁸、道ののびは 10⁻¹⁶ m より小さく、波長の100万分の1より小さい", shown(0.5 * g * (ell / vn) ** 2 / lam, "11") and shown(tilt / 1e-8, "6") and quad(lambda q_: (g * q_ / vn**2) ** 2 / 2, 0, ell)[0] < tilt**2 / 2 * ell < 1e-16 < 1e-6 * lam)
check("標準3 確かめ mgH/ħ ≈ 3.11×10⁶ rad/s、× 1.77×10⁻⁵ s ≈ 55", shown(mgH / hb / 1e6, "3.11") and shown(ell / vn / 1e-5, "1.77") and shown(3.11e6 * 1.77e-5, "55"))
check("標準3 誤り 位相速度 v/2 を入れると約 110 rad", shown(2 * dph, "110") and close((hb * 2 * pi / lam) / (2 * mn), vn / 2, 2e-3))
check("標準3 もう一歩 Δφ = 2πm²gHℓλ/h²（ħ = h/2π のとき）", close(2 * pi * mn**2 * g * H * ell * lam / h**2, dph, 2e-3))

# ── 標準4　いちばん細く届ける ──────────────────────────
s, t, m_, hs = sp.symbols("s t m hbar", positive=True)
wid2 = s**2 * (1 + (t / (2 * m_ * s**2 / hs)) ** 2)
s0 = sp.sqrt(hs * t / (2 * m_))
check("標準4(1) σ² = ħt/2m で最小（1階微分 0、2階微分 正）、σ_t² = ħt/m", zero(sp.diff(wid2, s).subs(s, s0)) and sp.simplify(sp.diff(wid2, s, 2).subs(s, s0)).is_positive and zero(wid2.subs(s, s0) - hs * t / m_))
f4 = lambda sg, L, D: math.sqrt(sg**2 + (L * D / (4 * pi * sg)) ** 2)  # noqa: E731
v4 = h / (me * 0.12e-9)
hb_x = h / (2 * pi)
check("標準4(2) λ と D だけの式 = もとの式（電子、σ = 1〜30 μm）", all(close(f4(sg, 0.12e-9, 1.0), sg * math.sqrt(1 + ((1.0 / v4) / (2 * me * sg**2 / hb_x)) ** 2), 1e-9) for sg in (1e-6, 3e-6, 1e-5, 3e-5)))
for nm, L, D, txt, u0 in (("(ア)", 0.12e-9, 1.0, "4.4", 1e-6), ("(イ)", 2.5e-12, 1.0, "6.3", 1e-7), ("(ウ)", 600e-9, 0.10, "0.98", 1e-4)):
    best = minimize_scalar(lambda l: f4(math.exp(l), L, D), bounds=(-20, -5), method="bounded", options={"xatol": 1e-10}).fun
    check(f"標準4(3) {nm} 数値で探した最小の σ_t = √(λD/2π) ≈ {txt}×{u0:g} m", close(best, math.sqrt(L * D / (2 * pi)), 1e-6) and shown(best / u0, txt))
check("標準4(3) 途中：19.1、0.398、0.955、答え (イ) 0.63 μm、(ウ) 約 0.1 mm", shown(0.12e3 / (2 * pi), "19.1") and shown(2.5 / (2 * pi), "0.398") and shown(6 / (2 * pi), "0.955") and shown(math.sqrt(2.5e-12 / (2 * pi)) * 1e6, "0.63") and shown(math.sqrt(6e-8 / (2 * pi)) * 1e3, "0.1"))
# 実際の波の広がり：フーリエ変換で時間発展させて標準偏差を測る（ħ = m = 1、σ = 0.7、t = 1.3）
xg = np.linspace(-60, 60, 8192, endpoint=False)
dx = xg[1] - xg[0]
kg = 2 * pi * np.fft.fftfreq(8192, dx)
ps = np.fft.ifft(np.fft.fft(np.exp(-xg**2 / (4 * 0.49))) * np.exp(-0.5j * kg**2 * 1.3))
rho = np.abs(ps) ** 2 / np.sum(np.abs(ps) ** 2)
check("標準4 使ってよい式：時間発展の計算で σ_t² = σ² + (ħt/2mσ)²", close(np.sum(xg**2 * rho), 0.49 + (1.3 / 1.4) ** 2, 1e-6))
tk = np.fft.fft(np.exp(-xg**2 / (4 * 0.49)))
rk = np.abs(tk) ** 2 / np.sum(np.abs(tk) ** 2)
check("標準4(4) k の標準偏差 1/(2σ)", close(math.sqrt(np.sum(kg**2 * rk)), 1 / 1.4, 1e-6))
sst = math.sqrt(600e-9 * 0.10 / (4 * pi))
check("標準4 確かめ σ* ≈ 0.069 mm、半分でも2倍でも約 0.14 mm", shown(sst * 1e3, "0.069") and shown(f4(sst / 2, 600e-9, 0.1) * 1e3, "0.14") and close(f4(sst / 2, 600e-9, 0.1), f4(2 * sst, 600e-9, 0.1)))
check("標準4 図1 最小は √2σ*、交点は (σ*, σ*)、漸近線", close(f4(sst, 600e-9, 0.1) / sst, math.sqrt(2)) and close(f4(100 * sst, 600e-9, 0.1), 100 * sst, 1e-3) and close(f4(sst / 100, 600e-9, 0.1), 600e-9 * 0.1 / (4 * pi * sst / 100), 1e-3))
check("標準4 誤り 質量の比 約 1840、t/m は同じ波長で同じ", round(mn / me / 10) * 10 == 1840 and close((1 / (h / (mn * 1e-10))) / mn, (1 / (h / (me * 1e-10))) / me))
wid2b = s**2 * (1 + (t / (m_ * s**2 / hs)) ** 2)
check("標準4 誤り t0 = mσ²/ħ とすると最小が √(2ħt/m)（√2 倍）", zero(sp.simplify(wid2b.subs(s, sp.sqrt(hs * t / m_)) - 2 * hs * t / m_)) and zero(sp.diff(wid2b, s).subs(s, sp.sqrt(hs * t / m_))))

# ── 標準5　吸いこまれながら進む中性子 ──────────────────
kr, ki, Ga, X = sp.symbols("k_r k_i Gamma X", positive=True)
expr = sp.expand(hs**2 * (kr + sp.I * ki) ** 2 / (2 * m_))
check("標準5(1) 実部 ħ²(kr² − ki²)/2m、虚部 ħ²kr ki/m", zero(sp.re(expr) - hs**2 * (kr**2 - ki**2) / (2 * m_)) and zero(sp.im(expr) - hs**2 * kr * ki / m_))
vv = hs * kr / m_
kis = sp.solve(sp.Eq(hs**2 * kr * ki / m_, Ga / 2), ki)[0]
check("標準5(1) ki = Γ/(2ħv)、ki/kr = Γ/(2mv²)、E = ½mv²(1 − (ki/kr)²)", zero(kis - Ga / (2 * hs * vv)) and zero(kis / kr - Ga / (2 * m_ * vv**2)) and zero(hs**2 * (kr**2 - ki**2) / (2 * m_) - m_ * vv**2 / 2 * (1 - (ki / kr) ** 2)))
Eev, Gg = 1.0, 0.05  # Γ/E を大きめ（5%）にとって、厳密な平方根で確かめる（ħ = m = 1）
kc = cmath.sqrt(2 * (Eev + 0.5j * Gg))
check("標準5(1) 厳密な複素数の平方根：ki = Γ/(2kr)、ki/kr ≦ Γ/4E、速さのずれの割合 < (Γ/4E)²", close(kc.imag, Gg / (2 * kc.real)) and kc.imag / kc.real <= Gg / (4 * Eev) and abs(kc.real / math.sqrt(2 * Eev) - 1) < (Gg / (4 * Eev)) ** 2)
psi = lambda q_: cmath.exp(1j * kc * q_)  # noqa: E731
jf = lambda q_: (psi(q_).conjugate() * (psi(q_ + 1e-5) - psi(q_ - 1e-5)) / 2e-5).imag  # noqa: E731
check("標準5(2) 差分：j = v|ψ|²、dj/dx = −(Γ/ħ)|ψ|²（近似なし）", all(close(jf(q_), kc.real * abs(psi(q_)) ** 2, 1e-6) and close((jf(q_ + 1e-3) - jf(q_ - 1e-3)) / 2e-3, -Gg * abs(psi(q_)) ** 2, 1e-5) for q_ in (0.0, 1.7, 9.0)))
G5, v5 = 1.0e-7, 2.2e3
l5 = hbeV * v5 / G5
check("標準5(3) ℓ ≈ 1.45×10⁻⁵ m（14 μm）、50/14.5 ≈ 3.45", shown(l5 / 1e-5, "1.45") and shown(l5 / 1e-6, "14") and shown(50e-6 / l5, "3.45") and shown(50 / 14.5, "3.45"))
check("標準5(3) 3.2%、10倍速ければ 0.345 で 71%。与えた値 e^−3.45 ≈ 0.032、e^−0.345 ≈ 0.71", shown(100 * math.exp(-50e-6 / l5), "3.2") and shown(5e-6 / l5, "0.345") and shown(100 * math.exp(-5e-6 / l5), "71") and shown(math.exp(-3.45), "0.032") and shown(math.exp(-0.345), "0.71"))
check("標準5(4) Γ/ħ ≈ 1.52×10⁸ /s、時間 ≈ 2.27×10⁻⁸ s、積 3.45", shown(G5 / hbeV / 1e8, "1.52") and shown(50e-6 / v5 / 1e-8, "2.27") and shown(1.52 * 2.27, "3.45"))
E5 = 0.5 * mn * v5**2 / qe
check("標準5 確かめ E ≈ 0.025 eV、Γ/4E ≈ 1×10⁻⁶", shown(E5, "0.025") and shown(G5 / (4 * E5) / 1e-6, "1"))
check("標準5 誤り ℓ が2倍で約 29 μm、18%", shown(2 * l5 / 1e-6, "29") and shown(100 * math.exp(-50e-6 / (2 * l5)), "18"))
lk = lambda q_: cmath.exp(-0.7 * q_ + 0.3j)  # noqa: E731  しみ出した波（場所によらない位相つき）
check("標準5(4) しみ出した波 e^(−κx) の流れは 0（確率密度は減る）", all(abs((lk(q_).conjugate() * (lk(q_ + 1e-5) - lk(q_ - 1e-5)) / 2e-5).imag) < 1e-10 and abs(lk(q_ + 1)) < abs(lk(q_)) for q_ in (0.0, 1.0, 3.0)))

# ── 標準6　同じ確率密度、ちがう行き先 ──────────────────
L = sp.symbols("L", positive=True)
x6 = sp.symbols("x", real=True)
t6 = sp.symbols("t", real=True)
p1 = sp.sqrt(2 / L) * sp.sin(sp.pi * x6 / L)
p2 = sp.sqrt(2 / L) * sp.sin(2 * sp.pi * x6 / L)
E1s = sp.pi**2 * hs / (2 * m_ * L**2)  # E1/ħ
om = 3 * E1s
for sgn, nm in ((1, "ψ+"), (-1, "ψ−")):
    f0 = (p1 + sgn * sp.I * p2) / sp.sqrt(2)
    fc = (p1 - sgn * sp.I * p2) / sp.sqrt(2)
    check(f"標準6(1) {nm} の確率密度 = (φ1² + φ2²)/2、左半分 1/2", zero(sp.expand(f0 * fc) - (p1**2 + p2**2) / 2) and zero(sp.integrate((p1**2 + p2**2) / 2, (x6, 0, L / 2)) - sp.Rational(1, 2)))
    j6 = sp.simplify(hs / m_ * (fc * sp.diff(f0, x6) - f0 * sp.diff(fc, x6)) / (2 * sp.I))
    target = -sgn * 2 * sp.pi * hs / (m_ * L**2) * sp.sin(sp.pi * x6 / L) ** 3
    check(f"標準6(2) {nm} の流れ = {'−' if sgn > 0 else '+'}(2πħ/mL²) sin³(πx/L)", zero(sp.expand_trig(sp.expand(j6 - target))))
    check(f"標準6(4) {nm} の ⟨p⟩ = {'−' if sgn > 0 else '+'}8ħ/(3L)（m∫j dx と、∫ψ*(−iħψ')dx の両方）", zero(m_ * sp.integrate(target, (x6, 0, L)) + sgn * 8 * hs / (3 * L)) and zero(sp.integrate(sp.expand(fc * (-sp.I * hs) * sp.diff(f0, x6)), (x6, 0, L)) + sgn * 8 * hs / (3 * L)))
check("標準6 使ってよい積分 ∫φ1φ2（左半分）= 4/3π、∫sin³ = 4L/3π、∫φ1xφ2 = −16L/9π²", zero(sp.integrate(p1 * p2, (x6, 0, L / 2)) - 4 / (3 * sp.pi)) and zero(sp.integrate(sp.sin(sp.pi * x6 / L) ** 3, (x6, 0, L)) - 4 * L / (3 * sp.pi)) and zero(sp.integrate(p1 * x6 * p2, (x6, 0, L)) + 16 * L / (9 * sp.pi**2)))
# 数値：L = 1、ħ = m = 1 で、時刻 t の波動関数から左半分の確率を積分する
e1 = pi**2 / 2


def pleft(sgn, tt):
    def rho_(q_):
        z_ = math.sin(pi * q_) * cmath.exp(-1j * e1 * tt) + sgn * 1j * math.sin(2 * pi * q_) * cmath.exp(-4j * e1 * tt)
        return abs(z_) ** 2
    return quad(rho_, 0, 0.5)[0]


om1 = 3 * e1
check("標準6(3) P左(t) = 1/2 ± (4/3π) sin ωt（5つの時刻の数値積分）", all(close(pleft(sg, tt), 0.5 + sg * 4 / (3 * pi) * math.sin(om1 * tt), 1e-8) for sg in (1, -1) for tt in (0.0, 0.03, 0.1, 0.17, 0.4)))
check("標準6(3) t = 0 の増える割合 4ω/3π = 2πħ/(mL²) = −j+(L/2)", zero(4 * om / (3 * sp.pi) - 2 * sp.pi * hs / (m_ * L**2)) and close((pleft(1, 1e-5) - pleft(1, -1e-5)) / 2e-5, 2 * pi, 1e-4))
check("標準6(4) 4分の1周期で 0.92 と 0.08、半周期と1周期で同じ", shown(pleft(1, pi / (2 * om1)), "0.92") and shown(pleft(-1, pi / (2 * om1)), "0.08") and close(pleft(1, pi / om1), pleft(-1, pi / om1), 1e-8) and close(pleft(1, 3 * pi / (2 * om1)), pleft(-1, pi / (2 * om1)), 1e-8))
check("標準6 確かめ −(16L/9π²) m ω = −8ħ/3L", zero(-16 * L / (9 * sp.pi**2) * m_ * om + 8 * hs / (3 * L)))
check("標準6 誤り 2φ1φ2 の項を残すと t = 0 の P左 ≈ 0.92", shown(0.5 + 4 / (3 * pi), "0.92"))
check("標準6(4) 位相 tanχ = 2cos(πx/L) は右へ行くほど小さい", all(math.atan(2 * math.cos(pi * a)) > math.atan(2 * math.cos(pi * (a + 0.05))) for a in np.linspace(0.02, 0.93, 15)))
check("標準6 図1(c) 4分の1周期後は (sinθ ± sin2θ)²/L", all(close(abs(math.sin(pi * a) * cmath.exp(-1j * pi / 6) + 1j * math.sin(2 * pi * a) * cmath.exp(-4j * pi / 6)) ** 2, (math.sin(pi * a) + math.sin(2 * pi * a)) ** 2, 1e-9) for a in (0.1, 0.3, 0.8)))
check("標準6 もう一歩 ψ+ の t と ψ− の −t で P左が同じ", close(pleft(1, 0.07), pleft(-1, -0.07), 1e-9))

# ── 標準7　解かずにわかる、エネルギーの目盛り ─────────────


def eps_s(p_, Lm, half=False, n_=3, N=8000):  # −φ'' + |u|^s φ = ε φ を差分で解く
    gx = np.linspace(0 if half else -Lm, Lm, N + 1)[1:-1]
    hh = gx[1] - gx[0]
    return eigh_tridiagonal(2 / hh**2 + np.abs(gx) ** p_, -np.ones(N - 2) / hh**2, select="i", select_range=(0, n_ - 1))[0]


ea, eb, ec = eps_s(1, 12.0), eps_s(2, 7.0), eps_s(4, 4.0)
check("標準7 表：s = 1 は 1.02、2.34、3.25。s = 2 は 1、3、5。s = 4 は 1.06、3.80、7.46", all(shown(a, b) for a, b in zip(ea, ("1.02", "2.34", "3.25"))) and all(abs(a - b) < 1e-4 for a, b in zip(eb, (1, 3, 5))) and all(shown(a, b) for a, b in zip(ec, ("1.06", "3.80", "7.46"))))


def lev(mass, C, p_, Lm):  # もとの方程式（ħ = 1）を直接解く
    N = 6000
    gx = np.linspace(-Lm, Lm, N + 1)[1:-1]
    hh = gx[1] - gx[0]
    return eigh_tridiagonal(1 / (mass * hh**2) + C * np.abs(gx) ** p_, -np.ones(N - 2) / (2 * mass * hh**2), select="i", select_range=(0, 2))[0]


good = True
for p_, Lm in ((1, 14.0), (2, 8.0), (4, 4.5)):
    a, b = lev(1.0, 0.8, p_, Lm), lev(2.0, 0.8, p_, Lm)
    good &= all(close(b[i] / a[i], 2 ** (-p_ / (p_ + 2)), 2e-4) for i in range(3))
    ln = (1 / (2 * 1.0 * 0.8)) ** (1 / (p_ + 2))
    good &= all(close(a[i], {1: ea, 2: eb, 4: ec}[p_][i] / (2 * ln**2), 1e-3) for i in range(3))
check("標準7(1)(2) もとの方程式を直接解いても E = εħ²/(2mℓ²)、質量2倍で 2^(−s/(s+2)) 倍", good)
S, C_, w0 = sp.symbols("s C omega", positive=True)
ls = (hs**2 / (2 * m_ * C_)) ** (1 / (S + 2))
check("標準7(1) s = 2、C = mω²/2 で ℓ² = ħ/(mω)、目盛り ħω/2", zero(sp.simplify((ls.subs(S, 2) ** 2).subs(C_, m_ * w0**2 / 2) - hs / (m_ * w0))))
check("標準7(2) 指数 −1 + 2/(s+2) = −s/(s+2)、s → ∞ で −1（1/2 倍）", zero(-1 + 2 / (S + 2) + S / (S + 2)) and sp.limit(-S / (S + 2), S, sp.oo) == -1)


def floor(mass, g_=1.0):  # 床の上（ħ = 1）：V = m g x、φ(0) = 0
    N, Lm = 6000, 16.0
    gx = np.linspace(0, Lm, N + 1)[1:-1]
    hh = gx[1] - gx[0]
    return eigh_tridiagonal(1 / (mass * hh**2) + mass * g_ * gx, -np.ones(N - 2) / (2 * mass * hh**2), select="i", select_range=(0, 2))[0]


ra = floor(2.0) / floor(1.0)
check("標準7(2) 床の上：エネルギー 1.26 倍、高さ 0.63 倍（直接解いて）", all(shown(r_, "1.26") and shown(r_ / 2, "0.63") for r_ in ra) and shown(2 ** (1 / 3), "1.26"))
gap = lambda e_: (e_[2] - e_[1]) / (e_[1] - e_[0])  # noqa: E731
check("標準7(3) 比 0.69、1、1.34（表の値から）、5/3 ≈ 1.67、測定 1.33", shown(0.91 / 1.32, "0.69") and close(3.25 - 2.34, 0.91) and close(2.34 - 1.02, 1.32) and shown(3.66 / 2.74, "1.34") and close(7.46 - 3.80, 3.66) and close(3.80 - 1.06, 2.74) and shown(5 / 3, "1.67") and shown(0.4 / 0.3, "1.33"))
check("標準7 図1 比 0.690、1、1.3358（表の値から。本文と同じ 0.69、1.34）", abs(0.91 / 1.32 - 0.690) < 1e-3 and abs(gap(eb) - 1) < 1e-4 and abs(3.66 / 2.74 - 1.3358) < 5e-5 and abs(gap(ec) - 1.3358) < 2e-3)
sc = 0.30 / 2.74
check("標準7(3) 目盛り 0.109 eV、E1 ≈ 0.12 eV、2つ目の間隔の検算 3.66×目盛り ≈ 0.40", shown(sc, "0.109") and shown(1.06 * sc, "0.12") and shown(3.66 * sc, "0.40"))
check("標準7(3) 2^(−2/3) ≈ 0.63、0.19 eV と 0.25 eV", shown(2 ** (-2 / 3), "0.63") and shown(1 / 1.26**2, "0.63") and shown(0.3 * 2 ** (-2 / 3), "0.19") and shown(0.4 * 2 ** (-2 / 3), "0.25"))
lg = (hb**2 / (2 * mn**2 * 9.8)) ** (1 / 3)
check("標準7 確かめ 中性子の ℓ ≈ 5.9 μm、ħ²/(2mℓ²) = mgℓ", shown(lg / 1e-6, "5.9") and close(hb**2 / (2 * mn * lg**2), mn * 9.8 * lg))
check("標準7 誤り 2^(−1/3) ≈ 0.79、高さ 0.40 倍。ε2/ε1 は 2.3、3、3.6", shown(2 ** (-1 / 3), "0.79") and shown(2 ** (-1 / 3) / 2, "0.40") and shown(2.34 / 1.02, "2.3") and shown(3.80 / 1.06, "3.6"))
e10, e03 = eps_s(1, 25.0, n_=12), eps_s(4, 6.0, n_=12)
check("標準7 もう一歩 s = 1 では上ほど間隔がせまく、s = 4 では広い", np.all(np.diff(np.diff(e10))[3:] < 0) and np.all(np.diff(np.diff(e03)) > 0))

# ── 標準8　ばねにつながれた電子の模型は、なぜ当たるのか ────────
Om, w0_, q8, F0, y = sp.symbols("Omega omega_0 q E_0 y", positive=True)
Xa = q8 * F0 / (m_ * (w0_**2 - Om**2))
xt = Xa * sp.cos(Om * t6)
check("標準8(1) X = qℰ0/[m(ω0² − Ω²)] が運動方程式を満たす", zero(sp.diff(xt, t6, 2) + w0_**2 * xt - q8 * F0 * sp.cos(Om * t6) / m_))
x1 = q8 * F0 / (m_ * w0_**2)
check("標準8(2) 平方完成、双極子モーメント q x1 = α(0)ℰ", zero(m_ * w0_**2 * x6**2 / 2 - q8 * F0 * x6 - (m_ * w0_**2 * (x6 - x1) ** 2 / 2 - q8**2 * F0**2 / (2 * m_ * w0_**2))) and zero(q8 * x1 - q8 * Xa.subs(Om, 0)))
N8 = 4000
g8 = np.linspace(-9, 11, N8 + 1)[1:-1]
h8 = g8[1] - g8[0]
sol = [eigh_tridiagonal(1 / h8**2 + g8**2 / 2 - f_ * g8, -np.ones(N8 - 2) / (2 * h8**2), select="i", select_range=(0, 3))[0] for f_ in (0.0, 1.4)]
check("標準8(2) 数値（ħ = m = ω0 = 1、qℰ = 1.4）：4つの固有値がどれも 0.98 下がり、差は同じ", all(close(a - b, 0.98, 1e-4) for a, b in zip(*sol)) and close(np.diff(sol[0])[0], np.diff(sol[1])[0], 1e-5))
al3 = 1.44 * 0.0762 / 100
check("標準8(3) α/4πε0 ≈ 1.1×10⁻³ nm³ = 1.1×10⁻³⁰ m³（SI の値からも）", shown(al3 / 1e-3, "1.1") and shown(8.99e9 * qe**2 / (me * (10 * qe / hb) ** 2) / 1e-30, "1.1"))
check("標準8(3) 与えた値：ħ²/m ≈ 0.0762 eV·nm²、e²/4πε0 ≈ 1.44 eV·nm", close(hb**2 / me / qe * 1e18, 0.0762, 0.003) and close(8.99e9 * qe * 1e9, 1.44, 0.002))
check("標準8(3) 3.0 eV の光で 1/0.91 ≈ 1.10 倍", shown(1 / (1 - 0.09), "1.10"))
xb, s8, lam8 = sp.symbols("xb s lambda", positive=True)
gs = sp.exp(-y**2 / (2 * s8**2)) / (sp.sqrt(2 * sp.pi) * s8)
yy = sp.symbols("yy", real=True)
gs = gs.subs(y, yy)
check("標準8(4) ⟨x³⟩ = x̄³ + 3s²x̄（ガウス型の分布で積分）", zero(sp.integrate(sp.expand((xb + yy) ** 3) * gs, (yy, -sp.oo, sp.oo)) - xb**3 - 3 * s8**2 * xb))
# 数値：弱い x⁴ をもつばね（ħ = m = ω0 = 1）で、いちばん低い2つの準位の間隔が √(1 + 12λs²)、s² = 1/2 と合うか
lm = 0.002
e8 = eigh_tridiagonal(1 / h8**2 + g8**2 / 2 + lm * g8**4, -np.ones(N8 - 2) / (2 * h8**2), select="i", select_range=(0, 1))[0]
e80 = eigh_tridiagonal(1 / h8**2 + g8**2 / 2, -np.ones(N8 - 2) / (2 * h8**2), select="i", select_range=(0, 1))[0]
check("標準8(4) ω0² → ω0² + 12λs²/m（λ = 0.002 で、量子力学の固有値の差と 2% 以内で一致）", close((e8[1] - e8[0]) - (e80[1] - e80[0]), math.sqrt(1 + 12 * lm * 0.5) - 1, 0.03))
v8 = eigh_tridiagonal(1 / h8**2 + g8**2 / 2 + lm * g8**4 - 0.01 * g8, -np.ones(N8 - 2) / (2 * h8**2), select="i", select_range=(0, 0))[1][:, 0]
check("標準8(4) 12λs² ≈ 0.012 ≪ 1 なら、弱い静電場での分極率は古典の値と 2% 以内で一致", abs(np.sum(g8 * v8**2) / 0.01 - 1) < 0.02)
# でたらめな波動関数の時間発展と、古典の強制振動
Ng = 512
xq = np.linspace(-12, 12, Ng, endpoint=False)
dq = xq[1] - xq[0]
kq_ = 2 * pi * np.fft.fftfreq(Ng, dq)
wf = np.exp(-xq**2 / 2) + 1.3 * xq * np.exp(-xq**2 / 2) + 0.4j * (xq - 1) ** 2 * np.exp(-((xq - 0.5) ** 2))
wf = wf / math.sqrt(np.sum(np.abs(wf) ** 2) * dq)


def run(quartic, Om_=0.6, f_=0.5):
    ps_ = wf.astype(complex).copy()
    dt_ = 0.004
    x0_ = np.sum(xq * np.abs(ps_) ** 2) * dq
    v0_ = np.sum(np.imag(np.conj(ps_) * np.fft.ifft(1j * kq_ * np.fft.fft(ps_)))) * dq
    cl, out = [x0_, v0_], 0.0
    F_ = lambda q_, tm: -q_ - 4 * quartic * q_**3 + f_ * math.cos(Om_ * tm)  # noqa: E731
    for i in range(2500):
        tm = (i + 0.5) * dt_
        ph = np.exp(-0.5j * dt_ * (xq**2 / 2 + quartic * xq**4 - f_ * math.cos(Om_ * tm) * xq))
        ps_ = ph * np.fft.ifft(np.exp(-0.5j * dt_ * kq_**2) * np.fft.fft(ph * ps_))
        va = cl[1] + 0.5 * dt_ * F_(cl[0], i * dt_)
        xa = cl[0] + dt_ * va
        cl = [xa, va + 0.5 * dt_ * F_(xa, (i + 1) * dt_)]
        out = max(out, abs(np.sum(xq * np.abs(ps_) ** 2) * dq - cl[0]))
    return out


check("標準8(1) ばねなら、でたらめな形の波動関数でも ⟨x⟩ は古典の強制振動と同じ。x⁴ があるとずれる", run(0.0) < 1e-3 and run(0.05) > 0.05)
check("標準8 確かめ s² = 0.0762/20 ≈ 0.0038 nm²、s ≈ 0.062 nm", shown(0.0762 / 20, "0.0038") and shown(math.sqrt(0.0762 / 20), "0.062"))

# ── 標準9　エネルギーが近ければ、形も近い。逆は？ ──────────
f9 = sp.sin(sp.pi * x6 / L) ** 2
A2 = 1 / sp.integrate(f9**2, (x6, 0, L))
check("標準9(1) A² = 8/(3L)、∫ψ'² = 4π²/(3L²)、⟨H⟩ = 4E1/3（ψĤψ の積分でも）", zero(A2 - 8 / (3 * L)) and zero(A2 * sp.integrate(sp.diff(f9, x6) ** 2, (x6, 0, L)) - 4 * sp.pi**2 / (3 * L**2)) and zero(-A2 * sp.integrate(f9 * sp.diff(f9, x6, 2), (x6, 0, L)) - 4 * sp.pi**2 / (3 * L**2)))
cn = [float((sp.sqrt(A2) * sp.integrate(f9 * sp.sqrt(2 / L) * sp.sin(k_ * sp.pi * x6 / L), (x6, 0, L))).subs(L, 1)) for k_ in range(1, 10)]
check("標準9(2) 上限 1/9 ≈ 0.111、1/24 ≈ 0.042。本当の残り 0.039 は両方より小さい。少なくとも 95.8%", shown(1 / 9, "0.111") and shown(1 / 24, "0.042") and 1 - cn[0] ** 2 < 1 / 24 < 1 / 9 and shown(100 * (1 - 1 / 24), "95.8"))
check("標準9(2) 偶数番目の係数は 0", all(abs(cn[k_ - 1]) < 1e-12 for k_ in (2, 4, 6, 8)))
check("標準9(3) |c1|² = 256/(27π²) ≈ 0.961、27×9.87 ≈ 266.5、残り 0.039", close(cn[0] ** 2, 256 / (27 * pi**2)) and shown(cn[0] ** 2, "0.961") and shown(27 * 9.87, "266.5") and shown(1 - cn[0] ** 2, "0.039") and close(cn[0], 16 / (3 * math.sqrt(3) * pi)))
check("標準9(4) 0.99 + 9.61 = 10.6、傾き 31/10 ≈ 3.1 倍、2乗 9.7", shown(0.99 + 0.01 * 961, "10.6") and shown(31 * math.sqrt(0.01 / 0.99), "3.1") and shown(961 * 0.01 / 0.99, "9.7"))
gfun = lambda q_: (math.sqrt(0.99) * pi * math.cos(pi * q_) + 0.1 * 31 * pi * math.cos(31 * pi * q_)) ** 2 * 2  # noqa: E731
check("標準9(4) ∫ψ'² の数値積分でも 10.6 E1", close(quad(gfun, 0, 1, limit=500)[0] / pi**2, 10.6, 1e-6))
check("標準9 確かめ |c3|² = |c1|²/25 ≈ 0.038、和 ≈ 0.999", close(cn[2] ** 2, cn[0] ** 2 / 25, 1e-9) and shown(cn[2] ** 2, "0.038") and shown(cn[0] ** 2 + cn[2] ** 2, "0.999"))
check("標準9 誤り (1/3)/960 ≈ 0.00035", shown((1 / 3) / 960, "0.00035"))

# ── 標準10　定常状態は光らず、重ね合わせは光る ─────────────


def glow(Lw):
    E1 = h * h / (8 * me * Lw**2)
    w_ = 3 * E1 / hb
    p0 = qe * 16 * Lw / (9 * pi**2)
    P = 4e-7 * pi * p0**2 * w_**4 / (12 * pi * c0)
    return E1, w_, p0, P, 3 * E1 / P


E1, wL, p0, PL, TL = glow(1.0e-9)
w10 = 1.72e15  # 問題文で与える ω。P と T は、この値から計算する
P10 = 4e-7 * pi * p0**2 * w10**4 / (12 * pi * c0)
T10 = hb * w10 / P10
check("標準10(2) 与えた ω = 1.72×10¹⁵ は L = 1.0 nm の 3E1/ħ、振れ幅 0.180 nm、p0 ≈ 2.88（2.9）×10⁻²⁹", shown(wL / 1e15, "1.72") and shown(p0 / qe / 1e-9, "0.180") and shown(p0 / 1e-29, "2.88") and shown(p0 / 1e-29, "2.9"))
check("標準10(2) 係数 1.11×10⁻¹⁶、P ≈ 8.1×10⁻¹³（答えは 8×10⁻¹³）W（丸めた数の計算でも）", shown(4e-7 * pi / (12 * pi * c0) / 1e-16, "1.11") and shown(P10 / 1e-13, "8.1") and shown(P10 / 1e-13, "8") and shown(1.11e-16 * 2.88e-29**2 * 1.72e15**4 / 1e-13, "8.1"))
check("標準10(2) 波長 ≈ 1.1 μm、井戸の約 1100 倍", shown(2 * pi * c0 / w10 / 1e-6, "1.1") and round(2 * pi * c0 / w10 / 1e-9 / 100) * 100 == 1100)
# ⟨x⟩ の振れ幅と、電力の式：双極子の放射をもとの P = μ0 p̈²/(6πc) の時間平均で確かめる
tt = np.linspace(0, 2 * pi / w10, 20001)[:-1]
check("標準10(2) μ0p̈²/(6πc) の1周期の平均と一致", close(np.mean(4e-7 * pi * (p0 * w10**2 * np.cos(w10 * tt)) ** 2 / (6 * pi * c0)), P10, 1e-9))
xm = lambda tau: quad(lambda q_: q_ * abs(math.sin(pi * q_) + math.sin(2 * pi * q_) * cmath.exp(-1j * tau)) ** 2, 0, 1)[0]  # noqa: E731
check("標準10(2) 与えた ⟨x⟩ = L/2 − (16L/9π²) cos ωt", all(close(xm(a), 0.5 - 16 / (9 * pi**2) * math.cos(a), 1e-9) for a in (0, 1.0, 2.5)))
check("標準10(3) T ≈ 2.2×10⁻⁷（答えは 2×10⁻⁷）s、E2 − E1 = ħω ≈ 1.81×10⁻¹⁹ J、周期 3.7×10⁻¹⁵ s、約 6×10⁷ 回", shown(T10 / 1e-7, "2") and shown(T10 / 1e-7, "2.2") and shown(1.81 / 0.81, "2.2") and shown(hb * w10 / 1e-19, "1.81") and shown(2 * pi / w10 / 1e-15, "3.7") and shown(T10 * w10 / (2 * pi) / 1e7, "6") and shown(2.2e-7 / 3.7e-15 / 1e7, "6"))
check("標準10(3) L⁴ に比例、0.30 nm で 0.0081 倍の約 2×10⁻⁹ s", close(glow(0.3e-9)[4] / TL, 0.0081, 1e-9) and shown(glow(0.3e-9)[4] / 1e-9, "2") and shown(2.2e-7 * 0.0081 / 1e-9, "2"))
v1, v2 = math.sqrt(2 * E1 / me), math.sqrt(8 * E1 / me)
check("標準10(4) 光 3E1/h、古典の往復 2E1/h と 4E1/h", close(wL * hb / h, 3 * E1 / h) and close(v1 / 2e-9, 2 * E1 / h) and close(v2 / 2e-9, 4 * E1 / h))
check("標準10 確かめ 1周期に ≈ 3×10⁻²⁷ J、割合 ≈ 2×10⁻⁸", shown(P10 * 2 * pi / w10 / 1e-27, "3") and shown(P10 * 2 * pi / w10 / (3 * E1) / 1e-8, "2"))
check("標準10 誤り E2/h = 4E1/h は、ω/2π = 3E1/h と合わない。L⁶ なら ≈ 2×10⁻¹⁰ s（約10分の1）", close(4 * E1 / h / (wL / (2 * pi)), 4 / 3 * 2 * pi * hb / h) and shown(T10 * 0.3**6 / 1e-10, "2") and 0.08 < 0.3**2 < 0.12)
check("標準10 もう一歩 (2n+1)/(2n) → 1", close((2 * 1000 + 1) / (2 * 1000), 1, 1e-3))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
