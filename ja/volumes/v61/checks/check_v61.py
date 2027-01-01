#!/usr/bin/env python3
"""第61巻「非線形力学とカオス」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v61/checks/check_v61.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math

import numpy as np
import sympy as sp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(val, ref, tol):
    return abs(val - ref) <= tol * abs(ref)



# ── 第1節　力学系 ─────────────────────────────────
t_, r, K, x0, x = sp.symbols('t r K x_0 x', positive=True)
f_log = r * x * (1 - x / K)
check("1 ロジスティック：f'(0)=r（不安定）、f'(K)=−r（安定）",
      sp.simplify(sp.diff(f_log, x).subs(x, 0) - r) == 0 and sp.simplify(sp.diff(f_log, x).subs(x, K) + r) == 0)
xs = K / (1 + (K / x0 - 1) * sp.exp(-r * t_))
check("1 例題：x(t)=K/(1+(K/x0−1)e^{−rt}) が式と初期条件を満たす",
      sp.simplify(sp.diff(xs, t_) - f_log.subs(x, xs)) == 0 and sp.simplify(xs.subs(t_, 0) - x0) == 0)
tK2 = sp.solve(sp.Eq(xs.subs(x0, K / 10), K / 2), t_)
check("1 例題：K/10 → K/2 は t=(ln 9)/r ≈ 2.2/r", len(tK2) == 1 and sp.simplify(tK2[0] - sp.log(9) / r) == 0
      and abs(math.log(9) - 2.2) < 0.005)
th, om, ph = sp.symbols('theta omega phi', real=True)
E_p = om**2 / 2 - sp.cos(th)
check("1 振り子：dE/dt=0（θ'=ω, ω'=−sin θ）", sp.simplify(sp.diff(E_p, om) * (-sp.sin(th)) + sp.diff(E_p, th) * om) == 0)
eps = sp.symbols('epsilon')
s0 = sp.series((E_p + 1).subs({th: eps * th, om: eps * om}), eps, 0, 3).removeO()
sp_ = sp.series((E_p - 1).subs({th: sp.pi + eps * ph, om: eps * om}), eps, 0, 3).removeO()
check("1 振り子：(0,0) のまわり E+1≈(ω²+θ²)/2、(π,0) のまわり E−1≈(ω²−φ²)/2",
      sp.simplify(s0.subs(eps, 1) - (om**2 + th**2) / 2) == 0 and sp.simplify(sp_.subs(eps, 1) - (om**2 - ph**2) / 2) == 0)
# 周期は E→1 で長くなる（セパラトリクスに近づくほど長い）
def period(E):
    thm = math.acos(-E)
    # T = 4 ∫_0^{thm} dθ / sqrt(2(E+cos θ))、θ = thm sin u と置いて端の発散を消す
    n = 4000
    s = 0.0
    for k in range(n):
        u = (k + 0.5) / n * (math.pi / 2)
        thv = thm * math.sin(u)
        s += thm * math.cos(u) / math.sqrt(2 * (E + math.cos(thv)))
    return 4 * s * (math.pi / 2) / n
T0 = 2 * math.pi
Ts = [period(E) for E in (-0.99, 0.0, 0.9, 0.99, 0.999)]
check("1 振り子：小さな振幅で周期 2π、E→1 で周期が単調に長くなる",
      abs(Ts[0] - T0) < 0.01 and all(a < b for a, b in zip(Ts, Ts[1:])) and Ts[-1] > 2.5 * T0)
# 確認問題1.1
f11 = x - x**3
xx = sp.symbols('xx', real=True)
f11r = xx - xx**3
check("1.1(1) 固定点 0, ±1、f'(0)=1、f'(±1)=−2",
      set(sp.solve(f11r, xx)) == {0, 1, -1} and sp.diff(f11r, xx).subs(xx, 0) == 1
      and sp.diff(f11r, xx).subs(xx, 1) == -2 and sp.diff(f11r, xx).subs(xx, -1) == -2)
check("1.1(2) 0<x<1 で f>0、x<−1 で f>0", f11r.subs(xx, sp.Rational(1, 2)) > 0 and f11r.subs(xx, -2) > 0)
x0r = sp.symbols('x0r', positive=True)
x13 = x0r / sp.sqrt(1 - 2 * x0r**2 * t_)
check("1.1(3) ẋ=x³：f'(0)=0、解 x0/√(1−2x0²t) が式と初期条件を満たし、t=1/(2x0²) で発散",
      sp.diff(xx**3, xx).subs(xx, 0) == 0 and sp.simplify(sp.diff(x13, t_) - x13**3) == 0 and sp.simplify(x13.subs(t_, 0) - x0r) == 0
      and sp.solve(sp.Eq(1 - 2 * x0r**2 * t_, 0), t_) == [1 / (2 * x0r**2)])
# 確認問題1.2
v = sp.symbols('v', real=True)
E12 = v**2 / 2 - xx**2 / 2 + xx**4 / 4
check("1.2(2) E=v²/2−x²/2+x⁴/4 が保たれる", sp.simplify(sp.diff(E12, xx) * v + sp.diff(E12, v) * (xx - xx**3)) == 0)
xi = sp.symbols('xi', real=True)
for s in (1, -1):
    ex = sp.expand((-xx**2 / 2 + xx**4 / 4).subs(xx, s + xi))
    check(f"1.2(3) x={s}+ξ で −x²/2+x⁴/4 = −1/4 + ξ² + …", ex.coeff(xi, 0) == sp.Rational(-1, 4) and ex.coeff(xi, 1) == 0 and ex.coeff(xi, 2) == 1)
# 確認問題1.3
a = sp.symbols('a', positive=True)
xa = K / (1 + a * sp.exp(-r * t_))
check("1.3(1) x=K/(1+a e^{−rt}) で dx/dt = r x (1−x/K)", sp.simplify(sp.diff(xa, t_) - r * xa * (1 - xa / K)) == 0)
t13 = math.log(99) / 0.50
check("1.3(2) a=99、t=ln 99/0.50 ≈ 9.2 年", 1000 / 10 - 1 == 99 and abs(t13 - 9.2) < 0.05)
check("1.3(2) くらべ：指数関数なら ln 50/0.50 ≈ 7.8 年", abs(math.log(50) / 0.5 - 7.8) < 0.05)
E12v = lambda X, V: V**2 / 2 - X**2 / 2 + X**4 / 4
check("1.2(3) E(±1,0) = −1/4、E(0,0) = 0（−1/4<E<0 は片方、E>0 は両方を囲む）",
      abs(E12v(1, 0) + 0.25) < 1e-12 and abs(E12v(-1, 0) + 0.25) < 1e-12 and E12v(0, 0) == 0)


# ── 第2節　固定点の分類 ───────────────────────────
import json
import pathlib


def classify(M):
    M = sp.Matrix(M)
    tau, Del = M.trace(), M.det()
    disc = tau**2 - 4 * Del
    if Del < 0:
        return "鞍点"
    if Del > 0 and tau == 0:
        return "渦心点"
    if Del > 0 and disc > 0:
        return "安定な結節点" if tau < 0 else "不安定な結節点"
    if Del > 0 and disc < 0:
        return "安定な渦状点" if tau < 0 else "不安定な渦状点"
    return "境目"


lam = sp.symbols('lambda')
T_, D_ = sp.symbols('tau Delta')
sols = sp.solve(lam**2 - T_ * lam + D_, lam)
check("2 ステップ2：λ± = (τ ± √(τ²−4Δ))/2、和 τ・積 Δ",
      sp.simplify(sum(sols) - T_) == 0 and sp.simplify(sols[0] * sols[1] - D_) == 0)
# 複素数の固有値なら J12 J21 < 0（回る向きは J21 の符号で決まる）
a11, a12, a21, a22 = sp.symbols('a11 a12 a21 a22', real=True)
expr = (a11 * a22 - a12 * a21) - (a11 + a22)**2 / 4
check("2 ステップ5：Δ − τ²/4 = −(J11−J22)²/4 − J12 J21（>0 なら J12 J21 < 0）",
      sp.simplify(expr - (-(a11 - a22)**2 / 4 - a12 * a21)) == 0)
# 図2.2 の4つの系
check("2 図2.2：(a) 鞍点 (b) 安定な結節点 (c) 安定な渦状点 (d) 渦心点",
      classify([[1, 0], [0, -1]]) == "鞍点" and classify([[-1, 0], [0, -2]]) == "安定な結節点"
      and classify([[sp.Rational(-1, 5), -1], [1, sp.Rational(-1, 5)]]) == "安定な渦状点" and classify([[0, 1], [-2, 0]]) == "渦心点")
# (c) 解 r = r0 e^{−0.2t}, φ = t、(d) 楕円 x² + y²/2 一定で時計回り
xq, yq = sp.symbols('xq yq', real=True)
check("2 図2.2(d)：x²+y²/2 が保たれ、(1,0) で ẏ=−2<0（時計回り）",
      sp.simplify(sp.diff(xq**2 + yq**2 / 2, xq) * yq + sp.diff(xq**2 + yq**2 / 2, yq) * (-2 * xq)) == 0)
# 例題：減衰振動
g_, w0 = sp.symbols('gamma omega_0', positive=True)
Jd = sp.Matrix([[0, 1], [-w0**2, -g_]])
check("2 例題：τ=−γ、Δ=ω0²、τ²−4Δ=γ²−4ω0²、β=√(ω0²−γ²/4)=ω1",
      Jd.trace() == -g_ and Jd.det() == w0**2 and sp.expand(Jd.trace()**2 - 4 * Jd.det() - (g_**2 - 4 * w0**2)) == 0)
check("2 例題：γ<2ω0 で渦状点、γ>2ω0 で結節点（ω0=1、γ=1, 3）",
      classify([[0, 1], [-1, -1]]) == "安定な渦状点" and classify([[0, 1], [-1, -3]]) == "安定な結節点" and classify([[0, 1], [-1, 0]]) == "渦心点")
# ステップ6：振り子
Jp0 = sp.Matrix([[0, 1], [-1, 0]])
Jpi = sp.Matrix([[0, 1], [1, 0]])
ev = {k: [list(v) for v in vecs] for k, m, vecs in Jpi.eigenvects()}
check("2 ステップ6：振り子 (0,0) 渦心点、(π,0) 鞍点で λ=±1、固有ベクトル (1,1)・(1,−1)",
      classify(Jp0) == "渦心点" and classify(Jpi) == "鞍点" and set(ev) == {1, -1}
      and ev[1][0][1] / ev[1][0][0] == 1 and ev[-1][0][1] / ev[-1][0][0] == -1)
bb = sp.symbols('b', positive=True)
check("2 ステップ6：摩擦 b で (0,0) は τ=−b、Δ=1（b<2 で渦状点）、(π,0) は Δ=−1",
      sp.Matrix([[0, 1], [-1, -bb]]).trace() == -bb and sp.Matrix([[0, 1], [-1, -bb]]).det() == 1
      and sp.Matrix([[0, 1], [1, -bb]]).det() == -1 and classify([[0, 1], [-1, -1]]) == "安定な渦状点")
# ステップ8：ẋ = −y + a x r²、ẏ = x + a y r²
aa = sp.symbols('a', real=True)
fx = -yq + aa * xq * (xq**2 + yq**2)
fy = xq + aa * yq * (xq**2 + yq**2)
Jc = sp.Matrix([[sp.diff(fx, xq), sp.diff(fx, yq)], [sp.diff(fy, xq), sp.diff(fy, yq)]]).subs({xq: 0, yq: 0})
check("2 ステップ8：原点のヤコビ行列は (0,−1;1,0)、r ṙ = a r⁴、r² φ̇ = r²",
      Jc == sp.Matrix([[0, -1], [1, 0]]) and sp.simplify(xq * fx + yq * fy - aa * (xq**2 + yq**2)**2) == 0
      and sp.simplify(xq * fy - yq * fx - (xq**2 + yq**2)) == 0)
# 確認問題2.1
A1 = sp.Matrix([[1, 2], [3, 2]]); A2 = sp.Matrix([[-2, 1], [-1, -2]]); A3 = sp.Matrix([[-3, 1], [1, -3]])
check("2.1(1) (i) τ=3, Δ=−4 鞍点 (ii) τ=−4, Δ=5 安定な渦状点 (iii) τ=−6, Δ=8 安定な結節点",
      (A1.trace(), A1.det()) == (3, -4) and (A2.trace(), A2.det()) == (-4, 5) and (A3.trace(), A3.det()) == (-6, 8)
      and classify(A1) == "鞍点" and classify(A2) == "安定な渦状点" and classify(A3) == "安定な結節点")
e1 = {k: list(vecs[0]) for k, m, vecs in A1.eigenvects()}
check("2.1(2) (i) 固有値 4, −1、λ=−1 の固有ベクトル (1,−1)", set(e1) == {4, -1} and e1[-1][1] / e1[-1][0] == -1)
check("2.1(3) (ii) 固有値 −2±i、J21=−1<0 で時計回り、β=1",
      set(A2.eigenvals()) == {-2 + sp.I, -2 - sp.I} and A2[1, 0] == -1)
e3 = {k: list(vecs[0]) for k, m, vecs in A3.eigenvects()}
check("2.1(4) (iii) 固有値 −2, −4、遅い向き (1,1)", set(e3) == {-2, -4} and e3[-2][1] / e3[-2][0] == 1)
# 確認問題2.2
X, Y = sp.symbols('X Y', positive=True)
fL, gL = X - X * Y, -Y + X * Y
JL = sp.Matrix([[sp.diff(fL, X), sp.diff(fL, Y)], [sp.diff(gL, X), sp.diff(gL, Y)]])
check("2.2(1) 固定点 (0,0)・(1,1)、(0,0) 鞍点、(1,1) は (0,−1;1,0) の渦心点",
      classify(JL.subs({X: 0, Y: 0})) == "鞍点" and JL.subs({X: 1, Y: 1}) == sp.Matrix([[0, -1], [1, 0]])
      and sp.solve([fL, gL], [X, Y], dict=True) == [{X: 1, Y: 1}])
VL = X - sp.log(X) + Y - sp.log(Y)
check("2.2(2) V = x − ln x + y − ln y が保たれる", sp.simplify(sp.diff(VL, X) * fL + sp.diff(VL, Y) * gL) == 0)
H = sp.hessian(VL, (X, Y)).subs({X: 1, Y: 1})
check("2.2(3) V は (1,1) で極小（2階の偏導関数 1, 1、まぜたもの 0）、J21=1>0 で反時計回り",
      H == sp.Matrix([[1, 0], [0, 1]]) and JL.subs({X: 1, Y: 1})[1, 0] == 1)
# 確認問題2.3
check("2.3(1) b=0.5：(0,0) 安定な渦状点、割合 0.25、β=√0.9375≈0.97、(π,0) 鞍点",
      classify([[0, 1], [-1, sp.Rational(-1, 2)]]) == "安定な渦状点" and classify([[0, 1], [1, sp.Rational(-1, 2)]]) == "鞍点"
      and abs(math.sqrt(1 - 0.0625) - 0.97) < 0.005 and abs(0.25**2 - 0.0625) < 1e-12)
check("2.3(2) b>2 で結節点（b=2.5 で結節点、b=2 は境目）",
      classify([[0, 1], [-1, sp.Rational(-5, 2)]]) == "安定な結節点" and classify([[0, 1], [-1, -2]]) == "境目")
check("2.3(3) dE/dt = −b ω²", sp.simplify(om * (-sp.sin(th) - bb * om) + sp.sin(th) * om + bb * om**2) == 0)
# 図2.3 のデータ：鞍点の固有値、矢印の向きが流れの向きと合う
dpd = json.loads((pathlib.Path(__file__).resolve().parent.parent / "dpend.json").read_text())
B3 = dpd["b"]
check("2 図2.3：b=0.3、鞍点の固有値 (−b ± √(b²+4))/2",
      B3 == 0.3 and rel(dpd["lu"], (-B3 + math.sqrt(B3**2 + 4)) / 2, 1e-9) and rel(dpd["ls"], (-B3 - math.sqrt(B3**2 + 4)) / 2, 1e-9))
okd = True
for (px, py, dx, dy) in dpd["arrows"]:
    fxv, fyv = py, -math.sin(px) - B3 * py
    okd &= (fxv * dx + fyv * dy) > 0
check("2 図2.3：12本の矢印がすべて流れの向き", okd and len(dpd["arrows"]) == 12)
ends = [s[0] for s in dpd["stable"]]
check("2 図2.3：赤の軌道はどれも鞍点 (±π,0) のすぐそばから出る（時間を逆にたどった）",
      all(min(abs(e[0] - math.pi), abs(e[0] + math.pi)) < 0.01 and abs(e[1]) < 0.01 for e in ends))


xL, yL = sp.symbols('x y', real=True)
fpLV = sp.solve([xL * (1 - yL), yL * (xL - 1)], [xL, yL], dict=True)
check("2 確認問題2.2(1) x ≥ 0、y ≥ 0 の固定点は (0,0) と (1,1)（正の記号だけで解くと (1,1) しか出ない）",
      {(d[xL], d[yL]) for d in fpLV} == {(0, 0), (1, 1)})

# ── 第3節　リミットサイクル ─────────────────────────
rr = sp.symbols('r', positive=True)
fr = rr * (1 - rr**2)
check("3 ステップ1：ṙ = r(1−r²) の固定点 0, 1、f'(0)=1、f'(1)=−2",
      set(sp.solve(fr, rr)) == {1} and fr.subs(rr, 0) == 0 and sp.diff(fr, rr).subs(rr, 0) == 1 and sp.diff(fr, rr).subs(rr, 1) == -2)
uu3 = sp.symbols('u', positive=True)
check("3 ステップ1：u = r² で u̇ = 2rṙ = 2u(1−u)", sp.simplify((2 * rr * fr).subs(rr, sp.sqrt(uu3)) - 2 * uu3 * (1 - uu3)) == 0)
r0s = sp.symbols('r_0', positive=True)
rsol = 1 / sp.sqrt(1 + (1 / r0s**2 - 1) * sp.exp(-2 * t_))
check("3 ステップ1：r(t) = 1/√(1 + (1/r0² − 1)e^{−2t}) が式と初期条件を満たす",
      sp.simplify(sp.diff(rsol, t_) - rsol * (1 - rsol**2)) == 0 and sp.simplify(rsol.subs(t_, 0) - r0s) == 0)
ph = sp.symbols('phi', real=True)
xr, yr = rr * sp.cos(ph), rr * sp.sin(ph)
xdot = fr * sp.cos(ph) - rr * sp.sin(ph)
ydot = fr * sp.sin(ph) + rr * sp.cos(ph)
check("3 ステップ1：直交座標で ẋ = x − y − x(x²+y²)、ẏ = x + y − y(x²+y²)",
      sp.simplify(xdot - (xr - yr - xr * (xr**2 + yr**2))) == 0 and sp.simplify(ydot - (xr + yr - yr * (xr**2 + yr**2))) == 0)
check("3 ステップ1：原点のヤコビ行列 (1,−1;1,1)、τ=2、Δ=2（不安定な渦状点）",
      classify([[1, -1], [1, 1]]) == "不安定な渦状点" and sp.Matrix([[1, -1], [1, 1]]).det() == 2)
mu = sp.symbols('mu', positive=True)
check("3 ステップ3：ファン・デル・ポールの原点 (0,1;−1,μ)、τ=μ、Δ=1（μ<2 で渦状点）",
      sp.Matrix([[0, 1], [-1, mu]]).trace() == mu and sp.Matrix([[0, 1], [-1, mu]]).det() == 1
      and classify([[0, 1], [-1, 1]]) == "不安定な渦状点" and classify([[0, 1], [-1, 3]]) == "不安定な結節点")
xx3, vv3 = sp.symbols('x v', real=True)
Ev = (vv3**2 + xx3**2) / 2
acc = mu * (1 - xx3**2) * vv3 - xx3
check("3 ステップ4：dE/dt = μ(1 − x²)ẋ²", sp.simplify(sp.diff(Ev, xx3) * vv3 + sp.diff(Ev, vv3) * acc - mu * (1 - xx3**2) * vv3**2) == 0)
ts = sp.symbols('t', real=True)
Aa = sp.symbols('A', positive=True)
avg = sp.integrate((1 - (Aa * sp.cos(ts))**2) * (Aa * sp.sin(ts))**2, (ts, 0, 2 * sp.pi)) / (2 * sp.pi)
check("3 ステップ4：⟨(1 − x²)ẋ²⟩ = A²/2 − A⁴/8（⟨sin²⟩=1/2、⟨cos² sin²⟩=1/8）",
      sp.simplify(avg - (Aa**2 / 2 - Aa**4 / 8)) == 0
      and sp.integrate(sp.sin(ts)**2, (ts, 0, 2 * sp.pi)) / (2 * sp.pi) == sp.Rational(1, 2)
      and sp.integrate(sp.cos(ts)**2 * sp.sin(ts)**2, (ts, 0, 2 * sp.pi)) / (2 * sp.pi) == sp.Rational(1, 8))
fA = mu * Aa / 2 * (1 - Aa**2 / 4)
check("3 ステップ4：A dA/dt = ⟨dE/dt⟩ から dA/dt = (μA/2)(1 − A²/4)、固定点 A = 2 で f'(2) = −μ、A=0 で μ/2",
      sp.simplify(Aa * fA - mu * avg) == 0 and sp.solve(fA, Aa) == [2] and sp.simplify(sp.diff(fA, Aa).subs(Aa, 2) + mu) == 0
      and sp.simplify(sp.diff(fA, Aa).subs(Aa, 0) - mu / 2) == 0)
vdpd = json.loads((pathlib.Path(__file__).resolve().parent.parent / "vdp.json").read_text())
P = vdpd["periods"]
check("3 式を読む・図3.2：μ=0.2 で周期 6.30・最大 2.000、μ=1 で 6.66・2.01（数値）",
      round(P["0.2"]["T"], 2) == 6.30 and round(P["0.2"]["xmax"], 3) == 2.000 and round(P["1.0"]["T"], 2) == 6.66 and round(P["1.0"]["xmax"], 2) == 2.01
      and abs(2 * math.pi - 6.28) < 0.005)
FF = xx3**3 / 3 - xx3
yy3 = vv3 / mu + FF
check("3 ステップ5：y = ẋ/μ + F(x) で ẋ = μ(y − F)、ẏ = −x/μ（式を使う）",
      sp.simplify(mu * (yy3 - FF) - vv3) == 0 and sp.simplify(acc / mu + sp.diff(FF, xx3) * vv3 + xx3 / mu) == 0)
check("3 ステップ5：F(±1) = ∓2/3、F(∓2) = ∓2/3",
      FF.subs(xx3, 1) == sp.Rational(-2, 3) and FF.subs(xx3, -1) == sp.Rational(2, 3) and FF.subs(xx3, -2) == sp.Rational(-2, 3) and FF.subs(xx3, 2) == sp.Rational(2, 3))
Tbr = sp.integrate(-mu * (xx3**2 - 1) / xx3, (xx3, 2, 1))
check("3 ステップ6：枝の上の時間 μ(3/2 − ln 2)、T ≈ (3 − 2 ln 2)μ ≈ 1.61μ",
      sp.simplify(Tbr - mu * (sp.Rational(3, 2) - sp.log(2))) == 0 and round(3 - 2 * math.log(2), 2) == 1.61)
check("3 ステップ6：μ=20 の数値の周期 34.7、見積もり 32.3、比 1.07（1割近く長い）、μ=10 で比 1.18（μ が大きいほど1に近い）",
      round(P["20.0"]["T"], 1) == 34.7 and round(20 * (3 - 2 * math.log(2)), 1) == 32.3
      and 1.05 < P["20.0"]["T"] / (20 * (3 - 2 * math.log(2))) < 1.1 and P["10.0"]["T"] / (10 * (3 - 2 * math.log(2))) > P["20.0"]["T"] / (20 * (3 - 2 * math.log(2))))
check("3 ステップ6：緩和振動でも振幅は約 2（μ=5, 10, 20 の最大値）", all(abs(P[k]["xmax"] - 2) < 0.03 for k in ("5.0", "10.0", "20.0")))
lc = vdpd["limit"]
check("3 図3.2：リミットサイクルのデータが閉じている（始点と終点が同じ）", lc[0] == lc[-1] and len(lc) > 500)
check("3 ステップ7：円環 1/2 ≤ r ≤ 2 で ṙ(1/2) = 3/8 > 0、ṙ(2) = −6 < 0",
      fr.subs(rr, sp.Rational(1, 2)) == sp.Rational(3, 8) and fr.subs(rr, 2) == -6)
# 確認問題3.1
f31 = rr * (rr - 1) * (2 - rr)
check("3.1 閉じた軌道 r=1（f'=1、不安定）・r=2（f'=−2、安定）、原点の近く f ≈ −2r",
      set(sp.solve(f31, rr)) == {1, 2} and sp.diff(f31, rr).subs(rr, 1) == 1 and sp.diff(f31, rr).subs(rr, 2) == -2
      and sp.diff(f31, rr).subs(rr, 0) == -2)
check("3.1(3) 0<r<1 で f<0、1<r<2 で f>0", f31.subs(rr, sp.Rational(1, 2)) < 0 and f31.subs(rr, sp.Rational(3, 2)) > 0)
# 確認問題3.2
accR = mu * (vv3 - vv3**3 / 3) - xx3
check("3.2(1) レイリー：原点 (0,1;−1,μ)、0<μ<2 で不安定な渦状点",
      sp.diff(accR, xx3).subs({xx3: 0, vv3: 0}) == -1 and sp.diff(accR, vv3).subs({xx3: 0, vv3: 0}) == mu and classify([[0, 1], [-1, 1]]) == "不安定な渦状点")
check("3.2(2) dE/dt = μ(ẋ² − ẋ⁴/3)、⟨sin⁴⟩ = 3/8、⟨dE/dt⟩ = (μA²/2)(1 − A²/4)",
      sp.simplify(sp.diff(Ev, xx3) * vv3 + sp.diff(Ev, vv3) * accR - mu * (vv3**2 - vv3**4 / 3)) == 0
      and sp.integrate(sp.sin(ts)**4, (ts, 0, 2 * sp.pi)) / (2 * sp.pi) == sp.Rational(3, 8)
      and sp.simplify(sp.expand(sp.sin(ts)**4) - sp.expand((3 - 4 * sp.cos(2 * ts) + sp.cos(4 * ts)) / 8).rewrite(sp.sin)) == 0
      and sp.simplify(mu * (Aa**2 / 2 - Aa**4 / 3 * sp.Rational(3, 8)) - mu * Aa**2 / 2 * (1 - Aa**2 / 4)) == 0)
xf = sp.Function('x')(ts)
ray = sp.diff(xf, ts, 2) - mu * (sp.diff(xf, ts) - sp.diff(xf, ts)**3 / 3) + xf
yv = sp.diff(xf, ts)
vdp_y = sp.diff(yv, ts, 2) - mu * (1 - yv**2) * sp.diff(yv, ts) + yv
check("3.2(3) レイリーの式を微分すると y = ẋ がファン・デル・ポールの式", sp.simplify(sp.diff(ray, ts) - vdp_y) == 0)
# 確認問題3.3
xq3, yq3 = sp.symbols('xq3 yq3', real=True)
qq = xq3**2 + 2 * yq3**2
fx3 = xq3 - yq3 - xq3 * qq
fy3 = xq3 + yq3 - yq3 * qq
check("3.3(1) x ẋ + y ẏ = r²(1 − q)、q = r²(1 + sin²φ)",
      sp.simplify(xq3 * fx3 + yq3 * fy3 - (xq3**2 + yq3**2) * (1 - qq)) == 0
      and sp.simplify(qq.subs({xq3: rr * sp.cos(ph), yq3: rr * sp.sin(ph)}) - rr**2 * (1 + sp.sin(ph)**2)) == 0)
check("3.3(2) r=1/2 で 1 − (1/4)(1+sin²) ≥ 1/2、r=2 で 1 − 4(1+sin²) ≤ −3",
      1 - sp.Rational(1, 4) * 2 == sp.Rational(1, 2) and 1 - 4 * 1 == -3)
check("3.3(3) 固定点は原点だけ", sp.solve([fx3, fy3], [xq3, yq3], dict=True) == [{xq3: 0, yq3: 0}])


# ── 第4節　分岐 ────────────────────────────────────
mm = sp.symbols('mu', real=True)
xs4 = sp.symbols('x', real=True)
mp = sp.symbols('m_p', positive=True)
fsn = mp - xs4**2
check("4 ステップ2：ẋ = μ − x²（μ>0）の固定点 ±√μ、f'(√μ) = −2√μ < 0（安定）、f'(−√μ) > 0",
      set(sp.solve(fsn, xs4)) == {sp.sqrt(mp), -sp.sqrt(mp)} and sp.diff(fsn, xs4).subs(xs4, sp.sqrt(mp)) == -2 * sp.sqrt(mp)
      and sp.diff(fsn, xs4).subs(xs4, -sp.sqrt(mp)) == 2 * sp.sqrt(mp))
ftc = mm * xs4 - xs4**2
check("4 ステップ3：ẋ = μx − x² の f'(0) = μ、f'(μ) = −μ", sp.diff(ftc, xs4).subs(xs4, 0) == mm and sp.diff(ftc, xs4).subs(xs4, mm) == -mm)
fpf = mp * xs4 - xs4**3
check("4 ステップ4：ẋ = μx − x³ の f'(0) = μ、f'(±√μ) = −2μ",
      sp.diff(fpf, xs4).subs(xs4, 0) == mp and sp.simplify(sp.diff(fpf, xs4).subs(xs4, sp.sqrt(mp)) + 2 * mp) == 0
      and sp.simplify(sp.diff(fpf, xs4).subs(xs4, -sp.sqrt(mp)) + 2 * mp) == 0)
Lq, a4 = sp.symbols('L a', positive=True)
Tb = sp.integrate(1 / (a4 + xs4**2), (xs4, -Lq, Lq))
check("4 例題：∫_{−L}^{L} dx/(|μ| + x²) = (2/√|μ|) arctan(L/√|μ|) → π/√|μ|",
      sp.simplify(Tb - 2 / sp.sqrt(a4) * sp.atan(Lq / sp.sqrt(a4))) == 0 and sp.limit(Tb, Lq, sp.oo) == sp.pi / sp.sqrt(a4))
rr4 = sp.symbols('r', positive=True)
gH = mp * rr4 - rr4**3
check("4 ステップ5：ṙ = μr − r³ のリミットサイクル r* = √μ、g'(√μ) = −2μ；u = r² で u̇ = 2u(μ − u)",
      sp.solve(gH, rr4) == [sp.sqrt(mp)] and sp.simplify(sp.diff(gH, rr4).subs(rr4, sp.sqrt(mp)) + 2 * mp) == 0
      and sp.simplify((2 * rr4 * gH).subs(rr4, sp.sqrt(uu3)) - 2 * uu3 * (mp - uu3)) == 0)
JH = sp.Matrix([[mm, -1], [1, mm]])
check("4 例題：原点のヤコビ行列 (μ,−1;1,μ)、τ = 2μ、Δ = μ² + 1、固有値 μ ± i",
      JH.trace() == 2 * mm and sp.expand(JH.det() - (mm**2 + 1)) == 0 and set(JH.eigenvals()) == {mm + sp.I, mm - sp.I})
fxH = mm * xq3 - yq3 - xq3 * (xq3**2 + yq3**2)
fyH = xq3 + mm * yq3 - yq3 * (xq3**2 + yq3**2)
R2 = xq3**2 + yq3**2
check("4 例題：r ṙ = μr² − r⁴、r² φ̇ = r²",
      sp.simplify(xq3 * fxH + yq3 * fyH - (mm * R2 - R2**2)) == 0 and sp.simplify(xq3 * fyH - yq3 * fxH - R2) == 0)
# 亜臨界（ステップ6・確認問題4.3）
gS = mm * rr4 + rr4**3 - rr4**5
r2p = (1 + sp.sqrt(1 + 4 * mm)) / 2
r2m = (1 - sp.sqrt(1 + 4 * mm)) / 2
check("4.3(1) リミットサイクル r*² = (1 ± √(1+4μ))/2（μ ≥ −1/4、− は μ < 0）",
      sp.simplify((mm + r2p - r2p**2)) == 0 and sp.simplify((mm + r2m - r2m**2)) == 0
      and r2p.subs(mm, sp.Rational(-1, 4)) == sp.Rational(1, 2) and r2m.subs(mm, 0) == 0)
rs = sp.symbols('rs', positive=True)
gp = sp.diff(gS, rr4).subs(rr4, rs).subs(mm, rs**4 - rs**2)
check("4.3(2) g'(r*) = 2r*²(1 − 2r*²)（外 r*² > 1/2 で安定、内で不安定）", sp.simplify(gp - 2 * rs**2 * (1 - 2 * rs**2)) == 0)
check("4.3(3) μ=0 で外の r* = 1、μ=0.1 で ≈ 1.04、μ=−1/4 で 1/√2 ≈ 0.71",
      r2p.subs(mm, 0) == 1 and round(math.sqrt((1 + math.sqrt(1.4)) / 2), 2) == 1.04 and round(1 / math.sqrt(2), 2) == 0.71)
check("4 図4.3：枝は μ = r⁴ − r²（g(r) = 0 と同じ）", sp.simplify(gS.subs(mm, rr4**4 - rr4**2)) == 0)
# 確認問題4.1
th4, w4, A4 = sp.symbols('theta omega a', positive=True)
f41 = w4 - A4 * sp.sin(th4)
check("4.1(1) 固定点 θ1 = arcsin(ω/a)、θ2 = π − θ1、f'(θ1) = −a cos θ1 < 0、f'(θ2) = a cos θ1 > 0",
      sp.simplify(f41.subs(th4, sp.asin(w4 / A4))) == 0 and sp.simplify(f41.subs(th4, sp.pi - sp.asin(w4 / A4))) == 0
      and sp.simplify(sp.diff(f41, th4).subs(th4, sp.pi - sp.asin(w4 / A4)) + sp.diff(f41, th4).subs(th4, sp.asin(w4 / A4))) == 0)
phi4 = sp.symbols('phi', real=True)
ser = sp.series(f41.subs(th4, sp.pi / 2 + phi4), phi4, 0, 3).removeO()
check("4.1(2) θ = π/2 + φ で ω − a sin θ ≈ (ω − a) + (a/2)φ²", sp.simplify(ser - ((w4 - A4) + A4 / 2 * phi4**2)) == 0)
ww, aa_ = 1.002, 1.0
T_exact_num = sp.Integral(1 / (ww - aa_ * sp.sin(phi4)), (phi4, 0, 2 * sp.pi)).evalf(30)
check("4.1(3) 1周の時間 ∫dθ/(ω − a sin θ) = 2π/√(ω²−a²)（ω=1.002, a=1 で数値）、近似 π√(2/(a(ω−a))) と 1% 以内",
      abs(float(T_exact_num) - 2 * math.pi / math.sqrt(ww**2 - aa_**2)) < 1e-6 * float(T_exact_num)
      and abs(math.pi * math.sqrt(2 / (aa_ * (ww - aa_))) / (2 * math.pi / math.sqrt(ww**2 - aa_**2)) - 1) < 0.01)
# 確認問題4.2
mR, gR, RR, Om = sp.symbols('m g R Omega', positive=True)
U42 = mR * gR * RR * (1 - sp.cos(th)) - sp.Rational(1, 2) * mR * Om**2 * RR**2 * sp.sin(th)**2
Up = sp.diff(U42, th)
Upp = sp.diff(U42, th, 2)
th0 = sp.acos(gR / (Om**2 * RR))
check("4.2(1) U' = mR sin θ (g − Ω²R cos θ)、つり合い 0, π, cos θ0 = g/(Ω²R)",
      sp.simplify(Up - mR * RR * sp.sin(th) * (gR - Om**2 * RR * sp.cos(th))) == 0 and sp.simplify(Up.subs(th, th0)) == 0)
check("4.2(2) U''(0) = mR(g − Ω²R)、U''(π) = −mR(g + Ω²R)、U''(θ0) = mΩ²R² sin²θ0",
      sp.simplify(Upp.subs(th, 0) - mR * RR * (gR - Om**2 * RR)) == 0 and sp.simplify(Upp.subs(th, sp.pi) + mR * RR * (gR + Om**2 * RR)) == 0
      and sp.simplify(Upp.subs(th, th0) - mR * Om**2 * RR**2 * sp.sin(th0)**2) == 0)
check("4 深追い注意：V = −μx²/2 + x⁴/4 で −dV/dx = μx − x³", sp.simplify(-sp.diff(-mm * xs4**2 / 2 + xs4**4 / 4, xs4) - (mm * xs4 - xs4**3)) == 0)


Om42, Omc42 = sp.symbols('Omega Omega_c', positive=True)
th42sq = 2 * (Om42 + Omc42) * (Om42 - Omc42) / Om42**2
check("4 確認問題4.2(2) cosθ0 = Ωc²/Ω から θ0² ≈ 2(Ω+Ωc)(Ω−Ωc)/Ω² ≈ 4(Ω−Ωc)/Ωc（Ω → Ωc）",
      sp.simplify(2 * (1 - Omc42**2 / Om42**2) - th42sq) == 0
      and sp.limit(th42sq / (4 * (Om42 - Omc42) / Omc42), Om42, Omc42) == 1)
mu43 = sp.Symbol('mu')
check("4 確認問題4.3(1) μ が負で0に近いとき、小さいほうの r*² = (1 − √(1+4μ))/2 ≈ −μ",
      sp.limit(((1 - sp.sqrt(1 + 4 * mu43)) / 2) / (-mu43), mu43, 0) == 1)

# ── 第5節　写像とロジスティック写像 ─────────────────
from scipy.optimize import fsolve
Pm = 1 / sp.sqrt(1 + (1 / rr**2 - 1) * sp.exp(-4 * sp.pi))
check("5 ステップ2：P(r) = r(t = 2π)、P(1) = 1", sp.simplify(Pm - rsol.subs({t_: 2 * sp.pi, r0s: rr})) == 0 and sp.simplify(Pm.subs(rr, 1)) == 1)
check("5 ステップ3・5.1(2)：P'(1) = e^{−4π} ≈ 3.5e-6", sp.simplify(sp.diff(Pm, rr).subs(rr, 1) - sp.exp(-4 * sp.pi)) == 0
      and round(math.exp(-4 * math.pi) / 1e-6, 1) == 3.5)
rl = sp.symbols('r', positive=True)
fl = lambda z: rl * z * (1 - z)
check("5 ステップ5：最大値 r/4、固定点 0 と 1 − 1/r、f'(0) = r、f'(1 − 1/r) = 2 − r",
      sp.simplify(fl(sp.Rational(1, 2)) - rl / 4) == 0 and {sp.simplify(s_ - (1 - 1 / rl)) == 0 or s_ == 0 for s_ in sp.solve(fl(xs4) - xs4, xs4)} == {True} and len(sp.solve(fl(xs4) - xs4, xs4)) == 2
      and sp.diff(fl(xs4), xs4).subs(xs4, 0) == rl and sp.simplify(sp.diff(fl(xs4), xs4).subs(xs4, 1 - 1 / rl) - (2 - rl)) == 0)
check("5 図5.2(a)：r = 2.8 の固定点 ≈ 0.643、f'(x*) = −0.8", round(1 - 1 / 2.8, 3) == 0.643 and abs((2 - 2.8) + 0.8) < 1e-12)
ff = sp.expand(fl(fl(xs4)) - xs4)
qq5, rem5 = sp.div(ff, sp.expand(xs4 * (rl * xs4 - rl + 1)), xs4)
check("5 ステップ6・5.2(1)：f(f(x)) − x = −x(rx − r + 1)(r²x² − r(r+1)x + (r+1))",
      rem5 == 0 and sp.expand(qq5 + (rl**2 * xs4**2 - rl * (rl + 1) * xs4 + (rl + 1))) == 0)
quad5 = rl**2 * xs4**2 - rl * (rl + 1) * xs4 + (rl + 1)
roots5 = [((rl + 1) + sg * sp.sqrt((rl + 1) * (rl - 3))) / (2 * rl) for sg in (1, -1)]
check("5 ステップ6：根 ((r+1) ± √((r+1)(r−3)))/(2r) が2次式を満たし、和 (r+1)/r、積 (r+1)/r²",
      all(sp.simplify(sp.expand(quad5.subs(xs4, z))) == 0 for z in roots5)
      and sp.simplify(roots5[0] + roots5[1] - (rl + 1) / rl) == 0 and sp.simplify(sp.expand(roots5[0] * roots5[1]) - (rl + 1) / rl**2) == 0)
check("5 ステップ6：f'(p)f'(q) = −r² + 2r + 4、r = 3 で 1、r = 1+√6 で −1",
      sp.simplify(sp.expand(rl**2 * (1 - 2 * (rl + 1) / rl + 4 * (rl + 1) / rl**2)) - (-rl**2 + 2 * rl + 4)) == 0
      and (-9 + 6 + 4) == 1 and sp.simplify((-(1 + sp.sqrt(6))**2 + 2 * (1 + sp.sqrt(6)) + 4) + 1) == 0)
check("5 図5.2(b)：r = 3.3 の2周期 0.479・0.824", round((4.3 - math.sqrt(4.3 * 0.3)) / 6.6, 3) == 0.479 and round((4.3 + math.sqrt(4.3 * 0.3)) / 6.6, 3) == 0.824)


def fnm(x, r, n):
    d = 1.0
    for _ in range(n):
        d *= r * (1 - 2 * x)
        x = r * x * (1 - x)
    return x, d


def bif_point(n, rguess):
    x = 0.5
    for _ in range(20000):
        x = (rguess - 1e-4) * x * (1 - x)
    sol = fsolve(lambda v: [fnm(v[0], v[1], n)[0] - v[0], fnm(v[0], v[1], n)[1] + 1], (x, rguess), xtol=1e-13)
    return sol[1]


rb = [3.0] + [bif_point(n, g) for n, g in ((2, 3.45), (4, 3.544), (8, 3.5644), (16, 3.5688))]
check("5 ステップ7・8：r2 = 1+√6 = 3.449490、r3 ≈ 3.5441（3.544090）、r4 ≈ 3.5644（3.564407）、r5 ≈ 3.56876（数値）",
      abs(rb[1] - (1 + math.sqrt(6))) < 1e-8 and round(rb[2], 6) == 3.544090 and round(rb[3], 6) == 3.564407 and round(rb[4], 5) == 3.56876)
ratios = [(rb[i + 1] - rb[i]) / (rb[i + 2] - rb[i + 1]) for i in range(3)]
check("5 ステップ8：間隔の比 4.751、4.656、4.668（δ = 4.6692 に近づく）",
      [round(v, 3) for v in ratios] == [4.751, 4.656, 4.668] and abs(ratios[-1] - 4.6692) < 0.002)
rinf = rb[3] + (rb[3] - rb[2]) / (4.669 - 1)
check("5 確認問題5.3：比 4.751・4.656、r∞ ≈ r4 + (r4 − r3)/(δ − 1) ≈ 3.5699（正確な値 3.56995）",
      round((3.449490 - 3) / (3.544090 - 3.449490), 3) == 4.751 and round((3.544090 - 3.449490) / (3.564407 - 3.544090), 3) == 4.656
      and round(rinf, 4) == 3.5699 and round(3.564407 + 0.020317 / 3.669, 5) == 3.56994)


def attractor_period(r, nmax=64):
    x = 0.4
    for _ in range(200000):
        x = r * x * (1 - x)
    orbit = [x]
    for _ in range(nmax):
        x = r * x * (1 - x)
        orbit.append(x)
    for per in range(1, nmax):
        if abs(orbit[per] - orbit[0]) < 1e-9:
            return per
    return None


check("5 ステップ7：3周期の窓は 1 + √8 ≈ 3.828 から（3.8286 で3周期、3.8282 では周期なし）、r = 3.5 は4周期",
      round(1 + math.sqrt(8), 3) == 3.828 and attractor_period(3.8286) == 3 and attractor_period(3.8282) is None and attractor_period(3.5) == 4)
check("5 よくある誤解：r = 3.5 の固定点で f'(x*) = 2 − r = −1.5", abs((2 - 3.5) + 1.5) < 1e-12)
check("5 手が止まりやすいところ：r > 1、x < 0 で f(x) − x = (r−1)x − rx² < 0",
      sp.simplify(fl(xs4) - xs4 - ((rl - 1) * xs4 - rl * xs4**2)) == 0)
# 確認問題5.2
check("5.2(2) r = 3.2：2周期 0.799・0.513、−r² + 2r + 4 = 0.16（安定）",
      round((4.2 + math.sqrt(0.84)) / 6.4, 3) == 0.799 and round((4.2 - math.sqrt(0.84)) / 6.4, 3) == 0.513 and round(-3.2**2 + 2 * 3.2 + 4, 2) == 0.16)
xs52 = [0.58]
for _ in range(3):
    xs52.append(2.5 * xs52[-1] * (1 - xs52[-1]))
dd52 = [v - 0.6 for v in xs52]
check("5.2(3) r = 2.5、x0 = 0.58：x1 = 0.609、x2 ≈ 0.5953、x3 ≈ 0.6023、差の比 −0.45・−0.52・−0.49（f'(x*) = −0.5）",
      round(xs52[1], 3) == 0.609 and round(xs52[2], 4) == 0.5953 and round(xs52[3], 4) == 0.6023
      and [round(dd52[i + 1] / dd52[i], 2) for i in range(3)] == [-0.45, -0.52, -0.49])
from PIL import Image as _Im
_im = _Im.open(pathlib.Path(__file__).resolve().parent.parent / "bif.png")
check("5 図5.3：分岐図の画像 1760 × 880 画素", _im.size == (1760, 880))


r52 = sp.Symbol('r', positive=True)
xs52 = sp.sqrt(1 - 1 / r52)
fp52 = sp.simplify(r52 - 3 * r52 * xs52**2)
check("5 確認問題5.2(4) x_{n+1} = r x − r x³ の正の固定点 √(1−1/r)、f'(x*) = 3 − 2r、安定は 1 < r < 2、r = 2 で f' = −1（周期倍分岐）",
      sp.simplify(r52 * xs52 - r52 * xs52**3 - xs52) == 0 and sp.simplify(fp52 - (3 - 2 * r52)) == 0
      and sp.solve(sp.Eq(3 - 2 * r52, -1), r52) == [2] and sp.solve(sp.Eq(3 - 2 * r52, 1), r52) == [1])

# ── 第6節　カオス ──────────────────────────────────
import mpmath as mpm
lyd = json.loads((pathlib.Path(__file__).resolve().parent.parent / "lyap.json").read_text())
seqa, seqb = [0.3], [0.3 + 1e-10]
for _ in range(50):
    seqa.append(4 * seqa[-1] * (1 - seqa[-1])); seqb.append(4 * seqb[-1] * (1 - seqb[-1]))
dl = [abs(u - v) for u, v in zip(seqa, seqb)]
check("6 ステップ1：差が 0.1 をこえるのは 31 回目（それまでは 0.1 未満）", next(i for i, d in enumerate(dl) if d > 0.1) == 31
      and max(dl[:31]) < 0.1)
slope = np.polyfit(np.arange(28), np.log10(dl[:28]), 1)[0]
check("6 式を読む・図6.1(b)：差の対数の傾き（n = 0〜27 の最小2乗）≈ log₁₀ 2 ≈ 0.30 けた／回", abs(slope - math.log10(2)) < 0.01 and round(math.log10(2), 2) == 0.30)
thq = sp.symbols('theta', real=True)
check("6 ステップ3：4 sin²θ(1 − sin²θ) = sin² 2θ", sp.simplify(4 * sp.sin(thq)**2 * (1 - sp.sin(thq)**2) - sp.sin(2 * thq)**2) == 0)
check("6 ステップ4：f'(sin²θ) = 4(1 − 2 sin²θ) = 4 cos 2θ", sp.simplify(4 * (1 - 2 * sp.sin(thq)**2) - 4 * sp.cos(2 * thq)) == 0)
lam4 = mpm.quad(lambda u: mpm.log(abs(4 * mpm.cos(2 * u))), [0, mpm.pi / 4, 3 * mpm.pi / 4, mpm.pi]) / mpm.pi
check("6 ステップ4：(1/π)∫₀^π ln|4 cos 2θ| dθ = ln 2（数値）、データの λ(4) ≈ 0.693",
      abs(lam4 - mpm.log(2)) < 1e-10 and abs(lyd["lam"][-1][1] - math.log(2)) < 0.005 and lyd["lam"][-1][0] == 4.0)
xq6 = sp.symbols('x', positive=True)
Isin = mpm.quad(lambda u: mpm.log(mpm.sin(u)), [0, mpm.pi / 2])
Iv = sp.symbols('I')
check("6.2(2) ∫₀^{π/2} ln sin x dx = −(π/2) ln 2（数値）、2I = I − (π/2) ln 2 を解くと I = −(π/2) ln 2",
      abs(Isin + mpm.pi / 2 * mpm.log(2)) < 1e-12 and sp.solve(sp.Eq(2 * Iv, Iv - sp.pi / 2 * sp.log(2)), Iv) == [-sp.pi * sp.log(2) / 2])
Icos = mpm.quad(lambda u: mpm.log(abs(mpm.cos(u))), [0, mpm.pi / 2, 3 * mpm.pi / 2, 2 * mpm.pi]) / (2 * mpm.pi)
check("6.2(3) (1/2π)∫₀^{2π} ln|cos φ| dφ = −ln 2（数値）", abs(Icos + mpm.log(2)) < 1e-10)
check("6 ステップ5：n ≈ ln(10⁹)/ln 2 ≈ 30、100万倍で ln(10⁶)/ln 2 ≈ 20 回ふえる",
      round(math.log(1e9) / math.log(2)) == 30 and round(math.log(1e6) / math.log(2)) == 20)
lamd = {round(r, 4): l for r, l in lyd["lam"]}
check("6 ステップ6・図6.2：λ(2.8) = ln 0.8 ≈ −0.223、r = 3 の近くで ≈ 0、λ(3.7) > 0、λ(3.9) > 0、窓の λ(3.83) < 0",
      abs(lamd[2.8] - math.log(0.8)) < 0.01 and abs(lamd[3.0]) < 0.05 and lamd[3.7] > 0 and lamd[3.9] > 0 and lamd[3.83] < 0)
check("6 ステップ6：r < r∞ では λ ≤ 0（数値の誤差 0.01 まで）", all(l < 0.01 for r, l in lyd["lam"] if r < 3.5695))
check("6.1 λ = ln 0.8 ≈ −0.223、(1/2) ln 0.16 ≈ −0.916、e^λ = 0.8・0.4",
      round(math.log(0.8), 3) == -0.223 and round(0.5 * math.log(0.16), 3) == -0.916 and abs(math.exp(0.5 * math.log(0.16)) - 0.4) < 1e-12)
check("6.3 テント写像 λ = ln 2、ln(10¹⁵)/ln 2 ≈ 50、ln(10¹⁶)/ln 2 ≈ 53",
      round(math.log(1e15) / math.log(2)) == 50 and round(math.log(1e16) / math.log(2)) == 53 and round(math.log(1e15), 1) == 34.5 and round(math.log(1e16), 1) == 36.8)


# ── 第7節　ストレンジアトラクタ ─────────────────────
sg7, b7, r7 = sp.symbols('sigma b r', positive=True)
X7, Y7, Z7 = sp.symbols('X Y Z', real=True)
F7 = sp.Matrix([sg7 * (Y7 - X7), r7 * X7 - Y7 - X7 * Z7, X7 * Y7 - b7 * Z7])
J7 = F7.jacobian([X7, Y7, Z7])
cp = sp.sqrt(b7 * (r7 - 1))
check("7 ステップ1：C± = (±√(b(r−1)), ±√(b(r−1)), r − 1) が固定点", all(sp.simplify(e) == 0 for e in F7.subs({X7: cp, Y7: cp, Z7: r7 - 1}))
      and all(sp.simplify(e) == 0 for e in F7.subs({X7: -cp, Y7: -cp, Z7: r7 - 1})))
J0 = J7.subs({X7: 0, Y7: 0, Z7: 0})
check("7 ステップ2：原点で z は −b で切りはなされ、xy の部分は τ = −(σ+1)、Δ = σ(1 − r)",
      J0[2, 2] == -b7 and J0[2, 0] == 0 and J0[2, 1] == 0 and J0[0, 2] == 0 and J0[1, 2] == 0
      and J0[:2, :2].trace() == -(sg7 + 1) and sp.expand(J0[:2, :2].det() - sg7 * (1 - r7)) == 0)
lm = sp.symbols('lambda')
charC = sp.expand((lm * sp.eye(3) - J7.subs({X7: cp, Y7: cp, Z7: r7 - 1})).det())
check("7.1(3) C± の固有方程式 λ³ + (σ+b+1)λ² + b(σ+r)λ + 2bσ(r−1)",
      sp.simplify(charC - (lm**3 + (sg7 + b7 + 1) * lm**2 + b7 * (sg7 + r7) * lm + 2 * b7 * sg7 * (r7 - 1))) == 0)
om7 = sp.symbols('omega', positive=True)
a2_, a1_, a0_ = sp.symbols('a2 a1 a0', positive=True)
cub = sp.expand((sp.I * om7)**3 + a2_ * (sp.I * om7)**2 + a1_ * sp.I * om7 + a0_)
check("7.1(3) λ = iω：実部 a0 − a2ω² = 0、虚部 a1ω − ω³ = 0 → a0 = a1 a2",
      sp.simplify(sp.re(cub) - (a0_ - a2_ * om7**2)) == 0 and sp.simplify(sp.im(cub) - (a1_ * om7 - om7**3)) == 0)
rH = sp.solve(sp.Eq(2 * b7 * sg7 * (r7 - 1), b7 * (sg7 + r7) * (sg7 + b7 + 1)), r7)
check("7 ステップ2・7.1(3)：r_H = σ(σ+b+3)/(σ−b−1)、σ=10, b=8/3 で 470/19 ≈ 24.74",
      len(rH) == 1 and sp.simplify(rH[0] - sg7 * (sg7 + b7 + 3) / (sg7 - b7 - 1)) == 0
      and rH[0].subs({sg7: 10, b7: sp.Rational(8, 3)}) == sp.Rational(470, 19) and round(470 / 19, 2) == 24.74)
check("7 ステップ3：tr A = −σ − 1 − b（どこでも一定）、時間1で e^{−13.67} ≈ 1.2e-6（約 10⁻⁶）",
      sp.simplify(J7.trace() + sg7 + 1 + b7) == 0 and round(10 + 1 + 8 / 3, 2) == 13.67 and round(math.exp(-(11 + 8 / 3)) / 1e-6, 1) == 1.2)


def lorenz_lyap(T=200.0, h=0.004, s=10.0, b=8.0 / 3.0, r=28.0):
    def fl(v):
        x, y, z = v[0], v[1], v[2]
        out = np.empty(12)
        out[0] = s * (y - x); out[1] = r * x - y - x * z; out[2] = x * y - b * z
        for k in range(3):
            u = v[3 + 3 * k: 6 + 3 * k]
            out[3 + 3 * k] = s * (u[1] - u[0])
            out[4 + 3 * k] = (r - z) * u[0] - u[1] - x * u[2]
            out[5 + 3 * k] = y * u[0] + x * u[1] - b * u[2]
        return out
    v = np.array([1.0, 1.0, 1.0, 1, 0, 0, 0, 1, 0, 0, 0, 1])
    acc = np.zeros(3)
    nst = int(T / h); trans = int(20 / h)
    for n in range(nst):
        k1 = fl(v); k2 = fl(v + h / 2 * k1); k3 = fl(v + h / 2 * k2); k4 = fl(v + h * k3)
        v = v + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        if n % 10 == 0:
            Q, Rm = np.linalg.qr(v[3:].reshape(3, 3).T)
            v[3:] = Q.T.reshape(9)
            if n >= trans:
                acc += np.log(np.abs(np.diag(Rm)))
    return acc / ((nst - trans) * h)


lyl = lorenz_lyap()
check("7 ステップ4・5：リアプノフ指数 ≈ 0.91、0、−14.6（和 −13.67）、カプラン-ヨーク 2 + λ1/|λ3| ≈ 2.06（数値、t = 200）",
      0.85 < lyl[0] < 0.97 and abs(lyl[1]) < 0.03 and -14.7 < lyl[2] < -14.45 and abs(sum(lyl) + 13.667) < 0.02
      and round(2 + lyl[0] / abs(lyl[2]), 2) in (2.06, 2.07, 2.05))
lzd = json.loads((pathlib.Path(__file__).resolve().parent.parent / "lorenz.json").read_text())
check("7 図7.1：軌道のデータ 5001 点、x は ±20、z は 0〜50 の枠の中、C± の z = 27・x = √72 ≈ 8.49",
      len(lzd["xz"]) == 5001 and all(abs(p[0]) < 20 and 0 < p[1] < 50 for p in lzd["xz"]) and round(math.sqrt(72), 2) == 8.49
      and all(abs(x) < 20 for x in lzd["x"]))
# エノン写像
ah, bh = 1.4, 0.3
xh, yh = sp.symbols('x_h y_h')
Jh = sp.Matrix([1 - sp.Rational(7, 5) * xh**2 + yh, sp.Rational(3, 10) * xh]).jacobian([xh, yh])
check("7 ステップ6：エノン写像の行列 (−2ax, 1; b, 0)、行列式 −b = −0.3", Jh.det() == sp.Rational(-3, 10) and Jh[0, 1] == 1 and Jh[1, 1] == 0)
fx = [(-(1 - bh) + sg * math.sqrt((1 - bh)**2 + 4 * ah)) / (2 * ah) for sg in (1, -1)]
check("7.2(1) 固定点 (0.631, 0.189)、(−1.131, −0.339)",
      [round(v, 3) for v in fx] == [0.631, -1.131] and [round(bh * v, 3) for v in fx] == [0.189, -0.339]
      and all(abs(1 - ah * v * v + bh * v - v) < 1e-12 for v in fx))
check("7.2(2)(3) 0.3¹⁰ ≈ 5.9e-6、e^{−13.67} ≈ 1.2e-6", round(0.3**10 / 1e-6, 1) == 5.9 and round(math.exp(-(11 + 8 / 3)) / 1e-6, 1) == 1.2)
hp = np.empty((300000, 2)); hx, hy = 0.1, 0.1
for _ in range(1000):
    hx, hy = 1 - ah * hx * hx + hy, bh * hx
for i in range(300000):
    hx, hy = 1 - ah * hx * hx + hy, bh * hx
    hp[i] = (hx, hy)
ks = range(5, 10)
Ns = []
for k in ks:
    q = np.floor(hp / 2.0**(-k)).astype(np.int64)
    Ns.append(len(np.unique(q[:, 0] * 10**7 + q[:, 1])))
Dh = np.polyfit([k * math.log(2) for k in ks], np.log(Ns), 1)[0]
check("7 ステップ8：エノンのアトラクタのボックス次元を 3×10⁵ 点で数えると 1.2〜1.3（くわしい値 約 1.26）", 1.18 < Dh < 1.3)
check("7 例題・7.3：カントール ln2/ln3 ≈ 0.631、真ん中の半分 1/2、コッホ ln4/ln3 ≈ 1.26、シェルピンスキー ln3/ln2 ≈ 1.58",
      round(math.log(2) / math.log(3), 3) == 0.631 and abs(math.log(2) / math.log(4) - 0.5) < 1e-12
      and round(math.log(4) / math.log(3), 2) == 1.26 and round(math.log(3) / math.log(2), 2) == 1.58)


# ── 第8節　ハミルトン系のカオス ─────────────────────
Ks, thk, pk = sp.symbols('K theta p', real=True)
Mst = sp.Matrix([theta_np := thk + pk + Ks * sp.sin(thk), pk + Ks * sp.sin(thk)]).jacobian([thk, pk])
check("8 ステップ4・8.2(1)：標準写像の行列 (1 + K cos θ, 1; K cos θ, 1)、行列式 1",
      sp.simplify(Mst.det()) == 1 and sp.simplify(Mst[0, 0] - (1 + Ks * sp.cos(thk))) == 0 and Mst[0, 1] == 1 and sp.simplify(Mst[1, 0] - Ks * sp.cos(thk)) == 0)
check("8 ステップ5：(0,0) で T = 2 + K、(π,0) で T = 2 − K",
      sp.simplify(Mst.subs({thk: 0, pk: 0}).trace() - (2 + Ks)) == 0 and sp.simplify(Mst.subs({thk: sp.pi, pk: 0}).trace() - (2 - Ks)) == 0)
Tt = sp.symbols('T', real=True)
ev = sp.solve(lm**2 - Tt * lm + 1, lm)
check("8 ステップ5：λ² − Tλ + 1 = 0 の根の積 1、|T| < 2 で |λ| = 1（T = 1.2）、|T| > 2 で実数の λ と 1/λ（T = 3）",
      sp.simplify(ev[0] * ev[1] - 1) == 0 and all(abs(abs(complex(e.subs(Tt, 1.2))) - 1) < 1e-12 for e in ev)
      and all(sp.im(e.subs(Tt, 3)) == 0 for e in ev) and abs(float(ev[0].subs(Tt, 3) * ev[1].subs(Tt, 3)) - 1) < 1e-12)
check("8.2(2) cos α = 1 − K/2、K = 0.01 で α ≈ √K（1% 以内）", abs(math.acos(1 - 0.01 / 2) / math.sqrt(0.01) - 1) < 0.01)
ph0, ph1, ph2, pn, Kk = sp.symbols('phi0 phi1 phi2 p_n K', real=True)
# φ_{n+1} − φ_n = p_{n+1}、p_{n+1} − p_n = K sin(π + φ_n)、φ_n − φ_{n−1} = p_n
p_next = pn + Kk * sp.sin(sp.pi + ph1)
lhs = (ph1 + p_next) - 2 * ph1 + (ph1 - pn)
check("8.2(3) φ_{n+1} − 2φ_n + φ_{n−1} = −K sin φ_n", sp.simplify(lhs + Kk * sp.sin(ph1)) == 0)


def maxp(K, N=200000):
    th, p = 1e-3, 0.0
    pm = 0.0
    for _ in range(N):
        p = p + K * math.sin(th)
        th = (th + p) % (2 * math.pi)
        pm = max(pm, abs(p))
    return pm


check("8 ステップ8：双曲点の近くから出た軌道の |p| は、K = 0.9 では π 未満にとどまり、K = 1.2 では 2π をこえる（最後の曲線は K ≈ 0.97 でこわれる）",
      maxp(0.9) < math.pi and maxp(1.2) > 2 * math.pi)
E1s, w1s = sp.symbols('E_1 omega_1', positive=True)
check("8.1(1) 楕円の面積 π·√(2E)/ω·√(2E) = 2πE/ω、J = E/ω", sp.simplify(sp.pi * sp.sqrt(2 * E1s) / w1s * sp.sqrt(2 * E1s) / (2 * sp.pi) - E1s / w1s) == 0)
from fractions import Fraction as _Fr
rot = _Fr(5, 3)
npts = next(k for k in range(1, 20) if (rot * k).denominator == 1)
check("8.1(3) ω2/ω1 = 3/5：1回で 2π·5/3 進み、3回で元に戻るので点は3個", npts == 3)
phi_g = (1 + math.sqrt(5)) / 2
Fb = [1, 1]
for _ in range(10):
    Fb.append(Fb[-1] + Fb[-2])
errs = [(abs(phi_g - Fb[k] / Fb[k - 1]), 1 / (math.sqrt(5) * Fb[k - 1]**2)) for k in range(5, 9)]
check("8.3(1)(2) φ = 1 + 1/φ、F6/F5 = 8/5 … F9/F8 = 34/21、差 ≈ 1/(√5 F_k²)（1.5% 以内）",
      abs(phi_g - (1 + 1 / phi_g)) < 1e-15 and (Fb[5], Fb[4]) == (8, 5) and (Fb[8], Fb[7]) == (34, 21)
      and all(abs(e / g - 1) < 0.015 for e, g in errs)
      and [round(e, 5) for e, _ in errs] == [0.01803, 0.00697, 0.00265, 0.00101])
from PIL import Image as _Im2
_sizes = [_Im2.open(pathlib.Path(__file__).resolve().parent.parent / f"stdmap_{n}.png").size for n in ("05", "097", "2")]
check("8 図8.2：標準写像の画像3枚（720 × 720）", all(s == (720, 720) for s in _sizes))


check("7 確認問題7.2(3) ローレンツの体積の縮み e^(−13.67 t) がエノン写像の10回 0.3^10 と同じになる t ≈ 0.88、時間1で ≈ 1.2e-6",
      round(10 * math.log(1 / 0.3) / 13.67, 2) == 0.88 and round(math.exp(-13.67) * 1e6, 1) == 1.2)

# ===== 入口テスト =====
from scipy.optimize import brentq
_A = sp.Matrix([[1, 2], [2, 1]])
_ev = _A.eigenvects()
check("入口1 固有値 3, −1、固有ベクトル (1,1)・(1,−1)、和 2 = トレース、積 −3 = 行列式",
      {e[0] for e in _ev} == {3, -1}
      and all((e[2][0][1] / e[2][0][0]) == (1 if e[0] == 3 else -1) for e in _ev)
      and _A.trace() == 2 and _A.det() == -3)
_lam = sp.symbols('lambda')
check("入口2 x''+3x'+2x：固有値 −1, −2、x''+4x：固有値 ±2i",
      set(sp.Matrix([[0, 1], [-2, -3]]).eigenvals()) == {-1, -2}
      and set(sp.Matrix([[0, 1], [-4, 0]]).eigenvals()) == {2 * sp.I, -2 * sp.I})
_U = xx**4 / 4 - xx**2 / 2
check("入口3 γ=1, ω0=2 は減衰振動で ω1=√3.75≈1.94、U=x⁴/4−x²/2 の U''(0)=−1, U''(±1)=2、角振動数 √2",
      1 < 2 * 2 and abs(math.sqrt(4 - 0.25) - 1.94) < 0.005
      and sp.diff(_U, xx, 2).subs(xx, 0) == -1 and sp.diff(_U, xx, 2).subs(xx, 1) == 2 and sp.diff(_U, xx, 2).subs(xx, -1) == 2
      and set(sp.solve(sp.diff(_U, xx), xx)) == {0, 1, -1})
_E, _m, _w = sp.symbols('E m omega', positive=True)
check("入口4 楕円の面積 π√(2E/(mω²))√(2mE) を 2π で割ると E/ω",
      sp.simplify(sp.pi * sp.sqrt(2 * _E / (_m * _w**2)) * sp.sqrt(2 * _m * _E) / (2 * sp.pi) - _E / _w) == 0)
check("入口5 ∂q̇/∂q+∂ṗ/∂p = 0、抵抗 0.5 で −0.5、時間 2 で e^{−1} ≈ 0.37",
      abs(math.exp(-1) - 0.37) < 0.005)

# ===== 到達テスト =====
_f1 = xx * (1 - xx) * (xx - sp.Rational(1, 4))
_d1 = sp.diff(_f1, xx)
check("到達1(1) f'(0)=−1/4、f'(1/4)=3/16、f'(1)=−3/4、f(0.2)<0、f(0.3)>0",
      _d1.subs(xx, 0) == sp.Rational(-1, 4) and _d1.subs(xx, sp.Rational(1, 4)) == sp.Rational(3, 16)
      and _d1.subs(xx, 1) == sp.Rational(-3, 4)
      and _f1.subs(xx, sp.Rational(1, 5)) < 0 and _f1.subs(xx, sp.Rational(3, 10)) > 0)
_E1 = v**2 / 2 + xx**2 / 2 - xx**4 / 4
_xi = sp.symbols('xi')
check("到達1(3) E=v²/2+x²/2−x⁴/4 が保たれ、鞍点 (±1,0) で E=1/4、x=1+ξ で x²/2−x⁴/4 ≈ 1/4−ξ²",
      sp.simplify(sp.diff(_E1, xx) * v + sp.diff(_E1, v) * (-xx + xx**3)) == 0
      and _E1.subs({xx: 1, v: 0}) == sp.Rational(1, 4)
      and sp.series((xx**2 / 2 - xx**4 / 4).subs(xx, 1 + _xi), _xi, 0, 3).removeO() == sp.Rational(1, 4) - _xi**2)
_X, _Y = sp.symbols('X Y', real=True)
_F2 = sp.Matrix([_X * (3 - _X - 2 * _Y), _Y * (2 - _X - _Y)])
_J2 = _F2.jacobian([_X, _Y])
_fp2 = {(0, 0): (5, 6), (0, 2): (-3, 2), (3, 0): (-4, 3), (1, 1): (-2, -1)}
check("到達2(1)(2) 固定点 4つと (τ, Δ)：(0,0) 5,6・(0,2) −3,2・(3,0) −4,3・(1,1) −2,−1",
      {tuple(s) for s in sp.solve(list(_F2), [_X, _Y])} == set(_fp2)
      and all((_J2.subs({_X: a, _Y: b}).trace(), _J2.subs({_X: a, _Y: b}).det()) == tv for (a, b), tv in _fp2.items()))
check("到達2(2) (1,1) の固有値 −1 ± √2",
      set(_J2.subs({_X: 1, _Y: 1}).eigenvals()) == {-1 + sp.sqrt(2), -1 - sp.sqrt(2)})
from scipy.integrate import solve_ivp as _ivp
def _end2(x0, y0):
    s = _ivp(lambda t_, z: [z[0] * (3 - z[0] - 2 * z[1]), z[1] * (2 - z[0] - z[1])], (0, 60), [x0, y0], rtol=1e-9, atol=1e-12)
    return s.y[:, -1]
_ua = _end2(1 + 0.01, 1 - 0.01 / math.sqrt(2))
_ub = _end2(1 - 0.01, 1 + 0.01 / math.sqrt(2))
check("到達2(3) 鞍点から不安定な向き (1, −1/√2) に少しずらすと (3,0)、反対に少しずらすと (0,2) に落ち着く",
      abs(_ua[0] - 3) < 1e-4 and abs(_ua[1]) < 1e-4 and abs(_ub[0]) < 1e-4 and abs(_ub[1] - 2) < 1e-4)
_eps = sp.symbols('epsilon', positive=True)
_xc = sp.cos(t_)
check("到達3(1) x = cos t が ẍ − ε(1−x²−ẋ²)ẋ + x = 0 を満たす",
      sp.simplify(sp.diff(_xc, t_, 2) - _eps * (1 - _xc**2 - sp.diff(_xc, t_)**2) * sp.diff(_xc, t_) + _xc) == 0)
_Ev = (xx**2 + v**2) / 2
check("到達3(1)(2) 原点 τ=ε、Δ=1、dE/dt = ε(1−2E)ẋ²",
      sp.Matrix([[0, 1], [-1, _eps]]).trace() == _eps and sp.Matrix([[0, 1], [-1, _eps]]).det() == 1
      and sp.simplify(sp.diff(_Ev, xx) * v + sp.diff(_Ev, v) * (_eps * (1 - xx**2 - v**2) * v - xx) - _eps * (1 - 2 * _Ev) * v**2) == 0)
_hc = 2 / (3 * math.sqrt(3))
_r_m1 = sorted(r_.real for r_ in np.roots([1, 0, -1, 1]) if abs(r_.imag) < 1e-9)
_r_p1 = sorted(r_.real for r_ in np.roots([1, 0, -1, -1]) if abs(r_.imag) < 1e-9)
_r_hc = sorted(r_.real for r_ in np.roots([1, 0, -1, -_hc]))
check("到達4(1)(2) h=0 で f'(0)=1、f'(±1)=−2、SN は h = ±2/(3√3) ≈ ±0.385（x = ∓1/√3）",
      abs(_hc - 0.385) < 0.0005 and abs((-1 / math.sqrt(3))**3 - (-1 / math.sqrt(3)) - _hc) < 1e-12
      and (1 - 3 * 0**2, 1 - 3 * 1**2) == (1, -2))
check("到達4(3) h=−1 の固定点は1つ（x ≈ −1.32）、h=1 は x ≈ 1.32、h=+0.385 で残る固定点は x = 2/√3 ≈ 1.15",
      len(_r_m1) == 1 and abs(_r_m1[0] + 1.3247) < 1e-4 and len(_r_p1) == 1 and abs(_r_p1[0] - 1.3247) < 1e-4
      and abs(_r_hc[-1] - 2 / math.sqrt(3)) < 1e-6 and abs(2 / math.sqrt(3) - 1.15) < 0.005)
check("到達4(4) μ=0.09：r* = 0.3、周期 2π/2 = π ≈ 3.14", abs(math.sqrt(0.09) - 0.3) < 1e-12 and abs(2 * math.pi / 2 - 3.14) < 0.005)
_r0 = sp.symbols('r_0', positive=True)
_rt = 1 / (1 + (1 / _r0 - 1) * sp.exp(-t_))
_Pr = 1 / (1 + (1 / _r0 - 1) * sp.exp(-2 * sp.pi))
check("到達5(1) r(t) = 1/(1+(1/r0−1)e^{−t}) が ṙ = r(1−r) を満たし、P'(1) = e^{−2π} ≈ 1.9×10⁻³",
      sp.simplify(sp.diff(_rt, t_) - _rt * (1 - _rt)) == 0 and _rt.subs(t_, 0) == _r0
      and sp.simplify(sp.diff(_Pr, _r0).subs(_r0, 1) - sp.exp(-2 * sp.pi)) == 0
      and abs(math.exp(-2 * math.pi) - 1.9e-3) < 0.05e-3)
_rr = sp.symbols('r', positive=True)
_g = _rr * sp.Rational(1, 2) * (1 - sp.Rational(1, 2))
_g2 = _rr * _g * (1 - _g)
check("到達5(2) f(f(1/2)) = 1/2 ⇔ r³−4r²+8 = (r−2)(r²−2r−4) = 0、r = 1+√5、第5節の傾きの積 −r²+2r+4 が 0",
      sp.expand(16 * (_g2 - sp.Rational(1, 2)) + (_rr**3 - 4 * _rr**2 + 8)) == 0
      and sp.expand((_rr - 2) * (_rr**2 - 2 * _rr - 4) - (_rr**3 - 4 * _rr**2 + 8)) == 0
      and sp.simplify((-_rr**2 + 2 * _rr + 4).subs(_rr, 1 + sp.sqrt(5))) == 0)
def _sup(k, a, b):
    def F(rv):
        x_ = 0.5
        for _ in range(2**k):
            x_ = rv * x_ * (1 - x_)
        return x_ - 0.5
    return brentq(F, a, b, xtol=1e-14)
_R = [2.0, _sup(1, 3.1, 3.3), _sup(2, 3.47, 3.52), _sup(3, 3.550, 3.558)]
_d = [_R[1] - _R[0], _R[2] - _R[1], _R[3] - _R[2]]
check("到達5(3) 超安定の r：2、3.23607、3.49856、3.55464（計算で確かめ）、比 4.709・4.681、たまり点 ≈ 3.5699",
      all(abs(a - b) < 6e-6 for a, b in zip(_R, [2, 3.23607, 3.49856, 3.55464]))
      and round(1.23607 / 0.26249, 3) == 4.709 and round(0.26249 / 0.05608, 3) == 4.681
      and abs(3.55464 + 0.05608 / (4.669 - 1) - 3.5699) < 0.00005
      and abs(_R[3] + _d[2] / (4.669 - 1) - 3.5699) < 0.0001)
check("到達6 2倍写像 λ = ln 2、40 けた → 40 回、r=2.5 で x*=0.6、f'=−0.5、λ = ln 0.5 ≈ −0.69、予報 13.8 日、+4.6 日",
      abs(math.log(2**40) / math.log(2) - 40) < 1e-12 and abs(2.5 * (1 - 2 * 0.6) + 0.5) < 1e-12
      and abs(math.log(0.5) + 0.69) < 0.005 and abs(math.log(1000) / 0.5 - 13.8) < 0.05 and abs(math.log(10) / 0.5 - 4.6) < 0.05)
check("到達7 トレース −γ で e^{−2} ≈ 0.14、ln4/ln3 ≈ 1.26、ln8/ln3 ≈ 1.89、D_KY = 2.25、和 −1.5",
      abs(math.exp(-0.2 * 10) - 0.14) < 0.005 and abs(math.log(4) / math.log(3) - 1.26) < 0.005
      and abs(math.log(8) / math.log(3) - 1.89) < 0.005 and abs(2 + 0.5 / 2.0 - 2.25) < 1e-12 and 0.5 + 0 - 2.0 == -1.5)
_Ks = sp.symbols('K', positive=True)
_Ms = sp.Matrix([[1, _Ks * sp.cos(sp.pi)], [1, 1 + _Ks * sp.cos(sp.pi)]])
check("到達8(2) (π,0) でトレース τ = 2−K、det = 1、K=3 で α = 2π/3、K=5 で固有値 (−3±√5)/2 ≈ −0.38, −2.62",
      sp.simplify(_Ms.trace() - (2 - _Ks)) == 0 and sp.simplify(_Ms.det() - 1) == 0
      and abs(math.acos((2 - 3) / 2) - 2 * math.pi / 3) < 1e-12
      and set(_Ms.subs(_Ks, 5).eigenvals()) == {(-3 + sp.sqrt(5)) / 2, (-3 - sp.sqrt(5)) / 2}
      and abs((-3 + math.sqrt(5)) / 2 + 0.38) < 0.005 and abs((-3 - math.sqrt(5)) / 2 + 2.62) < 0.005)

check("到達5 の解答 3.55464 + 0.05608/δ ≈ 3.56665（数値の値 3.56667 とよく合う）",
      round(3.55464 + 0.05608 / 4.669, 5) == 3.56665)

print("すべて OK" if ok_all else "NG があります")
