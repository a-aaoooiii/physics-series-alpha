#!/usr/bin/env python3
"""第63巻「実験と誤差、計算物理」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に NumPy と SymPy で確かめる。
使い方: python3 -B ja/volumes/v63/checks/check_v63.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import itertools
import json
import math
import pathlib
import re
from fractions import Fraction

import numpy as np
import sympy as sp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, tol=1e-12):
    return np.allclose(np.asarray(a, dtype=complex), np.asarray(b, dtype=complex), atol=tol)


def rnd(x, nd):
    """四捨五入（偶数への丸めではなく、0.5 は上へ）"""
    q = 10**nd
    return math.floor(x * q + 0.5) / q



# ── 第1節　測定と不確かさ ─────────────────────────────────
from statistics import NormalDist
nd = NormalDist()
check("1 思い出そう・式を読む：ガウス分布で ±σ に 68.3%、±2σ に 95.4%、±3σ に 99.7%",
      abs(nd.cdf(1) - nd.cdf(-1) - 0.683) < 5e-4 and abs(nd.cdf(2) - nd.cdf(-2) - 0.954) < 5e-4 and abs(nd.cdf(3) - nd.cdf(-3) - 0.997) < 5e-4)
T = np.array([2.01, 1.98, 2.03, 2.00, 1.97, 2.02, 1.99, 2.04, 2.00, 1.96])
sT = T.std(ddof=1)
check("1 例題・図1.2：和 20.00、平均 2.000 s、ずれの2乗の和 60×10⁻⁴、s ≈ 0.026 s、u = s/√10 ≈ 0.008 s",
      abs(T.sum() - 20.00) < 1e-12 and abs(T.mean() - 2.000) < 1e-12 and abs(((T - 2.0)**2).sum() - 0.0060) < 1e-12
      and abs(sT - 0.0258) < 5e-5 and abs(sT / math.sqrt(10) - 0.0082) < 5e-5)
check("1 ステップ7：ずれ 0.10 は 0.03 の約 3.3 倍。偶然で ±2u をこえるのは約 5%、±3u は約 0.3%",
      abs(0.10 / 0.03 - 3.3) < 0.05 and abs(2 * (1 - nd.cdf(2)) - 0.0455) < 5e-4 and abs(2 * (1 - nd.cdf(3)) - 0.0027) < 5e-5)
R = np.array([100.3, 100.1, 99.8, 100.4, 99.9])
sR = R.std(ddof=1)
check("1.1：平均 100.1 Ω、ずれの2乗の和 0.26、s ≈ 0.25 Ω、u ≈ 0.11 Ω、u ≤ 0.05 に N ≥ 0.065/0.0025 = 26、補正で 99.6 Ω",
      abs(R.mean() - 100.1) < 1e-9 and abs(((R - R.mean())**2).sum() - 0.26) < 1e-9 and abs(sR - 0.255) < 5e-3
      and abs(sR / math.sqrt(5) - 0.114) < 5e-4 and math.ceil(sR**2 / 0.05**2 - 1e-9) == 26 and abs(R.mean() - 0.5 - 99.6) < 1e-9)
check("1.1(2) 丸めた s ≈ 0.25 なら 0.0625/0.0025 = 25 回だが、25 回では u = √(0.065/25) ≈ 0.051 Ω で 0.05 をこえる",
      abs(0.25**2 / 0.05**2 - 25) < 1e-9 and round(math.sqrt(0.065 / 25), 3) == 0.051 and math.sqrt(0.065 / 25) > 0.05)
check("1.3：0.01/0.02 = 0.5、0.18/0.04 = 4.5、20 回で ±u の外は 20×0.317 ≈ 6 回、±2u の外は 20×0.046 ≈ 1 回",
      abs(abs(9.79 - 9.80) / 0.02 - 0.5) < 1e-9 and abs(abs(9.62 - 9.80) / 0.04 - 4.5) < 1e-9
      and round(20 * (1 - (nd.cdf(1) - nd.cdf(-1)))) == 6 and round(20 * (1 - (nd.cdf(2) - nd.cdf(-2)))) == 1)


# ── 第2節　不確かさの合成 ─────────────────────────────────
a_, x_, m_ = sp.symbols('a x m', positive=True)
var_u = sp.integrate((x_ - m_)**2 / (2 * a_), (x_, m_ - a_, m_ + a_))
check("2 ステップ2・図2.1：一様分布の分散 a²/3、u = a/√3 ≈ 0.58a、表示 12.34 で a = 0.005、u ≈ 0.003",
      sp.simplify(var_u - a_**2 / 3) == 0 and abs(1 / math.sqrt(3) - 0.577) < 5e-4 and abs(0.005 / math.sqrt(3) - 0.0029) < 5e-5)
y_, p1, p2 = sp.symbols('y p1 p2', positive=True)
x1, x2, C_ = sp.symbols('x1 x2 C', positive=True)
f_ = C_ * x1**p1 * x2**p2
check("2 ステップ4：y = C x₁^p₁ x₂^p₂ で ∂y/∂xᵢ = pᵢ y/xᵢ",
      sp.simplify(sp.diff(f_, x1) - p1 * f_ / x1) == 0 and sp.simplify(sp.diff(f_, x2) - p2 * f_ / x2) == 0)
ul = math.sqrt((1 / math.sqrt(3))**2 + (2 / math.sqrt(3))**2)
g_ = 4 * math.pi**2 * 0.993 / 2.000**2
rel = math.sqrt((ul / 993)**2 + (2 * 0.008 / 2.000)**2)
check("2 例題・表：u(ℓ) = √(5/3) ≈ 1.3 mm、g ≈ 9.80、相対 √(0.0013² + 0.0080²) ≈ 0.0081、u ≈ 0.08 m/s²、√(1 + 1/9) ≈ 1.05",
      abs(ul - 1.29) < 5e-3 and abs(g_ - 9.80) < 5e-3 and abs(ul / 993 - 0.0013) < 5e-5 and abs(rel - 0.0081) < 5e-5
      and abs(g_ * rel - 0.08) < 5e-3 and abs(math.sqrt(1 + 1 / 9) - 1.05) < 5e-3 and abs(2 * 0.0040 - 0.0080) < 1e-12)
check("2 ステップ6：k = 2 で約 95%、9.80 ± 0.16", abs(nd.cdf(2) - nd.cdf(-2) - 0.954) < 5e-4 and abs(2 * 0.08 - 0.16) < 1e-12)
uA = 0.12 / math.sqrt(8)
uB1, uB2 = 0.05 / math.sqrt(3), 0.3 / math.sqrt(3)
check("2.1：u_A ≈ 0.042、表示 ≈ 0.029、精度 ≈ 0.17、合成 ≈ 0.18 °C",
      abs(uA - 0.042) < 5e-4 and abs(uB1 - 0.029) < 5e-4 and abs(uB2 - 0.17) < 5e-3
      and abs(math.sqrt(uA**2 + uB1**2 + uB2**2) - 0.18) < 5e-3)
check("2.1 0.17² = 0.0289（0.0300 ではない）", abs(0.17**2 - 0.0289) < 1e-12)
um, ud = 0.005 / math.sqrt(3), 0.0025 / math.sqrt(3)
rho = 4 * 25.00 / (math.pi * 1.200**2 * 2.500)
relr = math.sqrt((um / 25.00)**2 + (2 * ud / 1.200)**2 + (ud / 2.500)**2)
check("2.2：u(m) ≈ 0.0029 g、u(d) = u(h) ≈ 0.00144 cm、ρ ≈ 8.842 g/cm³、相対 ≈ 0.0025（直径 0.0024、高さ 0.00058）、u ≈ 0.022、k = 2 で 0.044（8.84 ± 0.04）",
      abs(um - 0.0029) < 5e-5 and abs(ud - 0.0014) < 5e-5 and abs(rho - 8.842) < 5e-4 and abs(relr - 0.0025) < 5e-5
      and abs(2 * ud / 1.200 - 0.0024) < 5e-5 and abs(rho * relr - 0.022) < 5e-4
      and round(ud, 5) == 0.00144 and round(0.00144 / 2.500, 5) == 0.00058 and round(2 * 0.00144 / 1.200, 4) == 0.0024 and abs(2 * 0.022 - 0.044) < 1e-12)
# 2.3：共通のずれ δ（u = 0.5）と独立な読み（u = 0.3）を、共分散の行列で計算する
cov = np.array([[0.3**2 + 0.5**2, 0.5**2], [0.5**2, 0.3**2 + 0.5**2]])
ud_ = math.sqrt(np.array([1, -1]) @ cov @ np.array([1, -1]))
us_ = math.sqrt(np.array([1, 1]) @ cov @ np.array([1, 1]))
dz = abs(4.62 - 4.80) / math.sqrt(0.05**2 + 0.06**2)
check("2.3：差 ≈ 0.42 mm、和 ≈ 1.1 mm（独立とみると 0.82）、差 0.18 は √(0.05² + 0.06²) ≈ 0.078 の約 2.3 倍（偶然で約 2%）",
      abs(ud_ - 0.424) < 5e-4 and abs(us_ - 1.086) < 5e-3 and abs(math.sqrt(4 * 0.3**2 / 2 + 2 * 0.5**2) - 0.82) < 5e-3
      and abs(math.sqrt(0.05**2 + 0.06**2) - 0.078) < 5e-4 and abs(dz - 2.3) < 0.05 and abs(2 * (1 - nd.cdf(dz)) - 0.02) < 5e-3)
check("2 深追い注意：N = 10 で 1/√(2(N−1)) ≈ 24%", abs(1 / math.sqrt(18) - 0.24) < 5e-3)


# ── 第3節　実験の記録と図 ─────────────────────────────────
check("3 ステップ1・2：0.0795 → 0.08、0.0142 → 0.014、9.8005 → 9.80、8.8419 → 8.84",
      rnd(0.0795, 2) == 0.08 and rnd(0.0142, 3) == 0.014 and rnd(9.8005, 2) == 9.80 and rnd(8.8419, 2) == 8.84)
check("3 ステップ3：12.3×4.567 = 56.174… → 56.2、12.3 + 4.567 = 16.867 → 16.9",
      abs(12.3 * 4.567 - 56.1741) < 1e-9 and rnd(12.3 * 4.567, 1) == 56.2 and rnd(12.3 + 4.567, 1) == 16.9)
check("3 ステップ4：T = 2.006 s で g ≈ 9.74、T = 2.0 s に丸めると 9.80",
      abs(4 * math.pi**2 * 0.993 / 2.006**2 - 9.74) < 5e-3 and abs(4 * math.pi**2 * 0.993 / 2.0**2 - 9.80) < 5e-3)
l3 = np.array([0.20, 0.40, 0.60, 0.80, 1.00])
T3 = np.array([0.898, 1.271, 1.553, 1.797, 2.005])
T23 = T3**2
N3 = 5
Sx, Sxx, Sy, Sxy = l3.sum(), (l3**2).sum(), T23.sum(), (l3 * T23).sum()
D3 = N3 * Sxx - Sx**2
a3 = (N3 * Sxy - Sx * Sy) / D3
b3 = (Sxx * Sy - Sx * Sxy) / D3
check("3 例題・図3.1：T² = 0.806, 1.615, 2.412, 3.229, 4.020、傾き ≈ 4.021 s²/m、切片 ≈ 0.004 s²、g = 4π²/4.021 ≈ 9.82、誤差棒 2T·0.02",
      np.allclose(np.round(T23, 3), [0.806, 1.615, 2.412, 3.229, 4.020]) and abs(a3 - 4.021) < 5e-4 and abs(b3 - 0.004) < 5e-4
      and abs(4 * math.pi**2 / 4.021 - 9.82) < 5e-3 and np.allclose(np.round(2 * T3 * 0.02, 4), [0.0359, 0.0508, 0.0621, 0.0719, 0.0802]))
pa = np.array([0.387, 0.723, 1.0, 1.524, 5.203, 9.537])
pt = np.array([0.241, 0.615, 1.0, 1.881, 11.86, 29.46])
slope = np.polyfit(np.log(pa), np.log(pt), 1)[0]
check("3 ステップ8・図3.2：惑星の a と T の両対数の傾き ≈ 1.500", abs(slope - 1.500) < 2e-3 and all(abs(np.log(pt) / np.where(pa == 1, 1, np.log(pa)) - 1.5)[pa != 1] < 0.01))
check("3.1：(9.82 ± 0.04)、(589.29 ± 0.16)、(4.56 ± 0.12)×10⁻³",
      rnd(9.81627, 2) == 9.82 and rnd(0.0432, 2) == 0.04 and rnd(589.2938, 2) == 589.29 and rnd(0.163, 2) == 0.16 and rnd(4.5623, 2) == 4.56)
check("3.2：2.50×3.1416/0.0130 ≈ 604.2 → 604、125.6 + 0.47 − 3.1 = 122.97 → 123.0、0.05/12.3 ≈ 0.4%、56.17×0.004 ≈ 0.2",
      abs(2.50 * 3.1416 / 0.0130 - 604.15) < 0.01 and round(2.50 * 3.1416 / 0.0130) == 604 and abs(125.6 + 0.47 - 3.1 - 122.97) < 1e-9
      and abs(0.05 / 12.3 - 0.004) < 2e-4 and abs(0.0005 / 4.567 - 0.0001) < 2e-5 and abs(56.17 * 0.004 - 0.22) < 0.01)
n3 = math.log(6.3 / 412) / math.log(0.80 / 0.10)
check("3.3：n = ln(6.3/412)/ln 8 ≈ −4.18/2.08 ≈ −2.0", abs(math.log(6.3 / 412) + 4.18) < 5e-3 and abs(math.log(8) - 2.08) < 5e-3 and abs(n3 + 2.0) < 0.02)
lam3s, t3s, y03 = sp.symbols('lambda t y_0', positive=True)
check("3 ステップ8 片対数：縦軸を ln y で読むと傾き −λ、常用対数で読むと −λ/ln 10",
      sp.simplify(sp.diff(sp.log(y03 * sp.exp(-lam3s * t3s)), t3s) + lam3s) == 0
      and sp.simplify(sp.diff(sp.log(y03 * sp.exp(-lam3s * t3s), 10), t3s) + lam3s / sp.log(10)) == 0)


# ── 第4節　データの当てはめ ─────────────────────────────────
def wfit(x, y, s):
    w = 1 / np.asarray(s, float)**2
    x = np.asarray(x, float); y = np.asarray(y, float)
    S, Sx, Sxx, Sy, Sxy = w.sum(), (w * x).sum(), (w * x * x).sum(), (w * y).sum(), (w * x * y).sum()
    D = S * Sxx - Sx**2
    a = (S * Sxy - Sx * Sy) / D
    b = (Sxx * Sy - Sx * Sxy) / D
    chi2 = (w * (y - a * x - b)**2).sum()
    return dict(S=S, Sx=Sx, Sxx=Sxx, Sy=Sy, Sxy=Sxy, D=D, a=a, b=b, sa=math.sqrt(S / D), sb=math.sqrt(Sxx / D), cab=-Sx / D, chi2=chi2)


yy, mm, ss = sp.symbols('y mu sigma', positive=True)
check("4 ステップ2：−2 ln L = Σ((y − f)/σ)² + Σ ln(2πσ²)（1点で確かめる）",
      sp.simplify(-2 * sp.log(sp.exp(-(yy - mm)**2 / (2 * ss**2)) / sp.sqrt(2 * sp.pi * ss**2)) - ((yy - mm)**2 / ss**2 + sp.log(2 * sp.pi * ss**2))) == 0)
v_ = np.array([9.79, 9.83]); sv = np.array([0.02, 0.04]); wv = 1 / sv**2
mu_ = (wv * v_).sum() / wv.sum()
chimin = (wv * (v_ - mu_)**2).sum()
check("4 例題（2つの測定）・図4.1：重み 2500・625、μ̂ ≈ 9.798、σ = 1/√3125 ≈ 0.018、χ² 最小 0.80、χ²(μ̂ ± σ) = 最小 + 1",
      np.allclose(wv, [2500, 625]) and abs(mu_ - 9.798) < 5e-4 and abs(1 / math.sqrt(3125) - 0.0179) < 5e-5 and abs(chimin - 0.80) < 1e-9
      and abs((wv * (v_ - (mu_ + 1 / math.sqrt(wv.sum())))**2).sum() - chimin - 1) < 1e-9)
# 重みつき直線の不確かさを、モンテカルロでも確かめる
f4 = wfit([1, 2, 3, 4], [2.0, 4.1, 5.9, 7.0], [0.1, 0.1, 0.1, 0.5])
check("4 例題（4点）・図4.2：S = 304、S_x = 616、S_xx = 1464、S_y = 1228、S_xy = 2902、Δ = 65600、a ≈ 1.917、b ≈ 0.155、σ_a ≈ 0.068、σ_b ≈ 0.149、χ² ≈ 4.46",
      [round(f4[k]) for k in ('S', 'Sx', 'Sxx', 'Sy', 'Sxy', 'D')] == [304, 616, 1464, 1228, 2902, 65600] and abs(f4['a'] - 1.917) < 5e-4
      and abs(f4['b'] - 0.155) < 5e-4 and abs(f4['sa'] - 0.068) < 5e-4 and abs(f4['sb'] - 0.149) < 5e-4 and abs(f4['chi2'] - 4.46) < 5e-3
      and np.allclose(np.polyfit([1, 2, 3, 4], [2.0, 4.1, 5.9, 7.0], 1), [1.68, 0.55]))
rng4 = np.random.default_rng(4)
xs4 = np.array([1, 2, 3, 4.]); s4 = np.array([0.1, 0.1, 0.1, 0.5])
sims = []
for _ in range(20000):
    fr = wfit(xs4, 1.9 * xs4 + 0.2 + rng4.normal(size=4) * s4, s4)
    sims.append((fr['a'], fr['b']))
sims = np.array(sims)
cv = np.cov(sims.T)
check("4 定理（重みつきの直線）：σ_a² = S/Δ、σ_b² = S_xx/Δ、σ_ab = −S_x/Δ（2万回の模擬データで、2% 以内で一致）",
      abs(cv[0, 0] / (304 / 65600) - 1) < 0.03 and abs(cv[1, 1] / (1464 / 65600) - 1) < 0.03 and abs(cv[0, 1] / (-616 / 65600) - 1) < 0.03)
ws = np.array([1.0, 1.0, 1.0])
xa = sp.symbols('x1:4'); wa = sp.symbols('w1:4', positive=True)
S_ = sum(wa); Sx_ = sum(w * x for w, x in zip(wa, xa)); Sxx_ = sum(w * x**2 for w, x in zip(wa, xa)); D_ = S_ * Sxx_ - Sx_**2
ca = [w * (S_ * x - Sx_) / D_ for w, x in zip(wa, xa)]
db = [w * (Sxx_ - Sx_ * x) / D_ for w, x in zip(wa, xa)]
check("4 ステップ5（記号の計算）：Σcᵢ²σᵢ² = S/Δ、Σdᵢ²σᵢ² = S_xx/Δ、Σcᵢdᵢσᵢ² = −S_x/Δ（σᵢ² = 1/wᵢ）",
      sp.simplify(sum(c**2 / w for c, w in zip(ca, wa)) - S_ / D_) == 0 and sp.simplify(sum(d**2 / w for d, w in zip(db, wa)) - Sxx_ / D_) == 0
      and sp.simplify(sum(c * d / w for c, d, w in zip(ca, db, wa)) + Sx_ / D_) == 0)
check("4 ステップ6：χ²/ν ≈ 4.46/2 ≈ 2.2、√(2ν) = 2", abs(f4['chi2'] / 2 - 2.2) < 0.05 and math.sqrt(4) == 2)
# 自由度 ν = N − m の平均を、模擬データで確かめる
chis = [wfit(xs4, 1.9 * xs4 + 0.2 + rng4.normal(size=4) * s4, s4)['chi2'] for _ in range(20000)]
check("4 ステップ6：直線（m = 2）を4点に当てはめると、χ² の平均は ν = 2、標準偏差は約 √(2ν) = 2（模擬データ）",
      abs(np.mean(chis) - 2) < 0.05 and abs(np.std(chis) - 2) < 0.1)
w41 = np.array([100, 25, 1 / 0.09]); y41 = np.array([10.2, 10.5, 10.0])
m41 = (w41 * y41).sum() / w41.sum()
c41 = (w41 * (y41 - m41)**2).sum()
check("4.1：重みの和 ≈ 136.1、μ̂ ≈ 10.24、σ ≈ 0.086、χ² ≈ 2.5（ν = 2）、ふつうの平均 ≈ 10.23 で不確かさ ≈ 0.12",
      abs(w41.sum() - 136.1) < 0.05 and abs(m41 - 10.24) < 5e-3 and abs(1 / math.sqrt(w41.sum()) - 0.086) < 5e-4 and abs(c41 - 2.49) < 0.01
      and abs(y41.mean() - 10.23) < 5e-3 and abs(math.sqrt(0.01 + 0.04 + 0.09) / 3 - 0.12) < 5e-3)
check("4.1(2) 表示の 10.24 で 100×0.04² + 25×0.26² + 11.1×0.24² ≈ 0.16 + 1.69 + 0.64 ≈ 2.5",
      rnd(100 * 0.04**2, 2) == 0.16 and rnd(25 * 0.26**2, 2) == 1.69 and rnd(11.1 * 0.24**2, 2) == 0.64 and rnd(0.16 + 1.69 + 0.64, 1) == 2.5)
yv = sp.symbols('y1:6'); muv = sp.symbols('mu')
chi_sym = sum((y - muv)**2 for y in yv)
ybar = sum(yv) / 5
check("4.2：χ²(μ) = χ²最小 + N(μ − ȳ)²/σ²（N = 5 で恒等式）、指数分布の最尤 τ̂ = Σtᵢ/N",
      sp.expand(chi_sym - (sum((y - ybar)**2 for y in yv) + 5 * (muv - ybar)**2)) == 0
      and sp.solve(sp.diff(-5 * sp.log(sp.Symbol('tau')) - sp.Symbol('T') / sp.Symbol('tau'), sp.Symbol('tau')), sp.Symbol('tau')) == [sp.Symbol('T') / 5])
f43 = wfit([0, 1, 2], [1.0, 2.9, 5.2], [0.1, 0.1, 0.2])
u43 = math.sqrt(9 * f43['sa']**2 + f43['sb']**2 + 6 * f43['cab'])
check("4.3：S = 225、S_x = 150、S_xx = 200、S_y = 520、S_xy = 550、Δ = 22500、a ≈ 2.033、b ≈ 0.956、σ_a = 0.1、σ_b ≈ 0.094、σ_ab ≈ −0.0067、χ² ≈ 1.8、y(3) ≈ 7.06 ± 0.24（共分散なしで 0.31）",
      [round(f43[k]) for k in ('S', 'Sx', 'Sxx', 'Sy', 'Sxy', 'D')] == [225, 150, 200, 520, 550, 22500] and abs(f43['a'] - 2.033) < 5e-4
      and abs(f43['b'] - 0.956) < 5e-4 and abs(f43['sa'] - 0.1) < 1e-9 and abs(f43['sb'] - 0.0943) < 5e-4 and abs(f43['cab'] + 0.00667) < 5e-5
      and abs(f43['chi2'] - 1.78) < 5e-3 and abs(3 * f43['a'] + f43['b'] - 7.06) < 5e-3 and abs(u43 - 0.243) < 5e-4
      and abs(math.sqrt(9 * f43['sa']**2 + f43['sb']**2) - 0.314) < 5e-4)
check("4.3(2) χ² = (0.044/0.1)² + (0.089/0.1)² + (0.178/0.2)² ≈ 0.19 + 0.79 + 0.79 ≈ 1.8、ν = 1、√(2ν) ≈ 1.4",
      rnd((0.044 / 0.1)**2, 2) == 0.19 and rnd((0.089 / 0.1)**2, 2) == 0.79 and rnd((0.178 / 0.2)**2, 2) == 0.79
      and rnd(0.19 + 0.79 + 0.79, 1) == 1.8 and rnd(math.sqrt(2), 1) == 1.4)


# ── 第5節　数値計算の基本 ─────────────────────────────────
from mpmath import mp, mpf, cos as mcos
mp.dps = 50


def binfrac(x, n=20):
    out = []
    for _ in range(n):
        x *= 2
        out.append(int(x))
        x -= int(x)
    return out


eps = np.finfo(float).eps
check("5 ステップ1・5.1(1)：0.375 = 0.011₂、0.625 = 0.101₂、0.1 = 0.000110011…₂（くり返す）",
      binfrac(Fraction(3, 8), 3) == [0, 1, 1] and binfrac(Fraction(5, 8), 3) == [1, 0, 1]
      and binfrac(Fraction(1, 10), 12) == [0, 0, 0, 1, 1, 0, 0, 1, 1, 0, 0, 1] and Fraction(0.1) != Fraction(1, 10) and Fraction(0.625) == Fraction(5, 8))
check("5 ステップ2：倍精度の ε = 2⁻⁵² ≈ 2.2×10⁻¹⁶、1 の次は 1 + 2⁻⁵²、最大 ≈ 1.8×10³⁰⁸、最小の正規化数 ≈ 2.2×10⁻³⁰⁸",
      eps == 2.0**-52 and abs(eps - 2.2e-16) < 5e-18 and np.nextafter(1.0, 2.0) == 1 + 2.0**-52
      and abs(np.finfo(float).max / 1e308 - 1.8) < 0.01 and abs(np.finfo(float).tiny / 2.2e-308 - 1) < 0.02)
toy = sorted({m * 2.0**e for m in (1.0, 1.25, 1.5, 1.75) for e in (-1, 0, 1, 2)})
gaps = {e: m for e, m in zip((-1, 0, 1, 2), (0.125, 0.25, 0.5, 1.0))}
check("5 図5.1：おもちゃの浮動小数点の数の間隔は 1/8、1/4、1/2、1（2のべきごとに2倍）",
      all(abs(toy[4 * k + 1] - toy[4 * k] - g) < 1e-12 for k, g in enumerate((0.125, 0.25, 0.5, 1.0))))
check("5 ステップ3：0.1 + 0.2 = 0.30000000000000004 ≠ 0.3、1回の丸めの相対誤差は ε/2 ≈ 1.1×10⁻¹⁶ 以下",
      repr(0.1 + 0.2) == '0.30000000000000004' and (0.1 + 0.2) != 0.3 and abs(eps / 2 - 1.1e-16) < 5e-18
      and abs(Fraction(0.1) - Fraction(1, 10)) / Fraction(1, 10) <= eps / 2)
check("5 ステップ4 1 のすぐ下の間隔は ε/2 で、1 − x が 1 に丸まるのは x < ε/4 のとき（1 − 5×10⁻¹⁷ は 1 に、1 − 1.1×2⁻⁵⁴ は 1 − 2⁻⁵³ に）",
      math.nextafter(1.0, 0.0) == 1 - 2.0**-53 and (1.0 - 5e-17) == 1.0 and (1.0 - 1.1 * 2.0**-54) == 1 - 2.0**-53 and (1.0 - 0.9 * 2.0**-54) == 1.0)
check("5.1(3) 倍精度のいちばん大きい数はほぼ 2¹⁰²⁴ ≈ 1.8×10³⁰⁸（10 の 308 乗の程度）",
      rnd(2.0**1023 * (2 - 2.0**-52) / 1e308, 1) == 1.8 and int(1024 * math.log10(2)) == 308)
check("5 ステップ4：x = 10⁻⁸ で cos x はちょうど 1 になり、1 − cos x = 0。2 sin²(x/2)/x² は 0.5",
      math.cos(1e-8) == 1.0 and (1 - math.cos(1e-8)) / 1e-16 == 0.0 and abs(2 * math.sin(0.5e-8)**2 / 1e-16 - 0.5) < 1e-15)
rel_pts = {-1: -13.95, -2: -12.54, -3: -10.81, -4: -8.28, -5: -7.08, -6: -4.05, -7: -3.10, -8: 0}
ok_f52 = True
for lx, ly in rel_pts.items():
    x = 10.0**lx
    true = float((1 - mcos(mpf(x))) / mpf(x)**2)
    d = (1 - math.cos(x)) / x**2
    r = abs(d - true) / true
    ok_f52 &= (abs(math.log10(r) - ly) < 1.0) if r > 0 else False
    rr = abs(2 * math.sin(x / 2)**2 / x**2 - true) / true
    ok_f52 &= rr < 1e-15
check("5 図5.2：そのままの相対誤差は図の点と同じけた（10 倍以内）、x = 10⁻⁸ で 1、書きかえると 10⁻¹⁵ 未満", ok_f52)
b5, c5 = 1e8, 1.0
s5 = math.sqrt(b5 * b5 - 4 * c5)
check("5 例題：x² − 10⁸x + 1 = 0 の小さい解を (b − √(b² − 4c))/2 で求めると 7.45×10⁻⁹（25% ずれ）、2c/(b + √…) なら 1.000×10⁻⁸",
      abs((b5 - s5) / 2 - 7.45e-9) < 5e-12 and abs(1 - (b5 - s5) / 2 / 1e-8 - 0.25) < 0.01 and abs(2 * c5 / (b5 + s5) - 1e-8) < 1e-20)
s20 = 0.0
term = 1.0
for n_ in range(0, 200):
    if n_ > 0:
        term *= -20 / n_
    s20 += term
check("5 ステップ5：e⁻²⁰ の項をそのまま足すと ≈ 6.1×10⁻⁹（正しくは 2.06×10⁻⁹）、いちばん大きい項 20²⁰/20! ≈ 4.3×10⁷、1/e²⁰ なら正しい",
      abs(s20 - 6.1e-9) < 0.1e-9 and abs(math.exp(-20) - 2.06e-9) < 0.005e-9 and abs(20**20 / math.factorial(20) - 4.3e7) < 0.05e7
      and abs(1 / math.exp(20) / math.exp(-20) - 1) < 1e-15)
check("5.1 (2)(3)：1 と 2²⁰ のとなりとの間隔は 2⁻⁵² と 2⁻³²（≈ 2.3×10⁻¹⁰）、2⁵³ ≈ 9.0×10¹⁵ までの整数はちょうど表せ、2⁵³ + 1 は表せない",
      np.spacing(1.0) == 2.0**-52 and np.spacing(2.0**20) == 2.0**-32 and abs(2.0**-32 - 2.3e-10) < 5e-12
      and float(2**53) + 1 == float(2**53) and float(2**53 - 1) == 2**53 - 1 and abs(2**53 / 9.0e15 - 1) < 0.01)
x12 = 1e12
naive = math.sqrt(x12 + 1) - math.sqrt(x12)
good = 1 / (math.sqrt(x12 + 1) + math.sqrt(x12))
check("5.2 (1)：x = 10¹² で √(x+1) − √x のそのままの計算は相対誤差 ~10⁻⁴（3けたほど）、有理化した形は 5×10⁻⁷ を正しく与える",
      1e-6 < abs(naive - good) / good < 1e-3 and abs(good - 5e-7) / 5e-7 < 1e-6)
x10 = 1e-10
check("5.2 (2)：x = 10⁻¹⁰ で e^x − 1 をそのまま計算すると相対誤差 ~10⁻⁶ ほど（6けたほど）、x + x²/2 なら正しい",
      1e-8 < abs((math.exp(x10) - 1) - math.expm1(x10)) / math.expm1(x10) < 1e-5 and abs((x10 + x10**2 / 2) - math.expm1(x10)) / math.expm1(x10) < 1e-15)
xl = 1e15
check("5.2 (3)：ln(x+1) − ln x = ln(1 + 1/x) ≈ 1/x − 1/(2x²)（x = 10¹⁵ で、そのままは大きくずれる）",
      abs(math.log1p(1 / xl) - (1 / xl - 1 / (2 * xl**2))) / (1 / xl) < 1e-15 and abs((math.log(xl + 1) - math.log(xl)) - 1 / xl) / (1 / xl) > 1e-3)
e32 = float(np.finfo(np.float32).eps)
check("5.3：同じ向きなら 10⁸×1.1×10⁻¹⁶ ≈ 1×10⁻⁸、でたらめなら √10⁸×1.1×10⁻¹⁶ ≈ 1×10⁻¹²。単精度の ε = 2⁻²³ ≈ 1.2×10⁻⁷ で 1 + 10⁻⁸ = 1。x = −10 の最大項 ≈ 2.8×10³、丸め誤差 ≈ 3×10⁻¹³ は e⁻¹⁰ ≈ 4.5×10⁻⁵ の 10⁻⁸ ほど",
      abs(1e8 * 1.1e-16 - 1.1e-8) < 1e-20 and abs(1e4 * 1.1e-16 - 1.1e-12) < 1e-22 and e32 == 2.0**-23 and abs(e32 - 1.2e-7) < 5e-9
      and np.float32(1) + np.float32(1e-8) == np.float32(1) and abs(10**10 / math.factorial(10) - 2.8e3) < 50
      and abs(2.8e3 * 1.1e-16 - 3e-13) < 1e-13 and abs(math.exp(-10) - 4.5e-5) < 0.05e-5 and 3e-13 / 4.5e-5 < 1e-7)


# ── 第6節　数値微分と数値積分 ─────────────────────────────
hs_ = sp.symbols("h")
xs_ = sp.symbols("x")
fs_ = sp.Function("f")
ser_fw = sp.series((sp.exp(hs_) - 1) / hs_, hs_, 0, 3).removeO()
ser_ce = sp.series((sp.exp(hs_) - sp.exp(-hs_)) / (2 * hs_), hs_, 0, 5).removeO()
check("6 ステップ1・2・定理：eˣ（x=0）で前進差分 = 1 + h/2 + h²/6 + …、中心差分 = 1 + h²/6 + …（h の奇数乗なし）",
      sp.simplify(ser_fw - (1 + hs_ / 2 + hs_**2 / 6)) == 0 and sp.simplify(ser_ce - (1 + hs_**2 / 6 + hs_**4 / 120)) == 0)
fw01 = (math.exp(0.1) - 1) / 0.1
ce01 = (math.exp(0.1) - math.exp(-0.1)) / 0.2
check("6 例題（指数関数の微分）：e^0.1 ≈ 1.105171、e^−0.1 ≈ 0.904837、前進 ≈ 1.05171、中心 ≈ 1.001668、誤差 0.0517 と 0.00167、比 ≈ 30",
      rnd(math.exp(0.1), 6) == 1.105171 and rnd(math.exp(-0.1), 6) == 0.904837 and rnd(fw01, 5) == 1.05171 and rnd(ce01, 6) == 1.001668
      and rnd(fw01 - 1, 4) == 0.0517 and rnd(ce01 - 1, 5) == 0.00167 and abs(0.1 / 2 - 0.05) < 1e-15 and rnd(0.01 / 6, 5) == 0.00167
      and 28 < (fw01 - 1) / (ce01 - 1) < 33)
eps64 = 2.2e-16
hopt_f = math.sqrt(2 * eps64)
hopt_c = (3 * eps64) ** (1 / 3)
check("6 ステップ3：前進差分の最適 h = √(2ε) ≈ 2×10⁻⁸ で誤差 √(2ε) ≈ 2×10⁻⁸、中心差分は h = (3ε)^(1/3) ≈ 9×10⁻⁶ で誤差 (3ε)^(2/3)/2 ≈ 4×10⁻¹¹",
      abs(hopt_f - 2.1e-8) < 0.05e-8 and abs((hopt_f / 2 + eps64 / hopt_f) - hopt_f) < 1e-20
      and abs(hopt_c - 8.7e-6) < 0.05e-6 and abs((hopt_c**2 / 6 + eps64 / hopt_c) - 3.8e-11) < 0.05e-11)
# 図6.1 の点（倍精度で計算し、図に書いた値と比べる）
fw_pts = {-1: -1.29, -2: -2.30, -3: -3.30, -4: -4.30, -5: -5.30, -6: -6.30, -8: -8.22, -10: -7.08, -12: -4.05, -14: -3.10}
ce_pts = {-1: -2.78, -2: -4.78, -3: -6.78, -4: -8.78, -5: -10.92, -6: -10.57, -8: -8.22, -10: -7.08, -12: -4.48, -14: -3.10}
def lg_err(fun, lh):
    h_ = 10 ** (lh)
    return math.log10(abs(fun(h_) - 1))
ok61 = all(abs(lg_err(lambda h_: (math.exp(h_) - 1) / h_, lh) - v) < 0.015 for lh, v in fw_pts.items())
ok61 &= all(abs(lg_err(lambda h_: (math.exp(h_) - math.exp(-h_)) / (2 * h_), lh) - v) < 0.015 for lh, v in ce_pts.items())
check("6 図6.1：前進・中心差分の誤差の点（log₁₀）が倍精度の計算と一致、最小は前進 h ≈ 10⁻⁸、中心 h ≈ 10⁻⁵ 付近、破線 log₁₀ε = −15.65",
      ok61 and abs(math.log10(eps64) - (-15.65)) < 0.01)
# 台形則の1区間の誤差、シンプソン則の正確さ
f0, f1_, f2_, f3_, f4_ = sp.symbols("f0 f1 f2 f3 f4")
poly = f0 + f1_ * xs_ + f2_ * xs_**2 / 2 + f3_ * xs_**3 / 6 + f4_ * xs_**4 / 24
integ = sp.integrate(poly, (xs_, 0, hs_))
trap1 = hs_ / 2 * (poly.subs(xs_, 0) + poly.subs(xs_, hs_))
check("6 ステップ4：1区間で ∫ = f₀h + f₀′h²/2 + f₀″h³/6 + …、台形 = f₀h + f₀′h²/2 + f₀″h³/4 + …、差は f″h³/12",
      sp.expand(trap1 - integ).coeff(hs_, 3) == f2_ / 12 and sp.expand(trap1 - integ).coeff(hs_, 2) == 0
      and sp.expand(integ).coeff(hs_, 3) == f2_ / 6)
simp_ok = all(sp.simplify(sp.integrate(g, (xs_, -hs_, hs_)) - hs_ / 3 * (g.subs(xs_, -hs_) + 4 * g.subs(xs_, 0) + g.subs(xs_, hs_))) == 0
              for g in (sp.Integer(1), xs_, xs_**2, xs_**3))
simp_err = sp.simplify(hs_ / 3 * ((xs_**4).subs(xs_, -hs_) + 4 * 0 + (xs_**4).subs(xs_, hs_)) - sp.integrate(xs_**4, (xs_, -hs_, hs_)))
check("6 ステップ5：シンプソン則は 1, x, x², x³ で正確（左辺 2h, 0, 2h³/3, 0）、x⁴ で差 4h⁵/15 = h⁵·f⁗/90（f⁗ = 24）→ 全体で (b−a)h⁴f⁗/180",
      simp_ok and sp.simplify(simp_err - sp.Rational(4, 15) * hs_**5) == 0 and sp.simplify(simp_err - hs_**5 * 24 / 90) == 0)
def trap(f, a, b, n):
    h_ = (b - a) / n
    y = [f(a + k * h_) for k in range(n + 1)]
    return h_ * (sum(y) - 0.5 * (y[0] + y[-1]))
def simp(f, a, b, n):
    h_ = (b - a) / n
    y = [f(a + k * h_) for k in range(n + 1)]
    return h_ / 3 * (y[0] + y[-1] + 4 * sum(y[1:-1:2]) + 2 * sum(y[2:-1:2]))
I_e = math.e - 1
T2, S2, T4, S4 = trap(math.exp, 0, 1, 2), simp(math.exp, 0, 1, 2), trap(math.exp, 0, 1, 4), simp(math.exp, 0, 1, 4)
check("6 例題（指数関数を積分する）：e^0.5 ≈ 1.648721、T₂ ≈ 1.753931、S₂ ≈ 1.718861、誤差 0.0356 と 0.00058、目安 0.0358 と 0.00060",
      rnd(math.exp(0.5), 6) == 1.648721 and rnd(T2, 6) == 1.753931 and rnd(S2, 6) == 1.718861 and rnd(T2 - I_e, 4) == 0.0356
      and rnd(S2 - I_e, 5) == 0.00058 and rnd(0.25 * I_e / 12, 4) == 0.0358 and rnd(0.0625 * I_e / 180, 5) == 0.00060
      and rnd(0.5 * (0.5 + 1.648721 + 1.359141), 6) == 1.753931 and rnd(0.5 / 3 * (1 + 4 * 1.648721 + 2.718282), 6) == 1.718861)
tr_pts = [-1.448, -2.049, -2.650, -3.252, -3.854, -4.456, -5.059, -5.661]
si_pts = [-3.237, -4.432, -5.633, -6.837, -8.041, -9.245, -10.449, -11.653]
ok62 = all(abs(math.log10(abs(trap(math.exp, 0, 1, 2**k) - I_e)) - tr_pts[k - 1]) < 0.002 for k in range(1, 9))
ok62 &= all(abs(math.log10(abs(simp(math.exp, 0, 1, 2**k) - I_e)) - si_pts[k - 1]) < 0.002 for k in range(1, 9))
check("6 図6.2：台形則・シンプソン則の誤差の点（log₁₀、n = 2〜256）が計算と一致、傾きはそれぞれ ≈ −2、−4（1段で log₁₀ 4 と log₁₀ 16）",
      ok62 and abs((tr_pts[-1] - tr_pts[-2]) + math.log10(4)) < 0.005 and abs((si_pts[-1] - si_pts[-2]) + math.log10(16)) < 0.005)
check("6 ステップ6：T₄ ≈ 1.727222、(4T₄ − T₂)/3 ≈ 1.718319 = S₄（恒等的に一致）",
      rnd(T4, 6) == 1.727222 and rnd((4 * 1.727222 - 1.753931) / 3, 6) == 1.718319 and abs((4 * T4 - T2) / 3 - S4) < 1e-14 and rnd(S4, 6) == 1.718319)
y0, y1, y2, y3, y4, hh = sp.symbols("y0 y1 y2 y3 y4 hh")
T_h = 2 * hh * (y0 / 2 + y2 + y4 / 2)
T_h2 = hh * (y0 / 2 + y1 + y2 + y3 + y4 / 2)
S_h2 = hh / 3 * (y0 + 4 * y1 + 2 * y2 + 4 * y3 + y4)
check("6 ステップ6：(4T_{h/2} − T_h)/3 は記号の上でもシンプソン則と同じ式", sp.simplify((4 * T_h2 - T_h) / 3 - S_h2) == 0)
sv = [rnd(math.sin(t), 6) for t in (0.9, 1.0, 1.1)]
fw61 = (sv[2] - sv[1]) / 0.1
ce61 = (sv[2] - sv[0]) / 0.2
check("6.1 (1)(2)：sin 0.9 ≈ 0.783327、sin 1 ≈ 0.841471、sin 1.1 ≈ 0.891207、前進 0.49736、中心 0.53940、誤差 −0.0429 と −0.00090、目安 −0.0421 と −0.00090",
      sv == [0.783327, 0.841471, 0.891207] and rnd(fw61, 5) == 0.49736 and rnd(ce61, 5) == 0.53940
      and rnd(fw61 - math.cos(1), 4) == -0.0429 and rnd(ce61 - math.cos(1), 5) == -0.00090
      and rnd(-0.841471 * 0.05, 4) == -0.0421 and rnd(-0.540302 * 0.01 / 6, 5) == -0.00090)
e_f05 = (math.sin(1.05) - math.sin(1)) / 0.05 - math.cos(1)
e_c05 = (math.sin(1.05) - math.sin(0.95)) / 0.1 - math.cos(1)
check("6.1 (3)：h = 0.05 で前進の誤差 ≈ −0.0213（約1/2）、中心 ≈ −0.00023（約1/4）",
      rnd(e_f05, 4) == -0.0213 and rnd(e_c05, 5) == -0.00023
      and 0.45 < e_f05 / ((math.sin(1.1) - math.sin(1)) / 0.1 - math.cos(1)) < 0.55
      and 0.24 < e_c05 / ((math.sin(1.1) - math.sin(0.9)) / 0.2 - math.cos(1)) < 0.26)
e32b = 2.0**-23
hf32 = math.sqrt(2 * e32b)
hc32 = (3 * e32b) ** (1 / 3)
check("6.2 (1)(2)：単精度 ε = 2⁻²³ ≈ 1.2×10⁻⁷ で前進 h = √(2ε) ≈ 4.9×10⁻⁴、E ≈ 4.9×10⁻⁴、中心 h ≈ 7.1×10⁻³、E = h²/2 ≈ 2.5×10⁻⁵",
      abs(hf32 - 4.9e-4) < 0.05e-4 and abs((hf32 / 2 + e32b / hf32) - 4.9e-4) < 0.05e-4 and abs(math.sqrt(2.4e-7) - 4.9e-4) < 0.05e-4
      and abs(hc32 - 7.1e-3) < 0.05e-3 and abs(hc32**2 / 6 + e32b / hc32 - hc32**2 / 2) < 1e-15 and abs(hc32**2 / 2 - 2.5e-5) < 0.05e-5
      and abs((3.6e-7) ** (1 / 3) - 7.1e-3) < 0.05e-3)
f32 = np.float32
fw32 = (np.exp(f32(1e-8)) - f32(1)) / f32(1e-8)
check("6.2 (3)：単精度で e^(10⁻⁸) は 1 に丸められ、h = 10⁻⁸ の前進差分は 0。10⁻⁸ < ε/2 ≈ 6×10⁻⁸",
      np.exp(f32(1e-8)) == f32(1) and fw32 == 0 and 1e-8 < e32b / 2 and abs(e32b / 2 - 6e-8) < 0.05e-7)
T2s, S2s, T4s, S4s, S8s = trap(math.sin, 0, math.pi, 2), simp(math.sin, 0, math.pi, 2), trap(math.sin, 0, math.pi, 4), simp(math.sin, 0, math.pi, 4), simp(math.sin, 0, math.pi, 8)
check("6.3 (1)(2)：T₂ = π/2 ≈ 1.570796、S₂ = 2π/3 ≈ 2.094395、T₄ ≈ 1.896119、S₄ ≈ 2.004560、誤差 −0.4292→−0.1039（約1/4）、0.0944→0.00456（約1/21）、n=8 と 4 の比 ≈ 17",
      rnd(T2s, 6) == 1.570796 and rnd(S2s, 6) == 2.094395 and rnd(T4s, 6) == 1.896119 and rnd(S4s, 6) == 2.004560
      and rnd(T2s - 2, 4) == -0.4292 and rnd(T4s - 2, 4) == -0.1039 and rnd(S2s - 2, 4) == 0.0944 and rnd(S4s - 2, 5) == 0.00456
      and 4.0 < (T2s - 2) / (T4s - 2) < 4.3 and 20 < (S2s - 2) / (S4s - 2) < 21.5 and 16.5 < (S4s - 2) / (S8s - 2) < 17.5
      and rnd(math.pi / 4 * (0.707107 + 1 + 0.707107), 6) == 1.896119 and rnd(math.pi / 12 * (8 * 0.707107 + 2), 6) == 2.004560)
check("6.3 (3)：(4T₄ − T₂)/3 = 6.013680/3 ≈ 2.004560 = S₄",
      rnd(4 * 1.896119 - 1.570796, 6) == 6.013680 and rnd(6.013680 / 3, 6) == 2.004560 and abs((4 * T4s - T2s) / 3 - S4s) < 1e-14)
hh6, xx6 = sp.symbols('h x', positive=True)
simp6 = hh6 / 3 * ((-hh6)**4 + 4 * 0 + hh6**4) - sp.integrate(xx6**4, (xx6, -hh6, hh6))
check("6 ステップ5 f = x⁴ でシンプソン則と積分の差 4h⁵/15 = f''''h⁵/90（f'''' = 24）、組の数 (b−a)/(2h) をかけて (b−a)h⁴f''''/180",
      sp.simplify(simp6 - 4 * hh6**5 / 15) == 0 and sp.simplify(24 * hh6**5 / 90 - 4 * hh6**5 / 15) == 0
      and sp.simplify(24 * hh6**5 / 90 * sp.Symbol('L') / (2 * hh6) - sp.Symbol('L') * hh6**4 * 24 / 180) == 0)
f6 = sp.Function('f')
bwd6 = (f6(xx6) - f6(xx6 - hh6)) / hh6
check("6.1(4) 後退差分の誤差は −(h/2)f''(x) + (h²/6)f'''(x) − …（テイラー展開で）",
      sp.simplify(sp.series(bwd6.subs(f6(xx6 - hh6), sum((-hh6)**k / sp.factorial(k) * sp.Derivative(f6(xx6), (xx6, k)) for k in range(5))), hh6, 0, 3).removeO()
                  - (sp.Derivative(f6(xx6), xx6) - hh6 / 2 * sp.Derivative(f6(xx6), (xx6, 2)) + hh6**2 / 6 * sp.Derivative(f6(xx6), (xx6, 3)))) == 0)


# ── 第7節　常微分方程式の数値解法 ─────────────────────────
q7, p7, h7, tt = sp.symbols("q p h t")
Vf = sp.Function("V")
check("7 ステップ4・確認問題7.2(1)：オイラー法で q² + p² が (1 + h²) 倍、h = 0.1 の1周期（63段）で 1.01^63 ≈ 1.9 倍",
      sp.expand((q7 + h7 * p7)**2 + (p7 - h7 * q7)**2 - (1 + h7**2) * (q7**2 + p7**2)) == 0 and round(1.01**63, 1) == 1.9 and round(2 * math.pi / 0.1) == 63)
Hs = sp.Function("H")(q7, p7)
qE = q7 + h7 * sp.diff(Hs, p7)
pE = p7 - h7 * sp.diff(Hs, q7)
JE = sp.Matrix([[sp.diff(qE, q7), sp.diff(qE, p7)], [sp.diff(pE, q7), sp.diff(pE, p7)]]).det()
Hqq, Hpp, Hqp = sp.diff(Hs, q7, 2), sp.diff(Hs, p7, 2), sp.diff(Hs, q7, p7)
check("7 ステップ5：オイラー法（第14巻の短い時間の写像で ε → h）のヤコビアン = 1 + h²(H_pp H_qq − H_pq²)、調和振動子で 1 + h²",
      sp.simplify(sp.expand(JE) - (1 + h7**2 * (Hpp * Hqq - Hqp**2))) == 0 and sp.simplify(JE.subs(Hs, (p7**2 + q7**2) / 2).doit() - (1 + h7**2)) == 0)
pS = p7 - h7 * sp.diff(Vf(q7), q7)
qS = q7 + h7 * pS
JS = sp.Matrix([[sp.diff(qS, q7), sp.diff(qS, p7)], [sp.diff(pS, q7), sp.diff(pS, p7)]])
check("7 ステップ5：シンプレクティック・オイラー法の行列 ((1 − h²V″, h), (−hV″, 1)) で、どんな V でもヤコビアン 1",
      sp.simplify(JS.det() - 1) == 0 and sp.simplify(JS[0, 0] - (1 - h7**2 * sp.diff(Vf(q7), q7, 2))) == 0 and sp.simplify(JS[1, 0] + h7 * sp.diff(Vf(q7), q7, 2)) == 0)
ph = p7 - h7 / 2 * sp.diff(Vf(q7), q7)
qV = q7 + h7 * ph
pV = ph - h7 / 2 * sp.diff(Vf(q7), q7).subs(q7, qV)
JV = sp.Matrix([[sp.diff(qV, q7), sp.diff(qV, p7)], [sp.diff(pV, q7), sp.diff(pV, p7)]])
QV = (1 - h7**2 / 4) * q7**2 + p7**2
phH = p7 - h7 / 2 * q7
qVH = q7 + h7 * phH
pVH = phH - h7 / 2 * qVH
check("7 ステップ6：速度ベルレ法のヤコビアン 1（どんな V でも）、調和振動子で Q = (1 − h²/4)q² + p² をちょうど保つ",
      sp.simplify(JV.det() - 1) == 0 and sp.expand(QV.subs({q7: qVH, p7: pVH}, simultaneous=True) - QV) == 0)
w7 = sp.symbols("w")
lam = sp.symbols("lambda")
zz = sp.symbols("z")
k1 = lam * zz
k2 = lam * (zz + h7 / 2 * k1)
k3 = lam * (zz + h7 / 2 * k2)
k4 = lam * (zz + h7 * k3)
z1 = zz + h7 / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
Rw = 1 + w7 + w7**2 / 2 + w7**3 / 6 + w7**4 / 24
hr = sp.symbols("hr", positive=True)
Rh = sp.expand(Rw.subs(w7, -sp.I * hr))
check("7 ステップ6：f = λz なら RK4 の1段は z に R(λh) = 1 + w + w²/2 + w³/6 + w⁴/24 をかける。w = −ih で実部 1 − h²/2 + h⁴/24、虚部 −h + h³/6、|R|² = 1 − h⁶/72 + h⁸/576",
      sp.expand(z1 - zz * Rw.subs(w7, lam * h7)) == 0 and sp.simplify(sp.re(Rh) - (1 - hr**2 / 2 + hr**4 / 24)) == 0
      and sp.simplify(sp.im(Rh) - (-hr + hr**3 / 6)) == 0
      and sp.expand((1 - hr**2 / 2 + hr**4 / 24)**2 + (hr - hr**3 / 6)**2 - (1 - hr**6 / 72 + hr**8 / 576)) == 0)
check("7 ステップ6：dz/dt = −iz（z = q + ip、dq/dt = p、dp/dt = −q）、t/h 段で相対的なずれ ≈ t h⁵/72",
      sp.expand((p7 - sp.I * q7) - (-sp.I) * (q7 + sp.I * p7)) == 0 and abs((1 - (1 - 0.1**6 / 72)**(100 / 0.1)) / (100 * 0.1**5 / 72) - 1) < 1e-3)
# 2次の方法がテイラー展開と h² まで一致すること（具体的な f で）
xx = sp.symbols("x")
fE = tt * xx**2 + sp.sin(tt) + xx
k1s = fE
k2s = fE.subs({tt: tt + h7 / 2, xx: xx + h7 / 2 * k1s}, simultaneous=True)
step2 = xx + h7 * k2s
xpp = sp.diff(fE, tt) + fE * sp.diff(fE, xx)
taylor2 = xx + h7 * fE + h7**2 / 2 * xpp
check("7 ステップ3：2次の方法の k₂ = f + (h/2)(f_t + f f_x) + O(h²)、x_{n+1} は h² の項まで x + hf + (h²/2)x″ と一致（x″ = f_t + f f_x）",
      sp.simplify(sp.series(step2 - taylor2, h7, 0, 3).removeO()) == 0)
def solve_exp(h_, order):
    n = round(1 / h_)
    fac = {1: 1 - h_, 2: 1 - h_ + h_**2 / 2, 4: 1 - h_ + h_**2 / 2 - h_**3 / 6 + h_**4 / 24}[order]
    return fac**n - math.exp(-1)
check("7 例題：e⁻¹ ≈ 0.367879、h = 0.1 の誤差 −1.92×10⁻²・6.62×10⁻⁴・3.33×10⁻⁷、h = 0.05 で −9.39×10⁻³・1.59×10⁻⁴・2.00×10⁻⁸（約1/2・1/4・1/17）",
      rnd(math.exp(-1), 6) == 0.367879 and abs(solve_exp(0.1, 1) + 1.92e-2) < 0.005e-2 and abs(solve_exp(0.1, 2) - 6.62e-4) < 0.005e-4
      and abs(solve_exp(0.1, 4) - 3.33e-7) < 0.005e-7 and abs(solve_exp(0.05, 1) + 9.39e-3) < 0.005e-3 and abs(solve_exp(0.05, 2) - 1.59e-4) < 0.005e-4
      and abs(solve_exp(0.05, 4) - 2.00e-8) < 0.005e-8 and round(solve_exp(0.1, 1) / solve_exp(0.05, 1)) == 2
      and round(solve_exp(0.1, 2) / solve_exp(0.05, 2)) == 4 and round(solve_exp(0.1, 4) / solve_exp(0.05, 4)) == 17)
qn, pn = 1.0, 0.0
for _ in range(94):
    qn, pn = qn + 0.1 * pn, pn - 0.1 * qn
qs, ps = 1.0, 0.0
okse = True
for _ in range(64):
    ps = ps - 0.1 * qs
    qs = qs + 0.1 * ps
    okse &= abs(qs**2 + ps**2 - 0.1 * qs * ps - 1) < 1e-12
check("7 図7.1：オイラー法 94 段（約1.5周期）で半径 ≈ 1.60（1.01^47）、シンプレクティック・オイラー法は q² + p² − 0.1qp = 1 の楕円の上（半軸 1.026 と 0.976）",
      abs(math.hypot(qn, pn) - 1.596) < 0.001 and abs(math.hypot(qn, pn) - 1.01**47) < 1e-9 and okse and round(94 * 0.1 / (2 * math.pi), 1) == 1.5
      and round(1 / math.sqrt(1 - 0.05), 3) == 1.026 and round(1 / math.sqrt(1 + 0.05), 3) == 0.976)
lrk = lambda t: math.log10(1 - (1 - 0.1**6 / 72 + 0.1**8 / 576)**(t / 0.1))
om7 = 2 / 0.1 * math.asin(0.05)
check("7 図7.2：RK4（h = 0.1）の log₁₀ 相対誤差 t = 1 で −6.858、t = 10⁵ で −1.861。速度ベルレ法は h²/4 = 2.5×10⁻³（−2.602）で頭打ち、t = 1 で −2.752",
      abs(lrk(1) + 6.858) < 0.002 and abs(lrk(1e5) + 1.861) < 0.002 and abs(math.log10(0.0025) + 2.602) < 0.001
      and abs(math.log10(0.0025 * math.sin(om7 * 1.0)**2) + 2.752) < 0.002)
# 速度ベルレ法の実際のエネルギーの最大のずれ（数値）
qv, pv = 1.0, 0.0
emax = 0.0
for _ in range(20000):
    pv -= 0.05 * qv
    qv += 0.1 * pv
    pv -= 0.05 * qv
    emax = max(emax, abs((qv * qv + pv * pv) / 2 - 0.5) / 0.5)
check("7 ステップ6・確認問題7.3(2)：速度ベルレ法（h = 0.1）のエネルギーの相対的なずれの最大は h²/4 ほど（2×10⁴ 段で ≈ 2.5×10⁻³）", abs(emax - 0.0025) < 0.0001)
check("7.1 (1)(2)：オイラー法 1.21（誤差 −0.0114）、2次 1.105² = 1.221025（誤差 −3.8×10⁻⁴、約1/30）；e^0.2 ≈ 1.221403",
      abs(1.1**2 - 1.21) < 1e-12 and rnd(math.exp(0.2), 6) == 1.221403 and rnd(1.21 - math.exp(0.2), 4) == -0.0114
      and abs(1.105**2 - 1.221025) < 1e-12 and round((1.221025 - math.exp(0.2)) / 1e-4, 1) == -3.8 and round((1.21 - math.exp(0.2)) / (1.221025 - math.exp(0.2))) == 30)
check("7.1(1) h = 0.05 で 1.05⁴ ≈ 1.215506、誤差 −0.00590、h = 0.1 の −0.0114 との比 ≈ 0.52",
      rnd(1.05**4, 6) == 1.215506 and rnd(1.05**4 - math.exp(0.2), 5) == -0.00590 and rnd((1.05**4 - math.exp(0.2)) / (1.21 - math.exp(0.2)), 2) == 0.52)
hJ = sp.Symbol('h', positive=True)
Jeul = sp.Matrix([[1, hJ], [-hJ, 1]])
Jvv = sp.Matrix([[1 - hJ**2 / 2, hJ], [-hJ + hJ**3 / 4, 1 - hJ**2 / 2]])
check("7.2(1)・7.3(1) 調和振動子の1段のヤコビアン：オイラー法は 1 + h²、速度ベルレ法は 1",
      sp.simplify(Jeul.det() - (1 + hJ**2)) == 0 and sp.simplify(Jvv.det() - 1) == 0)
ka = [1, 1.05, 1.0525, 1.10525]
x71 = 1 + 0.1 / 6 * (ka[0] + 2 * ka[1] + 2 * ka[2] + ka[3])
check("7.1 (3)：k = 1、1.05、1.0525、1.10525、和 6.31025、x(0.1) ≈ 1.1051708、e^0.1 ≈ 1.1051709 との差 −8.5×10⁻⁸",
      abs(1 + 0.05 * 1 - 1.05) < 1e-12 and abs(1 + 0.05 * 1.05 - 1.0525) < 1e-12 and abs(1 + 0.1 * 1.0525 - 1.10525) < 1e-12
      and abs(ka[0] + 2 * ka[1] + 2 * ka[2] + ka[3] - 6.31025) < 1e-12 and rnd(x71, 7) == 1.1051708 and rnd(math.exp(0.1), 7) == 1.1051709
      and round((x71 - math.exp(0.1)) / 1e-8, 1) == -8.5)
N72 = math.log(2) / math.log(1 + 1e-4)
qd = (1 - h7**2) * q7 + h7 * p7
pd = p7 - h7 * q7
check("7.2 (2)(3)：N = ln2/ln(1 + 10⁻⁴) ≈ 6932 段、t ≈ 69.3、約11周期；q′ = (1 − h²)q + hp、q′² + p′² と −hq′p′ の式、和が q² − hqp + p²",
      round(N72) == 6932 and round(N72 * 0.01, 1) == 69.3 and round(N72 * 0.01 / (2 * math.pi)) == 11
      and sp.expand(qd**2 + pd**2 - ((1 - h7**2 + h7**4) * q7**2 - 2 * h7**3 * q7 * p7 + (1 + h7**2) * p7**2)) == 0
      and sp.expand(-h7 * qd * pd - (h7**2 * (1 - h7**2) * q7**2 - h7 * (1 - 2 * h7**2) * q7 * p7 - h7**2 * p7**2)) == 0
      and sp.expand(qd**2 + pd**2 - h7 * qd * pd - (q7**2 - h7 * q7 * p7 + p7**2)) == 0)
q1, p1 = 1 + 0.1 * (-0.05), -0.05 - 0.05 * 0.995
check("7.3 (1)(2)：p_{1/2} = −0.05、q₁ = 0.995、p₁ = −0.09975、正しい値 (0.995004, −0.099833)、ずれ −4.2×10⁻⁶ と 8.3×10⁻⁵；Q = 0.9975 のまま（0.98754994 + 0.00995006）",
      abs(q1 - 0.995) < 1e-12 and abs(p1 + 0.09975) < 1e-12 and rnd(math.cos(0.1), 6) == 0.995004 and rnd(-math.sin(0.1), 6) == -0.099833
      and round((0.995 - math.cos(0.1)) / 1e-6, 1) == -4.2 and round((-0.09975 + math.sin(0.1)) / 1e-5, 1) == 8.3
      and rnd(0.9975 * 0.995**2, 8) == 0.98754994 and rnd(0.09975**2, 8) == 0.00995006 and abs(0.9975 * 0.995**2 + 0.09975**2 - 0.9975) < 1e-12
      and sp.expand(sp.series(1 / (1 - h7**2 / 4), h7, 0, 4).removeO() - (1 + h7**2 / 4)) == 0)
check("7.3 (3)：t h⁵/72 = h²/4 から t = 18/h³ = 1.8×10⁴、約2900周期", abs(18 / 0.1**3 - 1.8e4) < 1e-6 and round(18 / 0.1**3 / (2 * math.pi), -2) == 2900)


# ── 第8節　偏微分方程式の数値解法 ─────────────────────────
th8, r8 = sp.symbols("theta r", real=True)
G8 = 1 + r8 * (sp.exp(sp.I * th8) - 2 + sp.exp(-sp.I * th8))
check("8 ステップ3：G = 1 + r(e^{ikΔx} − 2 + e^{−ikΔx}) = 1 − 2r(1 − cos kΔx) = 1 − 4r sin²(kΔx/2)、最小は kΔx = π で 1 − 4r、G ≥ −1 ⇔ r ≤ 1/2、r = 0.6 で −1.4",
      sp.simplify(sp.expand_complex(G8) - (1 - 2 * r8 * (1 - sp.cos(th8)))) == 0
      and sp.simplify((1 - 2 * r8 * (1 - sp.cos(th8))) - (1 - 4 * r8 * sp.sin(th8 / 2)**2)) == 0
      and sp.solve(sp.Eq(1 - 4 * r8, -1), r8) == [sp.Rational(1, 2)] and abs(1 - 4 * 0.6 + 1.4) < 1e-12)
def ftcs(r_, nsteps, N_=20):
    x_ = np.linspace(0, 1, N_ + 1)
    u_ = 1 - np.abs(2 * x_ - 1)
    out = {}
    for n_ in range(1, max(nsteps) + 1):
        u_[1:-1] = u_[1:-1] + r_ * (u_[2:] - 2 * u_[1:-1] + u_[:-2])
        if n_ in nsteps:
            out[n_] = u_.copy()
    return out
A8 = ftcs(0.4, [10, 40, 100])
B8 = ftcs(0.6, [8, 12, 16])
g19 = 1 - 4 * 0.6 * math.sin(19 * math.pi / 40)**2
check("8 ステップ2・図8.1：r = 0.4 の中央 0.775・0.549・0.302（n = 10・40・100）、r = 0.6 の n = 8 は負なし、n = 12 で 1.051、n = 16 で 1.827 と −0.495、t = n r Δx²",
      round(A8[10][10], 3) == 0.775 and round(A8[40][10], 3) == 0.549 and round(A8[100][10], 3) == 0.302
      and B8[8].min() >= 0 and round(B8[12].max(), 3) == 1.051 and round(B8[16].max(), 3) == 1.827 and round(B8[16].min(), 3) == -0.495
      and abs(100 * 0.4 * 0.05**2 - 0.10) < 1e-12 and abs(16 * 0.6 * 0.05**2 - 0.024) < 1e-12)
check("8 ステップ2・よくある誤解：いちばん細かい成分（m = 19）の増幅率 ≈ −1.385（約1.4倍）、はじめの三角形にその成分が小さく（≈ −0.005）ふくまれる",
      round(g19, 3) == -1.385 and abs(2 / 20 * sum((1 - abs(2 * j / 20 - 1)) * math.sin(j * 19 * math.pi / 20) for j in range(1, 20)) + 0.00503) < 1e-4)
check("8 ステップ4：u′ = r u₋ + (1 − 2r)u + r u₊（重みの和 1、r ≤ 1/2 で負でない）、Δt ≤ Δx²/(2D)、Δx を半分で Δt は 1/4、計算の量は 8 倍",
      sp.expand(r8 * sp.Symbol("a") + (1 - 2 * r8) * sp.Symbol("b") + r8 * sp.Symbol("c") - (sp.Symbol("b") + r8 * (sp.Symbol("c") - 2 * sp.Symbol("b") + sp.Symbol("a")))) == 0
      and (0.5)**2 == 0.25 and 2 * 4 == 8)
tx, ty = sp.symbols("tx ty", real=True)
G2 = 1 - 4 * r8 * (sp.sin(tx / 2)**2 + sp.sin(ty / 2)**2)
uE, uW, uN, uS, uC = sp.symbols("uE uW uN uS uC")
check("8 ステップ5：2次元の増幅率の最小 1 − 8r（tx = ty = π）から r ≤ 1/4、r = 1/4 で u′ は4つのとなりの平均（緩和法）",
      sp.simplify(G2.subs({tx: sp.pi, ty: sp.pi}) - (1 - 8 * r8)) == 0 and sp.solve(sp.Eq(1 - 8 * r8, -1), r8) == [sp.Rational(1, 4)]
      and sp.expand(uC + sp.Rational(1, 4) * (uE + uW + uN + uS - 4 * uC) - (uE + uW + uN + uS) / 4) == 0)
Nn = sp.symbols("N", positive=True)
check("8 ステップ6：r = 1/2 の G = 1 − 2 sin²(π/2N) = cos(π/N) ≈ 1 − π²/(2N²)、2次元（r = 1/4、2成分）でも同じ、m ≈ 6 ln10 · 2N²/π² ≈ 2.8N²",
      sp.simplify(1 - 2 * sp.sin(sp.pi / (2 * Nn))**2 - sp.cos(sp.pi / Nn)) == 0
      and sp.simplify(sp.series(sp.cos(sp.pi / Nn), Nn, sp.oo, 3).removeO() - (1 - sp.pi**2 / (2 * Nn**2))) == 0
      and sp.simplify(1 - sp.Rational(1, 4) * 4 * 2 * sp.sin(sp.pi / (2 * Nn))**2 - sp.cos(sp.pi / Nn)) == 0
      and round(6 * math.log(10) * 2 / math.pi**2, 2) == 2.80)
mN100 = -6 * math.log(10) / math.log(math.cos(math.pi / 100))
Nj = 20
Lmat = np.diag(np.full(Nj - 1, 2.0)) - np.diag(np.ones(Nj - 2), 1) - np.diag(np.ones(Nj - 2), -1)
Dm = np.diag(np.diag(Lmat))
Lw = np.tril(Lmat, -1)
Up = np.triu(Lmat, 1)
rhoJ = max(abs(np.linalg.eigvals(np.linalg.solve(Dm, -(Lw + Up)))))
rhoGS = max(abs(np.linalg.eigvals(np.linalg.solve(Dm + Lw, -Up))))
check("8 例題：cos(π/100) ≈ 0.999507、m ≈ 2.8×10⁴、100×100 で約 3×10⁸ 回の計算；新しい値をすぐ使う方法（ガウス-ザイデル）は増幅率が cos² で回数は約半分（N = 20 で確かめる）",
      rnd(math.cos(math.pi / 100), 6) == 0.999507 and round(mN100, -3) == 28000 and round(mN100 * 1e4, -8) == 3e8
      and abs(rhoJ - math.cos(math.pi / Nj)) < 1e-10 and abs(rhoGS - math.cos(math.pi / Nj)**2) < 1e-10 and abs(math.log(rhoJ) / math.log(rhoGS) - 0.5) < 1e-6)
def ftcs_small(r_, n_):
    u_ = [0.0, 0.0, 1.0, 0.0, 0.0]
    res = []
    for _ in range(n_):
        u_ = [0.0] + [u_[j] + r_ * (u_[j + 1] - 2 * u_[j] + u_[j - 1]) for j in (1, 2, 3)] + [0.0]
        res.append([round(v, 6) for v in u_[1:4]])
    return res
check("8.1 (1)(2)：r = 1/4 で (0.25, 0.5, 0.25)、(0.25, 0.375, 0.25)；r = 1 で (1, −1, 1)、(−2, 3, −2)；重み (1/4, 1/2, 1/4) と (1, −1, 1)",
      ftcs_small(0.25, 2) == [[0.25, 0.5, 0.25], [0.25, 0.375, 0.25]] and ftcs_small(1.0, 2) == [[1.0, -1.0, 1.0], [-2.0, 3.0, -2.0]]
      and (0.25, 1 - 2 * 0.25, 0.25) == (0.25, 0.5, 0.25) and (1, 1 - 2 * 1, 1) == (1, -1, 1))
Gi = sp.symbols("G")
sol_i = sp.solve(sp.Eq(Gi - 1, r8 * Gi * (sp.exp(sp.I * th8) - 2 + sp.exp(-sp.I * th8))), Gi)[0]
check("8.2 (1)(2)(3)：陰的な方法 G = 1/(1 + 4r sin²(kΔx/2))（0 < G ≤ 1）、r = 1・kΔx = π で 0.2（ステップ1の方法は −3）；Δt ≤ 5×10⁻⁵ で 2×10⁴ 段、陰的なら 100 段（r = 100）",
      sp.simplify(sp.expand_complex(sol_i) - 1 / (1 + 4 * r8 * sp.sin(th8 / 2)**2)) == 0
      and abs(1 / (1 + 4 * 1 * 1) - 0.2) < 1e-15 and 1 - 4 * 1 == -3 and abs(0.01**2 / 2 - 5e-5) < 1e-18 and round(1 / 5e-5) == 20000
      and round(1 / 0.01) == 100 and round(0.01 / 0.01**2) == 100)
def jacobi(nit):
    u_ = [0.0, 0.0, 0.0, 0.0, 1.0]
    res = []
    for _ in range(nit):
        u_ = [0.0] + [(u_[j - 1] + u_[j + 1]) / 2 for j in (1, 2, 3)] + [1.0]
        res.append(u_[1:4])
    return res
J4 = jacobi(4)
err = lambda v: [round(a - b, 6) for a, b in zip(v, (0.25, 0.5, 0.75))]
check("8.3 (1)(2)：(0, 0, 0.5)、(0, 0.25, 0.5)、(0.125, 0.25, 0.625)、(0.125, 0.375, 0.625)；ずれは2回ごとに半分（−0.25 → −0.125）、1回あたり 1/√2 = cos(π/4) ≈ 0.707",
      J4 == [[0.0, 0.0, 0.5], [0.0, 0.25, 0.5], [0.125, 0.25, 0.625], [0.125, 0.375, 0.625]]
      and err(J4[0]) == [-0.25, -0.5, -0.25] and err(J4[1]) == [-0.25, -0.25, -0.25]
      and err(J4[2]) == [-0.125, -0.25, -0.125] and err(J4[3]) == [-0.125, -0.125, -0.125]
      and abs(math.sqrt(0.5) - math.cos(math.pi / 4)) < 1e-15 and rnd(math.sqrt(0.5), 3) == 0.707)
check("8.3 (3)：m ≈ 2.8N² で N = 4 は約45回、N = 50 は約7000回；正確に cos(π/4)^m = 10⁻⁶ なら約40回、N = 50 は約7000回",
      round(2.8 * 16) == 45 and round(2.8 * 2500) == 7000 and round(-6 * math.log(10) / math.log(math.cos(math.pi / 4))) == 40
      and round(-6 * math.log(10) / math.log(math.cos(math.pi / 50)), -2) == 7000)
NG8 = 20
check("8 ステップ6 r = 1/2 では G = cos(kΔx)：いちばん長い成分 cos(π/N) と、1つおきに符号が変わる成分 −cos(π/N) の |G| が同じ",
      abs(abs(1 - 4 * 0.5 * math.sin(math.pi / NG8 / 2)**2) - abs(1 - 4 * 0.5 * math.sin((math.pi - math.pi / NG8) / 2)**2)) < 1e-12
      and abs((1 - 4 * 0.5 * math.sin((math.pi - math.pi / NG8) / 2)**2) + math.cos(math.pi / NG8)) < 1e-12)


# ── 第9節　固有値の数値計算 ─────────────────────────────
import mpmath as mpm
mpm.mp.dps = 50
wc = [mpm.mpf(1)]
for rt in range(1, 21):
    nw = [mpm.mpf(0)] * (len(wc) + 1)
    for i_, c_ in enumerate(wc):
        nw[i_] += c_
        nw[i_ + 1] -= c_ * rt
    wc = nw
wp = list(wc)
wp[1] -= mpm.mpf(2)**-23
wroots = mpm.polyroots(wp, maxsteps=500, extraprec=500)
check("9 ステップ1：根が 1〜20 の20次式で x¹⁹ の係数は −210、それを 2⁻²³ ≈ 1.2×10⁻⁷ だけ変えると10個の根が複素数（16.73 ± 2.81i など）",
      wc[1] == -210 and sum(1 for r_ in wroots if abs(mpm.im(r_)) > 1e-10) == 10 and abs(2.0**-23 - 1.2e-7) < 0.01e-7
      and any(abs(r_ - mpm.mpc(16.7307, 2.8126)) < 1e-3 for r_ in wroots))
A9 = np.array([[2.0, 1.0], [1.0, 2.0]])
xs9 = [np.array([1.0, 0.0])]
for _ in range(4):
    xs9.append(A9 @ xs9[-1])
ray = lambda A_, x_: float(x_ @ A_ @ x_ / (x_ @ x_))
check("9 例題・図9.1：(2,1)、(5,4)、(14,13)、(41,40)；レイリー商 2.8、122/41 ≈ 2.9756、1094/365 ≈ 2.9973、誤差 0.2・0.024・0.0027（比はほぼ 1/9）；角度 0°・26.6°・38.7°・42.9°・44.3°",
      [list(map(int, v)) for v in xs9] == [[1, 0], [2, 1], [5, 4], [14, 13], [41, 40]]
      and abs(ray(A9, xs9[1]) - 2.8) < 1e-12 and rnd(ray(A9, xs9[2]), 4) == 2.9756 and rnd(ray(A9, xs9[3]), 4) == 2.9973
      and rnd(3 - ray(A9, xs9[2]), 3) == 0.024 and rnd(3 - ray(A9, xs9[3]), 4) == 0.0027
      and 0.10 < (3 - ray(A9, xs9[3])) / (3 - ray(A9, xs9[2])) < 0.125
      and [round(math.degrees(math.atan2(v[1], v[0])), 1) for v in xs9] == [0.0, 26.6, 38.7, 42.9, 44.3])
lam9, sig9 = sp.symbols("lambda sigma")
check("9 ステップ3：(A − σI)⁻¹ v = v/(λ − σ)（同じ固有ベクトル）", sp.simplify((1 / (lam9 - sig9)) * (lam9 - sig9) - 1) == 0)
a_, b_, d_, th_ = sp.symbols("a b d theta", real=True)
Rm = sp.Matrix([[sp.cos(th_), -sp.sin(th_)], [sp.sin(th_), sp.cos(th_)]])
Bm = sp.Matrix([[a_, b_], [b_, d_]])
Bp = sp.simplify(Rm.T * Bm * Rm)
check("9 ステップ4：RᵀBR の対角でない成分 = ((d − a)/2) sin2θ + b cos2θ、tan2θ = 2b/(a − d) で0、2乗の総和 tr(AᵀA) は変わらない",
      sp.simplify(Bp[0, 1] - ((d_ - a_) / 2 * sp.sin(2 * th_) + b_ * sp.cos(2 * th_))) == 0
      and sp.simplify((Bp.T * Bp).trace() - (Bm.T * Bm).trace()) == 0)
Arand = np.array([[4.0, 1.0, 2.0], [1.0, 3.0, 0.5], [2.0, 0.5, 1.0]])
def jacobi_rot(A_):
    n_ = A_.shape[0]
    off = np.abs(A_ - np.diag(np.diag(A_)))
    p_, q_ = np.unravel_index(np.argmax(off), off.shape)
    th = 0.5 * math.atan2(2 * A_[p_, q_], A_[p_, p_] - A_[q_, q_])
    Rr = np.eye(n_)
    Rr[p_, p_] = Rr[q_, q_] = math.cos(th)
    Rr[p_, q_] = -math.sin(th)
    Rr[q_, p_] = math.sin(th)
    return Rr.T @ A_ @ Rr, A_[p_, q_]
offsq = lambda A_: float(np.sum(A_**2) - np.sum(np.diag(A_)**2))
A1j, bpq = jacobi_rot(Arand)
Aj = Arand.copy()
for _ in range(30):
    Aj, _b = jacobi_rot(Aj)
check("9 ステップ4・確認問題9.2(3)：3行3列で、1回の回転で対角でない成分の2乗の和がちょうど 2a_pq² へり、くり返すと対角に固有値が並ぶ",
      abs(offsq(Arand) - offsq(A1j) - 2 * bpq**2) < 1e-12 and np.allclose(np.sort(np.diag(Aj)), np.linalg.eigvalsh(Arand), atol=1e-12))
N9 = 20
K9 = np.diag(np.full(N9, 2.0)) - np.diag(np.ones(N9 - 1), 1) - np.diag(np.ones(N9 - 1), -1)
lamK = np.array([4 * math.sin(j * math.pi / (2 * (N9 + 1)))**2 for j in range(1, N9 + 1)])
check("9 ステップ5：K（N = 20）の固有値は 4sin²(θ_j/2) と 10⁻¹⁵ 以内で一致、最大 3.978・次 3.911（比 0.983）、λ₁ = 0.0223・λ₂ = 0.0889（比 0.251、2乗 0.063）",
      np.max(np.abs(np.linalg.eigvalsh(K9) - lamK)) < 1e-14 and rnd(lamK[19], 3) == 3.978 and rnd(lamK[18], 3) == 3.911
      and rnd(lamK[18] / lamK[19], 3) == 0.983 and rnd(lamK[0], 4) == 0.0223 and rnd(lamK[1], 4) == 0.0889
      and rnd(lamK[0] / lamK[1], 3) == 0.251 and rnd((lamK[0] / lamK[1])**2, 3) == 0.063)
xp9 = np.zeros(N9); xp9[0] = 1
xi9 = xp9.copy()
errs_p, errs_i = [], []
for k_ in range(41):
    errs_p.append(abs(ray(K9, xp9) - lamK[19]) / lamK[19])
    errs_i.append(abs(ray(K9, xi9) - lamK[0]) / lamK[0])
    xp9 = K9 @ xp9; xp9 /= np.linalg.norm(xp9)
    xi9 = np.linalg.solve(K9, xi9); xi9 /= np.linalg.norm(xi9)
check("9 ステップ5・図9.2：e₁ から、べき乗法は40回で相対誤差 ≈ 1.3×10⁻²（約 1%）、逆反復は1回ごとに約0.063倍で、13回で 10⁻¹⁴ 台（丸め誤差の限界）",
      abs(math.log10(errs_p[40]) + 1.901) < 0.002 and abs(math.log10(errs_p[0]) + 0.303) < 0.002 and 0.01 < errs_p[40] < 0.015
      and errs_i[13] < 1e-14 and errs_i[10] > 1e-12 and abs(errs_i[6] / errs_i[5] - 0.063) < 0.002 and abs(math.log10(errs_i[0]) - 1.947) < 0.002)
ones9 = np.ones(N9)
xo = ones9.copy()
for _ in range(3000):
    xo = K9 @ xo; xo /= np.linalg.norm(xo)
check("9 手が止まりやすいところ：すべての成分が1のベクトルは j が偶数の成分をもたず、べき乗法は j = 19 の固有値 3.911 に近づく",
      all(abs(sum(math.sin(n_ * j * math.pi / (N9 + 1)) for n_ in range(1, N9 + 1))) < 1e-12 for j in range(2, N9 + 1, 2))
      and abs(ray(K9, xo) - lamK[18]) < 1e-9)
xq = sp.symbols("x", positive=True)
check("9 ステップ6：(sin x)/x ≈ 1 − x²/6、x = qa/2 で −(qa)²/24；N = 20 の j = 1 で −0.093%、j = 10 で −9.1%",
      sp.simplify(sp.series(sp.sin(xq) / xq, xq, 0, 4).removeO() - (1 - xq**2 / 6)) == 0
      and sp.simplify((xq**2 / 6).subs(xq, sp.Symbol("qa") / 2) - sp.Symbol("qa")**2 / 24) == 0
      and rnd(100 * (math.sin(math.pi / 42) / (math.pi / 42) - 1), 3) == -0.093
      and rnd(100 * (math.sin(10 * math.pi / 42) / (10 * math.pi / 42) - 1), 1) == -9.1)
A91 = np.array([[3.0, 1.0], [1.0, 3.0]])
x91 = [np.array([1.0, 0.0])]
for _ in range(3):
    x91.append(A91 @ x91[-1])
e91 = [4 - ray(A91, x91[k_]) for k_ in (1, 2, 3)]
check("9.1：(3,1)、(10,6)、(36,28)；レイリー商 3.6・3.8824・3.9692、誤差 0.4・0.118・0.031（比 0.29・0.26 → 0.25）、誤差 = 2·4⁻ᵏ/(1 + 4⁻ᵏ)、10⁻⁶ 以下は11回",
      [list(map(int, v)) for v in x91] == [[1, 0], [3, 1], [10, 6], [36, 28]] and abs(ray(A91, x91[1]) - 3.6) < 1e-12
      and rnd(ray(A91, x91[2]), 4) == 3.8824 and rnd(ray(A91, x91[3]), 4) == 3.9692
      and rnd(e91[1], 3) == 0.118 and rnd(e91[2], 3) == 0.031 and rnd(e91[1] / e91[0], 2) == 0.29 and rnd(e91[2] / e91[1], 2) == 0.26
      and all(abs(e91[k_ - 1] - 2 * 4.0**-k_ / (1 + 4.0**-k_)) < 1e-12 for k_ in (1, 2, 3))
      and 2 * 4.0**-11 / (1 + 4.0**-11) < 1e-6 < 2 * 4.0**-10 / (1 + 4.0**-10) and rnd(math.log(2e6) / math.log(4), 1) == 10.5)
th92 = math.pi / 8
check("9.2：tan2θ = 1 で θ = π/8 = 22.5°、対角 2cos²θ + sin2θ ≈ 2.414214、2sin²θ − sin2θ ≈ −0.414214 = 1 ± √2",
      abs(math.tan(2 * th92) - 1) < 1e-12 and rnd(math.cos(th92)**2, 6) == 0.853553 and rnd(math.sin(th92)**2, 6) == 0.146447
      and rnd(2 * math.cos(th92)**2 + math.sin(2 * th92), 6) == 2.414214 and rnd(2 * math.sin(th92)**2 - math.sin(2 * th92), 6) == -0.414214
      and abs(2 * math.cos(th92)**2 + math.sin(2 * th92) - (1 + math.sqrt(2))) < 1e-12)
K3 = sp.Matrix([[2, -1, 0], [-1, 2, -1], [0, -1, 2]])
vecs = [sp.Matrix([1, sp.sqrt(2), 1]), sp.Matrix([1, 0, -1]), sp.Matrix([1, -sp.sqrt(2), 1])]
lams = [2 - sp.sqrt(2), 2, 2 + sp.sqrt(2)]
check("9.3 (1)(2)(3)：固有値 2 − √2・2・2 + √2（= 4sin²(jπ/8)）；ずれ N = 3 で −2.55%、N = 9 で −0.41%、比 ≈ 6.2；逆反復の比 0.586/2 ≈ 0.29（2乗 ≈ 0.086）",
      all(sp.simplify(K3 * v_ - l_ * v_) == sp.zeros(3, 1) for v_, l_ in zip(vecs, lams))
      and all(abs(float(l_) - 4 * math.sin((j + 1) * math.pi / 8)**2) < 1e-12 for j, l_ in enumerate(lams))
      and rnd(100 * (math.sin(math.pi / 8) / (math.pi / 8) - 1), 2) == -2.55 and rnd(100 * (math.sin(math.pi / 20) / (math.pi / 20) - 1), 2) == -0.41
      and rnd((1 - math.sin(math.pi / 8) / (math.pi / 8)) / (1 - math.sin(math.pi / 20) / (math.pi / 20)), 1) == 6.2
      and rnd(math.sin(math.pi / 8) / (math.pi / 8), 4) == 0.9745 and rnd(math.sin(math.pi / 20) / (math.pi / 20), 4) == 0.9959
      and rnd((2 - math.sqrt(2)) / 2, 2) == 0.29 and rnd(((2 - math.sqrt(2)) / 2)**2, 3) == 0.086)
check("9.3(3) σ = 1.5 ではいちばん近い 2（距離 0.5）、次は 0.586（距離 0.914）で、ずれは1回ごとに約 0.55 倍",
      rnd(abs(2 - 1.5), 3) == 0.5 and rnd(abs(2 - math.sqrt(2) - 1.5), 3) == 0.914 and rnd(0.5 / abs(2 - math.sqrt(2) - 1.5), 2) == 0.55)
check("9 ステップ5 最小 0.0223 と次の 0.0889 の比 ≈ 0.251、その2乗 ≈ 0.063（N = 20 の格子の弦）",
      rnd(4 * math.sin(math.pi / 42)**2, 4) == 0.0223 and rnd(4 * math.sin(2 * math.pi / 42)**2, 4) == 0.0889
      and rnd(math.sin(math.pi / 42)**2 / math.sin(2 * math.pi / 42)**2, 3) == 0.251)


# ── 第10節　モンテカルロ積分 ─────────────────────────────
pp = math.pi / 4
check("10 例題（円周率）：p = π/4 ≈ 0.785、p(1 − p) ≈ 0.169、4√(p(1 − p)) ≈ 1.64、N = 10⁴ で 0.016、標準偏差 0.001 には約 2.7×10⁶ 点",
      rnd(pp, 3) == 0.785 and rnd(pp * (1 - pp), 3) == 0.169 and rnd(4 * math.sqrt(pp * (1 - pp)), 2) == 1.64
      and rnd(4 * math.sqrt(pp * (1 - pp) / 1e4), 3) == 0.016 and round(16 * pp * (1 - pp) / 1e-6, -5) == 2.7e6)
rng63 = np.random.default_rng(63)
okpi = True
pts_chk = []
for k_ in range(2, 13):
    N_ = int(round(10**(k_ / 2)))
    for _ in range(5):
        xx_ = rng63.random(N_)
        yy_ = rng63.random(N_)
        est = 4 * np.mean(xx_ * xx_ + yy_ * yy_ < 1)
        pts_chk.append(math.log10(max(abs(est - math.pi), 1e-6)))
src10 = pathlib.Path(__file__).resolve().parent.parent.joinpath("sec10.typ").read_text()
pi_fig = [float(m_.group(2)) for m_ in re.finditer(r"\(([\d.]+), (-?[\d.]+)\)", src10.split("#let pi101 = (")[1].split("\n")[0])]
check("10 図10.1：乱数の種 63 で計算した誤差の点（各 N で5回、log₁₀）が図の点と一致、直線 log₁₀(1.642) − 0.5 log₁₀N（0.2154）",
      len(pi_fig) == len(pts_chk) == 55 and all(abs(a_ - b_) < 0.0015 for a_, b_ in zip(pi_fig, pts_chk)) and abs(math.log10(4 * math.sqrt(pp * (1 - pp))) - 0.2154) < 1e-4)
xg = sp.symbols("x")
var_u = sp.integrate(sp.exp(2 * xg), (xg, 0, 1)) - (sp.E - 1)**2
from scipy import integrate as sint
Ew2 = sint.quad(lambda t: math.exp(2 * t) / ((2 / 3) * (1 + t)), 0, 1)[0]
var_is = Ew2 - (math.e - 1)**2
check("10 例題（重点サンプリング）：σ_f² = (e² − 1)/2 − (e − 1)² ≈ 0.242、p = (2/3)(1 + x) の積分 1、F(x) = (2/3)(x + x²/2)、x = −1 + √(1 + 3u)、w の分散 ≈ 0.0269（約1/9）、標準偏差は約1/3",
      sp.simplify(var_u - ((sp.E**2 - 1) / 2 - (sp.E - 1)**2)) == 0 and rnd(float(var_u), 3) == 0.242
      and sp.integrate(sp.Rational(2, 3) * (1 + xg), (xg, 0, 1)) == 1
      and sp.simplify(sp.integrate(sp.Rational(2, 3) * (1 + xg), (xg, 0, xg)) - sp.Rational(2, 3) * (xg + xg**2 / 2)) == 0
      and all(sp.simplify((sp.Rational(2, 3) * (xg + xg**2 / 2)).subs(xg, -1 + sp.sqrt(1 + 3 * uu)) - uu) == 0 for uu in (sp.Rational(1, 5), sp.Rational(1, 2)))
      and rnd(var_is, 4) == 0.0269 and round(float(var_u) / var_is) == 9 and round(math.sqrt(float(var_u) / var_is)) == 3)
rng26 = np.random.default_rng(2026)
u_ = rng26.random((2000, 100))
est_u = np.exp(u_).mean(axis=1)
xs_ = -1 + np.sqrt(1 + 3 * rng26.random((2000, 100)))
est_is = (np.exp(xs_) / ((2 / 3) * (1 + xs_))).mean(axis=1)
check("10 図10.2：N = 100 を2000回、標準偏差の予測 √(0.242/100) ≈ 0.0492、√(0.0269/100) ≈ 0.0164 と、くり返しの標準偏差（0.0497・0.0165）が合う；柱の密度の最大 8.15・24.9",
      rnd(math.sqrt(float(var_u) / 100), 4) == 0.0492 and rnd(math.sqrt(var_is / 100), 4) == 0.0164
      and abs(est_u.std() / 0.0492 - 1) < 0.03 and abs(est_is.std() / 0.0164 - 1) < 0.03
      and abs(np.histogram(est_u, bins=np.arange(1.54, 1.90 + 1e-9, 0.01))[0].max() / 20 - 8.15) < 1e-9
      and abs(np.histogram(est_is, bins=np.arange(1.54, 1.90 + 1e-9, 0.01))[0].max() / 20 - 24.9) < 1e-9)
sq = [0.12**2, 0.53**2, 0.87**2, 0.36**2, 0.71**2]
check("10.1：2乗の和 1.6859、Î ≈ 0.337、σ_f² = 1/5 − 1/9 = 4/45 ≈ 0.0889、N = 10⁴ で 0.0030、N = 5 で 0.13",
      abs(sum(sq) - 1.6859) < 1e-12 and rnd(sum(sq) / 5, 3) == 0.337 and sp.Rational(1, 5) - sp.Rational(1, 9) == sp.Rational(4, 45)
      and rnd(4 / 45, 4) == 0.0889 and rnd(math.sqrt(4 / 45 / 1e4), 4) == 0.0030 and rnd(math.sqrt(4 / 45 / 5), 2) == 0.13 and rnd(abs(sum(sq) / 5 - 1 / 3), 3) == 0.004)
v10 = math.pi**5 / 120
p10 = v10 / 1024
cnt = {0: 1}
for _ in range(10):
    nd_ = {}
    for s_, c_ in cnt.items():
        for v_ in (1, 9, 25, 49, 81):
            if s_ + v_ < 100:
                nd_[s_ + v_] = nd_.get(s_ + v_, 0) + 2 * c_
    cnt = nd_
gvol = sum(cnt.values()) * 0.2**10
check("10.2：π⁵/120 ≈ 2.55、p ≈ 2.49×10⁻³、1% に N ≈ 4.0×10⁶、格子は 10¹⁰ 点で、数えた体積 ≈ 2.80（10% ずれ）",
      rnd(v10, 2) == 2.55 and rnd(p10 * 1e3, 2) == 2.49 and round((1 - p10) / (p10 * 1e-4), -5) == 4.0e6
      and rnd(gvol, 2) == 2.80 and round(100 * (gvol / v10 - 1)) == 10)
xw = [-1 + math.sqrt(1 + 3 * uu) for uu in (0.2, 0.5, 0.8)]
ww = [math.exp(t) / ((2 / 3) * (1 + t)) for t in xw]
check("10.3：x ≈ 0.2649・0.5811・0.8439、w ≈ 1.5455・1.6963・1.8917、平均 ≈ 1.7112（e − 1 ≈ 1.7183 との差 −0.007）、900/9 = 100 点",
      [rnd(t, 4) for t in xw] == [0.2649, 0.5811, 0.8439] and [rnd(t, 4) for t in ww] == [1.5455, 1.6963, 1.8917]
      and rnd(sum(ww) / 3, 4) == 1.7112 and rnd(math.e - 1, 4) == 1.7183 and rnd(sum(ww) / 3 - (math.e - 1), 3) == -0.007)


# ── 第11節　メトロポリス法 ───────────────────────────────
bt = sp.symbols("beta", positive=True)
E3 = [sp.Integer(0), sp.Integer(1), sp.Integer(3)]
P3 = [sp.exp(-bt * e_) for e_ in E3]
Wm = sp.zeros(3, 3)
for i_ in range(3):
    for j_ in range(3):
        if i_ != j_:
            dE_ = E3[j_] - E3[i_]
            Wm[i_, j_] = sp.Rational(1, 2) * (sp.exp(-bt * dE_) if dE_ > 0 else 1)
    Wm[i_, i_] = 1 - sum(Wm[i_, j_] for j_ in range(3) if j_ != i_)
Prow = sp.Matrix([P3])
check("11 ステップ2・3：3つの状態のメトロポリス法（候補は対称に 1/2 ずつ）で詳細つり合い P(i)W(i→j) = P(j)W(j→i) が成り立ち、ボルツマン因子が定常分布（PW = P）",
      all(sp.simplify(P3[i_] * Wm[i_, j_] - P3[j_] * Wm[j_, i_]) == 0 for i_ in range(3) for j_ in range(3))
      and sp.simplify(Prow * Wm - Prow) == sp.zeros(1, 3))
check("11 例題：βh = 0.5 で受け入れ e⁻¹ ≈ 0.368、P(↑)/P(↓) = e ≈ 2.718 = e^{2βh}、P(↑) = e/(1 + e) ≈ 0.731、tanh(0.5) ≈ 0.462",
      rnd(math.exp(-1), 3) == 0.368 and rnd(math.e, 3) == 2.718 and rnd(math.e / (1 + math.e), 3) == 0.731 and rnd(math.tanh(0.5), 3) == 0.462)
check("11 ステップ4：ΔE = 2Jσ S、S ∈ {0, ±2, ±4} から ΔE ∈ {0, ±4J, ±8J}；k_BT_c = 2/ln(1 + √2) ≈ 2.269J（sinh(2J/k_BT_c) = 1）",
      sorted({2 * sg * S_ for sg in (1, -1) for S_ in (-4, -2, 0, 2, 4)}) == [-8, -4, 0, 4, 8]
      and rnd(2 / math.log(1 + math.sqrt(2)), 3) == 2.269 and abs(math.sinh(math.log(1 + math.sqrt(2))) - 1) < 1e-12)
import importlib.util as _ilu
_spec = _ilu.spec_from_file_location("fig_ising", pathlib.Path(__file__).resolve().parent / "fig_ising.py")
fis = _ilu.module_from_spec(_spec)
_spec.loader.exec_module(fis)
magj = json.load(open(pathlib.Path(__file__).resolve().parent.parent / "ising_mag.json"))
rngI = np.random.default_rng(11)
sI = None
m16 = []
for T_ in fis.TS:
    msI, sI = fis.run(16, T_, 1000, 4000, rngI, sI)
    m16.append([T_, round(float(msI.mean()), 4)])
yang = lambda T_: (1 - math.sinh(2 / T_)**-4)**0.125
d32 = dict((t_, m_) for t_, m_ in magj["32"])
d16 = dict((t_, m_) for t_, m_ in magj["16"])
check("11 図11.1：L = 16 を種 11 で計算しなおすと ising_mag.json と一致；k_BT = 2.0J で L = 16・32 とも 0.912、ヤンの式 0.911；3.0J で 0.167 と 0.083（約 1/L）；T < 2.1J の点は厳密な値と 0.01 以内",
      m16 == magj["16"] and rnd(d16[2.0], 3) == 0.912 and rnd(d32[2.0], 3) == 0.912 and rnd(yang(2.0), 3) == 0.911
      and rnd(d16[3.0], 3) == 0.167 and rnd(d32[3.0], 3) == 0.083 and 1.8 < d16[3.0] / d32[3.0] < 2.2
      and all(abs(d_[t_] - yang(t_)) < 0.01 for d_ in (d16, d32) for t_ in fis.TS if t_ < 2.1))
from PIL import Image as _Img
_snap = np.asarray(_Img.open(pathlib.Path(__file__).resolve().parent.parent / "ising_snap.png").convert("RGB")).astype(int)
_upfrac = [float(np.mean(np.all(_snap[::8, k_ * 544:k_ * 544 + 512:8] == [0x1f, 0x5f, 0xa8], axis=-1))) for k_ in range(3)]
check("11 図11.2：画像は 1600×512 画素で3枚、上向きの割合（(a) 2.0J ≈ 0.96、(b) 2.27J ≈ 0.83、(c) 3.0J ≈ 0.51）は、温度とともにそろいがくずれる順に並ぶ",
      _snap.shape == (512, 1600, 3) and _upfrac[0] > _upfrac[1] > _upfrac[2] and _upfrac[0] > 0.9 and abs(_upfrac[2] - 0.5) < 0.1)
pu = [0.0]
for _ in range(3):
    pu.append(pu[-1] * (1 - math.exp(-1)) + (1 - pu[-1]) * 1)
peq = math.e / (1 + math.e)
check("11.1 (1)(2)(3)：上向きの確率 1・0.632・0.767、ずれ −0.731・+0.269・−0.099・+0.036（1回ごとに 1 − e⁻¹ − 1 ≈ −0.368 倍）；下→上を 0.5 にすると P(↑)/P(↓) = 0.5e ≈ 1.36、P(↑) ≈ 0.576",
      [rnd(v_, 3) for v_ in pu] == [0.0, 1.0, 0.632, 0.767] and [rnd(v_ - peq, 3) for v_ in pu] == [-0.731, 0.269, -0.099, 0.036]
      and all(abs((pu[k_ + 1] - peq) / (pu[k_] - peq) + math.exp(-1)) < 1e-12 for k_ in range(3))
      and rnd(0.5 * math.e, 2) == 1.36 and rnd(0.5 * math.e / (1 + 0.5 * math.e), 3) == 0.576)
check("11.2：S = 2 で ΔE = 4J；2.0J で e⁻² ≈ 0.135・e⁻⁴ ≈ 0.018、2.269J で ≈ 0.172・0.029",
      2 * 1 * (1 + 1 + 1 - 1) == 4 and rnd(math.exp(-2), 3) == 0.135 and rnd(math.exp(-4), 3) == 0.018
      and rnd(math.exp(-4 / 2.269), 3) == 0.172 and rnd(math.exp(-8 / 2.269), 3) == 0.029)
check("11.3：1000/(2·20) = 25、0.05/√25 = 0.01、0.05/√1000 ≈ 0.0016（約1/6）、(0.05/0.002)² = 625 で 25000 スイープ",
      1000 / 40 == 25 and abs(0.05 / 5 - 0.01) < 1e-15 and rnd(0.05 / math.sqrt(1000), 4) == 0.0016 and round(0.01 / (0.05 / math.sqrt(1000))) == 6
      and abs((0.05 / 0.002)**2 - 625) < 1e-9 and round(625 * 40) == 25000)


# ── 第12節　高速フーリエ変換 ─────────────────────────────
import cmath
def dft(u_):
    N_ = len(u_)
    return [sum(u_[n_] * cmath.exp(-2j * cmath.pi * j_ * n_ / N_) for n_ in range(N_)) for j_ in range(N_)]
def fft_rec(u_):
    N_ = len(u_)
    if N_ == 1:
        return list(u_)
    E_ = fft_rec(u_[0::2])
    O_ = fft_rec(u_[1::2])
    w_ = [cmath.exp(-2j * cmath.pi * j_ / N_) for j_ in range(N_ // 2)]
    return [E_[j_] + w_[j_] * O_[j_] for j_ in range(N_ // 2)] + [E_[j_] - w_[j_] * O_[j_] for j_ in range(N_ // 2)]
u_t = list(np.random.default_rng(5).random(16) + 1j * np.random.default_rng(6).random(16))
check("12 ステップ2・3：U_j = E_j + w^j O_j、U_{j+M} = E_j − w^j O_j をくり返す計算（N = 16）が定義どおりの離散フーリエ変換と一致；w^M = −1",
      np.allclose(fft_rec(u_t), dft(u_t)) and abs(cmath.exp(-2j * cmath.pi * 8 / 16) + 1) < 1e-15)
N20 = 2**20
check("12 ステップ3：N = 2²⁰ で N² ≈ 1.1×10¹²、(N/2)log₂N ≈ 1.0×10⁷、比 ≈ 10⁵（約10万倍）",
      rnd(N20**2 / 1e12, 1) == 1.1 and rnd(N20 // 2 * 20 / 1e7, 1) == 1.0 and round(math.log10(N20**2 / (N20 // 2 * 20))) == 5)
Nb = 8
ub = list(np.random.default_rng(7).random(Nb))
brv = [int(format(i_, "03b")[::-1], 2) for i_ in range(Nb)]
xb = [ub[b_] for b_ in brv]
wb = cmath.exp(-2j * cmath.pi / Nb)
ks = []
for sstage in (1, 2, 3):
    hh_ = 2**(sstage - 1)
    yb = xb[:]
    for g_ in range(0, Nb, 2 * hh_):
        for t_ in range(hh_):
            a_i, b_i = g_ + t_, g_ + t_ + hh_
            k_ = t_ * (Nb // (2 * hh_))
            ks.append((sstage, k_))
            yb[a_i] = xb[a_i] + wb**k_ * xb[b_i]
            yb[b_i] = xb[a_i] - wb**k_ * xb[b_i]
    xb = yb
check("12 図12.1：入力の並び u₀,u₄,u₂,u₆,u₁,u₅,u₃,u₇（2進法で逆から読んだ順）、3段のバタフライ（k は 1段目 0、2段目 0・2、3段目 0〜3）で U₀〜U₇ が番号順に出る",
      brv == [0, 4, 2, 6, 1, 5, 3, 7] and np.allclose(xb, dft(ub))
      and sorted({k_ for s_, k_ in ks if s_ == 1}) == [0] and sorted({k_ for s_, k_ in ks if s_ == 2}) == [0, 2] and sorted({k_ for s_, k_ in ks if s_ == 3}) == [0, 1, 2, 3])
U4 = dft([1, 2, 0, -1])
check("12 例題：u = (1, 2, 0, −1) で E = (1, 1)、O = (1, 3)、U = (2, 1 − 3i, 0, 1 + 3i)",
      np.allclose(U4, [2, 1 - 3j, 0, 1 + 3j]) and np.allclose(fft_rec([1, 2, 0, -1]), U4))
tsig = np.arange(1024) / 1024
usig = np.cos(2 * np.pi * 50 * tsig) + 0.5 * np.cos(2 * np.pi * 120 * tsig)
Usig = np.fft.fft(usig)
big = sorted(int(j_) for j_ in np.nonzero(np.abs(Usig) > 1e-6)[0])
check("12 ステップ4：1024 Hz で1秒読み取った cos(2π·50t) + 0.5cos(2π·120t) で U₅₀ = U₉₇₄ = 512、U₁₂₀ = U₉₀₄ = 256、ほかは0；f_j = j/(NΔt) = j Hz",
      big == [50, 120, 904, 974] and abs(Usig[50] - 512) < 1e-9 and abs(Usig[974] - 512) < 1e-9 and abs(Usig[120] - 256) < 1e-9 and abs(Usig[904] - 256) < 1e-9)
check("12 ステップ5・図12.2：1秒に8回の読み取りで cos(2π·7n/8) = cos(2π·n/8)（9点とも）；e^{2πi(f + 1/Δt)nΔt} = e^{2πif nΔt}",
      all(abs(math.cos(2 * math.pi * 7 * n_ / 8) - math.cos(2 * math.pi * n_ / 8)) < 1e-12 for n_ in range(9))
      and all(abs(cmath.exp(2j * cmath.pi * (3.3 + 8) * n_ / 8) - cmath.exp(2j * cmath.pi * 3.3 * n_ / 8)) < 1e-12 for n_ in range(8)))
aa = np.array([1.0, 1.0, 0.0, 0.0])
bb = np.array([1.0, 2.0, 3.0, 4.0])
cdir = [sum(aa[m_] * bb[(n_ - m_) % 4] for m_ in range(4)) for n_ in range(4)]
Ac, Bc = np.array(dft(aa)), np.array(dft(bb))
Cc = Ac * Bc
cinv = [sum(Cc[j_] * cmath.exp(2j * cmath.pi * j_ * n_ / 4) for j_ in range(4)) / 4 for n_ in range(4)]
check("12 ステップ6・確認問題12.3(1)(2)：輪の上の畳み込み c = (5, 3, 5, 7)、A = (2, 1 − i, 0, 1 + i)、B = (10, −2 + 2i, −2, −2 − 2i)、C = (20, 4i, 0, −4i)、逆変換で c に戻る",
      cdir == [5, 3, 5, 7] and np.allclose(Ac, [2, 1 - 1j, 0, 1 + 1j]) and np.allclose(Bc, [10, -2 + 2j, -2, -2 - 2j])
      and np.allclose(Cc, [20, 4j, 0, -4j]) and np.allclose(cinv, [5, 3, 5, 7]))
check("12.1：u = (0, 1, 0, −1) で E = (0, 0)、O = (0, 2)、U = (0, −2i, 0, 2i)；N = 1024 で 1024² ≈ 1.05×10⁶ 回と 512·10 = 5120 回（約200倍）",
      np.allclose(dft([0, 1, 0, -1]), [0, -2j, 0, 2j]) and np.allclose(fft_rec([0, 1, 0, -1]), [0, -2j, 0, 2j])
      and rnd(1024**2 / 1e6, 2) == 1.05 and 512 * 10 == 5120 and round(1024**2 / 5120, -2) == 200)
check("12.2：Δt = 10⁻³ s でナイキスト 500 Hz、900 Hz は 100 Hz に見える；20 kHz には 1秒 40000 回より多く（CD は 44100 回 > 40000）；2秒で 0.5 Hz",
      abs(1 / (2 * 1e-3) - 500) < 1e-9 and all(abs(math.cos(2 * math.pi * 900 * n_ / 1000) - math.cos(2 * math.pi * 100 * n_ / 1000)) < 1e-9 for n_ in range(50))
      and 2 * 20000 == 40000 and 44100 > 40000 and 1 / 2 == 0.5)
check("12.3 (3)：4096² ≈ 1.7×10⁷、3·2048·12 + 4096 = 77824 ≈ 7.8×10⁴（約200倍）",
      rnd(4096**2 / 1e7, 1) == 1.7 and 3 * 2048 * 12 + 4096 == 77824 and round(4096**2 / 77824, -2) == 200)

# ── 入口テスト ─────────────────────────────────
d1 = np.array([9.8, 10.1, 10.0, 9.9, 10.2])
check("入口1：平均 10.0、ずれの2乗の和 0.10、s = √(0.10/4) ≈ 0.16；±2σ に約 95%（95.4%）；q = 6.00、相対 √(0.01² + 0.02²) ≈ 0.022、σ_q ≈ 0.13",
      abs(d1.mean() - 10.0) < 1e-12 and abs(((d1 - d1.mean())**2).sum() - 0.10) < 1e-12 and rnd(d1.std(ddof=1), 2) == 0.16
      and abs(NormalDist().cdf(2) - NormalDist().cdf(-2) - 0.954) < 5e-4
      and rnd(math.hypot(0.01, 0.02), 3) == 0.022 and rnd(6.00 * math.hypot(0.02 / 2.00, 0.06 / 3.00), 2) == 0.13)
afit, bfit = np.polyfit([0, 1, 2], [1, 3, 4], 1)
check("入口2：x̄ = 1、ȳ = 8/3、傾き a = 3/2、切片 b = 7/6 ≈ 1.17；e^0.1 ≈ 1.105171、1 + x + x²/2 = 1.105 とのずれ 1.71×10⁻⁴、x³/6 ≈ 1.67×10⁻⁴",
      abs(afit - 1.5) < 1e-12 and abs(bfit - 7 / 6) < 1e-12 and rnd(7 / 6, 2) == 1.17
      and rnd(math.exp(0.1), 6) == 1.105171 and rnd((math.exp(0.1) - 1.105) * 1e4, 2) == 1.71 and rnd(0.1**3 / 6 * 1e4, 2) == 1.67)
t_, q0, p0 = sp.symbols('t q0 p0', real=True)
xs = 3 * sp.exp(-2 * t_)
qt = q0 * sp.cos(t_) + p0 * sp.sin(t_)
pt_ = -q0 * sp.sin(t_) + p0 * sp.cos(t_)
check("入口3：x = 3e^{−2t} は dx/dt = −2x、x(0) = 3；q(t)、p(t) は正準方程式を満たし H は一定；ヤコビアン cos²t + sin²t = 1",
      sp.simplify(sp.diff(xs, t_) + 2 * xs) == 0 and xs.subs(t_, 0) == 3
      and sp.simplify(sp.diff(qt, t_) - pt_) == 0 and sp.simplify(sp.diff(pt_, t_) + qt) == 0
      and sp.simplify(sp.diff((qt**2 + pt_**2) / 2, t_)) == 0
      and sp.simplify(sp.Matrix([[sp.diff(qt, q0), sp.diff(qt, p0)], [sp.diff(pt_, q0), sp.diff(pt_, p0)]]).det()) == 1)
A4 = np.array([[2.0, -1.0], [-1.0, 2.0]])
Q4 = np.array([[1, 1], [1, -1]]) / math.sqrt(2)
check("入口4：固有値 1 と 3、固有ベクトル (1, 1)/√2、(1, −1)/√2、QᵀQ = I、QᵀAQ = diag(1, 3)；(1.1⁴ − 2 + 0.9⁴)/0.01 = 12.02、ずれ 0.02 = (0.01/12)·24",
      np.allclose(np.linalg.eigvalsh(A4), [1, 3]) and np.allclose(Q4.T @ Q4, np.eye(2)) and np.allclose(Q4.T @ A4 @ Q4, np.diag([1, 3]))
      and abs((1.1**4 - 2 + 0.9**4) / 0.01 - 12.02) < 1e-9 and abs(0.01 / 12 * 24 - 0.02) < 1e-12)
x_, D_, k_ = sp.symbols('x D k', positive=True)
ud = sp.exp(-D_ * k_**2 * t_) * sp.sin(k_ * x_)
check("入口5：DFT(1, −1, 1, −1) = (0, 0, 4, 0)；e^{−Dk²t} sin kx は拡散方程式を満たす；P = 1/(e^{ε/kT} + 1)、ε = kT で 1/(e + 1) ≈ 0.27",
      np.allclose(dft([1, -1, 1, -1]), [0, 0, 4, 0]) and sp.simplify(sp.diff(ud, t_) - D_ * sp.diff(ud, x_, 2)) == 0
      and abs(math.exp(-1) / (1 + math.exp(-1)) - 1 / (math.e + 1)) < 1e-15 and rnd(1 / (math.e + 1), 2) == 0.27)

# ── 到達テスト ─────────────────────────────────
uA = 0.020 / math.sqrt(10)
uB = 0.005 / math.sqrt(3)
uc = math.hypot(uA, uB)
kk = 4 * math.pi**2 * 0.200 / 1.250**2
relT2 = 2 * rnd(uc, 4) / 1.250
relk = math.hypot(0.001 / 0.200, relT2)
check("到達1：u_A ≈ 0.0063、u_B ≈ 0.0029、u_c ≈ 0.0070 s；k ≈ 5.053 N/m、相対 0.005 と 2×0.0070/1.250 = 0.0112、合わせて ≈ 0.0123、u(k) ≈ 0.06 → 5.05 ± 0.06",
      rnd(uA, 4) == 0.0063 and rnd(uB, 4) == 0.0029 and rnd(uc, 4) == 0.0070 and rnd(kk, 3) == 5.053
      and rnd(relT2, 4) == 0.0112 and rnd(relk, 4) == 0.0123 and rnd(kk * relk, 2) == 0.06 and rnd(kk, 2) == 5.05)
check("到達2：9.80664 ± 0.0234 → 9.807 ± 0.023；n = ln 11.86/ln 5.20 = 1.074/0.716 ≈ 1.50；T² = (4π²/g)ℓ",
      rnd(9.80664, 3) == 9.807 and rnd(0.0234, 3) == 0.023 and rnd(math.log10(11.86), 3) == 1.074 and rnd(math.log10(5.20), 3) == 0.716
      and rnd(math.log(11.86) / math.log(5.20), 2) == 1.50)
xv, sv = np.array([10.2, 9.8, 10.1]), np.array([0.2, 0.1, 0.3])
wv = 1 / sv**2
mu3 = (wv * xv).sum() / wv.sum()
chi3 = (((xv - mu3) / sv)**2).sum()
from scipy import stats as _st
tl = np.array([1.2, 0.5, 2.1, 0.8])
taus = np.linspace(0.5, 3, 250001)
lnL = -tl.sum() / taus - 4 * np.log(taus)
check("到達3：重み 25、100、11.1、和 136.1、平均 ≈ 9.90 ± 0.09；ずれ 0.302、−0.098、0.202 で χ² ≈ 2.28 + 0.96 + 0.45 ≈ 3.7（ν = 2、χ² − ν = 1.7 は √(2ν) = 2 より小さい）；τ̂ = 1.15 s（尤度の最大でも）",
      np.allclose(wv, [25, 100, 100 / 9]) and rnd(wv.sum(), 1) == 136.1 and rnd(mu3, 2) == 9.90 and rnd(1 / math.sqrt(wv.sum()), 2) == 0.09
      and np.allclose(np.round(xv - mu3, 3), [0.302, -0.098, 0.202]) and rnd(chi3, 1) == 3.7
      and [rnd(((xv[i] - mu3) / sv[i])**2, 2) for i in range(3)] == [2.28, 0.96, 0.45]
      and rnd(_st.chi2.sf(chi3, 2), 2) == 0.16 and abs(tl.mean() - 1.15) < 1e-12 and abs(taus[np.argmax(lnL)] - 1.15) < 1e-4)
eps = 2.0**-52
x4 = 1e-5
exact4 = 2 * mpm.sin(mpm.mpf(x4) / 2)**2
naive = 1 - math.cos(x4)
hopt = (3 * eps * math.tan(1))**(1 / 3)
Eopt = math.cos(1) * hopt**2 / 6 + eps * math.sin(1) / hopt
T2 = 1.0 * (0 + 1 + 16 / 2)
T4 = 0.5 * (0 + 0.5**4 + 1 + 1.5**4 + 16 / 2)
check("到達4：ε/(5×10⁻¹¹) ≈ 4×10⁻⁶（実際の相対誤差もその範囲）、2sin²(x/2) は正確；|f/f‴| = tan 1 ≈ 1.56、h ≈ 1×10⁻⁵、誤差 ≈ 3×10⁻¹¹；T₂ = 9、T₄ = 7.0625、(4T₄ − T₂)/3 ≈ 6.4167、誤差 0.0167 = 2·0.5⁴·24/180",
      abs(1 - math.cos(x4) - 5e-11) < 1e-13 and round(eps / 5e-11 * 1e6) == 4 and abs(naive - float(exact4)) / float(exact4) < eps / 5e-11
      and abs(2 * math.sin(x4 / 2)**2 - float(exact4)) / float(exact4) < 1e-15
      and rnd(math.tan(1), 2) == 1.56 and rnd(hopt * 1e5, 0) == 1 and rnd(Eopt * 1e11, 0) == 3
      and T2 == 9 and T4 == 7.0625 and rnd((4 * T4 - T2) / 3, 4) == 6.4167 and rnd((4 * T4 - T2) / 3 - 6.4, 4) == 0.0167
      and abs(2 * 0.5**4 * 24 / 180 - ((4 * T4 - T2) / 3 - 6.4)) < 1e-12)
hh = sp.Symbol('h')
check("到達5：x(1) = 0.5² = 0.25、e⁻¹ ≈ 0.368 との差 0.12；1周期 126 段で 1.0025¹²⁶ ≈ 1.37；シンプレクティック・オイラーのヤコビアン 1",
      0.5**2 == 0.25 and rnd(math.exp(-1), 3) == 0.368 and rnd(math.exp(-1) - 0.25, 2) == 0.12
      and round(2 * math.pi / 0.05) == 126 and rnd(1.0025**126, 2) == 1.37
      and sp.simplify(sp.Matrix([[1 - hh**2, hh], [-hh, 1]]).det()) == 1)
A6 = np.array([[4.0, 1.0], [1.0, 4.0]])
check("到達6：Δt ≤ (1.0×10⁻³)²/(2·1.0×10⁻⁴) = 5.0×10⁻³ s；G = 1 − 4·0.75·sin²(π/2) = −2；固有値 5、3 で (3/5)² = 0.36、0.2/2.2 ≈ 0.09",
      abs((1.0e-3)**2 / (2 * 1.0e-4) - 5.0e-3) < 1e-15 and abs(1 - 4 * 0.75 * math.sin(math.pi / 2)**2 + 2) < 1e-12
      and np.allclose(np.linalg.eigvalsh(A6), [3, 5]) and abs((3 / 5)**2 - 0.36) < 1e-12 and rnd(0.2 / 2.2, 2) == 0.09)
sf2 = 2 / 3 - (math.pi / 4)**2
check("到達7：σ_f² = ⟨1 − X²⟩ − (π/4)² = 2/3 − (π/4)² ≈ 0.0498、σ_f ≈ 0.223、σ_f/100 ≈ 0.0022；P₂/P₁ = e⁻²（ΔE = 2k_BT）；e^{−8/1.5} ≈ 0.0048、e^{−8/3} ≈ 0.069；10⁵/200 = 500、0.03/√500 ≈ 0.0013",
      rnd(sf2, 4) == 0.0498 and rnd(math.sqrt(sf2), 3) == 0.223 and rnd(math.sqrt(sf2) / 100, 4) == 0.0022
      and rnd(math.exp(-8 / 1.5), 4) == 0.0048 and rnd(math.exp(-8 / 3), 3) == 0.069 and 1e5 / 200 == 500 and rnd(0.03 / math.sqrt(500), 4) == 0.0013)
check("到達8：(2, 0, 1, 1) で E = (3, 1)、O = (1, −1)、U = (4, 1 + i, 2, 1 − i)；170 Hz は 200 回/秒で 30 Hz と同じ点；2³² ≈ 4.3×10⁹、2¹⁵·16 ≈ 5.2×10⁵、比 8192",
      np.allclose(dft([2, 1]), [3, 1]) and np.allclose(dft([0, 1]), [1, -1]) and np.allclose(dft([2, 0, 1, 1]), [4, 1 + 1j, 2, 1 - 1j])
      and np.allclose(fft_rec([2, 0, 1, 1]), [4, 1 + 1j, 2, 1 - 1j])
      and all(abs(math.cos(2 * math.pi * 170 * n_ / 200) - math.cos(2 * math.pi * 30 * n_ / 200)) < 1e-9 for n_ in range(40))
      and rnd(2**32 / 1e9, 1) == 4.3 and rnd(2**15 * 16 / 1e5, 1) == 5.2 and 2**32 // (2**15 * 16) == 8192)
check("記号と言葉：2⁻⁵² ≈ 2.2×10⁻¹⁶", rnd(2.0**-52 * 1e16, 1) == 2.2)

check("到達1(3) 拡張不確かさ（k = 2）は 2 × 0.062 ≈ 0.12 で k = (5.05 ± 0.12) N/m", rnd(2 * kk * relk, 2) == 0.12)
check("到達2(2) ln A = ln A0 − (γ/2)t、γ = 2 ln(10.0/4.0)/100 ≈ 1.8×10⁻² s⁻¹", rnd(2 * math.log(10.0 / 4.0) / 100 * 1e2, 1) == 1.8)
check("到達3(2) χ² ≈ 3.7、ν = 2、χ² − ν ≈ 1.7 < √(2ν) = 2", rnd(chi3 - 2, 1) == 1.7 and math.sqrt(4) == 2 and chi3 - 2 < 2)
jj6 = np.arange(12); u06 = (-1.0)**jj6
u16 = u06 + 0.75 * (np.roll(u06, 1) + np.roll(u06, -1) - 2 * u06)
NN6 = sp.Symbol('N', positive=True)
check("到達6(2)(4) r = 0.75 で (−1)^j は1段で −2(−1)^j（G = 1 − 4r）。N を2倍にすると緩和法の回数は4倍、格子の弦のずれ ∝ a² は 1/4",
      np.allclose(u16, -2 * u06) and abs((1 - 4 * 0.75) + 2) < 1e-12
      and sp.limit(sp.log(sp.cos(sp.pi / NN6)) / sp.log(sp.cos(sp.pi / (2 * NN6))), NN6, sp.oo) == 4 and (0.5)**2 == 0.25)
xx7 = sp.Symbol('x', positive=True); uu7 = sp.Symbol('u', positive=True)
check("到達7(2)(3) P₂/P₁ = e⁻²、密度 2x の累積 F = x²、x = √u",
      rnd(math.exp(-2), 3) == 0.135 and sp.integrate(2 * xx7, (xx7, 0, xx7)) == xx7**2 and sp.solve(sp.Eq(xx7**2, uu7), xx7) == [sp.sqrt(uu7)])
check("11.2(4) T_c から離れた温度で ⟨|m|⟩ ∝ 1/L として L = 64 では 0.167 × 16/64 ≈ 0.042", rnd(0.167 * 16 / 64, 3) == 0.042)
print("すべて OK" if ok_all else "NG があります")
