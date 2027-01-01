#!/usr/bin/env python3
"""第41巻「量子力学Ⅳ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v41/checks/check_v41.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import itertools
import math
from collections import Counter
from math import exp, log, sqrt, pi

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


def numzero(expr, subs_list, tol=1e-10):
    """記号の簡約がうまくいかない式を、いくつかの点の数値で0と確かめる"""
    return all(abs(complex(sp.N(expr.subs(sb)))) < tol for sb in subs_list)


HB = 1.055e-34
ME = 9.11e-31
EV = 1.602e-19
HC_EVNM = 1240.0

# ===== 第1節 3次元の箱 =====
x, y, z = sp.symbols('x y z', real=True)
a, b, c, m, hb = sp.symbols('a b c m hbar', positive=True)
nx, ny, nz = sp.symbols('n_x n_y n_z', positive=True, integer=True)
phi = sp.sqrt(8 / (a * b * c)) * sp.sin(nx * sp.pi * x / a) * sp.sin(ny * sp.pi * y / b) * sp.sin(nz * sp.pi * z / c)
Ebox = sp.pi**2 * hb**2 / (2 * m) * (nx**2 / a**2 + ny**2 / b**2 + nz**2 / c**2)
lap = sp.diff(phi, x, 2) + sp.diff(phi, y, 2) + sp.diff(phi, z, 2)
check("1 定理 φ が −ℏ²/(2m)∇²φ = Eφ を満たす", zero(-hb**2 / (2 * m) * lap - Ebox * phi))
nrm = sp.integrate(sp.integrate(sp.integrate((phi**2).subs({nx: 2, ny: 1, nz: 3}), (x, 0, a)), (y, 0, b)), (z, 0, c))
check("1 ステップ4 規格化（例 (2,1,3)）", zero(nrm - 1))
ov = sp.integrate((phi.subs({nx: 2, ny: 1, nz: 1}) * phi.subs({nx: 1, ny: 2, nz: 1})), (x, 0, a), (y, 0, b), (z, 0, c))
check("1 ステップ4 直交（(2,1,1) と (1,2,1)）", zero(ov))
cube = Counter(p * p + q * q + r * r for p, q, r in itertools.product(range(1, 9), repeat=3))
check("1 ステップ5 立方体 3(1)、6(3)、9(3)", cube[3] == 1 and cube[6] == 3 and cube[9] == 3)
check("1 ステップ7 27ε は4重", cube[27] == 4)
lev11 = sorted((p * p + q * q + r * r / 1.21, (p, q, r)) for p, q, r in itertools.product(range(1, 6), repeat=3))
vals11 = [round(e, 3) for e, _ in lev11[:7]]
check("1 図1.1 c = 1.1L：2.826、5.306、5.826×2、8.306×2、8.826", vals11 == [2.826, 5.306, 5.826, 5.826, 8.306, 8.306, 8.826])
eps = pi**2 * HB**2 / (2 * ME * (1.0e-9)**2)
check("1 例題 ε ≈ 6.03e-20 J ≈ 0.376 eV", rel(eps, 6.03e-20, 0.003) and rel(eps / EV, 0.376, 0.003))
check("1 例題 3ε ≈ 1.13 eV、6ε ≈ 2.26 eV、λ ≈ 1.10 μm", rel(3 * eps / EV, 1.13, 0.004) and rel(6 * eps / EV, 2.26, 0.004) and rel(HC_EVNM / (3 * eps / EV), 1100, 0.005))
check("1 例題 c = 1.1 nm：1.06 eV、2.00 eV、2.19 eV", rel((2 + 1 / 1.21) * eps / EV, 1.06, 0.005) and rel((2 + 4 / 1.21) * eps / EV, 2.00, 0.005) and rel((5 + 1 / 1.21) * eps / EV, 2.19, 0.005))
NE = lambda E: sum(1 for p, q, r in itertools.product(range(1, 12), repeat=3) if p * p + q * q + r * r <= E)
R60 = sqrt(60)
check("1 図1.2 N(60ε) = 178、見積もり 243 と 173", NE(60) == 178 and round(pi / 6 * R60**3) == 243 and round(pi / 6 * R60**3 - 3 * pi / 8 * R60**2) == 173)
E_, p_, L_ = sp.symbols('E p L', positive=True)
lhs = sp.pi / 6 * (2 * m * E_ * L_**2 / (sp.pi**2 * hb**2))**sp.Rational(3, 2)
rhs = L_**3 * 4 * sp.pi * (2 * m * E_)**sp.Rational(3, 2) / 3 / (2 * sp.pi * hb)**3
check("1 式を読む (π/6)(E/ε)^{3/2} = L³(4πp³/3)/h³", zero(lhs - rhs))
# 確認問題1.1
lv = sorted((p * p + q * q + r * r / 4, (p, q, r)) for p, q, r in itertools.product(range(1, 7), repeat=3))
e4 = [e for e, _ in lv[:5]]
check("1 確認問題1.1(1) 2.25、3、4.25、5.25×2", e4 == [2.25, 3, 4.25, 5.25, 5.25] and lv[5][0] == 6)
six = sorted(t for e, t in lv if e == 6)
check("1 確認問題1.1(2) 6ε は (1,1,4)、(1,2,2)、(2,1,2) の3重", six == [(1, 1, 4), (1, 2, 2), (2, 1, 2)])
Lz = sp.symbols('L_z', positive=True)
P11 = sp.integrate((1 / Lz) * sp.sin(sp.pi * z / (2 * Lz))**2, (z, 0, Lz / 2))
check("1 確認問題1.1(3) P = 1/4 − 1/(2π) ≈ 0.091", zero(P11 - (sp.Rational(1, 4) - 1 / (2 * sp.pi))) and abs(float(P11) - 0.0908) < 0.0005)
# 確認問題1.2
check("1 確認問題1.2(1) 11ε(3)、12ε(1)、14ε(6)", cube[11] == 3 and cube[12] == 1 and cube[14] == 6)
check("1 確認問題1.2(3) N(15ε) = 17、見積もり 30.4 と 12.7", NE(15) == 17 and abs(pi / 6 * 15**1.5 - 30.4) < 0.05 and abs(pi / 6 * 15**1.5 - 3 * pi / 8 * 15 - 12.7) < 0.05)
# 確認問題1.3
sq = sorted(p * p + q * q for p, q in itertools.product(range(1, 8), repeat=2))
check("1 確認問題1.3(1) 2(1)、5(2)、8(1)、10(2)", sq[:6] == [2, 5, 5, 8, 10, 10])
N2 = sum(1 for p, q in itertools.product(range(1, 400), repeat=2) if p * p + q * q <= 40000)
check("1 確認問題1.3(2) N ≈ (π/4)(E/ε)（E = 40000ε で比 0.98〜1）", 0.98 < N2 / (pi / 4 * 40000) < 1.0)
d_, m_ = sp.symbols('d m_', positive=True)
check("1 確認問題1.3(3) 底 + 3π²ℏ²/(2md²) = 2π²ℏ²/(md²)", zero(sp.pi**2 * hb**2 / (2 * m * d_**2) * 4 - 2 * sp.pi**2 * hb**2 / (m * d_**2)))

# ===== 第2節 角運動量演算子 =====
F = sp.Function('F')(x, y, z)
I = sp.I
px_ = lambda f: -I * hb * sp.diff(f, x)
py_ = lambda f: -I * hb * sp.diff(f, y)
pz_ = lambda f: -I * hb * sp.diff(f, z)
Lx = lambda f: y * pz_(f) - z * py_(f)
Ly = lambda f: z * px_(f) - x * pz_(f)
Lz = lambda f: x * py_(f) - y * px_(f)
L2 = lambda f: Lx(Lx(f)) + Ly(Ly(f)) + Lz(Lz(f))
comm = lambda A, B, f: sp.expand(A(B(f)) - B(A(f)))
check("2 ステップ2 [Lx, Ly] = iℏLz", zero(comm(Lx, Ly, F) - I * hb * Lz(F)))
check("2 定義 [Ly, Lz] = iℏLx、[Lz, Lx] = iℏLy（確認問題2.1(1)）", zero(comm(Ly, Lz, F) - I * hb * Lx(F)) and zero(comm(Lz, Lx, F) - I * hb * Ly(F)))
check("2 ステップ4・定理 [L², Lz] = 0、[L², Lx] = 0（確認問題2.3(1)）", zero(comm(L2, Lz, F)) and zero(comm(L2, Lx, F)))
fr = sp.Function('f')(sp.sqrt(x**2 + y**2 + z**2))
check("2 式を読む Lz f(r) = 0", zero(Lz(fr)))
r_, th_, ph_ = sp.symbols('r theta phi', positive=True)
G = sp.Function('G')
sub = {x: r_ * sp.sin(th_) * sp.cos(ph_), y: r_ * sp.sin(th_) * sp.sin(ph_), z: r_ * sp.cos(th_)}
lhs_phi = sp.diff(G(sub[x], sub[y], sub[z]), ph_)
X_, Y_, Z_ = sp.symbols('X Y Z')
Gx = sp.diff(G(X_, Y_, Z_), X_).subs({X_: sub[x], Y_: sub[y], Z_: sub[z]})
Gy = sp.diff(G(X_, Y_, Z_), Y_).subs({X_: sub[x], Y_: sub[y], Z_: sub[z]})
check("2 ステップ5 ∂/∂φ = −y∂x + x∂y（連鎖律）", zero(lhs_phi - (-sub[y] * Gx + sub[x] * Gy)))
check("2 例題 Lz[(x+iy)f(r)] = ℏ(x+iy)f(r)", zero(Lz((x + I * y) * fr) - hb * (x + I * y) * fr))
check("2 例題 x f(r) は m = ±1 を半分ずつ（⟨Lz²⟩ = ℏ²：方位角の部分 cos φ）", zero(sp.integrate(sp.cos(ph_) * (-hb**2) * sp.diff(sp.cos(ph_), ph_, 2), (ph_, 0, 2 * sp.pi)) / sp.integrate(sp.cos(ph_)**2, (ph_, 0, 2 * sp.pi)) - hb**2))
check("2 確認問題2.1(2) [Lz, x] = iℏy、[Lz, y] = −iℏx、[Lz, z] = 0", zero(Lz(x * F) - x * Lz(F) - I * hb * y * F) and zero(Lz(y * F) - y * Lz(F) + I * hb * x * F) and zero(Lz(z * F) - z * Lz(F)))
check("2 確認問題2.1(3) [Lz, r²] = 0", zero(Lz((x**2 + y**2 + z**2) * F) - (x**2 + y**2 + z**2) * Lz(F)))
Cs = sp.symbols('C', positive=True)
Phi = Cs * sp.cos(ph_)**2
Csol = sp.solve(sp.integrate(Phi**2, (ph_, 0, 2 * sp.pi)) - 1, Cs)[0]
cm = {mm: sp.integrate(sp.exp(-I * mm * ph_) * Phi.subs(Cs, Csol), (ph_, 0, 2 * sp.pi)) / sp.sqrt(2 * sp.pi) for mm in (-2, -1, 0, 1, 2)}
probs = {mm: sp.simplify(sp.Abs(v)**2) for mm, v in cm.items()}
check("2 確認問題2.2(2) C² = 4/(3π)、確率 2/3、1/6、1/6", zero(Csol**2 - 4 / (3 * sp.pi)) and zero(probs[0] - sp.Rational(2, 3)) and zero(probs[2] - sp.Rational(1, 6)) and zero(probs[-2] - sp.Rational(1, 6)) and zero(probs[1]))
Lz2 = sp.integrate(Phi.subs(Cs, Csol) * (-hb**2) * sp.diff(Phi.subs(Cs, Csol), ph_, 2), (ph_, 0, 2 * sp.pi))
check("2 確認問題2.2(3) ⟨Lz²⟩ = 4ℏ²/3（2通り）", zero(Lz2 - sp.Rational(4, 3) * hb**2) and zero(4 * hb**2 * (probs[2] + probs[-2]) - sp.Rational(4, 3) * hb**2))

# ===== 第3節 角運動量の固有値 =====
def Lmats(l2):
    """2l = l2 の角運動量の行列（基底 m = l, l−1, …, −l、ℏ = 1）"""
    l = sp.Rational(l2, 2)
    ms = [l - k for k in range(l2 + 1)]
    n = len(ms)
    Lz_ = sp.diag(*ms)
    Lp_ = sp.zeros(n, n)
    for j, mm in enumerate(ms):
        if j > 0:
            Lp_[j - 1, j] = sp.sqrt((l - mm) * (l + mm + 1))
    Lm_ = Lp_.T
    Lx_ = (Lp_ + Lm_) / 2
    Ly_ = (Lp_ - Lm_) / (2 * sp.I)
    return l, ms, Lx_, Ly_, Lz_, Lp_, Lm_
okc = True
for l2 in range(1, 7):
    l, ms, Lx_, Ly_, Lz_, Lp_, Lm_ = Lmats(l2)
    okc &= (Lx_ * Ly_ - Ly_ * Lx_ - sp.I * Lz_).applyfunc(sp.simplify) == sp.zeros(len(ms))
    okc &= (Lx_**2 + Ly_**2 + Lz_**2 - l * (l + 1) * sp.eye(len(ms))).applyfunc(sp.simplify) == sp.zeros(len(ms))
    okc &= (Lz_ * Lp_ - Lp_ * Lz_ - Lp_).applyfunc(sp.simplify) == sp.zeros(len(ms))
    okc &= (Lp_ * Lm_ - Lm_ * Lp_ - 2 * Lz_).applyfunc(sp.simplify) == sp.zeros(len(ms))
    okc &= (Lm_ * Lp_ - (l * (l + 1) * sp.eye(len(ms)) - Lz_**2 - Lz_)).applyfunc(sp.simplify) == sp.zeros(len(ms))
check("3 ステップ1・2・6、定理 l = 1/2〜3 で交換関係、L²、[Lz, L+] = ℏL+、[L+, L−] = 2ℏLz、L−L+ = L² − Lz² − ℏLz", okc)
l, ms, Lx1, Ly1, Lz1, Lp1, Lm1 = Lmats(2)
check("3 例題 l = 1 の Lx = (ℏ/√2)[[0,1,0],[1,0,1],[0,1,0]]、固有値 1, 0, −1", Lx1 == sp.Matrix([[0, 1, 0], [1, 0, 1], [0, 1, 0]]) / sp.sqrt(2) and sorted(Lx1.eigenvals().keys()) == [-1, 0, 1])
check("3 確認問題3.1(2) l = 1 の Ly = (i/√2)[[0,−1,0],[1,0,−1],[0,1,0]]、固有値 1, 0, −1", (Ly1 - sp.I / sp.sqrt(2) * sp.Matrix([[0, -1, 0], [1, 0, -1], [0, 1, 0]])).applyfunc(sp.simplify) == sp.zeros(3) and sorted(Ly1.eigenvals().keys()) == [-1, 0, 1])
A_ = sp.Matrix([[0, 1, 0], [1, 0, 1], [0, 1, 0]]); B_ = sp.Matrix([[0, -1, 0], [1, 0, -1], [0, 1, 0]])
check("3 確認問題3.1(3) 積 AB、BA、Lx²、Ly² の行列", A_ * B_ == sp.Matrix([[1, 0, -1], [0, 0, 0], [1, 0, -1]]) and B_ * A_ == sp.Matrix([[-1, 0, -1], [0, 0, 0], [1, 0, 1]]) and A_**2 == sp.Matrix([[1, 0, 1], [0, 2, 0], [1, 0, 1]]) and -B_**2 == sp.Matrix([[1, 0, -1], [0, 2, 0], [-1, 0, 1]]))
okq = True
for l2 in range(2, 9, 2):
    l, ms, Lx_, Ly_, Lz_, Lp_, Lm_ = Lmats(l2)
    for j, mm in enumerate(ms):
        e = sp.zeros(len(ms), 1); e[j] = 1
        okq &= sp.simplify((e.T * Lx_**2 * e)[0] - sp.Rational(1, 2) * (l * (l + 1) - mm**2)) == 0 and sp.simplify((e.T * Ly_**2 * e)[0] - sp.Rational(1, 2) * (l * (l + 1) - mm**2)) == 0 and (e.T * Lx_ * e)[0] == 0
check("3 確認問題3.2(1) ⟨Lx²⟩ = ⟨Ly²⟩ = (ℏ²/2)(l(l+1) − m²)、⟨Lx⟩ = 0（l = 1〜4）", okq)
check("3 確認問題3.2(3) l = 1 で 45°、l = 100 で 5.7°", abs(math.degrees(math.acos(1 / sqrt(2))) - 45) < 1e-9 and abs(math.degrees(math.acos(100 / sqrt(10100))) - 5.7) < 0.02)
l, ms, Lx2, Ly2, Lz2, Lp2, Lm2 = Lmats(4)
coef = [Lp2[j - 1, j] for j in range(1, 5)][::-1]
check("3 確認問題3.3(1) l = 2：2ℏ、√6ℏ、√6ℏ、2ℏ（m = −2〜1）", coef == [2, sp.sqrt(6), sp.sqrt(6), 2])
e = sp.zeros(5, 1); e[4] = 1
check("3 確認問題3.3(2) (L+)⁴|2,−2⟩ = 24ℏ⁴|2,2⟩、(L+)⁵|2,−2⟩ = 0", (Lp2**4 * e)[0] == 24 and (Lp2**5 * e) == sp.zeros(5, 1))
l, ms, Lxh, Lyh, Lzh, Lph, Lmh = Lmats(1)
check("3 確認問題3.3(3) l = 1/2：L+ = ℏ[[0,1],[0,0]]、Lx = (ℏ/2)[[0,1],[1,0]]、固有値 ±ℏ/2", Lph == sp.Matrix([[0, 1], [0, 0]]) and Lxh == sp.Matrix([[0, 1], [1, 0]]) / 2 and sorted(Lxh.eigenvals().keys()) == [-sp.Rational(1, 2), sp.Rational(1, 2)])

# ===== 第4節 軌道角運動量の固有関数 =====
th, ph = sp.symbols('theta phi', real=True)
f4 = sp.Function('f')(th, ph)
LpS = lambda g: hb * sp.exp(I * ph) * (sp.diff(g, th) + I * sp.cot(th) * sp.diff(g, ph))
LmS = lambda g: hb * sp.exp(-I * ph) * (-sp.diff(g, th) + I * sp.cot(th) * sp.diff(g, ph))
LzS = lambda g: -I * hb * sp.diff(g, ph)
L2S = lambda g: -hb**2 * (sp.diff(sp.sin(th) * sp.diff(g, th), th) / sp.sin(th) + sp.diff(g, ph, 2) / sp.sin(th)**2)
check("4 ステップ3・確認問題4.1(1) L−L+ + Lz² + ℏLz = −ℏ²(角の部分)", zero(sp.expand(LmS(LpS(f4)) + LzS(LzS(f4)) + hb * LzS(f4) - L2S(f4))))
# 直交座標の L± と球座標の式が一致するか（いくつかの関数で）
Lp_c = lambda g: Lx(g) + I * Ly(g)
Lm_c = lambda g: Lx(g) - I * Ly(g)
rs = sp.symbols('r', positive=True)
tosph = {x: rs * sp.sin(th) * sp.cos(ph), y: rs * sp.sin(th) * sp.sin(ph), z: rs * sp.cos(th)}
okL = True
for g in (x * y + z**2, x**2 * z - y, z * (x + I * y), x * y * z):
    pts = [{rs: 1.3, th: 0.7 + 0.3 * k, ph: 0.4 + 0.5 * k, hb: 1} for k in range(4)]
    okL &= numzero(Lp_c(g).subs(tosph) - LpS(g.subs(tosph)), pts)
    okL &= numzero(Lm_c(g).subs(tosph) - LmS(g.subs(tosph)), pts)
check("4 ステップ2・3 球座標の L± = ℏe^{±iφ}(±∂θ + i cotθ ∂φ) が直交座標の式と一致", okL)
check("4 ステップ2 Lx x=0、Lx y=iℏz、Lx z=−iℏy、Ly x=−iℏz、Ly y=0、Ly z=iℏx", zero(Lx(x)) and zero(Lx(y) - I * hb * z) and zero(Lx(z) + I * hb * y) and zero(Ly(x) + I * hb * z) and zero(Ly(y)) and zero(Ly(z) - I * hb * x))
Ysp = lambda l, mm: sp.expand_func(sp.Ynm(l, mm, th, ph)).rewrite(sp.cos).simplify()
okY = True
for l in range(0, 4):
    for mm in range(-l, l + 1):
        Y = sp.expand_func(sp.Ynm(l, mm, th, ph))
        okY &= zero(sp.simplify(L2S(Y) - hb**2 * l * (l + 1) * Y)) and zero(sp.simplify(LzS(Y) - mm * hb * Y))
        if mm < l:
            Yu = sp.expand_func(sp.Ynm(l, mm + 1, th, ph))
            okY &= zero(sp.simplify(LpS(Y) - hb * sp.sqrt((l - mm) * (l + mm + 1)) * Yu))
check("4 ステップ4・定義 Y_lm（l ≤ 3）は L²、Lz の固有関数で、L+ Y_lm = ℏ√((l−m)(l+m+1)) Y_l,m+1（位相もそろう）", okY)
Y11 = -sp.sqrt(sp.Rational(3, 8) / sp.pi) * sp.sin(th) * sp.exp(I * ph)
check("4 思い出そう Y_11 = −√(3/8π) sinθ e^{iφ}、Y_10 = √(3/4π) cosθ（sympy の Ynm と一致）", zero(sp.expand_func(sp.Ynm(1, 1, th, ph)) - Y11) and zero(sp.expand_func(sp.Ynm(1, 0, th, ph)) - sp.sqrt(sp.Rational(3, 4) / sp.pi) * sp.cos(th)))
Ct = sp.symbols('C', real=True)
check("4 ステップ5 L+(sin^l θ e^{ilφ}) = 0（l = 1, 2, 3）", all(zero(LpS(sp.sin(th)**l * sp.exp(I * l * ph))) for l in (1, 2, 3)))
check("4 例題 規格化 2πC²·4/3 = 1、L−(C sinθ e^{iφ}) = −2Cℏ cosθ、Y_10 = −√2 C cosθ", zero(2 * sp.pi * sp.integrate(sp.sin(th)**3, (th, 0, sp.pi)) - sp.Rational(8, 3) * sp.pi) and zero(sp.simplify(LmS(Ct * sp.sin(th) * sp.exp(I * ph)) + 2 * Ct * hb * sp.cos(th))) and zero(-sp.sqrt(2) * (-sp.sqrt(sp.Rational(3, 8) / sp.pi)) - sp.sqrt(sp.Rational(3, 4) / sp.pi)))
okP = True
for l in range(0, 4):
    for mm in range(-l, l + 1):
        Y = sp.expand_func(sp.Ynm(l, mm, th, ph))
        okP &= zero(sp.simplify(Y.subs({th: sp.pi - th, ph: ph + sp.pi}, simultaneous=True) - (-1)**l * Y))
check("4 ステップ7・確認問題4.2 Y_lm のパリティ (−1)^l（l ≤ 3）", okP)
Y1m1 = sp.expand_func(sp.Ynm(1, -1, th, ph))
xr = sp.sin(th) * sp.cos(ph); yr = sp.sin(th) * sp.sin(ph); zr = sp.cos(th)
pts2 = [{th: 0.3 + 0.4 * k, ph: 0.2 + 0.7 * k, hb: 1} for k in range(5)]
check("4 ステップ8 x/r = √(2π/3)(Y_1,−1 − Y_11)、y/r = i√(2π/3)(Y_1,−1 + Y_11)", numzero(sp.sqrt(2 * sp.pi / 3) * (Y1m1 - Y11) - xr, pts2) and numzero(I * sp.sqrt(2 * sp.pi / 3) * (Y1m1 + Y11) - yr, pts2))
check("4 確認問題4.1(2) L+(sin²θ e^{2iφ}) = 0、L² Y_10 = 2ℏ² Y_10", zero(sp.simplify(LpS(sp.sin(th)**2 * sp.exp(2 * I * ph)))) and zero(sp.simplify(L2S(sp.cos(th)) - 2 * hb**2 * sp.cos(th))))
check("4 確認問題4.1(3) L− Y_10 = √2ℏ Y_1,−1、Y_1,−1 = √(3/8π) sinθ e^{−iφ}", zero(sp.simplify(LmS(sp.sqrt(sp.Rational(3, 4) / sp.pi) * sp.cos(th)) - sp.sqrt(2) * hb * Y1m1)) and zero(Y1m1 - sp.sqrt(sp.Rational(3, 8) / sp.pi) * sp.sin(th) * sp.exp(-I * ph)))
check("4 確認問題4.2(3) xy、x² − y² は m = ±2 の組み合わせ（L− sin²θe^{−2iφ} = 0）", numzero(LmS(sp.sin(th)**2 * sp.exp(-2 * I * ph)), pts2) and numzero(sp.sin(th)**2 / (4 * I) * (sp.exp(2 * I * ph) - sp.exp(-2 * I * ph)) - xr * yr, pts2) and numzero(sp.sin(th)**2 / 2 * (sp.exp(2 * I * ph) + sp.exp(-2 * I * ph)) - (xr**2 - yr**2), pts2))
expr43 = sp.sqrt(2 * sp.pi / 3) * (Y1m1 - Y11) + sp.sqrt(4 * sp.pi / 3) * sp.expand_func(sp.Ynm(1, 0, th, ph))
check("4 確認問題4.3(1) (x+z)/r の展開", zero(sp.simplify(expr43 - (xr + zr))))
w = [sp.Rational(2, 3) * sp.pi, sp.Rational(4, 3) * sp.pi, sp.Rational(2, 3) * sp.pi]
check("4 確認問題4.3(2) 確率 1/4、1/2、1/4", [wi / sum(w) for wi in w] == [sp.Rational(1, 4), sp.Rational(1, 2), sp.Rational(1, 4)])

# ===== 第5節 中心力と動径方程式 =====
rr_ = sp.symbols('r', positive=True)
R_ = sp.Function('R')(rr_)
u_ = rr_ * R_
check("5 ステップ4・確認問題5.1(2) (1/r²)(r²R')' = u''/r（u = rR）", zero(sp.diff(rr_**2 * sp.diff(R_, rr_), rr_) / rr_**2 - sp.diff(u_, rr_, 2) / rr_))
fgen = sp.Function('f')(rr_, th, ph)
radial = lambda g: sp.diff(rr_**2 * sp.diff(g, rr_), rr_) / rr_**2
check("5 ステップ1 ∇² の角度の部分 = −L²/(ℏ²r²)（L² の微分の形）", zero(sp.expand(radial(fgen) + (sp.diff(sp.sin(th) * sp.diff(fgen, th), th) / sp.sin(th) + sp.diff(fgen, ph, 2) / sp.sin(th)**2) / rr_**2 - (radial(fgen) - L2S(fgen) / (hb**2 * rr_**2)))))
ll = sp.symbols('l', nonnegative=True)
ss = sp.symbols('s')
check("5 式を読む・確認問題5.1(3) s(s−1) = l(l+1) の解は l+1 と −l", set(sp.solve(ss * (ss - 1) - ll * (ll + 1), ss)) == {ll + 1, -ll})
xs_ = sp.symbols('x', positive=True)
U1 = sp.sin(xs_) / xs_ - sp.cos(xs_)
check("5 ステップ6 U = sin x/x − cos x は U'' − 2U/x² = −U を満たし、原点で x²/3", zero(sp.diff(U1, xs_, 2) - 2 * U1 / xs_**2 + U1) and sp.limit(U1 / xs_**2, xs_, 0) == sp.Rational(1, 3))
from scipy.optimize import brentq
jl = {1: lambda q: math.sin(q) / q**2 - math.cos(q) / q, 2: lambda q: (3 / q**2 - 1) * math.sin(q) / q - 3 * math.cos(q) / q**2, 3: lambda q: (15 / q**3 - 6 / q) * math.sin(q) / q - (15 / q**2 - 1) * math.cos(q) / q}
k1 = brentq(jl[1], 4, 4.7); k2 = brentq(jl[2], 5.5, 6); k3 = brentq(jl[3], 6.5, 7.2); k1b = brentq(jl[1], 7.5, 7.9)
check("5 ステップ6・図5.2 根 4.493、5.763、6.988、7.725 と 2乗 9.87、20.2、33.2、39.5、48.8、59.7", abs(k1 - 4.493) < 5e-4 and abs(k2 - 5.763) < 5e-4 and abs(k3 - 6.988) < 5e-4 and abs(k1b - 7.725) < 5e-4 and [round(v, 1) for v in (k1**2, k2**2, (2 * pi)**2, k3**2, k1b**2)] == [20.2, 33.2, 39.5, 48.8, 59.7] and round(pi**2, 2) == 9.87)
check("5 ステップ6 (4.493)² ≈ 20.2 は π² の約2倍（2.05倍）", abs(k1**2 / pi**2 - 2.05) < 0.01)
ME_n = 1.67e-27
unit = HB**2 / (2 * ME_n * (5.0e-15)**2)
check("5 例題 ℏ²/(2ma²) ≈ 1.33e-13 J ≈ 0.83 MeV、8.2 MeV、16.8 MeV", rel(unit, 1.33e-13, 0.005) and rel(unit / 1.602e-13, 0.83, 0.005) and rel(pi**2 * unit / 1.602e-13, 8.2, 0.005) and rel(k1**2 * unit / 1.602e-13, 16.8, 0.005))
check("5 確認問題5.2(1) R = √(2/a) sin(πr/a)/r は規格化", zero(sp.integrate((sp.sqrt(2 / a) * sp.sin(sp.pi * rr_ / a))**2, (rr_, 0, a)) - 1))
check("5 確認問題5.2(2) tan 4.493 ≈ 4.485、傾き約21、根 4.4934", abs(math.tan(4.493) - 4.485) < 0.001 and abs(1 + math.tan(k1)**2 - 21) < 0.3 and abs(k1 - 4.4934) < 5e-5)
check("5 確認問題5.2(3) 低い4つの状態の数 1+3+5+1 = 10", sorted([(pi**2, 1), (k1**2, 3), (k2**2, 5), ((2 * pi)**2, 1)])[3][1] == 1 and k2**2 < (2 * pi)**2 < k3**2)
check("5 確認問題5.3 27.6 MeV、32.8 MeV、8.6 MeV、1/4 で約2.1 MeV", abs(33.2 * 0.83 - 27.6) < 0.05 and abs(39.5 * 0.83 - 32.8) < 0.05 and abs((20.2 - 9.87) * 0.83 - 8.6) < 0.05 and abs(8.6 / 4 - 2.1) < 0.06)

# ===== 第6節 水素原子のエネルギー =====
EPS0 = 8.85e-12; QE = 1.602e-19
a0v = 4 * pi * EPS0 * HB**2 / (ME * QE**2)
ERv = HB**2 / (2 * ME * a0v**2)
check("6 定義・確認問題6.1(1) a0 ≈ 5.29e-11 m、E_R ≈ 2.18e-18 J ≈ 13.6 eV", rel(a0v, 5.29e-11, 0.003) and rel(ERv, 2.18e-18, 0.005) and rel(ERv / QE, 13.6, 0.005))
check("6 確認問題6.1(2) E_R = e²/(8πε0 a0)", rel(QE**2 / (8 * pi * EPS0 * a0v), ERv, 1e-9))
rho_, kap_ = sp.symbols('rho kappa', positive=True)
lsym = sp.symbols('l', nonnegative=True, integer=True)
ff = sp.Function('f')(rho_)
g6 = rho_**(lsym + 1) * sp.exp(-kap_ * rho_)
u6 = g6 * ff
lhs6 = sp.diff(u6, rho_, 2) - (-2 / rho_ + lsym * (lsym + 1) / rho_**2 + kap_**2) * u6
feq = rho_ * sp.diff(ff, rho_, 2) + 2 * (lsym + 1 - kap_ * rho_) * sp.diff(ff, rho_) + 2 * (1 - kap_ * (lsym + 1)) * ff
check("6 ステップ2・4 u'' = (−2/ρ + l(l+1)/ρ² + κ²)u は ρf'' + 2(l+1−κρ)f' + 2(1−κ(l+1))f = 0 と同じ", zero(sp.simplify(lhs6 * rho_ / g6 - feq)))
check("6 ステップ4 g'' = (l(l+1)/ρ² − 2κ(l+1)/ρ + κ²)g", zero(sp.simplify(sp.diff(g6, rho_, 2) / g6 - (lsym * (lsym + 1) / rho_**2 - 2 * kap_ * (lsym + 1) / rho_ + kap_**2))))
def coeffs(kap, l, K=12):
    c = [sp.Integer(1)]
    for k in range(K):
        c.append(c[-1] * 2 * (kap * (k + l + 1) - 1) / ((k + 1) * (k + 2 * l + 2)))
    return c
okr = True
for nq in range(1, 5):
    for l in range(nq):
        kap = sp.Rational(1, nq)
        c = coeffs(kap, l)
        fpoly = sum(ci * rho_**k for k, ci in enumerate(c))
        okr &= all(ci == 0 for ci in c[nq - l:]) and c[nq - l - 1] != 0
        okr &= zero(feq.subs(ff, fpoly).doit().subs({kap_: kap, lsym: l}))
check("6 ステップ5・6・定理 κ = 1/n で級数は n−l−1 次で終わり、方程式を満たす（n ≤ 4）", okr)
check("6 ステップ6 終わらない級数の係数の比は 2κ/k に近づく", abs(float(2 * (0.9 * (200 + 0 + 1) - 1) / ((200 + 1) * (200 + 2))) / (2 * 0.9 / 200) - 1) < 0.02)
def useries(kap, rho, K=150):
    cc, tot, pw = 1.0, 0.0, 1.0
    for k in range(K):
        tot += cc * pw; pw *= rho; cc = cc * 2 * (kap * (k + 1) - 1) / ((k + 1) * (k + 2))
    return rho * math.exp(-kap * rho) * tot
check("6 図6.1 κ = 1 は ρe^{−ρ}、κ = 0.95 は負へ、κ = 1.05 は正へ大きくなる（ρ = 7）", abs(useries(1.0, 3.0) - 3 * math.exp(-3)) < 1e-12 and useries(0.95, 7.0) < -1 and useries(1.05, 7.0) > 2)
check("6 式を読む Σ(2l+1) = n²", all(sum(2 * l + 1 for l in range(nq)) == nq**2 for nq in range(1, 8)))
check("6 図6.2 −13.6、−3.40、−1.51、−0.85 eV", [round(-13.6 / nq**2, 2) for nq in range(1, 5)] == [-13.6, -3.4, -1.51, -0.85])
check("6 例題 1.89 eV → 656 nm、10.2 eV → 122 nm、3.40 eV → 365 nm", abs(13.6 * (1 / 4 - 1 / 9) - 1.89) < 0.005 and abs(1240 / (13.6 * 5 / 36) - 656) < 0.6 and abs(1240 / 10.2 - 122) < 0.5 and abs(1240 / 3.40 - 365) < 0.5)
check("6 確認問題6.1(3) He⁺ の E1 = −54.4 eV", abs(-4 * 13.6 + 54.4) < 1e-9)
c22 = coeffs(sp.Rational(1, 2), 0)
check("6 確認問題6.2(2) n = 2、l = 0 で f = 1 − ρ/2", c22[1] == -sp.Rational(1, 2) and all(ci == 0 for ci in c22[2:]))
check("6 確認問題6.3(1)(2) 486 nm、434 nm、365 nm", abs(1240 / 2.55 - 486) < 0.5 and abs(1240 / (13.6 * (1 / 4 - 1 / 25)) - 434) < 0.5 and abs(13.6 * (1 / 4 - 1 / 25) - 2.86) < 0.005)
MP = 1.673e-27
check("6 確認問題6.3(3) 重水素のずれ 2.72e-4、0.18 nm", abs((1 + 1 / 1836) / (1 + 1 / (2 * 1836)) - 1 - 2.72e-4) < 2e-6 and abs(656 * 2.72e-4 - 0.18) < 0.005)

# ===== 第7節 水素原子の波動関数 =====
r7, a7 = sp.symbols('r a', positive=True)
q7 = r7 / a7
Rnl = {(1, 0): 2 * a7**sp.Rational(-3, 2) * sp.exp(-q7),
       (2, 0): 1 / sp.sqrt(2) * a7**sp.Rational(-3, 2) * (1 - q7 / 2) * sp.exp(-q7 / 2),
       (2, 1): 1 / (2 * sp.sqrt(6)) * a7**sp.Rational(-3, 2) * q7 * sp.exp(-q7 / 2),
       (3, 0): 2 / (3 * sp.sqrt(3)) * a7**sp.Rational(-3, 2) * (1 - 2 * q7 / 3 + 2 * q7**2 / 27) * sp.exp(-q7 / 3),
       (3, 1): 8 / (27 * sp.sqrt(6)) * a7**sp.Rational(-3, 2) * q7 * (1 - q7 / 6) * sp.exp(-q7 / 3),
       (3, 2): 4 / (81 * sp.sqrt(30)) * a7**sp.Rational(-3, 2) * q7**2 * sp.exp(-q7 / 3)}
okn = all(zero(sp.integrate(v**2 * r7**2, (r7, 0, sp.oo)) - 1) for v in Rnl.values())
check("7 定義 R_nl（n ≤ 3）は規格化されている", okn)
okf = True
for (nq, l), v in Rnl.items():
    c = coeffs(sp.Rational(1, nq), l)
    fpoly = sum(ci * rho_**k for k, ci in enumerate(c[:nq - l]))
    target = (rho_**l * sp.exp(-rho_ / nq) * fpoly)
    ratio = sp.simplify((v.subs(r7, rho_ * a7) * a7**sp.Rational(3, 2)) / target)
    okf &= ratio.free_symbols == set()
check("7 ステップ3 R_nl ∝ ρ^l e^{−ρ/n} f（f は第6節の漸化式の多項式）", okf)
Hr = lambda Rf, l: -hb**2 / (2 * ME_s) * sp.diff(r7**2 * sp.diff(Rf, r7), r7) / r7**2 + (hb**2 * l * (l + 1) / (2 * ME_s * r7**2) - ee**2 / (4 * sp.pi * ep0 * r7)) * Rf
ME_s, ee, ep0 = sp.symbols('m_e e epsilon_0', positive=True)
a0sym = 4 * sp.pi * ep0 * hb**2 / (ME_s * ee**2)
okE = True
for (nq, l), v in Rnl.items():
    vv = v.subs(a7, a0sym)
    En = -ME_s * ee**4 / (2 * (4 * sp.pi * ep0)**2 * hb**2 * nq**2)
    okE &= zero(sp.simplify(Hr(vv, l) - En * vv))
check("7 定義 R_nl は動径方程式を E_n = −m e⁴/(2(4πε0)²ℏ²n²) で満たす（n ≤ 3）", okE)
rexp = {k: sp.simplify(sp.integrate(v**2 * r7**3, (r7, 0, sp.oo)) / a7) for k, v in Rnl.items()}
check("7 ステップ5 ⟨r⟩/a0 = 1.5、6、5、13.5、12.5、10.5", [rexp[k] for k in [(1, 0), (2, 0), (2, 1), (3, 0), (3, 1), (3, 2)]] == [sp.Rational(3, 2), 6, 5, sp.Rational(27, 2), sp.Rational(25, 2), sp.Rational(21, 2)])
rinv = {k: sp.simplify(sp.integrate(v**2 * r7, (r7, 0, sp.oo)) * a7) for k, v in Rnl.items()}
check("7 ステップ6・確認問題7.3(1) ⟨1/r⟩ = 1/(n²a0)", all(rinv[k] == sp.Rational(1, k[0]**2) for k in rinv))
P1s = 4 * r7**2 * sp.exp(-2 * r7 / a7) / a7**3
check("7 ステップ4 1s の P(r) は r = a0 で最大", sp.solve(sp.diff(P1s, r7), r7) == [a7])
check("7 例題 P(r < a0) = 1 − 5e^{−2} ≈ 0.32、陽子の中（半径 0.84 fm）≈ 5e-15", zero(sp.integrate(P1s, (r7, 0, a7)) - (1 - 5 * sp.exp(-2))) and abs(float(1 - 5 * sp.exp(-2)) - 0.32) < 0.005 and 4.5e-15 < 4 / 3 * (0.84e-15 / 5.29e-11)**3 < 5.5e-15)
check("7 確認問題7.1(1)(2) C = a0^{−3/2}/(2√6)、R20 の積分 (2 − 6 + 6)/2 = 1", zero(sp.integrate((q7 * sp.exp(-q7 / 2))**2 * r7**2, (r7, 0, sp.oo)) - 24 * a7**3) and (2 - 6 + 6) / 2 == 1)
check("7 確認問題7.1(3) 3s の節 ρ = (9 ± 3√3)/2 ≈ 1.90、7.10", sorted(sp.solve(1 - 2 * rho_ / 3 + 2 * rho_**2 / 27, rho_)) == sorted([(9 - 3 * sp.sqrt(3)) / 2, (9 + 3 * sp.sqrt(3)) / 2]) and abs((9 - 3 * math.sqrt(3)) / 2 - 1.90) < 0.005 and abs((9 + 3 * math.sqrt(3)) / 2 - 7.10) < 0.005)
okpk = True
for nq in (2, 3, 4):
    Pn = r7**(2 * nq) * sp.exp(-2 * r7 / (nq * a7))
    okpk &= sp.solve(sp.diff(Pn, r7), r7) == [nq**2 * a7]
check("7 確認問題7.2(1)(2) l = n−1 の山は n²a0（2p で 4a0、3d で 9a0）", okpk)
check("7 確認問題7.3(2) n = 2 で ⟨V⟩ ≈ −6.8 eV、⟨T⟩ ≈ 3.4 eV", abs(-2 * 13.6 / 4 + 6.8) < 1e-9 and abs(-3.4 + 6.8 - 3.4) < 1e-9)
check("7 確認問題7.3(3) P(r > 2a0) = 13e^{−4} ≈ 0.24", zero(sp.integrate(P1s, (r7, 2 * a7, sp.oo)) - 13 * sp.exp(-4)) and abs(13 * math.exp(-4) - 0.24) < 0.005)

# ===== 第8節 3次元の調和振動子 =====
from collections import Counter as _C
cnt8 = _C(a_ + b_ + c_ for a_, b_, c_ in itertools.product(range(8), repeat=3))
check("8 ステップ2・定理 縮退の数 (N+1)(N+2)/2（N ≤ 6）と Σ(2l+1)（l ≡ N）", all(cnt8[Nq] == (Nq + 1) * (Nq + 2) // 2 == sum(2 * l + 1 for l in range(Nq % 2, Nq + 1, 2)) for Nq in range(7)))
gg = sp.Function('g')(rho_)
h8 = rho_**(lsym + 1) * sp.exp(-rho_**2 / 2)
eps8 = sp.symbols('varepsilon')
u8 = h8 * gg
lhs8 = sp.diff(u8, rho_, 2) - (rho_**2 + lsym * (lsym + 1) / rho_**2 - eps8) * u8
geq = sp.diff(gg, rho_, 2) + 2 * ((lsym + 1) / rho_ - rho_) * sp.diff(gg, rho_) + (eps8 - 2 * lsym - 3) * gg
check("8 ステップ3・4 u = ρ^{l+1}e^{−ρ²/2}g で g'' + 2((l+1)/ρ − ρ)g' + (ε − 2l − 3)g = 0", zero(sp.simplify(lhs8 / h8 - geq)))
check("8 ステップ4 h'' = (l(l+1)/ρ² + ρ² − (2l+3))h", zero(sp.simplify(sp.diff(h8, rho_, 2) / h8 - (lsym * (lsym + 1) / rho_**2 + rho_**2 - (2 * lsym + 3)))))
def gcoef(eps, l, K=12):
    b = {0: sp.Integer(1)}
    for k in range(0, K, 2):
        b[k + 2] = b[k] * (2 * k + 2 * l + 3 - eps) / ((k + 2) * (k + 2 * l + 3))
    return b
ok8 = True
for Nq in range(0, 5):
    for l in range(Nq % 2, Nq + 1, 2):
        nr = (Nq - l) // 2
        epsv = 4 * nr + 2 * l + 3
        b = gcoef(epsv, l)
        gp = sum(b[k] * rho_**k for k in b)
        ok8 &= all(b[k] == 0 for k in b if k > 2 * nr) and b[2 * nr] != 0
        ok8 &= zero(geq.subs(gg, gp).doit().subs({eps8: epsv, lsym: l}))
check("8 ステップ5・定理 ε = 4n_r + 2l + 3 で級数は 2n_r 次で終わり、方程式を満たす（N ≤ 4）", ok8)
check("8 ステップ6 N = 2、l = 0 で g = 1 − 2ρ²/3、節は ρ = √(3/2)", gcoef(7, 0)[2] == -sp.Rational(2, 3) and gcoef(7, 0)[4] == 0)
check("8 確認問題8.2(2) N = 3、l = 1 で g = 1 − 2ρ²/5", gcoef(9, 1)[2] == -sp.Rational(2, 5) and gcoef(9, 1)[4] == 0)
check("8 確認問題8.2(3) ⟨r²⟩ = 3ℓ²/2、⟨V⟩ = E/2", zero(sp.integrate(rho_**4 * sp.exp(-rho_**2), (rho_, 0, sp.oo)) / sp.integrate(rho_**2 * sp.exp(-rho_**2), (rho_, 0, sp.oo)) - sp.Rational(3, 2)))
check("8 図8.2 規格化 6/√π と 16/(15√π)", zero(sp.integrate(6 / sp.sqrt(sp.pi) * (rho_ * (1 - 2 * rho_**2 / 3))**2 * sp.exp(-rho_**2), (rho_, 0, sp.oo)) - 1) and zero(sp.integrate(16 / (15 * sp.sqrt(sp.pi)) * rho_**6 * sp.exp(-rho_**2), (rho_, 0, sp.oo)) - 1))
X8, Y8, Z8 = sp.symbols('X Y Z', real=True)
check("8 確認問題8.3(1)(2) (2x²−1)+(2y²−1)+(2z²−1) = 2r² − 3 ∝ 1 − 2r²/3", zero((2 * X8**2 - 1) + (2 * Y8**2 - 1) + (2 * Z8**2 - 1) - (2 * (X8**2 + Y8**2 + Z8**2) - 3)) and zero(-3 * (1 - 2 * rho_**2 / 3) - (2 * rho_**2 - 3)))
check("8 例題 r Y_1,±1 ∝ ∓(x ± iy)（sympy の Ynm）", numzero(sp.expand_func(sp.Ynm(1, 1, th, ph)) + sp.sqrt(sp.Rational(3, 8) / sp.pi) * (sp.sin(th) * sp.cos(ph) + I * sp.sin(th) * sp.sin(ph)), pts2))

# ===== 第9節 磁場中の荷電粒子 =====
qq, BB, tt = sp.symbols('q B t', real=True)
px_, py_, pz_ = sp.symbols('p_x p_y p_z', real=True)
Ax_, Ay_, Az_, phi_s = sp.symbols('A_x A_y A_z phi_s', real=True)
pv = sp.Matrix([px_, py_, pz_]); Av = sp.Matrix([Ax_, Ay_, Az_])
vv = (pv - qq * Av) / m
Lag = m * vv.dot(vv) / 2 - qq * phi_s + qq * vv.dot(Av)
check("9 ステップ1 H = p·v − L = (p − qA)²/(2m) + qφ", zero(pv.dot(vv) - Lag - ((pv - qq * Av).dot(pv - qq * Av) / (2 * m) + qq * phi_s)))
fA = [sp.Function(nm)(x, y, z) for nm in ('Ax', 'Ay', 'Az')]
psi9 = sp.Function('psi')(x, y, z)
crd = (x, y, z)
def Pi(fvec_or_scalar, Avec):
    """(−iℏ∇ − qA) を作用させる。スカラーにはベクトルを、ベクトルには発散の形でスカラーを返す"""
    if isinstance(fvec_or_scalar, list):
        return sum(-I * hb * sp.diff(fvec_or_scalar[i], crd[i]) - qq * Avec[i] * fvec_or_scalar[i] for i in range(3))
    return [-I * hb * sp.diff(fvec_or_scalar, crd[i]) - qq * Avec[i] * fvec_or_scalar for i in range(3)]
sq = Pi(Pi(psi9, fA), fA)
lap = sum(sp.diff(psi9, v_, 2) for v_ in crd)
divA = sum(sp.diff(fA[i], crd[i]) for i in range(3))
expand9 = -hb**2 * lap + 2 * I * hb * qq * sum(fA[i] * sp.diff(psi9, crd[i]) for i in range(3)) + I * hb * qq * divA * psi9 + qq**2 * sum(fA[i]**2 for i in range(3)) * psi9
check("9 式を読む・確認問題9.1(1) (−iℏ∇ − qA)²ψ の展開", zero(sp.expand(sq - expand9)))
Pix = lambda f: -I * hb * sp.diff(f, x) - qq * fA[0] * f
Piy = lambda f: -I * hb * sp.diff(f, y) - qq * fA[1] * f
check("9 確認問題9.1(2) [Π_x, Π_y] = iℏq B_z", zero(sp.expand(Pix(Piy(psi9)) - Piy(Pix(psi9)) - I * hb * qq * (sp.diff(fA[1], x) - sp.diff(fA[0], y)) * psi9)))
chi9 = sp.Function('chi')(x, y, z, tt)
fA_t = [sp.Function(nm)(x, y, z, tt) for nm in ('Ax', 'Ay', 'Az')]
phi9 = sp.Function('phi')(x, y, z, tt)
psit = sp.Function('psi')(x, y, z, tt)
def resid(ps, Avec, ph):
    return I * hb * sp.diff(ps, tt) - Pi(Pi(ps, Avec), Avec) / (2 * m) - qq * ph * ps
Ap = [fA_t[i] + sp.diff(chi9, crd[i]) for i in range(3)]
php = phi9 - sp.diff(chi9, tt)
ph9 = sp.exp(I * qq * chi9 / hb)
check("9 ステップ3・定理 ψ' = e^{iqχ/ℏ}ψ は変換後の方程式を満たす（残差が e^{iqχ/ℏ} 倍）", zero(sp.expand(resid(ph9 * psit, Ap, php) - ph9 * resid(psit, fA_t, phi9))))
check("9 ステップ3 (−iℏ∇ − qA')ψ' = e^{iqχ/ℏ}(−iℏ∇ − qA)ψ", all(zero(sp.expand(u_ - ph9 * v_)) for u_, v_ in zip(Pi(ph9 * psit, Ap), Pi(psit, fA_t))))
# 確率流のゲージ不変性：ψ'*(−iℏ∇ − qA')ψ' = ψ*(−iℏ∇ − qA)ψ（ψ* は独立な関数 psic として扱う）
psic = sp.Function('psic')(x, y, z, tt)
lhs_j = [sp.exp(-I * qq * chi9 / hb) * psic * u_ for u_ in Pi(ph9 * psit, Ap)]
rhs_j = [psic * u_ for u_ in Pi(psit, fA_t)]
check("9 確認問題9.2(3) ψ'*(−iℏ∇ − qA')ψ' は変わらない（確率流はゲージで変わらない）", all(zero(sp.expand(u_ - v_)) for u_, v_ in zip(lhs_j, rhs_j)))
ky, kz, Bp, qp = sp.symbols('k_y k_z B_p q_p', positive=True)
lB2 = hb / (qp * Bp)
x0_ = hb * ky / (qp * Bp)
okL = True
for n_ in range(4):
    fx = sp.hermite(n_, (x - x0_) / sp.sqrt(lB2)) * sp.exp(-(x - x0_)**2 / (2 * lB2))
    ps = sp.exp(I * (ky * y + kz * z)) * fx
    AL = [0, Bp * x, 0]
    v1 = [-I * hb * sp.diff(ps, crd[i]) - qp * AL[i] * ps for i in range(3)]
    Hps = sum(-I * hb * sp.diff(v1[i], crd[i]) - qp * AL[i] * v1[i] for i in range(3)) / (2 * m)
    En = (n_ + sp.Rational(1, 2)) * hb * qp * Bp / m + hb**2 * kz**2 / (2 * m)
    okL &= zero(sp.simplify(Hps / ps - En))
check("9 ステップ4・5・定義 ランダウゲージで E = (n + 1/2)ℏω_c + ℏ²k_z²/(2m)（n ≤ 3）、中心 x_0 = ℏk_y/(qB)", okL)
Ap9 = sp.Matrix([-BB * y / 2, BB * x / 2, 0]); AL9 = sp.Matrix([0, BB * x, 0])
rot = lambda A_: sp.Matrix([sp.diff(A_[2], y) - sp.diff(A_[1], z), sp.diff(A_[0], z) - sp.diff(A_[2], x), sp.diff(A_[1], x) - sp.diff(A_[0], y)])
chiS = -BB * x * y / 2
check("9 確認問題9.1(3) A' = (−By/2, Bx/2, 0) も B を表し、A' = A + ∇χ（χ = −Bxy/2）", rot(Ap9) == sp.Matrix([0, 0, BB]) and rot(AL9) == sp.Matrix([0, 0, BB]) and (Ap9 - AL9 - sp.Matrix([sp.diff(chiS, x), sp.diff(chiS, y), 0])) == sp.zeros(3, 1))
Ss, Es = sp.symbols('S E', positive=True)
check("9 ステップ7 (Sm/(2πℏ²))ℏω_c = N_Φ = |q|BS/(2πℏ)", zero(Ss * m / (2 * sp.pi * hb**2) * hb * qp * Bp / m - qp * Bp * Ss / (2 * sp.pi * hb)))
# 例題・確認問題9.3(1) の数値
e_, me_, hb_, h_ = 1.602176634e-19, 9.1093837e-31, 1.054571817e-34, 6.62607015e-34
wc1 = e_ * 1.0 / me_
check("9 例題 ω_c ≈ 1.76e11 rad/s、ℏω_c ≈ 1.86e-23 J ≈ 1.16e-4 eV", rel(wc1, 1.76e11, 0.005) and rel(hb_ * wc1, 1.86e-23, 0.005) and rel(hb_ * wc1 / e_, 1.16e-4, 0.005))
check("9 例題 ℓ_B ≈ 2.6e-8 m、1 cm² あたり N_Φ ≈ 2.4e10、k_BT(300 K)/ℏω_c > 200", rel(math.sqrt(hb_ / (e_ * 1.0)), 2.6e-8, 0.02) and rel(e_ * 1.0 * 1e-4 / h_, 2.4e10, 0.02) and 8.617333e-5 * 300 / (hb_ * wc1 / e_) > 200 and rel(8.617333e-5 * 300, 0.026, 0.01))
check("9 例題（丸めた値）1.60e-19/9.11e-31 → 1.76e11、1.055e-34×1.76e11 → 1.86e-23、1.60e-19×1e-4/6.63e-34 → 2.4e10", rel(1.60e-19 / 9.11e-31, 1.76e11, 0.005) and rel(1.055e-34 * 1.76e11, 1.86e-23, 0.005) and rel(1.86e-23 / 1.60e-19, 1.16e-4, 0.005) and rel(1.60e-19 * 1e-4 / 6.63e-34, 2.4e10, 0.01))
wc5 = e_ * 5.0 / me_
check("9 確認問題9.3(1) B = 5.0 T：ω_c ≈ 8.78e11、ℏω_c ≈ 9.2e-23 J ≈ 0.58 meV、ℓ_B ≈ 1.1e-8 m（約11 nm）、N_Φ ≈ 1.2e11 /cm²", rel(wc5, 8.78e11, 0.005) and rel(hb_ * wc5, 9.2e-23, 0.01) and rel(hb_ * wc5 / e_ * 1e3, 0.58, 0.01) and rel(math.sqrt(hb_ / (e_ * 5.0)), 1.1e-8, 0.05) and rel(e_ * 5.0 * 1e-4 / h_, 1.2e11, 0.01) and rel(1.05e-34 * 8.78e11, 9.2e-23, 0.005) and rel(9.2e-23 / 1.60e-19 * 1e3, 0.58, 0.01))
Rr = 400.0
cnt93 = sum(1 for i_ in range(1, 401) for j_ in range(1, 401) if i_ * i_ + j_ * j_ <= Rr * Rr)
check("9 確認問題9.3(2) 1/4 円の中の格子点 ≈ πR²/4（R = 400 で 1% 以内）と πR²/4 = SmE/(2πℏ²)", rel(cnt93, math.pi * Rr**2 / 4, 0.01) and zero(sp.pi / 4 * (L_ * sp.sqrt(2 * m * Es) / (sp.pi * hb))**2 - L_**2 * m * Es / (2 * sp.pi * hb**2)))
nn9 = sp.symbols('n', nonnegative=True)
wcs = qp * Bp / m
r2 = (2 * (nn9 + sp.Rational(1, 2)) * hb * wcs / m) / wcs**2
check("9 確認問題9.3(3) r² = (2n+1)ℓ_B²、Bπr² = (n + 1/2)h/|q|", zero(r2 - (2 * nn9 + 1) * hb / (qp * Bp)) and zero(Bp * sp.pi * r2 - (nn9 + sp.Rational(1, 2)) * 2 * sp.pi * hb / qp))
aa9, kk9 = sp.symbols('a k', real=True)
psw = sp.exp(I * kk9 * x)
v1 = [-I * hb * sp.diff(psw, x) - qq * aa9 * psw]
Hw = (-I * hb * sp.diff(v1[0], x) - qq * aa9 * v1[0]) / (2 * m)
check("9 確認問題9.2(1)(2) A = (a,0,0) で E = (ℏk − qa)²/(2m)、χ = −ax で e^{i(k − qa/ℏ)x} に移り同じ E", zero(Hw / psw - (hb * kk9 - qq * aa9)**2 / (2 * m)) and zero(sp.exp(I * qq * (-aa9 * x) / hb) * psw - sp.exp(I * (kk9 - qq * aa9 / hb) * x)) and zero(hb**2 * (kk9 - qq * aa9 / hb)**2 / (2 * m) - (hb * kk9 - qq * aa9)**2 / (2 * m)))

# ===== 第10節 回転と角運動量 =====
from scipy.linalg import expm as _expm
aa10 = 0.37
xx10 = 0.81
fT = sp.exp(-x**2) * sp.cos(2 * x)
ser = sum(((-aa10)**n_ / math.factorial(n_)) * sp.diff(fT, x, n_).subs(x, xx10) for n_ in range(40))
check("10 ステップ1 Σ(−a d/dx)ⁿψ/n! = ψ(x − a)（数値、40項）", abs(float(ser) - float(fT.subs(x, xx10 - aa10))) < 1e-10)
al10 = sp.symbols('alpha', real=True)
okR = True
for l_ in range(0, 4):
    for m_ in range(-l_, l_ + 1):
        Y = sp.Ynm(l_, m_, th, ph).expand(func=True)
        okR &= numzero(Y.subs(ph, ph - al10) - sp.exp(-I * m_ * al10) * Y, [{th: 0.7, ph: 1.3, al10: 0.45}, {th: 2.1, ph: -0.4, al10: 2.2}])
check("10 ステップ3 Y_lm(θ, φ − α) = e^{−imα} Y_lm（l ≤ 3）", okR)
def Rmat(axis, g):
    cg, sg = math.cos(g), math.sin(g)
    if axis == 'x':
        return np.array([[1, 0, 0], [0, cg, -sg], [0, sg, cg]])
    if axis == 'y':
        return np.array([[cg, 0, sg], [0, 1, 0], [-sg, 0, cg]])
    return np.array([[cg, -sg, 0], [sg, cg, 0], [0, 0, 1]])
bt = math.radians(60)
rz_inv = Rmat('y', -bt) @ np.array([0.3, -0.5, 0.8])
check("10 例題 y 軸のまわりに −β 回した点の z 座標 = x sinβ + z cosβ", abs(rz_inv[2] - (0.3 * math.sin(bt) + 0.8 * math.cos(bt))) < 1e-12)
# 回した p_z の m の確率：単位球面上で (x sinβ + z cosβ) を Y_1m に分解
def ylm_amp(fexpr, l_, m_):
    Y = sp.Ynm(l_, m_, th, ph).expand(func=True)
    integrand = sp.lambdify((th, ph), sp.conjugate(Y) * fexpr * sp.sin(th), 'numpy')
    from scipy.integrate import dblquad
    re = dblquad(lambda p_, t_: np.real(integrand(t_, p_)), 0, math.pi, 0, 2 * math.pi)[0]
    im = dblquad(lambda p_, t_: np.imag(integrand(t_, p_)), 0, math.pi, 0, 2 * math.pi)[0]
    return re + 1j * im
xs10 = sp.sin(th) * sp.cos(ph); ys10 = sp.sin(th) * sp.sin(ph); zs10 = sp.cos(th)
nrm = math.sqrt(4 * math.pi / 3)
frot = (math.sin(bt) * xs10 + math.cos(bt) * zs10) / nrm
pr = [abs(ylm_amp(frot, 1, m_))**2 for m_ in (-1, 0, 1)]
check("10 例題 β = 60° で P(m=0) = cos²β = 1/4、P(m=±1) = sin²β/2 = 3/8", abs(pr[1] - 0.25) < 1e-6 and abs(pr[0] - 0.375) < 1e-6 and abs(pr[2] - 0.375) < 1e-6)
frotx = (-math.sin(bt) * ys10 + math.cos(bt) * zs10) / nrm
prx = [abs(ylm_amp(frotx, 1, m_))**2 for m_ in (-1, 0, 1)]
check("10 確認問題10.2(1)(2) x 軸のまわり：z → −y sinβ + z cosβ、確率は y 軸のときと同じ", abs((Rmat('x', -bt) @ np.array([0.3, -0.5, 0.8]))[2] - (0.5 * math.sin(bt) + 0.8 * math.cos(bt))) < 1e-12 and max(abs(prx[i] - pr[i]) for i in range(3)) < 1e-6)
v0 = np.array([0, 0, 1.0])
check("10 ステップ4・図10.2・確認問題10.3(1) R_y(90°)R_x(90°)e_z = −e_y、R_x(90°)R_y(90°)e_z = e_x", np.allclose(Rmat('y', math.pi / 2) @ Rmat('x', math.pi / 2) @ v0, [0, -1, 0]) and np.allclose(Rmat('x', math.pi / 2) @ Rmat('y', math.pi / 2) @ v0, [1, 0, 0]))
okc10 = True
for l2 in (1, 2, 3):
    Lx_, Ly_, Lz_ = [np.array(sp.N(M_), dtype=complex) for M_ in Lmats(l2)[2:5]]
    for eps in (1e-2, 1e-3):
        P_ = _expm(-1j * eps * Lx_) @ _expm(-1j * eps * Ly_) @ _expm(1j * eps * Lx_) @ _expm(1j * eps * Ly_)
        okc10 &= np.abs(P_ - _expm(-1j * eps**2 * Lz_)).max() < 10 * eps**3
check("10 ステップ5 R_x(ε)R_y(ε)R_x(−ε)R_y(−ε) = R_z(ε²) + O(ε³)（l = 1/2, 1, 3/2 の行列）", okc10)
Rc = Rmat('x', 1e-3) @ Rmat('y', 1e-3) @ Rmat('x', -1e-3) @ Rmat('y', -1e-3)
check("10 ステップ5 ベクトルの回転の行列でも同じ（ε = 10⁻³ で R_z(ε²) との差 < 10ε³）", np.abs(Rc - Rmat('z', 1e-6)).max() < 1e-8)
Anc, Bnc = sp.symbols('A B', commutative=False)
def ex2(X):
    return 1 + X + X**2 / 2
prod2 = sp.expand(ex2(Anc) * ex2(Bnc) * ex2(-Anc) * ex2(-Bnc))
tsym = sp.symbols('t_s')
prod2t = sp.expand(prod2.subs({Anc: tsym * Anc, Bnc: tsym * Bnc}))
c1 = prod2t.coeff(tsym, 1); c2 = prod2t.coeff(tsym, 2)
check("10 ステップ5 e^A e^B e^{−A} e^{−B} の1次は0、2次は AB − BA", sp.expand(c1) == 0 and sp.expand(c2 - (Anc * Bnc - Bnc * Anc)) == 0)
Kr = np.array(sp.N(Lmats(2)[2]), dtype=complex)
Hr = np.diag([1.0, 2.0, 3.5]).astype(complex)
dal = 1e-6
deriv = (_expm(-1j * dal * Kr) @ Hr @ _expm(1j * dal * Kr) - _expm(1j * dal * Kr) @ Hr @ _expm(-1j * dal * Kr)) / (2 * dal)
check("10 ステップ6 d/dα(R H R†) の α = 0 の値 = −(i/ℏ)[K, H]", np.abs(deriv - (-1j) * (Kr @ Hr - Hr @ Kr)).max() < 1e-6)
check("10 確認問題10.1(1) Σ(−ika)ⁿ/n! = e^{−ika}（数値、40項）", abs(sum((-1j * 0.4 * 1.3)**n_ / math.factorial(n_) for n_ in range(40)) - np.exp(-1j * 0.4 * 1.3)) < 1e-12)
alv = 0.73
xr, yr = 0.4, -0.9
xi, yi = xr * math.cos(alv) + yr * math.sin(alv), -xr * math.sin(alv) + yr * math.cos(alv)
check("10 確認問題10.1(3) x ± iy → e^{∓iα}(x ± iy)", abs((xi + 1j * yi) - np.exp(-1j * alv) * (xr + 1j * yr)) < 1e-12 and abs((xi - 1j * yi) - np.exp(1j * alv) * (xr - 1j * yr)) < 1e-12)
a45 = sp.pi / 4
xy_rot = sp.expand((x * sp.cos(a45) + y * sp.sin(a45)) * (-x * sp.sin(a45) + y * sp.cos(a45)))
check("10 確認問題10.2(3) xy を 45° 回すと (y² − x²)/2、一般に xy cos2α + (y² − x²)/2 sin2α", zero(xy_rot - (y**2 - x**2) / 2) and zero(sp.trigsimp(sp.expand((x * sp.cos(al10) + y * sp.sin(al10)) * (-x * sp.sin(al10) + y * sp.cos(al10))) - (x * y * sp.cos(2 * al10) + (y**2 - x**2) / 2 * sp.sin(2 * al10)))))
Lzh = np.diag([0.5, -0.5])
check("10 確認問題10.3(2) l = 1/2 で R_z(2π) = −1、R_z(4π) = 1", np.allclose(_expm(-1j * 2 * math.pi * Lzh), -np.eye(2)) and np.allclose(_expm(-1j * 4 * math.pi * Lzh), np.eye(2)))
Ir, lq = sp.symbols('I_r l_q', positive=True)
El = lambda L_q: L_q * (L_q + 1) * hb**2 / (2 * Ir)
check("10 確認問題10.3(3) E_{l+1} − E_l = (l+1)ℏ²/I", zero(El(lq + 1) - El(lq) - (lq + 1) * hb**2 / Ir))

# ===== 入口テスト =====
r_s, t_s, f_s = sp.symbols('r_s t_s f_s', positive=True)
def lap_sph(F):
    return sp.diff(r_s**2 * sp.diff(F, r_s), r_s) / r_s**2 + sp.diff(sp.sin(t_s) * sp.diff(F, t_s), t_s) / (r_s**2 * sp.sin(t_s)) + sp.diff(F, f_s, 2) / (r_s**2 * sp.sin(t_s)**2)
F1 = r_s**2 * (1 - 3 * sp.cos(t_s)**2)
check("入口1(1)(2) x²+y²−2z² = r²(1 − 3cos²θ)、球座標のラプラシアン = 0 = 直交座標の値", zero((r_s * sp.sin(t_s))**2 - 2 * (r_s * sp.cos(t_s))**2 - F1) and zero(lap_sph(F1)) and (2 + 2 - 4) == 0)
check("入口1(3) ∇²e^{−r} = (1 − 2/r)e^{−r}", zero(lap_sph(sp.exp(-r_s)) - (1 - 2 / r_s) * sp.exp(-r_s)))
check("入口2(1) (1,2,0)×(0,1,3) = (6,−3,1)", list(np.cross([1, 2, 0], [0, 1, 3])) == [6, -3, 1])
X2, Y2, Z2, PX, PY, PZ = sp.symbols('X2 Y2 Z2 PX PY PZ')
Lz2 = X2 * PY - Y2 * PX
pb = lambda f_, g_: sum(sp.diff(f_, q_) * sp.diff(g_, p_) - sp.diff(f_, p_) * sp.diff(g_, q_) for q_, p_ in ((X2, PX), (Y2, PY), (Z2, PZ)))
check("入口2(2) {x, L_z} = −y、{y, L_z} = x", zero(pb(X2, Lz2) + Y2) and zero(pb(Y2, Lz2) - X2))
Uc = 8.99e9 * (1.60e-19)**2 / 5.3e-11
check("入口2(3) クーロンのエネルギー ≈ −4.3e-18 J ≈ −27 eV", rel(Uc, 4.3e-18, 0.01) and rel(Uc / 1.60e-19, 27, 0.01))
kk_ = sp.symbols('k', integer=True, nonnegative=True)
lam_ = sp.symbols('lambda')
a_k = sp.symbols('a_k')
xx_ = sp.symbols('x')
ypoly = 1 - 2 * xx_**2
check("入口3(1) λ = 2 で y = 1 − 2x² が y'' − 2xy' + 4y = 0 を満たし、漸化式 a_{k+2} = 2(k−λ)a_k/((k+1)(k+2))", zero(sp.diff(ypoly, xx_, 2) - 2 * xx_ * sp.diff(ypoly, xx_) + 4 * ypoly) and (2 * (0 - 2) / (1 * 2)) == -2 and (2 * (2 - 2)) == 0)
P2_ = (3 * xx_**2 - 1) / 2
check("入口3(2) P_2 はルジャンドルの方程式（l = 2）を満たす", zero((1 - xx_**2) * sp.diff(P2_, xx_, 2) - 2 * xx_ * sp.diff(P2_, xx_) + 6 * P2_))
check("入口3(3) ∫ r⁴e^{−2r} dr = 3/4", sp.integrate(r_s**4 * sp.exp(-2 * r_s), (r_s, 0, sp.oo)) == sp.Rational(3, 4))
Xop = sp.Function('Xop')
fq = sp.Function('f')(x)
pop = lambda g_: -I * hb * sp.diff(g_, x)
check("入口4(1) [x, p²]f = 2iℏ p f（関数にほどこして）", zero(sp.expand(x * pop(pop(fq)) - pop(pop(x * fq)) - 2 * I * hb * pop(fq))))
An_, Bn_, Cn_ = sp.symbols('A B C', commutative=False)
check("入口4(2) [A, BC] = [A,B]C + B[A,C]", sp.expand(An_ * Bn_ * Cn_ - Bn_ * Cn_ * An_ - ((An_ * Bn_ - Bn_ * An_) * Cn_ + Bn_ * (An_ * Cn_ - Cn_ * An_))) == 0)
check("入口4(3) e^{iπA} = −I（A = diag(1, −1)）", np.allclose(_expm(1j * math.pi * np.diag([1.0, -1.0])), -np.eye(2)))
check("入口5(1) rot(0, Bx, 0) = (0, 0, B)", rot(AL9) == sp.Matrix([0, 0, BB]))

# ===== 審査（第41巻）の案で入った問いと、足した検算 =====
# 第4節 確認問題4.2(4)（案 4-3）：l = 3/2 のいちばん上の関数 sin^{3/2}θ e^{3iφ/2} は、φ を1周すると −1 倍
ph4 = sp.symbols('phi4', real=True)
top32 = sp.exp(I * sp.Rational(3, 2) * ph4)
check("4 確認問題4.2(4) l = 3/2 のいちばん上の関数は φ → φ + 2π で −1 倍（1つの値に決まらない）", sp.simplify(top32.subs(ph4, ph4 + 2 * sp.pi) / top32) == -1)
# 第6・7節：⟨r⟩ = (3n² − l(l+1))a0/2（広がりの目安は n²a0。案 6-1）
def Rnl_poly(nq, l):
    kap = sp.Rational(1, nq)
    c = coeffs(kap, l)
    return sum(ci * rho_**k for k, ci in enumerate(c[:nq - l]))
okr2 = True
for nq in range(1, 5):
    for l in range(nq):
        u2 = (rho_**(l + 1) * sp.exp(-rho_ / nq) * Rnl_poly(nq, l))**2
        mean_r = sp.integrate(rho_ * u2, (rho_, 0, sp.oo)) / sp.integrate(u2, (rho_, 0, sp.oo))
        okr2 &= zero(mean_r - sp.Rational(3 * nq**2 - l * (l + 1), 2))
check("6・7 ⟨r⟩ = (3n² − l(l+1))a0/2（n ≤ 4 のすべての l）：広がりの目安は n²a0", okr2)
check("7 確認問題7.1(1) n = 2、l = 1：漸化式で c1 = 0、f は定数（R21 ∝ r e^{−r/(2a0)}）", coeffs(sp.Rational(1, 2), 1)[1] == 0)
# 第9節 確認問題9.3(1)（案 9-3）：A = (−By, 0, 0) で ψ = e^{ik_x x} g(y) → 中心 y0 = −ℏk_x/(qB) の振動子
q9, B9, m9, kx9 = sp.symbols('q B m k_x', positive=True)
yv = sp.symbols('y9', real=True)
g9 = sp.Function('g')(yv)
xv = sp.symbols('x9', real=True)
psi9 = sp.exp(I * kx9 * xv) * g9
# Ĥ = ((p_x − qA_x)² + p_y²)/(2m)、A_x = −By → p_x + qBy
px9 = lambda F: -I * hb * sp.diff(F, xv)
py9 = lambda F: -I * hb * sp.diff(F, yv)
Pix = lambda F: px9(F) + q9 * B9 * yv * F
H9 = (Pix(Pix(psi9)) + py9(py9(psi9))) / (2 * m9)
y09 = -hb * kx9 / (q9 * B9)
H9_expect = (-hb**2 / (2 * m9) * sp.diff(g9, yv, 2) + m9 * (q9 * B9 / m9)**2 * (yv - y09)**2 / 2 * g9) * sp.exp(I * kx9 * xv)
check("9 確認問題9.3(1) A = (−By, 0, 0)：Ĥ は中心 y0 = −ℏk_x/(qB)、ω_c = qB/m の振動子 → (n + 1/2)ℏω_c", zero(sp.expand(H9 - H9_expect)))
# 第10節 確認問題10.3(1)（案 10-3）：y(−ε)、x(−ε)、y(ε)、x(ε) の順で (1,0,0) → (1, ε², 0)（ε² まで）
ep = sp.symbols('epsilon')
Rx = lambda t: sp.Matrix([[1, 0, 0], [0, sp.cos(t), -sp.sin(t)], [0, sp.sin(t), sp.cos(t)]])
Ry = lambda t: sp.Matrix([[sp.cos(t), 0, sp.sin(t)], [0, 1, 0], [-sp.sin(t), 0, sp.cos(t)]])
v10 = Rx(ep) * Ry(ep) * Rx(-ep) * Ry(-ep) * sp.Matrix([1, 0, 0])
v10s = v10.applyfunc(lambda e: sp.series(e, ep, 0, 3).removeO())
check("10 確認問題10.3(1) 4つの小さな回転で (1,0,0) → (1, ε², 0)（ε² まで）＝ z 軸のまわりに ε²", zero(v10s[0] - 1) and zero(v10s[1] - ep**2) and zero(v10s[2]))
# 到達2(1)（案 F-8）：はしごの両端から l(l+1) と m = −l…l（l = 1/2〜2 の行列で L² = l(l+1)、L₊|l⟩ = 0、L₋|−l⟩ = 0）
okF8 = True
for l2 in range(1, 5):
    _, _, LxF, LyF, LzF, LpF, LmF = Lmats(l2)
    lF = sp.Rational(l2, 2)
    nF = l2 + 1
    okF8 &= (LxF**2 + LyF**2 + LzF**2 - lF * (lF + 1) * sp.eye(nF)).applyfunc(sp.simplify) == sp.zeros(nF)
    top = sp.zeros(nF, 1); top[0] = 1
    bot = sp.zeros(nF, 1); bot[nF - 1] = 1
    okF8 &= (LpF * top) == sp.zeros(nF, 1) and (LmF * bot) == sp.zeros(nF, 1)
    okF8 &= (LmF * LpF - (LxF**2 + LyF**2 + LzF**2 - LzF**2 - LzF)).applyfunc(sp.simplify) == sp.zeros(nF)
check("到達2(1) L̂₋L̂₊ = L̂² − L̂z² − ℏL̂z、上の端で L̂₊ = 0 から ℏ²l(l+1)（l = 1/2〜2）", okF8)

# ===== 到達テスト =====
lev = sorted((nx_**2 + ny_**2 + 4 * nz_**2, (nx_, ny_, nz_)) for nx_ in range(1, 8) for ny_ in range(1, 8) for nz_ in range(1, 5))
from collections import defaultdict as _dd
dd = _dd(list)
for e_, t_ in lev:
    dd[e_].append(t_)
es = sorted(dd)[:5]
check("到達1(1) 箱 L、L、L/2：E = E0(nx² + ny² + 4nz²)、低い準位 6(1)、9(2)、12(1)、14(2)", es[:4] == [6, 9, 12, 14] and [len(dd[e_]) for e_ in es[:4]] == [1, 2, 1, 2])
check("到達1(2) 21E0 は (4,1,1)、(1,4,1)、(2,1,2)、(1,2,2) の4個（2組は入れかえで移らない＝偶然の縮退）", sorted(dd[21]) == [(1, 2, 2), (1, 4, 1), (2, 1, 2), (4, 1, 1)])
Rb = 200.0
cntb = sum(int(math.floor(math.sqrt(max(Rb * Rb - i_ * i_ - j_ * j_, 0) / 4))) for i_ in range(1, 201) for j_ in range(1, 201) if i_ * i_ + j_ * j_ < Rb * Rb)
Lb, Eb, mb = sp.symbols('L_b E_b m_b', positive=True)
E0b = sp.pi**2 * hb**2 / (2 * mb * Lb**2)
check("到達1(3) N ≈ (π/12)(E/E_0)^{3/2}（R = 200 で 5% 以内）= V(2mE)^{3/2}/(6π²ℏ³)、V = L³/2", rel(cntb, math.pi / 12 * Rb**3, 0.05) and zero(sp.pi / 12 * (Eb / E0b)**sp.Rational(3, 2) - (Lb**3 / 2) * (2 * mb * Eb)**sp.Rational(3, 2) / (6 * sp.pi**2 * hb**3)))
l_, ms_, Lx1, Ly1, Lz1, Lp1, Lm1 = Lmats(2)
check("到達2(1) [L_z, L_±] = ±L_±（l = 1 の行列、ℏ = 1）", (Lz1 * Lp1 - Lp1 * Lz1 - Lp1).applyfunc(sp.simplify) == sp.zeros(3) and (Lz1 * Lm1 - Lm1 * Lz1 + Lm1).applyfunc(sp.simplify) == sp.zeros(3))
v11 = sp.Matrix([1, 0, 0])
check("到達2(2) |1,1⟩ で ⟨L_x⟩ = 0、⟨L_x²⟩ = 1/2", sp.simplify((v11.T * Lx1 * v11)[0]) == 0 and sp.simplify((v11.T * Lx1 * Lx1 * v11)[0]) == sp.Rational(1, 2))
ev = Lx1.eigenvects()
probs = {}
for val, mult, vecs in ev:
    vv_ = vecs[0] / sp.sqrt((vecs[0].H * vecs[0])[0])
    probs[sp.nsimplify(val)] = sp.simplify(abs((vv_.H * v11)[0])**2)
check("到達2(3) L_x を測ると ℏ、0、−ℏ が 1/4、1/2、1/4", probs.get(1) == sp.Rational(1, 4) and probs.get(0) == sp.Rational(1, 2) and probs.get(-1) == sp.Rational(1, 4))
Lp_d = lambda F: hb * sp.exp(I * ph) * (sp.diff(F, th) + I * sp.cot(th) * sp.diff(F, ph))
L2_d = lambda F: -hb**2 * (sp.diff(sp.sin(th) * sp.diff(F, th), th) / sp.sin(th) + sp.diff(F, ph, 2) / sp.sin(th)**2)
check("到達3(1) L_+ cosθ = −ℏ sinθ e^{iφ}", zero(Lp_d(sp.cos(th)) + hb * sp.sin(th) * sp.exp(I * ph)))
f22 = sp.sin(th)**2 * sp.exp(2 * I * ph)
check("到達3(2) L² sin²θ e^{2iφ} = 6ℏ² ×", zero(sp.simplify(L2_d(f22) - 6 * hb**2 * f22)))
c00 = sp.integrate(sp.cos(th)**2 * (1 / sp.sqrt(4 * sp.pi)) * sp.sin(th), (th, 0, sp.pi)) * 2 * sp.pi
c20 = sp.integrate(sp.cos(th)**2 * sp.sqrt(5 / (4 * sp.pi)) * (3 * sp.cos(th)**2 - 1) / 2 * sp.sin(th), (th, 0, sp.pi)) * 2 * sp.pi
nrm2 = sp.integrate(sp.cos(th)**4 * sp.sin(th), (th, 0, sp.pi)) * 2 * sp.pi
check("到達3(3) cos²θ：係数² 4π/9 と 16π/45、和 4π/5、確率 5/9 と 4/9", zero(c00**2 - 4 * sp.pi / 9) and zero(c20**2 - 16 * sp.pi / 45) and zero(nrm2 - 4 * sp.pi / 5) and zero(c00**2 / nrm2 - sp.Rational(5, 9)) and zero(c20**2 / nrm2 - sp.Rational(4, 9)))
V0min = math.pi**2 * 197**2 / (8 * 469 * 2.0**2)
check("到達4(4) V_0 の下限 ≈ 25.5 MeV（約 26 MeV）", rel(V0min, 25.5, 0.005))
# 到達4(3) 数値：しきい値の少し上で束縛状態がある
mu_, a_ = 1.0, 1.0
def has_bound(V0):
    from scipy.optimize import brentq
    g_ = lambda E: math.sqrt(2 * mu_ * (E + V0)) * a_ / math.tan(math.sqrt(2 * mu_ * (E + V0)) * a_) + math.sqrt(-2 * mu_ * E) * a_
    Es = np.linspace(-V0 + 1e-9, -1e-12, 20000)
    vals = []
    for E in Es:
        try:
            vals.append(g_(E))
        except ZeroDivisionError:
            vals.append(np.nan)
    for i_ in range(len(Es) - 1):
        if np.isfinite(vals[i_]) and np.isfinite(vals[i_ + 1]) and vals[i_] * vals[i_ + 1] < 0 and abs(vals[i_]) < 50:
            return True
    return False
thr = math.pi**2 / 8
check("到達4(3) k cot ka = −κ の解は V_0 > π²ℏ²/(8μa²) でだけある（ℏ = μ = a = 1 の数値）", (not has_bound(0.98 * thr)) and has_bound(1.05 * thr))
kk5, ll5, kp5 = sp.symbols('k l kappa', positive=True)
ratio5 = 2 * (kp5 * (kk5 + ll5 + 1) - 1) / ((kk5 + 1) * (kk5 + 2 * ll5 + 2))
check("到達5(1) 漸化式：分子が0になるのは κ = 1/(k + l + 1)（= 1/n）、終わらなければ比は 2κ/k（e^{2κρ} のふえ方）、E = −E_R/n²",
      sp.solve(sp.numer(sp.together(ratio5)), kp5) == [1 / (kk5 + ll5 + 1)] and sp.limit(ratio5 * kk5, kk5, sp.oo) == 2 * kp5)
check("到達5(2) パッシェン系列 1875 nm と 820 nm", rel(1240 / (13.6 * (1 / 9 - 1 / 16)), 1875, 0.003) and rel(1240 / (13.6 / 9), 820, 0.003))
mu207 = 207 * 1836 / (207 + 1836)
check("到達5(3) μ ≈ 186 m_e、E ≈ −2.53e3 eV、長さ ≈ 2.84e-13 m", rel(mu207, 186, 0.002) and rel(13.6 * 186, 2.53e3, 0.002) and rel(5.29e-11 / 186, 2.84e-13, 0.002))
check("到達5(4) n = 3 の縮退 1 + 3 + 5 = 9", sum(2 * l + 1 for l in range(3)) == 9)
a0s = sp.symbols('a0', positive=True)
P31 = r_s**4 * (1 - r_s / (6 * a0s))**2 * sp.exp(-2 * r_s / (3 * a0s))
crit31 = sorted(sp.solve(sp.diff(P31, r_s), r_s), key=lambda e: float(e / a0s))
check("到達6(1) 3p：r²R² は r = 6a0 で0、山は r = 3a0 と 12a0、外の山が高い",
      crit31 == [3 * a0s, 6 * a0s, 12 * a0s] and P31.subs(r_s, 6 * a0s) == 0
      and float((P31.subs(r_s, 12 * a0s) / P31.subs(r_s, 3 * a0s)).subs(a0s, 1)) > 1)
I3 = lambda n_: sp.integrate(r_s**n_ * sp.exp(-2 * r_s / (3 * a0s)), (r_s, 0, sp.oo))
check("到達6(2)(3) 3d：⟨r⟩ = 21a0/2、⟨1/r⟩ = 1/(9a0)", zero(I3(7) / I3(6) - sp.Rational(21, 2) * a0s) and zero(I3(5) / I3(6) - 1 / (9 * a0s)))
ER_ = sp.symbols('E_R', positive=True)
check("到達6(3) ⟨V⟩ = −2E_R a0⟨1/r⟩ = −2E_R/9 = 2E_3", zero(-2 * ER_ / 9 - 2 * (-ER_ / 9)))
P1s = sp.integrate(4 * r_s**2 * sp.exp(-2 * r_s), (r_s, 10, sp.oo))
check("到達6(4) P(r > 10a0) = 221e^{−20} ≈ 4.6e-7", zero(P1s - 221 * sp.exp(-20)) and rel(float(P1s), 4.6e-7, 0.01))
lv7 = Counter(nx_ + ny_ + 2 * nz_ + 2 for nx_ in range(6) for ny_ in range(6) for nz_ in range(6))
check("到達7(1) 2ℏω(1)、3ℏω(2)、4ℏω(4)", (lv7[2], lv7[3], lv7[4]) == (1, 2, 4))
mw = sp.symbols('m_w', positive=True)
V7 = mw * (x**2 + y**2 + 4 * z**2) / 2
g7 = sp.Function('g7')(x, y, z)
pj = lambda F, v_: -I * hb * sp.diff(F, v_)
Lz7 = lambda F: x * pj(F, y) - y * pj(F, x)
Lx7 = lambda F: y * pj(F, z) - z * pj(F, y)
check("到達7(2) [V, L_z] = 0、[V, L_x] = 3iℏmω² yz（mω² を m_w と書く）", zero(sp.expand(V7 * Lz7(g7) - Lz7(V7 * g7))) and zero(sp.expand(V7 * Lx7(g7) - Lx7(V7 * g7) - 3 * I * hb * mw * y * z * g7)))
gg7 = sp.exp(-(x**2 + y**2) / 2 - z**2)
al7 = sp.symbols('alpha', real=True)
Rz7 = (-I * al7 * Lz1).exp()          # Lz1 は ℏ = 1 の l = 1 の行列（基底 m = 1, 0, −1）
check("到達7(3) R̂_z(α) = e^{−iαL̂_z/ℏ} を L_z = ±ℏ の状態にほどこすと e^{∓iα} がかかる（l = 1 の行列）",
      all(sp.simplify((Rz7 * v_)[i_] - sp.exp(-I * al7 * mval) * v_[i_]) == 0 for (v_, mval) in ((sp.Matrix([1, 0, 0]), 1), (sp.Matrix([0, 0, 1]), -1)) for i_ in range(3)))
check("到達7(3) (x ± iy)g は L_z = ±ℏ の固有関数", zero(sp.simplify(Lz7((x + I * y) * gg7) - hb * (x + I * y) * gg7)) and zero(sp.simplify(Lz7((x - I * y) * gg7) + hb * (x - I * y) * gg7)))
qp8, Bp8, m8 = sp.symbols('q_8 B_8 m_8', positive=True)
psi8 = sp.Function('psi8')(x, y)
As8 = [-Bp8 * y / 2, Bp8 * x / 2]
v8 = [-I * hb * sp.diff(psi8, x) - qp8 * As8[0] * psi8, -I * hb * sp.diff(psi8, y) - qp8 * As8[1] * psi8]
H8 = (-I * hb * sp.diff(v8[0], x) - qp8 * As8[0] * v8[0] - I * hb * sp.diff(v8[1], y) - qp8 * As8[1] * v8[1]) / (2 * m8)
wc8 = qp8 * Bp8 / m8
H8b = (-hb**2 * (sp.diff(psi8, x, 2) + sp.diff(psi8, y, 2))) / (2 * m8) + m8 * wc8**2 / 8 * (x**2 + y**2) * psi8 - wc8 / 2 * (x * (-I * hb * sp.diff(psi8, y)) - y * (-I * hb * sp.diff(psi8, x)))
check("到達8(1) 対称なゲージの Ĥ = (p_x²+p_y²)/(2m) + mω_c²(x²+y²)/8 − (ω_c/2)L_z", zero(sp.expand(H8 - H8b)))
okE8 = all(((2 * nr + abs(k_) + 1) * sp.Rational(1, 2) - k_ * sp.Rational(1, 2)) == (nr + sp.Rational(1, 2) if k_ >= 0 else nr + abs(k_) + sp.Rational(1, 2)) for nr in range(4) for k_ in range(-4, 5))
check("到達8(2) E/(ℏω_c) = (2n_r + |k| + 1)/2 − k/2 = n_r + 1/2（k ≥ 0）、n_r + |k| + 1/2（k < 0）", okE8)
# 到達8(2) 数値：k = 0、n_r = 0 の関数 e^{−r²/(4ℓ²)} が Ĥ の固有関数でエネルギー ℏω_c/2
lB2_8 = hb / (qp8 * Bp8)
g80 = sp.exp(-(x**2 + y**2) / (4 * lB2_8))
H8g = (H8.subs(psi8, g80)).doit()
check("到達8(4) e^{−r²/(4ℓ_B²)} は Ĥ の固有関数で E = ℏω_c/2", zero(sp.simplify(H8g / g80 - hb * wc8 / 2)))
check("到達8(3) A − A' = ∇(−Bxy/2)", (sp.Matrix([-BB * y / 2, BB * x / 2, 0]) - sp.Matrix([0, BB * x, 0]) - sp.Matrix([sp.diff(-BB * x * y / 2, x), sp.diff(-BB * x * y / 2, y), 0])) == sp.zeros(3, 1))
rr8 = sp.symbols('rr8', positive=True)
lB = sp.symbols('ell_B', positive=True)
r2avg = sp.integrate(rr8**3 * sp.exp(-rr8**2 / (2 * lB**2)), (rr8, 0, sp.oo)) / sp.integrate(rr8 * sp.exp(-rr8**2 / (2 * lB**2)), (rr8, 0, sp.oo))
hw8 = 1.05e-34 * 1.60e-19 * 2.0 / 9.11e-31
check("到達8(4) ⟨r²⟩ = 2ℓ_B²、ℏω_c ≈ 3.7e-23 J ≈ 2.3e-4 eV、ℓ_B ≈ 1.8e-8 m、√⟨r²⟩ ≈ 2.6e-8 m", zero(r2avg - 2 * lB**2) and rel(hw8, 3.7e-23, 0.01) and rel(hw8 / 1.60e-19, 2.3e-4, 0.01) and rel(math.sqrt(1.05e-34 / (1.60e-19 * 2.0)), 1.8e-8, 0.01) and rel(math.sqrt(2 * 1.05e-34 / (1.60e-19 * 2.0)), 2.6e-8, 0.02))

print("すべて OK" if ok_all else "NG があります")
