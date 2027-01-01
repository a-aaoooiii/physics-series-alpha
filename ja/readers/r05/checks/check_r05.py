#!/usr/bin/env python3
"""読み物 第5巻「保存則」の検算。本文の式と数値、たとえの中の数値、図の曲線のもとの式と図に書いた数を、
本文とは独立に SymPy と数値で確かめる。図の式と座標は readers/r05/figs.typ と同じものをここに書き写している
（図を直したら、ここも直す）。使い方: python3 -B ja/readers/r05/checks/check_r05.py   （各行が OK なら合格）"""
import math
import pathlib
import re

import sympy as sp

HERE = pathlib.Path(__file__).resolve().parent.parent
FIG = (HERE / "figs.typ").read_text()
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, tol=1e-9):
    return abs(float(a) - float(b)) <= tol


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


def nint(f, a, b, n=20000):
    h = (b - a) / n
    return h * sum(f(a + (i + 0.5) * h) for i in range(n))


t, x, y, r, s, th, ph, u, v = sp.symbols("t x y r s theta phi u v", real=True)
R, M, L, m, w, d = sp.symbols("R M L m omega d", positive=True)

# ── 見取り図 ───────────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\(.*\),\s*(\d)\)", FIG))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])

# ── 第1章 ─────────────────────────────────────────
check("第1章 ボール：−30 から +40 m/s で変化 70 m/s、0.15 × 70 = 10.5 kg·m/s", 40 - (-30) == 70 and close(0.15 * 70, 10.5))
check("第1章 平均の力 10.5 ÷ 0.0010 = 10500 N（およそ10000 N）", close(10.5 / 0.0010, 10500, 1e-6))
check("第1章 ボールの重さ 約 1.5 N の 7000 倍ほど", round(0.15 * 9.8, 1) == 1.5 and 6900 < 10500 / (0.15 * 9.8) < 7300)
check("第1章 止める時間が10倍なら、同じ力積で平均の力は1/10", close((4.5 / 0.010) / (4.5 / 0.0010), 0.1))
Fa = 21 * sp.sin(sp.pi * t) ** 2
Fb = 210 * t * (1 - t) ** 3
check("図1.1 2つの山（kN、ms）の面積はどちらも 10.5 N·s、平均の長方形 10.5 kN × 1.0 ms も同じ",
      sp.integrate(Fa, (t, 0, 1)) == sp.Rational(21, 2) and sp.integrate(Fb, (t, 0, 1)) == sp.Rational(21, 2))
check("図1.1 山の頂上は 21 kN と 22.1 kN（縦軸の 23 より下）", Fa.subs(t, sp.Rational(1, 2)) == 21 and close(Fb.subs(t, sp.Rational(1, 4)), 22.1484375) and sp.diff(Fb, t).subs(t, sp.Rational(1, 4)) == 0)
# 力積と運動量：m dv/dt = F を積分
F = sp.Function("F")
f_ex = 3 + 2 * t - t**2
vel = sp.integrate(f_ex / m, t)
check("第1章 p(t2) − p(t1) = ∫F dt（例 F = 3 + 2t − t²、t: 0 → 2）", zero(m * (vel.subs(t, 2) - vel.subs(t, 0)) - sp.integrate(f_ex, (t, 0, 2))))
check("第1章 2人：50 × 1.4 = 70、70 ÷ 70 = 1.0 m/s、和は 0", close(50 * 1.4, 70) and close(70 / 70, 1.0) and close(70 * -1.0 + 50 * 1.4, 0))
ka, kb = 0.5 * 70 * 1.0**2, 0.5 * 50 * 1.4**2
check(f"第1章 運動エネルギー：A {ka:.0f} J、B {kb:.0f} J、和 {ka + kb:.0f} J", close(ka, 35) and close(kb, 49) and close(ka + kb, 84))
check("図1.2 速度の矢印の比 1.0 : 1.4、位置のずれも 1.0 : 1.4", "k * 1.0, 2.2" in FIG and "k * 1.4, 2.2" in FIG and "0.5 * 1.0" in FIG and "0.5 * 1.4" in FIG)
# 台車の衝突
rows = {1: (1.0, 4.0, 9.0), 0.5: (1.5, 3.0, 6.75), 0: (2.0, 2.0, 6.0)}
check("第1章 前：運動量 2.0 × 3.0 = 6.0、運動エネルギー 9.0 J", 2 * 3 == 6 and 0.5 * 2 * 9 == 9)
for e, (v1, v2, k) in rows.items():
    a, b = sp.symbols("a b")
    sol = sp.solve([2 * a + 1 * b - 6, b - a - sp.nsimplify(e) * 3], [a, b])
    check(f"図1.3 e = {e}：あとの速度 {v1}・{v2} m/s（運動量の和 6.0、離れる速さ {e * 3}）、運動エネルギー {k} J",
          close(sol[a], v1) and close(sol[b], v2) and close(0.5 * 2 * v1**2 + 0.5 * v2**2, k))
check("図1.3 figs.typ の表の数が、上の計算と同じ", "([1], 1.0, 4.0, [9.0 J])" in FIG and "([0.50], 1.5, 3.0, [6.75 J])" in FIG and "([0], 2.0, 2.0, [6.0 J])" in FIG and '("3.0", "1.5", "0")' in FIG)
ks = [0.5 * 2 * (2 - e) ** 2 + 0.5 * (2 + 2 * e) ** 2 for e in [q / 20 for q in range(21)]]
check("第1章 同じ2台・同じ近づく速さなら、e が小さいほど残る運動エネルギーが小さい", all(p < q for p, q in zip(ks, ks[1:])) and close(ks[0], 6) and close(ks[-1], 9))

# ── 第2章 ─────────────────────────────────────────
check("第2章 重心 (1.0×0 + 3.0×4.0) ÷ 4.0 = 3.0 m", close((1 * 0 + 3 * 4) / 4, 3))
check("第2章 2人の重心のずれ (70×(−1.0) + 50×1.4) ÷ 120 = 0", close((70 * -1.0 + 50 * 1.4) / 120, 0))
P = [(0.6, 2.1), (2.3, 2.75), (3.6, 1.7), (2.6, 0.4), (0.9, 0.5)]
ext = [(0, (-0.45, 0.5)), (2, (0.95, 0.15)), (3, (0.5, -0.75))]
check("図2.1 質点の位置と外力が figs.typ と同じ", "#let P21 = ((0.6, 2.1), (2.3, 2.75), (3.6, 1.7), (2.6, 0.4), (0.9, 0.5))" in FIG and "#let ext21 = ((0, (-0.45, 0.5)), (2, (0.95, 0.15)), (3, (0.5, -0.75)))" in FIG)
S = (sum(e[1][0] for e in ext), sum(e[1][1] for e in ext))
check(f"図2.1 右の矢印は外力3本の和 ({S[0]:.2f}, {S[1]:.2f})（figs.typ は同じ3本から計算して描く）", close(S[0], 1.0) and close(S[1], -0.1))
# 花火：割れる前 x = 50(1 + τ)、高さ 25(1 − τ²)。τ は最高点からの時間（落ちるまでを1とする）
tau = sp.symbols("tau", positive=True)
c1, c2, cg = sp.Integer(50), 50 + 100 * tau, 50 + 50 * tau
check("第2章 花火：かけら1は 50 m、かけら2は 150 m、まん中は 100 m（落ちたとき）", c2.subs(tau, 1) == 150 and (c1 + c2.subs(tau, 1)) / 2 == 100)
check("第2章 花火：どの時刻でも2つのまん中が元の放物線の上（最高点では速度が水平で、割れる前の速さの2倍でかけら2が進む）", zero((c1 + c2) / 2 - cg))
Z = 25 - 25 * ((x - 50) / 50) ** 2
Zb = 25 - 25 * ((x - 50) / 100) ** 2
check("図2.2 元の放物線は x = 0, 100 で高さ 0、最高点 (50, 25)。かけら2は x = 150 で 0", Z.subs(x, 0) == 0 and Z.subs(x, 100) == 0 and Z.subs(x, 50) == 25 and Zb.subs(x, 150) == 0)
check("図2.2 同じ時刻に、重心・かけら2・かけら1の高さが同じ 25(1 − τ²)", zero(Z.subs(x, cg) - 25 * (1 - tau**2)) and zero(Zb.subs(x, c2) - 25 * (1 - tau**2)))

# ── 第3章 ─────────────────────────────────────────
check("第3章 ドア：0.80 × 20 = 16 N·m、16 ÷ 0.20 = 80 N は 20 N の4倍", close(0.80 * 20, 16) and close(16 / 0.20, 80) and 80 / 20 == 4)
rx, ry, rz = [sp.Function(n)(t) for n in ("X", "Y", "Zz")]
rv = sp.Matrix([rx, ry, rz])
lhs = sp.diff(rv.cross(m * sp.diff(rv, t)), t)
check("第3章 d(r × p)/dt = r × (dp/dt)（位置が変わる分 v × mv は 0）", sp.simplify(lhs - rv.cross(m * sp.diff(rv, t, 2))) == sp.zeros(3, 1))
check("第3章 まっすぐ進む台車：2.0 × 3.0 × 0.50 = 3.0 kg·m²/s、時刻によらない",
      close(2 * 3 * 0.5, 3) and sp.Matrix([3 * t, sp.Rational(1, 2), 0]).cross(2 * sp.Matrix([3, 0, 0])).norm() == 3)
f = sp.symbols("f")
check("第3章 中心力 F = f r のトルク r × F は 0", sp.simplify(rv.cross(f * rv)) == sp.zeros(3, 1))
check("第3章 選手：速さ 0.80 × 2.0 = 1.6 m/s、角運動量 2.0 × 0.80 × 1.6 = 2.56", close(0.8 * 2, 1.6) and close(2 * 0.8 * 1.6, 2.56))
check("第3章 選手：半径 0.40 m で速さ 3.2 m/s（2倍）、角速度 8.0 rad/s（4倍）、運動エネルギー4倍",
      close(2.56 / (2 * 0.4), 3.2) and close(3.2 / 0.4, 8.0) and close(3.2 / 1.6, 2) and close(8 / 2, 4) and close((3.2 / 1.6) ** 2, 4))
a1, a2 = 0.5 * 0.8**2 * 2.0 * 0.2, 0.5 * 0.4**2 * 8.0 * 0.2
check(f"図3.2 0.20 s に回る角 0.40 rad と 1.6 rad、扇形の面積はどちらも {a1:.3f} m²", close(2 * 0.2, 0.4) and close(8 * 0.2, 1.6) and close(a1, a2))
check("第3章 選手の腕の仕事：合わせた力が中心を向くとき、運動エネルギーの増えた分 = ∫L²/(m r³) dr（r: 0.80 → 0.40）",
      close(nint(lambda q: 2.56**2 / (2 * q**3), 0.4, 0.8), 0.5 * 2 * (3.2**2 - 1.6**2), 1e-5))
ratio = 1.52 / 1.47
check(f"第3章 地球：遠い点の距離は近い点の {ratio:.3f} 倍（約3%長い）、速さは {1 / ratio:.3f} 倍（約3%遅い）", round((ratio - 1) * 100) == 3 and round((1 - 1 / ratio) * 100) == 3)
vv = sp.Matrix(sp.symbols("vx vy vz", real=True))
rr = sp.Matrix(sp.symbols("x1 y1 z1", real=True))
check("第3章 |r × v|/2 = |L|/(2m)（L = r × mv）", zero((rr.cross(vv)).dot(rr.cross(vv)) / 4 - (rr.cross(m * vv)).dot(rr.cross(m * vv)) / (4 * m**2)))
# 図3.3：楕円 a = 2.6、離心率 0.6、太陽は原点
ae, ec = 2.6, 0.6
be = ae * math.sqrt(1 - ec**2)


def pts(name):
    body = re.search(rf"#let {name} = \((.*)\)\n", FIG)[1]
    return [(float(p), float(q)) for p, q in re.findall(r"\((-?[\d.]+), (-?[\d.]+)\)", body)]


def fan(ps):
    q = [(0, 0)] + ps
    return abs(sum(q[i][0] * q[(i + 1) % len(q)][1] - q[(i + 1) % len(q)][0] * q[i][1] for i in range(len(q)))) / 2


A1, A2 = fan(pts("S33a")), fan(pts("S33b"))
check(f"図3.3 2つの扇形の面積 {A1:.3f} と {A2:.3f}（同じ）", abs(A1 - A2) / A1 < 0.01)
check("図3.3 扇形の弧の点は、中心 (−1.56, 0)・半径 (2.6, 2.08) の輪の上", close(be, 2.08) and all(abs(((p + 1.56) / 2.6) ** 2 + (q / 2.08) ** 2 - 1) < 2e-3 for p, q in pts("S33a") + pts("S33b")))


def anomaly(p, q):
    E = math.atan2(q / be, (p + ae * ec) / ae)
    return E - ec * math.sin(E)


d1 = anomaly(*pts("S33a")[-1]) - anomaly(*pts("S33a")[0])
d2 = (anomaly(*pts("S33b")[-1]) - anomaly(*pts("S33b")[0])) % (2 * math.pi)
check(f"図3.3 2つの扇形を掃く時間は同じ（1周の {d1 / 2 / math.pi:.3f} と {d2 / 2 / math.pi:.3f}）", abs(d1 - d2) < 0.01)
check("図3.3 速度の矢印 1.2 と 0.3 の比は、距離 1.04 と 4.16 の比の逆（r v が同じ）", close(1.04 * 1.2, 4.16 * 0.3) and "(1.04, 1.2)" in FIG and "(-4.16, -0.3)" in FIG)

# ── 第4章 ─────────────────────────────────────────


def tiles(n_per_m):
    h = sp.Rational(1, n_per_m)
    return sum(1 + (i * h) * (j * h) for i in range(2 * n_per_m) for j in range(n_per_m)) * h * h


check("第4章 板：タイル1辺 0.5 m は8枚で 2.375 kg、0.1 m は200枚で 2.855 kg", tiles(2) == sp.Rational(2375, 1000) and tiles(10) == sp.Rational(2855, 1000) and 4 * 2 == 8 and 20 * 10 == 200)
n = 100
big = (1 * 2 * n * n + sp.Rational(1, n * n) * (sum(range(2 * n)) * sum(range(n)))) / sp.Integer(n * n)
check(f"第4章 板：タイル1辺 0.01 m で {float(big):.5f} kg（約 2.985）", round(float(big), 3) == 2.985)
check("第4章 板：1行の合計は高さ 1 m あたり 2 + 2y（平均 1 + y に幅 2）、全部で 3 kg。縦を先にしても 3 kg",
      zero(sp.integrate(1 + x * y, (x, 0, 2)) - (2 + 2 * y)) and sp.integrate(2 + 2 * y, (y, 0, 1)) == 3 and sp.integrate(sp.integrate(1 + x * y, (y, 0, 1)), (x, 0, 2)) == 3)
g = x * y + 1
check("第4章 三角形（0 ≤ y ≤ x ≤ 1）：縦は 0〜x、横は y〜1 と範囲を読み直すと、同じ値", sp.integrate(sp.integrate(g, (y, 0, x)), (x, 0, 1)) == sp.integrate(sp.integrate(g, (x, y, 1)), (y, 0, 1)))
dr, dp = sp.symbols("dr dp", positive=True)
patch = (r + dr) ** 2 * dp / 2 - r**2 * dp / 2
check("第4章 極座標のタイル：面積 ÷ (Δr Δφ) は、幅を縮めると r", sp.limit(sp.simplify(patch / (dr * dp)), dr, 0) == r)
check("第4章 円の面積 ∫∫ r dr dφ = πR²", sp.integrate(sp.integrate(r, (r, 0, R)), (ph, 0, 2 * sp.pi)) == sp.pi * R**2)
check("第4章 外側の幅 0.1 m の輪は 1 − 0.9² = 19%、中心の半径 0.1 m の円は 1%、19倍", close(1 - 0.9**2, 0.19) and close(0.1**2, 0.01) and close(0.19 / 0.01, 19))
check("図4.2 右のタイルは r = 0.8〜1.2（幅 0.4）、角 22.5°（円は 0.4 ごと、半直線は 16 本）", "(0.8, 1.2, 22.5deg, 45deg)" in FIG and close(360 / 16, 22.5))
deg = 6400 * math.pi / 180
check(f"第4章 地球の1度：南北 {deg:.0f} km（約 110 km）。北緯60度の東西は sin 30° = 1/2 倍", 105 < deg < 115 and close(math.sin(math.radians(90 - 60)), 0.5))
rs = sp.Matrix([r * sp.sin(th) * sp.cos(ph), r * sp.sin(th) * sp.sin(ph), r * sp.cos(th)])
J = sp.simplify(sp.Matrix.hstack(rs.diff(r), rs.diff(th), rs.diff(ph)).det())
check("第4章 球座標の箱：倍率は r² sinθ、3辺は 1・r・r sinθ 倍で互いに垂直",
      zero(J - r**2 * sp.sin(th)) and zero(rs.diff(r).dot(rs.diff(th))) and zero(rs.diff(r).dot(rs.diff(ph))) and zero(rs.diff(th).dot(rs.diff(ph)))
      and sp.simplify(rs.diff(th).dot(rs.diff(th))) == r**2 and zero(rs.diff(ph).dot(rs.diff(ph)) - r**2 * sp.sin(th) ** 2))
check("第4章 球の体積 (4/3)πR³（θ は 0〜π、φ は 0〜2π）", zero(sp.integrate(r**2, (r, 0, R)) * sp.integrate(sp.sin(th), (th, 0, sp.pi)) * 2 * sp.pi - sp.Rational(4, 3) * sp.pi * R**3))
rc = sp.Matrix([s * sp.cos(ph), s * sp.sin(ph), sp.Symbol("z")])
check("第4章 円筒座標の箱：s ds dφ dz", zero(sp.simplify(sp.Matrix.hstack(rc.diff(s), rc.diff(ph), rc.diff(sp.Symbol("z"))).det()) - s))
check("第4章 横2倍・縦3倍なら面積6倍", sp.Matrix([[2, 0], [0, 3]]).det() == 6)
Mx, My = u * (1 + v / 4), v * (1 + u / 5) + u**2 / 10
J43 = sp.expand(Mx.diff(u) * My.diff(v) - Mx.diff(v) * My.diff(u))
avg = lambda u0, v0: float(sp.integrate(sp.integrate(J43, (u, u0, u0 + sp.Rational(1, 2))), (v, v0, v0 + sp.Rational(1, 2))) * 4)  # noqa: E731
q1, q2 = avg(0, 0), avg(2, sp.Rational(3, 2))
check(f"図4.4 倍率 1 + v/4 + u/5 − u²/20。左下のマス {q1:.2f}（1.1倍）、右上のマス {q2:.2f}（1.6倍）", zero(J43 - (1 + v / 4 + u / 5 - u**2 / 20)) and round(q1, 1) == 1.1 and round(q2, 1) == 1.6)
check("図4.4 描く範囲（0 ≤ u ≤ 3、0 ≤ v ≤ 2）で倍率は正（裏返らない）", min(float(J43.subs({u: i / 4, v: j / 4})) for i in range(13) for j in range(9)) > 0)

# ── 第5章 ─────────────────────────────────────────
Y = sp.integrate(sp.integrate(r * sp.sin(ph) * r, (r, 0, R)), (ph, 0, sp.pi)) / (sp.pi * R**2 / 2)
check(f"第5章 半円の板の重心 4R/(3π) = {4 / 3 / math.pi:.4f} R（約 0.42 倍。10 cm なら約 4.2 cm）", zero(Y - 4 * R / (3 * sp.pi)) and round(4 / 3 / math.pi, 2) == 0.42)
check("図5.1 重心の高さは figs.typ でも 4R/(3π)", "let gy = 4 * R / (3 * calc.pi)" in FIG)
check("第5章 輪：0.10 × 50 = 5.0 m/s、(1/2) × 2.0 × 5.0² = 25 J", close(0.10 * 50, 5) and close(0.5 * 2 * 25, 25))
Idisk = sp.integrate(sp.integrate(M / (sp.pi * R**2) * r**2 * r, (r, 0, R)), (ph, 0, 2 * sp.pi))
Iball = sp.integrate(r**4, (r, 0, R)) * sp.integrate(sp.sin(th) ** 3, (th, 0, sp.pi)) * 2 * sp.pi * M / (sp.Rational(4, 3) * sp.pi * R**3)
check("第5章 円板 (1/2)MR²、球 (2/5)MR²", zero(Idisk - M * R**2 / 2) and zero(Iball - sp.Rational(2, 5) * M * R**2))
check("第5章 円板の運動エネルギー (1/2)(1/2 × 2.0 × 0.10²)50² = 12.5 J（輪の半分）", close(0.5 * (0.5 * 2 * 0.1**2) * 50**2, 12.5))
rings = [2 * nint(lambda q: q**3, math.sqrt(k / 10), math.sqrt((k + 1) / 10), 2000) * 10 for k in range(10)]
check("第5章 面積の等しい10本の輪：切れ目の半径の2乗は 0.1, 0.2, …, 1.0（R² の倍数）、輪ごとの距離の2乗の平均は 0.05, 0.15, …で、全体の平均は 1/2",
      all(close(rings[k], 0.05 + 0.1 * k, 1e-5) for k in range(10)) and close(sum(rings) / 10, 0.5, 1e-5))
check("図5.2 速度の矢印の長さは軸からの距離に比例（s × L。円板の輪の縁で同じ長さ）", "s * L * calc.sin(t)" in FIG)
Irod = sp.integrate(M / L * x**2, (x, -L / 2, L / 2))
Iend = sp.integrate(M / L * x**2, (x, 0, L))
IG = 0.60 * 0.90**2 / 12
check(f"第5章 棒：まん中 ML²/12 = {IG:.4f}（約 0.041）、端 {4 * IG:.3f}（約 0.16）、ちょうど4倍", zero(Irod - M * L**2 / 12) and zero(Iend - 4 * Irod) and round(IG, 3) in (0.040, 0.041) and round(4 * IG, 2) == 0.16)
check(f"第5章 平行軸：0.60 × 0.45² = {0.6 * 0.45**2:.4f}（約 0.12）、0.041 + 0.12 ≈ 0.16", round(0.6 * 0.45**2, 2) == 0.12 and close(IG + 0.6 * 0.45**2, 4 * IG) and round(0.041 + 0.12, 2) == 0.16)
check("第5章 端を軸にすると、棒の 3/4 の部分が前より遠くなる（半分以上）", sp.solve(sp.Eq(x, sp.Rational(1, 2) - x), x) == [sp.Rational(1, 4)])
# 平行軸の定理（重心を原点にとった一般の質量分布で）
ms = sp.symbols("m1:4", positive=True)
xs, ys = sp.symbols("x1:4", real=True), sp.symbols("y1:4", real=True)
a, b = sp.symbols("a b", real=True)
Mt = sum(ms)
X0, Y0 = sum(p * q for p, q in zip(ms, xs)) / Mt, sum(p * q for p, q in zip(ms, ys)) / Mt
IGg = sum(p * ((q - X0) ** 2 + (k - Y0) ** 2) for p, q, k in zip(ms, xs, ys))
IAa = sum(p * ((q - a) ** 2 + (k - b) ** 2) for p, q, k in zip(ms, xs, ys))
check("第5章 平行軸の定理 I = I_G + M d²（3つの質点、一般の位置）", sp.simplify(IAa - IGg - Mt * ((X0 - a) ** 2 + (Y0 - b) ** 2)) == 0)
check("第5章 軸の向きの角運動量は Iω（面の中の質点：m(x v_y − y v_x)、v = ω(−y, x)）", zero(sum(p * (q * w * q + k * w * k) for p, q, k in zip(ms, xs, ys)) - w * sum(p * (q**2 + k**2) for p, q, k in zip(ms, xs, ys))))

q1v, q2v, lam = sp.Matrix(sp.symbols("qx1 qy1 qz1", real=True)), sp.Matrix(sp.symbols("qx2 qy2 qz2", real=True)), sp.symbols("lam", real=True)
f12 = lam * (q1v - q2v)
check("第5章 結ぶ直線に沿った、同じ大きさで逆向きの2つの力は、トルクの和も 0", sp.simplify(q1v.cross(f12) + q2v.cross(-f12)) == sp.zeros(3, 1))

# ── 第6章 ─────────────────────────────────────────
check("第6章 おもり2つ：18 + 8 = 26 J、重心の分 25 J、重心から見た分 0.5 × 2 = 1.0 J",
      0.5 * 6**2 == 18 and 0.5 * 4**2 == 8 and 0.5 * 2 * 5**2 == 25 and 0.5 * 1 + 0.5 * 1 == 1 and 25 + 1 == 26)
check("第6章 (5 + 1)² と (5 − 1)² の混ざった項は +2×5×1 と −2×5×1", 6**2 == 25 + 10 + 1 and 4**2 == 25 - 10 + 1)
us = [sp.Matrix(sp.symbols(f"a{i} b{i} c{i}", real=True)) for i in range(3)]
rs3 = [sp.Matrix(sp.symbols(f"p{i} q{i} s{i}", real=True)) for i in range(3)]
V = sum((k * q for k, q in zip(ms, us)), sp.zeros(3, 1)) / Mt
Rg = sum((k * q for k, q in zip(ms, rs3)), sp.zeros(3, 1)) / Mt
Kt = sum(k * q.dot(q) / 2 for k, q in zip(ms, us))
Kr = sum(k * (q - V).dot(q - V) / 2 for k, q in zip(ms, us))
check("第6章 K = (1/2)MV² + K'（3つの質点、一般の速度）", sp.simplify(Kt - Mt * V.dot(V) / 2 - Kr) == 0)
Lt = sum((q.cross(k * z) for k, q, z in zip(ms, rs3, us)), sp.zeros(3, 1))
Lr = sum(((q - Rg).cross(k * (z - V)) for k, q, z in zip(ms, rs3, us)), sp.zeros(3, 1))
check("第6章 L = R × MV + L'（3つの質点、一般の位置と速度）", sp.simplify(Lt - Rg.cross(Mt * V) - Lr) == sp.zeros(3, 1))
gv = sp.Matrix(sp.symbols("gx gy gz", real=True))
check("第6章 重心のまわりの一様な重力のトルクの和は 0", sp.simplify(sum(((q - Rg).cross(k * gv) for k, q in zip(ms, rs3)), sp.zeros(3, 1))) == sp.zeros(3, 1))
aA = sp.Matrix(sp.symbols("aAx aAy aAz", real=True))  # 点 A の加速度
check("第6章 点 A から見た dL/dt とトルクの差は −M (R − A) × a_A：等速で動く点と、重心では 0、ほかの加速する点では残る",
      sp.simplify(sum((q.cross(-k * aA) for k, q in zip(ms, rs3)), sp.zeros(3, 1)) + Mt * Rg.cross(aA)) == sp.zeros(3, 1) and Rg.cross(aA) != sp.zeros(3, 1))
check(f"第6章 棒：(1/2) × 0.60 × 5.0² = 7.5 J、(1/2) I_G × 10² = {0.5 * IG * 100:.3f} J（およそ 2.0 J）", close(0.5 * 0.6 * 25, 7.5) and round(0.5 * IG * 100, 1) == 2.0)
check("図6.1 重心の速さは 3.0 と 4.0 の合成で 5.0 m/s、棒の半分は 0.45 m、角速度 10 rad/s、g = 9.8 m/s²", math.hypot(3, 4) == 5 and "(3 * t, 4 * t - 4.9 * t * t)" in FIG and "0.45 * calc.cos(A61(t))" in FIG and "(0.35 + 10 * t) * 1rad" in FIG)
Vc = 6.0 / 3.0
check("第6章 衝突：重心の速さ 6.0 ÷ 3.0 = 2.0 m/s、重心の分 (1/2) × 3.0 × 2.0² = 6.0 J", Vc == 2 and 0.5 * 3 * Vc**2 == 6)
check("第6章 重心から見ると 2.0 kg は +1.0 m/s、1.0 kg は −2.0 m/s、1.0 + 2.0 = 3.0 J", 3 - Vc == 1 and 0 - Vc == -2 and 0.5 * 2 * 1**2 == 1 and 0.5 * 1 * 2**2 == 2)
for e, (v1, v2, k) in rows.items():
    kp = 0.5 * 2 * (v1 - Vc) ** 2 + 0.5 * (v2 - Vc) ** 2
    check(f"図6.2 e = {e}：重心から見た速さはどちらも e 倍、残る分 {kp:.2f} J = 3.0 e²、和 {6 + kp:.2f} J は第1章の {k} J", close(kp, 3 * e**2) and close(6 + kp, k) and close(abs(v1 - Vc), e * 1) and close(abs(v2 - Vc), e * 2))
check("図6.2 figs.typ の帯の長さが 3.0・3.0・0.75・0 J", "([ぶつかる前], 3.0, [3.0 J]), ([あと（反発係数 1）], 3.0, [3.0 J]), ([あと（反発係数 0.50）], 0.75, [0.75 J]), ([あと（反発係数 0）], 0, [0])" in FIG)

tiles = [[(1+i*j/4)/4 for i in range(4)] for j in range(2)]
check("図4.1 先に横と縦のどちらを足しても同じ", [sum(row) for row in tiles] == [1, 1.375]
      and sum(map(sum, zip(*tiles))) == 2.375)
angles = [0.35+10*i/5 for i in range(5)]
check("図6.1 0.2秒ごとに2 rad進む", all(close(b-a, 2) for a,b in zip(angles,angles[1:])))

print("すべて OK" if ok_all else "NG があります")
