#!/usr/bin/env python3
"""第38巻「量子力学Ⅰ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v38/checks/check_v38.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math
from math import comb, exp, log, sqrt, pi, tanh, cosh, sinh

import numpy as np
import sympy as sp
from scipy.integrate import quad

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(val, ref, tol):
    return abs(val - ref) <= tol * abs(ref)


def zero(expr):
    return sp.simplify(expr) == 0


def zx(expr):
    return sp.simplify(sp.sympify(expr).rewrite(sp.exp)) == 0


KB = 1.381e-23
H = 6.626e-34
NA = 6.022e23
R = 8.314
AMU = 1.661e-27

# ── 第1節 ────────────────────────────────────────────
ME = 9.109e-31
QE = 1.602e-19
C0 = 2.998e8
EPS0 = 8.854e-12
h_ = 6.63e-34
e_ = 1.60e-19
c_ = 3.00e8
# 思い出そう：古典的な水素原子がつぶれる時間 t0 = a0^3/(4 re^2 c)（第28巻 第5節）
re = QE**2 / (4 * pi * EPS0 * ME * C0**2)
check("1 思い出そう t0 ≈ 1.6e-11 s", rel(5.3e-11**3 / (4 * re**2 * C0), 1.6e-11, 0.03))
check("1 思い出そう h c = 1240 eV·nm", rel(H * C0 / QE * 1e9, 1240, 0.002))
# 第28巻の例題の速さ v = sqrt(e^2/(4πε0 m r)) ≈ 2.2e6 m/s
check("1 確認1.1 前提 v ≈ 2.2e6", rel(sqrt(QE**2 / (4 * pi * EPS0 * ME * 5.3e-11)), 2.2e6, 0.02))
# ステップ1：水素のバルマー線 656 nm, 486 nm（リュードベリの式）
RH = 1.0968e7
check("1 ステップ1 656 nm", rel(1 / (RH * (1 / 4 - 1 / 9)) * 1e9, 656, 0.002))
check("1 ステップ1 486 nm", rel(1 / (RH * (1 / 4 - 1 / 16)) * 1e9, 486, 0.002))
# ステップ3：古典的な待ち時間
P_at = 1.0e-3 * 1e-19
check("1 ステップ3 1e-22 J/s", rel(P_at, 1e-22, 1e-9))
check("1 ステップ3 数 eV ≈ 3e-19 J", 1.5 * QE < 3e-19 < 2.5 * QE)
check("1 ステップ3 3e3 s ≈ 1時間近く", rel(3e-19 / P_at, 3e3, 1e-9) and 0.6 * 3600 < 3e3 < 3600)
# 式を読む：h = 4.14e-15 eV·s、W = 2.3 eV で f0 = 5.6e14 Hz、波長 540 nm
check("1 式を読む h = 4.14e-15 eV s", rel(H / QE, 4.14e-15, 0.002))
check("1 式を読む f0 = 5.6e14", rel(2.3 / 4.136e-15, 5.6e14, 0.01))
check("1 式を読む λ0 ≈ 540 nm", rel(C0 / (2.3 / 4.136e-15) * 1e9, 540, 0.01))
# 図1.1：しきい振動数 5.56e14、10.9e14 Hz
check("1 図1.1 f0(2.3) = 5.56e14", rel(2.3 / 0.4136e-14, 5.56e14, 0.002))
check("1 図1.1 f0(4.5) = 10.9e14", rel(4.5 / 0.4136e-14, 10.9e14, 0.003))
# 例題：54 eV の電子
K54 = 54 * QE
check("1 例題 K = 8.65e-18 J", rel(K54, 8.65e-18, 0.002))
lam54 = h_ / sqrt(2 * 9.11e-31 * K54)
check("1 例題 λ = 1.67e-10 m", rel(lam54, 1.67e-10, 0.005))
check("1 例題 非相対論でよい v/c ≈ 0.015", sqrt(2 * K54 / ME) / C0 < 0.02)
check("1 例題 sinφ = 0.78", rel(0.167 / 0.215, 0.78, 0.005))
check("1 例題 φ ≈ 51°", abs(math.degrees(math.asin(0.167 / 0.215)) - 51) < 0.5)
# 図1.2：道のりの差が d sinφ になる（波面への垂線の足）
d_, ph = 2.0, math.radians(50)
foot = np.array([d_ + d_ * math.sin(ph)**2, d_ * math.sin(ph) * math.cos(ph)])
u = np.array([math.sin(ph), math.cos(ph)])
check("1 図1.2 足は波面の上", abs(np.dot(foot - np.array([2 * d_, 0]), u)) < 1e-12)
check("1 図1.2 緑の長さ = d sinφ", abs(np.linalg.norm(foot - np.array([d_, 0])) - d_ * math.sin(ph)) < 1e-12)
# ステップ6
check("1 ステップ6 野球 λ ≈ 1e-34", rel(h_ / (0.15 * 40), 1.1e-34, 0.01))
check("1 ステップ6 C60 λ ≈ 2.5 pm", rel(h_ / (1.20e-24 * 220), 2.5e-12, 0.01))
check("1 ステップ6 C60 は炭素60個", rel(60 * 12 * AMU, 1.20e-24, 0.01))
# 確認問題1.1
f11 = 2.2e6 / (2 * pi * 5.3e-11)
check("1 確認1.1(1) f = 6.6e15", rel(f11, 6.6e15, 0.005))
check("1 確認1.1(1) c/f ≈ 45 nm", rel(c_ / f11 * 1e9, 45, 0.01))
rr, kk, mm = sp.symbols("r k m", positive=True)
vv = sp.sqrt(kk / (mm * rr))
check("1 確認1.1(2) f ∝ r^(-3/2)", zero(sp.diff(sp.log(vv / (2 * sp.pi * rr)), rr) * rr + sp.Rational(3, 2)))
check("1 確認1.1(2) 2^(3/2) ≈ 2.8", rel(2**1.5, 2.8, 0.02))
check("1 確認1.1(3) 656 nm = 4.57e14 Hz", rel(c_ / 656e-9, 4.57e14, 0.002))
# 確認問題1.2：データが W = 2.29 eV、h = 6.59e-34 と整合
f1, f2 = c_ / 300e-9, c_ / 400e-9
check("1 確認1.2 f1 = 1.00e15, f2 = 7.50e14", rel(f1, 1.0e15, 1e-9) and rel(f2, 7.5e14, 1e-9))
hh = e_ * (1.83 - 0.80) / (f1 - f2)
check("1 確認1.2(1) h = 6.59e-34", rel(hh, 6.59e-34, 0.002))
he = (1.83 - 0.80) / (f1 - f2)
check("1 確認1.2(2) h/e = 4.12e-15", rel(he, 4.12e-15, 1e-6))
W12 = he * f1 - 1.83
check("1 確認1.2(2) W = 2.29 eV（2つの光で同じ）", rel(W12, 2.29, 0.002) and rel(he * f2 - 0.80, 2.29, 0.002))
check("1 確認1.2(2) f0 = 5.56e14", rel(W12 / he, 5.56e14, 0.002))
check("1 確認1.2(2) λ0 = 540 nm", rel(c_ / (W12 / he) * 1e9, 540, 0.002))
# 確認問題1.3
coef = h_ / sqrt(2 * 9.11e-31 * e_)
check("1 確認1.3(1) 係数 1.23e-9", rel(coef, 1.23e-9, 0.002))
check("1 確認1.3(1) V ≈ 151", rel((1.23 / 0.100)**2, 151, 0.002) and rel(h_**2 / (2 * 9.11e-31 * e_ * 1e-20), 151, 0.002))
Kn = 1.5 * KB * 300
check("1 確認1.3(2) K = 6.21e-21 J", rel(Kn, 6.21e-21, 0.002))
pn = sqrt(2 * 1.675e-27 * Kn)
check("1 確認1.3(2) λ = 1.45e-10 m", rel(h_ / pn, 1.45e-10, 0.005))
check("1 確認1.3(3) p = 2.64e-22", rel(1.20e-24 * 220, 2.64e-22, 1e-9))
check("1 確認1.3(3) 運動量の比 約58", rel(2.64e-22 / pn, 58, 0.01))

# ── 第2節 ────────────────────────────────────────────
xs, aa, bb = sp.symbols("x a b", positive=True)
# 思い出そう：z z̄ = x² + y²、|e^{iθ}| = 1
X_, Y_, th = sp.symbols("X Y theta", real=True)
zz = X_ + sp.I * Y_
check("2 思い出そう z z̄ = x²+y²", zero(sp.expand(zz * sp.conjugate(zz)) - X_**2 - Y_**2))
check("2 思い出そう |e^{iθ}| = 1", zero(sp.simplify(sp.Abs(sp.exp(sp.I * th))) - 1))
# ステップ1：外村らの実験（150 km、装置 1.5 m は文献の値。50 kV の電子で 1000 個/s なら ~120 km）
v50 = C0 * sqrt(1 - 1 / (1 + 50e3 * QE / (ME * C0**2))**2)
check("2 ステップ1 50 kV・1000個/s で 100 km 台", 5e4 < v50 / 1000 < 2e5)
# ステップ3：|ψ1+ψ2|² = |ψ1|²+|ψ2|²+2Re[ψ1*ψ2]
a1, a2, b1, b2 = sp.symbols("a1 a2 b1 b2", real=True)
p1 = a1 + sp.I * b1
p2 = a2 + sp.I * b2
lhs = sp.expand((p1 + p2) * sp.conjugate(p1 + p2))
rhs = sp.expand(p1 * sp.conjugate(p1) + p2 * sp.conjugate(p2) + 2 * sp.re(sp.conjugate(p1) * p2))
check("2 ステップ3 干渉の項", zero(lhs - rhs))
check("2 ステップ3 ψ2 = −ψ1 で 0", zero(sp.expand((p1 - p1) * sp.conjugate(p1 - p1))))
# 図2.2：P12 = P1+P2+2√(P1P2)cos(2πx/Δ) は ψ1 = √P1 e^{iπx/Δ}, ψ2 = √P2 e^{−iπx/Δ} の |和|²
for xv in (0.13, 0.77, -1.4):
    s_, sg, dl = 0.5, 1.1, 0.8
    P1 = math.exp(-(xv - s_)**2 / (2 * sg * sg))
    P2 = math.exp(-(xv + s_)**2 / (2 * sg * sg))
    ps1 = sqrt(P1) * complex(math.cos(pi * xv / dl), math.sin(pi * xv / dl))
    ps2 = sqrt(P2) * complex(math.cos(pi * xv / dl), -math.sin(pi * xv / dl))
    check(f"2 図2.2 P12 の式 x={xv}", abs(abs(ps1 + ps2)**2 - (P1 + P2 + 2 * sqrt(P1 * P2) * math.cos(2 * pi * xv / dl))) < 1e-12)
# 図2.1：生成した点の分布が縞の形（横の位置のヒストグラムが cos² の山と谷）
import importlib.util, os
spec = importlib.util.spec_from_file_location("gen21", os.path.join(os.path.dirname(os.path.abspath(__file__)), "gen_fig21.py"))
gen21 = importlib.util.module_from_spec(spec)
spec.loader.exec_module(gen21)
xs21 = [q[0] / 100 - 1.7 for q in gen21.pts]
near_bright = sum(1 for v in xs21 if abs(v - round(v / 0.4) * 0.4) < 0.05)
near_dark = sum(1 for v in xs21 if abs(v - (math.floor(v / 0.4) + 0.5) * 0.4) < 0.05)
check("2 図2.1 3000 個", len(gen21.pts) == 3000)
check("2 図2.1 明るい筋に多く、暗い筋に少ない", near_bright > 10 * near_dark)
check("2 図2.1 範囲内", all(0 <= q[0] <= 340 and 0 <= q[1] <= 220 for q in gen21.pts))
src21 = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "sec02.typ")).read()
flat21 = [v for q in gen21.pts for v in q]
check("2 図2.1 本文の配列が生成と一致", ("  " + ", ".join(str(v) for v in flat21[:40]) + ",") in src21 and ("  " + ", ".join(str(v) for v in flat21[-40:]) + ",") in src21)
# ステップ4・例題：ψ = A e^{−|x|/a}
Ie = 2 * sp.integrate(sp.exp(-2 * xs / aa), (xs, 0, sp.oo))
check("2 例題 ∫|f|² = a", zero(Ie - aa))
Pa = 2 * sp.integrate(sp.exp(-2 * xs / aa) / aa, (xs, 0, aa))
check("2 例題 確率 1 − e^{−2}", zero(Pa - (1 - sp.exp(-2))))
check("2 例題 0.865", rel(1 - math.exp(-2), 0.865, 0.001))
# ステップ5：|e^{iα}ψ|² = |ψ|²；位相の差は縞を動かす
al = sp.symbols("alpha", real=True)
check("2 ステップ5 全体の位相", zero(sp.expand(sp.exp(sp.I * al) * p1 * sp.conjugate(sp.exp(sp.I * al) * p1)) - sp.expand(p1 * sp.conjugate(p1))))
lhs5 = sp.expand((p1 + sp.exp(sp.I * al) * p2) * sp.conjugate(p1 + sp.exp(sp.I * al) * p2))
rhs5 = sp.expand(p1 * sp.conjugate(p1) + p2 * sp.conjugate(p2) + 2 * sp.re(sp.exp(sp.I * al) * sp.conjugate(p1) * p2))
check("2 ステップ5 位相の差の式", zero(sp.simplify(sp.expand_complex(lhs5 - rhs5))))
# 確認問題2.1
check("2 確認2.1 ∫x²e^{−bx} = 2/b³", zero(sp.integrate(xs**2 * sp.exp(-bb * xs), (xs, 0, sp.oo)) - 2 / bb**3))
A21 = 2 / aa**sp.Rational(3, 2)
check("2 確認2.1(1) A = 2/a^{3/2}", zero(sp.integrate(A21**2 * xs**2 * sp.exp(-2 * xs / aa), (xs, 0, sp.oo)) - 1))
crit = sp.solve(sp.diff(xs**2 * sp.exp(-2 * xs / aa), xs), xs)
check("2 確認2.1(2) 最大は x = a", crit == [aa])
check("2 確認2.1(2) 微分の形", zero(sp.diff(xs**2 * sp.exp(-2 * xs / aa), xs) - 2 * xs / aa * (aa - xs) * sp.exp(-2 * xs / aa)))
uu = sp.symbols("u", positive=True)
check("2 確認2.1(3) 原始関数", zero(sp.diff(-(uu**2 + 2 * uu + 2) * sp.exp(-uu), uu) - uu**2 * sp.exp(-uu)))
P21 = sp.integrate(A21**2 * xs**2 * sp.exp(-2 * xs / aa), (xs, 0, aa))
check("2 確認2.1(3) 1 − 5e^{−2}", zero(sp.simplify(P21 - (1 - 5 * sp.exp(-2)))))
check("2 確認2.1(3) 0.323", rel(1 - 5 * math.exp(-2), 0.323, 0.002))
# 確認問題2.2
xx, Dl, cc = sp.symbols("x Delta c", positive=True)
t22 = sp.pi * xx / Dl
s1 = cc * sp.exp(sp.I * t22)
s2 = cc * sp.exp(-sp.I * t22)
check("2 確認2.2(1) 4c²cos²", zero(sp.simplify(sp.expand_complex(sp.expand((s1 + s2) * sp.conjugate(s1 + s2))) - 4 * cc**2 * sp.cos(t22)**2)))
e22 = sp.expand((s1 + sp.exp(sp.I * al) * s2) * sp.conjugate(s1 + sp.exp(sp.I * al) * s2))
check("2 確認2.2(2) 4c²cos²(πx/Δ − α/2)", zero(sp.simplify(sp.expand_complex(e22 - 4 * cc**2 * sp.cos(t22 - al / 2)**2))))
check("2 確認2.2(2) α = π で x = 0 が暗い", zero((4 * cc**2 * sp.cos(t22 - al / 2)**2).subs({al: sp.pi, xx: 0})))
# 確認問題2.3
K23 = 100 * e_
lam23 = h_ / sqrt(2 * 9.11e-31 * K23)
check("2 確認2.3(1) λ = 1.23e-10", rel(lam23, 1.23e-10, 0.003))
check("2 確認2.3(1) Δy ≈ 1.2e-4", rel(lam23 * 1.0 / 1.0e-6, 1.23e-4, 0.005))
v23 = sqrt(2 * K23 / 9.11e-31)
check("2 確認2.3(2) v = 5.9e6", rel(v23, 5.93e6, 0.003))
check("2 確認2.3(2) 間隔 ≈ 6 km", rel(v23 * 1e-3, 5.9e3, 0.01))
check("2 確認2.3(3) 4P0 → P0、0 → P0", (sqrt(1) + sqrt(1))**2 == 4 and (sqrt(1) - sqrt(1))**2 == 0)

# ── 第3節 ────────────────────────────────────────────
HB = 1.0546e-34
hb_ = 1.055e-34
check("3 ステップ1 ℏ = 1.055e-34", rel(H / (2 * pi), 1.055e-34, 0.001))
check("3 式を読む ℏ = 6.58e-16 eV s", rel(HB / QE, 6.58e-16, 0.002))
check("3 式を読む 1 eV → ω = 1.52e15", rel(QE / HB, 1.52e15, 0.003))
kk3, mm3, hb3, tt3, xx3, AA3 = sp.symbols("k m hbar t x A", positive=True)
w3 = hb3 * kk3**2 / (2 * mm3)
check("3 ステップ4 v_p = p/(2m)", zero(w3 / kk3 - hb3 * kk3 / (2 * mm3)))
check("3 ステップ5 v_g = p/m", zero(sp.diff(w3, kk3) - hb3 * kk3 / mm3))
pw = AA3 * sp.exp(sp.I * (kk3 * xx3 - w3 * tt3))
check("3 ステップ3 |平面波|² = |A|²", zero(sp.simplify(pw * sp.conjugate(pw)) - AA3**2))
# 図3.1：接線は k0/2 で横軸と交わり、傾きは原点からの直線の2倍
k0s = sp.symbols("k0", positive=True)
wq = k0s**2 / 2
check("3 図3.1 接線の切片 k0/2", zero(sp.solve(sp.Eq(k0s * (sp.Symbol("q") - k0s) + wq, 0), sp.Symbol("q"))[0] - k0s / 2))
check("3 図3.1 傾きの比 2", zero(sp.diff(sp.Symbol("q")**2 / 2, sp.Symbol("q")).subs(sp.Symbol("q"), k0s) / (wq / k0s) - 2))
# 図3.2：ガウス型の波束が自由なシュレディンガー方程式（ℏ = m = 1）を満たす、山の位置 2.4917、広がり 2%
xg, tg, kg, sg = sp.symbols("x t k sigma", positive=True)
psig = (1 + sp.I * tg / sg**2)**sp.Rational(-1, 2) * sp.exp(sp.I * kg * xg - sp.I * kg**2 * tg / 2 - (xg - kg * tg)**2 / (2 * sg**2 * (1 + sp.I * tg / sg**2)))
check("3 図3.2 波束は方程式を満たす", zero(sp.simplify((sp.I * sp.diff(psig, tg) + sp.diff(psig, xg, 2) / 2) / psig)))
k0f, sgf, vtf = 2 * pi, 2.0, 5.0
tauf = vtf / (k0f * sgf**2)
Df = 1 + tauf**2
def phif(x):
    u = x - vtf
    return k0f * x - k0f * vtf / 2 + tauf * u * u / (2 * sgf**2 * Df) - math.atan(tauf) / 2
lo, hi = 2.0, 3.0
for _ in range(60):
    mid = (lo + hi) / 2
    lo, hi = (lo, mid) if phif(mid) > 0 else (mid, hi)
check("3 図3.2 追った山 x ≈ 2.4917", abs(lo - 2.4917) < 1e-4)
check("3 図3.2 幅の広がり 2%", rel(sqrt(Df), 1.02, 0.002))
# 図3.2 の式の位相（Re ψ）と、波束の式の比較（数値）
xv, tv = 3.3, 5.0 / (2 * pi)
num = complex(sp.N(psig.subs({xg: xv, tg: tv, kg: 2 * pi, sg: 2.0})))
envf = Df**-0.25 * math.exp(-(xv - 5.0)**2 / (2 * 4.0 * Df))
check("3 図3.2 Re ψ の式", abs(num.real - envf * math.cos(phif(xv))) < 1e-9 and abs(abs(num) - envf) < 1e-9)
# 例題：54 eV の電子
v54 = sqrt(2 * 8.65e-18 / 9.11e-31)
check("3 例題 v = 4.36e6", rel(v54, 4.36e6, 0.002))
k54 = 2 * pi / 1.67e-10
check("3 例題 k = 3.76e10", rel(k54, 3.76e10, 0.002))
w54 = 8.65e-18 / hb_
check("3 例題 ω = 8.20e16", rel(w54, 8.20e16, 0.002))
check("3 例題 v_p = 2.18e6", rel(w54 / k54, 2.18e6, 0.003))
check("3 例題 v_g = 4.35e6", rel(hb_ * k54 / 9.11e-31, 4.35e6, 0.003))
# 確認問題3.1
p31 = h_ / 2.0e-10
check("3 確認3.1(1) p = 3.32e-24", rel(p31, 3.32e-24, 0.002))
check("3 確認3.1(1) v = 1.98e3", rel(p31 / 1.675e-27, 1.98e3, 0.002))
K31 = p31**2 / (2 * 1.675e-27)
check("3 確認3.1(1) K = 3.28e-21 J", rel(K31, 3.28e-21, 0.002))
check("3 確認3.1(1) 20.5 meV", rel(K31 / e_ * 1e3, 20.5, 0.003))
k31 = 2 * pi / 2.0e-10
check("3 確認3.1(2) k = 3.14e10", rel(k31, 3.14e10, 0.002))
w31 = K31 / hb_
check("3 確認3.1(2) ω = 3.11e13", rel(w31, 3.11e13, 0.002))
check("3 確認3.1(2) v_p ≈ 990", rel(w31 / k31, 990, 0.003))
check("3 確認3.1(2) v_g = 1.98e3", rel(hb_ * k31 / 1.675e-27, 1.98e3, 0.002))
# 確認問題3.2
pp, cc3, mm, vv3 = sp.symbols("p c m v", positive=True)
E32 = sp.sqrt(pp**2 * cc3**2 + mm**2 * cc3**4)
check("3 確認3.2(1) dE/dp = pc²/E", zero(sp.diff(E32, pp) - pp * cc3**2 / E32))
gam = 1 / sp.sqrt(1 - vv3**2 / cc3**2)
check("3 確認3.2(1) v_g = v", zero(sp.simplify((gam * mm * vv3 * cc3**2 / (gam * mm * cc3**2)) - vv3)))
check("3 確認3.2(1) E(p=γmv) = γmc²（数値）", all(abs(float((E32.subs(pp, gam * mm * vv3) - gam * mm * cc3**2).subs({mm: 1.3, cc3: 2.0, vv3: vq}))) < 1e-12 for vq in (0.1, 1.0, 1.9)))
check("3 確認3.2(2) v_p v_g = c²", zero(sp.simplify((E32 / pp) * (pp * cc3**2 / E32) - cc3**2)))
check("3 確認3.2(3) 展開", zero(sp.series(E32, pp, 0, 4).removeO() - (mm * cc3**2 + pp**2 / (2 * mm))))
# 確認問題3.3
k1, k2 = sp.symbols("k1 k2", positive=True)
w1 = hb3 * k1**2 / (2 * mm3)
w2 = hb3 * k2**2 / (2 * mm3)
ps33 = AA3 * (sp.exp(sp.I * (k1 * xx3 - w1 * tt3)) + sp.exp(sp.I * (k2 * xx3 - w2 * tt3)))
dens33 = sp.expand_complex(sp.expand(ps33 * sp.conjugate(ps33)))
check("3 確認3.3(1)", zero(sp.simplify(dens33 - 2 * AA3**2 * (1 + sp.cos((k2 - k1) * xx3 - (w2 - w1) * tt3)))))
check("3 確認3.3(2) 速さ ℏk0/m", zero(sp.simplify((w2 - w1) / (k2 - k1) - hb3 * (k1 + k2) / (2 * mm3))))
check("3 確認3.3(3) 位相速度の和", zero(sp.simplify(w1 / k1 + w2 / k2 - (w2 - w1) / (k2 - k1))))

# ── 第4節 ────────────────────────────────────────────
x4, t4, k4, w4, hb4, m4, A4 = sp.symbols("x t k omega hbar m A", positive=True)
pw4 = A4 * sp.exp(sp.I * (k4 * x4 - w4 * t4))
check("4 ステップ1 iℏ∂t → ℏω", zero(sp.I * hb4 * sp.diff(pw4, t4) - hb4 * w4 * pw4))
check("4 ステップ1 −iℏ∂x → ℏk", zero(-sp.I * hb4 * sp.diff(pw4, x4) - hb4 * k4 * pw4))
check("4 ステップ1 −ℏ²∂x² → (ℏk)²", zero(-hb4**2 * sp.diff(pw4, x4, 2) - (hb4 * k4)**2 * pw4))
def sch(psi, V=0):
    return sp.I * hb4 * sp.diff(psi, t4) + hb4**2 / (2 * m4) * sp.diff(psi, x4, 2) - V * psi
check("4 ステップ2 平面波が満たす", zero(sp.simplify(sch(pw4).subs(w4, hb4 * k4**2 / (2 * m4)))))
# ステップ3：e^{ikx} の係数 c(t)：拡散 c' = −Dk² c、シュレディンガー c' = −i(ℏk²/2m) c
cc4 = sp.Function("c")
sol = sp.dsolve(sp.Eq(cc4(t4).diff(t4), sp.I * hb4 / (2 * m4) * (-k4**2) * cc4(t4)), ics={cc4(0): 1})
check("4 ステップ3 c = e^{−iωt}", zero(sp.simplify(sol.rhs - sp.exp(-sp.I * hb4 * k4**2 * t4 / (2 * m4)))))
check("4 図4.1 |e^{−iωt}| = 1", zero(sp.simplify(sp.Abs(sp.exp(-sp.I * w4 * t4))) - 1))
# ステップ5・6：一定のポテンシャル
V0, E4, kap = sp.symbols("V0 E kappa", positive=True)
check("4 ステップ5 ℏω = ℏ²k²/2m + V0", zero(sp.simplify(sch(pw4, V0).subs(w4, (hb4**2 * k4**2 / (2 * m4) + V0) / hb4))))
dec = A4 * sp.exp(-kap * x4) * sp.exp(-sp.I * w4 * t4)
check("4 ステップ6 e^{−κx} が満たす", zero(sp.simplify(sch(dec, V0).subs(w4, (V0 - hb4**2 * kap**2 / (2 * m4)) / hb4))))
# 例題
def lam_e(K_eV):
    return h_ / sqrt(2 * 9.11e-31 * K_eV * e_)
check("4 例題 λ(5 eV) = 0.55 nm", rel(lam_e(5.0), 0.549e-9, 0.003))
check("4 例題 λ(2 eV) = 0.87 nm", rel(lam_e(2.0), 0.868e-9, 0.003))
kap43 = sqrt(2 * 9.11e-31 * 3.0 * e_) / hb_
check("4 例題 κ = 8.9e9", rel(kap43, 8.9e9, 0.01))
check("4 例題 1/(2κ) = 0.056 nm", rel(1 / (2 * kap43), 0.056e-9, 0.01))
# 確認問題4.1
th = sp.symbols("theta", real=True)
cos4 = A4 * sp.cos(k4 * x4 - w4 * t4)
r41 = sch(cos4)
check("4 確認4.1(2) θ=0 で 右辺のみ残る", zero(sp.simplify(r41.subs(t4, k4 * x4 / w4)) + hb4**2 * k4**2 / (2 * m4) * A4))
st4 = A4 * sp.cos(k4 * x4) * sp.exp(-sp.I * w4 * t4)
check("4 確認4.1(3) 定在波が満たす", zero(sp.simplify(sch(st4).subs(w4, hb4 * k4**2 / (2 * m4)))))
check("4 確認4.1(3) |ψ|² = A²cos²kx", zero(sp.simplify(sp.expand_complex(st4 * sp.conjugate(st4)) - A4**2 * sp.cos(k4 * x4)**2)))
# 確認問題4.2
check("4 確認4.2(1) λ(4 eV) = 0.614 nm", rel(lam_e(4.0), 0.614e-9, 0.002))
check("4 確認4.2(1) λ(1 eV) = 1.23 nm", rel(lam_e(1.0), 1.23e-9, 0.003))
kap42 = sqrt(2 * 9.11e-31 * 1.0 * e_) / hb_
check("4 確認4.2(2) κ = 5.12e9", rel(kap42, 5.12e9, 0.002))
check("4 確認4.2(2) 1/(2κ) = 0.098 nm", rel(1 / (2 * kap42), 0.098e-9, 0.005))
check("4 確認4.2(3) √1836 = 42.8", rel(sqrt(1836), 42.8, 0.002))
check("4 確認4.2(3) 陽子 2.3 pm", rel(1 / (2 * kap42 * sqrt(1836)), 2.3e-12, 0.01))
# 確認問題4.3
f1 = sp.Function("f1")(x4, t4)
f2 = sp.Function("f2")(x4, t4)
Vx = sp.Function("V")(x4)
a43, b43, C43 = sp.symbols("a b C")
lin = sp.I * hb4 * sp.diff(a43 * f1 + b43 * f2, t4) + hb4**2 / (2 * m4) * sp.diff(a43 * f1 + b43 * f2, x4, 2) - Vx * (a43 * f1 + b43 * f2)
check("4 確認4.3(1) 線形", zero(sp.expand(lin - a43 * (sp.I * hb4 * sp.diff(f1, t4) + hb4**2 / (2 * m4) * sp.diff(f1, x4, 2) - Vx * f1) - b43 * (sp.I * hb4 * sp.diff(f2, t4) + hb4**2 / (2 * m4) * sp.diff(f2, x4, 2) - Vx * f2))))
ph43 = f1 * sp.exp(-sp.I * C43 * t4 / hb4)
r43 = sp.I * hb4 * sp.diff(ph43, t4) + hb4**2 / (2 * m4) * sp.diff(ph43, x4, 2) - (Vx + C43) * ph43
check("4 確認4.3(2) 位相をかけた解", zero(sp.simplify(r43 - (sp.I * hb4 * sp.diff(f1, t4) + hb4**2 / (2 * m4) * sp.diff(f1, x4, 2) - Vx * f1) * sp.exp(-sp.I * C43 * t4 / hb4))))
# (3) 時間反転：具体的な解（ガウス型の波束、ℏ = m = 1、V = 0）で数値確認
xr, tr = sp.symbols("x t", real=True)
gp = (1 + sp.I * tr)**sp.Rational(-1, 2) * sp.exp(sp.I * 2 * xr - sp.I * 2 * tr - (xr - 2 * tr)**2 / (2 * (1 + sp.I * tr)))
phi_tr = sp.conjugate(gp.subs(tr, -tr))
res_tr = sp.I * sp.diff(phi_tr, tr) + sp.diff(phi_tr, xr, 2) / 2
check("4 確認4.3(3) ψ*(x,−t) も解（数値）", all(abs(complex(sp.N(res_tr.subs({xr: xv, tr: tv})))) < 1e-10 for xv, tv in ((0.3, 0.2), (-1.1, 0.7), (2.0, -0.4))))

# ── 第5節 ────────────────────────────────────────────
x5, t5, hb5, m5 = sp.symbols("x t hbar m", positive=True)
# ステップ1・2：一般の解で ∂ρ/∂t + ∂j/∂x = 0（ガウス型の波束、ℏ = m = 1 の解で数値確認）＋記号で恒等式
u5 = sp.Function("u")(x5, t5)
w5 = sp.Function("w")(x5, t5)
ps5 = u5 + sp.I * w5
Vr = sp.Function("V")(x5)
# 方程式から ∂ψ/∂t を作る（u, w 実数）：iℏ(u_t + i w_t) = −ℏ²/2m (u_xx + i w_xx) + V(u + i w)
ut = -hb5 / (2 * m5) * sp.diff(w5, x5, 2) + Vr * w5 / hb5
wt = hb5 / (2 * m5) * sp.diff(u5, x5, 2) - Vr * u5 / hb5
check("5 方程式の実部・虚部", zero(sp.expand(sp.I * hb5 * (ut + sp.I * wt) + hb5**2 / (2 * m5) * (sp.diff(u5, x5, 2) + sp.I * sp.diff(w5, x5, 2)) - Vr * (u5 + sp.I * w5))))
rho_t = 2 * u5 * ut + 2 * w5 * wt
j5 = hb5 / m5 * (u5 * sp.diff(w5, x5) - w5 * sp.diff(u5, x5))
check("5 定義 連続の式（V は消える）", zero(sp.expand(rho_t + sp.diff(j5, x5))))
uu_, ww_ = sp.symbols("U W", real=True)
check("5 ステップ2 −(iℏ/2m)(ψ*ψ' − ψψ*') の形", zero(sp.expand(-sp.I * hb5 / (2 * m5) * ((uu_ - sp.I * ww_) * (sp.Symbol("Up", real=True) + sp.I * sp.Symbol("Wp", real=True)) - (uu_ + sp.I * ww_) * (sp.Symbol("Up", real=True) - sp.I * sp.Symbol("Wp", real=True)))) - hb5 / m5 * (uu_ * sp.Symbol("Wp", real=True) - ww_ * sp.Symbol("Up", real=True))))
# ステップ2：積の微分の恒等式
f5 = sp.Function("f")(x5)
g5 = sp.Function("g")(x5)
check("5 ステップ2 積の微分", zero(sp.diff(g5 * sp.diff(f5, x5) - f5 * sp.diff(g5, x5), x5) - (g5 * sp.diff(f5, x5, 2) - f5 * sp.diff(g5, x5, 2))))
# ステップ4：平面波 j = ℏk|A|²/m
k5, A5, B5 = sp.symbols("k A B", positive=True)
def jj(psi):
    return sp.simplify(hb5 / m5 * sp.im(sp.expand(sp.conjugate(psi) * sp.diff(psi, x5))))
xr5 = sp.symbols("xr", real=True)
pwr = A5 * sp.exp(sp.I * k5 * xr5)
check("5 ステップ4 平面波", zero(sp.simplify(hb5 / m5 * sp.im(sp.expand(sp.conjugate(pwr) * sp.diff(pwr, xr5)))) - hb5 * k5 * A5**2 / m5))
# 例題：j = ℏk/m(|A|²−|B|²)（複素の A, B で数値）
import cmath
def jnum(psi_f, x, h=1e-6):
    d = (psi_f(x + h) - psi_f(x - h)) / (2 * h)
    return (psi_f(x).conjugate() * d).imag
Ac, Bc, kv = 0.8 + 0.3j, -0.2 + 0.45j, 2.3
pf = lambda x: Ac * cmath.exp(1j * kv * x) + Bc * cmath.exp(-1j * kv * x)
check("5 例題 j は x によらず k(|A|²−|B|²)", all(abs(jnum(pf, xv) - kv * (abs(Ac)**2 - abs(Bc)**2)) < 1e-6 for xv in (0.0, 0.37, 1.9, -2.2)))
check("5 例題 |ψ|² の干渉の項", all(abs(abs(pf(xv))**2 - (abs(Ac)**2 + abs(Bc)**2 + 2 * (Ac.conjugate() * Bc * cmath.exp(-2j * kv * xv)).real)) < 1e-12 for xv in (0.1, 1.3)))
check("5 図5.2 1.25 + cos 2kx と 0.75", all(abs(abs(cmath.exp(1j * 2 * pi * xv) + 0.5 * cmath.exp(-1j * 2 * pi * xv))**2 - (1.25 + math.cos(4 * pi * xv))) < 1e-12 for xv in (0.1, 0.33, 0.8)) and abs(1 - 0.25 - 0.75) < 1e-12)
# ステップ5：実数×位相 → j = 0
check("5 ステップ5 実数の関数", abs(jnum(lambda x: math.cos(1.7 * x) * cmath.exp(0.4j), 0.3)) < 1e-9)
# 確認問題5.1
sg5 = sp.symbols("sigma", positive=True)
ps51 = A5 * sp.exp(sp.I * k5 * xr5) * sp.exp(-xr5**2 / (2 * sg5**2))
check("5 確認5.1(1) j = ℏk/m |ψ|²", zero(sp.simplify(hb5 / m5 * sp.im(sp.expand(sp.conjugate(ps51) * sp.diff(ps51, xr5))) - hb5 * k5 / m5 * sp.simplify(ps51 * sp.conjugate(ps51)))))
R0, R1, P0, P1 = sp.symbols("R0 R1 P0 P1", real=True)  # R, R', φ, φ' の値
psi_v = R0 * sp.exp(sp.I * P0)
dpsi_v = (R1 + sp.I * R0 * P1) * sp.exp(sp.I * P0)
check("5 確認5.1(3) j = ℏ/m R²φ'", zero(sp.simplify(sp.im(sp.expand(sp.conjugate(psi_v) * dpsi_v)) - R0**2 * P1)))
Rt = sp.exp(-xr5**2) * (2 + sp.sin(xr5))
Pt = xr5**3 / 3 + sp.cos(xr5)
ps_t = Rt * sp.exp(sp.I * Pt)
check("5 確認5.1(3) 具体例で数値", all(abs(float(sp.N(sp.im(sp.conjugate(ps_t) * sp.diff(ps_t, xr5)).subs(xr5, xv))) - float(sp.N((Rt**2 * sp.diff(Pt, xr5)).subs(xr5, xv)))) < 1e-12 for xv in (0.2, -0.7, 1.3)))
# 確認問題5.2
Gm, V05 = sp.symbols("Gamma V0", positive=True)
Vc = V05 - sp.I * Gm / 2
check("5 確認5.2(1) V* − V = iΓ", zero(sp.conjugate(Vc) - Vc - sp.I * Gm))
check("5 確認5.2(1) 係数 −Γ/ℏ", zero(sp.I / hb5 * (sp.conjugate(Vc) - Vc) + Gm / hb5))
check("5 確認5.2(3) ℏ/Γ = 6.6e-9 s", rel(6.58e-16 / 1.0e-7, 6.6e-9, 0.005))
# 確認問題5.3
kq, kp = sp.symbols("k kp", positive=True)
r53 = (kq - kp) / (kq + kp)
t53 = 2 * kq / (kq + kp)
check("5 確認5.3(2) 1 − r² = (k'/k)t²", zero(sp.simplify(1 - r53**2 - kp / kq * t53**2)))
check("5 確認5.3(3) 1/9 と 8/9", zero(r53.subs(kp, kq / 2)**2 - sp.Rational(1, 9)) and zero((kp / kq * t53**2).subs(kp, kq / 2) - sp.Rational(8, 9)))
# r, t が x = 0 での連続（値と微分）から出ること
rr_, tt_ = sp.symbols("r t")
sol53 = sp.solve([1 + rr_ - tt_, kq * (1 - rr_) - kp * tt_], [rr_, tt_])
check("5 確認5.3 r, t は接続条件から", zero(sol53[rr_] - r53) and zero(sol53[tt_] - t53))

# ── 第6節 ────────────────────────────────────────────
x6, t6, hb6, m6, E6, w6 = sp.symbols("x t hbar m E omega", positive=True)
ph6 = sp.Function("phi")(x6)
T6 = sp.Function("T")(t6)
# ステップ1〜3：変数分離
eq6 = sp.I * hb6 * sp.diff(ph6 * T6, t6) + hb6**2 / (2 * m6) * sp.diff(ph6 * T6, x6, 2) - sp.Function("V")(x6) * ph6 * T6
sep = sp.expand(eq6 / (ph6 * T6))
check("6 ステップ1 分離", zero(sp.simplify(sp.diff(sp.I * hb6 * sp.diff(T6, t6) / T6, x6))))
solT = sp.dsolve(sp.Eq(sp.I * hb6 * T6.diff(t6), E6 * T6), ics={T6.subs(t6, 0): 1})
check("6 ステップ2 T = e^{−iEt/ℏ}", zero(sp.simplify(solT.rhs - sp.exp(-sp.I * E6 * t6 / hb6))))
Ei = sp.symbols("E_i", positive=True)
check("6 ステップ2 |T|² = e^{2E_i t/ℏ}", zero(sp.simplify(sp.Abs(sp.exp(-sp.I * (E6 + sp.I * Ei) * t6 / hb6))**2 - sp.exp(2 * Ei * t6 / hb6))))
# 図6.1・6.2 のデータ
import importlib.util, os
spec6 = importlib.util.spec_from_file_location("gen6", os.path.join(os.path.dirname(os.path.abspath(__file__)), "gen_fig6.py"))
gen6 = importlib.util.module_from_spec(spec6)
spec6.loader.exec_module(gen6)
src6 = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "sec06.typ")).read()
check("6 図6.1・6.2 本文の配列が生成と一致", gen6.typ_arr("airy6", gen6.F61) in src6 and gen6.typ_arr("shootB", gen6.F62[0.50], clip=1.7) in src6 and gen6.typ_arr("shootA", gen6.F62[0.45], clip=1.7) in src6 and gen6.typ_arr("shootC", gen6.F62[0.55], clip=1.7) in src6)
from scipy.special import ai_zeros, airy
zz = -ai_zeros(6)[0]
check("6 例題 ε1 = 2.338、ε2 = 4.088、ε6 = 9.0227", abs(zz[0] - 2.338) < 6e-4 and abs(zz[1] - 4.088) < 6e-4 and abs(zz[5] - 9.0227) < 1e-4)
check("6 図6.1 床で φ = 0", abs(gen6.F61[0]) < 1e-9)
check("6 図6.1 Ai が方程式 φ'' = (s − ε)φ を満たす", all(abs(airy(sv - zz[5])[0] * (sv - zz[5]) - (airy(sv - zz[5] + 1e-4)[0] - 2 * airy(sv - zz[5])[0] + airy(sv - zz[5] - 1e-4)[0]) / 1e-8) < 1e-5 for sv in (1.0, 5.0, 10.0)))
nodes = sum(1 for i in range(1, len(gen6.F61)) if gen6.F61[i - 1] * gen6.F61[i] < 0 and gen6.X61[i] < zz[5])
check("6 図6.1 床と折り返し点のあいだの節は5つ（6番目）", nodes == 5)
amp_low = max(abs(v) for xv, v in zip(gen6.X61, gen6.F61) if xv < 2)
check("6 図6.1 折り返し点の近くで振幅が大きい", amp_low < 0.7 and max(abs(gen6.F61)) == 1.0)
above = [v for xv, v in zip(gen6.X61, gen6.F61) if xv > zz[5] + 0.5]
check("6 図6.1 折り返し点より上で単調に減る", all(above[i] > above[i + 1] > 0 for i in range(len(above) - 1)) and above[-1] < 0.02)
xs62 = gen6.X62
check("6 図6.2 E = 0.5 は e^{−x²/2}", max(abs(gen6.F62[0.50][i] - math.exp(-xs62[i]**2 / 2)) for i in range(len(xs62))) < 1e-4)
check("6 図6.2 E = 0.45 は右で上へ、0.55 は下へ", gen6.F62[0.45][-1] > 10 and gen6.F62[0.55][-1] < -10)
# 例題：中性子
mn, g9 = 1.675e-27, 9.8
ell = (hb_**2 / (2 * mn**2 * g9))**(1 / 3)
check("6 例題 ℓ = 5.87 µm", rel(ell, 5.87e-6, 0.002))
mgl = mn * g9 * ell
check("6 例題 mgℓ = 9.6e-32 J", rel(mgl, 9.6e-32, 0.005))
check("6 例題 mgℓ = 0.60e-12 eV", rel(mgl / QE, 0.60e-12, 0.01))
check("6 例題 E1 = 1.4e-12 eV", rel(2.338 * mgl / QE, 1.4e-12, 0.01))
check("6 例題 高さ 13.7 µm", rel(2.338 * ell, 13.7e-6, 0.003))
# 確認問題6.1
p1_, p2_, E1_, E2_ = sp.symbols("p1 p2 E1 E2", real=True)
ps61 = p1_ * sp.exp(-sp.I * E1_ * t6 / hb6) + p2_ * sp.exp(-sp.I * E2_ * t6 / hb6)
check("6 確認6.1(2) 確率密度の振動", zero(sp.simplify(sp.expand_complex(sp.expand(ps61 * sp.conjugate(ps61))) - (p1_**2 + p2_**2 + 2 * p1_ * p2_ * sp.cos((E2_ - E1_) * t6 / hb6)))))
f61 = 10.2 / 4.14e-15
check("6 確認6.1(3) f = 2.46e15", rel(f61, 2.46e15, 0.003))
check("6 確認6.1(3) λ = 122 nm", rel(c_ / f61 * 1e9, 122, 0.003))
check("6 確認6.1(3) ライマン α 121.6 nm（リュードベリ）", rel(1 / (RH * (1 - 1 / 4)) * 1e9, 121.6, 0.002))
# 確認問題6.2
al6 = sp.symbols("alpha", positive=True)
g6 = sp.exp(-al6 * x6**2)
res62 = -hb6**2 / (2 * m6) * sp.diff(g6, x6, 2) + m6 * w6**2 * x6**2 / 2 * g6 - E6 * g6
check("6 確認6.2(1) α = mω/2ℏ, E = ℏω/2", zero(sp.simplify(res62.subs({al6: m6 * w6 / (2 * hb6), E6: hb6 * w6 / 2}))))
check("6 確認6.2(2) 規格化", zero(sp.simplify(sp.integrate((m6 * w6 / (sp.pi * hb6))**sp.Rational(1, 2) * sp.exp(-m6 * w6 * x6**2 / hb6), (x6, -sp.oo, sp.oo)) - 1)))
check("6 確認6.2(3) x_t² = ℏ/mω", zero(sp.solve(sp.Eq(m6 * w6**2 * x6**2 / 2, hb6 * w6 / 2), x6)[0] - sp.sqrt(hb6 / (m6 * w6))))
check("6 確認6.2(3) 比 e^{−1}", zero(sp.simplify(sp.exp(-2 * m6 * w6 / (2 * hb6) * hb6 / (m6 * w6)) - sp.exp(-1))))
# 確認問題6.3
ss6, eps6, ell6 = sp.symbols("s epsilon ell", positive=True)
g6s = sp.symbols("g", positive=True)
check("6 確認6.3(1) ℓ³ = ℏ²/(2m²g)", zero(sp.solve(sp.Eq(hb6**2 / (2 * m6**2 * g6s * ell6**3), 1), ell6)[0] - (hb6**2 / (2 * m6**2 * g6s))**sp.Rational(1, 3)))
check("6 確認6.3(2) E2 = 2.46e-12 eV", rel(4.088 * 0.602e-12, 2.46e-12, 0.002))
check("6 確認6.3(2) 高さ 24.0 µm", rel(4.088 * 5.87, 24.0, 0.002))
check("6 確認6.3(3) ボール ℓ ≈ 3.8e-23 m", rel((hb_**2 / (2 * 0.10**2 * 9.8))**(1 / 3), 3.84e-23, 0.003))

# ── 第7節 ────────────────────────────────────────────
x7, L7, hb7, m7 = sp.symbols("x L hbar m", positive=True)
n7, mm7 = sp.symbols("n mm", positive=True, integer=True)
phi_n = sp.sqrt(2 / L7) * sp.sin(n7 * sp.pi * x7 / L7)
check("7 ステップ2・3 方程式を満たす", zero(sp.simplify(-hb7**2 / (2 * m7) * sp.diff(phi_n, x7, 2) - n7**2 * sp.pi**2 * hb7**2 / (2 * m7 * L7**2) * phi_n)))
check("7 ステップ3 境界で0", zero(phi_n.subs(x7, 0)) and zero(sp.simplify(phi_n.subs(x7, L7))))
check("7 ステップ3 規格化", zero(sp.simplify(sp.integrate(phi_n**2, (x7, 0, L7)) - 1)))
check("7 定義 n²π²ℏ²/(2mL²) = n²h²/(8mL²)", zero(sp.simplify(n7**2 * sp.pi**2 * hb7**2 / (2 * m7 * L7**2) - n7**2 * (2 * sp.pi * hb7)**2 / (8 * m7 * L7**2))))
check("7 式を読む λ_n = 2L/n で E_n", zero(sp.simplify(((2 * sp.pi * hb7) / (2 * L7 / n7))**2 / (2 * m7) - n7**2 * sp.pi**2 * hb7**2 / (2 * m7 * L7**2))))
# ステップ5：直交性（いくつかの組）
ok7 = True
for a in range(1, 5):
    for b in range(1, 5):
        v = sp.integrate(sp.sqrt(2 / L7) * sp.sin(a * sp.pi * x7 / L7) * sp.sqrt(2 / L7) * sp.sin(b * sp.pi * x7 / L7), (x7, 0, L7))
        ok7 &= zero(sp.simplify(v - (1 if a == b else 0)))
check("7 ステップ5 直交性 1〜4", ok7)
# ステップ1：しみ出しの深さ → 0
check("7 ステップ1 1/κ → 0", zero(sp.limit(hb7 / sp.sqrt(2 * m7 * (sp.Symbol("V0", positive=True) - 1)), sp.Symbol("V0", positive=True), sp.oo)))
# 例題
E1e = h_**2 / (8 * 9.11e-31 * (0.30e-9)**2)
check("7 例題 電子 E1 = 6.7e-19 J", rel(E1e, 6.7e-19, 0.01))
check("7 例題 電子 4.2 eV", rel(E1e / e_, 4.2, 0.01))
E1p = h_**2 / (8 * 1.673e-27 * (1.0e-14)**2)
check("7 例題 陽子 E1 = 3.3e-13 J", rel(E1p, 3.3e-13, 0.01))
check("7 例題 陽子 2.1 MeV", rel(E1p / e_ / 1e6, 2.05, 0.01))
check("7 例題 幅の比 3.0e4", rel(0.30e-9 / 1.0e-14, 3.0e4, 1e-9))
# 図7.2：n = 10 を幅 L/10 でならすと 1/L
check("7 図7.2 ならすと 1/L", abs(sp.integrate(2 * sp.sin(10 * sp.pi * x7)**2, (x7, 0.3, 0.4)) / 0.1 - 1) < 1e-9)
# 確認問題7.1
yy7 = sp.symbols("y", real=True)
ok71 = True
for nv in range(1, 7):
    f = sp.sin(nv * sp.pi * (yy7 + L7 / 2) / L7)
    ok71 &= zero(sp.simplify(f.subs(yy7, -yy7) - (f if nv % 2 == 1 else -f)))
check("7 確認7.1(2) 偶奇", ok71)
P71 = sp.integrate(2 / L7 * sp.sin(sp.pi * x7 / L7)**2, (x7, 0, L7 / 3))
check("7 確認7.1(3) 1/3 − √3/(4π)", zero(sp.simplify(P71 - (sp.Rational(1, 3) - sp.sqrt(3) / (4 * sp.pi)))))
A71, B71, k71, Lq = sp.symbols("A B kappa Lq", positive=True)
sol71 = sp.solve([B71, A71 * sp.sinh(k71 * Lq) + B71 * sp.cosh(k71 * Lq)], [A71, B71], dict=True)
check("7 確認7.1(1) E < 0 で A = B = 0", sol71 == [{A71: 0, B71: 0}] or all(v == 0 for d in sol71 for v in d.values()))
check("7 確認7.1(3) 0.196（0.1955 の四捨五入）", rel(1 / 3 - sqrt(3) / (4 * pi), 0.196, 0.003))
# 確認問題7.2
L72 = sqrt(3 * h_ * 600e-9 / (8 * 9.11e-31 * c_))
check("7 確認7.2(1) L = 0.74 nm", rel(L72, 7.4e-10, 0.005))
check("7 確認7.2(1) 差 3E1 = hc/λ", rel(3 * h_**2 / (8 * 9.11e-31 * L72**2), h_ * c_ / 600e-9, 1e-9))
check("7 確認7.2(3) 360 nm", rel(600 * 3 / 5, 360, 1e-12))
# 確認問題7.3
p1_7 = sp.sqrt(2 / L7) * sp.sin(sp.pi * x7 / L7)
p2_7 = sp.sqrt(2 / L7) * sp.sin(2 * sp.pi * x7 / L7)
check("7 確認7.3(1) A = 1/√5", zero(sp.simplify(sp.integrate((p1_7 + 2 * p2_7)**2 / 5, (x7, 0, L7)) - 1)))
check("7 確認7.3(2) 4/(3π)", zero(sp.simplify(sp.integrate(p1_7 * p2_7, (x7, 0, L7 / 2)) - 4 / (3 * sp.pi))))
P73 = sp.integrate((p1_7 + 2 * p2_7)**2 / 5, (x7, 0, L7 / 2))
check("7 確認7.3(3) 1/2 + 16/(15π)", zero(sp.simplify(P73 - (sp.Rational(1, 2) + 16 / (15 * sp.pi)))))
check("7 確認7.3(3) 0.84", rel(0.5 + 16 / (15 * pi), 0.84, 0.002))

# ── 第8節 ────────────────────────────────────────────
x8, t8, L8, hb8, m8 = sp.symbols("x t L hbar m", positive=True)
E1s = sp.pi**2 * hb8**2 / (2 * m8 * L8**2)
def ph8(n):
    return sp.sqrt(2 / L8) * sp.sin(n * sp.pi * x8 / L8)
# ステップ1：重ね合わせが方程式を満たす（3項で記号的に）
c1, c2, c3 = sp.symbols("c1 c2 c3")
ps8 = sum(cc * ph8(n) * sp.exp(-sp.I * n**2 * E1s * t8 / hb8) for cc, n in ((c1, 1), (c2, 2), (c3, 5)))
check("8 ステップ1 重ね合わせは解", zero(sp.simplify(sp.I * hb8 * sp.diff(ps8, t8) + hb8**2 / (2 * m8) * sp.diff(ps8, x8, 2))))
# 式を読む：規格化 Σ|c_n|²
a1, a2 = sp.symbols("a1 a2", positive=True)
ps2 = a1 * ph8(1) * sp.exp(-sp.I * E1s * t8 / hb8) + a2 * ph8(2) * sp.exp(-sp.I * 4 * E1s * t8 / hb8)
check("8 式を読む ∫|ψ|² = Σ|c|²（時刻によらない）", zero(sp.simplify(sp.integrate(sp.expand_complex(sp.expand(ps2 * sp.conjugate(ps2))), (x8, 0, L8)) - (a1**2 + a2**2))))
# ステップ3：2状態
ps3 = (ph8(1) * sp.exp(-sp.I * E1s * t8 / hb8) + ph8(2) * sp.exp(-sp.I * 4 * E1s * t8 / hb8)) / sp.sqrt(2)
d3 = sp.simplify(sp.expand_complex(sp.expand(ps3 * sp.conjugate(ps3))))
w8 = 3 * E1s / hb8
check("8 ステップ3 |ψ|² の式", zero(sp.simplify(d3 - ((ph8(1)**2 + ph8(2)**2) / 2 + ph8(1) * ph8(2) * sp.cos(w8 * t8)))))
PL = sp.integrate((ph8(1)**2 + ph8(2)**2) / 2 + ph8(1) * ph8(2) * sp.Symbol("C"), (x8, 0, L8 / 2))
check("8 ステップ3 P_左 = 1/2 + 4/(3π) cos ωt", zero(sp.simplify(PL - (sp.Rational(1, 2) + 4 / (3 * sp.pi) * sp.Symbol("C")))))
check("8 ステップ3 約 0.92 と 0.08", abs(0.5 + 4 / (3 * pi) - 0.92) < 0.005 and abs(0.5 - 4 / (3 * pi) - 0.08) < 0.005)
# 例題
E18 = h_**2 / (8 * 9.11e-31 * (1.0e-9)**2)
check("8 例題 E1 = 6.0e-20 J", rel(E18, 6.0e-20, 0.01))
check("8 例題 0.38 eV", rel(E18 / e_, 0.377, 0.005))
check("8 例題 3E1 = 1.13 eV", rel(3 * E18 / e_, 1.13, 0.003))
check("8 例題 周期 3.7e-15 s", rel(4.14e-15 / 1.13, 3.66e-15, 0.005))
check("8 例題 2.7e14 Hz、1.1 µm", rel(1.13 / 4.14e-15, 2.73e14, 0.005) and rel(c_ / (1.13 / 4.14e-15), 1.10e-6, 0.01))
# ステップ4・図8.2：波束（gen_fig8）
spec8 = importlib.util.spec_from_file_location("gen8", os.path.join(os.path.dirname(os.path.abspath(__file__)), "gen_fig8.py"))
gen8 = importlib.util.module_from_spec(spec8)
spec8.loader.exec_module(gen8)
src8 = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "sec08.typ")).read()
def arr8(name, d):
    vals = [f"{v:.3f}" for v in d]
    lines = ["  " + ", ".join(vals[i:i + 16]) + "," for i in range(0, len(vals), 16)]
    return f"#let {name} = (\n" + "\n".join(lines) + "\n)"
check("8 図8.2 本文の配列が生成と一致", all(arr8(nm, gen8.dens(tq)) in src8 for nm, tq in zip(("pk0", "pk1", "pk2", "pk3"), gen8.TIMES)))
check("8 図8.2 展開の係数（そろえる前）1 − 1e-6 より大", gen8.C0SUM > 1 - 1e-6)
d0 = gen8.dens(0.0)
check("8 図8.2 T_rev で元に戻る", np.abs(gen8.dens(gen8.TREV) - d0).max() < 1e-9)
check("8 図8.2 T_rev/2 で折り返し", np.abs(gen8.dens(gen8.TREV / 2) - d0[::-1]).max() < 1e-9)
check("8 図8.2 T_rev/4 で2つに分かれる（重なりは小さい）", np.abs(gen8.dens(gen8.TREV / 4) - (d0 + d0[::-1]) / 2).max() < 0.05)
xm = lambda tq: float(np.trapezoid(gen8.XP * gen8.dens(tq), gen8.XP))
check("8 図8.2 (b) は速さ v = 100 で 0.2 進む", abs(xm(0.002) - 0.5) < 1e-4 and abs(xm(0.0) - 0.3) < 1e-4)
check("8 図8.2 単位 L=ℏ=1, m=1/2 で E1 = π²", rel(1**2 * pi**2 / (2 * 0.5 * 1), pi**2, 1e-12))
# 確認問題8.1
ps81 = (ph8(1) * sp.exp(-sp.I * E1s * t8 / hb8) + ph8(3) * sp.exp(-sp.I * 9 * E1s * t8 / hb8)) / sp.sqrt(2)
d81 = sp.simplify(sp.expand_complex(sp.expand(ps81 * sp.conjugate(ps81))))
check("8 確認8.1(1) |ψ|²", zero(sp.simplify(d81 - ((ph8(1)**2 + ph8(3)**2) / 2 + ph8(1) * ph8(3) * sp.cos(8 * E1s * t8 / hb8)))))
check("8 確認8.1(3) 左半分の φ1φ3 の積分は0", zero(sp.integrate(ph8(1) * ph8(3), (x8, 0, L8 / 2))))
# 確認問題8.2
A82 = sp.sqrt(30 / L8**5)
check("8 確認8.2(1) A", zero(sp.simplify(sp.integrate(A82**2 * x8**2 * (L8 - x8)**2, (x8, 0, L8)) - 1)))
nn = sp.symbols("n", positive=True, integer=True)
I82 = sp.integrate(x8 * (L8 - x8) * sp.sin(nn * sp.pi * x8 / L8), (x8, 0, L8))
check("8 確認8.2(2) 積分", zero(sp.simplify(I82 - 2 * L8**3 * (1 - (-1)**nn) / (nn * sp.pi)**3)))
c82 = sp.simplify(sp.sqrt(2 / L8) * A82 * I82)
check("8 確認8.2(2) c_n", zero(sp.simplify(c82 - 4 * sp.sqrt(15) * (1 - (-1)**nn) / (nn * sp.pi)**3)))
check("8 確認8.2(3) |c1|² = 960/π⁶ ≈ 0.9986", rel(960 / pi**6, 0.9986, 0.0002))
check("8 確認8.2 Σ|c_n|² = 1（奇数）", rel(sum(960 / pi**6 / n**6 for n in range(1, 400, 2)), 1.0, 1e-9))
# 確認問題8.3
check("8 確認8.3(1) T_rev = 4mL²/(πℏ)", zero(sp.simplify(2 * sp.pi * hb8 / E1s - 4 * m8 * L8**2 / (sp.pi * hb8))))
check("8 確認8.3(2) φ_n(L−x) = (−1)^{n+1}φ_n(x)", all(zero(sp.simplify(ph8(n).subs(x8, L8 - x8) - (-1)**(n + 1) * ph8(n))) for n in range(1, 6)))
check("8 確認8.3(3) 1.1e-14 s", rel(4 * 9.11e-31 * 1e-18 / (pi * hb_), 1.1e-14, 0.01))

# ── 第9節 ────────────────────────────────────────────
x9, t9, L9, hb9, m9, sg9, k09 = sp.symbols("x t L hbar m sigma k0", positive=True)
xr9 = sp.symbols("xr", real=True)
# ステップ2：d⟨x⟩/dt = ∫ j dx = ⟨p⟩/m を、ガウス型の自由な波束（ℏ = m = 1）で数値確認
gp9 = (1 + sp.I * t9)**sp.Rational(-1, 2) * sp.exp(sp.I * 2 * xr9 - sp.I * 2 * t9 - (xr9 - 2 * t9)**2 / (2 * (1 + sp.I * t9)))
g9f = sp.lambdify((xr9, t9), gp9, "numpy")
dens9 = lambda xv, tv: abs(complex(g9f(xv, tv)))**2
from scipy.integrate import quad as quad9
def xmean(tv):
    nrm = quad9(lambda xv: dens9(xv, tv), -30, 30)[0]
    return quad9(lambda xv: xv * dens9(xv, tv), -30, 30)[0] / nrm
dxdt = (xmean(0.31) - xmean(0.29)) / 0.02
pf9 = sp.lambdify((xr9, t9), sp.conjugate(gp9) * (-sp.I) * sp.diff(gp9, xr9), "numpy")
def pmean(tv):
    nrm = quad9(lambda xv: dens9(xv, tv), -30, 30)[0]
    return quad9(lambda xv: complex(pf9(xv, tv)).real, -30, 30)[0] / nrm
check("9 ステップ2 m d⟨x⟩/dt = ⟨p⟩（数値、ℏ = m = 1、k = 2）", abs(dxdt - 2) < 1e-4 and abs(pmean(0.3) - 2) < 1e-6)
# 式を読む：実数の関数では ⟨p⟩ = 0
check("9 式を読む ∫ψψ' = [ψ²/2] = 0", zero(sp.integrate(sp.exp(-xr9**2) * sp.diff(sp.exp(-xr9**2), xr9), (xr9, -sp.oo, sp.oo))))
# ステップ4：Ĥ = p̂²/2m + V
ff9 = sp.Function("f")(x9)
pf = lambda g: -sp.I * hb9 * sp.diff(g, x9)
check("9 ステップ4 p̂² = −ℏ²∂²", zero(sp.simplify(pf(pf(ff9)) + hb9**2 * sp.diff(ff9, x9, 2))))
# 例題：無限井戸の基底状態
ph1 = sp.sqrt(2 / L9) * sp.sin(sp.pi * x9 / L9)
x1 = sp.integrate(x9 * ph1**2, (x9, 0, L9))
x2 = sp.integrate(x9**2 * ph1**2, (x9, 0, L9))
check("9 例題 ⟨x⟩ = L/2", zero(sp.simplify(x1 - L9 / 2)))
check("9 例題 ⟨x²⟩ = L²(1/3 − 1/(2π²))", zero(sp.simplify(x2 - L9**2 * (sp.Rational(1, 3) - 1 / (2 * sp.pi**2)))))
check("9 例題 σ_x ≈ 0.181L", rel(sqrt(1 / 12 - 1 / (2 * pi**2)), 0.181, 0.002))
check("9 例題 ⟨p²⟩ = (πℏ/L)²", zero(sp.simplify(sp.integrate(ph1 * pf(pf(ph1)), (x9, 0, L9)) - (sp.pi * hb9 / L9)**2)))
check("9 例題 ⟨p⟩ = 0", zero(sp.simplify(sp.integrate(ph1 * pf(ph1), (x9, 0, L9)))))
check("9 例題 σ_xσ_p ≈ 0.57ℏ", rel(pi * sqrt(1 / 12 - 1 / (2 * pi**2)), 0.568, 0.002))
# ステップ5：⟨H⟩ = Σ|c|²E
E1_9 = sp.pi**2 * hb9**2 / (2 * m9 * L9**2)
ph2 = sp.sqrt(2 / L9) * sp.sin(2 * sp.pi * x9 / L9)
ps9 = (ph1 * sp.exp(-sp.I * E1_9 * t9 / hb9) + ph2 * sp.exp(-sp.I * 4 * E1_9 * t9 / hb9)) / sp.sqrt(2)
Hps = -hb9**2 / (2 * m9) * sp.diff(ps9, x9, 2)
EH = sp.simplify(sp.integrate(sp.expand(sp.conjugate(ps9) * Hps), (x9, 0, L9)))
check("9 ステップ5・確認9.2(1) ⟨H⟩ = 5E1/2", zero(sp.simplify(EH - 5 * E1_9 / 2)))
# 確認問題9.2：⟨x⟩(t)、⟨p⟩(t)
check("9 確認9.2 ∫φ1 x φ2 = −16L/(9π²)", zero(sp.simplify(sp.integrate(ph1 * x9 * ph2, (x9, 0, L9)) + 16 * L9 / (9 * sp.pi**2))))
check("9 確認9.2 ∫φ1φ2' = −8/(3L)、∫φ2φ1' = 8/(3L)", zero(sp.simplify(sp.integrate(ph1 * sp.diff(ph2, x9), (x9, 0, L9)) + 8 / (3 * L9))) and zero(sp.simplify(sp.integrate(ph2 * sp.diff(ph1, x9), (x9, 0, L9)) - 8 / (3 * L9))))
w9 = 3 * E1_9 / hb9
xt = sp.simplify(sp.integrate(sp.expand_complex(sp.expand(sp.conjugate(ps9) * x9 * ps9)), (x9, 0, L9)))
check("9 確認9.2(2)・ステップ6 ⟨x⟩(t)", zero(sp.simplify(xt - (L9 / 2 - 16 * L9 / (9 * sp.pi**2) * sp.cos(w9 * t9)))))
pt = sp.simplify(sp.integrate(sp.expand_complex(sp.expand(sp.conjugate(ps9) * pf(ps9))), (x9, 0, L9)))
check("9 確認9.2(3)・図9.2 ⟨p⟩ = (8ℏ/3L) sin ωt", zero(sp.simplify(pt - 8 * hb9 / (3 * L9) * sp.sin(w9 * t9))))
check("9 確認9.2(3) m d⟨x⟩/dt = ⟨p⟩", zero(sp.simplify(m9 * sp.diff(xt, t9) - pt)))
# 確認問題9.1
psg = (2 * sp.pi * sg9**2)**sp.Rational(-1, 4) * sp.exp(-xr9**2 / (4 * sg9**2)) * sp.exp(sp.I * k09 * xr9)
rho9 = sp.simplify(psg * sp.conjugate(psg))
check("9 確認9.1(1) 規格化・σ_x = σ", zero(sp.simplify(sp.integrate(rho9, (xr9, -sp.oo, sp.oo)) - 1)) and zero(sp.simplify(sp.integrate(xr9**2 * rho9, (xr9, -sp.oo, sp.oo)) - sg9**2)))
p1g = sp.simplify(sp.integrate(sp.simplify(sp.conjugate(psg) * (-sp.I) * hb9 * sp.diff(psg, xr9)), (xr9, -sp.oo, sp.oo)))
check("9 確認9.1(2) ⟨p⟩ = ℏk0", zero(sp.simplify(p1g - hb9 * k09)))
p2g = sp.simplify(sp.integrate(sp.simplify(sp.conjugate(psg) * (-hb9**2) * sp.diff(psg, xr9, 2)), (xr9, -sp.oo, sp.oo)))
check("9 確認9.1(3) ⟨p²⟩ = ℏ²k0² + ℏ²/(4σ²)", zero(sp.simplify(p2g - (hb9**2 * k09**2 + hb9**2 / (4 * sg9**2)))))
# 確認問題9.3(1)
check("9 確認9.3(1) [p̂, x]ψ", zero(sp.simplify(pf(x9 * ff9) - x9 * pf(ff9) + sp.I * hb9 * ff9)))

# ── 第10節 ────────────────────────────────────────────
x10, k10 = sp.symbols("x k", real=True)
sg10, k010, hb10, m10, t10 = sp.symbols("sigma k0 hbar m t", positive=True)
ps10 = (2 * sp.pi * sg10**2)**sp.Rational(-1, 4) * sp.exp(-x10**2 / (4 * sg10**2)) * sp.exp(sp.I * k010 * x10)
ft10 = sp.simplify(sp.integrate(ps10 * sp.exp(-sp.I * k10 * x10), (x10, -sp.oo, sp.oo), conds="none"))
check("10 確認10.1(1) ψ̃ = (8πσ²)^{1/4} e^{−σ²(k−k0)²}", zero(sp.simplify(ft10 - (8 * sp.pi * sg10**2)**sp.Rational(1, 4) * sp.exp(-sg10**2 * (k10 - k010)**2))))
pk = (8 * sp.pi * sg10**2)**sp.Rational(1, 2) * sp.exp(-2 * sg10**2 * (k10 - k010)**2)
check("10 確認10.1(2) ∫|ψ̃|²dk/2π = 1", zero(sp.simplify(sp.integrate(pk, (k10, -sp.oo, sp.oo)) / (2 * sp.pi) - 1)))
check("10 確認10.1(2) ⟨k⟩ = k0、σ_k = 1/(2σ)", zero(sp.simplify(sp.integrate(k10 * pk, (k10, -sp.oo, sp.oo)) / (2 * sp.pi) - k010)) and zero(sp.simplify(sp.integrate((k10 - k010)**2 * pk, (k10, -sp.oo, sp.oo)) / (2 * sp.pi) - 1 / (4 * sg10**2))))
# ステップ2：⟨p⟩ = ∫ℏk|ψ̃|²dk/2π（ガウス型で ℏk0）
check("10 ステップ2 ⟨p⟩ = ∫ℏk|ψ̃|²", zero(sp.simplify(sp.integrate(hb10 * k10 * pk, (k10, -sp.oo, sp.oo)) / (2 * sp.pi) - hb10 * k010)))
# 式を読む：x f ↔ i df̃/dk（ガウスで）
xf = sp.simplify(sp.integrate(x10 * ps10 * sp.exp(-sp.I * k10 * x10), (x10, -sp.oo, sp.oo), conds="none"))
check("10 式を読む x̂ は i d/dk", zero(sp.simplify(xf - sp.I * sp.diff(ft10, k10))))
# ステップ4：Re(1/(2σ² + 2iτ)) と σ_t
tau = sp.symbols("tau", positive=True)
check("10 ステップ4 Re(1/(2σ²+2iτ)) = σ²/(2(σ⁴+τ²))", zero(sp.simplify(sp.re(1 / (2 * sg10**2 + 2 * sp.I * tau)) - sg10**2 / (2 * (sg10**4 + tau**2)))))
check("10 定義 σ_t² = (σ⁴+τ²)/σ² = σ²(1+(t/t0)²)", zero(sp.simplify((sg10**4 + (hb10 * t10 / (2 * m10))**2) / sg10**2 - sg10**2 * (1 + (t10 / (2 * m10 * sg10**2 / hb10))**2))))
# ステップ4：拡散の解で D = iℏ/2m の形が方程式を満たし、|ψ|² が σ_t の正規分布（数値、ℏ = m = 1）
xs4, ts4 = sp.symbols("xs ts", real=True)
s2 = 2 * 1**2 + sp.I * ts4
psi4 = sp.sqrt(2) / sp.sqrt(s2) * sp.exp(-xs4**2 / (2 * s2))
check("10 ステップ4 解が iψ_t = −ψ_xx/2 を満たす", zero(sp.simplify(sp.I * sp.diff(psi4, ts4) + sp.diff(psi4, xs4, 2) / 2)))
dens4 = sp.lambdify((xs4, ts4), sp.Abs(psi4)**2)
ok4 = True
for tv in (0.5, 2.0, 5.0):
    st = math.sqrt(1 + (tv / 2)**2)
    r0 = float(dens4(0.0, tv))
    for xv in (0.7, 1.9):
        ok4 &= abs(float(dens4(xv, tv)) / r0 - math.exp(-xv**2 / (2 * st**2))) < 1e-10
check("10 ステップ4 |ψ|² ∝ e^{−x²/2σ_t²}（σ=1, t0=2）", ok4)
# 例題
check("10 例題 電子 t0 = 1.7e-16 s", rel(2 * 9.11e-31 * 1e-20 / hb_, 1.73e-16, 0.01))
check("10 例題 1 ns 後 0.58 mm", rel(hb_ * 1e-9 / (2 * 9.11e-31 * 1e-10), 0.58e-3, 0.01))
check("10 例題 ちり t0 = 1.9e7 s ≈ 7か月", rel(2 * 1e-15 * 1e-12 / hb_, 1.9e7, 0.01) and 6.5 < 2 * 1e-15 * 1e-12 / hb_ / (86400 * 30.4) < 7.5)
# ステップ6：エーレンフェスト（恒等式）
u6, w6r = sp.Function("u")(x10), sp.Function("w")(x10)
ps6 = u6 + sp.I * w6r
cps6 = u6 - sp.I * w6r
kin = -(hb10**2 / (2 * m10)) * (sp.diff(cps6, x10, 2) * sp.diff(ps6, x10) - cps6 * sp.diff(ps6, x10, 3))
tot = -(hb10**2 / (2 * m10)) * sp.diff(sp.diff(cps6, x10) * sp.diff(ps6, x10) - cps6 * sp.diff(ps6, x10, 2), x10)
check("10 ステップ6 運動エネルギーの項は全微分", zero(sp.expand(kin - tot)))
Vf = sp.Function("V")(x10)
check("10 ステップ6 ポテンシャルの項 = −V'|ψ|²", zero(sp.expand(Vf * cps6 * sp.diff(ps6, x10) - cps6 * sp.diff(Vf * ps6, x10) + sp.diff(Vf, x10) * cps6 * ps6)))
# ステップ6 全体：ガウス波束（ℏ = m = 1）を V = x²/2 の中で数値的に解いて d⟨p⟩/dt = ⟨−x⟩ を確かめる（固有関数展開なしの差分法）
Nx = 800
xx = np.linspace(-12, 12, Nx)
dxx = xx[1] - xx[0]
psi0 = np.exp(-(xx - 2.0)**2 / 2 + 0.5j * xx).astype(complex)
psi0 /= np.sqrt(np.sum(abs(psi0)**2) * dxx)
lap = (np.diag(np.full(Nx, -2.0)) + np.diag(np.ones(Nx - 1), 1) + np.diag(np.ones(Nx - 1), -1)) / dxx**2
Hm = -0.5 * lap + np.diag(0.5 * xx**2)
ev, evec = np.linalg.eigh(Hm)
def evolve(tv):
    cfs = evec.T @ psi0
    return evec @ (cfs * np.exp(-1j * ev * tv))
def pmean_n(ps):
    dps = np.gradient(ps, dxx)
    return float(np.real(np.sum(np.conj(ps) * (-1j) * dps) * dxx))
def xmean_n(ps):
    return float(np.sum(xx * abs(ps)**2) * dxx)
dtt = 1e-3
pa, pb = evolve(1.0 - dtt), evolve(1.0 + dtt)
check("10 ステップ6 d⟨p⟩/dt = ⟨−V'⟩（差分法で数値）", abs((pmean_n(pb) - pmean_n(pa)) / (2 * dtt) - (-xmean_n(evolve(1.0)))) < 2e-3)
# 確認問題10.2
t02 = 2 * 9.11e-31 * 1e-18 / hb_
check("10 確認10.2(1) t0 = 1.7e-14 s", rel(t02, 1.73e-14, 0.01))
check("10 確認10.2(1) 10t0 で約 10σ", rel(sqrt(101), 10.05, 0.001))
check("10 確認10.2(2) 1.8e3 倍", rel(1.67e-27 / 9.11e-31, 1.8e3, 0.02))
check("10 確認10.2(3) σ t/t0 = σ_p t/m", zero(sp.simplify(sg10 * t10 / (2 * m10 * sg10**2 / hb10) - (hb10 / (2 * sg10)) * t10 / m10)))
# 確認問題10.3(3)
aq = sp.symbols("a", positive=True)
check("10 確認10.3(3) ⟨x³⟩ = a³/2、⟨x⟩³ = a³/8", zero(sp.Rational(3, 4) * aq**3 + sp.Rational(1, 4) * (-aq)**3 - aq**3 / 2) and zero((sp.Rational(3, 4) * aq - sp.Rational(1, 4) * aq)**3 - aq**3 / 8))

# ── 入口テスト ────────────────────────────────────────────
x_, b_, a_, s_, k_, th_, t_, D_ = sp.symbols("x b a sigma k theta t D", positive=True)
check("入口1(1) |3+4i| = 5、z z̄ = 25", abs(complex(3, 4)) == 5 and (complex(3, 4) * complex(3, -4)).real == 25)
check("入口1(2) e^{iθ}±e^{−iθ}", zx(sp.exp(sp.I * th_) + sp.exp(-sp.I * th_) - 2 * sp.cos(th_)) and zx(sp.exp(sp.I * th_) - sp.exp(-sp.I * th_) - 2 * sp.I * sp.sin(th_)))
check("入口1(3) ∫x e^{−bx} = 1/b²", zero(sp.integrate(x_ * sp.exp(-b_ * x_), (x_, 0, sp.oo)) - 1 / b_**2))
w_, wc_, v_ = sp.symbols("omega omega_c v", positive=True)
check("入口2(2) v_g = v²k/ω", zero(sp.diff(sp.sqrt(wc_**2 + v_**2 * k_**2), k_) - v_**2 * k_ / sp.sqrt(wc_**2 + v_**2 * k_**2)))
check("入口2(3) 縞の間隔 6.0 mm", rel(600e-9 * 2.0 / 0.20e-3, 6.0e-3, 1e-9))
pdf3 = sp.exp(-x_ / a_) / a_
m1 = sp.integrate(x_ * pdf3, (x_, 0, sp.oo)); m2 = sp.integrate(x_**2 * pdf3, (x_, 0, sp.oo))
check("入口3(1) C = 1/a、平均 a、標準偏差 a", zero(sp.integrate(pdf3, (x_, 0, sp.oo)) - 1) and zero(m1 - a_) and zero(sp.sqrt(m2 - m1**2) - a_))
check("入口3(2) e^{−1} − e^{−2} ≈ 0.233", rel(float(sp.integrate(pdf3, (x_, a_, 2 * a_)).subs(a_, 1)), exp(-1) - exp(-2), 1e-12) and abs(exp(-1) - exp(-2) - 0.233) < 5e-4)
for sgv, kv in ((0.7, 1.3), (1.5, 0.4)):
    ft = quad(lambda x: math.exp(-x * x / (2 * sgv * sgv)) * math.cos(kv * x), -40, 40)[0]
    check(f"入口4(1) ガウスの変換（σ={sgv}, k={kv}）", rel(ft, sgv * sqrt(2 * pi) * exp(-sgv**2 * kv**2 / 2), 1e-8))
fq = sp.exp(-x_**2 / (2 * s_**2))
check("入口4(1) x f = −σ² f′", zero(x_ * fq + s_**2 * sp.diff(fq, x_)))
c_ = sp.Function("c")
check("入口4(3) c(t) = c(0) e^{−Dk²t}", zero(sp.dsolve(sp.Eq(c_(t_).diff(t_), -D_ * k_**2 * c_(t_)), c_(t_)).rhs.subs(sp.Symbol("C1"), 1) - sp.exp(-D_ * k_**2 * t_)))
check("入口5(1) 500 nm で 2.48 eV", rel(1240 / 500, 2.48, 1e-9))
pp_, mk_, kT_, ww_ = sp.symbols("p m kT omega", positive=True)
ek = sp.integrate(pp_**2 / (2 * mk_) * sp.exp(-pp_**2 / (2 * mk_ * kT_)), (pp_, -sp.oo, sp.oo)) / sp.integrate(sp.exp(-pp_**2 / (2 * mk_ * kT_)), (pp_, -sp.oo, sp.oo))
ep = sp.integrate(mk_ * ww_**2 * x_**2 / 2 * sp.exp(-mk_ * ww_**2 * x_**2 / (2 * kT_)), (x_, -sp.oo, sp.oo)) / sp.integrate(sp.exp(-mk_ * ww_**2 * x_**2 / (2 * kT_)), (x_, -sp.oo, sp.oo))
check("入口5(3) 等分配で ⟨E⟩ = k_BT（運動とポテンシャルが k_BT/2 ずつ）", zero(ek - kT_ / 2) and zero(ep - kT_ / 2))

# ── 到達テスト ────────────────────────────────────────────
hc1 = 1.42 / (1 / 250 - 1 / 350)
check("到達1(1) hc = 1242.5 eV·nm", rel(hc1, 1242.5, 1e-9))
check("到達1(1) h = 6.63e-34 J·s", rel(hc1 * 1.60e-19 * 1e-9 / 3.00e8, 6.63e-34, 0.002))
check("到達1(1) W = 2.51 eV（2つの波長で同じ）", abs(hc1 / 250 - 2.46 - 2.51) < 0.005 and abs(hc1 / 350 - 1.04 - 2.51) < 0.005)
me = 9.11e-31; eV = 1.60e-19; hbar = 1.055e-34
p1 = sqrt(2 * me * 2.46 * eV)
check("到達1(2) p = 8.47e-25、λ = 0.78 nm", rel(p1, 8.47e-25, 0.002) and abs(2 * pi * hbar / p1 - 0.78e-9) < 0.006e-9)
check("到達1(2) 速さは光の速さよりずっと小さい", p1 / me < 0.01 * 3e8)
check("到達1(3) 600 nm で 2.07 eV < W", abs(1240 / 600 - 2.07) < 0.005 and 1240 / 600 < 2.51)
check("到達1(4) 古典的な水素原子がつぶれる時間 ~1e-11 s（a0³/(4 r_e² c)）", 0.5e-11 < (0.529e-10)**3 / (4 * (2.82e-15)**2 * 3e8) < 3e-11)
A2 = sp.symbols("A", positive=True)
psi2 = A2 * (a_**2 - x_**2)
nrm = sp.integrate(psi2**2, (x_, -a_, a_))
check("到達2(1) ∫|ψ|² = 16a⁵A²/15", zero(nrm - sp.Rational(16, 15) * a_**5 * A2**2))
Aval = sp.sqrt(sp.Rational(15, 16) / a_**5)
P2 = sp.integrate((psi2**2).subs(A2, Aval), (x_, -a_ / 2, a_ / 2))
check("到達2(2) 確率 203/256 ≈ 0.79", zero(P2 - sp.Rational(203, 256)) and abs(203 / 256 - 0.79) < 0.005)
check("到達2(2) 途中の式 2(1/2 − 1/12 + 1/160) = 203/240", sp.Rational(2) * (sp.Rational(1, 2) - sp.Rational(1, 12) + sp.Rational(1, 160)) == sp.Rational(203, 240))
dl = np.linspace(0, 2 * pi, 721)
I12 = np.abs(2 * np.exp(1j * dl) + 1)**2
check("到達2(3) 最大9倍・最小1倍・和5倍", abs(I12.max() - 9) < 1e-9 and abs(I12.min() - 1) < 1e-9 and abs(I12.mean() - 5) < 1e-2)
p3 = sqrt(2 * me * 10 * eV); k3 = p3 / hbar; w3 = 10 * eV / hbar
check("到達3(1) p, k, ω", rel(p3, 1.707e-24, 0.001) and rel(k3, 1.62e10, 0.003) and rel(w3, 1.52e16, 0.003))
check("到達3(1) 位相速度 9.37e5、群速度 1.87e6 = 粒子の速さ", rel(w3 / k3, 9.37e5, 0.002) and rel(hbar * k3 / me, 1.87e6, 0.003) and rel(hbar * k3 / me, p3 / me, 1e-12) and rel(w3 / k3, p3 / me / 2, 1e-12))
p3b = sqrt(2 * me * 4.0 * eV)
check("到達3(2) p′ = 1.080e-24、λ = 0.61 nm = sqrt(10/4) 倍", rel(p3b, 1.080e-24, 0.001) and abs(2 * pi * hbar / p3b - 0.61e-9) < 0.006e-9 and rel((2 * pi * hbar / p3b) / (2 * pi / k3), sqrt(10 / 4), 1e-12))
kap = p3b / hbar
check("到達3(2) κ = 1.02e10、1/(2κ) = 4.9e-11 m", rel(kap, 1.02e10, 0.004) and rel(1 / (2 * kap), 4.9e-11, 0.005))
xs, hb_s, m_s = sp.symbols("x hbar m", positive=True)
check("到達3(3) 自由な方程式は D = iℏ/(2m) の拡散方程式（平面波で）", zero(sp.I * hb_s * sp.diff(sp.exp(sp.I * (k_ * xs - hb_s * k_**2 * t_ / (2 * m_s))), t_) + hb_s**2 / (2 * m_s) * sp.diff(sp.exp(sp.I * (k_ * xs - hb_s * k_**2 * t_ / (2 * m_s))), xs, 2)))
kk = 1.0; kp = 2.0
r4 = (kk - kp) / (kk + kp); t4 = 2 * kk / (kk + kp)
check("到達4(1) r = −1/3、t = 2/3", abs(r4 + 1 / 3) < 1e-12 and abs(t4 - 2 / 3) < 1e-12)
xg = np.linspace(-5, 0, 11)
psiL = np.exp(1j * kk * xg) + r4 * np.exp(-1j * kk * xg)
dpsiL = 1j * kk * (np.exp(1j * kk * xg) - r4 * np.exp(-1j * kk * xg))
jL = np.imag(np.conj(psiL) * dpsiL)
check("到達4(1) x<0 の確率流は場所によらず 8/9（ℏ/m = 1）", np.allclose(jL, 8 / 9))
check("到達4(1) x>0 の確率流 k′|t|² = 8/9", abs(kp * t4**2 - 8 / 9) < 1e-12)
check("到達4(1) 境界で ψ と ψ′ がつながる", abs(1 + r4 - t4) < 1e-12 and abs(1j * kk * (1 - r4) - 1j * kp * t4) < 1e-12)
check("到達4(2) R = 1/9、T = 8/9、和1", abs(r4**2 - 1 / 9) < 1e-12 and abs(kp / kk * t4**2 - 8 / 9) < 1e-12)
check("到達4(3) 確率密度は波打つ（1 ± 2/3 の幅）", abs(np.abs(psiL)**2).max() - abs(np.abs(psiL)**2).min() > 0.5)
E1w = pi**2 * hbar**2 / (2 * me * (0.50e-9)**2)
check("到達5(1) E1 = 2.41e-19 J = 1.51 eV、E2 6.03、E3 13.6", rel(E1w, 2.41e-19, 0.003) and abs(E1w / eV - 1.51) < 0.005 and abs(4 * E1w / eV - 6.03) < 0.01 and abs(9 * E1w / eV - 13.6) < 0.05)
check("到達5(2) 3E1 = 4.52 eV、274 nm", abs(3 * E1w / eV - 4.52) < 0.01 and abs(1240 / (3 * E1w / eV) - 274) < 1)
for n, val in ((1, 0.61), (2, 0.20)):
    Pn = quad(lambda x: 2 * math.sin(n * pi * x)**2, 1 / 3, 2 / 3)[0]
    form = 1 / 3 + sqrt(3) / (2 * pi) if n == 1 else 1 / 3 - sqrt(3) / (4 * pi)
    check(f"到達5(3) P_{n} = {val}（式と数値）", abs(Pn - form) < 1e-10 and abs(Pn - val) < 0.006)
check("到達5(3) かっこの中 −√3 と √3", abs(math.sin(4 * pi / 3) - math.sin(2 * pi / 3) + sqrt(3)) < 1e-12 and abs(math.sin(8 * pi / 3) - math.sin(4 * pi / 3) - sqrt(3)) < 1e-12)
al, mm, ww, hh = sp.symbols("alpha m omega hbar", positive=True)
ph1 = x_ * sp.exp(-al * x_**2)
Hph1 = -hh**2 / (2 * mm) * sp.diff(ph1, x_, 2) + mm * ww**2 * x_**2 / 2 * ph1
check("到達6(1) φ1 = x e^{−αx²} は 3ℏω/2", zero((Hph1 - sp.Rational(3, 2) * hh * ww * ph1).subs(al, mm * ww / (2 * hh))))
check("到達6(1) φ1′′ = (−6αx + 4α²x³)e^{−αx²}", zero(sp.diff(ph1, x_, 2) - (-6 * al * x_ + 4 * al**2 * x_**3) * sp.exp(-al * x_**2)))
check("到達6(1) 4α²ℏ²/(2m) = mω²/2", zero((4 * al**2 * hh**2 / (2 * mm)).subs(al, mm * ww / (2 * hh)) - mm * ww**2 / 2))
check("到達6(2) 振動の角振動数 (3/2 − 1/2)ω = ω", sp.Rational(3, 2) - sp.Rational(1, 2) == 1)
check("到達6(2) φ0φ1 は奇関数", zero((sp.exp(-al * x_**2) * ph1).subs(x_, -x_) + sp.exp(-al * x_**2) * ph1))
from scipy.integrate import solve_ivp
def shoot(eps):
    # ℏ = m = ω = 1、x = −6 で減る解から出発して x = 6 での値
    f = lambda x, y: [y[1], (x * x - 2 * eps) * y[0]]
    y0 = [math.exp(-18), 6 * math.exp(-18)]
    return solve_ivp(f, (-6, 6), y0, rtol=1e-10, atol=1e-30).y[0][-1]
check("到達6(3) E = ℏω では反対側でふえる（規格化できない）", abs(shoot(1.0)) > 1e3 * abs(shoot(0.5)) and abs(shoot(1.0)) > 1e-3)
x12 = quad(lambda x: 2 * math.sin(pi * x) * x * math.sin(2 * pi * x), 0, 1)[0]
check("到達7 ∫φ1 x φ2 = −16L/(9π²)", abs(x12 + 16 / (9 * pi**2)) < 1e-10)
check("到達7(1) 規格化と ⟨E⟩ = 7E1/4", abs(3 / 4 + 1 / 4 - 1) < 1e-15 and abs(3 / 4 * 1 + 1 / 4 * 4 - 7 / 4) < 1e-15)
check("到達7(2) 振れ幅 8√3L/(9π²) ≈ 0.156L", abs(2 * (sqrt(3) / 2) * (1 / 2) * x12 + 8 * sqrt(3) / (9 * pi**2)) < 1e-10 and abs(8 * sqrt(3) / (9 * pi**2) - 0.156) < 5e-4)
check("到達7(2) ω = 3E1/ℏ", 4 - 1 == 3)
p12 = quad(lambda x: 2 * math.sin(pi * x) * 2 * pi * math.cos(2 * pi * x), 0, 1)[0]
check("到達7(3) ∫φ1 φ2′ = −8/(3L)", abs(p12 + 8 / 3) < 1e-10)
Lq = 1.0; hq = 1.0; mq = 1.0
wq = 3 * pi**2 * hq / (2 * mq * Lq**2)
pmax_e = mq * 8 * sqrt(3) * Lq / (9 * pi**2) * wq
pmax_o = 2 * (sqrt(3) / 2) * (1 / 2) * hq * 8 / (3 * Lq)
check("到達7(3) ⟨p⟩ の最大 4√3ℏ/(3L) ≈ 2.31ℏ/L（エーレンフェストと演算子で同じ）", abs(pmax_e - 4 * sqrt(3) / 3) < 1e-12 and abs(pmax_o - 4 * sqrt(3) / 3) < 1e-12 and abs(4 * sqrt(3) / 3 - 2.31) < 0.005)
sg8 = 0.50e-9
p8 = sqrt(2 * me * 100 * eV)
check("到達8(1) ℏk0 = 5.40e-24、σ_p = ℏ/(2σ) ≈ 1.1e-25、約2%", rel(p8, 5.40e-24, 0.001) and rel(hbar / (2 * sg8), 1.1e-25, 0.05) and abs(hbar / (2 * sg8) / p8 - 0.02) < 0.002)
for sgv, k0v, kv in ((0.6, 2.0, 2.3), (1.1, -0.5, 0.1)):
    re_ = quad(lambda x: (2 * pi * sgv**2)**-0.25 * math.exp(-x * x / (4 * sgv**2)) * math.cos((k0v - kv) * x), -60, 60)[0]
    check(f"到達8(1) ψ̃ = (8πσ²)^(1/4) e^(−σ²(k−k0)²)（σ={sgv}）", rel(re_, (8 * pi * sgv**2)**0.25 * exp(-sgv**2 * (kv - k0v)**2), 1e-8))
check("到達8(1) |ψ̃|²/2π の標準偏差 1/(2σ)", rel(quad(lambda k: (k - 0)**2 * sqrt(2 * 0.7**2 / pi) * exp(-2 * 0.7**2 * k * k), -40, 40)[0], 1 / (4 * 0.7**2), 1e-8))
t08 = 2 * me * sg8**2 / hbar
check("到達8(2) t0 = 4.32e-15、√3 t0 = 7.5e-15", rel(t08, 4.32e-15, 0.002) and rel(sqrt(3) * t08, 7.5e-15, 0.005))
check("到達8(2) 速さ 5.93e6、44 nm", rel(p8 / me, 5.93e6, 0.002) and rel(p8 / me * sqrt(3) * t08, 4.4e-8, 0.01))
Xs, ss, us = sp.symbols("X s u", positive=True)
gpdf = sp.exp(-us**2 / (2 * ss**2)) / (ss * sp.sqrt(2 * sp.pi))
check("到達8(3) ⟨x³⟩ = X³ + 3Xs²（ガウス）", zero(sp.integrate((Xs + us)**3 * gpdf, (us, -sp.oo, sp.oo)) - (Xs**3 + 3 * Xs * ss**2)))
check("到達8(3) 差の割合 3s²/X² = 0.0075", abs(3 * (0.050 / 1.0)**2 - 0.0075) < 1e-12)

# ── 役7（書き手）で足した検算：審査の申し送りから ──
check("役7 到達1(1) 表示した途中の式：hc = 1.42 × 875 = 1242.5 eV·nm、h = 1242.5 × 1.60×10⁻²⁸/(3.00×10⁸) ≈ 6.63×10⁻³⁴、W ≈ 2.51 eV",
      abs(1.42 * 875 - 1242.5) < 1e-9 and abs(1242.5 * 1.60e-28 / 3.00e8 - 6.627e-34) < 0.001e-34 and abs(1242.5 / 250 - 2.46 - 2.51) < 0.005 and abs(1242.5 / 350 - 1.04 - 2.51) < 0.005)
# 第8節：T_rev/4 で ψ = ((1−i)ψ(x,0) − (1+i)ψ(L−x,0))/2（無限井戸、ばらばらの係数で）
_rng = np.random.default_rng(38)
_cn = _rng.normal(size=12) + 1j * _rng.normal(size=12)
_xs = np.linspace(0.0, 1.0, 201)
_phi = lambda n, x: np.sqrt(2) * np.sin(n * np.pi * x)
_psi0 = lambda x: sum(_cn[n - 1] * _phi(n, x) for n in range(1, 13))
_psiq = sum(_cn[n - 1] * _phi(n, _xs) * np.exp(-1j * n * n * np.pi / 2) for n in range(1, 13))
check("役7 第8節 T_rev/4 の式 ((1−i)ψ(x,0) − (1+i)ψ(L−x,0))/2（偶数の n の位相 1、奇数 −i）",
      np.max(np.abs(_psiq - ((1 - 1j) * _psi0(_xs) - (1 + 1j) * _psi0(1 - _xs)) / 2)) < 1e-10)
# 第7節：φ₁ の運動量の分布で |p| < h/(2L) の確率 ≈ 0.70（審査役 d の 7-1 の根拠。本文は「運動エネルギーは E₁ より小さくなれない」に直した）
def _phik(k):
    # φ₁ = √2 sin(πx)（L = 1）のフーリエ変換 ∫ φ₁ e^{−ikx} dx
    re = quad(lambda x: math.sqrt(2) * math.sin(math.pi * x) * math.cos(k * x), 0, 1)[0]
    im = -quad(lambda x: math.sqrt(2) * math.sin(math.pi * x) * math.sin(k * x), 0, 1)[0]
    return re * re + im * im
_Pin = quad(lambda k: _phik(k) / (2 * math.pi), -math.pi, math.pi, limit=200)[0]
_Ptot = quad(lambda k: _phik(k) / (2 * math.pi), -400, 400, limit=2000)[0]
check("役7 第7節 φ₁ の運動量の確率の合計 ≈ 1、|k| < π/L（|p| < h/(2L)）の確率 ≈ 0.70", abs(_Ptot - 1) < 2e-3 and abs(_Pin - 0.70) < 0.01)
# 第10節：2つの関数のパーセバルの等式 ∫ f* g dx = ∫ f̃* g̃ dk/(2π)（ガウスと k₀ つきのガウス）
_f = lambda x: math.exp(-x * x / 2)
_g = lambda x: math.exp(-(x - 0.3)**2 / 1.5)
_lhs = quad(lambda x: _f(x) * _g(x), -30, 30)[0]
def _ft(h, k):
    return complex(quad(lambda x: h(x) * math.cos(k * x), -30, 30, limit=200)[0], -quad(lambda x: h(x) * math.sin(k * x), -30, 30, limit=200)[0])
_rhs = quad(lambda k: (_ft(_f, k).conjugate() * _ft(_g, k)).real / (2 * math.pi), -15, 15, limit=200)[0]
check("役7 第10節 2つの関数のパーセバルの等式 ∫f*g dx = ∫f̃*g̃ dk/(2π)", abs(_lhs - _rhs) < 1e-6)


print("すべて OK" if ok_all else "NG があります")
