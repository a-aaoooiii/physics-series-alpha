#!/usr/bin/env python3
"""問題集 第7巻「回る世界」基本1〜11 の検算（甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の中の式と数値を、解説の式をなぞらない道筋
（連立の数値解、時間を刻む計算、球面・円錐ではね返る粒子の計算、SymPy）で確かめる。
書式は第1巻と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p07/checks/check_p07_kihon.py"""
import math
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp

ok_all = True
G = 9.8
OM = 7.29e-5
RE = 6.37e6
R_ = sp.Rational


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(sp.sympify(a) - sp.sympify(b))) == 0


def close(a, b, tol=1e-6):
    return abs(float(a) - float(b)) <= tol * max(1.0, abs(float(b)))


def shown(exact, text):
    """本文に書いた丸めた値 text が、丸める前の値 exact を同じけた数で四捨五入したものか"""
    v = Decimal(str(sp.N(sp.sympify(exact), 30)))
    return v.quantize(Decimal(text), rounding=ROUND_HALF_UP) == Decimal(text)


def rk4(f, y, t0, t1, n, hist=False):
    h = (t1 - t0) / n
    t, y = t0, np.array(y, float)
    out = [y.copy()]
    for _ in range(n):
        k1 = f(t, y)
        k2 = f(t + h / 2, y + h / 2 * k1)
        k3 = f(t + h / 2, y + h / 2 * k2)
        k4 = f(t + h, y + h * k3)
        y = y + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        t += h
        if hist:
            out.append(y.copy())
    return (y, np.array(out)) if hist else y


# ── 基本1　回しにくさと軸の摩擦 ───────────────────────────
r1 = 0.10
I1, Nf1 = np.linalg.solve([[2.94 / r1**2, 1 / r1], [3.92 / r1**2, 1 / r1]], [1.0 * (G - 2.94), 1.5 * (G - 3.92)])
check("基本1(2) 2回の測定から I = 0.020 kg m²、N_f = 0.098 N m（連立で解く）", close(I1, 0.020) and close(Nf1, 0.098))
check("基本1(2) 縦軸の値 6.86 N・8.82 N、差 1.96 と 0.98、傾き 2.0 kg、切片 0.98 N", close(1.0 * (G - 2.94), 6.86) and close(1.5 * (G - 3.92), 8.82) and close(8.82 - 6.86, 1.96) and close(3.92 - 2.94, 0.98) and close(1.96 / 0.98, 2.0) and close(6.86 - 2 * 2.94, 0.98))


def wheel(m, I=0.020, Nf=0.098, g=G):
    """未知数 a, T の連立 m a = m g − T、I a/r = T r − N_f を解く"""
    return np.linalg.solve([[m, 1], [I / r1, -r1]], [m * g, -Nf])


check("基本1(1) 前向きに解くと、測定した加速度 2.94・3.92 m/s² に戻る", close(wheel(1.0)[0], 2.94) and close(wheel(1.5)[0], 3.92))
a05, T05 = wheel(0.50)
check("基本1(3) m = 0.50 kg で a = 1.568 → 1.57 m/s²、張力 4.116 N（おもりの側・車輪の側）", close(a05, 1.568) and shown(a05, "1.57") and close(0.5 * (G - 1.568), 4.116) and close(2.0 * 1.568 + 0.98, 4.116) and close(T05, 4.116))
check("基本1(3) 計算の途中 4.90 − 0.98 = 3.92、2.5", close(0.5 * G - 0.98, 3.92) and close(2.0 + 0.5, 2.5))
check("基本1(3) 回り出す質量 0.10 kg（その前後で a の符号が変わる）", close(0.098 / (G * r1), 0.10) and wheel(0.1001)[0] > 0 > wheel(0.0999)[0])
check("基本1(3) 1回目の点は、N_f = 0・I = 0.0233 でも、I = 0・N_f = 0.686 でも出る", shown(6.86 / 2.94 * r1**2, "0.0233") and close(wheel(1.0, 6.86 / 2.94 * r1**2, 0.0)[0], 2.94) and close(6.86 * r1, 0.686) and close(wheel(1.0, 0.0, 0.686)[0], 2.94))
ms, Is, rs, gs, Ms, Nfs = sp.symbols("m I r g M N_f", positive=True)
aa, TT = sp.symbols("a T")
sol1 = sp.solve([ms * aa - ms * gs + TT, Is * aa / rs - TT * rs + Nfs], [aa, TT])
check("基本1 確かめ（極限）N_f = 0 で a = mg/(m + I/r²)、一様な円板なら mg/(m + M/2)", eq(sol1[aa].subs(Nfs, 0), ms * gs / (ms + Is / rs**2)) and eq(sol1[aa].subs({Nfs: 0, Is: Ms * rs**2 / 2}), ms * gs / (ms + Ms / 2)))
check("基本1 誤り1 摩擦を忘れると I = 0.0233 と 0.0225（1回目と2回目で違う）", shown(1.0 * r1**2 * 6.86 / 2.94, "0.0233") and shown(1.5 * r1**2 * (G - 3.92) / 3.92, "0.0225"))
check("基本1 誤り2 縦軸を mg（9.8、14.7）にすると傾き 5.0 kg、切片 −4.9 N", close(1.5 * G, 14.7) and close((14.7 - 9.8) / 0.98, 5.0) and close(9.8 - 5.0 * 2.94, -4.9))
check("基本1 もう一歩 N_f/I = 4.9 rad/s²、9.8 rad/s は 2.0 s で止まる", close(0.098 / 0.020, 4.9) and close(9.8 / 4.9, 2.0))

# ── 基本2　どちらの坂を高く上るか ─────────────────────────
V, g, M, R, th = sp.symbols("V g M R theta", positive=True)
A, f = sp.symbols("A f", real=True)
sol2 = sp.solve([M * A - f + M * g * sp.sin(th), R_(2, 5) * M * R**2 * A / R + f * R], [A, f], dict=True)[0]
check("基本2(3) 上りの加速度 −(5/7) g sinθ、静止摩擦力 +(2/7) Mg sinθ（坂の上向き）", eq(sol2[A], -R_(5, 7) * g * sp.sin(th)) and eq(sol2[f], R_(2, 7) * M * g * sp.sin(th)))
check("基本2(1) 粗い坂 7V²/(10g)：加速度から V²/(2|A|)·sinθ、エネルギーから 1/2 + 1/5 = 7/10", eq(V**2 / (2 * -sol2[A]) * sp.sin(th), 7 * V**2 / (10 * g)) and R_(1, 2) + R_(1, 2) * R_(2, 5) == R_(7, 10))
check("基本2 確かめ 坂に沿って 7V²/(10 g sinθ)", eq(V**2 / (2 * -sol2[A]), 7 * V**2 / (10 * g * sp.sin(th))))


def climb(rough, V0=2.8, R0=0.1, ang=math.radians(25)):
    """坂の上の球を時間で刻み、中心が止まるまでに上がる高さと、残った角速度を求める"""
    h = 1e-5
    v, w, s = V0, V0 / R0, 0.0
    fm = 2 / 7 * G * math.sin(ang) if rough else 0.0   # 1 kg あたりの摩擦力
    while v > 0:
        a = fm - G * math.sin(ang)
        s += v * h + a * h * h / 2
        v += a * h
        w += -fm * R0 / (0.4 * R0**2) * h
    return s * math.sin(ang), w


hr, wr = climb(True)
hs, ws2 = climb(False)
check("基本2(1) 2.8 m/s：0.56 m と 0.40 m（時間を刻む計算 %.4f・%.4f）、V²/g = 0.80 m" % (hr, hs), close(hr, 0.56, 1e-3) and close(hs, 0.40, 1e-3) and close(2.8**2 / G, 0.80) and close(0.7 * 0.8, 0.56) and close(0.5 * 0.8, 0.40))
check("基本2(2) 粗い坂では回転も同時に止まり、摩擦のない坂では回転が残る（28 rad/s のまま）", abs(wr) < 0.01 and close(ws2, 28.0))
check("基本2(2) 残る割合 (1/5)/(7/10) = 2/7、高さの比 0.40/0.56 = 5/7", R_(1, 5) / R_(7, 10) == R_(2, 7) and close(0.40 / 0.56, 5 / 7))
Ig = sp.symbols("Ig", nonnegative=True)
check("基本2 確かめ（極限）I_G = 0 なら、どちらも V²/(2g)", eq(((M * V**2 / 2 + Ig * V**2 / R**2 / 2) / (M * g)).subs(Ig, 0), V**2 / (2 * g)))
fd = sp.symbols("fd", real=True)
s2b = sp.solve([M * A + fd + M * g * sp.sin(th), R_(2, 5) * M * R * A - fd * R], [A, fd], dict=True)[0]
check("基本2 誤り3 摩擦力を下向きを正にして解くと −(2/7) Mg sinθ", eq(s2b[fd], -R_(2, 7) * M * g * sp.sin(th)))
# もう一歩：床にもどった球（坂から遠ざかる速さ V、回転は逆向き）を、動摩擦で時間を刻む
v, w, mu = 2.8, -2.8 / 0.1, 0.3
while v - 0.1 * w > 0:
    v -= mu * G * 1e-5
    w += mu * G * 0.1 / (0.4 * 0.01) * 1e-5
check("基本2 もう一歩 最後は (3/7)V = 1.2 m/s（時間を刻む計算 %.4f）、1 − 2/5 = 7/5 × 3/7" % v, close(v, 1.2, 1e-3) and (1 - R_(2, 5)) / R_(7, 5) == R_(3, 7) and close(3 / 7 * 2.8, 1.2))
check("基本2 図2 Mg を 1.5 にとると N = 1.36、f = 0.18（0.95 に描く）", shown(1.5 * math.cos(math.radians(25)), "1.36") and shown(1.5 * 2 / 7 * math.sin(math.radians(25)), "0.18"))

# ── 基本3　2つの点の速度から軸を決める ───────────────────────
rP, rQ = np.array([1.0, 0, 0]), np.array([0, 1.0, 0])
vP, vQ = np.array([0, 3.0, -2]), np.array([-3.0, 0, 1])


def cross_mat(r):
    """ω × r を ω の1次式と見た行列"""
    return np.array([[0, r[2], -r[1]], [-r[2], 0, r[0]], [r[1], -r[0], 0]])


MA = np.vstack([cross_mat(rP), cross_mat(rQ)])
om3, res, rank, _ = np.linalg.lstsq(MA, np.concatenate([vP, vQ]), rcond=None)
check("基本3(1) ω = (1, 2, 3) rad/s（6本の式の最小2乗で、ずれ0・1つに決まる）", np.allclose(om3, [1, 2, 3]) and rank == 3 and np.allclose(MA @ om3, np.concatenate([vP, vQ])))
wx, wy, wz, px, py, pz = sp.symbols("wx wy wz px py pz")
W = sp.Matrix([wx, wy, wz])
check("基本3(1) ω × (1,0,0) = (0, ωz, −ωy)、ω × (0,1,0) = (−ωz, 0, ωx)", W.cross(sp.Matrix([1, 0, 0])) == sp.Matrix([0, wz, -wy]) and W.cross(sp.Matrix([0, 1, 0])) == sp.Matrix([-wz, 0, wx]))
check("基本3(2) P だけでは ωx が決まらない（ω + c(1,0,0) でも v_P は同じ。階数は2）", np.allclose(np.cross(om3 + 5.3 * rP, rP), vP) and np.linalg.matrix_rank(cross_mat(rP)) == 2)
check("基本3(2) 点 (1,1,1) の速度は (−1, 2, −1)", np.allclose(np.cross([1, 2, 3], [1, 1, 1]), [-1, 2, -1]))
vQb = np.array([-2.0, 0, 1])
check("基本3(3) 速度の差 (2,3,−3)、内積 −1。正しい測定では (3,3,−3)、内積 0", np.allclose(vP - vQb, [2, 3, -3]) and close((vP - vQb) @ (rP - rQ), -1) and np.allclose(vP - vQ, [3, 3, -3]) and abs((vP - vQ) @ (rP - rQ)) < 1e-12)
dt = 1e-6
check("基本3(3) 距離の2乗の変わる割合は内積の2倍 = −2（少し動かして確かめる。縮む）", close((np.sum((rP + vP * dt - rQ - vQb * dt) ** 2) - 2) / dt, -2, 1e-4))
check("基本3(3) 報告どおりの速度を満たす ω はない（最小2乗のずれが0でない）", np.linalg.lstsq(MA, np.concatenate([vP, vQb]), rcond=None)[1][0] > 0.1)
check("基本3 確かめ（数値）ω との内積が3点とも 0", all(abs(np.dot([1, 2, 3], x)) < 1e-12 for x in (vP, vQ, [-1, 2, -1])))
check("基本3 確かめ（極限）z 軸のまわり：(1,0,0) は +y、(0,1,0) は −x へ", np.allclose(np.cross([0, 0, 2.0], rP), [0, 2, 0]) and np.allclose(np.cross([0, 0, 2.0], rQ), [-2, 0, 0]))
check("基本3 誤り1 r × ω だと (−1,−2,−3)", np.allclose(np.linalg.lstsq(-MA, np.concatenate([vP, vQ]), rcond=None)[0], [-1, -2, -3]))
check("基本3 誤り2 ω = (0,2,3) だと Q の速度は (−3,0,0)", np.allclose(np.cross([0, 2, 3], rQ), [-3, 0, 0]))
check("基本3 誤り3 速さは √13 と √10", close(vP @ vP, 13) and close(vQ @ vQ, 10))
check("基本3 もう一歩 v_P × v_Q = (3,6,9) = 3(1,2,3)", np.allclose(np.cross(vP, vQ), [3, 6, 9]))

# ── 基本4　首を振る向き ─────────────────────────────────
M4, d4, I34, ws4 = 0.20, 0.030, 6.0e-5, 200.0
Om4 = M4 * G * d4 / (I34 * ws4)
check("基本4(2) Ω = 0.0588/0.0120 = 4.9 rad/s、1周 1.28 s", close(M4 * G * d4, 0.0588) and close(I34 * ws4, 0.0120) and close(Om4, 4.9) and shown(2 * math.pi / Om4, "1.28") and shown(6.28 / 4.9, "1.28"))
check("基本4 確かめ ω_s/Ω は約 41、1周のあいだの自転も約 41 回", shown(ws4 / Om4, "41") and shown(ws4 * (2 * math.pi / Om4) / (2 * math.pi), "41"))
check("基本4 確かめ 重心が動くことの角運動量は Md²Ω = 8.8e-4 までで、I3 ω_s = 0.0120 の 7% ほど", shown(M4 * d4**2 * Om4 * 1e4, "8.8") and shown(M4 * d4**2 * Om4 / (I34 * ws4) * 100, "7"))
tt = math.radians(30)
rGa = d4 * np.array([math.sin(tt), 0, math.cos(tt)])
rGb = -rGa
Lv = I34 * ws4 * np.array([math.sin(tt), 0, math.cos(tt)])   # (a)(b) とも上向き（上から見て反時計回り）
Fg = np.array([0, 0, -M4 * G])
Na, Nb = np.cross(rGa, Fg), np.cross(rGb, Fg)
check("基本4(1) トルクは (a) 北向き、(b) 南向き、大きさ Mgd sinθ", np.allclose(Na, [0, M4 * G * d4 * math.sin(tt), 0]) and np.allclose(Nb, -Na))


def precess(sgn):
    """dL/dt = r_G × F を、r_G = ±d L/|L| として刻む。上から見た L の水平な向きの回る角速度を返す"""
    def fn(_, L):
        return np.cross(sgn * d4 * L / np.linalg.norm(L), Fg)
    y, H = rk4(fn, Lv, 0, 0.1, 2000, hist=True)
    ang = np.unwrap(np.arctan2(H[:, 1], H[:, 0]))
    return (ang[-1] - ang[0]) / 0.1, H


wa, Ha = precess(+1)
wb, Hb = precess(-1)
check("基本4(1)(2) 時間を刻むと (a) は反時計回り %.3f、(b) は時計回り %.3f rad/s" % (wa, wb), close(wa, 4.9, 1e-4) and close(wb, -4.9, 1e-4))
check("基本4 傾きも角運動量の大きさも変わらない", np.ptp(Ha[:, 2]) < 1e-9 and np.ptp(np.linalg.norm(Hb, axis=1)) < 1e-9)
check("基本4(3) 自転していないとき：(a) のトルクは傾きを増やし（北向き = 東へ倒す回転）、(b) は減らす", np.cross(Na, [math.sin(tt), 0, math.cos(tt)])[2] < 0 < np.cross(Nb, [math.sin(tt), 0, math.cos(tt)])[2])
check("基本4 確かめ（極限）ω_s が2倍で Ω は半分、d = 0 で 0", close(M4 * G * d4 / (I34 * 2 * ws4), Om4 / 2) and M4 * G * 0 / (I34 * ws4) == 0)

Lw = -Lv   # 誤り2：(b) の L を下向きにとる
check("基本4 誤り2 (b) の L を下向きに描くと、首振りは反時計回りと出る（L の水平な成分は西、トルクは南）", Lw[0] < 0 and Nb[1] < 0 and Lw[0] * Nb[1] - Lw[1] * Nb[0] > 0)

# ── 基本5　小さな装置が、ゆっくり時を刻む ─────────────────────
x5, d5, g5, m5 = sp.symbols("x d g m", positive=True)
ell = (4 * d5**2 + x5**2) / (4 * d5 - x5)
q = sp.symbols("q", real=True)
U5 = -4 * m5 * g5 * d5 * sp.cos(q) + m5 * g5 * x5 * sp.cos(q)   # 重力のポテンシャルエネルギー
check("基本5(1) トルク −dU/dθ = −mg(4d − x) sinθ、ℓ = (4d²+x²)/(4d−x)", eq(-sp.diff(U5, q), -m5 * g5 * (4 * d5 - x5) * sp.sin(q)) and eq((4 * m5 * d5**2 + m5 * x5**2) * g5 / (m5 * g5 * (4 * d5 - x5)), ell))
L5 = lambda x: float(ell.subs({d5: R_(1, 20), x5: x}))
T5 = lambda x: 2 * math.pi * math.sqrt(L5(x) / G)
check("基本5(2) ℓ = 0.050、0.20、0.65 m（分子の 0.010・0.020・0.0325）", close(L5(0), 0.05) and close(L5(R_(1, 10)), 0.20) and close(L5(R_(3, 20)), 0.65))
check("基本5(2) 平方根 1/14、1/7、√13/14、周期 0.449・0.898・1.62 s", eq(sp.sqrt(R_(1, 20) / R_(98, 10)), R_(1, 14)) and eq(sp.sqrt(R_(1, 5) / R_(98, 10)), R_(1, 7)) and eq(sp.sqrt(R_(13, 20) / R_(98, 10)), sp.sqrt(13) / 14) and shown(T5(0), "0.449") and shown(T5(R_(1, 10)), "0.898") and shown(T5(R_(3, 20)), "1.62") and shown(2 * math.pi * 3.61 / 14, "1.62") and shown(sp.sqrt(13), "3.61"))


def period(x, amp=1e-3):
    """棒の回転の運動方程式を刻み、θ が 0 を通るまでの4倍を周期とする"""
    I, k = 4 * 0.05**2 + x**2, G * (0.2 - x)
    fn = lambda _, y: np.array([y[1], -k / I * math.sin(y[0])])
    y, t, h = np.array([amp, 0.0]), 0.0, 1e-4
    while y[0] > 0:
        yo = y
        y = rk4(fn, y, 0, h, 1)
        t += h
    return 4 * (t - h * (-y[0]) / (yo[0] - y[0]))


check("基本5(2) 時間を刻んだ周期も 0.449・0.898・1.618 s", all(close(period(x), T5(sp.nsimplify(x)), 1e-4) for x in (0.0, 0.10, 0.15)))
check("基本5(3) x = 0 → 0.10：慣性モーメント2倍、トルク1/2倍、角加速度1/4倍、周期2倍", close((0.01 + 0.01) / 0.01, 2) and close((0.2 - 0.1) / 0.2, 0.5) and close(L5(R_(1, 10)) / L5(0), 4) and close(T5(R_(1, 10)) / T5(0), 2))
check("基本5(3) x → 0.20 で周期は限りなく長い。4d² + x² は 0.050 m²（x = 0 の5倍）に近づく", sp.limit(ell.subs(d5, R_(1, 20)), x5, R_(1, 5), "-") == sp.oo and close(4 * 0.05**2 + 0.2**2, 0.050) and close(0.050 / 0.010, 5))
check("基本5(2) 周期は x とともに増え続ける（ℓ の微分の分子 4d² + 8dx − x² > 0）", all(L5(R_(k + 1, 100)) > L5(R_(k, 100)) for k in range(19)) and eq(sp.numer(sp.together(sp.diff(ell, x5))) / sp.denom(sp.together(sp.diff(ell, x5))), (4 * d5**2 + 8 * d5 * x5 - x5**2) / (4 * d5 - x5) ** 2))
check("基本5 確かめ（極限）x = 0 で ℓ = d", eq(ell.subs(x5, 0), d5))
check("基本5 誤り1 分母 4d + x だと x = 0.20 で ℓ = 0.125 m、周期 0.71 s", close((0.01 + 0.04) / 0.4, 0.125) and shown(2 * math.pi * math.sqrt(0.125 / G), "0.71"))
check("基本5 誤り2 重心 O の下 0.020 m に 5m が集まるとすると 0.28 s（x = 0 では 0.040 m で、もっと長い）", close((4 * 0.05 - 0.10) / 5, 0.020) and shown(2 * math.pi * math.sqrt(0.02 / G), "0.28") and math.sqrt(0.04) > math.sqrt(0.02))
check("基本5 図2 x = 0.1805 で周期は 3.0 s（曲線の右の端）、装置の長さ 0.20 m", shown(T5(0.1805), "3.0") and close(0.05 + 0.15, 0.20))

# ── 基本6　2隻の船 ───────────────────────────────────
ts = np.linspace(0, 60, 600001)
dist = np.hypot(100 - 4 * ts, -50 + 3 * ts)
k6 = dist.argmin()
check("基本6(1) 海の座標で刻んで、最も近いのは 22 s 後・20 m", close(ts[k6], 22, 1e-4) and close(dist[k6], 20, 1e-6))
t6 = sp.symbols("t")
check("基本6(1) 距離の2乗 = 25t² − 1100t + 12500 = 25(t − 22)² + 400", eq((100 - 4 * t6) ** 2 + (-50 + 3 * t6) ** 2, 25 * t6**2 - 1100 * t6 + 12500) and eq(25 * t6**2 - 1100 * t6 + 12500, 25 * (t6 - 22) ** 2 + 400))
check("基本6(1) 相対速度 (−4, 3)、5.0 m/s、22 s 後の位置 (12, 16)", close(math.hypot(-4, 3), 5) and (100 - 88, -50 + 66) == (12, 16))
check("基本6(2) 交点 (100, 0)：A は 25 s、B は 16.7 s。A が着くとき B は北へ 25 m", close(100 / 4, 25) and shown(50 / 3, "16.7") and close(-50 + 3 * 25, 25))
check("基本6(3) 16.7 s 後の相対位置は (33.3, 0)", shown(100 - 4 * 50 / 3, "33.3") and close(-50 + 3 * 50 / 3, 0))
check("基本6 確かめ (100, −75) = −25 × (−4, 3) で、25 s 後にぶつかる", (-25 * -4, -25 * 3) == (100, -75) and close(75 / 3, 25))
check("基本6 確かめ 内積 0、平行四辺形の面積 100、高さ 20 m", 12 * -4 + 16 * 3 == 0 and abs(100 * 3 - (-50) * (-4)) == 100 and 100 / 5 == 20)
check("基本6 誤り1 16.7 s では 33.3 m、25 s では 25 m（どちらも 20 m より遠い）", shown(np.hypot(100 - 4 * 50 / 3, 0), "33.3") and close(np.hypot(0, 25), 25))
check("基本6 誤り2 (4, 3) とすると t = −10 s、(4, −3) とすると t = −22 s", sp.solve(sp.diff((100 + 4 * t6) ** 2 + (-50 + 3 * t6) ** 2, t6), t6) == [-10] and sp.solve(sp.diff((100 + 4 * t6) ** 2 + (-50 - 3 * t6) ** 2, t6), t6) == [-22])

# ── 基本7　体重計から高さを知る ─────────────────────────────
seg = [(0, 3, 66), (3, 7, 60), (7, 9, 51), (9, 12, 60)]
acc = [(w_ / 60 - 1) * G for *_, w_ in seg]
check("基本7(1) 加速度 +0.98、0、−1.47、0 m/s²（66/60 = 1.10、51/60 = 0.85）", np.allclose(acc, [0.98, 0, -1.47, 0]))


def lift(v0):
    """地面から見て、体重計の力 w g と重力 60 g から運動方程式を刻む"""
    z, v, vmax, h = 0.0, v0, v0, 1e-4
    for t0, t1, w_ in seg[:3]:
        for _ in range(round((t1 - t0) / h)):
            a = (w_ * G - 60 * G) / 60
            z += v * h + a * h * h / 2
            v += a * h
            vmax = max(vmax, v)
    return z, v, vmax


z7, v7, vm7 = lift(0.0)
check("基本7(2) 最大 2.94 m/s、9.0 s で止まる、19.11 m（→ 19.1 m）", close(vm7, 2.94) and abs(v7) < 1e-9 and close(z7, 19.11) and shown(19.11, "19.1"))
check("基本7(2) 4.41 + 11.76 + 2.94 = 19.11、台形 (4.0 + 9.0) × 2.94/2", close(0.5 * 3 * 2.94, 4.41) and close(4 * 2.94, 11.76) and close(0.5 * 2 * 2.94, 2.94) and close(13 * 2.94 / 2, 19.11))
check("基本7(3) はじめ下向き 2.94 m/s なら −7.35 m", close(lift(-2.94)[0], -7.35) and close(19.11 - 2.94 * 9, -7.35))
check("基本7 確かめ (+6) × 3.0 + (−9) × 2.0 = 0、A = −g で表示 0", 6 * 3 - 9 * 2 == 0 and 60 * (G - G) == 0)
check("基本7 誤り2 60 kg の区間を「止まっている」とすると、高さは 4.41 − 2.94 = 1.47 m（3.0 s に速度が 2.94 m/s から0へとぶ）", close(0.98 * 3, 2.94) and close(0.98 * 3**2 / 2, 4.41) and close(1.47 * 2**2 / 2, 2.94) and close(4.41 - 2.94, 1.47))

# ── 基本8　東へ飛ぶと軽くなる ──────────────────────────────
m_, g0, om, Rr, vv = sp.symbols("m g0 omega R v", positive=True)
N_in = m_ * g0 - m_ * (om * Rr + vv) ** 2 / Rr
e_om, e_v = sp.Matrix([0, om, 0]), sp.Matrix([vv, 0, 0])
cor = -2 * m_ * e_om.cross(e_v)
check("基本8(2) ω × v′ = (0, 0, −ωv)、コリオリ力は真上向き 2mωv", e_om.cross(e_v) == sp.Matrix([0, 0, -om * vv]) and cor == sp.Matrix([0, 0, 2 * m_ * om * vv]))
Nn = sp.symbols("Nn")
N_rot = sp.solve(sp.Eq(m_ * vv**2 / Rr, m_ * g0 - Nn - m_ * om**2 * Rr - cor[2]), Nn)[0]
check("基本8(2) 地面の座標系の N = mg0 − mω²R − 2mωv − mv²/R が (1) と一致", eq(N_rot, N_in) and eq(N_rot, m_ * g0 - m_ * om**2 * Rr - 2 * m_ * om * vv - m_ * vv**2 / Rr))
c1, c2 = 2 * OM * 250, 250**2 / RE
check("基本8(3) 2ωv = 0.0365、v²/R = 0.0098 m/s²", shown(2 * R_(729, 10**7) * 250, "0.0365") and shown(c2, "0.0098"))
Nnum = lambda u: 60 * (9.83 - (OM * RE + u) ** 2 / RE)
check("基本8(3) 60 kg：東向き −2.8 N、西向き +1.6 N（慣性系の式から。g0 の値によらない）", shown(Nnum(0) - Nnum(250), "2.8") and shown(Nnum(-250) - Nnum(0), "1.6") and shown(60 * (0.0365 + 0.0098), "2.8") and shown(60 * (0.0365 - 0.0098), "1.6"))
check("基本8(3) 西へ ωR = 464 m/s で N = mg0", shown(OM * RE, "464") and close(Nnum(-OM * RE), 60 * 9.83))
check("基本8 確かめ ω²R = 0.0339 で 2.0 N、重力はおよそ 590 N、変化は 0.5% ほど", shown(OM**2 * RE, "0.0339") and shown(60 * OM**2 * RE, "2.0") and abs(60 * 9.83 - 590) < 1 and shown((Nnum(0) - Nnum(250)) / 590 * 100, "0.5"))
check("基本8 確かめ（極限）ω = 0 で N = mg0 − mv²/R", eq(N_in.subs(om, 0), m_ * g0 - m_ * vv**2 / Rr))
check("基本8 誤り2 v²/R を忘れると東西とも 2.2 N", shown(60 * c1, "2.2"))
check("基本8 誤り3 慣性系に遠心力を足すと、西へ ωR で N < mg0", 60 * 9.83 - 60 * OM**2 * RE < 60 * 9.83)
lam = sp.symbols("lambda", positive=True)
cl = -2 * m_ * sp.Matrix([0, om * sp.cos(lam), om * sp.sin(lam)]).cross(e_v)
check("基本8 もう一歩 緯度 λ で東へ動くと、上向き 2mωv cosλ、南向き 2mωv sinλ", eq(cl[2], 2 * m_ * om * vv * sp.cos(lam)) and eq(cl[1], -2 * m_ * om * vv * sp.sin(lam)))

# ── 基本9　投げ上げたボールは西へ ────────────────────────────
v0, tt9, zz = sp.symbols("v0 t z", positive=True)
vx_, vy_, vz_ = sp.symbols("vx vy vz")
cv = -2 * m_ * sp.Matrix([0, om * sp.cos(lam), om * sp.sin(lam)]).cross(sp.Matrix([vx_, vy_, vz_]))
check("基本9 問題文のコリオリ力の東向きの成分 2mω(v_y sinλ − v_z cosλ)", eq(cv[0], 2 * m_ * om * (vy_ * sp.sin(lam) - vz_ * sp.cos(lam))))
z9 = v0 * tt9 - gs * tt9**2 / 2
vx9 = sp.integrate(-2 * om * sp.cos(lam) * sp.diff(z9, tt9), (tt9, 0, tt9))
check("基本9(1) v_x = −2ω z cosλ", eq(vx9, -2 * om * sp.cos(lam) * z9))
x9 = sp.integrate(sp.expand(vx9), (tt9, 0, 2 * v0 / gs))
check("基本9(2) x = −(4/3) ω v0³ cosλ/g²、かっこの中 2 − 4/3 = 2/3", eq(x9, -R_(4, 3) * om * v0**3 * sp.cos(lam) / gs**2) and eq((v0 * tt9**2 / 2 - gs * tt9**3 / 6).subs(tt9, 2 * v0 / gs), R_(2, 3) * v0**3 / gs**2) and R_(2) - R_(4, 3) == R_(2, 3))
co, si = math.cos(math.radians(60)), math.sin(math.radians(60))


def fall(y0, T, n=20000):
    """コリオリ力の3成分をすべて入れた運動方程式を刻む（東 x、北 y、上 z）"""
    def fn(_, y):
        vx, vy, vz = y[3:]
        return np.array([vx, vy, vz, 2 * OM * (si * vy - co * vz), -2 * OM * si * vx, -G + 2 * OM * co * vx])
    return rk4(fn, y0, 0, T, n, hist=True)


yT, H9 = fall([0, 0, 0, 0, 0, 49.0], 10.0)
xv = -4 / 3 * OM * 49**3 / G**2 * co
check("基本9(2) 北緯60°・49 m/s：−0.060 m（西へ 6.0 cm）。3成分を刻む計算 %.5f m と一致" % yT[0], shown(xv, "-0.060") and close(yT[0], xv, 1e-3) and shown(-xv * 100, "6.0") and abs(yT[0] - xv) < 1e-5)
check("基本9(2) v0/g = 5.0 s、v0³/g² = 1225 m s、最高点 122.5 m、10 s でもどる", close(49 / G, 5) and close(49**3 / G**2, 1225) and close(49**2 / (2 * G), 122.5) and close(2 * 49 / G, 10))
check("基本9(1)(3) 途中の v_x は高さだけで決まり、地面にもどるまで西向きのまま", np.allclose(H9[:, 3], -2 * OM * co * H9[:, 2], atol=1e-6) and np.all(H9[50:-50, 3] < 0))
check("基本9 南北の速度は無視できる（|v_y| < 1e-5 m/s、東西の速さの 1/1000 以下）", np.abs(H9[:, 4]).max() < 1e-5)
yD, _ = fall([0, 0, 122.5, 0, 0, 0], 5.0)
xd = 1 / 3 * OM * G * 5**3 * co
check("基本9(3) 落としたときは東へ 1.5 cm（刻む計算 %.5f m）、(2) はその −4 倍" % yD[0], shown(xd * 100, "1.5") and close(yD[0], xd, 1e-3) and close(xv / xd, -4))
check("基本9(3) 最高点の v_x = −0.0089 m/s", shown(-2 * OM * 122.5 * 0.5, "-0.0089") and close(H9[len(H9) // 2, 3], -2 * OM * 122.5 * 0.5, 1e-4))
dn1, dn2 = 2 * OM * 122.5 * 0.5 * 5 * 100, xd * 100
check("基本9 確かめ 下りは 4.5 − 1.5 = 3.0 cm 西、上りも 3.0 cm、合わせて 6.0 cm", shown(dn1, "4.5") and shown(dn1 - dn2, "3.0") and shown(-H9[len(H9) // 2, 0] * 100, "3.0") and shown(2 * (dn1 - dn2), "6.0"))
check("基本9 誤り2 上り西 3.0、下り東 1.5 → 合わせて西 1.5 cm", shown((dn1 - dn2) - dn2, "1.5"))
check("基本9 確かめ（極限）北極（cosλ = 0）で 0", eq(x9.subs(lam, sp.pi / 2), 0))
zs, Rs = sp.symbols("zs Rs", positive=True)
phi1 = om * Rs**2 / (Rs + zs) ** 2
check("基本9 もう一歩 角運動量一定から、角速度 ≈ ω(1 − 2z/R)、遅れ −2ωz（z の1次）", eq(sp.series(phi1, zs, 0, 2).removeO(), om * (1 - 2 * zs / Rs)) and eq(sp.series((Rs + zs) * (phi1 - om), zs, 0, 2).removeO(), -2 * om * zs))

# ── 基本10　とがった的と丸い的 ─────────────────────────────


def reflect(v, n):
    return v - 2 * np.dot(v, n) * n


def cone_theta(al):
    al = math.radians(al)
    n = np.array([-math.sin(al), math.cos(al)])   # 側面の外向きの法線（軸の上側）
    out = reflect(np.array([1.0, 0.0]), n)
    return math.degrees(math.acos(out[0])), out @ n


check("基本10(1) 半頂角 10°〜80° で散乱角は 2α、面から離れる向き", all(close(cone_theta(a)[0], 2 * a) and cone_theta(a)[1] > 0 for a in range(10, 90, 10)))


def ball_theta(b):
    nx = -math.sqrt(1 - b * b)
    out = reflect(np.array([1.0, 0.0]), np.array([nx, b]))
    return math.degrees(math.acos(max(-1, min(1, out[0]))))


check("基本10 球で b = a cos(θ/2)（面ではね返す計算）。b = 0 で 180°、a/2 で 120°、a/√2 で 90°、a で 0°", all(close(math.cos(math.radians(ball_theta(b)) / 2), b) for b in (0.1, 0.4, 0.8)) and close(ball_theta(0), 180) and close(ball_theta(0.5), 120) and close(ball_theta(1 / math.sqrt(2)), 90) and close(ball_theta(1), 0, 1e-5))
# 一様なビーム：影の円の中に等しい面積の点を並べて数える
n10 = 200000
bs = np.sqrt((np.arange(n10) + 0.5) / n10)
ths = np.degrees(2 * np.arccos(bs))
check("基本10(3) 球で 90° をこえるのは半分、60° をこえるのは 3/4、60°〜90° は 1/4", close(np.mean(ths > 90), 0.5, 1e-4) and close(np.mean(ths > 60), 0.75, 1e-4) and close(np.mean((ths > 60) & (ths < 90)), 0.25, 1e-4))
check("基本10(3) 全部が 60° なら α = 30°", close(cone_theta(30)[0], 60))
check("基本10 確かめ（極限）α = 89.99° で 180°、0.01° で 0° に近づく", close(cone_theta(89.99)[0], 180, 1e-3) and cone_theta(0.01)[0] < 0.05)
check("基本10 もう一歩 b = a√P：P = 1/2 で a/√2、P = 3/4 で a cos30°（数えた割合からグラフを逆に描く）", all(close(math.sqrt(np.mean(ths > t)), math.cos(math.radians(t) / 2), 1e-4) for t in (30, 60, 90, 120, 150)))
check("基本10 誤り2 長さの比 1/√2 はおよそ 71%", shown(100 / math.sqrt(2), "71"))

# ── 基本11　数えた数から原子番号 ────────────────────────────
s4 = {t: math.sin(math.radians(t) / 2) ** 4 for t in (45, 90, 135)}
au, xx = {45: 10500, 90: 900, 135: 309}, {45: 1410, 90: 121, 135: 42}
check("基本11 sin⁴(θ/2) = 0.0214、0.250、0.729", shown(s4[45], "0.0214") and close(s4[90], 0.25) and shown(s4[135], "0.729"))
check("基本11(1) 積は 225、225、225", shown(10500 * R_(214, 10000), "225") and 900 * 0.250 == 225 and shown(309 * R_(729, 1000), "225"))
check("基本11(2) 比 0.134、0.134、0.136", shown(R_(1410, 10500), "0.134") and shown(R_(121, 900), "0.134") and shown(R_(42, 309), "0.136"))
check("基本11(2) √0.134 ≈ 0.366、Z ≈ 28.9 → 29。3つの角のどれからも 29 がいちばん近い", shown(math.sqrt(0.134), "0.366") and shown(79 * 0.366, "28.9") and all(round(79 * math.sqrt(xx[t] / au[t])) == 29 for t in au))
check("基本11(3) 45° と 135° の数の比は 30 倍以上（どちらの膜でも）", 10500 / 309 > 30 and 1410 / 42 > 30)
r29 = (29 / 79) ** 2
check("基本11 確かめ (29/79)² = 0.1348、予言 1415・121・41.6（1% ほどの差）", shown(r29, "0.1348") and shown(10500 * r29, "1415") and shown(900 * r29, "121") and shown(309 * r29, "41.6") and all(abs(au[t] * r29 / xx[t] - 1) < 0.011 for t in au))
check("基本11 確かめ Z = 28、30 なら 90° の数は 113、130", shown(900 * (28 / 79) ** 2, "113") and shown(900 * (30 / 79) ** 2, "130"))
check("基本11 誤り1 79 × 0.134 = 10.6", shown(79 * 0.134, "10.6"))
s2 = {t: math.sin(math.radians(t) / 2) ** 2 for t in s4}
check("基本11 誤り2 sin² をかけると 1540、450、264", abs(10500 * s2[45] - 1540) < 5 and close(900 * s2[90], 450) and shown(309 * s2[135], "264"))
ka, E = sp.symbols("kappa E", positive=True)
check("基本11 もう一歩 エネルギー2倍で 1/4 倍", eq((ka / (4 * 2 * E)) ** 2 / (ka / (4 * E)) ** 2, R_(1, 4)))

print("すべて OK" if ok_all else "NG があります")
raise SystemExit(0 if ok_all else 1)
