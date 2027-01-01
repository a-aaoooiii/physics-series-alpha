#!/usr/bin/env python3
"""問題集 第26巻・読み物 第26巻の目次案に書いた式と数値の検算。
解き方の式をなぞらず、できるだけ別の道（直接の数値積分、差分での追跡、点ごとの当てはめ、級数の足し上げ）で確かめる。
使い方: python3 plan_p26.py   （各行が OK なら合格。1つでも NG なら終了コード1）"""
import math
import sys

import numpy as np
import sympy as sp
from numpy.polynomial.legendre import leggauss, legval

ok_all = True
pi, e = math.pi, math.e


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK " if good else "NG ") + name)


def near(a, b, rel=1e-6, abs_=1e-10):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def zero(ex):
    return sp.simplify(sp.expand(ex)) == 0


GX, GW = leggauss(400)


def quad(f, a, b):
    """[a, b] のガウス求積（f は配列を受ける）。"""
    x = 0.5 * (b - a) * GX + 0.5 * (a + b)
    return 0.5 * (b - a) * float(np.sum(GW * f(x)))


def P(l, x):
    c = np.zeros(l + 1)
    c[l] = 1
    return legval(x, c)


def G(x, t, D=1.0):
    return np.exp(-np.asarray(x) ** 2 / (4 * D * t)) / np.sqrt(4 * pi * D * t)


x, y, z, r, t, th, ph, a, b, L, D, V, U, k, s = sp.symbols("x y z r t theta phi a b L D V U k s", positive=True)
X = sp.symbols("X", real=True)
n = sp.symbols("n", integer=True, positive=True)


def lap_sph(u):
    return (sp.diff(r**2 * sp.diff(u, r), r) / r**2 + sp.diff(sp.sin(th) * sp.diff(u, th), th) / (r**2 * sp.sin(th))
            + sp.diff(u, ph, 2) / (r**2 * sp.sin(th) ** 2))


def lap_pol(u):
    return sp.diff(r * sp.diff(u, r), r) / r + sp.diff(u, ph, 2) / r**2


# ══ 基本1　条件が足りないとき、2つめの解を作る ═══════════════════
v = sp.symbols("v", positive=True)
S1 = sp.sin(sp.pi * x / L)
w1 = sp.pi * v / L
uA, uB = S1 * sp.cos(w1 * t), S1 * sp.cos(w1 * t) + S1 * sp.sin(w1 * t)
check("基本1 弦：初めの形が同じ2つの解（cos だけ／sin も足したもの）が、どちらも波動方程式を満たす",
      all(zero(sp.diff(q, t, 2) - v**2 * sp.diff(q, x, 2)) for q in (uA, uB)) and zero((uA - uB).subs(t, 0)))
tau1 = L**2 / (sp.pi**2 * D)
q = S1 * sp.exp(-t / tau1)
check("基本1 棒：u = 0 と sin(πx/L)e^{-t/τ1} が、どちらも拡散方程式と両端0を満たす",
      zero(sp.diff(q, t) - D * sp.diff(q, x, 2)) and q.subs(x, 0) == 0 and sp.simplify(q.subs(x, L)) == 0)
check("基本1 半平面：u = 0 と u = y が、y = 0 で0のラプラス方程式の解", sp.diff(y, x, 2) + sp.diff(y, y, 2) == 0)
An, Bn = sp.symbols("A_n B_n")
modesum = sum((An + j) * sp.sin(j * sp.pi * x / L) * sp.cos(j * w1 * t) for j in range(1, 4))
slope0 = sp.diff(modesum, x).subs(x, 0)
c1 = sp.integrate(sp.expand(slope0 * sp.cos(w1 * t)), (t, 0, 2 * L / v)) * v / L
check("基本1 弦：左端の傾き Σ(nπ/L)A_n cos ω_n t がいつも0なら、時刻のフーリエ級数から A_1 = 0（n = 1 の係数が取り出せる）",
      zero(sp.simplify(c1 - sp.pi / L * (An + 1))))

# ══ 基本2　棒を輪につなぐ ════════════════════════════════
u2 = U / 2 + U / 2 * sp.cos(2 * sp.pi * x / L) * sp.exp(-4 * t / tau1)
check("基本2 輪の解 U0/2 + (U0/2)cos(2πx/L)e^{-4t/τ1} が拡散方程式・初めの温度 U0cos²(πx/L)・周期 L を満たす",
      zero(sp.diff(u2, t) - D * sp.diff(u2, x, 2)) and zero(sp.expand_trig(u2.subs(t, 0) - U * sp.cos(sp.pi * x / L) ** 2).rewrite(sp.exp))
      and zero(sp.expand_trig(u2.subs(x, x + L) - u2)))
check("基本2 輪の時定数 L²/(4n²π²D) は、n = 1 で τ1/4", sp.simplify(L**2 / (4 * sp.pi**2 * D) - tau1 / 4) == 0)
check("基本2 x = 0 と x = L で傾きが0（切って断熱した棒と同じ解）",
      sp.diff(u2, x).subs(x, 0) == 0 and sp.simplify(sp.diff(u2, x).subs(x, L)) == 0)

# ══ 基本3　離れた点がいちばん熱くなるのはいつか ═══════════════════
Gs = sp.exp(-x**2 / (4 * D * t)) / sp.sqrt(4 * sp.pi * D * t)
tm = x**2 / (2 * D)
check("基本3 位置 x の温度が最大になる時刻 t = x²/(2D)（そのとき幅 √(2Dt) = x）",
      zero(sp.diff(Gs, t).subs(t, tm)) and sp.simplify(sp.sqrt(2 * D * tm) - x) == 0)
check("基本3 最大値 A0/(√(2πe)·x) ≈ 0.242 A0/x", zero(sp.simplify(Gs.subs(t, tm) - 1 / (sp.sqrt(2 * sp.pi * sp.E) * x)))
      and near(1 / math.sqrt(2 * pi * e), 0.242, 1e-3))
tt = np.linspace(0.01, 5, 200001)
check("基本3 （数値）D = 1、x = 1 と 2 で、最大の時刻は 0.5 と 2（4倍）、高さは半分",
      near(tt[np.argmax(G(1, tt))], 0.5, 1e-3) and near(tt[np.argmax(G(2, tt))], 2.0, 1e-3) and near(G(2, 2.0) / G(1, 0.5), 0.5))
check("基本3 x = 2.0 cm で 10 s に最大なら D = 2.0e-5 m²/s", near(0.02**2 / (2 * 10), 2.0e-5))

# ══ 基本4　向かい合う2辺に同じ模様 ════════════════════════════
u4 = V * sp.sin(sp.pi * x / a) * sp.cosh(sp.pi * y / a) / sp.cosh(sp.pi * b / a)
check("基本4 u = V0 sin(πx/a)cosh(πy/a)/cosh(πb/a) がラプラス方程式と y = ±b の値を満たす",
      zero(sp.diff(u4, x, 2) + sp.diff(u4, y, 2)) and zero(u4.subs(y, b) - V * sp.sin(sp.pi * x / a)))
A4, B4 = sp.symbols("A4 B4", positive=True)
check("基本4 1辺ずつの解の和 {sinh(B+Y)+sinh(B−Y)}/sinh 2B = cosh Y/cosh B",
      zero(sp.simplify(((sp.sinh(B4 + A4) + sp.sinh(B4 - A4)) / sp.sinh(2 * B4) - sp.cosh(A4) / sp.cosh(B4)).rewrite(sp.exp))))
check("基本4 b = a/2 の正方形の中心は V0/cosh(π/2) ≈ 0.399 V0（e^{π/2} ≈ 4.81 からも）",
      near(1 / math.cosh(pi / 2), 0.399, 2e-3) and near(2 / (4.81 + 1 / 4.81), 0.399, 2e-3) and near(math.exp(pi / 2), 4.81, 1e-3))
check("基本4 y = 0 で ∂u/∂y = 0（下を断熱した高さ b の板と同じ）", sp.diff(u4, y).subs(y, 0) == 0)

# ══ 基本5　扇形の板 ═══════════════════════════════════
al = sp.symbols("alpha", positive=True)
u5 = U * (r / a) ** (sp.pi / al) * sp.sin(sp.pi * ph / al)
check("基本5 u = U0 (r/a)^{π/α} sin(πφ/α) が極座標のラプラス方程式と辺の条件を満たす",
      zero(sp.simplify(lap_pol(u5))) and u5.subs(ph, 0) == 0 and sp.simplify(u5.subs(ph, al)) == 0)
check("基本5 r = a/2 の中央の線の上：α = π で 1/2、π/3 で 1/8、π/6 で 1/64、2π で 2^{-1/2} ≈ 0.707",
      [0.5 ** (pi / q) for q in (pi, pi / 3, pi / 6)] == [0.5, 0.125, 0.5**6] and near(0.5 ** 0.5, 0.707, 1e-3))

# ══ 基本6　2次式で解を作る ════════════════════════════════
cs = sp.symbols("A B C D E F")
quadr = cs[0] * X**2 + cs[1] * y**2 + cs[2] * z**2 + cs[3] * X * y + cs[4] * y * z + cs[5] * z * X
check("基本6 2次式がラプラス方程式を満たす条件は A + B + C = 0（6 − 1 = 5次元）",
      zero(sp.diff(quadr, X, 2) + sp.diff(quadr, y, 2) + sp.diff(quadr, z, 2) - 2 * (cs[0] + cs[1] + cs[2])))
xs, ys, zs = r * sp.sin(th) * sp.cos(ph), r * sp.sin(th) * sp.sin(ph), r * sp.cos(th)
check("基本6 球座標：zx = r² sinθcosθ cosφ、x²−y² = r² sin²θ cos2φ、xy = (r²/2) sin²θ sin2φ、z²−(x²+y²)/2 = r²P2",
      zero(zs * xs - r**2 * sp.sin(th) * sp.cos(th) * sp.cos(ph)) and sp.simplify(xs**2 - ys**2 - r**2 * sp.sin(th) ** 2 * sp.cos(2 * ph)) == 0
      and sp.simplify(xs * ys - r**2 / 2 * sp.sin(th) ** 2 * sp.sin(2 * ph)) == 0
      and sp.simplify(zs**2 - (xs**2 + ys**2) / 2 - r**2 * (3 * sp.cos(th) ** 2 - 1) / 2) == 0)
Th = sp.sin(th) * sp.cos(th)
check("基本6 Θ = sinθcosθ が l = 2、m = 1 の θ の式を満たす",
      sp.simplify(sp.diff(sp.sin(th) * sp.diff(Th, th), th) / sp.sin(th) + (6 - 1 / sp.sin(th) ** 2) * Th) == 0)
rr2 = X**2 + y**2 + z**2
u6 = V * (sp.Rational(2, 3) + (rr2 - 3 * y**2 + 6 * X * z) / (3 * a**2))
check("基本6 球面の値 V0(x+z)²/a² の中の解 V0[2/3 + (r² − 3y² + 6xz)/(3a²)]、中心 2V0/3",
      zero(sum(sp.diff(u6, q, 2) for q in (X, y, z))) and zero(sp.expand((u6 - V * (X + z) ** 2 / a**2) - V * (sp.Rational(2, 3) - sp.Rational(2, 3) * rr2 / a**2)))
      and u6.subs({X: 0, y: 0, z: 0}) == sp.Rational(2, 3) * V)

# ══ 基本7　答えを知っている方程式で級数解法を試す ═══════════════════
ser = lambda f, N: sp.series(f, X, 0, N).removeO()
co = [sp.Integer(0), sp.Integer(1)]
for kk in range(0, 12):
    co.append(-sp.Integer(kk) * co[kk] / (kk + 2))
check("基本7 (1+x²)y''+2xy' = 0 の漸化式 a_{k+2} = −k a_k/(k+2) から x − x³/3 + x⁵/5 − … = arctan x",
      zero(sum(c * X**i for i, c in enumerate(co[:12])) - ser(sp.atan(X), 12)) and zero(sp.diff((1 + X**2) * sp.diff(sp.atan(X), X), X)))
co2 = [sp.Integer(1), sp.Integer(0)]
for kk in range(0, 10):
    co2.append(-co2[kk] / ((kk + 1) * (kk + 2)))
check("基本7 y'' = −y の漸化式 a_{k+2} = −a_k/((k+1)(k+2)) から cos x", zero(sum(c * X**i for i, c in enumerate(co2[:10])) - ser(sp.cos(X), 10)))
check("基本7 収束半径は ∞ と1（特異点 ±i までの距離1）、x = 1 では arctan 1 = π/4 ≈ 0.785 で有限",
      near(abs(complex(0, 1)), 1) and near(math.atan(1), 0.785, 1e-3))

# ══ 基本8　いちばんよく真似る2次式 ══════════════════════════
Pl = lambda l: sp.legendre(l, X)
check("基本8 x⁴ = (8/35)P4 + (4/7)P2 + (1/5)P0", zero(sp.Rational(8, 35) * Pl(4) + sp.Rational(4, 7) * Pl(2) + sp.Rational(1, 5) - X**4))
p, q0, q1 = sp.symbols("p q0 q1", real=True)
E8 = sp.integrate(sp.expand((X**4 - p * X**2 - q1 * X - q0) ** 2), (X, -1, 1))
so = sp.solve([sp.diff(E8, w) for w in (p, q0, q1)], (p, q0, q1))
check("基本8 差の2乗の積分を最小にする2次式は (6/7)x² − 3/35、最小値 128/11025 ≈ 0.0116（直接の最小化）",
      so[p] == sp.Rational(6, 7) and so[q0] == -sp.Rational(3, 35) and so[q1] == 0 and E8.subs(so) == sp.Rational(128, 11025) and near(128 / 11025, 0.0116, 2e-3))
check("基本8 x = 0 のテイラー展開の2次まで（＝0）では 2/9 ≈ 0.222、x⁴ と交わるのは P4 の0点 ±0.340、±0.861",
      sp.integrate(X**8, (X, -1, 1)) == sp.Rational(2, 9) and near(2 / 9, 0.222, 2e-3)
      and near(math.sqrt((15 - 2 * math.sqrt(30)) / 35), 0.340, 1e-3) and near(math.sqrt((15 + 2 * math.sqrt(30)) / 35), 0.861, 1e-3))

# ══ 基本9　赤道が暖かく、極が冷たい球 ════════════════════════
xx = sp.cos(th)
P2t = (3 * xx**2 - 1) / 2
check("基本9 −30 + 60 sin²θ = 10 − 40 P2", sp.simplify(-30 + 60 * sp.sin(th) ** 2 - (10 - 40 * P2t)) == 0)
u9 = 10 - 40 * (r / a) ** 2 * P2t
check("基本9 中の温度 10 − 40(r/a)²P2：中心 10 ℃、軸の上 r = a/2 で 0 ℃、赤道面 r = a/2 で 15 ℃",
      sp.simplify(lap_sph(u9)) == 0 and u9.subs(r, 0) == 10 and u9.subs({r: a / 2, th: 0}) == 0 and u9.subs({r: a / 2, th: sp.pi / 2}) == 15)
check("基本9 10 ℃ の面は θ = 54.7° の円すい、0 ℃ の面は z² − s²/2 = a²/4", near(math.degrees(math.acos(1 / math.sqrt(3))), 54.7, 1e-3)
      and sp.simplify((u9 - 0) - (10 - 40 / a**2 * ((r * xx) ** 2 - (r * sp.sin(th)) ** 2 / 2))) == 0)
check("基本9 0 ℃ の線は、軸の上の z = ±a/2 と、表面の θ = 45°・135° を通る",
      all(sp.simplify(u9.subs(dict_)) == 0 for dict_ in ({r: a / 2, th: 0}, {r: a, th: sp.pi / 4}, {r: a, th: 3 * sp.pi / 4})))
check("基本9 表面から入る熱 ∝ ∂u/∂r = −80P2/a の球面の積分は0", sp.integrate(sp.diff(u9, r).subs(r, a) * sp.sin(th), (th, 0, sp.pi)) == 0)

# ══ 基本10　帯電したまっすぐな棒 ═══════════════════════════
zz = 3.0
num = quad(lambda q: 0.5 / (zz - q), -1, 1)
check("基本10 軸の上 φ/(Q/4πε0) = (1/2a)ln((z+a)/(z−a))（数値積分と一致）", near(num, 0.5 * math.log((zz + 1) / (zz - 1))))
T = sp.symbols("T", positive=True)
check("基本10 (1/T)·(1/2)ln((1+T)/(1−T)) = 1 + T²/3 + T⁴/5 + …、Q_l = Q a^l/(l+1)（偶数の l）",
      zero(sp.series(sp.log((1 + T) / (1 - T)) / (2 * T), T, 0, 6).removeO() - (1 + T**2 / 3 + T**4 / 5))
      and all(sp.integrate(X**l, (X, -1, 1)) / 2 == sp.Rational(1, l + 1) for l in (0, 2, 4)))
side = quad(lambda q: 0.5 / np.sqrt(4 + q**2), -1, 1) * 2
check("基本10 r = 2a で点電荷の何倍か：軸 ln 3 ≈ 1.099（P2 まで 1.083）、横 0.962（P2 まで 0.958）",
      near(math.log(3), 1.099, 1e-3) and near(1 + 1 / 12, 1.083, 1e-3) and near(side, 0.962, 1e-3) and near(1 - 1 / 24, 0.958, 1e-3))

# ══ 標準1　今の温度から、過去はどこまで読めるか ══════════════════
def nmax(eps, tr):
    m = 0
    while eps * math.exp((m + 1) ** 2 * tr) < 1:
        m += 1
    return m


check("標準1 誤差1%（ln 100 ≈ 4.61）：t = τ1/2 で n ≤ 3、t = τ1 で n ≤ 2、t = 5τ1 では1つも読めない",
      near(math.log(100), 4.61, 2e-3) and (nmax(0.01, 0.5), nmax(0.01, 1), nmax(0.01, 5)) == (3, 2, 0))
check("標準1 誤差 0.1%（ln 1000 ≈ 6.91）でも t = τ1/2 で n ≤ 3 のまま。n = 4 には e^{-8} ≈ 3.4e-4 より小さい誤差が要る",
      near(math.log(1000), 6.91, 1e-3) and nmax(0.001, 0.5) == 3 and near(math.exp(-8), 3.4e-4, 2e-2) and nmax(3.3e-4, 0.5) == 4)
check("標準1 基準を 0.1U0 にきびしくすると、t = τ1/2 で n ≤ 2、t = τ1 で n = 1", (nmax(0.1, 0.5), nmax(0.1, 1)) == (2, 1))
um = S1 * sp.exp(+t / tau1)
check("標準1 t を −t にすると、拡散方程式の解は u_t = −D u_xx の解になり、波動方程式の解は解のまま",
      zero(sp.diff(um, t) + D * sp.diff(um, x, 2)) and zero(sp.diff(uB.subs(t, -t), t, 2) - v**2 * sp.diff(uB.subs(t, -t), x, 2)))

# ══ 標準2　動く炎の前とうしろ ═══════════════════════════════
xi = sp.symbols("xi", real=True)
W = sp.Function("W")
uu = W(x - V * t, t)
f2 = sp.exp(-(xi**2) - 3 * t) * sp.sin(xi)  # 見本の w(ξ, t)
ulab = f2.subs(xi, x - V * t)
lhs = sp.diff(ulab, t) - D * sp.diff(ulab, x, 2)
rhs = (sp.diff(f2, t) - V * sp.diff(f2, xi) - D * sp.diff(f2, xi, 2)).subs(xi, x - V * t)
check("標準2 炎と一緒に動く座標 ξ = x − Vt で ∂w/∂t = D∂²w/∂ξ² + V∂w/∂ξ（見本の関数で連鎖律を確かめる）", zero(lhs - rhs))
wf = U * sp.exp(-V * xi / D)
check("標準2 前 U0 e^{-Vξ/D}、うしろ U0 が Dw'' + Vw' = 0 を満たす", zero(D * sp.diff(wf, xi, 2) + V * sp.diff(wf, xi)))
Cc, S0 = sp.symbols("C S0", positive=True)
check("標準2 炎の両側の熱の流れの差 κV U0/D × S0 = C S0 V U0（1秒に新しく温める長さ V の分の熱）", zero(-Cc * D * sp.diff(wf, xi).subs(xi, 0) * S0 - Cc * S0 * V * U))
tk = np.exp(np.linspace(math.log(1e-9), math.log(400.0), 200001))


def flame(xi0, VV=1.0):
    f = VV * np.exp(-(xi0 + VV * tk) ** 2 / (4 * tk)) / np.sqrt(4 * pi * tk)
    return float(np.sum(0.5 * (f[1:] + f[:-1]) * np.diff(tk)))


check("標準2 （別の道）過去に置いた熱の熱核を足しても、前は e^{-Vξ/D}、うしろは1", near(flame(0.7), math.exp(-0.7), 1e-4) and near(flame(-0.7), 1.0, 1e-4))
check("標準2 鉄 D = 2.0e-5、V = 1.0 mm/s：D/V = 2.0 cm、t = 2D/V² = 40 s、そのとき Vt = √(2Dt) = 4.0 cm",
      near(2e-5 / 1e-3, 0.02) and near(2 * 2e-5 / 1e-6, 40) and near(math.sqrt(2 * 2e-5 * 40), 0.04) and near(1e-3 * 40, 0.04))

# ══ 標準3　レンガはどの向きから冷めるか ═══════════════════════
th1 = lambda s_, q_=0.5: 4 / pi * sum(math.sin((2 * j + 1) * pi * q_) / (2 * j + 1) * math.exp(-((2 * j + 1) ** 2) * s_) for j in range(200))
f1, f2_, f3 = [sp.sin(sp.pi * q / w_) * sp.exp(-sp.pi**2 * D * t / w_**2) for q, w_ in ((x, a), (y, b), (z, L))]
pr = f1 * f2_ * f3
check("標準3 1次元の解の積が3次元の拡散方程式を満たし、速さは 1/a² + 1/b² + 1/c² の足し算",
      zero(sp.diff(pr, t) - D * (sp.diff(pr, x, 2) + sp.diff(pr, y, 2) + sp.diff(pr, z, 2))) and zero(sp.diff(pr, t) / pr + sp.pi**2 * D * (1 / a**2 + 1 / b**2 + 1 / L**2)))
tb = 0.10**2 / (9.87 * 5.0e-7)
sb = math.log(10 * (4 / pi) ** 2) / 5
check("標準3 レンガ 20×10×5 cm、D = 5.0e-7：比 1:4:16、τ_b ≈ 2030 s、ln 16.2 ≈ 2.79、s ≈ 0.557、t ≈ 1130 s（約19分）",
      near(tb, 2030, 3e-3) and near(10 * (4 / pi) ** 2, 16.2, 1e-3) and near(math.log(16.2), 2.79, 3e-3) and near(sb, 0.557, 1e-3) and near(sb * tb, 1130, 3e-3) and near(sb * tb / 60, 19, 1.5e-2))
sa = sb / 4
check("標準3 長い向きの中心は (4/π)(e^{-0.139} − e^{-1.25}/3 + e^{-3.48}/5) ≈ 0.994（0.870、0.286、0.031）",
      near(sa, 0.139, 3e-3) and near(4 / pi * (0.870 - 0.286 / 3 + 0.031 / 5), 0.994, 1e-3) and near(th1(sa), 0.994, 1e-3)
      and near(math.exp(-0.139), 0.870, 1e-3) and near(math.exp(-1.25), 0.286, 3e-3) and near(math.exp(-3.48), 0.031, 1e-2))
check("標準3 近似なしの級数の積でも、この時刻の中心は初めの約 1/10（差1%以内）", near(th1(sa) * th1(sb) * th1(4 * sb), 0.1, 1e-2))
check("標準3 3つの向きとも第1項だけだと、長い向きが (4/π)e^{-0.139} ≈ 1.11 で、中心を約1割大きく見積もる", near(4 / pi * math.exp(-sa), 1.11, 5e-3) and near((4 / pi) ** 3 * math.exp(-5.25 * sb) / (th1(sa) * th1(sb) * th1(4 * sb)), 1.1, 2e-2))
rng = np.random.default_rng(26)
abc = np.exp(rng.uniform(-1, 1, (20000, 3)))
check("標準3 同じ体積なら 1/a² + 1/b² + 1/c² ≥ 3/(abc)^{2/3}（乱数2万組）、このレンガは立方体の 525/300 = 1.75 倍",
      np.all((1 / abc**2).sum(1) >= 3 / abc.prod(1) ** (2 / 3) - 1e-12) and near((25 + 100 + 400) / 300, 1.75) and near(0.2 * 0.1 * 0.05, 0.1**3))

# ══ 標準4　壁のそばに置いた熱 ═══════════════════════════════
Gx = lambda q: sp.exp(-(q**2) / (4 * D * t)) / sp.sqrt(4 * sp.pi * D * t)
up, um_ = Gx(x - b) + Gx(x + b), Gx(x - b) - Gx(x + b)
check("標準4 断熱の壁は G(x−b)+G(x+b)、冷たい壁は G(x−b)−G(x+b)", zero(sp.diff(up, x).subs(x, 0)) and zero(um_.subs(x, 0)))
check("標準4 断熱の壁の温度 2A0G(b,t) は t = b²/(2D) で最大", zero(sp.simplify(sp.diff(2 * Gx(b), t).subs(t, b**2 / (2 * D)))))
flux = D * sp.diff(um_, x).subs(x, 0)
check("標準4 冷たい壁から出る速さ D∂u/∂x(0) = (b/t)G(b,t)、最大は t = b²/(6D)",
      zero(sp.simplify(flux - b / t * Gx(b))) and zero(sp.simplify(sp.diff(flux, t).subs(t, b**2 / (6 * D)))))


def Nleft(tt_):  # b = D = 1、残っている熱の割合
    return quad(lambda q: G(q, tt_), -1, 1)


dN = (Nleft(2.0 + 1e-5) - Nleft(2.0 - 1e-5)) / 2e-5
check("標準4 残りの割合 N(t) = ∫_{-b}^{b}G dx（dN/dt = −(b/t)G(b,t) と合う）", near(dN, -float(G(1.0, 2.0)) / 2.0, 1e-5)
      and near(quad(lambda q: G(q - 1, 2.0) - G(q + 1, 2.0), 0, 40), Nleft(2.0), 1e-6))
t10 = 100 / pi
check("標準4 t ≫ b²/D で N ≈ b/√(πDt)、残り10% は t = 100b²/(πD) ≈ 32 b²/D（正確な N との差は1%以内）",
      near(t10, 32, 1e-2) and near(Nleft(t10), 0.1, 1e-2))
check("標準4 鉄・b = 1.0 cm：b²/D = 5.0 s、最大の時刻 b²/(6D) ≈ 0.83 s、残り10% は約 160 s",
      near(1e-4 / 2e-5, 5) and near(5 / 6, 0.83, 5e-3) and near(5 * t10, 160, 1e-2))

# ══ 標準5　細かい模様は、波長くらいの奥で見えなくなる ════════════
lam = sp.symbols("lambda", positive=True)
u6b = V * sp.cos(2 * sp.pi * x / lam) * sp.exp(-2 * sp.pi * y / lam)
check("標準5 半平面 V0cos(2πx/λ)e^{-2πy/λ} がラプラス方程式を満たす", zero(sp.diff(u6b, x, 2) + sp.diff(u6b, y, 2)))
m_, d_ = sp.symbols("m d", positive=True)
aa = m_ * lam / (2 * sp.pi)
check("標準5 m 個の波（λ = 2πa/m）：(1 − d/a)^m と (1 + d/a)^{-m} は、λ と d を止めて m → ∞ でどちらも e^{-2πd/λ}",
      sp.simplify(sp.limit((1 - d_ / aa) ** m_, m_, sp.oo) - sp.exp(-2 * sp.pi * d_ / lam)) == 0
      and sp.simplify(sp.limit((1 + d_ / aa) ** (-m_), m_, sp.oo) - sp.exp(-2 * sp.pi * d_ / lam)) == 0)
check("標準5 m = 10、d = 0.1a：中 0.349、外 0.386、e^{-1} = 0.368 がそのあいだ", near(0.9**10, 0.349, 2e-3) and near(1.1**-10, 0.386, 2e-3) and near(math.exp(-1), 0.368, 1e-3))
check("標準5 cos(2πx/λ) + cos(6πx/λ) の成分の振幅：0.1λ で 0.533 と 0.152、0.2λ で 0.285 と 0.023",
      near(math.exp(-0.2 * pi), 0.533, 2e-3) and near(math.exp(-0.6 * pi), 0.152, 2e-3) and near(math.exp(-0.4 * pi), 0.285, 3e-3) and near(math.exp(-1.2 * pi), 0.023, 5e-3))
check("標準5 1%まで測れるとき読めるのは λ > 2πd/ln100 ≈ 1.4d、100倍よくしても 0.68d", near(2 * pi / math.log(100), 1.4, 3e-2) and near(2 * pi / math.log(1e4), 0.68, 5e-3))

# ══ 標準6　円の cos mφ と、球の P_l を並べる ═════════════════════
m7 = sp.symbols("m", positive=True)
yy = sp.Function("y")
fs = sp.cos(m7 * sp.acos(X))
check("標準6 x = cosφ で (1−x²)y'' − xy' + m²y = 0（y = cos(m arccos x) で確かめる）",
      sp.simplify((1 - X**2) * sp.diff(fs, X, 2) - X * sp.diff(fs, X) + m7**2 * fs) == 0)


def cheb(m):
    c = [sp.Integer(0)] * (m + 1)
    c[m % 2] = sp.Integer(1)
    for kk in range(m % 2, m - 1, 2):
        c[kk + 2] = sp.Integer(kk**2 - m**2) / ((kk + 1) * (kk + 2)) * c[kk]
    poly = sum(ci * X**i for i, ci in enumerate(c))
    return sp.expand(poly / poly.subs(X, 1))


check("標準6 漸化式 a_{k+2} = (k²−m²)a_k/((k+1)(k+2)) から m = 2: 2x²−1、m = 3: 4x³−3x（P2、P3 と比べる）",
      cheb(2) == 2 * X**2 - 1 and cheb(3) == 4 * X**3 - 3 * X and zero(sp.expand_trig(sp.cos(3 * ph)) - cheb(3).subs(X, sp.cos(ph))))
half = sp.sqrt((1 + X) / 2)
check("標準6 m = 1/2：√((1+x)/2) は式を満たし、x = ±1 で1と0（有限）。φ = π の両側の傾きは −1/2 と +1/2（角ができる）",
      sp.simplify((1 - X**2) * sp.diff(half, X, 2) - X * sp.diff(half, X) + half / 4) == 0 and half.subs(X, 1) == 1 and half.subs(X, -1) == 0
      and sp.diff(sp.cos(ph / 2), ph).subs(ph, sp.pi) == -sp.Rational(1, 2) and sp.diff(sp.cos((2 * sp.pi - ph) / 2), ph).subs(ph, sp.pi) == sp.Rational(1, 2))

# ══ 標準7　段の係数を、積分せずに全部求める ═══════════════════
cL = {}
gg = sp.series(T * (1 + T**2) ** sp.Rational(-3, 2), T, 0, 11).removeO()
for l in (1, 3, 5, 7, 9):
    dP0 = sp.diff(Pl(l), X).subs(X, 0)
    I = sp.integrate(Pl(l), (X, 0, 1))
    check(f"標準7 l = {l}：∫_0^1 P_l dx = P_l'(0)/(l(l+1)) で、P_l'(0) は t(1+t²)^(-3/2) の t^{l} の係数",
          I == dP0 / (l * (l + 1)) and gg.coeff(T, l) == dP0)
    cL[l] = (2 * l + 1) * I
check("標準7 P_1'(0)、P_3'(0)、P_5'(0)、P_7'(0) = 1、−3/2、15/8、−35/16", [gg.coeff(T, l) for l in (1, 3, 5, 7)] == [1, -sp.Rational(3, 2), sp.Rational(15, 8), -sp.Rational(35, 16)])
check("標準7 c1 = 3/2、c3 = −7/8、c5 = 11/16、c7 = −75/128", [cL[l] for l in (1, 3, 5, 7)] == [sp.Rational(3, 2), -sp.Rational(7, 8), sp.Rational(11, 16), -sp.Rational(75, 128)])
s4 = float(sum(cL[l] / 2**l for l in (1, 3, 5, 7)))
s5 = float(sum(cL[l] / 2**l for l in (1, 3, 5, 7, 9)))
F = lambda q: (1 - (1 - q * q) / np.sqrt(1 + q * q)) / q
check("標準7 軸の上 r = R/2：4項で 0.6575V0、5項めは +0.0010V0、本当の値 0.6584V0 はそのあいだ",
      near(s4, 0.6575, 2e-4) and near(float(cL[9]) / 512, 0.0010, 2e-2) and s4 < F(0.5) < s5 and near(s5, 0.6585, 2e-4) and near(F(0.5), 0.6584, 1e-4))

# ══ 標準8　誘電体の球は、外の場のどの形を通すか ═════════════════
l_, er, R, AA = sp.symbols("l epsilon_r R A", positive=True)
Ci, Bo = sp.symbols("C_i B_o")
so9 = sp.solve([Ci * R**l_ - AA * R**l_ - Bo / R ** (l_ + 1), er * l_ * Ci * R ** (l_ - 1) - l_ * AA * R ** (l_ - 1) + (l_ + 1) * Bo / R ** (l_ + 2)], (Ci, Bo), dict=True)[0]
check("標準8 中は (2l+1)/(lε_r + l + 1) 倍、外の B = −A R^{2l+1} l(ε_r − 1)/(lε_r + l + 1)",
      sp.simplify(so9[Ci] / AA - (2 * l_ + 1) / (l_ * er + l_ + 1)) == 0 and sp.simplify(so9[Bo] + AA * R ** (2 * l_ + 1) * l_ * (er - 1) / (l_ * er + l_ + 1)) == 0)
fac = (2 * l_ + 1) / (l_ * er + l_ + 1)
check("標準8 l = 1 は 3/(ε_r+2)、l → ∞ は 2/(ε_r+1)、ε_r = 4 では 1/2、5/11、7/16、…、2/5",
      sp.simplify(fac.subs(l_, 1) - 3 / (er + 2)) == 0 and sp.limit(fac, l_, sp.oo) == 2 / (er + 1)
      and [fac.subs({er: 4, l_: j}) for j in (1, 2, 3)] == [sp.Rational(1, 2), sp.Rational(5, 11), sp.Rational(7, 16)] and (2 / (er + 1)).subs(er, 4) == sp.Rational(2, 5))


def center_E(Rs, bq=2.0, epsr=4.0):  # q/(4πε0) = 1。中の級数を r = 0 の近くで数値微分
    f = lambda zv: sum((2 * j + 1) / (j * epsr + j + 1) * zv**j / bq ** (j + 1) for j in range(60))
    return (f(1e-4) - f(-1e-4)) / 2e-4, f(0.0)


check("標準8 点電荷（中心から b）：中心の電場は 3/(ε_r+2)·q/(4πε0b²)、中心のポテンシャルは q/(4πε0b) のまま（R によらない）",
      near(center_E(1.0)[0], 0.5 / 4, 1e-6) and near(center_E(1.0)[1], 0.5))

# ══ 発展1　急に熱した板が落ち着くまで ═════════════════════════
beta = lambda m: (2 / pi) * (-1) ** (m + 1) * m / (1 + m * m)
check("発展1 sinh(πy/a)/sinh π の sin 級数の係数 (2/π)(−1)^{m+1}m/(1+m²)",
      all(near(2 * quad(lambda q: np.sinh(pi * q) / math.sinh(pi) * np.sin(m * pi * q), 0, 1), beta(m), 1e-8) for m in (1, 2, 3, 7)))


def plate(xv, yv, sv, N=400):  # 長さ a、温度 U0、時間 s = t/τ1
    us = yv / 2 + 0.5 * math.cos(pi * xv) * math.sinh(pi * yv) / math.sinh(pi)
    w = 0.0
    for m in range(1, N):
        sg = (-1) ** (m + 1) * math.sin(m * pi * yv)
        w += sg / (m * pi) * math.exp(-m * m * sv) + math.cos(pi * xv) * sg * m / (pi * (1 + m * m)) * math.exp(-(1 + m * m) * sv)
    return us - w


def plate_fd(tend, N=40):
    h = 1 / N
    xg = np.linspace(0, 1, N + 1)
    u = np.zeros((N + 1, N + 1))
    top = np.cos(pi * xg / 2) ** 2
    u[:, -1] = top
    st = int(math.ceil(tend / (0.2 * h * h)))
    dt = tend / st
    for _ in range(st):
        ue = np.vstack([u[1:2], u, u[-2:-1]])  # 左右は断熱
        lap = ue[2:, 1:-1] + ue[:-2, 1:-1] + u[:, 2:] + u[:, :-2] - 4 * u[:, 1:-1]
        u[:, 1:-1] += dt / h**2 * lap
        u[:, 0] = 0
        u[:, -1] = top
    return u


sv = 0.6
fd = plate_fd(sv / pi**2)
check("発展1 級数の解と、差分での追跡が t = 0.6τ1 の5点で一致（差 0.002U0 以内）",
      all(abs(fd[int(40 * p_), int(40 * q_)] - plate(p_, q_, sv)) < 2e-3 for p_, q_ in ((0, 0.5), (0.5, 0.5), (1, 0.5), (0.25, 0.75), (0.75, 0.25))))
check("発展1 初めの温度は0（t = 0 の級数の和）", abs(plate(0.3, 0.4, 0.0, 200000)) < 2e-3)
mean = lambda sv: (plate(0, 0.5, sv) + plate(1, 0.5, sv)) / 2
diff = lambda sv: plate(0, 0.5, sv) - plate(1, 0.5, sv)
check("発展1 高さ a/2 の線の平均 U0[1/4 − (1/π)e^{-s} + (1/3π)e^{-9s} − …]、左右の差 U0[1/(2cosh(π/2)) − (1/π)(e^{-2s} − (3/5)e^{-10s} + …)]",
      near(mean(1.0), 0.25 - math.exp(-1) / pi + math.exp(-9) / (3 * pi), 1e-6) and near(diff(1.0), 0.5 / math.cosh(pi / 2) - (math.exp(-2) - 0.6 * math.exp(-10)) / pi, 1e-6))
check("発展1 落ち着いた値：平均 U0/4、左右の差 1/(2cosh(π/2)) ≈ 0.199U0", near(mean(40), 0.25) and near(diff(40), 0.199, 2e-3))
s1, s2 = math.log(400 / pi), 0.5 * math.log(100 / pi * 2 * math.cosh(pi / 2))
check("発展1 残りが1%になるのは、平均 t ≈ 4.8τ1、左右の差 t ≈ 2.5τ1", near(s1, 4.8, 1e-2) and near(s2, 2.5, 2e-2)
      and near((0.25 - mean(s1)) / 0.25, 0.01, 1e-3) and near((0.5 / math.cosh(pi / 2) - diff(s2)) / (0.5 / math.cosh(pi / 2)), 0.01, 1e-3))

check("発展1 与える値 ln 127 ≈ 4.84、ln 160 ≈ 5.08 から 4.8 と 2.5", near(math.log(127), 4.84, 2e-3) and near(math.log(160), 5.08, 2e-3) and near(400 / pi, 127, 5e-3) and near(200 * math.cosh(pi / 2) / pi, 160, 5e-3))

# ══ 発展2　輪に置いた1点の熱 ════════════════════════════════
ringF = lambda xv, Dt: 1 + 2 * sum(math.exp(-((2 * pi * m) ** 2) * Dt) * math.cos(2 * pi * m * xv) for m in range(1, 200))
ringG = lambda xv, Dt: sum(float(G(xv + j, Dt)) for j in range(-200, 201))
check("発展2 L = 1：フーリエ級数の形と、巻きつけた熱核の和が一致（3つの時刻・3つの場所）",
      all(near(ringF(p_, q_), ringG(p_, q_), 1e-9) for p_ in (0, 0.2, 0.5) for q_ in (0.005, 1 / (4 * pi), 0.3)))
Sfun = lambda q: sum(math.exp(-pi * j * j * q) for j in range(-60, 61))
check("発展2 p = 4πDt/L² として S(1/p) = √p S(p)（S(p) = Σe^{-πn²p}）", all(near(Sfun(1 / q), math.sqrt(q) * Sfun(q), 1e-12) for q in (0.2, 0.7, 3.0)))
ts = 1 / (4 * pi)
check("発展2 t* = L²/(4πD)（p = 1）で2つの和は同じ項になり、x = 0 で 1 + 2e^{-π} ≈ 1.086、x = L/2 で 0.914（A0/L の何倍か）",
      near(ringF(0, ts), 1.086, 1e-3) and near(1 + 2 * math.exp(-pi), 1.086, 1e-3) and near(ringF(0.5, ts), 0.914, 1e-3) and near(math.exp(-pi), 0.0432, 1e-3))
check("発展2 どちらも n = 0、±1 の項だけ使うと、t* での誤差は 2e^{-4π} ≈ 7e-6", near(2 * math.exp(-4 * pi), 7e-6, 5e-3))
t1p = math.log(400) / (4 * pi**2)
check("発展2 最高と最低の差が平均の1%になる時刻 L² ln400/(4π²D) ≈ 0.152L²/D、鉄・L = 0.30 m で約 680 s",
      near(t1p, 0.152, 2e-3) and near(ringF(0, t1p) - ringF(0.5, t1p), 0.01, 1e-3) and near(t1p * 0.09 / 2e-5, 680, 6e-3) and near(math.log(400), 5.99, 1e-3))

# ══ 発展3　中の値は、まわりの値の重みつき平均 ═══════════════════
kC = lambda tv, ps: (1 - tv**2) / (1 - 2 * tv * np.cos(ps) + tv**2)
check("発展3 円：1 + 2Σt^m cos mψ = (1−t²)/(1−2t cosψ+t²)", near(1 + 2 * sum(0.6**m * math.cos(m * 1.1) for m in range(1, 200)), kC(0.6, 1.1)))
kS = lambda tv, xv: (1 - tv**2) / (1 - 2 * xv * tv + tv**2) ** 1.5
check("発展3 球：Σ(2l+1)t^l P_l(x) = (1−t²)/(1−2xt+t²)^{3/2}", near(sum((2 * l + 1) * 0.6**l * P(l, 0.3) for l in range(150)), kS(0.6, 0.3), 1e-9))
gS = (1 - 2 * X * T + T**2) ** sp.Rational(-1, 2)
check("発展3 g + 2t∂g/∂t = (1−t²)g³", sp.simplify(gS + 2 * T * sp.diff(gS, T) - (1 - T**2) * gS**3) == 0)
check("発展3 重みはどちらも正で、平均すると1", near(quad(lambda q: kC(0.6, q), 0, 2 * pi) / (2 * pi), 1) and near(quad(lambda q: kS(0.6, q), -1, 1) / 2, 1))
check("発展3 t = 1/2 で、最も近い点と最も遠い点の重みの比は、円 9、球 27", near(kC(0.5, 0) / kC(0.5, pi), 9) and near(kS(0.5, 1.0) / kS(0.5, -1.0), 27))
tv = 0.5
hemi = 0.5 * (quad(lambda q: kS(tv, q), 0, 1) - quad(lambda q: kS(tv, q), -1, 0))
check("発展3 半球 ±V0 の軸の上（中、t = z/R）：(1/t)[1 − (1−t²)/√(1+t²)]、t = 1/2 で 0.658V0", near(hemi, F(tv), 1e-9) and near(hemi, 0.658, 1e-3))
Fs = (1 - (1 - T**2) / sp.sqrt(1 + T**2)) / T
check("発展3 展開すると (3/2)t − (7/8)t³ + …、t → 1 で V0", zero(sp.series(Fs, T, 0, 5).removeO() - (sp.Rational(3, 2) * T - sp.Rational(7, 8) * T**3)) and Fs.subs(T, 1) == 1)

# ══ 発展4　中心がわずかにずれた球形のコンデンサー ════════════════
V0, dl, e0 = sp.symbols("V0 delta epsilon0", positive=True)
c = sp.symbols("c", real=True)  # cosθ
phi0 = V0 * a * (b - r) / (r * (b - a))
C4 = V0 * a * b * dl / ((b - a) * (b**3 - a**3))
phi1 = C4 * (r - a**3 / r**2) * c
rs = dl * c + sp.sqrt(b**2 - dl**2 * (1 - c**2))
check("発展4 外の球面は r = b + δcosθ + (δ² の項)", zero(sp.series(rs, dl, 0, 2).removeO() - b - dl * c))
res = sp.series((phi0 + phi1).subs(r, b + dl * c), dl, 0, 2).removeO()
check("発展4 φ = V0a(b−r)/(r(b−a)) + V0abδ/((b−a)(b³−a³))·(r − a³/r²)cosθ が、r = a で V0、外の球面で1次まで0",
      zero(sp.simplify((phi0 + phi1).subs(r, a) - V0)) and sp.simplify(res) == 0)
sig0 = sp.simplify(-e0 * sp.diff(phi0, r).subs(r, a))
sig1 = sp.simplify(-e0 * sp.diff(phi1, r).subs(r, a) / c)
check("発展4 σ = ε0V0b/(a(b−a)) − 3ε0C cosθ（全電荷は1次では変わらない）", sp.simplify(sig0 - e0 * V0 * b / (a * (b - a))) == 0 and sp.simplify(sig1 + 3 * e0 * C4) == 0)
Fz = sp.integrate(sp.expand((sig0 + sig1 * c) ** 2 * c), (c, -1, 1)) * 2 * sp.pi * a**2 / (2 * e0)
Fgoal = -4 * sp.pi * e0 * V0**2 * a**2 * b**2 * dl / ((b - a) ** 2 * (b**3 - a**3))
check("発展4 内側の球が受ける力 F_z = −4πε0V0²a²b²δ/((b−a)²(b³−a³))（近い壁のほうへ）", sp.simplify(Fz - Fgoal) == 0)
C2 = 4 * sp.pi * e0 * a**2 * b**2 / ((b - a) ** 2 * (b**3 - a**3))
C0 = 4 * sp.pi * e0 * a * b / (b - a)
check("発展4 b = 2a：静電容量の増え方 ΔC/C0 = (2/7)(δ/a)²、δ = 0.1a で 0.29%", sp.simplify((C2 / C0).subs(b, 2 * a) - sp.Rational(2, 7) / a**2) == 0 and near(2 / 7 * 0.01, 0.0029, 2e-2))


def cap_ecc(dv, av=1.0, bv=2.0, N=24):  # 点ごとに条件を当てはめて C/(4πε0) を求める（近似なし）
    xg, _ = leggauss(200)
    rv = dv * xg + np.sqrt(bv**2 - dv**2 * (1 - xg**2))
    M = np.zeros((2 * 200, 2 * N))
    for j in range(N):
        pj = P(j, xg)
        M[:200, j], M[:200, N + j] = pj, pj  # r = a = 1
        M[200:, j], M[200:, N + j] = (rv / bv) ** j * pj * bv**j / bv**j, pj / rv ** (j + 1)
    # 1行め〜：内側の球面で1、外の球面で0。中の項は (r/b)^l で測る
    for j in range(N):
        M[:200, j] = P(j, xg) * (av / bv) ** j
    rhs_ = np.concatenate([np.ones(200), np.zeros(200)])
    sol, *_ = np.linalg.lstsq(M, rhs_, rcond=None)
    return sol[N]


c00, c01, c02 = cap_ecc(0.0), cap_ecc(0.1), cap_ecc(0.05)
check("発展4 （別の道）近似なしの数値解の静電容量：C0 = 8πε0a、増え方は δ² に比例し、係数は 2/7",
      near(c00, 2.0, 1e-8) and near((c01 - c00) / c00 / 0.01, 2 / 7, 1.5e-2) and near((c02 - c00) / c00 / 0.0025, 2 / 7, 4e-3))
check("発展4 V0 = 1.0e4 V、b = 2a、δ = 0.1a で力の大きさ (16π/7)ε0V0²(δ/a) ≈ 6.4e-4 N",
      sp.simplify(-Fgoal.subs(b, 2 * a) - sp.Rational(16, 7) * sp.pi * e0 * V0**2 * dl / a) == 0 and near(16 * pi / 7 * 8.85e-12 * 1e8 * 0.1, 6.4e-4, 1e-2))

# ══ 発展5　2つの帯電した輪で、一様な電場を作る ═══════════════════
def ring_pot(xv, zv, h, sgn=-1):  # 半径1の輪、z = h に +Q、z = −h に sgn·Q。Q/(4πε0) = 1
    p_ = np.linspace(0, 2 * pi, 2001)[:-1]
    d1 = np.sqrt((xv - np.cos(p_)) ** 2 + np.sin(p_) ** 2 + (zv - h) ** 2)
    d2 = np.sqrt((xv - np.cos(p_)) ** 2 + np.sin(p_) ** 2 + (zv + h) ** 2)
    return float(np.mean(1 / d1) + sgn * np.mean(1 / d2))


hv = math.sqrt(1.5)
Rv = math.sqrt(2.5)
ca = hv / Rv
rr, tht = 0.5, 0.9
serv = 2 / Rv * sum((rr / Rv) ** l * P(l, ca) * P(l, math.cos(tht)) for l in range(1, 60, 2))
check("発展5 軸の外の点でも φ = (2Q/4πε0R)Σ_{奇数}(r/R)^l P_l(cosα)P_l(cosθ)（輪にそった直接の積分と一致）", near(ring_pot(rr * math.sin(tht), rr * math.cos(tht), hv), serv, 1e-8))
check("発展5 cos²α = 3/5（h = √(3/2)a ≈ 1.22a）で l = 3 の項が消え、P5(cosα) = −0.54 cosα",
      near(ca**2, 0.6) and abs(P(3, ca)) < 1e-12 and near(P(5, ca), -0.54 * ca) and near(hv, 1.22, 5e-3))
E0r = (ring_pot(0, 1e-4, hv) - ring_pot(0, -1e-4, hv)) / 2e-4
check("発展5 中心の電場の大きさ (4/5)√(3/5) Q/(4πε0a²) ≈ 0.620 Q/(4πε0a²)", near(E0r, 0.8 * math.sqrt(0.6), 1e-6) and near(E0r, 0.620, 1e-3))
Ez = lambda zv, h: (ring_pot(0, zv + 1e-4, h) - ring_pot(0, zv - 1e-4, h)) / 2e-4
z1 = Rv * (1 / 270) ** 0.25
check("発展5 軸の上の電場は E0[1 − 2.7(z/R)⁴ + …]、1% 以内は |z| ≤ 0.39a（近似なしの値でも約1%）", near(z1, 0.39, 3e-3) and near(1 - Ez(z1, hv) / Ez(0, hv), 0.01, 7e-2))
z2 = math.sqrt(2) * math.sqrt(0.01 / 0.75)
check("発展5 h = a だと E0[1 − (3/4)(z/R)² + …] で、1% 以内は |z| ≤ 0.16a（約 1/2.4）",
      near(3 * P(3, math.sqrt(0.5)) / math.sqrt(0.5), -0.75) and near(z2, 0.16, 3e-2) and near(z1 / z2, 2.4, 1e-2) and near(1 - Ez(z2, 1.0) / Ez(0, 1.0), 0.01, 7e-2))

check("発展5 与える値 270^{1/4} ≈ 4.05、√2.5 ≈ 1.58、√(3/4) ≈ 0.866 から 0.39a と 0.16a", near(270**0.25, 4.05, 1e-3) and near(1.58 / 4.05, 0.39, 2e-3) and near(1.414 * 0.1 / 0.866, 0.16, 3e-2))

def ball_fd(tend, N=100):  # a = D = 1、v = 1 から表面0へ。w = rv を差分で追う
    h = 1 / N
    w = np.linspace(0, 1, N + 1).copy()
    w[-1] = 0
    st = int(math.ceil(tend / (0.4 * h * h)))
    dt = tend / st
    for _ in range(st):
        w[1:-1] += dt / h**2 * (w[2:] - 2 * w[1:-1] + w[:-2])
    return w[1] / h



# ══ 総合1　岩の中の球形の殻を、上半分だけ温める ═════════════════
inner = lambda xv, Dt: 2 / math.sqrt(pi) * quad(lambda q: np.exp(-q * q), xv / math.sqrt(4 * Dt), xv / math.sqrt(4 * Dt) + 12)
xg = np.linspace(-20, 0, 40001)
check("総合1 (2) 端を U0 に保った平らな岩：u = (2U0/√π)∫_{x/√(4Dt)}^∞ e^{-w²}dw は、2U0 と 0 の棒をつないだ解の右半分（端はいつも U0）",
      near(inner(0.0, 0.3), 1.0, 1e-9) and near(inner(0.7, 0.3), 2 * quad(lambda q: G(0.7 - q, 0.3), -15, 0), 1e-9))
check("総合1 (2) 表面から入る熱 κU0/√(πDt)", near(-(inner(1e-5, 0.3) - inner(0.0, 0.3)) / 1e-5, 1 / math.sqrt(pi * 0.3), 1e-3))
check("総合1 (2) 幅 √(2Dt) が a/10 になる t = a²/(200D)：a = 1.0 m、D = 1.0e-6 で 5000 s（約 1.4 時間）", near(1 / (200 * 1e-6), 5000) and near(5000 / 3600, 1.4, 1e-2))
smp = sp.exp(sp.cos(th)) * (1 + sp.cos(th) ** 3)  # 見本の θ の関数（軸対称でなめらか）
check("総合1 (3) 角の部分は球面の平均で消える：∫_0^π ∂/∂θ(sinθ ∂u/∂θ)dθ = 0（見本の関数で数値積分）",
      abs(quad(sp.lambdify(th, sp.diff(sp.sin(th) * sp.diff(smp, th), th), "numpy"), 0, pi)) < 1e-10)
cen1 = lambda sv: 0.5 * (1 + 2 * sum((-1) ** m * math.exp(-m * m * sv) for m in range(1, 60)))
check("総合1 (3) 中心の温度 (U0/2)[1 + 2Σ(−1)^n e^{-n²t/τ}]（差分での追跡と一致）", near(0.5 * (1 - ball_fd(1.0 / pi**2)), cen1(1.0), 3e-3))
tau_r = 1 / (pi**2 * 1e-6)
check("総合1 (4) τ = a²/(π²D) ≈ 1.0e5 s、中心が最後の値の90% になるのは t = τ ln 20 ≈ 3.0τ ≈ 3.0e5 s（約 3.5 日）",
      near(tau_r, 1.0e5, 2e-2) and near(math.log(20), 3.0, 2e-3) and near(tau_r * math.log(20), 3.0e5, 2e-2) and near(tau_r * math.log(20) / 86400, 3.5, 5e-3) and near(cen1(math.log(20)), 0.45, 1e-3))
cof = [0.5] + [(2 * l + 1) / 2 * float(sp.integrate(Pl(l), (X, 0, 1))) for l in range(1, 6)]
check("総合1 (5) 落ち着いた温度 U0[1/2 + (3/4)(r/a)P1 − (7/16)(r/a)³P3 + (11/32)(r/a)⁵P5 − …]", all(near(p_, q_, 1e-12) for p_, q_ in zip(cof, [0.5, 0.75, 0, -7 / 16, 0, 11 / 32])))
ax3 = 0.5 + 0.75 / 2 - 7 / 16 / 8 + 11 / 32 / 32
check("総合1 (6) 軸の上 r = a/2 で3項まで 0.831U0（本当の値 0.829U0）、中心の温度の傾き 3U0/(4a)", near(ax3, 0.831, 1e-3) and near(0.5 + 0.5 * F(0.5), 0.829, 1e-3))
check("総合1 (7) 外へ出ていく熱 4πκa·(U0/2) = 2πκaU0：κ = 2.5、a = 1.0、U0 = 80 K で約 1.3 kW", near(2 * pi * 2.5 * 80, 1.3e3, 4e-2) and near(2.5 / 1.0e-6, 2.5e6))
rf, thf = 30.0, 0.8
far = 0.5 / rf + 0.75 * math.cos(thf) / rf**2
shifted = 0.5 / math.sqrt(rf**2 - 2 * rf * 1.5 * math.cos(thf) + 1.5**2)
check("総合1 (8) 遠くでは、z = 3a/2 に置いた1点の熱源と 1/r² の項まで同じ", abs(far - shifted) < 2 / rf**3 and abs(0.5 / rf - shifted) > 10 * abs(far - shifted))
dF = (F(1 + 1e-6) - F(1 - 1e-6)) / 2e-6
check("総合1 (8) 南極では、中からも外からも熱が殻に吸われる（吸われる速さ 0.21κU0/a ずつ、正）", near(0.5 * dF, 0.21, 2e-2) and dF > 0)

# ══ 総合2　回る惑星は、どれだけつぶれるか ═══════════════════════
GM, w, f, rho, Gc, bt = sp.symbols("GM omega f rho G beta", positive=True)
P2c = (3 * c**2 - 1) / 2
check("総合2 (1) −(1/2)ω²s² = −(ω²r²/3)(1 − P2)、∇²(s²) = 4 ≠ 0（ラプラス方程式の解ではない）",
      sp.expand(-w**2 * r**2 * (1 - c**2) / 2 + w**2 * r**2 / 3 * (1 - P2c)) == 0 and sp.diff(X**2 + y**2, X, 2) + sp.diff(X**2 + y**2, y, 2) == 4)
rsurf = a * (1 - sp.Rational(2, 3) * f * P2c)
check("総合2 (2) r = a(1 − (2/3)fP2) で、(赤道の半径 − 極の半径)/a = f、体積は f の1次では変わらない",
      sp.simplify((rsurf.subs(c, 0) - rsurf.subs(c, 1)) / a - f) == 0 and sp.diff(sp.integrate(sp.expand(rsurf**3), (c, -1, 1)), f).subs(f, 0) == 0)
Q2 = sp.integrate(sp.expand(rho * rsurf**5 / 5 * P2c), (c, -1, 1)) * 2 * sp.pi
M_ = 4 * sp.pi * a**3 * rho / 3
check("総合2 (3) 一様な星の外：W = −GM/r + (2/5)f GMa²/r³ P2（∫ρr²P2 dV を直接積分して確かめる）", sp.simplify(sp.diff(Q2, f).subs(f, 0) + sp.Rational(2, 5) * M_ * a**2) == 0)


def surf_P2(betaexpr):  # 表面での W（重力＋遠心力）の P2 の係数（f, ω² の1次）
    Wg = -GM / r * (1 - betaexpr * (a / r) ** 2 * P2c) - w**2 * r**2 / 3 * (1 - P2c)
    ep = sp.symbols("ep")
    ex = Wg.subs(r, rsurf).subs({f: ep * f, w: sp.sqrt(ep) * w, bt: ep * bt})
    lin = sp.diff(ex, ep).subs(ep, 0)
    return sp.simplify(sp.integrate(sp.expand(sp.simplify(lin) * P2c), (c, -1, 1)) * sp.Rational(5, 2))


qq = w**2 * a**3 / GM
check("総合2 (4) 一様なら f = (5/4)q（q = ω²a³/(GM)）", sp.simplify(sp.solve(surf_P2(sp.Rational(2, 5) * f), f)[0] - sp.Rational(5, 4) * qq) == 0)
check("総合2 (5) 中心に集まっていれば f = q/2", sp.simplify(sp.solve(surf_P2(sp.Integer(0)), f)[0] - qq / 2) == 0)
check("総合2 (6) 一般に f = (3/2)β + q/2", sp.simplify(sp.solve(surf_P2(bt), f)[0] - sp.Rational(3, 2) * bt - qq / 2) == 0)
qe = (7.29e-5) ** 2 * (6.37e6) ** 3 / 3.99e14
fe = 1.5 * 1.08e-3 + qe / 2
check("総合2 数値：q ≈ 3.44e-3、一様 1/232、中心に集中 1/581、β = 1.08e-3 から f ≈ 3.34e-3 ≈ 1/299、af ≈ 21 km",
      near(qe, 3.44e-3, 1e-3) and near(1 / (1.25 * qe), 232, 3e-3) and near(2 / qe, 581, 3e-3) and near(fe, 3.34e-3, 1e-3) and near(1 / fe, 299, 3e-3) and near(6.37e6 * fe, 2.1e4, 2e-2))
Wf = -GM / r * (1 - bt * (a / r) ** 2 * P2c) - w**2 * r**2 / 3 * (1 - P2c)
ep = sp.symbols("ep")
gs = sp.diff(Wf, r).subs(r, rsurf).subs(bt, sp.Rational(2, 3) * f - qq / 3).subs({f: ep * f, w: sp.sqrt(ep) * w})
gl = sp.simplify(sp.diff(gs, ep).subs(ep, 0) / (GM / a**2))
check("総合2 (7) 見かけの重力の差 (g極 − g赤道)/g = (5/2)q − f（一様かどうかによらない）", sp.simplify(gl.subs(c, 1) - gl.subs(c, 0) - (sp.Rational(5, 2) * qq - f)) == 0)
check("総合2 (7) 数値：0.0053、×9.8 で 0.052 m/s²（測った差 9.83 − 9.78 = 0.05）。そのうち遠心力の分 q は約 65%",
      near(2.5 * qe - fe, 0.0053, 1e-2) and near(9.8 * (2.5 * qe - fe), 0.052, 1e-2) and near(9.83 - 9.78, 0.05) and near(qe / (2.5 * qe - fe), 0.65, 1e-2))

# ══ 目安の時間と、節の網羅 ═════════════════════════════════
kih = {1: (15, [1]), 2: (15, [2]), 3: (15, [3]), 4: (15, [4]), 5: (15, [5]), 6: (20, [6]), 7: (15, [7]), 8: (15, [8]), 9: (20, [8, 9]), 10: (20, [8, 10])}
hyo = {1: (30, [1, 2]), 2: (35, [1, 3]), 3: (35, [2]), 4: (35, [2, 3]), 5: (30, [4, 5]), 6: (35, [5, 7]), 7: (35, [8, 9]), 8: (30, [9])}
hat = {1: (70, [1, 2, 4]), 2: (70, [2, 3]), 3: (75, [5, 8, 9]), 4: (80, [8, 9]), 5: (60, [7, 8, 10])}
sog = {1: (110, [1, 2, 3, 6, 7, 8, 9, 10]), 2: (110, [6, 8, 9, 10])}
tot = [sum(v[0] for v in d.values()) for d in (kih, hyo, hat, sog)]
check(f"目安の合計（分）：基本 {tot[0]}、標準 {tot[1]}、発展 {tot[2]}、総合 {tot[3]}、全部で {sum(tot)}", tot == [165, 265, 355, 220] and sum(tot) == 1005)
cnt = [sum(s_ in v[1] for d in (kih, hyo, hat, sog) for v in d.values()) for s_ in range(1, 11)]
base = [sum(s_ in v[1] for d in (kih, hyo) for v in d.values()) for s_ in range(1, 11)]
check(f"節ごとの問題の数 {cnt}（うち基本か標準 {base}）", cnt == [5, 7, 5, 3, 4, 3, 4, 9, 7, 4] and base == [3, 4, 3, 2, 3, 1, 2, 4, 3, 1] and min(cnt) >= 2)
path = [kih[4], kih[5], kih[7], kih[9], hyo[1], hyo[3], hyo[5], hat[5], sog[1]]
check("時間がないときの道すじは9問・330分で、全部の節を通る", sum(v[0] for v in path) == 330 and set(sum((v[1] for v in path), [])) == set(range(1, 11)))

# ══ 読み物 第26巻 の数値 ═══════════════════════════════════
check("読み物 第1章：n = 10 で sinh 10/100 ≈ 110", near(math.sinh(10) / 100, 110, 2e-3))
check("読み物 第2章：鉄 30 cm で τ1 ≈ 456 s（8分ほど）、中央 0.47U0、n = 3 は9倍の速さ、10σ で 2e-22 倍、水の熱 1 cm に約 360 s、砂糖 1e5 s",
      near(0.09 / (pi**2 * 2e-5), 456, 1e-3) and near(4 / pi * math.exp(-1), 0.47, 5e-3) and near(math.exp(-50), 2e-22, 5e-2) and near(1e-4 / (2 * 1.4e-7), 360, 1e-2) and near(1e-4 / 1e-9, 1e5))
check("読み物 第3章：e^{-π} ≈ 0.043、e^{-3π} ≈ 8e-5、正方形の中心は 1/4、円の4分の1だけ V0 なら中心 V0/4",
      near(math.exp(-pi), 0.043, 6e-3) and near(math.exp(-3 * pi), 8e-5, 1e-2)
      and near(4 / pi * sum((-1) ** j / (2 * j + 1) * math.sinh((2 * j + 1) * pi / 2) / math.sinh((2 * j + 1) * pi) for j in range(20)), 0.25, 1e-9) and near(quad(lambda q: 0 * q + 1, 0, pi / 2) / (2 * pi), 0.25))
check("読み物 第4章：P2 の0は 54.7° と 125.3°、∇²(z²) = 2", near(180 - math.degrees(math.acos(1 / math.sqrt(3))), 125.3, 1e-3) and sp.diff(z**2, z, 2) == 2)
check("読み物 第5章：4重極の次の項は r = 10d で1%", near((1 / 10) ** 2, 0.01))
eqs = {"1章": 1, "2章": 3, "3章": 2, "4章": 3, "5章": 2}
check("読み物：別行の式は合わせて11本、1章に3本まで", sum(eqs.values()) == 11 and max(eqs.values()) <= 3)

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
