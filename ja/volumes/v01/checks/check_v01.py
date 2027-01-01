#!/usr/bin/env python3
"""第1巻「変化を数える」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy で計算して確かめる。
使い方: python3 -B ja/volumes/v01/checks/check_v01.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import sympy as sp

t, s, h, x, u = sp.symbols("t s h x u", real=True)
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(a - b)) == 0


# ── 第1節 ─────────────────────────────────────────
X = 4 * t - t**2
check("1 例題 表 x(0..4) = 0,3,4,3,0", [X.subs(t, k) for k in range(5)] == [0, 3, 4, 3, 0])
check("1 例題 平方完成 4 − (t−2)²", eq(X, 4 - (t - 2) ** 2))
check("1 変位 0→2: 4、2→4: −4、0→4: 0", (X.subs(t, 2) - X.subs(t, 0), X.subs(t, 4) - X.subs(t, 2), X.subs(t, 4) - X.subs(t, 0)) == (4, -4, 0))
check("1 本文 x = 2 + 3t：x(0), x(1), x(4) = 2, 5, 14", [(2 + 3 * t).subs(t, k) for k in (0, 1, 4)] == [2, 5, 14])
X1 = 1 + 2 * t - t**2
check("1.1(1) x(0..3) = 1, 2, 1, −2", [X1.subs(t, k) for k in range(4)] == [1, 2, 1, -2])
check("1.1(2) 変位 −3", X1.subs(t, 3) - X1.subs(t, 0) == -3)
check("1.1(3) 平方完成 2 − (t−1)²、道のり 5", eq(X1, 2 - (t - 1) ** 2) and abs(X1.subs(t, 1) - X1.subs(t, 0)) + abs(X1.subs(t, 3) - X1.subs(t, 1)) == 5)
p1, p2, p3 = 3 * t, sp.Integer(6), 6 - 2 * (t - 4)
check("1.2(1) つなぎ目で連続、x(8) = −2", p1.subs(t, 2) == p2 and p3.subs(t, 4) == p2 and p3.subs(t, 8) == -2)
check("1.2(2) 変位 −2、道のり 14", p3.subs(t, 8) - p1.subs(t, 0) == -2 and 6 + 0 + 8 == 14)
xp = lambda xx: 6 - xx  # noqa: E731
check("1.2(3) x' = 6 − x で変位 +2", xp(p3.subs(t, 8)) - xp(p1.subs(t, 0)) == 2)

# ── 第2節 ─────────────────────────────────────────
q = sp.simplify((X.subs(t, 1 + h) - X.subs(t, 1)) / h)
check("2 step2 差分商 = 2 − h", eq(q, 2 - h))
check("2 step2 表 h=1,0.5,0.1,0.01,0.001,−0.1,−0.01", [q.subs(h, sp.Rational(v)) for v in ("1", "1/2", "1/10", "1/100", "1/1000", "-1/10", "-1/100")] == [1, sp.Rational(3, 2), sp.Rational(19, 10), sp.Rational(199, 100), sp.Rational(1999, 1000), sp.Rational(21, 10), sp.Rational(201, 100)])
check("2 v = 4 − 2t（極限）", eq(sp.limit((X.subs(t, t + h) - X) / h, h, 0), 4 - 2 * t))
check("2 平均の速度 [0,2]=2, [2,4]=−2, [0,4]=0", ((X.subs(t, 2) - X.subs(t, 0)) / 2, (X.subs(t, 4) - X.subs(t, 2)) / 2, (X.subs(t, 4) - X.subs(t, 0)) / 4) == (2, -2, 0))
check("2 (t+h)^n の h の1次の係数 = n t^(n−1)（n=1..7）", all(eq(sp.expand((t + h) ** n).coeff(h, 1), n * t ** (n - 1)) for n in range(1, 8)))
check("2 (t+h)^3 − t^3 = 3t²h + 3th² + h³", eq((t + h) ** 3 - t**3, 3 * t**2 * h + 3 * t * h**2 + h**3))
x0, v0, a = sp.symbols("x0 v0 a")
check("2 例題 x0 + v0 t + a t²/2 → v0 + a t", eq(sp.diff(x0 + v0 * t + a * t**2 / 2, t), v0 + a * t))
X3 = t**3 - 6 * t**2 + 9 * t
check("2 例題 v = 3(t−1)(t−3)", eq(sp.diff(X3, t), 3 * (t - 1) * (t - 3)))
check("2 例題 x(0,1,3,4) = 0,4,0,4、道のり 12", [X3.subs(t, k) for k in (0, 1, 3, 4)] == [0, 4, 0, 4] and 4 + 4 + 4 == 12)
X21 = 2 * t**2 - 8 * t + 3
check("2.1(1) 平均の速度 0（x(1)=x(3)=−3）", X21.subs(t, 1) == -3 and X21.subs(t, 3) == -3)
check("2.1(2) 差分商 4t + 2h − 8、v = 4t − 8", eq(sp.expand(X21.subs(t, t + h) - X21), 4 * t * h + 2 * h**2 - 8 * h) and eq(sp.diff(X21, t), 4 * t - 8))
check("2.1(3) x(2) = −5、道のり 10、変位 −6", X21.subs(t, 2) == -5 and abs(X21.subs(t, 2) - X21.subs(t, 0)) + abs(X21.subs(t, 3) - X21.subs(t, 2)) == 10 and X21.subs(t, 3) - X21.subs(t, 0) == -6)
b_, c_ = sp.symbols("b c")
check("2.2 導関数 20t³−6t、8t+4、3at²+b", eq(sp.diff(5 * t**4 - 3 * t**2 + 7, t), 20 * t**3 - 6 * t) and eq(sp.diff((2 * t + 1) ** 2, t), 8 * t + 4) and eq(sp.diff(a * t**3 + b_ * t + c_, t), 3 * a * t**2 + b_))
check("2.3 右から 0、左から 3", sp.simplify((6 - 6) / h) == 0 and sp.simplify((3 * (2 + h) - 6) / h) == 3)

# ── 第3節 ─────────────────────────────────────────
f, g = sp.Function("f"), sp.Function("g")
check("3 積の微分 (fg)' = f'g + fg'", eq(sp.diff(f(t) * g(t), t), sp.diff(f(t), t) * g(t) + f(t) * sp.diff(g(t), t)))
check("3 商の微分 (f/g)' = (f'g − fg')/g²", eq(sp.diff(f(t) / g(t), t), (sp.diff(f(t), t) * g(t) - f(t) * sp.diff(g(t), t)) / g(t) ** 2))
check("3 積の変化 = Δf g + f Δg + Δf Δg", eq((f(t) + h) * (g(t) + u) - f(t) * g(t), h * g(t) + f(t) * u + h * u))
n_ = sp.symbols("n", positive=True, integer=True)
check("3 (1/t^n)' = −n t^(−n−1)", eq(sp.diff(t ** (-n_), t), -n_ * t ** (-n_ - 1)))
check("3 例題 (t/(1+t²))' = (1 − t²)/(1+t²)²、x(1) = 1/2", eq(sp.diff(t / (1 + t**2), t), (1 - t**2) / (1 + t**2) ** 2) and (t / (1 + t**2)).subs(t, 1) == sp.Rational(1, 2))
check("3 確かめ ((1+t²)²)' = 4t + 4t³", eq(sp.diff((1 + t**2) ** 2, t), 4 * t + 4 * t**3))
check("3 例題 ((1+t²)^5)' = 10t(1+t²)^4", eq(sp.diff((1 + t**2) ** 5, t), 10 * t * (1 + t**2) ** 4))
check("3 例題 (1/(1+t²))' = −2t/(1+t²)²", eq(sp.diff(1 / (1 + t**2), t), -2 * t / (1 + t**2) ** 2))
vf = sp.Function("v")
check("3 例題 (v²)' = 2 v v'", eq(sp.diff(vf(t) ** 2, t), 2 * vf(t) * sp.diff(vf(t), t)))
tp = sp.symbols("tp", positive=True)
check("3 step5 (√t)' = 1/(2√t)（極限）", eq(sp.limit((sp.sqrt(tp + h) - sp.sqrt(tp)) / h, h, 0), 1 / (2 * sp.sqrt(tp))))
check("3 step5 有理化 (√(t+h) − √t)/h = 1/(√(t+h) + √t)", eq(sp.radsimp((sp.sqrt(tp + h) - sp.sqrt(tp)) / h - 1 / (sp.sqrt(tp + h) + sp.sqrt(tp))), 0) or sp.simplify(((sp.sqrt(tp + h) - sp.sqrt(tp)) * (sp.sqrt(tp + h) + sp.sqrt(tp))) - h) == 0)
check("3 (t^(3/2))' = (3/2) t^(1/2)", eq(sp.diff(tp ** sp.Rational(3, 2), tp), sp.Rational(3, 2) * sp.sqrt(tp)))
A, V = sp.symbols("a v", positive=True)
D = sp.sqrt(A**2 + V**2 * t**2)
check("3 例題 車 dd/dt = v²t/√(a²+v²t²)", eq(sp.diff(D, t), V**2 * t / D))
check("3 例題 a=30, v=20, t=2 で d = 50、dd/dt = 16", D.subs({A: 30, V: 20, t: 2}) == 50 and sp.diff(D, t).subs({A: 30, V: 20, t: 2}) == 16)
check("3 例題 t→∞ で dd/dt → v", sp.limit(sp.diff(D, t), t, sp.oo) == V)
p_, q_ = sp.symbols("p q", positive=True, integer=True)
check("3 深追い (t^(p/q))' = (p/q) t^(p/q − 1)", eq(sp.diff(tp ** (p_ / q_), tp), (p_ / q_) * tp ** (p_ / q_ - 1)))
check("3.1(1) ((t²+1)(t³−t))' = 5t⁴ − 1", eq(sp.diff((t**2 + 1) * (t**3 - t), t), 5 * t**4 - 1) and eq(sp.expand((t**2 + 1) * (t**3 - t)), t**5 - t))
check("3.1(2) ((t²−1)/(t²+1))' = 4t/(t²+1)²", eq(sp.diff((t**2 - 1) / (t**2 + 1), t), 4 * t / (t**2 + 1) ** 2))
check("3 誤解の例 12(3t−1)³", eq(sp.diff((3 * t - 1) ** 4, t), 12 * (3 * t - 1) ** 3))
check("3.2(1) −15(2−5t)²", eq(sp.diff((2 - 5 * t) ** 3, t), -15 * (2 - 5 * t) ** 2))
check("3 例題 dL/dt = v·(vt)/L、t=2 で 20·40/50 = 16", eq((20**2 * t) / sp.sqrt(900 + 400 * t**2), 20 * (20 * t) / sp.sqrt(900 + 400 * t**2)) and sp.Rational(20 * 40, 50) == 16)
check("3 商の確かめ f = g = t で 0", eq((1 * t - t * 1) / t**2, 0))
check("3.2(2) t/√(1+t²)", eq(sp.diff(sp.sqrt(1 + t**2), t), t / sp.sqrt(1 + t**2)))
check("3.2(3) −4/(1+2t)³", eq(sp.diff(1 / (1 + 2 * t) ** 2, t), -4 / (1 + 2 * t) ** 3))
check("3.2(4) (3t+2)/(2√(1+t))", eq(sp.diff(tp * sp.sqrt(1 + tp), tp), (3 * tp + 2) / (2 * sp.sqrt(1 + tp))))
r_ = sp.Function("r")
Vb = sp.Rational(4, 3) * sp.pi * r_(t) ** 3
check("3.3(1) dV/dt = 4πr² dr/dt", eq(sp.diff(Vb, t), 4 * sp.pi * r_(t) ** 2 * sp.diff(r_(t), t)))
check("3.3(2) r = 2 + t/2 で t=2 のとき 18π", eq(sp.diff(sp.Rational(4, 3) * sp.pi * (2 + t / 2) ** 3, t).subs(t, 2), 18 * sp.pi) and abs(float(18 * sp.pi) - 56.5) < 0.05)

# ── 第4節 ─────────────────────────────────────────
check("4 台車 a = −2", sp.diff(X, t, 2) == -2)
check("4 物理基礎 x0 + v0 t + a t²/2 の2階微分 = a", eq(sp.diff(x0 + v0 * t + a * t**2 / 2, t, 2), a))
check("4 (v²)' = 2va", eq(sp.diff(vf(t) ** 2, t), 2 * vf(t) * sp.diff(vf(t), t)))
check("4 例題 3次式 a = 6(t − 2)", eq(sp.diff(X3, t, 2), 6 * (t - 2)))
sgn = lambda e, tt: sp.sign(e.subs(t, tt))  # noqa: E731
V3, A3 = sp.diff(X3, t), sp.diff(X3, t, 2)
check("4 例題 表（区間の中点で v・a の符号）", [(sgn(V3, m), sgn(A3, m)) for m in (sp.Rational(1, 2), sp.Rational(3, 2), sp.Rational(5, 2), sp.Rational(7, 2))] == [(1, -1), (-1, -1), (-1, 1), (1, 1)])
xx = sp.symbols("x", positive=True)
Vb = sp.sqrt(400 - 8 * xx)
check("4 例題 ブレーキ a = V dV/dx = −4", sp.simplify(Vb * sp.diff(Vb, xx)) == -4)
check("4 例題 止まる位置 x = 50", sp.solve(400 - 8 * xx, xx) == [50])
check("4 Q&A x = 20t − 2t² が V(x(t)) = 20 − 4t（t ≤ 5）を満たす", eq(sp.expand(400 - 8 * (20 * t - 2 * t**2)), (20 - 4 * t) ** 2) and eq(sp.diff(20 * t - 2 * t**2, t), 20 - 4 * t))
X41 = 2 * t**3 - 9 * t**2 + 12 * t
check("4.1(1) v = 6(t−1)(t−2)、a = 6(2t−3)", eq(sp.diff(X41, t), 6 * (t - 1) * (t - 2)) and eq(sp.diff(X41, t, 2), 6 * (2 * t - 3)))
check("4.1(2) x(1) = 5、x(2) = 4", X41.subs(t, 1) == 5 and X41.subs(t, 2) == 4)
V41, A41 = sp.diff(X41, t), sp.diff(X41, t, 2)
check("4.1(3) 区間の符号 (0,1):遅 (1,1.5):速 (1.5,2):遅 (2,3):速", [sgn(V41 * A41, m) for m in (sp.Rational(1, 2), sp.Rational(5, 4), sp.Rational(7, 4), sp.Rational(5, 2))] == [-1, 1, -1, 1])
check("4.1(1) a(0) = −18", sp.diff(X41, t, 2).subs(t, 0) == -18)
check("4.1(4) a の符号の変わり目 1.5、x(1.5) = 4.5", sp.solve(sp.diff(X41, t, 2), t) == [sp.Rational(3, 2)] and X41.subs(t, sp.Rational(3, 2)) == sp.Rational(9, 2))
a0s, xs4 = sp.symbols("a0 x", positive=True)
Vs = sp.sqrt(2 * a0s * xs4)
check("4 式を読む V = √(2a0 x) で a = V dV/dx = a0", sp.simplify(Vs * sp.diff(Vs, xs4)) == a0s)
check("4.2(3) 商の微分の途中 (1·√(1+t²) − t·t/√(1+t²))/(1+t²) = 1/(1+t²)^(3/2)", eq((sp.sqrt(1 + t**2) - t * t / sp.sqrt(1 + t**2)) / (1 + t**2), (1 + t**2) ** sp.Rational(-3, 2)))
check("4.2(1) v = 4t³ − 4t、a = 12t² − 4", eq(sp.diff(t**4 - 2 * t**2, t), 4 * t**3 - 4 * t) and eq(sp.diff(t**4 - 2 * t**2, t, 2), 12 * t**2 - 4))
check("4.2(2) v = −1/(1+t)²、a = 2/(1+t)³", eq(sp.diff(1 / (1 + t), t), -1 / (1 + t) ** 2) and eq(sp.diff(1 / (1 + t), t, 2), 2 / (1 + t) ** 3))
Xs = sp.sqrt(1 + t**2)
check("4.2(3) a = 1/(1+t²)^(3/2)、v → 1、a → 0", eq(sp.diff(Xs, t, 2), (1 + t**2) ** sp.Rational(-3, 2)) and sp.limit(sp.diff(Xs, t), t, sp.oo) == 1 and sp.limit(sp.diff(Xs, t, 2), t, sp.oo) == 0)
V43 = 2 * sp.sqrt(xx)
check("4.3(1) a = V dV/dx = 2", sp.simplify(V43 * sp.diff(V43, xx)) == 2)
check("4.3(2) x = t²：dx/dt = V(x(t))、x'' = 2", eq(sp.diff(tp**2, tp), V43.subs(xx, tp**2)) and sp.diff(tp**2, tp, 2) == 2)

# ── 第5節 ─────────────────────────────────────────
k, n = sp.symbols("k n", integer=True, positive=True)
check("5 和の公式 Σk = n(n−1)/2、Σk² = (n−1)n(2n−1)/6", eq(sp.summation(k, (k, 0, n - 1)), n * (n - 1) / 2) and eq(sp.summation(k**2, (k, 0, n - 1)), (n - 1) * n * (2 * n - 1) / 6))
S = sp.summation((4 - 4 * k / n) * 2 / n, (k, 0, n - 1))
check("5 step2 左端の和 = 4 + 4/n、n=4 で 5", eq(S, 4 + 4 / n) and S.subs(n, 4) == 5 and sp.limit(S, n, sp.oo) == 4)
check("5 step2 n=100 で 4.04、n=10000 で 4.0004", S.subs(n, 100) == sp.Rational(404, 100) and S.subs(n, 10000) == sp.Rational(40004, 10000))
check("5 Q&A ずれ nΔt² = 4/n（Δt = 2/n）", eq(n * (2 / n) ** 2, 4 / n))
check("5 原始関数の表", all(eq(sp.diff(F_, tp), f_) for f_, F_ in ((1, tp), (tp, tp**2 / 2), (tp**2, tp**3 / 3), (sp.sqrt(tp), 2 * tp ** sp.Rational(3, 2) / 3), (1 / tp**2, -1 / tp))))
check("5 例題 ∫0^2 (4−2t) = 4、∫0^4 = 0、道のり 8", sp.integrate(4 - 2 * t, (t, 0, 2)) == 4 and sp.integrate(4 - 2 * t, (t, 0, 4)) == 0 and sp.integrate(sp.Abs(4 - 2 * t), (t, 0, 4)) == 8)
s_ = sp.symbols("s")
check("5 例題 a = 6t − 12, v(0) = 9, x(0) = 0 → x = t³ − 6t² + 9t", eq(9 + sp.integrate(6 * s_ - 12, (s_, 0, t)), 3 * t**2 - 12 * t + 9) and eq(sp.integrate(3 * s_**2 - 12 * s_ + 9, (s_, 0, t)), X3))
L51 = sp.summation(3 * k**2 / n**3, (k, 0, n - 1))
check("5.1(1) 左端の和 = (n−1)(2n−1)/(2n²)、n=2: 0.375、n=10: 0.855", eq(L51, (n - 1) * (2 * n - 1) / (2 * n**2)) and L51.subs(n, 2) == sp.Rational(3, 8) and L51.subs(n, 10) == sp.Rational(855, 1000))
check("5.1(2) 極限 1 = x(1) − x(0)", sp.limit(L51, n, sp.oo) == 1 and eq(sp.expand((n - 1) * (2 * n - 1)), 2 * n**2 - 3 * n + 1))
m5 = sp.symbols("m", integer=True, positive=True)
check("5 思い出そう k=1 からの和の m を n−1 にすると k=0 からの和", eq((m5 * (m5 + 1) / 2).subs(m5, n - 1), n * (n - 1) / 2) and eq((m5 * (m5 + 1) * (2 * m5 + 1) / 6).subs(m5, n - 1), (n - 1) * n * (2 * n - 1) / 6))
check("5 step2 2/n·(4n − (4/n)·n(n−1)/2) = 2/n·(2n + 2) = 4 + 4/n", eq(2 / n * (4 * n - 4 / n * n * (n - 1) / 2), 2 / n * (2 * n + 2)) and eq(2 / n * (2 * n + 2), 4 + 4 / n))
check("5 例題 道のり：∫0^2 v = x(2) − x(0) = 4、−∫2^4 v = −(x(4) − x(2)) = 4", sp.integrate(4 - 2 * t, (t, 0, 2)) == X.subs(t, 2) - X.subs(t, 0) == 4 and -sp.integrate(4 - 2 * t, (t, 2, 4)) == -(X.subs(t, 4) - X.subs(t, 2)) == 4)
c1 = sp.sqrt(sp.Rational(1, 12)); c2 = sp.sqrt(sp.Rational(7, 12))
check("5.1(3) c1 = √3/6 ≈ 0.289 ∈ (0, 0.5)、c2 = √21/6 ≈ 0.764 ∈ (0.5, 1)、和 1/8 + 7/8 = 1", sp.simplify(c1 - sp.sqrt(3) / 6) == 0 and sp.simplify(c2 - sp.sqrt(21) / 6) == 0 and abs(float(c1) - 0.289) < 0.0005 and abs(float(c2) - 0.764) < 0.0005 and 0 < c1 < sp.Rational(1, 2) < c2 < 1 and 3 * c1**2 / 2 == sp.Rational(1, 8) and 3 * c2**2 / 2 == sp.Rational(7, 8))
check("5 確かめ ∫a^b v0 dt = v0(b − a)", eq(sp.integrate(sp.Symbol("v0"), (t, sp.Symbol("a"), sp.Symbol("b"))), sp.Symbol("v0") * (sp.Symbol("b") - sp.Symbol("a"))))
check("5.2 4、16/3、2/3", sp.integrate(3 * t**2 - 2 * t, (t, 1, 2)) == 4 and sp.integrate(sp.sqrt(t), (t, 0, 4)) == sp.Rational(16, 3) and sp.integrate(1 / t**2, (t, 1, 3)) == sp.Rational(2, 3))
v53 = sp.integrate(2 - s_, (s_, 0, t)); x53 = sp.integrate(v53.subs(t, s_), (s_, 0, t))
check("5.3(1) v = 2t − t²/2、x = t² − t³/6", eq(v53, 2 * t - t**2 / 2) and eq(x53, t**2 - t**3 / 6))
check("5.3(2) v(2) = 2、v(4) = 0、x(4) = 16/3", v53.subs(t, 2) == 2 and v53.subs(t, 4) == 0 and x53.subs(t, 4) == sp.Rational(16, 3))
v54 = t**2 - 4 * t + 3
check("5.4 変位 0、道のり 8/3", sp.integrate(v54, (t, 0, 3)) == 0 and sp.integrate(v54, (t, 0, 1)) == sp.Rational(4, 3) and sp.integrate(sp.Abs(v54), (t, 0, 3)) == sp.Rational(8, 3))

# ── 第6節 ─────────────────────────────────────────
check("6 例題(1) ∫2t(1+t²)^5 = (1+t²)^6/6", eq(sp.diff((1 + t**2) ** 6 / 6, t), 2 * t * (1 + t**2) ** 5))
check("6 例題(2) ∫0^1 t√(1+t²) = (2√2 − 1)/3", sp.simplify(sp.integrate(t * sp.sqrt(1 + t**2), (t, 0, 1)) - (2 * sp.sqrt(2) - 1) / 3) == 0)
check("6 例題(3) ∫(3t−1)^4 = (3t−1)^5/15", eq(sp.diff((3 * t - 1) ** 5 / 15, t), (3 * t - 1) ** 4))
v0s, T = sp.symbols("v_0 T", positive=True)
vtr = v0s * (1 - t / T) ** 2
check("6 例題 電車 a = −(2v0/T)(1 − t/T)、a(T) = 0", eq(sp.diff(vtr, t), -(2 * v0s / T) * (1 - t / T)) and sp.diff(vtr, t).subs(t, T) == 0)
check("6 例題 電車 距離 v0T/3、20・10 で 200/3、一定の加速度なら 100", eq(sp.integrate(vtr, (t, 0, T)), v0s * T / 3) and sp.integrate(vtr, (t, 0, T)).subs({v0s: 20, T: 10}) == sp.Rational(200, 3) and sp.integrate(20 * (1 - t / 10), (t, 0, 10)) == 100)
check("6 例題 ∫0^1 t(1+t)^5 = 107/14（部分積分の途中 32/3 − 127/42）", sp.integrate(t * (1 + t) ** 5, (t, 0, 1)) == sp.Rational(107, 14) and sp.Rational(32, 3) - sp.Rational(127, 42) == sp.Rational(107, 14) and sp.Rational(127, 7) - sp.Rational(63, 6) == sp.Rational(107, 14))
af = sp.Function("a")
# 位置を1回で求める式：a(s) を具体的な関数にして 2回積分と比べる
for aa in (sp.Integer(3), 2 - s_, s_**2 - s_ + 1):
    v_ = 5 + sp.integrate(aa, (s_, 0, t))
    x2 = 7 + sp.integrate(v_.subs(t, s_), (s_, 0, t))
    x1 = 7 + 5 * t + sp.integrate((t - s_) * aa, (s_, 0, t))
    check(f"6 step3 x = x0 + v0 t + ∫(t−s)a(s)ds（a = {aa}）", eq(x1, x2))
check("6 確かめ a 一定で ∫0^t (t−s)a ds = at²/2", eq(sp.integrate((t - s_) * a, (s_, 0, t)), a * t**2 / 2))
check("6.1(1) ∫(2t+1)³ = (2t+1)⁴/8", eq(sp.diff((2 * t + 1) ** 4 / 8, t), (2 * t + 1) ** 3))
check("6.1(2) 2/5", sp.integrate(t * (1 + t**2) ** -2, (t, 0, 2)) == sp.Rational(2, 5))
check("6.1(3) 116/15（途中 112/15、−4/15）", sp.integrate(t * sp.sqrt(t + 1), (t, 0, 3)) == sp.Rational(116, 15) and sp.Rational(64, 5) - sp.Rational(16, 3) == sp.Rational(112, 15) and sp.Rational(2, 5) - sp.Rational(2, 3) == sp.Rational(-4, 15))
check("6.2 1/30", sp.integrate(t * (1 - t) ** 4, (t, 0, 1)) == sp.Rational(1, 30) and eq(sp.diff(-(1 - t) ** 5 / 5, t), (1 - t) ** 4))
check("6.3 ∫0^t (t−s)(2−s) ds = t² − t³/6", eq(sp.integrate((t - s_) * (2 - s_), (s_, 0, t)), t**2 - t**3 / 6))

# ── 第7節 ─────────────────────────────────────────
check("7 合力 6 + (−2) = 4", 6 + (-2) == 4)
aa_, NN = sp.symbols("a N")
sol = sp.solve([3 * aa_ - (8 - NN), 1 * aa_ - NN], [aa_, NN])
check("7 例題 2つの箱 a = 2、N = 2", sol == {aa_: 2, NN: 2})
check("7 1 N ≈ 0.1 kg の重力（0.98）", abs(0.1 * 9.8 - 1) < 0.03)
check("7.1 a = 2、F = 3000、R = 600", sp.Rational(20, 10) == 2 and 1500 * 2 == 3000 and 3600 - 3000 == 600)
g_ = sp.Rational(98, 10)
check("7.2 N = 660、516、0；目盛り 67.3、52.7", 60 * (g_ + sp.Rational(12, 10)) == 660 and 60 * (g_ - sp.Rational(12, 10)) == 516 and 60 * (g_ - g_) == 0 and abs(660 / 9.8 - 67.3) < 0.05 and abs(516 / 9.8 - 52.7) < 0.05)
check("7.3 a = 2、T = 8、P: 2a = 12 − 8", sp.Rational(12, 6) == 2 and 4 * 2 == 8 and 2 * 2 == 12 - 8)

# ── 第8節 ─────────────────────────────────────────
v0_, a0_, x0_ = sp.symbols("v0 a0 x0")
vv = v0_ + a0_ * t; xxx = x0_ + v0_ * t + a0_ * t**2 / 2
check("8 一定の力 v² − v0² = 2a(x − x0)", eq(vv**2 - v0_**2, 2 * a0_ * (xxx - x0_)))
check("8 step2 分子の展開", eq(2 * v0_ * (vv - v0_) + (vv - v0_) ** 2, vv**2 - v0_**2))
G = sp.Rational(98, 10)
xb = sp.Rational(196, 10) * t - G / 2 * t**2
check("8 例題 投げ上げ t=2 で 19.6 m、t=4 で戻り v = −19.6", xb.subs(t, 2) == sp.Rational(196, 10) and xb.subs(t, 4) == 0 and sp.diff(xb, t).subs(t, 4) == -sp.Rational(196, 10))
b_, m_ = sp.symbols("b m", positive=True)
check("8 例題 F = bt：v = bt²/(2m)、x = bt³/(6m)", eq(sp.integrate(b_ * s_ / m_, (s_, 0, t)), b_ * t**2 / (2 * m_)) and eq(sp.integrate((t - s_) * b_ * s_ / m_, (s_, 0, t)), b_ * t**3 / (6 * m_)))
F0, TT = sp.symbols("F_0 T", positive=True)
vk = sp.integrate(F0 * (1 - s_ / TT) / m_, (s_, 0, t)); xk = sp.integrate(vk.subs(t, s_), (s_, 0, t))
check("8 例題 キック v = (F0/m)(t − t²/2T)、x = (F0/m)(t²/2 − t³/6T)", eq(vk, F0 / m_ * (t - t**2 / (2 * TT))) and eq(xk, F0 / m_ * (t**2 / 2 - t**3 / (6 * TT))))
num = {F0: 1200, TT: sp.Rational(1, 100), m_: sp.Rational(4, 10)}
check("8 例題 キック v(T) = 15、x(T) = 0.1、面積 6 N·s", vk.subs(t, TT).subs(num) == 15 and xk.subs(t, TT).subs(num) == sp.Rational(1, 10) and (F0 * TT / 2).subs(num) == 6)
v81 = sp.Rational(147, 10) - G * t; x81 = sp.integrate(v81.subs(t, s_), (s_, 0, t))
check("8.1 t=1.5 で 11.025 m、t=3 で −14.7", sp.solve(v81, t) == [sp.Rational(3, 2)] and x81.subs(t, sp.Rational(3, 2)) == sp.Rational(11025, 1000) and x81.subs(t, 3) == 0 and v81.subs(t, 3) == -sp.Rational(147, 10))
check("8.1 時刻を消した式 216.09/19.6 = 11.025", sp.Rational(21609, 100) / sp.Rational(196, 10) == sp.Rational(11025, 1000))
v82 = sp.integrate((6 * s_ - 3 * s_**2) / 2, (s_, 0, t)); x82 = sp.integrate(v82.subs(t, s_), (s_, 0, t))
check("8.2 v = (3t² − t³)/2、x = t³/2 − t⁴/8、t=2 で 2 と 2、面積 4", eq(v82, (3 * t**2 - t**3) / 2) and eq(x82, t**3 / 2 - t**4 / 8) and v82.subs(t, 2) == 2 and x82.subs(t, 2) == 2 and sp.integrate(6 * t - 3 * t**2, (t, 0, 2)) == 4)
check("8 例題 キック 途中の式 [s − s²/(2T)]、[s²/2 − s³/(6T)]、T²/2 − T³/(6T) = T²/3", eq(F0 / m_ * (t - t**2 / (2 * TT)), vk) and eq(F0 / m_ * (t**2 / 2 - t**3 / (6 * TT)), xk) and eq(TT**2 / 2 - TT**3 / (6 * TT), TT**2 / 3) and eq(xk.subs(t, TT), F0 * TT**2 / (3 * m_)) and (sp.Rational(1200, 1) * sp.Rational(1, 10000)) / sp.Rational(12, 10) == sp.Rational(1, 10))
t1_, t2_ = sp.symbols("t1 t2")
Fg = 3 * s_**2 - 2 * s_ + 5
check("8 速度の変化 v(t2) − v(t1) = (1/m)∫t1^t2 F（一般の3次式で）", eq((sp.integrate(Fg, (s_, 0, t2_)) - sp.integrate(Fg, (s_, 0, t1_))) / m_, sp.integrate(Fg, (s_, t1_, t2_)) / m_))
check("8.2(3) ∫0^2 F = 4 N·s、4/2 = 2 m/s、一定 4 N を 1 s：4 N·s → 2 m/s", sp.integrate(6 * t - 3 * t**2, (t, 0, 2)) == 4 and sp.Rational(4, 2) == v82.subs(t, 2) and 4 * 1 / 2 == 2)
check("8 次へ (m/2)(v² − v0²) = m a (x − x0)", eq(m_ / 2 * (vv**2 - v0_**2), m_ * a0_ * (xxx - x0_)))
check("8.3 a = −6.25、t = 4、50 m、2倍で 200 m", sp.Rational(-7500, 1200) == sp.Rational(-625, 100) and sp.Rational(25, 1) / sp.Rational(625, 100) == 4 and sp.Rational(625, 1) / sp.Rational(125, 10) == 50 and 50**2 / (2 * sp.Rational(625, 100)) == 200)

# ── 第9節 ─────────────────────────────────────────
check("9 step1 d/dt(mv²/2) = m v v'", eq(sp.diff(m_ * vf(t) ** 2 / 2, t), m_ * vf(t) * sp.diff(vf(t), t)))
check("9 例題 車 375000/7500 = 50", sp.Rational(1, 2) * 1200 * 25**2 == 375000 and sp.Rational(375000, 7500) == 50)
k_s, A_ = sp.symbols("k A", positive=True)
Wsp = sp.integrate(-k_s * s_, (s_, A_, xx))
check("9 例題 ばね W = (k/2)(A² − x²)", eq(Wsp, k_s / 2 * (A_**2 - xx**2)))
check("9 例題 ばね 最大の速さ √(k/m)A = 2（0.5, 200, 0.1）", sp.sqrt(sp.Integer(200) / sp.Rational(1, 2)) * sp.Rational(1, 10) == 2)
check("9 図 ∫0^A −kx dx = −kA²/2", eq(sp.integrate(-k_s * xx, (xx, 0, A_)), -k_s * A_**2 / 2))
check("9.1 40 J → √40、24 J → √24", sp.sqrt(sp.Integer(40)) == 2 * sp.sqrt(10) and sp.sqrt(sp.Integer(24)) == 2 * sp.sqrt(6) and abs(float(sp.sqrt(40)) - 6.3) < 0.05 and abs(float(sp.sqrt(24)) - 4.9) < 0.05)
W92 = sp.integrate(-50 * s_, (s_, sp.Rational(-2, 10), t))
check("9.2(1) W = 1 − 25x²", eq(W92, 1 - 25 * t**2))
check("9.2(2) v(0) = 2、v(0.1) = √3", sp.sqrt(4 * W92.subs(t, 0)) == 2 and sp.sqrt(4 * W92.subs(t, sp.Rational(1, 10))) == sp.sqrt(3))
check("9.2(3) 折り返し ±0.2", sorted(sp.solve(W92, t)) == [sp.Rational(-1, 5), sp.Rational(1, 5)])
W93 = sp.integrate(sp.Rational(4, 100) / xx**2, (xx, sp.Rational(1, 10), sp.Rational(2, 10)))
Winf = sp.integrate(sp.Rational(4, 100) / xx**2, (xx, sp.Rational(1, 10), sp.oo))
check("9.3 W = 0.2 → 20 m/s、無限遠 0.4 → 20√2", W93 == sp.Rational(1, 5) and sp.sqrt(2 * W93 / sp.Rational(1, 1000)) == 20 and Winf == sp.Rational(2, 5) and sp.sqrt(2 * Winf / sp.Rational(1, 1000)) == 20 * sp.sqrt(2))
uu = sp.symbols("u")
check("9.4 ∫0^1 (1−u)(u − u²/2) du = 1/8", sp.integrate((1 - uu) * (uu - uu**2 / 2), (uu, 0, 1)) == sp.Rational(1, 8))
W94 = sp.integrate((F0 * (1 - t / TT) * vk).subs(num), (t, 0, sp.Rational(1, 100)))
check("9.4 W = 45 J = K(T)", W94 == 45 and sp.Rational(1, 2) * sp.Rational(4, 10) * 15**2 == 45 and sp.Rational(144, 1) / sp.Rational(32, 10) == 45)

# ── 第10節 ────────────────────────────────────────
Fx = sp.Function("F")
x1_, x2_, x0__ = sp.symbols("x1 x2 x0")
Fpoly = 3 - 2 * s_ + s_**2
Upoly = lambda X_: -sp.integrate(Fpoly, (s_, x0__, X_))  # noqa: E731
check("10 W = U(x1) − U(x2)（区間を x0 で分ける）", eq(sp.integrate(Fpoly, (s_, x1_, x2_)), Upoly(x1_) - Upoly(x2_)))
cc = sp.symbols("c", positive=True)
mm_, gg = sp.symbols("m g", positive=True)
check("10 例題 U = mgx、kx²/2、c/x", eq(-sp.integrate(-mm_ * gg, (s_, 0, xx)), mm_ * gg * xx) and eq(-sp.integrate(-k_s * s_, (s_, 0, xx)), k_s * xx**2 / 2) and eq(sp.integrate(cc / s_**2, (s_, xx, sp.oo)), cc / xx))
check("10 F = −dU/dx が各力に戻る", eq(-sp.diff(mm_ * gg * xx, xx), -mm_ * gg) and eq(-sp.diff(k_s * xx**2 / 2, xx), -k_s * xx) and eq(-sp.diff(cc / xx, xx), cc / xx**2))
Uf = sp.Function("U")
xt_ = sp.Function("x")(t)
Et = mm_ * sp.diff(xt_, t) ** 2 / 2 + Uf(xt_)
dE = sp.diff(Et, t)
F_from_U = -sp.diff(Uf(xt_), t) / sp.diff(xt_, t)
check("10 dE/dt = v(ma − F) = 0", eq(dE.subs(sp.diff(xt_, t, 2), F_from_U / mm_), 0))
v0p = sp.symbols("v_0", positive=True)
check("10 例題 h = v0²/(2g)、19.6²/19.6 = 19.6", eq(sp.solve(sp.Rational(1, 2) * mm_ * v0p**2 - mm_ * gg * xx, xx)[0], v0p**2 / (2 * gg)) and sp.Rational(196, 10) ** 2 / sp.Rational(196, 10) == sp.Rational(196, 10))
vinf = sp.symbols("v_infty", positive=True)
check("10 例題 x_min = 2c/(m v∞²)", eq(sp.solve(cc / xx - mm_ * vinf**2 / 2, xx)[0], 2 * cc / (mm_ * vinf**2)))
U101 = -sp.integrate(-k_s * s_ - mm_ * gg, (s_, 0, xx))
check("10.1(1) U = kx²/2 + mgx、−U' = F", eq(U101, k_s * xx**2 / 2 + mm_ * gg * xx) and eq(-sp.diff(U101, xx), -k_s * xx - mm_ * gg))
check("10.1(2) 平方完成、最小 −(mg)²/(2k) at −mg/k", eq(U101, k_s / 2 * (xx + mm_ * gg / k_s) ** 2 - (mm_ * gg) ** 2 / (2 * k_s)))
E102 = sp.Rational(1, 2) * sp.Rational(2, 10) * 1 + sp.Rational(1, 2) * 80 * sp.Rational(5, 100) ** 2
check("10.2 E = 0.2、折り返し ±√0.005、最大 √2", E102 == sp.Rational(1, 5) and sp.solve(40 * t**2 - E102, t) == [-sp.sqrt(sp.Rational(5, 1000)), sp.sqrt(sp.Rational(5, 1000))] and abs(float(sp.sqrt(sp.Rational(5, 1000))) - 0.071) < 0.0005 and sp.sqrt(2 * E102 / sp.Rational(2, 10)) == sp.sqrt(2))
E103 = sp.Rational(1, 2) * sp.Rational(1, 1000) * 100
check("10.3 E = 0.05、x_min = 0.8", E103 == sp.Rational(1, 20) and sp.Rational(4, 100) / E103 == sp.Rational(4, 5))
U104 = t**3 - 3 * t
check("10.4(1) F = 3 − 3x²、U(±1) = ∓2", eq(-sp.diff(U104, t), 3 - 3 * t**2) and U104.subs(t, 1) == -2 and U104.subs(t, -1) == 2)
check("10.4(2) 根 0, ±√3、最大の速さ √2", set(sp.solve(U104, t)) == {0, sp.sqrt(3), -sp.sqrt(3)} and sp.sqrt(2 * (0 - U104.subs(t, 1)) / 2) == sp.sqrt(2))
check("10.4(3) [−1,1] での U の最大は 2、x < −1 で U は単調減少", sp.maximum(U104, t, sp.Interval(-1, 1)) == 2 and all(sp.diff(U104, t).subs(t, v) > 0 for v in (-1.5, -3, -10)))

# ── 入口テスト ─────────────────────────────────────
X_, a, b_, A_h = sp.symbols("X a b h")
check("入口1 平方完成 (x−3)² − 4、展開", eq(X_**2 - 6 * X_ + 5, (X_ - 3) ** 2 - 4) and eq(sp.expand((a + b_) ** 3), a**3 + 3 * a**2 * b_ + 3 * a * b_**2 + b_**3))
check("入口2 Σk、Σk²、奇数の和 100", eq(sp.summation(k, (k, 1, n)), n * (n + 1) / 2) and eq(sp.summation(k**2, (k, 1, n)), n * (n + 1) * (2 * n + 1) / 6) and sum(range(1, 20, 2)) == 100 and 2 * 55 - 10 == 100)
f3 = X_**2 - 2 * X_
check("入口3 傾き 2、f(a+h) − f(a) = 2ah + h² − 2h", sp.Rational(9 - 3, 4 - 1) == 2 and eq(f3.subs(X_, a + A_h) - f3.subs(X_, a), 2 * a * A_h + A_h**2 - 2 * A_h) and eq(2 * a * A_h + A_h**2 - 2 * A_h, A_h * (2 * a + A_h - 2)))
check("入口4 6 m/s、9 m", 2 * 3 == 6 and sp.Rational(1, 2) * 2 * 9 == 9)
check("入口5 a = 3", sp.Rational(10 - 4, 2) == 3)
check("入口6 √98 ≈ 9.9", abs(float(sp.sqrt(98)) - 9.9) < 0.01)
# ── 到達テスト ─────────────────────────────────────
XT = t**3 - 3 * t
check("到達1(1) 差分商 3t² + 3th + h² − 3、v = 3(t−1)(t+1)、a = 6t", eq(sp.expand((XT.subs(t, t + h) - XT) / h), 3 * t**2 + 3 * t * h + h**2 - 3) and eq(sp.diff(XT, t), 3 * (t - 1) * (t + 1)) and eq(sp.diff(XT, t, 2), 6 * t))
check("到達1(2) x(1) = −2、変位 2、道のり 6", XT.subs(t, 1) == -2 and XT.subs(t, 2) - XT.subs(t, 0) == 2 and -sp.integrate(sp.diff(XT, t), (t, 0, 1)) + sp.integrate(sp.diff(XT, t), (t, 1, 2)) == 6)
check("到達2(1)", eq(sp.diff((2 * t + 1) / (t**2 + 1), t), -2 * (t**2 + t - 1) / (t**2 + 1) ** 2))
check("到達2(2) (t(1+t²)^(3/2))' = (1 + 4t²)√(1+t²)、途中の 3t√(1+t²)", eq(sp.diff(t * (1 + t**2) ** sp.Rational(3, 2), t), (1 + 4 * t**2) * sp.sqrt(1 + t**2)) and eq(sp.diff((1 + t**2) ** sp.Rational(3, 2), t), 3 * t * sp.sqrt(1 + t**2)))
L3 = sp.summation((k / n) ** 2 / n, (k, 0, n - 1))
check("到達3(1) 和 = (n−1)(2n−1)/(6n²) → 1/3", eq(L3, (n - 1) * (2 * n - 1) / (6 * n**2)) and sp.limit(L3, n, sp.oo) == sp.Rational(1, 3))
check("到達4 15/8、1/20", sp.integrate(t * (1 + t**2) ** 3, (t, 0, 1)) == sp.Rational(15, 8) and sp.integrate(t * (1 - t) ** 3, (t, 0, 1)) == sp.Rational(1, 20) and sp.Rational(1, 4) - sp.Rational(1, 5) == sp.Rational(1, 20))
v5 = sp.integrate((2 - s_) ** 2, (s_, 0, t)); x5 = sp.integrate(v5.subs(t, s_), (s_, 0, t))
check("到達5(1) v = (8 − (2−t)³)/3、x = (8t + (2−t)⁴/4 − 4)/3、v(2) = 8/3、x(2) = 4", eq(v5, (8 - (2 - t) ** 3) / 3) and eq(x5, (8 * t + (2 - t) ** 4 / 4 - 4) / 3) and v5.subs(t, 2) == sp.Rational(8, 3) and x5.subs(t, 2) == 4)
check("到達5(3) ∫F v dt = 64/9 = K", sp.integrate(2 * (2 - t) ** 2 * v5, (t, 0, 2)) == sp.Rational(64, 9) and sp.Rational(1, 2) * 2 * sp.Rational(8, 3) ** 2 == sp.Rational(64, 9))
check("到達1(4) x(0,1,2) = 0, −2, 2、平均の速度 1、x'' = 6t > 0", [XT.subs(t, q) for q in (0, 1, 2)] == [0, -2, 2] and sp.Rational(2 - 0, 2) == 1 and eq(sp.diff(XT, t, 2), 6 * t))
check("到達5(4) ∫0^2 (2−s)(2−s)² ds = 4", sp.integrate((2 - s_) * (2 - s_) ** 2, (s_, 0, 2)) == 4)
check("到達6(4) v² = 2·2·3 = 12、W = 30 J = (1/2)·5·v²、v = 2√3 ≈ 3.5", 2 * 2 * 3 == 12 and sp.Rational(1, 2) * 5 * 12 == 30 and abs(float(2 * sp.sqrt(3)) - 3.46) < 0.01)
k8, m8, A8, f8, x8 = sp.symbols("k m A f x", positive=True)
U8 = -sp.integrate(-k8 * s_, (s_, 0, x8))
v8sq = (k8 * A8**2 / 2 - U8.subs(x8, A8 / 2)) * 2 / m8
V8 = -sp.sqrt(k8 / m8) * sp.sqrt(A8**2 - x8**2)
Wspring = sp.integrate(-k8 * s_, (s_, A8, A8 / 2)); Wf = sp.integrate(f8, (s_, A8, A8 / 2))
check("到達8(2) U = kx²/2、|v| = (√3/2)A√(k/m)、V dV/dx = −kx/m", eq(U8, k8 * x8**2 / 2) and eq(v8sq, sp.Rational(3, 4) * k8 / m8 * A8**2) and eq(V8 * sp.diff(V8, x8), -k8 * x8 / m8))
check("到達8(3) ばね 3kA²/8、摩擦 −fA/2、v² = 3kA²/(4m) − fA/m", eq(Wspring, sp.Rational(3, 8) * k8 * A8**2) and eq(Wf, -f8 * A8 / 2) and eq((Wspring + Wf) * 2 / m8, 3 * k8 * A8**2 / (4 * m8) - f8 * A8 / m8))
check("到達6 a = 2、8 N、2 N、B: 1·2 = 10 − 8", sp.Rational(10, 5) == 2 and 4 * 2 == 8 and 1 * 2 == 2 and 1 * 2 == 10 - 8)
U7 = t**4 - 2 * t**2
check("到達7(1) F = 4x(1 − x²)、U(0) = 0、U(±1) = −1", eq(-sp.diff(U7, t), 4 * t * (1 - t**2)) and U7.subs(t, 0) == 0 and U7.subs(t, 1) == -1 and U7.subs(t, -1) == -1)
r2 = sorted(float(r) for r in sp.solve(U7 + sp.Rational(1, 2), t) if r.is_real and r > 0)
check("到達7(2) 折り返し 0.54、1.31、最大の速さ 1", abs(r2[0] - 0.541) < 0.005 and abs(r2[1] - 1.307) < 0.005 and sp.sqrt(2 * (sp.Rational(-1, 2) - U7.subs(t, 1))) == 1)
r3 = sorted(float(r) for r in sp.solve(U7 - sp.Rational(1, 2), t) if r.is_real)
check("到達7(3) 折り返し ±1.49、山で 1、谷で √3", len(r3) == 2 and abs(r3[1] - 1.4916) < 0.001 and abs(r3[0] + 1.4916) < 0.001 and sp.sqrt(2 * (sp.Rational(1, 2) - 0)) == 1 and sp.sqrt(2 * (sp.Rational(1, 2) + 1)) == sp.sqrt(3))

print("すべて OK" if ok_all else "NG があります")
