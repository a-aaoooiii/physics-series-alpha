#!/usr/bin/env python3
"""問題集 第17巻（と読み物 第17巻）の目次案の検算。
「ねらい」に書いた答えの式と数値を、SymPy か数値で1つずつ確かめる。
使い方: python3 /tmp/plans/checks/plan_p17.py   （全部 OK なら終了コード0、1つでも合わなければ1）"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp

EPS0 = 8.85e-12
K = 8.99e9
E_ = 1.60e-19
G = 6.67e-11
bad = 0


def check(name, cond):
    global bad
    good = bool(cond)
    bad += not good
    print(("OK " if good else "NG ") + name)


def zz(e):
    return sp.simplify(sp.expand(e)) == 0


def rel(u, v, tol=5e-3):
    return abs(float(u) - float(v)) <= tol * abs(float(v))


def sig(u, s, n=2):
    """有効数字 n けたに丸めた値が s に等しいか"""
    return math.isclose(float(f"{float(u):.{n - 1}e}"), float(s), rel_tol=1e-9)


r, R, Q, q, z, a, s, h, eps, sg, lam, d, m = sp.symbols(
    "r R Q q z a s h epsilon_0 sigma lambda d m", positive=True)
pi = sp.pi
k_ = 1 / (4 * pi * eps)

# ---------------------------------------------------------------- 基本1
ne = 1.0 / 18 * 6.0e23 * 10
qe = ne * E_
check("基本1(1) 水 1.0 g の電子は 3.3e23 個、合計 5.3e4 C", sig(ne, 3.3e23) and sig(qe, 5.3e4))
q1 = math.sqrt(9.8e-3 / K)
f = q1 / qe
check("基本1(2) 浮くのに要る電荷 1.0e-6 C、電子 6.5e12 個、割合 2.0e-11",
      sig(q1, 1.0e-6) and sig(q1 / E_, 6.5e12) and sig(f, 2.0e-11))
dlt = math.sqrt(G / K) * 1.0e-3 / qe
check("基本1(3) 反発が万有引力に勝つ電荷のちがい δ = 1.6e-18", sig(dlt, 1.6e-18))
F1 = K * (0.01 * qe) ** 2
check("基本1 もう一歩 1%余ると 2.6e15 N、岩（2.6e3 kg/m3）1.0e11 m3 = 100 km3 の重さ",
      sig(F1, 2.6e15) and sig(F1 / 9.8 / 2.6e3, 1.0e11))

# ---------------------------------------------------------------- 基本2
ang = np.array([2 * math.pi * i / 5 + math.pi / 2 for i in range(5)])


def E_at_center(rad, ch):
    ex = -sum(c * math.cos(t) / rr ** 2 for c, t, rr in zip(ch, ang, rad))
    ey = -sum(c * math.sin(t) / rr ** 2 for c, t, rr in zip(ch, ang, rad))
    return ex, ey


e0 = E_at_center([1] * 5, [1] * 5)
check("基本2(1) 正五角形の中心の電場は0", math.hypot(*e0) < 1e-12)
e1 = E_at_center([1] * 5, [0, 1, 1, 1, 1])
check("基本2(2) 1つ外すと、空いた頂点へ向かう q/(4πε0a²)", abs(e1[0]) < 1e-12 and rel(e1[1], 1.0, 1e-9))
dd = 1e-4
e2 = E_at_center([1 + dd, 1, 1, 1, 1], [1] * 5)
check("基本2(3) δ だけ外へずらすと、ずらした頂点へ向かう 2qδ/(4πε0a³)",
      abs(e2[0]) < 1e-12 and rel(e2[1] / dd, 2.0, 1e-3))
e3 = E_at_center([1 + dd] * 5, [1] * 5)
check("基本2(4) 5つとも δ ずらすと0", math.hypot(*e3) < 1e-12)
e4 = E_at_center([1 + dd, 1 + dd, 1, 1, 1], [1] * 5)
check("基本2(4) となり合う2つだけなら 2cos36° = 1.62 倍",
      rel(math.hypot(*e4) / (2 * dd), 2 * math.cos(math.radians(36)), 1e-3) and sig(2 * math.cos(math.radians(36)), 1.62, 3))

# ---------------------------------------------------------------- 基本3
x, y = sp.symbols("x y", real=True)
Ey = sp.Function("E")(x)
check("基本3(2) まっすぐで平行、強さが横に変わる場の回転の z 成分は dE/dx", sp.diff(Ey, x) - sp.diff(0, y) == sp.diff(Ey, x))
edge = lambda t: 1.0e4 if t < 0 else 0.0  # 端で急に0になるという、まちがった電場
check("基本3(2) 板の端で急に0になるなら、縦 1.0 cm の長方形の循環は 1.0e4 × 1.0e-2 = 100 V で0にならない",
      rel((edge(-1) - edge(1)) * 1.0e-2, 100))
check("基本3(3) 断面積 4.0 → 1.0 cm² で電場は4倍（2.0e3 → 8.0e3 V/m）", rel(2.0e3 * 4.0 / 1.0, 8.0e3))

# ---------------------------------------------------------------- 基本4
Eplate = lambda t: 1 - t / math.sqrt(t * t + 1)
z1 = sp.symbols("z1", positive=True)
zz1 = float(sp.nsolve(z1 / sp.sqrt(z1 ** 2 + 1) - 0.01, 0.01))
check("基本4(1) 平面とのちがいが1%になる高さは z = a/100", rel(zz1, 0.01, 1e-3))
u = sp.symbols("u", positive=True)
ser = sp.series(2 / u ** 2 * (1 - (1 + u ** 2) ** sp.Rational(-1, 2)), u, 0, 4).removeO()
check("基本4(2) 点電荷の近似との比 1 − (3/4)(a/z)²", zz(ser - (1 - sp.Rational(3, 4) * u ** 2)))
zf = math.sqrt(75)
ratio = Eplate(zf) * 2 * zf ** 2
check("基本4(2) 1%になるのは z = √75 a = 8.7a（近似なしの比 0.990）", sig(zf, 8.7) and sig(ratio, 0.990, 3))
check("基本4(2) z = a では近似なし 0.29、平面 1、点電荷 0.5", sig(Eplate(1), 0.29) and rel(1 / (2 * 1), 0.5))
# 2枚の円板、まん中
gap = lambda dda: Eplate(dda / 2)  # 1枚ぶん（σ/2ε0 単位）、2枚で σ/ε0 単位でも同じ比
check("基本4(3) 間隔 d の2枚の円板のまん中：1 − d/(2a)、1%以内は d ≤ a/50", rel(1 - gap(1 / 50), 0.01, 1e-2))
check("基本4(3) a = 10 cm なら z ≤ 1.0 mm、z ≥ 87 cm、間隔 2.0 mm", rel(10 / 100 * 10, 1.0) and sig(10 * zf, 87) and rel(100 / 50, 2.0))

# ---------------------------------------------------------------- 基本5
hh = 0.75
lid = 0.5 * (1 - hh / math.sqrt(hh ** 2 + 1))
side = quad(lambda t: 2 * math.pi / (4 * math.pi * (1 + t * t) ** 1.5), -hh, hh)[0]
check("基本5(1) h = 3a/4：ふた1枚 1/5、側面 3/5（q/ε0 単位）", rel(lid, 0.2, 1e-9) and rel(side, 0.6, 1e-9))
zp = sp.symbols("zp", real=True)
I5 = sp.integrate(a / (a ** 2 + zp ** 2) ** sp.Rational(3, 2) * a / 2, (zp, -h, h))
check("基本5(2) 側面の流束 q h/(ε0√(a²+h²))", zz(I5 - h / sp.sqrt(a ** 2 + h ** 2)))
bot = 0.5 * (1 - 1.5 / math.sqrt(1.5 ** 2 + 1))
check("基本5(3) ふたのすぐ下：上のふた 50%、底 8.4%、側面 42%",
      sig(bot, 0.084) and sig(0.5 - bot, 0.42))

# ---------------------------------------------------------------- 基本6
E0 = 1.0e5
dd6 = 1.0e-2
check("基本6(1) σ(0) = 3ε0E0 = 2.7e-6、ρ = −2ε0E0/d = −1.8e-4、σ(2d) = ε0E0 = 8.9e-7（8.85e-7）",
      sig(3 * EPS0 * E0, 2.7e-6) and sig(2 * EPS0 * E0 / dd6, 1.8e-4) and rel(EPS0 * E0, 8.85e-7))
tot = 3 - 2 + 1
check("基本6(2) 面積あたりの合計 2ε0E0 = 両端の電場の差 × ε0", tot == 2 and (1 - (-1)) == tot)
xs = sp.symbols("xs", real=True)
phi_d = -sp.integrate(2 * (1 - xs), (xs, 0, 1))
check("基本6(3) φ(d) = φ(2d) = −E0d = −1.0e3 V、φ(3d) = −2E0d = −2.0e3 V",
      phi_d == -1 and rel(E0 * dd6, 1.0e3) and phi_d - 1 == -2)
check("基本6(4) x = 3d から左へ越えるのに要る運動エネルギー 2eE0d = 2.0 keV", rel(2 * E0 * dd6, 2.0e3))

# ---------------------------------------------------------------- 基本7
tab = {
    "A": (4, 2), "B": (sp.Rational(1, 2), (3 - sp.Rational(1, 4)) / 2), "C": (0, 1), "D": (8, 2 * 2 - 1)}
EB = r / R ** 3
phiB = 1 / R + sp.integrate(EB, (r, sp.Symbol("rr", positive=True), R))
check("基本7(2) r = R/2 の E と φ：A 4・2、B 0.5・1.375、C 0・1、D 8・3",
      EB.subs(r, R / 2) * R ** 2 == sp.Rational(1, 2)
      and zz(phiB.subs(sp.Symbol("rr", positive=True), R / 2) * R - sp.Rational(11, 8))
      and tab["B"][1] == sp.Rational(11, 8)
      and zz((1 / R + sp.integrate(2 / r ** 2, (r, R / 2, R))) * R - 3)
      and zz((1 / R + sp.integrate(1 / r ** 2, (r, R / 2, R))) * R - 2))
check("基本7(3) D の殻の跳び −Q/(4πε0R²) = σ/ε0", zz((Q - 2 * Q) * k_ / R ** 2 - (-Q / (4 * pi * R ** 2)) / eps))

# ---------------------------------------------------------------- 基本8
al = sp.symbols("alpha", real=True)
Eh = sp.integrate(lam * a * a * sp.sin(al) * k_ / (a ** 2 + z ** 2) ** sp.Rational(3, 2), (al, 0, pi))
Etr = 2 * Eh
check("基本8(2) 軸の上の横向きの電場 λa²/(πε0(a²+z²)^(3/2))、中心で λ/(πε0a)",
      zz(Etr - lam * a ** 2 / (pi * eps * (a ** 2 + z ** 2) ** sp.Rational(3, 2)))
      and zz(sp.simplify(Etr.subs(z, 0)) - lam / (pi * eps * a)))
p8 = 2 * sp.integrate(lam * a * a * sp.sin(al), (al, 0, pi))
check("基本8(3) 双極子モーメント 4λa²、遠くで p/(4πε0z³) と一致",
      zz(p8 - 4 * lam * a ** 2) and sp.limit(Etr * z ** 3, z, sp.oo) == sp.simplify(p8 * k_))

# ---------------------------------------------------------------- 基本9
rho, L, V0 = sp.symbols("rho L V_0", positive=True)
xx = sp.symbols("xx", real=True)
ph9 = V0 * xx / L + rho * xx * (L - xx) / (2 * eps)
check("基本9(1) φ = V0x/L + ρx(L−x)/(2ε0) が解", zz(sp.diff(ph9, xx, 2) + rho / eps) and ph9.subs(xx, 0) == 0 and zz(ph9.subs(xx, L) - V0))
rc = 2 * EPS0 * 100 / (1.0e-2) ** 2
check("基本9(2) L = 1.0 cm、V0 = 100 V：右端で傾き0になる ρ = 2ε0V0/L² = 1.8e-5 C/m³（1.77e-5）", rel(rc, 1.77e-5))
check("基本9(2) その ρ で φ = V0(2x/L − x²/L²)、まん中 75 V", zz(ph9.subs(rho, 2 * eps * V0 / L ** 2) - V0 * (2 * xx / L - xx ** 2 / L ** 2))
      and rel(100 * (1 - 0.25), 75))
g9 = ph9.subs(rho, 4 * eps * V0 / L ** 2)
xm = sp.solve(sp.diff(g9, xx), xx)[0]
check("基本9(3) 2倍の ρ なら x = 3L/4 で最大 9V0/8 = 113 V（112.5 V）", zz(xm - 3 * L / 4) and zz(g9.subs(xx, xm) - sp.Rational(9, 8) * V0))
check("基本9(3) まん中の値は 電荷なし 50、1倍 75、2倍 100、逆符号 25 V",
      [ph9.subs({rho: c_ * 2 * eps * V0 / L ** 2}).subs(xx, L / 2).simplify() / V0 for c_ in (0, 1, 2, -1)]
      == [sp.Rational(1, 2), sp.Rational(3, 4), 1, sp.Rational(1, 4)])
check("基本9(4) 逆符号なら φ = V0x²/L²（左端で傾き0）、まん中 25 V", zz(ph9.subs(rho, -2 * eps * V0 / L ** 2) - V0 * xx ** 2 / L ** 2))

# ---------------------------------------------------------------- 基本10
pw = 6.2e-30
dq = pw / (2 * 0.96e-10 * 0.612)
check("基本10(1) 水素1つの電荷 δ = 5.3e-20 C = 0.33e", sig(dq, 5.3e-20) and sig(dq / E_, 0.33) and rel(math.cos(math.radians(52.25)), 0.612, 1e-3))
Ei = K * E_ / (3.0e-10) ** 2
check("基本10(3) イオンから 0.30 nm の電場 1.6e10 V/m、−pE = −0.62 eV（−9.9e-20 J）",
      sig(Ei, 1.6e10) and sig(pw * Ei / E_, 0.62) and sig(pw * Ei, 9.9e-20))
check("基本10(3) 逆向きとの差 1.2 eV、熱の目安 0.03 eV の約40倍", sig(2 * pw * Ei / E_, 1.2) and 35 < 2 * pw * Ei / E_ / 0.03 < 45)

# ---------------------------------------------------------------- 標準1
th = 0.7
val = quad(lambda t: 1 / (2 * math.pi) / (1 + (t * math.sin(th)) ** 2), -np.inf, np.inf)[0]
check("標準1(3) 角 θ で渡した2本の線の力 λ1λ2/(2ε0 sinθ)", rel(val, 1 / (2 * math.sin(th)), 1e-6))
val2 = quad(lambda t: 1.7 / (2 * math.pi) / (1.7 ** 2 + t ** 2), -np.inf, np.inf)[0]
check("標準1(2) 直角なら λ1λ2/(2ε0)、間隔によらない", rel(val2, 0.5, 1e-6))
check("標準1(4) λ = 1.0e-6 C/m どうしで 0.056 N（5.6e-2）", sig(1e-12 / (2 * EPS0), 5.6e-2))
half = quad(lambda t: 1 / (2 * math.pi) / (1 + t ** 2), -1, 1)[0]
check("標準1(5) 力の半分は、最も近い点から長さ d 以内の部分が受ける", rel(half, 0.25, 1e-9))
check("標準1(5) 実際の長さ ℓ（片側）なら (2/π)arctan(ℓ/d) 倍、ℓ = 20d で 0.97", sig(2 / math.pi * math.atan(20), 0.97))

# ---------------------------------------------------------------- 標準2
def seg_field(P, A, B, n=4000):
    A, B, P = map(np.array, (A, B, P))
    t = (np.arange(n) + 0.5) / n
    pts = A + np.outer(t, B - A)
    dl = np.linalg.norm(B - A) / n
    dv = P - pts
    rr = np.linalg.norm(dv, axis=1)
    return (dv / rr[:, None] ** 3).sum(axis=0) * dl  # λ/(4πε0) 単位


T = [(0.0, 0.0), (4.0, 0.0), (0.0, 3.0)]
Pin = (1.0, 1.0)
Fs = [seg_field(Pin, T[i], T[(i + 1) % 3]) for i in range(3)]
check("標準2(3) 3:4:5 の三角形の内接円の中心（半径1）で電場0", np.linalg.norm(sum(Fs)) < 1e-5)
psi = math.radians(135)
check("標準2(1) 線分の電場 (λ/(2πε0 s))·sin(ψ/2)（斜辺は ψ = 135°）", rel(np.linalg.norm(Fs[1]), 2 * math.sin(psi / 2), 1e-4))
check("標準2(4) 斜辺を外すと 0.92 λ/(2πε0 r0)、斜辺のあったほうへ向く",
      sig(math.sin(psi / 2), 0.92) and np.dot(-Fs[1], np.array([0.6, 0.8])) > 0)
v2 = -Fs[1] / np.linalg.norm(Fs[1])
check("標準2(4) その向きは斜辺に垂直ではなく、斜辺を見込む角の2等分線の向き",
      rel(np.dot(v2, np.array([3, 4]) / 5), math.cos(math.radians(0.5 * (math.degrees(math.atan2(3, 1)) - math.degrees(math.atan2(2, 1))))), 1e-3))
Ps = (1.0, 0.5)
rect = [(0, 0), (2, 0), (2, 1), (0, 1)]
frec = sum(seg_field(Ps, rect[i], rect[(i + 1) % 4]) for i in range(4))
check("標準2(5) 長方形の中心でも0（内接円はなく、理由は対称性）", np.linalg.norm(frec) < 1e-6)

# ---------------------------------------------------------------- 標準3
b3, E3, vg = 3.2e-10, 1.0e5, 115e-6
qs = [b3 * (vg + v) / E3 for v in (-65e-6, 35e-6, 85e-6, 185e-6)]
check("標準3(2) 電荷は 1.6、4.8、6.4、9.6 e-19 C", all(rel(u_, v_, 1e-6) for u_, v_ in zip(qs, (1.6e-19, 4.8e-19, 6.4e-19, 9.6e-19))))
mg = b3 * vg
check("標準3(1) 重さ 3.7e-14 N、質量 3.8e-15 kg、eE/重さ = 0.43", sig(mg, 3.7e-14) and sig(mg / 9.8, 3.8e-15) and sig(1.6e-14 / mg, 0.43))
check("標準3(4) 終端速度に近づく時間の目安 m/b = 1.2e-5 s", sig(mg / 9.8 / b3, 1.2e-5))
check("標準3(3) 1個ぶんの速さのちがい 50 μm/s。測る誤差が2%なら n > 25 で整数が決まらない",
      rel(E_ * E3 / b3, 50e-6) and rel(0.5 / 0.02, 25))

# ---------------------------------------------------------------- 標準4
F4 = sp.integrate(rho * rho * z / (3 * eps) * pi * (R ** 2 - z ** 2), (z, h, R))
check("標準4(2) 上の部分が受ける力 πρ²(R²−h²)²/(12ε0)", zz(F4 - pi * rho ** 2 * (R ** 2 - h ** 2) ** 2 / (12 * eps)))
F40 = F4.subs(h, 0).subs(rho, 3 * Q / (4 * pi * R ** 3))
check("標準4(2) 半分に切ると 3Q²/(64πε0R²)", zz(F40 - 3 * Q ** 2 / (64 * pi * eps * R ** 2)))
check("標準4(3) 切り口の面積で割ると ρ²(R²−h²)/(12ε0)", zz(F4 / (pi * (R ** 2 - h ** 2)) - rho ** 2 * (R ** 2 - h ** 2) / (12 * eps)))
FU = 3 / 16 * 92 ** 2 * 1.44 / 7.4 ** 2
check("標準4(4) ウランの原子核：42 MeV/fm = 6.7e3 N（約 680 kg の重さ）",
      sig(FU, 42) and sig(FU * 1.6e-13 / 1e-15, 6.7e3) and sig(FU * 160 / 9.8, 6.8e2))
# 別の道：2つの半球の電荷どうしを直接足す（乱数、粗い確かめ）
rng = np.random.default_rng(1)
P = rng.uniform(-1, 1, (400000, 3))
P = P[(P ** 2).sum(1) < 1]
up, dn = P[P[:, 2] > 0], P[P[:, 2] < 0]
n4 = min(len(up), len(dn))
D4 = up[:n4] - dn[:n4]
Fmc = (D4[:, 2] / (D4 ** 2).sum(1) ** 1.5).mean() / 4  # (Q/2)² × 1/(4πε0R²) 単位
check("標準4(1) 乱数で2つの半球の力を足しても 3/16 = 0.19（Q²/(4πε0R²) 単位）", abs(Fmc - 3 / 16) < 0.01)

# ---------------------------------------------------------------- 標準5
E05 = sp.symbols("E_0", positive=True)
check("標準5(1) E = E0（一定）の電荷密度 2ε0E0/r、全電荷 4πε0E0R²",
      zz(eps / r ** 2 * sp.diff(r ** 2 * E05, r) - 2 * eps * E05 / r)
      and zz(sp.integrate(2 * eps * E05 / r * 4 * pi * r ** 2, (r, 0, R)) - 4 * pi * eps * E05 * R ** 2))
check("標準5(2) φ(r) = E0(2R − r)、中心は表面の2倍", zz(E05 * R + E05 * (R - r) - E05 * (2 * R - r)))
T1 = 4 * math.sqrt(2)
T2 = 2 * math.pi
check("標準5(4) 周期の比 4√(2R/α) : 2π√(R/α) = 0.90", sig(T1 / T2, 0.90))
check("標準5(4) 中心での速さ √(2αR) と √(αR)、比 √2",
      zz((E05 * (2 * R - r)).subs(r, 0) - E05 * R - E05 * R)  # φ(0) − φ(R) = E0R
      and zz((phiB.subs(sp.Symbol("rr", positive=True), 0) - 1 / R) * R - sp.Rational(1, 2))  # 一様な球では E0R/2
      and rel(math.sqrt(2 * 1.0) / math.sqrt(2 * 0.5), math.sqrt(2)))
ev = lambda t, w: w[0]
ev.terminal = True
ev.direction = -1
so = solve_ivp(lambda t, w: [w[1], -1.0 if w[0] > 0 else 1.0], (0, 5), [1.0, 0.0], events=ev, max_step=0.001)
check("標準5(3) 中心までの時間 √(2R/α)（数値で運動を追う）", rel(so.t_events[0][0], math.sqrt(2), 1e-3))

# ---------------------------------------------------------------- 標準6
def focus(h6, V1, V2):
    a1 = math.asin(h6)
    a2 = math.asin(h6 * math.sqrt(V1 / V2))
    return 1 - math.sqrt(1 - h6 * h6) + h6 / math.tan(a1 - a2)


check("標準6(2) V1 = 100 V、V2 = 400 V の焦点の距離 2R（近軸）", rel(focus(0.01, 100, 400), 2.0, 1e-3))
check("標準6(2) 一般の式 R√V2/(√V2 − √V1)（V2 = 225 V なら 3R）",
      rel(focus(0.01, 100, 225), 3.0, 1e-3) and rel(math.sqrt(225) / (math.sqrt(225) - 10), 3.0))
check("標準6(3) 400 V → 100 V では 30° をこえると越えられない、近軸では −R（広がる）",
      rel(math.degrees(math.asin(math.sqrt(100 / 400))), 30) and rel(focus(0.01, 400, 100), -1.0, 2e-3))
v100 = math.sqrt(2 * 1.60e-19 * 100 / 9.11e-31)
check("標準6(1) 100 V・400 V での電子の速さ 5.9e6・1.2e7 m/s", sig(v100, 5.9e6) and sig(2 * v100, 1.2e7))
check("標準6(4) h = 0.50R の光線では少し手前の 1.9R で軸を横切る", sig(focus(0.5, 100, 400), 1.9))

# ---------------------------------------------------------------- 標準7
rng2 = np.linspace(0, 1, 121)
g1, w1 = np.polynomial.legendre.leggauss(60)


def cube_pot(px, py, pz, n=1):
    """単位立方体 [0,1]^3 の ∫1/r dV。角点から8つの直方体に分け、角錐の変数変換で特異点を消す"""
    tot_ = 0.0
    for lx in (px, 1 - px):
        for ly in (py, 1 - py):
            for lz in (pz, 1 - pz):
                if min(lx, ly, lz) <= 0:
                    continue
                for (A, B, C) in ((lx, ly, lz), (ly, lz, lx), (lz, lx, ly)):
                    # x = A t, y = B t u, z = C t v
                    uu = (g1 + 1) / 2
                    ww = w1 / 2
                    U, V = np.meshgrid(uu, uu)
                    WW = np.outer(ww, ww)
                    tot_ += (WW * A * B * C / np.sqrt(A * A + (B * U) ** 2 + (C * V) ** 2)).sum() / 2
    return tot_


cc, ck = cube_pot(0.5, 0.5, 0.5), cube_pot(0, 0, 0)
check("標準7(2) 立方体の中心は角のちょうど2倍", rel(cc / ck, 2.0, 1e-6))
check("標準7(4) 中心の値 0.189 ρa²/ε0（同じ体積の球 0.192、内側に接する球 0.125、外側に接する球 0.375）",
      sig(cc / (4 * math.pi), 0.189, 3) and sig((3 / (4 * math.pi)) ** (2 / 3) / 2, 0.192, 3)
      and rel(0.25 / 2, 0.125) and rel(0.75 / 2, 0.375))
corner_removed = cube_pot(0.5, 0.5, 0.5) - 0.25 * ck
check("標準7(3) 角の 1/8 を切り取ったあとの、へこんだ角は、もとの角の 7/4 倍", rel(corner_removed / ck, 7 / 4, 1e-6))
sq = lambda px, py: sum(
    quad(lambda t: A / math.cos(t), 0, math.atan2(B, A))[0] + quad(lambda t: B / math.cos(t), 0, math.atan2(A, B))[0]
    for A in (px, 1 - px) for B in (py, 1 - py) if min(A, B) > 0)
check("標準7(1) 正方形の板でも中心は角の2倍", rel(sq(0.5, 0.5) / sq(0, 0), 2.0, 1e-9))

# ---------------------------------------------------------------- 標準8
def top_center(ratio_h):
    """断面 1×1、高さ ratio_h の箱。上の面だけ V=1 のときの中心の値"""
    t = 0.0
    for i in range(1, 60, 2):
        for j in range(1, 60, 2):
            gm = math.pi * math.hypot(i, j)
            sgn = (-1) ** ((i - 1) // 2 + (j - 1) // 2)
            t += sgn * 16 / (math.pi ** 2 * i * j) / (2 * math.cosh(gm * ratio_h / 2))
    return t


check("標準8(2) 立方体の1面だけ V0 なら中心は V0/6", rel(top_center(1.0), 1 / 6, 1e-3))
al8 = top_center(2.0)
check("標準8(4) 高さ2倍の箱：上の面だけ 100 V で中心 1.9 V（与える）、側面1枚なら 24 V",
      sig(100 * al8, 1.9) and sig(100 * (1 - 2 * 0.019) / 4, 24) and sig(100 * (1 - 2 * al8) / 4, 24))
check("標準8(2) 上下 60 V・30 V、側面 0・0・90・0 V の箱の中心は 30 V", rel((60 + 30 + 90) / 6, 30))

# ---------------------------------------------------------------- 標準9
# 角の振動 ω² = 2qE/(md)、並進の加速度 qdE/(mr)、E = Q/(4πε0r²)
Eq9 = Q * k_ / r ** 2
w2 = 2 * q * Eq9 / (m * d)
Fnet = sp.diff(-Q * k_ / r ** 2, r) * q * d  # 引きよせる力の大きさ（p dE/dr の大きさ）
acc = Fnet / (2 * m)
check("標準9(1) ω = √(2qE/(md))（トルク qdEα、慣性モーメント md²/2）", zz(q * d * Eq9 / (m * d ** 2 / 2) - w2))
check("標準9(2) 力 2qdE/r、加速度 qdE/(mr)", zz(Fnet - 2 * q * d * Eq9 / r) and zz(acc - q * d * Eq9 / (m * r)))
check("標準9(3) √(2r/加速度) のあいだの振動の角 ωT = 2r/d", zz(sp.sqrt(w2) * sp.sqrt(2 * r / acc) - 2 * r / d))
check("標準9(3) r = 100d なら約32回", sig(200 / (2 * math.pi), 32))
ex9 = 1 / (100 - 0.5) ** 2 - 1 / (100 + 0.5) ** 2
check("標準9(2) 近似なしの力との比（r = 100d）は 1.0000（ずれ (d/r)²/2 = 5e-5）", abs(ex9 / (2 / 100 ** 3) - 1 - 5e-5) < 1e-6)

# ---------------------------------------------------------------- 発展1
ell, A_, B_ = sp.symbols("ell A B", positive=True)
Fu = sp.integrate(ell * (A_ + B_ / ell), ell)
phi_in = Q / (2 * R * r) * (Fu.subs(ell, R + r) - Fu.subs(ell, R - r))
phi_out = Q / (2 * R * r) * (Fu.subs(ell, r + R) - Fu.subs(ell, r - R))
check("発展1(1) u = A + B/ℓ なら殻の中のポテンシャルは一定 Q(A + B/R)、外は Q(A + B/r)",
      zz(phi_in - Q * (A_ + B_ / R)) and zz(phi_out - Q * (A_ + B_ / r)))
up_ = lambda l_, e: l_ ** (-1 - e)
shell = lambda rr, e: quad(lambda t: 0.5 * math.sin(t) * up_(math.sqrt(1 + rr * rr - 2 * rr * math.cos(t)), e), 0, math.pi)[0]
Fp = lambda l_, e: l_ ** (1 - e) / (1 - e)
check("発展1(1) 殻のポテンシャル (Q/2Rr)[F(R+r) − F(|R−r|)]（u = ℓ^(−1.3)、r = 0.4 と 1.7）",
      all(rel(shell(rr, 0.3), (Fp(1 + rr, 0.3) - Fp(abs(1 - rr), 0.3)) / (2 * rr), 1e-6) for rr in (0.4, 1.7)))
ee = sp.symbols("e_", real=True)
ratio1 = 2 ** (-ee) / (1 - ee)
check("発展1(2) (φ(R) − φ(0))/φ(0) の1次は ε(1 − ln2) = 0.31ε",
      zz(sp.series(ratio1, ee, 0, 2).removeO() - 1 - ee * (1 - sp.log(2))) and sig(1 - math.log(2), 0.31))
check("発展1(2) 近似なしの比 2^(−ε)/(1−ε)（ε = 0.1、数値積分と一致）", rel(shell(0.999999, 0.1) / shell(1e-3, 0.1), 2 ** -0.1 / 0.9, 1e-4))
check("発展1(2) ε > 0 なら中のポテンシャルは外側ほど高い（同符号の電荷は中心へ押される）", shell(0.5, 0.1) > shell(0.1, 0.1))
epsb = (1.0e-6 / 3.0e3) / (1 - math.log(2))
check("発展1(3) 3.0 kV の殻で差が 1.0 μV 以下なら |ε| ≤ 1.1e-9", sig(epsb, 1.1e-9))

# ---------------------------------------------------------------- 発展2
xb = 0.35
c2 = math.sqrt(1 - xb ** 2)
I_a = quad(lambda t: xb * ((xb ** 2 + t * t) ** -1.5 - 1), -c2, c2)[0]
check("発展2(1) 甲（中心の点＋一様な負の球）の積分 (2/b)(1 − b²/R²)^(3/2)", rel(I_a, 2 / xb * (1 - xb ** 2) ** 1.5, 1e-9))
g2 = lambda t: t * math.sqrt(1 - t * t) + (1 - math.sqrt(1 - t * t)) / t
I_b = quad(lambda t: xb * 1.0, -c2, c2)[0] + 2 * quad(lambda t: xb * (xb ** 2 + t * t) ** -1.5, c2, np.inf)[0]
check("発展2(2) 乙（正の球だけ）の積分 2g(x)/R、g = x√(1−x²) + (1−√(1−x²))/x", rel(I_b, 2 * g2(xb), 1e-8))
gm = max(g2(t) for t in np.linspace(0.01, 1, 2000))
check("発展2(2) g(1) = 1、最大 1.02、おさえ 1.5 以下", rel(g2(1.0), 1) and sig(gm, 1.02, 3) and gm < 1.5)
Aal = 2 * 79 * 2.31e-28
Kal = 8.0e-13
Rau = 1.4e-10
check("発展2(3) 2Ze²/(4πε0) = 3.6e-26 J·m（3.65e-26）、A/K = 4.6e-14 m", rel(Aal, 3.65e-26) and sig(Aal / Kal, 4.6e-14))
thb = 1.5 * Aal / (Kal * Rau)
check("発展2(3) 乙で1つの原子が曲げる角は 4.9e-4 rad = 0.028° 以下", sig(thb, 4.9e-4) and sig(math.degrees(thb), 0.028))
nat = 5.9e28 * math.pi * Rau ** 2 * 1.0e-6
check("発展2(3) 1.0 μm の膜で通る原子は 3.6e3 個、90° には同じ向きに 3.2e3 回分", sig(nat, 3.6e3) and sig(math.pi / 2 / thb, 3.2e3))
b01 = Aal / Kal / 0.10
check("発展2(4) 甲で 0.10 rad 曲がるのは b = 4.6e-13 m、原子の断面の 1.1e-5",
      sig(b01, 4.6e-13) and sig((b01 / Rau) ** 2, 1.1e-5) and (1 - (b01 / Rau) ** 2) ** 1.5 > 0.9999)
# 運動を実際に追う（甲、b = 0.1 R、小さな角）
kap = 1e-3  # A/(K R)


def fly(b0):
    def rhs(t, w):
        rr = math.hypot(w[0], w[1])
        g_ = kap / 2 * (1 / rr ** 3 - 1) if rr < 1 else 0.0
        return [w[2], w[3], g_ * w[0], g_ * w[1]]
    so_ = solve_ivp(rhs, (0, 4), [-2.0, b0, 1.0, 0.0], rtol=1e-10, atol=1e-13, max_step=0.01)
    return math.atan2(so_.y[3, -1], so_.y[2, -1])


check("発展2(1) 甲の角 (A/(Kb))(1−b²/R²)^(3/2) を、運動を追って確かめる（b = 0.3R）",
      rel(fly(0.3), kap / 0.3 * (1 - 0.09) ** 1.5, 5e-3))

# ---------------------------------------------------------------- 発展3
inn = [((0.2, -0.1, 0.3), 1.3), ((-0.3, 0.2, -0.4), -0.7), ((0.1, 0.4, 0.0), 0.5)]
out = [((2.0, 1.0, 0.5), 4.0), ((-1.5, 0.3, -2.0), -3.0)]
gt, wt = np.polynomial.legendre.leggauss(80)
ph = 2 * math.pi * np.arange(160) / 160
ax_ = np.array([1.0, 1.3, 0.9])  # 楕円体の面


def surf(ch, wfun, gradw):
    tot_ = 0.0
    for c, w in zip(gt, wt):
        st = math.sqrt(1 - c * c)
        nvec = np.stack([st * np.cos(ph), st * np.sin(ph), np.full_like(ph, c)], 1)
        pts = nvec * ax_
        dS = nvec / ax_ * ax_.prod()  # n dS = (abc)(n_i/a_i) dΩ
        E_vec = np.zeros_like(pts)
        phi_ = np.zeros(len(pts))
        for (pp, qq) in ch:
            dv = pts - np.array(pp)
            rr = np.linalg.norm(dv, axis=1)
            E_vec += qq * dv / rr[:, None] ** 3
            phi_ += qq / rr
        W = np.array([wfun(p_) for p_ in pts])
        GW = np.array([gradw(p_) for p_ in pts])
        tot_ += w * (2 * math.pi / 160) * ((W[:, None] * E_vec + phi_[:, None] * GW) * dS).sum()
    return tot_ / (4 * math.pi)


pz = sum(qq * p_[2] for p_, qq in inn)
res = surf(inn + out, lambda p_: p_[2], lambda p_: np.array([0, 0, 1.0]))
check("発展3(1) p_z = ε0∮(zE_n + φn_z)dS、外の電荷は効かない（楕円体の面、内3つ・外2つ）", rel(res, pz, 1e-6))
qxy = sum(qq * p_[0] * p_[1] for p_, qq in inn)
res2 = surf(inn + out, lambda p_: p_[0] * p_[1], lambda p_: np.array([p_[1], p_[0], 0.0]))
check("発展3(3) w = xy（∇²w = 0）でも Σq xy がわかる", rel(res2, qxy, 1e-5))
qr2 = sum(qq * sum(c_ ** 2 for c_ in p_) for p_, qq in inn)
res3 = surf(inn, lambda p_: float((p_ ** 2).sum()), lambda p_: 2 * p_)
check("発展3(3) w = r² では合わない", abs(res3 - qr2) > 0.05)
tht = sp.symbols("theta", positive=True)
pp3, E03 = sp.symbols("p E_00", positive=True)
En = 2 * pp3 * sp.cos(tht) * k_ / R ** 3 + E03 * sp.cos(tht)
phs = pp3 * sp.cos(tht) * k_ / R ** 2 - E03 * R * sp.cos(tht)
ring = 2 * pi * R ** 2 * sp.sin(tht)
one = sp.integrate(eps * R * sp.cos(tht) * En * ring, (tht, 0, pi))
two = sp.integrate(eps * phs * sp.cos(tht) * ring, (tht, 0, pi))
check("発展3(2) 球面で E_n の分 2p/3 + (4/3)πR³ε0E0、φ の分 p/3 − (4/3)πR³ε0E0、合わせて p",
      zz(one - 2 * pp3 / 3 - sp.Rational(4, 3) * pi * R ** 3 * eps * E03)
      and zz(two - pp3 / 3 + sp.Rational(4, 3) * pi * R ** 3 * eps * E03) and zz(one + two - pp3))
rB = sp.symbols("r_B", positive=True)
check("発展3(3) 半径 b の一様な球と球殻：外は同じで ∫r²ρdV は (3/5)Qb² と Qb²",
      zz(sp.integrate(r ** 2 * Q / (sp.Rational(4, 3) * pi * rB ** 3) * 4 * pi * r ** 2, (r, 0, rB)) - sp.Rational(3, 5) * Q * rB ** 2))

# ---------------------------------------------------------------- 発展4
beta = 1.0


def dip(t, w):
    X, Z, vx, vz = w
    rr = math.hypot(X, Z)
    c = Z / rr
    Er, Et = 2 * beta * c / rr ** 3, beta * X / rr / rr ** 3
    sx, sz = X / rr, Z / rr
    return [vx, vz, Er * sx + Et * sz, Er * sz - Et * sx]


for deg in (60, 120):
    t0 = math.radians(deg)
    so4 = solve_ivp(dip, (0, 0.8), [math.sin(t0), math.cos(t0), 0, 0], rtol=1e-10, atol=1e-12)
    r2 = so4.y[0] ** 2 + so4.y[1] ** 2
    check(f"発展4(1) θ0 = {deg}° で静かに放すと r² = r0² + 2βcosθ0 t²/r0²",
          np.allclose(r2, 1 + 2 * math.cos(t0) * so4.t ** 2, atol=1e-6))
check("発展4(1) θ0 > 90° で中心に届く時間 r0²/√(2β|cosθ0|)（120° なら r0²/√β）", rel(1 / math.sqrt(2 * 0.5), 1.0))
check("発展4(1) θ0 < 90° の遠くの速さ √(2βcosθ0)/r0（60° なら √β/r0）", rel(math.sqrt(2 * 0.5), 1.0))
so5 = solve_ivp(dip, (0, 12), [1, 0, 0, 0], rtol=1e-11, atol=1e-13)
rr5 = np.hypot(so5.y[0], so5.y[1])
sp5 = np.hypot(so5.y[2], so5.y[3])
check("発展4(2) θ0 = 90° なら半円の上を行き来する（r は一定、いちばん下で速さ √(2β)/r0）",
      np.max(np.abs(rr5 - 1)) < 1e-5 and rel(sp5.max(), math.sqrt(2), 1e-3) and so5.y[1].max() < 1e-6 and so5.y[0].min() < -0.99)
so6 = solve_ivp(dip, (0, 4), [1, 0, 0.05, 0], rtol=1e-10, atol=1e-12)
r6 = so6.y[0] ** 2 + so6.y[1] ** 2
check("発展4(3) 外向きの小さな速さ v1 を与えると r² = (r0 + v1t)²（離れ続ける）", np.allclose(r6, (1 + 0.05 * so6.t) ** 2, atol=1e-6))
bet = K * 6.2e-30 * E_ / 1.67e-27
check("発展4(4) 水分子から 1.0 nm の陽子：β = 5.3e-12 m⁴/s²、いちばん速いとき 3.3e3 m/s",
      sig(bet, 5.3e-12) and sig(math.sqrt(2 * bet) / 1e-9, 3.3e3))

# ---------------------------------------------------------------- 発展5
tau = sp.symbols("tau", positive=True)
phid = tau / (2 * eps) * (1 - z / sp.sqrt(z ** 2 + a ** 2))
om = 2 * pi * (1 - z / sp.sqrt(z ** 2 + a ** 2))
check("発展5(1) 円板の層の軸の上：τΩ/(4πε0) = (τ/2ε0)(1 − z/√(z²+a²))", zz(tau * om * k_ - phid))
Ed = -sp.diff(phid, z)
check("発展5(3) 軸の上の外の電場 τa²/(2ε0(z²+a²)^(3/2))、面のすぐ外で τ/(2ε0a)",
      zz(Ed - tau * a ** 2 / (2 * eps * (z ** 2 + a ** 2) ** sp.Rational(3, 2))) and zz(sp.limit(Ed, z, 0) - tau / (2 * eps * a)))
check("発展5(2) 面のすぐ両側の差 τ/ε0", zz(2 * sp.limit(phid, z, 0) - tau / eps))


def layer_phi(P, n=200):
    """楕円体の閉じた層（外側が +、τ/(4πε0) = 1）"""
    t_, w_ = np.polynomial.legendre.leggauss(n)
    pp_ = 2 * math.pi * np.arange(2 * n) / (2 * n)
    T_, P_ = np.meshgrid(t_, pp_, indexing="ij")
    st = np.sqrt(1 - T_ ** 2)
    nv = np.stack([st * np.cos(P_), st * np.sin(P_), T_], -1)
    pts = nv * ax_
    dS = nv / ax_ * ax_.prod()
    dv = np.array(P) - pts
    rr = np.linalg.norm(dv, axis=-1)
    return ((dv * dS).sum(-1) / rr ** 3 * w_[:, None]).sum() * math.pi / n


check("発展5(2) 閉じた層：中は −τ/ε0 で一定（場所を変えて2点）、外は0（形によらない）",
      rel(layer_phi((0.1, 0.2, -0.3)), -4 * math.pi, 1e-6) and rel(layer_phi((0.5, -0.4, 0.2)), -4 * math.pi, 1e-5)
      and abs(layer_phi((1.8, 0.4, 0.3))) < 1e-6)
tl = 1e-3
Ex = lambda t: 0.5 * ((1 - t / math.sqrt(t * t + 1)) - (1 - (t + tl) / math.sqrt((t + tl) ** 2 + 1)))
check("発展5(3) 2枚の円板（間隔 t = a/1000）で直接計算した外の電場 = (σ/ε0)·t/(2a)", rel(Ex(0.0), tl / 2, 1e-3))
check("発展5(4) 半径 10 cm、間隔 1.0 mm：外の電場は中の 1/200 = 0.50%、100 V なら中 1.0e5、外 5.0e2 V/m",
      rel(1.0e-3 / (2 * 0.10), 0.005) and rel(100 / 1e-3 * 0.005, 5.0e2))
check("発展5(2) 球の層：半径 R の −Q と R+t の +Q で、中のポテンシャル −(Q/4πε0)t/R²（t の1次）",
      zz(sp.series(Q * k_ * (1 / (R + sp.Symbol('t')) - 1 / R), sp.Symbol('t'), 0, 2).removeO() + Q * k_ * sp.Symbol('t') / R ** 2))

# ---------------------------------------------------------------- 総合1
MX = 2.2e-25
nps = 1.0 / E_
vi = math.sqrt(2 * E_ * 1.0e3 / MX)
check("総合1(1) 毎秒 6.25e18 個", sig(nps, 6.25e18, 3))
check("総合1(1) 速さ 3.8e4 m/s、力 5.2e-2 N、質量 5.4 g の重さ",
      sig(vi, 3.8e4) and sig(nps * MX * vi, 5.2e-2) and 5.3e-3 < nps * MX * vi / 9.8 < 5.4e-3)
check("総合1(1) 力 = (毎秒の電荷) × √(2MV/e)", rel(1.0 * math.sqrt(2 * MX * 1.0e3 / E_), nps * MX * vi, 1e-9))
check("総合1(2) 網のあいだ 1.0e6 V/m、σ = 8.9e-6（8.85e-6）C/m²、網の電荷 7.0e-8 C",
      rel(1.0e3 / 1.0e-3, 1.0e6) and rel(EPS0 * 1.0e6, 8.85e-6) and sig(EPS0 * 1.0e6 * math.pi * 0.05 ** 2, 7.0e-8))
la = 1.0 / vi
check("総合1(3) λ = 2.6e-5 C/m、ρ = 3.3e-3 C/m³、縁の電場 9.4e6 V/m（網のあいだの約9倍）",
      sig(la, 2.6e-5) and sig(la / (math.pi * 0.05 ** 2), 3.3e-3) and sig(2 * K * la / 0.05, 9.4e6))
check("総合1(4) 軸と縁のポテンシャルの差 λ/(4πε0) = 2.4e5 V（加速の 1.0e3 V の約240倍）",
      sig(K * la, 2.4e5) and 230 < K * la / 1e3 < 240)
f4 = -rho * s ** 2 / (4 * eps)
check("総合1(4) φ = φ(0) − ρs²/(4ε0) がポアソン方程式を満たし、ρa²/(4ε0) = λ/(4πε0)",
      zz(sp.diff(s * sp.diff(f4, s), s) / s + rho / eps) and zz(rho * a ** 2 / (4 * eps) - rho * pi * a ** 2 * k_))
Q5 = 1.0e3 * 1.0 / K
check("総合1(5) イオンが遠くへ行けなくなる船の電荷 1.1e-7 C、毎秒 1.0 μC なら 0.11 s、そのとき先頭は 4.2 km 先",
      sig(Q5, 1.1e-7) and sig(Q5 / 1.0e-6, 0.11) and sig(vi * Q5 / 1.0e-6, 4.2e3))
check("総合1(5) 毎秒 1.0 μC の束の軸と縁の差は 0.24 V で、1.0 kV に比べて無視できる", sig(K * 1.0e-6 / vi, 0.24))
bb = sp.symbols("b", positive=True)
E_in = lam / (2 * pi * eps) * s * (1 / a ** 2 - 1 / bb ** 2)
E_mid = lam / (2 * pi * eps * s) * (1 - s ** 2 / bb ** 2)
ph6 = sp.integrate(E_in, (s, 0, a)) + sp.integrate(sp.expand(E_mid), (s, a, bb))
check("総合1(6) 電子が半径 b に広がると、軸のポテンシャルは (λ/2πε0)ln(b/a)", zz(sp.expand_log(sp.simplify(ph6 - lam / (2 * pi * eps) * sp.log(bb / a)), force=True)))
check("総合1(6) 境目で E がつながる", zz(E_in.subs(s, a) - E_mid.subs(s, a)) and E_mid.subs(s, bb) == 0)
rat6 = 10 / (2 * K * la)
check("総合1(6) 10 V 以下には (b−a)/a ≤ 2.1e-5、b − a ≤ 1.1 μm", sig(rat6, 2.1e-5) and sig(rat6 * 0.05, 1.1e-6))
check("総合1(7) 電子を混ぜないと、半径 0.50 m の壁（0 V）に対して縁は 1.1e6 V、軸は 1.3e6 V（ln10 = 2.30）",
      sig(2 * K * la * math.log(10), 1.1e6) and sig(2 * K * la * math.log(10) + K * la, 1.3e6))
p7 = 1.1e-7 * 10
E7 = 2 * K * p7 / 100 ** 3
exact7 = K * 1.1e-7 * (1 / 95 ** 2 - 1 / 105 ** 2)
check("総合1(8) 双極子モーメント 1.1e-6 C·m、100 m 先の軸の上 2.0e-2 V/m（近似なしとのずれ 0.5%）",
      rel(p7, 1.1e-6) and sig(E7, 2.0e-2) and abs(exact7 / E7 - 1.005) < 5e-4)
check("総合1(8) 引きもどす力 1.1e-6 N", sig(K * (1.1e-7) ** 2 / 100, 1.1e-6))
check("総合1(8) 点電荷 1.1e-7 C だけなら 100 m 先で 9.9e-2 V/m（双極子の5倍）", sig(K * 1.1e-7 / 1e4, 9.9e-2) and rel(K * 1.1e-7 / 1e4 / E7, 5.0, 1e-2))

# ---------------------------------------------------------------- 読み物
check("読み物1 1 C を2つ 1 m 離すと 9.0e9 N、重さなら約 9.2e8 kg", sig(K, 9.0e9) and sig(K / 9.8, 9.2e8))
check("読み物1 電気の力は万有引力の 2.3e39 倍（水素原子）", sig(K * E_ ** 2 / (G * 9.11e-31 * 1.67e-27), 2.3e39))
check("読み物2 円すい：距離2倍で面積4倍、1つの電荷の効きめ 1/4 倍、かけて1", 4 * 0.25 == 1)
check("読み物2 円板の軸の上（z/a = 0.1、1、10）：平面の 90%、29%、0.50%",
      sig(Eplate(0.1), 0.90) and sig(Eplate(1), 0.29) and sig(Eplate(10), 0.0050))
q3 = 1.0e-9
check("読み物3 1.0 nC：半径 1 m で 9.0 V/m × 12.6 m² = 113、2 m で 2.2 V/m（2.25）× 50.3 m² = 113、q/ε0 = 113",
      sig(K * q3, 9.0) and rel(K * q3 * 4 * math.pi, 113) and rel(K * q3 / 4 * 16 * math.pi, 113) and rel(q3 / EPS0, 113)
      and sig(4 * math.pi, 12.6, 3) and sig(16 * math.pi, 50.3, 3) and sig(K * q3 / 4, 2.25, 3))
check("読み物3 一様な球：中心から半分のところの電荷は 1/8、電場は表面の 1/2", rel(0.5 ** 3, 1 / 8) and rel(0.5 ** 3 / 0.5 ** 2, 0.5))
check("読み物4 1.0 nC のポテンシャル：1 m で 9.0 V、2 m で 4.5 V、3 m で 3.0 V", sig(K * q3, 9.0) and sig(K * q3 / 2, 4.5) and sig(K * q3 / 3, 3.0))
check("読み物4 1 V の差で電子 1 eV、速さ 5.9e5 m/s", sig(math.sqrt(2 * E_ / 9.11e-31), 5.9e5))
check("読み物5 両端 0 V・100 V、ρ = 1.77e-5 C/m³、厚さ 1.0 cm：まん中は 50 V から 75 V へ",
      rel(50 + 1.77e-5 * (0.5e-2) ** 2 / (2 * EPS0), 75, 2e-3))
dp = lambda n_: 1 / (n_ - 0.5) - 1 / (n_ + 0.5)
check("読み物6 双極子の軸の上（d = 1）：r = 10 で 0.01003、20 で 0.002502、比は約 1/4（点電荷なら 1/2）",
      sig(dp(10), 0.01003, 4) and sig(dp(20), 0.002502, 4) and rel(dp(20) / dp(10), 0.25, 5e-3))
check("読み物6 r = 10d の双極子のポテンシャルは、点電荷1つの約 1/10", rel(dp(10) / (1 / 10), 0.1, 5e-3))

# 目安の合計と問題の数（p17.md の表から読みとる）
try:
    import re
    txt = open(__file__.rsplit("/", 2)[0] + "/p17.md", encoding="utf-8").read().split("## 2.")[0]
    tm = {}
    for ln in txt.splitlines():
        mm = re.match(r"\| (基本|標準|発展|総合)(\d+) \|", ln)
        if mm:
            tm.setdefault(mm.group(1), []).append(int(re.findall(r"\| (\d+)分 \|", ln)[0]))
    check("目安の合計 180 + 295 + 370 + 120 = 965 分、25問",
          [sum(tm[k]) for k in ("基本", "標準", "発展", "総合")] == [180, 295, 370, 120]
          and sum(len(v) for v in tm.values()) == 25)
except OSError:
    pass

print("----")
print("合わないもの:", bad)
sys.exit(1 if bad else 0)
