#!/usr/bin/env python3
"""問題集 第10巻「フーリエ解析」標準1〜9 の検算。
問題文の答え・解説の途中の結果・よくある誤りの値・確かめの極限・図の中の数を、解説の式をなぞらずに確かめる。
式は SymPy で、値は数値（数値積分、時間を刻んで運動を追う計算、級数の直接の足し算）で確かめる。
使い方: python3 -B ja/problems/p10/checks/check_p10_hyojun.py   （各行が OK なら合格）"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import mpmath as mp
import numpy as np
import sympy as sp

mp.mp.dps = 25
ok_all = True
pi = math.pi


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(a, b, rel=1e-6, ab=1e-9):
    return abs(complex(a) - complex(b)) <= rel * max(abs(complex(a)), abs(complex(b))) + ab


def shown(val, txt):
    """原稿に書いた小数 txt（文字列）が、丸める前の値 val を、その桁で四捨五入したものになっているか。"""
    d = Decimal(repr(float(val))) if not isinstance(val, Decimal) else val
    q = Decimal(txt)
    return d.quantize(q, rounding=ROUND_HALF_UP) == q


def trap(y, x):
    return np.sum((y[1:] + y[:-1]) * np.diff(x)) / 2


x, k, t, u, z = sp.symbols("x k t u z", real=True)
odd = lambda N: range(1, N, 2)  # noqa: E731

# ══ 標準1　向きが入れかわる力で押される物体 ══════════════════════
V, tau, T = 1.3, 0.6, 1.0
v1 = lambda s, V=V, tau=tau, T=T: V * (1 - 2 * math.exp(-s / tau) / (1 + math.exp(-T / tau)))  # noqa: E731


def steady(tau, T, V=1.0, n=2000, cyc=60, v0=5.0):
    """速度 v0 から始めて、力の向きを入れかえながら時間を刻んで追い、長くたったあとの1周期を返す（中点の方法）。"""
    dt = T / n
    v, out = v0, []
    f = lambda v, F: (F - v) / tau  # noqa: E731
    for c in range(cyc):
        for half in (1, -1):
            for i in range(n):
                if c == cyc - 1:
                    out.append(v)
                v += dt * f(v + dt / 2 * f(v, half * V), half * V)
    return np.array(out)


st = steady(tau, T, V)
ts = np.arange(2000) / 2000 * T
check("標準1(1) 時間を刻んだ計算（はじめの速度 5）が、長くたつと v = V[1 − 2e^{−t/τ}/(1+e^{−T/τ})] に一致", np.allclose(st[:2000], [v1(s) for s in ts], atol=1e-5))
check("標準1(1) 後半は符号が逆（v(t+T) = −v(t)）", np.allclose(st[2000:], -st[:2000], atol=1e-6))
check("標準1(1) v(T) = V tanh(T/2τ) = −v(0)", near(v1(T), V * math.tanh(T / 2 / tau)) and near(v1(T), -v1(0)))
sq = lambda n: 2 / T * float(mp.quad(lambda s: mp.sin(n * mp.pi * s / T), [0, T]))  # noqa: E731
check("標準1(2) 力の係数 4F0/(nπ)（奇数）、0（偶数）", all(near(sq(n), 4 / (n * pi) if n % 2 else 0) for n in range(1, 8)))
X2 = np.linspace(0, 2 * T, 200001)
vv = np.where(X2 < T, [v1(s) for s in np.minimum(X2, T)], [-v1(max(s - T, 0)) for s in X2])
for n in (1, 2, 3, 5):
    w = n * pi / T
    an = trap(vv * np.cos(w * X2), X2) / T
    bn = trap(vv * np.sin(w * X2), X2) / T
    fn = 4 * V / (n * pi) if n % 2 else 0
    check(f"標準1(2) n = {n}：β_n = f_n/(1+ω²τ²)、α_n = −ωτ f_n/(1+ω²τ²)（(1) の v を直接積分した係数と比べる）", near(bn, fn / (1 + (w * tau) ** 2), ab=1e-4) and near(an, -w * tau * fn / (1 + (w * tau) ** 2), ab=1e-4))
ser = lambda s, M=40001: 4 * V / pi * sum((math.sin(n * pi * s / T) - n * pi / T * tau * math.cos(n * pi * s / T)) / (n * (1 + (n * pi * tau / T) ** 2)) for n in odd(M))  # noqa: E731
check("標準1(2) 級数の値が (1) と一致（t = 0.2, 0.55, 0.9, T）", all(near(ser(s), v1(s), rel=1e-4) for s in (0.2, 0.55, 0.9, T)))
tn = lambda zz: mp.nsum(lambda j: 8 * zz / ((2 * j + 1) ** 2 * mp.pi**2 + 4 * zz**2), [0, mp.inf])  # noqa: E731
check("標準1(3) tanh z = Σ_奇数 8z/(n²π² + 4z²)（z = 0.3, 1, 2.5, 6）", all(near(tn(q), math.tanh(q)) for q in (0.3, 1, 2.5, 6)))
n_, z_ = sp.symbols("n z", positive=True)
check("標準1(3) 項の整理 ω_nτ/(n(1+ω_n²τ²)) = 2πz/(n²π²+4z²)（ω_nτ = nπ/2z）", sp.simplify((n_ * sp.pi / 2 / z_) / (n_ * (1 + (n_ * sp.pi / 2 / z_) ** 2)) - 2 * sp.pi * z_ / (n_**2 * sp.pi**2 + 4 * z_**2)) == 0)
check("標準1(3) 差 8/(n²π²) − 8/(n²π²+4z²) = 32z²/(n²π²(n²π²+4z²)) ≤ 32z²/(n⁴π⁴)", sp.simplify(8 / (n_**2 * sp.pi**2) - 8 / (n_**2 * sp.pi**2 + 4 * z_**2) - 32 * z_**2 / (n_**2 * sp.pi**2 * (n_**2 * sp.pi**2 + 4 * z_**2))) == 0)
check("標準1(3) Σ_奇数 1/n² = π²/8", near(mp.nsum(lambda j: 1 / (2 * j + 1) ** 2, [0, mp.inf]), pi**2 / 8))
check("標準1(4) T = 10τ で最大はほぼ V（tanh 5 = 0.9999）、T = 0.5τ で 0.24V（tanh 0.25）", math.tanh(5) > 0.9999 and shown(math.tanh(0.25), "0.24"))
check("標準1(4) T が短いとき v ≈ (V/τ)(t − T/2)（T = 0.02τ で、最大値からのずれが 1% 以下）", max(abs(v1(s, 1, 1, 0.02) - (s - 0.01)) for s in np.linspace(0, 0.02, 21)) < 0.01 * 0.01)
amp = lambda n, r: 1 / (n * math.sqrt(1 + (n * pi * r) ** 2))  # noqa: E731  r = τ/T
check("標準1(4) 成分の大きさ √(α²+β²) = f_n/√(1+ω²τ²)、大きな n で n を10倍にすると 1/100 倍（1/n²）", near(amp(10001, 0.6) / amp(1001, 0.6), (1001 / 10001) ** 2, rel=1e-3))
three = [8 / (n * n * pi * pi + 4) for n in (1, 3, 5)]
check("標準1 確かめ z = 1：tanh 1 = 0.762、項 0.577・0.086・0.032、和 0.695、残り 0.067、合わせて 0.762",
      shown(math.tanh(1), "0.762") and all(shown(a, b) for a, b in zip(three, ("0.577", "0.086", "0.032"))) and shown(sum(three), "0.695")
      and shown(8 / pi**2 * (pi**2 / 8 - 1 - 1 / 9 - 1 / 25), "0.067") and shown(0.695 + 0.067, "0.762"))
check("標準1 確かめ τ → ∞（T/τ = 10⁻⁴）で v(T) → VT/(2τ)", near(math.tanh(0.5e-4), 0.5e-4, rel=1e-6))
check("標準1 誤り1 v(0) = 0 とすると T = τ で v(T) = 0.63V、正しくは 0.46V", shown(1 - math.exp(-1), "0.63") and shown(math.tanh(0.5), "0.46"))
check("標準1 誤り2 f_n sin ω_n t を足すと四角い波（t = T/2 で V、t = 0 で飛ぶ）", near(sum(4 / (n * pi) * math.sin(n * pi / 2) for n in odd(200001)), 1, rel=1e-4))
prod3 = math.prod(1 + 4 / (n * n * pi * pi) for n in (1, 3, 5))
check("標準1 もう一歩 cosh z = Π(1 + 4z²/(n²π²))、z = 1 で 1.54、3つまでで 1.49", near(mp.nprod(lambda j: 1 + 4 / ((2 * j + 1) ** 2 * mp.pi**2), [0, mp.inf]), math.cosh(1), rel=1e-6) and shown(math.cosh(1), "1.54") and shown(prod3, "1.49"))

# ══ 標準2　はね続ける玉と、床を押す力の成分 ═══════════════════════
g, m2, T2, w2 = 9.8, 0.10, 0.80, 8.0e-3
gs, Ts = sp.symbols("g T", positive=True)
ns = sp.symbols("n", integer=True, positive=True)
zt = gs * t * (Ts - t) / 2
check("標準2(1) 床を離れる速さ gT/2（z′(0)）、当たる速度 −gT/2（z′(T)）、力積 mgT", sp.simplify(sp.diff(zt, t).subs(t, 0) - gs * Ts / 2) == 0 and sp.simplify(sp.diff(zt, t).subs(t, Ts) + gs * Ts / 2) == 0)
sig = 1e-3
for n in (1, 2, 7):
    comb = float(mp.quad(lambda s: 2 / T2 * m2 * g * T2 * mp.exp(-s * s / 2 / sig**2) / (sig * mp.sqrt(2 * mp.pi)) * mp.cos(2 * mp.pi * n * s / T2), [-8 * sig, 0, 8 * sig]))
    check(f"標準2(2) 細いガウス関数で代えた力の係数 a_{n} ≈ 2mg", near(comb, 2 * m2 * g, rel=2e-3))
phi = lambda s: mp.exp(mp.cos(2 * mp.pi * s / T2)) * (1 + mp.sin(4 * mp.pi * s / T2) / 3)  # noqa: E731
A = lambda n: 2 / T2 * mp.quad(lambda s: phi(s) * mp.cos(2 * mp.pi * n * s / T2), mp.linspace(-T2 / 2, T2 / 2, 9))  # noqa: E731
check("標準2(2) なめらかな φ の係数の和 A_0/2 + ΣA_n = φ(0)", near(A(0) / 2 + sum(A(n) for n in range(1, 25)), phi(0), rel=1e-10))
check("標準2(2) t = 0 の部分和は mg(1 + 2N)", all(near(1 + 2 * sum(math.cos(0) for _ in range(N)), 1 + 2 * N) for N in (1, 5, 40)))
an2 = sp.simplify(2 / Ts * sp.integrate(zt * sp.cos(2 * sp.pi * ns * t / Ts), (t, 0, Ts)))
check("標準2(3) z を直接積分した係数も −gT²/(2π²n²) = −2g/ω_n²", sp.simplify(an2 + gs * Ts**2 / (2 * sp.pi**2 * ns**2)) == 0)
avg = sp.integrate(zt, (t, 0, Ts)) / Ts
check("標準2(3) 平均 gT²/12、最高点 gT²/8 の 2/3 倍", sp.simplify(avg - gs * Ts**2 / 12) == 0 and sp.simplify(avg / zt.subs(t, Ts / 2) - sp.Rational(2, 3)) == 0)
check("標準2(3) Σ1/n² = π²/6", near(mp.zeta(2), pi**2 / 6))
F0 = m2 * g * T2 / w2
check("標準2(4) 力の大きさ 98 N、力積 0.784 N·s、玉の重さ 0.98 N の100倍", near(F0, 98) and near(m2 * g * T2, 0.784) and near(F0 / (m2 * g), 100))
a2 = lambda n: float(mp.quad(lambda s: 2 / T2 * F0 * mp.cos(2 * mp.pi * n * s / T2), mp.linspace(-w2 / 2, w2 / 2, 5)))  # noqa: E731
check("標準2(4) a_n = 2mg sin(nπw/T)/(nπw/T)（直接の積分と比べる）", all(near(a2(n), 2 * m2 * g * math.sin(n * pi * w2 / T2) / (n * pi * w2 / T2)) for n in (1, 7, 60, 130)))
check("標準2(4) 初めて0になるのは n = 100、125 Hz = 1/w", all(a2(n) > 1e-6 for n in range(1, 100)) and abs(a2(100)) < 1e-9 and near(100 / T2, 125) and near(1 / w2, 125))
check("標準2(4) n = 10 では 2mg の 98% 以上（「ほとんど 2mg のまま」）", a2(10) / (2 * m2 * g) > 0.98)
check("標準2 確かめ w → 0 で a_n → 2mg", near(math.sin(1e-6) / 1e-6, 1))
H = g * T2**2 / 8
al1 = g * T2**2 / (2 * pi**2)
check("標準2 確かめ H = 0.784 m、平均 0.523 m、α_1 = −0.318 m、n = 3 までの和 0.80 m", shown(H, "0.784") and shown(g * T2**2 / 12, "0.523") and shown(al1, "0.318") and shown(g * T2**2 / 12 + al1 * (1 - 1 / 4 + 1 / 9), "0.80") and shown(0.523 + 0.318 * (1 - 1 / 4 + 1 / 9), "0.80"))
check("標準2 誤り1 力積 mgT/2 なら平均 mg/2", near(0.5 * m2 * g * T2 / T2, m2 * g / 2))
check("標準2 誤り2 係数が半分だと Σ1/n² = π²/3 ≈ 3.3。本当は2をこえない（n ≥ 2 で 1/n² < 1/(n−1) − 1/n）", shown(pi**2 / 3, "3.3") and all(1 / n**2 < 1 / (n - 1) - 1 / n for n in range(2, 500)) and near((g * T2**2 / 12) / (al1 / 2), pi**2 / 3))
check("標準2 もう一歩 1 − 1/2² + 1/3² − … = π²/12（z(T/2) = H から）", near(mp.nsum(lambda n: (-1) ** (int(n) + 1) / n**2, [1, mp.inf]), pi**2 / 12) and near((H - g * T2**2 / 12) / al1, pi**2 / 12))

# ══ 標準3　ぼやけた縞模様 ═══════════════════════════════
ck = lambda n: 4 * float(mp.quad(lambda s: mp.cos(2 * mp.pi * n * s), [0, 0.25]))  # noqa: E731
check("標準3(1) 問題文で与えた縞の級数の係数 a_n = 2/(nπ) sin(nπ/2)（1, 0, −1, 0, …）、平均 1/2", all(near(ck(n), 2 / (n * pi) * math.sin(n * pi / 2)) for n in range(1, 9)) and near(ck(0) / 2, 0.5))
gsig = lambda s, sg: mp.exp(-s * s / 2 / sg**2) / (sg * mp.sqrt(2 * mp.pi))  # noqa: E731
check("標準3(1) cos kx をぼかすと e^{−σ²k²/2} cos kx（畳み込みを直接積分）", all(near(mp.quad(lambda s: gsig(s, 0.7) * mp.cos(1.9 * (q - s)), mp.linspace(-7, 7, 9)), math.exp(-0.49 * 1.9**2 / 2) * math.cos(1.9 * q)) for q in (0, 0.4, 1.7)))


def image(xx, p, sg):
    """縞とガウス関数の畳み込みを、級数を使わずに、明るい帯ごとの面積の足し算で求める。"""
    Phi = lambda q: 0.5 * (1 + math.erf(q / math.sqrt(2)))  # noqa: E731
    return sum(Phi((xx - (j - 0.25) * p) / sg) - Phi((xx - (j + 0.25) * p) / sg) for j in range(-60, 61))


def contrast(p, sg):
    a, b = image(0, p, sg), image(p / 2, p, sg)
    return (a - b) / (a + b)


ksig = lambda s, N=60: 0.5 + 2 / pi * sum((-1) ** ((n - 1) // 2) / n * math.exp(-(n * s[1]) ** 2 / 2) * math.cos(n * s[0]) for n in odd(N))  # noqa: E731
check("標準3(1) 像の級数が、帯ごとの面積の足し算と一致（k₁σ = 0.157, 1, 2）", all(near(ksig((2 * pi * xx, s)), image(xx, 1, s / 2 / pi), ab=1e-8) for s in (0.157, 1.0, 2.0) for xx in (0, 0.1, 0.25, 0.4)))
check("標準3(2) e^{−1/2} = 0.607、e^{−9/2} = 0.0111、像の中の比 0.0061", shown(math.exp(-0.5), "0.607") and shown(math.exp(-4.5), "0.0111") and shown(math.exp(-4.5) / 3 / math.exp(-0.5), "0.0061") and shown(0.0111 / 3 / 0.607, "0.0061"))
check("標準3(2) C = (4/π)e^{−1/2} = 0.77（4/π = 1.273）、全部の成分を入れても 0.77", shown(4 / pi, "1.273") and shown(4 / pi * math.exp(-0.5), "0.77") and shown(contrast(2 * pi, 1.0), "0.77"))
check("標準3(3) σ = 50 μm、2 ln(80/π) = 6.47、√6.47 = 2.54", near(math.hypot(14, 48), 50) and shown(2 * math.log(80 / pi), "6.47") and shown(math.sqrt(6.47), "2.54") and shown(math.sqrt(2 * math.log(80 / pi)), "2.54") and near(4 / (0.05 * pi), 80 / pi))
s0 = math.sqrt(2 * math.log(80 / pi))
check("標準3(3) p = 2.47σ = 1.2×10² μm = 0.12 mm。そこで全部の成分を入れた C が 0.05", shown(2 * pi / s0, "2.47") and shown(2 * pi / 2.54, "2.47") and shown(2 * pi / s0 * 50 / 100, "1.2") and shown(2 * pi / s0 * 0.050, "0.12") and near(contrast(2 * pi / s0, 1.0), 0.05, rel=1e-4))
check("標準3(4) p = 2.0 mm、σ = 0.050 mm：まん中 1、境目 1/2、暗い帯のまん中 0、帯の幅は σ の20倍", near(image(0, 2.0, 0.05), 1) and near(image(0.5, 2.0, 0.05), 0.5) and near(image(1.0, 2.0, 0.05), 0) and near(1.0 / 0.05, 20))
check("標準3(4) 境目から 2σ = 0.1 mm 離れると 0.98 と 0.02（1か0に近い）", shown(image(0.4, 2.0, 0.05), "0.98") and shown(image(0.6, 2.0, 0.05), "0.02"))
s4 = 2 * pi * 0.050 / 2.0
check("標準3(4) k₁σ = 0.157、√(2 ln 2) = 1.18、n ≤ 7.5、n = 7 は半分以上・n = 9 は半分未満", shown(s4, "0.157") and shown(math.sqrt(2 * math.log(2)), "1.18") and shown(1.18 / 0.157, "7.5") and math.exp(-(7 * s4) ** 2 / 2) > 0.5 > math.exp(-(9 * s4) ** 2 / 2))
check("標準3(4) C の式に入れると e^{…} = 0.988、1.26（1をこえる）。本当の C は 1", shown(math.exp(-s4**2 / 2), "0.988") and shown(4 / pi * math.exp(-s4**2 / 2), "1.26") and near(contrast(2.0, 0.05), 1))
check("標準3 確かめ 3番目まで入れて 0.768、1番目だけで 0.772（0.0111/3 = 0.0037）", shown(4 / pi * (math.exp(-0.5) - math.exp(-4.5) / 3), "0.768") and shown(4 / pi * math.exp(-0.5), "0.772") and shown(math.exp(-4.5) / 3, "0.0037"))
check("標準3 確かめ σ → 0 でもとの縞、σ → 大で一様な 1/2", near(image(0.1, 1, 1e-4), 1) and near(image(0.4, 1, 1e-4), 0) and near(image(0.1, 1, 3), 0.5))
check("標準3 誤り1 σ = 62 μm なら 0.15 mm", shown(2 * pi / s0 * 0.062, "0.15"))
s5 = math.sqrt(2 * math.log(4 / (0.0005 * pi)))
check("標準3 もう一歩 C = 0.0005 なら 1.6σ、0.05 のときの 0.64 倍", shown(2 * pi / s5, "1.6") and shown(s0 / s5, "0.64"))

# ══ 標準4　変換しても形の変わらない関数 ══════════════════════════
e0 = sp.exp(-x**2 / 2)
fs = [e0]
for _ in range(4):
    fs.append(sp.expand(x * fs[-1] - sp.diff(fs[-1], x)))
check("標準4(3) f₁ = 2x、f₂ = 4x²−2、f₃ = 8x³−12x（× e^{−x²/2}）", all(sp.simplify(fs[i] / e0 - p) == 0 for i, p in enumerate([1, 2 * x, 4 * x**2 - 2, 8 * x**3 - 12 * x])))
check("標準4(3) f₁′ = 2 − 2x²、f₂′ = 10x − 4x³（× e^{−x²/2}）", sp.simplify(sp.diff(fs[1], x) / e0 - (2 - 2 * x**2)) == 0 and sp.simplify(sp.diff(fs[2], x) / e0 - (10 * x - 4 * x**3)) == 0)
Xg = np.linspace(-14, 14, 28001)
fn = [sp.lambdify(x, f, "numpy") for f in fs]
ft = lambda F, q: trap(F(Xg) * np.exp(-1j * q * Xg), Xg)  # noqa: E731
r2 = math.sqrt(2 * pi)
lam = [r2, -1j * r2, -r2, 1j * r2, r2]
check("標準4(1)(3) 倍率は √(2π)·(1, −i, −1, i)、4回で √(2π) に戻る（数値の積分で）", all(near(ft(fn[i], q), lam[i] * fn[i](q), ab=1e-7) for i in range(5) for q in (0.4, 1.3, 2.2)))
check("標準4(1) 4つの値はどれも λ⁴ = 4π²、λ² = 2π（偶関数）と −2π（奇関数）", all(near(q**4, 4 * pi**2) for q in lam) and near(lam[2] ** 2, 2 * pi) and near(lam[1] ** 2, -2 * pi) and near(lam[3] ** 2, -2 * pi))
F4 = lambda v: (1 + v + 0.3 * v**2) * np.exp(-v * v)  # noqa: E731
K4 = np.linspace(-14, 14, 1401)
F4t = np.array([ft(F4, q) for q in K4])
check("標準4(1) 2回変換すると 2πf(−x)（偶関数でも奇関数でもない関数で）", all(near(trap(F4t * np.exp(-1j * K4 * y), K4), 2 * pi * F4(-y), ab=1e-6) for y in (0.3, -0.8, 1.5)))
G4 = lambda v: (2 - v) * np.exp(-0.7 * v * v)  # noqa: E731
G4t = np.array([ft(G4, q) for q in K4])
check("標準4(4) ∫f̃ g dk = ∫f g̃ dx", near(trap(F4t * G4(K4), K4), trap(F4(K4) * G4t, K4), ab=1e-7))
Q = lambda i, j: sp.integrate(sp.expand(fs[i] * fs[j]), (x, -sp.oo, sp.oo))  # noqa: E731
check("標準4(4) f₀〜f₃ はたがいに直交（∫f₀f₂ = 0、∫f₁f₃ = 0 も）", all(Q(i, j) == 0 for i in range(4) for j in range(i)))
check("標準4(4) ∫e^{−x²} = √π、∫x²e^{−x²} = √π/2", sp.integrate(sp.exp(-x**2), (x, -sp.oo, sp.oo)) == sp.sqrt(sp.pi) and sp.integrate(x**2 * sp.exp(-x**2), (x, -sp.oo, sp.oo)) == sp.sqrt(sp.pi) / 2)
check("標準4 確かめ f₂ の面積 2√(2π) = −√(2π)·f₂(0)", sp.simplify(sp.integrate(fs[2], (x, -sp.oo, sp.oo)) - 2 * sp.sqrt(2 * sp.pi)) == 0 and fs[2].subs(x, 0) == -2)
check("標準4(2) xf = f′ の解は e^{x²/2}（遠くで大きくなる）", sp.simplify(sp.diff(sp.exp(x**2 / 2), x) - x * sp.exp(x**2 / 2)) == 0)
check("標準4 誤り2 f₀ では kf₀ + f₀′ = 0", sp.simplify(x * e0 + sp.diff(e0, x)) == 0)
mx = [float(np.max(np.abs(f(Xg)))) for f in fn[:4]]
check("標準4 図1 大きさの最大 1、1.213、2.292、5.423", all(near(a, b, rel=3e-4) for a, b in zip(mx, (1, 1.2131, 2.292, 5.423))))

# ══ 標準5　ガンマ関数の積と、4乗のポテンシャルの周期 ════════════════
check("標準5(1) Γ(p) = 2∫x^{2p−1}e^{−x²}dx", all(near(2 * mp.quad(lambda s: s ** (2 * p - 1) * mp.exp(-s * s), [0, 1, 9]), mp.gamma(p)) for p in (1, 1.5, 2.7)))
ang = lambda p, q: mp.quad(lambda s: mp.cos(s) ** (2 * p - 1) * mp.sin(s) ** (2 * q - 1), [0, mp.pi / 4, mp.pi / 2])  # noqa: E731
check("標準5(1) Γ(p)Γ(q) = 2Γ(p+q)∫cos^{2p−1}φ sin^{2q−1}φ dφ", all(near(mp.gamma(p) * mp.gamma(q), 2 * mp.gamma(p + q) * ang(p, q)) for p, q in ((1.5, 2), (0.5, 0.5), (2, 3), (0.8, 1.3))))
I5 = mp.quad(lambda s: 2 / mp.sqrt((2 - s * s) * (1 + (1 - s * s) ** 2)), [0, 1])  # u = 1 − s² と置いて、端の大きくなるところを消す
g14, g34 = mp.gamma(0.25), mp.gamma(0.75)
check("標準5(3) ∫du/√(1−u⁴) = √πΓ(1/4)/(4Γ(3/4)) = 1.31", near(I5, mp.sqrt(mp.pi) * g14 / 4 / g34) and shown(I5, "1.31") and shown(1.77 * 3.63 / 4 / 1.23, "1.31"))
check("標準5(3) ½∫sin^{−1/2}φ dφ と同じ", near(I5, 0.5 * mp.quad(lambda s: 2 * s / mp.sqrt(mp.sin(s * s)), [0, mp.sqrt(mp.pi / 2)]), rel=1e-6))
check("標準5(3) 与えた値 Γ(1/4) = 3.63、Γ(3/4) = 1.23、√π = 1.77、2√2 = 2.83", shown(g14, "3.63") and shown(g34, "1.23") and shown(math.sqrt(pi), "1.77") and shown(2 * math.sqrt(2), "2.83"))
check("標準5(3) T の係数 √(2π)Γ(1/4)/(2Γ(3/4)) = 3.71", near(mp.sqrt(2 * mp.pi) * g14 / 2 / g34, 4 * I5 / mp.sqrt(2)) and shown(4 * I5 / mp.sqrt(2), "3.71") and shown(2.83 * 1.31, "3.71"))


def period(force, A, m, h):
    """x = A から静かに離し、4次の方法で追って、x = 0 を通る時刻の4倍を返す。"""
    y, v, tt = A, 0.0, 0.0
    a = lambda q: force(q) / m  # noqa: E731
    while True:
        k1, l1 = v, a(y)
        k2, l2 = v + h * l1 / 2, a(y + h * k1 / 2)
        k3, l3 = v + h * l2 / 2, a(y + h * k2 / 2)
        k4, l4 = v + h * l3, a(y + h * k3)
        y1 = y + h * (k1 + 2 * k2 + 2 * k3 + k4) / 6
        v += h * (l1 + 2 * l2 + 2 * l3 + l4) / 6
        tt += h
        if y1 <= 0:
            return 4 * (tt - h * (-y1) / (y - y1))
        y = y1


m5, k5, L5, A5 = 0.20, 80.0, 0.50, 0.10
c5 = k5 / (4 * L5**2)
P5 = period(lambda q: -4 * c5 * q**3, A5, m5, 1e-5)
check("標準5(3) c = 80 N/m³、√(m/c) = 0.050、T = 1.85 s（運動を追った周期とも一致）", near(c5, 80) and near(math.sqrt(m5 / c5), 0.05) and shown(P5, "1.85") and near(P5, 4 * float(I5) / math.sqrt(2) * 0.05 / 0.1, rel=1e-5) and shown(2.83 * 1.31 * 0.05 / 0.1, "1.85"))
T5g = 2.83 * 1.77 * 3.63 / (4 * 1.23) * 0.05 / 0.1  # 積分を 1.31 に丸めずに、与えた値のまま続けた計算
check("標準5(3) 与えた値のまま続けると、3桁では同じ 1.85 s、2桁では 1.8 s（1.31 に丸めてから進むと 1.9 s）", shown(T5g, "1.85") and shown(T5g, "1.8") and shown(2.83 * 1.31 * 0.05 / 0.1, "1.9") and shown(1.85 / 1.41, "1.31"))
stretch = lambda q: math.sqrt(L5**2 + q * q) - L5  # noqa: E731
Pr = period(lambda q: -2 * k5 * stretch(q) * q / math.sqrt(L5**2 + q * q), A5, m5, 1e-5)
check("標準5 問題文の近似：のび x²/(2L) は x = 0.10 m で約1%のずれ、近似しない力で追っても T は 1.9 s", abs(stretch(0.1) / (0.01 / (2 * L5)) - 1) < 0.011 and shown(Pr, "1.9"))
P5b = period(lambda q: -4 * c5 * q**3, 2 * A5, m5, 1e-5)
check("標準5(4) 振れ幅を2倍にすると周期は半分", near(P5b, P5 / 2, rel=1e-5))
vm = math.sqrt(2 * c5 / m5) * A5**2
check("標準5 確かめ まん中の速さ 0.283 m/s、その速さなら 1.41 s、比は 1.31", shown(vm, "0.283") and shown(4 * A5 / vm, "1.41") and shown(P5 / (4 * A5 / vm), "1.31"))
check("標準5 誤り1 角を 2π まで積分すると Γ(1/2)² = 4π、Γ(1/2) は2倍", near(math.sqrt(4 * pi), 2 * math.sqrt(pi)))
check("標準5 誤り2 π/2 = 1.57 は ∫du/√(1−u²) の値で、∫du/√(1−u⁴) はそれより小さい", shown(pi / 2, "1.57") and near(mp.quad(lambda s: 2 / mp.sqrt(2 - s * s), [0, 1]), pi / 2) and I5 < pi / 2)
for nn in (1, 3, 6):
    P_a, P_b = (period(lambda q: -nn * abs(q) ** (nn - 1), AA, 1.0, 1e-4) for AA in (1.0, 1.7))
    check(f"標準5 もう一歩 U = |x|^{nn} の周期は A^(1−n/2) に比例", near(P_b / P_a, 1.7 ** (1 - nn / 2), rel=1e-4))

# ══ 標準6　往復する物体は、どこに長くいるか ════════════════════════
ph = (np.arange(4000000) + 0.5) / 4000000 * 2 * pi
xx6 = np.cos(ph)
frac = lambda lo, hi: np.mean((xx6 > lo) & (xx6 < hi))  # noqa: E731
rho = lambda q: 1 / (pi * math.sqrt(1 - q * q))  # noqa: E731
check("標準6(1)(2) 幅 0.004 の範囲にいる時間の割合 ÷ 幅 = 1/(π√(A²−x²))", all(near(frac(q - 0.002, q + 0.002) / 0.004, rho(q), rel=1e-3) for q in (0, 0.5, -0.8, 0.95)))
check("標準6(2) |x| > A では 0、まん中で最も小さく 1/(πA)", frac(1.01, 2) == 0 and near(rho(0), 1 / pi) and all(rho(q) > rho(0) for q in (0.1, 0.5, 0.9)))
check("標準6(3) ∫ρ dx = 1、x² の平均 = A²/2（どちらの計算でも）", near(mp.quad(lambda s: 1 / mp.pi, [-mp.pi / 2, mp.pi / 2]), 1) and near(mp.quad(lambda s: mp.sin(s) ** 2 / mp.pi, [-mp.pi / 2, mp.pi / 2]), 0.5) and near(np.mean(xx6**2), 0.5))
check("標準6(4) |x| < A/2 は 1/3", near(frac(-0.5, 0.5), 1 / 3, rel=1e-5))
check("標準6(4) 両端 A/100 ずつ：√0.02 = 0.141、θ₀/π = 0.045、合わせて 0.090（9%）、一定の速さなら 1/100", shown(math.sqrt(0.02), "0.141") and shown(math.sqrt(0.02) / pi, "0.045") and shown(2 * math.sqrt(0.02) / pi, "0.090") and shown(frac(0.99, 2) + frac(-2, -0.99), "0.090") and near(2 * 0.01 / 2, 0.01))
check("標準6(4) 端から d までの割合は √d に比例（d を 1/100 にすると 1/10）", near(math.acos(1 - 1e-6) / math.acos(1 - 1e-4), 0.1, rel=1e-3))
check("標準6 確かめ せまい範囲 |x| < d では 2d/(πA) に近づく", near(frac(-0.01, 0.01), 0.02 / pi, rel=1e-3))
pos = [math.cos(j * pi / 12) for j in range(13)]
check("標準6 確かめ 12等分のうち |x| < A/2 の区間は4つ（4番目から8番目の点）", near(pos[4], 0.5) and near(pos[8], -0.5) and sum(1 for j in range(12) if max(abs(pos[j]), abs(pos[j + 1])) <= 0.5 + 1e-9) == 4)
check("標準6 誤り1 1回だけ数えると合計が 1/2", near(mp.quad(lambda s: 1 / (2 * mp.pi), [-mp.pi / 2, mp.pi / 2]), 0.5))
check("標準6 図2 一定の速さの 1/(2A) と交わるのは |x| = 0.77A", near(rho(0.7712), 0.5, rel=1e-3))

# ══ 標準7　微分でぼやけを取り消す ═══════════════════════════
l7 = 0.8
h7 = lambda s: mp.exp(-abs(s) / l7) / 2 / l7  # noqa: E731
check("標準7 h の面積は1、変換は 1/(1+ℓ²k²)", near(2 * mp.quad(h7, [0, 40]), 1) and near(2 * mp.quad(lambda s: h7(s) * mp.cos(1.7 * s), mp.linspace(0, 40, 41)), 1 / (1 + (l7 * 1.7) ** 2)))
f7 = lambda s: mp.exp(-(s - 0.4) ** 2)  # noqa: E731
g7f = lambda q: mp.quad(lambda s: f7(s) * h7(q - s), [-8, -2, q, 3, 8] if q < 3 else [-8, 0, 3, q, 9])  # noqa: E731
d2 = lambda F, q, e=mp.mpf("1e-3"): (-F(q + 2 * e) + 16 * F(q + e) - 30 * F(q) + 16 * F(q - e) - F(q - 2 * e)) / 12 / e**2  # noqa: E731
check("標準7(1) f = g − ℓ²g″（なめらかな f で、畳み込みを数値で積分して）", all(near(g7f(q) - l7**2 * d2(g7f, q), f7(q), rel=1e-6, ab=1e-7) for q in (-0.7, 0.2, 1.3)))
g7 = lambda q: 1 - math.exp(-q / l7) / 2 if q > 0 else math.exp(q / l7) / 2  # noqa: E731
check("標準7(2) 縁の像 1 − e^{−x/ℓ}/2（x > 0）、e^{x/ℓ}/2（x < 0）", all(near(mp.quad(h7, [-40, 0, q] if q > 0 else [-40, q]), g7(q)) for q in (0.5, 2.0, -0.5, -1.4)))
xs = sp.symbols("x", positive=True)
ls = sp.symbols("ell", positive=True)
gp, gm = 1 - sp.exp(-xs / ls) / 2, sp.exp(-xs / ls) / 2  # gm は x → −x と書いた左側
check("標準7(2) x = 0 で g = 1/2、g′ = 1/(2ℓ)（左右とも）", gp.subs(xs, 0) == gm.subs(xs, 0) == sp.Rational(1, 2) and sp.diff(gp, xs).subs(xs, 0) == 1 / (2 * ls) and -sp.diff(gm, xs).subs(xs, 0) == 1 / (2 * ls))
check("標準7(2) g − ℓ²g″ は x > 0 で 1、x < 0 で 0", sp.simplify(gp - ls**2 * sp.diff(gp, xs, 2)) == 1 and sp.simplify(gm - ls**2 * sp.diff(gm, xs, 2)) == 0)
mult = lambda lamb: 1 + (0.20 * 2 * pi / lamb) ** 2  # noqa: E731
check("標準7(3) 倍率：2.0 mm で 1.4（ℓ²q² = 0.395）、0.10 mm で約160（158 + 1）、1%が約1.6倍に", shown(mult(2.0) - 1, "0.395") and shown(mult(2.0), "1.4") and shown(mult(0.10) - 1, "158") and shown(mult(0.10) / 10, "16") and shown(mult(0.10) / 100, "1.6") and shown(pi**2, "9.87") and shown(0.040 * 9.87, "0.395") and shown(16 * 9.87, "158"))
q7 = sp.symbols("q", positive=True)
check("標準7(3) cos qx − ℓ²(cos qx)″ = (1 + ℓ²q²) cos qx", sp.simplify(sp.cos(q7 * x) - ls**2 * sp.diff(sp.cos(q7 * x), x, 2) - (1 + ls**2 * q7**2) * sp.cos(q7 * x)) == 0)
box = lambda F, q, a: mp.quad(F, [q - a / 2, q, q + a / 2]) / a  # noqa: E731
check("標準7(4) 幅 a の平均で cos kx は 2 sin(ka/2)/(ka) 倍", all(near(box(lambda s: mp.cos(kk * s), 0.3, 1.2), 2 * math.sin(kk * 0.6) / (kk * 1.2) * math.cos(kk * 0.3)) for kk in (0.7, 3.1)))
check("標準7(4) f₁ = 1 と f₂ = 1 + ½cos(2πx/a) の像はどちらも 1、波長 a, a/2, a/3 は消える", all(near(box(lambda s: 1 + mp.cos(2 * mp.pi * j * s) / 2, q, 1), 1) for j in (1, 2, 3) for q in (0, 0.2, 0.61)))
check("標準7 確かめ ℓ → 0 で倍率 1", near(1 + 0**2, 1))
check("標準7 誤り1 g + ℓ²g″ は x > 0 で 1 − e^{−x/ℓ}、x < 0 で e^{x/ℓ}", sp.simplify(gp + ls**2 * sp.diff(gp, xs, 2) - (1 - sp.exp(-xs / ls))) == 0 and sp.simplify(gm + ls**2 * sp.diff(gm, xs, 2) - sp.exp(-xs / ls)) == 0)
check("標準7 誤り2 1/(1+ℓ²q²) は約 1/160", shown(1 / mult(0.10) * 1000, "6.3") and shown(1000 / 160, "6.3"))

# ══ 標準8　2つの音を聞き分けるのに要る時間 ════════════════════════
f1, f2 = 440.0, 444.0
P8 = lambda f, TT: sum(math.sin(pi * (f - q) * TT) / (2 * pi * (f - q)) if abs(f - q) > 1e-12 else TT / 2 for q in (f1, f2))  # noqa: E731


def direct(f, TT, n=400001):
    s = np.linspace(-TT / 2, TT / 2, n)
    return trap((np.cos(2 * pi * f1 * s) + np.cos(2 * pi * f2 * s)) * np.exp(2j * pi * f * s), s)


check("標準8(1) 変換の式（直接の積分とのずれは、負の側の裾の分だけ＝山の高さの1%以下）", all(abs(direct(f, TT) - P8(f, TT)) < 0.01 * TT / 2 for TT in (0.5, 0.25) for f in (437.3, 440, 441.2, 442, 445)))
one = lambda d, TT: math.sin(pi * d * TT) / (2 * pi * d)  # noqa: E731
check("標準8(1) 1つの山：高さ PT/2、最初の0は ±1/T", near(one(1e-7, 0.5), 0.25) and abs(one(2, 0.5)) < 1e-12 and all(one(d, 0.5) > 0 for d in np.linspace(0.01, 1.99, 50)))
check("標準8(1) T = 0.50 s：440・444 Hz で PT/2、436・438・442・446・448 Hz で 0", near(P8(440, 0.5), 0.25) and near(P8(444, 0.5), 0.25) and all(abs(P8(q, 0.5)) < 1e-12 for q in (436, 438, 442, 446, 448)))
check("標準8(1) T = 0.50 s：440 Hz の山は 444 Hz でも、444 Hz の山は 440 Hz でも0（2 Hz おき）", all(abs(one(q - 440, 0.5)) < 1e-12 for q in (436, 438, 442, 444, 446, 448)) and all(abs(one(q - 444, 0.5)) < 1e-12 for q in (436, 438, 440, 442, 446, 448)))
check("標準8(1) T が 0.50 s より短いと、最初の0はすれちがう（T = 0.49 で 440 + 1/T > 444 − 1/T）", f1 + 1 / 0.49 > f2 - 1 / 0.49 and near(f1 + 1 / 0.5, f2 - 1 / 0.5))
check("標準8(2) T = 0.25 s：440・444 Hz で 0.50PT、442 Hz で (2/π)PT = 0.64PT = P/(2π)", near(P8(440, 0.25) / 0.25, 0.5) and near(P8(444, 0.25) / 0.25, 0.5) and near(P8(442, 0.25) / 0.25, 2 / pi) and near(P8(442, 0.25), 1 / (2 * pi)) and shown(2 / pi, "0.64"))
gr = [P8(442 + d, 0.25) for d in np.linspace(0, 5.9, 200)]
check("標準8(2) T = 0.25 s のグラフは 442 Hz を頂上とする1つの山（両側へ下がり続ける）", all(a > b for a, b in zip(gr, gr[1:])) and near(P8(438, 0.25), P8(446, 0.25)))
tt8 = np.linspace(-0.25, 0.25, 1001)
check("標準8(3) cos 440 + cos 444 = 2 cos(2π·2t) cos(2π·442t)", np.allclose(np.cos(2 * pi * 440 * tt8) + np.cos(2 * pi * 444 * tt8), 2 * np.cos(4 * pi * tt8) * np.cos(2 * pi * 442 * tt8)))
check("標準8(3) |cos 4πt| の周期 0.25 s（1秒に4回）、0.50 s は2回分", np.allclose(np.abs(np.cos(4 * pi * (tt8 + 0.25))), np.abs(np.cos(4 * pi * tt8))) and near(0.5 / 0.25, 2))
check("標準8(3) T = 0.050 s の端で cos 0.314 = 0.951（変化は5%）", shown(4 * pi * 0.025, "0.314") and shown(math.cos(4 * pi * 0.025), "0.951"))
check("標準8(4) Q ≥ 110（444 Hz なら 111）、2/γ ≥ 1/(4π) = 0.080 s", near(2 * pi * 440 / (8 * pi), 110) and near(444 / 4, 111) and shown(1 / (4 * pi), "0.080"))
lor = lambda w, gm: abs(1 / (gm / 2 - 1j * w) + 1 / (gm / 2 - 1j * (w - 8 * pi))) ** 2  # noqa: E731
check("標準8(4) γ = 8π なら、2つの山のまん中は両側の山より低い（分かれて見える）", lor(4 * pi, 8 * pi) < lor(0, 8 * pi))
check("標準8 確かめ 差 2 Hz なら 1.0 s、うなり2回分", near(2 / 2, 1.0) and near(1.0 * 2, 2))
check("標準8 誤り1 2π/T を使うと 4π/4 = 3.1 s、うなり12回以上", shown(4 * pi / 4, "3.1") and 4 * pi / 4 * 4 > 12)
fine = np.linspace(439, 441, 200001)
top = fine[np.argmax([P8(q, 0.5) for q in fine[::20]]) * 20]
check("標準8 もう一歩 T = 0.50 s の山のてっぺんは 440 Hz から外側へ約 0.25 Hz", shown(440 - top, "0.25"))
fine2 = np.linspace(439, 441, 20001)
top2 = fine2[int(np.argmax([P8(q, 1.5) for q in fine2]))]
check("標準8 もう一歩 録音を 1.5 s にすると、ずれは小さくなる", abs(440 - top2) < 0.3 * (440 - top))

# ══ 標準9　押し終わったあとに残る振動 ══════════════════════════
m9, w9 = 0.5, 3.0
k9 = m9 * w9**2
T0 = 2 * pi / w9


def residual(F, t0, t1, n=40000):
    """静止から力 F を受けて動く振動子を、4次の方法で追い、力が終わったあとの振れ幅とエネルギーを返す。"""
    h = (t1 - t0) / n
    y, v, s = 0.0, 0.0, t0
    a = lambda s, y: F(s) / m9 - w9**2 * y  # noqa: E731
    for _ in range(n):
        k1, l1 = v, a(s, y)
        k2, l2 = v + h * l1 / 2, a(s + h / 2, y + h * k1 / 2)
        k3, l3 = v + h * l2 / 2, a(s + h / 2, y + h * k2 / 2)
        k4, l4 = v + h * l3, a(s + h, y + h * k3)
        y += h * (k1 + 2 * k2 + 2 * k3 + k4) / 6
        v += h * (l1 + 2 * l2 + 2 * l3 + l4) / 6
        s += h
    return math.hypot(y, v / w9), 0.5 * m9 * v * v + 0.5 * k9 * y * y


Ft = lambda F, a, b: abs(mp.quad(lambda s: F(float(s)) * mp.exp(1j * w9 * s), mp.linspace(a, b, 13)))  # noqa: E731
Fa = lambda s: math.sin(pi * s / 1.7) * (1 + s)  # noqa: E731
A9, E9 = residual(Fa, 0, 1.7)
check("標準9(1) 残る振れ幅 = |F̃(ω₀)|/(mω₀)、エネルギー = |F̃(ω₀)|²/(2m)（運動を追った値と比べる）", near(A9, Ft(Fa, 0, 1.7) / (m9 * w9)) and near(E9, Ft(Fa, 0, 1.7) ** 2 / (2 * m9)))
check("標準9(2) 一定の力 F₀ = 1 を T だけ：(2F₀/k)|sin(ω₀T/2)|", all(near(residual(lambda s: 1.0, 0, q)[0], 2 / k9 * abs(math.sin(w9 * q / 2)), ab=1e-8) for q in (0.4, 1.1, T0 / 2, 2.7)))
check("標準9(2) 周期の1倍・2倍・3倍で残らない、半周期で最大 2F₀/k", all(residual(lambda s: 1.0, 0, j * T0)[0] < 1e-8 for j in (1, 2, 3)) and near(residual(lambda s: 1.0, 0, T0 / 2)[0], 2 / k9))
gau = lambda sg: (lambda s: math.exp(-s * s / 2 / sg**2) / (sg * math.sqrt(2 * pi)))  # noqa: E731
r10, r2_ = (residual(gau(q * T0), -8 * q * T0, 8 * q * T0)[0] * m9 * w9 for q in (0.1, 0.5))
check("標準9(3) ガウス形：周期の 1/10 で 0.82 倍、1/2 で 0.0072 倍（運動を追った値）", shown(r10, "0.82") and shown(r2_, "0.0072") and near(r10, math.exp(-(2 * pi / 10) ** 2 / 2), rel=1e-5) and near(r2_, math.exp(-pi**2 / 2), rel=1e-4))
check("標準9(3) 0.628、0.197、4.93", shown(2 * pi / 10, "0.628") and shown(0.628**2 / 2, "0.197") and shown((2 * pi / 10) ** 2 / 2, "0.197") and shown(pi**2 / 2, "4.93"))
rect = lambda q: residual(lambda s: 1 / (q * T0), 0, q * T0)[0] * m9 * w9  # noqa: E731  同じ力積 1 で、周期の q 倍だけ
check("標準9(4) 一定の加速度：周期の1倍で0、1.1倍で 0.09 倍、2.5倍で 0.13 倍", rect(1.0) < 1e-8 and shown(rect(1.1), "0.09") and shown(rect(2.5), "0.13"))
check("標準9(4) なめらかな加速度：周期が1.1倍に延びても 0.017 倍", shown(math.exp(-(pi / 1.1) ** 2 / 2), "0.017"))
check("標準9(4) 4σ は周期の2倍（σ = 周期/2）で、±2σ に力積の95%が入る", near(4 * 0.5, 2) and shown(math.erf(2 / math.sqrt(2)), "0.95"))
check("標準9 確かめ T がとても短いと F₀T/(mω₀)", near(residual(lambda s: 1.0, 0, 1e-3)[0], 1e-3 / (m9 * w9), rel=1e-5))
check("標準9 確かめ 半周期の仕事 F₀·2F₀/k = 残ったエネルギー 2F₀²/k", near(residual(lambda s: 1.0, 0, T0 / 2)[1], 2 / k9))
check("標準9 誤り2 0.82 倍と 0.0072 倍は100倍以上違う", r10 / r2_ > 100)

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
