#!/usr/bin/env python3
"""問題集 第9巻「線形代数Ⅱ」発展1〜5・総合1 の検算（丙）。
問題文の答え・解説の途中の結果・確かめ・「よくある誤り」の値・図の数値を、解説の式をなぞらずに確かめる。
式は SymPy で、動きは運動方程式を短いきざみで追う計算（ルンゲ-クッタ）と、数値の固有値で確かめる。
使い方: python3 -B ja/problems/p09/checks/check_p09_hatten.py   （各行が OK なら合格）"""
import math

import numpy as np
import sympy as sp

ok_all = True
pi = math.pi
R = sp.Rational
sq = sp.sqrt
Mx = sp.Matrix


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    d = a - b
    if isinstance(d, sp.MatrixBase):
        return all(sp.simplify(e) == 0 for e in d)
    return sp.simplify(d) == 0


def near(a, b, tol):
    return abs(float(a) - float(b)) <= tol


def rnd(x, n):
    """丸める前の値を四捨五入して、小数 n けたにする"""
    return math.floor(float(x) * 10**n + 0.5) / 10**n


def rk4(f, y0, t1, n):
    """y' = f(t, y) を 0 から t1 まで n 等分で追い、すべての時刻の値を返す"""
    h = t1 / n
    y = np.array(y0, float)
    out = [y]
    for i in range(n):
        t = i * h
        k1 = f(t, y)
        k2 = f(t + h / 2, y + h / 2 * k1)
        k3 = f(t + h / 2, y + h / 2 * k2)
        k4 = f(t + h, y + h * k3)
        y = y + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        out.append(y)
    return np.array(out)


# ══ 発展1　間隔をおいてたたかれるおもり ═══════════════════════════
def kicks(s, x, w, n):
    """「w だけ進む → 新しい位置に比例してたたかれる」を n 回、行列を使わずにたどる"""
    out = [(x, w)]
    for _ in range(n):
        x = x + w
        w = w - s * x
        out.append((x, w))
    return out


s = sp.symbols("s", positive=True)
A = Mx([[1, 1], [-s, 1 - s]])
x_, w_ = sp.symbols("x w")
st = kicks(s, x_, w_, 1)[1]
check("発展1 (1) 1回分の (x, w) の変化が行列 (1 1; −s 1−s)", eq(A * Mx([x_, w_]), Mx(st)))
check("発展1 (1) トレース 2−s、行列式1、判別式 s(s−4)", eq(A.trace(), 2 - s) and eq(A.det(), 1) and eq((2 - s)**2 - 4, s * (s - 4)))


def reach(v, n=4000):
    """いろいろな始まりから n 回たたいたあいだの、位置と w のいちばん大きな値"""
    return max(max(abs(a), abs(b)) for q in ((1, 0), (0, 1), (1, -1), (.3, .8)) for a, b in kicks(v, *q, n))


check("発展1 (1) s = 0.01〜3.99 では 4000 回たたいても範囲の中、s = 4、4.01、5 では大きくなり続ける",
      all(reach(v) < 300 for v in (.01, .5, 1, 2, 3, 3.9, 3.99)) and reach(4.0) > 1.5e4 and reach(4.01, 400) > 1e6 and reach(5.0, 100) > 1e6)
N4 = A.subs(s, 4) + sp.eye(2)
check("発展1 (1) s = 4：N = (2 1; −4 −2)、N² = 0、N(1,0) = (2,−4)、固有ベクトルは (1,−2) の向きだけ",
      N4 == Mx([[2, 1], [-4, -2]]) and N4**2 == sp.zeros(2) and N4 * Mx([1, 0]) == Mx([2, -4]) and len(N4.nullspace()) == 1 and N4 * Mx([1, -2]) == sp.zeros(2, 1))
check("発展1 (1) s = 4 で (1,0) から始めると (−1)^n (1−2n, 4n)（n = 0〜12）",
      kicks(4, 1, 0, 12) == [((-1)**n * (1 - 2 * n), (-1)**n * 4 * n) for n in range(13)])
check("発展1 (1) s > 4 の固有値は負の実数2つで、一方は −1 より小さい（s = 4.2、5、9）",
      all((lambda e: max(abs(e.imag)) < 1e-12 and max(e.real) < 0 and min(e.real) < -1 < max(e.real))(np.linalg.eigvals(np.array([[1, 1], [-v, 1 - v]], complex))) for v in (4.2, 5, 9)))
for v, n, deg in ((1, 6, 60), (2, 4, 90), (3, 3, 120)):
    back = [k for k in range(1, 13) if all(kicks(v, *q, k)[-1] == q for q in ((1, 0), (0, 1)))]
    alone = [k for k in range(1, n) for q in ((1, 0), (0, 1), (1, -1), (2, -3), (1, 5)) if kicks(v, *q, k)[-1] == q]
    check(f"発展1 (2) s = {v} では {n} 回ごとに元に戻り、それより少ない回数では戻らない。cosφ = 1−s/2 の角は {deg}°",
          back == list(range(n, 13, n)) and not alone and near(math.degrees(math.acos(1 - v / 2)), deg, 1e-9))
check("発展1 (2) 図1の点：s=1 の6点、s=2 の4点、s=3 の3点",
      kicks(1, 1, 0, 5) == [(1, 0), (1, -1), (0, -1), (-1, 0), (-1, 1), (0, 1)] and kicks(2, 1, 0, 4) == [(1, 0), (1, -2), (-1, 0), (-1, 2), (1, 0)]
      and kicks(3, 1, 0, 3) == [(1, 0), (1, -3), (-2, 3), (1, 0)])
tau, w0 = sp.symbols("tau omega0", positive=True)
ph = 2 * sp.asin(w0 * tau / 2)
check("発展1 (3) sin(φ/2) = ω0τ/2 と cosφ = 1 − (ω0τ)²/2 は同じ、φ/τ → ω0、τ/sinφ → 1/ω0、tan(φ/2) → 0",
      eq(sp.expand_trig(sp.cos(ph)), 1 - (w0 * tau)**2 / 2) and sp.limit(ph / tau, tau, 0) == w0 and eq(sp.limit(tau / sp.sin(ph), tau, 0), 1 / w0) and sp.limit(sp.tan(ph / 2), tau, 0) == 0)


def short(w, x0, v0, T, n):
    """k = κ/τ = m w² を保ち、時刻 T までに n 回たたいたあとの位置"""
    ta = T / n
    return kicks((w * ta)**2, x0, ta * v0, n)[-1][0]


check("発展1 (3) 間隔を短くすると、位置は x0 cosω0t + (v0/ω0) sinω0t に近づく（たたく回数を10倍にすると、ずれは約1/10）",
      (lambda ex, d: d[1] < 2e-3 and 8 < d[0] / d[1] < 12)(.7 * math.cos(1.3 * 5) - .4 / 1.3 * math.sin(1.3 * 5),
      [abs(short(1.3, .7, -.4, 5, n) - (.7 * math.cos(6.5) - .4 / 1.3 * math.sin(6.5))) for n in (300, 3000)]))
pp = sp.symbols("phi", positive=True)
check("発展1 (3) C2 = x0 (1−cosφ)/sinφ + τv0/sinφ で、(1−cosφ)/sinφ = tan(φ/2)", near(((1 - sp.cos(pp)) / sp.sin(pp) - sp.tan(pp / 2)).subs(pp, .83), 0, 1e-12))
per = lambda n: (2 * pi / n)**2
check("発展1 (3) 1周期に4回なら s = 2.47 < 4 で逃げず、3回なら s = 4.39 > 4 で逃げる。境目は π 回", per(4) < 4 < per(3) and rnd(per(3), 2) == 4.39 and near(per(pi), 4, 1e-12) and reach(per(4)) < 50 and reach(per(3), 100) > 1e20)
ev3 = np.linalg.eigvals(np.array([[1, 1], [-per(3), 1 - per(3)]])).real
check("発展1 確かめ 1周期に3回：固有値の1つは約 −1.84、10回で約455倍", rnd(min(ev3), 2) == -1.84 and rnd(min(ev3)**10, 0) == 455)
wr = Mx([[1, 1], [-s, 1]])
check("発展1 誤り1：行列式 1+s、固有値の大きさ √(1+s)、s=2 で (1,0) から4回で (−7,8)", eq(wr.det(), 1 + s) and near(max(abs(np.linalg.eigvals(np.array([[1, 1], [-2., 1]])))), 3**.5, 1e-12) and wr.subs(s, 2)**4 * Mx([1, 0]) == Mx([-7, 8]))
check("発展1 誤り2：s=4 の x は 1, 1, −3, 5, −7", [p[0] for p in kicks(4, 1, 0, 4)] == [1, 1, -3, 5, -7])
check("発展1 誤り3：φ ≈ ω0τ < π とすると1周期に2回より多く。境目では ω0τ = 2", near(2 * pi / pi, 2, 1e-12) and near(per(pi)**.5, 2, 1e-12))
check("発展1 もう一歩：周期の約3分の1（1/π = 0.318）", near(1 / pi, 1 / 3, .02))

# ══ 発展2　回る鞍の上の玉 ═════════════════════════════════════
lam, Om, m, t, a = sp.symbols("lambda Omega m t a", positive=True)
X, Y = sp.symbols("x y", real=True)
U = m * w0**2 * (X**2 - Y**2) / 2
g_, R_ = sp.symbols("g R", positive=True)
check("発展2 mgh = m(g/R)(x²−y²)/2", eq(m * g_ * (X**2 - Y**2) / (2 * R_), U.subs(w0, sq(g_ / R_))))
check("発展2 (1) U の行列の固有値は mω0²、−mω0²、力は (−mω0²x, mω0²y)", sp.hessian(U, (X, Y)) == sp.diag(m * w0**2, -m * w0**2) and eq(-U.diff(X), -m * w0**2 * X) and eq(-U.diff(Y), m * w0**2 * Y))
yy = (sp.exp(w0 * t) + sp.exp(-w0 * t)) / 2
check("発展2 (1) y = (y0/2)(e^{ω0t}+e^{−ω0t}) は y''=ω0²y、y(0)=y0、y'(0)=0", eq(yy.diff(t, 2), w0**2 * yy) and yy.subs(t, 0) == 1 and yy.diff(t).subs(t, 0) == 0)
vx, vy = sp.symbols("vx vy", real=True)
Ov = Mx([0, 0, Om])
r3, v3 = Mx([X, Y, 0]), Mx([vx, vy, 0])
acc = (Mx([-U.diff(X), -U.diff(Y), 0]) - 2 * m * Ov.cross(v3) - m * Ov.cross(Ov.cross(r3))) / m
ax = 2 * Om * vy + (Om**2 - w0**2) * X
ay = -2 * Om * vx + (Om**2 + w0**2) * Y
check("発展2 (2) 外積から出した成分の式", eq(acc, Mx([ax, ay, 0])))


def inertial(Omn, y0, T, n):
    """止まった座標系で、回る鞍の力を直接受ける玉を追い、最後に回る座標系の位置に直す（ω0 = 1）"""
    def f(tt, y):
        cc, ss = math.cos(Omn * tt), math.sin(Omn * tt)
        xr, yr = cc * y[0] + ss * y[1], -ss * y[0] + cc * y[1]
        fx, fy = -xr, yr
        return np.array([y[2], y[3], cc * fx - ss * fy, ss * fx + cc * fy])
    q = np.array([y0[0], y0[1], y0[2] - Omn * y0[1], y0[3] + Omn * y0[0]])
    o = rk4(f, q, T, n)
    th = Omn * np.linspace(0, T, n + 1)
    return np.cos(th) * o[:, 0] + np.sin(th) * o[:, 1], -np.sin(th) * o[:, 0] + np.cos(th) * o[:, 1]


def rotating(Omn, y0, T, n, cor=1.0):
    return rk4(lambda tt, y: np.array([y[2], y[3], cor * 2 * Omn * y[3] + (Omn**2 - 1) * y[0], -cor * 2 * Omn * y[2] + (Omn**2 + 1) * y[1]]), y0, T, n)


p1 = inertial(1.2, (0, 1, 0, 0), 20, 20000)
p2 = rotating(1.2, (0, 1, 0, 0), 20, 20000)
check("発展2 (2) 回る座標系の式が、止まった座標系で直接追った動きと一致（Ω = 1.2ω0）", np.allclose(p1[0], p2[:, 0], atol=1e-8) and np.allclose(p1[1], p2[:, 1], atol=1e-8))
Kd = Mx([[lam**2 - Om**2 + w0**2, -2 * Om * lam], [2 * Om * lam, lam**2 - Om**2 - w0**2]])
check("発展2 (2) 行列式 = (λ²+Ω²)² − ω0⁴", eq(sp.expand(Kd.det()), sp.expand((lam**2 + Om**2)**2 - w0**4)) and eq(sp.expand((lam**2 - Om**2)**2 + 4 * Om**2 * lam**2), sp.expand((lam**2 + Om**2)**2)))


def ev(Omn):
    return np.linalg.eigvals(np.array([[0, 0, 1, 0], [0, 0, 0, 1], [Omn**2 - 1, 0, 0, 2 * Omn], [0, Omn**2 + 1, -2 * Omn, 0]], float))


check("発展2 (2) Ω > ω0 では ±i√(Ω²−ω0²)、±i√(Ω²+ω0²) の4つで、すべて違う",
      all(np.allclose(sorted(ev(o).imag), sorted([sg * math.sqrt(o * o + d) for sg in (1, -1) for d in (1, -1)])) and max(abs(ev(o).real)) < 1e-9 for o in (1.05, 1.2, 3)))
check("発展2 (2) Ω < ω0 では √(ω0²−Ω²) が正の実数の固有値", all(near(max(ev(o).real), math.sqrt(1 - o * o), 1e-9) for o in (0, .5, .9)))
check("発展2 (2) 長く追うと、Ω = 1.05ω0・1.2ω0 では範囲の中、0.95ω0 と ω0 では離れる",
      abs(rotating(1.05, (0, 1, 0, 0), 300, 30000)[:, :2]).max() < 30 and abs(p2[:, :2]).max() < 7 and abs(rotating(.95, (0, 1, 0, 0), 60, 6000)[:, :2]).max() > 1e6 and abs(rotating(1.0, (0, 1, 1, 0), 300, 30000)[-1, 0]) > 299)
cc = sp.symbols("c", positive=True)
check("発展2 (2) Ω = ω0 で x = Ωct、y = c が解", eq((ax.subs(w0, Om)).subs({vx: Om * cc, vy: 0, X: Om * cc * t, Y: cc}), 0) and eq((ay.subs(w0, Om)).subs({vx: Om * cc, vy: 0, X: Om * cc * t, Y: cc}), 0))
check("発展2 (2) R = 0.20 m で ω0 = 7.0 rad/s、1秒に約1.1回転", near(math.sqrt(9.8 / .20), 7.0, 1e-12) and rnd(7 / (2 * pi), 1) == 1.1)
Er = m * (vx**2 + vy**2) / 2 + m * ((w0**2 - Om**2) * X**2 - (w0**2 + Om**2) * Y**2) / 2
dE = Er.diff(X) * vx + Er.diff(Y) * vy + Er.diff(vx) * ax + Er.diff(vy) * ay
check("発展2 (3) E_r の時刻での微分は0、位置の部分 = U − mΩ²(x²+y²)/2", eq(sp.expand(dE), 0) and eq(sp.expand(Er - m * (vx**2 + vy**2) / 2), sp.expand(U - m * Om**2 * (X**2 + Y**2) / 2)))
Erw = Er + m * Om**2 * (X**2 + Y**2) / 2
dEw = Erw.diff(X) * vx + Erw.diff(Y) * vy + Erw.diff(vx) * ax + Erw.diff(vy) * ay
check("発展2 誤り3：鞍の U のままだと mΩ²(xx'+yy') が残る", eq(sp.expand(dEw), sp.expand(m * Om**2 * (X * vx + Y * vy))))
lim = rotating(1.2, (0, 1, 0, 0), 400, 40000)
check("発展2 確かめ：1 mm から始めて x は約 6.3 mm、y は約 3.9 mm の範囲", rnd(abs(lim[:, 0]).max(), 1) == 6.3 and rnd(abs(lim[:, 1]).max(), 1) == 3.9)
al, be = math.sqrt(1.44 - 1), math.sqrt(1.44 + 1)
tt = np.linspace(0, 20, 20001)
check("発展2 図2の曲線（2つの振動の和）が、追った動きと一致",
      np.allclose(1.2 / al * be**2 * np.sin(al * tt) - be / 1.2 * 1.44 * np.sin(be * tt), p2[:, 0], atol=1e-7) and np.allclose(be**2 * np.cos(al * tt) - 1.44 * np.cos(be * tt), p2[:, 1], atol=1e-7))
nc = rotating(1.2, (0, 1, 0, 0), 6, 6000, cor=0)
check("発展2 図2・誤り1：コリオリ力を除くと、x = 0 のまま y の向きへ離れる。x の向きも Ω > ω0 では離れる", abs(nc[:, 0]).max() == 0 and near(nc[-1, 1], math.cosh(be * 6), 1e-3) and abs(rotating(1.2, (1, 0, 0, 0), 10, 5000, cor=0)[-1, 0]) > 300)
fl = rk4(lambda q, y: np.array([y[2], y[3], 2 * y[3] + y[0], -2 * y[2] + y[1]]), (1, 0, 0, -1), 20, 20000)
check("発展2 誤り1：平らな面で床から見て止まっている玉は、回る座標系で円を描く（遠心力だけなら外へ）", np.allclose(np.hypot(fl[:, 0], fl[:, 1]), 1, atol=1e-7) and abs(rk4(lambda q, y: np.array([y[2], y[3], y[0], y[1]]), (1, 0, 0, -1), 5, 2000)[-1, 0]) > 50)
check("発展2 誤り2：Ω = 7.0 rad/s、c = 1 mm で 10 s 後に 7 cm", near(7.0 * 1e-3 * 10, .07, 1e-12))
drag = rk4(lambda q, y: np.array([y[2], y[3], 2.4 * y[3] + .44 * y[0] - .02 * y[2], -2.4 * y[2] + 2.44 * y[1] - .02 * y[3]]), (0, 1, 0, 0), 1500, 60000)
check("発展2 もう一歩：弱い抵抗があると、ゆっくり外へ離れる（Ω = 1.2ω0）", abs(drag[-6000:, :2]).max() > 5 * abs(drag[:6000, :2]).max())

# ══ 発展3　台車につるした2つの振り子 ═══════════════════════════
m0, gl, c = sp.symbols("m0 kappa c", positive=True)  # κ = mg/ℓ
Kc = gl * Mx([[2, -1, -1], [-1, 1, 0], [-1, 0, 1]])
Mc = sp.diag(m0, m, m)
xs, s1, s2 = sp.symbols("X s1 s2", real=True)
F3 = Mx([gl * (s1 - xs) + gl * (s2 - xs), -gl * (s1 - xs), -gl * (s2 - xs)])
check("発展3 (1) 運動方程式の行列（台車・おもり1・おもり2）", eq(-Kc * Mx([xs, s1, s2]), F3))
vs = [Mx([1, 1, 1]), Mx([0, 1, -1]), Mx([-2 * m / m0, 1, 1])]
ls = [0, gl / m, gl / m * (1 + 2 * m / m0)]
check("発展3 (1) 形 (1,1,1)・(0,1,−1)・(−2m/m0,1,1) と ω² = 0、g/ℓ、(g/ℓ)(1+2m/m0)", all(eq(Kc * v, l * Mc * v) for v, l in zip(vs, ls)))
check("発展3 (1) 質量をかけた内積はすべて0", all(eq((vs[i].T * Mc * vs[j])[0], 0) for i in range(3) for j in range(i)))
D_, S_ = s1 - s2, s1 + s2
check("発展3 (1) D''、S''、X'' と (S−2X)'' の式", eq((F3[1] - F3[2]) / m, -gl / m * D_) and eq((F3[1] + F3[2]) / m, -gl / m * (S_ - 2 * xs)) and eq(F3[0] / m0, gl / m0 * (S_ - 2 * xs)) and eq((F3[1] + F3[2]) / m - 2 * F3[0] / m0, -gl / m * (1 + 2 * m / m0) * (S_ - 2 * xs)))
x0 = Mx([0, a, 0])
co = [sp.simplify((v.T * Mc * x0)[0] / (v.T * Mc * v)[0]) for v in vs]
check("発展3 (2) 係数 ma/(m0+2m)、a/2、m0a/(2(m0+2m))、足すと (0,a,0)", eq(co[0], m * a / (m0 + 2 * m)) and eq(co[1], a / 2) and eq(co[2], m0 * a / (2 * (m0 + 2 * m))) and eq(sum((q * v for q, v in zip(co, vs)), sp.zeros(3, 1)), x0))
cn = [q.subs({m: 1, m0: 100, a: 1}) for q in co]
check("発展3 (2) m0 = 100m で a/102、a/2、(100/204)a ≈ 0.49a", cn == [R(1, 102), R(1, 2), R(100, 204)] and rnd(cn[2], 2) == .49)


def cart(m0n, cn_, T, n):
    """g/ℓ = 1、m = 1、おもり1を1だけずらして静かにはなす。(X, s1, s2, X', s1', s2')"""
    return rk4(lambda q, y: np.array([y[3], y[4], y[5], ((y[1] - y[0]) + (y[2] - y[0]) - cn_ * y[3]) / m0n, y[0] - y[1], y[0] - y[2]]), (0, 1, 0, 0, 0, 0), T, n)


run = cart(100, 0, 2 * pi * 110, 110 * 400)
e2 = np.array([run[i * 400:(i + 1) * 400, 2].max() for i in range(110)])  # 1往復ごとの、おもり2の振れ幅
e1 = np.array([run[i * 400:(i + 1) * 400, 1].max() for i in range(110)])
check("発展3 (2) 直接追うと、おもり2の振れ幅が最大・おもり1が最小になるのは約50往復のとき。約100往復でもどる", 47 <= e2.argmax() <= 53 and 47 <= e1[:90].argmin() <= 53 and e2.max() > .97 and e1[:90].min() < .05 and e2[98:102].min() < .05)
check("発展3 (2) 近似しない回数 1/[2(√1.02−1)] = 50.2、誤りの100回", rnd(1 / (2 * (math.sqrt(1.02) - 1)), 1) == 50.2 and near(1 / (math.sqrt(1.02) - 1), 100, 1))
eps = sp.symbols("epsilon", positive=True)
check("発展3 (2) √(1+2m/m0)−1 ≈ m/m0", sp.series(sq(1 + 2 * eps) - 1, eps, 0, 2).removeO() == eps)
Xd, d1, d2 = sp.symbols("Xd d1 d2", real=True)
Sd, Dd = d1 + d2, d1 - d2
ES = m0 * Xd**2 / 2 + m * Sd**2 / 4 + gl * (S_ - 2 * xs)**2 / 4
ED = m * Dd**2 / 4 + gl * D_**2 / 4
Etot = m0 * Xd**2 / 2 + m * (d1**2 + d2**2) / 2 + gl * ((s1 - xs)**2 + (s2 - xs)**2) / 2
check("発展3 (3) 全体のエネルギー = E_S + D の部分", eq(sp.expand(Etot), sp.expand(ES + ED)))
ac = [(F3[0] - c * Xd) / m0, F3[1] / m, F3[2] / m]
ddt = lambda E: E.diff(xs) * Xd + E.diff(s1) * d1 + E.diff(s2) * d2 + E.diff(Xd) * ac[0] + E.diff(d1) * ac[1] + E.diff(d2) * ac[2]
check("発展3 (3) E_S' = −cX'²、D の部分は一定、m0X'+mS'+cX は一定", eq(sp.expand(ddt(ES)), -c * Xd**2) and eq(sp.expand(ddt(ED)), 0) and eq(sp.expand(ddt(m0 * Xd + m * Sd + c * xs)), 0))
good = True
for m0n, cnn in ((2, 2), (.5, 1), (10, 3), (3, .4), (1, 20)):  # (X, S, X', S') の固有値：0が1つだけで、ほかは実部が負
    e4 = np.linalg.eigvals(np.array([[0, 0, 1, 0], [0, 0, 0, 1], [-2 / m0n, 1 / m0n, -cnn / m0n, 0], [2, -1, 0, 0]], float))
    good &= sum(abs(e4) < 1e-7) == 1 and sum(e4.real < -1e-7) == 3
check("発展3 (3) X と S の動きの固有値は、0が1つ（重ならない）と、実部が負の3つ", good)
good = True
for m0n, cnn, T in ((2, 2, 120), (.5, 1, 200), (10, 3, 400), (3, .4, 600), (1, 20, 1200)):
    n = int(T * 60)
    y = cart(m0n, cnn, T, n)[-1]
    e = m0n * y[3]**2 / 2 + (y[4]**2 + y[5]**2) / 2 + ((y[1] - y[0])**2 + (y[2] - y[0])**2) / 2
    good &= abs(y[0]) < 1e-4 and near(y[1], .5 * math.cos(T), 1e-3) and near(y[2], -.5 * math.cos(T), 1e-3) and near(e / .5, .5, 1e-3)
check("発展3 (3) m0・c を変えて長く追うと、s1 → (a/2)cosω2t、s2 → −(a/2)cosω2t、X → 0、エネルギーは 1/2 倍", good)
check("発展3 (3) はじめ mga²/(2ℓ)、残り mga²/(4ℓ)", eq(2 * gl / 2 * (a / 2)**2, gl * a**2 / 4) and eq(gl * a**2 / 4 / (gl * a**2 / 2), R(1, 2)))
fg = cart(2, 2, 32, 640)
check("発展3 図2：m0 = 2m、c = 2m√(g/ℓ)、t = 32 までに振れ幅 a/2・台車は元の位置に", abs(fg[-120:, 0]).max() < .01 and near(abs(fg[-140:, 1]).max(), .5, .02) and near(abs(fg[-140:, 2]).max(), .5, .02))
c2n = [q.subs({m0: 2 * m}) for q in co]
check("発展3 確かめ：m0 = 2m の係数 a/4、a/2、a/4、足すと 0・a・0", [sp.simplify(q / a) for q in c2n] == [R(1, 4), R(1, 2), R(1, 4)] and eq(sum((q * v.subs(m0, 2 * m) for q, v in zip(c2n, vs)), sp.zeros(3, 1)), x0))
check("発展3 確かめ：m0 → ∞ で ω3 → ω2、台車の成分 → 0", sp.limit(ls[2], m0, sp.oo) == ls[1] and sp.limit(vs[2][0], m0, sp.oo) == 0)
check("発展3 誤り1：床から見たずれだけの力は、そろったずれ (1,1,1) で0にならない", -gl * 1 != 0 and F3.subs({xs: 1, s1: 1, s2: 1}) == sp.zeros(3, 1))

# ══ 発展4　列の端をゆさぶる ═══════════════════════════════════
def chain(N, W2):
    """mω²/k = W2 のときの X_0…X_{N+1}（a = 1）。連立方程式を直接解く"""
    K = 2 * np.eye(N) - np.eye(N, k=1) - np.eye(N, k=-1)
    b = np.zeros(N)
    b[0] = 1
    return np.concatenate([[1], np.linalg.solve(K - W2 * np.eye(N), b), [0]])


check("発展4 (1) X_n = a sin(N+1−n)θ / sin(N+1)θ（N = 1〜9）", all(np.allclose(chain(N, 4 * math.sin(th / 2)**2), [math.sin((N + 1 - n) * th) / math.sin((N + 1) * th) for n in range(N + 2)]) for N in range(1, 10) for th in (.21, .9, 2.0, 2.9)))
check("発展4 (1) 共鳴の θ = jπ/(N+1) は、両端を固定した列の固有値と一致（N = 1〜9）", all(np.allclose(np.linalg.eigvalsh(2 * np.eye(N) - np.eye(N, k=1) - np.eye(N, k=-1)), [4 * math.sin(j * pi / (2 * (N + 1)))**2 for j in range(1, N + 1)]) for N in range(1, 10)))
check("発展4 (1) どの基準振動でも1番目の成分 sin(jπ/(N+1)) は0でない", all(math.sin(j * pi / (N + 1)) > 1e-3 for N in range(1, 40) for j in range(1, N + 1)))
check("発展4 (1) 共鳴の θ で、おもり1の分子 sin Nθ = ±sinθ は0でない。N = 3、θ = 90° のそばでは、おもり1は大きくなり、おもり2は −a/2 のまま", all(near(abs(math.sin(N * j * pi / (N + 1))), math.sin(j * pi / (N + 1)), 1e-12) for N in range(1, 40) for j in range(1, N + 1)) and abs(chain(3, 2.0001)[1]) > 1000 and near(chain(3, 2.0001)[2], -.5, 1e-3))
check("発展4 (1) 共鳴のそばでは振幅が大きくなる（N = 5、どの j でも）", all(abs(chain(5, 4 * math.sin(j * pi / 12)**2 * 1.0001)).max() > 100 for j in range(1, 6)))
check("発展4 (2) X_n = (−1)^n a sinh(N+1−n)η / sinh(N+1)η（N = 1〜9）", all(np.allclose(chain(N, 4 * math.cosh(e / 2)**2), [(-1)**n * math.sinh((N + 1 - n) * e) / math.sinh((N + 1) * e) for n in range(N + 2)]) for N in range(1, 10) for e in (.05, .5, 1.7)))
u = sp.symbols("u", positive=True)
ph_ = lambda q, e_: math.exp(q * e_) - math.exp(-q * e_)
check("発展4 (2) 4cosh²(η/2) = 2+2coshη、(e^η+e^{−η})(e^{pη}−e^{−pη}) の展開、sinh(p+1)η+sinh(p−1)η = 2coshη sinh pη", all(near(4 * math.cosh(e_ / 2)**2, 2 + 2 * math.cosh(e_), 1e-9) and near((math.exp(e_) + math.exp(-e_)) * ph_(q, e_), ph_(q + 1, e_) + ph_(q - 1, e_), 1e-9) and near(math.sinh((q + 1) * e_) + math.sinh((q - 1) * e_), 2 * math.cosh(e_) * math.sinh(q * e_), 1e-9) for q in (1, 2, 3.4) for e_ in (.3, .69, 1.6)))
check("発展4 (2) cosh η = 5/4、2u²−5u+2 = (2u−1)(u−2)、e^η = 2", R(9, 2) == 2 + 2 * R(5, 4) and sorted(sp.solve(2 * u**2 - 5 * u + 2, u)) == [R(1, 2), 2] and near(math.cosh(math.log(2)), 1.25, 1e-12))
big = chain(40, 4.5)
check("発展4 (2) 長い列（N = 40）では X_n ≈ (−1/2)^n、a/1000 より小さくなるのは10番目から", all(near(big[n], (-.5)**n, 1e-9) for n in range(12)) and min(n for n in range(41) if abs(big[n]) < 1e-3) == 10 and 2**9 == 512 and 2**10 == 1024)
check("発展4 (2) |X_n|/a = e^{−nη}(1−e^{−2(N+1−n)η})/(1−e^{−2(N+1)η})", near(math.sinh(4 * .6) / math.sinh(6 * .6), math.exp(-2 * .6) * (1 - math.exp(-8 * .6)) / (1 - math.exp(-12 * .6)), 1e-12))
check("発展4 (3) ω > 2√(k/m) では、いつも左端がいちばん大きい（ω² をいろいろに。N = 1〜12）", all(np.argmax(abs(chain(N, W))) == 0 and np.sort(abs(chain(N, W)))[-2] < 1 for N in range(1, 13) for W in (4.0001, 4.2, 5, 9, 40)))
check("発展4 (3) ω < 2√(k/m) では、左端より大きいおもりがあることもある", abs(chain(6, 1.0))[1:].max() > 1 or abs(chain(5, .3))[1:].max() > 1)
f12 = chain(12, 4 * math.sin(pi / 10)**2)
check("発展4 図2：θ = 36° で ω ≈ 0.62√(k/m)、ω² = 9k/(2m) で ω ≈ 2.12√(k/m)、上は壁の近くまで同じくらいの振れ幅", rnd(2 * math.sin(pi / 10), 2) == .62 and rnd(math.sqrt(4.5), 2) == 2.12 and abs(f12[9:12]).max() > .9 and abs(f12).max() < 1.1 and abs(chain(12, 4.5)[12]) < .001)
check("発展4 確かめ：ω → 0 で (N+1−n)/(N+1)、ω → 2√(k/m) で両側とも (−1)^n(N+1−n)/(N+1)", np.allclose(chain(7, 1e-9), [(8 - n) / 8 for n in range(9)], atol=1e-6) and all(np.allclose(chain(7, 4 + d), [(-1)**n * (8 - n) / 8 for n in range(9)], atol=1e-3) for d in (1e-5, -1e-5)))
check("発展4 確かめ・誤り2・3：N = 1、mω²/k = 9/2 で X_1 = 1/(2−9/2) = −0.4", near(chain(1, 4.5)[1], -.4, 1e-12) and near(-1 / (2 * 1.25), -.4, 1e-12) and R(1) / (2 - R(9, 2)) == R(-2, 5))
check("発展4 誤り1：a cos nθ は、N = 1、ω → 0 で a（正しくは a/2）", near(math.cos(1e-6), 1, 1e-9) and near(chain(1, 1e-9)[1], .5, 1e-6))

# ══ 発展5　1つだけ重いおもり ═══════════════════════════════════
k = sp.symbols("k", positive=True)
Kr = k * Mx([[2, -1, -1], [-1, 2, -1], [-1, -1, 2]])
Mr = m * sp.diag(1 + eps, 1, 1)
vr = [Mx([1, 1, 1]), Mx([0, 1, -1]), Mx([-2 / (1 + eps), 1, 1])]
lr = [0, 3 * k / m, k / m * (3 + eps) / (1 + eps)]
check("発展5 (1) 3つの形と ω² = 0、3k/m、(k/m)(3+ε)/(1+ε)", all(eq(Kr * v, l * Mr * v) for v, l in zip(vr, lr)))
check("発展5 (1) 質量をかけた内積はすべて0", all(eq((vr[i].T * Mr * vr[j])[0], 0) for i in range(3) for j in range(i)))
check("発展5 (1) 1つ目の式の左辺・右辺はどちらも 2k(3+ε)/(1+ε)", eq(-m * (1 + eps) * lr[2] * vr[2][0], 2 * k * (3 + eps) / (1 + eps)) and eq(-k * (2 * vr[2][0] - 2), 2 * k * (3 + eps) / (1 + eps)))
rat = sq((3 + eps) / (3 * (1 + eps)))
check("発展5 (2) ω3 = ω0(1−ε/3) + O(ε²)", eq(sp.series(rat, eps, 0, 2).removeO(), 1 - eps / 3))
rr = float(rat.subs(eps, R(1, 100)))
check("発展5 確かめ：ε = 0.01 で √(3.01/3.03) = 0.99669、差 0.00331、ε/3 = 0.00333、約151回", near(math.sqrt(3.01 / 3.03), rr, 1e-12) and rnd(rr, 5) == .99669 and rnd(1 - rr, 5) == .00331 and rnd(.01 / 3, 5) == .00333 and rnd(1 / (2 * (1 - rr)), 0) == 151)
alp = [2 * pi * n / 3 for n in range(3)]
check("発展5 (3) cosα = (1,−1/2,−1/2)、sinα = (0,√3/2,−√3/2)", np.allclose(np.cos(alp), [1, -.5, -.5]) and np.allclose(np.sin(alp), [0, 3**.5 / 2, -3**.5 / 2]))
en = .01
W0 = math.sqrt(3)
T1 = 3 * pi / (en * W0)
nst = 160000
ring = rk4(lambda q, y: np.concatenate([y[3:], -np.array([(2 * y[0] - y[1] - y[2]) / (1 + en), 2 * y[1] - y[2] - y[0], 2 * y[2] - y[0] - y[1]])]), np.concatenate([np.cos(alp), W0 * np.sin(alp)]), 2 * T1, nst)


def parts(y):
    """ずれと速度から、反時計回り・時計回りに移る動きの振れ幅を取り出す（輪の2つの複素数の形の成分）"""
    e = np.exp(-1j * np.array(alp))
    z, v = (y[:3] * e).sum() / 3, (y[3:] * e).sum() / 3
    # x_n = Re[p e^{i(α_n − ω0t)}] + Re[q e^{i(α_n + ω0t)}] とすると z = (P + Q)/2、v = iω0(Q − P)/2
    return abs(z - v / (1j * W0)), abs(z + v / (1j * W0))


pt = [parts(ring[i]) for i in (0, nst // 4, nst // 2, nst)]
check("発展5 (3) 直接追うと、反時計回り：時計回り の振れ幅は 1:0 → 0.71:0.71 → 0:1 → 1:0（t = 0、t1/2、t1、2t1）", all(near(p[0], q0, .03) and near(p[1], q1, .03) for p, (q0, q1) in zip(pt, ((1, 0), (.5**.5, .5**.5), (0, 1), (1, 0)))))
grid = np.array([parts(ring[i]) for i in range(0, nst + 1, 400)])
dg = np.linspace(0, 2 * pi, len(grid))
check("発展5 図2：振れ幅は b|cos(δ/2)|・b|sin(δ/2)| と、ε の1次の大きさのずれで一致。逆回りだけになるのは t1 がはじめて", abs(grid[:, 0] - abs(np.cos(dg / 2))).max() < .03 and abs(grid[:, 1] - abs(np.sin(dg / 2))).max() < .03 and near(dg[grid[:, 0].argmin()], pi, .06))
hf = ring[nst // 4 - 400:nst // 4 + 401, :3]
top = hf[abs(hf[:, 0]).argmax()]
top = top / top[0]
check("発展5 (3) t1/2 のころの形は 1 : 0.37 : −1.37（−1/2 ± √3/2 = 0.366、−1.366）", rnd(-.5 + 3**.5 / 2, 2) == .37 and rnd(.5 + 3**.5 / 2, 2) == 1.37 and near(top[1], .37, .04) and near(top[2], -1.37, .04))
cr = (ring[:, 0][1:] * ring[:, 0][:-1] < 0)[:nst // 2].sum() / 2
check("発展5 (3) t1 までの振動の回数 3/(2ε) = 150（おもり1が0を通る回数から）", R(3, 1) / (2 * R(1, 100)) == 150 and near(cr, 150, 1.5) and near(W0 * T1 / (2 * pi), 150, 1e-9))
al_, ps, de = sp.symbols("alpha psi delta", real=True)
lhs = sp.cos(al_) * sp.cos(ps - de / 2) + sp.sin(al_) * sp.sin(ps + de / 2)
rhs = sp.cos(de / 2) * sp.cos(al_ - ps) + sp.sin(de / 2) * sp.sin(al_ + ps)
check("発展5 (3) 2つの向きへの分け方の式", all(near((lhs - rhs).subs({al_: q1_, ps: q2_, de: q3_}), 0, 1e-12) for q1_, q2_, q3_ in ((.3, 1.1, .7), (2.1, -.4, 3.0), (-1, 5, 1.9))))
b0 = (vr[0].T * Mr * Mx([1, R(-1, 2), R(-1, 2)]))[0] / (vr[0].T * Mr * vr[0])[0]
bv = (vr[0].T * Mr * Mx([0, sq(3) / 2, -sq(3) / 2]))[0]
c3_ = (vr[2].T * Mr * Mx([1, R(-1, 2), R(-1, 2)]))[0] / (vr[2].T * Mr * vr[2])[0]
check("発展5 (3) はじめの位置に入る (1,1,1) は εb/(3+ε) ≈ εb/3 で、速度には入らない。3つ目の形の係数は −1/2 + O(ε)", eq(b0, eps / (3 + eps)) and bv == 0 and c3_.subs(eps, 0) == R(-1, 2))
check("発展5 確かめ：ε → ∞ で形 (0,1,1)、ω² = k/m", sp.limit(vr[2][0], eps, sp.oo) == 0 and sp.limit(lr[2], eps, sp.oo) == k / m)
vb = Mx([-2, 1, 1])
rb = [sp.simplify((Kr * vb)[i] / (Mr * vb)[i]) for i in range(2)]
check("発展5 誤り1：(−2,1,1) では、1つ目の式から 3k/(m(1+ε))、2つ目の式から 3k/m", eq(rb[0], 3 * k / (m * (1 + eps))) and eq(rb[1], 3 * k / m))
check("発展5 誤り2：ω0/√(1+ε) なら差は ε/2 で100回（0.005）", eq(sp.series(1 / sq(1 + eps), eps, 0, 2).removeO(), 1 - eps / 2) and 1 / (2 * .005) == 100)
check("発展5 誤り3：2π/(ω0−ω3) では300回で、反時計回りにもどっている", near(1 / (.01 / 3), 300, 1e-9) and pt[3][0] > .97)

# ══ 総合1　3両の列車 ═══════════════════════════════════════
x1, x2, x3 = sp.symbols("x1 x2 x3", real=True)
Ut = k * ((x2 - x1)**2 + (x3 - x2)**2) / 2
Kt = sp.hessian(Ut, (x1, x2, x3))
check("総合1 (1) K = k(1 −1 0; −1 2 −1; 0 −1 1)、対称、(1,1,1) で U = 0、固有値は0と正", Kt == k * Mx([[1, -1, 0], [-1, 2, -1], [0, -1, 1]]) and Kt == Kt.T and Ut.subs({x1: 1, x2: 1, x3: 1}) == 0 and sorted(np.round(np.linalg.eigvalsh(np.array((Kt / k).tolist(), float)), 9)) == [0, 1, 3] and eq(sp.expand(Ut), k * (x1**2 - 2 * x1 * x2 + 2 * x2**2 - 2 * x2 * x3 + x3**2) / 2))
Mt = sp.diag(m, 2 * m, m)
vt = [Mx([1, 1, 1]), Mx([1, 0, -1]), Mx([1, -1, 1])]
lt = [0, k / m, 2 * k / m]
check("総合1 (1) K のどの行の和も0で、K(1,1,1) = 0", all(sum(Kt.row(i)) == 0 for i in range(3)) and Kt * Mx([1, 1, 1]) == sp.zeros(3, 1))
check("総合1 (2) ω² = 0、ω0²、2ω0²", all(eq(Kt * v, l * Mt * v) for v, l in zip(vt, lt)))
check("総合1 (2) 質量をかけた内積は0、ふつうの内積では (1,1,1)·(1,−1,1) = 1", all(eq((vt[i].T * Mt * vt[j])[0], 0) for i in range(3) for j in range(i)) and (vt[0].T * vt[2])[0] == 1)
Mi = [sp.simplify((v.T * Mt * v)[0]) for v in vt]
check("総合1 (3) M_i = 4m、2m、4m、基準座標の速度 v0/4、v0/2、v0/4", Mi == [4 * m, 2 * m, 4 * m] and [sp.simplify((v.T * Mt * Mx([1, 0, 0]))[0] / M_) for v, M_ in zip(vt, Mi)] == [R(1, 4), R(1, 2), R(1, 4)])


def train(F=lambda q: 0.0, cn_=0.0, y0=(0, 0, 0, 1, 0, 0), T=20.0, n=20000):
    """m = k = 1（ω0 = 1）の3両。真ん中に力 F(t)、車両のあいだに抵抗 c"""
    def f(q, y):
        a1 = (y[1] - y[0]) + cn_ * (y[4] - y[3])
        a3 = (y[1] - y[2]) + cn_ * (y[4] - y[5])
        return np.array([y[3], y[4], y[5], a1, (-a1 - a3 + F(q)) / 2, a3])
    return rk4(f, y0, T, n)


r2 = math.sqrt(2)
tg = np.linspace(0, 20, 20001)
fx1 = tg / 4 + np.sin(tg) / 2 + np.sin(r2 * tg) / (4 * r2)
fx2 = tg / 4 - np.sin(r2 * tg) / (4 * r2)
fx3 = tg / 4 - np.sin(tg) / 2 + np.sin(r2 * tg) / (4 * r2)
tr = train()
check("総合1 (3) 与えた式が、運動方程式を直接追った動きと一致（図2の曲線）", np.allclose(tr[:, 0], fx1, atol=1e-9) and np.allclose(tr[:, 1], fx2, atol=1e-9) and np.allclose(tr[:, 2], fx3, atol=1e-9))
check("総合1 (4) エネルギーの割合 1/4、1/2、1/4、重心の分 1/4", [sp.simplify(M_ * q**2 / m) for M_, q in zip(Mi, (R(1, 4), R(1, 2), R(1, 4)))] == [R(1, 4), R(1, 2), R(1, 4)] and R(4) * R(1, 4)**2 == R(1, 4))
com = (tr[:, 0] + 2 * tr[:, 1] + tr[:, 2])
check("総合1 (3)(4) m x1 + 2m x2 + m x3 = m v0 t", np.allclose(com, tg, atol=1e-9))
shr = tr[:, 0] - tr[:, 1]
check("総合1 (5) x1−x2 = (v0/2ω0)(sinω0t + sin(√2ω0t)/√2)", np.allclose(shr, (np.sin(tg) + np.sin(r2 * tg) / r2) / 2, atol=1e-9))
up, lo = (1 + 1 / r2) / 2, (math.sin(pi / (2 * r2)) + 1 / r2) / 2
long_t = np.linspace(0, 3000, 3000001)
mx = ((np.sin(long_t) + np.sin(r2 * long_t) / r2) / 2).max()
check("総合1 (5) sin(π/(2√2)) = 0.896、下 0.8015…、上 0.8535…、本当の最大は 0.80 と 0.86 のあいだ、比は1.1より小さい", rnd(math.sin(pi / (2 * r2)), 3) == .896 and math.floor((.896 + .7071) / 2 * 1e4) == 8015 and math.floor(up * 1e4) == 8535 and .80 < lo <= mx <= up < .86 and .86 / .80 < 1.1)
check("総合1 (5) 数値：ω0 = 10 rad/s、v0/ω0 = 0.050 m、縮み 0.040〜0.043 m、力 8.0×10⁴〜8.6×10⁴ N（本当の値がはさまる）", near(math.sqrt(2e6 / 2e4), 10, 1e-12) and near(.80 * .05, .040, 1e-12) and near(.86 * .05, .043, 1e-12) and near(2e6 * .040, 8.0e4, 1e-6) and near(2e6 * .043, 8.6e4, 1e-6) and 8.0e4 < 2e6 * lo * .05 and 2e6 * up * .05 < 8.6e4)
i1 = shr[:3000].argmax()
check("総合1 確かめ：はじめの山の高さは 0.823 v0/ω0", rnd(shr[i1], 3) == .823 and near(tg[i1], pi / (1 + r2), 2e-3))
Bd = Mx([[1, -1, 0], [-1, 2, -1], [0, -1, 1]])
check("総合1 (6) 抵抗の組 −c(x1'−x2') などは −(c/k)Kx'、減衰係数 0、c/m、2c/m", eq(c * Bd, c / k * Kt) and [sp.simplify((v.T * (c / k * Kt) * v)[0] / M_) for v, M_ in zip(vt, Mi)] == [0, c / m, 2 * c / m] and all(eq((vt[i].T * Kt * vt[j])[0], 0) for i in range(3) for j in range(i)))
cc_ = sq(2 * k * m)
check("総合1 (6) c = √(2km) で 2c/m = 2√2ω0（臨界減衰）、c/m = √2ω0 < 2ω0", eq((2 * cc_ / m)**2, 4 * 2 * k / m) and eq((cc_ / m)**2, 2 * k / m) and 2 < 4)
dp = train(cn_=r2, T=40.0, n=40000)
q2d, q3d = (dp[:, 0] - dp[:, 2]) / 2, (dp[:, 0] - 2 * dp[:, 1] + dp[:, 2]) / 4
check("総合1 (6) 直接追うと、(1,−1,1) は符号が変わらず消え、(1,0,−1) は符号を変えながら消え、3両とも速さ v0/4・ばねは自然の長さ", (q3d[1:15000] > 0).all() and (q2d[1:15000] < 0).any() and (q2d[1:15000] > 0).any() and np.allclose(dp[-1, 3:], .25, atol=1e-9) and np.allclose(dp[-1, :3], 10, atol=1e-8))
tq = np.linspace(0, 40, 40001)
check("総合1 (6) (1,−1,1) は (v0/4) t e^{−√2ω0t}（臨界減衰の形）", np.allclose(q3d, tq / 4 * np.exp(-r2 * tq), atol=1e-9))
W, F0, o = sp.symbols("Omega F0 omega0", positive=True)
Km = Kt.subs(k, m * o**2)
den = W**2 * (2 * o**2 - W**2)
Xa = Mx([-F0 * o**2 / (2 * m * den), F0 * (W**2 - o**2) / (2 * m * den), -F0 * o**2 / (2 * m * den)])
check("総合1 (7) X1 = X3 と X2 の式が (K − Ω²M)X = F を満たす", eq((Km - W**2 * Mt) * Xa, Mx([0, F0, 0])))
Q1, Q3 = -F0 / (4 * m * W**2), -F0 / (4 * m * (2 * o**2 - W**2))
check("総合1 (7) X1 = Q1+Q3、X2 = Q1−Q3、力との内積は F0、0、−F0", eq(Q1 + Q3, Xa[0]) and eq(Q1 - Q3, Xa[1]) and [(v.T * Mx([0, 1, 0]))[0] for v in vt] == [1, 0, -1])
check("総合1 (7) Ω = ω0 で Q1 = Q3 = −F0/(4mω0²)、X2 = 0、X1 = −F0/(2mω0²) = −F0/(2k)、2kX1 = −F0", eq(Q1.subs(W, o), Q3.subs(W, o)) and eq(Xa[1].subs(W, o), 0) and eq(Xa[0].subs(W, o), -F0 / (2 * m * o**2)) and eq(2 * m * o**2 * Xa[0].subs(W, o), -F0))
Q2e = F0 / (2 * m * (o**2 - W**2))
Xe = (Km - W**2 * Mt).LUsolve(Mx([F0, 0, 0]))
check("総合1 (7) 車両1を押すと、(1,0,−1) との内積は F0、Q2 = F0/[2m(ω0²−Ω²)] で、Ω → ω0 で限りなく大きくなる", (vt[1].T * Mx([1, 0, 0]))[0] == 1 and eq((vt[1].T * Mt * Xe)[0] / Mi[1], Q2e) and abs(float(Xe[0].subs({F0: 1, m: 1, o: 1, W: 1.0001}))) > 1000)
sr = train(F=lambda q: math.cos(q), y0=(-.5, 0, -.5, 0, 0, 0), T=30.0, n=30000)
check("総合1 (7) Ω = ω0 で直接追っても、機関車は動かず、前後は −(F0/2k)cosω0t で、振れ幅は増えない", abs(sr[:, 1]).max() < 1e-8 and np.allclose(sr[:, 0], -.5 * np.cos(np.linspace(0, 30, 30001)), atol=1e-8))
rz = train(F=lambda q: math.cos(r2 * q), y0=(0, 0, 0, 0, 0, 0), T=120.0, n=60000)
r0 = train(F=lambda q: math.cos(q), y0=(0, 0, 0, 0, 0, 0), T=120.0, n=60000)
sp1 = lambda z: abs(z[:, 0] - z[:, 1])
check("総合1 (7) 共鳴するのは √2ω0 だけ（静止から押すと、√2ω0 ではゆれが増え続け、ω0 では増えない）", sp1(rz)[-6000:].max() > 5 * sp1(rz)[:6000].max() and sp1(r0)[-6000:].max() < 1.2 * sp1(r0)[:12000].max())
check("総合1 確かめ：Ω → ∞ で X2 → −F0/(2mΩ²)、X1 はもっと速く0へ。Ω → 0 で3両とも −F0/(4mΩ²)", sp.limit(Xa[1] * W**2, W, sp.oo) == -F0 / (2 * m) and sp.limit(Xa[0] * W**2, W, sp.oo) == 0 and all(eq(sp.limit(q * W**2, W, 0), -F0 / (4 * m)) for q in Xa))
fr = lambda N: 2 * np.eye(N) - np.eye(N, k=1) - np.eye(N, k=-1) - np.diag([1] + [0] * (N - 2) + [1])
check("総合1 (8) x_n = cos(n−1/2)θ、θ = jπ/N は両端も含めて基準振動、ω = 2ω0 sin(θ/2)（N = 3〜30）", all(np.allclose(fr(N) @ np.cos((np.arange(1, N + 1) - .5) * j * pi / N), 4 * math.sin(j * pi / (2 * N))**2 * np.cos((np.arange(1, N + 1) - .5) * j * pi / N)) for N in (3, 4, 7, 30) for j in range(N)))
w30 = 10 * math.sqrt(np.linalg.eigvalsh(fr(30))[1])
check("総合1 (8) N = 30、ω0 = 10 rad/s で約 1.05 rad/s、周期 約 6.0 s（2N/ω0 = 6.0 s）", rnd(w30, 2) == 1.05 and rnd(2 * pi / w30, 1) == 6.0 and rnd(2 * 10 * pi / 60, 2) == 1.05 and 2 * 30 / 10 == 6)
md = np.cos((np.arange(1, 31) - .5) * pi / 30)
check("総合1 (8) j = 1 の形は、うしろ半分が正・前半分が負で、符号が1回だけ変わる", (md[:15] > 0).all() and (md[15:] < 0).all())
check("総合1 (8) 周期は車両の数にほぼ比例（N = 30 → 60 で約2倍）", near(np.sqrt(np.linalg.eigvalsh(fr(30))[1] / np.linalg.eigvalsh(fr(60))[1]), 2, .01))
check("総合1 誤り1：ふつうの内積では v0/3、運動量 4mv0/3 > mv0", R(1, 3) * 4 > 1 and (Mx([1, 1, 1]).T * Mx([1, 0, 0]))[0] / R(3) == R(1, 3))
check("総合1 誤り2：全部たまれば v0/ω0 = 5.0 cm、3/4 なら √(3/4)×5.0 = 4.3 cm", near(.5 / 10, .05, 1e-12) and rnd(math.sqrt(.75) * 5, 1) == 4.3)
check("総合1 誤り3：Q1 を落とすと Ω = ω0 で X2 = F0/(4k)", eq(-Q3.subs(W, o), F0 / (4 * m * o**2)))

print("すべて OK" if ok_all else "NG があります")
if not ok_all:
    raise SystemExit(1)
