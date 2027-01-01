#!/usr/bin/env python3
"""問題集 第8巻「線形代数Ⅰ」の目次案（/tmp/plans/p08.md）と読み物の目次案（r08.md）の検算。
「ねらい」に書いた式と数値を、解き方とは別の道（SymPy、数値積分、運動を追う計算、乱数の抜き取り）で確かめる。
使い方: python3 plan_p08.py   （1行ずつ OK / NG。1つでも NG なら終了コード1）"""
import math
import random
import sys

import sympy as sp

M = sp.Matrix
R = sp.Rational
s3, s2 = sp.sqrt(3), sp.sqrt(2)
I2, I3 = sp.eye(2), sp.eye(3)
ng = 0
random.seed(8)


def ck(name, cond):
    global ng
    good = bool(cond)
    ng += not good
    print(("OK  " if good else "NG  ") + name, flush=True)


def near(a, b, tol):
    return abs(float(a) - float(b)) <= tol


def zero(E):
    """式、または行列のすべての成分が0か（SymPy の行列は __iter__ をもたないので、型で見分ける）"""
    return all(sp.simplify(sp.expand(e_)) == 0 for e_ in (list(E) if isinstance(E, sp.MatrixBase) else [E]))


assert zero(sp.zeros(2)) and not zero(sp.eye(2)) and not zero(sp.Symbol("q0")) and zero(sp.Integer(0))  # 確かめの道具そのものの確かめ


def rot(a):
    return M([[sp.cos(a), -sp.sin(a)], [sp.sin(a), sp.cos(a)]])


def simpson(f, a, b, n=2000):
    h = (b - a) / n
    return h / 3 * (f(a) + f(b) + 4 * sum(f(a + (2 * i + 1) * h) for i in range(n // 2)) + 2 * sum(f(a + 2 * i * h) for i in range(1, n // 2)))


x, y, z, t, a, b, c, d, th, al, be, ph = sp.symbols("x y z t a b c d theta alpha beta phi", real=True)
k, m, L, W, h, om, f1_, f2_ = sp.symbols("k m L W h omega f1 f2", positive=True)

# ───────── 基本 ─────────
# 基本1：T 字の棒。未知数 (u1, u2, c)。端の温度 90、30、10
A = M([[2, -1, 0], [-1, 2, -1], [0, -1, 3]])
ck("基本1 (1)(2) A = (2 −1 0; −1 2 −1; 0 −1 3)、b = (90, 0, 40) の解 (70, 50, 30)", A.solve(M([90, 0, 40])) == M([70, 50, 30]))
ck("基本1 どの点も、つながっているとなりの平均：70 = (90+50)/2、50 = (70+30)/2、30 = (50+30+10)/3", 70 == R(90 + 50, 2) and 50 == R(70 + 30, 2) and 30 == R(50 + 30 + 10, 3))
ck("基本1 (3) 端がすべて0なら解は0だけ（A の階数3、A x = 0 の解なし）", A.rank() == 3 and A.nullspace() == [])
ring = M([[2, -1, -1], [-1, 2, -1], [-1, -1, 2]])
ck("基本1 (4) 3点の輪：階数2で、解は (s, s, s)", ring.rank() == 2 and ring.nullspace() == [M([1, 1, 1])])

# 基本2：直線（x 軸から角 α）についての折り返し
S = lambda u: M([[sp.cos(2 * u), sp.sin(2 * u)], [sp.sin(2 * u), -sp.cos(2 * u)]])
nvec = M([-sp.sin(al), sp.cos(al)])
ck("基本2 (1) S(α) = (cos2α sin2α; sin2α −cos2α) は I − 2nn^T（n は直線に垂直な単位ベクトル）と同じ", zero(S(al) - (I2 - 2 * nvec * nvec.T)))
ck("基本2 (2) S(β)S(α) = R(2(β − α))", zero(sp.expand_trig(S(be) * S(al)) - sp.expand_trig(rot(2 * be - 2 * al))))
ck("基本2 (3) 直角の2枚（β = α ± 90°）では −I。60°の2枚（α = 0、β = 60°）は順番で R(120°) と R(−120°)", zero(S(al + sp.pi / 2) * S(al) + I2) and zero(S(al - sp.pi / 2) * S(al) + I2) and zero(S(sp.pi / 3) * S(0) - rot(2 * sp.pi / 3)) and zero(S(0) * S(sp.pi / 3) - rot(-2 * sp.pi / 3)))

# 基本3：同次でない方程式の解の重ね合わせ
w0, f0 = sp.symbols("omega0 f0", positive=True)
c1, c2 = sp.symbols("c1 c2", real=True)
xp = f0 / (w0**2 - om**2) * sp.cos(om * t)
xa = xp + a * sp.cos(w0 * t) + b * sp.sin(w0 * t)
xb = xp + c * sp.cos(w0 * t) + d * sp.sin(w0 * t)
lhs = lambda u: sp.diff(u, t, 2) + w0**2 * u
ck("基本3 (1)(2) c1 x1 + c2 x2 は、右辺が (c1 + c2) f0 cos ωt の解。差は同次方程式の解", zero(lhs(c1 * xa + c2 * xb) - (c1 + c2) * f0 * sp.cos(om * t)) and zero(lhs(xa - xb)))
sol = sp.solve([c1 + c2 - 1, 3 * c1 - c2], [c1, c2])
ck("基本3 (3) x1(0) = 3、x2(0) = −1（cm）、速度 2、−2（cm/s）→ c1 = 1/4、c2 = 3/4、x(0) = 0、速度 −1", sol[c1] == R(1, 4) and sol[c2] == R(3, 4) and 2 * sol[c1] - 2 * sol[c2] == -1)
s_ = sp.symbols("s")
ck("基本3 (1) 直線 x + 2y = 4 の2点 (4, 0)、(0, 2) の結合が直線の上 ⇔ c1 + c2 = 1", sp.expand(4 * c1 + 2 * (2 * c2) - 4 - 4 * (c1 + c2 - 1)) == 0)

# 基本4：3点の値を成分にする基底
p1, p2, p3 = x * (x - h) / (2 * h**2), 1 - x**2 / h**2, x * (x + h) / (2 * h**2)
vals = M([[p.subs(x, q) for p in (p1, p2, p3)] for q in (-h, 0, h)])
ck("基本4 (1)(2) p1, p2, p3 の x = −h, 0, h での値の表が単位行列", zero(vals - I3))
ints = [sp.simplify(sp.integrate(p, (x, -h, h))) for p in (p1, p2, p3)]
ck("基本4 (3) ∫p1 = h/3、∫p2 = 4h/3、∫p3 = h/3", ints == [h / 3, 4 * h / 3, h / 3])
ck("基本4 (4) 速さ 6, 15, 18 m/s（4.0 s ごと）→ 112 m（折れ線なら 108 m）", R(4, 3) * (6 + 60 + 18) == 112 and 4 * R(6 + 15, 2) + 4 * R(15 + 18, 2) == 108)
est = R(1, 2) / 3 * (1 + 4 * R(2, 3) + R(1, 2))
ck("基本4 (4) ln 2 ≈ 25/36 = 0.694（正しい値 0.6931、ずれ 0.2%）", est == R(25, 36) and near(est, 0.6944, 5e-5) and near((float(est) - math.log(2)) / math.log(2), 0.0019, 1e-4))
ck("基本4 もう一歩：x^3 でも両辺は0で一致", sp.integrate(x**3, (x, -h, h)) == 0 and (-h) ** 3 + h**3 == 0)

# 基本5：3点と行列式
x1, y1, x2, y2, x3, y3 = sp.symbols("x1 y1 x2 y2 x3 y3")
D3 = lambda P, Q, S_: M([[1, *P], [1, *Q], [1, *S_]]).det()
ck("基本5 (1) det(1 x y) = (x2−x1)(y3−y1) − (y2−y1)(x3−x1)", sp.expand(D3((x1, y1), (x2, y2), (x3, y3)) - ((x2 - x1) * (y3 - y1) - (y2 - y1) * (x3 - x1))) == 0)
ck("基本5 (1) (1,1)、(4,2)、(2,5)：行列式 11、面積 5.5", D3((1, 1), (4, 2), (2, 5)) == 11)
ck("基本5 (2)(3) 2点 (1,1)、(4,2) を通る直線は x − 3y + 2 = 0、(k, 5) が一直線になるのは k = 13", sp.expand(D3((x, y), (1, 1), (4, 2)) + (x - 3 * y + 2)) == 0 and sp.solve(D3((1, 1), (4, 2), (x, 5)), x) == [13])
ck("基本5 (4) 全部の点を (p, q) ずらしても値は同じ", sp.expand(D3((x1 + a, y1 + b), (x2 + a, y2 + b), (x3 + a, y3 + b)) - D3((x1, y1), (x2, y2), (x3, y3))) == 0)

# 基本6：混ざった2つの信号
e = sp.symbols("epsilon", real=True)
Am = M([[1, e], [e, 1]])
ck("基本6 (1) 逆行列 (1 −ε; −ε 1)/(1 − ε²)、ε = 1/2 で (8, 7) → (6, 4)", zero(Am.inv() - M([[1, -e], [-e, 1]]) / (1 - e**2)) and Am.subs(e, R(1, 2)).inv() * M([8, 7]) == M([6, 4]))
A9 = Am.subs(e, R(9, 10))
r9 = A9.inv() * M([R(96, 10), R(95, 10)])
ck("基本6 (2) ε = 0.9：(9.6, 9.4) → (6, 4)、(9.6, 9.5) → (5.53, 4.53)。ずれは −0.47 と +0.53、読みのずれ 0.1 の約5倍", A9.inv() * M([R(96, 10), R(94, 10)]) == M([6, 4]) and near(r9[0], 5.526, 1e-3) and near(r9[1], 4.526, 1e-3))
ck("基本6 (3) 和は (1 + ε) 倍、差は (1 − ε) 倍。det = 1 − ε²（ε = 0.9 で 0.19）", zero(Am * M([1, 1]) - (1 + e) * M([1, 1])) and zero(Am * M([1, -1]) - (1 - e) * M([1, -1])) and A9.det() == R(19, 100))

# 基本7：平均は、内積で取り出した成分
v = M([7, 9, 10, 14]); e4 = M([1, 1, 1, 1]) / 2
r = v - e4.dot(v) * e4
ck("基本7 (1)(2) 成分 20、平均の組 (10,10,10,10)、残り (−3,−1,0,4)、426 = 400 + 26", e4.dot(v) == 20 and r == M([-3, -1, 0, 4]) and r.dot(e4) == 0 and v.dot(v) == 426 and r.dot(r) == 26)
xs = sp.symbols("q1:5"); av = sum(xs) / 4
ck("基本7 (3) Σ(x_i − a)² = 4(平均 − a)² + Σ(x_i − 平均)²", sp.expand(sum((q - a) ** 2 for q in xs) - 4 * (av - a) ** 2 - sum((q - av) ** 2 for q in xs)) == 0)
ck("基本7 (4) 成分の和が0の組の全体の次元は3", len(M([[1, 1, 1, 1]]).nullspace()) == 3)

# 基本8：斜めに引きのばす
P8 = M([[2, -1], [1, 2]]) / sp.sqrt(5)
A8 = (P8 * sp.diag(3, R(1, 2)) * P8.T).applyfunc(sp.nsimplify)
ck("基本8 (1)(2) P は直交行列、A = P diag(3, 1/2) P^T = (5/2 1; 1 1)", P8.T * P8 == I2 and A8 == M([[R(5, 2), 1], [1, 1]]))
ck("基本8 (3) A(2,1) = (6,3)、A(−1,2) = (−1/2, 1)、det = 3/2、円の内側の面積は 3π/2", A8 * M([2, 1]) == M([6, 3]) and A8 * M([-1, 2]) == M([-R(1, 2), 1]) and A8.det() == R(3, 2))

# 基本9：楕円を回る点
i = sp.I
z9 = M([2, i])
ep, em = M([1, i]) / s2, M([1, -i]) / s2
hip = lambda u, w: (u.H * w)[0]
cp, cm = sp.simplify(hip(ep, z9)), sp.simplify(hip(em, z9))
ck("基本9 (1) (2, i) は x = 2cos ωt、y = sin ωt（反時計回り）", all(near(complex((q * sp.exp(-i * th0)).evalf()).real, w, 1e-12) for th0 in (0.3, 1.1, 2.5) for q, w in ((z9[0], 2 * math.cos(th0)), (z9[1], math.sin(th0)))))
ck("基本9 (2) c+ = 3/√2、c− = 1/√2。円の半径 3/2 と 1/2、和 2、差 1", zero(cp - 3 / s2) and zero(cm - 1 / s2) and zero(cp * ep + cm * em - z9) and zero(cp / s2 - R(3, 2)) and zero(cm / s2 - R(1, 2)))
ck("基本9 (3) |z|² = 5 = 9/2 + 1/2", sp.simplify(hip(z9, z9)) == 5 and sp.simplify(cp**2 + cm**2) == 5)

# 基本10：偶関数と奇関数
ck("基本10 (3) [−1, 1] で ∫cosh² = 1 + (sinh 2)/2、∫sinh² = −1 + (sinh 2)/2、∫e^{2x} = sinh 2", near(simpson(lambda q: math.cosh(q) ** 2, -1, 1), 1 + math.sinh(2) / 2, 1e-9) and near(simpson(lambda q: math.sinh(q) ** 2, -1, 1), -1 + math.sinh(2) / 2, 1e-9) and near(simpson(lambda q: math.exp(2 * q), -1, 1), math.sinh(2), 1e-9))
ck("基本10 (2)(4) ∫cosh·sinh は [−1, 1] で0、[0, 1] では (sinh² 1)/2 ≠ 0", near(simpson(lambda q: math.cosh(q) * math.sinh(q), -1, 1), 0, 1e-12) and near(simpson(lambda q: math.cosh(q) * math.sinh(q), 0, 1), math.sinh(1) ** 2 / 2, 1e-9))

# ───────── 標準 ─────────
# 標準1：2つの影
S1, S2 = M([[1, 0, 1], [0, 1, 0]]), M([[1, 0, 0], [0, 1, 2]])
ck("標準1 (1) 影の行列の階数2、同じ影になる向きは光の向き (1, 0, −1)、(0, 2, −1)", S1.rank() == 2 and S1 * M([1, 0, -1]) == sp.zeros(2, 1) and S2.rank() == 2 and S2 * M([0, 2, -1]) == sp.zeros(2, 1))
B = S1.col_join(S2)
X1, Y1, X2, Y2 = sp.symbols("X1 Y1 X2 Y2")
ck("標準1 (2) 2つを並べた4行3列の階数3、解がある条件 2(X1 − X2) = Y2 − Y1", B.rank() == 3 and zero(B.T * M([2, 1, -2, -1])) and len(B.T.nullspace()) == 1)
ck("標準1 (3) 影 (5,1) と (2,7) → 点 (2, 1, 3)、(5,1) と (2,6) は解なし", B * M([2, 1, 3]) == M([5, 1, 2, 7]) and 2 * (5 - 2) == 7 - 1 and 2 * (5 - 2) != 6 - 1)
a1, b1, a2, b2 = sp.symbols("a1 b1 a2 b2", real=True)
Bg = M([[1, 0, a1], [0, 1, b1], [1, 0, a2], [0, 1, b2]])
ck("標準1 (4) 一般の光 (a1, b1, −1)、(a2, b2, −1)：影の差 = z(a1 − a2, b1 − b2)、光の向きが同じなら階数2", zero((Bg * M([x, y, z]))[0] - (Bg * M([x, y, z]))[2] - z * (a1 - a2)) and Bg.subs({a2: a1, b2: b1}).rank() == 2)

# 標準2：床ともつながれたばねの列
ck("標準2 (1)(2) u_{n+1} − (5/2)u_n + u_{n−1} = 0 の等比数列の比は 2 と 1/2", set(sp.solve(x**2 - R(5, 2) * x + 1, x)) == {2, R(1, 2)})
u = lambda n: (-R(2) ** n + 256 * R(1, 2) ** n) / 255
ck("標準2 (3) u0 = d、u4 = 0：u = d(256/2^n − 2^n)/255、u1 = 42/85、u2 = 4/17、u3 = 8/85（d の倍数）", u(0) == 1 and u(4) == 0 and (u(1), u(2), u(3)) == (R(42, 85), R(4, 17), R(8, 85)) and all(u(n + 1) - R(5, 2) * u(n) + u(n - 1) == 0 for n in (1, 2, 3)))
T3 = M([[R(5, 2), -1, 0], [-1, R(5, 2), -1], [0, -1, R(5, 2)]])
ck("標準2 (3) 別の道：3つの未知数の連立方程式を直接解いても同じ", T3.solve(M([1, 0, 0])) == M([R(42, 85), R(4, 17), R(8, 85)]))
ck("標準2 (4) 列が長いと u_n = d/2^n。u1 = 42/85 ≈ 0.494 で 1/2 との差は約1%", near(R(42, 85), 0.494, 5e-4) and near((0.5 - 42 / 85) / 0.5, 0.0118, 1e-3))

# 標準3：模型の船。行は 長さ・質量・時間、列は F, l, v, rho, g
E3 = M([[1, 1, 1, -3, 1], [1, 0, 0, 1, 0], [-2, 0, -1, 0, -2]])
P1v, P2v = M([0, -1, 2, 0, -1]), M([1, -2, -2, -1, 0])
ck("標準3 (1)(2) 階数3、次元をもたない組は2次元。v²/(gℓ) と F/(ρv²ℓ²) が基底", E3.rank() == 3 and len(E3.nullspace()) == 2 and zero(E3 * P1v) and zero(E3 * P2v) and P1v.row_join(P2v).rank() == 2)
ck("標準3 (3) 1/25 の模型：実物 10 m/s ↔ 模型 2.0 m/s、力は 25³ = 15625 倍、8.0 N → 1.25×10^5 N", 10 / math.sqrt(25) == 2 and 25 * 25**2 == 15625 and 8 * 15625 == 125000)
ck("標準3 (4) 別の基底 F/(ρgℓ³) は2つの積（ベクトルの和）", P1v + P2v == M([1, -3, 0, -1, -1]) and zero(E3 * M([1, -3, 0, -1, -1])))

# 標準4：光線を行列で追う
fr = lambda q: M([[1, q], [0, 1]])
le = lambda q: M([[1, 0], [-1 / q, 1]])
f, q_, p_ = sp.symbols("f b_ a_", positive=True)
G = fr(q_) * le(f) * fr(p_)
ck("標準4 (2) T(b)S(f)T(a) = (1 − b/f, a + b − ab/f; −1/f, 1 − a/f)", zero(G - M([[1 - q_ / f, p_ + q_ - p_ * q_ / f], [-1 / f, 1 - p_ / f]])))
sb = sp.solve(G[0, 1], q_)[0]
ck("標準4 (2)(3) 右上が0 ⇔ 1/a + 1/b = 1/f。倍率 1 − b/f = −b/a、角の倍率 −a/b、積は1（det = 1）", zero(1 / p_ + 1 / sb - 1 / f) and zero(G[0, 0].subs(q_, sb) + sb / p_) and zero(G[1, 1].subs(q_, sb) + p_ / sb) and zero(G.det() - 1))
Tel = le(f2_) * fr(f1_ + f2_) * le(f1_)
ck("標準4 (4) 間隔 f1 + f2 の2枚：左下が0、高さ −f2/f1 倍、角 −f1/f2 倍。80 cm と 2.0 cm で40倍", zero(Tel - M([[-f2_ / f1_, f1_ + f2_], [0, -f1_ / f2_]])) and 80 / 2 == 40)

# 標準5：平面のばね振動
a11, a12, a21, a22 = sp.symbols("a11 a12 a21 a22", real=True)
Mm = M([[a11, a12], [a21, a22]])
rr = Mm * M([sp.cos(om * t), sp.sin(om * t)]); vv = rr.diff(t)
ck("標準5 (1) det[r v] = ω det M（一定）、面積速度 ω|det M|/2", zero(sp.simplify(rr.row_join(vv).det() - om * Mm.det())))
rq = rr.subs(t, t + sp.pi / (2 * om))
ck("標準5 (3) [r(t) r(t + T/4)] = M R(ωt)、行列式は det M、大きさの2乗の和は |a|² + |b|²（どちらも一定）", zero(sp.simplify(sp.expand_trig(rr.row_join(rq) - Mm * rot(om * t)))) and zero(sp.simplify(sp.expand_trig(rr.dot(rr) + rq.dot(rq) - (a11**2 + a21**2 + a12**2 + a22**2)))))
ck("標準5 (3) |r(t)|² + |r(t+T/4)|² = |r|² + |v|²/ω²（力学的エネルギーの 2/(mω²) 倍）", zero(sp.simplify(rq - vv / om)))
ck("標準5 (2)(4) a = (3, 0)、b = (1, 2) cm：det M = 6、面積 6π ≈ 18.8 cm² = 周期 × 面積速度、2乗の和 14", M([[3, 1], [0, 2]]).det() == 6 and near(6 * math.pi, 18.85, 5e-3) and zero(2 * sp.pi / om * om * 6 / 2 - 6 * sp.pi) and 9 + 1 + 4 == 14)

# 標準6：斜めの基底の相棒
P6 = M([[2, 1], [1, 3]])
ck("標準6 (1) P^{-1} の行 g1 = (3, −1)/5、g2 = (−1, 2)/5、(4, 7) の成分は (1, 2)", P6.inv() == M([[3, -1], [-1, 2]]) / 5 and P6.inv() * M([4, 7]) == M([1, 2]))
ck("標準6 (2) c1 = det[x f2]/det[f1 f2] = 5/5、c2 = det[f1 x]/det[f1 f2] = 10/5", M([[4, 1], [7, 3]]).det() == 5 and M([[2, 4], [1, 7]]).det() == 10 and P6.det() == 5)
F1, F2, F3 = M([1, 0, 1]), M([1, 2, 0]), M([0, 1, 1])
D6 = F1.dot(F2.cross(F3))
g1 = F2.cross(F3) / D6
ck("標準6 (3) f1 = (1,0,1)、f2 = (1,2,0)、f3 = (0,1,1)：体積3、g1 = (2, −1, 1)/3、(1, 1, 5) の c1 = 2（全部は (2, −1, 3)）", D6 == 3 and g1 == M([2, -1, 1]) / 3 and g1.dot(M([1, 1, 5])) == 2 and 2 * F1 - F2 + 3 * F3 == M([1, 1, 5]) and (g1.dot(F1), g1.dot(F2), g1.dot(F3)) == (1, 0, 0))

# 標準7：質量 1、2、3 kg
Gm = sp.diag(1, 2, 3); ipm = lambda u_, w_: (u_.T * Gm * w_)[0]
w1, w2, w3 = M([1, 1, 1]), M([2, -1, 0]), M([1, 1, -1])
v7 = M([7, 1, -1])
ck("標準7 (3) w1, w2, w3 はたがいに直交し、大きさの2乗はどれも6", [ipm(p, q) for p in (w1, w2, w3) for q in (w1, w2, w3)] == [6, 0, 0, 0, 6, 0, 0, 0, 6])
co = [ipm(q, v7) / 6 for q in (w1, w2, w3)]
ck("標準7 (3) v = (7, 1, −1) の成分は (1, 2, 2)、K = 3(1 + 4 + 4) = 27 J", co == [1, 2, 2] and ipm(v7, v7) / 2 == 27)
ck("標準7 (4) 1と2がくっつくと (3, 3, −1) で w2 の成分だけ0、失う 12 J。次に3もくっつくと 12 J 失い、残りは 3 J", 7 * 1 + 1 * 2 == 3 * 3 and w1 + 2 * w3 == M([3, 3, -1]) and 27 - ipm(M([3, 3, -1]), M([3, 3, -1])) / 2 == 12 and ipm(w1, w1) / 2 == 3)
j_ = sp.symbols("J"); mm1, mm2 = sp.symbols("m1 m2", positive=True)
ck("標準7 (4) 1と2の衝突で変わる速度 (J/1, −J/2, 0) は w2 に平行", M([j_, -j_ / 2, 0]) == j_ / 2 * w2)
vs = sp.symbols("v1:4"); ms = sp.symbols("mu1:4", positive=True); V = sum(p * q for p, q in zip(ms, vs)) / sum(ms)
ck("標準7 (1)(2) 一般の質量：K = MV²/2 + Σm_i(v_i − V)²/2、残りの運動量の和は0", sp.simplify(sum(p * q**2 for p, q in zip(ms, vs)) - sum(ms) * V**2 - sum(p * (q - V) ** 2 for p, q in zip(ms, vs))) == 0 and sp.simplify(sum(p * (q - V) for p, q in zip(ms, vs))) == 0)

# 標準8：色のつまみ（赤・緑・青の光の強さの組）
sg, tg = sp.symbols("s t_", real=True)
one = M([1, 1, 1]); ngr = one / s3
Pc = ngr.row_join(M([1, -1, 0]) / s2).row_join(M([1, 1, -2]) / sp.sqrt(6))
As = lambda q: q * I3 + (1 - q) * ngr * ngr.T
ck("標準8 (1)(2) P diag(1, s, s) P^T = sI + (1 − s)nn^T。s = 1/2 は (4 1 1; 1 4 1; 1 1 4)/6", zero(Pc.T * Pc - I3) and zero(Pc * sp.diag(1, sg, sg) * Pc.T - As(sg)) and zero(As(R(1, 2)) - M([[4, 1, 1], [1, 4, 1], [1, 1, 4]]) / 6))
ck("標準8 (2) (0.9, 0.3, 0.3)：灰色の部分 (0.5, 0.5, 0.5)、残り (0.4, −0.2, −0.2)、s = 1/2 で (0.7, 0.4, 0.4)", zero(As(0) * M([9, 3, 3]) - M([5, 5, 5])) and zero(As(R(1, 2)) * M([9, 3, 3]) - M([7, 4, 4])))
ck("標準8 (3) A_s A_t = A_(st)、A_s の逆は A_(1/s)、det = s²、s = 0 の階数は1", zero(As(sg) * As(tg) - As(sg * tg)) and zero(As(sg) * As(1 / sg) - I3) and zero(As(sg).det() - sg**2) and As(0).rank() == 1)
wv = M([R(2, 10), R(7, 10), R(1, 10)])
Bs = lambda q: q * I3 + (1 - q) * one * wv.T
Pw = one.row_join(M([7, -2, 0])).row_join(M([1, 0, -2]))
ck("標準8 (4) 明るさ 0.2R + 0.7G + 0.1B を変えないつまみ B_s = sI + (1 − s)·1·w^T：P^{-1}B_s P = diag(1, s, s)、P は直交行列でない", zero(wv.T * Bs(sg) - wv.T) and wv.dot(one) == 1 and wv.dot(M([7, -2, 0])) == 0 and wv.dot(M([1, 0, -2])) == 0 and zero(Pw.inv() * Bs(sg) * Pw - sp.diag(1, sg, sg)) and one.dot(M([7, -2, 0])) != 0 and zero(Bs(sg) * Bs(tg) - Bs(sg * tg)))
ck("標準8 (4) s = 0：赤 (1,0,0) は 0.2、緑 (0,1,0) は 0.7 の灰色。(2) のつまみではどちらも 1/3", Bs(0) * M([1, 0, 0]) == one * R(2, 10) and Bs(0) * M([0, 1, 0]) == one * R(7, 10) and zero(As(0) * M([1, 0, 0]) - one / 3) and zero(As(0) * M([0, 1, 0]) - one / 3))

# 標準9：関数のなす角
mm, nn = sp.symbols("mm nn", positive=True)
cosf = lambda p, q: sp.sqrt((2 * p + 1) * (2 * q + 1)) / (p + q + 1)
ck("標準9 (2) [0, 1] で 1 と x のなす角の cos = √3/2（30°）、x にいちばん近い定数 1/2 までの距離 1/(2√3) = |x| sin 30°", zero(cosf(0, 1) - s3 / 2) and zero(sp.sqrt(sp.integrate((x - R(1, 2)) ** 2, (x, 0, 1))) - 1 / (2 * s3)) and zero(1 / s3 * R(1, 2) - 1 / (2 * s3)))
ck("標準9 (3) x^n と x^(n+1) のなす角は sin θ = 1/(2n + 2)", all(zero(1 - cosf(q, q + 1) ** 2 - R(1, 2 * q + 2) ** 2) for q in range(0, 12)) and zero(sp.simplify(1 - (2 * nn + 1) * (2 * nn + 3) / (2 * nn + 2) ** 2 - 1 / (2 * nn + 2) ** 2)))
ck("標準9 (3) n = 9 で sin θ = 1/20、θ ≈ 2.9°", near(math.degrees(math.asin(1 / 20)), 2.87, 5e-3))
df = sp.integrate((x**9 - x**10) ** 2, (x, 0, 1))
ck("標準9 (2) 辺 1/√3、1/2、1/(2√3) の直角三角形（30°・60°）", R(1, 3) == R(1, 4) + R(1, 12) and all(sp.integrate(x**p * x**q, (x, 0, 1)) == R(1, p + q + 1) for p in range(4) for q in range(4)))
ck("標準9 (4) |x^9 − x^10|² = 1/3990（大きさ約 0.016）、|x^9| = 1/√19 ≈ 0.23、比は約7%", df == R(1, 3990) and near(sp.sqrt(df), 0.0158, 1e-4) and near(1 / math.sqrt(19), 0.229, 5e-4) and near(math.sqrt(19 / 3990), 0.069, 5e-4))

# ───────── 発展 ─────────
# 発展1：4本脚の机
leg = [(1, 1), (-1, 1), (-1, -1), (1, -1)]
At = M([[1, 1, 1, 1], [q[0] for q in leg], [q[1] for q in leg]])
ck("発展1 (1) 3行4列の行列の階数3、つり合いを変えない組は (1, −1, 1, −1)", At.rank() == 3 and zero(At * M([1, -1, 1, -1])))
u_, w_ = sp.symbols("xi eta", real=True)  # u = x/L, w = y/L
Fp = M([W / 4 * (1 + u_ * q[0]) * (1 + w_ * q[1]) for q in leg])
ck("発展1 (1) F_i = (W/4)(1 ± x/L)(1 ± y/L) はつり合い、四角の中ならすべて0以上", zero(sp.expand(At * Fp - M([W, W * u_, W * w_]))))
Fs = M([W / 4 * (1 + u_ * q[0] + w_ * q[1]) for q in leg])
ck("発展1 (2) ばねの脚：F_i = (W/4)(1 + (x x_i + y y_i)/L²)。つり合い、(1,−1,1,−1) と直交", zero(sp.expand(At * Fs - M([W, W * u_, W * w_]))) and sp.expand(Fs.dot(M([1, -1, 1, -1]))) == 0)
ck("発展1 (2) 2つの解の差は (W xy/(4L²))(1,−1,1,−1) で、2乗の和はばねの解がいちばん小さい", zero(sp.expand(Fp - Fs - W * u_ * w_ / 4 * M([1, -1, 1, -1]))))
ck("発展1 (1) 2本ずつの和：つり合いだけから F2 + F3 = (W/2)(1 − x/L)、F3 + F4 = (W/2)(1 − y/L)（四角の外では負）", all(sp.expand(FF[1] + FF[2] - W / 2 * (1 - u_)) == 0 and sp.expand(FF[2] + FF[3] - W / 2 * (1 - w_)) == 0 for FF in (Fp, Fs, Fs + s_ * M([1, -1, 1, -1]))))
bad = 0
for _ in range(4000):
    uu, ww = random.uniform(-1, 1), random.uniform(-1, 1)
    if abs(abs(uu) + abs(ww) - 1) < 1e-9:
        continue
    bad += (min(1 + uu * q[0] + ww * q[1] for q in leg) >= 0) != (abs(uu) + abs(ww) <= 1)
ck("発展1 (3) 4本とも押すのは |x| + |y| ≤ L（面積は四角の半分）", bad == 0)
F3l = M([[1, 1, 1], [1, -1, 1], [1, 1, -1]]).solve(M([1, R(3, 4), R(1, 2)]))
ck("発展1 (3) (3L/4, L/2)：式どおりなら F3 = −W/16 < 0。3本で F1 = 5W/8、F2 = W/8、F4 = W/4、脚3の縮みは −W/(4k)（床から離れる）", R(1, 4) * (1 - R(3, 4) - R(1, 2)) == -R(1, 16) and F3l == M([R(5, 8), R(1, 8), R(1, 4)]) and F3l[1] + F3l[2] - F3l[0] == -R(1, 4))

# 発展2：続けて回す
n1, n2, n3 = sp.symbols("n1 n2 n3", real=True)
Nx = lambda q: M([[0, -q[2], q[1]], [q[2], 0, -q[0]], [-q[1], q[0], 0]])
Rn = lambda q, ang: I3 + sp.sin(ang) * Nx(q) + (1 - sp.cos(ang)) * Nx(q) ** 2
nn3 = M([n1, n2, n3])
ck("発展2 (1) N r = n × r、N² r = n(n·r) − r（|n| = 1）、z 軸で z まわりの回転に戻る", zero(Nx(nn3) * M([x, y, z]) - nn3.cross(M([x, y, z]))) and zero(sp.expand(Nx(nn3) ** 2 - (nn3 * nn3.T - nn3.dot(nn3) * I3))) and Rn(M([0, 0, 1]), th) == M([[sp.cos(th), -sp.sin(th), 0], [sp.sin(th), sp.cos(th), 0], [0, 0, 1]]))
nu = M([R(2, 7), R(3, 7), R(6, 7)])
ck("発展2 (1)(2) n = (2,3,6)/7 で R^T R = I、R n = n、R − R^T = 2 sin θ N、対角の和 1 + 2cos θ", zero(sp.simplify(Rn(nu, th).T * Rn(nu, th) - I3)) and zero(sp.simplify(Rn(nu, th) * nu - nu)) and zero(sp.simplify(Rn(nu, th) - Rn(nu, th).T - 2 * sp.sin(th) * Nx(nu))) and zero(sp.simplify(sum(Rn(nu, th)[q, q] for q in range(3)) - 1 - 2 * sp.cos(th))))
Rx, Ry = (lambda q: Rn(M([1, 0, 0]), q)), (lambda q: Rn(M([0, 1, 0]), q))
YX, XY = Ry(sp.pi / 2) * Rx(sp.pi / 2), Rx(sp.pi / 2) * Ry(sp.pi / 2)
ck("発展2 (2) x 軸90°のあと y 軸90° = (1,1,−1)/√3 のまわりの120°、逆の順番 = (1,1,1)/√3 のまわりの120°", zero(sp.simplify(YX - Rn(M([1, 1, -1]) / s3, 2 * sp.pi / 3))) and zero(sp.simplify(XY - Rn(M([1, 1, 1]) / s3, 2 * sp.pi / 3))) and YX == M([[0, 1, 0], [0, 0, -1], [-1, 0, 0]]) and XY == M([[0, 0, 1], [1, 0, 0], [0, 1, 0]]))
trg = sum((Ry(be) * Rx(al))[q, q] for q in range(3))
ck("発展2 (3) 対角の和 = cosα + cosβ + cosα cosβ → cos(θ/2) = cos(α/2)cos(β/2)、90°と90°で120°", zero(trg - (sp.cos(al) + sp.cos(be) + sp.cos(al) * sp.cos(be))) and zero(sp.simplify(sp.expand_trig((trg + 1) - 4 * ((1 + sp.cos(al)) / 2) * ((1 + sp.cos(be)) / 2)))) and zero(sp.cos(sp.pi / 4) ** 2 - sp.cos(sp.pi / 3)))
aa, bb = 0.06, 0.08
ck("発展2 (3) 小さい角では θ ≈ √(α² + β²)：0.06 と 0.08 rad で 0.100", near(2 * math.acos(math.cos(aa / 2) * math.cos(bb / 2)), 0.1, 2e-5))
axis = lambda A_: M([A_[2, 1] - A_[1, 2], A_[0, 2] - A_[2, 0], A_[1, 0] - A_[0, 1]])
gs = axis(Ry(be) * Rx(al))
ck("発展2 (3) 軸は (α, β, 0) の向きに近づく（R − R^T の成分は (α, β, −αβ/2) の2倍）", sp.series(gs[0].subs({al: a * t, be: b * t}), t, 0, 3).removeO().equals(2 * a * t) and sp.series(gs[1].subs({al: a * t, be: b * t}), t, 0, 3).removeO().equals(2 * b * t) and sp.series(gs[2].subs({al: a * t, be: b * t}), t, 0, 3).removeO().equals(-a * b * t**2))


# 発展3：壁と2つの物体（m が壁の側、M が外側。外向きを正）
def bounce(mb, ms_):
    vb, v_, cnt = -1.0, 0.0, 0
    while True:
        if v_ > vb + 1e-13:
            vb, v_ = ((mb - ms_) * vb + 2 * ms_ * v_) / (mb + ms_), ((ms_ - mb) * v_ + 2 * mb * vb) / (mb + ms_)
        elif v_ < -1e-13:
            v_ = -v_
        else:
            return cnt, vb, v_
        cnt += 1


mb, msm = sp.symbols("Mb ms", positive=True)
coll = M([[mb - msm, 2 * msm], [2 * mb, msm - mb]]) / (mb + msm)
Dg = sp.diag(sp.sqrt(mb), sp.sqrt(msm))
cA, sA = sp.sqrt(mb) / sp.sqrt(mb + msm), sp.sqrt(msm) / sp.sqrt(mb + msm)
ck("発展3 (1) X = √M V、Y = √m v で、衝突は tanθ = √(m/M) の直線についての折り返し", zero(sp.simplify(Dg * coll * Dg.inv() - M([[cA**2 - sA**2, 2 * sA * cA], [2 * sA * cA, sA**2 - cA**2]]))))
ck("発展3 (2) 回数は (N + 1)θ ≥ 180° となるいちばん小さい N（質量比 1、2、3、5、10、16、100、900 で追いかけた回数と一致）", all(bounce(q, 1)[0] == math.ceil(math.pi / math.atan(1 / math.sqrt(q)) - 1e-9) - 1 for q in (1, 2, 3, 5, 10, 16, 100, 900)))
n3_, vb3, vs3 = bounce(3.0, 1.0)
ck("発展3 (3) M = 3m：5回で終わり、最後は V = V0、v = 0", n3_ == 5 and near(vb3, 1, 1e-9) and near(vs3, 0, 1e-9))
seq, vb, v_ = [], M([-1, 0]), None
C3 = coll.subs({mb: 3, msm: 1}); Wl = sp.diag(1, -1); st = M([-1, 0])
for q in range(5):
    st = (C3 if q % 2 == 0 else Wl) * st
    seq.append(tuple(st))
ck("発展3 (3) M = 3m の途中 (V, v)/V0：(−1/2, −3/2)、(−1/2, 3/2)、(1/2, −3/2)、(1/2, 3/2)、(1, 0)", seq == [(-R(1, 2), -R(3, 2)), (-R(1, 2), R(3, 2)), (R(1, 2), -R(3, 2)), (R(1, 2), R(3, 2)), (1, 0)])
n100, vb100, vs100 = bounce(100.0, 1.0)
th100 = 0.1 - 0.001 / 3
ck("発展3 (3) M = 100m：θ ≈ 0.1 − 0.1³/3 = 0.09967、31θ ≈ 3.090 < π < 32θ ≈ 3.189 → 31回", n100 == 31 and near(th100, 0.09967, 5e-6) and near(31 * th100, 3.090, 5e-4) and near(32 * th100, 3.189, 5e-4) and 31 * th100 < math.pi < 32 * th100)

ck("発展3 数値の注意：π/0.1 ≈ 31.4、π/0.09967 ≈ 31.5 で、どちらも31回", near(math.pi / 0.1, 31.4, 0.05) and near(math.pi / th100, 31.5, 0.05) and math.ceil(math.pi / 0.1) - 1 == 31 == math.ceil(math.pi / th100) - 1)

# 発展4：光を失わない鏡
rng = lambda: complex(random.uniform(-1, 1), random.uniform(-1, 1))
beta0, alp0 = 0.7, 0.4
U0 = [[math.cos(beta0), 1j * math.sin(beta0)], [1j * math.sin(beta0), math.cos(beta0)]]
hi = lambda p, q: p[0].conjugate() * q[0] + p[1].conjugate() * q[1]
nrm = lambda p: abs(p[0]) ** 2 + abs(p[1]) ** 2
ok4 = True
for _ in range(50):
    zz, ww = (rng(), rng()), (rng(), rng())
    re_ = (nrm((zz[0] + ww[0], zz[1] + ww[1])) - nrm(zz) - nrm(ww)) / 2
    im_ = -(nrm((zz[0] + 1j * ww[0], zz[1] + 1j * ww[1])) - nrm(zz) - nrm(ww)) / 2
    ok4 &= abs(complex(re_, im_) - hi(zz, ww)) < 1e-12
    Uz = [U0[0][0] * zz[0] + U0[0][1] * zz[1], U0[1][0] * zz[0] + U0[1][1] * zz[1]]
    ok4 &= abs(nrm(Uz) - nrm(zz)) < 1e-12
ck("発展4 (1) ⟨z, w⟩ の実部は |z + w|²、虚部は |z + iw|² から決まる（乱数50組）、U は大きさを変えない", ok4)
rr_, tt_ = sp.symbols("r_ t_", positive=True); dl = sp.symbols("delta", real=True)
Ug = M([[rr_, tt_ * sp.exp(i * dl)], [tt_ * sp.exp(i * dl), rr_]])
off = sp.simplify((Ug.H * Ug)[0, 1])
ck("発展4 (2) 両側で同じ鏡：U†U の右上 = 2rt cos δ → 位相の差 δ = ±90°", zero(sp.simplify(off.rewrite(sp.cos) - 2 * rr_ * tt_ * sp.cos(dl))))
sb_, cb_ = sp.sin(be), sp.cos(be)
Ub = M([[cb_, i * sb_], [i * sb_, cb_]])
out = Ub * sp.diag(sp.exp(i * ph), 1) * Ub * M([1, 0])
I2o = lambda bv, pv: abs(complex(out[1].subs({be: bv, ph: pv}).evalf())) ** 2
I1o = lambda bv, pv: abs(complex(out[0].subs({be: bv, ph: pv}).evalf())) ** 2
ck("発展4 (3) 出口2の強さ sin²2β cos²(φ/2)、出口1は 1 − それ。すべて出口2へ行くのは β = 45°、φ = 0", all(near(I2o(bv, pv), (math.sin(2 * bv) * math.cos(pv / 2)) ** 2, 1e-12) and near(I1o(bv, pv) + I2o(bv, pv), 1, 1e-12) for bv in (0.3, math.pi / 4, 1.2) for pv in (0.0, 0.8, 2.0, math.pi)))
ck("発展4 (3) 反射が 80%（sin²β = 1/5）の鏡では、出口2は最大で 4·(4/5)(1/5) = 16/25 = 64%", 4 * R(4, 5) * R(1, 5) == R(16, 25))

# 発展5：いちばん近い2次式（−1 ≤ x ≤ 1、f = cos(πx/2)）
fc = lambda q: math.cos(math.pi * q / 2)
c5 = 8 / (3 * math.pi) - 32 / math.pi**3
A5 = 15 / math.pi - 180 / math.pi**3
ck("発展5 (2) ⟨1, f⟩ = 4/π、⟨x, f⟩ = 0、⟨x² − 1/3, f⟩ = 8/(3π) − 32/π³、|x² − 1/3|² = 8/45", near(simpson(fc, -1, 1), 4 / math.pi, 1e-10) and near(simpson(lambda q: q * fc(q), -1, 1), 0, 1e-12) and near(simpson(lambda q: (q * q - 1 / 3) * fc(q), -1, 1), c5, 1e-10) and sp.integrate((x**2 - R(1, 3)) ** 2, (x, -1, 1)) == R(8, 45))
ck("発展5 (2) p(x) = 2/π + (15/π − 180/π³)(x² − 1/3) ≈ 0.980 − 1.031x²", near(A5, 45 / 8 * c5, 1e-12) and near(A5, -1.031, 5e-4) and near(2 / math.pi - A5 / 3, 0.980, 5e-4))
err = 1 - 8 / math.pi**2 - 45 / 8 * c5**2
pf = lambda q: 2 / math.pi + A5 * (q * q - 1 / 3)
tf = lambda q: 1 - math.pi**2 * q * q / 8
eT = simpson(lambda q: (fc(q) - tf(q)) ** 2, -1, 1)
ck(f"発展5 (3) |f|² = 1、いちばん小さい |f − p|² = 1 − 8/π² − (45/8)(…)² ≈ 0.0006（{err:.5f}）、|f − p| ≈ 0.024", near(simpson(lambda q: fc(q) ** 2, -1, 1), 1, 1e-10) and near(err, simpson(lambda q: (fc(q) - pf(q)) ** 2, -1, 1), 1e-10) and near(err, 0.0006, 5e-5) and near(math.sqrt(err), 0.024, 5e-4))
ck(f"発展5 (3) テイラー展開 1 − π²x²/8：x = 1 で −0.234、|f − 展開|² ≈ {eT:.4f} で、いちばん近い2次式の約20倍", near(tf(1), -0.234, 5e-4) and near(pf(1), -0.050, 6e-4) and near(eT, 0.0125, 1e-4) and 19 < eT / err < 22)
ck("発展5 (3) 数を与える：1/π = 0.31831、1/π² = 0.10132、1/π³ = 0.032252", near(1 / math.pi, 0.31831, 5e-6) and near(1 / math.pi**2, 0.10132, 5e-6) and near(1 / math.pi**3, 0.032252, 5e-7) and near(1 - 8 * 0.10132 - 45 / 8 * (8 / 3 * 0.31831 - 32 * 0.032252) ** 2, 0.0006, 5e-5))

# ───────── 総合1：輪につながれた3つのおもり ─────────
Kr = ring
e0, e1, e2 = M([1, 1, 1]) / s3, M([2, -1, -1]) / sp.sqrt(6), M([0, 1, -1]) / s2
Q = e0.row_join(e1).row_join(e2)
ck("総合1 (1)(2) K = (2 −1 −1; …)、det K = 0、階数2、K u = b は b1 + b2 + b3 = 0 のときだけ解がある", Kr.det() == 0 and Kr.rank() == 2 and Kr.T * M([1, 1, 1]) == sp.zeros(3, 1))
b1_, b2_ = sp.symbols("b1_ b2_")
ck("総合1 (2) b = (F, −F, 0)/k の解は (F/(3k))(1, −1, 0) + s(1, 1, 1)", zero(Kr * M([R(1, 3), -R(1, 3), 0]) - M([1, -1, 0])))
g1_ = M([1, 0, 0]) - e0.dot(M([1, 0, 0])) * e0
g2_ = M([0, 1, 0]) - e0.dot(M([0, 1, 0])) * e0 - e1.dot(M([0, 1, 0])) * e1
ck("総合1 (3) (1,1,1)、(1,0,0)、(0,1,0) の直交化で e1 = (2, −1, −1)/√6、e2 = (0, 1, −1)/√2、Q^T Q = I", zero(g1_ / g1_.norm() - e1) and zero(g2_ / g2_.norm() - e2) and zero(Q.T * Q - I3))
ck("総合1 (4) Q^T K Q = diag(0, 3, 3)", zero(sp.simplify(Q.T * Kr * Q - sp.diag(0, 3, 3))))
v0 = sp.symbols("v0", positive=True); wr = sp.sqrt(3 * k / m)
us = M([v0 * t / 3 + 2 * v0 / (3 * wr) * sp.sin(wr * t)] + [v0 * t / 3 - v0 / (3 * wr) * sp.sin(wr * t)] * 2)
ck("総合1 (5) おもり1をはじく：u1 = v0t/3 + (2v0/3ω)sin ωt、u2 = u3 = v0t/3 − (v0/3ω)sin ωt、ω = √(3k/m)", zero(sp.simplify(m * us.diff(t, 2) + k * Kr * us)) and us.subs(t, 0) == sp.zeros(3, 1) and zero(sp.simplify(us.diff(t).subs(t, 0) - M([v0, 0, 0]))))
ck("総合1 (5) おもり1の速度の最小値 v0/3 − 2v0/3 = −v0/3（いったん逆向きに動く）", R(1, 3) - R(2, 3) == -R(1, 3))
Sh = M([[0, 0, 1], [1, 0, 0], [0, 1, 0]])
ck("総合1 (6) 番号を1つずらす行列 S：S^T S = I、S³ = I、det S = 1、SK = KS", Sh.T * Sh == I3 and Sh**3 == I3 and Sh.det() == 1 and Sh * Kr == Kr * Sh)
wz = -R(1, 2) + i * s3 / 2
cpl, cmi = M([1, wz, sp.conjugate(wz)]) / s3, M([1, sp.conjugate(wz), wz]) / s3
Uc = e0.row_join(cpl).row_join(cmi)
ck("総合1 (7) U = [e0 c+ c−] はユニタリ行列、U†KU = diag(0, 3, 3)", zero((Uc.H * Uc - I3).applyfunc(sp.expand)) and zero((Uc.H * Kr * Uc - sp.diag(0, 3, 3)).applyfunc(sp.expand)))
ck("総合1 (8) c+ の振動：u_n = A cos(ωt − 2π(n−1)/3)。1 → 2 → 3 の順に山が来て、2乗の和は 3A²/2 で一定", all(near(complex((s3 * cpl[q] * sp.exp(-i * tv)).evalf()).real, math.cos(tv - 2 * math.pi * q / 3), 1e-12) for q in range(3) for tv in (0.2, 1.0, 2.2)) and near(sum(math.cos(0.7 - 2 * math.pi * q / 3) ** 2 for q in range(3)), 1.5, 1e-12))
ck("総合1 (8) c+ の e1、e2 での成分は (1, i)/√2：(q1, q2) は本編の (1, i) と同じ円を回る", zero(sp.expand((e1.T * cpl)[0] - 1 / s2)) and zero(sp.expand((e2.T * cpl)[0] - i / s2)))
fs = [lambda q: 1, lambda q: sp.cos(2 * sp.pi * q), lambda q: sp.sin(2 * sp.pi * q)]
disc = M(3, 3, lambda p, q: sum(fs[p](R(j, 3)) * fs[q](R(j, 3)) for j in range(3)) / 3)
fsn = [lambda q: 1.0, lambda q: math.cos(2 * math.pi * q), lambda q: math.sin(2 * math.pi * q)]
want = [[1, 0, 0], [0, .5, 0], [0, 0, .5]]
ck("総合1 (9) 1、cos(2πx/L)、sin(2πx/L) の内積は diag(L, L/2, L/2)、3点の和 × L/3 とちょうど同じ", zero(disc - sp.diag(1, R(1, 2), R(1, 2))) and all(near(simpson(lambda q: fsn[p](q) * fsn[r_](q), 0, 1, 200), want[p][r_], 1e-9) for p in range(3) for r_ in range(3)))
ck("総合1 (9) 3点 0, L/3, 2L/3 での 1、cos、sin の値は e0、e1、e2 に比例（√3、√6/2、√6/2 倍）", all(zero(M([fs[p](R(j, 3)) for j in range(3)]) - cf * ev) for p, cf, ev in ((0, s3, e0), (1, sp.sqrt(6) / 2, e1), (2, sp.sqrt(6) / 2, e2))))
ck("総合1 (5) はじくと q0' = v0/√3、q1' = 2v0/√6、q2' = 0", zero(Q.T * M([1, 0, 0]) - M([1 / s3, 2 / sp.sqrt(6), 0])))
ck("総合1 (9) 3点での値：cos(4πx/L) は cos(2πx/L) と、sin(4πx/L) は −sin(2πx/L) と同じ", all(zero(sp.simplify(sp.cos(4 * sp.pi * R(j, 3)) - sp.cos(2 * sp.pi * R(j, 3)))) and zero(sp.simplify(sp.sin(4 * sp.pi * R(j, 3)) + sp.sin(2 * sp.pi * R(j, 3)))) for j in range(3)))

# ───────── 総合2：4つの明るさの記録 ─────────
H = M([[1, 1, 1, 0], [1, 1, -1, 0], [1, -1, 0, 1], [1, -1, 0, -1]])
x4 = M([9, 7, 4, 0])
ck("総合2 (1) (9, 7, 4, 0) = 5h0 + 3h1 + 1h2 + 2h3", H * M([5, 3, 1, 2]) == x4)
Hq = M([[R(1, 2), R(1, 2), 1 / s2, 0], [R(1, 2), R(1, 2), -1 / s2, 0], [R(1, 2), -R(1, 2), 0, 1 / s2], [R(1, 2), -R(1, 2), 0, -1 / s2]])
cc = Hq.T * x4
ck("総合2 (2)(3) Q^T Q = I、成分 (10, 6, √2, 2√2)、2乗の和 146 = |x|²", zero(sp.simplify(Hq.T * Hq - sp.eye(4))) and zero(sp.simplify(cc - M([10, 6, s2, 2 * s2]))) and x4.dot(x4) == 146)
ck("総合2 (4) 小さい2つを捨てると (8, 8, 2, 2)、ずれの2乗 10 = 2 + 8", zero(sp.simplify(Hq * M([10, 6, 0, 0]) - M([8, 8, 2, 2]))) and (x4 - M([8, 8, 2, 2])).dot(x4 - M([8, 8, 2, 2])) == 10)
Av = (Hq * sp.diag(1, 1, 0, 0) * Hq.T).applyfunc(sp.simplify)
ck("総合2 (5) となりどうしの平均の行列 = Q diag(1,1,0,0) Q^T、A² = A、階数2", Av == M([[R(1, 2), R(1, 2), 0, 0], [R(1, 2), R(1, 2), 0, 0], [0, 0, R(1, 2), R(1, 2)], [0, 0, R(1, 2), R(1, 2)]]) and Av**2 == Av and Av.rank() == 2)
stepv = [[1, 1, 1, 1], [1, 1, -1, -1], [s2, -s2, 0, 0], [0, 0, s2, -s2]]
ck("総合2 (6) 4つの階段の関数は [0, 1) で正規直交（幅 1/4 の4区間の和）", M(4, 4, lambda p, q: sum(stepv[p][j] * stepv[q][j] for j in range(4)) * R(1, 4)) == sp.eye(4))
step_in = lambda lo, mi, hi_, amp: amp * (sp.integrate(x, (x, lo, mi)) - sp.integrate(x, (x, mi, hi_)))
c0, cs1 = sp.integrate(x, (x, 0, 1)), step_in(0, R(1, 2), 1, 1)
cs2, cs3 = step_in(0, R(1, 4), R(1, 2), s2), step_in(R(1, 2), R(3, 4), 1, s2)
ck("総合2 (7) f(x) = x の成分 1/2、−1/4、−√2/16、−√2/16", (c0, cs1) == (R(1, 2), -R(1, 4)) and zero(cs2 + s2 / 16) and zero(cs3 + s2 / 16))
e_dir = sum(sp.integrate((x - R(2 * j + 1, 8)) ** 2, (x, R(j, 4), R(j + 1, 4))) for j in range(4))
ck("総合2 (7) 4段の階段 1/8、3/8、5/8、7/8、|f − 階段|² = 1/3 − (1/4 + 1/16 + 1/64) = 1/192", e_dir == R(1, 192) and R(1, 3) - R(1, 4) - R(1, 16) - R(1, 64) == R(1, 192) and [c0 + p * cs1 + q * s2 * cs2 for p, q in ((1, 1), (1, -1))] == [R(1, 8), R(3, 8)] and [sp.simplify(c0 - cs1 + q * s2 * cs3) for q in (1, -1)] == [R(5, 8), R(7, 8)])
ck("総合2 (8) 段を半分にするたびに足される 1/4^(j+2)、全部で 1/4 + 1/16 + 1/64 + … = 1/3 = |f|²", all(2**j * (2 ** R(j, 2) * R(1, 2 ** (j + 1)) ** 2) ** 2 == R(1, 4 ** (j + 2)) for j in range(6)) and R(1, 4) / (1 - R(1, 4)) == R(1, 3))
ck("総合2 (8) 段の数 2^n のずれの2乗 1/(12·4^n)。大きさを 0.001 以下にするには 2^n ≥ 289 → 512 段", all(sum(sp.integrate((x - R(2 * j + 1, 2 * 2**q)) ** 2, (x, R(j, 2**q), R(j + 1, 2**q))) for j in range(2**q)) == R(1, 12 * 4**q) for q in range(0, 4)) and 1 / math.sqrt(12) / 256 > 0.001 >= 1 / math.sqrt(12) / 512 and near(1000 / math.sqrt(12), 288.7, 0.05))
ck("総合2 (9) 1 と √3(2x − 1) は正規直交、x = 1/2 + (1/(2√3))·√3(2x − 1)", sp.integrate(3 * (2 * x - 1) ** 2, (x, 0, 1)) == 1 and sp.integrate(s3 * (2 * x - 1), (x, 0, 1)) == 0 and sp.expand(R(1, 2) + s3 * (2 * x - 1) / (2 * s3) - x) == 0)

# ───────── 読み物 ─────────
ck("読み物 第1章 板：A = (1 1; 0 4.0)、(800, 1000) → (550, 250) N（本編 第1節と同じ場面）", M([[1, 1], [0, 4]]).solve(M([800, 1000])) == M([550, 250]))
Rs = M([[0, -1], [1, 0]]); Sx = M([[2, 0], [0, 1]])
ck("読み物 第1章 引きのばしと90°回転の順番：e_x の行き先は (0, 1) と (0, 2)", Sx * Rs * M([1, 0]) == M([0, 1]) and Rs * Sx * M([1, 0]) == M([0, 2]))
ck("読み物 第2章 (3, 1) = 2(1, 1) + 1(1, −1)", 2 * M([1, 1]) + M([1, -1]) == M([3, 1]))
ck("読み物 第3章 図の行列 (2 1; 0.5 1.5) の行列式 2.5、列を平行にした (2 4; 0.5 1) は0", M([[2, 1], [R(1, 2), R(3, 2)]]).det() == R(5, 2) and M([[2, 4], [R(1, 2), 1]]).det() == 0)
Kb = M([[2, -1], [-1, 2]]); Pb = M([[1, 1], [1, -1]])
ck("読み物 第4章 2つのおもり：P^{-1}KP = diag(1, 3)", Pb.inv() * Kb * Pb == sp.diag(1, 3))
ck("読み物 第4章 軸を30°回す：(2.0, 2.5) → (2.98, 1.17)、大きさの2乗はどちらも 10.25", near((rot(-sp.pi / 6) * M([2, 2.5]))[0], 2.98, 5e-3) and near((rot(-sp.pi / 6) * M([2, 2.5]))[1], 1.165, 5e-3) and near(((rot(-sp.pi / 6) * M([2, 2.5])).norm()) ** 2, 10.25, 1e-9))
ck("読み物 第5章 (1, i) は共役なしで0、共役ありで2", 1 + i**2 == 0 and sp.simplify(hip(M([1, i]), M([1, i]))) == 2)
ck("読み物 第5章 f = 2s1 + 0.5s3：⟨s1 s2⟩ = 0、(2/L)⟨s3, f⟩ = 0.5、最大値の目安 f(L/2) = 1.5", near(simpson(lambda q: math.sin(math.pi * q) * math.sin(2 * math.pi * q), 0, 1), 0, 1e-12) and near(2 * simpson(lambda q: math.sin(3 * math.pi * q) * (2 * math.sin(math.pi * q) + 0.5 * math.sin(3 * math.pi * q)), 0, 1), 0.5, 1e-9) and near(2 - 0.5, 1.5, 1e-12))
ck("読み物 第5章 (1, 1) の複素振幅の往復 = 2つの円の重ね合わせ、(1, 0) = (e+ + e−)/√2", zero((ep + em) / s2 - M([1, 0])))

ck("読み物 第1章 掃き出し：x + y = 2 と 2x + 2y = 4 は無数、= 5 は解なし、x − y = 0 なら (1, 1) だけ", M([[1, 1, 2], [2, 2, 4]]).rref()[1] == (0,) and M([[1, 1, 2], [2, 2, 5]]).rref()[1] == (0, 2) and M([[1, 1], [1, -1]]).solve(M([2, 0])) == M([1, 1]))
ck("読み物 第2章・第4章 (3, 1) の (1,1)・(1,−1) での成分 (2, 1) の2乗の和 5 は、長さの2乗 10 とちがう", 2**2 + 1**2 == 5 and 3**2 + 1**2 == 10)
ck("読み物 第2章 床の上の3つ：(1, 1, 0) = (1, 0, 0) + (0, 1, 0)、z 成分はいつも0", M([1, 0, 0]) + M([0, 1, 0]) == M([1, 1, 0]) and M([[1, 0, 1], [0, 1, 1], [0, 0, 0]]).rank() == 2)
ck("読み物 第3章 つぶす行列 (2 4; 0.5 1)：(2, −1) の向きが0になり、同じ点に集まる", M([[2, 4], [R(1, 2), 1]]) * M([2, -1]) == sp.zeros(2, 1) and M([[2, 4], [R(1, 2), 1]]).rank() == 1)
ck("読み物 第3章 2倍に引きのばす行列 2I の面積の倍率は 4 = 2²（2 ではない）", (2 * I2).det() == 4)
ck("読み物 第4章 v2 = (2, 2) から e1 = (1, 0) の向きの部分 (2, 0) を引くと (0, 2) が残り、直交する", M([2, 2]) - M([1, 0]).dot(M([2, 2])) * M([1, 0]) == M([0, 2]))
ck("読み物 第4章 2つの単振動の角振動数は √(k/m) と √(3k/m) で、比 √3 ≈ 1.73", near(math.sqrt(3), 1.73, 5e-3))
ck("読み物 第5章 図5.2 の s1·s2 は 0〜L/2 で正、L/2〜L で負、面積はどちらも 2L/(3π) ≈ 0.21L", near(simpson(lambda q: math.sin(math.pi * q) * math.sin(2 * math.pi * q), 0, 0.5), 2 / (3 * math.pi), 1e-9) and near(simpson(lambda q: math.sin(math.pi * q) * math.sin(2 * math.pi * q), 0.5, 1), -2 / (3 * math.pi), 1e-9) and near(2 / (3 * math.pi), 0.21, 5e-3))
ck("読み物 第5章 大きさの2乗は (L/2)(2² + 0.5²) = 2.125L", near(simpson(lambda q: (2 * math.sin(math.pi * q) + 0.5 * math.sin(3 * math.pi * q)) ** 2, 0, 1), 2.125, 1e-9))

print("すべて OK" if ng == 0 else f"NG が {ng} 件")
sys.exit(1 if ng else 0)
