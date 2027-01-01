#!/usr/bin/env python3
"""問題集 第18巻「静電場Ⅱ」発展1〜5・総合1 の検算。
問題文の答え・解説の途中の結果・よくある誤りの値・確かめの極限・ヒントと図の中の数を、解説の式をなぞらずに確かめる。
式は SymPy で、値は数値（数値積分、運動方程式を小さな刻みで追う計算、連立方程式）で確かめる。
使い方: python3 -B ja/problems/p18/checks/check_p18_hatten.py   （各行が OK なら合格）"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad
from scipy.optimize import brentq, minimize_scalar

Rat = sp.Rational
pi = sp.pi
EPS0 = 8.85e-12
FPE = 4 * math.pi * EPS0
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(a - b)) == 0


def close(a, b, rel=1e-6, abs_=1e-12):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def sig(u, n, s):
    """丸める前の値 u を有効数字 n けたに四捨五入すると s になるか"""
    return math.isclose(float(f"{float(u):.{n - 1}e}"), float(s), rel_tol=1e-12)


a, b, c, d, h, r, R, s, q, Q, V, x, y, z, u, K0, kap = sp.symbols("a b c d h r R s q Q V x y z u K_0 kappa", positive=True)
e0 = sp.symbols("epsilon_0", positive=True)
kc = 1 / (4 * pi * e0)

# ══ 発展1　静電容量をはさみうちにする ══════════════════════════════
# (1) U − U0 = (ε0/2)∫|E − E0|²：半径1の導体球で、いろいろな球対称の試しの並べ方（単位 Q²/(4πε0R)、E は 1/(4πε0)·Q/R² 単位）
for name, frac in (("一様", lambda t: t**3), ("ρ∝r", lambda t: t**4), ("ρ∝1/r", lambda t: t**2)):
    U = 0.5 * (quad(lambda t: (frac(t) / t**2) ** 2 * t**2, 1e-9, 1)[0] + 1)  # 外は1/t²の場で 1/2
    W = 0.5 * quad(lambda t: (frac(t) / t**2) ** 2 * t**2, 1e-9, 1)[0]
    check(f"発展1 (1) 球の中に {name} に広げたとき、U − U0 = 差の電場のエネルギー（{U - 0.5:.4f}）で正", close(U - 0.5, W, 1e-9) and U > 0.5)
# 球対称でない試し：球面の上に σ ∝ 1 + β cosθ（全電荷は同じ）。増える分は cosθ の成分のエネルギー（中 E 一様・外 双極子）
be = 0.8
# 面電荷 β cosθ/(4π) の静電エネルギー：φ = β cosθ/3（kQ/R 単位、R = 1）→ (1/2)∫σφ
dU = 0.5 * quad(lambda t: be * math.cos(t) / (4 * math.pi) * be * math.cos(t) / 3 * 2 * math.pi * math.sin(t), 0, math.pi)[0]
Ein = be / 3  # 中の一様な場
Wd = (1 / (8 * math.pi)) * (Ein**2 * 4 * math.pi / 3 + quad(lambda t: quad(lambda rr: (Ein**2 / rr**6) * (4 * math.cos(t) ** 2 + math.sin(t) ** 2) * 2 * math.pi * rr**2 * math.sin(t), 1, np.inf)[0], 0, math.pi)[0])
check("発展1 (1) 球面の上で片よらせた並べ方でも、U − U0 = 差の電場のエネルギーで正", close(dU, Wd, 1e-7) and dU > 0)
check("発展1 確かめ 一様な球 3Q²/(20πε0R) − Q²/(8πε0R) = Q²/(40πε0R) = 球の中の電場のエネルギー",
      eq(3 * Q**2 / (20 * pi * e0 * R) - Q**2 / (8 * pi * e0 * R), Q**2 / (40 * pi * e0 * R))
      and eq(sp.integrate(e0 / 2 * (Q * r * kc / R**3) ** 2 * 4 * pi * r**2, (r, 0, R)), Q**2 / (40 * pi * e0 * R)))
# 平均値の性質：半径1の球面の上の、中心から D の点電荷のポテンシャルの平均 = 1/D
for D in (2.0, 4.0, 6.0):
    av = 0.5 * quad(lambda t: math.sin(t) / math.sqrt(1 + D * D - 2 * D * math.cos(t)), 0, math.pi)[0]
    check(f"発展1 (3) 球面の上のポテンシャルの平均 = 1/D（D = {D:g}r）", close(av, 1 / D, 1e-9))
cen = [0, 2, 4, 6]
pairs = [cen[j] - cen[i] for i in range(4) for j in range(i + 1, 4)]
check("発展1 (3) 組は6つ：2r が3組、4r が2組、6r が1組", len(pairs) == 6 and sorted(pairs) == [2, 2, 2, 4, 4, 6])
Us = Rat(4, 2) + sum(Rat(1, D) for D in pairs)
check("発展1 (3) U = q²/(4πε0r)×25/6 = Q²/(4πε0r)×25/96", Us == Rat(25, 6) and Us / 16 == Rat(25, 96))
low = 1 / (2 * Us / 16)
check("発展1 (3) 下の限り 96/50 = 1.92 倍、上の限り 4 倍（中心から端まで 4r）", low == Rat(96, 50) == Rat(48, 25) and float(low) == 1.92 and (6 + 2) / 2 == 4)
base = FPE * 0.20
check("発展1 (3) 4πε0r = 2.224e-11 F、1.92倍 4.270e-11 F（以上）、4倍 8.897e-11 F", sig(base, 4, 2.224e-11) and abs(1.92 * base - 4.270e-11) < 1e-14 and sig(4 * base, 4, 8.897e-11))
check("発展1 (3) 切り捨て 42 pF、切り上げ 89 pF", math.floor(1.92 * base * 1e12) == 42 and math.ceil(4 * base * 1e12) == 89)
check("発展1 (3) V²/2 = 5.0e7 V²、2.13e-3 J（切り捨て）と 4.45e-3 J、2.1 mJ 以上 4.5 mJ 以下",
      close(0.5e8, 5.0e7) and math.floor(1.92 * base * 5e7 * 1e5) == 213 and sig(4 * base * 5e7, 3, 4.45e-3) and math.floor(1.92 * base * 5e7 * 1e4) == 21 and math.ceil(4 * base * 5e7 * 1e4) == 45)


def chain_cap(ns, lmax, npt):
    """ふれ合う ns 個の導体球の静電容量（4πε0r 単位）。球ごとの多重極の和を、表面でポテンシャル1に合わせる"""
    ce = [2.0 * i for i in range(ns)]
    th = np.linspace(0, math.pi, npt + 2)[1:-1]
    rows, rhs = [], []
    for ci in ce:
        zt, st = ci + np.cos(th), np.sin(th)
        cols = []
        for cj in ce:
            dz = zt - cj
            rj = np.sqrt(dz**2 + st**2)
            Pl = np.polynomial.legendre.legvander(dz / rj, lmax)
            cols.append(Pl / rj[:, None] ** (np.arange(lmax + 1) + 1))
        rows.append(np.hstack(cols))
        rhs.append(np.ones_like(th))
    so = np.linalg.lstsq(np.vstack(rows), np.concatenate(rhs), rcond=1e-12)[0]
    return sum(so[i * (lmax + 1)] for i in range(ns))


c2, c4 = chain_cap(2, 30, 150), chain_cap(4, 30, 150)
check(f"発展1 もう一歩 本当の値は約 {c4:.3f}×4πε0r（2.02）、45 pF、下の限りは5%低い（同じ計算で2球の 2ln2 を再現）",
      close(c2, 2 * math.log(2), 1e-6) and sig(c4, 3, 2.02) and sig(c4 * base, 2, 4.5e-11) and round((1 - 1.92 / c4) * 100) == 5 and 1.92 < c4 < 4)
M4 = np.array([[1.0 if i == j else 1 / abs(cen[i] - cen[j]) for j in range(4)] for i in range(4)])
qs = np.linalg.solve(M4, np.ones(4))
check("発展1 もう一歩 両端に多めに分けると、下の限りは 1.96 倍まで", sig(qs.sum(), 3, 1.96) and qs[0] > qs[1] and qs[3] > qs[2])
check("発展1 誤り1 球の中に一様に広げると Q²/(2U) = 4πε0R の 5/6 倍", eq(Q**2 / (2 * 3 * Q**2 / (20 * pi * e0 * R)), Rat(5, 6) * 4 * pi * e0 * R))
check("発展1 誤り2 半径4rの球面に一様に広げると、Q²/(2U) は4倍", eq(Q**2 / (2 * Q**2 / (8 * pi * e0 * 4 * r)), 4 * 4 * pi * e0 * r))
check("発展1 誤り3 自分の分だけなら U = Q²/(32πε0r)、Q²/(2U) は4倍（並列の値）", eq(4 * (Q / 4) ** 2 / (8 * pi * e0 * r), Q**2 / (32 * pi * e0 * r)) and eq(Q**2 / (2 * Q**2 / (32 * pi * e0 * r)), 16 * pi * e0 * r))

# ══ 発展2　2つの状態をくらべる ════════════════════════════════════
# (1) を同心の導体球（半径1）と球殻（半径3の薄い殻）、外の電荷は半径2と5の球面に一様（球対称）で、2つの状態で確かめる（k = 1）
def state(Q1, Q2, m2, m5):
    shells = [(1.0, Q1), (2.0, m2), (3.0, Q2), (5.0, m5)]
    return lambda t: sum(ch / max(t, rad) for rad, ch in shells)
A1, A2 = (0.7, -1.3, 2.1, 0.4), (-0.5, 0.9, 0.3, -1.7)
p1, p2 = state(*A1), state(*A2)
lhs = A1[0] * p2(1) + A1[1] * p2(3) + A1[2] * p2(2) + A1[3] * p2(5)
rhs = A2[0] * p1(1) + A2[1] * p1(3) + A2[2] * p1(2) + A2[3] * p1(5)
def Efun(A):
    return lambda t: (A[0] if t > 1 else 0) / t**2 + ((A[2] if t > 2 else 0) + (A[1] if t > 3 else 0) + (A[3] if t > 5 else 0)) / t**2
f1, f2 = Efun(A1), Efun(A2)
ee = sum(quad(lambda t: f1(t) * f2(t) * t**2, lo, hi)[0] for lo, hi in ((1, 2), (2, 3), (3, 5), (5, np.inf)))
check("発展2 (1) 導体球と球殻と外の電荷で、両辺が等しく、ε0∫E·E′dV にも等しい", close(lhs, rhs, 1e-12) and close(lhs, ee, 1e-8))
# (2) 球：像を使わず、球の上の電荷を cosθ の級数で解く。P は中心から a = 1.7（R = 1、k = 1）
aa = 1.7
qs_l0 = -1 / aa  # l = 0 の成分：接地条件 Q/R + q/a = 0
def sph_pot(t, n=60):
    # 接地した球の電荷がつくる、中心から r = R の面のポテンシャル：q の展開を項ごとに打ち消す
    Pn = np.polynomial.legendre.legvander(np.array([math.cos(t)]), n)[0]
    return -sum(Pn[l] / aa ** (l + 1) for l in range(n + 1))
tt = 0.9
check("発展2 (2) 接地した球：q の展開を項ごとに打ち消すと、l=0 の電荷は −qR/a = −q f", close(sph_pot(tt), -1 / math.sqrt(1 + aa**2 - 2 * aa * math.cos(tt)), 1e-9) and close(qs_l0, -(1 / aa)))
check("発展2 (2) 電荷0の球のポテンシャル q f/C = q/(4πε0a)、接地した球 −qR/a", eq(q * (R / a) / (4 * pi * e0 * R), kc * q / a) and eq(-q * (R / a), -q * R / a))
check("発展2 (2) 式：Q V′ + q f V′ = 0 → −q f、q f V′ = C V′ V → q f/C", eq(sp.solve(sp.Symbol("Qx") * V + q * z * V, sp.Symbol("Qx"))[0], -q * z) and eq(sp.solve(q * z * V - c * V * sp.Symbol("Vx"), sp.Symbol("Vx"))[0], q * z / c))
# (3) q を半径 s の円筒に広げて直接解く（長さあたり）。導線 a、管 b をポテンシャル0に
def coax(ra, rb, rs):
    # あいだの電場：a<ρ<s で Q1/(2πε0ρ)、s<ρ<b で (Q1+1)/(2πε0ρ)。導線から管までの線積分が0
    Q1 = -math.log(rb / rs) / (math.log(rs / ra) + math.log(rb / rs))
    integ = quad(lambda p: Q1 / p, ra, rs)[0] + quad(lambda p: (Q1 + 1) / p, rs, rb)[0]
    return Q1, -1 - Q1, integ
for (ra, rb, rs) in ((1, 400, 10), (0.3, 5, 1.7), (1, 2, 1.1)):
    Q1, Q2, integ = coax(ra, rb, rs)
    check(f"発展2 (3) 導線 −ln(b/s)/ln(b/a)、管 −ln(s/a)/ln(b/a)（a={ra}, b={rb}, s={rs}）。線積分0、合計 −q", abs(integ) < 1e-10 and close(Q1, -math.log(rb / rs) / math.log(rb / ra), 1e-12) and close(Q2, -math.log(rs / ra) / math.log(rb / ra), 1e-12))
# 点電荷でも：2つの状態の式に使う相手の状態がラプラス方程式を満たす
X, Y = sp.symbols("X Y", real=True)
ph = sp.log(b / sp.sqrt(X**2 + Y**2)) / sp.log(b / a)
check("発展2 (3) 相手の状態 ln(b/s)/ln(b/a) はラプラス方程式を満たし、s=a で1、s=b で0", eq(sp.diff(ph, X, 2) + sp.diff(ph, Y, 2), 0) and eq((sp.log(b / s) / sp.log(b / a)).subs(s, a), 1) and (sp.log(b / s)).subs(s, b) == 0)
check("発展2 (3) ln 400 = 5.99、ln 10 = 2.303、s=10a で 0.38（約4割）", sig(math.log(400), 3, 5.99) and sig(math.log(10), 4, 2.303) and sig(2.303 / 5.99, 2, 0.38) and sig(math.log(10) / math.log(400), 2, 0.38) and close(1e-2 / 25e-6, 400))
check("発展2 (3) 半分は s=√(ab)=0.50 mm = 0.05b、10a = 0.25 mm は b の 2.5%", close(math.sqrt(25e-6 * 1e-2), 5.0e-4) and close(5e-4 / 1e-2, 0.05) and close(10 * 25e-6, 0.25e-3) and close(0.25e-3 / 1e-2, 0.025))
check("発展2 確かめ d = R/100 なら f = 0.990、R→∞ で 1", sig(1 / 1.01, 3, 0.990) and sp.limit(R / (R + d), R, sp.oo) == 1)
check("発展2 確かめ s→a で導線 −q、s→b で管 −q、P が表面で f=1、遠くで0", eq((-sp.log(b / s) / sp.log(b / a)).subs(s, a), -1) and eq((-sp.log(s / a) / sp.log(b / a)).subs(s, b), -1) and (R / a).subs(a, R) == 1 and sp.limit(R / a, a, sp.oo) == 0)
check("発展2 誤り1 距離に比例とすると 9/399 ≈ 0.023", sig((10 - 1) / (400 - 1), 2, 0.023))

# ══ 発展3　線分の電荷から、細長い導体を解く ════════════════════════
def seg(sx, zz, cc):
    """φ/(Q/(4πε0))"""
    return quad(lambda w: 1 / math.sqrt(sx**2 + (zz - w) ** 2), -cc, cc, limit=200)[0] / (2 * cc)
for sx, zz, cc in ((0.7, 0.4, 1.0), (0.2, 1.6, 1.0), (1.5, -0.8, 0.6), (0.05, 0.0, 1.0), (1e-9, 1.3, 1.0)):
    r1, r2 = math.hypot(sx, zz + cc), math.hypot(sx, zz - cc)
    L = r1 + r2
    check(f"発展3 (1) φ = Q/(8πε0c)·ln((ℓ+2c)/(ℓ−2c)) が数値積分と一致（s={sx:g}, z={zz}, c={cc}）", close(seg(sx, zz, cc), math.log((L + 2 * cc) / (L - 2 * cc)) / (2 * cc), 1e-7))
el, de = sp.symbols("ell delta", positive=True)
check("発展3 (1) 分子・分母の因数分解", eq((el - de) / 2 + c - el * de / (4 * c), (el + 2 * c) * (2 * c - de) / (4 * c)) and eq((el + de) / 2 - c - el * de / (4 * c), (el - 2 * c) * (2 * c - de) / (4 * c)))
check("発展3 (1) 途中の形 (2cℓ−2cδ+4c²−ℓδ)、(2cℓ+2cδ−4c²−ℓδ)", eq((el + 2 * c) * (2 * c - de), 2 * c * el - 2 * c * de + 4 * c**2 - el * de) and eq((el - 2 * c) * (2 * c - de), 2 * c * el + 2 * c * de - 4 * c**2 - el * de))
check("発展3 (1) r1²−r2² = 4cz", eq((z + c) ** 2 - (z - c) ** 2, 4 * c * z))
# (2) 楕円の上で φ が一定
an, bn = 1.0, 0.6
cn = math.sqrt(an**2 - bn**2)
vals = [seg(bn * math.cos(t), an * math.sin(t), cn) for t in (0.0, 0.5, 1.1, 1.5)]
Vn = math.log((an + cn) / (an - cn)) / (2 * cn)
check("発展3 (2) 楕円（長半径 a、短半径 b）の上で φ は一定で Q/(8πε0c)·ln((a+c)/(a−c))", all(close(v, Vn, 1e-8) for v in vals))
C3 = 8 * pi * e0 * c / sp.log((a + c) / (a - c))
check("発展3 (2) c→0 で 4πε0a", eq(sp.limit(C3, c, 0), 4 * pi * e0 * a))
def cap3(av, bv):
    cv = math.sqrt(av * av - bv * bv)
    return 2 * cv / math.log((av + cv) / (av - cv)), cv / math.log((av + cv) / bv), av / math.log(2 * av / bv)
check("発展3 (2) 2つの形が等しく、a ≫ b で a/ln(2a/b)（4πε0 単位）に近づく", all(close(cap3(1, t)[0], cap3(1, t)[1], 1e-9) for t in (0.8, 0.3, 0.01)) and close(cap3(1, 1e-2)[0], cap3(1, 1e-2)[2], 1e-3) and close(cap3(1, 1e-4)[0], cap3(1, 1e-4)[2], 1e-7))
# (3) 電場：線分の電荷から直接積分
ez = quad(lambda w: 1 / (an - w) ** 2, -cn, cn)[0] / (2 * cn)
es = quad(lambda w: bn / (bn**2 + w**2) ** 1.5, -cn, cn)[0] / (2 * cn)
check("発展3 (3) 先 Q/(4πε0b²)、横腹 Q/(4πε0ab)、比 a/b（クーロンの法則の積分）", close(ez, 1 / bn**2, 1e-9) and close(es, 1 / (an * bn), 1e-9) and close(ez / es, an / bn, 1e-9))
check("発展3 (3) z 軸の上 Q/(4πε0(z²−c²))、z=0 の面 Q/(4πε0 s u)", eq((1 / (z - c) - 1 / (z + c)) / (2 * c), 1 / (z**2 - c**2)) and close(quad(lambda w: 1.7 / (1.7**2 + w * w) ** 1.5, -1, 1)[0] / 2, 1 / (1.7 * math.hypot(1.7, 1)), 1e-9))
k9 = 8.99e9
check("発展3 (3) ln 200 = 5.30、Q = 3.3e-8 C、C = 2.1e-11 F、V = 1.6e3 V", sig(math.log(200), 3, 5.30) and sig(1e-4 * 3e6 / k9, 2, 3.3e-8) and sig(1 / (k9 * 5.30), 2, 2.1e-11) and sig(1e-4 * 3e6 * 5.30, 2, 1.6e3))
check("発展3 (3) 近似しない静電容量でも 21 pF・1.6e3 V", sig(cap3(1, .01)[0] / k9, 2, 2.1e-11) and sig(1e-4 * 3e6 / cap3(1, .01)[0], 2, 1.6e3))
check("発展3 確かめ 半径 1.0 m の球は 3.0e6 V、約 1900 分の1", sig(3.0e6 / 1590, 2, 1900))
check("発展3 確かめ 遠くで φ→Q/(4πε0r)：ln((ℓ+2c)/(ℓ−2c)) ≈ 4c/ℓ", sp.limit(sp.log((el + 2 * c) / (el - 2 * c)) * el / (4 * c), el, sp.oo) == 1)
ec = math.sqrt(1 - 1e-4)
area = 2 * math.pi * 1e-4 * (1 + 1 / (0.01 * ec) * math.asin(ec))
Qn = 1e-4 * 3e6 / k9
check("発展3 誤り2 表面積 0.099 m²、一様なら 3.8e4 V/m、先の約 80 分の1（78.6…）、横腹は 3.0e4 V/m", sig(area, 2, 0.099) and sig(Qn / EPS0 / area, 2, 3.8e4) and 75 < 3e6 / (Qn / EPS0 / area) < 85 and close(3e6 * 0.01, 3.0e4))
check("発展3 誤り3 a − c ≈ b²/(2a) = 5.0e-5 m", sig(1 - ec, 2, 5.0e-5) and close(1e-4 / 2, 5e-5))
# もう一歩：輪切りの電荷が一様（σ を表面のすぐ外の電場から）
def sigma_band(t0, t1):
    # 表面を z = a sin t、s = b cos t と表す。σ = ε0 E_n、E は線分の電荷の場
    def f(t):
        sv, zv = bn * math.cos(t), an * math.sin(t)
        Es = quad(lambda w: sv / (sv**2 + (zv - w) ** 2) ** 1.5, -cn, cn)[0] / (2 * cn)
        Ez = quad(lambda w: (zv - w) / (sv**2 + (zv - w) ** 2) ** 1.5, -cn, cn)[0] / (2 * cn)
        ns, nz = math.cos(t) / bn, math.sin(t) / an
        nn = math.hypot(ns, nz)
        return (Es * ns + Ez * nz) / nn * 2 * math.pi * sv * math.hypot(bn * math.sin(t), an * math.cos(t)) / (4 * math.pi)
    return quad(f, t0, t1)[0]
check("発展3 もう一歩 どの輪切りの表面の電荷も Q dz/(2a)", all(close(sigma_band(math.asin(p0), math.asin(p1)), (p1 - p0) / 2, 1e-6) for p0, p1 in ((0, 0.2), (0.3, 0.5), (0.7, 0.9))))

# ══ 発展4　回る鞍 ═════════════════════════════════════════════════
xr, yr = sp.symbols("x y", real=True)
V0, r0, w0, Om, lam, m, t = sp.symbols("V_0 r_0 omega_0 Omega lambda m t", positive=True)
ph4 = V0 * (xr**2 - yr**2) / (2 * r0**2)
check("発展4 (1) ラプラス方程式と、電極の上の ±V0/2", eq(sp.diff(ph4, xr, 2) + sp.diff(ph4, yr, 2), 0) and eq(ph4.subs(xr, sp.sqrt(yr**2 + r0**2)), V0 / 2) and eq(ph4.subs(yr, sp.sqrt(xr**2 + r0**2)), -V0 / 2))
check("発展4 (1) 力 −q∇φ/m = (−ω0²x, +ω0²y)、ω0² = qV0/(mr0²)", eq(-q / m * sp.diff(ph4, xr), -q * V0 / (m * r0**2) * xr) and eq(-q / m * sp.diff(ph4, yr), q * V0 / (m * r0**2) * yr))
Xv, Yv, vX, vY = sp.symbols("X Y v_X v_Y", real=True)
om, vp = sp.Matrix([0, 0, Om]), sp.Matrix([vX, vY, 0])
check("発展4 (2) コリオリ力 (2mΩẎ, −2mΩẊ)、遠心力 mΩ²(X, Y)", (-2 * m * om.cross(vp) - sp.Matrix([2 * m * Om * vY, -2 * m * Om * vX, 0])).norm() == 0 and sp.simplify(-m * om.cross(om.cross(sp.Matrix([Xv, Yv, 0]))) - m * Om**2 * sp.Matrix([Xv, Yv, 0])) == sp.zeros(3, 1))
Mx = sp.Matrix([[lam**2 - Om**2 + w0**2, -2 * Om * lam], [2 * Om * lam, lam**2 - Om**2 - w0**2]])
check("発展4 (2) 行列式 = (λ²−Ω²)² − ω0⁴ + 4Ω²λ² = (λ²+Ω²)² − ω0⁴", eq(Mx.det(), (lam**2 - Om**2) ** 2 - w0**4 + 4 * Om**2 * lam**2) and eq(Mx.det(), (lam**2 + Om**2) ** 2 - w0**4))
uu = sp.symbols("u", positive=True)
check("発展4 (2) Ω=ω0 で X=ut、Y=u/ω0 は解", eq(sp.diff(uu * t, t, 2), 2 * w0 * sp.diff(uu / w0, t)) and eq(sp.diff(uu / w0, t, 2), 2 * w0**2 * uu / w0 - 2 * w0 * sp.diff(uu * t, t)))


def lab(Omega, st0, T, n=20000):
    """止まった座標系で運動方程式を直接追う（ω0 = 1）。軸からのいちばん遠い距離"""
    st = np.array(st0, float)
    dt = T / n
    def f(tm, v):
        co, si = math.cos(Omega * tm), math.sin(Omega * tm)
        XX, YY = co * v[0] + si * v[1], -si * v[0] + co * v[1]
        return np.array([v[2], v[3], -co * XX - si * YY, -si * XX + co * YY])
    far, tm = 0.0, 0.0
    for _ in range(n):
        k1 = f(tm, st); k2 = f(tm + dt / 2, st + dt / 2 * k1); k3 = f(tm + dt / 2, st + dt / 2 * k2); k4 = f(tm + dt, st + dt * k3)
        st = st + dt / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        tm += dt
        far = max(far, math.hypot(st[0], st[1]))
        if far > 1e6:
            break
    return far, st


check("発展4 (2) 止まった座標系で直接追うと、Ω=0.8ω0 では離れ、1.2ω0 ではとどまる（図2の2つ）", lab(0.8, (0.5, 0.5, 0, 0), 20)[0] > 1e3 and lab(1.2, (0.5, 0.5, 0, 0), 200)[0] < 2)
check("発展4 (2) Ω=ω0 では時間に比例して離れる解がある（回る座標系の速さ u=0.01）", 1.9 < lab(1.0, (0, 0.01, 0, 0), 200)[0] < 2.1)
def modal(Omega, T, x0=0.5, y0=0.5):
    mu, nu = math.sqrt(1 + Omega**2), math.sqrt(abs(1 - Omega**2))
    S, C = (math.sinh(nu * T), math.cosh(nu * T)) if Omega < 1 else (math.sin(nu * T), math.cos(nu * T))
    Xm, Ym = x0 * math.cos(mu * T) + Omega / nu * y0 * S, -Omega / mu * x0 * math.sin(mu * T) + y0 * C
    return Xm * math.cos(Omega * T) - Ym * math.sin(Omega * T), Xm * math.sin(Omega * T) + Ym * math.cos(Omega * T)
check("発展4 図2 の式が、直接追った軌道と一致", all(max(abs(lab(o, (0.5, 0.5, 0, 0), T)[1][i] - modal(o, T)[i]) for i in (0, 1)) < 1e-6 for o, T in ((0.8, 3.2), (1.2, 40))))
w2 = 1.6e-19 * 66 / (6.6e-26 * 1e-6)
check("発展4 (3) ω0² = 1.6e14、ω0 = 1.3e7（1.26e7）rad/s、毎秒 2.0e6 回転", close(w2, 1.6e14, 1e-9) and sig(math.sqrt(w2), 2, 1.3e7) and sig(math.sqrt(w2), 3, 1.26e7) and sig(math.sqrt(w2) / (2 * math.pi), 2, 2.0e6))
check("発展4 (3) Ω>ω0 では、電場の力と遠心力の和は X・Y とも外向き", all((o**2 - 1) > 0 and (o**2 + 1) > 0 for o in (1.01, 1.2, 3)))
mu = sp.sqrt(Om**2 + w0**2)
Xs, Ys = d * sp.cos(mu * t), -Om / mu * d * sp.sin(mu * t)
check("発展4 確かめ x 軸の上から静かに放した運動：2つの運動方程式と初期条件", eq(sp.diff(Xs, t, 2), (Om**2 - w0**2) * Xs + 2 * Om * sp.diff(Ys, t)) and eq(sp.diff(Ys, t, 2), (Om**2 + w0**2) * Ys - 2 * Om * sp.diff(Xs, t)) and Xs.subs(t, 0) == d and Ys.subs(t, 0) == 0 and eq(sp.diff(Xs, t).subs(t, 0), 0) and eq(sp.diff(Ys, t).subs(t, 0), -Om * d))
check("発展4 確かめ その振れ幅は d をこえない（Ω/μ < 1）、両辺は −(Ω²+ω0²)X", eq(sp.diff(Xs, t, 2), -(Om**2 + w0**2) * Xs) and lab(0.3, (1, 0, 0, 0), 12)[0] <= 1 + 1e-6)
nu = sp.symbols("nu", positive=True)  # ν² = ω0² − Ω²
Yb, Xb = d * sp.cosh(nu * t), Om / nu * d * sp.sinh(nu * t)
w0n = sp.sqrt(nu**2 + Om**2)
check("発展4 誤り3 y 軸の上から静かに放すと Y = d cosh(√(ω0²−Ω²)t)", eq(sp.diff(Yb, t, 2), (Om**2 + w0n**2) * Yb - 2 * Om * sp.diff(Xb, t)) and eq(sp.diff(Xb, t, 2), (Om**2 - w0n**2) * Xb + 2 * Om * sp.diff(Yb, t)) and eq(sp.diff(Xb, t).subs(t, 0), Om * d))
check("発展4 誤り2 Ω − √(Ω²−ω0²) ≈ ω0²/(2Ω)（Ω が大きいとき）", sp.limit((Om - sp.sqrt(Om**2 - w0**2)) * 2 * Om / w0**2, Om, sp.oo) == 1)
check("発展4 確かめ Ω→0 で λ² = ±ω0²、ω0→0 で (λ²+Ω²)² = 0", eq(Mx.det().subs(Om, 0), lam**4 - w0**4) and eq(Mx.det().subs(w0, 0), (lam**2 + Om**2) ** 2))

# ══ 発展5　電荷0の粒が、イオンをつかまえる ═════════════════════════
Fr = kc * q * (-(q * R / r) / (r - R**2 / r) ** 2 + (q * R / r) / r**2)
U5 = -q**2 * R**3 / (8 * pi * e0 * r**2 * (r**2 - R**2))
check("発展5 (1) −dU/dr が2つの像からの力、無限遠で0", eq(sp.simplify(-sp.diff(U5, r) - Fr), 0) and sp.limit(U5, r, sp.oo) == 0)
check("発展5 (1) 力の2つめの形と、かっこの通分", eq(sp.simplify(Fr + q**2 * R * kc * (r / (r**2 - R**2) ** 2 - 1 / r**3)), 0) and eq(sp.simplify(1 / (r**2 - R**2) - 1 / r**2 - R**2 / (r**2 * (r**2 - R**2))), 0))
check("発展5 (1) 2つの積分（数値）", close(quad(lambda t: t / (t * t - 1) ** 2, 1.5, np.inf)[0], 1 / (2 * 1.25), 1e-8) and close(quad(lambda t: t**-3, 1.5, np.inf)[0], 1 / (2 * 2.25), 1e-8))
phi_im = kc * (-(q * R / r) / (r - R**2 / r) + (q * R / r) / r)
check("発展5 (1) U は「q × 像のポテンシャル」のちょうど半分", eq(sp.simplify(U5 - q * phi_im / 2), 0))
K = sp.symbols("K", positive=True)
kapS = q**2 * R**3 / (8 * pi * e0 * K)
check("発展5 (2) U = −K0κ/(r²(r²−R²))、G の平方完成", eq(U5, -K * kapS / (r**2 * (r**2 - R**2))) and eq(R**2 + 2 * sp.sqrt(kap) + (sp.sqrt(y) - sp.sqrt(kap) / sp.sqrt(y)) ** 2, R**2 + y + kap / y))
check("発展5 (2) S = πR²(1+√(q²/(2πε0RK0)))、4κ/R⁴ = q²/(2πε0RK0)", eq(4 * kapS / R**4, q**2 / (2 * pi * e0 * R * K)))
G = lambda xx: xx**2 + 1 / (xx**2 - 1)
mn = minimize_scalar(G, bounds=(1.01, 5), method="bounded")
check("発展5 図2 κ=R⁴ で G の最小は r=√2R で 3R²、r²=1.5R² と 3R² では 3.5R²", close(mn.x, math.sqrt(2), 1e-4) and close(mn.fun, 3, 1e-8) and close(G(math.sqrt(1.5)), 3.5) and close(G(math.sqrt(3)), 3.5))


def ion(b2, dip=False, ka=1.0):
    """R=1、v0=1、m=1。運動方程式を直接追い、粒にふれるか（dip なら中心に落ちこむか）"""
    st = np.array([-60.0, math.sqrt(b2), 1.0, 0.0])
    def f(v):
        r2 = v[0] ** 2 + v[1] ** 2
        g = (0.5 * ka * 2 / r2**3) if dip else 0.5 * ka * (2 * r2 - 1) / (r2 * (r2 - 1)) ** 2
        return np.array([v[2], v[3], -2 * g * v[0], -2 * g * v[1]])
    for _ in range(200000):
        r2 = st[0] ** 2 + st[1] ** 2
        if r2 < (0.05 if dip else 1.01):
            return True
        if st[0] ** 2 + st[1] ** 2 > 4000:
            return False
        dt = min(0.05, 0.02 * (r2 if dip else r2 - 1))
        k1 = f(st); k2 = f(st + dt / 2 * k1); k3 = f(st + dt / 2 * k2); k4 = f(st + dt * k3)
        st = st + dt / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
    return None


check("発展5 (2) 軌道を直接追うと、b²=2.5R²・2.95R² はつき、3.05R²・3.2R² は通りすぎる", ion(2.5) is True and ion(2.95) is True and ion(3.05) is False and ion(3.2) is False)
check("発展5 (3) 双極子だけの近似では、境目は b²=2√κ（1.95 は落ちこみ、2.05 は通りすぎる）", ion(1.95, True) is True and ion(2.05, True) is False)
p5 = 4 * pi * e0 * R**3 * q * kc / r**2
F5 = q * 2 * p5 * kc / r**3
check("発展5 (3) p = qR³/r²、引力 q²R³/(2πε0r⁵)、U = −q²R³/(8πε0r⁴) = −pE/2 = −K0κ/r⁴", eq(p5, q * R**3 / r**2) and eq(F5, q**2 * R**3 / (2 * pi * e0 * r**5)) and eq(-sp.integrate(F5, (r, r, sp.oo)), -q**2 * R**3 / (8 * pi * e0 * r**4)) and eq(-p5 * q * kc / r**2 / 2, -K * kapS / r**4))
check("発展5 (3) (1) の U の遠くの形と一致", sp.limit(U5 * r**4, r, sp.oo) == -q**2 * R**3 / (8 * pi * e0))
check("発展5 (3) 根号の中 2.88/0.72 = 4、S = 3πR² = 1.5e-14 m²、b = 69 nm、縁から 29 nm", close(2 * 1.44 / (40 * 0.018), 4) and close(2 * 1.44, 2.88) and close(40 * 0.018, 0.72) and sig(3 * math.pi * 40e-9**2, 2, 1.5e-14) and round(40 * math.sqrt(3)) == 69 and round(40 * (math.sqrt(3) - 1)) == 29)
check("発展5 誤り1 U が2倍なら S = (1+2√2)πR² ≈ 3.8πR²", sig(1 + 2 * math.sqrt(2), 2, 3.8) and close(1 + 2 * math.sqrt(2), minimize_scalar(lambda t: t * t + 2 / (t * t - 1), bounds=(1.01, 5), method="bounded").fun, 1e-6))
Ug = lambda t: t * t + t * t / (t * t - 1)  # 接地：U = −q²R/(8πε0(r²−R²)) → b² < r² + (κ/R²) r²/(r²−R²)
check("発展5 誤り2 接地した球の像なら S = 4πR²、U は −q²R/(8πε0(r²−R²))", close(minimize_scalar(Ug, bounds=(1.01, 5), method="bounded").fun, 4, 1e-6) and eq(sp.simplify(-sp.diff(-q**2 * R / (8 * pi * e0 * (r**2 - R**2)), r) - kc * q * (-(q * R / r) / (r - R**2 / r) ** 2)), 0))
check("発展5 確かめ K0→∞ で S→πR²", sp.limit(1 + sp.sqrt(q**2 / (2 * pi * e0 * R * K)), K, sp.oo) == 1)

# ══ 総合1　雷雲の下で ═════════════════════════════════════════════
kk, QQ, hh, aa1 = 9.0e9, 20.0, 3.0e3, 1.0e3
src = [(-QQ, hh), (QQ, 2 * hh), (QQ, -hh), (-QQ, -2 * hh)]


def E_vec(X1, Z1, ch=src):
    ex = sum(kk * qq * X1 / (X1**2 + (Z1 - zz) ** 2) ** 1.5 for qq, zz in ch)
    ez_ = sum(kk * qq * (Z1 - zz) / (X1**2 + (Z1 - zz) ** 2) ** 1.5 for qq, zz in ch)
    return ex, ez_


Eg = lambda X1: 2 * kk * QQ * (hh / (hh**2 + X1**2) ** 1.5 - 2 * hh / (4 * hh**2 + X1**2) ** 1.5)
check("総合1 (1) 4つの電荷の重ね合わせで、水平成分0、z 成分は式のとおり", all(abs(E_vec(X1, 0)[0]) < 1e-9 and close(E_vec(X1, 0)[1], Eg(X1), 1e-9) for X1 in (0.0, 1e3, 5e3, 2e4)))
check("総合1 (1) 2Q/(4πε0) = 3.6e11、4.0e4 − 1.0e4 = 3.0e4 V/m", close(2 * kk * QQ, 3.6e11) and close(3.6e11 / hh**2, 4.0e4) and close(3.6e11 / (4 * hh**2), 1.0e4) and close(Eg(0), 3.0e4))
xz = brentq(Eg, 4e3, 9e3)
check("総合1 (2) 2.41/0.59 = 4.08h²、x = 2.02h = 6.1 km（1.59 でも、正確でも 6.1 km）", sig(math.sqrt(2.41 / 0.59), 3, 2.02) and sig(2.41 / 0.59, 3, 4.08) and sig(2 ** (2 / 3), 3, 1.59) and sig(xz, 2, 6.1e3) and sig(xz / hh, 2, 2.0) and sig(math.sqrt(2.41 / 0.59) * hh, 2, 6.1e3) and sig(math.sqrt(2.41 / 0.59), 2, 2.0) and close(xz / hh, 2.0266, 1e-4))
mi = minimize_scalar(Eg, bounds=(6e3, 3e4), method="bounded")
check("総合1 図2 谷は x = 2.9h（2.8965h）で約 440 V/m（444）、真下の約 1.5%", close(mi.x / hh, 2.8965, 1e-3) and sig(-mi.fun, 2, 440) and round(-mi.fun) == 444 and sig(-mi.fun / 3e4, 2, 0.015))
check("総合1 (3) 全電荷0、双極子 2Qh = 1.2e5 C·m、Σqz² = 0", sum(v for v, _ in src) == 0 and close(sum(v * w for v, w in src), 1.2e5) and close(2 * QQ * hh, 1.2e5) and sum(v * w * w for v, w in src) == 0)
qzz = lambda z0: sum(v * 2 * (w - z0) ** 2 for v, w in src)
check("総合1 (3) 4重極 Q_zz は、地面の点が原点なら0。原点を高さ h に動かすと −4hp で、0ではない", qzz(0) == 0 and close(qzz(hh), -4 * hh * 1.2e5))
check("総合1 (3) 双極子の式 −40 V/m、近似なし −36 V/m、差は1割ほど", close(-kk * 1.2e5 / 3e4**3, -40) and sig(-Eg(3e4), 2, 36) and 0.08 < (40 + Eg(3e4)) / 40 < 0.12)
check("総合1 (4) 屋根の電荷 2.1e-6 C", sig(8.85e-12 * 3.0e4 * 8, 2, 2.1e-6))
check("総合1 (5) R = 0.20 m、電荷 1.3e-5 C、E0ℓ = 6.0e5 V、3E0 = 9.0e4 V/m は3%", close(3e4 * 20 / 3e6, 0.20) and sig(0.20 * 3e4 * 20 / kk, 2, 1.3e-5) and close(3e4 * 20, 6e5) and close(9e4 / 3e6, 0.03))
K1 = kk * QQ**2
# 像・地面の電荷を使わず、地面より上の電場のエネルギーを、組ごとの式と独立に：電荷ごとの (1/2)qφ
self_ = 0.6 * K1 / aa1
phi_m = kk * (QQ / hh + QQ / (2 * hh) - QQ / (3 * hh))  # −Q の中心：+Q まで h、像 +Q まで 2h、像 −Q まで 3h
phi_p = kk * (-QQ / hh - QQ / (4 * hh) + QQ / (3 * hh))
Utot = 2 * self_ + 0.5 * (-QQ) * phi_m + 0.5 * QQ * phi_p
check("総合1 (6) K = 3.6e12 J·m、自分 4.32e9、組 −1.20e9、像 −5.0e7、合計 3.07e9 J", close(K1, 3.6e12) and close(2 * self_, 4.32e9) and close(-K1 / hh, -1.2e9) and close(-K1 / (24 * hh), -5.0e7) and close(Utot, 3.07e9) and close(K1 * (6 / (5 * aa1) - 1 / hh - 1 / (24 * hh)), Utot))
check("総合1 (6) 像を忘れると 3.12e9 J、像の組に 1/2 をつけないと 3.02e9 J（どちらも違いは2%ほど）", close(2 * self_ - K1 / hh, 3.12e9) and close(2 * self_ - K1 / hh - K1 / (12 * hh), 3.02e9) and all(round(abs(v / 3.07 - 1) * 100) == 2 for v in (3.12, 3.02)))
check("総合1 (6) かっこの中の和 −1/12", Rat(-1, 2) + Rat(1, 3) - Rat(1, 4) + Rat(1, 3) == Rat(-1, 12))
# 独立な確かめ：本物の電荷を無限に高いところ（球どうしは離して）からゆっくり下ろす仕事。像からの力を積分
w1 = quad(lambda H: kk * QQ**2 / (2 * H) ** 2, hh, np.inf)[0]  # −Q だけを高さ h まで：引力がする仕事
F2 = lambda H: kk * QQ * (-QQ / (H - hh) ** 2 + QQ / (H + hh) ** 2 - QQ / (2 * H) ** 2)  # +Q が高さ H で受ける力（上向き正）
w2_ = quad(lambda H: -F2(H), 2 * hh, np.inf)[0]
check("総合1 (6) 2つの球を無限の高さから1つずつ下ろす仕事からも 3.07e9 J", close(2 * self_ - w1 - w2_, Utot, 1e-6))
x_, h_ = sp.symbols("x h", positive=True)
F7 = sp.integrate(e0 / 2 * (2 * Q * h_ * kc / (h_**2 + x_**2) ** Rat(3, 2)) ** 2 * 2 * pi * x_, (x_, 0, sp.oo))
check("総合1 (7) 引く力の合計 = Q²/(16πε0h²) = 1.0e5 N", eq(F7, Q**2 / (16 * pi * e0 * h_**2)) and close(3.6e12 / (4 * 9e6), 1.0e5))
check("総合1 (7) ∫x/(h²+x²)³dx = 1/(4h⁴)", eq(sp.integrate(x_ / (h_**2 + x_**2) ** 3, (x_, 0, sp.oo)), 1 / (4 * h_**4)))
sA, sB, sC, sD = sp.symbols("A B C D")
so = sp.solve([4 * sA - (3 + 0 + 2 * sC), 4 * sB - (sC + 0 + 0 + 1), 4 * sC - (3 + sB + sA + 2)], [sA, sB, sC])
check("総合1 (8) A = 87/52 ≈ 1.67、B = 37/52 ≈ 0.71、C = 24/13 ≈ 1.85", so == {sA: Rat(87, 52), sB: Rat(37, 52), sC: Rat(24, 13)} and sig(87 / 52, 3, 1.67) and sig(37 / 52, 2, 0.71) and sig(24 / 13, 3, 1.85))
g = {(i, j): (float(j) if abs(i) == 2 or j == 3 or j == 0 else 0.0) for i in range(-2, 3) for j in range(4)}
for _ in range(200):
    for i in (-1, 0, 1):
        for j in (1, 2):
            if (i, j) != (0, 1):
                g[i, j] = (g[i - 1, j] + g[i + 1, j] + g[i, j - 1] + g[i, j + 1]) / 4
check("総合1 (8) 緩和法でも同じ値（5点）", close(g[0, 2], 87 / 52) and close(g[1, 1], 37 / 52) and close(g[-1, 1], 37 / 52) and close(g[1, 2], 24 / 13) and close(g[-1, 2], 24 / 13))
check("総合1 (8) 約1.7倍・約0.7倍。3つとも塀がない値 2・1・2 より小さい", sig(87 / 52, 2, 1.7) and sig(37 / 52, 1, 0.7) and 87 / 52 < 2 and 37 / 52 < 1 and 24 / 13 < 2)
so4 = sp.solve([4 * sA - (3 + sD + 2 * sC), 4 * sB - (sC + 0 + sD + 1), 4 * sC - (3 + sB + sA + 2), 4 * sD - (sA + 0 + 2 * sB)], [sA, sB, sC, sD])
check("総合1 確かめ 塀をなくすと A=2、B=1、C=2", so4 == {sA: 2, sB: 1, sC: 2, sD: 1})


def fence(nn):
    """塀のまわりを間隔 d/nn の格子で解き、塀の先の1こま上までの平均の電場（E0 単位）を返す"""
    import scipy.sparse as ssp
    import scipy.sparse.linalg as sla
    idx = {}
    for i in range(-2 * nn + 1, 2 * nn):
        for j in range(1, 3 * nn):
            if not (i == 0 and j <= nn):
                idx[i, j] = len(idx)
    rows, cols, vals, rhs_ = [], [], [], np.zeros(len(idx))
    for (i, j), kq in idx.items():
        rows.append(kq); cols.append(kq); vals.append(4.0)
        for ii, jj in ((i + 1, j), (i - 1, j), (i, j + 1), (i, j - 1)):
            if (ii, jj) in idx:
                rows.append(kq); cols.append(idx[ii, jj]); vals.append(-1.0)
            elif not (ii == 0 and jj <= nn):
                rhs_[kq] += jj / nn
    sol = sla.spsolve(ssp.csr_matrix((vals, (rows, cols))), rhs_)
    return sol[idx[0, nn + 1]] * nn


f1_, f2_, f8 = fence(1), fence(2), fence(8)
ground = lambda t: t / math.sqrt(1 + t * t)  # 限りなく薄い塀の、近似なしの地面の電場（E0 単位、t は塀からの距離 ÷ d）
check("総合1 (8) 塀から d の地面の上は、近似なしでも 0.71 倍。根もとそのものでは0", sig(ground(1), 2, 0.71) and ground(0) == 0)
check(f"総合1 (8) 格子を細かくすると、先のそばの見積もりは大きくなる（{f1_:.2f}→{f2_:.2f}→{f8:.2f} 倍）", close(f1_, 87 / 52) and f1_ < f2_ < f8)
check("総合1 確かめ −Q だけの真下で 7.1e-3 N/m²、1.0e5 N を割ると 1.4e7 m²、半径 2.1 km", sig(8.85e-12 * 1.6e9 / 2, 2, 7.1e-3) and sig(1.0e5 / (8.85e-12 * 1.6e9 / 2), 2, 1.4e7) and sig(math.sqrt(1.0e5 / (8.85e-12 * 1.6e9 / 2) / math.pi), 2, 2.1e3))
check("総合1 誤り1 像を忘れると真下は 1.5e4 V/m、真下以外では水平成分が残る", close(E_vec(0, 0, src[:2])[1], 1.5e4) and abs(E_vec(3e3, 0, src[:2])[0]) > 1e3)
check("総合1 誤り2 3E0 = 9.0e4 V/m は、本当の値 3.0e6 V/m の約 1/30", sig(3.0e6 / 9.0e4, 1, 30))
U4 = 4 * self_ + sum(kk * src[i][0] * src[j][0] / abs(src[i][1] - src[j][1]) for i in range(4) for j in range(i + 1, 4))
check("総合1 誤り3 4つの電荷全体のエネルギーは 6.14e9 J で、ちょうど2倍", close(U4, 2 * Utot, 1e-12) and sig(U4, 3, 6.14e9))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
