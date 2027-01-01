#!/usr/bin/env python3
"""第25巻 第13節「等角写像」の式・図・確認問題の検算（書き手の直しの検算）。
check_v25.py と同じ書き方：1項目ごとに OK / NG を1行で出し、すべて OK なら終了コード 0。
使い方: python3 -B ja/volumes/v25/checks/check_sec13.py

本文・図・確認問題・別冊で、直しのときに書いた式と数値を確かめる。
  ・交わる角（符号つき）が f'(z0) をかけても変わらないこと、z̄ では符号が反対になること
  ・図13.1：曲線と一歩の矢印、写したあとの曲線と矢印が式と合うこと
  ・例1と z^n：θ の範囲で値を決めた z^n の正則性・導関数・流れ関数・速さ、n ≥ 1/2 の理由
  ・例2：主値の √z の写り方、(√z)' = 1/(2√z)、E = −∇V、電場の向きと単位
  ・図13.3：放物線の焦点と準線、直交、電場の矢印の向き、静電ポテンシャルの等しい刻み
  ・確認問題13.1〜13.3 と別冊の解答
"""
import cmath
import math
import random

import sympy as sp

x, y = sp.symbols("x y", real=True)
z, w = sp.symbols("z w")
th = sp.symbols("theta", real=True)
r_, U_, A_, eps = sp.symbols("r U A epsilon", positive=True)
n_ = sp.symbols("n", positive=True)
I, pi = sp.I, sp.pi
ok = True
random.seed(13)


def check(name, cond):
    global ok
    res = bool(cond) if isinstance(cond, bool) else bool(sp.simplify(cond))
    print(("OK  " if res else "NG  ") + name)
    ok &= res


def close(name, a, b, tol=1e-9):
    global ok
    res = abs(complex(a) - complex(b)) < tol * max(1, abs(complex(b)))
    print(("OK  " if res else "NG  ") + f"{name}  （{complex(a):.10g} と {complex(b):.10g}）")
    ok &= res


def eq(a, b):
    d = sp.simplify(sp.expand(sp.sympify(a) - sp.sympify(b)))
    if d == 0:
        return True
    if not d.free_symbols:
        return abs(complex(sp.N(d, 30))) < 1e-25
    return False


def angle(a, b):
    """符号つきの角：b の偏角 − a の偏角（−π〜π に直す）。"""
    return cmath.phase(b / a)


def branch(zz, lo):
    """偏角を lo ≤ θ < lo + 2π の範囲から選んだ (r, θ)。"""
    t = cmath.phase(zz)
    while t < lo:
        t += 2 * math.pi
    while t >= lo + 2 * math.pi:
        t -= 2 * math.pi
    return abs(zz), t


def zpow(zz, n, lo=0.0):
    """本文の約束：θ を lo から 2π の幅でとって z^n = r^n e^{inθ}（隅では lo = 0）。"""
    rr, t = branch(zz, lo)
    return rr**n * cmath.exp(1j * n * t)


def cdiff(f, zz, h=1e-6):
    """複素微分の数値：実軸の向きと虚軸の向きの差の比（2つが一致すれば、その点で微分できている）。"""
    dx = (f(zz + h) - f(zz - h)) / (2 * h)
    dy = (f(zz + 1j * h) - f(zz - 1j * h)) / (2j * h)
    return dx, dy


# ── 交わる角を保つ ───────────────────────────────
a1, a2, h1s, h2s = sp.symbols("a1 a2 h1 h2")
check("本文 f'(z0) をかけても比 h2/h1 は同じ（符号つきの角 α が変わらない）",
      eq((a1 * h2s) / (a1 * h1s), h2s / h1s))
bad = 0
for _ in range(200):
    h1 = complex(random.uniform(-1, 1), random.uniform(-1, 1))
    h2 = complex(random.uniform(-1, 1), random.uniform(-1, 1))
    a = complex(random.uniform(-2, 2), random.uniform(-2, 2))
    if abs(angle(a * h1, a * h2) - angle(h1, h2)) > 1e-12:
        bad += 1
    if abs(angle(h1.conjugate(), h2.conjugate()) + angle(h1, h2)) > 1e-12:
        bad += 1
check("本文 200例：f'(z0) をかけると α はそのまま、z̄ では α が −α になる", bad == 0)
z0 = 1 + 1j
errs = []
for e in (1e-1, 1e-3, 1e-6):
    h = e * cmath.exp(0.7j)
    errs.append(abs((z0 + h) ** 2 - z0**2 - 2 * z0 * h) / abs(h))
check("本文 有限の一歩のずれ ÷ 一歩の長さ → 0（z²、z0 = 1 + i、ε = 10⁻¹, 10⁻³, 10⁻⁶）",
      all(abs(er - e) < 1e-9 for er, e in zip(errs, (1e-1, 1e-3, 1e-6))))
funcs = [(lambda q: q**3, lambda q: 3 * q**2), (cmath.exp, cmath.exp), (lambda q: 1 / q, lambda q: -1 / q**2),
         (cmath.log, lambda q: 1 / q)]
bad = 0
for f, fp in funcs:
    for _ in range(50):
        zz = complex(random.uniform(0.3, 1.5), random.uniform(-1.2, 1.2))
        h1 = 1e-6 * cmath.exp(1j * random.uniform(-3, 3))
        h2 = 1e-6 * cmath.exp(1j * random.uniform(-3, 3))
        if abs(angle(f(zz + h1) - f(zz), f(zz + h2) - f(zz)) - angle(h1, h2)) > 1e-4:
            bad += 1
check("本文 z³・e^z・1/z・Log z の 200例で、小さな一歩の像の符号つきの角が元と同じ", bad == 0)
check("本文 z² の原点（f' = 0）では、角 π/4 が π/2 に2倍になる",
      abs(angle(1e-3 ** 2, (1e-3 * cmath.exp(1j * math.pi / 4)) ** 2) - math.pi / 2) < 1e-12)

# ── 図13.1（本当に正則な写像 f(p) = a p + 0.12 p² で写した図） ─────────
H1, H2 = 1.5 + 0.28j, 0.47 + 1.4j
C1, C2 = -0.05 + 0.2j, 0.2 - 0.04j
a_fig = 0.8 * cmath.exp(1j * math.radians(40))
g1 = lambda t: t * H1 + t * t * C1  # noqa: E731
g2 = lambda t: t * H2 + t * t * C2  # noqa: E731
ffig = lambda p: a_fig * p + 0.12 * p * p  # noqa: E731
tg = lambda g: (g(1e-7) - g(-1e-7)) / 2e-7  # noqa: E731
check("図13.1(a) 2本の曲線は z0 を通り、そこでの向きが h1・h2",
      g1(0) == 0 and g2(0) == 0 and abs(tg(g1) - H1) < 1e-6 and abs(tg(g2) - H2) < 1e-6)
check("図13.1(b) 写した曲線の向きは f'(z0)h1・f'(z0)h2（矢印と同じ）",
      abs(tg(lambda t: ffig(g1(t))) - a_fig * H1) < 1e-6 and abs(tg(lambda t: ffig(g2(t))) - a_fig * H2) < 1e-6)
al_a, al_b = angle(H1, H2), angle(a_fig * H1, a_fig * H2)
check(f"図13.1 α は (a)(b) で同じ {math.degrees(al_a):.1f}°、正なので h1 から h2 へ反時計回り",
      abs(al_a - al_b) < 1e-12 and al_a > 0)
check("図13.1(b) 一歩は 40° 回って 0.8 倍（回って縮む）",
      abs(abs(a_fig) - 0.8) < 1e-12 and abs(math.degrees(cmath.phase(a_fig)) - 40) < 1e-9)

# ── 調和関数を写して解く・例1 ─────────────────────
u, v = sp.symbols("u v", real=True)
check("本文 U w² の流れ関数 2Uuv も実軸（v = 0）で0（境界の条件だけでは決まらない）",
      eq(sp.im(sp.expand(U_ * (u + I * v) ** 2)), 2 * U_ * u * v))
psi1 = sp.im(sp.expand(U_ * (x + I * y) ** 2))
check("例1 ψ = Im(U z²) = 2Uxy、壁 x = 0・y = 0 で0", eq(psi1, 2 * U_ * x * y) and psi1.subs(x, 0) == 0 and psi1.subs(y, 0) == 0)
Fc = sp.expand(2 * U_ * (x + I * y))  # F_x − iF_y
Fx, Fy = sp.re(Fc), -sp.im(Fc)
check("例1 F = 2U(x, −y)", eq(Fx, 2 * U_ * x) and eq(Fy, -2 * U_ * y))
check("例1 y 軸の壁の上で下向き、x 軸の壁の上で右向き",
      Fx.subs(x, 0) == 0 and sp.ask(sp.Q.negative(Fy.subs(x, 0)), sp.Q.positive(y)) and Fy.subs(y, 0) == 0
      and sp.ask(sp.Q.positive(Fx.subs(y, 0)), sp.Q.positive(x)))
check("例1 速さ 2U|z|", eq(sp.sqrt(Fx**2 + Fy**2), 2 * U_ * sp.sqrt(x**2 + y**2)))
check("例1 流線は xy が一定（F が ∇(xy) に垂直）", eq(Fx * sp.diff(x * y, x) + Fy * sp.diff(x * y, y), 0))
check("例1 第15巻 第1節：(x, −y, 0) の 2U 倍、∇(x² − y²) = 2(x, −y)、φ = Re(Uz²) = U(x² − y²)",
      eq(Fx - 2 * U_ * x, 0) and eq(sp.diff(x**2 - y**2, x), 2 * x) and eq(sp.diff(x**2 - y**2, y), -2 * y)
      and eq(sp.re(sp.expand(U_ * (x + I * y) ** 2)), U_ * (x**2 - y**2)))
for p, q in (((0.355, 1.97), (0.43, 1.63)), ((1.55, 0.452), (1.9, 0.368))):
    # 矢印は流線の上の2点を結ぶ短い弦なので、弦のまん中での F の向きと比べる
    d = (q[0] - p[0], q[1] - p[1])
    fx, fy = (p[0] + q[0]) / 2, -(p[1] + q[1]) / 2
    cosang = (d[0] * fx + d[1] * fy) / math.hypot(*d) / math.hypot(fx, fy)
    check(f"図13.2 矢印 {p}→{q} は流線 xy ≈ 0.7 の上にあり、F と同じ向き（cos = {cosang:.5f}）",
          abs(p[0] * p[1] - 0.7) < 0.01 and abs(q[0] * q[1] - 0.7) < 0.01 and cosang > 0.999)
bad = 0
for _ in range(200):
    rr, t = random.uniform(0.01, 3), random.uniform(0, math.pi / 2)
    ww = (rr * cmath.exp(1j * t)) ** 2
    if ww.imag < -1e-12 or abs(cmath.phase(ww) - 2 * t) > 1e-9:
        bad += 1
check("例1 z² は第1象限を上半分の平面へ写す（偏角が2倍、200点）", bad == 0)
check("例1 (z²)' = 2z は原点だけで0", sp.solve(sp.diff(z**2, z), z) == [0])

# ── 角 π/n の隅：θ の範囲で値を決めた z^n ─────────────
psin = U_ * r_**n_ * sp.sin(n_ * th)
phin = U_ * r_**n_ * sp.cos(n_ * th)
check("z^n ψ = U rⁿ sin nθ は θ = 0, π/n で0", psin.subs(th, 0) == 0 and sp.simplify(psin.subs(th, pi / n_)) == 0)
check("z^n 極形式のコーシー-リーマン（n が整数でなくても成り立つ）",
      eq(sp.diff(phin, r_) - sp.diff(psin, th) / r_, 0) and eq(sp.diff(psin, r_) + sp.diff(phin, th) / r_, 0))
bad = 0
for nn in (0.5, 2 / 3, 1, 1.5, 2, 3):
    for _ in range(40):
        t = random.uniform(1e-3, math.pi / nn - 1e-3)
        if math.sin(nn * t) <= 0:
            bad += 1
check("z^n ψ は隅の中（0 < θ < π/n）で正（n = 1/2, 2/3, 1, 3/2, 2, 3）", bad == 0)
bad = 0
for nn in (1, 1.5, 2, 3):
    for _ in range(40):
        t = random.uniform(0, math.pi / nn)
        zz = random.uniform(0.1, 2) * cmath.exp(1j * t)
        if abs(zpow(zz, nn) - cmath.exp(nn * cmath.log(zz))) > 1e-9:
            bad += 1
check("z^n n ≥ 1 なら、θ の範囲で決めた値は主値 e^{n Log z} と同じ", bad == 0)
zz = cmath.exp(1j * 3 * math.pi / 2)
pv, br = cmath.sqrt(zz), zpow(zz, 0.5)
check(f"z^n n = 1/2、θ = 3π/2 の点：主値は {pv:.3f}（下半分）、θ の範囲で決めた値は {br:.3f}（上半分）",
      pv.imag < 0 and br.imag > 0 and abs(br - (-math.sqrt(0.5) + 1j * math.sqrt(0.5))) < 1e-12)
wa, wb = zpow(1j, 1 / 3), cmath.exp(1j * (math.pi / 2 + 2 * math.pi) / 3)
check("z^n n = 1/3（角 3π > 2π）では、同じ点 z = i に2つの w が対応する（隅が平面の中に収まらない）",
      abs(wa - wb) > 0.5 and abs(wa**3 - 1j) < 1e-12 and abs(wb**3 - 1j) < 1e-12)
bad = 0
for nn in (0.5, 2 / 3, 1.5, 3):
    for _ in range(30):
        t = random.uniform(0.05, math.pi / nn - 0.05)
        zz = random.uniform(0.2, 2) * cmath.exp(1j * t)
        dx, dy = cdiff(lambda q: zpow(q, nn), zz)
        target = nn * zpow(zz, nn - 1)
        if abs(dx - dy) > 1e-5 or abs(dx - target) > 1e-5:
            bad += 1
check("z^n θ の範囲で決めた z^n は隅の中で微分でき、導関数は同じ θ で決めた n z^{n−1}（120点）", bad == 0)
L = sp.log(r_) + I * th
check("z^n L = ln r + iθ は e^L = z、z^n = e^{nL}、e^{nL}/z = z^{n−1}（同じ θ）",
      eq(sp.exp(L), r_ * sp.exp(I * th)) and eq(sp.exp(n_ * L) / sp.exp(L), sp.exp((n_ - 1) * L)))
check("z^n 速さ |nU z^{n−1}| = nU r^{n−1}",
      eq(sp.Abs(n_ * U_ * r_ ** (n_ - 1) * sp.exp(I * (n_ - 1) * th)), n_ * U_ * r_ ** (n_ - 1)))
check("z^n n = 3 で 3Ur²、n = 1/2 で (U/2) r^{−1/2}、n = 1 で一様な流れ U",
      eq((n_ * U_ * r_ ** (n_ - 1)).subs(n_, 3), 3 * U_ * r_**2)
      and eq((n_ * U_ * r_ ** (n_ - 1)).subs(n_, sp.Rational(1, 2)), U_ / 2 * r_ ** sp.Rational(-1, 2))
      and eq(sp.diff(U_ * z, z), U_))
check("z^n 隅の点で (z^n)' は n > 1 なら0、n < 1 なら無限大に近づく（r = 10⁻⁸）",
      abs(3 * (1e-8) ** 2) < 1e-15 and abs(0.5 * (1e-8) ** -0.5) > 1e3)
check("z^n 単位：U は m^{2−n}/s、速さ nU r^{n−1} は m^{(2−n)+(n−1)}/s = m/s",
      sp.simplify((2 - n_) + (n_ - 1)) == 1)
Fn = lambda t: 0.5 * cmath.exp(1j * t / 2)  # noqa: E731  F_x + iF_y（U = 1、r = 1）
check("別冊13.2 n = 1/2：上側（θ → 0）で +x 向き、下側（θ → 2π）で −x 向き",
      abs(Fn(0) - 0.5) < 1e-12 and abs(Fn(2 * math.pi) + 0.5) < 1e-12)
check("別冊13.2 n = 1/2 の F_x − iF_y = (U/2) z^{−1/2}（θ の範囲で決めた値）の共役が (U/2) r^{−1/2} e^{iθ/2}",
      all(abs((0.5 * zpow(cmath.exp(1j * t), -0.5)).conjugate() - Fn(t)) < 1e-12 for t in (0.3, 2.0, 4.0, 6.0)))

# ── 例2：板の縁の電場 ───────────────────────────
bad = 0
for _ in range(200):
    t = random.uniform(-math.pi + 1e-6, math.pi - 1e-6)
    zz = random.uniform(0.01, 4) * cmath.exp(1j * t)
    ww = cmath.sqrt(zz)
    if ww.real <= 0 or abs(ww * ww - zz) > 1e-12 or abs(ww - math.sqrt(abs(zz)) * cmath.exp(1j * t / 2)) > 1e-12:
        bad += 1
check("例2 主値の √z = √r e^{iθ/2} は、負の実軸を除いた平面を右半分の平面へ写す（200点）", bad == 0)
check("例2 板の上側（θ → π）は正の虚軸へ、下側（θ → −π）は負の虚軸へ",
      abs(cmath.sqrt(4 * cmath.exp(1j * (math.pi - 1e-12))) - 2j) < 1e-9 and abs(cmath.sqrt(4 * cmath.exp(-1j * (math.pi - 1e-12))) + 2j) < 1e-9)
check("例2 w 平面：V = Re(−Aw) = −Au は虚軸で0、E_u − iE_v = A なので電場は (A, 0)",
      eq(sp.re(-A_ * (u + I * v)), -A_ * u) and sp.re(-A_ * (u + I * v)).subs(u, 0) == 0 and eq(-sp.diff(-A_ * w, w), A_))
Vp = -A_ * sp.sqrt(r_) * sp.cos(th / 2)
check("例2 V = −A√r cos(θ/2) は板の上下（θ = ±π）で0", Vp.subs(th, pi) == 0 and Vp.subs(th, -pi) == 0)
check("例2 V は板のまわり（−π < θ < π）で負", all(math.cos(t / 2) > 0 for t in [-3.1 + 0.62 * k for k in range(11)]))
check("例2 (√z)' = 1/(2√z)（SymPy）", eq(sp.diff(sp.sqrt(z), z), 1 / (2 * sp.sqrt(z))))
check("例2 逆の関数から：z = w² で dz/dw = 2w、その逆数 1/(2w)", eq(sp.diff(w**2, w), 2 * w))
bad = 0
for _ in range(100):
    t = random.uniform(-math.pi + 0.05, math.pi - 0.05)
    zz = random.uniform(0.1, 3) * cmath.exp(1j * t)
    dx, dy = cdiff(cmath.sqrt, zz)
    if abs(dx - dy) > 1e-5 or abs(dx - 1 / (2 * cmath.sqrt(zz))) > 1e-5:
        bad += 1
check("例2 主値の √z は切れ目の外で微分でき、導関数は 1/(2√z)（100点）", bad == 0)
A0 = 1.7
Vnum = lambda X, Y: -A0 * cmath.sqrt(complex(X, Y)).real  # noqa: E731
bad = 0
for _ in range(100):
    t = random.uniform(-math.pi + 0.05, math.pi - 0.05)
    zz = random.uniform(0.1, 3) * cmath.exp(1j * t)
    hh = 1e-6
    Ex = -(Vnum(zz.real + hh, zz.imag) - Vnum(zz.real - hh, zz.imag)) / (2 * hh)
    Ey = -(Vnum(zz.real, zz.imag + hh) - Vnum(zz.real, zz.imag - hh)) / (2 * hh)
    if abs(complex(Ex, -Ey) - A0 / (2 * cmath.sqrt(zz))) > 1e-5:
        bad += 1
check("例2 E_x − iE_y = A/(2√z) は E = −∇V と一致（100点）", bad == 0)
check("例2 |E| = A/(2√r)", eq(sp.Abs(A_ / (2 * sp.sqrt(r_) * sp.exp(I * th / 2))), A_ / (2 * sp.sqrt(r_))))
Edir = lambda t: cmath.exp(1j * t / 2)  # noqa: E731  E_x + iE_y の向き
check("例2 電場の向き：板のすぐ上で上向き、すぐ下で下向き、縁の正面で +x（どれも板から離れる）",
      abs(Edir(math.pi) - 1j) < 1e-12 and abs(Edir(-math.pi) + 1j) < 1e-12 and abs(Edir(0) - 1) < 1e-12)
check("例2 確かめ：正の実軸で V = −A√x、−dV/dx = A/(2√x)",
      eq(Vp.subs({th: 0, r_: x}), -A_ * sp.sqrt(x)) and eq(-sp.diff(-A_ * sp.sqrt(x), x), A_ / (2 * sp.sqrt(x))))
check("例2 単位：A は V/m^{1/2}、|E| = A/(2√r) は V·m^{−1/2−1/2} = V/m",
      sp.Rational(-1, 2) - sp.Rational(1, 2) == -1)
check("例2 r が 1/4 で電場は2倍", eq((1 / sp.sqrt(r_ / 4)) / (1 / sp.sqrt(r_)), 2))

# ── 図13.3 ─────────────────────────────────────
bad = 0
for c in (0.4, 0.8, 1.2):
    for t in (-1.5, -0.7, 0.0, 0.4, 1.3):
        zz = complex(c + 1j * t) ** 2
        if abs(abs(zz) - (2 * c * c - zz.real)) > 1e-12:  # 焦点（原点）までの距離 = 準線 x = 2c² までの距離
            bad += 1
        if abs(cmath.sqrt(zz).real - c) > 1e-12:
            bad += 1
for d in (0.4, 0.8, 1.2, -0.4, -0.8, -1.2):
    for s in (0.0, 0.3, 0.9, 1.4):
        zz = complex(s, d) ** 2
        if abs(abs(zz) - (zz.real + 2 * d * d)) > 1e-12:  # 準線 x = −2d²
            bad += 1
check("図13.3 実線 Re√z = c・破線 Im√z = d は、どちらも縁（原点）を焦点とする放物線", bad == 0)
bad = 0
for c in (0.4, 0.8, 1.2):
    for d in (0.4, 0.8, 1.2, -0.4, -0.8, -1.2):
        t1 = 2 * complex(c, d)        # 実線 (c + it)² の接線（t = d）
        t2 = 2j * complex(c, d)       # 破線 (s + id)² の接線（s = c）を 90° 回したもの
        if abs(cmath.phase(t2 / t1) - math.pi / 2) > 1e-12:
            bad += 1
check("図13.3 実線と破線は、交わるところで直交する", bad == 0)
bad = 0
for d in (0.4, 0.8, 1.2, -0.4, -0.8, -1.2):
    m = min(2.0 / (2 * abs(d)), math.sqrt(1.8 + d * d))
    s0 = 0.5 * m
    zz = complex(s0, d) ** 2
    Eh = (1 / (2 * cmath.sqrt(zz))).conjugate()  # E_x + iE_y（A = 1）
    arrow = complex(s0, d)                         # 図の矢印の向き（s が増える向き）
    if abs(cmath.phase(Eh / arrow)) > 1e-12 or (complex(-d * d, 0).real > 0):
        bad += 1
check("図13.3 破線の矢印は電場の向き（板から離れる向き）、破線は板の上の点 (−d², 0) から出る", bad == 0)
pots = [-c for c in (0.4, 0.8, 1.2)]
check("図13.3 等ポテンシャル線の静電ポテンシャルは −0.4A, −0.8A, −1.2A で等しい刻み",
      abs((pots[0] - pots[1]) - (pots[1] - pots[2])) < 1e-12)
gaps = [0.16, 0.64 - 0.16, 1.44 - 0.64]
check("図13.3 縁の正面で、等ポテンシャル線の間隔は 0.16, 0.48, 0.80（縁に近いほど狭い）",
      all(abs(g - e) < 1e-12 for g, e in zip(gaps, (0.16, 0.48, 0.80))))
check("図13.3(a)→(b) w 平面の縦線 u = c・横線 v = d を z = w² で写すと、(c + it)²・(s + id)²",
      eq(sp.expand((sp.Symbol("c", real=True) + I * th) ** 2), sp.Symbol("c", real=True) ** 2 - th**2 + 2 * I * sp.Symbol("c", real=True) * th))

# ── 確認問題と別冊 ─────────────────────────────
fp0 = 2 * (1 + I)
im1, im2 = sp.expand(fp0 * I * eps), sp.expand(fp0 * eps)
check("13.1(1) f'(z0)h1 = 2(−1 + i)ε、f'(z0)h2 = 2(1 + i)ε", eq(im1, 2 * (-1 + I) * eps) and eq(im2, 2 * (1 + I) * eps))
check("13.1(1) 内積 (−1)(1) + (1)(1) = 0 で直交", (-1) * 1 + 1 * 1 == 0)
check("13.1(1) 回る向き：もとの α = 0 − π/2 = −π/2、像も π/4 − 3π/4 = −π/2（時計回り）",
      abs(angle(1j, 1) + math.pi / 2) < 1e-12 and abs(angle(2 * (-1 + 1j), 2 * (1 + 1j)) + math.pi / 2) < 1e-12
      and eq(sp.arg(2 * (-1 + I)), 3 * pi / 4) and eq(sp.arg(2 * (1 + I)), pi / 4))
check("13.1(1) f'(z0) = 2(1 + i) = 2√2 e^{iπ/4}（45° 回って 2√2 倍）",
      eq(sp.Abs(fp0), 2 * sp.sqrt(2)) and eq(sp.arg(fp0), pi / 4))
check("13.1(2) arg z = 0, π/4 の像は arg = 0, π/2（角が2倍）", eq(sp.arg(sp.exp(I * pi / 4) ** 2), pi / 2))
Vt = lambda t: -A_ * sp.sqrt(r_) * sp.cos(t / 2)  # noqa: E731
Ec = lambda t: A_ / (2 * sp.sqrt(r_)) * sp.exp(-I * t / 2)  # noqa: E731  E_x − iE_y
check("13.3(1) θ → π：E_x = 0、E_y = A/(2√r)", eq(sp.re(Ec(pi)), 0) and eq(-sp.im(Ec(pi)), A_ / (2 * sp.sqrt(r_))))
check("13.3(1) θ → −π：E_x = 0、E_y = −A/(2√r)", eq(sp.re(Ec(-pi)), 0) and eq(-sp.im(Ec(-pi)), -A_ / (2 * sp.sqrt(r_))))
check("13.3(1) 板の上下で V = 0（本文の式）", Vt(pi) == 0 and Vt(-pi) == 0)
Phc = sp.expand(I * A_ * (x + I * y) ** 2)
Vc = sp.re(Phc)
check("13.3(2) w 平面：V = Re(iAw) = −Av は実軸で0、−dΦ/dw = −iA から電場 (0, A)",
      eq(sp.re(I * A_ * (u + I * v)), -A_ * v) and eq(-sp.diff(I * A_ * w, w), -I * A_))
check("13.3(2) Φ = iAz² = iA(x² − y²) − 2Axy、V = −2Axy", eq(Phc, I * A_ * (x**2 - y**2) - 2 * A_ * x * y) and eq(Vc, -2 * A_ * x * y))
check("13.3(2) 2枚の板（x 軸・y 軸）の上で V = 0", Vc.subs(y, 0) == 0 and Vc.subs(x, 0) == 0)
Ecc = sp.expand(-sp.diff(I * A_ * z**2, z).subs(z, x + I * y))
check("13.3(2) E_x − iE_y = −2iAz = 2Ay − 2iAx、E = 2A(y, x) = −∇V",
      eq(Ecc, 2 * A_ * y - 2 * I * A_ * x) and eq(-sp.diff(Vc, x), 2 * A_ * y) and eq(-sp.diff(Vc, y), 2 * A_ * x))
check("13.3(2) |E| = 2Ar で、隅に近づくと0", eq(sp.sqrt((2 * A_ * y) ** 2 + (2 * A_ * x) ** 2), 2 * A_ * sp.sqrt(x**2 + y**2)))
check("13.3(2) 板の上の電場は板に垂直で、隅の中へ向く（x 軸の上で (0, 2Ax)、y 軸の上で (2Ay, 0)）",
      eq((2 * A_ * y).subs(y, 0), 0) and eq((2 * A_ * x).subs(x, 0), 0))

# ── 深追い注意 ──────────────────────────────────
a_ = sp.symbols("a", positive=True)
G_ = sp.symbols("Gamma", positive=True)
psi_cyl = U_ * (r_ - a_**2 / r_) * sp.sin(th) - G_ / (2 * pi) * sp.log(r_)
Phi_cyl = U_ * (r_ * sp.exp(I * th) + a_**2 / (r_ * sp.exp(I * th))) - I * G_ / (2 * pi) * (sp.log(r_) + I * th)
check("深追い 円柱の流れ＋渦：ψ = U(r − a²/r) sin θ − (Γ/2π) ln r",
      eq(sp.im(sp.expand_complex(Phi_cyl)), psi_cyl))
check("深追い 渦を足しても、円柱の表面 r = a は流線（ψ が一定）", eq(sp.diff(psi_cyl.subs(r_, a_), th), 0))

print("すべて OK" if ok else "NG があります")
raise SystemExit(0 if ok else 1)
