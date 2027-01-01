#!/usr/bin/env python3
"""読み物 第8巻「線形代数Ⅰ」の検算。本文の式と数値、囲みの中の数値、図の曲線のもとの式と図に書いた数を、
本文とは独立に SymPy と数値で確かめる。図の式は readers/r08/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r08/checks/check_r08.py   （各行が OK なら合格）"""
import math
import pathlib
import re
import sys

import sympy as sp

M, R, I_ = sp.Matrix, sp.Rational, sp.I
x, t, L, m, k, th, al, be = sp.symbols("x t L m k theta alpha beta", positive=True)
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(e):
    if isinstance(e, sp.MatrixBase):
        return all(zero(v) for v in e)
    return sp.simplify(sp.expand(sp.expand_trig(sp.sympify(e)))) == 0


def close(a, b, tol):
    return abs(float(a) - float(b)) < tol


HERE = pathlib.Path(__file__).resolve().parent.parent
FIG = (HERE / "figs.typ").read_text()
TXT = {f.stem: f.read_text() for f in HERE.glob("*.typ")}


def says(stem, *ss):
    """その文（数）が、いまの原稿にあるか。原稿を直したときに、検算とずれないようにする。"""
    return all(s in TXT[stem] for s in ss)


# ── 見取り図 ─────────────────────────────────────────
tags = sorted({int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", FIG)})
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5])

# ── 第1章 ─────────────────────────────────────────
A1 = M([[1, 1], [0, 4]])
b1 = M([800, 1000])
check("第1章 板：力の和 200 + 600 = 800 N、左端のまわりのトルク 200×2.0 + 600×1.0 = 1000 N·m", 200 + 600 == 800 and 200 * 2 + 600 * 1 == 1000)
check("第1章 板の重さは長さ 4.0 m のまん中 2.0 m にはたらく", 4.0 / 2 == 2.0)
s1 = M([[1, 1, 800], [0, 1, 250]])
s2 = M([[1, 0, 550], [0, 1, 250]])
aug = A1.row_join(b1)
st1 = aug.copy(); st1[1, :] = st1[1, :] / 4
st2 = st1.copy(); st2[0, :] = st2[0, :] - st2[1, :]
check("第1章 掃き出し：2行目を 4.0 で割る → 1行目から2行目を引く", st1 == s1 and st2 == s2)
check("第1章 答え F1 = 550 N、F2 = 250 N（もとの式を満たす。人に近い左が大きい）", A1 * M([550, 250]) == b1 and 550 > 250)
check("第1章 原稿の数：800、1000、550、250", says("ch1", "mat(1, 1, 800; 0, 4.0, 1000", "mat(1, 0, 550; 0, 1, 250"))
buy = lambda c: M([[1, 1, 200], [2, 2, c]])
check("第1章 買い物：同じ値段なら 100 円ずつ", M([[1, 1], [1, -1]]).solve(M([200, 0])) == M([100, 100]))
check("第1章 買い物：150 円と 50 円は「1個ずつで 200 円」「2個ずつで 400 円」の両方に合う", 150 + 50 == 200 and 2 * 150 + 2 * 50 == 400)
check("第1章 「2個ずつ」の行 − 2 ×「1個ずつ」の行：400 円なら 0 = 0、500 円なら 0 = 100",
      list(buy(400)[1, :] - 2 * buy(400)[0, :]) == [0, 0, 0] and list(buy(500)[1, :] - 2 * buy(500)[0, :]) == [0, 0, 100])
check("第1章 500 円のときは解なし、400 円のときは無数（未知数2つに階数1）", buy(500)[:, :2].rank() < buy(500).rank() and buy(400)[:, :2].rank() == buy(400).rank() == 1)
check("図1.2 直線：x + y = 2 と x = y は (1, 1) で交わる。x + y = 2.5 は平行（単位 100 円：500 円 ÷ 2 = 2.5）", 1 + 1 == 2 and 500 / 2 / 100 == 2.5)
u_, v_ = sp.symbols("u v", real=True)
check("第1章 2乗のある連立方程式（円と直線）なら、答えが2つのこともある。3通りは連立1次方程式のときだけ", len(sp.solve([u_**2 + v_**2 - 2, u_ - v_], [u_, v_])) == 2 and says("ch1", "#gist[連立1次方程式の答えは"))
a_, b_, p_, F1, F2, F3, W = sp.symbols("a b p F1 F2 F3 W")
force = F1 + F2 + F3 - W
torque0 = a_ * F2 + b_ * F3 - 2 * W           # 左端のまわり（支点は 0、a、b。重さは 2 のところ）
torquep = -p_ * F1 + (a_ - p_) * F2 + (b_ - p_) * F3 - (2 - p_) * W
check("第1章 誤解：3つの支点の板で、点 p のまわりのトルクの式は、はじめの2本から作れる（トルク(p) = トルク(0) − p × 力の和）", zero(torquep - (torque0 - p_ * force)))
A2 = M([[2, 1], [R(1, 2), R(3, 2)]])
ex, ey = M([1, 0]), M([0, 1])
check("第1章 図1.3の表：e_x → (2, 0.5)、e_y → (1, 1.5)（1列目と2列目）", A2 * ex == M([2, R(1, 2)]) and A2 * ey == M([1, R(3, 2)]))
check("第1章 (2, 1) → (5, 2.5) = 2(2, 0.5) + (1, 1.5)", A2 * M([2, 1]) == M([5, R(5, 2)]) == 2 * A2 * ex + A2 * ey)
aa = sp.symbols("a11 a12 a21 a22")
G = M([[aa[0], aa[1]], [aa[2], aa[3]]])
u, v = sp.symbols("u v")
check("第1章 Ax = x(A e_x) + y(A e_y)（文字のまま）", zero(G * M([u, v]) - (u * G * ex + v * G * ey)))
check("図1.3 figs.typ の行列が本文と同じ", "#let A13 = ((2, 1), (0.5, 1.5))" in FIG)
S, Q90 = M([[2, 0], [0, 1]]), M([[0, -1], [1, 0]])
check("図1.4 上の段：(1, 0) → (2, 0) → (0, 2)", S * ex == M([2, 0]) and Q90 * S * ex == M([0, 2]))
check("図1.4 下の段：(1, 0) → (0, 1) → (0, 1)", Q90 * ex == ey and S * Q90 * ex == ey)
check("図1.4 2つの順番で別の表になる", Q90 * S != S * Q90)
check("図1.4 figs.typ の S14・R14 は S と R(90°)", "#let S14(p) = (2 * p.at(0), p.at(1))" in FIG and "#let R14(p) = (-p.at(1), p.at(0))" in FIG)
rot = lambda a: M([[sp.cos(a), -sp.sin(a)], [sp.sin(a), sp.cos(a)]])
check("第1章 R(90°)：1列目 (0, 1)、2列目 (−1, 0)、1行目 0, −1、2行目 1, 0", rot(sp.pi / 2) == Q90 and list(Q90[0, :]) == [0, -1] and list(Q90[1, :]) == [1, 0])
check("第1章 転置：1列目 (0, −1)、2列目 (1, 0)（時計回りに 90°）", Q90.T[:, 0] == M([0, -1]) and Q90.T[:, 1] == M([1, 0]) and Q90.T == rot(-sp.pi / 2))
check("第1章 どの角でも R(θ)^T = R(−θ)、R(θ)^T R(θ) = I", zero(rot(th).T - rot(-th)) and zero(rot(th).T * rot(th) - sp.eye(2)))

# ── 第2章 ─────────────────────────────────────────
f21 = lambda q: math.sin(math.pi * q)
g21 = lambda q: 0.5 * math.sin(2 * math.pi * q)
check("図2.1 L/4 での高さ 0.71、0.50、和 1.21", close(f21(0.25), 0.71, 5e-3) and close(g21(0.25), 0.50, 1e-9) and close(f21(0.25) + g21(0.25), 1.21, 5e-3))
check("図2.1 両端の高さは0", all(close(h(e), 0, 1e-12) for h in (f21, g21) for e in (0, 1)))
check("第2章 両端の高さが1の形を2つ足すと、両端は2", 1 + 1 == 2)
check("第2章 (1, 1, 0) は、はじめの2本の和。3本の張る空間は2次元で、(0, 0, 1) は入らない",
      M([1, 0, 0]) + M([0, 1, 0]) == M([1, 1, 0]) and M([[1, 0, 1], [0, 1, 1], [0, 0, 0]]).rank() == 2 and M([[1, 0, 1, 0], [0, 1, 1, 0], [0, 0, 0, 1]]).rank() == 3)
check("第2章 どの2本も平行ではない", all(M.hstack(M(p), M(q)).rank() == 2 for p, q in (((1, 0, 0), (0, 1, 0)), ((1, 0, 0), (1, 1, 0)), ((0, 1, 0), (1, 1, 0)))))
check("第2章 3本目を (0, 0, 1) にすると基底", sp.eye(3).det() == 1)
P = M([[1, 1], [1, -1]])
check("第2章 c1 + c2 = 3、c1 − c2 = 1 → 2c1 = 4、(2, 1)", P.solve(M([3, 1])) == M([2, 1]) and 2 * M([1, 1]) + M([1, -1]) == M([3, 1]))
w = sp.symbols("omega", positive=True)
C1, C2 = sp.symbols("C1 C2")
sol = C1 * sp.cos(w * t) + C2 * sp.sin(w * t)
check("第2章 単振動の方程式の解は、足しても数倍しても解", zero(sp.diff(sol, t, 2) + w**2 * sol))

# ── 第3章 ─────────────────────────────────────────
check("第3章 囲む長方形 3 × 2 = 6、はみ出した分 2×0.5 + 2×0.75 + 2×0.5 = 3.5、残り 2.5", (2 + 1) * (0.5 + 1.5) == 6 and 2 * (2 * 0.5 / 2) + 2 * (1 * 1.5 / 2) + 2 * (1 * 0.5) == 3.5 and 6 - 3.5 == 2.5)
g = (aa[0] + aa[1]) * (aa[2] + aa[3]) - aa[0] * aa[2] - aa[1] * aa[3] - 2 * aa[1] * aa[2]
check("第3章 同じ引き算を文字で行うと a11 a22 − a12 a21", zero(g - (aa[0] * aa[3] - aa[1] * aa[2])) and zero(G.det() - (aa[0] * aa[3] - aa[1] * aa[2])))
check("第3章 図1.3の表の行列式 2×1.5 − 1×0.5 = 2.5", A2.det() == R(5, 2))
# 図3.1 の楕円の面積（多角形で数える）
pts = [A2 * M([-1 + sp.Float(0.5) * math.cos(2 * math.pi * j / 720), sp.Float(0.5) + 0.5 * math.sin(2 * math.pi * j / 720)]) for j in range(720)]
area = abs(sum(float(pts[j][0] * pts[(j + 1) % 720][1] - pts[(j + 1) % 720][0] * pts[j][1]) for j in range(720))) / 2
check("図3.1 円（半径 0.5）の行き先の面積は、もとの 2.5 倍", close(area / (math.pi * 0.25), 2.5, 1e-3))
F = M([[1, 0], [0, -1]])
check("第3章 上下の裏返し：行列式 1×(−1) − 0×0 = −1", F.det() == -1 and F * ey == M([0, -1]))
B = M(2, 2, sp.symbols("b11 b12 b21 b22"))
check("第3章 det(AB) = det A det B（文字のまま）、2.5 × 2 = 5", zero((G * B).det() - G.det() * B.det()) and 2.5 * 2 == 5)
check("第3章 誤解：表を2倍すると、2行2列で4倍、3行3列で8倍", zero((2 * G).det() - 4 * G.det()) and (2 * sp.eye(3)).det() == 8)
check("第3章 誤解：和の行列式は、行列式の和とは限らない（I + I）", (sp.eye(2) + sp.eye(2)).det() == 4 != 2)
A3 = M([[1, 1], [2, 2]])
check("第3章 買い物の表：行列式 1×2 − 1×2 = 0、横1歩も縦1歩も (1, 2) へ", A3.det() == 0 and A3 * ex == A3 * ey == M([1, 2]))
check("図3.2 (0, 2)・(1, 1)・(2, 0) → (2, 4)、x + y = 1 → (1, 2)、x + y = 3 → (3, 6)",
      all(A3 * M(p) == M([2, 4]) for p in ((0, 2), (1, 1), (2, 0))) and all(A3 * M(p) == M([1, 2]) for p in ((0, 1), (1, 0))) and all(A3 * M(p) == M([3, 6]) for p in ((0, 3), (1, 2), (2, 1), (3, 0))))
check("図3.2 (2, 4) は直線 Y = 2X の上、(2, 5) は外れる（解なし）", 4 == 2 * 2 and 5 != 2 * 2 and A3.rank() < A3.row_join(M([2, 5])).rank())
check("第3章 消えた向きは (1, −1)（りんごを上げて、みかんを同じだけ下げる）、階数1", A3 * M([1, -1]) == sp.zeros(2, 1) and A3.rank() == 1)
check("第3章 板の行列式 1×4.0 − 1×0 = 4.0", A1.det() == 4)
check("第3章 人が 3.0 m に立つと、右辺 200×2.0 + 600×3.0 = 2200、F2 = 550、F1 = 250", 200 * 2 + 600 * 3 == 2200 and A1.inv() * M([800, 2200]) == M([250, 550]))
c1, c2 = sp.symbols("c1 c2")
check("第3章 逆行列の手順：F2 = 2つ目 ÷ 4.0、F1 = 1つ目 − F2", zero(A1.inv() * M([c1, c2]) - M([c1 - c2 / 4, c2 / 4])))
check("第3章 (AB)^(-1) = B^(-1) A^(-1)（引きのばしと回転で。A^(-1) B^(-1) とは違う）", (S * Q90).inv() == Q90.inv() * S.inv() != S.inv() * Q90.inv())
three = M([[1, 1, 1], [0, 2, 4]])
check("第3章 3つの支点：係数の表は2行3列、階数2、消える向きは1つ", three.rank() == 2 and len(three.nullspace()) == 1)
lx, ly, lz = 0.3, 0.2, 1.0
shadow = lambda q: (q[0] - lx * q[2] / lz, q[1] - ly * q[2] / lz)
p1, p2 = (1, 2, 3), (-1, 0.5, 2)
check("第3章 影のたとえ：平行な光の影は足し算を保つ。電球（高さ h）の影は保たない",
      all(close(shadow([a + b for a, b in zip(p1, p2)])[j], shadow(p1)[j] + shadow(p2)[j], 1e-12) for j in (0, 1))
      and not close(10 * (1 - 1) / (10 - 5), 10 * 1 / (10 - 3) + 10 * (-1) / (10 - 2), 1e-3))

# ── 第4章 ─────────────────────────────────────────
e1, e2 = M([R(4, 5), -R(3, 5)]), M([R(3, 5), R(4, 5)])
X = M([3, 1])
check("第4章 e1 = (0.8, −0.6)、e2 = (0.6, 0.8)：内積 0、長さの2乗 0.64 + 0.36 = 1", e1.dot(e2) == 0 and e1.dot(e1) == e2.dot(e2) == 1)
check("第4章 ふつうの方眼を時計回りに約 37° 回したもの", close(math.degrees(math.atan2(0.6, 0.8)), 37, 0.5) and rot(-sp.atan(R(3, 4))) == M.hstack(e1, e2))
check("第4章 新しい成分 1.8、2.6、もとに戻すと (3, 1)", e1.dot(X) == R(9, 5) and e2.dot(X) == R(13, 5) and R(9, 5) * e1 + R(13, 5) * e2 == X)
check("第4章 たとえの限界：(1, 1)·(3, 1) = 4、長さの2乗 2 で割ると成分 2", M([1, 1]).dot(X) == 4 and R(4, 2) == P.solve(X)[0])
v1, v2 = M([4, -3]), M([3, -1])
check("第4章 直交化：|v1| = 5、e1 = v1/5、内積 0.8×3 + 0.6×1 = 3、3e1 = (2.4, −1.8)、残り (0.6, 0.8)（長さ1）",
      v1.norm() == 5 and v1 / 5 == e1 and e1.dot(v2) == 3 and 3 * e1 == M([R(12, 5), -R(9, 5)]) and v2 - 3 * e1 == e2)
check("第4章 (4, −3) と (3, −1) は直角でない", v1.dot(v2) != 0)
check("第4章 成分の2乗の和：3² + 1² = 10、1.8² + 2.6² = 3.24 + 6.76 = 10、2² + 1² = 5", 9 + 1 == 10 and R(9, 5) ** 2 == R(324, 100) and R(13, 5) ** 2 == R(676, 100) and R(324 + 676, 100) == 10 and 4 + 1 == 5)
check("第4章 (1, 1) と (1, −1) は直角で、長さは1ではない（√2）", M([1, 1]).dot(M([1, -1])) == 0 and M([1, 1]).norm() == sp.sqrt(2))
E = M.hstack(e1, e2)
check("第4章 直角で長さ1の軸なら P^(-1) = P^T（行に軸を並べた表）", E.inv() == E.T and E.T * X == M([R(9, 5), R(13, 5)]))
check("第4章 軸を θ 回すと、新しい成分は R(θ)^T x = R(−θ) x", zero(rot(th).T * M([u, v]) - rot(-th) * M([u, v])))
y1, y2 = sp.symbols("y1 y2")
check("第4章 直角で長さ1の軸の取りかえは、内積（長さと角）を変えない", zero((rot(th).T * M([u, v])).dot(rot(th).T * M([y1, y2])) - (u * y1 + v * y2)))
check("第4章 A' = P^(-1)AP：新しい成分 → もとの成分 → 操作 → 新しい成分（例：図1.3の表と (1, 1)・(1, −1)）", P.inv() * (A2 * (P * M([u, v]))) == (P.inv() * A2 * P * M([u, v])).expand() or zero(P.inv() * (A2 * (P * M([u, v]))) - P.inv() * A2 * P * M([u, v])))
K = M([[2, -1], [-1, 2]])
xx1, xx2 = sp.symbols("x1 x2")
check("第4章 力：左 −k x1 + k(x2 − x1) = −k(2x1 − x2)、右 −k x2 − k(x2 − x1) = −k(2x2 − x1)",
      zero(-k * xx1 + k * (xx2 - xx1) + k * (2 * xx1 - xx2)) and zero(-k * xx2 - k * (xx2 - xx1) + k * (2 * xx2 - xx1)) and K * M([xx1, xx2]) == M([2 * xx1 - xx2, 2 * xx2 - xx1]))
check("第4章 そろって動くと力は −k x、逆に動くと −3k x", K * M([1, 1]) == M([1, 1]) and K * M([1, -1]) == 3 * M([1, -1]))
check("第4章 新しい軸で、係数の表は斜めに 1 と 3（P^(-1)KP）", P.inv() * K * P == sp.diag(1, 3))
a = sp.symbols("a", positive=True)
w1, w2 = sp.sqrt(k / m), sp.sqrt(3 * k / m)
q1, q2 = a / 2 * sp.cos(w1 * t), a / 2 * sp.cos(w2 * t)
X1, X2 = q1 + q2, q1 - q2
check("第4章 左だけを a 引いて放した動き：もとの運動方程式と、はじめの条件を満たす",
      zero(m * sp.diff(X1, t, 2) + k * (2 * X1 - X2)) and zero(m * sp.diff(X2, t, 2) + k * (2 * X2 - X1))
      and X1.subs(t, 0) == a and X2.subs(t, 0) == 0 and sp.diff(X1, t).subs(t, 0) == 0 and sp.diff(X2, t).subs(t, 0) == 0)
check("第4章 右を押さえずに左だけを a 引くと、右は a/2 ずれてつり合い、分け方は 3a/4 と a/4 になる（だから押さえておく）",
      sp.solve(-k * (2 * xx2 - a), xx2) == [a / 2] and P.inv() * M([a, a / 2]) == M([3 * a / 4, a / 4]) and P.inv() * M([a, 0]) == M([a / 2, a / 2]) and says("ch4", "右のおもりを押さえたまま"))
check("第4章 q1、q2 の式 m q1'' = −k q1、m q2'' = −3k q2", zero(m * sp.diff(q1, t, 2) + k * q1) and zero(m * sp.diff(q2, t, 2) + 3 * k * q2))
check("第4章 √3 ≈ 1.7 倍だけ速い", close(math.sqrt(3), 1.7, 0.05))
check("図4.4 figs.typ の曲線は (1/2)cos 2πτ と (1/2)cos 2π√3 τ", "let w2 = calc.sqrt(3)" in FIG and "0.5 * calc.cos(2 * calc.pi * t)" in FIG and "0.5 * calc.cos(2 * calc.pi * w2 * t)" in FIG)

# ── 第5章 ─────────────────────────────────────────
wt = sp.symbols("tau", real=True)
osc = lambda A: sp.re(sp.expand(A * (sp.cos(wt) - I_ * sp.sin(wt))))
check("第5章 複素振幅 1 → cos ωt、i → sin ωt、−i → −sin ωt", zero(osc(1) - sp.cos(wt)) and zero(osc(I_) - sp.sin(wt)) and zero(osc(-I_) + sp.sin(wt)))
check("第5章 i e^(−iωt) = i cos ωt + sin ωt", zero(sp.expand(I_ * (sp.cos(wt) - I_ * sp.sin(wt))) - (I_ * sp.cos(wt) + sp.sin(wt))))
check("図5.1 (1, i) は反時計回り、(1, −i) は時計回り（偏角の向き）、和は (2, 0)", zero(osc(1) ** 2 + osc(I_) ** 2 - 1) and math.atan2(math.sin(0.1), math.cos(0.1)) > 0 > math.atan2(-math.sin(0.1), math.cos(0.1)) and M([1, I_]) + M([1, -I_]) == M([2, 0]))
hip = lambda z, y: sp.expand(sum(sp.conjugate(p) * q for p, q in zip(z, y)))
zp, zm = M([1, I_]), M([1, -I_])
check("第5章 共役なしでは 1² + i² = 0、共役をとると 1×1 + (−i)×i = 2", 1 + I_**2 == 0 and hip(zp, zp) == 2)
check("第5章 (1, i) と (1, −i) の内積 1×1 + (−i)×(−i) = 0", hip(zp, zm) == 0)
check("第5章 (2, 0) との内積は 2、大きさの2乗 2 で割って 1（(1, −i) でも同じ）", hip(zp, M([2, 0])) == 2 and hip(zm, M([2, 0])) == 2 and hip(zm, zm) == 2)
check("第5章 左右を入れかえると共役（(1, 0) と (i, 0)）", hip(M([1, 0]), M([I_, 0])) == I_ and hip(M([I_, 0]), M([1, 0])) == -I_)
U = M([[1, I_], [I_, 1]]) / sp.sqrt(2)
out = U * M([1, 0])
check("第5章 鏡：(1, 0) → (1, i)/√2、強さは 1/2 ずつ、合わせて 1", zero(out - zp / sp.sqrt(2)) and [sp.expand(sp.Abs(o) ** 2) for o in out] == [R(1, 2), R(1, 2)])
check("第5章 複素振幅 i の揺れは、1 の揺れより 1/4 周期遅れる：sin ωt = cos(ωt − π/2)", zero(osc(I_) - osc(1).subs(wt, wt - sp.pi / 2)))
check("第5章 鏡の表：U†U = I、2つの列の内積 (1×i + (−i)×1)/2 = 0", zero(U.H * U - sp.eye(2)) and hip(U[:, 0], U[:, 1]) == 0 and hip(U[:, 0], U[:, 0]) == hip(U[:, 1], U[:, 1]) == 1)
s = lambda n: sp.sin(n * sp.pi * x / L)
fip = lambda f, h, lo=0, hi=L: sp.simplify(sp.integrate(sp.expand(sp.expand_trig(f) * sp.expand_trig(h)), (x, lo, hi)))
check("第5章 s1、s2、s3 は 0〜L でたがいに直交し、大きさの2乗は L/2", all(zero(fip(s(p), s(q)) - (L / 2 if p == q else 0)) for p in (1, 2, 3) for q in (p, 3) if q >= p) and zero(fip(s(1), s(2))))
check("第5章 左半分だけなら s1 と s2 の内積は 2L/(3π)（0ではない）、右半分はその逆符号", zero(fip(s(1), s(2), 0, L / 2) - 2 * L / (3 * sp.pi)) and zero(fip(s(1), s(2), L / 2, L) + 2 * L / (3 * sp.pi)))
check("第5章 s1·s2 は左半分でずっと正、右半分でずっと負", all(math.sin(math.pi * q) * math.sin(2 * math.pi * q) > 0 > math.sin(math.pi * (1 - q)) * math.sin(2 * math.pi * (1 - q)) for q in [j / 100 for j in range(1, 50)]))
pt = (0.25, 0.5, 0.75)
sv = {n: [math.sin(n * math.pi * q) for q in pt] for n in (1, 2, 3)}
check("第5章 3か所の高さ：s1 (0.71, 1, 0.71)、s2 (1, 0, −1)、s3 (0.71, −1, 0.71)",
      all(close(p, q, 5e-3) for n, ref in ((1, (0.71, 1, 0.71)), (2, (1, 0, -1)), (3, (0.71, -1, 0.71))) for p, q in zip(sv[n], ref)))
check("第5章 s1 と s2 の3か所の和 0.71 + 0 − 0.71 = 0", close(sum(p * q for p, q in zip(sv[1], sv[2])), 0, 1e-12))
fv = [2 * p + 0.5 * q for p, q in zip(sv[1], sv[3])]
check("第5章 f = 2 s1 + 0.5 s3 の高さ (1.77, 1.50, 1.77)", all(close(p, q, 5e-3) for p, q in zip(fv, (1.77, 1.50, 1.77))))
sums = [sum(p * q for p, q in zip(fv, sv[n])) for n in (1, 2, 3)]
check("第5章 3か所の和 4.0、0、1.0（丸めた数 1.77×0.71×2 + 1.50 も 4.0）", close(sums[0], 4, 1e-12) and close(sums[1], 0, 1e-12) and close(sums[2], 1, 1e-12) and round(2 * 1.77 * 0.71 + 1.5, 1) == 4.0 and round(2 * 1.77 * 0.71 - 1.5, 1) == 1.0)
check("第5章 和 × L/4 ÷ (L/2) = 2、0、0.5", [round(q / 4 * 2, 12) + 0.0 for q in sums] == [2, 0, 0.5])
fx = 2 * s(1) + s(3) / 2
check("第5章 積分でも b1 = 2、b2 = 0、b3 = 0.5（(2/L)∫ f sin(mπx/L) dx）", [sp.simplify(2 / L * fip(fx, s(n))) for n in (1, 2, 3)] == [2, 0, R(1, 2)])
bs = sp.symbols("b1:4")
gen = [sum(bs[n - 1] * sp.sin(n * sp.pi * R(j, 4)) for n in (1, 2, 3)) for j in (1, 2, 3)]
check("第5章 s1〜s3 を混ぜた形なら、3か所の和は、いつも積分とちょうど同じ答えになる",
      all(zero(sum(gen[j - 1] * sp.sin(n * sp.pi * R(j, 4)) for j in (1, 2, 3)) / 2 - bs[n - 1]) for n in (1, 2, 3)))
check("図5.2 figs.typ の弦の形は 2 s1 + 0.5 s3、棒は 2、0、0.5", "2 * sn(1, u) + 0.5 * sn(3, u)" in FIG and "((0, 2, c1, [$s_1$]), (1, 0, c2, [$s_2$]), (2, 0.5, c.ink, [$s_3$]))" in FIG)

# 3つの値段、3組の基底、弦の3標本をそれぞれ元の数で照合する。
for x0 in range(3):
    y0 = 2 - x0
    check(f"図3.2 値段 {x0}, {y0}", (x0 + y0, 2*x0 + 2*y0) == (2, 4))
check("図3.2 合計 (2,5) は直線の外", 5 != 2*2)
for basis, pair in [([[1,0],[0,1]], [3,1]), ([[1,1],[1,-1]], [2,1]),
                    (sp.Matrix([[4,3],[-3,4]])/5, [R(9,5),R(13,5)])]:
    check("図4.3 赤い矢印の終点", sp.Matrix(basis)*sp.Matrix(pair) == sp.Matrix([3,1]))
samples = [sp.sin(sp.pi*i/4)*sp.sin(sp.pi*i/2) for i in (1,2,3)]
check("図5.2 標本の符号と和", samples == [sp.sqrt(2)/2, 0, -sp.sqrt(2)/2] and sum(samples) == 0)

print("すべて OK" if ok_all else "NG あり")
sys.exit(0 if ok_all else 1)
