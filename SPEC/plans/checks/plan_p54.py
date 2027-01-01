"""問題集 第54巻（/tmp/plans/p54.md）と読み物 第54巻（/tmp/plans/r54.md）の目次案に書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。式はなるべく、ねらいの道すじとは別の方法
（小さな系の行列を数値で対角化する、微分方程式を数値で解く、積分を数値でする）で確かめる。"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_bvp
from scipy.optimize import brentq, minimize_scalar

pi, sqrt, exp, log = math.pi, math.sqrt, math.exp, math.log
mu0 = 4e-7 * pi
muB = 9.27e-24
e = 1.602e-19
kB = 1.381e-23
hb = 1.055e-34
me = 9.109e-31
h = 6.626e-34
Phi0 = h / (2 * e)
kBe = kB / e  # eV/K
muBe = muB / e  # eV/T
z32, z52 = 2.612, 1.341
ng = 0


def check(name, cond):
    global ng
    print(("OK " if cond else "NG ") + name)
    ng += 0 if cond else 1


def rel(a, b, tol=0.01):
    return abs(a - b) <= tol * abs(b)


# ── 基本1
def hund4f(n):
    ml = [3, 2, 1, 0, -1, -2, -3]
    up, dn = ml[: min(n, 7)], ml[: max(n - 7, 0)]
    S = sp.Rational(len(up) - len(dn), 2)
    L = abs(sum(up) + sum(dn))
    J = abs(L - S) if n < 7 else L + S
    g = 1 + (J * (J + 1) + S * (S + 1) - L * (L + 1)) / (2 * J * (J + 1))
    return S, L, J, g


sat = {n: hund4f(n)[3] * hund4f(n)[2] for n in range(7, 14)}
check("基本1 飽和 g_J J：n=7〜13 で 7, 9, 10, 10, 9, 7, 4", [sat[n] for n in range(7, 14)] == [7, 9, 10, 10, 9, 7, 4])
check("基本1 g_J J = L + 2S（半分以上）", all(sat[n] == hund4f(n)[1] + 2 * hund4f(n)[0] for n in range(7, 14)))
check("基本1 飽和が 7 になるのは n=7 と 12 だけ", [n for n in sat if sat[n] == 7] == [7, 12])
check("基本1 (μeff/μ飽和)^2 = 1 + 1/J", all(sp.simplify((hund4f(n)[3] ** 2 * hund4f(n)[2] * (hund4f(n)[2] + 1)) / sat[n] ** 2 - 1 - 1 / hund4f(n)[2]) == 0 for n in range(7, 14)))
check("基本1 μeff 7.94 と 7.56", rel(float(hund4f(7)[3]) * sqrt(3.5 * 4.5), 7.94, .001) and rel(float(hund4f(12)[3]) * sqrt(42), 7.56, .001))
check("基本1 7.9/7 → 1.27（9/7 = 1.29）、7.6/7 → 1.18（7/6 = 1.17）", rel((7.9 / 7) ** 2, 1.27, .005) and rel((7.6 / 7) ** 2, 1.18, .005) and rel(9 / 7, 1.29, .005) and rel(7 / 6, 1.17, .005))
check("基本1 (S,L,J) は n=7：(7/2,0,7/2)、n=12：(1,5,6)", hund4f(7)[:3] == (sp.Rational(7, 2), 0, sp.Rational(7, 2)) and hund4f(12)[:3] == (1, 5, 6))

# ── 基本2
Bex = 3 * kB * 1043 / (2 * muB * 2)
muM = mu0 * 8.5e28 * 2 * muB
check("基本2 交換の磁場 1.2e3 T（2zJS/(gμB) と 3kTc/(gμB(S+1)) が同じ）", rel(Bex, 1.17e3, .01) and rel(2 * 8 * (3 * kB * 1043 / (2 * 8 * 2)) / (2 * muB), Bex, 1e-9))
check("基本2 μ0M = 2.0 T、約590倍", rel(muM, 1.98, .005) and rel(Bex / muM, 590, .01))
check("基本2 300 K で1割そろえる磁場 34 T", rel(0.1 * 3 * kB * 300 / (2 * muB * 2), 33.5, .005))
xx = 0.1 * 3 / 2
br = 2 * math.sinh(xx) / (1 + 2 * math.cosh(xx))
check("基本2 そのとき S=1 の正確な平均も 0.100 から1%以内", abs(br - 0.1) < 1e-3)

# ── 基本3
D = 2.8e-3 * e * 1e-18
fp = [D * (p * pi / 100e-9) ** 2 / h / 1e9 for p in (1, 2, 3)]
check("基本3 1 T で 28.0 GHz", rel(2 * muB / h / 1e9, 28.0, .002))
check("基本3 0.67, 2.67, 6.01 GHz（1:4:9）", rel(fp[0], .67, .01) and rel(fp[1], 2.67, .01) and rel(fp[2], 6.01, .01))
check("基本3 0.67 GHz から D = 2.8 meV nm²", rel(.67e9 * h / e * 1e3 * (100 / pi) ** 2, 2.8, .01))
check("基本3 となりとの角の差 p=1 で 9.0e-3 rad（a=0.287 nm）", rel(pi * .287 / 100, 9.0e-3, .01))

# ── 基本4
Bc = 80.3e-3 * (1 - (4.2 / 7.19) ** 2)
check("基本4 鉛 4.2 K の臨界磁場 53 mT、直径1 mm で 132 A", rel(Bc, .0529, .002) and rel(2 * pi * 5e-4 * Bc / mu0, 132, .005))
check("基本4 平均の電流密度 1.7e8 A/m²、太さ2倍で半分", rel(2 * pi * 5e-4 * Bc / mu0 / (pi * 25e-8), 1.7e8, .015))

# ── 基本5
check("基本5 2.1 K → 0.18 meV、87 GHz → 0.36 meV、比 3.5", rel(2.1 * kBe * 1e3, .181, .003) and rel(h * 87e9 / e * 1e3, .360, .003) and rel(h * 87e9 / kB / 1.18, 3.54, .003))
check("基本5 e^{-2.1/T}：0.30 K は 0.42 K の 0.135 倍", rel(exp(-2.1 / .3 + 2.1 / .42), exp(-2), 1e-9) and rel(exp(-2), .135, .003))

# ── 基本6
x, d, lam, B0 = sp.symbols("x d lambda B_0", positive=True)
B = B0 * sp.sinh((d - x) / lam) / sp.sinh(d / lam)
check("基本6 解と両面の値", sp.simplify(sp.diff(B, x, 2) - B / lam**2) == 0 and sp.simplify(B.subs(x, 0) - B0) == 0 and B.subs(x, d) == 0)
J = -sp.diff(B, x) / sp.Symbol("mu0")
check("基本6 電流の合計は B0/μ0、力の合計は B0²/2μ0（d によらない）", sp.simplify(sp.integrate(J, (x, 0, d)).rewrite(sp.exp) - B0 / sp.Symbol("mu0")) == 0 and sp.simplify((B.subs(x, 0) ** 2 - B.subs(x, d) ** 2) / 2 - B0**2 / 2) == 0)
f = lambda dd: (quad(lambda u: (math.cosh(dd - u) / math.sinh(dd)) ** 2 / 2, 0, dd)[0], quad(lambda u: (math.sinh(dd - u) / math.sinh(dd)) ** 2 / 2, 0, dd)[0])
kin, mag = f(.01)
check("基本6 薄い板：運動 μ0H0²λ²/2d、磁場 μ0H0²d/6、比 3λ²/d²、d=λ/5 で 75", rel(kin, 1 / .02, .001) and rel(mag, .01 / 6, .001) and rel(3 * 25, 75, 1e-9))
kin, mag = f(.2)
check("基本6 d=λ/5 の正確な比も 75 から3%以内。和は (1/2)coth(d/λ)", rel(kin / mag, 75, .03) and rel(kin + mag, .5 / math.tanh(.2), 1e-6))

# ── 基本7
check("基本7 (πξ(0)/d)² = 0.063、7.2 K → 6.7 K", rel((pi * .08) ** 2, .063, .005) and rel(7.2 * (1 - (pi * .08) ** 2), 6.75, .002))
N = 400
hh = 1 / N
M = (np.diag([2.0] * (N - 1)) - np.diag([1.0] * (N - 2), 1) - np.diag([1.0] * (N - 2), -1)) / hh**2
check("基本7 両面で0の板：-ψ'' のいちばん小さい固有値は (π/d)²", rel(np.linalg.eigvalsh(M)[0], pi**2, .001))

# ── 基本8
dB = Phi0 / (pi * (6.5e-6) ** 2)
check("基本8 段の幅 15.6 μT、境は 7.8, 23.4, 39.0", rel(dB * 1e6, 15.6, .002) and rel(dB * .5e6, 7.8, .003) and rel(dB * 1.5e6, 23.4, .003) and rel(dB * 2.5e6, 39.0, .003))
check("基本8 q* = h/(ΔB・面積) = 3.2e-19 C = 2.0 e、e なら幅 31.2 μT", rel(h / (15.6e-6 * pi * (6.5e-6) ** 2) / e, 2.0, .003) and rel(2 * dB * 1e6, 31.2, .002))
check("基本8 (nΦ0-Φe)² が等しくなるのは半分のところ", sp.solve(sp.Eq((sp.Symbol("n") - x) ** 2, (sp.Symbol("n") + 1 - x) ** 2), x)[0] == sp.Symbol("n") + sp.Rational(1, 2))

# ── 標準1
b_, dl, muBs, Bs, t_ = sp.symbols("b delta mu_B B tau", positive=True)
Hm = sp.Matrix([[0, -sp.I * muBs * Bs], [sp.I * muBs * Bs, dl]])
ev = sorted(Hm.eigenvals().keys(), key=lambda z: float(z.subs({muBs: 1, Bs: 1, dl: 1})))
check("標準1 E = δ/2 ± √(δ²/4+(μB B)²)", sp.simplify(ev[0] - (dl / 2 - sp.sqrt(dl**2 / 4 + (muBs * Bs) ** 2))) == 0)
m_ = -sp.diff(ev[0], Bs)
check("標準1 弱い磁場で 2μB²B/δ、強い磁場で μB", sp.simplify(sp.series(m_, Bs, 0, 2).removeO() - 2 * muBs**2 * Bs / dl) == 0 and sp.limit(m_, Bs, sp.oo) == muBs)
Y = lambda m, th, ph: (sp.sqrt(3 / (4 * sp.pi)) * sp.cos(th) if m == 0 else -m * sp.sqrt(3 / (8 * sp.pi)) * sp.sin(th) * sp.exp(sp.I * m * ph))
th, ph = sp.symbols("theta phi", real=True)
px = sp.sqrt(3 / (4 * sp.pi)) * sp.sin(th) * sp.cos(ph)
py = sp.sqrt(3 / (4 * sp.pi)) * sp.sin(th) * sp.sin(ph)
ang = lambda F: sp.integrate(sp.integrate(F * sp.sin(th), (ph, 0, 2 * sp.pi)), (th, 0, sp.pi))
check("標準1 <x|Lz|y> = -iℏ、<x|Lz|x> = 0", sp.simplify(ang(px * (-sp.I) * sp.diff(py, ph)) + sp.I) == 0 and sp.simplify(ang(px * (-sp.I) * sp.diff(px, ph))) == 0)
check("標準1 p_x で <x²+y²> = (4/5)<r²>", sp.simplify(ang(px**2 * sp.sin(th) ** 2) - sp.Rational(4, 5)) == 0)


def mom(b, tau):  # 単位 δ=1、μB=1
    E = [.5 - sqrt(.25 + b * b), .5 + sqrt(.25 + b * b)]
    dE = [-b / sqrt(.25 + b * b), b / sqrt(.25 + b * b)]
    w = [exp(-(q - E[0]) / tau) for q in E]
    return -sum(a * c for a, c in zip(w, dE)) / sum(w)


check("標準1 熱平均 (2μB²B/δ)tanh(δ/2kT)、高温で μB²B/kT", all(rel(mom(1e-5, T) / 1e-5, 2 * math.tanh(1 / (2 * T)), 1e-4) for T in (.1, .5, 3)) and rel(mom(1e-5, 50) / 1e-5, 1 / 50, 1e-3))
rat = (2 * muB**2 / (1.0 * e)) / (e**2 * .008e-18 / (4 * me))
check("標準1 ラーモア反磁性の 19 倍（δ=1 eV、0.0080 nm²）、等しいのは δ=19 eV", rel(rat, 19, .01))
check("標準1 δ=0.10 eV では μB B = δ/2 は 860 T", rel(.05 / muBe, 864, .005))

# ── 標準2
for nm, B0_, Tc, ga, gg, chi in (("アルミニウム", .0105, 1.18, 126, 3.2e28, 2.2e-5), ("スズ", .0305, 3.72, 107, 2.7e28, 1.8e-5)):
    G = 2 * B0_**2 / (mu0 * Tc**2)
    g_ = 3 * G / (pi * kB) ** 2
    check(f"標準2 {nm}：γ={ga}、g={gg:.1e}/(eV m³)、χP={chi:.1e}", rel(G, ga, .005) and rel(g_ * e, gg, .02) and rel(mu0 * muB**2 * g_, chi, .025))
check("標準2 自由な電子の値 1.5n/εF = 2.3e28（アルミニウム、11.7 eV）で、1.4倍", rel(1.5 * 1.81e29 / 11.7, 2.3e28, .01) and rel(3.2176 / 2.3205, 1.4, .015))
T, Tc_, H0, mu = sp.symbols("T T_c H_0 mu", positive=True)
Hc = H0 * (1 - T**2 / Tc_**2)
dS = -mu * Hc * sp.diff(Hc, T)
gam = 2 * mu * H0**2 / Tc_**2
check("標準2 S_n - S_s = γ(T - T³/Tc²)、C_s = 3γT³/Tc²、Tc で C_s/C_n = 3、凝縮エネルギー γTc²/4", sp.simplify(dS - gam * (T - T**3 / Tc_**2)) == 0 and sp.simplify(T * sp.diff(gam * T - dS, T) - 3 * gam * T**3 / Tc_**2) == 0 and sp.simplify(mu * H0**2 / 2 - gam * Tc_**2 / 4) == 0)
check("標準2 γTc²/4 = (π²/12) g (kTc)²、π²/12 = 0.82", rel(pi**2 / 12, .82, .005))

# ── 標準3
r_, R = sp.symbols("r R", positive=True)
I2 = sp.integrate(sp.integrate((r_ * sp.sin(th)) ** 2 * 2 * sp.pi * r_**2 * sp.sin(th), (th, 0, sp.pi)), (r_, 0, R)) / (sp.Rational(4, 3) * sp.pi * R**3)
check("標準3 球の中の <x²+y²> = 2R²/5、χ = -(1/4)(2/5)(R/λ)² = -R²/(10λ²)", sp.simplify(I2 - 2 * R**2 / 5) == 0 and sp.Rational(1, 4) * sp.Rational(2, 5) == sp.Rational(1, 10))
check("標準3 λ=50 nm：R=0.10 nm で -4e-7、10 nm で -4e-3", rel((.1 / 50) ** 2 / 10, 4e-7, 1e-6) and rel((10 / 50) ** 2 / 10, 4e-3, 1e-6))


def sphere(q):  # ロンドンの球：χ = M/H0 = -(3/2)(1 - 3 coth(q)/q + 3/q²)
    return -1.5 * (1 - 3 / (q * math.tanh(q)) + 3 / q**2)


check("標準3 ロンドン方程式の球の正確な解：R≪λ で -R²/10λ²、R≫λ で -3/2、R=λ で -0.091", rel(sphere(.1), -.001, .01) and rel(sphere(1e4), -1.5, .001) and rel(sphere(1.0), -.091, .01))
check("標準3 完全に押し出す球の磁化 -3H0/2（ψの双極子の項 2πR³H0 ÷ 体積）", sp.simplify(2 * sp.pi * R**3 / (sp.Rational(4, 3) * sp.pi * R**3)) == sp.Rational(3, 2))
check("標準3 ヘリウム：電子2つ・<r²>=2.95e-3 nm² で本編の式と同じ（輪の電流の和）", rel(-(e**2 / (4 * me)) * (2 / 3) * 5.9e-21 * mu0 * 2.69e25, -9.4e-10, .01))

# ── 標準4
sx = np.array([[0, 1], [1, 0]]) / 2
sy = np.array([[0, -1j], [1j, 0]]) / 2
sz = np.diag([.5, -.5])
SS = sum(np.kron(s, s) for s in (sx, sy, sz))
Mz = np.kron(sz, np.eye(2)) + np.kron(np.eye(2), sz)


def chi2(T, Jv):  # 対1つ、g μB = 1、kB = 1、|J| = 1
    db = 1e-4

    def F(b):
        w = np.linalg.eigvalsh(-2 * Jv * SS + b * Mz)
        return -T * log(np.sum(np.exp(-(w - w[0]) / T))) + w[0]

    return -(F(db) + F(-db) - 2 * F(0)) / db**2


ew = np.linalg.eigvalsh(2 * SS)
check("標準4 J=-|J| のエネルギー -3|J|/2 と +|J|/2（3つ）、間隔 2|J|", np.allclose(ew, [-1.5, .5, .5, .5]))
check("標準4 χ = 2/(T(3+e^{2|J|/T}))（対1つ、g²μB²の単位）", all(rel(chi2(T_, -1), 2 / (T_ * (3 + exp(2 / T_))), 1e-3) for T_ in (.8, 1.25, 4)))
yy = brentq(lambda y: (y - 1) * exp(y) - 3, 1, 3)
check("標準4 山は (y-1)e^y = 3、y=1.60、T=1.25|J|/kB、100 K なら 125 K", rel(yy, 1.60, .003) and rel(2 / yy, 1.25, .004))
Th = 40.0
check("標準4 高温で C/(T+|J|/2kB)：平均場近似（z=1）の T_N と同じ", rel(2 / (Th * (3 + exp(2 / Th))), .5 / (Th + .5), 1e-3) and sp.Rational(2) * sp.Rational(3, 4) / 3 == sp.Rational(1, 2))
ud = np.zeros(4)
ud[1] = 1
check("標準4 ↑↓ の平均のエネルギー -|J|/2 は1重項の3分の1", rel(ud @ (2 * SS).real @ ud, -.5, 1e-9))

# ── 標準5
JS2, K, a_, Nn = sp.symbols("J K a N", positive=True)
sg = sp.pi**2 * JS2 / (Nn * a_**2) + K * Nn * a_ / 2
No = sp.solve(sp.diff(sg, Nn), Nn)[0]
check("標準5 N = π√(2JS²/(Ka³))、σ = π√(2JS²K/a)", sp.simplify(No - sp.pi * sp.sqrt(2 * JS2 / (K * a_**3))) == 0 and sp.simplify(sg.subs(Nn, No) - sp.pi * sp.sqrt(2 * JS2 * K / a_)) == 0)
Jv, Kv, av = 8.4e-3 * e, 4.8e4, .287e-9
Nv = pi * sqrt(2 * Jv / (Kv * av**3))
sv = pi * sqrt(2 * Jv * Kv / av)
check("標準5 N=153、44 nm、2.1e-3 J/m²、1枚で裏返すと 0.065 J/m²（31倍）", rel(Nv, 153, .005) and rel(Nv * av, 44e-9, .005) and rel(sv, 2.1e-3, .01) and rel(4 * Jv / av**2, .065, .01) and rel(4 * Jv / av**2 / sv, 31, .01))
ph0 = np.linspace(0, pi, 154)
dirx = 2 * Jv * np.sum(1 - np.cos(np.diff(ph0))) / av**2 + Kv * av * np.sum(np.sin(ph0) ** 2)
check("標準5 1層ずつ足した値と1%以内で一致。いちばん得な形では 4√(JS²K/a) で1割小さい", rel(dirx, sv, .01) and rel(4 / (pi * sqrt(2)), .90, .003))

# ── 標準6
bb = 2 * muB / (kB * 300)
F0 = lambda b: quad(lambda u: 2 * u * u / math.expm1(u * u + b), 0, 8)[0]
ex = F0(1e-14) - F0(bb)
check("標準6 b = 4.5e-3（300 K、1 T）", rel(bb, 4.5e-3, .01))
check("標準6 ∫√x[1/(e^x-1)-1/(e^{x+b}-1)] ≈ π√b（この b で4%以内）", rel(ex, pi * sqrt(bb), .04))
check("標準6 ∫√x・b/(x(x+b)) = π√b", rel(quad(lambda u: 2 * bb / (u * u + bb), 0, np.inf)[0], pi * sqrt(bb), 1e-6))
Df = 4.5e-40
n0 = z32 * (kB * 300 / (4 * pi * Df)) ** 1.5
dn = kB * 300 * sqrt(2 * muB) / (4 * pi * Df**1.5)
check("標準6 Δn = kT√(gμB B)/(4πD^{3/2}) = 1.5e26、もとの数 1.6e27 の 9.1%、磁化 2.8e3 A/m、0.16%", rel(dn, 1.5e26, .01) and rel(dn / n0, .091, .005) and rel(2 * muB * dn, 2.8e3, .02) and rel(2 * dn / (2.22 * 8.5e28), 1.6e-3, .02))
bs = 6.0
check("標準6 b≫1 では (kT/4πD)^{3/2}e^{-b}", rel(F0(bs) / (sqrt(pi) / 2), exp(-bs), .002))

# ── 標準7
mm, zz = 1.0, 1.0


def dip(m, r):  # μ0/4π = 1
    r = np.asarray(r, float)
    R_ = np.linalg.norm(r)
    return (3 * r * (np.dot(m, r)) / R_**2 - m) / R_**3


ok = True
for m, mi in ((np.array([0, 0, 1.]), np.array([0, 0, -1.])), (np.array([1., 0, 0]), np.array([1., 0, 0]))):
    for p in ((.3, .7, 0), (2, -1, 0), (-.5, .1, 0)):
        ok &= abs((dip(m, np.array(p) - [0, 0, 1]) + dip(mi, np.array(p) + [0, 0, 1]))[2]) < 1e-12
check("標準7 像の磁石：立てると逆向き、寝かせると同じ向きで、面の上の法線成分が0", ok)


def Fz(m, mi, hh_):
    d_ = 1e-5
    return (m @ dip(mi, [0, 0, 2 * hh_ + d_]) - m @ dip(mi, [0, 0, 2 * hh_ - d_])) / (2 * d_)


Fv = Fz(np.array([0, 0, 1.]), np.array([0, 0, -1.]), 1.)
Fh = Fz(np.array([1., 0, 0]), np.array([1., 0, 0]), 1.)
check("標準7 力 3μ0m²/(32πh⁴)（立てる）、3μ0m²/(64πh⁴)（寝かせる）", rel(Fv, 4 * pi * 3 / (32 * pi), 1e-6) and rel(Fh, 4 * pi * 3 / (64 * pi), 1e-6))
hv = (3 * mu0 * .95**2 / (32 * pi * 7.5e-3 * 9.8)) ** .25
hz = (3 * mu0 * .95**2 / (64 * pi * 7.5e-3 * 9.8)) ** .25
check("標準7 浮く高さ 2.2 cm（寝かせる）と 2.6 cm（立てる）、比 2^{1/4}=1.19", rel(hz, .022, .01) and rel(hv, .026, .01) and rel(2**.25, 1.19, .002))
def Wimg(t):  # 高さ1、縦から角 t 傾けた磁石の、像との相互作用のエネルギー（1/2 をかける）
    m = np.array([math.sin(t), 0, math.cos(t)])
    return -.5 * m @ dip(np.array([math.sin(t), 0, -math.cos(t)]), [0, 0, 2.])


check("標準7 同じ高さのエネルギーは (1+cos²θ) に比例し、寝かせると立てたときの半分", all(rel(Wimg(t), (1 + math.cos(t) ** 2) / 16, 1e-9) for t in (0, .4, 1., pi / 2)) and rel(Wimg(pi / 2) / Wimg(0), .5, 1e-9))
check("標準7 面の磁場 18 mT < 53 mT", rel(2 * mu0 * .95 / (4 * pi * hz**3), .018, .01))
check("標準7 0.95 A m² は 1.2 T/μ0 × 1 cm³", rel(1.2 / mu0 * 1e-6, .95, .01))

# ── 標準8
Ls = 4e-8
Ec = Bc**2 / (2 * mu0)
check("標準8 巻きの数 1.9e7、1回で 5.2e-8 A", rel(Ls / Phi0, 1.9e7, .02) and rel(Phi0 / Ls, 5.2e-8, .01))
check("標準8 凝縮エネルギー 1.1e3 J/m³、直径1 mm の壁 7.3e-11 J = 1.3e12 kT", rel(Ec, 1.1e3, .015) and rel(Ec * 83e-9 * pi * 25e-8, 7.3e-11, .01) and rel(Ec * 83e-9 * pi * 25e-8 / (kB * 4.2), 1.3e12, .04))
W = Ec * 83e-9 * 25e-18 / (kB * 4.2)
check("標準8 1辺 5.0 nm の線では 40 kT、待ち時間 2e5 s（約2日）", rel(W, 39.8, .003) and rel(1e-12 * exp(40), 2.4e5, .02) and 1.5e5 < 1e-12 * exp(W) < 2.5e5)
check("標準8 1辺 10 nm では 159 kT、1e57 s ほど", rel(4 * W, 159, .005) and 56 < math.log10(1e-12 * exp(4 * W)) < 58)
check("標準8 e^40 = 2.4e17、e^159 は 1e69 ほど", rel(exp(40), 2.4e17, .02) and rel(159 / log(10), 69, .002))
check("標準8 山の正しい値は約3.8倍（1.89 の2倍）", rel(2 * 4 * sqrt(2) / 3, 3.8, .01))
check("標準8 Tc の近くで (Tc-T)^{3/2}：2 - 1/2", 2 - .5 == 1.5)

# ── 標準9
check("標準9 v = c/√(1+2λ/d) = 0.45c（λ=40、d=20 nm）、0.9Tc で λ=68 nm、0.36c", rel(1 / sqrt(5), .447, .001) and rel(40 / sqrt(1 - .9**4), 68, .005) and rel(1 / sqrt(1 + 2 * 68.2 / 20), .358, .002))
check("標準9 1 cm で 75 ps と 93 ps", rel(.01 / 3e8 * sqrt(5) * 1e12, 74.5, .002) and rel(.01 / 3e8 * sqrt(7.82) * 1e12, 93.2, .002))
km = [quad(lambda u: exp(-2 * u), 0, 40)[0]]
check("標準9 壁1枚の磁場と運動はどちらも λ/2 ぶん。運動の割合 λ/(d+2λ) = 0.40（磁気側の中で）", rel(km[0], .5, 1e-6) and rel(40 / 100, .4, 1e-9))

# ── 標準10
q3 = lambda D_: quad(lambda s_: 2 * s_ * s_ / (2 * s_ * s_ + D_), 0, 1, points=[sqrt(D_)] if D_ > 0 else None)[0]
check("標準10 3次元：∫√ε/(2ε+Δ) は Δ→0 で √W（W=1）が最大", rel(q3(1e-10), 1, 1e-3) and q3(.1) < q3(.01) < 1)
q1 = quad(lambda s_: 2 / (2 * s_ * s_ + .01), 0, np.inf)[0]
check("標準10 1次元：∫dε/(√ε(2ε+Δ)) = π/√(2Δ) → Δ = (πVB)²/2", rel(q1, pi / sqrt(.02), 1e-6))
D2 = 2 / (exp(2 / .25) - 1)
check("標準10 2次元：Δ = 2W/(e^{2/NV}-1)", rel(.25 * quad(lambda u: 1 / (2 * u + D2), 0, 1, points=[D2, 10 * D2])[0], 1, 1e-4))
check("標準10 N0V=0.25、εF=10 eV、W=20 meV：海がないと 0.011、足りない倍率 89", rel(.25 * sqrt(.02 / 10), .0112, .003) and rel(1 / (.25 * sqrt(.02 / 10)), 89, .006))

# ── 発展1
zt, u = sp.symbols("zeta u", positive=True)
en = sp.Rational(3, 10) * ((1 + zt) ** sp.Rational(5, 3) + (1 - zt) ** sp.Rational(5, 3)) + u / 4 * (1 - zt**2)
se = sp.series(en, zt, 0, 6).removeO()
check("発展1 展開：ζ² の係数 1/3-u/4、ζ⁴ の係数 1/81", sp.simplify(se.coeff(zt, 2) - (sp.Rational(1, 3) - u / 4)) == 0 and sp.simplify(se.coeff(zt, 4) - sp.Rational(1, 81)) == 0)
check("発展1 χ/χP = 1/(1-3u/4)、10倍なら u=1.2、境まであと11%", rel(1 / (1 - .9), 10, 1e-9) and rel((4 / 3) / 1.2, 1.11, .002))
uz = lambda z_: ((1 + z_) ** (2 / 3) - (1 - z_) ** (2 / 3)) / z_
check("発展1 u(ζ)：0→4/3、0.5→1.36、0.8→1.42、1→2^{2/3}=1.59", rel(uz(1e-4), 4 / 3, 1e-6) and rel(uz(.5), 1.36, .002) and rel(uz(.8), 1.42, .002) and rel(uz(1), 1.587, .001))
ok = True
for uu in (1.2, 1.36, 1.45, 1.7):
    zs = np.linspace(0, 1, 20001)
    E = .3 * ((1 + zs) ** (5 / 3) + (1 - zs) ** (5 / 3)) + uu / 4 * (1 - zs**2)
    zm = zs[np.argmin(E)]
    ok &= (zm == 0 if uu < 4 / 3 else (zm == 1 if uu > 1.5874 else rel(uz(zm), uu, .001)))
check("発展1 エネルギーを直接最小にしても同じ曲線（u<4/3 で0、>1.59 で1、間は途中まで）", ok)
check("発展1 帯の一般の形：U g(εF)/2 = 3u/4", sp.simplify(sp.Rational(3, 2) / 2 - sp.Rational(3, 4)) == 0)
check("発展1 u=1.40 で近似の式は 0.82（よくある誤り）", rel(sqrt(81 / 8 * (1.40 - 4 / 3)), .82, .003))
check("発展1 近くでは ζ² = (81/8)(u-4/3)：u=1.34 で 0.26（曲線の値も 0.26）、u=1.40 では曲線の値 0.72", rel(sqrt(81 / 8 * (1.34 - 4 / 3)), .26, .01) and rel(brentq(lambda z_: uz(z_) - 1.34, .01, .9), .26, .02) and rel(brentq(lambda z_: uz(z_) - 1.40, .01, .99), .72, .005))


# ── 発展2：N 個の輪で2つ下げた状態を対角化（S=1/2、J=1）
def two_magnon(N_):
    st = [(i, j) for i in range(N_) for j in range(i + 1, N_)]
    ix = {s: k for k, s in enumerate(st)}
    H_ = np.zeros((len(st), len(st)))
    for (i, j), k in ix.items():
        dn_ = {i, j}
        for s in range(N_):
            t = (s + 1) % N_
            if (s in dn_) != (t in dn_):
                H_[k, k] += 1.0
                nd = tuple(sorted(dn_ ^ {s, t}))
                H_[ix[nd], k] -= 1.0
    return H_, st


N_ = 24
H_, st = two_magnon(N_)
ev2 = np.linalg.eigvalsh(H_)
hit = all(np.min(abs(ev2 - (1 - math.cos(2 * pi * q / N_)))) < 2e-2 for q in range(8, 13))
check("発展2 24個の輪：E = J(1-cos Ka) の状態がある（Ka が大きいほう）", hit)
kk = 2 * pi / 3
c_ = math.cos(kk / 2)
check("発展2 Ka=2π/3：対 1.5J、離れた2つの下端 4J(1-cos(Ka/2)) = 2J", rel(1 - math.cos(kk), 1.5, 1e-9) and rel(4 * (1 - c_), 2, 1e-9))
check("発展2 差は 2J(1-c)²、Ka=2π/3 で 0.5J、Ka=π で 2J", rel(4 * (1 - c_) - (1 - math.cos(kk)), 2 * (1 - c_) ** 2, 1e-9) and rel(2 * (1 - c_) ** 2, .5, 1e-9))
c = sp.symbols("c", positive=True)
check("発展2 φ ∝ c^r が、r=1 と r≥2 の両方の式を満たす", sp.simplify((2 * (1 - c**2)) * c - (2 * c - 2 * c * c**2)) == 0 and sp.simplify(2 * (1 - c**2) * c**3 - (4 * c**3 - 2 * c * (c**4 + c**2))) == 0)
rs = np.arange(1, 4000)
rm = lambda cc: np.sum(rs * cc ** (2 * rs)) / np.sum(cc ** (2 * rs))
check("発展2 平均の間隔 1/(1-c²) = 1/sin²(Ka/2)：Ka=2π/3 で 4/3、小さい K で 4/(Ka)²", rel(rm(.5), 4 / 3, 1e-9) and rel(rm(math.cos(.15)), 1 / math.sin(.15) ** 2, .001) and rel(1 / math.sin(.15) ** 2, 4 / .09, .02))
k_ = sp.symbols("k", positive=True)
check("発展2 小さい K：差は J(Ka)⁴/32", sp.simplify(sp.series(2 * (1 - sp.cos(k_ / 2)) ** 2, k_, 0, 6).removeO() - k_**4 / 32) == 0)
check("発展2 となり合うと平均のエネルギーは 4J でなく 2J", H_[0, 0] == 2 and H_[1, 1] == 4)

# ── 発展3
P0v = 2.07e-15
lm, xi, kp = 200e-9, 4.0e-9, 50.
eps = P0v**2 / (4 * pi * mu0 * lm**2) * log(kp)
num = quad(lambda r: .5 * mu0 * lm**2 * (P0v / (2 * pi * mu0 * lm**2 * r)) ** 2 * 2 * pi * r, xi, lm, points=[1e-8, 5e-8])[0]
check("発展3 1本の長さあたり 2.7e-11 J/m（積分と式が一致）", rel(eps, 2.7e-11, .02) and rel(num, eps, 1e-6))
Bc1, Bc2, Bcc = P0v / (4 * pi * lm**2) * log(kp), P0v / (2 * pi * xi**2), P0v / (2 * sqrt(2) * pi * lm * xi)
check("発展3 16 mT、0.29 T、21 T、ln50=3.91", rel(Bc1, .016, .01) and rel(Bcc, .29, .01) and rel(Bc2, 20.6, .005) and rel(log(50), 3.91, .001))
check("発展3 Hc1 Hc2 = Hc² ln κ", rel(Bc1 * Bc2, Bcc**2 * log(kp), 1e-9))
check("発展3 Hc = Hc2/(√2κ) と同じ式", rel(Bcc, Bc2 / (sqrt(2) * kp), 1e-9))
check("発展3 芯の凝縮エネルギー πξ²μ0Hc²/2 は 1/(4lnκ)=6%", rel(pi * xi**2 * Bcc**2 / (2 * mu0) / eps, 1 / (4 * log(kp)), 1e-9) and rel(1 / (4 * log(kp)), .064, .005))
s0 = 20e-9
Es = lambda s: P0v**2 / (2 * pi * mu0 * lm**2) * log(lm / s)
check("発展3 2本の力 Φ0²/(2πμ0λ²s) = J(s)Φ0", rel(-(Es(s0 * 1.0001) - Es(s0 * .9999)) / (s0 * 2e-4), P0v / (2 * pi * mu0 * lm**2 * s0) * P0v, 1e-6))

# ── 発展4
fa, aa, sv_ = sp.symbols("f a s")
fp_ = -fa * aa / sp.sqrt(2)
b1 = (1 - fa**2) / sp.sqrt(2)
fpp = sp.diff(fp_, fa) * fp_ + sp.diff(fp_, aa) * b1
check("発展4 κ=1/√2：b=(1-f²)/√2、f'=-fa/√2 が2つの方程式を満たす", sp.simplify(sp.diff(b1, fa) * fp_ - fa**2 * aa) == 0 and sp.simplify(2 * fpp - (fa**3 - fa + aa**2 * fa)) == 0)
check("発展4 そのとき被積分関数 (b-1/√2)² - f⁴/2 は0", sp.simplify((b1 - 1 / sp.sqrt(2)) ** 2 - fa**4 / 2) == 0)


def wall(kap):  # GL の境目を数値で解く（長さは λ）。戻り値 σ/(μ0Hc²λ) を2通りの式で
    Lm, Lp = 8 / min(kap, 1) * .9, 9 / min(kap, 1)
    s = np.linspace(-Lm, Lp, 900)
    w_ = 1 / (sqrt(2)) * kap
    f0 = np.where(s > 0, np.tanh(np.clip(s, 0, None) * w_), 0) + 1e-3
    a0 = np.where(s < 0, s / sqrt(2) - .7, -.7 * np.exp(-np.clip(s, 0, None)))
    y0 = np.vstack([np.clip(f0, 0, 1), np.gradient(np.clip(f0, 0, 1), s), a0, np.gradient(a0, s)])
    fun = lambda s, y: np.vstack([y[1], kap**2 * (y[0] ** 3 - y[0] + y[2] ** 2 * y[0]), y[3], y[0] ** 2 * y[2]])
    # 並進の自由さを、左の端の a で止める
    bc = lambda A, B_: np.array([A[3] - 1 / sqrt(2), B_[0] - 1, B_[2], A[2] - (-Lm / sqrt(2) - .3)])
    sol = solve_bvp(fun, bc, s, y0, tol=1e-6, max_nodes=60000)
    y = sol.sol(s)
    g1 = -y[0] ** 2 + y[0] ** 4 / 2 + y[1] ** 2 / kap**2 + (y[2] * y[0]) ** 2 + (y[3] - 1 / sqrt(2)) ** 2
    g2 = (y[3] - 1 / sqrt(2)) ** 2 - y[0] ** 4 / 2
    return sol.success, np.trapezoid(g1, s), np.trapezoid(g2, s), np.trapezoid(y[1] ** 2, s)


res = {k: wall(k) for k in (.4, 1 / sqrt(2), 1.2)}
check("発展4 数値解：2つの式が一致し、κ=0.4 で正、1/√2 で0、1.2 で負 " + ", ".join(f"{v[1]:.4f}" for v in res.values()),
      all(v[0] and abs(v[1] - v[2]) < 2e-3 for v in res.values()) and res[.4][1] > .05 and abs(res[1 / sqrt(2)][1]) < 1e-3 and res[1.2][1] < -.05)
w1, w2, w3 = wall(.70), wall(.72), wall(.71)
check("発展4 ∂σ/∂(1/κ²) = ∫f'²ds > 0（κ=0.71 の両側の差と一致）", rel((w1[1] - w2[1]) / (.70**-2 - .72**-2), w3[3], .01) and w3[3] > 0)
q = quad(lambda t: (1 - math.tanh(t / sqrt(2)) ** 4) / 2, 0, 40)[0]
check("発展4 λ→0：σ = (4√2/3)ξ・μ0Hc²/2 = 1.89 ξ・μ0Hc²/2", rel(2 * q, 4 * sqrt(2) / 3, 1e-6) and rel(4 * sqrt(2) / 3, 1.89, .003))

# ── 発展5
ND = 6000


def cooper2(N0U, N0V, W_):  # 殻1（x<1）と殻2（1<x<W）で、束縛のエネルギーを数値で（ℏωD = 1）
    def det(Dl):
        L1 = .5 * log((2 + Dl) / Dl)
        L2 = .5 * log((2 * W_ + Dl) / (2 + Dl))
        M_ = np.array([[(N0V - N0U) * L1, -N0U * L1], [-N0U * L2, -N0U * L2]])
        return np.linalg.det(np.eye(2) - M_)

    return brentq(lambda y: det(exp(y)), -60, 0)


l400 = log(400)
us = .5 / (1 + .25 * l400)
check("発展5 ln400=5.99、U* = 0.20、V-U* = 0.30", rel(l400, 5.99, .001) and rel(us, .200, .002) and rel(.5 - us, .300, .002))
yb = cooper2(.5, .5, 400)
check("発展5 2×2 の条件式から解いた Δb は 2ℏωD/(e^{2/(N0(V-U*))}-1) と2%以内", rel(exp(yb), 2 / (exp(2 / (.5 - us)) - 1), .02))
check("発展5 e^6.67 = 788", rel(exp(6.67), 788, .002))
check("発展5 ℏωD=25 meV で 0.063 meV", rel(50 / (exp(2 / (.5 - us)) - 1), .0635, .005))
dl_ = 1e-3
der = 1 + (cooper2(.5, .5, 400 * exp(-dl_)) - cooper2(.5, .5, 400 * exp(dl_))) / (2 * dl_)
check("発展5 質量のべき α = (1/2)[1-(U*/(V-U*))²] = 0.28（数値微分と一致）", rel(der / 2, .277, .02) and rel(.5 * (1 - (us / (.5 - us)) ** 2), .277, .003))
check("発展5 U→∞ でも N0U* は 2/ln400 = 0.33 どまり", rel(2 / l400, .334, .002))
check("発展5 対の波動関数の原点の値は 1/(1+(N0U/2)ln400) = 0.40 倍", rel(1 / (1 + .25 * l400), .40, .002))
x_ = sp.symbols("w", positive=True)
Us, Vs, N0 = sp.symbols("U V N0", positive=True)
Ueff = Us / (1 + N0 * Us / 2 * sp.log(1 / x_))
Lb = sp.log(2 * x_) - 2 / (N0 * (Vs - Ueff))
check("発展5 d lnΔb/d lnωD = 1-(U*/(V-U*))²（式で）", sp.simplify(x_ * sp.diff(Lb, x_) - (1 - (Ueff / (Vs - Ueff)) ** 2)) == 0)

# ── 総合1
a1 = .514e-9
n1 = 4 / a1**3
C1 = mu0 * n1 * 63 * muB**2 / (3 * kB)
check("総合1 (1) n=2.9e28、μeff=√63=7.94、C=4.8 K", rel(n1, 2.95e28, .005) and rel(sqrt(63), 7.94, .001) and rel(C1, 4.84, .003))
check("総合1 (2) 100 K：0.16 と 0.048（3.2倍）、1割以内は 690 K より上", rel(C1 / 31, .156, .005) and rel(C1 / 100, .048, .01) and rel(100 / 31, 3.2, .01) and rel(69 / .1, 690, 1e-9))
JK = 3 * 69 / (2 * 12 * 3.5 * 4.5)
JmeV = JK * kBe * 1e3
r1 = a1 / sqrt(2)
Ud = mu0 * (7 * muB) ** 2 / (2 * pi * r1**3) / kB
check("総合1 (3) J=0.55 K=0.047 meV、となりの磁気 1.3 K、交換 2JS²=13 K（約11倍）", rel(JK, .548, .002) and rel(JmeV, .0472, .002) and rel(Ud, 1.27, .003) and rel(2 * JK * 12.25, 13.4, .003) and rel(2 * JK * 12.25 / Ud, 10.6, .005))
nn = [np.array(v) / 2 for v in [(s, t, 0) for s in (1, -1) for t in (1, -1)] + [(s, 0, t) for s in (1, -1) for t in (1, -1)] + [(0, s, t) for s in (1, -1) for t in (1, -1)]]
rng = np.random.default_rng(54)
ok = all(rel(sum((k @ v) ** 2 for v in nn), 2 * k @ k, 1e-9) for k in rng.normal(size=(5, 3)))
D1 = 2 * JmeV * 3.5 * .514**2
check("総合1 (4) 面心立方格子でも Σ(k・δ)²=2a²k²、D=0.087 meV nm²", ok and rel(D1, .0873, .002))
nS = n1 * 1e-27 * 3.5
blo = lambda T_: z32 * (kBe * 1e3 * T_ / (4 * pi * D1)) ** 1.5 / nS
T1 = brentq(lambda T_: blo(T_) - .01, 1, 60)
check("総合1 (5) 1%減る温度 6.8 K", rel(T1, 6.8, .01))
rtm = 1.5 * z52 / z32
k1 = sqrt(rtm * kBe * 1e3 * 6.8 / D1)
check("総合1 (6) マグノン1つの平均 0.77 kT、6.8 K で波長 2.8 nm = 5.4a", rel(rtm, .770, .002) and rel(2 * pi / k1, 2.8, .015) and rel(2 * pi / k1 / .514, 5.4, .015))
eps_f = lambda k: 2 * JmeV * 3.5 * sum(1 - math.cos(k @ v) for v in nn)
kx = np.array([k1 * .514, 0, 0])
check("総合1 (6) そこで Dk² は正しい値より 3% 大きい", rel(D1 * k1**2 / eps_f(kx), 1.03, .002))
grid = np.arange(8) * pi / 4  # 立方体の一辺 a を8個ならべた周期（fcc の全波数は重ねて数えても平均は同じ）
mean = np.mean([eps_f(np.array([p, q_, r]) * 2) for p in grid for q_ in grid for r in grid])
check("総合1 (7) k=(2π/a,0,0) で 32JS=5.3 meV、帯の平均 24JS=4.0 meV=46 K=平均場近似の1段", rel(eps_f(np.array([2 * pi, 0, 0])), 32 * JmeV * 3.5, 1e-9) and rel(32 * JmeV * 3.5, 5.29, .002) and rel(mean, 24 * JmeV * 3.5, 1e-9) and rel(24 * JmeV * 3.5, 3.97, .002) and rel(24 * JK * 3.5, 46, 1e-6))
check("総合1 (7) 帯のいちばん上は 32JS", max(eps_f(v) for v in rng.uniform(-2 * pi, 2 * pi, size=(4000, 3))) <= 32 * JmeV * 3.5 + 1e-9)
check("総合1 (8) D=0.11 なら J=0.059 meV、1.26倍、平均場近似の Tc は 87 K", rel(.11 / (7 * .514**2), .0595, .002) and rel(.11 / D1, 1.26, .002) and rel(69 * .11 / D1, 87, .002))

# ── 総合2
P2 = 2.07e-15
Bm = 3.0
Vm = pi * .25 * 1.6
Em = Bm**2 / (2 * mu0) * Vm
check("総合2 (1) 圧力 3.6e6 Pa、4.5 MJ、500 A で 36 H", rel(Bm**2 / (2 * mu0), 3.58e6, .001) and rel(Em, 4.5e6, .001) and rel(2 * Em / 500**2, 36, .001))
check("総合2 (1) 壁の厚さ pR/(2.0e8 Pa) = 9.0 mm", rel(Bm**2 / (2 * mu0) * .5 / 2e8, 9.0e-3, .006))
xi2 = P2 / (2 * sqrt(2) * pi * 300e-9 * .142)
kp2 = 300e-9 / xi2
check("総合2 (3) ξ=5.5 nm、κ=55、Bc2=11 T、Bc1=7.3 mT", rel(xi2, 5.47e-9, .003) and rel(kp2, 55, .005) and rel(P2 / (2 * pi * xi2**2), 11.0, .005) and rel(P2 / (4 * pi * 9e-14) * log(kp2), 7.3e-3, .01))
check("総合2 (2) 凝縮エネルギー 8.0e3 J/m³、3 T の磁場はその 450 倍", rel(.142**2 / (2 * mu0), 8.0e3, .004) and rel((3 / .142) ** 2, 450, .01))
sp2 = sqrt(2 * P2 / (sqrt(3) * Bm))
check("総合2 (4) 間隔 28 nm（ξの5.2倍、λの1/11）、芯の割合 B/Bc2 = 27%", rel(sp2, 28.2e-9, .002) and rel(sp2 / xi2, 5.2, .01) and rel(300e-9 / sp2, 10.6, .01) and rel(Bm / 11, .27, .012) and rel(Bm / P2 * 2 * pi * xi2**2, Bm / (P2 / (2 * pi * xi2**2)), 1e-9))
fp2 = pi * xi2 * .142**2 / (2 * mu0)
check("総合2 (5) 1本が受ける力 4.1e-6 N/m、止める力の上限 1.4e-4 N/m、必要なのは 3%", rel(2e9 * P2, 4.1e-6, .01) and rel(fp2, 1.4e-4, .02) and rel(2e9 * P2 / fp2, .030, .01))
check("総合2 (6) R < 1.0e-9 Ω、磁束量子 1.1e15 本、毎秒 3.2e4 本", rel(36e-7 / 3600, 1.0e-9, 1e-6) and rel(Bm * pi * .25 / P2, 1.14e15, .002) and rel(Bm * pi * .25 / P2 * 1e-7 / 3600, 3.2e4, .015))
ex2 = log(1.13 * 275 / 9.2)
check("総合2 (7) N0V = 0.28、1割強くすると 1.4倍の 12.7 K（ln33.8=3.52、e^0.32=1.38）", rel(1 / ex2, .284, .002) and rel(ex2, 3.52, .001) and rel(1.13 * 275 / 9.2, 33.8, .002) and rel(9.2 * exp(ex2 / 11), 12.7, .003) and rel(exp(.32), 1.38, .005))
check("総合2 (8) 4.5 MJ は液体ヘリウム 1.7e3 L 分（2.6 kJ/L）", rel(4.5e6 / 2.6e3, 1.7e3, .02))

# ── よくある誤り
check("誤り 基本4：100本に分けると10倍、は 100×(a/10) の計算", 100 / 10 == 10)
check("誤り 基本8：最初の境 7.8 μT を1本ぶんとすると電荷は 4e になる", rel(h / (7.8e-6 * pi * (6.5e-6) ** 2) / e, 4.0, .003))
check("誤り 標準2：g にスピン片方の値を使うと χP が半分になる", rel(mu0 * muB**2 * 3 * 126 / (pi * kB) ** 2 / 2, 1.1e-5, .02))
check("誤り 標準5：1層ごとの角を 2π/N とすると σ は2倍、N も2倍", rel(sqrt(4), 2, 1e-9))
check("誤り 標準7：像との距離を h とすると力は16倍", 2**4 == 16)
check("誤り 発展3：n=2 の1本は、n=1 の1本の4倍で、2本に分かれれば2倍", 2**2 == 4 and 2 * 1**2 == 2)
check("誤り 発展5：V=U だから対はできない、とすると 0 だが、実際は N0(V-U*)=0.30", rel(.5 - us, .30, .002))

# ── 読み物
xm = muB / (kB * 300)
check("読み物 1章 1 T・300 K：1000個のうち磁場の向き 501.1、逆向き 498.9", rel(500 * (1 + math.tanh(xm)), 501.1, 1e-4) and rel(500 * (1 - math.tanh(xm)), 498.9, 1e-4))
check("読み物 1章 ナトリウムでは、その 1.2%（(3/2)kT/εF）", rel(1.5 * kBe * 300 / 3.14, .012, .04))
seq = [.1]
for _ in range(7):
    seq.append(math.tanh(2 * seq[-1]))
check("読み物 2章 半分の温度：0.10→0.20→0.38→0.64→…→0.96", [round(v, 2) for v in seq[:4]] == [.1, .2, .38, .64] and round(seq[-1], 2) == .96)
s2 = [.1]
for _ in range(3):
    s2.append(math.tanh(s2[-1] / 2))
check("読み物 2章 2倍の温度：0.1→0.050→0.025→0.012", np.allclose(s2, [.1, .04996, .02497, .01248], atol=1e-4))
check("読み物 2章 磁気の力 0.08 K と 1043 K（約1万3千倍）", rel(mu0 * muB**2 / (2 * pi * .25e-9**3) / kB, .08, .01) and rel(1043 / .0797, 1.3e4, .01))
cost = lambda N_: N_ * (1 - math.cos(pi / N_))
check("読み物 3章 温度4倍で8倍、波長2倍で4分の1", 4**1.5 == 8 and .5**2 == .25)
check("読み物 3章 180° を1段で 2、10段で 0.49、100段で 0.049", rel(cost(1), 2, 1e-9) and rel(cost(10), .49, .002) and rel(cost(100), .049, .01))
check("読み物 3章 鉄：300 K で 1.7%、75 K（4分の1）で 0.2%（8分の1）", rel(.017 / 8, .0021, .02))
check("読み物 4章 侵入長 37 nm：37、74、370 nm で 37%、14%、0.0045%", rel(exp(-1), .37, .01) and rel(exp(-2), .14, .04) and rel(exp(-10), 4.5e-5, .01))
check("読み物 4章 銅の輪 0.05 s、超伝導 3.2e12 s 以上は10万年", rel(4e-8 / 8e-7, .05, 1e-9) and rel(3.2e12 / 3.156e7, 1.0e5, .02))
check("読み物 5章 κ：鉛 0.45、ニオブ 1.0、合金 55（300 と 5.5 nm）、境 0.71", rel(37 / 83, .45, .01) and rel(39 / 38, 1.0, .03) and rel(300 / 5.5, 55, .01) and rel(1 / sqrt(2), .71, .005))
check("読み物 6章 Φ0=2.07e-15 Wb、地球の磁場 5e-5 T の 1 cm² に240万本ぶん、h/e は 4.14e-15", rel(Phi0, 2.07e-15, .002) and rel(5e-5 * 1e-4 / Phi0, 2.4e6, .01) and rel(h / e, 4.14e-15, .002))
check("読み物 6章 ℏωD=20 meV の 1/ωD=3.3e-14 s に、2.0e6 m/s の電子は 66 nm 進む", rel(hb / (.02 * e), 3.3e-14, .005) and rel(hb / (.02 * e) * 2e6, 66e-9, .005))
check("読み物 6章 アルミニウムの対：半径 2.3 μm の球に 1e13 個ほど、間隔は 0.18 nm", rel(4 / 3 * pi * (2.3e-6) ** 3 * 1.81e29, 9.2e12, .01) and rel((1.81e29) ** (-1 / 3), 1.8e-10, .02))
check("読み物 6章 弱い引力の指数：N0V=0.25 で 0.013 meV（40 meV の3000分の1）", rel(40 / (exp(8) - 1), .0134, .01) and rel(exp(8), 2981, .001))

print("NG の数：", ng)
sys.exit(1 if ng else 0)
