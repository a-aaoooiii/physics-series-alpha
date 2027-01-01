#!/usr/bin/env python3
"""問題集 第31巻「電磁気学の共変形式」標準1〜9 の検算（係 乙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・もう一歩・図の中の数値を、
解説の式をなぞらずに確かめる（ローレンツ変換を行列で実際に行う、微分を SymPy で行う、運動や波を数値で追う、乱数で抜き取る）。
使い方: python3 -B ja/problems/p31/checks/check_p31_hyojun.py   （各行が OK なら合格）"""
import itertools
import math
import warnings
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp

warnings.filterwarnings("ignore")  # 点電荷のそばを通る積分の警告（和が0になることは下で確かめる）
ok_all = True
rng = np.random.default_rng(31)
pi = math.pi
c = 3.0e8
mu0 = 4e-7 * pi
eps0 = 1 / (mu0 * c**2)
e, me = 1.6e-19, 9.1e-31
eta = np.diag([-1.0, 1, 1, 1])


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, tol=1e-9):
    return bool(np.allclose(np.asarray(a, float), np.asarray(b, float), atol=tol, rtol=tol))


def shown(val, txt):
    """原稿に書いた数 txt（"1.1e20" の形も可）が、丸める前の値 val を、その桁で四捨五入したものか。"""
    man, _, ex = txt.partition("e")
    d = Decimal(repr(float(val))) / (Decimal(10) ** int(ex or 0))
    return d.quantize(Decimal(man), rounding=ROUND_HALF_UP) == Decimal(man)


def gam(b):
    return 1 / math.sqrt(1 - b * b)


def boost(u):
    """速度 u（c=1、3成分）で動く系へのローレンツ変換"""
    u = np.asarray(u, float)
    b2 = u @ u
    L = np.eye(4)
    if b2 == 0:
        return L
    g = 1 / math.sqrt(1 - b2)
    L[0, 0] = g
    L[0, 1:] = L[1:, 0] = -g * u
    L[1:, 1:] += (g - 1) * np.outer(u, u) / b2
    return L


def Fup(E, B):
    """F^{μν}。E は E/c（単位は B と同じ）"""
    (Ex, Ey, Ez), (Bx, By, Bz) = E, B
    return np.array([[0, Ex, Ey, Ez], [-Ex, 0, Bz, -By], [-Ey, -Bz, 0, Bx], [-Ez, By, -Bx, 0]], float)


def EB(F):
    return np.array([F[0, 1], F[0, 2], F[0, 3]]), np.array([F[2, 3], F[3, 1], F[1, 2]])


def Tmn(F):
    """μ0 T^{μν}"""
    return F @ eta @ F.T - 0.25 * eta * np.sum(F * (eta @ F @ eta))


def perm_sign(p):
    if len(set(p)) < 4:
        return 0
    return (-1) ** sum(p[i] > p[j] for i in range(4) for j in range(i + 1, 4))


EPS = np.array([perm_sign(p) for p in itertools.product(range(4), repeat=4)]).reshape(4, 4, 4, 4)


def dual(F):
    return 0.5 * np.einsum("mnrs,rs->mn", EPS, eta @ F @ eta)


def zero(x):
    return sp.simplify(x) == 0


# ── 標準1　動く導体のオームの法則 ─────────────────────
ok1 = ok2 = ok3 = ok4 = True
for _ in range(50):
    E, B, u = rng.normal(size=3), rng.normal(size=3), rng.uniform(-0.55, 0.55, 3)
    s0, r0 = rng.uniform(0.2, 3, 2)
    g = 1 / math.sqrt(1 - u @ u)
    F, U = Fup(E, B), g * np.array([1, *u])
    J = r0 * U + s0 * F @ (eta @ U)
    L = boost(u)
    Er = EB(L @ F @ L.T)[0]
    ok1 &= close(L @ J, [r0, *(s0 * Er)])
    ok2 &= close(-(eta @ U) @ J, r0) and close(U @ eta @ F @ eta @ U, 0)
    ok3 &= close(J[0], g * (r0 + s0 * E @ u)) and close(J[1:], g * r0 * u + g * s0 * (E + np.cross(u, B)))
    w = 1e-4 * u
    gw = 1 / math.sqrt(1 - w @ w)
    Uw = gw * np.array([1, *w])
    Jw = r0 * Uw + s0 * F @ (eta @ Uw)
    ok4 &= np.max(abs(Jw[1:] - (Jw[0] * w + s0 * (E + np.cross(w, B))))) < 50 * (w @ w) * (1 + abs(E).max() + abs(B).max()) * (s0 + r0)
check("標準1(1) 導体の系へ変換すると (cρ0, σE') になる（乱数の場と速度 50 組）", ok1)
check("標準1(1) ρ0 = −U_μJ^μ/c²、F^{μν}U_μU_ν = 0", ok2)
check("標準1(2) cρ = γ(cρ0 + σE·u/c)、J = γρ0u + γσ(E + u×B)", ok3)
check("標準1(2) J ≈ ρu + σ(E + u×B) のずれは (u/c)² の大きさ", ok4)
check("標準1(3) uBd = 1.0 mV、E_y = uB = 0.050 V/m", close(0.50 * 0.10 * 0.020, 1.0e-3) and close(0.5 * 0.1, 0.05))
uxB = np.cross([1, 0, 0], [0, 0, 1])
check("標準1(3) u×B は −y の向き → E_y > 0 で、y = 0 の側（図の下）の電極が高い", close(uxB, [0, -1, 0]))
check("標準1(3) u/c は 10⁻⁹ くらい", 1e-9 < 0.5 / c < 3e-9)
sig, Ael, R = 5.0, 4e-4, 7.0
r = 0.02 / (sig * Ael)
I = sp.symbols("I")
sol = float(sp.solve(sp.Eq((0.05 - I / (sig * Ael)) * 0.02, I * R), I)[0])
check("標準1(4) I = uBd/(R+r)、IBdu = I²(R+r) = (uBd)²/(R+r)（σ と電極の面積を決めた数値例）", close(sol, 1e-3 / (R + r)) and close(sol * 0.1 * 0.02 * 0.5, sol**2 * (R + r)) and close(sol**2 * (R + r), 1e-6 / (R + r)))
check("標準1(4) 塩水の受ける力（−y の電流 × B）は −x の向き", close(np.cross([0, -1, 0], [0, 0, 1]), [-1, 0, 0]))
vq, fq = np.array([0.5, -0.03, 0]), np.cross([0.5, -0.03, 0], [0, 0, 0.1])  # 電荷1 C あたり。x が塩水の速さ、−y が電流の分
check("標準1(4) 磁場の力の仕事率は、流れの分が負、電流の分が正で、合計0", fq[0] * vq[0] < 0 < fq[1] * vq[1] and close(fq @ vq, 0))
F1 = Fup([0, 0.5e0 * 0.3, 0], [0, 0, 0.3])  # E_y = uB（u = 0.5c と大きくして確かめる）
check("標準1 数値：塩水と一緒に動く系では E'_y = 0", close(EB(boost([0.5, 0, 0]) @ F1 @ boost([0.5, 0, 0]).T)[0], 0))
Fr = Fup([0.7, 0, 0], [0, 0, 0])
check("標準1 誤り2 U_0 の符号を変えると、止まった導体で J = −σE", close((Fr @ np.array([1, 0, 0, 0]))[1], -0.7) and close((Fr @ np.array([-1, 0, 0, 0]))[1], 0.7))
check("標準1 誤り3 R = r なら、r を忘れた電流はちょうど2倍", close((1 / 1.0) / (1 / 2.0), 2))

# ── 標準2　光の4つの成分 ─────────────────────────
X = ct, x, y, z = sp.symbols("ct x y z", real=True)
sgn = (-1, 1, 1, 1)
k, om, b = sp.symbols("k omega_c b", positive=True)  # om は ω/c
aa = sp.symbols("a0:4", real=True)
dlo = lambda f, m: sp.diff(f, X[m])  # noqa: E731
dup = lambda f, m: sgn[m] * sp.diff(f, X[m])  # noqa: E731
box = lambda f: sum(sgn[m] * sp.diff(f, X[m], 2) for m in range(4))  # noqa: E731
xi = k * z - om * ct
A2 = [q * sp.cos(xi) for q in aa]
check("標準2(1) □A^μ = −k_νk^ν A^μ = (ω²/c² − k²)A^μ", all(zero(box(f) - (om**2 - k**2) * f) for f in A2))
div2 = sum(dlo(A2[m], m) for m in range(4)).subs(om, k)
check("標準2(1) ω = ck のとき ∂_μA^μ = −k(a³ − a⁰) sin ξ", zero(div2 + k * (aa[3] - aa[0]) * sp.sin(xi.subs(om, k))))
xk = xi.subs(om, k)
check("標準2(2) ∂^μχ = b k^μ cos ξ、k^μ = (k,0,0,k)", all(zero(dup(b * sp.sin(xk), m) - b * kk * sp.cos(xk)) for m, kk in enumerate((k, 0, 0, k))))
kup = np.array([1.0, 0, 0, 1])


def Fwave(a_, k_):
    return -(np.outer(k_, a_) - np.outer(a_, k_))


okk = True
A2k = [f.subs(om, k) for f in A2]
Fs = sp.Matrix(4, 4, lambda i, j: dup(A2k[j], i) - dup(A2k[i], j))
Fk = sp.Matrix(4, 4, lambda i, j: -((k, 0, 0, k)[i] * aa[j] - (k, 0, 0, k)[j] * aa[i]) * sp.sin(xk))
check("標準2(3) F^{μν} = −(k^μa^ν − k^νa^μ) sin ξ（微分と一致）", all(zero(Fs[i, j] - Fk[i, j]) for i in range(4) for j in range(4)))
for _ in range(20):
    a1, a2, a3 = rng.normal(size=3)
    av = np.array([a3, a1, a2, a3])
    F = Fwave(av, kup)
    okk &= close(F, Fwave(av + 1.7 * kup, kup)) and close(np.sum(F * (eta @ F @ eta)), 0) and close(np.sum((eta @ F @ eta) * dual(F)), 0)
    Ee, Bb = EB(F)
    okk &= close(Ee @ Bb, 0) and close(np.linalg.norm(Ee), np.linalg.norm(Bb)) and close(Ee[2], 0)
check("標準2(2)(3) b k^μ を足しても F は同じ、2つの不変量は0、E = cB、縦の成分なし", okk)
L6 = boost([0.6, 0, 0])
ap, kp = L6 @ np.array([0, 1.0, 0, 0]), L6 @ kup
check("標準2(4) a' = (−0.75, 1.25, 0, 0)a、k' = (1.25, −0.75, 0, 1)k、γ = 1.25", close(ap, [-0.75, 1.25, 0, 0]) and close(kp, [1.25, -0.75, 0, 1]) and close(gam(0.6), 1.25))
aq = ap + 0.60 * kp
check("標準2(4) bk = 0.60a で (0, 0.80, 0, 0.60)a、0.45a を引く", close(aq, [0, 0.8, 0, 0.6]) and close(0.6 * 0.75, 0.45))
check("標準2(4) 0.80×(−0.75)+0.60×1 = 0", close(aq[1:] @ kp[1:], 0))
Ep = EB(L6 @ Fwave(np.array([0, 1.0, 0, 0]), kup) @ L6.T)[0]
check("標準2(4) S′ の電場は、時間成分を消した a' の空間成分に平行で、進む向きに垂直", close(np.cross(Ep, aq[1:]), 0) and close(Ep @ kp[1:], 0))
Bq = EB(L6 @ Fwave(np.array([0, 1.0, 0, 0]), kup) @ L6.T)[1]
check("標準2(4) S′ の磁場は、進む向きにも、時間成分を消した a' の空間成分にも垂直", close(Bq @ kp[1:], 0) and close(Bq @ aq[1:], 0) and np.linalg.norm(Bq) > 0.5)
check("標準2 数値：a_μa^μ は消す前も後も a²", close(ap @ eta @ ap, 1) and close(aq @ eta @ aq, 1) and close(-0.75**2 + 1.25**2, 1))
check("標準2 誤り1 k_0 = +ω/c とすると k_νk^ν = ω²/c² + k² > 0、ゲージの条件は a⁰ = −a³", (om * om + k * k).is_positive and close(np.array([1, 0, 0, 1]) @ np.array([1, 0, 0, -1]), 0))
check("標準2 誤り3 1.25×(−0.75) ≈ −0.94", shown(1.25 * -0.75, "-0.94"))

# ── 標準3　E·B ─────────────────────────────────
fs = [sp.Function(f"f{i}")(*X) for i in range(4)]  # A^μ = (φ/c, A)
Alo = [-fs[0], *fs[1:]]
Fu = sp.Matrix(4, 4, lambda i, j: dup(fs[j], i) - dup(fs[i], j))
Fl = sp.Matrix(4, 4, lambda i, j: dlo(Alo[j], i) - dlo(Alo[i], j))
Fd = sp.Matrix(4, 4, lambda i, j: sum(sp.Rational(int(EPS[i, j, p, q]), 2) * Fl[p, q] for p in range(4) for q in range(4) if EPS[i, j, p, q]))
FF = sp.expand(sum(Fl[i, j] * Fd[i, j] for i in range(4) for j in range(4)))
G = [2 * sum(Alo[n] * Fd[m, n] for n in range(4)) for m in range(4)]
Es, Bs = [Fu[0, i] for i in (1, 2, 3)], [Fu[2, 3], Fu[3, 1], Fu[1, 2]]
EdB = sum(p * q for p, q in zip(Es, Bs))
check("標準3 問題文 F̃^{01} = B_x、F̃^{12} = −E_z/c、F̃^{31} = −E_y/c、F F̃ = −(4/c)E·B", zero(Fd[0, 1] - Bs[0]) and zero(Fd[1, 2] + Es[2]) and zero(Fd[3, 1] + Es[1]) and sp.expand(FF + 4 * EdB) == 0)
check("標準3(1) F_{μν}F̃^{μν} = ∂_μ(2A_νF̃^{μν})", sp.expand(FF - sum(dlo(G[m], m) for m in range(4)).doit()) == 0)
Av = fs[1:]
cr = lambda p, q: [p[1] * q[2] - p[2] * q[1], p[2] * q[0] - p[0] * q[2], p[0] * q[1] - p[1] * q[0]]  # noqa: E731
ExA = cr(Es, Av)
AB = sum(p * q for p, q in zip(Av, Bs))
check("標準3(2) G⁰ = 2A·B、G = (2/c)(φB + E×A)", sp.expand(G[0] - 2 * AB) == 0 and all(sp.expand(G[i + 1] - 2 * (fs[0] * Bs[i] + ExA[i])) == 0 for i in range(3)))
rhs = -sp.Rational(1, 2) * (sp.diff(AB, ct) + sum(sp.diff(fs[0] * Bs[i] + ExA[i], X[i + 1]) for i in range(3)))
check("標準3(2) E·B = −½[∂(A·B)/∂t + div(φB + E×A)]", sp.expand(EdB - rhs.doit()) == 0)
st3 = [sp.Function(f"g{i}")(x, y, z) for i in range(4)]
Bst = [sp.diff(st3[3], y) - sp.diff(st3[2], z), sp.diff(st3[1], z) - sp.diff(st3[3], x), sp.diff(st3[2], x) - sp.diff(st3[1], y)]
check("標準3(2) φ と A が時間によらなければ E·B = −div(φB)", sp.expand(sum(-sp.diff(st3[0], q) * Bst[i] + sp.diff(st3[0] * Bst[i], q) for i, q in enumerate((x, y, z)))) == 0)
# (3) 微分を文字とみて ∂(F F̃)/∂(∂_μA_ν) = 4F̃^{μν}
D = sp.Matrix(4, 4, lambda i, j: sp.Symbol(f"d{i}{j}"))
FlD = D - D.T
FdD = sp.Matrix(4, 4, lambda i, j: sum(sp.Rational(int(EPS[i, j, p, q]), 2) * FlD[p, q] for p in range(4) for q in range(4) if EPS[i, j, p, q]))
FFD = sp.expand(sum(FlD[i, j] * FdD[i, j] for i in range(4) for j in range(4)))
check("標準3(3) ∂(F F̃)/∂(∂_μA_ν) = 4F̃^{μν}", all(sp.expand(sp.diff(FFD, D[i, j]) - 4 * FdD[i, j]) == 0 for i in range(4) for j in range(4)))
check("標準3(3) 増える項 ∂_μF̃^{μν} = 0（ポテンシャルから自動的に）", all(sp.expand(sum(dlo(Fd[m, n], m) for m in range(4)).doit()) == 0 for n in range(4)))
# (4) 図2 の配置（球の半径 0.75、電荷 ±1.6）で積分
ha, hh = 0.75, 1.6


def E3(s, zz):
    r1, r2 = ((zz - hh) ** 2 + s * s) ** 1.5, ((zz + hh) ** 2 + s * s) ** 1.5
    return s / r1 - s / r2, (zz - hh) / r1 - (zz + hh) / r2


def EB3(s, zz):
    es, ez = E3(s, zz)
    rr = math.hypot(s, zz)
    if rr < ha:
        return 2 * ez
    kk = (ha / rr) ** 3
    return es * 3 * s * zz / rr**2 * kk + ez * (3 * zz * zz / rr**2 - 1) * kk


def shell(rr):
    return 2 * pi * rr * rr * quad(lambda q: EB3(rr * math.sqrt(1 - q * q), rr * q), -1, 1, limit=300)[0]


inn = quad(shell, 0, ha - 1e-9, limit=200)[0]
out = quad(shell, ha + 1e-9, hh - 1e-5, limit=300)[0] + quad(shell, hh + 1e-5, 300, limit=300)[0]
check("標準3(4) 磁石の中は負、外の合計は正で、全空間の和は0", inn < 0 < out and abs(inn + out) < 3e-3 * abs(inn))
check("標準3(4) 図2 の符号：中心・軸の近く（電荷の内側）は負、真横と、電荷の外側は正", EB3(0, 0) < 0 and EB3(0.01, 1.1) < 0 and EB3(1.7, 0) > 0 and EB3(0.02, 2.1) > 0 and EB3(0.02, -2.1) > 0 and EB3(0.42, 2.08) > 0 and EB3(0.42, -2.08) > 0)
check("標準3(4) 真横では E も B も下向き、+q の上と −q の下ではどちらも上向き", E3(1.7, 0)[1] < 0 and E3(0.01, 2.1)[1] > 0 and E3(0.01, -2.1)[1] > 0 and E3(0, 0)[1] < 0)
R3 = np.array([1e2, 1e3])
flux = [abs(2 * pi * RR**2 * quad(lambda q: (1 / RR / math.sqrt(1 - 2 * hh / RR * q + (hh / RR) ** 2) - 1 / RR / math.sqrt(1 + 2 * hh / RR * q + (hh / RR) ** 2)) * 2 * q * (ha / RR) ** 3, -1, 1)[0]) for RR in R3]
check("標準3(4) 遠くの球面の φB の流束は 1/r³ に比例して小さくなる", abs(math.log10(flux[0] / flux[1]) - 3) < 0.01)
E0, B0, t = sp.symbols("E B t", positive=True)


def id3(phi, A):
    Ev = [-sp.diff(phi, q) - sp.diff(A[i], t) for i, q in enumerate((x, y, z))]
    Bv = [sp.diff(A[2], y) - sp.diff(A[1], z), sp.diff(A[0], z) - sp.diff(A[2], x), sp.diff(A[1], x) - sp.diff(A[0], y)]
    exa = cr(Ev, A)
    return Ev, Bv, sum(p * q for p, q in zip(A, Bv)), sum(sp.diff(phi * Bv[i], q) for i, q in enumerate((x, y, z))), sum(sp.diff(exa[i], q) for i, q in enumerate((x, y, z)))


Ev, Bv, ab, dpb, dea = id3(sp.Integer(0), [-B0 * y / 2, B0 * x / 2, -E0 * t])
check("標準3 数値：φ=0 のゲージで A·B = −EBt、div(E×A) = −EB、右辺 = EB", Ev == [0, 0, E0] and Bv == [0, 0, B0] and zero(ab + E0 * B0 * t) and zero(dea + E0 * B0) and zero(-(sp.diff(ab, t) + dpb + dea) / 2 - E0 * B0))
check("標準3 数値：φ=0、A_z=−Et では、場は時間によらないのに −div(φB) = 0 で、E·B = EB と合わない", zero(dpb) and all(sp.diff(q, t) == 0 for q in Ev + Bv) and not zero(sum(p * q for p, q in zip(Ev, Bv))))
Ev, Bv, ab, dpb, dea = id3(-E0 * z, [-B0 * y / 2, B0 * x / 2, sp.Integer(0)])
check("標準3 誤り1 φB の符号を逆にすると −½(EB − EB) = 0", zero(-dpb - E0 * B0) and zero(dea + E0 * B0) and zero(-(-dpb + dea) / 2) and zero(-(dpb + dea) / 2 - E0 * B0))

# ── 標準4　つぶれた電場を並べる ───────────────────────
for be in (0.3, 0.8, 0.99):
    g = gam(be)
    f4 = lambda q: g / (4 * pi) / (g * g * q * q + 1) ** 1.5  # noqa: E731,B023
    tot = 2 * quad(f4, 0, 1, limit=200)[0] + 2 * quad(f4, 1, np.inf)[0]
    half = 2 * quad(f4, 0, 1 / (math.sqrt(3) * g))[0]
    check(f"標準4(1)(2) β = {be}：和は λ/(2πε0s)、両側 s/(√3γ) の部分がその半分", close(tot, 1 / (2 * pi), 1e-8) and close(half, tot / 2, 1e-8))
check("標準4(1) ∫dX/(γ²X²+s²)^{3/2} = 2/(γs²)", close(quad(lambda q: (4 * q * q + 9) ** -1.5, -np.inf, np.inf)[0], 2 / (2 * 9)))
dsum = lambda h_, g_, off: h_ * g_ / 2 * np.sum((g_**2 * ((np.arange(-200000, 200001) + off) * h_) ** 2 + 1) ** -1.5)  # noqa: E731  粒をばらばらに足した和 ÷ (λ/2πε0s)、s = 1
check("標準4 極限：間隔が s/γ よりずっと短ければ、ばらばらに足しても1。間隔 s/20 でも γ = 100 では1からずれる", all(close(dsum(0.05, 5 / 3, o), 1, 1e-6) and close(dsum(0.001, 100, o), 1, 1e-6) for o in (0, 0.5)) and abs(dsum(0.05, 100, 0) - 1) > 0.5 and abs(dsum(0.05, 100, 0.5) - 1) > 0.5)
check("標準4(2) 0.58s、β = 0.80（γ = 5/3）で 0.35s", shown(1 / math.sqrt(3), "0.58") and close(gam(0.8), 5 / 3) and shown(0.6 / math.sqrt(3), "0.35"))
nh = lambda half: sum(abs((q + 0.5) * 0.23094) < half for q in range(-8, 8))  # noqa: E731
check("標準4 図2 効いている粒は 10個と 6個", nh(2 / math.sqrt(3)) == 10 and nh(2 / math.sqrt(3) * 0.6) == 6)
check("標準4(3) 近似の式を足しても B = μ0λV/(2πs)", close(quad(lambda q: 1 / (4 * pi) / (q * q + 1) ** 1.5, -np.inf, np.inf)[0], 1 / (2 * pi)))
rat = lambda q, g: g * (q * q + 1) ** 1.5 / (g * g * q * q + 1) ** 1.5  # noqa: E731
check("標準4(3) 本当の磁場は、近似の真下で γ 倍、遠くで 1/γ² 倍", close(rat(0, 5 / 3), 5 / 3) and close(rat(1e5, 5 / 3), 0.36, 1e-6))
g4 = gam(0.8)
check("標準4(4) 電子の系：J の変換から、電子の線密度は 1/γ 倍（間隔 γd）、陽イオンは γ 倍（間隔 d/γ）", close((boost([0.8, 0, 0]) @ [-1, -0.8, 0, 0])[0], -1 / g4) and close((boost([0.8, 0, 0]) @ [1, 0, 0, 0])[0], g4))
check("標準4 もう一歩 γ − 1/γ = γβ²（正）", all(close(gam(q) - 1 / gam(q), gam(q) * q * q) for q in (0.1, 0.5, 0.9)))
check("標準4 数値：S′ の線密度 λ/γ の電場を変換すると λ/(2πs) に戻る", close(EB(boost([-0.8, 0, 0]) @ Fup([0, 1 / g4, 0], [0, 0, 0]) @ boost([-0.8, 0, 0]).T)[0], [0, 1, 0]))

# ── 標準5　流れが止まる系 ─────────────────────────
ok = oki = okp = True
for _ in range(100):
    p, q = rng.normal(size=2), rng.normal(size=2)
    if p[0] * q[1] - p[1] * q[0] < 0:
        q = -q
    F = Fup([0, *p], [0, *q])
    T = Tmn(F)
    ok &= close(T[1, 1], T[0, 0]) and close(T[0, 1], p[0] * q[1] - p[1] * q[0])
    r5 = T[0, 1] / T[0, 0]
    be = (1 - math.sqrt(1 - r5 * r5)) / r5
    L = boost([be, 0, 0])
    Tp = Tmn(L @ F @ L.T)
    Ee, Bb = EB(L @ F @ L.T)
    ok &= close(2 * be / (1 + be * be), r5) and close(Tp[0, 1:], 0, 1e-7)
    okp &= close(np.cross(Ee, Bb), 0, 1e-7) and close(Tp[0, 0], math.sqrt(T[0, 0] ** 2 - T[0, 1] ** 2), 1e-7)
    P, Q = rng.normal(size=3), rng.normal(size=3)
    TT = Tmn(Fup(P, Q))
    oki &= close(TT[0, 0] ** 2 - TT[0, 1:] @ TT[0, 1:], ((Q @ Q - P @ P) ** 2 + 4 * (P @ Q) ** 2) / 4, 1e-8)
check("標準5(1) T^{11} = u、条件 2β/(1+β²) = S/(cu) の β で流れが3成分とも0（乱数 100 組）", ok)
check("標準5(2) u² − S²/c² の式（どんな場でも）", oki)
check("標準5(2) その系で E' ∥ B'、u' = √(u² − S²/c²)", okp)
F5 = Fup([0, 1, 0], [0, 0.6, 0.8])
T5 = Tmn(F5)
L5 = boost([0.5, 0, 0])
E5, B5 = EB(L5 @ F5 @ L5.T)
g5 = gam(0.5)
check("標準5(3) S/(cu) = 0.80、β の2次方程式 2β²−5β+2 = 0 の解は 0.5 と 2", close(T5[0, 1] / T5[0, 0], 0.8) and close(sorted(np.roots([2, -5, 2])), [0.5, 2]))
check("標準5(3) E'/c = B' = γB0(0, 0.60, 0.30)、γ ≈ 1.15、0.69 と 0.35、27°", close(E5, g5 * np.array([0, 0.6, 0.3])) and close(B5, E5) and shown(g5, "1.15") and shown(0.6 * g5, "0.69") and shown(0.3 * g5, "0.35") and shown(math.degrees(math.atan(0.5)), "27"))
check("標準5(3) E' ≈ (2.1, 1.0)×10⁴ V/m、B' ≈ (6.9, 3.5)×10⁻⁵ T、cB0 = 3.0×10⁴ V/m", shown(E5[1] * 3e4, "2.1e4") and shown(E5[2] * 3e4, "1.0e4") and shown(B5[1] * 1e-4, "6.9e-5") and shown(B5[2] * 1e-4, "3.5e-5"))
u5 = 1e-8 / mu0
check("標準5(3) u ≈ 8.0×10⁻³、u' = 0.60u ≈ 4.8×10⁻³ J/m³", shown(u5, "8.0e-3") and shown(0.6 * u5, "4.8e-3") and close(Tmn(L5 @ F5 @ L5.T)[0, 0] / T5[0, 0], 0.6))
check("標準5(4) 0.50c と 0.50c の合成は 0.80c、平面電磁波は β = 1", close(1 / 1.25, 0.8) and close(np.roots([1, -2, 1]).real, [1, 1], 1e-6))
check("標準5 数値：γ²×0.45 = 0.60、E'·B' = 0.60cB0² = E·B", close(g5**2 * 0.45, 0.6) and close(E5 @ B5, 0.6) and close(F5[0, 2] * 0.6, 0.6))
check("標準5 極限：S ≪ cu で β ≈ S/(2cu)", abs((1 - math.sqrt(1 - 1e-6)) / 1e-3 / 5e-4 - 1) < 1e-5)
T8 = Tmn(boost([0.8, 0, 0]) @ F5 @ boost([0.8, 0, 0]).T)
check("標準5 誤り1 β = 0.80 では流れが −0.80u（かっこの中 −0.288u、γ² = 25/9）", close(T8[0, 1] / T5[0, 0], -0.8) and close(1.64 * 0.8 - 1.6, -0.288) and close(gam(0.8) ** 2, 25 / 9))
check("標準5 誤り2 β/(1+β²) は 1/2 をこえない", max(q / (1 + q * q) for q in np.linspace(0, 5, 5001)) <= 0.5)
check("標準5 誤り3 E'_z の符号を逆にすると E'·B' = 0.36cB0²", close(g5**2 * (0.36 - 0.09), 0.36))

# ── 標準6　磁場は、回る台と同じ ──────────────────────
m, qq, Bz, w0, rr, rd, Td, Omg = sp.symbols("m q B omega0 r rd Td Omega", real=True)
L6s = m / 2 * (rd**2 + rr**2 * (Td + Omg) ** 2) + qq * Bz * rr**2 * (Td + Omg) / 2 - m * w0**2 * rr**2 / 2
check("標準6(1) Θ̇ でまとめた形", zero(L6s - (m / 2 * (rd**2 + rr**2 * Td**2) + (m * Omg + qq * Bz / 2) * rr**2 * Td + (m * Omg**2 + qq * Bz * Omg - m * w0**2) * rr**2 / 2)))
check("標準6(1) Ω = −qB/(2m) で、磁場のない ω'² = ω0² + Ω² のばね", zero(L6s.subs(Bz, -2 * m * Omg / qq) - (m / 2 * (rd**2 + rr**2 * Td**2) - m * (w0**2 + Omg**2) * rr**2 / 2)))
Om6, wp = -0.10, math.sqrt(1.01)
f6 = lambda tt, Y: [Y[2], Y[3], -Y[0] + 0.2 * Y[3], -Y[1] - 0.2 * Y[2]]  # noqa: E731  q>0, B>0：m a = −mω0²r + q v×B、qB/m = 0.2
s6 = solve_ivp(f6, (0, 17), [1, 0, 0, 0], rtol=1e-11, atol=1e-13, dense_output=True)
tt = np.linspace(0, 5 * pi / wp, 4001)
Y = s6.sol(tt)
zz = (np.cos(wp * tt) + 1j * 0.10 / wp * np.sin(wp * tt)) * np.exp(1j * Om6 * tt)
check("標準6(2) 運動方程式を数値で追った道すじが、図1(b) の式（楕円 × 回転）と一致", np.max(abs(Y[0] + 1j * Y[1] - zz)) < 1e-7)
rad = np.hypot(Y[0], Y[1])
check("標準6(2) いちばん近い距離は a|Ω|/ω' ≈ 0.0995a ≈ 0.10a、近くを通るのは5回", close(rad.min(), 0.1 / wp, 1e-5) and shown(0.1 / wp, "0.0995") and sum((rad[1:-1] < rad[:-2]) & (rad[1:-1] <= rad[2:])) == 5)
check("標準6(2) r = a にもどった瞬間（1〜5）の速さは0、向きは 18° ずつ時計回り", all(np.hypot(*s6.sol(n * pi / wp)[2:]) < 1e-8 for n in range(1, 6)) and shown(180 * 0.1 / wp, "18") and close(np.angle(-zz[800]) * 180 / pi, -180 * 0.1 / wp, 1e-3) and shown(wp, "1.005"))
check("標準6(3) θ̇ = ω' − |Ω| と −(ω' + |Ω|) が円運動の条件 −θ̇² = −ω0² + (qB/m)θ̇ を満たす", all(abs(-(q**2) + 1 - 0.2 * q) < 1e-12 for q in (wp - 0.1, -(wp + 0.1))))
O6 = e * 1.0 / (2 * me)
df = O6 / (2 * pi)
check("標準6(3) |Ω| ≈ 8.8×10¹⁰ rad/s、ずれ ≈ 1.4×10¹⁰ Hz、比 2.8×10⁻⁵、0.017 nm", shown(O6, "8.8e10") and shown(df, "1.4e10") and close(c / 600e-9, 5.0e14) and shown(df / 5e14, "2.8e-5") and shown(600 * df / 5e14, "0.017"))
check("標準6(3) Ω²/(2ω0²) は 10⁻¹⁰ くらい", 1e-10 < (df / 5e14) ** 2 / 2 < 1e-9)
check("標準6 極限：ω0 → 0 で角振動数は qB/m と 0", close(0.1 + 0.1, 0.2) and close(0.1 - 0.1, 0))
pth = (Y[0] * Y[3] - Y[1] * Y[2]) + 0.1 * rad**2
check("標準6 数値：r²θ̇ + qBr²/(2m) は一定で |Ω|a²", close(pth, 0.1, 1e-8))
check("標準6 誤り1 ずれは2倍の 2.8×10¹⁰ Hz、1次の項 mΩ + qB/2 = −qB/2 が残る", shown(2 * df, "2.8e10") and close(-0.2 + 0.1, -0.1))

# ── 標準7　曲げにくい弦 ─────────────────────────
xx, ti, S, rho, K, A7, k7, l7 = sp.symbols("x t S rho K A k ell", positive=True)
n7 = sp.symbols("n", integer=True, positive=True)
uf, et = sp.Function("u")(xx, ti), sp.Function("eta")(xx, ti)
Lag = lambda f: rho * f.diff(ti) ** 2 / 2 - S * f.diff(xx) ** 2 / 2 - K * f.diff(xx, 2) ** 2 / 2  # noqa: E731
ep = sp.symbols("ep")
var = sp.diff(Lag(uf + ep * et), ep).subs(ep, 0).doit()
eom = rho * uf.diff(ti, 2) - S * uf.diff(xx, 2) + K * uf.diff(xx, 4)
bx = -S * uf.diff(xx) * et - K * uf.diff(xx, 2) * et.diff(xx) + K * uf.diff(xx, 3) * et
bt = rho * uf.diff(ti) * et
check("標準7(1) 作用の変化 = −(運動方程式)η + 端の項の微分（端の項は M η_x − M_x η、M = −Ku_xx）", zero(sp.expand(var - (-eom * et + sp.diff(bx, xx) + sp.diff(bt, ti)))))
w2 = (S * k7**2 + K * k7**4) / rho
check("標準7(2) ω² = (Sk²+Kk⁴)/ρ が運動方程式を満たす", zero(eom.subs(uf, sp.cos(k7 * xx - sp.sqrt(w2) * ti)).doit()))
vg, vp = sp.diff(sp.sqrt(w2), k7), sp.sqrt(w2) / k7
check("標準7(2) 群速度 (Sk+2Kk³)/(ρω)、比 (S+2Kk²)/(S+Kk²)", zero(vg - (S * k7 + 2 * K * k7**3) / (rho * sp.sqrt(w2))) and zero(vg / vp - (S + 2 * K * k7**2) / (S + K * k7**2)))
um = sp.sin(n7 * sp.pi * xx / l7)
bb = sp.pi**2 * K / (S * l7**2)
fn = n7 / (2 * l7) * sp.sqrt(S / rho) * sp.sqrt(1 + bb * n7**2)
check("標準7(3) f_n の式、端で u = u_xx = 0", zero(eom.subs(uf, um * sp.cos(2 * sp.pi * fn * ti)).doit()) and all(zero(um.diff(xx, d).subs(xx, q)) for d in (0, 2) for q in (0, l7)))
b7 = 4e-4
r7 = lambda q: math.sqrt((1 + b7 * q * q) / (1 + b7))  # noqa: E731
check("標準7(4) f_10/(10f_1) = 1.0196、2.0%、近似 (1.020)/(1.0002) ≈ 1.020", shown(r7(10), "1.0196") and shown((r7(10) - 1) * 100, "2.0") and shown(1.02 / 1.0002, "1.020"))
check("標準7 数値：5番目は約 0.5%", shown((r7(5) - 1) * 100, "0.5") and close(b7 * 25, 0.01))
check("標準7 極限：S → 0 で群速度は位相速度の2倍", zero(sp.limit(vg / vp, S, 0) - 2))
check("標準7 誤り1 符号を逆にすると 2.0% 低い", shown((1 - math.sqrt(0.96 / 0.9996)) * 100, "2.0"))
check("標準7 誤り3 f_1 と f_* の差は 0.02%、10f_* と比べても 2.0%、b = 0.1 では違いが見える", shown((math.sqrt(1.0004) - 1) * 100, "0.02") and shown((math.sqrt(1.04) - 1) * 100, "2.0") and math.sqrt(11) / math.sqrt(11 / 1.1) > 1.04)

# ── 標準8　弦の上を走る力 ────────────────────────
S8, r8, k8, F8 = 1.0e4, 1.0, 1.0e2, 100.0
v8, rt = math.sqrt(S8 / r8), math.sqrt(S8 * k8)
check("標準8(1)(2) v = 100 m/s、√(Sκ) = 1.0×10³ N/m、1/μ = 10 m、高さ 5.0 cm", close(v8, 100) and close(rt, 1e3) and close(math.sqrt(S8 / k8), 10) and close(F8 / (2 * rt), 0.05))
G8 = gam(0.8)
check("標準8(2) V = 80 m/s：Γ = 5/3、8.3 cm、6.0 m", close(G8, 5 / 3) and shown(G8 * 5, "8.3") and close(10 / G8, 6))
Xs, Vs = sp.symbols("X V", positive=True)
F0s, kap = sp.symbols("F0 kappa", positive=True)
vs = sp.sqrt(S / rho)
Gs = 1 / sp.sqrt(1 - Vs**2 / vs**2)
Us = Gs * F0s / (2 * sp.sqrt(S * kap)) * sp.exp(-Gs * sp.sqrt(kap / S) * Xs)
num = {S: 1e4, rho: 1, kap: 100, F0s: 100, Vs: 80, Xs: 3.7}
check("標準8(2) 力のほかで (S−ρV²)U'' = κU、力の点で (S−ρV²)·2U'(0+) = −F0", abs(((S - rho * Vs**2) * Us.diff(Xs, 2) - kap * Us).subs(num).evalf()) < 1e-9 and abs(((S - rho * Vs**2) * 2 * Us.diff(Xs) + F0s).subs({**num, Xs: 0}).evalf()) < 1e-9)
for V, h, w in ((0, 0.05, 10), (80, 0.25 / 3, 6)):
    check(f"標準8 数値：V = {V} で床の力の合計 κ×高さ×距離×2 = 100 N", close(k8 * h * w * 2, 100) and close(k8 * 2 * quad(lambda q: h * math.exp(-q / w), 0, np.inf)[0], 100, 1e-7))  # noqa: B023
kk = math.sqrt(k8 / (r8 * (125**2 - v8**2)))
check("標準8(3) V² − v² = 75²、k = 10/75 ≈ 0.13 /m、波長 47 m、分散関係と合う", close(125**2 - 100**2, 75**2) and close(kk, 10 / 75) and shown(kk, "0.13") and shown(2 * pi / kk, "47") and close((125 * kk) ** 2, v8**2 * kk**2 + k8 / r8))
wg = lambda q: math.sqrt(v8**2 * q * q + 100)  # noqa: E731
check("標準8(3) 群速度 = v²/V = 80 m/s（数値で微分）", abs((wg(kk + 1e-5) - wg(kk - 1e-5)) / 2e-5 - 80) < 1e-4 and close(1e4 / 125, 80))
check("標準8 図3 振幅は F0/√(κρ(V²−v²)) ≈ 13 cm（傾きの跳びから）", shown(F8 / math.sqrt(k8 * r8 * 75**2) * 100, "13") and close(F8 / (r8 * 75**2) / kk, F8 / math.sqrt(k8 * r8 * 75**2)))
# 力を t = 0 から走らせて、弦の運動方程式を差分で解く（125 m/s）。前は動かず、後ろに波が残る
dx, dt = 0.25, 0.002
xg = np.arange(-300, 900, dx)
u0 = u1 = np.zeros_like(xg)
nst = int(4.0 / dt)
for it in range(nst):
    xf = 125 * it * dt
    frc = F8 * np.exp(-((xg - xf) ** 2) / (2 * 1.0**2)) / math.sqrt(2 * pi)
    lap = np.zeros_like(xg)
    lap[1:-1] = (u1[2:] - 2 * u1[1:-1] + u1[:-2]) / dx**2
    u0, u1 = u1, 2 * u1 - u0 + dt * dt * (S8 * lap - k8 * u1 + frc) / r8
xf = 125 * nst * dt
back = u1[(xg > xf - 110) & (xg < xf - 5)]
check("標準8(3) 弦を数値で動かすと、力の前（10 m 以上先）は静か、後ろに振幅 約 13 cm の波", np.max(abs(u1[xg > xf + 10])) < 0.003 and abs(np.max(abs(back)) - 0.1333) < 0.012)
xb = xg[(xg > xf - 110) & (xg < xf - 5)]
zc = xb[:-1][np.sign(back[:-1]) != np.sign(back[1:])]
check("標準8(3) その波の、0になる点の間隔は半波長 23.6 m", len(zc) >= 3 and abs(np.mean(np.diff(zc)) - pi / kk) < 1.5)
q8, gq, sq, Vq, cq = sp.symbols("q gamma s V c", positive=True)
gq = 1 / sp.sqrt(1 - Vq**2 / cq**2)
yq = sp.symbols("y", real=True)
phi8 = gq / sp.sqrt(gq**2 * (xx - Vq * ti) ** 2 + yq**2 + sq**2)  # 軸からの距離の2乗を y² + s² とみる
box8 = sp.diff(phi8, xx, 2) + sp.diff(phi8, yq, 2) + sp.diff(phi8, sq, 2) - sp.diff(phi8, ti, 2) / cq**2
check("標準8(4) 点電荷：止まった形で x → γ(x−Vt)、全体を γ 倍した式が、電荷の外で波動方程式を満たす", abs(box8.subs({xx: sp.Rational(7, 10), ti: sp.Rational(3, 10), yq: sp.Rational(2, 5), sq: sp.Rational(9, 10), Vq: sp.Rational(3, 5), cq: 1}).evalf(30)) < 1e-20)
check("標準8 誤り1 3.0 cm、床の力は 36 N", close(5 / G8, 3) and close(k8 * 0.03 * 2 * 6, 36))
check("標準8 誤り3 V²/(2c²) ≈ 4×10⁻¹⁴", shown(80**2 / (2 * c * c), "4e-14"))

# ── 標準9　時空の市松模様 ────────────────────────
ph, ps = sp.symbols("phi psi", real=True)  # kx と ωt
a9, b9 = sp.cos(ph - ps), sp.cos(ph + ps)
check("標準9(1) 1つずつの波は、電場 y・磁場 z で +x と −x に進む（E×B の向き）", np.cross([0, 1, 0], [0, 0, 1])[0] == 1 and np.cross([0, 1, 0], [0, 0, -1])[0] == -1)
check("標準9(1) E² − c²B² = 4ab", zero(sp.expand((a9 + b9) ** 2 - (a9 - b9) ** 2 - 4 * a9 * b9)))
okl = all(abs(math.cos(2 * pi * (X_ - T_))) < 1e-12 for n in range(-2, 3) for T_ in (0.13, 0.4) for X_ in [T_ + 0.25 + 0.5 * n]) and all(abs(math.cos(2 * pi * (X_ + T_))) < 1e-12 for n in range(-2, 3) for T_ in (0.13, 0.4) for X_ in [-T_ + 0.25 + 0.5 * n])
check("標準9(2) a = 0 は x − ct = λ/4 + nλ/2、b = 0 は x + ct = λ/4 + nλ/2", okl)
sgE = lambda X_, T_: math.cos(2 * pi * (X_ - T_)) * math.cos(2 * pi * (X_ + T_))  # noqa: E731
check("標準9 図1 電場が勝つ中心 (mλ/2, nλ/2)、磁場が勝つ中心 (λ/4+mλ/2, λ/4+nλ/2)、半分の対角線 λ/4", all(sgE(p / 2, q / 2) > 0.99 for p in range(3) for q in range(3)) and all(sgE(0.25 + p / 2, 0.25 + q / 2) < -0.99 for p in range(2) for q in range(2)) and all(sgE(0.5 + 0.24 * math.cos(w), 0.5) > 0 for w in (0, pi)) and sgE(0.5 + 0.26, 0.5) < 1e-1)
S9 = lambda X_, T_: math.cos(2 * pi * (X_ - T_)) ** 2 - math.cos(2 * pi * (X_ + T_)) ** 2  # noqa: E731
check("標準9 図1 矢印の向き：ます目 (i, j) で (−1)^{i+j}、目盛りの線の上で流れは0", all((S9((i + 0.5) / 4, (j + 0.5) / 4) > 0) == ((i + j) % 2 == 0) for i in range(4) for j in range(4)) and all(abs(S9(i / 4, 0.17)) < 1e-12 and abs(S9(0.17, i / 4)) < 1e-12 for i in range(5)))
check("標準9(2) 2.45 GHz：λ/4 ≈ 3.1 cm、T/4 ≈ 0.10 ns、λ/2 ≈ 6.1 cm", shown(c / 2.45e9 / 4 * 100, "3.1") and shown(1e9 / 2.45e9 / 4, "0.10") and shown(1 / 2.45e9 / 4, "1.0e-10") and shown(c / 2.45e9 / 2 * 100, "6.1"))
check("標準9(2) t = 0 で磁場、t = T/4 で電場がどこでも0", zero(a9.subs(ps, 0) - b9.subs(ps, 0)) and zero(a9.subs(ps, sp.pi / 2) + b9.subs(ps, sp.pi / 2)))
F9 = Fup([0, 0.7 - 0.3, 0], [0, 0, 0.7 + 0.3])
check("標準9(3) u = ε0(a² + b²)、S = ε0c(a² − b²)（a = 0.7, b = −0.3 で T^{μν} と一致）", close(Tmn(F9)[0, 0], 0.49 + 0.09) and close(Tmn(F9)[0, 1], 0.49 - 0.09))
check("標準9(3) ∂u/∂t + ∂S/∂x = 0", zero(sp.expand_trig(sp.diff(a9**2 + b9**2, ps) + sp.diff(a9**2 - b9**2, ph))))
okd = True
for _ in range(30):
    a_, b_, be = rng.normal(), rng.normal(), rng.uniform(-0.95, 0.95)
    D9 = math.sqrt((1 - be) / (1 + be))
    Ee, Bb = EB(boost([be, 0, 0]) @ Fup([0, a_ + b_, 0], [0, 0, a_ - b_]) @ boost([be, 0, 0]).T)
    okd &= close(Ee, [0, D9 * a_ + b_ / D9, 0], 1e-7) and close(Bb, [0, 0, D9 * a_ - b_ / D9], 1e-7) and close(gam(be) * (1 + be), 1 / D9, 1e-7)
check("標準9(4) a' = Da、b' = b/D、γ(1−β) = D、γ(1+β) = 1/D（乱数 30 組）", okd)
aP, bP = math.cos(0), math.cos(pi / 3)
Ee, Bb = EB(boost([1 / 3, 0, 0]) @ Fup([0, aP + bP, 0], [0, 0, aP - bP]) @ boost([1 / 3, 0, 0]).T)
check("標準9(4) P：a = E0、b = 0.50E0、c/3 で動く人には磁場0・流れ0、電場 √2E0 ≈ 1.4E0", close(bP, 0.5) and close(Bb, 0) and close(Ee[1], math.sqrt(2)) and shown(math.sqrt(2), "1.4"))
check("標準9 数値：E = 1.5E0、cB = 0.50E0、2乗の差 2E0²、c²B/E = c/3", close(aP + bP, 1.5) and close(aP - bP, 0.5) and close(2.25 - 0.25, 2) and close(0.5 / 1.5, 1 / 3))
check("標準9 図1 の点 P は電場が勝つひし形の中", sgE(1 / 12, 1 / 12) > 0)
check("標準9 誤り2 電場が勝つ部分で磁場が0なのは x = nλ/2 か t = nT/2 の線の上だけ", all(abs(math.sin(2 * pi * p) * math.sin(2 * pi * q)) < 1e-12 for p, q in ((0, 0.1), (0.5, 0.45), (0.1, 0))) and abs(math.sin(pi / 6) ** 2) > 0.1)

raise SystemExit(0 if ok_all else 1)
