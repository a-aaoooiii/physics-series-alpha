#!/usr/bin/env python3
"""読み物第14巻「解析力学Ⅲ」の検算。本文の式と数値、図の曲線のもとの式と図に書いた数を、本文とは独立に確かめる。
図の式は readers/r14/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。図4.1 の点は figs.typ から読む。
使い方: python3 -B ja/readers/r14/checks/check_r14.py   （各行が OK なら合格）"""
import math
import pathlib
import re

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp

HERE = pathlib.Path(__file__).resolve().parent.parent
FIGS = (HERE / "figs.typ").read_text()
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b=0):
    return sp.simplify(sp.expand(a - b)) == 0


def near(a, b, tol):
    return abs(float(a) - float(b)) <= tol


def text(name):
    return (HERE / name).read_text()


def pb(f, g, qs, ps):
    """ポアソン括弧（本編第4節の符号）"""
    return sum(sp.diff(f, a) * sp.diff(g, b) - sp.diff(f, b) * sp.diff(g, a) for a, b in zip(qs, ps))


x, q, p, t, v, eps = sp.symbols("x q p t v epsilon", real=True)
E, m = sp.symbols("E m", positive=True)

# ── 見取り図 ─────────────────────────────────────────
tags = sorted({int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", FIGS)})
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])

# ── 第1章 ─────────────────────────────────────────
Lag = sp.Rational(1, 2) * 2 * v**2 - sp.Rational(1, 2) * 8 * q**2
check("第1章　台車（2 kg、8 N/m）：T = v²、U = 4q²、L = v² − 4q²、p = ∂L/∂v = 2v", eq(Lag, v**2 - 4 * q**2) and eq(sp.diff(Lag, v), 2 * v))
f1, f2 = x**2, (x - 3) ** 2
X1, X2 = p / 2, 3 + p / 2
check("第1章　傾き p の点：x² は x = p/2、(x−3)² は x = 3 + p/2", eq(sp.diff(f1, x).subs(x, X1), p) and eq(sp.diff(f2, x).subs(x, X2), p))
check("第1章　値だけを書き直すと、どちらも p²/4", eq(f1.subs(x, X1), p**2 / 4) and eq(f2.subs(x, X2), p**2 / 4))
g1, g2 = sp.expand(p * X1 - f1.subs(x, X1)), sp.expand(p * X2 - f2.subs(x, X2))
check("第1章　ルジャンドル変換は p²/4 と p²/4 + 3p", eq(g1, p**2 / 4) and eq(g2, p**2 / 4 + 3 * p))
check("第1章 g'(p) = p/2、p/2 + 3 でもとの x に戻る", eq(sp.diff(g1, p), X1) and eq(sp.diff(g2, p), X2))
back = [sp.expand(x * s - g.subs(p, s)) for g, s in ((g1, 2 * x), (g2, 2 * (x - 3)))]
check("第1章　もう一度変換すると x²、(x−3)² に戻る", eq(back[0], f1) and eq(back[1], f2))
check("第1章・図1.2 傾き2の接点は (1, 1) と (4, 1)、切片は 1 − 2·1 = −1、1 − 2·4 = −7（−g(2)）",
      X1.subs(p, 2) == 1 and X2.subs(p, 2) == 4 and f1.subs(x, 1) == f2.subs(x, 4) == 1 and -g1.subs(p, 2) == -1 and -g2.subs(p, 2) == -7)
check("図1.1 接線 y = 2a x − a² は点 (a, a²) で x² に接する（切片 −a²）", all(eq((2 * a * x - a * a) - (f1.subs(x, a) + 2 * a * (x - a))) for a in (-1.5, -1, 0, 0.5, 1)))
check("第1章 x³ の傾き3の点は x = 1 と −1", sorted(sp.solve(sp.diff(x**3, x) - 3, x)) == [-1, 1])
H = sp.expand((p * v - Lag).subs(v, p / 2))
check("第1章 p v = p²/2、L = p²/4 − 4q²、H = p²/4 + 4q²", eq((p * v).subs(v, p / 2), p**2 / 2) and eq(Lag.subs(v, p / 2), p**2 / 4 - 4 * q**2) and eq(H, p**2 / 4 + 4 * q**2))
check("第1章 ∂H/∂p = p/2、−∂H/∂q = −8q（1 m のびて −8 N）", eq(sp.diff(H, p), p / 2) and eq(-sp.diff(H, q), -8 * q) and (-8 * q).subs(q, 1) == -8)
r, w, rd, pr = sp.symbols("r omega rdot p_r", positive=True)
Lb = m / 2 * (rd**2 + w**2 * r**2)
Hb = sp.expand((pr * rd - Lb).subs(rd, pr / m))
sol = {r: sp.cosh(w * t), pr: m * w * sp.sinh(w * t)}
check("第1章　回る棒のビーズ：H = p²/(2m) − mω²r²/2 は一定で、運動エネルギーは増える",
      eq(Hb, pr**2 / (2 * m) - m * w**2 * r**2 / 2) and sp.simplify(sp.diff(Hb.subs(sol), t)) == 0
      and float((Lb.subs(rd, pr / m).subs(sol)).subs({m: 1, w: 1, t: 1})) > float((Lb.subs(rd, pr / m).subs(sol)).subs({m: 1, w: 1, t: 0})))

# ── 第2章 ─────────────────────────────────────────
qs, ps = sp.cos(2 * t), -4 * sp.sin(2 * t)
check("第2章 q = cos 2t、p = −4 sin 2t は正準方程式の解で、放した瞬間 (1, 0)", eq(sp.diff(qs, t), ps / 2) and eq(sp.diff(ps, t), -8 * qs) and (qs.subs(t, 0), ps.subs(t, 0)) == (1, 0))
check("第2章 4分の1周期ごとに (1,0)→(0,−4)→(−1,0)→(0,4)", [(qs.subs(t, k * sp.pi / 4), ps.subs(t, k * sp.pi / 4)) for k in range(4)] == [(1, 0), (0, -4), (-1, 0), (0, 4)])
check("第2章　周期 2π/2 = 3.14 s、つり合いの位置での速さ 2 m/s、E = 4 J", near(2 * math.pi / math.sqrt(8 / 2), 3.14, 0.005) and 4 / 2 == 2 and H.subs({q: 1, p: 0}) == 4 == H.subs({q: 0, p: 4}))
check("第2章　矢印：①(0, −8)、②(−2, 0)", (sp.diff(H, p).subs(p, 0), -8 * 1) == (0, -8) and (sp.Rational(-4, 2), -8 * 0) == (-2, 0))
check("第2章 ④→①では、q の変化が H を増やし（4qp > 0）、p の変化が同じだけ減らす", eq(sp.diff(H, q) * sp.diff(H, p), 4 * q * p) and eq(sp.diff(H, p) * (-sp.diff(H, q)), -4 * q * p))
check("図2.1 灰色の輪：0.5 m・1.5 m 引くと、縦の半径は 2、6（4r）", all(eq(H.subs({q: r0, p: 0}), H.subs({q: 0, p: 4 * r0})) for r0 in (sp.Rational(1, 2), sp.Rational(3, 2))))
gr = 9.8
ang = lambda V: math.degrees(math.acos(1 - V * V / (2 * gr)))
check("第2章　振り子 1 m：3 m/s → 約57°、5 m/s → 約106°", round(ang(3)) == 57 and round(ang(5)) == 106)
check("第2章 7 m/s → 真上で約 3.1 m/s、境目 √(2·9.8·2) = 約 6.3 m/s", near(math.sqrt(49 - 4 * gr), 3.1, 0.05) and near(math.sqrt(2 * gr * 2), 6.3, 0.05))
E22 = lambda V: V * V / 19.6 - 1
check("図2.2 E = v²/19.6 − 1：3・5 m/s は往復（E < 1）、7・8 m/s は回転、√39.2 m/s は E = 1",
      E22(3) < 1 and E22(5) < 1 and E22(7) > 1 and E22(8) > 1 and near(E22(math.sqrt(39.2)), 1, 1e-12))
u = sp.symbols("u", real=True)
check("図2.2 セパラトリクス p²/2 − cos θ = 1 ⇔ p = ±2 cos(θ/2)", eq(sp.expand_trig((2 * sp.cos(u)) ** 2 / 2 - sp.cos(2 * u)), 1))
a = sp.symbols("a", positive=True)
check("図2.3 山のまわり（q̇ = p、ṗ = q）：双曲線 (a sinh u, a cosh u) は流れにそう", eq(sp.diff(a * sp.sinh(u), u), a * sp.cosh(u)) and eq(sp.diff(a * sp.cosh(u), u), a * sp.sinh(u)))
sols = solve_ivp(lambda s, y: [y[1], -math.sin(y[0])], (0, 12), [0, 2], rtol=1e-11, atol=1e-13)
check("第2章　境目の振り子は真上（π）に近づき続け、着かない", sols.y[0].max() < math.pi and sols.y[0][-1] > 3.13)

# ── 第3章 ─────────────────────────────────────────
rate = pb(q * p, H, [q], [p])
check("第3章 {qp, H} = p²/2 − 8q²、放した瞬間 −8、解で確かめても同じ", eq(rate, p**2 / 2 - 8 * q**2) and rate.subs({q: 1, p: 0}) == -8 and sp.diff(qs * ps, t).subs(t, 0) == -8)
P0 = {q: 1 / sp.sqrt(2), p: 2 * sp.sqrt(2)}
check("図3.1 黒い点 (1/√2, 2√2)：軌道の上で、qp = 2、変わる速さは0", eq(H.subs(P0), 4) and eq((q * p).subs(P0), 2) and eq(rate.subs(P0)))
check("図3.1 qp = 3 の線は軌道にふれない（軌道の上の最大は2）", sp.maximum(sp.simplify(qs * ps), t, sp.Interval(0, sp.pi)) == 2)
y, px, py, k1, k2 = sp.symbols("x2 p_x p_y k_1 k_2", real=True)
H2 = (px**2 + py**2) / (2 * m) + k1 * x**2 / 2 + k2 * y**2 / 2
check("第3章 {xp_y − yp_x, H} = (k1 − k2)xy", eq(pb(x * py - y * px, H2, [x, y], [px, py]), (k1 - k2) * x * y))
fa, fb = q**2 * p, q + p**2
check("第3章　ヤコビの恒等式（例 q²p、q + p²、H）と、入れかえると符号が変わること",
      eq(pb(fa, pb(fb, H, [q], [p]), [q], [p]) + pb(fb, pb(H, fa, [q], [p]), [q], [p]) + pb(H, pb(fa, fb, [q], [p]), [q], [p])) and eq(pb(fa, fb, [q], [p]) + pb(fb, fa, [q], [p])))
free = q - p * t / 2
check("第3章　式に時刻がじかに入った保存量 q − pt/2（ばねのない台車）では、{f, H} は0でない（ポアソンの定理の説明に条件が要る）",
      eq(pb(free, p**2 / 4, [q], [p]) + sp.diff(free, t)) and not eq(pb(free, p**2 / 4, [q], [p])))
Q, P = sp.symbols("Q P", positive=True)
qQ, pQ = sp.sqrt(P / 2) * sp.sin(Q), 4 * sp.sqrt(P / 2) * sp.cos(Q)
jac = sp.simplify(sp.diff(qQ, Q) * sp.diff(pQ, P) - sp.diff(qQ, P) * sp.diff(pQ, Q))
check("第3章・図3.2 q = √(P/2) sin Q、p = 4√(P/2) cos Q で H = 2P、{Q, P} = 1、Q は 2 rad/s", eq(H.subs({q: qQ, p: pQ}), 2 * P) and jac == 1)
check("図3.2 E = 4 では P = 2、横の半径1・縦の半径4、面積 4π = 2π × 2 ≈ 12.6",
      eq(H.subs({q: qQ, p: pQ}).subs(P, 2), 4) and qQ.subs({P: 2, Q: sp.pi / 2}) == 1 and pQ.subs({P: 2, Q: 0}) == 4 and near(4 * math.pi, 12.6, 0.05) and near(1.4 * 0.4, 0.7 * 0.8, 1e-12))
Ha, Hc = H.subs({q: Q / 2, p: P}), H.subs({q: Q / 2, p: 2 * P})
check("第3章 Q = 2q、P = p：H = P²/4 + Q²、∂H/∂P = P/2 は本当の速さ p の半分", eq(Ha, P**2 / 4 + Q**2) and eq(2 * sp.diff(Ha, P), P))
check("第3章 Q = 2q、P = p/2：H = P² + Q²、Q̇ = 2P = p、Ṗ = −2Q = ṗ/2", eq(Hc, P**2 + Q**2) and eq(sp.diff(Hc, P), 2 * P) and eq(-sp.diff(Hc, Q).subs(Q, 2 * q), -8 * q / 2))
check("第3章 {2q, p} = 2、{2q, p/2} = 1", pb(2 * q, p, [q], [p]) == 2 and pb(2 * q, p / 2, [q], [p]) == 1)

# ── 第4章 ─────────────────────────────────────────
area = lambda z: 0.5 * abs(np.sum(z[:, 0] * np.roll(z[:, 1], -1) - z[:, 1] * np.roll(z[:, 0], -1)))
rd_pts = lambda nm: np.array([[float(s) for s in c] for c in re.findall(r"\((-?[\d.]+), (-?[\d.]+)\)", re.search(rf"#let {nm} = \((.*)\)\n", FIGS)[1])])
wn = math.sqrt(9.8)
A0 = math.pi * 0.4**2
for nm, sec in (("bl3", 3.0), ("bl8", 8.0)):
    z = rd_pts(nm)
    # 図の点を時刻0まで戻すと、中心 (1, 0)、半径 0.4 の円に乗る
    rr = []
    for a0, b0 in z:
        s = solve_ivp(lambda _t, Y: [Y[1], -math.sin(Y[0])], (sec * wn, 0), [a0, b0], rtol=1e-10, atol=1e-12)
        rr.append(math.hypot(s.y[0][-1] - 1.0, s.y[1][-1]))
    check(f"図4.1 {sec:.0f} 秒後の形：面積 {area(z):.4f} は円 {A0:.4f} と1%以内、戻すと半径 0.4 の円（ずれ {max(abs(np.array(rr) - 0.4)):.3f}）",
          abs(area(z) / A0 - 1) < 0.01 and max(abs(np.array(rr) - 0.4)) < 0.03)
Hf = sp.Function("H")(q, p, t)
check("第4章 ∂/∂q(∂H/∂p) + ∂/∂p(−∂H/∂q) = 0（H が時刻を含んでも）", eq(sp.diff(sp.diff(Hf, p), q) - sp.diff(sp.diff(Hf, q), p)))
check("第4章 1.1 × 0.9 = 0.99、(1.01 × 0.99)^10 ≈ 0.999、(1.001 × 0.999)^100 ≈ 0.9999",
      near(1.1 * 0.9, 0.99, 1e-12) and near((1.01 * 0.99) ** 10, 0.999, 5e-6) and near((1.001 * 0.999) ** 100, 0.9999, 5e-7))
check("第4章　大きく振れるほど1往復が長い", (lambda T: T(1.4) > T(1.0) > T(0.6))(lambda th: quad(lambda s: 4 / math.sqrt(1 - math.sin(th / 2) ** 2 * math.sin(s) ** 2), 0, math.pi / 2)[0]))
check("第4章　抵抗：広がる割合の和は −0.5 → 1 秒で約 0.61 倍、3 秒で約 0.22 倍", sp.diff(p / 2, q) + sp.diff(-8 * q - p / 2, p) == -sp.Rational(1, 2) and near(math.exp(-0.5), 0.61, 0.005) and near(math.exp(-1.5), 0.22, 0.005))


def flow42(tt, q0, p0):
    O = math.sqrt(4 - 1 / 16)
    e, cc, ss = math.exp(-tt / 4), math.cos(O * tt), math.sin(O * tt) / O
    return e * (cc * q0 + ss * (q0 / 4 + p0 / 2)), e * (cc * p0 + ss * (-8 * q0 - p0 / 4))


num = solve_ivp(lambda _t, Y: [Y[1] / 2, -8 * Y[0] - 0.5 * Y[1]], (0, 3), [1, 0], rtol=1e-10, atol=1e-12, dense_output=True)
check("図4.2 右：流れの式が数値解と一致", all(np.allclose(flow42(T, 1, 0), num.sol(T), atol=1e-7) for T in (1, 2, 3)))
sq = [(0.75, -1), (1.25, -1), (1.25, 1), (0.75, 1)]
check("図4.2 右：四角の面積は e^(−0.5t) 倍", all(near(area(np.array([flow42(T, *c) for c in sq])), math.exp(-0.5 * T), 1e-9) for T in (0, 1, 2, 3)))

# ── 第5章 ─────────────────────────────────────────
Sf = 4 * q - 4 * t
Hfree = p**2 / 4
check("第5章　ばねのない台車（2 m/s）：p = 4、H = 4 J、S = 4q − 4t がハミルトン-ヤコビ方程式を満たす", Hfree.subs(p, 4) == 4 and Hfree.subs(p, sp.diff(Sf, q)) + sp.diff(Sf, t) == 0)
check("第5章 q = 2t にそって S = 4t、増える速さは L = T = 4 J", eq(Sf.subs(q, 2 * t), 4 * t) and 2**2 == 4)
W = 2 * sp.sqrt(E) * q
check("第5章 W = 2√E q：W'²/4 = E、∂W/∂E = q/√E、E = 4 で q/2 = t", eq(sp.diff(W, q) ** 2 / 4, E) and eq(sp.diff(W, E), q / sp.sqrt(E)) and eq(sp.diff(W, E).subs({E: 4, q: 2 * t}), t))
check("第5章 S = 一定の場所は 1 m/s（台車の速さの半分）", sp.solve(Sf - 1, q)[0].diff(t) == 1)
z = sp.symbols("z", real=True)
trj = sp.sqrt(3) - sp.sqrt(3 - 2 * z)
Wl = (3 - 2 * z) ** sp.Rational(3, 2) / 3
check("図5.1 軌道と W 一定の線の傾き dx/dz の積は −1", eq(sp.diff(trj, z) * sp.diff(Wl, z), -1))
Wg = x + (3 ** sp.Rational(3, 2) - (3 - 2 * z) ** sp.Rational(3, 2)) / 3
check("図5.1 (∂W/∂x)²/2 + (∂W/∂z)²/2 + z = 2（E = 2、p_x = 1）", eq(sp.diff(Wg, x) ** 2 / 2 + sp.diff(Wg, z) ** 2 / 2 + z, 2) and sp.diff(Wg, x) == 1)
aq, bp = sp.sqrt(E) / 2, 2 * sp.sqrt(E)
J = sp.pi * aq * bp
check("第5章　半径 √E/2・2√E、J = πE、E = 4 で 4π、dJ/dE = π = 周期 3.14 s", eq(H.subs({q: aq, p: 0}), E) and eq(H.subs({q: 0, p: bp}), E) and eq(J, sp.pi * E) and J.subs(E, 4) == 4 * sp.pi and sp.diff(J, E) == sp.pi)
check("図5.2 E = 4 と 5 のあいだの輪の面積 5π − 4π = 3.14 J·s", near(float((J.subs(E, 5) - J.subs(E, 4))), 3.14, 0.005))
hgt = lambda e, s: 2 * math.sqrt(e - 4 * s * s)
dE = 1e-5
check("第5章 1切れの高さは ΔE ÷ 速さ（q = 0.45 m）", near((hgt(4 + dE, 0.45) - hgt(4, 0.45)) / dE, 1 / (hgt(4, 0.45) / 2), 1e-4))
check("第5章　箱 10 m・10 m/s：1往復 2 s、9.8 m、10.2 m/s、9.8 × 10.2 = 99.96", 2 * 10 / 10 == 2 and near(10 - 0.1 * 2, 9.8, 1e-12) and near(10 + 2 * 0.1, 10.2, 1e-12) and near(9.8 * 10.2, 99.96, 1e-9))
# 壁を毎秒 0.1 m で押し、箱が 5 m になるまで衝突を1つずつ追う
a_, v_ = 10.0, 10.0
while a_ > 5.0:
    a_ -= 0.1 * a_ / (v_ + 0.1)  # 止まった壁から、迫ってくる壁に当たるまで
    v_ += 0.2                    # はね返ると、壁の速さの2倍だけ速くなる
    a_ -= 0.1 * a_ / v_          # 止まった壁に戻るまで
check(f"第5章　箱が半分になるまで：速さ {v_:.2f} m/s（ほぼ2倍）、エネルギーは {(v_ / 10) ** 2:.2f} 倍（ほぼ4倍）", near(v_ / 10, 2, 0.06) and near((v_ / 10) ** 2, 4, 0.2))
wr = math.sqrt(1 / 0.25)
th = math.sqrt(2 / 0.25)
check("第5章・図5.3 長さ 1 → 0.25 m：角振動数2倍、エネルギー2倍、振れの角 2√2 = 約2.8倍、縦の半径は 1/2.8 倍",
      near(wr, 2, 1e-12) and near(th, 2.83, 0.005) and near(0.25**2 * wr * th, 1 / th, 1e-12) and near(0.25 * th**2, 2, 1e-12))

check(f"第5章　おもりを 0.75 m 持ち上げる分 {gr * 0.75:.2f} J/kg は、振れのエネルギー（0.1 rad で {gr * 0.1**2 / 2:.3f} J/kg）の100倍以上（2倍になるのは、いちばん低い位置から測った分）", gr * 0.75 > 100 * gr * 0.1**2 / 2)



def ring(tau, n=36):
    """長さを 1 m → 0.25 m に、時間 tau で変える。軌道（0.1 rad）の上に並べた点の、流したあとの輪の面積と、点ごとの J（はじめの値で割る）"""
    a0 = np.linspace(0, 2 * math.pi, n, endpoint=False)
    ln = lambda s: 1 - 0.75 * min(s / tau, 1)
    rhs = lambda s, Y: np.concatenate([Y[n:] / ln(s) ** 2, -gr * ln(s) * Y[:n]])
    Y = solve_ivp(rhs, (0, tau), np.concatenate([0.1 * np.cos(a0), 0.1 * wn * np.sin(a0)]), rtol=1e-9, atol=1e-12).y[:, -1]
    A = area(np.column_stack([Y[:n], Y[n:]])) / (n / 2 * math.sin(2 * math.pi / n) * 0.01 * wn)
    return A, 2 * math.pi * (Y[n:] ** 2 / (2 * 0.25**2) + gr * 0.25 * Y[:n] ** 2 / 2) / (2 * wn) / (math.pi * 0.01 * wn)


(As, Js), (Af, Jf) = ring(60.0), ring(0.02)
check(f"第5章　ゆっくり（60 s）：輪の面積は {As:.3f} 倍、J はどの点も {Js.min():.2f}〜{Js.max():.2f} 倍", near(As, 1, 1e-3) and max(abs(Js - 1)) < 0.02)
check(f"第5章　急に（0.02 s）：輪の面積は {Af:.3f} 倍のままで、J は点ごとに {Jf.min():.2f}〜{Jf.max():.2f} 倍", near(Af, 1, 1e-3) and Jf.max() > 3 * Jf.min())

# ── 第6章 ─────────────────────────────────────────
X, Y, Z, PX, PY, PZ = sp.symbols("X Y Z P_X P_Y P_Z", real=True)
qq, pp = [X, Y, Z], [PX, PY, PZ]
Lx, Ly, Lz = Y * PZ - Z * PY, Z * PX - X * PZ, X * PY - Y * PX
check("第6章 p_x で流すと x だけが ε ふえる", [pb(s, PX, qq, pp) for s in qq + pp] == [1, 0, 0, 0, 0, 0])
check("第6章 L_z で流すと δx = −εy、δy = εx、運動量も同じ形", [sp.expand(pb(s, Lz, qq, pp)) for s in qq + pp] == [-Y, X, 0, -PY, PX, 0])
check("第6章 (2, 1)、ε = 0.1：動きは (−0.1, 0.2)、内積は0", near(-0.1 * 1, -0.1, 1e-12) and near(0.1 * 2, 0.2, 1e-12) and near(2 * -0.1 + 1 * 0.2, 0, 1e-12))
check("第6章 {L_x, L_y} = L_z、{L_y, L_z} = L_x、{L_z, L_x} = L_y", eq(pb(Lx, Ly, qq, pp), Lz) and eq(pb(Ly, Lz, qq, pp), Lx) and eq(pb(Lz, Lx, qq, pp), Ly))
VX, VY = sp.symbols("V_X V_Y", real=True)
ka, kb = sp.symbols("k_a k_b", positive=True)
La = m * (VX**2 + VY**2) / 2 - (ka * X**2 + kb * Y**2) / 2
dL = sum(sp.diff(La, s) * d for s, d in ((X, -Y), (Y, X), (VX, -VY), (VY, VX)))  # 位置と速度を、いっしょに少し回す
dHr = pb((PX**2 + PY**2) / (2 * m) + (ka * X**2 + kb * Y**2) / 2, Lz, qq, pp)
check("第6章　少し回したときの L の変わり方は、H の変わり方の符号を変えたもの（L が変わらないことと、H が変わらないことは同じ）", eq(dL, -dHr))
gg = sp.symbols("g", positive=True)
Hg = (PX**2 + PY**2 + PZ**2) / (2 * m) + m * gg * Z
check("第6章　重力の中：{H, p_x} = 0、{H, p_z} = mg（上へずらすと H がふえる）、p_z の変わる速さは −mg", pb(Hg, PX, qq, pp) == 0 and eq(pb(Hg, PZ, qq, pp), m * gg) and eq(pb(PZ, Hg, qq, pp), -m * gg))


def rot(ax, an):
    c_, s_ = math.cos(an), math.sin(an)
    return np.array([[1, 0, 0], [0, c_, -s_], [0, s_, c_]]) if ax == "x" else np.array([[c_, 0, s_], [0, 1, 0], [-s_, 0, c_]])


h = math.pi / 2
ez = np.array([0, 0, 1.0])
check("図6.2 x 軸→y 軸は −y、y 軸→x 軸は +x（途中も同じ向き）",
      np.allclose(rot("y", h) @ rot("x", h) @ ez, [0, -1, 0]) and np.allclose(rot("x", h) @ rot("y", h) @ ez, [1, 0, 0]) and np.allclose(rot("x", h) @ ez, [0, -1, 0]) and np.allclose(rot("y", h) @ ez, [1, 0, 0]))
R12, R21 = rot("y", 0.1) @ rot("x", 0.1), rot("x", 0.1) @ rot("y", 0.1)
D = R21 @ R12.T
vec = np.array([D[2, 1] - D[1, 2], D[0, 2] - D[2, 0], D[1, 0] - D[0, 1]]) / 2
check(f"第6章 0.1 rad ずつ：順番の違いは z 軸のまわりに約 0.01 rad（計算 {np.round(vec, 5)}）", near(vec[2], 0.01, 1e-4) and max(abs(vec[:2])) < 0.0011)

check("図1.2 平行な接線の切片の差", (1 - 2*1) - (1 - 2*4) == 6)
q0 = 1.5 / math.sqrt(2)
p0 = 4*q0
check("図2.1 外側の等高線で接線は速度に平行", near(p0**2/4+4*q0**2,9,1e-10)
      and np.allclose([p0/2, -8*q0], [2*q0,-2*p0]))
samples = [(1+u, v) for u in (-.16,0,.16) for v in (-.52,.52)]
cloud = np.array([flow42(1, *z) for z in samples])
check("図4.2 同じ6点の密度は面積の逆比", len(np.unique(cloud,axis=0)) == 6 and
      near(area(np.array(samples)[[0,4,5,1]]) / area(cloud[[0,4,5,1]]), math.exp(.5), 1e-9))

print("すべて OK" if ok_all else "NG があります")
raise SystemExit(0 if ok_all else 1)
