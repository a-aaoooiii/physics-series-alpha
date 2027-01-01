#!/usr/bin/env python3
"""問題集 第6巻「惑星の軌道」発展1〜5・総合1〜2 の検算（丙）。
問題文で与えた値と答え、解説の途中の結果、確かめ・よくある誤り・もう一歩・図の中の数値を、解説の式をなぞらずに確かめる。
式は SymPy、運動は小さな時間の刻みで追う計算（scipy の solve_ivp）、図形は数値の探索で、できるだけ別の道から見る。
≈ の値は、丸める前の値を四捨五入して比べる（sig：有効数字、dec：小数の桁）。
使い方: python3 -B ja/problems/p06/checks/check_p06_hatten.py   （各行が OK なら合格）"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq, minimize_scalar

pi = math.pi
bad = 0


def check(name, *conds):
    global bad
    good = all(bool(c) for c in conds)
    bad += not good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, rel=1e-9):
    return abs(float(a) - float(b)) <= rel * max(abs(float(b)), 1e-300)


def zero(e):
    return sp.simplify(sp.expand_trig(sp.expand(e))) == 0 or sp.simplify(e) == 0


def sig(x, n):
    """有効数字 n 桁に四捨五入"""
    x = float(x)
    k = n - 1 - math.floor(math.log10(abs(x)))
    return math.floor(abs(x) * 10**k + 0.5 + 1e-12) / 10**k * (1 if x > 0 else -1)


def is_sig(x, v, n):
    return close(sig(x, n), v, 1e-9)


def dec(x, n):
    return math.floor(abs(float(x)) * 10**n + 0.5 + 1e-12) / 10**n * (1 if x >= 0 else -1)


def is_dec(x, v, n):
    return abs(dec(x, n) - v) < 1e-9


def orbit(f, r0, v0, tmax, n=4001, rtol=1e-11):
    """平面の運動。f(r) は 1 kg あたりの力（外向きが正）。"""
    def rhs(t, s):
        r = math.hypot(s[0], s[1])
        a = f(r) / r
        return [s[2], s[3], a * s[0], a * s[1]]
    return solve_ivp(rhs, (0, tmax), [*r0, *v0], method="DOP853", rtol=rtol, atol=1e-13, t_eval=np.linspace(0, tmax, n))


G = 6.67e-11
RE, gE = 6.37e6, 9.8
R, M, m, L, k, c, g = sp.symbols("R M m L k c g", positive=True)
r, u, e, d = sp.symbols("r u e d", positive=True)
ph = sp.symbols("phi", real=True)

# ══ 発展1　いちばん小さな速さで、遠くの街へ ══════════════════════════
B = sp.symbols("beta", positive=True)
Gs = sp.symbols("G", positive=True)
sb, cb = sp.sin(B), sp.cos(B)
a1 = R * (1 + sb) / 2
v02 = Gs * M * (2 / R - 1 / a1)
check("発展1 (1) v0² = 2GM/R − GM/a に a = R(1+sinβ)/2 を入れると (2GM/R) sinβ/(1+sinβ)", zero(v02 - 2 * Gs * M / R * sb / (1 + sb)))


def reach(q, al):
    """GM = R = 1、水平から al の向きに速さ² = q で打ち出したとき、落ちるまでの中心角（運動の式から）"""
    p = q * math.cos(al)**2
    E = q / 2 - 1
    ee = math.sqrt(max(0.0, 1 + 2 * E * p))
    if ee < 1e-12:
        return 2 * pi
    return 2 * (pi - math.acos(max(-1.0, min(1.0, (p - 1) / ee))))


good, good2 = True, True
for be in (0.15, 0.5, pi / 6, 0.9, 1.3):
    q = 2 * math.sin(be) / (1 + math.sin(be))
    al = np.linspace(0.0005, pi / 2 - 0.0005, 20001)
    far = [reach(q, x) for x in al]
    i = int(np.argmax(far))
    good &= abs(far[i] - 2 * be) < 1e-6 and abs(al[i] - (pi / 4 - be / 2)) < 1e-3
    good2 &= max(reach(0.98 * q, x) for x in al) < 2 * be
check("発展1 (1)(2) 向きを全部試すと、その速さで届くいちばん遠い点が中心角 2β、向きは水平から 45° − β/2", good)
check("発展1 (1) それより遅いと、どの向きでも 2β まで届かない", good2)
s1 = orbit(lambda q: -1 / q**2, (0, 1), (math.sqrt(2 / 3) * math.cos(pi / 6), math.sqrt(2 / 3) * math.sin(pi / 6)), 2.4, 24001)
rr1 = np.hypot(s1.y[0], s1.y[1])
i1 = next(i for i in range(10, len(rr1)) if rr1[i] <= 1)
check("発展1 (2) β = 30° の運動を追うと、中心角 60° のところに落ち、最高点は 1.183R。途中は地球の外",
      abs(math.degrees(math.atan2(s1.y[0][i1], s1.y[1][i1])) - 60) < 0.02, abs(rr1.max() - 1.1830) < 1e-4, rr1[1:i1 - 1].min() > 1)
ae = R * cb / 2
check("発展1 (2) (ae)²/a = R(1−sinβ)/2、p = R sinβ", zero(ae**2 / a1 - R * (1 - sb) / 2), zero(a1 - ae**2 / a1 - R * sb))
check("発展1 (2) cos²α = (1+sinβ)/2 で、α = 45° − β/2 と一致（cos 2α = sinβ）",
      zero(Gs * M * sb / (R * v02) - (1 + sb) / 2), zero(sp.cos(sp.pi / 2 - B) - sb))
H1 = R / 2 * (sb + cb - 1)
check("発展1 (2) H = a(1+e) − R = R(sinβ+cosβ−1)/2", zero(a1 + ae - R - H1))
v30 = 11.2 / math.sqrt(3)
h30 = (0.5 + math.cos(pi / 6) - 1) / 2
check("発展1 (2) β = 30°：v0 = v_esc/√3 ≈ 6.5 km/s（1.73 で割っても同じ）、α = 30°、H ≈ 0.183R ≈ 1.2×10⁶ m",
      is_sig(v30, 6.5, 2), is_sig(11.2 / 1.73, 6.5, 2), 45 - 30 / 2 == 30, is_dec(h30, 0.183, 3), is_sig(h30 * RE, 1.2e6, 2), is_dec((0.5 + 0.865 - 1) / 2, 0.183, 3))
check("発展1 (2) 与えた値：√3 ≈ 1.73、地球の脱出速度 √(2gR) ≈ 11.2 km/s", is_dec(math.sqrt(3), 1.73, 2), is_sig(math.sqrt(2 * gE * RE), 1.12e4, 3))
D = 2 * R * B
check("発展1 (3) β → 0：v0²/(gD) → 1、H/(D/4) → 1、α → 45°",
      sp.limit(v02 / (Gs * M / R**2 * D), B, 0) == 1, sp.limit(H1 / (D / 4), B, 0) == 1)
th = sp.symbols("theta", positive=True)
flat = min((lambda x: x)(1 / math.sin(2 * x)) for x in np.linspace(0.01, pi / 2 - 0.01, 9999))
check("発展1 (3) 平らな地面：v² = gD/sin2α は 45° で最小の gD、高さ D tan45°/4 = D/4", abs(flat - 1) < 1e-6, close(math.tan(pi / 4) / 4, 0.25))
check("発展1 (3) β = 90°：a = R、e = 0、v0² = GM/R（v_esc/√2）、H = 0",
      zero(a1.subs(B, sp.pi / 2) - R), zero(ae.subs(B, sp.pi / 2)), zero(v02.subs(B, sp.pi / 2) - Gs * M / R), zero(H1.subs(B, sp.pi / 2)))
bm = minimize_scalar(lambda x: -(math.sin(x) + math.cos(x) - 1) / 2, bounds=(0, pi / 2), method="bounded", options={"xatol": 1e-10}).x
check("発展1 (3) H が最大なのは β = 45°、R(√2−1)/2 ≈ 0.21R、約 1300 km",
      abs(math.degrees(bm) - 45) < 1e-3, is_dec((math.sqrt(2) - 1) / 2, 0.21, 2), is_sig((math.sqrt(2) - 1) / 2 * RE / 1e3, 1300, 2),
      zero(sb + cb - sp.sqrt(2) * sp.sin(B + sp.pi / 4)))
ratio = lambda x: math.sin(x) / (1 + math.sin(x))
xs = np.linspace(0, pi / 2, 1001)
check("発展1 確かめ（極限）sinβ/(1+sinβ) は増え続け、最大は 1/2", all(ratio(p) < ratio(q) for p, q in zip(xs[:-1], xs[1:-1])), close(ratio(pi / 2), 0.5))
vt = math.cos(pi / 6) / (1 + h30)
check("発展1 確かめ（数値）最高点の速さ：角運動量から 0.732 v0 ≈ 0.423 v_esc、エネルギーから √(0.333 − 0.155) ≈ 0.42",
      is_dec(1 + h30, 1.183, 3), is_dec(vt, 0.732, 3), is_dec(vt / math.sqrt(3), 0.423, 3), is_dec(1 - 1 / (1 + h30), 0.155, 3),
      close(math.sqrt(1 / 3 - (1 - 1 / (1 + h30))), vt / math.sqrt(3), 1e-9), is_dec(math.sqrt(0.333 - 0.155), 0.42, 2))
q45 = brentq(lambda q: reach(q, pi / 4) - pi / 3, 0.5, 0.95)
check("発展1 誤り1：β = 30° に 45° で届かせる速さは 0.605 v_esc ≈ 6.8 km/s（最小の 6.5 より大きい）",
      is_dec(math.sqrt(q45 / 2), 0.605, 3), is_sig(math.sqrt(q45 / 2) * 11.2, 6.8, 2), close(q45, math.sqrt(3) - 1, 1e-6))
r45 = [reach(q, pi / 4) for q in np.linspace(0.05, 1.9999, 2000)]
check("発展1 誤り1：45° では、脱出速度より遅いかぎり中心角 180° の手前に落ちる（速さとともに 180° に近づく）",
      max(r45) < pi, max(r45) > pi - 1e-3, all(p < q for p, q in zip(r45[:-1], r45[1:])))
check("発展1 誤り2：ae = R cosβ とすると、近点 a − ae = 0.75R − 0.87R で負", close(0.75, (1 + 0.5) / 2), is_dec(math.cos(pi / 6), 0.87, 2))
D30 = RE * pi / 3
check("発展1 誤り3：平らな式では D ≈ 6.7×10⁶ m、v0 ≈ 8.1 km/s で、円軌道の約 7.9 km/s をこえる",
      is_sig(D30, 6.7e6, 2), is_sig(math.sqrt(gE * D30), 8.1e3, 2), is_sig(math.sqrt(gE * RE), 7.9e3, 2))
al = np.linspace(0.001, pi / 2 - 0.001, 40001)
qh = 1.03 * 2 / 3
fr = np.array([reach(qh, x) - pi / 3 for x in al])
check("発展1 もう一歩：最小より少し速いと、同じ街に届く向きが2つある（低い道と高い道）。平らな地面では 30° と 60°",
      int(np.sum(np.diff(np.sign(fr)) != 0)) == 2, close(math.sin(2 * pi / 6), math.sin(2 * pi / 3)))
be = math.radians(35)
rr = lambda q: math.sin(be) / (1 - math.cos(be) / (1 + math.sin(be)) * math.cos(q))
check("発展1 図の曲線 r = R sinβ/(1 − e cos q) は P、Q（q = ±β）で R、真上で a(1+e)",
      close(rr(be), 1), close(rr(0), (1 + math.sin(be) + math.cos(be)) / 2))

# ══ 発展2　星が突然軽くなったら ═══════════════════════════════════
dM = sp.symbols("Delta", positive=True)
Mp = M - dM
v2 = Gs * M / d
eps = v2 / 2 - Gs * Mp / d
check("発展2 (1) 1 kg あたりの全エネルギー G(2ΔM − M)/(2d)、0 になるのは ΔM = M/2", zero(eps - Gs * (2 * dM - M) / (2 * d)), sp.solve(eps, dM) == [M / 2])
check("発展2 (1) v∞² = v²(1 − 2M′/M)、M′ = 3M/8 なら v/2", zero(2 * eps - v2 * (1 - 2 * Mp / M)), close(math.sqrt(1 - 2 * 3 / 8), 0.5))
p2 = d**2 * v2 / (Gs * Mp)
e2 = p2 / d - 1
check("発展2 (2) p = dM/M′、e = ΔM/(M−ΔM)、a = d(M−ΔM)/(M−2ΔM)",
      zero(p2 - d * M / Mp), zero(e2 - dM / Mp), zero(d / (1 - e2) - d * Mp / (M - 2 * dM)))


def two(m1, m2, dm, tmax, n=6001):
    """G = d = 1。星1（質量 m1 → m1 − dm）と星2 を直接追う。重心が止まった円軌道から始める"""
    MM = m1 + m2
    v = math.sqrt(MM)
    a, b = m1 - dm, m2

    def rhs(t, s):
        x = s[:2] - s[2:4]
        q = np.linalg.norm(x)
        return np.concatenate([s[4:6], s[6:8], -b * x / q**3, a * x / q**3])
    y0 = [m2 / MM, 0, -m1 / MM, 0, 0, m2 / MM * v, 0, -m1 / MM * v]
    z = solve_ivp(rhs, (0, tmax), y0, method="DOP853", rtol=1e-11, atol=1e-13, t_eval=np.linspace(0, tmax, n))
    sep = np.hypot(z.y[0] - z.y[2], z.y[1] - z.y[3])
    rel = np.hypot(z.y[4] - z.y[6], z.y[5] - z.y[7])
    V = ((a * z.y[4] + b * z.y[6]) / (a + b), (a * z.y[5] + b * z.y[7]) / (a + b))
    return z, sep, rel, V, v


T0 = 2 * pi / math.sqrt(8)
z2, sep, rel, V, v0 = two(5, 3, 3, 5 * T0)
check("発展2 (2) 5:3:3 を直接追うと、最も離れて 4d、ちょうど5周期分でもとの距離に戻る", close(sep.max(), 4, 1e-6), close(sep[-1], 1, 1e-6), sep.min() > 1 - 1e-9)
check("発展2 (2) e = 3/5、a = 5d/2、(T/T0)² = (125/8)(8/5) = 25", close(3 / 5, 0.6), close(1 / (1 - 0.6), 2.5), close((5 / 2)**3 * 8 / 5, 25), sep[len(sep) // 2] > 3.99)
check("発展2 (3) 残った2つの重心の速度は、星1の速度と逆向きに 9v/40 = 0.225v で、ずっと一定",
      close(-V[1][0], 9 / 40 * v0, 1e-9), close(-V[1][-1], 9 / 40 * v0, 1e-7), abs(V[0][-1]) < 1e-7, close(9 / 40, 0.225), z2.y[5][0] > 0 > V[1][0])
_, sep3, rel3, _, v3 = two(6, 2, 5, 4000)
check("発展2 (1) 残りが 3M/8（6:2:5）では離れていき、遠くの相対の速さは v/2", sep3[-1] > 1000, abs(rel3[-1] / v3 - 0.5) < 2e-3)
ok2 = True
for (x1, x2) in ((5, 3), (7, 1), (4.5, 3.5)):
    for fr_ in (0.48, 0.52):
        _, s_, _, _, _ = two(x1, x2, 8 * fr_, 3000, 3001)
        ok2 &= (s_.max() < 40) == (fr_ < 0.5)
check("発展2 (1) 質量の分け方を変えても、境目は ΔM = M/2", ok2)
rng = np.random.default_rng(6)
u_ = rng.normal(size=(200000, 3))
u_ /= np.linalg.norm(u_, axis=1)[:, None]
sh = np.array([0.55, 0.2, 0.0])
dd = u_ - sh
F = (dd / np.linalg.norm(dd, axis=1)[:, None]**3).mean(0)
check("発展2 (1) 球殻の中のずれた点（星2）で、ガスの引力の和は0（乱数で足す）", np.linalg.norm(F) < 0.02)
check("発展2 確かめ（極限）ΔM → 0 で e → 0、a → d。ΔM → M/2 で e → 1、a → ∞",
      sp.limit(e2, dM, 0) == 0, zero(sp.limit(d / (1 - e2), dM, 0) - d), sp.limit(e2, dM, M / 2) == 1, sp.limit(d / (1 - e2), dM, M / 2, "-") == sp.oo)
check("発展2 確かめ（数値）2×3/8 − 3×5/8 = −9/8、÷5 = −9/40", close(2 * 3 / 8 - 3 * 5 / 8, -9 / 8), close(-9 / 8 / 5, -9 / 40))
check("発展2 誤り1：m1/2 = 2.5 < 3。誤り2：2.5^{3/2} ≈ 3.95", 5 / 2 < 3, is_sig(2.5**1.5, 3.95, 3))


def slow(rate):
    """G = 1。質量の和が 1 から rate でゆっくり減るときの、相対運動の距離 × 質量"""
    def rhs(t, s):
        q = math.hypot(s[0], s[1])
        mu = 1 - rate * t
        return [s[2], s[3], -mu * s[0] / q**3, -mu * s[1] / q**3]
    z = solve_ivp(rhs, (0, 0.4 / rate), [1, 0, 0, 1], method="DOP853", rtol=1e-10, atol=1e-12, t_eval=np.linspace(0, 0.4 / rate, 4001))
    q = np.hypot(z.y[0], z.y[1])
    return q * (1 - rate * z.t)


w_ = slow(2e-4)
check("発展2 もう一歩：ゆっくり軽くなると、距離 × 質量の和 がほぼ一定（1% 以内）", abs(w_ - 1).max() < 0.01)

# ══ 発展3　中心を通る円：軌道の形から、力を読む ════════════════════════
u3 = 1 / (2 * R * sp.cos(ph))
check("発展3 (1) du/dφ = sinφ/(2R cos²φ)、d²u/dφ² + u = 1/(R cos³φ) = 8R²u³",
      zero(sp.diff(u3, ph) - sp.sin(ph) / (2 * R * sp.cos(ph)**2)), zero(sp.diff(u3, ph, 2) + u3 - 1 / (R * sp.cos(ph)**3)), zero(1 / (R * sp.cos(ph)**3) - 8 * R**2 * u3**3),
      zero(sp.diff(u3, ph, 2) - (sp.cos(ph)**2 + 2 * sp.sin(ph)**2) / (2 * R * sp.cos(ph)**3)))
f3 = -8 * R**2 * L**2 / (m * r**5)
s3 = orbit(lambda q: -8 / q**5, (2, 0), (0, 0.5), 0.999 * pi, 40001)
x3 = np.hypot(s3.y[0] - 1, s3.y[1])
q3 = np.hypot(s3.y[0], s3.y[1])
check("発展3 (1)(2) f = −8R²L²/(mr⁵) で追うと、(R, 0) を中心とする半径 R の円の上を動き、時刻 πmR²/L の直前に O のすぐ近く",
      np.max(np.abs(x3 - 1)) < 1e-4, q3[-1] < 0.27, np.all(np.diff(q3) < 1e-12))
U3 = -2 * R**2 * L**2 / (m * r**4)
check("発展3 (2) −dU/dr = f、遠くで0。A での運動エネルギーと U は ±L²/(8mR²) で、E = 0",
      zero(-sp.diff(U3, r) - f3), sp.limit(U3, r, sp.oo) == 0, zero(m * (L / (2 * m * R))**2 / 2 - L**2 / (8 * m * R**2)), zero(U3.subs(r, 2 * R) + L**2 / (8 * m * R**2)))
vv3 = np.hypot(s3.y[2], s3.y[3])
check("発展3 (2) 速さは 2RL/(mr²)（運動を追った値とも一致）", np.max(np.abs(vv3 * q3**2 / 2 - 1)) < 1e-6)
check("発展3 (2) 時間の積分 (m/L)∫(2R cosφ)² dφ = πmR²/L", zero(sp.integrate(m / L * (2 * R * sp.cos(ph))**2, (ph, 0, sp.pi / 2)) - sp.pi * m * R**2 / L))
Ue3 = U3 + L**2 / (2 * m * r**2)
rc = 2 * sp.sqrt(2) * R
check("発展3 (3) U_eff = L²(r² − 4R²)/(2mr⁴)、傾きは L²(8R² − r²)/(mr⁵)、2階微分は L²(3r² − 40R²)/(mr⁶)",
      zero(Ue3 - L**2 * (r**2 - 4 * R**2) / (2 * m * r**4)), zero(sp.diff(Ue3, r) - L**2 * (8 * R**2 - r**2) / (m * r**5)),
      zero(sp.diff(Ue3, r, 2) - L**2 * (3 * r**2 - 40 * R**2) / (m * r**6)))
check("発展3 (3) 円軌道の半径 2√2R、山の高さ L²/(32mR²)、2階微分は負（不安定）、3×8 − 40 = −16",
      sp.solve(sp.diff(Ue3, r), r) == [rc], zero(Ue3.subs(r, rc) - L**2 / (32 * m * R**2)), sp.simplify(sp.diff(Ue3, r, 2).subs(r, rc)).is_negative, 3 * 8 - 40 == -16)
ue = lambda q: (q * q - 4) / (2 * q**4)
check("発展3 (3) U_eff は r < 2R で負、r > 2R で正。r → 0 で −∞、r → ∞ で +0",
      all(ue(q) < 0 for q in np.linspace(0.05, 1.999, 300)), all(ue(q) > 0 for q in np.geomspace(2.001, 1e4, 300)), sp.limit(Ue3.subs({R: 1, L: 1, m: 1}), r, 0, "+") == -sp.oo)
outs = [np.hypot(*orbit(lambda q: -8 / q**5, (q0, 0), (0, 1 / q0), 400, 4001, 1e-10).y[:2]) for q0 in (2.80, 2.86)]
check("発展3 (3) 円軌道から少し内側・外側にずらすと、どちらも離れていく", outs[0].min() < 2.0 or len(outs[0]) < 4001, outs[1].max() > 5)
check("発展3 確かめ：半円の面積 ÷ 面積速度 = πmR²/L。A での力 L²/(4mR³) は mv²/R と一致。回る成分と速さの比は r/(2R)",
      zero((sp.pi * R**2 / 2) / (L / (2 * m)) - sp.pi * m * R**2 / L), zero(-f3.subs(r, 2 * R) - L**2 / (4 * m * R**3)), zero(m * (L / (2 * m * R))**2 / R - L**2 / (4 * m * R**3)),
      zero((L / (m * r)) / (2 * R * L / (m * r**2)) - r / (2 * R)))
check("発展3 誤り1：円の中心を向く成分 f cosφ = mv²/R は、どの点でも成り立つ（A 以外では力の向きが違う）",
      zero(-f3 * r / (2 * R) - m * (2 * R * L / (m * r**2))**2 / R))
check("発展3 誤り2：速さを L/(mr) だけにすると、r = R で L²/(2mR²) − 2L²/(mR²) = −3L²/(2mR²)", zero(Ue3.subs(r, R) + 3 * L**2 / (2 * m * R**2)))
check("発展3 誤り3：r = 2R での U_eff の傾きは L²/(8mR³)（0 でない）", zero(sp.diff(Ue3, r).subs(r, 2 * R) - L**2 / (8 * m * R**3)))
E0 = 1 / 64
q0 = 30.0
vr0 = -math.sqrt(2 * (E0 - ue(q0)))
so = orbit(lambda q: -8 / q**5, (q0, 0), (vr0, 1 / q0), 600, 6001)
qo = np.hypot(so.y[0], so.y[1])
check("発展3 もう一歩：0 < E < 山の高さ で遠くから来た物体は、山の外側（r > 2√2R）で折り返して去る", qo.min() > 2 * math.sqrt(2), qo[-1] > 50)

# ══ 発展4　速度の矢印の先が描く円 ══════════════════════════════════
q4 = sp.symbols("w", positive=True)  # |w|
kL = k / L
er = sp.Matrix([sp.cos(ph), sp.sin(ph)])
ep = sp.Matrix([-sp.sin(ph), sp.cos(ph)])
check("発展4 (1) de_φ/dφ = −e_r、だから d/dφ[(k/L)e_φ] = −(k/L)e_r", all(zero(x) for x in sp.diff(ep, ph) + er))
w4 = sp.Matrix([0, q4])
rinv = (m / L) * (kL + w4.dot(ep))
check("発展4 (2) L/(mr) = k/L + |w|cosφ から r = p/(1 + e cosφ)、p = L²/(mk)、e = L|w|/k",
      zero(1 / rinv - (L**2 / (m * k)) / (1 + L * q4 / k * sp.cos(ph))))
vv = kL * ep + w4
E4 = m * vv.dot(vv) / 2 - k * rinv
check("発展4 (3) 全エネルギー (m/2){|w|² − (k/L)²}（φ によらない）。本編の mk²(e²−1)/(2L²) とも一致",
      zero(E4 - m * (q4**2 - kL**2) / 2), zero((m * (q4**2 - kL**2) / 2).subs(q4, e * k / L) - m * k**2 * (e**2 - 1) / (2 * L**2)))
okc = True
for ee in (0.0, 0.6, 1.0, 1.25):  # k = m = L = 1 → p = 1
    s4 = orbit(lambda q: -1 / q**2, (1 / (1 + ee), 0), (0, 1 + ee), 40, 4001)
    okc &= np.max(np.abs(np.hypot(s4.y[2], s4.y[3] - ee) - 1)) < 1e-7
check("発展4 (1)(3) e = 0、0.6、1、1.25 の運動を追うと、速度の先は中心 (0, e)・半径 1（k/L 単位）の円の上", okc)
sf = orbit(lambda q: -1 / q**2, (1 / 2.25, 0), (0, 2.25), 3e5, 21)
vf = math.hypot(sf.y[2, -1], sf.y[3, -1])
check("発展4 (3) e = 1.25 の遠くでの速さは 0.75 k/L。√(1.25² − 1) = √0.5625 = 0.75", abs(vf - 0.75) < 1e-4, close(1.25**2 - 1, 0.5625), close(math.sqrt(0.5625), 0.75))
lim = math.acos(-0.8)
T4 = (-math.sin(lim), 1.25 + math.cos(lim))
check("発展4 図2：e = 1.25 の端の点は (∓0.6, 0.45)。O′ からの長さ 0.75、半径と垂直。左が去るとき",
      close(T4[0], -0.6), close(T4[1], 0.45), close(math.hypot(*T4), 0.75), abs(T4[0] * T4[0] + T4[1] * (T4[1] - 1.25)) < 1e-12, sf.y[2, -1] < 0)
check("発展4 確かめ：e = 0.6 の近点 1.6、遠点 0.4（k/L 単位）。速さ × 距離はどちらも (k/L)p = L/m。円軌道の速さ L/(mp) = k/L",
      close(1.6 * (1 / 1.6), 0.4 * (1 / 0.4)), zero(kL * L**2 / (m * k) - L / m), zero(L / (m * (L**2 / (m * k))) - kL))
wx = sp.Matrix([q4, 0])
check("発展4 誤り2：w を x 軸の向きにとると L/(mr) に −|w| sinφ が出て、r の最小は φ = −90°", zero(wx.dot(ep) + q4 * sp.sin(ph)), math.sin(-pi / 2) == -1)
check("発展4 誤り3：e = 1.25、φ = 180° では 1 − 1.25 = −0.25（r が負）。誤り1：−(k/L)e_φ では rφ′ < 0", close(1 + 1.25 * math.cos(pi), -0.25))
t4 = np.linspace(0, 2 * pi, 400)
check("発展4 もう一歩：距離に比例する引力では、速度 (−a sin t, b cos t) の先は O′ を中心とする楕円", np.max(np.abs((2 * np.sin(t4) / 2)**2 + np.cos(t4)**2 - 1)) < 1e-12)

# ══ 発展5　最後まで解ける、花びらの軌道 ═════════════════════════════
nu = sp.sqrt(1 - m * c / L**2)
p5 = (L**2 - m * c) / (m * k)
u5 = (1 + e * sp.cos(nu * ph)) / p5
check("発展5 (1) u = (1 + e cos νφ)/p は −(L²u²/m)(u″ + u) = −ku² − cu³ を満たす。p = ν²L²/(mk)",
      zero(-(L**2 / m) * (sp.diff(u5, ph, 2) + u5) + k + c * u5), zero(nu**2 * L**2 / (m * k) - p5))
x5 = sp.symbols("x", positive=True)
check("発展5 (2) x = mc/L² が小さいとき Δ = 2π(1/ν − 1) ≈ πx", sp.series(2 * sp.pi * (1 / sp.sqrt(1 - x5) - 1), x5, 0, 2).removeO() == sp.pi * x5)
Ue5 = -k / r - c / (2 * r**2) + L**2 / (2 * m * r**2)
check("発展5 (2) −d/dr(−k/r − c/(2r²)) は力。円軌道の半径は p、U_eff″(r0) = k/r0³、ω_r²/ω_φ² = ν²",
      zero(-sp.diff(-k / r - c / (2 * r**2), r) + k / r**2 + c / r**3), zero(sp.diff(Ue5, r).subs(r, p5)), zero(sp.diff(Ue5, r, 2).subs(r, p5) - k / p5**3),
      zero((k / (m * p5**3)) / (L / (m * p5**2))**2 - nu**2))


def petals(cc_L2, ee, tmax, n=200001):
    """k = m = 1、p = 1。L² = 1/ν²。近点から出発し、近点の角と時刻の並びを返す"""
    n2 = 1 - cc_L2
    L2 = 1 / n2
    cc = cc_L2 * L2
    z = orbit(lambda q: -1 / q**2 - cc / q**3, (1 / (1 + ee), 0), (0, math.sqrt(L2) * (1 + ee)), tmax, n)
    q = np.hypot(z.y[0], z.y[1])
    f = np.unwrap(np.arctan2(z.y[1], z.y[0]))
    out = []
    for i in range(1, len(q) - 1):
        if q[i] < q[i - 1] and q[i] <= q[i + 1]:
            h = z.t[1] - z.t[0]
            s = 0.5 * (q[i - 1] - q[i + 1]) / (q[i - 1] - 2 * q[i] + q[i + 1])
            out.append((np.interp(z.t[i] + s * h, z.t, f), z.t[i] + s * h))
    return out, q


pt, q5 = petals(9 / 25, 0.5, 45)
a5 = 1 / (1 - 0.25)
check("発展5 (3) mc/L² = 9/25、e = 1/2 の運動を追うと、近点は 450° ごと、4回で 1800° = 5周",
      abs(math.degrees(pt[0][0]) - 450) < 1e-2, abs(math.degrees(pt[3][0]) - 1800) < 2e-2, 1800 == 5 * 360, close(math.sqrt(16 / 25), 4 / 5))
check("発展5 (3) 近点から近点までの時間は 2π√(ma³/k)（a は近点と遠点の平均、p/(1−e²)）。距離は 2p/3 と 2p のあいだ",
      close(pt[0][1], 2 * pi * a5**1.5, 1e-6), close((2 / 3 + 2) / 2, a5), abs(q5.min() - 2 / 3) < 1e-6, abs(q5.max() - 2) < 1e-6)
okt = True
for cl in (0.0, 0.2, 0.6):
    pp, _ = petals(cl, 0.5, 20)
    okt &= close(pp[0][1], 2 * pi * a5**1.5, 1e-5) and abs(pp[0][0] - 2 * pi / math.sqrt(1 - cl)) < 1e-4
check("発展5 (3) c を変えても、a が同じなら時間は同じ。回る角だけが 2π/ν に変わる", okt)
okd = True
for ee in (0.05, 0.3, 0.8):
    pp, _ = petals(0.1, ee, 2 * pi * (1 / (1 - ee**2))**1.5 * 1.3)
    okd &= abs(pp[0][0] - 2 * pi / math.sqrt(0.9)) < 1e-4
check("発展5 (2) Δ は e が小さくなくても（0.05、0.3、0.8）2π(1/ν − 1)", okd)
r5 = lambda f: 1 / (1 + 0.5 * math.cos(math.radians(0.8 * f)))
check("発展5 (3) 表：φ = 0、75、112.5、150、225° で r = 0.67、0.8、1、1.33、2（p 単位）",
      is_dec(r5(0), 0.67, 2), close(r5(75), 0.8), close(r5(112.5), 1), is_dec(r5(150), 1.33, 2), close(r5(225), 2), [0.8 * x for x in (75, 112.5, 150, 225)] == [60, 90, 120, 180])
check("発展5 確かめ：360° × 5/4 = 450°。誤り1：p は 16/25 倍（約1.6倍の違い）", 360 * 5 / 4 == 450, is_dec(25 / 16, 1.6, 1))
check("発展5 誤り2：2π(1−ν) は 72°。432° では νφ = 345.6°。誤り3：0.36 × 180° ≈ 65°",
      close(360 * 0.2, 72), close(432 * 0.8, 345.6), is_dec(0.36 * 180, 65, 0))
pn, _ = petals(-9 / 16, 0.3, 12)
check("発展5 もう一歩：mc/L² = −9/16 なら ν = 5/4、Δ = −72°（運動を追っても 288° で次の近点）", close(math.sqrt(25 / 16), 1.25), close(360 * (1 / 1.25 - 1), -72), abs(math.degrees(pn[0][0]) - 288) < 1e-2)

# ══ 総合1　木星に助けてもらって、太陽系の外へ ═════════════════════════
VJ = 30 / math.sqrt(5)
check("総合1 (1) V_J = 6√5 ≈ 13.4 km/s、V_J² = 180、周期 5√5 ≈ 11.2 年", close(VJ, 6 * math.sqrt(5)), is_sig(VJ, 13.4, 3), close(VJ**2, 180), is_sig(5**1.5, 11.2, 3))
vA = 30 * math.sqrt(2 - 1 / 5)
vE = vA - 30
check("総合1 (2) e = 0.8、近点の速さ 18√5 ≈ 40.25 km/s、残す速さ 10.25、打ち上げ √230.5 ≈ 15.2 km/s",
      close(5 * (1 - 0.8), 1), close(vA, 18 * math.sqrt(5)), is_sig(vA, 40.25, 4), is_sig(vE, 10.25, 4), is_sig(11.2**2 + 10.25**2, 230.5, 4), is_sig(math.hypot(11.2, vE), 15.2, 3), is_sig(math.hypot(11.2, 10.25), 15.2, 3))
# 太陽のまわりを追う：長さ au、時間 年、GM = 4π²
GMs = 4 * pi**2
kms = 30 / (2 * pi)  # au/年 → km/s
s6 = orbit(lambda q: -GMs / q**2, (1, 0), (0, vA / kms), 2.0, 200001)
q6 = np.hypot(s6.y[0], s6.y[1])
i6 = int(np.argmax(q6 >= 5))
f6 = math.atan2(s6.y[1][i6], s6.y[0][i6])
vx, vy = s6.y[2][i6] * kms, s6.y[3][i6] * kms
vr6, vp6 = vx * math.cos(f6) + vy * math.sin(f6), -vx * math.sin(f6) + vy * math.cos(f6)
check("総合1 (3)(4) 楕円の運動を追うと、5 au に着くのは cosφ = −4/5、速度 (4/5, 3/5)V_J、約 1.37 年後",
      abs(math.cos(f6) + 0.8) < 1e-4, abs(vr6 / VJ - 0.8) < 1e-4, abs(vp6 / VJ - 0.6) < 1e-4, is_dec(s6.t[i6], 1.37, 2), is_dec(s6.t[i6], 1.4, 1))
fr6 = 0.25 - 0.8 / (2 * pi)
check("総合1 (4) T(1/4 − e/(2π)) と一致。0.8/(2π) ≈ 0.1273、0.1227、11.18 × 0.1227 ≈ 1.37",
      abs(5**1.5 * fr6 - s6.t[i6]) < 1e-4, is_dec(0.8 / (2 * pi), 0.1273, 4), is_dec(fr6, 0.1227, 4), is_dec(11.18 * 0.1227, 1.37, 2), is_sig(5**1.5, 11.18, 4))
aa, bb, ee_, T_ = sp.symbols("a b e T", positive=True)
check("総合1 (4) 面積の式：(πab/4 − aeb/2)/(πab) = 1/4 − e/(2π)", zero((sp.pi * aa * bb / 4 - aa * ee_ * bb / 2) / (sp.pi * aa * bb) - (sp.Rational(1, 4) - ee_ / (2 * sp.pi))))
check("総合1 (4) 木星は約 44° 進み、探査機は約 143°。出発のとき 99° 先", is_dec(360 * fr6, 44, 0), is_dec(math.degrees(f6), 143, 0), is_dec(math.degrees(f6) - 360 * fr6, 99, 0), is_dec(math.cos(math.radians(143)), -0.80, 2))
check("総合1 (3) p = 1.8 au、1.8/5 = 0.36、−0.64/0.8 = −0.8", close(5 * (1 - 0.64), 1.8), close(1.8 / 5, 0.36), close(-0.64 / 0.8, -0.8))
w = np.array([0.8, -0.4]) * VJ
check("総合1 (5) 木星から見た速さ √144 = 12.0 km/s", close(w @ w, 144), close(0.8 * 180, 144))
GMJ, RJ, MJ = 1.27e17, 7.1e7, 1.9e27


def flyby(rp, ww):
    """木星の横を通る運動を、最も近い点から前後に追う。(向きの変わる角, 遠くの速さ)"""
    vp = math.sqrt(ww**2 + 2 * GMJ / rp)
    U = GMJ / rp
    z = orbit(lambda q: -1 / q**2, (1, 0), (0, vp / math.sqrt(U)), 3e5, 21)
    ang = math.atan2(z.y[3, -1], z.y[2, -1])
    return math.degrees(2 * (ang - pi / 2)), math.hypot(z.y[2, -1], z.y[3, -1]) * math.sqrt(U), vp


okf = True
for rp in (1.0e8, 3.65e8, 2.0e9):
    ch, wf, _ = flyby(rp, 1.2e4)
    eJ = 1 + rp * 1.44e8 / GMJ
    okf &= abs(ch - 2 * math.degrees(math.asin(1 / eJ))) < 0.02 and abs(wf / 1.2e4 - 1) < 1e-3
check("総合1 (5) 双曲線の運動を追っても sin(χ/2) = 1/e_J、e_J = 1 + r_p w²/(GM_J)（3通りの r_p）", okf)
rp6 = (math.sqrt(2) - 1) * GMJ / 1.44e8
ch6, _, vp6_ = flyby(rp6, 1.2e4)
check("総合1 (6) r_p ≈ 3.65×10⁸ m（答えは 3.7×10⁸ m）、木星の半径の約 5.1 倍。運動を追うと 90°",
      is_sig(rp6, 3.65e8, 3), is_sig(rp6, 3.7e8, 2), is_sig(rp6 / RJ, 5.1, 2), is_sig(3.65e8 / RJ, 5.1, 2), abs(ch6 - 90) < 0.02, is_dec(math.sqrt(2) - 1, 0.414, 3))
rot = np.array([-w[1], w[0]]) + np.array([0, VJ])
check("総合1 (7) 90° 回して木星の速度を足すと (2/5, 9/5)V_J、速さ √612 ≈ 24.7 km/s", close(rot[0] / VJ, 0.4), close(rot[1] / VJ, 1.8), close(rot @ rot, 612), is_sig(math.sqrt(612), 24.7, 3))
check("総合1 (7) 5 au の脱出の速さ √360 ≈ 19.0、遠くで √252 ≈ 15.9 km/s", is_sig(math.sqrt(360), 19.0, 3), is_sig(math.sqrt(252), 15.9, 3))
check("総合1 (7) 木星なし：√2052 ≈ 45.3、15.3、√359.5 ≈ 19.0 km/s",
      is_sig(math.sqrt(2052), 45.3, 3), is_dec(math.sqrt(2052) - 30, 15.3, 1), is_sig(11.2**2 + 15.3**2, 359.5, 4), is_sig(math.hypot(11.2, math.sqrt(2052) - 30), 19.0, 3))
so2 = orbit(lambda q: -GMs / q**2, (5, 0), (rot[0] / kms, rot[1] / kms), 4000, 11)
check("総合1 (7) 通りすぎたあとの運動を追うと、遠くへ去り、速さは 15.9 km/s に近づく", math.hypot(so2.y[0, -1], so2.y[1, -1]) > 5000, abs(math.hypot(so2.y[2, -1], so2.y[3, -1]) * kms - math.sqrt(252)) < 0.05)
dV = 1000 * 1.2 * VJ * 1e3 / MJ
check("総合1 (8) 1 kg あたり 216 km²/s² = 2.16×10⁸ J（約 2.2×10⁸）、木星は 8.5×10⁻²¹ m/s 遅くなる",
      close((612 - 180) / 2, 216), close(1.2 * VJ**2, 216), is_sig(2.16e8, 2.2e8, 2), is_sig(dV, 8.5e-21, 2), is_sig(1000 * 1.2 * 1.34e4 / 1.9e27, 8.5e-21, 2))
dj = 1e-4  # GM = a = 1 の円軌道で、進む向きの速さを δ だけ失う
aj = 1 / (2 - (1 - dj)**2)
check("総合1 (8) 速さを δ 失った直後の軌道は長半径が 2δ 小さく、ならした速さ √(GM/a) は δ だけ速い", close(1 - aj, 2 * dj, 1e-3), close(math.sqrt(1 / aj) - 1, dj, 1e-3))
check("総合1 確かめ：木星が失う M_J V_J ΔV ≈ 2.2×10¹¹ J = 1000 kg × 2.16×10⁸ J/kg", is_sig(1.9e27 * 1.34e4 * 8.5e-21, 2.2e11, 2), close(MJ * VJ * 1e3 * dV, 1000 * 216e6), is_sig(2.16e11, 2.2e11, 2))
check("総合1 確かめ（極限）e → 0 で T/4、r_p → ∞ で χ → 0、w → 0 で χ → 180°", close(0.25 - 0, 0.25), 2 * math.asin(1 / (1 + 1e15)) < 1e-9, close(2 * math.degrees(math.asin(1)), 180))
check("総合1 誤り1：21.45 km/s だと √(21.45² − 11.2²) ≈ 18.3 km/s 残る。誤り2：T/4 ≈ 2.8 年", is_dec(math.sqrt(21.45**2 - 11.2**2), 18.3, 1), close(11.2 + 10.25, 21.45), is_dec(5**1.5 / 4, 2.8, 1))
check("総合1 誤り3：最も近づいたときの速さは、木星から見て約 29 km/s", is_dec(vp6_ / 1e3, 29, 0))
check("総合1 もう一歩：木星の進む向きに引かれる（最も近い点で、木星は探査機の前方。速度の変化の e_φ 成分が正）", (rot - np.array([0.8, 0.6]) * VJ)[1] > 0)
check("総合1・2 与えた値：√7 = 2.646（6√7 ≈ 15.9）、√5 = 2.24、√38 = 6.2", is_dec(math.sqrt(7), 2.646, 3), is_sig(6 * 2.646, 15.9, 3), close(36 * 7, 252),
      is_dec(math.sqrt(5), 2.24, 2), is_dec(150 / 2.24, 67, 0), is_dec(5 * 2.24 * 2.92, 33, 0), is_dec(math.sqrt(38), 6.2, 1), is_sig(math.sqrt(3.81e9), 6.2e4, 2))
check("総合1 与えた値：√5 = 2.236、√2 = 1.414、GM_J = 6.67×10⁻¹¹ × 1.9×10²⁷", is_dec(math.sqrt(5), 2.236, 3), is_dec(math.sqrt(2), 1.414, 3), is_sig(G * MJ, 1.27e17, 3))

# ══ 総合2　見えない惑星を、星の揺れと影から調べる ════════════════════════
MS, RS, Td = 2.0e30, 7.0e8, 2.92 * 86400
check("総合2 (1) 2.92 日 = 365/125 日、a = 1/25 au = 6.0×10⁹ m、速さ 5 倍で 150 km/s", close(365 / 125, 2.92), close((1 / 125)**(2 / 3), 1 / 25), close(1.5e11 / 25, 6.0e9), close((1 / 25) * 125 * 30, 150))
check("総合2 (1) G と M から直接計算しても a ≈ 6.0×10⁹ m、v ≈ 1.5×10⁵ m/s", is_sig((G * MS * Td**2 / (4 * pi**2))**(1 / 3), 6.0e9, 2), is_sig((2 * pi * G * MS / Td)**(1 / 3), 1.5e5, 2))
check("総合2 (2) m = M/1000 = 2.0×10²⁷ kg、重心は 6.0×10⁹/1001 ≈ 6.0×10⁶ m（星の半径の約 1/100）、a のずれ 0.03%",
      close(150 / 1.5e5, 1 / 1000), is_sig(6.0e9 / 1001, 6.0e6, 2), is_dec(6.0e6 / RS * 100, 0.9, 1), is_dec((1.001**(1 / 3) - 1) * 100, 0.03, 2), is_dec(1.001**(1 / 3), 1.0003, 4))
mp, Rp = 2.0e27, 7.0e7
vol = 4 / 3 * pi * RS**3
check("総合2 (3) 半径 7.0×10⁷ m、星の体積 1.44×10²⁷ m³、密度 1.4×10³（星と同じ）、g ≈ 27、脱出速度 √(3.81×10⁹) ≈ 62 km/s",
      close(math.sqrt(1 / 100) * RS, Rp), is_sig(vol, 1.44e27, 3), is_sig(MS / vol, 1.4e3, 2), close(mp / (4 / 3 * pi * Rp**3), MS / vol),
      is_sig(G * mp / Rp**2, 27, 2), is_sig(2 * G * mp / Rp, 3.81e9, 3), is_sig(math.sqrt(2 * G * mp / Rp), 6.2e4, 2))
tau = 2 * RS / 1.5e5
check("総合2 (4) τ ≈ 9.3×10³ s（9.33×10³）≈ 2.6 時間、3T/(π²Gτ³) ≈ 1.4×10³ kg/m³、T ≈ 2.52×10⁵ s、π² ≈ 9.87",
      is_sig(tau, 9.3e3, 2), is_sig(tau, 9.33e3, 3), is_dec(tau / 3600, 2.6, 1), is_sig(3 * Td / (pi**2 * G * tau**3), 1.4e3, 2), is_sig(Td, 2.52e5, 3), is_dec(pi**2, 9.87, 2),
      is_sig(3 * 2.52e5 / (9.87 * 6.67e-11 * 9.33e3**3), 1.4e3, 2))
aS, TS, tS = sp.symbols("a T tau", positive=True)
check("総合2 (4) 式：M = 4π²a³/(GT²)、R = πaτ/T を体積で割ると 3T/(π²Gτ³)",
      zero((4 * sp.pi**2 * aS**3 / (Gs * TS**2)) / (sp.Rational(4, 3) * sp.pi * (sp.pi * aS * tS / TS)**3) - 3 * TS / (sp.pi**2 * Gs * tS**3)))
chord = 2 * math.asin(RS / 6.0e9) * 6.0e9 / 1.5e5
check("総合2 (4) 道筋を直線とみなしても、円に沿って計算した時間と 1% 以内", abs(chord / tau - 1) < 0.01)
s7 = orbit(lambda q: -1 / q**2, (0.9, 0), (0, math.sqrt(1.1 / 0.9)), 2 * pi, 20001)
vyy = s7.y[3]
f7 = np.arctan2(s7.y[1], s7.y[0])
check("総合2 (5) e = 0.10 の運動を追うと、視線の向きの速度は (k/L)(e + cosφ)。最大は近点、最小は遠点で、比は 165/135",
      np.max(np.abs(vyy - (0.1 + np.cos(f7)) / math.sqrt(0.99))) < 1e-7, abs(vyy.max() / -vyy.min() - 165 / 135) < 1e-6, int(np.argmax(vyy)) in (0, len(vyy) - 1), abs(np.argmin(vyy) - 10000) <= 1)
check("総合2 (5) e = 30/300 = 0.10、近点 5.4×10⁹、遠点 6.6×10⁹ m", close(30 / 300, 0.10), close(6.0e9 * 0.9, 5.4e9), close(6.0e9 * 1.1, 6.6e9), close((1 + 0.1) / (1 - 0.1), 165 / 135))
de, ka = sp.symbols("delta kappa", positive=True)
Ue6 = -k / r - ka * r**2 / 2 + L**2 / (2 * m * r**2)
r0 = sp.symbols("r_0", positive=True)
L2 = sp.solve(sp.diff(Ue6, r).subs(r, r0), L**2)[0]
kap = de * k / r0**3
wp2 = sp.simplify((L2 / (m**2 * r0**4)).subs(ka, kap))
wr2 = sp.simplify((sp.diff(Ue6, r, 2).subs(r, r0).subs(L**2, L2) / m).subs(ka, kap))
check("総合2 (6) ω_φ² = (k/(mr0³))(1−δ)、ω_r² = (k/(mr0³))(1−4δ)、δ = (m₂/2M)(a/b)³",
      zero(wp2 - k / (m * r0**3) * (1 - de)), zero(wr2 - k / (m * r0**3) * (1 - 4 * de)))
check("総合2 (6) δ の1次まで ω_φ/ω_r ≈ 1 + 3δ/2、Δ ≈ 3πδ", sp.series(sp.sqrt((1 - de) / (1 - 4 * de)), de, 0, 2).removeO() == 1 + sp.Rational(3, 2) * de)


def ring(x):
    """半径1・質量1の輪が、面の中で中心から x の点を外向きに引く力（G = 1）"""
    return quad(lambda q: (math.cos(q) - x) / (1 + x * x - 2 * x * math.cos(q))**1.5, 0, 2 * pi, epsabs=1e-13)[0] / (2 * pi)


check("総合2 (6) 与えた輪の式 Gm₂mr/(2b³)：r = 0.05b で 1% 以内、r = b/5 でも約 5% の違い。中心では0", abs(ring(0.05) / 0.025 - 1) < 0.01, 1.03 < ring(0.2) / 0.1 < 1.06, abs(ring(0)) < 1e-12)
dl = 1e-3
z6 = orbit(lambda q: -1 / q**2 + dl * q, (0.98, 0), (0, math.sqrt((1 - dl) * 1.02 / 0.98)), 7.5, 200001)
qq = np.hypot(z6.y[0], z6.y[1])
ff = np.unwrap(np.arctan2(z6.y[1], z6.y[0]))
j = next(i for i in range(2000, len(qq) - 1) if qq[i] < qq[i - 1] and qq[i] <= qq[i + 1])
check("総合2 (6) δ = 10⁻³ の運動を追うと、近点は回る向きに 3πδ ほど進む（5% 以内）", abs((ff[j] - 2 * pi) / (3 * pi * dl) - 1) < 0.05)
dg = 0.27 / 125
m2 = 250 * (dg / 540) * MS
check("総合2 (7) 1周 0.00216°、δ = 4.0×10⁻⁶、m₂ = 2.0×10²⁷ kg、周期 5√5 × 2.92 ≈ 33 日",
      close(dg, 0.00216), close(dg / 540, 4.0e-6), close(math.degrees(3 * pi), 540), close(m2, 2.0e27), is_dec(5**1.5 * 2.92, 33, 0), is_dec(11.2 * 2.92, 33, 0))
check("総合2 (7) 外側の惑星の速さ 150/√5 ≈ 67 km/s、星の揺れ ≈ 67 m/s", is_dec(150 / math.sqrt(5), 67, 0), is_dec(m2 / MS * 150e3 / math.sqrt(5), 67, 0))
rat6 = (1 - 4 * de) / (1 - de)
sk = orbit(lambda q: -q, (1, 0), (0, 0.7), 2 * pi, 4001)
qk = np.hypot(sk.y[0], sk.y[1])
check("総合2 確かめ（極限）δ → 0 で1、δ → −∞ で4（距離に比例する引力では1周に2回近づく）",
      sp.limit(rat6, de, 0) == 1, sp.limit(rat6, de, -sp.oo) == 4, sum(1 for i in range(1, 4000) if qk[i] < qk[i - 1] and qk[i] <= qk[i + 1]) == 2)
check("総合2 確かめ（数値）揺れの平均 150 m/s、楕円では 1/√(1−e²) ≈ 1.005 倍", close((165 + 135) / 2, 150), is_dec(1 / math.sqrt(0.99), 1.005, 3))
R7 = RS / 100
check("総合2 誤り1：半径を 1/100 にすると 7.0×10⁶ m、密度 1.4×10⁶ kg/m³（1000倍）", close(R7, 7.0e6), is_sig(mp / (4 / 3 * pi * R7**3), 1.4e6, 2), close((mp / (4 / 3 * pi * R7**3)) / (MS / vol), 1000))
check("総合2 誤り2：30/150 = 0.20 なら比は 1.5、測った比は約 1.22", close(30 / 150, 0.2), close(1.2 / 0.8, 1.5), is_dec(165 / 135, 1.22, 2))
check("総合2 誤り3：ω_φ を直さないと Δ ≈ 4πδ、m₂ = 1.5×10²⁷ kg（25% 小さい）。δ → −∞ で比が4にならない",
      sp.series(1 / sp.sqrt(1 - 4 * de), de, 0, 2).removeO() == 1 + 2 * de, close(250 * (dg / 720) * MS, 1.5e27), sp.limit(1 - 4 * de, de, -sp.oo) == sp.oo)
gr = 6 * pi * G * MS / (9.0e16 * 6.0e9 * 0.99) * 125
check("総合2 もう一歩：一般相対論の近点移動は1年に約 0.03°、引くと m₂ ≈ 1.8×10²⁷ kg", is_dec(math.degrees(gr), 0.03, 2), is_sig(2.0e27 * (0.27 - math.degrees(gr)) / 0.27, 1.8e27, 2))

print(f"── {'すべて OK' if bad == 0 else f'NG が {bad} 件'}")
sys.exit(1 if bad else 0)
