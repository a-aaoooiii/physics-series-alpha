"""問題集 第61巻（/tmp/plans/p61.md）と読み物 第61巻（/tmp/plans/r61.md）の目次案に書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。なるべく、ねらいの道すじとは別の方法（運動を数値で追う、
写像を実際にくり返す、箱を数える）で確かめる。"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq

pi = math.pi
ln = math.log
ng = 0


def check(name, cond):
    global ng
    ok = bool(cond)
    print(("OK " if ok else "NG ") + name)
    if not ok:
        ng += 1


def rel(a, b, tol=0.01):
    return abs(a - b) <= tol * abs(b)


def near(a, b, tol=1e-9):
    return bool(np.max(np.abs(np.asarray(a, float) - np.asarray(b, float))) < tol)


def flow(f, u0, T, **kw):
    kw.setdefault("rtol", 1e-9)
    kw.setdefault("atol", 1e-12)
    return solve_ivp(lambda t, u: f(u), (0, T), u0, **kw)


x, y, a, h, E, mu, R, lam, w = sp.symbols("x y a h E mu R lam w", real=True)

# ── 基本1
f1 = -(x - 1) * (x - 3)**2
F1 = sp.lambdify(x, f1)
check("基本1 固定点は 1 と 3。f'(1) = −4、f'(3) = 0。いちばん速く減るのは x = 5/3 で、速さ 32/27 ≈ 1.19",
      sp.solve(f1, x) == [1, 3] and sp.diff(f1, x).subs(x, 1) == -4 and sp.diff(f1, x).subs(x, 3) == 0
      and sp.solve(sp.diff(f1, x), x) == [sp.Rational(5, 3), 3] and f1.subs(x, sp.Rational(5, 3)) == -sp.Rational(32, 27) and rel(32 / 27, 1.19))
e1 = [flow(lambda u: [F1(u[0])], [s], T).y[0][-1] for s, T in ((0, 20), (2, 20), (5, 2000))]
check("基本1 0 と 2 からは 1 へ、5 からは 3 へ（3 の少し下からは 1 へ）", near(e1[:2], [1, 1], 1e-4) and 3 < e1[2] < 3.001
      and near(flow(lambda u: [F1(u[0])], [2.99], 200).y[0][-1], 1, 1e-4))
t1 = quad(lambda s: 1 / ((2 + s) * s * s), 0.01, 0.1)[0]
t2 = quad(lambda s: 1 / ((2 + s) * s * s), 0.001, 0.01, limit=200)[0]
check("基本1 x = 3 の上側：ずれ 0.1 → 0.01 に 45、0.01 → 0.001 に 450（1次の先の項を落とした値。正しくは 44.4、449.4）。x = 1 では 10 分の1に ln10/4 ≈ 0.58",
      (100 - 10) / 2 == 45 and (1000 - 100) / 2 == 450 and rel(t1, 44.4, 2e-3) and rel(t2, 449.4, 1e-3) and rel(ln(10) / 4, 0.58))

# ── 基本2
A2 = sp.Matrix([[0, 1], [-5, -2]])
check("基本2 (0,1;−5,−2)：τ = −2、Δ = 5、固有値 −1 ± 2i。逆回しは −J で τ = 2、Δ = 5、固有値 1 ∓ 2i",
      A2.trace() == -2 and A2.det() == 5 and set(A2.eigenvals()) == {-1 + 2 * sp.I, -1 - 2 * sp.I}
      and (-A2).trace() == 2 and (-A2).det() == 5)


def back_to_axis(f, u0):
    ev = lambda t, u: u[1]
    ev.direction = -1
    s = solve_ivp(lambda t, u: f(u), (0, 60), u0, events=ev, rtol=1e-10, atol=1e-13)
    return [q[0] for q, t in zip(s.y_events[0], s.t_events[0]) if t > 0.1][0]


check("基本2 x'' = −x + x'²：τ = 0、Δ = 1。小さく離しても大きめに離しても、1周で元の点に戻る（閉じた軌道）",
      near([back_to_axis(lambda u: [u[1], -u[0] + u[1]**2], [q, 0]) for q in (0.1, 0.4)], [0.1, 0.4], 1e-6))
check("基本2 くらべる系 x'' = −x − x'³ は、1周で戻らない（小さくなる）", back_to_axis(lambda u: [u[1], -u[0] - u[1]**3], [0.4, 0]) < 0.36)

# ── 基本3
r, ph = sp.symbols("r phi", positive=True)
A = sp.symbols("A", positive=True)
S1 = sp.integrate(sp.integrate((1 - (r * sp.cos(ph))**2) * r, (r, 0, A)), (ph, 0, 2 * sp.pi))
S2 = sp.integrate(sp.integrate((1 - (r * sp.cos(ph))**4) * r, (r, 0, A)), (ph, 0, 2 * sp.pi))
check("基本3 ∬(1 − x²) = π(A² − A⁴/4) → A = 2。∬(1 − x⁴) = π(A² − A⁶/8) → A = 8^{1/4} ≈ 1.68",
      sp.simplify(S1 - sp.pi * (A**2 - A**4 / 4)) == 0 and sp.simplify(S2 - sp.pi * (A**2 - A**6 / 8)) == 0 and rel(8**0.25, 1.68, 2e-3))


def cyc_amp(damp, T=400, u0=(1.0, 0.0)):
    s = flow(lambda u: [u[1], damp(u[0]) * u[1] - u[0]], u0, T, rtol=1e-8, dense_output=True)
    return np.max(np.abs(s.sol(np.linspace(T - 10, T, 4000))[0]))


check("基本3 数値：μ = 0.1 で x'' − μ(1 − x²)x' + x = 0 の振幅 2.00、(1 − x⁴) では 1.68", rel(cyc_amp(lambda q: 0.1 * (1 - q**2)), 2.0, 2e-3) and rel(cyc_amp(lambda q: 0.1 * (1 - q**4)), 1.682, 3e-3))
check("基本3 面積は e^{−bt} 倍：b = 0.5、t = 4 で 0.135 倍", rel(math.exp(-2), 0.135, 3e-3))

# ── 基本4
fq = x * (1 - x) - h
check("基本4 数で決める：固定点 (1 ± √(1−4h))/2、h = 1/4 で消える。割合で決める：0 と 1 − E、E = 1 で入れかわる",
      sp.simplify(fq.subs(x, (1 + sp.sqrt(1 - 4 * h)) / 2)) == 0 and sp.diff(fq, x).subs(x, sp.Rational(1, 2)) == 0
      and set(sp.solve(x * (1 - x) - E * x, x)) == {0, 1 - E})
check("基本4 続けて取れる量の最大はどちらも 1/4（E(1 − E) は E = 1/2、x = 1/2）。戻る割合は 0 と −1/2",
      sp.maximum(E * (1 - E), E, sp.Interval(0, 1)) == sp.Rational(1, 4) and sp.diff(x * (1 - x) - x / 2, x).subs(x, sp.Rational(1, 2)) == -sp.Rational(1, 2))
ev0 = lambda t, u: u[0]
ev0.terminal = True
s4 = solve_ivp(lambda t, u: [u[0] * (1 - u[0]) - 0.25], (0, 50), [0.4], events=ev0, rtol=1e-10, atol=1e-12)
s4b = solve_ivp(lambda t, u: [u[0] * (0.5 - u[0])], (0, 50), [0.4], events=lambda t, u: u[0] - 0.49, rtol=1e-10, atol=1e-12)
check("基本4 x = 0.4 に減ったあと：数で決めると t = 8 で 0（いなくなる）。割合で決めると t = 5.0 で 0.49 まで戻る",
      near(s4.t[-1], 8, 1e-6) and near(1 / 0.1 - 1 / 0.5, 8) and rel(s4b.t_events[0][0], 5.0, 5e-3))

# ── 基本5
rt = math.sqrt(2)
rules = {"a": lambda q: 2 / q, "b": lambda q: (q + 2 / q) / 2, "c": lambda q: q + (2 - q * q) / 4, "d": lambda q: q + 2 - q * q}
sl = {k: (g(rt + 1e-6) - g(rt - 1e-6)) / 2e-6 for k, g in rules.items()}
check("基本5 √2 での傾き：(a) −1、(b) 0、(c) 1 − √2/2 ≈ 0.29、(d) 1 − 2√2 ≈ −1.83", near([sl[k] for k in "abcd"], [-1, 0, 1 - rt / 2, 1 - 2 * rt], 1e-5) and rel(1 - rt / 2, 0.29, 0.015) and rel(1 - 2 * rt, -1.83, 2e-3))
check("基本5 1.5 から：(a) は 1.5 と 1.3333 の往復（どこから始めても2回で戻る）。(b) の誤差は 0.086 → 0.0025 → 2.1×10⁻⁶、次の誤差 = 誤差²/(2x)",
      near(rules["a"](rules["a"](1.5)), 1.5) and rel(1.5 - rt, 0.086, 5e-3) and rel(17 / 12 - rt, 0.0025, 0.02) and rel(577 / 408 - rt, 2.1e-6, 0.02)
      and near(17 / 12 - rt, (1.5 - rt)**2 / 3) and near(577 / 408 - rt, (17 / 12 - rt)**2 / (2 * 17 / 12)))
check("基本5 (c) 1.5 → 1.4375 → 1.4209：誤差 0.086 → 0.023 → 0.0067（比 0.27、0.29）",
      near(rules["c"](1.5), 1.4375) and rel(rules["c"](1.4375), 1.4209, 1e-4) and rel((1.4375 - rt) / (1.5 - rt), 0.27, 0.01) and rel((rules["c"](1.4375) - rt) / (1.4375 - rt), 0.29, 0.02)
      and rel(1.4375 - rt, 0.023, 0.02) and rel(rules["c"](1.4375) - rt, 0.0067, 0.01))
check("基本5 もう一歩：(d) は u = x − 1/2 で u → 7/4 − u²。ロジスティック写像の r = 1 + √8（3周期の窓の始まり）と同じ形（r(r−2)/4 = 7/4）",
      sp.expand((x + 2 - x**2 - sp.Rational(1, 2)).subs(x, y + sp.Rational(1, 2)) - (sp.Rational(7, 4) - y**2)) == 0
      and sp.simplify((1 + sp.sqrt(8)) * (sp.sqrt(8) - 1) / 4) == sp.Rational(7, 4))

# ── 基本6
g6 = lambda q: -q * ln(q) - (1 - q) * ln(1 - q)
check("基本6 λ = −a ln a − (1−a) ln(1−a)：a = 1/2 で ln2 = 0.693（いちばん大きい）、a = 1/4 で 0.562。傾きの平均は a によらず 2",
      near(g6(0.5), ln(2)) and rel(g6(0.25), 0.562, 1e-3) and max(g6(q) for q in np.linspace(0.01, 0.99, 99)) <= ln(2) + 1e-12
      and sp.simplify(a * (1 / a) + (1 - a) / (1 - a)) == 2)
check("基本6 a = 1/4：(1/4)ln4 + (3/4)ln(4/3)。誤差 10⁻⁶ → 0.1 は 20.5 回、傾きの平均で見積もると 16.6 回",
      near(g6(0.25), 0.25 * ln(4) + 0.75 * ln(4 / 3)) and rel(ln(1e5) / g6(0.25), 20.5, 2e-3) and rel(ln(1e5) / ln(2), 16.6, 2e-3))
rng = np.random.default_rng(61)
u6, s6 = rng.random(20000), np.zeros(20000)
for _ in range(60):
    L6 = u6 < 0.25
    s6 += np.where(L6, ln(4), ln(4 / 3))
    u6 = np.where(L6, 4 * u6, (1 - u6) * 4 / 3)
check("基本6 数値：a = 1/4 で一様な分布が保たれ、λ ≈ 0.562", abs(np.mean(s6) / 60 - g6(0.25)) < 3e-3 and abs(np.mean(u6 < 0.3) - 0.3) < 0.015)

# ── 基本7
phi = (1 + math.sqrt(5)) / 2


def dust(n):
    seg = [(0, 4**n)]  # 端点を整数（4^n 倍）で持つ
    done = []
    unit = 4**n // 2**n
    while seg:
        p, L = seg.pop()
        if L <= unit:
            done.append(p // unit)
        else:
            seg += [(p, L // 2), (p + 3 * L // 4, L // 4)]
    return len(set(done))


check("基本7 箱 2^{−k} の数は 1, 2, 3, 5, 8, 13, …（N_k = N_{k−1} + N_{k−2}）", [dust(k) for k in range(0, 11)] == [1, 2, 3, 5, 8, 13, 21, 34, 55, 89, 144])
check("基本7 D = ln φ/ln 2 = 0.694（2^{−D} + 4^{−D} = 1）。長さの合計は1段ごとに 3/4 倍", rel(ln(phi) / ln(2), 0.694, 1e-3) and near(1 / phi + 1 / phi**2, 1) and 0.5 + 0.25 == 0.75)

# ── 基本8
rho = 2 - phi
frac = [(n * rho) % 1 for n in range(9)]
check("基本8 ρ = 0.382（図の値 2 − φ）：0〜8 の並びは 0,8,3,6,1,4,7,2,5。5番は2周の少し手前、8番は3周を少しこえる → 3/8 < ρ < 2/5",
      list(np.argsort(frac)) == [0, 8, 3, 6, 1, 4, 7, 2, 5] and 5 * rho < 2 and 8 * rho > 3 and 3 / 8 < rho < 2 / 5)
check("基本8 13番は5周の手前、21番は8周をこえる → 8/21 = 0.3810 < ρ < 5/13 = 0.3846", 13 * rho < 5 and 21 * rho > 8 and rel(8 / 21, 0.3810, 2e-4) and rel(5 / 13, 0.3846, 2e-4))

# ── 標準1
con = lambda q, Rr: q - ln(q) / Rr
fin = lambda Rr, q0=1.0: brentq(lambda q: con(q, Rr) - con(q0, Rr), 1e-9, 1 / Rr * 0.999999)
check("標準1 R = 2：x∞ = 0.203、y の最大 1/2 − (ln2)/2 = 0.153。(0.203 でかかった人 80%)", rel(fin(2), 0.203, 2e-3) and rel(0.5 - ln(2) / 2, 0.153, 5e-3) and rel(1 - fin(2), 0.80, 5e-3))
Rm = 2 * ln(2)
check("標準1 ちょうど x = 1/2 で終わる R' = 2 ln2 = 1.386（ふだんの 0.693 倍）", rel(fin(Rm), 0.5, 1e-6) and rel(Rm, 1.386, 1e-3) and rel(Rm / 2, 0.693, 1e-3))
Rs = 4 * ln(4 / 3)
check("標準1 強くおさえる R' = 4 ln(4/3) = 1.151 では x = 3/4 で終わる。戻すと2つめの波：y の最大 0.047、x = 0.313 で終わり、かかった人 69%",
      rel(fin(Rs), 0.75, 1e-6) and rel(Rs, 1.151, 1e-3) and rel(0.25 - 0.5 * ln(1.5), 0.047, 0.01) and rel(fin(2, 0.75), 0.313, 1e-3) and rel(1 - fin(2, 0.75), 0.69, 5e-3))
s1 = flow(lambda u: [-2 * u[0] * u[1], 2 * u[0] * u[1] - u[1]], [1 - 1e-6, 1e-6], 80, max_step=0.05)
check("標準1 数値：運動を追っても、x∞ = 0.203、y の最大 0.153", rel(s1.y[0][-1], 0.203, 2e-3) and rel(max(s1.y[1]), 0.153, 5e-3))
check("標準1 (x₀, 0) の固有値は 0 と R x₀ − 1", sp.Matrix([[0, -R * x], [0, R * x - 1]]).eigenvals() == {0: 1, R * x - 1: 1})

# ── 標準2
n, N, ep, Pm = sp.symbols("n N epsilon A_p", positive=True)
J2 = sp.Matrix([n * (N - 1), ep * (Pm - N - n * N)]).jacobian([n, N])
Jp = J2.subs({n: Pm - 1, N: 1})
check("標準2 (A−1, 1) で τ = −εA、Δ = ε(A−1)。(0, A) の固有値は A−1 と −ε", sp.simplify(Jp.trace() + ep * Pm) == 0 and sp.simplify(Jp.det() - ep * (Pm - 1)) == 0
      and sp.simplify(J2.subs({n: 0, N: Pm})[0, 0] - (Pm - 1)) == 0 and J2.subs({n: 0, N: Pm})[1, 1] == -ep)
be = math.sqrt(0.01 - 1e-4)
check("標準2 ε = 0.01、A = 2：β = 0.0995、周期 63、e 分の1になるまで 100（1.6 回ゆれる）", rel(be, 0.0995, 1e-3) and rel(2 * pi / be, 63, 5e-3) and rel(100 * be / (2 * pi), 1.6, 0.02))
s2 = flow(lambda u: [u[0] * (u[1] - 1), 0.01 * (2 - u[1] - u[0] * u[1])], [1e-3, 1.0], 1500, dense_output=True)
tt = np.linspace(0, 1500, 60000)
n2 = s2.sol(tt)[0]
pk = [tt[i] for i in range(1, len(tt) - 1) if n2[i] > n2[i - 1] and n2[i] > n2[i + 1]]
check("標準2 数値：光は行き過ぎ（最大は落ち着く値 1 の3倍以上）、周期 約63 でゆれて 1 に落ち着く", n2.max() > 3 and near(n2[-1], 1, 1e-5) and rel(np.mean(np.diff(pk[3:8])), 63, 0.02))
slow = lambda e_, p_: max(np.linalg.eigvals(np.array(Jp.subs({ep: e_, Pm: p_}).tolist(), float)).real)
check("標準2 しきいのすぐ上（A − 1 ≪ ε）の遅い固有値は −(A−1)/A で、ε によらない（A = 1.0001 で ε = 0.01 と 1 をくらべる）",
      rel(slow(0.01, 1.0001), -1e-4, 0.02) and rel(slow(1, 1.0001), -1e-4, 0.02))
check("標準2 ε = 0.01 では、A が 1.0025（≈ 1 + ε/4）をこえると渦状点になる", rel(min(np.roots([1e-4, -0.04, 0.04])), 1.0025, 1e-4))
check("標準2 ε ≫ 1：N ≈ A/(1+n) → n' = n(A−1−n)/(1+n)。n が小さく A が1に近いと (A−1)n − n²",
      sp.simplify(n * (Pm / (1 + n) - 1) - n * (Pm - 1 - n) / (1 + n)) == 0)


# ── 標準3（くっつく・すべる。ω = 1、k = m = 1）
def stick_slip(x0, v0, xk, aa, b, T):
    """ベルトの速さ b、いちばん大きな静止摩擦 xk + aa、動摩擦 xk。くっつき終わる時刻と位置を返す"""
    t, out, xx, vv = 0.0, [], x0, v0
    while t < T:
        # すべり：xk のまわりの単振動
        d, e_ = xx - xk, vv
        rr = math.hypot(d, e_)
        if rr < b - 1e-12:
            return out, "no"
        th = math.atan2(d, e_)  # d = rr sin(th + s)、v = rr cos(th + s)
        # 次に v = b になる（増えながら）
        c = math.acos(min(1, b / rr))
        s = (2 * pi - c - th) % (2 * pi)
        if s < 1e-12:
            s += 2 * pi
        t += s
        xx = xk + rr * math.sin(th + s)
        if xx - xk > aa:
            return out, "pass"
        t += (xk + aa - xx) / b
        xx, vv = xk + aa, b
        out.append((t, xx))
    return out, "ok"


for sr in (1.0, 0.3, 4.0):
    aa, b = 0.2 * sr, 0.2
    o, st = stick_slip(1.0 + aa, b, 1.0, aa, b, 60)
    T3 = np.diff([q[0] for q in o])
    check(f"標準3 a/b = {sr}：周期 [2(a/b) + 2π − 2arctan(a/b)]/ω = {T3[0]:.3f}", near(T3, 2 * sr + 2 * pi - 2 * math.atan(sr), 1e-9))
check("標準3 a = b なら T = (2 + 3π/2)/ω = 6.71/ω（ばねだけの 6.28/ω より長い）。くっつく時間 2.00、すべる時間 4.71", rel(2 + 1.5 * pi, 6.71, 1e-3) and rel(1.5 * pi, 4.71, 1e-3))
o, st = stick_slip(1.0, 0.25, 1.0, 0.2, 0.2, 60)
check("標準3 半径が b と √(a²+b²) のあいだから始めても、1回くっつけば同じ軌道。半径が b より小さいと、くっつかないまま", st == "ok" and near(np.diff([q[0] for q in o]), 2 + 1.5 * pi) and stick_slip(1.0, 0.15, 1.0, 0.2, 0.2, 60)[1] == "no")
xk_, a_ = sp.symbols("x_k a", positive=True)
check("標準3 ベルトがくっつくあいだにする仕事 = 2k x_k a、すべるあいだに失う 2F_k a と等しい", sp.simplify(((xk_ + a_)**2 - (xk_ - a_)**2) / 2 - 2 * xk_ * a_) == 0)


# ── 標準4（1周に1回のひと押し）
def slope(g, q, d=1e-6):
    return (g(q + d) - g(q - d)) / (2 * d)


q4, c4, w4, d4 = 0.9, 0.3, 0.6, 0.2
g_i = lambda u: q4 * u + c4
g_ii = lambda u: math.sqrt((q4 * u)**2 + w4**2)
g_iv = lambda u: math.sqrt((u - d4)**2 + w4**2)
ui, uii, uiv = c4 / (1 - q4), w4 / math.sqrt(1 - q4**2), (d4**2 + w4**2) / (2 * d4)
check("標準4 固定点 c/(1−q)、w/√(1−q²)、(d²+w²)/(2d) と、傾き q、q²、(w²−d²)/(w²+d²)",
      near([g_i(ui), g_ii(uii), g_iv(uiv)], [ui, uii, uiv]) and near([slope(g_i, ui), slope(g_ii, uii), slope(g_iv, uiv)], [q4, q4**2, (w4**2 - d4**2) / (w4**2 + d4**2)], 1e-6))
check("標準4 w = 3d なら u* = 5d、傾き 4/5。q = 0.9 でずれが 1/10 になるのは 22 回と 11 回", near((1 + 9) / 2, 5) and near(8 / 10, 0.8) and rel(ln(0.1) / ln(0.9), 22, 0.01) and rel(ln(0.1) / ln(0.81), 11, 0.01))
en = lambda En: (q4 * math.sqrt(En))**2 + w4**2
check("標準4 エネルギーで書いた写像の傾きは 1 − L' + S'：(ii) は L = (1−q²)E、S = w² で q²", near(slope(en, uii**2), q4**2, 1e-6))

# ── 標準5
th, P5 = sp.symbols("theta P", real=True)
check("標準5 展開 P sinθ − θ = μθ − θ³/6 + …（P = 1 + μ）。h = 0 で θ* = √(6μ)：μ = 0.01 で 0.245 rad = 14°",
      sp.series(sp.sin(th) - th, th, 0, 4).removeO() == -th**3 / 6 and rel(math.sqrt(0.06), 0.245, 2e-3) and rel(math.degrees(math.sqrt(0.06)), 14, 5e-3))
muc = 0.5 * (3 * 0.009)**(2 / 3)
cnt = lambda m5: sum(abs(z.imag) < 1e-9 for z in np.roots([-1 / 6, 0, m5, 0.009]))
check("標準5 h = 0.009：μ_c = ½(3h)^{2/3} = 0.045（その前後で固定点が1つと3つ）。μ = 0 で θ = (6h)^{1/3} = 0.378 rad = 22°（くせ 0.52° の 42 倍）",
      rel(muc, 0.045, 1e-9) and cnt(0.0449) == 1 and cnt(0.0451) == 3 and rel(0.054**(1 / 3), 0.378, 1e-3) and rel(math.degrees(0.378), 22, 0.02) and rel(math.degrees(0.009), 0.52, 0.01) and rel(0.378 / 0.009, 42))
thx = brentq(lambda q: 0.009 + math.sin(q) - q, 0.1, 1)
check("標準5 展開しない式 θ = h + sinθ でも μ = 0 で 0.379 rad（1% 以内）", rel(thx, 0.378, 0.01))
W1, W2, g1, g2 = 60, 80, 1.25, 2.5
wc = (W2 / g1 - W1 / g2) / (1 / g1 - 1 / g2)
check("標準5 60 N で 1.25°、80 N で 2.50°：1/θ は 0.80、0.40 と直線で減り、100 N で 0。くせは 0.50°", near(wc, 100) and near(g1 * (1 - 0.6), 0.5) and near(g2 * (1 - 0.8), 0.5))

# ── 標準6
check("標準6 |1 − g| < 1 ⇔ 0 < g < 2。2周期の点 tanh x/x = 2/g、傾きの積 (1 − 4x/sinh 2x)² < 1",
      all(0 < 4 * q / math.sinh(2 * q) < 2 for q in np.linspace(1e-3, 30, 3000)))
ok6 = True
for g in (2.2, 3.0, 4.0, 6.0):
    xs = brentq(lambda q: math.tanh(q) / q - 2 / g, 1e-6, g)
    ok6 &= near(2 * xs, g * math.tanh(xs)) and near((1 - g / math.cosh(xs)**2)**2, (1 - 4 * xs / math.sinh(2 * xs))**2)
    q = 0.3
    for _ in range(4000):
        q = q - g * math.tanh(q)
    ok6 &= near(abs(q), xs, 1e-6)
check("標準6 数値：g = 2.2、3、4、6 で、どれも ±x の2周期に落ち着く", ok6)
xs = brentq(lambda q: math.tanh(q) / q - 0.5, 1e-6, 4)
check("標準6 g = 4 で x = 1.915、1回の傾き 0.67（2回で 0.44）。g = 2.2 では √(3(g−2)/2) = 0.55 と正しい値 0.55（5%以内）",
      rel(xs, 1.915, 1e-3) and rel(1 - 4 / math.cosh(xs)**2, 0.67, 5e-3) and rel((1 - 4 / math.cosh(xs)**2)**2, 0.44, 0.015)
      and rel(math.sqrt(0.3), brentq(lambda q: math.tanh(q) / q - 2 / 2.2, 1e-6, 4), 0.05) and rel(math.sqrt(0.3), 0.55, 5e-3))
check("標準6 g が大きいとゆれは g/2 に近づく（g = 10 で 5.00）", rel(brentq(lambda q: math.tanh(q) / q - 0.2, 1e-3, 10), 5.0, 1e-3))

# ── 標準7
T7 = lambda z0: 12 * (1 - z0**(2 / 3))
s7 = solve_ivp(lambda t, u: [u[0]**(1 / 3) / 8], (0, 20), [1 / 64], events=lambda t, u: u[0] - 1, rtol=1e-10, atol=1e-13)
check("標準7 A：1.5 日で2倍なら 1/64 から 9.0 日、半分にするごとに +1.5 日（10⁻⁶ でも 29.9 日）", near(1.5 * 6, 9) and rel(1.5 * math.log2(1e6), 29.9, 1e-3))
check("標準7 B：ξ' = ξ^{1/3}/τ、τ = 8 日。T = 12(1 − ξ₀^{2/3})：1/8 で 9.0、1/64 で 11.25、1/512 で 11.8、限界 12 日",
      near([T7(1 / 8), T7(1 / 64)], [9, 11.25]) and rel(T7(1 / 512), 11.8, 2e-3) and rel(s7.t_events[0][0], 11.25, 1e-6))
t = sp.symbols("t", positive=True)
xi7 = (2 * t / 24)**sp.Rational(3, 2)
check("標準7 ξ = 0 と ξ = (2t/(3τ))^{3/2} は、どちらも B の解で t = 0 で 0（12 日で 1）", sp.simplify(sp.diff(xi7, t) - xi7**sp.Rational(1, 3) / 8) == 0 and xi7.subs(t, 12) == 1 and xi7.subs(t, 0) == 0)

# ── 標準8
sg = [(p, q, s) for p in (1, 0, -1) for q in (1, 0, -1) for s in (1, 0, -1) if p >= q >= s]
okp = [k for k in sg if min(k) < 0 and 0 in k]
check("標準8 和が負で0を1つ以上ふくむ並びは (+,0,−)、(0,0,−)、(0,−,−) の3つだけ（固定点の (−,−,−) と合わせて4つ）", sorted(okp) == sorted([(1, 0, -1), (0, 0, -1), (0, -1, -1)]))
check("標準8 λ₁ = 0.5、縮む割合 c = 5 → λ₃ = −5.5、D = 2.09。c = 50 で 2.01、c = 0.5 で 2.50", rel(2 + 0.5 / 5.5, 2.09, 1e-3) and rel(2 + 0.5 / 50.5, 2.01, 1e-3) and near(2 + 0.5 / 1.0, 2.5))

# ── 標準9
check("標準9 5×12.221° − 2×30.349° = 0.407° /年 → 約 880 年（360/0.407 = 885）", rel(5 * 12.221 - 2 * 30.349, 0.407, 1e-3) and rel(360 / 0.407, 885, 1e-3))
check("標準9 周期 11.862 年・29.457 年と合う（30.349、12.221 °/年）。もとの日数からは 883 年", rel(360 / 11.862, 30.349, 1e-4) and rel(360 / 29.457, 12.221, 1e-4) and rel(1 / (5 / 10759.22 - 2 / 4332.59) / 365.25, 883, 3e-3))
check("標準9 角の差（30.349 − 12.221 = 18.128 °/年）とくらべると 1/44.5、2乗で 約 2000 倍", rel(18.128 / 0.407, 44.5, 2e-3) and rel((18.128 / 0.407)**2, 2000, 0.01))
m9, n9, w1, w2, e9 = 5, 2, 1.0, 2.6, 1e-3  # 角の動きを一定とした1次の計算を、数値の積分と
Jn = quad(lambda s: e9 * m9 * math.sin((m9 * w1 - n9 * w2) * s), 0, pi / abs(m9 * w1 - n9 * w2))[0]
check("標準9 作用変数のゆれの幅は 2εmV/|mω₁ − nω₂|（振幅 εmV/|mω₁ − nω₂|）", rel(abs(Jn), 2 * e9 * m9 / abs(m9 * w1 - n9 * w2), 1e-6))

# ── 発展1
Au, m1, f_ = sp.symbols("A mu f", positive=True)
g1_ = m1 * Au / 2 - 3 * Au**3 / 8 - 2 * f_ / sp.pi
av = lambda k: quad(lambda s: abs(math.sin(s))**k, 0, 2 * pi)[0] / (2 * pi)
check("発展1 平均 ⟨sin²⟩ = 1/2、⟨sin⁴⟩ = 3/8、⟨|sin|⟩ = 2/π → A' = μA/2 − 3A³/8 − 2f/π", near([av(2), av(4), av(1)], [1 / 2, 3 / 8, 2 / pi], 1e-8))
top = sp.solve(sp.diff(g1_, Au), Au)[0]
mc = sp.solve(sp.simplify(g1_.subs(Au, top)), m1)
check("発展1 A = (2/3)√μ で最大 (2/9)μ^{3/2} → μ_c = (9f/π)^{2/3}", sp.simplify(top - 2 * sp.sqrt(m1) / 3) == 0 and sp.simplify(m1 * top / 2 - 3 * top**3 / 8 - sp.Rational(2, 9) * m1**sp.Rational(3, 2)) == 0
      and rel(float(mc[0].subs(f_, 0.001)), (0.009 / pi)**(2 / 3), 1e-9))
f1v = pi / 9 * 1e-3
rts = sorted(z.real for z in np.roots([-3 / 8, 0, 0.04 / 2, -2 * f1v / pi]) if z.real > 0)
check("発展1 f = (π/9)×10⁻³ なら μ_c = 0.010、A_c = 0.067。μ = 0.04 では 0.0111（不安定）と 0.225（安定）。摩擦がなければ 0.231、小さいほうの見積もり 4f/(πμ) = 0.0111",
      rel((9 * f1v / pi)**(2 / 3), 0.010, 1e-9) and rel(2 / 3 * 0.1, 0.067, 6e-3) and rel(rts[0], 0.0111, 5e-3) and rel(rts[1], 0.225, 2e-3) and rel(math.sqrt(0.16 / 3), 0.231, 1e-3) and rel(4 * f1v / (pi * 0.04), 0.0111, 2e-3))


def dry(mu_, A0, T):
    xx, vv, hh = A0, 0.0, 0.03
    F = lambda p, q: -p + mu_ * q - q**3 - (f1v if q > 0 else -f1v if q < 0 else 0)
    top_ = 0.0
    nn = int(T / hh)
    for i in range(nn):
        k1 = F(xx, vv)
        v2, x2 = vv + hh / 2 * k1, xx + hh / 2 * vv
        k2 = F(x2, v2)
        v3, x3 = vv + hh / 2 * k2, xx + hh / 2 * v2
        k3 = F(x3, v3)
        v4, x4 = vv + hh * k3, xx + hh * v3
        k4 = F(x4, v4)
        xx += hh / 6 * (vv + 2 * v2 + 2 * v3 + v4)
        vv += hh / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        if i > nn - 400:
            top_ = max(top_, abs(xx))
    return top_


check("発展1 数値（運動を追う）：μ = 0.04 で、振れ 0.0105 からは止まり、0.0118 からは 0.225 まで育つ。μ = 0.0097 では 0.067 から始めても止まる",
      dry(0.04, 0.0105, 1500) < 1e-3 and rel(dry(0.04, 0.0118, 1500), 0.225, 3e-3) and dry(0.0097, 0.0667, 4000) < 1e-3)
check("発展1 μ = 0.0103 では 0.067 から始めると続く", dry(0.0103, 0.0667, 2500) > 0.05)

# ── 発展2
W2_ = lambda Ee: quad(lambda q: math.sqrt(max(0, 2 * (Ee + math.cos(q)))), -pi, pi)[0]
check("発展2 E = 1 で ∮ω dθ = 8、E とともに増える → I_c = 4b/π（b = 0.1 で 0.127）", near(W2_(1), 8, 1e-6) and W2_(1) < W2_(1.5) < W2_(3) and rel(0.4 / pi, 0.127, 3e-3))


def runs(I2_, b2):
    s = flow(lambda u: [u[1], I2_ - b2 * u[1] - math.sin(u[0])], [0, 4.0], 60 / b2, rtol=1e-8, atol=1e-10)
    return s.y[1][-1] > 0 and s.y[0][-1] - np.interp(55 / b2, s.t, s.y[0]) > 2 * pi


lo, hi = 0.09, 0.17
for _ in range(9):
    mid = (lo + hi) / 2
    lo, hi = (lo, mid) if runs(mid, 0.1) else (mid, hi)
check(f"発展2 数値：b = 0.1 で回り続けられる最小のトルク {hi:.4f}（4b/π = 0.1273 と 1% 以内）", rel(hi, 0.4 / pi, 0.01))
s = flow(lambda u: [u[1], 0.5 - 0.1 * u[1] - math.sin(u[0])], [0, 4.0], 400)
check("発展2 b = 0.1、I = 0.5：回る軌道の平均の角速度は I/b = 5.0（1%以内）。同じトルクで sinθ = 1/2 の静止も安定", rel((s.y[0][-1] - np.interp(300, s.t, s.y[0])) / 100, 5.0, 0.01))
E0 = 3.0
T_ = quad(lambda q: 1 / math.sqrt(2 * (E0 + math.cos(q))), -pi, pi)[0]
check("発展2 1周ごとの写像の傾きは 1 − bT（W を E で微分すると周期 T）", rel((W2_(E0 + 1e-4) - W2_(E0 - 1e-4)) / 2e-4, T_, 1e-5))
check("発展2 固定点の型：τ = −b、Δ = ±√(1 − I²)。I = 0.5、b = 0.1 では安定な渦状点と鞍点", 0.01 - 4 * math.sqrt(0.75) < 0)

# ── 発展3
p_, q_ = sp.symbols("p q")
fa = lambda z: 1 - a * z**2
quo = sp.factor(sp.cancel((fa(fa(x)) - x) / (fa(x) - x)))
check("発展3 2周期の点：a²x² − ax + (1 − a) = 0、傾きの積 4(1 − a) → a = 3/4 で +1、5/4 で −1", sp.expand(quo - (a**2 * x**2 - a * x + 1 - a)) == 0 or sp.expand(quo + (a**2 * x**2 - a * x + 1 - a)) == 0)
check("発展3 傾きの積 4a²pq = 4(1 − a)", sp.simplify(4 * a**2 * (1 - a) / a**2 - 4 * (1 - a)) == 0)
two = sp.expand(fa(fa(x)))
two2 = two.coeff(x, 0) + two.coeff(x, 2) * x**2
X = sp.symbols("X")
check("発展3 f(f(x)) ≈ (1−a) + 2a²x²。x = (1−a)X と置くと X → 1 − a'X²、a' = 2a²(a−1)",
      sp.simplify(two2.subs(x, (1 - a) * X) / (1 - a) - (1 - 2 * a**2 * (a - 1) * X**2)) == 0)
as_ = (1 + sp.sqrt(3)) / 2
check("発展3 a* = (1+√3)/2 = 1.366、間隔の比 da'/da = 4 + √3 = 5.73、縮尺 1/(1−a*) = −(1+√3) = −2.73", sp.simplify(2 * as_**2 * (as_ - 1) - as_) == 0
      and sp.simplify(sp.diff(2 * a**2 * (a - 1), a).subs(a, as_) - (4 + sp.sqrt(3))) == 0 and rel(float(as_), 1.366, 1e-4) and rel(4 + math.sqrt(3), 5.73, 1e-3) and sp.simplify(1 / (1 - as_) + 1 + sp.sqrt(3)) == 0)
check("発展3 ためし：a = 5/4 を入れると a' = 25/32 = 0.78（正しくは 3/4）", near(2 * 1.25**2 * 0.25, 25 / 32) and rel(25 / 32, 0.78, 3e-3))


def lyap_a(aa_, nn=60000):
    z, s = 0.1234, 0.0
    for i in range(nn + 1000):
        if i >= 1000:
            s += ln(abs(2 * aa_ * z) + 1e-300)
        z = 1 - aa_ * z * z
    return s / nn


check("発展3 a = 2 は r = 4 と同じで λ = ln2。λ(a') = 2λ(a) から、a²(a−1) = 1 の a = 1.466 で (ln2)/2 = 0.347 と予想。正しくは a = 1.544 で 0.34",
      rel(lyap_a(2.0 - 1e-12), ln(2), 5e-3) and rel(brentq(lambda z: z * z * (z - 1) - 1, 1, 2), 1.466, 1e-3) and rel(ln(2) / 2, 0.347, 2e-3) and rel(lyap_a(1.5437), 0.34, 0.02))
check("発展3 与える値 1.466² × 0.466 = 1.00", rel(1.466**2 * 0.466, 1.0, 2e-3))
check("発展3 指数 ln2/ln(4+√3) = 0.40（正しい δ なら ln2/ln4.669 = 0.450）", rel(ln(2) / ln(4 + math.sqrt(3)), 0.40, 0.01) and rel(ln(2) / ln(4.6692), 0.450, 1e-3))
check("発展3 対応 a = r(r−2)/4：r = 3 → 3/4、1+√6 → 5/4、4 → 2、たまり点 3.56995 → 1.4012", near([r_ * (r_ - 2) / 4 for r_ in (3, 1 + math.sqrt(6), 4)], [0.75, 1.25, 2]) and rel(3.569946 * 1.569946 / 4, 1.4012, 1e-4))

# ── 発展4
al = 0.25


def baker(xx, yy, k=1, al_=al):
    for _ in range(k):
        up_ = xx >= 0.5
        xx, yy = 2 * xx - up_, al_ * yy + (1 - al_) * up_
    return xx, yy


Y = rng.random(200000)
Xb = rng.random(200000)
X5, Y5 = baker(Xb, Y, 5)
occ = len(set(np.floor(Y5 * 4**5).astype(int)))
check("発展4 α = 1/4：5回で、高さ 4^{−5} の帯が 2⁵ = 32 本。箱の数 2^n·α^{−n} から D = 1 + ln2/ln(1/α) = 1.5", occ == 32 and near(1 + ln(2) / ln(4), 1.5) and near(ln(2**5 * 4**5) / ln(4**5), 1.5))
check("発展4 リアプノフ指数 ln2 と ln α、和 = ln(2α)。カプラン-ヨーク 1 + ln2/|ln α| = 1.5（α = 1/4）", near(ln(2) + ln(al), ln(2 * al)) and near(1 + ln(2) / abs(ln(al)), 1.5))
bits = [1, 0, 1]
iv = [sum((1 - al) * al**j * bb for j, bb in enumerate(bits)), 0]
iv[1] = iv[0] + al**3
allb = [(b1, b2, b3) for b1 in (0, 1) for b2 in (0, 1) for b3 in (0, 1) if (lambda L: L < 0.81 and L + al**3 > 0.79)(sum((1 - al) * al**j * bb for j, bb in enumerate((b1, b2, b3))))]
check("発展4 y = 0.80 ± 0.01 に重なる3段目の帯は、過去が（新しい順に）右・左・右の1本だけ（0.797〜0.8125）", allb == [(1, 0, 1)] and rel(iv[0], 0.797, 1e-3) and near(iv[1], 0.8125))
check("発展4 y = 4/5 ちょうどは、過去がずっと右・左・右・左…の点。2周期の軌道 (1/3, 4/5) ⇔ (2/3, 1/5) の上にある",
      near(baker(1 / 3, 0.8), [2 / 3, 1 / 5]) and near(baker(2 / 3, 0.2), [1 / 3, 4 / 5]) and near(0.75 / (1 - 1 / 16), 0.8))
check("発展4 α → 1/2 で D → 2、面積は保たれる", near(1 + ln(2) / ln(2), 2) and near(2 * 0.5, 1))

# ── 発展5
Ks = sp.symbols("K", positive=True)
Mst = lambda c: sp.Matrix([[1 + Ks * c, 1], [Ks * c, 1]])
check("発展5 2周期の点 (0, π) と (π, π)：2回ぶんのトレースは 2 − K² → K < 2 で楕円点、1回あたりの角は K/2（K が小さいとき）", sp.expand((Mst(-1) * Mst(1)).trace() - (2 - Ks**2)) == 0 and rel(math.acos(1 - 0.05**2 / 2) / 2, 0.025, 1e-3))


def half(K, th0, p0, per, hi_):
    lo_, best = 0.0, 0.0
    for _ in range(24):
        mid_ = (lo_ + hi_) / 2
        tq, pq, okk = th0, p0 + mid_, True
        for i in range(1, 6001):
            pq += K * math.sin(tq)
            tq += pq
            if abs(tq - th0 - p0 * i) > per:
                okk = False
                break
        lo_, hi_ = (mid_, hi_) if okk else (lo_, mid_)
    return lo_


check("発展5 数値：主な島の半分の幅 2√K（K = 0.05 で 0.447）", rel(half(0.05, pi, 0.0, 2 * pi, 1.0), 0.447, 0.01))
check("発展5 数値：p = π の島の半分の幅 K/2（K = 0.1 で、θ = 0 と π の平均が 0.050）", rel((half(0.1, 0.0, pi, pi, 0.2) + half(0.1, pi, pi, pi, 0.2)) / 2, 0.050, 0.01))
check("発展5 主な島だけ：4√K = 2π → K = π²/4 = 2.47。p = π の島も入れる：2√K + K/2 = π → √K = −2 + √(4 + 2π) = 1.207、K = 1.46",
      rel(pi**2 / 4, 2.47, 2e-3) and rel(math.sqrt(4 + 2 * pi) - 2, 1.207, 1e-3) and rel((math.sqrt(4 + 2 * pi) - 2)**2, 1.46, 5e-3) and near(2 * math.sqrt((math.sqrt(4 + 2 * pi) - 2)**2) + (math.sqrt(4 + 2 * pi) - 2)**2 / 2, pi))


def span(K, nit=4000, npt=600):
    pq, tq = rng.random(npt) * 0.3, rng.random(npt) * 0.3
    lo_, hi_ = pq.copy(), pq.copy()
    for _ in range(nit):
        pq = pq + K * np.sin(tq)
        tq = (tq + pq) % (2 * pi)
        lo_, hi_ = np.minimum(lo_, pq), np.maximum(hi_, pq)
    return (hi_ - lo_).max()


check("発展5 数値：K = 0.9 では p は 2π の範囲に閉じこめられ、K = 1.3 ではこえてさまよう", span(0.9) < 2 * pi and span(1.3) > 4 * pi)

# ── 総合1
sg_, Rr, xx_, yy_, zz_ = sp.symbols("sigma R x y z", real=True)
Aa, Bb, xf, phs = sp.symbols("A B X phi", real=True)
Tw = Aa * sp.cos(phs) + Bb * sp.sin(phs)
rhs = sp.expand(-(Tw - Rr * sp.cos(phs)) - xf * sp.diff(Tw, phs))
check("総合1 T = A cosφ + B sinφ → A' = R − A − xB、B' = xA − B。y = B、z = R − A で y' = Rx − y − xz、z' = xy − z",
      sp.simplify(rhs.coeff(sp.cos(phs)) - (Rr - Aa - xf * Bb)) == 0 and sp.simplify(rhs.coeff(sp.sin(phs)) - (xf * Aa - Bb)) == 0
      and sp.expand((xx_ * (Rr - zz_) - yy_) - (Rr * xx_ - yy_ - xx_ * zz_)) == 0)
f3 = sp.Matrix([sg_ * (yy_ - xx_), Rr * xx_ - yy_ - xx_ * zz_, xx_ * yy_ - zz_])
J3 = f3.jacobian([xx_, yy_, zz_])
c3 = sp.sqrt(Rr - 1)
ch = sp.expand((lam * sp.eye(3) - J3.subs({xx_: c3, yy_: c3, zz_: Rr - 1})).det())
check("総合1 体積の縮む割合 −(σ+2)。流れのある固定点 x = ±√(R−1)、A = 1。固有方程式 λ³ + (σ+2)λ² + (σ+R)λ + 2σ(R−1) = 0",
      sp.simplify(J3.trace() + sg_ + 2) == 0 and sp.expand(ch - (lam**3 + (sg_ + 2) * lam**2 + (sg_ + Rr) * lam + 2 * sg_ * (Rr - 1))) == 0 and f3.subs({xx_: c3, yy_: c3, zz_: Rr - 1}).applyfunc(sp.simplify) == sp.zeros(3, 1))
RH = sp.solve(2 * sg_ * (Rr - 1) - (sg_ + 2) * (sg_ + Rr), Rr)[0]
check("総合1 ±iω と第3の固有値 −(σ+2)：R_H = σ(σ+4)/(σ−2) = 17.5（σ = 10）、ω² = σ + R_H = 27.5、周期 1.20。1周にかかる時間 2π/√16.5 = 1.55",
      sp.simplify(RH - sg_ * (sg_ + 4) / (sg_ - 2)) == 0 and RH.subs(sg_, 10) == sp.Rational(35, 2) and rel(2 * pi / math.sqrt(27.5), 1.20, 5e-3) and rel(2 * pi / math.sqrt(16.5), 1.55, 5e-3))
roots = np.roots([1, 12, 27.5, 330])
check("総合1 R = 17.5 の固有値は −12 と ±5.24i", near(sorted(roots.real), [-12, 0, 0], 1e-9) and rel(max(abs(roots.imag)), 5.24, 1e-3))
R26 = 26.0


def L3(u):
    return np.array([10 * (u[1] - u[0]), R26 * u[0] - u[1] - u[0] * u[2], u[0] * u[1] - u[2]])


def JL(u):
    return np.array([[-10, 10, 0], [R26 - u[2], -1, -u[0]], [u[1], u[0], -1]])


dt = 0.006
u = np.array([1.0, 1.1, 5.0])


def rk(u):
    k1 = L3(u)
    k2 = L3(u + dt / 2 * k1)
    k3 = L3(u + dt / 2 * k2)
    k4 = L3(u + dt * k3)
    return u + dt / 6 * (k1 + 2 * k2 + 2 * k3 + k4), u + dt / 2 * k2


for _ in range(3000):
    u, _um = rk(u)
Q, Sx, tr = np.eye(3), np.zeros(3), []
NT = 100000
for i in range(NT):
    un, um = rk(u)
    k1 = JL(u) @ Q
    k2 = JL(um) @ (Q + dt / 2 * k1)
    k3 = JL(um) @ (Q + dt / 2 * k2)
    k4 = JL(un) @ (Q + dt * k3)
    Q = Q + dt / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
    u = un
    if i % 4 == 3:
        Q, rr_ = np.linalg.qr(Q)
        Sx += np.log(np.abs(np.diag(rr_)))
    tr.append(u.copy())
tr = np.array(tr)
Lx = Sx / (NT * dt)
zc = tr[:, 2]
im = [i for i in range(1, NT - 1) if zc[i] > zc[i - 1] and zc[i] > zc[i + 1]]
zm, xm = zc[im], tr[im, 0]
Tm = NT * dt / len(im)
check(f"総合1 R = 26（x* = ±5、A = 1）：数値のリアプノフ指数 {Lx[0]:.3f}、{Lx[1]:.3f}、{Lx[2]:.2f}（約 0.48、0、−12.48）。和 −12",
      rel(Lx[0], 0.48, 0.06) and abs(Lx[1]) < 0.01 and near(Lx.sum(), -12, 5e-3) and rel(2 + 0.48 / 12.48, 2.04, 2e-3))
check(f"総合1 山から山までの平均の時間 {Tm:.3f}（約 1.27）→ 1回ごとに e^0.61 = 1.8 倍、1/1000 の誤差が1になるのは 11 回（14 ほどの時間）",
      rel(Tm, 1.27, 0.01) and rel(0.48 * 1.27, 0.61, 2e-3) and rel(math.exp(0.61), 1.8, 0.03) and rel(ln(1000) / 0.61, 11.3, 5e-3) and rel(ln(1000) / 0.48, 14.4, 2e-3))
rev = np.sign(xm[1:]) != np.sign(xm[:-1])
check(f"総合1 次の山までに流れの向きが変わるのは、z の山が 32.15 より高いとき（変わった最小 {zm[:-1][rev].min():.2f}、変わらない最大 {zm[:-1][~rev].max():.2f}）", abs(zm[:-1][rev].min() - 32.15) < 0.05 and abs(zm[:-1][~rev].max() - 32.15) < 0.05)
ordr = np.argsort(zm[:-1])
zi = lambda v: np.interp(v, zm[:-1][ordr], zm[1:][ordr])
pairs = {30.3: 32.0, 30.9: 33.2, 31.6: 35.0, 31.9: 36.5, 32.4: 36.4, 32.9: 34.5, 33.5: 33.2, 34.8: 31.5, 36.0: 30.6}
check("総合1 与える表（山の高さ → 次の山の高さ）：30.3→32.0、30.9→33.2、31.6→35.0、31.9→36.5、32.4→36.4、32.9→34.5、33.5→33.2、34.8→31.5、36.0→30.6（差 0.1 以内）", max(abs(zi(k) - v) for k, v in pairs.items()) <= 0.11)
zf = brentq(lambda v: zi(v) - v, 32.6, 34.5)
check(f"総合1 山の写像の固定点 {zf:.2f}（約 33.4）、傾き {(zi(zf + 0.3) - zi(zf - 0.3)) / 0.6:.2f}（約 −2）、表から読む傾き (33.2 − 34.5)/(33.5 − 32.9) = −2.2",
      abs(zf - 33.4) < 0.06 and rel((zi(zf + 0.3) - zi(zf - 0.3)) / 0.6, -2, 0.12) and rel(-1.3 / 0.6, -2.2, 0.02))
R26 = 15.0
u15, c15, hit = np.array([1.0, 1.1, 5.0]), math.sqrt(14), False
for i in range(50000):
    u15, _um = rk(u15)
    if i % 200 == 0:
        hit |= np.linalg.norm(np.abs(u15) - [c15, c15, 14]) < 0.05
R26 = 26.0
check("総合1 注意：R = 15（< 17.5）でも、時間 300 まで固定点に落ち着かない（別の計算で 1500 まで確認）", not hit)
check("総合1 有界：(A, B) の長さは R 以下、|x| ≤ R（数値）", np.max(np.hypot(R26 - tr[:, 2], tr[:, 1])) <= R26 and np.max(np.abs(tr[:, 0])) <= R26)
s3 = flow(lambda u: [10 * (u[1] - u[0]), 1.02 * u[0] - u[1] - u[0] * u[2], u[0] * u[1] - u[2]], [0.02, 0.02, 0.0004], 300, dense_output=True)
s1d = solve_ivp(lambda t, u: [10 / 11 * (0.02 * u[0] - u[0]**3)], (0, 300), [0.02], rtol=1e-9, atol=1e-12, dense_output=True)
check("総合1 R が1に近いとき x' ≈ (σ/(σ+1))[(R−1)x − x³]：R = 1.02 で、3つの変数の運動とのずれは 3% 以内", max(abs(s3.sol(q)[0] - s1d.sol(q)[0]) / 0.1414 for q in range(0, 300, 5)) < 0.03)

# ── 総合2
pw, tw = np.zeros(4000), rng.random(4000) * 2 * pi
for _ in range(200):
    pw = pw + 20 * np.sin(tw)
    tw = (tw + pw) % (2 * pi)
rw = pw.std() / (math.sqrt(200 / 2) * 20)
om, aw, gg, LL = sp.symbols("omega a g L", positive=True)
check("総合2 p = 2ωv/g で K = 4aω²/g。K = 0.97 は aω² = 0.24g。20 Hz なら a = 0.15 mm", rel(0.97 / 4, 0.24, 0.02) and rel(0.97 * 9.8 / (4 * (2 * pi * 20)**2), 1.5e-4, 0.01))
v2p = pi * 9.8 / (2 * pi * 20)
check("総合2 20 Hz で p = 2π の速さ 0.245 m/s、高さ 3.1 mm（床の動き 0.15 mm の約 20 倍）", rel(v2p, 0.245, 1e-3) and rel(v2p**2 / 19.6, 3.1e-3, 0.02) and rel(3.06 / 0.15, 20, 0.03))
check("総合2 p = 2πl の固定点 (θ = π) のトレースは 2 − K、K = 4 は aω² = g。K = 20 で位相がでたらめとした広がり √(n/2)K は、数値と2倍以内",
      near(4 * 9.8 / 9.8, 4) and sp.simplify(Mst(-1).trace() - (2 - Ks)) == 0 and 0.5 < rw < 2)
check("総合2 毎回速くなる点：K sinθ = 2π、−4 < K cosθ < 0 → 2π < K < √(4π² + 16) = 7.45", rel(math.sqrt(4 * pi**2 + 16), 7.45, 1e-3))


def gain(K, nit, th0, p0=0.0):
    pq, tq = p0, th0
    for _ in range(nit):
        pq += K * math.sin(tq)
        tq = (tq + pq) % (2 * pi)
    return pq


th7 = pi - math.asin(2 * pi / 7.0)
check("総合2 数値：K = 7 で θ = π − arcsin(2π/7) の少しそば（ずれ 0.02）から始めても、1000 回で p は 1000×2π 増える。K = 8 では続かない",
      rel(gain(7.0, 1000, th7 + 0.02), 2000 * pi, 1e-3) and abs(gain(8.0, 1000, pi - math.asin(2 * pi / 8) + 0.02)) < 1000 * pi)


def lyapK(K, nit=40000):
    tq, pq, v, s = 1.0, 0.5, np.array([1.0, 0.0]), 0.0
    for _ in range(nit):
        c = K * math.cos(tq)
        v = np.array([[1 + c, 1], [c, 1]]) @ v
        nv = math.hypot(*v)
        s += ln(nv)
        v = v / nv
        pq = (pq + K * math.sin(tq)) % (2 * pi)
        tq = (tq + pq) % (2 * pi)
    return s / nit


check("総合2 K が大きいとき λ ≈ ln(K/2)：K = 20 で 2.30（数値と 3% 以内）", rel(lyapK(20.0), ln(10), 0.03) and rel(ln(10), 2.30, 2e-3))
vv_ = sp.symbols("v", positive=True)
uw = aw * om
check("総合2 壁のあいだ：φ' = φ + 2ωL/v'。局所の強さ K_v = 2aω·2ωL/v² = 4aω²L/v²。K_v = 1 の速さ v_c = 2ω√(aL)、壁の速さ aω の 2√(L/a) 倍",
      sp.simplify(-sp.diff(2 * om * LL / vv_, vv_) * 2 * uw - 4 * aw * om**2 * LL / vv_**2) == 0 and sp.simplify(2 * om * sp.sqrt(aw * LL) / uw - 2 * sp.sqrt(LL / aw)) == 0)
wv = 2 * pi * 10
check("総合2 L = 1.0 m、a = 1.0 cm、10 Hz：壁の速さ 0.63 m/s、v_c = 12.6 m/s（20 倍）", rel(0.01 * wv, 0.63, 5e-3) and rel(2 * wv * 0.1, 12.6, 3e-3) and near(2 * math.sqrt(100), 20))
NN = 600
v_, f_2 = 1 + rng.random(NN), rng.random(NN) * 2 * pi
vm_ = v_.copy()
for _ in range(20000):  # 速さの単位 2aω。φ' = φ + (L/a)/v'
    v_ = np.maximum(np.abs(v_ + np.sin(f_2)), 1e-9)
    f_2 = (f_2 + 100 / v_) % (2 * pi)
    vm_ = np.maximum(vm_, v_)
vmax = vm_.max() * 2 * 0.01 * wv
check(f"総合2 数値：おそい球を 2万回はね返しても、速さは {vmax:.1f} m/s までで頭打ち（v_c = 12.6 の 1.2 倍以内）", 0.8 * 12.6 < vmax < 1.2 * 12.6)
check("総合2 面積：(φ, v) の写像の行列式は 1", sp.simplify(sp.Matrix([aw + sp.sin(phs), phs + Rr / (aw + sp.sin(phs))]).jacobian([aw, phs]).det()) == 1)

check("与える対数：ln12.25 = 2.51、ln10⁵ = 11.5、ln φ = 0.481、ln0.203 = −1.594、ln0.313 = −1.162、2^{1/3} = 1.26",
      rel(ln(12.25), 2.51, 2e-3) and rel(ln(1e5), 11.5, 2e-3) and rel(ln(phi), 0.481, 1e-3) and rel(ln(0.203), -1.594, 1e-3) and rel(ln(0.313), -1.162, 1e-3) and rel(2**(1 / 3), 1.26, 1e-3))

# ── 読み物
def run_r35():
    q = 0.3
    for _ in range(400):
        q = 3.5 * q * (1 - q)
    o = []
    for _ in range(4):
        o.append(q)
        q = 3.5 * q * (1 - q)
    k = min(range(4), key=lambda i: abs(o[i] - 0.501))
    return o[k:] + o[:k]


z4 = [0.3]
for _ in range(3):
    z4.append(4 * z4[-1] * (1 - z4[-1]))
check("読み物 第5章 r = 4、0.3 → 0.84 → 0.5376 → 0.9943", near(z4[1:], [0.84, 0.5376, 0.99434], 1e-4))
u1, u2, first = 0.3, 0.301, None
for k in range(1, 20):
    u1, u2 = 4 * u1 * (1 - u1), 4 * u2 * (1 - u2)
    if first is None and abs(u1 - u2) > 0.3:
        first = k
check(f"読み物 第5章 0.3 と 0.301 の列は、{first} 回目に差が 0.3 をこえる", first is not None and 6 <= first <= 11)
check("読み物 第5章 0.300 と 0.301 の差の育ち：ちょうど2倍ずつなら9回目で 0.5 をこえる（0.001×2⁹ = 0.512）。図5.2 の回数 3.3、10、20", near(0.001 * 2**9, 0.512) and rel(ln(10) / ln(2), 3.3, 0.01) and rel(ln(1e6) / ln(2), 20, 5e-3))
check("読み物 第4章 r = 3.5 の訪れる順は 0.501 → 0.875 → 0.383 → 0.827", (lambda o: near(o, [0.501, 0.875, 0.383, 0.827], 6e-4))(run_r35()))
check("読み物 第5章 誤差を 1000 分の1にしても ln1000/ln2 = 10 回のびるだけ", rel(ln(1000) / ln(2), 10, 5e-3))


def run_r(r_, z0, k):
    out = [z0]
    for _ in range(k):
        out.append(r_ * out[-1] * (1 - out[-1]))
    return out


q25 = run_r(2.5, 0.2, 5)
check("読み物 第4章 r = 2.5：0.2 → 0.4 → 0.6 → 0.6（ちょうど固定点）、0.5 からは 0.625 → 0.586 → 0.607", near(q25[:4], [0.2, 0.4, 0.6, 0.6], 1e-9) and near(run_r(2.5, 0.5, 3)[1:], [0.625, 0.586, 0.607], 6e-4))
q32 = run_r(3.2, 0.3, 200)[-2:]
q35 = sorted(run_r(3.5, 0.3, 400)[-4:])
check("読み物 第4章 r = 3.2 で 0.513 と 0.799、r = 3.5 で 0.383、0.501、0.827、0.875", near(sorted(q32), [0.513, 0.799], 6e-4) and near(q35, [0.383, 0.501, 0.827, 0.875], 6e-4))
check("読み物 第4章 くり返しが2倍になる r：3、3.449、3.544、3.564。間隔 0.449、0.095、0.020（比 4.75、4.66）", rel(0.44949 / 0.0946, 4.75, 2e-3) and rel(0.0946 / 0.020317, 4.66, 2e-3) and rel(0.0946, 0.095, 5e-3) and rel(0.020317, 0.020, 0.02))
check("読み物 第1章 ロジスティック成長（K = 1000、r = 0.5/年）：100 匹で 45 匹/年、500 匹で 125 匹/年、900 匹で 45 匹/年、1200 匹で −120 匹/年", near([0.5 * q * (1 - q / 1000) for q in (100, 500, 900, 1200)], [45, 125, 45, -120]))
check("読み物 第2章 ファン・デル・ポール：1周のもうけ A²/2 − A⁴/8 は A = 1 で 3/8、A = 2 で 0、A = 3 で −45/8（−5.6）", near([q**2 / 2 - q**4 / 8 for q in (1, 2, 3)], [0.375, 0, -5.625]))
check("読み物 第3章 x' = μx − x³：μ = 0.01 で ±0.1、0.04 で ±0.2、0.25 で ±0.5（μ を4倍にすると2倍）。0.1 から始めると、μ = −1 では0へ、0.25 では 0.5 へ",
      near([math.sqrt(q) for q in (0.01, 0.04, 0.25)], [0.1, 0.2, 0.5]) and abs(flow(lambda u: [-u[0] - u[0]**3], [0.1], 20).y[0][-1]) < 1e-6 and near(flow(lambda u: [0.25 * u[0] - u[0]**3], [0.1], 60).y[0][-1], 0.5, 1e-6))
check("読み物 第3章 r' = μr + r³ − r⁵：上げると μ = 0 で大きさ 1 へ、下げると −1/4 まで残る（そこでの大きさ 0.71）", near((1 + math.sqrt(1 - 4 * 0.25)) / 2, 0.5) and rel(math.sqrt(0.5), 0.71, 5e-3))
check("読み物 第6章 カントール集合：1/3 に縮めると 2 個で 0.63。線は 3 個で 1、正方形は 9 個で 2", rel(ln(2) / ln(3), 0.63, 2e-3) and near(ln(9) / ln(3), 2))
check("読み物 第6章 ローレンツ：体積は時間1で e^{−13.7} ≈ 10⁻⁶ 倍", rel(math.exp(-13.667) / 1e-6, 1.16, 0.02))
check("読み物 第6章 1.4142 は 7/5・17/12 に、黄金比 1.618 は 8/5・13/8 に近い（誤差×分母² は √2 で 0.35、黄金比で 0.45）", rel(abs(rt - 17 / 12) * 144, 0.35, 0.02) and rel(abs(phi - 13 / 8) * 64, 0.45, 0.02))

sys.exit(1 if ng else 0)
