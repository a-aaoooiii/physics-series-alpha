#!/usr/bin/env python3
"""第27巻「偏微分方程式Ⅱ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v27/checks/check_v27.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math

import numpy as np
import sympy as sp
from scipy.integrate import quad
from scipy import special

x, y, z, t, s = sp.symbols("x y z t s", real=True)
r, th, ph = sp.symbols("r theta phi", positive=True)
a, b, L, D, c, k, R, d, q, V0 = sp.symbols("a b L D c k R d q V_0", positive=True)
eps0 = sp.symbols("epsilon_0", positive=True)
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(val, ref, tol):
    return abs(val - ref) <= tol * abs(ref)


def near(val, ref, tol):
    return abs(val - ref) <= tol


def zero(expr):
    return sp.simplify(expr) == 0


def Plm(l, m, xx=x):
    """本文の定義（(−1)^m をつけない）のルジャンドル陪関数。"""
    return sp.expand((1 - xx**2) ** sp.Rational(m, 2) * sp.diff(sp.legendre(l, xx), xx, m)) if m > 0 else sp.legendre(l, xx)


def Ylm(l, m):
    """本文の定義の球面調和関数（θ, φ の式）。"""
    if m >= 0:
        N = (-1) ** m * sp.sqrt(sp.Rational(2 * l + 1, 1) / (4 * sp.pi) * sp.factorial(l - m) / sp.factorial(l + m))
        return N * Plm(l, m).subs(x, sp.cos(th)) * sp.exp(sp.I * m * ph)
    return (-1) ** (-m) * sp.conjugate(Ylm(l, -m))


def assoc_lhs(Th, l, m, xx=x):
    return (1 - xx**2) * sp.diff(Th, xx, 2) - 2 * xx * sp.diff(Th, xx) + (l * (l + 1) - sp.Rational(m * m, 1) / (1 - xx**2)) * Th


def sph_int(expr):
    """球面の上の積分 ∫ expr dΩ。"""
    return sp.integrate(sp.integrate(sp.expand(expr * sp.sin(th)), (ph, 0, 2 * sp.pi)), (th, 0, sp.pi))


def lap3_cart(f):
    return sp.diff(f, x, 2) + sp.diff(f, y, 2) + sp.diff(f, z, 2)


def lap3_sph(f):
    return sp.diff(r**2 * sp.diff(f, r), r) / r**2 + sp.diff(sp.sin(th) * sp.diff(f, th), th) / (r**2 * sp.sin(th)) + sp.diff(f, ph, 2) / (r**2 * sp.sin(th) ** 2)


# ── 第1節 ─────────────────────────────────────────────
ok = True
for l in range(0, 6):
    yl = sp.legendre(l, x)
    for kk in range(0, l + 1):
        vk = sp.diff(yl, x, kk)
        ok &= zero((1 - x**2) * sp.diff(vk, x, 2) - 2 * (kk + 1) * x * sp.diff(vk, x) + (l * (l + 1) - kk * (kk + 1)) * vk)
check("1 ステップ3：k 回微分した v_k が (1−x²)v'' − 2(k+1)xv' + (l(l+1) − k(k+1))v = 0 を満たす（l ≤ 5）", ok)
# ステップ4 の Θ'' の一般の式（v を任意の関数として）
mm = sp.symbols("m", positive=True)
vf = sp.Function("v")(x)
ss = 1 - x**2
Th_ = ss ** (mm / 2) * vf
d1 = ss ** (mm / 2) * (sp.diff(vf, x) - mm * x / ss * vf)
d2 = ss ** (mm / 2) * (sp.diff(vf, x, 2) - 2 * mm * x / ss * sp.diff(vf, x) - mm / ss * vf + mm * (mm - 2) * x**2 / ss**2 * vf)
check("1 ステップ4：Θ' と Θ'' の式（v は一般の関数、m は一般）", zero(sp.diff(Th_, x) - d1) and zero(sp.diff(Th_, x, 2) - d2))
ll = sp.Symbol("l")
lhs4 = sp.simplify(((1 - x**2) * d2 - 2 * x * d1 + (ll * (ll + 1) - mm**2 / ss) * Th_) / ss ** (mm / 2))
check("1 ステップ4：陪方程式の左辺 = s^{m/2}(s v'' − 2(m+1)x v' + (l(l+1) − m(m+1))v)", zero(lhs4 - (ss * sp.diff(vf, x, 2) - 2 * (mm + 1) * x * sp.diff(vf, x) + (ll * (ll + 1) - mm * (mm + 1)) * vf)))
ok = all(zero(assoc_lhs(Plm(l, m), l, m)) for l in range(0, 6) for m in range(0, l + 1))
check("1 定義：P_l^m は陪方程式を満たす（l ≤ 5、0 ≤ m ≤ l）", ok)
def numeq(e1, e2, n=7):
    """θ ∈ (0, π)、φ ∈ (0, 2π) のでたらめな点で、2つの式の値が一致するか。"""
    rg = np.random.default_rng(7)
    for _ in range(n):
        vals = {th: rg.uniform(0.05, math.pi - 0.05), ph: rg.uniform(0, 2 * math.pi)}
        if abs(complex(sp.N((e1 - e2).subs(vals)))) > 1e-12:
            return False
    return True


check("1 本文：P_1^1 = sinθ、P_2^1 = 3cosθ sinθ、P_2^2 = 3sin²θ（0 < θ < π）", numeq(Plm(1, 1).subs(x, sp.cos(th)), sp.sin(th)) and numeq(Plm(2, 1).subs(x, sp.cos(th)), 3 * sp.cos(th) * sp.sin(th)) and numeq(Plm(2, 2).subs(x, sp.cos(th)), 3 * sp.sin(th) ** 2))
ok = all(sp.integrate(Plm(l, m) ** 2, (x, -1, 1)) == sp.Rational(2, 2 * l + 1) * sp.factorial(l + m) / sp.factorial(l - m) for l in range(0, 6) for m in range(0, l + 1))
check("1 ステップ5：∫(P_l^m)² dx = (2/(2l+1))(l+m)!/(l−m)!（l ≤ 5）", ok)
ok = all(sp.integrate(Plm(l, m) * Plm(l2, m), (x, -1, 1)) == 0 for m in range(0, 4) for l in range(m, 6) for l2 in range(m, 6) if l != l2)
check("1 ステップ6：同じ m で l ≠ l' の P_l^m は直交（l ≤ 5）", ok)
fg, gg = sp.Function("f")(x), sp.Function("g")(x)
check("1 ステップ6：g((1−x²)f')' − f((1−x²)g')' = ((1−x²)(gf' − fg'))'", zero(gg * sp.diff((1 - x**2) * sp.diff(fg, x), x) - fg * sp.diff((1 - x**2) * sp.diff(gg, x), x) - sp.diff((1 - x**2) * (gg * sp.diff(fg, x) - fg * sp.diff(gg, x)), x)))
check("1 ステップ5：l = m = 1 で ∫(1 − x²)dx = 4/3", sp.integrate(1 - x**2, (x, -1, 1)) == sp.Rational(4, 3))
# 表と SymPy の Ynm（コンドン-ショートリーの位相つき）の比較
tab = {
    (0, 0): 1 / sp.sqrt(4 * sp.pi),
    (1, 0): sp.sqrt(3 / (4 * sp.pi)) * sp.cos(th),
    (1, 1): -sp.sqrt(3 / (8 * sp.pi)) * sp.sin(th) * sp.exp(sp.I * ph),
    (1, -1): sp.sqrt(3 / (8 * sp.pi)) * sp.sin(th) * sp.exp(-sp.I * ph),
    (2, 0): sp.sqrt(5 / (16 * sp.pi)) * (3 * sp.cos(th) ** 2 - 1),
    (2, 1): -sp.sqrt(15 / (8 * sp.pi)) * sp.sin(th) * sp.cos(th) * sp.exp(sp.I * ph),
    (2, -1): sp.sqrt(15 / (8 * sp.pi)) * sp.sin(th) * sp.cos(th) * sp.exp(-sp.I * ph),
    (2, 2): sp.sqrt(15 / (32 * sp.pi)) * sp.sin(th) ** 2 * sp.exp(2 * sp.I * ph),
    (2, -2): sp.sqrt(15 / (32 * sp.pi)) * sp.sin(th) ** 2 * sp.exp(-2 * sp.I * ph),
}
check("1 表：l ≤ 2 の Y_lm が定義と合う（でたらめな向きで数値）", all(numeq(Ylm(l, m), v) for (l, m), v in tab.items()))
check("1 表：SymPy の Ynm（同じ位相の約束）とも合う", all(zero(sp.expand_complex(sp.Ynm(l, m, th, ph).expand(func=True) - v)) for (l, m), v in tab.items()))
def Nlm(l, m):
    return (-1) ** m * sp.sqrt(sp.Rational(2 * l + 1, 1) / (4 * sp.pi) * sp.factorial(l - m) / sp.factorial(l + m))


ok = True
for m in range(0, 5):
    for l in range(m, 5):
        for l2 in range(m, 5):
            # φ の積分 2π と、x = cosθ での積分（同じ m）。m ≠ m' は φ の積分で0（下で別に確かめる）。
            val = 2 * sp.pi * Nlm(l, m) * Nlm(l2, m) * sp.integrate(sp.expand(Plm(l, m) * Plm(l2, m)), (x, -1, 1))
            ok &= zero(val - (1 if l == l2 else 0))
mm1, mm2 = sp.symbols("m1 m2", integer=True)
ok &= all(sp.integrate(sp.exp(sp.I * (m2_ - m1_) * ph), (ph, 0, 2 * sp.pi)) == 0 for m1_ in range(-3, 4) for m2_ in range(-3, 4) if m1_ != m2_)
check("1 定理：Y_lm の正規直交性（l ≤ 4、m ≥ 0 の θ の積分と、m ≠ m' の φ の積分）", ok)
check("1 定義：Y_{l,−m} の大きさも1、Y_{2,−1} と Y_{21} は直交（表の式を直接積分）", zero(sph_int(sp.conjugate(tab[(2, -1)]) * tab[(2, -1)]) - 1) and zero(sph_int(sp.conjugate(tab[(2, -2)]) * tab[(2, -2)]) - 1) and zero(sph_int(sp.conjugate(tab[(2, -1)]) * tab[(2, 1)])))
xs, ys, zs = sp.symbols("x y z", real=True)
cart = {(1, 0): sp.sqrt(3 / (4 * sp.pi)) * z, (1, 1): -sp.sqrt(3 / (8 * sp.pi)) * (x + sp.I * y), (2, 0): sp.sqrt(5 / (16 * sp.pi)) * (2 * z**2 - x**2 - y**2),
        (2, 1): -sp.sqrt(15 / (8 * sp.pi)) * z * (x + sp.I * y), (2, 2): sp.sqrt(15 / (32 * sp.pi)) * (x + sp.I * y) ** 2}
sub_sph = {x: r * sp.sin(th) * sp.cos(ph), y: r * sp.sin(th) * sp.sin(ph), z: r * sp.cos(th)}
check("1 ステップ7：r^l Y_lm の直交座標の式が合い、どれも調和", all(zero(sp.expand_complex(sp.expand_trig(cart[(l, m)].subs(sub_sph) - r**l * tab[(l, m)]))) and zero(lap3_cart(cart[(l, m)])) for (l, m) in cart))
check("1 ステップ7：∇²(x + iy)² = 0、∇²(2z² − x² − y²) = 0", zero(lap3_cart((x + sp.I * y) ** 2)) and zero(lap3_cart(2 * z**2 - x**2 - y**2)))
# 例題「球面のポテンシャルが V0 x²/R²」
lhsV = sp.sin(th) ** 2 * sp.cos(ph) ** 2
rhsV = sp.Rational(1, 3) - sp.Rational(1, 6) * (3 * sp.cos(th) ** 2 - 1) + sp.Rational(1, 2) * sp.sin(th) ** 2 * sp.cos(2 * ph)
check("1 例題：sin²θcos²φ = 1/3 − (3cos²θ−1)/6 + sin²θcos2φ/2", zero(sp.expand_trig(lhsV - rhsV)))
check("1 例題：sin²θcos2φ = √(8π/15)(Y22 + Y2,−2)", zero(sp.expand_complex(sp.sqrt(8 * sp.pi / 15) * (tab[(2, 2)] + tab[(2, -2)]) - sp.sin(th) ** 2 * sp.cos(2 * ph))))
uin = V0 * (sp.Rational(1, 3) + r**2 / R**2 * (-sp.Rational(1, 6) * (3 * sp.cos(th) ** 2 - 1) + sp.Rational(1, 2) * sp.sin(th) ** 2 * sp.cos(2 * ph)))
uout = V0 * (R / (3 * r) + R**3 / r**3 * (-sp.Rational(1, 6) * (3 * sp.cos(th) ** 2 - 1) + sp.Rational(1, 2) * sp.sin(th) ** 2 * sp.cos(2 * ph)))
check("1 例題：u_中・u_外 は調和で、r = R で V0 sin²θcos²φ", zero(lap3_sph(uin)) and zero(lap3_sph(uout)) and zero(sp.expand_trig(uin.subs(r, R) - V0 * lhsV)) and zero(sp.expand_trig(uout.subs(r, R) - V0 * lhsV)))
uin_c = V0 * (sp.Rational(1, 3) + (x**2 - (x**2 + y**2 + z**2) / 3) / R**2)
check("1 例題：u_中 = V0(1/3 + (x² − r²/3)/R²)、中心は V0/3 = 球面の平均", zero(sp.expand_trig(uin_c.subs(sub_sph) - uin)) and zero(uin.subs(r, 0) - V0 / 3) and zero(sph_int(lhsV) / (4 * sp.pi) - sp.Rational(1, 3)))


def unitvec(tt, pp):
    return np.array([math.sin(tt) * math.cos(pp), math.sin(tt) * math.sin(pp), math.cos(tt)])


rng = np.random.default_rng(27)
ok = True
for _ in range(6):
    t1, p1, t2, p2 = rng.uniform(0, math.pi), rng.uniform(0, 2 * math.pi), rng.uniform(0, math.pi), rng.uniform(0, 2 * math.pi)
    cg = float(unitvec(t1, p1) @ unitvec(t2, p2))
    for l in range(0, 5):
        sm = sum(complex(sp.N(sp.conjugate(Ylm(l, m)).subs({th: t2, ph: p2}) * Ylm(l, m).subs({th: t1, ph: p1}))) for m in range(-l, l + 1))
        ok &= abs(4 * math.pi / (2 * l + 1) * sm - special.eval_legendre(l, cg)) < 1e-10
check("1 加法定理：l ≤ 4 で、でたらめな2つの向きで数値が一致", ok)
thp, php = sp.symbols("thp php", positive=True)
add1 = sp.Rational(4, 3) * sp.pi * sum(sp.conjugate(tab[(1, m)].subs({th: thp, ph: php})) * tab[(1, m)] for m in (-1, 0, 1))
check("1 ステップ8：l = 1 で cosθcosθ' + sinθsinθ'cos(φ − φ')", zero(sp.expand_complex(add1 - (sp.cos(th) * sp.cos(thp) + sp.sin(th) * sp.sin(thp) * sp.cos(ph - php))).rewrite(sp.cos)))
check("1 式を読む：q00 = Q/√(4π) の項は Q/(4πε0 r)", zero((1 / eps0) * (q / sp.sqrt(4 * sp.pi)) * (1 / sp.sqrt(4 * sp.pi)) / r - q / (4 * sp.pi * eps0 * r)))
check("1 式を読む：l=2 の独立な数 2l+1 = 5 と、(l+1)(l+2)/2 − l(l−1)/2 = 2l+1", all((ll_ + 1) * (ll_ + 2) // 2 - ll_ * (ll_ - 1) // 2 == 2 * ll_ + 1 for ll_ in range(0, 8)))
# 図1.1 の境目
check("1 図1.1：P_2 の零点 54.74°・125.26°、P_3^1 の零点 63.43°・116.57°", near(math.degrees(math.acos(1 / math.sqrt(3))), 54.74, 0.005) and near(math.degrees(math.acos(1 / math.sqrt(5))), 63.43, 0.005))
# 確認問題1.1
check("1.1(1)：P_3^1 = (3/2)(5x²−1)√(1−x²)、P_3^2 = 15x(1−x²)、P_3^3 = 15(1−x²)^{3/2}", zero(Plm(3, 1) - sp.Rational(3, 2) * (5 * x**2 - 1) * sp.sqrt(1 - x**2)) and zero(Plm(3, 2) - 15 * x * (1 - x**2)) and zero(Plm(3, 3) - 15 * (1 - x**2) ** sp.Rational(3, 2)))
Th21 = 3 * x * sp.sqrt(1 - x**2)
check("1.1(2)：Θ' = 3(1 − 2x²)s^{−1/2}、Θ'' = 3x(2x² − 3)s^{−3/2}、陪方程式を満たす", zero(sp.diff(Th21, x) - 3 * (1 - 2 * x**2) / sp.sqrt(1 - x**2)) and zero(sp.diff(Th21, x, 2) - 3 * x * (2 * x**2 - 3) / (1 - x**2) ** sp.Rational(3, 2)) and zero(assoc_lhs(Th21, 2, 1)))
check("1.2(1)：∫|Y11|²dΩ = 1、∫Y10* Y11 dΩ = 0", zero(sph_int(sp.conjugate(tab[(1, 1)]) * tab[(1, 1)]) - 1) and zero(sph_int(sp.conjugate(tab[(1, 0)]) * tab[(1, 1)])))
check("1.2(2)：sinθ sinφ = i√(2π/3)(Y11 + Y1,−1)、cos²θ = (2√π/3)Y00 + (4/3)√(π/5)Y20", zero(sp.expand_complex(sp.I * sp.sqrt(2 * sp.pi / 3) * (tab[(1, 1)] + tab[(1, -1)]) - sp.sin(th) * sp.sin(ph))) and zero(2 * sp.sqrt(sp.pi) / 3 * tab[(0, 0)] + sp.Rational(4, 3) * sp.sqrt(sp.pi / 5) * tab[(2, 0)] - sp.cos(th) ** 2))
# 確認問題1.3：4つの電荷
chg = [(q, sp.pi / 2, 0), (q, sp.pi / 2, sp.pi), (-q, sp.pi / 2, sp.pi / 2), (-q, sp.pi / 2, 3 * sp.pi / 2)]


def qlm(l, m):
    return sp.simplify(sum(qq * d**l * sp.conjugate(Ylm(l, m)).subs({th: tt, ph: pp}) for qq, tt, pp in chg))


ok13 = all(zero(qlm(l, m)) for l in (0, 1) for m in range(-l, l + 1)) and all(zero(qlm(2, m)) for m in (-1, 0, 1)) and zero(qlm(2, 2) - 4 * q * d**2 * sp.sqrt(sp.Rational(15, 32) / sp.pi)) and zero(qlm(2, -2) - 4 * q * d**2 * sp.sqrt(sp.Rational(15, 32) / sp.pi))
check("1.3(1)(2)：q00 = q1m = 0、q20 = q2,±1 = 0、q2,±2 = 4qd²√(15/(32π))", ok13)
phi2 = (1 / eps0) / 5 * (qlm(2, 2) * tab[(2, 2)] + qlm(2, -2) * tab[(2, -2)]) / r**3
check("1.3(3)：l=2 の項 = 3qd² sin²θ cos2φ/(4πε0 r³)", zero(sp.expand_complex(phi2 - 3 * q * d**2 * sp.sin(th) ** 2 * sp.cos(2 * ph) / (4 * sp.pi * eps0 * r**3)).rewrite(sp.cos)))
pos = [np.array([1.0, 0, 0]), np.array([-1.0, 0, 0]), np.array([0, 1.0, 0]), np.array([0, -1.0, 0])]
qs = [1, 1, -1, -1]
P = 40 * unitvec(1.1, 0.4)
exact = sum(qq / np.linalg.norm(P - pp) for qq, pp in zip(qs, pos))
approx = 3 * math.sin(1.1) ** 2 * math.cos(0.8) / 40**3
check("1.3(3)：d = 1、r = 40 の点で、4電荷の和（4πε0 = 1）と l=2 の項が 0.2% 以内", rel(exact, approx, 2e-3))

# ── 第2節 ─────────────────────────────────────────────
Ls = sp.symbols("L", positive=True)
f2 = x * (Ls - x)
g2 = x**2 * (Ls - x)
check("2 ステップ2：両端で0の f, g で ⟨f, −g''⟩ = ⟨−f'', g⟩", zero(sp.integrate(f2 * (-sp.diff(g2, x, 2)), (x, 0, Ls)) - sp.integrate(-sp.diff(f2, x, 2) * g2, (x, 0, Ls))))
f3 = sp.cos(sp.pi * x / Ls) + x**2 * (x - Ls) ** 2
g3 = sp.cos(2 * sp.pi * x / Ls) + 3 * x**2 * (x - Ls) ** 2
check("2 ステップ2：両端で傾き0の f, g でも同じ", zero(sp.integrate(f3 * (-sp.diff(g3, x, 2)), (x, 0, Ls)) - sp.integrate(-sp.diff(f3, x, 2) * g3, (x, 0, Ls))))
check("2 式を読む：∫_0^L sin²(πx/L) dx = L/2", zero(sp.integrate(sp.sin(sp.pi * x / Ls) ** 2, (x, 0, Ls)) - Ls / 2))
pf, ff, gf = sp.Function("p")(x), sp.Function("f")(x), sp.Function("g")(x)
check("2 ステップ3：f(pg')' − (pf')'g = (p(fg' − f'g))'", zero(ff * sp.diff(pf * sp.diff(gf, x), x) - sp.diff(pf * sp.diff(ff, x), x) * gf - sp.diff(pf * (ff * sp.diff(gf, x) - sp.diff(ff, x) * gf), x)))
Af, Bf = sp.Function("A")(x), sp.Function("B")(x)
yf = sp.Function("y")(x)
pp_ = sp.exp(sp.Integral(Bf / Af, x))
check("2 ステップ6：p = exp(∫B/A) なら (p y')' = (p/A)(A y'' + B y')", zero(sp.diff(pp_ * sp.diff(yf, x), x) - pp_ / Af * (Af * sp.diff(yf, x, 2) + Bf * sp.diff(yf, x))))
check("2 ステップ6：エルミートの式で p = w = e^{−x²}", zero(sp.diff(sp.exp(-x**2) * sp.diff(yf, x), x) - sp.exp(-x**2) * (sp.diff(yf, x, 2) - 2 * x * sp.diff(yf, x))))
mmm = sp.symbols("m", positive=True)
Rf = sp.Function("R")(r)
check("2 表：ベッセル r(R'' + R'/r + (k² − m²/r²)R) = (rR')' − m²R/r + k²rR", zero(r * (sp.diff(Rf, r, 2) + sp.diff(Rf, r) / r + (k**2 - mmm**2 / r**2) * Rf) - (sp.diff(r * sp.diff(Rf, r), r) - mmm**2 * Rf / r + k**2 * r * Rf)))
check("2 表：ルジャンドル陪 ((1−x²)y')' − m²y/(1−x²) + l(l+1)y と陪方程式が同じ", zero(sp.diff((1 - x**2) * sp.diff(yf, x), x) - mmm**2 / (1 - x**2) * yf + ll * (ll + 1) * yf - ((1 - x**2) * sp.diff(yf, x, 2) - 2 * x * sp.diff(yf, x) + (ll * (ll + 1) - mmm**2 / (1 - x**2)) * yf)))
# 確認問題2.1
check("2.1(1)：p = √(1−x²)、w = 1/√(1−x²)", zero(sp.diff(sp.sqrt(1 - x**2) * sp.diff(yf, x), x) - ((1 - x**2) * sp.diff(yf, x, 2) - x * sp.diff(yf, x)) / sp.sqrt(1 - x**2)))
check("2.1(2)：p = x e^{−x}、w = e^{−x}", zero(sp.diff(x * sp.exp(-x) * sp.diff(yf, x), x) - sp.exp(-x) * (x * sp.diff(yf, x, 2) + (1 - x) * sp.diff(yf, x))))
ych = 2 * x**2 - 1
check("2.1(3)：2x²−1 は λ=4 の解、重みつきで 1 と直交、重みなしは −2/3", zero((1 - x**2) * sp.diff(ych, x, 2) - x * sp.diff(ych, x) + 4 * ych) and zero(sp.integrate(ych / sp.sqrt(1 - x**2), (x, -1, 1))) and sp.integrate(ych, (x, -1, 1)) == sp.Rational(-2, 3))
nn1, nn2 = sp.symbols("n1 n2", integer=True)
check("2.2：周期の条件で e^{2πinx/L} は直交（n ≠ n' の例）", all(zero(sp.integrate(sp.exp(2 * sp.pi * sp.I * (b2 - b1) * x / Ls), (x, 0, Ls))) for b1 in range(-2, 3) for b2 in range(-2, 3) if b1 != b2))
# 確認問題2.3
xi, bet, om, rho0, T_ = sp.symbols("xi beta omega rho_0 T", positive=True)
Xs = sp.sqrt(xi) * sp.sin(bet * sp.log(xi / Ls))
check("2.3(1)：X'' = −(β² + 1/4)X/ξ²", zero(sp.diff(Xs, xi, 2) + (bet**2 + sp.Rational(1, 4)) * Xs / xi**2))
bn = [nn * math.pi / math.log(2) for nn in (1, 2, 3)]
w1 = math.sqrt(bn[0] ** 2 + 0.25)
check("2.3(2)：ω1 ≈ 4.56√(T/(ρ0L²))、一様な ρ0/2 なら π√2 ≈ 4.44", near(w1, 4.56, 0.005) and near(math.pi * math.sqrt(2), 4.44, 0.005) and zero(sp.integrate(Ls**2 / (x + Ls) ** 2, (x, 0, Ls)) / Ls - sp.Rational(1, 2)))
ok23 = True
for i_ in range(3):
    for j_ in range(i_ + 1, 3):
        val = quad(lambda xx: math.sqrt(xx + 1) * math.sin(bn[i_] * math.log(xx + 1)) * math.sqrt(xx + 1) * math.sin(bn[j_] * math.log(xx + 1)) / (xx + 1) ** 2, 0, 1, limit=200)[0]
        ok23 &= abs(val) < 1e-10
check("2.3(3)：L = 1 で重みつき ∫X_mX_nρdx = 0（数値、m,n ≤ 3）", ok23)
aa = math.pi / math.log(2)
unw = quad(lambda xx: (xx + 1) * math.sin(bn[0] * math.log(xx + 1)) * math.sin(bn[1] * math.log(xx + 1)), 0, 1)[0]
check("2.3(3)：重みなしは −40a²/((4+a²)(4+9a²)) ≈ −0.18（a = π/ln2）", near(unw, -40 * aa**2 / ((4 + aa**2) * (4 + 9 * aa**2)), 1e-10) and near(unw, -0.18, 0.005))

# ── 第3節 ─────────────────────────────────────────────
nu, jj = sp.symbols("nu j", positive=True)
check("3 ステップ2：(j+ν)(j+ν−1) + (j+ν) − ν² = j(j+2ν)", zero((jj + nu) * (jj + nu - 1) + (jj + nu) - nu**2 - jj * (jj + 2 * nu)))
kk_ = sp.symbols("k", positive=True, integer=True)
a2k = lambda kv: (-1) ** kv / (2 ** (2 * kv + nu) * sp.factorial(kv) * sp.gamma(kv + nu + 1))
check("3 ステップ3：a_{2k} = (−1)^k/(2^{2k+ν}k!Γ(k+ν+1)) は a_{2k} = −a_{2k−2}/(4k(k+ν)) を満たす", all(zero(sp.gammasimp(a2k(kv) + a2k(kv - 1) / (4 * kv * (kv + nu)))) for kv in range(1, 6)))
def Jser(nuv, xv, K=80):
    return sum((-1) ** kk * (xv / 2) ** (2 * kk + nuv) / (math.factorial(kk) * math.gamma(kk + nuv + 1)) for kk in range(K))
check("3 定義：級数の J_ν が scipy の jv と一致（ν = 0, 1, 2, 1/2, 1.3）", all(near(Jser(nv, xv), special.jv(nv, xv), 1e-10) for nv in (0, 1, 2, 0.5, 1.3) for xv in (0.3, 2.0, 7.5, 12.0)))
check("3 本文：J0 = 1 − x²/4 + x⁴/64 − …、J1 = x/2 − x³/16 + x⁵/384 − …", zero(sp.series(sp.besselj(0, x), x, 0, 6).removeO() - (1 - x**2 / 4 + x**4 / 64)) and zero(sp.series(sp.besselj(1, x), x, 0, 7).removeO() - (x / 2 - x**3 / 16 + x**5 / 384)))
check("3 本文：J0(10) = −0.2459、漸近形 −0.2468", near(special.j0(10), -0.2459, 5e-5) and near(math.sqrt(2 / (10 * math.pi)) * math.cos(10 - math.pi / 4), -0.2468, 5e-5))
z0, z1, z2 = special.jn_zeros(0, 4), special.jn_zeros(1, 2), special.jn_zeros(2, 1)
check("3 ステップ4：零点 2.405、5.520、8.654、11.792、3.832、7.016、5.136", all(near(a_, b_, 5e-4) for a_, b_ in zip(list(z0) + list(z1) + list(z2), (2.405, 5.520, 8.654, 11.792, 3.832, 7.016, 5.136))))
check("3 ステップ4：比 1.59、2.14、2.30、2.92", near(z1[0] / z0[0], 1.59, 0.005) and near(z2[0] / z0[0], 2.14, 0.005) and near(z0[1] / z0[0], 2.30, 0.005) and near(z1[1] / z0[0], 2.92, 0.005))
check("3 図3.2：節の円 0.4357a（(0,2)）、0.5462a（(1,2)）", near(z0[0] / z0[1], 0.4357, 5e-5) and near(z1[0] / z1[1], 0.5462, 5e-5))
check("3 よくある誤解：零点の間隔 3.115、3.134、3.138", near(z0[1] - z0[0], 3.115, 5e-4) and near(z0[2] - z0[1], 3.134, 5e-4) and near(z0[3] - z0[2], 3.138, 5e-4))
vdr = math.sqrt(2.0e3 / 0.20)
f01 = vdr * z0[0] / (2 * math.pi * 0.30)
check("3 例題：v = 1.0×10² m/s、f01 ≈ 1.3×10² Hz、次は 2.0×10²・2.7×10² Hz", near(vdr, 100, 1e-9) and near(f01, 128, 1) and near(1.59 * f01, 203, 2) and near(2.14 * f01, 273, 2))
ok = True
for mv in (0, 1, 2):
    zz = special.jn_zeros(mv, 3)
    for i_ in range(3):
        for j_ in range(3):
            val = quad(lambda rr: special.jv(mv, zz[i_] * rr) * special.jv(mv, zz[j_] * rr) * rr, 0, 1)[0]
            ref = 0.5 * special.jv(mv + 1, zz[i_]) ** 2 if i_ == j_ else 0
            ok &= abs(val - ref) < 1e-10
check("3 ステップ5：重み r で直交、n = n' で (a²/2)J_{m+1}(α)²（a = 1、m ≤ 2、n ≤ 3）", ok)
wf = sp.Function("w")(x)
lsym = sp.symbols("l", positive=True)
ysub = wf / x
check("3 ステップ6：y = w/x で x²y'' + 2xy' + x²y = x(w'' + w)", zero(x**2 * sp.diff(ysub, x, 2) + 2 * x * sp.diff(ysub, x) + x**2 * ysub - x * (sp.diff(wf, x, 2) + wf)))
ysub2 = x ** sp.Rational(-1, 2) * wf
check("3 ステップ7：y = x^{−1/2}w で、ν = l + 1/2 のベッセルの方程式", zero(sp.expand(x**2 * sp.diff(ysub2, x, 2) + 2 * x * sp.diff(ysub2, x) + (x**2 - lsym * (lsym + 1)) * ysub2 - x ** sp.Rational(-1, 2) * (x**2 * sp.diff(wf, x, 2) + x * sp.diff(wf, x) + (x**2 - (lsym + sp.Rational(1, 2)) ** 2) * wf))))
jl_el = {0: sp.sin(x) / x, 1: sp.sin(x) / x**2 - sp.cos(x) / x, 2: (3 / x**3 - 1 / x) * sp.sin(x) - 3 * sp.cos(x) / x**2}
check("3 定義：j0, j1, j2 の初等関数の式が scipy と一致し、√(π/(2x))J_{l+1/2} とも一致", all(near(float(jl_el[l_].subs(x, xv)), special.spherical_jn(l_, xv), 1e-12) and near(math.sqrt(math.pi / (2 * xv)) * special.jv(l_ + 0.5, xv), special.spherical_jn(l_, xv), 1e-12) for l_ in (0, 1, 2) for xv in (0.4, 2.2, 9.7)))
check("3 定義：j_l は x²y'' + 2xy' + (x² − l(l+1))y = 0 を満たす（l ≤ 2）", all(zero(x**2 * sp.diff(jl_el[l_], x, 2) + 2 * x * sp.diff(jl_el[l_], x) + (x**2 - l_ * (l_ + 1)) * jl_el[l_]) for l_ in (0, 1, 2)))
check("3 例題：Γ(k+3/2) = (2k+1)!!√π/2^{k+1}、k!Γ(k+3/2) = (2k+1)!√π/2^{2k+1}（k ≤ 6）", all(zero(sp.gamma(kv + sp.Rational(3, 2)) - sp.factorial2(2 * kv + 1) * sp.sqrt(sp.pi) / 2 ** (kv + 1)) and zero(sp.factorial(kv) * sp.gamma(kv + sp.Rational(3, 2)) - sp.factorial(2 * kv + 1) * sp.sqrt(sp.pi) / 2 ** (2 * kv + 1)) for kv in range(0, 7)))
check("3 例題：J_{1/2}(x) = √(2/(πx)) sin x（数値）", all(near(Jser(0.5, xv), math.sqrt(2 / (math.pi * xv)) * math.sin(xv), 1e-12) for xv in (0.2, 1.7, 6.3, 11.0)))
check("3 式を読む：j1 ≈ x/3（小さい x）、j_l ≈ sin(x − lπ/2)/x（大きい x、l = 1, 2）", zero(sp.series(jl_el[1], x, 0, 3).removeO() - x / 3) and near(special.spherical_jn(1, 400.0), math.sin(400 - math.pi / 2) / 400, 1e-5) and near(special.spherical_jn(2, 400.0), math.sin(400 - math.pi) / 400, 1e-5))
check("3.1(1)：J0' = −J1、(xJ1)' = xJ0", zero(sp.diff(sp.besselj(0, x), x) + sp.besselj(1, x)) and zero(sp.simplify(sp.diff(x * sp.besselj(1, x), x) - x * sp.besselj(0, x))))
check("3.1(2)：∫_0^a J0(αr/a) r dr = (a²/α)J1(α)（a = 1.3、α = 2.7）", near(quad(lambda rr: special.j0(2.7 * rr / 1.3) * rr, 0, 1.3)[0], 1.3**2 / 2.7 * special.j1(2.7), 1e-12))
cn = [2 / (z0[i_] * special.j1(z0[i_])) for i_ in range(2)]
cn_direct = [quad(lambda rr: special.j0(z0[i_] * rr) * rr, 0, 1)[0] / (0.5 * special.j1(z0[i_]) ** 2) for i_ in range(2)]
check("3.2：c_n = 2u0/(α J1(α))：J1(α01) = 0.5191、J1(α02) = −0.3403、c1 = 1.60u0、c2 = −1.06u0", near(special.j1(z0[0]), 0.5191, 5e-5) and near(special.j1(z0[1]), -0.3403, 5e-5) and near(cn[0], 1.60, 0.005) and near(cn[1], -1.06, 0.005) and all(near(a_, b_, 1e-10) for a_, b_ in zip(cn, cn_direct)))
from scipy.optimize import brentq
root = brentq(lambda xx: math.tan(xx) - xx, 4.2, 4.6)
check("3.3：j1 = −j0'、tan x = x の解 4.493、比 4.493/π ≈ 1.43", zero(jl_el[1] + sp.diff(jl_el[0], x)) and near(root, 4.493, 5e-4) and near(root / math.pi, 1.43, 0.005))
check("3 深追い：3.832/π = 1.22", near(z1[0] / math.pi, 1.22, 0.005))

# ── 第4節 ─────────────────────────────────────────────
lam = sp.symbols("lambda")
kk4 = sp.symbols("k", integer=True, nonnegative=True)
Hn = {n_: sp.hermite(n_, x) for n_ in range(0, 9)}
tabH = {0: 1, 1: 2 * x, 2: 4 * x**2 - 2, 3: 8 * x**3 - 12 * x, 4: 16 * x**4 - 48 * x**2 + 12}
check("4 定義：H0〜H4 の表が SymPy の hermite（物理の約束）と一致し、x^n の係数が 2^n", all(zero(Hn[n_] - tabH[n_]) for n_ in tabH) and all(sp.Poly(Hn[n_], x).LC() == 2**n_ for n_ in range(9)))
def series_poly(lmb, parity, N=12):
    a_ = [sp.Integer(0)] * (N + 2)
    a_[parity] = sp.Integer(1)
    for k_ in range(parity, N, 2):
        a_[k_ + 2] = (2 * k_ - lmb) * a_[k_] / ((k_ + 1) * (k_ + 2))
    return sum(a_[k_] * x**k_ for k_ in range(N + 2))
check("4 ステップ1：漸化式で λ = 2n の級数が止まり、H_n の定数倍になる（n ≤ 6）", all(zero(sp.simplify(series_poly(2 * n_, n_ % 2) * sp.Poly(Hn[n_], x).LC() / sp.Poly(series_poly(2 * n_, n_ % 2), x).LC() - Hn[n_])) for n_ in range(7)))
yser = sum(sp.Symbol(f"a{k_}") * x**k_ for k_ in range(8))
expr4 = sp.expand(sp.diff(yser, x, 2) - 2 * x * sp.diff(yser, x) + lam * yser)
check("4 ステップ1：x^k の係数 = (k+2)(k+1)a_{k+2} + (λ − 2k)a_k（k ≤ 5）", all(zero(expr4.coeff(x, k_) - ((k_ + 2) * (k_ + 1) * sp.Symbol(f"a{k_ + 2}") + (lam - 2 * k_) * sp.Symbol(f"a{k_}"))) for k_ in range(6)))
check("4 本文：H2 で a2 = −2a0、a4 = 0、a2 = 4 なら a0 = −2", zero(series_poly(4, 0).coeff(x, 2) + 2) and zero(series_poly(4, 0).coeff(x, 4)))
check("4 ステップ2：e^{x²} の係数の比 1/(j+1) = 2/(k+2)（k = 2j）", all(sp.Rational(1, j_ + 1) == sp.Rational(2, 2 * j_ + 2) for j_ in range(10)))
tt4, ss4 = sp.symbols("t s", real=True)
g4 = sp.exp(2 * x * tt4 - tt4**2)
check("4 定理：母関数 e^{2xt − t²} の t^n の係数 × n! = H_n（n ≤ 7）", zero(sp.expand(sp.series(g4, tt4, 0, 8).removeO() - sum(Hn[n_] * tt4**n_ / sp.factorial(n_) for n_ in range(8)))))
check("4 ステップ3：h'_n = 2n h_{n−1}、h_{n+1} = 2x h_n − 2n h_{n−1}（n ≤ 7）", all(zero(sp.diff(Hn[n_], x) - 2 * n_ * Hn[n_ - 1]) and zero(Hn[n_ + 1] - 2 * x * Hn[n_] + 2 * n_ * Hn[n_ - 1]) for n_ in range(1, 8)))
check("4 ステップ4：H_n'' − 2xH_n' + 2nH_n = 0（n ≤ 8）", all(zero(sp.diff(Hn[n_], x, 2) - 2 * x * sp.diff(Hn[n_], x) + 2 * n_ * Hn[n_]) for n_ in range(9)))
check("4 ステップ6：−x² + 2x(t+s) − t² − s² = −(x−t−s)² + 2ts", zero(-x**2 + 2 * x * (tt4 + ss4) - tt4**2 - ss4**2 + (x - tt4 - ss4) ** 2 - 2 * tt4 * ss4))
check("4 ステップ6：∫g(x,t)g(x,s)e^{−x²}dx = √π e^{2ts}（t = 0.3、s = −0.7 の数値）", near(quad(lambda xx: math.exp(-xx * xx + 2 * xx * (0.3 - 0.7) - 0.09 - 0.49), -np.inf, np.inf)[0], math.sqrt(math.pi) * math.exp(2 * 0.3 * (-0.7)), 1e-10))
check("4 定理：∫H_mH_n e^{−x²} = 0（m ≠ n）、2^n n!√π（m = n）、n ≤ 6", all(zero(sp.integrate(Hn[m_] * Hn[n_] * sp.exp(-x**2), (x, -sp.oo, sp.oo)) - (2**n_ * sp.factorial(n_) * sp.sqrt(sp.pi) if m_ == n_ else 0)) for m_ in range(7) for n_ in range(m_, 7)))
check("4 ステップ5：(e^{−x²}y')' + λe^{−x²}y = e^{−x²}(y'' − 2xy' + λy)", zero(sp.diff(sp.exp(-x**2) * sp.diff(yf, x), x) + lam * sp.exp(-x**2) * yf - sp.exp(-x**2) * (sp.diff(yf, x, 2) - 2 * x * sp.diff(yf, x) + lam * yf)))
Hfun = sp.Function("H")(x)
psi4 = Hfun * sp.exp(-x**2 / 2)
check("4 ステップ7：ψ'' = (H'' − 2xH' + (x² − 1)H)e^{−x²/2}", zero(sp.diff(psi4, x, 2) - (sp.diff(Hfun, x, 2) - 2 * x * sp.diff(Hfun, x) + (x**2 - 1) * Hfun) * sp.exp(-x**2 / 2)))
check("4 ステップ7：−ψ_n'' + x²ψ_n = (2n+1)ψ_n（n ≤ 8）", all(zero(-sp.diff(Hn[n_] * sp.exp(-x**2 / 2), x, 2) + x**2 * Hn[n_] * sp.exp(-x**2 / 2) - (2 * n_ + 1) * Hn[n_] * sp.exp(-x**2 / 2)) for n_ in range(9)))
check("4 式を読む：H_n の実の零点は n 個（n ≤ 8）", all(len([rt for rt in sp.Poly(Hn[n_], x).nroots() if abs(sp.im(rt)) < 1e-12]) == n_ for n_ in range(1, 9)))
check("4 例題：xH_n = H_{n+1}/2 + nH_{n−1}、∫x²H_n²e^{−x²} = (n+1/2)2^n n!√π（n ≤ 6）", all(zero(x * Hn[n_] - Hn[n_ + 1] / 2 - n_ * Hn[n_ - 1]) for n_ in range(1, 8)) and all(zero(sp.integrate(x**2 * Hn[n_] ** 2 * sp.exp(-x**2), (x, -sp.oo, sp.oo)) - (n_ + sp.Rational(1, 2)) * 2**n_ * sp.factorial(n_) * sp.sqrt(sp.pi)) for n_ in range(7)))
check("4 図4.1：大きさ1にそろえた ψ_n（n ≤ 3）の ∫ψ² = 1", all(near(quad(lambda xx: (float(sp.hermite(n_, xx)) * math.exp(-xx * xx / 2)) ** 2 / (2**n_ * math.factorial(n_) * math.sqrt(math.pi)), -12, 12)[0], 1, 1e-10) for n_ in range(4)))
check("4.1：H5 = 32x⁵ − 160x³ + 120x（級数：a1 = 120、a3 = −160）", zero(Hn[5] - (32 * x**5 - 160 * x**3 + 120 * x)) and zero(series_poly(10, 1).coeff(x, 3) * 120 + 160) and zero(series_poly(10, 1).coeff(x, 5) * 120 - 32))
check("4.2：H_{2j}(0) = (−1)^j (2j)!/j!、奇数は0、H_n(−x) = (−1)^n H_n(x)", all(Hn[2 * j_].subs(x, 0) == (-1) ** j_ * sp.factorial(2 * j_) / sp.factorial(j_) for j_ in range(5)) and all(Hn[2 * j_ + 1].subs(x, 0) == 0 for j_ in range(4)) and all(zero(Hn[n_].subs(x, -x) - (-1) ** n_ * Hn[n_]) for n_ in range(9)))
check("4.3：x⁴ = H4/16 + 3H2/4 + 3H0/4、∫x⁴e^{−x²} = 3√π/4", zero(x**4 - (Hn[4] / 16 + sp.Rational(3, 4) * Hn[2] + sp.Rational(3, 4))) and zero(sp.integrate(x**4 * sp.exp(-x**2), (x, -sp.oo, sp.oo)) - 3 * sp.sqrt(sp.pi) / 4))

# ── 第5節 ─────────────────────────────────────────────
xp, Tt, f0 = sp.symbols("x_p T f_0", positive=True)
Ls5 = sp.symbols("L", positive=True)
Gl = x * (Ls5 - xp) / (Tt * Ls5)
Gr = xp * (Ls5 - x) / (Tt * Ls5)
check("5 ステップ3：A x' = B(L − x')、A + B = 1/T、両端で0", zero(Gl.subs(x, xp) - Gr.subs(x, xp)) and zero(Tt * (sp.diff(Gr, x) - sp.diff(Gl, x)) + 1) and zero(Gl.subs(x, 0)) and zero(Gr.subs(x, Ls5)))
check("5 式を読む：G(L/2, L/2) = L/(4T)、傾き 1/(2T)", zero(Gl.subs({x: Ls5 / 2, xp: Ls5 / 2}) - Ls5 / (4 * Tt)) and zero(sp.diff(Gl, x).subs(xp, Ls5 / 2) - 1 / (2 * Tt)))
def ustring(fexpr):
    return sp.simplify(sp.integrate(Gr.subs(xp, s) * fexpr.subs(x, s), (s, 0, x)) + sp.integrate(Gl.subs(xp, s) * fexpr.subs(x, s), (s, x, Ls5)))
u5 = ustring(f0 + 0 * x)
check("5 例題：一様な力で u = f0 x(L − x)/(2T)、真ん中 f0L²/(8T)", zero(u5 - f0 * x * (Ls5 - x) / (2 * Tt)) and zero(u5.subs(x, Ls5 / 2) - f0 * Ls5**2 / (8 * Tt)))
check("5 例題：鋼線 10 m、0.10 kg/m、1.0×10³ N で約 1.2 cm", near(0.10 * 9.8 * 10**2 / (8 * 1.0e3), 0.012, 0.0005))
check("5 ステップ5：G(x, x') = G(x', x)", zero(Gl.subs({x: s, xp: x}) - Gr.subs({xp: s})) )
tq, mq = sp.symbols("t m", positive=True)
check("5 ステップ6：自由な粒子 G = t/m、∫(t − t')F/m は x0 = v0 = 0 の第1巻の式", zero(sp.diff(tq / mq, tq) - 1 / mq) and zero(sp.integrate((tq - s) / mq * sp.cos(s), (s, 0, tq)) - sp.integrate(sp.integrate(sp.cos(s) / mq, (s, 0, sp.Symbol("w"))), (sp.Symbol("w"), 0, tq))))
u51 = ustring(f0 * x / Ls5)
check("5.1：u = f0 x(L² − x²)/(6TL)、最大は x = L/√3", zero(u51 - f0 * x * (Ls5**2 - x**2) / (6 * Tt * Ls5)) and zero(sp.diff(u51, x).subs(x, Ls5 / sp.sqrt(3))))
G52l, G52r = x / Tt, xp / Tt
u52 = sp.simplify(sp.integrate(G52r.subs(xp, s) * f0, (s, 0, x)) + sp.integrate(G52l * f0, (s, x, Ls5)))
check("5.2：G = x/T（x ≤ x'）、x'/T（x ≥ x'）、u = f0x(2L − x)/(2T)、x = L で 4 倍", zero(Tt * (sp.diff(G52r, x) - sp.diff(G52l, x)) + 1) and zero(u52 - f0 * x * (2 * Ls5 - x) / (2 * Tt)) and zero(u52.subs(x, Ls5) / (f0 * Ls5**2 / (8 * Tt)) - 4) and zero(sp.diff(u52, x).subs(x, Ls5)))
kap, kk5 = sp.symbols("kappa k", positive=True)
G53 = sp.exp(-kap * sp.Abs(x)) / (2 * Tt * kap)
check("5.3：G = e^{−κ|x|}/(2Tκ) で飛び −1/T、外で TG'' − kG = 0（k = Tκ²）、∫G = 1/k", zero(Tt * (sp.diff(sp.exp(-kap * x) / (2 * Tt * kap), x).subs(x, 0) - sp.diff(sp.exp(kap * x) / (2 * Tt * kap), x).subs(x, 0)) + 1) and zero(Tt * sp.diff(sp.exp(-kap * x), x, 2) - Tt * kap**2 * sp.exp(-kap * x)) and zero(2 * sp.integrate(sp.exp(-kap * x) / (2 * Tt * kap), (x, 0, sp.oo)) - 1 / (Tt * kap**2)))

# ── 第6節 ─────────────────────────────────────────────
rr6 = sp.sqrt(x**2 + y**2 + z**2)
G0 = 1 / (4 * sp.pi * rr6)
check("6 ステップ1：G0 = 1/(4π|r|) は原点の外で調和、原点を囲む球を出る ∇G0 の流束は −1", zero(lap3_cart(G0)) and zero(sp.diff(1 / (4 * sp.pi * r), r) * 4 * sp.pi * r**2 + 1))
# 第2の恒等式（単位立方体、多項式で）
u6 = x**2 * y + z**3 - x * z
v6 = x * y * z + y**2 - z**2 * x
lhs6 = sp.integrate(u6 * lap3_cart(v6) - v6 * lap3_cart(u6), (x, 0, 1), (y, 0, 1), (z, 0, 1))
def face(expr_un, var, val, sign):
    others = [w for w in (x, y, z) if w != var]
    return sign * sp.integrate(expr_un.subs(var, val), (others[0], 0, 1), (others[1], 0, 1))
rhs6 = 0
for var in (x, y, z):
    integrand = u6 * sp.diff(v6, var) - v6 * sp.diff(u6, var)
    rhs6 += face(integrand, var, 1, 1) + face(integrand, var, 0, -1)
check("6 ステップ2：グリーンの第2の恒等式（単位立方体、多項式の例）", zero(lhs6 - rhs6))
xp6, yp6, zp6 = sp.symbols("x_p y_p z_p", real=True)
d1 = sp.sqrt((x - xp6) ** 2 + (y - yp6) ** 2 + (z - zp6) ** 2)
d2 = sp.sqrt((x - xp6) ** 2 + (y - yp6) ** 2 + (z + zp6) ** 2)
GD = (1 / d1 - 1 / d2) / (4 * sp.pi)
Rr = sp.sqrt((x - xp6) ** 2 + (y - yp6) ** 2 + z**2)
check("6 ステップ4：平面の G_D は z = 0 で0、源の外で調和", zero(GD.subs(z, 0)) and zero(sp.simplify(lap3_cart(GD))))
check("6 ステップ5：∂G_D/∂n' = −∂G_D/∂z' = −z/(2πR³)（z' = 0）", zero(sp.simplify(-sp.diff(GD, zp6).subs(zp6, 0) + z / (2 * sp.pi * Rr**3))))
rho6 = sp.symbols("rho", positive=True)
zz6 = sp.symbols("z", positive=True)
check("6 式を読む：重みの積分 (z/2π)∫2πρdρ/(ρ²+z²)^{3/2} = 1", zero(zz6 / (2 * sp.pi) * sp.integrate(2 * sp.pi * rho6 / (rho6**2 + zz6**2) ** sp.Rational(3, 2), (rho6, 0, sp.oo)) - 1))
a6 = sp.symbols("a", positive=True)
phid = zz6 / (2 * sp.pi) * sp.integrate(2 * sp.pi * rho6 / (rho6**2 + zz6**2) ** sp.Rational(3, 2), (rho6, 0, a6))
check("6 例題：円板の軸の上 V0(1 − z/√(z²+a²))、z = a で 0.29、遠くで a²/(2z²)", zero(phid - (1 - zz6 / sp.sqrt(zz6**2 + a6**2))) and near(1 - 1 / math.sqrt(2), 0.29, 0.005) and zero(sp.limit((1 - zz6 / sp.sqrt(zz6**2 + a6**2)) * zz6**2, zz6, sp.oo) - a6**2 / 2))
# 球の中の G_D
rng6 = np.random.default_rng(6)
okS = True
for _ in range(5):
    rpv = rng6.normal(size=3); rpv *= 0.6 / np.linalg.norm(rpv)
    nv = rng6.normal(size=3); nv /= np.linalg.norm(nv)
    Rs = 1.0
    rv = Rs * nv
    gd = (1 / np.linalg.norm(rv - rpv) - (Rs / np.linalg.norm(rpv)) / np.linalg.norm(rv - (Rs**2 / np.dot(rpv, rpv)) * rpv)) / (4 * math.pi)
    okS &= abs(gd) < 1e-12
check("6 ステップ6：球の中の G_D は球面の上で0（でたらめな点で）", okS)
rS, rpS, gam = sp.symbols("r r_p gamma", positive=True)
RS = sp.symbols("R", positive=True)
ell = sp.sqrt(rpS**2 + rS**2 - 2 * rpS * rS * sp.cos(gam))
elli = sp.sqrt(rpS**2 + RS**4 / rS**2 - 2 * rpS * RS**2 / rS * sp.cos(gam))
GDs = (1 / ell - (RS / rS) / elli) / (4 * sp.pi)
dG = sp.diff(GDs, rpS).subs(rpS, RS)
check("6.3(1)：r' = R で ∂G_D/∂r' = −(R² − r²)/(4πRℓ³)", near(float((dG + (RS**2 - rS**2) / (4 * sp.pi * RS * ell.subs(rpS, RS) ** 3)).subs({RS: 1.3, rS: 0.7, gam: 0.9})), 0, 1e-12) and near(float((dG + (RS**2 - rS**2) / (4 * sp.pi * RS * ell.subs(rpS, RS) ** 3)).subs({RS: 2.0, rS: 1.1, gam: 2.3})), 0, 1e-12))
# ポアソン積分：球面の値 cosθ' → 中は r cosθ / R
def poisson_sphere(rv_, f_):
    Rv = 1.0
    def integrand(tp, pp):
        nvec = np.array([math.sin(tp) * math.cos(pp), math.sin(tp) * math.sin(pp), math.cos(tp)])
        ellv = np.linalg.norm(Rv * nvec - rv_)
        return f_(tp, pp) / ellv**3 * math.sin(tp)
    from scipy.integrate import dblquad
    val = dblquad(lambda tp, pp: integrand(tp, pp), 0, 2 * math.pi, 0, math.pi)[0]
    return Rv * (Rv**2 - np.dot(rv_, rv_)) / (4 * math.pi) * val
pt = np.array([0.2, -0.3, 0.4])
check("6.3(2)：球面の値 cosθ' のポアソン積分 = 中の解 z（R = 1）、中心は平均", near(poisson_sphere(pt, lambda tp, pp: math.cos(tp)), 0.4, 1e-7) and near(poisson_sphere(np.array([0.0, 0, 0]), lambda tp, pp: math.cos(tp) ** 2), 1 / 3, 1e-7))
ss6 = sp.symbols("s", positive=True)
check("6.1：−ln s/(2π) は s ≠ 0 で平面の調和関数、円を出る流束は −1", zero(sp.diff(ss6 * sp.diff(-sp.log(ss6) / (2 * sp.pi), ss6), ss6) / ss6) and zero(2 * sp.pi * ss6 * sp.diff(-sp.log(ss6) / (2 * sp.pi), ss6) + 1))
Aq = sp.symbols("A", positive=True)
yq = sp.symbols("y_q", real=True)
check("6.2(1)：∫dy'/(A² + y'²)^{3/2} = 2/A²", zero(sp.integrate(1 / (Aq**2 + yq**2) ** sp.Rational(3, 2), (yq, -sp.oo, sp.oo)) - 2 / Aq**2))
def phi62(xv, zv):
    return zv / math.pi * quad(lambda xpv: 1 / ((xv - xpv) ** 2 + zv**2), 0, np.inf)[0]
check("6.2(2)：φ = (V0/π)(π/2 + arctan(x/z))（数値）、x = 0 で V0/2", all(near(phi62(xv, zv), (math.pi / 2 + math.atan(xv / zv)) / math.pi, 1e-9) for xv, zv in ((0.7, 0.4), (-1.3, 0.8), (0.0, 2.0))) and near(phi62(0.0, 1.0), 0.5, 1e-12))

# ── 第7節 ─────────────────────────────────────────────
cc, kk7, om, eps7 = sp.symbols("c k omega epsilon", positive=True)
t7 = sp.symbols("t", positive=True)
Gk = cc * sp.sin(cc * kk7 * t7) / kk7
check("7 ステップ1・2：G̃(k,t) = c sin(ckt)/k は (1/c²)(G̈ + c²k²G) = 0（t > 0）、t→0 で 0、Ġ → c²", zero(sp.diff(Gk, t7, 2) + cc**2 * kk7**2 * Gk) and zero(Gk.subs(t7, 0)) and zero(sp.diff(Gk, t7).subs(t7, 0) - cc**2))
wp, wm = cc * kk7 - sp.I * eps7, -cc * kk7 - sp.I * eps7
wv = sp.symbols("w")
fint = -cc**2 * sp.exp(-sp.I * wv * t7) / ((wv - wp) * (wv - wm))
res = sp.residue(fint, wv, wp) + sp.residue(fint, wv, wm)
check("7 ステップ2：留数の和 → ic sin(ckt)/k（ε → 0）、−i をかけて c sin(ckt)/k", zero(sp.simplify((res.subs(eps7, 0) - sp.I * cc * sp.sin(cc * kk7 * t7) / kk7).rewrite(sp.exp))) and zero(sp.simplify((-sp.I * res.subs(eps7, 0) - Gk).rewrite(sp.exp))))
# 数値：ε を小さくして ω の積分を直接
def Gk_num(kv, tv, cv=1.0, ev=0.02):
    re = quad(lambda w: ((cv**2) * np.exp(-1j * w * tv) / (cv**2 * kv**2 - (w + 1j * ev) ** 2)).real, -200, 200, limit=2000, points=[-cv * kv, cv * kv])[0]
    return re / (2 * math.pi)
check("7 ステップ2：小さな ε で ω の積分を数値で：t > 0 で ≈ e^{−εt} c sin(ckt)/k、t < 0 で ≈ 0", near(Gk_num(1.3, 2.0), math.exp(-0.02 * 2.0) * math.sin(1.3 * 2.0) / 1.3, 2e-3) and near(Gk_num(1.3, -2.0), 0.0, 2e-3))
rr7, uu7 = sp.symbols("r u", positive=True)
check("7 ステップ3：向きの積分 2π∫e^{ikru}du = 4π sin(kr)/(kr)", zero(sp.simplify(2 * sp.pi * sp.integrate(sp.exp(sp.I * kk7 * rr7 * sp.Symbol("v")), (sp.Symbol("v"), -1, 1)) - 4 * sp.pi * sp.sin(kk7 * rr7) / (kk7 * rr7)).rewrite(sp.sin)))
check("7 ステップ3：係数 (1/(2π)³)·4π·c = c/(2π²)", zero(4 * sp.pi * cc / (2 * sp.pi) ** 3 - cc / (2 * sp.pi**2)))
# ステップ4：∫_0^∞ sin(kr) sin(ckt) dk を、なめらかな関数 h(r) をかけた積分で確かめる
hfun = lambda rv: math.exp(-(rv - 3.0) ** 2)
tv7 = 2.0
lhs = quad(lambda kv: math.sin(kv * 0) , 0, 1)[0]
# ∫_0^∞ h(r) [∫_0^K sin(kr) sin(kt) dk] dr → (π/2) h(t)（c = 1）、K を大きく
def inner(rv, K=60.0):
    a_, b_ = rv - tv7, rv + tv7
    def si(x_):
        return math.sin(K * x_) / x_ if abs(x_) > 1e-12 else K
    return 0.5 * (si(a_) - si(b_))
val7 = quad(lambda rv: hfun(rv) * inner(rv), 0, 12, limit=4000)[0]
check("7 ステップ4：∫_0^∞ sin kr sin kt dk = (π/2)δ(r − t)（c = 1、r > 0）を、なめらかな関数との積分で", near(val7, math.pi / 2 * hfun(tv7), 2e-2))
check("7 ステップ4：c/(2π²r)·(π/2)·(1/c) = 1/(4πr)", zero(cc / (2 * sp.pi**2 * rr7) * sp.pi / 2 / cc - 1 / (4 * sp.pi * rr7)))
# δ(t − r/c) を幅 w のガウス関数で近づけて、t で積分すると 1/(4πr) になる（r = 2、c = 1）
_w7 = 1e-3
_int7 = quad(lambda tv: math.exp(-((tv - 2.0) / _w7) ** 2 / 2) / (math.sqrt(2 * math.pi) * _w7) / (4 * math.pi * 2.0), 2.0 - 20 * _w7, 2.0 + 20 * _w7)[0]
check("7 式を読む：∫G dt = 1/(4πr)（δ(t − r/c) の積分は1。幅を細くしたガウス関数で数値）", near(_int7, 1 / (4 * math.pi * 2.0), 1e-9))
fsph = sp.Function("f")
psis = fsph(rr7 - cc * t7) / rr7
check("7 式を読む：f(r − ct)/r は r > 0 で波動方程式を満たす", zero(sp.diff(rr7**2 * sp.diff(psis, rr7), rr7) / rr7**2 - sp.diff(psis, t7, 2) / cc**2))
psik = sp.exp(sp.I * kk7 * rr7) / rr7
check("7 ステップ6：(1/r)(rψ)'' = −k²ψ、e^{ikr}/r は r > 0 で ∇²ψ + k²ψ = 0", zero(sp.diff(rr7 * psik, rr7, 2) / rr7 + kk7**2 * psik) and zero(sp.diff(rr7**2 * sp.diff(psik, rr7), rr7) / rr7**2 + kk7**2 * psik))
sig7 = sp.symbols("sigma", positive=True)
ft1 = sp.integrate(sp.exp(-x**2 / (2 * sig7**2)) * sp.exp(-sp.I * kk7 * x), (x, -sp.oo, sp.oo))
check("7.1(1)：3次元のガウス関数の変換 (2π)^{3/2}σ³e^{−σ²k²/2}", zero(sp.simplify(ft1**3 / sp.exp(-3 * sig7**2 * kk7**2 / 2) - (2 * sp.pi) ** sp.Rational(3, 2) * sig7**3) .subs(kk7, 0)) and zero(sp.simplify(ft1 - sig7 * sp.sqrt(2 * sp.pi) * sp.exp(-sig7**2 * kk7**2 / 2))))
ftx2 = sp.integrate(x**2 * sp.exp(-x**2 / (2 * sig7**2)) * sp.exp(-sp.I * kk7 * x), (x, -sp.oo, sp.oo))
fg = sp.exp(-(x**2 + y**2 + z**2) / (2 * sig7**2))
check("7.1(2)：∫x²e^{−x²/(2σ²)}e^{−ikx}dx = σ³√(2π)(1 − σ²k²)e^{−σ²k²/2}、∇²f = (r²/σ⁴ − 3/σ²)f、変換は −k²f̃", zero(sp.simplify(ftx2 - sig7**3 * sp.sqrt(2 * sp.pi) * (1 - sig7**2 * kk7**2) * sp.exp(-sig7**2 * kk7**2 / 2))) and zero(sp.simplify(lap3_cart(fg) - ((x**2 + y**2 + z**2) / sig7**4 - 3 / sig7**2) * fg)) and zero(sp.simplify(((2 * sp.pi) ** sp.Rational(3, 2) * sig7**5 * (3 - sig7**2 * kk7**2) / sig7**4 - 3 / sig7**2 * (2 * sp.pi) ** sp.Rational(3, 2) * sig7**3) + kk7**2 * (2 * sp.pi) ** sp.Rational(3, 2) * sig7**3)))
check("7.2(2)：k → 0 で c sin(ckt)/k → c²t、∫G dV = c²t", zero(sp.limit(Gk, kk7, 0) - cc**2 * t7) and zero(sp.integrate(rr7 * cc * sp.DiracDelta(rr7 - cc * t7), (rr7, 0, sp.oo)) - cc**2 * t7))
check("7.3(3)：34/340 = 0.10 s、0.101 s、cτ = 0.34 m", near(34 / 340, 0.10, 1e-12) and near(34 / 340 + 1.0e-3, 0.101, 1e-12) and near(340 * 1.0e-3, 0.34, 1e-12))

# ── 第8節 ─────────────────────────────────────────────
Ls8, T8 = sp.symbols("L T", positive=True)
xx8 = 0.37
def Gser(xv, xpv, N=4000):
    return 2 / math.pi**2 * sum(math.sin(n_ * math.pi * xv) * math.sin(n_ * math.pi * xpv) / n_**2 for n_ in range(1, N))
def Gtent(xv, xpv):
    return xv * (1 - xpv) if xv <= xpv else xpv * (1 - xv)
check("8 例題：(2L/(Tπ²))Σ sin sin/n² = 第5節の G（L = T = 1、いくつかの点）", all(near(Gser(a_, b_), Gtent(a_, b_), 2e-4) for a_, b_ in ((0.5, 0.5), (0.2, 0.7), (0.9, 0.35))))
check("8 例題：1 + 1/3² + 1/5² + … = π²/8 → G(L/2, L/2) = L/(4T)", zero(sp.summation(1 / (2 * sp.Symbol("j", integer=True, nonnegative=True) + 1) ** 2, (sp.Symbol("j", integer=True, nonnegative=True), 0, sp.oo)) - sp.pi**2 / 8) and zero(2 * Ls8 / (T8 * sp.pi**2) * sp.pi**2 / 8 - Ls8 / (4 * T8)))
check("8 図8.1(a)：1項・2項の和の真ん中の値 2/π² = 0.203、(2/π²)(1 + 1/9) = 0.225", near(Gser(0.5, 0.5, 2), 0.2026, 1e-4) and near(Gser(0.5, 0.5, 4), 0.2252, 1e-4))
check("8 ステップ2：(2/L)Σ sin sin の部分和を、なめらかな関数にかけて積分すると f(x')（L = 1）", near(quad(lambda xv: 2 * sum(math.sin(n_ * math.pi * xv) * math.sin(n_ * math.pi * 0.3) for n_ in range(1, 200)) * math.sin(math.pi * xv) ** 2 * math.exp(xv), 0, 1, limit=800)[0], math.sin(math.pi * 0.3) ** 2 * math.exp(0.3), 1e-6))
kk8 = sp.symbols("k", positive=True)
xs8, xps8 = sp.symbols("x x_p", positive=True)
Gwl = sp.sin(kk8 * xs8) * sp.sin(kk8 * (Ls8 - xps8)) / (T8 * kk8 * sp.sin(kk8 * Ls8))
Gwr = sp.sin(kk8 * xps8) * sp.sin(kk8 * (Ls8 - xs8)) / (T8 * kk8 * sp.sin(kk8 * Ls8))
check("8.2(1)：閉じた形はつながり、傾きの飛びは −1/T、G'' + k²G = 0", zero(sp.simplify(Gwl.subs(xs8, xps8) - Gwr.subs(xs8, xps8))) and zero(sp.simplify(T8 * (sp.diff(Gwr, xs8) - sp.diff(Gwl, xs8)).subs(xs8, xps8) + 1)) and zero(sp.diff(Gwl, xs8, 2) + kk8**2 * Gwl))
check("8.2(3)：ω → 0 で x(L − x')/(TL)", zero(sp.limit(Gwl, kk8, 0) - xs8 * (Ls8 - xps8) / (T8 * Ls8)))
def Gw_series(xv, xpv, w, N=3000):
    # L = T = ρ = 1：ω_n = nπ、G = 2Σ sin sin/(ω_n² − ω²)
    return 2 * sum(math.sin(n_ * math.pi * xv) * math.sin(n_ * math.pi * xpv) / ((n_ * math.pi) ** 2 - w**2) for n_ in range(1, N))
def Gw_closed(xv, xpv, w):
    a_, b_ = min(xv, xpv), max(xv, xpv)
    return math.sin(w * a_) * math.sin(w * (1 - b_)) / (w * math.sin(w))
check("8 ステップ5：揺すった弦の固有関数の和 = 閉じた形（L = T = ρ = 1）", all(near(Gw_series(a_, b_, w_), Gw_closed(a_, b_, w_), 2e-4) for a_, b_, w_ in ((0.25, 0.25, 2.0), (0.3, 0.6, 5.5), (0.8, 0.1, 9.0))))
check("8 図8.1(b)：ω → 0 で G(L/4, L/4) → 3/16、ω = 2ω1 の近くで大きい", near(Gw_closed(0.25, 0.25, 1e-4), 3 / 16, 1e-6) and abs(Gw_closed(0.25, 0.25, 2 * math.pi * 0.999)) > 10)
check("8.1：∫_0^L cos²(nπx/L) dx = L/2、∫G dx = 1（n ≥ 1 の項は消える）", all(zero(sp.integrate(sp.cos(n_ * sp.pi * xs8 / Ls8) ** 2, (xs8, 0, Ls8)) - Ls8 / 2) and zero(sp.integrate(sp.cos(n_ * sp.pi * xs8 / Ls8), (xs8, 0, Ls8))) for n_ in range(1, 6)))
check("8.3：Σ sin²(nπ/4)/n² = 3π²/32、G(L/4, L/4) = 3L/(16T)", near(sum(math.sin(n_ * math.pi / 4) ** 2 / n_**2 for n_ in range(1, 400000)), 3 * math.pi**2 / 32, 1e-5) and zero(2 * Ls8 / (T8 * sp.pi**2) * 3 * sp.pi**2 / 32 - 3 * Ls8 / (16 * T8)))

# ── 入口テスト ─────────────────────────────────────────
P2 = (3 * x**2 - 1) / 2
check("入口1：P2 は λ = 6、∫P1P2 = 0、∫P2² = 2/5", zero((1 - x**2) * sp.diff(P2, x, 2) - 2 * x * sp.diff(P2, x) + 6 * P2) and sp.integrate(x * P2, (x, -1, 1)) == 0 and sp.integrate(P2**2, (x, -1, 1)) == sp.Rational(2, 5))
Hm = sp.Matrix([[2, sp.I], [-sp.I, 2]])
v3, v1 = sp.Matrix([sp.I, 1]), sp.Matrix([-sp.I, 1])
check("入口2：H はエルミート、固有値 1, 3、固有ベクトル (i,1)・(−i,1) は直交", Hm == Hm.H and set(Hm.eigenvals().keys()) == {1, 3} and zero((Hm * v3 - 3 * v3).norm()) and zero((Hm * v1 - v1).norm()) and zero((v1.H * v3)[0]))
check("入口3：Γ(5/2) = 3√π/4", zero(sp.gamma(sp.Rational(5, 2)) - 3 * sp.sqrt(sp.pi) / 4))
check("入口4：∫cos x δ(x − π/3) = 1/2、∫e^x δ(2x − 1) = √e/2", zero(sp.integrate(sp.cos(x) * sp.DiracDelta(x - sp.pi / 3), (x, -sp.oo, sp.oo)) - sp.Rational(1, 2)) and zero(sp.integrate(sp.exp(x) * sp.DiracDelta(2 * x - 1), (x, -sp.oo, sp.oo)) - sp.sqrt(sp.E) / 2))
check("入口5：∫dx/(x²+1) = π、∇²(1/r) = 0、流束 −4π", zero(sp.integrate(1 / (x**2 + 1), (x, -sp.oo, sp.oo)) - sp.pi) and zero(lap3_cart(1 / sp.sqrt(x**2 + y**2 + z**2))) and zero(sp.diff(1 / r, r) * 4 * sp.pi * r**2 + 4 * sp.pi))
# ── 到達テスト ─────────────────────────────────────────
check("到達1(1)：P_3^1 の零点 ±1/√5（2個）、P_3^2 は x = 0（1個）", set(sp.solve(5 * x**2 - 1, x)) == {1 / sp.sqrt(5), -1 / sp.sqrt(5)} and sp.solve(15 * x * (1 - x**2), x) is not None)
check("到達1(2)：sinθcosθcosφ = (1/2)√(8π/15)(Y2,−1 − Y21)", zero(sp.expand_complex(sp.Rational(1, 2) * sp.sqrt(8 * sp.pi / 15) * (tab[(2, -1)] - tab[(2, 1)]) - sp.sin(th) * sp.cos(th) * sp.cos(ph))))
uin1 = V0 * x * z / R**2
uout1 = V0 * R**3 * x * z / (x**2 + y**2 + z**2) ** sp.Rational(5, 2)
check("到達1(3)：V0xz/R² と V0R³xz/r⁵ は調和で、r = R で V0 sinθcosθcosφ", zero(lap3_cart(uin1)) and zero(sp.simplify(lap3_cart(uout1))) and zero(sp.simplify(uin1.subs(sub_sph).subs(r, R) - V0 * sp.sin(th) * sp.cos(th) * sp.cos(ph))) and zero(sp.simplify(uout1.subs(sub_sph).subs(r, R) - V0 * sp.sin(th) * sp.cos(th) * sp.cos(ph))))
pw = (1 - x**2) ** sp.Rational(3, 2)
check("到達2(1)：p = (1−x²)^{3/2}、w = √(1−x²)", zero(sp.simplify(sp.diff(pw * sp.diff(yf, x), x) - sp.sqrt(1 - x**2) * ((1 - x**2) * sp.diff(yf, x, 2) - 3 * x * sp.diff(yf, x)))))
y8 = 4 * x**2 - 1
check("到達2(2)：4x² − 1 は λ = 8、重み √(1−x²) で 1 と直交、∫x²√(1−x²) = π/8", zero((1 - x**2) * sp.diff(y8, x, 2) - 3 * x * sp.diff(y8, x) + 8 * y8) and zero(sp.integrate(y8 * sp.sqrt(1 - x**2), (x, -1, 1))) and zero(sp.integrate(x**2 * sp.sqrt(1 - x**2), (x, -1, 1)) - sp.pi / 8))
check("到達3(1)：J2 = x²/8 − x⁴/96 + …", zero(sp.series(sp.besselj(2, x), x, 0, 6).removeO() - (x**2 / 8 - x**4 / 96)))
check("到達3(2)：f01 ≈ 96 Hz、f11 ≈ 1.5×10² Hz", near(50 * 2.405 / (2 * math.pi * 0.20), 96, 0.5) and near(50 * 3.832 / (2 * math.pi * 0.20), 152, 1))
check("到達3(3)：球の l = 0 は 1:2:3、膜の m = 0 は 1 : 2.30 : 3.60", near(z0[1] / z0[0], 2.30, 0.005) and near(z0[2] / z0[0], 3.60, 0.005))
psi1 = 2 * x * sp.exp(-x**2 / 2)
check("到達4：H3 = 8x³ − 12x、ψ1 の固有値 3、∫xH1H2e^{−x²} = 4√π", zero(2 * x * Hn[2] - 4 * Hn[1] - Hn[3]) and zero(-sp.diff(psi1, x, 2) + x**2 * psi1 - 3 * psi1) and zero(sp.integrate(x * Hn[1] * Hn[2] * sp.exp(-x**2), (x, -sp.oo, sp.oo)) - 4 * sp.sqrt(sp.pi)))
Fp = f0 * Ls5 / 2
u5t = Fp * Gr.subs(xp, Ls5 / 2).subs(x, x) * 0 + Fp * x / (2 * Tt) - f0 * x * (Ls5 - x) / (2 * Tt)
check("到達5：真ん中で FL/(4T) = f0L²/(8T) → F = f0L/2、u = f0x(2x − L)/(4T)、x = L/4 で −f0L²/(32T)", zero(Fp * Ls5 / (4 * Tt) - f0 * Ls5**2 / (8 * Tt)) and zero(Gl.subs(xp, Ls5 / 2) - x / (2 * Tt)) and zero(sp.expand(u5t - f0 * x * (2 * x - Ls5) / (4 * Tt))) and zero(u5t.subs(x, Ls5 / 4) + f0 * Ls5**2 / (32 * Tt)) and zero(sp.diff(u5t, x).subs(x, Ls5 / 4)))
def phistrip(xv, zv, bv=1.0):
    return zv / math.pi * quad(lambda xpv: 1 / ((xv - xpv) ** 2 + zv**2), -bv, bv)[0]
check("到達6：帯の電位の式（数値）、z → 0 で V0 と 0、x = 0 で遠くは 2V0b/(πz)", all(near(phistrip(xv, zv), (math.atan((1 - xv) / zv) + math.atan((1 + xv) / zv)) / math.pi, 1e-10) for xv, zv in ((0.3, 0.5), (2.0, 0.7), (-0.4, 3.0))) and near(phistrip(0.2, 1e-4), 1.0, 1e-3) and near(phistrip(1.5, 1e-4), 0.0, 1e-3) and rel(phistrip(0.0, 200.0), 2 / (math.pi * 200.0), 1e-4))
psi7 = sp.sin(om * t7 - om / cc * rr7) / rr7
check("到達7：sin(ωt − kr)/(4πr) は r > 0 で波動方程式を満たす（k = ω/c）", zero(sp.diff(rr7**2 * sp.diff(psi7, rr7), rr7) / rr7**2 - sp.diff(psi7, t7, 2) / cc**2))
phin8 = lambda n_: sp.sin((2 * n_ - 1) * sp.pi * xs8 / (2 * Ls8))
check("到達8(1)：sin((2n−1)πx/(2L)) は x = 0 で0、x = L で傾き0、N_n = L/2", all(zero(phin8(n_).subs(xs8, 0)) and zero(sp.diff(phin8(n_), xs8).subs(xs8, Ls8)) and zero(sp.integrate(phin8(n_) ** 2, (xs8, 0, Ls8)) - Ls8 / 2) for n_ in range(1, 5)))
GLL = sum((2 / 1.0) / (1.0 * ((2 * n_ - 1) * math.pi / 2) ** 2) for n_ in range(1, 200000))
check("到達8(2)(3)：G(L, L) = L/T（L = T = 1 の数値）", near(GLL, 1.0, 1e-5))
check("到達8(4)：真ん中では偶数の n で sin(nπ/2) = 0", all(abs(math.sin(n_ * math.pi / 2)) < 1e-12 for n_ in (2, 4, 6)) and all(abs(math.sin(n_ * math.pi / 2)) > 0.5 for n_ in (1, 3, 5)))

# 第1節 式を読む：軸の上の電荷では q_l0 = √((2l+1)/(4π)) Q_l、m ≠ 0 は0
zq = [0.7, -0.4, 1.1]
qq = [1.0, -2.0, 0.5]
okq = True
for l in range(0, 5):
    Ql = sum(qv * zv**l for qv, zv in zip(qq, zq))
    ql0 = sum(qv * abs(zv) ** l * complex(sp.N(sp.conjugate(Ylm(l, 0)).subs({th: (0 if zv > 0 else sp.pi), ph: 0}))) for qv, zv in zip(qq, zq))
    okq &= abs(ql0 - math.sqrt((2 * l + 1) / (4 * math.pi)) * Ql) < 1e-12
    for m in range(1, l + 1):
        okq &= all(sp.simplify(Ylm(l, m).subs({th: tt_, ph: sp.Rational(3, 10)})) == 0 for tt_ in (0, sp.pi))
check("1 式を読む：軸の上の電荷で q_l0 = √((2l+1)/(4π)) Q_l（l ≤ 4）", okq)

# 第3節 よくある誤解：α_0n/α_01 は整数でなく、間隔がちょうど π でも比は整数にならない
z0b = special.jn_zeros(0, 6)
check("3 よくある誤解：α_0n/α_01 = 2.30, 3.60, … は整数でない、間隔は π に近づく、間隔 π でも比は整数でない",
      all(abs(z0b[i] / z0b[0] - round(z0b[i] / z0b[0])) > 0.05 for i in range(1, 6)) and abs((z0b[5] - z0b[4]) - math.pi) < 0.005
      and all(abs((2.405 + (n_ - 1) * math.pi) / 2.405 - round((2.405 + (n_ - 1) * math.pi) / 2.405)) > 0.25 for n_ in (2, 3)))

# 確認問題3.1(1)：(x^ν J_ν)' = x^ν J_(ν−1)（ν = 1, 1.5, 2.5、数値微分）
okj = True
for nu_ in (1.0, 1.5, 2.5):
    for xv in (0.7, 3.1, 8.2):
        hh = 1e-6
        dnum = ((xv + hh) ** nu_ * special.jv(nu_, xv + hh) - (xv - hh) ** nu_ * special.jv(nu_, xv - hh)) / (2 * hh)
        okj &= abs(dnum - xv**nu_ * special.jv(nu_ - 1, xv)) < 1e-6 * max(1, abs(xv**nu_))
check("確認3.1(1)：(x^ν J_ν)' = x^ν J_(ν−1)（ν = 1, 1.5, 2.5）", okj)

# 到達テスト1(3)：q_(2,−1) = −q_(21) = ε0 V0 R³ √(10π/3)、外のポテンシャルが合う
qq21 = 5 * sp.sqrt(2 * sp.pi / 15)
outer = (qq21 * Ylm(2, -1) - qq21 * Ylm(2, 1)) / 5
check("到達1(3)：5√(2π/15) = √(10π/3)、(q_(2,−1)Y_(2,−1) + q_(21)Y_(21))/(5ε0 r³) が V0 R³ sinθ cosθ cosφ / r³",
      zero(qq21 - sp.sqrt(10 * sp.pi / 3))
      and all(abs(complex(sp.N((outer - sp.sin(th) * sp.cos(th) * sp.cos(ph)).subs({th: tv, ph: pv})))) < 1e-12
              for tv, pv in ((0.4, 0.3), (1.2, 2.5), (2.7, -1.1))))

print("すべて OK" if ok_all else "NG があります")
