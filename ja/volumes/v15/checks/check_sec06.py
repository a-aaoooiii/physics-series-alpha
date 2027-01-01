#!/usr/bin/env python3
"""第15巻 第6節「対称な場の発散」の検算（審査役1の道具）。本文・図・確認問題・別冊の式と数値を、本文とは独立に SymPy で計算して確かめる。
使い方: python3 -B ja/volumes/v15/checks/check_sec06.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import sympy as sp
x, y, z = sp.symbols("x y z", real=True)
R, h, a, a1, a2 = sp.symbols("R h a a_1 a_2", positive=True)
rr, ss, dr, ds = sp.symbols("r s Delta_r Delta_s", positive=True)
n, m = sp.symbols("n m", real=True)
r = sp.sqrt(x**2 + y**2 + z**2)
sxy = sp.sqrt(x**2 + y**2)
ok = True
def check(name, cond):
    global ok
    res = bool(sp.simplify(cond)) if not isinstance(cond, bool) else cond
    print(("OK  " if res else "NG  ") + name); ok &= res
def div(F): return sp.diff(F[0], x) + sp.diff(F[1], y) + sp.diff(F[2], z)

# 本文：球対称の式（一般の f）とデカルト座標の発散が一致
f = sp.Function("f")
Fc = [f(r) * q / r for q in (x, y, z)]
lhs = sp.simplify(div(Fc))
rhs = (1 / rr**2 * sp.diff(rr**2 * f(rr), rr)).subs(rr, r)
check("球対称の式 = デカルト（一般の f）", sp.simplify(lhs - rhs.doit()) == 0)
g = sp.Function("g")
Gc = [g(sxy) * x / sxy, g(sxy) * y / sxy, 0]
lhs = sp.simplify(div(Gc))
rhs = (1 / ss * sp.diff(ss * g(ss), ss)).subs(ss, sxy)
check("軸対称の式 = デカルト（一般の g）", sp.simplify(lhs - rhs.doit()) == 0)

# 本文：1次の近似（ステップ4）F(r+Δr)-F(r) の Δr の1次の係数 = dF/dr = 4π d(r²f)/dr
F = 4 * sp.pi * rr**2 * f(rr)
ser = sp.series(F.subs(rr, rr + dr) - F, dr, 0, 2).removeO()
check("ステップ4：Δr の1次の係数 = 4π d(r²f)/dr", sp.simplify(ser.coeff(dr, 1) - 4 * sp.pi * sp.diff(rr**2 * f(rr), rr)) == 0)
G = 2 * sp.pi * h * ss * g(ss)
ser = sp.series(G.subs(ss, ss + ds) - G, ds, 0, 2).removeO()
check("円筒：Δs の1次の係数 = 2πh d(s g)/ds", sp.simplify(ser.coeff(ds, 1) - 2 * sp.pi * h * sp.diff(ss * g(ss), ss)) == 0)

# 式を読む：f = r で 3、デカルトでも 3
check("確かめ f=r：式 3", sp.simplify(1 / rr**2 * sp.diff(rr**3, rr)) == 3)
check("確かめ f=r：デカルト 3", div([x, y, z]) == 3)
# f = 1：式 2/r、∂r/∂x = x/r、∂(x/r)/∂x = 1/r - x²/r³、和 2/r
check("f=1：式 2/r", sp.simplify(1 / rr**2 * sp.diff(rr**2, rr) - 2 / rr) == 0)
check("∂r/∂x = x/r", sp.simplify(sp.diff(r, x) - x / r) == 0)
check("商の微分 (1·r - x·x/r)/r² = 1/r - x²/r³", sp.simplify((r - x * (x / r)) / r**2 - (1 / r - x**2 / r**3)) == 0)
check("∂(x/r)/∂x = 1/r - x²/r³", sp.simplify(sp.diff(x / r, x) - (1 / r - x**2 / r**3)) == 0)
check("div r̂ = 2/r（デカルト）", sp.simplify(div([x / r, y / r, z / r]) - 2 / r) == 0)
# 例題：r̂/r² の発散 0、球面の流束 4π
check("div(r̂/r²) = 0（デカルト）", sp.simplify(div([x / r**3, y / r**3, z / r**3])) == 0)
check("球面の流束 4πr²·1/r² = 4π", sp.simplify(4 * sp.pi * rr**2 / rr**2 - 4 * sp.pi) == 0)
# 軸対称の確かめ：g = s で 2、ŝ/s で 0、側面の流束 2πh
check("g=s：式 2", sp.simplify(1 / ss * sp.diff(ss**2, ss)) == 2)
check("g=s：デカルト 1+1+0=2", div([x, y, 0]) == 2)
check("div(ŝ/s) = 0（デカルト）", sp.simplify(div([x / sxy**2, y / sxy**2, 0])) == 0)
check("側面の流束 (1/s)·2πsh = 2πh", sp.simplify(1 / ss * 2 * sp.pi * ss * h - 2 * sp.pi * h) == 0)

# 確認問題6.1
Fn = 4 * sp.pi * rr**(n + 2)
ser = sp.series((rr + dr)**(n + 2), dr, 0, 2).removeO()
check("6.1(1)：(r+Δr)^(n+2) の1次の係数 (n+2) r^(n+1)", sp.simplify(ser.coeff(dr, 1) - (n + 2) * rr**(n + 1)) == 0)
check("6.1(1)：4π(n+2)r^(n+1)Δr / (4πr²Δr) = (n+2) r^(n-1)", sp.simplify(4 * sp.pi * (n + 2) * rr**(n + 1) * dr / (4 * sp.pi * rr**2 * dr) - (n + 2) * rr**(n - 1)) == 0)
check("6.1(1)：式 (1/r²) d(r^(n+2))/dr と一致", sp.simplify(1 / rr**2 * sp.diff(rr**(n + 2), rr) - (n + 2) * rr**(n - 1)) == 0)
for nn in (0, -1, 1, 2, -2, 3, sp.Rational(1, 2)):
    cart = sp.simplify(div([r**nn * q / r for q in (x, y, z)]))
    check(f"6.1：n = {nn} でデカルト = (n+2) r^(n-1)", sp.simplify(cart - (nn + 2) * r**(nn - 1)) == 0)
check("6.1(2)：n = -2 で流束 4πr²·r^(-2) = 4π", sp.simplify(4 * sp.pi * rr**2 * rr**-2 - 4 * sp.pi) == 0)
A3 = [q / (x**2 + y**2 + z**2) for q in (x, y, z)]
check("6.1(3)：(x,y,z)/(x²+y²+z²) = r^(-1) r̂", all(sp.simplify(Ai - r**-1 * q / r) == 0 for Ai, q in zip(A3, (x, y, z))))
check("6.1(3)：殻の式で 1/r²", sp.simplify((-1 + 2) * rr**(-1 - 1) - 1 / rr**2) == 0)
check("6.1(3)：商の微分 ((x²+y²+z²) - x·2x)/(x²+y²+z²)² = 1/r² - 2x²/r⁴",
      sp.simplify(((x**2 + y**2 + z**2) - 2 * x**2) / (x**2 + y**2 + z**2)**2 - (1 / r**2 - 2 * x**2 / r**4)) == 0)
check("6.1(3)：∂A_x/∂x = 1/r² - 2x²/r⁴", sp.simplify(sp.diff(A3[0], x) - (1 / r**2 - 2 * x**2 / r**4)) == 0)
check("6.1(3)：デカルト 3/r² - 2/r² = 1/r²", sp.simplify(div(A3) - 1 / r**2) == 0)
check("6.1(3)：df/dr と取り違えると -1/r²", sp.diff(1 / rr, rr) == -1 / rr**2)

# 確認問題6.2
fin, fout = rr, R**3 / rr**2
check("6.2(1)：内 3、外 0", sp.simplify(1 / rr**2 * sp.diff(rr**2 * fin, rr)) == 3 and sp.simplify(1 / rr**2 * sp.diff(rr**2 * fout, rr)) == 0)
check("6.2(2)：r=R で f の値がつながる", sp.simplify(fin.subs(rr, R) - fout.subs(rr, R)) == 0)
check("6.2：r=R で傾きがとぶ（内 1、外 -2）", sp.diff(fin, rr).subs(rr, R) == 1 and sp.simplify(sp.diff(fout, rr).subs(rr, R)) == -2)
check("6.2(3)：f(2R) = R/4", sp.simplify(fout.subs(rr, 2 * R) - R / 4) == 0)
check("6.2(3)：面積 16πR²、流束 4πR³", sp.simplify(4 * sp.pi * (2 * R)**2 - 16 * sp.pi * R**2) == 0 and sp.simplify(R / 4 * 16 * sp.pi * R**2 - 4 * sp.pi * R**3) == 0)
vol = sp.integrate(3 * 4 * sp.pi * rr**2, (rr, 0, R)) + sp.integrate(0 * rr, (rr, R, 2 * R))
check("6.2(3)：発散の体積積分 4πR³", sp.simplify(vol - 4 * sp.pi * R**3) == 0)
check("6.2(3)：境目 r=R の流束（内から出る = 外へ入る）4πR³", sp.simplify(fin.subs(rr, R) * 4 * sp.pi * R**2 - fout.subs(rr, R) * 4 * sp.pi * R**2) == 0)
# 値までとぶ場では合わない（審査記録の例）
fbad = 2 * R**3 / rr**2
check("6.2 参考：外を 2R³/r² にすると流束 8πR³ ≠ 4πR³", sp.simplify(fbad.subs(rr, 2 * R) * 4 * sp.pi * (2 * R)**2 - 8 * sp.pi * R**3) == 0)

# 確認問題6.3
ser = sp.series((ss + ds)**(m + 1), ds, 0, 2).removeO()
check("6.3(1)：(s+Δs)^(m+1) の1次の係数 (m+1) s^m", sp.simplify(ser.coeff(ds, 1) - (m + 1) * ss**m) == 0)
check("6.3(1)：2πh(m+1)s^mΔs / (2πshΔs) = (m+1) s^(m-1)", sp.simplify(2 * sp.pi * h * (m + 1) * ss**m * ds / (2 * sp.pi * ss * h * ds) - (m + 1) * ss**(m - 1)) == 0)
for mm in (1, -1, 2, 0):
    cart = sp.simplify(div([sxy**mm * x / sxy, sxy**mm * y / sxy, 0]))
    check(f"6.3：m = {mm} でデカルト = (m+1) s^(m-1)", sp.simplify(cart - (mm + 1) * sxy**(mm - 1)) == 0)
check("6.3(2)：側面の流束 2πh（a によらない）", sp.simplify(1 / a * 2 * sp.pi * a * h - 2 * sp.pi * h) == 0)
# 単位の確かめ（次元）：(1/r²) d(r² f)/dr ～ f/m
print("すべて OK" if ok else "NG があります")
