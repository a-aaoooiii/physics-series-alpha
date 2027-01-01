#!/usr/bin/env python3
"""読み物第16巻「ベクトル解析Ⅱ」の検算。本文の式と数値、たとえの中の数値、図の矢印と曲線のもとの式、
図に書いた数を、本文とは独立に SymPy と数値で確かめる。
図の式は readers/r16/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r16/checks/check_r16.py   （各行が OK なら合格）"""
import math
import pathlib
import re

import numpy as np
import sympy as sp

ok_all = True
x, y, z = sp.symbols("x y z", real=True)
s, r, t, h, a, w = sp.symbols("s r t h a w", positive=True)
th, ph = sp.symbols("theta phi", positive=True)
pi, H2 = sp.pi, sp.Rational(1, 2)


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zz(e):
    return sp.simplify(sp.expand(e)) == 0


def close(p, q, tol=1e-6):
    return abs(float(p) - float(q)) <= tol * max(1.0, abs(float(q)))


def curl(F):
    return sp.Matrix([sp.diff(F[2], y) - sp.diff(F[1], z), sp.diff(F[0], z) - sp.diff(F[2], x), sp.diff(F[1], x) - sp.diff(F[0], y)])


def div(F):
    return sp.diff(F[0], x) + sp.diff(F[1], y) + sp.diff(F[2], z)


def grad(f):
    return sp.Matrix([sp.diff(f, v) for v in (x, y, z)])


def lap(f):
    return sum(sp.diff(f, v, 2) for v in (x, y, z))


def vec0(M):
    return all(zz(e) for e in M)


def line_int(F, p0, p1):
    """線分 p0→p1 にそって、場の進む向きの成分を足す"""
    u = sp.Symbol("u")
    P = [p0[i] + u * (p1[i] - p0[i]) for i in range(2)]
    e = sum(sp.sympify(F[i]).subs({x: P[0], y: P[1]}, simultaneous=True) * (p1[i] - p0[i]) for i in range(2))
    return sp.integrate(sp.expand(e), (u, 0, 1))


def circle_int(F, R):
    P = {x: R * sp.cos(t), y: R * sp.sin(t), z: 0}
    e = sp.sympify(F[0]).subs(P, simultaneous=True) * (-R * sp.sin(t)) + sp.sympify(F[1]).subs(P, simultaneous=True) * R * sp.cos(t)
    return sp.simplify(sp.integrate(sp.simplify(e), (t, 0, 2 * pi)))


HERE = pathlib.Path(__file__).resolve().parent.parent
FIG = (HERE / "figs.typ").read_text()

# ── はじめに・おわりに ─────────────────────────────────
tags = sorted({int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", FIG)})
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5])

# ── 第1章 ─────────────────────────────────────────
W = sp.Matrix([1, 0, 0])
check("第1章　どこでも同じ風なら、1周の合計は0（図1.1 の楕円 3.1cos t, 1.35sin t）", zz(sp.integrate(1 * sp.diff(sp.Rational(31, 10) * sp.cos(t), t), (t, 0, 2 * pi))))
tang = lambda d: (-3.1 * math.sin(math.radians(d)), 1.35 * math.cos(math.radians(d)))
check("図1.1 反時計回りで、下（270°）は追い風、上（90°）は向かい風、左右の端は横風", tang(270)[0] > 0 and tang(90)[0] < 0 and abs(tang(0)[0]) < 1e-12 and abs(tang(180)[0]) < 1e-12)

river = sp.Matrix([y / 2, 0, 0])
check("第1章　川の速さ：1 m で 0.5 m/s、2 m で 1 m/s、3 m で 1.5 m/s", [river[0].subs(y, k) for k in (1, 2, 3)] == [H2, 1, sp.Rational(3, 2)])


def square(F, x0, y0, L):
    c = [(x0, y0), (x0 + L, y0), (x0 + L, y0 + L), (x0, y0 + L)]
    return [line_int(F, c[i], c[(i + 1) % 4]) for i in range(4)]


check("第1章・図1.2 1辺 1 m の正方形：下 0、右 0、上 −0.5、左 0、合わせて −0.5 m²/s", square(river, 0, 0, 1) == [0, 0, -H2, 0])
check("第1章 1辺 2 m なら −2 m²/s、面積 4 m² で割ると −0.5", sum(square(river, 0, 0, 2)) == -2 and sp.Rational(-2, 4) == -H2)
check("第1章　正方形を岸から離しても −0.5（岸から 1 m、2.7 m）", all(sum(square(river, sp.Rational(3, 5), q, 1)) == -H2 for q in (1, sp.Rational(27, 10))))
check("第1章　川の回転は (0, 0, −0.5)", curl(river) == sp.Matrix([0, 0, -H2]))
# 小さな長方形の循環（一般の場を2次までの多項式で）
cs = sp.symbols("c0:12", real=True)
Fx = cs[0] + cs[1] * x + cs[2] * y + cs[3] * x**2 + cs[4] * x * y + cs[5] * y**2
Fy = cs[6] + cs[7] * x + cs[8] * y + cs[9] * x**2 + cs[10] * x * y + cs[11] * y**2
dx, dy = sp.symbols("dx dy", positive=True)
cor = [(-dx / 2, -dy / 2), (dx / 2, -dy / 2), (dx / 2, dy / 2), (-dx / 2, dy / 2)]
G = sum(line_int((Fx, Fy), cor[i], cor[(i + 1) % 4]) for i in range(4))
rotz0 = (sp.diff(Fy, x) - sp.diff(Fx, y)).subs({x: 0, y: 0})
check("第1章　組み立て1：小さな長方形の循環 ÷ 面積 → ∂E_y/∂x − ∂E_x/∂y（2次の項まで入れて、縮めた極限）", zz(sp.limit(sp.limit(sp.expand(G / (dx * dy)), dx, 0), dy, 0) - rotz0))
check("第1章　向かい合う辺の違いで書いた式 (E_y右 − E_y左)Δy − (E_x上 − E_x下)Δx が、1次の場で循環と一致", zz((G - ((Fy.subs({x: dx / 2, y: 0}) - Fy.subs({x: -dx / 2, y: 0})) * dy - (Fx.subs({x: 0, y: dy / 2}) - Fx.subs({x: 0, y: -dy / 2})) * dx)).subs({cs[k]: 0 for k in (3, 4, 5, 9, 10, 11)})))
check("図1.3 上の辺の矢印 1.7 > 下 1.0、右 1.3 > 左 0.8（違いは 0.7 と 0.5）", close(1.7 - 1.0, 0.7) and close(1.3 - 0.8, 0.5))
# 傾いた小さな平行四辺形：循環 = rot·(a×b)（1次の場）
M = sp.Matrix(3, 3, sp.symbols("m0:9", real=True))
A_, B_ = sp.Matrix(sp.symbols("a1:4", real=True)), sp.Matrix(sp.symbols("b1:4", real=True))
XYZ = sp.Matrix([x, y, z])
rot_lin = curl(M * XYZ)
u = sp.Symbol("u")


def seg3(p0, p1):
    P = p0 + u * (p1 - p0)
    return sp.integrate(sp.expand((M * P).dot(p1 - p0)), (u, 0, 1))


O3 = sp.zeros(3, 1)
loop = seg3(O3, A_) + seg3(A_, A_ + B_) + seg3(A_ + B_, B_) + seg3(B_, O3)
check("第1章　傾いた小さな道でも、循環 = 回転と法線の内積 × 面積（1次の場）", zz(loop - rot_lin.dot(A_.cross(B_))))
# 羽根車
b0 = sp.Symbol("beta", real=True)
e1, e2 = sp.Matrix([sp.cos(b0), sp.sin(b0), 0]), sp.Matrix([-sp.sin(b0), sp.cos(b0), 0])


def arm_rate(F, e):
    """小さな腕の向き e の角速度：e に垂直な向きの速さの、e にそった変わり方"""
    J = sp.Matrix(2, 2, lambda i, j: sp.diff(F[i], (x, y)[j]))
    n = sp.Matrix([-e[1], e[0]])
    return sp.simplify((J * sp.Matrix([e[0], e[1]])).dot(n))


check("第1章　岸に垂直な腕は −0.5 rad/s（時計回り）、岸に平行な腕は0", arm_rate(river, sp.Matrix([0, 1, 0])) == -H2 and arm_rate(river, sp.Matrix([1, 0, 0])) == 0)
check("第1章　直角な2本の腕の平均は、十字の向きによらず −0.25 rad/s", zz((arm_rate(river, e1) + arm_rate(river, e2)) / 2 + sp.Rational(1, 4)))
check("第1章　川で十字が 45° 傾くと、どちらの腕も −0.25 rad/s（片方が遅くなった分だけ、もう片方が速い）", all(zz(arm_rate(river, e).subs(b0, pi / 4) + sp.Rational(1, 4)) for e in (e1, e2)))
check("第1章 1周 2π rad は、0.25 rad/s でおよそ 25 秒", round(2 * math.pi / 0.25) == 25)
river_ends = [0.5*y0 for y0 in (.25, .5, .5, .75)]
check("図1.2 4端の流速と平均の角速度", river_ends == [.125,.25,.25,.375] and
      (river_ends[-1]-river_ends[0])/.5/2 == .25)
rigid = sp.Matrix([-y / 2, x / 2, 0])
vort = sp.Matrix([-y / (x**2 + y**2), x / (x**2 + y**2), 0])
spd = lambda F, R: sp.sqrt(F[0] ** 2 + F[1] ** 2).subs({x: R, y: 0})
check("第1章　いっしょに回る流れ：1 m で 0.5 m/s、2 m で 1 m/s、循環 π、面積あたり 1、回転 (0,0,1)", spd(rigid, 1) == H2 and spd(rigid, 2) == 1 and circle_int(rigid, 1) == pi and curl(rigid) == sp.Matrix([0, 0, 1]))
check("第1章　渦の場：1 m で 1 m/s、2 m で 0.5 m/s、軸の外で回転0", spd(vort, 1) == 1 and spd(vort, 2) == H2 and vec0(curl(vort)))
check("第1章　渦の場の循環は半径によらず 2π ≈ 6.3 m²/s", circle_int(vort, 1) == 2 * pi and circle_int(vort, 2) == 2 * pi and round(2 * math.pi, 1) == 6.3)
pt = {x: 2, y: 0}
check("第1章　渦の場で、流れにそう腕は反時計回り、外へ向かう腕は時計回りで、同じ速さ", arm_rate(vort, sp.Matrix([0, 1, 0])).subs(pt) == sp.Rational(1, 4) and arm_rate(vort, sp.Matrix([1, 0, 0])).subs(pt) == -sp.Rational(1, 4))
check("第1章　渦の場でも、直角な2本の腕の平均は、十字の向きによらず0", zz(arm_rate(vort, e1) + arm_rate(vort, e2)))
check("図1.4 (a) の矢印は (−y, x)、(b) は 0.6(−y, x)/(x² + y²)：渦の場の定数倍なので、軸の外の回転は0", vec0(curl(sp.Rational(3, 5) * vort)))

# ── 第2章 ─────────────────────────────────────────
tiles = [sum(square(river, i, j, 1)) for i in range(3) for j in range(3)]
check("第2章・図2.1 タイル9枚の循環はどれも −0.5、合わせて −4.5 m²/s", tiles == [-H2] * 9 and sum(tiles) == -sp.Rational(9, 2))
check("第2章　大きな正方形の縁：循環が0でないのは上の辺だけで −1.5 × 3 = −4.5 m²/s", square(river, 0, 0, 3) == [0, 0, -sp.Rational(9, 2), 0])
check("第2章　円の縁：0.5 × 2π = π、円板 1 × π = π", circle_int(rigid, 1) == pi)
cap = sp.integrate(sp.integrate(sp.cos(th) * sp.sin(th), (th, 0, pi / 2)), (ph, 0, 2 * pi))
area = sp.integrate(sp.integrate(sp.sin(th), (th, 0, pi / 2)), (ph, 0, 2 * pi))
check("第2章　半球の面積は 2π（円板の2倍）、垂直な成分の平均はちょうど半分、合計は π", area == 2 * pi and cap == pi and zz(cap / area - H2))
gen = sp.Matrix([sp.Function("p")(x, y, z), sp.Function("q")(x, y, z), sp.Function("k")(x, y, z)])
check("第2章　回転の発散は、どんな場でも0", zz(div(curl(gen))))
check("第2章 (−y/2, x/2) の回転は 1/2 + 1/2 = 1", curl(rigid)[2] == 1)
areaF = sp.Matrix([-y / 2, x / 2, 0])
rect = [(0, 0), (40, 0), (40, 30), (0, 30)]
parts = [line_int(areaF, rect[i], rect[(i + 1) % 4]) for i in range(4)]
check("第2章・図2.3 40 m × 30 m：下 0、右 600、上 600、左 0、合わせて 1200 m²", parts == [0, 600, 600, 0] and 40 * 30 == 1200)
sh = [(p + 100, q - 70) for p, q in rect]
check("第2章　原点が土地の外にあっても 1200 m²", sum(line_int(areaF, sh[i], sh[(i + 1) % 4]) for i in range(4)) == 1200)
poly = [(0, 0), (5, 1), (6, 4), (3, 3), (1, 5)]
shoe = sp.Rational(sum(poly[i][0] * poly[(i + 1) % 5][1] - poly[(i + 1) % 5][0] * poly[i][1] for i in range(5)), 2)
check("第2章　でこぼこの形（五角形）でも、縁の式は面積に等しい", sum(line_int(areaF, poly[i], poly[(i + 1) % 5]) for i in range(5)) == shoe and shoe > 0)
check("図2.3 赤い細い三角形：右の辺を 5 m 進むと 40 × 5 / 2 = 100 m²（6つで 600 m²）", line_int(areaF, (40, 15), (40, 20)) == 100)

# ── 第3章 ─────────────────────────────────────────
saddle = sp.Matrix([y / 2, x / 2, 0])
two = lambda F: (line_int(F, (0, 0), (1, 0)), line_int(F, (1, 0), (1, 1)), line_int(F, (0, 0), (0, 1)), line_int(F, (0, 1), (1, 1)))
check("第3章・図3.1(a) 川：右→上は 0 + 0 = 0、上→右は 0 + 0.5 = 0.5、差は −0.5（正方形の循環）", two(river) == (0, 0, 0, H2) and 0 - H2 == sum(square(river, 0, 0, 1)))
check("第3章・図3.1(b) (0.5y, 0.5x)：右→上も上→右も 0 + 0.5 = 0.5、回転は0", two(saddle) == (0, H2, 0, H2) and vec0(curl(saddle)))
check("第3章 (0.5y, 0.5x) = −∇φ、φ = −0.5xy", vec0(saddle + grad(-x * y / 2)))
f_ = sp.Function("f")(x, y, z)
check("第3章　勾配の回転は、どんな関数でも0", vec0(curl(grad(f_))))
check("第3章　渦の場は、軸のまわりの角の勾配（大きさは 1/s）", vec0(vort - grad(sp.atan2(y, x))) and zz((vort[0] ** 2 + vort[1] ** 2) - 1 / (x**2 + y**2)))
check("図3.2(b) 穴を囲まない円（中心 (3, 0)、半径 1）では渦の場の循環は0", close(np.trapezoid([(lambda X, Y: (-Y * -math.sin(q) + X * math.cos(q)) / (X * X + Y * Y))(3 + math.cos(q), math.sin(q)) for q in np.linspace(0, 2 * math.pi, 20001)], np.linspace(0, 2 * math.pi, 20001)), 0, 1e-8))
check("図3.3(a) 傾いた平面 z = 0.45x を円にそって1周すると、高さは元に戻る", close(0.45 * 1.25 * math.cos(-math.pi / 2), 0.45 * 1.25 * math.cos(1.5 * math.pi), 1e-12))
check("図3.3(b) らせん階段は 20 段で1周、段の高さ H/20、1周で H", close(20 * (2.8 / 20), 2.8) and close(20 * (360 / 20), 360))
shear = sp.Matrix([0, x, 0])
check("第3章・図3.4 (−y/2, x/2, 0) と (0, x, 0) の回転は、どちらも (0, 0, 1)", curl(rigid) == sp.Matrix([0, 0, 1]) == curl(shear))
check("第3章・図3.4 半径 1 m の円の循環は、どちらも π（流束 1 × π と同じ）", circle_int(rigid, 1) == pi == circle_int(shear, 1))
check("第3章　差 (0, x, 0) − (−y/2, x/2, 0) は、図3.1(b) の場 (y/2, x/2, 0)", shear - rigid == saddle)
R3 = sp.sqrt(x**2 + y**2 + z**2)
inv2 = sp.Matrix([x, y, z]) / R3**3
check("第3章 1点から湧き出す場は、原点の外で発散0、球面から出る量は 4π", zz(div(inv2)) and zz(1 / r**2 * 4 * pi * r**2 - 4 * pi))

# ── 第4章 ─────────────────────────────────────────
Re = 6371.0  # km（地球の平均の半径）
deg = 2 * math.pi * Re / 360
check(f"第4章　緯度1°は 2π × 6371 km ÷ 360 = {deg:.1f} km（約 111 km。読み物第15巻第3章と同じ）", round(deg) == 111)
check(f"第4章　緯度60°の経度1°は、その sin 30° = 1/2 で {deg / 2:.1f} km（約 56 km）", round(deg * math.sin(math.radians(30))) == 56)
check("第4章 1℃ あたりの距離が半分（約 111 km と約 56 km）なら、坂の急さは2倍", close((1 / (deg * math.sin(math.radians(30)))) / (1 / deg), 2))
pos = sp.Matrix([r * sp.sin(th) * sp.cos(ph), r * sp.sin(th) * sp.sin(ph), r * sp.cos(th)])
check("第4章　角をラジアンで測ると、半径 × 角 = 6371 km × 1° は約 111 km", round(Re * math.radians(1)) == 111)
hs = [sp.sqrt(sp.simplify(sum(e**2 for e in sp.diff(pos, q)))) for q in (r, th, ph)]
check("第4章　球座標のスケール因子は 1、r、r sinθ", zz(hs[0] ** 2 - 1) and zz(hs[1] ** 2 - r**2) and zz(hs[2] ** 2 - (r * sp.sin(th)) ** 2))
posc = sp.Matrix([s * sp.cos(ph), s * sp.sin(ph), z])
check("第4章　円筒座標のスケール因子は 1、s、1", [sp.simplify(sum(e**2 for e in sp.diff(posc, q))) for q in (s, ph, z)] == [1, s**2, 1])
check("第4章　球座標でも円筒座標でも、3つの向きはたがいに直角", all(zz(sp.diff(P, p).dot(sp.diff(P, q))) for P, v in ((pos, (r, th, ph)), (posc, (s, ph, z))) for i, p in enumerate(v) for q in v[i + 1:]))
# 球座標の勾配の成分を、具体的な関数で直交座標と比べる
g_ = x * z + y**2
gs = g_.subs({x: pos[0], y: pos[1], z: pos[2]}, simultaneous=True)
ghat = [sp.diff(pos, q) / k for q, k in ((r, 1), (th, r), (ph, r * sp.sin(th)))]
gc = grad(g_).subs({x: pos[0], y: pos[1], z: pos[2]}, simultaneous=True)
check("第4章　勾配の成分は ∂f/∂r、(1/r)∂f/∂θ、(1/(r sinθ))∂f/∂φ（f = xz + y² で確かめ）", zz(gc.dot(ghat[0]) - sp.diff(gs, r)) and zz(gc.dot(ghat[1]) - sp.diff(gs, th) / r) and zz(gc.dot(ghat[2]) - sp.diff(gs, ph) / (r * sp.sin(th))))
S = sp.sqrt(x**2 + y**2)
shat = sp.Matrix([x / S, y / S, 0])
check("第4章・図4.2(a) どこでも同じ速さで外へ流れる場の発散は (1/s)∂(s·1)/∂s = 1/s で、0ではない", zz(div(shat) - 1 / S) and sp.diff(s * 1, s) / s == 1 / s)
check("第4章・図4.2(a) 内側（1 m）と外側（2 m）の弧の長さの比は 2、矢印は2本と4本", 2 / 1 == 4 / 2)
check("第4章・図4.2(b) 渦の場：速さ × 弧の長さは 1 × 1 と 0.5 × 2 で等しい", close(1 * 1, 0.5 * 2))
fr = sp.Function("F")(r)
Fs = sp.Function("F")(s)
check("第4章　球対称な場の発散 (1/r²)∂(r²E_r)/∂r（直交座標と比べる。E_r = r³ と 1/(1+r)）", all(zz(sp.simplify(div(sp.Matrix([x, y, z]) / R3 * q(R3)).subs({x: 1, y: 2, z: 2}) - (sp.diff(r**2 * q(r), r) / r**2).subs(r, 3))) for q in (lambda v: v**3, lambda v: 1 / (1 + v))))
check("第4章　組み立て2：(1/s)∂(s · 1/s)/∂s = 0", sp.diff(s * (1 / s), s) / s == 0)
check("第4章 (rot E)_z = (1/s)∂(sE_φ)/∂s（E_φ = s² で直交座標と比べる）", zz(curl(sp.Matrix([-y * S, x * S, 0]))[2] - (sp.diff(s * s**2, s) / s).subs(s, S)))
check("第4章 1/r の勾配は −1/r²、r² をかけると −1、微分すると0", sp.diff(1 / r, r) == -1 / r**2 and sp.diff(r**2 * sp.diff(1 / r, r), r) == 0)
check("第4章　直交座標で微分しても ∇²(1/r) = 0（r ≠ 0）", zz(lap(1 / R3)))
check("第4章 1/r を r で2回微分すると 2/r³", sp.diff(1 / r, r, 2) == 2 / r**3)
tilt = math.radians(22)
vis = lambda la, lo: math.sin(math.radians(la)) * math.sin(tilt) + math.cos(math.radians(la)) * math.cos(math.radians(lo)) * math.cos(tilt) > 0
check("図4.1 赤い幅（経度 10°〜30°、赤道と緯度60°）は、見えている側にある", all(vis(la, lo) for la in (0, 60) for lo in (10, 20, 30)))
check("図4.1 赤い幅の本当の長さの比は cos 60° = 1/2", close(math.cos(math.radians(60)), 0.5))

# ── 第5章 ─────────────────────────────────────────
fall = (1 + x**2 + y**2 + z**2) ** sp.Rational(-3, 2)
Es, Er = sp.Matrix([x, y, z]) * fall, sp.Matrix([-y, x, 0]) * fall
pot = 1 / sp.sqrt(1 + x**2 + y**2 + z**2)
check("図5.1 左：渦がなく、−∇φ（φ = 1/√(1+r²)）と書け、湧き出しは 3/(1+r²)^(5/2)", vec0(curl(Es)) and vec0(Es + grad(pot)) and zz(div(Es) - 3 * (1 + x**2 + y**2 + z**2) ** sp.Rational(-5, 2)))
check("図5.1 中：湧き出しがなく、rot A（A = (0, 0, 1/√(1+r²))）と書ける", zz(div(Er)) and vec0(Er - curl(sp.Matrix([0, 0, pot]))))
check("図5.1 中：中心のまわりに渦がある（中心で回転の z 成分は 2）", curl(Er)[2].subs({x: 0, y: 0, z: 0}) == 2)
check("図5.1 右：((x−y), (x+y)) × 1/(1+r²)^(3/2) は、平面 z = 0 での2つの和", zz(((Es + Er)[0] - (x - y) * fall).subs(z, 0)) and zz(((Es + Er)[1] - (x + y) * fall).subs(z, 0)))
check("図5.1 どれも遠くで 1/r² くらいに弱まる（r² × 大きさが有限）", sp.limit(r**2 * r * (1 + r**2) ** sp.Rational(-3, 2), r, sp.oo) == 1)
q = sp.Symbol("q", positive=True)
check("第5章　点の湧き出し：場 q/(4πr²) × 球面 4πr² = q、−∂/∂r (q/(4πr)) = q/(4πr²)", zz(q / (4 * pi * r**2) * 4 * pi * r**2 - q) and zz(-sp.diff(q / (4 * pi * r), r) - q / (4 * pi * r**2)))
tot = 3 * sp.Rational(4, 3) * pi
check("第5章　一様に湧き出す球：合計 3 × 4π/3 = 4π m³/s、2 m のところで 0.25 m/s", tot == 4 * pi and tot / (4 * pi * 2**2) == sp.Rational(1, 4))
# 同じ値を、ポテンシャルの式（距離で割って足す）から直接積分して確かめる
n_r, n_c = 400, 400
gr = (np.arange(n_r) + 0.5) / n_r
gc_ = -1 + 2 * (np.arange(n_c) + 0.5) / n_c
RR, CC = np.meshgrid(gr, gc_, indexing="ij")


def phi_ball(d):
    return float((3 / (4 * math.pi) * 2 * math.pi * RR**2 / np.sqrt(RR**2 + d * d - 2 * RR * d * CC)).sum() * (1 / n_r) * (2 / n_c))


check("第5章 φ の式を球の中で数値で積分すると、2 m で 1/2、勾配から場は 0.25 m/s", close(phi_ball(2.0), 0.5, 1e-4) and close(-(phi_ball(2.01) - phi_ball(1.99)) / 0.02, 0.25, 1e-3))
Z = sp.Matrix([sp.Function("Z1")(x, y, z), sp.Function("Z2")(x, y, z), sp.Function("Z3")(x, y, z)])
check("第5章　回転の回転 = 発散の勾配 − ラプラシアン（どんな場でも）", vec0(curl(curl(Z)) - (grad(div(Z)) - sp.Matrix([lap(e) for e in Z]))))
check("第5章　入れかえ：−∇²Z = −∇(div Z) + rot(rot Z)", vec0(-sp.Matrix([lap(e) for e in Z]) + grad(div(Z)) - curl(curl(Z))))
# φ = div Z、A = rot Z の中身：div'(E/|r−r'|) = (div' E)/|r−r'| + E·∇'(1/|r−r'|) で、∇'(1/|r−r'|) = −∇(1/|r−r'|)
q1, q2, q3 = sp.symbols("q1:4", real=True)
inv = 1 / sp.sqrt((x - q1) ** 2 + (y - q2) ** 2 + (z - q3) ** 2)
Eq = [sp.Function(n)(q1, q2, q3) for n in ("G1", "G2", "G3")]
Dq = lambda f, i: sp.diff(f, (q1, q2, q3)[i])
check("第5章 div Z の中身 = 湧き出し ÷ 距離 − 端の分（rot Z も同じ）",
      zz(div([e * inv for e in Eq]) - (sum(Dq(Eq[i], i) for i in range(3)) * inv - sum(Dq(Eq[i] * inv, i) for i in range(3))))
      and all(zz(curl([e * inv for e in Eq])[k] - ((Dq(Eq[(k + 2) % 3], (k + 1) % 3) - Dq(Eq[(k + 1) % 3], (k + 2) % 3)) * inv - (Dq(Eq[(k + 2) % 3] * inv, (k + 1) % 3) - Dq(Eq[(k + 1) % 3] * inv, (k + 2) % 3)))) for k in range(3)))
check("第5章 1/r の中心のラプラシアンの合計は −4π（球面から出る勾配の量 −1/r² × 4πr²）", zz(sp.diff(1 / r, r) * 4 * pi * r**2 + 4 * pi))
# 1/r を (r² + ε²)^(-1/2) でなまらせると、ラプラシアンの合計が −4π のまま中心に集まる
eps = sp.Symbol("epsilon", positive=True)
soft = 1 / sp.sqrt(r**2 + eps**2)
ls = sp.simplify(sp.diff(r**2 * sp.diff(soft, r), r) / r**2)
check("第5章　なまらせた 1/√(r²+ε²) でも、ラプラシアンの合計は −4π", sp.limit(4 * pi * r**2 * sp.diff(soft, r), r, sp.oo) == -4 * pi and zz(ls + 3 * eps**2 / (r**2 + eps**2) ** sp.Rational(5, 2)))
check("第5章　自分のいる場所のまわりの分 ∫0→h 4πr²/r dr = 2πh² は、h を縮めると0", sp.integrate(4 * pi * r, (r, 0, h)) == 2 * pi * h**2)
uni = sp.Matrix([1, 0, 0])
check("第5章　一様な流れ (1 m/s) は、湧き出しも渦も0", div(uni) == 0 and vec0(curl(uni)))
src = [(-0.7, 1.75), (-0.1, 0.75), (0.75, 0.15), (1.3, -0.65)]
P = (2.2, 1.9)
ds = [math.dist(P, k) for k in src]
con = [((P[0] - k[0]) / d**3, (P[1] - k[1]) / d**3) for k, d in zip(src, ds)]
check("図5.2 橙の矢印の長さは 1/距離²。いちばん近い部分の矢印がいちばん長い", all(close(math.hypot(*e), 1 / d**2) for e, d in zip(con, ds)) and max(range(4), key=lambda i: math.hypot(*con[i])) == min(range(4), key=lambda i: ds[i]))
check("図5.2 部分の位置と点が figs.typ と同じ", all(f"({k[0]}, {k[1]})" in FIG for k in src) and "#let Pt = (2.2, 1.9)" in FIG)

point = {x:1, y:0, z:0}
factor = 1/(2*sp.sqrt(2))
check("図5.3 円の右端で接線と法線の成分を合成",
      vec0(Es.subs(point) - sp.Matrix([factor,0,0])) and
      vec0(Er.subs(point) - sp.Matrix([0,factor,0])) and
      vec0((Es+Er).subs(point) - sp.Matrix([factor,factor,0])))

print("すべて合格" if ok_all else "NG があります")
raise SystemExit(0 if ok_all else 1)
