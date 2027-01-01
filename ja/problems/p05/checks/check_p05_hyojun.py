#!/usr/bin/env python3
"""問題集 第5巻「保存則」標準1〜10 の検算（乙）。
問題文の答え・解説の要になる途中の結果・確かめと「よくある誤り」の値・ヒントと図の中の数値を、
解説の式をなぞらずに確かめる。式は SymPy で、値は数値（小さな刻みで運動を追う計算、数値積分、1回ずつの衝突の追跡）で確かめる。
使い方: python3 -B ja/problems/p05/checks/check_p05_hyojun.py   （各行が OK なら合格）"""
import math
from decimal import ROUND_HALF_UP, Decimal
from fractions import Fraction as Fr

import sympy as sp

G = 9.8
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(a - b)) == 0


def near(a, b, rel=1e-9, abs_=1e-12):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def shown(val, txt):
    """原稿に書いた小数 txt（文字列）が、丸める前の値 val を、その桁で四捨五入したものか。"""
    d = Decimal(str(sp.N(val, 30)))
    return d.quantize(Decimal(txt), rounding=ROUND_HALF_UP) == Decimal(txt)


def simpson(f, a, b, n=2000):
    h = (b - a) / n
    s = f(a) + f(b)
    for i in range(1, n):
        s += (4 if i % 2 else 2) * f(a + i * h)
    return s * h / 3


def rk4(f, y, h):
    k1 = f(y)
    k2 = f([a + h / 2 * b for a, b in zip(y, k1)])
    k3 = f([a + h / 2 * b for a, b in zip(y, k2)])
    k4 = f([a + h * b for a, b in zip(y, k3)])
    return [a + h / 6 * (p + 2 * q + 2 * r + s) for a, p, q, r, s in zip(y, k1, k2, k3, k4)]


def cross(a, b):
    return (a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0])


# ── 標準1　燃料を噴いて進む ────────────────────────────
M, dM, V, dV, u, dt, M0 = sp.symbols("M dM V dV u dt M_0", positive=True)
before = M * V
after = (M - dM) * (V + dV) + dM * (V - u)
check("標準1(1) MV =（M−Δm)(V+ΔV)+Δm(V−u) から MΔV = uΔm + ΔmΔV", eq(after - before, M * dV - u * dM - dM * dV))
check("標準1(1) 燃料の速さを V+ΔV−u としたときの運動量のちがいは、ちょうど ΔmΔV", eq(dM * (V + dV - u) - dM * (V - u), dM * dV))


def burn(m0, m1, uu, n=20000):
    """燃料を n 個のかけらに分け、1個ずつ運動量の保存で追う（かけらは、噴いたあとのロケットに対して u）。"""
    d = (m0 - m1) / n
    m, v, p = m0, 0.0, 0.0
    for _ in range(n):
        v2 = v + d * uu / m
        p += d * (v2 - uu)  # 噴いたかけらの運動量
        m -= d
        v = v2
    return v, p


for m0, m1 in ((100, 10.9), (100, 19), (100, 50)):
    v, p = burn(m0, m1, 3.0)
    check(f"標準1(2) かけらごとの追跡が u ln(M0/M) に合う（{m0} → {m1} t）", near(v, 3.0 * math.log(m0 / m1), 2e-4))
    check(f"標準1 確かめ 噴いた燃料の運動量の和 = −MV（{m0} → {m1} t）", near(p, -m1 * v, 1e-9))
check("標準1(3) 本体 9.9 t、燃料 89.1 t、残り 10.9 t", near(99 * 0.10, 9.9) and near(99 - 9.9, 89.1) and near(1.0 + 9.9, 10.9))
check("標準1(3) 2段：本体 9.0・0.90 t、燃料 81・8.1 t、燃料の合計は1段と同じ 89.1 t", near(90 * 0.1, 9) and near(90 - 9, 81) and near(9 * 0.9, 8.1) and near(81 + 8.1, 89.1))
check("標準1(3) 2段の質量 100 → 19、10 → 1.9、比はどちらも 100/19", near(100 - 81, 19) and near(19 - 9, 10) and near(10 - 8.1, 1.9) and near(10 / 1.9, 100 / 19))
check("標準1(3) ln(100/10.9) = 2.216、ln(100/19) = 1.661、ln 10 = 2.303", shown(math.log(100 / 10.9), "2.216") and shown(math.log(100 / 19), "1.661") and shown(math.log(10), "2.303"))
one, two1 = 3 * math.log(100 / 10.9), 3 * math.log(100 / 19)
check("標準1(3) 1段 6.6 km/s、2段 4.983 → 10.0 km/s（与えた対数でも、正確な値でも）", shown(one, "6.6") and shown(3 * 2.216, "6.6") and near(3 * 1.661, 4.983) and shown(2 * two1, "10.0") and shown(2 * 4.983, "10.0"))
check("標準1(4) 比 (m+W)/(m+0.1W) < 10（m > 0 でいつも）、上限 6.9 km/s < 8", all((m + W) / (m + 0.1 * W) < 10 for m in (1e-6, 0.01, 1, 50) for W in (1, 99, 1e4)) and shown(3 * 2.303, "6.9") and shown(3 * math.log(10), "6.9"))
check("標準1(4) 10m + W − (m + W) = 9m", eq(10 * M + V - (M + V), 9 * M))
check("標準1(4) 81 t を噴いたとき 4.98 km/s、残り 8.1 t で 1段は 1.7、2段は 5.0 km/s", shown(two1, "4.98") and shown(one, "6.65") and shown(6.65 - 4.98, "1.7") and shown(3 * math.log(19 / 10.9), "1.7") and shown(3 * math.log(10 / 1.9), "5.0"))
mp = sp.symbols("mp", positive=True)
check("標準1 確かめ M' ln(M0/M') を微分すると ln(M0/M') − 1", eq(sp.diff(mp * sp.log(M0 / mp), mp), sp.log(M0 / mp) - 1))
check("標準1 確かめ 燃料が少しなら V ≈ uΔm/M0", eq(sp.limit(u * sp.log(M0 / (M0 - dM)) / dM, dM, 0), u / M0))
check("標準1 誤り2 M dV = −(V+u)dM の解は V = u(M0/M − 1)、1段で約 25 km/s", eq(M * sp.diff(u * (M0 / M - 1), M), -(u * (M0 / M - 1) + u)) and shown(3 * (100 / 10.9 - 1), "25"))
check("標準1 誤り3 2段目を 19 t から始めると、合計は1段と同じ 6.6 km/s", near(two1 + 3 * math.log(19 / (19 - 8.1)), one) and shown(two1 + 3 * math.log(19 / 10.9), "6.6"))
check("標準1 もう一歩 2倍の速さには質量の比を2乗", eq(sp.expand_log(sp.log((M0 / M) ** 2), force=True), 2 * sp.expand_log(sp.log(M0 / M), force=True)))


# ── 標準2　あいだに1つはさむ ──────────────────────────
def hit(m1, v1, m2, v2, e=1):
    """1直線上の衝突を、運動量と反発係数の連立方程式で解く。"""
    a, b = sp.symbols("a b")
    s = sp.solve([sp.Eq(m1 * a + m2 * b, m1 * v1 + m2 * v2), sp.Eq(b - a, e * (v1 - v2))], [a, b])
    return sp.simplify(s[a]), sp.simplify(s[b])


m1s, m2s, vs, x = sp.symbols("m_1 m_2 v x", positive=True)
a1, b1 = hit(m1s, vs, m2s, 0)
check("標準2(1) 止まった球への弾性衝突 2m1v/(m1+m2)、(m1−m2)v/(m1+m2)", eq(b1, 2 * m1s * vs / (m1s + m2s)) and eq(a1, (m1s - m2s) * vs / (m1s + m2s)))
_, vb = hit(4, vs, 1, 0)
check("標準2(1) B は 8v/5、割合 16/25 = 0.64", vb == sp.Rational(8, 5) * vs and sp.simplify(vb**2 / (4 * vs**2)) == sp.Rational(16, 25) and near(16 / 25, 0.64))
va, vc = hit(4, vs, x, 0)
vc2, vbx = hit(x, vc, 1, 0)
check("標準2(2) C は 8v/(4+x)、B は 16xv/((1+x)(4+x))", eq(vc, 8 * vs / (4 + x)) and eq(vbx, 16 * x * vs / ((1 + x) * (4 + x))))
check("標準2(3) B = 16v/(x + 4/x + 5)、x + 4/x − 4 = (x−2)²/x", eq(vbx, 16 * vs / (x + 4 / x + 5)) and eq(x + 4 / x - 4, (x - 2) ** 2 / x))
grid = [Fr(k, 100) for k in range(5, 2000)]
bf = lambda q: 16 * q / ((1 + q) * (4 + q))  # noqa: E731
check("標準2(3) 最大は x = 2（0.05〜20 を 0.01 刻みで探す）で 16/9 ≈ 1.78、割合 64/81 ≈ 0.79", max(grid, key=bf) == 2 and bf(Fr(2)) == Fr(16, 9) and shown(16 / 9, "1.78") and Fr(16, 9) ** 2 / 4 == Fr(64, 81) and shown(64 / 81, "0.79"))
v3 = [sp.simplify(q.subs(x, 2) / vs) for q in (va, vc2, vbx)]
check("標準2(3) x = 2 で A 1/3、C 4/9（C は途中 4/3）、B 16/9、この順に大きい", v3 == [sp.Rational(1, 3), sp.Rational(4, 9), sp.Rational(16, 9)] and sp.simplify(vc.subs(x, 2) / vs) == sp.Rational(4, 3) and v3[0] < v3[1] < v3[2])
check("標準2 確かめ 運動量 4/3 + 8/9 + 16/9 = 4、エネルギー 4/9 + 32/81 + 256/81 = 4", Fr(4, 3) + Fr(8, 9) + Fr(16, 9) == 4 and Fr(4, 9) + Fr(32, 81) + Fr(256, 81) == 4 and 4 * v3[0] ** 2 + 2 * v3[1] ** 2 + v3[2] ** 2 == 4)
check("標準2(4) x = 1 と x = 4 で 8/5（16/(2·5)、64/(5·8)）。同じ質量なら速度が入れかわる", bf(Fr(1)) == bf(Fr(4)) == Fr(8, 5) and hit(1, vs, 1, 0) == (0, vs))


def chain(n):
    """4m と m のあいだに、質量の比をそろえて n 個はさむ。"""
    ms = [4 ** (1 - i / (n + 1)) for i in range(n + 2)]
    v = 1.0
    for a, b in zip(ms, ms[1:]):
        v *= 2 * a / (a + b)
    return v


check("標準2(5) たくさんはさむと 2v に近づき、2v をこえない（3つで約 1.88v）", shown(chain(3), "1.88") and chain(1) < chain(3) < chain(30) < chain(3000) < 2 and chain(3000) > 1.999)
check("標準2 確かめ x → 0、x → ∞ で B の速さ → 0", sp.limit(vbx, x, 0) == 0 and sp.limit(vbx, x, sp.oo) == 0)
def rebound(q):
    """A・C・B（質量 4, q, 1）の衝突を、もうぶつからなくなるまで1回ずつ追い、B の速さと衝突の回数を返す。"""
    ms, pos, vel, k = [4.0, q, 1.0], [0.0, 1.0, 2.0], [1.0, 0.0, 0.0], 0
    while True:
        hits = [((pos[i + 1] - pos[i]) / (vel[i] - vel[i + 1]), i) for i in (0, 1) if vel[i] > vel[i + 1] + 1e-14]
        if not hits:
            return vel[2], k
        t, i = min(hits)
        pos = [p + t * s for p, s in zip(pos, vel)]
        pos[i] = pos[i + 1]
        vg = (ms[i] * vel[i] + ms[i + 1] * vel[i + 1]) / (ms[i] + ms[i + 1])
        vel[i], vel[i + 1] = 2 * vg - vel[i], 2 * vg - vel[i + 1]
        k += 1


check("標準2 確かめ 軽い C（x = 0.0001）は何度も往復し、B は最後に約 8v/5。x = 2 では2回で終わる", near(rebound(1e-4)[0], 1.6, 1e-3) and rebound(1e-4)[1] > 10 and rebound(2.0)[1] == 2 and near(rebound(2.0)[0], 16 / 9))
check("標準2 誤り1 V = 4v なら B の運動エネルギー 8mv² は、はじめの 2mv² の4倍", Fr(1, 2) * 16 == 8 and Fr(1, 2) * 4 == 2)
check("標準2 誤り2 (16/9)² ≈ 3.2", shown((16 / 9) ** 2, "3.2"))
check("標準2 誤り3 x = 2.5 では約 1.76v（最大の約 1.78v より小さい）", shown(float(bf(Fr(5, 2))), "1.76") and bf(Fr(5, 2)) < Fr(16, 9))

# ── 標準3　動くお椀 ───────────────────────────────
mm, Rr = 1.0, 1.0


def bowl_run(MM, h=2e-5):
    """床に止まった座標で、溝が押す力を拘束から決めて運動を追う（解説の式は使わない）。"""
    def acc(s):
        xx, yy, X, vx, vy, VX = s
        d = xx - X
        rel2 = (vx - VX) ** 2 + vy**2
        N = Rr * (rel2 - G * yy) / (d * d * (1 / mm + 1 / MM) + yy * yy / mm)  # 溝の円の上にとどまる条件から
        return [vx, vy, VX, -N * d / Rr / mm, -N * yy / Rr / mm - G, N * d / Rr / MM]
    s = [-Rr, 0.0, 0.0, 0.0, 0.0, 0.0]
    xg = -mm * Rr / (mm + MM)
    a = MM * Rr / (MM + mm)
    dev, prev = 0.0, s
    while s[0] - s[2] < 0:
        prev, s = s, rk4(acc, s, h)
        dev = max(dev, abs(((s[0] - xg) / a) ** 2 + (s[1] / Rr) ** 2 - 1))
    f = (0 - (prev[0] - prev[2])) / ((s[0] - s[2]) - (prev[0] - prev[2]))
    s = [p + f * (q - p) for p, q in zip(prev, s)]
    d = s[0] - s[2]
    N = Rr * ((s[3] - s[5]) ** 2 + s[4] ** 2 - G * s[1]) / (d * d * (1 / mm + 1 / MM) + s[1] ** 2 / mm)
    return dev, s[3], -s[5], N


for MM in (3.0, 1.0):
    dev, v, VV, N = bowl_run(MM)
    check(f"標準3(1) 道すじは横 MR/(M+m)・縦 R の楕円（M = {MM:g}m、追跡）", dev < 1e-6)
    check(f"標準3(3) 最下点の速さ √(2MgR/(M+m))、お椀はその m/M 倍（M = {MM:g}m）", near(v, math.sqrt(2 * MM * G * Rr / (MM + mm)), 1e-5) and near(VV, v * mm / MM, 1e-5))
    check(f"標準3(4) 溝が押す力 mg(3 + 2m/M)（M = {MM:g}m）", near(N, mm * G * (3 + 2 * mm / MM), 1e-5))
check("標準3(2) M = 3m：横 3R/4、C は ±R/4。小物体 3R/2 右、お椀 R/2 左", near(3 / 4 * 2, 1.5) and near(0.75 / 3, 0.25) and near(1.5 * mm - 3 * 0.5, 0))
check("標準3(3) M = 3m で v² = 3gR/2", near(2 * 3 / 4, 1.5))
check("標準3(4) M = 3m で 11/3", Fr(3) + Fr(2, 3) == Fr(11, 3))
tt = sp.symbols("t")
xi, yy = sp.Function("xi")(tt), sp.Function("y")(tt)
d1 = sp.diff(xi**2 + yy**2, tt)
check("標準3(4) 円の式を2で割って2回微分 ξ'² + ξξ'' + y'² + yy''", eq(sp.diff(d1 / 2, tt), sp.diff(xi, tt) ** 2 + xi * sp.diff(xi, tt, 2) + sp.diff(yy, tt) ** 2 + yy * sp.diff(yy, tt, 2)))
ms, Ms, gs, Rs = sp.symbols("m M g R", positive=True)
v2 = 2 * Ms * gs * Rs / (Ms + ms)
check("標準3(4) ξ'² = 2gR(1 + m/M)", eq(((Ms + ms) / Ms) ** 2 * v2, 2 * gs * Rs * (1 + ms / Ms)))
check("標準3 確かめ M → ∞ で v² → 2gR、N → 3mg、横の幅 → R", sp.limit(v2, Ms, sp.oo) == 2 * gs * Rs and sp.limit(ms * gs * (3 + 2 * ms / Ms), Ms, sp.oo) == 3 * ms * gs and sp.limit(Ms * Rs / (Ms + ms), Ms, sp.oo) == Rs)
check("標準3 確かめ R = 0.30 m で v² = 4.41、v = 2.1、V = 0.70 m/s、2.205 + 0.735 = 2.94 = 9.8×0.30 J", near(1.5 * 9.8 * 0.30, 4.41) and near(math.sqrt(4.41), 2.1) and near(2.1 / 3, 0.70) and near(0.5 * 4.41, 2.205) and near(0.5 * 3 * 0.49, 0.735) and near(9.8 * 0.30, 2.94))
vw = math.sqrt(2 * 9.8 * 0.30)
check("標準3 誤り1 √(2gR) ≈ 2.4 m/s、小物体だけで 2.94 J、お椀の分 0.98 J が余る", shown(vw, "2.4") and near(0.5 * vw**2, 2.94) and near(0.5 * 3 * (vw / 3) ** 2, 0.98))
check("標準3 誤り2 床から見た速さで計算すると M = 3m で 5mg/2、M → ∞ では 3mg、M → 0 では mg（正しい力は限りなく大きい）", eq((1 + v2 / (gs * Rs)).subs(Ms, 3 * ms), sp.Rational(5, 2)) and sp.limit(1 + v2 / (gs * Rs), Ms, sp.oo) == 3 and sp.limit(1 + v2 / (gs * Rs), Ms, 0, "+") == 1 and sp.limit(3 + 2 * ms / Ms, Ms, 0, "+") == sp.oo)

# ── 標準4　円をえがくおもり ────────────────────────────
ell, th = 0.40, math.radians(60)
w = math.sqrt(G / (ell * math.cos(th)))
check("標準4(3) ω² = 9.8/(0.40×0.50) = 49、ω = 7.0 rad/s", near(w * w, 49) and near(w, 7.0))


def cone(t, l=ell, a=th, ww=w):
    r = (l * math.sin(a) * math.cos(ww * t), l * math.sin(a) * math.sin(ww * t), -l * math.cos(a))
    v = (-l * ww * math.sin(a) * math.sin(ww * t), l * ww * math.sin(a) * math.cos(ww * t), 0.0)
    return r, v


T = 2 * math.pi / w
good = True
for t in (0.0, T / 4, T / 2, 0.137):
    r, v = cone(t)
    L = cross(r, v)
    F = (ell**2 * w * math.sin(th) * math.cos(th) * math.cos(w * t), ell**2 * w * math.sin(th) * math.cos(th) * math.sin(w * t), ell**2 * w * math.sin(th) ** 2)
    good &= all(near(p, q, 1e-9, 1e-12) for p, q in zip(L, F))
    good &= abs(sum(p * q for p, q in zip(L, r))) < 1e-12 and near(math.hypot(*L), ell**2 * w * math.sin(th))
    h = 1e-6
    dL = [(p - q) / (2 * h) for p, q in zip(cross(*cone(t + h)), cross(*cone(t - h)))]
    good &= all(abs(p - q) < 1e-6 for p, q in zip(dL, cross(r, (0, 0, -G))))
check("標準4(1)(2) L の成分、L·r = 0、|L| = mℓ²ω sinθ（3つの時刻と途中）。(3) dL/dt = r × mg（差分）", good)
# 糸の拘束つきで 3次元の運動を追い、角 60° のまま 7.0 rad/s で回り続けることを確かめる
def pend(s):
    r, v = s[:3], s[3:]
    lam = (sum(q * q for q in v) - G * r[2]) / ell**2
    return list(v) + [-lam * r[0], -lam * r[1], -lam * r[2] - G]


r0, v0 = cone(0.0)
s = list(r0) + list(v0)
n = 20000
for i in range(n):
    s = rk4(pend, s, T / 4 / n)
    if i == 0:
        zmin = zmax = s[2]
    zmin, zmax = min(zmin, s[2]), max(zmax, s[2])
check("標準4(3) 運動を追うと、高さは変わらず、1/4 周で y 軸の向きにくる", zmax - zmin < 1e-9 and near(s[1], ell * math.sin(th), 1e-6) and abs(s[0]) < 1e-6)
r, v = cone(0.2)
rc = (r[0], r[1], 0.0)
check("標準4(4) C のまわりは (0, 0, mℓ²ω sin²θ) で、O のまわりの z 成分と同じ", near(cross(rc, v)[2], (ell * math.sin(th)) ** 2 * w) and abs(cross(rc, v)[0]) < 1e-12 and near(cross(r, v)[2], cross(rc, v)[2]))
check("標準4 確かめ S = 2mg、ℓω² = 19.6 = 2g（運動方程式）", near(1 / math.cos(th), 2) and near(ell * w * w, 19.6) and near(19.6, 2 * G))
gl, a_ = sp.symbols("g_l a", positive=True)
check("標準4 確かめ θ → 0 で √(g/ℓ)、θ → 90° で限りなく大きい", sp.limit(gl / sp.cos(a_), a_, 0) == gl and sp.limit(1 / sp.cos(a_), a_, sp.pi / 2, "-") == sp.oo)
r_up = (r[0], r[1], -r[2])
L_up = cross(r_up, v)
check("標準4 誤り2 位置の z を +ℓcosθ にすると、水平の成分の符号が逆になる（ω² < 0）", near(L_up[0], -cross(r, v)[0]) and near(L_up[1], -cross(r, v)[1]))
check("標準4 誤り3 sinθ を落とすと約 7.5 rad/s", shown(math.sqrt(G / (ell * math.sin(th) * math.cos(th))), "7.5"))

# ── 標準5　ばねの力で楕円 ─────────────────────────────
mk, kk = 0.50, 2.0
f5 = lambda s: [s[2], s[3], -kk / mk * s[0], -kk / mk * s[1]]  # noqa: E731


def orbit(vy, steps=16000):
    s = [0.50, 0.0, 0.0, vy]
    out = [s]
    for _ in range(steps):
        s = rk4(f5, s, math.pi / steps)
        out.append(s)
    return out


o = orbit(0.60)
check("標準5(1) ω = 2.0 rad/s、π s で元に戻る、x = 0.50cos2t、y = 0.30sin2t", near(math.sqrt(kk / mk), 2) and near(o[-1][0], 0.5, 1e-9) and abs(o[-1][1]) < 1e-9 and all(abs(o[i][0] - 0.5 * math.cos(2 * math.pi * i / 16000)) + abs(o[i][1] - 0.3 * math.sin(2 * math.pi * i / 16000)) < 1e-9 for i in range(0, 16001, 500)))
check("標準5(1) 楕円 (x/0.50)² + (y/0.30)² = 1、1周 π ≈ 3.1 s", max(abs((s[0] / 0.5) ** 2 + (s[1] / 0.3) ** 2 - 1) for s in o) < 1e-9 and shown(math.pi, "3.1"))
tri = [abs(p[0] * q[1] - p[1] * q[0]) / 2 for p, q in zip(o, o[1:])]
check("標準5(2) L = 0.15、面積速度 0.15 m²/s、掃いた面積の和 0.15π", near(0.5 * 0.5 * 0.6, 0.15) and near(0.15 / (2 * 0.5), 0.15) and near(sum(tri), 0.15 * math.pi, 1e-6))
check("標準5 図2 はじめの 1/16 周と、1/4 周からの 1/16 周に掃く面積が等しい", near(sum(tri[:1000]), sum(tri[4000:5000]), 1e-6))
rs = [math.hypot(s[0], s[1]) for s in o]
i0 = min(range(len(o)), key=lambda i: rs[i])
check("標準5(3) いちばん近い点 (0, ±0.30)、速さ 1.0 m/s", near(rs[i0], 0.30, 1e-9) and abs(o[i0][0]) < 1e-9 and near(math.hypot(o[i0][2], o[i0][3]), 1.0, 1e-9))
check("標準5(3) r² = 0.09 + 0.16 cos²2t", all(near(rs[i] ** 2, 0.09 + 0.16 * math.cos(2 * math.pi * i / 16000) ** 2, 1e-8) for i in range(0, 16001, 777)))
oc, of = orbit(1.0), orbit(1.5)
check("標準5(4) 1.0 m/s なら半径 0.50 m の円、1.5 m/s では出発点と反対側がいちばん近く、1周はやはり π s", max(abs(math.hypot(s[0], s[1]) - 0.5) for s in oc) < 1e-9 and near(min(math.hypot(s[0], s[1]) for s in of), 0.5, 1e-9) and near(of[-1][0], 0.5, 1e-9) and near(of[8000][0], -0.5, 1e-9))
check("標準5 確かめ 0.09 + 0.25 = 0.34 J（どちらの点でも）", near(0.5 * mk * 0.36, 0.09) and near(0.5 * kk * 0.25, 0.25) and near(0.5 * mk * 1.0, 0.25) and near(0.5 * kk * 0.09, 0.09))
e8 = o[2000]
r8, v8 = math.hypot(e8[0], e8[1]), math.hypot(e8[2], e8[3])
check("標準5 誤り1 1/8 周で r ≈ 0.41、v ≈ 0.82、積 0.34（0.30 と合わない）", shown(r8, "0.41") and shown(v8, "0.82") and shown(r8 * v8, "0.34"))
check("標準5 誤り2 ω = 4.0 だと 0.15 m、π/2 s、面積÷時間 0.15 のまま。円の速さ 2.0、要る力 4.0 N、ばねの力 1.0 N", near(kk / mk, 4) and near(0.6 / 4, 0.15) and near(math.pi * 0.5 * 0.15 / (math.pi / 2), 0.15) and near(0.5 * 4, 2) and near(mk * 4 / 0.5, 4) and near(kk * 0.5, 1))

# ── 標準6　穴をあけた球 ──────────────────────────────
for R_, a__ in ((5.0, 4.0), (3.0, 1.0), (7.0, 6.5)):
    H = 2 * math.sqrt(R_**2 - a__**2)
    vol = simpson(lambda z: math.pi * (R_**2 - z * z - a__**2), -H / 2, H / 2)
    # 円筒座標の積分（端で傾きが無限大になるので、s = R sinψ と置いて数える）
    p0 = math.asin(a__ / R_)
    vol2 = simpson(lambda p: 4 * math.pi * R_**3 * math.sin(p) * math.cos(p) ** 2, p0, math.pi / 2)
    check(f"標準6(1)(2) 体積 πh³/6（R = {R_:g}、a = {a__:g}：切り口の和と円筒座標の積分）", near(vol, math.pi * H**3 / 6, 1e-9) and near(vol2, math.pi * H**3 / 6, 1e-9))
zz, hh = sp.symbols("z h", positive=True)
a6 = sp.symbols("a", positive=True)
R6 = sp.sqrt(a6**2 + hh**2 / 4)
check("標準6(1) (4π/3)(R²−a²)^{3/2} = πh³/6", eq(4 * sp.pi / 3 * (hh**2 / 4) ** sp.Rational(3, 2), sp.pi * hh**3 / 6))
check("標準6(2) 切り口 π(R²−z²) − πa² = π(h²/4 − z²)", eq(sp.pi * (R6**2 - zz**2) - sp.pi * a6**2, sp.pi * (hh**2 / 4 - zz**2)))
check("標準6(3) h = 6.0 cm で 36π ≈ 1.1×10² cm³", near(math.pi * 216 / 6, 36 * math.pi) and shown(36 * math.pi / 100, "1.1"))
check("標準6(3) 半径 5.0 cm なら a = 4.0、厚さ 1.0 cm", near(math.sqrt(25 - 9), 4))
RE, he = sp.Integer(6400000), sp.Rational(6, 100)
thick = sp.N(RE - sp.sqrt(RE**2 - he**2 / 4), 40)
check("標準6(3) 地球の大きさ：本当の厚さも近似 h²/(8R) も 7.0×10⁻¹¹ m", shown(thick * 10**11, "7.0") and shown(he**2 / (8 * RE) * 10**11, "7.0") and near(thick, he**2 / (8 * RE), 1e-12))
check("標準6(4) h をそろえて R を10倍にすると、長さ 10 倍、厚さ 1/10（R ≫ h）", near(sp.N(10 * RE - sp.sqrt(100 * RE**2 - he**2 / 4), 40) * 10, thick, 1e-9))
check("標準6 確かめ a → 0 で 4πR³/3、a → R で 0", eq(sp.pi * (2 * Rs) ** 3 / 6, 4 * sp.pi * Rs**3 / 3))
cap = sp.integrate(sp.pi * (25 - zz**2), (zz, 3, 5))
check("標準6 確かめ 帽子 52π/3、500π/3 − 96π − 2×52π/3 = 36π", cap == 52 * sp.pi / 3 and sp.Rational(500, 3) - 96 - 2 * sp.Rational(52, 3) == 36)
check("標準6 誤り1 帽子を忘れると 212π/3 ≈ 222 cm³（36π の約2倍）", sp.Rational(500, 3) - 96 == sp.Rational(212, 3) and shown(212 * math.pi / 3, "222") and shown(212 / 108, "2"))
check("標準6 もう一歩 半球 = 円柱 − 円錐：切り口 πR² − πz²、体積 2πR³/3", eq(sp.integrate(sp.pi * Rs**2 - sp.pi * zz**2, (zz, 0, Rs)), 2 * sp.pi * Rs**3 / 3) and eq(sp.pi * Rs**3 - sp.pi * Rs**3 / 3, 2 * sp.pi * Rs**3 / 3))

# ── 標準7　複素数の2乗 ─────────────────────────────
U, W = sp.symbols("u v", real=True)
z2 = sp.expand((U + sp.I * W) ** 2)
X, Y = sp.re(z2), sp.im(z2)
J = sp.expand(sp.diff(X, U) * sp.diff(Y, W) - sp.diff(X, W) * sp.diff(Y, U))
check("標準7(1) x = u² − v²、y = 2uv、J = 4(u² + v²)", eq(X, U**2 - W**2) and eq(Y, 2 * U * W) and eq(J, 4 * (U**2 + W**2)))
check("標準7(2) u = 1 は y² = 4(1−x)、v = 1 は y² = 4(1+x)", eq((Y**2).subs(U, 1), 4 * (1 - X.subs(U, 1))) and eq((Y**2).subs(W, 1), 4 * (1 + X.subs(W, 1))))
half = sp.Rational(1, 2)
check("標準7(2) u = 1/2 は x = 1/4 − y²（(1/4,0)→(−3/4,1)）、v = 1/2 は x = y² − 1/4（(−1/4,0)→(3/4,1)）、交点 (0, 1/2)", eq(X.subs(U, half), sp.Rational(1, 4) - Y.subs(U, half) ** 2) and eq(X.subs(W, half), Y.subs(W, half) ** 2 - sp.Rational(1, 4)) and [X.subs({U: half, W: q}) for q in (0, 1)] == [sp.Rational(1, 4), -sp.Rational(3, 4)] and [X.subs({W: half, U: q}) for q in (0, 1)] == [-sp.Rational(1, 4), sp.Rational(3, 4)] and (X.subs({U: half, W: half}), Y.subs({U: half, W: half})) == (0, half))
# 1つずつ対応：格子の点を移して平方根で戻す
check("標準7(2) 正方形の点を2乗して、偏角を半分・絶対値の平方根で戻すと元の点（1つずつ対応）", all(abs(complex(a / 20, b / 20) - (lambda q: complex(math.sqrt(abs(q)) * math.cos(math.atan2(q.imag, q.real) / 2), math.sqrt(abs(q)) * math.sin(math.atan2(q.imag, q.real) / 2)))(complex(a / 20, b / 20) ** 2)) < 1e-9 for a in range(21) for b in range(21)))
yq = sp.symbols("yq", positive=True)
A1 = sp.integrate(sp.integrate(J, (U, 0, 1)), (W, 0, 1))
A2 = sp.integrate((1 - yq**2 / 4) - (yq**2 / 4 - 1), (yq, 0, 2))
check("標準7(3) 面積 8/3（2通り）", A1 == A2 == sp.Rational(8, 3))
B1 = sp.integrate(sp.integrate((U**2 + W**2) * J, (U, 0, 1)), (W, 0, 1))
# 別の道：xy 平面の極座標で、放物線 r = 2/(1+|cosφ|) までの積分
polar = lambda p: simpson(lambda f: (2 / (1 + abs(math.cos(f)))) ** p / p, 0, math.pi / 2) * 2  # noqa: E731
check("標準7(4) 112/45、平均 14/15 ≈ 0.93（極座標で直接積分しても同じ）", B1 == sp.Rational(112, 45) and B1 / A1 == sp.Rational(14, 15) and shown(14 / 15, "0.93") and near(polar(2), 8 / 3, 1e-9) and near(polar(3), 112 / 45, 1e-9))
check("標準7(4) 途中 4(1/5 + 2/9 + 1/5) = 4×28/45", 2 * Fr(1, 5) + Fr(2, 9) == Fr(28, 45))
w0, dw = complex(0.7, 0.4), complex(1e-6, 2e-6)
check("標準7(5) (w+Δw)² − w² ≈ 2wΔw、|2w|² = J", abs((w0 + dw) ** 2 - w0**2 - 2 * w0 * dw) < 1e-11 and near(abs(2 * w0) ** 2, 4 * (0.49 + 0.16)))
d = sp.Rational(1, 100)
Asm = sp.integrate(sp.integrate(J, (U, 1, 1 + d)), (W, 0, d))
check("標準7 確かめ δ = 0.01 の小さな正方形は 4.04×10⁻⁴（4δ² = 4×10⁻⁴）", shown(Asm * 10**4, "4.04") and 4 * d**2 * 10**4 == 4)
tu, tv = (1, 1), (-1, 1)
check("標準7 確かめ (0, 1/2) での2つの向き (1,1)・(−1,1) は直交", [sp.diff(q, U).subs({U: half, W: half}) for q in (X, Y)] == [1, 1] and [sp.diff(q, W).subs({U: half, W: half}) for q in (X, Y)] == [-1, 1] and tu[0] * tv[0] + tu[1] * tv[1] == 0)
xq = sp.symbols("xq")
check("標準7 確かめ 放物線の上の距離は 2 − x（≥ 1）、半円板 π/2 ≈ 1.57 < 8/3 ≈ 2.67", eq((2 - xq) ** 2, xq**2 + 4 * (1 - xq)) and shown(math.pi / 2, "1.57") and shown(8 / 3, "2.67"))
check("標準7 誤り1 J = 4(u²−v²) だと積分は 0", sp.integrate(sp.integrate(4 * (U**2 - W**2), (U, 0, 1)), (W, 0, 1)) == 0)
check("標準7 誤り2 倍率をかけないと 2/3 で、半径1の半円板の平均 2/3 と同じ", sp.integrate(sp.integrate(U**2 + W**2, (U, 0, 1)), (W, 0, 1)) == sp.Rational(2, 3) and near(simpson(lambda q: q * q, 0, 1) / simpson(lambda q: q, 0, 1), 2 / 3))

# ── 標準8　板を積む ───────────────────────────────


def stack(n):
    """上から1枚ずつ、下の板（机）のふちを、上の板全体の重心の真下に置いていく。板の右のふちの位置（机のふちが0）を返す。"""
    right = [Fr(0)]  # いちばん上の板の右のふちを 0 として、左を負に測る
    for k in range(1, n + 1):
        com = sum(q - Fr(1, 2) for q in right) / k  # 上から k 枚の重心
        right.append(com)  # 次の板（机）の右のふち
    edge = right[-1]
    return [q - edge for q in right[:-1]]


p4 = stack(4)
check("標準8(2) d_k = ℓ/(2k)（重心を順に置く計算で k = 1〜12）", all(a - b == Fr(1, 2 * k) for k, (a, b) in enumerate(zip(stack(12), stack(12)[1:] + [Fr(0)]), 1)))
check("標準8(2) 4枚で 25/24、左のふちは机から 1/24 外。図2 の右のふち 25/24・13/24・7/24・1/8", p4 == [Fr(25, 24), Fr(13, 24), Fr(7, 24), Fr(1, 8)] and p4[0] - 1 == Fr(1, 24))
check("標準8 確かめ 板の中心 13/24・1/24・−5/24・−9/24、和は 0", [q - Fr(1, 2) for q in p4] == [Fr(13, 24), Fr(1, 24), Fr(-5, 24), Fr(-9, 24)] and sum(q - Fr(1, 2) for q in p4) == 0)
Hn = lambda n: math.fsum(1 / i for i in range(1, n + 1))  # noqa: E731
check("標準8(3) ln(n+1) < H_n < 1 + ln n（n = 2〜2000）", all(math.log(n + 1) < Hn(n) < 1 + math.log(n) for n in list(range(2, 200)) + [500, 2000]))
check("標準8(3) e³ ≈ 20.1、e⁴ ≈ 54.6。20枚では 1 + ln n < 4、21枚で > 4、54枚で ln(n+1) ≥ 4、53枚では < 4", shown(math.exp(3), "20.1") and shown(math.exp(4), "54.6") and 1 + math.log(20) < 4 < 1 + math.log(21) and math.log(55) >= 4 > math.log(54))
check("標準8 確かめ H_30 ≈ 3.995、H_31 ≈ 4.027 で本当は31枚", shown(Hn(30), "3.995") and shown(Hn(31), "4.027") and Hn(30) < 4 < Hn(31))
check("標準8(4) e¹⁹ ≈ 1.78×10⁸、e²⁰ ≈ 4.85×10⁸、切り捨て 1.7億・切り上げ 4.9億", shown(math.exp(19) / 1e8, "1.78") and shown(math.exp(20) / 1e8, "4.85") and 1.7e8 < math.exp(19) and math.exp(20) < 4.9e8)
gam = 0.5772156649015329
asym = lambda n: math.log(n) + gam + 1 / (2 * n)  # noqa: E731  H_n の近い値（n = 10⁵ で確かめる）
check("標準8 もう一歩 H_n − ln n → 0.577、10ℓ には約 2.7億枚（1.7億と4.9億のあいだ）", near(asym(100000), Hn(100000), 1e-9) and shown(Hn(100000) - math.log(100000), "0.577") and shown(math.exp(20 - gam) / 1e8, "2.7") and shown(math.exp(20 - 0.577) / 1e8, "2.7") and asym(1.7e8) < 20 < asym(4.9e8))
check("標準8(4) 1億枚で 1000 km、1.7億枚で 1700 km をこえ、4.9億枚の 4900 km あれば足りる", near(1e8 * 0.01, 1e6) and near(1.7e8 * 0.01, 1.7e6) and math.exp(19) * 0.01 > 1.7e6 and near(4.9e8 * 0.01, 4.9e6) and math.exp(20) * 0.01 < 4.9e6)
check("標準8 誤り1 2枚とも ℓ/2 ずつ出すと、重心は ℓ/4 外", (Fr(1, 2) + Fr(0)) / 2 == Fr(1, 4))
check("標準8 誤り2 H_21 ≈ 3.65 < 4、出る長さ約 1.82ℓ", shown(Hn(21), "3.65") and shown(Hn(21) / 2, "1.82"))

# ── 標準9　回る円板 ───────────────────────────────
I1, I2, w1, w2 = sp.symbols("I_1 I_2 omega_1 omega_2", real=True)
wf = (I1 * w1 + I2 * w2) / (I1 + I2)
Q = I1 * w1**2 / 2 + I2 * w2**2 / 2 - (I1 + I2) * wf**2 / 2
check("標準9(1) Q = I1I2(ω1−ω2)²/(2(I1+I2))", sp.simplify(Q - I1 * I2 * (w1 - w2) ** 2 / (2 * (I1 + I2))) == 0)
check("標準9(1) 分子の展開", eq((I1 + I2) * (I1 * w1**2 + I2 * w2**2) - (I1 * w1 + I2 * w2) ** 2, I1 * I2 * (w1 - w2) ** 2))
# 慣性モーメントは輪に分けた和で確かめる
ring = lambda MM, RR: simpson(lambda q: MM / (math.pi * RR**2) * q * q * 2 * math.pi * q, 0, RR)  # noqa: E731
Ia, Ib = ring(4.0, 0.5), ring(2.0, 0.5)
check("標準9(2) I = 0.50・0.25 kg·m²（輪に分けた和）", near(Ia, 0.50, 1e-9) and near(Ib, 0.25, 1e-9))


def slip(torque, h=1e-5):
    """摩擦のトルクで2枚の角速度を少しずつ変え、そろうまで追う。"""
    a, b, t, ang = 30.0, 0.0, 0.0, 0.0
    while a > b:
        a2, b2 = a - torque / Ia * h, b + torque / Ib * h
        ang += (a - b + a2 - b2) / 2 * h
        a, b, t = a2, b2, t + h
    return a, t, ang


wa, ta, ang = slip(2.5)
check("標準9(2) あとの角速度 20 rad/s、225 J → 150 J、失われる 75 J", near(wa, 20, 1e-4) and near(0.5 * Ia * 900, 225) and near(0.5 * (Ia + Ib) * 400, 150) and near(0.5 * Ia * Ib / (Ia + Ib) * 900, 75))
check("標準9(4) 2.0 s、角運動量 5.0（B は増え、A は減る）", near(ta, 2.0, 1e-4) and near(Ib * 20, 5.0) and near(Ia * 10, 5.0))
check("標準9 確かめ 角速度の差の平均 15 rad/s、ずれる角 15×2.0 = 30 rad、30×2.5 = 75 J", near((30 + 0) / 2, 15) and near(15 * 2.0, 30) and near(ang, 30, 1e-4) and near(30 * 2.5, 75))
wb, tb, ang2 = slip(0.5)
check("標準9(4) トルクを 0.5 N·m にすると 10 s かかるが、20 rad/s と 75 J は同じ", near(wb, 20, 1e-3) and near(tb, 10, 1e-3) and near(0.5 * ang2, 75, 1e-3))
check("標準9(5) ω2 = −60 rad/s で角運動量の和が 0", near(0.50 * 30 + 0.25 * (-60), 0))
check("標準9 確かめ I2 → 0 で ω → ω1、ω1 = ω2 で Q = 0", sp.limit(wf, I2, 0) == w1 and sp.simplify(Q.subs(w2, w1)) == 0)
check("標準9 誤り1 √600 ≈ 24.5 rad/s、角運動量 15 → 約 18", near(225 * 2 / 0.75, 600) and shown(math.sqrt(600), "24.5") and shown(0.75 * math.sqrt(600), "18"))
check("標準9 誤り2 質量の比でも 20。B の半径 0.25 m なら I2 = 0.0625、正しくは約 26.7 rad/s", near(4 * 30 / 6, 20) and near(0.5 * 2 * 0.0625, 0.0625) and shown(15 / 0.5625, "26.7"))
check("標準9 誤り3 −30 rad/s だと 15 − 7.5 = 7.5、10 rad/s、37.5 J 残る", near(15 - 0.25 * 30, 7.5) and near(7.5 / 0.75, 10) and near(0.5 * 0.75 * 100, 37.5))

# ── 標準10　曲がる角の上限 ────────────────────────────


def collide(ma, mb, beta):
    """なめらかな球の弾性衝突：中心を結ぶ線の向き β に沿った成分だけが、力積で変わる。v = 1。"""
    nx, ny = math.cos(beta), math.sin(beta)
    vn = nx
    Jn = 2 * ma * mb / (ma + mb) * vn
    return (1 - Jn / ma * nx, -Jn / ma * ny), (Jn / mb * nx, Jn / mb * ny)


best = 0.0
good = True
for i in range(0, 90001):
    b = math.radians(i / 1000)
    p, q = collide(2, 1, b)
    good &= near(math.hypot(p[0] - 2 / 3, p[1]), 1 / 3, 1e-9) and near(math.hypot(q[0] - 2 / 3, q[1]), 2 / 3, 1e-9)
    t = abs(math.atan2(p[1], p[0]))
    if t > best:
        best, bp, bq = t, p, q
check("標準10(1)(2) 当たり方を変えても、重心から見た速さは v/3 と 2v/3（円の上）", good)
check("標準10(2) 曲がる角の最大 30°（当たり方を 0.001° 刻みで調べる）", near(math.degrees(best), 30, 1e-6))
check("標準10(3) そのとき v/√3 ≈ 0.58v、2v/√3 ≈ 1.15v、球2は反対側へ 30°", near(math.hypot(*bp), 1 / math.sqrt(3), 1e-4) and near(math.hypot(*bq), 2 / math.sqrt(3), 1e-4) and shown(1 / math.sqrt(3), "0.58") and shown(2 / math.sqrt(3), "1.15") and near(abs(math.degrees(math.atan2(bq[1], bq[0]))), 30, 1e-4) and bp[1] * bq[1] < 0)
s3 = sp.sqrt(3)
w1v = (sp.Rational(1, 2), 1 / (2 * s3))
w2v = (2 * (1 - w1v[0]), -2 * w1v[1])
check("標準10(3) w1 = (1/2, 1/(2√3))、w2 = (1, −1/√3)、運動エネルギー 1/3 + 2/3 = 1（mv²）", eq(w1v[0] ** 2 + w1v[1] ** 2, sp.Rational(1, 3)) and w2v[0] == 1 and eq(w2v[1], -1 / s3) and eq(w2v[0] ** 2 + w2v[1] ** 2, sp.Rational(4, 3)) and Fr(1, 3) + Fr(1, 2) * Fr(4, 3) == 1)
good = all(abs(p[0] * q[0] + p[1] * q[1]) < 1e-12 for i in range(1, 90) for p, q in [collide(1, 1, math.radians(i))])
check("標準10(4) 同じ質量なら、どの当たり方でも直角", good)
angs = [math.degrees(math.atan2(-p[1], p[0])) for i in range(0, 9000) for p, q in [collide(1, 2, math.radians(i / 100))]]
check("標準10(4) m が 2m に当たると、0°〜180° のどの向きにも進む。V = v/3、半径 2v/3", max(abs(p) for p in angs) > 179.9 and min(abs(p) for p in angs) < 0.1 and max(abs(abs(a) - abs(b)) for a, b in zip(angs, angs[1:])) < 0.1)
for ma, mb in ((3, 1), (5, 4), (10, 1)):
    best = max(abs(math.atan2(p[1], p[0])) for i in range(0, 9001) for p, q in [collide(ma, mb, math.radians(i / 100))])
    check(f"標準10 確かめ sinθ_max = m2/m1（{ma}:{mb}）", near(math.sin(best), mb / ma, 1e-5))
check("標準10 誤り1 tanθ = 1/2 は約 26.6°（30° より小さい）", shown(math.degrees(math.atan(0.5)), "26.6"))
check("標準10 もう一歩 1/7300 rad ≈ 0.008°", shown(math.degrees(1 / 7300), "0.008"))

print("すべて OK" if ok_all else "NG あり")
raise SystemExit(0 if ok_all else 1)
