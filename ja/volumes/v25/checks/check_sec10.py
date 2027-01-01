#!/usr/bin/env python3
"""第25巻 第10節「留数定理」の本文の導き方と、直しで書き足した式・数値の検算（審査役1の道具）。
使い方: python3 -B ja/volumes/v25/checks/check_sec10.py   （すべて OK なら終了コード 0）

check_v25.py の第10節の項目（例題と確認問題の値）に加えて、本文の導き方
（ステップ3・4の公式、循環と流束の対応、見積もりの不等式、留数の和）と、
直しで足した確認問題10.2(4)、別冊の書き足し（流束の読み方、10.3 の確かめ）を確かめる。
周回積分は、円をパラメータ表示した数値積分（mpmath）で突き合わせる。"""
import random

import mpmath as mp
import sympy as sp

mp.mp.dps = 30
z = sp.symbols("z")
t = sp.symbols("t")
I, pi, E = sp.I, sp.pi, sp.E
ok = True


def check(name, cond):
    global ok
    res = bool(cond) if isinstance(cond, bool) else bool(sp.simplify(cond))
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


def contour(f, center=0, radius=1):
    """円 |z - center| = radius を反時計回りに1周する積分の数値。f は sympy の式か、z を受け取る関数。"""
    g = sp.lambdify(z, f, "mpmath") if isinstance(f, sp.Basic) else f
    c0, R0 = complex(center), float(radius)

    def integrand(s):
        zz = c0 + R0 * mp.e ** (1j * s)
        return g(zz) * 1j * R0 * mp.e ** (1j * s)

    return mp.quad(integrand, [0, mp.pi / 2, mp.pi, 3 * mp.pi / 2, 2 * mp.pi])


def circ_flux(fn, center, radius):
    """場 F = (u, -v)（f = u + iv）の、円に沿った循環と、円から外へ出ていく流束を、線積分で直接求める。"""
    c0, R0 = complex(center), float(radius)

    def F(s):
        zz = c0 + R0 * mp.e ** (1j * s)
        w = fn(zz)
        return mp.re(w), -mp.im(w)

    def circ(s):  # F・dr、dr = (−R sin s, R cos s) ds
        Fx, Fy = F(s)
        return Fx * (-R0 * mp.sin(s)) + Fy * (R0 * mp.cos(s))

    def flux(s):  # F・n dl、n dl = (cos s, sin s) R ds
        Fx, Fy = F(s)
        return (Fx * mp.cos(s) + Fy * mp.sin(s)) * R0

    pts = [0, mp.pi / 2, mp.pi, 3 * mp.pi / 2, 2 * mp.pi]
    return mp.quad(circ, pts), mp.quad(flux, pts)


# ── ステップ3：Res(g/h, a) = g(a)/h'(a) ─────────────────────
for g, h, a, name in [
    (1, z**2 + 1, I, "1/(z²+1) の i"),
    (sp.exp(I * z), z**2 + 4, 2 * I, "e^{iz}/(z²+4) の 2i"),
    (sp.cos(z), sp.sin(z), 0, "cos z/sin z の 0"),
    (z**2 + 3, z**3 - 1, sp.exp(2 * pi * I / 3), "(z²+3)/(z³−1) の e^{2πi/3}"),
    (sp.exp(z), sp.exp(z) - 1, 2 * pi * I, "e^z/(e^z−1) の 2πi"),
]:
    g = sp.sympify(g)
    lhs = sp.residue(g / h, z, a)
    rhs = (g / sp.diff(h, z)).subs(z, a)
    check(f"ステップ3 g(a)/h'(a) = 留数（{name}）", eq(lhs, rhs))

# ステップ3：h(a) = 0、h'(a) ≠ 0 なら h = (z − a){h'(a) + h''(a)/2!(z − a) + …}（波かっこの中の z = a での値は h'(a)）
for h, a, name in [(z**2 + 1, I, "z²+1 の i"), (sp.sin(z), 0, "sin z の 0"), (z**3 - 1, sp.exp(2 * pi * I / 3), "z³−1 の e^{2πi/3}")]:
    kval = sp.limit(h / (z - a), z, a)
    check(f"ステップ3 h/(z − a) → h'(a)（{name}、1位の零点）", eq(kval, sp.diff(h, z).subs(z, a)) and not eq(kval, 0))

# ステップ3の確かめ：h = z − a なら Res(g/(z − a), a) = g(a)
for g, a in [(sp.exp(z), 1), (sp.cos(z) + z**2, I), (1 / (z + 3), 2)]:
    check(f"ステップ3の確かめ h = z − a なら留数は g(a)（g = {g}、a = {a}）", eq(sp.residue(g / (z - a), z, a), g.subs(z, a)))

# 第9節の零点の位数とステップ3の条件（g(a) = 0 でも式の値は留数と一致する）
check("ステップ3 g(a) = 0 でも値は一致（(z − i)/(z²+1) の i で 1/(2i)·0 ではなく、約分すると正則で留数0）",
      eq(sp.residue((z - I) / (z**2 + 1), z, I), 0) and eq(((z - I) / sp.diff(z**2 + 1, z)).subs(z, I), 0))

# ── ステップ4：m 位の極の公式 ─────────────────────────────
asym = sp.symbols("a")
for m in range(1, 6):
    cs = sp.symbols(f"c0:{m + 4}")
    # 一般のローラン級数（主要部 m 項＋正則部 4 項）。cs[j] は (z − a)^(j − m) の係数なので、a₋₁ は cs[m − 1]
    f = sum(cs[j] * (z - asym) ** (j - m) for j in range(m + 4))
    # (z − a)^m f を項ごとにかける。同じ底のべきがまとまり、負のべきのない多項式になるので、
    # 微分してから z = a を代入すれば極限と同じ
    phi = sp.Add(*[(z - asym) ** m * term for term in f.args])
    check(f"ステップ4 m = {m}：(z − a)^m f に負のべきが残らない（z の多項式）", phi.is_polynomial(z))
    formula = sp.diff(phi, z, m - 1).subs(z, asym) / sp.factorial(m - 1)
    check(f"ステップ4 m = {m}：1/(m−1)! · lim d^(m−1)/dz^(m−1)((z−a)^m f) = a₋₁", eq(formula, cs[m - 1]))

# ステップ4：(z − a)^m f の z = a での値を a₋ₘ と決めると、a でも正則（例：e^z/z² の z²f = e^z は z = 0 で 1 = a₋₂）
check("ステップ4 z² · e^z/z² の z → 0 の値 1 = a₋₂（e^z/z² の展開の z^{−2} の係数）",
      eq(sp.limit(z**2 * sp.exp(z) / z**2, z, 0), sp.series(sp.exp(z) / z**2, z, 0, 2).removeO().coeff(z, -2)))

# 例題(b)：z²f = e^z を1回微分して z → 0 で 1、1/1! = 1
check("例題(b) d/dz e^z → 1（z → 0）、1/(2−1)! = 1、Res(e^z/z², 0) = 1",
      sp.limit(sp.diff(sp.exp(z), z), z, 0) == 1 and sp.factorial(1) == 1 and sp.residue(sp.exp(z) / z**2, z, 0) == 1)

# よくある誤解：1/z² は2位の極で留数0、(z − a)f は発散
check("よくある誤解 Res(1/z², 0) = 0", sp.residue(1 / z**2, z, 0) == 0)
check("よくある誤解 2位の極では (z − a)f が発散（z · 1/z² → ∞）", sp.limit(sp.Abs(z * (1 / z**2)), z, 0) == sp.oo)

# ── 留数定理（図10.1・ステップ1）：大きな曲線 = 小さな円の和 ───────────
f3 = 1 / ((z + sp.Rational(7, 10) - I / 5) * (z - sp.Rational(7, 20) + I * sp.Rational(7, 20)) * (z - sp.Rational(9, 10) - I * sp.Rational(9, 20)) * (z - sp.Rational(21, 10) + I * sp.Rational(3, 4)))
poles = [-sp.Rational(7, 10) + I / 5, sp.Rational(7, 20) - I * sp.Rational(7, 20), sp.Rational(9, 10) + I * sp.Rational(9, 20)]
small = sum(contour(f3, complex(p), 0.24) for p in poles)
big = contour(f3, 0, 1.6)  # 半径 1.6 の円は内側の3点を囲み、外の点 2.1 − 0.75i（|·| ≈ 2.23）は囲まない
res_sum = sum(sp.residue(f3, z, p) for p in poles)
close("ステップ1 大きな円の積分 = 小さな円 C_1〜C_3 の積分の和", big, small, 1e-10)
close("ステップ1 小さな円の積分の和 = 2πi × 内側の留数の和", small, complex(2 * pi * I * res_sum), 1e-10)

# ── 循環と流束（場 F = (u, −v)）────────────────────────────
for A, B, a in [(1, 0, 0), (0, 1, 0), (2, -3, 0.5 + 0.3j), (-1.5, 0.7, -1 + 2j)]:
    fn = lambda zz, A=A, B=B, a=a: (A + 1j * B) / (zz - a)
    cir, flx = circ_flux(fn, a, 0.8)
    close(f"循環 = −2πB（A = {A}, B = {B}）", cir, -2 * mp.pi * B, 1e-12)
    close(f"流束 = 2πA（A = {A}, B = {B}）", flx, 2 * mp.pi * A, 1e-12)
    close(f"∮ f dz = 循環 + i 流束（A = {A}, B = {B}）", contour(sp.sympify(A + I * B) / (z - sp.nsimplify(a)), a, 0.8), complex(cir) + 1j * complex(flx), 1e-12)
# 場を (u, v) と読むと循環も流束も 0 になる（(u, −v) でなければならない理由）
fn = lambda zz: (2 - 3j) / zz
cir_uv = mp.quad(lambda s: mp.re(fn(mp.e ** (1j * s))) * (-mp.sin(s)) + mp.im(fn(mp.e ** (1j * s))) * mp.cos(s), [0, 2 * mp.pi])
flx_uv = mp.quad(lambda s: mp.re(fn(mp.e ** (1j * s))) * mp.cos(s) + mp.im(fn(mp.e ** (1j * s))) * mp.sin(s), [0, 2 * mp.pi])
close("場を (u, v) と読むと循環は 0", cir_uv, 0, 1e-12)
close("場を (u, v) と読むと流束は 0", flx_uv, 0, 1e-12)
# 第4節の湧き出しと渦
m_, G_ = sp.symbols("m Gamma", positive=True)
a0 = sp.Rational(1, 3) - I
check("湧き出し (m/2π)log(z − a) の導関数 m/(2π(z − a)) の留数 m/2π、2π 倍で m",
      eq(sp.residue(sp.diff(m_ / (2 * pi) * sp.log(z - a0), z), z, a0) * 2 * pi, m_))
check("渦 −i(Γ/2π)log(z − a) の導関数の留数 −iΓ/2π、虚部の −2π 倍で Γ",
      eq(sp.residue(sp.diff(-I * G_ / (2 * pi) * sp.log(z - a0), z), z, a0), -I * G_ / (2 * pi))
      and eq(-2 * pi * sp.im(-I * G_ / (2 * pi)), G_))

# ── 見積もり：円 |z| = R の上で |z² + 1| ≥ R² − 1、2πR/(R² − 1) → 0 ─────────
random.seed(1)
good = True
for R in (1.5, 2, 5, 30):
    for _ in range(400):
        s = random.uniform(0, 2 * 3.141592653589793)
        zz = R * complex(mp.cos(s), mp.sin(s))
        good &= abs(zz**2 + 1) >= R * R - 1 - 1e-12
check("|z² + 1| ≥ R² − 1（R = 1.5, 2, 5, 30 の円の上の 1600 点）", good)
Rs = sp.symbols("R", positive=True)
check("2πR/(R² − 1) → 0（R → ∞）", sp.limit(2 * pi * Rs / (Rs**2 - 1), Rs, sp.oo) == 0)
check("(M/R²)·2πR = 2πM/R → 0", sp.limit((m_ / Rs**2) * 2 * pi * Rs, Rs, sp.oo) == 0)

# ── すべての特異点の留数の和は0（有限個の孤立特異点、|f| ≤ M/|z|²）───────────
for f, name in [
    (1 / (z**2 + 1), "1/(z²+1)"),
    (1 / (z**2 - 3 * z + 2), "1/(z²−3z+2)"),
    (z / ((z - 1) * (z - 2) * (z + 3)), "z/((z−1)(z−2)(z+3))"),
    (1 / (z**4 + 1), "1/(z⁴+1)"),
    ((z + 5) / (z**3 * (z - 2) ** 2), "(z+5)/(z³(z−2)²)"),
]:
    sing = sp.solve(sp.denom(sp.together(f)), z)
    total = sum(sp.residue(f, z, p) for p in set(sing))
    check(f"留数の和 = 0（{name}）", eq(total, 0))
# 孤立した真性特異点だけをもつ (e^{1/z} − 1)/z：|f| ≤ M/|z|²、原点の留数 0（e^{1/z} − 1 = 1/z + …）
close("留数の和 = 0（(e^{1/z} − 1)/z、真性特異点。∮_(|z|=1) = 2πi × 0）", contour((sp.exp(1 / z) - 1) / z, 0, 1), 0, 1e-20)
# 1/z のようにゆっくり小さくなると、和は0とは限らない（確認問題10.3 の関数：和は1）
f103 = (z**2 + 1) / (z * (z - 1) ** 2)
check("1/z のように小さくなる 10.3 の関数では和は 1（0 ではない）", sp.residue(f103, z, 0) + sp.residue(f103, z, 1) == 1)
# |f − c/z| ≤ M/|z|² なら和は c（10.3 は c = 1、到達テスト5(3) の z/((z−1)(z−2)) も c = 1）
fz = z / ((z - 1) * (z - 2))
check("|f − c/z| ≤ M/|z|² なら和は c（10.3：c = 1、f − 1/z = 2/(z−1)²）", eq(f103 - 1 / z, 2 / (z - 1) ** 2))
check("同じく到達テスト5(3) の z/((z−1)(z−2))：c = 1、和 = −1 + 2 = 1",
      eq(sp.limit(z * fz, z, sp.oo), 1) and sp.residue(fz, z, 1) + sp.residue(fz, z, 2) == 1)
# 切れ目のある関数では成り立たない：Log z/(z²+1)² は |z| ≥ 10 で |f| ≤ 1/|z|² なのに、±i の留数の和は π/4
fL = sp.log(z) / (z**2 + 1) ** 2
rL = sp.residue(fL, z, I) + sp.residue(fL, z, -I)
check("Log z/(z²+1)² の ±i の留数の和 = π/4（0 ではない）", eq(rL, pi / 4))
gL = sp.lambdify(z, fL, "mpmath")
good = True
for R in (10, 20, 100, 1000):
    for k in range(720):
        s = -mp.pi + 2 * mp.pi * (k + 0.5) / 720
        zz = R * mp.e ** (1j * s)
        good &= abs(gL(zz)) <= 1 / R**2
check("Log z/(z²+1)² は |z| = 10, 20, 100, 1000 の円の上で |f| ≤ 1/|z|²", good)
# 主値 Log は sympy の log（偏角は −π < Arg ≤ π）であることの確かめ
check("sympy の log(−1) = iπ（主値 Log と同じ約束）", eq(sp.log(-1), I * pi))
# √z の主値でも：1/(√z (z²+1)) の ±i の留数の和は −√2/2
fS = 1 / (sp.sqrt(z) * (z**2 + 1))
check("1/(√z(z²+1)) の ±i の留数の和 = −√2/2（0 ではない）", eq(sp.residue(fS, z, I) + sp.residue(fS, z, -I), -sp.sqrt(2) / 2))

# ── 確認問題10.2 ─────────────────────────────────────────
f102 = 1 / (z**2 - 3 * z + 2)
# (2) の流束と循環：円 |z| = 3/2 で循環 0、流束 −2π（z = 1 の吸い込み）
fn = sp.lambdify(z, f102, "mpmath")
cir, flx = circ_flux(fn, 0, 1.5)
close("10.2(2) 円 |z| = 3/2 に沿った F の循環 = 0", cir, 0, 1e-12)
close("10.2(2) 円 |z| = 3/2 から出ていく F の流束 = −2π", flx, -2 * mp.pi, 1e-12)
cir2, flx2 = circ_flux(fn, 2, 0.5)
close("10.2(2) z = 2 のまわりの流束 = 2π（湧き出し）", flx2, 2 * mp.pi, 1e-12)
cir3, flx3 = circ_flux(fn, 0, 3)
close("10.2(1) 円 |z| = 3 から出ていく流束 = 0（打ち消し合い）", flx3, 0, 1e-12)
# (3) の不等式
good = True
for R in (mp.mpf("2.5"), mp.mpf(3), mp.mpf(10), mp.mpf(50)):
    for k in range(400):
        s = 2 * mp.pi * k / 400
        zz = R * mp.e ** (1j * s)
        good &= abs(zz - 1) >= R - 1 - 1e-25 and abs(zz - 2) >= R - 2 - 1e-25 and abs(fn(zz)) <= 1 / ((R - 1) * (R - 2)) + 1e-25
check("10.2(3) |z−1| ≥ R−1、|z−2| ≥ R−2、|f| ≤ 1/((R−1)(R−2))（R = 2.5, 3, 10, 50）", good)
check("10.2(3) 2πR/((R−1)(R−2)) → 0", sp.limit(2 * pi * Rs / ((Rs - 1) * (Rs - 2)), Rs, sp.oo) == 0)
# (4) 大きな円 = 2つの小さな円の和 = 2πi(Res(1) + Res(2))
close("10.2(4) ∮_(|z|=3) = ∮_(|z−1|=1/3) + ∮_(|z−2|=1/3)", contour(f102, 0, 3), contour(f102, 1, sp.Rational(1, 3)) + contour(f102, 2, sp.Rational(1, 3)), 1e-12)
close("10.2(4) 小さな円の積分 = 2πi × Res（z = 1）", contour(f102, 1, sp.Rational(1, 3)), complex(2 * pi * I * sp.residue(f102, z, 1)), 1e-12)
close("10.2(4) 小さな円の積分 = 2πi × Res（z = 2）", contour(f102, 2, sp.Rational(1, 3)), complex(2 * pi * I * sp.residue(f102, z, 2)), 1e-12)

# ── 確認問題10.1 の別冊の書き足し ─────────────────────────────
check("10.1(2) h = z²+4 の ±2i で h' = 2z ≠ 0（1位の零点）", all(sp.diff(z**2 + 4, z).subs(z, p) != 0 for p in (2 * I, -2 * I)))
check("10.1(3) z³f = cos z を2回微分して −cos z、z → 0 で −1、1/2! をかけて −1/2",
      sp.limit(sp.diff(sp.cos(z), z, 2), z, 0) == -1 and sp.residue(sp.cos(z) / z**3, z, 0) == -sp.Rational(1, 2))

# ── 確認問題10.3 の別冊の書き足し ─────────────────────────────
check("10.3 (z−1)²f = z + 1/z を1回微分して 1 − 1/z²、z → 1 で 0", eq(sp.diff(sp.cancel((z - 1) ** 2 * f103), z), 1 - 1 / z**2) and sp.limit(1 - 1 / z**2, z, 1) == 0)
check("10.3 z² + 1 − (z − 1)² = 2z", eq(z**2 + 1 - (z - 1) ** 2, 2 * z))
good = True
g103 = sp.lambdify(z, f103 - 1 / z, "mpmath")
for R in (mp.mpf("1.5"), mp.mpf(2), mp.mpf(5), mp.mpf(40)):
    for k in range(400):
        s = 2 * mp.pi * k / 400
        zz = R * mp.e ** (1j * s)
        good &= abs(g103(zz)) <= 2 / (R - 1) ** 2 + 1e-25
check("10.3 円 |z| = R の上で |f − 1/z| ≤ 2/(R−1)²（R = 1.5, 2, 5, 40）", good)
check("10.3 2πR · 2/(R−1)² = 4πR/(R−1)² → 0", sp.limit(4 * pi * Rs / (Rs - 1) ** 2, Rs, sp.oo) == 0)
for R in (1.5, 2, 7):
    close(f"10.3 ∮_(|z|={R}) f dz = 2πi（R によらない）", contour(f103, 0, R), 2j * mp.pi, 1e-12)

print("すべて OK" if ok else "NG があります")
raise SystemExit(0 if ok else 1)
