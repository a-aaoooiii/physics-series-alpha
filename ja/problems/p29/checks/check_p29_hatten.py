#!/usr/bin/env python3
"""問題集 第29巻「特殊相対論Ⅰ」発展1〜5・総合1 の検算（丙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・ヒントの数値を、解説の式をなぞらずに確かめる。
できごとの座標を直接変換する、光を小さな区間ごとに追う、近似なしの式を数値で解く、SymPy で恒等式を示す、の4つを主に使う。
使い方: python3 -B ja/problems/p29/checks/check_p29_hatten.py   （各行が OK なら合格）"""
import math
import random
import sys
from fractions import Fraction as Fr

import numpy as np
import sympy as sp
from scipy.optimize import brentq

random.seed(20261226)
pi = math.pi
c = 3.0e8
ng = 0


def check(name, cond):
    global ng
    good = bool(cond)
    print(("OK  " if good else "NG  ") + name)
    if not good:
        ng += 1


def eq(a, b, tol=1e-9):
    return abs(float(a) - float(b)) <= tol * max(1.0, abs(float(b)))


def sig(x, n):
    """x を有効数字 n けたに四捨五入した値（丸める前の値から）"""
    return float(f"{x:.{n - 1}e}")


def zero(e):
    return sp.simplify(sp.together(sp.expand(e))) == 0


def g(b):
    return 1 / math.sqrt(1 - b * b)


def L(b, ct, x):
    """S → S′（S′ は S に対して +x の向きに βc）"""
    return g(b) * (ct - b * x), g(b) * (x - b * ct)


def Li(b, ct, x):
    return L(-b, ct, x)


# ══ 発展1　輪にそって、時計をそろえる ══════════════════════════════
# (1) となりの時計へ、それぞれの場所の慣性系で光を往復させてそろえる手順を、S で追う（c = 1、R = 1）。
#     時計 k の読み＝(S の時刻)/γ + off_k。となりとの間隔 dℓ を光が往復し、折り返しの時刻を (t1+t2)/2 と決める。
def ring_offset(V, N):
    dl = 2 * pi / N
    off, t = 0.0, 0.0
    for _ in range(N):
        t1 = t
        tr = t1 + dl / (1 - V)          # 前の時計に追いつく（S）
        t2 = tr + dl / (1 + V)          # もどりは向かってくる時計と出会う
        read_b = ((t1 / g(V) + off) + (t2 / g(V) + off)) / 2  # 折り返しのときの、前の時計の読み
        off = read_b - tr / g(V)
        t = t2 + 0.37 * dl              # 次の作業までの待ち時間は何でもよい
    return off


for V in (0.05, 0.3, 0.6, 0.9):
    check(f"発展1 (1) 光の往復で1周そろえると、N 番は 2πγRV/c² だけ遅れる（β = {V}、作業の時刻はばらばら）",
          eq(ring_offset(V, 5000), -2 * pi * g(V) * V, 1e-8))
check("発展1 (1) S で同時・間隔 Δℓ の2つのできごとは S′ で Δt′ = −γVΔℓ/c²", eq(L(0.6, 0.0, 0.01)[0], -g(0.6) * 0.6 * 0.01))
check("発展1 (1) 向きの違いの影響：N·(2π/N)² は N に反比例して小さくなる", eq(1000 * (2 * pi / 1000) ** 2 / (10000 * (2 * pi / 10000) ** 2), 10))
# (2) 光を小さな刻みで追う
for V in (0.3, 0.6):
    tp = brentq(lambda t: t - (2 * pi + V * t), 0, 1e4)
    tm = brentq(lambda t: t + V * t - 2 * pi, 0, 1e4)
    d = 2 * pi * g(V) * V
    check(f"発展1 (2) t₊ − t₋ = γ²·4πRV/c²、0番の時計で 4πγRV/c² = 2δ（β = {V}）", eq(tp - tm, g(V) ** 2 * 4 * pi * V) and eq((tp - tm) / g(V), 2 * d))
    T0 = 2 * pi * g(V)
    check(f"発展1 (2) 0番の時計で T₀ + δ と T₀ − δ（T₀ = 2πγR/c、β = {V}）", eq(tp / g(V), T0 + d) and eq(tm / g(V), T0 - d))
check("発展1 確かめ β = 0.60、2πR/c = 1.0 μs：S で 2.5・0.625、0番で 2.0・0.50、T₀ = 1.25、δ = 0.75 μs",
      eq(1 / 0.4, 2.5) and eq(1 / 1.6, 0.625) and eq(2.5 / g(0.6), 2.0) and eq(0.625 / g(0.6), 0.5) and eq(g(0.6), 1.25) and eq(g(0.6) * 0.6, 0.75))
check("発展1 誤り2 S の差 1.875 μs（≈ 1.9）を、そのまま使うと 1.5 μs と合わない", eq(2.5 - 0.625, 1.875) and round(1.875 + 1e-12, 1) == 1.9 and eq(2 * 0.75, 1.5))
# (3) 飛行機（近似なしの進み方と、速度の合成まで入れて計算）
R, V, w = 6.4e6, 465.0, 250.0
T = 2 * pi * R / w
check("発展1 (3) 1周の時間 1.6×10⁵ s、約45時間", sig(T, 2) == 1.6e5 and round(T / 3600) == 45)
check("発展1 (3) 2×3.14×6.4×10⁶/250 も 1.6×10⁵ s", sig(2 * 3.14 * 6.4e6 / 250, 2) == 1.6e5)


def slow(u):  # √(1−u²/c²) − 1 をけた落ちなしで
    x = (u / c) ** 2
    return -x / (1 + math.sqrt(1 - x))


def plane(w_, sgn):
    T_ = 2 * pi * R / w_
    return T_ * (slow(V + sgn * w_) - slow(V))


E, W = plane(w, +1), plane(w, -1)
check(f"発展1 (3) 東回り 2.6×10⁻⁷ s の遅れ（{E:.3e}）、西回り 1.5×10⁻⁷ s の進み（{W:.3e}）", sig(E, 2) == -2.6e-7 and sig(W, 2) == 1.5e-7)
check("発展1 (3) 式 −πR(2V+w)/c²、+πR(2V−w)/c² と一致", eq(E / (-pi * R * (2 * V + w) / c**2), 1, 1e-6) and eq(W / (pi * R * (2 * V - w) / c**2), 1, 1e-6))
check("発展1 (3) πR = 2.01×10⁷、πR/c² = 2.23×10⁻¹⁰、1180 と 680", sig(pi * R, 3) == 2.01e7 and sig(pi * R / c**2, 3) == 2.23e-10 and 2 * V + w == 1180 and 2 * V - w == 680)
check("発展1 (3) 2機の差 4.2×10⁻⁷ s、δ = 2.1×10⁻⁷ s", sig(W - E, 2) == 4.2e-7 and sig(2 * pi * R * V / c**2, 2) == 2.1e-7)
check("発展1 (3) 差は w によらない（w = 20, 100, 250, 400 m/s）", all(eq((plane(q, -1) - plane(q, 1)) / (4 * pi * R * V / c**2), 1, 1e-6) for q in (20.0, 100.0, 250.0, 400.0)))
d = 2 * pi * R * V / c**2
check("発展1 (3) 東 −δ − πRw/c²、西 +δ − πRw/c²、πRw/c² = 5.6×10⁻⁸ s", eq(E / (-d - pi * R * w / c**2), 1, 1e-6) and eq(W / (d - pi * R * w / c**2), 1, 1e-6) and sig(pi * R * w / c**2, 2) == 5.6e-8 and eq(T * w**2 / (2 * c**2), pi * R * w / c**2))
check("発展1 誤り3 地面に対する速さだけだと、どちらも 5.6×10⁻⁸ s の遅れで、差は0", sig(-T * slow(w), 2) == 5.6e-8)
check("発展1 (3) 丸めた 2.6 + 1.5 は 4.1、丸める前の値の差は 4.2", round(2.6 + 1.5, 1) == 4.1 and sig(W - E, 2) == 4.2e-7)
check("発展1 もう一歩 δ は光で 62 m", round(d * c) == 62)

# ══ 発展2　直角な2つの速さ ═════════════════════════════════════════
def Bx(b):
    return np.array([[g(b), -g(b) * b, 0], [-g(b) * b, g(b), 0], [0, 0, 1.0]])


def By(b):
    return np.array([[g(b), 0, -g(b) * b], [0, 1.0, 0], [-g(b) * b, 0, g(b)]])


def origin_vel(A):
    """新しい系の原点の、もとの系での速度（A の逆行列から）"""
    v = np.linalg.inv(A) @ np.array([1.0, 0, 0])
    return np.array([v[1] / v[0], v[2] / v[0]])


b1, b2 = 0.6, 0.8
YX, XY = By(b2) @ Bx(b1), Bx(b1) @ By(b2)
uA, uB = origin_vel(YX), origin_vel(XY)
check("発展2 (1) x が先 (0.60, 0.64)c、y が先 (0.36, 0.80)c", np.allclose(uA, (0.60, 0.64)) and np.allclose(uB, (0.36, 0.80)))
check("発展2 (1) 速さの2乗はどちらも 0.7696、0.88c", eq(uA @ uA, 0.7696) and eq(uB @ uB, 0.7696) and round(math.sqrt(0.7696), 2) == 0.88)
check("発展2 (1) 左上の成分 γ₁γ₂ = 25/12、√(1−(12/25)²) = √0.7696", eq(YX[0, 0], 25 / 12) and eq(1 - (12 / 25) ** 2, 0.7696) and eq(g(math.sqrt(0.7696)), 25 / 12))
G1, G2, B1, B2 = sp.symbols("gamma_1 gamma_2 beta_1 beta_2", positive=True)
Xs = sp.Matrix([[G1, -G1 * B1, 0], [-G1 * B1, G1, 0], [0, 0, 1]])
Ys = sp.Matrix([[G2, 0, -G2 * B2], [0, 1, 0], [-G2 * B2, 0, G2]])
YXs = sp.Matrix([[G1 * G2, -G1 * G2 * B1, -G2 * B2], [-G1 * B1, G1, 0], [-G1 * G2 * B2, G1 * G2 * B1 * B2, G2]])
check("発展2 (1) YX の9つの成分", (Ys * Xs - YXs).expand() == sp.zeros(3))
check("発展2 (1) (YX)ᵀ = XY", ((Ys * Xs).T - Xs * Ys).expand() == sp.zeros(3))
for _ in range(3):
    p, q = random.uniform(0.05, 0.95), random.uniform(0.05, 0.95)
    s1, s2 = origin_vel(By(q) @ Bx(p)), origin_vel(Bx(p) @ By(q))
    check(f"発展2 (1) β₁ = {p:.2f}, β₂ = {q:.2f} でも速さは同じで、式 (β₁, β₂/γ₁)、(β₁/γ₂, β₂) のとおり",
          eq(np.hypot(*s1), np.hypot(*s2)) and np.allclose(s1, (p, q / g(p))) and np.allclose(s2, (p / g(q), q)))
# (2)
col = YX @ np.array([1.0, 0, 0])
bk = col[1:] / col[0]
check("発展2 (2) S″ で測った S の速度 (−0.36, −0.80)c、速さは同じ", np.allclose(bk, (-0.36, -0.80)) and eq(np.hypot(*bk), np.hypot(*uA)))


def boost(u):
    """軸を平行に保つ変換（位置を u に平行・垂直な成分に分ける）"""
    b = float(np.hypot(*u))
    n = np.array(u) / b
    M = np.eye(3)
    M[0, 0] = g(b)
    M[0, 1:] = M[1:, 0] = -g(b) * b * n
    M[1:, 1:] += (g(b) - 1) * np.outer(n, n)
    return M


K = boost(uA)
kv = K @ np.array([1.0, 0, 0])
check("発展2 (2) K で測った S の速度は −u", np.allclose(kv[1:] / kv[0], -uA))
Rot = YX @ np.linalg.inv(K)
check("発展2 (2) K → S″ は時刻を変えない純粋な回転", eq(Rot[0, 0], 1) and np.allclose(Rot[0, 1:], 0) and np.allclose(Rot[1:, 0], 0) and np.allclose(Rot[1:, 1:] @ Rot[1:, 1:].T, np.eye(2)) and np.linalg.det(Rot[1:, 1:]) > 0)
check("発展2 (2) cosε = 35/37、sinε = 12/37、軸は時計回り（成分は反時計回り）", eq(Rot[1, 1], 35 / 37) and eq(Rot[2, 1], 12 / 37) and eq(Rot[1, 2], -12 / 37))
check("発展2 (2) 内積 0.728、0.728/0.7696 = 35/37、ε ≈ 19°", eq(0.6 * 0.36 + 0.64 * 0.8, 0.728) and Fr(728, 1000) / Fr(7696, 10000) == Fr(35, 37) and round(math.degrees(math.acos(35 / 37))) == 19)
check("発展2 (2) 図 47° と 66°、tan 16/15 と 20/9", round(math.degrees(math.atan2(0.64, 0.60))) == 47 and round(math.degrees(math.atan2(0.80, 0.36))) == 66 and Fr(64, 60) == Fr(16, 15) and Fr(80, 36) == Fr(20, 9))
# (3)
bb1, bb2 = sp.sqrt(1 - 1 / G1**2), sp.sqrt(1 - 1 / G2**2)
ce = (bb1**2 / G2 + bb2**2 / G1) / (1 - 1 / (G1 * G2) ** 2)
check("発展2 (3) cosε = (γ₁+γ₂)/(1+γ₁γ₂)", zero(ce - (G1 + G2) / (1 + G1 * G2)))
check("発展2 (3) 1 − cosε = (γ₁−1)(γ₂−1)/(1+γ₁γ₂)", zero(1 - (G1 + G2) / (1 + G1 * G2) - (G1 - 1) * (G2 - 1) / (1 + G1 * G2)))
for p, q in ((0.3, 0.7), (0.9, 0.5)):
    M = By(q) @ Bx(p) @ np.linalg.inv(boost(origin_vel(By(q) @ Bx(p))))
    check(f"発展2 (3) β = ({p}, {q}) で、行列から出した回転の角と式が一致", eq(M[1, 1], (g(p) + g(q)) / (1 + g(p) * g(q))))
p, q = 1e-2, 2e-2
M = By(q) @ Bx(p) @ np.linalg.inv(boost(origin_vel(By(q) @ Bx(p))))
Kq = boost(origin_vel(By(q) @ Bx(p)))
check("発展2 (3) 遅いとき ε ≈ β₁β₂/2", eq(M[2, 1] / (p * q / 2), 1, 1e-3))
check("発展2 (3) K への変換では x→y も y→x も (γ−1)n_x n_y ≈ β₁β₂/2、S″ では β₁β₂ と 0", eq(Kq[2, 1] / (p * q / 2), 1, 1e-3) and eq(Kq[1, 2], Kq[2, 1]) and eq((By(q) @ Bx(p))[2, 1] / (p * q), 1, 1e-3) and (By(q) @ Bx(p))[1, 2] == 0)
xx = 2.0
e1 = Bx(b1) @ np.array([0, xx, 0])
check("発展2 (3) S で同時の x 軸の上のできごと：ct′ = −γ₁β₁x、y″ = −γ₂β₂ct′ = γ₁γ₂β₁β₂x", eq(e1[0], -g(b1) * b1 * xx) and eq((YX @ np.array([0, xx, 0]))[2], g(b1) * g(b2) * b1 * b2 * xx) and eq(-g(b2) * b2 * e1[0], g(b1) * g(b2) * b1 * b2 * xx))
check("発展2 確かめ 35/12 ÷ 37/12 = 35/37、β₂→0 で1、両方 c に近いと0", Fr(5, 4) + Fr(5, 3) == Fr(35, 12) and 1 + Fr(25, 12) == Fr(37, 12) and eq((g(0.6) + 1) / (1 + g(0.6)), 1) and (2e6) / (1 + 1e12) < 1e-5)
check("発展2 誤り1 (0.60, 0.80)c の速さはちょうど c", eq(math.hypot(0.6, 0.8), 1))
check("発展2 誤り2 XY を使うと S で測った速度は (0.36, 0.80)c", np.allclose(origin_vel(XY), (0.36, 0.80)))
check("発展2 誤り3 時計回りなら x″ = 0.36、反時計回りなら 約0.78", eq((35 * 0.6 - 12 * 0.64) / 37, 0.36) and round((35 * 0.6 + 12 * 0.64) / 37, 2) == 0.78)

# ══ 発展3　もし光より速い便りがあったら ════════════════════════════
def roundtrip(w_, V_, T_):
    """便りの往復を、S と B の系の座標で直接追う（c = 1）。返り：S での受けた時刻・場所、T_B、T_A、B の系で A が受ける時刻・場所"""
    t = brentq(lambda t: w_ * (t - T_) - V_ * t, T_, 1e7)
    x = V_ * t
    tB, xB = L(V_, t, x)
    # B の系：A は x′ = −Vt′、返事は x′ = −w(t′ − tB)
    tq = brentq(lambda s: V_ * s - w_ * (s - tB), tB, 1e7)
    tA, xA = Li(V_, tq, -V_ * tq)
    return t, x, tB, tA, tq, V_ * tq, xB, xA


t, x, tB, tA, tq, xq, xB, xA = roundtrip(3.0, 0.8, 121.0)
check("発展3 (2) S で 165 s・132 光秒、T_B = 99 s、T_A = 81 s（40 s 前）", eq(t, 165) and eq(x, 132) and eq(tB, 99) and eq(tA, 81) and eq(121 - 81, 40) and eq(xB, 0, 1e-7) and eq(xA, 0, 1e-7))
check("発展3 (2) B の系：99 s に出て 135 s、108 光秒、36 s、速さ 3c", eq(tq, 135) and eq(xq, 108) and eq(xq / (tq - tB), 3))
kap = lambda w_, V_: w_ / (g(V_) * (w_ - V_))  # noqa: E731
check("発展3 (1)(2) κ = w/(γ(w−V))：9/11、T_A = κ²T", eq(kap(3, 0.8), 9 / 11) and eq(tA, kap(3, 0.8) ** 2 * 121))
for w_, V_ in ((0.9, 0.5), (1.0, 0.8), (1.5, 0.3), (5.0, 0.9)):
    r_ = roundtrip(w_, V_, 10.0)
    check(f"発展3 (2) w = {w_}, V = {V_} でも T_B = κT、T_A = κ²T", eq(r_[2], 10 * kap(w_, V_)) and eq(r_[3], 10 * kap(w_, V_) ** 2))
check("発展3 (1) w = c で κ = √((1+β)/(1−β))、V = 0.80c で3", eq(kap(1, 0.8), 3) and eq(kap(1, 0.35), math.sqrt(1.35 / 0.65)))
V0 = lambda w_: 2 * w_ / (1 + w_ * w_)  # noqa: E731
check("発展3 (2) 境目 w = 3c で 0.60c、そこで κ = 1", eq(V0(3), 0.6) and eq(kap(3, 0.6), 1))
ok = True
for _ in range(4000):
    w_, V_ = random.uniform(0.05, 6), random.uniform(0.001, 0.999)
    if V_ < w_:
        ok &= (kap(w_, V_) < 1) == (V_ > V0(w_))
check("発展3 (2) κ < 1 と V > 2w/(1+w²/c²) は同じ条件（乱数 4000 組）", ok)
check("発展3 (3) w ≤ c なら V₀ ≥ w、w > c なら V₀ < c", all(V0(q) >= q - 1e-15 for q in np.linspace(0.01, 1, 200)) and all(V0(q) < 1 for q in np.linspace(1.001, 50, 500)))
WW = sp.symbols("w", positive=True)
check("発展3 (3) c − V₀ = c(1−w/c)²/(1+w²/c²)", zero(1 - 2 * WW / (1 + WW**2) - (1 - WW) ** 2 / (1 + WW**2)))
check("発展3 (3) 時間の遅れがなければ、倍率 w/(w−V) はいつも1より大きく、返事は先に届かない", all(q / (q - v) > 1 for q in (1.001, 3, 100, 1e6) for v in (0.01, 0.5, 0.999)))
check("発展3 (2) 返事の着くほうが先になるのは S だけではない（S に対して 0.50c で動く系でも、0.80c の B の系とは順番が逆）", L(0.5, 81, 0)[0] < L(0.5, 165, 132)[0] and L(0.8, 81, 0)[0] > L(0.8, 165, 132)[0])
check("発展3 図 B の系で 99 s の線は ct = 0.8x + 59.4、135 s の線は ct = 0.8x + 81", eq(165 - 0.8 * 132, 59.4) and eq(L(0.8, 59.4, 0)[0], 99) and eq(L(0.8, 81, 0)[0], 135))
ur = (-3 + 0.8) / (1 - 3 * 0.8)
check("発展3 確かめ S での返事の速度 11c/7、−84 s、165 − 84 = 81", eq(ur, 11 / 7) and eq(-132 / ur, -84) and 165 - 84 == 81)
check("発展3 確かめ w → ∞ で κ → 1/γ、V₀ → 0、V → 0 で κ → 1", eq(kap(1e9, 0.8), 0.6, 1e-6) and V0(1e9) < 1e-8 and eq(kap(3, 1e-9), 1, 1e-6))
check("発展3 誤り1 返事も S で w なら 44 s かかり 209 s", eq(132 / 3, 44) and 165 + 44 == 209)
check("発展3 誤り2 時間の遅れを忘れると倍率 w/(w−V) > 1、w = c・V = 0.80c で5", 3 / 2.2 > 1 and eq(1 / (1 - 0.8), 5))
check("発展3 誤り3 分母の符号を逆にすると 204 s かかり 369 s", eq(132 / (2.2 / 3.4), 204) and 165 + 204 == 369)

# ══ 発展4　動く鏡 ══════════════════════════════════════════════════
def mirror(b, C):
    """波の位相から：鏡（x = βt）の上で、当たる波とはね返る波の位相が一致し、はね返る波も光（|k| = ω）。
    β > 0 が近づく鏡。返り：(cosθr, f_r/f)。鏡の系には移らない。"""
    S = math.sqrt(1 - C * C)
    # 当たる波 (ω, kx, ky) = (1, −C, S)。鏡の上：kx β − ω と ky が等しい → k_rx β − ω_r = −(1 + βC)、k_ry = S
    # ω_r² = k_rx² + S²、ω_r = k_rx β + (1 + βC)
    A, B_, D = b * b - 1, 2 * b * (1 + b * C), (1 + b * C) ** 2 - S * S
    roots = [(-B_ + s * math.sqrt(B_ * B_ - 4 * A * D)) / (2 * A) for s in (1, -1)]
    k = [q for q in roots if abs(q + C) > 1e-9][0]  # もう一方の解は、もとの光そのもの
    om = k * b + 1 + b * C
    return k / om, om


def mirror2(b, C):
    """鏡の系へ移して反射させる道"""
    cp = (C + b) / (1 + b * C)
    return (cp + b) / (1 + b * cp), g(b) ** 2 * (1 + b * C) * (1 + b * cp)


cr, fr = mirror(1 / 3, 0.6)
check("発展4 (1) cosθr = 15/17、f_r = 1.7f（鏡の上で位相をつなぐ道）", eq(cr, 15 / 17) and eq(fr, 1.7))
check("発展4 (1) 鏡の系へ移る道でも同じ", np.allclose(mirror2(1 / 3, 0.6), (15 / 17, 1.7)))
check("発展4 (1) cosθ′ = 7/9、γ² = 9/8、9/8×6/5×34/27 = 1.7", Fr(14, 15) / Fr(6, 5) == Fr(7, 9) and eq(g(1 / 3) ** 2, 9 / 8) and Fr(9, 8) * Fr(6, 5) * Fr(34, 27) == Fr(17, 10) and Fr(10, 9) / Fr(34, 27) == Fr(15, 17))
ok = True
for _ in range(300):
    b, C = random.uniform(-0.9, 0.9), random.uniform(0.02, 0.999)
    if C + b <= 0.01:
        continue
    a1, a2 = mirror(b, C), mirror2(b, C)
    fg = (1 + 2 * b * C + b * b) / (1 - b * b)
    cg = ((1 + b * b) * C + 2 * b) / (1 + 2 * b * C + b * b)
    ok &= np.allclose(a1, a2, atol=1e-6) and eq(a2[1], fg) and eq(a2[0], cg)
    S, Sr = math.sqrt(1 - C * C), math.sqrt(1 - cg * cg)
    ok &= eq(S, fg * Sr, 1e-7) and eq(1 + b * C, fg * (1 - b * cg), 1e-7)
    ok &= eq(math.tan(math.acos(cg) / 2), (1 - b) / (1 + b) * math.tan(math.acos(C) / 2), 1e-7)
check("発展4 一般の f_r と cosθr の式、S だけの2つの条件、tan(θr/2) の関係（近づく・遠ざかる、乱数 300 組）", ok)
check("発展4 (2) 左辺と右辺 0.80f、1.2f", eq(1.7 * 8 / 17, 0.8) and eq(1 + 0.6 / 3, 1.2) and eq(1.7 * (1 - 5 / 17), 1.2) and eq(math.sqrt(1 - (15 / 17) ** 2), 8 / 17))
ta, rh, be = sp.symbols("tau rho beta", positive=True)
check("発展4 (2) 分母をはらった式 = ((1+β)ρ−(1−β)τ)(τρ−1)",
      zero(ta * ((1 - be) + (1 + be) * rh**2) - rh * ((1 + be) + (1 - be) * ta**2) - ((1 + be) * rh - (1 - be) * ta) * (ta * rh - 1)))
s_ = lambda u: 2 * u / (1 + u**2)  # noqa: E731
c_ = lambda u: (1 - u**2) / (1 + u**2)  # noqa: E731
check("発展4 (2) sin/(1±β cos) を半角で書いた式（2で割った形）", zero(s_(ta) / (1 + be * c_(ta)) / 2 - ta / ((1 + be) + (1 - be) * ta**2)) and zero(s_(rh) / (1 - be * c_(rh)) / 2 - rh / ((1 - be) + (1 + be) * rh**2)))
check("発展4 (2) tan(θ/2) = 1/2、比 1/2、tan(θr/2) = 1/4、cosθr = 15/17", eq(math.tan(math.acos(0.6) / 2), 0.5) and Fr(2, 3) / Fr(4, 3) == Fr(1, 2) and (1 - Fr(1, 16)) / (1 + Fr(1, 16)) == Fr(15, 17))
cr2, fr2 = mirror(-0.5, 0.6)
check("発展4 (3) cosθr = −5/13、f_r = 13f/15、sinθr = 12/13", eq(cr2, -5 / 13) and eq(fr2, 13 / 15) and eq(math.sqrt(1 - cr2**2), 12 / 13))
check("発展4 (3) 途中の −0.25/0.65、0.65/0.75", eq(1.25 * 0.6 - 1, -0.25) and eq(1 - 0.6 + 0.25, 0.65) and eq(-0.25 / 0.65, -5 / 13) and eq(0.65 / 0.75, 13 / 15))
ok = True
for _ in range(2000):
    b, C = random.uniform(0.01, 0.99), random.uniform(0.001, 0.9999)
    if C <= b + 1e-3:
        continue
    q = mirror2(-b, C)[0]
    ok &= (q < 0) == (C < 2 * b / (1 + b * b)) and q + b > 0
    cp = (C - b) / (1 - b * C)
    ok &= eq(q + b, (1 - b * b) * cp / (1 - b * cp), 1e-7) and 1 - 2 * b * C + b * b >= (1 - b) ** 2 - 1e-12
check("発展4 (3) 鏡の動く側へ進む条件は cosθ < 2β/(1+β²)、いつも鏡から離れる（乱数）", ok)
check("発展4 (3) β = 1/2 で 1/2 から 4/5、5c/13 ≈ 0.38c < 0.50c < 0.60c", eq(2 * 0.5 / 1.25, 0.8) and round(5 / 13, 2) == 0.38)
check("発展4 確かめ 0.80f = (13/15)(12/13)f、0.70f = (13/15)(1−5/26)f", Fr(13, 15) * Fr(12, 13) == Fr(4, 5) and 1 - Fr(1, 2) * Fr(3, 5) == Fr(7, 10) and Fr(13, 15) * (1 - Fr(5, 26)) == Fr(7, 10))
check("発展4 もう一歩 正面の f_r/f は、tan の比 (1−β)/(1+β) の逆数", eq(mirror2(1 / 3, 1.0)[1] * (1 - 1 / 3) / (1 + 1 / 3), 1))
check("発展4 (3) 当たる条件 cosθ > β なら cosθ′ > 0（β = 1/2、cosθ = 3/5 で 1/7）", eq((0.6 - 0.5) / (1 - 0.3), 1 / 7))
check("発展4 確かめ 正面では (1+β)/(1−β)、β → 0 で反射の法則", eq(mirror2(1 / 3, 1.0)[1], 2) and np.allclose(mirror2(1e-12, 0.6), (0.6, 1)))
check("発展4 誤り1 θr = θ なら f_r = f、受ける 1.2f と出る 0.80f が合わない", eq(1 - 0.6 / 3, 0.8))
check("発展4 誤り2 f′ ≈ 1.3f、正面では倍率 √((1+β)/(1−β)) が1回だけ", round(g(1 / 3) * 1.2, 1) == 1.3 and eq(g(1 / 3) * (1 + 1 / 3), math.sqrt(2)))
check("発展4 誤り3 cosθr = +5/13 なら、山の数の右辺が約 1.0f", round(13 / 15 * (1 + 5 / 26), 1) == 1.0)

# ══ 発展5　流れる物質の中の光 ══════════════════════════════════════
om, kk, xs, ts, VV, op_, kp_ = sp.symbols("omega k x t V omega_p k_p", positive=True)
Gs = 1 / sp.sqrt(1 - VV**2)
ph = kp_ * Gs * (xs - VV * ts) - op_ * Gs * (ts - VV * xs)
check("発展5 (1) ω = γ(ω′+Vk′)、k = γ(k′+Vω′/c²)", zero(ph - (Gs * (kp_ + VV * op_) * xs - Gs * (op_ + VV * kp_) * ts)))
check("発展5 (1) n = 1 で近づく光源のドップラー効果", eq(g(0.6) * 1.6, math.sqrt(1.6 / 0.4)))
nf = lambda o: 1.30 + 0.02 * o * o  # 適当な分散（ω を単位のない数で）  # noqa: E731
dnf = lambda o: 0.04 * o  # noqa: E731


def lab(o_p, b):  # ω′ → (ω, k)
    kp = nf(o_p) * o_p
    return g(b) * (o_p + b * kp), g(b) * (kp + b * o_p)


b = 1e-5
o1 = brentq(lambda o: lab(o, b)[0] - 1.0, 0.5, 1.5, xtol=1e-15)
vph = lab(o1, b)[0] / lab(o1, b)[1]
n0, w1 = nf(1.0), dnf(1.0)
check("発展5 (2) 近似なしで解いた位相速度の V の係数 = 1 − 1/n² + (ω/n)dn/dω", eq((vph - 1 / n0) / b / (1 - 1 / n0**2 + w1 / n0), 1, 1e-3))
check("発展5 (2) ω′ ≈ ω(1 − βn)：低いほうへずれる", eq((o1 - 1) / (-b * n0), 1, 1e-3) and o1 < 1)
lam = sp.symbols("lambda", positive=True)
F = sp.Function("n")
check("発展5 (2) ω dn/dω = −λ dn/dλ", zero(sp.diff(2 * sp.pi / om, om) * om / (2 * sp.pi / om) + 1))
a1, a2 = 1 - 1 / 1.333**2, 0.020 / 1.333
check(f"発展5 (2) 水：0.437、0.015、0.452（{a1:.4f}, {a2:.4f}, {a1 + a2:.4f}）、約3%大きい", round(a1, 3) == 0.437 and round(a2, 3) == 0.015 and round(a1 + a2, 3) == 0.452 and round(100 * a2 / a1) == 3)
for b in (0.1, 0.4, 0.8):
    h = 1e-5
    p, q = lab(1 + h, b), lab(1 - h, b)
    vg = (p[0] - q[0]) / (p[1] - q[1])
    vgp = 1 / (nf(1.0) + dnf(1.0))
    vpp = 1 / nf(1.0)
    r_ = lab(1.0, b)
    check(f"発展5 (3) β = {b}：群速度も位相速度も、速度の合成の式に近似なしで一致", eq(vg, (vgp + b) / (1 + b * vgp), 1e-7) and eq(r_[0] / r_[1], (vpp + b) / (1 + b * vpp)))
check("発展5 確かめ V = 0.50c、n = 1.5 で 0.875c（2通り）", eq((1 + 0.5 * 1.5) / (1.5 + 0.5), 0.875) and Fr(7, 6) / Fr(4, 3) == Fr(7, 8))
check("発展5 誤り2・3 符号を1つまちがえると 0.422、2つなら 0.452 に戻る", round(a1 - a2, 3) == 0.422)

# ══ 総合1　追いかける船 ════════════════════════════════════════════
tP = brentq(lambda t: 0.6 * t - 0.8 * (t - 5), 5, 100)
check("総合1 (1) P は 20年・12光年", eq(tP, 20) and eq(0.6 * tP, 12) and eq(0.8 * 15, 12))
check("総合1 (2) 16年、9年、5 + 9 = 14 < 16", eq(L(0.6, 20, 12)[0], 16) and eq(L(0.8, 15, 12)[0], 9) and 5 + 9 < 16 and eq(math.sqrt(20**2 - 12**2), 16))
Dp, Pp = L(0.6, 5, 0), L(0.6, 20, 12)
v21 = (Pp[1] - Dp[1]) / (Pp[0] - Dp[0])
check("総合1 (3) 船1の系での船2の速さ 5c/13（できごとの座標から）、γ = 13/12", eq(v21, 5 / 13) and eq(g(5 / 13), 13 / 12) and Fr(20, 52) == Fr(5, 13))
check("総合1 (4) D は 6.25年・−3.75光年、P まで 9.75年、9年", eq(Dp[0], 6.25) and eq(Dp[1], -3.75) and eq(Pp[0] - Dp[0], 9.75) and eq(3.75 / (5 / 13), 9.75) and eq(9.75 * 12 / 13, 9) and 6.25 + 9.75 == 16)
tl = brentq(lambda t: (t - 5) - 0.6 * t, 5, 100)
Cp = L(0.6, tl, 0.6 * tl)
check("総合1 (5) 距離 3.0光年、1年に0.40光年、7.5年、12.5年、船1の時計で10年", eq(0.6 * 5, 3) and eq(3 / 0.4, 7.5) and eq(tl, 12.5) and eq(Cp[0], 10) and eq(Cp[1], 0, 1e-9))
check("総合1 (5) S′ では 3.75光年を 3.75年", eq((Cp[1] - Dp[1]) / (Cp[0] - Dp[0]), 1) and eq(Cp[0] - Dp[0], 3.75))
# (6) 船2が自分の時計 τ に出した光が船1に届く時刻を、τ ごとに追う
seen = []
for tau in np.linspace(0, 9, 10):
    ct_, x_ = Li(0.8, tau, 0)
    ct_, x_ = ct_ + 5, x_
    e_ = L(0.6, ct_, x_)
    seen.append(e_[0] + abs(e_[1]))
check("総合1 (6) 10年から16年に見え、どの1年分も 2/3年（1.5倍の早回し）", eq(seen[0], 10) and eq(seen[-1], 16) and np.allclose(np.diff(seen), 2 / 3))
check("総合1 (6) √((1+5/13)/(1−5/13)) = √(18/8) = 3/2、9.75 − 3.75 = 6、9/9.75 = 12/13", eq(math.sqrt((18 / 13) / (8 / 13)), 1.5) and 9.75 - 3.75 == 6 and eq(9 / 9.75, 12 / 13))
Es = Li(0.6, 5, 0)
check("総合1 (7) E は S で 6.25年・3.75光年（D は5年）、S′ で5年（D は6.25年）", eq(Es[0], 6.25) and eq(Es[1], 3.75) and Es[0] > 5 and Dp[0] > 5)
check("総合1 (7) c/3 の系で同時、それより遅いと D、速いと E が先", eq(L(1 / 3, 5, 0)[0], L(1 / 3, *Es)[0]) and L(0.2, 5, 0)[0] < L(0.2, *Es)[0] and L(0.5, 5, 0)[0] > L(0.5, *Es)[0])
check("総合1 (7) Δs² = −1.25² + 3.75² = 12.5、S′ でも同じ", eq(3.75**2 - 1.25**2, 12.5) and eq(-(5 - 6.25) ** 2 + 3.75**2, 12.5))
check("総合1 (7) D の光は船1に10年（E は5年）、E の光は地球に S の10年（D は5年）で、間に合わない", Cp[0] > 5 and eq(Es[0] + Es[1], 10))
tu = lambda u: 5 * u / (u - 0.6)  # noqa: E731
check("総合1 (8) 追いつく時刻は、どの速さでも12.5年よりあとで、c に近づくと12.5年", all(tu(u) > 12.5 for u in (0.61, 0.8, 0.99, 0.999999)) and eq(tu(1 - 1e-12), 12.5) and eq(tu(0.8), 20))
check("総合1 (8) 船2の時計の進みは0に近づく", (tu(1 - 1e-12) - 5) * math.sqrt(1 - (1 - 1e-12) ** 2) < 2e-5)
check("総合1 確かめ D と P の不変間隔 −81（S と S′）、固有時9年", 12**2 - 15**2 == -81 and 3.75**2 - 9.75**2 == -81 and tu(0.6000001) > 1e7)
check("総合1 誤り1 引き算の 0.20c なら 18.75年かかり、P は25年になる", eq(3.75 / 0.2, 18.75) and 6.25 + 18.75 == 25)
check("総合1 誤り2 D の S′ での時刻を4年とすると 13.75年。4年は S で D と同時の船1の時計", eq(5 / 1.25, 4) and 4 + 9.75 == 13.75 and eq(L(0.6, 5, 3)[0], 4))
check("総合1 誤り3 6.25年に見えるとすると、9.75年で9年分（12/13倍）", 16 - 6.25 == 9.75)
kd = lambda q: math.sqrt((1 + q) / (1 - q))  # noqa: E731
check("総合1 もう一歩 倍率 2、3、1.5 で 3 = 2×1.5", eq(kd(0.6), 2) and eq(kd(0.8), 3) and eq(kd(5 / 13), 1.5))

print(f"---- NG {ng} 件")
sys.exit(1 if ng else 0)
