#!/usr/bin/env python3
"""問題集 第30巻「特殊相対論Ⅱ」標準1〜9 の検算（係 乙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・もう一歩・図の中の数値を、
解説の式をなぞらずに確かめる（ローレンツ変換を実際に行う、運動を小さな刻みで追う、乱数で抜き取る）。
単位：とくに断らないところは c = 1。粒子の問題は MeV。
使い方: python3 -B ja/problems/p30/checks/check_p30_hyojun.py   （各行が OK なら合格）"""
import math
import random
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp

ok_all = True
random.seed(30)
pi = math.pi
c = 3.0e8
e = 1.60e-19
ME, MP, MPI, MPI0, MMU, MK = 0.511, 938.3, 139.6, 135.0, 105.7, 493.7
deg = math.degrees


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, rel=1e-9, abs_=1e-12):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def shown(val, txt):
    """原稿に書いた数 txt（"1.1e20" の形も可）が、丸める前の値 val を、その桁で四捨五入したものか。"""
    man, _, ex = txt.partition("e")
    d = Decimal(repr(float(val))) / (Decimal(10) ** int(ex or 0))
    return d.quantize(Decimal(man), rounding=ROUND_HALF_UP) == Decimal(man)


def gam(b):
    return 1 / math.sqrt(1 - b * b)


def dot(a, b):
    return -a[0] * b[0] + sum(x * y for x, y in zip(a[1:], b[1:]))


def boost(a, b):
    """x の向きに速さ b で動く系へ移す（成分は (0, 1, 2, …)）"""
    g = gam(b)
    return (g * (a[0] - b * a[1]), g * (a[1] - b * a[0])) + tuple(a[2:])


def zero(x):
    return sp.simplify(x) == 0


# ── 標準1　だれが測ったエネルギーか ─────────────────────
ok = True
for _ in range(200):
    b = random.uniform(-0.95, 0.95)
    m, px, py = random.uniform(0, 2), random.uniform(-3, 3), random.uniform(-3, 3)
    p = (math.sqrt(m * m + px * px + py * py), px, py)
    U = (gam(b), gam(b) * b, 0)
    ok &= close(-dot(p, U), boost(p, b)[0], 1e-9)
check("標準1(1) −p·U = 観測者の系へ移した p⁰（質量0もふくめて乱数200回）", ok)
s3, s7 = math.sqrt(3), math.sqrt(7)
UA = tuple(gam(0.8) * k for k in (1, 0.8, 0))
UB = tuple(gam(0.8) * k for k in (1, -0.4, 0.4 * s3))
UC = tuple(gam(0.8) * k for k in (1, -0.4, -0.4 * s3))
check("標準1(3) γ = 5/3、u_A·u_B = −0.32、どの2そうも γ_相対 = 25/9 × 1.32 = 11/3", close(gam(0.8), 5 / 3) and close(0.8 * 0.8 * math.cos(2 * pi / 3), -0.32) and close(25 / 9 * 1.32, 11 / 3) and all(close(-dot(a, b), 11 / 3) for a, b in ((UA, UB), (UB, UC), (UC, UA))))
check("標準1(3) w = √112/11 = 4√7/11 ≈ 0.96", close(math.sqrt(1 - 9 / 121), 4 * s7 / 11) and close(math.sqrt(112) / 11, 4 * s7 / 11) and shown(4 * s7 / 11, "0.96") and shown(4 * 2.65 / 11, "0.96"))
Bp = boost(UB, 0.8)
check("標準1(3) A の系での B の速度 (−10/11, 2√3/11)（ローレンツ変換で）", close(Bp[1] / Bp[0], -10 / 11) and close(Bp[2] / Bp[0], 2 * s3 / 11) and close(math.hypot(10 / 11, 2 * s3 / 11), 4 * s7 / 11))
check("標準1(3) 合成の式の途中：−1.20/1.32、0.40√3×0.60/1.32", close(-1.20 / 1.32, -10 / 11) and close(0.4 * s3 * 0.6 / 1.32, 2 * s3 / 11))
ph = lambda cs: (1, cs, math.sqrt(1 - cs * cs))  # noqa: E731
f = lambda cs: boost(ph(cs), 0.6)  # noqa: E731
check("標準1(4) E測/E = 1.25(1 − 0.60cosθ)", all(close(f(cs)[0], 1.25 * (1 - 0.6 * cs)) for cs in np.linspace(-1, 1, 21)))
check("標準1(4) cosθ = 1/3 で等しく、観測者の系では cosθ' = −1/3", close(f(1 / 3)[0], 1) and close(f(1 / 3)[1] / f(1 / 3)[0], -1 / 3))
check("標準1(4) θ ≈ 71°、θ' ≈ 109°", shown(deg(math.acos(1 / 3)), "71") and shown(deg(math.acos(-1 / 3)), "109"))
check("標準1(5) S で真横：1.25 倍、観測者の系で cosθ' = −0.60", close(f(0)[0], 1.25) and close(f(0)[1] / f(0)[0], -0.6))
check("標準1(5) 観測者の系で真横：S で cosθ = 0.60、0.80 倍 = 1/γ", close(f(0.6)[1], 0, abs_=1e-12) and close(f(0.6)[0], 0.80) and close(1 / gam(0.6), 0.80))
check("標準1(5) cosθ が大きいほど小さい（1/3 をはさんで増減が分かれる）", all((f(cs)[0] > 1) == (cs < 1 / 3) for cs in np.linspace(-1, 1, 200)))
check("標準1 確かめ 極限：遅いとき w ≈ |uA − uB|", all(close(math.sqrt(1 - 1 / g2**2), abs_v, 1e-3) for g2, abs_v in [(gam(math.hypot(1e-3, 2e-3)) * gam(3e-3) * (1 - 1e-3 * 3e-3), math.hypot(-2e-3, 2e-3))]))
check("標準1 確かめ θ = 0 で 0.50、180° で 2.0（ドップラー効果と一致）", close(f(1)[0], 0.5) and close(f(-1)[0], 2) and close(math.sqrt(0.4 / 1.6), 0.5))
check("標準1 誤り1 符号を落とすと θ = 0 で −0.50E", close(dot(ph(1), (1.25, 0.75, 0)), -0.5))
check("標準1 誤り2 |uA − uB| = 0.80√3 ≈ 1.39 > 1", close(math.hypot(1.2, 0.4 * s3), 0.8 * s3) and shown(0.8 * s3, "1.39"))
g_ = lambda cs: 1.25 * (1 + 0.6 * cs)  # noqa: E731  S′ から S へ戻す倍率
check("標準1 もう一歩 立場を入れかえても、等しい向きは cosθ' = −1/3", close(g_(-1 / 3), 1))

# ── 標準2　光が運ぶ質量 ──────────────────────────
X = sp.symbols("X0:4")
Pm = sp.symbols("P0:4")
lam = sp.symbols("lambda")
Lt = lambda xx, pp: sp.Matrix(4, 4, lambda i, j: xx[i] * pp[j] - xx[j] * pp[i])  # noqa: E731
ps = sp.symbols("psi", real=True)
La = sp.Matrix([[sp.cosh(ps), -sp.sinh(ps), 0, 0], [-sp.sinh(ps), sp.cosh(ps), 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]])
xn, pn = list(La * sp.Matrix(X)), list(La * sp.Matrix(Pm))
check("標準2(1) L' = Λ L Λᵀ（変換した x、p で作り直したものと同じ）", sp.expand(Lt(xn, pn) - La * Lt(X, Pm) * La.T) == sp.zeros(4, 4))
xx, yy, tt, px_, py_, E_, c_ = sp.symbols("x y t p_x p_y E c", positive=True)
Lc = Lt((c_ * tt, xx, yy, 0), (E_ / c_, px_, py_, 0))
check("標準2(1) L¹² = x p_y − y p_x、L¹⁰ = xE/c − ct p_x", zero(Lc[1, 2] - (xx * py_ - yy * px_)) and zero(Lc[1, 0] - (xx * E_ / c_ - c_ * tt * px_)))
check("標準2(2) x を p の向きに動かしても変わらない", sp.expand(Lt([a + lam * b for a, b in zip(X, Pm)], Pm) - Lt(X, Pm)) == sp.zeros(4, 4))
# (3) 乱数の粒子（出会って分かれる）で中心の速度
ok = True
for _ in range(50):
    p1, p2 = random.uniform(-2, 2), random.uniform(-2, 2)
    m1, m2 = random.uniform(0, 1), random.uniform(0.1, 1)
    E1, E2 = math.hypot(p1, m1), math.hypot(p2, m2)
    x1, x2 = random.uniform(-3, 3), random.uniform(-3, 3)
    X_ = lambda t: ((x1 + p1 / E1 * t) * E1 + (x2 + p2 / E2 * t) * E2) / (E1 + E2)  # noqa: E731
    ok &= close(X_(5) - X_(2), 3 * (p1 + p2) / (E1 + E2), 1e-9, 1e-9)
check("標準2(3) 中心の速度 P_x c²/E全（乱数50組）", ok)
M_, ep = sp.symbols("M epsilon", positive=True)
check("標準2(4) M_A = M√(1 − 2ε/Mc²)、M_B = M√(1 + 2ε/Mc²)", zero((M_ - ep) ** 2 - ep**2 - M_**2 * (1 - 2 * ep / M_)) and zero((M_ + ep) ** 2 - ep**2 - M_**2 * (1 + 2 * ep / M_)))


def center(t, eps, D=1.0, M=1.0):
    EA, EB = M - eps, M + eps
    s = EA * (-eps / EA * t)
    if t < D:
        return (s + M * D + eps * t) / (2 * M)
    return (s + EB * (D + eps / EB * (t - D))) / (2 * M)


check("標準2(4) X = D/2 のまま（ε = 0.05、0.25 Mc²、いろいろな時刻）", all(close(center(t, q), 0.5) for q in (0.05, 0.25) for t in (0, 0.3, 0.5, 0.999, 1, 1.6, 10)))
newt = lambda t, q: 0.5 * (-q * t + 1 + q * (t - 1))  # noqa: E731
check("標準2(5) 質量が M のままなら、重心は D/2 − εD/(2Mc²) のまま", all(close(newt(t, 0.01), 0.5 - 0.005) for t in (1, 3, 9)))
check("標準2(5) μD/(2M) = εD/(2Mc²) から μ = ε/c²、1.0 MJ で 1.1e−11 kg", shown(1e6 / 9e16, "1.1e-11"))
x_ = sp.symbols("x", positive=True)
check("標準2(5) ε ≪ Mc² で M_A ≈ M − ε/c²、M_B ≈ M + ε/c²", sp.series(sp.sqrt(1 - 2 * x_), x_, 0, 2).removeO() == 1 - x_ and sp.series(sp.sqrt(1 + 2 * x_), x_, 0, 2).removeO() == 1 + x_)
check("標準2(5) 光の4元運動量 (ε, ε) の質量は0。それでも M_A < M < M_B", all(close(dot((q, q), (q, q)), 0) and math.sqrt((1 - q) ** 2 - q * q) < 1 < math.sqrt((1 + q) ** 2 - q * q) for q in (0.001, 0.05, 0.25)))
check("標準2 確かめ ε = 0.25：A の速さ 1/3、t = D/2 で A は −1/6、和 0.75(−1/6) + 0.25/2 + 1 = 1", close(0.25 / 0.75, 1 / 3) and close(0.75 * (-1 / 6) + 0.25 * 0.5 + 1, 1))
check("標準2 図1 B の速さ 1/5", close(0.25 / 1.25, 1 / 5))
check("標準2 誤り2 0.75M と √0.5 M ≈ 0.71M", shown(math.sqrt(0.5), "0.71") and close(math.sqrt(1 - 0.5), math.sqrt(0.75**2 - 0.25**2)))
check("標準2 誤り3 A と B だけの中心：届く直前 0.43D、届いたあと 0.50D", shown((-0.25 + 1) / 1.75, "0.43") and close((-0.25 * 1 + 1.25 * 1) / 2, 0.5))

# ── 標準3　重い粒子にはじかれた電子 ──────────────────
bb = sp.symbols("beta", positive=True)
w = 2 * bb / (1 + bb**2)
check("標準3(1) 1 − w² = (1 − β²)²/(1 + β²)²、K = 2γ²β²", zero(1 - w**2 - ((1 - bb**2) / (1 + bb**2)) ** 2) and zero((1 + bb**2) / (1 - bb**2) - 1 - 2 * bb**2 / (1 - bb**2)))


def Kmax(b, M, m):
    g = gam(b)
    return 2 * g * g * b * b * m / (1 + 2 * g * m / M + (m / M) ** 2)


ok = True
for _ in range(300):
    Mv, mv, b = random.uniform(0.1, 60), 1.0, random.uniform(0.05, 0.99)
    # 運動量の和が0の系へ移り、電子の運動量を逆にして戻す（解説とは別の道）
    g = gam(b)
    V = g * Mv * b / (g * Mv + mv)
    el = boost((mv, 0.0), V)
    back = boost((el[0], -el[1]), -V)
    ok &= close(back[0] - mv, Kmax(b, Mv, mv), 1e-8, 1e-10)
    q = back[1]
    K = back[0] - mv
    ok &= close(K * (g * Mv + mv), g * Mv * b * q, 1e-8, 1e-10)
check("標準3(2) K の式と K(γM + m) = γMuq（運動量の和が0の系ではね返す計算と一致、乱数300組）", ok)
Gm, mM = sp.symbols("Gamma r", positive=True)
check("標準3(2) (γM + m)² − γ²β²M² = M² + 2γMm + m²", zero(sp.expand((Gm + mM) ** 2 - (Gm**2 - 1)) - (1 + 2 * Gm * mM + mM**2)))
check("標準3(3) M = m で K = γ − 1", zero(2 * (Gm**2 - 1) / (2 + 2 * Gm) - (Gm - 1)))
g1 = 1 + 100 / MP
b1 = math.sqrt(1 - 1 / g1**2)
gb2 = g1**2 - 1
check("標準3(4) γ − 1 ≈ 0.10658、γ²β² ≈ 0.2245、補正 2γm/M ≈ 0.0012", shown(g1 - 1, "0.10658") and shown(gb2, "0.2245") and shown(0.10658 * 2.10658, "0.2245") and shown(2 * g1 * ME / MP, "0.0012"))
check("標準3(4) K ≈ 0.229 MeV（補正を入れても同じ）、100/0.229 ≈ 437", shown(2 * gb2 * ME, "0.229") and shown(Kmax(b1, MP, ME), "0.229") and shown(100 / 0.229, "437") and 435 < 100 / Kmax(b1, MP, ME) < 445)
check("標準3(4) はじめのエネルギーの約0.2%。遅くなるほど渡せる最大値は減る", shown(100 * Kmax(b1, MP, ME) / 100, "0.2") and all(Kmax(x, MP, ME) < Kmax(x + 0.01, MP, ME) for x in np.linspace(0.01, 0.43, 43)))
K1 = 2 * gb2 * ME
q1, p1 = math.sqrt(K1**2 + 2 * K1 * ME), math.sqrt(100**2 + 2 * 100 * MP)
check("標準3(5) 電子の運動量 0.54、陽子 445、比 0.12%", shown(q1, "0.54") and shown(p1, "445") and shown(100 * q1 / p1, "0.12"))
check("標準3 確かめ β² ≈ 0.183、2mu² ≈ 0.187 MeV（2割ほど小さい）、γ² ≈ 1.22", shown(b1**2, "0.183") and shown(2 * ME * b1**2, "0.187") and shown(g1**2, "1.22") and 0.15 < 1 - 1 / g1**2 < 0.25)
check("標準3 誤り1 陽子 0.43c、2u = 0.86c（< c）", shown(b1, "0.43") and shown(2 * b1, "0.86"))
check("標準3 誤り3 γ = 1.107 を2乗すると 0.230 MeV（積の形に 1.107 を入れても同じ）、γ − 1 = 100/938.3 を直接入れると 0.229", shown(2 * (1.107**2 - 1) * ME, "0.230") and shown(2 * (1.107 - 1) * (1.107 + 1) * ME, "0.230") and shown(2 * (100 / MP) * (100 / MP + 2) * ME, "0.229"))
# もう一歩：斜めにはじかれた電子
ok, big = True, 0
Mv, b = 5.0, 0.6
g = gam(b)
V = g * Mv * b / (g * Mv + 1)
for th in np.linspace(0, pi, 60)[1:]:
    el = boost((1.0, 0.0, 0.0), V)
    pc_ = abs(el[1])
    lab_ = boost((el[0], pc_ * math.cos(pi - th), pc_ * math.sin(pi - th)), -V)
    K, q = lab_[0] - 1, math.hypot(lab_[1], lab_[2])
    if q > 1e-9:
        ok &= close(K * (g * Mv + 1), g * Mv * b * q * lab_[1] / q, 1e-8, 1e-9)
    ok &= K <= Kmax(b, Mv, 1.0) + 1e-9
check("標準3 もう一歩 斜めでは K(γM + m) = γMuq cosα、K は正面で最大", ok)

# ── 標準4　3つに分かれるとき ────────────────────────
rng = np.random.default_rng(4)


def three(M, m1, m2, m3):
    """止まった M を、1 と (2,3) に分け、(2,3) の系で2つに分けて戻す（乱数）"""
    m23 = rng.uniform(m2 + m3, M - m1)
    lamf = lambda a, b_, d: a**4 + b_**4 + d**4 - 2 * (a * a * b_ * b_ + b_ * b_ * d * d + d * d * a * a)  # noqa: E731
    p = math.sqrt(max(lamf(M, m1, m23), 0)) / (2 * M)
    k = math.sqrt(max(lamf(m23, m2, m3), 0)) / (2 * m23)
    cs = rng.uniform(-1, 1)
    sn = math.sqrt(1 - cs * cs)
    P2 = (math.hypot(k, m2), k * cs, k * sn)
    P3 = (math.hypot(k, m3), -k * cs, -k * sn)
    V = p / math.hypot(p, m23)
    return (math.hypot(p, m1), -p, 0.0), boost(P2, -V), boost(P3, -V), m23


ok = True
hi = 0
E1max = (MK**2 + MPI**2 - (2 * MPI) ** 2) / (2 * MK)
for _ in range(4000):
    a, b_, d, m23 = three(MK, MPI, MPI, MPI)
    tot = [a[i] + b_[i] + d[i] for i in range(3)]
    ok &= close(tot[0], MK, 1e-9) and abs(tot[1]) < 1e-7 and abs(tot[2]) < 1e-7
    s = tuple(b_[i] + d[i] for i in range(3))
    ok &= close(a[0], (MK**2 + MPI**2 + dot(s, s)) / (2 * MK), 1e-9)
    hi = max(hi, a[0])
check("標準4(1) E1 = (M² + m1² − M23²)/2M（乱数4000回の崩壊で保存則と一致）", ok)
check("標準4(2) E1 は上限をこえず、上限に近づく", hi <= E1max + 1e-9 and hi > E1max - 0.5)
Q = MK - 3 * MPI
check("標準4(3) 74.9 MeV、E1 の最大 187.6、運動エネルギー 48.0、64%（残り36%）", shown(Q, "74.9") and shown(E1max, "187.6") and shown(E1max - MPI, "48.0") and shown(100 * (E1max - MPI) / Q, "64"))
pa = math.sqrt(E1max**2 - MPI**2)
check("標準4(4)ア 125 と 63（187.6 から計算しても同じ）、図の 125.4", shown(pa, "125") and shown(pa / 2, "63") and shown(math.sqrt(187.6**2 - MPI**2), "125") and shown(pa, "125.4"))
Eh = (MK - MPI) / 2
check("標準4(4)イ E = 177.05、109（図の 108.9）", close(Eh, 177.05) and shown(math.sqrt(Eh**2 - MPI**2), "109") and shown(math.sqrt(Eh**2 - MPI**2), "108.9"))
pc3 = math.sqrt((MK / 3) ** 2 - MPI**2)
check("標準4(4)ウ E ≈ 164.6、25.0 MeV ずつ、87（図の 87.1）", shown(MK / 3, "164.6") and shown(Q / 3, "25.0") and shown(pc3, "87") and shown(pc3, "87.1") and shown(math.sqrt(164.6**2 - MPI**2), "87"))
check("標準4(5) 上限 Mc²/2 = 52.85 MeV、0.1 MeV 小さいと 21 MeV²、4.6 MeV", close(MMU / 2, 52.85) and shown(2 * MMU * 0.1, "21") and shown(math.sqrt(2 * MMU * 0.1), "4.6") and math.sqrt(2 * MMU * 0.1) / MMU < 0.05)
check("標準4(5) 電子の質量を入れても上限は 52.85 MeV", shown((MMU**2 + ME**2) / (2 * MMU), "52.85"))
check("標準4 確かめ 2つの π は 153.0 MeV ずつ、和 493.6", shown(math.hypot(62.7, MPI), "153.0") and shown(187.6 + 2 * 153.0, "493.6"))
check("標準4 誤り1 74.9 MeV をもつと 163 MeV/c", shown(math.sqrt((MPI + Q) ** 2 - MPI**2), "163"))
check("標準4 誤り2 残りは 26.9 MeV、87 × 2 = 174", shown(Q - (E1max - MPI), "26.9") and 2 * 87 == 174)

# ── 標準5　宇宙を満たす弱い光と、速すぎる陽子 ──────────────
eps = 6.3e-4
Eth = MPI0 * (2 * MP + MPI0) * 1e12 / (4 * eps)
check("標準5(1) 分子 2.716e5 MeV²、E ≈ 1.08e20 ≈ 1.1e20 eV", shown(MPI0 * (2 * MP + MPI0), "2.716e5") and shown(Eth, "1.08e20") and shown(Eth, "1.1e20"))
sm = sp.symbols("s", positive=True)
EE, ee_ = sp.symbols("E epsilon", positive=True)
mp_ = sp.symbols("m_p", positive=True)
pp = sp.sqrt(EE**2 - mp_**2)
check("標準5(1) 近似なしの不変質量は m² + 2ε(E + p)、p → E で m² + 4Eε", zero(sp.expand((EE + ee_) ** 2 - (pp - ee_) ** 2 - mp_**2 - 2 * ee_ * (EE + pp))) and sp.limit((EE + pp) / (2 * EE), EE, sp.oo) == 1)
check("標準5(1) 17 J、0.15 kg で 15 m/s", shown(Eth * e, "17") and shown(math.sqrt(2 * 17 / 0.15), "15") and shown(math.sqrt(2 * Eth * e / 0.15), "15"))
gp = Eth / (MP * 1e6)
check("標準5(2) γ ≈ 1.15e11、2γε ≈ 145 MeV", shown(gp, "1.15e11") and shown(2 * gp * eps / 1e6, "145") and shown(2 * 1.15e11 * eps / 1e6, "145"))
lim = MPI0 * (1 + MPI0 / (2 * MP))
check("標準5(2) 止まった陽子に当てる限界 145 MeV（不変質量で直接）", shown(lim, "145") and close(MP**2 + 2 * MP * lim, (MP + MPI0) ** 2))
fr = MPI0 / (MP + MPI0)
check("標準5(3) 0.126 → 13%、残り 0.874", shown(fr, "0.126") and shown(100 * fr, "13") and shown(1 - fr, "0.874"))
check("標準5(4) ln3 = 1.10、ln0.874 = −0.135、8.1 回", shown(math.log(3), "1.10") and shown(math.log(0.874), "-0.135") and shown(1.10 / 0.135, "8.1") and 8 < math.log(3) / -math.log(1 - fr) < 8.3)
dist = 1 / (4.1e8 * 1e-32)
check("標準5(4) 2.44e23 m = 2600万光年（丸めた値から割っても同じ）、8回で約2億光年", shown(dist, "2.44e23") and shown(dist / 9.5e15, "2.6e7") and shown(2.44e23 / 9.5e15, "2.6e7") and shown(8 * dist / 9.5e15, "2e8"))
kT = 1.381e-23 * 2.725
nph = 2 * 1.2020569 / pi**2 * (kT / (1.0546e-34 * 2.998e8)) ** 3
uph = pi**2 / 15 * kT**4 / (1.0546e-34 * 2.998e8) ** 3
check("標準5 与えた値：4.1e8 個/m³、6.3e−4 eV（2.725 K の熱放射の式で）", shown(nph, "4.1e8") and shown(uph / nph / 1.602e-19, "6.3e-4"))
check("標準5 誤り1 135 MeV の約 8e11 倍", shown(Eth / (MPI0 * 1e6), "8e11"))
check("標準5 誤り2 同じ向きなら Eε − pε はほとんど0（E = 1e6 m で 2Eε の 1e−12 以下）", (lambda E: (E - math.sqrt(E * E - 1)) / (2 * E) < 1e-12)(1e6))
check("標準5 誤り3 (2/3)/0.126 ≈ 5.3、0.874⁵ ≈ 0.51", shown(2 / 3 / 0.126, "5.3") and shown(0.874**5, "0.51"))
Eg = (2 * 0.511e6) ** 2 / (4 * eps)
check("標準5 もう一歩 電子と陽電子の組：4e14 eV、約26万分の1", shown(Eg, "4e14") and shown(Eth / Eg / 1e4, "26"))

# ── 標準6　横へ押すと、前への速さが減る（m = c = F = 1） ─────────
p0, E0 = 0.75, 1.25
sol = solve_ivp(lambda t, y: [y[2] / math.sqrt(1 + y[2] ** 2 + y[3] ** 2), y[3] / math.sqrt(1 + y[2] ** 2 + y[3] ** 2), 0, 1], (0, 8), [0, 0, p0, 0], rtol=1e-11, atol=1e-12, dense_output=True)
ok = True
for t in (0.3, 1.0, 2.5, 5, 8):
    x, y = sol.sol(t)[:2]
    ok &= close(x, p0 * math.asinh(t / E0), 1e-7) and close(y, math.sqrt(E0**2 + t * t) - E0, 1e-7) and close(y, E0 * (math.cosh(x / p0) - 1), 1e-7)
check("標準6(3) x、y、軌道の式（運動方程式を数値で解いたものと一致）", ok)
th = math.sqrt(3) * E0
check("標準6(2) E = 2E0、u = (0.30, 0.87)、速さ 0.92", close(math.sqrt(E0**2 + th**2), 2 * E0) and close(p0 / 2.5, 0.30) and shown(th / 2.5, "0.87") and shown(math.sqrt(0.84), "0.92") and close(0.3**2 + 0.75, 0.84))
th_ = sp.symbols("theta", positive=True)
check("標準6(4) cosh の展開と、係数 E0F/(2p0²c²) = F/(2γ0 m u0²)", sp.series(sp.cosh(th_), th_, 0, 3).removeO() == 1 + th_**2 / 2 and close(E0 / (2 * p0**2), 1 / (2 * 1.25 * 0.6**2)))
check("標準6(5) 与えた値 cosh1 = 1.54、cosh2 = 3.76、arsinh√3 = 1.32", shown(math.cosh(1), "1.54") and shown(math.cosh(2), "3.76") and shown(math.asinh(math.sqrt(3)), "1.32"))
check("標準6(5) (0.75, 0.68)、(1.5, 3.45)、放物線 0.63（0.625）、2.5", shown(1.25 * 0.54, "0.68") and shown(1.25 * (math.cosh(1) - 1), "0.68") and shown(1.25 * 2.76, "3.45") and shown(1.25 * (math.cosh(2) - 1), "3.45") and shown(0.625, "0.63") and 0.625 * 4 == 2.5)
check("標準6(5) (2) の瞬間 x ≈ 0.99、y = 1.25、ct ≈ 2.17、速さが変わらなければ 1.30", shown(0.75 * 1.32, "0.99") and shown(sol.sol(th)[0], "0.99") and shown(sol.sol(th)[0], "0.988") and close(sol.sol(th)[1], 1.25, 1e-7) and shown(th, "2.17") and shown(0.6 * th, "1.30") and shown(0.6 * 2.17, "1.30"))
check("標準6 確かめ γ = 2.5 = 1/√(1 − 0.84)", close(gam(math.sqrt(0.84)), 2.5))
check("標準6 確かめ 極限 t → ∞ で u_x → 0、u_y → 1", p0 / math.hypot(E0, 1e6) < 1e-5 and close(1e6 / math.hypot(E0, 1e6), 1, 1e-9))
check("標準6 誤り1 √(0.36 + 0.75) ≈ 1.05 > 1", shown(math.sqrt(0.36 + 0.75), "1.05"))
ok = all(boost((math.sqrt(E0**2 + t * t), p0, t), 0.6)[1] < 0 for t in (0.1, 1, 5)) and close(boost((E0, p0, 0), 0.6)[1], 0, abs_=1e-12)
check("標準6 もう一歩 u0 で動く系では、はじめ止まっていて、p'_x が負になっていく", ok)

# ── 標準7　双曲線は、時空の円（c = 1、c²/g = 1） ─────────────
f_ = sp.symbols("phi", real=True)
R, g_s, cs_ = sp.symbols("R g c", positive=True)
Xv = [cs_**2 / g_s * sp.sinh(f_), cs_**2 / g_s * sp.cosh(f_)]
Uv = [cs_ * sp.cosh(f_), cs_ * sp.sinh(f_)]
d2 = lambda a, b: sp.simplify(-a[0] * b[0] + a[1] * b[1])  # noqa: E731
check("標準7(1) X·X = (c²/g)²、X·U = 0、dU/dτ = (g²/c²)X", zero(d2(Xv, Xv) - cs_**4 / g_s**2) and d2(Xv, Uv) == 0 and all(zero(sp.diff(u, f_) * g_s / cs_ - g_s**2 / cs_**2 * x) for u, x in zip(Uv, Xv)))
r_, om, t_ = sp.symbols("r omega t", positive=True)
rv = sp.Matrix([r_ * sp.cos(om * t_), r_ * sp.sin(om * t_)])
check("標準7(2) 円運動 r·r = r²、r·v = 0、a = −ω²r", zero(rv.dot(rv) - r_**2) and zero(rv.dot(rv.diff(t_))) and sp.simplify(rv.diff(t_, 2) + om**2 * rv) == sp.zeros(2, 1))
ok = True
for ph in np.linspace(0.05, 2, 9):
    O, A = (0.0, -1.0), (math.sinh(ph), math.cosh(ph) - 1)
    v = math.tanh(ph)
    ok &= close(boost(O, v)[0], boost(A, v)[0], 1e-9, 1e-9) and close(boost(A, v)[1] - boost(O, v)[1], 1, 1e-9)
check("標準7(3) A の系で、O と A は同じ時刻、距離はいつも c²/g（変換して確かめる）", ok)
check("標準7(4) tanh 0.5 = 0.46、tanh 1 = 0.76、交点 (0.13, 0.52)、(0.54, 1.18)", shown(math.tanh(0.5), "0.46") and shown(math.tanh(1), "0.76") and shown(math.cosh(0.5) - 1, "0.13") and shown(math.sinh(0.5), "0.52") and shown(math.cosh(1) - 1, "0.54") and shown(math.sinh(1), "1.18"))
ok = True
for ph in np.linspace(0, 2, 9):
    v = math.tanh(ph)
    A, B = (math.sinh(ph), math.cosh(ph) - 1), (1.25 * math.sinh(ph), 1.25 * math.cosh(ph) - 1)
    a, b_ = boost(A, v), boost(B, v)
    ok &= abs(a[0] - b_[0]) < 1e-9 and close(b_[1] - a[1], 0.25, 1e-9)
    h = 1e-5
    vB = (math.cosh(ph + h) - math.cosh(ph - h)) / (math.sinh(ph + h) - math.sinh(ph - h))
    ok &= close(vB, v, 1e-6, 1e-9)
    ok &= close((B[1] + 1) ** 2 - B[0] ** 2, 1.25**2)
check("標準7(5) B は A の系で同じ時刻に L だけ前、速度も同じ、双曲線の式も満たす", ok)
# 感じる加速度：B の世界線を固有時でたどって dU/dτ の大きさを数値で
h = 1e-4
RB = 1.25
UU = lambda ta: np.array([math.cosh(ta / RB), math.sinh(ta / RB)])  # noqa: E731
acc = (UU(1 + h) - UU(1 - h)) / (2 * h)
check("標準7(5) B の加速度 0.80g、100 m で 1.1e−14", close(math.sqrt(acc[1] ** 2 - acc[0] ** 2), 0.80, 1e-6) and close(1 / 1.25, 0.8) and shown(9.8 * 100 / 9e16, "1.1e-14"))
check("標準7 確かめ A (1.175, 0.543)、B (1.469, 0.929)、0.386² − 0.294² ≈ 0.0625", shown(math.sinh(1), "1.175") and shown(math.cosh(1) - 1, "0.543") and shown(1.25 * math.sinh(1), "1.469") and shown(1.25 * math.cosh(1) - 1, "0.929") and abs(0.386**2 - 0.294**2 - 0.0625) < 2e-4 and shown(0.25 * math.cosh(1), "0.386") and shown(0.25 * math.sinh(1), "0.294"))
tau7 = lambda R: quad(lambda p: math.sqrt((R * math.cosh(p)) ** 2 - (R * math.sinh(p)) ** 2), 0, 1)[0]  # 世界線にそった固有時  # noqa: E731
check("標準7 もう一歩 同じ同時の線（φ = 1）で、A の時計は φc/g、B の時計は φc/g_B（前の船が 1.25 倍速く進む）", close(tau7(1.0), 1.0) and close(tau7(1.25), 1 / 0.80))
psi_ = 1 + math.asinh(0.25 * math.sinh(1))
Bv = (math.sinh(psi_), 0.25 + math.cosh(psi_))
Av = (math.sinh(1), math.cosh(1))
dv = boost((Bv[0] - Av[0], Bv[1] - Av[1]), math.tanh(1))
check("標準7 誤り2 同じ g で同時に出ると、A の系の間隔は φ = 1 で約1.7倍", abs(dv[0]) < 1e-9 and shown(dv[1] / 0.25, "1.7"))
check("標準7 誤り1 図の上で直角にひくと傾き −tanh1 < 0", -math.tanh(1) < 0)

# ── 標準8　同じ拍子で加速し続けると ───────────────────
mc2, qV = 938.0, 0.100
K0 = math.sqrt(2 * qV * mc2 / pi)
check("標準8(1) ω0·T − 2π = 2π(γ − 1) = 2πK/mc²", close(2 * pi * (1 + 5 / mc2) - 2 * pi, 2 * pi * 5 / mc2, 1e-9))
s2 = solve_ivp(lambda ph, y: [2 * qV * mc2 / pi * math.cos(ph)], (0, pi / 2), [0.0], rtol=1e-10)
check("標準8(2) d(K²)/dφ = (2eVmc²/π)cosφ を 0 から 90° まで → K最大²", close(math.sqrt(s2.y[0, -1]), K0, 1e-8))
check("標準8(4) 59.7、7.7 MeV、10.9 MeV、0.0082、0.8%、3.0°", shown(K0**2, "59.7") and shown(K0, "7.7") and shown(K0, "7.73") and shown(K0 * math.sqrt(2), "10.9") and shown(7.7 / 938, "0.0082") and shown(100 * (1 - 1 / (1 + K0 / mc2)), "0.8") and shown(360 * K0 / mc2, "3.0") and shown(360 * 0.0082, "3.0"))


def laps(phi0, mc, qv, nmax=2000):
    """すき間を1回ずつ通る計算。(最大の K, そこまでの周の数) を返す"""
    K, ph, best, nb = 0.0, phi0, 0.0, 0.0
    for i in range(nmax):
        K += qv * math.cos(ph)
        if K > best:
            best, nb = K, (i + 1) / 2
        ph += pi * K / mc
        if ph > pi / 2:
            break
    return best, nb


ka, na = laps(0.0, mc2, qV)
kb, nb = laps(-pi / 2 + 1e-3, mc2, qV)
check("標準8(2)(5) すき間を1回ずつ通る計算でも 7.7 MeV、約50周", shown(ka, "7.7") and 48 < na < 53)
check("標準8(3) −90° の近くから始めると約 10.9 MeV", shown(kb, "10.9"))
I = quad(lambda u: 2 * u / math.sqrt(math.sin(u * u)), 0, math.sqrt(pi / 2))[0]
check("標準8(5) 積分 2.62、周の数 ≈ 51", shown(I, "2.62") and shown(938 * 2.62 / (2 * pi * 7.73), "51"))
check("標準8(6) 電圧4倍で2倍。電子の式の値 0.18 MeV", close(math.sqrt(4), 2) and shown(math.sqrt(2 * 0.1 * ME / pi), "0.18"))
K, ph = 0.1, 0.0
d1 = 180 * 0.10 / ME
K2 = 0.1 + 0.1 * math.cos(math.radians(d1))
d2_ = 180 * K2 / ME
check("標準8(6) 電子を1回ずつ追う：35°、0.18 MeV、64°、合計 > 90°", shown(d1, "35") and shown(K2, "0.18") and shown(d2_, "64") and d1 + d2_ > 90)
check("標準8 確かめ 7.7/0.20 ≈ 39 周", shown(7.7 / 0.2, "39") or 38 < 7.7 / 0.2 < 39)
check("標準8 誤り1 2つの遅れの差は1%ほど", 0.005 < (g_v := 1 + K0 / mc2) - 1 < 0.01 and close(2 * pi * (g_v - 1) / (2 * pi * (1 - 1 / g_v)), g_v))
check("標準8 誤り2 1周 eV cosφ とすると 5.5 MeV", shown(K0 / math.sqrt(2), "5.5"))
check("標準8 誤り3 30周では 6.0 MeV まで", close(30 * 0.2, 6.0) and 6.0 < K0)

# ── 標準9　光の帆（M = c = 1） ───────────────────────
ok = True
for W in (0.01, 0.3, 1.5, 20.0):
    b = W / (1 + W)
    ok &= close((1 + b) / (1 - b), 1 + 2 * W, 1e-9) and close(math.sqrt((1 + W) ** 2 - W**2), math.sqrt(1 + 2 * W), 1e-9)
check("標準9(1) 黒い帆の β と M'", ok)


def mirror(W, n=20000):
    """光子を1つずつ当て、4元運動量の保存で鏡の速度を更新する（解説とは別の道）"""
    p, dW, Rs = 0.0, W / n, 0.0
    for _ in range(n):
        E = math.hypot(1, p)
        # 光子（+x、エネルギー dW）が、質量1のままの鏡に正面からはね返る：運動量の和が0の系で向きを逆に
        V = (p + dW) / (E + dW)
        k = boost((dW, dW), V)
        r = boost((k[0], -k[1]), -V)
        Rs += r[0]
        p = p + dW - r[1]
    return p / math.hypot(1, p), Rs


ok = True
for W in (0.01, 0.3, 1.5, 20.0):
    b, Rs = mirror(W)
    ok &= close(math.sqrt((1 + b) / (1 - b)), 1 + 2 * W, 1e-3) and close(Rs, (1 - math.sqrt((1 - b) / (1 + b))) / 2, 1e-3) and Rs < 0.5
check("標準9(2)(5) 鏡の帆の式と R < Mc²/2（光子を1つずつ当てる計算と一致）", ok)
check("標準9(3) 黒い帆 0.60・2M・γ = 1.25・運動 0.50・熱 1.0", close(1.5 / 2.5, 0.6) and close(math.sqrt(4), 2) and close((gam(0.6) - 1) * 2, 0.5))
bm = 15 / 17
check("標準9(3) 鏡の帆 15/17 ≈ 0.88・γ = 17/8・運動 1.125・R = 0.375、合計 1.5", close((1 + bm) / (1 - bm), 16) and shown(bm, "0.88") and close(gam(bm), 17 / 8) and close(17 / 8 - 1, 1.125) and close(1.5 - 1.125, 0.375) and close((1 - 0.25) / 2, 0.375))
check("標準9(4) 運動量 1.875 = 1.5 + 0.375 = γβ", close(gam(bm) * bm, 1.875) and close(1.5 + 0.375, 1.875))
Wd = sp.symbols("W", positive=True)
check("標準9(6) W が小さいとき β ≈ W と 2W", sp.limit(Wd / (1 + Wd) / Wd, Wd, 0) == 1 and sp.limit(((1 + 2 * Wd) ** 2 - 1) / ((1 + 2 * Wd) ** 2 + 1) / Wd, Wd, 0) == 2)
check("標準9(4) どの W でも鏡の帆のほうが速い", all(((1 + 2 * q) ** 2 - 1) / ((1 + 2 * q) ** 2 + 1) > q / (1 + q) for q in np.linspace(0.01, 50, 500)))
check("標準9 誤り1 γ = 2.5 で β ≈ 0.92、運動量 2.3 > 1.5", shown(math.sqrt(1 - 1 / 2.5**2), "0.92") and shown(math.sqrt(2.5**2 - 1), "2.3"))
check("標準9 誤り3 γ(1 − β) = 1 は β = 0 だけ", all(gam(b) * (1 - b) < 1 for b in np.linspace(0.001, 0.999, 500)))

raise SystemExit(0 if ok_all else 1)
