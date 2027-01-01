#!/usr/bin/env python3
"""第2巻「近似の技術」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy で計算して確かめる。
使い方: python3 -B ja/volumes/v02/checks/check_v02.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import sympy as sp

x, h, t, s, u = sp.symbols("x h t s u", real=True)
xp = sp.symbols("xp", positive=True)
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(a - b)) == 0


def close(a, b, tol):
    return abs(float(a) - float(b)) <= tol


# ── 第1節 ─────────────────────────────────────────
check("1 例題 √4.1 ≈ 2.025、本当 2.024845…、ずれ 0.00015", close(sp.sqrt(sp.Rational(41, 10)), 2.024845, 1e-6) and close(2.025 - sp.sqrt(sp.Rational(41, 10)), 0.00015, 1e-5))
for expr, approx in ((sp.sqrt(1 + x), 1 + x / 2), (1 / (1 + x), 1 - x), (1 / (1 + x) ** 2, 1 - 2 * x)):
    check(f"1 表 {expr} の1次の近似 = {approx}", eq(sp.series(expr, x, 0, 2).removeO(), approx))
check("1 表の値", close(sp.sqrt(1.1), 1.04881, 6e-6) and close(sp.sqrt(1.01), 1.004988, 6e-7) and close(1 / 1.1, 0.90909, 6e-6) and close(1 / 1.01, 0.990099, 6e-7) and close(1 / 1.1**2, 0.82645, 6e-6) and close(1 / 1.01**2, 0.980296, 6e-7))
check("1 表の文：1/(1+x) のずれ 0.009 → 0.0001", close(1 / 1.1 - 0.9, 0.009, 2e-4) and close(1 / 1.01 - 0.99, 0.0001, 2e-6))
check("1 例題 重力 2h/R ≈ 0.0031", close(2 * 1.0e4 / 6.4e6, 0.0031, 5e-5))
check("1 例題 重力 (1 + h/R)^(−2) の1次 = 1 − 2h/R", eq(sp.series((1 + x) ** -2, x, 0, 2).removeO(), 1 - 2 * x))
a_, M_ = sp.symbols("a M", positive=True)
check("1 step3 ∫a^(a+h) M(s − a) ds = M h²/2", eq(sp.integrate(M_ * (s - a_), (s, a_, a_ + h)), M_ * h**2 / 2))
fpp = sp.diff(sp.sqrt(xp), xp, 2)
check("1 例題 √ の f'' = −1/(4x^(3/2))、M = 1/32、上限 0.000156", eq(fpp, -1 / (4 * xp ** sp.Rational(3, 2))) and abs(fpp.subs(xp, 4)) == sp.Rational(1, 32) and close(sp.Rational(1, 64) * sp.Rational(1, 100), 0.000156, 1e-6))
check("1 例題 実際のずれ 0.000154 ≤ 上限", close(2.025 - sp.sqrt(4.1), 0.000154, 1e-6) and 2.025 - float(sp.sqrt(4.1)) <= 1 / 6400)
C_, r_ = sp.symbols("C r", positive=True)
check("1 step4 Δy/y ≈ r Δx/x", eq(sp.diff(C_ * xp**r_, xp) * x / (C_ * xp**r_), r_ * x / xp))
# 確認問題
f13 = xp ** sp.Rational(1, 3)
check("1.1(1) f'(8) = 1/12、近似 2.02、M = 1/144、上限 0.0002、本当 2.01980", sp.diff(f13, xp).subs(xp, 8) == sp.Rational(1, 12) and 2 + sp.Rational(24, 100) / 12 == sp.Rational(202, 100) and abs(sp.diff(f13, xp, 2).subs(xp, 8)) == sp.Rational(1, 144) and sp.Rational(1, 288) * sp.Rational(24, 100) ** 2 == sp.Rational(2, 10000) and close(8.24 ** (1 / 3), 2.01980, 1e-5) and 2.02 - 8.24 ** (1 / 3) <= 0.0002)
check("1.1(2) 1/0.98 ≈ 1.02、本当 1.020408", close(1 / 0.98, 1.020408, 1e-6))
check("1.2 1.01（1.009950）、0.91（0.915141…）、1.03（1.031421）", close(1.02**0.5, 1.009950, 1e-6) and close(1.03**-3, 0.915141, 1e-6) and close((1 - 0.06) ** -0.5, 1.031421, 1e-6))
check("1.3(1) h = 44.1、Δh ≈ 2.94、6.7%", close(0.5 * 9.8 * 9, 44.1, 1e-9) and close(9.8 * 3 * 0.1, 2.94, 1e-9) and close(2.94 / 44.1, 0.0667, 1e-4))
check("1.4 f'' = 2/(1+x)³、ずれ = x²/(1+x)", eq(sp.diff(1 / (1 + x), x, 2), 2 / (1 + x) ** 3) and eq(sp.together(1 / (1 + x) - (1 - x)), x**2 / (1 + x)))

# ── 第2節 ─────────────────────────────────────────
aa, bb = sp.symbols("a b", positive=True)
ss = sp.symbols("ss", positive=True)
check("2 step1 置換 t = as で ∫a^(ab) dt/t = ln b", sp.simplify(sp.integrate(1 / (aa * ss) * aa, (ss, 1, bb)) - sp.log(bb)) == 0)
check("2 ln(ab) = ln a + ln b、ln(1/b) = −ln b、ln(a^r) = r ln a", sp.expand_log(sp.log(aa * bb)) == sp.log(aa) + sp.log(bb) and sp.expand_log(sp.log(1 / bb)) == -sp.log(bb) and sp.expand_log(sp.log(aa ** sp.Rational(3, 7)), force=True) == sp.Rational(3, 7) * sp.log(aa))
check("2 ln 2 ≈ 0.693、e ≈ 2.71828", close(sp.log(2), 0.693, 5e-4) and close(sp.E, 2.71828, 5e-6))
check("2 (e^x)' = e^x、(a^x)' = a^x ln a、(x^r)' = r x^(r−1)（r = √2）", sp.diff(sp.exp(x), x) == sp.exp(x) and eq(sp.diff(aa**x, x), aa**x * sp.log(aa)) and eq(sp.diff(xp ** sp.sqrt(2), xp), sp.sqrt(2) * xp ** (sp.sqrt(2) - 1)))
check("2 (ln(−x))' = 1/x", eq(sp.diff(sp.log(-x), x), 1 / x))
check("2 例題 (1 + 1/n)^n：n=1,10,100,1000 → 2, 2.5937, 2.7048, 2.7169", close(2, 2, 0) and close((1 + 1 / 10) ** 10, 2.5937, 5e-5) and close((1 + 1 / 100) ** 100, 2.7048, 5e-5) and close((1 + 1 / 1000) ** 1000, 2.7169, 5e-5))
k_ = sp.symbols("k")
yf = sp.Function("y")
check("2 step3 (y e^(−kt))' = (y' − k y) e^(−kt)", eq(sp.diff(yf(t) * sp.exp(-k_ * t), t), (sp.diff(yf(t), t) - k_ * yf(t)) * sp.exp(-k_ * t)))
lam = sp.symbols("lambda", positive=True)
check("2 例題 半減期 = ln2/λ、炭素14 で 2 半減期 → 1/4", sp.solve(sp.exp(-lam * t) - sp.Rational(1, 2), t) == [sp.log(2) / lam] and sp.Rational(1, 2) ** (11460 // 5730) == sp.Rational(1, 4))
check("2.1(2) 導関数", eq(sp.diff(sp.log(1 + x**2), x), 2 * x / (1 + x**2)) and eq(sp.diff(sp.exp(-x**2 / 2), x), -x * sp.exp(-x**2 / 2)) and eq(sp.diff(x * sp.exp(-x), x), (1 - x) * sp.exp(-x)) and eq(sp.diff(2**x, x), 2**x * sp.log(2)))
check("2.1(3) 1、(e − 1)/2、(ln 3)/2", sp.integrate(1 / x, (x, 1, sp.E)) == 1 and sp.simplify(sp.integrate(x * sp.exp(x**2), (x, 0, 1)) - (sp.E - 1) / 2) == 0 and sp.simplify(sp.integrate(1 / (2 * x + 1), (x, 0, 1)) - sp.log(3) / 2) == 0)
check("2.2 λ ≈ 0.0866、30 日で 0.074、1% まで 53 日", close(0.693 / 8.0, 0.0866, 5e-5) and close(2 ** -3.75, 0.0743, 5e-5) and close(0.125 * 0.595, 0.074, 5e-4) and close(4.605 / 0.0866, 53.2, 0.05) and close(0.5 ** 6.6, 0.01, 0.0006))
check("2.3 e^(−0.472) ≈ 0.624、半分の高さ 5.5 km", close(sp.exp(-0.472), 0.624, 5e-4) and close(3.776 / 8.0, 0.472, 1e-9) and close(8.0 * 0.693, 5.5, 0.05))
nn = sp.symbols("n", positive=True)
check("2.4 n ln(1 + x/n) → x、月 2.613、日 2.7146", sp.limit(nn * sp.log(1 + sp.Rational(3, 2) / nn), nn, sp.oo) == sp.Rational(3, 2) and close((1 + 1 / 12) ** 12, 2.613, 5e-4) and close((1 + 1 / 365) ** 365, 2.7146, 5e-5) and close(1.5**2, 2.25, 0))

# ── 第3節 ─────────────────────────────────────────
hh_ = sp.symbols("hh", positive=True)
check("3 sin h/h → 1、(1 − cos h)/h → 0", sp.limit(sp.sin(h) / h, h, 0) == 1 and sp.limit((1 - sp.cos(h)) / h, h, 0) == 0)
check("3 半角 1 − cos h = 2 sin²(h/2)", eq(sp.expand_trig(2 * sp.sin(h / 2) ** 2 - (1 - sp.cos(h))).rewrite(sp.cos), 0) or sp.simplify(2 * sp.sin(h / 2) ** 2 - (1 - sp.cos(h))) == 0)
check("3 不等式 sin h ≤ h ≤ tan h（h = 0.1, 0.5, 1.2）", all(sp.sin(v) <= v <= sp.tan(v) for v in (0.1, 0.5, 1.2)))
check("3 導関数 sin, cos, tan", sp.diff(sp.sin(x), x) == sp.cos(x) and sp.diff(sp.cos(x), x) == -sp.sin(x) and sp.simplify(sp.diff(sp.tan(x), x) - 1 / sp.cos(x) ** 2) == 0)
check("3 度で測ると (π/180) cos", sp.simplify(sp.diff(sp.sin(sp.pi * x / 180), x) - sp.pi / 180 * sp.cos(sp.pi * x / 180)) == 0)
A_, w_ = sp.symbols("A omega", positive=True)
xs = A_ * sp.cos(w_ * t)
check("3 例題 影 a = −ω² x", eq(sp.diff(xs, t, 2), -w_**2 * xs))
check("3 (arcsin x)' = 1/√(1−x²)、(arctan x)' = 1/(1+x²)", eq(sp.diff(sp.asin(x), x), 1 / sp.sqrt(1 - x**2)) and eq(sp.diff(sp.atan(x), x), 1 / (1 + x**2)))
check("3 arcsin(1/2) = π/6、arctan 1 = π/4、arccos = π/2 − arcsin", sp.asin(sp.Rational(1, 2)) == sp.pi / 6 and sp.atan(1) == sp.pi / 4 and all(abs(float(sp.acos(v) - (sp.pi / 2 - sp.asin(v)))) < 1e-12 for v in (sp.Rational(1, 3), sp.Rational(-4, 5), sp.Rational(9, 10))))
check("3 積分公式（arcsin(x/a)、(1/a) arctan(x/a)）", eq(sp.diff(sp.asin(x / A_), x), 1 / sp.sqrt(A_**2 - x**2)) or sp.simplify(sp.diff(sp.asin(x / A_), x) - 1 / sp.sqrt(A_**2 - x**2)) == 0)
check("3 積分公式 arctan", sp.simplify(sp.diff(sp.atan(x / A_) / A_, x) - 1 / (A_**2 + x**2)) == 0)
check("3 例題 ばね t = (1/ω) arcsin(x/A)、x = A sin ωt、周期 2π/ω", sp.simplify(sp.integrate(1 / (w_ * sp.sqrt(A_**2 - s**2)), (s, 0, A_ / 2)) - sp.asin(sp.Rational(1, 2)) / w_) == 0 and sp.simplify(4 * sp.asin(1) / w_ - 2 * sp.pi / w_) == 0)
check("3.1 導関数", sp.diff(sp.sin(3 * x), x) == 3 * sp.cos(3 * x) and eq(sp.diff(sp.cos(x) ** 2, x), -2 * sp.sin(x) * sp.cos(x)) and eq(sp.diff(x * sp.sin(x), x), sp.sin(x) + x * sp.cos(x)) and sp.simplify(sp.diff(sp.tan(x / 2), x) - 1 / (2 * sp.cos(x / 2) ** 2)) == 0 and eq(sp.diff(sp.sin(w_ * t + 2), t), w_ * sp.cos(w_ * t + 2)))
check("3.2 cos(x + π/2) = −sin x、y = 3 sin 2x で y'' = −4y", sp.simplify(sp.cos(x + sp.pi / 2) + sp.sin(x)) == 0 and eq(sp.diff(3 * sp.sin(2 * x), x, 2), -4 * 3 * sp.sin(2 * x)))
check("3.3(1) −π/6、π/3、π/2", sp.asin(-sp.Rational(1, 2)) == -sp.pi / 6 and sp.atan(sp.sqrt(3)) == sp.pi / 3 and sp.acos(0) == sp.pi / 2)
check("3.3(2) 2/(1+4x²)、1/√(4−x²)", eq(sp.diff(sp.atan(2 * x), x), 2 / (1 + 4 * x**2)) and sp.simplify(sp.diff(sp.asin(x / 2), x) - 1 / sp.sqrt(4 - x**2)) == 0)
check("3.3(3) π/6、π/8", sp.simplify(sp.integrate(1 / sp.sqrt(1 - x**2), (x, 0, sp.Rational(1, 2))) - sp.pi / 6) == 0 and sp.simplify(sp.integrate(1 / (4 + x**2), (x, 0, 2)) - sp.pi / 8) == 0)
check("3.4 ω = 10、周期 0.63、π/60 ≈ 0.052、π/20 ≈ 0.157、π/30 ≈ 0.105", sp.sqrt(sp.Rational(50, 1) / sp.Rational(1, 2)) == 10 and close(2 * sp.pi / 10, 0.63, 0.005) and close(sp.pi / 60, 0.052, 0.0005) and close(sp.pi / 20, 0.157, 0.0005) and close(sp.pi / 30, 0.105, 0.0005))

# ── 第4節 ─────────────────────────────────────────
f_ = sp.Function("f")
aa4 = sp.symbols("a4")
# 剰余の式：具体的な関数で確かめる
for fun in (sp.exp(x), sp.sin(x), sp.log(1 + x)):
    for n in (1, 2, 3):
        poly = sum(sp.diff(fun, x, k).subs(x, 0) / sp.factorial(k) * x**k for k in range(n + 1))
        R = sp.integrate(((x - s) ** n / sp.factorial(n) * sp.diff(fun, x, n + 1).subs(x, s)), (s, 0, x))
        check(f"4 テイラーの定理 {fun}, n = {n}", sp.simplify(fun - poly - R) == 0)
check("4 剰余の上限 ∫ (x−s)^n/n! = x^(n+1)/(n+1)!", all(eq(sp.integrate((x - s) ** n / sp.factorial(n), (s, 0, x)), x ** (n + 1) / sp.factorial(n + 1)) for n in range(1, 5)))
for fun, ser in ((sp.exp(x), 1 + x + x**2 / 2 + x**3 / 6), (sp.sin(x), x - x**3 / 6), (sp.cos(x), 1 - x**2 / 2 + x**4 / 24), (sp.log(1 + x), x - x**2 / 2 + x**3 / 3)):
    check(f"4 展開 {fun}", eq(sp.series(fun, x, 0, 4 if fun != sp.cos(x) else 5).removeO(), ser))
rr = sp.symbols("r")
check("4 (1+x)^r の展開", eq(sp.series((1 + x) ** rr, x, 0, 4).removeO(), 1 + rr * x + rr * (rr - 1) / 2 * x**2 + rr * (rr - 1) * (rr - 2) / 6 * x**3))
check("4 ln(1+x) の k 回目の導関数 (−1)^k k!/(1+x)^(k+1)", all(eq(sp.diff(1 / (1 + x), x, k), (-1) ** k * sp.factorial(k) / (1 + x) ** (k + 1)) for k in range(5)))
check("4 例題 e^0.1 ≈ 1.105、上限 0.0002、誤差 0.00017", close(1.2 / 6 * 0.001, 0.0002, 1e-12) and close(sp.exp(0.1) - 1.105, 0.00017, 5e-6))
U4 = x**4 - 2 * x**2
check("4 例題 U = x⁴ − 2x² の x = 1 で U' = 0、U'' = 8", sp.diff(U4, x).subs(x, 1) == 0 and sp.diff(U4, x, 2).subs(x, 1) == 8)
GM, R_, m_, hh4 = sp.symbols("GM R m h4", positive=True)
ser = sp.series(-GM * m_ / (R_ + hh4), hh4, 0, 3).removeO()
check("4 例題 −GMm/(R+h) の2次まで", eq(ser, -GM * m_ / R_ + GM * m_ / R_**2 * hh4 - GM * m_ / R_**3 * hh4**2))
check("4 誤解 ln(1+x) を x = 2 で展開すると項が大きくなる", all(abs(sp.Rational(2) ** (k + 1) / (k + 1)) > abs(sp.Rational(2) ** k / k) for k in range(2, 8)))
check("4.1 e^(−x)、√(1+x)、tan x、1/(1−x)", eq(sp.series(sp.exp(-x), x, 0, 4).removeO(), 1 - x + x**2 / 2 - x**3 / 6) and eq(sp.series(sp.sqrt(1 + x), x, 0, 3).removeO(), 1 + x / 2 - x**2 / 8) and eq(sp.series(sp.tan(x), x, 0, 4).removeO(), x + x**3 / 3) and eq(sp.series(1 / (1 - x), x, 0, 4).removeO(), 1 + x + x**2 + x**3))
check("4.2 cos 0.2 ≈ 0.98、上限 6.7e−5、誤差 6.66e−5", close(0.0016 / 24, 6.7e-5, 5e-7) and close(sp.cos(0.2) - 0.98, 6.66e-5, 5e-7))
U0, a_ = sp.symbols("U_0 a", positive=True)
U43 = -U0 * a_**2 / (a_**2 + x**2)
check("4.3 U ≈ −U0 + U0 x²/a²、k = 2U0/a²", eq(sp.series(U43, x, 0, 3).removeO(), -U0 + U0 * x**2 / a_**2) and eq(sp.diff(U43, x, 2).subs(x, 0), 2 * U0 / a_**2))
check("4.4 n = 7、Σ1/k! ≈ 2.71825", sp.factorial(7) == 5040 and sp.factorial(8) == 40320 and 3 / 40320 <= 1e-4 < 3 / 5040 and close(sum(1 / sp.factorial(k) for k in range(8)), 2.71825, 5e-6) and close(sp.E - sum(1 / sp.factorial(k) for k in range(8)), 3e-5, 3e-6))

# ── 第5節 ─────────────────────────────────────────
rr5, nn5 = sp.symbols("r n5")
check("5 step1 部分和 (1 − r^(n+1))/(1 − r)", eq(sp.simplify(sp.summation(rr5 ** sp.Symbol("k"), (sp.Symbol("k"), 0, 5)) - (1 - rr5**6) / (1 - rr5)), 0))
bt, t0s = sp.symbols("beta t0", positive=True)
check("5 例題 T = t0 + 2βt0/(1−β) = (1+β)/(1−β) t0", eq(t0s + 2 * bt * t0s / (1 - bt), (1 + bt) / (1 - bt) * t0s))
check("5 例題 t0 ≈ 0.505、β = 0.8 で T = 9 t0 ≈ 4.5", close(sp.sqrt(2 * 1.25 / 9.8), 0.505, 5e-4) and abs((1 + 0.8) / (1 - 0.8) - 9) < 1e-9 and close(9 * (2 * 1.25 / 9.8) ** 0.5, 4.5, 0.05))
check("5 step2 調和級数 ≥ ln(n+1)（n = 10, 100, 1000）", all(sum(1 / k for k in range(1, n + 1)) >= float(sp.log(n + 1)) for n in (10, 100, 1000)))
check("5 Q&A Σ1/k² ≤ 2", sum(1 / k**2 for k in range(1, 100000)) <= 2)
check("5 e^x、ln(1+x) の収束半径 ∞、1", sp.limit((sp.Symbol("k") + 1), sp.Symbol("k"), sp.oo) == sp.oo and sp.limit((sp.Symbol("k") + 1) / sp.Symbol("k"), sp.Symbol("k"), sp.oo) == 1)
check("5 例題 ln(1+x) の剰余の式（n = 3）", sp.simplify(sp.integrate(1 / (1 + s), (s, 0, x)) - (x - x**2 / 2 + x**3 / 3 - x**4 / 4 + sp.integrate((-s) ** 4 / (1 + s), (s, 0, x)))) == 0)
check("5 誤解 e^(−1/x²) の導関数は 0 で 0（1〜3階、極限）", all(sp.limit(sp.diff(sp.exp(-1 / x**2), x, k), x, 0) == 0 for k in (1, 2, 3)))
check("5.1 3/2、−1/3、1", sp.summation(sp.Rational(1, 3) ** sp.Symbol("k", integer=True, nonnegative=True), (sp.Symbol("k", integer=True, nonnegative=True), 0, sp.oo)) == sp.Rational(3, 2) and sp.Rational(-1, 2) / (1 + sp.Rational(1, 2)) == sp.Rational(-1, 3) and sp.Rational(9, 10) / (1 - sp.Rational(1, 10)) == 1)
check("5.2 t0 ≈ 0.639、T ≈ 1.92、道のり 10/3", close((4 / 9.8) ** 0.5, 0.639, 5e-4) and close(3 * (4 / 9.8) ** 0.5, 1.92, 5e-3) and sp.Rational(5, 4) / sp.Rational(3, 4) * 2 == sp.Rational(10, 3))
kk5 = sp.Symbol("k", positive=True)
check("5.3 収束半径 1、2、1、0", sp.limit(kk5 / (kk5 + 1), kk5, sp.oo) == 1 and sp.limit(2 ** (kk5 + 1) / 2**kk5, kk5, sp.oo) == 2 and sp.limit((kk5 + 1) ** 2 / kk5**2, kk5, sp.oo) == 1 and sp.limit(1 / (kk5 + 1), kk5, sp.oo) == 0)
yy = sp.symbols("y")
check("5.4(2) ln(1+y) − ln(1−y) の級数", eq(sp.series(sp.log(1 + yy) - sp.log(1 - yy), yy, 0, 7).removeO(), 2 * (yy + yy**3 / 3 + yy**5 / 5)))
check("5.4(3) y = 1/3 で 2、3項で 0.69300、差 1.4e−4", (1 + sp.Rational(1, 3)) / (1 - sp.Rational(1, 3)) == 2 and close(2 * (1 / 3 + 1 / 81 + 1 / 1215), 0.69300, 5e-6) and close(sp.log(2) - 2 * (sp.Rational(1, 3) + sp.Rational(1, 81) + sp.Rational(1, 1215)), 1.43e-4, 0.005e-4))

# ── 第6節 ─────────────────────────────────────────
I = sp.I
check("6 例題 (1+2i)/(3−4i) = −1/5 + 2i/5", sp.simplify((1 + 2 * I) / (3 - 4 * I) - (-sp.Rational(1, 5) + sp.Rational(2, 5) * I)) == 0)
al, be = sp.symbols("alpha beta", real=True)
check("6 step3 かけ算 = 絶対値の積・偏角の和", sp.simplify(sp.expand((sp.cos(al) + I * sp.sin(al)) * (sp.cos(be) + I * sp.sin(be))) - (sp.cos(al + be) + I * sp.sin(al + be))).rewrite(sp.exp).simplify() == 0)
check("6 図6.2 1.6 × 1.3 = 2.08、25° + 70° = 95°", close(1.6 * 1.3, 2.08, 1e-12) and 25 + 70 == 95)
th = sp.symbols("theta", real=True)
check("6 例題 回転の式", sp.simplify(sp.expand((x + I * h) * (sp.cos(th) + I * sp.sin(th))) - ((x * sp.cos(th) - h * sp.sin(th)) + I * (x * sp.sin(th) + h * sp.cos(th)))) == 0)
check("6 ド・モアブル（n = 3, 5, −2、θ を数で）", all(abs(complex(((sp.cos(v) + I * sp.sin(v)) ** n).evalf()) - complex((sp.cos(n * v) + I * sp.sin(n * v)).evalf())) < 1e-12 for n in (3, 5, -2) for v in (0.3, 1.7, -2.2)))
check("6 例題 1 の3乗根 −1/2 ± (√3/2)i", all(sp.simplify((sp.Rational(-1, 2) + sg * sp.sqrt(3) / 2 * I) ** 3 - 1) == 0 for sg in (1, -1)))
check("6 誤解 √−4 √−9 = −6", sp.sqrt(-4) * sp.sqrt(-9) == -6)
z1, w1 = 2 + 3 * I, 1 - I
check("6.1 z + w、zw、|z|、z/w", sp.expand(z1 + w1) == 3 + 2 * I and sp.expand(z1 * w1) == 5 + I and sp.Abs(z1) == sp.sqrt(13) and sp.simplify(z1 / w1 - (-sp.Rational(1, 2) + sp.Rational(5, 2) * I)) == 0)
check("6.2(1) 極形式", sp.Abs(1 + I) == sp.sqrt(2) and sp.arg(1 + I) == sp.pi / 4 and sp.Abs(-1 + sp.sqrt(3) * I) == 2 and sp.arg(-1 + sp.sqrt(3) * I) == 2 * sp.pi / 3 and sp.arg(-2 * I) == -sp.pi / 2)
pr = sp.expand((1 + I) * (-1 + sp.sqrt(3) * I))
check("6.2(2) 積の絶対値 2√2、偏角 11π/12", sp.simplify(sp.Abs(pr) - 2 * sp.sqrt(2)) == 0 and abs(float(sp.arg(pr)) - float(11 * sp.pi / 12)) < 1e-12)
check("6.3 (1+i)^8 = 16、z³ = 8i の3つの根", sp.expand((1 + I) ** 8) == 16 and all(sp.expand(zz**3) == 8 * I for zz in (sp.sqrt(3) + I, -sp.sqrt(3) + I, -2 * I)))
r60 = sp.expand((3 + I) * (sp.Rational(1, 2) + sp.sqrt(3) / 2 * I))
check("6.4 90°: −1 + 3i、60°: ((3−√3)/2, (3√3+1)/2)、距離 √10", sp.expand((3 + I) * I) == -1 + 3 * I and sp.simplify(r60 - ((3 - sp.sqrt(3)) / 2 + (3 * sp.sqrt(3) + 1) / 2 * I)) == 0 and sp.simplify(sp.Abs(r60) ** 2 - 10) == 0 and close(sp.re(r60), 0.634, 5e-4) and close(sp.im(r60), 3.098, 5e-4))


# ── 第7節 ─────────────────────────────────────────
om, A_, b_ = sp.symbols("omega A b", positive=True)
a7 = sp.symbols("a", real=True)
y7, v7 = sp.symbols("y v", real=True)
check("7 e^(iπ) = −1", sp.exp(I * sp.pi) == -1)
check("7 step1 級数で e^(iθ) = cos θ + i sin θ（12次まで）", eq(sp.series(sp.exp(I * th), th, 0, 12).removeO(), sp.series(sp.cos(th), th, 0, 12).removeO() + I * sp.series(sp.sin(th), th, 0, 12).removeO()))
c7, s7 = sp.symbols("c s", real=True)
check("7 例題 3倍角：実部 c³ − 3cs² → 4c³ − 3c、cos 3θ = 4cos³θ − 3cos θ", eq(sp.re(sp.expand((c7 + I * s7) ** 3)), c7**3 - 3 * c7 * s7**2) and eq((c7**3 - 3 * c7 * s7**2).subs(s7**2, 1 - c7**2), 4 * c7**3 - 3 * c7) and eq(sp.expand_trig(sp.cos(3 * th)), 4 * sp.cos(th) ** 3 - 3 * sp.cos(th)))
ez = lambda X, Y: sp.exp(X) * (sp.cos(Y) + I * sp.sin(Y))
check("7 複素指数関数の指数法則 e^z e^w = e^(z+w)", sp.simplify(sp.expand_trig(sp.expand(ez(x, y7) * ez(u, v7)) - ez(x + u, y7 + v7))) == 0)
check("7 step3 (e^(at)(cos bt + i sin bt))' = (a + ib)(…)", sp.simplify(sp.diff(ez(a7 * t, b_ * t), t) - (a7 + I * b_) * ez(a7 * t, b_ * t)) == 0)
check("7 式を読む (cos ωt + i sin ωt)' = iω(…)", sp.simplify(sp.diff(sp.cos(om * t) + I * sp.sin(om * t), t) - I * om * (sp.cos(om * t) + I * sp.sin(om * t))) == 0)
zc = A_ * sp.exp(I * om * t)
check("7 例題 円：z' = iωz、z'' = −ω²z、x = A cos ωt で x'' = −ω²x", sp.simplify(sp.diff(zc, t) - I * om * zc) == 0 and sp.simplify(sp.diff(zc, t, 2) + om**2 * zc) == 0 and sp.simplify(sp.diff(A_ * sp.cos(om * t), t, 2) + om**2 * A_ * sp.cos(om * t)) == 0)
phi7 = sp.atan(sp.Rational(4, 3))
check("7 例題 2つの振動：3cos + 4sin = Re((3 − 4i)e^(iωt)) = 5cos(ωt − φ)、φ ≈ 0.927（約53°）", sp.simplify(sp.expand(sp.re(sp.expand((3 - 4 * I) * (sp.cos(om * t) + I * sp.sin(om * t))))) - (3 * sp.cos(om * t) + 4 * sp.sin(om * t))) == 0 and sp.simplify(sp.expand_trig(5 * sp.cos(om * t - phi7)) - (3 * sp.cos(om * t) + 4 * sp.sin(om * t))) == 0 and close(phi7, 0.927, 5e-4) and close(phi7 * 180 / sp.pi, 53, 0.5))
check("7 双曲線：cosh² − sinh² = 1、(cosh)' = sinh、(sinh)' = cosh", sp.simplify((sp.exp(x) + sp.exp(-x)) ** 2 / 4 - (sp.exp(x) - sp.exp(-x)) ** 2 / 4) == 1 and sp.simplify(sp.diff(sp.cosh(x), x) - sp.sinh(x)) == 0 and sp.simplify(sp.diff(sp.sinh(x), x) - sp.cosh(x)) == 0)
check("7 双曲線の級数（偶数番目・奇数番目）", eq(sp.series(sp.cosh(x), x, 0, 6).removeO(), 1 + x**2 / 2 + x**4 / 24) and eq(sp.series(sp.sinh(x), x, 0, 7).removeO(), x + x**3 / 6 + x**5 / 120))
cosz = lambda Z: (sp.exp(I * Z) + sp.exp(-I * Z)) / 2
sinz = lambda Z: (sp.exp(I * Z) - sp.exp(-I * Z)) / (2 * I)
check("7 cos(ix) = cosh x、sin(ix) = i sinh x", sp.simplify((cosz(I * x) - sp.cosh(x)).rewrite(sp.exp)) == 0 and sp.simplify((sinz(I * x) - I * sp.sinh(x)).rewrite(sp.exp)) == 0)
ars = sp.log(y7 + sp.sqrt(y7**2 + 1))
check("7 例題 arsinh y = ln(y + √(y²+1))、導関数 1/√(y²+1)、∫0^1 = ln(1+√2) ≈ 0.881", sp.simplify(sp.sinh(ars).rewrite(sp.exp) - y7) == 0 and sp.simplify(sp.diff(ars, y7) - 1 / sp.sqrt(y7**2 + 1)) == 0 and sp.simplify(sp.integrate(1 / sp.sqrt(1 + x**2), (x, 0, 1)).rewrite(sp.log) - sp.log(1 + sp.sqrt(2))) == 0 and close(sp.log(1 + sp.sqrt(2)), 0.881, 5e-4))
check("7.1(1) e^(iπ/3)、e^(−iπ/2)、2e^(3iπ/4)", sp.simplify(sp.exp(I * sp.pi / 3).rewrite(sp.cos) - (sp.Rational(1, 2) + sp.sqrt(3) / 2 * I)) == 0 and sp.exp(-I * sp.pi / 2) == -I and sp.simplify((2 * sp.exp(3 * I * sp.pi / 4)).rewrite(sp.cos) - (-sp.sqrt(2) + sp.sqrt(2) * I)) == 0)
check("7.1(2) 1+i = √2 e^(iπ/4)、−√3+i = 2e^(5iπ/6)、(1+i)^10 = 32i", sp.simplify((sp.sqrt(2) * sp.exp(I * sp.pi / 4)).rewrite(sp.cos) - (1 + I)) == 0 and sp.simplify((2 * sp.exp(5 * I * sp.pi / 6)).rewrite(sp.cos) - (-sp.sqrt(3) + I)) == 0 and sp.expand((1 + I) ** 10) == 32 * I)
check("7.2 cos²θ = (1 + cos2θ)/2、sin3θ = 3sinθ − 4sin³θ", sp.simplify(sp.cos(th) ** 2 - (1 + sp.cos(2 * th)) / 2) == 0 and eq(sp.expand_trig(sp.sin(3 * th)), 3 * sp.sin(th) - 4 * sp.sin(th) ** 3))
lam7 = sp.Rational(-1, 2) + 2 * I
x73 = sp.exp(-t / 2) * sp.cos(2 * t)
check("7.3 λ² = −3.75 − 2i、λ² + λ + 4.25 = 0、e^(−0.5π) ≈ 0.21、x'' + x' + 4.25x = 0", sp.expand(lam7**2) == sp.Rational(-15, 4) - 2 * I and sp.expand(lam7**2 + lam7 + sp.Rational(17, 4)) == 0 and close(sp.exp(-sp.pi / 2), 0.21, 5e-3) and sp.simplify(sp.diff(x73, t, 2) + sp.diff(x73, t) + sp.Rational(17, 4) * x73) == 0)
check("7.4 tanh' = 1/cosh²、tanh → 1、∫0^(3/4) = ln 2、cos²z + sin²z = 1", sp.simplify(sp.diff(sp.tanh(x), x) - 1 / sp.cosh(x) ** 2) == 0 and sp.limit(sp.tanh(x), x, sp.oo) == 1 and sp.simplify(sp.integrate(1 / sp.sqrt(1 + x**2), (x, 0, sp.Rational(3, 4))).rewrite(sp.log) - sp.log(2)) == 0 and sp.simplify(sp.expand(cosz(x) ** 2 + sinz(x) ** 2)) == 1)

# ── 第8節 ─────────────────────────────────────────
g98 = 9.8
check("8 確かめ ℓ = 1.0 m で T ≈ 2.0 s", close(2 * sp.pi * sp.sqrt(1.0 / g98), 2.0, 0.01))
rel = lambda v: (v - sp.sin(v)) / sp.sin(v)
check("8 ずれ θ²/6：0.1 → 0.0017、0.5 → 0.042、1 → 0.17（正確には 0.19）", close(0.1**2 / 6, 0.0017, 5e-5) and close(rel(0.1), 0.0017, 5e-5) and close(0.5**2 / 6, 0.042, 5e-4) and close(1 / 6, 0.17, 5e-3) and close(rel(1.0), 0.19, 5e-3))
check("8 角度 0.1 rad ≈ 5.7°、0.5 ≈ 29°、1 ≈ 57°", close(0.1 * 180 / sp.pi, 5.7, 0.05) and close(0.5 * 180 / sp.pi, 29, 0.5) and close(180 / sp.pi, 57, 0.5))
check("8 図8.2 θ = 0.5 と 1 の割合 約4% と 約19%", close(rel(0.5), 0.04, 0.005) and close(rel(1.0), 0.19, 0.005))
aa, bb, cc = sp.symbols("aa bb cc")
def dims(eqs):
    return sp.solve(eqs, [aa, bb, cc], dict=True)
check("8 step3 周期：a = 0、b = 1/2、c = −1/2", dims([aa, bb + cc, -2 * cc - 1]) == [{aa: 0, bb: sp.Rational(1, 2), cc: sp.Rational(-1, 2)}])
check("8 例題 落ちる時間 t = √(2h/g)：C = √2", sp.solve(sp.Eq(sp.Rational(1, 2) * 9.8 * t**2, 2.0), t)[-1] > 0 and close(sp.sqrt(2 * 2.0 / 9.8), sp.sqrt(2) * sp.sqrt(2.0 / 9.8), 1e-12))
check("8 例題 大気：4πR² ≈ 5.1e14、重さ 5.1e19 N、質量 約5e18 kg", close(4 * 3.14 * 6.4e6**2 / 1e14, 5.1, 0.05) and close(5.1e14 * 1.0e5 / 1e19, 5.1, 1e-9) and close(5.1e19 / g98 / 1e18, 5.2, 0.05))
check("8 例題 抵抗：a = 1、b = 2、c = 2", sp.solve([aa - 1, -3 * aa + bb + cc - 1, -cc + 2], [aa, bb, cc]) == {aa: 1, bb: 2, cc: 2})
check("8 例題 抵抗：10 m/s で 1.5 N、mg ≈ 4.2 N、1 m/s で 0.015 N、約300分の1", close(1.2 * 0.11**2 * 10**2, 1.5, 0.05) and close(0.43 * g98, 4.2, 0.02) and close(1.2 * 0.11**2, 0.015, 0.0006) and close(0.43 * g98 / (1.2 * 0.11**2), 300, 15))
check("8.1(1) sin、e^x、(1+x)^r の2次", eq(sp.series(sp.sin(x), x, 0, 3).removeO(), x) and eq(sp.series(sp.exp(x), x, 0, 3).removeO(), 1 + x + x**2 / 2) and eq(sp.series((1 + x) ** r_, x, 0, 3).removeO(), 1 + r_ * x + r_ * (r_ - 1) / 2 * x**2))
check("8.1(2) ℓ = 0.25 m：√(0.25/9.8) ≈ 0.160、T ≈ 1.0 s", close(sp.sqrt(0.25 / g98), 0.160, 5e-4) and close(2 * sp.pi * sp.sqrt(0.25 / g98), 1.0, 0.01))
check("8.1(3) θ = 0.2：0.0067（正確な値でも 0.0067）、sin 0.2 = 0.19867", close(0.2**2 / 6, 0.0067, 5e-5) and close(rel(0.2), 0.0067, 5e-5) and close(sp.sin(0.2), 0.19867, 5e-6))
check("8.2(1) 深い海の波：a = b = 1/2、C = 1/√(2π) ≈ 0.40", sp.solve([-2 * aa + 1, aa + bb - 1], [aa, bb]) == {aa: sp.Rational(1, 2), bb: sp.Rational(1, 2)} and close(1 / sp.sqrt(2 * sp.pi), 0.40, 0.005))
check("8.2(2) ばね：b = −1/2、a = 1/2", sp.solve([-2 * bb - 1, aa + bb], [aa, bb]) == {aa: sp.Rational(1, 2), bb: sp.Rational(-1, 2)})
check("8.3(1) 1年 ≈ 5.3e5 分、80年 ≈ 4.2e7 分、約2.9e9 回", close(365 * 24 * 60 / 1e5, 5.3, 0.05) and close(80 * 365 * 24 * 60 / 1e7, 4.2, 0.05) and close(70 * 80 * 365 * 24 * 60 / 1e9, 2.9, 0.06))
mr = 1.0e3 * 4 / 3 * 3.14 * (1e-3) ** 3
check("8.3(2) 雨つぶ m ≈ 4.2e−6 kg、mg ≈ 4.1e−5 N、v² ≈ 34、v ≈ 6 m/s、√(2gh) = 140", close(mr / 1e-6, 4.2, 0.05) and close(mr * g98 / 1e-5, 4.1, 0.05) and close(4.1e-5 / 1.2e-6, 34, 0.5) and close((4.1e-5 / 1.2e-6) ** 0.5, 6, 0.2) and sp.sqrt(2 * sp.Rational(98, 10) * 1000) == 140)

# ── 入口テスト ─────────────────────────────────────
check("入口1 微分", sp.simplify(sp.diff((t**2 + 1) ** 5, t) - 10 * t * (t**2 + 1) ** 4) == 0 and sp.simplify(sp.diff(t / (1 + t**2), t) - (1 - t**2) / (1 + t**2) ** 2) == 0 and sp.simplify(sp.diff(sp.sqrt(1 + 2 * t), t) - 1 / sp.sqrt(1 + 2 * t)) == 0)
check("入口2 積分 2、(2√2 − 1)/3 ≈ 0.609、1/30", sp.integrate(3 * t**2 - 4 * t + 1, (t, 0, 2)) == 2 and sp.simplify(sp.integrate(t * sp.sqrt(1 + t**2), (t, 0, 1)) - (2 * sp.sqrt(2) - 1) / 3) == 0 and close((2 * 2**0.5 - 1) / 3, 0.609, 5e-4) and sp.integrate(t * (1 - t) ** 4, (t, 0, 1)) == sp.Rational(1, 30))
nn = sp.Symbol("n", positive=True)
check("入口3 4、1/8、3、1/log10(2) ≈ 3.32、極限 2 と 0", sp.Integer(8) ** sp.Rational(2, 3) == 4 and sp.Integer(4) ** sp.Rational(-3, 2) == sp.Rational(1, 8) and sp.simplify(sp.log(24, 2) - sp.log(3, 2)) == 3 and close(1 / sp.log(2, 10), 3.32, 5e-3) and sp.limit((2 * nn + 1) / (nn + 3), nn, sp.oo) == 2 and sp.limit(sp.Rational(1, 2) ** nn, nn, sp.oo) == 0)
check("入口4 5π/6、1/2、−√3/2、cos15° = (√6+√2)/4、4/5、4/3", sp.Rational(150, 180) * sp.pi == 5 * sp.pi / 6 and sp.sin(5 * sp.pi / 6) == sp.Rational(1, 2) and sp.cos(5 * sp.pi / 6) == -sp.sqrt(3) / 2 and sp.simplify(sp.cos(sp.pi / 12) - (sp.sqrt(6) + sp.sqrt(2)) / 4) == 0 and sp.sqrt(1 - sp.Rational(9, 25)) == sp.Rational(4, 5) and sp.Rational(4, 5) / sp.Rational(3, 5) == sp.Rational(4, 3))
check("入口5 5 + i、i、−1 ± 2i", sp.expand((2 + 3 * I) * (1 - I)) == 5 + I and sp.simplify((1 + I) / (1 - I)) == I and set(sp.solve(sp.Symbol("zq") ** 2 + 2 * sp.Symbol("zq") + 5, sp.Symbol("zq"))) == {-1 + 2 * I, -1 - 2 * I})
check("入口6 a = 4.0、T ≈ 0.99 s", close(20 * 0.10 / 0.50, 4.0, 1e-12) and close(2 * sp.pi * sp.sqrt(0.50 / 20), 0.99, 0.005) and close(sp.sqrt(0.025), 0.158, 5e-4))

# ── 到達テスト ─────────────────────────────────────
check("到達1(1) √4.2 ≈ 2.05、M = 1/32、上限 0.000625、本当 2.04939、ずれ 0.00061", abs(fpp.subs(xp, 4)) == sp.Rational(1, 32) and sp.Rational(1, 64) * sp.Rational(4, 100) == sp.Rational(625, 1000000) and close(sp.sqrt(4.2), 2.04939, 5e-6) and close(2.05 - sp.sqrt(4.2), 0.00061, 5e-6))
check("到達1(3) 1.005 × 0.998^(−2) ≈ 1.009（約0.9%）", close(1.005 * 0.998**-2, 1.009, 2e-4) and close(1.005 * 1.004, 1.00902, 1e-9))
aP, bP = sp.symbols("aP bP", positive=True)
ss = sp.symbols("ss", positive=True)
check("到達2(1) ∫a^(ab) dt/t を t = as で ∫1^b ds/s", sp.simplify(sp.integrate(1 / t, (t, aP, aP * bP)) - sp.log(bP)) == 0 and sp.simplify(sp.integrate(aP / (aP * ss), (ss, 1, bP)) - sp.log(bP)) == 0)
check("到達2(3) n ln(1 + 1/n) → 1、(1 + 1/n)^n → e", sp.limit(nn * sp.log(1 + 1 / nn), nn, sp.oo) == 1 and sp.limit((1 + 1 / nn) ** nn, nn, sp.oo) == sp.E)
lamS, N0 = sp.symbols("lambda N0", positive=True)
Nf = sp.Function("N")
check("到達2(4) N' = −λN なら (N e^(λt))' = 0、半減期 4 日、λ ≈ 0.17", sp.simplify(sp.diff(Nf(t) * sp.exp(lamS * t), t).subs(sp.Derivative(Nf(t), t), -lamS * Nf(t))) == 0 and sp.Rational(1, 8) == sp.Rational(1, 2) ** 3 and close(sp.log(2) / 4, 0.17, 0.005))
check("到達3(1)(2) sin h/h → 1、(1 − cos h)/h → 0、(sin x)' = cos x", sp.limit(sp.sin(h) / h, h, 0) == 1 and sp.limit((1 - sp.cos(h)) / h, h, 0) == 0 and sp.limit((sp.sin(x + h) - sp.sin(x)) / h, h, 0) == sp.cos(x))
check("到達3(3) (arctan)' = 1/(1+x²)、∫0^1 = π/4", sp.simplify(sp.diff(sp.atan(x), x) - 1 / (1 + x**2)) == 0 and sp.integrate(1 / (1 + x**2), (x, 0, 1)) == sp.pi / 4)
check("到達3(4) 0→A/2 は π/(6ω)、A/2→A は π/(3ω)", sp.simplify(sp.integrate(1 / (om * sp.sqrt(A_**2 - x**2)), (x, 0, A_ / 2)) - sp.pi / (6 * om)) == 0 and sp.simplify(sp.integrate(1 / (om * sp.sqrt(A_**2 - x**2)), (x, A_ / 2, A_)) - sp.pi / (3 * om)) == 0)
cs4 = sp.symbols("c0:5")
p4 = sum(cs4[j] * (x - a_) ** j for j in range(5))
check("到達4(1) p^(k)(a) = k! c_k（n = 4）", all(sp.simplify(sp.diff(p4, x, k).subs(x, a_) - sp.factorial(k) * cs4[k]) == 0 for k in range(5)))
for fname, f4 in (("e^x", sp.exp(s)), ("sin", sp.sin(s)), ("x^5", s**5)):
    lhs = f4.subs(s, a_) + sp.diff(f4, s).subs(s, a_) * (x - a_) + sp.integrate((x - s) * sp.diff(f4, s, 2), (s, a_, x))
    check(f"到達4(2) f(a) + f'(a)(x−a) + ∫(x−s)f''(s)ds = f(x)（{fname}）", sp.simplify(lhs - f4.subs(s, x)) == 0)
check("到達4(3) ln1.1 ≈ 0.095、上限 0.00033、本当 0.09531、誤差 0.00031", close(0.1 - 0.005, 0.095, 1e-12) and close(2 / 6 * 0.1**3, 0.00033, 5e-6) and close(sp.log(1.1), 0.09531, 5e-6) and close(sp.log(1.1) - 0.095, 0.00031, 5e-6) and eq(sp.series(sp.log(1 + x), x, 0, 3).removeO(), x - x**2 / 2))
U4 = 1 / x**2 - 2 / x
check("到達4(4) a = 1、U(1) = −1、U''(1) = 2、U ≈ −1 + (x−1)²、k = 2", sp.solve(sp.diff(U4, x), x) == [1] and U4.subs(x, 1) == -1 and sp.diff(U4, x, 2).subs(x, 1) == 2 and eq(sp.series(U4, x, 1, 3).removeO(), -1 + (x - 1) ** 2))
rr = sp.symbols("rr")
kS = sp.Symbol("k", integer=True, nonnegative=True)
check("到達5(1) 部分和 (1 − r^(n+1))/(1 − r)（n = 6）", sp.simplify(sum(rr**j for j in range(7)) - (1 - rr**7) / (1 - rr)) == 0)
check("到達5(2) 1 + 1/2 + … + 1/n ≥ ln(n+1)（n = 1〜50）", all(sum(1 / j for j in range(1, n + 1)) >= float(sp.log(n + 1)) for n in range(1, 51)))
check("到達5(3) 収束半径 1、∞、1/2", sp.limit((kk5 + 1) / kk5, kk5, sp.oo) == 1 and sp.limit(kk5 + 1, kk5, sp.oo) == sp.oo and sp.limit(2**kk5 / 2 ** (kk5 + 1), kk5, sp.oo) == sp.Rational(1, 2))
S7 = sum(sp.Rational(1, sp.factorial(j)) for j in range(8))
check("到達5(4) 3/(n+1)! < 0.0005 は n = 7 から、和 2.71825…", 3 / sp.factorial(7) > sp.Rational(5, 10000) and 3 / sp.factorial(8) < sp.Rational(5, 10000) and close(S7, 2.718254, 5e-7) and close(sp.E - S7, 2.8e-5, 1e-6))
z6, w6 = 1 + sp.sqrt(3) * I, 1 - I
check("到達6(1) zw、z/w、z̄、|z|", sp.simplify(sp.expand(z6 * w6) - ((1 + sp.sqrt(3)) + (sp.sqrt(3) - 1) * I)) == 0 and sp.simplify(z6 / w6 - ((1 - sp.sqrt(3)) + (1 + sp.sqrt(3)) * I) / 2) == 0 and sp.conjugate(z6) == 1 - sp.sqrt(3) * I and sp.Abs(z6) == 2)
check("到達6(2) 偏角 π/3 と −π/4、|zw| = 2√2、偏角 π/12", sp.arg(z6) == sp.pi / 3 and sp.arg(w6) == -sp.pi / 4 and sp.simplify(sp.Abs(sp.expand(z6 * w6)) - 2 * sp.sqrt(2)) == 0 and abs(float(sp.arg(sp.expand(z6 * w6))) - float(sp.pi / 12)) < 1e-12)
check("到達6(3) z^6 = 64、u^4 = −16 の4つの根", sp.expand(z6**6) == 64 and all(sp.expand((sg1 * sp.sqrt(2) + sg2 * sp.sqrt(2) * I) ** 4) == -16 for sg1 in (1, -1) for sg2 in (1, -1)))
check("到達6(4) (√3 + i) を 120° 回すと −√3 + i、距離 2", sp.expand((sp.sqrt(3) + I) * (sp.Rational(-1, 2) + sp.sqrt(3) / 2 * I)) == -sp.sqrt(3) + I and sp.Abs(-sp.sqrt(3) + I) == 2)
check("到達7(2) cos³θ = (cos3θ + 3cosθ)/4", sp.simplify(sp.expand_trig(sp.cos(th) ** 3 - (sp.cos(3 * th) + 3 * sp.cos(th)) / 4)) == 0 and sp.simplify(sp.expand(((sp.exp(I * th) + sp.exp(-I * th)) / 2) ** 3) - (sp.exp(3 * I * th) + 3 * sp.exp(I * th) + 3 * sp.exp(-I * th) + sp.exp(-3 * I * th)) / 8) == 0)
lam77 = -1 + 2 * I
x77 = sp.exp(-t) * sp.cos(2 * t)
check("到達7(3) λ² = −3 − 4i、λ² + 2λ + 5 = 0、x'' + 2x' + 5x = 0", sp.expand(lam77**2) == -3 - 4 * I and sp.expand(lam77**2 + 2 * lam77 + 5) == 0 and sp.simplify(sp.diff(x77, t, 2) + 2 * sp.diff(x77, t) + 5 * x77) == 0)
check("到達7(4) sinh(ln 2) = 3/4、2u² − 3u − 2 = (2u + 1)(u − 2)", sp.simplify(sp.sinh(sp.log(2)) - sp.Rational(3, 4)) == 0 and sp.expand((2 * u + 1) * (u - 2)) == 2 * u**2 - 3 * u - 2)
mS, gS, lS = sp.symbols("m g ell", positive=True)
check("到達8(2) ℓ = g(T/2π)² ≈ 0.99 m", close(g98 * (2.0 / (2 * sp.pi)) ** 2, 0.99, 0.005))
check("到達8(3) θ = 0.3：θ²/6 = 0.015", close(0.3**2 / 6, 0.015, 1e-12))
check("到達8(4) 周期：a = 0、b = 1/2、c = −1/2、√(g/ℓ) の次元は T^(−1)", dims([aa, bb + cc, -2 * cc - 1]) == [{aa: 0, bb: sp.Rational(1, 2), cc: sp.Rational(-1, 2)}] and (-2) * sp.Rational(1, 2) == -1)
check("到達8(5) 3.3 N、0.57 N、約6倍", close(1.2 * 0.033**2 * 50**2, 3.3, 0.05) and close(0.058 * g98, 0.57, 0.005) and close(1.2 * 0.033**2 * 50**2 / (0.058 * g98), 6, 0.4))

check("5.5 cos x の導関数はどれも大きさ1以下、|x|^(n+1)/(n+1)! → 0（x = 5 で n = 30 なら 1e−9 以下）", all(sp.simplify(sp.Abs(sp.diff(sp.cos(sp.Symbol("x_")), sp.Symbol("x_"), n)).subs(sp.Symbol("x_"), 0.7)) <= 1 for n in range(1, 9)) and 5.0**31 / float(sp.factorial(31)) < 1e-9)

print("すべて OK" if ok_all else "NG があります")
