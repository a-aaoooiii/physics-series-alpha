#!/usr/bin/env python3
"""問題集 第22巻「物質中の電磁場」標準1〜10 の検算（乙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・もう一歩の数値を、
解説の式をなぞらずに確かめる。式は SymPy で、値は数値（積分、時間の刻み、面電荷や電流の足し合わせ）で確かめる。
使い方: python3 -B ja/problems/p22/checks/check_p22_hyojun.py   （各行が OK なら合格）"""
import math
import sys

import sympy as sp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(sp.sympify(a) - sp.sympify(b))) == 0


def close(a, b, rel=1e-6, abs_=1e-30):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def shown(val, txt):
    """原稿の数 txt（"4.8e10" など）が、丸める前の val を、その桁で四捨五入したものか。"""
    from decimal import ROUND_HALF_UP, Decimal
    d, t = Decimal(repr(float(val))), Decimal(txt)
    q = Decimal(1).scaleb(t.as_tuple().exponent)
    return d.quantize(q, rounding=ROUND_HALF_UP) == t


def simpson(f, a, b, n=2000):
    h = (b - a) / n
    s = f(a) + f(b)
    for i in range(1, n):
        s += (4 if i % 2 else 2) * f(a + i * h)
    return s * h / 3


E0 = 8.85e-12
QE = 1.6e-19
MU0 = 4e-7 * math.pi
pi = sp.pi

a, b, d, r, s, x, e, eps0, rc, E = sp.symbols("a b d r s x e epsilon_0 rho_c E", positive=True)

# ── 標準1　分極は、いつまで電場に比例するか ─────────────────
Qtot = sp.integrate(rc * (1 - r / b) * 4 * pi * r**2, (r, 0, b))
check("標準1(1) 全電荷 πρ_c b³/3", eq(Qtot, pi * rc * b**3 / 3))
rcs = sp.solve(sp.Eq(Qtot, e), rc)[0]
check("標準1(1) ρ_c = 3e/(πb³)", eq(rcs, 3 * e / (pi * b**3)))
qd = sp.integrate(rc * (1 - r / b) * 4 * pi * r**2, (r, 0, d))
check("標準1(1) q(d) = 4πρ_c(d³/3 − d⁴/(4b))", eq(qd, 4 * pi * rc * (d**3 / 3 - d**4 / (4 * b))))
Ec = qd / (4 * pi * eps0 * d**2)
check("標準1(1) E_c = (ρ_c/ε0)(d/3 − d²/(4b))", eq(Ec, rc / eps0 * (d / 3 - d**2 / (4 * b))))


def cloud_field(dd, n=400, m=400):
    """雲（b = 1、e = 1、4πε0 = 1）が、中心から dd の点につくる電場を、球殻の輪に分けて直接足す（ガウスの法則を使わない）。"""
    tot = 0.0
    for i in range(n):
        rr = (i + 0.5) / n
        q = 3 / math.pi * (1 - rr) * 2 * math.pi * rr**2 / n
        for j in range(m):
            c = -1 + 2 * (j + 0.5) / m
            dz = dd - rr * c
            tot += q * (2 / m) * dz / (dz * dz + rr * rr * (1 - c * c)) ** 1.5
    return tot


exact = float((Ec.subs(rc, rcs) * 4 * pi * eps0).subs({e: 1, b: 1, d: 0.4}))
check(f"標準1(1) d = 0.4b の電場を、雲を小さく分けて足した値（{cloud_field(0.4):.4f}）と一致", close(cloud_field(0.4), exact, 1e-2))
check("標準1(2) 第2項は第1項の 3d/(4b) 倍", eq((d**2 / (4 * b)) / (d / 3), 3 * d / (4 * b)))
d0 = sp.solve(sp.Eq(E, rc * d / (3 * eps0)), d)[0]
check("標準1(2) d0 = 3ε0E/ρ_c = πε0b³E/e", eq(d0.subs(rc, rcs), pi * eps0 * b**3 * E / e))
alpha = e * d0 / E
check("標準1(2) α = 3ε0e/ρ_c = πε0b³", eq(alpha, 3 * eps0 * e / rc) and eq(alpha.subs(rc, rcs), pi * eps0 * b**3))
check("標準1(2) 別の形の雲 ρ_c exp(−r/λ) でも、小さい d の電場は ρ_c d/(3ε0)",
      sp.limit(sp.integrate(rc * sp.exp(-r / b) * 4 * pi * r**2, (r, 0, d)) / (4 * pi * eps0 * d**2) / d, d, 0) == rc / (3 * eps0))
y, k = sp.symbols("y k", positive=True)
ysol = [z for z in sp.solve(sp.Eq(y - sp.Rational(3, 4) * y**2, k), y) if z.subs(k, 0) == 0][0]
check("標準1(3) d0 = d − 3d²/(4b)", eq(3 * eps0 / rc * Ec, d - 3 * d**2 / (4 * b)))
check("標準1(3) d ≈ d0(1 + 3d0/(4b))、次の違いは (d0/b)³ の大きさ",
      eq(sp.series(ysol, k, 0, 3).removeO(), k + sp.Rational(3, 4) * k**2) and sp.series(ysol, k, 0, 4).removeO().coeff(k, 3) != 0)
check("標準1(3) 1% → d0/b = 1/75", sp.solve(sp.Eq(sp.Rational(3, 4) * k, sp.Rational(1, 100)), k) == [sp.Rational(1, 75)])
B = 2.0e-10
E1 = QE / (75 * math.pi * E0 * B**2)
check(f"標準1(3) E ≈ 1.9e9 V/m（{E1:.4g}）", shown(E1, "1.9e9") and shown(E1, "1.92e9"))
check("標準1(4) dE_c/dd = (ρ_c/ε0)(1/3 − d/(2b))、0 になるのは d = 2b/3",
      eq(sp.diff(Ec, d), rc / eps0 * (sp.Rational(1, 3) - d / (2 * b))) and sp.solve(sp.diff(Ec, d), d) == [2 * b / 3])
Emax = Ec.subs(d, 2 * b / 3)
check("標準1(4) E_max = ρ_c b/(9ε0) = e/(3πε0b²)", eq(Emax, rc * b / (9 * eps0)) and eq(Emax.subs(rc, rcs), e / (3 * pi * eps0 * b**2)))
check("標準1(4) d = b の値 e/(4πε0b²) は点電荷の式とつながり、最大の 3/4",
      eq(Ec.subs(d, b).subs(rc, rcs), e / (4 * pi * eps0 * b**2)) and eq(Ec.subs(d, b) / Emax, sp.Rational(3, 4)))
check("標準1(4) E_max は (3) の電場の25倍", eq(Emax.subs(rc, rcs) / (e / (75 * pi * eps0 * b**2)), 25))
check("標準1(4) E_max ≈ 4.8e10 V/m", shown(QE / (3 * math.pi * E0 * B**2), "4.8e10"))
x6 = math.pi * E0 * B**2 * 1.0e6 / QE
check(f"標準1(4) 1.0e6 V/m で d0/b ≈ 7.0e-6（{x6:.4g}）、補正 ≈ 5e-6（20万分の1）", shown(x6, "7.0e-6") and shown(0.75 * x6, "5e-6"))
check("標準1 極限：一様な雲 ρ_c = 3e/(4πa³) で α = 4πε0a³", eq(alpha.subs(rc, 3 * e / (4 * pi * a**3)), 4 * pi * eps0 * a**3))
yy = (1 - math.sqrt(0.96)) / 1.5
check(f"標準1 数値：近似なし d/b = 0.01347、1.010 倍（{yy * 75:.5f}）",
      shown(yy, "0.01347") and shown(yy * 75, "1.010") and close(float(ysol.subs(k, sp.Rational(1, 75))), yy))
check("標準1 誤り1：中心の密度は平均の4倍、α = 4πε0b³ は4倍", eq(rcs / (3 * e / (4 * pi * b**3)), 4))
check("標準1 誤り3：d0/b = 0.01 なら 1.4e9 V/m、ずれは 0.75%", shown(0.01 * QE / (math.pi * E0 * B**2), "1.4e9") and close(0.75 * 0.01, 0.0075))
Ep = sp.integrate(rc * (1 - r**2 / b**2) * r**2, (r, 0, d)) / (eps0 * d**2)
check("標準1 もう一歩：d0 = d − 3d³/(5b²)", eq(3 * eps0 / rc * Ep, d - 3 * d**3 / (5 * b**2)))
check("標準1 もう一歩：1% は d0/b ≈ 0.13", shown(math.sqrt(0.01 * 5 / 3), "0.13"))
f1 = lambda t: 3 * t - 2.25 * t * t  # noqa: E731
check("標準1 図1：3x − (9/4)x² = E_c/E_max、0.6 との交点 0.24503 と、比例の式の 0.2",
      eq((Ec / Emax).subs(d, y * b), 3 * y - sp.Rational(9, 4) * y**2) and close(f1(0.24503), 0.6, 1e-4) and close(3 * 0.2, 0.6))

# ── 標準2　ケーブルの絶縁を、場所で変えて強くする ─────────────────
lam, ep, ea, Em, Ea = sp.symbols("lambda epsilon epsilon_a E_m E_a", positive=True)
V1 = sp.integrate(Ea * a / s, (s, a, b))
check("標準2(1) V = E(a) a ln(b/a)", eq(sp.expand_log(V1), sp.expand_log(Ea * a * sp.log(b / a))))
epss = ea * a / s
check("標準2(2) ε(s)E·2πs が s によらない", sp.diff(epss * E * 2 * pi * s, s) == 0)
check("標準2(2) V1 ≈ 2.8e4 V（ln 4 = 1.39 でも、正しい値でも）", shown(1e7 * 2e-3 * 1.39, "2.8e4") and shown(1e7 * 2e-3 * math.log(4), "2.8e4") and shown(math.log(4), "1.39"))
check("標準2(2) V2 = 6.0e4 V、比は約2.2倍", close(1e7 * 6e-3, 6.0e4) and shown(3 / math.log(4), "2.2"))
check("標準2(2) s = b の比誘電率 2", 8 * 2 / 8 == 2)
P = epss * E - eps0 * E
rhob = sp.simplify(-sp.diff(s * P, s) / s)
check("標準2(3) ρ_b = ε0E/s", eq(rhob, eps0 * E / s))
Lin, Lout = -2 * pi * a * P.subs(s, a), 2 * pi * b * P.subs(s, b)
Lbulk = sp.integrate(rhob * 2 * pi * s, (s, a, b))
check("標準2(3) 内側の面 −2π(ε(a)−ε0)aE", eq(Lin, -2 * pi * (ea - eps0) * a * E))
check("標準2(3) 外側の面 2π(ε(a)a−ε0b)E", eq(Lout, 2 * pi * (ea * a - eps0 * b) * E))
check("標準2(3) 内部 2πε0(b−a)E、合計 0", eq(Lbulk, 2 * pi * eps0 * (b - a) * E) and eq(Lin + Lout + Lbulk, 0))
u = sp.symbols("u", positive=True)
inside = 2 * pi * ea * a * E + Lin + sp.integrate(eps0 * E / u * 2 * pi * u, (u, a, s))
check("標準2(4) 半径 s の内側の電荷 2πε0 sE、電場は一定", eq(inside, 2 * pi * eps0 * s * E) and eq(inside / (2 * pi * eps0 * s), E))
check("標準2(4) 一様なら div P = 0", sp.diff(s * (1 - eps0 / ep) * lam / (2 * pi * s), s) == 0)
check("標準2 極限：b → a で V1/V2 → 1", sp.limit(sp.log(1 + x) / x, x, 0) == 1)
unit = 2 * pi * eps0 * a * E
nums = [sp.simplify(q.subs({ea: 8 * eps0, b: 4 * a}) / unit) for q in (2 * pi * ea * a * E, Lin, Lbulk, Lout)]
check(f"標準2 数値：自由8、分極 −7、+3、+4（{nums}）", nums == [8, -7, 3, 4])
check("標準2 誤り2：−dP/ds なら内部は 8 ln 4 ≈ 11 で、合計は0でない",
      eq(sp.integrate(-sp.diff(P, s) * 2 * pi * s, (s, a, b)).subs({ea: 8 * eps0, b: 4 * a}) / unit, 8 * sp.log(4)) and shown(8 * math.log(4), "11"))
check("標準2 誤り3：内部を0とすると −3", -7 + 4 == -3)
v2l = 1e7 * (2e-3 + 4e-3) * math.log(2)
check("標準2 もう一歩：2層で 4.2e4 V、1.5倍、誘電率の比 2", shown(v2l, "4.2e4") and close(v2l / (1e7 * 2e-3 * math.log(4)), 1.5) and close((1 / 2e-3) / (1 / 4e-3), 2))

# ── 標準3　水は、なぜ塩を溶かせるのか ─────────────────
D = e / (4 * pi * r**2)
Ui = sp.integrate(D * D / ep / 2 * 4 * pi * r**2, (r, a, sp.oo))
check("標準3(1) エネルギー密度 e²/(32π²εr⁴)、合計 e²/(8πεa)", eq(D * D / ep / 2, e**2 / (32 * pi**2 * ep * r**4)) and eq(Ui, e**2 / (8 * pi * ep * a)))
ke = 1.44
check("標準3 e²/(4πε0) = 1.44 eV·nm（もう少しくわしい定数で）", shown(1.602e-19 / (4 * math.pi * 8.854e-12) * 1e9, "1.44"))
check("標準3(2) 真空4.0、油2.0、水0.050 eV、減り2.0 と3.95 eV",
      close(ke / 0.36, 4.0) and close(ke / 0.36 / 2, 2.0) and close(ke / 0.36 / 80, 0.050) and close(4.0 - 0.050, 3.95))
W3 = [ke / 0.28 / er for er in (1, 2, 80)]
check(f"標準3(3) 5.1、2.6、0.064 eV（{W3[0]:.4f}, {W3[1]:.4f}, {W3[2]:.5f}）",
      shown(W3[0], "5.14") and shown(W3[0], "5.1") and shown(W3[1], "2.6") and shown(W3[2], "0.064"))
check("標準3(3) 仕事の数値積分", close(simpson(lambda t: ke, 0, 1 / 0.28), W3[0]))
check("標準3(3) 0.04 eV の約130倍、約64倍、約1.6倍", round(W3[0] / 0.04, -1) == 130 and round(W3[1] / 0.04) == 64 and shown(W3[2] / 0.04, "1.6"))
check("標準3(3) 熱運動 (3/2)k_BT ≈ 0.04 eV（300 K）", shown(1.5 * 1.38e-23 * 300 / 1.602e-19, "0.04"))
check("標準3(4) 分極の割合 79/80 ≈ 0.99、電場の分は 1/6400、合わせて 1/80", shown(79 / 80, "0.99") and close(1 / 6400 + 79 / 6400, 1 / 80))
q = sp.symbols("q", positive=True)
check("標準3 数値：電荷を運ぶ仕事 = e²/(8πεa)", eq(sp.integrate(q / (4 * pi * ep * a), (q, 0, e)), Ui))
check("標準3 誤り1：4.0/6400 ≈ 0.0006 eV", shown(4.0 / 6400, "0.0006"))
check("標準3 誤り2：2倍の 8.0 eV", close(ke / 0.18, 8.0))
check("標準3 もう一歩：半径が半分なら、減りは2倍", close((ke / 0.18) * (1 - 1 / 80), 2 * 3.95))

# ── 標準4　板は、コンデンサーの中を行き来する ─────────────────
L, w, V, m, y0, er = 0.20, 0.20, 2.0e3, 0.14, 0.050, 5
dd4 = 2.0e-3
C = lambda yv: E0 * w / dd4 * (er * (L - abs(yv)) + abs(yv))  # noqa: E731
h = 1e-6
Fp = V**2 / 2 * (C(0.03 + h) - C(0.03 - h)) / (2 * h)
Fm = V**2 / 2 * (C(-0.01 + h) - C(-0.01 - h)) / (2 * h)
F0 = E0 * (er - 1) * w * V**2 / (2 * dd4)
check("標準4(1) 力は y = 0.03 m で −F0、y = −0.01 m で +F0（差分）", close(Fp, -F0, 1e-6) and close(Fm, F0, 1e-6))
check("標準4(2) (V²/2)(C(0) − C(y)) = F0|y|", all(close(V**2 / 2 * (C(0) - C(z)), F0 * abs(z), 1e-9) for z in (0.01, -0.03, 0.05)))
check(f"標準4(3) F0 = 7.08e-3 N → 7.1e-3 N（{F0:.5g}）", shown(F0, "7.08e-3") and shown(F0, "7.1e-3"))
vm, T4 = math.sqrt(2 * F0 * y0 / m), 4 * math.sqrt(2 * m * y0 / F0)
check(f"標準4(3) v_max = 0.071 m/s、T = 5.6 s（{vm:.4f}, {T4:.4f}）", shown(vm, "0.071") and shown(T4, "5.6"))


def run(y_start, charge):
    """小さな時間の刻みで板の運動を追い、(4分の1往復の時間, 真ん中での速さ) を返す。charge なら極板の電荷を一定にする。"""
    yv, vv, t, dt = y_start, 0.0, 0.0, 2e-5
    Q = C(y_start) * V
    dC = -E0 * w / dd4 * (er - 1)
    while yv > 0:
        volt = Q / C(yv) if charge else V
        vv += volt**2 / 2 * dC / m * dt
        yv += vv * dt
        t += dt
    return t, -vv


tq, vq = run(y0, False)
check("標準4(3) 運動を追った周期と最大の速さが一致", close(4 * tq, T4, 1e-3) and close(vq, vm, 1e-3))
check("標準4(3) y0 を4倍にすると周期は2倍", close(run(4 * 0.0125, False)[0] / run(0.0125, False)[0], 2, 1e-3))
_, vc = run(y0, True)
check(f"標準4(4) 電荷一定で追った速さの比 {vc / vq:.4f} = √0.80 ≈ 0.89", close(vc / vq, math.sqrt(0.80), 1e-3) and shown(math.sqrt(0.80), "0.89"))
check("標準4(4) C(y0)/C(0) = 0.80、真ん中の力は 0.64 倍", close(C(y0) / C(0), 0.80) and close((C(y0) / C(0))**2, 0.64))
check("標準4 数値：C(0) = 8.85e-10 F、どちらも 3.5e-4 J", close(C(0), 8.85e-10) and shown(V**2 / 2 * (C(0) - C(y0)), "3.5e-4") and shown(7.08e-3 * 0.050, "3.5e-4"))
check("標準4 誤り2：2π√(m y0/F0) ≈ 6.2 s", shown(2 * math.pi * math.sqrt(m * y0 / F0), "6.2"))

# ── 標準5　もれのある2層のコンデンサー ─────────────────
e1, e2, g1, g2, d1, d2, Vs, t = sp.symbols("e1 e2 g1 g2 d1 d2 V t", positive=True)
X1, X2 = sp.symbols("X1 X2")
s0 = sp.solve([X1 * d1 + X2 * d2 - Vs, e1 * X1 - e2 * X2], [X1, X2])
s9 = sp.solve([X1 * d1 + X2 * d2 - Vs, g1 * X1 - g2 * X2], [X1, X2])
check("標準5(1) 直後の E1、E2", eq(s0[X1], e2 * Vs / (e1 * d2 + e2 * d1)) and eq(s0[X2], e1 * Vs / (e1 * d2 + e2 * d1)))
check("標準5(1) 長い時間のあとの E1、E2", eq(s9[X1], g2 * Vs / (g1 * d2 + g2 * d1)) and eq(s9[X2], g1 * Vs / (g1 * d2 + g2 * d1)))
check("標準5(2) σ = (ε2g1 − ε1g2)V/(g1d2 + g2d1)", eq(e2 * s9[X2] - e1 * s9[X1], (e2 * g1 - e1 * g2) * Vs / (g1 * d2 + g2 * d1)))
check("標準5(2) ε1/g1 = ε2/g2 なら σ = 0 で、直後と長い時間のあとの電場が同じ",
      eq((e2 * s9[X2] - e1 * s9[X1]).subs(e1, e2 * g1 / g2), 0) and eq((s0[X1] - s9[X1]).subs(e1, e2 * g1 / g2), 0))
tau = (e1 * d2 + e2 * d1) / (g1 * d2 + g2 * d1)
F1 = s9[X1] + (s0[X1] - s9[X1]) * sp.exp(-t / tau)
F2 = (Vs - F1 * d1) / d2
check("標準5(3) dσ/dt = g1E1 − g2E2 を満たす", eq(sp.simplify(sp.diff(e2 * F2 - e1 * F1, t) - (g1 * F1 - g2 * F2)), 0))
# 数値でも：σ を時間の刻みで追う（ε1=2, ε2=1, g1=0.7, g2=0.4, d1=1, d2=1.5, V=1）
pv = {e1: 2.0, e2: 1.0, g1: 0.7, g2: 0.4, d1: 1.0, d2: 1.5, Vs: 1.0}
sg, dt = 0.0, 1e-4
for _ in range(20000):
    ea1 = (pv[e2] * 1.0 - sg * pv[d2]) / (pv[e1] * pv[d2] + pv[e2] * pv[d1])  # E1d1+E2d2=V、ε2E2−ε1E1=σ を解いたもの
    ea2 = (1.0 - ea1 * pv[d1]) / pv[d2]
    sg += (pv[g1] * ea1 - pv[g2] * ea2) * dt
check("標準5(3) 境目の電荷を小さな時間の刻みで追った E1(2) と一致", close(ea1, F1.subs(pv).subs(t, 2.0), 1e-3))
dd, ee, gg = sp.symbols("d epsilon g", positive=True)
sb = {d1: dd, d2: dd, e1: ee, e2: ee, g1: 3 * gg, g2: gg}
tt4 = ee / (2 * gg)
check("標準5(4) E1 = (V/4d)(1 + e^(−t/τ))、E2 = (V/4d)(3 − e^(−t/τ))、τ = ε/(2g2)",
      eq(F1.subs(sb), Vs / (4 * dd) * (1 + sp.exp(-t / tt4))) and eq(F2.subs(sb), Vs / (4 * dd) * (3 - sp.exp(-t / tt4))) and eq(tau.subs(sb), tt4))
check("標準5 極限：g2 → 0 で E1 → 0、E2 → V/d2", sp.limit(s9[X1], g2, 0) == 0 and eq(sp.limit(s9[X2], g2, 0), Vs / d2))
sig = sp.simplify((e2 * F2 - e1 * F1).subs(sb))
check("標準5 数値：σ = (εV/2d)(1 − e^(−t/τ))、t = 0 の増え方 g2V/d",
      eq(sig, ee * Vs / (2 * dd) * (1 - sp.exp(-t / tt4))) and eq(sp.diff(sig, t).subs(t, 0), gg * Vs / dd)
      and eq((g1 * s0[X1] - g2 * s0[X2]).subs(sb), gg * Vs / dd))
check("標準5 誤り2：ε/(3g2) < ε/(2g2) < ε/g2", sp.Rational(1, 3) < sp.Rational(1, 2) < 1)
rate = (g1 * d2 + g2 * d1) / (e1 * d2 + e2 * d1)
yk = sp.symbols("lambda_")
grow = sp.solve(sp.Eq(-(e2 * d1 / d2 + e1) * yk, -(g1 + g2 * d1 / d2)), yk)[0]  # σ' = g2E2 − g1E1 のときの、ずれの指数
check("標準5 誤り3：符号を逆にすると、ずれは e^(+t/τ) で増える", eq(grow, rate))
# もう一歩：短絡 → 開放。σ = εV/(2d) のまま E1 = −E2。そのあと、それぞれ g/ε で減る
sinf = ee * Vs / (2 * dd)
sh = sp.solve([X1 + X2, ee * X2 - ee * X1 - sinf], [X1, X2])
Vback = dd * (sh[X1] * sp.exp(-3 * gg * t / ee) + sh[X2] * sp.exp(-gg * t / ee))
check("標準5 もう一歩：短絡の直後は等しく逆向き、そのあと正の差が現れる", eq(sh[X1], -sh[X2]) and Vback.subs({ee: 1, gg: 1, dd: 1, Vs: 1, t: 0.5}) > 0.05)

# ── 標準6　鉄を磁場に入れると ─────────────────
eta, mr, H0, M, H = sp.symbols("eta mu_r H_0 M H", positive=True)
sol = sp.solve([H - (H0 - eta * M), M - (mr - 1) * H], [H, M], dict=True)[0]
check("標準6(2) H = H0/(1 + η(μr−1))、B/B0 = μr/(1 + η(μr−1))",
      eq(sol[H], H0 / (1 + eta * (mr - 1))) and eq((sol[H] + sol[M]) / H0, mr / (1 + eta * (mr - 1))))
check("標準6(2) 球で H = 3H0/(μr+2)", eq(sol[H].subs(eta, sp.Rational(1, 3)), 3 * H0 / (mr + 2)))
fac = lambda n, mm: mm / (1 + n * (mm - 1))  # noqa: E731
check("標準6(3) 板1、球3.0、楕円体49、針2000", close(fac(1, 2000), 1) and shown(fac(1 / 3, 2000), "3.0") and shown(fac(0.020, 2000), "49") and close(fac(0, 2000), 2000))
check("標準6(3) 途中の分母 667、41.0、401、μr = 20000 で50",
      shown(1 + 1999 / 3, "667") and shown(1 + 0.020 * 1999, "41.0") and shown(1 + 0.020 * 19999, "401") and shown(fac(0.020, 20000), "50"))
check("標準6(4) μr → ∞ で B/B0 → 1/η、M → H0/η",
      eq(sp.limit(mr / (1 + eta * (mr - 1)), mr, sp.oo), 1 / eta) and eq(sp.limit(sol[M], mr, sp.oo), H0 / eta))
_ec = math.sqrt(1 - 0.1**2)
check("標準6 長さが太さの10倍の楕円体で η ≈ 0.020", shown((1 - _ec**2) / _ec**2 * (math.atanh(_ec) / _ec - 1), "0.020"))


def surf_axis(z, half, R=1.0, n=20000):
    """半径 R の円柱の両端の面（±1 の面密度、4πε0 = 1）が、軸の上の点につくる −P 向きの場 / 4π（η の値）。"""
    tot = 0.0
    for sgn, zz in ((1, half), (-1, -half)):
        dz = z - zz
        tot += sgn * 2 * math.pi * dz * (1 / abs(dz) - 1 / math.hypot(dz, R))
    return -tot / (4 * math.pi)


check("標準6(1) 端の面の電荷を足すと、長い棒の中心で η → 0、うすい円板で η → 1", surf_axis(0, 200) < 1e-4 and surf_axis(0, 0.001) > 0.99)
check("標準6(1) 細長くするほど、真ん中の η は小さくなる（円柱、長さ/直径 = 0.01〜100）",
      all(surf_axis(0, 0.01 * 1.5**i) > surf_axis(0, 0.01 * 1.5**(i + 1)) for i in range(23)))
# 球：表面の電荷 cosθ の輪を足して、中心の場が −P/3
ring = simpson(lambda th: math.cos(th) * 2 * math.pi * math.sin(th) * math.cos(th), 0, math.pi) / (4 * math.pi)
check("標準6(1) 球の表面の電荷を足して η = 1/3", close(ring, 1 / 3, 1e-9))
check("標準6 誤り2：H = H0 − M/3 ≈ −665H0", shown(1 - 1999 / 3, "-665"))
# 長い円柱を横に磁化：η = 1/2（表面の電荷 cosφ の直線を足す）
cyl = simpson(lambda p: math.cos(p) * math.cos(p), 0, 2 * math.pi) / (2 * math.pi)
check("標準6 もう一歩：長い円柱の横向きは η = 1/2", close(cyl, 0.5, 1e-9))

# ── 標準7　棒磁石の中で、B と H は逆を向く ─────────────────
z, l, uu = sp.symbols("z ell u_", real=True)
ap = sp.symbols("a", positive=True)
check("標準7 与えた微分の式", eq(sp.diff(uu / (ap**2 * sp.sqrt(ap**2 + uu**2)), uu), 1 / (ap**2 + uu**2)**sp.Rational(3, 2)))
ll = 0.75
bz = lambda zz, hl=ll: 0.5 * ((zz + hl) / math.hypot(zz + hl, 1) - (zz - hl) / math.hypot(zz - hl, 1))  # noqa: E731
num = lambda zz: simpson(lambda zp: 0.5 / (1 + (zp - zz)**2)**1.5, -ll, ll)  # noqa: E731
check("標準7(1) 円電流を数値で足した値と一致（z = 0, 0.4, 0.75, 1.7）", all(close(num(zz), bz(zz), 1e-9) for zz in (0, 0.4, 0.75, 1.7)))
check("標準7(2) 真ん中 0.60、端 3/(2√13) ≈ 0.42", close(bz(0), 0.60) and close(bz(ll), 3 / (2 * math.sqrt(13))) and shown(bz(ll), "0.42") and shown(3 / (2 * 3.61), "0.42") and shown(math.sqrt(13), "3.61"))
check("標準7(2) H/M：−0.40、−0.58、+0.42、跳び 1", close(bz(0) - 1, -0.40) and shown(bz(ll) - 1, "-0.58"))
Z = 4000.0
tot = simpson(bz, -40, 40, 40000) + 2 * simpson(lambda p: bz(math.exp(p)) * math.exp(p), math.log(40), math.log(Z), 4000)
check(f"標準7(4) ∫B dz/(μ0M) = 2ℓ（{tot:.6f}）", close(tot, 2 * ll, 1e-5))
aa7, l7, Zs = sp.symbols("a l Z", positive=True)
Up = sp.sqrt((Zs + l7)**2 + aa7**2) - sp.sqrt((Zs - l7)**2 + aa7**2)
check("標準7(4) 上の端の値は 2ℓ に近づく", eq(sp.limit(Up, Zs, sp.oo), 2 * l7))
check("標準7(4) 中のどの点でも B < μ0M", all(bz(-ll + 1.5 * i / 100) < 1 for i in range(101)))
hc = lambda q: -(1 - q / math.hypot(q, 1))  # noqa: E731  q = ℓ/a
check("標準7(5) 長い棒で0、うすい円板で −M", abs(hc(1000)) < 1e-5 and abs(hc(0.001) + 1) < 2e-3 and close(bz(0, 3.0) - 1, hc(3.0), 1e-9))
check(f"標準7 数値：z = 10a で 7.47e-4（{bz(10):.4g}）、双極子の式で 7.50e-4", shown(bz(10), "7.47e-4") and close(2 * ll / (2 * 10**3), 7.5e-4))
check("標準7 誤り1：長さは直径の 3/4", close(2 * ll / 2, 0.75))
check("標準7 もう一歩：ℓ = 2a/√5 ≈ 0.89a で H = −M/3", close(hc(2 / math.sqrt(5)), -1 / 3) and shown(2 / math.sqrt(5), "0.89"))

# ── 標準8　すき間に磁場をつくる、いちばん小さな磁石 ─────────────────
Br, Bm, Bg, Vg, mu0 = sp.symbols("B_r B_m B_g V_g mu_0", positive=True)
prod = -Bm * (Bm - Br) / mu0
check("標準8(3) 平方完成", eq(prod, (Br**2 / 4 - (Bm - Br / 2)**2) / mu0))
best = sp.solve(sp.diff(prod, Bm), Bm)[0]
check("標準8(3) 最大は B_m = μ0M0/2 で (μ0M0)²/(4μ0)、V_m = 4B_g²V_g/(μ0M0)²",
      eq(best, Br / 2) and eq(prod.subs(Bm, best), Br**2 / (4 * mu0)) and eq(Bg**2 / mu0 * Vg / prod.subs(Bm, best), 4 * Bg**2 * Vg / Br**2))
Ag, gp = 4.0, 0.50  # cm², cm


def smallest(bg):
    """B_m を細かく動かし、磁束と循環の式から A_m・ℓ_m を出して、体積がいちばん小さいものを探す。"""
    out = None
    for i in range(1, 1200):
        bm = 1.2 * i / 1200
        am, lm = bg * Ag / bm, bg * gp / (1.2 - bm)
        if out is None or am * lm < out[0]:
            out = (am * lm, bm, am, lm)
    return out


for bg, want in ((0.60, (2.0, 0.60, 4.0, 0.50)), (1.2, (8.0, 0.60, 8.0, 1.0))):
    got = smallest(bg)
    check(f"標準8(4) B_g = {bg} T：体積・B_m・A_m・ℓ_m = {tuple(round(v, 4) for v in got)}", all(close(p, q_, 1e-6) for p, q_ in zip(got, want)))
NI = 1.2 * 5.0e-3 / MU0
check(f"標準8(4) NI ≈ 4.8e3 A（{NI:.1f}）、−H_mℓ_m も同じ", shown(NI, "4.8e3") and close(0.60 / MU0 * 0.010, NI))
check("標準8 数値：磁束 4.8 = 4.8 T·cm²、6.0 = 6.0 T·mm", close(0.60 * 8.0, 4.8) and close(1.2 * 4.0, 4.8) and close(0.60 * 10, 1.2 * 5.0))
check("標準8 もう一歩：−BH の最大は約 2.9e5 J/m³", shown(1.2**2 / (4 * MU0), "2.9e5"))
check("標準8 図2：B = 0.85 の長方形は、真ん中より小さい", 0.85 * 0.15 < 0.25)

# ── 標準9　誘電体の芯を入れて充電する ─────────────────
I = sp.symbols("I", positive=True)
Q = 5 * eps0 * E * pi * (a / 2)**2 + eps0 * E * (pi * a**2 - pi * (a / 2)**2)
check("標準9(1) Q = 2πε0a²E", eq(Q, 2 * pi * eps0 * a**2 * E))
dE = I / (2 * pi * eps0 * a**2)
Hin = sp.integrate(5 * eps0 * dE * 2 * pi * u, (u, 0, s)) / (2 * pi * s)
Hout = (sp.integrate(5 * eps0 * dE * 2 * pi * u, (u, 0, a / 2)) + sp.integrate(eps0 * dE * 2 * pi * u, (u, a / 2, s))) / (2 * pi * s)
H00 = I * s / (2 * pi * a**2)
check("標準9(2) 芯の中 5Is/(4πa²)、芯の外 I(a²+s²)/(4πa²s)", eq(Hin, 5 * I * s / (4 * pi * a**2)) and eq(Hout, I * (a**2 + s**2) / (4 * pi * a**2 * s)))
un = I / (2 * pi * a)
check("標準9(3) 単位 I/(2πa) で 5x/2、(x+1/x)/2、x", eq(Hin.subs(s, x * a) / un, 5 * x / 2) and eq(Hout.subs(s, x * a) / un, (x + 1 / x) / 2) and eq(H00.subs(s, x * a) / un, x))
check("標準9(3) x = 1/2 で 5/4（つながる）、x = 1 で 1、比 2.5",
      eq(Hin.subs(s, a / 2) / un, sp.Rational(5, 4)) and eq(Hout.subs(s, a / 2) / un, sp.Rational(5, 4)) and eq(Hout.subs(s, a) / un, 1)
      and eq(Hin.subs(s, a / 2) / H00.subs(s, a / 2), sp.Rational(5, 2)) and eq(Hin.subs(s, a / 2), 5 * I / (8 * pi * a)))
check("標準9(3) 芯の外では縁に向かって減る", all(sp.diff((x + 1 / x) / 2, x).subs(x, v) < 0 for v in (0.5, 0.7, 0.99)))
check("標準9(4) 分極電流 I/2、芯を通る ∂D/∂t は 5I/8、芯がないとき I/4",
      eq(4 * eps0 * dE * pi * a**2 / 4, I / 2) and eq(5 * eps0 * dE * pi * a**2 / 4, 5 * I / 8) and eq(I / (pi * a**2) * pi * a**2 / 4, I / 4))
check("標準9 数値：5I/8 + 3I/8 = I、真空の分は I/2", eq(eps0 * dE * 3 * pi * a**2 / 4, 3 * I / 8) and eq(eps0 * dE * pi * a**2, I / 2))
ers = sp.symbols("epsilon_r", positive=True)
check("標準9 極限：比誘電率1で芯がないときの式", eq((I / (ers * a**2 / 4 + 3 * a**2 / 4) * ers * s**2 / (2 * pi * s)).subs(ers, 1), H00) and eq((I / (ers * a**2 / 4 + 3 * a**2 / 4) * ers * s**2 / (2 * pi * s)).subs(ers, 5), Hin))
wrong = I / (pi * eps0 * a**2)
check("標準9 誤り2：dE/dt を I/(πε0a²) とすると縁で I/(πa)、2倍", eq((5 * eps0 * wrong * pi * a**2 / 4 + eps0 * wrong * 3 * pi * a**2 / 4) / (2 * pi * a), I / (pi * a)))
dEr = I / (eps0 * (pi * a**2 / 4 + 5 * 3 * pi * a**2 / 4))
check("標準9 もう一歩：輪を入れると、s = a/2 の H は 1/4 倍", eq(eps0 * dEr * pi * a**2 / 4 / (2 * pi * a / 2) / H00.subs(s, a / 2), sp.Rational(1, 4)))

# ── 標準10　鉄心を1周磁化する仕事 ─────────────────
mu, Bv = sp.symbols("mu B", positive=True)
check("標準10(2) ∫H dB = B²/(2μ) = BH/2", eq(sp.integrate(u / mu, (u, 0, Bv)), Bv**2 / (2 * mu)) and eq(Bv**2 / (2 * mu), Bv * (Bv / mu) / 2))
# (1) 自己インダクタンスの側から：L = μN²A/ℓ、LI²/2 = (Aℓ) B²/(2μ)
Nn, Ar, le, Ii = sp.symbols("N A ell I", positive=True)
check("標準10(1) 線形なら L I²/2 が体積×B²/(2μ) と一致", eq(mu * Nn**2 * Ar / le * Ii**2 / 2, Ar * le * (mu * Nn * Ii / le)**2 / (2 * mu)))


def loop_work(hc_, bs_, mloop=False, n=20000):
    """H を三角波で1周させ、長方形の規則どおりに B（mloop なら μ0M）を切りかえて、∮H dB を足す。"""
    hmax = 2 * hc_
    st, hprev = -bs_, -hmax
    bprev = (MU0 * hprev if mloop else 0.0) + st
    w = 0.0
    for i in range(1, 2 * n + 1):
        hh = -hmax + 2 * hmax * i / n if i <= n else hmax - 2 * hmax * (i - n) / n
        if i <= n and hh >= hc_:
            st = bs_
        if i > n and hh <= -hc_:
            st = -bs_
        bb = (MU0 * hh if mloop else 0.0) + st
        w += (hh + hprev) / 2 * (bb - bprev)
        hprev, bprev = hh, bb
    return w


w1, w2 = loop_work(40, 1.5), loop_work(8.0e5, 1.5, True)
check(f"標準10(3) 1周の仕事 240 J/m³（足し合わせ {w1:.2f}）", close(w1, 240, 1e-3) and close(4 * 40 * 1.5, 240))
check("標準10(3) 1.2e4 J/m³、1.6 J/kg", close(240 * 50, 1.2e4) and shown(1.2e4 / 7.7e3, "1.6"))
check(f"標準10(4) 4.8e6 J/m³（足し合わせ {w2:.4g}）、2.0e4 倍", close(w2, 4.8e6, 1e-3) and close(4.8e6 / 240, 2.0e4))
check("標準10 数値：μ0·40 A/m ≈ 5.0e-5 T", shown(MU0 * 40, "5.0e-5"))
check("標準10 誤り2：片方の辺だけで 120 J/m³", close(2 * 40 * 1.5, 120))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
