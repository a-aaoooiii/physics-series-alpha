#!/usr/bin/env python3
"""読み物第15巻「ベクトル解析Ⅰ」の検算。本文の式と数値、たとえの中の数値、図の曲線のもとの式と
図に書いた数を、SymPy と数値で確かめる。図の式は readers/r15/figs.typ と同じものを書き写している
（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r15/checks/check_r15.py   （各行が OK なら合格）"""
import math
import pathlib
import re

import sympy as sp

x, y, z, t = sp.symbols("x y z t", real=True)
h, r, R, eps, k, D, kap = sp.symbols("h r R epsilon k D kappa", positive=True)
ok_all = True
HERE = pathlib.Path(__file__).resolve().parent.parent
TXT = {f.stem: f.read_text() for f in HERE.glob("*.typ")}


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(a - b)) == 0


def close(a, b, tol=1e-9):
    return abs(float(a) - float(b)) < tol


def div(A):
    return sp.simplify(sum(sp.diff(a, v) for a, v in zip(A, (x, y, z))))


def lap(f):
    return sp.simplify(sum(sp.diff(f, v, 2) for v in (x, y, z)))


def simpson(f, a, b, n=20000):
    s = (b - a) / n
    return s / 3 * sum((1 if i in (0, n) else 4 if i % 2 else 2) * f(a + i * s) for i in range(n + 1))


# ── 見取り図 ─────────────────────────────────────
seg = TXT["figs"].split("let tag(p, n)")[1].split("#let figmap =")[0]
tags = sorted({int(n) for n in re.findall(r"tag\(.*,\s*(\d)\)\n", seg)})
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])

# ── 第1章 ─────────────────────────────────────────
T11 = lambda i, j: 16 + 2 * i + j
check("図1.1 部屋の温度：左下 16、右上 24、まん中は 18〜22（本文の「20℃ くらい」）", T11(0, 0) == 16 and T11(3, 2) == 24 and sum(T11(i, 1) for i in range(4)) / 4 == 20)
v11 = lambda q: 1 - q * q / 1.35**2
check("図1.1 川の速さはまん中で最大、岸の近く（±1.16）でも正で短い", v11(0) == 1 and 0 < v11(1.16) < 0.3 and v11(0.58) < 1)
check("第1章　枠を正面に：2 m/s × 3 m² = 6 m³/s", 2 * 3 == 6)
check("第1章 60° 傾けると cos60° = 1/2 で 3 m³/s", sp.cos(sp.pi / 3) == sp.Rational(1, 2) and 6 * sp.cos(sp.pi / 3) == 3)
ys = [-0.7 + 0.2 * i for i in range(8)]
hits = [sum(abs(q) < 0.8 * math.cos(math.radians(d)) - 1e-12 for q in ys) for d in (0, 60, 90)]
check(f"図1.3 枠を通る矢印は {hits} 本（8・4・0。60° で半分、平行で0）", hits == [8, 4, 0])
check("図1.4 1辺 1 m、2 m/s：左 −2、右 +2、足して 0", -2 * 1 + 2 * 1 == 0)
th = sp.symbols("theta", real=True)
check("流束の符号：法線を逆にすると符号だけ変わる（cos(π − θ) = −cos θ）", eq(sp.cos(sp.pi - th), -sp.cos(th)))
phi = sp.symbols("phi", real=True)
c1 = sp.Matrix([R * sp.cos(phi), R * sp.sin(phi)])
check("図1.2 回る場 (−y, x)：円の接線と同じ向き（流線は円）", sp.simplify(sp.diff(c1, phi) - sp.Matrix([-c1[1], c1[0]])) == sp.zeros(2, 1))
check("図1.2 広がる場 (x, y)：半直線の上で、場はその向き", eq((t * 3) * 2 - (t * 2) * 3, 0))
g = [sp.diff(x**2 + y**2, v) for v in (x, y)]
check("第1章　勾配は等高線に垂直（f = x² + y² と円で確かめる）", eq(g[0] * (-y) + g[1] * x, 0))

# ── 第2章 ─────────────────────────────────────────
for L, val in ((sp.Rational(1, 10), "2.1"), (sp.Rational(1, 100), "2.01"), (sp.Rational(1, 1000), "2.001")):
    phi_net = ((1 + L) ** 2 - 1) * L**2
    check(f"第2章 1辺 {float(L)} m の箱：正味 ÷ 体積 = {val}", phi_net / L**3 == sp.Rational(val))
L = sp.Rational(1, 10)
check("図2.1 入る 0.0100、出る 0.0121、差 0.0021 m³/s、体積 0.001 m³", (L**2, (1 + L) ** 2 * L**2, ((1 + L) ** 2 - 1) * L**2, L**3) == tuple(sp.Rational(q) for q in ("0.01", "0.0121", "0.0021", "0.001")))
check("第2章　行き先は 2 = d(x²)/dx（x = 1）", sp.limit((((1 + h) ** 2 - 1) * h**2) / h**3, h, 0) == 2)
Fx, Fy, Fz = [sp.Function(n)(x, y, z) for n in ("Fx", "Fy", "Fz")]
G = (x**2 * y + z, sp.sin(y) * x, z**3 + x * y)
P0 = {x: sp.Rational(1, 2), y: sp.Rational(1, 3), z: sp.Rational(1, 5)}


def box_flux(A, p, s):
    a, b, c = (p[x], p[y], p[z])
    u, w = sp.symbols("u w")
    f = lambda e, X, Y, Z: e.subs({x: X, y: Y, z: Z}, simultaneous=True)
    I = lambda e: sp.integrate(sp.integrate(e, (u, -s / 2, s / 2)), (w, -s / 2, s / 2))
    return (I(f(A[0], a + s / 2, b + u, c + w) - f(A[0], a - s / 2, b + u, c + w)) + I(f(A[1], a + u, b + s / 2, c + w) - f(A[1], a + u, b - s / 2, c + w))
            + I(f(A[2], a + u, b + w, c + s / 2) - f(A[2], a + u, b + w, c - s / 2)))


q = [float(sp.N(box_flux(G, P0, s) / s**3, 30)) for s in (sp.Rational(1, 10), sp.Rational(1, 100))]
dv = float(div(G).subs(P0))
check("第2章　発散の2つの式：箱の正味 ÷ 体積 → ∂Ax/∂x + ∂Ay/∂y + ∂Az/∂z", abs(q[1] - dv) < 1e-4 and abs(q[1] - dv) < abs(q[0] - dv) / 50)
check("第2章・図2.2 発散：一様 0、広がる 2、回る 0", (div((sp.Integer(1), sp.Integer(0), sp.Integer(0))), div((x, y, sp.Integer(0))), div((-y, x, sp.Integer(0)))) == (0, 2, 0))


def inout(A, a=sp.Rational(1, 5), b=sp.Rational(4, 5)):
    f = [sp.integrate(A[0].subs(x, b), (y, a, b)), -sp.integrate(A[0].subs(x, a), (y, a, b)), sp.integrate(A[1].subs(y, b), (x, a, b)), -sp.integrate(A[1].subs(y, a), (x, a, b))]
    return -sum(q for q in f if q < 0), sum(q for q in f if q > 0)


bars = [inout(A) for A in ((sp.Integer(1), sp.Integer(0)), (x, y), (-y, x))]
check("図2.2 棒：(0.6, 0.6)、(0.24, 0.96)、(0.6, 0.6)", bars == [(sp.Rational(3, 5), sp.Rational(3, 5)), (sp.Rational(6, 25), sp.Rational(24, 25)), (sp.Rational(3, 5), sp.Rational(3, 5))])
check("図2.2 広がる場：(0.96 − 0.24) ÷ 0.36 = 2", (bars[1][1] - bars[1][0]) / sp.Rational(36, 100) == 2)
check("図2.3 境目 1、4、9：4 − 1 = 3、9 − 4 = 5、合わせて 9 − 1 = 8", (2**2 - 1, 3**2 - 2**2, 3**2 - 1) == (3, 5, 8) and 3 + 5 == 8)
check("第2章　ガウスの定理：∫ 2x dx（1〜3）× 1 m² = 8", sp.integrate(sp.diff(x**2, x), (x, 1, 3)) == 8)
GA = (x**2 * y, -x * y**2 + z, z * x)
lhs = sum(sp.integrate(sp.integrate(GA[i].subs(v, 1) - GA[i].subs(v, 0), (a, 0, 1)), (b, 0, 1)) for i, (v, a, b) in enumerate(((x, y, z), (y, x, z), (z, x, y))))
rhs = sp.integrate(div(GA), (x, 0, 1), (y, 0, 1), (z, 0, 1))
check("第2章　ガウスの定理：別の場でも、立方体の両辺が一致", eq(lhs, rhs))

# ── 第3章 ─────────────────────────────────────────
Re = 6371
deg = 2 * math.pi * Re / 360
check(f"第3章・図3.1 地球の1度は {deg:.1f} km ≈ 111 km、緯度 60° の横は {deg * 0.5:.1f} km ≈ 56 km", round(deg) == 111 and round(deg * math.cos(math.radians(60))) == 56)
check("第3章 sin θ：赤道 1、θ = 30°（緯度 60°）で 1/2", sp.sin(sp.pi / 2) == 1 and sp.sin(sp.pi / 6) == sp.Rational(1, 2))
rs = sp.Matrix([R * sp.sin(th) * sp.cos(phi), R * sp.sin(th) * sp.sin(phi), R * sp.cos(th)])
cr = sp.diff(rs, th).cross(sp.diff(rs, phi))
check("第3章　面要素 R² sin θ：2辺の外積の大きさの2乗が一致し、向きは外向き", sp.simplify(cr.dot(cr) - (R**2 * sp.sin(th)) ** 2) == 0 and sp.simplify(cr - R * sp.sin(th) * rs) == sp.zeros(3, 1))
check("第3章　面要素を全部足すと 4πR²", eq(sp.integrate(R**2 * sp.sin(th), (th, 0, sp.pi), (phi, 0, 2 * sp.pi)), 4 * sp.pi * R**2))
check("図3.2 面積 4 倍 × 場 1/4 = 1。束の面の辺は 2 倍", 4 * sp.Rational(1, 4) == 1 and (2 * 0.62) ** 2 / 0.62**2 == 4)
q11 = sp.Rational(11, 10)
check("第3章 1/r² の場：内 1×4π、外 (1/1.21)×4π×1.21 = 4π、差 0", eq(1 / q11**2 * 4 * sp.pi * q11**2, 4 * sp.pi) and q11**2 == sp.Rational(121, 100))
net = q11 * 4 * sp.pi * q11**2 - 4 * sp.pi
vol = 4 * sp.pi / 3 * (q11**3 - 1)
check("第3章 f = r：外 1.331×4π、差 0.331×4π、殻の体積 (4π/3)(1.331 − 1)、割ると 3", q11**3 == sp.Rational("1.331") and eq(net, sp.Rational("0.331") * 4 * sp.pi) and sp.simplify(net / vol) == 3 and div((x, y, z)) == 3)
rr = sp.sqrt(x**2 + y**2 + z**2)
pt = {x: sp.Rational(2, 3), y: sp.Rational(-1, 2), z: sp.Rational(5, 4)}
for name, f in (("1/r²", r**-2), ("1（大きさ一定）", sp.Integer(1) + 0 * r), ("1/r", 1 / r), ("1/r³", r**-3), ("r", r)):
    cart = div(tuple(sp.sympify(f).subs(r, rr) * v / rr for v in (x, y, z)))
    shell = sp.simplify(sp.diff(r**2 * f, r) / r**2)
    check(f"第3章　殻の式と箱の式が一致：f = {name}（発散 {shell}）", abs(float(sp.N(cart.subs(pt) if hasattr(cart, 'subs') else cart)) - float(sp.N(sp.sympify(shell).subs(r, rr.subs(pt))))) < 1e-10)
check("第3章　大きさ一定なら発散 2/r > 0、1/r（ゆっくり）は正、1/r³（速い）は負", eq(sp.diff(r**2, r) / r**2, 2 / r) and sp.simplify(sp.diff(r, r) / r**2).is_positive and sp.simplify(sp.diff(1 / r, r) / r**2).is_negative)
check("第3章　中心を向く場では、湧き出しと吸い込みが逆：−1/r は負、−1/r³ は正", sp.simplify(sp.diff(-r, r) / r**2).is_negative and sp.simplify(sp.diff(-1 / r, r) / r**2).is_positive)

ss = sp.sqrt(x**2 + y**2)
check("第3章　軸対称な場：距離に反比例（ŝ/s）なら軸の外で発散 0。円筒の側面の面積 2πsh は s に比例", div((x / ss**2, y / ss**2, sp.Integer(0))) == 0 and div((x / ss**3, y / ss**3, sp.Integer(0))) != 0)

# ── 第4章 ─────────────────────────────────────────
check("第4章 (1/R²) × 4πR² = 4π ≈ 12.6", eq(1 / R**2 * 4 * sp.pi * R**2, 4 * sp.pi) and round(4 * math.pi, 1) == 12.6)


def cube_flux(cx, cy, cz, s, n=120):
    """中心 (cx, cy, cz)、半分の辺 s の立方体から出ていく r̂/r² の流束（中点則）"""
    tot = 0.0
    c0 = (cx, cy, cz)
    w = 2 * s / n
    for ax in range(3):
        for sg in (1, -1):
            for i in range(n):
                for j in range(n):
                    p = [0, 0, 0]
                    p[ax] = c0[ax] + sg * s
                    p[(ax + 1) % 3] = c0[(ax + 1) % 3] - s + (i + 0.5) * w
                    p[(ax + 2) % 3] = c0[(ax + 2) % 3] - s + (j + 0.5) * w
                    d = p[0] ** 2 + p[1] ** 2 + p[2] ** 2
                    tot += sg * p[ax] / d**1.5 * w * w
    return tot


check("第4章　球でない面：原点を（中心からずれて）囲む立方体でも 4π", abs(cube_flux(0.3, -0.2, 0.1, 1.0) - 4 * math.pi) < 2e-3)
check("第4章　原点を囲まない立方体では 0", abs(cube_flux(2.0, 0.3, 0.1, 1.0)) < 2e-3)
check("第4章　点電荷 Q：kQ × 4π = 4πkQ（電気力線の本数）", eq(sp.Symbol("k_e") * sp.Symbol("Q") * 4 * sp.pi, 4 * sp.pi * sp.Symbol("k_e") * sp.Symbol("Q")))
f_eps = r / (r**2 + eps**2) ** sp.Rational(3, 2)
w42 = 3 * eps**2 * r**2 / (r**2 + eps**2) ** sp.Rational(5, 2)
check("図4.3 殻ごとの湧き出し d(r² f)/dr = 3ε²r²/(r² + ε²)^(5/2)", eq(sp.diff(r**2 * f_eps, r), w42))
check("第4章 ε = 0 なら r/r³ の大きさは 1/r²", eq(f_eps.subs(eps, 0), 1 / r**2))
check("第4章　丸めた場は r̂/r² に近づき（ε → 0）、原点で 0", eq(sp.limit(f_eps, eps, 0), 1 / r**2) and sp.limit(f_eps, r, 0) == 0)
check("第4章・図4.3 曲線の下の面積は、ε によらず 1（合計 4π）", sp.limit(sp.simplify(r**2 * f_eps), r, sp.oo) == 1 and all(abs(simpson(lambda q: 3 * e * e * q * q / (q * q + e * e) ** 2.5, 0, 60) - 1) < 1e-3 for e in (1, 0.5, 0.25)))
frac = [1 / (1 + e * e) ** 1.5 for e in (1, 0.1, 0.01)]
check(f"第4章　半径1の球の中の割合 {[round(100 * q, 2) for q in frac]} % ＝ 約35、98.5、99.99 %（99.985 を四捨五入）", round(100 * frac[0]) == 35 and round(100 * frac[1], 1) == 98.5 and abs(100 * frac[2] - 99.985) < 1e-3)
peaks = [max(range(1, 4000), key=lambda i, e=e: 3 * e * e * (i / 1000) ** 2 / ((i / 1000) ** 2 + e * e) ** 2.5) / 1000 for e in (1, 0.5, 0.25)]
pk = [3 * e * e * q * q / (q * q + e * e) ** 2.5 for e, q in zip((1, 0.5, 0.25), peaks)]
check("図4.3 殻ごとの量は原点で 0、頂上は r = √(2/3) ε（原点から少し離れる）。発散そのものは原点でいちばん高い", w42.subs(r, 0) == 0 and sp.simplify(sp.diff(w42, r).subs(r, sp.sqrt(sp.Rational(2, 3)) * eps)) == 0 and sp.simplify(sp.diff(w42 / r**2, r)).is_negative)
check("図4.3 r = 3 より右にも面積が残る（ε = 1 で約15%）", round(100 * (1 - 27 / 10**1.5)) == 15)
check(f"図4.3 山は細く高く、原点に寄る（位置 {peaks}、高さ {[round(q, 2) for q in pk]}）", peaks[0] > peaks[1] > peaks[2] and pk[0] < pk[1] < pk[2] < 2.75 / 0.95)

# ── 第5章 ─────────────────────────────────────────
for a, me, l, rgt in ((1, 1, 0, 4), (2, 4, 1, 9)):
    check(f"第5章 x² の x = {a}：自分 {me}、両どなり {l} と {rgt}、平均との差 1", (a**2, (a - 1) ** 2, (a + 1) ** 2) == (me, l, rgt) and (l + rgt) / 2 - me == 1)
check("図5.1(b) 5 − x² の x = 1：自分 4、両どなり 5 と 1、平均 3", (5 - 1, 5 - 0, 5 - 4) == (4, 5, 1) and (5 + 1) / 2 == 3)
fs = sp.sin(x) + x**3
check("第5章　平均 − 自分 ≈ (h²/2) f''（h → 0 の比）", eq(sp.limit(((fs.subs(x, x + h) + fs.subs(x, x - h)) / 2 - fs) / h**2, h, 0), sp.diff(fs, x, 2) / 2))
check("第5章 x² なら h によらずぴったり h²", eq(((x + h) ** 2 + (x - h) ** 2) / 2 - x**2, h**2))


def six(f, s):
    return sum(f.subs(v, v + e * s) for v in (x, y, z) for e in (1, -1)) / 6


f3 = sp.sin(x) * sp.cos(2 * y) + x * z**2
check("第5章 6つのとなりの平均 − f ≈ (h²/6)∇²f（h → 0 の比）", eq(sp.limit(sp.expand(six(f3, h) - f3) / h**2, h, 0), lap(f3) / 6))
s2 = x**2 + y**2 + z**2
at0 = {x: 0, y: 0, z: 0}
check("第5章 x² + y² + z²：原点 0、6つのとなりはどれも 1、∇²f = 6、差 1 = 6/6", s2.subs(at0) == 0 and six(s2, 1).subs(at0) == 1 and lap(s2) == 6)
sd = x**2 - y**2
p21 = {x: 2, y: 1, z: 0}
nb = [sd.subs(v, v + e).subs(p21) for v in (x, y, z) for e in (1, -1)]
check(f"第5章・図5.3 鞍の (2, 1)：自分 3、となり {nb}（8, 0, 0, 4, 3, 3）、合計 18、平均 3", sd.subs(p21) == 3 and nb == [8, 0, 0, 4, 3, 3] and sum(nb) == 18)
check("第5章　鞍：2階微分 2 と −2、ラプラシアン 0", (sp.diff(sd, x, 2), sp.diff(sd, y, 2), lap(sd)) == (2, -2, 0))
f4 = x**4 - 6 * x**2 * y**2 + y**4
check("第5章　差がぴったり0でない調和関数の例：差は h⁴ の大きさ（h² より速く0へ）", lap(f4) == 0 and eq((six(f4, h) - f4).subs(at0), 2 * h**4 / 3))
check("第5章 ∇²f = div(∇f)", eq(div(tuple(sp.diff(f3, v) for v in (x, y, z))), lap(f3)))
gi = [sp.diff(1 / rr, v) for v in (x, y, z)]
check("第5章 1/r の勾配は −r̂/r²、原点の外でラプラシアン 0", all(eq(a, -v / rr**3) for a, v in zip(gi, (x, y, z))) and lap(1 / rr) == 0)
check("第5章　くぼみの底 x² + y² + z² では、勾配の発散が正", div(tuple(sp.diff(s2, v) for v in (x, y, z))) == 6)

# ── 第6章 ─────────────────────────────────────────
check("第6章 5 J 入って 3 J 出れば、毎秒 2 J 増える", 5 - 3 == 2)
rho = sp.exp(-(x - 3 * t) ** 2)
check("第6章　連続の式：速さ 3 で運ばれる密度（j = ρv）で成り立つ", eq(sp.diff(rho, t) + sp.diff(3 * rho, x), 0))
C = sp.Symbol("C", positive=True)
Tf = sp.Function("T")(x, y, z, t)
j = [-kap * sp.diff(Tf, v) for v in (x, y, z)]
check("第6章　フーリエの法則と連続の式から ∂T/∂t = (κ/C)∇²T", eq(-sum(sp.diff(a, v) for a, v in zip(j, (x, y, z))) / C, kap / C * sum(sp.diff(Tf, v, 2) for v in (x, y, z))))


def nxt(a):
    g = lambda i: a[i] if 0 <= i < len(a) else 0
    return [sp.Rational(a[i]) + (sp.Rational(g(i - 1) + g(i + 1)) / 2 - a[i]) / 2 for i in range(len(a))]


a0 = [0, 0, 0, 8, 0, 0, 0]
a1 = nxt(a0)
a2 = nxt(a1)
check("図6.1 1回め 0,0,2,4,2,0,0、2回め 0,0.5,2,3,2,0.5,0、合計 8 のまま", a1 == [0, 0, 2, 4, 2, 0, 0] and a2 == [0, sp.Rational(1, 2), 2, 3, 2, sp.Rational(1, 2), 0] and sum(a0) == sum(a1) == sum(a2) == 8)
long = [0] * 20 + [8] + [0] * 20
sums = []
for _ in range(12):
    long = nxt(long)
    sums.append(sum(long))
check("第6章　長い列なら、何回くり返しても（12回まで）合計は 8 のまま", all(q == 8 for q in sums))
check("第6章　この決まりは拡散方程式の刻み：差の半分 = (h²/4) f'' → DΔt/h² = 1/4", sp.Rational(1, 2) * sp.Rational(1, 2) == sp.Rational(1, 4))
check("第6章　同じ高さなら、波長 1/3 で曲がり方（2階微分）は 9 倍", sp.diff(sp.sin(3 * k * x), x, 2) == -9 * k**2 * sp.sin(3 * k * x))
check("第6章　同じ高さなら、波長 1/3 で傾きは 3 倍", sp.diff(sp.sin(3 * k * x), x).subs(x, 0) == 3 * sp.diff(sp.sin(k * x), x).subs(x, 0))
wave = lambda n: sp.exp(-D * (n * k) ** 2 * t) * sp.sin(n * k * x)
check("図6.2 sin kx は e^(−Dk²t)、sin 3kx は e^(−9Dk²t) で消える（拡散方程式の解）", all(eq(sp.diff(wave(n), t), D * sp.diff(wave(n), x, 2)) for n in (1, 3)))
amps = [[round(100 * math.exp(-m * m * q)) for q in (0, 0.1, 0.2)] for m in (3, 1)]
check(f"図6.2 残る高さ {amps} %（細かい波 100, 41, 17、大きな波 100, 90, 82）", amps == [[100, 41, 17], [100, 90, 82]])
Dw = 1.4e-7
tm = [L_**2 / Dw for L_ in (0.01, 0.02, 0.1)]
check(f"第6章　水：1 cm で {tm[0]:.0f} s（約 700 s、10分あまり）、2 cm で {tm[1] / 60:.0f} 分（50分近く）、10 cm で {tm[2] / 3600:.0f} 時間（20時間ほど）", 690 < tm[0] < 730 and tm[0] / 60 > 10 and 45 < tm[1] / 60 < 50 and 19 < tm[2] / 3600 < 21)
check("第6章　まっすぐな坂 T = a + bx は変わらない温度（∇²T = 0）", lap(3 + 5 * x) == 0)

check("図4.1 半径が2倍でも流束は同じ", all(4 * r0**2 * (1/r0**2) == 4 for r0 in (1,2)))
neighbors = [(i,j,k) for i in (-1,0,1) for j in (-1,0,1) for k in (-1,0,1) if i*i+j*j+k*k == 1]
values = [i*i+j*j+k*k for i,j,k in neighbors]
check("図5.2 中心から距離1の6点の平均と原点の値の差", len(values) == 6 and sum(values)/6 - 0 == 1)
if not ok_all:
    raise SystemExit(1)

print("すべて OK" if ok_all else "NG があります")
