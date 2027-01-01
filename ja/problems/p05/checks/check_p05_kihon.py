#!/usr/bin/env python3
"""問題集 第5巻「保存則」基本1〜10 の検算（係 甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と
数値（小さな時間の刻みで運動を追う計算、数値積分、乱数での抜き取り、点の集まりの和）で確かめる。
書式は本編 volumes/v05/checks/ と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p05/checks/check_p05_kihon.py"""
import math
import random
import sys
from decimal import ROUND_CEILING, ROUND_FLOOR, ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp

R_ = sp.Rational
ok_all = True
g = R_(98, 10)


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.sympify(a) - sp.sympify(b)) == 0


def close(a, b, tol=1e-6):
    return abs(float(a) - float(b)) <= tol * max(1.0, abs(float(b)))


def shown(exact, text, mode=ROUND_HALF_UP):
    """解説に書いた丸めた値 text（文字列）が、丸める前の値 exact を同じけた数で丸めたものか"""
    v = Decimal(str(sp.N(sp.sympify(exact), 30)))
    return v.quantize(Decimal(text), rounding=mode) == Decimal(text)


def simpson(f, a, b, n=2000):
    h = (b - a) / n
    return h / 3 * (f(a) + f(b) + sum((4 if i % 2 else 2) * f(a + i * h) for i in range(1, n)))


def cross_z(a, b):
    return a[0] * b[1] - a[1] * b[0]


# ── 基本1　はね続けるボール ───────────────────────────
m, v, tau = R_(1, 10), R_(49, 10), R_(1, 100)
J = m * v - m * (-v)
W = m * g
check("基本1(1) 力積 0.98 N·s、平均の力は重さ 0.98 N の100倍で 98 N、触れている時間 0.98/98 = 0.010 s", J == R_(98, 100) and W == R_(98, 100) and 100 * W == 98 and J / (100 * W) == tau == R_(1, 100))
check("基本1(1) 触れているあいだの重力の力積は床の力積の100分の1", W * tau / J == R_(1, 100))
check("基本1(2) 最高点まで 0.50 s、飛んでいる時間 1.0 s", v / g == R_(1, 2) and 2 * v / g == 1)
check("基本1(2) 長方形の面積 98 × 0.010 = 0.98、長い時間の平均 0.98 N", 98 * tau == R_(98, 100) and J / (2 * v / g) == W)
# 数値：小さな刻みでボールを追い、床の力（重力の力積も入れた一定の力）を時間で平均する
dt = 1e-5
fl = float(J / tau + W)
y_v, F_int, T_all, t_c = 4.9, 0.0, 0.0, None
vel, y, contact = 4.9, 0.0, False
steps = int(round(10 * 1.01 / dt))
tc = 0
for _ in range(steps):
    if not contact:
        y += vel * dt - 0.5 * 9.8 * dt * dt
        vel -= 9.8 * dt
        if y <= 1e-12 and vel < 0:
            contact, tc, y = True, 0, 0.0
    else:
        vel += (fl / 0.10 - 9.8) * dt
        F_int += fl * dt
        tc += 1
        if tc >= round(0.010 / dt):
            contact = False
    T_all += dt
check("基本1(2)(3) 数値：10回はね返るあいだの床の力の平均 = 重さ 0.98 N", abs(F_int / T_all - 0.98) < 3e-3)
ms, vs, gs, ts = sp.symbols("m v g tau", positive=True)
check("基本1(3) 無視した2つも入れると (2mv + mgτ)/(2v/g + τ) = mg（v・τ によらない）", eq((2 * ms * vs + ms * gs * ts) / (2 * vs / gs + ts), ms * gs))
check("基本1 確かめ 0.0098、0.9898 N·s、1.01 s、0.9898/1.01 = 0.98 N", W * tau == R_(98, 10000) and J + W * tau == R_(9898, 10000) and (J + W * tau) / (1 + tau) == R_(98, 100))
check("基本1 確かめ（極限）v → 0 で床の力は mg", sp.limit((2 * ms * vs + ms * gs * ts) / (2 * vs / gs + ts), vs, 0) == ms * gs)
check("基本1 誤り1 0.49 N·s → 長い時間の平均 0.49 N で重さの半分", m * v == R_(49, 100) and m * v / 1 / W == R_(1, 2))
check("基本1 誤り2 98 N と 0 の平均 49 N は重さの50倍、98 N の時間は全体の約100分の1", R_(98, 2) / W == 50 and tau / 1 == R_(1, 100))
check("基本1 図1 幅と平均の高さをどちらも10倍に描くと、長方形と 1 s 分の帯の面積が等しい", close(0.10 * 98, 1.0 * 9.8))

# ── 基本2　動く壁にはね返るボール ─────────────────────────
e, vb, mb, mw = R_(6, 10), 16, R_(1, 10), 100


def after(V, vv=vb, ee=e):
    return V - ee * (vv - V)


V1 = -6
v1 = after(V1)
check("基本2(1) 近づく速さ 22、あとの速度 −19.2 m/s（16 より速い）", vb - V1 == 22 and v1 == R_(-192, 10) and abs(v1) > 16)
check("基本2(1) 反発係数の定義 −(v'−V)/(v−V) = 0.60", -(v1 - V1) / sp.Integer(vb - V1) == e)
dp = mb * (v1 - vb)
check("基本2(2) ボールの運動量の変化 −3.52、壁の速度の変化 0.0352 ≈ 0.035 m/s", dp == R_(-352, 100) and -dp / mw == R_(352, 10000) and shown(-dp / mw, "0.035"))
check("基本2(2) 6.0 m/s の 0.6% ほど", shown(-dp / mw / 6 * 100, "0.6"))
# 別の道：壁の質量を有限にした衝突を、運動量の保存と反発係数の連立方程式で正確に解く
a_, b_ = sp.symbols("a_ b_")
sol = sp.solve([mb * vb + mw * V1 - mb * a_ - mw * b_, (b_ - a_) - e * (vb - V1)], [a_, b_])
check("基本2(2) 正確に解いても壁の速度の変化は 0.0352（0.1% の差）", abs(float(sol[b_] - V1) - 0.0352) < 1e-4 and abs(float(sol[a_] - v1)) < 0.04)
Vs = sp.symbols("Vs")
check("基本2(3) V = ev/(1+e) = 6.0 m/s でボールが止まる", sp.solve(after(Vs), Vs) == [6] and e * vb / (1 + e) == 6 and after(6) == 0)
dK = R_(1, 2) * mb * (v1**2 - vb**2)
Wk = 6 * (-dp)
loss = R_(1, 2) * mb * (1 - e**2) * 22**2
check("基本2(4) 19.2² − 16² = 112.64、増加 5.632 ≈ 5.6 J", v1**2 - vb**2 == R_(11264, 100) and dK == R_(5632, 1000) and shown(dK, "5.6"))
check("基本2(4) 壁の仕事 21.12 ≈ 21.1 J、失われた 15.488 ≈ 15.5 J、差が一致", Wk == R_(2112, 100) and shown(Wk, "21.1") and loss == R_(15488, 1000) and shown(loss, "15.5") and Wk - dK == loss)
# 別の道：壁が失う運動エネルギー（正確な解）が、ほぼ壁の仕事
dKw = R_(1, 2) * mw * (V1**2 - sol[b_] ** 2)
check("基本2(4) 数値：壁（100 kg）が失う運動エネルギーは約 21.1 J", abs(float(dKw) - 21.1) < 0.12)
# 数値：触れているあいだの力 F(t) を山形にして ∫F|V|dt = |V|∫F dt
Fs = lambda s_: 3.52 * 2 * math.sin(math.pi * s_) ** 2
check("基本2(4) 数値：山形の力でも ∫F|V|dt = 6.0 × 3.52", close(simpson(lambda s_: Fs(s_) * 6.0, 0, 1), 21.12, 1e-6))
vc = lambda s_: 16 - 35.2 * (s_ - math.sin(2 * math.pi * s_) / (2 * math.pi))      # 同じ力を受けるボールの中心の速度
check("基本2(4) 数値：中心の動きで計算した ∫F·v dt は、運動エネルギーの増加 5.632 と同じ（21.12 にはならない）",
      close(vc(1), -19.2, 1e-9) and close(simpson(lambda s_: -Fs(s_) * vc(s_), 0, 1), 5.632, 1e-6))
check("基本2 確かめ（極限）V = 0 で −9.6 m/s", after(0) == R_(-96, 10))
check("基本2 別の確かめ 0.60 × 22 = 13.2、13.2 + 6.0 = 19.2", e * 22 == R_(132, 10) and R_(132, 10) + 6 == -v1)
check("基本2 誤り1 −0.60 × 16 = −9.6 m/s", -e * vb == R_(-96, 10))
check("基本2 誤り2 V = +6.0 を入れると 6.0 − 0.60 × 10 = 0", after(6) == 0 and 6 - e * 10 == 0)
vv, VV = sp.symbols("vv VV")
check("基本2 もう一歩 e = 1 なら v' = 2V − v（左向き V = −6 なら速さは 12 増える）", eq(after(VV, vv, 1), 2 * VV - vv) and abs(after(-6, 16, 1)) - 16 == 12)

# ── 基本3　バーをこえる体 ─────────────────────────────
r3 = R_(4, 10)
ys = [r3 * sp.sin(sp.pi * k / 4) for k in range(5)]
xs = [r3 * sp.cos(sp.pi * k / 4) for k in range(5)]
Y = sum(ys) / 5
check("基本3(1) 重心の高さ (1 + √2)r/5、横は弧の中心の真上", eq(Y, (1 + sp.sqrt(2)) / 5 * r3) and eq(sum(xs), 0))
gap = r3 - Y
check("基本3(1) 上端との差 (4 − √2)r/5 ≈ 0.21 m（√2 ≈ 1.41 でも同じ）", eq(gap, (4 - sp.sqrt(2)) / 5 * r3) and shown(gap, "0.21") and shown((4 - R_(141, 100)) / 5 * r3, "0.21"))
check("基本3(1) 重心は弧の内側（体から離れている）", 0 < float(Y) < 0.4 and min(math.hypot(float(x_), float(y_ - Y)) for x_, y_ in zip(xs, ys)) > 0.15)
h_up = R_(42, 10) ** 2 / (2 * g)
top = 1 + h_up + gap
check("基本3(2) 17.64/19.6 = 0.90 m、重心の最高点 1.90 m、弧の上端 2.11 m", h_up == R_(9, 10) and 1 + h_up == R_(19, 10) and shown(top, "2.11"))
check("基本3(2) バーは重心の 0.10 m 上、上端の 0.11 m 下", 2 - (1 + h_up) == R_(1, 10) and shown(top - 2, "0.11"))
check("基本3(2) 弧の両端はバーより低い（バーは反った体の内側）", float(1 + h_up - Y) < 2.0)
dy = sp.symbols("dy")
check("基本3(3) 2 × 0.15 + 3Δy = 0 → −0.10 m", sp.solve(2 * R_(15, 100) + 3 * dy, dy) == [R_(-1, 10)])
# 数値：5つの質点を、内力（作用反作用の組）を加えながら追い、重心の道すじが変わらないことを見る
random.seed(3)


def fly(pull):
    pos = np.array([[float(x_), float(y_)] for x_, y_ in zip(xs, ys)])
    vel_ = np.tile([1.0, 4.2], (5, 1))
    for n_ in range(3000):
        a = np.tile([0.0, -9.8], (5, 1))
        if pull and n_ < 1000:
            for i_, j_ in ((0, 1), (0, 2), (4, 3), (4, 2)):   # 両端（0・4）を引き上げ、相手を引き下げる
                a[i_, 1] += 6.0
                a[j_, 1] -= 6.0
        vel_ += a * 1e-4
        pos += vel_ * 1e-4
    return pos


p0_, p1_ = fly(False), fly(True)
check("基本3(3)(4) 数値：内力で両端を引き上げても、重心は同じ・ずれの和は0・残り3つの平均は両端の −2/3", np.allclose(p0_.mean(0), p1_.mean(0)) and close((p1_ - p0_)[:, 1].sum(), 0, 1e-9)
      and close((p1_ - p0_)[1:4, 1].mean(), -2 / 3 * (p1_ - p0_)[[0, 4], 1].mean(), 1e-6))
check("基本3 確かめ 両端から測った重心 (1 + 1.41)/5 × 0.40 ≈ 0.19 m、0.19 + 0.21 = 0.40", shown((1 + R_(141, 100)) / 5 * r3, "0.19") and shown(Y, "0.19") and close(0.19 + 0.21, 0.40))
check("基本3 誤り2 ずれの和 −0.15 m、重心は 0.03 m 下がる", 2 * R_(15, 100) - 3 * R_(15, 100) == R_(-15, 100) and R_(-15, 100) / 5 == R_(-3, 100))
check("基本3 誤り1 上端を 1.90 m とすると 2.00 m のバーに届かない", 1.90 < 2.00)
check("基本3 もう一歩 √(2 × 9.8 × 1.0) ≈ 4.4 m/s、4.2 < 4.4", shown(sp.sqrt(2 * g), "4.4") and 4.2 < float(sp.sqrt(2 * g)))

# ── 基本4　振り子の式を、トルクから ───────────────────────
t = sp.symbols("t")
mm, l4, gg, TT = sp.symbols("m ell g T", positive=True)
th = sp.Function("theta")(t)
rO = sp.Matrix([l4 * sp.sin(th), -l4 * sp.cos(th)])      # O から見たおもり（x 右、y 上）
vel4 = rO.diff(t)
L_O = mm * (rO[0] * vel4[1] - rO[1] * vel4[0])
check("基本4(1) L = mℓ² dθ/dt（反時計回りが正）", eq(L_O, mm * l4**2 * th.diff(t)))
grav = sp.Matrix([0, -mm * gg])
tens = -TT * rO / l4
tz = lambda a, f: a[0] * f[1] - a[1] * f[0]
check("基本4(1) 重力のトルク −mgℓ sinθ、張力のトルク 0", eq(tz(rO, grav), -mm * gg * l4 * sp.sin(th)) and eq(tz(rO, tens), 0))
thdd = -gg / l4 * sp.sin(th)
check("基本4(2) dL/dt = N から θ'' = −(g/ℓ) sinθ", eq(L_O.diff(t).subs(th.diff(t, 2), thdd), tz(rO, grav)))
check("基本4(2) √(0.80/9.8) = 2/7、周期 4π/7 ≈ 1.8 s", eq(sp.sqrt(R_(8, 10) / g), R_(2, 7)) and shown(2 * sp.pi * R_(2, 7), "1.8"))
tang = sp.Matrix([sp.cos(th), sp.sin(th)])
acc = vel4.diff(t)
check("基本4(3) 接線方向：加速度 ℓθ''、重力の成分 −mg sinθ、張力の成分 0", eq(acc.dot(tang), l4 * th.diff(t, 2)) and eq(grav.dot(tang), -mm * gg * sp.sin(th)) and eq(tens.dot(tang), 0))
rA = rO - sp.Matrix([0, -l4])
check("基本4(4) A のまわりの張力のトルク +Tℓ sinθ", eq(tz(rA, tens), TT * l4 * sp.sin(th)))
# A のまわりでも dL/dt = N が成り立ち、T（糸の向きの式から）を入れると同じ式になる
Tval = mm * gg * sp.cos(th) + mm * l4 * th.diff(t) ** 2
L_A = mm * tz(rA, vel4)
check("基本4(4) A のまわりでも、T = mg cosθ + mℓθ'² を入れると dL/dt = N", eq(L_A.diff(t).subs(th.diff(t, 2), thdd), (tz(rA, grav) + tz(rA, tens)).subs(TT, Tval)))
# 数値：θ'' = −(g/ℓ) sinθ を追い、小さな揺れの周期を測る
q, w, h, tt_, ups = 0.05, 0.0, 1e-4, 0.0, []
while len(ups) < 2:
    k1 = (w, -9.8 / 0.8 * math.sin(q))
    k2 = (w + h / 2 * k1[1], -9.8 / 0.8 * math.sin(q + h / 2 * k1[0]))
    k3 = (w + h / 2 * k2[1], -9.8 / 0.8 * math.sin(q + h / 2 * k2[0]))
    k4 = (w + h * k3[1], -9.8 / 0.8 * math.sin(q + h * k3[0]))
    q1 = q + h / 6 * (k1[0] + 2 * k2[0] + 2 * k3[0] + k4[0])
    w += h / 6 * (k1[1] + 2 * k2[1] + 2 * k3[1] + k4[1])
    if q < 0 <= q1:
        ups.append(tt_ + h * (-q) / (q1 - q))
    q, tt_ = q1, tt_ + h
check("基本4(2) 数値：小さな揺れの周期 1.795 s（≈ 1.8 s）", abs(ups[1] - ups[0] - 1.7952) < 1e-3)
check("基本4 確かめ（極限）g = 0 で θ'' = 0", thdd.subs(gg, 0) == 0)
check("基本4 誤り2 うでを ℓcosθ とすると θ = 0 でもトルク mgℓ、正しい式は 0", (mm * gg * l4 * sp.cos(0)) == mm * gg * l4 and sp.sin(0) == 0)
# 図2：垂線の足の位置（O から糸に沿って ℓcosθ）と、うでの長さ
th0 = math.radians(35)
foot = np.array([math.cos(th0) * math.sin(th0), -math.cos(th0) ** 2])
sdir = np.array([math.sin(th0), -math.cos(th0)])
check("基本4 図2 A から糸への垂線の足と、うでの長さ ℓ sinθ", close(np.dot(foot - [0, -1], sdir), 0, 1e-12) and close(np.linalg.norm(foot - [0, -1]), math.sin(th0)))

# ── 基本5　短く引いても、掃く面積は変わらない ───────────────────
P, v0 = sp.Matrix([4, 3]), sp.Matrix([0, 3])
uO = -P / 5
area = lambda a, b: sp.Abs(cross_z(a, b)) / 2


def go(Jv):
    nv = v0 + Jv
    return nv, P + nv


check("基本5(1) OP = 5、O への単位ベクトル (−4/5, −3/5)", P.norm() == 5 and uO.norm() == 1)
tab = {0: ((0, 0), (0, 3), (4, 6)), R_(5, 2): ((-2, -R_(3, 2)), (-2, R_(3, 2)), (2, R_(9, 2))), 5: ((-4, -3), (-4, 0), (0, 3))}
check("基本5(1) 表：速度の変化・新しい速度・1 s 後の位置", all(tuple(J_ * uO) == a and tuple(go(J_ * uO)[0]) == b and tuple(go(J_ * uO)[1]) == d for J_, (a, b, d) in tab.items()))
check("基本5(2) 掃く面積はどれも 6 m²、P に着く前も 6 m²", all(area(P, go(J_ * uO)[1]) == 6 for J_ in tab) and area(sp.Matrix([4, 0]), P) == 6)
check("基本5(3) 3つの行き先は OP に平行な直線 3x − 4y = −12 の上", all(3 * go(J_ * uO)[1][0] - 4 * go(J_ * uO)[1][1] == -12 for J_ in tab))
Js = sp.symbols("Js", real=True)
check("基本5(3) どんな大きさで引いても面積 6", eq(cross_z(P, go(Js * uO)[1]) / 2, 6))
check("基本5(3) 角運動量 12 kg·m²/s、面積速度 12/2.0 = 6 m²/s", cross_z(sp.Matrix([4, 0]), v0) == 12 and cross_z(P, v0) == 12 and all(cross_z(P, go(J_ * uO)[0]) == 12 for J_ in tab))
J4 = sp.Matrix([-2, 0])
check("基本5(4) 速度 (−2, 3)、位置 (2, 6)、面積 9、角運動量の変化 6、6/2 = 3", tuple(go(J4)[0]) == (-2, 3) and tuple(go(J4)[1]) == (2, 6) and area(P, go(J4)[1]) == 9 and cross_z(P, J4) == 6 and cross_z(P, go(J4)[0]) - 12 == 6 and R_(6, 2) == 9 - 6)
nv10, p10 = go(10 * uO)
check("基本5 確かめ 10 N·s：速度 (−8, −3)、位置 (−4, 0)、面積 4 × 3/2 = 6", tuple(nv10) == (-8, -3) and tuple(p10) == (-4, 0) and area(P, p10) == 6)
check("基本5 誤り1 速さは 3、2.5、4 m/s", [go(J_ * uO)[0].norm() for J_ in (0, R_(5, 2), 5)] == [3, R_(5, 2), 4])
bad = R_(5, 2) * -P
check("基本5 誤り2 (−10, −7.5) の大きさ 12.5、位置 (−6, −1.5)、面積はやはり 6", tuple(bad) == (-10, R_(-15, 2)) and bad.norm() == R_(25, 2) and tuple(go(bad)[1]) == (-6, R_(-3, 2)) and area(P, go(bad)[1]) == 6)
# もう一歩：O の向きに細かく何度も引いても、どの区間も同じ面積
pos, ve, areas = np.array([4.0, 0.0]), np.array([0.0, 3.0]), []
for _ in range(200):
    new = pos + ve * 0.02
    areas.append(cross_z(pos, new) / 2)
    pos = new
    ve = ve - 0.06 * pos / np.linalg.norm(pos)
check("基本5 もう一歩 数値：200回引いても、0.02 s ごとの面積はすべて 0.12 m²", max(abs(np.array(areas) - 0.12)) < 1e-12)

# ── 基本6　積分できる順に、入れかえる ───────────────────────
x, y_, u = sp.symbols("x y u", positive=True)
I6 = sp.integrate(sp.sqrt(u) / 3, (u, 1, 2))
exact6 = R_(2, 9) * (2 * sp.sqrt(2) - 1)
check("基本6(2) (2/9)(2√2 − 1) ≈ 0.41（√2 ≈ 1.414 でも同じ）", eq(I6, exact6) and shown(exact6, "0.41") and shown(R_(2, 9) * (2 * R_(1414, 1000) - 1), "0.41"))
s6 = lambda a: math.sqrt(1 + a**3)
num1 = simpson(lambda b: simpson(s6, math.sqrt(b), 1, 60), 0, 1, 4000)      # はじめの横の帯の順
num2 = simpson(lambda a: a * a * s6(a), 0, 1, 400)
check("基本6(1)(2) 数値：はじめの順と入れかえた順がどちらも 0.4063", abs(num1 - float(exact6)) < 2e-5 and abs(num2 - float(exact6)) < 1e-9)
check("基本6(1) d(1 + x³)/dx = 3x²、x = 0・1 で u = 1・2", sp.diff(1 + x**3, x) == 3 * x**2)
check("基本6(3) 面積 1/3、1/3 < 値 < √2/3、0.33（切り捨て）・0.48（切り上げ）", sp.integrate(x**2, (x, 0, 1)) == R_(1, 3) and 1 / 3 < float(exact6) < math.sqrt(2) / 3 and shown(R_(1, 3), "0.33", ROUND_FLOOR) and shown(sp.sqrt(2) / 3, "0.48", ROUND_CEILING) and 0.33 < 0.41 < 0.48)
check("基本6(3) σ/σ₀ の最小 1（x = 0）、最大 √2（x = 1）", min(s6(k / 100) for k in range(101)) == 1 and close(max(s6(k / 100) for k in range(101)), math.sqrt(2)))
check("基本6 別の確かめ ∫(1 − √y)dy = 1 − 2/3 = 1/3", sp.integrate(1 - sp.sqrt(y_), (y_, 0, 1)) == R_(1, 3))
w1 = simpson(lambda a: (1 - a * a) * s6(a), 0, 1, 400)
check("基本6 誤り1 ∫(1 − x²)√(1 + x³)dx ≈ 0.71 > 0.48", shown(sp.Float(w1, 12), "0.71") and w1 > 0.48)
check("基本6 誤り2 (2/3)(2√2 − 1) ≈ 1.22 > 0.48", shown(3 * exact6, "1.22") and float(3 * exact6) > 0.48)
check("基本6 図1 横の帯 y = 0.36 の左端 x = 0.6、縦の帯 x = 0.8 の上端 y = 0.64", close(math.sqrt(0.36), 0.6) and close(0.8**2, 0.64))

# ── 基本7　でたらめに選んだ点 ────────────────────────────
R7, r7, ph, tt = sp.symbols("R r phi theta", positive=True)
md = sp.integrate(sp.integrate(r7 * r7, (r7, 0, R7)), (ph, 0, 2 * sp.pi)) / (sp.pi * R7**2)
ang = sp.integrate(sp.sin(tt), (tt, 0, sp.pi)) * 2 * sp.pi
mb7 = ang * sp.integrate(r7**3, (r7, 0, R7)) / (R_(4, 3) * sp.pi * R7**3)
check("基本7(1) 円板 2R/3、球 3R/4、角の積分 4π", eq(md, R_(2, 3) * R7) and eq(mb7, R_(3, 4) * R7) and eq(ang, 4 * sp.pi))
rng = np.random.default_rng(5)
pts = rng.uniform(-1, 1, (3_000_000, 3))
d2, d3 = np.hypot(pts[:, 0], pts[:, 1]), np.linalg.norm(pts, axis=1)
d2, d3 = d2[d2 < 1], d3[d3 < 1]
check("基本7 乱数：平均 0.667・0.750、外側の1割 19%・27.1%、半分の半径 0.707・0.794", abs(d2.mean() - 2 / 3) < 1e-3 and abs(d3.mean() - 0.75) < 1e-3 and abs((d2 > 0.9).mean() - 0.19) < 1.5e-3
      and abs((d3 > 0.9).mean() - 0.271) < 1.5e-3 and abs(np.median(d2) - 1 / math.sqrt(2)) < 1.5e-3 and abs(np.median(d3) - 0.5 ** (1 / 3)) < 1.5e-3)
check("基本7(2) 1 − 0.90² = 0.19、1 − 0.90³ = 0.271", 1 - R_(9, 10) ** 2 == R_(19, 100) and 1 - R_(9, 10) ** 3 == R_(271, 1000))
check("基本7(3) 1/√2 ≈ 0.71、1/2^(1/3) ≈ 0.79（1.41、1.26 で計算しても同じ）", shown(1 / sp.sqrt(2), "0.71") and shown(1 / R_(141, 100), "0.71") and shown(sp.Integer(2) ** R_(-1, 3), "0.79") and shown(1 / R_(126, 100), "0.79"))
disc = [2 * k - 1 for k in range(1, 11)]
ball = [R_(k**3 - (k - 1) ** 3, 10) for k in range(1, 11)]
check("基本7 図1 円板 1、3、…、19%、球の最後 27.1%、どちらも足して 100%", disc[:3] == [1, 3, 5] and disc[-1] == 19 and sum(disc) == 100 and ball[-1] == R_(271, 10) and sum(ball) == 100)
check("基本7 確かめ 棒のまん中の距離で平均すると 0.665R", sum(R_(2 * k - 1, 20) * R_(disc[k - 1], 100) for k in range(1, 11)) == R_(665, 1000))
check("基本7 誤り1 r を忘れると πR²/(πR²) = 1", eq(sp.integrate(r7, (r7, 0, R7)) * 2 * sp.pi / (sp.pi * R7**2), 1))
check("基本7 誤り2 r₀ = R/2 の内側は 25%（1/4）と 12.5%（1/8）", R_(1, 2) ** 2 == R_(1, 4) and R_(1, 2) ** 3 == R_(125, 1000))
nn = sp.symbols("n", positive=True)
check("基本7 もう一歩 平均 n/(n + 1)：線分 1/2、円板 2/3、球 3/4", eq(sp.integrate(nn * x ** (nn - 1) * x, (x, 0, 1)), nn / (nn + 1)) and [R_(k, k + 1) for k in (1, 2, 3)] == [R_(1, 2), R_(2, 3), R_(3, 4)])

# ── 基本8　L字の板の重心 ───────────────────────────────
k = sp.symbols("k", positive=True)
half = R_(1, 2)
Xadd = (half * half + R_(1, 4) * R_(1, 4)) / R_(3, 4)
Yadd = (half * R_(1, 4) + R_(1, 4) * R_(3, 4)) / R_(3, 4)
Xsub = (half - R_(1, 4) * R_(3, 4)) / R_(3, 4)
check("基本8(1) 足す方法 X = Y = 5/12、引く方法 5/12、途中の分子 5/16", Xadd == Yadd == Xsub == R_(5, 12) and half * half + R_(1, 16) == R_(5, 16) and half * R_(1, 4) + R_(3, 16) == R_(5, 16) and half - R_(3, 16) == R_(5, 16))
Xk = (1 + k - k**2) / (2 * (1 + k))
check("基本8(2) 引く方法の式 (1 − 2k² + k³)/(2(1 − k²)) と因数分解", eq((half - k**2 * (1 - k / 2)) / (1 - k**2), (1 - 2 * k**2 + k**3) / (2 * (1 - k**2))) and eq((1 - k) * (1 + k - k**2), 1 - 2 * k**2 + k**3) and eq((1 - 2 * k**2 + k**3) / (2 * (1 - k**2)), Xk))
check("基本8(2) k → 0 で 1/2、k → 1 で 1/4、k = 1/2 で 5/12", sp.limit(Xk, k, 0) == half and sp.limit(Xk, k, 1) == R_(1, 4) and Xk.subs(k, half) == R_(5, 12))


def grid_cm(kk, n=1000):
    c_ = (np.arange(n) + 0.5) / n
    X_, Y_ = np.meshgrid(c_, c_)
    keep = ~((X_ > 1 - kk) & (Y_ > 1 - kk))
    return X_[keep].mean(), Y_[keep].mean()


check("基本8 数値：細かいます目の平均が k = 0.5、0.8 の式と一致", all(abs(grid_cm(kk)[i] - float(Xk.subs(k, kk))) < 1e-9 for kk in (0.5, 0.8) for i in (0, 1)))
check("基本8(3) 条件 X > 1 − k は k² + k − 1 > 0 と同じ", eq((Xk - (1 - k)) * 2 * (1 + k), k**2 + k - 1))
kc = (sp.sqrt(5) - 1) / 2
check("基本8(3) 境目 (√5 − 1)/2 ≈ 0.62（√5 ≈ 2.24 でも同じ）。0.61 では板の上、0.63 では外", eq(kc**2 + kc - 1, 0) and shown(kc, "0.62") and shown((R_(224, 100) - 1) / 2, "0.62") and float(Xk.subs(k, 0.61)) < 0.39 and float(Xk.subs(k, 0.63)) > 0.37)
check("基本8(3) k = 0.50：0.42 と 0.50、k = 0.80：1.16/3.6 ≈ 0.32 と 0.20", shown(Xk.subs(k, half), "0.42") and eq(Xk.subs(k, R_(8, 10)), R_(116, 360)) and shown(Xk.subs(k, R_(8, 10)), "0.32"))
check("基本8 別の確かめ 境目では 1 + k − k² = 2k、X = k/(1 + k) = k² = 1 − k", all(eq(a, b) for a, b in ((1 + kc - kc**2, 2 * kc), (kc / (1 + kc), kc**2), (kc**2, 1 - kc), (Xk.subs(k, kc), 1 - kc), (1 / (1 + kc), kc))))
check("基本8 数値の確かめ (5/4)/3 = 5/12", (1 + half - R_(1, 4)) / (2 * R_(3, 2)) == R_(5, 12) and 1 + half - R_(1, 4) == R_(5, 4))
check("基本8 誤り1 小さい正方形の重心を (1/4, 1/4) とすると 7/12 > 1/2", (half - R_(1, 4) * R_(1, 4)) / R_(3, 4) == R_(7, 12) and R_(7, 12) > half)
check("基本8 誤り2 そのまま平均すると X = 3/8、Y = 1/2 で X ≠ Y", (half + R_(1, 4)) / 2 == R_(3, 8) and (R_(1, 4) + R_(3, 4)) / 2 == half)

# ── 基本9　対称性で軸を取りかえる ──────────────────────────
M9, R9, rho, hh, z = sp.symbols("M R rho h z", positive=True)
sig = M9 / (sp.pi * R9**2)
Ix = sp.integrate(sp.integrate(sig * (r7 * sp.sin(ph)) ** 2 * r7, (r7, 0, R9)), (ph, 0, 2 * sp.pi))
Iz = sp.integrate(sp.integrate(sig * r7**2 * r7, (r7, 0, R9)), (ph, 0, 2 * sp.pi))
check("基本9(2) 円板：I_z = MR²/2、直接の積分 I_x = MR²/4、∫sin²φ dφ = π", eq(Iz, M9 * R9**2 / 2) and eq(Ix, M9 * R9**2 / 4) and eq(sp.integrate(sp.sin(ph) ** 2, (ph, 0, 2 * sp.pi)), sp.pi))
# 数値：でこぼこの板（点の集まり）で I_z = I_x + I_y、立体の点の集まりで I_x + I_y = I_z + 2Σmz²、和 = 2Σmr²
q9 = rng.normal(size=(500, 3)) * [1, 2, 0.5]
m9 = rng.uniform(0.1, 1, 500)
Ixn, Iyn, Izn = (m9 * (q9[:, 1] ** 2 + q9[:, 2] ** 2)).sum(), (m9 * (q9[:, 0] ** 2 + q9[:, 2] ** 2)).sum(), (m9 * (q9[:, 0] ** 2 + q9[:, 1] ** 2)).sum()
fx, fy = (m9 * q9[:, 1] ** 2).sum(), (m9 * q9[:, 0] ** 2).sum()
check("基本9(1) 数値：平らな点の集まりで I_z = I_x + I_y", close(fx + fy, Izn, 1e-12))
check("基本9(3) 数値：立体では I_x + I_y = I_z + 2Σmz²、3つの和 = 2Σmr²", close(Ixn + Iyn, Izn + 2 * (m9 * q9[:, 2] ** 2).sum(), 1e-12) and close(Ixn + Iyn + Izn, 2 * (m9 * (q9**2).sum(1)).sum(), 1e-12))
I3 = 2 * rho * sp.integrate(r7**2 * 4 * sp.pi * r7**2, (r7, 0, R9))
rho9 = M9 / (R_(4, 3) * sp.pi * R9**3)
check("基本9(4) 3I = 8πρR⁵/5、ρ = 3M/(4πR³)、I = 2MR²/5", eq(I3, 8 * sp.pi * rho * R9**5 / 5) and eq(rho9, 3 * M9 / (4 * sp.pi * R9**3)) and eq((I3 / 3).subs(rho, rho9), R_(2, 5) * M9 * R9**2))
direct = 2 * sp.pi * sp.integrate(sp.sin(tt) ** 3, (tt, 0, sp.pi)) * rho * R9**5 / 5
check("基本9(4) sin³θ の積分での直接の値と一致", eq(direct, I3 / 3))
slices = sp.integrate(sp.expand(R_(1, 2) * rho * sp.pi * (R9**2 - z**2) ** 2), (z, -R9, R9))
check("基本9 別の確かめ 薄い円板に切って足すと 8πρR⁵/15（∫(R² − z²)² dz = 16R⁵/15）", eq(slices, 8 * sp.pi * rho * R9**5 / 15) and eq(sp.integrate(sp.expand((R9**2 - z**2) ** 2), (z, -R9, R9)), R_(16, 15) * R9**5))
check("基本9 誤り2 直径も MR²/2 とすると I_z = MR²（与えられた値の2倍）", eq(2 * Iz, M9 * R9**2))
rc = M9 / (sp.pi * R9**2 * hh)
Icyl = sp.integrate(sp.integrate(sp.integrate(rc * ((r7 * sp.sin(ph)) ** 2 + z**2) * r7, (r7, 0, R9)), (ph, 0, 2 * sp.pi)), (z, -hh / 2, hh / 2))
check("基本9 もう一歩 円柱 MR²/4 + Mh²/12、h → 0 で MR²/4、R → 0 で Mh²/12", eq(Icyl, M9 * R9**2 / 4 + M9 * hh**2 / 12) and eq(sp.limit(sp.expand(Icyl), hh, 0), M9 * R9**2 / 4) and eq(sp.limit(sp.expand(Icyl), R9, 0), M9 * hh**2 / 12))

# ── 基本10　重心から見て、折り返して、もどす ─────────────────────
mA, mB, vA, vB, e10 = 3, 2, 5, -5, half
V = R_(mA * vA + mB * vB, mA + mB)
uA, uB = vA - V, vB - V
wA, wB = -e10 * uA, -e10 * uB
check("基本10(1) V = 1.0、u_A = 4.0、u_B = −6.0、運動量の和 0", V == 1 and uA == 4 and uB == -6 and mA * uA + mB * uB == 0)
a10, b10 = sp.symbols("a10 b10")
s10 = sp.solve([mA * a10 + mB * b10 - (mA * vA + mB * vB), (a10 - b10) + e10 * (vA - vB)], [a10, b10])
check("基本10(2) w = −2.0・3.0、床から −1.0・4.0（連立方程式を解いた値と一致）", (wA, wB) == (-2, 3) and s10[a10] == wA + V == -1 and s10[b10] == wB + V == 4)
uAs, wAs, es = sp.symbols("uAs wAs es")
check("基本10(2) u_B = −1.5u_A を入れると 2.5w_A = −e·2.5u_A → w_A = −e u_A", eq(uAs - R_(-3, 2) * uAs, R_(5, 2) * uAs) and sp.solve(R_(5, 2) * wAs + es * R_(5, 2) * uAs, wAs) == [-es * uAs] and uB == R_(-3, 2) * uA)
Kc = half * 5 * V**2
K1, K2 = half * mA * uA**2 + half * mB * uB**2, half * mA * wA**2 + half * mB * wB**2
check("基本10(3) 2.5 J、24 + 36 = 60 J、6.0 + 9.0 = 15 J（0.25倍）", Kc == R_(5, 2) and half * mA * uA**2 == 24 and half * mB * uB**2 == 36 and K1 == 60 and half * mA * wA**2 == 6 and half * mB * wB**2 == 9 and K2 == 15 and K2 / K1 == e10**2 == R_(1, 4))
F1, F2 = half * mA * vA**2 + half * mB * vB**2, half * mA * 1 + half * mB * 16
check("基本10(3) 前 62.5 J（37.5 + 25）、あと 17.5 J（1.5 + 16）、失われた 45 J", F1 == Kc + K1 == R_(125, 2) and F2 == Kc + K2 == R_(35, 2) and F1 - F2 == 45 and half * mA * 25 == R_(75, 2) and half * mB * 25 == 25 and half * mA == R_(3, 2) and half * mB * 16 == 16)
check("基本10 確かめ 運動量 15 − 10 = −3.0 + 8.0 = 5.0", mA * vA + mB * vB == 5 and mA * (-1) + mB * 4 == 5)
check("基本10 確かめ（極限）e = 1 で運動エネルギーは同じ、e = 0 で2台とも 1.0 m/s", half * mA * (V - uA) ** 2 + half * mB * (V - uB) ** 2 == F1 and V - 0 * uA == V - 0 * uB == 1)
check("基本10 誤り1 床から見た速度を −e 倍：∓2.5、運動量 −7.5 + 5.0 = −2.5", -e10 * vA == R_(-5, 2) and -e10 * vB == R_(5, 2) and mA * (-e10 * vA) == R_(-15, 2) and mB * (-e10 * vB) == 5 and mA * (-e10 * vA) + mB * (-e10 * vB) == R_(-5, 2))
check("基本10 誤り2 62.5 × 0.25 ≈ 15.6 J（17.5 J と違う）", shown(F1 / 4, "15.6") and F1 / 4 != F2)

print("--- " + ("すべて OK" if ok_all else "NG があります"))
sys.exit(0 if ok_all else 1)
