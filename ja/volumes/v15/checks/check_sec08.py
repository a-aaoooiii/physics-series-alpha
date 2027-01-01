#!/usr/bin/env python3
"""第15巻 第8節「ラプラシアン」の検算（審査役1の道具）。本文・図・確認問題・別冊の式と数値を、本文とは独立に SymPy で計算して確かめる。
使い方: python3 -B ja/volumes/v15/checks/check_sec08.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import sympy as sp
from math import isclose
x, y, z = sp.symbols("x y z", real=True)
h, eps, R = sp.symbols("h epsilon R", positive=True)
rr = sp.symbols("r", positive=True)
r = sp.sqrt(x**2 + y**2 + z**2)
ok = True
def chk(name, cond):
    global ok
    res = bool(cond)
    print(("OK  " if res else "NG  ") + name); ok &= res
def lap(f): return sum(sp.diff(f, q, 2) for q in (x, y, z))
def six_avg(f, p=(0, 0, 0), hh=h):
    X, Y, Z = p
    pts = [(X+hh, Y, Z), (X-hh, Y, Z), (X, Y+hh, Z), (X, Y-hh, Z), (X, Y, Z+hh), (X, Y, Z-hh)]
    return sum(f.subs({x: a, y: b, z: c}, simultaneous=True) for a, b, c in pts) / 6

# 1次元：f(x+h)+f(x-h) = 2f + f'' h^2 + f'''' h^4/12 + O(h^6)（3次の項は打ち消し合う）
F = sp.Function("f")
ser = sp.series(F(x + h) + F(x - h), h, 0, 6).removeO().doit()
target = 2*F(x) + sp.diff(F(x), x, 2)*h**2 + sp.diff(F(x), x, 4)*h**4/12
chk("1次元：両どなりの和 = 2f + f''h^2 + f''''h^4/12（h^1,h^3 は0）", sp.simplify(ser - target) == 0)
# 1次元の書き換え：f'' ≈ (f(x+h)+f(x-h)-2f)/h^2 = 2/h^2 [平均 - f]
a1, a2, a0 = sp.symbols("a1 a2 a0")
chk("1次元：(a1+a2-2a0)/h^2 = 2/h^2((a1+a2)/2 - a0)", sp.simplify((a1+a2-2*a0)/h**2 - 2/h**2*((a1+a2)/2 - a0)) == 0)
# 3次元：6つのとなりの平均 - f = (h^2/6)∇²f + (h^4/72)(f_xxxx+f_yyyy+f_zzzz) + O(h^6)（多項式で確認）
for f in (x**4 - 6*x**2*y**2 + y**4, x**3*y + z**5 - x*y*z**2 + 3*x**2*z**2, sp.exp(x)*sp.cos(y)):
    lhs = sp.series(six_avg(f, (x, y, z)) - f, h, 0, 6).removeO()
    rhs = h**2/6*lap(f) + h**4/72*(sp.diff(f, x, 4) + sp.diff(f, y, 4) + sp.diff(f, z, 4))
    chk(f"3次元の展開（h^4 まで）: {f}", sp.simplify(sp.expand(lhs - rhs)) == 0)
# 2次式では、6/h^2 (平均 - f) = ∇²f が h によらず正確
a = sp.symbols("c0:10")
q = a[0] + a[1]*x + a[2]*y + a[3]*z + a[4]*x**2 + a[5]*y**2 + a[6]*z**2 + a[7]*x*y + a[8]*y*z + a[9]*z*x
chk("2次式では 6/h^2(平均-f) = ∇²f（正確）", sp.simplify(6/h**2*(six_avg(q, (x, y, z)) - q) - lap(q)) == 0)
# 式を読むの確かめ：f = x²+y²+z² で6つのとなりの平均 = f + h^2、6/h^2·h^2 = 6
f = x**2 + y**2 + z**2
chk("x²+y²+z²：x方向2つの和 = 2f + 2h²", sp.expand(f.subs(x, x+h) + f.subs(x, x-h) - (2*f + 2*h**2)) == 0)
chk("x²+y²+z²：6つの平均 = f + h²、右辺 = 6", sp.simplify(six_avg(f, (x, y, z)) - (f + h**2)) == 0 and lap(f) == 6)
# 調和関数の反例：x⁴-6x²y²+y⁴
f = x**4 - 6*x**2*y**2 + y**4
chk("x⁴-6x²y²+y⁴：∂²/∂x² = 12x²-12y²、∂²/∂y² = 12y²-12x²、∇² = 0",
    sp.expand(sp.diff(f, x, 2) - (12*x**2 - 12*y**2)) == 0 and sp.expand(sp.diff(f, y, 2) - (12*y**2 - 12*x**2)) == 0 and sp.expand(lap(f)) == 0)
chk("x⁴-6x²y²+y⁴：原点の6つの平均 = 2h⁴/3（h=1 で 2/3）", sp.simplify(six_avg(f) - 2*h**4/3) == 0 and six_avg(f, hh=1) == sp.Rational(2, 3))
# e^x cos y：原点、h=1/2 で 平均-中心 ≈ 0.00174 ≈ h^4/36
f = sp.exp(x)*sp.cos(y)
d = float(six_avg(f, hh=sp.Rational(1, 2)) - 1)
chk(f"e^x cos y：h=1/2 で 平均-中心 = {d:.6f}（h^4/36 = {0.5**4/36:.6f}）", isclose(d, 0.5**4/36, rel_tol=0.01))
# 1点で ∇²f=0 でも極大：-(x⁴+y⁴+z⁴)
f = -(x**4 + y**4 + z**4)
chk("-(x⁴+y⁴+z⁴)：原点で ∇²=0、原点は極大", lap(f).subs({x: 0, y: 0, z: 0}) == 0)
# 図8.1：f = 1 + 0.4X + 0.55X²（左）、f = 1.6 + 0.4X - 0.55X²（右）
for c0, s in ((1.0, 1), (1.6, -1)):
    g = lambda X: c0 + 0.4*X + s*0.55*X*X
    avg = (g(-1) + g(1))/2
    print(f"   図：中={g(0):.2f}、両どなり={g(-1):.2f},{g(1):.2f}、平均={avg:.2f}、差={avg-g(0):+.2f}、端 g(±1.3)={g(-1.3):.3f},{g(1.3):.3f}")
    chk("図8.1：差 = ±0.55（傾きによらない）", isclose(avg - g(0), s*0.55))
# 1/r：∂r/∂x = x/r、積の微分
chk("∂r/∂x = x/r", sp.simplify(sp.diff(r, x) - x/r) == 0)
chk("∂(-x r^-3)/∂x = -r^-3 + (-x)(-3 r^-4)(x/r) = -1/r³ + 3x²/r⁵",
    sp.simplify(sp.diff(-x/r**3, x) - (-1/r**3 + (-x)*(-3/r**4)*(x/r))) == 0 and sp.simplify(sp.diff(-x/r**3, x) - (-1/r**3 + 3*x**2/r**5)) == 0)
chk("∇²(1/r) = 0（r>0）", sp.simplify(lap(1/r)) == 0)
# 式を読むの確かめ：半径 R の球面で ∇(1/r)·r̂ = -1/R²、流束 -4π
chk("∇(1/r)·r̂ = -1/r²、流束 -1/R²·4πR² = -4π",
    sp.simplify(sum(sp.diff(1/r, q)*q/r for q in (x, y, z)) + 1/r**2) == 0 and sp.simplify(-1/R**2*4*sp.pi*R**2) == -4*sp.pi)
# 確認問題8.1（差し替え後）
chk("8.1(1) ∇²(x²y) = 2y", lap(x**2*y) == 2*y)
chk("8.1(2) ∇²(e^x cos y) = 0", sp.simplify(lap(sp.exp(x)*sp.cos(y))) == 0)
chk("8.1(3) ∇²(x²+y²-2z²) = 0", lap(x**2 + y**2 - 2*z**2) == 0)
chk("8.1(4) ∇²(sin x sin y) = -2 sin x sin y", sp.simplify(lap(sp.sin(x)*sp.sin(y)) + 2*sp.sin(x)*sp.sin(y)) == 0)
# 確認問題8.2（差し替え後）：なまらせた場
fe = (x**2 + y**2 + z**2 + eps**2)**sp.Rational(-1, 2)
Ae = [q/(r**2 + eps**2)**sp.Rational(3, 2) for q in (x, y, z)]
chk("8.2(1) ∂f_ε/∂x = -x/(r²+ε²)^(3/2)、∇f_ε = -A_ε", all(sp.simplify(sp.diff(fe, q) + A) == 0 for q, A in zip((x, y, z), Ae)))
le = sp.simplify(lap(fe))
chk("8.2(2) ∇²f_ε = -3ε²/(r²+ε²)^(5/2)", sp.simplify(le + 3*eps**2/(r**2 + eps**2)**sp.Rational(5, 2)) == 0)
chk("8.2(2) 全空間の積分 = -4π", sp.simplify(sp.integrate(-3*eps**2/(rr**2 + eps**2)**sp.Rational(5, 2)*4*sp.pi*rr**2, (rr, 0, sp.oo)) + 4*sp.pi) == 0)
chk("8.2(3) r>0 を止めて ε→0 で ∇²f_ε → 0、原点で -3/ε³", sp.limit(-3*eps**2/(rr**2 + eps**2)**sp.Rational(5, 2), eps, 0) == 0
    and sp.simplify((-3*eps**2/(eps**2)**sp.Rational(5, 2)) + 3/eps**3) == 0)
# 半径 a の球の外の部分の積分 → 0（ε→0）
aa = sp.symbols("a", positive=True)
tail = sp.integrate(-3*eps**2/(rr**2 + eps**2)**sp.Rational(5, 2)*4*sp.pi*rr**2, (rr, aa, sp.oo))
chk("8.2(3) 半径 a の球の外の積分は ε→0 で0", sp.limit(tail, eps, 0) == 0)
# 旧確認問題8.3（問題は外したが、本文「3次の項は打ち消し合い、無視したのは h^4 ほど」の確認として残す）
chk("本文：(x+h)³ と (x-h)³ の展開と和 2x³+6xh²", sp.expand((x+h)**3) == x**3 + 3*x**2*h + 3*x*h**2 + h**3 and sp.expand((x+h)**3 + (x-h)**3) == 2*x**3 + 6*x*h**2)
chk("本文：(x±h)⁴ の展開と和 2x⁴+12x²h²+2h⁴", sp.expand((x+h)**4) == x**4 + 4*x**3*h + 6*x**2*h**2 + 4*x*h**3 + h**4 and sp.expand((x+h)**4 + (x-h)**4) == 2*x**4 + 12*x**2*h**2 + 2*h**4)
chk("本文：差分 6x と 12x²+2h²", sp.expand(((x+h)**3 + (x-h)**3 - 2*x**3)/h**2) == 6*x and sp.expand(((x+h)**4 + (x-h)**4 - 2*x**4)/h**2) == 12*x**2 + 2*h**2)
# 確認問題8.3（新）：x²+y²-3z²
f = x**2 + y**2 - 3*z**2
vals = [f.subs({x: a, y: b, z: c}) for a, b, c in ((1,0,0),(-1,0,0),(0,1,0),(0,-1,0),(0,0,1),(0,0,-1))]
chk(f"8.3 ∇² = -2、となり {vals}、和 -2、平均 -1/3、6(平均-0)/1 = -2", lap(f) == -2 and vals == [1,1,1,1,-3,-3] and sum(vals) == -2 and sp.Rational(sum(vals), 6) == sp.Rational(-1, 3) and 6*sp.Rational(-1, 3) == -2)
chk("8.3 一般の h でも 6/h²(平均-f) = -2", sp.simplify(6/h**2*(six_avg(f) - 0)) == -2)
# 1/r の球面平均（中心 (1/2,0,0)、半径1）= 1 ≠ 2（深追い注意の条件の確認）
import scipy.integrate as si, math
val, _ = si.dblquad(lambda ph, th: math.sin(th)/math.sqrt((0.5 + math.sin(th)*math.cos(ph))**2 + (math.sin(th)*math.sin(ph))**2 + math.cos(th)**2), 0, math.pi, 0, 2*math.pi)
chk(f"1/r の球面平均（原点を囲む球）= {val/(4*math.pi):.6f}（中心の値 2 とは違う）", isclose(val/(4*math.pi), 1.0, rel_tol=1e-6))
# ポアソン方程式の形：φ = q/(4πε0 r) → ∇²φ = -(q/ε0)δ³
q_, e0 = sp.symbols("q varepsilon_0", positive=True)
chk("q/(4πε0)·(-4π) = -q/ε0", sp.simplify(q_/(4*sp.pi*e0)*(-4*sp.pi) + q_/e0) == 0)
# 重力：U = -GMm/r → ∇²U = GMm·4πδ³（なぜこれが必要？ の主張）
G, M, m = sp.symbols("G M m", positive=True)
chk("U = -GMm/r：∇²U = -GMm·∇²(1/r) = 4πGMm δ³（係数）", sp.simplify(-G*M*m*(-4*sp.pi) - 4*sp.pi*G*M*m) == 0)
print("すべて OK" if ok else "NG があります")
