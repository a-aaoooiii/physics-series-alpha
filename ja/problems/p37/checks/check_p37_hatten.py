#!/usr/bin/env python3
"""問題集 第37巻「相転移」発展1〜5・総合1 の検算（丙）。
答え、解説の要になる途中の結果、「確かめ」「よくある誤り」「もう一歩」・図の数値を、解説の式をなぞらずに確かめる。
式は SymPy、値は数値（配置の数え上げ、転送行列、微分方程式の数値解、数値積分）で。
使い方: python3 -B ja/problems/p37/checks/check_p37_hatten.py   （各行が OK なら合格）"""
import itertools
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq, minimize_scalar

ok_all = True
pi, ln, sqrt, exp = math.pi, math.log, math.sqrt, math.exp
sinh, cosh, tanh = math.sinh, math.cosh, math.tanh
R, kB = 8.314, 1.38e-23


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(u, v, rel=1e-6, abs_=0.0):
    return abs(u - v) <= max(abs_, rel * abs(v))


def rnd(x, s):
    """丸める前の値 x を四捨五入すると、本文に書いた値 s（書いた桁まで）に一致するか。"""
    m, _, e = s.lower().partition("e")
    e = int(e) if e else 0
    nd = len(m.split(".")[1]) if "." in m else 0
    return abs(math.floor(abs(x) / 10.0**e * 10**nd + 0.5 + 1e-9) / 10**nd - abs(float(m))) < 1e-9 and (x < 0) == (float(m) < 0)


def confs(n):
    return np.array(list(itertools.product((1, -1), repeat=n)))


# ═════════ 発展1　2つ先の隣とも相互作用する鎖 ═════════
def chain_E(c, J1, J2):
    """輪にした n 個の鎖のエネルギー（配置ごと）。"""
    return -J1 * (c * np.roll(c, -1, 1)).sum(1) - J2 * (c * np.roll(c, -2, 1)).sum(1)


c12 = confs(12)
for r, e0, cnt in ((-0.3, -0.7, 2), (-0.45, -0.55, 2), (0.4, -1.4, 2), (-0.55, -0.55, 4), (-0.8, -0.8, 4), (-2.0, -2.0, 4)):
    E = chain_E(c12, 1.0, r)
    check(f"発展1 (1) 12個の輪、J2 = {r}J1：いちばん低いのは1個あたり {e0}J1、{cnt} 通り", near(E.min() / 12, e0, 1e-12) and (abs(E - E.min()) < 1e-9).sum() == cnt)
E = chain_E(c12, 1.0, -0.8)
check("発展1 (1) J2 < −J1/2 のいちばん低い配置は、どれも ↑↑↓↓ のくり返し（2つ先がすべて逆向き）", all((c * np.roll(c, -2)).sum() == -12 for c in c12[abs(E - E.min()) < 1e-9]))


def exact_chain(J1, J2, b, n=400):
    """(σ_i, σ_{i+1}) の4状態の転送行列（τ を使わない別の道）で、1個あたりの ln Z と隣の相関。"""
    st = [(1, 1), (1, -1), (-1, 1), (-1, -1)]

    def lam(x):
        M = np.array([[exp(x * q[0] * q[1] + b * J2 * p[0] * q[1]) if p[1] == q[0] else 0.0 for q in st] for p in st])
        return max(np.linalg.eigvals(M).real)

    x = b * J1
    return ln(lam(x)), (ln(lam(x + 1e-5)) - ln(lam(x - 1e-5))) / 2e-5


def lam1(J1, J2, b):
    return exp(b * J2) * cosh(b * J1) + sqrt(exp(2 * b * J2) * sinh(b * J1)**2 + exp(-2 * b * J2))


def cor(J1, J2, b):
    return sinh(b * J1) / sqrt(sinh(b * J1)**2 + exp(-4 * b * J2))


for J2, b in ((-0.3, 0.7), (-0.5, 1.3), (-0.8, 2.0), (0.6, 0.9)):
    g, m = exact_chain(1.0, J2, b)
    check(f"発展1 (2) 自由エネルギーと相関が、4状態の転送行列と一致（J2 = {J2}J1、βJ1 = {b}）", near(g, ln(lam1(1, J2, b)), 1e-10) and near(m, cor(1, J2, b), 1e-7))
x, bJ = sp.symbols("x b", real=True)
S = sp.sqrt(sp.exp(2 * bJ) * sp.sinh(x)**2 + sp.exp(-2 * bJ))
L1 = sp.exp(bJ) * sp.cosh(x) + S
check("発展1 (2) ∂λ1/∂x = e^{βJ2} sinh x · λ1/S", sp.simplify(sp.diff(L1, x) - sp.exp(bJ) * sp.sinh(x) * L1 / S) == 0)
check("発展1 (2) λ1 は固有方程式を満たす", sp.simplify(sp.expand((L1**2 - 2 * sp.exp(bJ) * sp.cosh(x) * L1 + sp.exp(2 * bJ) - sp.exp(-2 * bJ)).rewrite(sp.exp))) == 0)
phi = (1 + sqrt(5)) / 2
f = lambda J2, T: -T * ln(lam1(1, J2, 1 / T))
ent = lambda J2, T, h=1e-5: -(f(J2, T + h) - f(J2, T - h)) / (2 * h)
check("発展1 (3) T→0 で s → k ln((1+√5)/2)、相関 → 1/√5", near(ent(-0.5, 0.08), ln(phi), 1e-6) and near(cor(1, -0.5, 1 / 0.08), 1 / sqrt(5), 1e-6))
check("発展1 (3) (1+√5)/2 = 1.618 = 1.6×1.011、ln = 0.481（0.470 + 0.011）、0.48k", rnd(phi, "1.618") and rnd(phi / 1.6, "1.011") and rnd(ln(phi), "0.481") and rnd(ln(1.6), "0.470") and rnd(ln(phi), "0.48") and rnd(sqrt(5), "2.236"))
check("発展1 (3) 1 mol あたり 4.0 J/(mol K)、1/√5 = 0.45", rnd(R * ln(phi), "4.0") and rnd(1 / sqrt(5), "0.45"))
bx = 9.0
check("発展1 (3) 落とした項は e^{−2x} 倍ほど", abs(lam1(1, -0.5, bx) / (exp(bx / 2) * phi) - 1) < 2 * exp(-2 * bx))


def allowed(n):
    return [c for c in itertools.product((1, -1), repeat=n) if all(not (c[i] == c[i + 1] == -1) for i in range(n - 1))]


an = [len(allowed(n)) for n in range(1, 10)]
check("発展1 (3) 許される τ の並べ方 2, 3, 5, 8, 13, …, a_9 = 89", an[:5] == [2, 3, 5, 8, 13] and an[8] == 89 and all(an[k] == an[k - 1] + an[k - 2] for k in range(2, 9)))
nine = allowed(9)
mid = sum(c[4] for c in nine) / 89
check("発展1 確かめ：9個の真ん中が −1 は 25 通り、平均 0.44", sum(c[4] == -1 for c in nine) == 25 and rnd(mid, "0.44"))
check("発展1 確かめ：J2 = 0 で tanh、J1 → 0 で 2cosh βJ2", near(cor(1, 0, 0.7), tanh(0.7), 1e-12) and near(lam1(1, 0, 0.7), 2 * cosh(0.7), 1e-12) and near(lam1(1e-9, 0.6, 1.0), 2 * cosh(0.6), 1e-8))
E4 = lambda pat, J1, J2: chain_E(np.array([pat * 3]), J1, J2)[0] / 12
check("発展1 誤り：1つおきは J1 − J2、J2 = −J1 で全部そろうは 0、↑↑↓↓ は −J1", near(E4([1, -1, 1, -1], 1, -0.8), 1.8) and near(E4([1, 1, 1, 1], 1, -1), 0, abs_=1e-12) and near(E4([1, 1, -1, -1], 1, -1), -1))
check("発展1 誤り：1.5 通りなら 0.41k、n = 3 で 4.5 通り（本当は5）、n = 4 で 8 通り", rnd(ln(1.5), "0.41") and near(8 * 0.75**2, 4.5) and an[2] == 5 and an[3] == 8)
check("発展1 もう一歩：J2 = −0.49J1 で、kT = 0.002J1 では s ≈ 0、0.1J1 では 0.48k の近く（10% 以内）", abs(ent(-0.49, 0.004, 1e-6)) < 0.05 and near(ent(-0.49, 0.1), ln(phi), 0.1))
check("発展1 図1(b)：低温で 1、1/√5、0", near(cor(1, -0.3, 25), 1, 1e-3) and near(cor(1, -0.5, 25), 1 / sqrt(5), 1e-6) and cor(1, -0.8, 25) < 1e-3)


# ═════════ 発展2　隣を1段だけ正確に扱う ═════════
def cluster(z, K, xp):
    """中心と隣 z 個の配置を全部数えて、中心の平均と隣の平均。"""
    c = confs(z + 1)
    w = np.exp(K * c[:, 0] * c[:, 1:].sum(1) + xp * c[:, 1:].sum(1))
    return (c[:, 0] * w).sum() / w.sum(), (c[:, 1] * w).sum() / w.sum()


F = lambda z, K, q: (z - 1) * ln(cosh(q + K) / cosh(q - K)) - 2 * q


def root(z, K):
    return brentq(lambda q: F(z, K, q), 1e-3, 60) if F(z, K, 1e-3) > 0 else 0.0


for z, K in ((3, 0.7), (4, 0.45), (6, 0.25)):
    q = root(z, K)
    a, b = cluster(z, K, q)
    check(f"発展2 (1) 整理した条件の解で、数え上げの <σ0> = <σ1>（z = {z}）", q > 0.1 and near(a, b, 1e-8))
for z in (3, 4, 6, 8):
    Kc = 0.5 * ln(z / (z - 2))
    check(f"発展2 (1) z = {z}：tanh Kc = 1/(z−1)。Kc の下では解は0だけ、上では0でない解", near(tanh(Kc), 1 / (z - 1), 1e-12) and root(z, 0.995 * Kc) == 0 and root(z, 1.01 * Kc) > 0.01)
xs, Ks = sp.symbols("xs Ks", positive=True)
check("発展2 (1) F' の形：tanh の差 = sinh 2K/(cosh·cosh)、分母 = (cosh 2x' + cosh 2K)/2",
      sp.simplify((sp.tanh(xs + Ks) - sp.tanh(xs - Ks) - sp.sinh(2 * Ks) / (sp.cosh(xs + Ks) * sp.cosh(xs - Ks))).rewrite(sp.exp)) == 0
      and sp.simplify((sp.cosh(xs + Ks) * sp.cosh(xs - Ks) - (sp.cosh(2 * xs) + sp.cosh(2 * Ks)) / 2).rewrite(sp.exp)) == 0)
Tc = lambda z: 2 / ln(z / (z - 2))
check("発展2 (2) 2.89J（ln 2 = 0.6931）、4.93J（ln 1.5 = 0.4055）", rnd(Tc(4), "2.89") and rnd(Tc(6), "4.93") and rnd(2 / 0.6931, "2.89") and rnd(2 / 0.4055, "4.93"))
Texact = 2 / ln(1 + sqrt(2))
check("発展2 (2) 表の割合：76%・27%、33%・9%", rnd((4 / Texact - 1) * 100, "76") and rnd((Tc(4) / Texact - 1) * 100, "27") and rnd((6 / 4.51 - 1) * 100, "33") and rnd((Tc(6) / 4.51 - 1) * 100, "9"))
check("発展2 (2) z → 2 で 0、z が大きいと (z−1)J、zJ との比は 1", Tc(2 + 1e-12) < 0.08 and near(Tc(200), 199, 1e-4) and near(Tc(1e5) / 1e5, 1, 2e-5))


def tree_corr(K, depth=3, z=3):
    """輪のない枝分かれ（深さ3、22個）で、中心からの相関 <σ0σj> を配置の和で求める（下から順に片づける計算を使わず、行列で）。"""
    par, lev = [-1], [0]
    front = [0]
    for d in range(1, depth):
        new = []
        for p in front:
            for _ in range(z if p == 0 else z - 1):
                par.append(p)
                lev.append(d)
                new.append(len(par) - 1)
        front = new
    n = len(par)
    c = confs(n)
    w = np.exp(K * sum(c[:, i] * c[:, par[i]] for i in range(1, n)))
    return n, lev, [float((c[:, 0] * c[:, j] * w).sum() / w.sum()) for j in range(n)]


n, lev, cc = tree_corr(0.4)
check(f"発展2 (3) 枝分かれ（{n} 個）の数え上げで <σ0σj> = tanh^r K、r 歩の点は z(z−1)^(r−1) 個", all(near(cc[j], tanh(0.4)**lev[j], 1e-10) for j in range(n)) and lev.count(1) == 3 and lev.count(2) == 6)
t0 = 0.2
check("発展2 (3) 和 = (1+t)/(1−(z−1)t)（z = 4）", near(1 + sum(4 * 3**(r - 1) * t0**r for r in range(1, 200)), (1 + t0) / (1 - 3 * t0), 1e-12))
walks = {}
for s1, s2 in itertools.product(((1, 0), (-1, 0), (0, 1), (0, -1)), repeat=2):
    if (s1[0] + s2[0], s1[1] + s2[1]) != (0, 0):
        p = (s1[0] + s2[0], s1[1] + s2[1])
        walks[p] = walks.get(p, 0) + 1
check("発展2 (3) 正方格子の2歩の道は 12 通り、行き先は 8 個、ななめの4点には2通り", sum(walks.values()) == 12 and len(walks) == 8 and sorted(walks.values()) == [1] * 4 + [2] * 4)
c4 = confs(4)
w4 = np.exp(0.6 * (c4 * np.roll(c4, -1, 1)).sum(1))
tt = tanh(0.6)
check("発展2 (3) 4つの輪の向かい合う相関は 2t²/(1+t⁴) で、2t² より小さい", near((c4[:, 0] * c4[:, 2] * w4).sum() / w4.sum(), 2 * tt**2 / (1 + tt**4), 1e-12))
check("発展2 確かめ：z = 2 で (1+t)/(1−t) = e^{2K}、z = 4 で Kc = 0.347、級数で 0.333", near((1 + tt) / (1 - tt), exp(1.2), 1e-12) and rnd(ln(2) / 2, "0.347") and rnd(0.347 - 0.347**3 / 3, "0.333"))


def T_naive(z):
    return 1 / brentq(lambda k: z * (z - 1) * k * tanh(k) - 1, 1e-3, 5)


def naive_m(z, K):
    """h' = (z−1)J<σ0> と決めたときの <σ0>（くり返し代入）。"""
    m = 0.5
    for _ in range(6000):
        a = (cosh((z - 1) * K * m + K) / cosh((z - 1) * K * m - K))**z
        m = (a - 1) / (a + 1)
    return m


check("発展2 誤り：h' = (z−1)J<σ0> とすると z(z−1)K tanh K = 1 で、正方格子 3.4J、z = 2 で 1.3J", rnd(T_naive(4), "3.4") and rnd(T_naive(2), "1.3") and naive_m(4, 1.02 / T_naive(4)) > 0.1 and naive_m(4, 0.97 / T_naive(4)) < 1e-6)
check("発展2 誤り：指数を z のままにすると tanh Kc = 1/z で、正方格子 3.9J、z = 2 で 1.8J", rnd(1 / math.atanh(1 / 4), "3.9") and rnd(1 / math.atanh(1 / 2), "1.8"))
Kc4 = 0.5 * ln(2)
check("発展2 もう一歩：x'² は K − Kc に比例（臨界指数 1/2）", near(root(4, Kc4 + 2e-4)**2 / root(4, Kc4 + 1e-4)**2, 2, 0.01))
check("発展2 図2：K = 0.50 の交点 x' = 1.236、2x' = 2.472", rnd(root(4, 0.5), "1.236") and rnd(2 * root(4, 0.5), "2.472"))

# ═════════ 発展3　正方格子の転移の温度を、解かずに当てる ═════════


def even_poly(Lx, Ly):
    """端の開いた Lx×Ly の格子で、どの点にも偶数本が集まる図形の数を、長さごとに数える。"""
    idx = lambda i, j: i * Ly + j
    ed = [(idx(i, j), idx(i + 1, j)) for i in range(Lx - 1) for j in range(Ly)] + [(idx(i, j), idx(i, j + 1)) for i in range(Lx) for j in range(Ly - 1)]
    out = {}
    for mask in range(1 << len(ed)):
        par = 0
        k = mask
        while k:
            b = k & -k
            u, v = ed[b.bit_length() - 1]
            par ^= (1 << u) ^ (1 << v)
            k ^= b
        if par == 0:
            L = bin(mask).count("1")
            out[L] = out.get(L, 0) + 1
    return ed, out


ed, ev = even_poly(4, 3)
cc12 = confs(12)
K0 = 0.37
prs = sum(cc12[:, u] * cc12[:, v] for u, v in ed)
Zd = float(np.exp(K0 * prs).sum())
check("発展3 (1)（あ）4×3 の格子（端は開いたまま）で、Z = 2^N cosh^(組の数) Σ tanh^L", near(Zd, 2**12 * cosh(K0)**len(ed) * sum(n * tanh(K0)**L for L, n in ev.items()), 1e-12))
# （い）：外側をすべて上向きにそろえた 3×2 の向きの集まりは、4×3 の点（正方形の角）の上の閉じた線と1対1
c6 = confs(6).reshape(-1, 3, 2)
big = np.ones((len(c6), 5, 4), dtype=int)
big[:, 1:4, 1:3] = c6
Lb = ((big[:, 1:, :] != big[:, :-1, :]).sum((1, 2)) + (big[:, :, 1:] != big[:, :, :-1]).sum((1, 2)))
hist = {int(L): int((Lb == L).sum()) for L in np.unique(Lb)}
check("発展3 (1)（い）逆向きの領域の境の長さの分布が、もう1つの正方格子の閉じた線の数と一致（3×2 の向き ↔ 4×3 の点）", hist == ev)
cells = {(1, 1), (2, 1), (1, 2), (3, 2)}
per = sum((i + a, j + b) not in cells for i, j in cells for a, b in ((1, 0), (-1, 0), (0, 1), (0, -1)))
check("発展3 図1 の図形は L = 12", per == 12)
Kst = lambda q: -0.5 * ln(tanh(q))
Kc = 0.5 * ln(1 + sqrt(2))


def g_ons(q):
    kap = 2 * sinh(2 * q) / cosh(2 * q)**2
    return ln(2 * cosh(2 * q)) + quad(lambda a: ln((1 + sqrt(max(0.0, 1 - (kap * math.sin(a))**2))) / 2), 0, pi / 2, limit=400)[0] / pi


check("発展3 (2) g(K) = g(K*) + ln sinh 2K（厳密解の積分で K = 0.2、0.35、0.6）", all(near(g_ons(q), g_ons(Kst(q)) + ln(sinh(2 * q)), 1e-8) for q in (0.2, 0.35, 0.6)))
check("発展3 (2) sinh 2K sinh 2K* = 1、K** = K", all(near(sinh(2 * q) * sinh(2 * Kst(q)), 1, 1e-12) and near(Kst(Kst(q)), q, 1e-10) for q in (0.1, 0.3, 0.9)))
check("発展3 (2) ln(1+√2) = 0.881、Kc = 0.441、kTc = 2.27J（2/0.881 でも）", rnd(ln(1 + sqrt(2)), "0.881") and rnd(Kc, "0.441") and rnd(1 / Kc, "2.27") and rnd(2 / 0.881, "2.27") and near(Kst(Kc), Kc, 1e-12))
dg = (g_ons(Kc + 1e-5) - g_ons(Kc - 1e-5)) / 2e-5
check("発展3 (3) 厳密解の g'(Kc) = √2、相関 0.71、同じ向きの確率 0.85", near(dg, sqrt(2), 1e-3) and rnd(1 / sqrt(2), "0.71") and rnd((1 + 1 / sqrt(2)) / 2, "0.85") and rnd((1 + 0.707) / 2, "0.85") and rnd(1 / sqrt(2), "0.707"))
check("発展3 (3) dK*/dK = −1/sinh 2K（K = 0.3）、Kc で −1", near((Kst(0.3 + 1e-6) - Kst(0.3 - 1e-6)) / 2e-6, -1 / sinh(0.6), 1e-6) and near(-1 / sinh(2 * Kc), -1, 1e-12) and near(cosh(2 * Kc), sqrt(2), 1e-12))
check("発展3 確かめ：K → 0 で g → ln 2、K → ∞ で g → 2K", near(g_ons(1e-4), ln(2), 1e-6) and near(g_ons(3.0), 6.0, 1e-6))
check("発展3 確かめ：tanh Kc = e^{−2Kc} = 0.414、2J/ln 3 = 1.8J < 2.27J < 4J", rnd(tanh(Kc), "0.414") and rnd(exp(-2 * Kc), "0.414") and rnd(2 / ln(3), "1.8"))
Kbad = brentq(lambda q: tanh(q) - exp(-q), 0.1, 3)
kb = -ln(tanh(0.30))
check("発展3 誤り：重み e^{−K} なら 1.64J、K = 0.30 は2回で 0.17", rnd(1 / Kbad, "1.64") and rnd(-ln(tanh(kb)), "0.17"))
check("発展3 誤り：組を N と数えると相関 1.41", rnd(sqrt(2), "1.41"))


# ═════════ 発展4　全員が全員と相互作用する ═════════
def allall(N, r):
    """状態数（二項係数）をそのまま使って <m²> を求める。r = Tc/T。"""
    M = np.arange(-N, N + 1, 2, dtype=float)
    lg = np.vectorize(math.lgamma)
    lw = math.lgamma(N + 1) - lg((N + M) / 2 + 1) - lg((N - M) / 2 + 1) + r * M**2 / (2 * N)
    p = np.exp(lw - lw.max())
    return float((p * (M / N)**2).sum() / p.sum())


c8 = confs(8)
pairs = sum(c8[:, i] * c8[:, j] for i in range(8) for j in range(i))
check("発展4 (1) E = −(NJ/2)m² + J/2（8個の全配置）", np.allclose(-pairs / 8, -4 * (c8.mean(1))**2 + 0.5))
ms = sp.symbols("ms")
ss = sp.series(-(1 + ms) / 2 * sp.log((1 + ms) / 2) - (1 - ms) / 2 * sp.log((1 - ms) / 2), ms, 0, 6).removeO()
check("発展4 (1) s((1+m)/2) = ln2 − m²/2 − m⁴/12 − …", sp.simplify(sp.expand_log(ss, force=True) - (sp.log(2) - ms**2 / 2 - ms**4 / 12)) == 0)
for r in (0.5, 0.8):
    check(f"発展4 (1) Tc/T = {r}：<m²> = 1/[N(1 − Tc/T)]（N = 20000、1% 以内）", near(allall(20000, r) * 20000, 1 / (1 - r), 0.01))
check("発展4 (1) T > Tc で山は1つ、T < Tc（0.9Tc）で2つ", (lambda P: P(1.0 / 1.1)[0] == 1 and P(1 / 0.9)[0] == 2)(lambda r: (int(sum(1 for i in range(1, 1999) if (v := [1 * (-(1 + q) / 2 * ln((1 + q) / 2) - (1 - q) / 2 * ln((1 - q) / 2) + r * q * q / 2) for q in (-1 + (i - 1 + 0.5) / 1000, -1 + (i + 0.5) / 1000, -1 + (i + 1 + 0.5) / 1000)])[1] > v[0] and v[1] >= v[2])),)))
I0 = quad(lambda u: exp(-u**4), 0, 8)[0]
I2 = quad(lambda u: u * u * exp(-u**4), 0, 8)[0]
G4 = sqrt(12) * I2 / I0
check("発展4 (2) 積分 0.906、0.306、比 0.338、√12 = 3.464、係数 1.17", rnd(I0, "0.906") and rnd(I2, "0.306") and rnd(0.306 / 0.906, "0.338") and rnd(sqrt(12), "3.464") and rnd(G4, "1.17"))
check("発展4 (2) 二項係数の数え上げで <m²>√N → 1.17（N = 160000、1% 以内）", near(allall(160000, 1.0) * 400, G4, 0.01))
check("発展4 (2) N = 1.0e6：2.0e-6 → 1.4e-3（0.0014）、1.17e-3 → 0.034、24倍ほど", rnd(sqrt(2e-6), "1.4e-3") and rnd(sqrt(G4 / 1e3), "0.034") and rnd(sqrt(G4 / 1e3) / sqrt(2e-6), "24"))


def nu_eff(N, tr):
    """t を決めたときの、<m²> と (1) の形・(2) の形との比。"""
    v = allall(N, 1 / (1 + tr))
    return v * N * (1 - 1 / (1 + tr)), v * sqrt(N) / G4


a1 = nu_eff(40000, 0.05)
a2 = nu_eff(40000, 0.00025)
print(a1, a2) if "-v" in sys.argv else None
check("発展4 (3) N = 40000：Nt² = 100 では (1) の形（1% 以内）、Nt² = 0.0025 では (2) の形（4% 以内）", near(a1[0], 1, 0.012) and near(a2[1], 1, 0.04))
d = sp.symbols("d", positive=True)
check("発展4 (3) Nt² = t^{(4−d)/2}：指数が0になるのは d = 4", sp.simplify(2 - d / 2 - (4 - d) / 2) == 0 and sp.solve((4 - d) / 2, d) == [4])
N_ = lambda tr, dd: tr**(-dd / 2)
check("発展4 確かめ：d = 3 で N = 1e3・0.1、1e6・0.01。d = 5 で N = 1e5・10、100", near(N_(0.01, 3), 1e3) and near(1e3 * 1e-4, 0.1) and near(N_(1e-4, 3), 1e6) and near(1e6 * 1e-8, 0.01) and near(N_(0.01, 5), 1e5) and near(1e5 * 1e-4, 10) and near(N_(1e-4, 5) * 1e-8, 100))
check("発展4 確かめ：T → ∞ で <m²> = 1/N", near(allall(1000, 0.0) * 1000, 1, 1e-9))
check("発展4 誤り：N = 10⁶ で 1/√N = 0.001。N = 2 のそろった配置は −J/2", near(1 / sqrt(1e6), 0.001) and near(-2 / 2 + 0.5, -0.5))
check("発展4 誤り：N = ξ/ℓ なら Nt² = t^{3/2}", near(0.01**-0.5 * 0.01**2, 0.01**1.5))

# ═════════ 発展5　冷やしすぎは、どこまで続くか ═════════
a0, b5, g5, J5, Tt = 1.0e-23, -4.0e-22, 1.0e-21, 1.0e-21, 400.0
x1 = -b5 / (2 * g5)
check("発展5 x1 = 0.20、Tt − T0 = b²/(4a0 g) = 4.0 K", near(x1, 0.20) and near(b5**2 / (4 * a0 * g5), 4.0))
fT = lambda m, dT=0.0: a0 * (4.0 - dT) * m**2 + b5 * m**4 + g5 * m**6
check("発展5 Tt で f − f0 = g m²(m² − x1)²", all(near(fT(m), g5 * m**2 * (m**2 - x1)**2, 1e-9, 1e-34) for m in (0.1, 0.3, 0.5)))
q = 2 * x1 * sqrt(2 * g5 / J5)
prof = lambda s: sqrt(x1 / (1 + exp(-q * s)))
df = lambda m: 2 * a0 * 4.0 * m + 4 * b5 * m**3 + 6 * g5 * m**5
sol = solve_ivp(lambda s, y: [y[1], df(y[0]) / J5], (-12, 8), [prof(-12), sqrt(2 * fT(prof(-12)) / J5)], rtol=1e-11, atol=1e-13, dense_output=True)
check("発展5 (1) 2階の微分方程式を左端から数値で解いた m(x) と一致（−10ℓ〜6ℓ）", all(near(sol.sol(s)[0], prof(s), 2e-3) for s in (-10, -5, 0, 3, 6)))
xw = [brentq(lambda s: prof(s)**2 / x1 - v, -40, 40) for v in (0.1, 0.9)]
check("発展5 (1) q = 0.566、4 ln3 = 4.40、幅 7.8ℓ、端は ±3.88ℓ", rnd(q, "0.566") and near(4 * 1.10, 4.40) and rnd(4.40 / 0.566, "7.8") and rnd(xw[1] - xw[0], "7.8") and rnd(xw[1], "3.88"))
Gam = sqrt(2 * g5 * J5) * x1**2 / 4
dm = lambda s: (prof(s + 1e-5) - prof(s - 1e-5)) / 2e-5
GN = quad(lambda s: fT(prof(s)) + 0.5 * J5 * dm(s)**2, -60, 60, points=[-8, 0, 8], limit=400)[0]
check("発展5 (2) Γ = √(2gJ) x1²/4 = 1.4e-23 J（1.41e-23）を、x の数値積分で", rnd(Gam, "1.4e-23") and rnd(Gam, "1.41e-23") and near(GN, Gam, 1e-5))
# 平らな境より損の少ない形がないこと：幅を変えた境では増える
Gw = lambda w: quad(lambda s: fT(prof(s / w)) + 0.5 * J5 * (dm(s / w) / w)**2, -60 * w, 60 * w, points=[-8 * w, 0, 8 * w], limit=400)[0]
check("発展5 (2) 幅を 0.8 倍・1.25 倍にした境は、どちらも損が大きい", Gw(0.8) > Gam * 1.01 and Gw(1.25) > Gam * 1.01)
ds = a0 * x1
gain = lambda dT: -minimize_scalar(lambda m: fT(m, dT), bounds=(0.3, 0.6), method="bounded", options=dict(xatol=1e-12)).fun
check("発展5 (3) Δs = 2.0e-24 J/K。谷の深さは ΔsΔT（ΔT = 0.16 K で 2% 以内）", near(ds, 2.0e-24) and near(gain(0.16), ds * 0.16, 0.02))
dF = lambda r, dT: 4 * pi * r**2 * Gam - 4 * pi / 3 * r**3 * ds * dT
need = ln(6.0e35)
bar = lambda dT: -minimize_scalar(lambda r: -dF(r, dT), bounds=(0.1, 3 * 2 * Gam / (ds * dT) / 2), method="bounded", options=dict(xatol=1e-9)).fun
dTs = brentq(lambda u: bar(u) - need * kB * Tt, 0.02, 3.0)
rs = 2 * Gam / (ds * dTs)
check("発展5 (3) 1.79 + 35×2.30 = 82.3 → 82、本当は 82.4", rnd(1.79 + 35 * 2.30, "82") and rnd(need, "82"))
check("発展5 (3) 山の頂上を数値で探した ΔT = 0.16 K、半径 88ℓ", rnd(dTs, "0.16") and rnd(rs, "88"))
Fs = 82 * 5.52e-21
r2 = 3 * 4.53e-19 / (4 * pi * 1.41e-23)
check("発展5 (3) 途中の値：kT = 5.52e-21、ΔF* = 4.53e-19、ρ*² = 7.7e3、ρ* = 88、ΔT = 0.16", near(kB * 400, 5.52e-21) and rnd(Fs, "4.53e-19") and rnd(r2, "7.7e3") and rnd(sqrt(r2), "88") and rnd(2 * 1.41e-23 / (2.0e-24 * 88), "0.16"))
check("発展5 (3) ΔF* = 16πΓ³/[3(ΔsΔT)²] = (4π/3)ρ*²Γ", near(bar(0.3), 16 * pi * Gam**3 / (3 * (ds * 0.3)**2), 1e-6) and near(4 * pi / 3 * (2 * Gam / (ds * 0.3))**2 * Gam, bar(0.3), 1e-6))
check("発展5 (3) 半径は境の幅の10倍以上、ΔT は 4.0 K の 4%", rs / 7.8 > 10 and rnd(dTs / 4.0 * 100, "4"))
m0 = sqrt(0.10)
check("発展5 確かめ：x = 0 の左辺・右辺はどちらも −2gm×0.010", near(J5 * (prof(1e-3) - 2 * prof(0) + prof(-1e-3)) / 1e-6, -2 * g5 * m0 * 0.010, 1e-3) and near(df(m0), -2 * g5 * m0 * 0.010, 1e-9))


def dT_of(G=Gam, s=ds, h=need):
    return sqrt(16 * pi * G**3 / (3 * h * kB * Tt)) / s


check("発展5 誤り：Γ が半分だと山は 1/8、ΔT = 0.057 K", rnd(dT_of(G=Gam / 2), "0.057") and near(quad(lambda s: fT(prof(s)), -60, 60, points=[-8, 0, 8])[0], Gam / 2, 1e-5))
check("発展5 誤り：ΔF* = kT とすると ΔT = 1.5 K（9倍ほど）、半径は約 10ℓ", rnd(dT_of(h=1), "1.5") and rnd(dT_of(h=1) / dTs, "9") and rnd(2 * Gam / (ds * dT_of(h=1)), "10"))
check("発展5 誤り：x1 を忘れると ΔT は 1/5 の 0.032 K", rnd(dT_of(s=a0), "0.032"))
check("発展5 もう一歩：1年（3.2e7 s）待つと 100 kT、ΔT = 0.15 K", rnd(ln(6.0e35 * 3.2e7), "100") and rnd(dT_of(h=ln(6.0e35 * 3.2e7)), "0.15") and rnd(365.25 * 86400, "3.2e7"))

# ═════════ 総合1　表面についた原子の層 ═════════
eps = 300.0  # ε/k_B（K）
occ = [(1, 0), (1, 1), (2, 1), (4, 0), (4, 2), (5, 2), (5, 1), (7, 1), (8, 2)]
check("総合1 図1：原子が9個、隣り合う組が4つ", len(occ) == 9 and sum((i + 1, j) in occ for i, j in occ) + sum((i, j + 1) in occ for i, j in occ) == 4)
check("総合1 (1) 1席の θ から 2θ − 1 = tanh[(μ+ε0)/2kT]", near(2 * exp(1.4) / (1 + exp(1.4)) - 1, tanh(0.7), 1e-12))


def grid(be, bm, Lx=4, Ly=3):
    """4×3 の輪の格子で、原子の数 N と組の数を全部数える。bm = β(μ + ε0)。"""
    n = (confs(Lx * Ly) + 1) // 2
    g = n.reshape(-1, Lx, Ly)
    pr = (g * np.roll(g, 1, 1)).sum((1, 2)) + (g * np.roll(g, 1, 2)).sum((1, 2))
    w = np.exp(be * pr + bm * n.sum(1))
    return n, g, pr, w / w.sum()


n, g, pr, w = grid(1.0, 0.3)
sg = 2 * g - 1
ss_ = (sg * np.roll(sg, 1, 1)).sum((1, 2)) + (sg * np.roll(sg, 1, 2)).sum((1, 2))
Eg = -1.0 * pr - 0.3 * n.sum(1)
Ei = -0.25 * ss_ - (0.15 + 1.0) * sg.sum((1, 2))
check("総合1 (2) E − μN と、J = ε/4、h = (μ+ε0)/2 + ε のイジング模型の差は、全配置で同じ定数", np.ptp(Eg - Ei) < 1e-10)
n, g, pr, w = grid(1.0, -2.0)
check("総合1 (2) μ = −ε0 − 2ε で θ = 1/2（数え上げ）、300 K で e^{−2} = 0.135（0.14）", near((n.mean(1) * w).sum(), 0.5, 1e-12) and rnd(exp(-2), "0.135") and rnd(exp(-2), "0.14"))


def B_count(be, z=1e-4):
    """1列でなく面（4×4 の輪）で、まばらなときの θ と圧力 ln Ξ/M を数え、Π A1/kT = θ + Bθ² の B を読む。"""
    n = (confs(16) + 1) // 2
    g = n.reshape(-1, 4, 4)
    pr = (g * np.roll(g, 1, 1)).sum((1, 2)) + (g * np.roll(g, 1, 2)).sum((1, 2))
    N = n.sum(1)
    w = np.exp(be * pr + N * ln(z))
    # Ξ − 1 を小さいまま足す
    P = math.log1p(w[N > 0].sum()) / 16
    th = (N * w).sum() / w.sum() / 16
    return (P - th) / th**2


check("総合1 (3) B = [1 − 4(e^{βε} − 1)]/2（4×4 の数え上げ。ε = 0、βε = 0.2、1.0）", all(near(B_count(be), 0.5 * (1 - 4 * (exp(be) - 1)), 0.01, 0.003) for be in (0.0, 0.2, 1.0)))
check("総合1 (3) B = 0 は 1.3e3 K（300/0.223）", rnd(eps / ln(1.25), "1.3e3") and rnd(300 / 0.223, "1.3e3") and rnd(ln(1.25), "0.223"))
nl = (confs(18) + 1) // 2


def line(be, bm, wall=2.0):
    """段差の列（18席の輪）。1個 −(ε0 + wall·ε)、組 −ε、bm = β(μ + ε0)。θ と、境の割合。"""
    e1 = be * (nl * np.roll(nl, 1, 1)).sum(1) + (bm + wall * be) * nl.sum(1)
    w1 = np.exp(e1 - e1.max())
    return (nl.mean(1) * w1).sum() / w1.sum(), ((nl != np.roll(nl, 1, 1)).mean(1) * w1).sum() / w1.sum()


check("総合1 (4) 数え上げ：列の θ = 1/2 は μ = −ε0 − 3ε（βε = 0.8、2.0、5.0）。壁の得がなければ −ε0 − ε", all(near(line(be, -3 * be)[0], 0.5, 1e-9) and near(line(be, -be, 0.0)[0], 0.5, 1e-9) for be in (0.8, 2.0, 5.0)))
check("総合1 (4) 境の割合 1/(e^(ε/2kT) + 1)（βε = 0.8、2.0、2% 以内）", all(near(line(be, -3 * be)[1], 1 / (exp(be / 2) + 1), 0.02) for be in (0.8, 2.0)))
check("総合1 (4) 60 K：βε = 5、e^−5 = 0.0067、1/√0.0067 は約12、13組に1つ", near(eps / 60, 5) and rnd(exp(-5), "0.0067") and rnd(1 / sqrt(0.0067), "12") and rnd(exp(2.5), "12") and rnd(1 + exp(2.5), "13"))
check("総合1 (4) 圧力を上げると、列の θ は切れ目なく増える（60 K、β(μ+ε0) が −17 から −13。0.05 きざみで、とびは 0.2 より小さい）", (lambda a: a.min() > 0 and a.max() < 0.2)(np.diff([line(5.0, q)[0] for q in np.arange(-17, -13, 0.05)])))
check("総合1 (5) 平均場 300 K、厳密 170 K（2.269×75）", near(4 * eps / 4, 300) and rnd(2.269 * 75, "170") and rnd(Texact, "2.269"))
yan = lambda T: (1 - sinh(2 * 75 / T)**-4)**0.125
check("総合1 (6) 150 K：2J/kT = 1、sinh⁴1 = 1.907、0.476、m0 = 0.911、θ = 0.04・0.96", near(150 / 150, 1) and rnd(sinh(1)**4, "1.907") and rnd(1 - 1 / 1.907, "0.476") and rnd(yan(150), "0.911") and rnd((1 - yan(150)) / 2, "0.04") and rnd((1 + yan(150)) / 2, "0.96") and rnd(0.476**0.125, "0.911"))


def strip(T, h_over, L=10):
    """幅 L の輪の転送行列で、h ≠ 0 の θ（図2 の点）。h_over = (μ − μ1)/ε。"""
    K, xh = 75 / T, h_over * eps / (2 * T)
    s = 2 * ((np.arange(1 << L)[:, None] >> np.arange(L)) & 1) - 1
    tot = s.sum(1)
    half = np.exp(K * (s * np.roll(s, 1, 1)).sum(1) / 2 + xh * tot / 2)
    A = np.array([[exp(K), exp(-K)], [exp(-K), exp(K)]])
    v = np.ones(1 << L)
    for _ in range(300):
        u = (half * v).reshape((2,) * L)
        for a in range(L):
            u = np.moveaxis(np.tensordot(A, u, axes=(1, a)), 0, a)
        u = u.reshape(-1) * half
        v = u / np.linalg.norm(u)
    return (1 + (v * v * tot).sum() / L) / 2


check("総合1 図2：250 K の点（0.04、0.1、0.3、1.0）", all(near(strip(250, a), b, 2e-3) for a, b in ((0.04, 0.5846), (0.1, 0.6895), (0.3, 0.8541), (1.0, 0.9645))))
check("総合1 図2：150 K の点（0.04、0.1、0.3、1.0）と、h → +0 の 0.956", all(near(strip(150, a), b, 1e-3) for a, b in ((0.04, 0.9658), (0.1, 0.974), (0.3, 0.9864), (1.0, 0.9974))) and near((1 + yan(150)) / 2, 0.9557, 1e-4))


def mf_theta(T, mu):
    """平均場近似の θ（μ は、μ1 = −ε0 − 2ε から測る。ε/k_B = 300 K、エネルギーは K 単位）。"""
    m = 0.0
    for _ in range(20000):
        m = tanh((300 * m + mu / 2) / T)
    return (1 + m) / 2


der = (mf_theta(360, 0.01) - mf_theta(360, -0.01)) / 0.02
check("総合1 (7) 平均場近似の数値解で ∂θ/∂μ = 1/[4k(T − Tc)]（360 K）", near(der, 1 / (4 * 60), 1e-4))
check("総合1 (7) 数のゆらぎ T/[4(T − Tc)]：T → ∞ で 1/4", near(1e9 / (4 * (1e9 - 300)), 0.25, 1e-5) and near(0.5 * 0.5, 0.25))
yt = lambda tr: (1 - sinh(2 * Kc / (1 + tr))**-4)**0.125
check("総合1 (8) 厳密な式で −t = 1.0e-2 は 0.69、1.0e-4 は 0.39", rnd(yt(-1e-2), "0.69") and rnd(yt(-1e-4), "0.39"))
check("総合1 (8) 10・4.49（4.5）・1.78（1.8）分の1、予想 0.069・0.15・0.39、0.69/0.39 = 1.8", near(100**0.5, 10) and rnd(100**0.326, "4.49") and rnd(100**0.326, "4.5") and rnd(100**0.125, "1.78") and rnd(0.69 / 10, "0.069") and rnd(0.69 / 4.49, "0.15") and rnd(0.69 / 1.78, "0.39") and rnd(0.69 / 0.39, "1.8"))
xi2 = lambda T: 1 / (-ln(tanh(1 / T)) - 2 / T)  # 2次元の厳密な相関長（Tc より上、kT/J）
check("総合1 (9) 2次元の厳密な相関長は、t が 1/100 で 100倍（2% 以内）", near(xi2(Texact * 1.0001) / xi2(Texact * 1.01), 100, 0.02))


def Tc_diag(jd, n=5):
    """ななめの相互作用 jd·J を足した正方格子の kTc/J。幅 n と n+1 の輪の相関の長さを、幅で割った値が等しくなるところ。"""
    def y(K, w):
        s = 2 * ((np.arange(1 << w)[:, None] >> np.arange(w)) & 1) - 1
        u = K * (s * np.roll(s, 1, 1)).sum(1) / 2
        A = np.exp(u[:, None] + u[None, :] + K * (s @ s.T) + jd * K * (s @ (np.roll(s, 1, 1) + np.roll(s, -1, 1)).T))
        e = np.linalg.eigvalsh(A)
        return ln(e[-1] / e[-2]) * w
    return 1 / brentq(lambda K: y(K, n) - y(K, n + 1), 0.1, 0.6)


check("総合1 (9) ななめの引き合い（0.1J、0.3J）を足すと Tc は上がる（足さなければ 2.27J に 1% で一致）", near(Tc_diag(0.0), Texact, 0.01) and Texact < Tc_diag(0.1) < Tc_diag(0.3))
th = sp.symbols("th")
check("総合1 確かめ：−ln(1 − θ) = θ + θ²/2 + …", sp.series(-sp.log(1 - th), th, 0, 3).removeO() == th + th**2 / 2)
Mn, Nn = 200000, 30000
lnW = lambda M: math.lgamma(M + 1) - math.lgamma(Nn + 1) - math.lgamma(M - Nn + 1)
check("総合1 確かめ：置き方の数を席の数で微分すると −ln(1 − θ)", near((lnW(Mn + 1) - lnW(Mn - 1)) / 2, -ln(1 - Nn / Mn), 1e-4))
check("総合1 確かめ：平均場の 150 K は 0.96（厳密 0.911 より大きい）", rnd(brentq(lambda m: m - tanh(2 * m), 0.5, 1), "0.96") and near(150 / 300, 0.5))
check("総合1 誤り：同じ席を忘れると B = −2(e^{βε} − 1)（ε = 0 で 0、いつも負）", near(-2 * (exp(0) - 1), 0, abs_=1e-15) and -2 * (exp(0.01) - 1) < 0)
check("総合1 誤り：1/2 を1回だけだと、T → ∞ で 1/2。0か1の量の分散は最大 1/4", near(max(p * (1 - p) for p in np.linspace(0, 1, 1001)), 0.25))

sys.exit(0 if ok_all else 1)
