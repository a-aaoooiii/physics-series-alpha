#!/usr/bin/env python3
"""第25巻 第3節「正則関数」の検算（審査記録 v25-sec03.md の指摘を直したときの式と数値）。
使い方: python3 -B ja/volumes/v25/checks/check_sec03.py   （すべて OK なら終了コード 0）

check_v25.py と同じ書き方で、OK/NG を1行ずつ出す。本文・図・確認問題・別冊の式のほか、
定義と条件を直した根拠にした反例（審査記録の反例 A〜C）も確かめる。"""
import sympy as sp

x, y = sp.symbols("x y", real=True)
z = sp.symbols("z")
dx, dy, t, eps = sp.symbols("Delta_x Delta_y t epsilon", real=True)
al = sp.symbols("alpha", real=True)
I, pi = sp.I, sp.pi
ok = True


def check(name, cond):
    global ok
    res = bool(cond) if isinstance(cond, bool) else bool(sp.simplify(cond))
    print(("OK  " if res else "NG  ") + name)
    ok &= res


def eq(a, b):
    d = sp.simplify(sp.expand(sp.sympify(a) - sp.sympify(b)))
    if d == 0:
        return True
    if not d.free_symbols:
        return abs(complex(sp.N(d, 30))) < 1e-25
    return False


def u_v(f):
    e = sp.expand(sp.sympify(f).subs(z, x + I * y), complex=True)
    return sp.simplify(sp.re(e)), sp.simplify(sp.im(e))


def jac(u, v):
    return sp.Matrix([[sp.diff(u, x), sp.diff(u, y)], [sp.diff(v, x), sp.diff(v, y)]])


# ── 定義と2つの例題 ─────────────────────────────
z0, h = sp.symbols("z_0 h")
check("例題 z² の差の比 = 2z0 + h", eq(sp.cancel(((z0 + h) ** 2 - z0**2) / h), 2 * z0 + h))
hh = eps * sp.exp(I * al)
check("例題 z̄ の差の比 h̄/h = e^(−2iα)", eq(sp.simplify(sp.conjugate(hh) / hh), sp.exp(-2 * I * al)))
check("例題 z̄：共役は偏角の符号を変える（h̄ = εe^(−iα)）", eq(sp.conjugate(hh), eps * sp.exp(-I * al)))
check("例題 z̄：α = 0 で 1、α = π/2 で e^(−iπ) = −1", eq(sp.exp(-2 * I * 0), 1) and eq(sp.exp(-2 * I * pi / 2), -1))

# ── ステップ1〜3 と定理（一般の u, v で、偏導関数を文字に置きかえて） ──
ux, uy, vx, vy = sp.symbols("u_x u_y v_x v_y", real=True)
f_re = ux + I * vx                       # ステップ1：実軸の向き
f_im = (uy + I * vy) / I                 # ステップ2：虚軸の向き（差の比の分母が iΔy）
check("ステップ2 1/i = −i", eq(1 / I, -I))
check("ステップ2 (1/i)(u_y + i v_y) = v_y − i u_y", eq(sp.expand(f_im), vy - I * uy))
d = sp.expand(f_re - f_im)
check("ステップ3 実部どうし：u_x = v_y、虚部どうし：v_x = −u_y（つまり u_y = −v_x）",
      eq(sp.re(d), ux - vy) and eq(sp.im(d), vx + uy))
# 式を読む：∂f/∂y = i ∂f/∂x の実部・虚部が2つの関係式
fx, fy = ux + I * vx, uy + I * vy
dd = sp.expand(fy - I * fx)
check("式を読む ∂f/∂y − i∂f/∂x の実部 = u_y + v_x、虚部 = v_y − u_x", eq(sp.re(dd), uy + vx) and eq(sp.im(dd), vy - ux))
u, v = u_v(I * z)
check("式を読む（符号） iz：u = −y、v = x、u_y = −1、v_x = 1", eq(u, -y) and eq(v, x) and sp.diff(u, y) == -1 and sp.diff(v, x) == 1)
u, v = u_v(sp.conjugate(z))
check("式を読む（符号） z̄：u_x = 1、v_y = −1 で1つ目の式が破れる", sp.diff(u, x) == 1 and sp.diff(v, y) == -1)
u, v = u_v(z**2)
check("式を読む（確かめ） z²：u_x = 2x = v_y、u_y = −2y = −v_x",
      eq(sp.diff(u, x), 2 * x) and eq(sp.diff(v, y), 2 * x) and eq(sp.diff(u, y), -2 * y) and eq(-sp.diff(v, x), -2 * y))
check("式を読む（確かめ） z²：f' = u_x + i v_x = 2z", eq(sp.diff(u, x) + I * sp.diff(v, x), 2 * (x + I * y)))

# ── ステップ4（逆向き） ─────────────────────────
coef_dy = uy + I * vy
coef_dy_cr = coef_dy.subs({uy: -vx, vy: ux})
check("ステップ4 Δy の係数 −v_x + i u_x = i(u_x + i v_x)", eq(coef_dy_cr, I * (ux + I * vx)))
A = ux + I * vx
check("ステップ4 Δf の1次の部分 = A(Δx + iΔy)", eq(sp.expand(A * dx + coef_dy_cr * dy), sp.expand(A * (dx + I * dy))))
check("ステップ4 |h| = √((Δx)² + (Δy)²)", eq(sp.Abs(dx + I * dy), sp.sqrt(dx**2 + dy**2)))

# ── 微分の規則と、いくつかの例 ──────────────────
nn = sp.symbols("n", positive=True, integer=True)
check("規則 (z^n)' = n z^(n−1)（n = 1〜6 を積の規則のくり返しで）",
      all(eq(sp.diff(z**k, z), k * z ** (k - 1)) for k in range(1, 7)))
check("規則 (1/z)' = (0·z − 1·1)/z² = −1/z²（商の規則）", eq((0 * z - 1 * 1) / z**2, sp.diff(1 / z, z)))
u, v = u_v(sp.exp(z))
check("例題 e^z：u = e^x cos y、v = e^x sin y", eq(u, sp.exp(x) * sp.cos(y)) and eq(v, sp.exp(x) * sp.sin(y)))
check("例題 e^z：4つの偏導関数", eq(sp.diff(u, x), sp.exp(x) * sp.cos(y)) and eq(sp.diff(v, y), sp.exp(x) * sp.cos(y))
      and eq(sp.diff(u, y), -sp.exp(x) * sp.sin(y)) and eq(sp.diff(v, x), sp.exp(x) * sp.sin(y)))
check("例題 e^z：(e^z)' = u_x + i v_x = e^z", eq(sp.diff(u, x) + I * sp.diff(v, x), sp.exp(x) * (sp.cos(y) + I * sp.sin(y))))
u, v = x**2 + y**2, sp.Integer(0)
check("|z|²：関係式は 2x = 0 と 2y = 0（u_x − v_y = 2x、u_y + v_x = 2y）", eq(sp.diff(u, x) - sp.diff(v, y), 2 * x) and eq(sp.diff(u, y) + sp.diff(v, x), 2 * y))
check("|z|²：関係式が成り立つのは原点だけ", sp.solve([2 * x, 2 * y], [x, y]) == {x: 0, y: 0})
check("|z|²：原点での差の比 |h|²/h = h̄（→ 0）", eq(sp.simplify((hh * sp.conjugate(hh)) / hh), sp.conjugate(hh)))
# よくある誤解：実部が同じ2つの正則関数の差 f1 − f2 = 0 + i w（実部0）。関係式から w_x = w_y = 0
w = sp.Function("w")(x, y)
cr_u0 = [sp.Eq(0, sp.diff(w, y)), sp.Eq(0, -sp.diff(w, x))]   # u_x = v_y、u_y = −v_x に u = 0、v = w を入れる
check("よくある誤解：実部0なら関係式から ∂w/∂y = 0、∂w/∂x = 0", cr_u0[0].rhs == sp.diff(w, y) and cr_u0[1].rhs == -sp.diff(w, x))

# ── 意味：すぐそばでは、回転と拡大 ────────────────
p, q = sp.symbols("p q", real=True)
J = sp.Matrix([[ux, uy], [vx, vy]]).subs({uy: -vx, vy: ux}).subs({ux: p, vx: q})
check("ヤコビ行列は関係式で (p −q; q p)（p = u_x、q = v_x）", J == sp.Matrix([[p, -q], [q, p]]))
prod = sp.expand((p + I * q) * (dx + I * dy))
check("(p −q; q p)(Δx; Δy) は (p + iq)(Δx + iΔy) の実部・虚部", list(J * sp.Matrix([dx, dy])) == [sp.re(prod), sp.im(prod)])
check("ヤコビ行列の行列式 = p² + q² = |p + iq|²（面積は |f'|² 倍）", eq(J.det(), p**2 + q**2) and eq(sp.Abs(p + I * q) ** 2, p**2 + q**2))
u, v = u_v(sp.conjugate(z))
check("z̄ のヤコビ行列は (1 0; 0 −1)（裏返し：行列式 −1）", jac(u, v) == sp.Matrix([[1, 0], [0, -1]]) and jac(u, v).det() == -1)
# 図3.2：(b) の橙の辺は青の辺を +90° 回したもの。(c) は橙が青の右側（外積の z 成分が負）
a, th = sp.Rational(155, 100), 35 * pi / 180
pa = sp.Matrix([a * sp.cos(th), a * sp.sin(th)])
pb = sp.Matrix([-a * sp.sin(th), a * sp.cos(th)])
check("図3.2(b) 橙 = 青を 90° 左へ回したもの", sp.simplify(pb - sp.Matrix([[0, -1], [1, 0]]) * pa) == sp.zeros(2, 1))
check("図3.2(b) 正方形のいちばん上の高さ a(sin35° + cos35°) は 2.25 より低い（見えない枠に収まる）",
      float(a * (sp.sin(th) + sp.cos(th))) < 2.25)
check("図3.2(c) 青 (1.15, 0)、橙 (0, −1.15)：外積の z 成分が負（橙が青の右側）", sp.Rational(115, 100) * (-sp.Rational(115, 100)) - 0 < 0)
# 重大2：z² の導関数 2z は、図2.1 の交点 a + ib（a = 0.5, 1, 1.4、b = 0.5, 1）では 0 でない
check("図2.1 の6つの交点で (z²)' = 2z ≠ 0", all(2 * (sp.nsimplify(aa) + I * sp.nsimplify(bb)) != 0 for aa in (0.5, 1, 1.4) for bb in (0.5, 1)))
check("z² の原点：(z²)' = 0", sp.diff(z**2, z).subs(z, 0) == 0)
check("z² の原点：実軸の一歩 t → t²、虚軸の一歩 it → −t²（直角が 180° に開く）",
      eq((t) ** 2, t**2) and eq((I * t) ** 2, -t**2))
check("z² の原点：偏角は2倍（(re^(iθ))² = r²e^(2iθ)）", eq((eps * sp.exp(I * al)) ** 2, eps**2 * sp.exp(2 * I * al)))

# ── 確認問題 ───────────────────────────────────
u, v = u_v(z**3)
check("3.1(1) u = x³ − 3xy²、v = 3x²y − y³", eq(u, x**3 - 3 * x * y**2) and eq(v, 3 * x**2 * y - y**3))
check("3.1(1) 関係式がどこでも成り立つ", eq(sp.diff(u, x) - sp.diff(v, y), 0) and eq(sp.diff(u, y) + sp.diff(v, x), 0))
check("3.1(1) f' = u_x + i v_x = 3z²", eq(sp.diff(u, x) + I * sp.diff(v, x), 3 * (x + I * y) ** 2))
J1 = jac(u, v).subs({x: 1, y: 1})
check("3.1(2) 点 1 + i のヤコビ行列 (0 −6; 6 0)", J1 == sp.Matrix([[0, -6], [6, 0]]))
check("3.1(2) p + iq = 6i = 3(1 + i)²", eq(J1[0, 0] + I * J1[1, 0], 6 * I) and eq(3 * (1 + I) ** 2, 6 * I))
check("3.1(2) |6i| = 6、偏角 π/2（90° 回して6倍）", sp.Abs(6 * I) == 6 and sp.arg(6 * I) == pi / 2)
f32 = x**2 + y**2 + 2 * I * x * y
F32 = sp.Lambda((x, y), f32)
q_re = sp.cancel((F32(dx, 1) - F32(0, 1)) / dx)
q_im = sp.cancel((F32(0, 1 + dy) - F32(0, 1)) / (I * dy))
check("3.2(1) 点 i、実軸の向き：差の比 Δx + 2i → 2i", eq(q_re, dx + 2 * I) and eq(sp.limit(q_re, dx, 0), 2 * I))
check("3.2(1) 点 i、虚軸の向き：差の比 −i(2 + Δy) → −2i", eq(q_im, -I * (2 + dy)) and eq(sp.limit(q_im, dy, 0), -2 * I))
u, v = x**2 + y**2, 2 * x * y
check("3.2(1) u_x = v_y（2x = 2x）はどこでも成り立つ", eq(sp.diff(u, x) - sp.diff(v, y), 0))
check("3.2(1) u_y = −v_x（2y = −2y）は y = 0 だけ", sp.solve(sp.Eq(sp.diff(u, y), -sp.diff(v, x)), y) == [0])
check("3.2(1) 実軸の上の導関数 u_x + i v_x = 2x", eq((sp.diff(u, x) + I * sp.diff(v, x)).subs(y, 0), 2 * x))
check("3.2(1) 点 i（y = 1）では u_y = 2、−v_x = −2 で2つ目の関係式が破れる",
      sp.diff(u, y).subs({x: 0, y: 1}) == 2 and -sp.diff(v, x).subs({x: 0, y: 1}) == -2)
u, v = u_v(1 / z)
r2 = x**2 + y**2
check("3.2(2) u = x/(x² + y²)、v = −y/(x² + y²)", eq(u, x / r2) and eq(v, -y / r2))
check("3.2(2) u_x = v_y = (y² − x²)/r⁴", eq(sp.diff(u, x), (y**2 - x**2) / r2**2) and eq(sp.diff(v, y), (y**2 - x**2) / r2**2))
check("3.2(2) u_y = −2xy/r⁴、v_x = 2xy/r⁴", eq(sp.diff(u, y), -2 * x * y / r2**2) and eq(sp.diff(v, x), 2 * x * y / r2**2))
check("3.2(2) (x − iy)² = x² − y² − 2ixy", eq(sp.expand((x - I * y) ** 2), x**2 - y**2 - 2 * I * x * y))
check("3.2(2) f' = (y² − x² + 2ixy)/r⁴ = −1/z²", eq((y**2 - x**2 + 2 * I * x * y) / r2**2, -1 / (x + I * y) ** 2))
check("3.2(2) r² = z z̄", eq((x + I * y) * (x - I * y), r2))
vv = sp.Integer(0)
uu = sp.Function("u")(x, y)
check("3.3 v = 0 なら関係式から u_x = v_y = 0、u_y = −v_x = 0", sp.diff(vv, y) == 0 and -sp.diff(vv, x) == 0)

# ── 指摘の根拠にした反例（本文には入れない） ─────────
# 反例A：まっすぐ近づくどの向きでも同じ値なのに、曲がって近づくと値が変わる
G = x**2 * y / (x**4 + y**2)
m = sp.symbols("m", real=True)
check("反例A：直線 y = mx に沿って G → 0", sp.limit(G.subs(y, m * x), x, 0) == 0)
check("反例A：虚軸（x = 0）に沿って G = 0", sp.simplify(G.subs(x, 0)) == 0)
check("反例A：放物線 y = x² に沿って G = 1/2", sp.simplify(G.subs(y, x**2)) == sp.Rational(1, 2))
g = t + I * t**2   # g(z) = z + iz² の実軸の向き h = t での値
check("反例A：g(z) = z + iz² の g(t) は放物線 y = x² の上（x = t、y = t²）", eq(sp.re(g), t) and eq(sp.im(g), t**2))
# f(w) = w G(w) なら f(g(t))/t = (g(t)/t) G(g(t)) → 1 · 1/2
check("反例A：f(g(t))/t → 1/2（規則どおりなら f'(0)g'(0) = 0）",
      eq(sp.limit(sp.simplify((g / t) * G.subs({x: t, y: t**2})), t, 0), sp.Rational(1, 2)))
# 反例B：1点で関係式を満たしても微分できない：f = z⁵/|z|⁴
fB = (x + I * y) ** 5 / (x**2 + y**2) ** 2
uB, vB = sp.re(sp.expand(fB, complex=True)), sp.im(sp.expand(fB, complex=True))
uBx = sp.limit(sp.simplify(uB.subs(y, 0) / x), x, 0)
vBy = sp.limit(sp.simplify(vB.subs(x, 0) / y), y, 0)
uBy = sp.limit(sp.simplify(uB.subs(x, 0) / y), y, 0)
vBx = sp.limit(sp.simplify(vB.subs(y, 0) / x), x, 0)
check("反例B：原点で u_x = v_y = 1、u_y = −v_x = 0（関係式を満たす）", uBx == 1 and vBy == 1 and uBy == 0 and vBx == 0)
check("反例B：f(h)/h = e^(4iα)（向きで値が違う）", eq(sp.simplify((hh**5 / (eps**4)) / hh), sp.exp(4 * I * al)))

print("すべて OK" if ok else "NG があります")
raise SystemExit(0 if ok else 1)
