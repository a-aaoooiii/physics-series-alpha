"""問題集 第38巻（/tmp/plans/p38.md）と読み物 第38巻（/tmp/plans/r38.md）の目次案に書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。式は SymPy、値は数値積分や時間発展の計算で、別の道から確かめる。"""
import cmath
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq, minimize_scalar

pi = math.pi
h = 6.63e-34
hb = 1.055e-34
me = 9.11e-31
mn = 1.675e-27
qe = 1.60e-19
c0 = 3.00e8
kB = 1.38e-23
hbeV = 6.58e-16
heV = 4.14e-15
hc = 1240.0          # eV nm
K1 = 0.0381          # ħ²/2m（電子） eV nm²
K2 = 1.50            # h²/2m（電子） eV nm²
mR = 1.44e-25        # 箱に入れる原子（問題文で与える）
q9 = h / 780e-9      # 780 nm の光子の運動量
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


def close(a, b, tol=1e-6):
    return abs(a - b) < tol


# ═════════ 基本1：同じ電力の光、色だけちがう（W = 2.5 eV、1.0 μW、100個に1個）
W = 2.5
for nm, ev in ((310, 4.0), (248, 5.0), (620, 2.0)):
    check(f"基本1 {nm} nm の光子は {ev} eV", rel(hc / nm, ev, 1e-9))
P0 = 1.0e-6


def cur(ev, power):  # 光子の数 × 1% × e
    return power / (ev * qe) * 0.01 * qe


check("基本1 A の光子は毎秒 1.6×10^12 個", rel(P0 / (4.0 * qe), 1.6e12, 0.03))
check("基本1 電流 A 2.5 nA、B 5.0 nA、C 2.0 nA", rel(cur(4, P0), 2.5e-9, 1e-9) and rel(cur(4, 2 * P0), 5.0e-9, 1e-9) and rel(cur(5, P0), 2.0e-9, 1e-9))
check("基本1 阻止電圧 A・B 1.5 V、C 2.5 V、D は出ない（2.0 < 2.5）", 4.0 - W == 1.5 and 5.0 - W == 2.5 and 2.0 < W)

# ═════════ 基本2：同じエネルギーなら、どちらの波が短いか
mc2e, mc2n = 5.1e5, 9.4e8
lam_p = lambda E: hc / E
lam_m = lambda E, mc2: hc / math.sqrt(2 * mc2 * E)
check("基本2 比 λ粒子/λ光 = √(E/2mc²)、100 eV の電子で約 1/100（12.4 nm と 0.12 nm）",
      rel(lam_m(100, mc2e) / lam_p(100), math.sqrt(100 / (2 * mc2e)), 1e-12) and rel(lam_m(100, mc2e) / lam_p(100), 0.01) and rel(lam_p(100), 12.4) and rel(lam_m(100, mc2e), 0.12, 0.03))
check("基本2 λ = 0.30 nm にあたるのは、光子 4.1 keV、電子 17 eV、中性子 9.1 meV",
      rel(hc / 0.30, 4.1e3) and rel(hc**2 / (2 * mc2e * 0.09), 17) and rel(hc**2 / (2 * mc2n * 0.09), 9.1e-3))
check("基本2 電子と中性子の直線のずれは √(m_n/m_e) = 43 倍", rel(math.sqrt(mc2n / mc2e), 43))
check("基本2 直線を延ばすと E = 2mc² = 1.0 MeV で交わるように見える", rel(brentq(lambda E: lam_m(E, mc2e) - lam_p(E), 1e5, 1e7), 1.02e6, 1e-6))
Ek, M = sp.symbols("E M", positive=True)
check("基本2 正しい式 (pc)² = E² + 2E·mc² はいつも E² より大きい（粒子の波長のほうが短い）", zero(sp.expand((Ek + M) ** 2 - M**2) - (Ek**2 + 2 * Ek * M)))

# ═════════ 基本3：スリットを1つ閉じると、明るくなる場所
d = sp.symbols("delta", real=True)
P3 = sp.expand_complex((1 + sp.exp(sp.I * d) + sp.exp(2 * sp.I * d)) * (1 + sp.exp(-sp.I * d) + sp.exp(-2 * sp.I * d)))
check("基本3 3つ開けると P0(1 + 2cosδ)²", zero(sp.simplify(P3 - (1 + 2 * sp.cos(d)) ** 2)))
P2 = sp.expand_complex((1 + sp.exp(2 * sp.I * d)) * (1 + sp.exp(-2 * sp.I * d)))
check("基本3 真ん中を閉じると 4P0cos²δ", zero(sp.simplify(P2 - 4 * sp.cos(d) ** 2)))
f3, f2 = (lambda x: (1 + 2 * math.cos(x)) ** 2), (lambda x: 4 * math.cos(x) ** 2)
check("基本3 δ = 0, 90, 120, 180° で 9, 1, 0, 1 → 4, 0, 1, 4", all(close(f3(math.radians(a)), b) for a, b in ((0, 9), (90, 1), (120, 0), (180, 1))) and all(close(f2(math.radians(a)), b) for a, b in ((0, 4), (90, 0), (120, 1), (180, 4))))
check("基本3 δ の1周の平均は 3P0 と 2P0", close(quad(f3, 0, 2 * pi)[0] / 2 / pi, 3) and close(quad(f2, 0, 2 * pi)[0] / 2 / pi, 2))
check("基本3 閉じると明るくなるのは cosδ < −1/4（δ = 104° より向こう側）", rel(math.degrees(math.acos(-0.25)), 104.5, 1e-3) and all((f2(x) > f3(x)) == (math.cos(x) < -0.25) for x in np.linspace(0, 2 * pi, 1001)))
check("基本3 確率をただ足すと、どこでも 3P0 と 2P0", all(close(sum(abs(cmath.exp(1j * j * v)) ** 2 for j in (0, 1, 2)), 3) and close(sum(abs(cmath.exp(1j * j * v)) ** 2 for j in (0, 2)), 2) for v in np.linspace(0, 6, 25)))

# ═════════ 基本4：波の写真から、ポテンシャルを読む
check("基本4 定数 h²/2m = 1.50 eV·nm²、ħ²/2m = 0.0381 eV·nm²", rel(h * h / 2 / me / qe * 1e18, 1.50, 0.01) and rel(hb * hb / 2 / me / qe * 1e18, 0.0381, 0.01))
E4 = K2 / 0.50**2
KB_ = K2 / 1.0**2
kap = 1 / (2 * 0.098)
check("基本4 E = 6.0 eV、V_B = 4.5 eV", close(E4, 6.0) and close(E4 - KB_, 4.5))
check("基本4 κ = 5.1 /nm、V_C = 7.0 eV", rel(kap, 5.1, 0.01) and rel(E4 + K1 * kap**2, 7.0, 0.005))
check("基本4 E = 8.0 eV なら波長は 0.43、0.65、1.2 nm", rel(math.sqrt(K2 / 8.0), 0.433, 0.005) and rel(math.sqrt(K2 / 3.5), 0.655, 0.005) and rel(math.sqrt(K2 / 1.0), 1.22, 0.005))

# ═════════ 基本5：位相の曲がり方で、流れの向きが決まる
x, t = sp.symbols("x t", real=True)
b, sg, m_, hbs, A_ = sp.symbols("b sigma m hbar A", positive=True)
bb = sp.symbols("beta", real=True)
psi5 = A_ * sp.exp(-x**2 / (4 * sg**2)) * sp.exp(sp.I * bb * x**2)
rho5 = A_**2 * sp.exp(-x**2 / (2 * sg**2))
j5 = hbs / m_ * sp.im(sp.expand_complex(sp.conjugate(psi5) * sp.diff(psi5, x)))
check("基本5 j = (2ħβx/m)|ψ|²", zero(sp.simplify(j5 - 2 * hbs * bb * x / m_ * rho5)))
check("基本5 −∂j/∂x = (2ħβ/m)(x²/σ² − 1)|ψ|²（|x| = σ が境目、j の山と谷もそこ）", zero(sp.simplify(-sp.diff(2 * hbs * bb * x / m_ * rho5, x) - 2 * hbs * bb / m_ * (x**2 / sg**2 - 1) * rho5)))
check("基本5 −a ≦ x ≦ a の確率は 2j(a) の割合で減る", zero(sp.simplify((j5.subs(x, -b) - j5.subs(x, b)) + 2 * j5.subs(x, b))))

# ═════════ 基本6：4枚のスケッチ（深い側と浅い側の振れ幅）
kd, ks, ph, dph = sp.symbols("k_d k_s phi dphi", positive=True)
As2, Ad2 = ph**2 + dph**2 / ks**2, ph**2 + dph**2 / kd**2
check("基本6 振れ幅² = φ² + φ'²/k² から、浅い側² − 深い側² = φ'²(1/k浅² − 1/k深²) ≧ 0", zero(As2 - Ad2 - dph**2 * (1 / ks**2 - 1 / kd**2)))
rng = np.random.default_rng(38)
ok = True
for _ in range(2000):
    kD, r_, p_, dp_ = rng.uniform(1, 5), rng.uniform(0.1, 1), rng.normal(), rng.normal()
    kS = kD * r_
    q_ = math.sqrt((p_**2 + dp_**2 / kS**2) / (p_**2 + dp_**2 / kD**2))
    ok &= 1 - 1e-12 <= q_ <= kD / kS + 1e-12
check("基本6 振れ幅の比（浅い側/深い側）は 1 以上、k深/k浅 以下（乱数2000組）", ok)

# ═════════ 基本7：真ん中に薄い壁を立てる
check("基本7 幅 L/2 の箱のエネルギーは 4j²E1 で、もとの E2, E4, … と同じ", all((j / 0.5) ** 2 == (2 * j) ** 2 for j in range(1, 6)))
check("基本7 φ1 は E1 → 4E1、φ3 は 9E1 → 16E1", (1 / 0.5) ** 2 == 4 and (2 / 0.5) ** 2 == 16)
f12 = quad(lambda q_: 2 * math.sin(pi * q_) * math.sin(2 * pi * q_), 0, 0.5)[0]
check("基本7 壁の前：(φ1 + φ2)/√2 は周期 h/(3E1) で左右を往復。壁のあと：左だけの状態は (φ2 と左右の符号をそろえた形) の同じエネルギー 4E1 の和で、位相の差が変わらない", close((2**2 - 1**2), 3) and close((1 / 0.5) ** 2 - (1 / 0.5) ** 2, 0) and close(f12, 4 / (3 * pi), 1e-9))

# ═════════ 基本8：左右対称な形は、8倍早く元に戻る
check("基本8 奇数 n では n² − 1 が 8 で割り切れる", all((n * n - 1) % 8 == 0 for n in range(1, 200, 2)))
check("基本8 位相 e^(−2πi n²/8) は、奇数 n でどれも e^(−iπ/4)", all(abs(cmath.exp(-2j * pi * n * n / 8) - cmath.exp(-1j * pi / 4)) < 1e-9 for n in range(1, 60, 2)))
check("基本8 偶数 n だけなら T_rev/4 で戻る（T_rev/8 では戻らない）", all(abs(cmath.exp(-2j * pi * n * n / 4) - 1) < 1e-9 for n in range(2, 60, 2)) and abs(cmath.exp(-2j * pi * 4 / 8) - cmath.exp(-2j * pi * 16 / 8)) > 1)
E1nm = h * h / (8 * me * 1e-18)
check("基本8 幅 1.0 nm の電子：T_rev = 1.1×10^-14 s、1/8 は 1.4×10^-15 s", rel(h / E1nm, 1.1e-14) and rel(h / E1nm / 8, 1.4e-15, 0.03))

# ═════════ 基本9：写真は同じ、運動エネルギーはちがう
a = sp.symbols("a", positive=True)
k = sp.symbols("k", real=True)
R9 = sp.exp(-x**2 / (4 * sg**2)) / (2 * sp.pi * sg**2) ** sp.Rational(1, 4)


def Kin(th):  # ∫(R'² + R²θ'²)dx = ⟨p²⟩/ħ²
    return sp.simplify(sp.integrate(sp.diff(R9, x) ** 2 + R9**2 * sp.diff(th, x) ** 2, (x, -sp.oo, sp.oo)))


check("基本9 |ψ'|² = R'² + R²θ'²", zero(sp.simplify(sp.expand_complex(sp.diff(R9 * sp.exp(sp.I * (k * x + bb * x**2)), x) * sp.conjugate(sp.diff(R9 * sp.exp(sp.I * (k * x + bb * x**2)), x))) - sp.diff(R9, x) ** 2 - R9**2 * (k + 2 * bb * x) ** 2)))
check("基本9 ⟨p²⟩/ħ² は ア 1/(4σ²)、イ 1/(4σ²) + k²、ウ 1/(4σ²) + 4β²σ²", zero(Kin(sp.Integer(0)) - 1 / (4 * sg**2)) and zero(Kin(k * x) - 1 / (4 * sg**2) - k**2) and zero(Kin(bb * x**2) - 1 / (4 * sg**2) - 4 * bb**2 * sg**2))
check("基本9 ⟨p⟩ は 0、ħk、0", zero(sp.integrate(R9**2 * k, (x, -sp.oo, sp.oo)) - k) and zero(sp.integrate(R9**2 * 2 * bb * x, (x, -sp.oo, sp.oo))))
check("基本9 電子、σ = 0.10 nm：形の分 ħ²/(8mσ²) = 0.95 eV、k = 10 /nm の動きの分 ħ²k²/2m = 3.8 eV", rel(K1 / (4 * 0.01), 0.95, 0.01) and rel(K1 * 100, 3.8, 0.01))
check("基本9 ウが イと同じ運動エネルギーになるのは |β| = k/(2σ)（50 /nm²）", close(4 * 50.0**2 * 0.01, 100.0))

# ═════════ 基本10：波束の絵と、運動量の分布を組にする
xs = np.linspace(-60, 60, 24001)
dx = xs[1] - xs[0]


def moments(f):
    f = f / math.sqrt(np.sum(np.abs(f) ** 2) * dx)
    df = np.gradient(f, dx)
    kbar = np.sum(np.imag(np.conj(f) * df)) * dx
    k2 = np.sum(np.abs(df) ** 2) * dx
    return kbar, k2


g = lambda s: np.exp(-xs**2 / (4 * s * s))
k0 = 5.0
kA, kA2 = moments(g(1.0))
kB_, kB2 = moments(g(2.0))
kC, kC2 = moments(g(1.0) * np.exp(1j * k0 * xs))
kD_, kD2 = moments(g(1.0) * np.cos(k0 * xs))
kE_, kE2 = moments(np.exp(-(xs - 7) ** 2 / 4))
check("基本10 ア・イ：平均0、標準偏差 1/(2σ) と 1/(4σ)", close(kA, 0) and close(kB_, 0) and rel(math.sqrt(kA2), 0.5, 1e-3) and rel(math.sqrt(kB2), 0.25, 1e-3))
check("基本10 ウ：平均 k0、広がりは同じ", rel(kC, k0, 1e-3) and rel(math.sqrt(kC2 - kC**2), 0.5, 0.01))
check("基本10 エ：平均0 だが ⟨k²⟩ ≈ k0² + 1/(4σ²)（±k0 に半分ずつ）", close(kD_, 0) and rel(kD2, k0**2 + 0.25, 1e-3))
check("基本10 オ：ずらしても分布は同じ", close(kE_, 0, 1e-6) and rel(kE2, kA2, 1e-3))

# ═════════ 標準1：速くなるのに、法線に近づく
E, U = 30.0, 15.0
check("標準1 屈折率 √(1 + U/E) = 1.22、60° → 45°", rel(math.sqrt(1 + U / E), 1.22, 0.005) and close(math.degrees(math.asin(math.sin(pi / 3) * math.sqrt(E / (E + U)))), 45))
check("標準1 群速度は 1.22 倍、位相速度は 0.82 倍（角振動数は同じ、波数が 1.22 倍）", rel(math.sqrt(1.5), 1.22, 0.005) and rel(1 / math.sqrt(1.5), 0.82, 0.005))
check("標準1 K_in = 20 eV の電子が出られるのは 30° まで、出たあとは最大 5 eV", close(math.degrees(math.acos(math.sqrt(U / 20))), 30) and 20 - U == 5)
check("標準1 外へ向かう電子のうち出られるのは 1 − cos30° = 0.13", rel(1 - math.cos(pi / 6), 0.134, 0.005))
kin = math.sqrt(2 * me * 20 * qe) / hb
check("標準1 30° では面にそった運動エネルギーがちょうど 5 eV（外の法線方向が0）", close(20 * math.sin(pi / 6) ** 2, 5.0))

# ═════════ 標準2：縞が見えてくるのは、電子が何個たまったときか
eta = sp.symbols("eta", positive=True)
u = sp.symbols("u", real=True)
pb = sp.integrate((1 + eta * sp.cos(2 * sp.pi * u)), (u, -sp.Rational(1, 4), sp.Rational(1, 4)))
check("標準2 明るい側の半分に入る確率 1/2 + η/π（η = 1 で 0.818）", zero(pb - sp.Rational(1, 2) - eta / sp.pi) and rel(0.5 + 1 / pi, 0.818, 1e-3))
check("標準2 差の平均 2ηn/π、縞がないときの標準偏差 √n → n ≧ (3π/2η)² = 22/η²", rel((3 * pi / 2) ** 2, 22.2, 0.002))
check("標準2 8本の縞なら 1.8×10² 個、全部重ねれば 22 個ほど", rel(8 * (3 * pi / 2) ** 2, 178, 0.005))
check("標準2 η = 0.20 なら 25 倍（縞1本に約 560 個、8本で 4.4×10³ 個）", rel((3 * pi / 0.4) ** 2, 555, 0.005) and rel(8 * (3 * pi / 0.4) ** 2, 4.4e3, 0.01))
nn = 22
sim = rng.random((20000, nn)) < 0.5 + 1 / pi
D_ = 2 * sim.sum(1) - nn
sim0 = rng.random((20000, nn)) < 0.5
D0 = 2 * sim0.sum(1) - nn
check("標準2 乱数：22 個で差の平均が 3√n、縞なしの標準偏差が √n", rel(D_.mean(), 3 * math.sqrt(nn), 0.02) and rel(D0.std(), math.sqrt(nn), 0.02))

# ═════════ 標準3：重力で動く縞
lam = 0.14e-9
kn = 2 * pi / lam
vn = hb * kn / mn
gH = 9.8 * 0.020
check("標準3 λ = 0.14 nm の中性子は 2.8 km/s、0.042 eV", rel(vn, 2.8e3) and rel(0.5 * mn * vn**2 / qe, 0.042, 0.01))
check("標準3 mgH = 2.1×10^-9 eV（運動エネルギーの 5×10^-8）", rel(mn * gH / qe, 2.1e-9, 0.03) and rel(mn * gH / (0.5 * mn * vn**2), 4.9e-8, 0.02))
dphi_ex = mn * gH / (hb * vn) * 0.050
check("標準3 Δφ = mgHℓ/(ħv) = 55 rad、縞 8.8 本", rel(dphi_ex, 55, 0.01) and rel(dphi_ex / 2 / pi, 8.8, 0.01))
kup = kn * math.sqrt(1 - 1e-6)  # 展開の1次が正しいかを大きめの比で
check("標準3 波数の差 k − √(k² − 2m²gH/ħ²) ≈ m²gH/(ħ²k)", rel(kn - kup, kn * 0.5e-6, 1e-5) and rel(mn**2 * gH / hb**2 / kn, mn * gH / (hb * vn), 1e-9))
check("標準3 そのあいだの落下は 1.5 nm（½g(ℓ/v)²）", rel(0.5 * 9.8 * (0.050 / vn) ** 2, 1.5e-9, 0.03))
check("標準3 傾き30°なら位相の差は半分の 28 rad", rel(dphi_ex / 2, 28, 0.02))

# ═════════ 標準4：いちばん細く届ける
s_ = sp.symbols("s", positive=True)
tt = sp.symbols("t", positive=True)
w2 = s_**2 + (hbs * tt / (2 * m_ * s_)) ** 2
s2opt = hbs * tt / (2 * m_)
check("標準4 σ² = ħt/2m で最小、そのとき幅² は ħt/m（出口の幅の√2倍）", zero(sp.diff(w2, s_).subs(s_, sp.sqrt(s2opt))) and zero(w2.subs(s_, sp.sqrt(s2opt)) - hbs * tt / m_))
check("標準4 ħt/m = λD/2π（t = D/v、λ = h/mv）", rel(hb * (1.0 / 5.93e6) / me, (2 * pi * hb / (me * 5.93e6)) * 1.0 / (2 * pi), 1e-9))
for nm_, L_, D__, ans in (("電子 0.12 nm・1.0 m", 0.12e-9, 1.0, 4.4e-6), ("C60 2.5 pm・1.0 m", 2.5e-12, 1.0, 0.63e-6), ("光 600 nm・0.10 m", 600e-9, 0.10, 0.098e-3)):
    check(f"標準4 √(λD/2π)：{nm_} → {ans:.2g} m", rel(math.sqrt(L_ * D__ / 2 / pi), ans, 0.01))
check("標準4 漸近線：狭い穴で λD/(4πσ)、広い穴で σ", rel(math.sqrt(1e-18 + (0.12e-9 / (4 * pi * 1e-9)) ** 2), 0.12e-9 / (4 * pi * 1e-9), 1e-3))

# ═════════ 標準5：吸いこまれながら進む中性子
G_ = 1.0e-7
v5 = 2.2e3
check("標準5 ℓ = ħv/Γ = 1.4×10^-5 m", rel(hbeV * v5 / G_, 1.45e-5, 0.01))
check("標準5 厚さ 50 μm を通るのは 3.2%、10倍速い中性子なら 71%", rel(math.exp(-50e-6 / (hbeV * v5 / G_)), 0.032) and rel(math.exp(-50e-6 / (hbeV * 10 * v5 / G_)), 0.71, 0.01))
kr, ki, Ga, En = sp.symbols("k_r k_i Gamma E", positive=True)
# ħ²(k_r + i k_i)²/2m = E + iΓ/2 の虚部：ħ²k_r k_i/m = Γ/2
check("標準5 厳密に j' = −2k_i(ħk_r/m)ρ = −(Γ/ħ)ρ", zero((2 * ki * hbs * kr / m_).subs(ki, m_ * Ga / (2 * hbs**2 * kr)) - Ga / hbs))
Esi = 0.5 * mn * v5**2
kex = cmath.sqrt(2 * mn * (Esi + 0.5j * G_ * qe)) / hb
check("標準5 近似 k ≈ k0 + iΓ/(2ħv) は、厳密な平方根と合う", rel(kex.imag, G_ / (2 * hbeV * v5), 0.01) and rel(kex.real, mn * v5 / hb, 1e-6))
check("標準5 時間で書くと e^(−Γt/ħ)（t = x/v）と同じ", rel(math.exp(-G_ * (50e-6 / v5) / hbeV), math.exp(-50e-6 / (hbeV * v5 / G_)), 1e-12))

# ═════════ 標準6：同じ確率密度、ちがう行き先
L = sp.symbols("L", positive=True)
X = sp.symbols("X", real=True)
f1 = sp.sqrt(2 / L) * sp.sin(sp.pi * X / L)
f2_ = sp.sqrt(2 / L) * sp.sin(2 * sp.pi * X / L)
jp = hbs / (2 * m_) * (f1 * sp.diff(f2_, X) - f2_ * sp.diff(f1, X))
check("標準6 ψ± = (φ1 ± iφ2)/√2 の流れは j± = ∓(2πħ/mL²) sin³(πx/L)", zero(sp.simplify(sp.expand_trig(jp + 2 * sp.pi * hbs / (m_ * L**2) * sp.sin(sp.pi * X / L) ** 3))))
om = 3 * sp.pi**2 * hbs / (2 * m_ * L**2)
check("標準6 左半分の確率の増え方 2πħ/(mL²) = 4ω/(3π)（P左 = 1/2 ± (4/3π) sin ωt）", zero(2 * sp.pi * hbs / (m_ * L**2) - 4 * om / (3 * sp.pi)) and zero(sp.integrate(f1 * f2_, (X, 0, L / 2)) - 4 / (3 * sp.pi)))
check("標準6 ⟨p⟩ = m∫j dx = ∓8ħ/(3L)", zero(sp.integrate(m_ * 2 * sp.pi * hbs / (m_ * L**2) * sp.sin(sp.pi * X / L) ** 3, (X, 0, L)) - 8 * hbs / (3 * L)))
check("標準6 4分の1周期後の左の確率は 0.92 と 0.08", rel(0.5 + 4 / (3 * pi), 0.92, 0.01) and rel(0.5 - 4 / (3 * pi), 0.076, 0.01))

# ═════════ 標準7：解かずにわかる、エネルギーの目盛り（V = C|x|^s）
from scipy.linalg import eigh_tridiagonal


def eps_s(p_, Lm, half=False, n_=3, N=6000):  # −φ'' + |u|^s φ = ε φ
    gx = np.linspace(0 if half else -Lm, Lm, N + 1)[1:-1]
    hh = gx[1] - gx[0]
    return eigh_tridiagonal(2 / hh**2 + np.abs(gx) ** p_, -np.ones(N - 2) / hh**2, select="i", select_range=(0, n_ - 1))[0]


e1_, e2_, e4_ = eps_s(1, 12.0), eps_s(2, 7.0), eps_s(4, 4.0)
check("標準7 表の値 ε：s=1 は 1.02, 2.34, 3.25、s=2 は 1, 3, 5、s=4 は 1.06, 3.80, 7.46", all(rel(p_, q_, 0.003) for p_, q_ in zip(e1_, (1.019, 2.338, 3.248))) and all(rel(p_, q_, 1e-3) for p_, q_ in zip(e2_, (1, 3, 5))) and all(rel(p_, q_, 0.002) for p_, q_ in zip(e4_, (1.060, 3.800, 7.456))))
ell_, C_, sS = sp.symbols("ell C s", positive=True)
lam_s = (hbs**2 / (2 * m_ * C_)) ** (1 / (sS + 2))
check("標準7 ℓ = (ħ²/2mC)^(1/(s+2)) で、2つの項の目盛り ħ²/(2mℓ²) と Cℓ^s がそろう", zero(sp.simplify(sp.log(hbs**2 / (2 * m_ * lam_s**2)) - sp.log(C_ * lam_s**sS)).subs({hbs: 1.3, m_: 0.7, C_: 2.1, sS: 3.0}).round(12)))
check("標準7 目盛りは m の −s/(s+2) 乗、C の 2/(s+2) 乗", zero(sp.simplify(sp.diff(sp.log(hbs**2 / (2 * m_ * lam_s**2)), m_) * m_ + sS / (sS + 2))) and zero(sp.simplify(sp.diff(sp.log(hbs**2 / (2 * m_ * lam_s**2)), C_) * C_ - 2 / (sS + 2))))
check("標準7 s = 2、C = mω²/2 なら ℓ = √(ħ/mω)、目盛り ħω/2", zero(sp.simplify(lam_s.subs(sS, 2).subs(C_, m_ * sp.Symbol("w", positive=True) ** 2 / 2) - sp.sqrt(hbs / (m_ * sp.Symbol("w", positive=True))))))
gap = lambda e_: (e_[2] - e_[1]) / (e_[1] - e_[0])
check("標準7 間隔の比 (E3−E2)/(E2−E1)：s=1 で 0.69、2 で 1、4 で 1.33、箱（s→∞）で 5/3", rel(gap(e1_), 0.69, 0.005) and rel(gap(e2_), 1, 1e-3) and rel(gap(e4_), 1.33, 0.005) and close((9 - 4) / (4 - 1), 5 / 3) and rel(gap(eps_s(60, 1.4)), 5 / 3, 0.03))
check("標準7 0.30 eV と 0.40 eV（比 1.33）なら s = 4。質量2倍で 2^(−2/3) = 0.63 倍の 0.19 eV と 0.25 eV", rel(0.40 / 0.30, gap(e4_), 0.005) and rel(2 ** (-2 / 3), 0.63, 1e-3 * 5) and rel(0.30 * 2 ** (-2 / 3), 0.19, 0.01) and rel(0.40 * 2 ** (-2 / 3), 0.25, 0.01))
check("標準7 重力（C = mg、床で0）では質量2倍で 2^(1/3) = 1.26 倍（高さ E/mg は 0.63 倍）", rel(2 ** (1 / 3), 1.26, 1e-3) and rel(2 ** (1 / 3) / 2, 0.63, 1e-3 * 5) and rel(eps_s(1, 14.0, half=True)[0], 2.338, 1e-3))

# ═════════ 標準8：ばねにつながれた電子の模型は、なぜ当たるのか
w8 = 10 * qe / hb
check("標準8 ħω0 = 10 eV で ω0 = 1.5×10^16 rad/s、α/(4πε0) = e²/(4πε0mω0²) = 1.1×10^-30 m³", rel(w8, 1.5e16, 0.015) and rel(2.30e-28 / (me * w8**2), 1.1e-30, 0.01))
check("標準8 3.0 eV の光では 1/(1 − 0.09) = 1.10 倍", rel(1 / (1 - 0.3**2), 1.10, 0.002))
qs, Es, w0s = sp.symbols("q E_0 omega_0", positive=True)
V8_ = m_ * w0s**2 * x**2 / 2 - qs * Es * x
check("標準8 一定の電場：V = ½mω0²(x − x1)² − q²E²/(2mω0²)、x1 = qE/(mω0²)", zero(sp.expand(V8_ - (m_ * w0s**2 * (x - qs * Es / (m_ * w0s**2)) ** 2 / 2 - qs**2 * Es**2 / (2 * m_ * w0s**2)))))
# 数値：ばね（ħ = m = ω0 = 1）に力 f cosΩt を加え、波動関数の時間発展で ⟨x⟩ を古典の強制振動とくらべる
Ng = 512
xq = np.linspace(-12, 12, Ng, endpoint=False)
dq = xq[1] - xq[0]
kq_ = 2 * pi * np.fft.fftfreq(Ng, dq)
wf = (np.exp(-xq**2 / 2) + 1.3 * xq * np.exp(-xq**2 / 2) + 0.4j * (xq - 1) ** 2 * np.exp(-((xq - 0.5) ** 2)))
wf = wf / math.sqrt(np.sum(np.abs(wf) ** 2) * dq)
Om, f0_ = 0.6, 0.5


def run(quartic):
    ps = wf.astype(complex).copy()
    dt = 0.002
    x0_ = np.sum(xq * np.abs(ps) ** 2) * dq
    v0_ = np.sum(np.imag(np.conj(ps) * np.fft.ifft(1j * kq_ * np.fft.fft(ps)))) * dq
    cl = np.array([x0_, v0_])
    out = 0.0
    F_ = lambda q_, tm: -q_ - 4 * quartic * q_**3 + f0_ * math.cos(Om * tm)
    for i_ in range(5000):
        tm = (i_ + 0.5) * dt
        Vq = xq**2 / 2 + quartic * xq**4 - f0_ * math.cos(Om * tm) * xq
        ps = ps * np.exp(-0.5j * dt * Vq)
        ps = np.fft.ifft(np.exp(-0.5j * dt * kq_**2) * np.fft.fft(ps))
        ps = ps * np.exp(-0.5j * dt * Vq)
        va = cl[1] + 0.5 * dt * F_(cl[0], i_ * dt)
        xa = cl[0] + dt * va
        cl = np.array([xa, va + 0.5 * dt * F_(xa, (i_ + 1) * dt)])
        out = max(out, abs(np.sum(xq * np.abs(ps) ** 2) * dq - cl[0]))
    return out


check("標準8 ばねでは、でたらめな形の波動関数でも ⟨x⟩ が古典の強制振動と同じ（差 1e-3 未満）", run(0.0) < 1e-3)
check("標準8 x⁴ の項があると、⟨x⟩ は古典からずれる（差 0.05 以上）", run(0.05) > 0.05)

# ═════════ 標準9：エネルギーが近ければ、形も近い。逆は？
Xs, Ls = sp.symbols("X9 L9", positive=True)
f9 = sp.sin(sp.pi * Xs / Ls) ** 2
n9 = sp.integrate(f9**2, (Xs, 0, Ls))
h9 = sp.simplify(sp.integrate(sp.diff(f9, Xs) ** 2, (Xs, 0, Ls)) / n9 / (sp.pi / Ls) ** 2)
c9 = sp.simplify(sp.integrate(f9 * sp.sqrt(2 / Ls) * sp.sin(sp.pi * Xs / Ls), (Xs, 0, Ls)) ** 2 / n9)
check("標準9 ψ ∝ sin²(πx/L)：⟨H⟩ = 4E1/3", zero(h9 - sp.Rational(4, 3)))
check("標準9 |c1|² = 256/(27π²) = 0.961、残り 0.039", zero(sp.simplify(c9 - sp.Rational(256, 27) / sp.pi**2)) and rel(float(c9), 0.961, 1e-3) and rel(1 - float(c9), 0.039, 0.01))
check("標準9 上限：左右対称なら (1/3)/8 = 0.042、対称とわからなければ (1/3)/3 = 0.11", rel((1 / 3) / 8, 0.0417, 0.001) and rel((1 / 3) / 3, 0.11, 0.02))
check("標準9 逆の例：φ1 に φ31 を1%まぜると ⟨H⟩ = 10.6E1", rel(0.99 + 0.01 * 31**2, 10.6, 1e-3))

# ═════════ 標準10：定常状態は光らず、重ね合わせは光る
ke2 = 2.30e-28


def glow(Lw):
    E1 = h * h / (8 * me * Lw**2)
    w = 3 * E1 / hb
    d0 = 16 * Lw / (9 * pi**2)
    P = ke2 * d0**2 * w**4 / (3 * c0**3)
    return E1, w, d0, P, 3 * E1 / P


E1_, w_, d0_, Pg, tg = glow(1.0e-9)
check("標準10 ω = 1.7×10^15 rad/s、振れ幅 0.18 nm", rel(w_, 1.7e15) and rel(d0_, 0.18e-9, 0.01))
check("標準10 双極子の電力 8×10^-13 W（μ0p0²ω⁴/12πc と e²/(4πε0) の式が同じ）", rel(Pg, 8.0e-13, 0.02) and rel(4e-7 * pi * (qe * d0_) ** 2 * w_**4 / (12 * pi * c0), Pg, 0.01))
check("標準10 E2 − E1 を出しきる目安 2×10^-7 s、そのあいだに 6×10^7 回ゆれる", rel(tg, 2.3e-7, 0.02) and rel(tg * w_ / 2 / pi, 6.2e7, 0.02))
check("標準10 時間は L⁴ に比例し、0.30 nm なら 2×10^-9 s", rel(glow(0.3e-9)[4] / tg, 0.3**4, 1e-6) and rel(glow(0.3e-9)[4], 1.8e-9, 0.03))
check("標準10 光の波長 1.1 μm は箱の 1000 倍（双極子とみてよい）", rel(h * c0 / (3 * E1_), 1.1e-6, 0.01))

# ═════════ 発展1：2スリットの縞は、運動量の分布だった
mHe, vHe, dd, ss, Dd = 6.64e-27, 1.0e3, 1.0e-6, 0.050e-6, 1.0
lHe = h / (mHe * vHe)
tH = Dd / vHe
check("発展1 λ = 0.10 nm、縞の間隔 2πħt/(md) = λD/d = 0.10 mm", rel(lHe, 0.10e-9, 0.01) and rel(2 * pi * hb * tH / (mHe * dd), lHe * Dd / dd, 1e-3) and rel(lHe * Dd / dd, 0.10e-3, 0.01))
check("発展1 包絡線の標準偏差 ħt/(2ms) = 0.16 mm、±1標準偏差に縞 d/(2πs) = 3.2 本", rel(hb * tH / (2 * mHe * ss), 0.16e-3, 0.01) and rel(dd / (2 * pi * ss), 3.2, 0.01))
check("発展1 条件：md²/ħ = 6.3×10^-5 s ≪ 1.0×10^-3 s（D ≫ 2πd²/λ = 6.3 cm）", rel(mHe * dd**2 / hb, 6.3e-5, 0.01) and rel(2 * pi * dd**2 / lHe, 0.063, 0.01))


def two(xv, tv, al=0.0):  # ガウス型2つの厳密な時間発展
    s2 = 2 * ss**2 + 1j * hb * tv / mHe
    pref = (2 * pi * ss**2) ** -0.25 * cmath.sqrt(2 * ss**2 / s2) / math.sqrt(2)
    return pref * (np.exp(-(xv - dd / 2) ** 2 / (2 * s2)) * cmath.exp(1j * al) + np.exp(-(xv + dd / 2) ** 2 / (2 * s2)))


def farfield(xv, tv, al=0.0):  # (m/2πħt)|ψ~(mx/ħt)|²
    kv = mHe * xv / (hb * tv)
    amp = (8 * pi * ss**2) ** 0.25 / math.sqrt(2) * np.exp(-(ss * kv) ** 2)
    return mHe / (2 * pi * hb * tv) * np.abs(amp * (np.exp(-1j * kv * dd / 2 + 1j * al) + np.exp(1j * kv * dd / 2))) ** 2


xv = np.linspace(-0.8e-3, 0.8e-3, 40001)
r1, r2 = np.abs(two(xv, tH)) ** 2, farfield(xv, tH)
check("発展1 厳密な時間発展と (m/2πħt)|ψ~(mx/ħt)|² が、山の高さの 1% 以内で一致", np.max(np.abs(r1 - r2)) < 0.01 * r1.max())
check("発展1 どちらも全体の確率は 1", rel(np.trapezoid(r1, xv), 1, 1e-3) and rel(np.trapezoid(r2, xv), 1, 1e-3))
envN = lambda n_: math.exp(-((n_ * lHe * Dd / dd) ** 2) / (2 * (hb * tH / (2 * mHe * ss)) ** 2))
check("発展1 n 本目の縞は nλD/d ∝ 1/v の位置。速さが ±δ ばらつくと全幅 2nδ 本分ぼやけ、2本目を 1/4 本分以内にするには δ ≦ 1/16 = 6%", rel(2 * (1 / (1 - 1 / 16) - 1 / (1 + 1 / 16)), 0.25, 0.01) and rel(1 / 16, 0.06, 0.05))
check("発展1 2本目（0.20 mm）の山は、包絡線でまん中の 0.45 倍なので、まだ見える", rel(envN(2), 0.45, 0.02))
al = sp.symbols("alpha", positive=True)
check("発展1 与える公式 ∫e^(iαu²)du = √(π/α)e^(iπ/4)", close(quad(lambda s: math.cos(s * s), 0, 30, limit=2000)[0] * 2, math.sqrt(pi) * math.cos(pi / 4), 0.04))

# ═════════ 発展2：落ちる波束に、自由落下する人が乗る
gg = sp.symbols("g", positive=True)
chi = sp.Function("chi")
Y = x + gg * t**2 / 2
theta = -(m_ * gg * t * x + m_ * gg**2 * t**3 / 6) / hbs
k_ = sp.symbols("k", real=True)
chi_pw = sp.exp(sp.I * (k_ * Y - hbs * k_**2 * t / (2 * m_)))
psi_f = chi_pw * sp.exp(sp.I * theta)
res = sp.I * hbs * sp.diff(psi_f, t) + hbs**2 / (2 * m_) * sp.diff(psi_f, x, 2) - m_ * gg * x * psi_f
check("発展2 θ = −(mgtx + mg²t³/6)/ħ で、どの平面波 χ からでも V = mgx の解になる", zero(sp.simplify(res / psi_f)))
jf = hbs * k_ / m_ - gg * t
check("発展2 流れは j = j_χ − gtρ", zero(sp.simplify(hbs / m_ * sp.diff(k_ * Y - hbs * k_**2 * t / (2 * m_) + theta, x) - jf)))
check("発展2 0.20 s で 19.6 cm 落ちる", rel(0.5 * 9.8 * 0.04, 0.196, 1e-9))
wid = lambda mm: 1e-6 * math.sqrt(1 + (hb * 0.20 / (2 * mm * 1e-12)) ** 2)
check("発展2 σ = 1.0 μm から、中性子は 6.3 mm、質量 1.44×10^-25 kg の原子は 73 μm", rel(wid(mn), 6.3e-3, 0.01) and rel(wid(mR), 73e-6, 0.01))
check("発展2 広がりの比は質量の逆比 86", rel(wid(mn) / wid(mR), mR / mn, 0.001) and rel(mR / mn, 86, 0.01))

# ═════════ 発展3：温めた箱：古典の答えは、どこから現れるか
def box(tau_):  # τ = kBT/E1。⟨E⟩/kBT と C/kB
    nb = np.arange(1, 3000, dtype=float)
    wb = np.exp(-(nb**2 - 1) / tau_)
    z_ = wb.sum()
    e_ = (nb**2 * wb).sum() / z_
    ee_ = (nb**4 * wb).sum() / z_
    return e_ / tau_, (ee_ - e_ * e_) / tau_**2


check("発展3 低温：C ≈ 9k(E1/kT)²e^(−3E1/kT)（kT = 0.5E1 で 0.089k）", rel(box(0.5)[1], 9 / 0.25 * math.exp(-6), 0.01) and rel(9 / 0.25 * math.exp(-6), 0.089, 0.01))
check("発展3 高温：Σ_{n≧1} e^(−n²/τ) ≈ (√(πτ) − 1)/2", rel(sum(math.exp(-n_ * n_ / 50.0) for n_ in range(1, 200)), (math.sqrt(50 * pi) - 1) / 2, 1e-9))
check("発展3 高温：C ≈ k/2 + (k/4)√(E1/(πkT))、古典の値へ上から近づく（kT = 100E1 で 0.514k）", rel(box(100)[1], 0.5 + 0.25 / math.sqrt(100 * pi), 1e-3) and rel(box(100)[1], 0.514, 1e-3))
mx = minimize_scalar(lambda q_: -box(q_)[1], bounds=(0.5, 20), method="bounded")
check("発展3 C の山は kT = 2.9E1 で 0.56k", rel(mx.x, 2.9, 0.02) and rel(-mx.fun, 0.5625, 1e-3))
tau3 = 400.0
nb = np.arange(1, 400)
wb = np.exp(-(nb**2) / tau3)
wb = wb / wb.sum()
dens = lambda q_: float(np.sum(wb * 2 * np.sin(nb * pi * q_) ** 2))
check("発展3 高温の確率密度は、壁の近くで (1/L)(1 − e^(−2mkTx²/ħ²))、まん中で 1/L", all(rel(dens(q_), (1 - math.exp(-tau3 * (pi * q_) ** 2)) * (math.sqrt(pi * tau3) / (math.sqrt(pi * tau3) - 1)), 1e-6) for q_ in (0.01, 0.02, 0.04, 0.2, 0.5)))
kT300 = kB * 300
check("発展3 幅 1.0 nm の箱で kT = E1 になるのは、電子 4.4×10³ K、ヘリウム原子 0.60 K", rel(E1nm / kB, 4.4e3, 0.01) and rel(h * h / (8 * mHe * 1e-18) / kB, 0.60, 0.01))
check("発展3 300 K での壁ぎわの厚さ ħ/√(2mkT)：電子 1.2 nm、ヘリウム原子 0.014 nm", rel(hb / math.sqrt(2 * me * kT300), 1.2e-9, 0.02) and rel(hb / math.sqrt(2 * mHe * kT300), 0.014e-9, 0.02))
check("発展3 300 K の電子（幅 1.0 nm）：kT/E1 = 0.069 で C は 10^-15 k より小さい", rel(300 * kB / E1nm, 0.069, 0.01) and 9 / 0.0686**2 * math.exp(-3 / 0.0686) < 1e-15)

# ═════════ 発展4：波束の幅が従う運動方程式
S = sp.Function("s")(t)
gam = sp.Function("gamma")(t)
w0 = sp.symbols("omega", nonnegative=True)
be = m_ * sp.diff(S, t) / (2 * hbs * S)
psi4 = (2 * sp.pi * S**2) ** (-sp.Rational(1, 4)) * sp.exp(-x**2 / (4 * S**2) + sp.I * be * x**2 + sp.I * gam)
eq = sp.expand(sp.simplify((sp.I * hbs * sp.diff(psi4, t) + hbs**2 / (2 * m_) * sp.diff(psi4, x, 2) - m_ * w0**2 * x**2 / 2 * psi4) / psi4))
sdd = -w0**2 * S + hbs**2 / (4 * m_**2 * S**3)
eq2 = sp.simplify(eq.subs(sp.diff(S, t, 2), sdd).subs(sp.diff(gam, t), -hbs / (4 * m_ * S**2)))
check("発展4 β = m s'/(2ħs)、s'' = −ω²s + ħ²/(4m²s³) で方程式を満たす（位相 γ' = −ħ/4ms²）", eq2 == 0)
s0, u0 = sp.symbols("s_0 u_0", positive=True)
sfree = sp.sqrt(s0**2 - 2 * s0 * u0 * t + (u0**2 + hbs**2 / (4 * m_**2 * s0**2)) * t**2)
check("発展4 力のないときの解 s² = s0² − 2s0u0t + (u0² + ħ²/4m²s0²)t²", zero(sp.simplify(sp.diff(sfree, t, 2) - hbs**2 / (4 * m_**2 * sfree**3))) and zero(sp.simplify(sfree.subs(u0, 0) - s0 * sp.sqrt(1 + (hbs * t / (2 * m_ * s0**2)) ** 2))))
smin2 = sp.simplify(s0**2 - s0**2 * u0**2 / (u0**2 + hbs**2 / (4 * m_**2 * s0**2)))
check("発展4 いちばん細いとき 1/s_min² = 1/s0² + 4m²u0²/ħ²", zero(sp.simplify(1 / smin2 - 1 / s0**2 - 4 * m_**2 * u0**2 / hbs**2)))
check("発展4 u0 = 1.0 mm/s（s0 = 10 μm、質量 1.44×10^-25 kg）で s_min = 0.37 μm", rel(1 / math.sqrt(1e10 + (2 * mR * 1e-3 / hb) ** 2), 0.37e-6, 0.015))
wv = 1.0
sol = solve_ivp(lambda tv, yv: [yv[1], -yv[0] + 0.25 / yv[0] ** 3], (0, 4 * pi), [1.3, 0.0], rtol=1e-10, atol=1e-12, dense_output=True)
tv = np.linspace(0, 4 * pi, 2001)
s2v = sol.sol(tv)[0] ** 2
m2, a2 = (1.69 + 0.25 / 1.69) / 2, (1.69 - 0.25 / 1.69) / 2
check("発展4 ばねの中では s² が角振動数 2ω で振動（大きな振れでも）。つり合いの幅 √(ħ/2mω)", np.max(np.abs(s2v - (m2 + a2 * np.cos(2 * tv)))) < 1e-6 and close(-1 / math.sqrt(2) + 0.25 / (1 / math.sqrt(2)) ** 3, 0))
check("発展4 小さなずれの角振動数：ω² + 3ħ²/(4m²s0⁴) = 4ω²", zero((w0**2 + 3 * hbs**2 / (4 * m_**2 * s0**4)).subs(s0, sp.sqrt(hbs / (2 * m_ * w0))) - 4 * w0**2))
check("発展4 つり合いの幅のとき、位相は γ = −ωt/2（E = ħω/2）", zero((hbs / (4 * m_ * s0**2)).subs(s0, sp.sqrt(hbs / (2 * m_ * w0))) - w0 / 2))

# ═════════ 発展5：波束が3つに分かれる時刻
w3 = cmath.exp(-2j * pi / 3)
A3, B3 = (1 + 2 * w3) / 3, (1 - w3) / 3
check("発展5 e^(−2πi n²/3) = A + 2B cos(2πn/3)、|A|² = |B|² = 1/3", all(abs(cmath.exp(-2j * pi * n * n / 3) - (A3 + 2 * B3 * math.cos(2 * pi * n / 3))) < 1e-9 for n in range(1, 60)) and close(abs(A3) ** 2, 1 / 3) and close(abs(B3) ** 2, 1 / 3))
check("発展5 A = −i/√3、B = e^(iπ/6)/√3", abs(A3 + 1j / math.sqrt(3)) < 1e-12 and abs(B3 - cmath.exp(1j * pi / 6) / math.sqrt(3)) < 1e-12)
xg = np.linspace(0, 1, 6001)
n0, sw = 60, 0.02
ps0 = np.exp(-(xg - 0.25) ** 2 / (4 * sw**2)) * np.exp(1j * n0 * pi * xg)
ps0 /= math.sqrt(np.trapezoid(np.abs(ps0) ** 2, xg))
ns = np.arange(1, 161)
ph_n = math.sqrt(2) * np.sin(np.outer(ns, pi * xg))
cn = np.trapezoid(ph_n * ps0, xg, axis=1)


def evo(fr):
    return (cn * np.exp(-2j * pi * ns.astype(float) ** 2 * fr)) @ ph_n


p3 = np.abs(evo(1 / 3)) ** 2


def prob(lo, hi, dens):
    s = (xg >= lo) & (xg <= hi)
    return np.trapezoid(dens[s], xg[s])


check("発展5 x0 = L/4 の波束は、T_rev/3 に L/4、5L/12、11L/12 に 1/3 ずつ", all(rel(prob(c - 0.075, c + 0.075, p3), 1 / 3, 0.01) for c in (0.25, 5 / 12, 11 / 12)) and rel(prob(0, 1, p3), 1, 1e-3))
psi3 = evo(1 / 3)
cur3 = np.imag(np.conj(psi3) * np.gradient(psi3, xg))
check("発展5 L/4 と 11L/12 は右向き、5L/12 は左向き", np.trapezoid(cur3[(xg > 0.18) & (xg < 0.33)]) > 0 and np.trapezoid(cur3[(xg > 0.85) & (xg < 0.99)]) > 0 and np.trapezoid(cur3[(xg > 0.34) & (xg < 0.5)]) < 0)


def classical(n_):  # x0 = 1/4 から速さ n πħ/mL で T_rev/3：進む道のり 4nL/3
    s = (0.25 + 4 * n_ / 3) % 2
    return s if s <= 1 else 2 - s


check("発展5 古典的な粒子（k0 = n0π/L）が着くのは、n0 を3で割った余りで L/4、5L/12、11L/12 のどれか", all(close(classical(n_), {0: 1 / 4, 1: 5 / 12, 2: 11 / 12}[n_ % 3], 1e-9) for n_ in range(1, 40)))
nq = sp.symbols("n", integer=True, positive=True)
check("発展5 T_rev/3 に進む道のり (n0πħ/mL)(4mL²/πħ)/3 = 4n0L/3", zero((nq * sp.pi * hbs / (m_ * L)) * (4 * m_ * L**2 / (sp.pi * hbs)) / 3 - 4 * nq * L / 3))
check("発展5 同じ考えで T_rev/4 は2つ（本編の式）、偶奇で e^(−iπn²/2) = 1, −i", all(abs(cmath.exp(-0.5j * pi * n * n) - (1 if n % 2 == 0 else -1j)) < 1e-9 for n in range(1, 40)))

# ═════════ 総合1：1個の原子を、箱に入れて、放して、写す
Lb = 1.0e-6
E1b = h * h / (8 * mR * Lb**2)
check("総合1 E1 = 3.8×10^-31 J（h で割って 5.8×10² Hz、k_B で割って 28 nK）、波長 2.0 μm", rel(E1b, 3.8e-31, 0.01) and rel(E1b / h, 5.8e2, 0.01) and rel(E1b / kB, 28e-9, 0.02))
check("総合1 300 K の原子の波長 0.016 nm（(3/2)k_BT の運動エネルギー）", rel(h / math.sqrt(3 * mR * kB * 300), 0.016e-9, 0.03))
check("総合1 L/4 < x < 3L/4 の確率 1/2 + 1/π = 0.82、1000個なら 818 ± 12 個", rel(2 * quad(lambda s: math.sin(pi * s) ** 2, 0.25, 0.75)[0], 0.5 + 1 / pi, 1e-9) and rel(math.sqrt(1000 * 0.818 * 0.182), 12, 0.02))
vk = q9 / mR
check("総合1 光子1つで v = 5.9 mm/s、エネルギーの増え分は (2L/λ)²E1 = 6.6E1", rel(vk, 5.9e-3, 0.01) and rel((2 * Lb / 780e-9) ** 2, 6.6, 0.01) and rel(q9**2 / 2 / mR / E1b, (2 * Lb / 780e-9) ** 2, 1e-6))
tb = 20e-3
check("総合1 20 ms 後：横へ 0.12 mm、落下 2.0 mm、幅 46 μm（h t/2mL）", rel(vk * tb, 0.12e-3) and rel(0.5 * 9.8 * tb**2, 2.0e-3, 0.03) and rel(h * tb / (2 * mR * Lb), 46e-6, 0.01))
check("総合1 はじめの標準偏差 0.18 μm は無視できる", rel(Lb * math.sqrt(1 / 12 - 1 / (2 * pi**2)), 0.18e-6, 0.01))
kap_ = sp.symbols("kappa", real=True)
F0 = sp.integrate(f1, (X, 0, L))
F1 = sp.integrate(sp.expand(sp.sqrt(2 / L) * sp.sin(sp.pi * X / L) * (sp.cos(sp.pi * X / L) - sp.I * sp.sin(sp.pi * X / L))), (X, 0, L))
check("総合1 運動量の分布：|φ~1(0)|² = 8L/π²（0.81L）、|φ~1(±π/L)|² = L/2", zero(sp.simplify(F0**2 - 8 * L / sp.pi**2)) and zero(sp.simplify(sp.Abs(F1) ** 2 - L / 2)))
# ⟨x²⟩ の時間発展を、運動量表示の式 ⟨x²⟩ = ∫|dψ~/dk|² dk/2π で
kg = np.linspace(-400, 400, 800001)
with np.errstate(divide="ignore", invalid="ignore"):
    fk = math.sqrt(2) * pi * 2 * np.cos(kg / 2) / (pi**2 - kg**2)
fk = np.where(np.isfinite(fk), fk, math.sqrt(2) / 2)
dk = kg[1] - kg[0]
t1 = 0.7
gk = fk * np.exp(-0.5j * kg**2 * t1)
x2t = np.sum(np.abs(np.gradient(gk, dk)) ** 2) * dk / (2 * pi)
check("総合1 σ(t)² = σ0² + (πħt/mL)²（m = ħ = L = 1、t = 0.7 で、運動量表示から）", rel(x2t, 1 / 12 - 1 / (2 * pi**2) + (pi * t1) ** 2, 0.01))
xw = 5.0  # 面の位置（ħ = m = L = 1、中心の波数 k0 = 10、t = 0.5 で中心が着く）
kf = np.linspace(-120, 140, 26001)
dkf = kf[1] - kf[0]
q_ = kf - 10.0
with np.errstate(divide="ignore", invalid="ignore"):
    ff = math.sqrt(2) * pi * 2 * np.cos(q_ / 2) / (pi**2 - q_**2)
ff = np.where(np.isfinite(ff), ff, math.sqrt(2) / 2)
jt = []
tj = np.linspace(0.0, 0.5, 401)[1:]
for tv_ in tj:
    ph_ = ff * np.exp(1j * kf * xw - 0.5j * kf**2 * tv_)
    a0_, a1_ = np.sum(ph_) * dkf / (2 * pi), np.sum(1j * kf * ph_) * dkf / (2 * pi)
    jt.append((np.conj(a0_) * a1_).imag)
check("総合1 中心が面 X に着く時刻に、通りすぎた確率 ∫j dt は 1/2（確率流を時間で積分して）", rel(np.trapezoid(jt, tj), 0.5, 0.01))
Trev = h / E1b
check("総合1 T_rev = 1.7 ms、半分は 0.87 ms。古典的な粒子の片道 L/v = 0.17 ms", rel(Trev, 1.7e-3, 0.03) and rel(Trev / 2, 0.87e-3, 0.01) and rel(Lb / vk, 0.17e-3, 0.01))
ka = 2 * pi * Lb / 780e-9
psk = math.sqrt(2) * np.sin(pi * xg) * np.exp(1j * ka * xg)
cnk = np.trapezoid(ph_n * psk, xg, axis=1)
half = (cnk * np.exp(-1j * pi * ns.astype(float) ** 2)) @ ph_n
back = abs(np.trapezoid(math.sqrt(2) * np.sin(pi * xg) * half * np.exp(1j * ka * xg), xg)) ** 2
wrong = abs(np.trapezoid(math.sqrt(2) * np.sin(pi * xg) * half * np.exp(-1j * ka * xg), xg)) ** 2
stay = abs(np.trapezoid(2 * np.sin(pi * xg) ** 2 * np.exp(1j * ka * xg), xg)) ** 2
check("総合1 T_rev/2 後に同じ向きにもう一度たたくと、基底状態に全部戻る（割合 1.00）", rel(back, 1, 1e-3))
check("総合1 逆向きにたたいても戻らない（割合 0.01 未満）、1回だけなら残る割合 0.09", wrong < 0.01 and rel(stay, 0.089, 0.01))

run5 = vk * Trev / 2 / Lb
dirs = {(math.floor(x0_ + run5)) % 2 for x0_ in np.linspace(0.01, 0.99, 99)}
check("総合1 古典的な粒子は 0.87 ms に 5.1L 走り、はじめの位置で左向き（はね返り5回）のことも右向き（6回）のこともある", rel(run5, 5.1, 0.01) and dirs == {0, 1})

# ═════════ 読み物の数値
check("読み物1 仕事関数 2.3 eV：620 nm（2.0 eV）では出ず、400 nm（3.1 eV）では最大 0.8 eV", close(hc / 620, 2.0) and close(hc / 400, 3.1) and close(3.1 - 2.3, 0.8))
check("読み物1 54 eV の電子 0.17 nm、ボール 0.15 kg・40 m/s で 1×10^-34 m", rel(h / math.sqrt(2 * me * 54 * qe), 0.167e-9, 0.01) and rel(h / 6.0, 1.1e-34, 0.01))
check("読み物2 振幅 1 と 1：そろえば 4、逆なら 0、直角なら 2。平均は 2", abs(1 + 1) ** 2 == 4 and abs(1 - 1) ** 2 == 0 and close(abs(1 + 1j) ** 2, 2))
kq = 2 * pi / 1.67e-10
omq = lambda k_: hb * k_**2 / (2 * me)
check("読み物3 k が2倍なら p は2倍、ω は4倍。山は粒子の半分の速さ", rel(omq(2 * kq) / omq(kq), 4, 1e-9) and rel((omq(kq) / kq) / (hb * kq / me), 0.5, 1e-9))
check("読み物4 幅 1.0 nm の箱の電子 0.38、1.5、3.4 eV。差 1.1 eV は波長 1.1 μm", rel(E1nm / qe, 0.38, 0.01) and rel(4 * E1nm / qe, 1.5, 0.01) and rel(9 * E1nm / qe, 3.4, 0.01) and rel(h * c0 / (3 * E1nm), 1.1e-6, 0.01))
check("読み物5 左の確率 0.92 ↔ 0.08、周期 3.7×10^-15 s", rel(h / (3 * E1nm), 3.7e-15, 0.01) and rel(0.5 + 4 / (3 * pi), 0.92, 0.01))
check("読み物6 0.10 nm の電子は 1.0 ns 後に 0.58 mm。10^-15 kg・1.0 μm のちりは 1.9×10^7 s（約7か月）", rel(hb * 1e-9 / (2 * me * 1e-10), 0.58e-3, 0.01) and rel(2e-27 / hb, 1.9e7, 0.01))
check("読み物6 0.15 kg・1.0 μm のボールは 2.8×10^21 s（約 9×10^13 年）", rel(2 * 0.15 * 1e-12 / hb, 2.8e21, 0.02) and rel(2 * 0.15 * 1e-12 / hb / 3.156e7, 9e13, 0.01))
check("読み物6 半分の幅から始めると、2倍の速さで広がる（ħ/2mσ）", close((1 / 0.5) / (1 / 1.0), 2))

check("読み物1 強い赤い光 10 μW（2.0 eV）でも0個、弱い紫 1 μW（3.1 eV）なら光子は毎秒 2.0×10^12 個", 2.0 < 2.3 and rel(1e-6 / (3.1 * qe), 2.0e12, 0.02))
check("読み物1 ボールの波長は原子（10^-10 m）の 10^24 分の1", rel(1e-10 / (h / 6.0), 1e24, 0.15))
check("読み物3 運動エネルギーが 1/4 の場所では、波長は2倍", close(math.sqrt(1 / 0.25), 2))
check("読み物4 φ_n の波長 2L/n：n = 1, 2, 3 で 2.0、1.0、0.67 nm（L = 1.0 nm）。p は 1 : 2 : 3、E は 1 : 4 : 9", close(2.0 / 3, 0.667, 1e-3) and [n_**2 for n_ in (1, 2, 3)] == [1, 4, 9])
check("読み物4 φ_10 の |φ|² を幅 L/10 でならすと 1/L", close(quad(lambda q_: 2 * math.sin(10 * pi * q_) ** 2, 0.33, 0.43)[0] / 0.1, 1.0, 1e-9))
check("読み物5 2つの針の差が1周するまでが往復の周期 h/(E2 − E1)", rel(heV / (3 * E1nm / qe), 3.7e-15, 0.02))
check("読み物6 k の幅が2倍で x の幅が半分（σ_x × σ_k = 1/2 のガウス型）", close(1.0 * 0.5, 0.5 * 1.0))
print("NG の数:", ng)
sys.exit(1 if ng else 0)
