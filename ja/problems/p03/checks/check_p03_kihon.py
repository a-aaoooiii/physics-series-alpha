#!/usr/bin/env python3
"""問題集 第3巻「運動方程式を解く」基本1〜10 の検算（甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と、
運動方程式を細かい刻みで追う計算（SciPy）で確かめる。書式は第1巻と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p03/checks/check_p03_kihon.py"""
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import solve_ivp
from scipy.optimize import brentq

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(e):
    return sp.simplify(e) == 0


def near(a, b, rel=1e-6):
    return abs(float(a) - float(b)) <= rel * max(1e-300, abs(float(b)))


def shown(exact, text):
    """解説に書いた丸めた値 text が、丸める前の値 exact を同じけた数で丸めたものか"""
    v = Decimal(str(sp.N(sp.sympify(exact), 30)))
    return v.quantize(Decimal(text), rounding=ROUND_HALF_UP) == Decimal(text)


def run(f, y0, T, events=None):
    return solve_ivp(f, (0, T), y0, method="DOP853", rtol=1e-10, atol=1e-13, dense_output=True, events=events)


t, s, y, x = sp.symbols("t s y x", real=True)
G = 9.8

# ── 基本1　傾きの図だけで、落ち方を読む ───────────────────────
m, c, g, vt = sp.symbols("m c g v_t", positive=True)
Y = sp.Function("Y")
F1 = lambda q: 1 - q * abs(q)
for sg, nm in ((1, "落ちる y > 0"), (-1, "上る y < 0")):
    q = sp.symbols("q", positive=True) * sg
    acc = g - c / m * (vt * q) * abs(vt * q)                       # dv/dt
    dyds = acc / vt * (vt / g)                                     # dy/ds = (dv/dt)/v_t ÷ (ds/dt)
    check(f"基本1(1) dy/ds = 1 − y|y|（{nm}、c = mg/v_t²）", zero(dyds.subs(c, m * g / vt**2) - (1 - q * abs(q))))
check("基本1(2) 傾きの表 2、1.25、1、0.75、0、−1.25、−3", [F1(v) for v in (-1, -.5, 0, .5, 1, 1.5, 2)] == [2, 1.25, 1, .75, 0, -1.25, -3])
sols = {y0: run(lambda T, U: [F1(U[0])], [y0], 2.5) for y0 in (-1.0, 0.0, 2.0)}
ss = np.linspace(0, 2.5, 501)
ref = {-1.0: np.where(ss < np.pi / 4, np.tan(ss - np.pi / 4), np.tanh(ss - np.pi / 4)), 0.0: np.tanh(ss), 2.0: 1 / np.tanh(ss + np.log(3) / 2)}
check("基本1 図1の3本の曲線（tan→tanh、tanh、coth）は、傾きの式を数値で追った解と一致", all(np.max(abs(sols[k].sol(ss)[0] - ref[k])) < 1e-6 for k in ref))
check("基本1(2) y(0) = −1、0 は y = 1 より下、y(0) = 2 は上のまま（横切らない）", np.all(sols[-1.0].sol(ss)[0] < 1) and np.all(sols[0.0].sol(ss)[0] < 1) and np.all(sols[2.0].sol(ss)[0] > 1))
check("基本1(2) 最高点を通ったあとは、静かに離した物体と同じ形（時刻をずらすと重なる）", np.max(abs(sols[-1.0].sol(np.pi / 4 + ss[:300])[0] - np.tanh(ss[:300]))) < 1e-6)
ev = lambda T, U: U[0]
r1 = run(lambda T, U: [F1(U[0])], [-1.0], 2, events=ev).t_events[0][0]
check("基本1(3) 最高点の s は 1/2 と 1 のあいだ。本当の値 π/4 ≈ 0.785", 0.5 < r1 < 1 and near(r1, np.pi / 4) and shown(sp.pi / 4, "0.785"))
check("基本1(3) −1 <= y <= 0 の傾きは1以上2以下（はじめがいちばん大きい）", all(1 <= F1(v) <= 2 for v in np.linspace(-1, 0, 101)) and F1(-1) == 2 and F1(0) == 1)
check("基本1 確かめ：y = −0.5 で分けると 0.25 + 0.4 = 0.65 < s < 0.4 + 0.5 = 0.9（幅は 0.5 から 0.25 へ）",
      near(.5 / F1(-1) + .5 / F1(-.5), .65) and near(.5 / F1(-.5) + .5 / F1(0), .9) and .65 < r1 < .9 and near(.9 - .65, (1 - .5) / 2))
check("基本1(3) v_t/g = 2.0 s、範囲は 1.0〜2.0 s、本当の値は約 1.6 s", near(19.6 / 9.8, 2.0) and shown(sp.pi / 2, "1.6"))
check("基本1 確かめ：抵抗がなければ v_t/g（s = 1）で最高点", near(run(lambda T, U: [1.0], [-1.0], 2, events=ev).t_events[0][0], 1))
check("基本1 確かめ：y = tan(s − π/4) は dy/ds = 1 + y²、y(0) = −1", zero(sp.diff(sp.tan(s - sp.pi / 4), s) - 1 - sp.tan(s - sp.pi / 4) ** 2) and sp.tan(-sp.pi / 4) == -1)
check("基本1 誤り1：上りで 1 − y² とすると y = −1 で傾き0（正しくは2）", 1 - (-1) ** 2 == 0)
check("基本1 誤り2：y = 2 では抵抗力は重力の4倍、傾き −3", 2 * 2 == 4 and F1(2) == -3)
check("基本1 もう一歩：速さ Y·v_t の投げ上げは s = arctan Y（< π/2）で最高点。(π/2)·2.0 s ≈ 3.1 s",
      all(near(run(lambda T, U: [F1(U[0])], [-v], 2, events=ev).t_events[0][0], np.arctan(v), 1e-6) for v in (.5, 3., 20.)) and shown(sp.pi, "3.1"))

# ── 基本2　冷たいミルクは、先に入れるか、あとに入れるか ─────────────
r, T0, Ts, Tm, q = sp.symbols("r T_0 T_s T_m q", real=True)   # q = e^(−kt)
mix = lambda A, B, rr: (1 - rr) * A + rr * B
cool = lambda T, qq, S: S + (T - S) * qq
TA, TB = cool(mix(T0, Tm, r), q, Ts), mix(cool(T0, q, Ts), Tm, r)
R = sp.Rational
base = {r: R(1, 5), T0: 90, Ts: 20, Tm: 5, q: R(1, 2)}
check("基本2(1) A：混ぜて 73 ℃（差 53）→ 差 26.5 → 46.5 ℃", mix(90, 5, R(1, 5)) == 73 and TA.subs(base) == R(93, 2))
check("基本2(1) B：差 70 → 35、55 ℃ → 混ぜて 45 ℃", cool(90, R(1, 2), 20) == 55 and TB.subs(base) == 45)
check("基本2(2) T_A − T_B = r(T_s − T_m)(1 − e^(−kt))。T_0 が消える", zero(TA - TB - r * (Ts - Tm) * (1 - q)) and T0 not in sp.expand(TA - TB).free_symbols)
check("基本2(2) 混ぜた温度の「室温との差」も同じ重みの平均", zero(mix(T0, Tm, r) - Ts - mix(T0 - Ts, Tm - Ts, r)))
check("基本2(3) T_m = T_s なら差は0", zero((TA - TB).subs(Tm, Ts)))
check("基本2 確かめ：t → 0（q = 1）で0。t → ∞（q = 0）で A 20 ℃、B 17 ℃、差 3 ℃",
      zero((TA - TB).subs(q, 1)) and TA.subs({**base, q: 0}) == 20 and TB.subs({**base, q: 0}) == 17 and R(1, 5) * 15 == 3)
b60 = {**base, T0: 60}
check("基本2 確かめ：T_0 = 60 ℃ でも 34.5 ℃ と 33.0 ℃、差 1.5 ℃", TA.subs(b60) == R(69, 2) and TB.subs(b60) == 33 and (TA - TB).subs(base) == R(3, 2))
e0 = {**base, Ts: 0}
check("基本2 誤り1：温度そのものを半分にすると A 36.5 ℃、B 37 ℃（順番が逆になる）", TA.subs(e0) == R(73, 2) and TB.subs(e0) == 37)
check("基本2 もう一歩：A の待つあいだの q が大きい（k が小さい）と、T_A はさらに高い", TA.subs({**base, q: R(11, 20)}) > TA.subs(base))
check("基本2 もう一歩：室温より温かいミルク（30 ℃）なら、あとに入れるほうが熱い", (TA - TB).subs({**base, Tm: 30}) < 0)

# ── 基本3　霧と雨の境目 ──────────────────────────────
beta, rho, rw = 3.4e-4, 1.2, 1.0e3
W = lambda rr: rw * 4 * np.pi / 3 * rr**3 * G
b3, c3 = (lambda rr: beta * rr), (lambda rr: .80 * rho * rr**2)
vA = lambda rr: brentq(lambda v: b3(rr) * v - W(rr), 0, 1e12)
vB = lambda rr: brentq(lambda v: c3(rr) * v**2 - W(rr), 0, 1e6)
vAB = lambda rr: brentq(lambda v: b3(rr) * v + c3(rr) * v**2 - W(rr), 0, 1e6)
check("基本3(1) 係数：4π/3 = 4.19、重さ 4.11×10⁴ r³、v1 = 1.21×10⁸ r²、v2² = 4.28×10⁴ r、v2 = 2.07×10² √r",
      shown(4 * sp.pi / 3, "4.19") and shown(W(1) / 1e4, "4.11") and shown(vA(1) / 1e8, "1.21") and shown(W(1) / .96 / 1e4, "4.28") and shown(vB(1) / 1e2, "2.07") and shown(sp.sqrt(4.28), "2.07"))
check("基本3(1) 半径10倍で100倍と √10 ≈ 3.2倍", near(vA(1e-3) / vA(1e-4), 100) and near(vB(1e-3) / vB(1e-4), np.sqrt(10)) and shown(sp.sqrt(10), "3.2"))
rc = brentq(lambda rr: vA(rr) - vB(rr), 1e-6, 1e-2)
check("基本3(2) 境目の半径 1.43×10⁻⁴ m（約 0.14 mm）、そこでの v1 = 2.47（約 2.5）m/s", shown(rc * 1e4, "1.43") and shown(rc * 1e3, "0.14") and shown(vA(rc), "2.47") and shown(vA(rc), "2.5"))
check("基本3(2) 与えた値と、丸めた係数での計算：1.71^(2/3) = 1.43、2.07×10²/1.21×10⁸ = 1.71×10⁻⁶、1.21×1.43² = 2.47",
      shown(1.71 ** (2 / 3), "1.43") and shown(2.07 / 1.21, "1.71") and shown(1.21 * 1.43**2, "2.47"))
rf, rr_ = 1.6e-5, 1.6e-3
check("基本3(2) 霧 0.016 mm：0.031 と 0.83 m/s（小さいのは v1、3.1 cm/s）", shown(vA(rf), "0.031") and shown(vB(rf), "0.83") and vA(rf) < vB(rf) and near(rf**2, 2.56e-10) and near(np.sqrt(rf), 4.0e-3))
check("基本3(2) 雨 1.6 mm：3.1×10² と 8.3 m/s（小さいのは v2）", shown(vA(rr_) / 100, "3.1") and shown(vB(rr_), "8.3") and vB(rr_) < vA(rr_) and near(np.sqrt(rr_), .040))
fall = lambda rr: run(lambda T, U: [G - (b3(rr) * U[0] + c3(rr) * U[0] ** 2) * G / W(rr)], [0.0], 20 * min(vA(rr), vB(rr)) / G).y[0]
check("基本3(2) 静かに落とした水滴の速さは、v1・v2 の小さいほうをこえない（数値で追う）", all(np.max(fall(z)) < min(vA(z), vB(z)) for z in (rf, rc, rr_)))
check("基本3(2) 小さいほうの速さでは、もう一方の抵抗力は重さの 4% 以下（霧・雨）", c3(rf) * vA(rf) ** 2 / W(rf) < .04 and b3(rr_) * vB(rr_) / W(rr_) < .04)
check("基本3(2) もう一方の抵抗力は、雨つぶで重さの約 0.03 倍（v2/v1）、霧のつぶで約 0.001 倍（(v1/v2)²）",
      shown(b3(rr_) * vB(rr_) / W(rr_), "0.03") and near(b3(rr_) * vB(rr_) / W(rr_), vB(rr_) / vA(rr_)) and shown(c3(rf) * vA(rf) ** 2 / W(rf), "0.001"))
check("基本3(3) 境目で足すと v = (√5 − 1)/2 ≈ 0.62 倍、約 1.5 m/s", near(vAB(rc) / vA(rc), (np.sqrt(5) - 1) / 2) and shown((sp.sqrt(5) - 1) / 2, "0.62") and shown(vAB(rc), "1.5") and shown(.62 * 2.47, "1.5"))
check("基本3 確かめ：足した式で雨つぶ約 8.2 m/s（差 2% 以下）、霧のつぶの差 0.2% 以下", shown(vAB(rr_), "8.2") and 0 < 1 - vAB(rr_) / vB(rr_) < .02 and 0 < 1 - vAB(rf) / vA(rf) < .002)
check("基本3 誤り1：大きいほうを使うと雨つぶが約 310 m/s（音の速さ 340 m/s に近い）", shown(vA(rr_) / 10, "31"))
check("基本3 誤り2：r = 1.6 をそのまま入れると約 260 m/s", shown(vB(1.6) / 10, "26"))
check("基本3 もう一歩：2つの抵抗力の比は 0.80ρrv/β で、境目の v1 で1", near(c3(rc) * vA(rc) ** 2 / (b3(rc) * vA(rc)), .80 * rho * rc * vA(rc) / beta) and near(.80 * rho * rc * vA(rc) / beta, 1))

# ── 基本4　塩水の濃さを、2通りに数える ────────────────────
tp = sp.symbols("t_p", nonnegative=True)
S4 = 10 * (100 + tp) - sp.Integer(10) ** 7 / (100 + tp) ** 2
C4 = 10 * (1 - (sp.Integer(100) / (100 + tp)) ** 3)
check("基本4(1)(2) S' + 2S/(100+t) = 30、S(0) = 0", zero(sp.diff(S4, tp) + 2 * S4 / (100 + tp) - 30) and S4.subs(tp, 0) == 0)
check("基本4(2) 積分因子 e^(2 ln(100+t)) = (100+t)²、((100+t)²S)' = 30(100+t)²", zero(sp.exp(2 * sp.log(100 + tp)) - (100 + tp) ** 2) and zero(sp.diff((100 + tp) ** 2 * S4, tp) - 30 * (100 + tp) ** 2))
check("基本4(3) (100+t)C' = 3(10 − C)、C = S/(100+t)、C(0) = 0", zero((100 + tp) * sp.diff(C4, tp) - 3 * (10 - C4)) and zero(S4 / (100 + tp) - C4) and C4.subs(tp, 0) == 0)
D4 = sp.symbols("D4")
Cgen = 10 - D4 / (100 + tp) ** 3
check("基本4(3) 一般解 10 − C = D/(100+t)³。D = 0 が定数の解 C = 10、C(0) = 0 なら D = 10×100³", zero((100 + tp) * sp.diff(Cgen, tp) - 3 * (10 - Cgen)) and Cgen.subs(D4, 0) == 10 and sp.solve(Cgen.subs(tp, 0), D4) == [10**7])


# 数値：塩と水を小さな時間ごとに出し入れして数える
def tank(T, qin=3.0, qout=2.0, n=200000):
    V, S, h = 100.0, 0.0, T / n
    for _ in range(n):
        S += h * (10 * qin - qout * S / V)
        V += h * (qin - qout)
    return V, S


V100, S100 = tank(100)
check("基本4 数値：100 分後の体積 200 L、塩 1750 g、8.75 g/L", near(V100, 200) and near(S100, 1750, 1e-5) and near(S100 / V100, 8.75, 1e-5) and S4.subs(tp, 100) == 1750 and C4.subs(tp, 100) == R(35, 4))
lam, V0, qi, qo, cin = sp.symbols("lam V0 qi qo cin", positive=True)
Cg = sp.Function("Cg")(tp)
VV = V0 + (qi - qo) * tp
expr = sp.diff(VV * Cg, tp) - (cin * qi - qo * Cg)
check("基本4(4) 出す量 qo は体積の中だけに残る：V C' = qi(cin − C)", zero(sp.expand(expr) - sp.expand(VV * sp.diff(Cg, tp) - qi * (cin - Cg))))
check("基本4 確かめ：t → ∞ で 10 g/L、t が小さいとき S ≈ 30t", sp.limit(C4, tp, sp.oo) == 10 and sp.limit(S4 / tp, tp, 0) == 30)
Sx = 1500 * (1 - sp.exp(-tp / 50))
check("基本4 誤り1：S' = 30 − 2S/100 の解 1500(1 − e^(−t/50))。S/(100+t) は、やがて減って0に近づく", zero(sp.diff(Sx, tp) - 30 + 2 * Sx / 100) and sp.limit(Sx / (100 + tp), tp, sp.oo) == 0 and float((Sx / (100 + tp)).subs(tp, 400)) < float((Sx / (100 + tp)).subs(tp, 100)))
Cx = 15 * (1 - (100 / (100 + tp)) ** 2)
check("基本4 誤り2：(100+t)C' = 30 − 2C の解は 15 g/L に近づく", zero((100 + tp) * sp.diff(Cx, tp) - 30 + 2 * Cx) and sp.limit(Cx, tp, sp.oo) == 15)
check("基本4 もう一歩：出し入れ 3 L ずつなら C = 10(1 − e^(−0.03t))、100 分後 約 9.5 g/L", near(tank(100, 3, 3)[1] / 100, 10 * (1 - np.exp(-3)), 1e-4) and shown(10 * (1 - sp.exp(-3)), "9.5"))

# ── 基本5　はね上がる砂 ─────────────────────────────
a, om = sp.symbols("a omega", positive=True)
xs = a * sp.cos(om * t)
check("基本5(1) N = mg + m x'' = m(g − ω²x)", zero(m * g + m * sp.diff(xs, t, 2) - m * (g - om**2 * xs)))
check("基本5(2) a = 2.0 mm：ω² = 4900、ω = 70 rad/s、約 11 Hz", near(G / 2.0e-3, 4900) and near(np.sqrt(4900), 70) and shown(35 / sp.pi, "11"))
wa, aa = 70.0, 4.0e-3
xl = G / wa**2
vl = wa * np.sqrt(aa**2 - xl**2)
check("基本5(3) 離れる高さ 2.0 mm、v² = 0.0588、速さ約 0.24 m/s（70·2√3×10⁻³）、さらに 3.0 mm、届く高さ 5.0 mm",
      near(xl, 2.0e-3) and near(vl**2, .0588) and shown(vl, "0.24") and near(vl, 70 * 2 * np.sqrt(3) * 1e-3) and near(vl**2 / (2 * G), 3.0e-3) and near(xl + vl**2 / (2 * G), 5.0e-3))


# 数値：砂粒を、板に押されるか重力だけかを毎回判定しながら追う（t = 0 はいちばん低いところ）
def bounce(amp, w, n=40000):
    T = 2 * np.pi / w
    tt = np.linspace(0, T, n + 1)
    xb, vb, ab = -amp * np.cos(w * tt), amp * w * np.sin(w * tt), amp * w**2 * np.cos(w * tt)
    i = int(np.argmax(ab < -G)) if np.any(ab < -G) else None
    if i is None:
        return None, amp, True
    k = np.arange(i, n + 1)
    sand = xb[i] + vb[i] * (tt[k] - tt[i]) - G * (tt[k] - tt[i]) ** 2 / 2
    up = tt[k] - tt[i] <= vb[i] / G
    return xb[i], np.max(sand[up]), np.all(sand[up][1:] >= xb[k][up][1:] - 1e-12)


x5, top5, above5 = bounce(aa, wa)
check("基本5(3) 数値：加速度が −g をこえた所で離れ、高さ 2.0 mm → 5.0 mm、上がるあいだ砂粒は板より上", near(x5, 2.0e-3, 1e-3) and near(top5, 5.0e-3, 1e-3) and above5)
check("基本5(3) 板が 2.0 mm より上にいる時間 (2π/3)/70 ≈ 0.030 s > 砂粒の上り v/g ≈ 0.025 s", shown(2 * sp.pi / 3 / 70, "0.030") and shown(vl / G, "0.025") and 2 * np.pi / 3 / 70 > vl / G)
tau5 = np.linspace(0, 2 * np.pi / 3 / wa, 3001)
gap5 = (xl + vl * tau5 - G * tau5**2 / 2) - aa * np.cos(wa * tau5 - np.pi / 3)
check("基本5(3) 板が 2.0 mm より上にいるあいだ（cos ωt > 1/2）、砂粒と板のあいだは開き続ける", np.all(np.diff(gap5) > -1e-15) and near(np.cos(np.pi / 3), .5))
reach = lambda A, w: G / (2 * w**2) + A**2 * w**2 / (2 * G)
check("基本5 確かめ：届く高さ g/(2ω²) + a²ω²/(2g)。a = g/ω² で a", near(reach(aa, wa), 5e-3) and near(reach(G / wa**2, wa), G / wa**2))
check("基本5 誤り1：いちばん高いところでは N = m(g − 2g) = −mg、届く高さは 4.0 mm", near(wa**2 * aa, 2 * G))
check("基本5 誤り2：N = m(g + ω²x) = 0 なら x = −2.0 mm", near(-G / wa**2, -2.0e-3))
check("基本5 もう一歩：届く高さは (n + 1/n)/2 倍、n = 2 で 5/4 倍（n = 1.1〜20 で、上がるあいだ板に追いつかれない）",
      all(near(bounce(G * n / wa**2, wa)[1], G * n / wa**2 * (n + 1 / n) / 2, 1e-3) and bounce(G * n / wa**2, wa)[2] for n in (1.1, 1.5, 2, 3, 5, 10, 20) if np.sqrt(n * n - 1) + np.pi - np.arccos(1 / n) < 2 * np.pi) and (2 + .5) / 2 == 1.25)

# ── 基本6　戻り方は、初速で決まる ────────────────────────
v0 = sp.symbols("v0", real=True)
X6 = ((3 + v0) * sp.exp(-t) - (1 + v0) * sp.exp(-3 * t)) / 2
check("基本6(1) x'' + 4x' + 3x = 0、x(0) = 1、x'(0) = v0。過減衰 4 > 2√3", zero(sp.diff(X6, t, 2) + 4 * sp.diff(X6, t) + 3 * X6) and X6.subs(t, 0) == 1 and zero(sp.diff(X6, t).subs(t, 0) - v0) and 4 > 2 * np.sqrt(3))
check("基本6(2) 3つの解", zero(X6.subs(v0, 0) - (3 * sp.exp(-t) - sp.exp(-3 * t)) / 2) and zero(X6.subs(v0, -3) - sp.exp(-3 * t)) and zero(X6.subs(v0, -5) + sp.exp(-t) - 2 * sp.exp(-3 * t)))
evx, evv = (lambda T, U: U[0]), (lambda T, U: U[1])
r6 = run(lambda T, U: [U[1], -4 * U[1] - 3 * U[0]], [1.0, -5.0], 3, events=[evx, evv])
tm6 = r6.t_events[1][0]
check("基本6(2) 数値：v0 = −5 は t = (ln 2)/2 ≈ 0.35 で0、t = (ln 6)/2 ≈ 0.90 で最小 −√6/9 ≈ −0.27",
      near(r6.t_events[0][0], np.log(2) / 2) and near(tm6, np.log(6) / 2) and near(r6.sol(tm6)[0], -np.sqrt(6) / 9) and shown(sp.log(2) / 2, "0.35") and shown(sp.log(6) / 2, "0.90") and shown(-sp.sqrt(6) / 9, "-0.27"))
check("基本6(2) 与えた値 ln 2 = 0.693、ln 3 = 1.099、√6 = 2.45", shown(sp.log(2), "0.693") and shown(sp.log(3), "1.099") and shown(sp.sqrt(6), "2.45"))
ncross = lambda v: len(run(lambda T, U: [U[1], -4 * U[1] - 3 * U[0]], [1.0, v], 9, events=evx).t_events[0])
check("基本6(3) 数値：0を横切る回数は v0 = −3.2、−5、−20 で1回、−2.9、−1、0、5 で0回", [ncross(v) for v in (-3.2, -5., -20., -2.9, -1., 0., 5.)] == [1, 1, 1, 0, 0, 0, 0])
check("基本6(3) v0 > −3 で (1+v0)/(3+v0) < 1、v0 < −3 で > 1", all((1 + v) / (3 + v) < 1 for v in (-2.99, -2, 0, 9)) and all((1 + v) / (3 + v) > 1 for v in (-3.01, -5, -40)))
check("基本6 確かめ：v0 = −1 で e^(−t) だけ", zero(X6.subs(v0, -1) - sp.exp(-t)))
check("基本6 確かめ：v0 = −5、t = 1 で −0.368 + 2×0.050 = −0.27", shown(-sp.exp(-1), "-0.368") and shown(sp.exp(-3), "0.050") and shown(-sp.exp(-1) + 2 * sp.exp(-3), "-0.27"))
C1, C2 = sp.symbols("C1 C2")
bad = lambda v: sp.solve([C1 + C2 - 1, C1 + 3 * C2 - v], [C1, C2])
check("基本6 誤り2：符号を落とすと、v0 = 0 では正しい答えと同じ、v0 = −3 では 3e^(−t) − 2e^(−3t)（x'(0) = +3）",
      bad(0) == {C1: R(3, 2), C2: R(-1, 2)} and bad(-3) == {C1: 3, C2: -2} and -3 - 3 * (-2) == 3)
crit = lambda T: (1 + np.sqrt(3) * T) * np.exp(-np.sqrt(3) * T)
over = lambda v, T: float(X6.subs({v0: v, t: T}))
check("基本6 もう一歩：γ = 2√3 の臨界減衰（静かに離す）は、v0 = −3 の過減衰より遅く、静かに離した過減衰より速い（t = 3）", over(-3, 3) < crit(3) < over(0, 3))

# ── 基本7　矢印で読む共鳴 ──────────────────────────────
w = sp.symbols("w", positive=True)
Fc = 25 - w**2 - 3 * sp.I * w
lhs = sp.diff(sp.cos(w * t), t, 2) + 3 * sp.diff(sp.cos(w * t), t) + 25 * sp.cos(w * t)
check("基本7(1) x = cos ωt を続ける力は Re[(25 − ω² − 3iω)e^(−iωt)]", zero(lhs - sp.re(sp.expand((Fc * (sp.cos(w * t) - sp.I * sp.sin(w * t))), complex=True))))
F7 = lambda z: 25 - z**2 - 3j * z
check("基本7(2) F = 9 − 12i、−15i、−11 − 18i、大きさ 15、15、√445 ≈ 21.1", F7(4) == 9 - 12j and F7(5) == -15j and F7(6) == -11 - 18j and abs(F7(4)) == 15 and 11**2 + 18**2 == 445 and shown(sp.sqrt(445), "21.1"))


# 数値：その力で実際に押し続け、変位の遅れと振幅を読む
def lag(z):
    F = F7(z)
    r_ = run(lambda T, U: [U[1], -3 * U[1] - 25 * U[0] + (F * np.exp(-1j * z * T)).real], [0.0, 0.0], 24)
    T1 = 2 * np.pi / z
    tt = np.linspace(24 - T1, 24, 20001)
    A = 2 * np.trapezoid(r_.sol(tt)[0] * np.exp(1j * z * tt), tt) / T1
    return abs(A), np.degrees(np.angle(A) - np.angle(F)) % 360


check("基本7(2) 数値：振幅はどれも1、遅れは 53°、90°、121°", all(near(lag(z)[0], 1, 1e-5) and shown(lag(z)[1], d) for z, d in ((4, "53"), (5, "90"), (6, "121"))))
check("基本7(2) 与えた角 arctan(4/3) = 53°、arctan(18/11) = 59°、180 − 59 = 121", shown(np.degrees(np.arctan(4 / 3)), "53") and shown(np.degrees(np.arctan(18 / 11)), "59"))
uu = sp.symbols("u", positive=True)
check("基本7(3) |F|² = (u − 20.5)² + 204.75（20.5² = 420.25）", zero((25 - uu) ** 2 + 9 * uu - (uu - R(41, 2)) ** 2 - R(819, 4)) and 20.5**2 == 420.25)
zz = np.linspace(3, 6, 300001)
check("基本7(3) 数値：最小は ω ≈ 4.5 rad/s で約 14.3（< 15）", shown(zz[np.argmin(abs(F7(zz)))], "4.5") and shown(np.min(abs(F7(zz))), "14.3") and shown(sp.sqrt(R(41, 2)), "4.53") and shown(sp.sqrt(R(819, 4)), "14.3"))
check("基本7 もう一歩：同じ力で振幅が最大になる √(ω0² − γ²/2) = √20.5 と一致", near(np.sqrt(25 - 9 / 2), np.sqrt(20.5)))
check("基本7 確かめ：ω → 0 で F → 25、ω = 4 で 9cos4t − 12sin4t", F7(0) == 25 and zero(lhs.subs(w, 4) - 9 * sp.cos(4 * t) + 12 * sp.sin(4 * t)))
check("基本7 確かめ：ω が大きいと遅れは180°に近い", 175 < -np.degrees(np.angle(F7(60.))) < 180)
check("基本7 誤り1：+3iω でも大きさは同じで、偏角の符号だけ変わる", abs(9 + 12j) == 15 and np.angle(9 + 12j) > 0)

# ── 基本8　山の高さと間隔から、ばねと抵抗を読む ────────────────
g8, w8 = 4 * np.log(1.25), 4 * np.pi
b8, k8 = .20 * g8, .20 * (w8**2 + g8**2 / 4)
check("基本8(2) 与えた 0.223 から γ = 0.892（約 0.89）1/s、b ≈ 0.18 kg/s、ω0² = 158.1、k = 31.6（約 32）N/m", near(2 * .223 / .50, .892) and shown(g8, "0.89") and shown(b8, "0.18") and shown(w8**2 + g8**2 / 4, "158.1") and shown(k8, "31.6") and shown(k8, "32"))
check("基本8(2) 与えた値 ln 1.25 = 0.223、π² = 9.87、16×9.87 = 157.9、比 1.25", shown(sp.log(R(5, 4)), "0.223") and shown(sp.pi**2, "9.87") and shown(16 * 9.87, "157.9") and near(8.0 / 6.4, 1.25))
r8 = run(lambda T, U: [U[1], -(b8 * U[1] + k8 * U[0]) / .20], [10.0, 0.0], 1.6, events=evv)
te = [z for z in r8.t_events[0] if z > 1e-6]
pk = [z for z in te if r8.sol(z)[0] > 0]
check("基本8 数値：求めた b・k で追うと、山は 0.50 s ごとに 8.0、6.4 cm", near(pk[0], .50, 1e-5) and near(pk[1] - pk[0], .50, 1e-5) and near(r8.sol(pk[0])[0], 8.0, 1e-5) and near(r8.sol(pk[1])[0], 6.4, 1e-5))
ga, w1, A = sp.symbols("gamma omega1 A", positive=True)
xd = A * sp.exp(-ga * t / 2) * sp.cos(w1 * t)
tmx = -sp.atan(ga / (2 * w1)) / w1
check("基本8(1) 山の角 θ = −arctan(γ/2ω1)（−π/2 と0のあいだ）で x' = 0、x'' < 0", zero(sp.diff(xd, t).subs(t, tmx)) and float(sp.diff(xd, t, 2).subs(t, tmx).subs({ga: 1, w1: 3, A: 1})) < 0)
check("基本8(1) x' の式 −a e^(−γt/2)[(γ/2)cosθ + ω1 sinθ]", zero(sp.diff(xd, t) + A * sp.exp(-ga * t / 2) * (ga / 2 * sp.cos(w1 * t) + w1 * sp.sin(w1 * t))))
check("基本8(1) 次の山は 2π/ω1 後で、高さは e^(−γT1/2) 倍", zero(sp.diff(xd, t).subs(t, tmx + 2 * sp.pi / w1)) and zero(sp.expand_trig(xd.subs(t, tmx + 2 * sp.pi / w1)) / xd.subs(t, tmx) - sp.exp(-ga * sp.pi / w1)))
rat = np.sqrt(w8**2 + g8**2 / 4) / w8
check("基本8(3) u ≈ 0.0013、ω0/ω1 ≈ 1.0006（約 0.06%）、間隔の延びは約 0.0003 s", shown(g8**2 / 4 / w8**2, "0.0013") and shown(rat, "1.0006") and shown((rat - 1) * 100, "0.06") and shown(.50 - 2 * np.pi / (rat * w8), "0.0003"))
check("基本8(3) エネルギーは 0.64 倍（36% 失う）", near(r8.sol(pk[0])[0] ** 2 / 100, .64, 1e-5) and near(1 - .80**2, .36))
check("基本8 確かめ：2つ先の山は 10.0/1.25² = 6.4 cm、γT1 = 0.446", near(10 / 1.25**2, 6.4) and shown(g8 * .5, "0.446"))
check("基本8 誤り1：γ ≈ 0.45 とすると次の山は約 8.9 cm", shown(np.log(1.25) / .5, "0.45") and shown(10 * np.exp(-.45 * .25), "8.9"))
check("基本8 誤り2：符号を取りちがえると k = 31.5 N/m（丸めると同じ 32）", shown(.20 * (w8**2 - g8**2 / 4), "31.5") and shown(.20 * (w8**2 - g8**2 / 4), "32"))
# もう一歩：大きさの変わらない摩擦力では、山の高さは同じ量ずつ減る（d = 0.5 cm、ω = 4π で1往復に 4d = 2 cm）
xm, seq = 10.0, [10.0]
for _ in range(2):
    xm = -(xm - 2 * .5)
    xm = -(xm + 2 * .5)
    seq.append(xm)
check("基本8 もう一歩：一定の摩擦力なら 10.0、8.0、6.0 cm と同じ量ずつ減る", seq == [10.0, 8.0, 6.0])

# ── 基本9　共鳴の山から、装置の中身を読む ────────────────────
o0, gg = sp.symbols("omega0 gamma0", positive=True)
wp = sp.solve(sp.Eq(w**2 - gg * w - o0**2, 0), w)
wmn = sp.solve(sp.Eq(w**2 + gg * w - o0**2, 0), w)
pos = lambda L: [z for z in L if float(z.subs({o0: 9, gg: 1.9})) > 0][0]
check("基本9(1) ω₊ − ω₋ = γ、ω₊ω₋ = ω0²", zero(pos(wp) - pos(wmn) - gg) and zero(sp.expand(pos(wp) * pos(wmn)) - o0**2))
check("基本9(1) ((ω₊ + ω₋)/2)² − ω₊ω₋ = γ²/4（真ん中は ω0 より大きい）", zero(sp.expand(((pos(wp) + pos(wmn)) / 2) ** 2 - pos(wp) * pos(wmn)) - gg**2 / 4) and near(9.05**2 - 81, 1.9**2 / 4))
F0, Pm = .38, .19
om9, ga9, bb9 = np.sqrt(8.1 * 10.0), 10.0 - 8.1, F0**2 / (2 * Pm)
m9 = bb9 / ga9
k9 = m9 * om9**2
check("基本9(2) ω0 = 9.0、γ = 1.9、Q ≈ 4.7、b = 0.38、m = 0.20、k ≈ 16", near(om9, 9.0) and near(ga9, 1.9) and shown(om9 / ga9, "4.7") and near(bb9, .38) and near(m9, .20) and shown(k9, "16"))


def power(z):
    """求めた m・k・b の装置を F0 cos ωt で押し続け、仕事率の平均を数値で求める"""
    r_ = run(lambda T, U: [U[1], (F0 * np.cos(z * T) - bb9 * U[1] - k9 * U[0]) / m9], [0.0, 0.0], 30)
    T1 = 2 * np.pi / z
    tt = np.linspace(30 - T1, 30, 20001)
    return np.trapezoid(F0 * np.cos(z * tt) * r_.sol(tt)[1], tt) / T1


check("基本9 数値：求めた装置の仕事率の平均は 8.1・10.0 rad/s で 0.095 W、9.0 rad/s で 0.19 W", near(power(8.1), .095, 1e-4) and near(power(10.0), .095, 1e-4) and near(power(9.0), .19, 1e-4))
r9 = run(lambda T, U: [U[1], -(bb9 * U[1] + k9 * U[0]) / m9], [1.0, 0.0], 12, events=evv)
pk9 = [z for z in r9.t_events[0] if z > 1e-6 and r9.sol(z)[0] > 0]
rate = -np.log(r9.sol(pk9[2])[0] / r9.sol(pk9[0])[0]) / (pk9[2] - pk9[0])
check("基本9(3) 数値：押すのをやめると、振れ幅は約 1.1 s（= 2/γ）で 1/e", near(1 / rate, 2 / 1.9, 1e-5) and shown(1 / rate, "1.1"))
check("基本9(3) 1往復 2π/9.0 ≈ 0.70 s、1.1 s で1往復半ほど", shown(2 * sp.pi / 9, "0.70") and 1.4 < 2 / 1.9 / (2 * np.pi / 9) < 1.6)
check("基本9 確かめ：(81 − 65.61)/(1.9×8.1) = 1、(81 − 100)/(1.9×10.0) = −1", near((81 - 65.61) / (1.9 * 8.1), 1) and near((81 - 100) / 19.0, -1) and near(8.1**2, 65.61))
check("基本9 誤り1：真ん中 9.05 は 0.6% 大きく、k = 16.4。ω0 = 9.05 で 8.1・10.0 を入れると 1.06・−0.95（1・−1 にならない）", shown((9.05 / 9 - 1) * 100, "0.6") and shown(.20 * 9.05**2, "16.4") and shown((9.05**2 - 8.1**2) / (1.9 * 8.1), "1.06") and shown((9.05**2 - 100) / 19.0, "-0.95"))
check("基本9 誤り2：1/γ ≈ 0.53 s の振れ幅は e^(−1/2) ≈ 0.61 倍、2乗で 1/e ≈ 0.37", shown(1 / 1.9, "0.53") and shown(sp.exp(R(-1, 2)), "0.61") and shown(sp.exp(-1), "0.37"))

# ── 基本10　2つの反発する物体のあいだで揺れる玉 ─────────────────
al, d = sp.symbols("alpha d", positive=True)
xi = sp.symbols("xi", real=True)
U10 = al / x + al / (d - x)
check("基本10(1) U' = −α/x² + α/(d−x)²、U'' = 2α/x³ + 2α/(d−x)³", zero(sp.diff(U10, x) + al / x**2 - al / (d - x) ** 2) and zero(sp.diff(U10, x, 2) - 2 * al / x**3 - 2 * al / (d - x) ** 3))
check("基本10(1) 平衡点は d/2 だけ、U''(d/2) = 32α/d³", sp.solve(sp.Eq(x**2, (d - x) ** 2), x) == [d / 2] and zero(sp.diff(U10, x, 2).subs(x, d / 2) - 32 * al / d**3))
check("基本10(2) U = (4α/d)/(1 − 4ξ²/d²)", zero(U10.subs(x, d / 2 + xi) - (4 * al / d) / (1 - 4 * xi**2 / d**2)))
se = sp.series(U10.subs(x, d / 2 + xi), xi, 0, 6).removeO()
check("基本10(2) 2次の項 16αξ²/d³、4次の項は (4α/d)·16ξ⁴/d⁴、比 4ξ²/d²", zero(se.coeff(xi, 2) - 16 * al / d**3) and zero(se.coeff(xi, 4) - 64 * al / d**5) and zero(se.coeff(xi, 4) / se.coeff(xi, 2) - 4 / d**2))
check("基本10(2) 比が 1% になるのは |ξ| = 0.05d（ξ² = 0.0025d²）", near(4 * .05**2, .01) and near(.05**2, .0025))


def period(amp):
    r_ = run(lambda T, U: [U[1], 1 / U[0] ** 2 - 1 / (1 - U[0]) ** 2], [.5 + amp, 0.0], 3, events=evv)
    return 2 * [z for z in r_.t_events[0] if z > 1e-6][0]


T10 = 2 * np.pi / np.sqrt(32)
check("基本10 数値：小さな振れ（0.001d）の周期は 2π/ω", near(period(.001), T10, 1e-5))
check("基本10 確かめ：振れ幅 0.05d で約 0.8% 短い、0.2d で約 12% 短い", shown((1 - period(.05) / T10) * 100, "0.8") and shown((1 - period(.2) / T10) * 100, "12"))
r10 = run(lambda T, U: [U[1], -1 / U[0] ** 2 + 1 / (1 - U[0]) ** 2], [.5 + 1e-6, 0.0], 1.2)
check("基本10(3) 数値：引き寄せる力ではずれが (ξ0)cosh κt（κ = √32）で増える", near((r10.sol(1.0)[0] - .5) / 1e-6, np.cosh(np.sqrt(32)), 1e-4))
check("基本10 誤り1：−α/x² − α/(d−x)² はいつも負で、0にならない", all(-1 / z**2 - 1 / (1 - z) ** 2 < 0 for z in np.linspace(.01, .99, 99)))
check("基本10 誤り2：ξ = 0.1d なら比は 4%", near(4 * .1**2, .04))
yy = sp.symbols("y_", real=True)
Uy = 2 * al / sp.sqrt(d**2 / 4 + yy**2)
check("基本10 もう一歩：横へずれると U は下がる（y = 0 で U'' < 0）", sp.simplify(sp.diff(Uy, yy, 2).subs(yy, 0)).is_negative)

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
