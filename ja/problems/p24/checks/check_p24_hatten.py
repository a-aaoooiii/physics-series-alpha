#!/usr/bin/env python3
"""問題集 第24巻「電磁波Ⅱ」発展1〜5・総合1 の検算（丙）。
問題文で与えた値、答え、解説の要になる途中の結果、「確かめ」「よくある誤り」「もう一歩」の数値を、
解説の式をなぞらずに確かめる。式は SymPy、値は数値（光の道を追う計算、境界条件の連立方程式、数値積分、乱数）で。
使い方: python3 -B ja/problems/p24/checks/check_p24_hatten.py   （各行が OK なら合格）"""
import math
import sys

import numpy as np
import sympy as sp

ok_all = True
rng = np.random.default_rng(20261225)
pi = math.pi
c = 3.00e8
mu0 = 4 * pi * 1e-7
eps0 = 1 / (mu0 * c**2)
Z0 = mu0 * c  # 376.99
DEG = 180 / pi


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(u, v, rel=1e-6, abs_=0.0):
    return abs(u - v) <= max(abs_, rel * abs(v))


def rnd(x, s):
    """丸める前の値 x を四捨五入すると、本文に書いた値 s（"2.5e-5" のような文字列。書いた桁まで）に一致するか。"""
    m, _, e = s.lower().partition("e")
    e = int(e) if e else 0
    nd = len(m.split(".")[1]) if "." in m else 0
    return abs(math.floor(abs(x) / 10.0**e * 10**nd + 0.5) / 10**nd - abs(float(m))) < 1e-9 and (x < 0) == (float(m) < 0)


def eq(a, b):
    return sp.simplify(sp.expand(a - b)) == 0


def skin(sig, f):
    return math.sqrt(2 / (mu0 * sig * 2 * pi * f))


# ══ 発展1　遠まわりしても遅れない光 ══════════════════════════════════
n0, L, al = 1.50, 1.0e3, 8.0e3
phm = math.acos(1.47 / 1.50)
check("発展1(1) 問題文の最大の角：1.47/1.50 = 0.980 から 0.20 rad", rnd(1.47 / 1.5, "0.980") and rnd(phm, "0.20"))


def zigzag(ph, half, zmax):
    """幅 2·half の一様な芯で、境目ではね返りながら進む光の時間（折れ線を1区間ずつ足す）。"""
    z, x, s, up = 0.0, 0.0, 0.0, 1
    while True:
        dz = (half - up * x) / math.tan(ph)
        if z + dz >= zmax:
            return (s + (zmax - z) / math.cos(ph)) * n0 / c
        s += dz / math.cos(ph)
        z += dz
        x, up = up * half, -up


check("発展1(1) 折れ線を足した時間が n0 L/(c cosφ)", all(near(zigzag(p, 25e-6, 0.01), n0 * 0.01 / (c * math.cos(p)), 1e-9) for p in (0.05, 0.12, 0.20)))
p = sp.symbols("p", positive=True)
check("発展1(1) 差の割合 1/cosφ − 1 の最初の項は φ²/2", eq(sp.series(1 / sp.cos(p) - 1, p, 0, 4).removeO(), p**2 / 2))


def trace(ph0, zmax, prof="quad", ds=2e-8):
    """光の道を、屈折率の勾配で曲がる式 d/ds(n dr/ds) = ∇n（スネルの法則を使わない）で追い、時間 ∫ n ds/c も足す。"""
    if prof == "quad":
        n = lambda x: n0 * math.sqrt(1 - (al * x) ** 2)  # noqa: E731
        dn = lambda x: -n0 * al**2 * x / math.sqrt(1 - (al * x) ** 2)  # noqa: E731
    else:
        n = lambda x: n0 / math.cosh(al * x)  # noqa: E731
        dn = lambda x: -n0 * al * math.sinh(al * x) / math.cosh(al * x) ** 2  # noqa: E731
    pz = n0 * math.cos(ph0)
    x, px, z, t = 0.0, n0 * math.sin(ph0), 0.0, 0.0
    xs, zs, cross = [x], [z], []
    while z < zmax:
        # 中点法
        nx = n(x)
        xm = x + ds / 2 * px / nx
        pm = px + ds / 2 * dn(x)
        nm = n(xm)
        xn, pn = x + ds * pm / nm, px + ds * dn(xm)
        z += ds * pz / nm
        t += nm * ds / c
        if x * xn < 0:
            cross.append(z - ds * pz / nm * abs(xn) / (abs(x) + abs(xn)))
        x, px = xn, pn
        xs.append(x)
        zs.append(z)
    return np.array(xs), np.array(zs), t, z, cross


xs_, zs_, tt, zend, cr = trace(0.20, 2 * pi * math.cos(0.20) / al)
check("発展1(2) 勾配で曲がる式で追った道が x = (sinφ0/α) sin(αz/cosφ0) と一致（折り返す点も）", np.max(abs(xs_ - math.sin(0.20) / al * np.sin(al * zs_ / math.cos(0.20)))) < 2e-9)
check("発展1(2) いちばん離れる距離 25 μm、軸を横切る間隔 0.38 mm（与えた sin 0.20 ≈ 0.199、cos 0.20 ≈ 0.980 でも）", rnd(xs_.max(), "2.5e-5") and rnd(0.199 / 8.0e3, "2.5e-5") and rnd(cr[0], "3.8e-4") and rnd(3.14 * 0.980 / 8.0e3, "3.8e-4") and rnd(math.sin(0.2), "0.199") and rnd(math.cos(0.2), "0.980"))
cr01 = trace(0.10, 5e-4)[4][0]
check("発展1(2) 図2：π/α = 0.39 mm、φ0 = 0.10 でも横切る間隔はほぼ同じ（差 2% 以内）", rnd(pi / al * 1e3, "0.39") and near(cr01, pi / al, 0.01) and near(cr[0], pi / al, 0.021))
T0 = n0 * L / c
fac = lambda q: (1 + math.cos(q) ** 2) / (2 * math.cos(q))  # noqa: E731
check("発展1(3) 1周期を追った時間が (n0/c)(1+cos²φ0)/(2cosφ0) × 進んだ距離", near(tt, n0 * zend / c * fac(0.20), 1e-5))
check("発展1(3) (1+cos²)/(2cos) − 1 = (1−cos)²/(2cos)、最初の項は φ0⁴/8", eq((1 + sp.cos(p) ** 2) / (2 * sp.cos(p)) - 1, (1 - sp.cos(p)) ** 2 / (2 * sp.cos(p))) and eq(sp.series((1 + sp.cos(p) ** 2) / (2 * sp.cos(p)) - 1, p, 0, 6).removeO(), p**4 / 8))
osc = math.sin(0.2) ** 2 * math.cos(0.2) / (4 * al)  # ∫α²x²dz の、平均からのずれの上限
check("発展1(3) sin² を平均 1/2 でおきかえるずれは、1.0 ns の1万分の1以下", n0 / (c * math.cos(0.2)) * osc < 1e-4 * 1.0e-9)
check("発展1(3) T0 = 5.0 μs、広がり 0.10 μs と 1.0 ns（近似の式でも、丸めない式でも）、100分の1", rnd(T0, "5.0e-6") and rnd(T0 * 0.2**2 / 2, "1.0e-7") and rnd(T0 * (1 / math.cos(0.2) - 1), "1.0e-7") and rnd(T0 * 0.2**4 / 8, "1.0e-9") and rnd(T0 * (fac(0.2) - 1), "1.0e-9") and near((0.2**2 / 2) / (0.2**4 / 8), 100, 1e-9))
check("発展1(3) 角が大きい光ほど遅い（パルスの端は角0と 0.20）", all(fac(a) < fac(a + 0.01) for a in np.arange(0, 0.2, 0.01)))
zz = np.linspace(0, 2 * pi, 200001)[:-1]
for q in (0.05,):
    slope = math.tan(q) * np.cos(zz)
    lenr = np.mean(np.sqrt(1 + slope**2)) - 1
    slow = np.mean(np.sqrt(1 - math.sin(q) ** 2 * np.sin(zz) ** 2)) - 1
    check("発展1(3) 遠まわりは割合 +φ0²/4、速さの効き目は −φ0²/4", near(lenr, q**2 / 4, 5e-3) and near(slow, -(q**2) / 4, 5e-3))
check("発展1 確かめ：軸からいちばん離れた点の屈折率は 1.47", rnd(n0 * math.sqrt(1 - (al * xs_.max()) ** 2), "1.47") and rnd(1.50 * 0.980, "1.47"))
z_, a_, q_ = sp.symbols("z a q", positive=True)
check("発展1 確かめ：α → 0 で x = z tanφ0", eq(sp.limit(sp.sin(q_) / a_ * sp.sin(a_ * z_ / sp.cos(q_)), a_, 0), z_ * sp.tan(q_)))
check("発展1 誤り1：n sinφ = n0 sinφ0 とすると、1.47 のところで sinφ ≈ 0.203（軸の上の 0.199 より大きい）", rnd(0.199 * 1.50 / 1.47, "0.203") and 0.203 > 0.199)
slope = math.tan(0.2) * np.cos(zz)
wrong = T0 * (np.mean(np.sqrt(1 + slope**2)) - 1)
check("発展1 誤り2：道の長さだけだと割合 φ0²/4 = 0.010、約 50 ns、50倍", rnd(0.2**2 / 4, "0.010") and near(wrong, 50e-9, 0.02) and near(T0 * 0.01 / 1.0e-9, 50, 1e-9))
check("発展1 誤り3：sin²φ0 でおきかえると (n0L/c)cosφ0 で、約 0.10 μs 早い。端の屈折率のところをまっすぐ進む時間に等しい", eq((1 - sp.sin(p) ** 2) / sp.cos(p), sp.cos(p)) and rnd(T0 * (1 - math.cos(0.2)), "1.0e-7") and near(n0 * math.cos(0.2) * L / c, T0 * math.cos(0.2), 1e-12))
t1 = trace(0.10, 2 * pi / al, "sech")
t2 = trace(0.35, 2 * pi / al, "sech")
check("発展1 もう一歩：n = n0/cosh αx では、角 0.10 でも 0.35 でも、時間は n0 z/c（同じ）", near(t1[2], n0 * t1[3] / c, 2e-5) and near(t2[2], n0 * t2[3] / c, 2e-4))
check("発展1 もう一歩：n0²/cosh²αx ≈ n0²(1 − α²x²)", eq(sp.series(1 / sp.cosh(p) ** 2, p, 0, 4).removeO(), 1 - p**2))

# ══ 発展2　縞が消える間隔から、星の大きさを測る ══════════════════════
lam = 550e-9


def fringe(B, be, d, th, rounds=0):
    """光源の点ごとに2つの穴を通った場を足して2乗し、点どうしは強度で足す。rounds > 0 なら、でたらめな位相で振幅を足して平均する。"""
    k = 2 * pi / lam
    f = np.exp(1j * k * (be[:, None] - th[None, :]) * d / 2) + np.exp(-1j * k * (be[:, None] - th[None, :]) * d / 2)
    if not rounds:
        return (B[:, None] * abs(f) ** 2).sum(0)
    acc = np.zeros(len(th))
    for _ in range(rounds):
        ph = np.exp(2j * pi * rng.random(len(be)))
        acc += abs((np.sqrt(B) * ph) @ f) ** 2
    return acc / rounds


def vis(I):
    return (I.max() - I.min()) / (I.max() + I.min())


B4, b4 = np.array([1.0, 0.3, 2.0, 0.5]), np.array([-1.0, -0.2, 0.3, 1.4]) * 1e-7
d4 = 1.3
th = np.linspace(0, lam / d4, 721)
k = 2 * pi / lam
form = 2 * np.array([np.sum(B4 * (1 + np.cos(k * d4 * (t - b4)))) for t in th])
check("発展2(1) I(θ) = 2∫B{1+cos[kd(θ−β)]}dβ（点ごとの場を直接足したもの、でたらめな位相の平均とも一致）", np.allclose(fringe(B4, b4, d4, th), form, rtol=1e-9) and np.max(abs(fringe(B4, b4, d4, th, 40000) / form - 1)) < 0.03)
check("発展2(1) V = |∫B e^(−ikdβ)dβ|/∫B dβ（左右が違う4点の例）", near(vis(form), abs(np.sum(B4 * np.exp(-1j * k * d4 * b4))) / B4.sum(), 1e-4))
al2 = 2.0e-7
two = (np.array([1.0, 1.0]), np.array([-al2 / 2, al2 / 2]))
bb = (np.arange(4000) + 0.5) / 4000 * al2 - al2 / 2
g1 = g2 = True
for d in (0.5, 1.0, 1.7, 3.3):
    th = np.linspace(0, lam / d, 721)
    u = pi * d * al2 / lam
    g1 &= abs(vis(fringe(*two, d, th)) - abs(math.cos(u))) < 1e-4
    g2 &= abs(vis(fringe(np.ones(4000), bb, d, th)) - abs(math.sin(u) / u)) < 1e-4
check("発展2(1) 2つの点で V = |cos(πdα/λ)|、最初に消えるのは d = λ/(2α)（そのとき縞の間隔 λ/d = 2α）", g1 and vis(fringe(*two, lam / (2 * al2), np.linspace(0, 2 * al2, 721))) < 1e-9)
check("発展2(2) 幅 α の帯で V = |sin u/u|、最初に消えるのは d = λ/α", g2 and vis(fringe(np.ones(4000), bb, lam / al2, np.linspace(0, al2, 721))) < 1e-6)
d, ell = 0.25e-3, 0.50
check("発展2(2) 縞が消える S0 の幅 λℓ/d = 1.1 mm", rnd(lam * ell / d, "1.1e-3"))
u1 = pi * d * (0.010 / 0.50) / lam
check("発展2(2) 幅 1.0 cm のランプ：α = 0.020 rad、u ≈ 29、1/u ≈ 0.035", rnd(0.010 / 0.50, "0.020") and rnd(u1, "29") and rnd(1 / u1, "0.035") and abs(math.sin(u1)) / u1 <= 1 / u1)
u2 = pi * d * (0.11e-3 / ell) / lam
check("発展2(2) 幅 0.11 mm なら u = π/10、V ≈ 0.98", near(u2, pi / 10, 1e-9) and rnd(math.sin(u2) / u2, "0.98"))
# S0 は有限の距離にあるので、点ごとの2つの道のりを直接計算して足す
s0 = (np.arange(2000) + 0.5) / 2000 - 0.5


def young(w):
    path = lambda s, y: np.sqrt(ell**2 + (s - y) ** 2)  # noqa: E731
    th = np.linspace(0, lam / d, 361)
    I = 0
    for s in s0 * w:
        dph = 2 * pi / lam * (path(s, d / 2) - path(s, -d / 2))
        I = I + 1 + np.cos(dph - 2 * pi / lam * d * th)
    return vis(I)


check("発展2(2) S0 の各点からの道のりを直接足しても、1.1 mm で縞が消え、0.55 mm で V ≈ 0.64、0.11 mm で 0.98", young(1.1e-3) < 2e-3 and rnd(young(0.55e-3), "0.64") and rnd(young(0.11e-3), "0.98"))
# 円い一様な星：円の中に点をならべて足す
gx = (np.arange(1200) + 0.5) / 1200 * 2 - 1
Bd = np.sqrt(1 - gx**2)
Vd = lambda q: abs(np.sum(Bd * np.exp(-1j * pi * q * gx))) / Bd.sum()  # noqa: E731  q = dα/λ
qs = np.linspace(0.8, 1.6, 8001)
qz = qs[np.argmin([Vd(q) for q in qs])]
check("発展2(3) 円い星で最初に消えるのは d = 1.22 λ/α（問題文で与えた値）", rnd(qz, "1.22") and all(Vd(q) > 0.01 for q in np.linspace(0, 1.15, 200)))
as_ = 1.22 * lam / 3.0
check("発展2(3) α = 2.24×10⁻⁷ rad（2.2×10⁻⁷）、1.28×10⁻⁵ 度、0.046 秒", rnd(as_, "2.24e-7") and rnd(as_, "2.2e-7") and rnd(as_ * DEG, "1.28e-5") and rnd(as_ * DEG * 3600, "0.046"))
check("発展2(3) 直径 1.12×10¹² m、太陽の約 800 倍", rnd(5.0e18 * as_, "1.12e12") and near(5.0e18 * as_ / 1.4e9, 800, 5e-3) and near(1.12e12 / 1.4e9, 800, 1e-12))
check("発展2 確かめ：太陽と同じ大きさなら d = 2400 m", near(1.22 * lam / (1.4e9 / 5.0e18), 2400, 5e-3))
amp = lambda d: abs(np.sum(np.exp(1j * k * bb * d / 2)))  # noqa: E731
check("発展2 誤り1：帯を振幅で足すと、2つの穴の振幅も位相も同じで、V = 1 のまま", all(near(np.sum(np.exp(1j * k * bb * d / 2)).real, np.sum(np.exp(-1j * k * bb * d / 2)).real, 1e-9) and abs(np.sum(np.exp(1j * k * bb * d / 2)).imag) < 1e-6 * amp(0) for d in (0.5, 1.0, 2.0)))
check("発展2 誤り2：両端の2点だと S0 の幅 0.55 mm、その帯では V = 2/π ≈ 0.64", rnd(lam * ell / (2 * d), "0.55e-3") and rnd(2 / pi, "0.64"))
check("発展2 誤り3：円い星に帯の式だと α ≈ 1.8×10⁻⁷、約 650 倍、2割ほど小さい", rnd(lam / 3.0, "1.8e-7") and near(lam / 3.0 * 5.0e18 / 1.4e9, 650, 0.01) and 0.15 < 1 - 1 / 1.22 < 0.25)


# ══ 発展3　両側から照らして、すき間を通りぬける光を求める ════════════════
def gap(n, t1, d, right=0.0):
    """左から1、右から right の振幅で当てたときの (左へ離れる波, 右へ離れる波, P, Q, q, κ)。すき間は −d/2 < z < d/2、λ0 = 1。
    E と dE/dz がつながる4つの条件を直接解く。"""
    k0 = 2 * pi
    q, ka = k0 * n * math.cos(t1), k0 * math.sqrt((n * math.sin(t1)) ** 2 - 1)
    ep, em = math.exp(ka * d / 2), math.exp(-ka * d / 2)
    A = np.array([
        [-1, 0, ep, em],
        [1j * q, 0, -ka * ep, ka * em],
        [0, -1, em, ep],
        [0, -1j * q, -ka * em, ka * ep],
    ], dtype=complex)
    b = np.array([1, 1j * q, right, -1j * q * right], dtype=complex)
    lo, ro, P, Q = np.linalg.solve(A, b)
    return lo, ro, P, Q, q, ka


g1 = g2 = g3 = g4 = g5 = True
for n, t1 in ((1.5, pi / 4), (1.7, 1.0)):
    for d in (0.05, 0.256, 0.6, 1.0):
        lp, rp, P, Q, q, ka = gap(n, t1, d, 1.0)
        lm, rm, Pm, Qm, _, _ = gap(n, t1, d, -1.0)
        u, v = ka / q * math.tanh(ka * d / 2), ka / q / math.tanh(ka * d / 2)
        g1 &= abs(P - Q) < 1e-12 * abs(P) + 1e-12 and abs(Pm + Qm) < 1e-9 * abs(Pm)
        g2 &= abs(lp - (1 - 1j * u) / (1 + 1j * u)) < 1e-9 and abs(lm - (1 - 1j * v) / (1 + 1j * v)) < 1e-9 and near(abs(lp), 1, 1e-10) and near(abs(lm), 1, 1e-10) and abs(rp - lp) < 1e-9 and abs(rm + lm) < 1e-9
        r, t, P, Q, _, _ = gap(n, t1, d)
        T = 1 / (1 + ((q**2 + ka**2) / (2 * q * ka)) ** 2 * math.sinh(ka * d) ** 2)
        g3 &= abs(t - (lp - lm) / 2) < 1e-9 and abs(t - 1j * (v - u) / ((1 + 1j * u) * (1 + 1j * v))) < 1e-9 and near(abs(t) ** 2, T, 1e-9) and near(abs(r) ** 2 + abs(t) ** 2, 1, 1e-9)
        # 時間平均の流れを、時刻ごとの E と H の積の平均から求める（μ0 ω = 1 の単位）
        tm = np.arange(400) / 400 * 2 * pi
        fl = []
        for z in (-0.4 * d, 0.0, 0.3 * d):
            E = P * np.exp(-ka * z) + Q * np.exp(ka * z)
            dE = ka * (-P * np.exp(-ka * z) + Q * np.exp(ka * z))
            Hx = 1j * dE
            fl.append(np.mean(-(E * np.exp(-1j * tm)).real * (Hx * np.exp(-1j * tm)).real))
        g4 &= all(near(f, ka * (P.conjugate() * Q).imag, 1e-8) for f in fl)
        g5 &= near(fl[0], q * abs(t) ** 2 / 2, 1e-8) and near((P.conjugate() * Q).imag, q * abs(t) ** 2 / (2 * ka), 1e-8)
check("発展3(1) 同じ向きなら P = Q（cosh）、逆向きなら P = −Q（sinh）", g1)
check("発展3(1) r± = (1−iu)/(1+iu)、(1−iv)/(1+iv)、絶対値は1。右へ離れる波は r₊、−r₋", g2)
check("発展3(2) t = (r₊−r₋)/2 = i(v−u)/[(1+iu)(1+iv)]、T の式、R + T = 1（境界条件を直接解いたものと一致）", g3)
uu, vv = sp.symbols("u v", real=True)
check("発展3(2) (1+u²)(1+v²) = (v−u)² + (1+uv)²", eq((1 + uu**2) * (1 + vv**2), (vv - uu) ** 2 + (1 + uu * vv) ** 2))
ww = sp.symbols("w", positive=True)
check("発展3(2) cosh/sinh − sinh/cosh = 2/sinh 2w", eq((sp.coth(ww) - sp.tanh(ww) - 2 / sp.sinh(2 * ww)).rewrite(sp.exp), 0))
kl = 2 * pi * math.sqrt(0.125)
check("発展3(2) n = 1.50、45°：1.125、0.125、係数 25/9", near(1.25**2 / (4 * 1.125 * 0.125), 25 / 9, 1e-12) and near(2.25 * 0.5, 1.125, 1e-12))
s_ = 0.6 + math.sqrt(1.36)
check("発展3(2) √1.36 ≈ 1.166、s ≈ 1.766、ln ≈ 0.569、κλ0 ≈ 2.22、d ≈ 0.26λ0、600 nm で約 150 nm", rnd(math.sqrt(1.36), "1.166") and rnd(s_, "1.766") and rnd(math.log(s_), "0.569") and rnd(math.sqrt(0.125), "0.3536") and rnd(kl, "2.22") and rnd(math.log(s_) / kl, "0.26") and rnd(600 * math.log(s_) / kl, "15e1") and near(math.sinh(math.log(s_)), 0.6, 1e-12))
Tl = abs(gap(1.5, pi / 4, 1.0)[1]) ** 2
check("発展3(2) d = λ0 で T ≈ 0.017（正確な値、近似 1.44e^(−2κd)、1.44/85）、e^4.44 ≈ 85", rnd(Tl, "0.017") and rnd(1.44 * math.exp(-2 * kl), "0.017") and rnd(1.44 / 85, "0.017") and rnd(math.exp(4.44), "85") and near(9 / 25 * 4, 1.44, 1e-12))
check("発展3(3) ⟨S_z⟩ = (κ/μ0ω) Im(P̄Q) で、z によらない（時刻ごとの積の平均と一致）", g4)
check("発展3 確かめ：Im(P̄Q) = q|t|²/(2κ) で、右のガラスを進む光の流れ q|t|²/(2μ0ω) と一致", g5)
check("発展3 確かめ：d → 0 で T → 1、d → ∞ で T → 0", near(abs(gap(1.5, pi / 4, 1e-5)[1]) ** 2, 1, 1e-6) and abs(gap(1.5, pi / 4, 4.0)[1]) ** 2 < 1e-6)
lp, lm = gap(1.5, pi / 4, 1e-5, 1.0)[0], gap(1.5, pi / 4, 1e-5, -1.0)[0]
check("発展3 誤り1：半分にしないと、d → 0 で T → 4", near(abs(lp - lm) ** 2, 4, 1e-6))
dw = math.log(2) / 2 / kl
check("発展3 誤り2：e^(−2κd) = 1/2 なら 0.16λ0、その幅の正しい T は約 0.74", rnd(dw, "0.16") and rnd(abs(gap(1.5, pi / 4, dw)[1]) ** 2, "0.74"))
one = []
for P, Q in ((0.3 + 0.4j, 0), (0, 0.3 + 0.4j)):
    E, dE = P * math.exp(-0.2) + Q * math.exp(0.2), -P * math.exp(-0.2) + Q * math.exp(0.2)
    one.append(np.mean(-(E * np.exp(-1j * tm)).real * (1j * dE * np.exp(-1j * tm)).real))
check("発展3 誤り3：P だけ、Q だけの場の流れは、時間平均が0", all(abs(f) < 1e-12 for f in one))
check("発展3 図2：近似の曲線が T = 1 になるのは d/λ0 = 0.0821", near(math.log(1.44) / (2 * kl), 0.0821, 1e-3))


# ══ 発展4　電波を残らず吸収する壁 ═══════════════════════════════════
def film(sig, s, f, D=None):
    """厚さ s、伝導度 σ の膜の中の2つの波まで入れて、境界条件を直接解く。D を渡すと、膜の後ろ D に完全導体。(r, t か C) を返す。"""
    w = 2 * pi * f
    k0 = w / c
    kc = np.sqrt(k0**2 * (1 + 1j * sig / (eps0 * w)))
    e = np.exp(1j * kc * s)
    if D is None:
        a, b = 1, 1j * k0
    else:
        a, b = math.sin(k0 * D), -k0 * math.cos(k0 * D)
    A = np.array([[-1, 1, 1, 0], [1j * k0, 1j * kc, -1j * kc, 0], [0, e, 1 / e, -a], [0, 1j * kc * e, -1j * kc / e, -b]], dtype=complex)
    x = np.linalg.solve(A, np.array([1, 1j * k0, 0, 0], dtype=complex))
    return x[0], x[3]


gg = sp.symbols("g", positive=True)
R_, T_ = sp.symbols("r t")
sol = sp.solve([1 + R_ - T_, 1 - R_ - T_ - gg * T_], [R_, T_], dict=True)[0]
A_ = sp.simplify(1 - sol[R_] ** 2 - sol[T_] ** 2)
check("発展4(1) r = −g/(2+g)、t = 2/(2+g)、吸収 4g/(2+g)²、最大は g = 2 で 1/2", eq(sol[R_], -gg / (2 + gg)) and eq(sol[T_], 2 / (2 + gg)) and eq(A_, 4 * gg / (2 + gg) ** 2) and sp.solve(sp.diff(A_, gg), gg) == [2] and A_.subs(gg, 2) == sp.Rational(1, 2))
f10 = 10e9
good = True
for g in (0.3, 1.0, 2.0, 5.0):
    r, t = film(1.0e4, g / (Z0 * 1.0e4), f10)
    good &= abs(r + g / (2 + g)) < 2e-3 and abs(t - 2 / (2 + g)) < 2e-3
check("発展4(1) 膜の中の波まで入れて解いた r、t と 0.002 以内で一致（炭素の膜）", good)
gcu = 377 * 6.0e7 * 0.10e-6
tcu = abs(film(6.0e7, 0.10e-6, f10)[1])
check("発展4(1) 銅：g ≈ 2.3×10³、t² ≈ 8×10⁻⁷、膜の中の電場は約 9×10⁻⁴ 倍（正確に解いても同じ）", rnd(gcu, "2.3e3") and rnd((2 / (2 + gcu)) ** 2, "8e-7") and rnd(tcu**2, "8e-7") and rnd(2 / (2 + gcu), "9e-4") and rnd(tcu, "9e-4") and rnd((2 / 2.3e3) ** 2, "8e-7"))
check("発展4(1) 銅の表皮の深さ 0.65 μm（10 GHz）、e^(−0.10/0.65) ≈ 0.86", rnd(skin(6.0e7, f10) * 1e6, "0.65") and rnd(math.exp(-0.10 / 0.65), "0.86"))
rw = lambda g, kD: (1 - g - 1j / math.tan(kD)) / (1 + g + 1j / math.tan(kD))  # noqa: E731
good = True
for g in (0.4, 1.0, 2.5):
    for kD in (0.5, 1.2, pi / 2, 2.2, 4.0):
        r, _ = film(1.0e4, g / (Z0 * 1.0e4), f10, kD * c / (2 * pi * f10))
        good &= abs(r - rw(g, kD)) < 4e-3
check("発展4(2) r = (1−g−iη)/(1+g+iη)、η = 1/tan k0D（膜の中の波まで入れて解いたものと一致）", good)
G, K = np.meshgrid(np.linspace(0.05, 4, 80), np.linspace(0.02, 3 * pi - 0.02, 700))
Rm = abs((1 - G - 1j / np.tan(K)) / (1 + G + 1j / np.tan(K))) ** 2
lowg, lowk = G[Rm < 1e-3], K[Rm < 1e-3]
check("発展4(2) 反射が消えるのは g = 1 で k0D = π/2, 3π/2, 5π/2 のときだけ（g と D を走査）", len(lowg) > 0 and np.all(abs(lowg - 1) < 0.08) and set(np.round(lowk / (pi / 2)).astype(int)) == {1, 3, 5} and abs(rw(1.0, pi / 2)) < 1e-12 and abs(rw(1.0, 3 * pi / 2)) < 1e-12)
check("発展4(2) D が半波長の整数倍なら r = −1", abs(rw(1.0, pi - 1e-9) + 1) < 1e-6 and abs(film(1e4, 0.27e-6, f10, 0.015)[0] + 1) < 1e-3)
s4 = 1 / (377 * 1.0e4)
check("発展4(3) s ≈ 2.7×10⁻⁷ m（0.27 μm）、D = 7.5 mm、炭素の膜の表皮の深さ 50 μm、変位電流は無視できる", rnd(s4, "2.7e-7") and near(c / f10 / 4, 7.5e-3, 1e-12) and rnd(skin(1.0e4, f10) * 1e6, "50") and 1.0e4 / (eps0 * 2 * pi * f10) > 1e4)
et = 1 / math.tan(108 / DEG)
check("発展4(3) 12 GHz：k0D = 108°、tan 108° ≈ −3.08、η ≈ −0.325、η² ≈ 0.106、R ≈ 0.026", near(2 * pi * 12e9 / c * 7.5e-3 * DEG, 108, 1e-12) and rnd(math.tan(108 / DEG), "-3.08") and rnd(1 / -3.08, "-0.325") and rnd(et, "-0.325") and rnd(et**2, "0.106") and rnd(0.106 / 4.106, "0.026") and rnd(abs(rw(1.0, 0.6 * pi)) ** 2, "0.026") and rnd(abs(film(1.0e4, s4, 12e9, 7.5e-3)[0]) ** 2, "0.026"))
ser = -1 / 3 + 4 / 9 * sum((-1 / 3) ** j for j in range(60))
check("発展4(3) 往復する波を順に足すと −1/3 + 1/3 = 0", abs(ser) < 1e-15)
check("発展4(3) 膜の位置の電場 2/3 → 1 で吸収 4/9 → 1（9/4 倍）。g·|1+r|² が吸収", near(4 * 1 / 9, 4 / 9, 1e-12) and near(1.0 * abs(1 + rw(1.0, pi / 2)) ** 2, 1, 1e-12) and near((3 / 2) ** 2 * 4 / 9, 1, 1e-12) and all(near(g * abs(1 + rw(g, kD)) ** 2, 1 - abs(rw(g, kD)) ** 2, 1e-9) for g in (0.4, 1.0, 2.5) for kD in (0.5, 1.2, 2.2)))
zc = np.linspace(-1, 0, 2001)
am = abs(np.exp(2j * pi * zc) - np.exp(-2j * pi * zc) / 3)
check("発展4 図2：膜だけのときの左側の振幅は 2/3 と 4/3 のあいだ、図の式 √(1+1/9−(2/3)cos 4πz) と一致", near(am.min(), 2 / 3, 1e-5) and near(am.max(), 4 / 3, 1e-5) and np.allclose(am, np.sqrt(1 + 1 / 9 - 2 / 3 * np.cos(4 * pi * zc))))
check("発展4 確かめ：g = 2 で 1/4・1/4・1/2。30 GHz（270°）で反射が0。g → 0 で |r| → 1、g → ∞ で r → −1", near((2 / 4) ** 2, 1 / 4, 1e-12) and near(2 * pi * 30e9 / c * 7.5e-3 * DEG, 270, 1e-12) and abs(rw(1.0, 1.5 * pi)) < 1e-12 and near(abs(rw(1e-12, 1.0)), 1, 1e-9) and abs(rw(1e12, 1.0) + 1) < 1e-9)
check("発展4 誤り1：g = 2、D = λ0/4 では r = −1/3、約 11%", abs(rw(2.0, pi / 2) + 1 / 3) < 1e-12 and rnd(100 / 9, "11"))
inc = 4 / 9 + 4 / 9 * sum((1 / 9) ** j for j in range(60)) * 4 / 9
check("発展4 誤り3：強度で足すと 4/9 + 2/9 = 2/3", near(inc, 2 / 3, 1e-12) and near(inc - 4 / 9, 2 / 9, 1e-12))


def stack(gs, kD):
    """板の前に、膜 gs（外側から順に）を間隔 D で重ねた壁の反射率（膜ごとに H/E を順に求める）。"""
    y = 1 / (-1j * math.tan(kD))  # 板の前 D での Z0 H/E
    for i, g in enumerate(reversed(gs)):
        y = y + g
        if i < len(gs) - 1:
            y = (y - 1j * math.tan(kD)) / (1 - 1j * y * math.tan(kD))
    return abs((1 - y) / (1 + y)) ** 2


def band(gs, lim=0.01):
    ks = np.linspace(0.05, 2 * 0.999, 1500) * pi / 2
    okk = [stack(gs, x) < lim for x in ks]
    return np.mean(okk)


best = max(((band((a, b)), a, b) for a in np.arange(0.1, 1.0, 0.05) for b in np.arange(0.5, 2.5, 0.1)))
check(f"発展4 もう一歩：膜を2枚にし、外側の g を小さくすると、反射 1% 以下の範囲が広がる（1枚 {band((1.0,)):.2f} → 2枚 {best[0]:.2f}、g = {best[1]:.2f}, {best[2]:.2f}）", best[0] > 1.5 * band((1.0,)) and best[1] < best[2] and near(stack((1.0,), 0.6 * pi), abs(rw(1.0, 0.6 * pi)) ** 2, 1e-9))

# ══ 発展5　銅の箱は、電波をどれだけ長くとどめるか ═══════════════════════
x, y, z, t = sp.symbols("x y z t", real=True)
a, b, E0, e0, m0, dl, w = sp.symbols("a b E_0 epsilon_0 mu_0 delta omega", positive=True)
cs = 1 / sp.sqrt(e0 * m0)
wr = sp.sqrt(2) * sp.pi * cs / a
Ey = E0 * sp.sin(sp.pi * x / a) * sp.sin(sp.pi * z / a) * sp.cos(wr * t)
Bx = E0 / (sp.sqrt(2) * cs) * sp.sin(sp.pi * x / a) * sp.cos(sp.pi * z / a) * sp.sin(wr * t)
Bz = -E0 / (sp.sqrt(2) * cs) * sp.cos(sp.pi * x / a) * sp.sin(sp.pi * z / a) * sp.sin(wr * t)
far = eq(-sp.diff(Ey, z), -sp.diff(Bx, t)) and eq(sp.diff(Ey, x), -sp.diff(Bz, t))
amp_ = eq(sp.diff(Bx, z) - sp.diff(Bz, x), m0 * e0 * sp.diff(Ey, t)) and eq(sp.diff(Bx, x) + sp.diff(Bz, z), 0)
check("発展5(1) ω = √2πc/a で、E と B がマクスウェル方程式を満たす（ファラデー、アンペール-マクスウェル、div B = 0）", far and amp_)
check("発展5(1) 壁の条件：側面で E_y = 0、x の壁で B_x = 0、z の壁で B_z = 0", all(eq(v, 0) for v in (Ey.subs(x, 0), Ey.subs(x, a), Ey.subs(z, 0), Ey.subs(z, a), Bx.subs(x, 0), Bx.subs(x, a), Bz.subs(z, 0), Bz.subs(z, a))))
vol = lambda f: b * sp.integrate(sp.integrate(sp.expand(f), (x, 0, a)), (z, 0, a))  # noqa: E731
UE, UB = vol(e0 / 2 * Ey**2), vol((Bx**2 + Bz**2) / (2 * m0))
Us = e0 * E0**2 * a**2 * b / 8
check("発展5(1) U_E = U cos²ωt、U_B = U sin²ωt、U = ε0E0²a²b/8", eq(UE, Us * sp.cos(wr * t) ** 2) and eq(UB, Us * sp.sin(wr * t) ** 2))
h = E0 / (sp.sqrt(2) * m0 * cs)
Hxa, Hza = h * sp.sin(sp.pi * x / a) * sp.cos(sp.pi * z / a), -h * sp.cos(sp.pi * x / a) * sp.sin(sp.pi * z / a)
W1 = 2 * b * sp.integrate(Hza.subs(x, 0) ** 2, (z, 0, a))
W2 = 2 * b * sp.integrate(Hxa.subs(z, 0) ** 2, (x, 0, a))
W3 = 2 * sp.integrate(sp.integrate(Hxa**2 + Hza**2, (x, 0, a)), (z, 0, a))
check("発展5(2) 面の積分：側面 h²ab と h²ab、上下の面 h²a²", eq(W1, h**2 * a * b) and eq(W2, h**2 * a * b) and eq(W3, h**2 * a**2))
Ps = sp.Rational(1, 2) * (m0 * wr * dl / 2) * (W1 + W2 + W3)
check("発展5(2) P = ε0ωδE0²a(a+2b)/8", eq(Ps, e0 * wr * dl * E0**2 * a * (a + 2 * b) / 8))
Qs = sp.simplify(wr * Us / Ps)
check("発展5(2) Q = ab/[δ(a+2b)] = 2V/(Sδ)", eq(Qs, a * b / (dl * (a + 2 * b))) and eq(Qs, 2 * a**2 * b / ((2 * a**2 + 4 * a * b) * dl)))
# 熱の式 (1/2)Re Z H_t² を、導体の中の電流の熱を深さで積分して確かめる
sg = 6.0e7
f5 = c / (math.sqrt(2) * 0.30)
d5 = skin(sg, f5)
zz = np.linspace(0, 30 * d5, 300001)
J = (1 - 1j) / d5 * np.exp(-(1 - 1j) * zz / d5)  # H_t = 1 のときの電流密度
heat = np.sum(abs(J) ** 2 / (2 * sg)) * (zz[1] - zz[0])
check("発展5 問題文の熱の式 (1/2)(μ0ωδ/2)H_t²（電流の熱を深さで積分したものと一致）", near(heat, 0.5 * mu0 * 2 * pi * f5 * d5 / 2, 1e-3))


def loss_s(theta, sig, f):
    """真空からよい導体へ、s 偏光が角 θ で当たるときの 1 − |r|²（導体の中の複素数の波数で、屈折も入れて解く）。"""
    w_ = 2 * pi * f
    k0 = w_ / c
    kc2 = k0**2 * (1 + 1j * sig / (eps0 * w_))
    q1, q2 = k0 * math.cos(theta), np.sqrt(kc2 - (k0 * math.sin(theta)) ** 2)
    r = (q1 - q2) / (q1 + q2)
    return 1 - abs(r) ** 2


reZ = mu0 * 2 * pi * f5 * d5 / 2
check("発展5(3) 失う割合 4(Re Z/Z0)cosθ（導体の中の屈折まで入れた値と 0.1% 以内）", all(near(loss_s(q, sg, f5), 4 * reZ / Z0 * math.cos(q), 1e-3) for q in (0, pi / 4, 1.2)))
sx, sz = sp.sin(sp.pi * x / a), sp.sin(sp.pi * z / a)
pw = sum(s1 * s2 * sp.exp(sp.I * sp.pi * (s1 * x + s2 * z) / a) for s1 in (1, -1) for s2 in (1, -1)) / (2 * sp.I) ** 2
check("発展5(3) sin·sin は波数 (±π/a, 0, ±π/a) の4つの平面波の和", eq((sx * sz).rewrite(sp.exp), pw))
rate = math.sqrt(2) * c / 0.30 * loss_s(pi / 4, sg, f5)
check("発展5(3) 1秒あたりに失う割合 2ωδ/a、Q = a/(2δ)、(2) の b → ∞ と一致", near(rate, 2 * 2 * pi * f5 * d5 / 0.30, 1e-3) and eq(sp.limit(Qs, b, sp.oo), a / (2 * dl)))
# 壁のインピーダンスを入れた側面だけの箱の、複素数の角振動数（反射の比を使った定在波の条件）から Q を出す
ze = (1 - 1j) * mu0 * 2 * pi * f5 * d5 / 2 / Z0 / math.sqrt(2)
kx = (pi - 1j * np.log((1 + ze) / (1 - ze))) / 0.30
wc = c * math.sqrt(2) * kx
check("発展5(3) 側面だけの箱の、減りながら振動する角振動数からの Q も a/(2δ)", near(wc.real / (-2 * wc.imag), 0.30 / (2 * d5), 1e-3))
Q5 = 0.30 * 0.20 / (d5 * 0.70)
check("発展5(3) 問題文の f = 7.1×10⁸ Hz、δ ≈ 2.44 μm（与えた f からも同じ）、Q ≈ 3.5×10⁴（δ = 2.44 μm を入れても同じ）", rnd(f5, "7.1e8") and rnd(skin(sg, 7.1e8), "2.44e-6") and rnd(d5, "2.44e-6") and rnd(Q5, "3.5e4") and rnd(0.06 / (2.44e-6 * 0.70), "3.5e4"))
tau = Q5 / (2 * pi * f5)
check("発展5(3) Q/ω ≈ 7.9 μs（約 8 μs）、光が約 2.4 km 進む、約 5600 回の振動", rnd(tau, "7.9e-6") and rnd(tau, "8e-6") and rnd(tau * c / 1e3, "2.4") and near(tau * f5, 5600, 5e-3) and near(3.5e4 / 6.28, 5600, 6e-3))
check("発展5(3) 書いた値 3.5×10⁴/(2π × 7.1×10⁸) を計算しても 7.8〜7.9 μs", 7.8e-6 < 3.5e4 / (2 * pi * 7.1e8) < 7.95e-6)
check("発展5(3) δ は a、b の10万分の1ほど", 0.5e-5 < d5 / 0.30 < 1.5e-5 and 0.5e-5 < d5 / 0.20 < 1.5e-5)
check("発展5 確かめ：b → 0 で Q → b/δ", eq(sp.limit(Qs / b, b, 0), 1 / dl))
check("発展5 誤り1：B も cosωt なら U = (1/4)ε0E0²a²b cos²ωt", eq(UE + UB.subs(sp.sin(wr * t), sp.cos(wr * t)), e0 * E0**2 * a**2 * b / 4 * sp.cos(wr * t) ** 2))
check("発展5 誤り2：上下の面を忘れると Q = a/(2δ) ≈ 6.1×10⁴", eq(sp.simplify(wr * Us / (sp.Rational(1, 2) * (m0 * wr * dl / 2) * (W1 + W2))), a / (2 * dl)) and rnd(0.30 / (2 * d5), "6.1e4"))
check("発展5 誤り3：1組の壁に c/a 回なら Q = a/(2√2δ)、b ≫ a の a/(2δ) の約 0.71 倍", near(2 * pi * f5 / (2 * c / 0.30 * 4 * reZ / Z0 / math.sqrt(2)), 0.30 / (2 * math.sqrt(2) * d5), 1e-9) and rnd(1 / math.sqrt(2), "0.71"))

# ══ 総合1　波長 3 cm の電波で、光学の実験をやり直す ═══════════════════
l0 = c / 10.0e9
aw, bw = 2.50e-2, 1.00e-2
fc = lambda m, p_: c / 2 * math.hypot(m / aw, p_ / bw)  # noqa: E731
allf = sorted((fc(m, p_), m, p_) for m in range(5) for p_ in range(4) if m + p_ > 0)
check("総合1(1) λ0 = 3.00 cm、遮断振動数は低い順に 6.0（TE10）、12（TE20）、15（TE01）GHz。TM 波（m, p ≧ 1）は 15 GHz より上", near(l0, 3.00e-2, 1e-12) and [q[1:] for q in allf[:3]] == [(1, 0), (2, 0), (0, 1)] and near(allf[0][0], 6.0e9, 1e-12) and near(allf[1][0], 12e9, 1e-12) and near(allf[2][0], 15e9, 1e-12) and fc(1, 1) > 15e9 and allf[1][0] > 10e9)
only10 = lambda a_: [(m, p_) for m in range(6) for p_ in range(4) if m + p_ > 0 and c / 2 * math.hypot(m / a_, p_ / bw) < 10.0e9] == [(1, 0)]  # noqa: E731
check("総合1(1) 10.0 GHz で TE10 波だけが進めるのは、a が 1.50 cm と 3.00 cm のあいだのとき（a を走査）。群速度 0.80c は a = 2.50 cm", all(only10(a_) == (1.50e-2 < a_ < 3.00e-2) for a_ in np.arange(1.0e-2, 4.0e-2, 0.0123e-2)) and near(c / (2 * 10.0e9 * math.sqrt(1 - 0.80**2)), 2.50e-2, 1e-12))
kz = math.sqrt((2 * pi / l0) ** 2 - (pi / aw) ** 2)
dw_ = 1e3
kz2 = math.sqrt(((2 * pi * 10e9 + dw_) / c) ** 2 - (pi / aw) ** 2)
check("総合1(1) ck_z/ω = 0.80、管の中の波長 3.75 cm、群速度 0.80c（dω/dk_z を数値で微分）", near(kz * l0 / (2 * pi), 0.80, 1e-12) and near(2 * pi / kz, 3.75e-2, 1e-12) and near(dw_ / (kz2 - kz) / c, 0.80, 1e-4))
dal = skin(3.8e7, 10e9)
check("総合1(2) アルミニウム（3.8×10⁷ S/m）の δ = 0.82 μm、失う割合 4πδ/λ0 ≈ 3.4×10⁻⁴（導体の中の波を直接解いた値とも一致）、約 0.03%", rnd(dal * 1e6, "0.82") and rnd(4 * pi * 0.82e-6 / l0, "3.4e-4") and rnd(loss_s(0, 3.8e7, 10e9), "3.4e-4") and rnd(3.4e-4 * 100, "0.03") and near(4 * (mu0 * 2 * pi * 10e9 * dal / 2) / Z0, 4 * pi * dal / l0, 1e-12))
xx = (np.arange(6000) + 0.5) / 6000 * 0.12 - 0.06


def far_amp(st, dist):
    """幅 12 cm のすき間の各点から、距離 dist の点までの道のりを直接計算して足した強度（まん中との比）。"""
    f = lambda s: abs(np.sum(np.exp(2j * pi / l0 * np.sqrt((dist * s - xx) ** 2 + dist**2 * (1 - s**2))))) ** 2  # noqa: E731
    return f(st) / f(0.0)


check("総合1(3) a²/λ0 = 0.48 m（5.0 m の約10分の1）、sinθ = 1/4、14.5°、5.0 m 先で約 1.3 m", near(0.12**2 / l0, 0.48, 1e-12) and near(l0 / 0.12, 0.25, 1e-12) and rnd(math.asin(0.25) * DEG, "14.5") and rnd(5.0 * math.tan(math.asin(0.25)), "1.3"))
check("総合1(3) 5.0 m の点までの道のりを直接足しても、sinθ = 1/4 の強度はまん中の 1% 以下", far_amp(0.25, 5.0) < 0.01)


def grating(st, lam_, N=10, d=0.06):
    return abs(np.sum(np.exp(2j * pi * d * np.arange(N) * st / lam_))) ** 2 / N**2


l12 = c / 12.0e9
gs = np.linspace(0, 0.7, 70001)
G10 = np.array([grating(s, l0) for s in gs[::10]])
G12 = np.array([grating(s, l12) for s in gs[::10]])
g10 = gs[::10]
check("総合1(4) 10 GHz の主な明るい線 0, 1/2、となりの0は 0.45 と 0.55（1次の線とのあいだに0はない）", near(grating(0.5, l0), 1, 1e-9) and grating(0.45, l0) < 1e-20 and grating(0.55, l0) < 1e-20 and G10[(g10 > 0.4502) & (g10 < 0.5498)].min() > 1e-7 and np.all(G10[(g10 > 0.051) & (g10 < 0.449)] < 0.06))
check("総合1(4) 12 GHz：波長 2.50 cm、1次の線 0.417（24.6°）、両どなりの0は 0.375 と 0.458（ずれ 0.042）、0.50 から見て 0.45 より遠い", near(l12, 2.50e-2, 1e-12) and rnd(l12 / 0.06, "0.417") and rnd(math.asin(l12 / 0.06) * DEG, "24.6") and rnd(l12 / 0.6, "0.042") and rnd(l12 / 0.06 - l12 / 0.6, "0.375") and rnd(l12 / 0.06 + l12 / 0.6, "0.458") and l12 / 0.06 < 0.45)
fig = lambda s, r: 1.0 if abs(math.sin(pi * s / r)) < 1e-6 else (math.sin(10 * pi * s / r) / (10 * math.sin(pi * s / r))) ** 2  # noqa: E731
check("総合1(4) 図2 の式が、10本の波の和と一致。2つの山のあいだに谷がある", all(near(fig(s, 0.5), grating(s, l0), 1e-6, 1e-9) and near(fig(s, 5 / 12), grating(s, l12), 1e-6, 1e-9) for s in np.linspace(0.003, 0.7, 97)) and (G10 + G12)[(g10 > 0.42) & (g10 < 0.5)].min() < 0.5)


def slab_r(n, d, lam_):
    """屈折率 n、厚さ d の板に垂直に当たる波の反射の比（板の中の2つの波を入れて直接解く）。"""
    k0 = 2 * pi / lam_
    e = np.exp(1j * n * k0 * d)
    A = np.array([[-1, 1, 1, 0], [1, n, -n, 0], [0, e, 1 / e, -1], [0, n * e, -n / e, -1]], dtype=complex)
    return np.linalg.solve(A, np.array([1, 1, 0, 0], dtype=complex))[0]


ds_ = np.linspace(0, 1.0e-2, 201)
rs_ = [abs(slab_r(1.5, q, l0)) for q in ds_]
check("総合1(5) 位相の差：1.00 cm で π、0.50 cm で 0。板の中の波まで解くと、1.00 cm で反射0、0.50 cm で最大", near(2 * pi * 2 * 1.5 * 1.0e-2 / l0 - pi, pi, 1e-12) and abs(2 * pi * 2 * 1.5 * 0.5e-2 / l0 - pi) < 1e-12 and rs_[-1] < 1e-12 and ds_[int(np.argmax(rs_))] == 0.5e-2 and near(l0 / 1.5, 2.00e-2, 1e-12))


def rp(n, th_):
    ct = math.sqrt(1 - (math.sin(th_) / n) ** 2)
    return (n * math.cos(th_) - ct) / (n * math.cos(th_) + ct)


nl, nh = math.tan(56 / DEG), math.tan(57 / DEG)
check("総合1(6) tan 56° = 1.483、tan 57° = 1.540、その屈折率で p 偏光の反射が消える。範囲は 1.48〜1.54", rnd(nl, "1.483") and rnd(nh, "1.540") and abs(rp(nl, 56 / DEG)) < 1e-12 and abs(rp(nh, 57 / DEG)) < 1e-12 and 1.48 < nl and nh < 1.54 and nl < 1.50 < nh)
kp = 2 * pi / l0 * math.sqrt(1.5**2 * 0.5 - 1)
check("総合1(7) 問題文の値：1.50 sin45° > 1 で全反射、1/κ = √2λ0/π ≈ 1.35 cm", 1.5 * math.sqrt(0.5) > 1 and near(1 / kp, math.sqrt(2) * l0 / pi, 1e-12) and rnd(1e2 / kp, "1.35"))
dh = 1.35e-2
check("総合1(7) 与えた T の式は境界条件を直接解いたものと一致、sinh 1 ≈ 1.175、1 + (25/9)1.175² ≈ 4.84、d = 1.35 cm で T ≈ 0.21、(1/e)² ≈ 0.14", near(1 / (1 + 25 / 9 * math.sinh(kp * 0.009) ** 2), abs(gap(1.5, pi / 4, 0.009 / l0)[1]) ** 2, 1e-9) and rnd(math.sinh(1), "1.175") and rnd(1 + 25 / 9 * 1.175**2, "4.84") and rnd(1 / 4.84, "0.21") and rnd(abs(gap(1.5, pi / 4, dh / l0)[1]) ** 2, "0.21") and rnd(math.exp(-2), "0.14"))
# (8) 縮めた場：ある E_y(z, t)、B_x(z, t)、ε(z) を縮めて、方程式の左辺と右辺の差がもとの s 倍になることを見る
S = sp.symbols("s", positive=True)
Eq1 = lambda E, B: sp.diff(E, z) - sp.diff(B, t)  # noqa: E731  −∂E_y/∂z = −∂B_x/∂t
Eq2 = lambda E, B, ep: sp.diff(B, z) / m0 - ep * sp.diff(E, t)  # noqa: E731  ∂H_x/∂z = ε∂E_y/∂t
X, Y = sp.symbols("X Y")
Fn = sp.sin(X) * sp.exp(-Y) + X**2 * Y
Gn = sp.cos(X * Y) + X * Y**2
epn = 2 + sp.sin(X)
lhs1 = Eq1(Fn.subs({X: S * z, Y: S * t}), Gn.subs({X: S * z, Y: S * t}))
rhs1 = S * (sp.diff(Fn, X) - sp.diff(Gn, Y)).subs({X: S * z, Y: S * t})
lhs2 = Eq2(Fn.subs({X: S * z, Y: S * t}), Gn.subs({X: S * z, Y: S * t}), epn.subs(X, S * z))
rhs2 = S * (sp.diff(Gn, X) / m0 - epn * sp.diff(Fn, Y)).subs({X: S * z, Y: S * t})
check("総合1(8) 縮めた場を入れると、方程式の両辺の差が、もとの差の s 倍になる（もとが0なら0）", eq(lhs1, rhs1) and eq(lhs2, rhs2))
sv = l0 / 600e-9
check("総合1(8) s = 5.0×10⁴、12 cm → 2.4 μm、6.0 cm → 1.2 μm、1.00 cm → 0.20 μm、0.50 cm → 0.10 μm、1.35 cm → 0.27 μm", near(sv, 5.0e4, 1e-12) and near(0.12 / sv, 2.4e-6, 1e-12) and near(0.06 / sv, 1.2e-6, 1e-12) and near(0.01 / sv, 0.20e-6, 1e-12) and near(0.005 / sv, 0.10e-6, 1e-12) and near(0.0135 / sv, 0.27e-6, 1e-12))
check("総合1(8) 縮めた寸法を 600 nm の光で計算しても、同じ向き・割合（0.25、0.5、反射0、T ≈ 0.21）", near(600e-9 / 2.4e-6, 0.25, 1e-12) and near(600e-9 / 1.2e-6, 0.5, 1e-12) and abs(slab_r(1.5, 0.20e-6, 600e-9)) < 1e-9 and rnd(abs(gap(1.5, pi / 4, dh / sv / 600e-9)[1]) ** 2, "0.21"))
kw = lambda sig, om: np.sqrt(mu0 * om**2 * (eps0 + 1j * sig / om))  # noqa: E731
om = 2 * pi * 10e9
check("総合1(8) 金属では、σ も s 倍にしたときだけ波数が s 倍になる", abs(kw(3.8e7 * sv, sv * om) / kw(3.8e7, om) - sv) < 1e-6 * sv and abs(kw(3.8e7, sv * om) / kw(3.8e7, om)) < 0.01 * sv)
ra = (4 * pi * skin(3.8e7, 10e9 * sv) / 600e-9) / (4 * pi * dal / l0)
check("総合1(8) 同じ σ なら割合は √s ≈ 220 倍、0.03% → 8% ほど", near(ra, math.sqrt(sv), 1e-9) and rnd(ra / 10, "22") and rnd(4 * pi * skin(3.8e7, 10e9 * sv) / 600e-9 * 100, "8"))
check("総合1 確かめ：位相速度 3.75×10⁸ × 群速度 2.40×10⁸ = 9.0×10¹⁶ = c²", near(3.75e-2 * 1.00e10, 3.75e8, 1e-12) and near(3.75e8 * 2.40e8, c**2, 1e-12))
check("総合1 誤り1：向きの反転を忘れると、厚さ → 0 で2つの反射が同じ位相になる（正しくは反射 → 0）", abs(slab_r(1.5, 1e-9, l0)) < 1e-6)
check("総合1 誤り2：格子の幅 60 cm では W²/λ0 = 12 m > 5.0 m", near(0.60**2 / l0, 12, 1e-12))
check("総合1 もう一歩：1/(σμ0c) は長さ（アルミニウムで約 7×10⁻¹¹ m）", 6e-11 < 1 / (3.8e7 * Z0) < 8e-11)

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
