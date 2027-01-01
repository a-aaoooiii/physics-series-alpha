#!/usr/bin/env python3
"""第2巻 審査（sec07_08）の直し方の案に入れた式と数値の検算。審査役が書き、直したあとの本文の確かめとして残す。"""
"""審査ログの直し方の案に入れた式の検算"""
import sympy as sp
from sympy import I, sin, cos, exp, atan, Rational as R, symbols, sqrt, log, series, factorial
th, om, t, x, y = symbols('theta omega t x y', real=True)
res = []
def ok(n, c): res.append((n, bool(c)))
z0 = lambda e: sp.simplify(sp.expand(e)) == 0
# 例題の書きかえ
lhs = 3*(exp(I*om*t)+exp(-I*om*t))/2 + 4*(exp(I*om*t)-exp(-I*om*t))/(2*I)
ok("案 4/(2i) = -2i", sp.simplify(4/(2*I) + 2*I) == 0)
ok("案 1行目 = 3cos+4sin", z0(sp.expand_complex(lhs) - (3*cos(om*t)+4*sin(om*t))))
ok("案 2行目 = 1行目", z0(sp.expand_complex(((3-4*I)*exp(I*om*t) + (3+4*I)*exp(-I*om*t))/2 - lhs)))
phi = atan(R(4,3))
ok("案 3+4i = 5e^{iφ}", z0(sp.expand_complex(5*exp(I*phi)) - (3+4*I)))
ok("案 3-4i = 5e^{-iφ}", z0(sp.expand_complex(5*exp(-I*phi)) - (3-4*I)))
ok("案 5(e^{i(ωt-φ)}+e^{-i(ωt-φ)})/2 = 5cos(ωt-φ) = 3cos+4sin", z0(sp.expand_complex(5*(exp(I*(om*t-phi))+exp(-I*(om*t-phi)))/2) - sp.expand_trig(5*cos(om*t-phi))) and z0(sp.expand_trig(5*cos(om*t-phi)) - (3*cos(om*t)+4*sin(om*t))))
# 7.1(3)
terms = [(-I*th)**k for k in range(6)]
ok("案7.1(3) (-iθ)^k の並び", [sp.expand(q) for q in terms] == [1, -I*th, -th**2, I*th**3, th**4, -I*th**5])
S5 = sum((-I*th)**k/factorial(k) for k in range(6))
ok("案7.1(3) 部分和の式", z0(S5 - ((1 - th**2/2 + th**4/24) - I*(th - th**3/6 + th**5/120))))
ok("案7.1(3) 実部 = cos の5次まで", z0(sp.re(sp.expand(S5)) - series(cos(th), th, 0, 6).removeO()))
ok("案7.1(3) 虚部 = -sin の5次まで", z0(sp.im(sp.expand(S5)) + series(sin(th), th, 0, 6).removeO()))
# 双曲線関数の式を読む
ch = (exp(x)+exp(-x))/2; sh = (exp(x)-exp(-x))/2
ok("案 cosh(-x)=cosh x, sinh(-x)=-sinh x", z0(ch.subs(x,-x)-ch) and z0(sh.subs(x,-x)+sh))
ok("案 x大で cosh, sinh ~ e^x/2", sp.limit(ch/(exp(x)/2), x, sp.oo) == 1 and sp.limit(sh/(exp(x)/2), x, sp.oo) == 1)
ok("案 cosh0=1, sinh0=0", ch.subs(x,0) == 1 and sh.subs(x,0) == 0)
# arsinh の途中
ok("案 2つの解の積 = -1", z0((y+sqrt(y**2+1))*(y-sqrt(y**2+1)) + 1))
ok("案 (√(y²+1))' = y/√(y²+1)", z0(sp.diff(sqrt(y**2+1), y) - y/sqrt(y**2+1)))
# 第8節 tan
ok("案 θ/(1-θ²/2) の2次までは θ（3次の項から変わる）", series(th/(1-th**2/2), th, 0, 3).removeO() == th and series(th/(1-th**2/2), th, 0, 4).removeO().coeff(th, 3) != 0)
# 第8節 抵抗の C（球の例：C = π C_d / 2、C_d ≈ 0.47 で 0.74 は1の桁）
ok("参考 球の C ≈ 0.74", abs(float(sp.pi)*0.47/2 - 0.74) < 0.01)
# 第8節 単振動の周期（第3節の例題と同じ計算）
A_, w_ = symbols('A w', positive=True)
tt = sp.integrate(1/(w_*sqrt(A_**2 - y**2)), (y, 0, A_))
ok("案 ばねの例題：0→A に π/(2ω)、周期 2π/ω", z0(sp.simplify(4*tt - 2*sp.pi/w_)))
bad = [n for n, c in res if not c]
for n, c in res: print(("OK  " if c else "NG  ") + n)
print(f"\n{len(res)} 項目、NG {len(bad)} 件")
