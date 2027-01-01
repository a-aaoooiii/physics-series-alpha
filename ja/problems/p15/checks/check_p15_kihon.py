#!/usr/bin/env python3
"""問題集 第15巻「ベクトル解析Ⅰ」基本1〜10 の検算（甲）。
問題文・解説・確かめ・よくある誤り・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と数値（数値積分、
細かい刻みで追う計算、差分、数え上げ）で確かめる。書式は第1巻と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p15/checks/check_p15_kihon.py"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


def near(a, b, rel=1e-6, abs_=1e-12):
    return abs(float(a) - float(b)) <= max(rel * max(abs(float(a)), abs(float(b))), abs_)


def shown(exact, text):
    """解説に書いた丸めた値 text（文字列。"4.3e3" も可）が、丸める前の値 exact を同じけた数で丸めたものか"""
    t = Decimal(text)
    v = Decimal(repr(float(sp.N(sp.sympify(exact), 17))))
    q = Decimal(1).scaleb(t.as_tuple().exponent)
    return v.quantize(q, rounding=ROUND_HALF_UP) == t


x, y, z = sp.symbols("x y z", real=True)
r, s, a, h, R, B, k, K, d = sp.symbols("r s a h R B k K d", positive=True)
phi, th = sp.symbols("phi theta", real=True)
XYZ = (x, y, z)


def V(*c):
    return sp.Matrix(c)


def div(A):
    return sum(sp.diff(A[i], XYZ[i]) for i in range(3))


def lap(f):
    return sum(sp.diff(f, q, 2) for q in XYZ)


# ── 基本1　転がる車輪の、速度の場 ─────────────────────────
om, Rw = sp.symbols("omega R_w", positive=True)
Vc = om * Rw
v1 = V(Vc + om * y, -om * x, 0)
at = lambda p: v1.subs({x: p[0], y: p[1]}, simultaneous=True)
vals = [at(p) for p in ((0, 0), (0, Rw), (Rw, 0), (0, -Rw))]
check("基本1(1) O (V,0,0)、A (2V,0,0)、B (V,−V,0)、P 0", vals == [V(Vc, 0, 0), V(2 * Vc, 0, 0), V(Vc, -Vc, 0), V(0, 0, 0)])
check("基本1(1) 大きさ V、2V、√2V、0", all(zero(sp.sqrt(w.dot(w)) - m) for w, m in zip(vals, (Vc, 2 * Vc, sp.sqrt(2) * Vc, 0))))
# 問題文の式そのもの：角 0 から時計回りに回る点の位置を時刻で微分
t = sp.symbols("t", real=True)
q0, b0 = sp.symbols("q0 b0", real=True)
pos = V(Vc * t + q0 * sp.cos(b0 - om * t), q0 * sp.sin(b0 - om * t), 0)
vel = pos.diff(t).subs(t, 0)
check("基本1 問題文の v = (V + ωy, −ωx, 0) は、すべらずに転がる車輪の点の速度", sp.simplify(vel - v1.subs({x: q0 * sp.cos(b0), y: q0 * sp.sin(b0)}, simultaneous=True)) == sp.zeros(3, 1))
check("基本1(2) v = ω(y+R, −x, 0)", sp.simplify(v1 - om * V(y + Rw, -x, 0)) == sp.zeros(3, 1))
check("基本1(2) 速度が0の点は P だけ", sp.solve([v1[0], v1[1]], [x, y], dict=True) == [{x: 0, y: -Rw}])
check("基本1(2) 速さ = ω × P からの距離", zero(v1.dot(v1) - om**2 * (x**2 + (y + Rw)**2)))
ell = sp.symbols("ell", positive=True)
circ = V(ell * sp.sin(phi), -Rw + ell * sp.cos(phi), 0)
check("基本1(2) 円の接線ベクトル × ω = その点の v（時計回り）", sp.simplify(circ.diff(phi) * om - v1.subs({x: circ[0], y: circ[1]}, simultaneous=True)) == sp.zeros(3, 1))
# ふちの印：速度の場（時間とともに右へずれる）を数値で追う（R = ω = 1、はじめ接点）
sol = solve_ivp(lambda tt, u: [1 + u[1], -(u[0] - tt)], (0, 2 * math.pi), [0.0, -1.0 + 0.0], rtol=1e-11, atol=1e-12, dense_output=True)
ts = np.linspace(0, 2 * math.pi, 4001)
trk = sol.sol(ts)
check("基本1(3) 数値：1周で右へ 2πR、床からの高さは最大 2R", near(trk[0, -1] - trk[0, 0], 2 * math.pi, rel=1e-7) and near(max(trk[1]) + 1, 2, rel=1e-6))
check("基本1(3) 2π ≈ 6.3", shown(2 * sp.pi, "6.3"))
xq = sp.symbols("xq", real=True)
cut = sp.solve(sp.Eq(xq**2 + 0**2, 2**2), xq)   # R = 1：中心が床の上、最高 2R の円が、床と交わる点
check("基本1(3) P を中心とし、いちばん高いところが 2R の円なら、床に着く2点のあいだは 4R で、2πR と合わない", max(cut) - min(cut) == 4 and abs(trk[0, -1] - trk[0, 0] - 4) > 2)
check("基本1(3) 図3の式 (t − sin t, 1 − cos t) が追った通り道と一致", max(abs(trk[0] - (ts - np.sin(ts)))) < 1e-7 and max(abs(trk[1] + 1 - (1 - np.cos(ts)))) < 1e-7)
check("基本1 確かめ 進まずに回るだけなら (ωy, −ωx, 0) で、O が速度0", sp.simplify(v1 - V(Vc, 0, 0) - V(om * y, -om * x, 0)) == sp.zeros(3, 1))
check("基本1 確かめ P からの距離 2R、√2R、R、B で v と (R,R,0) は直角", V(Vc, -Vc, 0).dot(V(Rw, Rw, 0)) == 0 and zero(sp.sqrt(Rw**2 + Rw**2) - sp.sqrt(2) * Rw))
# もう一歩：上端での通り道の曲がりの半径（サイクロイドの曲率）
xc, yc = t - sp.sin(t), 1 - sp.cos(t)
curv = (sp.diff(xc, t) * sp.diff(yc, t, 2) - sp.diff(yc, t) * sp.diff(xc, t, 2)) / (sp.diff(xc, t)**2 + sp.diff(yc, t)**2) ** sp.Rational(3, 2)
check("基本1 もう一歩 上端での曲がりの半径 4R（流線の円 2R の2倍）", abs(1 / curv.subs(t, sp.pi)) == 4)
check("基本1 図2 流線の円がふちと交わる角 cos q = ℓ/(2R)", zero((sp.sin(phi) * 2 * sp.cos(phi))**2 + (-1 + 2 * sp.cos(phi)**2)**2 - 1))

# ── 基本2　日なたの家が受ける光 ───────────────────────────
F_ = sp.Rational
dl = V(-F_(4, 5), 0, -F_(3, 5))


def tri_vec(p, q, w):
    """三角形の面積ベクトル"""
    return (V(*q) - V(*p)).cross(V(*w) - V(*p)) / 2


def quad_vec(p, q, w, u):
    return tri_vec(p, q, w) + tri_vec(p, w, u)


check("基本2 d は大きさ1", dl.dot(dl) == 1)
# 頂点の座標から面積ベクトル（外向き）を作り、法線の式を使わずに流束を出す
E_roof = quad_vec((8, 0, 3), (8, 10, 3), (4, 10, 6), (4, 0, 6))
W_roof = quad_vec((0, 0, 3), (4, 0, 6), (4, 10, 6), (0, 10, 3))
E_wall = quad_vec((8, 0, 0), (8, 10, 0), (8, 10, 3), (8, 0, 3))
W_wall = quad_vec((0, 0, 0), (0, 0, 3), (0, 10, 3), (0, 10, 0))
floor = quad_vec((0, 0, 0), (0, 10, 0), (8, 10, 0), (8, 0, 0))
S_wall = quad_vec((0, 0, 0), (8, 0, 0), (8, 0, 3), (0, 0, 3)) + tri_vec((0, 0, 3), (8, 0, 3), (4, 0, 6))
N_wall = -S_wall
check("基本2 閉じた面の面積ベクトルの和は0（向きがどれも外向き）", E_roof + W_roof + E_wall + W_wall + floor + S_wall + N_wall == sp.zeros(3, 1))
check("基本2(1) 屋根の法線 (3/5,0,4/5)、面積 50 m²", E_roof == 50 * V(F_(3, 5), 0, F_(4, 5)) and W_roof == 50 * V(-F_(3, 5), 0, F_(4, 5)))
fl = [dl.dot(A) for A in (E_roof, W_roof, E_wall, W_wall, floor, S_wall, N_wall)]
check("基本2(1) 流束÷I：−48、0、−24、+24、+48、0、0（m²）、正味0", fl == [-48, 0, -24, 24, 48, 0, 0] and sum(fl) == 0)
check("基本2(2) 受ける光 72 × 1000 = 7.2×10⁴ J/s = 72 kW", (48 + 24) * 1000 == 72000)
shadow = lambda X, Z: X + dl[0] * Z / (-dl[2])
check("基本2(2) てっぺんの影も軒の影も x = −4 m", shadow(4, 6) == -4 and shadow(0, 3) == -4)
check("基本2(2) 日光の当たらない地面 12 × 10 = 120 m²、×3/5 = 72 m²", (8 - shadow(4, 6)) * 10 == 120 and F_(3, 5) * 120 == 72)
check("基本2(3) 高さ 3 m の長方形（上向き）の流束 −48", dl.dot(V(0, 0, 80)) == -48)


def dome_flux(fx, n=400):
    """高さ 3 + f(x,y)（縁で f = 0）の屋根の符号つきの流束÷I。fx は ∂f/∂x"""
    X = (np.arange(n) + 0.5) * 8 / n
    Y = (np.arange(n) + 0.5) * 10 / n
    XX, YY = np.meshgrid(X, Y, indexing="ij")
    return float(np.sum(0.8 * fx(XX, YY) - 0.6) * (8 / n) * (10 / n))   # n dS = (−f_x, −f_y, 1) dx dy、d·n dS


check("基本2(3) まるい屋根 f = 4 sin(πx/8) sin(πy/10) でも合計 −48", near(dome_flux(lambda X, Y: 4 * math.pi / 8 * np.cos(math.pi * X / 8) * np.sin(math.pi * Y / 10)), -48, rel=1e-6))
up = V(0, 0, -1)
check("基本2 確かめ 太陽が真上：屋根 −40 ずつ、壁0、床 +80、正味0", [up.dot(A) for A in (E_roof, W_roof, E_wall, W_wall, floor)] == [-40, -40, 0, 0, 80])
check("基本2 誤り 屋根と壁の面積の合計なら 80 m² → 80 kW", 50 + 30 == 80)
E9 = quad_vec((8, 0, 3), (8, 10, 3), (4, 10, 9), (4, 0, 9))
W9 = quad_vec((0, 0, 3), (4, 0, 9), (4, 10, 9), (0, 10, 3))
check("基本2 誤り てっぺん 9 m：東の屋根 −72、西の屋根 +24、合計 −48、受ける光 96 m²", dl.dot(E9) == -72 and dl.dot(W9) == 24 and 72 + 24 == 96)
check("基本2 誤り その影は −8 m までのび、16×10×3/5 = 96 と合う", shadow(4, 9) == -8 and F_(3, 5) * 16 * 10 == 96)

# ── 基本3　ふくらむ生地の箱 ──────────────────────────────
al, be, ga, dt = sp.symbols("alpha beta gamma dt", real=True)
v3 = V(al * x, be * y, ga * z)
check("基本3(1) div v = α+β+γ", zero(div(v3) - (al + be + ga)))
vol = sp.exp(al * dt) * sp.exp(be * dt) * sp.exp(ga * dt)   # 正確な体積の倍率
check("基本3(1) 体積の倍率 = 1 + (α+β+γ)Δt（Δt について1次）", zero(sp.series(vol, dt, 0, 2).removeO() - (1 + (al + be + ga) * dt)))
check("基本3(2) α = β = 0.050 /s", sp.solve(sp.Eq(2 * al - F_(1, 10), 0), al) == [F_(1, 20)])
T3 = solve_ivp(lambda _, u: [-0.10 * u[0], 0.05 * u[1]], (0, 10), [1, 1], rtol=1e-11, atol=1e-13, dense_output=True)
th_ = math.log(2) / 0.10
check("基本3(2) 数値で追って、6.9 s で厚さ 1/2、横は √2 = 1.41 倍", near(T3.sol(th_)[0], 0.5) and near(T3.sol(th_)[1], math.sqrt(2)) and shown(th_, "6.9") and shown(math.sqrt(2), "1.41") and shown(0.69 / 0.10, "6.9"))
check("基本3 与えた値 ln 2 = 0.69、2^(1/3) = 1.26", shown(sp.log(2), "0.69") and shown(2 ** F_(1, 3), "1.26"))
t3 = math.log(2) / 2.3e-4
check("基本3(3) 2倍まで 3.0×10³ s（50分）", shown(t3, "3.0e3") and shown(0.69 / 2.3e-4, "3.0e3") and shown(t3 / 60, "50"))
check("基本3 確かめ 指数 0.69/3 = 0.23、e^0.23 ≈ 1.26", near(0.69 / 3, 0.23) and shown(math.exp(0.23), "1.26"))
check("基本3 誤り 横も 0.10 /s なら div v = 0.10 /s、6.9 s 後の体積2倍", near(0.1 + 0.1 - 0.1, 0.1) and near(math.exp(0.10 * th_), 2))
check("基本3 誤り 比例なら 1/(2.3e-4) ≈ 4.3×10³ s（約72分）、答えの約1.4倍", shown(1 / 2.3e-4, "4.3e3") and shown(1 / 2.3e-4 / 60, "72") and shown(1 / 2.3e-4 / t3, "1.4"))

# ── 基本4　錐の体積に 1/3 がつくわけ ───────────────────────
rv = V(x, y, z)
check("基本4(1) div r = 3", div(rv) == 3)
# (2) 勝手な形の底面（縁 ρ(φ)）の錐：側面の r·n dS は、縁の点 p(φ) と r = λp から λ p·(p × p') = 0
rho_ = 1 + F_(1, 5) * sp.cos(2 * phi) + F_(1, 7) * sp.sin(3 * phi)
p4 = V(rho_ * sp.cos(phi) + F_(1, 3), rho_ * sp.sin(phi), h)
lam = sp.symbols("lam", positive=True)
side = lam * p4
check("基本4(2) 側面で r·(r_λ × r_φ) = 0（底面が勝手な形でも）", zero(side.dot(side.diff(lam).cross(side.diff(phi)))))
Barea = float(sp.integrate(sp.expand(rho_**2 / 2), (phi, 0, 2 * sp.pi)))
rng = np.random.default_rng(15)
n4 = 2_000_000
hh = 1.7
P = rng.uniform([-1.6, -1.8, 0], [2.2, 1.8, hh], (n4, 3))
lamv = P[:, 2] / hh
X4, Y4 = P[:, 0] / lamv - 1 / 3, P[:, 1] / lamv
ang = np.arctan2(Y4, X4)
inside = np.hypot(X4, Y4) < 1 + 0.2 * np.cos(2 * ang) + np.sin(3 * ang) / 7
mc = inside.mean() * 3.8 * 3.6 * hh
check("基本4(2) 抜き取りで数えた体積 %.4f が Bh/3 = %.4f と 0.5%% 以内で一致" % (mc, Barea * hh / 3), near(mc, Barea * hh / 3, rel=5e-3))
rho = sp.symbols("rho", positive=True)
check("基本4(3) 立方体 S0 = 24ρ²、ρS0/3 = 8ρ³ = (2ρ)³", zero(rho * 6 * (2 * rho)**2 / 3 - (2 * rho)**3) and 6 * 2**2 == 24)
e_ = sp.symbols("e_", positive=True)
check("基本4(3) 別の立体：正四面体でも V = ρS0/3", zero(sp.sqrt(2) / 12 * e_**3 - (sp.sqrt(6) / 12 * e_) * (sp.sqrt(3) * e_**2) / 3))
b_, c_ = sp.symbols("b_ c_", positive=True)
A2 = V(x, y, 0)
check("基本4(4) div (x,y,0) = 2", div(A2) == 2)
# 三角形の頂点 (0,0)、(h, u)、(h, u+b)：底辺は x = h の上
u_ = sp.symbols("u_", real=True)
prism = quad_vec((h, u_, 0), (h, u_ + b_, 0), (h, u_ + b_, c_), (h, u_, c_))
side1 = V(h, u_, 0).cross(V(0, 0, 1))
check("基本4(4) 底辺の上の側面 h×bc、原点を通る側面は0、面積 bh/2", zero(V(h, 0, 0).dot(prism) - h * b_ * c_) and zero(V(h, u_, 0).dot(side1)) and zero(tri_vec((0, 0, 0), (h, u_, 0), (h, u_ + b_, 0))[2] - b_ * h / 2))
check("基本4 確かめ 球：ρ·4πρ²/3 = 4πρ³/3、四角錐6つ 6·4ρ³/3 = 8ρ³", zero(rho * 4 * sp.pi * rho**2 / 3 - 4 * sp.pi * rho**3 / 3) and zero(6 * (4 * rho**2 * rho / 3) - 8 * rho**3))
wrong = sp.integrate(sp.sqrt(s**2 + 1) * 2 * sp.pi * s, (s, 0, 1)) / 3
check("基本4 誤り 底面で |r| を足すと、体積が約1.2倍（円錐 h = 半径 = 1）", shown(wrong / (sp.pi / 3), "1.2") and near(math.hypot(1, 1), math.sqrt(2)))
cube = {"x=2": 2, "x=1": -1, "y=1": 1, "y=0": 0, "z=1": 1, "z=0": 0}
direct = {"x=2": quad(lambda q: 2, 0, 1)[0], "x=1": -quad(lambda q: 1, 0, 1)[0], "y=1": 1.0, "y=0": 0.0, "z=1": 1.0, "z=0": 0.0}
check("基本4 誤り 原点の外の立方体：2−1+1+1 = 3 → V = 1、符号をまちがえると 5/3", all(near(cube[q], direct[q]) for q in cube) and F_(sum(cube.values()), 3) == 1 and F_(2 + 1 + 1 + 1, 3) == F_(5, 3))

# ── 基本5　斜めに切った管の口 ─────────────────────────────
r5 = V(s * sp.cos(phi), s * sp.sin(phi), k * s * sp.cos(phi))
cr = sp.simplify(r5.diff(s).cross(r5.diff(phi)))
check("基本5(1) r_s × r_φ = (−ks, 0, s)", sp.simplify(cr - V(-k * s, 0, s)) == sp.zeros(3, 1))
area5 = sp.integrate(s * sp.sqrt(1 + k**2), (s, 0, a)) * 2 * sp.pi
check("基本5(1) 面積 πa²√(1+k²) = 楕円 π·a·a√(1+k²)", zero(area5 - sp.pi * a * sp.sqrt(a**2 + (k * a)**2)))
v0 = sp.symbols("v0", positive=True)
flow5 = sp.integrate(sp.integrate(sp.expand(v0 * (1 - s**2 / a**2) * cr[2]), (s, 0, a)), (phi, 0, 2 * sp.pi))
check("基本5(2) 流束 πa²v0/2（k が入らない）", zero(flow5 - sp.pi * a**2 * v0 / 2) and not flow5.has(k))
# 数値：k = √3、a = 1、v0 = 1 の切り口を、斜めの面の上の小さな長方形に分けて、垂直な成分 × 面積を足す
kk = math.sqrt(3)
nn_ = np.array([-kk, 0, 1]) / 2
g = 1500
U = (np.arange(g) + 0.5) / g * 4 - 2         # 斜面にそった座標（長さ）
W_ = (np.arange(g) + 0.5) / g * 2 - 1        # y
UU, WW = np.meshgrid(U, W_, indexing="ij")
s2 = (UU / 2)**2 + WW**2                    # x = u/2
cell = (4 / g) * (2 / g)
check("基本5(3) 数値：k = √3 の口の面積は2π、流束は π/2", near(np.sum(s2 < 1) * cell, 2 * math.pi, rel=2e-3) and near(np.sum(np.where(s2 < 1, (1 - s2) * nn_[2], 0)) * cell, math.pi / 2, rel=2e-3))
check("基本5(3) k = √3：√(1+k²) = 2、垂直な成分は 1/2、角 60°", sp.sqrt(1 + 3) == 2 and nn_[2] == 0.5 and sp.acos(F_(1, 2)) == sp.pi / 3)
check("基本5 確かめ k = 0 で πa²", zero(area5.subs(k, 0) - sp.pi * a**2))
check("基本5 確かめ div v = 0", zero(div(V(0, 0, v0 * (1 - (x**2 + y**2) / a**2)))))
check("基本5 誤り 速さ×面積：πa²v0√(1+k²)/2、k = √3 で2倍", zero(sp.integrate(v0 * (1 - s**2 / a**2) * s * sp.sqrt(1 + k**2), (s, 0, a)) * 2 * sp.pi - sp.pi * a**2 * v0 * sp.sqrt(1 + k**2) / 2))
ff = sp.Function("f")(s, phi)
rg = V(s * sp.cos(phi), s * sp.sin(phi), ff)
check("基本5 もう一歩 口が z = f(s,φ) でも外積の z 成分は s、平均の速さ v0/2", zero(rg.diff(s).cross(rg.diff(phi))[2] - s) and zero(flow5 / (sp.pi * a**2) - v0 / 2))

# ── 基本6　流束のグラフから、湧き出しを読む ─────────────────────
def Fnum(q):   # a = K = 1
    return 4 * math.pi * (0 if q < 1 else q - 1 if q < 2 else 1 if q < 3 else 4 - q if q < 4 else 0)


f6 = {"a-2a": K * (r - a) / r**2, "2a-3a": K * a / r**2, "3a-4a": K * (4 * a - r) / r**2}


def cart_div(f, val):
    """デカルト座標で f(r) r̂ の発散を直接計算して、点 (0.3, −0.5, …) で比べる"""
    rr = sp.sqrt(x**2 + y**2 + z**2)
    g_ = f.subs({K: 1, a: 1}).subs(r, rr)
    zz = math.sqrt(val**2 - 0.3**2 - 0.5**2)
    return float(div(V(g_ * x / rr, g_ * y / rr, g_ * z / rr)).subs({x: 0.3, y: -0.5, z: zz}))


check("基本6(2) 発散 K/r²、0、−K/r²（デカルト座標の直接計算）", near(cart_div(f6["a-2a"], 1.6), 1 / 1.6**2, rel=1e-9) and abs(cart_div(f6["2a-3a"], 2.4)) < 1e-12 and near(cart_div(f6["3a-4a"], 3.3), -1 / 3.3**2, rel=1e-9))
check("基本6(2) 湧き出しの合計 4πKa、吸い込みの合計 −4πKa", near(quad(lambda q: 1 / q**2 * 4 * math.pi * q**2, 1, 2)[0], 4 * math.pi) and near(quad(lambda q: -4 * math.pi, 3, 4)[0], -4 * math.pi))
check("基本6(3) f(2a) = K/(4a)、f(3a) = K/(9a)（左右の式で一致）", all(zero(f6[p].subs(r, q * a) - w) for p, q, w in (("a-2a", 2, K / (4 * a)), ("2a-3a", 2, K / (4 * a)), ("2a-3a", 3, K / (9 * a)), ("3a-4a", 3, K / (9 * a)))))
check("基本6(3) f' = K(2a − r)/r³（a < r < 2a）", zero(sp.diff(f6["a-2a"], r) - K * (2 * a - r) / r**3))
gr = np.linspace(0.01, 6, 60000)
fv = np.array([Fnum(q) / (4 * math.pi * q * q) for q in gr])
check("基本6(3) 数値：f が最大になるのは r = 2a、値 K/(4a)", near(gr[fv.argmax()], 2, rel=1e-3) and near(fv.max(), 0.25, rel=1e-5))
check("基本6 確かめ F(5a) = 0、F(2.5a) = 4πKa", Fnum(5) == 0 and near(Fnum(2.5), 4 * math.pi))
Fpt = lambda q: 4 * math.pi - quad(lambda u: 4 * math.pi, 3, min(max(q, 3), 4))[0]   # 湧き出しを原点に縮め、吸い込み −K/r² は 3a〜4a のまま（a = K = 1）
check("基本6 もう一歩 湧き出しだけを原点に縮めると、F = 4πKa（f = Ka/r²）なのは r < 3a。r > 4a では0", all(near(Fpt(q), 4 * math.pi) for q in (0.01, 1.0, 2.99)) and near(Fpt(3.5), 2 * math.pi) and abs(Fpt(5)) < 1e-9)
check("基本6 誤り f(3a) を K/(4a) とすると流束は 9πKa", zero(4 * sp.pi * (3 * a)**2 * K / (4 * a) - 9 * sp.pi * K * a))

# ── 基本7　円板に届く光 ─────────────────────────────────
frac = lambda A_, D_: (1 - D_ / math.hypot(A_, D_)) / 2
th0 = sp.symbols("theta_0", positive=True)
check("基本7(2) 帽子の面積 2πR²(1 − cosθ0)", zero(sp.integrate(R**2 * sp.sin(th), (th, 0, th0)) * 2 * sp.pi - 2 * sp.pi * R**2 * (1 - sp.cos(th0))))
check("基本7(3) 円板の上の積分 = (1/2)(1 − d/√(a²+d²))", all(near(quad(lambda q: D_ / 2 * q / (q * q + D_ * D_)**1.5, 0, A_)[0], frac(A_, D_), rel=1e-9) for A_, D_ in ((30, 40), (1, 5), (7, 2))))
check("基本7(3) (s²+d²)^(−1/2) の導関数は −s(s²+d²)^(−3/2)", zero(sp.diff((s**2 + d**2) ** F_(-1, 2), s) + s * (s**2 + d**2) ** F_(-3, 2)))
nr = 4_000_000
w7 = rng.normal(size=(nr, 3))
w7 /= np.linalg.norm(w7, axis=1)[:, None]
hit = np.mean((w7[:, 2] > 0) & (np.hypot(w7[:, 0], w7[:, 1]) * 40 < 30 * w7[:, 2]))
check("基本7(4) a = 30、d = 40：0.10（向きを抜き取って数えた割合 %.4f）" % hit, near(frac(30, 40), 0.10, rel=1e-12) and abs(hit - 0.10) < 1e-3)
fr = (1 - d / sp.sqrt(a**2 + d**2)) / 2
check("基本7(4) d → 0 で 1/2", sp.limit(fr, d, 0) == F_(1, 2))
eps = sp.symbols("eps", positive=True)
check("基本7 確かめ d ≫ a で a²/(4d²)（a/d について2次まで）= πa²/(4πd²)", zero(sp.series(fr.subs(a, eps * d), eps, 0, 4).removeO() - eps**2 / 4))
check("基本7 確かめ 近似の式 900/6400 ≈ 0.14（正しい値 0.10 より大きい）", shown(F_(900, 6400), "0.14") and near(30**2 / (4 * 40**2), 900 / 6400))
check("基本7 誤り d/r をかけ忘れると (1/4)ln(1+a²/d²)、d → 0 で無限大", near(quad(lambda q: 0.5 * q / (q * q + 1600), 0, 30)[0], 0.25 * math.log(1 + 900 / 1600), rel=1e-9) and sp.limit(sp.log(1 + a**2 / d**2) / 4, d, 0) == sp.oo and sp.limit(a**2 / (4 * d**2), d, 0) == sp.oo)
check("基本7 図1 a : d : R = 1.8 : 2.4 : 3.0", near(math.hypot(1.8, 2.4), 3.0))

# ── 基本8　球対称な調和関数を、すべて見つける ───────────────────
fr8 = sp.exp(-r) * r**2 + sp.sin(r)
rr = sp.sqrt(x**2 + y**2 + z**2)
pt = {x: 0.3, y: -0.7, z: 1.1}
rv_ = float(rr.subs(pt))
g8 = fr8.subs(r, rr)
check("基本8(1) ∇f = f'(r) r̂（試しの関数で、デカルト座標と比べる）", all(near(sp.diff(g8, q).subs(pt), float(sp.diff(fr8, r).subs(r, rv_)) * pt[q] / rv_, rel=1e-9) for q in XYZ))
check("基本8(1) ∇²f = (1/r²)(r²f')'", near(lap(g8).subs(pt), (sp.diff(r**2 * sp.diff(fr8, r), r) / r**2).subs(r, rv_), rel=1e-9))
fF = sp.Function("f")
A_, B_ = sp.symbols("A_ B_", real=True)
C1, C2 = sp.symbols("C1 C2")
s1 = sp.dsolve(sp.diff(r**2 * sp.diff(fF(r), r), r), fF(r)).rhs
s2_ = sp.dsolve(sp.diff(s * sp.diff(fF(s), s), s), fF(s)).rhs
check("基本8(2) r だけなら A + B/r、s だけなら A + B ln s、z だけなら A + Bz（微分方程式を解いて）", zero(s1 - (C1 + C2 / r)) and zero(sp.expand_log(s2_) - (C1 + C2 * sp.log(s))) and zero(sp.dsolve(sp.diff(fF(z), z, 2), fF(z)).rhs - (C1 + C2 * z)))
ss = sp.sqrt(x**2 + y**2)
check("基本8(2) 1/r と ln s はデカルト座標でも調和", zero(lap(1 / rr)) and zero(lap(sp.log(ss))))
Tp = lambda q: 2 - q
Tc = lambda q: math.log(2 / q) / math.log(2)
Tsph = lambda q: 2 / q - 1
check("基本8(3) どれも内側で1、外側で0", all(near(T(1), 1) and abs(T(2)) < 1e-12 for T in (Tp, Tc, Tsph)))
check("基本8(3) まん中：0.5、0.42、1/3（与えた値 0.29/0.69 でも 0.42）", Tp(1.5) == 0.5 and shown(Tc(1.5), "0.42") and shown(0.29 / 0.69, "0.42") and near(Tsph(1.5), 1 / 3) and shown(math.log(4 / 3), "0.29"))


def relax(m, n=400):
    """(1/q^m)(q^m T')' = 0 を差分で解く（m = 0, 1, 2 が平ら・円筒・球）"""
    q = np.linspace(1, 2, n + 1)
    M = np.zeros((n + 1, n + 1))
    M[0, 0] = M[n, n] = 1
    for i in range(1, n):
        lo, hi = ((q[i] + q[i - 1]) / 2)**m, ((q[i] + q[i + 1]) / 2)**m
        M[i, i - 1], M[i, i], M[i, i + 1] = lo, -(lo + hi), hi
    b = np.zeros(n + 1)
    b[0] = 1
    return np.linalg.solve(M, b)[n // 2]


check("基本8(3) 差分で解いた温度とも一致", near(relax(0), 0.5) and near(relax(1), Tc(1.5), rel=1e-5) and near(relax(2), 1 / 3, rel=1e-5))
Rb = sp.symbols("R_b", positive=True)
Tgen = (1 / r - 1 / (Rb + a)) / (1 / Rb - 1 / (Rb + a))
mid = sp.simplify(Tgen.subs(r, Rb + a / 2))
check("基本8 確かめ 内側の半径 R：まん中は R/(2R+a)、R = a で 1/3、R → ∞ で 1/2", zero(mid - Rb / (2 * Rb + a)) and mid.subs(Rb, a) == F_(1, 3) and sp.limit(mid, Rb, sp.oo) == F_(1, 2))
check("基本8 確かめ 傾き：球 −2/a と −1/(2a)（比4）、円筒の比2", zero(sp.diff(2 * a / r - 1, r).subs(r, a) + 2 / a) and zero(sp.diff(2 * a / r - 1, r).subs(r, 2 * a) + 1 / (2 * a)) and zero(sp.diff(sp.log(2 * a / s), s).subs(s, a) / sp.diff(sp.log(2 * a / s), s).subs(s, 2 * a) - 2))
check("基本8 誤り f = r の発散は 2/r（0でない）", zero(lap(rr) - 2 / rr))
check("基本8 誤り 円筒に A + B/s：まん中 1/3、傾き×面積 ∝ 1/s", near(Tsph(1.5), 1 / 3) and zero(sp.diff(1 / s, s) * s + 1 / s))
check("基本8 もう一歩 (1/r)(rf)'' = f'' + 2f'/r", zero(sp.diff(r * fF(r), r, 2) / r - sp.diff(fF(r), r, 2) - 2 * sp.diff(fF(r), r) / r) and zero(sp.diff(r**2 * sp.diff(fF(r), r), r) / r**2 - sp.diff(fF(r), r, 2) - 2 * sp.diff(fF(r), r) / r))

# ── 基本9　車の列の、最後尾の速さ ──────────────────────────
check("基本9(1) 20 × 60 = 1200 台/h", 20 * 60 == 1200)
W9_ = sp.symbols("W", positive=True)
check("基本9(2) 120W − 20W = 1200 → W = 12 km/h、5分で 1.0 km", sp.solve(sp.Eq(120 * W9_ - 20 * W9_, 1200), W9_) == [12] and F_(12, 12) == 1)
check("基本9(2) 5分に来た車 100台 + はじめからの20台 = 120台", F_(1200, 12) + 20 * 1 == 120 * 1)
# 車を1台ずつ追う：来る車は 0.05 km おき、60 km/h。前の車の 1/120 km 後ろで止まる
gap_in, gap_q, spd = 1 / 20, 1 / 120, 60.0
tails, times = [], []
for n in range(1, 1201):
    stop = -n * gap_q                    # 列の n 台目が止まる位置
    start = -(n - 1) * gap_in - gap_in   # 時刻0の位置
    times.append((stop - start) / spd)
    tails.append(stop)
slope = np.polyfit(times, tails, 1)[0]
check("基本9(2) 車を1台ずつ追うと、最後尾の速度 %.3f km/h（−12）" % slope, near(slope, -12, rel=1e-9))
rho9 = sp.exp(-(x - 3 * t)**2)
j9 = 3 * rho9
check("基本9(3) 連続の式（形を変えずに動く密度で、区間の数の変化と出入りを数値で比べる）", all(near((quad(lambda q: math.exp(-(q - 3 * (tt + 1e-5))**2), x1, x1 + 0.4)[0] - quad(lambda q: math.exp(-(q - 3 * (tt - 1e-5))**2), x1, x1 + 0.4)[0]) / 2e-5,
      3 * (math.exp(-(x1 - 3 * tt)**2) - math.exp(-(x1 + 0.4 - 3 * tt)**2)), rel=1e-5) for tt, x1 in ((0.1, 0.0), (0.2, 1.0))) and zero(sp.diff(rho9, t) + sp.diff(j9, x)))
r1 = sp.symbols("rho_1", positive=True)
Wg = 60 * r1 / (120 - r1)
check("基本9 確かめ W = 60ρ1/(120 − ρ1)：ρ1 = 20 で 12、ρ1 → 0 で 0", Wg.subs(r1, 20) == 12 and sp.limit(Wg, r1, 0) == 0 and zero(Wg * (120 - r1) - 60 * r1))
check("基本9 確かめ 72 km/h × 20 = 1440 = 120 × 12", (60 + 12) * 20 == 1440 == 120 * 12)
check("基本9 誤り 1200/120 = 10 km/h：5分で 0.83 km、来た100台で埋まり、約17台が余る", 1200 / 120 == 10 and shown(10 / 12, "0.83") and near(120 * 10 / 12, 100) and shown(20 * 10 / 12, "17"))
check("基本9 もう一歩 (0 − 1200)/(120 − 20) = −12", F_(0 - 1200, 120 - 20) == -12)

# ── 基本10　温度の山 ───────────────────────────────────
sg, Am, Dd = sp.symbols("sigma A_m D", positive=True)
T10 = Am * sp.exp(-x**2 / (2 * sg**2))
Ex = sp.exp(-x**2 / (2 * sg**2))
check("基本10(1) ∂T/∂x = −(Ax/σ²)E、∂²T/∂x² = A(x²−σ²)E/σ⁴", zero(sp.diff(T10, x) + Am * x / sg**2 * Ex) and zero(sp.diff(T10, x, 2) - Am * (x**2 - sg**2) / sg**4 * Ex))
gx = np.linspace(-5, 5, 200001)
flux = gx * np.exp(-gx**2 / 2)
rate = np.gradient(np.gradient(np.exp(-gx**2 / 2), gx), gx)
check("基本10(1) 数値：流れが最強なのは ±σ", near(gx[flux.argmax()], 1, rel=1e-3) and near(gx[flux.argmin()], -1, rel=1e-3))
check("基本10(1) 数値：|x| < σ で下がり、|x| > σ で上がる", np.all(rate[(abs(gx) < 0.999)] < 0) and np.all(rate[(abs(gx) > 1.001) & (abs(gx) < 4.9)] > 0))
check("基本10(2) いちばん速く上がるのは ±√3σ、いちばん速く下がるのは頂上", near(abs(gx[2:-2][rate[2:-2].argmax()]), math.sqrt(3), rel=1e-3) and abs(gx[2:-2][rate[2:-2].argmin()]) < 1e-3)
D_, A40, s1_ = 2.0e-5, 40.0, 1.0e-2


def dTdt(X):   # 差分で2階微分
    e = 1e-5
    f = lambda q: A40 * math.exp(-q * q / (2 * s1_ * s1_))
    return D_ * (f(X + e) - 2 * f(X) + f(X - e)) / e**2


check("基本10(2) 頂上 −8.0 K/s、±√3σ で +3.6 K/s", shown(dTdt(0), "-8.0") and shown(dTdt(math.sqrt(3) * s1_), "3.6") and shown(16 * 0.223, "3.6") and shown(math.exp(-1.5), "0.223"))
check("基本10(3) x = σ で温度の変わる速さは0、流れの傾きも0", abs(dTdt(s1_)) < 1e-4 and zero(sp.diff(sp.diff(T10, x), x).subs(x, sg)))
check("基本10 確かめ 40/8.0 = 5 s = σ²/D", near(40 / 8.0, 5) and near(s1_**2 / D_, 5.0))
check("基本10 確かめ 下がる分と上がる分が打ち消し合う（棒全体の積分0）", zero(sp.integrate(sp.diff(T10, x, 2), (x, -sp.oo, sp.oo))))
check("基本10 誤り σ² = 1.0 とすると −8.0×10⁻⁴ K/s、40 K に約14時間（半日ほど）", near(-D_ * 40 / 1.0, -8.0e-4) and 12 < 40 / 8.0e-4 / 3600 < 15)
# もう一歩：拡散方程式を差分で進めても、山はガウス関数のまま（頂上は下がり、幅は広がる）
nx, L_ = 801, 12.0
xg = np.linspace(-L_, L_, nx)
dx = xg[1] - xg[0]
Tg = np.exp(-xg**2 / 2)
dtt = 0.2 * dx * dx
for _ in range(int(round(1.0 / dtt))):
    Tg[1:-1] += dtt / dx**2 * (Tg[2:] - 2 * Tg[1:-1] + Tg[:-2])
pk = Tg.max()
w2 = np.sum(xg**2 * Tg) / np.sum(Tg)
check("基本10 もう一歩 時間がたってもガウス関数のまま、低く広くなる", pk < 0.7 and w2 > 1.5 and max(abs(Tg - pk * np.exp(-xg**2 / (2 * w2)))) < 2e-3)

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
