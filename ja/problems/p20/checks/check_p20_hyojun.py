#!/usr/bin/env python3
"""問題集 第20巻「電磁誘導」標準1〜10 の検算（乙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・もう一歩・ヒントと図の中の数値を、
解説の式をなぞらずに確かめる。式は SymPy で、値は数値（時間の刻みで運動や回路を追う計算、数値積分、導線の細かい分割）で確かめる。
≈ の値は、丸める前の値を四捨五入して比べる。
使い方: python3 -B ja/problems/p20/checks/check_p20_hyojun.py   （各行が OK なら合格）"""
import cmath
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(a - b)) == 0


def near(a, b, rel=1e-6):
    return abs(a - b) <= rel * abs(b)


def shown(val, txt):
    """原稿に書いた数 txt（"1.3e-3" や "0.63"）が、丸める前の値 val を、その桁で四捨五入したものになっているか。"""
    d, t = Decimal(f"{float(val):.12g}"), Decimal(txt)  # 浮動小数の端数（1e-12 くらい）だけを落とす
    return d.quantize(Decimal((0, (1,), t.as_tuple().exponent)), rounding=ROUND_HALF_UP) == t


def rk4(f, y0, t1, n):
    """dy/dt = f(t, y) を小さな刻みで追う。最後の値を返す。"""
    y, h, t = np.array(y0, float), t1 / n, 0.0
    for _ in range(n):
        k1 = np.array(f(t, y))
        k2 = np.array(f(t + h / 2, y + h / 2 * k1))
        k3 = np.array(f(t + h / 2, y + h / 2 * k2))
        k4 = np.array(f(t + h, y + h * k3))
        y = y + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        t += h
    return y


pi = math.pi
mu0 = 4e-7 * pi
t, x, v, B, l, R, m, E0, f, C, L, F, a, b, N, I, mu = sp.symbols("t x v B l R m E0 f C L F a b N I mu", positive=True)

# ── 標準1　電池で走る棒 ────────────────────────────────
ex, ey, ez = sp.Matrix([1, 0, 0]), sp.Matrix([0, 1, 0]), sp.Matrix([0, 0, 1])
check("標準1(1) 力 Iℓ(−e_y)×(−B e_z) = IℓB e_x（右向き）、v×B = vB e_y（上向き）", (I * l * (-ey)).cross(-B * ez) == I * l * B * ex and (v * ex).cross(-B * ez) == v * B * ey)
vinf, tau = E0 / (B * l), m * R / (B * l) ** 2
vt = vinf * (1 - sp.exp(-t / tau))
check("標準1(1) v(t) が m dv/dt = Bℓ(ℰ0 − Bℓv)/R と v(0) = 0 を満たす", eq(m * sp.diff(vt, t), B * l * (E0 - B * l * vt) / R) and vt.subs(t, 0) == 0)
E1, B1, l1, R1, m1 = 1.5, 0.50, 0.20, 0.50, 0.020
Bl1 = B1 * l1
v1, t1 = E1 / Bl1, m1 * R1 / Bl1**2
check("標準1(1) Bℓ = 0.10 T·m、v∞ = 15 m/s、τ = 1.0 s", shown(Bl1, "0.10") and shown(v1, "15") and shown(t1, "1.0"))
It = B * l * vinf / R * sp.exp(-t / tau)
check("標準1(2) 電流 (Bℓv∞/R)e^{−t/τ}、はじめ 3.0 A", eq(It, (E0 - B * l * vt) / R) and shown(E1 / R1, "3.0"))
W, Q = sp.integrate(E0 * It, (t, 0, sp.oo)), sp.integrate(R * It**2, (t, 0, sp.oo))
check("標準1(2) 電池の仕事 mv∞²、熱 mv∞²/2（R によらない）", eq(W, m * vinf**2) and eq(Q, m * vinf**2 / 2) and sp.diff(sp.simplify(Q), R) == 0)
y = rk4(lambda s, u: [Bl1 * (E1 - Bl1 * u[0]) / R1 / m1, E1 * (E1 - Bl1 * u[0]) / R1, (E1 - Bl1 * u[0]) ** 2 / R1], [0, 0, 0], 25.0, 5000)
check("標準1(2) 刻みで追って 仕事 4.5 J、熱 2.25 J、速さ 15 m/s", near(y[1], 4.5) and near(y[2], 2.25) and near(y[0], 15))
y2 = rk4(lambda s, u: [Bl1 * (E1 - Bl1 * u[0]) / 1.0 / m1, (E1 - Bl1 * u[0]) ** 2 / 1.0], [0, 0], 50.0, 5000)
check("標準1(2) R を2倍（1.0 Ω）にしても熱は 2.25 J。τ は 2倍、はじめの電流は半分", near(y2[1], 2.25) and near(m1 * 1.0 / Bl1**2, 2 * t1) and near(E1 / 1.0, 1.5))
vf = vinf - R * f / (B * l) ** 2
check("標準1(3) v_f = v∞ − Rf/(B²ℓ²)、割合 f v_f/(ℰ0 I) = v_f/v∞", eq(E0 - B * l * vf, R * f / (B * l)) and eq(f * vf / (E0 * f / (B * l)), vf / vinf))
fopt = sp.solve(sp.diff(f * vf, f), f)[0]
check("標準1(3) 最大は f = B²ℓ²v∞/(2R)、v_f = v∞/2、仕事率 ℰ0²/(4R)", eq(fopt, (B * l) ** 2 * vinf / (2 * R)) and eq(vf.subs(f, fopt), vinf / 2) and eq((f * vf).subs(f, fopt), E0**2 / (4 * R)))
check("標準1(3) 平方完成", eq(f * vf, (B * l * vinf) ** 2 / (4 * R) - R / (B * l) ** 2 * (f - (B * l) ** 2 * vinf / (2 * R)) ** 2))
fv, vfv = Bl1**2 * v1 / (2 * R1), v1 / 2
check("標準1(3) f = 0.15 N、7.5 m/s、1.5 A、1.125 W ≈ 1.1 W", shown(fv, "0.15") and shown(vfv, "7.5") and shown(fv / Bl1, "1.5") and near(fv * vfv, 1.125) and shown(fv * vfv, "1.1") and near(E1**2 / (4 * R1), 1.125))
q_, u_ = sp.symbols("q u", positive=True)
Fv, Fu, V = q_ * (v * ex).cross(-B * ez), q_ * (-u_ * ey).cross(-B * ez), v * ex - u_ * ey
check("標準1(4) q v×B は上向き qvB、q u×B は右向き quB。仕事率は −qvBu と +quBv で、和は 0", Fv == q_ * v * B * ey and Fu == q_ * u_ * B * ex and eq(Fv.dot(V), -q_ * v * B * u_) and eq(Fu.dot(V), q_ * u_ * B * v) and eq((Fv + Fu).dot(V), 0))
check("標準1 確かめ t ≪ τ で v ≈ (Bℓℰ0/(mR))t、f → 0 で v_f → v∞", eq(sp.diff(vt, t).subs(t, 0), B * l * E0 / (m * R)) and eq(vf.subs(f, 0), vinf))
check("標準1 確かめ 最大のとき 電池 2.25 W、熱 1.125 W、残り 1.125 W、割合 1/2", near(E1 * 1.5, 2.25) and near(R1 * 1.5**2, 1.125) and near(2.25 - 1.125, fv * vfv) and near(fv * vfv / 2.25, vfv / v1))
F0 = Bl1 * E1 / R1
check("標準1 誤り1 力 0.30 N、加速度 15 m/s²、2.0 s で 30 m/s、力の仕事率 9.0 W > 電池 4.5 W", near(F0, 0.30) and near(F0 / m1, 15) and near(F0 / m1 * 2, 30) and near(F0 * 30, 9.0) and near(E1 * 3.0, 4.5))
check("標準1 誤り2 √(2 × 4.5/0.020) ≈ 21 m/s > 15 m/s", shown(math.sqrt(2 * 4.5 / m1), "21") and math.sqrt(2 * 4.5 / m1) > v1)
check("標準1 誤り3 f = 0.30 N で v_f = 0", abs(v1 - R1 * F0 / Bl1**2) < 1e-12)
check("標準1 もう一歩 流れた電荷 mv∞/(Bℓ) = (m/(B²ℓ²))ℰ0、静電容量 2.0 F", eq(sp.integrate(It, (t, 0, sp.oo)), m * vinf / (B * l)) and eq(m * vinf / (B * l), m / (B * l) ** 2 * E0) and shown(m1 / Bl1**2, "2.0"))
Rc, Cc, Vc = sp.symbols("Rc Cc Vc", positive=True)
ic = Vc / Rc * sp.exp(-t / (Rc * Cc))
check("標準1 もう一歩 コンデンサーの充電でも、電池の仕事 CV² の半分が熱", eq(sp.integrate(Vc * ic, (t, 0, sp.oo)), Cc * Vc**2) and eq(sp.integrate(Rc * ic**2, (t, 0, sp.oo)), Cc * Vc**2 / 2))

# ── 標準2　棒につなぐ部品を替える ──────────────────────
Bl = sp.symbols("Bl", positive=True)
acc = F / (m + C * Bl**2)
check("標準2(1) 加速度 F/(m + CB²ℓ²) が m a = F − CB²ℓ² a を満たす", eq(m * acc, F - C * Bl**2 * acc))
check("標準2(1) 力 Iℓ e_y×(−B e_z) = −BℓI e_x（左向き）", (I * l * ey).cross(-B * ez) == -B * l * I * ex)
m2, Bl2, C2, L2, v02 = 0.010, 0.10, 1.0, 1.0e-4, 1.0
check("標準2(1) CB²ℓ² = 0.010 kg、加速度は 1/2 倍", near(C2 * Bl2**2, 0.010) and near(m2 / (m2 + C2 * Bl2**2), 0.5))
vv = sp.sqrt(2 * acc * x)
check("標準2(1) Fx = mv²/2 + C(Bℓv)²/2", eq(F * x, m * vv**2 / 2 + C * (Bl * vv) ** 2 / 2))
# 回路の抵抗を小さく残して追う（C、F = 0.10 N）：加速度は 5.0 m/s² に近づく
yc = rk4(lambda s, u: [(0.10 - Bl2 * (Bl2 * u[0] - u[1] / C2) / 1e-3) / m2, (Bl2 * u[0] - u[1] / C2) / 1e-3], [0, 0], 1.0, 40000)
check("標準2(1) 小さな抵抗 1 mΩ を入れて追っても、1.0 s 後の速さは F/(m + CB²ℓ²) × 1.0 s = 5.0 m/s（1%以内）", near(yc[0], 5.0, 0.01))
w2 = Bl2 / math.sqrt(m2 * L2)
check("標準2(2) mL = 1.0e-6、ω = 1.0e2 rad/s、振幅 1.0e-2 m、電流 10 A", near(m2 * L2, 1.0e-6) and shown(w2, "1.0e2") and shown(v02 / w2, "1.0e-2") and shown(Bl2 * (v02 / w2) / L2, "10"))
ys = rk4(lambda s, u: [u[1], -Bl2 * u[2] / m2, Bl2 * u[1] / L2], [0, v02, 0], pi / 2 / 100, 2000)
check("標準2(2) 刻みで追うと、1/4周期で x = 1.0 cm、v = 0、I = 10 A、LI = Bℓx", near(ys[0], 0.010, 1e-5) and abs(ys[1]) < 1e-6 and near(ys[2], 10, 1e-5) and near(L2 * ys[2], Bl2 * ys[0]))
yh = [rk4(lambda s, u: [u[1], -Bl2 * u[2] / m2, Bl2 * u[1] / L2], [0, v02, 0], T, 2000) for T in (0.007, 0.02, 0.05)]
check("標準2(3) どの時刻でも −Bℓx + LI = 0（磁束の合計が一定）", all(abs(-Bl2 * u[0] + L2 * u[2]) < 1e-9 for u in yh))
xx = sp.Function("X")(t)
check("標準2(4) 棒の力 −BℓI は 抵抗 −(B²ℓ²/R)v、コンデンサー −CB²ℓ² dv/dt、コイル −(B²ℓ²/L)x", eq(-Bl * (Bl * sp.diff(xx, t) / R), -(Bl**2 / R) * sp.diff(xx, t)) and eq(-Bl * sp.diff(C * Bl * sp.diff(xx, t), t), -C * Bl**2 * sp.diff(xx, t, 2)) and eq(-Bl * (Bl * xx / L), -(Bl**2 / L) * xx))
check("標準2(4) ωL = 0.010 Ω", shown(w2 * L2, "0.010"))


def decay(r2):
    """回路に抵抗 r2 を残したとき、1周期後の棒の速さ（はじめ 1.0 m/s）"""
    return rk4(lambda s, u: [u[1], -Bl2 * u[2] / m2, (Bl2 * u[1] - r2 * u[2]) / L2], [0, v02, 0], 2 * pi / 100, 4000)[1]


check("標準2(4) 抵抗 1e-5 Ω（ωL の 1/1000）なら1周期でほとんど弱まらず（99%以上）、0.010 Ω なら半分以下になる", decay(1e-5) > 0.99 and decay(0.010) < 0.5)
check("標準2 確かめ C → 0 で F/m、L → ∞ で ω → 0", sp.limit(acc, C, 0) == F / m and sp.limit(Bl / sp.sqrt(m * L), L, sp.oo) == 0)
check("標準2 確かめ エネルギー 5.0e-3 J で一致", shown(0.5 * m2 * v02**2, "5.0e-3") and shown(0.5 * L2 * 10**2, "5.0e-3"))
check("標準2 誤り2 力の符号を逆にすると、棒とコイルのエネルギーがどちらも増え続ける", (lambda p, q: 0.5 * m2 * q[1] ** 2 > 0.5 * m2 * p[1] ** 2 > 0.5 * m2 and q[2] ** 2 > p[2] ** 2 > 0)(*[rk4(lambda s, u: [u[1], +Bl2 * u[2] / m2, Bl2 * u[1] / L2], [0, v02, 0], T, 2000) for T in (0.01, 0.02)]))
check("標準2 誤り3 √(Bℓ/(mL)) ≈ 3.2e2 rad/s", shown(math.sqrt(Bl2 / (m2 * L2)), "3.2e2"))

# ── 標準3　コイルを裏返して ────────────────────────────
N3, S3, R3 = 200, 1.0e-2, 20.0
check("標準3(2) 2NS = 4.0 m²、8.0 μC → 4.0e-5 T、6.0 μC → 3.0e-5 T", near(2 * N3 * S3, 4.0) and shown(R3 * 8.0e-6 / 4.0, "4.0e-5") and shown(R3 * 6.0e-6 / 4.0, "3.0e-5"))
check("標準3(2) 大きさ 5.0e-5 T、tan = 4/3、約 53°", shown(math.hypot(4e-5, 3e-5), "5.0e-5") and near(4e-5 / 3e-5, 4 / 3) and shown(math.degrees(math.atan2(4, 3)), "53"))
Bv, Bh = 4.0e-5, 3.0e-5


def flip(L3, T, comp=Bv, turn=1.0, tend=None, jerk=0.0):
    """コイルを時間 T で turn × 180° 回し、回路 −N dΦ/dt − L dI/dt = RI を追って、流れた電荷を返す。jerk は速さのむら"""
    ang = lambda s: pi * turn * (s / T + jerk * math.sin(2 * pi * s / T)) if s < T else pi * turn  # noqa: E731
    dang = lambda s: pi * turn * (1 / T + jerk * 2 * pi / T * math.cos(2 * pi * s / T)) if s < T else 0.0  # noqa: E731
    emf = lambda s: N3 * S3 * comp * math.sin(ang(s)) * dang(s)  # noqa: E731
    return rk4(lambda s, u: [(emf(s) - R3 * u[0]) / L3, u[0]], [0, 0], tend or (T + 25 * L3 / R3), 40000)[1]


qs = [flip(0.5, 0.20), flip(2.0, 0.20), flip(0.5, 0.10), flip(0.5, 0.20, jerk=0.1)]
check("標準3(1) L（0.5 H、2.0 H）、かかる時間（0.20 s、0.10 s）、速さのむらを変えても、電荷は 8.0 μC", all(near(q, 8.0e-6, 1e-3) for q in qs))
check("標準3(1)(2) 水平な成分でも 6.0 μC", near(flip(0.5, 0.20, comp=Bh), 6.0e-6, 1e-3))
w3 = pi / 0.20
check("標準3(3) ω ≈ 15.7 rad/s、起電力の最大 ≈ 1.3e-3 V、0.10 s なら 2 倍", shown(w3, "15.7") and shown(N3 * Bv * S3 * w3, "1.3e-3") and near((pi / 0.10) / w3, 2))
# 回す軸が水平な成分に平行：法線は水平な成分にいつも垂直（法線 n = (0, sin α, cos α)、水平な成分は x の向き）
al = sp.symbols("alpha", real=True)
check("標準3(3) 水平な成分に平行な軸で回すと、水平な成分は磁束に効かない", sp.Matrix([0, sp.sin(al), sp.cos(al)]).dot(ex) == 0)
check("標準3 確かめ 360° 回すと電荷は 0", abs(flip(0.5, 0.20, turn=2.0)) < 1e-9)
side = lambda T: rk4(lambda s, u: [((-N3 * S3 * Bh * math.cos(w3 * s) * w3 if s < 0.20 else 0.0) - R3 * u[0]) / 0.5, u[0]], [0, 0], T, 40000)[1]  # noqa: E731
check("標準3 確かめ 鉛直な成分が 0 のとき、軸が水平な成分に垂直だと途中で電荷は流れるが、合計は 0", abs(side(0.10)) > 1e-6 and abs(side(0.20 + 25 * 0.5 / R3)) < 1e-9)
avg = 2 * N3 * Bv * S3 / 0.20
check("標準3 確かめ 平均の起電力 8.0e-4 V、電荷 8.0 μC、最大は平均の π/2 ≈ 1.6 倍", shown(avg, "8.0e-4") and near(avg / R3 * 0.20, 8.0e-6) and near(N3 * Bv * S3 * w3 / avg, pi / 2) and shown(pi / 2, "1.6"))
check("標準3 誤り1 変化を BS とすると 8.0e-5 T と 6.0e-5 T、tan は同じ 4/3", shown(R3 * 8.0e-6 / (N3 * S3), "8.0e-5") and shown(R3 * 6.0e-6 / (N3 * S3), "6.0e-5") and near(8 / 6, 4 / 3))
check("標準3 誤り2 足すと 7.0e-5 T。大きさ 5.0e-5 T は各成分より大きく、和より小さい", shown(Bv + Bh, "7.0e-5") and max(Bv, Bh) < 5.0e-5 < Bv + Bh)
pk = [max(abs(rk4(lambda s, u: [((N3 * S3 * Bv * math.sin(w3 * s) * w3 if s < 0.2 else 0) - R3 * u[0]) / L3], [0], T, 1500)[0]) for T in np.linspace(0.02, 0.4, 20)) for L3 in (0.01, 2.0)]
check("標準3 誤り3 L が大きいと、電流の山は低くなる（電荷は同じ）", pk[1] < pk[0])

# ── 標準4　遠ざかる輪と増える電流 ──────────────────────
s = sp.symbols("s", positive=True)
Xt, Ct = sp.Function("Xp", positive=True)(t), sp.Function("Ip", positive=True)(t)
Phi4 = sp.integrate(mu * I / (2 * sp.pi * s) * a, (s, x, x + b))
check("標準4(1) 磁束 (μ0Ia/2π)ln((x+b)/x)", eq(sp.expand_log(Phi4, force=True), sp.expand_log(mu * I * a / (2 * sp.pi) * sp.log((x + b) / x), force=True)))
P4 = mu * Ct * a / (2 * sp.pi) * (sp.log(Xt + b) - sp.log(Xt))
mot = mu * Ct * a / (2 * sp.pi) * b * sp.diff(Xt, t) / (Xt * (Xt + b))
ind = -mu * a / (2 * sp.pi) * (sp.log(Xt + b) - sp.log(Xt)) * sp.diff(Ct, t)
check("標準4(1) −dΦ/dt = 動く分 + 電流の変わる分（時計回りが正）", sp.simplify(-sp.diff(P4, t) - mot - ind) == 0)
s0 = sp.symbols("s0", positive=True)
Ay = lambda q: -mu * I / (2 * sp.pi) * sp.log(q / s0)  # noqa: E731
check("標準4 ベクトルポテンシャルの回転の z 成分 ∂A_y/∂x = −μ0I/(2πs)（表から裏）", eq(sp.diff(Ay(s), s), -mu * I / (2 * sp.pi * s)))
vB = lambda q: mu * I * v / (2 * sp.pi * q)  # noqa: E731
Id = sp.symbols("Id", real=True)
Ey = lambda q: mu / (2 * sp.pi) * sp.log(q / s0) * Id  # noqa: E731
check("標準4(2) 辺にそった線積分 a(f(x) − f(x+b)) が、動く分・電流の変わる分と一致（s0 は消える）", eq(a * (vB(x) - vB(x + b)), mu * I * a / (2 * sp.pi) * b * v / (x * (x + b))) and sp.simplify(sp.expand_log(a * (Ey(x) - Ey(x + b)) + mu * a / (2 * sp.pi) * sp.log((x + b) / x) * Id, force=True)) == 0)
check("標準4(3) ln 2/ln(4/3) ≈ 2.4、0.693/0.288 ≈ 2.4、与えた値の桁", shown(math.log(2) / math.log(4 / 3), "2.4") and shown(0.693 / 0.288, "2.4") and shown(math.log(2), "0.693") and shown(math.log(4 / 3), "0.288"))
check("標準4(3) b ≪ x で ln((x+b)/x) → b/x", sp.limit(sp.log(1 + b / x) * x / b, b, 0) == 1)
# (4) 起電力 0 のとき f(x) = f(x+b)。f(x) は s0 によって変わり、0 とは限らない
k4, xv, bv, vv4, I4 = mu0 / (2 * pi), 0.10, 0.10, 1.0, 10.0
dI4 = I4 * vv4 * bv / (xv * (xv + bv) * math.log((xv + bv) / xv))
ff = lambda q, s00: k4 * (I4 * vv4 / q + math.log(q / s00) * dI4)  # noqa: E731
check("標準4(4) 起電力 0 で f(x) = f(x+b)、f(x) は s0 = 1 m、10 m で違う値になり 0 でない", all(near(ff(xv, z), ff(xv + bv, z)) and abs(ff(xv, z)) > 1e-7 for z in (1.0, 10.0)) and not near(ff(xv, 1.0), ff(xv, 10.0), 0.1))
check("標準4 確かめ b ≪ x で動く分 → (μ0I/2πx²)vab", sp.limit((b * v / (x * (x + b))) / (v * b / x**2), b, 0) == 1 and eq(-sp.diff(mu * I / (2 * sp.pi * x), x), mu * I / (2 * sp.pi * x**2)))
check("標準4 確かめ dI/dt ≈ 72 A/s", shown(dI4, "72"))
r101 = math.log(0.201 / 0.101)
check("標準4 確かめ x = 0.101 m で ln = 0.688、磁束を保つ電流 ≈ 10.07 A、0.001 s で約 0.07 A", shown(r101, "0.688") and shown(10 * math.log(2) / r101, "10.07") and shown(10 * 0.693 / 0.688, "10.07") and shown(dI4 * 0.001, "0.07"))
check("標準4 誤り2 足し算にすると b → 0 でも 2/x が残る", sp.limit(1 / x + 1 / (x + b), b, 0) == 2 / x)
check("標準4 誤り3 3倍にすると磁束は 3 × 0.288/0.693 ≈ 1.25 倍", shown(3 * 0.288 / 0.693, "1.25") and shown(3 * math.log(4 / 3) / math.log(2), "1.25"))

# ── 標準5　触れずに回す ────────────────────────────────
n5, I5, a5, b5, q5, m5 = 2.0e3, 5.0, 0.020, 0.050, 1.0e-7, 1.0e-3
Bz5 = mu0 * n5 * I5
Phi5 = Bz5 * pi * a5**2
Lz = q5 * Phi5 / (2 * pi)
check("標準5(1) 2πb E_φ = −dΦ/dt から E_φ = −(μ0na²/2b)dI/dt、トルク bqE_φ = −(μ0nqa²/2)dI/dt に b がない", (lambda e: eq(e, -mu * N * a**2 / (2 * b) * Id) and eq(b * q_ * e, -mu * N * q_ * a**2 / 2 * Id))(-mu * N * sp.pi * a**2 * Id / (2 * sp.pi * b)))


def spin(dI, T, bb):
    """電流を時間 T で 0 にするあいだ、半径 bb の輪の電場とトルクを刻みごとに求めて足し、角運動量を追う"""
    tot, dt = 0.0, T / 4000
    for k in range(4000):
        e = -mu0 * n5 * a5**2 / (2 * bb) * dI((k + 0.5) * dt)
        tot += bb * q5 * e * dt
    return tot


lin = spin(lambda z: -I5 / 1.0, 1.0, 0.05)
osc = spin(lambda z: -I5 * pi / (2 * 0.3) * math.sin(pi * z / (2 * 0.3)), 0.3, 0.08)
check("標準5(2) 直線的に減らしても（b = 5 cm、1.0 s）、余弦の形に減らしても（b = 8 cm、0.3 s）、角運動量は qΦ0/2π", near(lin, Lz, 1e-6) and near(osc, Lz, 1e-5) and near(Lz, mu0 * n5 * I5 * q5 * a5**2 / 2))
check("標準5(3) 中の磁場 ≈ 1.26e-2 T、角運動量 ≈ 2.5e-13、mb² = 2.5e-6", shown(Bz5, "1.26e-2") and shown(Lz, "2.5e-13") and shown(m5 * b5**2, "2.5e-6"))
w5 = Lz / (m5 * b5**2)
check("標準5(3) ω ≈ 1.0e-7 rad/s、1周 ≈ 6.3e7 s、約2年", shown(w5, "1.0e-7") and shown(2 * pi / w5, "6.3e7") and shown(2 * pi / w5 / 3.2e7, "2"))
kk = Phi5 / (2 * pi * b5)
ue = 1.6e-19 / 9.1e-31 * kk
check("標準5(4) Φ0/(2πb) ≈ 5.0e-5、電子 ≈ 8.8e6 m/s（光の速さの約3%）", shown(kk, "5.0e-5") and shown(ue, "8.8e6") and shown(1.6e-19 / 9.1e-31 * 5.0e-5, "8.8e6") and shown(ue / 3.0e8 * 100, "3"))
check("標準5(4) 輪の速さ ≈ 5.0e-9 m/s、q/m は 1.0e-4 と約 1.8e11 C/kg", shown(b5 * w5, "5.0e-9") and shown(q5 / m5, "1.0e-4") and shown(1.6e-19 / 9.1e-31, "1.8e11") and near(ue / (b5 * w5), (1.6e-19 / 9.1e-31) / (q5 / m5)))
e5 = mu0 * n5 * a5**2 / (2 * b5) * 5.0
check("標準5 確かめ 電場 ≈ 5.0e-5 V/m、力 ≈ 5.0e-12 N、1.0 s 後 5.0e-9 m/s、1.0e-7 rad/s", shown(e5, "5.0e-5") and shown(q5 * e5, "5.0e-12") and shown(q5 * e5 / m5, "5.0e-9") and shown(q5 * e5 / m5 / b5, "1.0e-7"))
check("標準5 誤り2 b²/a² = 6.25 倍", near((mu0 * n5 * I5 * q5 * b5**2 / 2) / Lz, 6.25))
check("標準5 誤り3 輪の角運動量を電子に使うと ≈ 5.5e18 m/s（光の速さをこえる）", shown(Lz / (9.1e-31 * b5), "5.5e18"))

# ── 標準6　変わる磁束の輪 ──────────────────────────────
z = sp.symbols("z", real=True)
Pd = sp.symbols("Pd", positive=True)
Bz = mu * I * a**2 / (2 * (a**2 + z**2) ** sp.Rational(3, 2))
Ez = -Pd / 2 * a**2 / (a**2 + z**2) ** sp.Rational(3, 2)
check("標準6(1) μ0I を −dΦ/dt に読みかえると E_z", eq(Bz.subs(I, -Pd / mu), Ez))
N6, S6, a6, dI6 = 1000, 1.0e-4, 0.050, 1.0e4
M6 = mu0 * N6 * S6 / (2 * pi * a6)
# 円電流の式そのものを、輪を細かく分けたビオ-サバールの和で確かめる（z = 3 cm）
ph = np.linspace(0, 2 * pi, 2001)[:-1]
zz = 0.03
dl = np.stack([-a6 * np.sin(ph), a6 * np.cos(ph), 0 * ph], 1) * (2 * pi / 2000)
rr = np.stack([-a6 * np.cos(ph), -a6 * np.sin(ph), 0 * ph + zz], 1)
bs = 1e-7 * np.cross(dl, rr) / (np.linalg.norm(rr, axis=1) ** 3)[:, None]
check("標準6(1) 円電流の軸の上の式を、細かく分けたビオ-サバールの和で確かめる", near(bs.sum(0)[2], mu0 * a6**2 / (2 * (a6**2 + zz**2) ** 1.5)))
check("標準6(1) dΦ/dt = 4.0e-3 V、中心の電場 4.0e-2 V/m", shown(M6 * dI6, "4.0e-3") and shown(M6 * dI6 / (2 * a6), "4.0e-2") and near(mu0 / (2 * pi), 2.0e-7) and eq(Ez.subs(z, 0), -Pd / (2 * a)))
check("標準6(2) ∫a²/(a²+z²)^{3/2}dz = 2、軸の線積分 = −dΦ/dt", eq(sp.integrate(-2 * Ez / Pd, (z, -sp.oo, sp.oo)), 2) and eq(sp.integrate(Ez, (z, -sp.oo, sp.oo)), -Pd))
check("標準6(3) M = 4.0e-7 H", shown(M6, "4.0e-7"))


def linked(xw, yw):
    """(xw, yw) を通る z の向きの長い電線（1 A）の磁場を、N 個の巻き線の断面で足した磁束"""
    th = 2 * pi * (np.arange(N6) + 0.5) / N6
    px, py = a6 * np.cos(th) - xw, a6 * np.sin(th) - yw
    d2 = px**2 + py**2
    bx, by = -2e-7 * py / d2, 2e-7 * px / d2
    return float(np.sum((-bx * np.sin(th) + by * np.cos(th)) * S6))


check("標準6(3) 電線が中心、2 cm ずれ、4 cm ずれのどれでも、巻き線ごとに足した磁束は M と同じ", all(near(linked(*p), M6, 1e-6) for p in ((0, 0), (0.02, 0), (0.03, 0.0264))))
check("標準6(4) 電線がコイルの外（中心から 7 cm）なら 0", abs(linked(0.07, 0)) < 1e-6 * M6)
check("標準6(4) ω ≈ 314 rad/s、起電力の振幅 ≈ 1.3e-3 V", shown(2 * pi * 50, "314") and shown(M6 * 2 * pi * 50 * 10, "1.3e-3"))
check("標準6 確かめ |z| ≫ a で a²/|z|³、中心の電場 × 直径 = 4.0e-3 V", sp.limit((a**2 / (a**2 + z**2) ** sp.Rational(3, 2)) * z**3 / a**2, z, sp.oo) == 1 and near(M6 * dI6 / (2 * a6) * 0.10, 4.0e-3))
check("標準6 誤り2 N を忘れると 4.0e-10 H", shown(M6 / N6, "4.0e-10"))

# ── 標準7　金属の筒 ────────────────────────────────────
sg, h, B0, K = sp.symbols("sigma h B0 K", positive=True)
Bt = sp.Function("Bin")(t)
tau7 = mu * sg * b * h / 2
Ephi = sp.solve(sp.Eq(2 * sp.pi * b * sp.Symbol("e"), -sp.pi * b**2 * sp.diff(Bt, t)), sp.Symbol("e"))[0]
check("標準7(1) K = σhE_φ、B = B_e + μ0K から τ dB/dt + B = B_e", eq(Bt - mu * sg * h * Ephi, tau7 * sp.diff(Bt, t) + Bt))
Bs = B0 * (1 - sp.exp(-t / tau7))
Ks = (Bs - B0) / mu
check("標準7(2) B = B0(1 − e^{−t/τ})、K = −(B0/μ0)e^{−t/τ}", eq(tau7 * sp.diff(Bs, t) + Bs, B0) and Bs.subs(t, 0) == 0 and eq(Ks, -B0 / mu * sp.exp(-t / tau7)))
Q7 = sp.integrate(Ks**2 / (sg * h) * 2 * sp.pi * b, (t, 0, sp.oo))
check("標準7(3) 長さあたりの熱 πb²B0²/(2μ0)（σ、h によらない）", eq(Q7, sp.pi * b**2 * B0**2 / (2 * mu)))
sg7, b7, h7, B07 = 6.0e7, 0.050, 1.0e-3, 0.10
t7 = mu0 * sg7 * b7 * h7 / 2
check("標準7(3) 31.25 J ≈ 31 J", near(pi * b7**2 * B07**2 / (2 * mu0), 31.25) and shown(pi * b7**2 * B07**2 / (2 * mu0), "31"))
y7 = rk4(lambda s_, u: [(B07 - u[0]) / t7, ((u[0] - B07) / mu0) ** 2 / (sg7 * h7) * 2 * pi * b7], [0, 0], 25 * t7, 5000)
check("標準7(3) 刻みで追った熱も 31.25 J", near(y7[1], 31.25))
el = sp.symbols("ell", positive=True)
check("標準7(4) L = μ0πb²/ℓ、R = 2πb/(σhℓ)、L/R = τ ≈ 1.9e-3 s", eq((mu * sp.pi * b**2 / el) / (2 * sp.pi * b / (sg * h * el)), tau7) and shown(t7, "1.9e-3"))
slow = []
for TT in (0.05, 0.5):  # 外の磁場を時間 TT でゆっくり上げる（直線）。終わり近くの遅れ
    u = rk4(lambda s_, u: [(B07 * s_ / TT - u[0]) / t7], [0], TT, 4000)
    slow.append((B07 - u[0]) / B07 / (t7 / TT))
check("標準7(4) 外の磁場を時間 T で上げると、渦電流の磁場はもとの τ/T 倍くらい（T = 0.05、0.5 s）", all(0.9 < r < 1.1 for r in slow))
check("標準7 確かめ τ の b を h にした μ0σh²/2 ≈ 3.8e-5 s、τ の 1/50", shown(mu0 * sg7 * h7 * h7 / 2, "3.8e-5") and near(mu0 * sg7 * h7**2 / 2 / t7, 1 / 50))
check("標準7 確かめ σ → 0 で τ → 0、σ → ∞ で τ → ∞", sp.limit(tau7, sg, 0) == 0 and sp.limit(tau7, sg, sp.oo) == sp.oo)
check("標準7 誤り2 B − B_e = μ0K/2 とすると τ = μ0σbh/4（L/R の半分）", eq(-(mu / 2) * sg * h * Ephi, (mu * sg * b * h / 4) * sp.diff(Bt, t)))

# ── 標準8　渦電流のブレーキ ────────────────────────────
s8, rho8, b8, h8, a8, B8, r08 = 3.5e7, 2.7e3, 0.10, 1.0e-3, 0.020, 0.30, 0.080
Rin = a8 / (s8 * a8 * h8)
force = lambda vel: (B8 * vel * a8 / (2 * Rin)) * a8 * B8  # noqa: E731  電池と2つの抵抗の回路から
k8 = force(1.0)
check("標準8(1) 内部の抵抗 1/(σh)、F/v = σha²B²/2 = 0.63 kg/s", near(Rin, 1 / (s8 * h8)) and near(k8, s8 * h8 * a8**2 * B8**2 / 2) and shown(k8, "0.63"))
J8 = 0.5 * (rho8 * pi * b8**2 * h8) * b8**2
T8 = J8 / (k8 * r08**2)
num, den = pi * rho8 * b8**4, s8 * a8**2 * B8**2 * r08**2
check("標準8(2) 0.848/8.06、T ≈ 0.11 s（厚さによらない）", shown(num, "0.848") and shown(den, "8.06") and near(num / den, T8) and shown(T8, "0.11"))
y8 = rk4(lambda s_, u: [-r08 * force(r08 * u[0]) / J8, u[0]], [2 * pi * 5, 0], 20 * T8, 5000)
check("標準8(2) 刻みで追うと、止まるまでに ≈ 0.5 回転（5 × 0.105）", shown(y8[1] / (2 * pi), "0.5") and shown(T8, "0.105") and near(y8[1] / (2 * pi), 5 * T8, 1e-6))
v8 = 2 * pi * 5 * r08
check("標準8(3) ω0 ≈ 31.4、v ≈ 2.5 m/s、μ0σhv ≈ 0.11、1 になる速さ ≈ 23 m/s", shown(2 * pi * 5, "31.4") and shown(v8, "2.5") and shown(mu0 * s8 * h8 * v8, "0.11") and shown(mu0 * s8 * h8 * 2.5, "0.11") and shown(1 / (mu0 * s8 * h8), "23"))
check("標準8(3) 面電流の磁場 μ0K/2 と B の比は μ0σhv/4 で、はじめの速さで約 3%", near(mu0 * (s8 * h8 * B8 * v8 / 2) / 2 / B8, mu0 * s8 * h8 * v8 / 4) and shown(mu0 * s8 * h8 * v8 / 4 * 100, "3"))
check("標準8 確かめ v ≈ 2.51 m/s、0.63 × 2.51² ≈ 4.0 W", shown(v8, "2.51") and shown(0.63 * 2.51**2, "4.0"))
check("標準8 確かめ J ≈ 4.2e-4、エネルギー ≈ 0.21 J、熱 ≈ 4.0 W、比 ≈ 0.053 s = T/2", shown(J8, "4.2e-4") and shown(J8 * (10 * pi) ** 2 / 2, "0.21") and shown(k8 * v8**2, "4.0") and shown(T8 / 2, "0.053") and near(J8 * (10 * pi) ** 2 / 2 / (k8 * v8**2), T8 / 2))
check("標準8 誤り1 戻る道を忘れると力は2倍、時間は半分 ≈ 0.053 s", near((B8 * a8 / Rin) * a8 * B8, 2 * k8) and shown(J8 / (2 * k8 * r08**2), "0.053"))
check("標準8 誤り3 5 rad/s とすると 0.40 m/s、≈ 0.018、正しい角速度は約 31 rad/s", shown(5 * r08, "0.40") and shown(mu0 * s8 * h8 * 5 * r08, "0.018") and shown(10 * pi, "31"))

# ── 標準9　コイルは縮み、ふくらもうとする ──────────────
Ph = sp.symbols("Phi", positive=True)
Lc = mu * N**2 * sp.pi * a**2 / el
UP, UI = Ph**2 / (2 * Lc), Lc * I**2 / 2
Bp = Ph / (N * sp.pi * a**2)
Bi = mu * N * I / el
check("標準9(1) U = Φ²ℓ/(2μ0N²πa²)、Φ = NBπa²、U = (B²/2μ0)πa²ℓ", eq(UP, Ph**2 * el / (2 * mu * N**2 * sp.pi * a**2)) and eq(Lc * I, N * Bi * sp.pi * a**2) and eq(UP, Bp**2 / (2 * mu) * sp.pi * a**2 * el))
Fl, Fa = -sp.diff(UP, el), -sp.diff(UP, a)
check("標準9(1) F_ℓ = −(B²/2μ0)πa²、F_a = 2U/a、面積あたり B²/2μ0", eq(Fl, -Bp**2 / (2 * mu) * sp.pi * a**2) and eq(Fa, 2 * UP / a) and eq(Fa / (2 * sp.pi * a * el), Bp**2 / (2 * mu)))
check("標準9(2) 電流一定：電源の仕事 I²dL = 2dU、力は +∂U/∂ で (1) と同じ", eq(I * sp.diff(Lc * I, el), 2 * sp.diff(UI, el)) and eq(I * sp.diff(Lc * I, a), 2 * sp.diff(UI, a)) and eq(sp.diff(UI, el), -Bi**2 / (2 * mu) * sp.pi * a**2) and eq(sp.diff(UI, a), 2 * UI / a))
check("標準9(2) −(μ0N²I²πa²)/(2ℓ²)", eq(sp.diff(UI, el), -mu * N**2 * I**2 * sp.pi * a**2 / (2 * el**2)))
check("標準9(3) K = B/μ0、K × B/2 = B²/2μ0、向きは e_φ × e_z = 外向き", eq((B / mu) * B / 2, B**2 / (2 * mu)) and ey.cross(ez) == ex)
# 直接：円筒の面電流が、1つの点のところにつくる磁場（中と外の平均）を、細い輪の和で確かめる
aa, half = 1.0, 60.0


def bz_mid(s_):
    """半径 1、長さ 2×60 の円筒の面電流（K = 1）が、z = 0、軸から s_ のところにつくる B_z/μ0（z' は積分ずみの式）"""
    p = (np.arange(200000) + 0.5) * 2 * pi / 200000
    g = aa - s_ * np.cos(p)
    d2 = aa**2 + s_**2 - 2 * aa * s_ * np.cos(p)
    return float(np.sum(aa * g / d2 * 2 * half / np.sqrt(half**2 + d2)) * (2 * pi / 200000) / (4 * pi))


check("標準9(3) 面電流の磁場は 中（s = 0.9）で 1、外（s = 1.1）で 0、面の上では平均の 1/2（長さ 60 倍の円筒で数値積分）", near(bz_mid(0.9), 1, 1e-3) and abs(bz_mid(1.1)) < 1e-3 and near(bz_mid(1.0), 0.5, 1e-3))
p9 = 10**2 / (2 * mu0)
check("標準9(3) 10 T で ≈ 4.0e7 Pa、大気圧 1.0e5 Pa の約400倍", shown(p9, "4.0e7") and shown(p9 / 1.0e5 / 100, "4"))
check("標準9 確かめ 磁束一定で長さだけ変えると B は変わらず、dU = (B²/2μ0)πa² dℓ", sp.diff(Bp, el) == 0 and eq(sp.diff(UP, el), Bp**2 / (2 * mu) * sp.pi * a**2))
check("標準9 確かめ 半径 0.10 m、10 T で 1.25e6 N、約130トンの重さ", near(p9 * pi * 0.10**2, 1.25e6) and shown(p9 * pi * 0.01 / 9.8 / 1e4, "13"))
check("標準9 誤り2 B²/μ0 ≈ 8.0e7 Pa", shown(100 / mu0, "8.0e7"))
check("標準9 誤り3 Φ = Bπa² とすると力が 1/N²", eq((-(B * sp.pi * a**2) ** 2 / (2 * mu * N**2 * sp.pi * a**2)) * N**2, -B**2 / (2 * mu) * sp.pi * a**2))

# ── 標準10　並列につなぐと ─────────────────────────────
Lx, Cx, rx = 2.0e-3, 0.20e-6, 5.0
Y = lambda w: 1 / (rx - 1j * w * Lx) - 1j * w * Cx  # noqa: E731
w, r = sp.symbols("w r", positive=True)
Ys = 1 / (r - sp.I * w * L) - sp.I * w * C
check("標準10(2) 1/Z の実部と虚部", sp.simplify(Ys - (r / (r**2 + w**2 * L**2) + sp.I * (w * L / (r**2 + w**2 * L**2) - w * C))) == 0)
wp2 = 1 / (L * C) - r**2 / L**2
check("標準10(2) ω² = 1/(LC) − r²/L² で虚部 0、Z = L/(rC)", eq(r**2 + wp2 * L**2, L / C) and eq((L / (r**2 + w**2 * L**2) - C).subs(w, sp.sqrt(wp2)), 0) and eq(r / (r**2 + wp2 * L**2), r * C / L))
wp = math.sqrt(1 / (Lx * Cx) - (rx / Lx) ** 2)
w0 = 1 / math.sqrt(Lx * Cx)
check("標準10(2) Z = 2.0e3 Ω（r の400倍）、LC = 4.0e-10、5.0e4 rad/s、r/L = 2.5e3 はその 1/20", near((1 / Y(wp)).real, 2000) and abs((1 / Y(wp)).imag) < 1e-6 and near(2000 / rx, 400) and near(Lx * Cx, 4.0e-10) and near(w0, 5.0e4) and near(rx / Lx, w0 / 20))
check("標準10(2) ずれ 1/800 = 0.125% ≈ 0.1%", near(1 - wp / w0, 1 / 800, 0.01) and shown((1 - wp / w0) * 100, "0.1") and near(100 / 800, 0.125))
IL, IC = 1 / (rx - 1j * wp * Lx), -1j * wp * Cx
check("標準10(3) I = 0.50 mA、I_L = 0.50 + 9.99i mA（大きさ 10 mA）、I_C = −9.99i mA", near(abs(IL + IC), 0.50e-3) and shown(IL.real * 1e3, "0.50") and shown(IL.imag * 1e3, "9.99") and near(abs(IL), 10e-3) and shown(IC.imag * 1e3, "-9.99") and IC.real == 0)
check("標準10(3) ω = 4.994e4 rad/s、ωL ≈ 99.9 Ω、r² + ω²L² = 1.0e4 Ω²", shown(wp, "4.994e4") and shown(wp * Lx, "99.9") and near(rx**2 + (wp * Lx) ** 2, 1.0e4))
check("標準10(3) 仕事率の平均 0.25 mW どうし", near(0.5 * 1.0 * abs(IL + IC), 0.25e-3) and near(0.5 * abs(IL) ** 2 * rx, 0.25e-3))
# 時間の刻みで回路そのものを追う（コイルの枝だけ微分方程式。コンデンサーの枝は C dℰ/dt）
Tp = 2 * pi / wp
il = rk4(lambda s_, u: [(math.cos(wp * s_) - rx * u[0]) / Lx], [0], 40 * Tp, 40000)[0]
check("標準10(3) 刻みで追っても、40周期後（t = 0 と同じ位相）の I_L は Re I_L = 0.50 mA", near(il, IL.real, 0.01))
check("標準10(3) I_L と I_C の位相の差はほとんど π（3° 以内）", abs(abs(math.degrees(cmath.phase(IL) - cmath.phase(IC))) - 180) < 3)
check("標準10(4) 直列は 5.0 Ω、積は L/C = 1.0e4 Ω²", near(abs(rx - 1j * w0 * Lx + 1j / (w0 * Cx)), 5.0) and near(5.0 * 2000, Lx / Cx) and near(Lx / Cx, 1.0e4))
ser = lambda w_: 1 / abs(rx - 1j * w_ * Lx + 1j / (w_ * Cx))  # noqa: E731
check("標準10(4) 直列は共鳴の近くでだけ電流が大きく、並列は近くでだけ小さい（0.5倍・2倍と比べる）", ser(w0) > 20 * max(ser(w0 / 2), ser(2 * w0)) and abs(Y(wp)) < min(abs(Y(w0 / 2)), abs(Y(2 * w0))) / 20)
check("標準10 確かめ r → 0 で ω → 1/√(LC)、Z → ∞", sp.limit(wp2, r, 0) == 1 / (L * C) and sp.limit(L / (r * C), r, 0, "+") == sp.oo)
check("標準10 確かめ 2.5e4 rad/s で 約20 mA と 5.0 mA、電源は約 15 mA。1.0e5 rad/s でも約 15 mA", shown(1e3 / abs(rx - 1j * 2.5e4 * Lx) / 10, "2") and shown(2.5e4 * Cx * 1e3, "5.0") and shown(abs(Y(2.5e4)) * 1e3, "15") and shown(abs(Y(1.0e5)) * 1e3, "15") and shown(abs(Y(2.5e4)) / abs(Y(wp)) / 10, "3"))
check("標準10 誤り1 直列の式では 5.0 Ω、200 mA", near(1.0 / 5.0, 0.200))
check("標準10 誤り2 10 + 9.99 ≈ 20 mA なら 10 mW", shown(10 + 9.99, "20") and near(0.5 * 1.0 * 20e-3, 10e-3))
check("標準10 誤り3 r = √(L/C) = 100 Ω で ω² = 0（位相がそろう角振動数がなくなる）", near(math.sqrt(Lx / Cx), 100) and eq(wp2.subs(r, sp.sqrt(L / C)), 0))
ws = np.linspace(4.9e4, 5.1e4, 200001)
wmin = ws[np.argmin(np.abs(1 / (rx - 1j * ws * Lx) - 1j * ws * Cx))]
check("標準10 もう一歩 電流が最小の角振動数と、位相がそろう角振動数の差は約 0.1%", shown(abs(wmin - wp) / wp * 100, "0.1"))
check("標準10 もう一歩 Q値 ωL/r ≈ 20、枝の電流は電源の電流の 20 倍", shown(wp * Lx / rx, "20") and near(abs(IL) / abs(IL + IC), 20))

print("ALL OK" if ok_all else "SOME NG")
sys.exit(0 if ok_all else 1)
