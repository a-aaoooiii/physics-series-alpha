#!/usr/bin/env python3
"""問題集 第27巻「偏微分方程式Ⅱ」基本1〜8 の検算（甲）。
問題文・解説・確かめ・よくある誤り・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と数値
（数値積分、差分、乱数、時間の刻みで弦を追う計算）で確かめる。各行が OK か NG で始まる。
使い方: python3 -B ja/problems/p27/checks/check_p27_kihon.py"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy import integrate, optimize, special

ok_all = True
N = 0


def check(name, cond):
    global ok_all, N
    N += 1
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(a - b)) == 0


def close(a, b, tol=1e-9):
    return abs(complex(a) - complex(b)) <= tol * max(1.0, abs(complex(b)))


def shown(exact, text):
    """解説に書いた丸めた値 text が、丸める前の値 exact を同じけた数で丸めたものか"""
    v = Decimal(str(sp.N(sp.sympify(exact), 30)))
    return v.quantize(Decimal(text), rounding=ROUND_HALF_UP) == Decimal(text)


def quad(f, a, b, **k):
    k.setdefault("limit", 400)
    return integrate.quad(f, a, b, **k)[0]


pi = math.pi
rng = np.random.default_rng(27)
x, y, z = sp.symbols("x y z", real=True)

# ── 基本1　立方体の対角線を軸にした模様 ─────────────────────
r2 = x**2 + y**2 + z**2
P2 = lambda c: (3 * c**2 - 1) / 2
cosg = (x + y + z) / (sp.sqrt(3) * sp.sqrt(r2))
check("基本1(1) 3cos²γ = 1 + 2(xy+yz+zx)/r²", eq(3 * cosg**2, 1 + 2 * (x * y + y * z + z * x) / r2))
check("基本1(1) P₂(cosγ) = (xy+yz+zx)/r²", eq(P2(cosg), (x * y + y * z + z * x) / r2))


def Y2(m, th, ph):
    """問題文に書いた l = 2 の表"""
    if m == 0:
        return math.sqrt(5 / (16 * pi)) * (3 * math.cos(th) ** 2 - 1) + 0j
    s = 1 if m > 0 else -1
    if abs(m) == 1:
        return -s * math.sqrt(15 / (8 * pi)) * math.sin(th) * math.cos(th) * np.exp(1j * s * ph)
    return math.sqrt(15 / (32 * pi)) * math.sin(th) ** 2 * np.exp(2j * s * ph)


Ysc = getattr(special, "sph_harm_y", None)
if Ysc is None:
    Ysc = lambda l, m, th, ph: special.sph_harm(m, l, ph, th)  # noqa: E731
check("基本1 問題文の Y₂ₘ の表が SciPy の球面調和関数と一致", all(close(Y2(m, 0.7, 1.9), Ysc(2, m, 0.7, 1.9), 1e-12) for m in range(-2, 3)))
tp, pp = math.acos(1 / math.sqrt(3)), pi / 4
dirv = lambda th, ph: np.array([math.sin(th) * math.cos(ph), math.sin(th) * math.sin(ph), math.cos(th)])  # noqa: E731
check("基本1(2) 対角線の向き：cosθ' = 1/√3、φ' = π/4 で (1,1,1)/√3", np.allclose(dirv(tp, pp), np.ones(3) / math.sqrt(3)))
check("基本1(2) sin²θ' = 2/3、sinθ'cosθ' = √2/3", close(math.sin(tp) ** 2, 2 / 3) and close(math.sin(tp) * math.cos(tp), math.sqrt(2) / 3))
check("基本1(2) √(5/4π)·4π/5 = √(4π/5)", close(math.sqrt(5 / (4 * pi)) * 4 * pi / 5, math.sqrt(4 * pi / 5)))
# 係数を、加法定理を使わずに、球面の上の積分 ∫ conj(Y) f dΩ で出す
gt, gw = np.polynomial.legendre.leggauss(24)
phs = np.arange(48) * 2 * pi / 48


def sphere(f):
    return sum(w * sum(f(math.acos(u), p) for p in phs) * 2 * pi / 48 for u, w in zip(gt, gw))


pat = lambda th, ph, n=np.ones(3) / math.sqrt(3): math.sqrt(5 / (4 * pi)) * P2(float(dirv(th, ph) @ n))  # noqa: E731
cint = {m: sphere(lambda th, ph: np.conj(Y2(m, th, ph)) * pat(th, ph)) for m in range(-2, 3)}
cans = {0: 0, 1: -np.exp(-1j * pi / 4) / math.sqrt(3), -1: np.exp(1j * pi / 4) / math.sqrt(3), 2: -1j / math.sqrt(6), -2: 1j / math.sqrt(6)}
check("基本1(2) 係数 c₀=0、c±₁=∓e^{∓iπ/4}/√3、c±₂=∓i/√6（球面の積分で）", all(abs(cint[m] - cans[m]) < 1e-12 for m in cans))
check("基本1(2) c±₁ の途中 √(3/2)·√2/3 = 1/√3、c±₂ の途中 √(3/8)·2/3 = 1/√6", close(math.sqrt(1.5) * math.sqrt(2) / 3, 1 / math.sqrt(3)) and close(math.sqrt(3 / 8) * 2 / 3, 1 / math.sqrt(6)))
check("基本1(2) 2乗の和 = 2/3 + 2/6 = 1", close(sum(abs(v) ** 2 for v in cans.values()), 1))
check("基本1(3) 模様の2乗の積分 = 1（軸を傾けても）", close(sphere(lambda th, ph: pat(th, ph) ** 2), 1, 1e-12) and close(sphere(lambda th, ph: abs(Y2(0, th, ph)) ** 2), 1, 1e-12))
poly = x * y + y * z + z * x
check("基本1(3) ∇²(xy+yz+zx) = 0", sum(sp.diff(poly, s, 2) for s in (x, y, z)) == 0)
n1, n2, n3 = sp.symbols("n1 n2 n3", real=True)
ndr = n1 * x + n2 * y + n3 * z
check("基本1(3) ∇²(n·r)² = 2|n|²、∇²r² = 6 なので、どの軸でも ∇²(3(n·r)² − r²)/2 = 0", eq(sum(sp.diff(ndr**2, s, 2) for s in (x, y, z)), 2 * (n1**2 + n2**2 + n3**2)) and sum(sp.diff(r2, s, 2) for s in (x, y, z)) == 6)
check("基本1(3) r を2倍にすると4倍", eq(poly.subs({x: 2 * x, y: 2 * y, z: 2 * z}, simultaneous=True), 4 * poly))
check("基本1(3) l = 0, 1, 3, 4 の成分はない（球面の積分で）", all(abs(sphere(lambda th, ph: np.conj(Ysc(l, m, th, ph)) * pat(th, ph))) < 1e-12 for l in (0, 1, 3, 4) for m in range(-l, l + 1)))
check("基本1 確かめ z 軸の向きで0、(1,−1,0) で xy/r² = −1/2 = P₂(0)", poly.subs({x: 0, y: 0, z: 1}) == 0 and sp.Rational(poly.subs({x: 1, y: -1, z: 0}), 2) == sp.Rational(-1, 2) == P2(sp.Integer(0)))
for th, ph in ((0.8, 0.3), (2.2, 4.0)):
    X_, Y_, Z_ = dirv(th, ph)
    k = math.sqrt(5 / (4 * pi))
    check(f"基本1 確かめ m=±1 の和 = √(5/4π)z(x+y)、m=±2 の和 = √(5/4π)xy（θ={th}）",
          close(cans[1] * Y2(1, th, ph) + cans[-1] * Y2(-1, th, ph), k * Z_ * (X_ + Y_), 1e-12) and close(cans[2] * Y2(2, th, ph) + cans[-2] * Y2(-2, th, ph), k * X_ * Y_, 1e-12))
c45 = {m: math.sqrt(4 * pi / 5) * np.conj(Y2(m, pi / 4, pi / 4)) for m in range(-2, 3)}
check("基本1 誤り θ'=45° なら c₀ = 1/4、2乗の和は1のまま", close(c45[0], 0.25) and close(sum(abs(v) ** 2 for v in c45.values()), 1))
check("基本1 θ' ≈ 54.7°", shown(math.degrees(tp), "54.7"))
cbad = {m: np.conj(cans[m]) for m in cans}
check("基本1 誤り 共役を忘れると c₁ = −e^{iπ/4}/√3、c₂ = i/√6、2乗の和は1", close(cbad[1], -np.exp(1j * pi / 4) / math.sqrt(3)) and close(cbad[2], 1j / math.sqrt(6)) and close(sum(abs(v) ** 2 for v in cbad.values()), 1))
vbad = sum(cbad[m] * Y2(m, tp, pp) for m in cbad) / math.sqrt(5 / (4 * pi))
vgood = sum(cans[m] * Y2(m, tp, pp) for m in cans) / math.sqrt(5 / (4 * pi))
check("基本1 誤り 共役を忘れると対角線の向きで −1/3（正しくは1）", close(vbad, -1 / 3, 1e-12) and close(vgood, 1, 1e-12))
nb = dirv(tp, -pi / 4)
check("基本1 誤り 共役を忘れた模様は、方位角 −π/4 の軸の模様", all(close(sum(cbad[m] * Y2(m, th, ph) for m in cbad), pat(th, ph, nb), 1e-12) for th, ph in ((0.8, 0.3), (2.2, 4.0))))
check("基本1 もう一歩 P₂ の模様の m=0 の係数は P₂(cosβ)（l=3 でも）", all(close(math.sqrt(4 * pi / (2 * l + 1)) * Ysc(l, 0, b, 0.4), special.eval_legendre(l, math.cos(b)), 1e-12) for l in (2, 3) for b in (0.5, 1.3)))

# ── 基本2　1周すると位相がずれる条件 ───────────────────────
xs, L = sp.symbols("x L", positive=True)


def end_term(mu, f0, df0, g0, dg0):
    fL, dfL, gL, dgL = mu * f0, mu * df0, mu * g0, mu * dg0
    return -((np.conj(fL) * dgL - np.conj(dfL) * gL) - (np.conj(f0) * dg0 - np.conj(df0) * g0))


v = rng.normal(size=8)
f0, df0, g0, dg0 = v[0] + 1j * v[1], v[2] + 1j * v[3], v[4] + 1j * v[5], v[6] + 1j * v[7]
check("基本2(1) 位相がずれる条件では端の項が0（乱数、α = 0.4, 2.0, 5.1）", all(abs(end_term(np.exp(1j * a), f0, df0, g0, dg0)) < 1e-12 for a in (0.4, 2.0, 5.1)))
# 部分積分の式そのもの：条件を満たす関数で ⟨f,−g''⟩ と ⟨−f'',g⟩ を数値積分する（L = 1）
al = 1.3
kn = lambda n, a: 2 * pi * n + a  # noqa: E731
cof, cog = rng.normal(size=3) + 1j * rng.normal(size=3), rng.normal(size=3) + 1j * rng.normal(size=3)
F = lambda t, c, p: sum(ci * (1j * kn(n, al)) ** p * np.exp(1j * kn(n, al) * t) for ci, n in zip(c, (-1, 0, 1)))  # noqa: E731
cq = lambda g: quad(lambda t: g(t).real, 0, 1) + 1j * quad(lambda t: g(t).imag, 0, 1)  # noqa: E731
check("基本2(1) ⟨f,−g''⟩ = ⟨−f'',g⟩（数値積分、α = 1.3）", close(cq(lambda t: -np.conj(F(t, cof, 0)) * F(t, cog, 2)), cq(lambda t: -np.conj(F(t, cof, 2)) * F(t, cog, 0)), 1e-9))
pf, pg = sp.symbols("p q", cls=sp.Function)
fr, gr = 1 + 2 * xs - xs**3, sp.exp(xs) + sp.I * xs**2
lhs = sp.integrate(sp.expand(-fr * sp.diff(gr, xs, 2) + sp.diff(fr, xs, 2) * gr), (xs, 0, 1))
bt = fr * sp.diff(gr, xs) - sp.diff(fr, xs) * gr
check("基本2 問題文の部分積分の式（多項式と指数関数の例）", eq(lhs, -(bt.subs(xs, 1) - bt.subs(xs, 0))))
check("基本2(2) e^{ik_n x} が値と傾きの条件を満たす", all(close(np.exp(1j * kn(n, al)), np.exp(1j * al)) for n in range(-3, 4)))
nn, mm, a_ = sp.symbols("n m alpha", real=True)
sols = sp.solve(sp.Eq((2 * sp.pi * nn + a_) ** 2, (2 * sp.pi * mm + a_) ** 2), a_)
check("基本2(2) 重なるのは α = −π(n+n')", len(sols) == 1 and eq(sols[0], -sp.pi * (nn + mm)))
coin = sorted({-(n + m) for n in range(-6, 7) for m in range(-6, 7) if n != m and 0 <= -(n + m) < 2})
check("基本2(2) 0 ≦ α < 2π では α/π = 0, 1 だけ", coin == [0, 1])
check("基本2(2) α = 0：n = ±1 がどちらも 4π²、α = π：n = 0, −1 がどちらも π²、n と −n−1", close(kn(1, 0) ** 2, 4 * pi**2) and close(kn(-1, 0) ** 2, 4 * pi**2) and close(kn(0, pi) ** 2, pi**2) and close(kn(-1, pi) ** 2, pi**2) and all(close(kn(n, pi) ** 2, kn(-n - 1, pi) ** 2) for n in range(4)))
check("基本2 図1 縦の値（π² 単位）：n=0 は (α/π)²、n=±1 は (α/π±2)²", all(close((kn(n, a * pi) / pi) ** 2, (a + 2 * n) ** 2) for n in (-1, 0, 1) for a in (0.3, 1.1, 1.9)))
check("基本2 図1 n = 1 は α = 2π で 16π²", close(kn(1, 2 * pi) ** 2, 16 * pi**2))
check("基本2(3) 端の項 = −3(f̄(0)g'(0) − f̄'(0)g(0))、例では −3", close(end_term(2, f0, df0, g0, dg0), -3 * (np.conj(f0) * dg0 - np.conj(df0) * g0), 1e-12) and end_term(2, 1, 0, 0, 1) == -3)
for n in (-1, 0, 1, 2):
    kL = 2 * pi * n - 1j * math.log(2)
    check(f"基本2(3) kL = 2πn − i ln2：e^{{ikL}} = 2、k²L² = 4π²n² − (ln2)² − 4πi n ln2（n={n}）",
          close(np.exp(1j * kL), 2, 1e-12) and close(kL**2, 4 * pi**2 * n**2 - math.log(2) ** 2 - 4j * pi * n * math.log(2), 1e-12) and (abs((kL**2).imag) > 1) == (n != 0))
check("基本2 確かめ 積の中の α が消え、積分は0（α = 0, 1.3, π でも）", all(abs(cq(lambda t: np.conj(np.exp(1j * kn(n, a) * t)) * np.exp(1j * kn(m, a) * t))) < 1e-10 for a in (0, 1.3, pi) for n, m in ((0, 1), (-1, 1), (0, -1))))
check("基本2 誤り 共役を忘れると e^{2iα} − 1：α=π/2 で −2、α=π で0", close(np.exp(2j * pi / 2) - 1, -2) and abs(np.exp(2j * pi) - 1) < 1e-12)
for n, m in ((0, 1), (-1, 1)):
    k1, k2 = 2 * pi * n - 1j * math.log(2), 2 * pi * m - 1j * math.log(2)
    check(f"基本2 誤り (3) の固有関数の積分 = 3L/(ln4 + 2πi(n'−n)) ≠ 0（{n},{m}）", close(cq(lambda t: np.conj(np.exp(1j * k1 * t)) * np.exp(1j * k2 * t)), 3 / (math.log(4) + 2j * pi * (m - n)), 1e-9))

# ── 基本3　零点は互いちがいに並ぶ ─────────────────────────
Xs = sp.symbols("X", positive=True)
ser = lambda nu, K=14: sum((-1) ** k * (Xs / 2) ** (2 * k + nu) / (sp.factorial(k) * sp.factorial(k + nu)) for k in range(K))  # noqa: E731
check("基本3 J₀' = −J₁、(xJ₁)' = xJ₀（級数で）", sp.expand(sp.diff(ser(0), Xs) + ser(1, 13)) == 0 and sp.expand(sp.diff(Xs * ser(1), Xs) - Xs * ser(0)) == 0)
z0, z1 = special.jn_zeros(0, 41), special.jn_zeros(1, 40)
check("基本3(1) J₀ のとなりあう零点のあいだに J₁ の零点、xJ₁ のとなりあう零点のあいだに J₀ の零点（40組）",
      all(any(z0[i] < q < z0[i + 1] for q in z1) for i in range(40)) and all(any(a < q < b for q in z0) for a, b in zip([0, *z1[:-1]], z1)))
check("基本3(2) α01<α11<α02<α12<…（40組）", all(z0[i] < z1[i] < z0[i + 1] for i in range(40)))
check("基本3(3) 与える値 2.405、5.520、3.832、J₀(3.832) = −0.403、α12 = 7.016", shown(z0[0], "2.405") and shown(z0[1], "5.520") and shown(z1[0], "3.832") and shown(special.j0(3.832), "-0.403") and shown(z1[1], "7.016"))
check("基本3(3) 2.405/5.520 ≈ 0.436、3.832/5.520 ≈ 0.694（正しい零点でも同じ）", shown(sp.Rational(2405, 5520), "0.436") and shown(sp.Rational(3832, 5520), "0.694") and shown(z0[0] / z0[1], "0.436") and shown(z1[0] / z0[1], "0.694"))
rr = np.linspace(0, 1, 20001)
prof = special.j0(z0[1] * rr)
turn = [i for i in range(1, 20000) if (prof[i] - prof[i - 1]) * (prof[i + 1] - prof[i]) < 0]
check("基本3(3) 断面の谷は1つだけ（0<r<a）で、r/a = 0.694、高さ −0.403", len(turn) == 1 and abs(rr[turn[0]] - 0.694) < 1e-3 and shown(prof[turn[0]], "-0.403"))


def j0_typ(q):   # 図の原稿の級数（25項）
    t = s = 1.0
    for k in range(1, 26):
        t = t * (-q * q / 4) / (k * k)
        s += t
    return s


check("基本3 図1 の曲線（級数25項）が J₀ と一致（0〜5.52）", max(abs(j0_typ(q) - special.j0(q)) for q in np.linspace(0, 5.52008, 200)) < 1e-12)
check("基本3 確かめ 大きい x で J₀ → √(2/πx)cos(x−π/4)、J₁ → √(2/πx)sin(x−π/4)", all(abs(special.j0(q) - math.sqrt(2 / (pi * q)) * math.cos(q - pi / 4)) < 0.2 / q**1.5 and abs(special.j1(q) - math.sqrt(2 / (pi * q)) * math.sin(q - pi / 4)) < 0.4 / q**1.5 for q in (50.0, 333.0)))
mid = (2.405 + 5.520) / 2
check("基本3 誤り まん中は r/a = 0.718、中身 3.963（3.9625）、高さ −0.399", shown(sp.Rational(7925, 2 * 5520), "0.718") and shown(sp.Rational(7925, 2000), "3.963") and shown(special.j0(mid), "-0.399"))
check("基本3 もう一歩 (x^{−ν}J_ν)' = −x^{−ν}J_{ν+1}、J₁ と J₂ の零点も互いちがい", all(abs((((q + 1e-5) ** -2 * special.jv(2, q + 1e-5)) - ((q - 1e-5) ** -2 * special.jv(2, q - 1e-5))) / 2e-5 + q**-2 * special.jv(3, q)) < 1e-8 for q in (1.7, 6.0)) and all(a < b < c for a, b, c in zip(special.jn_zeros(1, 20), special.jn_zeros(2, 20), special.jn_zeros(1, 21)[1:])))

# ── 基本4　方程式から形を読む ───────────────────────────
psi2 = (4 * x**2 - 2) * sp.exp(-(x**2) / 2)
d2 = sp.diff(psi2, x, 2)
check("基本4 ψ₂'' = (x² − 5)ψ₂", eq(d2, (x**2 - 5) * psi2))
for n in range(0, 7):
    ps = sp.hermite(n, x) * sp.exp(-(x**2) / 2)
    check(f"基本4 ψ_{n}'' = (x² − {2 * n + 1})ψ_{n}", eq(sp.diff(ps, x, 2), (x**2 - 2 * n - 1) * ps))
f2, f2pp = sp.lambdify(x, psi2), sp.lambdify(x, d2)
grid = np.linspace(-4, 4, 4001)
check("基本4(1) x²<5 では ψ と ψ'' が反対の符号、x²>5 では同じ符号", all((f2(q) * f2pp(q) < 0) == (q * q < 5) for q in grid if abs(f2(q)) > 1e-9 and abs(q * q - 5) > 1e-6))
sg = [round(float(optimize.brentq(f2pp, a, b)), 6) for a, b in zip(grid[:-1], grid[1:]) if f2pp(a) * f2pp(b) < 0]
check("基本4(2) ψ₂'' の符号が変わるのは ±√5、±1/√2 の4点", len(sg) == 4 and np.allclose(sg, [-math.sqrt(5), -1 / math.sqrt(2), 1 / math.sqrt(2), math.sqrt(5)], atol=1e-6))
check("基本4(2) ψ₂' = 2x(5 − 2x²)e^{−x²/2}", eq(sp.diff(psi2, x), 2 * x * (5 - 2 * x**2) * sp.exp(-(x**2) / 2)))
check("基本4(2) およその値 0.71、2.24、1.58、与える e^{−5/4} = 0.2865、8×0.2865 ≈ 2.29", shown(1 / sp.sqrt(2), "0.71") and shown(sp.sqrt(5), "2.24") and shown(sp.sqrt(sp.Rational(5, 2)), "1.58") and shown(sp.exp(-sp.Rational(5, 4)), "0.2865") and shown(8 * sp.Rational(2865, 10000), "2.29") and shown(8 * sp.exp(-sp.Rational(5, 4)), "2.29"))
check("基本4(2) ψ₂(0) = −2（極小）、ψ₂(±√(5/2)) = 8e^{−5/4}（極大）", psi2.subs(x, 0) == -2 and d2.subs(x, 0) == 10 and eq(psi2.subs(x, sp.sqrt(sp.Rational(5, 2))), 8 * sp.exp(-sp.Rational(5, 4))) and d2.subs(x, sp.sqrt(sp.Rational(5, 2))) < 0)
u, ep = sp.Function("u"), sp.symbols("epsilon")
check("基本4(3) (ψψ')' = ψ'² + (x² − ε)ψ²", eq(sp.diff(u(x) * sp.diff(u(x), x), x).subs(sp.diff(u(x), x, 2), (x**2 - ep) * u(x)), sp.diff(u(x), x) ** 2 + (x**2 - ep) * u(x) ** 2))
for n in range(0, 9):
    ps = sp.hermite(n, x) * sp.exp(-(x**2) / 2)
    g = sp.lambdify(x, sp.simplify(ps * sp.diff(ps, x) * sp.exp(x**2)))
    root = math.sqrt(2 * n + 1)
    hz = np.polynomial.hermite.hermroots([0] * n + [1]) if n else np.array([0.0])
    check(f"基本4(3) n={n}：x ≧ √(2n+1) で ψψ' < 0、H_n の零点は {max(abs(hz)):.2f} < {root:.2f}", all(g(q) < 0 for q in np.linspace(root, root + 6, 400)) and all(g(-q) > 0 for q in np.linspace(root, root + 6, 400)) and max(abs(hz)) < root)
check("基本4 確かめ H₃ の零点 ±√(3/2) ≈ ±1.22、√7 ≈ 2.65", sorted(sp.solve(sp.hermite(3, x), x)) == [-sp.sqrt(6) / 2, 0, sp.sqrt(6) / 2] and shown(sp.sqrt(sp.Rational(3, 2)), "1.22") and shown(sp.sqrt(7), "2.65"))
check("基本4 誤り ψψ' = (ψ²)'/2", eq(psi2 * sp.diff(psi2, x), sp.diff(psi2**2, x) / 2))

# ── 基本5　グリーン関数は、逆行列だった ─────────────────────
a, T, FF = sp.symbols("a T F", positive=True)
us = sp.symbols("u1 u2 u3")
fs = sp.symbols("F1 F2 F3")
uu = (0, *us, 0)
bal = [fs[i - 1] + T * (uu[i + 1] - uu[i]) / a - T * (uu[i] - uu[i - 1]) / a for i in (1, 2, 3)]
K = T / a * sp.Matrix([[2, -1, 0], [-1, 2, -1], [0, -1, 2]])
check("基本5(1) 玉ごとのつり合い ⇔ Ku = F", all(eq(b, fs[i] - (K * sp.Matrix(us))[i]) for i, b in enumerate(bal)))
cols = []
for j in range(3):
    s = sp.solve([b.subs({fs[i]: int(i == j) for i in range(3)}) for b in bal], us)
    cols.append([sp.simplify(s[q] * 4 * T / a) for q in us])
check("基本5(2) 1つずつ押したときのずれ a/(4T) × (3,2,1)、(2,4,2)、(1,2,3)", cols == [[3, 2, 1], [2, 4, 2], [1, 2, 3]])
Kinv = a / (4 * T) * sp.Matrix([[3, 2, 1], [2, 4, 2], [1, 2, 3]])
check("基本5(2) K × 逆行列 = 単位行列", sp.simplify(K * Kinv) == sp.eye(3))
G5 = lambda p, q: (p * (4 * a - q) if (p - q) / a <= 0 else q * (4 * a - p)) / (T * 4 * a)  # noqa: E731
check("基本5(3) G(ia, ja) = 逆行列の成分（9個）", all(eq(G5((i + 1) * a, (j + 1) * a), Kinv[i, j]) for i in range(3) for j in range(3)))
check("基本5(3) G(x, a) = (4a − x)/(4T)", eq(a * (4 * a - xs) / (4 * a * T), (4 * a - xs) / (4 * T)))
# 玉のない弦を細かく分けて（400等分）1点を押しても、a, 2a, 3a での値は同じ
M = 400
A = (np.diag(2 * np.ones(M - 1)) - np.diag(np.ones(M - 2), 1) - np.diag(np.ones(M - 2), -1)) * M / 4   # a = T = 1、L = 4
rhs = np.zeros(M - 1); rhs[M // 4 - 1] = 1
sol = np.linalg.solve(A, rhs)
check("基本5(3) 細かく分けた弦の x' = a の応答も (3,2,1)/4", np.allclose(sol[[M // 4 - 1, M // 2 - 1, 3 * M // 4 - 1]], [0.75, 0.5, 0.25], atol=1e-10))
check("基本5 図2 玉1・玉2 を押した形で、押していない玉の両側の傾きは等しい", (0.5 - 0.75, 0.25 - 0.5, 0 - 0.25) == (-0.25, -0.25, -0.25) and (0.5 - 0, 1 - 0.5) == (0.5, 0.5))
un = Kinv * sp.Matrix([FF, FF, FF])
check("基本5 確かめ 同じ力 F：ずれ (3/2, 2, 3/2)Fa/T、(1) の左辺は F", [sp.simplify(q * T / (FF * a)) for q in un] == [sp.Rational(3, 2), 2, sp.Rational(3, 2)] and 2 * sp.Rational(3, 2) - 2 == 1 and -sp.Rational(3, 2) + 4 - sp.Rational(3, 2) == 1)
Kb = sp.Matrix([[1, -1, 0], [-1, 2, -1], [0, -1, 1]])
check("基本5 誤り 端の糸を忘れると、行の和が0で逆行列がなく、(1,1,1) のずれに力が要らない", list(Kb[0, :] + Kb[1, :] + Kb[2, :]) == [0, 0, 0] and Kb.det() == 0 and list(Kb * sp.Matrix([1, 1, 1])) == [0, 0, 0])
fu = sp.sin(xs)
check("基本5 もう一歩 (−u(x−a) + 2u(x) − u(x+a))/a² → −u''", eq(sp.limit((-fu.subs(xs, xs - a) + 2 * fu - fu.subs(xs, xs + a)) / a**2, a, 0), -sp.diff(fu, xs, 2)))

# ── 基本6　像の正体は、面に並んだ電荷（q = 1、4πε₀ = 1） ─────────
sig = lambda s, d: -d / (2 * pi * (s * s + d * d) ** 1.5)  # noqa: E731
for d6, z6 in ((1.3, 0.7), (0.5, 2.0), (1.0, 1.0)):
    check(f"基本6(2) 与えた積分 = 1/(d(d+z))（d={d6}, z={z6}）", close(quad(lambda s: s / ((s * s + d6**2) ** 1.5 * math.sqrt(s * s + z6**2)), 0, np.inf), 1 / (d6 * (d6 + z6)), 1e-8))
    check(f"基本6(2) 軸の上の φ_σ = −1/(d+z)（d={d6}, z={z6}）", close(quad(lambda s: sig(s, d6) * 2 * pi * s / math.sqrt(s * s + z6**2), 0, np.inf), -1 / (d6 + z6), 1e-8))


def phis(xq, zq, d=1.0):
    """軸から外れた点の φ_σ（面の上の2重積分）。s = tan(t) で遠くまで積分する"""
    def ring(t):
        s = math.tan(t)
        A_, B_ = s * s + xq * xq + zq * zq, 2 * s * xq
        return sig(s, d) * s * 4 * special.ellipk(2 * B_ / (A_ + B_)) / math.sqrt(A_ + B_) / math.cos(t) ** 2
    return quad(ring, 0, pi / 2 - 1e-9, points=[math.atan(xq)])


for xq, zq in ((0.8, 0.6), (1.7, 0.3), (0.4, 2.5)):
    up, dn = phis(xq, zq), phis(xq, -zq)
    Rm, Rp = math.hypot(xq, zq + 1), math.hypot(xq, -zq - 1)
    check(f"基本6(1) 上 (x={xq}, z={zq}) で −1/R₋、下 (z={-zq}) で −1/R₊、上下で同じ", close(up, -1 / Rm, 1e-6) and close(dn, -1 / Rp, 1e-6) and close(up, dn, 1e-9))
    check(f"基本6(1) 導体の中 (x={xq}, z={-zq}) で q の分と合わせて0", abs(dn + 1 / Rp) < 1e-6)
check("基本6 確かめ σ の合計 = −q、∫ s ds/(s²+d²)^{3/2} = 1/d", close(quad(lambda s: sig(s, 1.4) * 2 * pi * s, 0, np.inf), -1, 1e-8) and close(quad(lambda s: s / (s * s + 1.96) ** 1.5, 0, np.inf), 1 / 1.4, 1e-8))
s6, d6s, z6s, q6, e0 = sp.symbols("s d z q epsilon0", positive=True)
Ez_up = -sp.diff(-q6 / (4 * sp.pi * e0 * sp.sqrt(s6**2 + (z6s + d6s) ** 2)), z6s).subs(z6s, 0)
zz = sp.symbols("zz", real=True)
Ez_dn = -sp.diff(-q6 / (4 * sp.pi * e0 * sp.sqrt(s6**2 + (zz - d6s) ** 2)), zz).subs(zz, 0)
sg6 = -q6 * d6s / (2 * sp.pi * (s6**2 + d6s**2) ** sp.Rational(3, 2))
check("基本6 確かめ 面のすぐ上下の E_z = ∓qd/(4πε₀(s²+d²)^{3/2})、飛び = σ/ε₀", eq(Ez_up, -q6 * d6s / (4 * sp.pi * e0 * (s6**2 + d6s**2) ** sp.Rational(3, 2))) and eq(Ez_dn, -Ez_up) and eq(Ez_up - Ez_dn, sg6 / e0))
check("基本6 確かめ 遠い点（z = 1000d）で φ_σ ≈ −1/z", abs(-1 / 1001 * 1000 + 1) < 2e-3)
check("基本6 誤り 中の点 (0,0,−d/2) で 2/3 − 2 = −4/3 倍", sp.Rational(1) / sp.Rational(3, 2) - 1 / sp.Rational(1, 2) == sp.Rational(-4, 3))
check("基本6 誤り (0,0,−d) での q の電場 = q/(16πε₀d²)", sp.simplify(q6 / (4 * sp.pi * e0 * (2 * d6s) ** 2) - q6 / (16 * sp.pi * e0 * d6s**2)) == 0)
# 図2(b) の電気力線：q のまわりの角 al（真下から）と、面に着く点 s：√(s²+d²) = 2d/(1+cos al)
def trace(al, h=0.004, r0=0.02):
    f = lambda p: np.array([p[0], p[1] - 1]) / np.hypot(p[0], p[1] - 1) ** 3 - np.array([p[0], p[1] + 1]) / np.hypot(p[0], p[1] + 1) ** 3  # noqa: E731
    p = np.array([r0 * math.sin(al), 1 - r0 * math.cos(al)])
    while p[1] > 0:
        k = f(p); k = k / np.linalg.norm(k)
        k2 = f(p + h / 2 * k); p = p + h * k2 / np.linalg.norm(k2)
    return p[0]


check("基本6 図2(b) 力線の着く点（30°, 60°, 90°）が流束の式と合う", all(abs(trace(math.radians(g)) - math.sqrt((2 / (1 + math.cos(math.radians(g)))) ** 2 - 1)) < 0.02 for g in (30, 60, 90)))
check("基本6 図2(a) 面の点 (d tanθ, 0) と像 (0, −d) を結ぶ線の上に、描いた点 ((d+z)tanθ, z) がある", all(close(((1 + zt) * math.tan(t)) / (zt + 1), math.tan(t)) for zt in (0.4, 2.0) for t in (0.3, 1.0)))

# ── 基本7　雷鳴はなぜ長く鳴るのか ─────────────────────────
c7 = sp.Rational(34, 100)
check("基本7(1) √(2.4²+3.2²) = 4.0 km、7.1 s、11.8 s、4.7 s", sp.sqrt(sp.Rational(24, 10) ** 2 + sp.Rational(32, 10) ** 2) == 4 and shown(sp.Rational(24, 10) / c7, "7.1") and shown(4 / c7, "11.8") and shown(sp.Rational(16, 10) / c7, "4.7"))
# (2) デルタ関数を細いガウス関数に置きかえて、線の上で直接積分する（c = 1、s = 1、h = 4/3）
w = 0.003
gau = lambda q: math.exp(-q * q / (2 * w * w)) / (w * math.sqrt(2 * pi))  # noqa: E731
for zt in (0.4, 0.8, 1.2):
    tt = math.sqrt(1 + zt * zt)
    num = quad(lambda q: gau(tt - math.hypot(1, q)) / (4 * pi * math.hypot(1, q)), 0, 4 / 3, points=[zt])
    check(f"基本7(2) 線の上の直接の積分 = c/(4πz)（z = {zt}）", close(num, 1 / (4 * pi * zt), 2e-3))
check("基本7(2) 範囲の外（早すぎる・遅すぎる時刻）では0", abs(quad(lambda q: gau(0.9 - math.hypot(1, q)), 0, 4 / 3)) < 1e-12 and abs(quad(lambda q: gau(1.75 - math.hypot(1, q)), 0, 4 / 3)) < 1e-9)
R7, s7 = sp.symbols("R s", positive=True)
check("基本7(2) dz = (R/z)dR、δ(t − R/c) = cδ(R − ct)", eq(sp.diff(sp.sqrt(R7**2 - s7**2), R7), R7 / sp.sqrt(R7**2 - s7**2)))
check("基本7(3) 距離 2.0 km（2.04）、√(10²−6²) = 8、高さ 2.7 km（2.72）", shown(c7 * 6, "2.0") and sp.sqrt(100 - 36) == 8 and shown(c7 * 8, "2.7"))
check("基本7 確かめ √(2.0²+2.7²) ≈ 3.4、3.4/0.34 = 10", shown(math.hypot(2.0, 2.7), "3.4") and sp.Rational(34, 10) / c7 == 10)
h7 = sp.symbols("h", positive=True)
check("基本7 確かめ h → 0 で続く時間 → 0", sp.limit(sp.sqrt(s7**2 + h7**2) - s7, h7, 0) == 0)
hb = 0.34 * 4.0
check("基本7 誤り 高さ 1.4 km（1.36）なら、上の端まで 2.5 km、7.2 s、続くのは 1.2 s", shown(hb, "1.4") and shown(math.hypot(2.04, hb), "2.5") and shown(math.hypot(2.04, hb) / 0.34, "7.2") and shown(math.hypot(2.04, hb) / 0.34 - 6, "1.2"))
check("基本7 誤り ψ = 1/(4πt) なら、はじめと終わりの比は 11.8/7.1 ≈ 1.7", shown(sp.Rational(118, 71), "1.7") and shown(4 / sp.Rational(24, 10), "1.7"))
check("基本7 もう一歩 ∫ψdt = ∫dz/(4πR) = ln3/(4π)（s=2.4, h=3.2）", close(quad(lambda q: 1 / (4 * pi * math.hypot(2.4, q)), 0, 3.2), math.log(3) / (4 * pi), 1e-10))

# ── 基本8　ちょうど共鳴する力でゆする ───────────────────────
X8, A8, t8 = sp.symbols("x A t", real=True)
for Ut in (X8 * (sp.pi - X8), X8**2 * (sp.pi - X8), sp.sin(3 * X8) + X8 * sp.sin(X8)):
    check(f"基本8(1) 両端で0の U = {Ut} で ∫(U''+U)sin x dx = 0", sp.simplify(sp.integrate(sp.expand((sp.diff(Ut, X8, 2) + Ut) * sp.sin(X8)), (X8, 0, sp.pi))) == 0)
check("基本8(1) ∫sin x dx = 2", sp.integrate(sp.sin(X8), (X8, 0, sp.pi)) == 2)
U8 = -X8 * sp.sin(X8) / 2 + A8 * sp.sin(X8)
check("基本8(2) U''+U = −cos x、両端で0（A は何でも）", eq(sp.diff(U8, X8, 2) + U8, -sp.cos(X8)) and U8.subs(X8, 0) == 0 and U8.subs(X8, sp.pi) == 0)
check("基本8(2) (x sin x)'' = 2cos x − x sin x", eq(sp.diff(X8 * sp.sin(X8), X8, 2), 2 * sp.cos(X8) - X8 * sp.sin(X8)))
check("基本8(2) ∫cos x sin x dx = 0", sp.integrate(sp.cos(X8) * sp.sin(X8), (X8, 0, sp.pi)) == 0)
As = sp.solve(sp.simplify((U8.subs(X8, sp.pi - X8) + U8).subs(X8, 1)), A8)
Us = (sp.pi / 4 - X8 / 2) * sp.sin(X8)
check("基本8(2) 折り返すと符号が変わるのは A = π/4、U = (π/4 − x/2)sin x", As == [sp.pi / 4] and eq(U8.subs(A8, sp.pi / 4), Us) and eq(Us.subs(X8, sp.pi - X8), -Us) and Us.subs(X8, sp.pi / 2) == 0)
q8 = 2 / sp.pi * t8 * sp.sin(t8)
check("基本8(3) q̈ + q = (4/π)cos t、q(0) = q̇(0) = 0", eq(sp.diff(q8, t8, 2) + q8, 4 / sp.pi * sp.cos(t8)) and q8.subs(t8, 0) == 0 and sp.diff(q8, t8).subs(t8, 0) == 0)
f8 = sp.symbols("f0")
qf8 = f8 / 2 * t8 * sp.sin(t8)
check("基本8(3) 与える式：q̈ + q = f₀cos t の止まった状態からの解は (f₀/2)t sin t、f₀ = 4/π で (2/π)t sin t", eq(sp.diff(qf8, t8, 2) + qf8, f8 * sp.cos(t8)) and qf8.subs(t8, 0) == 0 and sp.diff(qf8, t8).subs(t8, 0) == 0 and eq(qf8.subs(f8, 4 / sp.pi), q8))
check("基本8 誤り f₀ = 1 とすると、1周期で π ≈ 3.1 ずつ増える", sp.Rational(1, 2) * 2 * sp.pi == sp.pi and shown(sp.pi, "3.1"))
check("基本8(3) 1周期で振れ幅は (2/π)·2π = 4 増える", 2 / sp.pi * 2 * sp.pi == 4)


def string(Ffun, tend, M=200):
    """止まった弦を cos t の力でゆする運動を、時間の刻みで追う（蛙とび）。"""
    xg = np.linspace(0, pi, M + 1)
    dx = xg[1]; dt = 0.5 * dx
    n = int(round(tend / dt)); dt = tend / n
    f = Ffun(xg); f[0] = f[-1] = 0
    uo = np.zeros(M + 1); un_ = 0.5 * dt**2 * f
    for i in range(1, n):
        lap = np.zeros(M + 1); lap[1:-1] = (un_[2:] - 2 * un_[1:-1] + un_[:-2]) / dx**2
        uo, un_ = un_, 2 * un_ - uo + dt**2 * (lap + f * math.cos(i * dt))
        un_[0] = un_[-1] = 0
    return xg, un_, dx


for tend in (2.5 * pi, 6.5 * pi):
    xg, ug, dx = string(lambda q: np.ones_like(q), tend)
    q1 = 2 / pi * np.sum(ug * np.sin(xg)) * dx
    q3 = 2 / pi * np.sum(ug * np.sin(3 * xg)) * dx
    check(f"基本8(3) 弦の運動を刻みで追うと q(t) = (2/π)t sin t（t = {tend / pi}π、{q1:.3f}）", close(q1, 2 / pi * tend * math.sin(tend), 5e-3))
    check(f"基本8 もう一歩 sin 3x の成分 = (cos t − cos 3t)/(6π)（t = {tend / pi}π）", abs(q3 - (math.cos(tend) - math.cos(3 * tend)) / (6 * pi)) < 2e-3)
tt = 6.5 * pi + 0.4
xg, ug, dx = string(lambda q: np.cos(q), tt)
check("基本8 誤り 力 cos x では、sin x の成分は増えない（刻みで追う）", abs(2 / pi * np.sum(ug * np.sin(xg)) * dx) < 5e-3)
check("基本8 もう一歩 sin 3x の成分：q̈+9q = (4/3π)cos t を満たし、大きさ ≦ 1/(3π)", eq(sp.diff((sp.cos(t8) - sp.cos(3 * t8)) / (6 * sp.pi), t8, 2) + 9 * (sp.cos(t8) - sp.cos(3 * t8)) / (6 * sp.pi), 4 / (3 * sp.pi) * sp.cos(t8)) and sp.simplify(2 / sp.pi * sp.integrate(sp.sin(3 * X8), (X8, 0, sp.pi)) - 4 / (3 * sp.pi)) == 0 and max(abs(math.cos(q) - math.cos(3 * q)) for q in np.linspace(0, 2 * pi, 2001)) / (6 * pi) <= 1 / (3 * pi))
B8, C8 = sp.symbols("B C")
Ug = -1 + B8 * sp.cos(X8) + C8 * sp.sin(X8)
check("基本8 別の道 U = −1 + B cos x + C sin x：B = 1 なら U(π) = −2", eq(sp.diff(Ug, X8, 2) + Ug, -1) and sp.solve(Ug.subs(X8, 0), B8) == [1] and Ug.subs({B8: 1, X8: sp.pi}) == -2)

print(f"── 基本：{N} 項目、" + ("すべて OK" if ok_all else "NG あり"))
sys.exit(0 if ok_all else 1)
