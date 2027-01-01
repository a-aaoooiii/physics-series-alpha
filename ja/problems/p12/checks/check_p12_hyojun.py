#!/usr/bin/env python3
"""問題集 第12巻「解析力学Ⅰ」標準1〜8 の検算（乙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・ヒントの中の数値・図の数値を、
解説の式をなぞらずに確かめる。式は SymPy で、値は数値（数値積分、時間を小さく刻んで運動を追う計算）で確かめる。
使い方: python3 -B ja/problems/p12/checks/check_p12_hyojun.py   （各行が OK なら合格）"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp

ok_all = True
G = 9.8
pi = sp.pi


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(e):
    return sp.simplify(sp.expand_trig(sp.expand(e))) == 0


def close(a, b, rel=1e-6, abs_=1e-9):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def shown(val, txt):
    """原稿に書いた小数 txt（文字列）が、丸める前の値 val を、その桁で四捨五入したものか。"""
    d = Decimal(repr(float(val)))
    return d.quantize(Decimal(txt), rounding=ROUND_HALF_UP) == Decimal(txt)


def shown_e(val, txt):
    """1.8e4 のように書いた有効数字の値か。"""
    m, e = txt.split("e")
    return shown(float(val) / 10 ** int(e), m)


def simpson(f, a, b, n=4000):
    h = (b - a) / n
    s = f(a) + f(b)
    for i in range(1, n):
        s += (4 if i % 2 else 2) * f(a + i * h)
    return s * h / 3


def midpoint(f, a, b, n=20000):
    h = (b - a) / n
    return sum(f(a + (i + 0.5) * h) for i in range(n)) * h


def rk4(f, y, t1, n):
    h = t1 / n
    y = np.array(y, dtype=float)
    out = [y.copy()]
    t = 0.0
    for _ in range(n):
        k1 = f(t, y)
        k2 = f(t + h / 2, y + h / 2 * k1)
        k3 = f(t + h / 2, y + h / 2 * k2)
        k4 = f(t + h, y + h * k3)
        y = y + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        t += h
        out.append(y.copy())
    return np.array(out)


def lagr(L, q, t):
    """d/dt(∂L/∂q̇) − ∂L/∂q（q は Function(t)）"""
    qd = sp.diff(q, t)
    return sp.diff(sp.diff(L, qd), t) - sp.diff(L, q)


t = sp.symbols("t", real=True)
m, g, R, a, b, c, k, rho = sp.symbols("m g R a b c k rho", positive=True)

# ── 標準1　サイクロイドの上のビーズ ───────────────────────
ph = sp.symbols("phi", real=True)
phT = sp.Function("phi_")(t)
X1, Y1 = R * (phT + sp.sin(phT)), R * (1 - sp.cos(phT))
T1 = m / 2 * (sp.diff(X1, t) ** 2 + sp.diff(Y1, t) ** 2)
check("標準1(1) T = 2mR²cos²(φ/2)φ̇²", sp.simplify(T1 - 2 * m * R**2 * sp.cos(phT / 2) ** 2 * sp.diff(phT, t) ** 2) == 0)
check("標準1(1) s = 4R sin(φ/2)（長さを数値積分。φ = −2, 0.7, 3.1）", all(close(simpson(lambda q: math.hypot(1 + math.cos(q), math.sin(q)), 0, p), 4 * math.sin(p / 2), 1e-8) for p in (-2.0, 0.7, 3.1)))
check("標準1(1) y = s²/(8R)", sp.simplify((4 * R * sp.sin(ph / 2)) ** 2 / (8 * R) - R * (1 - sp.cos(ph))) == 0)
sT = sp.Function("s_")(t)
Ls = m / 2 * sp.diff(sT, t) ** 2 - m * g / (8 * R) * sT**2
check("標準1(2) s̈ = −g s/(4R)", zero(lagr(Ls, sT, t) - m * (sp.diff(sT, t, 2) + g * sT / (4 * R))))
# 別の道：φ の正しい方程式を時間で追い、最下点に着く時間が φ0 によらず π√(R/g) であること
f1 = lambda tt, y: np.array([y[1], 0.5 * math.tan(y[0] / 2) * y[1] ** 2 - 0.5 * math.tan(y[0] / 2)])  # noqa: E731
Lphi = 2 * m * R**2 * sp.cos(phT / 2) ** 2 * sp.diff(phT, t) ** 2 - m * g * R * (1 - sp.cos(phT))
phdd = sp.solve(lagr(Lphi, phT, t), sp.diff(phT, t, 2))[0]
check("標準1(2) φ の正しい方程式 φ̈ = ½tan(φ/2)φ̇² − (g/2R)tan(φ/2)（下の数値計算で使う式）", all(abs(float((phdd - (sp.tan(phT / 2) * sp.diff(phT, t) ** 2 / 2 - g / (2 * R) * sp.tan(phT / 2))).subs(sp.diff(phT, t), w_).subs(phT, p_).subs({g: 1.7, R: 0.9, m: 1.1}))) < 1e-10 for p_, w_ in ((0.4, 1.3), (-1.9, 0.6), (2.7, -2.2))))
ok = True
for p0 in (0.3, 1.5, 2.8):
    tr = rk4(f1, [p0, 0.0], math.pi, 20000)
    ok &= abs(tr[-1, 0]) < 1e-5 and tr[-2, 0] > 0
check("標準1(2) φ₀ = 0.3, 1.5, 2.8 のどれでも、ちょうど π√(R/g) で最下点に着く（運動を追った計算）", ok)
check("標準1(2) R = 0.25 m：√(0.25/9.8) ≈ 0.160、周期 2.0 s、最下点まで 0.50 s、半周期は 1.0 s", shown(math.sqrt(0.25 / G), "0.160") and shown(4 * math.pi * math.sqrt(0.25 / G), "2.0") and shown(4 * math.pi * 0.160, "2.0") and shown(math.pi * math.sqrt(0.25 / G), "0.50") and shown(2 * math.pi * math.sqrt(0.25 / G), "1.0"))
Uw, Up = (lambda s: s * s / 8), (lambda s: 4 * (1 - math.cos(s / 4)))  # noqa: E731  mgR 単位、s は R 単位
check("標準1(3) cos 0.5 ≈ 0.878、cos 1 ≈ 0.540", shown(math.cos(0.5), "0.878") and shown(math.cos(1), "0.540"))
check("標準1(3) s = 2R：0.50 と 0.49、s = 4R：2 と 1.84（mgR）", Uw(2) == 0.5 and shown(Up(2), "0.49") and shown(4 * (1 - 0.878), "0.49") and Uw(4) == 2 and shown(Up(4), "1.84") and close(4 * (1 - 0.540), 1.84))
check("標準1(3) 0 < |s| ≤ 4R で振り子の U のほうが低く、傾きもゆるい", all(Up(s) < Uw(s) and math.sin(s / 4) < s / 4 for s in np.linspace(0.01, 4, 300)))
uu = np.linspace(0.01, 1, 400)
check("標準1(4) (sin u)/u は 0 < u ≤ 1 で 1 より小さく、減っていく", np.all(np.sin(uu) / uu < 1) and np.all(np.diff(np.sin(uu) / uu) < 0))


def pend_T(th0):
    """振り子の周期 ÷ 2π√(ℓ/g)（sin(θ/2) = sin(θ0/2) sin β の置きかえ）"""
    kk = math.sin(th0 / 2)
    return midpoint(lambda q: 1 / math.sqrt(1 - kk**2 * math.sin(q) ** 2), 0, math.pi / 2, 4000) / (math.pi / 2)


pt = [pend_T(q) for q in (0.1, 0.3, 0.5, 0.8, 1.0)]
check("標準1(4) ふつうの振り子の周期は、振れ幅とともにのびる（数値）", all(x < y for x, y in zip(pt, pt[1:])) and pt[0] > 1)
check("標準1(4) s₀ を2倍にしても、同じ割合の場所で戻す力は2倍に届かない", all(math.sin(2 * s0 * q / 4) < 2 * math.sin(s0 * q / 4) for s0 in (0.5, 1.0, 2.0) for q in (0.25, 0.5, 0.75, 1.0)))
check("標準1 確かめ 端 s₀ = 4R から：ω s₀ = 2√(gR) = √(2g·2R)", zero(sp.sqrt(g / (4 * R)) * 4 * R - 2 * sp.sqrt(g * R)) and zero(sp.sqrt(2 * g * 2 * R) - 2 * sp.sqrt(g * R)))
naive = rk4(lambda tt, y: np.array([y[1], -0.25 * math.sin(y[0]) / math.cos(y[0] / 2) ** 2]), [math.pi / 2, 0.0], 5.0, 50000)
i0 = int(np.argmax(naive[:, 0] <= 0))
check("標準1 誤り1 落とした方程式で φ₀ = π/2 から：最下点の速さ 2R|φ̇| ≈ 1.67√(gR)、本当は 1.41√(gR)", shown(2 * abs(naive[i0, 1]), "1.67") and shown(math.sqrt(2), "1.41"))
check("標準1 誤り2 半周期の時刻は s = −s₀", close(math.cos(math.pi), -1))
check("標準1 もう一歩 1 + θ₀²/16：30° で約1.7%（正確な周期とも一致）", shown(100 * math.radians(30) ** 2 / 16, "1.7") and shown(100 * (pend_T(math.radians(30)) - 1), "1.7"))

# ── 標準2　いちばん早い道は、境目で折れる ───────────────────
Tu = lambda u: math.sqrt(9 + u * u) / 4 + math.sqrt(16 + (7 - u) ** 2) / 3  # noqa: E731
us = np.linspace(0, 7, 70001)
um = us[int(np.argmin([Tu(q) for q in us]))]
check("標準2(1)(2) T(u) を細かく調べて最小は u = 4 m", close(um, 4, 1e-3))
u = sp.symbols("u", real=True)
Ts = sp.sqrt(9 + u**2) / 4 + sp.sqrt(16 + (7 - u) ** 2) / 3
check("標準2(1) dT/du は 0 ≤ u ≤ 7 で増え続け、u = 4 で 0", all(float(sp.diff(Ts, u, 2).subs(u, q)) > 0 for q in range(8)) and sp.diff(Ts, u).subs(u, 4) == 0)
check("標準2(1) dT/du = sinψ₁/v₁ − sinψ₂/v₂（図の角から。u = 2.3）", close(sp.diff(Ts, u).subs(u, 2.3), math.sin(math.atan2(2.3, 3)) / 4 - math.sin(math.atan2(4.7, 4)) / 3))
check("標準2(2) sinψ₁/v₁ = sinψ₂/v₂ = 0.20 s/m、T(4) = 35/12 ≈ 2.92 s", close(0.8 / 4, 0.2) and close(0.6 / 3, 0.2) and Ts.subs(u, 4) == sp.Rational(35, 12) and shown(35 / 12, "2.92"))
check("標準2(2) 線分は T(3) = 25√2/12 ≈ 2.95 s、差は約 0.03 s", sp.simplify(Ts.subs(u, 3) - 25 * sp.sqrt(2) / 12) == 0 and shown(Tu(3), "2.95") and shown(25 * 1.414 / 12, "2.95") and shown(Tu(3) - Tu(4), "0.03"))
p, v = sp.symbols("p v", positive=True)
f2 = sp.sqrt(1 + p**2) / v
check("標準2(3) 第一積分 = −1/(v√(1+y'²))", sp.simplify(p * sp.diff(f2, p) - f2 + 1 / (v * sp.sqrt(1 + p**2))) == 0)
check("標準2(3) sinψ = 1/√(1+y'²)（ψ は層に垂直な線から）", all(close(math.sin(math.atan2(1, q)), 1 / math.sqrt(1 + q * q)) for q in (0.2, 1.0, 5.0)))
# 層を重ねた道：3層の最小を数値で探し、sinψ/v がそろうか
vs = (1.0, 1.7, 2.6)


def T3(x1, x2, D=4.0):
    return math.hypot(1, x1) / vs[0] + math.hypot(1, x2 - x1) / vs[1] + math.hypot(1, D - x2) / vs[2]


x1, x2, st = 1.0, 2.0, 0.5
while st > 1e-9:
    best = min(((T3(x1 + i * st, x2 + j * st), i, j) for i in (-1, 0, 1) for j in (-1, 0, 1)))
    if best[1] == best[2] == 0:
        st /= 2
    x1, x2 = x1 + best[1] * st, x2 + best[2] * st
ss = [q / math.hypot(1, q) / w for q, w in zip((x1, x2 - x1, 4 - x2), vs)]
check("標準2(3) 3つの層のいちばん早い道（数値で探す）で sinψ/v がそろう", close(ss[0], ss[1], 1e-5) and close(ss[1], ss[2], 1e-5))
check("標準2(4) y_m = 1/(2gC²)、y_m/4 で ψ = 30°", all(close(C * math.sqrt(2 * G / (2 * G * C * C)), 1) and close(math.degrees(math.asin(C * math.sqrt(2 * G / (8 * G * C * C)))), 30) for C in (0.1, 0.37)))
cyc = lambda q: math.sin(q) / (1 - math.cos(q))  # noqa: E731
check("標準2(4) サイクロイドで sinψ/√(2gy) が一定で 1/√(4gR)、出発点の近くで ψ → 0", all(close(1 / math.sqrt(1 + cyc(q) ** 2) / math.sqrt(2 * (1 - math.cos(q))), 0.5) for q in (0.3, 1.0, 2.5)) and 1 / math.sqrt(1 + cyc(1e-4) ** 2) < 1e-4)
check("標準2 確かめ y = y_m/4 は θ = 60°、傾き √3、鉛直から 30°", close(1 - math.cos(math.radians(60)), 2 / 4) and close(cyc(math.radians(60)), math.sqrt(3)) and close(math.degrees(math.atan(1 / math.sqrt(3))), 30))
# 誤り1：境目からの角の sin（= cosψ）を使った条件の解
lo, hi = 0.0, 7.0
bad = lambda q: 3 / math.sqrt(9 + q * q) / 4 - 4 / math.sqrt(16 + (7 - q) ** 2) / 3  # noqa: E731
for _ in range(100):
    mid = (lo + hi) / 2
    lo, hi = (mid, hi) if bad(mid) > 0 else (lo, mid)
check("標準2 誤り1 u ≈ 2.0 m、時間 3.04 s（線分より遅い）", shown(lo, "2.0") and shown(Tu(lo), "3.04") and Tu(lo) > Tu(3))
check("標準2 誤り2 T(7) = √58/4 + 4/3 ≈ 3.24 s", close(Tu(7), math.sqrt(58) / 4 + 4 / 3) and shown(Tu(7), "3.24"))
check("標準2 図2 (a) の5層の sinψ は 1 より小さく、下ほど大きい", list((0.24, 0.42, 0.60, 0.78, 0.94)) == sorted((0.24, 0.42, 0.60, 0.78, 0.94)))

# ── 標準3　壁まで、いちばん早く着く坂 ─────────────────────
kk = sp.symbols("k", positive=True)
x = sp.symbols("x", positive=True)
Jk = sp.integrate(sp.sqrt(1 + kk**2) / sp.sqrt(2 * g * kk * x), (x, 0, b))
check("標準3(1) 汎関数に y = kx を入れると √(2b(1+k²)/(gk))", sp.simplify(Jk**2 - 2 * b * (1 + kk**2) / (g * kk)) == 0)
check("標準3(1) 最短は k = 1 で 2√(b/g)", sp.solve(sp.diff(kk + 1 / kk, kk), kk) == [1] and zero(sp.sqrt(2 * b * 2 / g) - 2 * sp.sqrt(b / g)))
yy = sp.symbols("y", positive=True)
q_ = sp.symbols("q", real=True)
f3 = sp.sqrt(1 + q_**2) / sp.sqrt(2 * g * yy)
check("標準3(2) ∂f/∂y' = y'/(√(1+y'²)√(2gy))、0 になるのは y' = 0 だけ", sp.simplify(sp.diff(f3, q_) - q_ / (sp.sqrt(1 + q_**2) * sp.sqrt(2 * g * yy))) == 0 and sp.solve(sp.diff(f3, q_), q_) == [0])
# 端の項：θ_e = 2.2 で壁に着くサイクロイドを、η = x/b（η(b) = 1）でずらしたときの1次の変わり方が端の項だけになる
te = 2.2
Rc = 1 / (te - math.sin(te))


def Jeps(eps, tend, Rr, n=40000):
    """サイクロイド（b = 1, g = 1）に ε x を足した針金の時間。θ = w² で端をならす"""
    s = 0.0
    wmax = math.sqrt(tend)
    for i in range(n):
        w_ = (i + 0.5) / n * wmax
        th = w_ * w_
        xx = Rr * (th - math.sin(th)) if th > 1e-3 else Rr * th**3 / 6
        vers = 2 * math.sin(th / 2) ** 2  # 1 − cosθ
        yv = Rr * vers + eps * xx
        yp = math.cos(th / 2) / math.sin(th / 2) + eps
        s += math.sqrt(1 + yp * yp) / math.sqrt(2 * yv) * Rr * vers * 2 * w_
    return s * wmax / n


dnum = (Jeps(1e-3, te, Rc) - Jeps(-1e-3, te, Rc)) / 2e-3
ypb = math.sin(te) / (1 - math.cos(te))
check("標準3(2) δJ は端の項 (∂f/∂y')η(b) に等しい（θ = 2.2 のサイクロイドを数値でずらす）", close(dnum, ypb / math.sqrt(1 + ypb**2) / math.sqrt(2 * Rc * (1 - math.cos(te))), 1e-3))
d_pi = (Jeps(1e-3, math.pi, 1 / math.pi) - Jeps(-1e-3, math.pi, 1 / math.pi)) / 2e-3
check("標準3(2) θ = π のサイクロイドでは、壁の上も動かして 1次の変わり方が 0", abs(d_pi) < 1e-4)
check("標準3(2) θ = π のサイクロイドは、±0.05x のどちらへずらしても遅くなる", Jeps(0.05, math.pi, 1 / math.pi) > Jeps(0, math.pi, 1 / math.pi) < Jeps(-0.05, math.pi, 1 / math.pi))
check("標準3(3) 時間 √(πb/g)、数値積分とも一致（b = g = 1）", close(Jeps(0, math.pi, 1 / math.pi), math.sqrt(math.pi), 1e-6))
check("標準3(3) 比 √π/2 ≈ 0.89（11%早い）、√π ≈ 1.77", shown(math.sqrt(math.pi) / 2, "0.89") and shown(100 * (1 - math.sqrt(math.pi) / 2), "11") and shown(math.sqrt(math.pi), "1.77"))
check("標準3(3) b = 2.0 m：√(b/g) ≈ 0.452、0.80 s と 0.90 s、深さ 1.3 m", shown(math.sqrt(2 / G), "0.452") and shown(math.sqrt(math.pi * 2 / G), "0.80") and shown(1.77 * 0.452, "0.80") and shown(2 * math.sqrt(2 / G), "0.90") and shown(4 / math.pi, "1.3"))
check("標準3(3) 壁に着いたときの速さは、まっすぐな針金のほうが大きい", math.sqrt(2 * G * 2) > math.sqrt(2 * G * 4 / math.pi))
th = sp.symbols("theta", positive=True)
tt3 = th / sp.sqrt(th - sp.sin(th))
num3 = th * (1 + sp.cos(th)) - 2 * sp.sin(th)
check("標準3(4) 微分 = (θ(1+cosθ) − 2sinθ)/(2(θ−sinθ)^{3/2})", sp.simplify(sp.diff(tt3, th) - num3 / (2 * (th - sp.sin(th)) ** sp.Rational(3, 2))) == 0)
check("標準3(4) 分子 = 4cosφ(φcosφ − sinφ)（φ = θ/2）", sp.simplify(sp.expand_trig(num3.subs(th, 2 * ph)) - 4 * sp.cos(ph) * (ph * sp.cos(ph) - sp.sin(ph))) == 0)
check("標準3(4) (φcosφ − sinφ)' = −φ sinφ", zero(sp.diff(ph * sp.cos(ph) - sp.sin(ph), ph) + ph * sp.sin(ph)))
F3 = lambda q: q / math.sqrt(q - math.sin(q))  # noqa: E731
qs = np.linspace(0.05, 6.28, 60001)
vals = np.array([F3(q) for q in qs])
check("標準3(4) 0 < θ < 2π で最小は θ = π だけ（左で減り、右で増える）", close(qs[int(np.argmin(vals))], math.pi, 1e-3) and np.all(np.diff(vals[qs < math.pi]) < 0) and np.all(np.diff(vals[qs > math.pi + 1e-3]) > 0))
check("標準3(4) θ − sinθ は 0 から 2π まで増え続ける。R = 0.9b/(2π) では θ = 2π でも x < b、R = 1.1b/(2π) なら届く", np.all(np.diff(qs - np.sin(qs)) > 0) and 0.9 / (2 * math.pi) * 2 * math.pi < 1 < 1.1 / (2 * math.pi) * 2 * math.pi)
check("標準3 確かめ θ = 2.1, π, 4.3 で 1.89, 1.77, 1.88。45° の坂の 2 が最も遅い", shown(F3(2.1), "1.89") and shown(F3(math.pi), "1.77") and shown(F3(4.3), "1.88") and max(F3(2.1), F3(4.3)) < 2)
check("標準3 確かめ θ → 0 で √(6/θ)", close(F3(1e-3), math.sqrt(6 / 1e-3), 1e-5))
check("標準3 誤り2 b = 2.0 m、θ = 2.1 で約 0.85 s", shown(F3(2.1) * math.sqrt(2 / G), "0.85"))
check("標準3 誤り3 R = b/2 なら最も低い点は x = πb/2 ≈ 1.57b（壁の向こう側）", shown(math.pi / 2, "1.57"))

# ── 標準4　作用は、ほんとうに最小か ──────────────────────
eps, w, t2 = sp.symbols("epsilon omega t_2", positive=True)
C1, C2, b1, b2, b3 = sp.symbols("C_1 C_2 b_1 b_2 b_3", real=True)
et = sum(B * sp.sin(n * pi * t / t2) for n, B in ((1, b1), (2, b2), (3, b3)))
x0 = C1 * sp.cos(w * t) + C2 * sp.sin(w * t)
sub4 = {m: 1.3, w: 1.7, t2: 2.3, C1: 0.6, C2: -1.1, b1: 0.8, b2: -0.5, b3: 0.3, eps: 0.7}
Lx = lambda q: m / 2 * sp.diff(q, t) ** 2 - m / 2 * w**2 * q**2  # noqa: E731
Sn = lambda e: simpson(sp.lambdify(t, e.subs(sub4), "math"), 0, 2.3)  # noqa: E731
dS = Sn(Lx(x0 + eps * et)) - Sn(Lx(x0))
rhs1 = Sn(eps**2 * m / 2 * (sp.diff(et, t) ** 2 - w**2 * et**2))
rhs2 = (eps**2 * m * t2 / 4 * sum(B**2 * ((n * pi / t2) ** 2 - w**2) for n, B in ((1, b1), (2, b2), (3, b3)))).subs(sub4)
check("標準4(1) S[x₀+εη] − S[x₀] = ε²(m/2)∫(η̇²−ω²η²)dt（x₀ は一般の単振動、ε = 0.7 でもちょうど）", close(dS, rhs1, 1e-8))
check("標準4(2) = ε²(mt₂/4)Σ((nπ/t₂)²−ω²)b_n²", close(dS, sp.N(rhs2), 1e-8))
co = lambda n, T_: 9.87 * n * n / T_**2 - 9  # noqa: E731
coe = lambda n, T_: (n * math.pi / T_) ** 2 - 9  # noqa: E731
check("標準4(2) t₂ = 1.0 s：9.87, 39.5, 88.8 と 0.87, 30.5, 79.8", [shown(q, s) for q, s in ((co(1, 1) + 9, "9.87"), (co(2, 1) + 9, "39.5"), (co(3, 1) + 9, "88.8"), (co(1, 1), "0.87"), (co(2, 1), "30.5"), (co(3, 1), "79.8"), (coe(1, 1), "0.87"), (coe(2, 1), "30.5"), (coe(3, 1), "79.8"))].count(False) == 0)
check("標準4(2) t₂ = 1.5 s：4.39, 17.5, 39.5 と −4.61, 8.5, 30.5", [shown(q, s) for q, s in ((co(1, 1.5) + 9, "4.39"), (co(2, 1.5) + 9, "17.5"), (co(3, 1.5) + 9, "39.5"), (co(1, 1.5), "-4.61"), (co(2, 1.5), "8.5"), (co(3, 1.5), "30.5"), (coe(1, 1.5), "-4.61"), (coe(2, 1.5), "8.5"), (coe(3, 1.5), "30.5"))].count(False) == 0)
mix = lambda bs, T_: sum(coe(n, T_) * B * B for n, B in enumerate(bs, 1))  # noqa: E731
check("標準4(2) 混ざったずらし方：t₂ = 1.5 s では (1, 0.5) は減り (1, 1) は増える。t₂ = 1.0 s ではどちらも増える", mix((1, 0.5), 1.5) < 0 < mix((1, 1), 1.5) and mix((1, 0.5), 1.0) > 0 and mix((1, 1), 1.0) > 0)
check("標準4(2) n ≥ 4 の係数はどちらも正", all(coe(n, T_) > 0 for n in range(4, 40) for T_ in (1.0, 1.5)))
check("標準4(3) t₂ < π/ω なら全部正、t₂ > π/ω なら n = 1 が負で、正の n もある（ω = 3、t₂ = 0.2〜20）", all((min((n * math.pi / T_) ** 2 - 9 for n in range(1, 200)) > 0) == (T_ < math.pi / 3) and max((n * math.pi / T_) ** 2 - 9 for n in range(1, 200)) > 0 for T_ in np.linspace(0.2, 20, 500)))
xs = x0 + eps * sp.sin(w * t)
check("標準4(4) x₀ + ε sinωt も運動方程式を満たし、t = 0 と π/ω で x₀ と同じ位置", zero(sp.diff(xs, t, 2) + w**2 * xs) and zero((xs - x0).subs(t, 0)) and zero((xs - x0).subs(t, pi / w)))
check("標準4(4) 半周期後は −x₀(0)（はじめの速さによらない）", zero(x0.subs(t, pi / w) + x0.subs(t, 0)))
check("標準4(4) 作用は変わらない（t₂ = π/ω）", sp.simplify(sp.integrate(sp.expand(Lx(xs) - Lx(x0)), (t, 0, pi / w))) == 0)
check("標準4 誤り2 1周期 2π/3 ≈ 2.1 s（1.5 s はこれより短い）", shown(2 * math.pi / 3, "2.1") and 1.5 < 2 * math.pi / 3)
check("標準4 図1 棒の高さ 4.386、17.55、39.48", close(9.87 / 2.25, 4.386, 1e-3) and close(4 * 9.87 / 2.25, 17.55, 1e-3) and close(4 * 9.87, 39.48))

# ── 標準5　2重振り子をたたく ─────────────────────────
m1, m2, l1, l2, J, l = sp.symbols("m_1 m_2 ell_1 ell_2 J ell", positive=True)
th1, th2 = sp.Function("th1")(t), sp.Function("th2")(t)
d1, d2 = sp.diff(th1, t), sp.diff(th2, t)
L5 = (m1 + m2) * l1**2 * d1**2 / 2 + m2 * l2**2 * d2**2 / 2 + m2 * l1 * l2 * d1 * d2 * sp.cos(th1 - th2) + (m1 + m2) * g * l1 * sp.cos(th1) + m2 * g * l2 * sp.cos(th2)
px1, py1 = l1 * sp.sin(th1), -l1 * sp.cos(th1)
px2, py2 = px1 + l2 * sp.sin(th2), py1 - l2 * sp.cos(th2)
Lcart = m1 / 2 * (sp.diff(px1, t) ** 2 + sp.diff(py1, t) ** 2) + m2 / 2 * (sp.diff(px2, t) ** 2 + sp.diff(py2, t) ** 2) - m1 * g * py1 - m2 * g * py2
check("標準5 問題文の L は、直交座標から作った L と同じ", sp.simplify(sp.expand_trig(sp.expand(L5 - Lcart))) == 0)
D1, D2 = sp.symbols("D_1 D_2", real=True)
at0 = lambda e: e.subs({d1: D1, d2: D2}).subs({th1: 0, th2: 0})  # noqa: E731
V1, V2 = l1 * D1, l1 * D1 + l2 * D2
P1, P2 = at0(sp.diff(L5, d1)), at0(sp.diff(L5, d2))
check("標準5(1) p₁ = ℓ₁(m₁v₁+m₂v₂)、p₂ = ℓ₂m₂v₂", zero(P1 - l1 * (m1 * V1 + m2 * V2)) and zero(P2 - l2 * m2 * V2))
check("標準5(2) θ = 0 では ∂L/∂θ₁ = ∂L/∂θ₂ = 0（打つ力のほかは残らない）", at0(sp.diff(L5, th1)) == 0 and at0(sp.diff(L5, th2)) == 0)
Ff = sp.symbols("F")
check("標準5(2) F x₂ を足すと ∂/∂θ₁ = Fℓ₁、∂/∂θ₂ = Fℓ₂。F x₁ なら Fℓ₁ と 0", at0(sp.diff(Ff * px2, th1)) == Ff * l1 and at0(sp.diff(Ff * px2, th2)) == Ff * l2 and at0(sp.diff(Ff * px1, th1)) == Ff * l1 and at0(sp.diff(Ff * px1, th2)) == 0)
lowr = sp.solve([P1 - J * l1, P2 - J * l2], [D1, D2], dict=True)[0]
uppr = sp.solve([P1 - J * l1, P2], [D1, D2], dict=True)[0]
check("標準5(2) 下を打つ：v₁ = 0、v₂ = J/m₂。上を打つ：v₁ = J/m₁、v₂ = 0、θ̇₂ = −v₁/ℓ₂", zero(V1.subs(lowr)) and zero(V2.subs(lowr) - J / m2) and zero(V1.subs(uppr) - J / m1) and zero(V2.subs(uppr)) and zero((D2 + V1 / l2).subs(uppr)))


# 近似しない方程式で、短く強い力を実際に加えて追う（m = ℓ = g = 1、下を J = 0.02、時間 0.002 で打つ）
def dp(F, which):
    def f(tt, y):
        A, B, da, db = y
        s_, c_ = math.sin(A - B), math.cos(A - B)
        Fq = F if tt < 0.002 else 0.0
        q1 = Fq * math.cos(A)
        q2 = Fq * math.cos(B) if which == 2 else 0.0
        M = np.array([[2, c_], [c_, 1]])
        r_ = np.array([-s_ * db**2 - 2 * math.sin(A) + q1, s_ * da**2 - math.sin(B) + q2])
        dd = np.linalg.solve(M, r_)
        return np.array([da, db, dd[0], dd[1]])
    return f


hit = rk4(dp(10.0, 2), [0, 0, 0, 0], 0.002, 200)[-1]
hup = rk4(dp(10.0, 1), [0, 0, 0, 0], 0.002, 200)[-1]
check("標準5(2) 近似しない方程式に短い力を加える計算でも、打たれなかったおもりは動き出さない", abs(hit[2]) < 1e-4 and close(hit[2] + hit[3], 0.02, 1e-3) and close(hup[2], 0.02, 1e-3) and abs(hup[2] + hup[3]) < 1e-4)
w0, U = sp.symbols("omega_0 u", positive=True)
om, op = sp.sqrt(2 - sp.sqrt(2)) * w0, sp.sqrt(2 + sp.sqrt(2)) * w0
S1 = U / (2 * sp.sqrt(2) * l) * (sp.sin(om * t) / om - sp.sin(op * t) / op)
S2 = U / (2 * l) * (sp.sin(om * t) / om + sp.sin(op * t) / op)
nz = lambda e: all(abs(complex(sp.N(e.subs(q)))) < 1e-10 for q in ({t: 0.7, w0: 1.3, U: 0.4, l: 0.6}, {t: 2.9, w0: 0.8, U: 1.1, l: 1.7}))  # noqa: E731
check("標準5(3) 1次の近似の2本の方程式を満たす", nz(2 * sp.diff(S1, t, 2) + sp.diff(S2, t, 2) + 2 * w0**2 * S1) and nz(sp.diff(S1, t, 2) + sp.diff(S2, t, 2) + w0**2 * S2))
q1_, q2_ = sp.symbols("q_1 q_2", real=True)
check("標準5(3) θ₁ = q₁ + q₂ = 0、θ₂ = √2(q₁ − q₂) = 0 なら、q₁ = q₂ = 0", sp.solve([q1_ + q2_, sp.sqrt(2) * (q1_ - q2_)], [q1_, q2_]) == {q1_: 0, q2_: 0})
check("標準5(3) 初期条件：角は 0、θ̇₁ = 0、θ̇₂ = u/ℓ", S1.subs(t, 0) == 0 and S2.subs(t, 0) == 0 and zero(sp.diff(S1, t).subs(t, 0)) and zero(sp.diff(S2, t).subs(t, 0) - U / l))
run = rk4(dp(0.0, 2), [0, 0, 0, 0.01], 3.0, 6000)[-1]
fs = lambda e: float(e.subs({w0: 1, U: 0.01, l: 1, t: 3.0}))  # noqa: E731
check("標準5(3) 近似しない方程式を時刻 3√(ℓ/g) まで追った値と一致（u = 0.01√(gℓ)）", close(run[0], fs(S1), 1e-3) and close(run[1], fs(S2), 1e-3))
ser = sp.series(S1, t, 0, 5).removeO()
check("標準5(4) θ₁ ≈ (uω₀²/(6ℓ))t³（t、t² の項は 0）", sp.simplify(ser.coeff(t, 1)) == 0 and ser.coeff(t, 2) == 0 and sp.simplify(ser.coeff(t, 3) - U * w0**2 / (6 * l)) == 0)
check("標準5(4) ω₊² − ω₋² = 2√2 ω₀²、θ₂ ≈ (u/ℓ)t", zero(op**2 - om**2 - 2 * sp.sqrt(2) * w0**2) and sp.simplify(sp.series(S2, t, 0, 2).removeO() - U * t / l) == 0)
check("標準5 確かめ 力からの式 gut³/(6ℓ²) = uω₀²t³/(6ℓ)（ω₀² = g/ℓ）", zero(g * U * t**3 / (6 * l**2) - U * (g / l) * t**3 / (6 * l)))
e1 = {"v1": J / m1, "v2": J / m2}
check("標準5 誤り1 運動量の和が 2J", zero(m1 * e1["v1"] + m2 * e1["v2"] - 2 * J))
sb2 = sp.solve([P1, P2 - J * l2], [D1, D2], dict=True)[0]
check("標準5 誤り2 p₂ だけを変えると v₁ = −J/m₁", zero(V1.subs(sb2) + J / m1))
check("標準5 誤り3 θ̇₂ = 0 なら v₂ = v₁", zero((V2 - V1).subs(D2, 0)))
check("標準5 もう一歩 p₁ + p₂ は支点のまわりの角運動量の和", zero(P1 + P2 - (l1 * m1 * V1 + (l1 + l2) * m2 * V2)))

# ── 標準6　壁に立てかけた棒 ──────────────────────────
c0 = sp.symbols("c_0", positive=True)
xG, yG, tG = sp.Function("xG")(t), sp.Function("yG")(t), sp.Function("tG")(t)
lam1, lam2 = sp.symbols("lambda1 lambda2", real=True)
I6 = m * l**2 / 12
L6 = m / 2 * (sp.diff(xG, t) ** 2 + sp.diff(yG, t) ** 2) + I6 / 2 * sp.diff(tG, t) ** 2 - m * g * yG + lam1 * (yG - l / 2 * sp.cos(tG)) + lam2 * (xG - l / 2 * sp.sin(tG))
check("標準6(1) 3本の方程式", zero(lagr(L6, xG, t) - (m * sp.diff(xG, t, 2) - lam2)) and zero(lagr(L6, yG, t) - (m * sp.diff(yG, t, 2) + m * g - lam1)) and zero(lagr(L6, tG, t) - (I6 * sp.diff(tG, t, 2) - lam1 * l / 2 * sp.sin(tG) + lam2 * l / 2 * sp.cos(tG))))
T_ = sp.symbols("vartheta", real=True)
tdd, td2 = sp.symbols("thdd thd2", real=True)
xdd = l / 2 * (sp.cos(T_) * tdd - sp.sin(T_) * td2)
ydd = -l / 2 * (sp.sin(T_) * tdd + sp.cos(T_) * td2)
so = sp.solve([m * xdd - lam2, m * ydd + m * g - lam1, I6 * tdd - lam1 * l / 2 * sp.sin(T_) + lam2 * l / 2 * sp.cos(T_)], [tdd, lam1, lam2], dict=True)[0]
check("標準6(2) 3本と拘束から θ̈ = (3g/2ℓ) sinθ", sp.simplify(so[tdd] - 3 * g / (2 * l) * sp.sin(T_)) == 0)
en = 3 * g / l * (c0 - sp.cos(T_))
check("標準6(2) T = mℓ²θ̇²/6、T + U = 一定から θ̇² = (3g/ℓ)(cosθ₀ − cosθ)", zero(m * l**2 / 8 + I6 / 2 - m * l**2 / 6) and zero(m * l**2 / 6 * en + m * g * l / 2 * sp.cos(T_) - m * g * l / 2 * c0))
Nw = sp.simplify(so[lam2].subs(td2, en))
Nf = sp.simplify(so[lam1].subs(td2, en))
check("標準6(3) 壁の力 (3/4)mg sinθ(3cosθ − 2cosθ₀)", sp.simplify(Nw - sp.Rational(3, 4) * m * g * sp.sin(T_) * (3 * sp.cos(T_) - 2 * c0)) == 0)
check("標準6(3) ÿ = −(3g/4)(sin²θ + 2cosθ₀cosθ − 2cos²θ)", sp.simplify(ydd.subs({tdd: 3 * g / (2 * l) * sp.sin(T_), td2: en}) + 3 * g / 4 * (sp.sin(T_) ** 2 + 2 * c0 * sp.cos(T_) - 2 * sp.cos(T_) ** 2)) == 0)
z = sp.symbols("z", real=True)
Nfz = m * g / 4 * ((3 * z - c0) ** 2 + 1 - c0**2)
check("標準6 確かめ 床の力 = (mg/4)((3cosθ − cosθ₀)² + sin²θ₀)、離れるとき mg/4", sp.simplify(Nf - Nfz.subs(z, sp.cos(T_))) == 0 and zero(Nfz.subs(z, 2 * c0 / 3) - m * g / 4))
check("標準6 確かめ はなした直後：θ₀ → 0 で壁 0・床 mg、θ₀ → 90° で床 mg/4", zero(Nfz.subs({z: 1, c0: 1}) - m * g) and zero(Nw.subs(c0, sp.cos(T_)).subs(T_, 0)) and zero(Nfz.subs({z: 0, c0: 0}) - m * g / 4))
xdL = l / 2 * 2 * c0 / 3 * sp.sqrt(g * c0 / l)
check("標準6(4) 離れるとき θ̇² = g cosθ₀/ℓ、水平の速さ (cosθ₀/3)√(gℓcosθ₀)", zero(3 * g / l * (c0 - 2 * c0 / 3) - g * c0 / l) and sp.simplify(xdL - c0 / 3 * sp.sqrt(g * l * c0)) == 0)
check("標準6(4) 約 48°、cos48° ≈ 0.67、√19.6 ≈ 4.43、1.5 m/s（ℓ = 2.0 m）", shown(math.degrees(math.acos(2 / 3)), "48") and shown(math.cos(math.radians(48)), "0.67") and shown(math.sqrt(19.6), "4.43") and shown(math.sqrt(19.6) / 3, "1.5"))


# 数値：離れる前は1自由度、離れたあとは床だけの拘束で追う（m = ℓ = g = 1、θ₀ = 25°）
def after(tt, y):
    q, dq = y
    s_, c_ = math.sin(q), math.cos(q)
    return np.array([dq, (0.5 * s_ - 0.25 * s_ * c_ * dq**2) / (1 / 12 + 0.25 * s_**2)])


t0_ = math.radians(25)
tr = rk4(lambda tt, y: np.array([y[1], 1.5 * math.sin(y[0])]), [t0_, 0.0], 3.0, 30000)
wall = 0.5 * (1.5 * np.sin(tr[:, 0]) * np.cos(tr[:, 0]) - tr[:, 1] ** 2 * np.sin(tr[:, 0]))
i6 = int(np.argmax(wall < 0))
cL = math.cos(tr[i6, 0])
vx = 0.5 * tr[i6, 1] * cL
check("標準6(3)(4) 数値：25° から動かすと cosθ = (2/3)cos25° で壁の力が 0、そのときの水平の速さも式どおり", close(cL, 2 / 3 * math.cos(t0_), 1e-3) and close(vx, math.cos(t0_) / 3 * math.sqrt(math.cos(t0_)), 1e-3))
tr2 = rk4(after, tr[i6], 1.5, 15000)
j6 = int(np.argmax(tr2[:, 0] > math.pi / 2))
seg = tr2[:j6]
acc = np.array([after(0, y)[1] for y in seg])
floor = 1 - 0.5 * (np.sin(seg[:, 0]) * acc + np.cos(seg[:, 0]) * seg[:, 1] ** 2)
E6 = seg[:, 1] ** 2 * (1 / 24 + np.sin(seg[:, 0]) ** 2 / 8) + 0.5 * np.cos(seg[:, 0]) + vx**2 / 2
check("標準6(4) 離れたあと：床に倒れるまで床の力は正、力学的エネルギーは一定で、はじめと同じ", floor.min() > 0 and np.ptp(E6) < 1e-6 and close(E6[0], 0.5 * math.cos(t0_), 1e-4))
Kb = 4 * g / l
nb2 = m * l / 2 * (Kb / 2 * sp.sin(T_) * sp.cos(T_) - Kb * (c0 - sp.cos(T_)) * sp.sin(T_))
nb1 = m * g - m * l / 2 * (Kb / 2 * sp.sin(T_) ** 2 + Kb * (c0 - sp.cos(T_)) * sp.cos(T_))
check("標準6 誤り1 回転を落とすと係数 4g/ℓ、離れる角は同じ、離れるときの床の力は 0", zero(m * l**2 / 8 * Kb * (c0 - z) - m * g * l / 2 * (c0 - z)) and zero(sp.cancel(nb2 / sp.sin(T_)).subs(c0, sp.cos(T_) * sp.Rational(3, 2))) and sp.simplify(nb1.subs(c0, sp.cos(T_) * sp.Rational(3, 2))) == 0)
check("標準6 誤り2 θ = 90° で壁の力 −(3/2)mg cosθ₀", zero(Nw.subs(T_, pi / 2) + sp.Rational(3, 2) * m * g * c0))
check("標準6 誤り3 (ℓ/2)θ̇cosθ は θ = 90° で 0", close(math.cos(math.pi / 2), 0))

# ── 標準7　電線は、なぜぴんと張れないのか ─────────────────────
xx = sp.symbols("x", positive=True)
yc = c * sp.cosh(xx / c)
sl = sp.integrate(sp.cosh(xx / c), xx)
N0 = rho * g * c
check("標準7(1) s = c sinh(x/c)、y' = ρgs/N₀（N₀ = ρgc）", zero(sl - c * sp.sinh(xx / c)) and sp.simplify(sp.diff(yc, xx) - rho * g * sl / N0) == 0)
check("標準7(1) N = √(N₀² + (ρgs)²) = ρgc cosh(x/c)", sp.simplify((N0**2 + (rho * g * sl) ** 2 - (rho * g * c * sp.cosh(xx / c)) ** 2).rewrite(sp.exp)) == 0)
e_ = sp.symbols("e", positive=True)
zz = sp.symbols("zz", positive=True)
check("標準7(2) cosh z ≈ 1 + z²/2、sinh z ≈ z + z³/6、d ≈ a²/(2c)、e ≈ a³/(3c²)", sp.series(sp.cosh(zz), zz, 0, 4).removeO() == 1 + zz**2 / 2 and sp.series(sp.sinh(zz), zz, 0, 5).removeO() == zz + zz**3 / 6 and zero(c * (a / c) ** 2 / 2 - a**2 / (2 * c)) and zero(2 * c * (a / c) ** 3 / 6 - a**3 / (3 * c**2)))
d = sp.symbols("d", positive=True)
check("標準7(2) c = a²/(2d) を入れて e = 4d²/(3a)、N₀ = ρga²/(2d)", zero((a**3 / (3 * c**2)).subs(c, a**2 / (2 * d)) - 4 * d**2 / (3 * a)) and zero(N0.subs(c, a**2 / (2 * d)) - rho * g * a**2 / (2 * d)))
cN = 100**2 / 8
check("標準7(3) c ≈ 1250 m、a/c = 0.080、N₀ ≈ 1.8×10⁴ N、重さ 2.9×10³ N、比 6.25", cN == 1250 and close(100 / cN, 0.08) and shown_e(1.5 * G * cN, "1.8e4") and shown_e(1.5 * G * 200, "2.9e3") and close(cN / 200, 6.25))
eN = 4 * 16 / 300
check("標準7(3) e ≈ 0.21 m（0.213 m）", shown(eN, "0.21") and shown(eN, "0.213"))
lo, hi = 200.0, 5000.0
for _ in range(200):
    mid = (lo + hi) / 2
    lo, hi = (mid, hi) if mid * (math.cosh(100 / mid) - 1) > 4 else (lo, mid)
check("標準7 確かめ 近似なしで c ≈ 1251 m、e ≈ 0.213 m、端の張力は約0.3%大きい", shown(lo, "1251") and shown(2 * lo * math.sinh(100 / lo) - 200, "0.213") and shown(100 * 4 / lo, "0.3"))
el = 1.2e-5 * 30 * 200
e2 = eN + el
d2_ = math.sqrt(3 * 100 * e2 / 4)
check("標準7(4) のび 0.072 m、e = 0.285 m、d² ≈ 21.4、√21.4 ≈ 4.63、d ≈ 4.6 m（0.6 m 増）", close(el, 0.072) and shown(e2, "0.285") and shown(3 * 100 * e2 / 4, "21.4") and shown(3 * 100 * 0.285 / 4, "21.4") and shown(math.sqrt(21.4), "4.63") and shown(d2_, "4.6") and shown(d2_ - 4, "0.6"))
check("標準7(4) N₀ は 0.86 倍の約 1.6×10⁴ N（約14%減）", shown(4 / 4.63, "0.86") and shown_e(1.5 * G * 1e4 / (2 * d2_), "1.6e4") and shown(100 * (1 - 4 / d2_), "14"))
lo, hi = 200.0, 5000.0
for _ in range(200):
    mid = (lo + hi) / 2
    lo, hi = (mid, hi) if 2 * mid * math.sinh(100 / mid) - 200 > e2 else (lo, mid)
check("標準7(4) 近似なしに長さ 200.285 m の懸垂線を解いても d ≈ 4.6 m", shown(lo * (math.cosh(100 / lo) - 1), "4.6"))
check("標準7(4) 端の傾き sinh(a/c) ≈ a/c = 2d/a、鉛直の成分は約 ρga", close(math.sinh(0.08), 2 * 4 / 100, 2e-3) and close(1.5 * G * cN * 0.08, 1.5 * G * 100))
check("標準7 誤り1 4.072 m のたるみに要る長さは約 0.8 cm 増", shown(100 * (4 * 4.072**2 / 300 - eN), "0.8"))
check("標準7 誤り2 a = 200 m なら N₀ ≈ 7.4×10⁴ N（4倍）、端の傾き 0.040、鉛直の成分 2.9×10³ N＝重さの全部、重さの半分は 1.5×10³ N", shown_e(1.5 * G * 200**2 / 8, "7.4e4") and close(200**2 / 8 / cN, 4) and close(2 * 4 / 200, 0.040) and shown_e(1.5 * G * 5000 * 0.04, "2.9e3") and close(1.5 * G * 5000 * 0.04, 1.5 * G * 200) and shown_e(1.5 * G * 100, "1.5e3"))
check("標準7 誤り3 sinh z ≈ z で止めると e = 0", zero(2 * c * (a / c) - 2 * a))

# ── 標準8　回るくぼんだ皿の上の玉 ───────────────────────
Om = sp.symbols("Omega", positive=True)
XX, YY = sp.Function("X_")(t), sp.Function("Y_")(t)
Xd, Yd = sp.diff(XX, t), sp.diff(YY, t)
zed = (XX**2 + YY**2) / (2 * a)
check("標準8(1) ż = (XẊ + YẎ)/a", zero(sp.diff(zed, t) - (XX * Xd + YY * Yd) / a))
xi_ = XX * sp.cos(Om * t) - YY * sp.sin(Om * t)
yi_ = XX * sp.sin(Om * t) + YY * sp.cos(Om * t)
Lin = m / 2 * (sp.diff(xi_, t) ** 2 + sp.diff(yi_, t) ** 2 + sp.diff(zed, t) ** 2) - m * g * zed
Lgiven = m / 2 * (Xd**2 + Yd**2 + sp.diff(zed, t) ** 2) + m * Om * (XX * Yd - YY * Xd) + m / 2 * Om**2 * (XX**2 + YY**2) - m * g * zed
check("標準8 問題文の L は、慣性系で書いた L と同じ", sp.simplify(sp.expand(Lin - Lgiven)) == 0)
Lans = m / 2 * (Xd**2 + Yd**2) + m * (XX * Xd + YY * Yd) ** 2 / (2 * a**2) + m * Om * (XX * Yd - YY * Xd) + m / 2 * (Om**2 - g / a) * (XX**2 + YY**2)
check("標準8(1) 答えの L", sp.simplify(sp.expand(Lans - Lgiven)) == 0)
Lb = Lans.subs(g, a * Om**2)
A_, B_ = sp.symbols("A_ B_", real=True)
rest = lambda e: sp.simplify(e.subs({XX: A_, YY: B_}).doit())  # noqa: E731
check("標準8(1) Ω² = g/a なら、X、Y が一定の動きが、どこでも方程式を満たす（ż² の項も入れて）", rest(lagr(Lb, XX, t)) == 0 and rest(lagr(Lb, YY, t)) == 0)
check("標準8(1) Ω² ≠ g/a なら、軸の上でないと満たさない", sp.simplify(rest(lagr(Lans, XX, t)) + m * (Om**2 - g / a) * A_) == 0)
s_ = sp.symbols("s", positive=True)
check("標準8(2) 垂直抗力の水平の成分 mg tanα = (mg/a)s、mΩ²s と等しいのは Ω² = g/a", zero(sp.diff(s_**2 / (2 * a), s_) - s_ / a) and sp.solve(sp.Eq(m * g * s_ / a, m * Om**2 * s_), Om) == [sp.sqrt(g / a)])
Lf = m / 2 * (Xd**2 + Yd**2) + m * Om * (XX * Yd - YY * Xd)
check("標準8(3) Ẍ = 2ΩẎ、Ÿ = −2ΩẊ", zero(lagr(Lf, XX, t) - m * (sp.diff(XX, t, 2) - 2 * Om * Yd)) and zero(lagr(Lf, YY, t) - m * (sp.diff(YY, t, 2) + 2 * Om * Xd)))


# 数値：ż² の項も入れた正確な運動（慣性系で皿の上をすべる）を追い、皿の座標に直す。a = 2.45、g = 9.8、Ω = 2
def bowl(tt, y, aa=2.45):
    q, r, dq, dr = y
    # 慣性系：(1 + x²/a²)ẍ + (xy/a²)ÿ = −x(ẋ²+ẏ²)/a² − gx/a など
    M = np.array([[1 + q * q / aa**2, q * r / aa**2], [q * r / aa**2, 1 + r * r / aa**2]])
    rhs = -np.array([q, r]) * ((dq**2 + dr**2) / aa**2 + G / aa)
    d_ = np.linalg.solve(M, rhs)
    return np.array([dq, dr, d_[0], d_[1]])


def to_dish(tr, dt):
    tv = np.arange(len(tr)) * dt
    cs, sn = np.cos(2 * tv), np.sin(2 * tv)
    return tr[:, 0] * cs + tr[:, 1] * sn, -tr[:, 0] * sn + tr[:, 1] * cs


# 皿の (0.03, 0) から、皿に対して +X 向きに 0.20 m/s：慣性系の速度は (0.20, Ω·0.03)
n8 = 8000
tr8 = rk4(bowl, [0.03, 0.0, 0.20, 2 * 0.03], math.pi / 2, n8)
Xn, Yn = to_dish(tr8, math.pi / 2 / n8)
rr = np.hypot(Xn - 0.03, Yn + 0.05)
check("標準8(3) 正確な運動を追っても、皿の上で半径 5.0 cm の円を 1.57 s で1周（時計回り、中心は進む向きの右）", np.all(np.abs(rr - 0.05) < 2e-4) and abs(Xn[-1] - 0.03) < 3e-4 and abs(Yn[-1]) < 3e-4 and Yn[n8 // 4] < -0.04)
check("標準8(3) Ω = 2.0 rad/s、半径 0.050 m、周期 1.6 s、皿の1回転 3.1 s", close(math.sqrt(G / 2.45), 2.0) and close(0.20 / 4, 0.050) and shown(math.pi / 2, "1.6") and shown(math.pi, "3.1"))
x0_ = sp.symbols("x_0", positive=True)
Xr, Yr = x0_ * sp.cos(Om * t) ** 2, -x0_ * sp.cos(Om * t) * sp.sin(Om * t)
check("標準8(4) X = x₀/2 + (x₀/2)cos2Ωt、Y = −(x₀/2)sin2Ωt、中心 (x₀/2, 0)・半径 x₀/2 の円", zero(Xr - x0_ / 2 * (1 + sp.cos(2 * Om * t))) and zero(Yr + x0_ / 2 * sp.sin(2 * Om * t)) and sp.simplify((Xr - x0_ / 2) ** 2 + Yr**2 - x0_**2 / 4) == 0)
check("標準8(4) (3) の方程式も満たす", zero(sp.diff(Xr, t, 2) - 2 * Om * sp.diff(Yr, t)) and zero(sp.diff(Yr, t, 2) + 2 * Om * sp.diff(Xr, t)))
pos = [(round(math.cos(q) ** 2, 9), round(-math.cos(q) * math.sin(q), 9) + 0.0) for q in (math.radians(k_) for k_ in (0, 45, 90, 135, 180))]
check("標準8 図2 皿の上の5つの位置 (1,0), (½,−½), (0,0), (½,½), (1,0)（x₀ 単位）", all(close(p_[0], q[0], abs_=1e-8) and close(p_[1], q[1], abs_=1e-8) for p_, q in zip(pos, ((1, 0), (0.5, -0.5), (0, 0), (0.5, 0.5), (1, 0)))))
tr9 = rk4(bowl, [0.10, 0.0, 0.0, 0.0], math.pi / 2, n8)
Xm, Ym = to_dish(tr9, math.pi / 2 / n8)
check("標準8(4) 正確な運動（x₀ = 10 cm で静かにはなす）も、皿の上で中心 (5 cm, 0)・半径 5 cm の円", np.all(np.abs(np.hypot(Xm - 0.05, Ym) - 0.05) < 2e-4))
check("標準8 確かめ V = Ωx₀ なら V/(2Ω) = x₀/2、はじめの速度は Y の負の向き", zero(Om * x0_ / (2 * Om) - x0_ / 2) and zero(sp.diff(Yr, t).subs(t, 0) + Om * x0_) and sp.diff(Xr, t).subs(t, 0) == 0)
check("標準8 誤り2 2を落とすと半径 10 cm、周期 3.1 s。(4) では半径 x₀ で中心 O のまわりの円", close(0.20 / 2.0, 0.10) and shown(2 * math.pi / 2, "3.1"))
check("標準8 もう一歩 水面 Ω²s²/(2g) は a = g/Ω² の皿", zero(Om**2 * s_**2 / (2 * g) - (s_**2 / (2 * a)).subs(a, g / Om**2)))

print("すべて OK" if ok_all else "NG あり")
sys.exit(0 if ok_all else 1)
