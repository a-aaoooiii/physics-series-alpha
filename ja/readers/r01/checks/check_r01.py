#!/usr/bin/env python3
"""読み物 第1巻「変化を数える」の検算（審査役 a の道具）。本文の式と数値、たとえの中の数値、
図の曲線のもとの式と図に書いた数を、本文とは独立に SymPy と数値で確かめる。
図の式は readers/r01/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r01/checks/check_r01.py   （各行が OK なら合格）"""
import math

import sympy as sp

t, s, h, x, u = sp.symbols("t s h x u", real=True)
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(a - b)) == 0


def close(a, b, tol=1e-9):
    return abs(float(a) - float(b)) < tol


# ── はじめに・おわりに ─────────────────────────────────
# 見取り図（図0.1・0.2）は数を書いていない。図0.2 の章の番号の丸（figs.typ の tag(…)）が、章のファイル ch1〜ch5 と合うことを見る
import pathlib
import re
HERE = pathlib.Path(__file__).resolve().parent.parent
tags = sorted(int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", (HERE / "figs.typ").read_text()))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5])

# ── 第1章 ─────────────────────────────────────────
# 図1.1：目盛りは 1 cm が 10 m。車は 4 cm、人は −3 cm のところ
check("図1.1 目盛りの数 −40, −20, 20, 40, 60 は 10 m × 位置", [k * 10 for k in (-4, -2, 2, 4, 6)] == [-40, -20, 20, 40, 60])
check("図1.1 車 x = 40 m（4 目盛り）、人 x = −30 m（−3 目盛り）", 4 * 10 == 40 and -3 * 10 == -30)
# 図1.2：x(t) = t²(6 − t)/4
X12 = t**2 * (6 - t) / 4
vals12 = [X12.subs(t, k) for k in range(7)]
check("図1.2 写真の点 x(0..6) = 0, 5/4, 4, 27/4, 8, 25/4, 0", vals12 == [0, sp.Rational(5, 4), 4, sp.Rational(27, 4), 8, sp.Rational(25, 4), 0])
check("図1.2 t = 4 s でいちばん遠く（x' = 0、その前は x' > 0、あとは x' < 0）", sp.diff(X12, t).subs(t, 4) == 0 and sp.diff(X12, t).subs(t, 3) > 0 and sp.diff(X12, t).subs(t, 5) < 0)
check("図1.2 点はすべて帯の高さ 0〜8 の中", all(0 <= v <= 8 for v in vals12) and max(sp.N(X12.subs(t, q / 20)) for q in range(121)) <= 8)
# 図1.3：東へ 500 m、西へ 200 m
check("図1.3 変位 +300 m、道のり 700 m", (500 - 200) == 300 and (500 + 200) == 700)
check("図1.3 縮尺 0.018 cm/m：家 0、郵便局 5.4 cm、店 9.0 cm（軸の端 10.0 cm より内側）", close(300 * 0.018, 5.4) and close(500 * 0.018, 9.0) and 500 * 0.018 < 10.0)
check("第1章 40 m から 43 m：差は +3 m。正の向きを逆にすると −3 m（符号だけ逆）", 43 - 40 == 3 and (-43) - (-40) == -3)
check("第1章 原点をずらしても変位は変わらない：(x2 − c) − (x1 − c) = x2 − x1", eq((sp.Symbol("x2") - sp.Symbol("c")) - (sp.Symbol("x1") - sp.Symbol("c")), sp.Symbol("x2") - sp.Symbol("x1")))

# ── 第2章 ─────────────────────────────────────────
X2 = t**2
q = sp.simplify((X2.subs(t, 1 + h) - X2.subs(t, 1)) / h)
check("第2章 x = t² の t = 1 からの平均の速度 = 2 + h", eq(q, 2 + h))
check("第2章 幅 0.1、0.01、0.001 s で 2.1、2.01、2.001 m/s", [q.subs(h, sp.Rational(1, 10**k)) for k in (1, 2, 3)] == [sp.Rational(21, 10), sp.Rational(201, 100), sp.Rational(2001, 1000)])
check("第2章 1.1² = 1.21、0.21 ÷ 0.1 = 2.1", close(1.1**2, 1.21) and close(0.21 / 0.1, 2.1))
check("第2章 位置の変化 (t + h)² − t² = 2th + h²", eq((t + h) ** 2 - t**2, 2 * t * h + h**2))
check("第2章 極限は 2 m/s（v = dx/dt = 2t の t = 1）", sp.limit(q, h, 0) == 2 and sp.diff(X2, t).subs(t, 1) == 2)
check("第2章 どの時刻でも x = t² の速度は 2t（幅 h の平均の速度 2t + h の極限）", eq(sp.limit((X2.subs(t, t + h) - X2) / h, h, 0), 2 * t))
check("第2章 t^n の導関数は n t^(n−1)（n = 1〜6）", all(eq(sp.limit(((t + h) ** n - t**n) / h, h, 0), n * t ** (n - 1)) for n in range(1, 7)))
# 図2.1：secant の傾き 3（幅 1）、2.5（幅 0.5）、接線の傾き 2
check("図2.1 幅 1 s・0.5 s の直線の傾き 3、2.5", q.subs(h, 1) == 3 and q.subs(h, sp.Rational(1, 2)) == sp.Rational(5, 2))
check("図2.1 接線 x = 2t − 1 は P(1, 1) を通り、傾き 2", (2 * 1 - 1) == 1 and sp.diff(2 * t - 1, t) == 2)
sy21, te = 0.5, 2.3
yl = [(1 + m * (te - 1)) * sy21 for m in (3, 2.5, 2)]
check("図2.1 右端の3つの札の縦の間が 0.3 cm 以上（8pt の字と重ならない）", min(yl[0] - yl[1], yl[1] - yl[2]) >= 0.3)
check("図2.1 黒い点 (2, 4)・(1.5, 2.25) は x = t² の上", X2.subs(t, 2) == 4 and X2.subs(t, sp.Rational(3, 2)) == sp.Rational(9, 4))
# 図2.2：なめらか（t²）は拡大で直線に近づき、角（はね返り）は角のまま
F22a = t**2
F22b_left = 2 + sp.Rational(3, 2) * (t - 1) - sp.Rational(1, 2) * (t - 1) ** 2   # t ≤ 1
F22b_right = 2 - sp.Rational(3, 2) * (t - 1) - sp.Rational(1, 2) * (t - 1) ** 2  # t ≥ 1
for w in (1, sp.Rational(1, 5), sp.Rational(1, 25)):
    # 接線からのずれ（最大 w²）を、箱の縦の半分 2w と比べる
    dev = w**2 / (2 * w)
    check(f"図2.2 なめらか：幅 {w} の箱で、接線からのずれは箱の半分の {sp.N(dev, 3)} 倍", eq(sp.expand(F22a - (1 + 2 * (t - 1))), (t - 1) ** 2) and dev == w / 2)
check("図2.2 25倍では、ずれは箱の半分の 2%（まっすぐに見える）", sp.Rational(1, 25) / 2 == sp.Rational(1, 50))
check("図2.2 角：左からの傾き +1.5、右からの傾き −1.5（拡大しても変わらない）", sp.diff(F22b_left, t).subs(t, 1) == sp.Rational(3, 2) and sp.diff(F22b_right, t).subs(t, 1) == -sp.Rational(3, 2))
check("図2.2 角の曲線は、どの拡大でも箱（縦 2 ± 2w）の中", all(F22b_right.subs(t, 1 + w) >= 2 - 2 * w and F22b_left.subs(t, 1 - w) >= 2 - 2 * w for w in (1, sp.Rational(1, 5), sp.Rational(1, 25))))
check("図2.2 なめらかの箱は 1 ± 2w を少しはみ出すところだけ切って描く（f(1 + w) − (1 + 2w) = w²）", eq(F22a.subs(t, 1 + h) - (1 + 2 * h), h**2))
# 積の微分（図2.3）
f, g = sp.Function("f")(t), sp.Function("g")(t)
check("第2章 積の微分 (fg)' = f'g + fg'", sp.simplify(sp.diff(f * g, t) - (sp.diff(f, t) * g + f * sp.diff(g, t))) == 0)
df, dg = sp.symbols("Δf Δg")
check("図2.3 面積の増え (f + Δf)(g + Δg) − fg = Δf·g + f·Δg + Δf·Δg", eq((sp.Symbol("f") + df) * (sp.Symbol("g") + dg) - sp.Symbol("f") * sp.Symbol("g"), df * sp.Symbol("g") + sp.Symbol("f") * dg + df * dg))
check("図2.3 右上の角 Δf·Δg を h で割ったものは h → 0 で 0（Δf = f'h, Δg = g'h のとき）", sp.limit((2 * h) * (3 * h) / h, h, 0) == 0)
check("第2章 f'g' では t² の割合 2t にならない（f = g = t で f'g' = 1）", sp.diff(t, t) * sp.diff(t, t) == 1 and sp.diff(t * t, t) == 2 * t)
check("第2章 積の微分を f = g = t で試す：1 × t + t × 1 = 2t", eq(1 * t + t * 1, sp.diff(t**2, t)))
check("第2章 角は幅を半分にするとおよそ 1/4、はじめの2つはおよそ 1/2（f = 3 + t²、g = 2 + t、t = 1）",
      all(abs(r - w) < 0.01 for r, w in ((((1.005**2 - 1) * 0.005) / ((1.01**2 - 1) * 0.01), 0.25), ((1.005**2 - 1) / (1.01**2 - 1), 0.5))))
check("第2章 商の規則：(1/g)' = −g'/g²、(f/g)' = (f'g − fg')/g²", sp.simplify(sp.diff(1 / g, t) + sp.diff(g, t) / g**2) == 0 and sp.simplify(sp.diff(f / g, t) - (sp.diff(f, t) * g - f * sp.diff(g, t)) / g**2) == 0)
# 合成関数の微分（山の気温、歯車）
check("第2章 気温：0.006 ℃/m × 6 m/分 = 0.036 ℃/分", close(0.006 * 6, 0.036))
check("第2章 v² の変化の割合は 2v dv/dt", sp.simplify(sp.diff(sp.Function("v")(t)**2, t) - 2 * sp.Function("v")(t) * sp.diff(sp.Function("v")(t), t)) == 0)
Fo, Gi = sp.Function("F"), sp.Function("G")
check("第2章 合成関数の微分 (F(G(t)))' = F'(G(t))·G'(t)", sp.simplify(sp.diff(Fo(Gi(t)), t) - sp.Subs(sp.diff(Fo(u), u), u, Gi(t)).doit() * sp.diff(Gi(t), t)) == 0)
# 加速度と符号（図2.4）
v_, a_ = sp.Function("v")(t), None
check("第2章 (v²)' = 2 v v'：v a > 0 で速さが増え、v a < 0 で減る", sp.simplify(sp.diff(v_**2, t) - 2 * v_ * sp.diff(v_, t)) == 0)
check("第2章 x = t² の車の加速度 2 m/s²（速度 2t）", sp.diff(t**2, t, 2) == 2)
check("第2章 v が −3、−4、−5 と減ると、速さは 3、4、5 と増える", [abs(k) for k in (-3, -4, -5)] == [3, 4, 5] and -5 < -4 < -3)
cells = {(1, 1): "速くなる", (1, -1): "遅くなる", (-1, 1): "遅くなる", (-1, -1): "速くなる"}
check("図2.4 4つの升の札は v·a の符号どおり", all((sv * sa > 0) == (lab == "速くなる") for (sv, sa), lab in cells.items()))
gaps_up, gaps_down = (0.3, 0.5, 0.72), (0.72, 0.5, 0.3)
check("図2.4 前の位置の点：速くなる升では間が広がり、遅くなる升では狭まる", list(gaps_up) == sorted(gaps_up) and list(gaps_down) == sorted(gaps_down, reverse=True))
check("図2.4 点と玉が重ならない（いちばん狭い間 0.3 > 玉の半径 0.12 ＋ 点の半径 0.065）", min(gaps_up) > 0.12 + 0.065)
check("第2章 投げ上げ：いちばん高いところで v = 0、a = −g ≠ 0（速度は変わり続ける）", sp.diff(10 * t - sp.Rational(49, 10) * t**2, t).subs(t, sp.Rational(50, 49)) == 0 and sp.diff(10 * t - sp.Rational(49, 10) * t**2, t, 2) != 0)

# ── 第3章 ─────────────────────────────────────────
V31 = 2 * t
I31 = sp.integrate(V31, (t, 1, 3))


def left_sum(fun, a, b, n):
    dt = sp.Rational(b - a, n)
    return sum(fun.subs(t, a + k * dt) * dt for k in range(n))


sums31 = [left_sum(V31, 1, 3, n) for n in (2, 4, 20, 200)]
check("第3章 v = 2t を 1〜3 s で足す：幅 1、0.5、0.1、0.01 s の和 6、7、7.8、7.98 m", sums31 == [6, 7, sp.Rational(78, 10), sp.Rational(798, 100)])
check("第3章 幅 1 s の2本：2 × 1 + 4 × 1 = 6", V31.subs(t, 1) * 1 == 2 and V31.subs(t, 2) * 1 == 4 and 2 + 4 == 6)
check("第3章 行き先は 8 m = 3² − 1²（台形の面積 (2 + 6)/2 × 2 とも同じ）", I31 == 8 == 3**2 - 1**2 == sp.Rational(2 + 6, 2) * 2)
check("図3.1 右の16本（幅 2/16 = 0.125 s）の和 7.75 m は、左の4本 7 m より 8 m に近い", sp.Rational(2, 16) == sp.Rational(1, 8) and left_sum(V31, 1, 3, 16) == sp.Rational(31, 4) and 8 - sp.Rational(31, 4) < 8 - 7)
check("図3.1 v の最大 6.4（t = 3.2）が縦軸の高さ 6.9 より下", V31.subs(t, 3.2) < 6.9)
X32 = t**2


def steps_and_rects(n):
    d = sp.Rational(2, n)
    st = [X32.subs(t, 1 + (k + 1) * d) - X32.subs(t, 1 + k * d) for k in range(n)]
    re_ = [V31.subs(t, 1 + k * d) * d for k in range(n)]
    return st, re_


st2, re2 = steps_and_rects(2)
st4, re4 = steps_and_rects(4)
check("第3章 幅 1 s：位置 1、4、9 m、段 3・5 m（合計 8 m）、長方形 2・4 m、1段の差 1 m、合わせて 2 m",
      [X32.subs(t, k) for k in (1, 2, 3)] == [1, 4, 9] and st2 == [3, 5] and sum(st2) == 8 and re2 == [2, 4] and [a - b for a, b in zip(st2, re2)] == [1, 1])
check("第3章 幅 0.5 s：段は4つで合計 8 m、1段の差 0.25 m、合わせて 1 m", len(st4) == 4 and sum(st4) == 8 and all(a - b == sp.Rational(1, 4) for a, b in zip(st4, re4)) and sum(st4) - sum(re4) == 1)
check("図3.2 段の高さ 1.25、1.75、2.25、2.75 の和 = x(3) − x(1) = 8 m、出発点 x(1) = 1 m は0ではない", st4 == [sp.Rational(5, 4), sp.Rational(7, 4), sp.Rational(9, 4), sp.Rational(11, 4)] and X32.subs(t, 1) == 1)
for nm, fun in (("t³", t**3), ("√(1 + t)", sp.sqrt(1 + t)), ("t² + t³/5", t**2 + t**3 / 5)):
    # ほかの動きでも、幅が十分小さければ、半分にすると1段の差はおよそ 1/4、合計はおよそ 1/2
    fx, fv = sp.lambdify(t, fun), sp.lambdify(t, sp.diff(fun, t))
    one = lambda d: fx(1 + d) - fx(1) - fv(1) * d
    tot = lambda n: sum(fx(1 + (k + 1) * 2 / n) - fx(1 + k * 2 / n) - fv(1 + k * 2 / n) * 2 / n for k in range(n))
    r1, r2 = one(0.005) / one(0.01), tot(2000) / tot(1000)
    check(f"第3章 x = {nm} でも、幅を半分にすると、1段の差は {r1:.3f} 倍、合計は {r2:.3f} 倍", abs(r1 - 0.25) < 0.01 and abs(r2 - 0.5) < 0.01)
xs = sp.symbols("c0:4")
Xg = sum(xs[k] * t**k for k in range(4))
a_, b_ = sp.symbols("a b")
check("第3章 微積分の基本定理：∫_a^b x'(t) dt = x(b) − x(a)（3次までの多項式）", eq(sp.integrate(sp.diff(Xg, t), (t, a_, b_)), Xg.subs(t, b_) - Xg.subs(t, a_)))
X33 = 2 * t - t**2 / 4
check("図3.3 どの曲線も速度 v = 2 − t/2 が同じ（出発点 0、2、4 m を足しても x' は同じ）", all(eq(sp.diff(c0 + X33, t), 2 - t / 2) for c0 in (0, 2, 4)))
check("図3.3 右端（t = 4）の高さ 4、6、8 m（縦軸の 8.8 より下）", [c0 + X33.subs(t, 4) for c0 in (0, 2, 4)] == [4, 6, 8])
# 加速度から位置を1回で求める式
x0, v0, A0 = sp.symbols("x0 v0 A0")
cs = sp.symbols("k0:3")
acc = sum(cs[k] * s**k for k in range(3))
vel = v0 + sp.integrate(acc, (s, 0, t))
pos2 = x0 + sp.integrate(vel.subs(t, s), (s, 0, t))
pos1 = x0 + v0 * t + sp.integrate((t - s) * acc, (s, 0, t))
check("第3章 x(t) = x0 + v0 t + ∫0^t (t − s) a(s) ds は、2回積分した位置と一致", eq(pos1, pos2))
check("第3章 a が一定なら ∫0^t (t − s) a ds = a t²/2", eq(sp.integrate((t - s) * A0, (s, 0, t)), A0 * t**2 / 2))
# 図3.4：s1 = 1、s2 = 3、t = 5、Δv = 1
dv, s1, s2, tt = 1, 1, 3, 5
vstep = sp.Piecewise((0, t < s1), (dv, t < s2), (2 * dv, True))
check("図3.4 帯の面積 Δv(t − s1) + Δv(t − s2) = 4 + 2 = 6 = v-t グラフの下の面積", dv * (tt - s1) + dv * (tt - s2) == 6 and sp.integrate(vstep, (t, 0, tt)) == 6)
check("第3章 2 m/s ずつ、1 s と 3 s に押して 5 s まで：2 × 4 = 8 m と 2 × 2 = 4 m", 2 * (5 - 1) == 8 and 2 * (5 - 3) == 4)
check("図3.4 早いひと押しほど長く効く（t − s1 = 4 > t − s2 = 2）", tt - s1 > tt - s2)

# ── 第4章 ─────────────────────────────────────────
m, F0, g0 = sp.symbols("m F0 g", positive=True)
a_c = F0 / m
v_c = v0 + sp.integrate(a_c, (s, 0, t))
x_c = x0 + sp.integrate(v_c.subs(t, s), (s, 0, t))
check("第4章 一定の力：v = v0 + a t、x = x0 + v0 t + a t²/2（a = F/m）", eq(v_c, v0 + a_c * t) and eq(x_c, x0 + v0 * t + a_c * t**2 / 2))
check("第4章 一定の加速度：v-t グラフの面積 = 長方形 v0 t ＋ 三角形 (a t) t/2", eq(sp.integrate(v0 + A0 * s, (s, 0, t)), v0 * t + (A0 * t) * t / 2))
check("第4章 4 N で、2 kg なら 2 m/s²、4 kg なら 1 m/s²", 4 / 2 == 2 and 4 / 4 == 1)
check("第4章 10 m/s で投げ上げて 1 s 後：速度 0.2 m/s、高さ 5.1 m（まだ上っている）", close(10 - 9.8 * 1, 0.2) and close(10 * 1 - 9.8 * 1**2 / 2, 5.1))
check("第4章 重力 −mg なら a = −g（質量によらない）", sp.simplify((-m * g0) / m + g0) == 0)
Ft = sp.Function("F")(t)
t1, t2 = sp.symbols("t1 t2")
check("第4章 v(t2) − v(t1) = (1/m)∫F dt：一定の力なら a (t2 − t1)", eq((1 / m) * sp.integrate(F0, (t, t1, t2)), a_c * (t2 - t1)))
# 図4.4：強く短く（三角形）と、弱く長く（長方形）
Fa = sp.Piecewise((1000 * t / sp.Rational(5, 1000), t <= sp.Rational(5, 1000)), (1000 * (sp.Rational(1, 100) - t) / sp.Rational(5, 1000), t <= sp.Rational(1, 100)), (0, True))
area_a = sp.integrate(Fa, (t, 0, sp.Rational(1, 100)))
area_b = 250 * sp.Rational(2, 100)
check("図4.4 面積：三角形 ½·0.01·1000 = 5 N·s、長方形 250·0.02 = 5 N·s", area_a == 5 and area_b == 5)
mb = sp.Rational(1, 2)
check("図4.4 質量 0.5 kg なら速度の変化は 5/0.5 = 10 m/s", area_a / mb == 10 and area_b / mb == 10)
Va1 = sp.integrate(1000 * s / sp.Rational(5, 1000), (s, 0, t)) / mb
check("図4.4 強く短く：0 ≤ t ≤ 0.005 で v = 200000 t²、t = 0.005 で 5 m/s", eq(Va1, 200000 * t**2) and Va1.subs(t, sp.Rational(5, 1000)) == 5)
Va2 = 5 + sp.integrate(1000 * (sp.Rational(1, 100) - s) / sp.Rational(5, 1000), (s, sp.Rational(5, 1000), t)) / mb
check("図4.4 強く短く：0.005 ≤ t ≤ 0.01 で v = 10 − 200000 (0.01 − t)²、t = 0.01 で 10 m/s", eq(Va2, 10 - 200000 * (sp.Rational(1, 100) - t) ** 2) and Va2.subs(t, sp.Rational(1, 100)) == 10)
check("図4.4 弱く長く：v = 500 t、t = 0.02 で 10 m/s", eq(sp.integrate(250 + 0 * s, (s, 0, t)) / mb, 500 * t) and 500 * sp.Rational(2, 100) == 10)
check("図4.4 縦軸の目盛り：力 250・1000 N、速度 10 m/s（軸の高さ 1150 N・11.5 m/s より下）", 1000 < 1150 and 10 < 11.5)

# ── 第5章 ─────────────────────────────────────────
vt = sp.Function("v")(t)
check("第5章 組み立て1行目の左：d/dt(½ m v²) = m v dv/dt", sp.simplify(sp.diff(m * vt**2 / 2, t) - m * vt * sp.diff(vt, t)) == 0)
v1s, v2s = sp.symbols("v1 v2")
check("第5章 力が一定なら ½mv² − ½mv0² = F(x − x0) は、v² − v0² = 2a(x − x0)（a = F/m）の両辺に m/2 をかけたもの", eq(sp.solve(sp.Eq(m * v2s**2 / 2 - m * v1s**2 / 2, F0 * (sp.Symbol("X2") - sp.Symbol("X1"))), v2s**2)[0] - v1s**2, 2 * (F0 / m) * (sp.Symbol("X2") - sp.Symbol("X1"))))
# 組み立て2行目の右：∫F(x(t)) x'(t) dt = ∫F dx（例：x = t²、F = 3 − x、0 ≤ t ≤ 1）
Fx = 3 - x
check("第5章 ∫F v dt = ∫F dx（例：x = t²、F = 3 − x で、どちらも 5/2）", sp.integrate(Fx.subs(x, t**2) * sp.diff(t**2, t), (t, 0, 1)) == sp.integrate(Fx, (x, 0, 1)) == sp.Rational(5, 2))
# 行って戻る動き（x = 2t − t²、0 ≤ t ≤ 2）でも、置きかえは両端の位置だけで決まる
Fx2 = 1 + x
check("第5章 向きを変える動きでも ∫F v dt = ∫_{x1}^{x2} F dx（x = 2t − t²、F = 1 + x、t: 0 → 2 で x: 0 → 0、どちらも 0）",
      sp.integrate(Fx2.subs(x, 2 * t - t**2) * sp.diff(2 * t - t**2, t), (t, 0, 2)) == 0 == sp.integrate(Fx2, (x, 0, 0)))
check("第5章 2 kg の台車を 4 N で：3 s に 9 m、6 m/s。運動エネルギー 36 J = 仕事 4 × 9 = 36 J", 4 / 2 == 2 and 2 * 3**2 / 2 == 9 and 2 * 3 == 6 and 0.5 * 2 * 6**2 == 36 == 4 * 9)
hmax = 10**2 / (2 * 9.8)
check(f"第5章 10 m/s で投げ上げる高さ v0²/(2g) = {hmax:.3f} m（およそ 5.1 m）。時刻から求めた高さとも同じ", round(hmax, 1) == 5.1 and close(10 * (10 / 9.8) - 4.9 * (10 / 9.8) ** 2, hmax))
check("第5章 途中で下ろして持ち上げなおしても、さからう仕事は同じ：0→2 と 0→1.5→0.5→2", close(9.8 * 2, 9.8 * (1.5 + (0.5 - 1.5) + (2 - 0.5))))
# ポテンシャルエネルギーと保存則
Ux = sp.Function("U")(x)
xt = sp.Function("x")(t)
E_t = m * sp.diff(xt, t) ** 2 / 2 + sp.Function("U")(xt)
dE = sp.diff(E_t, t)
# 運動方程式 m x'' = −U'(x) を入れると dE/dt = 0
dE_sub = dE.subs(sp.diff(xt, t, 2), -sp.Subs(sp.diff(sp.Function("U")(u), u), u, xt).doit() / m)
check("第5章 ½ m v² + U(x) は、m a = −dU/dx のもとで時間によらない", sp.simplify(dE_sub) == 0)
check("第5章 重力 U = m g x なら F = −dU/dx = −m g（高校の m g h と同じ形）", sp.diff(m * g0 * x, x) == m * g0)
x1, x2 = sp.symbols("x1 x2")
Fpos = 3 - 2 * x
Upos = -sp.integrate(Fpos.subs(x, s), (s, 0, x))
check("第5章 仕事は U の差：∫_{x1}^{x2} F dx = U(x1) − U(x2)（例 F = 3 − 2x）", eq(sp.integrate(Fpos, (x, x1, x2)), Upos.subs(x, x1) - Upos.subs(x, x2)))
# 図5.1
F51 = sp.Rational(5, 2) - sp.Rational(9, 10) * x + sp.Rational(2, 25) * x**2
check("図5.1 F(x) = 2.5 − 0.9x + 0.08x² は 0 ≤ x ≤ 4 で正（仕事は正の面積）", min(sp.N(F51.subs(x, q / 20)) for q in range(81)) > 0)
check("図5.1 x1 = 0.5 から x2 = 3.5 までの面積は正", sp.integrate(F51, (x, sp.Rational(1, 2), sp.Rational(7, 2))) > 0)
check("図5.1 F の最大は x = 0 の 2.5（縦軸の高さ 2.8 より下）", F51.subs(x, 0) == sp.Rational(5, 2) and sp.diff(F51, x).subs(x, 4) < 0)
# 図5.3
U52 = -x**3 / 2 + 3 * x**2 / 2
roots = sorted(sp.nroots(U52 - 1))
check("図5.3 谷 x = 0（U = 0）、山 x = 2（U = 2）", U52.subs(x, 0) == 0 and U52.subs(x, 2) == 2 and sp.diff(U52, x).subs(x, 0) == 0 and sp.diff(U52, x).subs(x, 2) == 0)
check("図5.3 U = E = 1 となるのは x = 1 − √3、1、1 + √3", eq(sp.expand((x - 1) * (x - 1 + sp.sqrt(3)) * (x - 1 - sp.sqrt(3)) * (-sp.Rational(1, 2))), U52 - 1))
check("図5.3 折り返し点 1 − √3 ≈ −0.732 と 1", close(roots[0], 1 - math.sqrt(3), 1e-9) and close(roots[1], 1, 1e-9))
check("図5.3 E = 1 は山の高さ 2 より低い（越えられない）", 1 < U52.subs(x, 2))
check("図5.3 折り返し点で力は内側向き：x = 1 − √3 で F > 0、x = 1 で F < 0", (-sp.diff(U52, x)).subs(x, 1 - sp.sqrt(3)) > 0 and (-sp.diff(U52, x)).subs(x, 1) < 0)
check("図5.3 描く範囲 −1.05 ≤ x ≤ 2.62 では右の交点 1 + √3 ≈ 2.73 に届かない（U(2.62) > E）", U52.subs(x, sp.Rational(262, 100)) > 1 and 2.62 < 1 + math.sqrt(3))
check("図5.3 左端 U(−1.05) ≈ 2.23 は縦軸の高さ 2.65 より下", close(U52.subs(x, sp.Rational(-105, 100)), 2.2325625, 1e-9) and U52.subs(x, sp.Rational(-105, 100)) < sp.Rational(265, 100))
check("図5.3 U と K の棒の位置 x = 0.45 は動ける範囲の中（U(0.45) < E）", U52.subs(x, sp.Rational(45, 100)) < 1 and roots[0] < 0.45 < roots[1])
check("図5.3 描く範囲で U ≥ 0（横軸より上）", min(sp.N(U52.subs(x, -1.05 + 3.67 * q / 100)) for q in range(101)) >= 0)


# 図の幾何と記載した量の両方を照合する。
src = (HERE / "figs.typ").read_text()
tri, bars = src.split("#let fig43 =")[-1].split("#let fig52 =")
check("図4.3 底辺・初速度・増分と頂点", "(6, 1.1, 1.6)" in tri and
      "(0, h), (w, h), (w, h + rise)" in tri and "(w, h), (w, 0)" in tri)
check("図4.3 縦横の表示と面積", all(s in tri for s in ("[速度]", "[時刻]", "[$v_0$]", "[$t$]", "[$a t$]", "[$v_0 t$]", r"[$a t^2 \/ 2$]"))
      and close(sp.integrate(1.1 + 1.6 * t/6, (t, 0, 6)), 6*1.1 + 6*1.6/2))
check("図5.2 高さ・色の境界・凡例", all(s in bars for s in
      ("(2, 0, [投げた直後])", "(1, 0.5, [高さは半分])", "(0, 1, [最高点])",
       "u = 8 * f", "(u, y + 0.32)", "(u, y - 0.32)", "[運動エネルギー]", "[ポテンシャルエネルギー]", "[$E$]")))
peak = sp.Rational(100, 1) / (2 * sp.Rational(98, 10))
for j in range(3):
    U = sp.Rational(98, 10) * peak * j / 2
    check(f"図5.2 高さ {j}/2 の棒の境界と全長", 8*U/50 == 4*j and 8*(50-U)/50 == 8-4*j)
check("第5章 最高点と1秒後の高さの差", round(float(peak), 3) == 5.102 and round(float(peak-5.1)*1000) == 2)
check("第2・3章 差分の展開と2度の加速による変位", eq((t+h)**3-t**3,h*(3*t**2+3*t*h+h**2)) and 2*(5-1)+2*(5-3)==12)
check("図5.3 全体が10 J、ポテンシャルが6 J、質量が2 kgのときの速さ", 10 - 6 == 4 and sp.sqrt(2 * (10 - 6) / sp.Integer(2)) == 2)
print("すべて OK" if ok_all else "NG があります")
raise SystemExit(0 if ok_all else 1)
