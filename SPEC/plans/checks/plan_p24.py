#!/usr/bin/env python3
"""問題集 第24巻「電磁波Ⅱ」と読み物 第24巻の目次案（p24.md・r24.md）の検算。
ねらいに書いた答えの式と数値を、式は SymPy、値は数値（境界条件の連立方程式、数値積分、細かい刻みで追う計算）で確かめる。
使い方: python3 /tmp/plans/checks/plan_p24.py   （全部 OK なら終了コード 0）"""
import math
import sys

import numpy as np
import sympy as sp

ok_all = True
pi = math.pi
c = 3.00e8
mu0 = 4e-7 * pi
eps0 = 8.854e-12
Z0 = 377.0
DEG = 180 / pi


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(a, b, rel=0.01):
    """目次案に丸めて書いた値 b と、計算した値 a が rel の割合で合うか。"""
    return abs(a - b) <= rel * abs(b)


def eq(a, b=0):
    return sp.simplify(a - b) == 0


def simpson(f, a, b, n=2000):
    x = np.linspace(a, b, n + 1)
    y = f(x)
    h = (b - a) / n
    return h / 3 * (y[0] + y[-1] + 4 * y[1:-1:2].sum() + 2 * y[2:-1:2].sum())


def fres_s(n1, n2, t1):
    ct2 = np.sqrt(1 - (n1 * np.sin(t1) / n2) ** 2 + 0j)
    a, b = n1 * np.cos(t1), n2 * ct2
    return (a - b) / (a + b)


def fres_p(n1, n2, t1):
    ct2 = np.sqrt(1 - (n1 * np.sin(t1) / n2) ** 2 + 0j)
    a, b = n2 * np.cos(t1), n1 * ct2
    return (a - b) / (a + b)


def skin(sig, f, mu=mu0):
    return math.sqrt(2 / (mu * sig * 2 * pi * f))


# ══ 基本 ════════════════════════════════════════════════════════════
# 基本1　曲がり方を決めるのは、波の速さ
v = lambda h: math.sqrt(9.8 * h)  # noqa: E731
s60 = math.sin(pi / 3)
s2, s3 = s60 * v(2.5) / v(10), s60 * v(0.4) / v(10)
check("基本1 √(gh)：10 m → 2.5 m → 0.40 m で速さは 1 : 1/2 : 1/5", near(v(2.5) / v(10), 0.5, 1e-9) and near(v(0.4) / v(10), 0.2, 1e-9))
check("基本1 60° → sin = √3/4 = 0.433（25.7°）→ √3/10 = 0.173（10.0°）", near(s2, math.sqrt(3) / 4, 1e-9) and near(s3, math.sqrt(3) / 10, 1e-9) and near(math.asin(s2) * DEG, 25.7, 2e-3) and near(math.asin(s3) * DEG, 10.0, 3e-3))
check("基本1 音の臨界角 sin = 340/1500 = 0.227、13.1°", near(340 / 1500, 0.227, 2e-3) and near(math.asin(340 / 1500) * DEG, 13.1, 2e-3))

# 基本2　屈折率が違っても、反射しない物質
res = []
for er, mr in ((4, 1), (2, 2), (1, 4)):
    n, z = sp.sqrt(er * mr), sp.sqrt(sp.Rational(mr, er))
    r = (z - 1) / (z + 1)
    # 境界条件 E1 + E1' = E2、(E1 − E1')/Z0 = E2/Z を直接解く
    e1p, e2 = sp.symbols("e1p e2")
    so = sp.solve([1 + e1p - e2, (1 - e1p) - e2 / z], [e1p, e2])
    T = so[e2] ** 2 / z
    res.append((n, z, so[e1p], so[e1p] ** 2, T))
    assert eq(so[e1p], r)
check("基本2 (εr, μr) = (4,1),(2,2),(1,4) で n はどれも 2、Z/Z0 = 1/2, 1, 2", [x[0] for x in res] == [2, 2, 2] and [x[1] for x in res] == [sp.Rational(1, 2), 1, 2])
check("基本2 r = −1/3, 0, +1/3、R = 1/9, 0, 1/9、T = 8/9, 1, 8/9", [x[2] for x in res] == [-sp.Rational(1, 3), 0, sp.Rational(1, 3)] and [x[3] for x in res] == [sp.Rational(1, 9), 0, sp.Rational(1, 9)] and [x[4] for x in res] == [sp.Rational(8, 9), 1, sp.Rational(8, 9)])

# 基本3　すれすれの角度で見ると、どんな面も鏡になる
ph, nn = sp.symbols("phi n", positive=True)
th2c = sp.sqrt(1 - sp.cos(ph) ** 2 / nn**2)
rs = (sp.sin(ph) - nn * th2c) / (sp.sin(ph) + nn * th2c)
rp = (nn * sp.sin(ph) - th2c) / (nn * sp.sin(ph) + th2c)
for lab, r, coef in (("Rs ≈ 1 − 4φ/√(n²−1)", rs, 4 / sp.sqrt(nn**2 - 1)), ("Rp ≈ 1 − 4n²φ/√(n²−1)", rp, 4 * nn**2 / sp.sqrt(nn**2 - 1))):
    d = [abs(float((sp.diff(r**2, ph)).subs({ph: 0, nn: q}) + coef.subs(nn, q))) for q in (1.33, 1.5, 2.4)]
    check("基本3 " + lab, max(d) < 1e-9 and abs(float((r).subs({ph: 0, nn: 1.5})) + 1) < 1e-12)
n43 = 4 / 3
q = math.sqrt(n43**2 - 1)
check("基本3 n = 4/3 で √(n²−1) = √7/3 = 0.882", near(q, 0.882, 1e-3) and near(q, math.sqrt(7) / 3, 1e-12))
ap_s, ap_p = 1 - 4 * 0.02 / q, 1 - 4 * n43**2 * 0.02 / q
ex_s, ex_p = abs(fres_s(1, n43, pi / 2 - 0.02)) ** 2, abs(fres_p(1, n43, pi / 2 - 0.02)) ** 2
check(f"基本3 φ = 0.020 rad で 近似 Rs 0.91・Rp 0.84（正確 {ex_s:.3f}, {ex_p:.3f}）", near(ap_s, 0.91, 3e-3) and near(ap_p, 0.84, 3e-3) and near(ex_s, 0.913, 2e-3) and near(ex_p, 0.850, 3e-3))
check("基本3 φ = 0.020 rad は約 1.1°", near(0.02 * DEG, 1.1, 0.05))

# 基本4　ブルースター角の窓
tB = math.atan(1.5)
t2 = math.asin(math.sin(tB) / 1.5)
check("基本4 出る面の入射角 90° − θB は、ガラス → 空気のブルースター角（tan = 1/n）", near(math.tan(t2), 1 / 1.5, 1e-12) and abs(fres_p(1, 1.5, tB)) < 1e-12 and abs(fres_p(1.5, 1, t2)) < 1e-12)
c1, c2 = 1 / sp.sqrt(1 + nn**2), nn / sp.sqrt(1 + nn**2)
rsB = sp.simplify((c1 - nn * c2) / (c1 + nn * c2))
check("基本4 θB で rs = −(n²−1)/(n²+1)、1つの面で Ts = 4n²/(n²+1)²", eq(rsB, -(nn**2 - 1) / (nn**2 + 1)) and eq(1 - rsB**2, 4 * nn**2 / (nn**2 + 1) ** 2))
Ts = (sp.Rational(12, 13)) ** 2
check("基本4 n = 3/2 で Ts = (12/13)² = 144/169、窓1枚で (12/13)⁴ = 0.726", eq((1 - rsB**2).subs(nn, sp.Rational(3, 2)), Ts) and near(float(Ts**2), 0.726, 1e-3) and near(1 - abs(fres_s(1.5, 1, t2)) ** 2, float(Ts), 1e-12))
check("基本4 20 回で (12/13)^80 = e^(−80 × 0.0800) ≈ 1.7×10⁻³", near(math.log(13 / 12), 0.0800, 1e-3) and near((12 / 13) ** 80, 1.7e-3, 0.03))

# 基本5　表面のすぐ近くだけを照らす光
check("基本5 sin θc = 1.33/1.52 = 0.875（61.0°）", near(1.33 / 1.52, 0.875, 1e-9) and near(math.asin(0.875) * DEG, 61.0, 2e-3))
kap = math.sqrt(1.42**2 - 1.33**2)
check("基本5 n1 sin θ1 = 1.42 で κ/k0 = √0.2475 ≈ 0.50、θ1 ≈ 69°", near(1.42**2 - 1.33**2, 0.2475, 1e-9) and near(kap, 0.50, 0.006) and near(math.asin(1.42 / 1.52) * DEG, 69, 5e-3))
ell = 488 / (4 * pi * kap)
check("基本5 強度が 1/e になる深さ 1/(2κ) ≈ 78 nm（λ0 = 488 nm）、明るさ 1/10 は約 180 nm", near(ell, 78, 5e-3) and near(ell * math.log(10), 180, 3e-3))
check("基本5 境目にそって山が進む速さ c/1.42 は、水の中の光 c/1.33 より遅い", 1 / 1.42 < 1 / 1.33)

# 基本6　100分の1の光が、明るさを2割変える
check("基本6 I2 = I1/100 で最大 1.21 I1、最小 0.81 I1（ただ足すと 1.01 I1）", near((1 + 0.1) ** 2, 1.21, 1e-9) and near((1 - 0.1) ** 2, 0.81, 1e-9))
V = lambda q: 2 * math.sqrt(q) / (1 + q)  # noqa: E731
check("基本6 はっきりさ V = 2√q/(1+q)：q = 1/100 で 0.198、1/9 で 0.6、1 で 1", near(V(0.01), 0.198, 1e-3) and near(V(1 / 9), 0.6, 1e-9) and V(1) == 1)
check("基本6 明るさの比 4 : 1 なら (√I1+√I2)/(√I1−√I2) = 2 → I2/I1 = 1/9", near(((1 + 1 / 3) / (1 - 1 / 3)) ** 2, 4, 1e-9))

# 基本7　髪の毛の影で、太さを測る
a_h = 650e-9 * 2.0 / 1.6e-2
check("基本7 a = λL/Δy = 650 nm × 2.0 m / 16 mm ≈ 81 μm、a²/λ ≈ 1.0 cm ≪ 2.0 m", near(a_h, 81e-6, 5e-3) and near(a_h**2 / 650e-9, 1.0e-2, 0.03))
# 広い開口 − 帯 のフーリエ変換 = 開口の変換 − スリットの変換
kx, w_, a_ = 3.7, 40.0, 1.3
lhs = simpson(lambda x: np.cos(kx * x), -w_ / 2, -a_ / 2, 20000) + simpson(lambda x: np.cos(kx * x), a_ / 2, w_ / 2, 20000)
check("基本7 帯でさえぎった変換 = 全体の変換 − 幅 a のスリットの変換", near(lhs, 2 * math.sin(kx * w_ / 2) / kx - 2 * math.sin(kx * a_ / 2) / kx, 1e-6))

# 基本8　斜めに当てた回折格子
sins = [0.5 + 0.4 * m for m in range(-5, 5) if abs(0.5 + 0.4 * m) < 1]
check("基本8 sinθ0 = 0.5、λ/d = 0.4 で線は m = 1,0,−1,−2,−3 の5本、sinθ = 0.9, 0.5, 0.1, −0.3, −0.7", np.allclose(sorted(sins, reverse=True), [0.9, 0.5, 0.1, -0.3, -0.7]))
check("基本8 角は 64.2°, 30.0°, 5.7°, −17.5°, −44.4°", np.allclose([math.asin(x) * DEG for x in (0.9, 0.5, 0.1, -0.3, -0.7)], [64.2, 30.0, 5.7, -17.5, -44.4], atol=0.06))
Ng, d_, lam = 12, 1.0, 0.4
f = lambda s: abs(sum(np.exp(2j * pi / lam * j * d_ * (0.5 - s)) for j in range(Ng)))  # noqa: E731
check("基本8 斜めの入射で N 本の和が N になるのは d(sinθ − sinθ0) = mλ の向き", all(near(f(s), Ng, 1e-9) for s in (0.9, 0.5, 0.1, -0.3, -0.7)) and f(0.4) < Ng)
check("基本8 d < λ/2 なら |mλ/d| > 2 ≧ |sinθ − sinθ0| で m = 0 だけ", 1 / 0.499 > 2)

# 基本9　厚さ δ の層と同じ抵抗
z, dl, J0, sg, om = sp.symbols("z delta J_0 sigma omega", positive=True)
K = sp.integrate(J0 * sp.exp(-(1 - sp.I) * z / dl), (z, 0, sp.oo))
check("基本9 K = J0δ/(1−i)、|K| = J0δ/√2、位相は π/4 遅れ（因子 e^{iπ/4}）", eq(sp.expand_complex(K - J0 * dl / (1 - sp.I))) and eq(sp.expand_complex(K * sp.conjugate(K)), (J0 * dl) ** 2 / 2) and abs(complex(sp.N((K / (J0 * dl / sp.sqrt(2)) - sp.exp(sp.I * sp.pi / 4)).subs({J0: 1.7, dl: 0.3})))) < 1e-12)
P = sp.integrate(J0**2 * sp.exp(-2 * z / dl) / (2 * sg), (z, 0, sp.oo))
check("基本9 1 m² の熱 = J0²δ/(4σ) = |K|²/(2σδ)", eq(P, J0**2 * dl / (4 * sg)) and eq(P, (J0 * dl / sp.sqrt(2)) ** 2 / (2 * sg * dl)))
mu = sp.symbols("mu", positive=True)
check("基本9 Re Z = μωδ/2 = 1/(σδ)", eq((mu * om * dl / 2).subs(dl, sp.sqrt(2 / (mu * sg * om))), (1 / (sg * dl)).subs(dl, sp.sqrt(2 / (mu * sg * om)))))
d1M = skin(6.0e7, 1e6)
check("基本9 1 MHz の銅 δ ≈ 65 μm、直径 2.0 mm の線の抵抗は a/(2δ) ≈ 7.7 倍", near(d1M, 65e-6, 5e-3) and near(1.0e-3 / (2 * d1M), 7.7, 6e-3))

# 基本10　風は通し、電波は止める窓
check("基本10 e^(−πL/a) = 10⁻⁴ → L/a = ln10⁴/π = 2.93", near(math.log(1e4) / pi, 2.93, 2e-3))
fc = c / (2 * 5.0e-3)
check("基本10 a = 5.0 mm で fc = 30 GHz、2.45 GHz の κ は π/a の 0.997 倍", near(fc, 30e9, 1e-9) and near(math.sqrt(1 - (2.45e9 / fc) ** 2), 0.997, 5e-4))
check("基本10 長さ 10 cm のすき間の遮断振動数は 1.5 GHz < 2.45 GHz", near(c / (2 * 0.10), 1.5e9, 1e-9))

# ══ 標準 ════════════════════════════════════════════════════════════
# 標準1　熱い道路の逃げ水
ne, dn = 1.000270, 3.2e-5
phm = math.acos((ne - dn) / ne)
check("標準1 cosφm = n_r/n_e → φm ≈ √(2Δn) = 8.0×10⁻³ rad（約 0.46°）", near(phm, 8.0e-3, 1e-3) and near(phm * DEG, 0.46, 5e-3))
check("標準1 目の高さ 1.2 m で 1.2/φm ≈ 150 m", near(1.2 / math.tan(phm), 150, 2e-3))
check("標準1 目の高さ 2.4 m なら 300 m、Δn が 1/4（夕方）なら 300 m", near(2.4 / phm, 300, 2e-3) and near(1.2 / math.sqrt(2 * dn / 4), 300, 2e-3))

# 標準2　重ねたガラス板
R, Ta, Tb, NN = sp.symbols("R T_a T_b N", positive=True)
j = sp.symbols("j", integer=True, nonnegative=True)
T1 = (1 - R) ** 2 / (1 - R**2)
check("標準2 1枚で T = (1−R)/(1+R)、R = 1/25 なら 12/13（反射は 1/13 = 7.7%）", eq(T1, (1 - R) / (1 + R)) and T1.subs(R, sp.Rational(1, 25)) == sp.Rational(12, 13))
Tab = Ta * Tb / (1 - (1 - Ta) * (1 - Tb))
check("標準2 1/T − 1 は足し算になる", eq((1 / Tab - 1) - ((1 / Ta - 1) + (1 / Tb - 1))))
Tn = 1.0
hist = {}
for i in range(1, 25):  # 面を1つずつ重ねて数値で確かめる
    face = 24 / 25
    Tn = Tn * face / (1 - (1 - Tn) * (1 - face)) if i > 1 else face
    hist[i] = Tn
check("標準2 N 枚で T = 12/(12+N)、N = 12 でちょうど半分", all(near(hist[2 * k], 12 / (12 + k), 1e-12) for k in range(1, 13)) and near(hist[24], 0.5, 1e-12))
check("標準2 0.96^(2N) とした誤りの値は N = 12 で 0.375、N = 120 では 5.6×10⁻⁵（正しくは 1/11）", near(0.96**24, 0.375, 2e-3) and near(0.96**240, 5.6e-5, 0.01) and near(12 / 132, 1 / 11, 1e-12))


# 標準3　厚さ4分の1波長の膜
def nin_layers(layers, ns, lam=1.0):
    """真空から垂直に当たる光。layers = [(n, d), …]（光が来る側から）。E/H の比を後ろから運んで求めた見かけの屈折率。"""
    y = complex(ns)
    for n, d in reversed(layers):
        ph_ = 2 * pi * n * d / lam
        y = (y * math.cos(ph_) - 1j * n * math.sin(ph_)) / (math.cos(ph_) - 1j * y / n * math.sin(ph_))
    return y


Rof = lambda y: abs((1 - y) / (1 + y)) ** 2  # noqa: E731
qw = lambda n: (n, 1 / (4 * n))  # noqa: E731
check("標準3 4分の1波長の膜で Z_in = Z²/Zs（n_in = n²/ns）", abs(nin_layers([qw(1.38)], 1.52) - 1.38**2 / 1.52) < 1e-12)
check("標準3 n = √1.52 = 1.23 で R = 0、n = 1.38 で R = 0.0126", near(math.sqrt(1.52), 1.23, 3e-3) and Rof(nin_layers([qw(math.sqrt(1.52))], 1.52)) < 1e-20 and near(Rof(nin_layers([qw(1.38)], 1.52)), 0.0126, 4e-3))
stack = lambda N: [qw(2.30), qw(1.38)] * N  # noqa: E731
check("標準3 (2.30/1.38)² = 25/9、N 組で n_in = 1.52 (25/9)^N", near((2.30 / 1.38) ** 2, 25 / 9, 1e-12) and all(abs(nin_layers(stack(N), 1.52) / (1.52 * (25 / 9) ** N) - 1) < 1e-9 for N in range(1, 9)))
check("標準3 7組で R = 99.8%、8組で 99.93% → 99.9% をこえるのは8組から", near(Rof(nin_layers(stack(7), 1.52)), 0.998, 2e-4) and near(Rof(nin_layers(stack(8), 1.52)), 0.9993, 1e-4) and Rof(nin_layers(stack(7), 1.52)) < 0.999 < Rof(nin_layers(stack(8), 1.52)))
check("標準3 log₁₀(25/9) = 0.444、4/n_in ≦ 10⁻³ → N ≧ 7.7", near(math.log10(25 / 9), 0.444, 1e-3) and near(math.log(4000 / 1.52) / math.log(25 / 9), 7.7, 3e-3))

# 標準4　偏光板で縞を消し、また出す
D = sp.symbols("D", real=True)
Ex, Ey = sp.Integer(1), sp.exp(sp.I * D)
tot = sp.simplify(sp.Abs(Ex) ** 2 + sp.Abs(Ey) ** 2)
plus = sp.simplify(sp.expand_complex((Ex + Ey) / sp.sqrt(2) * sp.conjugate((Ex + Ey) / sp.sqrt(2))))
minus = sp.simplify(sp.expand_complex((Ex - Ey) / sp.sqrt(2) * sp.conjugate((Ex - Ey) / sp.sqrt(2))))
check("標準4 そのままでは 2I0 で一様、+45° の板のあとは I0(1+cosΔφ)、−45° は I0(1−cosΔφ)、和は 2I0", tot == 2 and eq(plus, 1 + sp.cos(D)) and eq(minus, 1 - sp.cos(D)) and eq(plus + minus, 2))
rng = np.random.default_rng(24)
chi_ = rng.uniform(0, 2 * pi, 200000)
avg = [np.mean(1 + np.cos(dd + chi_)) for dd in (0, pi / 2, pi)]
check("標準4 x と y の位相の差がでたらめ（自然光）なら、45° の板のあとも I0 で一様", max(abs(np.array(avg) - 1)) < 0.01)

# 標準5　2本の黄色い線と、消えてまた現れる縞
l1, l2 = 589.0e-9, 589.6e-9
x1 = l1 * l2 / (2 * (l2 - l1))
check("標準5 縞が最初に消える道のりの差 λ1λ2/(2Δλ) = 0.289 mm、もどるのは 0.579 mm", near(x1, 0.289e-3, 3e-3) and near(2 * x1, 0.579e-3, 1e-3))
kk1, kk2 = 2 * pi / l1, 2 * pi / l2
X = np.linspace(0, 1e-3, 1001)
check("標準5 4I0 [1 + cos(k̄x) cos(Δk x/2)] と、2つの縞の和が一致", np.allclose(2 * (1 + np.cos(kk1 * X)) + 2 * (1 + np.cos(kk2 * X)), 4 * (1 + np.cos((kk1 + kk2) / 2 * X) * np.cos((kk1 - kk2) / 2 * X)), atol=1e-6))
check("標準5 もどるまでの縞の数 λ/Δλ ≈ 982、回折格子に要る mN と同じ", near(2 * x1 / 589.3e-9, 982, 2e-3) and near(589.3 / 0.6, 982, 1e-3))

# 標準6　ラッパの口から広がる電波
u = sp.symbols("u", real=True)
aa, kxs = sp.symbols("a k_x", positive=True)
A1 = lambda uu: (2 / pi) * np.cos(uu) / (1 - (2 * uu / pi) ** 2)  # noqa: E731  a = 1、uu = kx a/2
vals = [abs(simpson(lambda x, kk=kk: np.cos(pi * x) * np.cos(kk * x), -0.5, 0.5) - A1(kk / 2)) for kk in (0.0, 1.7, 5.0, 11.0, 4 * pi)]
check("標準6 cos(πx/a) の変換 = (2a/π) cos u/(1 − (2u/π)²)、u = πa sinθ/λ", max(vals) < 1e-9)
check("標準6 u = π/2 の値は 0 ではなく a/2（極限 π/4 × 2a/π）", eq(sp.limit(sp.cos(u) / (1 - (2 * u / sp.pi) ** 2), u, sp.pi / 2), sp.pi / 4))
check("標準6 最初に暗いのは u = 3π/2（a sinθ = 3λ/2）", abs(A1(1.5 * pi)) < 1e-12 and all(abs(A1(x)) > 1e-3 for x in np.linspace(0.01, 1.45 * pi, 300)))
check("標準6 a sinθ = 2λ で強度は中央の (1/15)² = 0.44%", near((A1(2 * pi) / A1(0)) ** 2, 1 / 225, 1e-9) and near(1 / 225, 0.0044, 0.02))
uu = np.linspace(1.5 * pi, 2.5 * pi, 20001)
check("標準6 2番目の山は 0.50%（一様なスリットは 4.7%）", near(((A1(uu) / A1(0)) ** 2).max(), 0.0050, 0.01) and near((np.sin(uu * 2 / 3) / (uu * 2 / 3)).__abs__().max() ** 2, 0.047, 0.03))
check("標準6 一様なスリットで a sinθ = 3λ/2 の強度は (2/3π)² = 4.5%", near((2 / (3 * pi)) ** 2, 0.045, 2e-3))
check("標準6 a = 30 cm、λ = 3.0 cm で最初に暗い角 8.6°（一様なら 5.7°）、a²/λ = 3.0 m", near(math.asin(0.15) * DEG, 8.6, 5e-3) and near(math.asin(0.10) * DEG, 5.7, 7e-3) and near(0.3**2 / 0.03, 3.0, 1e-9))

# 標準7　1本おきに細工をした格子
M = 6
S2 = lambda phi, chi: abs(sum(np.exp(-1j * jj * phi) * (np.exp(1j * chi) if jj % 2 else 1) for jj in range(2 * M))) ** 2  # noqa: E731
F2 = lambda phi, chi: 4 * np.cos((phi - chi) / 2) ** 2 * (np.sin(M * phi) / np.sin(phi)) ** 2  # noqa: E731
check("標準7 |S|² = 4cos²((φ−χ)/2) sin²(Mφ)/sin²φ（N = 2M）", all(near(S2(p, x), F2(p, x), 1e-9) for p in (0.3, 1.1, 2.0, 4.4) for x in (0.0, 0.7, 2.5)))
check("標準7 φ = 2πm の線は N²cos²(χ/2)、φ = (2m+1)π の線は N²sin²(χ/2)、和は N²", all(near(S2(2 * pi, x), (2 * M) ** 2 * math.cos(x / 2) ** 2, 1e-9) and near(S2(pi, x), (2 * M) ** 2 * math.sin(x / 2) ** 2, 1e-9) for x in (0.4, pi / 2, 2.2)))
S1 = lambda phi: abs(sum(np.exp(-1j * jj * phi) for jj in range(0, 2 * M, 2))) ** 2  # noqa: E731
check("標準7 1本おきにふさぐと、どちらの線も N²/4", near(S1(2 * pi), M**2, 1e-9) and near(S1(pi), M**2, 1e-9))
check("標準7 χ = π にする膜（n = 1.5、λ0 = 600 nm）の厚さ λ0/(2(n−1)) = 600 nm", near(600 / (2 * 0.5), 600, 1e-12))

# 標準8　地面の温度と、銅の中の磁場
D_, w_s, zz, tt = sp.symbols("D_ omega_ z_ t_", positive=True)
el = sp.sqrt(2 * D_ / w_s)
sol = sp.exp(-zz / el) * sp.cos(zz / el - w_s * tt)
check("標準8 e^(−z/ℓ) cos(z/ℓ − ωt)、ℓ = √(2D/ω) は拡散方程式の解", eq(sp.diff(sol, tt), D_ * sp.diff(sol, zz, 2)))
check("標準8 D = 1/(μσ) とおくと ℓ は表皮の深さ √(2/(μσω))", eq(el.subs(D_, 1 / (mu * sg)), sp.sqrt(2 / (mu * sg * w_s))))
Dg = 5.0e-7
ly, ld = math.sqrt(2 * Dg / (2 * pi / 3.156e7)), math.sqrt(2 * Dg / (2 * pi / 86400))
check("標準8 地面 D = 5.0×10⁻⁷：1年の波で ℓ = 2.2 m、1日の波で 0.12 m", near(ly, 2.2, 0.02) and near(ld, 0.12, 0.025))
check("標準8 季節が逆になる深さ πℓ ≈ 7.0 m、振幅は e^(−π) = 4.3%", near(pi * ly, 7.0, 7e-3) and near(math.exp(-pi), 0.043, 6e-3))
Dcu = 1 / (mu0 * 6.0e7)
check("標準8 銅の 1/(μ0σ) ≈ 1.3×10⁻² m²/s、厚さ 1.0 cm の板に磁場が入る時間 L²/D ≈ 7.5 ms", near(Dcu, 1.3e-2, 0.025) and near(1e-4 / Dcu, 7.5e-3, 6e-3))
check("標準8 地面 1.0 m では L²/D = 2.0×10⁶ s（約23日）", near(1 / Dg, 2.0e6, 1e-9) and near(1 / Dg / 86400, 23, 7e-3))

# 標準9　導波管の中の栓
er = 2.08
k1, k2 = math.sqrt(1 - 0.64), math.sqrt(er - 0.64)
r9 = (k1 - k2) / (k1 + k2)
n9 = math.sqrt(er)
check("標準9 π/a = 0.8 k0、εr = 2.08 で kz1 = 0.6 k0、kz2 = 1.2 k0、r = −1/3、R = 1/9", near(k1, 0.6, 1e-9) and near(k2, 1.2, 1e-9) and near(r9, -1 / 3, 1e-9))
check("標準9 フレネルの rs（sinθ1 = 0.8、空気 → n = √2.08 = 1.44）と一致。垂直なら R = 0.033", abs(fres_s(1, n9, math.asin(0.8)) - r9) < 1e-12 and near(n9, 1.44, 2e-3) and near(((1 - n9) / (1 + n9)) ** 2, 0.033, 0.01))
a9 = 2.0e-2
fc0, fcd = c / (2 * a9), c / (2 * a9) / n9
check("標準9 a = 2.0 cm：空の管の遮断 7.5 GHz、詰めた管 5.2 GHz、0.8 k0 = π/a は 9.4 GHz", near(fc0, 7.5e9, 1e-9) and near(fcd, 5.2e9, 1e-3) and near(fc0 / 0.8, 9.4e9, 4e-3))
k0 = 2 * pi * 6.0e9 / c
kap9 = math.sqrt((pi / a9) ** 2 - k0**2)
kzd = math.sqrt(er * k0**2 - (pi / a9) ** 2)
sin9 = (pi / a9) / (n9 * k0)
check("標準9 6.0 GHz：空の側で κ = 0.6π/a、1/κ = 1.1 cm、|r| = 1、入射角は臨界角より大きい", near(kap9, 0.6 * pi / a9, 1e-9) and near(1 / kap9, 1.06e-2, 5e-3) and abs(abs((kzd - 1j * kap9) / (kzd + 1j * kap9)) - 1) < 1e-12 and 1 > sin9 > 1 / n9)
check("標準9 空の管で k0 < π/a ⇔ 詰めた側で sinθ > 1/n（k0 を動かして確かめ）", all(((k < pi / a9) == ((pi / a9) / (n9 * k) > 1 / n9)) for k in np.linspace(110, 200, 91)))

# 標準10　エネルギーは、本当に群速度で進むか
a, b, kz, E0, m0, e0, w = sp.symbols("a b k_z E_0 mu_0 epsilon_0 omega", positive=True)
xs = sp.symbols("x", real=True)
Ey_ = E0 * sp.sin(sp.pi * xs / a)
Bx_, Bz_ = -kz / w * E0 * sp.sin(sp.pi * xs / a), sp.pi / (w * a) * E0 * sp.cos(sp.pi * xs / a)
We = b * sp.integrate(e0 * Ey_**2 / 4, (xs, 0, a))
Wm = b * sp.integrate((Bx_**2 + Bz_**2) / (4 * m0), (xs, 0, a))
disp = {w: sp.sqrt((kz**2 + (sp.pi / a) ** 2) / (m0 * e0))}
Pz = b * sp.integrate(-Ey_ * Bx_ / (2 * m0), (xs, 0, a))
check("標準10 1 m あたりの電場と磁場のエネルギーは等しく ε0E0²ab/8、合わせて ε0E0²ab/4", eq(We, e0 * E0**2 * a * b / 8) and eq(Wm.subs(disp), We))
check("標準10 P = kz E0² ab/(4μ0ω)、P/W = c²kz/ω = vg", eq(Pz, kz * E0**2 * a * b / (4 * m0 * w)) and eq(Pz / (2 * We), kz / (m0 * e0 * w)))
E10 = math.sqrt(4 * Z0 * 1.0e3 / (0.6 * 2.0e-2 * 1.0e-2))
check("標準10 cosθ = 0.6、a×b = 2.0×1.0 cm、P = 1.0 kW で E0 ≈ 1.1×10⁵ V/m（3×10⁶ V/m の約27分の1）", near(E10, 1.1e5, 0.025) and near(3e6 / E10, 27, 0.02))

# ══ 発展 ════════════════════════════════════════════════════════════
# 発展1　遠まわりしても遅れない光
n0, L = 1.50, 1.0e3
al = 8.0e3


def trace(ph0, zmax, steps=40000):
    """光の道を、細かい層ごとのスネルの法則（n cosφ = 一定）を微分方程式にした d²x/dz² = (1/2C²) d(n²)/dx で追い、時間も足す。"""
    C = n0 * math.cos(ph0)
    h = zmax / steps
    x, p, T = 0.0, math.tan(ph0), 0.0
    g = lambda x: -(n0**2) * al**2 * x / C**2  # noqa: E731
    xs_ = [x]
    for _ in range(steps):
        xm = x + h / 2 * p
        T += h * n0**2 * (1 - (al * xm) ** 2) / (C * c)
        k1p, k1x = g(x), p
        k2p, k2x = g(x + h / 2 * k1x), p + h / 2 * k1p
        k3p, k3x = g(x + h / 2 * k2x), p + h / 2 * k2p
        k4p, k4x = g(x + h * k3x), p + h * k3p
        x += h / 6 * (k1x + 2 * k2x + 2 * k3x + k4x)
        p += h / 6 * (k1p + 2 * k2p + 2 * k3p + k4p)
        xs_.append(x)
    return np.array(xs_), T


ph0 = 0.20
per = 2 * pi * math.cos(ph0) / al
xs1, T1n = trace(ph0, per)
zz1 = np.linspace(0, per, len(xs1))
check("発展1 光の道 x = (sinφ0/α) sin(αz/cosφ0)（層ごとに追った道と一致）", np.max(abs(xs1 - math.sin(ph0) / al * np.sin(al * zz1 / math.cos(ph0)))) < 1e-9)
g_avg = (1 + math.cos(ph0) ** 2) / (2 * math.cos(ph0))
check("発展1 1周期の時間 = (n0/c)(1+cos²φ0)/(2cosφ0) × 進んだ距離", near(T1n, n0 / c * g_avg * per, 1e-6))
pp = sp.symbols("p", positive=True)
check("発展1 遅れの割合：一様な芯 φ²/2、なめらかな芯 φ⁴/8", eq(sp.series(1 / sp.cos(pp) - 1, pp, 0, 4).removeO(), pp**2 / 2) and eq(sp.series((1 + sp.cos(pp) ** 2) / (2 * sp.cos(pp)) - 1, pp, 0, 6).removeO(), pp**4 / 8))
base = n0 * L / c
check("発展1 1.0 km で 5.0 μs、φ = 0.20 rad の遅れは 0.10 μs と 1.0 ns（100倍の差）", near(base, 5.0e-6, 1e-9) and near(base * (1 / math.cos(ph0) - 1), 0.10e-6, 0.02) and near(base * (g_avg - 1), 1.0e-9, 0.02))
check("発展1 一様な芯で φ ≦ 0.20 になる外側の屈折率 1.50 cos 0.20 ≈ 1.47", near(1.5 * math.cos(0.2), 1.47, 1e-3))
check("発展1 α = 8.0×10³ /m、φ0 = 0.20 で外れの最大 25 μm、軸を横切る間隔 π cosφ0/α ≈ 0.38 mm（φ0 → 0 で 0.39 mm）", near(math.sin(ph0) / al, 25e-6, 0.01) and near(per / 2, 0.38e-3, 0.015) and near(pi / al, 0.39e-3, 0.01))

# 発展2　縞が消える間隔から、星の大きさを測る
lam5 = 550e-9


def clear(B, betas, d, lam=lam5):
    """光源の各点が独立に作る縞を足し、最大と最小から縞のはっきりさを求める。"""
    kd = 2 * pi * d / lam
    ths = np.linspace(0, lam / d, 721)
    I = np.array([np.sum(B * (1 + np.cos(kd * (t - betas)))) for t in ths])
    return (I.max() - I.min()) / (I.max() + I.min())


alp = 2.0e-7
bet = np.linspace(-alp / 2, alp / 2, 4001)
bet = (bet[1:] + bet[:-1]) / 2
okd, oks = True, True
for d in (0.5, 1.0, 1.7, 3.3):
    okd &= abs(clear(np.array([1.0, 1.0]), np.array([-alp / 2, alp / 2]), d) - abs(math.cos(pi * d * alp / lam5))) < 1e-4
    q5 = pi * d * alp / lam5
    oks &= abs(clear(np.ones_like(bet), bet, d) - abs(math.sin(q5) / q5)) < 1e-4
check("発展2 同じ明るさの2つの星で V = |cos(πdα/λ)|、最初に消えるのは d = λ/(2α)", okd and abs(math.cos(pi * (lam5 / (2 * alp)) * alp / lam5)) < 1e-12)
check("発展2 幅 α の一様な帯で V = |sin(πdα/λ)/(πdα/λ)|、最初に消えるのは d = λ/α", oks)
Bas = np.array([1.0, 0.3, 2.0, 0.5])
bas = np.array([-1.0e-7, -0.2e-7, 0.3e-7, 1.4e-7])
kd = 2 * pi * 1.3 / lam5
check("発展2 どんな分布でも V = |∫B e^(−ikdβ)dβ| / ∫B dβ（左右が違う例）", abs(clear(Bas, bas, 1.3) - abs(np.sum(Bas * np.exp(-1j * kd * bas))) / Bas.sum()) < 1e-4)
# 円い一様な星：円を細い帯に分けた B(β) ∝ √((α/2)² − β²)
Bd = np.sqrt((alp / 2) ** 2 - bet**2)
Vd = lambda d: abs(np.sum(Bd * np.cos(2 * pi * d * bet / lam5))) / Bd.sum()  # noqa: E731
check("発展2 円い星では d = 1.22 λ/α で最初に消える", Vd(1.22 * lam5 / alp) < 2e-3 and Vd(1.0 * lam5 / alp) > 0.1)
al_star = 1.22 * lam5 / 3.0
check("発展2 λ = 550 nm、d = 3.0 m で α = 2.2×10⁻⁷ rad（約 0.046 秒）", near(al_star, 2.2e-7, 0.02) and near(al_star * DEG * 3600, 0.046, 5e-3))
check("発展2 距離 5.0×10¹⁸ m なら直径 1.1×10¹² m、太陽（1.4×10⁹ m）の約 800 倍", near(al_star * 5.0e18, 1.1e12, 0.02) and near(al_star * 5.0e18 / 1.4e9, 800, 5e-3))
check("発展2 実験室：d = 0.25 mm、S0 までの距離 0.50 m で、縞が消える S0 の幅 λℓ/d = 1.1 mm", near(lam5 * 0.50 / 0.25e-3, 1.1e-3, 1e-9))


# 発展3　両側から照らして、すき間を通りぬける光を求める
def gap(n, t1, d):
    """E と dE/dz がつながる条件を4元連立で直接解いて (r, t, P, Q) を返す（長さは λ0 = 1）。"""
    k0 = 2 * pi
    q_, ka = k0 * n * math.cos(t1), k0 * math.sqrt((n * math.sin(t1)) ** 2 - 1)
    A = np.array([
        [-1, 1, 1, 0],
        [1j * q_, -ka, ka, 0],
        [0, math.exp(-ka * d), math.exp(ka * d), -1],
        [0, -ka * math.exp(-ka * d), ka * math.exp(ka * d), -1j * q_],
    ], dtype=complex)
    r, P_, Q_, t_ = np.linalg.solve(A, np.array([1, 1j * q_, 0, 0], dtype=complex))
    return r, t_, P_, Q_, q_, ka


good1 = good2 = good3 = True
for d in (0.05, 0.256, 0.6, 1.0):
    r, t_, P_, Q_, q_, ka = gap(1.5, pi / 4, d)
    re_ = (1 - 1j * ka / q_ * math.tanh(ka * d / 2)) / (1 + 1j * ka / q_ * math.tanh(ka * d / 2))
    ro_ = (1 - 1j * ka / q_ / math.tanh(ka * d / 2)) / (1 + 1j * ka / q_ / math.tanh(ka * d / 2))
    good1 &= abs(abs(re_) - 1) < 1e-12 and abs(abs(ro_) - 1) < 1e-12 and abs(r - (re_ + ro_) / 2) < 1e-10 and abs(t_ - (re_ - ro_) / 2) < 1e-10
    good2 &= abs(abs(t_) ** 2 - 1 / (1 + 25 / 9 * math.sinh(ka * d) ** 2)) < 1e-10 and abs(abs(r) ** 2 + abs(t_) ** 2 - 1) < 1e-10
    # 時間平均の流れ：(κ/μ0ω) Im(P̄Q) が、透過波の q|t|²/(2μ0ω) と等しい
    good3 &= abs(ka * (P_.conjugate() * Q_).imag - q_ * abs(t_) ** 2 / 2) < 1e-10
check("発展3 同じ向き・逆向きの2つの光で r± = (1 − iκg/q)/(1 + iκg/q)（g = tanh(κd/2), coth(κd/2)）、r = (r₊+r₋)/2、t = (r₊−r₋)/2", good1)
check("発展3 T = 1/(1 + ((q²+κ²)/(2qκ))² sinh²κd)、n = 1.5・45° で係数は 25/9、R + T = 1", good2 and near((1.125 + 0.125) ** 2 / (4 * 1.125 * 0.125), 25 / 9, 1e-12))
check("発展3 すき間の中の流れ (κ/μ0ω) Im(P̄Q) は z によらず、透過波の流れと等しい", good3)
kl = 2 * pi * math.sqrt(0.125)
check("発展3 T = 1/2 は sinhκd = 3/5、κd = 0.569、d = 0.256 λ0（600 nm で約 150 nm）", near(math.asinh(0.6), 0.569, 1e-3) and near(math.asinh(0.6) / kl, 0.256, 2e-3) and near(600 * math.asinh(0.6) / kl, 154, 3e-3))
Tl = 1 / (1 + 25 / 9 * math.sinh(kl) ** 2)
check("発展3 d = λ0 で T = 0.017、広いすき間の近似 (36/25)e^(−2κd) も 0.017", near(Tl, 0.017, 0.01) and near(36 / 25 * math.exp(-2 * kl), 0.017, 0.01))
xx = sp.symbols("x", positive=True)
check("発展3 coth x − tanh x = 2/sinh 2x", eq((sp.coth(xx) - sp.tanh(xx) - 2 / sp.sinh(2 * xx)).rewrite(sp.exp)))

# 発展4　電波を残らず吸収する壁
g, y = sp.symbols("g y", positive=True)
r4, t4 = -g / (2 + g), 2 / (2 + g)
A4 = sp.simplify(1 - r4**2 - t4**2)
check("発展4 薄い膜だけ：r = −g/(2+g)、t = 2/(2+g)、吸収 4g/(2+g)²、最大は g = 2 で 1/2", eq(1 + r4, t4) and eq((1 - r4) - t4 - g * t4) and eq(A4, 4 * g / (2 + g) ** 2) and sp.solve(sp.diff(A4, g), g) == [2] and A4.subs(g, 2) == sp.Rational(1, 2))


def slab(sig, s, f, n_steps=None):
    """厚さ s、伝導度 σ の膜に垂直に当たる波を、膜の中の2つの波まで入れて正確に解いた透過の振幅の比。"""
    w = 2 * pi * f
    k0_ = w / c
    kc = np.sqrt(k0_**2 * (1 + 1j * sig / (eps0 * w)))
    A = np.array([[-1, 1, 1, 0], [k0_, kc, -kc, 0], [0, np.exp(1j * kc * s), np.exp(-1j * kc * s), -1], [0, kc * np.exp(1j * kc * s), -kc * np.exp(-1j * kc * s), -k0_]], dtype=complex)
    return np.linalg.solve(A, np.array([1, k0_, 0, 0], dtype=complex))


gcu = Z0 * 6.0e7 * 0.10e-6
tex = abs(slab(6.0e7, 0.10e-6, 10e9)[3])
check(f"発展4 厚さ 0.10 μm の銅（δ = 0.65 μm）でも g ≈ 2.3×10³、t ≈ 8.8×10⁻⁴（正確に解くと {tex:.2e}）、強度で約 8×10⁻⁷", near(skin(6.0e7, 1e10), 0.65e-6, 5e-3) and near(gcu, 2.3e3, 0.02) and near(2 / (2 + gcu), 8.8e-4, 5e-3) and near(tex, 8.8e-4, 0.01) and near((2 / (2 + gcu)) ** 2, 8e-7, 0.03))
check("発展4 e^(−s/δ) = 0.86 とみるのは誤り", near(math.exp(-0.10 / 0.65), 0.86, 5e-3))


def wall(gv, kD):
    """膜（g）と、うしろの完全導体の鏡：境界条件を直接解く。膜の前 1 + r e、うしろは C sin(k(D − z))。"""
    # E：1 + r = C sin kD、H（Z0 倍）：(1 − r) − H₊ = g(1 + r)、H₊ = i C cos kD
    M_ = np.array([[1, -math.sin(kD)], [-1 - gv, -1j * math.cos(kD)]], dtype=complex)
    r, C = np.linalg.solve(M_, np.array([-1, gv - 1], dtype=complex))
    return r


ok4 = all(abs(wall(gv, kd_) - (1 - gv - 1j / math.tan(kd_)) / (1 + gv + 1j / math.tan(kd_))) < 1e-12 for gv in (0.3, 1.0, 2.5) for kd_ in (0.4, 1.2, 2.0))
check("発展4 鏡つき：r = (1 − g − i cot kD)/(1 + g + i cot kD)、0 になるのは g = 1、kD = π/2, 3π/2, …", ok4 and abs(wall(1.0, pi / 2)) < 1e-12)
check("発展4 10 GHz で D = 7.5 mm、σ = 1.0×10⁴ S/m なら膜の厚さ 0.27 μm（δ = 50 μm よりずっと薄い、σ/(ε0ω) ≈ 1.8×10⁴）", near(c / 10e9 / 4, 7.5e-3, 1e-9) and near(1 / (Z0 * 1e4), 0.27e-6, 0.02) and near(skin(1e4, 1e10), 50e-6, 0.01) and near(1e4 / (eps0 * 2 * pi * 1e10), 1.8e4, 0.01))
cot2 = 1 / math.tan(0.6 * pi) ** 2
check("発展4 12 GHz では R = cot²kD/(4 + cot²kD) = 0.026（cot 108° = −0.325）", near(abs(wall(1.0, 0.6 * pi)) ** 2, 0.026, 0.015) and near(cot2 / (4 + cot2), 0.026, 0.015) and near(1 / math.tan(0.6 * pi), -0.325, 1e-3))

# 発展5　銅の箱は、電波をどれだけ長くとどめるか
Zs, zs = sp.symbols("R_m z", positive=True)  # Zs は Re Z
h0 = E0 * sp.pi / (w * m0 * a)
Hx, Hz = h0 * sp.sin(sp.pi * xs / a) * sp.cos(sp.pi * zs / a), h0 * sp.cos(sp.pi * xs / a) * sp.sin(sp.pi * zs / a)
wall_x = 2 * b * sp.integrate(Hz.subs(xs, 0) ** 2, (zs, 0, a))
wall_z = 2 * b * sp.integrate(Hx.subs(zs, 0) ** 2, (xs, 0, a))
wall_y = 2 * sp.integrate(sp.integrate(Hx**2 + Hz**2, (xs, 0, a)), (zs, 0, a))
Pl = Zs / 2 * (wall_x + wall_z + wall_y)
U = b * e0 / 2 * E0**2 * sp.integrate(sp.sin(sp.pi * xs / a) ** 2, (xs, 0, a)) ** 2
Um = b * m0 / 2 * sp.integrate(sp.integrate(Hx**2 + Hz**2, (xs, 0, a)), (zs, 0, a))
wr = sp.sqrt(2) * sp.pi / (a * sp.sqrt(m0 * e0))
check("発展5 U = ε0E0²a²b/8 で、電場だけのときと磁場だけのときが等しい（ω = √2πc/a）", eq(U, e0 * E0**2 * a**2 * b / 8) and eq(Um.subs(w, wr), U))
Q = sp.simplify((w * U / Pl).subs(Zs, m0 * w * dl / 2).subs(w, wr))
V_, S_ = a**2 * b, 2 * a**2 + 4 * a * b
check("発展5 Q = ab/(δ(a + 2b)) = 2V/(Sδ)", eq(Q, a * b / (dl * (a + 2 * b))) and eq(Q, 2 * V_ / (S_ * dl)))
f5 = c / math.sqrt(2) / 0.30
d5 = skin(6.0e7, f5)
Q5 = 0.30 * 0.20 / (d5 * 0.70)
check("発展5 a = 0.30 m、b = 0.20 m：f = 0.71 GHz、δ = 2.4 μm、Q ≈ 3.5×10⁴、Q/ω ≈ 7.9 μs（光が約 2.4 km 進む時間）", near(f5, 0.71e9, 5e-3) and near(d5, 2.4e-6, 0.02) and near(Q5, 3.5e4, 0.01) and near(Q5 / (2 * pi * f5), 7.9e-6, 5e-3) and near(Q5 / (2 * pi * f5) * c, 2.4e3, 0.02))
# 斜めの s 偏光が金属で失う割合
zeta = (1 - 1j) * 1e-4
loss = []
for tdeg in (0, 45, 70):
    ct = math.cos(tdeg / DEG)
    # 導体の中の波は k_x ≪ |k| なので、ほぼ垂直に入る（cosθ2 ≈ 1）。E と H の接線成分の条件を直接解く
    M5 = np.array([[1, -1], [-ct, -1 / zeta]], dtype=complex)
    rr = np.linalg.solve(M5, np.array([-1, -ct], dtype=complex))[0]
    loss.append(near(1 - abs(rr) ** 2, 4 * zeta.real * ct, 1e-3))
check("発展5 s 偏光が角 θ で金属に当たると 1 − R ≈ 4(Re Z/Z0) cosθ", all(loss))
cl = sp.symbols("c", positive=True)
rate = 2 * (cl / sp.sqrt(2) / a) * 4 * (w * dl / (2 * cl)) / sp.sqrt(2)  # 2組の壁 × 1秒あたりの回数 × 1回の損失
check("発展5 b → ∞ では、45° で4つの壁を往復する平面波の損失と ω/Q = 2ωδ/a が一致", eq(rate, 2 * w * dl / a) and eq(sp.limit(a * b / (dl * (a + 2 * b)), b, sp.oo), a / (2 * dl)))

# ══ 総合1　波長 3 cm の電波で、光学の実験をやり直す ═════════════════
l0 = c / 10e9
check("総合1 (1) a = 2.50 cm、b = 1.00 cm：6.0・12・15 GHz、10 GHz で cosθ = 0.8、管の中の波長 3.75 cm、vg = 0.8c", near(c / 0.05, 6.0e9, 1e-9) and near(c / 0.025, 12e9, 1e-9) and near(c / 0.02, 15e9, 1e-9) and near(math.sqrt(1 - 0.36), 0.8, 1e-9) and near(l0 / 0.8, 3.75e-2, 1e-9))
dal = skin(3.8e7, 1e10)
check("総合1 (2) 失う割合 1 − R ≈ 4πδ/λ0、アルミ（3.8×10⁷ S/m）で δ = 0.82 μm、3.4×10⁻⁴", near(4 * (mu0 * 2 * pi * 1e10 * dal / 2) / (mu0 * c), 4 * pi * dal / l0, 1e-9) and near(dal, 0.82e-6, 6e-3) and near(4 * pi * dal / l0, 3.4e-4, 0.01))
check("総合1 (3) 幅 12 cm のすき間：最初に暗い向き sinθ = 1/4（14.5°）、a²/λ0 = 0.48 m", near(math.asin(0.25) * DEG, 14.5, 2e-3) and near(0.12**2 / l0, 0.48, 1e-9))
check("総合1 (4) d = 6.0 cm、N = 10：sinθ = 0, ±1/2（30°）、となりの0は 0.45 と 0.55、12 GHz の1次は 0.417（24.6°）で 0.45 より外", near(l0 / 0.06, 0.5, 1e-9) and near(l0 / 0.6, 0.05, 1e-9) and near(c / 12e9 / 0.06, 0.417, 2e-3) and near(math.asin(c / 12e9 / 0.06) * DEG, 24.6, 2e-3) and c / 12e9 / 0.06 < 0.45)
slabR = lambda t: Rof(nin_layers([(1.5, t / l0)], 1.0))  # noqa: E731
check("総合1 (5) n = 1.50 の板は、厚さ 1.0 cm で反射 0、0.50 cm でいちばん強い（(5/13)² = 0.148）", slabR(1.0e-2) < 1e-20 and near(slabR(0.5e-2), 25 / 169, 1e-9) and max(slabR(t) for t in np.linspace(0, 1e-2, 401)) <= 25 / 169 + 1e-9)
check("総合1 (6) θB = 56.3°、そこで Rs = (5/13)² = 0.148、Rp = 0", near(math.atan(1.5) * DEG, 56.3, 1e-3) and near(abs(fres_s(1, 1.5, math.atan(1.5))) ** 2, 25 / 169, 1e-9))
check("総合1 (6) 反射が消える角が 56°〜57° なら n は 1.48〜1.54", near(math.tan(56 / DEG), 1.48, 3e-3) and near(math.tan(57 / DEG), 1.54, 3e-3))
check("総合1 (7) 45° のプリズム：1/κ = √2 λ0/π = 1.35 cm、T = 1/2 のすき間 0.77 cm（600 nm の光なら 150 nm）", near(l0 / (2 * pi * math.sqrt(0.125)), 1.35e-2, 2e-3) and near(math.sqrt(2) * l0 / pi, 1.35e-2, 2e-3) and near(math.asinh(0.6) / kl * l0, 0.77e-2, 5e-3))
sc = l0 / 600e-9
check("総合1 (8) 縮尺 5.0×10⁴：12 cm → 2.4 μm、1.0 cm → 0.20 μm、6.0 cm → 1.2 μm。σ が同じなら δ/λ0 は √(5.0×10⁴) ≈ 220 倍", near(sc, 5.0e4, 1e-9) and near(0.12 / sc, 2.4e-6, 1e-9) and near(0.01 / sc, 0.20e-6, 1e-9) and near(0.06 / sc, 1.2e-6, 1e-9) and near(math.sqrt(sc), 220, 0.02))

# 縮尺：E'(r, t) = E(s r, s t) は、ε・μ が同じなら解。電気伝導度は s 倍にしないと解にならない
kw = lambda er_, sig, om_: np.sqrt(mu0 * om_**2 * (er_ * eps0 + 1j * sig / om_))  # noqa: E731
om10 = 2 * pi * 1e10
check("総合1 (8) 長さと時間を 1/s にすると波数は s 倍（ε だけの物質）。σ のある物質では σ も s 倍にしたときだけ", abs(kw(2.25, 0, sc * om10) / kw(2.25, 0, om10) - sc) < 1e-6 * sc and abs(kw(1, 3.8e7 * sc, sc * om10) / kw(1, 3.8e7, om10) - sc) < 1e-6 * sc and abs(abs(kw(1, 3.8e7, sc * om10) / kw(1, 3.8e7, om10)) - sc) > 0.5 * sc)
# すれすれで場の合計が 0 に近づく（s は 1 + r_s、p は 1 + r_p）
check("基本3 すれすれでは 1 + r_s → 0（電場）、1 + r_p → 0（磁場の強さ）", abs(1 + fres_s(1, n43, pi / 2 - 1e-6)) < 1e-5 and abs(1 + fres_p(1, n43, pi / 2 - 1e-6)) < 1e-5)

# ══ 読み物（たとえ・図・言い切りの数値） ════════════════════════════
check("読み物 第1章 空気 → 水 60° → 40.6°、角の比例なら 45.1°（誤り）", near(math.asin(s60 / 1.33) * DEG, 40.6, 2e-3) and near(60 / 1.33, 45.1, 1e-3))
check("読み物 第2章 ガラス1面の反射 4%、水面 2%、窓は2面で約 8%", near(((1 - 1.5) / 2.5) ** 2, 0.04, 1e-9) and near(((1 - 1.33) / 2.33) ** 2, 0.020, 5e-3) and near(1 / 13, 0.08, 0.04))
check("読み物 第2章 水のブルースター角 53°、水中からの臨界角 49°（48.8°）", near(math.atan(1.33) * DEG, 53, 2e-3) and near(math.asin(1 / 1.33) * DEG, 48.8, 2e-3))
check("読み物 第3章 白い光の波の列 約 1 μm、1 MHz のレーザーで 300 m", near(c / (c / 400e-9 - c / 700e-9), 1e-6, 0.07) and near(c / 1e6, 300, 1e-9))
check("読み物 第4章 0.10 mm のすき間 → 2 m 先で約 25 mm、CD の溝 1.6 μm で 1次の青（450 nm）16°・赤（650 nm）24°", near(2 * 633e-9 / 1e-4 * 2.0, 25e-3, 0.02) and near(math.asin(0.45 / 1.6) * DEG, 16, 0.03) and near(math.asin(0.65 / 1.6) * DEG, 24, 0.01))
check("読み物 第4章 目の見分けられる角 約 0.8 分", near(1.22 * 550e-9 / 3e-3 * DEG * 60, 0.8, 0.05))
check("読み物 第5章 銅の δ：50 Hz で 9 mm、1 MHz で 65 μm、1 GHz で 2 μm", near(skin(6e7, 50), 9.2e-3, 5e-3) and near(skin(6e7, 1e6), 65e-6, 5e-3) and near(skin(6e7, 1e9), 2.1e-6, 0.025))
check("読み物 第5章 幅 10 m のトンネル：15 MHz より下は通れない（AM 1 MHz ×、FM 80 MHz ○）", near(c / 20, 15e6, 1e-9) and 1e6 < 15e6 < 80e6)
check("読み物 第5章 図の導波管 a = 2.0 cm、fc = 7.5 GHz。f/fc = 1.25 で cosθ = 0.6（θ = 53°）", near(c / 0.04, 7.5e9, 1e-9) and near(math.sqrt(1 - 1 / 1.25**2), 0.6, 1e-9) and near(math.acos(0.6) * DEG, 53, 3e-3))
check("読み物 第2章 図2.3：ガラス → 空気 45°、しみこむ深さ 1/κ ≈ 270 nm（600 nm）、臨界角 41.8°", near(600 / kl, 270, 3e-3) and near(math.asin(1 / 1.5) * DEG, 41.8, 2e-3))
check("読み物 第2章 水面とのなす角 5°（θ1 = 85°）で、自然光の約6割が反射（s 0.67、p 0.49）", near(abs(fres_s(1, 1.33, 85 / DEG)) ** 2, 0.67, 5e-3) and near(abs(fres_p(1, 1.33, 85 / DEG)) ** 2, 0.49, 0.01))
check("読み物 第3章 反射防止膜 550/(4 × 1.38) ≈ 100 nm。反射率 0.043 → 0.013", near(550 / (4 * 1.38), 100, 5e-3) and near((0.52 / 2.52) ** 2, 0.043, 0.02) and near(Rof(nin_layers([qw(1.38)], 1.52)), 0.013, 0.04))
check("読み物 第3章 同じ強度の2つの光：4 I0、0、平均 2 I0", near(np.mean([2 * (1 + math.cos(x)) for x in np.linspace(0, 2 * pi, 1000, endpoint=False)]), 2, 1e-9))
check("読み物 第4章 幅 1 mm の光の束は 1 km 先で中心から約 0.6 m", near(633e-9 / 1e-3 * 1000, 0.6, 0.06))
check("読み物 第4章 2本の黄色い線を分けるには約 1000 本（980 本）", near(589.3 / 0.6, 980, 3e-3))
check("読み物 第4章 図4.3 の比：3本おきの欠け（d = 3a で m = 3 が欠ける）", abs(math.sin(pi * 1.0)) < 1e-12)
check("読み物 第5章 10 GHz の銅は 99.97% を反射", near(4 * pi * skin(6e7, 1e10) / 0.03, 2.7e-4, 0.01))
check("読み物 第5章 f/fc = 1.02 で cosθ = 0.20（θ = 79°）、f/fc = 2 で cosθ = 0.87（30°）", near(math.sqrt(1 - 1 / 1.02**2), 0.20, 0.02) and near(math.acos(math.sqrt(1 - 1 / 1.02**2)) * DEG, 79, 5e-3) and near(math.acos(math.sqrt(3) / 2) * DEG, 30, 1e-9))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
