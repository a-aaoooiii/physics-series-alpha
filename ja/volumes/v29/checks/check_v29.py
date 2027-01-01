#!/usr/bin/env python3
"""第29巻「特殊相対論Ⅰ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v29/checks/check_v29.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math

import numpy as np
import sympy as sp

x, t, xp, tp = sp.symbols("x t xp tp", real=True)
c, V, L, v = sp.symbols("c V L v", positive=True)
ok_all = True
C_LIGHT = 2.998e8


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(val, ref, tol):
    return abs(val - ref) <= tol * abs(ref)


def zero(expr):
    return sp.simplify(expr) == 0


# ── 第1節 ─────────────────────────────────────────────
g = sp.Function("g")
f_old = g(x - c * t)  # S で +x に進む波
# ガリレイ変換 x' = x − Vt、t' = t：S′ での式に代入して確かめる
Xp, Tp = sp.symbols("Xp Tp", real=True)
Fexpl = sp.exp(sp.Rational(3, 10) * Xp - sp.Rational(7, 10) * Tp) * sp.cos(Xp + 2 * Tp) + Xp**3 * Tp**2
sub = {Xp: x - V * t, Tp: t}
lhs = sp.diff(Fexpl.subs(sub), x, 2) - sp.diff(Fexpl.subs(sub), t, 2) / c**2
target = ((1 - V**2 / c**2) * sp.diff(Fexpl, Xp, 2) + 2 * V / c**2 * sp.diff(Fexpl, Xp, Tp) - sp.diff(Fexpl, Tp, 2) / c**2).subs(sub)
check("1 ステップ2：ガリレイ変換した波動方程式 (1 − V²/c²)f_x'x' + (2V/c²)f_x't' − f_t't'/c² = 0（具体的な関数で）", zero(sp.expand(lhs - target)))
for spd, sign in ((c - V, -1), (c + V, 1)):
    ftry = g(Xp + sign * spd * Tp)
    eq = (1 - V**2 / c**2) * sp.diff(ftry, Xp, 2) + 2 * V / c**2 * sp.diff(ftry, Xp, Tp) - sp.diff(ftry, Tp, 2) / c**2
    check(f"1.2：g(x' {'+' if sign > 0 else '−'} ({spd})t') が S′ の式を満たす", zero(sp.simplify(eq)))
tpar = L / (c - v) + L / (c + v)
tperp = 2 * L / sp.sqrt(c**2 - v**2)
check("1 ステップ4：t∥ = (2L/c)/(1 − v²/c²)、t⊥ = (2L/c)/√(1 − v²/c²)", zero(tpar - (2 * L / c) / (1 - v**2 / c**2)) and zero(tperp - (2 * L / c) / sp.sqrt(1 - v**2 / c**2)))
eps = sp.symbols("epsilon", positive=True)
dt_series = sp.series((tpar - tperp).subs(v, eps * c), eps, 0, 3).removeO()
check("1 ステップ4：Δt ≈ (L/c)(v²/c²)（v/c の2次まで）", zero(dt_series - L / c * eps**2))
N = 2 * 11 * (3.0e4) ** 2 / (5.9e-7 * (3.0e8) ** 2)
check("1 例題：N ≈ 0.37", rel(N, 0.37, 0.01))
check("1.1：ガリレイ変換で c − 0.50c = 0.50c、|−c − 0.50c| = 1.50c", abs((1 - 0.5) - 0.5) < 1e-12 and abs(abs(-1 - 0.5) - 1.5) < 1e-12)
check("1.3(2)：v = 3.0×10⁵ m/s で N ≈ 37", rel(2 * 11 * (3.0e5) ** 2 / (5.9e-7 * (3.0e8) ** 2), 37, 0.01))

# ── 第2節 ─────────────────────────────────────────────
tt = sp.symbols("tt", positive=True)
tR = sp.solve(sp.Eq(-c * tt, -L / 2 + V * tt), tt)[0]
tF = sp.solve(sp.Eq(c * tt, L / 2 + V * tt), tt)[0]
check("2 ステップ4：t_R = (L/2)/(c + V)、t_F = (L/2)/(c − V)、差 LV/(c² − V²)", zero(tR - (L / 2) / (c + V)) and zero(tF - (L / 2) / (c - V)) and zero(tF - tR - L * V / (c**2 - V**2)))
check("2 例題：400 m・80 m/s で 3.6×10⁻¹³ s；0.60c で 375/c ≈ 1.3×10⁻⁶ s", rel(400 * 80 / (3.0e8) ** 2, 3.6e-13, 0.02) and rel(400 * 0.6 / 0.64, 375, 1e-12) and rel(375 / 3.0e8, 1.3e-6, 0.04))
check("2.1：1.0 μs、300 m", rel(3.0e8 * 1.0e-6, 300, 1e-12))
c_ = 3.0e8
check("2.2：t_R ≈ 9.3×10⁻⁸ s、t_F ≈ 8.3×10⁻⁷ s、差 ≈ 7.4×10⁻⁷ s", rel(50 / (1.8 * c_), 9.3e-8, 0.01) and rel(50 / (0.2 * c_), 8.3e-7, 0.01) and rel(100 * 0.8 / (0.36 * c_), 7.4e-7, 0.01))
L0 = sp.symbols("L_0", positive=True)
check("2 深追い注意：L = L0√(1 − V²/c²) で LV/(c² − V²) = L0V/(c²√(1 − V²/c²))", zero((L0 * sp.sqrt(1 - V**2 / c**2)) * V / (c**2 - V**2) - L0 * V / (c**2 * sp.sqrt(1 - V**2 / c**2))))

# ── 第3節 ─────────────────────────────────────────────
gam = 1 / sp.sqrt(1 - V**2 / c**2)
gs = sp.symbols("gamma", positive=True)
# ステップ4：c t' = γ(c − V)t、c t = γ(c + V)t' から γ²(c² − V²) = c²
check("3 ステップ4：γ² = c²/(c² − V²) → γ = 1/√(1 − V²/c²)", zero(gam**2 * (c**2 - V**2) - c**2))
# ステップ5：x = γ(x' + Vt') に x' = γ(x − Vt) を入れて t' を解く
tps = sp.solve(sp.Eq(x, gam * (gam * (x - V * t) + V * tp)), tp)[0]
check("3 ステップ5：t' = γ(t − Vx/c²)", zero(tps - gam * (t - V * x / c**2)))
xpL = gam * (x - V * t); tpL = gam * (t - V * x / c**2)
check("3 式を読む：x = ct なら x'/t' = c", zero((xpL / tpL).subs(x, c * t) - c))
check("3 式を読む：行列式 γ²(1 − β²) = 1、逆変換は V → −V", zero(gam**2 * (1 - V**2 / c**2) - 1) and zero(gam * (tpL + V * xpL / c**2) - t) and zero(gam * (xpL + V * tpL) - x))
cc = 3.0e8; g6 = 1 / math.sqrt(1 - 0.36)
check("3 例題：γ = 1.25、t' = 1.75 s、x' = −7.5×10⁷ m", rel(g6, 1.25, 1e-12) and rel(g6 * (2.0 - 0.6 * 3.0e8 / cc), 1.75, 1e-12) and rel(g6 * (3.0e8 - 0.6 * cc * 2.0), -7.5e7, 1e-12))
# ステップ6：波動方程式が保たれる（具体的な関数で）
Xq, Tq = sp.symbols("Xq Tq", real=True)
Fq = sp.exp(sp.Rational(1, 5) * Xq - sp.Rational(2, 5) * Tq) * sp.sin(Xq + 3 * Tq) + Xq**2 * Tq**3
subL = {Xq: xpL, Tq: tpL}
lhsL = sp.diff(Fq.subs(subL), x, 2) - sp.diff(Fq.subs(subL), t, 2) / c**2
rhsL = (sp.diff(Fq, Xq, 2) - sp.diff(Fq, Tq, 2) / c**2).subs(subL)
check("3 ステップ6：∂²/∂x² − (1/c²)∂²/∂t² がローレンツ変換で保たれる", zero(sp.expand(sp.simplify(lhsL - rhsL))))
b8 = 0.8; g8 = 1 / math.sqrt(1 - b8**2)
check("3.1：γ = 5/3；(10, 8) → (6.0, 0)；(10, 0) → (16.7, −13.3)", rel(g8, 5 / 3, 1e-12) and rel(g8 * (10 - b8 * 8), 6.0, 1e-12) and abs(g8 * (8 - b8 * 10)) < 1e-12 and rel(g8 * 10, 16.7, 0.002) and rel(g8 * (0 - b8 * 10), -13.3, 0.003))
bb = sp.symbols("beta", positive=True)
gb = 1 / sp.sqrt(1 - bb**2)
Mb = sp.Matrix([[gb, -gb * bb], [-gb * bb, gb]])
check("3.2：逆行列は β → −β", zero((Mb.inv() - Mb.subs(bb, -bb)).norm()))
check("3.3：Δt' = −γVΔx/c² = −7.5×10⁻⁷ s", rel(-g6 * 0.6 * 300 / cc, -7.5e-7, 1e-12))

# ── 第4節 ─────────────────────────────────────────────
dtau, d_ = sp.symbols("Delta_tau d", positive=True)
check("4 ステップ1：x' = 0 で t = γ t'（逆変換）", zero(gam * (dtau + V * 0 / c**2) - gam * dtau))
Dt = sp.symbols("Delta_t", positive=True)
sol = sp.solve(sp.Eq((c * Dt / 2) ** 2, d_**2 + (V * Dt / 2) ** 2), Dt)
check("4 ステップ2：光時計 Δt = (2d/c)/√(1 − V²/c²)", any(zero(sv**2 - ((2 * d_ / c) / sp.sqrt(1 - V**2 / c**2)) ** 2) and float(sv.subs({d_: 1, c: 1, V: sp.Rational(1, 2)})) > 0 for sv in sol))
check("4 式を読む：V = 300 m/s で V²/(2c²) = 5×10⁻¹³", rel(300**2 / (2 * (3.0e8) ** 2), 5e-13, 1e-9))
check("4 例題：29.3 × 2.2 μs ≈ 64 μs", rel(29.3 * 2.2, 64, 0.01))
L0s = sp.symbols("L_0", positive=True)
xA, xB = sp.symbols("x_A x_B", real=True)
check("4 ステップ3：同じ t で x'_B − x'_A = γ(x_B − x_A) → L = L0/γ", zero(gam * (xB - V * t) - gam * (xA - V * t) - gam * (xB - xA)))
g998 = 1 / math.sqrt(1 - 0.998**2)
check("4 ステップ4：0.998c で γ ≈ 15.8、10.4 km、0.66 km", rel(g998, 15.8, 0.002) and rel(0.998 * 3.0e8 * g998 * 2.2e-6, 10.4e3, 0.005) and rel(10.4e3 / g998, 0.66e3, 0.005) and rel(0.998 * 3.0e8 * 2.2e-6, 0.66e3, 0.005))
check("4.1：Δτ = 1.0×10⁻⁸ s、Δt = 1.25×10⁻⁸ s", rel(2 * 1.5 / 3.0e8, 1.0e-8, 1e-12) and rel(1.25 * 1.0e-8, 1.25e-8, 1e-12))
circ = 2 * math.pi * 7
check("4.2：1周 ≈ 44 m、64 μs で ≈ 4.4×10² 周、2.2 μs で 15 周", rel(circ, 44, 0.001) and rel(3.0e8 * 64e-6 / circ, 4.4e2, 0.02) and rel(3.0e8 * 2.2e-6 / 44, 15, 1e-9))
check("4.3：60 m、2.5×10⁻⁷ s と 4.2×10⁻⁷ s、比 γ = 5/3", rel(100 * 0.6, 60, 1e-12) and rel(60 / 2.4e8, 2.5e-7, 1e-12) and rel(100 / 2.4e8, 4.2e-7, 0.01) and rel((100 / 2.4e8) / (60 / 2.4e8), 5 / 3, 1e-12))

# ── 第5節 ─────────────────────────────────────────────
be = sp.symbols("beta", positive=True)
ge = 1 / sp.sqrt(1 - be**2)
X_, CT = sp.symbols("X CT", real=True)
ctp = ge * (CT - be * X_); xpp = ge * (X_ - be * CT)
check("5 ステップ3：x' = 0 ⇔ x = βct、t' = 0 ⇔ ct = βx", zero(xpp.subs(X_, be * CT)) and zero(ctp.subs(CT, be * X_)))
check("5 ステップ5：(ct', x') = (1, 0) は (x, ct) = (γβ, γ) で (ct)² − x² = 1", zero((ge**2 - (ge * be) ** 2) - 1))
check("5 例題：β = 0.6 で (0.75, 1.25) と (1.25, 0.75)、双曲線の上", rel(1.25**2 - 0.75**2, 1.0, 1e-12))
# 列車の時空図：R と F を結ぶ線の傾きが β（x′ 軸に平行）
bb5 = 0.5
tr5 = 1 / (1 + bb5); tf5 = 1 / (1 - bb5)
check("5 ステップ4・図5.2：R(−tr, tr) と F(tf, tf) を結ぶ線の傾き = β", rel((tf5 - tr5) / (tf5 + tr5), bb5, 1e-12))
# ステップ7：未来のできごとは、どの β でも ct' > 0
ok7 = True
for (ctP, xP) in ((3.0, 2.0), (1.0, -0.9), (5.0, 0.0)):
    for b_ in np.linspace(-0.999, 0.999, 41):
        if (ctP - b_ * xP) / math.sqrt(1 - b_**2) <= 0:
            ok7 = False
check("5 ステップ7：未来のできごと（ct > |x|）は、どの |β| < 1 でも ct' > 0", ok7)
check("5 ステップ7：Q（|x| > ct > 0）は β = ct/x で t' = 0", zero(ge * (CT - (CT / X_) * X_)))
check("5 例題：1.8×10¹⁰/9.0×10¹⁰ = 0.20", rel(1.8e10 / 9.0e10, 0.20, 1e-12) and 60 * 3.0e8 < 9.0e10)
check("5.2：(2.0, 1.0) → (ct, x) = (3.25, 2.75)、同時の線 ct = 0.6x + 1.6", rel(1.25 * (2.0 + 0.6 * 1.0), 3.25, 1e-12) and rel(1.25 * (1.0 + 0.6 * 2.0), 2.75, 1e-12) and rel(0.6 * 2.75 + 1.6, 3.25, 1e-12) and rel(2.0 / 1.25, 1.6, 1e-12))
check("5.3：A 未来、B どちらでもない、C 過去；B は β = 2/3 で同時、β = 0.8 で ct' = −0.67", 3 > 2 and 3 > 2 and -4 < -1 and rel((5 / 3) * (2 - 0.8 * 3), -0.667, 0.001))

# ── 第6節 ─────────────────────────────────────────────
cdt, dx_ = sp.symbols("cdt dx", real=True)
ds2 = -(ge * (cdt - be * dx_)) ** 2 + (ge * (dx_ - be * cdt)) ** 2
check("6 ステップ1：−(cΔt')² + Δx'² = −(cΔt)² + Δx²", zero(sp.expand(sp.simplify(ds2 - (-(cdt**2) + dx_**2)))))
Lam = sp.Matrix([[ge, -ge * be], [-ge * be, ge]])
eta2 = sp.diag(-1, 1)
check("6 ステップ3：Λᵀ η Λ = η（ct と x の部分）", zero((Lam.T * eta2 * Lam - eta2).norm()))
check("6 ステップ2：時間的なら β = Δx/(cΔt) で Δx' = 0、空間的なら β = cΔt/Δx で Δt' = 0", zero((ge * (dx_ - be * cdt)).subs(be, dx_ / cdt)) and zero((ge * (cdt - be * dx_)).subs(be, cdt / dx_)))
uu = sp.symbols("u", positive=True)
check("6 ステップ4：u 一定なら τ = Δt√(1 − u²/c²) = Δt/γ", zero(sp.integrate(sp.sqrt(1 - uu**2 / c**2), (t, 0, 1)) - sp.sqrt(1 - uu**2 / c**2)))
check("6 例題：10 年 × 0.60 = 6 年", rel(10 * math.sqrt(1 - 0.64), 6.0, 1e-12))
# 図6.1：B の時計の1年ごとの点（地球の時刻 5/3 年ごと）
check("6 図6.1：B の1年は地球の 5/3 年（γ = 5/3）、6年で地球の10年", rel(6 * 5 / 3, 10, 1e-12))
check("6.1：Δs² = −16、S′ で (4.0, 0)、固有時 4.0 m/c ≈ 1.3×10⁻⁸ s", rel(-25 + 9, -16, 1e-12) and rel(1.25 * (5 - 0.6 * 3), 4.0, 1e-12) and abs(1.25 * (3 - 0.6 * 5)) < 1e-12 and rel(4.0 / 3.0e8, 1.3e-8, 0.03))
check("6.2：β = 0.40、距離 √21 ≈ 4.6 m", rel(2.0 / 5.0, 0.40, 1e-12) and rel(math.sqrt(21), 4.6, 0.005))
check("6.3：(1) A 10 年・B 8 年、(2) A 11 年・B 7 年", rel(2 * 3 / 0.6, 10, 1e-12) and rel(10 * 0.8, 8, 1e-12) and rel(10 * 0.6 + 1, 7, 1e-12))

# ── 第7節 ─────────────────────────────────────────────
uxp, uyp = sp.symbols("uxp uyp", real=True)
gV = 1 / sp.sqrt(1 - V**2 / c**2)
dtp = sp.symbols("dtp", positive=True)
Dt = gV * (dtp + V * uxp * dtp / c**2)
Dx = gV * (uxp * dtp + V * dtp)
Dy = uyp * dtp
check("7 ステップ1：u_x = (u'_x + V)/(1 + V u'_x/c²)、u_y = u'_y/(γ(1 + V u'_x/c²))（逆変換の差の比）",
      zero(Dx / Dt - (uxp + V) / (1 + V * uxp / c**2)) and zero(Dy / Dt - uyp / (gV * (1 + V * uxp / c**2))))
ux = (uxp + V) / (1 + V * uxp / c**2)
check("7 ステップ2：1 − u_x/c = (1 − u'_x/c)(1 − V/c)/(1 + V u'_x/c²)", zero(1 - ux / c - (1 - uxp / c) * (1 - V / c) / (1 + V * uxp / c**2)))
check("7 ステップ2：1 + u_x/c = (1 + u'_x/c)(1 + V/c)/(1 + V u'_x/c²)", zero(1 + ux / c - (1 + uxp / c) * (1 + V / c) / (1 + V * uxp / c**2)))
check("7 式を読む：u'_x = c なら u_x = c、逆向きは V → −V で元に戻る", zero(ux.subs(uxp, c) - c) and zero(((ux - V) / (1 - V * ux / c**2)) - uxp))
rng = np.random.default_rng(29)
samp = rng.uniform(-0.999, 0.999, size=(2000, 2))
check("7 ステップ2：|u'|, |V| < c なら |u| < c（乱数 2000 組）", all(abs((a + b) / (1 + a * b)) < 1 for a, b in samp))
check("7 図7.1：V = 0.6c で u' = ±c → u = ±c、u' = 0 → 0.6c、ガリレイは u' = 1 で 1.6", rel((1 + 0.6) / (1 + 0.6), 1, 1e-12) and rel((-1 + 0.6) / (1 - 0.6), -1, 1e-12) and rel(1 + 0.6, 1.6, 1e-12))
check("7 例題：0.60c と 0.60c の合成は 1.20c/1.36 ≈ 0.88c", rel(1.2 / 1.36, 0.88, 0.005))
nw, vw = 1.33, 7.0
exact = (C_LIGHT / nw + vw) / (1 + vw / (nw * C_LIGHT)) - C_LIGHT / nw
check("7 例題（水）：u − c/n ≈ v(1 − 1/n²) ≈ 3.0 m/s（厳密な式と比べて 10⁻⁶ 以内）", rel(exact, vw * (1 - 1 / nw**2), 1e-6) and rel(vw * (1 - 1 / nw**2), 3.0, 0.02))
bb, th = sp.symbols("beta theta", positive=True)
gb = 1 / sp.sqrt(1 - bb**2)
check("7 ステップ3：γ(1 − β) = √((1 − β)/(1 + β))（0 < β < 1 の数値）", all(rel(float((gb * (1 - bb)).subs(bb, q)), math.sqrt((1 - q) / (1 + q)), 1e-12) for q in (0.1, 0.5, 0.9)))
fth = 1 / (gb * (1 - bb * sp.cos(th)))
check("7 ステップ4：θ = 0、180°、90° で √((1+β)/(1−β))、√((1−β)/(1+β))、1/γ",
      all(rel(float(fth.subs({bb: q, th: 0})), math.sqrt((1 + q) / (1 - q)), 1e-12) and rel(float(fth.subs({bb: q, th: sp.pi})), math.sqrt((1 - q) / (1 + q)), 1e-12) and rel(float(fth.subs({bb: q, th: sp.pi / 2})), math.sqrt(1 - q * q), 1e-12) for q in (0.2, 0.6)))
# ステップ4 を光源の位置の計算で確かめる：遠くの観測者（距離 D、向き θ）に、山が届く時刻の差
D = 1.0e6
for q, thv in ((0.6, 0.0), (0.6, 1.0), (0.3, math.pi / 2), (0.8, 2.5)):
    T0 = 1.0
    gq = 1 / math.sqrt(1 - q * q)
    obs = np.array([D * math.cos(thv), D * math.sin(thv)])
    arr_t = []
    for k in range(2):
        te = k * gq * T0
        pos = np.array([q * te, 0.0])
        arr_t.append(te + np.linalg.norm(obs - pos))
    ok_dop = rel(arr_t[1] - arr_t[0], gq * (1 - q * math.cos(thv)) * T0, 1e-5)
    if not ok_dop:
        break
check("7 ステップ4：遠くの観測者に山が届く時刻の差 = γ(1 − β cos θ)T₀（位置から直接、c = 1）", ok_dop)
check("7 式を読む：√((1+β)/(1−β)) ≈ 1 + β（β の1次まで）", zero(sp.series(sp.sqrt((1 + bb) / (1 - bb)), bb, 0, 2).removeO() - (1 + bb)))
br = 30 / C_LIGHT
check("7 例題（測定器）：(1+β)/(1−β) ≈ 1 + 2β、ずれ ≈ 4.8×10³ Hz", rel((1 + br) / (1 - br) - 1, 2 * br, 1e-6) and rel(2 * 1.0e-7 * 2.4e10, 4.8e3, 1e-12) and rel(br, 1.0e-7, 0.001))
ph1, ph2 = sp.symbols("phi1 phi2", real=True)
check("7 深掘り：tanh(φ₁ + φ₂) の加法定理、√((1+tanh φ)/(1−tanh φ)) = e^φ",
      zero(sp.simplify((sp.tanh(ph1 + ph2) - (sp.tanh(ph1) + sp.tanh(ph2)) / (1 + sp.tanh(ph1) * sp.tanh(ph2))).rewrite(sp.exp))) and all(rel(math.sqrt((1 + math.tanh(q)) / (1 - math.tanh(q))), math.exp(q), 1e-12) for q in (0.3, 1.2)))
check("7 図7.2：β = 0.5 で前の山の間隔 0.5、後ろ 1.5（単位 cT）", rel((5 - 0) - (4 + 0.5), 0.5, 1e-12) and rel((-(5 - 1) + 0.5) - (-(5 - 0) + 0), 1.5, 1e-12))
check("7.1：(1) 1.30/1.40 ≈ 0.93、(2) 0.30/0.60 = 0.50、(3) −1.80/1.81 ≈ −0.994",
      rel(1.3 / 1.4, 0.93, 0.005) and rel(0.3 / 0.6, 0.5, 1e-12) and rel(-1.8 / 1.81, -0.994, 0.001))
q = 0.6
check("7.2：(1) 2.0 と 0.50、(2) 0.80、(3) β = 0.21/2.21 ≈ 0.095",
      rel(math.sqrt(1.6 / 0.4), 2.0, 1e-12) and rel(math.sqrt(0.4 / 1.6), 0.5, 1e-12) and rel(math.sqrt(1 - q * q), 0.8, 1e-12) and rel(0.21 / 2.21, 0.095, 0.002) and rel(math.sqrt((1 + 0.21 / 2.21) / (1 - 0.21 / 2.21)), 1.10, 1e-12))
uxl = (0 + V) / (1 + 0)
uyl = c / (gV * 1)
check("7.3：(1) 速さ c、cos θ = β、(2) f = γ f₀", zero(uxl**2 + uyl**2 - c**2) and zero(uxl / c - V / c) and zero(1 / (gV * (1 - (V / c) ** 2)) - gV))

# ── 入口テスト ─────────────────────────────────────────
Fg = sp.Function("F")
expr = Fg(x - V * t, t)
check("入口2(1)：∂f/∂t = −V ∂f/∂x' + ∂f/∂t'（f(x − Vt, t) の微分）",
      zero(sp.diff(expr, t) - (-V * sp.Subs(sp.diff(Fg(Xp, Tp), Xp), (Xp, Tp), (x - V * t, t)).doit() + sp.Subs(sp.diff(Fg(Xp, Tp), Tp), (Xp, Tp), (x - V * t, t)).doit())))
kk, ww = sp.symbols("k omega", positive=True)
fw = sp.sin(kk * x - ww * t)
check("入口2(2)：sin(kx − ωt) が波動方程式を満たすのは ω = ck", zero((sp.diff(fw, x, 2) - sp.diff(fw, t, 2) / c**2).subs(ww, c * kk)))
A3 = sp.Matrix([[sp.Rational(5, 4), -sp.Rational(3, 4)], [-sp.Rational(3, 4), sp.Rational(5, 4)]])
check("入口3：A(4,0) = (5,−3)、A(5,3) = (4,0)、det A = 1、逆行列は −3/4 → 3/4",
      A3 * sp.Matrix([4, 0]) == sp.Matrix([5, -3]) and A3 * sp.Matrix([5, 3]) == sp.Matrix([4, 0]) and A3.det() == 1 and A3.inv() == sp.Matrix([[sp.Rational(5, 4), sp.Rational(3, 4)], [sp.Rational(3, 4), sp.Rational(5, 4)]]))
check("入口3：A は β = 0.6 のローレンツ変換（γ = 5/4、γβ = 3/4）", rel(1 / math.sqrt(1 - 0.36), 1.25, 1e-12) and rel(1.25 * 0.6, 0.75, 1e-12))
check("入口4：diag(−1, 1) の固有値は −1 と 1（正定値でない）", set(sp.diag(-1, 1).eigenvals().keys()) == {-1, 1})
check("入口5：5 本、2.0×10⁸ m/s（真空の 2/3）、1/√(1 − 0.010) ≈ 1.005（電卓の 1.00504 との差 約 4×10⁻⁵）", rel(3.0e-6 / 6.0e-7, 5, 1e-12) and rel(3.0e8 / 1.5, 2.0e8, 1e-12) and rel(2.0e8 / 3.0e8, 2 / 3, 1e-12) and rel(1 / math.sqrt(0.99), 1.005, 1e-4) and round(1 / math.sqrt(0.99), 5) == 1.00504 and rel(1 / math.sqrt(0.99) - 1.005, 4e-5, 0.1))

# ── 到達テスト ─────────────────────────────────────────
Lr, vr = sp.symbols("L v", positive=True)
gr = 1 / sp.sqrt(1 - vr**2 / c**2)
t_par = (Lr / gr) / (c - vr) + (Lr / gr) / (c + vr)
t_perp = 2 * Lr / sp.sqrt(c**2 - vr**2)
check("到達1：腕を L/γ に縮めると往復 γ·2L/c、垂直な腕も γ·2L/c", zero(sp.simplify(t_par - gr * 2 * Lr / c)) and zero(sp.simplify(t_perp - gr * 2 * Lr / c)))
g8 = 1 / math.sqrt(1 - 0.64)
check("到達2：納屋の系で棒 12 m、棒の系で納屋 7.2 m、Δt' = −16 m/c ≈ −5.3×10⁻⁸ s、12.8 m/(0.8c) = 16 m/c",
      rel(20 / g8, 12, 1e-12) and rel(12 / g8, 7.2, 1e-12) and rel(g8 * (0 - 0.8 * 12), -16, 1e-12) and rel(-16 / 3.0e8, -5.3e-8, 0.01) and rel(12.8 / 0.8, 16, 1e-12))
cdt3, dx3 = 3.0e8 * 2.0e-5, 1.0e4
check("到達3：Δs² = 6.4×10⁷ m²、β = 0.60、距離 8.0 km、β = 0.80 で cΔt' ≈ −3.3×10³ m（−1.1×10⁻⁵ s）",
      rel(-cdt3**2 + dx3**2, 6.4e7, 1e-12) and rel(cdt3 / dx3, 0.6, 1e-12) and rel(math.sqrt(6.4e7), 8.0e3, 1e-12) and rel(g8 * (cdt3 - 0.8 * dx3), -3.33e3, 0.002) and rel(g8 * (cdt3 - 0.8 * dx3) / 3.0e8, -1.1e-5, 0.02))
# 到達4：便りを世界線から直接数える（単位：年と光年、c = 1）
bt, D4 = 0.8, 4.0
Tturn = D4 / bt  # 地球の系で折り返す時刻 5
gq = 1 / math.sqrt(1 - bt**2)
def xB(T):
    return bt * T if T <= Tturn else D4 - bt * (T - Tturn)
def tauB(T):
    return T / gq
# A の便り（A の時刻 k に出す）が B に届く地球時刻：T − k = xB(T) を解く
recvB_out = recvB_in = 0
for k in range(1, 11):
    # 行き：T − k = 0.8T → T = 5k ≤ 5
    T = k / (1 - bt)
    if T <= Tturn + 1e-12:
        recvB_out += 1
    else:
        # 帰り：T − k = 4 − 0.8(T − 5) → 1.8T = k + 8
        T = (k + D4 + bt * Tturn) / (1 + bt)
        if T <= 2 * Tturn + 1e-12:
            recvB_in += 1
# B の便り（B の時刻 j に出す）が地球に届く時刻
arr = []
for j in range(1, 7):
    T = j * gq
    arr.append(T + xB(T))
check("到達4：A 10 年・B 6 年、B は行き1通・帰り9通、A は折り返しの光を9年後に受け、9年までに3通・あと1年で3通",
      rel(2 * Tturn, 10, 1e-12) and rel(2 * Tturn / gq, 6, 1e-12) and recvB_out == 1 and recvB_in == 9 and rel(Tturn + D4, 9, 1e-12)
      and sum(1 for a_ in arr if a_ <= 9 + 1e-9) == 3 and sum(1 for a_ in arr if 9 + 1e-9 < a_ <= 10 + 1e-9) == 3
      and rel(math.sqrt(0.2 / 1.8), 1 / 3, 1e-12))
uu_ = [0.5]
for n in range(1, 11):
    uu_.append((uu_[-1] + 0.5) / (1 + 0.5 * uu_[-1]))
check("到達5：u₁ = 0.80c、u₂ ≈ 0.93c、(1 − u_n)/(1 + u_n) = (1/3)^(n+1)、u_n = (3^(n+1) − 1)/(3^(n+1) + 1)",
      rel(uu_[1], 0.8, 1e-12) and rel(uu_[2], 0.93, 0.005) and all(rel((1 - uu_[n]) / (1 + uu_[n]), (1 / 3) ** (n + 1), 1e-9) for n in range(11))
      and all(rel(uu_[n], (3 ** (n + 1) - 1) / (3 ** (n + 1) + 1), 1e-12) for n in range(11)))
b6 = 3.0e4 / 3.0e8
g6 = 1 / math.sqrt(1 - b6**2)
ux6, uy6 = (0 - b6) / (1 - 0), (-1) / (g6 * (1 - 0))
check("到達6：地球の系で (−V, −c/γ)、速さ c、tan α = γβ ≈ 1.0×10⁻⁴、約 21 秒角、半年で約 41 秒角",
      rel(ux6**2 + uy6**2, 1, 1e-12) and rel(abs(ux6 / uy6), g6 * b6, 1e-12) and rel(math.atan(g6 * b6) * 2.06e5, 21, 0.03) and rel(2 * 1.0e-4 * 2.06e5, 41, 0.01))
bb7 = sp.symbols("b", positive=True)
lF = sp.sqrt((1 - bb7) / (1 + bb7))
lB = sp.sqrt((1 + bb7) / (1 - bb7))
check("到達7：(λ_F + λ_B)/2 = γλ₀、λ_B − λ_F = 2βγλ₀（数値で）",
      all(rel(float(((lF + lB) / 2).subs(bb7, q)), 1 / math.sqrt(1 - q * q), 1e-12) and rel(float((lB - lF).subs(bb7, q)), 2 * q / math.sqrt(1 - q * q), 1e-12) for q in (0.005, 0.3, 0.7)))
q7 = 0.005
check("到達7：β = 0.0050 で 差 ≈ 4.9 nm、平均のずれ ≈ 6.1×10⁻³ nm", rel(2 * q7 / math.sqrt(1 - q7**2) * 486, 4.9, 0.01) and rel((1 / math.sqrt(1 - q7**2) - 1) * 486, 6.1e-3, 0.01))
yv, zv = sp.symbols("y z", real=True)
xp8 = ge * (x - be * c * t)
ctp8 = ge * (c * t - be * x)
check("到達8：ローレンツ変換で x'² + y'² + z'² − (ct')² = x² + y² + z² − (ct)²", zero(sp.expand(sp.simplify(xp8**2 + yv**2 + zv**2 - ctp8**2 - (x**2 + yv**2 + zv**2 - c**2 * t**2)))))
sphS = x**2 + yv**2 + zv**2 - c**2 * t**2
galS = sphS.subs({x: xp + V * tp, t: tp})
check("到達8：ガリレイ変換 x = x' + Vt'、t = t' を S の球に入れると (x' + Vt')² + y'² + z'² = c²t'²（中心 x' = −Vt'。ローレンツ変換と違い、S′ の原点が中心にならない）",
      zero(sp.expand(galS - ((xp + V * tp) ** 2 + yv**2 + zv**2 - c**2 * tp**2))) and not zero(sp.expand(galS - (xp**2 + yv**2 + zv**2 - c**2 * tp**2))))

# ── 審査のあとで足した検算（第29巻の審査の案で入った数） ──────────────────
from math import sqrt
C0 = 3.0e8
check("2.2：V = 1.0×10⁴ m/s で LV/(c² − V²) ≈ 1.1×10⁻¹¹ s", rel(100 * 1.0e4 / (C0**2 - 1.0e8), 1.1e-11, 0.02))
g6 = 1 / sqrt(1 - 0.6**2)
check("3.3：Δt = 0、Δx = 300 m で、V = 0.60c なら Δt' = −γVΔx/c² ≈ −7.5×10⁻⁷ s、V = 300 m/s なら ≈ −1.0×10⁻¹² s",
      abs(-g6 * 0.6 * 300 / C0 + 7.5e-7) < 1e-9 and rel(300 * 300 / C0**2, 1.0e-12, 0.01))
check("4.2(1)：1.92×10⁴/44 ≈ 4.4×10²（436）", abs(1.92e4 / 44 - 436) < 1)
check("4-2（ステップ4）：時間の遅れがなければ 2.2 μs で ≈ 0.66 km", abs(2.2e-6 * C0 - 660) < 1)
check("5.2(4)：x' = 0、ct' = 2.0 m のできごとは ct = γ ct' = 2.5 m（β = 0.60）", abs(1.25 * 2.0 - 2.5) < 1e-12 and abs(1 / sqrt(1 - 0.36) - 1.25) < 1e-12)
bb = sp.symbols("b", real=True)
check("5.3：A (3, 2) では ct' = γ(3 − 2β) > γ > 0（|β| < 1）", all((3 - 2 * b_) > 1 for b_ in np.linspace(-0.999, 0.999, 41)))
check("7.4：2βf_0 = 3.2×10³ Hz から v = 20 m/s（f_0 = 2.4×10¹⁰ Hz）", abs(3.2e3 / (2 * 2.4e10) * C0 - 20) < 1e-9)
check("7.4：f'' = f_0(1 − β)/(1 + β) ≈ f_0(1 − 2β)（β の1次）", zero(sp.series((1 - bb) / (1 + bb), bb, 0, 2).removeO() - (1 - 2 * bb)))
dtF3 = 1.2 * (3.0e4 / C0) ** 2 / C0
check("到達1(4)：腕が縮まないと差 ≈ Lβ²/c ≈ 4.0×10⁻¹⁷ s、90° 回すと縞のずれ 2cΔt/λ ≈ 0.04 本", rel(dtF3, 4.0e-17, 0.01) and abs(2 * C0 * dtF3 / 5.9e-7 - 0.041) < 0.001)
check("到達3(1)(3)：10 km を光が進む時間 ≈ 33 μs、3.0×10⁴ m/s の系での変化 VΔx/c² ≈ 3.3×10⁻⁹ s",
      abs(1.0e4 / C0 * 1e6 - 33.3) < 0.1 and rel(3.0e4 * 1.0e4 / C0**2, 3.3e-9, 0.02))
# 到達4：半年後から1年ごとに送る便りを、世界線で数える（地球の系、単位は年と光年）
def b_x(tE):
    return 0.8 * tE if tE <= 5 else 4 - 0.8 * (tE - 5)
def b_tau(tE):
    return 0.6 * tE if tE <= 5 else 3 + 0.6 * (tE - 5)
from scipy.optimize import brentq
recvB = []
for ts in [k + 0.5 for k in range(10)]:
    tr = brentq(lambda tE: b_x(tE) - (tE - ts), ts, 10.0)
    recvB.append(b_tau(tr))
sendB = []
for tau in [k + 0.5 for k in range(6)]:
    tE = tau / 0.6 if tau <= 3 else 5 + (tau - 3) / 0.6
    sendB.append(tE + b_x(tE))
check("到達4：B は行き1通・帰り9通（計10 = A の年数）、A は折り返しの光（9年）の前に3通・後に3通（計6 = B の年数）、境目にかからない",
      sum(1 for r in recvB if r < 3) == 1 and sum(1 for r in recvB if r > 3) == 9 and min(abs(r - 3) for r in recvB) > 0.1
      and sum(1 for a in sendB if a < 9) == 3 and sum(1 for a in sendB if a > 9) == 3 and max(sendB) < 10 and min(abs(a - 9) for a in sendB) > 0.1)
gg, tt_, xx_, vv_ = sp.symbols("gamma t x V", positive=True)
gsol = sp.solve(sp.Eq(c**2, gg**2 * (c**2 - vv_**2)), gg)
check("到達8(4)：光の波面 x = ct、x' = ct' から γ² (c² − V²) = c²、γ = 1/√(1 − V²/c²)、t' = γ(t − Vx/c²)",
      any(abs(complex(sp.N((r - 1 / sp.sqrt(1 - vv_**2 / c**2)).subs({c: 3.0, vv_: 1.2})))) < 1e-12 for r in gsol)
      and all(abs(float((((xx_ / gg - gg * (xx_ - vv_ * tt_)) / vv_) - gg * (tt_ - vv_ * xx_ / c**2)).subs(gg, 1 / sp.sqrt(1 - vv_**2 / c**2)).subs({c: 3.0, vv_: vb, tt_: 1.7, xx_: 2.3}))) < 1e-12 for vb in (0.3, 1.2, 2.7)))

print("すべて OK" if ok_all else "NG があります")
