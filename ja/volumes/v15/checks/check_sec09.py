#!/usr/bin/env python3
"""第15巻 第9節「連続の式と拡散方程式」の検算（審査役1の道具）。本文・図・確認問題・別冊の式と数値を、本文とは独立に SymPy で計算して確かめる。
使い方: python3 -B ja/volumes/v15/checks/check_sec09.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import sympy as sp, math
x, y, z, t = sp.symbols("x y z t", real=True)
k, D, A, T0, C, kap, q, b, v, a, rho0, lam = sp.symbols("k D A T_0 C kappa q b v a rho_0 lambda", positive=True)
ok = True
def check(name, cond):
    global ok
    r = bool(cond)
    print(("OK  " if r else "NG  ") + name); ok &= r
lap = lambda f: sum(sp.diff(f, w, 2) for w in (x, y, z))
grad = lambda f: [sp.diff(f, w) for w in (x, y, z)]
div = lambda F: sum(sp.diff(Fi, w) for Fi, w in zip(F, (x, y, z)))
# 拡散方程式の導出：u = C T, j = -κ∇T を ∂u/∂t + div j = 0 に入れると ∂T/∂t = (κ/C)∇²T
T = sp.Function("T")(x, y, z, t)
lhs = C * sp.diff(T, t) + div([-kap * g for g in grad(T)])
check("導出: C∂T/∂t + div(-κ∇T) = C∂T/∂t - κ∇²T", sp.simplify(lhs - (C * sp.diff(T, t) - kap * lap(T))) == 0)
# 9.2 ヒーター: ∂u/∂t + div j = q → ∂T/∂t = D∇²T + q/C（D = κ/C）
sol = sp.solve(sp.Eq(C * sp.diff(T, t) - kap * lap(T), q), sp.diff(T, t))[0]
check("9.2: ∂T/∂t = (κ/C)∇²T + q/C", sp.simplify(sol - (kap / C * lap(T) + q / C)) == 0)
# 解と 1/e の時間
Ts = T0 + A * sp.exp(-D * k**2 * t) * sp.sin(k * x)
check("解: ∂T/∂t = D ∂²T/∂x²", sp.simplify(sp.diff(Ts, t) - D * sp.diff(Ts, x, 2)) == 0)
check("1/(Dk²) = λ²/(4π²D)（λ = 2π/k）", sp.simplify((1 / (D * k**2)).subs(k, 2 * sp.pi / lam) - lam**2 / (4 * sp.pi**2 * D)) == 0)
check("9.3(1): 波長を半分 → 時間は 1/4", sp.simplify((1 / (D * (2 * k)**2)) / (1 / (D * k**2)) - sp.Rational(1, 4)) == 0)
t1 = sp.log(2) / (D * k**2)
check("図9.2: t1 = ln2/(Dk²) で振幅 1/2、2t1 で 1/4", sp.simplify(sp.exp(-D * k**2 * t1) - sp.Rational(1, 2)) == 0 and sp.simplify(sp.exp(-D * k**2 * 2 * t1) - sp.Rational(1, 4)) == 0)
check("図9.2: x = 4.5〜6 で sin(2πx/3) ≤ 0（凡例と線が重ならない）", all(math.sin(2 * math.pi / 3 * (4.5 + 1.5 * i / 300)) <= 1e-12 for i in range(301)))
# 1次式の温度
Tl = T0 + b * x
check("式を読む: ∇²(T0 + bx) = 0、j = (-κb,0,0) で div j = 0", lap(Tl) == 0 and div([-kap * g for g in grad(Tl)]) == 0)
# 次元解析: L^a D^b の単位 m^(a+2b) s^(-b) が s になるのは a=2, b=-1
aa, bb = sp.symbols("a b")
check("次元解析: a + 2b = 0, -b = 1 → a = 2, b = -1", sp.solve([aa + 2 * bb, -bb - 1], [aa, bb]) == {aa: 2, bb: -1})
# 単位（基本単位の指数で）：W = kg m² s⁻³、J = kg m² s⁻²
def u(kg=0, m=0, s=0, K=0): return (kg, m, s, K)
def mul(p, r): return tuple(i + j for i, j in zip(p, r))
def dv(p, r): return tuple(i - j for i, j in zip(p, r))
W, J, m, s_, K = u(1, 2, -3), u(1, 2, -2), u(m=1), u(s=1), u(K=1)
kappa_u = dv(W, mul(m, K)); C_u = dv(J, mul(u(m=3), K))
check("D = κ/C の単位 m²/s", dv(kappa_u, C_u) == u(m=2, s=-1))
check("q/C の単位 K/s", dv(dv(W, u(m=3)), C_u) == u(s=-1, K=1))
check("9.1(1): (kg/m³)(m/s) = kg/(m²·s)", mul(u(kg=1, m=-3), u(m=1, s=-1)) == u(kg=1, m=-2, s=-1))
check("右辺の単位 (m²/s)(K/m²) = K/s", mul(u(m=2, s=-1), u(m=-2, K=1)) == u(s=-1, K=1))
# 数値
Lw = 1e-2; Dw = 1.4e-7
check(f"水 1 cm: {Lw**2/Dw:.0f} s ≈ 7×10² s（10分あまり: {Lw**2/Dw/60:.1f} 分）", 650 < Lw**2 / Dw < 750 and 10 < Lw**2 / Dw / 60 < 13)
L = 5e-2
fe, wood = L**2 / 2e-5, L**2 / 1e-7
check(f"9.3(2) 鉄 5 cm: {fe:.0f} s ≈ 1×10² s（2分ほど: {fe/60:.2f} 分）", 100 <= fe <= 130 and 1.8 < fe / 60 < 2.3)
check(f"9.3(2) 木 5 cm: {wood:.3g} s = 2.5×10⁴ s（7時間ほど: {wood/3600:.2f} 時間）", abs(wood - 2.5e4) < 1 and 6.5 < wood / 3600 < 7.5)
check("9.3(2) 熱拡散率の比 200", abs(2e-5 / 1e-7 - 200) < 1e-9)
# 9.1: 動くガウス分布、山の頂上は x = vt
rh = rho0 * sp.exp(-(x - v * t)**2 / a**2)
check("9.1(2): 連続の式", sp.simplify(sp.diff(rh, t) + sp.diff(rh * v, x)) == 0)
check("9.1(3): ∂ρ/∂x = 0 となるのは x = vt", sp.solve(sp.diff(rh, x), x) == [v * t])
print("すべて OK" if ok else "NG があります")
