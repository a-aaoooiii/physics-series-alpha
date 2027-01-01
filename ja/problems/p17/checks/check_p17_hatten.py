#!/usr/bin/env python3
"""問題集 第17巻「静電場Ⅰ」発展1〜5・総合1 の検算（丙）。
問題文の答え、解説の要になる途中の結果、「確かめ」「よくある誤り」「もう一歩」の数値を、解説の式をなぞらずに確かめる。
式は SymPy、値は数値（数値積分、小さな時間の刻みで運動を追う計算、点電荷の直接の足し算）で確かめる。
≈ の値は、丸める前の値を四捨五入して比べる。
使い方: python3 -B ja/problems/p17/checks/check_p17_hatten.py   （各行が OK なら合格）"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.linalg import solve_banded
from scipy.optimize import brentq

EPS0 = 8.85e-12
K = 8.99e9
E_ = 1.60e-19
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zz(e):
    return sp.simplify(sp.expand(e)) == 0


def rel(u, v, tol=1e-6):
    return abs(float(u) - float(v)) <= tol * abs(float(v))


def sig(u, s, n=2):
    """丸める前の値 u を有効数字 n けたに四捨五入すると s か"""
    return math.isclose(float(f"{float(u):.{n - 1}e}"), float(s), rel_tol=1e-9)


r, R, Q, a, s, b, z, eps0, p, E0, t, tau, lam, ell = sp.symbols(
    "r R Q a s b z epsilon_0 p E_0 t tau lambda ell", positive=True)
pi = sp.pi
k_ = 1 / (4 * pi * eps0)

# ══ 発展1　もし「2乗」から少しずれていたら ══════════════════════════
A_, B_ = sp.symbols("A B", real=True)


def shell(x, u):
    """半径1・電荷1の球面が、中心から x の点につくるポテンシャル（角で直接足す）"""
    return quad(lambda th: 0.5 * math.sin(th) * u(math.sqrt(1 + x * x - 2 * x * math.cos(th))), 0, math.pi,
                points=[1e-3, 1e-2, 0.1], limit=400)[0]


for nm, u in (("e^(−ℓ)", lambda l_: math.exp(-l_)), ("ℓ^(−1.3)", lambda l_: l_ ** -1.3)):
    check(f"発展1(1) φ(r) = (Q/2Rr)∫ℓu dℓ（{nm}、r = 0.6R で角の積分と一致）",
          rel(shell(0.6, u), quad(lambda l_: l_ * u(l_), 0.4, 1.6)[0] / (2 * 0.6), 1e-8))
inn = Q / (2 * R * r) * sp.integrate(A_ * ell + B_, (ell, R - r, R + r))
check("発展1(1) u = A + B/ℓ なら中は一定 Q(A + B/R)", zz(inn - Q * (A_ + B_ / R)))
w = sp.Function("w")
check("発展1(1) ∫_{R−r}^{R+r} w dℓ を r で微分すると w(R+r) + w(R−r)",
      zz(sp.diff(sp.Integral(w(ell), (ell, R - r, R + r)), r).doit() - w(R + r) - w(R - r)))
check("発展1(1) u = 1/ℓ² や ℓ では中が一定にならない（r = 0.2 と 0.7 で違う）",
      abs(shell(0.2, lambda l_: l_ ** -2) - shell(0.7, lambda l_: l_ ** -2)) > 0.1 and abs(shell(0.2, lambda l_: l_) - shell(0.7, lambda l_: l_)) > 0.1)
check("発展1(1) 力 −d/dℓ(A + B/ℓ) = B/ℓ²", zz(-sp.diff(A_ + B_ / ell, ell) - B_ / ell ** 2))
f1 = lambda x, e: ((1 + x) ** (1 - e) - (1 - x) ** (1 - e)) / (2 * x * (1 - e))
check("発展1(2) べきの u の中のポテンシャル（ε = 0.1、−0.2 で角の積分と一致）",
      all(rel(shell(x, lambda l_: l_ ** (-1 - e)), f1(x, e), 1e-7) for x in (0.3, 0.9) for e in (0.1, -0.2)))
e = sp.symbols("e", real=True)
ratio = 2 ** (-e) / (1 - e)
check("発展1(2) φ(R)/φ(0) = 2^(−ε)/(1 − ε) の1次は 1 + (1 − ln2)ε",
      zz(sp.series(ratio, e, 0, 2).removeO() - 1 - (1 - sp.log(2)) * e) and rel(f1(1.0, 0.1), 2 ** -0.1 / 0.9))
check("発展1(2) 1 − ln2 = 0.307、約 0.31", sig(1 - math.log(2), 0.307, 3) and sig(1 - math.log(2), 0.31) and sig(1 - 0.693, 0.307, 3))
x = sp.symbols("x", positive=True)
ser = 1 + e * (1 + e) / 6 * x ** 2 + e * (1 + e) * (2 + e) * (3 + e) / 120 * x ** 4
full = sum(sp.expand_func(sp.ff(1 - e, n)) / sp.factorial(n) * x ** (n - 1) for n in (1, 3, 5)) / (1 - e)
check("発展1(2) φ(r)/φ(0) の展開の係数 ε(1+ε)/6、ε(1+ε)(2+ε)(3+ε)/120", zz(sp.simplify(full - ser)))
check("発展1(2) 展開と近似なしの差は x⁶ の程度（ε = 0.1、x = 0.2）",
      abs(f1(0.2, 0.1) - float(ser.subs({e: 0.1, x: 0.2}))) < 1e-5)
check("発展1(2) ε > 0 なら φ は外側ほど高い、ε < 0 なら低い",
      all(f1(u + 0.05, 0.1) > f1(u, 0.1) and f1(u + 0.05, -0.1) < f1(u, -0.1) for u in np.arange(0.05, 0.95, 0.05)))
bound = 1.0e-6 / (0.307 * 3.0e3)
check("発展1(3) |ε| < 1.09e-9（切り上げて 1.1e-9）", sig(bound, 1.09e-9, 3) and bound < 1.1e-9 and sig(bound, 1.1e-9))
check("発展1(3) 距離を2倍にすると力は (1/4)(1 − 0.693ε) 倍", zz(sp.series(2 ** (-(2 + e)), e, 0, 2).removeO() - sp.Rational(1, 4) * (1 - sp.log(2) * e)))
check("発展1 極限 ε → 0 で1、ε → 1 で限りなく大きい", ratio.subs(e, 0) == 1 and float(ratio.subs(e, 0.9999)) > 1e3)
check("発展1 数値 ε = 0.1 で 1.0367 と 1.0307、ε = 0.01 で 1.00312 と 1.00307",
      sig(ratio.subs(e, 0.1), 1.0367, 5) and sig(1 + 0.1 * (1 - math.log(2)), 1.0307, 5)
      and sig(ratio.subs(e, 0.01), 1.00312, 6) and sig(1 + 0.01 * (1 - math.log(2)), 1.00307, 6))
wb = 1.0e-6 / 3.0e3
check("発展1 誤り2 2^(−ε) を1とみなすと上限が 3.4e-10（切り上げ）で約3分の1、ε = 0.1 では 1.1 と 1.037",
      3.3e-10 < wb < 3.4e-10 and 0.29 < wb / bound < 0.33 and sig(ratio.subs(e, 0.1), 1.037, 4))
check("発展1 誤り1 u = A なら φ = QA で一定", rel(shell(0.3, lambda l_: 1.0), 1) and rel(shell(0.8, lambda l_: 1.0), 1))
check("発展1 もう一歩 ℓu に (ℓ − R)³ を足しても、半径 R の球面の中は一定（r = 0.2、0.7）。別の半径では一定でない",
      rel(shell(0.2, lambda l_: 1 / l_ + (l_ - 1) ** 3 / l_), shell(0.7, lambda l_: 1 / l_ + (l_ - 1) ** 3 / l_), 1e-8)
      and abs(shell(0.2, lambda l_: 1 / l_ + (l_ - 1.5) ** 3 / l_) - shell(0.7, lambda l_: 1 / l_ + (l_ - 1.5) ** 3 / l_)) > 0.05)

nm_ = 120
rm_ = (np.arange(nm_) + 0.5) / nm_
ker_ = lambda u, v: ((u + v) ** 0.9 - abs(u - v) ** 0.9) / (2 * u * v * 0.9)  # 半径 v の球面（電荷1）が半径 u につくる φ（ε = 0.1）
qm_ = np.linalg.solve(np.array([[ker_(u, v) for v in rm_] for u in rm_]), np.ones(nm_))
check("発展1 もう一歩 力が 1/ℓ^2.1 でも、金属の球の中の φ は一定になれる（電荷の一部は表面でなく内側に残る）",
      all(rel(sum(qm_[j] * ker_(u, rm_[j]) for j in range(nm_)), 1, 2e-3) for u in (0.21, 0.52, 0.83)) and (qm_ > 0).all() and qm_[rm_ < 0.9].sum() > 0.01 * qm_.sum())

# ══ 発展2　原子を通り抜ける α 粒子 ══════════════════════════════════
xx = sp.symbols("X", real=True)
prim = xx / (b ** 2 * sp.sqrt(xx ** 2 + b ** 2))
check("発展2 原始関数 x/(b²√(x²+b²))", zz(sp.diff(prim, xx) - (xx ** 2 + b ** 2) ** sp.Rational(-3, 2)))
FyA = lambda X, B: B * ((X * X + B * B) ** -1.5 - 1)  # R = 1、A = 1
FyB = lambda X, B: B if X * X + B * B < 1 else B * (X * X + B * B) ** -1.5
gA = lambda q_: (1 - q_ * q_) ** 1.5 / q_
gB = lambda q_: q_ * math.sqrt(1 - q_ * q_) + (1 - math.sqrt(1 - q_ * q_)) / q_
for B in (0.1, 0.35, 0.8):
    cc = math.sqrt(1 - B * B)
    iA = quad(FyA, -cc, cc, args=(B,), limit=200)[0]
    iB = quad(FyB, -cc, cc, args=(B,))[0] + 2 * quad(FyB, cc, np.inf, args=(B,))[0]
    check(f"発展2(1)(2) b = {B}R：甲の角 (1−x²)^(3/2)/x、乙の角 x√(1−x²) + (1−√(1−x²))/x（単位 A/(KR)）",
          rel(iA / 2, gA(B)) and rel(iB / 2, gB(B)))


def fly(B, kap, model):
    """力を受けて動く粒子を実際に追う（R = 1、K = 1、m = 2 で v = 1、A = kap）"""
    def rhs(_, y):
        rr = math.hypot(y[0], y[1])
        if model == "A":
            g_ = kap * (1 / rr ** 3 - 1) if rr < 1 else 0.0
        else:
            g_ = kap * (1.0 if rr < 1 else 1 / rr ** 3)
        return [y[2], y[3], g_ * y[0] / 2, g_ * y[1] / 2]
    L_ = 2.0 if model == "A" else 400.0
    so = solve_ivp(rhs, (0, 2 * L_), [-L_, B, 1.0, 0.0], rtol=1e-10, atol=1e-13, max_step=0.02 if model == "A" else 0.5)
    return math.atan2(so.y[3, -1], so.y[2, -1])


check("発展2(1) 甲の角を、運動を追って確かめる（b = 0.3R、A/(KR) = 1e-3）", rel(fly(0.3, 1e-3, "A"), 1e-3 * gA(0.3), 5e-3))
check("発展2(2) 乙の角を、運動を追って確かめる（b = 0.6R、A/(KR) = 1e-3）", rel(fly(0.6, 1e-3, "B"), 1e-3 * gB(0.6), 1e-2))
qs = np.linspace(0.001, 0.99999, 5000)
check("発展2(2) 1つ目の項 ≤ 0.5、2つ目の項 < 1、合計 < 1.5（本当の最大は約 1.02）",
      max(q_ * math.sqrt(1 - q_ * q_) for q_ in qs) <= 0.5 + 1e-12 and max((1 - math.sqrt(1 - q_ * q_)) / q_ for q_ in qs) < 1
      and sig(max(gB(q_) for q_ in qs), 1.02, 3))
Aau, Kal, Rau, nau, tau_ = 3.65e-26, 8.0e-13, 1.4e-10, 5.9e28, 1.0e-6
check("発展2(3) A = 2Ze²/(4πε0) = 3.65e-26 J·m（2 × 79 × 2.31e-28）", sig(2 * 79 * 2.31e-28, 3.65e-26, 3) and rel(2 * 79 * K * E_ ** 2, Aau, 5e-3))
thB = 1.5 * Aau / (Kal * Rau)
nat = nau * math.pi * Rau ** 2 * tau_
check("発展2(3) 乙の上限 4.9e-4 rad、通る原子 3.6e3 個、90° に 3.2e3 回（約9割）",
      sig(thB, 4.9e-4) and sig(nat, 3.6e3) and sig(math.pi / 2 / thB, 3.2e3) and sig(1.57 / 4.9e-4, 3.2e3) and sig(math.pi / 2 / thB / nat, 0.9, 1))
b01 = brentq(lambda B: Aau / (Kal * B) * (1 - (B / Rau) ** 2) ** 1.5 - 0.10, 1e-15, Rau * 0.999, xtol=1e-22)
check("発展2(3) 甲で 0.10 rad になる b（近似なしに解く）は 4.6e-13 m、b/R = 3.3e-3（3.26e-3）、面積の比 1.1e-5",
      sig(b01, 4.6e-13) and sig(b01 / Rau, 3.3e-3) and sig(b01 / Rau, 3.26e-3, 3) and sig((b01 / Rau) ** 2, 1.1e-5))
check("発展2(3) 甲の角は b が大きいほど小さい", all(gA(q1) > gA(q2) for q1, q2 in zip(qs[:-1], qs[1:])))
check("発展2(3) 0.10 rad より大きく曲がる粒子は約 4%", sig(nat * (b01 / Rau) ** 2, 0.04, 1))
check("発展2 電子の質量は α 粒子の約7000分の1", sig(4 * 1.66e-27 / 9.11e-31, 7000, 1))
check("発展2 極限 点電荷の式 tan(θ/2) = A/(2Kb) の小さな角は A/(Kb)", rel(2 * math.atan(1e-4 / 2), 1e-4, 1e-6) and rel(gA(1e-4), 1e4, 1e-6) and gB(1e-6) < 2e-6)
check("発展2 数値 厚さ ÷ 直径 = 3.6e3、b = 0.6R で甲 0.85・乙 0.81",
      sig(1.0e-6 / 2.8e-10, 3.6e3) and sig(gA(0.6), 0.85) and sig(gB(0.6), 0.81))
check("発展2 誤り1 角を2倍にすると b = 9.1e-13 m", sig(2 * Aau / (Kal * 0.10), 9.1e-13))
check("発展2 誤り2 球の外を忘れると b → R で0、上限 0.5。正しい縁の値は 1", rel(gB(0.9999999), 1, 1e-3) and 0.9999999 * math.sqrt(1 - 0.9999999 ** 2) < 1e-3)
check("発展2 誤り3 3.6e3 × 4.9e-4 = 1.8 rad は 90°（1.57 rad）をこえて見える", sig(nat * thB, 1.8) and sig(3.6e3 * 4.9e-4, 1.8) and nat * thB > 1.571)
check("発展2 もう一歩 √N = 60、0.029 rad、1.7°", sig(math.sqrt(nat), 60, 2) and sig(math.sqrt(nat) * thB, 0.029) and sig(math.degrees(math.sqrt(nat) * thB), 1.7))
rng = np.random.default_rng(17)
an = rng.uniform(0, 2 * math.pi, (2000, 400))
check("発展2 もう一歩 向きがばらばらな N 回の和の2乗の平均は N（乱数、N = 400）",
      rel((np.cos(an).sum(1) ** 2 + np.sin(an).sum(1) ** 2).mean(), 400, 0.08))

# ══ 発展3　面の上だけ測って、中の双極子を言い当てる ══════════════════
gt, wt = np.polynomial.legendre.leggauss(80)
ph = 2 * math.pi * np.arange(160) / 160
ax_ = np.array([1.0, 1.3, 0.9])


def surf(ch, wf, gw, ax=ax_, const=0.0, parts=False):
    """ε0∮(w E_n + φ ∂w/∂n)dS を、点電荷の集まり ch の正確な φ・E から数値で積分する（1/(4πε0) = 1、ε0 = 1/(4π)）"""
    one = two = 0.0
    for c_, w_ in zip(gt, wt):
        st = math.sqrt(1 - c_ * c_)
        nv = np.stack([st * np.cos(ph), st * np.sin(ph), np.full_like(ph, c_)], 1)
        pts = nv * ax
        dS = nv / ax * ax.prod()
        Ev = np.zeros_like(pts)
        phi = np.full(len(pts), const)
        for pp, qq in ch:
            dv = pts - np.array(pp)
            rr = np.linalg.norm(dv, axis=1)
            Ev += qq * dv / rr[:, None] ** 3
            phi += qq / rr
        Wv = np.array([wf(q_) for q_ in pts])
        G = np.array([gw(q_) for q_ in pts])
        one += w_ * (2 * math.pi / 160) * ((Wv[:, None] * Ev) * dS).sum()
        two += w_ * (2 * math.pi / 160) * ((phi[:, None] * G) * dS).sum()
    return (one / (4 * math.pi), two / (4 * math.pi)) if parts else (one + two) / (4 * math.pi)


inq = [((0.2, -0.1, 0.3), 1.3), ((-0.3, 0.2, -0.4), -0.7), ((0.1, 0.4, 0.0), 0.5)]
outq = [((2.0, 1.0, 0.5), 4.0), ((-1.5, 0.3, -2.0), -3.0)]
wz, gz = (lambda q_: q_[2]), (lambda q_: np.array([0, 0, 1.0]))
pz = sum(qq * q_[2] for q_, qq in inq)
check("発展3(1) p_z = ε0∮(zE_n + φn_z)dS（楕円体の面、中3つ・外2つの点電荷）", rel(surf(inq + outq, wz, gz), pz))
check("発展3(1) 外の電荷だけなら0、φ に定数を足しても変わらない",
      abs(surf(outq, wz, gz)) < 1e-6 and rel(surf(inq + outq, wz, gz, const=5.0), pz))
th = sp.symbols("theta", positive=True)
ps, es = sp.symbols("p E_00", positive=True)
En = (2 * ps * k_ / R ** 3 + es) * sp.cos(th)
Ph = (ps * k_ / R ** 2 - es * R) * sp.cos(th)
rr_ = sp.symbols("rr", positive=True)
Phr = ps * sp.cos(th) * k_ / rr_ ** 2 - es * rr_ * sp.cos(th)
check("発展3(2) 球面での φ と E_n = −∂φ/∂r", zz(-sp.diff(Phr, rr_).subs(rr_, R) - En) and zz(Phr.subs(rr_, R) - Ph))
ringS = 2 * pi * R ** 2 * sp.sin(th)
I1 = sp.integrate(eps0 * R * sp.cos(th) * En * ringS, (th, 0, pi))
I2 = sp.integrate(eps0 * Ph * sp.cos(th) * ringS, (th, 0, pi))
up = sp.Rational(4, 3) * pi * eps0 * R ** 3 * es
check("発展3(2) ∮cos²θ dS = 4πR²/3", zz(sp.integrate(sp.cos(th) ** 2 * ringS, (th, 0, pi)) - 4 * pi * R ** 2 / 3))
check("発展3(2) E_n の部分 2p/3 + (4π/3)ε0R³E0、φ の部分 p/3 − (4π/3)ε0R³E0、和は p",
      zz(I1 - 2 * ps / 3 - up) and zz(I2 - ps / 3 + up) and zz(I1 + I2 - ps))
check("発展3(3) w = xy、x² − y²、1 でも、中の Σqw が出る",
      rel(surf(inq + outq, lambda q_: q_[0] * q_[1], lambda q_: np.array([q_[1], q_[0], 0.0])), sum(qq * q_[0] * q_[1] for q_, qq in inq), 1e-5)
      and rel(surf(inq + outq, lambda q_: q_[0] ** 2 - q_[1] ** 2, lambda q_: np.array([2 * q_[0], -2 * q_[1], 0.0])), sum(qq * (q_[0] ** 2 - q_[1] ** 2) for q_, qq in inq), 1e-5)
      and rel(surf(inq + outq, lambda q_: 1.0, lambda q_: np.zeros(3)), sum(qq for _, qq in inq)))
check("発展3(3) w = r² では合わない", abs(surf(inq, lambda q_: float((q_ ** 2).sum()), lambda q_: 2 * q_) - sum(qq * sum(c_ ** 2 for c_ in q_) for q_, qq in inq)) > 0.05)
r2 = lambda B: sp.integrate(r ** 2 * 3 * Q / (4 * pi * B ** 3) * 4 * pi * r ** 2, (r, 0, B))
check("発展3(3) 一様な球の ∫r²ρdV：半径 b で (3/5)Qb²、2b で (12/5)Qb²（4倍）",
      zz(r2(b) - sp.Rational(3, 5) * Q * b ** 2) and zz(r2(2 * b) - sp.Rational(12, 5) * Q * b ** 2))
dq = [((0, 0, 0.5), 1.0), ((0, 0, -0.5), -1.0)]
check("発展3 数値 ±q（間隔 d）を半径 R = d の球面で囲んでも 1.000 qd", abs(surf(dq, wz, gz, ax=np.ones(3)) - 1) < 5e-4)
check("発展3 誤り2 符号を落とした式 ε0∮(φn_z − zE_n)dS は −p/3 − (8π/3)ε0R³E0", zz(I2 - I1 + ps / 3 + 2 * up))
check("発展3 極限 p = 0 なら2つの部分は ±(4π/3)ε0R³E0", zz(I1.subs(ps, 0) - up) and zz(I2.subs(ps, 0) + up))

# ══ 発展4　双極子のそばで、そっと放した電荷 ══════════════════════════


def dip(_, y):
    """β = 1、r0 = 1。直交座標で、双極子の電場 (3(p·r̂)r̂ − p)/r³ から力を計算して追う"""
    X, Z, vx, vz = y
    rr = math.hypot(X, Z)
    return [vx, vz, 3 * Z * X / rr ** 5, 3 * Z * Z / rr ** 5 - 1 / rr ** 3]


def run(deg, T, v=(0.0, 0.0), rt=1e-11):
    q_ = math.radians(deg)
    return solve_ivp(dip, (0, T), [math.sin(q_), math.cos(q_), *v], rtol=rt, atol=1e-13, dense_output=True)


for deg, T in ((0, 3.0), (60, 3.0), (120, 0.95)):
    so = run(deg, T)
    check(f"発展4(1) θ0 = {deg}° で r² = r0² + 2βcosθ0 t²/r0²",
          np.allclose(so.y[0] ** 2 + so.y[1] ** 2, 1 + 2 * math.cos(math.radians(deg)) * so.t ** 2, atol=1e-6))
so = run(60, 2000.0)
check("発展4(1) θ0 = 60° の遠くの速さは √(2βcosθ0)/r0 = √β/r0", rel(math.hypot(so.y[2, -1], so.y[3, -1]), math.sqrt(2 * 0.5), 1e-3))
so = run(120, 0.9999, rt=1e-12)
check("発展4(1) θ0 = 120° は時間 r0²/√(2β|cosθ0|) = r0²/√β で原点に届く（t = 0.9999 で r < 0.02 r0）",
      math.hypot(so.y[0, -1], so.y[1, -1]) < 0.02)
so5 = run(90, 7.6)
rr5 = np.hypot(so5.y[0], so5.y[1])
sp5 = np.hypot(so5.y[2], so5.y[3])
check("発展4(2) θ0 = 90° なら r = r0 のまま、z ≤ 0 の半円を反対の端まで行き来、いちばん速いのは下で √(2β)/r0",
      np.max(np.abs(rr5 - 1)) < 1e-6 and so5.y[1].max() < 1e-6 and so5.y[0].min() < -0.999 and rel(sp5.max(), math.sqrt(2), 2e-3))
pen = solve_ivp(lambda _, y: [y[1], -math.sin(y[0])], (0, 7.6), [-math.pi / 2, 0], rtol=1e-11, atol=1e-13, dense_output=True)
ts = np.linspace(0, 7, 60)
yy = so5.sol(ts)
check("発展4(2) 粒の角（θ − 180°）は、g/ℓ = β/r0⁴ の振り子の角と同じ", np.allclose(np.arctan2(-yy[0], -yy[1]), pen.sol(ts)[0], atol=1e-6))
for v1 in (0.03, 0.2):
    so6 = run(90, 1 / v1, v=(v1, 0.0))
    check(f"発展4(3) 外向きの速さ {v1} を与えると r = r0 + v1 t、t = r0/v1 で 2r0",
          np.allclose(np.hypot(so6.y[0], so6.y[1]), 1 + v1 * so6.t, atol=1e-5) and rel(np.hypot(so6.y[0, -1], so6.y[1, -1]), 2, 1e-5) and so6.y[1].max() < 1e-6)
bet = K * E_ * 6.2e-30 / 1.67e-27
vmx = math.sqrt(2 * bet) / 1.0e-9
check("発展4(3) β = 5.34e-12 m⁴/s²、√(2β) = 3.27e-6、いちばん速いとき 3.3e3 m/s、2% は 65 m/s、時間 1.5e-11 s",
      sig(bet, 5.34e-12, 3) and sig(math.sqrt(2 * bet), 3.27e-6, 3) and sig(vmx, 3.3e3) and sig(0.02 * vmx, 65) and sig(1.0e-9 / (0.02 * vmx), 1.5e-11) and sig(1.0e-9 / 65, 1.5e-11))
tt, be, r0 = sp.symbols("t beta r_0", positive=True)
rt_ = sp.sqrt(r0 ** 2 + 2 * be * tt ** 2 / r0 ** 2)
check("発展4 極限 θ0 = 0：(dr/dt)² = 2β(1/r0² − 1/r²) = 4β²t²/(r0⁴r²)",
      zz(sp.diff(rt_, tt) ** 2 - 2 * be * (1 / r0 ** 2 - 1 / rt_ ** 2)) and zz(sp.diff(rt_, tt) ** 2 - 4 * be ** 2 * tt ** 2 / (r0 ** 4 * rt_ ** 2)))
check("発展4 数値 v²/r0 = −2βcosθ/r0³ は、電場の r 成分の加速度と同じ大きさ",
      all(abs(sp5[i] ** 2 + 2 * so5.y[1, i] / rr5[i]) < 1e-5 for i in range(0, len(sp5), 5)))
check("発展4 誤り1 はじめの加速度のままだと t = r0²/√β で 1.50 r0（正しくは 1.41 r0）", sig(1 + 0.5, 1.5, 3) and sig(math.sqrt(2), 1.41, 3))
half = brentq(lambda T: so5.sol(T)[2], 3.0, 4.5)
check("発展4 もう一歩 振れ幅90°の周期は小さな振れの 1.18 倍、水分子と陽子で1往復 3.2e-12 s",
      sig(2 * half / (2 * math.pi), 1.18, 3) and sig(2 * half * 1.0e-18 / math.sqrt(bet), 3.2e-12))
v2 = 0.02 * math.sqrt(2)
so7 = run(90, 1 / v2, v=(v2, 0.0))
turn = np.sum(np.diff(np.sign(so7.y[0] * so7.y[3] - so7.y[1] * so7.y[2])[1:]) != 0)
check("発展4 もう一歩 v1 が2%のとき、r が 2r0 になるまでの行き来は2往復あまり（折り返しの数 4）", turn == 4)
vr, vt_, rq = sp.symbols("v_r v_t r_q", positive=True)
check("発展4 もう一歩 点電荷（−1/r）では d²(r²)/dt² = 4W/m + 2/r で、右辺が定数にならない",
      zz((2 * vr ** 2 + 2 * rq * (vt_ ** 2 / rq - 1 / rq ** 2)) - (4 * ((vr ** 2 + vt_ ** 2) / 2 - 1 / rq) + 2 / rq)))

# ══ 発展5　重なった2枚の膜は、形を隠す ════════════════════════════════
Om = 2 * pi * (1 - z / sp.sqrt(z ** 2 + a ** 2))
ph_u = tau / (2 * eps0) * (1 - z / sp.sqrt(z ** 2 + a ** 2))
check("発展5(1)(3) 円板の立体角 2π(1 − |z|/√(z²+a²)) と φ = τΩ/(4πε0)", zz(tau * Om * k_ - ph_u))


def disk(q_, d_):
    """半径1、σ/ε0 = 1 の円板から距離 d_ の軸の上のポテンシャル（円輪を直接足す）"""
    return 0.5 * quad(lambda s_: s_ / math.hypot(s_, d_), 0, 1)[0] * q_


th_ = 1e-3
two = lambda z_: disk(1, abs(z_ - th_ / 2)) + disk(-1, abs(z_ + th_ / 2))
check("発展5(3) 2枚の円板（t = a/1000）を直接足したポテンシャルが、両側とも式と合う（z = ±0.3a、±2a）",
      all(rel(two(z_), math.copysign(th_ / 2 * (1 - abs(z_) / math.hypot(z_, 1)), z_), 2e-3) for z_ in (0.3, 2.0, -0.3, -2.0)))
Ed = lambda z_: -(two(z_ + 1e-3) - two(z_ - 1e-3)) / 2e-3
check("発展5(3) すぐ外の電場は、両側とも +z 向きに τ/(2ε0a)（z = ±0.02a で直接計算）", all(rel(Ed(z_), th_ / 2, 5e-3) for z_ in (0.02, -0.02)))
check("発展5(3) E_z = τa²/(2ε0(z²+a²)^(3/2))、すぐ外で τ/(2ε0a)、0から無限までの積分は τ/(2ε0)",
      zz(-sp.diff(ph_u, z) - tau * a ** 2 / (2 * eps0 * (z ** 2 + a ** 2) ** sp.Rational(3, 2)))
      and zz(sp.limit(-sp.diff(ph_u, z), z, 0) - tau / (2 * eps0 * a)) and zz(sp.limit(ph_u, z, 0) - sp.limit(ph_u, z, sp.oo) - tau / (2 * eps0)))
check("発展5(3) 線積分の合計 τ/2ε0 + τ/2ε0 − τ/ε0 = 0", zz(tau / (2 * eps0) * 2 - tau / eps0))


def layer(P, f, n=160):
    """中心から見た半径が f(方向) の閉じた面（へこみがあってもよい）の2重の膜。τ/(4πε0) = 1、外側が +"""
    u_, w_ = np.polynomial.legendre.leggauss(n)
    v_ = 2 * math.pi * np.arange(2 * n) / (2 * n)
    U, V = np.meshgrid(u_, v_, indexing="ij")

    def pos(U, V):
        S = np.sqrt(1 - U ** 2)
        d_ = np.stack([S * np.cos(V), S * np.sin(V), U], -1)
        return d_ * f(U, V)[..., None]
    h_ = 1e-5
    pu = (pos(U + h_, V) - pos(U - h_, V)) / (2 * h_)
    pv = (pos(U, V + h_) - pos(U, V - h_)) / (2 * h_)
    dS = np.cross(pv, pu)
    P0 = pos(U, V)
    if (dS * P0).sum() < 0:
        dS = -dS
    dv = np.array(P) - P0
    return ((dv * dS).sum(-1) / np.linalg.norm(dv, axis=-1) ** 3 * w_[:, None]).sum() * math.pi / n


bean = lambda U, V: 1 + 0.55 * U ** 2 * 1.0 - 0.35 * np.cos(V) * (1 - U ** 2)  # へこみのある形
ell_ = lambda U, V: 1 / np.sqrt((1 - U ** 2) * np.cos(V) ** 2 + (1 - U ** 2) * np.sin(V) ** 2 / 1.69 + U ** 2 / 0.81)
for nm, f in (("楕円体", ell_), ("へこみのある袋", bean)):
    check(f"発展5(2) {nm}：中は 4π × (−1) で場所によらず一定、外は0",
          all(rel(layer(P, f), -4 * math.pi, 1e-4) for P in ((0.1, 0.1, -0.2), (-0.2, 0.3, 0.3))) and all(abs(layer(P, f)) < 1e-3 for P in ((2.2, 0.3, 0.4), (0.2, -2.5, 1.0))))
check("発展5(2) 半径 R の −Q と半径 R + t の +Q：中は −Qt/(4πε0R²) = −σt/ε0（t の1次）",
      zz(sp.series(Q * k_ * (1 / (R + t) - 1 / R), t, 0, 2).removeO() + Q / (4 * pi * R ** 2) * t / eps0))
check("発展5 条件 面密度の大きさをちょうど同じにした球では、外に 2τR/(ε0r) が残る（だから向かい合う電荷を等しいとする）",
      zz(sp.series(t * 0 + (4 * pi * (R + t) ** 2 - 4 * pi * R ** 2), t, 0, 2).removeO() * k_ / r - 2 * t * R / (eps0 * r)))
check("発展5(3) 100 V、1.0 mm、10 cm：中 1.0e5 V/m、外 5.0e2 V/m、比 t/(2a) = 0.50%",
      rel(100 / 1.0e-3, 1.0e5) and rel(100 / (2 * 0.10), 5.0e2) and rel(1.0e-3 / 0.20, 0.0050))
check("発展5 極限 遠くで φ → τa²/(4ε0z²) = p/(4πε0z²)、p = τπa²",
      zz(sp.limit(ph_u * z ** 2, z, sp.oo) - tau * a ** 2 / (4 * eps0)) and zz(tau * pi * a ** 2 * k_ - tau * a ** 2 / (4 * eps0)))
check("発展5 誤り3 πa²/z² は z → 0 で限りなく大きい。正しい立体角は 2π まで、遠くでは一致",
      sp.limit(Om, z, 0) == 2 * pi and zz(sp.limit(Om * z ** 2, z, sp.oo) - pi * a ** 2))
check("発展5 誤り2 逆向きにすると合計は τ/2ε0 − τ/2ε0 − τ/ε0 = −τ/ε0", zz(tau / (2 * eps0) - tau / (2 * eps0) - tau / eps0 + tau / eps0))


def cap(P, hgt, n=400):
    """縁が半径1の円、高さ hgt の球面の一部の2重の膜（外側＝上が +）。hgt = 0 は円板"""
    s_, w_ = np.polynomial.legendre.leggauss(n)
    s_, w_ = (s_ + 1) / 2, w_ / 2
    v_ = 2 * math.pi * np.arange(n) / n
    Rc = (1 + hgt ** 2) / (2 * hgt)
    zz_ = np.sqrt(Rc ** 2 - s_ ** 2) - (Rc - hgt)
    sl = s_ / np.sqrt(Rc ** 2 - s_ ** 2)
    S, V = np.meshgrid(s_, v_, indexing="ij")
    pts = np.stack([S * np.cos(V), S * np.sin(V), np.repeat(zz_[:, None], n, 1)], -1)
    nd = np.stack([sl[:, None] * np.cos(V), sl[:, None] * np.sin(V), np.ones_like(V)], -1) * S[..., None]
    dv = np.array(P) - pts
    return ((dv * nd).sum(-1) / np.linalg.norm(dv, axis=-1) ** 3 * w_[:, None]).sum() * 2 * math.pi / n


check("発展5 もう一歩 縁が同じなら、ふくらんだ膜も円板も、離れた点の値は同じ（上の点と下の点）",
      all(rel(cap(P, 0.5), cap(P, 1e-4), 1e-3) for P in ((0.4, 0.2, 1.6), (0.3, -0.5, -0.8))))

# ══ 総合1　イオンで進む宇宙船 ═════════════════════════════════════════
M, Vv, aa, dd, cR = 2.2e-25, 1.0e3, 0.050, 1.0e-3, 0.50
vi = math.sqrt(2 * E_ * Vv / M)
N = 1.0 / E_
F = N * M * vi
check("総合1(1) 速さ 3.8e4 m/s（3.81e4）、毎秒 6.25e18 個", sig(vi, 3.8e4) and sig(vi, 3.81e4, 3) and sig(N, 6.25e18, 3))
check("総合1(1) 力 NMv = Ne√(2MV/e) = 5.2e-2 N、約 5 g の重さ", sig(F, 5.2e-2) and rel(F, math.sqrt(2 * M * Vv / E_)) and sig(F / 9.8 * 1e3, 5, 1))
sgm = EPS0 * 1.0e6
check("総合1(2) 電場 1.0e6 V/m、σ = 8.9e-6 C/m²", rel(Vv / dd, 1.0e6) and 8.85e-6 * (1 - 1e-9) <= sgm < 8.95e-6)
mid = 1 - (dd / 2) / math.hypot(dd / 2, aa)
check("総合1(2) まん中の電場は平面の値より d/(2a) = 1.0% 小さい（近似なし）", sig(1 - mid, 0.010) and rel(dd / (2 * aa), 0.010))
la = 1.0 / vi
rh = la / (math.pi * aa ** 2)
check("総合1(3) λ = 2.6e-5（2.62e-5）C/m、ρ = 3.3e-3 C/m³、縁の電場 9.4e6 V/m（約9倍）",
      sig(la, 2.6e-5) and sig(la, 2.62e-5, 3) and sig(rh, 3.3e-3) and sig(2 * K * la / aa, 9.4e6) and sig(2 * K * la / aa / 1.0e6, 9, 1)
      and rel(rh * aa / (2 * EPS0), 2 * K * la / aa, 2e-3))
rho = sp.symbols("rho", positive=True)
f4 = -rho * s ** 2 / (4 * eps0)
check("総合1(4) φ = φ(0) − ρs²/(4ε0) はポアソン方程式を満たし、−dφ/ds = ρs/(2ε0)、差は λ/(4πε0)",
      zz(sp.diff(s * sp.diff(f4, s), s) / s + rho / eps0) and zz(-sp.diff(f4, s) - rho * s / (2 * eps0)) and zz(rho * a ** 2 / (4 * eps0) - rho * pi * a ** 2 * k_))
dph = K * la
check("総合1(4) 軸と縁の差 2.4e5 V、加速の約240倍", sig(dph, 2.4e5) and sig(dph / Vv, 240))
Q5 = 1.0 * Vv / K
check("総合1(5) 船の電荷の上限 1.1e-7 C、0.11 s 後、先頭は約 4.2 km", sig(Q5, 1.1e-7) and sig(Q5 / 1.0e-6, 0.11) and sig(vi * Q5 / 1.0e-6, 4.2e3))


def reach(Qs):
    """船（半径 1.0 m、電荷 −Qs）から eV で出たイオンが、どこまで行けるか（エネルギー保存、遠くは無限大）"""
    lack = K * Qs / 1.0 - Vv
    return math.inf if lack <= 0 else K * Qs / lack


check("総合1(5) 電荷が上限より1%少なければ無限遠へ、1%多ければ途中（約 100 m）で止まる", reach(0.99 * Q5) == math.inf and 95 < reach(1.01 * Q5) < 105)
Ein = lam / (2 * pi * eps0) * s * (1 / a ** 2 - 1 / b ** 2)
Eou = lam / (2 * pi * eps0) * (1 / s - s / b ** 2)
i1, i2 = sp.integrate(Ein, (s, 0, a)), sp.integrate(sp.expand(Eou), (s, a, b))
c0 = lam / (2 * pi * eps0)
check("総合1(6) 境目 s = a で電場がつながり、s = b で0", zz(Ein.subs(s, a) - Eou.subs(s, a)) and zz(Eou.subs(s, b)))
check("総合1(6) 2つの積分 (1/2 − a²/2b²)、(ln(b/a) − 1/2 + a²/2b²)、和は (λ/2πε0)ln(b/a)",
      zz(i1 - c0 * (sp.Rational(1, 2) - a ** 2 / (2 * b ** 2))) and zz(sp.expand_log(i2 - c0 * (sp.log(b) - sp.log(a) - sp.Rational(1, 2) + a ** 2 / (2 * b ** 2)), force=True))
      and zz(sp.expand_log(i1 + i2 - c0 * (sp.log(b) - sp.log(a)), force=True)))
c0n = 2 * K * la
gap = aa * (math.exp(10 / c0n) - 1)
check("総合1(6) λ/(2πε0) = 4.71e5 V、ln(b/a) ≤ 2.1e-5（2.12e-5）、b − a ≤ 1.06e-6 m（1.1e-6 m では 10 V をこえる）",
      sig(c0n, 4.71e5, 3) and sig(10 / c0n, 2.1e-5) and sig(10 / c0n, 2.12e-5, 3) and sig(gap, 1.06e-6, 3) and c0n * math.log(1 + 1.1e-6 / aa) > 10 > c0n * math.log(1 + 1.06e-6 / aa))
edge = c0n * math.log(cR / aa)
check("総合1(7) 縁 1.1e6 V（1.08e6）、軸 1.3e6 V（ln10 = 2.30）",
      sig(edge, 1.1e6) and sig(4.71e5 * 2.30, 1.08e6, 3) and sig(edge + dph, 1.3e6) and sig(1.08e6 + 2.4e5, 1.3e6))
nn = 4000
sg = np.linspace(0, cR, nn + 1)
rhs_ = np.where(sg < aa, rh, 0.0)
rhs_[np.isclose(sg, aa)] = rh / 2
hh = sg[1] - sg[0]
Am = np.zeros((3, nn))
bm = -rhs_[:nn] / (1 / (4 * math.pi * K)) * hh ** 2
for i in range(nn):
    if i == 0:
        Am[1, 0], Am[0, 1] = -4.0, 4.0
    else:
        sp_, sm_ = 1 + hh / (2 * sg[i]), 1 - hh / (2 * sg[i])
        Am[1, i] = -2.0
        if i + 1 < nn:
            Am[0, i + 1] = sp_
        Am[2, i - 1] = sm_
sol = solve_banded((1, 1), Am, bm)
check("総合1(7) 管の中のポアソン方程式を差分で直接解いた軸の値・縁の値と一致", rel(sol[0], edge + dph, 3e-3) and rel(sol[int(round(aa / hh))], edge, 3e-3))
q8, L8 = 1.1e-7, 10.0
p8 = q8 * L8
Ed8 = 2 * K * p8 / 100 ** 3
ex8 = K * q8 * (1 / 95 ** 2 - 1 / 105 ** 2)
check("総合1(8) p = 1.1e-6 C·m、100 m で 2.0e-2 V/m、船だけなら 9.9e-2 V/m（約5分の1）、引く力 1.1e-6 N",
      rel(p8, 1.1e-6) and sig(Ed8, 2.0e-2) and sig(K * q8 / 100 ** 2, 9.9e-2) and rel(Ed8 / (K * q8 / 100 ** 2), 0.2) and sig(K * q8 ** 2 / 100, 1.1e-6))
check("総合1 数値 近似なし 1.99e-2 V/m、ずれ 0.5%、弱い束の軸と縁の差 0.24 V", sig(ex8, 1.99e-2, 3) and sig(ex8 / Ed8 - 1, 0.005, 1) and sig(K * 1.0e-6 / vi, 0.24))
check("総合1 誤り1 毎秒 1.0e3 J ÷ v = 2.6e-2 N で、正しい値の半分", sig(Vv / vi, 2.6e-2) and rel(Vv / vi / F, 0.5))
check("総合1 誤り2 船の電荷 1.1e-7 C の球面のポテンシャルは −1.0e3 V（−9.9e2 V）", rel(K * 1.1e-7, 1.0e3, 0.02))
out = lambda x_: c0n * (math.log(1 + x_) - 0.5 + 1 / (2 * (1 + x_) ** 2)) - 10
gw_ = aa * brentq(out, 1e-6, 0.5)
check("総合1 誤り3 はみ出した部分だけを積分すると b − a = 0.23 mm、約200倍", sig(gw_ * 1e3, 0.23) and sig(gw_ / gap, 200, 1))


def spread():
    """網を出た束の縁のイオン。長さあたりの電荷 λ を保って広がる。半径が a から 2a になるまでの時間"""
    so_ = solve_ivp(lambda _, y: [y[1], E_ / M * 2 * K * la / y[0]], (0, 1e-6), [aa, 0.0], rtol=1e-10, atol=1e-14,
                    events=lambda _, y: y[0] - 2 * aa)
    return so_.t_events[0][0]


check("総合1 もう一歩 縁のイオンが横へ a = 50 mm 広がるあいだに、前へ約 5 mm", sig(vi * spread() * 1e3, 5, 1))
check("総合1 極限 b → a で0、b → ∞ で限りなく大きい", math.isclose(c0n * math.log(1.0), 0) and c0n * math.log(1e9) > 9e6)

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
