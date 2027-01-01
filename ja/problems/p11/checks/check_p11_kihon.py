#!/usr/bin/env python3
"""問題集 第11巻「粒子から場へ」基本1〜10 の検算（甲）。
問題文・解説・確かめ・よくある誤り・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と数値
（おもりの列の運動を細かい刻みで追う計算、波動方程式の数値計算、級数の和、固有値、山の数え上げ）で確かめる。
書式は problems/p01/checks/check_p01_kihon.py と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p11/checks/check_p11_kihon.py"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp

ok_all = True
pi = math.pi


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(a - b)) == 0


def close(a, b, tol=1e-9):
    return abs(float(a) - float(b)) <= tol * max(1.0, abs(float(b)))


def shown(exact, text):
    """解説に書いた丸めた値 text（文字列）が、丸める前の値 exact を同じけた数で四捨五入したものか"""
    v = Decimal(str(sp.N(sp.sympify(exact), 30)))
    return v.quantize(Decimal(text), rounding=ROUND_HALF_UP) == Decimal(text)


R = sp.Rational
x, t, s = sp.symbols("x t s", real=True)
a, k, m, k1, k2, S, rho, v, L, h, b, p = sp.symbols("a k m k1 k2 S rho v L h b p", positive=True)

# ── 基本1　隣の隣ともつながった列 ─────────────────────────
# ポテンシャルエネルギーから力を出し、運動方程式と比べる
U = sp.symbols("u0:7", real=True)
V = sum(k1 * (U[i + 1] - U[i])**2 / 2 for i in range(6)) + sum(k2 * (U[i + 2] - U[i])**2 / 2 for i in range(5))
check("基本1(1) 運動方程式の右辺（ばねのエネルギーを u_n で微分して照合）",
      eq(-sp.diff(V, U[3]), k1 * (U[4] - 2 * U[3] + U[2]) + k2 * (U[5] - 2 * U[3] + U[1])))
hh = sp.symbols("hh", positive=True)
f = sp.Function("f")
ser = sp.series(sp.sin(k * (x + hh)) - 2 * sp.sin(k * x) + sp.sin(k * (x - hh)), hh, 0, 4).removeO()
check("基本1(1) 間隔 h の2階差分 ≈ h² ∂²u/∂x²（sin kx で）", eq(ser, hh**2 * sp.diff(sp.sin(k * x), x, 2)))
om2 = (2 * k1 * (1 - sp.cos(k * a)) + 2 * k2 * (1 - sp.cos(2 * k * a))) / m
check("基本1(1) 波長が長い極限で ω²/k² = (k1 + 4k2)a²/m", eq(sp.limit(om2 / k**2, k, 0), (k1 + 4 * k2) * a**2 / m))
# 数値：輪につないだ400個の列の固有値で、いちばん長い波の速さを求める
Nn, m_, a_, k1_, k2_ = 400, 0.010, 0.020, 80.0, 5.0


def speed(k1v, k2v):
    M = np.zeros((Nn, Nn))
    for i in range(Nn):
        for d, kk in ((1, k1v), (2, k2v)):
            j = (i + d) % Nn
            M[i, i] += kk; M[j, j] += kk; M[i, j] -= kk; M[j, i] -= kk
    w2 = np.linalg.eigvalsh(M / m_)
    return math.sqrt(w2[1]) / (2 * pi / (Nn * a_))


check("基本1(3) 400個の輪の固有値から v = 2.0 m/s、k2 をはずすと約 1.8 m/s（差 0.1% 以下）",
      abs(speed(k1_, k2_) - 2.0) < 2e-3 and abs(speed(k1_, 0.0) - math.sqrt(3.2)) < 2e-3)
check("基本1(3) 0.020√(100/0.010) = 2.0、0.020√(80/0.010) = √3.2 ≈ 1.8", close(0.020 * math.sqrt(100 / 0.010), 2.0) and close(0.020 * math.sqrt(80 / 0.010), math.sqrt(3.2)) and shown(sp.sqrt(R(32, 10)), "1.8"))
dl = sp.symbols("delta", positive=True)
pos = {i: i * (a + dl) for i in range(-6, 8)}  # 一様に伸ばした列。切り口は 0 と 1 のあいだ
cut = [(i, j) for d in (1, 2) for i in range(-6, 8 - d) for j in (i + d,) if i <= 0 < j]
force = sum((k1 if j - i == 1 else k2) * (pos[j] - pos[i] - (j - i) * a) for i, j in cut)
check("基本1(2) 切り口を横切る本数は k1 が1本、k2 が2本。力の合計 (k1 + 4k2)δ",
      [j - i for i, j in cut].count(1) == 1 and [j - i for i, j in cut].count(2) == 2 and eq(force, (k1 + 4 * k2) * dl))
check("基本1 確かめ（極限）k1 = 0 なら a√(4k2/m) = 2a√(k2/m)", eq(a * sp.sqrt(4 * k2 / m), 2 * a * sp.sqrt(k2 / m)))
check("基本1 誤り：k1 + k2 なら 1.84 m/s、k1 + 2k2 なら 1.9 m/s", shown(R(2, 100) * sp.sqrt(8500), "1.84") and shown(R(2, 100) * sp.sqrt(9000), "1.9"))
jj = sp.symbols("j", positive=True, integer=True)
kj = sp.symbols("k_j", positive=True)
check("基本1 もう一歩：j 個先のばねは v² に j²k_j a²/m を加える", eq(sp.limit(2 * kj * (1 - sp.cos(jj * k * a)) / m / k**2, k, 0), jj**2 * kj * a**2 / m))

# ── 基本2　弦をつまむ指の力 ───────────────────────────
F = S * h * (1 / p + 1 / (L - p))
check("基本2(1) F = ShL/(p(L − p))", eq(F, S * h * L / (p * (L - p))))
# 本当の角で計算した力との差は、傾きの2乗の小ささ
Sn, Ln, hn = 80.0, 0.64, 4.0e-3
for q in (0.32, 0.128):
    exact = Sn * (math.sin(math.atan(hn / q)) + math.sin(math.atan(hn / (Ln - q))))
    ap = Sn * hn * Ln / (q * (Ln - q))
    check(f"基本2(1) 数値：p = {q} m で、正確な角の力との差は 0.1% 以下", abs(exact - ap) / ap < 1e-3)
h1 = sp.symbols("h1", positive=True)
W = sp.integrate(S * L / (p * (L - p)) * h1, (h1, 0, h))
Upot = sp.integrate(S / 2 * (h / p)**2, (x, 0, p)) + sp.integrate(S / 2 * (h / (L - p))**2, (x, p, L))
check("基本2(2) 指の仕事 = 密度の積分 = Sh²L/(2p(L − p)) = Fh/2", eq(W, S * h**2 * L / (2 * p * (L - p))) and eq(Upot, W) and eq(W, F * h / 2))
num = {S: 80, L: R(64, 100), h: R(4, 1000)}
Fc, Fe = [F.subs(p, q).subs(num) for q in (L / 2, L / 5)]
check("基本2(3) 中央 2.0 N・4.0 mJ", Fc == 2 and Fc * R(4, 1000) / 2 == R(4, 1000))
check("基本2(3) L/5 で 3.125 N（≈3.1）・6.25 mJ（≈6.3）", Fe == R(25, 8) and shown(Fe, "3.1") and Fe * R(4, 1000) / 2 == R(625, 100000) and shown(Fe * 2, "6.3"))
check("基本2(3) p(L − p) = 4L²/25、F = 25Sh/(4L)", eq((L / 5) * (L - L / 5), 4 * L**2 / 25) and eq(F.subs(p, L / 5), 25 * S * h / (4 * L)))
check("基本2(4) p(L − p) = L²/4 − (p − L/2)²、最小の F/h は 4S/L = 500 N/m、L/5 では約 780 N/m",
      eq(p * (L - p), L**2 / 4 - (p - L / 2)**2) and eq((F / h).subs(p, L / 2), 4 * S / L) and (4 * S / L).subs(num) == 500 and Fe / R(4, 1000) == R(3125, 4) and round(3125 / 4, -1) == 780)
qs = np.linspace(0.01, 0.63, 621)
stiff = Sn * Ln / (qs * (Ln - qs))
check("基本2(4) 数値：F/h は中央で最小", abs(qs[stiff.argmin()] - 0.32) < 1e-9)
check("基本2(4) 端に近いと、長いほうの縦の成分は減り、短いほうの増え方のほうが大きい", all((1 / q - 1 / .32) > (1 / .32 - 1 / (.64 - q)) > 0 for q in (.05, .128, .25, .31)))
check("基本2 確かめ（極限）p → 0 で (F/h)·p → S", eq(sp.limit(F / h * p, p, 0), S))
check("基本2 誤り：Fh = 8.0 mJ、2S = 160 N", Fc * 4 == 8 and 2 * 80 == 160)


# ── 基本3　片側へだけ進む山を作る ─────────────────────────
def tri(X):
    return np.maximum(0.0, 1 - np.abs(X))


def dtri(X):
    return np.where((X > -1) & (X < 0), 1.0, 0.0) - np.where((X > 0) & (X < 1), 1.0, 0.0)


def evolve(u0, w0, X, T, dx):
    """波動方程式（v = 1）を、刻み dt = dx の差分（ダランベールの解に対して誤差のない刻み）で追う"""
    u_prev = u0.copy()
    u = 0.5 * (np.roll(u0, 1) + np.roll(u0, -1)) + dx * w0
    for _ in range(int(round(T / dx)) - 1):
        u, u_prev = np.roll(u, 1) + np.roll(u, -1) - u_prev, u
    return u


dx = 1 / 400
X = np.arange(-6, 6, dx)
uR = evolve(tri(X), -dtri(X), X, 2.0, dx)
check("基本3(1) 数値：w0 = −v u0' なら右へだけ進む（時刻 2b/v、左に残らない）", np.max(np.abs(uR - tri(X - 2))) < 5e-3 and np.max(np.abs(uR[X < 0.9])) < 5e-3)
uH = evolve(tri(X), -0.5 * dtri(X), X, 2.0, dx)
check("基本3(2) 数値：半分の速度なら 3/4 が右、1/4 が左（x = 2b に 3h/4、x = −2b に h/4）",
      np.max(np.abs(uH - (.75 * tri(X - 2) + .25 * tri(X + 2)))) < 5e-3 and abs(uH[np.argmin(abs(X - 2))] - .75) < 5e-3 and abs(uH[np.argmin(abs(X + 2))] - .25) < 5e-3)
uL = evolve(tri(X), dtri(X), X, 2.0, dx)
check("基本3(3) 数値：w0 = +v u0' なら左へだけ進む", np.max(np.abs(uL - tri(X + 2))) < 5e-3)
g = sp.Function("g")
u3 = g(x - v * t)
check("基本3(1) ∂/∂t u0(x − vt) は t = 0 で −v u0'(x)", eq(sp.diff(u3, t).doit().subs(t, 0).doit(), -v * sp.diff(g(x), x)))
check("基本3(1) グラフ：−b<x<0 で −vh/b、0<x<b で +vh/b", list(-dtri(np.array([-1.5, -.5, .5, 1.5]))) == [0, -1, 1, 0])
fp, gp, U0, cc = sp.symbols("fp gp U0 c", real=True)
sol = sp.solve([fp + gp - U0, -fp + gp + cc * U0], [fp, gp])
check("基本3 確かめ：w0 = −c v u0' なら右へ (1+c)/2、左へ (1−c)/2。c = 1/2 で 3/4 と 1/4、c = 0 で半分ずつ",
      eq(sol[fp], (1 + cc) / 2 * U0) and eq(sol[gp], (1 - cc) / 2 * U0) and sol[fp].subs(cc, R(1, 2)) == R(3, 4) * U0 and sol[gp].subs(cc, R(1, 2)) == U0 / 4)
check("基本3 確かめ：静か（1/2, 1/2）と(1)（1, 0）の平均が（3/4, 1/4）", ((R(1, 2) + 1) / 2, (R(1, 2) + 0) / 2) == (R(3, 4), R(1, 4)))
check("基本3 誤り：+v u0' では右の斜面が下向き（−vh/b）", dtri(np.array([.5]))[0] == -1)

# ── 基本4　2か所の記録から、波を言い当てる ──────────────────
f4, d4, T4 = 50.0, 0.30, 0.020


def lag(v_, sgn):
    """進む向き sgn（+1 右、−1 左）、速さ v_ の正弦波で、B の山が A の山（時刻0）の何秒あとに現れるか（0〜T）を、記録を作って読む"""
    tt = np.linspace(0, T4, 200001)[:-1]
    uB = np.cos(sgn * 2 * pi * f4 / v_ * d4 - 2 * pi * f4 * tt)  # A では cos(ωt) で、山は時刻0
    return tt[uB.argmax()]


rgt = [d4 / (0.005 + 0.020 * n) for n in range(3)]
lft = [d4 / (0.015 + 0.020 * n) for n in range(3)]
check("基本4(1) 右へ 60、12、約 6.7 m/s。どれも B の山は 5.0 ms あと", close(rgt[0], 60) and close(rgt[1], 12) and shown(rgt[2], "6.7") and all(abs(lag(q, 1) - .005) < 2e-7 for q in rgt))
check("基本4(1) 左へ 20、約 8.6、約 5.5 m/s。どれも B の山は 5.0 ms あと", close(lft[0], 20) and shown(lft[1], "8.6") and shown(lft[2], "5.5") and all(abs(lag(q, -1) - .005) < 2e-7 for q in lft))
okR = [d4 * f4 / n for n in np.arange(.25, 3.2, 1.0)]
check("基本4(1) ほかの速さは合わない（右へは d/v = T/4 + nT、左へは 3T/4 + nT だけ）", close(okR[0], 60) and close(okR[1], 12) and abs(lag(30, 1) - .005) > 1e-3 and abs(lag(60, -1) - .005) > 1e-3)
check("基本4(2) v = √(36/0.010) = 60 m/s、λ = 1.2 m、d/λ = 1/4。左へ 60 m/s では合わない", close(math.sqrt(36 / .010), 60) and close(60 / 50, 1.2) and close(.30 / 1.2, .25) and abs(lag(60, -1) - .015) < 2e-7)


def rule_ok(d, lam):
    """d と λ で、規則（B の山が A の山のあと半周期以内なら右、前の半周期以内なら左）が左右両方で正しいか"""
    out = []
    for sgn in (1, -1):
        q = (sgn * d / lam) % 1.0  # 周期を1としたおくれ
        if abs(q - .5) < 1e-9 or q < 1e-9:
            return False
        out.append((q < .5) == (sgn > 0))
    return all(out)


lams = np.concatenate(([1.2], np.linspace(1.2, 30, 5761)))
check("基本4(3) d < 0.60 m なら λ ≥ 1.2 m のどの波でも規則は正しい", all(rule_ok(d, lam) for d in (.05, .3, .59, .5999) for lam in lams))
check("基本4(3) d ≥ 0.60 m なら、波長 2d（≥ 1.2 m）の波で決まらない", all(2 * d >= 1.2 - 1e-12 and not rule_ok(d, 2 * d) for d in (.60, .7, .9, 1.5, 3.0)))
check("基本4(3) kd が π と 2π のあいだだと、逆の答えになる（d = 0.90 m、λ = 1.2 m）", not rule_ok(.90, 1.2))
check("基本4 確かめ：60 m/s で kx = π/2（5.0 ms）、20 m/s で λ = 0.40 m、kx = 3π/2（15 ms）", close(2 * pi / 1.2 * .3, pi / 2) and close(20 / 50, .40) and close(2 * pi / .40 * .3, 3 * pi / 2) and close(.75 * T4, .015))
check("基本4 誤り：張力 4.0 N なら v = 20 m/s（左へ進む波になる）", close(math.sqrt(4.0 / .010), 20))
check("基本4 図2：線の端 (0→5)、(0→25)、(25→40)、(5→40) ms の速さは 60、12、20、8.6 m/s", close(.3 / .005, 60) and close(.3 / .025, 12) and close(.3 / .015, 20) and shown(.3 / .035, "8.6"))

# ── 基本5　弦に軽く触れて鳴らす ────────────────────────
An = lambda n: 8 / (n**2 * pi**2) * math.sin(n * pi / 2)
xs = np.linspace(0, 1, 2401)
dst = lambda fx, n: 2 * np.trapezoid(fx * np.sin(n * pi * xs), xs)
plk = np.where(xs <= .5, 2 * xs, 2 - 2 * xs)
check("基本5 与えた A_n は、中央をつまんだ三角のフーリエ係数（数値積分）", all(abs(dst(plk, n) - An(n)) < 1e-5 for n in range(1, 12)))
keep = [n for n in range(1, 30) if abs(math.sin(n * pi / 3)) < 1e-9 and abs(An(n)) > 1e-12]
check("基本5(1) 残る n は 3, 9, 15,…、330・990・1650 Hz、|A9/A3| = 1/9", keep[:3] == [3, 9, 15] and [110 * n for n in keep[:3]] == [330, 990, 1650] and close(abs(An(9) / An(3)), 1 / 9))
zig = np.interp(xs, [0, 1 / 6, 1 / 2, 5 / 6, 1], [0, -1 / 9, 1 / 9, -1 / 9, 0])
check("基本5(2) ジグザグ（頂点 −h/9, +h/9, −h/9、節 L/3・2L/3）のフーリエ係数は、残ったモードの A_n とちょうど同じ",
      all(abs(dst(zig, n) - (An(n) if n % 3 == 0 else 0)) < 1e-5 for n in range(1, 40)) and abs(np.interp(1 / 3, xs, zig)) < 1e-9 and abs(np.interp(2 / 3, xs, zig)) < 1e-9)
check("基本5(2) sin(3mπ/2) = −sin(mπ/2)（m = 1, 3, 5, 7：1,−1,1,−1 と −1,1,−1,1）",
      [round(math.sin(q * pi / 2)) for q in (1, 3, 5, 7)] == [1, -1, 1, -1] and [round(math.sin(3 * q * pi / 2)) for q in (1, 3, 5, 7)] == [-1, 1, -1, 1])
mm = sp.symbols("mm", integer=True)
check("基本5(2) sin(mπx/L) は x = L について点対称：sin(mπ(2L − x)/L) = −sin(mπx/L)", sp.simplify(sp.expand_trig(sp.sin(mm * sp.pi * (2 * L - x) / L)) + sp.sin(mm * sp.pi * x / L)) == 0)
check("基本5(3) 傾き 2h/L と (h/9)/(L/6) = 2h/(3L)、エネルギー 1/9", eq((h / 9) / (L / 6), 2 * h / (3 * L)) and eq(((h / 9) / (L / 6))**2 / (2 * h / L)**2, R(1, 9)))
nn = np.arange(1, 200001)
En = (nn * 8 / (nn**2 * pi**2) * np.sin(nn * pi / 2))**2
check("基本5 確かめ：モードごとの和でも 1/9、中央の値は級数で h/9", abs(En[2::3].sum() / En.sum() - 1 / 9) < 1e-5 and abs(sum(An(n) * math.sin(n * pi / 2) for n in range(3, 60001, 3)) - 1 / 9) < 1e-5)
check("基本5 確かめ：1 + 1/9 + 1/25 + … = π²/8", eq(sp.summation(1 / (2 * mm + 1)**2, (mm, 0, sp.oo)), sp.pi**2 / 8))
p13 = np.where(xs <= 1 / 3, 3 * xs, 1.5 * (1 - xs))
check("基本5(4) L/3 をつまむと、3の倍数のモードは 0、ほかは 0 でない（n = 1, 2, 4, 5）", all(abs(dst(p13, n)) < 1e-9 for n in (3, 6, 9, 12)) and all(abs(dst(p13, n)) > 1e-3 for n in (1, 2, 4, 5)))
check("基本5(4) A_n ∝ sin(nπ/3)/n²", all(abs(dst(p13, n) / dst(p13, 1) - math.sin(n * pi / 3) / math.sin(pi / 3) / n**2) < 1e-5 for n in range(1, 9)))
check("基本5 誤り：n = 3 だけで全体の約 0.09 倍（(1/9)/(π²/8)）、1/81 ≈ 0.012", shown(R(1, 9) / (sp.pi**2 / 8), "0.09") and shown(R(1, 81), "0.012") and abs(En[2] / En.sum() - 8 / (9 * pi**2)) < 1e-4)
check("基本5 誤り：A6 = 0（660 Hz はない）、高さの2乗は 1/81、E3/E1 = 1/9", abs(An(6)) < 1e-15 and R(1, 9)**2 == R(1, 81) and close((3 * An(3))**2 / An(1)**2, 1 / 9))

# ── 基本6　弦がまっすぐになった一瞬 ──────────────────────
u6 = lambda X_, T: tri(X_ - T) - tri(X_ + T)
e_ = 1e-6
Xq = np.array([-.8, -.5, -.2, .2, .5, .8])
check("基本6(1) 数値：時刻0の速度は左半分 −2vh/b、右半分 +2vh/b、外は 0", np.allclose((u6(Xq, e_) - u6(Xq, -e_)) / (2 * e_), [-2, -2, -2, 2, 2, 2]) and np.allclose((u6(np.array([-1.5, 1.5]), e_)), 0))
check("基本6(1) 1つの山だけなら ∓vh/b（ちょうど半分）", np.allclose((tri(Xq - e_) - tri(Xq + e_)) / (2 * e_), [-1, -1, -1, 1, 1, 1]))


def energy(fun, T, n=600000):
    """S = ρ = v = h = b = 1 でのエネルギー（運動、ポテンシャル）を、差分で数値積分"""
    Xg = np.linspace(-6, 6, n + 1) + 1e-7
    d = 1e-6
    ut = (fun(Xg, T + d) - fun(Xg, T - d)) / (2 * d)
    ux = (fun(Xg + d, T) - fun(Xg - d, T)) / (2 * d)
    return .5 * np.sum(ut**2) * 12 / n, .5 * np.sum(ux**2) * 12 / n


K0, U0_ = energy(u6, -3.0)
K1, U1 = energy(u6, 0.0)
check("基本6(2) 出会う前は K = U = 2（1つの山 2Sh²/b、合わせて 4Sh²/b）、時刻0は K = 4、U = 0", all(abs(q - r) < 1e-3 for q, r in ((K0, 2), (U0_, 2), (K1, 4), (U1, 0))))
u6b = lambda X_, T: tri(X_ - T) + tri(X_ + T)
K2, U2 = energy(u6b, 0.0)
check("基本6(3) 同じ向きなら時刻0は高さ 2h、K = 0、U = 4Sh²/b", abs(K2) < 1e-3 and abs(U2 - 4) < 1e-3 and close(u6b(np.array([0.0]), 0.0)[0], 2))
check("基本6 確かめ：重なっている途中（t = 0.3、0.5、0.8 b/v）でも合計は 4", all(abs(sum(energy(w, T)) - 4) < 1e-3 for w in (u6, u6b) for T in (.3, .5, .8)))
f1, g1 = sp.symbols("f1 g1", real=True)
check("基本6 確かめ：f'g' の項は −S f'g' と +S f'g' で消え、S(f'² + g'²)",
      eq(sp.expand(rho * (-v * f1 + v * g1)**2 / 2).coeff(f1, 1).coeff(g1, 1), -rho * v**2) and eq((S / v**2 * (-v * f1 + v * g1)**2 + S * (f1 + g1)**2) / 2, S * (f1**2 + g1**2)))
check("基本6(2)(3) 式：½ρ(2vh/b)²·2b = 4ρv²h²/b、½S(2h/b)²·2b = 4Sh²/b、1つの山 (Sh²/b²)·2b", eq(rho / 2 * (2 * v * h / b)**2 * 2 * b, 4 * rho * v**2 * h**2 / b) and eq(S / 2 * (2 * h / b)**2 * 2 * b, 4 * S * h**2 / b) and eq(S * h**2 / b**2 * 2 * b, 2 * S * h**2 / b))
check("基本6 誤り：1つの山の4倍は 8Sh²/b（合計 4Sh²/b の2倍）。1つの山のポテンシャルエネルギーは Sh²/b", eq(4 * 2 * S * h**2 / b, 2 * 4 * S * h**2 / b) and eq(S / 2 * (h / b)**2 * 2 * b, S * h**2 / b))
check("基本6 図2：時刻 b/(2v) の形は x = ±b/2 に ±h、x = ±3b/2 で 0、原点で 0", np.allclose(u6(np.array([-1.5, -.5, 0, .5, 1.5]), .5), [0, -1, 0, 1, 0]))

# ── 基本7　こだまで、見えない継ぎ目を調べる ──────────────────
z = sp.symbols("z", positive=True)
zz = sp.solve(sp.Eq((1 - z) / (1 + z), -R(1, 5)), z)
check("基本7(1) z = Z2/Z1 = 3/2、ρ2/ρ1 = 9/4、v2 = 400/3 ≈ 133 m/s", zz == [R(3, 2)] and zz[0]**2 == R(9, 4) and R(200) / zz[0] == R(400, 3) and shown(R(400, 3), "133"))
check("基本7(1)(2) 距離 200×0.030 = 6.0 m、(400/3)×0.015 = 2.0 m", R(200) * R(3, 100) == 6 and R(400, 3) * R(15, 1000) == 2)
t12, t21, r21 = 2 / (1 + zz[0]), 2 * zz[0] / (1 + zz[0]), (zz[0] - 1) / (zz[0] + 1)
check("基本7(2) 4/5、6/5、端での倍率 −1", t12 == R(4, 5) and t21 == R(6, 5) and -R(96, 100) / (t12 * t21) == -1)
check("基本7(3) 0.120 s、4/5·(−1)·1/5·(−1)·6/5 = 24/125 = 0.192（≈ 0.19）", r21 == R(1, 5) and t12 * -1 * r21 * -1 * t21 == R(24, 125) and shown(R(24, 125), "0.19") and R(90, 1000) + 2 * R(15, 1000) == R(120, 1000))
# 数値：線密度の違う2本の弦と固定端を、ひし形の格子（どちらの弦でも1歩で1目盛り進む）で追う
c1, c2 = 200.0, 400.0 / 3
dt7 = 1.0e-4
n1, n2 = int(round(8.0 / (c1 * dt7))), int(round(2.0 / (c2 * dt7)))  # 弦1は x = −2〜6 m、弦2は 6〜8 m
Rw, Lw = np.zeros(n1), np.zeros(n1)
Rw2, Lw2 = np.zeros(n2), np.zeros(n2)
i0 = int(round(2.0 / (c1 * dt7)))
Rw[i0] = 1.0  # 時刻0に x = 0
rec = []
for q in range(1, 1300):
    rin, lin = Rw[-1], Lw2[0]
    end = Rw2[-1]
    Lnew = float(-.2 * rin + 1.2 * lin)
    Rnew2 = float(.8 * rin + .2 * lin)
    Rw = np.concatenate(([0.0], Rw[:-1])); Lw = np.concatenate((Lw[1:], [Lnew]))
    Rw2 = np.concatenate(([Rnew2], Rw2[:-1])); Lw2 = np.concatenate((Lw2[1:], [-end]))
    if abs(Lw[i0]) > 1e-9:
        rec.append((round(q * dt7, 4), Lw[i0]))
check("基本7 数値：山を1歩ずつ追うと、0.060・0.090・0.120 s（±0.2 ms）に −0.20、−0.96、+0.192", len(rec) == 3 and all(abs(q[0] - w[0]) < 3e-4 and abs(q[1] - w[1]) < 1e-9 for q, w in zip(rec, ((.06, -.2), (.09, -.96), (.12, .192)))))
check("基本7 確かめ：高さの2乗の和は、3つ目までで約 0.998、限りなく足すと 1", shown(R(1, 25) + R(96, 100)**2 + R(24, 125)**2, "0.998") and shown(R(24, 125)**2, "0.0369") and R(1, 25) + R(96, 100)**2 / (1 - R(1, 25)) == 1)
check("基本7 図2：0.80、−0.80、−0.16、+0.16", t12 == R(4, 5) and t12 * -r21 == -R(16, 100))
check("基本7 誤り：200×0.015 = 3.0 m、−0.96/0.64 = −1.5", R(200) * R(15, 1000) == 3 and -R(96, 100) / R(4, 5)**2 == -R(3, 2))

# ── 基本8　写真に写る山の数、目の前を通る山の数 ────────────────
K, gg, Om, bt = sp.symbols("K g Omega beta", positive=True)
ratio = lambda w: sp.simplify((w / K) / sp.diff(w, K))
check("基本8(2) vp/vg：弦 1、深い水 2、曲げの波 1/2", eq(ratio(v * K), 1) and eq(ratio(sp.sqrt(gg * K)), 2) and eq(ratio(bt * K**2), R(1, 2)))
rc = ratio(2 * Om * sp.sin(K * a / 2)).subs(K, 2 * sp.pi / (3 * a))
check("基本8(2) おもりの列 ka = 2π/3 で vp/vg = 3√3/π ≈ 1.654、N' ≈ 16.5", eq(rc, 3 * sp.sqrt(3) / sp.pi) and shown(rc, "1.654") and shown(10 * rc, "16.5"))


def count(N, vp, vg):
    """波束（長さ N 波長）の先頭が原点に来てから最後が出るまで、原点を通る山を1つずつ数える"""
    tend = N / vg
    return sum(1 for q in range(-200, 2001) if 0 < (q + .5) / vp < tend)


check("基本8(1)(2) 数え上げ：N = 10 で 10、20、16〜17、5 個", count(10, 1, 1) == 10 and count(10, 2, 1) == 20 and count(10, float(rc), 1) in (16, 17) and count(10, .5, 1) == 5)
check("基本8 誤り：N vg/vp とすると (b) 5 個、(d) 20 個", 10 / ratio(sp.sqrt(gg * K)) == 5 and 10 / ratio(bt * K**2) == 20)
born = sum(1 for q in range(0, 400) if 0 < (q + .5) / 2 < 10 and q >= 10)
check("基本8(3) 深い水：20個のうち、先頭が着いたとき波束の中にあったのは 10個、あとで生まれたのは 10個", born == 10)
lost = sum(1 for q in range(10) if (q + .5) / .5 > 10)
check("基本8(3) 曲げの波：10個のうち、目の前に着く前に最後に追いつかれるのは、後ろ半分の 5個", lost == 5 and [q for q in range(10) if (q + .5) / .5 > 10] == [5, 6, 7, 8, 9])
N_, vp_, vg_ = sp.symbols("N v_p v_g", positive=True)
check("基本8 確かめ：N + N(vp/vg − 1) = N vp/vg", eq(N_ + N_ * (vp_ / vg_ - 1), N_ * vp_ / vg_))
check("基本8 図1：N = 4 で 8 個（山 x = 2t − (m + 1/2)、m = 0〜7。はじめの 4 個は m = 0〜3）", count(4, 2, 1) == 8 and [q for q in range(20) if -4 <= -(q + .5) <= 0] == [0, 1, 2, 3])
P = sp.symbols("P", positive=True)
check("基本8 もう一歩：ω ∝ k^p なら vg = p vp", eq(sp.diff(K**P, K) / (K**P / K), P))

# ── 基本9　3つのマイクで、音の来る向きを知る ──────────────────
nx, ny = R(340) * R(1, 1000) / R(51, 100), R(340) * R(1, 2000) / R(51, 100)
nz = sp.sqrt(1 - nx**2 - ny**2)
check("基本9(1) n_x = 2/3、n_y = 1/3", nx == R(2, 3) and ny == R(1, 3))
check("基本9(2) |n_z| = 2/3", nz == R(2, 3))
for sg in (1, -1):
    n_ = np.array([2 / 3, 1 / 3, sg * 2 / 3])
    src = -1.0e5 * n_  # 100 km 先の音源から、道のりを直接測る
    T_ = lambda q: np.linalg.norm(np.array(q) - src) / 340
    dT = [1e3 * (T_(q) - T_((0, 0, 0))) for q in ((.51, 0, 0), (0, .51, 0), (0, 0, .51))]
    check(f"基本9(2) 数値：n_z = {sg * 2}/3 の遠い音源からの到着の差は A 1.0 ms、B 0.50 ms、z 軸の点 {sg * 1.0} ms", abs(dT[0] - 1) < 1e-4 and abs(dT[1] - .5) < 1e-4 and abs(dT[2] - sg) < 1e-4)
kk = 2 * sp.pi * 510 / 340
check("基本9(3) |k| = 3π、k = (2π, π, ±2π) rad/m", eq(kk, 3 * sp.pi) and eq(kk * nx, 2 * sp.pi) and eq(kk * ny, sp.pi) and eq(kk * nz, 2 * sp.pi))
check("基本9(4) 山の間隔 1.0 m、速さ 510 m/s = 340/n_x", eq(2 * sp.pi / (kk * nx), 1) and R(340) / nx == 510)
check("基本9 確かめ：x 軸に沿うとおくれ 1.5 ms、510 m/s で 0.51 m は 1.0 ms", close(.51 / 340, 1.5e-3) and close(.51 / 510, 1.0e-3))
check("基本9 誤り：340×2/3 ≈ 227 m/s なら約 2.25 ms", shown(R(680, 3), "227") and close(.51 / (680 / 3) * 1e3, 2.25))
check("基本9 図1：n± = (√5/3, ±2/3) は大きさ 1、xy 平面での成分は √(n_x² + n_y²)", eq(sp.sqrt(nx**2 + ny**2), sp.sqrt(5) / 3) and eq((sp.sqrt(5) / 3)**2 + nz**2, 1))

# ── 基本10　3つのスピーカーで、向きを絞る ─────────────────
ph = sp.symbols("phi", real=True)
amp = lambda q, n: sum(np.exp(1j * q * j) for j in range(n))
qs = np.linspace(0, 2 * pi, 3601)
I3, I2 = np.abs(amp(qs, 3))**2, np.abs(amp(qs, 2))**2
check("基本10(1) |1 + e^{iφ} + e^{2iφ}|² = (1 + 2cosφ)²、2つなら 4cos²(φ/2)", np.allclose(I3, (1 + 2 * np.cos(qs))**2) and np.allclose(I2, 4 * np.cos(qs / 2)**2))
# 時間平均でも（ずれを直接足して2乗し、1周期で平均。1つのときの平均 1/2 を I0 とする）
tt = np.linspace(0, 1, 2001)[:-1]
avg = lambda q: np.mean(sum(np.cos(2 * pi * tt - q * j) for j in (-1, 0, 1))**2) / .5
check("基本10(1) 数値：時刻の関数を足して時間平均しても同じ（φ = 0.4、1.7、2.9）", all(abs(avg(q) - (1 + 2 * math.cos(q))**2) < 1e-9 for q in (.4, 1.7, 2.9)))
check("基本10(2) φ = 0 で 9、2π/3・4π/3 で 0、π で 1（小さな山の頂上）、2つは 4 と 0",
      close(I3[0], 9) and I3[1200] < 1e-20 and I3[2400] < 1e-20 and close(I3[1800], 1) and I3[1800] > I3[1700] and I3[1800] > I3[1900] and close(I2[0], 4) and I2[1800] < 1e-20)
check("基本10(3) 平均は 3 と 2。φ = 2π/3 から 4π/3 では 1 以下", eq(sp.integrate((1 + 2 * sp.cos(ph))**2, (ph, 0, 2 * sp.pi)) / (2 * sp.pi), 3) and eq(sp.integrate(4 * sp.cos(ph / 2)**2, (ph, 0, 2 * sp.pi)) / (2 * sp.pi), 2) and np.all(I3[1200:2401] <= 1 + 1e-12))
# すべての向きの平均：並んだ線を軸にとると、球面の帯の面積は sinθ の幅に比例する
sphere = lambda dd: np.mean((1 + 2 * np.cos(2 * pi * dd * (np.arange(400000) + .5) / 400000))**2)
check("基本10(3) すべての向きの平均は、d = 50.2λ でほぼ 3I0（差 1% 以下）、d = 0.05λ では 8.5I0 をこえる（出すエネルギーが増える）", abs(sphere(50.2) - 3) < .03 and 8.5 < sphere(.05) < 9)
check("基本10(4) sinθ = 2/3、θ ≈ 42°（sin 42° ≈ 0.67）、0〜90° で 0 はここだけ", shown(math.degrees(math.asin(2 / 3)), "42") and shown(math.sin(math.radians(42)), "0.67")
      and np.sum(np.diff(np.sign(1 + 2 * np.cos(pi * np.sin(np.linspace(0, pi / 2, 9001))))) != 0) == 1)
# 数値：100 m 先の点で、3つの球面波を直接足す（λ = 1、d = 0.5）
def far(th, ys, r0=1.0e5):
    pt = r0 * np.array([math.cos(th), math.sin(th)])
    return abs(sum(np.exp(2j * pi * (np.hypot(pt[0], pt[1] - y_) - r0)) for y_ in ys))**2


check("基本10(4) 数値：真横で 2つなら 0、3つなら I0。42° の近く（asin 2/3）で 3つは 0", far(pi / 2, (-.25, .25)) < 1e-6 and abs(far(pi / 2, (-.5, 0, .5)) - 1) < 1e-4 and far(math.asin(2 / 3), (-.5, 0, .5)) < 1e-6)
check("基本10 確かめ：φ = π/2 で i + 1 − i = 1（I0）、2つなら 2I0", abs(1j + 1 - 1j)**2 == 1 and close(4 * math.cos(pi / 4)**2, 2))
check("基本10 誤り：3² = 9、φ = π で (1 − 2)² = 1", 3**2 == 9 and (1 - 2)**2 == 1)
check("基本10 もう一歩：N 個の最大は N²、平均は N（N = 5、8）", all(close(np.abs(amp(0.0, n))**2, n**2) and abs(np.mean(np.abs(amp(qs[:-1], n))**2) - n) < 1e-9 for n in (5, 8)))

print()
print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
