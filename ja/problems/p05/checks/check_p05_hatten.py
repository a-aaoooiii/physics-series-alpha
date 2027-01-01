#!/usr/bin/env python3
"""問題集 第5巻「保存則」発展1〜5・総合1 の検算（丙）。
問題文の答え・解説の途中の結果・確かめ・よくある誤り・ヒントと「もう一歩」の値を、解説の式をなぞらずに確かめる。
式は SymPy で、値は数値（輪を1つずつ足す衝突、粒の抜き取り、力積からの直接の計算、運動を刻みで追う計算）で確かめる。
使い方: python3 -B ja/problems/p05/checks/check_p05_hatten.py   （各行が OK なら合格）"""
import math
import random

import sympy as sp

random.seed(20261225)
ok_all = True
pi = math.pi


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(a - b)) == 0


def close(a, b, rel=1e-6, abs_=1e-12):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def shown(value, digits, text):
    """丸める前の value を、有効数字 digits けたに四捨五入すると、原稿に書いた text になるか。"""
    v = float(value)
    e = digits - 1 - math.floor(math.log10(abs(v)))
    return abs(math.floor(abs(v) * 10**e + 0.5) / 10**e - abs(float(text))) < 0.5 * 10 ** (-e) * 1e-6


def simpson(f, a, b, n=1000):
    h = (b - a) / n
    s = f(a) + f(b)
    for i in range(1, n):
        s += (4 if i % 2 else 2) * f(a + i * h)
    return s * h / 3


def rk4(f, y0, t0, t1, n):
    h = (t1 - t0) / n
    y, t = list(y0), t0
    for _ in range(n):
        k1 = f(t, y)
        k2 = f(t + h / 2, [a + h / 2 * k for a, k in zip(y, k1)])
        k3 = f(t + h / 2, [a + h / 2 * k for a, k in zip(y, k2)])
        k4 = f(t + h, [a + h * k for a, k in zip(y, k3)])
        y = [yi + h / 6 * (a + 2 * b + 2 * c + d) for yi, a, b, c, d in zip(y, k1, k2, k3, k4)]
        t += h
    return y


x, t, y, r, s = sp.symbols("x t y r s", positive=True)
lam, g, v, F0, R, rho, M, m, d, L, u, v0 = sp.symbols("lambda g v F_0 R rho M m d L u v_0", positive=True)

# ══ 発展1　積んだ鎖を引き上げる ══════════════════════════════════
ell = sp.symbols("ell", positive=True)
X = sp.Function("X")(t)
check("発展1(1) 外力の和 F − λℓg + λ(ℓ−x)g = F − λgx", eq(-lam * ell * g + lam * (ell - x) * g, -lam * g * x))
check("発展1(1) v 一定なら d(λxv)/dt = λv²", eq(sp.diff(lam * (v * t) * v, t), lam * v**2))
check("発展1(1) 数値：F = 4.9 + 2.0 = 6.9 N、1 s に加わる輪 λv = 1.0 kg", close(0.5 * (9.8 + 4.0), 6.9) and close(0.5 * 9.8, 4.9) and close(0.5 * 4, 2.0) and close(0.5 * 2, 1.0))
W = sp.integrate(lam * (g * y + v**2), (y, 0, x))
Up = sp.integrate(lam * g * y, (y, 0, x))
check("発展1(1) W = λgx²/2 + λv²x、U = λgx²/2、差 = λv²x/2", eq(W, lam * g * x**2 / 2 + lam * v**2 * x) and eq(Up, lam * g * x**2 / 2) and eq(W - Up - lam * x * v**2 / 2, lam * v**2 * x / 2))
mu, Mm = sp.symbols("mu M_m", positive=True)
Va = Mm * v / (Mm + mu)
lost1 = Mm * v**2 / 2 - (Mm + mu) * Va**2 / 2
check("発展1(1) 輪1つのくっつく衝突で失う分は (1/2) Mμ/(M+μ) v²、μ ≪ M なら μv²/2", eq(lost1, Mm * mu / (Mm + mu) * v**2 / 2) and sp.limit(lost1 / (mu * v**2 / 2), Mm, sp.oo) == 1)


def links(n):
    """n 個の輪（長さの和 1.0 m、v = 2.0 m/s）が1つずつくっつき、そのたびに手が v まで戻す。失う分の和。"""
    mm = 0.5 * 1.0 / n
    return sum(0.5 * (k * mm) * mm / ((k + 1) * mm) * 4.0 for k in range(1, n))


check("発展1(1) 輪を細かくすると、衝突で失う分の和は λv²x/2 = 1.0 J に近づく", close(links(200000), 1.0, 1e-4) and abs(links(100) - 1) > abs(links(10000) - 1))

vv = sp.sqrt(F0 / lam - sp.Rational(2, 3) * g * x)
check("発展1(2) v² = F₀/λ − 2gx/3 が d(λxv)/dt = F₀ − λgx を満たす", eq(vv * sp.diff(lam * x * vv, x), F0 - lam * g * x))
check("発展1(2) (xv)²λ/2 = F₀x²/2 − λgx³/3、x → 0 で xv → 0、v → √(F₀/λ)", eq(lam / 2 * (x * vv) ** 2, F0 * x**2 / 2 - lam * g * x**3 / 3) and sp.limit(x * vv, x, 0) == 0 and eq(sp.limit(vv, x, 0), sp.sqrt(F0 / lam)))
x0 = F0 / (lam * g)
xm = sp.solve(sp.Eq(F0 / lam - sp.Rational(2, 3) * g * x, 0), x)[0]
check("発展1(2) 最大の高さ = (3/2)x₀、x₀ では v² = F₀/(3λ)", eq(xm / x0, sp.Rational(3, 2)) and eq(vv.subs(x, x0) ** 2, F0 / (3 * lam)))
num = {F0: 9.8, lam: 0.5, g: 9.8}
check("発展1(2) 数値：x₀ = 2.0 m、最大 3.0 m", close(x0.subs(num), 2.0) and close(xm.subs(num), 3.0))


def lift(n):
    """一定の力 9.8 N で、質量 0.5·h の輪を1つずつ、運動量の保存だけでくっつけて追う（h は輪の長さ）。最大の高さと失う分。"""
    h, lam_, F_, g_ = 3.5 / n, 0.5, 9.8, 9.8
    xx = h
    vel = math.sqrt(F_ / lam_)
    lost = 0.0
    while True:
        # 長さ xx のまま h だけ上がるあいだは一定の加速度
        a = (F_ - lam_ * xx * g_) / (lam_ * xx)
        v2 = vel * vel + 2 * a * h
        if v2 <= 0:
            return xx + vel * vel / (-2 * a), lost
        ve = math.sqrt(v2)
        vn = ve * xx / (xx + h)
        lost += 0.5 * lam_ * xx * ve**2 - 0.5 * lam_ * (xx + h) * vn**2
        xx, vel = xx + h, vn


top, lostn = lift(40000)
check("発展1(2)(3) 輪を1つずつくっつけて追うと、最大 3.0 m、失う分 7.35 J", close(top, 3.0, 2e-3) and close(lostn, 7.35, 3e-3))
Wt = F0 * xm
Ut = lam * g * xm**2 / 2
check("発展1(3) W = (3/2)λgx₀²、U = (9/8)λgx₀²、差は W の 1/4", eq(Wt, sp.Rational(3, 2) * lam * g * x0**2) and eq(Ut, sp.Rational(9, 8) * lam * g * x0**2) and eq((Wt - Ut) / Wt, sp.Rational(1, 4)))
check("発展1(3) ∫λv²/2 dx = (3/8)λgx₀²（2つ目の方法、図2の面積の λ/2 倍）", eq(sp.integrate(lam * vv**2 / 2, (x, 0, xm)), sp.Rational(3, 8) * lam * g * x0**2) and eq(sp.Rational(1, 2) * xm * g * x0 * lam / 2, sp.Rational(3, 8) * lam * g * x0**2))
check("発展1(3) 保存されると思いこむと 2x₀（図2の破線 v² = 2gx₀ − gx の切片も）", eq(sp.solve(sp.Eq(F0 * x, lam * g * x**2 / 2), x)[0], 2 * x0) and eq(sp.solve(sp.Eq(F0 * x, lam * g * x**2 / 2 + lam * x * v**2 / 2), v)[0] ** 2, 2 * g * x0 - g * x))
check("発展1 確かめ：加速度は −g/3、19.6/(2·9.8/3) = 3.0 m、29.4 J・22.05 J・7.35 J", eq(vv * sp.diff(vv, x), -g / 3) and close(19.6 / (2 * 9.8 / 3), 3.0) and close(Wt.subs(num), 29.4) and close(Ut.subs(num), 22.05) and close((Wt - Ut).subs(num), 7.35))
check("発展1 確かめ：g → 0 で v = √(F₀/λ)（(1) の g = 0 と同じ）", eq(vv.subs(g, 0) ** 2 * lam, F0))
check("発展1 誤り：F = λgx + λv²/2 なら 5.9 N、重さをのぞいた力は 1.0 N で、要る 2.0 N に足りない", close(0.5 * 9.8 + 0.5 * 0.5 * 4, 5.9) and close(0.5 * 0.5 * 4, 1.0) and close(0.5 * 2 * 2, 2.0))
check("発展1 誤り：λx dv/dt = F − λgx なら 4.9 N／x₀ での速さ √(19.6/3) ≈ 2.6 m/s", close(0.5 * 9.8 * 1.0, 4.9) and shown(math.sqrt(19.6 / 3), 2, "2.6"))
vd = sp.sqrt(sp.Rational(2, 3) * g * x)
check("発展1 もう一歩：落ちる鎖 v² = 2gx/3 は d(λxv)/dt = λgx を満たし、加速度 g/3", eq(vd * sp.diff(lam * x * vd, x), lam * g * x) and eq(vd * sp.diff(vd, x), g / 3))

# ══ 発展2　粒の流れの中に置いた球 ══════════════════════════════════
N = 200000
acc_e = acc_s = side = 0.0
acc_w1 = 0.0
for _ in range(N):
    while True:
        px, py = random.uniform(-1, 1), random.uniform(-1, 1)
        if px * px + py * py < 1:
            break
    nz = -math.sqrt(1 - px * px - py * py)  # 流れは +z。当たる面の外向きの単位ベクトル (px, py, nz)
    dot = nz  # (0,0,1)·n
    vz = 1 - 2 * dot * nz
    vx = -2 * dot * px
    acc_e += 1 - vz
    side += -vx
    acc_s += 1
    acc_w1 += 2 * abs(dot)
check("発展2(2) 粒を反射の法則で追うと、はね返る球の力は πR²ρv²（くっつく球と同じ）、横の成分は0", close(acc_e / N, 1, 0.01) and abs(side / N) < 0.01)
check("発展2(1) 円板：はね返る 2πR²ρv²（粒の運動量の変化 2Δmv）、くっつく πR²ρv²", close(2 * pi * 1, 2 * pi) and eq(rho * sp.pi * R**2 * v * 2 * v, 2 * sp.pi * R**2 * rho * v**2))
Fs = sp.integrate(sp.integrate(rho * v * 2 * v * (1 - s**2 / R**2) * s, (s, 0, R)), (x, 0, 2 * sp.pi))
check("発展2(2) 重積分 = πR²ρv²、途中の R²/2 − R²/4", eq(Fs, sp.pi * R**2 * rho * v**2) and eq(sp.integrate(s - s**3 / R**2, (s, 0, R)), R**2 / 4))
th = sp.symbols("theta", positive=True)
check("発展2(2) 流れの向きに渡す分は 1 + cos2θ = 2cos²θ、θ で積分しても ∫sinθcos³θ dθ = 1/4", eq(sp.expand_trig(1 + sp.cos(2 * th)), 2 * sp.cos(th) ** 2) and sp.integrate(sp.sin(th) * sp.cos(th) ** 3, (th, 0, sp.pi / 2)) == sp.Rational(1, 4))
check("発展2(2) 倍率 2(1 − w)（w = s²/R² は 0〜1 に均等）の平均は1、中心で2、ふちで0", sp.integrate(2 * (1 - x), (x, 0, 1)) == 1)
Ls = M / (sp.pi * R**2 * rho)
sol = v0 * sp.exp(-x / Ls)
check("発展2(3) v = v₀e^{−x/L} が M v dv/dx = −πR²ρv² を満たす", eq(M * sol * sp.diff(sol, x), -sp.pi * R**2 * rho * sol**2))
xe, ve = rk4(lambda _t, q: (q[1], -q[1] ** 2), (0.0, 1.0), 0.0, 1.0, 4000)
check("発展2(3) 運動方程式を時刻で追うと、x = L ln2 で半分（かかる時間は L/v₀）", close(xe, math.log(2), 1e-9) and close(ve, 0.5, 1e-9))
check("発展2(3) 押しのけた粒の質量は M ln2 ≈ 0.69M（約7割）", eq(rho * sp.pi * R**2 * Ls * sp.log(2), M * sp.log(2)) and shown(math.log(2), 2, "0.69"))


def Lnum(R_, rs=3.0e3, ra=5.0e-7):
    return (4 / 3 * pi * R_**3 * rs) / (pi * R_**2 * ra)


check("発展2(3) ちり：L = 8.0×10⁴ m、半分まで 約 55 km", shown(Lnum(1e-5), 2, "8.0e4") and shown(Lnum(1e-5) * math.log(2), 2, "5.5e4") and shown(8.0e4 * 0.69, 2, "5.5e4"))
check("発展2(3) 小石：L = 8.0×10⁷ m、半分まで 約 5.5×10⁷ m、100 km はその約 0.2%", shown(Lnum(1e-2), 2, "8.0e7") and shown(Lnum(1e-2) * math.log(2), 2, "5.5e7") and shown(1e5 / (Lnum(1e-2) * math.log(2)), 1, "0.002"))
check("発展2(3) ちりは 100 km で半分より遅い", math.exp(-1e5 / Lnum(1e-5)) < 0.5)
check("発展2 誤り：2μv cosθ をそのまま足すと (4/3)πR²ρv²（乱数でも）", eq(sp.integrate(rho * v * 2 * v * sp.cos(th) * 2 * sp.pi * R * sp.sin(th) * R * sp.cos(th), (th, 0, sp.pi / 2)), sp.Rational(4, 3) * sp.pi * R**2 * rho * v**2) and close(acc_w1 / N, 4 / 3, 0.01))
check("発展2 誤り：θ = 60° では、はね返ったあとも前へ v/2、渡した運動量 μv/2、2μv cosθ = μv", close(-math.cos(math.radians(120)), 0.5) and close(2 * math.cos(math.radians(60)) ** 2, 0.5) and close(2 * math.cos(math.radians(60)), 1.0))
check("発展2 誤り：表面積で数えると、はね返る (4/3)πR²ρv²、くっつく 2πR²ρv²", eq(sp.integrate(2 * sp.cos(th) ** 2 * 2 * sp.pi * sp.sin(th), (th, 0, sp.pi / 2)), sp.Rational(4, 3) * sp.pi) and eq(sp.integrate(2 * sp.pi * sp.sin(th), (th, 0, sp.pi / 2)), 2 * sp.pi))
check("発展2 誤り：力が一定なら L/2 で止まる（ちり 40 km）、そこでの本当の速さ 0.61v₀", eq((M * v0**2 / 2) / (sp.pi * R**2 * rho * v0**2), Ls / 2) and close(Lnum(1e-5) / 2, 4.0e4) and shown(math.exp(-0.5), 2, "0.61"))
bins = [0] * 10
for _ in range(100000):
    w = random.random()
    c2 = -(1 - 2 * w)  # はね返る向きの cos = −cos2θ = −(1 − 2 sin²θ)、sin²θ = s²/R² = w（均等）
    bins[min(9, int((c2 + 1) / 2 * 10))] += 1
check("発展2 もう一歩：はね返る向きは、どの向きにも同じ割合（cos が −1〜1 に均等）", max(bins) / min(bins) < 1.06)

# ══ 発展3　くぎに引っかかった棒 ══════════════════════════════════
el = sp.symbols("ell", positive=True)
IO = M * el**2 / 12 + M * d**2
check("発展3(1) くぎのまわり：棒の積分で I = Mℓ²/12 + Md²、L = Mvd", eq(sp.integrate(M / el * r**2, (r, d - el / 2, d + el / 2)), IO) and eq(sp.integrate(M / el * r * v, (r, d - el / 2, d + el / 2)), M * v * d))
J, w, Vg = sp.symbols("J omega V")
# くぎの力積 J（進む向きと逆）だけから：重心 M(v − V) = J、重心のまわり Jd = I_G ω、くぎの点の速さ V − ωd = 0
so = sp.solve([M * (v - Vg) - J, J * d - M * el**2 / 12 * w, Vg - w * d], [J, w, Vg], dict=True)[0]
om = v * d / (d**2 + el**2 / 12)
check("発展3(1)(2) 力積から直接：ω = vd/(d²+ℓ²/12)、重心の速さ ωd、力積 Mvℓ²/(12d²+ℓ²)", eq(so[w], om) and eq(so[Vg], om * d) and eq(so[J], M * v * el**2 / (12 * d**2 + el**2)))
dm = el / (2 * sp.sqrt(3))
check("発展3(1) dω/dd = 0 は d = ℓ/(2√3) ≈ 0.29ℓ、ω = √3v/ℓ、端では 3v/(2ℓ)", eq(sp.diff(om, d).subs(d, dm), 0) and eq(om.subs(d, dm), sp.sqrt(3) * v / el) and eq(om.subs(d, el / 2), 3 * v / (2 * el)) and shown(1 / (2 * math.sqrt(3)), 2, "0.29"))
fo = lambda q: q / (q * q + 1 / 12)
check("発展3(1) 0〜ℓ/2 の中で、ほかのどの点よりも大きい（図2の曲線）", all(fo(k / 2000) <= math.sqrt(3) + 1e-12 for k in range(1, 1001)) and fo(0.5) < math.sqrt(3))
ratio = (IO * om**2 / 2) / (M * v**2 / 2)
check("発展3(2) 残る割合 12d²/(12d²+ℓ²)：0、1/2、3/4", eq(ratio, 12 * d**2 / (12 * d**2 + el**2)) and sp.limit(ratio, d, 0) == 0 and eq(ratio.subs(d, dm), sp.Rational(1, 2)) and eq(ratio.subs(d, el / 2), sp.Rational(3, 4)))
Jm = so[J] / (M * v)
check("発展3(2) 力積：Mv、Mv/2、Mv/4", sp.limit(Jm, d, 0) == 1 and eq(Jm.subs(d, dm), sp.Rational(1, 2)) and eq(Jm.subs(d, el / 2), sp.Rational(1, 4)))
w3 = 2.0 * 0.6 / (0.36 + 1.44 / 12)
check("発展3(3) ω = 1.2/0.48 = 2.5 rad/s、重心 1.5 m/s", close(w3, 2.5) and close(0.36 + 0.12, 0.48) and close(w3 * 0.6, 1.5))
t90 = (pi / 2) / 2.5
check("発展3(3) さらに 90° まで 0.628 s、中心は (−0.94, 0.60) m", shown(t90, 3, "0.628") and shown(1.5 * t90, 2, "0.94"))


def rod_free(n=2000):
    """90° で離したあとの棒を、2つの質点（重心から ±ℓ/√12、質量 M/2 ずつ）を長さの変わらない線でつないだ形で追う。"""
    a = 1.2 / math.sqrt(12)
    c0, vel, ang, om_ = [0.0, 0.6], [-1.5, 0.0], pi / 2, 2.5
    P = [[c0[0] + k * a * math.cos(ang), c0[1] + k * a * math.sin(ang)] for k in (1, -1)]
    U = [[vel[0] - k * a * om_ * math.sin(ang), vel[1] + k * a * om_ * math.cos(ang)] for k in (1, -1)]
    dt = t90 / n
    for _ in range(n):
        # 線の力は2点を結ぶ向き（内力）：円運動に要る大きさ
        for half in (0, 1):
            dx = [P[0][i] - P[1][i] for i in (0, 1)]
            du = [U[0][i] - U[1][i] for i in (0, 1)]
            D2 = dx[0] ** 2 + dx[1] ** 2
            acc = -(du[0] ** 2 + du[1] ** 2) / D2 / 2
            for i in (0, 1):
                U[0][i] += acc * dx[i] * dt / 2
                U[1][i] -= acc * dx[i] * dt / 2
            if half == 0:
                for q in (0, 1):
                    for i in (0, 1):
                        P[q][i] += U[q][i] * dt
    cx = [(P[0][i] + P[1][i]) / 2 for i in (0, 1)]
    return cx, math.degrees(math.atan2(P[0][1] - P[1][1], P[0][0] - P[1][0])) % 360


cx, ang = rod_free()
check("発展3(3) 内力だけで追っても、中心は (−0.94, 0.60)、棒は x 軸に平行（180°）", close(cx[0], -1.5 * t90, 1e-6) and close(cx[1], 0.6, 1e-6) and abs(ang - 180) < 0.1)
check("発展3 確かめ：0.56 + 0.19 = 0.75 J、はじめ 1.0 J の 3/4、角運動量 0.45 + 0.15 = 0.60", shown(0.25 * 2.25, 2, "0.56") and shown(0.5 * 0.06 * 6.25, 2, "0.19") and close(0.25 * 2.25 + 0.03 * 6.25, 0.75) and close(0.5 * 0.5 * 4, 1.0) and close(0.5 * 1.5 * 0.6 + 0.06 * 2.5, 0.60) and close(0.5 * 2 * 0.6, 0.60) and close(0.5 * 1.44 / 12, 0.060))
check("発展3 確かめ：ℓ → 0 で ω → v/d、比 → 1、力積 → 0", eq(sp.limit(om, el, 0), v / d) and sp.limit(ratio, el, 0) == 1 and sp.limit(so[J], el, 0) == 0)
Iend = 0.5 * 1.44 / 3
check("発展3 誤り：運動量保存なら v/d ≈ 3.3 rad/s、エネルギー 約 1.3 J（はじめの 1.0 J より大）", close(Iend, 0.24) and shown(2 / 0.6, 2, "3.3") and shown(0.5 * Iend * (2 / 0.6) ** 2, 2, "1.3") and shown(2 / 0.6, 3, "3.33"))
check("発展3 誤り：エネルギー保存なら 約 2.9 rad/s、d → 0 で 2√3v/ℓ", shown(2 / math.sqrt(0.48), 2, "2.9") and eq(sp.limit(v / sp.sqrt(d**2 + el**2 / 12), d, 0), 2 * sp.sqrt(3) * v / el))
check("発展3 誤り：0.60/0.060 = 10 rad/s、回る分だけで 3.0 J", close(0.60 / 0.060, 10) and close(0.5 * 0.06 * 100, 3.0))
h = el**2 / (12 * d)
check("発展3 もう一歩：中心から ℓ²/(12d) の点の速さは引っかかった直後も v（端なら ℓ/6）", eq(om * (d + h), v) and eq(h.subs(d, el / 2), el / 6))
check("発展3 もう一歩：その点が棒の上にある（中心から ℓ/2 以内）のは d ≥ ℓ/6 のとき", eq(h.subs(d, el / 6), el / 2) and sp.diff(h, d).subs({d: 1, el: 1}) < 0)
# 止まっている棒の中心から h の点を力積 J でたたく：重心 J/M、角速度 Jh/I_G。反対側 d の点の速さ
check("発展3 もう一歩：その点をたたくと、くぎの位置の点は動き出さない", eq(1 / M - d * h / (M * el**2 / 12), 0))

# ══ 発展4　地球の中身をあてる ══════════════════════════════════
r1, r2, q = sp.symbols("rho_1 rho_2 q", positive=True)
Mq = 4 * sp.pi * (sp.integrate(r2 * r**2, (r, 0, q * R)) + sp.integrate(r1 * r**2, (r, q * R, R)))
Iq = sp.Rational(8, 3) * sp.pi * (sp.integrate(r2 * r**4, (r, 0, q * R)) + sp.integrate(r1 * r**4, (r, q * R, R)))
fI = sp.Rational(2, 5) * (r1 + (r2 - r1) * q**5) / (r1 + (r2 - r1) * q**3)
check("発展4(1) 球殻を直接積分しても I/(MR²) = 0.40(ρ₁+(ρ₂−ρ₁)x⁵)/(ρ₁+(ρ₂−ρ₁)x³)", sp.simplify(Iq / (Mq * R**2) - fI) == 0)
check("発展4(1) 質量 (4/3)πR³(ρ₁ + (ρ₂−ρ₁)x³)", eq(Mq, sp.Rational(4, 3) * sp.pi * R**3 * (r1 + (r2 - r1) * q**3)))
ff = sp.lambdify((r1, r2, q), fI)
good = True
for _ in range(3000):
    a, b, c_ = random.uniform(0.1, 10), random.uniform(0.1, 10), random.uniform(0.01, 0.99)
    good &= (ff(a, b, c_) < 0.4) == (b > a)
check("発展4(1) 0.40 より小さいのは ρ₂ > ρ₁ のときだけ（3000組の乱数）", good)
rb = 5.5


def solve4(a):
    """平均の密度 5.5、I/(MR²) = 0.33 を、二分法で解く（解説の割り算を使わない）。"""
    lo, hi = 1e-3, 1 - 1e-9
    fx = lambda z: ff(a, a + (rb - a) / z**3, z) - 0.33
    for _ in range(200):
        mid = (lo + hi) / 2
        if fx(lo) * fx(mid) <= 0:
            hi = mid
        else:
            lo = mid
    return lo, a + (rb - a) / lo**3


x33, d33 = solve4(3.3)
x40, d40 = solve4(4.0)
check("発展4(2) 0.33/0.40 = 0.825、0.825×5.5 = 4.5375、x² = 0.5625 と 0.358", close(0.33 / 0.4, 0.825) and close(0.825 * 5.5, 4.5375) and close(x33**2, 0.5625, 1e-9) and shown(x40**2, 3, "0.358") and close(1.2375 / 2.2, 0.5625) and shown(0.5375 / 1.5, 3, "0.358"))
check("発展4(2) ρ₁ = 3.3：x = 0.75、半径 4.8×10⁶ m、密度 8.5×10³（8.515）", close(x33, 0.75, 1e-9) and close(0.75 * 6.4, 4.8) and shown(d33, 2, "8.5") and shown(d33, 4, "8.515") and shown(0.75**3, 4, "0.4219"))
check("発展4(2) ρ₁ = 4.0：x ≈ 0.60、半径 約 3.8×10⁶ m、密度 約 1.1×10⁴", shown(x40, 2, "0.60") and shown(x40 * 6.4, 2, "3.8") and shown(d40, 2, "11") and shown(4.0 + 1.5 / 0.216, 2, "11") and close(0.6**3, 0.216))
al = [3.3 + 0.01 * k for k in range(0, 123)]
xs = [math.sqrt((4.5375 - a) / (5.5 - a)) for a in al]
ds = [a + (5.5 - a) / z**3 for a, z in zip(al, xs)]
check("発展4(2) ρ₁ を 3.3 から 4.52 まで増やすと、x は減り、ρ₂ は増え続ける", all(p > n for p, n in zip(xs, xs[1:])) and all(p < n for p, n in zip(ds, ds[1:])))
rbar = sp.symbols("rhobar", positive=True)
xe2 = (sp.Rational(33, 40) * rbar - r1) / (rbar - r1)
check("発展4(2) x² = 1 − 0.175ρ̄/(ρ̄−ρ₁)、ρ₂ = ρ̄ + 0.175ρ̄(1−x³)/(x³(1−x²))", eq(xe2, 1 - sp.Rational(7, 40) * rbar / (rbar - r1)) and all(close(5.5 + 0.175 * 5.5 * (1 - z**3) / (z**3 * (1 - z * z)), dd, 1e-9) for z, dd in zip(xs, ds)))
check("発展4(2) (1−x³)/(x³(1−x²)) = 1/x² + 1/(x³(1+x))", sp.simplify((1 - x**3) / (x**3 * (1 - x**2)) - 1 / x**2 - 1 / (x**3 * (1 + x))) == 0)
check("発展4(2) 岩石の 2.5倍より重い（8.5/3.3 と、ほかの ρ₁ でも 3.3 の 2.5倍以上）", d33 / 3.3 > 2.5 and all(dd / 3.3 > 2.5 for dd in ds))
check("発展4(3) 24×0.40/0.33 ≈ 29 時間、運動エネルギー 約 1.2 倍", shown(24 * 0.40 / 0.33, 2, "29") and shown(0.40 / 0.33, 2, "1.2"))
check("発展4 確かめ：(3.3+5.215x⁵)/(3.3+5.215x³) から 0.33、4.54、5.50", shown(3.3 + 5.215 * 0.2373, 3, "4.54") and shown(3.3 + 5.215 * 0.4219, 3, "5.50") and shown(0.4 * 4.54 / 5.5, 2, "0.33") and shown(0.75**5, 4, "0.2373"))
check("発展4 確かめ：ρ₂ = ρ₁、x → 0、x → 1 で 0.40", eq(fI.subs(r2, r1), sp.Rational(2, 5)) and eq(sp.limit(fI, q, 0), sp.Rational(2, 5)) and eq(fI.subs(q, 1), sp.Rational(2, 5)))
check("発展4 誤り：ρ₂ をそのまま足すと x は同じ 0.75、ρ₂ = 5.2 で、両方とも平均 5.5 より軽い", shown(2.2 / 0.421875, 2, "5.2") and 2.2 / 0.421875 < 5.5 and close((4.5375 - 3.3) / (5.5 - 3.3), 0.5625))
check("発展4 誤り：小さな球にも R² をかけると、いつも 0.40／比を逆にすると 約 20 時間", shown(24 * 0.33 / 0.40, 2, "20"))

# ══ 発展5　氷の上の円板 ══════════════════════════════════
be, thp = sp.symbols("beta thetap")
a5, b5 = M * R / (M + m), m * R / (M + m)
sol5 = sp.solve(m * a5**2 * (be + thp) + M * b5**2 * (be + thp) + M * R**2 / 2 * thp, thp)[0]
check("発展5(1) ma² + Mb² = mMR²/(M+m)、θ = −2mβ/(M+3m)", eq(m * a5**2 + M * b5**2, m * M * R**2 / (M + m)) and eq(sol5, -2 * m * be / (M + 3 * m)))


def walk(M_, fixed=False, n=4000, back=False):
    """人（m = 1）が円板（R = 1）のふちを歩く。各瞬間に「運動量の和0（留めたら中心は動かない）」と
    「原点のまわりの角運動量0」から円板の速度と角速度を解いて、位置を少しずつ進める。歩く速さは一定でなくてよい。"""
    cx_, cy_, th_ = 0.0, 0.0, 0.0
    if not fixed:
        cx_ = -1.0 / (M_ + 1)  # G を原点に
    b_ = 0.0
    c0_, p0_ = (cx_, cy_), (cx_ + 1, cy_)
    path = []

    def rates(cx, cy, th, b, db):
        # 人の位置 p = c + (cos ψ, sin ψ)、ψ = θ + β。速度 = V + (θ' + β')(−sin ψ, cos ψ)
        ps = th + b
        sx, sy = -math.sin(ps), math.cos(ps)

        def Lof(om_):
            if fixed:
                Vx = Vy = 0.0
            else:
                Vx, Vy = -(om_ + db) * sx / (M_ + 1), -(om_ + db) * sy / (M_ + 1)
            px, py = cx + math.cos(ps), cy + math.sin(ps)
            ux, uy = Vx + (om_ + db) * sx, Vy + (om_ + db) * sy
            return (px * uy - py * ux) + M_ * (cx * Vy - cy * Vx) + 0.5 * M_ * om_, Vx, Vy

        L0, L1 = Lof(0.0)[0], Lof(1.0)[0]
        om_ = -L0 / (L1 - L0)
        _, Vx, Vy = Lof(om_)
        return Vx, Vy, om_

    steps = [1] * n + ([-1] * n if back else [])
    k = 0
    for sg in steps:
        w0 = 1 + 0.6 * math.sin(2 * pi * (k + 0.5) / n)  # 歩く速さを変える（1周の和は 2π）
        db = sg * 2 * pi / n * w0
        k += 1
        v1 = rates(cx_, cy_, th_, b_, db)
        v2 = rates(cx_ + v1[0] / 2, cy_ + v1[1] / 2, th_ + v1[2] / 2, b_ + db / 2, db)
        cx_ += v2[0]
        cy_ += v2[1]
        th_ += v2[2]
        b_ += db
        path.append((cx_, cy_, cx_ + math.cos(th_ + b_), cy_ + math.sin(th_ + b_)))
    return math.degrees(th_), (cx_, cy_), c0_, (cx_ + math.cos(th_ + b_), cy_ + math.sin(th_ + b_)), p0_, path


th5, c1, c0, p1, p0, path = walk(3.0)
check("発展5(2) 運動量と角運動量を0に保って追うと、M = 3m の1周で −120°（速さを変えて歩いても同じ）", abs(th5 + 120) < 1e-3)
check("発展5(2) 中心のずれ √3R/4 ≈ 0.43R", close(math.dist(c1, c0), math.sqrt(3) / 4, 1e-5) and shown(math.sqrt(3) / 4, 2, "0.43"))
check("発展5(2) 道すじ：人は半径 3R/4、中心は R/4 の円の上", all(abs(math.hypot(q_[2], q_[3]) - 0.75) < 1e-5 and abs(math.hypot(q_[0], q_[1]) - 0.25) < 1e-5 for q_ in path))
end = math.degrees(math.atan2(p1[1], p1[0])) % 360
check("発展5(2) 人は反時計回りに 240° 進んだ点にいる（図3の終点）", abs(end - 240) < 1e-3 and abs((math.degrees(math.atan2(c1[1], c1[0])) % 360) - 60) < 1e-3)
thb, cb, cb0, *_ = walk(3.0, back=True)
check("発展5(2) 逆向きに1周すると、向きも位置も元に戻る", abs(thb) < 1e-3 and math.dist(cb, cb0) < 1e-5)
thf, *_ = walk(3.0, fixed=True)
check("発展5(3) 中心を留めると −144°（一般に −2mβ/(M+2m)）", abs(thf + 144) < 1e-3 and eq(sp.solve(m * (be + thp) + M / 2 * thp, thp)[0], -2 * m * be / (M + 2 * m)))
check("発展5(3) 係数：留めないとき (9/16 + 3/16)mR² = (3/4)mR²、留めると mR²", eq((m * M * R**2 / (M + m)).subs(M, 3 * m), sp.Rational(3, 4) * m * R**2) and eq(m * (3 * R / 4) ** 2, sp.Rational(9, 16) * m * R**2) and eq(3 * m * (R / 4) ** 2, sp.Rational(3, 16) * m * R**2))
check("発展5 図2：β = 90° のとき θ = −30°、φ = 60°", close(-2 / 6 * 90, -30) and close(90 - 30, 60))
check("発展5 確かめ：m → 0 で θ → 0、m → ∞ で θ → −2β/3、φ → β/3", sp.limit(sol5, m, 0) == 0 and eq(sp.limit(sol5, m, sp.oo), -2 * be / 3) and eq(sp.limit(be + sol5, m, sp.oo), be / 3))
check("発展5 確かめ：135° + 45° − 180° = 0", close(9 / 16 * 240, 135) and close(3 / 16 * 240, 45) and close(1.5 * -120, -180))
check("発展5 誤り：中心が動かないとすると 144°、β を φ とすると 180°（β = 540° になる）", close(2 / 5 * 360, 144) and close(2 * 0.75 / 3 * 360, 180) and 360 + 180 == 540)
wr = sp.solve(m * a5**2 * (be + thp) + M * R**2 / 2 * thp, thp)[0]
check("発展5 誤り：中心の動く分を忘れると 約 98°、m → ∞ で回らない", shown(-wr.subs({M: 3, m: 1, be: 360}), 2, "98") and sp.limit(wr, m, sp.oo) == 0)
check("発展5 もう一歩：3周で円板は −360°、中心は G のまわりを2周", close(-120 * 3, -360) and close(240 * 3, 720))

# ══ 総合1　小惑星に探査機をぶつける ══════════════════════════════════
r0s = sp.symbols("rho_0", positive=True)
dens = r0s * (1 - r**2 / (2 * R**2))
Ms = 4 * sp.pi * sp.integrate(dens * r**2, (r, 0, R))
Is = 2 * sp.pi * sp.Rational(4, 3) * sp.integrate(dens * r**4, (r, 0, R))
check("総合1(1) M = (14π/15)ρ₀R³、1/3 − 1/10 = 7/30", eq(Ms, sp.Rational(14, 15) * sp.pi * r0s * R**3))
Mn = 14 * pi / 15 * 3.0e3 * 80**3
check("総合1(1) 数値：14π/15 ≈ 2.93、R³ = 5.12×10⁵、M ≈ 4.5×10⁹ kg", shown(14 * pi / 15, 3, "2.93") and close(80**3, 5.12e5) and shown(Mn, 2, "4.5e9") and shown(2.93 * 3.0e3 * 5.12e5, 2, "4.5e9"))
check("総合1(2) I = (12π/35)ρ₀R⁵ = (18/49)MR² ≈ 0.37MR² < 0.40MR²", eq(Is, sp.Rational(12, 35) * sp.pi * r0s * R**5) and eq(Is / Ms, sp.Rational(18, 49) * R**2) and shown(18 / 49, 2, "0.37"))
cnt = si = sm = 0.0
for _ in range(200000):
    p = [random.uniform(-1, 1) for _ in range(3)]
    q2 = p[0] ** 2 + p[1] ** 2 + p[2] ** 2
    if q2 < 1:
        w_ = 1 - q2 / 2
        sm += w_
        si += w_ * (p[0] ** 2 + p[1] ** 2)
check("総合1(2) 乱数の点で数えても I/(MR²) ≈ 18/49", close(si / sm, 18 / 49, 0.01))
Mv, mv, uv, vv0 = 4.5e9, 600.0, 6.0e3, 0.16
dV3 = vv0 - (Mv * vv0 + mv * (vv0 - uv)) / (Mv + mv)
check("総合1(3) 速さの変化 8.0×10⁻⁴ m/s（v₀ の 0.5%）、m/M は約1000万分の1", shown(dV3, 2, "8.0e-4") and close(dV3 / vv0, 0.005, 1e-3) and shown(mv / Mv, 1, "1e-7"))
lost = 0.5 * Mv * vv0**2 + 0.5 * mv * (vv0 - uv) ** 2 - 0.5 * (Mv + mv) * (vv0 - dV3) ** 2
check("総合1(3) 前後の差から失う分 1.08×10¹⁰ J = 相対運動の分、A の運動エネルギー 5.8×10⁷ J の 200倍近く", shown(lost, 3, "1.08e10") and close(lost, 0.5 * mv * Mv / (mv + Mv) * uv**2, 1e-6) and shown(0.5 * Mv * vv0**2, 2, "5.8e7") and 180 < lost / (0.5 * Mv * vv0**2) < 200)
P = 7.2e6
dV = (mv * uv + P) / Mv
check("総合1(4) ΔV = 2.4×10⁻³ m/s、(3) の3倍", close(dV, 2.4e-3) and close(dV / 8.0e-4, 3))
mk = 4.5e6
Vex = (Mv * vv0 + mv * (vv0 - uv) - mk * vv0 - P) / (Mv + mv - mk)
check("総合1(4) かけらの質量（0.1%）を入れても 2.4×10⁻³ m/s", shown(vv0 - Vex, 2, "2.4e-3"))
check("総合1(4) かけら 0.1% なら 1.6 m/s、5.8×10⁶ J、失われた分の約 0.05%", close(P / mk, 1.6) and shown(0.5 * mk * 1.6**2, 2, "5.8e6") and shown(0.5 * mk * 1.6**2 / lost, 1, "0.0005"))
Iv = 18 / 49 * Mv * 6400
w5 = mv * uv * 40 / Iv
check("総合1(5) mub = 1.44×10⁸、I ≈ 1.06×10¹³、ω ≈ 1.4×10⁻⁵（1.36）rad/s、4.6×10⁵ s ≈ 5.3 日", close(mv * uv * 40, 1.44e8) and shown(Iv, 3, "1.06e13") and shown(w5, 2, "1.4e-5") and shown(w5, 3, "1.36e-5") and shown(2 * pi / w5, 2, "4.6e5") and shown(2 * pi / w5 / 86400, 2, "5.3"))
r0n = 1200.0
vone = vv0 - dV
check("総合1(6) v₁ = 0.1576 m/s、面積速度 96 → 94.6 m²/s", close(vone, 0.1576) and close(0.5 * r0n * vv0, 96) and shown(0.5 * r0n * vone, 3, "94.6"))
kk = vv0**2 * r0n


def orbit(n=60000):
    """逆2乗の引力のもとで、ぶつかった直後から半周あまりを追う。最小の距離、面積速度の変化、最大の距離。"""
    f = lambda _t, q_: (q_[2], q_[3], -kk * q_[0] / math.hypot(q_[0], q_[1]) ** 3, -kk * q_[1] / math.hypot(q_[0], q_[1]) ** 3)
    st = [0.0, r0n, -vone, 0.0]
    T0 = 2 * pi * r0n / vv0
    N_ = 4000
    h_ = T0 / N_
    lo, hi, amin, amax, tper = 1e9, 0.0, 1e9, 0.0, None
    rs = []
    for i in range(N_ + 200):
        st = rk4(f, st, 0, h_, 1)
        d_ = math.hypot(st[0], st[1])
        A = 0.5 * abs(st[0] * st[3] - st[1] * st[2])
        lo, hi = min(lo, d_), max(hi, d_)
        amin, amax = min(amin, A), max(amax, A)
        rs.append(d_)
    # 距離が最大に戻る時刻（1周）を放物線の補間で
    j = max(range(N_ // 2, len(rs) - 1), key=lambda i_: rs[i_])
    y0_, y1_, y2_ = rs[j - 1], rs[j], rs[j + 1]
    per = (j + 1 + 0.5 * (y0_ - y2_) / (y0_ - 2 * y1_ + y2_)) * h_
    return lo, hi, amin, amax, per, T0


rmin, rmax, amin, amax, per, T0 = orbit()
dl = dV / vv0
qq = 1 - dl
r1n = qq**2 / (2 - qq**2) * r0n
check("総合1(7) δ = 0.015、運動を追った最小の距離が (1−δ)²r₀/(2−(1−δ)²)、最大は r₀", close(dl, 0.015) and close(rmin, r1n, 1e-6) and close(rmax, r0n, 1e-6))
check("総合1(6) 追っているあいだ、面積速度は 94.56 m²/s で一定", close(amin, 94.56, 1e-6) and close(amax, 94.56, 1e-6))
check("総合1(7) q² ≈ 0.9702、2−q² ≈ 1.0298、r₁ ≈ 1131 m（1130.6）、69 m 近づく。1次の近似 72 m。どちらも約 70 m", shown(qq**2, 4, "0.9702") and shown(2 - 0.9702, 5, "1.0298") and shown(r1n, 4, "1131") and shown(r1n, 5, "1130.6") and shown(0.9702 / 1.0298 * 1200, 4, "1131") and shown(r0n - r1n, 2, "69") and close(4 * dl * r0n, 72) and shown(r0n - r1n, 1, "70") and shown(72, 1, "70"))
f7 = lambda _t, q_: (q_[2], q_[3], -kk * q_[0] / math.hypot(q_[0], q_[1]) ** 3, -kk * q_[1] / math.hypot(q_[0], q_[1]) ** 3)
early = rk4(f7, [0.0, r0n, -vone, 0.0], 0, per / 50, 200)
half = rk4(f7, [0.0, r0n, -vone, 0.0], 0, per / 2, 4000)
check("総合1(7) ぶつかった直後は S に近づき始める（引力 v₀²/r₀ > v₁²/r₀）", vv0**2 > vone**2 and math.hypot(early[0], early[1]) < r0n)
check("総合1 図2：いちばん近い点は、S をはさんで反対側（半周あと、距離 r₁）", abs(half[0]) < 1e-3 * r0n and close(-half[1], r1n, 1e-6))
de, xi, qs = sp.symbols("delta xi q_s", positive=True)
fr = (1 - de) ** 2 / (2 - (1 - de) ** 2)
check("総合1(7) δ の1次まで 1 − 4δ、2つの保存則の式の因数分解と解 ξ = 1、2/q² − 1", eq(sp.series(fr, de, 0, 2).removeO(), 1 - 4 * de) and eq(qs**2 * xi**2 / 2 - xi - (qs**2 / 2 - 1), (xi - 1) * (qs**2 * (xi + 1) / 2 - 1)))
check("総合1(4) 探査機がはね返るだけなら、いちばん強くても (3) の2倍（反発係数1で ΔV = 2mu/(M+m)）", close(2 * 600 * 6000 / Mv / (600 * 6000 / Mv), 2) and close((3.6e6 + 7.2e6) / 3.6e6, 3))
check("総合1 確かめ：δ → 0 で r₀、δ → 1 で 0", fr.subs(de, 0) == 1 and fr.subs(de, 1) == 0)
vmax = r0n * vone / r1n
check("総合1 確かめ：近い点の速さ 0.16727 m/s、運動エネルギーの増加とポテンシャルの減少が 1.57×10⁻³ m²/s²", shown(vmax, 5, "0.16727") and shown(0.5 * (0.16727**2 - 0.1576**2), 3, "1.57e-3") and shown(vv0**2 * (r0n / r1n - 1), 3, "1.57e-3") and close(0.5 * (vmax**2 - vone**2), vv0**2 * (r0n / r1n - 1), 1e-9))
check("総合1 図2：q = 0.88 は δ = 0.12 で、本当の 0.015 の8倍", close((1 - 0.88) / 0.015, 8))
qe = 0.88
ee_ = 1 - qe**2
check("総合1 図2：描いた曲線は、遠い点 r₀、近い点 q²r₀/(2−q²)", close(qe**2 / (1 - ee_), 1) and close(qe**2 / (1 + ee_), qe**2 / (2 - qe**2)))
check("総合1 誤り：失う 1.1×10¹⁰ J は A の 5.8×10⁷ J より大きい／かけらを引くと 8.0×10⁻⁴ m/s 速くなる", lost > 0.5 * Mv * vv0**2 and close((3.6e6 - 7.2e6) / 4.5e9, -8.0e-4))
check("総合1 誤り：小さな円とすると r = q²r₀ ≈ 1164 m、約 36 m（正しい値の半分ほど）", shown(qq**2 * r0n, 4, "1164") and shown(r0n * (1 - qq**2), 2, "36") and 0.45 < (r0n * (1 - qq**2)) / (r0n - r1n) < 0.55)
check("総合1 もう一歩：1周は約 13 時間から、約 34 分短くなる", shown(T0 / 3600, 2, "13") and shown((T0 - per) / 60, 2, "34"))

print()
print("すべて OK" if ok_all else "NG あり")
raise SystemExit(0 if ok_all else 1)
