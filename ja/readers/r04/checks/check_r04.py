#!/usr/bin/env python3
"""読み物 第4巻「空間へ」の検算。本文の式と数値、図の曲線のもとの式と図に書いた数を、本文とは独立に SymPy と数値で確かめる。
図の式は readers/r04/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r04/checks/check_r04.py   （各行が OK なら合格）"""
import math
import pathlib
import re

import numpy as np
import sympy as sp
from scipy.integrate import quad

x, y, z, t, s = sp.symbols("x y z t s", real=True)
g = 9.8
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, tol=1e-9):
    return abs(float(a) - float(b)) < tol


def rnd(v, r, d):
    """v を小数 d けたに丸めると r"""
    return abs(round(float(v), d) - r) < 1e-9


def line_int(F, r, a, b):
    """線積分（数値）"""
    def f(u):
        h = 1e-6 * (b - a)
        return float(np.dot(F(r(u)), (r(u + h) - r(u - h)) / (2 * h)))
    return quad(f, a, b, epsabs=1e-9)[0]


HERE = pathlib.Path(__file__).resolve().parent.parent
FIGS = (HERE / "figs.typ").read_text()

# ── 見取り図・図の番号 ─────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", FIGS))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5])
for f in sorted(HERE.glob("ch[0-9].typ")):
    n = int(f.stem[2:])
    tx = f.read_text()
    figs = re.findall(r"#zu\(\[([\d.]+)\]", tx)
    check(f"第{n}章 図の番号が連番 {figs}、すべて本文で触れている", figs == [f"{n}.{k}" for k in range(1, len(figs) + 1)] and all(re.search(rf"図{re.escape(q)}(?!\d)", re.sub(r"#zu\(.*", "", tx)) for q in figs))

# ── 第1章 ─────────────────────────────────────────
A = np.array([2.0, 3, 6])
check("第1章 (2, 3, 6)：成分の和 11、地面の上の長さの2乗 13、長さ 7", A.sum() == 11 and 2**2 + 3**2 == 13 and 13 + 6**2 == 49 and close(np.linalg.norm(A), 7))
check("第1章 (2, 3, 6) + (1, −3, 0) = (3, 0, 6)", np.allclose(A + [1, -3, 0], [3, 0, 6]))
check("第1章 10 N を 60° 上へ：進む向きの分 5.0 N、4.0 m で 20 J（10 × 4.0 = 40 J の半分）", close(10 * math.cos(math.pi / 3), 5) and close(5 * 4, 20) and 10 * 4 / 2 == 20)
check("第1章 力の成分 (5.0, 0, 8.7) N と変位 (4.0, 0, 0) m の内積 20 J", rnd(10 * math.sin(math.pi / 3), 8.7, 1) and close(np.dot([5, 0, 8.7], [4, 0, 0]), 20))
check("図1.2 進む向きの分 5.0、0、−5.0 N と仕事 20、0、−20 J", all(close(10 * math.cos(math.radians(d)), c, 1e-9) and close(10 * math.cos(math.radians(d)) * 4, w, 1e-9) for d, c, w in ((60, 5, 20), (90, 0, 0), (120, -5, -20))))
a1, a2, a3, b1, b2, b3 = sp.symbols("a1 a2 a3 b1 b2 b3", real=True)
VA, VB = sp.Matrix([a1, a2, a3]), sp.Matrix([b1, b2, b3])
# 余弦定理 |A − B|² = |A|² + |B|² − 2|A||B|cosθ と比べて、A·B = |A||B|cosθ
check("第1章 成分の積の和 = |A||B|cosθ（余弦定理と比べる）", sp.expand((VA.dot(VA) + VB.dot(VB) - (VA - VB).dot(VA - VB)) / 2 - VA.dot(VB)) == 0)
check("第1章 |A×B|² = |A|²|B|² − (A·B)² = |A|²|B|² sin²θ", sp.expand(VA.cross(VB).dot(VA.cross(VB)) - (VA.dot(VA) * VB.dot(VB) - VA.dot(VB) ** 2)) == 0)
check("第1章 A×B は A にも B にも垂直で、B×A = −A×B", sp.expand(VA.dot(VA.cross(VB))) == 0 and sp.expand(VB.dot(VA.cross(VB))) == 0 and sp.simplify(VA.cross(VB) + VB.cross(VA)) == sp.zeros(3, 1))
check("第1章 3 m と 2 m の布：直角で 6 m²、30° で高さ 1 m・3 m²、そろえると 0", close(3 * 2 * math.sin(math.pi / 2), 6) and close(2 * math.sin(math.pi / 6), 1) and close(3 * 2 * math.sin(math.pi / 6), 3) and 3 * 2 * math.sin(0) == 0)
check("第1章 東 × 北 = 上（右手系）", np.allclose(np.cross([1, 0, 0], [0, 1, 0]), [0, 0, 1]))
check("図1.3 B = (0.9, 1.786) の長さは 2.00、A×B は上向き", rnd(math.hypot(0.9, 1.786), 2.0, 2) and np.cross([3, 0, 0], [0.9, 1.786, 0])[2] > 0)

# ── 第2章 ─────────────────────────────────────────
v, R = 10.0, 50.0
check("第2章 1 s に 10/50 = 0.20 rad ≈ 11°（1秒あたりに回る角 v/R）", close(v / R, 0.20) and round(math.degrees(0.20)) == 11)
check("第2章 10 × 0.20 = 2.0 m/s²、v²/R = 10²/50 = 2.0", close(v * v / R, 2.0) and close(v * 0.2, 2.0))
RR, w = sp.symbols("R omega", positive=True)
r_ = sp.Matrix([RR * sp.cos(w * t), RR * sp.sin(w * t)])
v_, a_ = r_.diff(t), r_.diff(t, 2)
check("第2章 等速円運動：速さ Rω、v は r と直交、a = −ω² r（中心向き）、|a| = v²/R",
      sp.simplify(v_.dot(v_) - (RR * w) ** 2) == 0 and sp.simplify(v_.dot(r_)) == 0 and sp.simplify(a_ + w**2 * r_) == sp.zeros(2, 1) and sp.simplify(sp.sqrt(sp.simplify(a_.dot(a_))) - (RR * w) ** 2 / RR) == 0)
check("図2.1 2 s ごとの角の間 0.4 rad = 2 × 0.20、右の矢印の先が動く向き（v の変化の向き）は中心向き",
      np.allclose(np.diff([-0.6, -0.2, 0.2, 0.6]), 0.4) and all(np.allclose([-math.cos(q), -math.sin(q)], [(-math.sin(q + 1e-7) + math.sin(q)) / 1e-7, (math.cos(q + 1e-7) - math.cos(q)) / 1e-7], atol=1e-6) for q in (-0.6, -0.2, 0.2, 0.6)))
check("第2章 1000 kg × 2.0 m/s² = 2000 N", 1000 * 2.0 == 2000)
check("第2章 0.5 s で 9.8 t²/2 = 4.9 × 0.5² ≈ 1.2 m 落ち、横へ 1.0 m", rnd(4.9 * 0.5**2, 1.2, 1) and close(2.0 * 0.5, 1.0))
check("図2.2 横は 0.1 s ごとに 0.20 m", close(2.0 * 0.1, 0.20))
vx, vz, b_, c_ = sp.symbols("v_x v_z b c", positive=True)
check("第2章 抵抗 −b v は横の成分が v_x だけ、−c|v|v は横の成分に v_z が入り、|v_z| が大きいほど強い",
      sp.diff(-b_ * vx, vz) == 0 and sp.simplify(sp.diff(c_ * sp.sqrt(vx**2 + vz**2) * vx, vz)).subs({c_: 1, vx: 2, vz: 3}) > 0)

# ── 第3章 ─────────────────────────────────────────
H = 100 - sp.Rational(1, 1000) * x**2 - sp.Rational(2, 1000) * y**2
h = sp.lambdify((x, y), H)
check("第3章 高さ：3.6、3.2 を引いて 93.2 m、頂上は 100 m", close(0.001 * 3600, 3.6) and close(0.002 * 1600, 3.2) and close(h(60, 40), 93.2) and h(0, 0) == 100)
d1, d01 = h(60, 40) - h(61, 40), h(60, 40) - h(60.1, 40)
check("第3章 東へ 1 m で 0.121 m、0.1 m で 0.01201 m 下がる。割ると 0.121、0.1201", close(d1, 0.121, 1e-9) and close(d01, 0.01201, 1e-9) and close(d01 / 0.1, 0.1201, 1e-8))
hx, hy = sp.diff(H, x), sp.diff(H, y)
pt = {x: 60, y: 40}
check("第3章 ∂h/∂x = −0.002x → −0.12、∂h/∂y = −0.004y → −0.16", sp.simplify(hx + x / 500) == 0 and sp.simplify(hy + y / 250) == 0 and close(hx.subs(pt), -0.12) and close(hy.subs(pt), -0.16))
check("第3章 長方形 S = xy：∂S/∂x = y", sp.diff(x * y, x) == y)
check("第3章 東へ 1 m・北へ 1 m：足し算 0.28 m、本当は 92.917 m で 0.283 m 下がる", close(0.12 + 0.16, 0.28) and close(h(61, 41), 92.917) and close(93.2 - h(61, 41), 0.283))
check("第3章 東へ 40 m・北へ 40 m：足し算 11.2 m、本当は 16 m", close(0.12 * 40 + 0.16 * 40, 11.2) and close(93.2 - h(100, 80), 16.0))
F_ = lambda e: abs(h(60 + e, 40 + e) - 93.2 + 0.28 * e) / (e * math.sqrt(2))
check("第3章 ずれ ÷ 動いた距離 は、幅を 1/10 にすると 1/10 になる（ずれのほうが速く小さくなる）", close(F_(1.0) / F_(0.1), 10, 1e-6))
gr = np.array([-0.12, -0.16])
check("第3章 真西 0.12、真南 0.16、西 0.6・南 0.8（長さ 1）で 0.20", close(gr @ [-1, 0], 0.12) and close(gr @ [0, -1], 0.16) and close(math.hypot(0.6, 0.8), 1) and close(gr @ [-0.6, -0.8], 0.20) and close(0.12 * 0.6 + 0.16 * 0.8, 0.20))
check("第3章 勾配の長さ 0.20、(−0.6, −0.8) は勾配と同じ向き", close(np.linalg.norm(gr), 0.20) and np.allclose(gr / 0.20, [-0.6, -0.8]))
qs = np.linspace(0, 2 * math.pi, 3601)
sl = gr[0] * np.cos(qs) + gr[1] * np.sin(qs)
check("第3章 どの向きの傾きも 0.20 cosθ で、最大 0.20・最小 −0.20", np.allclose(sl, 0.20 * np.cos(qs - math.atan2(-0.16, -0.12))) and close(sl.max(), 0.20, 1e-6) and close(sl.min(), -0.20, 1e-6))
check("図3.2 45° ごとの傾き 0.20、0.14、0（平ら）、−0.14、−0.20", [round(0.20 * math.cos(math.radians(45 * k)), 2) + 0.0 for k in range(5)] == [0.20, 0.14, 0.0, -0.14, -0.20])
up = -np.array([60, 40]) / math.hypot(60, 40)
check(f"第3章 頂上へ向かう向きの傾き {gr @ up:.4f} ≈ 0.19 < 0.20", rnd(gr @ up, 0.19, 2) and gr @ up < 0.20)
check("第3章 0.5 m/s でいちばん急な向きへ：0.5 × 0.20 = 0.10 m/s = ∇h·v", close(gr @ (0.5 * np.array([-0.6, -0.8])), 0.10))
fx = sp.Function("f")
X, Y = sp.Function("X")(t), sp.Function("Y")(t)
E3 = H.subs({x: X, y: Y}, simultaneous=True)
check("第3章 連鎖律：d/dt h(x(t), y(t)) = ∇h·v", sp.simplify(sp.diff(E3, t) - (hx.subs(x, X) * sp.diff(X, t) + hy.subs(y, Y) * sp.diff(Y, t))) == 0)
check("図3.1 断面 h(x, 40) = 96.8 − 0.001x²、接線 93.2 − 0.12(x − 60)", sp.simplify(H.subs(y, 40) - (sp.Rational(968, 10) - x**2 / 1000)) == 0 and close(sp.diff(H.subs(y, 40), x).subs(x, 60), -0.12))
check("図3.2 左の端 x = 46 での等高線 93〜96 m は、窓（y = 26〜54）の中", all(26 <= math.sqrt((100 - q - 0.001 * 46**2) / 0.002) <= 54 for q in (93, 94, 95, 96)))
pts33 = [(60, 40, 93.2), (110, -38.0789, 85), (-30, -83.9643, 85), (-100, 0, 90), (-70, 71.0634, 85), (20, 98.9949, 80)]
check("図3.3 矢印の根もとは、等高線 93.2・85・85・90・85・80 m の上", all(close(h(a, b), q, 1e-4) for a, b, q in pts33))
check("図3.3 勾配は等高線の接線と直交（楕円 0.001x² + 0.002y² = 一定 の接線 (−2y, x) との内積 0）", all(close(-0.002 * a * (-2 * b) + -0.004 * b * a, 0) for a, b, _ in pts33))

# ── 第4章 ─────────────────────────────────────────
check("第4章 10 kg のリュック：98 N、6.8 m、−666 J ≈ −670 J", close(10 * g, 98) and close(100 - 93.2, 6.8) and round(-98 * 6.8, -1) == -670)
grav = lambda p: np.array([0, 0, -98.0])
p1 = lambda u: np.array([60 * (1 - u), 40 * (1 - u), h(60 * (1 - u), 40 * (1 - u))])
def p2(u):   # 回りこみ、途中に下りもある道（同じ山の上）
    q = 60 * (1 - u) + 50 * math.sin(math.pi * u) * math.cos(3 * u)
    q2 = 40 * (1 - u) - 70 * math.sin(math.pi * u)
    return np.array([q, q2, h(q, q2)])
check("第4章 まっすぐな道でも回りこむ道でも、重力の仕事は −98 × 6.8 J", close(line_int(grav, p1, 0, 1), -98 * 6.8, 1e-4) and close(line_int(grav, p2, 0, 1), -98 * 6.8, 1e-4))
rot = lambda p: np.array([-p[1], p[0]])
arcp = lambda u: np.array([math.cos(u), math.sin(u)])
seg = lambda u: np.array([1 - u, u])
check("第4章 回す向きの力の大きさは原点からの距離（1 m で 1 N、2 m で 2 N）で、半径に垂直な反時計回り", close(np.linalg.norm(rot([0.6, 0.8])), 1) and close(np.linalg.norm(rot([1.2, 1.6])), 2) and close(np.dot(rot([0.6, 0.8]), [0.6, 0.8]), 0) and np.cross([0.6, 0.8, 0], [*rot([0.6, 0.8]), 0])[2] > 0)
W1, W2 = line_int(rot, arcp, 0, math.pi / 2), line_int(rot, seg, 0, 1)
check("第4章 円弧：長さ π/2 ≈ 1.57 m、仕事 ≈ 1.57 J", rnd(math.pi / 2, 1.57, 2) and close(W1, math.pi / 2, 1e-6))
uu = np.array([-1, 1]) / math.sqrt(2)
check("第4章 近道：長さ √2 ≈ 1.41 m、進む向きの分はどこでも 1/√2 ≈ 0.71 N、仕事 1 J", rnd(math.sqrt(2), 1.41, 2) and rnd(1 / math.sqrt(2), 0.71, 2) and all(close(rot(seg(q)) @ uu, 1 / math.sqrt(2)) for q in np.linspace(0, 1, 11)) and close(W2, 1, 1e-6))
check("第4章 近道の点 A では 1 N が進む向きから 45° ずれ、真ん中では約 0.71 N がちょうど進む向き",
      close(np.linalg.norm(rot(seg(0.0))), 1) and close(rot(seg(0.0)) @ uu, math.cos(math.pi / 4)) and rnd(np.linalg.norm(rot(seg(0.5))), 0.71, 2) and close(np.linalg.norm(rot(seg(0.5))), rot(seg(0.5)) @ uu))
check("第4章 円弧で行って近道で帰る1周：≈ 0.57 J", rnd(W1 - W2, 0.57, 2))
m_, g_ = sp.symbols("m g", positive=True)
U = m_ * g_ * z
check("第4章 U = mgz：勾配 (0, 0, mg)、−∇U = (0, 0, −mg)", [sp.diff(U, q) for q in (x, y, z)] == [0, 0, m_ * g_])
U43 = (x**2 + 2 * y**2) / 2
check("第4章・図4.4 U = (x² + 2y²)/2：−∇U = (−x, −2y)", sp.simplify(-sp.diff(U43, x) + x) == 0 and sp.simplify(-sp.diff(U43, y) + 2 * y) == 0)
F43 = lambda p: np.array([-p[0], -2 * p[1]])
wA, wB = np.array([1.2, -0.4]), np.array([-0.5, 1.1])
bend = lambda q: wA + q * (wB - wA) + math.sin(math.pi * q) * np.array([0.7, 0.9])
u43 = sp.lambdify((x, y), U43)
check("第4章 F = −∇U の仕事は、まっすぐな道でも曲がった道でも U(A) − U(B)", close(line_int(F43, lambda q: wA + q * (wB - wA), 0, 1), u43(*wA) - u43(*wB), 1e-6) and close(line_int(F43, bend, 0, 1), u43(*wA) - u43(*wB), 1e-6))
check("図4.4 矢印の根もと (√3 cos, √1.5 sin) は U = 1.5 の線の上で、力は線に垂直", all(close(u43(math.sqrt(3) * math.cos(q), math.sqrt(1.5) * math.sin(q)), 1.5) and close(np.dot(F43([math.sqrt(3) * math.cos(q), math.sqrt(1.5) * math.sin(q)]), [-math.sqrt(3) * math.sin(q), math.sqrt(1.5) * math.cos(q)]), 0) for q in np.arange(8) * math.pi / 4))
q0 = math.pi / 4
Pq = np.array([math.sqrt(3) * math.cos(q0), math.sqrt(1.5) * math.sin(q0)])
check("図4.4 斜めの点では、力は原点をまっすぐには向かない", abs(np.cross([*Pq, 0], [*F43(Pq), 0])[2]) > 0.1)

# ── 第5章 ─────────────────────────────────────────
Vx, Vy, Vz = (sp.Function(n)(t) for n in ("Vx", "Vy", "Vz"))
K = m_ * (Vx**2 + Vy**2 + Vz**2) / 2
check("第5章 dK/dt = m a·v = F·v", sp.simplify(sp.diff(K, t) - m_ * (Vx * sp.diff(Vx, t) + Vy * sp.diff(Vy, t) + Vz * sp.diff(Vz, t))) == 0)
Ug = sp.Function("U")
rx, ry, rz = (sp.Function(n)(t) for n in ("rx", "ry", "rz"))
Uex = x**2 * y + sp.sin(z) + y * z    # 例の U で、F = −∇U なら d/dt(K + U) = 0
sub = {x: rx, y: ry, z: rz}
Kt = m_ * sum(sp.diff(q, t) ** 2 for q in (rx, ry, rz)) / 2
dE = sp.diff(Kt + Uex.subs(sub, simultaneous=True), t)
for q, c in ((rx, x), (ry, y), (rz, z)):
    dE = dE.subs(sp.diff(q, t, 2), -sp.diff(Uex, c).subs(sub, simultaneous=True) / m_)
check("第5章 F = −∇U なら d/dt(K + U) = F·v + ∇U·v = 0（例の U で）", sp.simplify(dE) == 0)
check("第5章 20 kg、2.5 m：490 J、v² = 49、v = 7.0 m/s", close(20 * g * 2.5, 490) and close(490 / 10, 49) and close(math.sqrt(2 * g * 2.5), 7.0))
check("第5章・図5.1 1.6 m 下がる（高さ 0.9 m）と 5.6 m/s", close(math.sqrt(2 * g * 1.6), 5.6) and close(2.5 - 0.9, 1.6))
# 図5.1 のすべり台の形（figs.typ の sl-a・sl-b・sl-c）
sa = lambda q: 2.5 - q * 2.5 / 3 if q <= 2.6 else (2.5 / 3) / 1.6 * (3.4 - q) ** 2
sb = lambda q: 2.5 * (1 - q / 2.6) ** 3
m0, s1, x1, A2, s2 = 2.3, 0.12, 1.0, 0.42, 0.88
A1 = (s1 + m0) / x1
y1 = 2.5 - m0 * x1 + A1 * x1**2 / 2
x2 = (s1 + s2) / A2
y2 = y1 + s1 * x2 - A2 * x2**2 / 2
x3 = 2 * y2 / s2
Lc = x1 + x2 + x3
def sc(q):
    if q <= x1:
        return 2.5 - m0 * q + A1 * q * q / 2
    if q <= x1 + x2:
        return y1 + s1 * (q - x1) - A2 * (q - x1) ** 2 / 2
    return s2 / x3 * (Lc - q) ** 2 / 2


def slope(f, q, e=1e-6):
    return (f(q + e) - f(q - e)) / (2 * e)


def ride(f, L, brk=()):
    ff = lambda u: math.sqrt(1 + slope(f, u * u) ** 2) / math.sqrt(2 * g * (2.5 - f(u * u))) * 2 * u
    cut = [1e-3] + [math.sqrt(q) for q in brk] + [math.sqrt(L - 1e-6)]
    return sum(quad(ff, p, q, limit=200)[0] for p, q in zip(cut, cut[1:])) + ff(2e-3) * 1e-3


def leaves(f, L):
    """面から離れようとする度合いの最大値（1 未満なら、ずっと面に沿ってすべる）"""
    w_ = 0
    for q in np.linspace(0.02, L - 0.02, 1500):
        e = 1e-4
        k = (f(q + e) - 2 * f(q) + f(q - e)) / e**2
        if k < -1e-6:
            w_ = max(w_, 2 * (2.5 - f(q)) * (-k) / (1 + slope(f, q) ** 2))
    return w_


for nm, f, L, x9, T, brk in (("まっすぐ", sa, 3.4, 1.92, 1.17, (2.6,)), ("はじめに急", sb, 2.6, 0.7504, 0.95, ()), ("なみ形", sc, Lc, 2.8699, 1.31, (x1, x1 + x2))):
    Tm = ride(f, L, brk)
    check(f"図5.1 {nm}：上 2.5 m、下 0 で水平、途中で 2.5 m を超えない、面から離れない、高さ 0.9 m は x = {x9}、時間 {Tm:.3f} s ≈ {T} s",
          close(f(0), 2.5) and close(f(L), 0, 1e-9) and abs(slope(f, L - 1e-5)) < 1e-3 and max(f(q) for q in np.linspace(0.01, L, 500)) < 2.5 and leaves(f, L) < 1 and close(f(x9), 0.9, 1e-3) and rnd(Tm, T, 2))
check("図5.1 なみ形の長さ 4.5292 m（figs.typ の Lc）と、つなぎ目のなめらかさ", close(Lc, 4.5292, 1e-4) and all(close((sc(q) - sc(q - 1e-6)) / 1e-6, (sc(q + 1e-6) - sc(q)) / 1e-6, 1e-4) for q in (x1, x1 + x2)))
def path_len(f, L, brk=()):
    ends = (1e-5, *brk, L - 1e-5)
    return sum(quad(lambda q: math.sqrt(1 + slope(f, q) ** 2), p, q_)[0] for p, q_ in zip(ends, ends[1:]))


la, lb, lc = path_len(sa, 3.4, (2.6,)), path_len(sb, 2.6), path_len(sc, Lc, (x1, x1 + x2))
check(f"第5章 着く順は はじめに急・まっすぐ・なみ形、道の長さも {lb:.2f} < {la:.2f} < {lc:.2f} m。なみ形も、はじめの傾きはまっすぐより急",
      0.95 < 1.17 < 1.31 and lb < la < lc and abs(slope(sc, 0.01)) > 2 * abs(slope(sa, 0.01)))
ell = 1.8
check("第5章 長さ 1.8 m を 60° から放す：0.90 m 下がる、v² = 17.64、4.2 m/s", close(ell * (1 - math.cos(math.pi / 3)), 0.90) and close(2 * g * 0.90, 17.64) and close(math.sqrt(17.64), 4.2))
check("第5章 いちばん下の加速度 17.64 ÷ 1.8 = 9.8 m/s²、張力 m(g + v²/ℓ) は重力の2倍", close(17.64 / 1.8, 9.8) and close((g + 17.64 / ell) / g, 2))
check("図5.2 張力の向き（糸に沿う）と速度の向き（円の接線）は直角", all(close(np.dot([-math.sin(q), math.cos(q)], [math.cos(q), math.sin(q)]), 0) for q in (-math.pi / 6, 0, math.pi / 6)))
check("第5章 7.0 m/s で投げ、0.90 m 上：v² = 31.36、5.6 m/s", close(7.0**2 - 2 * g * 0.90, 31.36) and close(math.sqrt(31.36), 5.6))
dirs = []
for al in (40, 60, 80):
    wx, wz = 7 * math.cos(math.radians(al)), 7 * math.sin(math.radians(al))
    q = wz**2 - 2 * g * 0.9
    dirs.append(math.degrees(math.atan2(math.sqrt(q), wx)))
    check(f"図5.3 {al}° で投げても 0.90 m に届き、そこでの速さ 5.6 m/s（向きは水平から {dirs[-1]:.0f}°）", q > 0 and close(math.hypot(wx, math.sqrt(q)), 5.6))
check("図5.3 向きは3つとも違う", min(abs(p - q) for p, q in ((dirs[0], dirs[1]), (dirs[1], dirs[2]))) > 10)


drag, ascent = FIGS.split("#let fig23 =")[-1].split("#let fig34 =")
ascent, proj = ascent.split("#let fig43 =")
check("図2.3 速度三角形・水平の抵抗・単位", all(w in drag for w in
      ("[水平に進む]", "[斜め下に進む]", "0.6*vy", "u+1.8", "0.14*3*speed",
       "[3 m/s]", "[4 m/s]", "[5 m/s]", "[水平の抵抗]")))
for vy, speed in [(0, 3), (-4, 5)]:
    check(f"図2.3 速さ {speed} の投影と抵抗の長さ", close(math.hypot(1.8, .6*vy), .6*speed)
          and close(.14*speed**2*3/speed, {0:1.26, -4:2.1}[vy]))
check("図3.4 2方向の座標・勾配と傾きの表示", all(w in ascent for w in
      ("3, 2, [頂上へ]", "3, 4, [最も急な登り]", "3.3*a/d", "3.3*b/d",
       r"西 $3 \/ sqrt(13)$", r"南 $2 \/ sqrt(13)$", r"西 $3 \/ 5$", r"南 $4 \/ 5$", "約0.19", "0.20")))
for mdir, rise in [((3,2),.68/math.sqrt(13)), ((3,4),.20)]:
    vec = -np.array(mdir) / np.linalg.norm(mdir)
    check(f"図3.4 {mdir} の向きの内積", close(np.linalg.norm(3.3*vec), 3.3) and close(np.dot(vec, [-.12,-.16]), rise))
check("図4.3 道上の3点と投影の表示", all(w in proj for w in
      ("0, [出発点 A]", "0.5, [中点]", "1, [到着点 B]", "1.55*(2*q - 1)", "(u+1.55, h)", r"1 \/ sqrt(2)$~N")))
for q in (0,.5,1):
    # 位置 (1-q,q) の力を接線・法線に分け、図の縮尺に直す。
    fvec = np.array([-q,1-q])
    uv = np.array([[-1,1],[-1,-1]]) @ fvec / math.sqrt(2)
    check(f"図4.3 道の割合 {q} での力の座標と仕事", np.allclose(1.55*math.sqrt(2)*uv, [1.55, 1.55*(2*q-1)])
          and close(uv[0]*math.sqrt(2),1))
check("第4章 重力の仕事と周回の仕事", close(-98*6.8,-666.4) and round(math.pi/2-1,2)==.57)
print("すべて OK" if ok_all else "NG があります")
raise SystemExit(0 if ok_all else 1)
