#!/usr/bin/env python3
"""読み物 第47巻「テンソルと曲がった空間」の検算。本文の式と数値、図の曲線のもとの式と図に書いた数を、
本文とは独立に SymPy と数値で確かめる。図の式は readers/r47/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r47/checks/check_r47.py   （各行が OK なら合格）"""
import itertools
import math
import pathlib
import re
import sys

import sympy as sp

HERE = pathlib.Path(__file__).resolve().parent.parent
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(e):
    return sp.simplify(e) == 0


def near(a, b, tol):
    return abs(float(a) - float(b)) <= tol


pi = math.pi
r, th, ph, a, t, s, x, y, z, lam, rho = sp.symbols("r theta phi a t s x y z lambda rho", positive=True)

# ── 計量から Γ・R を計算する道具（本編 第4・7節の定理の式）────────────────


def gamma(g, X):
    n = len(X)
    gi = g.inv()
    return [[[sp.simplify(sum(gi[l, k] * (sp.diff(g[j, k], X[i]) + sp.diff(g[i, k], X[j]) - sp.diff(g[i, j], X[k])) for k in range(n)) / 2)
              for j in range(n)] for i in range(n)] for l in range(n)]


def riemann(G, X):
    n = len(X)
    R = {}
    for i, j, k, l in itertools.product(range(n), repeat=4):
        R[i, j, k, l] = sp.simplify(sp.diff(G[i][l][j], X[k]) - sp.diff(G[i][k][j], X[l])
                                    + sum(G[i][k][m] * G[m][l][j] - G[i][l][m] * G[m][k][j] for m in range(n)))
    return R


# ── はじめに・おわりに ─────────────────────────────────
figs = (HERE / "figs.typ").read_text()
mp = figs[figs.index("#let map-draw"):figs.index("#let figmap ")]
tags = sorted(int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", mp))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} に、章のファイル {chs} が全部出てくる（第2章は2か所）", sorted(set(tags)) == chs == [1, 2, 3, 4, 5, 6] and tags.count(2) == 2)

# ── 第1章 ─────────────────────────────────────────
check("第1章 気球：24 − 6 × 3 = 6 ℃、気温の差 −18 ℃", 24 - 6 * 3 == 6 and 6 - 24 == -18)
check("第1章 3 × (−6) = 6 × (−3) = 3000 × (−0.006) = −18", 3 * -6 == 6 * -3 == -18 and near(3000 * -0.006, -18, 1e-9))
check("図1.1 等温線の札 24, 18, 12, 6 ℃（3 ℃ ごとの線を1本おきに）", [24 - 3 * k for k in range(0, 7, 2)] == [24, 18, 12, 6])
V, W = sp.Matrix([3, 2]), sp.Matrix([-2, 1])
E = sp.Matrix([[1, 1], [0, 1]])          # ななめの網の基準の矢印 (1,0) と (1,1)
Vn, Wn = E.inv() * V, E.T * W
check("第1章 真四角の網：3 × (−2) + 2 × 1 = −4", (V.T * W)[0] == -4)
check("第1章 ななめの網：矢印は (1, 2)、気温の変わり方は (−2, −1)、かけて足すと −4", list(Vn) == [1, 2] and list(Wn) == [-2, -1] and (Vn.T * Wn)[0] == -4)
xo, yo = sp.symbols("x_o y_o", real=True)
new = sp.Matrix([xo - yo, yo])
J = new.jacobian([xo, yo])
check("第1章 式1：∂x'/∂x を反変に、逆の ∂x/∂x' を共変にかけると、上の数になる", list(J * V) == list(Vn) and list(J.inv().T * W) == list(Wn))
check("第1章 気球：1 km の目盛り1つは 500 m の2つ分（変位に2、気温の変わり方に 1/2）", 3 * 2 == 6 and sp.Rational(-6, 2) == -3)
T = lambda X, Y: -2 * X + Y
lines = [sp.Rational(1, 2) - i for i in range(7)]
check("図1.2 矢印 (0,0)→(3,2) が横切る等温線（T = 0.5, −0.5, …, −5.5）は4本", sum(1 for k in lines if min(T(0, 0), T(3, 2)) < k < max(T(0, 0), T(3, 2))) == 4)
check("図1.2 等温線は枠の下から上まで、枠の横幅の中に入る（1 ℃ ごと）", all(float((-0.6 - k) / 2) >= -0.6 and float((2.7 - k) / 2) <= 4.15 for k in lines) and all(lines[i] - lines[i + 1] == 1 for i in range(6)))
rr, pp = sp.Function("r")(t), sp.Function("p")(t)
check("第1章 V^φ = dφ/dt：0.1 rad/s なら、1 m で 0.1 m/s、2 m で 0.2 m/s", near(1 * 0.1, 0.1, 1e-12) and near(2 * 0.1, 0.2, 1e-12))
f = sp.Function("f")(r, ph)
X, Y = r * sp.cos(ph), r * sp.sin(ph)
Jp = sp.Matrix([X, Y]).jacobian([r, ph])
Vc = sp.Matrix(sp.symbols("v1 v2"))
Wc = sp.Matrix(sp.symbols("w1 w2"))
check("第1章 曲がった網（極座標）でも、W_i V^i は変わらない", zero(((Jp.T * Wc).T * (Jp.inv() * Vc))[0] - (Wc.T * Vc)[0]))
A, B = sp.symbols("A B")
check("第1章 テンソルの差が0なら、倍率をかけて足しても0", (J * sp.zeros(2) * J.inv()) == sp.zeros(2))

# ── 第2章 ─────────────────────────────────────────
g_pol = sp.simplify(Jp.T * Jp)
check("第2章 丸い網の表：外へ 1、横へ r²、ななめの欄 0（ds² = dr² + r² dφ²）", g_pol == sp.diag(1, r**2))
check("図2.1 中心から 1 m の表 (1, 0; 0, 1)、2 m の表 (1, 0; 0, 4)", g_pol.subs(r, 1) == sp.eye(2) and g_pol.subs(r, 2) == sp.diag(1, 4))
check("図2.1 横へ 0.4 動く長さは 0.4 m と 0.8 m（2倍）、外へは同じ 0.4 m", near(2 * 0.4 / (1 * 0.4), 2, 1e-12))
check("第2章 1 × 0.03² + 4 × 0.02² = 0.0025、長さ 0.05 m", near(0.03**2 + 4 * 0.02**2, 0.0025, 1e-15) and near(math.sqrt(0.0025), 0.05, 1e-12))
exact = math.sqrt(4 + 2.03**2 - 2 * 2 * 2.03 * math.cos(0.02))
check(f"第2章 実際の2点の距離 {exact:.4f} m とも、1% より小さい差で合う（小さく動いたとき）", abs(exact - 0.05) / 0.05 < 0.01)
gE = E.T * E
check("第2章 ななめの網の表 (1, 1; 1, 2)：横1つの長さ 1、ななめ1つの長さ √2", gE == sp.Matrix([[1, 1], [1, 2]]))
check("第2章 1 × 1² + 2 × 2² = 9、ななめの欄の分 2 × 1 × (1 × 2) = 4、合わせて 13 = 3² + 2²", 1 + 8 == 9 and 2 * 1 * 2 == 4 and (Vn.T * gE * Vn)[0] == 13 == 9 + 4)
check("第2章 時空の表は時間の欄だけ −1（−5² + 3² = −16。読み物 第30巻のランプの矢印）", -25 + 9 == -16)
Cs = 2 * sp.pi * a * sp.sin(rho / a)
check("第2章 赤道まで：ひも πa/2、周 2πa、割ると 4（平面は 2π = 6.28）", zero(Cs.subs(rho, sp.pi * a / 2) / (sp.pi * a / 2) - 4) and round(2 * pi, 2) == 6.28)
check("図2.2 赤道よりのばすと周は縮み、南極（ρ = πa）で0", zero(Cs.subs(rho, sp.pi * a)) and sp.sin(2) < 1)
check("第2章 式3：2πa sin(ρ/a) = 2πρ(1 − ρ²/(6a²) + …)", zero(sp.series(Cs, rho, 0, 5).removeO() - sp.expand(2 * sp.pi * rho * (1 - rho**2 / (6 * a**2)))))
Re = 6371.0
C1 = 2 * pi * Re * math.sin(1000 / Re)
check(f"第2章 地表 1000 km の円の周 {C1:.1f} km（6257）、平面 {2 * pi * 1000:.1f} km（6283）、差 26 km", round(C1) == 6257 and round(2 * pi * 1000) == 6283 and round(2 * pi * 1000 - C1) == 26)
d = 26 / 6283
check(f"第2章 割合 {d:.4f}（約 0.0041）、a = 1000/√(6 × 0.0041) = {1000 / math.sqrt(6 * 0.0041):.0f} km（およそ 6400）", round(d, 4) == 0.0041 and abs(1000 / math.sqrt(6 * 0.0041) - 6400) < 50)
check("図2.2 平面の円の半径は、球の半径 × π/2（同じ長さのひも）", near(1.35 * pi / 2, 2.1206, 1e-3))
g_cyl = sp.diag(a**2, 1)
w = sp.symbols("w")
Rc = sp.Matrix([a * sp.sin(w / a), z, a * sp.cos(w / a)])
Jc = Rc.jacobian([w, z])
check("第2章 円柱：面に沿った長さ w と高さ z で ds² = dw² + dz²（平らな紙と同じ）", sp.simplify(Jc.T * Jc) == sp.eye(2))
check("図2.3 円の半径 1.1 は、裏側までの距離 πb = 3.14 より小さい（円柱の手前 90° の中 1.57 にも入る）", 1.1 < pi / 2 < pi)

# ── 第3章 ─────────────────────────────────────────
Vr, Vp = list(sp.simplify(Jp.inv() * sp.Matrix([1, 0])))
check("第3章 東向き1の風の数字は (cos φ, −sin φ / r)", zero(Vr - sp.cos(ph)) and zero(Vp + sp.sin(ph) / r))
at = lambda R0, P0: (sp.simplify(Vr.subs({r: R0, ph: P0})), sp.simplify(Vp.subs({r: R0, ph: P0})))
check("図3.1 東 2 m (1, 0)、北 2 m (0, −1/2)、北 1 m (0, −1)、西 2 m (−1, 0)",
      at(2, 0) == (1, 0) and at(2, sp.pi / 2) == (0, -sp.Rational(1, 2)) and at(1, sp.pi / 2) == (0, -1) and at(2, sp.pi) == (-1, 0))
v1 = (math.cos(0.1), -math.sin(0.1) / 2)
check(f"第3章 東 2 m から 0.1 rad 動くと、数字は ({v1[0]:.3f}, {v1[1]:.4f})：横は約 −0.05、外への変化 {v1[0] - 1:.3f} はずっと小さい", near(v1[1], -0.05, 1e-3) and abs(v1[0] - 1) < 0.006)
de = (math.cos(0.1) - 1, math.sin(0.1))
check(f"第3章 外への基準の矢印の先のずれ {math.hypot(*de):.3f}（横へ約 0.1）、横への矢印（長さ 2）の 0.05 個分", near(math.hypot(*de), 0.1, 1e-3) and near(de[1] / 2, 0.05, 1e-3))
G = gamma(g_pol, [r, ph])
check("第3章 Γ^φ_{φr} = 1/r（r = 2 で 1/2）、Γ^r_{φφ} = −r", zero(G[1][1][0] - 1 / r) and G[1][1][0].subs(r, 2) == sp.Rational(1, 2) and zero(G[0][1][1] + r))
Vv = [Vr, Vp]
XX = [r, ph]
check("第3章 式4：風の共変微分は、4つの成分とも0", all(zero(sp.diff(Vv[k], XX[j]) + sum(G[k][j][i] * Vv[i] for i in range(2))) for j in range(2) for k in range(2)))
check("第3章 基準の矢印の長さ：外へ 1、横へ r。表の数はその2乗", zero(Jp[:, 0].norm()**2 - 1) and zero(sp.simplify(Jp[:, 1].dot(Jp[:, 1])) - r**2))
check("第3章 横への矢印の長さが外へのびる割合 ∂_r|e_φ| = 1 は、となりの e_r が 1 rad あたり開く割合 |∂_φ e_r| と同じ", sp.simplify(sp.diff(Jp[:, 1], r) - Jp[:, 0].diff(ph)) == sp.zeros(2, 1))
check("第3章 真四角の網では Γ が全部0（平らな野原でも、網しだい）", all(v == 0 for l in gamma(sp.eye(2), [x, y]) for m in l for v in m))
check("図3.2 半径1：1 × 2π、半径2：(1/2) × 4π、どちらも 2π", near(1 * 2 * pi, 0.5 * 4 * pi, 1e-12))
sg = sp.sqrt(sp.det(g_pol))
check("第3章 √g = r（丸い網の区画の広さ）、r × (1/r) = 1 で変化は0", zero(sg - r) and zero(sp.diff(sg * (1 / r), r) / sg))
check("第3章 数字だけを微分すると −1/r² で0にならない", zero(sp.diff(1 / r, r) + 1 / r**2))
F1, F2 = sp.Function("F1")(r, ph), sp.Function("F2")(r, ph)
FF = [F1, F2]
lhs = sum(sp.diff(FF[i], XX[i]) + sum(G[i][i][k] * FF[k] for k in range(2)) for i in range(2))
rhs = sum(sp.diff(sg * FF[i], XX[i]) for i in range(2)) / sg
check("第3章 式5：共変微分を縮約したものと、区画の広さで書いた発散は同じ", zero(lhs - rhs))

# ── 第4章 ─────────────────────────────────────────
L1, L2 = pi * Re * math.cos(math.radians(60)), Re * math.radians(60)
check(f"第4章 北緯60°の2つの町：緯線 {L1:.0f} km（約1万）、北極を越える道 {L2:.0f} km（約 6700）、比 {L2 / L1:.3f}（3分の2）", abs(L1 - 10000) < 50 and abs(L2 - 6700) < 50 and near(L2 / L1, 2 / 3, 1e-9))
g_s = sp.diag(a**2, a**2 * sp.sin(th)**2)
Gs = gamma(g_s, [th, ph])
check("第4章 球面の Γ^θ_{φφ} = −sinθ cosθ、Γ^φ_{θφ} = cosθ/sinθ", zero(Gs[0][1][1] + sp.sin(th) * sp.cos(th)) and zero(Gs[1][0][1] - sp.cos(th) / sp.sin(th)))
geo_eq = lambda th0: sp.simplify(Gs[0][1][1].subs(th, th0) / (a * sp.sin(th0))**2)
check("第4章 式6：赤道は測地線（θ の式が0）、緯線（θ = 30°、60°）は0でない", geo_eq(sp.pi / 2) == 0 and geo_eq(sp.pi / 6) != 0 and geo_eq(sp.pi / 3) != 0)
check("第4章 緯線を東へ進むと、まっすぐ進むより北（左）へ曲がる：a^θ = −sinθ cosθ φ'² < 0（北半球）", Gs[0][1][1].subs(th, sp.pi / 6) < 0)
lon = lambda q: (-math.sin(q), math.cos(q))
check("第4章 北極から 10 m の円を東へ：1周は約 63 m の円（平らとみなす）", near(2 * pi * 10, 62.8, 0.1))
# 円すい：開く角 = 緯線の長さ ÷ 頂点までの長さ
slant = a * sp.cos(lam) / sp.sin(lam)
check("第4章 円すいの開く角 = 2πa cosλ ÷ (a cosλ/sinλ) = 2π sinλ、北緯30°で π（180°）", zero(2 * sp.pi * a * sp.cos(lam) / slant - 2 * sp.pi * sp.sin(lam)) and near(360 * math.sin(math.radians(30)), 180, 1e-9))
# 平行移動を数値で解く（本編 第6節 ステップ3の方程式。u：南向き、w：東向き）


def carry(latdeg, u0, w0, n=20000):
    c0 = math.sin(math.radians(latdeg))
    u, wv = u0, w0
    h = 2 * pi / n
    for _ in range(n):
        k1 = (c0 * wv, -c0 * u)
        k2 = (c0 * (wv + h / 2 * k1[1]), -c0 * (u + h / 2 * k1[0]))
        k3 = (c0 * (wv + h / 2 * k2[1]), -c0 * (u + h / 2 * k2[0]))
        k4 = (c0 * (wv + h * k3[1]), -c0 * (u + h * k3[0]))
        u += h / 6 * (k1[0] + 2 * k2[0] + 2 * k3[0] + k4[0])
        wv += h / 6 * (k1[1] + 2 * k2[1] + 2 * k3[1] + k4[1])
    return u, wv


uN, wN = carry(30, -1, 0)
check(f"第4章 北緯30°で北向き (南 −1, 東 0) の矢印を1周：(南 {uN:.3f}, 東 {wN:.3f}) で南向き", near(uN, 1, 1e-6) and near(wN, 0, 1e-6))
uh, wh = -math.cos(pi / 2), math.sin(pi / 2)
check("図4.3 半分（開いた扇形で 90°）では東向き：u = −cos(φ/2)、w = sin(φ/2) で φ = π", near(uh, 0, 1e-9) and near(wh, 1, 1e-9))
check("図4.3 紙の上で左向きの矢印：出発（右端）は頂点の向き＝北、てっぺんでは東、1周後（左端）は頂点と逆＝南",
      all(near(c1, c2, 1e-9) for c1, c2 in zip(
          [(-1) * (-math.cos(q)) for q in (0, pi / 2, pi)] + [(-1) * (-math.sin(q)) for q in (0, pi / 2, pi)], [1, 0, -1, 0, 1, 0])))
F35 = 360 * math.sin(math.radians(35))
check(f"第4章 北緯35°：1日に {F35:.1f}°（約 206°）、1時間に {F35 / 24:.2f}°（約 8.6°）", round(F35) == 206 and round(F35 / 24, 1) == 8.6)
dl = sp.symbols("delta", real=True)
bump = sp.sqrt(1 + (dl * sp.pi * sp.cos(sp.pi * x))**2)
check("第4章 停留：直線の道を δ だけふくらませた長さの変化に、δ の1次の項はない", zero(sp.diff(bump, dl).subs(dl, 0)))

# ── 第5章 ─────────────────────────────────────────
area = 4 * sp.pi * a**2 / 8
check("第5章 三角形の面積は球面の 1/8 で πa²/2、1/a² をかけて π/2（90°）", zero(area - sp.pi * a**2 / 2) and zero(area / a**2 - sp.pi / 2))
check("第5章 角の和 270°、180° からの余り 90°", 90 * 3 == 270 and 270 - 180 == 90)
N_, A_, B_ = (0, 0, 1), (math.cos(math.radians(225)), math.sin(math.radians(225)), 0), (math.cos(math.radians(315)), math.sin(math.radians(315)), 0)


def rot(v, ax, q):
    c0, s0 = math.cos(q), math.sin(q)
    cr = (ax[1] * v[2] - ax[2] * v[1], ax[2] * v[0] - ax[0] * v[2], ax[0] * v[1] - ax[1] * v[0])
    dt = sum(p * q_ for p, q_ in zip(ax, v))
    return tuple(v[i] * c0 + cr[i] * s0 + ax[i] * dt * (1 - c0) for i in range(3))


cross = lambda p, q_: (p[1] * q_[2] - p[2] * q_[1], p[2] * q_[0] - p[0] * q_[2], p[0] * q_[1] - p[1] * q_[0])
v = A_
for p, q_ in ((N_, A_), (A_, B_), (B_, N_)):
    v = rot(v, cross(p, q_), pi / 2)
check("図5.1 A の向きの矢印を N→A→B→N と運ぶと、B の向きで戻る（外から見て左まわりに 90°）", all(near(v[i], B_[i], 1e-9) for i in range(3)) and near(cross(A_, B_)[2], 1, 1e-9))
check("第5章 緯線：左まわりの 360°(1 − sinλ) = 北側の面積 2πa²(1 − sinλ) × 1/a²。35°で約 154°、時計回りの約 206° と足して 360°", round(360 * (1 - math.sin(math.radians(35)))) == 154 and int(360 * math.sin(math.radians(35))) == 206 and zero(2 * sp.pi * a**2 * (1 - sp.sin(lam)) / a**2 + 2 * sp.pi * sp.sin(lam) - 2 * sp.pi))
check("第5章 北緯30°より北の面積 2πa²(1 − sin30°) = πa²、1/a² をかけて π（180°）", zero(2 * sp.pi * a**2 * (1 - sp.sin(sp.pi / 6)) - sp.pi * a**2))
sq = 1000**2 / Re**2 * 180 / pi
check(f"第5章 1辺 1000 km の四角（面積約 100万 km²）で {sq:.2f}°（およそ 1.4°）", round(sq, 1) == 1.4)
Rs = riemann(Gs, [th, ph])
Kval = sp.simplify(g_s[0, 0] * Rs[0, 1, 0, 1] / sp.det(g_s))
check("第5章 球面の K = R_{θφθφ}/g = 1/a²", zero(Kval - 1 / a**2))
check("第5章 平面の丸い網と円柱では、曲率テンソルは全部0", all(q == 0 for q in riemann(G, [r, ph]).values()) and all(q == 0 for q in riemann(gamma(g_cyl, [ph, z]), [ph, z]).values()))
ev, et = 0.02, 0.02
# 式7：小さな四角（θ、φ の順）を数値で1周して、−R V ε η とくらべる


def leg(V0, th0, dth, dph, n=400):
    V1 = list(V0)
    tq = th0
    for _ in range(n):
        def dV(vv, q):
            return (math.sin(q) * math.cos(q) * dph / n * vv[1], -(math.cos(q) / math.sin(q)) * (dth / n * vv[1] + dph / n * vv[0]))
        k1 = dV(V1, tq)
        mid = [V1[0] + k1[0] / 2, V1[1] + k1[1] / 2]
        k2 = dV(mid, tq + dth / n / 2)
        V1 = [V1[0] + k2[0], V1[1] + k2[1]]
        tq += dth / n
    return V1, tq


V0 = [0.0, 1.0]
V1, tq = leg(V0, 1.0, ev, 0)
V1, tq = leg(V1, tq, 0, et)
V1, tq = leg(V1, tq, -ev, 0)
V1, tq = leg(V1, tq, 0, -et)
pred = -math.sin(1.0)**2 * ev * et
check(f"第5章 式7：四角を1周したずれ δV^θ = {V1[0]:.3e}、−R^θ_φθφ V^φ εη = {pred:.3e}（3% より小さい差）", abs(V1[0] - pred) / abs(pred) < 0.03)
check("図5.3 ひもの長さ a の円の周 ÷ a：球面 2π sin1 = 5.29、平面 6.28、負の面 2π sinh1 = 7.38", [round(2 * pi * q, 2) for q in (math.sin(1), 1, math.sinh(1))] == [5.29, 6.28, 7.38])
Gh = gamma(sp.diag(1, a**2 * sp.sinh(r / a)**2), [r, ph])
Rh = riemann(Gh, [r, ph])
check("図5.3 周が 2πa sinh(ρ/a) になる面の K は、どこでも −1/a²", zero(sp.simplify(Rh[0, 1, 0, 1] / (a**2 * sp.sinh(r / a)**2)) + 1 / a**2))
hs = (y**2 - x**2) / (2 * a)
check("図5.3 くらの形 z = (y² − x²)/(2a) のまん中の K = −1/a²", zero(sp.diff(hs, x, 2) * sp.diff(hs, y, 2) - sp.diff(hs, x, y)**2 + 1 / a**2))
check("図5.3 円柱の円（ρ = a）は手前の 90° の中（1 rad < π/2）", 1 < pi / 2)

# ── 第6章 ─────────────────────────────────────────
cnt = lambda n: n * n * (n * n - 1) // 12
check("第6章 本当に別の数：面 1、3次元 6、4次元 20。リッチは4次元で 10、3次元で 6", [cnt(n) for n in (2, 3, 4)] == [1, 6, 20] and 4 * 5 // 2 == 10 and 3 * 4 // 2 == 6)
X3 = [th, ph, z]
g3 = sp.diag(1, sp.sin(th)**2, 1)           # 半径1の球面 × 高さ
G3 = gamma(g3, X3)
R3 = riemann(G3, X3)
low = lambda i, j, k, l: g3[i, i] * R3[i, j, k, l]
sec = lambda i, j: sp.simplify(low(i, j, i, j) / (g3[i, i] * g3[j, j]))
check("図6.1 床の曲がり 1、縦の2枚の面の曲がり 0、0", (sec(0, 1), sec(0, 2), sec(1, 2)) == (1, 0, 0))
Ric = sp.Matrix(3, 3, lambda j, l: sp.simplify(sum(R3[i, j, i, l] for i in range(3))))
Rn = [sp.simplify(Ric[i, i] / g3[i, i]) for i in range(3)]
Sc = sum(Rn)
check("第6章 式9：リッチの対角は 1, 1, 0（ほかは0）、スカラー曲率 2。面の曲がりの和とも同じ", Rn == [1, 1, 0] and Ric.is_diagonal() and Sc == 2 and [sec(0, 1) + sec(0, 2), sec(0, 1) + sec(1, 2), sec(0, 2) + sec(1, 2)] == Rn)
check("第6章 大円を上へのばした面（円柱）は平ら：ds² = dw² + dz²", all(q == 0 for q in riemann(gamma(sp.diag(1, 1), [w, z]), [w, z]).values()))
drop = lambda km: Re * 1000 * (1 - math.cos(km / Re))
check(f"第6章 板からの下がり：1 km で {drop(1) * 100:.1f} cm（約 8 cm）、10 km で {drop(10):.2f} m（約 8 m）、100倍", round(drop(1) * 100) == 8 and round(drop(10)) == 8 and near(drop(10) / drop(1), 100, 0.1))
af = 3.4
dev = [math.hypot(k * 0.95 - af * math.sin(k * 0.95 / af), af * (1 - math.cos(k * 0.95 / af))) for k in (1, 2, 3)]
check(f"図6.2 赤い線の長さの比 1 : {dev[1] / dev[0]:.2f} : {dev[2] / dev[0]:.2f}（およそ 1、4、9）", near(dev[1] / dev[0], 4, 0.1) and near(dev[2] / dev[0], 9, 0.3))
# 局所的に平らな座標：赤道の点では、θ、φ のままで計量が単位行列（a = 1）、1階微分が0、2階微分は0でない
g1 = g_s.subs(a, 1)
check("第6章 赤道の点では、球面の表は真四角の網と同じで、1階の変化は0、2階の変化は0でない（Γ = 0、K = 1）",
      g1.subs(th, sp.pi / 2) == sp.eye(2) and sp.diff(g1, th).subs(th, sp.pi / 2) == sp.zeros(2) and sp.diff(g1, th, 2).subs(th, sp.pi / 2) != sp.zeros(2)
      and all(sp.simplify(q.subs(th, sp.pi / 2)) == 0 for l in Gs for m in l for q in m))
# 立方体：6枚の面を外から見て左まわりに回ると、12本の辺が2回ずつ、逆向きに通る
faces = []
for ax in range(3):
    u, w_ = [(1, 2), (2, 0), (0, 1)][ax]
    for side in (0, 1):
        q = [(0, 0), (1, 0), (1, 1), (0, 1)]
        if side == 0:
            q = q[::-1]
        pts = []
        for p0, p1 in q:
            c = [0, 0, 0]
            c[ax], c[u], c[w_] = side, p0, p1
            pts.append(tuple(c))
        faces.append(pts)
edges = {}
for f_ in faces:
    for p, q_ in zip(f_, f_[1:] + f_[:1]):
        edges[(p, q_)] = edges.get((p, q_), 0) + 1
check("第6章 円柱（半径1）も板からは距離の2乗で離れる（2倍で約4倍）が、曲率テンソルは0", near((1 - math.cos(0.2)) / (1 - math.cos(0.1)), 4, 0.02) and all(v == 0 for v in riemann(gamma(sp.diag(1, 1), [w, z]), [w, z]).values()))
check("図6.3 6枚の面で、12本の辺をどれも逆向きに1回ずつ通る", len(edges) == 24 and all(c == 1 and (q_, p) in edges for (p, q_), c in edges.items()))
# ビアンキの恒等式と、縮約した式を、ふつうの（対角でない場所で変わる）計量で確かめる


def nabla_R(R, G_, X_):
    n = len(X_)
    out = {}
    for m, i, j, k, l in itertools.product(range(n), repeat=5):
        e = sp.diff(R[i, j, k, l], X_[m])
        for q in range(n):
            e += G_[i][m][q] * R[q, j, k, l] - G_[q][m][j] * R[i, q, k, l] - G_[q][m][k] * R[i, j, q, l] - G_[q][m][l] * R[i, j, k, q]
        out[m, i, j, k, l] = e
    return out


Xg = [x, y, z]
gg = sp.diag(1 + y**2, 1 + x * z, 1 + x**2)
Gg = gamma(gg, Xg)
Rg = riemann(Gg, Xg)
nR = nabla_R(Rg, Gg, Xg)
pt = {x: sp.Rational(3, 10), y: sp.Rational(7, 10), z: sp.Rational(1, 2)}
Gn = sp.lambdify(Xg, Gg, "math")


def move(pts, V):
    """折れ線 pts に沿って、矢印 V を平行移動する（ルンゲ-クッタ法）"""
    for p_, q_ in zip(pts, pts[1:]):
        d_ = [b_ - a_ for a_, b_ in zip(p_, q_)]
        def sl(t_, V_):
            g_ = Gn(*[a_ + t_ * e_ for a_, e_ in zip(p_, d_)])
            return [-sum(g_[k_][i_][j_] * d_[i_] * V_[j_] for i_ in range(3) for j_ in range(3)) for k_ in range(3)]
        for m_ in range(4):
            k1 = sl(m_ / 4, V)
            k2 = sl(m_ / 4 + 1 / 8, [v_ + k_ / 8 for v_, k_ in zip(V, k1)])
            k3 = sl(m_ / 4 + 1 / 8, [v_ + k_ / 8 for v_, k_ in zip(V, k2)])
            k4 = sl(m_ / 4 + 1 / 4, [v_ + k_ / 4 for v_, k_ in zip(V, k3)])
            V = [v_ + (a_ + 2 * b_ + 2 * c_ + e_) / 24 for v_, a_, b_, c_, e_ in zip(V, k1, k2, k3, k4)]
    return V


def cube6(e):
    """一辺 e の立方体の6枚の面で、かどへ持ち帰ったずれ。(向かい合う2枚の和, 6枚の和) を体積で割った大きさ"""
    O_, V0, pair, tot = [0.3, 0.7, 0.5], [0.4, -0.7, 0.6], 0, [0, 0, 0]
    for m_ in range(3):
        two = [0, 0, 0]
        for side in (0, 1):
            a_, b_ = ((m_ + 1) % 3, (m_ + 2) % 3) if side else ((m_ + 2) % 3, (m_ + 1) % 3)
            at_ = lambda *ax: [O_[i_] + e * ax.count(i_) for i_ in range(3)]  # noqa: E731
            s_ = (m_,) * side
            back = move([O_, at_(*s_), at_(*s_, a_), at_(*s_, a_, b_), at_(*s_, b_), at_(*s_), O_], V0)
            two = [u_ + (v_ - w_) / e**3 for u_, v_, w_ in zip(two, back, V0)]
        pair, tot = max(pair, max(map(abs, two))), [u_ + v_ for u_, v_ in zip(tot, two)]
    return pair, max(map(abs, tot))


(pr1, s1), (pr2, s2) = cube6(0.05), cube6(0.025)
check(f"図6.3 立方体を縮めると、2枚の組の和÷体積は残り（{pr1:.2f}, {pr2:.2f}）、6枚の和÷体積は0へ近づく（{s1:.3f}, {s2:.3f}）", pr2 > 0.1 and s2 < 0.6 * s1 and s2 < 0.1 * pr2)
bi = max(abs(sp.N((nR[m, i, j, k, l] + nR[k, i, j, l, m] + nR[l, i, j, m, k]).subs(pt))) for m, i, j, k, l in itertools.product(range(3), repeat=5))
big = max(abs(sp.N(q.subs(pt))) for q in nR.values())
check(f"第6章 式10 ビアンキの恒等式：場所で変わる計量で、3つの和の最大は {float(bi):.1e}（1つの項の最大は {float(big):.2f}）", bi < 1e-9 and big > 1e-2)
gig = gg.inv()
Rl = sp.Matrix(3, 3, lambda j, l: sum(Rg[i, j, i, l] for i in range(3)))
Rsc = sum(gig[j, j] * Rl[j, j] for j in range(3))
up = lambda M: gig * M * gig


def div2(M):
    out = []
    for j in range(3):
        e = 0
        for i in range(3):
            e += sp.diff(M[i, j], Xg[i]) + sum(Gg[i][i][q] * M[q, j] + Gg[j][i][q] * M[i, q] for q in range(3))
        out.append(abs(float(sp.N(e.subs(pt)))))
    return max(out)


d1, d0 = div2(up(Rl) - gig * Rsc / 2), div2(up(Rl))
check(f"第6章 式11：R^ij − (1/2) g^ij R の発散 {d1:.1e}、リッチだけの発散 {d0:.2f}（0でない。半分を引いて、はじめて0）", d1 < 1e-9 and d0 > 1e-2)
RicS = sp.Matrix(2, 2, lambda j, l: sp.simplify(sum(Rs[i, j, i, l] for i in range(2))))
ScS = sp.simplify(sum(RicS[i, i] / g_s[i, i] for i in range(2)))
check("第6章 面の上では、リッチ = K g、スカラー曲率 2K なので、かっこの中がはじめから0", all(zero(RicS[i, i] - g_s[i, i] / a**2) for i in range(2)) and zero(ScS - 2 / a**2) and all(zero(RicS[i, i] - g_s[i, i] * ScS / 2) for i in range(2)))
# 4次元でリッチが0でも曲率が0でない例（シュヴァルツシルトの計量。本文では名前を出さない）
tt, M_ = sp.symbols("tt M", positive=True)
X4 = [tt, r, th, ph]
h4 = 1 - 2 * M_ / r
g4 = sp.diag(-h4, 1 / h4, r**2, r**2 * sp.sin(th)**2)
R4 = riemann(gamma(g4, X4), X4)
check("第6章 4次元では、リッチが全部0でも、曲率テンソルが0でない空間がある", all(zero(sum(R4[i, j, i, l] for i in range(4))) for j in range(4) for l in range(4)) and any(not zero(q) for q in R4.values()))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
