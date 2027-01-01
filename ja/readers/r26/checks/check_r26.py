#!/usr/bin/env python3
"""読み物第26巻「偏微分方程式Ⅰ」の検算。本文と図に出した数と式を、本文とは別の道（差分での追跡、数値積分、直接の足し算）で計算し直す。
図の式は readers/r26/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r26/checks/check_r26.py   （各行が OK なら合格）"""
import math
import pathlib
import re

import numpy as np
import sympy as sp
from numpy.polynomial.legendre import leggauss, legval

ok_all = True
HERE = pathlib.Path(__file__).resolve().parent.parent
FIGS = (HERE / "figs.typ").read_text()
TX = {f.stem: f.read_text() for f in HERE.glob("*.typ")}
pi, e = math.pi, math.e


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(a, b, rel=1e-9):
    return abs(a - b) <= rel * max(abs(a), abs(b), 1e-300)


def rd(a, b, n):
    """a を小数第 n 位まで四捨五入すると、本文の数 b になる"""
    return abs(a - b) <= 0.5 * 10 ** (-n) + 1e-9


def has(f, *ss):
    """本文に、確かめた数がそのまま書いてある"""
    return all(s in TX[f] for s in ss)


def P(l, x):
    return legval(x, [0] * l + [1])


GX, GW = leggauss(300)


def integ(f, a, b):
    x = 0.5 * (b - a) * GX + 0.5 * (a + b)
    return 0.5 * (b - a) * float(np.sum(GW * f(x)))


x, y, z, r, t, D, L, k, v, a, b = sp.symbols("x y z r t D L k v a b", positive=True)
th, ph = sp.symbols("theta phi", real=True)
X = sp.Symbol("X", real=True)
zero = lambda ex: sp.simplify(sp.expand(ex)) == 0  # noqa: E731

# ── はじめに・おわりに ─────────────────────────────────
tags = sorted(set(int(q) for q in re.findall(r"tag\(\(.*\), (\d)\)", FIGS)))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5])

# ── 第1章 ─────────────────────────────────────────
S = sp.sin(x)
check("第1章 sin x は2回微分すると −sin x", zero(sp.diff(S, x, 2) + S))
check("第1章・図1.2 波（v = 1）：sin x cos t が ∂²u/∂t² = ∂²u/∂x² を満たし、t = 0 で静止", zero(sp.diff(S * sp.cos(t), t, 2) - sp.diff(S * sp.cos(t), x, 2)) and sp.diff(sp.cos(t), t).subs(t, 0) == 0)
check("第1章・図1.2 温度（D = 1）：sin x e^{−t} が ∂u/∂t = ∂²u/∂x² を満たす", zero(sp.diff(S * sp.exp(-t), t) - sp.diff(S * sp.exp(-t), x, 2)))
check("第1章・図1.2 ポテンシャル：sin x e^{∓y} がラプラス方程式を満たす", all(zero(sp.diff(S * sp.exp(q * y), x, 2) + sp.diff(S * sp.exp(q * y), y, 2)) for q in (1, -1)))
check("第1章 e^{−1} = 0.37、e^{−3} = 0.05", rd(math.exp(-1), 0.37, 2) and rd(math.exp(-3), 0.05, 2) and has("ch1", "0.37", "0.05"))
F = sp.Function("F")
q = sp.Symbol("q")
al, be = sp.symbols("alpha beta", real=True)
F0 = sp.exp(-q**2)  # 好きな形の例
check("第1章 v = 1 の波で、F(x ∓ t) は式を満たす", all(zero(sp.diff(F0.subs(q, x + s * t), t, 2) - sp.diff(F0.subs(q, x + s * t), x, 2)) for s in (1, -1)))
u0 = F0.subs(q, al * x + be * y)
check("第1章ポテンシャルで F(αx + βy) を入れると (α² + β²)F''", zero(sp.diff(u0, x, 2) + sp.diff(u0, y, 2) - (al**2 + be**2) * sp.diff(F0, q, 2).subs(q, al * x + be * y)))
ub = sp.sin(10 * x) * sp.sinh(10 * y) / 100
check("第1章誤解の囲み：縁で値0・傾き 0.1 sin 10x の解は sin 10x sinh 10y/100", zero(sp.diff(ub, x, 2) + sp.diff(ub, y, 2)) and ub.subs(y, 0) == 0 and zero(sp.diff(ub, y).subs(y, 0) - sp.sin(10 * x) / 10))
check("第1章奥行き1での振れ幅 110", rd(math.sinh(10) / 100, 110, 0) and has("ch1", "110"))


def u13(xx, s):
    return 400 / pi * sum((-1) ** j / (2 * j + 1) * np.cos((2 * j + 1) * pi * xx / 2) * np.exp(-((2 * j + 1) ** 2) * s) for j in range(30))


check("図1.4 左端（断熱）の傾きは0、右端（氷水）の値は0、3つの時刻とも", all(abs(u13(1e-5, s) - u13(0, s)) < 1e-5 and abs(u13(1.0, s)) < 1e-9 for s in (0.05, 0.25, 0.8)))
# 差分で追いかける（D = 1、長さ1。s = Dt π²/4）
N = 200
g = np.full(N + 1, 100.0)
g[-1] = 0
dx = 1 / N
dt = 0.4 * dx * dx
steps = int(round(0.25 / (pi**2 / 4) / dt))
for _ in range(steps):
    lap = np.empty_like(g)
    lap[1:-1] = g[2:] - 2 * g[1:-1] + g[:-2]
    lap[0] = 2 * (g[1] - g[0])
    lap[-1] = 0
    g = g + 0.4 * lap
check(f"図1.4 2つ目の時刻の左端の温度を、差分で追いかけた値 {g[0]:.1f} と比べる", abs(g[0] - u13(0, 0.25)) < 0.2)

# ── 第2章 ─────────────────────────────────────────
n = sp.symbols("n", integer=True, positive=True)
un = sp.sin(n * sp.pi * x / L) * sp.exp(-(n**2) * sp.pi**2 * D * t / L**2)
check("第2章部品 sin(nπx/L)e^{−t/τn} が拡散方程式と両端0を満たす", zero(sp.diff(un, t) - D * sp.diff(un, x, 2)) and un.subs(x, 0) == 0 and sp.simplify(un.subs(x, L)) == 0)
tau = [0.30**2 / (m * m * pi**2 * 2.0e-5) for m in (1, 3, 5)]
check(f"第2章時定数 {tau[0]:.0f}、{tau[1]:.0f}、{tau[2]:.0f} 秒（7分36秒、51 秒、18 秒）", rd(tau[0], 456, 0) and 456 == 7 * 60 + 36 and rd(tau[1], 51, 0) and rd(tau[2], 18, 0) and has("ch2", "456 秒", "7分36秒", "51 秒", "18 秒"))
check("第2章 60 cm なら4倍で、30 分ほど", 29 < 4 * tau[0] / 60 < 31)
bn = [2 * integ(lambda q_: 100 * np.sin(m * pi * q_), 0, 1) for m in range(1, 9)]
check("第2章箱の部品の高さ 127、42、25、18 ℃、偶数番目は0", [round(bn[m - 1]) for m in (1, 3, 5, 7)] == [127, 42, 25, 18] and all(abs(bn[m - 1]) < 1e-9 for m in (2, 4, 6, 8)) and has("ch2", "127 ℃", "42 ℃", "25 ℃", "18 ℃"))
check("第2章まん中の和は 100 に近づく（1万項で 0.01 以内）", abs(400 / pi * sum((-1) ** j / (2 * j + 1) for j in range(10000)) - 100) < 0.01)
s46 = 46 / tau[0]
fac = [math.exp(-m * m * s46) for m in (1, 3, 5)]
check(f"第2章 46 秒後の倍率 {fac[0]:.2f}、{fac[1]:.2f}、{fac[2]:.2f}（0.90、0.40、0.08）", [round(q_, 2) for q_ in fac] == [0.9, 0.4, 0.08] and has("ch2", "0.90 倍", "0.40 倍", "0.08 倍"))
hh = [bn[m - 1] * math.exp(-m * m * 0.1) for m in (1, 3, 5)]
check("第2章・図2.1 46 秒後（0.1 τ1 = 45.6 秒）の高さ 115、17、2", [round(q_) for q_ in hh] == [115, 17, 2] and rd(0.1 * tau[0], 46, 0))


def rod(xi, s):
    return 400 / pi * sum(np.sin(m * pi * xi) / m * np.exp(-m * m * s) for m in range(1, 400, 2))


check(f"第2章 46 秒後のまん中 {rod(0.5, 0.1):.1f} ℃（100）、7分36秒後 {rod(0.5, 1):.1f} ℃（47）", rd(rod(0.5, 0.1), 100, 0) and rd(rod(0.5, 1), 47, 0))
check("第2章 7分36秒後、3番目の部品は 0.005 ℃", rd(bn[2] * math.exp(-9), 0.005, 3) and has("ch2", "0.005 ℃"))
N = 150
g = np.full(N + 1, 100.0)
g[0] = g[-1] = 0
dx = 0.30 / N
dt = 0.4 * dx * dx / 2.0e-5
for _ in range(int(round(456 / dt))):
    g[1:-1] += 0.4 * (g[2:] - 2 * g[1:-1] + g[:-2])
check(f"第2章差分で 456 秒追いかけた、まん中の温度 {g[N // 2]:.1f} ℃", abs(g[N // 2] - 46.8) < 0.2)
check("図2.2 の時刻：0.03、0.1、0.3、1 τ1 は 14 秒、46 秒、2分17秒、7分36秒", rd(0.03 * tau[0], 14, 0) and rd(0.1 * tau[0], 46, 0) and rd(0.3 * tau[0], 137, 0) and 137 == 2 * 60 + 17)
Gs = sp.exp(-(X**2) / (4 * D * t)) / sp.sqrt(4 * sp.pi * D * t)
check("第2章熱核が拡散方程式を満たし、面積は1", zero(sp.diff(Gs, t) - D * sp.diff(Gs, X, 2)) and sp.simplify(sp.integrate(Gs, (X, -sp.oo, sp.oo))) == 1)
check("第2章・図2.3 鉄の幅 √(2Dt)：2.5、10、40 秒で 1、2、4 cm", all(near(math.sqrt(2 * 2.0e-5 * q_), w / 100) for q_, w in ((2.5, 1), (10, 2), (40, 4))))
check("図2.3 幅 w のガウス関数は、熱核で √(2Dt) = w としたもの", near(math.exp(-9 / (2 * 4)) / (2 * math.sqrt(2 * pi)), math.exp(-9 / (4 * 2)) / math.sqrt(4 * pi * 2)))
check("第2章水の中の熱：1 cm に約 360 秒（6分ほど。L²/D ≈ 700 秒の半分）", abs(1e-4 / (2 * 1.4e-7) - 360) < 5 and abs(1e-4 / 1.4e-7 - 700) < 20)
check(f"第2章砂糖：1 cm に {1e-4 / (2 * 5e-10) / 3600:.0f} 時間（丸1日以上）、D は熱のおよそ300分の1", 1e-4 / (2 * 5e-10) > 86400 and 250 < 1.4e-7 / 5e-10 < 330)
check("第2章幅の10倍のところは、中心の 2×10^-22 倍", near(math.exp(-50), 2e-22, 0.05))

# ── 第3章 ─────────────────────────────────────────
check("第3章・図3.1 幅と同じだけ奥で e^{−π} = 0.043、e^{−3π} = 0.00008 = 0.043³", rd(math.exp(-pi), 0.043, 3) and rd(math.exp(-3 * pi), 0.00008, 5) and near(math.exp(-pi) ** 3, math.exp(-3 * pi)))
um = sp.sin(n * sp.pi * x / a) * sp.sinh(n * sp.pi * y / a)
check("第3章 sin × sinh がラプラス方程式と、左右と下の縁の0を満たす", zero(sp.diff(um, x, 2) + sp.diff(um, y, 2)) and um.subs(x, 0) == 0 and um.subs(y, 0) == 0 and sp.simplify(um.subs(x, a)) == 0)


def sq(xx, yy, M=81):
    return 400 / pi * sum(math.sin(m * pi * xx) / m * math.sinh(m * pi * yy) / math.sinh(m * pi) for m in range(1, M, 2))


ra = [math.sinh(m * pi / 2) / math.sinh(m * pi) for m in (1, 3, 5)]
tm = [400 / pi / m * math.sin(m * pi / 2) * ra[i] for i, m in enumerate((1, 3, 5))]
check("第3章まん中での割合 0.199、0.009", rd(ra[0], 0.199, 3) and rd(ra[1], 0.009, 3))
check("第3章まん中 25.37 − 0.38 + 0.01 = 25.00", rd(tm[0], 25.37, 2) and rd(tm[1], -0.38, 2) and rd(tm[2], 0.01, 2) and near(sq(0.5, 0.5), 25, 1e-9))
t3 = [400 / pi / m * math.sin(m * pi / 3) * math.sinh(2 * m * pi / 3) / math.sinh(m * pi) for m in (1, 3, 5, 7)]
check(f"第3章第18巻の箱の点：38.18 − 0.12 + 0.01（n = 3 は0）、合わせて {sq(1 / 3, 2 / 3):.2f} V", rd(t3[0], 38.18, 2) and abs(t3[1]) < 1e-9 and rd(t3[2], -0.12, 2) and rd(t3[3], 0.01, 2) and rd(sq(1 / 3, 2 / 3), 38.1, 1))
# 平均をくり返す方法でも、正方形のまん中と、上から3分の1の点を確かめる
M = 60
w = np.zeros((M + 1, M + 1))
w[0, 1:-1] = 100
for _ in range(9000):
    w[1:-1, 1:-1] = 0.25 * (w[:-2, 1:-1] + w[2:, 1:-1] + w[1:-1, :-2] + w[1:-1, 2:])
check(f"第3章となりの平均をくり返した値：まん中 {w[M // 2, M // 2]:.2f}、上と左から3分の1 {w[M // 3, M // 3]:.2f}", abs(w[M // 2, M // 2] - 25) < 0.02 and abs(w[M // 3, M // 3] - 38.07) < 0.05)
check("第3章縁が山1つの形：縁の平均 15.9 ℃、まん中 19.9 ℃", rd(integ(lambda q_: 100 * np.sin(pi * q_), 0, 1) / 4, 15.9, 1) and rd(100 * ra[0], 19.9, 1) and has("ch3", "15.9", "19.9"))


def Sstrip(xx, d):
    return 200 / pi * math.atan(math.sin(pi * xx) / math.sinh(pi * d))


check("図3.2 の式（折り返しの4つの和）は、級数と同じ値", all(abs(Sstrip(p, d) - Sstrip(p, 2 - d) + Sstrip(p, 2 + d) - Sstrip(p, 4 - d) - sq(p, 1 - d, 201)) < 2e-3 for p, d in ((0.5, 0.5), (0.3, 0.2), (0.7, 0.8))))
for m in (1, 2, 3):
    z_ = sp.re(sp.expand((X + sp.I * sp.Symbol("Y", real=True)) ** m))
    Y = sp.Symbol("Y", real=True)
    if m == 1:
        good = zero(z_ - X)
    if m == 2:
        good = good and zero(z_ - (X**2 - Y**2))
    good = good and zero(sp.diff(z_, X, 2) + sp.diff(z_, Y, 2))
check("第3章 r^m cos mφ（m = 1 は x、m = 2 は x² − y²）がラプラス方程式を満たす", good)
check("第3章縁から半分入ると 1/2、1/4、1/8", [0.5**m for m in (1, 2, 3)] == [0.5, 0.25, 0.125])


def disk(px, py):
    """図3.3 の式：熱い縁（45°〜135°）を見込む角から"""
    A, B = (math.cos(pi / 4), math.sin(pi / 4)), (-math.cos(pi / 4), math.sin(pi / 4))
    q_ = math.degrees(math.atan2(B[1] - py, B[0] - px) - math.atan2(A[1] - py, A[0] - px)) % 360
    return 100 * (q_ - 45) / 180


def disk_series(px, py):
    rr, pp = math.hypot(px, py), math.atan2(py, px)
    tot = 25.0
    for m in range(1, 400):
        am = 100 / pi * (math.sin(m * 3 * pi / 4) - math.sin(m * pi / 4)) / m
        bm = -100 / pi * (math.cos(m * 3 * pi / 4) - math.cos(m * pi / 4)) / m
        tot += rr**m * (am * math.cos(m * pp) + bm * math.sin(m * pp))
    return tot


check("第3章・図3.3 中心は 25 ℃。色の式は、フーリエ級数で書いた答えと同じ", abs(disk(0, 0) - 25) < 1e-9 and all(abs(disk(*p) - disk_series(*p)) < 1e-6 for p in ((0.1, 0.5), (-0.4, 0.3), (0.3, -0.7), (0, 0.8))))

# ── 第4章 ─────────────────────────────────────────
Xx, Yy, Zz = sp.symbols("Xx Yy Zz", real=True)
R2 = Xx**2 + Yy**2 + Zz**2
lap3 = lambda u: sum(sp.diff(u, q_, 2) for q_ in (Xx, Yy, Zz))  # noqa: E731
tab = [sp.Integer(1), Zz, Zz**2 - (Xx**2 + Yy**2) / 2, Zz**3 - 3 * Zz * (Xx**2 + Yy**2) / 2]
check("第4章表の部品は、どれもラプラス方程式を満たす。z² だけなら 2 が残る", all(zero(lap3(u)) for u in tab) and lap3(Zz**2) == 2)
rp = sp.Symbol("rp", positive=True)
sph = {Xx: rp * sp.sin(th), Yy: 0, Zz: rp * sp.cos(th)}
Pf = [1, sp.cos(th), (3 * sp.cos(th) ** 2 - 1) / 2, (5 * sp.cos(th) ** 3 - 3 * sp.cos(th)) / 2]
check("第4章表の部品は、r^l × 向きの形と同じ。向きの形は numpy のルジャンドル多項式と同じ", all(zero(sp.expand_trig(tab[l].subs(sph)) - rp**l * Pf[l]) if l else True for l in range(4)) and all(near(float(sp.N(Pf[l].subs(th, 0.7))), float(P(l, math.cos(0.7)))) for l in (1, 2, 3)))
check("第4章 1/r^{l+1} × 向きの形も、ラプラス方程式を満たす", all(zero(lap3(tab[l] / R2 ** sp.Rational(2 * l + 1, 2))) for l in range(4)))
check("第4章・図4.1 P2 の境目 54.7° と 125.3°（45° ではない）、北極で1", rd(math.degrees(math.acos(1 / math.sqrt(3))), 54.7, 1) and rd(180 - math.degrees(math.acos(1 / math.sqrt(3))), 125.3, 1) and all(near(float(P(l, 1.0)), 1) for l in range(6)))
gridx = np.linspace(-0.9999, 0.9999, 20000)
check("第4章 l 番目の帯は l + 1 本（l = 1〜6）", all(int(np.sum(np.diff(np.sign(P(l, gridx))) != 0)) + 1 == l + 1 for l in range(1, 7)))


def ser(l, xx, kmax):
    lam, aa, tot, kk, out = l * (l + 1), 1.0, 1.0, 0, [1.0]
    while kk < kmax:
        aa *= (kk * (kk + 1) - lam) / ((kk + 1) * (kk + 2))
        kk += 2
        tot += aa * xx**kk
        out.append(aa)
    return tot, out


check("第4章 l = 2：係数は 1、−3、0、0（1 − 3x² = −2P2）", ser(2, 0.4, 8)[1][:4] == [1.0, -3.0, 0.0, 0.0] and near(1 - 3 * 0.16, -2 * float(P(2, 0.4))))
c15 = ser(1.5, 1.0, 8)[1]
check("第4章 l = 1.5：係数 1、−1.875、−0.35、−0.19", near(c15[1], -1.875) and rd(c15[2], -0.35, 2) and rd(c15[3], -0.19, 2) and near(1.5 * 2.5, 3.75))
check("第4章・図4.2 北極での和：x^20 まで −1.9、x^400 まで −3.2、x^10000 まで −4.5", rd(ser(1.5, 1.0, 20)[0], -1.9, 1) and rd(ser(1.5, 1.0, 400)[0], -3.2, 1) and rd(ser(1.5, 1.0, 10000)[0], -4.5, 1) and has("ch4", "$-1.9$", "$-3.2$", "$-4.5$"))
aa = ser(1.5, 1.0, 20000)[1]
check("第4章先のほうの係数は 1/k に比例する（k 倍した値が一定に近づく）", abs(aa[5000] * 10000 / (aa[10000] * 20000) - 1) < 1e-3)
check("第4章半球だけでも、偶奇が同じ組（P1 と P3、P0 と P2）は0になる。半球では『いつも残る』とは言えない", all(abs(integ(lambda q_: P(i, q_) * P(j, q_), 0, 1)) < 1e-10 for i, j in ((1, 3), (0, 2), (2, 4))))
check("第4章直交性：違う番号の積の積分は0、半球だけなら P0 と P1 で 1/2 が残る", all(abs(integ(lambda q_: P(i, q_) * P(j, q_), -1, 1)) < 1e-10 for i in range(6) for j in range(6) if i != j) and near(integ(lambda q_: P(0, q_) * P(1, q_), 0, 1), 0.5))
check("第4章同じ番号なら 2/(2l + 1)", all(near(integ(lambda q_: P(l, q_) ** 2, -1, 1), 2 / (2 * l + 1), 1e-9) for l in range(6)))
check("第4章輪切りの皮の面積：半径1の球で、高さ h の帯はどこでも 2πh", all(near(2 * pi * integ(lambda q_: np.sin(q_), math.acos(c0 + 0.1), math.acos(c0)), 2 * pi * 0.1, 1e-9) for c0 in (0.0, 0.4, 0.85)))
I31, I11 = sp.integrate(X**3 * X, (X, -1, 1)), sp.integrate(X * X, (X, -1, 1))
P3 = (5 * X**3 - 3 * X) / 2
check("第4章 x³ = (3/5)P1 + (2/5)P3。かけて足すと 2/5 と 2/3", I31 == sp.Rational(2, 5) and I11 == sp.Rational(2, 3) and I31 / I11 == sp.Rational(3, 5) and sp.integrate(X**3 * P3, (X, -1, 1)) / sp.integrate(P3**2, (X, -1, 1)) == sp.Rational(2, 5) and zero(sp.Rational(3, 5) * X + sp.Rational(2, 5) * P3 - X**3))
for nm, cth, dist in (("北", 1.0, 1.0), ("赤道", 0.0, math.sqrt(5)), ("南", -1.0, 3.0)):
    check(f"第4章・図4.4 {nm}：電荷までの距離 {dist:.3f} の逆数 = Σ P_l/2^(l+1)", near(math.dist((2 * math.sqrt(1 - cth * cth), 2 * cth), (0, 1)), dist) and near(sum(float(P(l, cth)) / 2 ** (l + 1) for l in range(60)), 1 / dist, 1e-9))
check("図4.4 赤道の項 1/2、−1/16、3/256", [float(P(l, 0.0)) / 2 ** (l + 1) for l in (0, 2, 4)] == [0.5, -1 / 16, 3 / 256])
check("第4章母関数：t = 0.5、x = 0.3 で、両辺が同じ", near(1 / math.sqrt(1 - 0.3 + 0.25), sum(float(P(l, 0.3)) * 0.5**l for l in range(80)), 1e-9))

# ── 第5章 ─────────────────────────────────────────
cl = {l: (2 * l + 1) / 2 * 100 * (integ(lambda q_: P(l, q_), 0, 1) - integ(lambda q_: P(l, q_), -1, 0)) for l in range(0, 60)}
check("第5章部品の量 150、−87.5、68.8 V、偶数番目は0", near(cl[1], 150) and near(cl[3], -87.5) and rd(cl[5], 68.8, 1) and all(abs(cl[l]) < 1e-9 for l in range(0, 60, 2)))
inn = [cl[l] * 0.5**l for l in (1, 3, 5, 7)]
check(f"第5章中 5 cm：75 − 10.9 + 2.1 − 0.5、和 {sum(cl[l] * 0.5**l for l in cl):.1f} V（66）", all(rd(p, q_, 1) for p, q_ in zip(inn, (75, -10.9, 2.1, -0.5))) and rd(sum(cl[l] * 0.5**l for l in cl), 66, 0))


def axis_out(zz):
    """球面の値を、軸の上の点から直接足した値（ポアソンの積分。半径1、外側）"""
    f = lambda q_: (zz * zz - 1) / (2 * (1 + zz * zz - 2 * zz * q_) ** 1.5)  # noqa: E731
    return 100 * (integ(f, 0, 1) - integ(f, -1, 0))


check(f"第5章外 20 cm：部品の和と、球面の値を直接足した値 {axis_out(2.0):.1f} V（33）", near(sum(cl[l] * 0.5 ** (l + 1) for l in cl), axis_out(2.0), 1e-8) and rd(axis_out(2.0), 33, 0))
check("第5章かける数：中 1/2、1/8、1/32、外 1/4、1/16、1/64", [0.5**l for l in (1, 3, 5)] == [1 / 2, 1 / 8, 1 / 32] and [0.5 ** (l + 1) for l in (1, 3, 5)] == [1 / 4, 1 / 16, 1 / 64])
check("第5章 1 m：1番目 1.5 V、3番目 0.009 V", near(cl[1] * 0.01, 1.5) and rd(abs(cl[3]) * 1e-4, 0.009, 3))
pts = [(float(lv), [tuple(map(float, p)) for p in re.findall(r"\((-?[\d.]+), (-?[\d.]+)\)", body)]) for lv, body in re.findall(r"^  \((0\.\d+), \((\(.*\)),\)\),$", FIGS, re.M)]
bad = 0
for lv, ps in pts:
    for xx, zz in ps[:: max(1, len(ps) // 40)]:
        rr = math.hypot(xx, zz)
        if abs(rr - 1) < 0.12:
            continue
        val = sum(cl[l] / 100 * (rr**l if rr < 1 else rr ** (-l - 1)) * float(P(l, zz / rr)) for l in range(1, 60, 2))
        bad += abs(val - lv) > 0.01
check(f"図5.1 の {len(pts)} 本の線の点は、ポテンシャル 25、50、75 V の上にある", len(pts) == 3 and bad == 0)


def ringv(rr, tt_, M=20000):
    """半径 0.1 m の輪の 1 nC（1 m で 9 V）を、輪にそって直接足す"""
    pp = 2 * pi * np.arange(M) / M
    return float(np.mean(9 / np.sqrt(rr * rr + 0.01 - 2 * rr * 0.1 * math.sin(tt_) * np.cos(pp))))


check("第5章・図5.2 軸の上 20 cm：距離 22.4 cm、40.2 V", rd(math.sqrt(500), 22.4, 1) and rd(ringv(0.2, 0), 40.2, 1) and rd(9 / 0.224, 40.2, 1))
tr = [45 * q_ for q_ in (1, -1 / 8, 3 / 128, -5 / 1024)]
check("第5章輪までの距離 √(20² + 10²) cm は、図4.4 の赤道の距離 √5 の 10 倍", near(math.hypot(20, 10), 10 * math.sqrt(5)))
check("第5章軸の上の項 45、−5.6、1.1、−0.2（1/r、1/r³、1/r⁵、1/r⁷）", all(rd(p, q_, 1) for p, q_ in zip(tr, (45, -5.6, 1.1, -0.2))) and all(near(90 * float(P(l, 0.0)) / 2 ** (l + 1), p) for l, p in zip((0, 2, 4, 6), tr)))
side = [p * float(P(l, 0.0)) for p, l in zip(tr, (0, 2, 4, 6))]
check("第5章真横：P2 = −1/2、P4 = 3/8、45 + 2.8 + 0.4 + 0.1", near(float(P(2, 0.0)), -0.5) and near(float(P(4, 0.0)), 0.375) and all(rd(p, q_, 1) for p, q_ in zip(side, (45, 2.8, 0.4, 0.1))))
check(f"第5章・図5.2 真横 20 cm を、輪にそって直接足した値 {ringv(0.2, pi / 2):.1f} V（48.3）", rd(ringv(0.2, pi / 2), 48.3, 1))
co = [90 * float(P(l, 0.0)) / 2 ** (l + 1) for l in range(0, 60, 2)]
check("第5章 45° でも、部品の和と直接の足し算が合う", near(sum(q_ * float(P(2 * i, math.cos(pi / 4))) for i, q_ in enumerate(co)), ringv(0.2, pi / 4), 1e-8))
quad = 9 / 0.09 + 9 / 0.11 - 2 * 9 / 0.10
check(f"第5章 +1、−2、+1 nC：4重極 1.8 V、l = 4 は 0.018 V、直接の和 {quad:.3f} V", near(2 * 9 * 0.01**2 / 0.1**3, 1.8) and near(2 * 9 * 0.01**4 / 0.1**5, 0.018) and rd(quad, 1.818, 3) and rd((quad - 1.8) / quad * 100, 1, 0))
rv, rq, gam = 0.7, 0.3, 1.1
check("第5章 1/|r − r′| の展開（r = 0.7、r′ = 0.3、γ = 1.1）", near(1 / math.sqrt(rv**2 + rq**2 - 2 * rv * rq * math.cos(gam)), sum(rq**l / rv ** (l + 1) * float(P(l, math.cos(gam))) for l in range(60)), 1e-9))


# 図1.1　時間と長さを規格化した無限区間の解
xx26, tt26 = sp.symbols("x t", real=True, nonnegative=True)
wave26 = sum(sp.exp(-(xx26 + sign * tt26)**2) for sign in (-1, 1)) / 2
heat26 = sp.exp(-xx26**2/(1 + tt26)) / sp.sqrt(1 + tt26)
check("図1.1 初期の形は同じ、弦の初速は0", wave26.subs(tt26, 0) == heat26.subs(tt26, 0)
      and wave26.diff(tt26).subs(tt26, 0) == 0)
check("図1.1 波速1と拡散率1/4", sp.simplify(wave26.diff(tt26, 2) - wave26.diff(xx26, 2)) == 0
      and sp.simplify(4 * heat26.diff(tt26) - heat26.diff(xx26, 2)) == 0 and "let t = j * 1.5" in FIGS)
terms26 = [sp.legendre(k, xx26) for k in (1, 3)]
def proj26(f):
    return sp.integrate(xx26**3 * f, (xx26, -1, 1)) / sp.integrate(f**2, (xx26, -1, 1))
weights26 = list(map(proj26, terms26))
check("図4.3 係数は3/5と2/5", weights26 == [sp.Rational(3, 5), sp.Rational(2, 5)]
      and "let a = 3 / 5" in FIGS and "let b = 2 / 5" in FIGS)
check("図4.3 和が元の関数に一致", sp.expand(sum(a * f for a, f in zip(weights26, terms26))) == xx26**3)

raise SystemExit(0 if ok_all else 1)
