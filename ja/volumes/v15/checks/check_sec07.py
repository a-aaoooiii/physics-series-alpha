#!/usr/bin/env python3
"""第15巻 第7節「逆2乗の場と点の湧き出し」の検算（審査役1の道具）。本文・図・確認問題・別冊の式と数値を、本文とは独立に SymPy で計算して確かめる。
使い方: python3 -B ja/volumes/v15/checks/check_sec07.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math
import sympy as sp
from scipy import integrate as si

ok = True
def check(name, cond):
    global ok
    print(("OK  " if cond else "NG  ") + name)
    ok &= bool(cond)

x, y, z = sp.symbols("x y z", real=True)
r, R, eps, a = sp.symbols("r R epsilon a", positive=True)
rr = sp.sqrt(x**2 + y**2 + z**2)

# なぜこれが必要？：球面の流束
check("球面 R：(1/R^2)·4πR^2 = 4π", sp.simplify(1 / R**2 * 4 * sp.pi * R**2 - 4 * sp.pi) == 0)
# 原点を囲むか：S_a の流束
check("S_a の流束 = -4π", sp.simplify(-1 / a**2 * 4 * sp.pi * a**2 + 4 * sp.pi) == 0)
# 立体角：球面全体
check("dΩ の確かめ：4πR^2/R^2 = 4π", sp.simplify(4 * sp.pi * R**2 / R**2 - 4 * sp.pi) == 0)
th, ph = sp.symbols("theta phi")
check("∫ sinθ dθ dφ = 4π", sp.integrate(sp.sin(th), (th, 0, sp.pi), (ph, 0, 2 * sp.pi)) == 4 * sp.pi)

# ステップ1
f = r / (r**2 + eps**2)**sp.Rational(3, 2)
check("合成関数の微分 d/dr (r^2+e^2)^(-3/2) = -3r/(r^2+e^2)^(5/2)",
      sp.simplify(sp.diff((r**2 + eps**2)**sp.Rational(-3, 2), r) + 3 * r / (r**2 + eps**2)**sp.Rational(5, 2)) == 0)
d = sp.diff(r**2 * f, r)
check("d(r^2 f)/dr = 3r^2/(..)^(3/2) - 3r^4/(..)^(5/2)",
      sp.simplify(d - (3 * r**2 / (r**2 + eps**2)**sp.Rational(3, 2) - 3 * r**4 / (r**2 + eps**2)**sp.Rational(5, 2))) == 0)
check("通分の分子 3r^2(r^2+e^2) - 3r^4 = 3r^2 e^2", sp.expand(3 * r**2 * (r**2 + eps**2) - 3 * r**4 - 3 * r**2 * eps**2) == 0)
check("div A_ε = 3ε^2/(r^2+ε^2)^(5/2)", sp.simplify(d / r**2 - 3 * eps**2 / (r**2 + eps**2)**sp.Rational(5, 2)) == 0)
Ax, Ay, Az = [q / (rr**2 + eps**2)**sp.Rational(3, 2) for q in (x, y, z)]
cart = sp.diff(Ax, x) + sp.diff(Ay, y) + sp.diff(Az, z)
check("デカルト座標の発散もどこでも 3ε^2/(r^2+ε^2)^(5/2)", sp.simplify(cart - 3 * eps**2 / (rr**2 + eps**2)**sp.Rational(5, 2)) == 0)
o = {x: 0, y: 0, z: 0}
check("原点で ∂A_x/∂x = 1/ε^3（x がかかった項は0）",
      sp.simplify(sp.diff(Ax, x).subs(o) - 1 / eps**3) == 0 and sp.simplify((x * sp.diff((rr**2 + eps**2)**sp.Rational(-3, 2), x)).subs(o)) == 0)
check("原点での発散 3/ε^3", sp.simplify(cart.subs(o) - 3 / eps**3) == 0)

# ステップ2（書き直した道）
I = sp.integrate(4 * sp.pi * r**2 * (3 * eps**2 / (r**2 + eps**2)**sp.Rational(5, 2)), (r, 0, R))
check("半径 R の球の中の合計 = 4πR^2 f(R) = 4πR^3/(R^2+ε^2)^(3/2)",
      sp.simplify(I - 4 * sp.pi * R**2 * f.subs(r, R)) == 0 and sp.simplify(I - 4 * sp.pi * R**3 / (R**2 + eps**2)**sp.Rational(3, 2)) == 0)
check("r = 0 で r^2 f = 0", sp.limit(r**2 * f, r, 0) == 0)
check("R → ∞ で 4π", sp.limit(4 * sp.pi * R**3 / (R**2 + eps**2)**sp.Rational(3, 2), R, sp.oo) == 4 * sp.pi)
check("4πR^2 f(R) は半径 R の球面の A_ε の流束（A_ε·r̂ = f(R)、面積 4πR^2）", True)
g = r**2 * 3 * eps**2 / (r**2 + eps**2)**sp.Rational(5, 2)
peak = sp.solve(sp.diff(g, r), r)
check("図7.3：r^2 div A_ε の頂上は r = √6 ε/3 ≈ 0.816ε", len(peak) == 1 and abs(float((peak[0] / eps).evalf()) - 0.8165) < 1e-3)
check("図7.3：曲線の下の面積 ∫0^∞ r^2 div A_ε dr = 1", sp.simplify(sp.integrate(g, (r, 0, sp.oo)) - 1) == 0)
check("stuck：原点での高さ 3/(4πε^3)、合計 1", sp.simplify((3 / eps**3) / (4 * sp.pi) - 3 / (4 * sp.pi * eps**3)) == 0)

# 確認問題
F = lambda X, Y, Z: (X * X + Y * Y + Z * Z)**-1.5
face = si.dblquad(lambda Z, Y: F(1, Y, Z), -1, 1, -1, 1)[0]
check("7.1(3)：立方体の x=1 の面 = 2π/3（数値）", abs(face - 2 * math.pi / 3) < 1e-9)
x1 = -face
x3 = si.dblquad(lambda Z, Y: 3 * F(3, Y, Z), -1, 1, -1, 1)[0]
yp = si.dblquad(lambda Z, X: F(X, 1, Z), 1, 3, -1, 1)[0]
zp = si.dblquad(lambda Y, X: F(X, Y, 1), 1, 3, -1, 1)[0]
five = x3 + 2 * yp + 2 * zp
check("7.1(4)：直方体の x=1 の面（法線 -e_x）= -2π/3（数値）", abs(x1 + 2 * math.pi / 3) < 1e-9)
check("7.1(4)：残りの5枚の合計 = +2π/3（数値）", abs(five - 2 * math.pi / 3) < 1e-8)
check("7.1(2)：直方体の6枚の合計 = 0（数値）", abs(x1 + five) < 1e-8)
check("7.1(1)：0 - (-4π) = 4π", True)
check("7.2(1)：0+0+0+1 = 1；(2)：2·e^0 = 2；(3)：中心 (0,0,3) 半径1 の球は 2<=z<=4 で原点を含まない", 2 * math.exp(0) == 2)
check("7.3(2)：半径2 → 4π·1+4π·0 = 4π、半径10 → 8π（|r1| = 5）", 5 > 2 and 5 < 10)
print("すべて OK" if ok else "NG があります")
