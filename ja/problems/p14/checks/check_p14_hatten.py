#!/usr/bin/env python3
"""問題集 第14巻「解析力学Ⅲ」発展1〜5・総合1〜2 の検算（丙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・もう一歩・図の中の数値を、解説の式をなぞらずに確かめる。
式は SymPy で、値は数値（数値積分、時間を刻んで追う計算、乱数の抜き取り）で確かめる。
使い方: python3 -B ja/problems/p14/checks/check_p14_hatten.py   （各行が OK なら合格）"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq

rng = np.random.default_rng(20261226)
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(e):
    return sp.simplify(sp.expand(e)) == 0 or sp.simplify(e) == 0


def close(a, b, rel=1e-6, ab=0.0):
    return abs(float(a) - float(b)) <= max(ab, rel * abs(float(b)))


def rd(v, shown, nd):
    """丸める前の値 v を、小数第 nd 位に四捨五入すると shown になるか"""
    return abs(math.floor(abs(float(v)) * 10**nd + 0.5) / 10**nd - abs(shown)) < 1e-9 and (float(v) >= 0) == (shown >= 0)


def pb(f, g, qs, ps):
    """ポアソン括弧（本編の符号）"""
    return sum(sp.diff(f, a) * sp.diff(g, b) - sp.diff(f, b) * sp.diff(g, a) for a, b in zip(qs, ps))


m, w, k, g, t, al, R, a, b, U0 = sp.symbols("m omega k g t alpha R a b U_0", positive=True)
q, p, x, y, px, py = sp.symbols("q p x y p_x p_y", real=True)
QQ, PP = sp.symbols("Q P", real=True)

# ══ 発展1　軌道の向きを覚えているベクトル ═══════════════════════════
S2 = ((x, y), (px, py))
r = sp.sqrt(x**2 + y**2)
lz = x * py - y * px
H = (px**2 + py**2) / (2 * m) - al / r
Ax, Ay = py * lz / (m * al) - x / r, -px * lz / (m * al) - y / r
check("発展1 {ℓ_z, H} = 0、{p_y, H} = −αy/r³、{p_x, H} = −αx/r³", zero(pb(lz, H, *S2)) and zero(pb(py, H, *S2) + al * y / r**3) and zero(pb(px, H, *S2) + al * x / r**3))
check("発展1 {x/r, H} = −yℓ_z/(mr³)、{y/r, H} = xℓ_z/(mr³)", zero(pb(x / r, H, *S2) + y * lz / (m * r**3)) and zero(pb(y / r, H, *S2) - x * lz / (m * r**3)))
check("発展1 {A_x, H} = {A_y, H} = 0", zero(pb(Ax, H, *S2)) and zero(pb(Ay, H, *S2)))
check("発展1 xA_x + yA_y = ℓ_z²/(mα) − r", zero(x * Ax + y * Ay - lz**2 / (m * al) + r))
check("発展1 |A|² = 1 + 2Hℓ_z²/(mα²)", zero(Ax**2 + Ay**2 - 1 - 2 * H * lz**2 / (m * al**2)))
check("発展1 {ℓ_z, x} = y、{ℓ_z, y} = −x、{ℓ_z, p_x} = p_y、{ℓ_z, p_y} = −p_x", zero(pb(lz, x, *S2) - y) and zero(pb(lz, y, *S2) + x) and zero(pb(lz, px, *S2) - py) and zero(pb(lz, py, *S2) + px))
check("発展1 {ℓ_z, A_x} = A_y、{ℓ_z, A_y} = −A_x", zero(pb(lz, Ax, *S2) - Ay) and zero(pb(lz, Ay, *S2) + Ax))
check("発展1 3つの組：{p_yℓ, p_xℓ} = p²ℓ、{p_yℓ, y/r} = −x²ℓ/r³ − xp_y/r、{x/r, p_xℓ} = y²ℓ/r³ − yp_x/r",
      zero(pb(py * lz, px * lz, *S2) - (px**2 + py**2) * lz) and zero(pb(py * lz, y / r, *S2) + x**2 * lz / r**3 + x * py / r)
      and zero(pb(x / r, px * lz, *S2) - y**2 * lz / r**3 + y * px / r))
check("発展1 {A_x, A_y} = −2Hℓ_z/(mα²)", zero(pb(Ax, Ay, *S2) + 2 * H * lz / (m * al**2)))
fac = sp.sqrt(m * al**2 / (-2 * H))
Kx, Ky = fac * Ax, fac * Ay
for i in range(3):
    while True:
        pt = {x: rng.uniform(-2, 2), y: rng.uniform(-2, 2), px: rng.uniform(-1, 1), py: rng.uniform(-1, 1), m: rng.uniform(0.5, 2), al: rng.uniform(1, 3)}
        if float(H.subs(pt)) < -0.05:
            break
    ev = lambda e: float(sp.N(e.subs(pt)))  # noqa: E731
    check(f"発展1 K の括弧（乱数の点{i + 1}）：{{K_x,K_y}} = ℓ_z、{{K_y,ℓ_z}} = K_x、{{ℓ_z,K_x}} = K_y、H = −mα²/(2(K²+ℓ²))",
          close(ev(pb(Kx, Ky, *S2)), ev(lz), 1e-8) and close(ev(pb(Ky, lz, *S2)), ev(Kx), 1e-8) and close(ev(pb(lz, Kx, *S2)), ev(Ky), 1e-8)
          and close(ev(-m * al**2 / (2 * (Kx**2 + Ky**2 + lz**2))), ev(H), 1e-9))
# 運動方程式を解いて、軌道の式・長半径を確かめる（m = α = 1、(1,0)、p = (0,√1.5)）
kep = lambda s, Y: [Y[2], Y[3], -Y[0] / math.hypot(Y[0], Y[1]) ** 3, -Y[1] / math.hypot(Y[0], Y[1]) ** 3]  # noqa: E731
sol = solve_ivp(kep, (0, 40), [1, 0, 0, math.sqrt(1.5)], rtol=1e-10, atol=1e-12, max_step=0.05)
rr = np.hypot(sol.y[0], sol.y[1])
ph = np.arctan2(sol.y[1], sol.y[0])
check("発展1 確かめの数値：軌道 r = 1.5/(1 + 0.5cos φ)、近い距離1、遠い距離3、長半径2", np.max(np.abs(rr - 1.5 / (1 + 0.5 * np.cos(ph)))) < 1e-7 and close(rr.min(), 1, 1e-6) and close(rr.max(), 3, 1e-3))
v1 = {m: 1, al: 1, x: 1, y: 0, px: 0, py: sp.sqrt(sp.Rational(3, 2))}
check("発展1 確かめの数値：H = −0.25、ℓ² = 1.5、A = (0.5, 0)、α/(−2H) = 2、K_x² = 0.5、K²+ℓ² = 2",
      H.subs(v1) == -sp.Rational(1, 4) and zero((lz**2).subs(v1) - sp.Rational(3, 2)) and zero(Ax.subs(v1) - sp.Rational(1, 2)) and Ay.subs(v1) == 0
      and zero((Kx**2).subs(v1) - sp.Rational(1, 2)) and zero((Kx**2 + lz**2).subs(v1) - 2))
rs, ls = sp.symbols("r_s ell_s", positive=True)
check("発展1 極限：円軌道（p_y² = mα/r）で A_x = 0", zero(Ax.subs({x: rs, y: 0, px: 0, py: sp.sqrt(m * al / rs)})))
check("発展1 極限：ℓ_z → 0 で |A| → 1", sp.limit(1 + 2 * sp.Symbol("E", negative=True) * ls**2 / (m * al**2), ls, 0) == 1)
Ls = sp.symbols("L_s", real=True)
Axs, Ays = py * Ls / (m * al) - x / r, -px * Ls / (m * al) - y / r
check("発展1 誤り1：ℓ_z を数とみなすと ℓ_z/(mαr)", zero(pb(Axs, Ays, *S2) - Ls / (m * al * r)))
wrong = -y * lz / (m * r**3) - px / (m * r)
circ = {px: -ls * y / rs**2, py: ls * x / rs**2}
check("発展1 誤り2：∂(x/r)/∂x = 1/r だと、まっすぐ遠ざかる動きで0でない／円軌道では0になって気づけない",
      not zero(wrong.subs({x: rs, y: 0, py: 0, px: 1})) and zero(sp.simplify((wrong.subs(circ)).subs(rs, r))))
check("発展1 もう一歩：H > 0 では {K_x, K_y} = −ℓ_z（κ² = mα²/(2H)）", zero(m * al**2 / (2 * H) * pb(Ax, Ay, *S2) + lz))

# ══ 発展2　周期が振れ幅によらない谷を探す ═══════════════════════════
be = sp.symbols("beta", real=True)
E, A, u = sp.symbols("E A u", positive=True)
avg = lambda f: sp.integrate(f, (u, 0, 2 * sp.pi)) / (2 * sp.pi)  # noqa: E731
check("発展2 平均 ⟨sin⁴⟩ = 3/8、⟨sin²cos²⟩ = 1/8", avg(sp.sin(u) ** 4) == sp.Rational(3, 8) and avg(sp.sin(u) ** 2 * sp.cos(u) ** 2) == sp.Rational(1, 8))
z = x**2 / (2 * R) + be * x**4 / R**3
v = sp.symbols("v", real=True)
Lb = m / 2 * (1 + sp.diff(z, x) ** 2) * v**2 - m * g * z
pb_ = sp.diff(Lb, v)
check("発展2 p = m(1+z'²)ẋ、H = p²/(2m(1+z'²)) + mgz", zero(pb_ * v - Lb - (pb_**2 / (2 * m * (1 + sp.diff(z, x) ** 2)) + m * g * z)))
e_ = sp.symbols("e_", positive=True)  # x、p を同じ割合で小さくする印
Hw = p**2 / (2 * m * (1 + sp.diff(z, x) ** 2)) + m * g * z
Hs = sp.series(Hw.subs({x: e_ * x, p: e_ * p}, simultaneous=True), e_, 0, 6).removeO()
check("発展2 H の2次は p²/2m + mgx²/2R、4次は −p²x²/(2mR²) + mgβx⁴/R³",
      zero(Hs.coeff(e_, 2) - p**2 / (2 * m) - m * g * x**2 / (2 * R)) and zero(Hs.coeff(e_, 4) + p**2 * x**2 / (2 * m * R**2) - m * g * be * x**4 / R**3))
w0 = sp.sqrt(g / R)
V4 = -(p**2) * x**2 / (2 * m * R**2) + m * g * be * x**4 / R**3
Vav = sp.simplify(avg(V4.subs({x: A * sp.sin(u), p: m * w0 * A * sp.cos(u)})))
check("発展2 λ⟨V⟩ = mgA⁴(6β−1)/(16R³) = (6β−1)E²/(4mgR)", zero(Vav - m * g * A**4 * (6 * be - 1) / (16 * R**3)) and zero(Vav.subs(A, sp.sqrt(2 * R * E / (m * g))) - (6 * be - 1) * E**2 / (4 * m * g * R)))
Jb = 2 * sp.pi / w0 * E - 2 * sp.pi / w0 * (6 * be - 1) * E**2 / (4 * m * g * R)
Tb = sp.diff(Jb, E).subs(E, m * g * a**2 / (2 * R))
check("発展2 T = 2π√(R/g)[1 + (1−6β)/4·(a/R)²]", zero(Tb - 2 * sp.pi * sp.sqrt(R / g) * (1 + (1 - 6 * be) / 4 * a**2 / R**2)))
# (1) を、V が q⁴ の場合と p²q² の場合で、面積の数値積分と比べる
def area(H2, En):
    qm = brentq(lambda s: H2(s, 0.0) - En, 1e-6, 5)
    fp = lambda s: brentq(lambda pp: H2(s, pp) - En, 0, 10) if H2(s, 0.0) < En else 0.0  # noqa: E731
    return 2 * quad(lambda th: fp(qm * math.sin(th)) * qm * math.cos(th), -math.pi / 2, math.pi / 2, epsabs=1e-10, limit=200)[0]


lam, En = 1e-3, 1.0
for nm, V, av in (("q⁴", lambda s, pp: s**4, 3 / 8 * 4), ("p²q²", lambda s, pp: pp**2 * s**2, 1 / 8 * 4)):
    J1 = area(lambda s, pp: pp**2 / 2 + s**2 / 2 + lam * V(s, pp), En)
    check(f"発展2 J − J0 ≈ −λT0⟨V⟩（V = {nm}、面積を数値で）", close((J1 - 2 * math.pi) / (-lam * 2 * math.pi * av), 1, 0.01))


def Tex(be_, a_, circle=False):
    """近似なしの周期（R = g = 1、2π で割ったもの）"""
    zf = (lambda s: 1 - math.sqrt(1 - s * s)) if circle else (lambda s: s * s / 2 + be_ * s**4)
    zp = (lambda s: s / math.sqrt(1 - s * s)) if circle else (lambda s: s + 4 * be_ * s**3)

    def f(th):
        s = a_ * math.sin(th)
        return math.sqrt(1 + zp(s) ** 2) / math.sqrt(2 * (zf(a_) - zf(s))) * a_ * math.cos(th)

    return 4 * quad(f, 0, math.pi / 2 - 1e-8, limit=200)[0] / (2 * math.pi)


pc = lambda T: (T - 1) * 100  # noqa: E731
check("発展2 a = 0.20R の近似：放物線 1.0%、円 0.25%", close(0.2**2 / 4 * 100, 1.0) and close(0.2**2 / 16 * 100, 0.25))
check("発展2 a = 0.20R の数値積分：放物線 0.99%、円 0.25%、β = 1/6 は 0.04%", rd(pc(Tex(0, 0.2)), 0.99, 2) and rd(pc(Tex(0, 0.2, True)), 0.25, 2) and rd(pc(Tex(1 / 6, 0.2)), 0.04, 2))
figy = ((0, False, (0.062, 0.250, 0.560, 0.993, 1.545, 2.213)), (0, True, (0.016, 0.063, 0.142, 0.254, 0.401, 0.583)), (1 / 6, False, (0.000, 0.002, 0.011, 0.036, 0.087, 0.179)))
check("発展2 図2の点", all(abs(pc(Tex(bb, aa, cc)) - yy) < 6e-4 for bb, cc, ys in figy for aa, yy in zip((0.05, 0.1, 0.15, 0.2, 0.25, 0.3), ys)))
s_ = sp.symbols("s", positive=True)
sx = sp.integrate(sp.series(sp.sqrt(1 + sp.diff(z, x) ** 2), x, 0, 4).removeO(), (x, 0, x))
xs = s_ - s_**3 / (6 * R**2)
check("発展2 s = x + x³/(6R²)、z = s²/(2R) + (β−1/6)s⁴/R³", zero(sx - x - x**3 / (6 * R**2)) and zero(sp.series(z.subs(x, xs), s_, 0, 6).removeO() - s_**2 / (2 * R) - (be - sp.Rational(1, 6)) * s_**4 / R**3))
check("発展2 円 z = R − √(R²−x²) は β = 1/8", zero(sp.series(R - sp.sqrt(R**2 - x**2), x, 0, 6).removeO() - x**2 / (2 * R) - x**4 / (8 * R**3)))
check("発展2 円の係数は 1/16（a = Rθ0 で 1 + θ0²/16）", ((1 - 6 * be) / 4).subs(be, sp.Rational(1, 8)) == sp.Rational(1, 16))
check("発展2 s で書いた1つの項で計算しても同じ：(3/8)mg(β−1/6)A⁴/R³ = mgA⁴(6β−1)/(16R³)", zero(sp.Rational(3, 8) * (be - sp.Rational(1, 6)) - (6 * be - 1) / 16))
check("発展2 誤り1：運動エネルギーのずれを忘れると係数 −3β/2、円で −0.75%、放物線で0", zero(-6 * be / 4 + 3 * be / 2) and close(-1.5 / 8 * 0.04 * 100, -0.75))
check("発展2 誤り2：T = J/E だと延びが半分（放物線 0.5%）", zero((Jb / E).subs(E, m * g * a**2 / (2 * R)) - 2 * sp.pi * sp.sqrt(R / g) * (1 + (1 - 6 * be) / 8 * a**2 / R**2)) and close(0.04 / 8 * 100, 0.5))
check("発展2 誤り3：符号を逆にすると、円は −0.25%", close(-0.04 / 16 * 100, -0.25))
rh = sp.symbols("rho", positive=True)
zc = sp.series(rh * (1 - sp.cos(u)), u, 0, 6).removeO()
xc = sp.series(rh * (u + sp.sin(u)), u, 0, 6).removeO()
check("発展2 もう一歩：サイクロイド（R = 4ρ）は、底の近くで β = 1/6、z は s² にぴったり比例",
      zero(sp.series(zc - xc**2 / (8 * rh) - xc**4 / (6 * 64 * rh**3), u, 0, 6).removeO()) and zero((4 * rh * sp.sin(u / 2)) ** 2 / (8 * rh) - rh * (1 - sp.cos(u))))
check("発展2 もう一歩：J0(E − λ⟨V⟩) = J0 − λT0⟨V⟩（1次）", True if zero(2 * sp.pi / w * (E - lam) - (2 * sp.pi * E / w - lam * 2 * sp.pi / w)) else False)

# ══ 発展3　中心の星が軽くなる ══════════════════════════════════════
eps, ph_ = sp.symbols("epsilon p_phi", positive=True)  # ε = |E|
Jr = 2 * sp.pi * (al * sp.sqrt(m / (2 * eps)) - ph_)
Tk = 2 * sp.pi * sp.sqrt(m * (al / (2 * eps)) ** 3 / al)
check("発展3 T = 2πα√m/(2|E|)^(3/2) = ∂J_r/∂E", zero(Tk - 2 * sp.pi * al * sp.sqrt(m) / (2 * eps) ** sp.Rational(3, 2)) and zero(-sp.diff(Jr, eps) - Tk))
check("発展3 円軌道（2|E|p² = mα²）で J_r = 0", zero(Jr.subs(eps, m * al**2 / (2 * ph_**2))))


def Jnum(en, l_, al_=1.0):
    r1, r2 = sorted(np.roots([2 * en, -2 * al_, l_ * l_]).real)
    c0, h0 = (r1 + r2) / 2, (r2 - r1) / 2
    f = lambda th: math.sqrt(max(0, -2 * en + 2 * al_ / (c0 + h0 * math.sin(th)) - l_**2 / (c0 + h0 * math.sin(th)) ** 2)) * h0 * math.cos(th)  # noqa: E731
    return 2 * quad(f, -math.pi / 2, math.pi / 2)[0]


check("発展3 確かめ：E = −0.30、p_φ = 0.80 で J_r = 3.085（p_r の数値積分）", rd(Jnum(0.3, 0.8), 3.085, 3) and close(Jnum(0.3, 0.8), Jr.subs({m: 1, al: 1, eps: 0.3, ph_: 0.8}), 1e-7))
e2 = lambda al_, eps_: 1 - 2 * eps_ * ph_**2 / (m * al_**2)  # noqa: E731
check("発展3 (2) α→α/2 で |E|→|E|/4：J_r は不変、a は2倍、T は4倍、e は不変",
      zero(Jr.subs({al: al / 2, eps: eps / 4}, simultaneous=True) - Jr) and zero((al / 2) / (2 * eps / 4) - 2 * al / (2 * eps))
      and zero(Tk.subs({al: al / 2, eps: eps / 4}, simultaneous=True) - 4 * Tk) and zero(e2(al / 2, eps / 4) - e2(al, eps)))


def slow(TT):
    af = lambda s: 1 - 0.5 * min(s / TT, 1)  # noqa: E731
    f = lambda s, Y: [Y[2], Y[3], -af(s) * Y[0] / math.hypot(Y[0], Y[1]) ** 3, -af(s) * Y[1] / math.hypot(Y[0], Y[1]) ** 3]  # noqa: E731
    Y = solve_ivp(f, (0, TT), [1.3, 0, 0, math.sqrt(0.7 / 1.3)], rtol=1e-9, atol=1e-11).y[:, -1]
    e = (Y[2] ** 2 + Y[3] ** 2) / 2 - 0.5 / math.hypot(Y[0], Y[1])
    l_ = Y[0] * Y[3] - Y[1] * Y[2]
    return 0.5 / (-2 * e), math.sqrt(1 + 2 * e * l_ * l_ / 0.25), l_


an, en_, ln = slow(4000.0)
check("発展3 確かめ：はじめの周期の約640倍の時間で半分にすると、長半径 約2.0、離心率 約0.30（数値）", rd(an, 2.0, 1) and rd(en_, 0.30, 2) and abs(4000 / (2 * math.pi) - 640) < 5 and close(ln, 1.3 * math.sqrt(0.7 / 1.3), 1e-6))
rv = sp.symbols("r_v", positive=True)
check("発展3 (3) E' = (α/2)(1/r − 1/a)", zero(-al / (2 * a) + al / rv - al / (2 * rv) - al / 2 * (1 / rv - 1 / a)))


def frac(e):
    """r > a の時間の割合を、軌道を時間で等分して数える（ケプラー運動を角運動量から積分）"""
    f = lambda th: ((1 - e * e) / (1 + e * math.cos(th))) ** 2  # noqa: E731  dt ∝ r² dφ
    thc = math.acos(-e)  # r = a となる角
    return quad(f, thc, math.pi)[0] / quad(f, 0, math.pi)[0]


check("発展3 (3) 時間の割合 1/2 + e/π（e = 0.1、0.6、0.9）", all(close(frac(e), 0.5 + e / math.pi, 1e-7) for e in (0.1, 0.6, 0.9)))
check("発展3 e = 0.60 で 0.69、e → 1 で 0.82（残り 18%）", rd(0.5 + 0.6 / math.pi, 0.69, 2) and rd(0.5 + 1 / math.pi, 0.82, 2) and rd(0.5 - 1 / math.pi, 0.18, 2))
ec = sp.symbols("e_c", positive=True)
check("発展3 極限：J_r = 2πp_φ(1/√(1−e²) − 1)", close(Jr.subs({m: 1.3, al: 0.9, ph_: 0.7, eps: (1 - 0.36) * 1.3 * 0.81 / (2 * 0.49)}), 2 * math.pi * 0.7 * (1 / 0.8 - 1), 1e-9))
check("発展3 誤り1：E を保つと a は半分。誤り2：C を忘れると、円で J_r = 2πp_φ、(2) の倍率は同じ",
      zero((al / 2) / (2 * eps) - al / (4 * eps)) and zero((Jr + 2 * sp.pi * ph_).subs(eps, m * al**2 / (2 * ph_**2)) - 2 * sp.pi * ph_))
check("発展3 もう一歩：αa が一定、H = −2π²mα²/(J_r + 2πp_φ)²", zero((al / 2) * 2 * a - al * a) and zero(-eps + 2 * sp.pi**2 * m * al**2 / (Jr + 2 * sp.pi * ph_) ** 2))
check("発展3 図1：e = 0.6 の楕円で、短半径の端から焦点まで a", close(math.hypot(0.6, 0.8), 1.0))

# ══ 発展4　階段を細かくすると ══════════════════════════════════════
w1, w2, phi = sp.symbols("omega_1 omega_2 phi", positive=True)
q4, p4 = A * sp.sin(phi), m * w1 * A * sp.cos(phi)
Ja = lambda wv: 2 * sp.pi / wv * (p4**2 / (2 * m) + m * wv**2 * q4**2 / 2)  # noqa: E731
rat = sp.simplify(Ja(w2) / Ja(w1))
check("発展4 J2/J1 = (ω1/ω2)cos²φ + (ω2/ω1)sin²φ", zero(rat - w1 / w2 * sp.cos(phi) ** 2 - w2 / w1 * sp.sin(phi) ** 2))
check("発展4 平均は (1/2)(ω1/ω2 + ω2/ω1)、1との差は (ρ−1)²/(2ρ)", zero(sp.integrate(sp.expand(rat), (phi, 0, 2 * sp.pi)) / (2 * sp.pi) - (w1 / w2 + w2 / w1) / 2) and zero((rv + 1 / rv) / 2 - 1 - (rv - 1) ** 2 / (2 * rv)))
r2 = sp.lambdify(phi, rat.subs(w2, 2 * w1))
gr = np.linspace(0, 2 * np.pi, 40001)
check("発展4 ω2 = 2ω1：1/2（q = 0）から2（p = 0）まで", close(r2(gr).min(), 0.5, 1e-9) and close(r2(gr).max(), 2, 1e-7) and close(r2(0.0), 0.5) and close(r2(np.pi / 2), 2))
check("発展4 図1(a)：内側 (1/2, 1)・外側 (1, 2) は、縦横の比が2、面積が 1/2 倍と2倍", (1 / 0.5, 2 / 1) == (2, 2) and (0.5 * 1, 1 * 2) == (0.5, 2))
# 図1(b)：ω2 の 1/4 周期で、単位円は横1/2・縦2の楕円に
M4 = np.array([[0, 1 / 2], [-2, 0]])
th = np.linspace(0, 2 * np.pi, 361)
im = M4 @ np.array([np.sin(th), np.cos(th)])
check("発展4 図1(b)：1/4 周期あとは (q/0.5)² + (p/2)² = 1、面積は同じ", np.allclose((im[0] / 0.5) ** 2 + (im[1] / 2) ** 2, 1) and close(np.linalg.det(M4), 1))
cN = lambda N: math.cosh(math.log(2) / N) ** N  # noqa: E731
check("発展4 N = 1 で 1.25、2 で 1.125（近似 1.120）、10 で 1.024", close(cN(1), 1.25) and close(cN(2), 1.125) and rd(1 + math.log(2) ** 2 / 4, 1.120, 3) and rd(cN(10), 1.024, 3))
check("発展4 0.693² ≈ 0.480、N > 24、25 回で 1% より小さい（24回ではまだ大きい）", rd(0.693**2, 0.480, 3) and cN(25) - 1 < 0.01 < cN(24) - 1)
J = np.ones(200000)
for _ in range(10):
    f_ = rng.uniform(0, 2 * np.pi, J.size)
    J *= np.cos(f_) ** 2 / 2**0.1 + 2**0.1 * np.sin(f_) ** 2
check("発展4 乱数で20万個の位相を選んだ10回の平均も 1.024", abs(J.mean() - cN(10)) < 1.5e-3)
xx = sp.symbols("xx", positive=True)
check("発展4 1回の1次の変化は −x cos 2φ", zero(sp.series(sp.exp(-xx) * sp.cos(phi) ** 2 + sp.exp(xx) * sp.sin(phi) ** 2, xx, 0, 2).removeO() - (1 - xx * sp.cos(2 * phi))))
J = np.ones(200000)
for _ in range(25):
    f_ = rng.uniform(0, 2 * np.pi, J.size)
    J *= np.cos(f_) ** 2 / 2**0.04 + 2**0.04 * np.sin(f_) ** 2
check("発展4 誤り3：25回でのばらつきは ln2/√50 ≈ 0.098（乱数でも約 10%）", rd(math.log(2) / math.sqrt(50), 0.098, 3) and abs(np.sqrt(np.mean((J - 1) ** 2)) - 0.098) < 0.005)


def ramp(TT, th0):
    f = lambda s, Y: [Y[1], -((1 + min(s / TT, 1)) ** 2) * Y[0]]  # noqa: E731
    Y = solve_ivp(f, (0, TT), [math.sin(th0), math.cos(th0)], rtol=1e-9, atol=1e-11).y[:, -1]
    return ((Y[1] ** 2 + 4 * Y[0] ** 2) / 2 / 2) / 0.5


dev = lambda TT: max(abs(ramp(TT, th0) - 1) for th0 in np.linspace(0, math.pi, 9))  # noqa: E731
d1, d2 = dev(60.0), dev(240.0)
check("発展4 もう一歩：なめらかに変えると、1つ1つの J の変化も小さく、時間を長くするほど小さい", d2 < d1 < 0.02)


def pump(n):
    """ω を、q = 0 で小さく、折り返し点で大きくする向きに、1/4 周期ごとに 1.0 と 1.1 で切りかえる"""
    q_, p_ = 0.0, 1.0
    out = []
    for i in range(n):
        wv = 1.0 if i % 2 == 0 else 1.1
        q_, p_ = p_ / wv, -wv * q_   # 1/4 周期
        out.append(p_**2 / 2 + q_**2 / 2)
    return out


o = pump(80)
check("発展4 もう一歩：周期に合わせて ω を上げ下げすると、J は何倍にも増える（または減る位相もある）", max(o[-1] / o[1], o[1] / o[-1]) > 5)

# ══ 発展5　作用は、時間を進める変換の母関数 ═══════════════════════════
qb, qa, q1, t1 = sp.symbols("q_b q_a q_1 t_1", real=True)
S = lambda e, s, tt: m * w / (2 * sp.sin(w * tt)) * ((e**2 + s**2) * sp.cos(w * tt) - 2 * e * s)  # noqa: E731
vals = {m: 1.3, w: 0.9, t: 1.7, qa: 0.4, qb: -1.1}
tau = sp.symbols("tau", real=True)
path = qa * sp.cos(w * tau) + (qb - qa * sp.cos(w * t)) / sp.sin(w * t) * sp.sin(w * tau)
Ln = sp.lambdify(tau, (m / 2 * sp.diff(path, tau) ** 2 - m * w**2 * path**2 / 2).subs(vals))
check("発展5 (1) S は L の数値積分と一致", close(quad(Ln, 0, 1.7)[0], S(qb, qa, t).subs(vals), 1e-8))
v0, vt = sp.diff(path, tau).subs(tau, 0), sp.diff(path, tau).subs(tau, t)
check("発展5 両端の速度 q̇(0) = ω(q − q0cos)/sin、q̇(t) = ω(q cos − q0)/sin", zero(v0 - w * (qb - qa * sp.cos(w * t)) / sp.sin(w * t)) and zero(sp.simplify(vt - w * (qb * sp.cos(w * t) - qa) / sp.sin(w * t))))
Sf = S(qb, qa, t)
check("発展5 (2) ハミルトン-ヤコビ方程式、∂S/∂t の式", zero(sp.diff(Sf, qb) ** 2 / (2 * m) + m * w**2 * qb**2 / 2 + sp.diff(Sf, t)) and zero(sp.diff(Sf, t) + m * w**2 / (2 * sp.sin(w * t) ** 2) * (qb**2 + qa**2 - 2 * qb * qa * sp.cos(w * t))))
check("発展5 (2) ∂S/∂q = m q̇(t)、−∂S/∂q0 = m q̇(0)", zero(sp.simplify(sp.diff(Sf, qb) - m * vt)) and zero(sp.simplify(-sp.diff(Sf, qa) - m * v0)))
p0 = sp.symbols("p_0", real=True)
qs = sp.solve(sp.Eq(p0, -sp.diff(Sf, qa)), qb)[0]
ps = sp.diff(Sf, qb).subs(qb, qs)
check("発展5 (2) q = q0cos + (p0/mω)sin、p = −mωq0sin + p0cos", zero(qs - qa * sp.cos(w * t) - p0 / (m * w) * sp.sin(w * t)) and zero(sp.simplify(ps + m * w * qa * sp.sin(w * t) - p0 * sp.cos(w * t))))
check("発展5 (2) {q, p} = 1（q0、p0 で計算。面積の保存）", zero(sp.simplify(pb(qs, ps, [qa], [p0]) - 1)))
Sig = S(q1, qa, t1) + S(qb, q1, t - t1)
pm = sp.diff(S(q1, qa, t1), q1)
pp = -sp.diff(S(qb, q1, t - t1), q1)
q1s = sp.solve(sp.diff(Sig, q1), q1)[0]
num = {m: 1.3, w: 0.9, t: 1.7, t1: 0.6, qa: 0.4, qb: -1.1}
check("発展5 (3) 停留の q1 は、実際の運動の時刻 t1 の位置で、和は S(q, q0, t)", close(q1s.subs(num), path.subs(tau, t1).subs(num), 1e-10) and close(Sig.subs(q1, q1s).subs(num), Sf.subs(num), 1e-10) and zero(sp.diff(Sig, q1) - (pm - pp)))
c2 = sp.diff(Sig, q1, 2)
check("発展5 (3) 2階微分は mω sin ωt/(sin ωt1 sin ω(t−t1))、ωt < π で正", close(c2.subs(num), (m * w * sp.sin(w * t) / sp.sin(w * t1) / sp.sin(w * (t - t1))).subs(num), 1e-10) and float(c2.subs(num)) > 0)
dpi = sp.simplify(sp.diff(Sig, q1).subs(t, sp.pi / w))
check("発展5 (3) ωt = π：dΣ/dq1 = −mω(q + q0)/sin ωt1、q = −q0 で0", zero(sp.simplify(dpi + m * w * (qb + qa) / sp.sin(w * t1))) and zero(sp.simplify(dpi.subs(qb, -qa))))
check("発展5 ωt = π：どの p0 でも q = −q0、p = −p0", zero(qs.subs(t, sp.pi / w) + qa) and zero(sp.simplify((-m * w * qa * sp.sin(w * t) + p0 * sp.cos(w * t)).subs(t, sp.pi / w) + p0)))
check("発展5 極限：ω → 0 で m(q−q0)²/(2t)", zero(sp.limit(Sf, w, 0) - m * (qb - qa) ** 2 / (2 * t)))
check("発展5 数値：ωt = π/2 で S = −mωqq0、cos t + sin t の作用は −1", zero(Sf.subs(t, sp.pi / (2 * w)) + m * w * qb * qa) and close(quad(lambda s: ((math.cos(s) - math.sin(s)) ** 2 - (math.cos(s) + math.sin(s)) ** 2) / 2, 0, math.pi / 2)[0], -1))
fr = m * (qb - qa) ** 2 / (2 * t)
check("発展5 誤り1：自由な物体で ∂S/∂t = −m(q−q0)²/(2t²)、L は正。誤り2：P の符号を逆にすると {Q,P} = −1", zero(sp.diff(fr, t) + m * (qb - qa) ** 2 / (2 * t**2)) and pb(q, -p, [q], [p]) == -1)
check("発展5 誤り3：θ1 = θ2 = 120° では係数が負", math.sin(math.radians(240)) / math.sin(math.radians(120)) ** 2 < 0)

# ══ 総合1　穴から糸を引いて ════════════════════════════════════════
F, F0, el, cc = sp.symbols("F F_0 ell c", positive=True)
pr, pph, vr, vf, f1 = sp.symbols("p_r p_f v_r v_f phi_1", real=True)
L1 = m / 2 * (vr**2 + rv**2 * vf**2) - F * rv
H1 = pr**2 / (2 * m) + pph**2 / (2 * m * rv**2) + F * rv
check("総合1 (1) ルジャンドル変換", zero((sp.diff(L1, vr) * vr + sp.diff(L1, vf) * vf - L1) - H1.subs({pr: m * vr, pph: m * rv**2 * vf})))
check("総合1 (2) {p_φ, H} = 0、{φ, p_φ} = 1", zero(pb(pph, H1, [rv, f1], [pr, pph])) and pb(f1, pph, [rv, f1], [pr, pph]) == 1)
Ue = el**2 / (2 * m * rv**2) + F * rv
r0 = (el**2 / (m * F)) ** sp.Rational(1, 3)
pw = lambda e: sp.powsimp(sp.expand(sp.powdenest(e, force=True)), force=True)  # noqa: E731
n1 = {m: sp.Rational(1, 10), F: sp.Rational(8, 10), el: sp.Rational(1, 10)}
check("総合1 (3) つり合い r0、E0 = (3/2)Fr0、数値 0.50 m・0.60 J", zero(pw(sp.diff(Ue, rv).subs(rv, r0))) and zero(pw(Ue.subs(rv, r0) - sp.Rational(3, 2) * F * r0)) and close(r0.subs(n1), 0.5) and close(Ue.subs(n1).subs(rv, 0.5), 0.6))
check("総合1 (3) U_eff'' = 3ℓ²/(mr⁴)", zero(sp.diff(Ue, rv, 2) - 3 * el**2 / (m * rv**4)))
check("総合1 (4) ω_r² = 3F/(mr0)、φ̇0² = F/(mr0)、数値 6.9・4.0 rad/s、208°",
      zero(pw(sp.diff(Ue, rv, 2).subs(rv, r0) / m - 3 * F / (m * r0))) and zero(pw(el**2 / (m**2 * r0**4) - F / (m * r0)))
      and rd(4 * math.sqrt(3), 6.9, 1) and close(0.8 / 0.05, 16) and rd(360 / math.sqrt(3), 208, 0) and rd(360 / 1.73, 208, 0))


def polar(Ff, Y0, T, n=4000):
    f = lambda s, Y: [Y[1] / 0.1, 0.01 / (0.1 * Y[0] ** 3) - Ff(s), 0.1 / (0.1 * Y[0] ** 2)]  # noqa: E731
    return solve_ivp(f, (0, T), Y0, rtol=1e-10, atol=1e-12, t_eval=np.linspace(0, T, n), max_step=0.02)


so = polar(lambda s: 0.8, [0.49, 0.0, 0.0], 3.0, 60001)
mins = [so.y[2][i] for i in range(1, so.y.shape[1] - 1) if so.y[0][i] <= so.y[0][i - 1] and so.y[0][i] < so.y[0][i + 1]]
check("総合1 (4) 運動方程式を解いても、近い点の間隔は約 208°", abs(math.degrees(mins[1] - mins[0]) - 207.85) < 0.3)
Rp = sp.sqrt(2 * m * (E - F * rv) - el**2 / rv**2)
check("総合1 (5) ∂R'/∂ℓ = −ℓ/(r²R')、φ̇/ṙ = ℓ/(r²R')", zero(sp.diff(Rp, el) + el / (rv**2 * Rp)) and zero(el / (m * rv**2) / (Rp / m) - el / (rv**2 * Rp)))
Qn, Pn = sp.symbols("Q_n P_n", positive=True)
Hc = (Pn**2 / cc**2 / (2 * m) + el**2 / (2 * m * cc**2 * Qn**2) + F * cc * Qn)
check("総合1 (6) {Q, P} = 1、c³ = F0/F で H = c⁻²×（力 F0 の H）", zero(pb(rv / cc, cc * pr, [rv], [pr]) - 1) and zero(Hc.subs(F, F0 / cc**3) - (Pn**2 / (2 * m) + el**2 / (2 * m * Qn**2) + F0 * Qn) / cc**2))
check("総合1 (7) 円軌道：0.25 m、16 rad/s、2.4 J、増えた分 1.8 J", close((0.01 / (0.1 * 6.4)) ** (1 / 3), 0.25) and close(0.1 / (0.1 * 0.25**2), 16) and close(1.5 * 6.4 * 0.25, 2.4) and close(quad(lambda f_: (0.01 / (0.1 * f_)) ** (1 / 3), 0.8, 6.4)[0], 1.8) and close(1.5 * 0.4 * 3, 1.8))


def tp(Fv, Ev):
    s = np.roots([Fv, -Ev, 0, 0.05])
    s = sorted(z_.real for z_ in s if abs(z_.imag) < 1e-7 and z_.real > 0)
    return s


def Jr1(Fv, Ev):
    r1, r2_ = tp(Fv, Ev)
    c0, h0 = (r1 + r2_) / 2, (r2_ - r1) / 2
    return 2 * quad(lambda th_: math.sqrt(max(0, 0.2 * (Ev - Fv * (c0 + h0 * math.sin(th_))) - 0.01 / (c0 + h0 * math.sin(th_)) ** 2)) * h0 * math.cos(th_), -math.pi / 2, math.pi / 2)[0]


check("総合1 (7) E = 0.75 J の軌道と、力8倍・3.0 J の軌道は、J_r が同じで、折り返し点が 1/2", close(Jr1(0.8, 0.75), Jr1(6.4, 3.0), 1e-8) and np.allclose(np.array(tp(0.8, 0.75)) / 2, tp(6.4, 3.0)))
TT = 200.0
so = polar(lambda s: 0.8 * (1 + 7 * min(s / TT, 1)), [tp(0.8, 0.75)[0], 0.0, 0.0], TT, 2)
rf, pf = so.y[0][-1], so.y[1][-1]
Ef = pf**2 / 0.2 + 0.05 / rf**2 + 6.4 * rf
check("総合1 確かめ：F をゆっくり8倍にする数値計算で、E は 0.75 J の約4倍", abs(Ef / 0.75 - 4) < 0.02)
check("総合1 (8) E' = 3.4 J、因数分解、r = 0.14・0.50 m", close(0.6 + 5.6 * 0.5, 3.4) and zero(sp.expand((x - sp.Rational(1, 2)) * (sp.Rational(64, 10) * x**2 - sp.Rational(2, 10) * x - sp.Rational(1, 10)) - (sp.Rational(64, 10) * x**3 - sp.Rational(34, 10) * x**2 + sp.Rational(5, 100)))) and rd(tp(6.4, 3.4)[0], 0.14, 2) and close(tp(6.4, 3.4)[1], 0.5, 1e-6) and rd((0.2 + 1.61) / 12.8, 0.14, 2) and rd(math.sqrt(2.6), 1.61, 2))
so = polar(lambda s: 6.4, [0.5, 0.0, 0.0], 3.0)
check("総合1 (8) 運動方程式でも r は 0.1416〜0.50 m、J_r は0でない", close(so.y[0].min(), 0.1416, 2e-3) and close(so.y[0].max(), 0.5, 1e-6) and Jr1(6.4, 3.4) > 0.05)
# ばらつきの点の集まり：小さな三角形の面積（写像のヤコビアン）を、ゆっくり・急で調べる
def jac(Ff, T):
    h = 1e-4
    st = [polar(Ff, Y, T, 2).y[:2, -1] for Y in ([0.5 + h, 0, 0], [0.5 - h, 0, 0], [0.5, h, 0], [0.5, -h, 0])]
    return np.linalg.det(np.array([(st[0] - st[1]) / (2 * h), (st[2] - st[3]) / (2 * h)]).T)


check("総合1 (8) 点の集まりの面積は、ゆっくりでも急でも変わらない（ヤコビアン1）", close(jac(lambda s: 0.8 * (1 + 7 * min(s / 20, 1)), 20.0), 1, 1e-3) and close(jac(lambda s: 6.4, 3.0), 1, 1e-3))
def aps(Fv, Ev):
    """近い点から次の近い点までに回る角（度）。0.2(E−Fr) − 0.01/r² = 0.2F(r2−r)(r−r1)(r+r3)/r² を使う"""
    r1, r2_ = tp(Fv, Ev)
    r3 = 0.05 / (Fv * r1 * r2_)
    f = lambda r_: 0.1 / (r_ * math.sqrt(0.2 * Fv * (r_ + r3)))  # noqa: E731
    return math.degrees(2 * quad(lambda th_: f((r1 + r2_) / 2 + (r2_ - r1) / 2 * math.sin(th_)), -math.pi / 2, math.pi / 2)[0])


E47 = brentq(lambda Ev: aps(0.8, Ev) - 360 * 4 / 7, 0.601, 5)
check("総合1 (4) 回る角は、ずれ→0 で 360°/√3、振れが大きいほど小さい。0.36〜0.73 m の往復で 360°×4/7 = 206°", close(aps(0.8, 0.6 + 1e-7), 360 / math.sqrt(3), 1e-5) and aps(0.8, 0.61) > aps(0.8, 0.65) > aps(0.8, 0.75) > aps(0.8, 0.9) and rd(tp(0.8, E47)[0], 0.36, 2) and rd(tp(0.8, E47)[1], 0.73, 2) and rd(360 * 4 / 7, 206, 0))
so = polar(lambda s: 0.8, [tp(0.8, E47)[0], 0.0, 0.0], 7 * (lambda h: (Jr1(0.8, E47 + h) - Jr1(0.8, E47 - h)) / (2 * h))(1e-4), 2)
check("総合1 (4) その軌道は、運動方程式を解いても、7回の往復で4周して、もとに戻る", close(so.y[0][-1], tp(0.8, E47)[0], 1e-4) and close(so.y[2][-1], 8 * math.pi, 1e-4))
per = lambda Ev: (Jr1(6.4, Ev + 1e-4) - Jr1(6.4, Ev - 1e-4)) / 2e-4  # noqa: E731
check("総合1 (8) 往復の周期は軌道ごとに違う（E = 3.3 J と 3.5 J）", abs(per(3.3) / per(3.5) - 1) > 1e-3)
def cloud(acc, X, Y, T, n):
    """点の集まりをまとめて追う（4次のルンゲ-クッタ）。acc(t, X, Y) は (dX/dt, dY/dt)"""
    Z, h = np.array([X, Y]), T / n
    f = lambda s, Z_: np.array(acc(s, Z_[0], Z_[1]))  # noqa: E731
    for i in range(n):
        s = i * h
        k1 = f(s, Z)
        k2 = f(s + h / 2, Z + h / 2 * k1)
        k3 = f(s + h / 2, Z + h / 2 * k2)
        Z = Z + h / 6 * (k1 + 2 * k2 + 2 * k3 + f(s + h, Z + h * k3))
    return Z


wide = lambda s: s.max() - s.min()  # noqa: E731
an_ = np.linspace(0, 2 * np.pi, 72, endpoint=False)
pull = lambda s, r_, p_: (p_ / 0.1, 0.1 / r_**3 - 0.8 * (1 + 7 * min(s / 100, 1)))  # noqa: E731
wr = 0.1 * 4 * math.sqrt(3)  # 円軌道の点を囲む小さな軌道の、縦と横の幅の比 mω_r
o1 = [cloud(pull, 0.5 + 0.002 * np.cos(an_), 0.002 * wr * np.sin(an_), T_, 40000) for T_ in (100.0, 100.1)]
o2 = [cloud(pull, 0.5 + 0.002 * np.cos(an_), 0.0002 * wr * np.sin(an_), T_, 40000) for T_ in (100.0, 100.1)]
check("総合1 (8) ふちが小さな軌道の集まりは、ゆっくり8倍で、r の幅 1/2 倍・p_r の幅2倍（どの時刻でも）", all(abs(wide(o_[0]) / 0.004 - 0.5) < 0.02 and abs(wide(o_[1]) / (0.004 * wr) - 2) < 0.08 for o_ in o1))
check("総合1 (8) r だけに広い集まりでは、幅の倍率は 1/2・2 にならず、時刻とともに変わる", max(wide(o_[1]) / (0.0004 * wr) for o_ in o2) > 5 and abs(wide(o2[0][1]) / wide(o2[1][1]) - 1) > 0.5)
check("総合1 図2の折り返し点", np.allclose(tp(0.8, 0.65), (0.380256, 0.675548), atol=2e-6) and np.allclose(tp(0.8, 0.75), (0.317501, 0.851248), atol=2e-6) and np.allclose(tp(0.8, 0.90), (0.270439, 1.070456), atol=2e-6)
      and np.allclose(tp(6.4, 3.0), (0.158750, 0.425624), atol=2e-6) and np.allclose(tp(6.4, 3.4), (0.141596, 0.5), atol=2e-6))
check("総合1 確かめ：m r0 φ̇0² = F（0.80 N、6.4 N）", close(0.1 * 0.5 * 16, 0.8) and close(0.1 * 0.25 * 256, 6.4))
check("総合1 誤り1：糸の仕事 0.60 J、運動エネルギー 0.20→0.80 J、Fr 0.40→1.6 J（増え 1.2 J）", close(quad(lambda r_: 0.01 / (0.1 * r_**3), 0.25, 0.5)[0], 0.6) and close(0.05 * (0.5 * 4) ** 2, 0.2) and close(0.05 * (0.25 * 16) ** 2, 0.8) and close(6.4 * 0.25 - 0.4, 1.2))
check("総合1 誤り2：360°×√3 ≈ 624°。誤り3：急に引いた瞬間の力 −5.6 N", rd(360 * math.sqrt(3), 624, 0) and close(0.01 / (0.1 * 0.125) - 6.4, -5.6))
check("総合1 もう一歩：U = −α/r では c = α0/α", zero((-al / (cc * Qn)).subs(al, b / cc) + b / (cc**2 * Qn)))

# ══ 総合2　動く谷にのせて粒子を運ぶ ═══════════════════════════════
v2 = sp.symbols("v_2", positive=True)
Hv = p**2 / (2 * m) - U0 * sp.cos(k * (q - v2 * t))
G = Hv - v2 * p
check("総合2 (1) dG/dt = 0、∂H/∂t = −v ∂H/∂q", zero(pb(G, Hv, [q], [p]) + sp.diff(G, t)) and zero(sp.diff(Hv, t) + v2 * sp.diff(Hv, q)))
check("総合2 (1) G の変換：δq = ε(q̇ − v)、δp = εṗ", zero(sp.diff(G, p) - (sp.diff(Hv, p) - v2)) and zero(-sp.diff(G, q) + sp.diff(Hv, q)))
X = sp.Function("X")(t)
F2 = (q - X) * (PP + m * sp.diff(X, t))
Hx = p**2 / (2 * m) - U0 * sp.cos(k * (q - X))
K = (Hx.subs(p, sp.diff(F2, q)) + sp.diff(F2, t)).subs(q, QQ + X)
check("総合2 (2) Q = q − X、p = P + mẊ、K の式", zero(sp.diff(F2, PP) - q + X) and zero(sp.diff(F2, q) - PP - m * sp.diff(X, t)) and zero(K - (PP**2 / (2 * m) - U0 * sp.cos(k * QQ) + m * sp.diff(X, t, 2) * QQ - m * sp.diff(X, t) ** 2 / 2)))
sep = 2 * sp.sqrt(m * U0) * sp.cos(k * QQ / 2)
check("総合2 (3) ω0、セパラトリクス、S0 = 16√(mU0)/k", zero(sp.diff(-U0 * sp.cos(k * QQ), QQ, 2).subs(QQ, 0) - U0 * k**2) and zero(sp.simplify(sep**2 / (2 * m) - U0 * sp.cos(k * QQ) - U0)) and zero(2 * sp.integrate(sep, (QQ, -sp.pi / k, sp.pi / k)) - 16 * sp.sqrt(m * U0) / k))
check("総合2 (4) |kQ| < 2π/3 → 2/3", close(2 * math.acos(0.5), 2 * math.pi / 3) and close(2 * math.pi / 3 / math.pi, 2 / 3))


def carried(vv, n=2000, T=200.0, dt=0.01):
    """止まって並んだ n 個の粒子を、速さ vv の谷の中で、面積を保つ刻み方で追い、谷についていく割合を数える"""
    Q_ = np.linspace(-np.pi, np.pi, n, endpoint=False) + np.pi / n
    Q0, P_ = Q_.copy(), np.full(n, -vv)
    for _ in range(int(T / dt)):
        P_ = P_ - dt / 2 * np.sin(Q_)
        Q_ = Q_ + dt * P_
        P_ = P_ - dt / 2 * np.sin(Q_)
    return np.mean(np.abs(Q_ - Q0) < 2 * np.pi)


c1, c2_ = carried(1.0), carried(2.02)
check("総合2 (4) 2000個の粒子を数値で追うと、約 67%。速さ 2√(U0/m) をこえると0", rd(c1 * 100, 67, 0) and c2_ == 0)
Uf = lambda s: -math.cos(s) + 0.5 * s  # noqa: E731
xu = -5 * math.pi / 6
xr = brentq(lambda s: Uf(s) - Uf(xu), -math.pi / 6, math.pi)
Sa = 2 * quad(lambda s: math.sqrt(max(0, 2 * (Uf(xu) - Uf(s)))), xu, xr, limit=200)[0]
check("総合2 (5) つり合いの点 −π/6（安定）、−5π/6（不安定）、面積は約 S0/3", close(math.sin(-math.pi / 6), -0.5) and close(math.sin(xu), -0.5) and math.cos(-math.pi / 6) > 0 > math.cos(xu) and abs(Sa / 16 - 1 / 3) < 1e-3)
bq = lambda K_, lo, hi: brentq(lambda s: Uf(s) - K_, lo, hi)  # noqa: E731
xs_ = -math.pi / 6
check("総合2 図2(b)の端：−1.109144・0、−1.641712・0.366893・−3.421926、K = −0.442972 で 0.675209、1.102584、1.446987",
      close(bq(-1.0, xu, xs_), -1.109144, 1e-5) and abs(bq(-1.0, xs_, 1.5)) < 1e-6 and close(bq(-0.75, xu, xs_), -1.641712, 1e-5) and close(bq(-0.75, xs_, 1.5), 0.366893, 1e-5) and close(bq(-0.75, -5, xu), -3.421926, 1e-5)
      and close(Uf(xu), -0.442972, 1e-5) and close(xr, 0.675209, 1e-5) and close(bq(0.1, xs_, 2.4), 1.102584, 1e-5) and close(bq(0.6, xs_, 2.4), 1.446987, 1e-5))
# 谷いっぱいの粒子で、a をゆっくり上げる
N_ = 6000
Q_ = rng.uniform(-np.pi, np.pi, N_)
P_ = rng.uniform(-2, 2, N_)
ins = P_**2 / 2 - np.cos(Q_) < 1
Q_, P_ = Q_[ins], P_[ins]
TT, dt = 1500.0, 0.05
for i in range(int(TT / dt)):
    aa = 0.5 * (i + 0.5) * dt / TT
    P_ = P_ - dt / 2 * (np.sin(Q_) + aa)
    Q_ = Q_ + dt * P_
    P_ = P_ - dt / 2 * (np.sin(Q_) + aa)
stay = np.mean((P_**2 / 2 - np.cos(Q_) + 0.5 * Q_ < Uf(xu)) & (Q_ > xu) & (Q_ < xr))
check(f"総合2 (5) 数値でも、残る割合は約 1/3（{stay:.3f}）", abs(stay - 1 / 3) < 0.03)
ac = sp.symbols("a_c", positive=True)
Qs = -ac / w**2 * (1 - sp.cos(w * t))
check("総合2 (6) 加速中の Q の式、残る振れ幅 (2a/ω0²)|sin(ω0t1/2)|", zero(sp.diff(Qs, t, 2) + w**2 * Qs + ac) and zero(Qs**2 + (sp.diff(Qs, t) / w) ** 2 - (2 * ac / w**2 * sp.sin(w * t / 2)) ** 2))


def resid(t1_, a_=0.01):
    """近似しない運動（k = m = U0 = 1）で、加速をやめたあとの振れ幅"""
    f = lambda s, Y: [Y[1], -math.sin(Y[0]) - a_]  # noqa: E731
    Y = solve_ivp(f, (0, t1_), [0, 0], rtol=1e-11, atol=1e-14).y[:, -1]
    return math.acos(1 - (Y[1] ** 2 / 2 + 1 - math.cos(Y[0])))


check("総合2 (6) 近似なしでも、t1 = 2π/ω0 で残る揺れは、t1 = π/ω0 のときの 0.1% より小さい", resid(2 * math.pi) / resid(math.pi) < 1e-3 and close(resid(math.pi), 0.02, 0.01))
check("総合2 (7) J = πmω0A²、U0 を16倍で位置 1/2、運動量2倍", zero(2 * sp.pi / w * m * w**2 * A**2 / 2 - sp.pi * m * w * A**2) and close(4 ** (-0.5), 0.5) and close(4 * 4 ** (-0.5), 2))
check("総合2 誤り1：止まっていた粒子はどれも H ≤ U0。誤り2：∂F2/∂t を忘れると Q̇ = P/m + Ẋ", max(-math.cos(s) for s in np.linspace(-4, 4, 999)) <= 1 and zero(sp.diff(Hx.subs(p, PP + m * sp.diff(X, t)), PP) - PP / m - sp.diff(X, t)))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
