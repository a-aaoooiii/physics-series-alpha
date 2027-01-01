#!/usr/bin/env python3
"""問題集 第26巻「偏微分方程式Ⅰ」基本1〜10 の検算（甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の中の式と数値を、解説の式をなぞらずに、
SymPy（式）と数値（差分での追跡、ガウス求積、直接の最小化、線形代数）で確かめる。
書式は第1巻と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p26/checks/check_p26_kihon.py"""
import math
import re
import sys
from decimal import ROUND_HALF_UP, Decimal
from pathlib import Path

import numpy as np
import sympy as sp
from numpy.polynomial.legendre import leggauss, legval

ok_all = True
pi, e = math.pi, math.e
HERE = Path(__file__).resolve().parent.parent


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(ex):
    return sp.simplify(sp.expand(ex)) == 0


def close(p, q, tol=1e-9):
    return abs(float(p) - float(q)) <= tol * max(1.0, abs(float(q)))


def shown(exact, text):
    """解説に書いた丸めた値 text が、丸める前の値 exact を同じけた数で四捨五入したものか"""
    v = Decimal(str(sp.N(sp.sympify(exact), 30)))
    return v.quantize(Decimal(text), rounding=ROUND_HALF_UP) == Decimal(text)


GX, GW = leggauss(200)


def quad(f, a, b):
    """[a, b] のガウス求積（f は配列を受ける）"""
    x = 0.5 * (b - a) * GX + 0.5 * (a + b)
    return 0.5 * (b - a) * float(np.sum(GW * f(x)))


def Pn(l, x):
    c = np.zeros(l + 1)
    c[l] = 1
    return legval(x, c)


x, y, z, r, t, th, L, D, U, V, a, b, h, v, E0 = sp.symbols("x y z r t theta L D U V a b h v E0", positive=True)
ph = sp.symbols("phi", real=True)
X, Y, Z = sp.symbols("X Y Z", real=True)


def lap_pol(u):
    return sp.diff(r * sp.diff(u, r), r) / r + sp.diff(u, ph, 2) / r**2


def lap_sph(u):
    return (sp.diff(r**2 * sp.diff(u, r), r) / r**2 + sp.diff(sp.sin(th) * sp.diff(u, th), th) / (r**2 * sp.sin(th))
            + sp.diff(u, ph, 2) / (r**2 * sp.sin(th) ** 2))


def lap_xyz(u):
    return sum(sp.diff(u, q, 2) for q in (X, Y, Z))


# ══ 基本1　条件が足りないとき、2つめの解を作る ═══════════════════
w1 = sp.pi * v / L
S1 = sp.sin(sp.pi * x / L)
uA, uB = h * S1 * sp.cos(w1 * t), h * S1 * (sp.cos(w1 * t) + sp.sin(w1 * t))
wave = lambda u: sp.diff(u, t, 2) - v**2 * sp.diff(u, x, 2)
check("基本1(1)(ア) 2つの解が、波動方程式・両端0・初めの形 h sin(πx/L) を満たす",
      all(zero(wave(u)) and u.subs(x, 0) == 0 and sp.simplify(u.subs(x, L)) == 0 and zero(u.subs(t, 0) - h * S1) for u in (uA, uB)))
check("基本1(2)(ア) 初めの速度は 0 と hω1 sin(πx/L) で違う",
      sp.diff(uA, t).subs(t, 0) == 0 and zero(sp.diff(uB, t).subs(t, 0) - h * w1 * S1))
tau1 = L**2 / (sp.pi**2 * D)
uI = U * S1 * sp.exp(-t / tau1)
check("基本1(1)(イ) 0 と U0 sin(πx/L)e^{-t/τ1} が、拡散方程式と両端0を満たす",
      zero(sp.diff(uI, t) - D * sp.diff(uI, x, 2)) and uI.subs(x, 0) == 0 and sp.simplify(uI.subs(x, L)) == 0)
check("基本1(1)(ウ) −E0 y はラプラス方程式を満たし、y = 0 で0。電場は E0 e_y",
      sp.diff(-E0 * y, y, 2) == 0 and (-E0 * y).subs(y, 0) == 0 and -sp.diff(-E0 * y, y) == E0)
check("基本1(1)(エ) 定数はラプラス方程式を満たし、縁の傾きが0", lap_pol(sp.Integer(20)) == 0 and sp.diff(sp.Integer(30), r) == 0)
n = sp.symbols("n", integer=True, positive=True)
check("基本1(3) sin(nπx/L) の x = 0 での傾きは nπ/L", zero(sp.diff(sp.sin(n * sp.pi * x / L), x).subs(x, 0) - n * sp.pi / L))
check("基本1(3) 周期 2π/ω1 = 2L/v", zero(2 * sp.pi / w1 - 2 * L / v))
# 数値：左端の傾き（モード6個まで）から A_n、B_n が時刻のフーリエ積分で取り出せる（0なら全部0）
rng = np.random.default_rng(1)
An, Bn = rng.normal(size=6), rng.normal(size=6)
ks = np.arange(1, 7)
slope = lambda tt: ((ks * pi)[:, None] * (An[:, None] * np.cos(ks[:, None] * pi * tt) + Bn[:, None] * np.sin(ks[:, None] * pi * tt))).sum(0)
gotA = [quad(lambda q: slope(q) * np.cos(k * pi * q), 0, 2) / (k * pi) for k in ks]
gotB = [quad(lambda q: slope(q) * np.sin(k * pi * q), 0, 2) / (k * pi) for k in ks]
check("基本1(3) 数値（L = v = 1）：傾きの時刻のフーリエ係数から A_n、B_n がすべて戻る", np.allclose(gotA, An) and np.allclose(gotB, Bn))
check("基本1 確かめ t = L/(2v) のまん中で、1つ目は0、2つ目は h",
      sp.simplify(uA.subs({t: L / (2 * v), x: L / 2})) == 0 and sp.simplify(uB.subs({t: L / (2 * v), x: L / 2}) - h) == 0)
check("基本1 誤り u = r cosφ：方程式は満たすが、縁の傾きは cosφ（φ = 0 で1）",
      zero(lap_pol(r * sp.cos(ph))) and sp.diff(r * sp.cos(ph), r).subs(ph, 0) == 1)
sl = lambda tt: sp.pi / L * (h * sp.cos(w1 * tt) + 2 * (-h / 2) * sp.cos(2 * w1 * tt))
check("基本1 誤り A1 = h、A2 = −h/2 の傾き：t = 0 で0、t = L/v で −2πh/L", sp.simplify(sl(0)) == 0 and zero(sl(L / v) + 2 * sp.pi * h / L))

# ══ 基本2　棒を輪につなぐ ════════════════════════════════
for f_, nm in ((sp.cos, "cos"), (sp.sin, "sin")):
    q = f_(2 * sp.pi * n * x / L) * sp.exp(-4 * n**2 * t / tau1)
    check(f"基本2(1) {nm}(2πnx/L)e^(−4n²t/τ1) が拡散方程式と周期 L を満たす",
          zero(sp.diff(q, t) - D * sp.diff(q, x, 2)) and zero(sp.expand_trig(q.subs(x, x + L) - q)))
check("基本2(1) 時定数 1/(Dk²) = L²/(4π²n²D) = τ1/(4n²)",
      zero(1 / (D * (2 * sp.pi * n / L) ** 2) - tau1 / (4 * n**2)) and zero(L**2 / (4 * sp.pi**2 * n**2 * D) - tau1 / (4 * n**2)))
u2 = U / 2 + U / 2 * sp.cos(2 * sp.pi * x / L) * sp.exp(-4 * t / tau1)
check("基本2(2) 解が拡散方程式と初めの温度 U0cos²(πx/L) を満たす",
      zero(sp.diff(u2, t) - D * sp.diff(u2, x, 2)) and sp.simplify(u2.subs(t, 0) - U * sp.cos(sp.pi * x / L) ** 2) == 0)
check("基本2(3) 傾き −(πU0/L) sin(2πx/L)e^(−4t/τ1)、x = 0 と L で0",
      zero(sp.diff(u2, x) + sp.pi * U / L * sp.sin(2 * sp.pi * x / L) * sp.exp(-4 * t / tau1))
      and sp.diff(u2, x).subs(x, 0) == 0 and sp.simplify(sp.diff(u2, x).subs(x, L)) == 0)


def diffuse(u0, periodic, tend, N):
    """L = D = 1 の棒（両端断熱）か輪を、差分（陽的オイラー法）で追う。u0 は格子の中心の値"""
    dx = 1 / N
    dt = 0.2 * dx * dx
    u = u0.copy()
    for _ in range(int(round(tend / dt))):
        if periodic:
            le, ri = np.roll(u, 1), np.roll(u, -1)
        else:
            le, ri = np.r_[u[0], u[:-1]], np.r_[u[1:], u[-1]]
        u = u + 0.2 * (le - 2 * u + ri)
    return u


N = 200
xc = (np.arange(N) + 0.5) / N
T1 = 1 / pi**2
u0 = np.cos(pi * xc) ** 2
ur, uc = diffuse(u0, True, T1 / 4, N), diffuse(u0, False, T1 / 4, N)
check("基本2(3) 差分で追っても、輪と、x = 0 で切って断熱した棒の温度は同じ", np.max(np.abs(ur - uc)) < 1e-10)
ex = 0.5 + 0.5 * np.cos(2 * pi * xc) * math.exp(-1)
check("基本2 差分の輪の温度（t = τ1/4）が、解の式と合う", np.max(np.abs(ur - ex)) < 1e-4)
check("基本2 確かめ e^(−1) ≈ 0.368、0.684U0、0.316U0、平均 0.500U0",
      shown(sp.exp(-1), "0.368") and shown((1 + sp.exp(-1)) / 2, "0.684") and shown((1 - sp.exp(-1)) / 2, "0.316") and close(ur.mean(), 0.5))
check("基本2 誤り sin(πx/L) は x → x + L で符号が逆、傾きは π/L と −π/L",
      zero(sp.expand_trig(sp.sin(sp.pi * (x + L) / L) + S1)) and sp.diff(S1, x).subs(x, 0) == sp.pi / L and sp.simplify(sp.diff(S1, x).subs(x, L)) == -sp.pi / L)
check("基本2 もう一歩 x = L/4 の傾きの大きさは πU0/L（t = 0）", sp.simplify(abs(sp.diff(u2, x).subs({t: 0, x: L / 4})) - sp.pi * U / L) == 0)
hv = (xc < 0.5).astype(float)
amp = lambda u, k: float(np.sum((u - 0.5) * k)) / N
r1, r2 = diffuse(hv, True, T1, N), diffuse(hv, True, 1.25 * T1, N)
c1, c2 = diffuse(hv, False, T1, N), diffuse(hv, False, 2 * T1, N)
check("基本2 もう一歩 半分だけ熱すると、凹凸の時定数は輪で τ1/4、切った棒で τ1（差分）",
      close(np.ptp(r2) / np.ptp(r1), math.exp(-1), 2e-3) and close(np.ptp(c2) / np.ptp(c1), math.exp(-1), 2e-3))

# ══ 基本3　離れた点がいちばん熱くなるのはいつか ═══════════════════
A0 = sp.symbols("A0", positive=True)
G3 = A0 / sp.sqrt(4 * sp.pi * D * t) * sp.exp(-x**2 / (4 * D * t))
check("基本3(1) ∂(ln u)/∂t = (x² − 2Dt)/(4Dt²)", zero(sp.diff(G3, t) / G3 - (x**2 - 2 * D * t) / (4 * D * t**2)))
tm = x**2 / (2 * D)
check("基本3(1) 最高は t = x²/(2D)、幅 √(2Dt) = x、値 A0e^(−1/2)/(√(2π)x)",
      sp.solve(sp.Eq(sp.diff(sp.log(G3), t), 0), t) == [tm] and zero(sp.sqrt(2 * D * tm) - x) and zero(G3.subs(t, tm) - A0 * sp.exp(-sp.Rational(1, 2)) / (sp.sqrt(2 * sp.pi) * x)))
check("基本3(1) e^(−1/2) ≈ 0.607、√(2π) ≈ 2.507、0.242", shown(sp.exp(-sp.Rational(1, 2)), "0.607") and shown(sp.sqrt(2 * sp.pi), "2.507")
      and shown(sp.exp(-sp.Rational(1, 2)) / sp.sqrt(2 * sp.pi), "0.242") and shown(sp.Rational(607, 2507), "0.242"))
g = lambda m, s: math.exp(-m * m / (2 * s)) / math.sqrt(2 * pi * s)
ell = sp.symbols("ell", positive=True)
s_ = sp.symbols("s", positive=True)
check("基本3(2) t = s t0 での式：x = mℓ で (A0/ℓ)e^(−m²/(2s))/√(2πs)",
      all(sp.simplify(G3.subs({x: m * ell, t: s_ * ell**2 / (2 * D)}) - A0 / ell * sp.exp(-sp.Integer(m) ** 2 / (2 * s_)) / sp.sqrt(2 * sp.pi * s_)) == 0 for m in (1, 2)))
ss = np.linspace(0.05, 12, 239001)
G1, G2 = np.exp(-1 / (2 * ss)) / np.sqrt(2 * pi * ss), np.exp(-2 / ss) / np.sqrt(2 * pi * ss)
check("基本3(2) 数値：最高は s = 1（0.242）と s = 4（0.121）。x = 2ℓ のほうがいつも低い",
      close(ss[G1.argmax()], 1, 1e-3) and close(ss[G2.argmax()], 4, 1e-3) and shown(G1.max(), "0.242") and shown(G2.max(), "0.121") and np.all(G2 < G1))
check("基本3 図1 青の曲線を横に4倍、縦に半分にすると赤の曲線", all(close(g(2, 4 * s), g(1, s) / 2) for s in (0.3, 1, 2.2)))
check("基本3(3) D = 0.020²/(2·10) = 2.0e-5 m²/s", close(0.020**2 / (2 * 10), 2.0e-5))
check("基本3 確かめ t0/2 で 0.208、2t0 で 0.220", shown(g(1, 0.5), "0.208") and shown(g(1, 2), "0.220"))
check("基本3 誤り t0/4 で 0.108（最高の約45%）、x = 2ℓ の 2t0 で 0.104", shown(g(1, 0.25), "0.108") and shown(100 * g(1, 0.25) / g(1, 1), "45") and shown(g(2, 2), "0.104"))
G33 = t ** sp.Rational(-3, 2) * sp.exp(-r**2 / (4 * D * t))
check("基本3 もう一歩 3つの向きなら最高は t = r²/(6D)（棒の3分の1）。t^(−3/2)e^(−r²/(4Dt)) は拡散方程式を満たす",
      sp.solve(sp.Eq(sp.simplify(sp.diff(G33, t) / G33), 0), t) == [r**2 / (6 * D)] and zero((sp.diff(G33, t) - D * sp.diff(r**2 * sp.diff(G33, r), r) / r**2) / G33))

# ══ 基本4　向かい合う2辺に、同じ模様 ════════════════════════════
u4 = V * sp.sin(sp.pi * x / a) * sp.cosh(sp.pi * Y / a) / sp.cosh(sp.pi * b / a)
check("基本4(1) 解がラプラス方程式・左右の辺0・上下の辺 V0 sin(πx/a) を満たす",
      zero(sp.diff(u4, x, 2) + sp.diff(u4, Y, 2)) and u4.subs(x, 0) == 0 and u4.subs(x, a) == 0
      and all(sp.simplify(u4.subs(Y, q) - V * sp.sin(sp.pi * x / a)) == 0 for q in (b, -b)))
up, dn = (sp.sinh(sp.pi * (b + q * Y) / a) / sp.sinh(2 * sp.pi * b / a) for q in (1, -1))
check("基本4(2) 上だけの解は y = b で1、y = −b で0。下だけの解はその逆",
      sp.simplify(up.subs(Y, b)) == 1 and up.subs(Y, -b) == 0 and sp.simplify(dn.subs(Y, -b)) == 1 and dn.subs(Y, b) == 0)
check("基本4(2) 2つの和が cosh(πy/a)/cosh(πb/a)", sp.simplify((up + dn - sp.cosh(sp.pi * Y / a) / sp.cosh(sp.pi * b / a)).rewrite(sp.exp)) == 0)
check("基本4(3) e^(π/2) ≈ 4.81、1/4.81 ≈ 0.208、cosh(π/2) ≈ 2.509、0.399",
      shown(sp.exp(sp.pi / 2), "4.81") and shown(sp.Rational(100, 481), "0.208") and shown((sp.Rational(481, 100) + sp.Rational(100, 481)) / 2, "2.509")
      and shown(1 / sp.cosh(sp.pi / 2), "0.399") and shown(2 / (4.81 + 1 / 4.81), "0.399"))
check("基本4(3) まん中の線で ∂u/∂y = 0", sp.diff(u4, Y).subs(Y, 0) == 0)
# 数値：下の辺を断熱した高さ a/2 の板を、格子で解く（方向ごとの行列）
M = 60
hx = 1 / M
idx = lambda i, j: i * (M // 2 + 1) + j
A = np.zeros(((M + 1) * (M // 2 + 1),) * 2)
B = np.zeros(A.shape[0])
for i in range(M + 1):
    for j in range(M // 2 + 1):
        k = idx(i, j)
        if i in (0, M):
            A[k, k] = 1
        elif j == M // 2:
            A[k, k], B[k] = 1, math.sin(pi * i * hx)
        else:
            A[k, k] = -4
            A[k, idx(i - 1, j)] += 1
            A[k, idx(i + 1, j)] += 1
            A[k, idx(i, j + 1)] += 1
            A[k, idx(i, j - 1 if j > 0 else 1)] += 1
sol = np.linalg.solve(A, B)
check("基本4(3) 数値：下の辺を断熱した上半分の板を格子で解いても、下の辺のまん中は 0.399V0", abs(sol[idx(M // 2, 0)] - 1 / math.cosh(pi / 2)) < 1e-3)
check("基本4 確かめ sinh(π/2)/sinh π ≈ 0.199、2つで 0.399", shown(sp.sinh(sp.pi / 2) / sp.sinh(sp.pi), "0.199") and shown(2 * sp.sinh(sp.pi / 2) / sp.sinh(sp.pi), "0.399"))
check("基本4 確かめ（極限）b → 0 で1、b が大きいと中心は 2V0e^(−πb/a) に近づく",
      sp.limit(1 / sp.cosh(sp.pi * b / a), b, 0) == 1 and close(1 / math.cosh(6 * pi) / (2 * math.exp(-6 * pi)), 1, 1e-9))
bad = V * sp.sin(sp.pi * x / a) * sp.sinh(sp.pi * Y / a) / sp.sinh(sp.pi * b / a)
check("基本4 誤り sinh を選ぶと下の辺は −V0 sin(πx/a)。もう一歩：まん中の線は0", sp.simplify(bad.subs(Y, -b) + V * sp.sin(sp.pi * x / a)) == 0 and bad.subs(Y, 0) == 0)
check("基本4 誤り sinh(πb/a) で割ると、正方形の中心で1つが V0、和が 2V0", close(math.sinh(pi / 2) / math.sinh(pi / 2), 1) and close(2 * math.sinh(pi / 2) / math.sinh(pi / 2), 2))

# ══ 基本5　扇形の板 ═══════════════════════════════════
al = sp.symbols("alpha", positive=True)
u5 = U * (r / a) ** (sp.pi / al) * sp.sin(sp.pi * ph / al)
check("基本5(1) 解が極座標のラプラス方程式・2本の辺0・弧の温度を満たす",
      sp.simplify(lap_pol(u5)) == 0 and u5.subs(ph, 0) == 0 and sp.simplify(u5.subs(ph, al)) == 0 and sp.simplify(u5.subs(r, a) - U * sp.sin(sp.pi * ph / al)) == 0)
check("基本5(1) r^(±nπ/α) sin(nπφ/α) はどちらもラプラス方程式を満たす（負のほうは r → 0 で発散）",
      all(sp.simplify(lap_pol(r ** (q * n * sp.pi / al) * sp.sin(n * sp.pi * ph / al))) == 0 for q in (1, -1)))
half = sp.Rational(1, 2)
check("基本5(2) 1/2、1/8、1/64", [half ** (sp.pi / q) for q in (sp.pi, sp.pi / 3, sp.pi / 6)] == [half, sp.Rational(1, 8), sp.Rational(1, 64)])
u5c = u5.subs(al, 2 * sp.pi)
check("基本5(3) 切れ目を入れた円い板：φ = 0、2π で0、φ = π、r = a/2 で U0/√2 ≈ 0.707U0",
      u5c.subs(ph, 0) == 0 and sp.simplify(u5c.subs(ph, 2 * sp.pi)) == 0 and sp.simplify(u5c.subs({ph: sp.pi, r: a / 2}) - U / sp.sqrt(2)) == 0
      and shown(1 / sp.sqrt(2), "0.707") and shown(sp.sqrt(2), "1.414"))
check("基本5 確かめ α = π で U0 r sinφ/a、α = π/2 で 2U0xy/a²",
      sp.simplify(u5.subs(al, sp.pi) - U * r * sp.sin(ph) / a) == 0 and sp.simplify(sp.expand_trig(u5.subs(al, sp.pi / 2)) - 2 * U * (r * sp.cos(ph)) * (r * sp.sin(ph)) / a**2) == 0)
check("基本5 誤り sin mφ は φ = π で0（m は整数）、縁の φ = π の温度は U0", all(sp.sin(m * sp.pi) == 0 for m in range(1, 9)) and sp.sin(sp.pi / 2) == 1)
check("基本5 誤り (1/2)^(1/6) ≈ 0.891、α = π では同じ 1/2", shown(half ** sp.Rational(1, 6), "0.891") and half ** (sp.pi / sp.pi) == half)
check("基本5 もう一歩 傾きは r^(π/α − 1) に比例、α = 2π で 1/√r", sp.simplify(sp.diff(u5, r) / r ** (sp.pi / al - 1)).diff(r).simplify() == 0 and sp.simplify(sp.diff(u5c, r) * sp.sqrt(r)).diff(r).simplify() == 0)

# ══ 基本6　2次式で解を作る ════════════════════════════════
cA, cB, cC, cD, cE, cF = cs = sp.symbols("A B C D E F", real=True)
quadr = cA * X**2 + cB * Y**2 + cC * Z**2 + cD * X * Y + cE * Y * Z + cF * Z * X
check("基本6(1) ∇²u = 2(A + B + C)", zero(lap_xyz(quadr) - 2 * (cA + cB + cC)))
five = [Z**2 - (X**2 + Y**2) / 2, X**2 - Y**2, X * Y, Y * Z, Z * X]
co = [cC, (cA - cB) / 2, cD, cE, cF]
check("基本6(1) 5つの形の係数は C、(A − B)/2、D、E、F（A + B + C = 0 のとき）",
      zero((sum(p * q for p, q in zip(co, five)) - quadr).subs(cC, -cA - cB)) and all(zero(lap_xyz(q)) for q in five))
mono = [X**2, Y**2, Z**2, X * Y, Y * Z, Z * X]
check("基本6(1) 5つの形は独立（係数の行列の階数5）", sp.Matrix([[sp.Poly(q, X, Y, Z).coeff_monomial(m) for m in mono] for q in five]).rank() == 5)
sub = {X: r * sp.sin(th) * sp.cos(ph), Y: r * sp.sin(th) * sp.sin(ph), Z: r * sp.cos(th)}
forms = [r**2 * (3 * sp.cos(th) ** 2 - 1) / 2, r**2 * sp.sin(th) ** 2 * sp.cos(2 * ph), r**2 / 2 * sp.sin(th) ** 2 * sp.sin(2 * ph),
         r**2 * sp.sin(th) * sp.cos(th) * sp.sin(ph), r**2 * sp.sin(th) * sp.cos(th) * sp.cos(ph)]
check("基本6(2) 5つの形の球座標", all(sp.simplify(p.subs(sub) - q) == 0 for p, q in zip(five, forms)))
theq = lambda T, m: sp.diff(sp.sin(th) * sp.diff(T, th), th) / sp.sin(th) + (6 - sp.Integer(m) ** 2 / sp.sin(th) ** 2) * T
check("基本6(2) 5つの Θ が、m = 0、2、2、1、1 の天頂角の式（l = 2）を満たす",
      all(sp.simplify(theq(T, m)) == 0 for T, m in (((3 * sp.cos(th) ** 2 - 1) / 2, 0), (sp.sin(th) ** 2, 2), (sp.sin(th) * sp.cos(th), 1))))
T6 = sp.sin(th) * sp.cos(th)
check("基本6(2) 途中：(sinθ Θ')' = cos³θ − 5 sin²θ cosθ", sp.simplify(sp.diff(sp.sin(th) * sp.diff(T6, th), th) - (sp.cos(th) ** 3 - 5 * sp.sin(th) ** 2 * sp.cos(th))) == 0)
u6 = V * (sp.Rational(2, 3) + (X**2 - 2 * Y**2 + Z**2 + 6 * Z * X) / (3 * a**2))
R2 = X**2 + Y**2 + Z**2
check("基本6(3) 途中：x² + z² = (2/3)r² + (x² − 2y² + z²)/3", zero(X**2 + Z**2 - sp.Rational(2, 3) * R2 - (X**2 - 2 * Y**2 + Z**2) / 3))
check("基本6(3) 解がラプラス方程式を満たし、球面の上で V0(x + z)²/a² に等しい",
      zero(lap_xyz(u6)) and zero(sp.expand(u6 - V * (X + Z) ** 2 / a**2).subs(X**2, a**2 - Y**2 - Z**2)))
gx = GX
pp = np.linspace(0, 2 * pi, 200, endpoint=False)
mean6 = float(np.mean([(np.sqrt(1 - gx**2) * np.cos(q) + gx) ** 2 @ GW / 2 for q in pp]))
check("基本6(3) 中心の値 2V0/3 = 球面の上の平均（数値の積分）", u6.subs({X: 0, Y: 0, Z: 0}) == 2 * V / 3 and close(mean6, 2 / 3))
check("基本6 確かめ (a,0,0) で V0、(0,a,0) で0", sp.simplify(u6.subs({X: a, Y: 0, Z: 0})) == V and sp.simplify(u6.subs({X: 0, Y: a, Z: 0})) == 0)
check("基本6 確かめ 2次の部分は 1倍・3/2倍・6倍の和", zero(five[0] + sp.Rational(3, 2) * five[1] + 6 * five[4] - (X**2 - 2 * Y**2 + Z**2 + 6 * Z * X)))
check("基本6 誤り ∇²[V0(x + z)²/a²] = 4V0/a²", zero(lap_xyz(V * (X + Z) ** 2 / a**2) - 4 * V / a**2))


def harm_dim(l):
    ms = [X**i * Y**j * Z ** (l - i - j) for i in range(l + 1) for j in range(l + 1 - i)]
    ks_ = sp.symbols(f"k0:{len(ms)}")
    lp = sp.Poly(lap_xyz(sum(p * q for p, q in zip(ks_, ms))), X, Y, Z)
    eqs = [q for q in lp.coeffs() if q != 0]
    rk = sp.Matrix([[sp.diff(q, k) for k in ks_] for q in eqs]).rank() if eqs else 0
    return len(ms), rk, len(ms) - rk


check("基本6 もう一歩 3次式：係数10、条件3、解7。l = 0、1、2、3、4 で 2l + 1 個",
      harm_dim(3) == (10, 3, 7) and [harm_dim(l)[2] for l in range(5)] == [1, 3, 5, 7, 9])

# ══ 基本7　級数解法を試す ═══════════════════════════════
co1 = [sp.Integer(1), sp.Integer(0)]
co2 = [sp.Integer(0), sp.Integer(1)]
for k in range(0, 12):
    co1.append(-co1[k] / ((k + 1) * (k + 2)))
    co2.append(-sp.Integer(k) * co2[k] / (k + 2))
ser = lambda f, N_: sp.series(f, X, 0, N_).removeO()
check("基本7(1) 漸化式の係数 −1/2、1/24、−1/720 と cos x の展開",
      co1[2] == -half and co1[4] == sp.Rational(1, 24) and co1[6] == -sp.Rational(1, 720) and zero(sum(c * X**i for i, c in enumerate(co1[:12])) - ser(sp.cos(X), 12)))
check("基本7(2) 漸化式の係数 −1/3、1/5、−1/7 と arctan x の展開",
      co2[3] == -sp.Rational(1, 3) and co2[5] == sp.Rational(1, 5) and co2[7] == -sp.Rational(1, 7) and zero(sum(c * X**i for i, c in enumerate(co2[:12])) - ser(sp.atan(X), 12)))
yf = sp.Function("y")
check("基本7(2) ((1 + x²)y')' = (1 + x²)y'' + 2xy'、arctan x は解で y'(0) = 1",
      zero(sp.diff((1 + X**2) * yf(X).diff(X), X) - ((1 + X**2) * yf(X).diff(X, 2) + 2 * X * yf(X).diff(X)))
      and zero(sp.diff((1 + X**2) * sp.diff(sp.atan(X), X), X)) and sp.diff(sp.atan(X), X).subs(X, 0) == 1)
# 漸化式を、方程式に級数を直接入れて確かめる
aks = sp.symbols("a0:9")
yy = sum(c * X**i for i, c in enumerate(aks))
P1_ = sp.Poly(sp.expand(sp.diff(yy, X, 2) + yy), X)
P2_ = sp.Poly(sp.expand((1 + X**2) * sp.diff(yy, X, 2) + 2 * X * sp.diff(yy, X)), X)
check("基本7 級数を方程式に入れた x^k の係数（k = 0〜6）が、2つの漸化式と同じ",
      all(zero(P1_.coeff_monomial(X**k) - ((k + 2) * (k + 1) * aks[k + 2] + aks[k])) and zero(P2_.coeff_monomial(X**k) - (k + 1) * ((k + 2) * aks[k + 2] + k * aks[k])) for k in range(7)))
kk = sp.symbols("k", positive=True)
check("基本7(3) 比の極限：(ア) 0、(イ) x²", sp.limit(1 / ((kk + 1) * (kk + 2)), kk, sp.oo) == 0 and sp.limit(kk / (kk + 2), kk, sp.oo) == 1)
wc = sp.symbols("wc")  # 複素数まで広げた x
check("基本7(3) 1 + x² = 0 は x = ±i、原点から距離1", set(sp.solve(1 + wc**2, wc)) == {sp.I, -sp.I} and sp.Abs(sp.I) == 1)
check("基本7(4) arctan 1 = π/4 ≈ 0.785、(1/2)ln((1+x)/(1−x)) は x → 1 で発散、級数は x + x³/3 + x⁵/5",
      sp.atan(1) == sp.pi / 4 and shown(sp.pi / 4, "0.785") and sp.limit(sp.log((1 + X) / (1 - X)) / 2, X, 1, "-") == sp.oo
      and zero(ser(sp.log((1 + X) / (1 - X)) / 2, 7) - (X + X**3 / 3 + X**5 / 5)))
w = 1 / sp.sqrt(3)
p7 = w * (1 - sp.Rational(1, 9) + sp.Rational(1, 45) - sp.Rational(1, 189))
check("基本7 確かめ x = 1/√3 ≈ 0.5774 で x⁷ まで 0.5230、π/6 ≈ 0.5236、差は 0.001 より小さい",
      shown(w, "0.5774") and shown(p7, "0.5230") and zero(p7 - sum(co2[i] * w**i for i in range(8))) and shown(sp.pi / 6, "0.5236") and abs(float(p7 - sp.pi / 6)) < 0.001)
check("基本7 誤り k(k − 1) + 1 はどの k でも0にならない", all(k * (k - 1) + 1 != 0 for k in range(1000)))
tm7 = [float(co2[i]) * 2.0**i for i in (1, 3, 5, 7)]
check("基本7 誤り x = 2 の各項 2、−2.7、6.4、−18.3。arctan 2 ≈ 1.107", tm7[0] == 2 and shown(tm7[1], "-2.7") and shown(tm7[2], "6.4") and shown(tm7[3], "-18.3") and shown(sp.atan(2), "1.107"))
# もう一歩：1/(1 + x²) を x = 1 + s で展開した係数（2c_k + 2c_{k−1} + c_{k−2} = 0）の大きさから、収束半径を読む
ck = [0.5, -0.5]
for _ in range(1000):
    ck.append(-(2 * ck[-1] + ck[-2]) / 2)
rad = max(abs(q) ** (1 / (i + 998)) for i, q in enumerate(ck[998:1002])) ** -1
check("基本7 もう一歩 x = 1 から ±i までの距離 √2（級数の係数からも）、x = 1/2 から1までの距離 1/2", close(abs(1 - 1j), math.sqrt(2)) and close(rad, math.sqrt(2), 2e-3) and 1 - half == half)

# ══ 基本8　いちばんよく真似る2次式 ══════════════════════════
Pl = lambda l: sp.legendre(l, X)
check("基本8 問題文の P2、P4 の式と、直交性・2/(2l + 1)",
      zero(Pl(2) - (3 * X**2 - 1) / 2) and zero(Pl(4) - (35 * X**4 - 30 * X**2 + 3) / 8)
      and all(sp.integrate(sp.expand(Pl(i) * Pl(j)), (X, -1, 1)) == (sp.Rational(2, 2 * i + 1) if i == j else 0) for i in (0, 1, 2, 4) for j in (0, 1, 2, 4)))
check("基本8(1) x⁴ = (8/35)P4 + (4/7)P2 + (1/5)P0", zero(sp.Rational(8, 35) * Pl(4) + sp.Rational(4, 7) * Pl(2) + sp.Rational(1, 5) - X**4))
q0, q1, q2 = sp.symbols("q0 q1 q2", real=True)
J = lambda p: sp.integrate(sp.expand((X**4 - p) ** 2), (X, -1, 1))
Jb = J(q0 * Pl(0) + q1 * Pl(1) + q2 * Pl(2))
check("基本8(2) J = (8/35)²·2/9 + (4/7 − b2)²·2/5 + b1²·2/3 + (1/5 − b0)²·2",
      zero(Jb - (sp.Rational(8, 35) ** 2 * sp.Rational(2, 9) + (sp.Rational(4, 7) - q2) ** 2 * sp.Rational(2, 5) + q1**2 * sp.Rational(2, 3) + (sp.Rational(1, 5) - q0) ** 2 * 2)))
Jc = J(q0 + q1 * X + q2 * X**2)
so = sp.solve([sp.diff(Jc, q) for q in (q0, q1, q2)], (q0, q1, q2))
check("基本8(2) ふつうの最小化（微分して0）でも p = (6/7)x² − 3/35、J = 128/11025 ≈ 0.0116",
      so == {q0: -sp.Rational(3, 35), q1: 0, q2: sp.Rational(6, 7)} and Jc.subs(so) == sp.Rational(128, 11025) and shown(sp.Rational(128, 11025), "0.0116"))
p8 = sp.Rational(6, 7) * X**2 - sp.Rational(3, 35)
rt = sorted(float(q) for q in sp.Poly(Pl(4), X).nroots())
check("基本8(3) P4 の0点 ±0.340、±0.861 で x⁴ = p", shown(rt[2], "0.340") and shown(rt[3], "0.861") and all(abs(q**4 - (6 / 7 * q * q - 3 / 35)) < 1e-9 for q in rt))
check("基本8 図1 の点の位置 0.33998、0.86114", close(rt[2], 0.33998, 2e-5) and close(rt[3], 0.86114, 2e-5))
check("基本8(3) p(0) = −3/35 ≈ −0.086、p(1) = 27/35 ≈ 0.771、端の差 8/35 ≈ 0.229",
      shown(p8.subs(X, 0), "-0.086") and p8.subs(X, 1) == sp.Rational(27, 35) and shown(sp.Rational(27, 35), "0.771") and 1 - p8.subs(X, 1) == sp.Rational(8, 35) and shown(sp.Rational(8, 35), "0.229"))
dg = lambda q: float((X**4 - p8).subs(X, q))
check("基本8(3) 差の符号：中央で正（p が下）、中ほどで負（p が上）、端で正", dg(0) > 0 and dg(0.6) < 0 and dg(1) > 0)
xs = np.linspace(-1, 1, 2001)
check("基本8(3) 差の大きさは、区間の全体で 8/35 以下", np.max(np.abs(xs**4 - (6 / 7 * xs**2 - 3 / 35))) <= 8 / 35 + 1e-12)
check("基本8(3) p = 0 なら J = 2/9 ≈ 0.222、約19倍", J(0) == sp.Rational(2, 9) and shown(sp.Rational(2, 9), "0.222") and shown(sp.Rational(2, 9) / sp.Rational(128, 11025), "19"))
check("基本8 確かめ 8 + 20 + 7 = 35、∫x⁴ = ∫p = 2/5", sp.Rational(8 + 20 + 7, 35) == 1 and sp.integrate(X**4, (X, -1, 1)) == sp.integrate(p8, (X, -1, 1)) == sp.Rational(2, 5))
check("基本8 誤り p = x² の J = 16/315 ≈ 0.0508（4倍をこえる）", J(X**2) == sp.Rational(16, 315) and shown(sp.Rational(16, 315), "0.0508") and sp.Rational(16, 315) > 4 * sp.Rational(128, 11025))

# ══ 基本9　赤道が暖かく、極が冷たい球 ════════════════════════
cx = sp.cos(th)
P2t = (3 * cx**2 - 1) / 2
u9 = 10 - 40 * (r / a) ** 2 * P2t
check("基本9(1) 表面 −30 + 60sin²θ = 10 − 40P2、中の式はラプラス方程式を満たす",
      sp.simplify(u9.subs(r, a) - (-30 + 60 * sp.sin(th) ** 2)) == 0 and sp.simplify(lap_sph(u9)) == 0)
check("基本9(2) 中心 10 ℃、r = a/2 で軸の上 0 ℃、赤道面 15 ℃", u9.subs(r, 0) == 10 and u9.subs({r: a / 2, th: 0}) == 0 and u9.subs({r: a / 2, th: sp.pi / 2}) == 15)
surf = lambda q: 30 - 60 * q**2
check("基本9(2) 赤道から緯度30度までの帯は面積の半分、温度は 15〜30 ℃", close(quad(lambda q: 0 * q + 1, -0.5, 0.5) / 2, 0.5) and surf(0.5) == 15 and surf(0) == 30)
zz, s9 = sp.symbols("z_ s_", real=True)
check("基本9(3) u = 10 − (40/a²)(z² − s²/2)", sp.simplify((10 - 40 / a**2 * (zz**2 - s9**2 / 2)).subs({zz: r * cx, s9: r * sp.sin(th)}) - u9) == 0)
check("基本9(3) 10 ℃ の線：cosθ = ±1/√3、θ ≈ 54.7°・125.3°", shown(math.degrees(math.acos(1 / math.sqrt(3))), "54.7") and shown(180 - math.degrees(math.acos(1 / math.sqrt(3))), "125.3"))
check("基本9(3) 0 ℃ の線：z = ±a/2（軸の上）と、表面の 45°・135°", all(sp.simplify(u9.subs(q)) == 0 for q in ({r: a / 2, th: 0}, {r: a, th: sp.pi / 4}, {r: a, th: 3 * sp.pi / 4})))
check("基本9(3) ∂u/∂r(a) = −(80/a)P2、赤道で正（熱が入る）、極で負（熱が出る）",
      sp.simplify(sp.diff(u9, r).subs(r, a) + 80 / a * P2t) == 0 and sp.diff(u9, r).subs({r: a, th: sp.pi / 2}) == 40 / a and sp.diff(u9, r).subs({r: a, th: 0}) == -80 / a)
check("基本9(3) ∫P2 dx = 0（入る熱と出る熱が等しい）", sp.integrate(Pl(2), (X, -1, 1)) == 0)
gu = lambda s, q: (40 * s, -80 * q)  # ∇u（a = 1）の (s, z) 成分
flow = lambda k, q: math.sqrt(k / q)
kf = 0.3
dsdz = (flow(kf, 0.5 + 1e-6) - flow(kf, 0.5 - 1e-6)) / 2e-6
check("基本9 図1 熱の流れの線 s²z = 一定 は、熱の流れの向き −∇u にそう", close(dsdz, gu(flow(kf, 0.5), 0.5)[0] / gu(flow(kf, 0.5), 0.5)[1], 1e-6))
check("基本9 図1 流れの線の両端は球の表面の上（0.1392→0.9231、0.3420→0.7841）", all(abs((1 - p * p) * p - (1 - q * q) * q) < 3e-4 for p, q in ((0.1392, 0.9231), (0.3420, 0.7841))))
check("基本9 確かめ 平均 10 ℃、帯 25 ℃、残り −5 ℃（x² の平均 1/12、7/12）",
      close(quad(surf, -1, 1) / 2, 10) and close(quad(surf, 0, 0.5) * 2, 25) and close(quad(surf, 0.5, 1) * 2, -5) and close(quad(lambda q: q**2, 0, 0.5) * 2, 1 / 12) and close(quad(lambda q: q**2, 0.5, 1) * 2, 7 / 12))
check("基本9 誤り θ についての平均は 0 ℃、∇²r² = 6", close(quad(lambda q: -30 + 60 * np.sin(q) ** 2, 0, pi) / pi, 0, 1e-9) and sp.simplify(lap_sph(r**2)) == 6)
check("基本9 もう一歩 −30 + 60cos²θ = −10 + 40P2（中心 −10 ℃）", sp.simplify(-30 + 60 * cx**2 - (-10 + 40 * P2t)) == 0)

# ══ 基本10　端ほど濃く帯電した棒 ═══════════════════════════
rod10 = lambda f: quad(lambda q: -q * f(q), -1, 0) + quad(lambda q: q * f(q), 0, 1)  # 線電荷密度 Q|z|/a²（a = Q = 1）で足す
check("基本10 全電荷は Q", close(rod10(lambda q: 0 * q + 1), 1))
check("基本10(1) 数値積分と −(z/a²)ln(1 − a²/z²)（a = 1、z = 1.5、2、5）", all(close(rod10(lambda q: 1 / (p - q)), -p * math.log(1 - 1 / p**2), 1e-9) for p in (1.5, 2, 5)))
zq, zp = sp.symbols("zq zp", positive=True)
check("基本10(1) 組の和 1/(z−z') + 1/(z+z') = 2z/(z²−z'²)、−ln(z²−z'²) の微分は 2z'/(z²−z'²)",
      zero(1 / (zq - zp) + 1 / (zq + zp) - 2 * zq / (zq**2 - zp**2)) and zero(sp.diff(-sp.log(zq**2 - zp**2), zp) - 2 * zp / (zq**2 - zp**2)))
T = sp.symbols("T", positive=True)
check("基本10(2) −(1/T²)ln(1 − T²) = 1 + T²/2 + T⁴/3 + …（T = a/z）", zero(sp.series(-sp.log(1 - T**2) / T**2, T, 0, 6).removeO() - (1 + T**2 / 2 + T**4 / 3)))
check("基本10(2) Q_l/Q = 2a^l/(l+2)（偶数の l）、0（奇数の l）",
      all(sp.simplify((1 + (-1) ** l) * sp.integrate(zq**l * zq / a**2, (zq, 0, a)) - (2 * a**l / (l + 2) if l % 2 == 0 else 0)) == 0 for l in range(7)))


def ratio(rr, thv):
    """r = rr（a = 1）、角 thv での、点電荷のポテンシャルに対する比（直接の積分）"""
    s0, z0 = rr * math.sin(thv), rr * math.cos(thv)
    return rr * rod10(lambda q: 1 / np.sqrt(s0**2 + (z0 - q) ** 2))


serR = lambda rr, thv, lm: sum(2 * rr ** (-l) / (l + 2) * Pn(l, math.cos(thv)) for l in range(0, lm + 1, 2))
check("基本10(2) 斜めの点（r = 2a、θ = 0.7）でも、展開（l ≤ 40）が直接の積分と合う", close(serR(2, 0.7, 40), ratio(2, 0.7), 1e-9))
check("基本10(3) A：1 + 1/8 = 1.125、4ln(4/3) ≈ 1.151（ln(4/3) ≈ 0.2877）、差は 0.03 より小さい",
      close(serR(2, 0, 2), 1.125) and shown(sp.log(sp.Rational(4, 3)), "0.2877") and shown(4 * sp.log(sp.Rational(4, 3)), "1.151") and shown(4 * 0.2877, "1.151")
      and close(ratio(2, 0), 4 * math.log(4 / 3)) and 0 < 4 * math.log(4 / 3) - 1.125 < 0.03)
check("基本10(3) B：1 − 1/16 = 0.9375、本当の値 4(√5 − 2) ≈ 0.944", close(serR(2, pi / 2, 2), 0.9375) and close(ratio(2, pi / 2), 4 * (math.sqrt(5) - 2)) and shown(4 * (sp.sqrt(5) - 2), "0.944"))
s10 = sp.symbols("s10", positive=True)
check("基本10(3) 1/(2a−s) + 1/(2a+s) = 4a/(4a²−s²) > 1/a", zero(1 / (2 * a - s10) + 1 / (2 * a + s10) - 4 * a / (4 * a**2 - s10**2)) and all(4 / (4 - q * q) > 1 for q in np.linspace(0.01, 1, 50)))
check("基本10 確かめ P4 まで：A 1.146、B 0.945（P4(0) = 3/8）",
      sp.legendre(4, 0) == sp.Rational(3, 8) and shown(1 + sp.Rational(1, 8) + sp.Rational(1, 48), "1.146") and shown(1 - sp.Rational(1, 16) + sp.Rational(1, 128), "0.945"))
bt = [2 * 2.0**l / (l + 2) * Pn(l, 0.0) for l in (0, 2, 4, 6)]
check("基本10 誤り r = a/2、θ = π/2 の項 1、−1、2、−5", np.allclose(bt, [1, -1, 2, -5]))
check("基本10 誤り 絶対値を落とした Qz/a² では全電荷0、最初の項は 2Qa/(3z²)",
      sp.integrate(T, (T, -1, 1)) == 0 and sp.integrate(T * T, (T, -1, 1)) == sp.Rational(2, 3) and close(1e4**2 * quad(lambda q: q / (1e4 - q), -1, 1), 2 / 3, 1e-6))
check("基本10 もう一歩 Q_2/Q：一様な棒は a²/3 で A は 1.083、両端の2点は a² で 1.25（P2 まで）",
      sp.integrate(T * T, (T, -1, 1)) / 2 == sp.Rational(1, 3) and shown(1 + sp.Rational(1, 12), "1.083") and 1 + 1 / 4 == 1.25)

# ══ 原稿との照らし合わせ（本文に書いた数が、原稿にあるか） ═══════════════
need = {
    "kihon02-ans.typ": ["0.684 U_0", "0.316 U_0"],
    "kihon03-ans.typ": ["0.242", "0.121", "0.208", "0.220", "0.108", "0.104", "45%"],
    "kihon04-ans.typ": ["2.509", "0.399", "0.199"],
    "kihon05-ans.typ": ["0.707", "0.891"],
    "kihon07-ans.typ": ["0.5230", "0.5236", "1.107", "0.785"],
    "kihon08-ans.typ": ["128 \\/ 11025", "0.0116", "0.222", "16 \\/ 315", "0.0508", "0.771", "0.229", "0.086"],
    "kihon09-ans.typ": ["54.7", "125.3", "25~℃", "$-5$~℃"],
    "kihon10-ans.typ": ["1.125", "1.151", "0.9375", "1.146", "0.945", "0.944", "1.083", "1.25"],
}
for f, ws in need.items():
    tx = (HERE / f).read_text()
    check(f"原稿 {f} に、検算した値 {'、'.join(ws)} がある", all(q in tx for q in ws))
times = [int(re.search(r"time: \[(\d+)分\]", (HERE / f"kihon{i:02d}.typ").read_text())[1]) for i in range(1, 11)]
check(f"基本の目安 {times}、合計 {sum(times)} 分", len(times) == 10 and 150 <= sum(times) <= 200)

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
