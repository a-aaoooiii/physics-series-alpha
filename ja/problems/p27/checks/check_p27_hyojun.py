#!/usr/bin/env python3
"""問題集 第27巻「偏微分方程式Ⅱ」標準1〜9 の検算（乙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・もう一歩・図と表の数値を、
解説の式をなぞらずに確かめる。式は SymPy、値は数値（数値積分、方程式の数値解、点の源の足し上げ、固有値の計算）で。
使い方: python3 -B ja/problems/p27/checks/check_p27_hyojun.py   （各行が OK なら合格）"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy import integrate, linalg, optimize, special

ok_all = True
pi, e = math.pi, math.e


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, rel=1e-8, abs_=1e-10):
    return abs(complex(a) - complex(b)) <= max(abs_, rel * abs(complex(b)))


def zero(ex):
    return sp.simplify(sp.expand(ex)) == 0


def shown(val, txt):
    """原稿に書いた数 txt が、丸める前の値 val をその桁で四捨五入したものか。"""
    t = Decimal(txt)
    return Decimal(repr(float(val))).quantize(t, rounding=ROUND_HALF_UP) == t


def quad(f, a, b):
    return integrate.quad(f, a, b, limit=400)[0]


def cquad(f, a, b):
    return quad(lambda t: f(t).real, a, b) + 1j * quad(lambda t: f(t).imag, a, b)


def P(l, q):
    return special.eval_legendre(l, q)


def Y(l, m, th, ph):
    """本編の約束の Y_lm（(−1)^m は Y の定義に入れる。P_l^m には入れない）。"""
    a = abs(m)
    plm = (-1) ** a * special.lpmv(a, l, math.cos(th))  # lpmv は (−1)^m を含むので、外す
    n = math.sqrt((2 * l + 1) / (4 * pi) * math.factorial(l - a) / math.factorial(l + a))
    y = (-1) ** a * n * plm * complex(math.cos(a * ph), math.sin(a * ph))
    return y if m >= 0 else (-1) ** a * y.conjugate()


# ── 標準1　傾けた輪を回して平均する ─────────────────
def ringpts(b, p0, n=48, a=1.0):
    """軸が (sinβ cosφ0, sinβ sinφ0, cosβ) の輪の上の点（n 等分）。"""
    ch = np.linspace(0, 2 * pi, n, endpoint=False)
    e1 = np.array([math.cos(b) * math.cos(p0), math.cos(b) * math.sin(p0), -math.sin(b)])
    e2 = np.array([-math.sin(p0), math.cos(p0), 0.0])
    return a * (np.outer(np.cos(ch), e1) + np.outer(np.sin(ch), e2))


def qlm(l, m, pts):
    s = 0
    for x, y, z in pts:
        r = math.sqrt(x * x + y * y + z * z)
        s += r**l * Y(l, m, math.acos(max(-1, min(1, z / r))), math.atan2(y, x)).conjugate()
    return s / len(pts)


b1 = 0.77
check("標準1(1) φ0 だけ回すと q_lm は e^{−imφ0} 倍（l = 2, 3、m = −2〜2、輪の点から直接）", all(
    abs(qlm(l, m, ringpts(b1, 0.9)) - np.exp(-1j * m * 0.9) * qlm(l, m, ringpts(b1, 0.0))) < 1e-12 for l in (2, 3) for m in range(-2, 3)))
check("標準1(1) e^{−imφ0} の1回転の平均は m = 0 で1、ほかは0", all(
    abs(cquad(lambda p: complex(math.cos(m * p), -math.sin(m * p)), 0, 2 * pi) / (2 * pi) - (1 if m == 0 else 0)) < 1e-12 for m in range(-4, 5)))
cg = lambda b, t, p: math.cos(b) * math.cos(t) + math.sin(b) * math.sin(t) * math.cos(p)  # noqa: E731
check("標準1(2) ⟨P_l(cosγ)⟩ = P_l(cosβ)P_l(cosθ)（l = 0〜4、2組の角）", all(
    close(quad(lambda p: P(l, cg(b, t, p)), 0, 2 * pi) / (2 * pi), P(l, math.cos(b)) * P(l, math.cos(t))) for l in range(5) for b, t in ((0.9, 1.2), (1.3, 0.4))))
check("標準1(2) P_1(0) = P_3(0) = 0、P_2(0) = −1/2、P_4(0) = 3/8", [sp.legendre(l, 0) for l in (1, 2, 3, 4)] == [0, -sp.Rational(1, 2), 0, sp.Rational(3, 8)])


def u_ring(b, r, th, nphi=48):
    """輪を z 軸のまわりに1回転させて平均した r·u（Q/4πε0 = 1、a = 1）。"""
    X = r * np.array([math.sin(th), 0, math.cos(th)])
    return r * np.mean([np.mean(1 / np.linalg.norm(X - ringpts(b, p), axis=1)) for p in np.linspace(0, 2 * pi, nphi, endpoint=False)])


check("標準1(2) 問題文の輪のポテンシャルの式 Σ a^l/r^{l+1} P_l(0)P_l(cosγ)（r = 2a、輪の電荷から直接）", close(
    np.mean(1 / np.linalg.norm(2 * np.array([math.sin(0.7), 0, math.cos(0.7)]) - ringpts(0, 0, 200), axis=1)),
    sum(2.0 ** -(l + 1) * P(l, 0) * P(l, math.cos(0.7)) for l in range(60)), 1e-10))
check("標準1(2) 平均のポテンシャルの補正 −(a²/2r²)P_2(cosβ)P_2(cosθ)、残りは a⁴/r⁴ の大きさ", all(
    abs(u_ring(b, r, t) - (1 - P(2, math.cos(b)) * P(2, math.cos(t)) / (2 * r * r))) < 0.4 / r**4 for b, t, r in ((0.77, 0.6, 20.0), (1.3, 1.1, 12.0), (pi / 2, 0.0, 15.0))))
th = sp.symbols("theta", real=True)
bS, chS = sp.symbols("beta chi", real=True)
m2 = sp.integrate((sp.sin(bS) * sp.cos(chS)) ** 2, (chS, 0, 2 * sp.pi)) / (2 * sp.pi)
check("標準1(3) ⟨cos²θ'⟩ = (1/2)sin²β、(3/4)sin²β − 1/2 = −P_2(cosβ)/2", zero(m2 - sp.sin(bS) ** 2 / 2) and zero((3 * m2 - 1) / 2 + (3 * sp.cos(bS) ** 2 - 1) / 4))
check("標準1(3) z' = −a sinβ cosχ（輪の上の点の高さ）", np.allclose(ringpts(b1, 0.4, 24)[:, 2], -math.sin(b1) * np.cos(np.linspace(0, 2 * pi, 24, endpoint=False))))
check("標準1(3) q_20 = −(Qa²/2)√(5/4π)P_2(cosβ)（輪の点から直接）", close(qlm(2, 0, ringpts(b1, 0.3)), -0.5 * math.sqrt(5 / (4 * pi)) * P(2, math.cos(b1))))
check("標準1(3) (1/ε0) q_20/5 · Y_20/r³ = −Qa²/(8πε0r³)P_2P_2 で (2) と一致", close(
    -0.5 * math.sqrt(5 / (4 * pi)) * P(2, 0.3) / 5 * math.sqrt(5 / (4 * pi)) * P(2, 0.6), -P(2, 0.3) * P(2, 0.6) / (8 * pi)) and close(-1 / (8 * pi), 1 / (4 * pi) * -0.5))
b0 = math.acos(1 / math.sqrt(3))
check("標準1(4) cosβ = 1/√3、約54.7°、⟨cos²θ'⟩ = 1/3（球面の平均と同じ）", abs(P(2, math.cos(b0))) < 1e-12 and shown(math.degrees(b0), "54.7") and close(math.sin(b0) ** 2 / 2, 1 / 3) and close(quad(lambda q: q * q, -1, 1) / 2, 1 / 3))
rS, dS, eS = sp.symbols("r d e_", positive=True)
check("標準1(4) 前後の組の平均 r/(r²−d²) ≈ (1/r)(1 + d²/r²)、真横は (1/r)(1 − s²/2r²)", zero((1 / (rS - dS) + 1 / (rS + dS)) / 2 - rS / (rS**2 - dS**2)) and zero(sp.series(rS / (rS**2 - dS**2), dS, 0, 4).removeO() - (1 + dS**2 / rS**2) / rS) and zero(sp.series(1 / sp.sqrt(rS**2 + eS**2), eS, 0, 4).removeO() - (1 - eS**2 / (2 * rS**2)) / rS))
check("標準1(4) 立てた輪：a²/(2r²) − a²/(4r²) = a²/(4r²)、(2) の式でも −(1/2)(−1/2)(1) = 1/4", close(0.5 - 0.25, 0.25) and close(-0.5 * P(2, 0) * P(2, 1), 0.25))
check("標準1(4) 寝かせると z 軸の上で補正が負、立てると正（r = 5a）", u_ring(0, 5.0, 0.0) < 1 < u_ring(pi / 2, 5.0, 0.0))
check("標準1 確かめ r = 3a：1/36 ≈ 0.028、輪から直接で 1.030 倍、式では 1.028 倍", shown(1 / 36, "0.028") and shown(u_ring(pi / 2, 3.0, 0.0), "1.030") and shown(1 + 1 / 36, "1.028"))
check("標準1 誤り1 P_2(cosβ cosθ) は β = 0 と θ = 0 で正しい式と同じ、β = θ = 90° では −1/2（正しくは1/4）", close(P(2, math.cos(0.7)), P(2, 1) * P(2, math.cos(0.7))) and close(P(2, math.cos(0.7) * 1), P(2, math.cos(0.7)) * P(2, 1)) and close(P(2, 0), -0.5) and close(P(2, 0) ** 2, 0.25))
check("標準1 誤り2 ⟨cos²θ'⟩ = sin²β とすると sinβ = 1/√3、約35.3°", shown(math.degrees(math.asin(1 / math.sqrt(3))), "35.3") and close((3 * (1 / math.sqrt(3)) ** 2 - 1) / 2, 0))


# ── 標準2　弦の先のおもり ───────────────────────────
def ym(mu, n):
    return optimize.brentq(lambda y: mu * y * math.sin(y) - math.cos(y), (n - 1) * pi + 1e-12, (n - 0.5) * pi, xtol=1e-14)


def modes_fd(mu, n=1500):
    """弦を n 個の質点、右端に M を加えた質点とみて、固有角振動数 y（ω = y·√(T/ρ)/L）を行列から求める。"""
    h = 1 / n
    d = np.full(n, 2 / h)
    d[-1] = 1 / h
    m = np.full(n, h)
    m[-1] = h / 2 + mu
    s = 1 / np.sqrt(m)
    w = linalg.eigvalsh_tridiagonal(d * s * s, -np.ones(n - 1) / h * s[:-1] * s[1:], select="i", select_range=(0, 2))
    return np.sqrt(w)


check("標準2(1) cot y = μy の解が、質点に分けた弦（右端に M）の固有角振動数と一致（μ = 0.3, 1, 5、n = 1〜3）", all(
    close(ym(mu, n + 1), modes_fd(mu)[n], 2e-5) for mu in (0.3, 1, 5) for n in range(3)))
check("標準2(1) TX'(L) = ω²MX(L)：T = ρ = L = 1 で y cos y = y²μ sin y", all(close(y * math.cos(y), y * y * mu * math.sin(y)) for mu in (0.3, 1, 5) for y in (ym(mu, 1), ym(mu, 2))))
check("標準2(2) ∫X_jX_n + μX_jX_n(L) = 0（μ = 0.3, 1, 5、j ≠ n）", all(
    abs(quad(lambda s: math.sin(ym(mu, j) * s) * math.sin(ym(mu, n) * s), 0, 1) + mu * math.sin(ym(mu, j)) * math.sin(ym(mu, n))) < 1e-11 for mu in (0.3, 1, 5) for j, n in ((1, 2), (1, 3), (2, 3))))
xs = sp.symbols("x")
f1, f2 = sp.Function("f")(xs), sp.Function("h")(xs)
check("標準2(2) X_nX_j'' − X_jX_n'' = (X_nX_j' − X_jX_n')'", zero(f2 * f1.diff(xs, 2) - f1 * f2.diff(xs, 2) - (f2 * f1.diff(xs) - f1 * f2.diff(xs)).diff(xs)))
check("標準2(3) (n−1)π < y_n < (n−1/2)π で、各区間に1つだけ（符号の変化を数える）", all(
    sum(1 for a, b in zip(g[:-1], g[1:]) if a * b < 0) == 1 for mu in (0.3, 2) for n in (1, 2, 3)
    for g in [[1 / math.tan(y) - mu * y for y in np.linspace((n - 1) * pi + 1e-6, n * pi - 1e-6, 4001)]]))
check("標準2(3) μ → 0 で (n−1/2)π、μ → ∞ で (n−1)π（y_1 → 0）", all(abs(ym(1e-7, n) - (n - 0.5) * pi) < 1e-5 for n in (1, 2, 3)) and ym(1e8, 1) < 2e-4 and all(abs(ym(1e8, n) - (n - 1) * pi) < 1e-6 for n in (2, 3)))
check("標準2 図2の交点 1.21995, 3.85460, 6.74233（μ = 0.3）、0.65327（μ = 2）", all(abs(ym(0.3, n + 1) - v) < 1e-5 for n, v in enumerate((1.21995, 3.85460, 6.74233))) and abs(ym(2, 1) - 0.65327) < 1e-5)
yS, muS = sp.symbols("y mu", positive=True)
check("標準2(4) tan y = y + y³/3 + …、(1/μ)/(1 + 1/(3μ)) = 1/(μ + 1/3)", zero(sp.series(sp.tan(yS), yS, 0, 5).removeO() - yS - yS**3 / 3) and zero((1 / muS) / (1 + 1 / (3 * muS)) - 1 / (muS + sp.Rational(1, 3))))
check("標準2(4) ω_1² ≈ T/(L(M + m/3))：μ = 20 で誤差 0.01% 以下、次の項まで合う", abs(1 / math.sqrt(20 + 1 / 3) / ym(20, 1) - 1) < 1e-4)
check("標準2(4) ∫(x/L)²ρdx = m/3", sp.integrate(xs**2, (xs, 0, 1)) == sp.Rational(1, 3))
check("標準2(4) μ = 1：近似 √3/2 ≈ 0.866、正しい値 0.860、0.7% 大きい", shown(math.sqrt(0.75), "0.866") and close(1 / math.sqrt(4 / 3), math.sqrt(3) / 2) and shown(ym(1, 1), "0.860") and shown(100 * (math.sqrt(0.75) / ym(1, 1) - 1), "0.7"))
y1, y2 = ym(1, 1), ym(1, 2)
check("標準2 確かめ y_1 = 0.860, y_2 = 3.426、sin の値 0.758, −0.280、積 −0.212、積分 0.212", shown(y2, "3.426") and shown(math.sin(y1), "0.758") and shown(math.sin(y2), "-0.280") and shown(math.sin(y1) * math.sin(y2), "-0.212") and shown(quad(lambda s: math.sin(y1 * s) * math.sin(y2 * s), 0, 1), "0.212") and shown(0.758 * -0.280, "-0.212"))
check("標準2 誤り1 cot y = −μy は μ = 1 で y_1 = 2.80、π/2 = 1.57 より大きい", shown(optimize.brentq(lambda y: math.cos(y) + y * math.sin(y), pi / 2, pi), "2.80") and shown(pi / 2, "1.57"))
check("標準2 誤り3 T/(L(M+m)) は μ = 1 で 1/√2 ≈ 0.707、2割近く小さい", shown(1 / math.sqrt(2), "0.707") and 0.15 < 1 - 1 / math.sqrt(2) / y1 < 0.2)

# ── 標準3　つり下げた鎖のゆれ ───────────────────────
a01, a02 = special.jn_zeros(0, 2)
check("標準3 問題文の値 α_01 = 2.405、α_02 = 5.520、谷 3.832、J_0 の表", shown(a01, "2.405") and shown(a02, "5.520") and shown(special.jn_zeros(1, 1)[0], "3.832") and all(shown(special.j0(s), t) for s, t in ((1, "0.765"), (2, "0.224"), (3, "-0.260"), (3.832, "-0.403"), (5, "-0.178"))))


def chain_fd(n=2000):
    """鎖を n 個の質点に分けた固有角振動数（√(g/L) を単位）。質点は下から (i+1/2)h、張力は x。"""
    h = 1 / n
    # 質点 i と i+1 のあいだの張力は x = (i+1)h。上端は、最後の質点から h/2 のところで固定
    k = np.array([(i + 1) * h / h for i in range(n)])
    k[-1] = 1.0 / (h / 2)
    d = k.copy()
    d[1:] += k[:-1]
    return np.sqrt(linalg.eigvalsh_tridiagonal(d / h, -k[:-1] / h, select="i", select_range=(0, 2)))


cw = chain_fd()
check("標準3(2) ω_n = (α_0n/2)√(g/L) が、質点に分けた鎖の固有角振動数と一致（n = 1〜3）", all(close(special.jn_zeros(0, 3)[n] / 2, cw[n], 3e-3) for n in range(3)))
w_, g_ = sp.symbols("omega g", positive=True)
sS, xP = sp.symbols("s x_", positive=True)
Xf = sp.Function("F")
expr = xP * sp.diff(Xf(2 * w_ * sp.sqrt(xP / g_)), xP)
lhs = (sp.diff(expr, xP) + w_**2 / g_ * Xf(2 * w_ * sp.sqrt(xP / g_))).subs(xP, g_ * sS**2 / (4 * w_**2)).doit()
val = lhs.subs(Xf, sp.Lambda(sS, sS**3 + 2 * sS)).doit()
tgt = (w_**2 / (g_ * sS**2)) * (sS**2 * 6 * sS + sS * (3 * sS**2 + 2) + sS**2 * (sS**3 + 2 * sS))
check("標準3(2) (xX')' + (ω²/g)X = (ω²/(g s²))·(s²X_ss + sX_s + s²X)（試しの関数 s³ + 2s で）", zero(val - tgt))
w1 = a01 / 2 * math.sqrt(9.8)
check("標準3(2) ω_1 = 1.20√(g/L)、1.2025×3.13 ≈ 3.76、周期 1.67 s、棒 1.64 s、糸 2.01 s", shown(a01 / 2, "1.20") and shown(2.405 / 2, "1.2025") and shown(1.2025 * 3.13, "3.76") and shown(2 * pi / w1, "1.67") and shown(2 * pi / 3.76, "1.67") and shown(2 * pi / math.sqrt(1.5 * 9.8), "1.64") and shown(2 * pi / math.sqrt(9.8), "2.01") and shown(math.sqrt(9.8), "3.13"))
check("標準3(2) 棒との周期の差は約2%", shown(100 * (math.sqrt(1.5) / (a01 / 2) - 1), "2"))
check("標準3(3) 1/2.405² ≈ 0.173、1/5.520² ≈ 0.0328、x/L の表", shown(1 / 2.405**2, "0.173") and shown(1 / 5.52**2, "0.0328") and all(shown(s * s / 2.405**2, t) for s, t in ((1, "0.17"), (2, "0.69"))) and all(shown(s * s / 5.52**2, t) for s, t in ((1, "0.03"), (2, "0.13"), (2.405, "0.19"), (3, "0.30"), (3.832, "0.48"), (5, "0.82"))))
check("標準3(3) n = 2 の動かない点 (2.405/5.520)² ≈ 0.19、鎖の下の端は1", shown((2.405 / 5.52) ** 2, "0.19") and special.j0(0) == 1)
check("標準3(4) 重み1で直交、部分区間でも dx = 2Lξdξ の置きかえが合う", abs(quad(lambda x: special.j0(a01 * math.sqrt(x)) * special.j0(a02 * math.sqrt(x)), 0, 1)) < 1e-9 and close(quad(lambda x: special.j0(a01 * math.sqrt(x)) * special.j0(a02 * math.sqrt(x)), 0, 0.36), 2 * quad(lambda q: special.j0(a01 * q) * special.j0(a02 * q) * q, 0, 0.6), 1e-7))
check("標準3 極限 J_0(s) ≈ 1 − s²/4 から gX'(0) = −ω²X(0)", zero(sp.series(sp.besselj(0, sS), sS, 0, 4).removeO() - 1 + sS**2 / 4) and zero(g_ * sp.diff(1 - (2 * w_ * sp.sqrt(xP / g_)) ** 2 / 4, xP) + w_**2))
check("標準3 確かめ 棒の形 1 − 0.17 = 0.83、1 − 0.69 = 0.31", shown(1 - 1 / 2.405**2, "0.83") and shown(1 - 4 / 2.405**2, "0.31"))
check("標準3 図2 一定の張力なら n = 2 の動かない点は L/3（下が自由端、上が固定端）。鎖は 0.19 で、もっと下", abs(math.cos(1.5 * pi / 3)) < 1e-12 and abs(math.cos(1.5 * pi)) < 1e-12 and (a01 / a02) ** 2 < 1 / 3)
check("標準3 誤り1 一定の張力 ρgL、下が自由端：ω_1 = (π/2)√(g/L)、周期 1.28 s", shown(4 / math.sqrt(9.8), "1.28"))
lam = 1.7
Xw = lambda x: math.sqrt(x) * special.j1(2 * math.sqrt(lam * x))  # noqa: E731
h = 1e-4
check("標準3 誤り2 xX'' + λX = 0 の、下の端で傾きが有限な解は √x J_1(2√(λx))（下の端で0）", abs(0.6 * (Xw(0.6 + h) - 2 * Xw(0.6) + Xw(0.6 - h)) / h**2 + lam * Xw(0.6)) < 1e-5 and Xw(1e-12) < 1e-9)
check("標準3 誤り3 2.405/5.520 ≈ 0.44、s = 3 の点は高さ 0.30 でもう負", shown(2.405 / 5.52, "0.44") and special.j0(3) < 0 and 9 / 5.52**2 < 0.44)

# ── 標準4　あらゆる向きから来る波を重ねると ───────────
for q in (0.8, 5.0, 12.0):
    check(f"標準4(1)(2) x = {q}：円の平均 = J_0、球面の平均 = sin x/x", close(cquad(lambda p: complex(math.cos(q * math.cos(p)), math.sin(q * math.cos(p))), 0, 2 * pi) / (2 * pi), special.j0(q), 1e-8, 1e-9) and close(quad(lambda al: math.cos(q * math.cos(al)) * math.sin(al), 0, pi) / 2, math.sin(q) / q, 1e-8, 1e-10))
check("標準4(1) cos^{2n} の平均 (2n)!/(4^n(n!)²)、J_0 の級数", all(close(quad(lambda p: math.cos(p) ** (2 * n), 0, 2 * pi) / (2 * pi), math.factorial(2 * n) / (4**n * math.factorial(n) ** 2)) for n in range(6)) and close(sum((-1) ** n / math.factorial(n) ** 2 * 1.5 ** (2 * n) for n in range(30)), special.j0(3)))
check("標準4(1) 奇数の項は0（cos³、cos⁵ の平均）", all(abs(quad(lambda p: math.cos(p) ** j, 0, 2 * pi)) < 1e-12 for j in (1, 3, 5)))
kS = sp.symbols("k", positive=True)
check("標準4(3) sin kr/(kr) は ∇²ψ + k²ψ = 0、r → 0 で1。cos kr/(kr) と N_0 は限りなく大きくなる", zero(sp.diff(rS * sp.sin(kS * rS) / (kS * rS), rS, 2) / rS + kS**2 * sp.sin(kS * rS) / (kS * rS)) and sp.limit(sp.sin(kS * rS) / (kS * rS), rS, 0) == 1 and special.y0(1e-30) < -40 and math.cos(1e-9) / 1e-9 > 1e8)
check("標準4(4) δ = √(2/x)：平面の割合 (2/π)√(2/x) = 0.90/√x、空間 1/x", shown(2 * math.sqrt(2) / pi, "0.90") and close(4 * math.sqrt(2 / 30) / (2 * pi), 2 / pi * math.sqrt(2 / 30)))
xb = 400.0
ang = np.linspace(0, 2 * pi, 2000001)[:-1]
frac = np.mean(np.abs(np.cos(ang)) >= 1 - 1 / xb)
us = np.linspace(-1, 1, 2000001)
check("標準4(4) 向きを数えて割合を確かめる（x = 400）", close(frac, 2 / pi * math.sqrt(2 / xb), 1e-3) and close(np.mean(np.abs(us) >= 1 - 1 / xb), 1 / xb, 1e-3))
check("標準4(4) J_0 の振れ幅 √(2/πx) = 0.80/√x、j_0 の振れ幅 1/x（大きい x の山で）", shown(math.sqrt(2 / pi), "0.80") and close(max(abs(special.j0(np.linspace(200, 207, 7001)))) * math.sqrt(203), math.sqrt(2 / pi), 2e-2))
check("標準4 極限 1 − x²/4 と 1 − x²/6（cos² の平均は 1/2 と 1/3）", close(quad(lambda p: math.cos(p) ** 2, 0, 2 * pi) / (2 * pi), 0.5) and close(quad(lambda u: u * u, -1, 1) / 2, 1 / 3) and zero(sp.series(sp.sin(xP) / xP, xP, 0, 4).removeO() - 1 + xP**2 / 6))
check("標準4 確かめ J_0(10) = −0.246、0.80/√10 ≈ 0.25、0.90/√10 ≈ 0.28", shown(special.j0(10), "-0.246") and shown(math.sqrt(2 / (10 * pi)), "0.25") and shown(2 * math.sqrt(2) / pi / math.sqrt(10), "0.28"))
check("標準4 誤り1 (1/π)∫e^{ix cosα}dα = J_0(x)、x = π で −0.30（正しくは0）", close(quad(lambda al: math.cos(pi * math.cos(al)), 0, pi) / pi, special.j0(pi)) and shown(special.j0(pi), "-0.30"))
check("標準4 誤り2 片方だけなら 0.45/√x", shown(math.sqrt(2) / pi, "0.45"))
check("標準4 誤り3 幅 1/x なら平面の割合は 4(1/x)/(2π) = (2/π)/x", close(4 * (1 / 30) / (2 * pi), 2 / pi / 30))

# ── 標準5　零点で測ると、積分がぴったり合う ─────────────
sq = sp.sqrt(sp.pi)
x = sp.symbols("x", real=True)
inner = lambda f: sp.integrate(sp.expand(f) * sp.exp(-x**2), (x, -sp.oo, sp.oo))  # noqa: E731
r32 = sp.sqrt(sp.Rational(3, 2))
A1, A2 = sq / 6, 2 * sq / 3
three = lambda f: sp.simplify(A1 * (f.subs(x, r32) + f.subs(x, -r32)) + A2 * f.subs(x, 0))  # noqa: E731
H = [sp.hermite(n, x) for n in range(4)]
check("標準5 問題文の H_n と積分の表（1, x², x⁴, x⁶, H_3²）、H_3 との直交", H[3] == 8 * x**3 - 12 * x and [sp.simplify(inner(f) / sq) for f in (sp.Integer(1), x**2, x**4, x**6, H[3] ** 2)] == [1, sp.Rational(1, 2), sp.Rational(3, 4), sp.Rational(15, 8), 48] and all(inner(H[j] * H[3]) == 0 for j in range(3)))
check("標準5(2) H_3 の零点 0, ±√(3/2)、A = √π/6, 2√π/3", sorted(sp.solve(H[3], x)) == [-r32, 0, r32] and zero(2 * A1 * sp.Rational(3, 2) - sq / 2) and zero(2 * A1 + A2 - sq))
check("標準5(1) 5次以下はぴったり（x^0〜x^5）", all(zero(three(x**n + 0 * x if n else sp.Integer(1) + 0 * x) - inner(x**n)) for n in range(6)))
check("標準5(3) x⁴ は 3√π/4、x⁶ は 9√π/8、差 3√π/4", zero(three(x**4) - 3 * sq / 4) and zero(three(x**6) - 9 * sq / 8) and zero(inner(x**6) - three(x**6) - 3 * sq / 4))
qq, rr = sp.div(x**6, H[3], x)
check("標準5(3) x⁶ = (x³/8 + 3x/16)H_3 + 9x²/4、R の積分 9√π/8、QH_3 の積分 3√π/4", zero(qq - x**3 / 8 - 3 * x / 16) and zero(rr - 9 * x**2 / 4) and zero(inner(rr) - 9 * sq / 8) and zero(inner(qq * H[3]) - 3 * sq / 4))
check("標準5(3) x³ = H_3/8 + 3x/2、48/64 = 3/4", zero(x**3 - H[3] / 8 - 3 * x / 2) and sp.Rational(48, 64) == sp.Rational(3, 4))
tc = (2 + math.cos(math.sqrt(1.5))) / 3
exact = quad(lambda t: math.cos(t) * math.exp(-t * t), -12, 12) / math.sqrt(pi)
check("標準5(4) cos√(3/2) ≈ 0.339、3点で 0.780√π、正しい値 e^{−1/4} ≈ 0.7788 → 0.779√π、差 0.1%", shown(math.cos(math.sqrt(1.5)), "0.339") and shown(tc, "0.780") and shown((2 + 0.339) / 3, "0.780") and close(exact, math.exp(-0.25)) and shown(exact, "0.7788") and shown(exact, "0.779") and shown(100 * (tc / exact - 1), "0.1"))
te = (1 + math.cos(1)) / 2
check("標準5(4) 等間隔の3点：cos1 ≈ 0.540、0.770√π、差 約1%、x² と x³ まで合い、x⁴ は √π/2", shown(math.cos(1), "0.540") and shown(te, "0.770") and shown(100 * (1 - te / exact), "1") and [2 * sp.Rational(1, 4) + sp.Rational(1, 2), 2 * sp.Rational(1, 4)] == [1, sp.Rational(1, 2)])
c0, c1, c2 = sp.symbols("c0:3")
mono = x**3 + c2 * x**2 + c1 * x + c0
check("標準5(4) 2次以下のすべてと直交する3次式は H_3 の定数倍だけ。x³ − x は x と直交しない", sp.solve([inner(mono * x**j) for j in range(3)], [c0, c1, c2], dict=True) == [{c0: 0, c1: -sp.Rational(3, 2), c2: 0}] and inner((x**3 - x) * x) != 0)
check("標準5 極限 3点の cos kx は 1 − k²/4 + k⁴/32、e^{−k²/4} と k⁴ まで一致し、k⁶ で違う", (lambda a, b: zero(a.removeO() - 1 + kS**2 / 4 - kS**4 / 32) and zero(b.removeO() - a.removeO()))(sp.series(sp.Rational(2, 3) + sp.cos(kS * r32) / 3, kS, 0, 6), sp.series(sp.exp(-kS**2 / 4), kS, 0, 6)) and not zero(sp.series(sp.cos(kS * r32) / 3, kS, 0, 8).removeO().coeff(kS, 6) - sp.series(sp.exp(-kS**2 / 4), kS, 0, 8).removeO().coeff(kS, 6)))
s15 = math.sqrt(1.5)
sr = sp.sqrt(sp.Rational(3, 2))
check("標準5 確かめ (x+1)⁴：4.75√π、(1 ± √(3/2))⁴ の和 = 2(1 + 9 + 9/4) = 24.5、2/3 + 24.5/6 = 4.75（どれもちょうど）", zero(inner((x + 1) ** 4) - sp.Rational(19, 4) * sq) and zero((1 + sr) ** 4 + (1 - sr) ** 4 - 2 * (1 + 9 + sp.Rational(9, 4))) and 2 * (1 + 9 + 9 / 4) == 24.5 and sp.Rational(2, 3) + sp.Rational(49, 2) / 6 == sp.Rational(19, 4))
check("標準5(4) ∫x(x³ − x)e^{−x²}dx = √π/4 で、等間隔の3点の x⁴ のずれ 3√π/4 − √π/2 と同じ", zero(inner((x**3 - x) * x) - sq / 4) and zero(inner(x**4) - sq / 2 - sq / 4))
check("標準5 定数の和 1 : 4 : 1、x² の重みつき平均 1/2", zero(A2 / A1 - 4) and zero(three(x**2) / sq - sp.Rational(1, 2)))
check("標準5 誤り1 f = 1 で (2/3 + e^{−1.5}/3) ≈ 0.741", shown(2 / 3 + math.exp(-1.5) / 3, "0.741"))
check("標準5 誤り2 同じ重み √π/3：f = 1 は合い、x² は √π（正しくは √π/2）", close(3 * (1 / 3), 1) and close(2 * 1.5 / 3, 1))
G2 = special.roots_hermite(2)
check("標準5 もう一歩 H_n の n 個の零点で 2n − 1 次まで（n = 2, 4 で）", all(close(np.sum(special.roots_hermite(n)[1] * special.roots_hermite(n)[0] ** k), quad(lambda t: t**k * math.exp(-t * t), -12, 12), 1e-8, 1e-8) for n in (2, 4) for k in range(2 * n)) and not close(np.sum(G2[1] * G2[0] ** 4), 0.75 * math.sqrt(pi), 1e-3))


# ── 標準6　場所で性質が変わる棒 ────────────────────────
def rod_fd(xs_, n=1200, kr=3.0):
    """棒を n 等分して、点 xs_ に熱 Q = 1 を加えた定常の温度を、熱のつり合いの連立方程式から求める（L = κ0 = 1）。"""
    hh = 1 / n
    kap = np.array([1.0 if (i + 0.5) * hh < 0.5 else kr for i in range(n)]) / hh
    m = n - 1
    ab = np.zeros((3, m))
    ab[1] = kap[:-1] + kap[1:]
    ab[0, 1:] = -kap[1:-1]
    ab[2, :-1] = -kap[1:-1]
    rhs = np.zeros(m)
    rhs[round(xs_ * n) - 1] = 1
    u = linalg.solve_banded((1, 1), ab, rhs)
    return np.concatenate([[0], u, [0]]), kap


Pf = lambda s: s if s < 0.5 else 0.5 + (s - 0.5) / 3  # noqa: E731
PL = Pf(1.0)
G6 = lambda p, q: Pf(min(p, q)) * (PL - Pf(max(p, q))) / PL  # noqa: E731
for xp in (0.25, 0.5, 0.75):
    uu, _ = rod_fd(xp)
    check(f"標準6(1) G の式が、熱のつり合いの連立方程式の解と一致（x' = {xp}L）", all(close(uu[round(s * 1200)], G6(s, xp), 1e-8) for s in (0.1, 0.25, 0.5, 0.6, 0.75, 0.9)))
check("標準6(1) 入れかえて同じ、κ が一定なら x(L−x')/(κL)", close(rod_fd(0.25)[0][900], rod_fd(0.75)[0][300]) and close(rod_fd(0.75, kr=1.0)[0][300], 0.25 * 0.25))
check("標準6(2) P(L/2) = 1/2、P(L) = 2/3、比 3 : 4", close(PL, 2 / 3) and close(Pf(0.5) / PL, 3 / 4))
uu, kap = rod_fd(0.5)
check("標準6(2) 左へ 1/4、右へ 3/4、まん中の温度 QL/(8κ0)", close(kap[0] * uu[1], 0.25) and close(kap[-1] * uu[-2], 0.75) and close(uu[600], 1 / 8))
best = max(range(1, 1200), key=lambda i: G6(i / 1200, i / 1200))
check("標準6(3) いちばん高いのは x' = L/3、温度 QL/(6κ0)、まん中の 4/3 倍", best == 400 and close(rod_fd(1 / 3)[0][400], 1 / 6) and close((1 / 6) / (1 / 8), 4 / 3))
uu, kap = rod_fd(1 / 3)
sl = np.diff(uu) * 1200
check("標準6(4)・図2 傾きは L/3 で 1/2 → −1/2、継ぎ目で −1/6（3分の1）、継ぎ目の温度は QL/(12κ0)", close(sl[200], 0.5) and close(sl[500], -0.5) and close(sl[900], -1 / 6) and close(uu[600], 1 / 12))
check("標準6(4) 横軸 s では、折れるのは s = P(L)/2 だけ（継ぎ目 s = 0.75P(L) では傾き −1/2 のまま）", close((uu[600] - uu[500]) / (Pf(0.5) - Pf(500 / 1200)), (uu[800] - uu[700]) / (Pf(800 / 1200) - Pf(700 / 1200)), 1e-7) and close(Pf(0.5) / PL, 0.75))
check("標準6 極限 右の κ → ∞ で P(L) = 1/2、いちばん熱い点 L/4", max(range(1, 1200), key=lambda i: rod_fd(i / 1200, kr=1e9)[0][i] if i % 20 == 0 else 0) == 300)
check("標準6 確かめ 左 (1/2)(1/3) = 1/6、右 (1/2)(1/6 + 1/6) = 1/6", close(0.5 / 3, 1 / 6) and close(0.5 * (1 / 6 + 0.5 / 3), 1 / 6))
check("標準6 誤り1 半分ずつなら 左から 1/4、右から 1/12", close(0.5 * 0.5, 1 / 4) and close(0.5 * 0.5 / 3, 1 / 12))
check("標準6 誤り2 平均 2κ0 の一様な棒でも、まん中の温度は 1/8（気づけない）", close(0.5 * 0.5 / 2, 1 / 8))
check("標準6 誤り3 L/3 から傾き −1/2 のままなら、2L/3 で0", close(1 / 6 - 0.5 * (2 / 3 - 1 / 3), 0))


# ── 標準7　壁の性質と像の符号 ──────────────────────────
def corner(p, sx, sz, a=1.0, b=1.0):
    """4つの源の温度の和（Q = κ = 1）。sx：壁 x = 0 の像の符号、sz：床 z = 0 の像の符号。"""
    return sum(q1 * q2 / (4 * pi * math.dist(p, (cx, 0, cz))) for cx, q1 in ((a, 1), (-a, sx)) for cz, q2 in ((b, 1), (-b, sz)))


h = 1e-5
check("標準7(1) 床の上で u = 0、壁の上で ∂u/∂x = 0", abs(corner((1.7, 0.4, 0), 1, -1, 1.2, 0.8)) < 1e-15 and abs((corner((h, 0.4, 0.9), 1, -1, 1.2, 0.8) - corner((-h, 0.4, 0.9), 1, -1, 1.2, 0.8)) / (2 * h)) < 1e-10)
check("標準7(1) 0 ℃ の床に垂直に入る（床の上で ∂u/∂x = 0、∂u/∂z > 0）", abs(corner((1.7 + h, 0, 0), 1, -1) - corner((1.7 - h, 0, 0), 1, -1)) < 1e-14 and corner((1.7, 0, h), 1, -1) > 0)
rS2, xx, yy, zz, tt, aS, bS2 = sp.symbols("r X Y Z t a b", positive=True)
rho = sp.sqrt(xx**2 + yy**2 + zz**2)


def far(sx, sz, order):
    """遠くの展開：源の位置を t 倍して t で展開した、次数 order の係数。"""
    s = 0
    for ex, q1 in ((1, 1), (-1, sx)):
        for ez, q2 in ((1, 1), (-1, sz)):
            s += q1 * q2 / sp.sqrt((xx - ex * tt * aS) ** 2 + yy**2 + (zz - ez * tt * bS2) ** 2)
    return sp.simplify(sp.diff(s, tt, order).subs(tt, 0) / sp.factorial(order) / (4 * sp.pi))


check("標準7(2) 断熱と断熱：1/(πr)", zero(far(1, 1, 0) - 1 / (sp.pi * rho)))
check("標準7(2) 壁が断熱、床が 0 ℃：1/r の項は0、bz/(πr³)", far(1, -1, 0) == 0 and zero(far(1, -1, 1) - bS2 * zz / (sp.pi * rho**3)))
check("標準7(2) 0 ℃ と 0 ℃：はじめの2項は0、3abxz/(πr⁵)", far(-1, -1, 0) == 0 and far(-1, -1, 1) == 0 and zero(far(-1, -1, 2) - 3 * aS * bS2 * xx * zz / (sp.pi * rho**5)))
check("標準7(2) 途中の和 4bz、0、8abxz", zero((aS * xx + bS2 * zz) + (-aS * xx + bS2 * zz) - (aS * xx - bS2 * zz) - (-aS * xx - bS2 * zz) - 4 * bS2 * zz) and zero((aS * xx + bS2 * zz) - (-aS * xx + bS2 * zz) - (aS * xx - bS2 * zz) + (-aS * xx - bS2 * zz)) and zero(2 * (aS * xx + bS2 * zz) ** 2 - 2 * (aS * xx - bS2 * zz) ** 2 - 8 * aS * bS2 * xx * zz))
xg, wg = np.polynomial.legendre.leggauss(24)


def quarter_flux(sx, sz, R0, a=1.0, b=1.0):
    """半径 R0 の四半分の球面を通って外へ出る熱（4つの源の和を差分で微分して積分）。"""
    tot, hh = 0.0, 1e-4 * R0
    for i, xi in enumerate(xg):
        t = (xi + 1) * pi / 4
        for j, xj in enumerate(xg):
            p = xj * pi / 2
            d = (math.sin(t) * math.cos(p), math.sin(t) * math.sin(p), math.cos(t))
            du = (corner([(R0 + hh) * c for c in d], sx, sz, a, b) - corner([(R0 - hh) * c for c in d], sx, sz, a, b)) / (2 * hh)
            tot -= du * R0**2 * math.sin(t) * wg[i] * wg[j] * pi / 4 * pi / 2
    return tot


check("標準7(3) 断熱と断熱：Q（どの半径でも）", close(quarter_flux(1, 1, 5.0), 1, 1e-6) and close(quarter_flux(1, 1, 50.0), 1, 1e-6))
check("標準7(3) 断熱と 0 ℃：Qb/r", close(quarter_flux(1, -1, 60.0, 1.0, 0.7) * 60, 0.7, 1e-3))
fl = quad(lambda s: 2 * 0.7 / (4 * pi) * 2 * pi * s / (s * s + 0.49) ** 1.5, 0, 3000)
check("標準7(3) 残りは床へ：0 ℃ の床（壁で折り返すと全平面）が吸いこむ熱は Q に近づく", close(fl, 1, 1e-3))
check("標準7 四半分の球面：面積 πr²、∫cosθ の積分 (1/2)·π", close(4 * pi / 4, pi) and close(quad(lambda t: math.cos(t) * math.sin(t), 0, pi / 2), 0.5))
d0 = 10 / math.sqrt(2)
v7 = [corner((d0, 0, d0), sx, sz) for sx, sz in ((1, 1), (1, -1), (-1, -1))]
check("標準7 確かめ r = 10a、x = z：直接 1 : 0.0718 : 0.0151、式 1 : 0.0707 : 0.0150", shown(v7[1] / v7[0], "0.0718") and shown(v7[2] / v7[0], "0.0151") and shown(d0 / 100, "0.0707") and shown(3 * d0 * d0 / 1e4, "0.0150"))
check("標準7 極限 b → 0 で床が 0 ℃ の2つは0、a → 0 で 0 ℃ と 0 ℃ だけ0", all(abs(corner((2, 1, 3), sx, -1, 1.0, 0.0)) < 1e-15 for sx in (1, -1)) and abs(corner((2, 1, 3), -1, -1, 0.0, 1.0)) < 1e-15 and min(corner((2, 1, 3), 1, 1, 0.0, 1.0), corner((2, 1, 3), 1, -1, 0.0, 1.0)) > 1e-3)
two = lambda p: (1 / math.dist(p, (1, 0, 1)) - 1 / math.dist(p, (-1, 0, 1)) - 1 / math.dist(p, (1, 0, -1))) / (4 * pi)  # noqa: E731
check("標準7 誤り2 像を2つだけにすると、遠くで −Q/(4πκr)", close(two((400, 100, 300)) * 4 * pi * math.sqrt(400**2 + 100**2 + 300**2), -1, 1e-2))
check("標準7 誤り3 全球面の面積なら 4Q", close(1 / (pi * 9) * 4 * pi * 9, 4))
check("標準7 もう一歩 0 ℃ と 0 ℃ の四半分の球面を出る熱 6Qab/(πr²)", close(quarter_flux(-1, -1, 60.0, 1.0, 0.7) * 3600, 6 * 0.7 / pi, 2e-3))


# ── 標準8　鳴っているのに、外には聞こえない球 ─────────
def shell(kv, r):
    """球面（a = 1、面積あたり1）の上の点の源 e^{ikR}/(4πR) を直接足す。"""
    f = lambda u: (lambda R: complex(math.cos(kv * R), math.sin(kv * R)) / (4 * pi * R) * 2 * pi)(math.sqrt(1 + r * r - 2 * r * u))  # noqa: E731
    return cquad(f, -1, 1)


ex_out = lambda kv, r: math.sin(kv) / kv * np.exp(1j * kv * r) / r  # noqa: E731
ex_in = lambda kv, r: np.exp(1j * kv) * math.sin(kv * r) / (kv * r)  # noqa: E731
check("標準8(1)(2) 外と中の式が、点の源の足し上げと一致（ka = 0.7, 2, π, 5）", all(abs(shell(kv, r) - (ex_out if r > 1 else ex_in)(kv, r)) < 1e-9 for kv in (0.7, 2.0, pi, 5.0) for r in (0.3, 0.8, 1.6, 4.0)))
aP, kP, rP = sp.symbols("a k r", positive=True)
inn = aP * sp.exp(sp.I * kP * aP) * sp.sin(kP * rP) / (kP * rP)
out = aP * sp.sin(kP * aP) / kP * sp.exp(sp.I * kP * rP) / rP
check("標準8(1) r = a でつながり、傾きが −1 だけ跳ぶ", zero((inn - out).subs(rP, aP)) and zero(sp.expand((sp.diff(out, rP) - sp.diff(inn, rP)).subs(rP, aP).rewrite(sp.exp)) + 1))
check("標準8(1) i sin ka − cos ka = −e^{−ika}", zero((sp.I * sp.sin(kP * aP) - sp.cos(kP * aP)).rewrite(sp.exp) + sp.exp(-sp.I * kP * aP)))
rr_, alf = 2.3, 0.9
Rf = lambda al: math.sqrt(1 + rr_**2 - 2 * rr_ * math.cos(al))  # noqa: E731
check("標準8(2) dS = 2πaR dR/r（差分）", close(2 * pi * Rf(alf) * (Rf(alf + 1e-5) - Rf(alf - 1e-5)) / 2e-5 / rr_, 2 * pi * math.sin(alf), 1e-7))
check("標準8(3) ka = nπ で外は0（n = 1, 2, 3）、中は球面で0、球面での傾きは1", all(abs(shell(n * pi, r)) < 1e-9 for n in (1, 2, 3) for r in (1.2, 3.0)) and all(abs(ex_in(n * pi, 1.0)) < 1e-12 and abs((ex_in(n * pi, 1 + 1e-6) - ex_in(n * pi, 1 - 1e-6)) / 2e-6 - 1) < 1e-6 for n in (1, 2, 3)))
check("標準8(3) R は一様に並ぶ：強さ dS/(4πR) を R で測ると一定、幅 2a = nλ", close((Rf(1.0) - Rf(0.9)) / (math.cos(0.9) - math.cos(1.0)) * (Rf(1.0) + Rf(0.9)) / 2, rr_) and close(2 * pi / (3 * pi) * 3, 2))
check("標準8(3) c/(2a) = 340/0.34 = 1000 Hz", close(340 / (2 * 0.17), 1000))
check("標準8(4) 点の源との比 sin ka/(ka)：ka → 0 で1、π/2 で 2/π ≈ 0.64、π で0", close(abs(shell(1e-4, 3.0)) * 3, 1, 1e-6) and close(abs(shell(pi / 2, 3.0)) * 3, 2 / pi) and shown(2 / pi, "0.64"))
check("標準8 極限 k → 0 で外 a²/r、中 a", close(abs(shell(1e-5, 2.0)), 0.5, 1e-5) and close(abs(shell(1e-5, 0.4)), 1, 1e-5))
check("標準8 確かめ ka = π/2、r = 2a で |ψ| = 0.318a = a/π", shown(abs(shell(pi / 2, 2.0)), "0.318") and close(abs(shell(pi / 2, 2.0)), 1 / pi))
check("標準8 誤り1 (rψ)' の跳びを −1 とすると外は a 分の1倍 sin ka e^{ikr}/(kr)、ka → 0 で a/r", sp.limit(sp.sin(kP * aP) / (kP * rP), kP, 0) == aP / rP)
check("標準8 誤り2 中で r − a から積分すると a sin ka e^{ikr}/(kr)", zero(sp.expand((aP / (2 * rP) * (sp.exp(sp.I * kP * (rP + aP)) - sp.exp(sp.I * kP * (rP - aP))) / (sp.I * kP) - aP * sp.sin(kP * aP) * sp.exp(sp.I * kP * rP) / (kP * rP)).rewrite(sp.exp))))


def hemi(kv, r, th0):
    """球面の上半分だけを鳴らしたときの、中心から r、z 軸から θ0 の点の波（a = 1）。"""
    ug, uw = np.polynomial.legendre.leggauss(60)
    uu_ = (ug + 1) / 2
    ph = np.linspace(0, 2 * pi, 120, endpoint=False)
    U, Ph = np.meshgrid(uu_, ph, indexing="ij")
    S = np.sqrt(1 - U**2)
    R = np.sqrt((r * math.sin(th0) - S * np.cos(Ph)) ** 2 + (S * np.sin(Ph)) ** 2 + (r * math.cos(th0) - U) ** 2)
    return np.sum(np.exp(1j * kv * R) / (4 * pi * R) * (uw / 2)[:, None]) * (2 * pi / 120)


check("標準8 誤り3 ka = π で、中心の振れ幅は a のまま。上半分だけなら外は0でない", close(abs(ex_in(pi, 1e-9)), 1) and abs(hemi(pi, 3.0, 0.3)) > 0.03)

# ── 標準9　固有値を求めずに、逆数の和を求める ───────────
K = sp.Matrix([[2, -1, 0], [-1, 2, -1], [0, -1, 2]])
check("標準9(1) 固有値 2, 2 ± √2、逆行列の対角成分 3/4, 1, 3/4、和 5/2 = Σ1/λ", set(K.eigenvals()) == {sp.Integer(2), 2 - sp.sqrt(2), 2 + sp.sqrt(2)} and [K.inv()[i, i] for i in range(3)] == [sp.Rational(3, 4), 1, sp.Rational(3, 4)] and zero(sp.Rational(1, 2) + 1 / (2 + sp.sqrt(2)) + 1 / (2 - sp.sqrt(2)) - sp.Rational(5, 2)))
check("標準9(2) ∫x(1−x)dx = 1/6、Σ1/n² = π²/6", sp.integrate(x * (1 - x), (x, 0, 1)) == sp.Rational(1, 6) and sp.summation(1 / sp.Symbol("n") ** 2, (sp.Symbol("n"), 1, sp.oo)) == sp.pi**2 / 6)
xn = [optimize.brentq(lambda q: q * math.cos(q) + math.sin(q), (n - 0.5) * pi, n * pi, xtol=1e-14) for n in range(1, 3001)]
Ncheck = lambda q: quad(lambda s: math.sin(q * s) ** 2, 0, 1)  # noqa: E731
G9 = lambda p, q: min(p, q) * (2 - max(p, q)) / 2  # noqa: E731
gs = sum(math.sin(q * 0.3) * math.sin(q * 0.7) / ((0.5 - math.sin(2 * q) / (4 * q)) * q * q) for q in xn)
check("標準9(3) つなぎの条件で作った G が、固有関数の和と一致（x = 0.3, x' = 0.7）", close(gs, G9(0.3, 0.7), 1e-3) and close(Ncheck(xn[0]), 0.5 - math.sin(2 * xn[0]) / (4 * xn[0])))
check("標準9(3) G の条件：飛び −1、右端で LG' = −G", close((G9(0.6 + 1e-6, 0.6) - G9(0.6, 0.6)) / 1e-6 - (G9(0.6, 0.6) - G9(0.6 - 1e-6, 0.6)) / 1e-6, -1, 1e-6) and close((G9(1.0, 0.6) - G9(1 - 1e-6, 0.6)) / 1e-6, -G9(1.0, 0.6), 1e-6))
sN = sum(1 / q**2 for q in xn) + 1 / (pi**2 * 3000)
check("標準9(3) ∫G(x,x)dx = 1/3、Σ1/x_n² = 1/3（3000項の和と残りの見積もり）", sp.integrate(x * (1 - x / 2), (x, 0, 1)) == sp.Rational(1, 3) and close(sN, 1 / 3, 1e-6))
check("標準9(4) √3 ≈ 1.73 < x_1 = 2.029", shown(math.sqrt(3), "1.73") and shown(xn[0], "2.029") and xn[0] > math.sqrt(3))
check("標準9(4) 与えた和 1/6 と 1/2、1/π² ≈ 0.10132", close(sum(1 / (n * pi) ** 2 for n in range(1, 200001)) + 1 / (pi**2 * 200000), 1 / 6, 1e-6) and close(sum(1 / ((n - 0.5) * pi) ** 2 for n in range(1, 200001)) + 1 / (pi**2 * 200000), 0.5, 1e-6) and shown(1 / pi**2, "0.10132"))
lo, hi = 1 / 3 - 1 / 2 + 4 / pi**2, 1 / 3 - 1 / 6 + 1 / pi**2
check("標準9(4) 0.2386 と 0.2680、x_1² は 3.73 と 4.19 のあいだ、1.93 < x_1 < 2.05", shown(lo, "0.2386") and shown(hi, "0.2680") and shown(1 / hi, "3.73") and shown(1 / lo, "4.19") and 1.93**2 < 1 / hi and 2.05**2 > 1 / lo and close(1.93**2, 3.7249) and close(2.05**2, 4.2025) and lo < 1 / xn[0] ** 2 < hi)
check("標準9(4) 手計算（0.10132 を使う）でも 0.2386 と 0.2680", shown(4 * 0.10132 - 1 / 6, "0.2386") and shown(1 / 6 + 0.10132, "0.2680"))
et = sp.symbols("eta", positive=True)
s_eta = sp.integrate(x * (1 - et * x / (1 + et)), (x, 0, 1))
rt = lambda et_, n: optimize.brentq(lambda q: q * math.cos(q) + et_ * math.sin(q), (n - 0.5) * pi, n * pi)  # noqa: E731
check("標準9 極限 和 = (3+η)/(6(1+η))、η = 1 で 1/3、η → 0 で 1/2、η → ∞ で 1/6、η = 4 は数値の和でも", zero(s_eta - (3 + et) / (6 * (1 + et))) and s_eta.subs(et, 1) == sp.Rational(1, 3) and sp.limit(s_eta, et, 0) == sp.Rational(1, 2) and sp.limit(s_eta, et, sp.oo) == sp.Rational(1, 6) and close(sum(1 / rt(4.0, n) ** 2 for n in range(1, 2001)) + 1 / (pi**2 * 2000), 7 / 30, 1e-5))
check("標準9 確かめ x_2 = 4.913、x_3 = 7.979、0.243 + 0.041 + 0.016 = 0.300", shown(xn[1], "4.913") and shown(xn[2], "7.979") and [shown(1 / xn[i] ** 2, t) for i, t in enumerate(("0.243", "0.041", "0.016"))] == [True] * 3 and shown(sum(1 / q**2 for q in xn[:3]), "0.300"))
check("標準9 誤り1 対角成分の和の逆数 1/6", K.trace() == 6)
check("標準9 誤り2 x_n = nπ/2 とすると和は 2/3、G は 0〜L で長さ 2L の弦と同じ", zero(4 / sp.pi**2 * sp.pi**2 / 6 - sp.Rational(2, 3)) and close(G9(0.3, 0.7), 0.3 * (2 - 0.7) / 2))
check("標準9 誤り3 上下を取りちがえると 1/x_1² > 0.268 と < 0.239 で、x_1 < 1.94 と x_1 > 2.04 が食いちがう", 1 / math.sqrt(hi) < 1.94 and 1 / math.sqrt(lo) > 2.04)
check("標準9 もう一歩 ∫G(x,x,t)dx = Σe^{−D(nπ/L)²t}（t = 0.03、固有関数の和から）", close(quad(lambda s: 2 * sum(math.sin(n * pi * s) ** 2 * math.exp(-(n * pi) ** 2 * 0.03) for n in range(1, 30)), 0, 1), sum(math.exp(-(n * pi) ** 2 * 0.03) for n in range(1, 30))))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
