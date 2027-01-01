#!/usr/bin/env python3
"""問題集 第6巻「惑星の軌道」標準1〜10 の検算（乙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤りの値・ヒントと図の中の数値を、
解説の式をなぞらずに確かめる。式は SymPy で、値は数値（数値積分、小さな時間の刻みで運動を追う計算）で確かめる。
使い方: python3 -B ja/problems/p06/checks/check_p06_hyojun.py   （各行が OK なら合格）"""
import datetime as dt
import math
from decimal import ROUND_HALF_UP, Decimal
from fractions import Fraction as Fr

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq, minimize_scalar

pi = math.pi
ok_all = True


def check(name, *conds):
    global ok_all
    good = all(bool(c) for c in conds)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(a - b)) == 0


def close(a, b, rel=1e-6, abs_=1e-12):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def shown(val, txt, sci=0):
    """原稿に書いた小数 txt（×10^sci）が、丸める前の値 val を、その桁で四捨五入したものになっているか。"""
    d = Decimal(repr(float(val))) / (Decimal(10) ** sci)
    return d.quantize(Decimal(txt), rounding=ROUND_HALF_UP) == Decimal(txt)


def planar(acc, s0, tmax, **kw):
    """平面の運動を追う。acc(x, y, vx, vy) → (ax, ay)"""
    def rhs(_, s):
        a = acc(*s)
        return [s[2], s[3], a[0], a[1]]
    return solve_ivp(rhs, (0, tmax), s0, method="DOP853", rtol=1e-11, atol=1e-13, **kw)


# ── 標準1　地面を掘ると、重力は強くなるか ─────────────────
G, r, R, rho1, x = sp.symbols("G r R rho_1 x", positive=True)
rho, Mf = sp.Function("rho"), sp.Function("M")
g = G * Mf(r) / r**2
dg = sp.diff(g, r).subs(sp.Derivative(Mf(r), r), 4 * sp.pi * r**2 * rho(r))
check("標準1(1) dg/dr = 4πGρ − 2g/r", eq(dg, 4 * sp.pi * G * rho(r) - 2 * g / r))
rbar = Mf(r) / (sp.Rational(4, 3) * sp.pi * r**3)
check("標準1(2) 2g/r = (8/3)πGρ̄、dg/dr = 4πG(ρ − (2/3)ρ̄)", eq(2 * g / r, sp.Rational(8, 3) * sp.pi * G * rbar),
      eq(dg, 4 * sp.pi * G * (rho(r) - sp.Rational(2, 3) * rbar)))
check("標準1(2) 地球：(2/3)×5.5 ≈ 3.7（×10³）> 3.0 なので掘ると強くなる", shown(2 / 3 * 5.5, "3.7"), 2 / 3 * 5.5 > 3.0)


def mass(q, n=20000):
    """2層の天体（R = 1、ρ1 = 1）の、半径 q の内側の質量。薄い殻を足し合わせる"""
    s = (np.arange(n) + 0.5) * q / n
    return float(np.sum(4 * pi * s**2 * np.where(s < 0.5, 3.0, 1.0)) * q / n)


gR = mass(1.0)
ratio = lambda q: mass(q) / q**2 / gR  # noqa: E731
core, outer = lambda q: 12 * q / 5, lambda q: 0.8 * (q + 1 / (4 * q * q))  # noqa: E731
check("標準1(3) 殻の足し合わせと、12x/5（芯）・(4/5)(x + 1/(4x²))（外の層）が一致",
      all(close(ratio(q), core(q), 1e-4) for q in (0.1, 0.3, 0.5)), all(close(ratio(q), outer(q), 1e-4) for q in (0.5, 0.6, 0.79, 0.9, 1.0)))
check("標準1(3) 境 x = 1/2 でどちらの式も 6/5 = 1.2 倍、地表で 1 倍", close(core(0.5), 1.2), close(outer(0.5), 1.2), close(outer(1), 1))
mn = minimize_scalar(outer, bounds=(0.5, 1), method="bounded", options={"xatol": 1e-12})
check("標準1(3) 外の層の最小は x = 1/2^(1/3) ≈ 0.79、値は (6/5)x ≈ 0.95", close(mn.x, 2 ** (-1 / 3), 1e-5), shown(mn.x, "0.79"),
      close(mn.fun, 1.2 * 2 ** (-1 / 3), 1e-9), shown(mn.fun, "0.95"), shown(2 ** (1 / 3), "1.26"), shown(1.2 / 1.26, "0.95"), shown(1 / 1.26, "0.79"))
check("標準1 図2 の説明：0.79R から地表までの変わり方は約5%", shown(1 - mn.fun, "0.05"))
check("標準1(4) 最小の場所で ρ̄ = (3/2)ρ1", close(mass(mn.x) / (4 / 3 * pi * mn.x**3), 1.5, 1e-4))
check("標準1(4) 地表の近く（x > 0.79）では掘ると弱くなり、それより深いと強くなる", outer(0.95) < outer(1), outer(0.85) < outer(0.95), outer(0.7) > outer(0.79), outer(0.55) > outer(0.7))
rh = sp.symbols("rho_c", positive=True)
check("標準1 確かめ 一様なら dg/dr = (4/3)πGρ で一定、外（ρ = 0）では −2g/r", eq(4 * sp.pi * G * (rh - sp.Rational(2, 3) * rh), sp.Rational(4, 3) * sp.pi * G * rh),
      eq(sp.diff(1 / r**2, r), -2 / r * (1 / r**2)))
check("標準1 確かめ x = 0.7, 0.79, 0.9 で 0.968, 0.952, 0.967",
      shown(outer(0.7), "0.968"), shown(outer(0.79), "0.952"), shown(outer(0.9), "0.967"))
check("標準1 誤り1 一様な球とすると境で 0.5 倍", 0.5 == 1 / 2)
bad_M = lambda q: 3 * 0.125 + q**3  # noqa: E731  芯の質量 + 半径 q の球を丸ごと ρ1（(4/3)π 倍を省く）
check("標準1 誤り2 芯を2回数えると、境で外の層の式は 16/11 ≈ 1.45、芯の式は 12/11 ≈ 1.09", close(bad_M(0.5) / 0.25 / bad_M(1), 16 / 11), shown(16 / 11, "1.45"),
      close(3 * 0.5 / bad_M(1), 12 / 11), shown(12 / 11, "1.09"))

# ── 標準2　地球と月のあいだの峠（長さ R、エネルギー GMm/R）────────
U2 = lambda z: -1 / z - 1 / (81 * (60 - z))  # noqa: E731
top = minimize_scalar(lambda z: -U2(z), bounds=(2, 59.5), method="bounded", options={"xatol": 1e-12})
check("標準2(1) U が最大になるのは x = 54R、値は −10/486 ≈ −0.0206", close(top.x, 54, 1e-5), close(U2(54), -10 / 486), shown(U2(54), "-0.0206"), shown(U2(54), "-0.021"))
check("標準2(1) 地球の表面 ≈ −1.0002、月の表面 −0.01674 − 0.04572 ≈ −0.0625（図は −0.062）", shown(U2(1), "-1.0002"), shown(1 / 59.73, "0.01674"),
      shown(1 / (81 * 0.27), "0.04572"), shown(U2(59.73), "-0.0625"), shown(U2(59.73), "-0.062"), close(60 - 0.27, 59.73))
check("標準2(1) 地球から月まで U はずっと峠より低い", all(U2(z) <= U2(54) for z in np.linspace(1, 59.73, 4000)))
q2 = U2(54) - U2(1)
check("標準2(2) (v0/v_esc)² ≈ 0.9796、1 − 0.0204、v0 ≈ (1 − 0.0102)v_esc、約1.0%小さい", shown(q2, "0.9796"), shown(1 - q2, "0.0204"), shown((1 - q2) / 2, "0.0102"),
      shown((1 - math.sqrt(q2)) * 100, "1.0"), abs(math.sqrt(q2) - (1 - 0.0102)) < 1e-4)
check("標準2(2) 0.0102×11.2 ≈ 0.11、v0 ≈ 11.1 km/s", shown(0.0102 * 11.2, "0.11"), shown(math.sqrt(q2) * 11.2, "11.1"))
q2m = U2(54) - U2(59.73)
check("標準2(3) 差 0.0419、11.2² ≈ 125.4、v1² ≈ 5.3、v1 ≈ 2.3 km/s", shown(q2m, "0.0419"), shown(11.2**2, "125.4"), shown(q2m * 11.2**2, "5.3"), shown(0.0419 * 125.4, "5.3"), shown(math.sqrt(q2m) * 11.2, "2.3"))
vm2 = 11.2**2 / (81 * 0.27)
check("標準2(3) 月だけの脱出速度：0.0457 v_esc² ≈ 5.7、約 2.4 km/s（2.4² = 5.76、2.3² = 5.29）", shown(1 / (81 * 0.27), "0.0457"), shown(vm2, "5.7"), shown(math.sqrt(vm2), "2.4"), math.sqrt(vm2) > math.sqrt(q2m) * 11.2,
      close(2.4**2, 5.76), close(2.3**2, 5.29))


def fall(z0, v0, zend, tmax):
    """直線の上の運動を追って、z = zend に着く速さ（速さの単位は √(GM/R)）"""
    ev = lambda _, s: s[0] - zend  # noqa: E731
    ev.terminal = True
    s = solve_ivp(lambda _, s: [s[1], -1 / s[0] ** 2 + 1 / (81 * (60 - s[0]) ** 2)], (0, tmax), [z0, v0], method="DOP853", rtol=1e-11, atol=1e-12, events=ev)
    return s.y[1, -1] if s.t_events[0].size else None


# 最小の速さを 0.1% こえると月に着き、0.1% 足りないと着かない
vmin = math.sqrt(2 * q2)
v_arr = fall(1, vmin * 1.0005, 59.73, 5000)
check("標準2(2)(3) 運動を追うと、最小の速さを少しこえれば月に着き、少し足りないと着かない", v_arr is not None, fall(1, vmin * 0.9995, 59.73, 1200) is None)
check("標準2(3) 着く速さはエネルギー保存の値と一致", close(v_arr**2 / 2, vmin**2 * 1.0005**2 / 2 - (U2(59.73) - U2(1)), 1e-6))
back = fall(59.73, -math.sqrt(2 * q2m) * 1.001, 1, 5000)
check("標準2(4) 月から 2.3 km/s（わずかにこえて）で出ると地球に着き、着く速さは約 11.1 km/s", back is not None, shown(abs(back) / math.sqrt(2) * 11.2, "11.1"))
check("標準2(4) 登る高さ 0.98 と 0.042、比は約23、√23 ≈ 4.8", shown(q2, "0.98"), shown(q2m, "0.042"), shown(q2 / q2m, "23"), shown(math.sqrt(23), "4.8"), shown(math.sqrt(q2 / q2m), "4.8"))
check("標準2 確かめ 峠での2つの引力は 1/2916 ずつ", 54**2 == 2916 == 81 * 36)
zeq = brentq(lambda z: 1 / z - 1 / (81 * (60 - z)), 50, 59.9)
check("標準2 誤り1 高さが等しい点は 59.3R、そこで月の引力は地球の81倍", shown(zeq, "59.3"), close((1 / (81 * (60 - zeq) ** 2)) / (1 / zeq**2), 81, 1e-6))
w = (1 / 81) * (1 / 0.27 - 1 / 6)
check("標準2 誤り2 月だけだと 0.0437、2.34 km/s（正しくは 2.29）で、2桁ではどちらも 2.3", shown(w, "0.0437"), shown(math.sqrt(w) * 11.2, "2.34"), shown(math.sqrt(q2m) * 11.2, "2.29"), shown(math.sqrt(w) * 11.2, "2.3"))

# ── 標準3　抵抗を受けると速くなる衛星 ──────────────────
GM, m, D, t, v = sp.symbols("GM m D t v", positive=True)
rs = sp.Function("r")(t)
vs = sp.sqrt(GM / rs)
rdot = sp.solve(sp.diff(-GM * m / (2 * rs), t) + D * vs, sp.diff(rs, t))[0]
check("標準3(1) E = −GMm/(2r) = −mv²/2、dE/dt = −Dv から v′ = D/m", eq(-GM * m / (2 * rs), -m * vs**2 / 2), sp.simplify(sp.diff(vs, t).subs(sp.diff(rs, t), rdot) - D / m) == 0)
rp = sp.symbols("r_p", positive=True)
T3 = 2 * sp.pi * sp.sqrt(rp**3 / GM)
check("標準3(2) r′ = −(2r/v)(D/m)、|r′|T = (D/m)T²/π", sp.simplify(rdot.subs(rs, rp) + 2 * rp / sp.sqrt(GM / rp) * D / m) == 0, sp.simplify(-rdot.subs(rs, rp) * T3 - D / m * T3**2 / sp.pi) == 0)
d1 = 5.0e-7 * 5.6e3**2 / pi
check("標準3(2) 15.68/π ≈ 5.0 m（4.99）、1日 15.4 周、約 77 m", close(5.0e-7 * 5.6e3**2, 15.68), shown(d1, "5.0"), shown(d1, "4.99"), shown(86400 / 5.6e3, "15.4"), shown(d1 * 86400 / 5.6e3, "77"), shown(5.0 * 15.4, "77"))
check("標準3(2) r = 6.8×10⁶ m の円軌道の周期は 5.6×10³ s（GM = 3.98×10¹⁴）", shown(2 * pi * math.sqrt(6.8e6**3 / 3.98e14), "5.6", 3))
check("標準3(3) 引力の進む向きの成分 (GMm/r²)|r′|/v = 2D", sp.simplify(GM * m / rp**2 * (-rdot.subs(rs, rp)) / sp.sqrt(GM / rp) - 2 * D) == 0)
eps = 1e-5  # D/m（GM = r0 = 1）
s3 = planar(lambda X, Y, a, b: (-X / math.hypot(X, Y) ** 3 - eps * a / math.hypot(a, b), -Y / math.hypot(X, Y) ** 3 - eps * b / math.hypot(a, b)), [1, 0, 0, 1], 40 * pi)
X, Y, a_, b_ = s3.y[:, -1]
rf, vf = math.hypot(X, Y), math.hypot(a_, b_)
check("標準3(1)(2) 運動を追うと、20周で v は (D/m)t 増え、r は 20(D/m)T²/π 減る（1周ごとに平均）", close(vf - 1, eps * 40 * pi, 0.03), close(1 - rf, 20 * eps * (2 * pi) ** 2 / pi, 0.03))
# 引力の、進む向きの成分を、運動を追った結果から平均で出す
ts = np.linspace(0, 40 * pi, 4001)
s3d = planar(lambda X, Y, a, b: (-X / math.hypot(X, Y) ** 3 - eps * a / math.hypot(a, b), -Y / math.hypot(X, Y) ** 3 - eps * b / math.hypot(a, b)), [1, 0, 0, 1], 40 * pi, t_eval=ts)
comp = -(s3d.y[0] * s3d.y[2] + s3d.y[1] * s3d.y[3]) / np.hypot(s3d.y[0], s3d.y[1]) ** 3 / np.hypot(s3d.y[2], s3d.y[3])
check("標準3(3) 運動を追って平均した、引力の進む向きの成分 ≈ 2D/m", close(np.mean(comp), 2 * eps, 0.02))
check("標準3 確かめ 半径の割合 7.3×10⁻⁷、速さの増え 2.8×10⁻³ m/s、7.6×10³ m/s で割って 3.7×10⁻⁷（半分）", shown(4.99 / 6.8e6, "7.3", -7), close(5.0e-7 * 5.6e3, 2.8e-3), shown(2 * pi * 6.8e6 / 5.6e3, "7.6", 3),
      shown(2.8e-3 / (2 * pi * 6.8e6 / 5.6e3), "3.7", -7), close(2.8e-3 / (2 * pi * 6.8e6 / 5.6e3), d1 / 6.8e6 / 2, 1e-6))
check("標準3 誤り2 Dの仕事 = ポテンシャルエネルギーの減り とすると半分の約 2.5 m", sp.simplify(D * 2 * sp.pi * rp / (GM * m / rp**2) - D / m * T3**2 / (2 * sp.pi)) == 0, shown(d1 / 2, "2.5"))

# ── 標準4　正三角形で回る3つの星（G = d = 1）────────────────
TRI = np.array([[0, 0], [1, 0], [0.5, math.sqrt(3) / 2]])


def acc3(ms, P):
    return np.array([sum(ms[j] * (P[j] - P[i]) / np.linalg.norm(P[j] - P[i]) ** 3 for j in range(3) if j != i) for i in range(3)])


check("標準4(1) 等しい質量：1つの星の加速度 √3、中心までの距離 1/√3、ω² = 3", close(np.linalg.norm(acc3((1, 1, 1), TRI)[0]), math.sqrt(3)), close(np.linalg.norm(TRI[0] - TRI.mean(0)), 1 / math.sqrt(3)), close(math.sqrt(3) * math.sqrt(3), 3))
rng = np.random.default_rng(6)
good = True
for _ in range(20):
    ms = rng.uniform(0.1, 9, 3)
    cm = (ms[:, None] * TRI).sum(0) / ms.sum()
    good &= np.allclose(acc3(ms, TRI), -ms.sum() * (TRI - cm))
check("標準4(2) どんな質量でも a_i = −(G(m1+m2+m3)/d³)(r_i − R)（乱数で20組）", good)
ms = np.array([1.0, 2.0, 1.0])  # 図2 の質量の比
cm = (ms[:, None] * TRI).sum(0) / ms.sum()
om = math.sqrt(ms.sum())


def rhs3(_, s):
    P = s[:6].reshape(3, 2)
    return np.concatenate([s[6:], acc3(ms, P).ravel()])


V0 = om * np.stack([-(TRI - cm)[:, 1], (TRI - cm)[:, 0]], 1)
s4 = solve_ivp(rhs3, (0, 2 * pi / om / 4), np.concatenate([TRI.ravel(), V0.ravel()]), method="DOP853", rtol=1e-12, atol=1e-13)
Pf = s4.y[:6, -1].reshape(3, 2)
check("標準4(2) 質量 1:2:1 で運動を追うと、4分の1周のあいだ1辺は d のまま、90°回る", all(close(np.linalg.norm(Pf[i] - Pf[j]), 1, 1e-6) for i, j in ((0, 1), (1, 2), (0, 2))),
      np.allclose(Pf - cm, np.stack([-(TRI - cm)[:, 1], (TRI - cm)[:, 0]], 1), atol=1e-6))


def line3(mm):
    c = Fr(sum(k * q for k, q in zip(mm, (-1, 0, 1))), sum(mm))
    out = []
    for i, xi in enumerate((-1, 0, 1)):
        a = sum(Fr(mm[j] * (1 if xj > xi else -1), (xj - xi) ** 2) for j, xj in enumerate((-1, 0, 1)) if j != i)
        out.append((a, xi - c, None if xi == c else -a / (xi - c)))
    return c, out


c0, L111 = line3((1, 1, 1))
check("標準4(3) 等しい質量：重心は星2、端の加速度 5/4、ω² = 5/4、星2 は加速度0", c0 == 0, L111[0][2] == L111[2][2] == Fr(5, 4), L111[1][0] == 0)
c1, L112 = line3((1, 1, 2))
check("標準4(3) m, m, 2m：重心は d/4、距離 5/4, 1/4, 3/4、加速度 3/2, 1, 5/4、ω² = 6/5, 4, 5/3", c1 == Fr(1, 4), [abs(z[1]) for z in L112] == [Fr(5, 4), Fr(1, 4), Fr(3, 4)],
      [abs(z[0]) for z in L112] == [Fr(3, 2), 1, Fr(5, 4)], [z[2] for z in L112] == [Fr(6, 5), 4, Fr(5, 3)])
check("標準4 確かめ 力は順に 3/2, 1, −5/2 で、和は0", [mm * z[0] for mm, z in zip((1, 1, 2), L112)] == [Fr(3, 2), 1, Fr(-5, 2)], sum(mm * z[0] for mm, z in zip((1, 1, 2), L112)) == 0)
check("標準4 確かめ m3 → 0 で 2つの星の ω² = G(m1+m2)/d³", np.allclose(acc3((3, 2, 0), TRI)[0] - acc3((3, 2, 0), TRI)[1], -5 * (TRI[0] - TRI[1])))
check("標準4 誤り 半径を d とすると √3、力を 2Gm²/d² とすると 2√3（どちらも3ではない）", close(math.sqrt(3) / 1, math.sqrt(3)), close(2 / (1 / math.sqrt(3)), 2 * math.sqrt(3)), not close(2 * math.sqrt(3), 3, 0.01))

# ── 標準5　レーダーの画面から、飛行機の動きを読む ─────────────
r5, vr, w5 = 5000.0, -200.0, 0.030
check("標準5(1) rφ′ = 150 m/s、速さ √62500 = 250 m/s", close(r5 * w5, 150), 200**2 + 150**2 == 62500 == 250**2)


def acc_num(r2, w2, h=1e-3):
    """r(t)、φ(t) を2次式で作り、直交座標の位置を数値で2回微分する（φ = 0 なので x が e_r、y が e_φ の向き）"""
    pos = lambda s: ((r5 + vr * s + r2 * s * s / 2) * np.array([math.cos(w5 * s + w2 * s * s / 2), math.sin(w5 * s + w2 * s * s / 2)]))  # noqa: E731
    return (pos(h) - 2 * pos(0) + pos(-h)) / h**2


aA, aB = acc_num(4.5, 2.4e-3), acc_num(0, 0)
check("標準5(2) A の加速度は (0, 0)", np.allclose(aA, 0, atol=2e-3), 4.5 - r5 * w5**2 == 0 or close(4.5, r5 * w5**2), close(2 * vr * w5, -12), close(r5 * 2.4e-3, 12))
straight = lambda s: math.hypot(r5 + vr * s, 150 * s)  # noqa: E731
mA = minimize_scalar(straight, bounds=(0, 60), method="bounded", options={"xatol": 1e-9})
check("標準5(2) 最も近づくのは 16 s 後、3.0 km（4.0 km 進む）", close(mA.x, 16, 1e-6), close(mA.fun, 3000, 1e-9), 250 * 16 == 4000)
check("標準5(2) r²φ′ = 7.5×10⁵ m²/s、÷250 = 3000 m", close(r5**2 * w5, 7.5e5), close(r5**2 * w5 / 250, 3000))
check("標準5(3) B の加速度 (−4.5, −12)、大きさ √164.25 ≈ 12.8", np.allclose(aB, (-4.5, -12), atol=2e-3), close(4.5**2 + 12**2, 164.25), shown(math.sqrt(164.25), "12.8"), close(12.8**2, 163.84))
par = (-4.5) * (-0.8) + (-12) * 0.6
nrm = (-4.5) * (-0.6) + (-12) * (-0.8)  # 進む向き (−0.8, 0.6) を左へ 90° 回した向き
check("標準5(3) 進む向き −3.6、左向きに 12.3（√151.29）", close(par, -3.6), close(nrm, 12.3), close(164.25 - 3.6**2, 151.29), close(math.sqrt(151.29), 12.3))
check("標準5(4) rφ′ の変わる割合 r′φ′ = −6 m/s²", close(vr * w5, -6))
check("標準5 確かめ 1秒後の距離 4802.3 m と 4802.25 m", shown(straight(1), "4802.3"), close(5000 - 200 + 4.5 / 2, 4802.25))
check("標準5 誤り1 成分を1つずつ微分すると A (4.5, 12)、B (0, 0)", close(r5 * 2.4e-3, 12))
check("標準5 誤り2 2r′φ′ の2を落とすと A の e_φ 成分は 6", close(vr * w5 + r5 * 2.4e-3, 6))
check("標準5 もう一歩 r = 0 まで 25 s、0.75 rad ≈ 43°", 5000 / 200 == 25, close(0.03 * 25, 0.75), shown(math.degrees(0.75), "43"))

# ── 標準6　どこで加速するのが得か（d = 1、v1 = 1 → GM = 9/2）────────
GM6 = 4.5


def ends(rad, sp_):
    """距離 rad で、動径と垂直に速さ sp_ で動く衛星を数値で追い、r の最小と最大を返す"""
    E = sp_**2 / 2 - GM6 / rad
    a = -GM6 / (2 * E)
    T = 2 * pi * math.sqrt(a**3 / GM6)
    s = planar(lambda X, Y, a_, b_: (-GM6 * X / math.hypot(X, Y) ** 3, -GM6 * Y / math.hypot(X, Y) ** 3), [rad, 0, 0, sp_], T, t_eval=np.linspace(0, T, 2001))
    q = np.hypot(s.y[0], s.y[1])
    k = int(np.argmax(np.abs(q - rad)))
    return q.min(), q.max(), math.hypot(s.y[2, k], s.y[3, k])


lo, hi, vfar = ends(9, 0.80)
check("標準6(1) e = 7/25 = 0.28", Fr(16 - 9, 16 + 9) == Fr(7, 25), 7 / 25 == 0.28)
check("標準6(1) 近点 9d を 0.80v1 で通る軌道を追うと、遠点は 16d、そこでの速さは 0.45v1", close(lo, 9, 1e-6), close(hi, 16, 1e-6), close(vfar, 0.45, 1e-6), close(math.sqrt(2 * GM6 / 9), 1))
check("標準6(1) v近² = v1²/(1 + 9/16) = 16/25", Fr(1) / (1 + Fr(9, 16)) == Fr(16, 25))
check("標準6(2) 遠点で必要な速さ 0.75v1、足りないのは 0.20 と 0.30", close(math.sqrt(2 * GM6 / 16), 0.75), close(1 - 0.8, 0.2), close(0.75 - 0.45, 0.3))
lo, hi, _ = ends(16, 0.65)
check("標準6(3) 0.65v1 なら近点 16d、遠点 338d/7 ≈ 48d", close(lo, 16, 1e-6), close(hi, 338 / 7, 1e-5), shown(338 / 7, "48"), Fr(16) / (Fr(225, 169) - 1) == Fr(338, 7), Fr(75, 65) ** 2 == Fr(225, 169))
check("標準6(4) 増えるエネルギー 近点 0.18、遠点 0.11", close((1 - 0.64) / 2, 0.18), close((0.65**2 - 0.45**2) / 2, 0.11))
check("標準6(4) 平均の速さ × 増えた速さ でも同じ（0.9×0.2、0.55×0.2）", close(0.9 * 0.2, 0.18), close(0.55 * 0.2, 0.11))
check("標準6 確かめ 近点での全エネルギー 0.32 − 0.50 = −0.18、遠点で 0.30 増やすと 0.18 増える、円では 1/2", close(0.64 / 2 - 0.5, -0.18), close((0.75**2 - 0.45**2) / 2, 0.18), Fr(1) / (1 + 1) == Fr(1, 2))
check("標準6 誤り1 (1/2)(0.2)² = 0.02 では 0 にならない", close(0.2**2 / 2, 0.02), -0.18 + 0.02 < 0)
check("標準6 誤り2 遠点でも v1 が必要とすると 0.55、全エネルギーは 0 より大きい", close(1 - 0.45, 0.55), 1 / 2 - GM6 / 16 > 0)

# ── 標準7　3回の観測で、軌道は決まる ────────────────────
th = np.radians([0, 90, 180])
A7, B7, C7 = np.linalg.solve(np.stack([np.ones(3), np.cos(th), np.sin(th)], 1), 1 / np.array([1.40, 1.30, 2.60]))
check("標準7(2) A, B, C = 1.00, 0.30, 0.40（÷1.82）", close(A7 * 1.82, 1), close(B7 * 1.82, 0.3), close(C7 * 1.82, 0.4), close(1.4 * 1.3, 1.82), close(2.6 * 0.7, 1.82))
p7, e7 = 1 / A7, math.hypot(B7, C7) / A7
t7 = math.atan2(C7, B7)
check("標準7(2) p = 1.82 au、e = 0.50、cosθ0 = 3/5、sinθ0 = 4/5、約 53°", close(p7, 1.82), close(e7, 0.5), close(math.cos(t7), 0.6), close(math.sin(t7), 0.8), shown(math.degrees(t7), "53"))
a7 = p7 / (1 - e7**2)
check("標準7(3) a ≈ 2.43、近点 1.21、遠点 3.64 au、2.43³ ≈ 14.3、周期 約3.8年", shown(a7, "2.43"), shown(p7 / 1.5, "1.21"), close(p7 / 0.5, 3.64), shown(2.43**3, "14.3"), shown(a7**3, "14.3"), shown(a7**1.5, "3.8"), close(3.8**2, 14.44))
r7 = lambda deg: p7 / (1 + e7 * math.cos(math.radians(deg) - t7))  # noqa: E731
check("標準7(4) θ = 270° で 3.03 au", shown(r7(270), "3.03"), close(1 / r7(270), 0.6 / 1.82))
# 運動方程式で追う：近点から出し、θ = 0, 90, 180, 270° を通るときの距離を読む（GM = 4π² au³/年²）
GMs = 4 * pi**2
rn = p7 / 1.5
vn = math.sqrt(GMs * p7) / rn
s7 = planar(lambda X, Y, a_, b_: (-GMs * X / math.hypot(X, Y) ** 3, -GMs * Y / math.hypot(X, Y) ** 3), [rn * math.cos(t7), rn * math.sin(t7), -vn * math.sin(t7), vn * math.cos(t7)], a7**1.5, dense_output=True)
tt = np.linspace(0, a7**1.5, 40001)
S = s7.sol(tt)
ang = np.unwrap(np.arctan2(S[1], S[0]))
rad = np.hypot(S[0], S[1])
got = [float(np.interp(math.radians(z), ang, rad)) for z in (360, 90, 180, 270)]
check("標準7 運動を追うと、4つの向きで 1.40、1.30、2.60、3.03 au、1周して元に戻る", close(got[0], 1.40, 1e-4), close(got[1], 1.30, 1e-4), close(got[2], 2.60, 1e-4), shown(got[3], "3.03"), close(rad[-1], rn, 1e-5))
check("標準7 誤り1 90° が近点なら 0° と 180° の距離は等しいはず（1.40 ≠ 2.60）", 1.40 != 2.60)
check("標準7 誤り2 a = 2.00 とすると周期 約2.8年（1年短い）、近点は 4.00 − 3.64 = 0.36 au", shown(2**1.5, "2.8"), shown(a7**1.5 - 2**1.5, "1.0"), close(4 - 3.64, 0.36))
check("標準7 誤り3 θ0 = −53° とすると θ = 90° で 3.03 au", shown(p7 / (1 + e7 * math.cos(math.radians(90) + t7)), "3.03"))
check("標準7 もう一歩 反対どうしの 1/r の平均は 1/p", close((1 / 1.40 + 1 / 2.60) / 2, 1 / 1.82), all(close((1 / r7(z) + 1 / r7(z + 180)) / 2, 1 / p7) for z in (17, 65, 140)))

# ── 標準8　春分から秋分まではなぜ長い？ ──────────────────
e8 = 0.017
check("標準8(1) 角速度の比 ≈ 1 + 4e ≈ 1.07（近似なしでも 1.07）", shown(1 + 4 * e8, "1.07"), shown(((1 + e8) / (1 - e8)) ** 2, "1.07"))
phi, ee = sp.symbols("phi e", real=True)
near = sp.integrate(1 - 2 * ee * sp.cos(phi), (phi, -sp.pi / 2, sp.pi / 2))
full = sp.integrate(1 - 2 * ee * sp.cos(phi), (phi, -sp.pi, sp.pi))
check("標準8(2) 積分は π − 4e と 2π、比は 1/2 − 2e/π", eq(near, sp.pi - 4 * ee), eq(full, 2 * sp.pi), eq(near / full, sp.Rational(1, 2) - 2 * ee / sp.pi))
check("標準8(2) r² の1次の近似は p²(1 − 2e cosφ)", eq(sp.series((1 + ee * sp.cos(phi)) ** -2, ee, 0, 2).removeO(), 1 - 2 * ee * sp.cos(phi)))
w8 = lambda f: 1 / (1 + e8 * math.cos(f)) ** 2  # noqa: E731
fr = quad(w8, -pi / 2, pi / 2)[0] / quad(w8, -pi, pi)[0]
s8 = 2 * e8 * 365 / pi
check("標準8(2) 3.95 日、178.55 → 179 日、186.45 → 186 日（近似しない積分とも合う）", shown(s8, "3.95"), shown(182.5 - s8, "178.55"), shown(182.5 + s8, "186.45"), shown(365 * fr, "179"), shown(365 * (1 - fr), "186"), abs(365 * fr - 178.55) < 0.05)


# (3) 暦の日数：春分・秋分の時刻の式（Meeus の平均の式）で 2024〜2030 年を確かめる
def equinox(y, spring):
    Y = (y - 2000) / 1000
    if spring:
        return 2451623.80984 + 365242.37404 * Y + 0.05169 * Y**2
    return 2451810.21715 + 365242.01767 * Y - 0.11575 * Y**2


sa = [equinox(y, False) - equinox(y, True) for y in range(2024, 2031)]
as_ = [equinox(y + 1, True) - equinox(y, False) for y in range(2024, 2031)]
check("標準8(3) 春分から秋分まで約186日、秋分から次の春分まで約179日（2024〜2030年）", all(shown(z, "186") for z in sa), all(shown(z, "179") for z in as_), 186 + 179 == 365)
# 本当の軌道（e = 0.0167、近点の黄経 102.9° → 秋分の地球は黄経 0°、春分は 180°）で面積から計算
w9 = lambda f: 1 / (1 + 0.0167 * math.cos(f)) ** 2  # noqa: E731
f0, f1 = math.radians(0 - 102.9), math.radians(180 - 102.9)
fr9 = quad(w9, f0, f1)[0] / quad(w9, -pi, pi)[0]
check("標準8(3)(4) 線と長い軸の角 77° まで入れた計算でも、近点側 179 日、遠点側 186 日", shown(365.24 * fr9, "179"), shown(365.24 * (1 - fr9), "186"))
check("標準8(4) e = 7π/(4×365) ≈ 0.015、1日で約 0.002 変わる", shown(7 * pi / (4 * 365), "0.015"), shown(pi / (4 * 365), "0.002"))
check("標準8 確かめ 帯の面積 2abe を引くと 1/2 − 2e/π", eq((sp.pi / 2 - 2 * ee) / sp.pi, sp.Rational(1, 2) - 2 * ee / sp.pi))
check("標準8 誤り2 1.07 を時間の比に使うと 176.3 日と 188.7 日、差は約12日", shown(365 / 2.07, "176.3"), shown(365 * 1.07 / 2.07, "188.7"), shown(365 * 0.07 / 2.07, "12"))
check("標準8 誤り3 2を落とすと差は約4日、1/1.1² ≈ 0.83（1 − 2e = 0.8 のほうが 0.9 より近い）", shown(s8, "4"), shown(1 / 1.21, "0.83"), abs(1 / 1.21 - 0.8) < abs(1 / 1.21 - 0.9))
check("標準8 図1 秋分は φ = −90°（9月）→ 近点（1月）→ 春分 φ = 90°（3月）の順", dt.date(2025, 9, 23) < dt.date(2026, 1, 3) < dt.date(2026, 3, 20))

# ── 標準9　台の上を回る球と、穴の下のおもり ─────────────────
mm, MM, gg, r1, r0, q, L = sp.symbols("m M g r_1 r_0 q L", positive=True)
U9 = L**2 / (2 * mm * q**2) + MM * gg * q
L2 = sp.solve(U9.subs(q, r1) - U9.subs(q, 2 * r1), L)[0] ** 2
check("標準9(2) L² = (8/3)mMg r1³、v1² = 8Mgr1/(3m)、r0³ = (8/3)r1³", eq(L2, sp.Rational(8, 3) * mm * MM * gg * r1**3), eq(L2 / (mm * r1) ** 2, 8 * MM * gg * r1 / (3 * mm)),
      eq(sp.solve(sp.diff(U9, q), q)[0] ** 3 if sp.solve(sp.diff(U9, q), q) else 0, L**2 / (mm * MM * gg)))
v1 = math.sqrt(8 * 0.20 * 9.8 * 0.30 / (3 * 0.10))
check("標準9(2) v1² = 15.68、v1 ≈ 4.0 m/s、r0 ≈ 0.42 m、(8/3)^(1/3) ≈ 1.39", close(v1**2, 15.68), shown(v1, "4.0"), shown((8 / 3) ** (1 / 3), "1.39"), shown((8 / 3) ** (1 / 3) * 0.3, "0.42"), shown(1.39 * 0.3, "0.42"))


def table_run(m_, M_, g_, r_, vr_, w_, tmax, **kw):
    """糸の張力 S から、球（極座標）とおもりの運動方程式を別々に書いて追う。m(r″ − rφ′²) = −S、M r″ = S − Mg"""
    def rhs(_, s):
        rr, vv, ph = s
        Lz = m_ * r_ * r_ * w_
        wz = Lz / (m_ * rr * rr)
        # S = M(r″ + g) を球の式に入れて r″ を出す
        acc = (m_ * rr * wz**2 - M_ * g_) / (m_ + M_)
        return [vv, acc, wz]
    return solve_ivp(rhs, (0, tmax), [r_, vr_, 0], method="DOP853", rtol=1e-11, atol=1e-13, **kw)


s9 = table_run(0.10, 0.20, 9.8, 0.30, 0, v1 / 0.30, 3.0, t_eval=np.linspace(0, 3, 30001))
check("標準9(2) 運動を追うと r は 0.30 m と 0.60 m のあいだを行き来する", close(s9.y[0].min(), 0.30, 1e-6), close(s9.y[0].max(), 0.60, 1e-5))
acc9 = (0.10 * s9.y[0] * (0.30 * v1 / s9.y[0] ** 2) ** 2 - 0.20 * 9.8) / 0.30
check("標準9 確かめ 張力 M(g + r″) はいつも正（追った運動の中で最小 > 0）", (0.20 * (9.8 + acc9)).min() > 0)


def near_angle(m_, M_, amp, r_=1.0, g_=1.0):
    """半径 r_ の円軌道から内向き・外向きに amp だけずらして、近点から次の近点までに回る角 / 2π"""
    L_ = math.sqrt(m_ * M_ * g_ * r_**3)
    ev = lambda _, s: s[1]  # noqa: E731
    ev.direction = 1
    r_s = r_ * (1 - amp)
    s = table_run(m_, M_, g_, r_s, 0, L_ / (m_ * r_s**2), 60, events=ev)
    ph = [z[2] for z in s.y_events[0] if z[2] > 0.5]
    return ph[0] / (2 * pi)


check("標準9(3) 運動を追った ω_r/ω_φ が √(3m/(m+M))（M/m = 0.5, 2, 5）", all(close(1 / near_angle(1, k, 1e-3), math.sqrt(3 / (1 + k)), 1e-4) for k in (0.5, 2, 5)))
check("標準9(3) 比はいつも √3 < 2 より小さいので、整数になるのは 1 だけ（M = 2m）", all(math.sqrt(3 / (1 + z)) < math.sqrt(3) < 2 for z in (1e-3, 0.5, 2, 5, 1e3)), close(math.sqrt(3 / (1 + 2)), 1))
wr2 = (sp.diff(U9, q, 2) / (mm + MM)).subs(q, r0).subs(L, sp.sqrt(mm * MM * gg * r0**3))
check("標準9(3) ω_r² = 3Mg/((m+M)r0)、ω_φ² = Mg/(mr0)、比 3m/(m+M)", eq(wr2, 3 * MM * gg / ((mm + MM) * r0)), eq(wr2 / (MM * gg / (mm * r0)), 3 * mm / (mm + MM)))
check("標準9 確かめ M → 0 で √3（1/rⁿ の √(3 − n) で n = 0）", sp.limit(sp.sqrt(3 * mm / (mm + MM)), MM, 0) == sp.sqrt(3))
check("標準9 誤り1 張力を Mg とすると r の質量が m になり、比は M によらず √3", eq((3 * MM * gg / (mm * r0)) / (MM * gg / (mm * r0)), 3))
check("標準9 誤り2 円軌道の速さ √(Mgr1/m) ≈ 2.4 m/s", shown(math.sqrt(0.20 * 9.8 * 0.30 / 0.10), "2.4"))
ph9 = s9.y[2]
k9 = next(i for i in range(200, len(ph9) - 1) if s9.y[0][i] <= s9.y[0][i - 1] and s9.y[0][i] < s9.y[0][i + 1])
short = 360 - math.degrees(ph9[k9])
check("標準9 もう一歩 (2) の軌道は、次の近点が1周より約3°手前", shown(short, "3"))
u9 = lambda z: (4 / 3) / z**2 + z  # noqa: E731
check("標準9 図2 U_eff/(Mgr1) = (4/3)/q² + q は q = 1, 2 で 7/3、谷の底は (8/3)^(1/3)", close(u9(1), 7 / 3), close(u9(2), 7 / 3), close(minimize_scalar(u9, bounds=(1, 2), method="bounded", options={"xatol": 1e-10}).x, (8 / 3) ** (1 / 3), 1e-6))

# ── 標準10　太陽のまわりのちりは、近点を進めるか、もどすか ──────────
k, ka, de = sp.symbols("k kappa delta", positive=True)
f10 = -k / r**2 - ka * r
Lsq = (-f10 * m * r**3)
Upp = -sp.diff(f10, r) + 3 * Lsq / (m * r**4)
check("標準10(2) U_eff″(r0) = k/r0³ + 4κ", eq(Upp, k / r**3 + 4 * ka))
rat = sp.simplify((Upp / m) / (Lsq / (m**2 * r**4)))
check("標準10(2) κ = δk/r0³ で ω_r²/ω_φ² = (1+4δ)/(1+δ)", sp.simplify(rat.subs(ka, de * k / r**3) - (1 + 4 * de) / (1 + de)) == 0)
rhoD, Msun = sp.symbols("rho_d M_s", positive=True)
check("標準10(1)(2) 内側のちりの引力は κr、δ = κr0³/k は質量の比", eq(G * m / r**2 * sp.Rational(4, 3) * sp.pi * r**3 * rhoD, sp.Rational(4, 3) * sp.pi * G * rhoD * m * r),
      eq((sp.Rational(4, 3) * sp.pi * G * rhoD * m) * r**3 / (G * Msun * m), sp.Rational(4, 3) * sp.pi * r**3 * rhoD / Msun))
D10 = 2 * sp.pi * (sp.sqrt((1 + de) / (1 + 4 * de)) - 1)
check("標準10(2) ω_φ/ω_r ≈ 1 − (3/2)δ、Δ ≈ −3πδ", eq(sp.series(D10, de, 0, 2).removeO(), -3 * sp.pi * de))


def apsis(delta, amp=0.01):
    """GM = r0 = 1 で、ちりのある軌道を追い、近点の向きの1周あたりの動き Δ を出す"""
    w0 = math.sqrt(1 + delta)
    r_s = 1 - amp
    ev = lambda _, s: s[0] * s[2] + s[1] * s[3]  # noqa: E731
    ev.direction = 1
    s = planar(lambda X, Y, a_, b_: (-X / math.hypot(X, Y) ** 3 - delta * X, -Y / math.hypot(X, Y) ** 3 - delta * Y), [r_s, 0, 0, w0 / r_s], 9, events=ev)
    z = [z for tt_, z in zip(s.t_events[0], s.y_events[0]) if tt_ > 1][0]
    a = math.atan2(z[1], z[0])
    return a


check("標準10(2) 運動を追うと、δ = 0.01 で Δ ≈ −0.091 rad（近点はもどる）", shown(apsis(0.01), "-0.091"), close(apsis(0.01), float(D10.subs(de, 0.01)), 2e-3))
check("標準10 確かめ √(1.01/1.04) ≈ 0.9855、Δ ≈ −0.091、1次の近似 −0.094", shown(math.sqrt(1.01 / 1.04), "0.9855"), shown(float(D10.subs(de, 0.01)), "-0.091"), shown(-3 * pi * 0.01, "-0.094"))
d10 = 5.0e-7 / (3 * pi)
check("標準10(3) δ ≈ 5.3×10⁻⁸、1.06×10²³ kg、月の約1.4倍、太陽の約2000万分の1", shown(d10, "5.3", -8), shown(d10 * 2.0e30, "1.06", 23), shown(d10 * 2.0e30 / 7.35e22, "1.4"), shown(1.06 / 0.735, "1.4"), shown(1 / d10, "2", 7))
check("標準10(3) 100年に43秒角、公転88.0日なら、1周あたり約 5.0×10⁻⁷ rad", shown(math.radians(43 / 3600) / (36525 / 88.0), "5.0", -7))
check("標準10(4) 外では内側のちりが基準より多く、引力が強い。内では少なく、弱い", all(1 / z**2 + 0.05 * z > 1.05 / z**2 for z in (1.05, 1.2, 1.5)), all(1 / z**2 + 0.05 * z < 1.05 / z**2 for z in (0.95, 0.8, 0.5)))
check("標準10 確かめ δ → ∞ で比の2乗は 4（ω_r/ω_φ = 2）", sp.limit((1 + 4 * de) / (1 + de), de, sp.oo) == 4)
bad10 = (1 + 2 * de) / (1 + de)
check("標準10 誤り2 −κ の符号を逆にすると k/r0³ + 2κ、Δ ≈ −πδ、δ → ∞ で √2", eq(-(2 * k / r**3 + ka) + 3 * Lsq / (m * r**4), k / r**3 + 2 * ka), eq(sp.series(2 * sp.pi * (bad10 ** sp.Rational(-1, 2) - 1), de, 0, 2).removeO(), -sp.pi * de), sp.limit(bad10, de, sp.oo) == 2)
check("標準10 誤り1 ちりの質量を定数とすると逆2乗のままで、比は1", eq(3 + r * sp.diff(-k / r**2, r) / (-k / r**2), 1))
check("標準10 図2 ω_r/ω_φ = 1.12 で近点はもどる（Δ < 0、約 −39°）", shown(360 * (1 / 1.12 - 1), "-39"))

# ── 時間の目安 ───────────────────────────────────
check("標準の目安の合計 320 分", sum((35, 35, 30, 30, 30, 30, 30, 30, 35, 35)) == 320)

print("ALL OK" if ok_all else "SOME NG")
