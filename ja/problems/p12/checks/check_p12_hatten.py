#!/usr/bin/env python3
"""問題集 第12巻「解析力学Ⅰ」発展1〜5・総合1〜2 の検算（丙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤りの値・ヒントの内容を、解説の式をなぞらずに確かめる。
式は SymPy で、値は数値（小さな時間の刻みで運動を追う計算、数値積分、総当たりの最小）で確かめる。
≈ の値は、丸める前の値を四捨五入して比べる。
使い方: python3 -B ja/problems/p12/checks/check_p12_hatten.py   （各行が OK なら合格）"""
import math
import sys

import numpy as np
import sympy as sp

ok_all = True
G = 9.8
PI = math.pi


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, rel=1e-9, abs_=1e-12):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def sig(x, n):
    """有効数字 n けたに四捨五入した値"""
    if x == 0:
        return 0.0
    k = n - 1 - math.floor(math.log10(abs(x)))
    return round(x, k)


def is_sig(x, shown, n):
    return close(sig(float(x), n), shown, 1e-12)


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


def zero_num(e, subs_list, tol=1e-9):
    return all(abs(complex(sp.N(e.subs(s)))) < tol for s in subs_list)


def simpson(f, a, b, n=4000):
    h = (b - a) / n
    s = f(a) + f(b)
    for i in range(1, n):
        s += (4 if i % 2 else 2) * f(a + i * h)
    return s * h / 3


def rk4(f, y, t1, n):
    h = t1 / n
    y = np.array(y, dtype=float)
    out = [y.copy()]
    for i in range(n):
        t = i * h
        k1 = f(t, y)
        k2 = f(t + h / 2, y + h / 2 * k1)
        k3 = f(t + h / 2, y + h / 2 * k2)
        k4 = f(t + h, y + h * k3)
        y = y + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        out.append(y.copy())
    return np.array(out)


def bisect(f, a, b, n=200):
    fa = f(a)
    for _ in range(n):
        m_ = (a + b) / 2
        if (f(m_) > 0) == (fa > 0):
            a = m_
        else:
            b = m_
    return (a + b) / 2


def lagrange(L, q, t):
    """d/dt(∂L/∂q̇) − ∂L/∂q"""
    qd = sp.diff(q, t)
    Q, V = sp.symbols("Q_ V_")
    Ls = L.subs(qd, V).subs(q, Q)
    back = {V: qd, Q: q}
    return sp.diff(sp.diff(Ls, V).subs(back), t) - sp.diff(Ls, Q).subs(back)


t = sp.symbols("t", real=True)
m, l, g, a, b, c, R, A, w, Om, rho, r, w0, mu, I_, p = sp.symbols(
    "m ell g a b c R A omega Omega rho r omega_0 mu I p", positive=True)
Rat = sp.Rational
pi = sp.pi

# ══ 発展1　地球の中を通る、いちばん早いトンネル ══════════════════
s_ = sp.symbols("s", positive=True)
v2 = g * (R**2 - r**2) / R
check("発展1 (1) 重力 mgr/R の仕事から v² = g(R²−r²)/R", zero(2 * sp.integrate(g * s_ / R, (s_, r, R)) - v2))
rp = sp.symbols("r_p", real=True)
vv = sp.symbols("v_", positive=True)
f1 = sp.sqrt(rp**2 + r**2) / vv
check("発展1 (1) 第一積分 r'∂f/∂r' − f = −r²/(v√(r'²+r²))", zero(rp * sp.diff(f1, rp) - f1 + r**2 / (vv * sp.sqrt(rp**2 + r**2))))
rp2 = R**2 * r**2 * (r**2 - b**2) / (b**2 * (R**2 - r**2))
check("発展1 (1) 答えの r'² で r⁴/((R²−r²)(r'²+r²)) = b²/(R²−b²)", sp.simplify(r**4 / ((R**2 - r**2) * (rp2 + r**2)) - b**2 / (R**2 - b**2)) == 0)
check("発展1 (1) 途中の式：r²(R²−b²) − b²(R²−r²) = R²(r²−b²)", zero(r**2 * (R**2 - b**2) - b**2 * (R**2 - r**2) - R**2 * (r**2 - b**2)))
# 円 r = b はオイラー-ラグランジュ方程式を満たさない（∂f/∂r ≠ 0）
fr = sp.diff(sp.sqrt(rp**2 + r**2) / sp.sqrt(R**2 - r**2), r).subs(rp, 0)
check("発展1 (1) 注意：r = b のままの円は、r' = 0 で ∂f/∂r > 0 なので停留する形ではない", float(fr.subs({R: 1, r: 0.5})) > 0)
al = sp.symbols("alpha", positive=True)
r2a = b**2 * sp.cos(al) ** 2 + R**2 * sp.sin(al) ** 2
check("発展1 (2) r² = b²cos²α + R²sin²α で r dr = (R²−b²) sinα cosα dα、根号の中も積になる",
      zero(sp.diff(r2a, al) / 2 - (R**2 - b**2) * sp.sin(al) * sp.cos(al)) and zero(R**2 - r2a - (R**2 - b**2) * sp.cos(al) ** 2) and zero(r2a - b**2 - (R**2 - b**2) * sp.sin(al) ** 2))


def hypo(bb, n=4000):
    """R = g = 1。半径 (1−b)/2 の円が内側を転がる曲線。(r, φ) の並び（いちばん深いところで φ = 0）"""
    q = (1 - bb) / 2
    u = np.linspace(0, 2 * PI * q, n + 1)
    X = (1 - q) * np.cos(u) + q * np.cos((1 - q) / q * u)
    Y = (1 - q) * np.sin(u) - q * np.sin((1 - q) / q * u)
    return np.hypot(X, Y), np.unwrap(np.arctan2(Y, X)) - PI * q


for bb in (0.3, 0.6, 0.98):
    rr, ph = hypo(bb)
    # 時間：dt = ds/v を、端の特異性を避けて α の式と、曲線の折れ線の両方で
    drr, dph = np.gradient(rr), np.gradient(ph)
    mid = slice(200, -200)
    ratio = (drr[mid] / dph[mid]) ** 2 / (rr[mid] ** 2 * (rr[mid] ** 2 - bb**2) / (bb**2 * (1 - rr[mid] ** 2)) + 1e-30)
    keep = rr[mid] > bb * 1.02 if bb < 0.9 else rr[mid] > bb + 0.002
    check(f"発展1 もう一歩：b = {bb}R で、円を転がした曲線が (1) の方程式を満たす（最大のずれ {abs(ratio[keep] - 1).max():.1e}）", abs(ratio[keep] - 1).max() < 2e-3)
    seg = np.hypot(np.diff(rr * np.cos(ph)), np.diff(rr * np.sin(ph)))
    rm = (rr[1:] + rr[:-1]) / 2
    cut = 40
    T_mid = (seg[cut:-cut] / np.sqrt(1 - rm[cut:-cut] ** 2)).sum()
    # 端の近く（r ≈ 1）は v² = 1 − r² が時間に比例して 0 になるので、一定の割合で補う
    vend = math.sqrt(1 - rr[cut] ** 2)
    ds_end = seg[:cut].sum()
    T_tot = T_mid + 2 * 2 * ds_end / vend
    check(f"発展1 (2) b = {bb}R：曲線に沿って ds/v を足した時間 {T_tot:.4f} と π√(1−b²) = {PI * math.sqrt(1 - bb**2):.4f}", close(T_tot, PI * math.sqrt(1 - bb**2), 2e-3))
    check(f"発展1 (3) b = {bb}R：端から端までの角 {ph[-1] - ph[0]:.4f} と π(1−b)、長さ 2(1−b²)", close(ph[-1] - ph[0], PI * (1 - bb), 1e-6) and close(seg.sum(), 2 * (1 - bb**2), 1e-5))
gi = simpson(lambda q: (1 - 0.36) * math.cos(q) ** 2 / (0.36 * math.cos(q) ** 2 + math.sin(q) ** 2), 0, PI / 2)
check("発展1 (3) 与える積分 = (π/2)(R/b − 1)（b = 0.6R、置きかえて数値積分）", close(gi, PI / 2 * (1 / 0.6 - 1), 1e-9))
D = sp.symbols("D", positive=True)
bD = R - D / pi
check("発展1 (3) b = R − D/π で π²(R²−b²)/(gR) = D(2πR−D)/(gR)", zero(pi**2 * (R**2 - bD**2) / (g * R) - D * (2 * pi * R - D) / (g * R)))
RE, DD = 6.4e6, 4.0e5
T2 = DD * (2 * PI * RE - DD) / (G * RE)
Tb = math.sqrt(T2)
check("発展1 (3) 深さ 127 km、2πR ≈ 4.02×10⁷ m、2πR−D ≈ 3.98×10⁷ m", round(DD / PI / 1e3) == 127 and round(400 / 3.14) == 127 and is_sig(2 * PI * RE, 4.02e7, 3) and is_sig(2 * PI * RE - DD, 3.98e7, 3))
check("発展1 (3) t² ≈ 25.4×10⁴ s²、√25.4 ≈ 5.04、t ≈ 504 s ≈ 8.4 分", is_sig(T2, 25.4e4, 3) and is_sig(4.00 * 3.98 / (9.8 * 6.4) * 100, 25.4, 3) and is_sig(math.sqrt(25.4), 5.04, 3) and round(Tb) == 504 and round(Tb / 60, 1) == 8.4)
Ts = PI * math.sqrt(RE / G)
check("発展1 (3) まっすぐ：2.54×10³ s、約42分。約1/5 の時間", is_sig(Ts, 2.54e3, 3) and round(Ts / 60) == 42 and abs(Tb / Ts - 0.2) < 0.005)
check("発展1 (3) まっすぐなトンネルの深さ 3.1×10³ m（近似 D²/8R と、近似しない値）", is_sig(DD**2 / (8 * RE), 3.1e3, 2) and is_sig(RE * (1 - math.cos(DD / RE / 2)), 3.1e3, 2))
vb = math.sqrt(G * (RE**2 - (RE - DD / PI) ** 2) / RE)
vs = math.sqrt(G / RE) * RE * math.sin(DD / RE / 2)
check("発展1 (3) 速さ：いちばん深いところ 1.6×10³ m/s（= gt/π）、まっすぐは約 0.25 km/s、約6倍", is_sig(vb, 1.6e3, 2) and close(vb, G * Tb / PI, 1e-9) and round(vs / 1e3, 2) == 0.25 and is_sig(math.sqrt(2 * 9.8 * 3.1e3), 2.5e2, 2) and round(vb / vs) == 6)
check("発展1 確かめ D → 0 で √(2πD/g) = 2π√(a/g)（2πa = D）、D = πR で π√(R/g)", zero(sp.limit(D * (2 * pi * R - D) / (g * R) / D, D, 0) - 2 * pi / g) and zero(4 * pi**2 * (D / (2 * pi)) / g - 2 * pi * D / g) and zero((D * (2 * pi * R - D) / (g * R)).subs(D, pi * R) - pi**2 * R / g))
Ltun = 2 * (RE**2 - (RE - DD / PI) ** 2) / RE
check("発展1 確かめ 長さ約 504 km、平均 1.0 km/s、まっすぐの平均 0.16 km/s", round(Ltun / 1e3) == 504 and round(Ltun / Tb / 1e3, 1) == 1.0 and round(400 / 2540, 2) == 0.16 and round(DD / Ts / 1e3, 2) == 0.16)
check("発展1 誤り2 重力一定：D = 400 km で 1.57 → 1.58 km/s、中心では 11 と 7.9 km/s（約1.4倍）", round(vb / 1e3, 2) == 1.57 and round(math.sqrt(2 * G * DD / PI) / 1e3, 2) == 1.58 and round(math.sqrt(2 * G * RE) / 1e3) == 11 and round(math.sqrt(G * RE) / 1e3, 1) == 7.9 and round(math.sqrt(2), 1) == 1.4)
check("発展1 誤り3 半分の角を取りちがえると深さ 2D/π ≈ 255 km、D = πR では 2R", round(2 * DD / PI / 1e3) == 255 and close(2 * PI * RE / PI, 2 * RE))
# もう一歩：はじめに速さがあると浅くなる（平らな地面のサイクロイドの途中から使う）
dep = lambda q: (1 + math.cos(q)) / (2 * (PI - q + math.sin(q)))  # 深さ/D（出発点の θ = q）
check("発展1 もう一歩：はじめに速さがあると、深さ/D は 1/π から減る", close(dep(0), 1 / PI) and all(dep(q + 0.1) < dep(q) for q in np.linspace(0, 2.9, 30)))


# 停留する形が、本当に近くの形より早いか（R = g = 1、b = 0.6。形を φ の関数として少しずらす）
def ttime(eps, k, bb=0.6, n=200000):
    al_ = (np.arange(n) + 0.5) / n * PI / 2
    r2 = bb**2 * np.cos(al_) ** 2 + np.sin(al_) ** 2
    r0_ = np.sqrt(r2)
    dphi = bb * (1 - bb**2) * np.cos(al_) ** 2 / r2 * (PI / 2 / n)
    phi = np.cumsum(dphi) - dphi / 2
    pb = PI / 2 * (1 - bb)
    rprime = r0_ * np.sqrt(np.maximum(r2 - bb**2, 0)) / (bb * np.sqrt(1 - r2))
    # 地表で 0 になるずらし方（√ の端の形をこわさないよう (1−r²) をかける）
    et = (1 - r2) * np.cos(k * PI * phi / (2 * pb))
    etp = -2 * r0_ * rprime * np.cos(k * PI * phi / (2 * pb)) - (1 - r2) * k * PI / (2 * pb) * np.sin(k * PI * phi / (2 * pb))
    q, qp = r0_ + eps * et, rprime + eps * etp
    return 2 * (np.sqrt(qp**2 + q**2) / np.sqrt(1 - q**2) * dphi).sum()


T0 = ttime(0, 1)
check("発展1 数値：停留する形の時間 π√(1−b²)、少しずらすとどれも時間が増える", close(T0, PI * 0.8, 1e-6) and all(ttime(e, k) > T0 for e in (-0.03, 0.03) for k in (1, 3, 5)))
slope = (ttime(1e-3, 1) - ttime(-1e-3, 1)) / 2e-3
curv = (ttime(1e-3, 1) + ttime(-1e-3, 1) - 2 * T0) / 1e-6
check(f"発展1 数値：1次の変わり方は0（傾き {slope:.1e}、2次の係数 {curv:.2f}）", abs(slope) < 1e-3 * curv)

# ══ 発展2　輪をどこまで離せるか ═════════════════════════════════
u, x = sp.symbols("u x", positive=True)
Af = 2 * pi * sp.integrate(c * (1 + sp.cosh(2 * x / c)) / 2, (x, -c * u, c * u))
check("発展2 (1) A = 2πc²(u + sinh u cosh u)", sp.simplify((Af - 2 * pi * c**2 * (u + sp.sinh(u) * sp.cosh(u))).rewrite(sp.exp)) == 0)
F = sp.tanh(u) + u / sp.cosh(u) ** 2
check("発展2 (1) A/(2πr₀²) = tanh u + u/cosh²u", sp.simplify(((u + sp.sinh(u) * sp.cosh(u)) / sp.cosh(u) ** 2 - F).rewrite(sp.exp)) == 0)
check("発展2 (1) (u/cosh u)' = (1 − u tanh u)/cosh u", sp.simplify((sp.diff(u / sp.cosh(u), u) - (1 - u * sp.tanh(u)) / sp.cosh(u)).rewrite(sp.exp)) == 0)
rat = lambda q: math.tanh(q) + q / math.cosh(q) ** 2
us = bisect(lambda q: q * math.tanh(q) - 1, 0.5, 3)
check("発展2 (1) u ≈ 1.20、a/r₀ ≈ 0.66、面積の比はちょうど u ≈ 1.20", round(us, 2) == 1.20 and round(us / math.cosh(us), 2) == 0.66 and round(1.20 / 1.81, 2) == 0.66 and close(rat(us), us, 1e-12))
check("発展2 与える値 cosh 0.64 ≈ 1.21, tanh 0.64 ≈ 0.565, cosh 1.20 ≈ 1.81, tanh 1.20 ≈ 0.834、1.20×0.834 ≈ 1.00", is_sig(math.cosh(0.64), 1.21, 3) and is_sig(math.tanh(0.64), 0.565, 3) and is_sig(math.cosh(1.2), 1.81, 3) and is_sig(math.tanh(1.2), 0.834, 3) and round(1.2 * 0.834, 2) == 1.00)
check("発展2 (1) tanh u = 1/u のとき 1/u + u(1 − 1/u²) = u", zero(1 / u + u * (1 - 1 / u**2) - u))
r0 = sp.symbols("r_0", positive=True)
da = sp.diff(r0 * u / sp.cosh(u), u)
dA = sp.diff(2 * pi * r0**2 * F, u)
check("発展2 (2) da/du, dA/du の式と dA/da = 4πr₀/cosh u = 4πc", sp.simplify((dA - 4 * pi * r0**2 * (sp.cosh(u) - u * sp.sinh(u)) / sp.cosh(u) ** 3).rewrite(sp.exp)) == 0 and zero_num(dA / da - 4 * pi * r0 / sp.cosh(u), [{u: 0.4, r0: 1.0}, {u: 2.1, r0: 1.7}], 1e-8))


def roots(ar):
    f_ = lambda q: q / math.cosh(q) - ar
    return bisect(f_, 1e-9, us), bisect(f_, us, 40)


check("発展2 (2) 同じ a では細い膜の面積が大きい（a/r₀ = 0.05〜0.66）", all(rat(roots(q)[1]) > rat(roots(q)[0]) for q in np.linspace(0.05, 0.66, 40)))
check("発展2 (2) グラフ：a → 0 で傾き 2（太い膜）、細い膜は (0, 1) に傾き 0 で近づく", close(rat(1e-6) / (1e-6 / math.cosh(1e-6)), 2, 1e-6) and close(rat(20), 1, 1e-12) and 2 / math.cosh(20) < 1e-7)
ue = bisect(lambda q: rat(q) - 1, 0.3, 1.0)
check("発展2 (3) u = 0.64：a/r₀ ≈ 0.53、0.565 + 0.437 ≈ 1.00（丸める前 1.0007）。図の点 u = 0.6392", round(0.64 / 1.21, 2) == 0.53 and round(0.64 / math.cosh(0.64), 2) == 0.53 and round(0.64 / 1.21**2, 3) == 0.437 and round(0.565 + 0.437, 2) == 1.00 and round(rat(0.64), 2) == 1.00 and abs(ue - 0.63923) < 1e-4 and round(ue / math.cosh(ue), 2) == 0.53)
check("発展2 図1・図2 の u：0.6836 と 1.9247（a/r₀ = 0.55）、1.19968", close(roots(0.55)[0], 0.6836, 1e-4) and close(roots(0.55)[1], 1.9247, 1e-4) and close(us, 1.19968, 1e-5))


def hess_neg(uu, n=240):
    """断面を折れ線にした面積の、2階微分の行列の負の固有値の数（両端は止める）"""
    cc = 1 / math.cosh(uu)
    aa = uu * cc
    xs = np.linspace(-aa, aa, n + 1)
    ys = cc * np.cosh(xs / cc)
    h = xs[1] - xs[0]
    H = np.zeros((n + 1, n + 1))
    for i in range(n):  # 1つの区間の面積 π(y1+y2)√(h²+(y2−y1)²)
        y1, y2 = ys[i], ys[i + 1]
        d, s = y2 - y1, y2 + y1
        q = math.hypot(h, d)
        # s と d での2階微分
        fsd, fdd = d / q, s * h * h / q**3
        for (ia, sa, da_) in ((i, 1, -1), (i + 1, 1, 1)):
            for (ib, sb, db_) in ((i, 1, -1), (i + 1, 1, 1)):
                H[ia, ib] += PI * (fsd * (sa * db_ + sb * da_) + fdd * da_ * db_)
    ev = np.linalg.eigvalsh(H[1:-1, 1:-1])
    return int((ev < 0).sum())


check("発展2 問題文の前提：太い膜は近くのどの形よりも面積が小さく（負の向き0）、細い膜は減る向きが1つある（a/r₀ = 0.3, 0.55, 0.64）", all(hess_neg(roots(q)[0]) == 0 and hess_neg(roots(q)[1]) == 1 for q in (0.3, 0.55, 0.64)))
check("発展2 (3) 切れる直前：c ≈ 2.8 cm、間隔 6.6 cm、F = 2πτc ≈ 8.7×10⁻³ N", round(5.0 / 1.81, 1) == 2.8 and round(5 / math.cosh(us), 1) == 2.8 and round(10 * 1.20 / 1.81, 1) == 6.6 and round(10 * us / math.cosh(us), 1) == 6.6 and is_sig(2 * PI * 0.05 * 0.05 / math.cosh(us), 8.7e-3, 2) and is_sig(2 * 3.14 * 0.05 * 0.05 / 1.81, 8.7e-3, 2))
check("発展2 確かめ a → 0 で A ≈ 4πr₀a（円筒の側面積）", close(2 * PI * rat(1e-4), 4 * PI * 1e-4 / math.cosh(1e-4), 1e-6))
check("発展2 確かめ 1.20/1.81² ≈ 0.366、和 1.20", round(1.2 / 1.81**2, 3) == 0.366 and round(0.834 + 0.366, 2) == 1.20)
a_s = sp.symbols("a_s", positive=True)
wrongA = sp.diff(2 * pi * c * (a_s + c / 2 * sp.sinh(2 * a_s / c)), a_s)
check("発展2 誤り1 c を止めて微分すると 4πc cosh²u、u = 1.20 で約3.3倍", sp.simplify((wrongA.subs(a_s, c * u) - 4 * pi * c * sp.cosh(u) ** 2).rewrite(sp.exp)) == 0 and round(math.cosh(1.2) ** 2, 1) == 3.3)
check("発展2 誤り2 平らな膜2枚と等しいところの間隔 5.3 cm", round(2 * 0.53 * 5, 1) == 5.3 and round(10 * ue / math.cosh(ue), 1) == 5.3)

# ══ 発展3　支点を速く揺らす ═════════════════════════════════════
be, Th = sp.symbols("beta Theta", real=True)
th = sp.Function("theta")(t)
S = A * sp.cos(w * t)
X, Y = S * sp.sin(be) + l * sp.sin(th), S * sp.cos(be) - l * sp.cos(th)
L3 = m / 2 * (sp.diff(X, t) ** 2 + sp.diff(Y, t) ** 2) - m * g * Y
tgt = m * l * (l * sp.diff(th, t, 2) + g * sp.sin(th) - A * w**2 * sp.cos(w * t) * sp.sin(th + be))
check("発展3 (1) ℓθ̈ = −g sinθ + Aω²cosωt sin(θ+β)", sp.simplify(sp.expand(sp.expand_trig(lagrange(sp.expand(L3), th, t) - tgt))) == 0)
check("発展3 (1) 速さの2乗 = ṡ² + ℓ²θ̇² + 2ℓṡθ̇ sin(θ+β)", sp.simplify(sp.expand(sp.expand_trig(sp.diff(X, t) ** 2 + sp.diff(Y, t) ** 2 - (sp.diff(S, t) ** 2 + l**2 * sp.diff(th, t) ** 2 + 2 * l * sp.diff(S, t) * sp.diff(th, t) * sp.sin(th + be))))) == 0)
xi = -A / l * sp.cos(w * t) * sp.sin(Th + be)
check("発展3 (2) ℓξ̈ = Aω²cosωt sin(Θ+β)", zero(l * sp.diff(xi, t, 2) - A * w**2 * sp.cos(w * t) * sp.sin(Th + be)))
per = 2 * pi / w
av = lambda e: sp.integrate(sp.expand(e), (t, 0, per)) / per
Ueff = -m * g * l * sp.cos(Th) + m * A**2 * w**2 / 4 * sp.sin(Th + be) ** 2
check("発展3 (2) 1周期の平均 ⟨cos²ωt⟩ = 1/2 と、U_eff = −mgℓcosΘ + (1/4)mA²ω²sin²(Θ+β)", zero(av(sp.cos(w * t) ** 2) - Rat(1, 2)) and sp.simplify(m * l * (-g * sp.sin(Th) + av(A * w**2 * sp.cos(w * t) * sp.cos(Th + be) * xi)) + sp.diff(Ueff, Th)) == 0)
check("発展3 もう一歩：付け加わった項は (1/2)mℓ²ξ̇² の平均", sp.simplify(av(m * l**2 * sp.diff(xi, t) ** 2 / 2) - m * A**2 * w**2 / 4 * sp.sin(Th + be) ** 2) == 0)
k = sp.symbols("kappa", positive=True)
Uh, Uv = -sp.cos(Th) + k / 2 * sp.cos(Th) ** 2, -sp.cos(Th) + k / 2 * sp.sin(Th) ** 2
check("発展3 (3) κ = A²ω²/(2gℓ) で U_eff/(mgℓ) = −cosΘ + (κ/2)sin²(Θ+β)", zero((Ueff / (m * g * l)).subs(w, sp.sqrt(2 * g * l * k) / A) + sp.cos(Th) - k / 2 * sp.sin(Th + be) ** 2))
check("発展3 (3) 横：傾き sinΘ(1−κcosΘ)、2階微分 cosΘ−κcos2Θ、真下 1−κ、cosΘ₀=1/κ で κ−1/κ",
      zero(sp.diff(Uh, Th) - sp.sin(Th) * (1 - k * sp.cos(Th))) and sp.simplify(sp.diff(Uh, Th, 2) - (sp.cos(Th) - k * sp.cos(2 * Th))) == 0 and zero(1 / k - k * (2 / k**2 - 1) - (k - 1 / k)))
check("発展3 (3) 縦：傾き sinΘ(1+κcosΘ)、2階微分 cosΘ+κcos2Θ、逆さで κ−1、真下で 1+κ",
      zero(sp.diff(Uv, Th) - sp.sin(Th) * (1 + k * sp.cos(Th))) and sp.simplify(sp.diff(Uv, Th, 2) - (sp.cos(Th) + k * sp.cos(2 * Th))) == 0 and zero(sp.diff(Uv, Th, 2).subs(Th, pi) - (k - 1)) and zero(sp.diff(Uv, Th, 2).subs(Th, 0) - (1 + k)))
check("発展3 (3) sin²(Θ+β) = 0 の2つの向きは、棒の向き (sinΘ, −cosΘ) が揺らす向き ±(sinβ, cosβ)", zero(sp.sin(pi - be) - sp.sin(be)) and zero(-sp.cos(pi - be) - sp.cos(be)) and zero(sp.sin(-be) + sp.sin(be)) and zero(-sp.cos(-be) + sp.cos(be)))
wc = math.sqrt(2 * G * 0.20) / 0.010
check("発展3 (3) √3.92 ≈ 1.98、ω = 198 ≈ 2.0×10² rad/s、約 32 Hz、√(g/ℓ) = 7.0 の約28倍、A/ℓ = 0.05", is_sig(math.sqrt(3.92), 1.98, 3) and round(wc) == 198 and is_sig(wc, 2.0e2, 2) and round(wc / (2 * PI)) == 32 and close(math.sqrt(G / 0.2), 7.0) and round(wc / 7) == 28 and close(0.01 / 0.2, 0.05))
check("発展3 確かめ：横は、輪のビーズの Ω² = A²ω²/(2ℓ²) と定数を除いて同じ、Ω² = g/ℓ が境", sp.simplify(sp.diff((Ueff.subs(be, pi / 2)) - (-m * g * l * sp.cos(Th) - m * l**2 / 2 * (A**2 * w**2 / (2 * l**2)) * sp.sin(Th) ** 2), Th)) == 0)


def shake(beta, mult, th0, T_):
    W_ = wc * mult
    f_ = lambda tt, yy: np.array([yy[1], (-G * math.sin(yy[0]) + 0.010 * W_**2 * math.cos(W_ * tt) * math.sin(yy[0] + beta)) / 0.20])
    n = int(T_ * W_ / (2 * PI) * 40)
    return rk4(f_, [th0, 0.0], T_, n)[:, 0]


up15, up08 = shake(0, 1.5, PI - 0.1, 3), shake(0, 0.8, PI - 0.1, 3)
check("発展3 確かめ 縦：境の1.5倍なら真上の近くにとどまり、0.8倍なら倒れる（もとの方程式を数値で）", np.abs(up15 - PI).max() < 0.25 and np.abs(up08 - PI).max() > 1)
hz = shake(PI / 2, math.sqrt(2), math.radians(62), 4)
check("発展3 確かめ 横：境の√2倍（約 280 rad/s）で 60° のまわりにとどまる", round(wc * math.sqrt(2)) == 280 and close(math.degrees(math.acos(1 / 2)), 60) and 57 < math.degrees(hz.mean()) < 63 and np.abs(hz - PI / 3).max() < 0.25)
low = shake(PI / 2, 0.8, 0.05, 4)
check("発展3 確かめ 横：境の0.8倍なら真下の近くにとどまる", np.abs(low).max() < 0.15)
check("発展3 誤り1 ⟨ξcosωt⟩ = −(A/2ℓ) sin(Θ+β) は0でない", sp.simplify(av(xi * sp.cos(w * t)) + A / (2 * l) * sp.sin(Th + be)) == 0)
check("発展3 誤り2 ⟨cos²⟩ = 1 とすると境は Aω = √(gℓ)、140 rad/s", close(math.sqrt(G * 0.2) / 0.01, 140, 1e-9))
dl = sp.symbols("delta", real=True)
check("発展3 誤り3 Θ = π + δ で −g sinΘ ≈ +gδ", zero(sp.series(-g * sp.sin(pi + dl), dl, 0, 2).removeO() - g * dl))

# ══ 発展4　回し続ける輪、放した輪 ═══════════════════════════════
ph = sp.Function("phi")(t)
L4 = I_ * sp.diff(ph, t) ** 2 / 2 + m * R**2 / 2 * (sp.diff(th, t) ** 2 + sp.diff(ph, t) ** 2 * sp.sin(th) ** 2) + m * g * R * sp.cos(th)
J = I_ + m * R**2 * sp.sin(Th) ** 2
check("発展4 (1) p = (I + mR²sin²θ)φ̇ が一定", zero(lagrange(L4, ph, t) - sp.diff((I_ + m * R**2 * sp.sin(th) ** 2) * sp.diff(ph, t), t)))
U4 = p**2 / (2 * J) - m * g * R * sp.cos(Th)
rhs = m * R**2 * (p / J) ** 2 * sp.sin(Th) * sp.cos(Th) - m * g * R * sp.sin(Th)
check("発展4 (1) θ の方程式の右辺（φ̇ = p/J）= −dU_eff/dθ", sp.simplify(rhs + sp.diff(U4, Th)) == 0)
wrong = sp.diff(p**2 / (2 * J) + m * g * R * sp.cos(Th), Th)
check("発展4 (1)・誤り1 先に L に入れると、回転の項の符号が逆になる", sp.simplify(wrong - (-m * R**2 * (p / J) ** 2 * sp.sin(Th) * sp.cos(Th) - m * g * R * sp.sin(Th))) == 0)
O0 = sp.symbols("Omega_0", positive=True)
J0 = J
check("発展4 (2) つり合い：sinθ(g − RΩ₀²cosθ) = 0", sp.simplify(sp.diff(U4, Th).subs(p, O0 * J0) - m * R * sp.sin(Th) * (g - R * O0**2 * sp.cos(Th))) == 0)
check("発展4 (2) 最下点：d²U/dθ² = mR²(g/R − (p/I)²) で、境は √(g/R)。回し続ける輪も同じ", sp.simplify(sp.diff(U4, Th, 2).subs(Th, 0) - m * R**2 * (g / R - (p / I_) ** 2)) == 0 and sp.simplify(sp.diff(-m * g * R * sp.cos(Th) - m * R**2 * Om**2 * sp.sin(Th) ** 2 / 2, Th, 2).subs(Th, 0) - m * R**2 * (g / R - Om**2)) == 0)
w2f = sp.diff(U4, Th, 2).subs(p, O0 * J0).subs(g, R * O0**2 * sp.cos(Th)) / (m * R**2)
form = O0**2 * sp.sin(Th) ** 2 * (1 + 4 * m * R**2 * sp.cos(Th) ** 2 / J)
check("発展4 (3) 放した輪：ω² = Ω₀²sin²θ₀(1 + 4mR²cos²θ₀/(I + mR²sin²θ₀))", sp.simplify(w2f - form) == 0)
w2d = sp.diff(-m * g * R * sp.cos(Th) - m * R**2 * O0**2 * sp.sin(Th) ** 2 / 2, Th, 2).subs(g, R * O0**2 * sp.cos(Th)) / (m * R**2)
check("発展4 (3) 回し続ける輪：ω² = Ω₀²sin²θ₀", sp.simplify(w2d - O0**2 * sp.sin(Th) ** 2) == 0)
wth = p / J
check("発展4 (3) dw/dθ = −w·2mR²sinθcosθ/J", sp.simplify(sp.diff(wth, Th) + wth * 2 * m * R**2 * sp.sin(Th) * sp.cos(Th) / J) == 0)
v60 = {Th: pi / 3, I_: m * R**2 / 4}
check("発展4 (3) θ₀ = 60°, I = mR²/4：ω² は (3/2)Ω₀² と (3/4)Ω₀²、角振動数は √2 ≈ 1.4 倍", sp.simplify(form.subs(v60) - Rat(3, 2) * O0**2) == 0 and sp.simplify((O0**2 * sp.sin(Th) ** 2).subs(v60) - Rat(3, 4) * O0**2) == 0 and round(math.sqrt(2), 1) == 1.4)
check("発展4 (3) グラフの式：1/(1/4 + sin²θ) − cosθ と −cosθ − sin²θ、60° で 1/2 と −5/4",
      sp.simplify((U4 / (m * g * R)).subs({p: m * R**2 * O0, I_: m * R**2 / 4}).subs(O0, sp.sqrt(2 * g / R)) - (1 / (Rat(1, 4) + sp.sin(Th) ** 2) - sp.cos(Th))) == 0 and close(1 / (0.25 + 0.75) - 0.5, 0.5) and close(-0.5 - 0.75, -1.25))
check("発展4 図2：2つの曲線は 60° で 0、どちらもそこが谷", all(f_(60) < 1e-12 and f_(55) > 0 and f_(65) > 0 for f_ in (lambda d: 1 / (0.25 + math.sin(math.radians(d)) ** 2) - math.cos(math.radians(d)) - 0.5, lambda d: -math.cos(math.radians(d)) - math.sin(math.radians(d)) ** 2 + 1.25)))
check("発展4 確かめ I → ∞ で Ω₀²sin²θ₀、I → 0 で Ω₀²(1 + 3cos²θ₀)、さらに θ₀ → 0 で (2Ω₀)²", sp.simplify(sp.limit(form, I_, sp.oo) - O0**2 * sp.sin(Th) ** 2) == 0 and sp.simplify(form.subs(I_, 0) - O0**2 * (1 + 3 * sp.cos(Th) ** 2)) == 0 and zero((O0**2 * (1 + 3 * sp.cos(Th) ** 2)).subs(Th, 0) - 4 * O0**2))
wr = (0.25 + 0.75) / (0.25 + math.sin(PI / 3 + 0.10) ** 2)
check(f"発展4 確かめ 外へ 0.10 rad：輪の角速度 {wr:.4f} 倍（約0.93）、2乗 {wr**2:.4f} 倍（約0.86）", round(wr, 2) == 0.93 and round(wr**2, 2) == 0.86)


def period(tr, T_):
    q = tr[:, 0] - PI / 3
    cr = [i + q[i] / (q[i] - q[i + 1]) for i in range(len(q) - 1) if q[i] > 0 >= q[i + 1]]
    return (cr[-1] - cr[0]) / (len(cr) - 1) * T_ / (len(q) - 1)


pn = math.sqrt(2)
free = rk4(lambda tt, y: np.array([y[1], pn**2 * math.sin(y[0]) * math.cos(y[0]) / (0.25 + math.sin(y[0]) ** 2) ** 2 - math.sin(y[0])]), [PI / 3 + 0.005, 0], 30, 12000)
driv = rk4(lambda tt, y: np.array([y[1], 2 * math.sin(y[0]) * math.cos(y[0]) - math.sin(y[0])]), [PI / 3 + 0.005, 0], 30, 12000)
wf, wd = (2 * PI / period(free, 30)) ** 2 / 2, (2 * PI / period(driv, 30)) ** 2 / 2
check(f"発展4 数値：運動を追って測った ω²/Ω₀² は 放した輪 {wf:.3f}（1.5）、回し続ける輪 {wd:.3f}（0.75）", close(wf, 1.5, 2e-3) and close(wd, 0.75, 2e-3))
check("発展4 誤り1 cosθ₀ = −g/(RΩ₀²) では 60° のかわりに 120°。90°〜180° では重力も遠心力も θ を小さくする向き", close(math.degrees(math.acos(-0.5)), 120) and all(-math.sin(q) < 0 and math.sin(q) * math.cos(q) < 0 for q in np.linspace(1.6, 3.1, 20)))

# ══ 発展5　軽いおもりに、動きが乗り移る ═════════════════════════
q1, q2 = sp.Function("theta1")(t), sp.Function("theta2")(t)
m1, m2 = sp.symbols("m_1 m_2", positive=True)
Tfull = m1 / 2 * l**2 * sp.diff(q1, t) ** 2 + m2 / 2 * l**2 * (sp.diff(q1, t) ** 2 + sp.diff(q2, t) ** 2 + 2 * sp.diff(q1, t) * sp.diff(q2, t) * sp.cos(q1 - q2))
Ls = m1 / 2 * l**2 * sp.diff(q1, t) ** 2 + m2 / 2 * l**2 * (sp.diff(q1, t) + sp.diff(q2, t)) ** 2 - (m1 + m2) * g * l * q1**2 / 2 - m2 * g * l * q2**2 / 2
E1 = lagrange(Ls, q1, t) / ((m1 + m2) * l**2)
E2 = lagrange(Ls, q2, t) / (m2 * l**2)
muv = m2 / (m1 + m2)
check("発展5 (1) θ̈₁ + μθ̈₂ + ω₀²θ₁ = 0 と θ̈₁ + θ̈₂ + ω₀²θ₂ = 0", zero(E1 - (sp.diff(q1, t, 2) + muv * sp.diff(q2, t, 2) + g / l * q1)) and zero(E2 - (sp.diff(q1, t, 2) + sp.diff(q2, t, 2) + g / l * q2)))
for sg in (1, -1):
    o = w0**2 / (1 + sg * sp.sqrt(mu))
    check(f"発展5 (1) ω² = ω₀²/(1{'+' if sg > 0 else '−'}√μ)、形 {'+' if sg > 0 else '−'}1/√μ が2本とも満たす", zero((w0**2 - o) - mu * o * sg / sp.sqrt(mu)) and zero(-o + (w0**2 - o) * sg / sp.sqrt(mu)))
o1, o2 = w0 / sp.sqrt(1 + sp.sqrt(mu)), w0 / sp.sqrt(1 - sp.sqrt(mu))
ts = sp.symbols("theta_s", positive=True)
Q1 = ts / 2 * (sp.cos(o1 * t) + sp.cos(o2 * t))
Q2 = ts / (2 * sp.sqrt(mu)) * (sp.cos(o1 * t) - sp.cos(o2 * t))
smp = [{t: 0.7, w0: 1.3, mu: 0.2, ts: 0.1}, {t: 3.1, w0: 0.6, mu: 0.05, ts: 0.02}]
check("発展5 (2) θ₁, θ₂ が方程式と、はじめの条件を満たす", zero_num(sp.diff(Q1, t, 2) + mu * sp.diff(Q2, t, 2) + w0**2 * Q1, smp) and zero_num(sp.diff(Q1, t, 2) + sp.diff(Q2, t, 2) + w0**2 * Q2, smp) and zero(Q1.subs(t, 0) - ts) and zero(Q2.subs(t, 0)) and zero(sp.diff(Q1, t).subs(t, 0)) and zero(sp.diff(Q2, t).subs(t, 0)))
wb, de = (o1 + o2) / 2, (o2 - o1) / 2
check("発展5 (2) 積の形 θ₁ = θs cosδt cosω̄t、θ₂ = (θs/√μ) sinδt sinω̄t", zero_num(Q1 - ts * sp.cos(de * t) * sp.cos(wb * t), smp) and zero_num(Q2 - ts / sp.sqrt(mu) * sp.sin(de * t) * sp.sin(wb * t), smp))
sq = sp.symbols("q", positive=True)
check("発展5 (2) (1±√μ)^(−1/2) ≈ 1 ∓ √μ/2、δ ≈ √μω₀/2", all(zero(sp.series((1 + sg * sq) ** Rat(-1, 2), sq, 0, 2).removeO() - (1 - sg * sq / 2)) for sg in (1, -1)))
wn = math.sqrt(G)
tst = PI / (0.1 * wn)
check("発展5 (3) √9.8 ≈ 3.13、t* ≈ 10 s、周期 2.0 s の約5往復、10倍", is_sig(wn, 3.13, 3) and is_sig(tst, 10, 2) and is_sig(3.14 / (0.10 * 3.13), 10, 2) and round(2 * PI / wn, 1) == 2.0 and close(tst / (2 * PI / wn), 5) and close(1 / math.sqrt(0.010 / 1.00), 10))
check("発展5 (3) エネルギー：(1/2)(m₁+m₂)gℓθs² = (1/2)m₂gℓB² から B = θs/√μ", zero(sp.sqrt((m1 + m2) / m2) - 1 / sp.sqrt(muv)))
check("発展5 (3) 0.020 rad ≈ 1.1°、0.20 rad ≈ 11°", round(math.degrees(0.020), 1) == 1.1 and round(math.degrees(0.20)) == 11)
ex = PI / (wn / math.sqrt(0.9) - wn / math.sqrt(1.1))
check("発展5 確かめ 近似しない時間 π/(ω₂−ω₁) ≈ 9.97 s", round(ex, 2) == 9.97)
check("発展5 確かめ μ = 1/2 で (2∓√2)ω₀²、形 ±√2。μ → 1 で ω₀/√2、形 1", zero(sp.radsimp(1 / (1 + 1 / sp.sqrt(2))) - (2 - sp.sqrt(2))) and zero(sp.radsimp(1 / (1 - 1 / sp.sqrt(2))) - (2 + sp.sqrt(2))) and zero(o1.subs(mu, 1) - w0 / sp.sqrt(2)) and zero(1 / sp.sqrt(mu).subs(mu, 1) - 1))


def dbl(tt, y):
    a_, b_, va, vb = y
    cd, sd = math.cos(a_ - b_), math.sin(a_ - b_)
    M_ = np.array([[1.0, 0.01 * cd], [cd, 1.0]])
    f_ = np.array([-0.01 * vb**2 * sd - G * math.sin(a_), va**2 * sd - G * math.sin(b_)])
    return np.array([va, vb, *np.linalg.solve(M_, f_)])


tr = rk4(dbl, [0.02, 0, 0, 0], 21, 10500)
tt5 = np.linspace(0, 21, 10501)
near = (tt5 > 9.5) & (tt5 < 10.5)
check("発展5 確かめ 近似しない方程式：10 s のころ、下 0.20 rad、上 0.001 rad 以下", round(np.abs(tr[(tt5 > 8.8) & (tt5 < 11.2), 1]).max(), 2) == 0.20 and np.abs(tr[near, 0]).max() <= 0.001)
check("発展5 (3) 図2・誤り2：約 20 s で動きが上に戻る（上の振れ幅が 0.020 rad にほぼ戻り、下は 0.02 rad 以下）", np.abs(tr[(tt5 > 19) & (tt5 < 21), 0]).max() > 0.0195 and np.abs(tr[(tt5 > 19.6) & (tt5 < 20.3), 1]).max() < 0.02 and round(2 * ex) == 20)
y_ = ts * w0 * t / 2 * sp.sin(w0 * t)
check("発展5 誤り1 μθ̈₂ を落とすと θ₂ = (θsω₀t/2) sinω₀t、t* で約16倍、エネルギー約2.5倍", zero(sp.diff(y_, t, 2) + w0**2 * y_ + sp.diff(ts * sp.cos(w0 * t), t, 2) - 0 * t) and round(PI / (2 * 0.1)) == 16 and round((PI / 0.2) ** 2 * 0.01, 1) == 2.5)
check("発展5 誤り3 はなした直後の θ̈₂ = −θ̈₁ > 0", tr[5, 1] > 0 and zero((sp.diff(Q1, t, 2) + sp.diff(Q2, t, 2)).subs(t, 0)) and float(sp.diff(Q1, t, 2).subs(t, 0).subs({w0: 1, mu: 0.01, ts: 1})) < 0)

# ══ 総合1　回る軸につるした2重振り子 ═════════════════════════════
s1, s2 = sp.sin(q1), sp.sin(q2)
x1, x2 = l * s1, l * (s1 + s2)
y1, y2 = -l * sp.cos(q1), -l * (sp.cos(q1) + sp.cos(q2))
P1 = sp.Matrix([x1 * sp.cos(Om * t), x1 * sp.sin(Om * t), y1])
P2 = sp.Matrix([x2 * sp.cos(Om * t), x2 * sp.sin(Om * t), y2])
T_ = m / 2 * (sp.diff(P1, t).dot(sp.diff(P1, t)) + sp.diff(P2, t).dot(sp.diff(P2, t)))
d1, d2 = sp.diff(q1, t), sp.diff(q2, t)
Lf = m * l**2 * (d1**2 + d2**2 / 2 + d1 * d2 * sp.cos(q1 - q2)) + m * l**2 * Om**2 / 2 * (s1**2 + (s1 + s2) ** 2) + m * g * l * (2 * sp.cos(q1) + sp.cos(q2))
check("総合1 (1) 止まった座標系の位置から作った T − U が、問題の L と一致", sp.simplify(sp.expand(sp.expand_trig(T_ - m * g * (y1 + y2) - Lf))) == 0)
e_, A1, A2 = sp.symbols("e A1 A2", real=True)
cen = (sp.sin(e_ * A1) ** 2 + (sp.sin(e_ * A1) + sp.sin(e_ * A2)) ** 2) / 2
check("総合1 (2) 遠心力の項の2次の部分 = θ₁² + θ₂²/2 + θ₁θ₂", zero(sp.series(cen, e_, 0, 3).removeO() - e_**2 * (A1**2 + A2**2 / 2 + A1 * A2)))
L2 = m * l**2 * ((d1**2 + d2**2 / 2 + d1 * d2) + Om**2 * (q1**2 + q2**2 / 2 + q1 * q2) - w0**2 * (q1**2 + q2**2 / 2))
check("総合1 (3) 2本の方程式", zero(lagrange(L2, q1, t) / (m * l**2) - (2 * sp.diff(q1, t, 2) + sp.diff(q2, t, 2) - Om**2 * (2 * q1 + q2) + 2 * w0**2 * q1)) and zero(lagrange(L2, q2, t) / (m * l**2) - (sp.diff(q1, t, 2) + sp.diff(q2, t, 2) - Om**2 * (q1 + q2) + w0**2 * q2)))
for sg in (1, -1):
    lam = (2 - sg * sp.sqrt(2)) * w0**2
    sh = sg * sp.sqrt(2)
    check(f"総合1 (3) Λ = (2{'−' if sg > 0 else '+'}√2)ω₀²、形 {'+' if sg > 0 else '−'}√2 が2本とも満たす", zero(2 * (w0**2 - lam) - lam * sh) and zero(-lam + (w0**2 - lam) * sh))
wc1 = math.sqrt((2 - math.sqrt(2)) * G / 0.5)
check("総合1 (4) √19.6 ≈ 4.43、√(2−√2) ≈ 0.765、Ω_c ≈ 3.39（3.4）rad/s、1分に約32回転", is_sig(math.sqrt(19.6), 4.43, 3) and is_sig(math.sqrt(2 - math.sqrt(2)), 0.765, 3) and round(wc1, 2) == 3.39 and round(0.765 * 4.43, 2) == 3.39 and round(wc1 * 60 / (2 * PI)) == 32 and round(3.39 * 60 / 6.28) == 32)


def rotdbl(kap):
    """ω₀ = 1。もとの L（近似なし）の運動方程式"""

    def f_(tt, y):
        a_, b_, va, vb = y
        cd, sd = math.cos(a_ - b_), math.sin(a_ - b_)
        M_ = np.array([[2, cd], [cd, 1]])
        g1 = -vb**2 * sd + kap * math.cos(a_) * (2 * math.sin(a_) + math.sin(b_)) - 2 * math.sin(a_)
        g2 = va**2 * sd + kap * math.cos(b_) * (math.sin(a_) + math.sin(b_)) - math.sin(b_)
        return np.array([va, vb, *np.linalg.solve(M_, np.array([g1, g2]))])

    return f_


kc = 2 - math.sqrt(2)
lo_ = rk4(rotdbl(kc * 0.95), [0.001, 0.0005, 0, 0], 60, 12000)
hi_ = rk4(rotdbl(kc * 1.05), [1e-5, 0.5e-5, 0, 0], 60, 12000)
i_ = int(np.argmax(np.abs(hi_[:, 0]) > 0.03))
check(f"総合1 (4) 数値：Ω² が境の0.95倍なら小さいまま、1.05倍なら開き、θ₂/θ₁ = {hi_[i_, 1] / hi_[i_, 0]:.3f}（√2）", np.abs(lo_[:, :2]).max() < 0.01 and i_ > 0 and close(hi_[i_, 1] / hi_[i_, 0], math.sqrt(2), 1e-2))
B1, B2 = sp.symbols("B1 B2", real=True)
Lst = m * l**2 * Om**2 / 2 * (sp.sin(B1) ** 2 + (sp.sin(B1) + sp.sin(B2)) ** 2) + m * g * l * (2 * sp.cos(B1) + sp.cos(B2))
kk = l * Om**2 / g
check("総合1 (5) ∂L/∂θ₁ = ∂L/∂θ₂ = 0 が、2tanθ₁ = κ(2s₁+s₂)、tanθ₂ = κ(s₁+s₂)", sp.simplify(sp.diff(Lst, B1) / (m * g * l * sp.cos(B1)) - (kk * (2 * sp.sin(B1) + sp.sin(B2)) - 2 * sp.tan(B1))) == 0 and sp.simplify(sp.diff(Lst, B2) / (m * g * l * sp.cos(B2)) - (kk * (sp.sin(B1) + sp.sin(B2)) - sp.tan(B2))) == 0)
check("総合1 (5) 境のすぐ上：2(1−κ)/κ = √2（κ = 2−√2）", zero(sp.radsimp(2 * (sp.sqrt(2) - 1) / (2 - sp.sqrt(2))) - sp.sqrt(2)))


def equil(kap):
    z1, z2 = 0.6, 0.9
    for _ in range(20000):
        z1, z2 = math.atan(kap * (2 * math.sin(z1) + math.sin(z2)) / 2), math.atan(kap * (math.sin(z1) + math.sin(z2)))
    return z1, z2


check("総合1 (5) 数値：κ = 0.59〜50 で θ₂ > θ₁ > 0、境の近くで比 √2、κ が大きいと 90° に近づく", all(0 < equil(q)[0] < equil(q)[1] for q in (0.59, 0.7, 1, 3, 50)) and close(equil(0.587)[1] / equil(0.587)[0], math.sqrt(2), 5e-3) and math.degrees(equil(500)[0]) > 89)
r1, r2 = sp.symbols("r_1 r_2", positive=True)
Lr = m * Om**2 / 2 * ((r1 * sp.sin(B1)) ** 2 + (r1 * sp.sin(B1) + r2 * sp.sin(B2)) ** 2) + m * g * (2 * r1 * sp.cos(B1) + r2 * sp.cos(B2))
z1, z2 = equil(1.0)
num = {B1: z1, B2: z2, r1: 1, r2: 1, l: 1, m: 1, g: 1, Om: 1}
check("総合1 (6) −λ₁ = ∂L/∂r₁ = 2mg/cosθ₁、−λ₂ = ∂L/∂r₂ = mg/cosθ₂（κ = 1 で数値）", close(float(sp.diff(Lr, r1).subs(num)), 2 / math.cos(z1), 1e-9) and close(float(sp.diff(Lr, r2).subs(num)), 1 / math.cos(z2), 1e-9))
xx1, xx2 = sp.symbols("x_1 x_2", positive=True)
check("総合1 (6) mΩ²(x₁+x₂) = 2mg tanθ₁, mΩ²x₂ = mg tanθ₂ を入れると 2mg/cosθ₁, mg/cosθ₂", sp.simplify(2 * sp.tan(B1) * sp.sin(B1) + 2 * sp.cos(B1) - 2 / sp.cos(B1)) == 0 and sp.simplify(sp.tan(B2) * sp.sin(B2) + sp.cos(B2) - 1 / sp.cos(B2)) == 0)
check("総合1 確かめ・図2 κ = 1：50.0°、58.3°（図は 49.983°, 58.254°）、張力 3.1mg と 1.9mg、水平成分 1.6mg", round(math.degrees(z1), 1) == 50.0 and round(math.degrees(z2), 1) == 58.3 and close(math.degrees(z1), 49.983, 1e-4) and close(math.degrees(z2), 58.254, 1e-4) and round(2 / math.cos(z1), 1) == 3.1 and round(1 / math.cos(z2), 1) == 1.9 and round(math.tan(z2), 1) == 1.6)
N1, N2 = 2 / math.cos(z1), 1 / math.cos(z2)
check("総合1 (6) 力のつり合い：上のおもりも下のおもりも、縦と横の合力が0", abs(N2 * math.cos(z2) - 1) < 1e-9 and abs(N2 * math.sin(z2) - (math.sin(z1) + math.sin(z2))) < 1e-9 and abs(N1 * math.cos(z1) - N2 * math.cos(z2) - 1) < 1e-9 and abs(-N1 * math.sin(z1) + N2 * math.sin(z2) + math.sin(z1)) < 1e-9)
X1, X2 = sp.Function("x1")(t), sp.Function("x2")(t)
check("総合1 (7) dp_φ/dt = 2mΩ(x₁ẋ₁ + x₂ẋ₂)", zero(sp.diff((I_ + m * X1**2 + m * X2**2) * Om, t) - 2 * m * Om * (X1 * sp.diff(X1, t) + X2 * sp.diff(X2, t))))
# コリオリ力：回る系で、平面（X-z 面）の中を速さ ẋ で外へ動く物体の −2mΩ×v'
cor = -2 * sp.Matrix([0, 0, Om]).cross(sp.Matrix([sp.Symbol("vx", positive=True), 0, sp.Symbol("vz")]))
check("総合1 (7) コリオリ力は、回る向き（+Y）と逆に 2mΩẋ。鉛直の速度の分は0", cor[1] == -2 * Om * sp.Symbol("vx", positive=True) and cor[0] == 0 and cor[2] == 0)
M9 = np.array([[2, 1], [1, 1]])
K9 = np.array([[2, 0], [0, 1]])
bad = min(np.linalg.eigvals(np.linalg.solve(np.eye(2), K9)).real)
check("総合1 誤り1 距離を ℓsinθ₂ とすると境は ω₀、ℓ = 0.50 m で1分に約42回転", close(bad, 1.0) and round(math.sqrt(19.6) * 60 / (2 * PI)) == 42)
check("総合1 誤り3 mg cosθ₂ ≈ 0.53mg、その鉛直成分 ≈ 0.28mg", round(math.cos(z2), 2) == 0.53 and round(math.cos(z2) ** 2, 2) == 0.28)
check("総合1 もう一歩 √(2+√2) ≈ 1.85", round(math.sqrt(2 + math.sqrt(2)), 2) == 1.85)

# ══ 総合2　回る縄の形 ═══════════════════════════════════════════
N0, yy, yp, h, ee, ep = sp.symbols("N_0 y y_p h e epsilon", positive=True)
W = N0 - rho * Om**2 * yy**2 / 2
ff = W * sp.sqrt(1 + yp**2)
check("総合2 (1) V + N₀ℓ の中身が f", zero(-rho * Om**2 * yy**2 / 2 * sp.sqrt(1 + yp**2) + N0 * sp.sqrt(1 + yp**2) - ff))
check("総合2 (2) y'∂f/∂y' − f = −W/√(1+y'²)", zero(yp * sp.diff(ff, yp) - ff + W / sp.sqrt(1 + yp**2)))
# (3) 近似しない縄の形を、力のつり合いだけから数値で追う（長さ s を刻む：dN = −ρΩ² y dy, d(N cosψ) = 0, d(N sinψ) = −ρΩ² y ds）
kk_ = 0.10 * (8 * PI) ** 2


def rope_force(N_end, psi0, n=20000):
    """左端から、水平・垂直の力の成分 (Px, Py) を追う。戻り値：(全長, 幅, 最高点 y, 途中の点の表)"""
    Px, Py = N_end * math.cos(psi0), N_end * math.sin(psi0)
    f_ = lambda s, z: np.array([Px / math.hypot(Px, z[2]), z[2] / math.hypot(Px, z[2]), -kk_ * z[1]])
    z, s, ds, tab = np.array([0.0, 0.0, Py]), 0.0, 4.0 / n, []
    while True:
        k1 = f_(s, z)
        k2 = f_(s, z + ds / 2 * k1)
        k3 = f_(s, z + ds / 2 * k2)
        k4 = f_(s, z + ds * k3)
        z2_ = z + ds / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        if z2_[1] < 0 and s > 0.1:
            fr_ = z[1] / (z[1] - z2_[1])
            return s + fr_ * ds, z[0] + fr_ * (z2_[0] - z[0]), max(q[1] for q in tab), tab, Px
        z, s = z2_, s + ds
        tab.append((z[0], z[1], math.hypot(Px, z[2])))


# 幅 2.0 m・長さ 2.05 m になる端の張力と角を求める


def for_N(Nn):
    psi = bisect(lambda q: rope_force(Nn, q, 800)[1] - 2.0, 0.02, 0.9, 26)
    return psi, rope_force(Nn, psi, 800)


gN = lambda Nn: for_N(Nn)[1][0] - 2.05
Nx = bisect(gN, 25.8, 33.0, 18)
psi_, (Ls_, W_, hmax, tab, Px) = for_N(Nx)
check(f"総合2 確かめ 近似しない縄（幅 2.0 m、長さ 2.05 m）：端の張力 {Nx:.2f} N（約27 N、近似の約6%増）、高さ {hmax:.3f} m", round(Nx) == 27 and round((Nx / 25.6 - 1) * 100) == 6 and close(Ls_, 2.05, 1e-4) and round(hmax, 2) == 0.20)
check("総合2 (3) 力のつり合いだけで追った縄でも、張力は N₀ − ρΩ²y²/2、最大は両端", max(abs(q[2] - (Nx - kk_ * q[1] ** 2 / 2)) for q in tab) < 1e-6 * Nx and max(q[2] for q in tab) <= Nx)
check("総合2 (3) 端の張力の、軸に垂直な成分は、端からまん中までの縄（全体の半分）が受ける遠心力に等しい", abs(math.sqrt(Nx**2 - Px**2) / (kk_ * sum(q[1] for q in tab) * (4.0 / 800) / 2) - 1) < 1e-3)
sr = sp.series(ff.subs({yy: ee * yy, yp: ee * yp}), ee, 0, 3).removeO()
check("総合2 (4) 2次まで：f ≈ N₀ + N₀y'²/2 − ρΩ²y²/2", zero(sr - N0 - ee**2 * (N0 * yp**2 / 2 - rho * Om**2 * yy**2 / 2)))
Yr = h * sp.cos(pi * x / (2 * a))
N0v = rho * Om**2 * (2 * a / pi) ** 2
check("総合2 (4) y = h cos(πx/2a) が N₀y'' + ρΩ²y = 0 と両端の条件を満たす", zero(N0v * sp.diff(Yr, x, 2) + rho * Om**2 * Yr) and Yr.subs(x, a) == 0 and Yr.subs(x, -a) == 0)
check("総合2 (5) (4) の N₀ を入れると ΔE = 0（境でだけ (4) の式が成り立つ）", zero(a * ep**2 / 2 * (N0v * (pi / (2 * a)) ** 2 - rho * Om**2)))
Yn = lambda n: ep * sp.sin(n * pi * (x + a) / (2 * a))
Yc = ep * sp.cos(pi * x / (2 * a))
dE = lambda q: sp.integrate(N0 * sp.diff(q, x) ** 2 / 2 - rho * Om**2 * q**2 / 2, (x, -a, a))
check("総合2 (5) ΔE = (aε²/2)(N₀(π/2a)² − ρΩ²)", zero(dE(Yc) - a * ep**2 / 2 * (N0 * (pi / (2 * a)) ** 2 - rho * Om**2)))
check("総合2 (5) 山が n 個の形では N₀ の項が n² 倍（n = 2, 3）", all(zero(dE(Yn(n)) - a * ep**2 / 2 * (n**2 * N0 * (pi / (2 * a)) ** 2 - rho * Om**2)) for n in (2, 3)))
t2 = sp.symbols("t_2", positive=True)
eta = ep * sp.sin(pi * t / t2)
act = sp.integrate(m * sp.diff(eta, t) ** 2 / 2 - m * w**2 * eta**2 / 2, (t, 0, t2))
check("総合2 (5) 対応 N₀→m, ρΩ²→mω², 2a→t₂ で、ΔE が作用の増えになる", zero(dE(Yc).subs(rho, m * w**2 / Om**2).subs(N0, m).subs(a, t2 / 2) - act))
check("総合2 (5) 2a > π/(Ω√(ρ/N₀)) は Ω > (π/2a)√(N₀/ρ)", zero(pi / ((pi / (2 * a) * sp.sqrt(N0 / rho)) * sp.sqrt(rho / N0)) - 2 * a))
check("総合2 (6) e = π²h²/(8a)", zero(sp.integrate(sp.diff(Yr, x) ** 2 / 2, (x, -a, a)) - pi**2 * h**2 / (8 * a)))
hn = math.sqrt(8 * 0.050) / PI
check("総合2 (6) √0.40 ≈ 0.632、h ≈ 0.20 m、Ω = 8π ≈ 25 rad/s、N₀ = 25.6 ≈ 26 N", is_sig(math.sqrt(0.4), 0.632, 3) and round(hn, 2) == 0.20 and round(8 * PI) == 25 and close(0.10 * (8 * PI) ** 2 * (2 / PI) ** 2, 25.6) and round(25.6) == 26)
check("総合2 (6) Ω²h ≈ 1.3×10² N（1 kg あたり）、重力の約13倍", is_sig((8 * PI) ** 2 * hn, 1.3e2, 2) and is_sig((8 * 3.14) ** 2 * 0.20, 1.3e2, 2) and round((8 * PI) ** 2 * hn / G) == 13)
check("総合2 (6) 縄全体の遠心力 4ρΩ²ah/π ≈ 16 N、重さ ≈ 2.0 N、約8倍", zero(rho * Om**2 * sp.integrate(Yr, (x, -a, a)) - 4 * rho * Om**2 * a * h / pi) and round(4 * kk_ * hn / PI) == 16 and round(0.10 * 2.05 * G, 1) == 2.0 and round(4 * kk_ * hn / PI / (0.10 * 2.05 * G)) == 8)
check("総合2 (7) Ω = (π/2a)√(N₀/ρ)", zero(pi / (2 * a) * sp.sqrt(N0v / rho) - Om))
check("総合2 (7) 2つの方向のずれは、どちらも弦の波動方程式 ρ ∂²/∂t² = N₀ ∂²/∂x² を満たす", all(zero(rho * sp.diff(q, t, 2) - N0v * sp.diff(q, x, 2)) for q in (Yr * sp.cos(Om * t), Yr * sp.sin(Om * t))))
check("総合2 確かめ まん中 24.3 N、端の傾き 0.32、端の成分 24.4 N", round(25.6 - kk_ * 0.20**2 / 2, 1) == 24.3 and round(PI * hn / 2, 2) == 0.32 and round(25.6 / math.sqrt(1 + 0.32**2), 1) == 24.4)
gg = N0 * sp.sqrt(1 + yp**2) - rho * Om**2 * yy**2 / 2
check("総合2 誤り2 V の √ を落とすと、一定の量は N₀/√(1+y'²) − ρΩ²y²/2 に変わる", zero(-(yp * sp.diff(gg, yp) - gg) - (N0 / sp.sqrt(1 + yp**2) - rho * Om**2 * yy**2 / 2)))
sr2 = sp.series(gg.subs({yy: ee * yy, yp: ee * yp}), ee, 0, 3).removeO()
check("総合2 誤り2 2次までの近似は、正しい f と同じ（(4)(6) では気づけない）", zero(sr2 - sr))
check("総合2 誤り3 引く力の仕事を忘れると ΔE = −(aε²/2)ρΩ²", zero(sp.integrate(-rho * Om**2 * Yc**2 / 2, (x, -a, a)) + a * ep**2 / 2 * rho * Om**2))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
