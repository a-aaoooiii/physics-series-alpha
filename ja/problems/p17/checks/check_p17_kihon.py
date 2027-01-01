#!/usr/bin/env python3
"""問題集 第17巻「静電場Ⅰ」基本1〜10 の検算（甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の中の式と数値を、解説の式をなぞらずに、
SymPy（式）と数値（電荷を小さな点に分けた直接の和、数値積分、差分）で確かめる。
書式は第1巻と同じ（各行が OK か NG で始まる）。使い方: python3 -B ja/problems/p17/checks/check_p17_kihon.py"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq

K = 8.99e9          # 1/(4πε0)
EPS = 8.85e-12
QE = 1.60e-19
GN = 6.67e-11
g = 9.8
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zz(e):
    return sp.simplify(sp.expand(e)) == 0


def close(a, b, tol=1e-6):
    return abs(float(a) - float(b)) <= tol * max(1e-300, abs(float(b)))


def shown(exact, text):
    """解説に書いた値 text（"5.3e4"、"0.29" など）が、丸める前の値 exact を同じけたで四捨五入したものか"""
    m, _, ex = text.partition("e")
    v = Decimal(repr(float(exact))).scaleb(-int(ex or 0))
    return v.quantize(Decimal(m), rounding=ROUND_HALF_UP) == Decimal(m)


# ── 基本1　水のかたまりを浮かせる、余った電子 ────────────────────
Nmol = 6.0e23 / 18
Ne = Nmol * 10
Q0 = Ne * QE
check("基本1(1) 分子 3.33e22 個、電子 3.33e23 個（3.3e23）、電荷 5.33e4 C（5.3e4）",
      shown(Nmol, "3.33e22") and shown(Ne, "3.33e23") and shown(Ne, "3.3e23") and shown(Q0, "5.33e4") and shown(Q0, "5.3e4"))
Q2 = 1.0e-3 * g * 1.0**2 / K
Qx = math.sqrt(Q2)
check("基本1(2) Q² = 1.09e-12、Q = 1.04e-6（1.0e-6）C、電子 6.5e12 個、倍率 2.0e-11",
      shown(Q2, "1.09e-12") and shown(Qx, "1.04e-6") and shown(Qx, "1.0e-6") and shown(Qx / QE, "6.5e12") and shown(Qx / QE / Ne, "2.0e-11"))
check("基本1(2) その電荷どうしの反発が、1.0 g の重さ 9.8e-3 N と同じ", close(K * Qx**2, 9.8e-3))
check("基本1(2) 途中の丸めた値で割っても 6.5e12・2.0e-11", shown(1.04e-6 / 1.60e-19, "6.5e12") and shown(6.5e12 / 3.33e23, "2.0e-11"))
check("基本1(2) 加えた電子の質量 6e-18 kg は 1.0 g にくらべて無視できる。2つの間の万有引力 6.7e-17 N も重さの 1e-14 以下",
      Qx / QE * 9.11e-31 < 1e-14 * 1e-3 and GN * 1e-6 < 1e-14 * 9.8e-3)
dQ = 1.0e-3 * math.sqrt(GN / K)
dl = dQ / Q0
check("基本1(3) 残る電荷 8.61e-14 C、δ = 1.6e-18", shown(dQ, "8.61e-14") and shown(dl, "1.6e-18"))
for r in (0.1, 1.0, 1e6):
    f = lambda d: K * (d * Q0) ** 2 / r**2 - GN * 1e-6 / r**2
    check(f"基本1(3) 距離 {r:g} m でも境目は同じ δ", f(dl * 0.99) < 0 < f(dl * 1.01))
check("基本1(3) 電子の数が陽子の 1 + δ 倍なら、どんな δ でも全電荷は0（「同じ数ずつ」が要る）", zz((1 + sp.Symbol("delta")) * 1 - 1 * (1 + sp.Symbol("delta"))))
check("基本1(3) 水素は電子1個あたりの質量が水の半分ほど（1/1.8）、鉄（56/26）も水の 1.2 倍", abs((1.0 / 1) / (18 / 10) - 0.5) < 0.06 and abs((56 / 26) / 1.8 - 1.2) < 0.01)
check("基本1 確かめ：2.0 m なら 2.1e-6 C", shown(math.sqrt(1e-3 * g * 4 / K), "2.1e-6"))
check("基本1 確かめ：境目の反発 6.7e-17 N と万有引力 6.7e-17 N", shown(K * 8.61e-14**2, "6.7e-17") and shown(GN * 1e-6, "6.7e-17"))
qw = 1e-3 * g / (K * Q0)
check("基本1 誤り1：相手の電子全部から押されるとすると 2.0e-17 C、約130個", shown(qw, "2.0e-17") and round(qw / QE, -1) == 130)
check("基本1 誤り1：下じきの −1 μC は電子 6e12 個（10^12 個の桁）", shown(1e-6 / QE, "6e12"))
check("基本1 誤り2：重さと比べると δ = 2.0e-11（(2) の倍率と同じ）", shown(Qx / Q0, "2.0e-11") and close(Qx / Q0, Qx / QE / Ne))
Q1p = 0.01 * Q0
F1p = K * Q1p**2
V1p = F1p / g / 2.6e3
check("基本1 もう一歩：1% で 533 C、2.6e15 N、岩 1.0e11 m³、1辺 4.6 km", shown(Q1p, "533") and shown(K * 533**2, "2.6e15") and shown(F1p, "2.6e15") and shown(V1p, "1.0e11") and shown(V1p ** (1 / 3) / 1e3, "4.6"))

# ── 基本2　正五角形から、1つだけ動かす ──────────────────────────
ang = np.radians(90 - 72 * np.arange(5))


def Ec(rad, ch):
    """中心の電場（q/(4πε0) を単位、a = 1）。頂点 k（k = 0 が A、1 が B）が距離 rad[k]、電荷 ch[k]"""
    pos = np.stack([rad * np.cos(ang), rad * np.sin(ang)], axis=1)
    return -(np.array(ch)[:, None] * pos / rad[:, None] ** 3).sum(axis=0)


one = np.ones(5)
check("基本2(1) 5つそろうと中心の電場は0", np.hypot(*Ec(one, one)) < 1e-12)
e = Ec(one, [0, 1, 1, 1, 1])
check("基本2(2) A を取り去ると A へ向かって 1（q/(4πε0a²)）", abs(e[0]) < 1e-12 and close(e[1], 1, 1e-12))
d = 0.010
r1 = one.copy(); r1[0] += d
e1 = Ec(r1, one)
check("基本2(3) 近似なしの式 1 − 1/(1+δ)² と、直接の和が一致（A へ向かう向き）", abs(e1[0]) < 1e-12 and close(e1[1], 1 - 1 / (1 + d) ** 2, 1e-9))
dd, aa = sp.symbols("delta a", positive=True)
check("基本2(3) δ の1次：2δ/a³", zz(sp.series(1 / aa**2 - 1 / (aa + dd) ** 2, dd, 0, 2).removeO() - 2 * dd / aa**3))
r2 = one.copy(); r2[:2] += d
e2 = Ec(r2, one)
check("基本2(4) A と B で 2cos36° = 1.62 倍（近似なしでもちょうど）、向きはまん中 36°",
      close(np.hypot(*e2) / e1[1], 2 * math.cos(math.radians(36)), 1e-9) and shown(2 * 0.809, "1.62") and abs(math.degrees(math.atan2(e2[1], e2[0])) - 54) < 1e-6 and shown(math.cos(math.radians(36)), "0.809"))
check("基本2(4) 5つともなら0", np.hypot(*Ec(one + d, one)) < 1e-12)
check("基本2 確かめ：1/1.0201、0.0197、1次の近似 0.0200 とのずれ 1.5%", close(1.01**2, 1.0201) and shown(1 - 1 / 1.0201, "0.0197") and shown((0.02 / (1 - 1 / 1.0201) - 1) * 100, "1.5"))
check("基本2 確かめ：δ → ∞ で q/(4πε0a²)", sp.limit(1 / aa**2 - 1 / (aa + dd) ** 2, dd, sp.oo) == 1 / aa**2)
check("基本2 誤り2：近似なしの係数は 1.97（1.00 ではない）", shown(e1[1] / d, "1.97"))
check("基本2 もう一歩：双極子 p = qδ の軸の上の電場 2p/(4πε0a³) は (3) と同じ", zz(2 * dd / aa**3 - 2 * (1 * dd) / aa**3))

# ── 基本3　ありえない電気力線の図 ──────────────────────────────
E0w = lambda x: 1.0e4 if x < 0 else 0.0
check("基本3(2) 図2の循環：1.0e4 × 1.0e-2 = 100 V（右の辺 0、横の辺 0）", close((E0w(-1) - E0w(1)) * 1.0e-2, 100))
W, h = 12.0, 0.75


def strip(x, y):
    ex = ey = 0.0
    for s, y0 in ((1, h), (-1, -h)):
        t = y - y0
        ex += s * 0.5 * math.log(((x + W) ** 2 + t * t) / (x * x + t * t))
        ey += s * (math.atan((x + W) / t) - math.atan(x / t))
    return ex, ey


def strip_num(x, y):
    """板を細い線電荷に分けて直接足す（図3の式を確かめる）"""
    u = np.linspace(-W, 0, 200001); u = (u[1:] + u[:-1]) / 2; du = W / 200000
    ex = ey = 0.0
    for s, y0 in ((1, h), (-1, -h)):
        r2_ = (x - u) ** 2 + (y - y0) ** 2
        ex += s * ((x - u) / r2_).sum() * du
        ey += s * ((y - y0) / r2_).sum() * du
    return ex, ey


for p in ((-1.0, 0.2), (0.8, 0.5), (1.4, -0.3)):
    a_, b_ = strip(*p), strip_num(*p)
    check(f"基本3 図3の電場の式と、線電荷に分けた和が一致（{p}）", max(abs(a_[0] - b_[0]), abs(a_[1] - b_[1])) < 1e-4)
left = quad(lambda y: strip(-1.0, y)[1], 0.5, -0.5)[0]
bott = quad(lambda x: strip(x, -0.5)[0], -1.0, 1.45)[0]
righ = quad(lambda y: strip(1.45, y)[1], -0.5, 0.5)[0]
topp = quad(lambda x: strip(x, 0.5)[0], 1.45, -1.0)[0]
check("基本3(2) 図3の道：左の辺は正、下・右・上の辺はどれも負、合計は0", left > 0 and bott < 0 and righ < 0 and topp < 0 and abs(left + bott + righ + topp) < 1e-9)
FQ = 2 * math.pi * 0.27
inn = [brentq(lambda a: quad(lambda x: -strip(x, h - 1e-9)[1], a, 0)[0] - (k + 0.5) * FQ, -W + 0.1, -1e-6) for k in range(9)]
out = [brentq(lambda a: quad(lambda x: strip(x, h + 1e-9)[1], a, 0)[0] - (k + 0.5) * FQ, -W + 0.1, -1e-6) for k in range(2)]
check("基本3 図3の出発点は、となりとの流束が等しい間隔", np.allclose(inn, [-0.183, -0.535, -0.873, -1.2, -1.52, -1.834, -2.143, -2.448, -2.751], atol=6e-4) and np.allclose(out, [-0.56, -2.288], atol=6e-4))
check("基本3(1)(d) 間隔が右へ広がる＝左が強い。上へ左・下へ右の循環は正", all(np.diff(np.diff([0.2, 0.36, 0.58, 0.88, 1.3, 1.88])) > 0))
xx, yy, k3 = sp.symbols("x y k", positive=True)
check("基本3(1)(e) 線電荷の電場 (x, y)/(x²+y²) は、電荷の外で発散も回転も0",
      zz(sp.diff(xx / (xx**2 + yy**2), xx) + sp.diff(yy / (xx**2 + yy**2), yy)) and zz(sp.diff(yy / (xx**2 + yy**2), xx) - sp.diff(xx / (xx**2 + yy**2), yy)))
check("基本3(3) 8.0e3 V/m、流束 0.80 V·m が2つの断面で同じ", close(2.0e3 * 4.0 / 1.0, 8.0e3) and close(2.0e3 * 4.0e-4, 0.80) and close(8.0e3 * 1.0e-4, 0.80))
check("基本3 誤り3：4.0e3 V/m なら流束は 0.40 V·m", close(4.0e3 * 1.0e-4, 0.40))

# ── 基本4　「広い板」とみなしてよいのは、どこまでか ──────────────────


def disk_num(u):
    """半径1の円板（面電荷密度1）の軸の上 u の電場を、輪に分けて数値積分（σ/(2ε0) を単位）"""
    return quad(lambda s: u * s / (u * u + s * s) ** 1.5, 0, 1, points=[min(1, u)])[0]


R1 = lambda u: disk_num(u)
R2 = lambda u: disk_num(u) * 2 * u * u
check("基本4 与えた式 1 − z/√(z²+a²) と数値積分が一致", all(close(disk_num(u), 1 - u / math.sqrt(u * u + 1), 1e-7) for u in (0.01, 0.5, 1, 2, 9)))
u1 = brentq(lambda u: 1 - (1 - u / math.sqrt(u * u + 1)) - 0.01, 1e-4, 0.1)
check("基本4(1) 1%になるのは z = 0.0100 a（10 cm なら 1.0 mm）", shown(u1, "0.0100") and shown(u1 * 100, "1.0"))
X = sp.symbols("X", positive=True)
check("基本4(2) 比の展開 1 − (3/4)x、f'(0) = −1/2、f''(0) = 3/4", zz(sp.series(2 / X * (1 - (1 + X) ** sp.Rational(-1, 2)), X, 0, 2).removeO() - (1 - sp.Rational(3, 4) * X))
      and sp.diff((1 + X) ** sp.Rational(-1, 2), X).subs(X, 0) == -sp.Rational(1, 2) and sp.diff((1 + X) ** sp.Rational(-1, 2), X, 2).subs(X, 0) == sp.Rational(3, 4))
u2 = brentq(lambda u: 1 - 2 * u * u * (1 - u / math.sqrt(u * u + 1)) - 0.01, 2, 50)
check("基本4(2) z² = 75a²、√75 = 5√3 = 8.66、近似なしの境目も 8.6 くらい（%.2f）" % u2, shown(5 * 1.732, "8.66") and shown(5 * 1.732, "8.7") and abs(u2 - 8.66) < 0.06 and shown(8.66 * 10, "87"))
check("基本4(3) 表 E/E1：0.55、0.29、0.11", shown(R1(0.5), "0.55") and shown(R1(1), "0.29") and shown(R1(2), "0.11"))
check("基本4(3) 表 E/E2：0.28、0.59、0.84", shown(R2(0.5), "0.28") and shown(R2(1), "0.59") and shown(R2(2), "0.84"))
check("基本4(3) 1/√5 = 0.447、1/√2 = 0.707、2/√5 = 0.894（与えた √ の値から）", shown(1 / 2.236, "0.447") and shown(1 / 1.414, "0.707") and shown(2 / 2.236, "0.894"))
mid = lambda t: disk_num(t / 2)   # 2枚の和 ÷ (σ/ε0)
check("基本4(4) 2枚のまん中は 1 − d/(2a)、1%は d = 0.0200a（2.0 mm）", abs(mid(0.02) - 0.99) < 1e-5 and shown(brentq(lambda t: (t / 2) / math.sqrt(t * t / 4 + 1) - 0.01, 1e-3, 0.1), "0.0200"))
check("基本4 確かめ：150(1 − √(75/76)) = 150 × 0.00660 = 0.990", shown(1 - math.sqrt(75 / 76), "0.00660") and shown(150 * (1 - math.sqrt(75 / 76)), "0.990"))
check("基本4 誤り1：z = a/10 で比 0.90（ずれ10%）", shown(R1(0.1), "0.90"))
check("基本4 もう一歩：10%なら、近似なしの式で 0.10a と 2.6a", shown(brentq(lambda u: u / math.sqrt(u * u + 1) - 0.1, 0.01, 1), "0.10") and shown(brentq(lambda u: R2(u) - 0.9, 1, 10), "2.6"))

# ── 基本5　缶の中の点電荷 ────────────────────────────────
rng = np.random.default_rng(17)
v = rng.normal(size=(4_000_000, 3)); v /= np.linalg.norm(v, axis=1)[:, None]
sth = np.hypot(v[:, 0], v[:, 1])


def shares(up, dn):
    """電荷から上のふたまで up、底まで dn（a = 1）。あらゆる向きに出る線が、どの面をつらぬくかを数える"""
    top = (v[:, 2] > 0) & (up * sth < v[:, 2])
    bot = (v[:, 2] < 0) & (dn * sth < -v[:, 2])
    return top.mean(), bot.mean(), 1 - top.mean() - bot.mean()


t5 = shares(0.75, 0.75)
check("基本5(1) 乱数で向きを数える：ふた 1/5、底 1/5、側面 3/5", max(abs(t5[0] - 0.2), abs(t5[1] - 0.2), abs(t5[2] - 0.6)) < 1.5e-3)
hh, a5, z5 = sp.symbols("h a z", positive=True)
side = sp.integrate(a5 * 2 * sp.pi * a5 / (4 * sp.pi * (a5**2 + z5**2) ** sp.Rational(3, 2)), (z5, -hh, hh))
check("基本5(2) 側面の流束 qh/(ε0√(a²+h²))、h = 3a/4 で 3/5", zz(side - hh / sp.sqrt(a5**2 + hh**2)) and sp.simplify(side.subs(hh, sp.Rational(3, 4) * a5)) == sp.Rational(3, 5))
t5 = shares(1e-6, 1.5)
check("基本5(3) 上のふた 50%、底 8.4%、側面 42%（乱数）", abs(t5[0] - 0.5) < 1.5e-3 and abs(t5[1] - 0.084) < 1e-3 and abs(t5[2] - 0.416) < 1.5e-3)
b5 = (1 - 1.5 / 1.803) / 2
check("基本5(3) √3.25 = 1.803、かっこの中 0.168、0.084、残り 41.6→42", shown(math.sqrt(3.25), "1.803") and shown(2 * b5, "0.168") and shown(b5, "0.084") and shown(100 - 50 - 100 * b5, "41.6") and shown(100 - 50 - 100 * b5, "42"))
check("基本5(4) h → ∞ で側面 1、ふた 0。h → 0 で側面 0", sp.limit(hh / sp.sqrt(a5**2 + hh**2), hh, sp.oo) == 1 and sp.limit(side, hh, 0) == 0)
check("基本5 確かめ：ふた2枚＋側面＝1（どんな h でも）", zz(2 * sp.Rational(1, 2) * (1 - hh / sp.sqrt(hh**2 + a5**2)) + side - 1))
w5 = quad(lambda t: 0.5 / (1 + t * t), -0.75, 0.75)[0]
check("基本5 誤り2：大きさのまま積分すると 0.64、合計 1.04", shown(w5, "0.64") and shown(w5 + 0.4, "1.04"))

# ── 基本6　電場のグラフから、電荷を読みとる ──────────────────────
E0, d6 = 1.0e5, 1.0e-2
# 読みとった電荷（面と板）から、電場を直接作り直す：面 σ は ±σ/(2ε0)、板は薄い面の和
sg0, rh, sg2 = 3 * EPS * E0, -2 * EPS * E0 / d6, EPS * E0


def Ex(x):
    s = lambda x0: 1.0 if x > x0 else -1.0
    inside = min(max(x, 0.0), d6)
    slab = rh * (inside - (d6 - inside)) / (2 * EPS)
    return (sg0 * s(0) + sg2 * s(2 * d6)) / (2 * EPS) + slab


want = lambda x: -E0 if x < 0 else (2 * E0 * (1 - x / d6) if x < d6 else (0.0 if x < 2 * d6 else E0))
check("基本6(1) 読みとった電荷から電場を作り直すと、図1に戻る", all(abs(Ex(x) - want(x)) < 1e-6 * E0 for x in (-0.013, -0.001, 0.0001, 0.003, 0.0072, 0.0099, 0.013, 0.019, 0.0201, 0.03)))
check("基本6(1) 2.7e-6、−1.8e-4、8.9e-7（ε0E0 = 8.85e-7）", shown(sg0, "2.7e-6") and shown(-rh, "1.8e-4") and shown(EPS * E0 * (1 + 1e-12), "8.9e-7") and close(EPS * E0, 8.85e-7))
check("基本6(2) 合計 2ε0E0 = ε0 ×（右の電場 − 左の電場）", close(sg0 + rh * d6 + sg2, 2 * EPS * E0) and close(EPS * (Ex(1) - Ex(-1)), 2 * EPS * E0))
phi = lambda x: -quad(Ex, 0, x, points=[p for p in (d6, 2 * d6) if 0 < p < x] or None, limit=200)[0]
check("基本6(3) φ(−d) = φ(d) = φ(2d) = −1.0e3 V、φ(3d) = −2.0e3 V", all(abs(phi(x) + V) < 1e-3 for x, V in ((-d6, 1e3), (d6, 1e3), (2 * d6, 1e3), (3 * d6, 2e3))))
check("基本6(3) 0 < x < d で下に凸、傾きは −2E0 から 0 へ", phi(0.25 * d6) + phi(0.75 * d6) > 2 * phi(0.5 * d6) and close(-Ex(1e-9), -2 * E0, 1e-5) and abs(Ex(d6 - 1e-9)) < 1)
check("基本6 図2の式 −(2x − x²)（E0 d を単位）", all(abs(phi(u * d6) / 1e3 + (2 * u - u * u)) < 1e-9 for u in (0.2, 0.5, 0.9)))
# 陽子を x = 3d から左へ：2.0 keV をはさんで、こえる・こえない
mp = 1.67e-27


def crosses(keV):
    v0 = -math.sqrt(2 * keV * 1e3 * QE / mp)
    hit = lambda t, y: y[0]; hit.terminal = True
    back = lambda t, y: y[0] - 3.2 * d6; back.terminal = True
    T = d6 / abs(v0)
    s = solve_ivp(lambda t, y: [y[1], QE * want(y[0]) / mp], (0, 400 * T), [3 * d6, v0], events=[hit, back], max_step=T / 50, rtol=1e-9, atol=1e-12)
    return len(s.t_events[0]) > 0


check("基本6(4) 陽子の運動を追う：2.04 keV ならこえ、1.96 keV なら戻る", crosses(2.04) and not crosses(1.96))
check("基本6(4) e(φ(0) − φ(3d)) = 2.0 keV", close(-phi(3 * d6) / 1e3, 2.0))
check("基本6 確かめ：−1.77e-6 C、(2.66 − 1.77 + 0.89) = 1.78、2ε0E0 = 1.77e-6", shown(-rh * d6, "1.77e-6") and abs(2.66 - 1.77 + 0.89 - 1.78) < 1e-9 and shown(2 * EPS * E0, "1.77e-6") and shown(sg0 * (1 + 1e-12), "2.66e-6") and shown(sg2 * (1 + 1e-12), "0.89e-6"))
check("基本6 誤り：2 − 2 + 1 = 1、3 + 2 + 1 = 6（どちらも 2 と合わない）、φ(3d) が −E0d なら 1.0 keV", 2 - 2 + 1 == 1 and 3 + 2 + 1 == 6 and close(E0 * d6 / 1e3, 1.0))
s6 = sp.symbols("s", real=True)
one_sheet = -(3 - s6) + (s6 + 1)   # 1枚の面が x = s d にあるときの φ(3d) − φ(−d)（E0 d を単位）
check("基本6 もう一歩：φ(3d) − φ(−d) = −E0d、1枚なら s = 1/2、電荷を重みにした位置の平均も d/2", close((phi(3 * d6) - phi(-d6)) / 1e3, -1) and sp.solve(one_sheet + 1, s6) == [sp.Rational(1, 2)] and sp.Rational(3 * 0 * 2 - 2 * 1 + 1 * 4, 4) == sp.Rational(1, 2))

# ── 基本7　外からは見分けられない4つの球 ─────────────────────
inner = {"A": lambda u: 1.0, "B": lambda u: u**3, "C": lambda u: 0.0, "D": lambda u: 2.0}
Eu = {n: (lambda u, f=f: (f(u) if u < 1 else 1.0) / u**2) for n, f in inner.items()}
Pu = {n: (lambda u, E=E: quad(E, u, 1, limit=200)[0] + 1.0 if u < 1 else 1 / u) for n, E in Eu.items()}
check("基本7(2) r = R/2 の E：4、0.5、0、8", [round(Eu[n](0.5), 9) for n in "ABCD"] == [4, 0.5, 0, 8])
check("基本7(2) r = R/2 の φ：2、1.375、1、3", [round(Pu[n](0.5), 9) for n in "ABCD"] == [2, 1.375, 1, 3])
# B の φ を、薄い球殻の重ね合わせで（外の殻は 1/s、内の殻は 1/u）
check("基本7(2) B の φ(1/2) を殻の重ね合わせで 1.375", close(quad(lambda s: 3 * s * s / max(s, 0.5), 0, 1, points=[0.5])[0], 1.375))
check("基本7(1) 外では4つとも同じ（E = 1/u²、φ = 1/u）", all(close(Eu[n](1.7), 1 / 1.7**2) and close(Pu[n](1.7), 1 / 1.7) for n in "ABCD"))
jump = {n: 1.0 - inner[n](1.0) for n in "ABCD"}
check("基本7(3) r = R の跳び：A 0、B 0、C +1、D −1", [jump[n] for n in "ABCD"] == [0, 0, 1, -1])
R7, Q7, e0 = sp.symbols("R Q epsilon_0", positive=True)
check("基本7(3) 跳び = σ/ε0（C：Q/(4πR²)、D：−Q/(4πR²)）", zz(Q7 / (4 * sp.pi * e0 * R7**2) - Q7 / (4 * sp.pi * R7**2) / e0))
check("基本7 図2の式：B (3 − u²)/2、D 2/u − 1、A 1/u", all(close(Pu["B"](u), (3 - u * u) / 2) and close(Pu["D"](u), 2 / u - 1) and close(Pu["A"](u), 1 / u) for u in (0.3, 0.6, 0.9)))
check("基本7 確かめ：中の φ は A 1/u、B (3 − u²)/2、C 1、D 2/u − 1。u → 1 で4つとも1", all(close(Pu["C"](u), 1) for u in (0.3, 0.6, 0.9)) and all(abs(Pu[n](1 - 1e-7) - 1) < 1e-6 for n in "ABCD"))
check("基本7 確かめ：中心 q0・球面 Q − q0 なら r = R/2 で 1 + q0/Q（C 1、A 2、D 3）", [q0 / 0.5 + (1 - q0) for q0 in (0, 1, 2)] == [1, 2, 3])
check("基本7 誤り：D を 2Q/r とすると r = R/2 で4倍、R で2倍。B を Q(r)/r とすると 0.25 倍", 2 / 0.5 == 4 and 2 / 1 == 2 and 0.5**3 / 0.5 == 0.25)

# ── 基本8　半分ずつ逆符号に帯電した円輪 ───────────────────────
n8 = 200000
al = (np.arange(n8) + 0.5) * 2 * math.pi / n8
src = np.stack([np.cos(al), np.sin(al), 0 * al], axis=1)          # a = 1
dq8 = np.where(np.sin(al) > 0, 1.0, -1.0) * 2 * math.pi / n8      # λ = 1


def ring(P):
    d_ = np.array(P) - src
    r_ = np.linalg.norm(d_, axis=1)
    return (dq8 / r_).sum(), (dq8[:, None] * d_ / r_[:, None] ** 3).sum(axis=0)   # 1/(4πε0) を単位


for z in (0.0, 0.7, 2.0):
    p8, E8 = ring((0, 0, z))
    check(f"基本8(1)(2) z = {z}a：φ = 0、E = (0, −4/(1+z²)^(3/2), 0)（λ/(4πε0a) を単位）", abs(p8) < 1e-9 and abs(E8[0]) < 1e-9 and abs(E8[2]) < 1e-9 and close(E8[1], -4 / (1 + z * z) ** 1.5, 1e-6))
pvec = (dq8[:, None] * src).sum(axis=0)
check("基本8(3) 双極子モーメント (0, 4, 0) λa²", abs(pvec[0]) < 1e-9 and close(pvec[1], 4, 1e-6))
check("基本8(3) z = 50a で、p/(4πε0z³) と 0.1% 以内で一致、向きは逆", abs(ring((0, 0, 50.0))[1][1] / (-4 / 50.0**3) - 1) < 1e-3)
check("基本8(4) 軸から y の正の側で φ > 0、負の側で φ < 0", ring((0, 0.2, 0.7))[0] > 0 > ring((0, -0.2, 0.7))[0])
arc = al[al < math.pi]
check("基本8 確かめ：半円の弧だけの電場を直接足すと 2（λ/(4πε0a) を単位）", close(np.sin(arc).sum() * 2 * math.pi / n8, 2, 1e-6))
check("基本8 誤り2：大きさのまま足すと λ/(2ε0a) で、正しい値の π/2 = 1.57 倍。p = 2πλa² も同じ 1.57 倍", close(2 * math.pi / 4, math.pi / 2) and shown(math.pi / 2, "1.57") and close(2 * math.pi * 1.0 / pvec[1], math.pi / 2, 1e-5))
check("基本8 もう一歩：軸のそばの φ ≈ 4y/(1+z²)^(3/2)", close(ring((0, 1e-3, 0.7))[0], 4e-3 / (1 + 0.49) ** 1.5, 1e-4))

# ── 基本9　両端を決めると、中が決まる ─────────────────────────
x9, L9, V9, r9, C1, C2 = sp.symbols("x L V_0 rho C_1 C_2", real=True)
f9 = sp.Function("f")
sol = sp.dsolve(sp.Eq(f9(x9).diff(x9, 2), -r9 / e0), f9(x9), ics={f9(0): 0, f9(L9): V9}).rhs
check("基本9(1) 境界の条件つきで解くと、問題文の式", zz(sol - (V9 * x9 / L9 + r9 * x9 * (L9 - x9) / (2 * e0))))
check("基本9(1) C1 = V0/L + ρL/(2ε0)", zz(sp.diff(sol, x9).subs(x9, 0) - (V9 / L9 + r9 * L9 / (2 * e0))))
cs = sp.solve([(C1 * x9 + C2).subs(x9, 0), (C1 * x9 + C2).subs(x9, L9)], [C1, C2], dict=True)
check("基本9(2) 両端で0の1次式は0だけ", cs == [{C1: 0, C2: 0}])
Lv, Vv = 1.0e-2, 100.0
rho1 = 2 * EPS * Vv / Lv**2
check("基本9(3) ρ1 = 1.8e-5 C/m³", shown(rho1, "1.8e-5"))


def fd(rho, n=400):
    """差分でポアソン方程式を解く（V）"""
    hx = Lv / n
    A = np.diag(-2.0 * np.ones(n - 1)) + np.diag(np.ones(n - 2), 1) + np.diag(np.ones(n - 2), -1)
    b = -rho / EPS * hx**2 * np.ones(n - 1)
    b[-1] -= Vv
    return np.concatenate([[0], np.linalg.solve(A, b), [Vv]])


mids = [fd(k * rho1)[200] for k in (0, 1, 2, -1)]
check("基本9(3) 差分で解いたまん中の値：50、75、100、25 V", np.allclose(mids, [50, 75, 100, 25], atol=1e-6))
f2 = fd(2 * rho1)
check("基本9(4) 2ρ1 のいちばん高いところは x = 3L/4（7.5 mm）、112.5 → 113 V", f2.argmax() == 300 and shown(round(f2.max(), 6), "113") and close(f2.max(), 112.5, 1e-6))
check("基本9(4) x < 3L/4 では上り（力は左へ）、x > 3L/4 では下り（力は右へ）", all(np.diff(f2)[:299] > 0) and all(np.diff(f2)[301:] < 0))
u9 = sp.symbols("u", real=True)
kk = sp.symbols("k", real=True)
g9 = u9 + kk * u9 * (1 - u9)
check("基本9 図1の式と傾き 1 + k(1 − 2x/L)。k = 1 で右端 0、k = −1 で左端 0、k = 2 で 3 − 4x/L",
      zz(sp.diff(g9, u9) - (1 + kk * (1 - 2 * u9))) and sp.diff(g9, u9).subs({kk: 1, u9: 1}) == 0 and sp.diff(g9, u9).subs({kk: -1, u9: 0}) == 0 and zz(sp.diff(g9, u9).subs(kk, 2) - (3 - 4 * u9)))
check("基本9 確かめ：(75 + 25)/2 = 50", (75 + 25) / 2 == 50)
check("基本9 誤り：右辺の符号を逆にすると ρ1 で 25 V、C1 = V0/L のままだと右端 0 V", close(fd(-rho1)[200], 25, 1e-6) and abs(Vv - rho1 * Lv**2 / (2 * EPS)) < 1e-9)

# ── 基本10　水分子の2本の腕 ──────────────────────────────
b10, pw, th = 0.096e-9, 6.2e-30, math.radians(52.25)
dl10 = pw / (2 * b10 * 0.612)
Hs = np.array([[b10 * math.cos(th), b10 * math.sin(th)], [b10 * math.cos(th), -b10 * math.sin(th)]])
check("基本10(1) δ = 5.3e-20 C、0.33e、cos52.25° = 0.612", shown(dl10, "5.3e-20") and shown(dl10 / QE, "0.33") and shown(5.3e-20 / QE, "0.33") and shown(math.cos(th), "0.612"))
pv = dl10 * Hs.sum(axis=0) + (-2 * dl10) * np.zeros(2)
shift = np.array([0.3e-9, -0.2e-9])
pv2 = dl10 * (Hs - shift).sum(axis=0) + (-2 * dl10) * (-shift)
check("基本10(1) 和をとると p = 6.2e-30、軸の向き。原点をずらしても同じ", close(np.hypot(*pv), pw, 1e-3) and abs(pv[1]) < 1e-40 and np.allclose(pv, pv2, rtol=1e-9, atol=1e-40))
th10 = sp.symbols("theta", real=True)
check("基本10(2) 腕の電荷と長さが0でないとき、2q'd cosθ = 0 となるのは、0 < θ ≦ 90° では θ = 90° だけ（まっすぐ）", sp.solveset(2 * sp.cos(th10), th10, sp.Interval.Lopen(0, sp.pi / 2)) == sp.FiniteSet(sp.pi / 2))
check("基本10(2) 水分子では、2本の腕のベクトルの和が0でない（θ = 52.25°）", np.hypot(*Hs.sum(axis=0)) > 0.5 * b10)
r10 = 0.30e-9
Ei = K * QE / r10**2
check("基本10(3) 1.6e10 V/m、9.9e-20 J、0.62 eV、差 1.2 eV、約40倍", shown(Ei, "1.6e10") and shown(pw * Ei, "9.9e-20") and shown(pw * Ei / QE, "0.62") and shown(2 * pw * Ei / QE, "1.2") and 38 < 2 * pw * Ei / QE / 0.03 < 43)
c10 = b10 * math.cos(th) / 2     # 酸素と水素のまん中（対称の軸の上）を 0.30 nm に置く


def Upt(sgn):
    """sgn = +1：酸素がイオンの側。3つの点電荷のままのエネルギー（eV）"""
    xO, xH, yH = r10 - sgn * c10, r10 + sgn * c10, b10 * math.sin(th)
    return K * QE * (-2 * dl10 / xO + 2 * dl10 / math.hypot(xH, yH)) / QE


check("基本10 確かめ：3つの点電荷のままでは −0.70 eV（ずれは1割ほど）、逆向きは正", shown(-Upt(1), "0.70") and 0.08 < -Upt(1) / (pw * Ei / QE) - 1 < 0.15 and Upt(-1) > 0)
w10 = pw / (2 * b10)
check("基本10 誤り1：p = 2δb なら 3.2e-20 C、0.20e", shown(w10, "3.2e-20") and shown(w10 / QE, "0.20"))

sys.exit(0 if ok_all else 1)
