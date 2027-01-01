#!/usr/bin/env python3
"""問題集 第7巻「回る世界」発展1〜5・総合1 の検算（丙）。
問題文の答え・解説の要になる途中の結果・「確かめ」「よくある誤り」「もう一歩」の中の値を、解説の式をなぞらずに確かめる。
式は SymPy で、値は数値（小さな時間の刻みで運動を追う計算、数値積分、連立方程式の数値解）で確かめる。
≈ の値は、丸める前の値を四捨五入して比べる。
使い方: python3 -B ja/problems/p07/checks/check_p07_hatten.py   （各行が OK なら合格）"""
import math
import sys

import numpy as np
import sympy as sp

G = 9.8
OM = 7.29e-5
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b=0):
    return sp.simplify(sp.expand(sp.together(a - b))) == 0


def close(a, b, rel=1e-6, abs_=1e-12):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def sig(x, n):
    """有効数字 n けたに四捨五入した値"""
    return float(f"{float(x):.{n - 1}e}")


def rk4(f, y, t0, t1, n):
    h = (t1 - t0) / n
    y = np.array(y, float)
    t = t0
    for _ in range(n):
        k1 = f(t, y)
        k2 = f(t + h / 2, y + h / 2 * k1)
        k3 = f(t + h / 2, y + h / 2 * k2)
        k4 = f(t + h, y + h * k3)
        y = y + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        t += h
    return y


def simpson(f, a, b, n=4000):
    x = np.linspace(a, b, n + 1)
    y = f(x)
    return (b - a) / n / 3 * (y[0] + y[-1] + 4 * y[1:-1:2].sum() + 2 * y[2:-1:2].sum())


# ══ 発展1　3つの実験に、同じ点が現れる ══════════════════════════════
# むらのある棒を、多くの小さな質点に分けて作る（重心と k は数値で求める）
n = 4000
xs = (np.arange(n) + 0.5) / n * 1.4
dm = 1 + 2.0 * xs + 0.7 * np.sin(5 * xs)          # 重さのむら
dm = dm / dm.sum() * 1.7                          # 全質量 1.7 kg
Mb = dm.sum()
xg = (dm * xs).sum() / Mb
k2 = (dm * (xs - xg) ** 2).sum() / Mb
pn = 0.45
qn = k2 / pn


def kick(p, J=0.3):
    """G から p の点に力積 J を加えた直後の、G から s の点の速度（質点の速度 v = a + b s の連立方程式を解く）"""
    s = xs - xg
    A = np.array([[dm.sum(), (dm * s).sum()], [(dm * s).sum(), (dm * s * s).sum()]])
    a, b = np.linalg.solve(A, [J, J * p])
    return lambda q: a + b * q


check("発展1 (1) むらのある棒でも、q = k²/p の点（反対側）の速度は0", abs(kick(pn)(-qn)) < 1e-12)
check("発展1 (1) p q が k² より小さいと O はたたく向き、大きいと逆向きに動く", kick(pn)(-0.8 * qn) > 0 > kick(pn)(-1.2 * qn))
check("発展1 (1) たたく強さを変えても、0になる点は同じ", abs(kick(pn, 5.0)(-qn)) < 1e-12)


def period(q):
    """重心から q の点で支えた実体振り子の、小さな振れの周期（質点の和から慣性モーメントとトルクを求める）"""
    piv = xg - q
    I = (dm * (xs - piv) ** 2).sum()
    tq = (dm * (xs - piv)).sum() * G
    return 2 * math.pi * math.sqrt(I / tq)


def period_other(p):
    piv = xg + p
    return 2 * math.pi * math.sqrt((dm * (xs - piv) ** 2).sum() / ((dm * (piv - xs)).sum() * G))


check("発展1 (2) p q = k² なら、O と P で支えた周期が等しく、2π√((p+q)/g)", close(period(qn), period_other(pn), 1e-9) and close(period(qn), 2 * math.pi * math.sqrt((pn + qn) / G), 1e-9))
check("発展1 (2) p = q でも周期は等しい", close(period(0.3), period_other(0.3), 1e-9))
p, q, k, M, g, L = sp.symbols("p q k M g L", positive=True)
check("発展1 (2) p(k²+q²) − q(k²+p²) = (p−q)(k²−pq)", eq(p * (k**2 + q**2) - q * (k**2 + p**2), (p - q) * (k**2 - p * q)))
check("発展1 (2) g = 4×9.87×0.993/2.00² ≈ 9.80", round(4 * 9.87 * 0.993 / 4.0, 2) == 9.80)
# (3) 直後：未知数 A, α, N の連立（M = 1）
A_, al, N_ = sp.symbols("A alpha N")
so = sp.solve([sp.Eq(M * A_, M * g - N_), sp.Eq(M * k**2 * al, p * N_), sp.Eq(A_, p * al)], [A_, al, N_], dict=True)[0]
check("発展1 (3) 直後の力 N = M g k²/(k² + p²)", eq(so[N_], M * g * k**2 / (k**2 + p**2)))
# 別の道：P を軸とした回転（固定軸の式）から重心の加速度を出して N を求める
alP = M * g * p / (M * k**2 + M * p**2)
check("発展1 (3) P を軸とする回転の式からも同じ N", eq(M * g - M * p * alP, so[N_]))
N0, NO = sp.symbols("N_0 N_O")
s0 = sp.solve([sp.Eq(N0 + NO, M * g), sp.Eq(N0 * p, NO * q)], [N0, NO], dict=True)[0]
check("発展1 (3) 取り去る前 N0 = M g q/(p + q)", eq(s0[N0], M * g * q / (p + q)))
check("発展1 (3) N = N0 となるのは k² = p q だけ", sp.solve(sp.Eq(so[N_], s0[N0]), q) == [k**2 / p])
# 説明：つり合いの棒の O に下向きの力 F を加えると、P の加速度は (F/M)(1 − pq/k²)
F = sp.symbols("F", positive=True)
check("発展1 (3) O に加えた下向きの力で P が受ける加速度は (F/M)(1 − pq/k²) で、pq = k² なら0", eq((F / M - p * (F * q) / (M * k**2)).subs(q, k**2 / p)))
k2u = 1.2**2 / 12
check("発展1 確かめ 1.2 m の一様な棒：k² = 0.12、q = 0.20、p + q = 0.80 = 2L/3", close(k2u, 0.12) and close(k2u / 0.6, 0.20) and close(0.8, 2 * 1.2 / 3))
check("発展1 確かめ 取り去る前も直後も M g/4", close(0.20 / 0.80, 0.25) and close(0.12 / (0.12 + 0.36), 0.25))
check("発展1 確かめ p → 0 で N → M g", sp.limit(so[N_], p, 0) == M * g)
check("発展1 誤り O の速度を V + qΩ とすると (J/M)(1 + pq/k²) で、0にならない", eq(1 / M + q * p / (M * k**2), (1 + p * q / k**2) / M))
Tu = 2 * sp.pi * sp.sqrt(2 * L / (3 * g))
check("発展1 誤り 一様な棒の両端で 4π²(p+q)/T² は g の 1.5 倍、約 14.7", eq(4 * sp.pi**2 * L / Tu**2, sp.Rational(3, 2) * g) and round(1.5 * G, 1) == 14.7)
check("発展1 誤り 一様な棒の両端：前は M g/2、直後は M g/4", eq(so[N_].subs({k: L / sp.sqrt(12), p: L / 2}), M * g / 4) and eq(s0[N0].subs({p: L / 2, q: L / 2}), M * g / 2))

# ══ 発展2　傾いた硬貨 ══════════════════════════════════════════════
a, V, de = 0.012, 0.60, 0.10
rho = 3 * V**2 / (2 * G * de)
check("発展2 (3) 半径 0.551 m（1.08/1.96）", round(rho, 3) == 0.551 and round(rho, 2) == 0.55 and close(3 * V**2, 1.08) and close(2 * G * de, 1.96))
check("発展2 (3) 1周 5.8 s", round(2 * math.pi * rho / V, 1) == 5.8)
check("発展2 (3) 必要な静止摩擦係数 (2/3)δ = 0.067", round(V**2 / (rho * G), 3) == 0.067 and close(V**2 / (rho * G), 2 / 3 * de))
check("発展2 (3) a/ρ = 0.022、ρ は a の約 46 倍", round(a / rho, 3) == 0.022 and round(rho / a) == 46)
check("発展2 (3) 速さが半分なら半径は 1/4、0.14 m", round(3 * 0.3**2 / (2 * G * de), 2) == 0.14)


def torque_balance(R, V=V, a=a, de=de):
    """近似を使わない定常運動：重心のまわりのトルクと dL/dt の差の、進む向きの成分（質量 1）。x 前、y 左、z 上"""
    W = V / R
    u = np.array([0, -0.0, 0.0])
    up = np.array([0, math.sin(de), math.cos(de)])        # 接点から中心へ（左へ傾く）
    e = np.array([0, math.cos(de), -math.sin(de)])        # 硬貨の軸（左向き）
    Wz = np.array([0, 0, W])
    # すべらない条件：V + (ω × (−a up))_x = 0 を満たす、軸のまわりの回転の速さを数値で求める
    f = lambda s: V + np.cross(Wz + s * e, -a * up)[0]
    s = -f(0) / (f(1) - f(0))
    w = Wz + s * e + u
    Lg = 0.5 * a * a * np.dot(w, e) * e + 0.25 * a * a * (np.dot(w, up) * up + w[0] * np.array([1.0, 0, 0]))
    force = np.array([0, V * W, G])
    return (np.cross(-a * up, force) - np.cross(Wz, Lg))[0]


lo, hi = 0.1, 5.0
for _ in range(100):
    mid = (lo + hi) / 2
    lo, hi = (lo, mid) if torque_balance(lo) * torque_balance(mid) <= 0 else (mid, hi)
check(f"発展2 (2) 近似を使わない定常運動の半径（{lo:.4f} m）と 1% 以内で一致し、曲がる向きは傾いた側", abs(lo / rho - 1) < 0.01)
r_, V_, g_, d_, a_ = sp.symbols("rho V g delta a", positive=True)
sr = sp.solve(sp.Eq(g_ * a_ * d_ - V_**2 * a_ / r_, a_ * V_**2 / (2 * r_)), r_)
check("発展2 (2) ρ = 3V²/(2gδ)", len(sr) == 1 and eq(sr[0], 3 * V_**2 / (2 * g_ * d_)))
check("発展2 (2) 自転しない物体の半径 V²/(gδ) は 2/3 倍、摩擦力のトルクは垂直抗力のトルクの 2/3", eq(V_**2 / (g_ * d_) / sr[0], sp.Rational(2, 3)) and eq((V_**2 * a_ / sr[0]) / (g_ * a_ * d_), sp.Rational(2, 3)))
tN = np.cross([0, -de * a, -a], [0, 0, G])
tf = np.cross([0, -de * a, -a], [0, V**2 / rho, 0])
check("発展2 (1) 垂直抗力のトルクは後ろ向き、左向きの摩擦力のトルクは前向き、差し引きは後ろ向き", tN[0] < 0 < tf[0] and tN[0] + tf[0] < 0)
check("発展2 (1) 角運動量は左向き（前へ転がる回転）", np.allclose(np.array([V, 0, 0]) + np.cross([0, V / a, 0], [0, 0, -a]), 0))
check("発展2 確かめ 倒すトルク 0.0118、起こすトルク 0.0078、差 0.0039、角運動量の変わり方 0.0039",
      round(G * a * de, 4) == 0.0118 and round(a * V**2 / rho, 4) == 0.0078 and round(G * a * de - a * V**2 / rho, 4) == 0.0039 and round(0.5 * a * V**2 / rho, 4) == 0.0039)
check("発展2 確かめ 加わる角運動量は、軸の回転の分の a/ρ 倍以下（約2%）", close((0.25 * a * a * V / rho) / (0.5 * a * V), 0.5 * a / rho) and round(100 * a / rho) == 2)
check("発展2 誤り トルク0とすると 0.37 m", round(V**2 / (G * de), 2) == 0.37)
check("発展2 誤り 接点のまわりで書くと V²/(2gδ) = 0.18 m", round(V**2 / (2 * G * de), 2) == 0.18)
check("発展2 誤り 摩擦力を外向きにすると gδ = −V²/ρ + V²/(2ρ) < 0", sp.simplify(-V_**2 / r_ + V_**2 / (2 * r_)).is_negative)

# ══ 発展3　前へ投げた工具 ═══════════════════════════════════════════
X, Y, r0, w, t, v = sp.symbols("x y r_0 omega t v", positive=True)
eps = sp.symbols("eps")
rr = sp.sqrt((r0 + eps * X)**2 + (eps * Y)**2)
ax = -r0**3 * w**2 * (r0 + eps * X) / rr**3 + w**2 * (r0 + eps * X)
ay = -r0**3 * w**2 * eps * Y / rr**3 + w**2 * eps * Y
check("発展3 (1) 引力と遠心力の和の1次は (3ω²x, 0)", eq(sp.series(ax, eps, 0, 2).removeO(), 3 * w**2 * X * eps) and eq(sp.series(ay, eps, 0, 2).removeO(), 0))
check("発展3 (1) 引力の1次：−ω²r0 + 2ω²x と −ω²y", eq(sp.series(ax - w**2 * (r0 + eps * X), eps, 0, 2).removeO(), -w**2 * r0 + 2 * w**2 * X * eps))
GMs = w**2 * r0**3
check("発展3 もう一歩 3ω²x のうち 2ω²x が引力のちがい（2GMx/r0³）、ω²x が遠心力のちがい", eq(sp.diff(-GMs / (r0 + X)**2, X).subs(X, 0), 2 * w**2) and eq(sp.diff(w**2 * (r0 + X), X), w**2))
vx, vy = sp.symbols("v_x v_y")
cor = -2 * sp.Matrix([0, 0, w]).cross(sp.Matrix([vx, vy, 0]))
check("発展3 (1) コリオリ力の加速度 (2ωy', −2ωx')", eq(cor[0], 2 * w * vy) and eq(cor[1], -2 * w * vx))
T3 = 92 * 60.0
w3 = 2 * math.pi / T3
r3 = 6.8e6
hill = lambda _t, y: np.array([y[2], y[3], 3 * w3**2 * y[0] + 2 * w3 * y[3], -2 * w3 * y[2]])
v3 = 0.10
for name, ini, fx, fy in (
        ("前へ", [0, 0, 0, v3], lambda s: 2 * v3 / w3 * (1 - math.cos(w3 * s)), lambda s: -3 * v3 * s + 4 * v3 / w3 * math.sin(w3 * s)),
        ("外へ", [0, 0, v3, 0], lambda s: v3 / w3 * math.sin(w3 * s), lambda s: -2 * v3 / w3 * (1 - math.cos(w3 * s)))):
    good = all(np.allclose(rk4(hill, ini, 0, s, 2000)[:2], [fx(s), fy(s)], atol=1e-4) for s in np.linspace(0.1, 1.0, 7) * T3)
    check(f"発展3 (2) {name}投げた x(t)、y(t) が、運動方程式の数値解と一致", good)
check("発展3 (2) T = 5520 s、ω = 1.14e-3、v/ω = 88 m、4v/ω = 351 m、3vT = 1656 m",
      T3 == 5520 and sig(w3, 3) == 1.14e-3 and round(v3 / w3) == 88 and round(4 * v3 / w3) == 351 and round(3 * v3 * T3) == 1656 and sig(3 * v3 * T3, 2) == 1700)
tt = sp.symbols("tau", real=True)
check("発展3 (2) 外へ投げた道筋は楕円（中心が 2v/ω 後ろ、半分の長さ v/ω と 2v/ω）", eq(sp.sin(tt)**2 + ((-2 * (1 - sp.cos(tt)) + 2) / 2)**2, 1))
# 近似しない引力の軌道（慣性系）で1周後の位置
GMn = w3**2 * r3**3
orb = lambda _t, y: np.array([y[2], y[3], -GMn * y[0] / math.hypot(y[0], y[1])**3, -GMn * y[1] / math.hypot(y[0], y[1])**3])
ye = rk4(orb, [r3, 0, 0, r3 * w3 + v3], 0, T3, 6000)
check("発展3 (3) 近似しない引力の軌道でも、1周後に約 1.7 km 後ろ、高さのずれは 1 m 以下", abs(r3 * math.atan2(ye[1], ye[0]) + 1656) < 5 and abs(math.hypot(ye[0], ye[1]) - r3) < 1)
ym = rk4(orb, [r3, 0, 0, r3 * w3 + v3], 0, T3 / 2, 3000)
check("発展3 (2) 半周で、いちばん外（約 351 m 外側）", abs(math.hypot(ym[0], ym[1]) - r3 - 351) < 1)
VV, vv = sp.symbols("V vv", positive=True)
En = (VV + vv)**2 / 2 - VV**2
anew = -r0 * VV**2 / (2 * En)
check("発展3 (3) 長半径 r0(1 + 2v/V)、周期 T(1 + 3v/V)（1次）", eq(sp.diff(anew, vv).subs(vv, 0), 2 * r0 / VV) and eq(sp.diff((anew / r0)**sp.Rational(3, 2), vv).subs(vv, 0), 3 / VV))
check("発展3 確かめ V = 2π×6.8e6/5520 = 7.7e3 m/s、周期の延び 0.21 s", sig(2 * math.pi * 6.8e6 / 5520, 2) == 7.7e3 and sig(r3 * w3, 2) == 7.7e3 and round(3 * v3 * T3 / (r3 * w3), 2) == 0.21)
check("発展3 誤り 引力を ω²r0 のままにすると x'' = −3ω²x + 2ωv、周期は 1/√3 = 0.58 倍", eq(w**2 * X + 2 * w * (v - 2 * w * X), -3 * w**2 * X + 2 * w * v) and round(1 / math.sqrt(3), 2) == 0.58)
check("発展3 誤り v T = 552 m", round(v3 * T3) == 552)

# ══ 発展4　α 粒子が入れない領域 ════════════════════════════════════
psi = sp.symbols("psi", positive=True)
b, c4, be = sp.symbols("b c beta", positive=True)      # c = κ/(2E)
u = sp.sin(psi) / b - c4 / b**2 * (1 - sp.cos(psi))
check("発展4 (1) 軌道の式 u'' + u = −κ/(2Eb²) と、u(0) = 0、u'(0) = 1/b を満たす", eq(sp.diff(u, psi, 2) + u, -c4 / b**2) and u.subs(psi, 0) == 0 and eq(sp.diff(u, psi).subs(psi, 0), 1 / b))
# 運動方程式を時刻で追った軌道と比べる（m = 1、v0 = 1、κ = 1 で E = 1/2、κ/E = 2）
newt = lambda _t, y: np.array([y[2], y[3], y[0] / math.hypot(y[0], y[1])**3, y[1] / math.hypot(y[0], y[1])**3])
for bb in (0.5, 2.0):
    y0 = [-4000.0, bb, 1.0, 0.0]
    y1 = rk4(newt, y0, 0, 3980, 40000)
    good = True
    for _ in range(12):
        y1 = rk4(newt, y1, 0, 5, 4000)
        ps = math.atan2(y1[1], -y1[0])
        good &= close(1 / math.hypot(y1[0], y1[1]), math.sin(ps) / bb - (1 - math.cos(ps)) / bb**2, 0, 1e-3)
    check(f"発展4 (1) b = {bb}：運動方程式を時刻で追った軌道が式の上にある", good)
um = be * sp.sin(psi) - c4 * (1 - sp.cos(psi)) * be**2
bs = sp.solve(sp.diff(um, be), be)[0]
check("発展4 (2) 1/r の最大は E(1 + cosψ)/(2κ)", all(close(um.subs(be, bs).subs({c4: 0.8, psi: x}), (1 + math.cos(x)) / 3.2, 1e-9) for x in (0.3, 1.2, 2.5)))
check("発展4 (2) そのとき 1/b = E sinψ/(κ(1 − cosψ))", eq(bs, sp.sin(psi) / (2 * c4 * (1 - sp.cos(psi)))))
check("発展4 (2) 境は s² = (4κ/E)(X + κ/E)（κ/E = 1 の単位で）", all(close((2 / (1 + math.cos(x)) * math.sin(x))**2, 4 * (-2 / (1 + math.cos(x)) * math.cos(x) + 1), 1e-9) for x in (0.4, 1.5, 2.6)))
good = touch = True
for bb in (0.1, 0.5, 1.0, 2.5, 6.0):
    ps = np.linspace(1e-3, 2 * math.atan(2 * bb) - 1e-6, 20001)
    uu = np.sin(ps) / bb - 0.5 / bb**2 * (1 - np.cos(ps))
    ratio = uu * 2 / (1 + np.cos(ps))                  # 1 以下なら境の外
    good &= ratio.max() <= 1 + 1e-9
    touch &= ratio.max() > 1 - 1e-6 and close(ps[ratio.argmax()], 2 * math.atan(bb), 1e-3)
check("発展4 (2) どの軌道も境の内側に入らず、ちょうど1か所で触れる（図2）", good and touch)
nroots = []
for fac in (1.3, 1.0001, 0.9):
    x = 1.2
    rts = np.roots([0.5 * (1 - math.cos(x)), -math.sin(x), 1 / (fac * 2 / (1 + math.cos(x)))])
    nroots.append(sum(1 for z in rts if abs(z.imag) < 1e-12 and z.real > 0))
check("発展4 (2) 境の外の点には正の解が2つ、内側には0", nroots == [2, 2, 0])
ka, E4, D4 = 3.65e-26, 8.0e-13, 1.0e-10
c0 = ka / E4
check("発展4 (3) κ = 2×79×2.31e-28 = 3.65e-26", sig(2 * 79 * 2.31e-28, 3) == 3.65e-26)
check("発展4 (3) 問題文の κ/E = 4.56e-14 m、真横 9.1e-14 m（丸めた κ/E からも同じ）", sig(c0, 3) == 4.56e-14 and sig(2 * c0, 2) == 9.1e-14 and sig(2 * 4.56e-14, 2) == 9.1e-14)
sh = math.sqrt(4 * c0 * (D4 + c0))
check("発展4 (3) 影の半径 4.3e-12 m、近似しても同じ、原子の約4%、κ/E の約94倍", sig(sh, 2) == 4.3e-12 and sig(math.sqrt(4 * c0 * D4), 2) == 4.3e-12 and round(100 * sh / D4) == 4 and round(sh / c0) == 94)
check("発展4 (3) κ/E は D の約 1/2000（1/2192）", 1500 < D4 / c0 < 2500)
bf = math.sqrt(c0 * D4)
check("発展4 (3) ふちに来る粒子の b = 2.1e-12 m、κ/E の約47倍", sig(bf, 2) == 2.1e-12 and round(bf / c0) == 47)
bg = np.linspace(0.2, 5, 20001) * bf
check("発展4 (3) b + κD/(Eb) の最小は 2√(κD/E) で、影の半径と 0.1% 以内で一致", close((bg + c0 * D4 / bg).min(), 2 * bf, 1e-6) and close(2 * bf, sh, 1e-3))
check("発展4 (3) θ ≈ κ/(Eb)：ふちの粒子で正確な角と 0.1% 以内", close(2 * math.atan(c0 / (2 * bf)), c0 / bf, 1e-3))
bq = 1.7
po = 2 * math.atan(2 * bq)                            # κ/(2E) = 1/2 の単位で
check("発展4 確かめ 去る向きで1/r = 0、tan(θ/2) = κ/(2Eb)", abs(math.sin(po) / bq - 0.5 / bq**2 * (1 - math.cos(po))) < 1e-12 and close(math.tan((math.pi - po) / 2), 0.5 / bq))
check("発展4 確かめ κ → 0 で r sinψ = b", eq(u.subs(c4, 0) * b, sp.sin(psi)))
far = True
for bb in (0.01, 0.3, 1.0, 5.0, 40.0):
    ps = np.linspace(1e-3, 2 * math.atan(2 * bb) * 0.999, 4001)
    far &= bool(np.all(np.diff(np.sin(ps) / (np.sin(ps) / bb - 0.5 / bb**2 * (1 - np.cos(ps)))) > 0))
check("発展4 誤り どの粒子も、軸からの距離 r sinψ は増えるだけで、真後ろの軸の上には来ない", far)
check("発展4 もう一歩 引力では 1/r が 1/b とともにいくらでも大きくなる", all(z * math.sin(x) + z * z * (1 - math.cos(x)) > z * z * 0.001 for x in (0.1, 1, 3) for z in (1e2, 1e4, 1e6)))

# ══ 発展5　小さな角の数え方 ═════════════════════════════════════════
Cn = lambda kk: simpson(lambda z: np.cos(z)**(kk - 1), -math.pi / 2, math.pi / 2)
Cd = lambda kk: 2 * simpson(lambda z: 1 / (1 + z * z)**((kk + 1) / 2), 0, 400, 400000)
check("発展5 (1) C_2 = 2、C_3 = π/2（s のままの積分とも一致）", close(Cn(2), 2, 1e-8) and close(Cn(3), math.pi / 2, 1e-8) and close(Cd(2), 2, 1e-4) and close(Cd(3), math.pi / 2, 1e-5))


def deflect(kk, bb, R=3000.0):
    """力 1/r^k（m = v0 = 1）で、衝突径数 bb の粒子が曲がる角（運動方程式を、O に近いところほど細かい刻みで追う）"""
    y = np.array([-R, bb, 1.0, 0.0])
    f = lambda _t, z: np.array([z[2], z[3], z[0] / math.hypot(z[0], z[1])**(kk + 1), z[1] / math.hypot(z[0], z[1])**(kk + 1)])
    s = 0.0
    while y[0] < R:
        h = 0.02 * math.hypot(y[0], y[1])
        y = rk4(f, y, s, s + h, 1)
        s += h
    return math.atan2(y[3], y[2])


for kk, bb in ((2, 60.0), (3, 12.0), (5, 4.0)):
    pr = Cn(kk) / bb**(kk - 1)
    th = deflect(kk, bb)
    check(f"発展5 (1) k = {kk}：θ ≈ C_k β/(m v0² b^(k−1)) が運動方程式の数値解と 4% 以内（{th:.5f} と {pr:.5f}）", close(th, pr, 4e-2))
check("発展5 (1) k = 2：正確な関係の小さな角の近似 2β/(m v0² b)", eq(sp.diff(2 * sp.atan(X), X).subs(X, 0), 2))
th_ = sp.symbols("theta", positive=True)
D_ = sp.symbols("D", positive=True)
for kk, e_ in ((2, -4), (3, -3), (6, sp.Rational(-12, 5))):
    bk = (D_ / th_)**sp.Rational(1, kk - 1)
    ds = bk / th_ * -sp.diff(bk, th_)
    check(f"発展5 (2) k = {kk}：微分断面積は D^(2/(k−1)) θ^({e_})/(k−1)", eq(sp.powsimp(ds / (D_**sp.Rational(2, kk - 1) * th_**e_)), sp.Rational(1, kk - 1)) and e_ == -2 - sp.Rational(2, kk - 1))
check("発展5 (2) k = 2 の式は、ラザフォードの公式の小さな角の近似と一致（D = κ/E）", eq(sp.limit((D_ / 4)**2 / sp.sin(th_ / 2)**4 * th_**4 / D_**2, th_, 0), 1))
check("発展5 (2) k = 100 でも、θ0 を小さくすると πb² は大きくなり続ける", all((1e-3**(-2 / (kk - 1))) > 1 and (1e-90**(-2 / (kk - 1))) > (1e-3**(-2 / (kk - 1))) for kk in (2, 3, 10, 100)))
check("発展5 (3) 比 1/8 = 2^(−3) から k = 3、k = 2 なら 1/16 倍で 50 個", sp.solve(sp.Eq(2 + 2 / (k - 1), 3), k) == [3] and 800 / 16 == 50 and 100 / 800 == 2**-3)
check("発展5 (3) エネルギー2倍：k = 3 で 400 個、k = 2 で 200 個", 800 * 0.5**(2 / 2) == 400 and 800 * 0.5**(2 / 1) == 200)
# k = 3 の正確な解 θ = π(1 − 1/√(1+ε))、ε = β/(m v0² b²)
b2 = lambda x: 1 / ((1 - x / math.pi)**-2 - 1)         # β/(m v0²) = 1 の単位で b²


def dsdo(x, h=1e-5):
    return abs(b2(x + h) - b2(x - h)) / (2 * h) / (2 * math.sin(x))


check("発展5 確かめ k = 3 の正確な式が、運動方程式の数値解と一致", close(deflect(3, 1.5, 2000.0), math.pi * (1 - 1 / math.sqrt(1 + 1 / 1.5**2)), 2e-3))
rat = dsdo(math.radians(2)) / dsdo(math.radians(4))
check(f"発展5 確かめ 正確な式での 2°と4°の比 約 8.00（{rat:.4f}）", round(rat, 2) == 8.00)
check("発展5 確かめ ε が小さいとき θ ≈ (π/2)ε", eq(sp.diff(sp.pi * (1 - 1 / sp.sqrt(1 + X)), X).subs(X, 0), sp.pi / 2))
check("発展5 誤り 力の大きさを積分すると π で、2 の約 1.6 倍", close(2 * simpson(lambda z: 1 / (1 + z * z), 0, 4000, 400000), math.pi, 1e-3) and round(math.pi / 2, 1) == 1.6)
check("発展5 誤り sinθ を忘れるとべきは −1 − 2/(k−1)、k = 2 で −3 乗。記録からは k = 2 と読む", -1 - 2 / (2 - 1) == -3)

# ══ 総合1　2つの球の衝突 ═══════════════════════════════════════════
V1, R1, mu = 2.0, 0.0285, 0.20
h, Rs, Vs = sp.symbols("h R V", positive=True)
check("総合1 (1) Rω = (5h/2R)V で、V = Rω となるのは h = 2R/5", sp.solve(sp.Eq(Rs * (Vs * h / (sp.Rational(2, 5) * Rs**2)), Vs), h) == [2 * Rs / 5])
check("総合1 (2) 角速度 (0, V/R, 0) で、台に触れている点の速度は0", np.allclose(np.array([V1, 0, 0]) + np.cross([0, V1 / R1, 0], [0, 0, -R1]), 0))


def collide(ph):
    """的球との弾性衝突を、力積の式（中心を結ぶ向きの成分の入れかえ）で計算する"""
    nn = np.array([math.cos(ph), -math.sin(ph), 0])
    v0 = np.array([V1, 0, 0])
    return v0 - np.dot(v0, nn) * nn, np.dot(v0, nn) * nn


def slide(v, wv, dt=5e-5):
    """台の上のすべりを、小さな時間の刻みで追う（質量 1）。最後の速度、時間、すべる向きの記録を返す"""
    rc = np.array([0, 0, -R1])
    v, wv = np.array(v, float), np.array(wv, float)
    s, dirs = 0.0, []
    while True:
        uu = v + np.cross(wv, rc)
        nu = np.linalg.norm(uu)
        if nu < 3e-5:
            return v, s, dirs
        dirs.append(uu / nu)
        fr = -mu * G * uu / nu
        step = min(dt, nu / (3.5 * mu * G))
        v = v + fr * step
        wv = wv + np.cross(rc, fr) / (0.4 * R1 * R1) * step
        s += step


for deg in (15, 30, 60):
    ph = math.radians(deg)
    v1, vt = collide(ph)
    check(f"総合1 (3) φ = {deg}°：v1 = V(sin²φ, sinφcosφ, 0)、曲がる角 90° − φ、運動量とエネルギーも保存",
          np.allclose(v1, [V1 * math.sin(ph)**2, V1 * math.sin(ph) * math.cos(ph), 0]) and close(math.degrees(math.atan2(v1[1], v1[0])), 90 - deg)
          and np.allclose(v1 + vt, [V1, 0, 0]) and close(v1 @ v1 + vt @ vt, V1**2))
    cm = v1 - np.array([V1 / 2, 0, 0])
    Th = math.atan2(cm[1], cm[0])
    check(f"総合1 (3) φ = {deg}°：重心の座標系で速さ V/2、2R sinφ = 2R cos(Θ/2)", close(np.linalg.norm(cm), V1 / 2) and close(math.sin(ph), math.cos(Th / 2)))
    vf, ts, dirs = slide(v1, [0, V1 / R1, 0])
    check(f"総合1 (5) φ = {deg}°：すべる向きは (−cosφ, sinφ) のまま変わらない", np.allclose(dirs[0], [-math.cos(ph), math.sin(ph), 0]) and np.allclose(dirs[len(dirs) // 2], dirs[0], atol=1e-6) and np.allclose(dirs[-1], dirs[0], atol=1e-4))
    check(f"総合1 (5) φ = {deg}°：加速度 μ'g(cosφ, −sinφ) は v1 と垂直", abs(np.dot(v1, [math.cos(ph), -math.sin(ph), 0])) < 1e-12)
    check(f"総合1 (6) φ = {deg}°：最後の速度 (5/7)v1 + (2/7)(V,0,0)、時間 2V cosφ/(7μ'g)", np.allclose(vf, 5 / 7 * v1 + 2 / 7 * np.array([V1, 0, 0]), atol=1e-3) and close(ts, 2 * V1 * math.cos(ph) / (7 * mu * G), 1e-3))
    tn = math.tan(ph)
    check(f"総合1 (7) φ = {deg}°：tanθ_f = 5tanφ/(7tan²φ + 2)", close(vf[1] / vf[0], 5 * tn / (7 * tn**2 + 2), 2e-3))
check("総合1 (4) 台の上の割合 1/√2 = 0.71、空間では 1/2", round(2 * math.sqrt(2) / 4, 2) == 0.71 and close(math.cos(math.pi / 4)**2, 0.5))
rng = np.random.default_rng(7)
bl = rng.uniform(-1, 1, 400000)
xy = rng.uniform(-1, 1, (600000, 2))
bd = np.hypot(xy[:, 0], xy[:, 1])
bd = bd[bd < 1]
big = lambda z: np.mean(2 * np.arccos(np.abs(z)) > math.pi / 2)
check("総合1 (4) 乱数で選んだ衝突径数でも 0.71 と 0.50", abs(big(bl) - 0.7071) < 3e-3 and abs(big(bd) - 0.5) < 3e-3)
f3 = lambda d: math.degrees(math.atan(5 * math.tan(math.radians(d)) / (7 * math.tan(math.radians(d))**2 + 2)))
ds_ = np.arange(1, 9000) / 100
vs_ = np.array([f3(d) for d in ds_])
check("総合1 (7) 最大は φ = 28.1°で 33.7°、√(2/7) = 0.535、5/(2√14) = 0.668", round(ds_[vs_.argmax()], 1) == 28.1 and round(vs_.max(), 1) == 33.7 and round(math.sqrt(2 / 7), 3) == 0.535 and round(5 / (2 * math.sqrt(14)), 3) == 0.668 and round(5 / (2 * 3.74), 3) == 0.668)
check("総合1 (7) 問題文の tan の値：tan15° = 0.268、√14 = 3.74、0.535・0.556・0.668 の角は 28.1°・29.1°・33.7°",
      round(math.tan(math.radians(15)), 3) == 0.268 and round(math.sqrt(14), 2) == 3.74 and [round(math.degrees(math.atan(z)), 1) for z in (0.535, 0.556, 0.668)] == [28.1, 29.1, 33.7])
check("総合1 (7) φ = 15°で 0.535（約28°）、45°で 0.556（約29°）", round(5 * 0.268 / (7 * 0.268**2 + 2), 3) == 0.535 and round(5 / 9, 3) == 0.556 and round(f3(15)) == 28 and round(f3(45)) == 29)
band = [f3(d) for d in np.linspace(15, 45, 301)]
check("総合1 (7) 15°〜45°では 28°から34°のあいだで、幅は6度ほど", min(band) >= 28 and max(band) <= 34 and round(max(band) - min(band)) == 6)
t8 = 2.5 / 2.0
cr = OM * math.sin(math.pi / 4) * 2.0 * t8**2
sh8 = 0.5 * 5 / 7 * 0.10 * t8**2
check("総合1 (8) コリオリ力のずれ 1.6e-4 m = 0.16 mm、船では 0.056 m、比は約 350", sig(cr, 2) == 1.6e-4 and round(sh8, 3) == 0.056 and sig(sh8 / cr, 2) == 350)
# 船の台：横への動きを、中心と回転の連立で解く
a8, f8 = sp.symbols("a8 f8")
s8 = sp.solve([sp.Eq(a8, 0.10 - f8), sp.Eq(sp.Rational(2, 5) * a8, f8)], [a8, f8], dict=True)[0]
check("総合1 (8) 転がる球の横への加速度は (5/7)A", close(s8[a8], 5 / 7 * 0.10))


def rolling_coriolis():
    """回転座標系で、転がる球の中心の力と、球の各部分にはたらくコリオリ力のトルク（dL/dt = N − Ω×L）を入れて追う"""
    Om = np.array([0, 0, OM * math.sin(math.pi / 4)])
    I = 0.4 * R1**2
    up = np.array([0, 0, 1.0])
    v = np.array([2.0, 0, 0])
    x = np.zeros(3)
    N = 2000
    dt = t8 / N
    for _ in range(N):
        wv = np.cross(up, v) / R1
        # 未知の摩擦力 f：a = F + f、I dω/dt = (−R up)×f − Ω×Iω、a = R dω/dt × up
        Fc = -2 * np.cross(Om, v)
        gy = -np.cross(Om, I * wv)
        rhs = R1 / I * np.cross(gy, up)
        f = (rhs - Fc) / (1 + R1**2 / I)
        ac = Fc + f
        x = x + v * dt + ac * dt * dt / 2
        v = v + ac * dt
    return -x[1]


check("総合1 もう一歩 球の回転まで入れたコリオリ力のずれは約 0.14 mm（6/7 倍）", round(rolling_coriolis() * 1e3, 2) == 0.14 and close(rolling_coriolis(), 6 / 7 * cr, 1e-3))
ph = math.radians(30)
v1, vt = collide(ph)
vf = 5 / 7 * v1 + 2 / 7 * np.array([V1, 0, 0])
check("総合1 確かめ φ = 30°：進む分 0.25、回転の分 0.40、合計 0.65、最後の速さの2乗 0.31、7/5 倍で 0.44",
      close(v1 @ v1 / V1**2, 0.25) and close(2 / 5, 0.40) and round(vf @ vf / V1**2, 2) == 0.31 and round(1.4 * (vf @ vf) / V1**2, 2) == 0.44)
v0f, _, _ = slide([0, 0, 0], [0, V1 / R1, 0])
check("総合1 確かめ φ → 0 では、残った回転で (2/7)V の速さで前へ転がる", np.allclose(v0f, [2 / 7 * V1, 0, 0], atol=1e-3))
check("総合1 誤り φ = 30°：直後の向き 60°、本当は 33.7°", close(math.degrees(math.atan2(v1[1], v1[0])), 60) and round(f3(30), 1) == 33.7)
check("総合1 誤り 摩擦力を進む向きと逆にすると、最後の速さは V sinφ より小さい", np.linalg.norm(v1) - mu * G * 0.05 < V1 * math.sin(ph) and close(np.linalg.norm(v1), V1 * math.sin(ph)))
vtf, _, dt_ = slide(vt, [0, 0, 0])
check("総合1 もう一歩 的球は (5/7)V cosφ で転がる。回転のない球は曲がらない", close(np.linalg.norm(vtf), 5 / 7 * V1 * math.cos(ph), 1e-3) and np.linalg.norm(np.cross(vtf, vt)) < 1e-9)

print()
print("まとめ：" + ("すべて OK" if ok_all else "NG があります"))
sys.exit(0 if ok_all else 1)
