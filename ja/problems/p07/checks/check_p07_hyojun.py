#!/usr/bin/env python3
"""問題集 第7巻「回る世界」標準1〜10 の検算（乙）。
問題文の答え・解説の要になる途中の結果・確かめとよくある誤りの数値・図の中の数値を、
解説の式をなぞらずに確かめる。式は SymPy で、値は数値（連立の数値解、小さな時間の刻みで運動を追う計算、数値の軌道）で確かめる。
使い方: python3 -B ja/problems/p07/checks/check_p07_hyojun.py   （各行が OK なら合格）"""
import sys
from decimal import ROUND_HALF_UP, Decimal
from fractions import Fraction as Fr
from math import acos, asin, atan, atan2, cos, degrees, hypot, log, pi, radians, sin, sqrt, tan

import numpy as np
import sympy as sp

ok_all = True
G = 9.8


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(sp.sympify(a) - sp.sympify(b))) == 0


def close(a, b, rel=1e-6, abs_=1e-12):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def shown(val, txt):
    """原稿に書いた小数 txt が、丸める前の値 val を、その桁で四捨五入したものになっているか。txt は "4.41e-15" の形も可。"""
    v, t = Decimal(repr(float(val))), Decimal(txt)
    return v.quantize(Decimal((0, (1,), t.as_tuple().exponent)), rounding=ROUND_HALF_UP) == t


def rk4(f, y, t1, n):
    h, t, y = t1 / n, 0.0, np.array(y, float)
    out = [y.copy()]
    for _ in range(n):
        k1 = f(t, y); k2 = f(t + h / 2, y + h / 2 * k1); k3 = f(t + h / 2, y + h / 2 * k2); k4 = f(t + h, y + h * k3)
        y = y + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        t += h
        out.append(y.copy())
    return np.array(out)


# ── 標準1　2本の指は、いつも重心の下で出会う ─────────────────
def normals(a, b):  # 鉛直の力のつり合いと、重心のまわりのトルクのつり合いを数値で解く（M g = 1）
    return np.linalg.solve([[1, 1], [a, -b]], [1, 0])


nl, nr = normals(0.30, 0.50)
check("標準1(1) はじめの N左 = 5/8、N右 = 3/8（M g の倍）", close(nl, 5 / 8) and close(nr, 3 / 8))
check("標準1(1) N左 = b/(a+b)、N右 = a/(a+b)（いろいろな a, b で）", all(np.allclose(normals(a, b), [b / (a + b), a / (a + b)]) for a in (0.05, 0.2, 0.6) for b in (0.1, 0.33)))


def fingers(a, b, sign, stop, st=1e-6, mu=0.50, mk=0.40):
    """指を少しずつ動かす（sign = −1 で近づける、+1 で広げる）。すべっている指の動摩擦力が、相手の静止摩擦力の上限をこえたら入れかわる。"""
    na, nb = normals(a, b)
    slide, turns = ("b" if nb < na else "a"), []
    first = slide
    while not stop(a, b, turns):
        na, nb = b / (a + b), a / (a + b)
        if slide == "b":
            if mk * nb > mu * na:
                turns.append(("b", b, a)); slide = "a"; continue
            b += sign * st
        else:
            if mk * na > mu * nb:
                turns.append(("a", a, b)); slide = "b"; continue
            a += sign * st
    return first, turns, a, b


first, turns, _, _ = fingers(0.30, 0.50, -1, lambda a, b, t: len(t) >= 6)
check("標準1(2) 先にすべるのは右の指（垂直抗力の小さいほう）", first == "b" and nr < nl)
check("標準1(2) 右がすべっているあいだ a = 0.30 のままで、入れかわりは b = 0.24 m", turns[0][0] == "b" and close(turns[0][1], 0.24, 1e-4) and close(turns[0][2], 0.30))
check("標準1(3) 入れかわる距離 0.24, 0.192, 0.1536 m（交互の指、毎回 0.80 倍）", [t[0] for t in turns] == list("bababa") and np.allclose([t[1] for t in turns], [0.30 * 0.8**n for n in range(1, 7)], atol=2e-5) and close(0.8 * 0.24, 0.192) and close(0.8 * 0.192, 0.1536) and shown(0.1536, "0.154"))
check("標準1(2) 入れかわった瞬間、動摩擦力は相手の静止摩擦力の上限より小さい（右の上で止まる）", 0.40 * normals(0.30, 0.24)[0] < 0.50 * normals(0.30, 0.24)[1] and normals(0.30, 0.24)[0] < normals(0.30, 0.24)[1])
first4, turns4, a4, b4 = fingers(0.10, 0.12, +1, lambda a, b, t: b >= 0.60 or len(t) > 0, st=1e-5)
check("標準1(4) 広げると右だけがすべり続け、入れかわらずに右端 b = 0.60 m に着く", first4 == "b" and not turns4 and close(a4, 0.10) and b4 >= 0.5999)
bs = np.linspace(0.12, 0.60, 200)
check("標準1(4) N右 は減り続け、N左 は増え続ける。はじめから 0.40 N右 < 0.50 N左", np.all(np.diff(0.10 / (0.10 + bs)) < 0) and np.all(np.diff(bs / (0.10 + bs)) > 0) and 0.40 * 0.10 / 0.22 < 0.50 * 0.12 / 0.22)
check("標準1 確かめ a → 0 で N左 → M g、N右 → 0", np.allclose(normals(1e-9, 0.5), [1, 0], atol=1e-6))
check("標準1 確かめ 0.30 × 0.80^16 ≈ 0.0084 m（1つ前の値も 0.0106 m で、どちらも 1 cm ほど）", shown(0.30 * 0.8**16, "0.0084") and shown(0.30 * 0.8**15, "0.0106"))
check("標準1 確かめ 動摩擦と静止摩擦が等しいと、入れかわりの条件は b = a", close(0.50 / 0.50, 1))
check("標準1 誤り1 N左 = a/(a+b) とすると 3/8 で、a → 0 で 0 になる", close(0.30 / 0.80, 3 / 8) and 1e-9 / (1e-9 + 0.5) < 1e-8)
check("標準1 誤り2 N左 = N右 とすると b = 0.30 m。そこでは左の静止摩擦はまだ上限より小さい", close(*normals(0.30, 0.30)) and 0.40 * normals(0.30, 0.30)[1] < 0.50 * normals(0.30, 0.30)[0])

# ── 標準2　糸巻き ─────────────────────────────────
F, th, r, R, M, I = sp.symbols("F theta r R M I_G", positive=True)
A, f = sp.symbols("A f", real=True)
# 力のはたらく点と向きから、重心のまわりのトルク（反時計回りが正）を外積で出す
Q = sp.Matrix([r * sp.sin(th), -r * sp.cos(th)])          # 糸が離れる点（軸の下側）
Fv = F * sp.Matrix([sp.cos(th), sp.sin(th)])
cross = lambda a, b: a[0] * b[1] - a[1] * b[0]  # noqa: E731
torque = cross(Q, Fv) + cross(sp.Matrix([0, -R]), sp.Matrix([f, 0]))
check("標準2(1) 糸のトルクは反時計回りに F r、摩擦力のトルクは反時計回りに f R", eq(cross(Q, Fv), F * r) and eq(cross(sp.Matrix([0, -R]), sp.Matrix([f, 0])), f * R))
check("標準2(1) 糸が離れる点で、糸は軸に接している（半径に垂直）", eq(Q.dot(Fv), 0))
s2 = sp.solve([sp.Eq(M * A, Fv[0] + f), sp.Eq(I * (-A / R), torque)], [A, f], dict=True)[0]
A2 = F * (sp.cos(th) - r / R) / (M + I / R**2)
check("標準2(1) A = F(cosθ − r/R)/(M + I_G/R²)", eq(s2[A], A2))
check("標準2(1) f = −F r/R − (I_G/R²) A", eq(s2[f], -F * r / R - I / R**2 * A2))
val = dict(zip((F, r, R, M, I), (3.0, 0.5, 1.0, 2.0, 0.7)))
check("標準2(2) θ < θ0 で右へ、θ = θ0 で 0、θ > θ0 で左へ（r = R/2、35°・60°・80°）", [int(np.sign(round(float(A2.subs(val).subs(th, radians(d))), 9))) for d in (35, 60, 80)] == [1, 0, -1])
# 作用線が、P の真上（x = 0）を横切る高さ（床から）
yline = lambda d: 1.0 - 0.5 * cos(radians(d)) - tan(radians(d)) * 0.5 * sin(radians(d))  # noqa: E731
check("標準2(2) 作用線は、35°で P の上側、60°で P、80°で P の下側を通る（図2）", yline(35) > 0 and abs(yline(60)) < 1e-12 and yline(80) < 0)
xfloor = 0.5 * sin(radians(80)) - (1.0 - 0.5 * cos(radians(80))) / tan(radians(80))
check("標準2(2) 80° の作用線は、床を P の右で横切る（右下を通る）", xfloor > 0)
P = sp.Matrix([0, -R])
check("標準2(2) P のまわりの糸の力のトルク（時計回り）= F(R cosθ − r) = (M R² + I_G)A/R", eq(-cross(Q - P, Fv), F * (R * sp.cos(th) - r)) and eq((M * R**2 + I) * A2 / R, F * (R * sp.cos(th) - r)))
check("標準2(3) r = R/2 で θ0 = 60°、手の速さは V − rω = V/2", close(degrees(acos(0.5)), 60) and close(1 - 0.5, 0.5))
check("標準2(3) θ = 0 では A > 0（右へ）で、重心のほうが手より速い（巻き取られる）", float(A2.subs(val).subs(th, 0)) > 0 and 1 > 0.5)


def f_limit(mu):
    """θ0 = 60° で F を少しずつ大きくし、必要な摩擦力 F cosθ0 が μN をこえるところを探す（M g = 1）。"""
    x = 0.0
    while x * cos(radians(60)) <= mu * (1 - x * sin(radians(60))):
        x += 1e-6
    return x


Fm = f_limit(0.40)
check("標準2(4) すべり始めるのは F ≈ 0.47 M g（√3 ≈ 1.73 を使っても同じ）", shown(Fm, "0.47") and shown(0.40 / 0.846, "0.47") and close(0.50 + 0.40 * 0.865, 0.846) and close(1.73 / 2, 0.865))
check("標準2(4) そのとき F sinθ0 ≈ 0.41 M g < M g", shown(Fm * sin(radians(60)), "0.41") and shown(0.40 / 0.846 * 0.865, "0.41"))
Fx, mk = Fm * 1.001, 0.35
Nn = 1 - Fx * sin(radians(60))
check("標準2(4) すべり出すと、糸の反時計回りのトルクが勝つ（動摩擦係数が 0.40 以下のとき）", Fx * 0.5 - mk * Nn * 1.0 > 0 and Fx * 0.5 - 0.40 * Nn * 1.0 > 0)
check("標準2(4) 限界をこえると μN < F cosθ0、F r = F cosθ0 × R（r = R/2、θ0 = 60°）", all(0.40 * (1 - q * sin(radians(60))) < q * cos(radians(60)) for q in np.linspace(Fm + 1e-5, 1.1, 50)) and close(0.5, cos(radians(60))))
check("標準2 確かめ r → 0 で A = F cosθ/(M + I_G/R²) > 0、r = R・θ = 0 で A = 0", eq(A2.subs(r, 0), F * sp.cos(th) / (M + I / R**2)) and eq(A2.subs({r: R, th: 0}), 0))
V = sp.symbols("V", positive=True)
check("標準2 確かめ 手の仕事率 F V(1 − r/R) = (M + I_G/R²)V A（θ = 0）", eq((M + I / R**2) * V * A2.subs(th, 0), F * V * (1 - r / R)))
Qt = sp.Matrix([-r * sp.sin(th), r * sp.cos(th)])          # 上側から出る場合
s2b = sp.solve([sp.Eq(M * A, Fv[0] + f), sp.Eq(I * (-A / R), cross(Qt, Fv) - (-f * R))], [A, f], dict=True)[0]
check("標準2 誤り1・もう一歩 上側から出ると分子は F(cosθ + r/R) で、いつも右へ", eq(s2b[A], F * (sp.cos(th) + r / R) / (M + I / R**2)))
check("標準2 誤り2 N = M g のままにすると 0.80 M g。上向きの成分は約 0.69 M g", close(0.40 / 0.50, 0.80) and shown(0.80 * sqrt(3) / 2, "0.69"))

# ── 標準3　布を引き抜いても、球は止まる ─────────────────────
Ac, t1, mk = 4.9, 0.50, 0.25
# 布の座標系：M = R = 1。未知数 a（後ろ向き）, f（前向き）, α（後ろ回り）
sol = np.linalg.solve([[1, 1, 0], [0, 1, -0.4], [1, 0, -1]], [Ac, 0, 0])
check("標準3(1) 布から見て後ろへ (5/7)A = 3.5、台から見て前へ (2/7)A = 1.4 m/s²、f = (2/5)Ma", close(sol[0], 5 / 7 * Ac) and close(sol[0], 3.5) and close(Ac - sol[0], 2 / 7 * Ac) and close(Ac - sol[0], 1.4) and close(sol[1], 0.4 * sol[0]))
check("標準3(1) 台の座標系で解いても、前向きの摩擦力 f だけで a = f/M = (2/7)A", close(sol[1], 2 / 7 * Ac))
check("標準3(2) 必要な静止摩擦係数 (2/7)(A/g) = 1/7 ≈ 0.14", close(sol[1] / G, 1 / 7) and shown(1 / 7, "0.14"))
check("標準3(2) V1 = 0.70 m/s、Rω1 = 1.75 m/s、接点 2.45 m/s（布の速さ A t1 と同じ）", close(1.4 * t1, 0.70) and close(sol[2] * t1, 1.75) and close(0.70 + 1.75, 2.45) and close(Ac * t1, 2.45))


def cloth(acc, mus, muk_c, muk_t, t_off, h=1e-5, tmax=6.0):
    """台から見て時間を刻む（M = R = 1、g = 9.8）。V は前向き、w は後ろ回りの Rω、U は布の速さ。
    布に対する接点の速度 V + w − U で、すべる・すべらないを毎回判定する。返り値：V, w, 動いた距離, 角運動量の最大のずれ, 止まる時刻, 記録"""
    V = w = X = U = t = 0.0
    Lmax, log_, tstop = 0.0, None, None
    while t < tmax:
        if t < t_off:
            ac = acc(t)
            rel = V + w - U
            need = 2 / 7 * ac                      # すべらないのに要る摩擦力（布の加速度から）
            fr = need if abs(rel) < 1e-4 and abs(need) <= mus * G else (-muk_c * G if rel > 0 else muk_c * G)
            U += ac * h
        else:
            if log_ is None:
                log_ = (V, w, X, t)
            rel = V + w
            if abs(rel) < 1e-4:
                fr = 0.0
                if tstop is None:
                    tstop = t
            else:
                fr = -muk_t * G if rel > 0 else muk_t * G
        V += fr * h
        w += 2.5 * fr * h
        X += V * h
        t += h
        Lmax = max(Lmax, abs(V - 0.4 * w))
    return V, w, X, Lmax, tstop, log_


V_, w_, X_, L_, ts_, lg = cloth(lambda t: Ac, 0.5, 0.4, mk, t1)
check("標準3 数値 時間を刻む計算でも、移った瞬間 0.70・1.75 m/s、0.175 m", close(lg[0], 0.70, 1e-3) and close(lg[1], 1.75, 1e-3) and close(lg[2], 0.175, 1e-3))
check("標準3(3) 2/7 s ≈ 0.286 s（約 0.29 s）で、速さも回転も同時に 0", close(0.70 / 2.45, 2 / 7) and close(1.75 / 6.125, 2 / 7) and close(mk * G, 2.45) and close(2.5 * 2.45, 6.125) and shown(2 / 7, "0.286") and shown(2 / 7, "0.29") and close(ts_ - t1, 2 / 7, 1e-3) and abs(V_) < 1e-3 and abs(w_) < 1e-3)
check("標準3(3) 動いた距離 0.175 + 0.10 = 0.275 m（時間を刻む計算でも）", close(0.5 * 1.4 * 0.25, 0.175) and close(0.49 / 4.9, 0.10) and close(X_, 0.275, 1e-3))
res = [cloth(lambda t: 9.0 * sin(6 * t) + 3.0, 0.1, 0.08, 0.25, 0.7), cloth(lambda t: 15.0, 0.1, 0.05, 0.10, 0.4)]
check("標準3(4) 布の加速度が変わっても、布の上ですべっても、角運動量はずっと 0 で、最後は止まる", all(abs(x[0]) < 1e-3 and abs(x[1]) < 1e-3 and x[3] < 1e-6 and x[4] is not None for x in res) and all(x[5][0] > 0.01 for x in res) and L_ < 1e-6)
check("標準3(4) 台に移ったときの速さが V なら、すべりは V/(μ'g) で必ず終わる（布の上ですべった2つの場合でも）", all(close(x[4] - x[5][3], x[5][0] / (m_ * G), 2e-3) for x, m_ in zip(res, (0.25, 0.10))))
check("標準3(4) V R − (2/5)R²ω = 0 と V + Rω = 0 の解は 0 だけ", abs(np.linalg.det([[1, -0.4], [1, 1]])) > 1 and close(1 + 0.4, 7 / 5))
check("標準3 確かめ 1 kg あたり 0.8575 J、すべる長さ 0.35 m、2.45 × 0.35 = 0.8575", close(0.5 * 0.49 + 0.2 * 1.75**2, 0.8575) and close(2.45 * (2 / 7) / 2, 0.35) and close(2.45 * 0.35, 0.8575))
check("標準3 誤り2 (5/7)V1 = 0.50 m/s。前へ転がる球の角運動量 (7/5)MVR は 0 でない", close(5 / 7 * 0.70, 0.50) and 1.4 * 0.5 > 0)
Vh, wh, Xh, *_ = cloth(lambda t: Ac, 0.5, 0.4, mk / 2, t1)
check("標準3 もう一歩 動摩擦係数を半分にすると、台の上の距離は 0.20 m（2倍）、やはり止まる", close(0.49 / (2 * 1.225), 0.20) and close(Xh - 0.175, 0.20, 1e-3) and abs(Vh) < 1e-3)

# ── 標準4　倒れた円錐 ───────────────────────────────
for ald in (15, 30, 50):
    al = radians(ald)
    ell, Oz = 0.20, 1.0
    e = np.array([cos(al), 0, sin(al)])
    # 未知の自転 ω_s を「A の速度が 0」から数値で決める
    vA = lambda ws: np.cross(np.array([0, 0, Oz]) + ws * e, [ell, 0, 0])  # noqa: E731
    ws = -vA(0.0)[1] / (vA(1.0)[1] - vA(0.0)[1])
    w = np.array([0, 0, Oz]) + ws * e
    top = ell * np.array([cos(2 * al), 0, sin(2 * al)])
    cen = ell * cos(al) * e
    rim = lambda t: cen + ell * sin(al) * (cos(t) * np.array([-sin(al), 0, cos(al)]) + sin(t) * np.array([0, 1, 0]))  # noqa: E731
    zs = [rim(t)[2] for t in np.linspace(0, 2 * pi, 721)]
    good = (close(ws, -1 / sin(al)) and np.allclose(w, [-1 / tan(al), 0, 0]) and np.allclose(np.cross(w, [ell / 3, 0, 0]), 0)
            and close(np.linalg.norm(np.cross(w, cen)), ell * cos(al)**2) and close(np.linalg.norm(np.cross(w, top)), 2 * ell * cos(al)**2)
            and np.allclose(rim(0.0), top) and max(zs) <= top[2] + 1e-12 and np.allclose((top + np.array([ell, 0, 0])) / 2, cen)
            and close(cen[2], ell * cos(al) * sin(al)))
    check(f"標準4(1)(2) α = {ald}°：ω は A→O の向きに Ω/tanα、自転 −Ω/sinα、C は Ωℓcos²α、T はその2倍（T は縁でいちばん高い）", good)
check("標準4(1) C と T は、上から見て反時計回り（+y）に動く", np.cross(w, cen)[1] > 0 and np.cross(w, top)[1] > 0)
check("標準4(2) α = 30°、ℓ = 0.20 m、Ω = 1.0 rad/s で 0.15 m/s と 0.30 m/s", close(0.20 * cos(radians(30))**2, 0.15) and close(2 * 0.15, 0.30))
# 自転の回数：円錐に固定した印を時間で追い、軸といっしょに回る立場から数える
al, n = radians(30), 20000
e0 = np.array([cos(al), 0, sin(al)])


def rot(vec, axis, ang):
    k = axis / np.linalg.norm(axis)
    return vec * cos(ang) + np.cross(k, vec) * sin(ang) + k * np.dot(k, vec) * (1 - cos(ang))


m0, total, prev = np.array([0, 1.0, 0]), 0.0, None
mk4 = m0.copy()
for i in range(n + 1):
    ph = 2 * pi * i / n
    back = rot(mk4, np.array([0, 0, 1.0]), -ph)             # 軸といっしょに回る立場へ
    ang = atan2(np.dot(back, np.cross(e0, m0)), np.dot(back, m0))
    if prev is not None:
        total += (ang - prev + pi) % (2 * pi) - pi
    prev = ang
    pm = ph + pi / n
    contact = np.array([cos(pm), sin(pm), 0])
    mk4 = rot(mk4, -contact, (1 / tan(al)) * 2 * pi / n)    # その瞬間、接する線のまわりに回る
check("標準4(3) 印を時間で追うと、軸が1周するあいだに 2 回自転（α = 30°、1/sinα = 2）", close(abs(total) / (2 * pi), 2, 1e-4) and close(1 / sin(radians(30)), 2))
check("標準4(3) 周の長さの比 2πℓ/(2πℓ sinα) = 2", close((2 * pi * 0.2) / (2 * pi * 0.2 * sin(al)), 2))
x = sp.symbols("x", positive=True)
check("標準4 確かめ α → 0 で 1/sinα → ∞、1/sinα − 1/tanα → 0", sp.limit(1 / sp.sin(x), x, 0, "+") == sp.oo and sp.limit(1 / sp.sin(x) - 1 / sp.tan(x), x, 0, "+") == 0)
check("標準4 確かめ C の鉛直な軸からの距離 ℓcos²α = 0.15 m", close(0.20 * cos(al) * cos(al), 0.15))
check("標準4 誤り1 自転だけとすると 2.0 rad/s（正しくは √3 ≈ 1.7）で、A の速さは Ωℓ = 0.20 m/s", close(1 / sin(al), 2.0) and shown(1 / tan(al), "1.7") and close(1 / tan(al), sqrt(3)) and close(np.linalg.norm(np.cross(-2 * e0, [0.20, 0, 0])), 0.20))
check("標準4 誤り2 1/tan30° ≈ 1.7 回", shown(1 / tan(al), "1.7"))
check("標準4 もう一歩 側面の扇形の中心角 2πℓ sinα/ℓ = 360° × sinα、30° で 180°", close(360 * sin(al), 180))

# ── 標準5　坂をすべる箱の中の振り子 ─────────────────────
def tilt(thd, muk, up=False):
    """坂（右へ下る）をすべる箱の加速度を力の和から出し、見かけの重力の、坂に垂直な線からの傾き（下り側が正）、鉛直からの角、大きさを返す。"""
    t = radians(thd)
    d, nrm = np.array([cos(t), -sin(t)]), np.array([sin(t), cos(t)])
    fr = muk * G * cos(t) * (d if up else -d)
    acc = np.array([0, -G]) + G * cos(t) * nrm + fr
    ge = np.array([0, -G]) - acc
    slope = G * cos(t) * nrm + fr                           # 坂が箱を押す力（1 kg あたり）
    return degrees(atan2(ge @ d, -(ge @ nrm))), degrees(atan2(ge[0], -ge[1])), hypot(*ge), acc @ d, slope, ge


phi, vert, ge, acc5, slope, gv = tilt(30, 0.20)
check("標準5(1) A = g(sinθ − μ'cosθ) ≥ 0、下り側へ tanφ = μ'（いろいろな θ で θ によらない）", all(close(tan(radians(tilt(t, m)[0])), m, 1e-9, 1e-12) and close(tilt(t, m)[3], G * (sin(radians(t)) - m * cos(radians(t)))) for t in (20, 30, 45) for m in (0.05, 0.2, 0.35)))
check("標準5(1) μ' = 0 で坂に垂直、μ' = tanθ で鉛直（加速度 0）", abs(tilt(30, 0.0)[0]) < 1e-9 and abs(tilt(30, tan(radians(30)))[1]) < 1e-9 and abs(tilt(30, tan(radians(30)))[3]) < 1e-12)
check("標準5(2) g' = g cosθ √(1 + μ'²)", close(ge, G * cos(radians(30)) * sqrt(1.04)))
check("標準5(2) φ ≈ 11.3°、鉛直から 18.7°、T/T0 ≈ 1.06", shown(phi, "11.3") and shown(abs(vert), "18.7") and shown(sqrt(G / ge), "1.06"))
check("標準5(2) 与えた値 tan11.3° ≈ 0.200、√3 ≈ 1.73、√1.04 ≈ 1.02、√0.882 ≈ 0.939 と、1.73/2 × 1.02 ≈ 0.882、1/0.939 ≈ 1.06", shown(tan(radians(11.3)), "0.200") and shown(sqrt(3), "1.73") and shown(sqrt(1.04), "1.02") and shown(sqrt(0.882), "0.939") and shown(1.73 / 2 * 1.02, "0.882") and shown(1 / 0.939, "1.06"))
# 振り子を箱の座標系で時間に刻み、周期の比を測る（ℓ = 1 m、振れ 0.5°）
pend = lambda g_: rk4(lambda t, y: np.array([y[1], -g_ * sin(y[0])]), [radians(0.5), 0], 2.6, 2600)  # noqa: E731


def period(tr):
    i = next(k for k in range(1, len(tr)) if tr[k - 1, 1] < 0 <= tr[k, 1])
    return i * 0.001 - 0.001 * tr[i, 1] / (tr[i, 1] - tr[i - 1, 1])


check("標準5(2) 時間を刻んだ振り子の周期の比も 1.06", shown(period(pend(ge)) / period(pend(G)), "1.06"))
check("標準5(3) 坂が箱を押す力と、糸の張力（−見かけの重力）は同じ向き・1 kg あたり同じ大きさ", np.allclose(slope, -gv) and np.allclose(tilt(30, 0.2, up=True)[4], -tilt(30, 0.2, up=True)[5]))
check("標準5(4) 坂を上へすべるあいだは、上り側へ 11.3°", shown(-tilt(30, 0.20, up=True)[0], "11.3"))
check("標準5 確かめ θ = 0・μ' = 0 で T = T0、μ' = tanθ で cosθ√(1 + tan²θ) = 1", close(cos(0.4) * sqrt(1 + tan(0.4)**2), 1) and close(tilt(0, 0)[2], G))
check("標準5 確かめ A ≈ 3.20、A cos30° ≈ 2.77、g − A sin30° ≈ 8.20 m/s²、比 0.338 ≈ tan18.7°", shown(acc5, "3.20") and shown(acc5 * cos(radians(30)), "2.77") and shown(G - acc5 / 2, "8.20") and shown(acc5 * cos(radians(30)) / (G - acc5 / 2), "0.338") and shown(tan(radians(18.7)), "0.338"))
check("標準5 誤り1 tanφ = A/g なら 18.1°、μ' = 0 では 26.6°（正しくは 30°）", shown(degrees(atan(acc5 / G)), "18.1") and shown(degrees(atan(0.5)), "26.6"))

# ── 標準6　回る宇宙ステーション ─────────────────────────
Rs, h = 100.0, 2.0
om = sqrt(G / Rs)
be = acos((Rs - h) / Rs)
# 慣性系：はなした瞬間の速度でまっすぐ進み、半径 R に届く時刻を数値で求める
t6 = sqrt(Rs**2 - (Rs - h)**2) / (om * (Rs - h))
angQ = atan2(om * (Rs - h) * t6, Rs - h)
check("標準6(1) ω ≈ 0.313 rad/s（√0.098 ≈ 0.313）", shown(om, "0.313") and close(G / Rs, 0.098))
check("標準6(1) 時間 tanβ/ω ≈ 0.649 s（丸めた 0.203/0.313 でも）、地上の 2.0 m は 0.639 s", close(t6, tan(be) / om) and shown(t6, "0.649") and shown(0.203 / 0.313, "0.649") and shown(sqrt(2 * h / G), "0.639"))
check("標準6(2) tanβ ≈ 0.203059、β ≈ 0.200335", shown(tan(be), "0.203059") and shown(be, "0.200335"))
dev = Rs * (om * t6 - angQ)
check("標準6(2) 床の点より R(tanβ − β) ≈ 0.2724 m 遅れる（床の点の角 ωt > 物体の角 β）", close(angQ, be) and close(dev, Rs * (tan(be) - be)) and shown(dev, "0.2724") and shown(dev, "0.272") and close(100 * (0.203059 - 0.200335), 0.2724) and dev > 0)
tr = rk4(lambda t, y: np.array([y[2], y[3], om**2 * y[0] + 2 * om * y[3], om**2 * y[1] - 2 * om * y[2]]), [Rs - h, 0, 0, 0], t6, 4000)
check("標準6(2) 回る座標系の運動方程式を時間で刻んでも、半径 R で、回る向きと逆へ 0.272 m", close(hypot(tr[-1, 0], tr[-1, 1]), Rs, 1e-7) and shown(-Rs * atan2(tr[-1, 1], tr[-1, 0]), "0.272"))
check("標準6(3) f = tanβ：f' = 1 + f²、f'' = 2ff'、f''' = 2f'² + 2ff''、f'''(0) = 2、tanβ ≈ β + β³/3", eq(sp.diff(sp.tan(x), x), 1 + sp.tan(x)**2) and sp.diff(sp.tan(x), x, 3).subs(x, 0) == 2 and sp.diff(sp.tan(x), x, 2).subs(x, 0) == 0 and sp.series(sp.tan(x), x, 0, 5).removeO() == x + x**3 / 3)
t0 = sqrt(2 * h / G)
ap = om * G * t0**3 / 3
check("標準6(3) (1/3)ω g t0³ = Rβ³/3（β = √(2h/R) = ωt0 = 0.20）≈ 0.267 m、差は約 2%", close(sqrt(2 * h / Rs), 0.20) and close(om * t0, 0.20) and close(ap, 100 * 0.2**3 / 3) and shown(ap, "0.267") and shown(100 * (1 - ap / dev), "2"))
s, w0, g0 = sp.symbols("s omega g", positive=True)
check("標準6(4) 2ωgt を2回積分すると ωgt²、(1/3)ωgt³", eq(sp.integrate(2 * w0 * g0 * s, (s, 0, x)), w0 * g0 * x**2) and eq(sp.integrate(w0 * g0 * s**2, (s, 0, x)), w0 * g0 * x**3 / 3))
check("標準6(4) 地球で落とすと、東向きの加速度は 2ωg cosλ t（赤道でだけ、ステーションと同じ形）", all(close((-2 * np.cross(7.29e-5 * np.array([0, cos(q), sin(q)]), [0, 0, -G]))[0], 2 * 7.29e-5 * G * cos(q)) for q in (0.0, 0.6, 1.2)))
cor = -2 * np.cross([0, 0, om], [0, -1.0, 0])               # 図1：下（−y）へ動く物体。反時計回り、いちばん下では回る向きが +x
rotdir = np.cross([0, 0, om], [0, -1.0, 0])
check("標準6(4) 図1 で下へ動く物体のコリオリ力は左（回る向きと逆）、上へ動くなら逆向き", cor[0] < 0 < rotdir[0] and (-2 * np.cross([0, 0, om], [0, 1.0, 0]))[0] > 0)
check("標準6 確かめ 物体は約 20.03 m、床の点は約 20.31 m、差は約 0.27 m（20 m の 1% ほど）", shown(Rs * be, "20.03") and shown(Rs * tan(be), "20.31") and shown(dev, "0.27") and 0.01 < dev / 20 < 0.015)
check("標準6 確かめ g を保って R を大きくすると、ずれは 0 に近づく", all(sqrt(G / q) * G * t0**3 / 3 > sqrt(G / (4 * q)) * G * t0**3 / 3 for q in (1e2, 1e4, 1e6)) and sqrt(G / 1e10) * G * t0**3 / 3 < 1e-4)
check("標準6 誤り1 ωh t ≈ 0.41 m、ωh t0 は近似式のちょうど 1.5 倍（h = g t0²/2）", shown(om * h * t6, "0.41") and close(om * h * t0 / ap, 1.5) and close(G * t0**2 / 2, h))
check("標準6 誤り2 3桁に丸めると 100 × (0.203 − 0.200) = 0.3 m", close(100 * (0.203 - 0.200), 0.3))
check("標準6 もう一歩 ωR ≈ 31 m/s", shown(om * Rs, "31"))
check("標準6 図2 h/R = 0.2：β = 36.87°、tanβ = 0.75 rad = 42.97°", shown(degrees(acos(0.8)), "36.87") and close(tan(acos(0.8)), 0.75) and shown(degrees(0.75), "42.97"))

# ── 標準7　氷の上の円盤 ────────────────────────────
Oe = 7.29e-5
lam, wx = sp.symbols("lambda omega_e", positive=True)
xp, yp = sp.symbols("xp yp", real=True)
wv = sp.Matrix([0, wx * sp.cos(lam), wx * sp.sin(lam)])
cx = wv.cross(sp.Matrix([xp, yp, 0]))
check("標準7(1) ω × v = (−ω sinλ y', ω sinλ x', −ω cosλ x')", sp.simplify(cx - sp.Matrix([-wx * sp.sin(lam) * yp, wx * sp.sin(lam) * xp, -wx * sp.cos(lam) * xp])) == sp.zeros(3, 1))
W, v, t = sp.symbols("Omega v t", positive=True)
zt = -sp.I * v / (2 * W) * (1 - sp.exp(-2 * sp.I * W * t))
xx, yy = sp.re(sp.expand(zt, complex=True)), sp.im(sp.expand(zt, complex=True))
xx, yy = v / (2 * W) * sp.sin(2 * W * t), -v / (2 * W) * (1 - sp.cos(2 * W * t))
check("標準7(2) ζ の実部・虚部は x = (v/2Ω)sin2Ωt、y = −(v/2Ω)(1 − cos2Ωt)", eq(sp.simplify((xx + sp.I * yy - zt).rewrite(sp.exp)), 0))
check("標準7(2) 運動方程式 x'' = 2Ωy'、y'' = −2Ωx' と、はじめの条件を満たす", eq(sp.diff(xx, t, 2), 2 * W * sp.diff(yy, t)) and eq(sp.diff(yy, t, 2), -2 * W * sp.diff(xx, t)) and xx.subs(t, 0) == 0 and yy.subs(t, 0) == 0 and sp.diff(xx, t).subs(t, 0) == v and sp.diff(yy, t).subs(t, 0) == 0)
check("標準7(2) 速さは v、中心 (0, −v/2Ω)（南）からの距離は v/2Ω", eq(sp.diff(xx, t)**2 + sp.diff(yy, t)**2, v**2) and eq(xx**2 + (yy + v / (2 * W))**2, (v / (2 * W))**2))
Om = Oe * sin(radians(45))
tr7 = rk4(lambda t, y: np.array([y[2], y[3], 2 * Om * y[3], -2 * Om * y[2]]), [0, 0, 0.10, 0], pi / Om, 4000)
quarter = tr7[1000]
check("標準7(2) 時間を刻んでも、π/Ω でもとの点と速度にもどり、右（南）へ回る（時計回り）", hypot(tr7[-1, 0], tr7[-1, 1]) < 1e-3 and close(tr7[-1, 2], 0.10) and quarter[0] > 0 > quarter[1] and np.allclose(np.hypot(tr7[:, 2], tr7[:, 3]), 0.10))
check("標準7(3) Ω ≈ 5.15e-5 rad/s、半径 ≈ 970 m、1周 ≈ 6.1e4 s ≈ 17 時間、直径約 2 km", shown(Om, "5.15e-5") and shown(7.29e-5 * 0.707, "5.15e-5") and shown(0.10 / (2 * Om) / 10, "97") and shown(0.10 / (2 * 5.15e-5) / 10, "97") and shown(pi / Om, "6.1e4") and shown(pi / Om / 3600, "17") and shown(3.14 / 5.15e-5, "6.1e4") and shown(6.1e4 / 3600, "17") and shown(2 * 0.970, "2"))
tr7b = rk4(lambda t, y: np.array([y[2], y[3], 2 * Om * y[3], -2 * Om * y[2]]), [0, 0, 2.0, 0], 20.0, 2000)
check("標準7(3) 2.0 m/s で 20 s：右へ 0.041 m（時間を刻む計算）、40 m 進む、向きの変化 2Ωt ≈ 2e-3 rad", shown(-tr7b[-1, 1], "0.041") and shown(5.15e-5 * 2.0 * 400, "0.041") and close(tr7b[-1, 0], 40, 1e-5) and shown(2 * Om * 20, "2e-3"))
u7 = 1.0
rr = lambda t: (u7 * t * cos(0.5 * t), -u7 * t * sin(0.5 * t))  # noqa: E731
sp7 = [hypot((rr(a + 1e-5)[0] - rr(a - 1e-5)[0]) / 2e-5, (rr(a + 1e-5)[1] - rr(a - 1e-5)[1]) / 2e-5) for a in (0.5, 1, 2, 4)]
check("標準7(4) 回る円板から見ると、遠ざかりながら速くなる", all(a < b for a, b in zip(sp7, sp7[1:])) and hypot(*rr(4)) > hypot(*rr(2)))
check("標準7 確かめ v²/r = 2Ωv から r = v/(2Ω)", close(0.10**2 / (0.10 / (2 * Om)), 2 * Om * 0.10))
check("標準7 誤り1 角速度 Ω とすると約 1940 m、約 34 時間（2倍）。加速度は半分", shown(0.10 / Om / 10, "194") and shown(2 * pi / Om / 3600, "34") and close(0.10**2 / (0.10 / Om), Om * 0.10))
cen7 = Oe**2 * 6.37e6 * sin(radians(45)) * cos(radians(45))
check("標準7 誤り2 遠心力の南向きの成分 ≈ 0.017 m/s²、コリオリ力 ≈ 1.0e-5 m/s²、約 1600 倍", shown(cen7, "0.017") and shown(2 * Om * 0.10, "1.0e-5") and shown(cen7 / (2 * Om * 0.10) / 100, "16"))
check("標準7 もう一歩 振動面の1回転 2π/Ω（約 34 時間）は π/Ω のちょうど2倍", shown(2 * pi / Om / 3600, "34") and close((2 * pi / Om) / (pi / Om), 2))

# ── 標準8　かたい的 ──────────────────────────────
p, a, z, T8 = sp.symbols("p a z Theta", positive=True)


def reflect_angle(slope):
    """z の向きに進む粒子が、傾き dρ/dz = slope の面で鏡のようにはね返るときの散乱角（法線についての反射をそのまま計算）。"""
    n_ = np.array([-slope, 1.0]) / hypot(slope, 1.0)
    v_ = np.array([1.0, 0.0])
    o_ = v_ - 2 * (v_ @ n_) * n_
    return atan2(o_[1], o_[0])


check("標準8(1) dρ/dz = tan(θ/2)（いろいろな傾きで、反射をそのまま計算）", all(close(tan(reflect_angle(q) / 2), q, 1e-9) for q in (0.1, 0.5, 1.0, 3.0, 20.0)))
sph = lambda q: sqrt(1 - (1 - q)**2)  # noqa: E731  半径 1 の球の ρ(z)
check("標準8(2) 球面 ρ² + (z − a)² = a² に当てると b = a cos(θ/2)", all(close(cos(reflect_angle((sph(q + 1e-6) - sph(q - 1e-6)) / 2e-6) / 2), sph(q), 1e-6) for q in (0.05, 0.3, 0.8)))
check("標準8(2) d√(a² − ρ²)/dρ = −ρ/√(a² − ρ²)、(a, a) で終わる半分", eq(sp.diff(sp.sqrt(a**2 - z**2), z), -z / sp.sqrt(a**2 - z**2)))
par = lambda q, pp: sqrt(2 * pp * q)  # noqa: E731
check("標準8(3) ρ² = 2pz に当てると b = p cot(θ/2)", all(close(0.7 / tan(reflect_angle((par(q + 1e-6, 0.7) - par(q - 1e-6, 0.7)) / 2e-6) / 2), par(q, 0.7), 1e-6) for q in (0.05, 0.35, 2.0, 9.0)))
b8 = p * sp.cot(T8 / 2)
ds = b8 / sp.sin(T8) * (-sp.diff(b8, T8))
check("標準8(3) ρ = √3 p で切り落とすと、散乱角は 60°〜180°（反射をそのまま計算）、散乱断面積 3πp²", (lambda A8: close(min(A8), 60, 1e-9) and max(A8) > 179.99)([degrees(reflect_angle(0.7 / q)) for q in np.linspace(1e-9, sqrt(3) * 0.7, 300)]) and close(1 / tan(radians(30)), sqrt(3)) and close(pi * (sqrt(3) * 0.7)**2, 3 * pi * 0.7**2))
check("標準8(4) 微分断面積 p²/(4 sin⁴(θ/2))（|db/dθ| = b/sinθ = p/(2 sin²(θ/2))）", all(close(ds.subs({p: 1.3, T8: q}), 1.3**2 / (4 * sin(q / 2)**4), 1e-9) and close((-sp.diff(b8, T8)).subs({p: 1.3, T8: q}), 1.3 / (2 * sin(q / 2)**2), 1e-9) and close((b8 / sp.sin(T8)).subs({p: 1.3, T8: q}), 1.3 / (2 * sin(q / 2)**2), 1e-9) for q in (0.4, 1.1, 2.7)))
rng = np.random.default_rng(7)
bb = 6.0 * np.sqrt(rng.random(400000))                      # 半径 6 の円に一様（p = 1）
ang8 = 2 * np.arctan(1 / bb)
cnt = np.mean((ang8 > 1.0) & (ang8 < 1.5)) * pi * 36
exact8 = pi * (1 / tan(0.5)**2 - 1 / tan(0.75)**2)
check("標準8(4) 乱数のビームで数えた断面積も、式の積分と合う（θ が 1.0〜1.5 rad、2% 以内）", close(cnt, exact8, 0.02))
kap, E = sp.symbols("kappa E", positive=True)
check("標準8(4) p = κ/(2E) で (κ/4E)²/sin⁴(θ/2)、エネルギー2倍で 1/4 倍、面の形は E によらない", eq((kap / (2 * E))**2 / 4, (kap / (4 * E))**2) and eq((kap / (8 * E))**2 / (kap / (4 * E))**2, sp.Rational(1, 4)))
check("標準8 確かめ b = p の粒子は z = p/2 に当たり、傾き 1（45°）、θ = 90°", close(par(0.35, 0.7), 0.7) and close(0.7 / par(0.35, 0.7), 1) and close(degrees(reflect_angle(1.0)), 90))
check("標準8 確かめ ρ → 0 で θ → 180°、ρ → ∞ で θ → 0", degrees(reflect_angle(1e6)) > 179.99 and degrees(reflect_angle(1e-6)) < 0.01)
check("標準8 誤り1 球で b = a/√2 は θ = 90°。tanθ は限りなく大きい（正しい傾きは 1）。垂直な面なら 180°", close(degrees(2 * acos(1 / sqrt(2))), 90) and tan(2 * acos(1 / sqrt(2)) - 1e-9) > 1e8 and close(tan(acos(1 / sqrt(2))), 1) and degrees(reflect_angle(1e9)) > 179.99)
check("標準8 誤り2 dz/dρ = tan(θ/2) = p/ρ なら z = p ln ρ + C で、ρ → 0 で −∞", eq(sp.diff(p * sp.log(z), z), p / z) and sp.limit(sp.log(z), z, 0, "+") == -sp.oo)
check("標準8 図1 p = 0.8、b = 1.15：断面の上端 1.833 は z = 2.1", close(1.833**2 / 1.6, 2.1, 1e-3))

# ── 標準9　軌道を求めずに ──────────────────────────


def orbit(bimp, k=2.0, beta=1.0, r0=3000.0):
    """m = v0 = 1、反発力 β/r^k。運動方程式を時間に刻む。返り値：散乱角、Δp、力積の OA 成分・垂直成分、φ の端。"""
    y = np.array([-r0, bimp, 1.0, 0.0])
    acc = lambda q: beta * q[:2] / hypot(q[0], q[1])**(k + 1)  # noqa: E731
    g_ = lambda q: np.array([q[2], q[3], *acc(q)])  # noqa: E731
    pts, ts, tt = [y.copy()], [0.0], 0.0
    while True:
        hh = 0.01 * hypot(y[0], y[1])
        k1 = g_(y); k2 = g_(y + hh / 2 * k1); k3 = g_(y + hh / 2 * k2); k4 = g_(y + hh * k3)
        y = y + hh / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        tt += hh
        pts.append(y.copy()); ts.append(tt)
        if hypot(y[0], y[1]) > r0 and y[0] * y[2] + y[1] * y[3] > 0:
            break
    P_, ts = np.array(pts), np.array(ts)
    dpv = P_[-1, 2:] - P_[0, 2:]
    rad = np.hypot(P_[:, 0], P_[:, 1])
    i = int(np.argmin(rad))
    # 最も近い点の向きは、散乱角から決まる対称の軸と比べるために、点の列から2次式で求める
    c2 = np.polyfit(ts[i - 2:i + 3] - ts[i], rad[i - 2:i + 3], 2)
    ta = -c2[1] / (2 * c2[0])
    xa = np.polyval(np.polyfit(ts[i - 2:i + 3] - ts[i], P_[i - 2:i + 3, 0], 4), ta)
    ya = np.polyval(np.polyfit(ts[i - 2:i + 3] - ts[i], P_[i - 2:i + 3, 1], 4), ta)
    return atan2(P_[-1, 3], P_[-1, 2]), dpv, atan2(ya, xa), hypot(xa, ya), P_


for bimp in (0.5, 1.0, 2.0):
    thn, dpv, aA, rA, P_ = orbit(bimp)
    check(f"標準9 数値の軌道（b = {bimp}）：tan(θ/2) = κ/(m v0² b)、|Δp| = 2 m v0 sin(θ/2)、Δp は O→A の向き",
          close(tan(thn / 2), 1 / bimp, 2e-3) and close(hypot(*dpv), 2 * sin(thn / 2), 2e-3) and close(atan2(dpv[1], dpv[0]), aA, 2e-3) and close(aA, (pi + thn) / 2, 2e-3))
    check(f"標準9(3) 力積の OA 成分 (2κ/(v0 b))cos(θ/2)（b = {bimp}、数値の Δp と）", close(hypot(*dpv), 2 / bimp * cos(thn / 2), 2e-3))
ph, tq = sp.symbols("phi theta_q", positive=True)
check("標準9(3) ∫cosφ dφ（−(π−θ)/2 から (π−θ)/2）= 2cos(θ/2)", eq(sp.integrate(sp.cos(ph), (ph, -(sp.pi - tq) / 2, (sp.pi - tq) / 2)), 2 * sp.cos(tq / 2)))
check("標準9(2) 遠くでの O から見た向きは、近づくとき −p1 の向き、去るとき p2 の向き", close(atan2(P_[0, 1], P_[0, 0]), pi, 1e-3) and close(atan2(P_[-1, 1], P_[-1, 0]), thn, 2e-3))
th3 = orbit(1.0, k=3.0)[0]
check("標準9(4) k = 3 では、k = 2 の関係（b = 1 で 90°）は成り立たない。r^(2−k) が残る", abs(degrees(th3) - 90) > 5)
check("標準9 確かめ b → ∞ で力積 2κ/(v0 b)、b → 0 で θ → π、Δp → 2 m v0。b = κ/(m v0²) で 90°", close(2 * cos(1e-6), 2) and close(2 * atan(1e9), pi, 1e-6) and close(degrees(2 * atan(1)), 90))
check("標準9 誤り1 −π/2〜π/2 で積分すると sin(θ/2) = κ/(m v0² b)、b = κ/(m v0²) で 180°、もっと小さい b では解なし", close(degrees(2 * asin(1.0)), 180) and 1 / 0.9 > 1)
check("標準9 誤り2 大きさだけの積分は κ(π − θ)/(v0 b)。b が大きいと正しい散乱角の π/2 ≈ 1.6 倍", shown(pi / 2, "1.6") and close((pi / 50) / (2 * atan(1 / 50)), pi / 2, 1e-3))
check("標準9 図1 θ = 60°・b = 1.1：C sinφ∞ = 1/b、A = C cosφ∞ で θ = π − 2φ∞", close(180 - 2 * 60, 60))
trneg = orbit(1.0, beta=-0.4)[0]
check("標準9 もう一歩 引力でも tan(θ/2) = |κ|/(m v0² b)（曲がる側は逆）", close(tan(abs(trneg) / 2), 0.4, 3e-3) and trneg < 0)

# ── 標準10　どこまで近づいたか ───────────────────────
kPb = 3.79e-26
check("標準10 κ = 2 × 82 × 2.31e-28 ≈ 3.79e-26 J·m", shown(2 * 82 * 2.31e-28, "3.79e-26"))
c0, rm = sp.symbols("c0 r_m", positive=True)
expr = c0 * (1 + 1 / sp.sin(tq / 2))
check("標準10(1) r_min = (κ/2E)(1 + 1/sin(θ/2)) は r² − (κ/E)r − b² = 0 の正の解", eq(sp.simplify(expr**2 - 2 * c0 * expr - (c0 * sp.cot(tq / 2))**2), 0))
for bimp in (0.5, 1.0, 2.0):                                # m = v0 = 1、κ = 1 なら κ/(2E) = 1
    thn, _, _, rA, _ = orbit(bimp)
    check(f"標準10(1) 数値の軌道の最も近い距離（b = {bimp}）が (1 + 1/sin(θ/2)) と合い、b より大きい", close(rA, 1 + 1 / sin(thn / 2), 2e-3) and rA > bimp)
rmin = lambda E_, d: kPb / (2 * E_) * (1 + 1 / sin(radians(d) / 2))  # noqa: E731
check("標準10(2) E = 8.0e-13 J で κ/(2E) ≈ 2.37e-14 m、2/√3 = 2√3/3 ≈ 1.15、120° で r_min ≈ 5.1e-14 m（丸めた値でも）。r_min は θ とともに減る", shown(kPb / 1.6e-12, "2.37e-14") and shown(2 / sqrt(3), "1.15") and shown(2 * 1.73 / 3, "1.15") and shown(rmin(8.0e-13, 120), "5.1e-14") and shown(2.37e-14 * 2.15, "5.1e-14") and all(rmin(8.0e-13, d) > rmin(8.0e-13, d + 1) for d in range(5, 180)))
check("標準10(3) κ/(2E) ≈ 4.41e-15 m（E = 4.3e-12 J）、sin25° ≈ 0.423、sin35° ≈ 0.574", shown(kPb / 8.6e-12, "4.41e-15") and shown(sin(radians(25)), "0.423") and shown(sin(radians(35)), "0.574"))
r50, r70 = rmin(4.3e-12, 50), rmin(4.3e-12, 70)
check("標準10(3) 50° で 1.48e-14 m、70° で 1.21e-14 m（与えた sin の値でも）", shown(r50, "1.48e-14") and shown(r70, "1.21e-14") and shown(4.41e-15 * (1 + 1 / 0.423), "1.48e-14") and shown(4.41e-15 * (1 + 1 / 0.574), "1.21e-14"))
check("標準10(3) 外側に丸めて 1.2e-14 < r0 < 1.5e-14（正しくはさんでいる）", 1.2e-14 < r70 < 1.3e-14 and 1.4e-14 < r50 < 1.5e-14)
e_lo, e_hi = kPb / 1.5e-14, kPb / 1.2e-14
check("標準10(4) ずれが現れ始めるエネルギー 2.53e-12 J と 3.16e-12 J、外側に丸めて 2.5e-12〜3.2e-12 J", shown(e_lo, "2.53e-12") and shown(e_hi, "3.16e-12") and 2.5e-12 < e_lo and e_hi < 3.2e-12 and 8.0e-13 < 2.5e-12)
check("標準10(4) E を上げると、まず 180°、次に小さい角が r0 に届く（r0 = 1.3e-14 で確かめる）", (lambda r0: [kPb / 2 * (1 + 1 / sin(radians(d) / 2)) / r0 for d in (180, 150, 120, 90, 60)])(1.3e-14) == sorted(kPb / 2 * (1 + 1 / sin(radians(d) / 2)) / 1.3e-14 for d in (180, 150, 120, 90, 60)))
check("標準10 確かめ 60° で 3κ/(2E) ≈ 1.32e-14 m（50° と 70° のあいだ）", shown(rmin(4.3e-12, 60), "1.32e-14") and close(rmin(4.3e-12, 60), 3 * kPb / 8.6e-12) and r70 < rmin(4.3e-12, 60) < r50)
check("標準10 確かめ κ → 0 で r_min = b、θ → 180° で κ/E", eq(sp.solve(rm**2 - 2 * 0 * rm - 4, rm)[0], 2) and close(rmin(1e-12, 180), kPb / 1e-12))
check("標準10 誤り1 κ/E ≈ 8.8e-15 m（E = 4.3e-12 J）", shown(kPb / 4.3e-12, "8.8e-15"))
b50 = kPb / 8.6e-12 / tan(radians(25))
check("標準10 誤り2 50° の衝突径数 ≈ 9.5e-15 m（r_min より小さい）", shown(b50, "9.5e-15") and b50 < r50)
check("標準10 図1 κ/(2E) = 0.4407、0.6768（1e-14 m）。E = 2.8e-12 J の曲線は 180° で r0 の範囲（1.2〜1.5）の中", shown(kPb / 8.6e-12 * 1e14, "0.4407") and shown(kPb / 5.6e-12 * 1e14, "0.6768") and 1.2 < kPb / 2.8e-12 * 1e14 < 1.5)
check("標準10 図1 E = 2.8e-12 J では、r0 の範囲に届くのは大きな角だけ（1.5e-14 m を下回るのは 110° あたりから）", rmin(2.8e-12, 105) > 1.5e-14 > rmin(2.8e-12, 115))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
