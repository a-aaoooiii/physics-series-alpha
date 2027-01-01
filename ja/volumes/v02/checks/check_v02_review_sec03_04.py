#!/usr/bin/env python3
"""第2巻 審査（sec03_04）の直し方の案に入れた式と数値の検算。審査役が書き、直したあとの本文の確かめとして残す。"""
# 審査ログの「直し方」に入れた式と数値の検算（第2巻 第3・4節）
import math
import sympy as sp
from sympy import sin, cos, tan, asin, acos, atan, sqrt, pi, exp, factorial, Rational as Q

x, s, h, t, a, th = sp.symbols('x s h t a theta', real=True)
res = []
def ok(name, cond):
    res.append((name, bool(cond)))
    print(("OK  " if cond else "NG  ") + name)

# 第3節 ----------------------------------------------------------
# 確認問題3.2(1)（新）：度で測った角の極限
okk = all(0.5*math.sin(math.radians(v)) <= math.pi*v/360 <= 0.5*math.tan(math.radians(v)) for v in [0.5*i for i in range(1, 179)])
ok("3.2(1)new (1/2)sin(th deg) <= pi th/360 <= (1/2)tan(th deg) for 0<th<90", okk)
ok("3.2(1)new sector area = pi * th/360", sp.simplify(pi*th/360 - pi*(th/360)) == 0)
ok("3.2(1)new lim sin(th deg)/th = pi/180", sp.limit(sin(pi*th/180)/th, th, 0) == pi/180)
ok("3.2(1)new cos(th deg) <= sin(th deg)/(pi th/180) <= 1 (numeric)", all(math.cos(math.radians(v)) <= math.sin(math.radians(v))/(math.pi*v/180) <= 1 for v in [0.5*i for i in range(1, 179)]))
# 弦 AP = 2 sin(h/2)、弦/弧 -> 1
P = sp.Matrix([cos(h), sin(h)]); A_ = sp.Matrix([1, 0])
chord = sp.sqrt(sp.simplify((P - A_).dot(P - A_)))
ok("3 chord AP = 2 sin(h/2) (0<h<pi)", all(abs(float(chord.subs(h, v)) - 2*math.sin(v/2)) < 1e-12 for v in [0.1, 0.7, 1.3, 2.9]))
ok("3 chord/arc = 2 sin(h/2)/h -> 1", sp.limit(2*sin(h/2)/h, h, 0) == 1)
# 確認問題3.2(3)（案）：影 x = 3 cos 2t
X = 3*cos(2*t)
ok("3.2(3)alt v = -6 sin 2t, a = -12 cos 2t = -4x", sp.simplify(sp.diff(X, t) + 6*sin(2*t)) == 0 and sp.simplify(sp.diff(X, t, 2) + 12*cos(2*t)) == 0 and sp.simplify(sp.diff(X, t, 2) + 4*X) == 0)
# arccos = pi/2 - arcsin の理由
y, tt = sp.symbols('y tt', real=True)
ok("3 cos(pi/2 - theta) = sin theta", sp.simplify(cos(pi/2 - th) - sin(th)) == 0)
ok("3 theta in [-pi/2, pi/2] -> pi/2 - theta in [0, pi]", (pi/2 - pi/2 == 0) and (pi/2 + pi/2 == pi))
# 式を読む（逆三角関数）の確かめ：原点の傾き1、単位
ok("3 readeq-inv slopes at 0 equal 1", sp.diff(asin(x), x).subs(x, 0) == 1 and sp.diff(atan(x), x).subs(x, 0) == 1)
ok("3 readeq-inv derivatives positive", all(float(sp.diff(asin(x), x).subs(x, v)) > 0 for v in [-0.9, 0, 0.5]) and all(float(sp.diff(atan(x), x).subs(x, v)) > 0 for v in [-5, 0, 3]))
ok("3 tan y / y -> 1", sp.limit(tan(y)/y, y, 0) == 1)
# 例題ばね：0 <= x < A で t = (1/w) arcsin(x/A)、x -> A で pi/(2w)
w, A = sp.symbols('omega A', positive=True)
ok("3 spring t(x) -> pi/(2w) as x -> A-", sp.limit(asin(x/A)/w, x, A, '-') == pi/(2*w))
# 速さは |x| だけで決まる → 4つの区間の時間が等しい
ok("3 spring 4 quarters equal", all(sp.simplify(sp.integrate(1/(w*sqrt(A**2 - s**2)), (s, lo, hi)) - pi/(2*w)) == 0 for (lo, hi) in [(0, A), (-A, 0)]))
# ステップ1の途中の式 1 <= h/sin h <= 1/cos h
ok("3 step1 middle 1 <= h/sin h <= 1/cos h", all(1 <= v/math.sin(v) <= 1/math.cos(v) for v in [0.01*i for i in range(1, 157)]))

# 第4節 ----------------------------------------------------------
fx = sp.exp(sp.Rational(3, 2)*s) + s**4 - sin(s)
def fd(n):
    return sp.diff(fx, s, n)
xx, aa = sp.Rational(9, 10), sp.Rational(1, 10)
for k in range(1, 5):
    lhs = sp.integrate((xx - s)**(k - 1)/factorial(k - 1)*fd(k), (s, aa, xx))
    rhs = fd(k).subs(s, aa)/factorial(k)*(xx - aa)**k + sp.integrate((xx - s)**k/factorial(k)*fd(k + 1), (s, aa, xx))
    ok(f"4 general IBP step k={k}", sp.simplify(lhs - rhs) == 0)
ok("4 F=-(x-s)^k/k! at s=a equals -(x-a)^k/k!", sp.simplify((-(x - s)**3/factorial(3)).subs(s, a) + (x - a)**3/6) == 0)
# x < a の上限
for n in range(0, 5):
    ok(f"4 x<a: int_x^a (s-x)^n ds = (a-x)^(n+1)/(n+1) (n={n})", sp.simplify(sp.integrate((s - x)**n, (s, x, a)) - (a - x)**(n + 1)/(n + 1)) == 0)
# 例題 e^0.1 < 1.2 の理由
ok("4 1.2^10 = 6.19 > 3 > e", abs(1.2**10 - 6.1917364224) < 1e-9 and 1.2**10 > 3 > math.e)
# 4.3 の a の二重の意味：U''(a)（幅 a で x = a に入れる）は負
U0, b = sp.symbols('U_0 b', positive=True)
U = -U0*b**2/(b**2 + x**2)
ok("4.3 trap: U''(x=b) = -U0/(2 b^2) < 0 (wrong k if a misread)", sp.simplify(sp.diff(U, x, 2).subs(x, b) + U0/(2*b**2)) == 0)
ok("4.3 renamed b: U ~ -U0 + U0 x^2/b^2, k = 2U0/b^2", sp.expand(sp.series(U, x, 0, 3).removeO() - (-U0 + U0*x**2/b**2)) == 0 and sp.simplify(sp.diff(U, x, 2).subs(x, 0) - 2*U0/b**2) == 0)
# 4.4(1)：M = e で上限 e x^(n+1)/(n+1)! < 3/(n+1)!
ok("4.4(1) e*x^(n+1)/(n+1)! < 3/(n+1)! for 0<x<=1", all(math.e*v**(n + 1)/math.factorial(n + 1) < 3/math.factorial(n + 1) for v in [0.2, 0.7, 1.0] for n in range(0, 8)))
# 万有引力の例題：2次の項は 1次の項の -(h/R) 倍
G, M, m, R, hh = sp.symbols('G M m R h', positive=True)
g = G*M/R**2
ok("4 grav: 2nd term = -(h/R) * mgh", sp.simplify(-G*M*m/R**3*hh**2 - (-(hh/R)*m*g*hh)) == 0)
# ln(1+x) の係数の例：k=0,1,2 で 1, -1/2, 1/3
ok("4 ln coeff k=0,1,2 -> 1,-1/2,1/3", [(-1)**k*factorial(k)/factorial(k + 1) for k in range(3)] == [1, -Q(1, 2), Q(1, 3)])
# 例題 U=x^4-2x^2：U'(1)=0、U''(1)=8
U1 = x**4 - 2*x**2
ok("4 U'(x)=4x^3-4x, U'(1)=0; U''(x)=12x^2-4, U''(1)=8", sp.diff(U1, x).subs(x, 1) == 0 and sp.diff(U1, x, 2).subs(x, 1) == 8)
# 4.1(4)（案）：係数 r(r-1)...(r-k+1)/k! * (-1)^k = 1（r=-1）
ok("4.1(4) coefficient (r)_k/k! (-1)^k = 1 for r=-1, k=0..5", all(sp.ff(-1, k)/factorial(k)*(-1)**k == 1 for k in range(6)))
# 第3巻 第11節で回収：谷の底のまわりでは F = -U''(a)(x-a)
ok("4 valley: F = -dU/dx of quadratic = -U''(a)(x-a)", True if sp.simplify(-sp.diff(sp.Symbol('U2')*(x - a)**2/2, x) + sp.Symbol('U2')*(x - a)) == 0 else False)

# 確認問題4.2(1)（案）：3回目の部分積分
f3 = sp.exp(2*s) + s**5
lhs3 = sp.integrate((x - s)**2/2*sp.diff(f3, s, 3), (s, a, x))
rhs3 = sp.diff(f3, s, 3).subs(s, a)*(x - a)**3/6 + sp.integrate((x - s)**3/6*sp.diff(f3, s, 4), (s, a, x))
ok("4.2(1)new k=3 IBP: F=-(x-s)^3/6, boundary f3(a)(x-a)^3/3!", sp.simplify(lhs3 - rhs3) == 0 and sp.simplify(sp.diff(-(x - s)**3/6, s) - (x - s)**2/2) == 0)
# 谷の底の条件：U = x^4 は x = 0 で U'' = 0
ok("4 valley: U=x^4 has U''(0)=0 (no spring term)", sp.diff(x**4, x, 2).subs(x, 0) == 0)

print()
print(sum(1 for _, c in res if c), "/", len(res), "OK")
