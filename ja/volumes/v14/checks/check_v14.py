#!/usr/bin/env python3
"""第14巻「解析力学Ⅲ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v14/checks/check_v14.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math
import pathlib

import numpy as np
import sympy as sp
from scipy.integrate import solve_ivp, quad

HERE = pathlib.Path(__file__).resolve().parents[1]
t, eps = sp.symbols("t epsilon", real=True)
m, g, l, k, w = sp.symbols("m g ell k omega", positive=True)
pi = sp.pi
Rat = sp.Rational
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(p, q, tol):
    return abs(float(p) - float(q)) <= tol


def z(e):
    return sp.simplify(sp.expand(e)) == 0


def legendre(f, x, p):
    """1変数のルジャンドル変換 g(p) = p x − f（x を p で解いて入れる）。解が1つの場合だけ"""
    sols = sp.solve(sp.Eq(sp.diff(f, x), p), x)
    assert len(sols) == 1, sols
    xs = sols[0]
    return sp.simplify(p * xs - f.subs(x, xs)), xs


def pb(f, g_, qs, ps):
    """ポアソン括弧 {f, g} = Σ (∂f/∂q ∂g/∂p − ∂f/∂p ∂g/∂q)"""
    return sp.expand(sum(sp.diff(f, q) * sp.diff(g_, p_) - sp.diff(f, p_) * sp.diff(g_, q) for q, p_ in zip(qs, ps)))


x, y, p, q = sp.symbols("x y p q", real=True)
P_, Q_ = sp.symbols("P Q", real=True)

# ── 第1節 ──────────────────────────────────────────
# 図1.1(a)：f = 0.35x² + 0.3、x = 2 の接線の傾き 1.4、縦軸との交点 −1.1
f11 = Rat(35, 100) * x**2 + Rat(3, 10)
check("図1.1(a) 傾き 1.4、f(2) = 1.7、交点 −g = −1.1", sp.diff(f11, x).subs(x, 2) == Rat(14, 10) and f11.subs(x, 2) == Rat(17, 10) and (Rat(14, 10) * 2 - f11.subs(x, 2)) == Rat(11, 10))
# 図1.1(b)：傾き 0.7 の接点は x = 1 と x = 2.5、f の値は 0.35、交点 −0.35 と −1.4
f1b, f2b = Rat(35, 100) * x**2, Rat(35, 100) * (x - Rat(3, 2))**2
check("図1.1(b) 接点の値 0.35・0.35、交点 −0.35・−1.4", sp.diff(f1b, x).subs(x, 1) == Rat(7, 10) and sp.diff(f2b, x).subs(x, Rat(5, 2)) == Rat(7, 10)
      and f1b.subs(x, 1) == f2b.subs(x, Rat(5, 2)) == Rat(35, 100) and Rat(7, 10) * 1 - f1b.subs(x, 1) == Rat(35, 100) and Rat(7, 10) * Rat(5, 2) - f2b.subs(x, Rat(5, 2)) == Rat(14, 10))
check("なぜこれが必要？ x² と (x−1)² はどちらも f(x(p)) = p²/4", z((p / 2)**2 - p**2 / 4) and z((1 + p / 2 - 1)**2 - p**2 / 4))
# ステップ3・4：一般の f で g' = x、g'' = 1/f''、2回の変換で戻る（具体例 3 つ）
for fx, name in ((x**2 / 2 + 3 * x, "x²/2 + 3x"), (sp.exp(x), "eˣ"), (x**4 / 4, "x⁴/4（x > 0）")):
    xpos = sp.Symbol("xp", positive=True)
    ppos = sp.Symbol("pp", positive=True)
    fxx = fx.subs(x, xpos)
    gp, xs = legendre(fxx, xpos, ppos)
    back, ps_ = legendre(gp, ppos, xpos)
    check(f"1 ステップ3・4 {name}：g'(p) = x、g'' = 1/f''、変換を2回で f に戻る",
          z(sp.diff(gp, ppos) - xs) and z(sp.diff(gp, ppos, 2) - 1 / sp.diff(fxx, xpos, 2).subs(xpos, xs)) and z(back - fxx))
mm = sp.Symbol("m", positive=True)
v = sp.Symbol("v", real=True)
check("1 例題 (1/2)mv² の変換は p²/(2m)", z(legendre(mm * v**2 / 2, v, p)[0] - p**2 / (2 * mm)))
ppos = sp.Symbol("pp", positive=True)
check("1 例題 eˣ の変換は p ln p − p", z(legendre(sp.exp(x), x, ppos)[0] - (ppos * sp.log(ppos) - ppos)))
kk = sp.Symbol("k", positive=True)
check("1 式を読む (1/2)kx² ↔ p²/(2k)", z(legendre(kk * x**2 / 2, x, p)[0] - p**2 / (2 * kk)))
# ステップ6：取りかえない変数の偏微分は符号が変わる（一般の f の例として f = a x² + b x y + c y² + e^y）
a_, b_, c_ = sp.symbols("a b c", positive=True)
f6 = a_ * x**2 + b_ * x * y + c_ * y**2 + sp.exp(y)
xs6 = sp.solve(sp.Eq(sp.diff(f6, x), p), x)[0]
g6 = sp.simplify(p * xs6 - f6.subs(x, xs6))
check("1 ステップ6 ∂g/∂p = x、∂g/∂y = −∂f/∂y（x を止めた微分）", z(sp.diff(g6, p) - xs6) and z(sp.diff(g6, y) + sp.diff(f6, y).subs(x, xs6)))
# ステップ7
Uf = sp.Function("U")
h7 = p**2 / (2 * mm) + Uf(q)
check("1 ステップ7 L = (1/2)mq̇² − U の変換は p²/(2m) + U、∂/∂q は −∂L/∂q", z(legendre(mm * v**2 / 2 - Uf(q), v, p)[0] - h7) and z(sp.diff(h7, q) - sp.diff(Uf(q), q)))
check("1 よくある質問 x³ では p = 3x² の解が2つ", len(sp.solve(sp.Eq(3 * x**2, 3), x)) == 2)
# 確認問題1.1〜1.3
xpos = sp.Symbol("xp", positive=True)
g11, xs11 = legendre(xpos**4 / 4, xpos, ppos)
check("1.1 g = (3/4)p^(4/3)、g' = p^(1/3) = x、戻すと x⁴/4", z(g11 - Rat(3, 4) * ppos**Rat(4, 3)) and z(sp.diff(g11, ppos) - xs11) and z(legendre(g11, ppos, xpos)[0] - xpos**4 / 4))
g12 = legendre(x**2 + 1, x, p)[0]
check("1.2 g = p²/4 − 1、p = 4 の接線 y = 4X − 3、交点 −3 = −g(4)", z(g12 - (p**2 / 4 - 1)) and g12.subs(p, 4) == 3 and (2**2 + 1) + 4 * (0 - 2) == -3)
beta = sp.Symbol("beta", positive=True)
f13 = mm * v**2 / 2 + beta * q * v - kk * q**2 / 2
vs13 = sp.solve(sp.Eq(sp.diff(f13, v), p), v)[0]
g13 = sp.simplify(p * vs13 - f13.subs(v, vs13))
check("1.3 g = (p − βq)²/(2m) + (1/2)kq²", z(g13 - ((p - beta * q)**2 / (2 * mm) + kk * q**2 / 2)))
check("1.3 ∂g/∂p = v、∂g/∂q = −∂f/∂q = −βv + kq", z(sp.diff(g13, p) - vs13) and z(sp.diff(g13, q) + sp.diff(f13, q).subs(v, vs13)) and z(sp.diff(g13, q) - (-beta * vs13 + kk * q)))

# ── 第2節 ──────────────────────────────────────────
def hamiltonian(L, qs, qds, ps):
    sol = sp.solve([sp.Eq(sp.diff(L, qd), p_) for qd, p_ in zip(qds, ps)], qds, dict=True)[0]
    return sp.simplify(sum(p_ * sol[qd] for qd, p_ in zip(qds, ps)) - L.subs(sol)), sol


qd = sp.Symbol("qd", real=True)
H_osc, _ = hamiltonian(mm * qd**2 / 2 - kk * q**2 / 2, [q], [qd], [p])
check("2 例題 ばね H = p²/(2m) + (1/2)kq²", z(H_osc - (p**2 / (2 * mm) + kk * q**2 / 2)))
check("2 例題 正準方程式 q̇ = p/m、ṗ = −kq", z(sp.diff(H_osc, p) - p / mm) and z(-sp.diff(H_osc, q) + kk * q))
# ステップ2：一般の L（2自由度、速度の2次式と1次の項）で ∂H/∂p = q̇、∂H/∂q = −∂L/∂q
q1, q2, v1, v2, p1, p2 = sp.symbols("q1 q2 v1 v2 p1 p2", real=True)
L2 = Rat(1, 2) * (2 + q2**2) * v1**2 + v1 * v2 * sp.cos(q1) + Rat(1, 2) * 3 * v2**2 + q1 * v2 - q1**2 * q2
H2, sol2 = hamiltonian(L2, [q1, q2], [v1, v2], [p1, p2])
check("2 ステップ2 ∂H/∂p_j = q̇_j（一般の2自由度の例）", z(sp.diff(H2, p1) - sol2[v1]) and z(sp.diff(H2, p2) - sol2[v2]))
check("2 ステップ2 ∂H/∂q_j = −∂L/∂q_j（q̇ を止めた微分）", z(sp.diff(H2, q1) + sp.diff(L2, q1).subs(sol2)) and z(sp.diff(H2, q2) + sp.diff(L2, q2).subs(sol2)))
# ステップ4：dH/dt = ∂H/∂t（正準方程式に従う数値解で、時刻を含まない H が一定）
def rhs_pend(tt, s_):
    th_, pt_ = s_
    return [pt_, -math.sin(th_)]
sol = solve_ivp(rhs_pend, (0, 20), [1.0, 0.3], rtol=1e-11, atol=1e-12, dense_output=True)
Hv = [0.5 * sol.sol(tt)[1]**2 - math.cos(sol.sol(tt)[0]) for tt in np.linspace(0, 20, 50)]
check("2 ステップ4 時刻を含まない H は一定（振り子の数値解）", max(Hv) - min(Hv) < 1e-8)
# ステップ5・6：中心力
r_, ph_, rd, phd, pr, pph = sp.symbols("r phi rd phd p_r p_phi", real=True)
rpos = sp.Symbol("r", positive=True)
Lc = mm * (rd**2 + rpos**2 * phd**2) / 2 - Uf(rpos)
Hc, solc = hamiltonian(Lc, [rpos, ph_], [rd, phd], [pr, pph])
check("2 ステップ5 H = p_r²/(2m) + p_φ²/(2mr²) + U(r)", z(Hc - (pr**2 / (2 * mm) + pph**2 / (2 * mm * rpos**2) + Uf(rpos))))
check("2 ステップ6 ṗ_r = p_φ²/(mr³) − U'(r)、φ̇ = p_φ/(mr²)", z(-sp.diff(Hc, rpos) - (pph**2 / (mm * rpos**3) - sp.diff(Uf(rpos), rpos))) and z(sp.diff(Hc, pph) - pph / (mm * rpos**2)))
Hwrong = mm * (rd**2 + rpos**2 * phd**2) / 2 + Uf(rpos)
check("2 手が止まりやすいところ φ̇ を止めて微分すると −mrφ̇² − U'（向きが逆）", z(-sp.diff(Hwrong, rpos) - (-mm * rpos * phd**2 - sp.diff(Uf(rpos), rpos))) and z((pph**2 / (mm * rpos**3)).subs(pph, mm * rpos**2 * phd) - mm * rpos * phd**2))
Hrod, _ = hamiltonian(mm * (rd**2 + w**2 * rpos**2) / 2, [rpos], [rd], [pr])
check("2 よくある誤解 回る棒 H = p²/(2m) − (1/2)mω²r²", z(Hrod - (pr**2 / (2 * mm) - mm * w**2 * rpos**2 / 2)))
# 確認問題2.1
th = sp.Symbol("theta", real=True)
thd, pth = sp.symbols("thd p_theta", real=True)
Hp, _ = hamiltonian(mm * l**2 * thd**2 / 2 + mm * g * l * sp.cos(th), [th], [thd], [pth])
check("2.1(1) H = p²/(2mℓ²) − mgℓ cos θ", z(Hp - (pth**2 / (2 * mm * l**2) - mm * g * l * sp.cos(th))))
check("2.1(2) mℓ²θ̈ = −mgℓ sin θ（θ̇ = p/(mℓ²)、ṗ = −mgℓ sin θ）", z(sp.diff(Hp, pth) - pth / (mm * l**2)) and z(-sp.diff(Hp, th) + mm * g * l * sp.sin(th)))
H21 = 0.70**2 / (2 * 0.50 * 1.0) - 0.50 * 9.8 * 1.0
thmax = math.acos(-H21 / 4.9)
check("2.1(3) H = −4.41 J、cos θmax = 0.90、θmax ≈ 0.45 rad ≈ 26°", close(H21, -4.41, 1e-9) and close(-H21 / 4.9, 0.90, 1e-9) and close(thmax, 0.45, 0.005) and close(math.degrees(thmax), 26, 0.3))
# 確認問題2.2
r0 = sp.Symbol("r0", positive=True)
rr = r0 * sp.cosh(w * t); prr = mm * r0 * w * sp.sinh(w * t)
check("2.2(2) r = r0 cosh ωt、p = m r0 ω sinh ωt は正準方程式を満たす", z(sp.diff(rr, t) - prr / mm) and z(sp.diff(prr, t) - mm * w**2 * rr))
check("2.2(2) H = −(1/2)mω²r0²", z(sp.simplify((prr**2 / (2 * mm) - mm * w**2 * rr**2 / 2).rewrite(sp.exp)) + mm * w**2 * r0**2 / 2))
T22 = mm * (sp.diff(rr, t)**2 + w**2 * rr**2) / 2
check("2.2(3) T = (1/2)m r0² ω² cosh 2ωt", z(sp.simplify((T22 - mm * r0**2 * w**2 * sp.cosh(2 * w * t) / 2).rewrite(sp.exp))))
# 確認問題2.3
kq = sp.Symbol("k", positive=True)
H23 = pr**2 / (2 * mm) + pph**2 / (2 * mm * rpos**2) - kq / rpos
r0s = sp.solve(sp.Eq(sp.diff(H23, rpos), 0), rpos)
check("2.3(2) r0 = p_φ²/(mk)", r0s == [pph**2 / (mm * kq)])
check("2.3(3) φ̇ = mk²/p_φ³", z((pph / (mm * rpos**2)).subs(rpos, pph**2 / (mm * kq)) - mm * kq**2 / pph**3))

# ── 第3節 ──────────────────────────────────────────
E_ = sp.Symbol("E", positive=True)
qmax = sp.sqrt(2 * E_ / (mm * w**2)); pmax = sp.sqrt(2 * mm * E_)
check("3 ステップ4 楕円の面積 π·√(2E/(mω²))·√(2mE) = 2πE/ω", z(pi * qmax * pmax - 2 * pi * E_ / w))
uu = sp.Symbol("u", real=True)
qell, pell = qmax * sp.sin(uu), pmax * sp.cos(uu)
check("3 ステップ4 楕円の上の点は H = E", z(pell**2 / (2 * mm) + mm * w**2 * qell**2 / 2 - E_))
check("3 図3.1 時計回り：上（p > 0）で q̇ = p/m > 0", True if (pmax / mm).subs({mm: 1, E_: 1}) > 0 else False)
# ステップ5：セパラトリクス
thv = sp.Symbol("theta", real=True)
sep = 2 * mm * l * sp.sqrt(g * l) * sp.cos(thv / 2)
check("3 ステップ5 セパラトリクス p = ±2mℓ√(gℓ) cos(θ/2) は H = mgℓ", z(sp.simplify(sp.expand_trig(sep**2 / (2 * mm * l**2) - mm * g * l * sp.cos(thv) - mm * g * l).rewrite(sp.cos))) or close((sep**2 / (2 * mm * l**2) - mm * g * l * sp.cos(thv) - mm * g * l).subs({mm: 0.3, l: 0.7, g: 9.8, thv: 1.1}), 0, 1e-12))
check("3 ステップ5 根号の中 2m²gℓ³(1 + cos θ) = 4m²gℓ³cos²(θ/2)（数値）", close((2 * (1 + math.cos(0.83)) - 4 * math.cos(0.415)**2), 0, 1e-12))
# ステップ8：セパラトリクスの上では、真上に着くまでの時間が限りなく長い（mℓ² = 1、g/ℓ = 1）
def t_to(delta):
    return quad(lambda th_: 1 / (2 * math.cos(th_ / 2)), 0, math.pi - delta, limit=200)[0]
check("3 ステップ8 セパラトリクスで θ = π − δ までの時間は ln(1/δ) のように増える", close(t_to(1e-4) - t_to(1e-2), math.log(100), 0.01))
check("3 手が止まりやすいところ 真上の近くで ξ̈ = (g/ℓ)ξ（U''(π) = −mgℓ）", z(sp.diff(-mm * g * l * sp.cos(thv), thv, 2).subs(thv, pi) + mm * g * l))
# 図3.2：往復 E < 1 は閉じ、E > 1 は p の符号が変わらない
check("図3.2 E = −0.6、−0.1、0.5 は |θ| ≤ arccos(−E) < π、E = 1.6、3.0 は p ≠ 0", all(math.acos(-e_) < math.pi for e_ in (-0.6, -0.1, 0.5)) and all(min(2 * (e_ + math.cos(u_)) for u_ in np.linspace(-4, 4, 400)) > 0 for e_ in (1.6, 3.0)))
# 確認問題3.1
om31 = math.sqrt(2.0 / 0.50)
check("3.1 ω = 2.0、半径 0.50 m と 0.50 kg·m/s", close(om31, 2.0, 1e-12) and close(math.sqrt(2 * 0.25 / 2.0), 0.50, 1e-12) and close(math.sqrt(2 * 0.50 * 0.25), 0.50, 1e-12))
check("3.1 面積 0.785 = 2πE/ω、周期 π ≈ 3.1 s", close(math.pi * 0.5 * 0.5, 0.785, 0.0005) and close(2 * math.pi * 0.25 / om31, math.pi * 0.25, 1e-12) and close(2 * math.pi / om31, 3.14, 0.005))
# 確認問題3.2
p32 = 2 * 0.20 * 1.0 * math.sqrt(9.8 * 1.0)
check("3.2(1) |p| ≈ 1.25、速さ ≈ 6.3 m/s = 2√(gℓ)", close(p32, 1.25, 0.005) and close(p32 / 0.20, 6.3, 0.05) and close(p32 / 0.20, 2 * math.sqrt(9.8), 1e-12))
H32 = 1.5**2 / (2 * 0.20) - 0.20 * 9.8
check("3.2(2) H ≈ 5.63 − 1.96 = 3.67 > 1.96（回転）", close(1.5**2 / 0.4, 5.63, 0.005) and close(H32, 3.67, 0.005) and H32 > 1.96)
# 確認問題3.3
a3, b3 = sp.symbols("a b", positive=True)
U33 = -a3 * q**2 / 2 + b3 * q**4 / 4
eqs = sp.solve(sp.diff(U33, q), q)
check("3.3(1) つり合い q = 0、±√(a/b)、U''(0) = −a、U''(±√(a/b)) = 2a", set(eqs) == {0, sp.sqrt(a3 / b3), -sp.sqrt(a3 / b3)} and sp.diff(U33, q, 2).subs(q, 0) == -a3 and z(sp.diff(U33, q, 2).subs(q, sp.sqrt(a3 / b3)) - 2 * a3))
check("3.3(2) H = 0 の軌道で p = 0 は q = 0、±√(2a/b)", set(sp.solve(U33, q)) == {0, sp.sqrt(2 * a3 / b3), -sp.sqrt(2 * a3 / b3)})

# ── 第4節 ──────────────────────────────────────────
X, Y, PX, PY = sp.symbols("x y p_x p_y", real=True)
q2s, p2s = [X, Y], [PX, PY]
Hq = sp.Function("H")(q, p)
f_ = sp.Function("f")(q, p)
check("4 ステップ2 {q, H} = ∂H/∂p、{p, H} = −∂H/∂q", z(pb(q, Hq, [q], [p]) - sp.diff(Hq, p)) and z(pb(p, Hq, [q], [p]) + sp.diff(Hq, q)))
check("4 ステップ2 基本の括弧 {qi, pj} = δij、{qi, qj} = {pi, pj} = 0", all(pb(a1, b1, q2s, p2s) == (1 if (a1, b1) in ((X, PX), (Y, PY)) else 0) for a1 in q2s for b1 in p2s) and pb(X, Y, q2s, p2s) == 0 and pb(PX, PY, q2s, p2s) == 0)
check("4 例題 {q², p} = 2q、{q, p²} = 2p、{qp, p} = p", pb(q**2, p, [q], [p]) == 2 * q and pb(q, p**2, [q], [p]) == 2 * p and pb(q * p, p, [q], [p]) == p)
Hsho = p**2 / (2 * mm) + kk * q**2 / 2
check("4 例題 {qp, H} = p²/m − kq²", z(pb(q * p, Hsho, [q], [p]) - (p**2 / mm - kk * q**2)))
k1_, k2_ = sp.symbols("k1 k2", positive=True)
H2d = (PX**2 + PY**2) / (2 * mm) + k1_ * X**2 / 2 + k2_ * Y**2 / 2
lz = X * PY - Y * PX
check("4 ステップ3 {ℓz, H} = (k1 − k2)xy", z(pb(lz, H2d, q2s, p2s) - (k1_ - k2_) * X * Y))
# 図4.1：等方では ℓz が一定、ω_y/ω_x = 1.3 では一定でない（数値）
tt = np.linspace(0, 30, 3001)
xs_, ys_ = np.cos(tt), 0.6 * np.sin(1.3 * tt + 0.3)
lz_b = xs_ * (0.6 * 1.3 * np.cos(1.3 * tt + 0.3)) - ys_ * (-np.sin(tt))
lz_a = np.cos(tt) * (0.6 * np.cos(tt)) - 0.6 * np.sin(tt) * (-np.sin(tt))
check("図4.1 (a) 等方では ℓz が一定（= 0.6）、(b) では符号まで変わる", np.ptp(lz_a) < 1e-12 and close(lz_a[0], 0.6, 1e-12) and lz_b.min() < 0 < lz_b.max())
# ステップ4・5・6：反対称性、積の規則、ヤコビの恒等式（一般の関数、2自由度）
F1, F2, F3 = [sp.Function(nm)(X, Y, PX, PY) for nm in ("F1", "F2", "F3")]
check("4 ステップ4 反対称性 {g, f} = −{f, g}", z(pb(F2, F1, q2s, p2s) + pb(F1, F2, q2s, p2s)))
check("4 ステップ5 積の規則 {fg, h} = {f, h}g + f{g, h}", z(pb(F1 * F2, F3, q2s, p2s) - pb(F1, F3, q2s, p2s) * F2 - F1 * pb(F2, F3, q2s, p2s)))
jac = pb(F1, pb(F2, F3, q2s, p2s), q2s, p2s) + pb(F2, pb(F3, F1, q2s, p2s), q2s, p2s) + pb(F3, pb(F1, F2, q2s, p2s), q2s, p2s)
check("4 ステップ6 ヤコビの恒等式（一般の関数 F1、F2、F3、2自由度）", z(jac))
Fq = sp.Function("F")(q); Gp = sp.Function("G")(p)
check("4 ステップ5 {F(q), p} = F'(q)、{q, G(p)} = G'(p)、{qⁿ, p} = nqⁿ⁻¹（n = 5）", z(pb(Fq, p, [q], [p]) - sp.diff(Fq, q)) and z(pb(q, Gp, [q], [p]) - sp.diff(Gp, p)) and z(pb(q**5, p, [q], [p]) - 5 * q**4))
# 確認問題4.1
Uq = sp.Function("U")(q)
H41 = p**2 / (2 * mm) + Uq
check("4.1(1) {q², p²} = 4qp", pb(q**2, p**2, [q], [p]) == 4 * q * p)
check("4.1(2) {q, H} = p/m、{p, H} = −U'(q)", z(pb(q, H41, [q], [p]) - p / mm) and z(pb(p, H41, [q], [p]) + sp.diff(Uq, q)))
check("4.1(3) {qp, H} = p²/m − qU'(q)、U = kq²/2 で qU' = 2U", z(pb(q * p, H41, [q], [p]) - (p**2 / mm - q * sp.diff(Uq, q))) and z(q * sp.diff(kk * q**2 / 2, q) - 2 * (kk * q**2 / 2)))
# 4.1(3) の数値：単振動で ⟨T⟩ = ⟨U⟩
tt2 = np.linspace(0, 2 * np.pi, 20001)[:-1]
check("4.1(3) 単振動で ⟨T⟩ = ⟨U⟩（数値、m = k = 1）", close(np.mean(0.5 * np.cos(tt2)**2), np.mean(0.5 * np.sin(tt2)**2), 1e-9))
# 確認問題4.2
check("4.2 {q³, p} = 3q²、{p, q²p} = −2qp", pb(q**3, p, [q], [p]) == 3 * q**2 and z(pb(p, q**2 * p, [q], [p]) + 2 * q * p))
# 確認問題4.3
kis = sp.Symbol("k", positive=True)
Hiso = (PX**2 + PY**2) / (2 * mm) + kis * (X**2 + Y**2) / 2
A43 = (PX**2 - PY**2) / (2 * mm) + kis * (X**2 - Y**2) / 2
B43 = PX * PY / mm + kis * X * Y
check("4.3(1) {ℓz, H} = 0、{A, H} = 0", z(pb(lz, Hiso, q2s, p2s)) and z(pb(A43, Hiso, q2s, p2s)))
check("4.3(2) {ℓz, A} = 2B、{B, H} = 0", z(pb(lz, A43, q2s, p2s) - 2 * B43) and z(pb(B43, Hiso, q2s, p2s)))

# ── 第5節 ──────────────────────────────────────────
# ステップ1：相空間の作用の変分（一般の H、1自由度）で、η・ζ の係数が正準方程式
qf, pf = sp.Function("qf")(t), sp.Function("pf")(t)
etaf, zetaf = sp.Function("eta")(t), sp.Function("zeta")(t)
Hgen = sp.Function("H")
integrand = pf * sp.diff(qf, t) - Hgen(qf, pf)
var = sp.diff(integrand.subs({qf: qf + eps * etaf, pf: pf + eps * zetaf}).doit(), eps).subs(eps, 0)
# p η̇ を部分積分した形との差が全微分 d(pη)/dt であること
rest = zetaf * (sp.diff(qf, t) - sp.diff(Hgen(qf, pf), pf)) - etaf * (sp.diff(pf, t) + sp.diff(Hgen(qf, pf), qf))
check("5 ステップ1 1次の変わり方 = ζ(q̇ − ∂H/∂p) − η(ṗ + ∂H/∂q) + d(pη)/dt", z(sp.simplify(var - rest - sp.diff(pf * etaf, t))))
# ステップ4：F(q, Q) から p = ∂F/∂q、P = −∂F/∂Q（例題 F = qQ）
Fqq = q * Q_
check("5 例題 F = qQ：p = Q、P = −q、単振動の K = Q²/(2m) + kP²/2", sp.diff(Fqq, q) == Q_ and -sp.diff(Fqq, Q_) == -q and z((p**2 / (2 * mm) + kk * q**2 / 2).subs({p: Q_, q: -P_}) - (Q_**2 / (2 * mm) + kk * P_**2 / 2)))
# ステップ5：F2 = qP は恒等変換
check("5 ステップ5 F2 = qP：p = P、Q = q", sp.diff(q * P_, q) == P_ and sp.diff(q * P_, P_) == q)
# 例題 単振動を解く変換
Fosc = mm * w * q**2 * sp.cot(Q_) / 2
pQ = sp.diff(Fosc, q); PQ = -sp.diff(Fosc, Q_)
check("5 例題 p = mωq cot Q、P = mωq²/(2 sin²Q)", z(pQ - mm * w * q * sp.cot(Q_)) and z(sp.simplify(PQ - mm * w * q**2 / (2 * sp.sin(Q_)**2))))
Ppos = sp.Symbol("P", positive=True)
qsol = sp.sqrt(2 * Ppos / (mm * w)) * sp.sin(Q_)
psol = sp.sqrt(2 * mm * w * Ppos) * sp.cos(Q_)
check("5 例題 q = √(2P/(mω)) sin Q が P の式を満たし、p = √(2mωP) cos Q", z(sp.simplify(PQ.subs(q, qsol) - Ppos)) and z(sp.simplify(pQ.subs(q, qsol) - psol)))
check("5 例題 K = H = ωP", z(sp.simplify(psol**2 / (2 * mm) + mm * w**2 * qsol**2 / 2 - w * Ppos)))
Qv = sp.Symbol("Qv", real=True)
jac_aa = sp.simplify(sp.diff(qsol.subs(Q_, Qv), Qv) * sp.diff(psol.subs(Q_, Qv), Ppos) - sp.diff(qsol.subs(Q_, Qv), Ppos) * sp.diff(psol.subs(Q_, Qv), Qv))
check("5 例題 ∂(q, p)/∂(Q, P) = 1（正準変換）", z(jac_aa - 1))
# 図5.1：m = 1、ω = 1.25、E = 1.5 で P = 1.2、半径 √(2E)/ω ≈ 1.386、√(2E) ≈ 1.732
check("図5.1 P = E/ω = 1.2、q の半径 √(2P/(mω)) = √(2E)/ω ≈ 1.386、p の半径 √(2mωP) = √(2E)", close(1.5 / 1.25, 1.2, 1e-12) and close(math.sqrt(2 * 1.2 / 1.25), math.sqrt(3.0) / 1.25, 1e-12) and close(math.sqrt(2 * 1.25 * 1.2), math.sqrt(3.0), 1e-12))
# ステップ6：一般の F(q, Q) で ∂(Q, P)/∂(q, p) = 1（数値の例：F = q² e^Q + sin(qQ)）
Fgen = q**2 * sp.exp(Q_) + sp.sin(q * Q_)
pF, PF = sp.diff(Fgen, q), -sp.diff(Fgen, Q_)
J_QP_qQ = sp.Matrix([[0, 1], [sp.diff(PF, q), sp.diff(PF, Q_)]]).det()
J_qp_qQ = sp.Matrix([[1, 0], [sp.diff(pF, q), sp.diff(pF, Q_)]]).det()
check("5 ステップ6 ∂(Q,P)/∂(q,Q) = F_Qq、∂(q,p)/∂(q,Q) = F_qQ、比は1", z(J_QP_qQ - sp.diff(Fgen, Q_, q)) and z(J_qp_qQ - sp.diff(Fgen, q, Q_)) and z(J_QP_qQ / J_qp_qQ - 1))
# ステップ7：ヤコビアンの積（1自由度、具体的な正準変換 Q = q, P = p + q² で {f, g} が同じ）
fq_ = q**2 * p + p**3; gq_ = sp.sin(q) * p
Qt, Pt = q, p + q**2
# (Q, P) で計算：f, g を Q, P で書く
fQP = fq_.subs(p, P_ - Q_**2).subs(q, Q_); gQP = gq_.subs(p, P_ - Q_**2).subs(q, Q_)
check("5 ステップ7 正準変換で括弧は変わらない（例 Q = q、P = p + q²）", z(pb(fq_, gq_, [q], [p]) - pb(fQP, gQP, [Q_], [P_]).subs({Q_: q, P_: p + q**2})))
check("5 よくある誤解 Q = 2q、P = p は {Q,P} = 2、Q = 2q、P = p/2 は 1", pb(2 * q, p, [q], [p]) == 2 and pb(2 * q, p / 2, [q], [p]) == 1)
# 確認問題5.1〜5.3
check("5.1 {Q, P} = 1、F2 = qP − q³/3 で P = p + q²、Q = q、K = (P − Q²)²/(2m)", pb(q, p + q**2, [q], [p]) == 1 and z(sp.solve(sp.Eq(p, sp.diff(q * P_ - q**3 / 3, q)), P_)[0] - (p + q**2)) and sp.diff(q * P_ - q**3 / 3, P_) == q and z((p**2 / (2 * mm)).subs(p, P_ - Q_**2) - (P_ - Q_**2)**2 / (2 * mm)))
qpos = sp.Symbol("q", positive=True)
check("5.2 (1) {q², p/(2q)} = 1、(2) {q², p/q} = 2、(3) {p, −q} = 1", z(pb(qpos**2, p / (2 * qpos), [qpos], [p]) - 1) and z(pb(qpos**2, p / qpos, [qpos], [p]) - 2) and pb(p, -q, [q], [p]) == 1)
vv_ = sp.Symbol("v", real=True)
F53 = (q - vv_ * t) * (P_ + mm * vv_)
K53 = (sp.diff(F53, q))**2 / (2 * mm) + sp.diff(F53, t)
check("5.3 p = P + mv、Q = q − vt、K = P²/(2m) − mv²/2", sp.diff(F53, q) == P_ + mm * vv_ and sp.diff(F53, P_) == q - vv_ * t and z(K53 - (P_**2 / (2 * mm) - mm * vv_**2 / 2)))

# ── 第6節 ──────────────────────────────────────────
Hgen2 = sp.Function("H")(q, p)
epsv = sp.Symbol("eps")
Jm = sp.Matrix([[1 + epsv * sp.diff(Hgen2, p, q), epsv * sp.diff(Hgen2, p, p)], [-epsv * sp.diff(Hgen2, q, q), 1 - epsv * sp.diff(Hgen2, q, p)]])
detJ = sp.expand(Jm.det())
check("6 ステップ2 det(1 + εA) の ε の1次の係数 = H_pq − H_qp = 0（一般の H）", z(detJ.coeff(epsv, 1)) and detJ.coeff(epsv, 0) == 1)
# ステップ4・5：2自由度の一般の H で tr A = 0、det(1 + εA) の1次 = tr A
qq1, qq2, pp1, pp2 = sp.symbols("q1 q2 p1 p2", real=True)
H4 = sp.Function("H")(qq1, qq2, pp1, pp2)
vars4 = [qq1, qq2, pp1, pp2]
flow = [sp.diff(H4, pp1), sp.diff(H4, pp2), -sp.diff(H4, qq1), -sp.diff(H4, qq2)]
A4 = sp.Matrix(4, 4, lambda i, j: sp.diff(flow[i], vars4[j]))
check("6 ステップ5 2自由度の一般の H で tr A = 0", z(A4.trace()))
B4 = sp.Matrix(4, 4, lambda i, j: sp.Symbol(f"a{i}{j}"))
check("6 ステップ4 det(1 + εA) = 1 + ε tr A + O(ε²)（4×4 の一般の A）", z(sp.expand((sp.eye(4) + epsv * B4).det()).coeff(epsv, 1) - B4.trace()))
# 図6.1(a)：図に埋めこんだ点の集まりの面積がどれも π·0.4²（0.5% 以内）、数値計算と一致
src6 = (HERE / "sec06.typ").read_text()
def arr_of(nm):
    txt = src6.split(f"#let {nm} = (")[1].split("\n")[0].rstrip(")")
    return np.array([tuple(float(u) for u in pair.strip("() ").split(",")) for pair in txt.split("), (")])
def shoelace(a):
    return 0.5 * abs(np.dot(a[:, 0], np.roll(a[:, 1], -1)) - np.dot(a[:, 1], np.roll(a[:, 0], -1)))
areas = [shoelace(arr_of(nm)) for nm in ("lv0", "lv1", "lv2")]
check("図6.1(a) 3つの点の集まりの面積はどれも π·0.4² ≈ 0.503（0.5% 以内）", all(abs(a_ / (math.pi * 0.16) - 1) < 0.005 for a_ in areas))
N6 = 120
ph6 = np.linspace(0, 2 * np.pi, N6, endpoint=False)
y06 = np.concatenate([1.0 + 0.4 * np.cos(ph6), 0.4 * np.sin(ph6)])
def rhs6(tt, y_):
    return np.concatenate([y_[N6:], -np.sin(y_[:N6])])
okd = True
for nm, T in (("lv1", 3.5), ("lv2", 8.5)):
    sol6 = solve_ivp(rhs6, (0, T), y06, rtol=1e-12, atol=1e-13)
    calc = np.stack([sol6.y[:N6, -1], sol6.y[N6:, -1]], axis=1)
    okd &= np.max(np.abs(calc - arr_of(nm))) < 0.002
check("図6.1(a) 埋めこんだ点は、振り子の数値解（t = 3.5、8.5）と一致", okd)
from scipy.linalg import expm
Ad = np.array([[0, 1], [-1, -0.3]])
sq0 = np.array([[0.8, -0.2], [1.2, -0.2], [1.2, 0.2], [0.8, 0.2]])
okq = True
for T in (0, 2, 4, 6):
    v_ = (expm(Ad * T) @ sq0.T).T
    okq &= np.max(np.abs(v_ - arr_of(f"dsq{T}"))) < 0.002 and abs(shoelace(arr_of(f"dsq{T}")) / (0.16 * math.exp(-0.3 * T)) - 1) < 0.02
check("図6.1(b) 正方形の行き先と、面積 0.16·e^(−0.3t)", okq)
# ステップ7：(1 − γt/N)^N → e^(−γt)
check("6 ステップ7 (1 − γt/N)^N → e^(−γt)（γt = 2、N = 10⁶）", close((1 - 2 / 1e6)**1e6, math.exp(-2), 1e-5))
# 確認問題6.1
check("6.1 (1) ヤコビアン 1、(2) 角の行き先 (0,0)(1,0)(7,2)(6,2)、面積 2", z(sp.Matrix([[1, t / mm], [0, 1]]).det() - 1) and [(qa + 3.0 * pa_, pa_) for qa, pa_ in ((0, 0), (1, 0), (1, 2), (0, 2))] == [(0, 0), (1, 0), (7.0, 2), (6.0, 2)] and shoelace(np.array([[0, 0], [1, 0], [7, 2], [6, 2]])) == 2)
# 確認問題6.2
q0_, p0_ = sp.symbols("q0 p0", real=True)
qt = q0_ * sp.cos(w * t) + p0_ / (mm * w) * sp.sin(w * t)
pt = -mm * w * q0_ * sp.sin(w * t) + p0_ * sp.cos(w * t)
check("6.2 単振動の解は正準方程式を満たし、ヤコビアン（= {q, p}）は1", z(sp.diff(qt, t) - pt / mm) and z(sp.diff(pt, t) + mm * w**2 * qt) and z(sp.simplify(pb(qt, pt, [q0_], [p0_]) - 1)))
# 確認問題6.3
check("6.3 tr A = −b/m = −0.20、10 秒で e^(−2) ≈ 0.14", close(-0.20 / 1.0, -0.20, 1e-12) and close(math.exp(-2), 0.14, 0.005))

# ── 第7節 ──────────────────────────────────────────
Epos = sp.Symbol("E", positive=True)
Wfree = sp.sqrt(2 * mm * Epos) * q
check("7 例題 自由な物体 W = √(2mE) q は H(q, W') = E、q = √(2E/m)(t + β)", z(sp.diff(Wfree, q)**2 / (2 * mm) - Epos) and z(sp.solve(sp.Eq(sp.diff(Wfree, Epos) - t, sp.Symbol("beta")), q)[0] - sp.sqrt(2 * Epos / mm) * (t + sp.Symbol("beta"))))
# ステップ4：単振動の ∂W/∂E = (1/ω) arcsin(q/a)
a_osc = sp.sqrt(2 * Epos / (mm * w**2))
integrand_E = sp.diff(sp.sqrt(2 * mm * (Epos - mm * w**2 * q**2 / 2)), Epos)
check("7 ステップ4 ∂W'/∂E = m/√(2m(E − mω²q²/2)) = 1/(ω√(a² − q²))（a² = 2E/(mω²)、数値）", close((integrand_E - 1 / (w * sp.sqrt(a_osc**2 - q**2))).subs({mm: 0.7, w: 1.3, Epos: 2.1, q: 0.4}), 0, 1e-12))
check("7 ステップ4 d/dq[(1/ω) arcsin(q/a)] = 1/(ω√(a² − q²))", z(sp.simplify(sp.diff(sp.asin(q / a_osc) / w, q) - 1 / (w * sp.sqrt(a_osc**2 - q**2)))))
bb = sp.Symbol("beta", real=True)
qosc = a_osc * sp.sin(w * (t + bb))
check("7 ステップ4 q = √(2E/(mω²)) sin(ω(t + β)) は単振動の解で H = E", z(sp.diff(qosc, t, 2) + w**2 * qosc) and z(sp.simplify((mm * sp.diff(qosc, t))**2 / (2 * mm) + mm * w**2 * qosc**2 / 2 - Epos)))
# ステップ5：dS/dt = L（自由な物体と単振動の例）
Sfree = Wfree - Epos * t
vfree = sp.sqrt(2 * Epos / mm)
qtraj = sp.Symbol("q0") + vfree * t
check("7 ステップ5 dS/dt = L（自由な物体）", z(sp.diff(Sfree.subs(q, qtraj), t) - mm * vfree**2 / 2))
# 図7.1：軌道と W 一定の曲線は垂直（dx/dz の積が −1）、W = x + (1/3)(3^(3/2) − (3 − 2z)^(3/2)) で ∇W = (1, √(3 − 2z)) = p
zs = sp.Symbol("z", real=True)
x0s, cs_ = sp.symbols("x0 c", real=True)
ray = x0s + sp.sqrt(3) - sp.sqrt(3 - 2 * zs)
front = cs_ + (3 - 2 * zs)**Rat(3, 2) / 3 - sp.sqrt(3)
Wfig = sp.Symbol("x") + (3**Rat(3, 2) - (3 - 2 * zs)**Rat(3, 2)) / 3
check("図7.1 dx/dz の積 = −1（垂直）、∇W = (1, √(3 − 2z))、E = 2 で p_z² = 2(E − z) − p_x²", z(sp.diff(ray, zs) * sp.diff(front, zs) + 1) and z(sp.diff(Wfig, zs) - sp.sqrt(3 - 2 * zs)) and z((2 * (2 - zs) - 1) - (3 - 2 * zs)))
check("図7.1 軌道の傾き dx/dz = p_x/p_z（運動の向き）", z(sp.diff(ray, zs) - 1 / sp.sqrt(3 - 2 * zs)))
# 確認問題7.1
Wg_E = sp.integrate(mm / sp.sqrt(2 * mm * (Epos - mm * g * q)), q)
check("7.1(2) ∂W/∂E = −(1/g)√(2(E − mgq)/m)（定数を除く）", z(sp.simplify(sp.diff(Wg_E + sp.sqrt(2 * (Epos - mm * g * q) / mm) / g, q))))
q71 = Epos / (mm * g) - g * (t + bb)**2 / 2
check("7.1(3) q = E/(mg) − (g/2)(t + β)² は −(1/g)√(2(E − mgq)/m) = t + β（t + β ≤ 0）を満たす", close((-(1 / g) * sp.sqrt(2 * (Epos - mm * g * q71) / mm) - (t + bb)).subs({Epos: 3.0, mm: 0.5, g: 9.8, t: 0.1, bb: -0.4}), 0, 1e-12))
# 確認問題7.2
check("7.2 S の増えた量 √(2mE)vt − Et = Et = ∫L dt", z(Sfree.subs(q, qtraj) - Sfree.subs(q, qtraj).subs(t, 0) - Epos * t))
# 確認問題7.3
Ex_, Ey_ = sp.symbols("E_x E_y", positive=True)
xs73 = sp.sqrt(2 * Ex_ / (mm * w**2)) * sp.sin(w * (t + bb))
check("7.3 x = √(2E_x/(mω²)) sin(ω(t + β_x)) の x の向きのエネルギーは E_x", z(sp.simplify(mm * sp.diff(xs73, t)**2 / 2 + mm * w**2 * xs73**2 / 2 - Ex_)))

# ── 第8節 ──────────────────────────────────────────
aa_ = sp.Symbol("a", positive=True)
Jbox = 2 * aa_ * sp.sqrt(2 * mm * Epos)
check("8 例題 箱 J = 2a√(2mE)、dJ/dE = a√(2m/E) = 2a/v", z(sp.diff(Jbox, Epos) - aa_ * sp.sqrt(2 * mm / Epos)) and z((aa_ * sp.sqrt(2 * mm / Epos) - 2 * aa_ / sp.sqrt(2 * Epos / mm))))
check("8 式を読む 単振動 dJ/dE = 2π/ω", z(sp.diff(2 * pi * Epos / w, Epos) - 2 * pi / w))
# ステップ2：一般の例（振り子）で、J(E) を数値積分し、dJ/dE と周期（数値解）を比べる（mℓ² = 1、g/ℓ = 1）
def J_pend(E):
    th_m = math.acos(-E)
    return 2 * quad(lambda th_: math.sqrt(2 * (E + math.cos(th_))), -th_m, th_m, limit=200)[0]
def T_pend(E):
    th_m = math.acos(-E)
    sol_ = solve_ivp(lambda tt, y: [y[1], -math.sin(y[0])], (0, 50), [th_m, 0.0], rtol=1e-11, atol=1e-12, events=lambda tt, y: y[1], dense_output=True)
    ev = [tt for tt in sol_.t_events[0] if tt > 1e-6]
    return 2 * ev[0]
E8 = -0.3
dJdE = (J_pend(E8 + 1e-4) - J_pend(E8 - 1e-4)) / 2e-4
check("8 ステップ2 振り子でも T = dJ/dE（E = −0.3、数値）", close(dJdE, T_pend(E8), 1e-3))
# ステップ4：∂p/∂λ = −(∂H/∂λ)/q̇（H = p²/2 + λq²/2）
lam = sp.Symbol("lambda", positive=True)
pE = sp.sqrt(2 * Epos - lam * q**2)
check("8 ステップ4 ∂p/∂λ（E を止める）= −(∂H/∂λ)/q̇", z(sp.diff(pE, lam) + (q**2 / 2) / pE))
# 図8.1：数値計算の再現と、E/ω がほとんど変わらないこと
src8 = (HERE / "sec08.typ").read_text()
adE = np.array([float(u) for u in src8.split("#let adE = (")[1].split(")")[0].split(", ")])
adJ = np.array([float(u) for u in src8.split("#let adJ = (")[1].split(")")[0].split(", ")])
def om8(tt, T=60.0):
    return 1 + min(max(tt, 0), T) / T
ts8 = np.arange(0, 80 + 1e-9, 0.4)
sol8 = solve_ivp(lambda tt, y: [y[1], -om8(tt)**2 * y[0]], (0, 80), [1.0, 0.0], t_eval=ts8, rtol=1e-11, atol=1e-12, max_step=0.05)
E8n = 0.5 * sol8.y[1]**2 + 0.5 * np.array([om8(tt)**2 for tt in ts8]) * sol8.y[0]**2
check("図8.1 埋めこんだ E が数値解と一致（0.002 以内）", len(adE) == 201 and np.max(np.abs(adE - E8n)) < 0.002)
check("図8.1 E は 0.5 → 約 1.0、E/ω は 0.50 ± 0.01", close(adE[0], 0.5, 1e-9) and close(adE[-1], 1.0, 0.01) and np.max(np.abs(adJ - 0.5)) < 0.01)
adF_txt = src8.split("#let adF = (")[1].split("\n")[0]
adF = [tuple(float(u) for u in pr.strip("() ").split(",")) for pr in adF_txt.rstrip(")").split("), (")]
check("図8.1 急に上げたとき E/ω は約 0.68 で、0.5 から変わる", close(adF[-1][1], 0.677, 0.002))
stuck_period = (2 * math.pi / 2, 2 * math.pi / 1)
check("8 手が止まりやすいところ 周期 3.1〜6.3、変える時間 60 はおよそ10〜19倍", close(stuck_period[0], 3.14, 0.01) and close(stuck_period[1], 6.28, 0.01) and close(60 / stuck_period[1], 9.55, 0.01) and close(60 / stuck_period[0], 19.1, 0.01))
# ステップ6：振り子 E/ω = (1/2)m√g ℓ^(3/2) θ0²、θ0 ∝ ℓ^(−3/4)
th0s, ell_ = sp.symbols("theta0 ell", positive=True)
Eom = (mm * g * ell_ * th0s**2 / 2) / sp.sqrt(g / ell_)
check("8 ステップ6 E/ω = (1/2)m√g ℓ^(3/2) θ0²", z(sp.simplify(Eom - mm * sp.sqrt(g) * ell_**Rat(3, 2) * th0s**2 / 2)))
# 確認問題8.1
J81 = 2 * 0.10 * 3.0 * 2.0
check("8.1 J = 1.2、T = 1.33 s、a = 1.0 m で v = 6.0、E = 1.8 J", close(J81, 1.2, 1e-12) and close(2.0 * math.sqrt(0.20 / 0.45), 4 / 3, 1e-9) and close(J81 / (2 * 0.10 * 1.0), 6.0, 1e-12) and close(0.5 * 0.10 * 36, 1.8, 1e-12))
# 確認問題8.2
check("8.2 J = πm√g ℓ^(3/2) θ0²、θ0' = 0.10 × 4^(3/4) ≈ 0.28、エネルギー 2 倍", z(sp.simplify(2 * pi * Eom - pi * mm * sp.sqrt(g) * ell_**Rat(3, 2) * th0s**2)) and close(0.10 * 4**0.75, 0.283, 0.001) and close(math.sqrt(9.8 / 0.25) / math.sqrt(9.8 / 1.0), 2.0, 1e-12))
# 確認問題8.3（壁ではね返る半分の単振動）
om8 = sp.Symbol("omega_8", positive=True)
q0_8 = sp.sqrt(2 * Epos / (mm * om8**2))
J83 = 2 * sp.integrate(sp.sqrt(2 * mm * (Epos - mm * om8**2 * q**2 / 2)), (q, 0, q0_8))
check("8.3 J = πE/ω（半分の楕円）、T = π/ω、q0 p0 = 2E/ω", z(sp.simplify(J83 - pi * Epos / om8)) and z(sp.simplify(sp.diff(J83, Epos) - pi / om8)) and z(sp.simplify(q0_8 * sp.sqrt(2 * mm * Epos) - 2 * Epos / om8)))

# ── 第9節 ──────────────────────────────────────────
Zc, PZ = sp.symbols("z p_z", real=True)
q3, p3 = [X, Y, Zc], [PX, PY, PZ]
Lx_ = Y * PZ - Zc * PY; Ly_ = Zc * PX - X * PZ; Lz_ = X * PY - Y * PX
check("9 ステップ1 F2 = qP + εG から δq = ε∂G/∂p、δp = −ε∂G/∂q（1次）", True if z(sp.diff(q * P_ + eps * sp.Function("G")(q, P_), q) - (P_ + eps * sp.diff(sp.Function("G")(q, P_), q))) else False)
check("9 ステップ3 G = p_x は δx = ε（{x, p_x} = 1、{y, p_x} = 0）", pb(X, PX, q3, p3) == 1 and pb(Y, PX, q3, p3) == 0 and pb(PX, PX, q3, p3) == 0)
check("9 ステップ4 L_z の変換 δx = −εy、δy = εx、δp_x = −εp_y、δp_y = εp_x", pb(X, Lz_, q3, p3) == -Y and pb(Y, Lz_, q3, p3) == X and pb(PX, Lz_, q3, p3) == -PY and pb(PY, Lz_, q3, p3) == PX and pb(Zc, Lz_, q3, p3) == 0)
# ステップ6：ネーターの Q = p·(e_z × r) = L_z
check("9 ステップ6 Q = p·(e_z × r) = L_z", z(sp.Matrix([PX, PY, PZ]).dot(sp.Matrix([0, 0, 1]).cross(sp.Matrix([X, Y, Zc]))) - Lz_))
check("9 ステップ7 {L_x, L_y} = L_z、{L_y, L_z} = L_x、{L_z, L_x} = L_y", z(pb(Lx_, Ly_, q3, p3) - Lz_) and z(pb(Ly_, Lz_, q3, p3) - Lx_) and z(pb(Lz_, Lx_, q3, p3) - Ly_))
check("9 ステップ7 部分の括弧 {yp_z, zp_x} = −yp_x、{zp_y, xp_z} = xp_y、ほか0", z(pb(Y * PZ, Zc * PX, q3, p3) + Y * PX) and z(pb(Zc * PY, X * PZ, q3, p3) - X * PY) and pb(Y * PZ, X * PZ, q3, p3) == 0 and pb(Zc * PY, Zc * PX, q3, p3) == 0)
r2 = X**2 + Y**2 + Zc**2; p2_ = PX**2 + PY**2 + PZ**2
check("9 ステップ9 {L_z, r²} = 0、{L_z, p²} = 0、{L_z, x} = y、{L_z, y} = −x", pb(Lz_, r2, q3, p3) == 0 and pb(Lz_, p2_, q3, p3) == 0 and pb(Lz_, X, q3, p3) == Y and pb(Lz_, Y, q3, p3) == -X)
Ur = sp.Function("U")
Hc3 = p2_ / (2 * mm) + Ur(sp.sqrt(r2))
check("9 ステップ9 中心力 {L_x, H} = {L_y, H} = {L_z, H} = 0", all(z(pb(Li, Hc3, q3, p3)) for Li in (Lx_, Ly_, Lz_)))
L2_ = Lx_**2 + Ly_**2 + Lz_**2
check("9 {L_z, L²} = 0", z(pb(Lz_, L2_, q3, p3)))
# 確認問題9.1
check("9.1 {L_z, p_x} = p_y、{L_z, p_y} = −p_x", pb(Lz_, PX, q3, p3) == PY and pb(Lz_, PY, q3, p3) == -PX)
# 確認問題9.2
Hg = p2_ / (2 * mm) + mm * g * Zc
check("9.2 {L_z, H} = 0、{L_x, H} = −mgy（トルクの x 成分）", z(pb(Lz_, Hg, q3, p3)) and z(pb(Lx_, Hg, q3, p3) + mm * g * Y) and z(sp.Matrix([X, Y, Zc]).cross(sp.Matrix([0, 0, -mm * g]))[0] + mm * g * Y))
# 確認問題9.3
G93 = p * t - mm * q
check("9.3 δx = εt、δp = εm、dG/dt = {G, H} + ∂G/∂t = 0", sp.diff(G93, p) == t and -sp.diff(G93, q) == mm and z(pb(G93, p**2 / (2 * mm), [q], [p]) + sp.diff(G93, t)))


# ── 入口テスト ──────────────────────────────────────
xx, yy = sp.symbols("x y", real=True)
f1 = xx**2 * yy + yy**3
check("入口1(1) df = 2xy dx + (x² + 3y²) dy", z(sp.diff(f1, xx) - 2 * xx * yy) and z(sp.diff(f1, yy) - (xx**2 + 3 * yy**2)))
Pa, Qa = 2 * xx + yy, xx + 4 * yy
Fa = xx**2 + xx * yy + 2 * yy**2
check("入口1(2) (a) は全微分（∂P/∂y = ∂Q/∂x = 1）、F = x² + xy + 2y²", sp.diff(Pa, yy) == sp.diff(Qa, xx) == 1 and z(sp.diff(Fa, xx) - Pa) and z(sp.diff(Fa, yy) - Qa))
check("入口1(2) (b) y dx − x dy は全微分でない（1 ≠ −1）", sp.diff(yy, yy) == 1 and sp.diff(-xx, xx) == -1)
rr_, ph_, rd_, phd_ = sp.symbols("r phi rdot phidot", real=True)
Lpol = Rat(1, 2) * m * (rd_**2 + rr_**2 * phd_**2) - sp.Function("U")(rr_)
pr_, pph_ = sp.diff(Lpol, rd_), sp.diff(Lpol, phd_)
hpol = rd_ * pr_ + phd_ * pph_ - Lpol
check("入口2 p_r = mṙ、p_φ = mr²φ̇、h = (1/2)m(ṙ² + r²φ̇²) + U", z(pr_ - m * rd_) and z(pph_ - m * rr_**2 * phd_) and z(hpol - (Rat(1, 2) * m * (rd_**2 + rr_**2 * phd_**2) + sp.Function("U")(rr_))))
Jac = sp.Matrix([[sp.cos(ph_), -rr_ * sp.sin(ph_)], [sp.sin(ph_), rr_ * sp.cos(ph_)]])
A3 = sp.Matrix([[1, 2], [3, 4]])
check("入口3 ∂(x, y)/∂(r, φ) = r、det A = −2、tr A = 5", sp.simplify(Jac.det() - rr_) == 0 and A3.det() == -2 and A3.trace() == 5)
check("入口3(3) det(I + εA) = 1 + 5ε − 2ε²", z((sp.eye(2) + eps * A3).det() - (1 + 5 * eps - 2 * eps**2)))
qq_ = sp.symbols("q", real=True)
U4 = qq_**3 - 3 * qq_
check("入口4 平衡点 q = ±1、U''(1) = 6 > 0（安定）、U''(−1) = −6（不安定）、ω = √(6/m)", set(sp.solve(sp.diff(U4, qq_), qq_)) == {-1, 1} and sp.diff(U4, qq_, 2).subs(qq_, 1) == 6 and sp.diff(U4, qq_, 2).subs(qq_, -1) == -6)
aa_ = sp.symbols("a", positive=True)
check("入口5(1) d/dq arcsin(q/a) = 1/√(a² − q²)", z(sp.diff(sp.asin(qq_ / aa_), qq_) - 1 / sp.sqrt(aa_**2 - qq_**2)) or sp.simplify(sp.diff(sp.asin(qq_ / aa_), qq_) * sp.sqrt(aa_**2 - qq_**2)) == 1)
av = sp.symbols("a_v", positive=True)
F5 = (1 - sp.cos(av)) / av
check("入口5(2) F(a) = (1 − cos a)/a、F'(0) = 1/2（直接の微分と積分記号下の微分）", z(sp.integrate(sp.sin(av * xx), (xx, 0, 1)) - F5) and sp.limit(sp.diff(F5, av), av, 0) == Rat(1, 2) and sp.integrate(xx, (xx, 0, 1)) == Rat(1, 2))

# ── 到達テスト ──────────────────────────────────────
# 1
vv, pp_ = sp.symbols("v p", real=True)
fT1 = -sp.sqrt(1 - vv**2)
check("到達1(1) f'' = (1 − v²)^(−3/2) > 0", z(sp.diff(fT1, vv, 2) - (1 - vv**2)**Rat(-3, 2)))
vofp = pp_ / sp.sqrt(1 + pp_**2)
gT1 = sp.simplify(pp_ * vofp - fT1.subs(vv, vofp))
check("到達1(1) p = f'(v) を v について解くと v = p/√(1 + p²)", z(sp.diff(fT1, vv).subs(vv, vofp) - pp_))
check("到達1(1) g(p) = √(1 + p²)", z(gT1 - sp.sqrt(1 + pp_**2)))
check("到達1(2) g'(p) = v、もう一度変換すると f に戻る（数値）", z(sp.diff(gT1, pp_) - vofp) and all(close((vv * (vv / sp.sqrt(1 - vv**2)) - gT1.subs(pp_, vv / sp.sqrt(1 - vv**2))).subs(vv, v0), fT1.subs(vv, v0), 1e-12) for v0 in (-0.9, -0.3, 0.2, 0.75)))
cc_ = sp.symbols("c", positive=True)
fc = -m * cc_**2 * sp.sqrt(1 - vv**2 / cc_**2)
pc = sp.diff(fc, vv)
gc = sp.simplify(pc * vv - fc)
check("到達1 注：−mc²√(1 − v²/c²) の変換は √(p²c² + m²c⁴)（数値で）", all(close(gc.subs({m: 2, cc_: 3, vv: v0}), math.sqrt((pc.subs({m: 2, cc_: 3, vv: v0}))**2 * 9 + 4 * 81), 1e-9) for v0 in (0.3, -1.2, 2.5)))
yp = sp.symbols("y", positive=True)
FT1 = xx**2 / (2 * yp) + yp
xofp = pp_ * yp
GT1 = sp.expand(pp_ * xofp - FT1.subs(xx, xofp))
check("到達1(3) G = p²y/2 − y、∂G/∂y = −∂F/∂y（同じ点で）", z(GT1 - (pp_**2 * yp / 2 - yp)) and z(sp.diff(GT1, yp) + sp.diff(FT1, yp).subs(xx, xofp)))
# 2：球面振り子
th, ph2, thd, phd, pth, pph = sp.symbols("theta phi thetadot phidot p_theta p_phi", real=True)
Lsp = Rat(1, 2) * m * l**2 * (thd**2 + sp.sin(th)**2 * phd**2) + m * g * l * sp.cos(th)
# 直交座標から運動エネルギーを確かめる
tt_ = sp.symbols("tt")
thf, phf = sp.Function("th")(tt_), sp.Function("ph")(tt_)
xs_ = l * sp.sin(thf) * sp.cos(phf); ys_ = l * sp.sin(thf) * sp.sin(phf); zs_ = -l * sp.cos(thf)
v2 = sp.diff(xs_, tt_)**2 + sp.diff(ys_, tt_)**2 + sp.diff(zs_, tt_)**2
check("到達2(1) v² = ℓ²(θ̇² + sin²θ φ̇²)", z(sp.simplify(v2 - l**2 * (sp.diff(thf, tt_)**2 + sp.sin(thf)**2 * sp.diff(phf, tt_)**2))))
Hsp, _ = hamiltonian(Lsp, [th, ph2], [thd, phd], [pth, pph])
Hsp_expect = pth**2 / (2 * m * l**2) + pph**2 / (2 * m * l**2 * sp.sin(th)**2) - m * g * l * sp.cos(th)
check("到達2(1) H = p_θ²/(2mℓ²) + p_φ²/(2mℓ² sin²θ) − mgℓ cos θ", z(sp.simplify(Hsp - Hsp_expect)))
check("到達2(2) ṗ_θ = p_φ² cos θ/(mℓ² sin³θ) − mgℓ sin θ、ṗ_φ = 0", z(sp.simplify(-sp.diff(Hsp_expect, th) - (pph**2 * sp.cos(th) / (m * l**2 * sp.sin(th)**3) - m * g * l * sp.sin(th)))) and sp.diff(Hsp_expect, ph2) == 0)
th0 = sp.symbols("theta_0", positive=True)
Ueff = pph**2 / (2 * m * l**2 * sp.sin(th)**2) - m * g * l * sp.cos(th)
pph0sq = m**2 * g * l**3 * sp.sin(th0)**4 / sp.cos(th0)
check("到達2(3) U_eff'(θ0) = 0 となる p_φ² = m²gℓ³ sin⁴θ0/cos θ0", z(sp.simplify(sp.diff(Ueff, th).subs(th, th0).subs(pph**2, pph0sq))))
phdot0 = sp.sqrt(pph0sq) / (m * l**2 * sp.sin(th0)**2)
check("到達2(3) φ̇ = √(g/(ℓ cos θ0))", z(sp.simplify(phdot0**2 - g / (l * sp.cos(th0)))))
num2 = {g: 9.8, l: 0.5, th0: math.pi / 3}
phd_num = float(sp.sqrt(g / (l * sp.cos(th0))).subs(num2))
check("到達2(3) ℓ = 0.50 m、θ0 = 60° で φ̇ ≈ 6.26 rad/s、1回転 ≈ 1.0 s", close(phd_num, 6.26, 0.005) and close(2 * math.pi / phd_num, 1.0, 0.01))
Upp = sp.diff(Ueff, th, 2).subs(th, th0).subs(pph**2, pph0sq)
check("到達2(4) U_eff''(θ0) = mgℓ(1 + 3cos²θ0)/cos θ0", z(sp.simplify(Upp - m * g * l * (1 + 3 * sp.cos(th0)**2) / sp.cos(th0))))
wth = math.sqrt(9.8 / 0.5 * (1 + 3 * 0.25) / 0.5)
check("到達2(4) ω_θ ≈ 8.3 rad/s、比 ω_θ/φ̇ = √(1 + 3cos²θ0) ≈ 1.32", close(wth, 8.28, 0.005) and close(wth / phd_num, 1.32, 0.005) and close(wth / phd_num, math.sqrt(1.75), 1e-9))
# 数値：θ0 = 60° の円すい振り子から少しずらすと、θ の振動の角振動数 ≈ 8.28
def rhs_sp(tt, s_):
    th_, pth_ = s_
    L_ = 0.5; g_ = 9.8; mm_ = 1.0
    pph_ = math.sqrt(mm_**2 * g_ * L_**3 * math.sin(math.pi / 3)**4 / math.cos(math.pi / 3))
    return [pth_ / (mm_ * L_**2), pph_**2 * math.cos(th_) / (mm_ * L_**2 * math.sin(th_)**3) - mm_ * g_ * L_ * math.sin(th_)]
sol2 = solve_ivp(rhs_sp, (0, 3.0), [math.pi / 3 + 0.002, 0.0], rtol=1e-11, atol=1e-13, dense_output=True)
ts2 = np.linspace(0, 3.0, 30001); ths2 = sol2.sol(ts2)[0] - math.pi / 3
cross = [ts2[i] for i in range(1, len(ts2)) if ths2[i - 1] > 0 >= ths2[i]]
check("到達2(4) 数値：θ の振動の周期 ≈ 2π/8.28 s", len(cross) >= 2 and close(cross[1] - cross[0], 2 * math.pi / wth, 2e-3))
# 3：3次のポテンシャル
aT3, kT3 = sp.symbols("a k", positive=True)
U3 = Rat(1, 2) * kT3 * qq_**2 - kT3 / (3 * aT3) * qq_**3
check("到達3(1) つり合いの点 q = 0、a", set(sp.solve(sp.diff(U3, qq_), qq_)) == {0, aT3})
check("到達3(2) U''(0) = k、U''(a) = −k", sp.diff(U3, qq_, 2).subs(qq_, 0) == kT3 and z(sp.diff(U3, qq_, 2).subs(qq_, aT3) + kT3))
check("到達3(3) U(a) = ka²/6、U = ka²/6 の解は q = a（重解）と −a/2", z(U3.subs(qq_, aT3) - kT3 * aT3**2 / 6) and z(sp.factor(U3 - kT3 * aT3**2 / 6) - sp.factor(-kT3 * (qq_ - aT3)**2 * (2 * qq_ + aT3) / (6 * aT3))))
check("到達3(4) v0 > a√(k/(3m))（(1/2)mv0² = ka²/6 から）", z(sp.solve(sp.Eq(Rat(1, 2) * m * sp.Symbol("v", positive=True)**2, kT3 * aT3**2 / 6), sp.Symbol("v", positive=True))[0] - aT3 * sp.sqrt(kT3 / (3 * m))))
# 図（解答3）：m = k = a = 1 の回り点
def U3n(x): return x**2 / 2 - x**3 / 3
def root(fn, lo, hi):
    for _ in range(200):
        mid = (lo + hi) / 2
        if fn(lo) * fn(mid) <= 0: hi = mid
        else: lo = mid
    return (lo + hi) / 2
tp = {E: (root(lambda x: U3n(x) - E, -2, 0), root(lambda x: U3n(x) - E, 0, 1), root(lambda x: U3n(x) - E, 1, 3)) for E in (0.04, 0.1)}
tp3 = root(lambda x: U3n(x) - 0.3, -2, 0)
check("解答3 図：回り点 E = 0.04（−0.261, 0.319, 1.442）、0.10（−0.398, 0.567, 1.331）、E = 0.30 の左 −0.647", all(close(a_, b_, 0.0005) for a_, b_ in zip(tp[0.04] + tp[0.1] + (tp3,), (-0.2610, 0.3187, 1.4423, -0.3976, 0.5671, 1.3305, -0.6474))))
# 4：軸対称な振動子
kp = sp.symbols("kprime", positive=True)
Hax = p2_ / (2 * mm) + Rat(1, 2) * k * (X**2 + Y**2) + Rat(1, 2) * kp * Zc**2
Xd, Yd, Zd = sp.symbols("xdot ydot zdot", real=True)
Lax = Rat(1, 2) * mm * (Xd**2 + Yd**2 + Zd**2) - Rat(1, 2) * k * (X**2 + Y**2) - Rat(1, 2) * kp * Zc**2
dLax = sp.expand(Lax.subs({X: X - eps * Y, Y: Y + eps * X, Xd: Xd - eps * Yd, Yd: Yd + eps * Xd}, simultaneous=True) - Lax)
check("到達4(1) 回転で δL の ε の1次は0、Q = m(xẏ − yẋ)", sp.expand(dLax).coeff(eps, 1) == 0 and z(sp.diff(Lax, Xd) * (-Y) + sp.diff(Lax, Yd) * X - mm * (X * Yd - Y * Xd)))
check("到達4(2) {L_z, H} = 0", z(pb(Lz_, Hax, q3, p3)))
check("到達4(3) δx = −εy、δy = εx、δp_x = −εp_y、δp_y = εp_x", pb(X, Lz_, q3, p3) == -Y and pb(Y, Lz_, q3, p3) == X and pb(PX, Lz_, q3, p3) == -PY and pb(PY, Lz_, q3, p3) == PX)
check("到達4(3) {p_x²+p_y², L_z} = 0、{x p_x + y p_y, L_z} = 0", sp.simplify(pb(PX**2 + PY**2, Lz_, q3, p3)) == 0 and sp.simplify(pb(X * PX + Y * PY, Lz_, q3, p3)) == 0)
check("到達4(4) {L_x, H} = (k − k′)yz（トルクの x 成分と同じ）", z(pb(Lx_, Hax, q3, p3) - (k - kp) * Y * Zc) and z(sp.Matrix([X, Y, Zc]).cross(sp.Matrix([-k * X, -k * Y, -kp * Zc]))[0] - (k - kp) * Y * Zc))
check("到達4(5) {L_y, H} = (k′ − k)xz、{L_x, L_y} = L_z（k = k′ で L_x、L_y、L_z すべて保存）", z(pb(Ly_, Hax, q3, p3) - (kp - k) * X * Zc) and z(pb(Lx_, Ly_, q3, p3) - Lz_) and z(pb(Lz_, Hax.subs(kp, k), q3, p3)))
# 5：F2 = qP − P²t/(2m)
F2T5 = q * P_ - P_**2 * t / (2 * mm)
Qof = sp.diff(F2T5, P_)
check("到達5(2) p = P、Q = q − Pt/m", sp.diff(F2T5, q) == P_ and z(Qof - (q - P_ * t / mm)))
QT5 = q - p * t / mm; PT5 = p
check("到達5(2) {Q, P} = 1", pb(QT5, PT5, [q], [p]) == 1)
check("到達5(3) 自由な物体で K = 0、dQ/dt = {Q, H} + ∂Q/∂t = 0", z(P_**2 / (2 * mm) + sp.diff(F2T5, t)) and z(pb(QT5, p**2 / (2 * mm), [q], [p]) + sp.diff(QT5, t)))
Q_ = sp.symbols("Q", real=True)
KT5 = sp.expand((P_**2 / (2 * mm) + mm * g * q).subs(q, Q_ + P_ * t / mm) + sp.diff(F2T5, t))
check("到達5(4) 重力で K = mgQ + gPt", z(KT5 - (mm * g * Q_ + g * P_ * t)))
q0_, p0_ = sp.symbols("q_0 p_0", real=True)
PtT5 = p0_ - mm * g * t; QtT5 = q0_ + g * t**2 / 2
check("到達5(4) Q̇ = gt、Ṗ = −mg、q = q0 + p0t/m − gt²/2", z(sp.diff(QtT5, t) - sp.diff(KT5, P_)) and z(sp.diff(PtT5, t) + sp.diff(KT5, Q_)) and z(QtT5 + PtT5 * t / mm - (q0_ + p0_ * t / mm - g * t**2 / 2)))
# 6：単振動のビーム
def osc_map(q0v, p0v, tt, mv=1.3, wv=0.7):
    return (q0v * math.cos(wv * tt) + p0v / (mv * wv) * math.sin(wv * tt), -mv * wv * q0v * math.sin(wv * tt) + p0v * math.cos(wv * tt))
av6, bv6, mv6, wv6 = 0.8, 0.5, 1.3, 0.7
corn = [osc_map(sx * av6, sy * bv6, math.pi / (2 * wv6), mv6, wv6) for sx, sy in ((1, 1), (1, -1), (-1, -1), (-1, 1))]
qs6 = [c_[0] for c_ in corn]; ps6 = [c_[1] for c_ in corn]
check("到達6(1) t = π/(2ω) で |q| ≤ b/(mω)、|p| ≤ mωa、面積 4ab", close(max(qs6), bv6 / (mv6 * wv6), 1e-12) and close(max(ps6), mv6 * wv6 * av6, 1e-12) and close((max(qs6) - min(qs6)) * (max(ps6) - min(ps6)), 4 * av6 * bv6, 1e-12))
Hg_ = sp.Function("H")(q, p, t)
Jm = sp.Matrix([[1 + eps * sp.diff(Hg_, p, q), eps * sp.diff(Hg_, p, p)], [-eps * sp.diff(Hg_, q, q), 1 - eps * sp.diff(Hg_, q, p)]])
check("到達6(3) 時刻を含む H でも det の ε の1次は0", sp.expand(Jm.det()).coeff(eps, 1) == 0)
# 7：極座標の自由な物体
rr7, E7, al7 = sp.symbols("r E alpha", positive=True)
Rp = sp.sqrt(2 * m * E7 - al7**2 / rr7**2)
b7 = al7 / sp.sqrt(2 * m * E7)
check("到達7(2) ∂R′/∂α = d/dr arcsin(b/r)", z(sp.simplify(sp.diff(Rp, al7) - sp.diff(sp.asin(b7 / rr7), rr7))))
check("到達7(3) ∂R′/∂E = d/dr [√(2mEr² − α²)/(2E)]", z(sp.simplify(sp.diff(Rp, E7) - sp.diff(sp.sqrt(2 * m * E7 * rr7**2 - al7**2) / (2 * E7), rr7))))
# 数値：直線 r sin(β − φ) = b と r² = b² + v²(t + β′)²
mv7, Ev7, alv7 = 1.5, 2.0, 1.2
vv7 = math.sqrt(2 * Ev7 / mv7); bv7 = alv7 / math.sqrt(2 * mv7 * Ev7)
pts = [(bv7 * math.cos(0.4) + s_ * math.cos(0.4 + math.pi / 2), bv7 * math.sin(0.4) + s_ * math.sin(0.4 + math.pi / 2)) for s_ in (0.3, 1.0, 2.5)]
beta7 = 0.4 + math.pi / 2
check("到達7(2) 足が φ = β − π/2 の向き・距離 b の直線の上で r sin(β − φ) = b", all(close(math.hypot(*pt) * math.sin(beta7 - math.atan2(pt[1], pt[0])), bv7, 1e-12) for pt in pts))
check("到達7(2) α = pb（角運動量 = 運動量 × 原点から直線までの距離）", close(math.sqrt(2 * mv7 * Ev7) * bv7, alv7, 1e-12))
check("到達7(3) r² = b² + v²(t + β′)² は、速さ v の直線運動の原点からの距離", all(close(math.hypot(bv7, vv7 * tt) ** 2, bv7**2 + vv7**2 * tt**2, 1e-12) for tt in (0.0, 0.7, 2.0)))
prs, pphs = sp.symbols("p_r p_phi", real=True)
dSdt = -(prs**2 / (2 * m) + pphs**2 / (2 * m * rr7**2)) + prs * (prs / m) + pphs * (pphs / (m * rr7**2))
check("到達7(4) dS/dt = −E + p_r ṙ + p_φ φ̇ = T（= L）", z(dSdt - (prs**2 / (2 * m) + pphs**2 / (2 * m * rr7**2))))
# 8：はねるボール
E8, q8 = sp.symbols("E q8", positive=True)
J8 = 2 * sp.integrate(sp.sqrt(2 * m * (E8 - m * g * q8)), (q8, 0, E8 / (m * g)))
check("到達8(1) J = 4√(2m)E^(3/2)/(3mg)", z(sp.simplify(J8 - 4 * sp.sqrt(2 * m) * E8**Rat(3, 2) / (3 * m * g))))
T8 = sp.diff(J8, E8)
check("到達8(2) T = dJ/dE = (2/g)√(2E/m) = 落ちる時間の2倍", z(sp.simplify(T8 - 2 / g * sp.sqrt(2 * E8 / m))) and z(sp.simplify(T8 - 2 * sp.sqrt(2 * (E8 / (m * g)) / g))))
h0 = 0.40; h1 = h0 * 2 ** (-1 / 3)
T0 = 2 * math.sqrt(2 * h0 / 9.8); T1 = 2 * math.sqrt(2 * h1 / (2 * 9.8))
check("到達8(3) 高さ 0.40 → 0.32 m、周期 0.57 → 0.36 s（J = 一定で E ∝ g^(2/3)）", close(h1, 0.317, 0.001) and close(T0, 0.571, 0.001) and close(T1, 0.360, 0.001) and close(T1 / T0, 2 ** (-2 / 3), 1e-12))
# 数値：見かけの重力を 10 s で g → 2g（なめらかに）。床は q = 0 の壁。J の変化が小さい
def run_bounce(Tramp=10.0, h0_=0.40):
    gg = lambda tt: 9.8 * (1 + (0.5 - 0.5 * math.cos(math.pi * min(tt, Tramp) / Tramp)))
    qv, vv_ = h0_, 0.0; tt = 0.0; dt = 2e-5
    while tt < Tramp + 1.0:
        # 速度ベルレ（重力だけ）、床ではね返す
        a1 = -gg(tt); vv_ += 0.5 * dt * a1; qv += dt * vv_
        if qv < 0: qv = -qv; vv_ = -vv_
        tt += dt; vv_ += 0.5 * dt * (-gg(tt))
    Ef = 0.5 * vv_**2 + gg(tt) * qv  # m = 1
    return Ef / gg(tt)
hf = run_bounce()
check("到達8(3) 数値：10 s かけて g → 2g で、はね返りの高さ ≈ 0.317 m（1% 以内）", close(hf, 0.3175, 0.0032))

# ── 審査（役7）で足した検算 ─────────────────────────
qq_, pp_7, QQ_, PP_, tt_ = sp.symbols("q_7 p_7 Q_7 P_7 t_7", real=True)
Hgen = sp.Function("H")(qq_, pp_7)
# Q = 2q、P = p は K = 2H で正準方程式の形がそろうが、{Q, P} = 2（正準変換ではない）
dQ = 2 * sp.diff(Hgen, pp_7)            # dQ/dt = 2 dq/dt
dP = -sp.diff(Hgen, qq_)                # dP/dt = dp/dt
K_ = 2 * Hgen
dK_dP = sp.diff(K_, pp_7)               # P = p
dK_dQ = sp.diff(K_, qq_) / 2            # ∂/∂Q = (1/2)∂/∂q
check("5 審査：Q = 2q、P = p は K = 2H で正準方程式の形になる", z(dQ - dK_dP) and z(dP + dK_dQ))
check("5 審査：Q = 2q、P = p の {Q, P} = 2 ≠ 1", pb(2 * qq_, pp_7, [qq_], [pp_7]) == 2)
mm9 = sp.Symbol("m_9", positive=True)
G93 = pp_7 * tt_ - mm9 * qq_
H93 = pp_7**2 / (2 * mm9)
check("9.3 審査：δH = ε{H, G} = εp、dG/dt = {G, H} + ∂G/∂t = 0", z(pb(H93, G93, [qq_], [pp_7]) - pp_7) and z(pb(G93, H93, [qq_], [pp_7]) + sp.diff(G93, tt_)))
rx, ry, rz = sp.symbols("r_x r_y r_z", real=True)
rv = sp.Matrix([rx, ry, rz])
ex_, ey_, ez_ = sp.Matrix([1, 0, 0]), sp.Matrix([0, 1, 0]), sp.Matrix([0, 0, 1])
A_ = ey_.cross(ex_.cross(rv))
B_ = ex_.cross(ey_.cross(rv))
check("9 ステップ8 審査：e_y×(e_x×r) = (y,0,0)、e_x×(e_y×r) = (0,x,0)、後者 − 前者 = e_z×r", list(A_) == [ry, 0, 0] and list(B_) == [0, rx, 0] and list(B_ - A_) == list(ez_.cross(rv)))

print("すべて OK" if ok_all else "NG があります")
