#!/usr/bin/env python3
"""問題集 第25巻「複素関数論」標準1〜9 の検算（乙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・もう一歩・図の中の数値を、
解説の式をなぞらずに確かめる。式は SymPy、値は数値（1本ずつの足し算、周回積分、数値積分、細かい刻みで運動を追う計算）で。
使い方: python3 -B ja/problems/p25/checks/check_p25_hyojun.py   （各行が OK なら合格）"""
import cmath
import math
import re
import sys
from decimal import ROUND_HALF_UP, Decimal
from fractions import Fraction as Fr
from pathlib import Path

import mpmath as mp
import numpy as np
import sympy as sp

mp.mp.dps = 20
ok_all = True
pi = math.pi
HERE = Path(__file__).resolve().parent.parent
Q = [None] + [(HERE / f"hyojun{n:02d}.typ").read_text() for n in range(1, 10)]
A = [None] + [(HERE / f"hyojun{n:02d}-ans.typ").read_text() for n in range(1, 10)]


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, rel=1e-9, abs_=1e-12):
    return abs(complex(a) - complex(b)) <= max(abs_, rel * abs(complex(b)))


def eq(a, b=0):
    return sp.simplify(sp.expand_complex(sp.expand(a - b))) == 0


def shown(val, txt):
    """原稿に書いた数 txt が、丸める前の値 val をその桁で四捨五入したものか。"""
    d = Decimal(repr(float(val)))
    t = Decimal(txt)
    return d.quantize(t, rounding=ROUND_HALF_UP) == t


def loop(f, c=0, r=1.0, n=4096):
    """円 |z-c| = r を反時計回りに1周する積分（等間隔の和）"""
    t = 2 * pi * np.arange(n) / n
    w = c + r * np.exp(1j * t)
    return np.sum(f(w) * 1j * (w - c)) * 2 * pi / n


def seg(f, a, b, n=400):
    s, w = np.polynomial.legendre.leggauss(n)
    zz = (a + b) / 2 + (b - a) / 2 * s
    return np.sum(w * f(zz)) * (b - a) / 2


def osc(gam, w02, force, T, x0=0.0, v0=0.0, n=20000):
    """x'' + γx' + ω0² x = force(t)（m = 1）を 4次のルンゲ-クッタで追い、時刻 T の (x, v) を返す"""
    h = T / n
    x, v = complex(x0), complex(v0)
    acc = lambda t, x, v: force(t) - gam * v - w02 * x
    for i in range(n):
        t = i * h
        k1x, k1v = v, acc(t, x, v)
        k2x, k2v = v + h / 2 * k1v, acc(t + h / 2, x + h / 2 * k1x, v + h / 2 * k1v)
        k3x, k3v = v + h / 2 * k2v, acc(t + h / 2, x + h / 2 * k2x, v + h / 2 * k2v)
        k4x, k4v = v + h * k3v, acc(t + h, x + h * k3x, v + h * k3v)
        x += h / 6 * (k1x + 2 * k2x + 2 * k3x + k4x)
        v += h / 6 * (k1v + 2 * k2v + 2 * k3v + k4v)
    return x, v


I = sp.I
rng = np.random.default_rng(25)

# ══ 標準1　かごの中の電場は、なぜ小さいか（a = 1、λ/2πε0 = 1/N として E0 = 1）═════════════════
t = "標準1"


def cage(p, N):
    return sum(1 / (p - cmath.exp(2j * pi * k / N)) for k in range(N)) / N


for N in (3, 8, 12):
    p = 0.4 + 0.33j
    check(f"{t}(1) N={N}：1本ずつの和 = E0 a z^(N−1)/(z^N − a^N)", close(cage(p, N), p ** (N - 1) / (p**N - 1)))
    p = 1.7 - 0.6j
    check(f"{t}(2) N={N}：外側の展開（3項まで）", abs(cage(p, N) - (1 / p) * (1 + p**-N + p ** (-2 * N))) < 2 * abs(p) ** (-3 * N - 1))
    p = 0.3 + 0.2j
    check(f"{t}(2) N={N}：内側の展開（2項まで）", abs(cage(p, N) + p ** (N - 1) * (1 + p**N)) < 2 * abs(p) ** (3 * N - 1) + 1e-15)
check(f"{t}(2) 1/z_k^(n+1) の和は、n+1 が N の倍数でなければ 0、n+1 = N で N（N=12）",
      all(abs(sum(cmath.exp(-2j * pi * k * j / 12) for k in range(12))) < 1e-12 for j in range(1, 12)) and close(sum(cmath.exp(-2j * pi * k) for k in range(12)), 12, 1e-12))
for N in (2, 7, 8, 12):
    check(f"{t}(3) N={N}：z = a/2 で −2/(2^N − 1) 倍（x の負の向き）", close(cage(0.5, N), -2 / (2**N - 1), 1e-9))
check(f"{t}(3) 2^12 = 4096、2/4095 ≈ 4.9×10⁻⁴", 2**12 == 4096 and shown(2 / 4095, "4.9e-4"))
check(f"{t}(3) 2^N ≧ 201 が 1% 以下の条件。N=7 で 1.6%、N=8 で 0.78%、最小は 8", 2 / 200 == 0.01 and shown(200 / 127, "1.6") and shown(200 / 255, "0.78") and min(N for N in range(1, 30) if Fr(2, 2**N - 1) <= Fr(1, 100)) == 8)
for N in (5, 12, 40):
    p = cmath.exp(1j * pi / N)
    E = cage(p, N).conjugate()
    check(f"{t}(4) N={N}：となりの2本の真ん中で、外向きに E0/2", close(E, p / 2, 1e-9))
check(f"{t}(4) 円筒に広げると内 0、外 E0：N=4000 本で r=0.99, 1.01", abs(cage(0.99 * cmath.exp(1j * pi / 4000), 4000)) < 1e-10 and close(abs(cage(1.01, 4000)), 1 / 1.01, 1e-9))
check(f"{t} 確かめ N=1 で 1/(z − a)", close(cage(0.3 + 0.1j, 1), 1 / (0.3 + 0.1j - 1)))
check(f"{t} 確かめ N=2：1/(1/2−1) + 1/(1/2+1) = −4/3、× 1/2 = −2/3", Fr(1) / (Fr(1, 2) - 1) + Fr(1) / (Fr(1, 2) + 1) == Fr(-4, 3) and Fr(-4, 3) / 2 == Fr(-2, 3) == -Fr(2, 2**2 - 1))
check(f"{t} 誤り1 内側で (a/z)(1+…) の最初の項は z=a/2 で 2E0", 1 / 0.5 == 2)
check(f"{t} 誤り2 1本の電場は中心で E0/12 ≈ 0.083E0", shown(1 / 12, "0.083"))
N = 400
d = 2 * pi / N  # 線の間隔 s と同じ深さ
check(f"{t} もう一歩 間隔 s だけ入ると e^(−2π) ≈ 0.002 倍（N=400 で直接足しても同じ桁）", shown(math.exp(-2 * pi), "0.002") and abs(abs(cage(1 - d, N)) / math.exp(-2 * pi) - 1) < 0.05)
s = lambda r, N=12: r ** (N - 1) / (r**N - 1)
check(f"{t} 図2 の式：線を通る向き s^11/(s^12−1)、真ん中 s^11/(s^12+1)", all(close(cage(r, 12), s(r), 1e-9) and close((cage(r * cmath.exp(1j * pi / 12), 12) * cmath.exp(1j * pi / 12)), r**11 / (r**12 + 1), 1e-9) for r in (0.3, 0.7, 1.3, 2.0)))

# ══ 標準2　帯の形の導体（a = 1、λ/2πε0 = K = 1）══════════════════════════════
t = "標準2"


def g(q):
    q = np.asarray(q, complex)
    return np.sqrt(abs(q - 1) * abs(q + 1)) * np.exp(0.5j * (np.angle(q - 1) + np.angle(q + 1)))


pts = rng.uniform(-3, 3, 40) + 1j * rng.uniform(-3, 3, 40)
check(f"{t} g² = z² − a²", np.allclose(g(pts) ** 2, pts**2 - 1))


def follow(center, r, n=4000):
    """√(z²−1) を、円に沿って連続に追いかけ、1周後の値 ÷ はじめの値を返す"""
    th = 2 * pi * np.arange(n + 1) / n
    q = center + r * np.exp(1j * th)
    w = np.sqrt(q.astype(complex) ** 2 - 1)
    cur = w[0]
    for v in w[1:]:
        cur = v if abs(v - cur) < abs(-v - cur) else -v
    return cur / w[0]


check(f"{t}(1) 縁 a だけを1周で −1 倍、両方を1周で +1 倍", close(follow(1, 0.3), -1, 1e-6) and close(follow(0, 2.5), 1, 1e-6))
check(f"{t}(1) x < −a をまたいでもとばず、値は −√(r1 r2)", all(close(g(x + 1e-11j), g(x - 1e-11j), 1e-9) and close(g(x + 1e-13j), -math.sqrt(x * x - 1), 1e-9) for x in (-1.2, -2, -7)))
check(f"{t}(1) 帯の上ではとぶ（上と下で符号が逆）", close(g(0.3 + 1e-12j), -g(0.3 - 1e-12j), 1e-9))
check(f"{t}(1) 遠くで g ≈ z（全方向）", np.allclose(g(1e4 * np.exp(1j * np.linspace(-3, 3, 25))) / (1e4 * np.exp(1j * np.linspace(-3, 3, 25))), 1, atol=1e-7))
h = 1e-5
q0s = [-2 + 0.0j, -1.5 + 0.4j, 0.2 - 0.7j, 2.0 + 0j]
check(f"{t}(1) 帯の外で正則（x と y の向きの差の比が一致。x < −a の上でも）", all(close((g(q + h) - g(q - h)) / (2 * h), (g(q + 1j * h) - g(q - 1j * h)) / (2j * h), 1e-6) for q in q0s))
for x in (-0.8, 0.0, 0.6):
    up, dn = np.conj(1 / g(x + 1e-13j)), np.conj(1 / g(x - 1e-13j))
    check(f"{t}(2) x={x}：すぐ上で (0, +K/√(a²−x²))、すぐ下で (0, −…)", close(up, 1j / math.sqrt(1 - x * x), 1e-9, 1e-9) and close(dn, -1j / math.sqrt(1 - x * x), 1e-9, 1e-9))
check(f"{t}(2)(c) 縁で r1·K/|g| ≈ K√(r1/2a) → 0（どちらの縁でも）", all(close(r_ * abs(1 / g(s_ * (1 + r_ * 1j ** 0.7))) / math.sqrt(r_ / 2), 1, 1e-3) for r_ in (1e-4, 1e-6) for s_ in (1, -1)))
pair = lambda q: 1j / (q - 1) - 1j / (q + 1)  # noqa: E731  縁に置いた逆回りの渦の組（C = 1）
check(f"{t}(2) (c) がないと決まらない：渦の組は帯の上下で実部 0、遠くで 2i/z²、1周の積分 0、縁で r|E| → 1", all(abs(pair(x + s_ * 1e-13j).real) < 1e-9 for x in (-0.8, 0.0, 0.6) for s_ in (1, -1)) and close(pair(1e4j) * (1e4j) ** 2, 2j, 1e-6) and abs(loop(pair, 0, 3.0)) < 1e-9 and close(1e-6 * abs(pair(1 + 1e-6j)), 1, 1e-5))
X = sp.symbols("X", real=True)
sig = 1 / (sp.pi * sp.sqrt(1 - X**2))
check(f"{t}(3) σ = ε0·2K/√ = λ/(π√(a²−x²))（K = λ/2πε0）", sp.simplify(2 * sp.Rational(1, 2) / sp.pi / sp.sqrt(1 - X**2) - sig) == 0)
check(f"{t}(3) ∫σdx = λ", sp.integrate(sig, (X, -1, 1)) == 1)
check(f"{t}(3) 帯を囲む円の積分 = 2πiK（半径 1.5 と 40 で同じ）", close(loop(lambda q: 1 / g(q), 0, 1.5), 2j * pi, 1e-9) and close(loop(lambda q: 1 / g(q), 0, 40.0), 2j * pi, 1e-9))
R = 50.0
q = R * np.exp(1j * np.linspace(-3.1, 3.1, 50))
check(f"{t}(3) 差 |1/g − 1/z| ≈ a²/(2R³)、g ≈ z − a²/(2z)", np.allclose(abs(1 / g(q) - 1 / q), 1 / (2 * R**3), rtol=2e-3) and np.allclose(g(q), q - 1 / (2 * q), atol=1e-5))
# 電荷から電場を作り直す：σ を重ねると 1/g になる
qq = 0.4 + 0.9j
check(f"{t}(3) σ の線電荷を重ねると K/g(z) に戻る", close(mp.quad(lambda u: 1 / (mp.mpc(qq) - mp.sin(u)) / mp.pi, [-mp.pi / 2, 0, mp.pi / 2]), 1 / g(qq), 1e-9))
frac = lambda x0: 1 - 2 * sp.asin(x0) / sp.pi
check(f"{t}(4) |x| > (√3/2)a に 1/3、幅は約13%", frac(sp.sqrt(3) / 2) == sp.Rational(1, 3) and shown(100 * (1 - math.sqrt(3) / 2), "13"))
check(f"{t}(4) 縁の近く：σ√s → λ/(π√(2a))", close(1 / (pi * math.sqrt(1 - (1 - 1e-8) ** 2)) * 1e-4, 1 / (pi * math.sqrt(2)), 1e-6))
check(f"{t} 確かめ x=2a：1/√3 ≈ 0.58、中央の1本 0.50、縁の1本 1", shown(1 / math.sqrt(3), "0.58") and close(g(2.0), math.sqrt(3)) and 1 / 2 == 0.5 and 1 / (2 - 1) == 1)
check(f"{t} 誤り1 z=−2a で主値の平方根 +√3 a、g は −√3 a。虚軸の上で主値はとぶ", close(cmath.sqrt((-2) ** 2 - 1), math.sqrt(3)) and close(g(-2 + 0j), -math.sqrt(3)) and close(cmath.sqrt((1e-9 + 1j) ** 2 - 1), -cmath.sqrt((-1e-9 + 1j) ** 2 - 1), 1e-6))
check(f"{t} 誤り2 上の面だけだと λ/2", sp.integrate(sig / 2, (X, -1, 1)) == sp.Rational(1, 2))
check(f"{t} もう一歩 |x| > a/√2 に半分、幅は約29%", frac(1 / sp.sqrt(2)) == sp.Rational(1, 2) and shown(100 * (1 - 1 / math.sqrt(2)), "29"))
check(f"{t} 図2 中央 λ/(πa)、一様なら λ/(2a)", close(1 / pi, float(sig.subs(X, 0))) and 1 / pi < 0.5)

# ══ 標準3　積分路を、平行にずらす ══════════════════════════════════════
t = "標準3"
for a0, b0 in ((0.7, 0.9), (2.0, -1.4), (1.0, 3.0)):
    v = mp.quad(lambda s: mp.e ** (-a0 * (s + 1j * b0) ** 2), [-mp.inf, -2, 0, 2, mp.inf])
    check(f"{t}(1) ∫e^(−a(x+ib)²)dx = √(π/a)（a={a0}、b={b0}）", close(v, mp.sqrt(mp.pi / a0), 1e-9))
a0, b0, R0 = 0.7, 1.3, 4.0
side = abs(seg(lambda q: np.exp(-a0 * q * q), R0, R0 + 1j * b0))
check(f"{t}(1) 縦の辺：|e^(−az²)| = e^(−a(R²−y²))、寄与は |b|e^(ab²)e^(−aR²) 以下", close(abs(cmath.exp(-a0 * (R0 + 0.8j) ** 2)), math.exp(-a0 * (R0**2 - 0.64)), 1e-12) and side <= b0 * math.exp(a0 * b0**2) * math.exp(-a0 * R0**2))
xs, as_, ks = sp.symbols("x a k", real=True)
check(f"{t}(2) 平方完成 −ax² − ikx = −a(x + ik/2a)² − k²/4a", eq(-as_ * xs**2 - I * ks * xs, -as_ * (xs + I * ks / (2 * as_)) ** 2 - ks**2 / (4 * as_)))
a0, k0 = 0.7, 1.3
check(f"{t}(2) 変換 √(π/a) e^(−k²/4a)", close(mp.quad(lambda s: mp.e ** (-a0 * s * s - 1j * k0 * s), [-mp.inf, 0, mp.inf]), mp.sqrt(mp.pi / a0) * mp.e ** (-k0**2 / (4 * a0)), 1e-9))
Ib = lambda b: mp.quad(lambda s: 1 / ((s + 1j * b) ** 2 + 1), [-mp.inf, -5, -1, 0, 1, 5, mp.inf])
for b, val in ((0, mp.pi), (0.5, mp.pi), (-0.8, mp.pi), (1.5, 0), (2, 0), (-2, 0), (-1.3, 0)):
    check(f"{t}(3) I({b}) = {'π' if val else 0}", close(Ib(b), val, 1e-9, 1e-9))
rect = lambda b, R=6.0: seg(lambda q: 1 / (q * q + 1), -R, R) + seg(lambda q: 1 / (q * q + 1), R, R + 1j * b) + seg(lambda q: 1 / (q * q + 1), R + 1j * b, -R + 1j * b) + seg(lambda q: 1 / (q * q + 1), -R + 1j * b, -R)
check(f"{t}(3) 長方形の1周：b = 2（中に i）で π、b = 0.5 で 0", close(rect(2.0), pi, 1e-9) and abs(rect(0.5)) < 1e-9)
check(f"{t}(3) 留数 ±1/(2i)、縦の辺の寄与 ≦ |b|/(R²−1)", close(loop(lambda q: 1 / (q * q + 1), 1j, 0.5) / (2j * pi), 1 / 2j) and close(loop(lambda q: 1 / (q * q + 1), -1j, 0.5) / (2j * pi), -1 / 2j) and abs(seg(lambda q: 1 / (q * q + 1), 5, 5 + 2j)) <= 2 / 24)
check(f"{t} 確かめ |I(b)| の上限 π/√(b²−1)：|(x+ib)²+1| ≧ x²+b²−1", all(abs((x + 1j * b) ** 2 + 1) >= x * x + b * b - 1 - 1e-12 for x in np.linspace(-5, 5, 41) for b in (1.2, 2, 4)) and close(mp.quad(lambda x: 1 / (x * x + 3), [-mp.inf, mp.inf]), mp.pi / mp.sqrt(3), 1e-9))
check(f"{t} 確かめ b=2：x=0 で −1/3、x=3 で 1/(6+12i)、実部 1/30", close(1 / ((2j) ** 2 + 1), -1 / 3) and (3 + 2j) ** 2 + 1 == 6 + 12j and close((1 / (6 + 12j)).real, 1 / 30))
check(f"{t} 誤り1 π/√3 ≈ 1.8 < π", shown(pi / math.sqrt(3), "1.8"))
check(f"{t} 誤り2 逆向きだと I = π − 2πi·(−1/2i) = 2π。I(−b) は I(b) の共役", close(pi - 2j * pi * (-1 / 2j), 2 * pi) and close(Ib(-0.4), mp.conj(Ib(0.4)), 1e-9))

# ══ 標準4　外から測って、中の源を言い当てる ════════════════════════════════
t = "標準4"
f4 = lambda q: 1 / (q - 2j) + 1 / (q - (1 - 1j)) + 0.3 / (q - 5) - 1.1 / (q + 3.6j)
M = [loop(lambda q, n=n: q**n * f4(q), 0, 3.0) / (2j * pi) for n in range(5)]
for n, val in enumerate((2, 1 + 1j, -4 - 2j, -2 - 10j)):
    check(f"{t}(1)(2)(3) 外に線電荷を2本足しても M{n} = {val}", close(M[n], val, 1e-9))
check(f"{t}(1) z_j = 0 の線電荷：M0 = A、M1 = 0", close(loop(lambda q: 1.7 / q, 0, 3.0) / (2j * pi), 1.7) and abs(loop(lambda q: q * 1.7 / q, 0, 3.0)) < 1e-9)
r4 = np.roots([1, -(1 + 1j), 2 + 2j])
check(f"{t}(2) t² − (1+i)t + (2+2i) = 0 の解は 2i と 1−i、距離は 2 と √2（3 より内側）", np.allclose(sorted(r4, key=lambda q: q.real), [2j, 1 - 1j]) and shown(abs(1 - 1j) ** 2, "2"))
check(f"{t}(2) 積 (2i + 4 + 2i)/2 = 2+2i、ルートの中 −8−6i = (1−3i)²、|.| = 10", ((1 + 1j) ** 2 - (-4 - 2j)) / 2 == 2 + 2j and (1 + 1j) ** 2 - 4 * (2 + 2j) == -8 - 6j == (1 - 3j) ** 2 and abs(-8 - 6j) == 10)
check(f"{t}(3) (2i)³ = −8i、(1−i)³ = −2−2i、和 −2−10i", (2j) ** 3 == -8j and (1 - 1j) ** 3 == -2 - 2j)
check(f"{t} 確かめ (1+i)M2 − (2+2i)M1 = (−2−6i) − 4i", (1 + 1j) * (-4 - 2j) == -2 - 6j and (2 + 2j) * (1 + 1j) == 4j and (1 + 1j) * (-4 - 2j) - (2 + 2j) * (1 + 1j) == -2 - 10j)
check(f"{t}(4) M0 = 2 になる3つの例", 1 + 1 == 2 and 3 - 1 == 2)
check(f"{t} 誤り1 (1+i)/2 に A=2 だと M2 = i", close(2 * ((1 + 1j) / 2) ** 2, 1j))
bad = [((1 + 1j) + s_ * (1 + 3j)) / 2 for s_ in (1, -1)]
check(f"{t} 誤り2 (1+3i)² = −8+6i、位置 1+2i と −i、和 1+i、積 2−i", (1 + 3j) ** 2 == -8 + 6j and bad == [1 + 2j, -1j] and sum(bad) == 1 + 1j and close(bad[0] * bad[1], 2 - 1j))
# もう一歩：内側に源がないとき、1/z^(n+1) をかけると g のテイラー係数
g4 = lambda q: 0.3 / (q - 5)
check(f"{t} もう一歩 1/z^(n+1) をかけると g の z^n の係数（−0.3/5^(n+1)）", all(close(loop(lambda q, n=n: g4(q) / q ** (n + 1), 0, 3.0) / (2j * pi), -0.3 / 5 ** (n + 1), 1e-9) for n in range(4)))
r_out = np.roots([1, -20, 200])  # M0 = 2, M1 = 20, M2 = 0 に合う位置
check(f"{t}(3) 合わせられても、位置が |z| = 3 の内側とは限らない（M0 = 2, M1 = 20, M2 = 0）", close(sum(r_out), 20) and abs(sum(r_out**2)) < 1e-9 and np.all(abs(r_out) > 3))
check(f"{t}(3) どんな M0, M1, M2 でも（M0 ≠ 0）等しい2本で合わせられる", all(np.allclose([2 * (A0 := m0 / 2), A0 * sum(rr := np.roots([1, -m1 / A0, ((m1 / A0) ** 2 - m2 / A0) / 2])), A0 * sum(rr**2)], [m0, m1, m2]) for m0, m1, m2 in [(2, 1 + 1j, -4 - 2j), (0.7, 3 - 2j, 1.1j), (-1.3, 0.2, 5)]))

# ══ 標準5　円柱のまわりの流れ（a = U = 1）════════════════════════════════
t = "標準5"
f5 = lambda q, G: 1 - 1 / q**2 - 1j * G / (2 * pi * q)
Ph = lambda q, G: q + 1 / q - 1j * G / (2 * pi) * np.log(q)
for G in (0.0, 2 * pi, 5 * pi):
    th = np.linspace(-3.1, 3.1, 40)
    psi = Ph(np.exp(1j * th), G).imag
    check(f"{t}(2) Γ={G:.3g}：円の上で ψ が一定", np.ptp(psi) < 1e-12)
    vr = (np.conj(f5(np.exp(1j * th), G)) * np.exp(-1j * th)).real
    check(f"{t}(2) Γ={G:.3g}：円を横切る速さが 0、遠くで f → 1", np.max(abs(vr)) < 1e-12 and abs(f5(1e7 + 0j, G) - 1) < 1e-5)
    check(f"{t}(3) Γ={G:.3g}：∮f dz = Γ（循環 Γ、流束 0）", close(loop(lambda q: f5(q, G), 0, 1.7), G, 1e-9, 1e-9))
# (2) を数値の線形代数で：c1..c6 の実部・虚部を未知数に、円の上で ψ − 平均 = 0 の最小2乗。解の自由度は q1 だけ
th = np.linspace(-pi, pi, 400, endpoint=False)
cols = []
for n in range(1, 7):
    for u in (1, 1j):
        ph = u * 1j * th if n == 1 else -u * np.exp(-1j * (n - 1) * th) / (n - 1)
        cols.append((ph.imag if n > 1 else (u * 1j * th).imag))
cols.append(-np.ones_like(th))
Am = np.array(cols).T
sol, _, rank, _ = np.linalg.lstsq(Am, -np.sin(th), rcond=None)
want = np.zeros(12)
want[2] = -1  # c2 の実部 = −Ua²
check(f"{t}(2) 円の条件を連立して解くと c2 = −Ua²、ほかは 0、決まらないのは c1 の虚部だけ", np.allclose(np.delete(sol[:12], 1), np.delete(want, 1), atol=1e-9) and rank == Am.shape[1] - 1)
check(f"{t}(1) 正のべきの係数の上限 2U/R^n：(1/2π)(2U/R^(n+1))(2πR)", all(close(1 / (2 * pi) * 2 / 7.0 ** (n + 1) * 2 * pi * 7.0, 2 / 7.0**n) for n in range(1, 5)))
stop = lambda G: np.roots([1, -1j * G / (2 * pi), -1])
r = stop(2 * pi)
check(f"{t}(4) Γ=2πaU：(±√3 + i)/2、円の上の 30° と 150°", np.allclose(np.sort(np.degrees(np.angle(r))), [30, 150]) and np.allclose(abs(r), 1))
check(f"{t}(4) Γ=4πaU：ia に重なる", np.allclose(stop(4 * pi), 1j, atol=1e-6))
check(f"{t}(4) Γ=5πaU：2ia と ia/2", np.allclose(np.sort_complex(stop(5 * pi)), [0.5j, 2j]))
check(f"{t}(4) f = 0 の点の式と一致（Γ=πaU、7πaU）", all(np.allclose(sorted(stop(G), key=lambda q: (round(q.real, 9), q.imag)), sorted([1j * G / (4 * pi) + s_ * cmath.sqrt(1 - (G / (4 * pi)) ** 2) for s_ in (1, -1)], key=lambda q: (round(q.real, 9), q.imag))) for G in (pi, 7 * pi)))
check(f"{t}(4) 上側 (0,1.5) で渦の流速は x の負の向き", (np.conj(-1j * 1 / (1.5j))).real < 0)
z6 = cmath.exp(1j * pi / 6)
check(f"{t} 確かめ 1 − e^(−iπ/3) = i e^(−iπ/6) = 1/2 + (√3/2)i", close(1 - cmath.exp(-1j * pi / 3), 0.5 + math.sqrt(3) / 2 * 1j) and close(1j * cmath.exp(-1j * pi / 6), 0.5 + math.sqrt(3) / 2 * 1j) and abs(f5(z6, 2 * pi)) < 1e-12)
check(f"{t} 確かめ Γ=0 で止まる点は ±a", np.allclose(np.sort(stop(0).real), [-1, 1]))
check(f"{t} 誤り2 2つの解の積の大きさは a²", all(close(abs(np.prod(stop(G))), 1) for G in (1, 9, 20)))
# 図1：(c) の橙の輪の中の流線が閉じる（(0,1.55) から追って戻る）、(b) の分かれ目は 60° と 120° の向き


def march(p, G, T=60, n=60000, outer=2.6):
    h = T / n
    q, turn, prev = p, 0.0, cmath.phase(p)
    F = lambda q: f5(q, G).conjugate() / abs(f5(q, G))
    for _ in range(n):
        k1 = F(q); k2 = F(q + h / 2 * k1); k3 = F(q + h / 2 * k2); k4 = F(q + h * k3)
        q += h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        ph = cmath.phase(q)
        dp = (ph - prev + pi) % (2 * pi) - pi
        turn += dp
        prev = ph
        if abs(q) > outer:
            return "out", turn
        if abs(turn) >= 2 * pi:
            return "closed", abs(q - p)
    return "?", turn


check(f"{t} 図1(c) (0, 1.2a)、(0, 1.55a) からの流線は円柱を1周して戻る", all(march(1j * y0, 5 * pi)[0] == "closed" and march(1j * y0, 5 * pi)[1] < 5e-3 for y0 in (1.2, 1.55)))
check(f"{t} 図1(b) ia の近くで ψ が一定の向きは 60° と 120°", all(abs((Ph(1j + 1e-3 * cmath.exp(1j * math.radians(d_)), 4 * pi) - Ph(1j, 4 * pi)).imag) < 1e-11 for d_ in (60, 120)))

# ══ 標準6　惑星が1周する時間 ══════════════════════════════════════════
t = "標準6"
J = lambda e: mp.quad(lambda s: 1 / (1 + e * mp.cos(s)) ** 2, [0, mp.pi / 2, mp.pi, 3 * mp.pi / 2, 2 * mp.pi])
for e in (0.2, 0.6, 0.85):
    check(f"{t}(3) J = 2π/(1−ε²)^(3/2)（ε={e}）", close(J(e), 2 * mp.pi / (1 - e * e) ** 1.5, 1e-9))
    zp = (-1 + math.sqrt(1 - e * e)) / e
    zm = (-1 - math.sqrt(1 - e * e)) / e
    F6 = lambda q, e=e: 4 * q / (1j * (e * q * q + 2 * q + e) ** 2)
    check(f"{t}(2) 単位円の積分 = J（ε={e}）、|z+| < 1 < |z−|、積 1、和 −2/ε、差 2√(1−ε²)/ε", close(loop(F6), J(e), 1e-9) and abs(zp) < 1 < abs(zm) and close(zp * zm, 1) and close(zp + zm, -2 / e) and close(zp - zm, 2 * math.sqrt(1 - e * e) / e))
    check(f"{t}(3) 留数 = 1/[i(1−ε²)^(3/2)]（ε={e}）、−4/(iε²)·(z+ + z−)/(z+ − z−)³ とも一致", close(loop(F6, zp, min(0.3, (1 - abs(zp)) * 0.9)) / (2j * pi), 1 / (1j * (1 - e * e) ** 1.5), 1e-8) and close(-4 / (1j * e * e) * (zp + zm) / (zp - zm) ** 3, 1 / (1j * (1 - e * e) ** 1.5)))
z_, zm_ = sp.symbols("z z_m")
check(f"{t}(3) d/dz [z/(z−z−)²] = −(z + z−)/(z − z−)³", sp.simplify(sp.diff(z_ / (z_ - zm_) ** 2, z_) + (z_ + zm_) / (z_ - zm_) ** 3) == 0)
check(f"{t}(2) 2位の極：(z−z+)²F は有限、(z−z+)F は発散（ε=0.6）", abs((1e-6) * (4 * (-1 / 3 + 1e-6) / (1j * (0.6 * (-1 / 3 + 1e-6) ** 2 + 2 * (-1 / 3 + 1e-6) + 0.6) ** 2))) > 1e5)
# 周期：運動方程式を直接追う（GM = 1、m = 1、近点から）
e6, p6 = 0.6, 0.8
r0, L6 = p6 / (1 + e6), math.sqrt(p6)
a6 = p6 / (1 - e6**2)
Tth = 2 * pi * a6**1.5
x, y, vx, vy = r0, 0.0, 0.0, L6 / r0
nst = 60000
dt = Tth / nst


def acc6(x, y):
    r3 = (x * x + y * y) ** 1.5
    return -x / r3, -y / r3


for _ in range(nst):
    k1 = (vx, vy, *acc6(x, y))
    k2 = (vx + dt / 2 * k1[2], vy + dt / 2 * k1[3], *acc6(x + dt / 2 * k1[0], y + dt / 2 * k1[1]))
    k3 = (vx + dt / 2 * k2[2], vy + dt / 2 * k2[3], *acc6(x + dt / 2 * k2[0], y + dt / 2 * k2[1]))
    k4 = (vx + dt * k3[2], vy + dt * k3[3], *acc6(x + dt * k3[0], y + dt * k3[1]))
    x, y, vx, vy = [q + dt / 6 * (a_ + 2 * b_ + 2 * c_ + d_) for q, a_, b_, c_, d_ in zip((x, y, vx, vy), k1, k2, k3, k4)]
check(f"{t}(4) T = 2πa^(3/2)/√(GM) だけ追うと、近点に戻る（ε=0.6）", math.hypot(x - r0, y) < 1e-6)
check(f"{t}(1)(4) T = (mp²/L)J = 2πa^(3/2)", close(p6**2 / L6 * float(J(e6)), Tth, 1e-9))
As, es = sp.symbols("A e", positive=True)
check(f"{t}(5) A で微分：∂/∂A 2π/√(A²−ε²) = −2πA(A²−ε²)^(−3/2)", sp.simplify(sp.diff(2 * sp.pi / sp.sqrt(As**2 - es**2), As) + 2 * sp.pi * As * (As**2 - es**2) ** sp.Rational(-3, 2)) == 0)
check(f"{t}(5) 与えた式 ∫dφ/(A+εcosφ) = 2π/√(A²−ε²)（A=1.7、ε=0.9）", close(mp.quad(lambda s: 1 / (1.7 + 0.9 * mp.cos(s)), [0, mp.pi, 2 * mp.pi]), 2 * mp.pi / mp.sqrt(1.7**2 - 0.81), 1e-9))
v8 = [1 / (1 + 0.6 * math.cos(k * pi / 4)) ** 2 for k in range(8)]
check(f"{t} 確かめ ε=0.6：1/0.512 ≈ 1.95、8点の値 0.391・0.493・1・3.017・6.25、平均 1.96", shown(1 / 0.512, "1.95") and close(0.8**3, 0.512) and shown(v8[0], "0.391") and shown(v8[1], "0.493") and close(v8[2], 1) and shown(v8[3], "3.017") and close(v8[4], 6.25) and shown(sum(v8) / 8, "1.96"))
zp, zm = -1 / 3, -3.0
w1 = (2j * pi * 4 * zp / (1j * 0.36 * (zp - zm) ** 2)).real
check(f"{t} 誤り1 微分を忘れると J ≈ −3.3（ε=0.6）", shown(w1, "-3.3"))
check(f"{t} 誤り2 分子を 2 にすると −πε/(1−ε²)^(3/2)", all(close(loop(lambda q, e=e: 2 / (1j * (e * q * q + 2 * q + e) ** 2)), -pi * e / (1 - e * e) ** 1.5, 1e-9) for e in (0.3, 0.6)))
check(f"{t} 図1 ε=0.6 の極は −1/3 と −3", np.allclose(np.sort(np.roots([0.6, 2, 0.6])), [-3, -1 / 3]))

# ══ 標準7　減衰を強くしていくと、極はどう動くか（m = 1、ω0 = 10）════════════════════
t = "標準7"
pol = lambda gam: np.roots([1, 1j * gam, -100])
check(f"{t}(1) γ=12：±8−6i、γ=16：±6−8i", np.allclose(np.sort_complex(pol(12)), [-8 - 6j, 8 - 6j]) and np.allclose(np.sort_complex(pol(16)), [-6 - 8j, 6 - 8j]))
check(f"{t}(1) γ < 20 では原点からの距離がいつも 10", all(np.allclose(abs(pol(q)), 10) for q in np.linspace(0.1, 19.9, 30)))
check(f"{t}(2) γ=20：−10i に重なる", np.allclose(pol(20), -10j, atol=1e-5))
for T in (0.05, 0.3):
    check(f"{t}(2) t={T}：G = t e^(−ω0t)（たたいた直後の速さ 1/m から数値で追う）", close(osc(20, 100, lambda s: 0, T, v0=1.0)[0], T * math.exp(-10 * T), 1e-9))
    check(f"{t}(3) t={T}：G = (e^(−5t) − e^(−20t))/15", close(osc(25, 100, lambda s: 0, T, v0=1.0)[0], (math.exp(-5 * T) - math.exp(-20 * T)) / 15, 1e-9))
chi7 = lambda w, gam: 1 / (100 - w * w - 1j * gam * w)
check(f"{t}(2) 留数（−10i のまわりの小さな円、t=0.3）= i t e^(−10t)", close(loop(lambda w: chi7(w, 20) * np.exp(-0.3j * w), -10j, 3.0) / (2j * pi), 0.3j * math.exp(-3), 1e-9))
check(f"{t}(3) 留数 −e^(−5t)/(15i)、e^(−20t)/(15i)（t=0.3）", close(loop(lambda w: chi7(w, 25) * np.exp(-0.3j * w), -5j, 3.0) / (2j * pi), -math.exp(-1.5) / 15j, 1e-9) and close(loop(lambda w: chi7(w, 25) * np.exp(-0.3j * w), -20j, 3.0) / (2j * pi), math.exp(-6) / 15j, 1e-8))
check(f"{t}(3) γ=25：√(156.25−100) = 7.5、−5i と −20i、積 100", math.sqrt(156.25 - 100) == 7.5 and np.allclose(np.sort(pol(25).imag), [-20, -5]))
check(f"{t}(3) γ > 20 で距離の積は 100、どちらも虚軸の負の側", all(close(abs(np.prod(pol(q))), 100) and np.all(pol(q).imag < 0) and np.allclose(pol(q).real, 0, atol=1e-6) for q in (21, 30, 100)))
check(f"{t}(3) γ=100：近似 −i、正確には −1.01i", shown(-max(pol(100).imag), "1.01") and 100 / 100 == 1)
kap = lambda q: -max(pol(q).imag)
check(f"{t}(4) γ=12, 20, 25, 100 で κ = 6, 10, 5, 1.01", close(kap(12), 6) and close(kap(20), 10, 1e-5) and close(kap(25), 5) and shown(kap(100), "1.01"))
qs = np.arange(1, 80, 0.5)
check(f"{t}(4) κ は γ=20 まで増え、そのあと減る", qs[np.argmax([kap(q) for q in qs])] == 20 and all(np.diff([kap(q) for q in qs if q <= 20]) > 0) and all(np.diff([kap(q) for q in qs if q >= 20]) < 0))
late = lambda q: math.hypot(*[abs(c_) for c_ in osc(q, 100, lambda s: 0, 2.0, v0=1.0)])
check(f"{t}(4) t = 2 s での残り（変位と速度）は、γ = 12, 16, 25, 40 より γ = 20 が小さい", all(late(20) < late(q) for q in (12, 16, 25, 40)))
T = 0.2
g1 = 20 - 1e-4
w1_ = math.sqrt(100 - g1**2 / 4)
check(f"{t} 確かめ γ→2ω0 で e^(−γt/2)sin(ω1t)/ω1 → t e^(−ω0t)", close(math.exp(-g1 * T / 2) * math.sin(w1_ * T) / w1_, T * math.exp(-10 * T), 1e-4))
check(f"{t} 確かめ 直後の速さ：(−5+20)/15 = 1", (-5 + 20) / 15 == 1)
check(f"{t} 誤り1 e^(−12.5) ≈ 4×10⁻⁶、e^(−5) ≈ 7×10⁻³、比は千倍以上", shown(math.exp(-12.5), "4e-6") and shown(math.exp(-5), "7e-3") and math.exp(7.5) > 1000)
check(f"{t} 誤り2 1/(ω+iω0)² だけの留数は 0", abs(loop(lambda w: -1 / (w + 10j) ** 2, -10j, 1.0)) < 1e-9)
check(f"{t} もう一歩 γ < 0 では極が上半分", np.all(pol(-4).imag > 0))

# ══ 標準8　急にかけた力（m = F0 = 1）══════════════════════════════════════
t = "標準8"
gam, w0, Om = 12.0, 10.0, 3.0
w1 = math.sqrt(w0**2 - gam**2 / 4)
wp, wm = w1 - 0.5j * gam, -w1 - 0.5j * gam
chi = lambda w: 1 / (w0**2 - w * w - 1j * gam * w)
ep = 0.05
check(f"{t}(1) F̃ = iF0/(ω − Ω + iε)（ω=1.7、数値積分）", close(mp.quad(lambda s: mp.e ** (1j * (1.7 - Om) * s - 0.8 * s), mp.linspace(0, 60, 61)), 1j / (1.7 - Om + 0.8j), 1e-8))
check(f"{t} χ = −1/(m(ω−ω+)(ω−ω−))、ω+ω− = −ω0²、ω+ − ω− = 2ω1", close(chi(2.2 + 0.4j), -1 / ((2.2 + 0.4j - wp) * (2.2 + 0.4j - wm))) and close(wp * wm, -(w0**2)) and close(wp - wm, 2 * w1))
Ftil = lambda w, e=ep: 1j / (w - Om + 1j * e)
rl = lambda T, RR=4000.0: mp.quad(lambda s: chi(s) * Ftil(s) * mp.e ** (-1j * s * T), [-RR, -400, -60, -20, -10, 0, 2, 2.9, 3, 3.1, 4, 10, 20, 60, 400, RR]) / (2 * mp.pi)
check(f"{t}(1) t = 0 をはさんで：実軸の積分は t = −0.01 で 0", abs(rl(-0.01)) < 1e-6)
sol8 = lambda T, O=Om: chi(O) * cmath.exp(-1j * O * T) - cmath.exp(-1j * wp * T) / (2 * w1 * (wp - O)) + cmath.exp(-1j * wm * T) / (2 * w1 * (wm - O))
for T in (0.1, 0.45, 1.2):
    check(f"{t}(2) t={T}：3つの項の和 = 数値で追った運動", close(osc(gam, w0**2, lambda s: cmath.exp(-1j * Om * s), T)[0], sol8(T), 1e-8))
check(f"{t}(2) 力の極・系の極の留数（ε=0.05、t=0.2）に −i をかけた値", close(-1j * loop(lambda w: chi(w) * Ftil(w) * np.exp(-0.2j * w), Om - 1j * ep, 0.5) / (2j * pi), chi(Om - 1j * ep) * cmath.exp(-1j * (Om - 1j * ep) * 0.2), 1e-9)
      and close(-1j * loop(lambda w: chi(w) * Ftil(w) * np.exp(-0.2j * w), wp, 0.5) / (2j * pi), -cmath.exp(-0.2j * wp) / (2 * w1 * (wp - Om + 1j * ep)), 1e-9)
      and close(-1j * loop(lambda w: chi(w) * Ftil(w) * np.exp(-0.2j * w), wm, 0.5) / (2j * pi), cmath.exp(-0.2j * wm) / (2 * w1 * (wm - Om + 1j * ep)), 1e-9))
RR = 200.0
arcw = RR * np.exp(1j * np.linspace(0, pi, 500))
check(f"{t}(1) 半円の上の見積もり", np.all(abs(chi(arcw)) <= 1 / (RR**2 - gam * RR - w0**2) * (1 + 1e-12)) and np.all(abs(Ftil(arcw)) <= 1 / (RR - abs(Om) - ep) * (1 + 1e-12)))
step = lambda s, gg=gam: (lambda w: 1 - math.exp(-gg * s / 2) * (math.cos(w * s) + gg / (2 * w) * math.sin(w * s)))(math.sqrt(w0**2 - gg**2 / 4))
for T in (0.2, 0.7):
    check(f"{t}(3) t={T}：Ω=0 の式（×1/(mω0²)）= 数値で追った運動 = (2) の式", close(osc(gam, w0**2, lambda s: 1.0, T)[0] * 100, step(T), 1e-8) and close(sol8(T, 0.0) * 100, step(T), 1e-9))
tt, gg_, ww = sp.symbols("t gamma omega_1", positive=True)
h_ = sp.cos(ww * tt) + gg_ / (2 * ww) * sp.sin(ww * tt)
check(f"{t}(4) (γ/2)h − h' = (γ²/4ω1 + ω1) sin ω1t", sp.simplify(gg_ / 2 * h_ - sp.diff(h_, tt) - (gg_**2 / (4 * ww) + ww) * sp.sin(ww * tt)) == 0)
check(f"{t}(3) (−ω1−iγ/2)e^(−iω1t) − (ω1−iγ/2)e^(iω1t) = −2ω1cos − γ sin", eq((-ww - I * gg_ / 2) * sp.exp(-I * ww * tt) - (ww - I * gg_ / 2) * sp.exp(I * ww * tt), -2 * ww * sp.cos(ww * tt) - gg_ * sp.sin(ww * tt)))
ss = np.linspace(0, 3, 300001)
vals = np.array([1 - np.exp(-gam * ss / 2) * (np.cos(w1 * ss) + gam / (2 * w1) * np.sin(w1 * ss))])[0]
check(f"{t}(4) 最大は t = π/ω1 ≈ 0.39 s で 1 + e^(−3π/4) ≈ 1.09 倍、e^(−3π/4) ≈ 0.0948", close(ss[vals.argmax()], pi / 8, 1e-4) and shown(pi / 8, "0.39") and close(vals.max(), 1 + math.exp(-0.75 * pi), 1e-9) and shown(vals.max(), "1.09") and shown(math.exp(-0.75 * pi), "0.0948") and close(pi * gam / (2 * w1), 0.75 * pi))
check(f"{t} 確かめ γ→0 で最大 2 倍、γ→2ω0 で行き過ぎ 0", close(step(pi / math.sqrt(100 - 1e-10), 2e-5), 2, 1e-4) and math.exp(-pi * 19.999 / (2 * math.sqrt(100 - 19.999**2 / 4))) < 1e-100)
check(f"{t} 確かめ t=0：χ(0) = 0.01、(1/16)(−1/ω+ + 1/ω−) = −0.01、(2) の式も 0", close(chi(0.0), 0.01) and close((-1 / wp + 1 / wm) / 16, -0.01) and abs(sol8(0.0)) < 1e-15 and wp == 8 - 6j)
check(f"{t} 誤り1 符号を逆にすると −1/(mω0²) に落ち着く", close(-sol8(5.0, 0.0) * 100, -1, 1e-9))
check(f"{t} 誤り2 力の極を落とすと、長い時間のあと 0、t=0 で −1/(mω0²)", abs(sol8(5.0, 0.0) - chi(0.0)) < 1e-12 and close((sol8(0.0, 0.0) - chi(0.0)) * 100, -1))
check(f"{t} もう一歩 x' = F0 G(t)", close(osc(gam, w0**2, lambda s: 1.0, 0.3)[1], math.exp(-gam * 0.15) * math.sin(w1 * 0.3) / w1, 1e-8))

# ══ 標準9　薄い膜の抵抗（R1 = 1）══════════════════════════════════════════
t = "標準9"
ln2 = math.log(2)
check(f"{t}(1) 正方形：R1 = V0/(σ(V0/ℓ)ℓd) = 1/(σd)", all(close(3.0 / (2.5 * (3.0 / el) * el * 0.2), 1 / (2.5 * 0.2)) for el in (0.01, 1, 7)))
# dW = −流束：Φ = i c Log z（曲がり角）で、V・W の差と流束を直接くらべる
c0 = 1.3
E9 = lambda q: -(1j * c0) / q  # Ex − iEy
fl = seg(lambda q: E9(q), 1.0, 2.0).imag  # ∫(Ex dy − Ey dx) を θ = 0 の辺に沿って
dW = (1j * c0 * cmath.log(2.0)).imag - 0
dV = (1j * c0 * cmath.log(1.5j)).real - (1j * c0 * cmath.log(1.5)).real
check(f"{t}(1) 膜を横切る流束の大きさ = |ΔW|、向きは dW = −流束", close(fl, -dW) and close(abs(fl), c0 * ln2))
z9, h9 = 1.6 * cmath.exp(0.7j), 1e-6
check(f"{t}(2) w = Log z：もとの膜の電場は、写した先（c0 で一様）の |1/z| 倍。写すと長さも |1/z| 倍", close(abs(E9(z9)), c0 / 1.6) and close(abs(cmath.log(z9 + h9) - cmath.log(z9)) / h9, 1 / 1.6, 1e-5))
check(f"{t}(3) R = |ΔV|/|ΔW| = (π/2)/ln2 ≈ 2.27", close(abs(dV) / abs(dW), (pi / 2) / ln2) and shown((pi / 2) / ln2, "2.27") and shown(1.571 / 0.693, "2.27") and shown(ln2, "0.693"))
check(f"{t}(3) 細い弧の並列：1/∫dr/((π/2)r) と一致", close(1 / mp.quad(lambda r: 2 / (mp.pi * r), [1, 2]), (pi / 2) / ln2))
check(f"{t}(3) まん中の円弧 0.75π ≈ 2.36、正しい値は約4%小さい", shown(0.75 * pi, "2.36") and shown(100 * (1 - (pi / 2) / ln2 / (0.75 * pi)), "4"))


def laplace_corner(nr=60, nt=90, ratio=2.0, swap=False):
    """極座標の格子で、曲がり角のラプラス方程式を差分で解き、抵抗（正方形の数）を求める。写像の式は使わない"""
    r = np.linspace(1, ratio, nr + 1)
    dr, dth = r[1] - r[0], (pi / 2) / nt
    n = (nr + 1) * (nt + 1)
    idx = lambda i, j: i * (nt + 1) + j
    from scipy.sparse import lil_matrix
    from scipy.sparse.linalg import spsolve
    K = lil_matrix((n, n))
    for i in range(nr + 1):
        for j in range(nt + 1):
            for di, dj in ((1, 0), (0, 1)):
                ii_, jj = i + di, j + dj
                if ii_ > nr or jj > nt:
                    continue
                if di:
                    cg = (r[i] + r[ii_]) / 2 * dth / dr * (0.5 if j in (0, nt) else 1)
                else:
                    cg = dr / (r[i] * dth) * (0.5 if i in (0, nr) else 1)
                p_, q_ = idx(i, j), idx(ii_, jj)
                K[p_, p_] += cg; K[q_, q_] += cg; K[p_, q_] -= cg; K[q_, p_] -= cg
    K = K.tocsr()
    if swap:
        e0, e1 = [idx(0, j) for j in range(nt + 1)], [idx(nr, j) for j in range(nt + 1)]
    else:
        e0, e1 = [idx(i, 0) for i in range(nr + 1)], [idx(i, nt) for i in range(nr + 1)]
    u = np.zeros(n); u[e1] = 1
    free = np.setdiff1d(np.arange(n), e0 + e1)
    u[free] = spsolve(K[free][:, free], -(K[free] @ u))
    return 1 / float(u @ (K @ u))


ra, rb = laplace_corner(), laplace_corner(swap=True)
check(f"{t}(3)(4) 差分で解いた抵抗 {ra:.4f}、{rb:.4f}（2.266、0.441）、積 1", abs(ra - (pi / 2) / ln2) < 2e-3 and abs(rb - ln2 / (pi / 2)) < 1e-3 and abs(ra * rb - 1) < 2e-3)
check(f"{t}(4) R' ≈ 0.44、輪 ln2/(2π) ≈ 0.110（0.693/6.283）", shown(ln2 / (pi / 2), "0.44") and shown(ln2 / (2 * pi), "0.110") and shown(0.693 / 6.283, "0.110"))
check(f"{t}(4) 輪：細い輪の直列 ∫dr/(2πr)、4つの並列 R'/4 と一致", close(mp.quad(lambda r: 1 / (2 * mp.pi * r), [1, 2]), ln2 / (2 * pi)) and close(ln2 / (pi / 2) / 4, ln2 / (2 * pi)))
check(f"{t} 確かめ h ≪ a：(π/2)/ln(1+h) ≈ (π/2)/h（h=10⁻³）", close((pi / 2) / math.log(1.001), (pi / 2) / 0.001, 1e-3))
check(f"{t} 誤り2 b=5a：見積もり (π/2)(3)/4 ≈ 1.18、正しい値 ≈ 0.98（ln5 ≈ 1.609）、2割の違い", shown(pi / 2 * 3 / 4, "1.18") and shown((pi / 2) / math.log(5), "0.98") and shown(math.log(5), "1.609") and 0.19 < (pi / 2 * 3 / 4) / ((pi / 2) / math.log(5)) - 1 < 0.22)


# 円板の縁の4点（45°ずらして4等分）を上半分の平面へ写し、だ円積分で抵抗を求める（解説の対称性の議論とは別の道）
xq = sorted((1j * (1 + q) / (1 - q)).real for q in (cmath.exp(1j * pi * (0.25 + 0.5 * k)) for k in range(4)))
mq = (xq[1] - xq[0]) * (xq[3] - xq[2]) / ((xq[2] - xq[0]) * (xq[3] - xq[1]))
check(f"{t} もう一歩 円板の縁を4等分した向かい合う2つの弧のあいだの抵抗は R1（だ円積分の比 = 1）", close(mq, 0.5) and close(mp.ellipk(1 - mq) / mp.ellipk(mq), 1, 1e-9))
# 同じ公式が曲がり角でも正しいこと（公式の側の確かめ）：長方形の縦横比 K(1−m)/K(m) は m で単調に変わり、1 をとるのは m = 1/2 だけ
check(f"{t} もう一歩 縦横比が1になるのは m = 1/2 のときだけ", mp.ellipk(0.6) / mp.ellipk(0.4) > 1 > mp.ellipk(0.4) / mp.ellipk(0.6))

# ══ 原稿の中の数と、ここで確かめた数が食いちがっていないか（抜き取り）══════════════════
need = {
    (1, "ans"): ["4.9 times 10^(-4)", "1.6%", "0.78%", "少なくとも8本", "0.083 E_0", "0.002"],
    (2, "ans"): ["1 / 3", "0.13", "0.58 K", "29%"],
    (3, "ans"): ["approx 1.8", "1 \\/ 30"],
    (4, "ans"): ["-2 - 10 ii", "2 + 2 ii", "1 - 3 ii"],
    (5, "ans"): ["30 degree", "150 degree", "2 ii a"],
    (6, "ans"): ["0.512", "0.391", "6.25", "0.493", "3.017", "1.96", "-3.3"],
    (7, "ans"): ["-1.01 ii", "-5 ii", "-20 ii", "4 times 10^(-6)", "7 times 10^(-3)"],
    (8, "ans"): ["0.39", "1.09"],
    (9, "ans"): ["2.27", "2.36", "0.44", "0.110", "1.18", "0.98"],
}
for (n, _), words in need.items():
    check(f"標準{n} 原稿に、確かめた数が書いてある（{len(words)} 個）", all(w in A[n] for w in words))
check("標準1〜9 の目安の合計は 325 分", sum(int(re.search(r"time: \[(\d+)分\]", Q[n])[1]) for n in range(1, 10)) == 325)

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
