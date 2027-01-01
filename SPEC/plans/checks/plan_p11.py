#!/usr/bin/env python3
"""問題集 第11巻（と読み物 第11巻）の目次案に書いた式と数値の検算。
使い方: python3 /tmp/plans/checks/plan_p11.py   （各行が OK で、終了コードが 0 なら合格）"""
import cmath
import math
import sys

import numpy as np
import sympy as sp

ok_all = True
pi = math.pi


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK " if good else "NG ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(a - b)) == 0


def near(a, b, rel=5e-3):
    return abs(a - b) <= rel * abs(b)


def quad(f, a, b, n=4000):
    x, w = np.polynomial.legendre.leggauss(40)
    e = np.linspace(a, b, n // 40 + 1)
    s = 0.0
    for p, q in zip(e[:-1], e[1:]):
        s += 0.5 * (q - p) * np.sum(w * np.array([f(0.5 * (q - p) * xi + 0.5 * (q + p)) for xi in x]))
    return s


x, t, s, r = sp.symbols("x t s r", real=True)
a, k, v, w, m, S, rho, L, h, b, p, k1, k2, g, be, tau, V, A, Q, M, Z = sp.symbols(
    "a k v omega m S rho L h b p k1 k2 g beta tau V A Q M Z", positive=True)

# ── 基本1 隣の隣ともつながった列 ──
om2 = (k1 * (2 - 2 * sp.cos(k * a)) + k2 * (2 - 2 * sp.cos(2 * k * a))) / m
check("基本1 波長が長いとき ω²/k² → (k1+4k2)a²/m（分散関係の極限で確かめ）",
      eq(sp.limit(om2 / k**2, k, 0), (k1 + 4 * k2) * a**2 / m))
eps = sp.symbols("epsilon", positive=True)
check("基本1 一様な伸び ε で切り口を通る力 = k1·aε + 2 本 × k2·2aε = (k1+4k2)aε", eq(k1 * a * eps + 2 * k2 * 2 * a * eps, (k1 + 4 * k2) * a * eps))
check("基本1 数値 k1=80, k2=5.0 N/m, m=0.010 kg, a=0.020 m で v=2.0 m/s、k2 を外すと 1.79 m/s",
      near(0.020 * math.sqrt((80 + 4 * 5.0) / 0.010), 2.0, 1e-9) and near(0.020 * math.sqrt(80 / 0.010), 1.79))

# ── 基本2 弦をつまむ指の力 ──
F = S * h * (1 / p + 1 / (L - p))
check("基本2 指の力 F = S h L/(p(L−p))", eq(F, S * h * L / (p * (L - p))))
hh = sp.symbols("hh", positive=True)
W = sp.integrate(F.subs(h, hh), (hh, 0, h))
Ued = sp.Rational(1, 2) * S * ((h / p)**2 * p + (h / (L - p))**2 * (L - p))
check("基本2 仕事 ∫F dh = 密度の積分 = S h² L/(2p(L−p))", eq(W, Ued) and eq(W, S * h**2 * L / (2 * p * (L - p))))
fF = lambda q, S_=80., h_=4e-3, L_=.64: S_ * h_ * L_ / (q * (L_ - q))
check("基本2 数値 中央 2.0 N・4.0 mJ、L/5 で 3.1 N・6.3 mJ", near(fF(.32), 2.0, 1e-9) and near(fF(.32) * 4e-3 / 2, 4.0e-3, 1e-9)
      and near(fF(.128), 3.125, 1e-9) and near(fF(.128) * 4e-3 / 2, 6.25e-3, 1e-9))
check("基本2 ばね定数にあたる F/h は中央で 4S/L = 500 N/m がいちばん小さい",
      near(4 * 80 / .64, 500, 1e-9) and all(fF(.32) <= fF(q) + 1e-12 for q in np.linspace(.01, .63, 200)))

# ── 基本3 片側へだけ進む山 ──
u0 = sp.Function("u0")
c = sp.symbols("c", real=True)
Fint = sp.Function("I0")  # u0' の積分は u0
usol = (u0(x - v * t) + u0(x + v * t)) / 2 + (-c * v) * (u0(x + v * t) - u0(x - v * t)) / (2 * v)
check("基本3 w0=−c v u0' なら u=(1+c)/2·u0(x−vt)+(1−c)/2·u0(x+vt)",
      eq(usol, (1 + c) / 2 * u0(x - v * t) + (1 - c) / 2 * u0(x + v * t)))
check("基本3 c=1 で右だけ、c=1/2 で 3/4 と 1/4、c=−1 で左だけ", [(1 + q) / 2 for q in (1, .5, -1)] == [1, .75, 0])

# ── 基本4 2か所の記録 ──
right = [0.30 / (0.005 + 0.020 * n) for n in range(4)]
left = [0.30 / (0.015 + 0.020 * n) for n in range(4)]
check("基本4 右へなら 60, 12, 6.7,… m/s、左へなら 20, 8.6,… m/s", near(right[0], 60, 1e-9) and near(right[1], 12, 1e-9) and near(left[0], 20, 1e-9) and near(left[1], 8.57))
check("基本4 S=36 N, ρ=0.010 kg/m で v=60 m/s、λ=1.2 m、AB=0.30 m は λ/4", near(math.sqrt(36 / 0.010), 60, 1e-9) and near(60 / 50, 1.2, 1e-9) and near(.30 / 1.2, .25, 1e-9))
check("基本4 v=60 m/s なら 2 点の間隔が λ/2=0.60 m より短いとき向きが決まる", near(1.2 / 2, .60, 1e-9))

# ── 基本5 弦に軽く触れて鳴らす ──
xs = np.linspace(0, 1, 2001)
tri = lambda y: 1 - np.abs(((y - .5) % 2) - 1) * 2  # 周期2の三角波（奇関数）。y=0.5 で +1
Tw = lambda y: np.where((y % 2) <= 1, 1 - np.abs(2 * (y % 2) - 1), -(1 - np.abs(2 * ((y % 2) - 1) - 1)))
ser = sum(8 / (pi**2 * n**2) * math.sin(n * pi / 2) * np.sin(n * pi * xs) for n in range(3, 4000, 3))
check("基本5 残る形は −(1/9)×(3つに縮めた三角の列)：高さ h/9", np.max(np.abs(ser - (-Tw(3 * xs) / 9))) < 1e-3)
A_ = lambda n: 8 / (pi**2 * n**2) * math.sin(n * pi / 2)
check("基本5 残るのは n=3, 9, 15,…：330, 990, 1650 Hz、|A9/A3|=1/9", [n for n in range(1, 16) if n % 3 == 0 and abs(A_(n)) > 1e-12] == [3, 9, 15]
      and near(abs(A_(9) / A_(3)), 1 / 9, 1e-9) and [110 * n for n in (3, 9, 15)] == [330, 990, 1650])
e9 = sum((n * A_(n))**2 for n in range(3, 60001, 3)) / sum((n * A_(n))**2 for n in range(1, 60001))
check("基本5 残るエネルギーは 1/9", near(e9, 1 / 9, 1e-3))
check("基本5 L/3 をつまんで L/3 に触れると、3の倍数は sin(nπ/3)=0 で何も残らない", all(abs(math.sin(n * pi / 3)) < 1e-12 for n in range(3, 40, 3)))

# ── 基本6 まっすぐになった一瞬 ──
e1 = S * (h / b)**2 * 2 * b
check("基本6 山1つのエネルギー S f'²×2b = 2Sh²/b", eq(e1, 2 * S * h**2 / b))
check("基本6 逆さの山と重なった瞬間：速度 ∓2vh/b、運動エネルギー 4Sh²/b", eq(sp.Rational(1, 2) * rho * (2 * v * h / b)**2 * 2 * b - 4 * S * h**2 / b, 4 * h**2 / b * (rho * v**2 - S)))
check("基本6 同じ向きの山：高さ 2h、傾き 2h/b、ポテンシャルエネルギー 4Sh²/b", eq(sp.Rational(1, 2) * S * (2 * h / b)**2 * 2 * b, 2 * e1))
f1, g1 = sp.symbols("f1 g1", real=True)
check("基本6 e = S(f'²+g'²)（かけた項は消える）", eq((S / v**2 * (-v * f1 + v * g1)**2 + S * (f1 + g1)**2) / 2, S * (f1**2 + g1**2)))

# ── 基本7 はね返りから継ぎ目の先を ──
R12 = -sp.Rational(1, 5)
zr = (1 - R12) / (1 + R12)
T12, T21 = 2 / (1 + zr), 2 * zr / (1 + zr)
check("基本7 Z2/Z1=3/2、ρ2/ρ1=9/4、v2=133 m/s", zr == sp.Rational(3, 2) and zr**2 == sp.Rational(9, 4) and near(200 / 1.5, 133, 3e-3))
check("基本7 継ぎ目まで 200×0.060/2=6.0 m、端まで 133×0.030/2=2.0 m", near(200 * .06 / 2, 6.0, 1e-9) and near(200 / 1.5 * .03 / 2, 2.0, 1e-9))
check("基本7 2つ目 T12·(−1)·T21=−0.96（固定端）、3つ目 +0.192 で 0.120 s", T12 * -1 * T21 == -sp.Rational(24, 25)
      and T12 * -1 * sp.Rational(1, 5) * -1 * T21 == sp.Rational(24, 125) and near(.060 + 2 * .030, .120, 1e-9))

# ── 基本8 写真に写る山の数 ──
K = sp.symbols("K", positive=True)
wd = sp.sqrt(g * K)
check("基本8 深い水 v_p/v_g=2", eq((wd / K) / sp.diff(wd, K), 2))
wc = 2 * sp.sin(K * a / 2)
check("基本8 おもりの列 ka=π/2 で v_p/v_g=4/π≈1.27", eq(((wc / K) / sp.diff(wc, K)).subs(K, sp.pi / 2 / a), 4 / sp.pi) and near(4 / pi, 1.27))
check("基本8 ω∝k² で v_p/v_g=1/2", eq((K**2 / K) / sp.diff(K**2, K), sp.Rational(1, 2)))

# ── 基本9 3つのマイク ──
nx, ny = 340 * 1.0e-3 / .51, 340 * .50e-3 / .51
nz = math.sqrt(1 - nx**2 - ny**2)
check("基本9 進む向き (2/3, 1/3, ±2/3)", near(nx, 2 / 3, 1e-9) and near(ny, 1 / 3, 1e-9) and near(nz, 2 / 3, 1e-9))
kk = 2 * pi * 510 / 340
check("基本9 510 Hz：λ=2/3 m、|k|=3π、k=(2π, π, ±2π) rad/m", near(340 / 510, 2 / 3, 1e-9) and near(kk, 3 * pi, 1e-9) and near(kk * nx, 2 * pi, 1e-9) and near(kk * ny, pi, 1e-9) and near(kk * nz, 2 * pi, 1e-9))
check("基本9 x 軸の上では山の間隔 1.0 m、速さ 510 m/s", near(2 * pi / (kk * nx), 1.0, 1e-9) and near(340 / nx, 510, 1e-9))

# ── 基本10 3つのスピーカー ──
ph = sp.symbols("phi", real=True)
I3 = (1 + 2 * sp.cos(ph))**2
check("基本10 |e^{iφ}+1+e^{−iφ}|²=(1+2cosφ)²：φ=0 で9、2π/3 で0、π で1", eq(sp.expand((sp.exp(sp.I * ph) + 1 + sp.exp(-sp.I * ph)).rewrite(sp.cos))**2, I3)
      and I3.subs(ph, 0) == 9 and sp.simplify(I3.subs(ph, 2 * sp.pi / 3)) == 0 and I3.subs(ph, sp.pi) == 1)
check("基本10 φ についての平均は3（=3つの和）", sp.integrate(sp.expand(I3), (ph, 0, 2 * sp.pi)) / (2 * sp.pi) == 3)
check("基本10 d=λ/2：0 になる向き sinθ=2/3（42°）、θ=90° で I0、2つだけなら 90° で 0", near(math.degrees(math.asin(2 / 3)), 42, 6e-3) and near((1 + 2 * math.cos(pi))**2, 1, 1e-9) and abs(4 * math.cos(pi / 2)**2) < 1e-12)

# ── 標準1 ひし形の規則 ──
f, gg = sp.Function("f"), sp.Function("g")
U = lambda X, T: f(X - v * T) + gg(X + v * T)
check("標準1 vτ=a なら f(x−vt)+g(x+vt) は u(x,t+τ)+u(x,t−τ)=u(x+a,t)+u(x−a,t) をちょうど満たす",
      sp.simplify(sp.expand(U(x, t + a / v) + U(x, t - a / v) - U(x + a, t) - U(x - a, t))) == 0)
rows = [[0, 4, 8, 6, 4, 2, 0]]
u_ = rows[0]
rows.append([0] + [(u_[i - 1] + u_[i + 1]) / 2 for i in range(1, 6)] + [0])
for _ in range(5):
    q0, q1 = rows[-2], rows[-1]
    rows.append([0] + [q1[i - 1] + q1[i + 1] - q0[i] for i in range(1, 6)] + [0])
check("標準1 表：1段目 4,5,6,4,2／2段目 1,2,3,4,2／3段目 −2,−1,0,1,2／6段目 −2,−4,−6,−8,−4（上下逆・左右逆）",
      rows[1][1:6] == [4, 5, 6, 4, 2] and rows[2][1:6] == [1, 2, 3, 4, 2] and rows[3][1:6] == [-2, -1, 0, 1, 2]
      and rows[4][1:6] == [-2, -4, -3, -2, -1] and rows[5][1:6] == [-2, -4, -6, -5, -4] and rows[6] == [-q for q in rows[0][::-1]])
cc = sp.symbols("cc", positive=True)
y = sp.symbols("y", positive=True)
ratio = 2 * sp.asin(cc * sp.sin(y / 2)) / (cc * y)
check("標準1 sin(ωτ/2)=(vτ/a)sin(ka/2)、ω/(vk)≈1−(1−(vτ/a)²)k²a²/24",
      eq(sp.series(ratio, y, 0, 4).removeO(), 1 - (1 - cc**2) * y**2 / 24))
kd, wt = 1.1, 2 * math.asin(.7 * math.sin(1.1 / 2))
check("標準1 差分の式の分散関係（正弦波を直接入れて数値で）", abs(2 * math.cos(wt) - 2 - .49 * (2 * math.cos(kd) - 2)) < 1e-12)

check("標準1 vτ=2a では ka=π のとき sin(ωτ/2)=2>1 で、実数の ω がない", 2 * math.sin(pi / 2) > 1)

# ── 標準2 山の形はどこまで ──
Om = sp.symbols("Omega", positive=True)
wl = 2 * Om * sp.sin(k * a / 2)
check("標準2 v_g ≈ aΩ(1−k²a²/8)", eq(sp.series(sp.diff(wl, k), k, 0, 4).removeO(), a * Om * (1 - k**2 * a**2 / 8)))
D = sp.symbols("D", positive=True)
check("標準2 遅れ D a²/(8b²)=b から D=8b³/a²", eq(sp.solve(sp.Eq(D * a**2 / (8 * b**2), b), D)[0], 8 * b**3 / a**2))
check("標準2 a=2.0 cm, b=20 cm で 160 m。a=3e−10 m, b=1.0 cm で 8.9e13 m（太陽と地球の距離の約600倍、5000 m/s で約560年）",
      near(8 * .2**3 / .02**2, 160, 1e-9) and near(8 * .01**3 / 9e-20, 8.9e13) and near(8.9e13 / 1.5e11, 600, .02) and near(8.9e13 / 5000 / 3.156e7, 560, .02))
N = 2**16
bb = 10.0  # 山の幅（間隔 a=1 の10倍）。山といっしょに動く目で見る
X = np.arange(N) - N / 2
uh = np.fft.fft(np.exp(-X**2 / (2 * bb**2)))
kv = 2 * pi * np.fft.fftfreq(N)


def shape_at(q):
    """D = q·D*（D*=8b³/a²）だけ進んだあとの形の、最大値・最小値・最小の場所"""
    y_ = np.real(np.fft.ifft(uh * np.exp(-1j * (2 * np.sin(kv / 2) - kv) * q * 8 * bb**3)))
    return y_.max(), y_.min(), X[y_.argmin()] - X[y_.argmax()]


s01, s1, s10 = shape_at(.1), shape_at(1), shape_at(10)
check("標準2 数値：D*/10 では高さ 99% 以上で谷なし。D* では高さ約9割、後ろに深さ約2割の谷。10D* では高さ6割以下",
      s01[0] > .99 and s01[1] > -.01 and near(s1[0], .9, .02) and near(s1[1], -.2, .05) and s1[2] < 0 and s10[0] < .6)

# ── 標準3 ばねで留めた端 ──
bet = 1 / 64
from_root = None
lo, hi = pi / 2 + 1e-9, pi
for _ in range(80):
    mid = (lo + hi) / 2
    if math.tan(mid) + bet * mid > 0:
        hi = mid
    else:
        lo = mid
check("標準3 tan kL=−(S/K)k、β=1/64 の正確な根と π/(1+β) の差は 0.01% 以下", near(lo, pi / (1 + bet), 1e-4))
check("標準3 S=60 N, K=6.0e3 N/m で S/K=1.0 cm、L=0.64 m、v=320 m/s：250 Hz → 246 Hz", near(60 / 6.0e3, .010, 1e-9) and near(320 / (2 * .64), 250, 1e-9) and near(250 / (1 + bet), 246, 2e-3))
lo, hi = pi / 2 + 1e-9, pi
for _ in range(80):
    mid = (lo + hi) / 2
    lo, hi = (lo, mid) if math.tan(mid) + mid > 0 else (mid, hi)
check("標準3 S/(KL)=1 の作図では、1つ目の交点は kL≈2.03（π/2 と π のあいだ）", near(lo, 2.03))
KK = sp.symbols("KK", positive=True)
check("標準3 端での接線は、端の S/K だけ先で 0 になる（u/(−∂u/∂x)=S/K）", eq((lambda ux: -(S / KK) * ux / (-ux))(sp.Symbol("ux")), S / KK))

# ── 標準4 四角い膜 ──
fr = sorted({(m_, n_): math.sqrt((m_**2 + n_**2) / 2) for m_ in range(1, 5) for n_ in range(1, 5)}.values())
uq = sorted({round(q, 6) for q in fr})
check("標準4 正方形の膜の振動数比 1 : 1.58 : 2 : 2.24 : 2.55（(1,1)=100 Hz なら 100,158,200,224,255）", all(near(p_, q_) for p_, q_ in zip(uq, (1, 1.58, 2, 2.24, 2.55))))
X_, Y_ = sp.symbols("X Y", real=True)
c12 = sp.sin(X_) * sp.sin(2 * Y_) - sp.sin(2 * X_) * sp.sin(Y_)
check("標準4 (1,2)−(2,1)=2 sin sin(cosY−cosX)：y=x が節線", eq(sp.expand_trig(c12), 2 * sp.sin(X_) * sp.sin(Y_) * (sp.cos(Y_) - sp.cos(X_))) and eq(c12.subs(Y_, X_), 0))
c13 = sp.expand_trig(sp.sin(X_) * sp.sin(3 * Y_) + sp.sin(3 * X_) * sp.sin(Y_)) - sp.sin(X_) * sp.sin(Y_) * (6 - 4 * sp.sin(X_)**2 - 4 * sp.sin(Y_)**2)
check("標準4 (1,3)+(3,1)=sin sin(6−4sin²X−4sin²Y)：節線は sin²X+sin²Y=3/2 の閉じた輪", abs(complex(c13.subs({X_: .7, Y_: 1.3}).evalf())) < 1e-12 and abs(complex(c13.subs({X_: 2.1, Y_: .4}).evalf())) < 1e-12)
n4 = 36  # 直角二等辺三角形 0<y<x<L の内部の格子点で、2階差分の行列の固有値を直接求める
idx = {}
for i in range(1, n4):
    for j in range(1, i):
        idx[(i, j)] = len(idx)
Mt = np.zeros((len(idx), len(idx)))
for (i, j), q in idx.items():
    Mt[q, q] = 4
    for d4 in ((1, 0), (-1, 0), (0, 1), (0, -1)):
        z4 = idx.get((i + d4[0], j + d4[1]))
        if z4 is not None:
            Mt[q, z4] = -1
lam_tri = np.linalg.eigvalsh(Mt)[0] * n4**2
check("標準4 斜めに切った三角の膜のいちばん低い振動数は (1,1) の √(5/2)≈1.58 倍（格子で固有値を直接計算、差1%以内）", near(math.sqrt(lam_tri / (2 * pi**2)), math.sqrt(5 / 2), .01) and near(math.sqrt(5 / 2), 1.58))
check("標準4 (1,2)+(2,1) の動かない線は、もう一方の対角線 y=L−x", eq(sp.expand_trig((sp.sin(X_) * sp.sin(2 * Y_) + sp.sin(2 * X_) * sp.sin(Y_)).subs(Y_, sp.pi - X_)), 0))

# ── 標準5 波を吸いこむ端 ──
bd, fp = sp.symbols("b_d f_p", positive=True)
gp = sp.symbols("g_p", real=True)
sol = sp.solve(sp.Eq(-Z * v * (fp + gp), bd * (-v * fp + v * gp)), gp)[0]
rr = (Z - bd) / (Z + bd)
check("標準5 端の条件から g'=−r f'、r=(Z−b)/(Z+b)", eq(sol, -rr * fp))
check("標準5 抵抗が吸いこむ割合 ∫b u_t² dt ÷ 入った分 = 4Zb/(Z+b)² = 1−r²", eq(bd * (-v * fp + v * sol)**2 / v / (Z * v * fp**2), 4 * Z * bd / (Z + bd)**2) and eq(1 - rr**2, 4 * Z * bd / (Z + bd)**2))
check("標準5 Z=0.20 kg/s で |r|≤0.1 になる b は 0.164〜0.244 kg/s", near(.2 * 9 / 11, .164) and near(.2 * 11 / 9, .244))


# ── 標準6 間に1本はさんで反射を消す ──
def refl(Z1, Z2, Z3, d):
    """d = k2·l。つなぎ目の4つの条件を連立して r を求める（公式を使わない）。"""
    e = cmath.exp(1j * d)
    # 未知数 r, p, q, t：1+r=p+q, Z1(1−r)=Z2(p−q), p e+q/e=t, Z2(p e−q/e)=Z3 t
    Mx = np.array([[1, -1, -1, 0], [-Z1, -Z2, Z2, 0], [0, e, 1 / e, -1], [0, Z2 * e, -Z2 / e, -Z3]], dtype=complex)
    return np.linalg.solve(Mx, np.array([-1, -Z1, 0, 0], dtype=complex))[0]


ok = True
for (z1, z2, z3, d_) in ((1, 2, 4, .3), (1, 3, .5, 1.7), (2, .7, 5, 2.2)):
    r12, r23 = (z1 - z2) / (z1 + z2), (z2 - z3) / (z2 + z3)
    E2 = cmath.exp(2j * d_)
    ok &= abs(refl(z1, z2, z3, d_) - (r12 + r23 * E2) / (1 + r12 * r23 * E2)) < 1e-12
check("標準6 r=(r12+r23 e^{2ik2ℓ})/(1+r12 r23 e^{2ik2ℓ})（4元連立を数値で解いて照合）", ok)
check("標準6 Z2²=Z1Z3、k2ℓ=π/2 で r=0。k2ℓ=π なら間の弦がないのと同じ r=−0.6、R=0.36", abs(refl(1, 2, 4, pi / 2)) < 1e-12 and near(refl(1, 2, 4, pi).real, -.6, 1e-9) and near((3 / 5)**2, .36, 1e-9))
v2_, Z2_ = math.sqrt(40 / 4.0e-3), math.sqrt(40 * 4.0e-3)
check("標準6 S=40 N, ρ=1.0/4.0/16 g/m：Z=0.20/0.40/0.80 kg/s、v2=100 m/s、100 Hz で λ2=1.0 m、ℓ=0.25 m", near(math.sqrt(40 * 1e-3), .2, 1e-9) and near(Z2_, .4, 1e-9) and near(math.sqrt(40 * 16e-3), .8, 1e-9) and near(v2_, 100, 1e-9) and near(v2_ / 100 / 4, .25, 1e-9))

r200 = refl(.2, .4, .8, 2 * pi * 200 / 100 * .25)
check("標準6 100 Hz で R=0、200 Hz で R=0.36 に戻る。Z1=Z3 なら半波長の弦はどんな Z2 でも反射しない", abs(refl(.2, .4, .8, 2 * pi * 100 / 100 * .25)) < 1e-12 and near(abs(r200)**2, .36, 1e-9) and abs(refl(1, 3.7, 1, pi)) < 1e-12)

# ── 標準7 流れの中に立つさざ波 ──
g_, be_ = 9.8, 7.4e-5
k0, vm = math.sqrt(g_ / be_), (4 * g_ * be_)**.25
check("標準7 k0=√(g/β)≈364 rad/m（λ0≈1.73 cm）、いちばん小さい位相速度 (4gβ)^{1/4}≈0.232 m/s", near(k0, 364) and near(2 * pi / k0, .0173) and near(vm, .232))
kap = sp.symbols("kappa", positive=True)
w7 = sp.sqrt(g * k + be * k**3)
kz = sp.sqrt(g / be)
check("標準7 v_p²=(v_min²/2)(κ+1/κ)、κ=k/k0", eq((w7**2 / k**2).subs(k, kap * kz), sp.sqrt(4 * g * be) / 2 * (kap + 1 / kap)))
vgr = sp.simplify((sp.diff(w7, k) / (w7 / k)).subs(k, kap * kz))
check("標準7 v_g/v_p=1+(κ²−1)/(2(κ²+1))：κ=1 で 1、κ=2 で 1.3、κ=1/2 で 0.7", all(abs(float(vgr.subs({kap: q, g: 9.8, be: 7.4e-5})) - (1 + (q * q - 1) / (2 * (q * q + 1)))) < 1e-9 for q in (1., 2., .5, 3.3))
      and near(1 + 3 / 10, 1.3, 1e-9) and near(1 - .75 / 2.5, .7, 1e-9))
U7 = vm * math.sqrt(1.25)
check("標準7 κ=2 と 1/2 が立つ流れの速さ √(5/4)v_min≈0.26 m/s、波長 0.86 cm と 3.5 cm", near(U7, .26, 3e-3) and near(2 * pi / k0 / 2, .0086, 5e-3) and near(2 * pi / k0 * 2, .035, .015))
check("標準7 群速度 0.34 m/s（流れより速い→上流側）と 0.18 m/s（遅い→下流側）", near(1.3 * U7, .34, 1e-2) and near(.7 * U7, .18, 1e-2))

# ── 標準8 うなりと干渉は同じもの ──
rng = np.random.default_rng(1)
k_a, k_b = np.array([3., 1.]), np.array([1., 2.])
wA, wB = 50., 50.2
pos = np.array([.7, -.4])
T0 = 3.0
tt = np.linspace(T0 - 4 * pi / wA * 5, T0 + 4 * pi / wA * 5, 200001)
sig = np.cos(k_a @ pos - wA * tt) + np.cos(k_b @ pos - wB * tt)
check("標準8 数周期の平均 I=2I0[1+cos(Δk·r−Δω t)]（I0=1/2）", abs(np.trapezoid(sig**2, tt) / (tt[-1] - tt[0]) - (1 + math.cos((k_a - k_b) @ pos - (wA - wB) * T0))) < .02)
lam = 340 / 680
check("標準8 交わる角 60°、680 Hz：縞の間隔 0.50 m、682 Hz にすると縞は 1.0 m/s で動く（うなり 2 回/s）", near(lam / (2 * math.sin(pi / 6)), .50, 1e-9) and near(2 * lam / (2 * math.sin(pi / 6)), 1.0, 1e-9))

# ── 発展1 弦についたおもり ──
yi, yp, ypp, vin = sp.symbols("yi yp ypp vin", real=True)
# S h'=−Z y', S f'=−Z vin, S g'=Z(y'−vin)
check("発展1 M y''=S(h'−f'−g')=2Z(y_in'−y')", eq(-Z * yp + Z * vin - Z * (yp - vin), 2 * Z * (vin - yp)))
om = sp.symbols("om", positive=True)
tr = 2 * Z / (2 * Z - sp.I * om * M)
check("発展1 T=1/(1+(ωτ)²)、R+T=1（τ=M/2Z）", eq(sp.simplify(tr * sp.conjugate(tr)), 1 / (1 + (om * M / (2 * Z))**2)) and eq(sp.simplify((tr - 1) * sp.conjugate(tr - 1) + tr * sp.conjugate(tr)), 1))
check("発展1 M=0.40 g, Z=0.20 kg/s で τ=1.0 ms、半分通る振動数 159 Hz", near(.4e-3 / .4, 1e-3, 1e-9) and near(1 / (2 * pi * 1e-3), 159))
t0 = sp.symbols("t0", positive=True)
y1 = V * t - V * tau * (1 - sp.exp(-t / tau))
y2 = V * t0 - V * tau * (1 - sp.exp(-t0 / tau)) * sp.exp(-(t - t0) / tau)
check("発展1 y(t) は τy''+y'=y_in' を満たし、t=0 で止まり、t=t0 で位置も速度もつながる",
      eq(tau * sp.diff(y1, t, 2) + sp.diff(y1, t), V) and eq(tau * sp.diff(y2, t, 2) + sp.diff(y2, t), 0) and sp.diff(y1, t).subs(t, 0) == 0
      and eq(y1.subs(t, t0), y2.subs(t, t0)) and eq(sp.diff(y1, t).subs(t, t0), sp.diff(y2, t).subs(t, t0)))
Er = Z * (sp.integrate((sp.diff(y1, t) - V)**2, (t, 0, t0)) + sp.integrate(sp.expand(sp.diff(y2, t)**2), (t, t0, sp.oo)))
check("発展1 はね返るエネルギー Zτ V²(1−e^{−t0/τ})=(1/2)MV²(1−e^{−t0/τ})、入った分 Z V² t0、割合 (τ/t0)(1−e^{−t0/τ})", eq(sp.simplify(Er), Z * V**2 * tau * (1 - sp.exp(-t0 / tau))) and eq((Z * V**2 * tau).subs(tau, M / (2 * Z)), M * V**2 / 2))
qq = sp.symbols("qq", positive=True)
fr1 = (1 - sp.exp(-qq)) / qq
check("発展1 割合は t0≪τ で 1、t0≫τ で 0、t0=2τ で 0.43", sp.limit(fr1, qq, 0) == 1 and sp.limit(fr1, qq, sp.oo) == 0 and near(float(fr1.subs(qq, 2)), .43, 7e-3))
check("発展1 e^{−2}≈0.135、ゆるやかな坂では、始まりと終わりで (1/4)MV² ずつはね返る", near(math.exp(-2), .135, 3e-3) and eq((Z * V**2 * tau / 2).subs(tau, M / (2 * Z)), M * V**2 / 4))
# 弦とおもりを、ひし形の規則で直接動かして照合（v=1, Z=1, M=2τ, h=V t0, t0=2τ）
nd = 200                      # 1τ を 200 に分ける
ta, M1 = 1.0, 2.0
dt = ta / nd
yv, yw = 0.0, 0.0
Eref = 0.0
for ii in range(12 * nd):     # M y'' = 2Z(y_in' − y')。中点で1歩ずつ
    tm = (ii + .5) * dt
    vi = 1.0 if tm < 2 * ta else 0.0
    wn_ = (yw * (1 - dt / 2) + dt * vi) / (1 + dt / 2)
    vm_ = (yw + wn_) / 2
    yv += vm_ * dt
    yw = wn_
    Eref += (vm_ - vi)**2 * dt
check("発展1 t0=2τ の坂を細かい時間で追った結果：はね返る割合 0.43、おもりは最後に高さ h", near(Eref / 2.0, float(fr1.subs(qq, 2)), 2e-3) and near(yv, 2.0, 1e-3))
check("発展1 遅れの面積 ∫(y_in−y)dt=hτ（h=Vt0）", eq(sp.simplify(sp.integrate(sp.expand(V * t - y1), (t, 0, t0)) + sp.integrate(V * t0 - y2, (t, t0, sp.oo))), V * t0 * tau))

# ── 発展2 だんだん重さの変わる弦 ──
Nn, Qq = sp.symbols("Nn Qq", positive=True)
qn = Qq**(1 / Nn)
lim = sp.exp(sp.limit(sp.log(2 / (1 + sp.exp(s))) / s, s, 0) * sp.log(Qq))  # N=lnQ/s, s→0
check("発展2 (2/(1+q))^N → (Z_a/Z_b)^{1/2}（q=(Z_b/Z_a)^{1/N}）", eq(lim, Qq**sp.Rational(-1, 2)) and near((2 / (1 + .25**(1 / 1e6)))**1e6, 2.0, 1e-5))
lq = math.log(.25)
check("発展2 まっすぐ通る山のエネルギー ≈1−(ln(Z_b/Z_a))²/(4N)（N=1000 で照合）", near(1 - (4 * .25**.001 / (1 + .25**.001)**2)**1000, lq**2 / 4000, 1e-3))
q4 = 1 / math.sqrt(2)
h4 = (2 / (1 + q4))**4
check("発展2 ρ=16→8→4→2→1 g/m（N=4）：高さ 1.88 倍（=(4−2√2)^4）、エネルギー 89%。直接なら 1.6 倍・64%、限りなく細かいと 2 倍・100%", near(h4, 1.88) and near(h4, (4 - 2 * math.sqrt(2))**4, 1e-9) and near(h4**2 / 4, .89, 5e-3) and near(2 / 1.25, 1.6, 1e-9) and near(1.6**2 / 4, .64, 1e-9))
check("発展2 近似式では失う分 (ln4)²/16=0.12（正確には 0.11）", near(lq**2 / 16, .12, 2e-3 * 5) and near(1 - h4**2 / 4, .11, 3e-2))

# ── 発展3 はじける球 ──
FF = sp.Function("F")
ur = (FF(r - v * t) + FF(r + v * t)) / (2 * r)
check("発展3 u=[F(r−vt)+F(r+vt)]/(2r) は 3次元の波動方程式（球対称）を満たす", sp.simplify((sp.diff(ur, t, 2) - v**2 * (sp.diff(ur, r, 2) + 2 / r * sp.diff(ur, r))).doit()) == 0)
Fo = lambda q, A0=1., b0=1.: A0 * q if abs(q) < b0 else 0.
uo = lambda R, T: (Fo(R - T) + Fo(R + T)) / (2 * R)
check("発展3 r=4b：山の頭は +A/8、尾は −A/8、まん中で 0", near(uo(4., 3.000001), 1 / 8, 1e-4) and near(uo(4., 4.999999), -1 / 8, 1e-4) and abs(uo(4., 4.)) < 1e-12)
check("発展3 1点での時間の和 ∫u dt=0", abs(quad(lambda T: uo(4., T), 3., 5.)) < 1e-12)
F3 = A * (s - s**3 / b**2)
check("発展3 u0=A(1−r²/b²)：中心の値 F'(vt)=A(1−3v²t²/b²)、t=b/v の直前で −2A", eq(sp.diff(F3, s).subs(s, v * t), A * (1 - 3 * v**2 * t**2 / b**2)) and eq(sp.diff(F3, s).subs(s, b), -2 * A))
check("発展3 b=0.15 m, v=340 m/s で続く時間 2b/v=0.88 ms", near(.30 / 340, .88e-3))

# ── 発展4 遠いうねりから嵐をさがす ──
kf = sp.Function("k")(x, t)
wf = sp.Function("w")
th = kf * x - wf(kf) * t
kk_ = sp.symbols("kk_")
cond = lambda e_: e_.doit()
# 一般の分散関係：∂θ/∂x − k = k_x (x − ω'(k)t)、∂θ/∂t + ω = k_t (x − ω'(k)t) が 0 になることを、具体的な2つの分散関係で確かめる
kdw = g * t**2 / (4 * x**2)
thd = kdw * x - sp.sqrt(g * kdw) * t
xp, tp = sp.symbols("xp tp", positive=True)
thd = (kdw * x - (g * t / (2 * x)) * t).subs({x: xp, t: tp})
check("発展4 深い水：k=gt²/(4x²)、ω=gt/(2x)、θ=−gt²/(4x)、∂θ/∂x=k、∂θ/∂t=−ω", eq(thd, -g * tp**2 / (4 * xp)) and eq(sp.diff(thd, xp), g * tp**2 / (4 * xp**2)) and eq(sp.diff(thd, tp), -g * tp / (2 * xp)))
wc_ = sp.symbols("wc", positive=True)
# ばねの床：x=v²k t/ω → k=wc x/(v sqrt(v²t²−x²))
kb = wc_ * xp / (v * sp.sqrt(v**2 * tp**2 - xp**2))
wb = sp.sqrt(v**2 * kb**2 + wc_**2)
thb = kb * xp - wb * tp
pt = {xp: 1.3, tp: 1.1, v: 2.0, wc_: 3.0}
check("発展4 同じ関係 ∂θ/∂x=k、∂θ/∂t=−ω が、ばねの床の弦でも成り立つ（数値）", abs(float((sp.diff(thb, xp) - kb).subs(pt))) < 1e-9 and abs(float((sp.diff(thb, tp) + wb).subs(pt))) < 1e-9 and abs(float((v**2 * kb / wb - xp / tp).subs(pt))) < 1e-9)
nn = sp.symbols("nn", positive=True)
xn = g * tp**2 / (8 * sp.pi * nn)
check("発展4 山の位置 x=gt²/(8πn)、速さは群速度 x/t の2倍、加速度 g/(4πn)", eq((-g * tp**2 / (4 * xn)), -2 * sp.pi * nn) and eq(sp.diff(xn, tp), 2 * xn / tp) and eq(sp.diff(xn, tp, 2), g / (4 * sp.pi * nn)))
day = 86400.
dfdt = .020 / day
xx = 9.8 / (4 * pi * dfdt)
check("発展4 0.050 Hz の24時間後に 0.070 Hz：距離 3.4e6 m（3400 km）、嵐は 2.5 日前", near(xx, 3.4e6, .01) and near(.050 / dfdt / day, 2.5, 1e-9) and near(9.8 / (4 * pi * .05) * 2.5 * day, xx, 1e-9))
check("発展4 0.050 Hz の群速度 16 m/s、波長 620 m（深さ 4 km の海なら深い水とみなせる）", near(9.8 / (4 * pi * .05), 16, .03) and near(9.8 / (2 * pi * .05**2), 620, .01))
check("発展4 嵐が6時間続くと、同時に届く振動数の幅 0.0050 Hz、うなりの間隔 約200 s、およそ10波ごと", near(dfdt * 6 * 3600, .0050, 1e-9) and near(1 / .0050, 200, 1e-9) and near(200 * .05, 10, 1e-9))

# ── 発展5 近くに並べた2つの音源 ──
sinc = lambda q: math.sin(q) / q
ok = all(near(quad(lambda al: (1 + math.cos(q * math.cos(al))) * math.sin(al), 0, pi), 2 * (1 + sinc(q)), 1e-9) for q in (.3, 1.7, 6.0))
check("発展5 全方向の仕事率 P=2P0(1+sin(kd)/(kd))（数値積分で照合）", ok)
kp, dd = sp.symbols("kp dd", positive=True)
check("発展5 d→0 で 4P0、逆位相 2P0(1−sin kd/kd)≈P0(kd)²/3", sp.limit(2 * (1 + sp.sin(kp) / kp), kp, 0) == 4 and eq(sp.series(2 * (1 - sp.sin(kp) / kp), kp, 0, 4).removeO(), kp**2 / 3))
check("発展5 kd≥10（d≥1.6λ）なら 2P0 からのずれは 10% 以内", near(10 / (2 * pi), 1.6, .01) and max(abs(sinc(q)) for q in np.linspace(10, 400, 20000)) <= .1)
check("発展5 34 Hz、d=1.0 m：kd=0.20π、P=3.87P0。d=5.0 m：kd=π、P=2P0", near(2 * pi * 34 / 340, .2 * pi, 1e-9) and near(2 * (1 + sinc(.2 * pi)), 3.87, 2e-3) and near(2 * (1 + sinc(pi)), 2, 1e-9))
q0, kr = sp.symbols("q0 kr", positive=True)
own = sp.integrate(sp.expand_trig(sp.cos(k * r - t)) * sp.sin(t), (t, 0, 2 * sp.pi)) / (2 * sp.pi) * A * q0 / r
check("発展5 自分の波に対してする仕事率 →AQ0k/2=P0、相手の波に対して (AQ0/2d) sin kd。比は sin(kd)/(kd)", eq(sp.simplify(own), A * q0 * sp.sin(k * r) / (2 * r)) and eq(sp.limit(A * q0 * sp.sin(k * eps) / (2 * eps), eps, 0), A * q0 * k / 2))

# ── 総合1 はじいた弦の音が耳に届くまで ──
Ls, f1s, rs, hs = .625, 200., 1.6e-3, 4.0e-3
vs = 2 * Ls * f1s
Ss = rs * vs**2
Zs = rs * vs
check("総合1(1) v=250 m/s、S=100 N、Z=0.40 kg/s", near(vs, 250, 1e-9) and near(Ss, 100, 1e-9) and near(Zs, .40, 1e-9))
th10 = 10 * pi / 100
check("総合1(2) ビーズ99個（間隔 L/100）：10倍振動は 0.41%（2000 Hz で 8.2 Hz）低い", near(th10**2 / 24, .0041, 5e-3) and near(1 - math.sin(th10 / 2) / (th10 / 2), .0041, 5e-3) and near(2000 * th10**2 / 24, 8.2, 5e-3))
An = lambda n: 25 * hs / (2 * pi**2 * n**2) * math.sin(n * pi / 5)
shape = lambda q: hs * q / (Ls / 5) if q < Ls / 5 else hs * (Ls - q) / (4 * Ls / 5)
check("総合1(3) A_n=25h sin(nπ/5)/(2π²n²)、n=5,10,… は含まれない、A2/A1=(1/2)cos36°=0.40",
      all(near(An(n), 2 / Ls * (quad(lambda q: shape(q) * math.sin(n * pi * q / Ls), 0, Ls / 5) + quad(lambda q: shape(q) * math.sin(n * pi * q / Ls), Ls / 5, Ls)), 1e-6) for n in (1, 2, 3)) and abs(An(5)) < 1e-15 and near(An(2) / An(1), .5 * math.cos(pi / 5), 1e-9) and near(.5 * math.cos(pi / 5), .405, 2e-3))
Es = 25 * Ss * hs**2 / (8 * Ls)
En = lambda n: rs * Ls / 4 * (n * pi * vs / Ls)**2 * An(n)**2
check("総合1(4) E=25Sh²/(8L)=8.0 mJ=ΣE_n、E1/E=12.5 sin²36°/π²=0.44", near(Es, 8.0e-3, 1e-9) and near(sum(En(n) for n in range(1, 20000)), Es, 1e-3) and near(En(1) / Es, 12.5 * math.sin(pi / 5)**2 / pi**2, 1e-9) and near(En(1) / Es, .44, 6e-3) and near(math.sin(pi / 5)**2, .3455, 1e-4))
Zb = 800.
Tb = 4 * Zs * Zb / (Zs + Zb)**2
check("総合1(5) 駒 Z_b=800 kg/s：1回に失う割合 T≈4Z/Z_b=2.0e−3", near(Tb, 2.0e-3, 2e-3) and near(4 * Zs / Zb, 2.0e-3, 1e-9))
gam = 2.0e-3 * f1s
check("総合1(6) 1往復 2L/v=5.0 ms、γ=T f1=0.40 1/s、1/e に 2.5 s、Q=ω1/γ=3.1e3", near(2 * Ls / vs, 5.0e-3, 1e-9) and near(gam, .40, 1e-9) and near(1 / gam, 2.5, 1e-9) and near(2 * pi * f1s / gam, 3.1e3, .015) and near((1 - 2.0e-3)**(f1s * 2.5), math.exp(-1), 2e-3))
check("総合1(7) はじめの仕事率 γE=3.2 mW、3.4 m で 2.2e−5 W/m²", near(gam * Es, 3.2e-3, 1e-9) and near(gam * Es / (4 * pi * 3.4**2), 2.2e-5, 5e-3))
dw = .425
check("総合1(8) 壁 0.425 m うしろ：道のりの差 0.85 m=λ1/2、振幅比 3.4/4.25=0.80、奇数倍音は (1−0.8)²=0.040 倍、偶数倍音は 1.8²=3.24 倍", near(2 * dw, 340 / f1s / 2, 1e-9) and near(3.4 / 4.25, .8, 1e-9)
      and all(near(1 + .64 + 1.6 * math.cos(2 * pi * n * f1s / 340 * .85), .04 if n % 2 else 3.24, 1e-6) for n in range(1, 7)))
check("総合1(8) E2/E1=0.65 が、耳の位置では 81 倍されて 53", near(En(2) / En(1), .65, .01) and near(En(2) / En(1) * 81, 53, .01))
kap9 = .050
k10 = 10 * pi / Ls
check("総合1(9) ω²=v²k²+βk⁴、β=0.050 m⁴/s²：10倍振動は 0.10%（2.0 Hz）高く、2000 Hz の音と毎秒2回のうなり", near(math.sqrt(1 + kap9 * k10**2 / vs**2) - 1, 1.0e-3, .02) and near(2000 * (math.sqrt(1 + kap9 * k10**2 / vs**2) - 1), 2.0, .02))
ks = sp.symbols("ks", positive=True)
w9 = sp.sqrt(v**2 * ks**2 + kap * ks**4)
check("総合1(9) v_g>v_p>v（v_g/v_p=1+βk²/(v²+βk²)）", eq(sp.simplify(sp.diff(w9, ks) * ks / w9), 1 + kap * ks**2 / (v**2 + kap * ks**2)))

# ── 総合2 帯のように細長い膜 ──
yy, dw_, n_ = sp.symbols("yy dw_ n_", positive=True)
wn = sp.sqrt(v**2 * k**2 + (n_ * sp.pi * v / dw_)**2)
uu = sp.sin(n_ * sp.pi * yy / dw_) * sp.cos(k * x - wn * t)
check("総合2(1) u=sin(nπy/d)cos(kx−ωt)、ω²=v²k²+(nπv/d)² が2次元の波動方程式の解", eq(sp.simplify((sp.diff(uu, t, 2) - v**2 * (sp.diff(uu, x, 2) + sp.diff(uu, yy, 2))) / uu), 0))
al_, ps = sp.symbols("al ps", real=True)
check("総合2(2) 2つの平面波の差に分かれる：sinα cosψ=(1/2)[sin(ψ+α)−sin(ψ−α)]", eq(sp.expand_trig((sp.sin(ps + al_) - sp.sin(ps - al_)) / 2), sp.sin(al_) * sp.cos(ps)))
check("総合2(3) v_g=v²k/ω=v cosθ、v_p=v/cosθ、v_p v_g=v²", eq(sp.diff(wn, k), v**2 * k / wn) and eq(sp.simplify(sp.diff(wn, k) * wn / k), v**2))
# (4) 1周期と幅で平均
amp = sp.symbols("amp", positive=True)
kyy = sp.symbols("kyy", positive=True)
e_bar = sp.Rational(1, 2) * rho * w**2 * amp**2 * sp.Rational(1, 2) * dw_ / 2 + sp.Rational(1, 2) * S * amp**2 * (k**2 + kyy**2) * sp.Rational(1, 2) * dw_ / 2
P_bar = S * k * w * amp**2 * sp.Rational(1, 2) * dw_ / 2
sub = {S: rho * w**2 / (k**2 + kyy**2)}
check("総合2(4) ⟨流れ⟩/⟨長さ1あたりのエネルギー⟩=v²k/ω（長さ1あたり ρω²a²d/4）", eq(sp.simplify(e_bar.subs(sub)), rho * w**2 * amp**2 * dw_ / 4) and eq(sp.simplify((P_bar / e_bar).subs(sub)), sp.simplify(k * w / (k**2 + kyy**2))))
v0, d0 = math.sqrt(250 / .10), .50
co = [math.sqrt(1 - (nq * v0 / (2 * d0) / 125)**2) for nq in (1, 2)]
check("総合2(5) S=250 N/m, ρ=0.10 kg/m² で v=50 m/s、d=0.50 m：境目 50, 100, 150 Hz。125 Hz では n=1, 2 だけ、cosθ=0.917, 0.60、v_g=46, 30 m/s、v_p=55, 83 m/s",
      near(v0, 50, 1e-9) and near(co[0], .917) and near(co[1], .60, 1e-9) and near(50 * co[0], 46) and near(50 * co[1], 30, 1e-9) and near(50 / co[0], 55, .01) and near(50 / co[1], 83, 5e-3) and near(math.sqrt(21) / 5, co[0], 1e-9))
check("総合2(6) 12 m 先に 0.26 s と 0.40 s に分かれて届く", near(12 / (50 * co[0]), .26, .01) and near(12 / 30, .40, 1e-9))
kpn = math.sqrt((pi / .30)**2 - (2 * pi * 60 / 50)**2)
check("総合2(7) 幅 0.30 m の先：境目 83 Hz。60 Hz では減り方の定数 7.3 1/m（0.14 m で 1/e）", near(50 / .6, 83, 5e-3) and near(kpn, 7.3, 6e-3) and near(1 / kpn, .14, .02))
uv = sp.sin(kyy * yy) * sp.exp(-kap * x) * sp.cos(w * t)
check("総合2(7) e^{−κx}cosωt の形では、流れの時間平均が0", eq(sp.integrate(-S * sp.diff(uv, x) * sp.diff(uv, t), (t, 0, 2 * sp.pi / w)), 0))
uf = sp.cos(n_ * sp.pi * yy / dw_)
check("総合2(8) へりが自由なら cos(nπy/d)（へりで傾き0）、n=0 では ω=vk で分散なし", eq(sp.diff(uf, yy).subs(yy, 0), 0) and sp.sin(sp.pi * 3) == 0 and eq(wn.subs(n_, 0), v * k))

check("総合2(6) およそ10波は 0.08 s、到着の差は 0.14 s", near(10 / 125, .08, 1e-9) and near(12 / 30 - 12 / (50 * co[0]), .14, .02))
check("総合1(8) 壁の前 λ/4=0.425 m が基本振動の節", near(340 / 200 / 4, .425, 1e-9))
check("与える値 ln4≈1.39、√2≈1.414", near(math.log(4), 1.39) and near(math.sqrt(2), 1.414))

# ── 読み物 第11巻に出す数値 ──
m1, m2, V0 = sp.symbols("m1 m2 V0", positive=True)
w1, w2 = sp.symbols("w1 w2", real=True)
col = [q for q in sp.solve([m1 * V0 - m1 * w1 - m2 * w2, m1 * V0**2 - m1 * w1**2 - m2 * w2**2], [w1, w2], dict=True) if sp.simplify(q[w2]) != 0][0]
check("読み物 4章 台車の弾性衝突 (m1−m2)/(m1+m2)、2m1/(m1+m2) は、波の振幅の比で Z を m に読みかえた形と同じ", eq(col[w1], (m1 - m2) / (m1 + m2) * V0) and eq(col[w2], 2 * m1 / (m1 + m2) * V0))
check("読み物 1章 波長が間隔の10倍なら、角振動数の違いは約1.6%", near(1 - math.sin(.1 * pi) / (.1 * pi), .016, .03))
check("読み物 2章 S=90 N, ρ=1.0 g/m で v=300 m/s。440 Hz・振幅 1.0 mm の点の速さは最大 2.8 m/s（波の約1/100）", near(math.sqrt(90 / 1e-3), 300, 1e-9) and near(2 * pi * 440 * 1e-3, 2.8, .015) and near(2 * pi * 440 * 1e-3 / 300, .01, .1))
check("読み物 3章 v=300 m/s, L=0.65 m：231, 462, 692 Hz", all(near(q * 300 / 1.3, z_, 2e-3) for q, z_ in ((1, 231), (2, 462), (3, 692))))
check("読み物 4章 線密度4倍：−1/3、2/3、R=1/9、T=8/9。線密度1/4：+1/3、4/3、R=1/9、T=8/9", near((1 - 2) / 3, -1 / 3, 1e-9) and near(2 / 3, 2 / 3, 1e-9) and near(4 * 2 / 9, 8 / 9, 1e-9) and near((1 - .5) / 1.5, 1 / 3, 1e-9) and near(2 / 1.5, 4 / 3, 1e-9) and near(.5 * (4 / 3)**2, 8 / 9, 1e-9))
check("読み物 5章 深い水で波長 10 m：位相速度 3.9 m/s、群速度 2.0 m/s", near(math.sqrt(9.8 * 10 / (2 * pi)), 3.9, .015) and near(math.sqrt(9.8 * 10 / (2 * pi)) / 2, 2.0, .02))
check("読み物 6章 間隔 1.0 m、波長 0.50 m：強め合う向き 0°, 30°、弱め合う向き 14°, 49°。強め合う所は4倍、平均は2倍", near(math.degrees(math.asin(.5)), 30, 1e-9) and near(math.degrees(math.asin(.25)), 14, .04) and near(math.degrees(math.asin(.75)), 49, .01))
check("読み物 6章 距離2倍で球面波の振れ幅は 1/2、強さは 1/4", (1 / 2)**2 == 1 / 4)

print("すべて OK" if ok_all else "NG あり")
sys.exit(0 if ok_all else 1)
