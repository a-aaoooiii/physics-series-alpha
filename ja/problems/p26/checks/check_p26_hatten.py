#!/usr/bin/env python3
"""問題集 第26巻「偏微分方程式Ⅰ」発展1〜5・総合1〜2 の検算（丙）。
問題文の数値・小問の答え・解説の要になる途中の結果・確かめ・「よくある誤り」の値・もう一歩を、
解説の式をなぞらず、できるだけ別の道（差分での追跡、直接の数値積分、点ごとの当てはめ、記号計算）で確かめる。
≈ の値は、丸める前の値を四捨五入して、書いた値と一致するかで比べる。
使い方: python3 -B ja/problems/p26/checks/check_p26_hatten.py   （各行が OK なら合格）"""
import math
import sys

import numpy as np
import sympy as sp
from numpy.polynomial.legendre import leggauss, legval

ok_all = True
pi = math.pi


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(a, b, rel=1e-6, abs_=1e-10):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def rd(val, txt):
    """val を、文字列 txt と同じ有効数字に四捨五入すると txt になるか（"4.8"、"2.2e3"、"0.0029"）。"""
    mant = txt.lower().split("e")[0].replace("-", "")
    digits = len(mant.replace(".", "").lstrip("0"))
    return math.isclose(float(f"{float(val):.{digits - 1}e}"), float(txt), rel_tol=1e-9)


def zero(ex):
    return sp.simplify(sp.expand(ex)) == 0


GX, GW = leggauss(400)


def quad(f, a, b):
    """[a, b] のガウス求積（f は配列を受ける）。"""
    x = 0.5 * (b - a) * GX + 0.5 * (a + b)
    return 0.5 * (b - a) * float(np.sum(GW * f(x)))


def P(l, x):
    c = np.zeros(l + 1)
    c[l] = 1
    return legval(x, c)


def G(x, t, D=1.0):
    return np.exp(-np.asarray(x) ** 2 / (4 * D * t)) / np.sqrt(4 * pi * D * t)


X, T = sp.symbols("X T", real=True)
r, a, b, th = sp.symbols("r a b theta", positive=True)
c = sp.symbols("c", real=True)  # cosθ

# ══ 発展1　急に熱した板が落ち着くまで ═════════════════════════
xs, ys, As, U0, D, t = sp.symbols("x y a U0 D t", positive=True)
us = U0 / 2 * (ys / As + sp.cos(sp.pi * xs / As) * sp.sinh(sp.pi * ys / As) / sp.sinh(sp.pi))
check("発展1 (1) u_s はラプラス方程式を満たし、下で0、上で U0cos²(πx/2a)、左右で傾き0",
      zero(sp.diff(us, xs, 2) + sp.diff(us, ys, 2)) and us.subs(ys, 0) == 0
      and sp.simplify(us.subs(ys, As) - U0 * sp.cos(sp.pi * xs / (2 * As)) ** 2) == 0
      and sp.diff(us, xs).subs(xs, 0) == 0 and sp.simplify(sp.diff(us, xs).subs(xs, As)) == 0)
n_, m_ = sp.symbols("n m", integer=True, positive=True)
tauS = As**2 / (sp.pi**2 * D)
mode = sp.cos(n_ * sp.pi * xs / As) * sp.sin(m_ * sp.pi * ys / As) * sp.exp(-(n_**2 + m_**2) * t / tauS)
check("発展1 (2) cos(nπx/a) sin(mπy/a) e^{-(n²+m²)t/τ} は2次元の拡散方程式を満たす",
      zero(sp.diff(mode, t) - D * (sp.diff(mode, xs, 2) + sp.diff(mode, ys, 2))))
check("発展1 (2) y/a の sin 係数 (2/π)(−1)^{m+1}/m（数値積分）",
      all(near(2 * quad(lambda q: q * np.sin(m * pi * q), 0, 1), 2 / pi * (-1) ** (m + 1) / m, 1e-9) for m in (1, 2, 3, 8)))
check("発展1 (2) I = ∫sinh πη sin mπη dη = (sinh π/π)(−1)^{m+1}m/(1+m²)、sinh の比の係数 (2/π)(−1)^{m+1}m/(1+m²)",
      all(near(quad(lambda q: np.sinh(pi * q) * np.sin(m * pi * q), 0, 1), math.sinh(pi) / pi * (-1) ** (m + 1) * m / (1 + m * m), 1e-9) for m in (1, 2, 3, 8)))


def plate(xv, yv, sv, N=400):  # a = U0 = 1、sv = t/τ
    u = yv / 2 + 0.5 * math.cos(pi * xv) * math.sinh(pi * yv) / math.sinh(pi)
    for m in range(1, N):
        sg = (-1) ** (m + 1) * math.sin(m * pi * yv) / pi
        u -= sg * (math.exp(-m * m * sv) / m + m / (1 + m * m) * math.cos(pi * xv) * math.exp(-(1 + m * m) * sv))
    return u


def plate_fd(tend, N=40):  # 差分で時間を追う（左右は断熱、上は cos²、下は0）
    h = 1 / N
    xg = np.linspace(0, 1, N + 1)
    u = np.zeros((N + 1, N + 1))
    top = np.cos(pi * xg / 2) ** 2
    u[:, -1] = top
    st = int(math.ceil(tend / (0.2 * h * h)))
    dt = tend / st
    for _ in range(st):
        ue = np.vstack([u[1:2], u, u[-2:-1]])
        lap = ue[2:, 1:-1] + ue[:-2, 1:-1] + u[:, 2:] + u[:, :-2] - 4 * u[:, 1:-1]
        u[:, 1:-1] += dt / h**2 * lap
        u[:, 0], u[:, -1] = 0, top
    return u


for sv in (0.3, 1.0):
    fd = plate_fd(sv / pi**2)
    check(f"発展1 (2) 級数の解と、差分での追跡が t = {sv}τ の5点で一致",
          all(abs(fd[int(40 * p), int(40 * q)] - plate(p, q, sv)) < 2e-3 for p, q in ((0, 0.5), (0.5, 0.5), (1, 0.5), (0.25, 0.75), (0.75, 0.25))))
mean = lambda sv: (plate(0, 0.5, sv) + plate(1, 0.5, sv)) / 2
diff = lambda sv: plate(0, 0.5, sv) - plate(1, 0.5, sv)
Dinf = 1 / (2 * math.cosh(pi / 2))
check("発展1 (3) 平均 = 1/4 − (1/π)(e^{-s} − e^{-9s}/3 + …)、差 = 1/(2cosh(π/2)) − (1/π)(e^{-2s} − (3/5)e^{-10s} + …)",
      near(mean(1.2), 0.25 - (math.exp(-1.2) - math.exp(-10.8) / 3) / pi, 1e-9) and near(diff(1.2), Dinf - (math.exp(-2.4) - 0.6 * math.exp(-12)) / pi, 1e-9))
check("発展1 (3) sinh(π/2)/sinh π = 1/(2cosh(π/2))、cosh(π/2) ≈ 2.51（(4.81 + 1/4.81)/2 からも）、差の最後の値 0.199U0",
      near(math.sinh(pi / 2) / math.sinh(pi), Dinf, 1e-12) and rd(math.cosh(pi / 2), "2.51") and rd((4.81 + 1 / 4.81) / 2, "2.51") and rd(Dinf, "0.199"))


def bis(f, lo, hi):  # f(lo) < 0 < f(hi)
    for _ in range(80):
        mid = (lo + hi) / 2
        lo, hi = (mid, hi) if f(mid) < 0 else (lo, mid)
    return (lo + hi) / 2


sm, sd = bis(lambda s: mean(s) - 0.99 * 0.25, 1, 9), bis(lambda s: diff(s) - 0.99 * Dinf, 1, 9)
check("発展1 (3) 全部の項を入れた級数で 99% になるのは、平均 4.8τ、差 2.5τ（二分法）", rd(sm, "4.8") and rd(sd, "2.5"))
check("発展1 (3) 1項だけの見積もり：400/π ≈ 127、100/(0.199π) ≈ 160、ln 127 ≈ 4.84、ln 160 ≈ 5.08、5.08/2 = 2.54",
      rd(400 / pi, "127") and rd(100 / (0.199 * pi), "160") and rd(math.log(127), "4.84") and rd(math.log(160), "5.08") and near(5.08 / 2, 2.54))
tau_fe = 0.30**2 / (pi**2 * 2.0e-5)
check("発展1 (3) 鉄の板：τ ≈ 456 s、4.84τ ≈ 2.2e3 s（約37分）、2.54τ ≈ 1.2e3 s（約19分）",
      rd(tau_fe, "456") and rd(0.09 / (9.87 * 2e-5), "456") and rd(4.84 * tau_fe, "2.2e3") and rd(2.54 * tau_fe, "1.2e3") and round(sm * tau_fe / 60) == 37 and round(sd * tau_fe / 60) == 19)
check("発展1 確かめ：t → 0 で平均 1/4 − (1/π)(1 − 1/3 + 1/5 − …) = 0、板の中の値も0", near(0.25 - math.atan(1) / pi, 0) and abs(plate(0.3, 0.4, 0.0, 200000)) < 1e-3)
check("発展1 誤り1 定数の部分を忘れると、上の辺の右端は −U0/2", near(0.5 * math.cos(pi), -0.5))
check("発展1 誤り2 x の向きにも sin を使うと、左の辺でいつも0、上の辺の左端は U0", math.sin(0) == 0 and near(math.cos(0) ** 2, 1))
check("発展1 誤り3 差の速さを m² とすると 99% の時刻は τ ln 160 ≈ 5.1τ で、平均より遅い", rd(math.log(100 / (pi * Dinf)), "5.1") and math.log(100 / (pi * Dinf)) > sm)
check("発展1 もう一歩：上の辺が cos(nπx/a) なら、いちばん遅い項は m = 1 の 1 + n²", all(min(n * n + m * m for m in range(1, 9)) == 1 + n * n for n in (1, 2, 3)))

# ══ 発展2　輪に置いた1点の熱 ════════════════════════════════
wave = lambda xv, Dt: 1 + 2 * sum(math.exp(-((2 * pi * m) ** 2) * Dt) * math.cos(2 * pi * m * xv) for m in range(1, 200))
kern = lambda xv, Dt: sum(float(G(xv + j, Dt)) for j in range(-200, 201))
check("発展2 (1) 波の和と熱核の和が一致（L = A0 = 1、3つの時刻・4つの場所）",
      all(near(wave(p, q), kern(p, q), 1e-9) for p in (0, 0.2, 0.37, 0.5) for q in (0.005, 1 / (4 * pi), 0.3)))
check("発展2 (1) 巻きつけた和の複素フーリエ係数（1周の数値積分）は e^{-(2πm)²Dt}",
      all(near(quad(lambda q: sum(G(q + j, 0.02) for j in range(-12, 13)) * np.cos(2 * pi * m * q), -0.5, 0.5), math.exp(-((2 * pi * m) ** 2) * 0.02), 1e-8) for m in (0, 1, 2, 3)))


def ring_fd(tend, N=200):  # 輪の差分：1つの格子点に面積1の熱を置く
    h = 1 / N
    u = np.zeros(N)
    u[0] = 1 / h
    st = int(math.ceil(tend / (0.25 * h * h)))
    dt = tend / st
    for _ in range(st):
        u = u + dt / h**2 * (np.roll(u, 1) + np.roll(u, -1) - 2 * u)
    return u


rf = ring_fd(0.04)
check("発展2 (1) 輪を差分で追った温度とも一致（Dt/L² = 0.04 の3点）", all(near(rf[int(200 * p)], wave(p, 0.04), 2e-3) for p in (0, 0.25, 0.5)))
SP = lambda q: sum(math.exp(-pi * j * j * q) for j in range(-60, 61))
check("発展2 (2) p = 4πDt/L² で (a) は S(p)、(b) は S(1/p)/√p、したがって S(1/p) = √p S(p)",
      all(near(wave(0, q / (4 * pi)), SP(q), 1e-12) and near(kern(0, q / (4 * pi)), SP(1 / q) / math.sqrt(q), 1e-12) and near(SP(1 / q), math.sqrt(q) * SP(q), 1e-12) for q in (0.3, 1.0, 2.5)))
three = lambda q: 1 + 2 * math.exp(-pi * q)
worst = max(abs((three(q) if q >= 1 else three(1 / q) / math.sqrt(q)) / SP(q) - 1) for q in np.linspace(0.05, 5, 991))
check("発展2 (2) t* を境に使い分けると、3項の和の誤差の割合はいつも 2e^{-4π} ≈ 7e-6 以下で、1e-5 より小さい",
      worst <= 2 * math.exp(-4 * pi) * (1 + 1e-6) and rd(2 * math.exp(-4 * pi), "7e-6") and rd(2 * 0.0432**4, "7e-6") and rd(math.exp(-pi), "0.0432"))
check("発展2 (2) 逆に使うと足りない：p = 0.5 で (a) の3項、p = 2 で (b) の3項の誤差は 1e-5 をこえる",
      abs(three(0.5) / SP(0.5) - 1) > 1e-5 and abs(three(1 / 2) / math.sqrt(2) / SP(2) - 1) > 1e-5)
check("発展2 (2) 切りかえる時刻が t* から 2% ずれても、差の割合は 1e-5 より小さい",
      all(abs(three(q) / SP(q) - 1) < 1e-5 for q in (0.98, 1.02)) and all(abs(three(1 / q) / math.sqrt(q) / SP(q) - 1) < 1e-5 for q in (0.98, 1.02)))
check("発展2 (2) t* での幅 √(2Dt*) = L/√(2π) ≈ 0.40L", rd(1 / math.sqrt(2 * pi), "0.40"))
check("発展2 (3) L²/D = 4500 s、t* = 4500/(4π) ≈ 360 s", near(0.09 / 2e-5, 4500) and rd(4500 / (4 * pi), "3.6e2"))
t1 = bis(lambda q: kern(0, q) / float(G(0, q)) - 1.01, 0.01, 0.2)
t2 = bis(lambda q: 0.01 - (wave(0, q) - wave(0.5, q)), 0.08, 0.5)
check("発展2 (3) 1つ目：近似なしで 0.047L²/D、約 210 s（1/(4 ln 200) と一致）", rd(t1, "0.047") and near(t1, 1 / (4 * math.log(200)), 1e-6) and rd(t1 * 4500, "2.1e2") and rd(4500 / (4 * 5.30), "2.1e2") and rd(math.log(200), "5.30"))
check("発展2 (3) 2つ目：近似なしで 0.152L²/D、約 680 s（ln 400/(4π²) と一致）", rd(t2, "0.152") and near(t2, math.log(400) / (4 * pi**2), 1e-6) and rd(t2 * 4500, "6.8e2") and rd(5.99 / (4 * 9.87) * 4500, "6.8e2") and rd(math.log(400), "5.99"))
check("発展2 (3) 1つ目 < t* < 2つ目。3分半ほど・11分ほど", t1 < 1 / (4 * pi) < t2 and near(t1 * 4500 / 60, 3.5, 0.03) and round(t2 * 4500 / 60) == 11)
xx = np.linspace(-0.5, 0.5, 201)
wv = [wave(p, t2) for p in xx]
check("発展2 (3) そのとき最高は x = 0、最低は x = L/2", np.argmax(wv) == 100 and np.argmin(wv) in (0, 200))
check("発展2 確かめ：t* で x = 0 は 1.086 倍、x = L/2 は 0.914 倍、2e^{-π/4} ≈ 0.912、2e^{-9π/4} ≈ 0.002",
      rd(wave(0, 1 / (4 * pi)), "1.086") and rd(wave(0.5, 1 / (4 * pi)), "0.914") and rd(2 * math.exp(-pi / 4), "0.912") and rd(math.exp(-pi / 4), "0.456") and rd(2 * math.exp(-9 * pi / 4), "0.002")
      and near(2 * sum(math.exp(-pi * (j + 0.5) ** 2) for j in range(6)), wave(0.5, 1 / (4 * pi)), 1e-12))
check("発展2 誤り2 m と −m を忘れると t* で 1.043 倍（正しくは 1.086 倍）", rd(1 + sum(math.exp(-pi * m * m) for m in range(1, 9)), "1.043"))
check("発展2 誤り3 680 s に n = 0 だけなら、平均の 0.73 倍で、平均より低い", rd(float(G(0, 680 / 4500)), "0.73"))

# ══ 発展3　中の値は、まわりの値の重みつき平均 ═══════════════════
K1 = lambda tv, ps: (1 - tv**2) / (1 - 2 * tv * np.cos(ps) + tv**2)
K2 = lambda tv, xv: (1 - tv**2) / (1 - 2 * xv * tv + tv**2) ** 1.5
check("発展3 (1) 1 + 2Σt^m cos mψ = K1（3組）", all(near(1 + 2 * sum(tv**m * math.cos(m * ps) for m in range(1, 400)), K1(tv, ps)) for tv, ps in ((0.6, 1.1), (0.5, 0), (0.8, 2.5))))
f3 = lambda ps: np.exp(np.cos(ps)) + 0.3 * np.sin(2 * ps)  # 見本の縁の値
am = lambda m: quad(lambda q: f3(q) * np.cos(m * q), 0, 2 * pi) / pi
bm = lambda m: quad(lambda q: f3(q) * np.sin(m * q), 0, 2 * pi) / pi
ser = am(0) / 2 + sum(0.6**m * (am(m) * math.cos(m * 0.9) + bm(m) * math.sin(m * 0.9)) for m in range(1, 60))
check("発展3 (1) 見本の縁の値で、級数の解と、重み K1 の1回の積分が一致", near(quad(lambda q: K1(0.6, 0.9 - q) * f3(q), 0, 2 * pi) / (2 * pi), ser, 1e-9))
check("発展3 (2) Σ(2l+1)t^l P_l(x) = K2（3組）", all(near(sum((2 * l + 1) * tv**l * P(l, xv) for l in range(200)), K2(tv, xv), 1e-8) for tv, xv in ((0.6, 0.3), (0.5, 1.0), (0.7, -0.8))))
gS = (1 - 2 * X * T + T**2) ** sp.Rational(-1, 2)
check("発展3 (2) ∂g/∂t = (x − t)/(…)^{3/2}、g + 2t∂g/∂t = (1 − t²)/(…)^{3/2}",
      sp.simplify(sp.diff(gS, T) - (X - T) * gS**3) == 0 and sp.simplify(gS + 2 * T * sp.diff(gS, T) - (1 - T**2) * gS**3) == 0)
Vs = lambda x: np.exp(x) + x**3
cl = lambda l: (2 * l + 1) / 2 * quad(lambda x: Vs(x) * P(l, x), -1, 1)
check("発展3 (2) 見本の球面の値で、Σc_l t^l と、重み K2 の1回の積分が一致", near(0.5 * quad(lambda x: K2(0.6, x) * Vs(x), -1, 1), sum(cl(l) * 0.6**l for l in range(40)), 1e-9))
check("発展3 (3) 重みは正で、平均は1（t = 0.3、0.6、0.9）",
      all(near(quad(lambda q: K1(tv, q), 0, 2 * pi) / (2 * pi), 1, 1e-8) and near(0.5 * quad(lambda x: K2(tv, x), -1, 1), 1, 1e-8) and K1(tv, pi) > 0 and K2(tv, -1.0) > 0 for tv in (0.3, 0.6, 0.9)))
check("発展3 (3) t = 1/2：K1 は 3 と 1/3（比 9）、K2 は 6 と 2/9（比 27）",
      near(K1(0.5, 0), 3) and near(K1(0.5, pi), 1 / 3) and near(K2(0.5, 1.0), 6) and near(K2(0.5, -1.0), 2 / 9) and near(K1(0.5, 0) / K1(0.5, pi), 9) and near(K2(0.5, 1.0) / K2(0.5, -1.0), 27))
F = lambda tv: (1 - (1 - tv**2) / math.sqrt(1 + tv**2)) / tv
check("発展3 (3) 半球 ±V0 の閉じた式が、重みの直接の数値積分と一致（t = 0.2、0.5、0.9）",
      all(near(0.5 * (quad(lambda x: K2(tv, x), 0, 1) - quad(lambda x: K2(tv, x), -1, 0)), F(tv), 1e-8) for tv in (0.2, 0.5, 0.9)))
Fs = (1 - (1 - T**2) / sp.sqrt(1 + T**2)) / T
check("発展3 (3) 展開 (3/2)t − (7/8)t³、t = 3/4 で (13/15)V0 ≈ 0.867V0、t → 1 で V0",
      zero(sp.series(Fs, T, 0, 5).removeO() - (sp.Rational(3, 2) * T - sp.Rational(7, 8) * T**3)) and near(F(0.75), 13 / 15, 1e-12) and rd(13 / 15, "0.867") and near(F(1.0), 1))
check("発展3 確かめ：1 + 2(1/2 + 1/4 + …) = 3、1 + 3/2 + 5/4 + 7/8 + … = 6", near(1 + 2 * sum(0.5**m for m in range(1, 60)), 3) and near(sum((2 * l + 1) * 0.5**l for l in range(80)), 6))
check("発展3 誤り1 a0/2 を a0 とすると、一定の縁の値で中心が2倍", near(2 * 1.0, 2))
gw = lambda tv, x: 1 / np.sqrt(1 - 2 * x * tv + tv**2)
hemg = lambda tv: 0.5 * (quad(lambda x: gw(tv, x), 0, 1) - quad(lambda x: gw(tv, x), -1, 0))
check("発展3 誤り2 g を重みにしても、一定の縁では1（気づけない）。半球では (√(1+t²) − 1)/t、t → 1 で 0.41V0",
      near(0.5 * quad(lambda x: gw(0.6, x), -1, 1), 1, 1e-8) and near(hemg(0.6), (math.sqrt(1.36) - 1) / 0.6, 1e-8) and rd(math.sqrt(2) - 1, "0.41"))

# ══ 発展4　中心がわずかにずれた球形のコンデンサー ════════════════
V0, dl, e0 = sp.symbols("V0 delta epsilon0", positive=True)
phi0 = V0 * a * (b - r) / (r * (b - a))
k4 = V0 * a * b * dl / ((b - a) * (b**3 - a**3))
phi1 = k4 * (r - a**3 / r**2) * c
rs = dl * c + sp.sqrt(b**2 - dl**2 * (1 - c**2))
check("発展4 (1) 殻の球面は、1次まで r = b + δcosθ（余弦定理の正確な解の展開）",
      zero(sp.series(rs, dl, 0, 2).removeO() - b - dl * c) and zero(rs**2 - 2 * rs * dl * c + dl**2 - b**2))
check("発展4 (1) φ1(b) = −φ0'(b)δcosθ = V0aδcosθ/(b(b−a))", zero(sp.simplify(-sp.diff(phi0, r).subs(r, b) * dl - V0 * a * dl / (b * (b - a)))) and zero(sp.simplify(phi1.subs(r, b) - V0 * a * dl * c / (b * (b - a)))))
res = sp.series((phi0 + phi1).subs(r, rs), dl, 0, 2).removeO()
check("発展4 (1) 答えの φ は r = a で V0、ずれた球面の上で1次まで0、ラプラス方程式も満たす",
      zero(sp.simplify((phi0 + phi1).subs(r, a) - V0)) and sp.simplify(res) == 0
      and sp.simplify(sp.diff(r**2 * sp.diff(phi0 + phi1, r), r) + sp.diff((1 - c**2) * sp.diff(phi0 + phi1, c), c)) == 0)
sig0 = sp.simplify(-e0 * sp.diff(phi0, r).subs(r, a))
sig1 = sp.simplify(-e0 * sp.diff(phi1, r).subs(r, a) / c)
check("発展4 (2) σ = ε0V0b/(a(b−a)) − 3ε0k cosθ", sp.simplify(sig0 - e0 * V0 * b / (a * (b - a))) == 0 and sp.simplify(sig1 + 3 * e0 * k4) == 0)
Fz = 2 * sp.pi * a**2 / (2 * e0) * sp.integrate(sp.expand((sig0 + sig1 * c) ** 2 * c), (c, -1, 1))
Fg = -4 * sp.pi * e0 * V0**2 * a**2 * b**2 * dl / ((b - a) ** 2 * (b**3 - a**3))
check("発展4 (2) F_z = −4πa²σ0k = −4πε0V0²a²b²δ/((b−a)²(b³−a³))", sp.simplify(Fz - Fg) == 0 and sp.simplify(-4 * sp.pi * a**2 * sig0 * k4 - Fg) == 0)
check("発展4 (3) 1次では全電荷が変わらない（cosθ の項の積分が0）", sp.integrate(sig1 * c, (c, -1, 1)) == 0)
C0 = 4 * sp.pi * e0 * a * b / (b - a)
dC = sp.integrate(-2 * Fg / V0**2, (dl, 0, dl))
check("発展4 (3) C − C0 = 4πε0a²b²δ²/((b−a)²(b³−a³))、割合は abδ²/((b−a)(b³−a³))、b = 2a で (2/7)(δ/a)²",
      sp.simplify(dC - 4 * sp.pi * e0 * a**2 * b**2 * dl**2 / ((b - a) ** 2 * (b**3 - a**3))) == 0
      and sp.simplify(dC / C0 - a * b * dl**2 / ((b - a) * (b**3 - a**3))) == 0 and sp.simplify((dC / C0).subs(b, 2 * a) - sp.Rational(2, 7) * dl**2 / a**2) == 0)


def ecc(dv, av=1.0, bv=2.0, N=24):  # 近似なし：点ごとに条件を当てはめて、全電荷（÷4πε0）と、導体球が受ける力（÷4πε0）を求める
    xg, _ = leggauss(200)
    rv = dv * xg + np.sqrt(bv**2 - dv**2 * (1 - xg**2))
    M = np.zeros((400, 2 * N))
    for j in range(N):
        pj = P(j, xg)
        M[:200, j], M[:200, N + j] = pj * (av / bv) ** j, pj
        M[200:, j], M[200:, N + j] = (rv / bv) ** j * pj, pj / rv ** (j + 1)
    sol, *_ = np.linalg.lstsq(M, np.concatenate([np.ones(200), np.zeros(200)]), rcond=None)
    A, B = sol[:N] / bv ** np.arange(N), sol[N:]
    Er = lambda xv: sum((-j * A[j] * av ** (j - 1) + (j + 1) * B[j] / av ** (j + 2)) * P(j, xv) for j in range(N))
    Fn = 2 * pi * av**2 / 2 * quad(lambda xv: Er(xv) ** 2 * xv, -1, 1) / (4 * pi)
    return B[0], Fn


c0n, f0n = ecc(0.0)
c1n, f1n = ecc(0.10)
c2n, f2n = ecc(0.02)
check("発展4 （別の道）近似なしの数値解：b = 2a、δ = 0.10a で静電容量は 0.29% 増える", near(c0n, 2.0, 1e-8) and rd((c1n - c0n) / c0n * 100, "0.29") and rd(2 / 7 * 0.01, "0.0029") and near((c2n - c0n) / c0n / 0.0004, 2 / 7, 2e-3))
check("発展4 （別の道）近似なしの力も −z の向きで、δ = 0.02a で答えの式と 0.2% 以内", abs(f0n) < 1e-9 and f1n < 0 and near(f2n, -(4 * 0.02) / 7, 2e-3))
d_ = sp.symbols("d", positive=True)
thin = 2 * sp.pi * a**2 * e0 * sp.integrate(sp.series(1 / (d_ + dl * c), dl, 0, 3).removeO() - 1 / d_, (c, -1, 1))
check("発展4 確かめ：すき間 d ≪ a では、平行板の集まりの増え方 4πε0a²δ²/(3d³) と一致",
      sp.simplify(thin - 4 * sp.pi * e0 * a**2 * dl**2 / (3 * d_**3)) == 0 and sp.simplify(sp.limit(dC.subs(b, a + d_) * d_**3, d_, 0) - 4 * sp.pi * e0 * a**2 * dl**2 / 3) == 0)
check("発展4 確かめ：一様な電場 −k に全電荷 4πa²σ0 をかけても同じ力", sp.simplify(4 * sp.pi * a**2 * sig0 * (-k4) - Fg) == 0)
check("発展4 確かめ：V0 = 1.0e4 V、b = 2a、δ = 0.10a で約 6.4e-4 N", rd(4 * pi * 8.854e-12 * 1e8 * 4 * 0.10 / 7, "6.4e-4"))
kw = V0 * a * dl / (b**2 * (b - a))
Fw = -4 * sp.pi * a**2 / 3 * sig0 * kw
check("発展4 誤り2 φ1 = kr cosθ だけにすると、b = 2a で力は 0.29 倍", rd((Fw / Fg).subs({b: 2 * a}).simplify(), "0.29"))
check("発展4 誤り3 1/(d−δ) + 1/(d+δ) > 2/d", 1 / 0.9 + 1 / 1.1 > 2)
check("発展4 もう一歩：導体球の上半分と下半分の電荷の差は −6πε0a²k",
      sp.simplify(2 * sp.pi * a**2 * (sp.integrate(sig1 * c, (c, 0, 1)) - sp.integrate(sig1 * c, (c, -1, 0))) + 6 * sp.pi * e0 * a**2 * k4) == 0)


# ══ 発展5　2つの帯電した輪で、一様な電場を作る ═══════════════════
def ring_pot(xv, zv, h):  # 半径1の輪、z = h に +Q、z = −h に −Q。Q/(4πε0) = 1。輪にそった直接の和
    p = np.linspace(0, 2 * pi, 2001)[:-1]
    d1 = np.sqrt((xv - np.cos(p)) ** 2 + np.sin(p) ** 2 + (zv - h) ** 2)
    d2 = np.sqrt((xv - np.cos(p)) ** 2 + np.sin(p) ** 2 + (zv + h) ** 2)
    return float(np.mean(1 / d1) - np.mean(1 / d2))


for hv in (math.sqrt(1.5), 1.0):
    Rv = math.sqrt(1 + hv * hv)
    ser5 = lambda rr, tt: 2 / Rv * sum((rr / Rv) ** l * P(l, hv / Rv) * P(l, math.cos(tt)) for l in range(1, 80, 2))
    check(f"発展5 (1) h = {hv:.3f}a：級数と、輪にそった直接の和が、軸の外の3点で一致", all(near(ring_pot(rr * math.sin(tt), rr * math.cos(tt), hv), ser5(rr, tt), 1e-8) for rr, tt in ((0.5, 0.9), (0.8, 2.2), (0.3, 1.4))))
hv = math.sqrt(1.5)
Rv = math.sqrt(2.5)
ca = hv / Rv
check("発展5 (2) cos²α = 3/5、h ≈ 1.22a、P3(cosα) = 0、√0.60 ≈ 0.775", near(ca**2, 0.6) and rd(hv, "1.22") and abs(P(3, ca)) < 1e-12 and rd(math.sqrt(0.6), "0.775"))
Ez = lambda zv, h: -(ring_pot(0, zv + 1e-4, h) - ring_pot(0, zv - 1e-4, h)) / 2e-4
check("発展5 (2) 原点の電場は −z の向きで、大きさ (4/5)√(3/5) ≈ 0.620（直接の和の数値微分）", near(Ez(0, hv), -0.8 * math.sqrt(0.6), 1e-6) and rd(-Ez(0, hv), "0.620") and rd(0.8 * 0.775, "0.620"))
hs = np.linspace(0.6, 2.2, 1601)
zl = np.array([0.15, 0.3])
flat = [max(abs(Ez(zq, h) / Ez(0, h) - 1) for zq in zl) for h in hs[::20]]
check("発展5 (2) |z| ≤ 0.3a の電場のずれは、h = 1.22a の近くでいちばん小さい（h を動かした直接の和）", abs(hs[::20][int(np.argmin(flat))] - 1.22) < 0.05)
f1x = lambda s: s / (1 + s * s) ** 1.5
dev = lambda zq, h: (f1x(h - zq) + f1x(h + zq)) / (2 * f1x(h)) - 1  # 軸の上の電場のずれの割合（近似なし）
check("発展5 (2) 原点の近くのずれは、h = 1.22a では z⁴（z を2倍にすると16倍）、h = a や 1.34a では z²（4倍）に比例",
      near(dev(0.04, hv) / dev(0.02, hv), 16, 2e-2) and all(near(dev(0.04, h) / dev(0.02, h), 4, 3e-2) for h in (1.0, 1.34)))
zg = np.linspace(0, 1.2, 12001)
rng1 = lambda h: float(zg[np.argmax(np.abs(dev(zg, h)) > 0.01)])  # ずれが 1% をこえる、いちばん近い z
best = max(np.linspace(1.0, 1.6, 601), key=rng1)
check("発展5 もう一歩：1% まで許すなら、範囲がいちばん広いのは h ≈ 1.34a で |z| ≤ 0.63a", rd(best, "1.34") and rd(rng1(best), "0.63") and rd(rng1(1.34), "0.63"))
check("発展5 (3) P5(cosα)/cosα = −0.54、5倍して −2.7", near(P(5, ca) / ca, -0.54) and near((63 * 0.36 - 70 * 0.6 + 15) / 8, -0.54))
z1 = Rv * (1 / 270) ** 0.25
check("発展5 (3) h = 1.22a：|z| ≤ 0.39a（270^{1/4} ≈ 4.05、√2.5 ≈ 1.58）、近似なしでも約1%",
      rd(z1, "0.39") and rd(270**0.25, "4.05") and rd(math.sqrt(2.5), "1.58") and rd(1.58 / 4.05, "0.39") and near(1 - Ez(z1, hv) / Ez(0, hv), 0.01, 7e-2))
c1 = math.sqrt(0.5)
z2 = math.sqrt(2) * math.sqrt(0.01 / 0.75)
check("発展5 (3) h = a：3P3/cosα = −3/4、|z| ≤ 0.16a（√0.75 ≈ 0.866）、近似なしでも約1%",
      near(3 * P(3, c1) / c1, -0.75) and rd(z2, "0.16") and rd(0.141 / 0.866, "0.16") and rd(math.sqrt(0.75), "0.866") and near(1 - Ez(z2, 1.0) / Ez(0, 1.0), 0.01, 7e-2))
check("発展5 (3) 範囲は約 2.4 倍", rd(z1 / z2, "2.4"))
check("発展5 確かめ：h が大きいと 2Q/(4πε0h²)、クーロンの法則で直接 2cosα/R²", near(-Ez(0, 40.0) * 1600 / 2, 1, 2e-3) and near(2 * ca / Rv**2, -Ez(0, hv), 1e-6))
hm = hs[int(np.argmax([-Ez(0, h) for h in hs]))]
cm, Rm = 1 / math.sqrt(3), math.sqrt(1.5)
check("発展5 誤り2 原点の電場が最大なのは h = a/√2、そこでは 1 − 2(z/R)²、1% 以内は 0.087a", near(hm, 1 / math.sqrt(2), 2e-3) and near(3 * P(3, cm) / cm, -2) and rd(Rm * math.sqrt(0.005), "0.087"))
z3 = Rv * (0.01 / 0.54) ** 0.25
check("発展5 誤り3 0.54(z/R)⁴ = 1% とおくと 0.58a で、電場は約5% ずれる", rd(z3, "0.58") and near(2.7 * (z3 / Rv) ** 4, 0.05))
Bz = lambda zv, h: (1 + (zv - h) ** 2) ** -1.5 + (1 + (zv + h) ** 2) ** -1.5
check("発展5 もう一歩：同じ向きの電流の輪では h = a/2 で z² の項が消える", abs((Bz(1e-2, 0.5) + Bz(-1e-2, 0.5) - 2 * Bz(0, 0.5)) / 1e-4) < 1e-2 < abs((Bz(1e-2, 0.6) + Bz(-1e-2, 0.6) - 2 * Bz(0, 0.6)) / 1e-4))

fz = lambda c2: P(3, 0.90) * P(5, c2) - P(5, 0.90) * P(3, c2)  # 2組の輪（原点から同じ距離、cosα = 0.90 と c2）
c2r = [q for q in np.linspace(0.05, 0.85, 8001)[:-1] if fz(q) * fz(q + 1e-4) <= 0]
check("発展5 もう一歩：2組の輪で l = 3 と 5 の項を同時に消し、l = 1 を残せる（cosα = 0.90 と組む角と電荷の比がある）",
      any(abs(P(3, 0.90) + (-P(3, 0.90) / P(3, q)) * P(3, q)) < 1e-12 and abs(P(5, 0.90) + (-P(3, 0.90) / P(3, q)) * P(5, q)) < 1e-2 and abs(0.90 + (-P(3, 0.90) / P(3, q)) * q) > 0.1 for q in c2r))

# ══ 総合1　岩の中の球形の殻を、上半分だけ温める ═════════════════
half = lambda xv, Dt: 2 / math.sqrt(pi) * quad(lambda q: np.exp(-q * q), xv / math.sqrt(4 * Dt), xv / math.sqrt(4 * Dt) + 12)


def slab_fd(tend, N=300, Lx=6.0):  # 端を1に保った、初め0の岩（長さ 6 で十分深い）
    h = Lx / N
    u = np.zeros(N + 1)
    u[0] = 1
    st = int(math.ceil(tend / (0.4 * h * h)))
    dt = tend / st
    for _ in range(st):
        u[1:-1] += dt / h**2 * (u[2:] - 2 * u[1:-1] + u[:-2])
    return u, h


uf, hf = slab_fd(0.3)
check("総合1 (2) 端を U0 に保った平らな岩の差分での追跡が、2U0/√π の積分と一致", all(near(uf[int(round(xv / hf))], half(xv, 0.3), 3e-3) for xv in (0.2, 0.5, 1.0)))
check("総合1 (2) 端はいつも U0（0.05、0.3、2.0）", all(near(half(0.0, q), 1, 1e-9) for q in (0.05, 0.3, 2.0)))
check("総合1 (2) 入る熱 κU0/√(πDt)（数値微分）", near(-(half(1e-5, 0.3) - half(0.0, 0.3)) / 1e-5, 1 / math.sqrt(pi * 0.3), 1e-3) and near(2 * float(G(0, 0.3)), 1 / math.sqrt(pi * 0.3)))
check("総合1 (2) 幅が a/10 になるのは 5.0e3 s（約1時間20分）", near(1 / (200 * 1e-6), 5000) and abs(5000 / 60 - 80) < 5)


wall, ball = 1 / math.sqrt(pi / 200), 2 * sum(math.exp(-((m * pi) ** 2) / 200) for m in range(1, 200))  # 全体を U0 にした殻から中へ入る熱（κU0/a が1）
check("総合1 (2) 5000 s では、平らな壁の式と球の殻の値の違いは1割あまり。500 s では 5% より小さい",
      0.10 < wall / ball - 1 < 0.15 and 1 / math.sqrt(pi / 2000) / (2 * sum(math.exp(-((m * pi) ** 2) / 2000) for m in range(1, 400))) - 1 < 0.05)


def sphere_fd(tend, Nr=40, Nx=24):  # 殻の中を (r, cosθ) の格子で追う（軸対称）。殻：上半分 1、下半分 0
    dr, dx = 1 / Nr, 2 / Nx
    rc = (np.arange(Nr) + 0.5) * dr
    xf = np.linspace(-1, 1, Nx + 1)
    xc = (xf[1:] + xf[:-1]) / 2
    u = np.zeros((Nr, Nx))
    bc = (xc > 0).astype(float)
    rfc = np.arange(Nr + 1) * dr
    vol = (rfc[1:] ** 3 - rfc[:-1] ** 3) / 3
    dt = 0.2 * min(dr * dr, (rc[0] * dx) ** 2 * 1.2)
    st = int(math.ceil(tend / dt))
    dt = tend / st
    for _ in range(st):
        fr = np.zeros((Nr + 1, Nx))
        fr[1:-1] = rfc[1:-1, None] ** 2 * (u[1:] - u[:-1]) / dr
        fr[-1] = (bc - u[-1]) / (dr / 2)
        ft = np.zeros((Nr, Nx + 1))
        ft[:, 1:-1] = (1 - xf[1:-1] ** 2) * (u[:, 1:] - u[:, :-1]) / dx
        u = u + dt * ((fr[1:] - fr[:-1]) / vol[:, None] + (ft[:, 1:] - ft[:, :-1]) / dx * (dr / vol)[:, None])
    return u, rc, xc


cen = lambda sv: 0.5 * (1 + 2 * sum((-1) ** m * math.exp(-m * m * sv) for m in range(1, 80)))
us_, rc, xc = sphere_fd(1.0 / pi**2)
check("総合1 (3) 殻の中を2次元の差分で追った中心の温度が、級数と一致（t = τ）", near(us_[0].mean(), cen(1.0), 1.5e-2))
wser = lambda rv, sv: 0.5 - sum((-1) ** (m + 1) / (m * pi) * math.sin(m * pi * rv) / rv * math.exp(-m * m * sv) for m in range(1, 60))
check("総合1 (3) 球面の上の平均も、棒の級数と一致（t = τ、r = 0.31a と 0.71a のあたり）", all(near(us_[i].mean(), wser(rc[i], 1.0), 1.5e-2) for i in (12, 28)))
check("総合1 (3) b_n = (−1)^{n+1}U0a/(nπ)（数値積分）", all(near(2 * quad(lambda q: q / 2 * np.sin(m * pi * q), 0, 1), (-1) ** (m + 1) / (m * pi), 1e-9) for m in (1, 2, 5)))
smp = sp.exp(sp.cos(th)) * (1 + sp.cos(th) ** 3)
check("総合1 (3) 角の部分の球面の平均は0（見本の関数）", abs(quad(sp.lambdify(th, sp.diff(sp.sin(th) * sp.diff(smp, th), th), "numpy"), 0, pi)) < 1e-9)
vS = sp.Function("v")(r)
check("総合1 (3) (rv)'' = (1/r)(r²v')'", sp.simplify(sp.diff(r * vS, r, 2) - sp.diff(r**2 * sp.diff(vS, r), r) / r) == 0)
tau_r = 1 / (pi**2 * 1e-6)
s90 = bis(lambda s: cen(s) - 0.45, 0.5, 9)
check("総合1 (4) τ ≈ 1.01e5 s、90% は（級数の全部の項で）3.00τ ≈ 3.0e5 s、約 3.5 日、5000 s の約60倍",
      rd(tau_r, "1.01e5") and rd(s90, "3.00") and rd(s90 * tau_r, "3.0e5") and rd(s90 * tau_r / 86400, "3.5") and rd(s90 * tau_r / 5000, "6e1") and rd(math.log(20), "3.00"))
check("総合1 (4) n = 2 の項 2e^{-12} ≈ 1e-5", rd(2 * math.exp(-4 * math.log(20)), "1e-5"))
Pl = lambda l: sp.legendre(l, X)
co = [sp.Rational(1, 2)] + [sp.Rational(2 * l + 1, 2) * sp.integrate(Pl(l), (X, 0, 1)) for l in range(1, 6)]
check("総合1 (5) 上半分 U0・下半分0 の展開 1/2, 3/4, 0, −7/16, 0, 11/32（直接の積分）", co == [sp.Rational(1, 2), sp.Rational(3, 4), 0, -sp.Rational(7, 16), 0, sp.Rational(11, 32)])
ax = lambda sg: 0.5 + sg * (0.75 / 2 - 7 / 16 / 8 + 11 / 32 / 32)
check("総合1 (6) z = a/2 で 0.831U0（0.0547、0.0107）、約 66 K、反対側は 0.169U0 で和が1。正確な値 0.829U0 と 0.3% 以内",
      rd(ax(1), "0.831") and rd(7 / 128, "0.0547") and rd(11 / 1024, "0.0107") and rd(80 * ax(1), "66") and rd(ax(-1), "0.169") and near(0.5 + 0.5 * F(0.5), ax(1), 4e-3))
check("総合1 (6) 中心の熱の流れ 3κU0/(4a) = 150 W/m²、中心の傾きは正確な式からも 3/4", near(3 * 2.5 * 80 / 4, 150) and near(0.5 * (F(1e-4) - 0) / 1e-4, 0.75, 1e-6))
uout = lambda rv, xv: 0.5 / rv + 0.5 * sum((2 * l + 1) * float(quad(lambda q: P(l, q), 0, 1)) * rv ** (-(l + 1)) * P(l, xv) for l in range(1, 30, 2))
flux = lambda rv: -2 * pi * rv**2 * quad(lambda q: (uout(rv + 1e-4, q) - uout(rv - 1e-4, q)) / 2e-4, -1, 1)
check("総合1 (7) 外へ出る熱は、r = 1.5a と 4a のどちらの球面でも 2πκaU0（数値積分）、約 1.3e3 W", near(flux(1.5), 2 * pi, 1e-6) and near(flux(4.0), 2 * pi, 1e-6) and rd(2 * pi * 2.5 * 80, "1.3e3"))
far = lambda rv, xv, z0: 0.5 / math.sqrt(rv**2 - 2 * rv * z0 * xv + z0**2)
check("総合1 (8) z0 = 3a/2 の1点の源と、1/r² の項まで同じ（r を2倍にすると差は約 1/8）",
      all(abs(uout(rv, 0.7) - far(rv, 0.7, 1.5)) < 1.2 / rv**3 for rv in (20, 40)) and near((uout(20, 0.7) - far(20, 0.7, 1.5)) / (uout(40, 0.7) - far(40, 0.7, 1.5)), 8, 0.1))
inS = [0.5 * (1 - F(q)) for q in (0.80, 0.90, 0.99)]  # z 軸の負の側の中（r = qa）。上の半球の閉じた式の符号をかえる
outS = [0.5 * q * (1 - F(q)) for q in (0.80, 0.90, 0.99)]  # 外（r = a/q）
check("総合1 (8) 下半分は熱を吸う：南極では、中からも外からも、殻に近づくほど温度が0へ下がる",
      near(0.5 * 0.6 * (1 - F(0.6)), uout(1 / 0.6, -1.0), 1e-5) and all(p[0] > p[1] > p[2] > 0 for p in (inS, outS)))
check("総合1 (8) 重み 2（z = a/2）と −1（z = −a/2）の平均の位置は 3a/2", near((2 * 0.5 + (-1) * (-0.5)) / (2 - 1), 1.5))
check("総合1 確かめ：(4) の時刻の幅 √(2Dt) ≈ 0.78 m", rd(math.sqrt(2 * 1e-6 * s90 * tau_r), "0.78") and rd(math.sqrt(0.61), "0.78"))
check("総合1 誤り1 棒の初めの温度を U0 とすると、つなぎ目は U0/2", near(quad(lambda q: G(0 - q, 0.3), -15, 0), 0.5, 1e-9))
check("総合1 誤り3 z0 = a/2 なら 1/r² の係数は U0a²/4 で、3/4 の3分の1", near(0.5 * 0.5, 0.25) and near(0.25 / 0.75, 1 / 3))

# ══ 総合2　回る惑星は、どれだけつぶれるか ═══════════════════════
GM, w, f, rho, bt, ep = sp.symbols("GM omega f rho beta ep", positive=True)
P2c = (3 * c**2 - 1) / 2
lap_c = lambda u: sp.simplify((sp.diff(r**2 * sp.diff(u, r), r) + sp.diff((1 - c**2) * sp.diff(u, c), c)) / r**2)
check("総合2 (1) −ω²s²/2 = −(ω²r²/3)(1 − P2)、∇²(r²P2) = 0、∇²(r²) = 6",
      sp.expand(-w**2 * r**2 * (1 - c**2) / 2 + w**2 * r**2 / 3 * (1 - P2c)) == 0 and lap_c(r**2 * P2c) == 0 and lap_c(r**2) == 6)
rsf = a * (1 - sp.Rational(2, 3) * f * P2c)
check("総合2 (2) 赤道 a(1 + f/3)、極 a(1 − 2f/3)、差 af。体積の f の1次の項は0",
      sp.simplify(rsf.subs(c, 0) - a * (1 + f / 3)) == 0 and sp.simplify(rsf.subs(c, 1) - a * (1 - 2 * f / 3)) == 0
      and sp.diff(sp.integrate(sp.expand(rsf**3), (c, -1, 1)), f).subs(f, 0) == 0)
Mu = 4 * sp.pi * a**3 * rho / 3
Q2 = 2 * sp.pi * rho / 5 * sp.integrate(sp.expand(rsf**5 * P2c), (c, -1, 1))
check("総合2 (3) （別の道）∫ρr²P2 dV を表面まで直接積分すると、1次で −(2/5)fMa²。面密度の式の係数 8π/15 とも一致",
      sp.simplify(sp.diff(Q2, f).subs(f, 0) + sp.Rational(2, 5) * Mu * a**2) == 0
      and sp.simplify(-4 * sp.pi * (-sp.Rational(2, 3) * f * rho * a) * a / 5 * a**3 - sp.Rational(2, 5) * f * Mu * a**2) == 0)


def surf_P2(betaexpr):  # 表面での W の P2 の係数（f、ω²、β の1次）
    Wg = -GM / r * (1 - betaexpr * (a / r) ** 2 * P2c) - w**2 * r**2 / 3 * (1 - P2c)
    ex = Wg.subs(r, rsf).subs({f: ep * f, w: sp.sqrt(ep) * w, bt: ep * bt}, simultaneous=True)
    lin = sp.diff(ex, ep).subs(ep, 0)
    return sp.simplify(sp.integrate(sp.expand(sp.simplify(lin) * P2c), (c, -1, 1)) * sp.Rational(5, 2))


qq = w**2 * a**3 / GM
check("総合2 (4) 一様なら f = (5/4)q", sp.simplify(sp.solve(surf_P2(sp.Rational(2, 5) * f), f)[0] - sp.Rational(5, 4) * qq) == 0)
ee_ = 0.02  # 離心率。一様な回転楕円体のつり合いの正確な式（ω²/(πGρ)）と比べる
Om = 2 * math.sqrt(1 - ee_**2) / ee_**3 * (3 - 2 * ee_**2) * math.asin(ee_) - 6 * (1 - ee_**2) / ee_**2
fex = 1 - math.sqrt(1 - ee_**2)
check("総合2 (4) （別の道）一様な回転楕円体の正確なつり合いの式から、小さい q で f/q → 5/4", near(fex / (0.75 * Om), 1.25, 1e-3))
check("総合2 (5) 中心に集まれば f = q/2", sp.simplify(sp.solve(surf_P2(sp.Integer(0)), f)[0] - qq / 2) == 0)
check("総合2 (6) f = (3/2)β + q/2", sp.simplify(sp.solve(surf_P2(bt), f)[0] - sp.Rational(3, 2) * bt - qq / 2) == 0)
qe = 7.29e-5**2 * 6.37e6**3 / 3.99e14
fe = 1.5 * 1.08e-3 + qe / 2
check("総合2 数値：q ≈ 3.44e-3、(4) 4.3e-3（約 1/230）、(5) 1.72e-3（約 1/581）、1/298 ≈ 3.36e-3 はそのあいだ",
      rd(qe, "3.44e-3") and rd(1.25 * qe, "4.3e-3") and rd(1 / (1.25 * qe), "2.3e2") and rd(qe / 2, "1.72e-3") and rd(2 / qe, "581") and rd(2 / 3.44e-3, "581") and rd(1 / 298, "3.36e-3") and qe / 2 < 1 / 298 < 1.25 * qe)
check("総合2 (6) f ≈ 3.34e-3 ≈ 1/299、af ≈ 2.1e4 m", rd(fe, "3.34e-3") and rd(1.62e-3 + 1.72e-3, "3.34e-3") and rd(1 / fe, "299") and rd(1 / 3.34e-3, "299") and rd(6.37e6 * fe, "2.1e4"))
Wf = -GM / r * (1 - bt * (a / r) ** 2 * P2c) - w**2 * r**2 / 3 * (1 - P2c)
gmag = sp.sqrt(sp.diff(Wf, r) ** 2 + (1 - c**2) * (sp.diff(Wf, c) / r) ** 2)  # 横の成分も入れた大きさ
gs = gmag.subs(r, rsf).subs(bt, sp.Rational(2, 3) * f - qq / 3).subs({f: ep * f, w: sp.sqrt(ep) * w}, simultaneous=True)
gl = sp.simplify(sp.diff(gs, ep).subs(ep, 0) / (GM / a**2))
check("総合2 (7) （別の道）横の成分も入れた大きさから、(g極 − g赤道)/g = (5/2)q − f、P2 の係数 (5/3)q − (2/3)f",
      sp.simplify(gl.subs(c, 1) - gl.subs(c, 0) - (sp.Rational(5, 2) * qq - f)) == 0 and sp.simplify(sp.integrate(sp.expand(gl * P2c), (c, -1, 1)) * sp.Rational(5, 2) - (sp.Rational(5, 3) * qq - sp.Rational(2, 3) * f)) == 0)
dg = 2.5 * qe - fe
check("総合2 (7) 数値：5.3e-3、×9.8 で 0.05 m/s²、9.83 − 9.78 = 0.05", rd(dg, "5.3e-3") and rd(2.5 * 3.44e-3 - 3.34e-3, "5.3e-3") and rd(9.8 * dg, "0.05") and near(9.83 - 9.78, 0.05))
check("総合2 誤り2 係数を 1/3 にすると −2/3 + 2/3 = 0 で f が決まらない", sp.simplify(sp.Rational(2, 5) * 5 / 3 - sp.Rational(2, 3)) == 0)
check("総合2 誤り3 遠心力だけなら 0.034 m/s²、0.05 の約3分の2", rd(9.8 * qe, "0.034") and near(9.8 * qe / 0.05, 2 / 3, 2e-2))
check("総合2 もう一歩：遠心力の分は約 0.65", rd(qe / dg, "0.65"))
check("総合2 もう一歩：差の内わけは 2f − (9/2)β + q。遠さの分 0.065、ふくらみの引力の分 −0.048 m/s²（赤道で強い）",
      near(2 * fe - 4.5 * 1.08e-3 + qe, dg, 1e-9) and rd(9.8 * 2 * fe, "0.065") and rd(9.8 * 4.5 * 1.08e-3, "0.048")
      and sp.diff(bt * GM * a**2 / r**3 * P2c, r).subs(c, 0).subs({bt: 1, GM: 1, a: 1, r: 1}) > 0)

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
