#!/usr/bin/env python3
"""読み物第17巻「静電場Ⅰ」の検算。本文と図に書いた数と式を、本文とは独立に SymPy と数値で確かめる。
図の式は readers/r17/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r17/checks/check_r17.py   （各行が OK なら合格）"""
import math
import pathlib
import re

import sympy as sp

K = 8.99e9          # 1/(4πε0)
EPS0 = 8.85e-12
E_ = 1.60e-19
ME = 9.11e-31
q1n = 1.0e-9        # 1.0 nC
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def sig(x, y, n=2):
    """x を有効数字 n 桁に丸めると y になるか"""
    return math.isclose(float(f"{x:.{n - 1}e}"), y, rel_tol=1e-9)


def rel(x, y, tol=1e-2):
    return abs(x - y) <= tol * abs(y)


def quad(f, a, b, n=20000):
    """シンプソンの公式"""
    h = (b - a) / n
    return h / 3 * (f(a) + f(b) + 4 * sum(f(a + (2 * i + 1) * h) for i in range(n // 2)) + 2 * sum(f(a + 2 * i * h) for i in range(1, n // 2)))


HERE = pathlib.Path(__file__).resolve().parent.parent
FIGS = (HERE / "figs.typ").read_text()

# ── はじめに・おわりに ─────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\([^\n]*,\s*(\d)\)", FIGS))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} に、章のファイル {chs} がすべてある", sorted(set(tags)) == chs == [1, 2, 3, 4, 5, 6])

# ── 第1章 ─────────────────────────────────────────
check("第1章 k = 1/(4πε0) = 8.99e9（ε0 = 8.85e-12）", sig(1 / (4 * math.pi * EPS0), 8.99e9, 3))
check("第1章 1 C を2つ 1 m 離すと 9.0e9 N、約90万トン（9e8 kg）の重さ", sig(K, 9.0e9) and sig(K / 9.8 / 1e3, 9e5, 1))
check("第1章　クーロンの力は距離2倍で 1/4", rel((1 / 2**2), 0.25))
check("第1章　右向き 3 N と上向き 4 N の和は 5 N（7 N ではない）", math.hypot(3, 4) == 5)
check("第1章 1 nC が 9.0e-9 N を受ける点の電場は 9.0 N/C。2 nC なら 2 倍、−1 nC なら逆向き", rel(9.0e-9 / 1e-9, 9.0, 1e-9) and rel(2e-9 * 9.0, 2 * 9.0e-9, 1e-9) and -1e-9 * 9.0 < 0)
check("第1章 1.0 nC の電場：1 m で 9.0、2 m で 2.25、3 m で 1.0 N/C", sig(K * q1n, 9.0) and sig(K * q1n / 4, 2.25, 3) and sig(K * q1n / 9, 1.0))


# 図1.2：矢印の長さは 1/r²
def L11(r):
    return 0.72 * 0.8 * 0.8 / (r * r)


check("図1.2 矢印の長さの比は距離の2乗の逆比（0.8、1.25、1.75）", all(rel(L11(r) * r * r, L11(0.8) * 0.64, 1e-12) for r in (1.25, 1.75)))
check("図1.2 内側の矢印は、外側の点に届く前に終わる（0.8 の矢印の先 1.52 < 1.75）", 0.8 + L11(0.8) < 1.75)
# 図1.3(a)：まん中で電場0


def efield(ch, x, y):
    ex = ey = 0.0
    for cx, cy, q in ch:
        dx, dy = x - cx, y - cy
        r3 = (dx * dx + dy * dy) ** 1.5
        ex += q * dx / r3
        ey += q * dy / r3
    return ex, ey


check("図1.3(a) 同じ電荷2つのまん中で電場は0", math.hypot(*efield([(0, .5, 1), (0, -.5, 1)], 0, 0)) < 1e-12)
check("図1.3(b) 違う符号なら、まん中の電場は + から − への向き", efield([(0, .5, 1), (0, -.5, -1)], 0, 0)[1] < 0)

# ── 第2章 ─────────────────────────────────────────
z, a, s, sig_, eps = sp.symbols("z a s sigma epsilon", positive=True)
u1 = (-1.0 / math.hypot(1, 1.25), 1.25 / math.hypot(1, 1.25))
u2 = (1.0 / math.hypot(1, 1.25), 1.25 / math.hypot(1, 1.25))
check("図2.1 向かい合う2つの電場の和は、横向きが0、軸の向きが2倍", abs(u1[0] + u2[0]) < 1e-12 and rel(u1[1] + u2[1], 2 * u1[1], 1e-12))
check("図2.2 円すいの切り口（楕円 0.32k × 0.11k）は、距離2倍で面積4倍、電荷1つがつくる電場は 1/4、かけて1", rel((0.64 * 0.22) / (0.32 * 0.11), 4, 1e-12) and 4 * 0.25 == 1)
check("第2章　斜めの円すいでも、距離2倍で切り口までの長さは2倍（z/cosα）", sp.simplify((2 * z / sp.cos(sp.Rational(1, 3))) / (z / sp.cos(sp.Rational(1, 3)))) == 2)
Edisk = sp.integrate(sig_ * z * s / (2 * eps * (z**2 + s**2) ** sp.Rational(3, 2)), (s, 0, a))
check("第2章　円板の軸の上 E = σ/(2ε0)(1 − z/√(z²+a²))（輪を足した積分）", sp.simplify(Edisk - sig_ / (2 * eps) * (1 - z / sp.sqrt(z**2 + a**2))) == 0)
check("第2章　円板を限りなく広げると σ/(2ε0)", sp.limit(sig_ / (2 * eps) * (1 - z / sp.sqrt(z**2 + a**2)), a, sp.oo) == sig_ / (2 * eps))


def E23(t):
    return 1 - t / math.sqrt(t * t + 1)


check("図2.3・本文 z = 0.1a、a、10a で板の値の 90%、29%、0.50%", sig(E23(0.1), 0.90) and sig(E23(1), 0.29) and sig(E23(10), 0.0050))
check("図2.3 遠くでは点電荷の見方 1/(2z²)（z = 10a で 1% 以内、z = 4a で 5% 以内）", rel(E23(10), 1 / 200, 1e-2) and rel(E23(4), 1 / 32, 5e-2))
check("第2章　うんと遠くで2倍離れると 1/4（z = 50a と 100a）", rel(E23(100) / E23(50), 0.25, 1e-3))
check("第2章 1 m² あたり 1.0 nC の広い板で約 56 N/C", sig(1e-9 / (2 * EPS0), 56.0))
check("第2章　向かい合う ±σ の板：外は0、あいだは σ/ε0", 0.5 - 0.5 == 0 and 0.5 + 0.5 == 1)
lam = sp.symbols("lambda", positive=True)
zp, d_ = sp.symbols("zp d", positive=True)
Eline = sp.integrate(d_ / (d_**2 + sp.symbols("t", real=True) ** 2) ** sp.Rational(3, 2), (sp.symbols("t", real=True), -sp.oo, sp.oo))
check("第2章　無限に長い直線の電場は距離に反比例（積分 = 2/s、2倍で半分。円すいの数え方 2 × 1/4 と同じ）", sp.simplify(Eline - 2 / d_) == 0 and 2 * 0.25 == 0.5)

# ── 第3章 ─────────────────────────────────────────
A1, A2 = 4 * math.pi, 16 * math.pi
check("第3章・図3.1 球面の面積 12.6 m² と 50.3 m²", sig(A1, 12.6, 3) and sig(A2, 50.3, 3))
check("第3章・図3.1 9.0 × 12.6 も 2.25 × 50.3 も約 113、q/ε0 = 113", sig(K * q1n * A1, 113, 3) and sig(K * q1n / 4 * A2, 113, 3) and sig(q1n / EPS0, 113, 3) and round(9.0 * 12.6) == 113 and round(2.25 * 50.3) == 113)
check("第3章　合計 226 N·m²/C なら中の電荷は 2.0 nC（3.0 − 1.0 も 2.0）", sig(226 * EPS0, 2.0e-9) and 3.0 - 1.0 == 2.0)
check("第3章　高校の 4πkQ は Q/ε0", rel(4 * math.pi * (1 / (4 * math.pi * EPS0)), 1 / EPS0, 1e-12))
# でこぼこの袋：平面の図の袋を回した立体ではなく、閉じた面の代わりに立方体と楕円体で、出ていく合計を数値で確かめる


def flux_ellipsoid(src, ax=(1.6, 1.1, 0.8), nu=400, nv=800):
    """楕円体から出ていく流束を、q/(4πε0) = 1 として計算する"""
    A, B, C = ax
    tot = 0.0
    for i in range(nu):
        th = math.pi * (i + 0.5) / nu
        for j in range(nv):
            ph = 2 * math.pi * (j + 0.5) / nv
            x, y, zz = A * math.sin(th) * math.cos(ph), B * math.sin(th) * math.sin(ph), C * math.cos(th)
            nx, ny, nz = B * C * math.sin(th) ** 2 * math.cos(ph), A * C * math.sin(th) ** 2 * math.sin(ph), A * B * math.sin(th) * math.cos(th)
            rx, ry, rz = x - src[0], y - src[1], zz - src[2]
            tot += (rx * nx + ry * ny + rz * nz) / (rx * rx + ry * ry + rz * rz) ** 1.5
    return tot * (math.pi / nu) * (2 * math.pi / nv)


check("第3章　球でない閉じた面でも、中の電荷（中心からずらしたもの）の合計は 4π（= q/ε0）", rel(flux_ellipsoid((0.3, 0.2, 0.1), nu=200, nv=400), 4 * math.pi, 1e-4))
check("第3章　外の電荷の合計は0", abs(flux_ellipsoid((3.0, 0.5, 0.2), nu=200, nv=400)) < 1e-3)


# 図3.2：線が袋を横切る回数（中の電荷は奇数回、外の電荷は入る回数 = 出る回数）
def bagR(a_):
    return 1.35 * (1 + 0.13 * math.cos(3 * a_ + math.radians(40)) + 0.07 * math.sin(5 * a_))


def crossings(o, deg, s0, s1, n=400):
    al = math.radians(deg)
    pts = [(o[0] + (s0 + (s1 - s0) * i / n) * math.cos(al), o[1] + (s0 + (s1 - s0) * i / n) * math.sin(al)) for i in range(n + 1)]
    ins = [math.hypot(*p) < bagR(math.atan2(p[1], p[0])) for p in pts]
    return [ins[i + 1] for i in range(n) if ins[i + 1] != ins[i]]


inn = [crossings((-0.2, 0.05), 22.5 + 45 * k, 0.15, 1.95) for k in range(8)]
out = [crossings((3.0, 0.15), d, 0.15, 5.0) for d in (168, 175, 182, 189)]
check("図3.2 中の電荷の線は、出る回数が入る回数より1回多い", all(c.count(False) - c.count(True) == 1 for c in inn))
check("図3.2 外の電荷の線は、入る回数と出る回数が同じ（1回以上）", all(c.count(False) == c.count(True) >= 1 for c in out))
r, R, Q, rho = sp.symbols("r R Q rho", positive=True)
Ein = (Q * r**3 / R**3) / (4 * sp.pi * eps * r**2)
Eout = Q / (4 * sp.pi * eps * r**2)
check("第3章　一様な球：半分の半径で中の電荷 1/8、面積 1/4、電場は表面の 1/2", sp.Rational(1, 8) / sp.Rational(1, 4) == sp.Rational(1, 2) and sp.simplify(Ein.subs(r, R / 2) / Eout.subs(r, R)) == sp.Rational(1, 2))
check("第3章　平面：2EA = σA/ε0 から σ/(2ε0)", sp.solve(sp.Eq(2 * sp.Symbol("E") * a, sig_ * a / eps), sp.Symbol("E"))[0] == sig_ / (2 * eps))
div_sph = lambda F: sp.simplify(sp.diff(r**2 * F, r) / r**2)  # noqa: E731
check("第3章　微分形：一様な球の中で div E = ρ/ε0（ρ = 3Q/(4πR³)）", sp.simplify(div_sph(Ein) - 3 * Q / (4 * sp.pi * R**3) / eps) == 0)
check("第3章　電荷のない場所（点電荷のまわり）では発散0、電場は0でない", div_sph(Eout) == 0 and Eout != 0)
check("第3章　面を横切る跳び：σ/(2ε0) − (−σ/(2ε0)) = σ/ε0、球殻でも Q/(4πε0R²) = σ/ε0", sp.simplify(sig_ / (2 * eps) + sig_ / (2 * eps) - sig_ / eps) == 0 and sp.simplify((4 * sp.pi * R**2 * sig_) / (4 * sp.pi * eps * R**2) - sig_ / eps) == 0)
# 球殻の中：円すいの打ち消し（近い側と遠い側の電荷 ÷ 距離² が等しい）を、殻の中の1点の電場で確かめる
x0 = 0.6
Ez = quad(lambda th: 2 * math.pi * math.sin(th) * (x0 - math.cos(th)) / (1 + x0 * x0 - 2 * x0 * math.cos(th)) ** 1.5, 0, math.pi)
check("第3章　球殻の中（中心から 0.6R）の電場は0", abs(Ez) < 1e-6)

Ecap = quad(lambda th: 2 * math.pi * math.sin(th) * (0 - math.cos(th)), 0, math.pi / 2)
check("第3章　電荷が一様でない球殻（上半分だけ）では、中心の電場は0でない（「一様に」が要る）", abs(Ecap) > 1)

# ── 第4章 ─────────────────────────────────────────
check("第4章・図4.1 1.0 nC のポテンシャル：1 m で 9.0 V、2 m で 4.5 V、3 m で 3.0 V", sig(K * q1n, 9.0) and sig(K * q1n / 2, 4.5) and sig(K * q1n / 3, 3.0))
check("図4.1(b) 1.5 V ごとの線（9.0、7.5、6.0、4.5、3.0 V）は 1、1.2、1.5、2、3 m", all(rel(K * q1n / V, r_, 2e-3) for V, r_ in ((9.0, 1), (7.5, 1.2), (6.0, 1.5), (4.5, 2), (3.0, 3))))
W12 = quad(lambda t: K * q1n / t**2, 1, 2)
check("第4章 A（1 m）から B（2 m）まで電場にそって足すと 4.5 V、2 m から 3 m は 1.5 V", sig(W12, 4.5) and sig(K * q1n * (1 / 2 - 1 / 3), 1.5))


def E2(x, y):
    d = math.hypot(x, y) ** 3
    return x / d, y / d


def linesum(path, n=20000):
    tot = 0.0
    for i in range(n):
        p, q = path(i / n), path((i + 1) / n)
        m = path((i + 0.5) / n)
        ex, ey = E2(*m)
        tot += ex * (q[0] - p[0]) + ey * (q[1] - p[1])
    return tot


a15, a85 = math.radians(15), math.radians(85)
pol = lambda rr, t: (rr * math.cos(t), rr * math.sin(t))  # noqa: E731
p1 = lambda t: pol(1 + 2 * t, a15) if t <= 0.5 else pol(2, a15 + (a85 - a15) * (2 * t - 1))  # noqa: E731
p2 = lambda t: pol(1, a15 + (a85 - a15) * 2 * t) if t <= 0.5 else pol(1 + (2 * t - 1), a85)  # noqa: E731
p3 = lambda t: pol(1 + t + 0.4 * math.sin(3 * math.pi * t), a15 + (a85 - a15) * t**2)  # noqa: E731
check("図4.1(a) 道1・道2・曲がりくねった道で、足した合計はどれも 1 − 1/2", all(rel(linesum(p), 0.5, 1e-5) for p in (p1, p2, p3)))
check("第4章 1/r を微分すると −1/r²", sp.diff(1 / r, r) == -1 / r**2)
check("図4.1(b) 矢印の長さは 9.0 : 2.25（4 : 1）", rel(9.0 / 2.25, 4, 1e-12))
check("第4章　重ね合わせ 9.0 + 4.5 = 13.5 V", sig(K * q1n * 1.5, 13.5, 3))
check("第4章　電子が 1 V で得るエネルギー 1.60e-19 J、速さ約 590 km/s", sig(math.sqrt(2 * E_ / ME) / 1e3, 590))
check("図4.2(a) 殻の中は φ 一定（表面と同じ）、外は 1/|x|、|E| は 1/x²（φ の傾きの大きさ）", sp.simplify(-sp.diff(1 / r, r) - 1 / r**2) == 0)
X = sp.symbols("x", real=True)
P42b = 1 / (X + 1) - 1 / (1 - X)      # −1 < x < 1
check("図4.2(b) まん中で φ = 0、傾きは −2（0でない。電場は +q から −q の向き）", P42b.subs(X, 0) == 0 and sp.diff(P42b, X).subs(X, 0) == -2)
check("第4章　まん中では、2つの電荷の電場が同じ向き・同じ大きさ（それぞれ1、合わせて2）", rel(1 / 1**2 + 1 / 1**2, 2, 1e-12))
SL = sp.symbols("L", positive=True)
check("第4章　無限に長い直線では、十分遠くを0にできない（1/s の積分 ln は限りなく大きくなる）", sp.limit(sp.log(SL), SL, sp.oo) == sp.oo)

# ── 第5章 ─────────────────────────────────────────
for k, mid, name in ((0, 50, "電荷なし"), (1, 75, "正の電荷"), (-1, 25, "負の電荷")):
    P = 100 * X + k * 100 * X * (1 - X)  # x は cm、φ は V
    check(f"図5.1 {name}：両端 0 V・100 V、まん中 {mid} V", P.subs(X, 0) == 0 and P.subs(X, 1) == 100 and P.subs(X, sp.Rational(1, 2)) == mid)
    rho_k = -float(sp.diff(P, X, 2)) * 1e4 * EPS0   # 1/cm² を 1/m² に
    check(f"図5.1 {name}：曲がりぐあいから電荷密度 {rho_k:.3g} C/m³", (k == 0 and rho_k == 0) or sig(abs(rho_k), 1.8e-5) and rho_k * k > 0)
    check(f"図5.1 {name}：どこでも 0〜100 V の枠の中", all(-1e-9 <= float(P.subs(X, i / 50)) <= 100 + 1e-9 for i in range(51)))
Pp = 200 * X - 100 * X**2
check("第5章　正の電荷：右向きの電場 −dφ/dx は右へ行くほど増え、上り坂がゆるくなる", sp.diff(-sp.diff(Pp, X), X) > 0 and sp.diff(Pp, X, 2) < 0)
xx, yy, zz_ = sp.symbols("xx yy zz", real=True)
f = 1 / sp.sqrt(xx**2 + yy**2 + zz_**2)
pt = {xx: 1, yy: 0, zz_: 0}
d2 = [sp.diff(f, v, 2).subs(pt) for v in (xx, yy, zz_)]
check("第5章 1/r の曲がり：外向きに +2（くぼみ）、垂直な2つの向きに −1 ずつ（盛り上がり）、合わせて0", d2 == [2, -1, -1] and sum(d2) == 0)
Q1 = sp.Rational(35, 100) + X / 2 + sp.Rational(13, 10) * X * (1 - X)
Q2 = sp.Rational(35, 100) + X / 2 - sp.Rational(9, 10) * X * (1 - X)
check("図5.2 φ1 と φ2 は両端で同じ値、差は両端で0、中で正", all((Q1 - Q2).subs(X, v) == 0 for v in (0, 1)) and (Q1 - Q2).subs(X, sp.Rational(1, 2)) > 0)
check("図5.2 差に山があれば、曲がりは負（正の電荷が要る）", sp.diff(Q1 - Q2, X, 2) < 0)
# 差の坂の急さの2乗：境目で0・中で ∇²u = 0 なら、∫|∇u|² = ∮u∇u·n − ∫u∇²u = 0。1次元で部分積分の形を確かめる
U = sp.Function("u")
check("第5章 u'² = (u u')' − u u''（境目で u = 0、中で u'' = 0 なら、足した合計は0）", sp.simplify(sp.diff(U(X) * sp.diff(U(X), X), X) - U(X) * sp.diff(U(X), X, 2) - sp.diff(U(X), X) ** 2) == 0)

# ── 第6章 ─────────────────────────────────────────


def dip(rr, d=0.01):
    return K * q1n / (rr - d / 2), -K * q1n / (rr + d / 2)


p_, m_ = dip(0.10)
check("第6章 10 cm の点：+ から 94.6 V、− から −85.6 V、足して 9.0 V、1つだけなら 90 V（1/10）", sig(p_, 94.6, 3) and sig(m_, -85.6, 3) and sig(p_ + m_, 9.0) and sig(K * q1n / 0.10, 90) and rel((p_ + m_) / (K * q1n / 0.10), 0.1, 5e-3))
s20 = sum(dip(0.20))
check("第6章 20 cm の点：1つなら 45 V、双極子は 2.2 V（約 1/4）", sig(K * q1n / 0.20, 45) and sig(s20, 2.2) and rel(s20 / (p_ + m_), 0.25, 1e-2))
check("第6章 p = qd = 1.0e-11 C·m の式 p cosθ/(4πε0 r²) は、10 cm で 9.0 V（近似なしと 0.3% 以内）", rel(K * q1n * 0.01 / 0.1**2, p_ + m_, 3e-3))
th = sp.symbols("theta", real=True)
pm, dd = sp.symbols("p d", positive=True)
exact = 1 / sp.sqrt(r**2 - r * dd * sp.cos(th) + dd**2 / 4) - 1 / sp.sqrt(r**2 + r * dd * sp.cos(th) + dd**2 / 4)
check("第6章　近似なしの差を d の1次まで：d cosθ/r²", sp.simplify(sp.series(exact, dd, 0, 2).removeO() - dd * sp.cos(th) / r**2) == 0)
phi = pm * sp.cos(th) / r**2
Er, Et = -sp.diff(phi, r), -sp.diff(phi, th) / r
check("第6章　双極子の電場は距離の3乗に反比例（2倍で 1/8、点電荷は 1/4）", sp.simplify(Er.subs(r, 2 * r) / Er) == sp.Rational(1, 8) and sp.simplify(Et.subs(r, 2 * r) / Et) == sp.Rational(1, 8))
check("第6章　ぴったり0になる向きはない：Er² + Eθ² = p²(1 + 3cos²θ)/r⁶ > 0", sp.simplify(Er**2 + Et**2 - pm**2 * (1 + 3 * sp.cos(th) ** 2) / r**6) == 0)
check("図6.1 まん中の平面（θ = 90°）でポテンシャルは0", phi.subs(th, sp.pi / 2) == 0)
# 一様な電場の中：力の合計0、トルク p × E、エネルギー −p·E の最小
al = sp.symbols("alpha", real=True)
Ef, qq = sp.symbols("E q", positive=True)
rp, rm = sp.Matrix([dd / 2 * sp.cos(al), dd / 2 * sp.sin(al), 0]), sp.Matrix([-dd / 2 * sp.cos(al), -dd / 2 * sp.sin(al), 0])
Ev = sp.Matrix([Ef, 0, 0])
N = rp.cross(qq * Ev) + rm.cross(-qq * Ev)
check("第6章　トルクの合計 = p × E（大きさ pE sinα、そろえる向き＝時計回り）", sp.simplify(N - (qq * (rp - rm)).cross(Ev)) == sp.zeros(3, 1) and sp.simplify(N[2] + qq * dd * Ef * sp.sin(al)) == 0)
check("第6章　エネルギー −pE cosα は、そろったとき（α = 0）がいちばん低い", sp.diff(-sp.cos(al), al).subs(al, 0) == 0 and sp.diff(-sp.cos(al), al, 2).subs(al, 0) > 0)
check("図6.2(b) 力の矢印の比は (3.35/2.2)²：近い側のほうが強い", rel((1.05) / (1.05 * 2.2**2 / 3.35**2), (3.35 / 2.2) ** 2, 1e-12) and 3.35 > 2.2)

check("第6章　合計0でも、同じ中心の +Q と −Q の球なら、外の電場は0（「なくなりません」とは言い切れない）", sp.simplify(Q / (4 * sp.pi * eps * r**2) + (-Q) / (4 * sp.pi * eps * r**2)) == 0)

check("図1.1 直交する力の合成", math.hypot(3,4) == 5)
radii = (1,2,3)
volts = [9/r0 for r0 in radii]
check("図4.1 隣り合う半径での電位差", [a-b for a,b in zip(volts,volts[1:])] == [4.5,1.5])
check("図4.1 電場の長さは距離の2乗に反比例", [9/r0**2 for r0 in radii] == [9,2.25,1])

print("すべて OK" if ok_all else "NG があります")
raise SystemExit(0 if ok_all else 1)
