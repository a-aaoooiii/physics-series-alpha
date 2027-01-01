#!/usr/bin/env python3
"""第25巻 第11節「留数で解く実積分」の検算（審査役1の道具。check_v25.py と同じ書き方）。

本文・確認問題・別冊に出てくる式変形と数値を、SymPy と mpmath で確かめる。
check_v25.py の第11節の項目は、最後の値を数値積分と突き合わせるだけなので、
ここでは置きかえの式、留数、見積もりの不等式、ジョルダンの補題の各段、k < 0 の符号、
対称な極限についての反例と、確認問題の新しい小問を確かめる。
使い方: python3 -B ja/volumes/v25/checks/check_sec11.py   （すべて OK なら終了コード 0）"""
import mpmath as mp
import sympy as sp

mp.mp.dps = 30
x, y = sp.symbols("x y", real=True)
z = sp.symbols("z")
th = sp.symbols("theta", real=True)
I, pi, E = sp.I, sp.pi, sp.E
ok = True


def check(name, cond):
    global ok
    res = cond if isinstance(cond, bool) else bool(sp.simplify(cond))
    print(("OK  " if res else "NG  ") + name)
    ok &= res


def close(name, a, b, tol=1e-12):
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


def semicircle(f, R, lower=False):
    """半径 R の半円の弧に沿った積分。上（lower=False）は R から反時計回りに −R まで、
    下（lower=True）は z = R e^{−iθ} で R から時計回りに −R まで（どちらも閉じた曲線の向き）。"""
    g = sp.lambdify(z, f, "mpmath")
    s = -1 if lower else 1

    def integrand(t):
        zz = R * mp.e ** (s * 1j * t)
        return g(zz) * s * 1j * zz

    return mp.quad(integrand, mp.linspace(0, mp.pi, 41))


def maxabs_on_arc(f, R, lower=False, n=4001):
    g = sp.lambdify(z, f, "mpmath")
    s = -1 if lower else 1
    return max(abs(g(R * mp.e ** (s * 1j * mp.pi * k / (n - 1)))) for k in range(n))


def contour_unit(f):
    g = sp.lambdify(z, f, "mpmath")
    return mp.quad(lambda t: g(mp.e ** (1j * t)) * 1j * mp.e ** (1j * t), [0, mp.pi / 2, mp.pi, 3 * mp.pi / 2, 2 * mp.pi])


# ── なぜこれが必要？ ─────────────────────────────
tt = sp.symbols("t", real=True)
check("なぜ x = tan θ で dx/(1+x²) = dθ", eq(sp.diff(sp.tan(th), th) / (1 + sp.tan(th) ** 2), 1))
check("なぜ θ: −π/2 → π/2 で π", sp.integrate(1, (th, -pi / 2, pi / 2)) == pi)
check("なぜ x⁴+1 = (x²+√2x+1)(x²−√2x+1)", eq(sp.expand((x**2 + sp.sqrt(2) * x + 1) * (x**2 - sp.sqrt(2) * x + 1)), x**4 + 1))
F4 = sp.integrate(1 / (x**4 + 1), x)
check("なぜ 部分分数の原始関数（対数と arctan）の両端の差 = π/√2",
      eq(sp.limit(F4, x, sp.oo) - sp.limit(F4, x, -sp.oo), pi / sp.sqrt(2)))
Fc = sp.integrate(sp.cos(x) / (x**2 + 1), x)
check("なぜ cos x/(x²+1) の原始関数は初等関数で書けない（SymPy は Si・Ci か未計算で返す）",
      Fc.has(sp.Si) or Fc.has(sp.Ci) or Fc.has(sp.Integral))

# ── ステップ1〜3 ───────────────────────────────
check("ステップ2 Res(1/(1+z²), i) = 1/(2i)", eq(sp.residue(1 / (1 + z**2), z, I), 1 / (2 * I)))
for R in (2, 5, 20):
    real = mp.quad(lambda t: 1 / (1 + t * t), mp.linspace(-R, R, 21))
    arc = semicircle(1 / (1 + z**2), R)
    close(f"ステップ2 実軸 ＋ 半円 = π（R = {R}）", real + arc, mp.pi)
    check(f"ステップ3 |半円| ≤ πR/(R²−1)（R = {R}）", bool(abs(arc) <= mp.pi * R / (R * R - 1)))

# ── 定理「有理関数の積分」と、その下の段落 ─────────
# |P/Q| ≤ K/|z|²：P = z + 3、Q = (z²+1)(z²+4) は p/q = 1、d = 3。K = 2|p/q| = 2
PQ = (z + 3) / ((z**2 + 1) * (z**2 + 4))
for R in (4, 10, 100):
    m = maxabs_on_arc(PQ, R) * R**2
    check(f"定理の下 |P/Q| ≤ 2/|z|²（P = z+3, Q = (z²+1)(z²+4), R = {R}）", bool(m <= 2))
check("定理の下 半円の見積もり (K/R²)·πR = πK/R", eq(sp.Symbol("K") / sp.Symbol("R") ** 2 * pi * sp.Symbol("R"), pi * sp.Symbol("K") / sp.Symbol("R")))
Bs, Ks = sp.symbols("B K", positive=True)
check("定理の下 ∫_B^∞ K/x² dx = K/B", eq(sp.integrate(Ks / x**2, (x, Bs, sp.oo)), Ks / Bs))
check("定理の下 ∫_1^B dx/x² = 1 − 1/B", eq(sp.integrate(1 / x**2, (x, 1, Bs)), 1 - 1 / Bs))
Rs, As = sp.symbols("R A", positive=True)
check("定理の下 x/(x²+1) の ∫_{−R}^{R} = 0", sp.integrate(x / (x**2 + 1), (x, -Rs, Rs)) == 0)
asym = sp.integrate(x / (x**2 + 1), (x, -As, 2 * As))
check("定理の下 x/(x²+1) の ∫_{−A}^{2A} → ln 2", eq(sp.limit(asym, As, sp.oo), sp.log(2)))
# 上で閉じても下で閉じても同じ（すべての極の留数の和が0）
rats = [1 / (1 + z**2), 1 / (z**4 + 1), (z + 3) / ((z**2 + 1) * (z**2 + 4)), 1 / (z**2 + 2 * z + 2), 1 / (z**2 + 1) ** 2, z**2 / (z**4 + 5 * z**2 + 4)]
for f in rats:
    num, den = sp.fraction(sp.together(f))
    poles = sp.roots(sp.Poly(den, z))
    up = sum(sp.residue(f, z, p) for p in poles if sp.im(p) > 0)
    dn = sum(sp.residue(f, z, p) for p in poles if sp.im(p) < 0)
    val = mp.quad(sp.lambdify(z, f, "mpmath"), [-mp.inf, mp.inf])
    close(f"定理 2πi × 上の和 = 数値積分（{f}）", complex(sp.N(2 * pi * I * up, 30)), val)
    check(f"式を読む 2πi × 上の和 = −2πi × 下の和（{f}）", eq(2 * pi * I * up, -2 * pi * I * dn))
check("式を読む 1/(1+x²) を下で閉じる：−2πi × Res(−i) = −2πi × (−1/(2i)) = π",
      eq(sp.residue(1 / (1 + z**2), z, -I), -1 / (2 * I)) and eq(-2 * pi * I * (-1 / (2 * I)), pi))

# ── 例題 x⁴+1 ─────────────────────────────────
rts = [sp.exp(I * pi * (2 * k + 1) / 4) for k in range(4)]
check("例題 4つの根は z⁴ = −1 を満たす", all(eq(sp.expand_complex(r**4), -1) for r in rts))
check("例題 4つの根はどれも違い、h' = 4z³ は根で0にならない", len({complex(sp.N(r)) for r in rts}) == 4 and all(abs(complex(sp.N(4 * r**3))) > 0.1 for r in rts))
check("例題 上半分にあるのは e^{iπ/4}、e^{3iπ/4}", [bool(sp.im(sp.expand_complex(r)) > 0) for r in rts] == [True, True, False, False])
for r in rts[:2]:
    check(f"例題 Res(1/(z⁴+1), {r}) = 1/(4z³) = −z/4", eq(sp.residue(1 / (z**4 + 1), z, r), 1 / (4 * r**3)) and eq(sp.expand_complex(1 / (4 * r**3)), sp.expand_complex(-r / 4)))
check("例題 e^{iπ/4} + e^{3iπ/4} = √2 i", eq(sp.expand_complex(rts[0] + rts[1]), sp.sqrt(2) * I))
check("例題 2πi·(−√2 i/4) = π/√2", eq(2 * pi * I * (-sp.sqrt(2) * I / 4), pi / sp.sqrt(2)))
close("例題 ∫dx/(x⁴+1) = π/√2（数値）", mp.quad(lambda t: 1 / (t**4 + 1), [-mp.inf, mp.inf]), mp.pi / mp.sqrt(2))

# ── 三角関数の積分 ─────────────────────────────
G = sp.Function("G")
check("置きかえ z = e^{iθ} で z'(θ) = iz", eq(sp.diff(sp.exp(I * th), th), I * sp.exp(I * th)))
check("置きかえ cos θ = (z + 1/z)/2", eq(sp.expand_complex((sp.exp(I * th) + sp.exp(-I * th)) / 2), sp.cos(th)))
check("置きかえ sin θ = (z − 1/z)/(2i)", eq(sp.expand_complex((sp.exp(I * th) - sp.exp(-I * th)) / (2 * I)), sp.sin(th)))
f_ex = 1 / (2 + (z + 1 / z) / 2) / (I * z)
check("例題 1/(2 + (z+1/z)/2)·1/(iz) = 2/(i(z²+4z+1))", eq(sp.simplify(f_ex - 2 / (I * (z**2 + 4 * z + 1))), 0))
z1 = -2 + sp.sqrt(3)
check("例題 z² + 4z + 1 = 0 の解 −2 ± √3、内側は −2 + √3 だけ", set(sp.solve(z**2 + 4 * z + 1, z)) == {-2 + sp.sqrt(3), -2 - sp.sqrt(3)} and abs(float(z1)) < 1 < abs(float(-2 - sp.sqrt(3))))
check("例題 h = i(z²+4z+1) で h' = i(2z+4)、2z1 + 4 = 2√3", eq(sp.diff(I * (z**2 + 4 * z + 1), z), I * (2 * z + 4)) and eq(2 * z1 + 4, 2 * sp.sqrt(3)))
check("例題 留数 2/(i·2√3) = 1/(i√3)", eq(sp.residue(2 / (I * (z**2 + 4 * z + 1)), z, z1), 1 / (I * sp.sqrt(3))))
check("例題 2πi × 1/(i√3) = 2π/√3", eq(2 * pi * I / (I * sp.sqrt(3)), 2 * pi / sp.sqrt(3)))
close("例題 ∮ 2/(i(z²+4z+1)) dz = 2π/√3（単位円で数値）", contour_unit(2 / (I * (z**2 + 4 * z + 1))), 2 * mp.pi / mp.sqrt(3))
close("例題 ∫dθ/(2+cos θ) = 2π/√3（数値）", mp.quad(lambda t: 1 / (2 + mp.cos(t)), [0, 2 * mp.pi]), 2 * mp.pi / mp.sqrt(3))
check("例題 範囲 2π/3 < 2π/√3 < 2π", bool(2 * pi / 3 < 2 * pi / sp.sqrt(3) < 2 * pi))

# ── ジョルダンの補題と、その前の段落 ────────────────
k_, a_, R_ = sp.symbols("k a R", positive=True)
check("第3部 |e^{ikz}| = e^{−ky}（k 実数）", eq(sp.Abs(sp.exp(I * k_ * (x + I * y))).rewrite(sp.exp), sp.exp(-k_ * y)))
check("第3部 |e^{−ikz}| = e^{ky}", eq(sp.Abs(sp.exp(-I * k_ * (x + I * y))).rewrite(sp.exp), sp.exp(k_ * y)))
check("第3部 cos(kz) = (e^{ikz} + e^{−ikz})/2", eq(sp.cos(k_ * z).rewrite(sp.exp), (sp.exp(I * k_ * z) + sp.exp(-I * k_ * z)) / 2))
for R, a in ((3, 1), (10, 0.8), (50, 2)):
    Mnum = maxabs_on_arc(z / (z**2 + a * a), R)
    close(f"第3部 半円の上の |z/(z²+a²)| の最大値 = R/(R²−a²)（R = {R}, a = {a}）", Mnum, R / (R * R - a * a), 1e-9)
check("第3部 M L = πR²/(R²−a²) → π", sp.limit(R_ / (R_**2 - a_**2) * pi * R_, R_, sp.oo) == pi)
# ステップ4
ths = sp.symbols("theta", positive=True)
zR = R_ * sp.exp(I * ths)
check("ステップ4 z = Re^{iθ} で |e^{ikz}| = e^{−kR sin θ}", eq(sp.Abs(sp.exp(I * k_ * sp.expand_complex(zR))).rewrite(sp.exp), sp.exp(-k_ * R_ * sp.sin(ths))))
check("ステップ4 |dz/dθ| = R", eq(sp.Abs(sp.diff(zR, ths)), R_))
for kR in (0.5, 3, 20):
    full = mp.quad(lambda t: mp.e ** (-kR * mp.sin(t)), [0, mp.pi])
    half = mp.quad(lambda t: mp.e ** (-kR * mp.sin(t)), [0, mp.pi / 2])
    close(f"ステップ4 ∫_0^π = 2∫_0^{{π/2}}（kR = {kR}）", full, 2 * half)
# sin θ ≥ 2θ/π
D = sp.sin(th) - 2 * th / pi
check("ステップ5 D(0) = D(π/2) = 0", D.subs(th, 0) == 0 and sp.simplify(D.subs(th, pi / 2)) == 0)
Dp = sp.diff(D, th)
check("ステップ5 D'(θ) = cos θ − 2/π は θ = 0 で正、θ = π/2 で負", bool(Dp.subs(th, 0) > 0) and bool(Dp.subs(th, pi / 2) < 0))
check("ステップ5 D' はちょうど1回だけ0になる（cos は [0, π/2] で減る）", len(sp.solveset(Dp, th, sp.Interval(0, pi / 2))) == 1)
check("ステップ5 sin θ ≥ 2θ/π（2001 点）", all(mp.sin(mp.pi / 2 * j / 2000) >= (mp.pi / 2 * j / 2000) * 2 / mp.pi - mp.mpf(10) ** -25 for j in range(2001)))
c_ = 2 * k_ * R_ / pi
check("ステップ5 ∫_0^{π/2} e^{−2kRθ/π} dθ = π(1 − e^{−kR})/(2kR)", eq(sp.integrate(sp.exp(-c_ * th), (th, 0, pi / 2)), pi * (1 - sp.exp(-k_ * R_)) / (2 * k_ * R_)))
check("ステップ5 原始関数 −e^{−cθ}/c", eq(sp.diff(-sp.exp(-c_ * th) / c_, th), sp.exp(-c_ * th)))
MR = sp.symbols("M_R", positive=True)
check("ステップ5 2M_R R·π/(2kR)(1 − e^{−kR}) < πM_R/k", eq(2 * MR * R_ * pi / (2 * k_ * R_) * (1 - sp.exp(-k_ * R_)), pi * MR / k_ * (1 - sp.exp(-k_ * R_))))
for kv, R in ((1, 10), (2.5, 30), (0.7, 100)):
    arc = semicircle(sp.exp(I * kv * z) * z / (z**2 + 1), R)
    check(f"補題 |∫_{{C_R}} e^{{ikz}} z/(z²+1) dz| < π M_R/k（k = {kv}, R = {R}）", bool(abs(arc) < mp.pi * (R / (R * R - 1)) / kv))
# k < 0：下半分
zL = R_ * sp.exp(-I * ths)
kn = sp.symbols("kappa", positive=True)   # k = −κ
check("k<0 z = Re^{−iθ} で |e^{ikz}| = e^{−|k|R sin θ}", eq(sp.Abs(sp.exp(I * (-kn) * sp.expand_complex(zL))).rewrite(sp.exp), sp.exp(-kn * R_ * sp.sin(ths))))
check("k<0 |dz/dθ| = R も同じ", eq(sp.Abs(sp.diff(zL, ths)), R_))
for kv, R in ((-1, 10), (-2.5, 30), (-0.7, 100)):
    arc = semicircle(sp.exp(I * kv * z) * z / (z**2 + 1), R, lower=True)
    check(f"補題（k<0）下の半円 |∫| < π M_R/|k|（k = {kv}, R = {R}）", bool(abs(arc) < mp.pi * (R / (R * R - 1)) / abs(kv)))

# ── 例題 cos(kx)/(x²+a²) と式を読む ─────────────────
check("例題 Res(e^{ikz}/(z²+a²), ia) = e^{−ka}/(2ia)", eq(sp.residue(sp.exp(I * k_ * z) / (z**2 + a_**2), z, I * a_), sp.exp(-k_ * a_) / (2 * I * a_)))
check("例題 2πi e^{−ka}/(2ia) = (π/a)e^{−ka}", eq(2 * pi * I * sp.exp(-k_ * a_) / (2 * I * a_), pi / a_ * sp.exp(-k_ * a_)))
for kv, av in ((1.7, 0.6), (0.3, 2.0), (4.0, 1.0)):
    num = 2 * mp.quadosc(lambda t: mp.cos(kv * t) / (t * t + av * av), [0, mp.inf], omega=kv)
    close(f"例題 ∫cos kx/(x²+a²) = (π/a)e^{{−ka}}（k = {kv}, a = {av}）", num, mp.pi / av * mp.e ** (-kv * av), 1e-10)
check("式を読む k<0：Res(e^{ikz}/(z²+a²), −ia) = e^{ka}/(−2ia)（k = −κ）", eq(sp.residue(sp.exp(-I * kn * z) / (z**2 + a_**2), z, -I * a_), sp.exp(-kn * a_) / (-2 * I * a_)))
check("式を読む k<0：−2πi·e^{ka}/(−2ia) = (π/a)e^{ka} = (π/a)e^{−|k|a}", eq(-2 * pi * I * sp.exp(-kn * a_) / (-2 * I * a_), pi / a_ * sp.exp(-kn * a_)))
kv, av = -1.5, 0.8
num = 2 * mp.quadosc(lambda t: mp.cos(kv * t) / (t * t + av * av), [0, mp.inf], omega=abs(kv))
close("式を読む k = −1.5, a = 0.8 で (π/a)e^{−|k|a}", num, mp.pi / av * mp.e ** (-abs(kv) * av), 1e-10)
check("式を読む k = 0 で ∫dx/(x²+a²) = π/a", eq(sp.integrate(1 / (x**2 + a_**2), (x, -sp.oo, sp.oo)), pi / a_))

# ── 手が止まりやすいところ ─────────────────────
R = 40
arc_dn = semicircle(sp.exp(I * z) / (z**2 + 1), R, lower=True)
close("手が止まりやすいところ e^{iz}/(z²+1) を下で閉じると、半円の積分 → 2π sinh 1（R = 40）", arc_dn, 2 * mp.pi * mp.sinh(1), 1e-3)
close("手が止まりやすいところ 2π sinh 1 ≈ 7.38", 2 * mp.pi * mp.sinh(1), 7.3833, 1e-4)
check("手が止まりやすいところ 下で閉じた留数：−2πi·Res(−i) = πe", eq(-2 * pi * I * sp.residue(sp.exp(I * z) / (z**2 + 1), z, -I), pi * E))

# ── 確認問題11.1 ───────────────────────────────
check("11.1(1) Res(1/(z²+4), 2i) = 1/(4i)、答え π/2", eq(sp.residue(1 / (z**2 + 4), z, 2 * I), 1 / (4 * I)) and eq(2 * pi * I / (4 * I), pi / 2))
check("11.1(2) 根 −1 ± i、h'(−1+i) = 2i、答え π", set(sp.solve(z**2 + 2 * z + 2, z)) == {-1 + I, -1 - I} and eq((2 * z + 2).subs(z, -1 + I), 2 * I))
check("11.1(3) (z+1)² + 1 = z² + 2z + 2", eq(sp.expand((z + 1) ** 2 + 1), z**2 + 2 * z + 2))
check("11.1(3) (R−1)² − 1 = R² − 2R", eq(sp.expand((R_ - 1) ** 2 - 1), R_**2 - 2 * R_))
check("11.1(3) πR/(R² − 2R) = π/(R − 2)", eq(sp.simplify(pi * R_ / (R_**2 - 2 * R_) - pi / (R_ - 2)), 0))
for R in (2.5, 3, 10, 50):
    g = sp.lambdify(z, z**2 + 2 * z + 2, "mpmath")
    mn = min(abs(g(R * mp.e ** (1j * mp.pi * j / 4000))) for j in range(4001))
    check(f"11.1(3) 半円の上で |z²+2z+2| ≥ R² − 2R（R = {R}）", bool(mn >= R * R - 2 * R - 1e-20))
    arc = semicircle(1 / (z**2 + 2 * z + 2), R)
    check(f"11.1(3) |半円の積分| ≤ π/(R−2)（R = {R}）", bool(abs(arc) <= mp.pi / (R - 2)))

# ── 確認問題11.2（sin の置きかえ） ─────────────────
f112 = 1 / (5 + 4 * (z - 1 / z) / (2 * I)) / (I * z)
check("11.2 置きかえると 1/(2z² + 5iz − 2)", eq(sp.simplify(f112 - 1 / (2 * z**2 + 5 * I * z - 2)), 0))
check("11.2 4 sin θ = −2i(z − 1/z)", eq(4 * (z - 1 / z) / (2 * I), -2 * I * (z - 1 / z)))
check("11.2 i(5z − 2iz² + 2i) = 2z² + 5iz − 2", eq(sp.expand(I * (5 * z - 2 * I * z**2 + 2 * I)), 2 * z**2 + 5 * I * z - 2))
check("11.2 根は −i/2 と −2i", set(sp.solve(2 * z**2 + 5 * I * z - 2, z)) == {-I / 2, -2 * I})
check("11.2 h' = 4z + 5i は −i/2 で 3i、留数 1/(3i)", eq((4 * z + 5 * I).subs(z, -I / 2), 3 * I) and eq(sp.residue(1 / (2 * z**2 + 5 * I * z - 2), z, -I / 2), 1 / (3 * I)))
check("11.2 2πi/(3i) = 2π/3", eq(2 * pi * I / (3 * I), 2 * pi / 3))
close("11.2 ∫dθ/(5+4 sin θ) = 2π/3（数値）", mp.quad(lambda t: 1 / (5 + 4 * mp.sin(t)), [0, 2 * mp.pi]), 2 * mp.pi / 3)
close("11.2 ∮ dz/(2z²+5iz−2) = 2π/3（単位円で数値）", contour_unit(1 / (2 * z**2 + 5 * I * z - 2)), 2 * mp.pi / 3)
check("11.2 範囲 2π/9 < 2π/3 < 2π", bool(2 * pi / 9 < 2 * pi / 3 < 2 * pi))

# ── 確認問題11.3 ───────────────────────────────
check("11.3(1) |e^{−iz}| = e^{y}", eq(sp.Abs(sp.exp(-I * (x + I * y))).rewrite(sp.exp), sp.exp(y)))
check("11.3(1) Res(e^{−iz}/(z²+1), −i) = e^{−1}/(−2i)", eq(sp.residue(sp.exp(-I * z) / (z**2 + 1), z, -I), sp.exp(-1) / (-2 * I)))
check("11.3(1) −2πi·e^{−1}/(−2i) = π/e", eq(-2 * pi * I * sp.exp(-1) / (-2 * I), pi / E))
for R in (5, 20):
    real = mp.quad(lambda t: mp.e ** (-1j * t) / (t * t + 1), mp.linspace(-R, R, 41))
    arc = semicircle(sp.exp(-I * z) / (z**2 + 1), R, lower=True)
    close(f"11.3(1) 実軸 ＋ 下の半円 = −2πi·Res(−i) = π/e（R = {R}）", real + arc, mp.pi / mp.e, 1e-10)
    check(f"11.3(1) 下の半円の |∫| ≤ πR/(R²−1)（R = {R}）", bool(abs(arc) <= mp.pi * R / (R * R - 1)))
close("11.3(1) ∫cos x/(x²+1) = π/e（数値）", 2 * mp.quadosc(lambda t: mp.cos(t) / (t * t + 1), [0, mp.inf], omega=1), mp.pi / mp.e, 1e-10)
check("11.3(2) Res(z e^{iz}/(z²+1), i) = e^{−1}/2", eq(sp.residue(z * sp.exp(I * z) / (z**2 + 1), z, I), sp.exp(-1) / 2))
check("11.3(2) 2πi·e^{−1}/2 = πi/e", eq(2 * pi * I * sp.exp(-1) / 2, pi * I / E))
for R in (5, 20, 100):
    check(f"11.3(2) 半円の上の |z/(z²+1)| ≤ R/(R²−1)（R = {R}）", bool(maxabs_on_arc(z / (z**2 + 1), R) <= mp.mpf(R) / (R * R - 1) + mp.mpf(10) ** -25))
close("11.3(2) ∫x sin x/(x²+1) = π/e（数値）", 2 * mp.quadosc(lambda t: t * mp.sin(t) / (t * t + 1), [0, mp.inf], omega=1), mp.pi / mp.e, 1e-8)

# ── 深追い注意：1/x の速さの積分は、打ち消し合いで落ち着く ────
fs = lambda t: t * mp.sin(t) / (t * t + 1)  # noqa: E731
for A, B in ((300, 700), (1000, 400), (2000, 2000)):
    val = mp.quad(fs, mp.linspace(-A, B, int((A + B) / 2) + 1))
    check(f"深追い ∫_{{−A}}^{{B}} x sin x/(x²+1) は π/e に近い（A = {A}, B = {B}）", bool(abs(val - mp.pi / mp.e) < 2.0 / min(A, B)))
abs_int = [mp.quad(lambda t: abs(fs(t)), mp.linspace(0, L, 4 * L + 1)) for L in (100, 1000)]
check("深追い 絶対値の積分は log L のように増える（L = 100 → 1000 で約 (2/π)ln 10 増える）",
      bool(abs((abs_int[1] - abs_int[0]) - 2 / mp.pi * mp.log(10)) < 0.05))
xs = sp.symbols("x", positive=True)
check("深追い x ≥ 1 で x/(x²+1) は減る（導関数 (1−x²)/(x²+1)² ≤ 0）", eq(sp.diff(xs / (xs**2 + 1), xs), (1 - xs**2) / (xs**2 + 1) ** 2))

print("すべて OK" if ok else "NG があります")
raise SystemExit(0 if ok else 1)
