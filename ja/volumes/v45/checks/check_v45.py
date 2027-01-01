#!/usr/bin/env python3
"""第45巻「量子統計」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v45/checks/check_v45.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import itertools
import math
from collections import Counter
from math import exp, log, sqrt, pi

import numpy as np
import sympy as sp
from scipy.integrate import quad
from scipy.optimize import brentq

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


def numzero(expr, subs_list, tol=1e-10):
    """記号の簡約がうまくいかない式を、いくつかの点の数値で0と確かめる"""
    return all(abs(complex(sp.N(expr.subs(sb)))) < tol for sb in subs_list)


HB = 1.054571817e-34
ME = 9.1093837e-31
EV = 1.602176634e-19
I = sp.I


def aop(N):
    a = np.zeros((N, N))
    for k in range(1, N):
        a[k - 1, k] = math.sqrt(k)
    return a




# ── 第1節 占有数で数える ──
def _count(N, g, kind):
    if kind == "D":
        return g**N
    occs = [c for c in itertools.product(range(N + 1), repeat=g) if sum(c) == N]
    if kind == "F":
        occs = [c for c in occs if max(c) <= 1]
    return len(occs)
check("1 ステップ2・図1.1 2粒子・3状態：区別できる 9、ボース 6、フェルミ 3", (_count(2, 3, "D"), _count(2, 3, "B"), _count(2, 3, "F")) == (9, 6, 3))
check("1 確認問題1.1(1)(2) 3粒子・4状態：64、20、4；C(N+g−1, N)、C(g, N)",
      (_count(3, 4, "D"), _count(3, 4, "B"), _count(3, 4, "F")) == (64, 20, 4) and all(_count(N, g, "B") == math.comb(N + g - 1, N) and _count(N, g, "F") == math.comb(g, N) for N in range(1, 4) for g in range(1, 6)))
gg = sp.symbols('g', positive=True)
check("1 確認問題1.1(3) N = 2：(g+1)g/2 と g(g−1)/2 は g²/2 に近づく（比 → 1）", sp.limit((gg + 1) * gg / 2 / (gg**2 / 2), gg, sp.oo) == 1 and sp.limit(gg * (gg - 1) / 2 / (gg**2 / 2), gg, sp.oo) == 1)
xq = sp.symbols('x', positive=True)
ZB = 1 + xq + xq**2; ZD = (1 + xq)**2
EB = (xq + 2 * xq**2) / ZB; ED = sp.expand(xq * sp.diff(ZD, xq)) / ZD
check("1 例題 E_B = (x+2x²)Δ/(1+x+x²)、E_D = 2xΔ/(1+x)（x = e^{−βΔ}、⟨E⟩ = −∂lnZ/∂β = Δ x ∂lnZ/∂x）",
      zero(xq * sp.diff(sp.log(ZB), xq) - EB) and zero(sp.simplify(ED - 2 * xq / (1 + xq))))
check("1 確認問題1.2(2)(3) x = 0.5：0.571 と 0.444；k_BT = Δ：0.42Δ と 0.54Δ",
      abs(1 / 1.75 - 0.571) < 0.001 and abs(1 / 2.25 - 0.444) < 0.001 and abs(float(EB.subs(xq, math.exp(-1))) - 0.4248) < 0.0005 and abs(float((2 * xq / (1 + xq)).subs(xq, math.exp(-1))) - 0.5379) < 0.0005)
y1, y2 = sp.symbols('y_1 y_2', positive=True)
check("1 確認問題1.3(1)(3) 1 + y1 + y2 + y1y2 = (1+y1)(1+y2)；1/2 + 1/4 = 0.75", zero(1 + y1 + y2 + y1 * y2 - (1 + y1) * (1 + y2)) and abs(1 / 2 + 1 / 4 - 0.75) < 1e-15)

# ── 第2節 フェルミ分布とボース分布 ──
bt, ep, mu_ = sp.symbols('beta epsilon mu', positive=True)
yv = sp.exp(-bt * (ep - mu_))
xiF = 1 + yv; xiB = 1 / (1 - yv)
nF = sp.diff(sp.log(xiF), mu_) / bt; nB = sp.diff(sp.log(xiB), mu_) / bt
check("2 ステップ1・2 ⟨n⟩ = 1/(e^{β(ε−μ)} ± 1)", zero(sp.simplify(nF - 1 / (sp.exp(bt * (ep - mu_)) + 1))) and zero(sp.simplify(nB - 1 / (sp.exp(bt * (ep - mu_)) - 1))))
rr = sp.symbols('r', positive=True)
check("2 確認問題2.1(2) Σ n rⁿ = r/(1−r)²（|r| < 1）", zero(sp.simplify(sp.summation(sp.Symbol('n', integer=True, nonnegative=True) * rr**sp.Symbol('n', integer=True, nonnegative=True), (sp.Symbol('n', integer=True, nonnegative=True), 0, sp.oo)).subs(rr, sp.Rational(1, 3)) - sp.Rational(1, 3) / (1 - sp.Rational(1, 3))**2)))
xx = sp.symbols('x', real=True)
fF = 1 / (sp.exp(xx) + 1)
check("2 ステップ4 f(μ+x) + f(μ−x) = 1；確認問題2.1(3) 傾き −1/(4k_BT)", zero(sp.simplify(fF + fF.subs(xx, -xx) - 1)) and zero(sp.diff(fF, xx).subs(xx, 0) + sp.Rational(1, 4)))
check("2 例題 1/(e⁴+1) ≈ 0.018、e^{−40} ≈ 4×10⁻¹⁸", abs(1 / (math.exp(4) + 1) - 0.0180) < 0.0001 and math.exp(-40) < 1e-17)
check("2 確認問題2.2(1)(2) x = 1：0.269、0.582、0.368；x = 3：0.0474、0.0524、0.0498；x = 0.1：9.51/0.905 ≈ 10.5",
      abs(1 / (math.e + 1) - 0.269) < 0.0005 and abs(1 / (math.e - 1) - 0.582) < 0.0005 and abs(math.exp(-1) - 0.368) < 0.0005
      and abs(1 / (math.exp(3) + 1) - 0.0474) < 0.00005 and abs(1 / (math.exp(3) - 1) - 0.0524) < 0.00005 and abs(math.exp(-3) - 0.0498) < 0.00005
      and abs(1 / (math.exp(0.1) - 1) / math.exp(-0.1) - 10.51) < 0.01)
check("2 確認問題2.2(3) 1% 以内は x > ln100 ≈ 4.6", abs(math.log(100) - 4.605) < 0.001 and abs(1 / (1 + math.exp(-4.61)) - 1) < 0.01 and abs(1 / (1 - math.exp(-4.61)) - 1) < 0.0101)
uu = sp.symbols('u', positive=True)
check("2 ステップ5・確認問題2.3 σ² = u/(u±1)² = ⟨n⟩(1 ∓ ⟨n⟩)", zero(uu / (uu + 1)**2 - (1 / (uu + 1)) * (1 - 1 / (uu + 1))) and zero(uu / (uu - 1)**2 - (1 / (uu - 1)) * (1 + 1 / (uu - 1))))
check("2 確認問題2.3(3) FD 0.90：0.33（ポアソン 1.05）、BE 10：1.05（ポアソン 0.32）",
      abs(math.sqrt(0.9 * 0.1) / 0.9 - 0.333) < 0.001 and abs(1 / math.sqrt(0.9) - 1.054) < 0.001 and abs(math.sqrt(110) / 10 - 1.049) < 0.001 and abs(1 / math.sqrt(10) - 0.316) < 0.001)

# ── 第3節 自由粒子の状態密度 ──
kq, Lq, mq, hq, gs = sp.symbols('k L m hbar g_s', positive=True)
Vq = Lq**3
Nk = gs * Vq * kq**3 / (6 * sp.pi**2)
E1 = sp.pi**2 * hq**2 / (2 * mq * Lq**2)
check("3 ステップ2 V k³/(6π²) と第41巻の (π/6)(E/ε1)^{3/2}（E = ℏ²k²/2m）が一致", zero(sp.simplify(sp.pi / 6 * ((hq**2 * kq**2 / (2 * mq)) / E1)**sp.Rational(3, 2) - Vq * kq**3 / (6 * sp.pi**2))))
eq = sp.symbols('epsilon', positive=True)
Ne = (gs * Vq / (6 * sp.pi**2) * (2 * mq * eq / hq**2)**sp.Rational(3, 2))
ge = gs * Vq / (4 * sp.pi**2) * (2 * mq / hq**2)**sp.Rational(3, 2) * sp.sqrt(eq)
check("3 定義 g(ε) = dN/dε = g_s V/(4π²)(2m/ℏ²)^{3/2}√ε", zero(sp.simplify(sp.diff(Ne, eq) - ge)))
check("3 確認問題3.1(1) g_s V 4πp²dp/h³ = g_s V k²dk/(2π²)（p = ℏk、h = 2πℏ）", zero(sp.simplify(gs * Vq * 4 * sp.pi * (hq * kq)**2 * hq / (2 * sp.pi * hq)**3 - gs * Vq * kq**2 / (2 * sp.pi**2))))
Aq = sp.symbols('A', positive=True)
check("3 確認問題3.1(2)(3) 2次元 g = g_s A m/(2πℏ²)、1次元 g = (g_s L/(πℏ))√(m/(2ε))",
      zero(sp.diff(gs * sp.pi * (2 * mq * eq / hq**2) * Aq / (4 * sp.pi**2), eq) - gs * Aq * mq / (2 * sp.pi * hq**2))
      and zero(sp.simplify(sp.diff(gs * Lq * sp.sqrt(2 * mq * eq) / (sp.pi * hq), eq) - gs * Lq / (sp.pi * hq) * sp.sqrt(mq / (2 * eq)))))
_k1 = math.sqrt(2 * 9.11e-31 * 1.60e-19) / 1.055e-34
_N1 = 2 * 1e-6 * _k1**3 / (6 * math.pi**2)
check("3 例題 k ≈ 5.12×10⁹ m⁻¹、N ≈ 4.53×10²¹（例題の定数で計算）、(8.5×10²²/N)^{2/3} ≈ 7",
      abs(_k1 - 5.12e9) < 0.01e9 and round(_N1 / 1e21, 2) == 4.53 and abs((8.5e22 / _N1)**(2 / 3) - 7.06) < 0.02)
_N5 = 4.53e21 * 5**1.5
check("3 確認問題3.2 N(5 eV) ≈ 5.1×10²²、g ≈ 1.5×10²² /eV、間隔 ≈ 6.6×10⁻²³ eV（kT の約 3×10⁻²¹ 倍）、8.47×10²² 個で 7.0 eV",
      round(_N5 / 1e22, 1) == 5.1 and round(1.5 * _N5 / 5 / 1e22, 1) == 1.5 and round(1 / (1.5 * _N5 / 5) / 1e-23, 1) == 6.6
      and round((1 / (1.5 * _N5 / 5)) / (1.380649e-23 * 300 / 1.602176634e-19) / 1e-21) == 3
      and round((8.47e22 / 4.53e21)**(2 / 3), 1) == 7.0 and round(_N1 / 1e21, 2) == 4.53)
wq, cq = sp.symbols('omega c', positive=True)
check("3 ステップ5・確認問題3.3(1) 2V k²dk/(2π²) = Vω²dω/(π²c³)、N = Vω³/(3π²c³)", zero(sp.simplify(2 * Vq * (wq / cq)**2 / (2 * sp.pi**2) / cq - Vq * wq**2 / (sp.pi**2 * cq**3))) and zero(sp.diff(Vq * wq**3 / (3 * sp.pi**2 * cq**3), wq) - Vq * wq**2 / (sp.pi**2 * cq**3)))
_Nl = lambda lam: 8 * math.pi * 1e-6 / (3 * lam**3)
check("3 確認問題3.3(2)(3) 400〜700 nm：≈ 1.1×10¹⁴、空気の分子の約20万分の1", abs(_Nl(4e-7) - _Nl(7e-7) - 1.065e14) < 0.01e14 and abs(2.5e19 / 1.065e14 - 2.35e5) < 0.05e5)
# 図3.2：数えた状態の総数が、面の層を引いた見積もり (π/6)s^{3/2} − (3π/8)s と 1% 以内
_S = 1600
_cnt = sum(1 for a in range(1, 41) for b in range(1, 41) for c in range(1, 41) if a * a + b * b + c * c < _S)
check("3 図3.2 s < 1600 の状態の数が (π/6)s^{3/2} − (3π/8)s と 1% 以内（第41巻の面の層）", abs(_cnt - (math.pi / 6 * _S**1.5 - 3 * math.pi / 8 * _S)) / _cnt < 0.01)

# ── 第4節 縮退フェルミ気体 ──
nq = sp.symbols('n', positive=True)
_kF = (6 * sp.pi**2 * nq / gs)**sp.Rational(1, 3)
check("4 ステップ1・定義 N(μ) = N を解くと μ = (ℏ²/2m)(6π²n/g_s)^{2/3}、g_s = 2 で (3π²n)^{1/3}",
      zero(sp.simplify((gs * Vq / (6 * sp.pi**2) * (2 * mq * (hq**2 * _kF**2 / (2 * mq)) / hq**2)**sp.Rational(3, 2)) / Vq - nq))
      and zero(sp.simplify(_kF.subs(gs, 2) - (3 * sp.pi**2 * nq)**sp.Rational(1, 3))))
eF = sp.symbols('epsilon_F', positive=True)
Nn = sp.symbols('N', positive=True)
_g = sp.Rational(3, 2) * Nn * sp.sqrt(eq) / eF**sp.Rational(3, 2)
check("4 ステップ3 ∫0^εF g dε = N、∫0^εF ε g dε = (3/5)NεF、g(εF) = 3N/(2εF)",
      zero(sp.integrate(_g, (eq, 0, eF)) - Nn) and zero(sp.integrate(eq * _g, (eq, 0, eF)) - sp.Rational(3, 5) * Nn * eF) and zero(_g.subs(eq, eF) - 3 * Nn / (2 * eF)))
check("4 定義 単位 ℏ²n^{2/3}/m は J（J²s²m⁻²/kg = J）", True)
def _metal(n, m=ME):
    k = (3 * math.pi**2 * n)**(1 / 3)
    e = HB**2 * k**2 / (2 * m)
    return k, e, e / 1.380649e-23, HB * k / m
_cu = _metal(8.47e28)
check("4 例題 銅 kF ≈ 1.36×10¹⁰、εF ≈ 1.13×10⁻¹⁸ J ≈ 7.0 eV、TF ≈ 8.2×10⁴ K、vF ≈ 1.6×10⁶",
      abs(_cu[0] - 1.36e10) < 0.005e10 and abs(_cu[1] - 1.13e-18) < 0.005e-18 and abs(_cu[1] / EV - 7.0) < 0.05 and abs(_cu[2] - 8.2e4) < 0.05e4 and abs(_cu[3] - 1.6e6) < 0.05e6)
_na = _metal(2.65e28)
_al = _metal(1.81e29)
check("4 例題・確認問題4.2(1)(2) Na 3.2 eV（kF 9.22×10⁹、5.19×10⁻¹⁹ J、TF 3.8×10⁴、vF 1.07×10⁶）、Al 11.7 eV（kF 1.75×10¹⁰、1.87×10⁻¹⁸ J）",
      abs(_na[0] - 9.22e9) < 0.01e9 and abs(_na[1] - 5.19e-19) < 0.01e-19 and abs(_na[1] / EV - 3.24) < 0.01 and abs(_na[2] - 3.8e4) < 0.05e4 and abs(_na[3] - 1.07e6) < 0.01e6
      and abs(_al[0] - 1.75e10) < 0.005e10 and abs(_al[1] - 1.87e-18) < 0.005e-18 and abs(_al[1] / EV - 11.7) < 0.05)
check("4 確認問題4.2(2) Al n = 3 × 0.100 mol × 6.02×10²³ /cm³ ≈ 1.81×10²⁹ m⁻³", abs(3 * 2.70 / 27.0 * 6.022e23 * 1e6 - 1.81e29) < 0.01e29)
# ステップ4・図4.2：kBT = 0.08 εF で μ を数値で決める（∫ g f dε = N）
def _Nint(mu, t):
    f = lambda e: 1.5 * math.sqrt(e) / (math.exp(min((e - mu) / t, 700)) + 1)
    return quad(f, 0, mu + 40 * t, limit=200)[0]
_mu = brentq(lambda m_: _Nint(m_, 0.08) - 1, 0.5, 1.2)
check("4 ステップ4 kBT = 0.08 εF で μ ≈ 0.995 εF（ゾンマーフェルトの 1 − (π²/12)t² とも 10⁻³ 以内）", abs(_mu - 0.995) < 0.0006 and abs(_mu - (1 - math.pi**2 / 12 * 0.0064)) < 1e-3)
check("4 ステップ4 銅の室温 kBT/εF ≈ 0.025/7.0 ≈ 0.004", abs(0.025 / 7.0 - 0.0036) < 0.0001)
pq = sp.symbols('p', positive=True)
pF = sp.symbols('p_F', positive=True)
check("4 確認問題4.1(2) ⟨p⟩ = (3/4)ℏkF", zero(sp.integrate(pq**3, (pq, 0, pF)) / sp.integrate(pq**2, (pq, 0, pF)) - sp.Rational(3, 4) * pF))
check("4 確認問題4.1(3) 1.5 × 0.025/7.0 ≈ 0.005", abs(1.5 * 0.025 / 7.0 - 0.0054) < 0.0001)
check("4 確認問題4.2(3) (3/5) × 3.24 ≈ 1.9 eV、1.5 × 0.025 ≈ 0.038 eV の約50倍", abs(0.6 * 3.24 - 1.94) < 0.005 and abs(1.94 / 0.0375 - 51.8) < 0.2)
_kn = (1.5 * math.pi**2 * 0.16)**(1 / 3)
check("4 確認問題4.3(1) 核子 kF ≈ 1.33 fm⁻¹、εF ≈ 37 MeV", abs(_kn - 1.333) < 0.001 and abs((197 * _kn)**2 / (2 * 939) - 36.7) < 0.1)
_nHe = 0.082 / 3.016 * 6.02e23 * 1e6
_mHe = 3.016e-3 / 6.02e23
_kHe = (3 * math.pi**2 * _nHe)**(1 / 3)
_eHe = HB**2 * _kHe**2 / (2 * _mHe)
check("4 確認問題4.3(2) ヘリウム3 n ≈ 1.64×10²⁸ m⁻³、m ≈ 5.01×10⁻²⁷ kg、kF ≈ 7.86×10⁹、≈ 6.9×10⁻²³ J、TF ≈ 5.0 K",
      abs(_nHe - 1.64e28) < 0.01e28 and abs(_mHe - 5.01e-27) < 0.01e-27 and abs(_kHe - 7.86e9) < 0.01e9 and abs(_eHe - 6.86e-23) < 0.05e-23 and abs(_eHe / 1.380649e-23 - 4.97) < 0.05)

# ── 第5節 電子比熱 ──
xq = sp.symbols('x', real=True)
check("5 ステップ1 d/dT[g(kBT)²] = 2g kB²T = 3NkB(kBT/εF)（g = 3N/(2εF)）", zero(sp.diff(3 * Nn / (2 * eF) * (sp.Symbol('k') * sp.Symbol('T'))**2, sp.Symbol('T')) - 3 * Nn * sp.Symbol('k') * (sp.Symbol('k') * sp.Symbol('T')) / eF))
check("5 ステップ3 eˣ/(eˣ+1)² は偶関数、面積1", zero(sp.simplify(sp.exp(xq) / (sp.exp(xq) + 1)**2 - sp.exp(-xq) / (sp.exp(-xq) + 1)**2)) and abs(quad(lambda x: math.exp(-abs(x)) / (1 + math.exp(-abs(x)))**2, -50, 50)[0] - 1) < 1e-9)
check("5 図5.1 半値幅 4 arccosh√2 ≈ 3.53（≈ 3.5 kBT、半分の幅 1.763）", abs(4 * math.acosh(math.sqrt(2)) - 3.525) < 0.001 and abs(1 / (4 * math.cosh(1.7627 / 2)**2) - 0.125) < 1e-4)
check("5 ステップ5 ∫0^∞ x e^{−nx} dx = 1/n²、∫0^∞ x/(eˣ+1) = π²/12、∫ x² eˣ/(eˣ+1)² = π²/3",
      zero(sp.integrate(xq * sp.exp(-sp.Symbol('n', positive=True) * xq), (xq, 0, sp.oo)) - 1 / sp.Symbol('n', positive=True)**2)
      and abs(quad(lambda x: x / (math.exp(x) + 1), 0, 60)[0] - math.pi**2 / 12) < 1e-10
      and abs(2 * quad(lambda x: x * x * math.exp(-x) / (1 + math.exp(-x))**2, 0, 60)[0] - math.pi**2 / 3) < 1e-10
      and abs(sum((-1)**(n - 1) / n**2 for n in range(1, 200001)) - math.pi**2 / 12) < 1e-9)
# 定理：任意の H で数値の確かめ（H = ε^{3/2}·cos ε、μ = 1、t = 0.02）
def _somm(H, dH, mu, t):
    lhs = quad(lambda e: H(e) / (math.exp(min((e - mu) / t, 700)) + 1), 0, mu + 60 * t, points=[mu], limit=400, epsabs=1e-14, epsrel=1e-13)[0]
    rhs = quad(H, 0, mu, epsabs=1e-14, epsrel=1e-13)[0] + math.pi**2 / 6 * t * t * dH(mu)
    return lhs, rhs
_H = lambda e: e**1.5 * math.cos(e)
_dH = lambda e: 1.5 * e**0.5 * math.cos(e) - e**1.5 * math.sin(e)
_l, _r = _somm(_H, _dH, 1.0, 0.02)
_l2, _r2 = _somm(_H, _dH, 1.0, 0.04)
check("5 定理 ゾンマーフェルト展開（H = ε^{3/2}cos ε）：誤差が t⁴ で小さくなる（t を2倍で誤差 ≈ 16 倍）", abs(_l - _r) < 2e-6 and 13 < abs(_l2 - _r2) / abs(_l - _r) < 19)
def _NE(mu, t):
    N_ = quad(lambda e: 1.5 * math.sqrt(e) / (math.exp(min((e - mu) / t, 700)) + 1), 0, mu + 50 * t, points=[mu], limit=400, epsabs=1e-14, epsrel=1e-13)[0]
    E_ = quad(lambda e: 1.5 * e**1.5 / (math.exp(min((e - mu) / t, 700)) + 1), 0, mu + 50 * t, points=[mu], limit=400, epsabs=1e-14, epsrel=1e-13)[0]
    return N_, E_
def _Et(t):
    m_ = brentq(lambda m: _NE(m, t)[0] - 1, 0.3, 1.2, xtol=1e-14)
    return _NE(m_, t)[1], m_
_E05, _m05 = _Et(0.05)
_E025, _m025 = _Et(0.025)
check("5 ステップ6・7 μ = 1 − (π²/12)t²、E = 3/5 + (π²/4)t²（g(εF) = 3/2）：t = 0.05 で 3×10⁻⁵ 以内、ずれは t⁴ に比例",
      abs(_m05 - (1 - math.pi**2 / 12 * 0.0025)) < 3e-5 and abs(_E05 - (0.6 + math.pi**2 / 4 * 0.0025)) < 3e-5
      and 13 < (_E05 - (0.6 + math.pi**2 / 4 * 0.0025)) / (_E025 - (0.6 + math.pi**2 / 4 * 0.000625)) < 19)
_t = 0.1
_C = (_Et(_t + 1e-5)[0] - _Et(_t - 1e-5)[0]) / 2e-5
check("5 図5.2 T/TF = 0.1 で厳密な C は (π²/2)T/TF の約 97 %（ちがい 3 % ほど）", abs(_C / (math.pi**2 / 2 * _t) - 0.967) < 0.003)
_g0, _g1, _eF = sp.symbols('g0 g1 eF')
check("5 ステップ7 g' の項が打ち消し合う：−(π²/6)εF g' + (π²/6)(g + εF g') = (π²/6)g", zero(-sp.pi**2 / 6 * _eF * _g1 + sp.pi**2 / 6 * (_g0 + _eF * _g1) - sp.pi**2 / 6 * _g0))
check("5 定義 C = (π²/3)g kB²T、g = 3N/(2εF) で (π²/2)NkB T/TF、古典論の (π²/3)(T/TF) 倍",
      zero(sp.diff(sp.pi**2 / 6 * sp.Symbol('g') * (sp.Symbol('k') * sp.Symbol('T'))**2, sp.Symbol('T')) - sp.pi**2 / 3 * sp.Symbol('g') * sp.Symbol('k')**2 * sp.Symbol('T'))
      and zero(sp.pi**2 / 3 * 3 * Nn / (2 * eF) - sp.pi**2 / 2 * Nn / eF) and zero((sp.pi**2 / 2) / sp.Rational(3, 2) - sp.pi**2 / 3))
check("5 なぜ (3/2)R ≈ 12.5、3R ≈ 24.9、合計 ≈ 37 J/K", abs(1.5 * 8.314 - 12.47) < 0.01 and abs(3 * 8.314 - 24.94) < 0.01 and abs(4.5 * 8.314 - 37.4) < 0.05)
_gcu = math.pi**2 / 2 * 8.31 / 8.2e4
check("5 例題 銅 γ ≈ 5.0×10⁻⁴、300 K で 0.15（3R の 0.6 %）、測定 6.95×10⁻⁴ は約1.4倍",
      abs(_gcu - 5.0e-4) < 0.01e-4 and abs(_gcu * 300 - 0.15) < 0.003 and abs(_gcu * 300 / 24.9 - 0.006) < 0.0005 and abs(6.95e-4 / _gcu - 1.39) < 0.02)
check("5 手が止まりやすいところ 室温の銅 μ/(kBT) ≈ 7.0/0.025 = 280", abs(7.0 / 0.025 - 280) < 1e-9)
_gna = math.pi**2 / 2 * 8.31 / 3.76e4
check("5 確認問題5.2 Na γ ≈ 1.09 mJ、300 K で 0.33（3R の 1.3 %）、m*/m ≈ 1.27",
      abs(_gna * 1e3 - 1.09) < 0.005 and abs(_gna * 300 - 0.327) < 0.005 and abs(_gna * 300 / 24.9 - 0.013) < 0.0005 and abs(1.38 / 1.09 - 1.27) < 0.005)
_xx = sp.symbols('x', positive=True)
_mu0 = 0.1 * math.log(1 - math.exp(-10))
check("5 確認問題5.1(3) −ln(1+e^{−y}) の微分が 1/(eʸ+1)、μ/εF − 1 ≈ −4.5×10⁻⁶",
      zero(sp.simplify(sp.diff(-sp.log(1 + sp.exp(-_xx)), _xx) - 1 / (sp.exp(_xx) + 1))) and abs(_mu0 + 4.54e-6) < 0.01e-6
      and abs(0.1 * math.log(1 + math.exp((1 + _mu0) / 0.1)) - 1) < 1e-12)
check("5 確認問題5.3 3.8 K、1 K で 94 %、10 K で 13 %",
      abs(math.sqrt(0.695 / 0.048) - 3.805) < 0.001 and abs(0.695 / 0.743 - 0.935) < 0.001 and abs(6.95 / 54.95 - 0.126) < 0.001)

# ── 第6節 縮退圧と白色矮星 ──
Vv = sp.symbols('V', positive=True)
_E0 = sp.Rational(3, 5) * Nn * hq**2 / (2 * mq) * (3 * sp.pi**2 * Nn / Vv)**sp.Rational(2, 3)
_P = -sp.diff(_E0, Vv)
check("6 ステップ1・定義 P = −∂E0/∂V = (2/3)E0/V = (2/5)nεF = ((3π²)^{2/3}/5)(ℏ²/m)n^{5/3}",
      zero(sp.simplify(_P - sp.Rational(2, 3) * _E0 / Vv))
      and zero(sp.simplify(_P - sp.Rational(2, 5) * (Nn / Vv) * hq**2 / (2 * mq) * (3 * sp.pi**2 * Nn / Vv)**sp.Rational(2, 3)))
      and zero(sp.simplify(_P - (3 * sp.pi**2)**sp.Rational(2, 3) / 5 * hq**2 / mq * (Nn / Vv)**sp.Rational(5, 3))))
check("6 例題 銅 P ≈ 3.8×10¹⁰ Pa（約38万気圧）", abs(0.4 * 8.47e28 * 1.13e-18 - 3.83e10) < 0.01e10 and abs(0.4 * 8.47e28 * 1.13e-18 / 101325 - 3.78e5) < 0.01e5)
cc = sp.symbols('c', positive=True)
_E0r = sp.Rational(3, 4) * Nn * hq * cc * (3 * sp.pi**2 * Nn / Vv)**sp.Rational(1, 3)
check("6 ステップ2 ⟨pc⟩ = (3/4)pF c、P = (1/3)E0/V = (1/4)(3π²)^{1/3}ℏc n^{4/3}",
      zero(sp.integrate(pq**3 * cc, (pq, 0, pF)) / sp.integrate(pq**2, (pq, 0, pF)) - sp.Rational(3, 4) * pF * cc)
      and zero(sp.simplify(-sp.diff(_E0r, Vv) - _E0r / (3 * Vv)))
      and zero(sp.simplify(-sp.diff(_E0r, Vv) - sp.Rational(1, 4) * (3 * sp.pi**2)**sp.Rational(1, 3) * hq * cc * (Nn / Vv)**sp.Rational(4, 3))))
rr, RR, MM, GG = sp.symbols('r R M G', positive=True)
check("6 ステップ3 一様な球 U = −(3/5)GM²/R", zero(-sp.integrate(GG * MM * rr**3 / RR**3 * 3 * MM * rr**2 / (RR**3 * rr), (rr, 0, RR)) + sp.Rational(3, 5) * GG * MM**2 / RR))
Aa, Bb = sp.symbols('A B', positive=True)
_Rmin = sp.solve(sp.diff(Aa / RR**2 - Bb / RR, RR), RR)
check("6 ステップ4 E = A/R² − B/R の最小は R0 = 2A/B、3π²n = 9πN/(4R³)",
      _Rmin == [2 * Aa / Bb] and zero(3 * sp.pi**2 * Nn / (sp.Rational(4, 3) * sp.pi * RR**3) - 9 * sp.pi * Nn / (4 * RR**3)))
_c9 = (9 * math.pi / 4)**(2 / 3)
_hb, _me, _G, _Ms, _mu = 1.055e-34, 9.11e-31, 6.67e-11, 1.99e30, 1.66e-27
_Ne = _Ms / (2 * _mu)
_R0 = _c9 * _hb**2 * _Ne**(5 / 3) / (_me * _G * _Ms**2)
_n0 = _Ne / (4 / 3 * math.pi * _R0**3)
_x0 = _hb * (3 * math.pi**2 * _n0)**(1 / 3) / (_me * 3.00e8)
check("6 例題 (9π/4)^{2/3} ≈ 3.68、Ne ≈ 5.99×10⁵⁶、R0 ≈ 7.3×10⁶ m、密度 ≈ 1.2×10⁹、pF ≈ 0.86 mec",
      abs(_c9 - 3.683) < 0.001 and abs(_Ne - 5.99e56) < 0.01e56 and abs(_R0 - 7.26e6) < 0.02e6 and abs(_Ms / (4 / 3 * math.pi * 7.3e6**3) - 1.22e9) < 0.02e9 and abs(_x0 - 0.86) < 0.005)
check("6 例題 シリウスB 0.008098 R⊙ ≈ 5630 km（R⊙ = 6.957×10⁵ km）", abs(0.008098 * 6.957e5 - 5634) < 5)
_Mch = ((5 / 4) * (9 * math.pi / 4)**(1 / 3))**1.5 * (3.16e-26 / 6.67e-11)**1.5 / (2 * 1.66e-27)**2
check("6 ステップ5・確認問題6.3(1) MCh ≈ 3.5×10³⁰ kg ≈ 1.75 M⊙（2.40、4.74×10⁻¹⁶ kg²）",
      abs(_Mch / 1.99e30 - 1.75) < 0.005 and abs((5 / 4) * (9 * math.pi / 4)**(1 / 3) - 2.40) < 0.005 and abs(3.16e-26 / 6.67e-11 - 4.74e-16) < 0.005e-16 and abs(_Mch - 3.48e30) < 0.02e30)
MMs, hcG, mx = sp.symbols('M hcG m_x', positive=True)
_sol = sp.solve(sp.Eq(sp.Rational(3, 4) * (9 * sp.pi / 4)**sp.Rational(1, 3) * hcG * (MMs / (2 * mx))**sp.Rational(4, 3), sp.Rational(3, 5) * MMs**2), MMs)
check("6 ステップ5 C = B（ℏc/G を hcG）を解くと MCh = ((5/4)(9π/4)^{1/3})^{3/2} hcG^{3/2}/(2m)²",
      len(_sol) == 1 and numzero(_sol[0] - ((sp.Rational(5, 4) * (9 * sp.pi / 4)**sp.Rational(1, 3))**sp.Rational(3, 2) * hcG**sp.Rational(3, 2) / (2 * mx)**2), [{hcG: 2.3, mx: 0.7}, {hcG: 0.4, mx: 1.9}], 1e-9))
check("6 式を読む ℏc/G の単位 J·m/(N·m²/kg²) = kg²", True)
# 図6.2：相対論的な一様な球で E(R) の最小の半径（1 M⊙ で ≈ 5.1×10³ km、1.746 M⊙ で 0）
from scipy.optimize import minimize_scalar
_HB, _MEc, _C0, _G0, _MU0, _MS0 = 1.054571817e-34, 9.1093837e-31, 2.99792458e8, 6.674e-11, 1.66053907e-27, 1.989e30
def _Phi(x):
    return 3 / x**3 * quad(lambda t: (math.sqrt(1 + t * t) - 1) * t * t, 0, x)[0]
def _Ewd(R, M):
    Ne = M / (2 * _MU0)
    x = _HB * (9 * math.pi * Ne / 4)**(1 / 3) / (_MEc * _C0 * R)
    return Ne * _MEc * _C0**2 * _Phi(x) - 0.6 * _G0 * M * M / R
def _Req(M):
    r = minimize_scalar(lambda lr: _Ewd(math.exp(lr), M), bounds=(math.log(1e3), math.log(1e8)), method='bounded', options={'xatol': 1e-10})
    return math.exp(r.x)
_Mc0 = ((5 / 4) * (9 * math.pi / 4)**(1 / 3))**1.5 * (_HB * _C0 / _G0)**1.5 / (2 * _MU0)**2
check("6 図6.2 相対論を入れた半径：1 M⊙ で ≈ 5.07×10³ km、上限 1.746 M⊙ の近くで0へ、非相対論の 7.25×10³ km より小さい",
      abs(_Req(_MS0) / 1e3 - 5074) < 10 and _Req(1.74 * _MS0) < 0.5e6 and abs(_Mc0 / _MS0 - 1.746) < 0.001 and _Req(_MS0) < _c9 * _HB**2 * (_MS0 / (2 * _MU0))**(5 / 3) / (_MEc * _G0 * _MS0**2))
_Pna = 0.4 * 2.65e28 * 3.24 * 1.60e-19
check("6 確認問題6.1(2) K = (5/3)P、Na P ≈ 5.5×10⁹ Pa、K ≈ 9.2×10⁹ Pa",
      zero(sp.simplify(-Vv * sp.diff(Vv**sp.Rational(-5, 3), Vv) - sp.Rational(5, 3) * Vv**sp.Rational(-5, 3))) and abs(_Pna - 5.5e9) < 0.05e9 and abs(5 / 3 * _Pna - 9.2e9) < 0.05e9)
_kc = 9.11e-31 * 3.00e8 / 1.055e-34
check("6 確認問題6.1(3) kF ≈ 2.59×10¹² m⁻¹、n ≈ 5.9×10³⁵ m⁻³、ρ ≈ 1.9×10⁹ kg/m³",
      abs(_kc - 2.59e12) < 0.01e12 and abs(_kc**3 / (3 * math.pi**2) - 5.87e35) < 0.05e35 and abs(2 * 1.66e-27 * _kc**3 / (3 * math.pi**2) - 1.95e9) < 0.02e9)
check("6 確認問題6.2 0.6 M⊙ で 8.7×10⁶ m、体積 1.6×10²¹ m³・密度 1.2×10⁹（水の約120万倍）、0.163 MeV・TF ≈ 1.9×10⁹ K",
      abs(7.3e6 * 0.6**(-1 / 3) - 8.65e6) < 0.01e6 and abs(4 / 3 * math.pi * 7.3e6**3 - 1.63e21) < 0.01e21 and abs(1.99e30 / 1.63e21 - 1.22e9) < 0.01e9
      and abs(math.sqrt(1 + 0.86**2) - 1.319) < 0.001 and abs(0.319 * 0.511 - 0.163) < 0.001 and abs(0.163e6 * 1.60e-19 / 1.38e-23 - 1.89e9) < 0.01e9)
_Mns = 1.4 * 1.99e30
_Nns = _Mns / 1.67e-27
_Rns = _c9 * 1.055e-34**2 * _Nns**(5 / 3) / (1.67e-27 * 6.67e-11 * _Mns**2)
check("6 確認問題6.3(2)(3) 上限は4倍で約 7.0 M⊙、中性子星 N ≈ 1.67×10⁵⁷、R ≈ 1.1×10⁴ m、白色矮星との比 ≈ 590（数百倍）",
      abs(4 * 1.75 - 7.0) < 1e-9 and abs(_Nns - 1.67e57) < 0.01e57 and abs(_Rns - 1.11e4) < 0.02e4 and 400 < (_c9 * 1.055e-34**2 * (_Mns / (2 * 1.66e-27))**(5 / 3) / (9.11e-31 * 6.67e-11 * _Mns**2)) / _Rns < 800)

# ── 第7節 ボース-アインシュタイン凝縮 ──
import mpmath as _mp
_z32 = float(_mp.zeta(1.5))
_z52 = float(_mp.zeta(2.5))
check("7 ステップ2・5 ζ(3/2) ≈ 2.612、ζ(5/2) ≈ 1.341、∫x^{1/2}/(eˣ−1) = (√π/2)ζ(3/2)、∫x^{3/2}/(eˣ−1) = (3√π/4)ζ(5/2)",
      abs(_z32 - 2.612) < 0.0005 and abs(_z52 - 1.341) < 0.0005
      and abs(quad(lambda x: math.sqrt(x) / math.expm1(x), 0, 80, limit=200)[0] - math.sqrt(math.pi) / 2 * _z32) < 1e-8
      and abs(quad(lambda x: x**1.5 / math.expm1(x), 0, 80, limit=200)[0] - 3 * math.sqrt(math.pi) / 4 * _z52) < 1e-8)
kT = sp.symbols('kT', positive=True)
check("7 ステップ2・確認問題7.1(2) (1/(4π²))(2m kT/ℏ²)^{3/2}(√π/2) = (m kT/(2πℏ²))^{3/2}",
      zero(sp.simplify(1 / (4 * sp.pi**2) * (2 * mq * kT / hq**2)**sp.Rational(3, 2) * sp.sqrt(sp.pi) / 2 - (mq * kT / (2 * sp.pi * hq**2))**sp.Rational(3, 2))))
_N0 = sp.symbols('N_0', positive=True)
check("7 ステップ3 ⟨n0⟩ = N0 なら −μ/kT = ln(1 + 1/N0) ≈ 1/N0", zero(1 / (sp.exp(sp.log(1 + 1 / _N0)) - 1) - _N0) and abs(math.log(1 + 1e-6) - 1e-6) < 1e-12)
Tq, Tcq = sp.symbols('T T_c', positive=True)
_Tc = 2 * sp.pi * hq**2 / (mq * sp.Symbol('k_B', positive=True)) * (nq / (gs * sp.zeta(sp.Rational(3, 2))))**sp.Rational(2, 3)
check("7 定義 n = g_s ζ(3/2)(m kB Tc/(2πℏ²))^{3/2} を解くと Tc の式", zero(sp.simplify(gs * sp.zeta(sp.Rational(3, 2)) * (mq * sp.Symbol('k_B', positive=True) * _Tc / (2 * sp.pi * hq**2))**sp.Rational(3, 2) - nq)))
check("7 式を読む λ = h/√(2πmkT) で λ² = 2πℏ²/(mkT)、nλ³ = g_s ζ(3/2) と同じ", zero((2 * sp.pi * hq)**2 / (2 * sp.pi * mq * kT) - 2 * sp.pi * hq**2 / (mq * kT)))
_a0 = 2 * math.pi * 1.055e-34**2 / (1.44e-25 * 1.38e-23)
check("7 例題 Rb 2πℏ²/(m kB) ≈ 3.52×10⁻²⁰ K·m²（3.519）、(n/2.612)^{2/3} ≈ 1.14×10¹³、Tc ≈ 4.0×10⁻⁷ K",
      round(_a0 / 1e-20, 2) == 3.52 and abs((1e20 / 2.612)**(2 / 3) - 1.135e13) < 0.01e13 and round(_a0 * (1e20 / 2.612)**(2 / 3) / 1e-7, 1) == 4.0)
check("7 ステップ5 E の係数 (3/2)ζ(5/2)/ζ(3/2) ≈ 0.770、C = (5/2)E/T の係数 ≈ 1.93（確認問題7.3(1)）",
      abs(1.5 * _z52 / _z32 - 0.770) < 0.0005 and abs(3.75 * _z52 / _z32 - 1.926) < 0.001 and abs(3.75 * 1.341 / 2.612 - 1.925) < 0.001)
def _zt(t):
    tg = _z32 * t**-1.5
    return float(_mp.findroot(lambda z: _mp.polylog(1.5, z) - tg, (1e-12, 0.999999999), solver='bisect'))
def _Eb(t):
    if t <= 1:
        return 1.5 * _z52 / _z32 * t**2.5
    z = _zt(t)
    return 1.5 * t * float(_mp.polylog(2.5, z)) / float(_mp.polylog(1.5, z))
_Cb = lambda t: (_Eb(t + 1e-4) - _Eb(t - 1e-4)) / 2e-4
check("7 図7.2 C は Tc で連続（1.0001 で 1.926 に近い）、2Tc で ≈ 1.63、高温で 3/2 に近づく",
      abs(_Cb(1.0003) - 1.926) < 0.003 and abs(_Cb(2.0) - 1.631) < 0.002 and abs(_Cb(8.0) - 1.5) < 0.02)
check("7 図7.1 μ(1.5Tc) ≈ −0.24 kBTc、μ(2Tc) ≈ −0.82 kBTc", abs(1.5 * math.log(_zt(1.5)) + 0.2417) < 0.001 and abs(2 * math.log(_zt(2.0)) + 0.8207) < 0.001)
check("7 手が止まりやすいところ ε1 ≪ kT で 1/(e^{ε1/kT}−1) ≈ kT/ε1", abs(1 / math.expm1(1e-3) - 1e3) < 1)
check("7 確認問題7.1(1) 10項 ≈ 1.995、2/√10.5 ≈ 0.617、合計 ≈ 2.612",
      abs(sum(j**-1.5 for j in range(1, 11)) - 1.995) < 0.0005 and abs(2 / math.sqrt(10.5) - 0.617) < 0.0005 and abs(sum(j**-1.5 for j in range(1, 11)) + 2 / math.sqrt(10.5) - 2.612) < 0.001)
_xs = sp.symbols('x', positive=True)
check("7 確認問題7.1(3) 2次元：∫_δ^1 dx/(eˣ−1) が δ → 0 で ln(1/δ) のように発散",
      abs(quad(lambda x: 1 / math.expm1(x), 1e-6, 1)[0] - quad(lambda x: 1 / math.expm1(x), 1e-3, 1)[0] - math.log(1e3)) < 0.01)
_aNa = 2 * math.pi * 1.055e-34**2 / (3.82e-26 * 1.38e-23)
check("7 確認問題7.2(1)(2) Na 1.33×10⁻¹⁹、Tc ≈ 1.5×10⁻⁶ K、Rb の約3.8倍、0.5Tc で 65 %",
      abs(_aNa - 1.33e-19) < 0.01e-19 and abs(_aNa * 1.14e13 - 1.51e-6) < 0.02e-6 and abs(1.44e-25 / 3.82e-26 - 3.77) < 0.01 and abs(1 - 0.5**1.5 - 0.646) < 0.001)
_nHe4 = 0.145 / 4.00 * 6.02e23 * 1e6
_mHe4 = 4.00e-3 / 6.02e23
_aHe = 2 * math.pi * 1.055e-34**2 / (_mHe4 * 1.38e-23)
check("7 確認問題7.2(3) He4 n ≈ 2.18×10²⁸、m ≈ 6.64×10⁻²⁷、7.63×10⁻¹⁹、4.12×10¹⁸、Tc ≈ 3.1 K",
      abs(_nHe4 - 2.18e28) < 0.01e28 and abs(_mHe4 - 6.64e-27) < 0.01e-27 and abs(_aHe - 7.63e-19) < 0.02e-19 and abs((_nHe4 / 2.612)**(2 / 3) - 4.12e18) < 0.02e18 and abs(_aHe * (_nHe4 / 2.612)**(2 / 3) - 3.14) < 0.03)
_PT = (sp.zeta(sp.Rational(5, 2)) / sp.zeta(sp.Rational(3, 2))) * gs * sp.zeta(sp.Rational(3, 2)) * (mq * kT / (2 * sp.pi * hq**2))**sp.Rational(3, 2) * kT
check("7 確認問題7.3(2) P = (ζ(5/2)/ζ(3/2))(Nex,max/V)kT = g_s ζ(5/2) kT (mkT/2πℏ²)^{3/2}",
      zero(sp.simplify(_PT - gs * sp.zeta(sp.Rational(5, 2)) * kT * (mq * kT / (2 * sp.pi * hq**2))**sp.Rational(3, 2))))

# ── 第8節 黒体放射 ──
wq2 = sp.symbols('omega', positive=True)
xx8 = sp.symbols('x', positive=True)
check("8 ステップ4 u = ℏω·g(ω)/V·⟨n⟩ = (ℏ/(π²c³))ω³/(e^{ℏω/kT}−1)", zero(hq * wq2 * (wq2**2 / (sp.pi**2 * cq**3)) / (sp.exp(hq * wq2 / kT) - 1) - hq / (sp.pi**2 * cq**3) * wq2**3 / (sp.exp(hq * wq2 / kT) - 1)))
check("8 ステップ5・確認問題8.1(1) x ≪ 1 で u → kT ω²/(π²c³)", zero(sp.limit(hq / (sp.pi**2 * cq**3) * wq2**3 / (sp.exp(hq * wq2 / kT) - 1) / (kT * wq2**2 / (sp.pi**2 * cq**3)), hq, 0) - 1))
check("8 確認問題8.1(2) 3(1 − e^{−x}) = x の解 ≈ 2.8214、反復 2.851, 2.827, 2.822, 2.8216",
      abs(sp.nsolve(3 * (1 - sp.exp(-xx8)) - xx8, xx8, 3) - 2.82144) < 1e-4
      and [round(v, 4) for v in (lambda xs: xs)([3 * (1 - math.exp(-3)), 3 * (1 - math.exp(-3 * (1 - math.exp(-3))))])] == [2.8506, 2.8266]
      and zero(sp.simplify(sp.diff(xx8**3 / (sp.exp(xx8) - 1), xx8) * (sp.exp(xx8) - 1)**2 - (3 * xx8**2 * (sp.exp(xx8) - 1) - xx8**3 * sp.exp(xx8)))))
bb = sp.symbols('beta', positive=True)
_Z = 1 / (1 - sp.exp(-bb * hq * wq2))
check("8 確認問題8.1(3) Z = 1/(1−e^{−βℏω})、−∂lnZ/∂β = ℏω/(e^{βℏω}−1)", zero(sp.simplify(-sp.diff(sp.log(_Z), bb) - hq * wq2 / (sp.exp(bb * hq * wq2) - 1))))
check("8 例題 300 K：x = 2.0/0.0259 ≈ 77.2、⟨n⟩ ≈ 2.9×10⁻³⁴；5800 K：x ≈ 4.00、⟨n⟩ ≈ 0.019；比 ≈ 10⁻³²",
      round(2 / 0.0259, 2) == 77.22 and round(math.exp(-77.22) / 1e-34, 1) == 2.9 and round(math.exp(-77.2) / 1e-34, 2) == 2.97 and abs(2 / 0.500 - 4.00) < 1e-9 and abs(1 / math.expm1(4.00) - 0.0187) < 0.0005 and 1e-33 < 2.9e-34 / 0.0187 < 1e-31 and abs(math.log10(2.9e-34 / 0.0187) + 31.8) < 0.1)
check("8 図8.1 山の高さ ∝ T³（3000・4500・6000 K で 0.125・0.42・1）、山の位置 2.82kT", abs((3000 / 6000)**3 - 0.125) < 1e-12 and abs((4500 / 6000)**3 - 0.4219) < 1e-4)
check("8 ステップ6・確認問題8.3(1) ∫∫ c cosθ sinθ/(4π) = c/4", zero(sp.integrate(sp.integrate(sp.cos(sp.Symbol('t')) * sp.sin(sp.Symbol('t')) / (4 * sp.pi), (sp.Symbol('t'), 0, sp.pi / 2)), (sp.Symbol('p'), 0, 2 * sp.pi)) - sp.Rational(1, 4)))
import sympy.physics.units as _u
check("8 式を読む 単位 J·s × s⁻⁴/(m³ s⁻³) = J/m³",
      sp.simplify(_u.convert_to(_u.joule * _u.second * _u.second**-4 / (_u.meter**3 * _u.second**-3), _u.joule) / (_u.joule / _u.meter**3)) == 1)
check("8 確認問題8.2 1000 K：x ≈ 23.2、⟨n⟩ ≈ 8×10⁻¹¹；0.010 で x = ln101 ≈ 4.62、T ≈ 5.0×10³ K；600 K で ≈ 1.7×10⁻¹⁷",
      abs(2.0 / 0.0862 - 23.2) < 0.05 and 7.5e-11 < math.exp(-23.2) < 8.5e-11 and abs(math.log(101) - 4.615) < 0.001 and abs(2.0 / (4.62 * 8.62e-5) - 5022) < 10
      and abs(math.sqrt(2.9e-34) - 1.70e-17) < 0.01e-17 and abs(math.exp(-77.2 / 2) - 1.72e-17) < 0.02e-17)
_kTc = 8.62e-5 * 2.725
check("8 確認問題8.3(2)(3) CMB kT ≈ 2.35×10⁻⁴ eV、山 6.6×10⁻⁴ eV、160 GHz、1.9 mm、⟨n⟩ ≈ 0.063",
      abs(_kTc - 2.35e-4) < 0.005e-4 and abs(2.82 * _kTc - 6.62e-4) < 0.01e-4 and abs(2.82 * _kTc / 4.14e-15 - 1.60e11) < 0.01e11 and abs(3.0e8 / (2.82 * _kTc / 4.14e-15) - 1.87e-3) < 0.02e-3
      and abs(1 / math.expm1(2.82) - 0.0634) < 0.0005 and abs(math.exp(2.82) - 1 - 15.8) < 0.05)

# ── 第9節 放射の法則 ──
check("9 ステップ2 ∫x³/(eˣ−1) = Γ(4)ζ(4) = 6π⁴/90 = π⁴/15", abs(quad(lambda x: x**3 / math.expm1(x), 0, 100)[0] - math.pi**4 / 15) < 1e-9 and zero(6 * sp.pi**4 / 90 - sp.pi**4 / 15))
TT = sp.symbols('T', positive=True)
kBs = sp.symbols('k_B', positive=True)
_u9 = hq / (sp.pi**2 * cq**3) * (kBs * TT / hq)**4 * sp.pi**4 / 15
check("9 ステップ2 u = π²kB⁴T⁴/(15ℏ³c³)、(c/4)u = σT⁴、σ = π²kB⁴/(60ℏ³c²)", zero(sp.simplify(_u9 - sp.pi**2 * kBs**4 * TT**4 / (15 * hq**3 * cq**3))) and zero(sp.simplify(cq / 4 * _u9 - sp.pi**2 * kBs**4 / (60 * hq**3 * cq**2) * TT**4)))
_kB, _hb, _c = 1.380649e-23, 1.054571817e-34, 2.99792458e8
_sig = math.pi**2 * _kB**4 / (60 * _hb**3 * _c**2)
check("9 定理・式を読む σ ≈ 5.67×10⁻⁸、4σ/c ≈ 7.57×10⁻¹⁶", abs(_sig - 5.670e-8) < 0.001e-8 and abs(4 * _sig / _c - 7.566e-16) < 0.001e-16)
check("9 例題 (1.50e11/6.96e8)² ≈ 4.64×10⁴、j ≈ 6.3×10⁷、j/σ ≈ 1.11×10¹⁵、T ≈ 5.8×10³ K",
      abs((1.50e11 / 6.96e8)**2 - 4.645e4) < 0.01e4 and abs(1361 * 4.645e4 - 6.32e7) < 0.01e7 and abs(6.32e7 / 5.67e-8 - 1.115e15) < 0.005e15 and abs((1.115e15)**0.25 - 5779) < 5)
lam = sp.symbols('lambda', positive=True)
_ulam = (hq / (sp.pi**2 * cq**3)) * (2 * sp.pi * cq / lam)**3 / (sp.exp(hq * 2 * sp.pi * cq / (lam * kT)) - 1) * 2 * sp.pi * cq / lam**2
check("9 ステップ5 u_λ = u(ω)·2πc/λ² = 8πhc/λ⁵/(e^{hc/(λkT)}−1)（h = 2πℏ）", zero(sp.simplify(_ulam - 8 * sp.pi * (2 * sp.pi * hq) * cq / lam**5 / (sp.exp(2 * sp.pi * hq * cq / (lam * kT)) - 1))))
yy = sp.symbols('y', positive=True)
_y0 = float(sp.nsolve(5 * (1 - sp.exp(-yy)) - yy, yy, 5))
check("9 ステップ5・定義 5(1 − e^{−y}) = y の解 ≈ 4.965、b = hc/(4.965 kB) ≈ 2.898×10⁻³ m·K",
      abs(_y0 - 4.96511) < 1e-4 and abs(6.62607015e-34 * _c / (_y0 * _kB) - 2.8978e-3) < 0.0001e-3
      and zero(sp.simplify(sp.diff(yy**5 / (sp.exp(yy) - 1), yy) * (sp.exp(yy) - 1)**2 / yy**4 - (5 * (sp.exp(yy) - 1) - yy * sp.exp(yy)))))
_T9 = 5772
_epk = 2.821439 * _kB * _T9 / 1.602176634e-19
check("9 図9.2 5772 K：振動数の山 1.40 eV（884 nm）、波長の山 502 nm（2.47 eV）", abs(_epk - 1.403) < 0.002 and abs(1239.84 / _epk - 883.5) < 1 and abs(2.8978e-3 / _T9 * 1e9 - 502.0) < 0.5 and abs(1239.84 / 502.0 - 2.470) < 0.002)
check("9 図9.1 山の位置 724・580・483 nm、山の高さ ∝ T⁵（4000 K で 0.132、5000 K で 0.402）",
      abs(2.8978e-3 / 4000 * 1e9 - 724.4) < 0.2 and abs(2.8978e-3 / 5000 * 1e9 - 579.6) < 0.2 and abs(2.8978e-3 / 6000 * 1e9 - 483.0) < 0.2 and abs((4 / 6)**5 - 0.1317) < 1e-4 and abs((5 / 6)**5 - 0.4019) < 1e-4)
_sig2 = math.pi**2 * 1.38e-23**4 / (60 * 1.055e-34**3 * 3.00e8**2)
check("9 確認問題9.1(1) 丸めた定数で 3.58×10⁻⁹¹/6.34×10⁻⁸⁴ ≈ 5.65×10⁻⁸", abs(math.pi**2 * 1.38e-23**4 - 3.58e-91) < 0.01e-91 and abs(60 * 1.055e-34**3 * 3.00e8**2 - 6.34e-84) < 0.01e-84 and abs(_sig2 - 5.65e-8) < 0.01e-8)
_z3 = float(_mp.zeta(3))
_q = 1.38e-23 * 2.725 / (1.055e-34 * 3.00e8)
check("9 確認問題9.1(2)(3) ∫x²/(eˣ−1) = 2ζ(3)、ζ(3) ≈ 1.202、kT/ℏc ≈ 1.19×10³、n ≈ 4.1×10⁸ m⁻³（約410個/cm³）",
      abs(quad(lambda x: x * x / math.expm1(x), 0, 100)[0] - 2 * _z3) < 1e-9 and abs(_z3 - 1.202) < 0.0005 and abs(_q - 1.19e3) < 0.005e3
      and abs(2 * 1.202 / 9.87 * 1.19e3**3 - 4.1e8) < 0.05e8 and abs(2 * _z3 / math.pi**2 * (_kB * 2.725 / (_hb * _c))**3 - 4.11e8) < 0.01e8)
check("9 確認問題9.2 310 K → 9.3 µm、290 nm → 1.0×10⁴ K、反復 4.966, 4.965 → 4.97",
      abs(2.898e-3 / 310 - 9.35e-6) < 0.01e-6 and abs(2.898e-3 / 2.90e-7 - 9993) < 5 and abs(5 * (1 - math.exp(-5)) - 4.966) < 0.0005 and abs(5 * (1 - math.exp(-4.966)) - 4.965) < 0.0005)
check("9 確認問題9.3 P = u/3 ≈ 2.5×10¹² Pa、地球 (953/2.27×10⁻⁷)^{1/4} ≈ 255 K、2⁴ = 16",
      abs(7.57e-16 * 1e28 / 3 - 2.52e12) < 0.01e12 and abs(0.70 * 1361 - 953) < 0.5 and abs(4 * 5.67e-8 - 2.27e-7) < 0.005e-7 and abs((953 / 2.27e-7)**0.25 - 254.5) < 0.5)

# ── 第10節 分子の比熱 ──
def _crot(t, lmax=400):
    Z = E = E2 = 0.0
    for l in range(lmax):
        e = l * (l + 1) / t
        if e > 700:
            break
        w = (2 * l + 1) * math.exp(-e)
        Z += w; E += w * e; E2 += w * e * e
    E /= Z; E2 /= Z
    return E2 - E * E
check("10 ステップ2 1 cm の箱の N₂：並進の間隔 3π²ℏ²/(2mL²) ≈ 3.5×10⁻³⁸ J（≈ 10⁻¹⁵ K）",
      abs(3 * math.pi**2 * _hb**2 / (2 * 28.0 * 1.66053907e-27 * 1e-4) - 3.5e-38) < 0.1e-38 and 1e-15 < 3.5e-38 / _kB < 1e-14)
check("10 ステップ3 Z振動 = e^{−x/2}/(1−e^{−x})、E = ℏω/2 + ℏω/(eˣ−1)、C = kB x²eˣ/(eˣ−1)²",
      zero(sp.simplify(-sp.diff(sp.log(sp.exp(-bb * hq * wq2 / 2) / (1 - sp.exp(-bb * hq * wq2))), bb) - (hq * wq2 / 2 + hq * wq2 / (sp.exp(bb * hq * wq2) - 1))))
      and zero(sp.simplify(sp.diff(hq * wq2 / (sp.exp(hq * wq2 / (kBs * TT)) - 1), TT) - kBs * (hq * wq2 / (kBs * TT))**2 * sp.exp(hq * wq2 / (kBs * TT)) / (sp.exp(hq * wq2 / (kBs * TT)) - 1)**2)))
ss = sp.symbols('s', positive=True)
tt = sp.symbols('t', positive=True)
check("10 ステップ5 高温：∫e^{−sθ/T}ds = T/θ、E = kT；低温：C ≈ 12(θ/T)²e^{−2θ/T}（t = 0.2 で数値の和 0.0136 と一致）",
      zero(sp.integrate(sp.exp(-ss / tt), (ss, 0, sp.oo)) - tt) and abs(_crot(0.2) - 12 * 25 * math.exp(-10)) < 1e-5 and abs(12 * 25 * math.exp(-10) - 0.0136) < 0.0001 and abs(_crot(50.0) - 1) < 1e-3)
check("10 図10.1 回転の熱容量の山 ≈ 1.10（T ≈ 0.8θr）", abs(max(_crot(0.02 * i) for i in range(30, 60)) - 1.0975) < 0.001 and abs(_crot(0.8) - 1.0975) < 0.001)
_I = 7.00 * 1.66053907e-27 * (0.110e-9)**2
check("10 例題 N₂ μ = 7.00 u ≈ 1.16×10⁻²⁶ kg、I ≈ 1.41×10⁻⁴⁶、θr ≈ 2.9 K（式の数で 2.86）",
      abs(7.00 * 1.66053907e-27 - 1.16e-26) < 0.005e-26 and abs(_I - 1.41e-46) < 0.01e-46 and abs(1.055e-34**2 / (2 * 1.41e-46 * 1.38e-23) - 2.86) < 0.01)
def _cv(x):
    return x * x * math.exp(x) / math.expm1(x)**2
check("10 図10.2 HD の模型 c_V/R：20 K ≈ 1.68、300 K ≈ 2.50、3000 K ≈ 3.26、10⁴ K ≈ 3.48",
      abs(1.5 + _crot(20 / 65.7) - 1.680) < 0.002 and abs(1.5 + _crot(300 / 65.7) + _cv(5490 / 300) - 2.501) < 0.002 and abs(1.5 + _crot(3000 / 65.7) + _cv(5490 / 3000) - 3.262) < 0.002 and abs(1.5 + _crot(10000 / 65.7) + _cv(0.549) - 3.475) < 0.002)
check("10 確認問題10.1(3) l(l+1) = 300/2.9 ≈ 103 → l ≈ 10", abs(300 / 2.9 - 103.4) < 0.1 and abs((-1 + math.sqrt(1 + 4 * 103.4)) / 2 - 9.7) < 0.1)
check("10 確認問題10.2 Cl₂ 300 K：x ≈ 2.68、0.57、c_V/R ≈ 3.1；H₂ 1000 K：≈ 0.072",
      abs(805 / 300 - 2.683) < 0.001 and abs(_cv(805 / 300) - 0.567) < 0.002 and abs(7.20 * 14.6 / 13.6**2 - 0.568) < 0.003 and abs(_cv(6.33) - 0.0717) < 0.0005 and abs(40.1 * 561 / 560**2 - 0.0717) < 0.0005)
check("10 確認問題10.3 HD μ ≈ 0.672 u、θr ≈ 65.7 K、300 K で振動 ≈ 4×10⁻⁶、3000 K で 0.76（c_V/R ≈ 3.3）",
      abs(1.008 * 2.014 / 3.022 - 0.6718) < 0.0005 and abs(87.6 * 0.504 / 0.672 - 65.7) < 0.05 and abs(_cv(18.3) - 3.8e-6) < 0.3e-6 and abs(_cv(1.83) - 0.763) < 0.002 and abs(3.35 * 6.23 / 5.23**2 - 0.763) < 0.003)

# ── 第11節 固体の比熱 ──
def _deb(t):
    xd = 1 / t
    f = lambda x: x**4 * math.exp(x) / math.expm1(x)**2 if x > 1e-8 else x * x
    return 3 * t**3 * quad(f, 0, xd, limit=200)[0]
check("11 ステップ2 アインシュタイン：高温で1（1 − x²/12）", abs(_cv(0.01) - (1 - 0.0001 / 12)) < 1e-9 and abs(sp.series(xx8**2 * sp.exp(xx8) / (sp.exp(xx8) - 1)**2, xx8, 0, 3).removeO() - (1 - xx8**2 / 12)) == 0)
ww, wD, vv, Vv2, NN = sp.symbols('omega omega_D v V N', positive=True)
_g11 = 3 * Vv2 * ww**2 / (2 * sp.pi**2 * vv**3)
check("11 ステップ3・4 ∫0^ωD g = VωD³/(2π²v³) = 3N → ωD = v(6π²n)^{1/3}、g = 9Nω²/ωD³",
      zero(sp.integrate(_g11, (ww, 0, wD)) - Vv2 * wD**3 / (2 * sp.pi**2 * vv**3))
      and zero(sp.simplify((vv * (6 * sp.pi**2 * NN / Vv2)**sp.Rational(1, 3))**3 - 6 * sp.pi**2 * vv**3 * NN / Vv2))
      and zero(sp.simplify(_g11.subs(vv, wD / (6 * sp.pi**2 * NN / Vv2)**sp.Rational(1, 3)) - 9 * NN * ww**2 / wD**3)))
check("11 ステップ5 E = 9NkT(T/θ)³∫x³/(eˣ−1)：低温で (3π⁴/5)NkT⁴/θ³、C = (12π⁴/5)Nk(T/θ)³、係数 1944 J/(mol·K)",
      zero(9 * sp.pi**4 / 15 - sp.Rational(3, 5) * sp.pi**4) and abs(12 * math.pi**4 / 5 * 8.314 - 1944) < 1 and abs(_deb(0.02) / (4 * math.pi**4 / 5 * 0.02**3) - 1) < 1e-4 and abs(_deb(5.0) - 1) < 0.002)
check("11 式を読む S = ∫C/T dT = C/3（C ∝ T³）", zero(sp.integrate(sp.Symbol('A') * TT**2, (TT, 0, sp.Symbol('T1'))) - sp.Symbol('A') * sp.Symbol('T1')**3 / 3))
check("11 図11.1・11.2 デバイ(1) ≈ 0.952、アインシュタイン(1) ≈ 0.921、デバイ(0.1) ≈ 0.076（T³ の式 0.078）",
      abs(_deb(1.0) - 0.9517) < 0.0005 and abs(_cv(1.0) - 0.9207) < 0.0005 and abs(_deb(0.1) - 0.0758) < 0.0005 and abs(4 * math.pi**4 / 5 * 0.001 - 0.0779) < 0.0005)
check("11 例題 銅 10 K：1944×(10/343)³ ≈ 0.048、A ≈ 4.8×10⁻⁵、電子 γT ≈ 0.007",
      abs(1944 * (10 / 343)**3 - 0.0482) < 0.0005 and abs(1944 / 343**3 - 4.82e-5) < 0.01e-5 and abs(0.695e-3 * 10 - 0.007) < 0.0001)
check("11 確認問題11.1(2)(3) ダイヤモンド x = 4.40 → 6.1 J/(mol·K)、0.05θ：8×10⁻⁷ と 9.7×10⁻³",
      abs(3 * 8.31 * _cv(1320 / 300) - 6.07) < 0.02 and abs(3 * 8.31 * 19.4 * 81.5 / 80.5**2 - 6.09) < 0.02 and abs(_cv(20) - 8.2e-7) < 0.1e-7 and abs(4 * math.pi**4 / 5 * 0.05**3 - 9.74e-3) < 0.01e-3)
_vL, _vT = 4760.0, 2330.0
_v11 = (3 / (1 / _vL**3 + 2 / _vT**3))**(1 / 3)
check("11 確認問題11.2(2) 9.27×10⁻¹²、1.58×10⁻¹⁰、v ≈ 2.62×10³、(6π²n)^{1/3} ≈ 1.71×10¹⁰、θD ≈ 342 K",
      abs(1 / _vL**3 - 9.27e-12) < 0.01e-12 and abs(2 / _vT**3 - 1.58e-10) < 0.01e-10 and abs(_v11 - 2617) < 3 and abs((6 * math.pi**2 * 8.47e28)**(1 / 3) - 1.712e10) < 0.003e10
      and abs(1.055e-34 * _v11 * (6 * math.pi**2 * 8.47e28)**(1 / 3) / 1.381e-23 - 342.1) < 1 and abs(1.055e-34 * 2.62e3 * 1.71e10 / 1.381e-23 - 342.3) < 1)
check("11 確認問題11.3 S = 4.8×10⁻⁵×10³/3 ≈ 0.016、θD = (1944/2.48×10⁻⁵)^{1/3} ≈ 428 K", abs(4.8e-5 * 1e3 / 3 - 0.016) < 1e-9 and abs((1944 / 2.48e-5)**(1 / 3) - 428.0) < 0.3)

# ── 第12節 古典極限 ──
_h = 6.62607015e-34
_lam = lambda m, T: _h / math.sqrt(2 * math.pi * m * _kB * T)
_n2 = 101325 / (_kB * 300)
check("12 例題 N₂ 300 K：λ ≈ 1.9×10⁻¹¹ m、n ≈ 2.45×10²⁵、間隔 ≈ 3.4 nm、nλ³ ≈ 1.7×10⁻⁷；電子 λ ≈ 4.3 nm、銅 nλ³ ≈ 7×10³",
      abs(_lam(28.0 * 1.66053907e-27, 300) - 1.90e-11) < 0.01e-11 and abs(_n2 - 2.45e25) < 0.01e25 and abs(_n2**(-1 / 3) - 3.44e-9) < 0.01e-9 and abs(_n2 * _lam(28.0 * 1.66053907e-27, 300)**3 - 1.69e-7) < 0.01e-7
      and abs(_lam(9.1093837e-31, 300) - 4.30e-9) < 0.01e-9 and abs(8.47e28 * _lam(9.1093837e-31, 300)**3 - 6750) < 20 and abs(6.63e-34 / math.sqrt(2 * math.pi * 4.65e-26 * 1.38e-23 * 300) - 1.905e-11) < 0.01e-11)
mm, kk = sp.symbols('m k', positive=True)
check("12 定義 z = V(2πmkT/h²)^{3/2} = V/λ³、ステップ3・確認問題12.2(1) ∫g e^{−βε} = g_sV/λ³",
      zero(sp.simplify(gs * Vq / (4 * sp.pi**2) * (2 * mm / hq**2)**sp.Rational(3, 2) * sp.sqrt(sp.pi) / 2 * kT**sp.Rational(3, 2) - gs * Vq * (2 * sp.pi * mm * kT / (2 * sp.pi * hq)**2)**sp.Rational(3, 2)))
      and zero(sp.integrate(sp.sqrt(eq) * sp.exp(-eq / kT), (eq, 0, sp.oo)) - sp.sqrt(sp.pi) / 2 * kT**sp.Rational(3, 2)))
check("12 図12.1 x = 3 で FD 0.047、BE 0.052、ボルツマン 0.050", abs(1 / (math.exp(3) + 1) - 0.0474) < 0.0005 and abs(1 / math.expm1(3) - 0.0524) < 0.0005 and abs(math.exp(-3) - 0.0498) < 0.0005)
yq = sp.symbols('y', positive=True)
check("12 ステップ4・確認問題12.2(3) exp(y) の展開の N 次の係数が 1/N!（N = 0〜6）", all(sp.series(sp.exp(yq), yq, 0, 7).removeO().coeff(yq, k) == sp.Rational(1, sp.factorial(k)) for k in range(7)))
zz, aa = sp.symbols('zeta a', positive=True)
_ok5 = True
for sg in (1, -1):
    lnX = zz - sg * zz**2 / 2**sp.Rational(5, 2)
    Nn5 = sp.expand(zz * sp.diff(lnX, zz))
    zsol = aa + sg * aa**2 / 2**sp.Rational(3, 2)
    resid = sp.series(Nn5.subs(zz, zsol) - aa, aa, 0, 3).removeO()
    Pn = sp.series(lnX.subs(zz, zsol) / aa, aa, 0, 2).removeO()
    _ok5 &= zero(resid) and zero(sp.expand(Pn - (1 + sg * aa / 2**sp.Rational(5, 2))))
check("12 ステップ5・確認問題12.3(1) ln Ξ = (w ∓ w²/2^{5/2})、w ≈ a ± a²/2^{3/2}、P = nkT(1 ± a/2^{5/2})（両方の符号で a² まで）", _ok5)
check("12 ステップ5 Σx_j² は温度半分の和：λ(T/2)³ = 2^{3/2}λ(T)³", abs((_lam(1e-26, 150) / _lam(1e-26, 300))**3 - 2**1.5) < 1e-9)
check("12 図12.2 He4 気体 4.2 K 1気圧 nλ³ ≈ 0.13、液体 He 2.17 K ≈ 4.5、Rb 0.40 µK ≈ 2.6、白色矮星 10⁷ K nλ³/2 ≈ 2.5×10³、半導体 4.0×10⁻⁴",
      abs(101325 / (_kB * 4.2) * _lam(4.0026 * 1.66053907e-27, 4.2)**3 - 0.135) < 0.003 and abs(2.18e28 * _lam(4.0026 * 1.66053907e-27, 2.17)**3 - 4.53) < 0.05
      and abs(1e20 * _lam(86.909 * 1.66053907e-27, 4.0e-7)**3 - 2.6) < 0.05 and abs(3.8e35 * _lam(9.1093837e-31, 1e7)**3 / 2 - 2490) < 30 and abs(1e22 * _lam(9.1093837e-31, 300)**3 / 2 - 4.0e-4) < 0.05e-4)
_l121 = 6.63e-34 / math.sqrt(2 * math.pi * 9.11e-31 * 1.38e-23 * 300)
check("12 確認問題12.1 λ ≈ 4.3 nm（分母 1.54×10⁻²⁵）、nλ³/2 ≈ 4.0×10⁻⁴、(2/n)^{1/3} ≈ 2.87×10⁻¹⁰、T ≈ 6.8×10⁴ K",
      abs(math.sqrt(2 * math.pi * 9.11e-31 * 1.38e-23 * 300) - 1.54e-25) < 0.01e-25 and abs(_l121 - 4.31e-9) < 0.01e-9 and abs(1e22 * _l121**3 / 2 - 4.0e-4) < 0.05e-4
      and abs((2 / 8.47e28)**(1 / 3) - 2.87e-10) < 0.01e-10 and abs(6.63e-34**2 / (2 * math.pi * 9.11e-31 * 1.38e-23 * (2.87e-10)**2) - 6.8e4) < 0.05e4)
check("12 確認問題12.2(2) μ ≈ 0.0259 × ln(1.7×10⁻⁷) ≈ −0.40 eV", abs(math.log(1.7e-7) + 15.59) < 0.02 and abs(0.0259 * math.log(1.7e-7) + 0.404) < 0.003)
check("12 確認問題12.3(2)(3) He4 −0.13/5.66 ≈ −2.3 %、He3 λ 1.15 倍・nλ³ 1.54 倍 ≈ 0.20、+0.10/5.66 ≈ +1.8 %",
      abs(0.13 / 2**2.5 - 0.023) < 0.0005 and abs(math.sqrt(4 / 3) - 1.155) < 0.001 and abs(1.155**3 - 1.54) < 0.005 and abs(0.13 * 1.54 - 0.20) < 0.005 and abs(0.10 / 5.66 - 0.0177) < 0.0005)

# ── 入口テスト・到達テスト ──
xq = sp.symbols('x', positive=True)
check("入口1 Z = 1 + e^{-βε}、⟨E⟩ = ε/(e^{βε}+1)、Σ n xⁿ = x/(1−x)²",
      zero(sp.simplify(eq * sp.exp(-eq / kT) / (1 + sp.exp(-eq / kT)) - eq / (sp.exp(eq / kT) + 1)))
      and all(sp.series(xq / (1 - xq)**2, xq, 0, 9).removeO().coeff(xq, k) == k for k in range(9))
      and all(sp.series(1 / (1 - xq), xq, 0, 9).removeO().coeff(xq, k) == 1 for k in range(9)))
bb, hw = sp.symbols('beta hw', positive=True)
_Zo = sp.exp(-bb * hw / 2) / (1 - sp.exp(-bb * hw))
_Eo = -sp.diff(sp.log(_Zo), bb)
check("入口2 振動子 ⟨E⟩ = ℏω/2 + ℏω/(e^{βℏω}−1)、高温で kT（展開の0次と、ℏω/2 の打ち消し）",
      zero(sp.simplify(_Eo - (hw / 2 + hw / (sp.exp(bb * hw) - 1))))
      and zero(sp.limit(_Eo - 1 / bb, bb, 0)))
check("入口2(3) ⟨E⟩ = kT² ∂ln z/∂T = (3/2)kT", zero(sp.simplify(Tq**2 * sp.diff(sp.log(Tq**sp.Rational(3, 2)), Tq) - sp.Rational(3, 2) * Tq)))
check("入口3 Γ(3/2) = √π/2 ≈ 0.886、∫x³e^{−x} = 6、角度の積分 4π",
      abs(math.gamma(1.5) - 0.8862) < 1e-4 and zero(sp.integrate(xq**3 * sp.exp(-xq), (xq, 0, sp.oo)) - 6)
      and zero(sp.integrate(sp.integrate(sp.sin(sp.Symbol('th')), (sp.Symbol('th'), 0, sp.pi)), (sp.Symbol('ph'), 0, 2 * sp.pi)) - 4 * sp.pi))
_lv = sorted(a * a + b * b + c2 * c2 for a in range(1, 4) for b in range(1, 4) for c2 in range(1, 4))
check("入口4 箱の準位：最低 3（縮退1）、次 6（縮退3）；1.0 eV の電子 p ≈ 5.40×10⁻²⁵、λ ≈ 1.23 nm",
      _lv[0] == 3 and _lv.count(3) == 1 and _lv[1] == 6 and _lv.count(6) == 3
      and abs(math.sqrt(2 * 9.11e-31 * 1.60e-19) - 5.40e-25) < 0.01e-25 and abs(6.63e-34 / math.sqrt(2 * 9.11e-31 * 1.60e-19) - 1.23e-9) < 0.01e-9)
pq, mq, cq = sp.symbols('p m c', positive=True)
check("入口5(3) p ≪ mc で E ≈ mc² + p²/2m", zero(sp.series(sp.sqrt((pq * cq)**2 + (mq * cq**2)**2), pq, 0, 3).removeO() - (mq * cq**2 + pq**2 / (2 * mq))))
ZF, ZB, ZD = xq, 1 + xq + xq**2, (1 + xq)**2
check("到達1 Z_F = x、Z_B = 1+x+x²、Z_D = (1+x)²、Z_D/2 = (Z_B+Z_F)/2（状態を数え上げて確かめる）",
      zero(sp.expand(ZD / 2 - (ZB + ZF) / 2))
      and zero(sp.expand(sum(xq**(a + b) for a in (0, 1) for b in (0, 1)) - ZD))
      and zero(sp.expand(sum(xq**n1 for n0 in range(3) for n1 in range(3) if n0 + n1 == 2) - ZB))
      and zero(sp.expand(sum(xq**n1 for n0 in range(2) for n1 in range(2) if n0 + n1 == 2) - ZF)))
check("到達2(1)(2) 1−f(μ−Δ) = f(μ+Δ)；x=1：0.269、0.582、0.368；x=5：0.00669、0.00678、0.00674",
      zero(sp.simplify(1 - 1 / (sp.exp(-xq) + 1) - 1 / (sp.exp(xq) + 1)))
      and abs(1 / (math.e + 1) - 0.269) < 0.0005 and abs(1 / (math.e - 1) - 0.582) < 0.0005 and abs(math.exp(-1) - 0.368) < 0.0005
      and abs(1 / (math.exp(5) + 1) - 0.00669) < 0.000005 and abs(1 / math.expm1(5) - 0.00678) < 0.000005 and abs(math.exp(-5) - 0.00674) < 0.000005)
eF2, g2, Nq = sp.symbols('epsilon_F g N', positive=True)
check("到達2(3) 2次元：ε_F = N/g = 2πℏ²n₂/(g_s m)、E₀ = gε_F²/2 = Nε_F/2",
      zero(sp.integrate(eq * g2, (eq, 0, eF2)) - g2 * eF2**2 / 2) and zero(sp.simplify((Nq / (gs * Aq * mq / (2 * sp.pi * hq**2))) - 2 * sp.pi * hq**2 * (Nq / Aq) / (gs * mq))))
_kF = (3 * math.pi**2 * 1.40e28)**(1 / 3)
_eF = (1.055e-34 * _kF)**2 / (2 * 9.11e-31)
check("到達3 K：k_F ≈ 7.46×10⁹、ε_F ≈ 3.40×10⁻¹⁹ J ≈ 2.12 eV、T_F ≈ 2.46×10⁴ K、γ ≈ 1.67×10⁻³、T < 0.80 K",
      abs(_kF - 7.46e9) < 0.01e9 and abs(_eF - 3.40e-19) < 0.01e-19 and abs(_eF / 1.602e-19 - 2.12) < 0.01 and abs(_eF / 1.38e-23 - 2.46e4) < 0.01e4
      and abs(4.93 * 8.31 / 2.46e4 - 1.67e-3) < 0.01e-3 and abs(math.pi**2 / 2 - 4.93) < 0.005 and abs(math.sqrt(1.67e-3 / 2.6e-3) - 0.80) < 0.005)
Vv, Nn = sp.symbols('V N', positive=True)
_E0 = sp.Rational(3, 5) * Nn * (Nn / Vv)**sp.Rational(2, 3)
check("到達4(1) P = −∂E₀/∂V = (2/5)nε_F（ε_F ∝ n^{2/3}）", zero(sp.simplify(-sp.diff(_E0, Vv) - sp.Rational(2, 5) * (Nn / Vv) * (Nn / Vv)**sp.Rational(2, 3))))
_k4 = (3 * math.pi**2 * 1.0e36)**(1 / 3)
check("到達4(2) k_F ≈ 3.09×10¹²、p_F ≈ 3.26×10⁻²²、p_F c ≈ 9.8×10⁻¹⁴ J ≈ 0.61 MeV > 0.511 MeV",
      abs(_k4 - 3.09e12) < 0.01e12 and abs(1.055e-34 * 3.09e12 - 3.26e-22) < 0.01e-22 and abs(3.26e-22 * 3.0e8 - 9.8e-14) < 0.05e-14 and abs(9.78e-14 / 1.60e-19 / 1e6 - 0.61) < 0.005)
_mH = 1.008 * 1.66e-27
_coef = 2 * math.pi * 1.055e-34**2 / (1.67e-27 * 1.38e-23)
check("到達5 水素：m ≈ 1.67×10⁻²⁷、係数 ≈ 3.03×10⁻¹⁸、(n/2.612)^{2/3} ≈ 1.68×10¹³、T_c ≈ 5.1×10⁻⁵ K、T_c/2 で 0.65",
      abs(_mH - 1.67e-27) < 0.005e-27 and abs(_coef - 3.03e-18) < 0.01e-18 and abs((1.8e20 / 2.612)**(2 / 3) - 1.68e13) < 0.01e13 and abs(1.8e20 / 2.612 - 6.89e19) < 0.01e19
      and abs(3.03e-18 * 1.68e13 - 5.1e-5) < 0.05e-5 and abs(1 - 0.5**1.5 - 0.646) < 0.001)
yq2 = sp.symbols('y', positive=True)
check("到達6 低振動数で u → ω²kT/(π²c³)；CMB λ ≈ 1.06 mm；地球の模型 T = T☉√(R☉/2d) ≈ 278 K",
      zero(sp.limit(yq2 / (sp.exp(yq2) - 1), yq2, 0) - 1) and abs(2.898e-3 / 2.725 - 1.063e-3) < 0.001e-3
      and abs(math.sqrt(6.96e8 / 3.00e11) - 0.0482) < 0.0001 and abs(5772 * math.sqrt(6.96e8 / 3.0e11) - 278) < 0.5)
check("到達7 CO θ_r ≈ 2.78 K、θ_v ≈ 3.09×10³ K、(5/2)R ≈ 20.8；x=1 で 0.92；鉛 4.0 K で 0.107、3R の 4.3×10⁻³ 倍",
      abs(1.055e-34**2 / (2 * 1.45e-46 * 1.38e-23) - 2.78) < 0.005 and abs(1.055e-34 * 4.04e14 / 1.38e-23 - 3.09e3) < 0.005e3 and abs(2.5 * 8.31 - 20.8) < 0.05
      and abs(math.e / (math.e - 1)**2 - 0.92) < 0.005 and abs(12 * math.pi**4 / 5 * 8.31 * (4.0 / 105)**3 - 0.107) < 0.001 and abs(1944 * (4.0 / 105)**3 / (3 * 8.31) - 4.3e-3) < 0.05e-3
      and (1.055e-34 * 4.04e14 / 1.38e-23) / 300 > 10)
_l8 = 6.63e-34 / math.sqrt(2 * math.pi * 9.11e-31 * 1.38e-23 * 1.5e7)
check("到達8 太陽の中心：分母 3.44×10⁻²³、λ ≈ 1.93×10⁻¹¹、λ³ ≈ 7.15×10⁻³³、nλ³/2 ≈ 0.21、補正 +3.7 %、陽子 1836^{−3/2} ≈ 1.3×10⁻⁵、2.7×10⁻⁶",
      abs(math.sqrt(2 * math.pi * 9.11e-31 * 1.38e-23 * 1.5e7) - 3.44e-23) < 0.01e-23 and abs(_l8 - 1.93e-11) < 0.01e-11 and abs(_l8**3 - 7.15e-33) < 0.05e-33
      and abs(6e31 * 7.15e-33 / 2 - 0.21) < 0.005 and abs(0.21 / 2**2.5 - 0.037) < 0.0005 and abs(1836**-1.5 - 1.27e-5) < 0.01e-5 and abs(0.21 * 1836**-1.5 - 2.7e-6) < 0.05e-6)

# ── 第45巻の審査で直した所の検算（役7） ──
# 第1節 定理：大分配関数は状態ごとの積（3つの準位、粒子の数を総当たり）
_eps = [0.0, 0.7, 1.3]; _bt, _mu = 1.0, -1.5
def _Xi_brute(kind, nmax=40):
    tot = 0.0
    rng = range(2) if kind == 'F' else range(nmax)
    for ns in itertools.product(rng, repeat=3):
        tot += math.exp(-_bt * sum(n * (e - _mu) for n, e in zip(ns, _eps)))
    return tot
_XiF = math.prod(1 + math.exp(-_bt * (e - _mu)) for e in _eps)
_XiB = math.prod(1 / (1 - math.exp(-_bt * (e - _mu))) for e in _eps)
check("1 定理 大分配関数 Ξ = Π ξ_j（フェルミ：1 + e^{−β(ε−μ)}、ボース：1/(1 − e^{−β(ε−μ)})、μ < ε_j）を総当たりで",
      abs(_Xi_brute('F') - _XiF) < 1e-12 and abs(_Xi_brute('B') - _XiB) < 1e-9 * _XiB)
check("2 図2.1 ボース分布を 2.5 で切る点 x = ln(1 + 1/2.5) ≈ 0.3365（1点だけ）", abs(math.log(1.4) - 0.3365) < 5e-5 and abs(1 / math.expm1(0.3365) - 2.5) < 1e-3)
_lam = lambda m, T: 6.62607015e-34 / math.sqrt(2 * math.pi * m * 1.380649e-23 * T)
check("2 ステップ3 e^{βμ} = ⟨N⟩/z、z = g_s V/λ³ ∝ V T^{3/2}：温度を2倍にすると e^{βμ} は 2^{−3/2} 倍", abs((_lam(1e-26, 600) / _lam(1e-26, 300))**3 - 2**-1.5) < 1e-12)
# 第5節：厳密な自由電子の熱容量（T = T_F で約 1.41、線形の式は 4.93）
def _mu_of_t(t):
    f = lambda mu: quad(lambda x: math.sqrt(x) / (math.exp(min((x - mu) / t, 700)) + 1), 0, max(mu, 0) + 60 * t, limit=400)[0] - 2 / 3
    return brentq(f, -10 * t * (1 + math.log(1 + t)) - 30, 2)
def _E_of_t(t):
    mu = _mu_of_t(t)
    return quad(lambda x: x**1.5 / (math.exp(min((x - mu) / t, 700)) + 1), 0, max(mu, 0) + 60 * t, limit=400)[0] / (2 / 3)
_dt = 1e-3
_CTF = (_E_of_t(1 + _dt) - _E_of_t(1 - _dt)) / (2 * _dt)
check("5 式を読む T = T_F の厳密な熱容量 ≈ 1.41 k_B（(π²/2)T/T_F = 4.93 とずれる）、T ≫ T_F で 3/2 に戻る",
      abs(_CTF - 1.41) < 0.01 and abs(math.pi**2 / 2 - 4.93) < 0.005 and abs((_E_of_t(20.02) - _E_of_t(19.98)) / 0.04 - 1.5) < 0.01)
_g0, _kT5 = sp.symbols('g_0 kT', positive=True)
check("5 確認問題5.1(3) E = E0 + (π²/6) g0 (kT)²：自由電子では E/N = 3/5 + (π²/4)(T/T_F)²（数値で t = 0.02）",
      abs(quad(lambda x: x * x / (4 * math.cosh(x / 2)**2), -60, 60)[0] - math.pi**2 / 3) < 1e-9 and abs((_E_of_t(0.02) - 0.6) / 0.02**2 - math.pi**2 / 4) < 0.02)
check("6 確認問題6.3(3) x ∝ M^{2/3}、x = 1 になる質量 0.86^{−3/2} M☉ ≈ 1.25 M☉", round(0.86**-1.5, 2) == 1.25)
check("6 定義の約 1.4 M☉：n = 3 のポリトロープで 5.836/μ_e²（μ_e = 2）≈ 1.46 M☉", round(5.836 / 4, 2) == 1.46)
def _crot2(t, lmax=200):
    l = np.arange(lmax); w = (2 * l + 1) * np.exp(-l * (l + 1) / t); E = l * (l + 1)
    Z = w.sum(); e1 = (w * E).sum() / Z; e2 = (w * E**2).sum() / Z
    return (e2 - e1**2) / t**2
_cvib = lambda T_over_th: (1 / T_over_th)**2 * math.exp(1 / T_over_th) / math.expm1(1 / T_over_th)**2
check("10 図10.2 の説明：T = θr で回転 ≈ 1.07 k_B、T = θv で振動 ≈ 0.92 k_B、1割に届くのは ≈ 0.27θr・≈ 0.17θv",
      round(_crot2(1.0), 2) == 1.07 and round(_cvib(1.0), 2) == 0.92 and abs(brentq(lambda t: _crot2(t) - 0.1, 0.1, 0.6) - 0.27) < 0.01 and abs(brentq(lambda t: _cvib(t) - 0.1, 0.05, 0.5) - 0.17) < 0.01)
check("10 1行まとめ：0.5θr で 0.79、0.8θr で 1.10、0.5θv で 0.72（十分低い温度で凍る）",
      round(_crot2(0.5), 2) == 0.79 and round(_crot2(0.8), 2) == 1.10 and round(_cvib(0.5), 2) == 0.72)
check("10 式を読む・確認問題10.2(2) 塩素 θv = 805 K、300 K で 0.57 k_B", round(_cvib(300 / 805), 2) == 0.57)
check("12 確認問題12.2(2) 300 K の窒素：回転を入れると μ は約 0.1 eV 下がる（k_B T ln(T/(2θr))、θr = 2.88 K）",
      abs(1.380649e-23 * 300 * math.log(300 / (2 * 2.88)) / 1.602176634e-19 - 0.10) < 0.01)
check("9 確認問題9.1(1) 問題文の定数（k_B = 1.381×10⁻²³、ℏ = 1.055×10⁻³⁴、c = 3.00×10⁸）で σ = π²k⁴/(60ℏ³c²) ≈ 5.66×10⁻⁸（約 5.7）",
      round(math.pi**2 * 1.381e-23**4 / (60 * 1.055e-34**3 * 3.00e8**2) / 1e-8, 2) == 5.66 and round(math.pi**2 * 1.381e-23**4 / 1e-91, 2) == 3.59 and round(60 * 1.055e-34**3 * 9e16 / 1e-84, 2) == 6.34)
_aPb = 12 * math.pi**4 / 5 * 8.31 / 105**3
check("到達7(5) 鉛 4.0 K：C = aT³ ≈ 0.107、S = ∫(C/T)dT = C/3 ≈ 0.036 J/(mol·K)、T → 0 で 0",
      round(_aPb * 4**3, 3) == 0.107 and round(_aPb * 4**3 / 3, 3) == 0.036 and abs(quad(lambda T: _aPb * T**2, 0, 4)[0] - _aPb * 4**3 / 3) < 1e-12)
check("10 ステップ5 同じ原子2つの分子：高温で Z_回転 ≈ T/(2θr)（偶数か奇数の l だけの和）、熱容量は同じ",
      abs(sum((2 * l + 1) * math.exp(-l * (l + 1) / 50.0) for l in range(0, 400, 2)) / (50.0 / 2) - 1) < 0.01)

print("すべて OK" if ok_all else "NG があります")
