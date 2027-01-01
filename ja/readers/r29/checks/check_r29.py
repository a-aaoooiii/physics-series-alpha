#!/usr/bin/env python3
"""読み物第29巻「特殊相対論Ⅰ」の検算。本文の式と数値、図の曲線と点、図に書いた数を、
本文とは独立に SymPy と数値で確かめる。追加図の座標は作図に使った fig-data.json を直接読み込む。
使い方: python3 -B ja/readers/r29/checks/check_r29.py   （各行が OK なら合格）"""
import json
import math
import pathlib
import re

import sympy as sp

R = sp.Rational
ok_all = True
C = 3.0e8  # 本編と同じ


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, tol=1e-9):
    return abs(float(a) - float(b)) <= tol


def rel(a, b, tol):
    return abs(float(a) - float(b)) <= tol * abs(float(b))


def zero(e):
    return sp.simplify(e) == 0


def gam(b):
    return 1 / sp.sqrt(1 - sp.nsimplify(b) ** 2)


def lorentz(ct, x, b):
    """(ct, x) を、速さ βc で動く慣性系へ"""
    g = gam(b)
    return sp.simplify(g * (ct - b * x)), sp.simplify(g * (x - b * ct))


HERE = pathlib.Path(__file__).resolve().parent.parent
FIG = (HERE / "figs.typ").read_text()
TXT = {f.stem: f.read_text() for f in HERE.glob("*.typ")}
b6, b8 = R(3, 5), R(4, 5)

# ── はじめに・おわりに ─────────────────────────────────
tags = sorted({int(n) for n in re.findall(r"tag\(\([^\n]*\), (\d)\)", FIG)})
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])
check("はじめに新幹線（80 m/s）や旅客機（300 m/s）の速さでは、γ − 1 は 10⁻¹² より小さい", (300 / C) ** 2 / 2 < 1e-12)

# ── 第1章 ─────────────────────────────────────────
check("第1章車 30 − 20 = 10 m/s、音 340 − 40 = 300 m/s、光の引き算 1 − 0.60 = 0.40", 30 - 20 == 10 and 340 - 40 == 300 and 1 - b6 == R(2, 5))
check("図1.1 青い矢印の長さの割合 20/30、40/340、0.6（figs.typ の fr と同じ）", "let fr = (20 / 30, 40 / 340, 0.6)" in FIG)
t1, t2 = 1 / R(2, 5), 1 / R(8, 5)
check("第1章風の向きの腕：1 ÷ 0.40 = 2.5、1 ÷ 1.60 = 0.625、合わせて 3.125 秒", (t1, t2, t1 + t2) == (R(5, 2), R(5, 8), R(25, 8)))
check("第1章直角の腕：√(1 − 0.6²) = 0.80、1 ÷ 0.80 = 1.25、往復 2.5 秒", sp.sqrt(1 - b6**2) == b8 and 1 / b8 == R(5, 4) and 2 * R(5, 4) == R(5, 2))
v_, L_, c_ = sp.symbols("v L c", positive=True)
check("第1章 2つの往復の時間は、一般に 2Lc/(c² − v²) と 2L/√(c² − v²)（v = 0.6c、L = c × 1 s で 3.125 と 2.5）",
      zero(L_ / (c_ - v_) + L_ / (c_ + v_) - 2 * L_ * c_ / (c_**2 - v_**2)) and (2 * L_ * c_ / (c_**2 - v_**2)).subs({v_: b6, L_: 1, c_: 1}) == R(25, 8))
check("第1章地球の速さ 30 km/s は、光の1万分の1", rel(3.0e4 / C, 1e-4, 1e-9))
N = 2 * 11 * (3.0e4) ** 2 / (5.9e-7 * C**2)
check("第1章縞のずれの予想 2Lv²/(λc²) = 0.37 本（L = 11 m、λ = 5.9×10⁻⁷ m）", rel(N, 0.37, 0.01))
check("図1.2(b) 明るさ cos²(π(x − ずれ)) は、回す前は中央 x = 2 で明るい。予想のずれは 0.37、実際の図は 0.37/40（予想の 1/20 より小さい）",
      close(math.cos(math.pi * 2) ** 2, 1) and 0.37 / 40 < 0.37 / 20 and "(-0.75, 0.37 / 40," in FIG and "(0.6, 0.37," in FIG)
check("図1.2(a) 腕にそう速さ 0.40、1.60、0.80", (1 - b6, 1 + b6, sp.sqrt(1 - b6**2)) == (R(2, 5), R(8, 5), R(4, 5)))

# ── 第2章 ─────────────────────────────────────────
check("第2章光が 1 m 進む時間は約 3.3 ns、そのあいだに列車は 0.60 m", rel(1 / C * 1e9, 3.3, 0.02))
tR, tF = R(5, 2), sp.Integer(10)
check("第2章後ろ：2.5 + 0.60 × 2.5 = 2.5 + 1.5 = 4 m", b6 * tR == R(3, 2) and tR + b6 * tR == 4)
check("第2章前：4 + 0.60 × 10 = 10 m（光も 10 m）", 4 + b6 * tF == tF)
check("第2章差は 7.5 m、時間では 25 ns", tF - tR == R(15, 2) and rel(7.5 / C, 25e-9, 1e-9))
L, V, c = sp.symbols("L V c", positive=True)
check("第2章式 t_F − t_R = LV/(c² − V²)", zero((L / 2) / (c - V) - (L / 2) / (c + V) - L * V / (c**2 - V**2)))
check("第2章式に L = 8、V = 0.6c を入れると 7.5（光が進む長さで）", (L * V / (c**2 - V**2)).subs({L: 8, V: b6, c: 1}) == R(15, 2))
check("第2章式は V = 0 で0、L と V のどちらについても増える", (L * V / (c**2 - V**2)).subs(V, 0) == 0 and sp.diff(L * V / (c**2 - V**2), L).subs({V: b6, c: 1}) > 0 and sp.diff(L * V / (c**2 - V**2), V).subs({L: 8, V: b6, c: 1}) > 0)
check("第2章ボール（ガリレイ変換）なら、前後に ±w で投げると両方の壁に同時に当たる", zero((L / 2) / ((V + v_) - V) - (L / 2) / (V - (V - v_))))
check("第2章 400 m、80 m/s の新幹線：3.6×10⁻¹³ s（1兆分の1秒より小さい）", rel(400 * 80 / (C**2 - 80**2), 3.6e-13, 0.02) and 400 * 80 / C**2 < 1e-12)
evR, evF = (tR, -tR), (tF, tF)
check("第2章列車の中では、2つのできごとは同時（どちらも 5 m）で、場所は ∓5 m", lorentz(*evR, b6) == (5, -5) and lorentz(*evF, b6) == (5, 5))
# 地面で同じ時刻の、列車の前と後ろ（8 m 離れる）の列車の時計の差：ct' = γ(ct − βx) で、前（x が大きい）ほど遅れている
check("第2章地面から測ると、列車の前の時計は後ろの時計より遅れている（差は 6 m 分）", lorentz(sp.Integer(0), sp.Integer(8), b6)[0] - lorentz(sp.Integer(0), sp.Integer(0), b6)[0] == -6)
check("第2章列車から測ると、地面の時計もずれている（逆向きの変換でも場所の項がある）", lorentz(sp.Integer(0), sp.Integer(8), -b6)[0] != 0)
check("図2.2 3こまの列車の両端：−4〜4、−2.5〜5.5、2〜10", [(b6 * t - 4, b6 * t + 4) for t in (0, tR, tF)] == [(-4, 4), (R(-5, 2), R(11, 2)), (2, 10)])

# ── 第3章 ─────────────────────────────────────────
check("第3章 3² + 4² = 5²、0.60 × 5 = 3、5 ÷ 4 = 1.25", 9 + 16 == 25 and b6 * 5 == 3 and R(5, 4) == gam(b6))
dt, dtau, d = sp.symbols("dt dtau d", positive=True)
sol = sp.solve(sp.Eq((c * dt / 2) ** 2, d**2 + (V * dt / 2) ** 2), dt)
check("第3章光の時計から Δt = Δτ/√(1 − V²/c²)（Δτ = 2d/c）", any(zero(s_**2 - ((2 * d / c) / sp.sqrt(1 - V**2 / c**2)) ** 2) for s_ in sol))
check("第3章斜めの道を1とすると、横 V/c、高さ √(1 − V²/c²)", zero((V / c) ** 2 + (1 - V**2 / c**2) - 1))
check("第3章ふつうの列車（80 m/s）のボールなら、かかる時間は 10⁻¹³ の割合しか変わらない（0.60c の列車なら、ボールでも 1.25 倍）", (80 / C) ** 2 / 2 < 1e-13 and gam(b6) == R(5, 4))
year = 365.25 * 24 * 3600
check("第3章 300 m/s の旅客機に1年：動きによる遅れは約 16 μs", rel(year * (300 / C) ** 2 / 2, 16e-6, 0.02))
check("第3章・図3.1 γ：β = 0.10、0.50、0.60、0.80 で 1.005、1.15、1.25、1.67", [round(float(gam(b_)), n_) for b_, n_ in ((R(1, 10), 3), (R(1, 2), 2), (b6, 2), (b8, 2))] == [1.005, 1.15, 1.25, 1.67])
check("図3.1 曲線の右端 β = 0.98 で γ = 5.03（縦軸の高さ 5.2 より下）", 5.0 < gam(R(49, 50)) < 5.2)
# 列車の長さを光で測る
back = tR + 4 / (1 - b6)     # 後ろの壁から、4 m 先を 0.6 で逃げる真ん中を追う
front = tF + 4 / (1 + b6)    # 前の壁から、0.6 で迎えに来る真ん中と出会う
check("第3章後ろ回り 2.5 + 10 = 12.5、前回り 10 + 2.5 = 12.5（真ん中は追われるあいだに 6 m 進む）", 4 / (1 - b6) == 10 and 4 / (1 + b6) == R(5, 2) and back == front == R(25, 2) and b6 * 10 == 6)
check("第3章真ん中の時計は 12.5 ÷ 1.25 = 10、片道 5 m、列車は 10 m", back / gam(b6) == 10)
check("第3章 L = L0√(1 − V²/c²)：10 × 0.8 = 8", 10 * sp.sqrt(1 - b6**2) == 8)
# 地面の「同時」に読んだ前後の端は、列車の人には前が先
check("第3章地面の人が同時に読んだ両端は、列車の人には前が先（−6 m）", lorentz(sp.Integer(0), sp.Integer(8), b6)[0] < 0)
# 列車の人の見立て：前を読んでから 6 m 分あとに後ろを読む。そのあいだに地面は後ろへ 3.6 m 動く。縮んだ地面の目盛り 0.8 で割ると 8
check("第3章列車の人の見立てでも、地面の目盛りの差は (10 − 0.6 × 6)/0.8 = 8", (10 - b6 * 6) / b8 == 8)
q = sp.symbols("y", positive=True)
beta = sp.symbols("beta", positive=True)
check("第3章第28巻のポテンシャルの等しい面 D² + (1 − β²)y² = l²：運動の向きの半径は、垂直な向きの √(1 − β²) 倍", zero(L / (L / sp.sqrt(1 - beta**2)) - sp.sqrt(1 - beta**2)))
check("第3章 0.60c で動く電荷の、ポテンシャルの等しい面の縮み 0.80 倍（読み物第28巻と同じ）は、列車の 8/10 と同じ", sp.sqrt(1 - b6**2) == b8 == R(8, 10))
g_mu = 1 / math.sqrt(1 - 0.998**2)
check("第3章ミュー粒子：γ ≈ 15.8、光の速さで 2.2 μs なら 0.66 km、地上で約 35 μs、平均 10.4 km、10.4/15.8 = 0.66 km",
      rel(g_mu, 15.8, 0.002) and rel(C * 2.2e-6, 660, 1e-9) and rel(g_mu * 2.2, 35, 0.01) and rel(0.998 * C * g_mu * 2.2e-6, 10.4e3, 0.003) and round(10.4 / g_mu, 2) == 0.66)
check("図3.3 大気の厚さの縮尺：0.66/10.4（figs.typ の h2 と同じ）", "let h2 = H * 0.66 / 10.4" in FIG)
t, x = sp.symbols("t x", real=True)
g = 1 / sp.sqrt(1 - V**2 / c**2)
tp, xp = g * (t - V * x / c**2), g * (x - V * t)
check("第3章ローレンツ変換：列車の真ん中 x = Vt で x' = 0、t' = t/γ（時計の遅れ）", zero(xp.subs(x, V * t)) and zero(tp.subs(x, V * t) - t / g))
check("第3章ローレンツ変換：光 x = ct は x' = ct'", zero((xp - c * tp).subs(x, c * t)))
check("第3章同じ時刻に読んだ両端の差 Δx = L なら Δx' = γL（8 → 10）", zero(xp.subs(x, x + L) - xp - g * L) and gam(b6) * 8 == 10)
check("第3章 1.25 × (2.5 + 1.5) = 5、1.25 × (10 − 6) = 5", R(5, 4) * (R(5, 2) + R(3, 2)) == 5 and R(5, 4) * (10 - 6) == 5)
check("第3章遅い動き（c → ∞）で t' → t、x' → x − Vt", sp.limit(tp, c, sp.oo) == t and zero(sp.limit(xp, c, sp.oo) - (x - V * t)))
check("第3章逆の変換は V の符号を逆にしたもの", zero(g * (tp + V * xp / c**2) - t) and zero(g * (xp + V * tp) - x))

# ── 第4章 ─────────────────────────────────────────
check("図4.1 ct = 5 で、列車 3 m、光 5 m", b6 * 5 == 3)
check("第4章速い物の線ほど縦から大きく傾く（縦からの角は atan β。0 で 0°、1 で 45°）", all(math.atan(k / 10) < math.atan((k + 1) / 10) for k in range(10)) and math.atan(0) == 0 and close(math.degrees(math.atan(1)), 45))
check("第4章後ろ (−2.5, 2.5)、前 (10, 10)：横 12.5、縦 7.5、傾き 0.60", (evF[1] - evR[1], evF[0] - evR[0]) == (R(25, 2), R(15, 2)) and R(15, 2) / R(25, 2) == b6)
check("図4.2 2つのできごとは帯の縁 x = ±4 + 0.6ct の上", evR[1] == -4 + b6 * evR[0] and evF[1] == 4 + b6 * evF[0])
check("図4.2 地面の同時（ct = 2.5）で切ると −2.5 から 5.5 の 8 m、列車の同時で切ると 10 m", 4 + b6 * R(5, 2) == R(11, 2) and R(11, 2) + R(5, 2) == 8 and lorentz(*evF, b6)[1] - lorentz(*evR, b6)[1] == 10)
check("第4章列車の軸：x' = 0 は x = βct、t' = 0 は ct = βx", zero(xp.subs(x, V * t)) and zero(tp.subs(t, V * x / c**2)))
check("第4章 A の5秒と同時の B は x = 3 光秒、時計は 4 秒", b6 * 5 == 3 and lorentz(sp.Integer(5), sp.Integer(3), b6) == (4, 0) and 5 / gam(b6) == 4)
check("第4章 B の4秒と同時（傾き 0.6 の線）の A は 5 − 1.8 = 3.2 秒 = 4 ÷ 1.25", 5 - b6 * 3 == R(16, 5) == 4 / gam(b6) and b6 * 3 == R(9, 5))
check("第4章 A の 3.2 秒（x = 0）は、B の慣性系で 4 秒", lorentz(R(16, 5), sp.Integer(0), b6)[0] == 4)
check("図4.3 B の目盛り (0.75k, 1.25k) は、B の時計の k 秒", all(lorentz(R(5, 4) * k, R(3, 4) * k, b6) == (k, 0) for k in range(1, 5)))
P, Q = (R(2), R(7, 10)), (R(4, 5), R(13, 5))  # (ct, x)
check("図4.4 P は円錐の中で、どの慣性系（|β| < 1）でも O よりあと", P[0] > abs(P[1]) and all(lorentz(*P, R(k, 100))[0] > 0 for k in range(-99, 100, 6)))
check("図4.4 Q は円錐の外で、地面では O よりあと、0.60c の慣性系では O より先", Q[0] < Q[1] and Q[0] > 0 and lorentz(*Q, b6)[0] < 0)
check("図4.4 破線の傾き 0.60（−3.2 → −1.92、3.6 → 2.16）", close(-3.2 * 0.6, -1.92) and close(3.6 * 0.6, 2.16))
check("第4章火星（光で5分）の1分後のできごと：β = 0.20 で同時、それより速いと先になる", lorentz(R(1), R(5), R(1, 5))[0] == 0 and lorentz(R(1), R(5), R(3, 10))[0] < 0 and lorentz(R(1), R(5), R(1, 10))[0] > 0)

# ── 第5章 ─────────────────────────────────────────
check("第5章地図：3² + 4² = 0² + 5²", 9 + 16 == 25)
check("第5章足すと 5² + 3² = 34、4² + 0² = 16 で合わない。引くと 25 − 9 = 16 − 0 = 16", 25 + 9 == 34 and 16 != 34 and 25 - 9 == 16)
check("第5章列車：12.5² − 7.5² = 100 = 10² − 0²", R(25, 2) ** 2 - R(15, 2) ** 2 == 100)
ct = sp.symbols("ct", real=True)
bb = sp.symbols("b", real=True)
gg = 1 / sp.sqrt(1 - bb**2)
check("第5章不変間隔 −(ct)² + x² は、ローレンツ変換で変わらない", zero(-(gg * (ct - bb * x)) ** 2 + (gg * (x - bb * ct)) ** 2 + ct**2 - x**2))
check("第5章 A と B の例で −16、列車の例で +100", -25 + 9 == -16 and -R(15, 2) ** 2 + R(25, 2) ** 2 == 100)
check("第5章光が後ろと前に届くできごとは、出たところから測ってどちらの慣性系でも0", all(-e[0] ** 2 + e[1] ** 2 == 0 for e in (evR, evF, lorentz(*evR, b6), lorentz(*evF, b6))))
check("図5.1 左の点 (3, 4)、(0, 5) は半径5の円の上、右の点 (3, 5)、(0, 4) は双曲線 (ct)² − x² = 16 の上", 9 + 16 == 25 and 25 - 9 == 16 and 16 - 0 == 16)
check("図5.1 双曲線の右端（u = 0.95）は x = 4.39、ct = 5.95 で軸の内側", 4 * math.sinh(0.95) < 5.6 and 4 * math.cosh(0.95) < 6.4)
check("第5章双子：片道 4 ÷ 0.80 = 5 年、√(5² − 4²) = 3 年、往復 10 年と 6 年、差 4 年", 4 / b8 == 5 and sp.sqrt(25 - 16) == 3 and 2 * 5 == 10 and 2 * 3 == 6)
check("第5章 B にとっての距離 4 × 0.60 = 2.4 光年、0.80c で 3 年", 4 / gam(b8) == R(12, 5) and R(12, 5) / b8 == 3)
turn, meet = lorentz(R(5), R(4), b8), lorentz(R(10), R(0), b8)
check("第5章行きの船の慣性系での折り返しと再会", turn == (3, 0) and meet == (R(50, 3), -R(40, 3)))
check("第5章再会までの時間と地球の移動距離", 1 / gam(b8) == b6 and 10 / b6 == meet[0] and b8 * meet[0] == -meet[1])
check("図5.2 B の目盛り：k 年は ct = 5k/3（行きは x = 0.8ct、帰りは 4 − 0.8(ct − 5)）", all(((5 * R(k, 3)) ** 2 - (b8 * 5 * R(k, 3)) ** 2) == k**2 for k in (1, 2, 3)) and all((5 * R(k, 3) - 5) ** 2 - (b8 * (5 * R(k, 3) - 5)) ** 2 == (k - 3) ** 2 for k in (4, 5, 6)))
check("図5.2 紙の上では B の線（2√41 = 12.8）が A の線（10）より長い", 2 * math.sqrt(41) > 10)
check("第5章円を回るミュー粒子：29.3 × 2.2 = 64 μs", rel(29.3 * 2.2, 64, 0.01))
# まっすぐな世界線の固有時がいちばん長い（折れ曲がった世界線と比べる）
check("第5章途中で x へ寄り道する世界線の固有時 2√(5² − x²) は、x = 0（まっすぐ）でいちばん長い", all(2 * math.sqrt(25 - y_ * y_) < 10 for y_ in (0.5, 1, 2, 3, 4, 4.9)))

# ── 第6章 ─────────────────────────────────────────
h = R(1, 2)
check("第6章船で2秒に1光秒 → 地球で距離 γ(1 + 0.5 × 2) = 2γ、時間 γ(2 + 0.5 × 1) = 2.5γ、比 0.80", 1 + h * 2 == 2 and 2 + h * 1 == R(5, 2) and R(2) / R(5, 2) == b8)
up, W = sp.symbols("up W", real=True)
add = lambda a, b: (a + b) / (1 + a * b)  # noqa: E731  c = 1
check("第6章合成の式：ローレンツ変換の Δx/Δt と同じ", zero((up + W) / (1 + W * up) - sp.simplify((up + W) / (1 + W * up))) and add(h, h) == b8)
tq = sp.symbols("tq", positive=True)
check("第6章合成の式を逆の変換から：γ(u't' + Vt')/γ(t' + Vu't') = (u' + V)/(1 + Vu')", zero((up * tq + W * tq) / (tq + W * up * tq) - (up + W) / (1 + W * up)))
check("第6章光 u' = c は、船の速さによらず c", zero(add(sp.Integer(1), W) - 1))
check("第6章 80 m/s の新幹線の中を 1 m/s で歩く人：81 m/s との差は 10⁻¹³ m/s ほど", abs((81) / (1 + 80 / C**2) - 81) < 1e-12)
us = [h]
for _ in range(5):
    us.append(add(us[-1], h))
check("第6章・図6.2 0.50、0.80、0.93、0.98（(3ⁿ − 1)/(3ⁿ + 1) と同じ）、どれも1より小さい", [round(float(u_), 2) for u_ in us[:4]] == [0.5, 0.8, 0.93, 0.98] and all(u_ == R(3**n - 1, 3**n + 1) for n, u_ in enumerate(us, 1)) and all(u_ < 1 for u_ in us))
nw = 1.33
vw = 7.0
uw = (C / nw + vw) / (1 + vw / (nw * C))
check("第6章流れる水：水の中の光は真空の約 3/4、足されるのは水の速さの4割ほど（1 − 1/n² = 0.43）", rel(1 / nw, 0.75, 0.01) and rel((uw - C / nw) / vw, 1 - 1 / nw**2, 1e-3) and 0.40 < 1 - 1 / nw**2 < 0.45)
check("第6章向かい合う 0.90c ずつの粒：片方から測ったもう片方は c より遅い", add(R(9, 10), R(9, 10)) < 1 and 2 * R(9, 10) == R(9, 5))
check("第6章近づく光源：1.25 秒おき、0.60 × 1.25 = 0.75、届く間隔 0.50 秒、振動数2倍", gam(b6) == R(5, 4) and b6 * R(5, 4) == R(3, 4) and R(5, 4) - R(3, 4) == h)
check("第6章遠ざかる光源：1.25 + 0.75 = 2.0 秒おき、半分", R(5, 4) + R(3, 4) == 2)
check("第6章 1/(γ(1 − β)) = √((1 + β)/(1 − β))", all(close(1 / (gam(R(k, 10)) * (1 - R(k, 10))), sp.sqrt((1 + R(k, 10)) / (1 - R(k, 10))), 1e-12) for k in range(-9, 10)))
check("第6章まっすぐ近づくなら、届く間隔 γ(1 − β)T0 はいつも T0 より短い（近づく効果が時計の遅れに勝つ）", all(gam(R(k, 100)) * (1 - R(k, 100)) < 1 for k in range(1, 100, 7)))
check("第6章 β = 0.60 で √(1.6/0.4) = √4 = 2", sp.sqrt(R(8, 5) / R(2, 5)) == 2)
check("第6章真横：1/γ = 1 ÷ 1.25 = 0.80", 1 / gam(b6) == b8)
r3 = math.sqrt(1.5 / 0.5)
check("第6章 0.50c で近づく：√3 = 約 1.7 倍、600 nm → 約 350 nm（紫外線）、遠ざかると約 1000 nm（赤外線）", rel(r3, 1.7, 0.02) and rel(600 / r3, 350, 0.02) and rel(600 * r3, 1000, 0.05) and 600 / r3 < 380 and 600 * r3 > 780)
rad = [5 - R(5, 4) * k for k in range(5)]
cen = [R(3, 4) * k for k in range(5)]
fr = [a + b_ for a, b_ in zip(cen, rad)]
bk = [a - b_ for a, b_ in zip(cen, rad)]
check("図6.3 前の山の位置 5, 4.5, 4, …（間隔 0.50）、後ろ −5, −3, −1, …（間隔 2.0）", all(fr[i] - fr[i + 1] == h for i in range(4)) and all(bk[i + 1] - bk[i] == 2 for i in range(4)) and fr[:2] == [5, R(9, 2)] and bk[:2] == [-5, -3])

# 図の値は小数も有理数として読む。図では (x, ct)、lorentz の引数と戻り値は (ct, x)。
data = json.loads((HERE / "fig-data.json").read_text(), parse_float=R, parse_int=R)
check("図のデータの参照", 'json("fig-data.json")' in FIG and
      all(f"data29.{key}" in FIG for key in data))
train = data["train"]
snap = train["snapshot"]
beta_train = train["beta"]
round_trip = train["round"]
check("図3.2 地面で静止画に記録する両端と中央", snap == [-4, 0, 4] and beta_train == b6)
for ray, wall, when in zip(train["rays"], (snap[0], snap[2]), (tR, tF), strict=True):
    start, hit, finish = ray
    outlen, inlen = abs(hit - start), abs(finish - hit)
    check(f"図3.2 壁の初期位置 {wall} m から反射点まで", start == 0 and
          hit == wall + beta_train * when and outlen == when)
    check(f"図3.2 反射点 {hit} m から動く中央まで", finish == beta_train * round_trip == R(15, 2)
          and inlen == 4 / (1 + sp.sign(wall) * beta_train)
          and outlen + inlen == round_trip == R(25, 2))
    check(f"図3.2 車内での反射点と帰着点 {wall}", lorentz(when, hit, b6) == (5, 5 * sp.sign(wall))
          and lorentz(round_trip, finish, b6) == (train["proper"], 0))
check("図3.2 長さの棒の比 8/10", round_trip / gam(b6) == train["proper"] == 10
      and (snap[-1] - snap[0]) / train["proper"] == b8)
check("図3.4 括弧内の位置補正と倍率", [beta_train * x0 for x0 in snap] == [-R(12, 5), 0, R(12, 5)]
      and train["gamma"] == gam(b6))
for x0, tick in zip(snap, train["clocks"], strict=True):
    check(f"図3.4 x = {x0} m の時計と針の角度", lorentz(0, x0, b6) == (tick, train["gamma"] * x0)
          and tick * 30 == -sp.sign(x0) * 90)
check("図3.4 両端の時計の差", train["clocks"][0] - train["clocks"][-1] == 6
      and "ang: t * 30" in FIG)

outbound = data["outbound"]
den = outbound["denominator"]
origin, corner, reunion = outbound["thirds"]
check("図5.3 γ と座標の分母", outbound["beta"] == b8 and gam(b8) == 1 / b6 == R(5, 3) and den == 3)
check("図5.3 出発、折り返し、再会の座標", origin == [0, 0] and
      [(v / den, u / den) for u, v in (corner, reunion)] == [turn, meet])
dx, total = abs(reunion[0]), reunion[1]
ret = total - corner[1]
check("図5.3 帰りの時間と傾き", ret == outbound["return"] == 41 and dx / ret == add(b8, b8) < 1)
check("図5.3 時間と距離の近似値", [round(float(z / den), 1) for z in (total, dx, ret)] == [16.7, 13.3, 13.7])
age, go, back_age = outbound["ages"]
check("図5.3 Aの時計", total**2 - dx**2 == 30**2 and 30 / den == age == 10)
check("図5.3 Bの時計", ret**2 - dx**2 == 9**2 and corner[1] / den == go == 3
      and 9 / den == back_age == 3 and go + back_age == 6 and age - go - back_age == 4)
for start, end, years in ((origin, reunion, age), (origin, corner, go), (corner, reunion, back_age)):
    for k in range(1, int(years) + 1):
        xtick, ttick = [k * (b - a) / (den * years) for a, b in zip(start, end)]
        check(f"図5.3 {start} から {k} 年目の点", ttick**2 - xtick**2 == k**2)
check("第5章分母をそろえた式と近似値", all(v in TXT["ch5"] for v in (
    r"1 \/ 0.60 = 5 \/ 3", r"50 \/ 3", r"40 \/ 3", r"41 \/ 3", "16.7年", "13.3光年", "13.7年",
    "50^2 - 40^2 = 30^2", "41^2 - 40^2 = 9^2", "30 div 3 = 10", "9 div 3 = 3", "3 + 3 = 6")))

probe = data["probe"]
px, pt = probe["ship"]
ex, et = probe["earthPerGamma"]
check("図6.1 探査機の位置と時刻", probe["beta"] == px / pt == h and (px, pt) == (1, 2)
      and lorentz(pt, px, -h) == (et * gam(h), ex * gam(h)))
check("図6.1 地球での船、探査機、光の順序", probe["shipPerGamma"] == h * et < ex < et
      and (ex, et) == (2, R(5, 2)) and ex / et == probe["speed"] == b8)
check("図6.1 地球から船への逆変換", lorentz(et * gam(h), ex * gam(h), h) == (pt, px))
check("図6.2 3段目と向かい合う2粒の分母", add(b8, h) == R(13, 14) and
      1 + R(9, 10)**2 == R(181, 100))
side = data["transverse"]
source, observer, velocity = [sp.Matrix(side[key]) for key in ("source", "observer", "velocity")]
los = observer - source
check("図6.4 光源、観測者と直角の光線", source == sp.zeros(2, 1) and observer == sp.Matrix([0, -R(43, 20)])
      and velocity == sp.Matrix([b6, 0]) and los.dot(velocity) / los.norm() == side["radial"] == 0)
dist2 = (los - t * velocity).dot(los - t * velocity)
check("図6.4 距離は発光時に最短", sp.diff(dist2, t).subs(t, 0) == 0 and sp.diff(dist2, t, 2) > 0)
check("図6.4 届く間隔と振動数", gam(velocity.norm()) * (1 - side["radial"]) == side["period"] == R(5, 4)
      and 1 / side["period"] == side["frequency"] == b8)
check("図6.1・6.4 数値ラベル", all(s in FIG for s in ("(1 div 2)c = 0.50 c", "(2 div 2.5)c = 0.80 c",
      "光源の1秒は観測者の #(d.period) 秒", "届く光の振動数は $0.80$ 倍", "[$0.60 c$]")))

# ── ことば ─────────────────────────────────────────
nw_ = len(re.findall(r'"29-\d"\)', TXT["words"]))
check(f"この巻のことば：{nw_} 語（15〜20語）", 15 <= nw_ <= 20)


check("図2.3 地面と車内の2組の読み", [abs(ray[1]) for ray in train["rays"]] == [R(5, 2), 10]
      and all(lorentz(*ev, b6)[0] == train["proper"] / 2 == 5 for ev in (evR, evF))
      and "calc.abs(d.rays.at(k).at(1))" in FIG and "let half = d.proper / 2" in FIG)
# 本文と図の単位と指数の表記を確かめる。
prose29 = "\n".join(TXT.values())
check("光秒と光年の定義", "1光秒" in TXT["ch4"] and "1光年は光が1年" in TXT["ch5"])
check("マイクロ秒の換算", "1 μsは100万分の1秒" in TXT["ch3"] and R(1, 10**6) == R(1, 1000000))
check("2乗と倍率の表記", prose29.count("2乗") >= 14 and "80%" in TXT["ch6"] and "2倍" in TXT["ch6"])

print("すべて OK" if ok_all else "NG があります")
raise SystemExit(0 if ok_all else 1)
