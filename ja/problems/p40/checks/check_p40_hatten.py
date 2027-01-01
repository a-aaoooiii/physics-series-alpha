#!/usr/bin/env python3
"""問題集 第40巻「量子力学Ⅲ」発展1〜5・総合1 の検算（係 丙）。
問題文の答え、解説の要になる途中の結果、「確かめ」「よくある誤り」「もう一歩」の数値を、解説の式をなぞらずに確かめる。
式は SymPy、値は数値（行列での時間発展、数値積分、微分方程式の数値解、乱数で作った状態）で確かめる。
使い方: python3 -B ja/problems/p40/checks/check_p40_hatten.py   （各行が OK なら合格）"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.linalg import expm
from scipy.special import erfc, i0

pi = math.pi
hb = 1.055e-34
me = 9.11e-31
eV = 1.60e-19
rng = np.random.default_rng(4003)
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(a, b, tol=1e-9):
    return np.max(np.abs(np.asarray(a) - np.asarray(b))) <= tol


def zero(e):
    return sp.simplify(e) == 0


def sig(v, n):
    """有効数字 n けたに四捨五入した値（丸める前の値から）。"""
    return float(f"{v:.{n - 1}e}")


# 共通：調和振動子の行列（ℓ = ħ = ω = m = 1）
D = 100
A = np.diag(np.sqrt(np.arange(1, D)), 1).astype(complex)
Ad = A.conj().T
X = (A + Ad) / math.sqrt(2)
P = 1j * (Ad - A) / math.sqrt(2)
N = np.arange(D)
En = N + 0.5
Par = np.diag((-1.0) ** N)


def coh(al):
    v = np.zeros(D, complex)
    v[0] = 1
    for n in range(1, D):
        v[n] = v[n - 1] * al / math.sqrt(n)
    return v * math.exp(-abs(al) ** 2 / 2)


def ev(v, M):
    return (v.conj() @ M @ v).real


def U(t):
    return np.exp(-1j * En * t)


def rand_state(k=12, real=False):
    v = np.zeros(D, complex)
    v[:k] = rng.normal(size=k) + (0 if real else 1j * rng.normal(size=k))
    return v / np.linalg.norm(v)


def moments(v):
    """(σx², σp², σxp)"""
    mx, mp = ev(v, X), ev(v, P)
    return ev(v, X @ X) - mx**2, ev(v, P @ P) - mp**2, ev(v, X @ P + P @ X) / 2 - mx * mp


# ══ 発展1　輪の上の不確定性関係（運動量は p1、角は θ） ══════════════════
th = sp.symbols("theta", real=True)
g = sp.Function("g")(th)
K = lambda q: -sp.I * sp.diff(q, th)
check("発展1(1) [sinθ, p] = i p1 cosθ", zero(sp.expand(sp.sin(th) * K(g) - K(sp.sin(th) * g) - sp.I * sp.cos(th) * g)))
check("発展1(2) [cosθ, p] = −i p1 sinθ", zero(sp.expand(sp.cos(th) * K(g) - K(sp.cos(th) * g) + sp.I * sp.sin(th) * g)))

M = 4096
tg = np.arange(M) / M * 2 * pi
nn = np.arange(-20, 21)


def ring(c):
    """係数 c（n = −20〜20）から σp、<cosθ>、<sinθ>、σ_sin、σ_cos、r、|ψ(0)|²（L = 2π、ħ = 1）を積分で求める。"""
    c = c / np.linalg.norm(c)
    f = np.exp(1j * np.outer(tg, nn)) @ c / math.sqrt(2 * pi)
    d = np.abs(f) ** 2 * 2 * pi / M
    mp = nn @ np.abs(c) ** 2
    sp_ = math.sqrt(max(nn**2 @ np.abs(c) ** 2 - mp**2, 0))
    C, S = d @ np.cos(tg), d @ np.sin(tg)
    ss = math.sqrt(max(d @ np.sin(tg) ** 2 - S**2, 0))
    sc = math.sqrt(max(d @ np.cos(tg) ** 2 - C**2, 0))
    return sp_, C, S, ss, sc, math.hypot(C, S), abs(f[0]) ** 2


ok1 = ok2 = ok3 = True
for _ in range(80):
    c = np.zeros(41, complex)
    c[14:27] = rng.normal(size=13) + 1j * rng.normal(size=13)
    s_, C, S, ss, sc, r, _q = ring(c)
    ok1 &= ss * s_ >= abs(C) / 2 - 1e-9 and sc * s_ >= abs(S) / 2 - 1e-9
    ok2 &= near(ss**2 + sc**2, 1 - r**2, 1e-9)
    ok3 &= s_ >= 0.5 * r / math.sqrt(1 - r * r) - 1e-9
check("発展1(1) σ_sin σp ≥ (p1/2)|<cosθ>| と、cosθ の不等式を、でたらめな状態 80 個で", ok1)
check("発展1(2) σ_sin² + σ_cos² = 1 − r²", ok2)
check("発展1(2) σp ≥ (p1/2) r/√(1 − r²) を、でたらめな状態 80 個で", ok3)
p1 = 2 * pi * hb / 1.0e-9
E1 = p1**2 / (2 * me)
check("発展1(2) p1 = 6.63×10^-25 kg·m/s、p1²/2m = 2.41×10^-19 J = 1.51 eV", sig(p1, 3) == 6.63e-25 and sig(E1, 3) == 2.41e-19 and sig(E1 / eV, 3) == 1.51)
f90 = 0.9**2 / (4 * (1 - 0.9**2))
check("発展1(2) r = 0.90：0.81/0.76 = 1.07、下限 1.6 eV", near(f90, 0.81 / 0.76) and sig(f90, 3) == 1.07 and sig(f90 * E1 / eV, 2) == 1.6)


def vonm(b, n0=0):
    f = np.exp(b * np.cos(tg) + 1j * n0 * tg)
    return np.array([np.mean(f * np.exp(-1j * q * tg)) for q in nn])


okk = True
for b in (0.0, 0.5, 2.0, -1.3):
    for n0 in (0, 3):
        s_, C, S, ss, sc, r, _q = ring(vonm(b, n0))
        c = vonm(b, n0)
        mp = nn @ np.abs(c) ** 2 / (np.abs(c) ** 2).sum()
        okk &= near(ss * s_, abs(C) / 2, 1e-7) and near(mp, n0, 1e-9) and near(S, 0, 1e-9)
check("発展1(3) ψ ∝ e^{β cosθ}e^{inθ} で等号、<p> = n p1、<sinθ> = 0（β は負でもよい）", okk)
_s, C, S, *_r = ring(vonm(8.0) * np.exp(-1j * nn * pi / 2))
check("発展1(1) θ = π/2 のまわりに集まった状態では <cosθ> = 0 で、右辺が0（原点を選び直す理由）", near(C, 0) and S > 0.95 and _s > 1)
be, s0, p0 = sp.symbols("beta s_0 p_0", real=True)
psi = sp.exp(be * sp.cos(th) + be * s0 * th + sp.I * p0 * th)
check("発展1(3) 微分方程式 λ0 p1 ψ' = (iλ0 p0 − sinθ + s0)ψ（β = 1/(λ0 p1)）の解", zero(sp.diff(psi, th) / psi - (sp.I * p0 - be * sp.sin(th) + be * s0)))
check("発展1(3) θ → θ + 2π で e^{2πβ s0} e^{2πi p0/p1} 倍", zero(sp.simplify(psi.subs(th, th + 2 * sp.pi) / psi - sp.exp(2 * sp.pi * be * s0 + 2 * sp.pi * sp.I * p0))))
s_, C, S, ss, sc, r, _q = ring(vonm(4.0))
check("発展1(3) β が大きいとガウス型（cosθ ≈ 1 − θ²/2）。β = 4 の図の山は L|ψ|² = 7.0、β = 0.5 は 2.1", zero(sp.series(sp.cos(th), th, 0, 4).removeO() - 1 + th**2 / 2) and round(math.exp(8) / i0(8), 1) == 7.0 and round(math.exp(1) / i0(1), 1) == 2.1)
c = np.zeros(41, complex)
c[20] = c[21] = 1
s_, C, S, ss, sc, r, _q = ring(c)
check("発展1 確かめ (φ0+φ1)/√2：σp = 0.50p1、r = 1/2、下限 0.29p1", near(s_, 0.5) and near(r, 0.5) and round(0.5 * 0.5 / math.sqrt(0.75), 2) == 0.29)
sth = math.sqrt(-2 * math.log(0.9))
sx = sth / (2 * pi) * 1.0e-9
check("発展1 確かめ r = 0.90 は 26° のガウス型（σx = 0.073 nm）、ħ²/8mσx² = 1.8 eV", round(math.degrees(sth)) == 26 and near(quad(lambda q: math.cos(q) * math.exp(-q * q / 2 / sth**2), -20, 20)[0] / (sth * math.sqrt(2 * pi)), 0.9, 1e-7) and sig(sx, 2) == 7.3e-11 and sig(hb**2 / (8 * me * sx**2) / eV, 2) == 1.8)
check("発展1 誤り2 σ_sin² + σ_cos² ≤ 1 だけを使うと下限 p1 r/2、r = 0.90 で 0.31 eV（1.6 eV の約5分の1）、r → 1 で p1/2 どまり（σ ≤ 1 を別々に使って足すと p1 r/2√2 で 0.15 eV）", sig(0.45**2 * E1 / eV, 2) == 0.31 and round(f90 / 0.45**2) == 5 and sig(0.9**2 / 8 * E1 / eV, 2) == 0.15)
check("発展1 誤り3 <p> = p1/2 とすると、θ = π と −π で値が iCe^{−β} と −iCe^{−β}", near(np.exp(-2.0 + 1j * pi / 2), 1j * math.exp(-2.0)) and near(np.exp(-2.0 - 1j * pi / 2), -1j * math.exp(-2.0)))
okk = True
for _ in range(12):  # もう一歩：σx σp ≥ (ħ/2)|1 − L|ψ(0)|²|（x は 0〜L のまま。積分は細かい刻みで）
    c = np.zeros(41, complex)
    c[17:24] = rng.normal(size=7) + 1j * rng.normal(size=7)
    c /= np.linalg.norm(c)
    tt = np.linspace(0, 2 * pi, 20001)
    ff = np.abs(np.exp(1j * np.outer(tt, nn)) @ c) ** 2 / (2 * pi)
    m1, m2 = np.trapezoid(tt * ff, tt), np.trapezoid(tt**2 * ff, tt)
    s_ = ring(c)[0]
    okk &= math.sqrt(m2 - m1**2) * s_ >= abs(1 - 2 * pi * ff[0]) / 2 - 1e-6
check("発展1 もう一歩 σxσp ≥ (ħ/2)|1 − L|ψ(0)|²|。φ_n では右辺 0", okk and near(1 - 2 * pi * (1 / (2 * pi)), 0))
xs, Ls = sp.symbols("x L", positive=True)
u = sp.Function("u", real=True)(xs)
v = sp.Function("v", real=True)(xs)
ps, psc = u + sp.I * v, u - sp.I * v
lhs = psc * (-sp.I) * sp.diff(xs * ps, xs)
rhs = -sp.I * sp.diff(xs * psc * ps, xs) + sp.conjugate(-sp.I) * sp.diff(psc, xs) * xs * ps
check("発展1(1) 部分積分：ψ*p(xψ) = −iħ(x|ψ|²)′ + (pψ)*xψ（端の項 −iħL|ψ(0)|²）", zero(sp.expand(lhs - rhs)))

# ══ 発展2　別の状態になりきるまでの最短時間 ══════════════════════════
okk = okd = True
for _ in range(60):
    e = rng.uniform(0, 10, 6)
    w = rng.dirichlet(np.ones(6))
    sE = math.sqrt(w @ e**2 - (w @ e) ** 2)
    ts = np.linspace(0, pi / (2 * sE), 300)
    amp = np.exp(-1j * np.outer(ts, e)) @ w
    pt = np.abs(amp) ** 2
    dp = 2 * (amp.conj() * (np.exp(-1j * np.outer(ts, e)) @ (-1j * e * w))).real
    okk &= np.all(pt >= np.cos(sE * ts) ** 2 - 1e-12)
    okd &= np.all(np.abs(dp) <= 2 * sE * np.sqrt(np.clip(pt * (1 - pt), 0, None)) + 1e-9)
check("発展2(1) |dp/dt| ≤ (2σE/ħ)√(p(1−p)) を、でたらめな状態 60 個で", okd)
check("発展2(1) p(t) ≥ cos²(σE t/ħ)（0 ≤ t ≤ πħ/2σE）", okk)
ts = np.linspace(0, 3, 50)
check("発展2(2) 2つの準位を半分ずつ（E = 1, 4）：σE = 1.5、p = cos²(σE t/ħ)", near(np.abs(0.5 * (np.exp(-1j * ts) + np.exp(-4j * ts))) ** 2, np.cos(1.5 * ts) ** 2))
v3 = np.zeros(D, complex)
v3[:3] = 1 / math.sqrt(3)
p3 = np.array([abs(np.vdot(v3, U(q) * v3)) ** 2 for q in ts])
sE3 = math.sqrt(ev(v3, np.diag(En**2)) - ev(v3, np.diag(En)) ** 2)
check("発展2(2) 3準位：p = (1 + 2cosωt)²/9、σE = √(2/3) ħω", near(p3, (1 + 2 * np.cos(ts)) ** 2 / 9) and near(sE3, math.sqrt(2 / 3)))
check("発展2(2) 直交は 2π/3 = 2.09、最短は 1.92、約 9% 遅い、σE t/ħ では 1.71", round(2 * pi / 3, 2) == 2.09 and round(pi / 2 / sE3, 2) == 1.92 and round((2 * pi / 3) / (pi / 2 / sE3) * 100 - 100) == 9 and round(2 * pi / 3 * sE3, 2) == 1.71)
al = 3.0
okk = all(near(abs(np.vdot(coh(al), U(q) * coh(al))) ** 2, math.exp(-4 * al**2 * math.sin(q / 2) ** 2), 1e-9) for q in (0.1, 0.5, 2.0, pi))
sEc = math.sqrt(ev(coh(al), np.diag(En**2)) - ev(coh(al), np.diag(En)) ** 2)
check("発展2(3) コヒーレント状態：p = exp(−4|α|² sin²(ωt/2))、σE = ħω|α|、最小は半周期の e^{−4|α|²}", okk and near(sEc, al, 1e-8))
check("発展2(3) ħ/σE のあいだに ωA·t = √2 ℓ = 2σx 進む", near(math.sqrt(2) * al / al, 2 / math.sqrt(2)))
v36 = math.exp(-36 * math.sin(1 / 6) ** 2)
check("発展2 確かめ |α| = 3 で p = 0.371、1/e = 0.368、ずれ 1%", round(v36, 3) == 0.371 and round(math.exp(-1), 3) == 0.368 and round((v36 / math.exp(-1) - 1) * 100) == 1)
aS = sp.symbols("a", positive=True)
tS = sp.symbols("t", positive=True)
check("発展2 確かめ 短い時間では、下限もコヒーレント状態も 1 − (σE t/ħ)²", zero(sp.series(sp.exp(-4 * aS**2 * sp.sin(tS / 2) ** 2), tS, 0, 3).removeO() - (1 - aS**2 * tS**2)) and zero(sp.series(sp.cos(aS * tS) ** 2, tS, 0, 3).removeO() - (1 - aS**2 * tS**2)))
wo = 2 * pi
aO = math.sqrt(1e-3 * wo * 1e-4 / (2 * hb))
lO = math.sqrt(hb / (1e-3 * wo))
check("発展2 確かめ 1.0 g・1.0 Hz・1.0 cm：|α| = 5.5×10^13、ħ/σE = 2.9×10^-15 s、進む距離 1.8×10^-16 m = √2 ℓ", sig(aO, 2) == 5.5e13 and sig(1 / (wo * aO), 2) == 2.9e-15 and sig(wo * 1e-2 / (wo * aO), 2) == 1.8e-16 and abs(wo * 1e-2 / (wo * aO) / (math.sqrt(2) * lO) - 1) < 1e-9)
check("発展2 誤り1 T ≥ ħ/σE は2準位の π/2 = 1.57 倍より短い／誤り2 σE = ħω なら ωt = 1.57", round(pi / 2, 2) == 1.57)
check("発展2 誤り3 1周期で p = 1、近似の式ではほとんど 0", near(math.exp(-4 * 9 * math.sin(pi) ** 2), 1) and math.exp(-9 * (2 * pi) ** 2) < 1e-100)
okk = True
for _ in range(200):  # もう一歩：直交する時刻があれば、πħ/2D 以上（D = 平均 − 最低）
    k1, k2, k3 = sorted(rng.integers(0, 8, 3))
    w = rng.dirichlet(np.ones(3))
    e = np.array([k1, k2, k3], float)
    ts2 = np.linspace(1e-3, 2 * pi, 4000)
    pt = np.abs(np.exp(-1j * np.outer(ts2, e)) @ w) ** 2
    Dm = w @ e - e.min()
    if Dm > 0 and pt.min() < 1e-6:
        okk &= ts2[pt.argmin()] >= pi / (2 * Dm) - 1e-2
check("発展2 もう一歩 πħ/(2D) も下限（3準位を重みを変えて。2準位半々では D = σE）", okk and near((0 + 3) / 2, 1.5))

# ══ 発展3　広がる波束の不確かさは、増えたのか（ħ = m = 1） ═══════════════
okk = True
for _ in range(40):
    a_, b_, c_ = moments(rand_state())
    okk &= a_ * b_ - c_**2 >= 0.25 - 1e-9
check("発展3(1) G ≥ ħ²/4 を、でたらめな状態 40 個で。基底状態で等号", okk and near(moments(coh(0))[0] * moments(coh(0))[1] - moments(coh(0))[2] ** 2, 0.25))
vv = rand_state()
uu, ww = X @ vv - ev(vv, X) * vv, P @ vv - ev(vv, P) * vv
check("発展3(1) <u|v> = σxp + iħ/2", near(np.vdot(uu, ww), moments(vv)[2] + 0.5j))
a1, b1, c1, kk, mm = sp.symbols("a1 b1 c1 k m", real=True)
check("発展3(2) 3つの変わり方を入れると dG/dt = 0", zero((2 * c1 / mm) * b1 + a1 * (-2 * kk * c1) - 2 * c1 * (b1 / mm - kk * a1)))
okk = True
for kv in (1.0, 0.0, -0.6):  # 運動方程式を解かずに、H = p²/2 + kx²/2 − Fx の行列で時間発展
    H = P @ P / 2 + kv * X @ X / 2 - 0.4 * X
    v0 = rand_state(6)
    q = 0.25
    v1 = expm(-1j * H * q) @ v0
    m0, m1_ = moments(v0), moments(v1)
    h = 1e-4
    vp, vm = expm(-1j * H * h) @ v0, expm(1j * H * h) @ v0
    d = [(x1 - x0) / (2 * h) for x1, x0 in zip(moments(vp), moments(vm))]
    okk &= near(m0[0] * m0[1] - m0[2] ** 2, m1_[0] * m1_[1] - m1_[2] ** 2, 1e-5)
    okk &= near(d, [2 * m0[2], -2 * kv * m0[2], m0[1] - kv * m0[0]], 1e-5)
check("発展3(2) k = 1、0、−0.6（F = 0.4）で、行列の時間発展でも G は一定、3つの式も合う", okk)
sg, tau = sp.symbols("sigma tau", positive=True)
hS, mS, tT = sp.symbols("hbar m_ t", positive=True)
t0 = 2 * mS * sg**2 / hS
s2p = hS**2 / (4 * sg**2)
sxp = s2p / mS * tT
s2x = sg**2 + s2p / mS**2 * tT**2
check("発展3(3) σp = mσ/t0、σxp = ħτ/2、σx² = σ²(1 + τ²)", zero(s2p - (mS * sg / t0) ** 2) and zero(sxp - hS / 2 * tT / t0) and zero(s2x - sg**2 * (1 + (tT / t0) ** 2)))
check("発展3(3) G = ħ²/4、σx²σp² = (ħ²/4)(1 + τ²)", zero(s2x * s2p - sxp**2 - hS**2 / 4) and zero(s2x * s2p - hS**2 / 4 * (1 + (tT / t0) ** 2)))
KS = sp.symbols("K", real=True)
fin = s2x + 2 * (sxp - KS * s2x) * tT / mS + (s2p - 2 * KS * sxp + KS**2 * s2x) * tT**2 / mS**2
sol = sp.solve(sp.Eq(fin, sg**2), KS)
want = [2 * mS / tT, 2 * mS / tT * (tT / t0) ** 2 / (1 + (tT / t0) ** 2)]
check("発展3(3) 幅が σ に戻る K は2つ：2m/t と (2m/t)τ²/(1+τ²)", len(sol) == 2 and all(any(zero(a - b) for a in sol) for b in want))
ss_ = sp.symbols("s", real=True)
check("発展3(3) 因数分解 (1+τ²)s² + 2τ²s + τ² − 1 = (s+1)((1+τ²)s + τ² − 1)", zero(sp.expand((1 + tau**2) * ss_**2 + 2 * tau**2 * ss_ + tau**2 - 1 - (ss_ + 1) * ((1 + tau**2) * ss_ + tau**2 - 1))))
K1, K2 = want
af2 = (sp.simplify(s2p - 2 * K2 * sxp + K2**2 * s2x), sp.simplify(sxp - K2 * s2x))
check("発展3(3) K2 = 2σxp/σx²、σp² はそのまま、σxp は符号だけ変わり、t 後に σxp = 0", zero(K2 - 2 * sxp / s2x) and zero(af2[0] - s2p) and zero(af2[1] + sxp) and zero(af2[1] + af2[0] * tT / mS))
F1 = sp.Matrix([[1, tT / mS], [0, 1]])
Mk = F1 * sp.Matrix([[1, 0], [-K1, 1]]) * F1
check("発展3(3) K1：x → −x、p → −p − (2m/t)x。σp² は 4m²σ²/t² 増える", zero(Mk[0, 0] + 1) and zero(Mk[0, 1]) and zero(Mk[1, 0] + 2 * mS / tT) and zero(Mk[1, 1] + 1))
sub1 = {tT: t0}
check("発展3 誤り2 t = t0 で K1 のあと σp は √5 倍", zero((s2p + 4 * mS**2 * sg**2 / tT**2).subs(sub1) / s2p - 5))
wid = lambda Mat: sp.simplify((Mat[0, 0] ** 2 * sg**2 + Mat[0, 1] ** 2 * s2p).subs(sub1) / sg**2)
Mk2 = F1 * sp.Matrix([[1, 0], [-K2, 1]]) * F1
check("発展3 誤り3 さらに t0 待つと、K2 では √2 σ、K1 では √10 σ", wid(F1 * Mk2) == 2 and wid(F1 * Mk) == 10)
q = sp.symbols("q")
lin = sp.solve(sp.Eq((1 + tau**2) + 2 * (tau**2 - (1 + tau**2) * q) + tau**2, 1), q)
check("発展3 誤り2 σp を変えずに解くと K2 だけ", len(lin) == 1 and zero(lin[0] - 2 * tau**2 / (1 + tau**2)))
check("発展3 確かめ t = t0：σx = √2σ、σxp = ħ/2、K2 = m/t0、q = 1、広がり σp t0/m = σ", zero(s2x.subs(sub1) - 2 * sg**2) and zero(sxp.subs(sub1) - hS / 2) and zero(K2.subs(sub1) - mS / t0) and zero(s2p * t0**2 / mS**2 - sg**2))
check("発展3 確かめ t → 0 で K2 ≈ 2mt/t0²、t → ∞ で K2 → 2m/t", sp.limit(K2 / (2 * mS * tT / t0**2), tT, 0) == 1 and sp.limit(K2 / K1, tT, sp.oo) == 1)
check("発展3 確かめ 基底状態 σx² = ħ/2mω、σp² = mħω/2 で kσx² = σp²/m", near(moments(coh(0)), [0.5, 0.5, 0]))
ph = np.linspace(0, 2 * pi, 20001)
for nm, e_ in (("(b)", (np.cos(ph) + 1.5 * np.sin(ph), np.sin(ph))), ("(c)", (np.cos(ph) - 1.5 * np.sin(ph), np.sin(ph)))):
    area = abs(np.trapezoid(e_[0] * np.gradient(e_[1], ph), ph))
    sgn = 1 if nm == "(b)" else -1
    on = e_[0] ** 2 - 2 * sgn * 1.5 * e_[0] * e_[1] + (1 + 1.5**2) * e_[1] ** 2
    check(f"発展3 図1 {nm} は楕円の式を満たし、面積 π（σ·ħ/2σ を単位。つまり πħ/2）", near(area, pi, 1e-5) and near(on, 1, 1e-9) and near(e_[0].max(), math.sqrt(1 + 2.25), 1e-6))
H3 = P @ P / 2 + X @ X / 2 + 0.1 * X @ X @ X
v0 = rand_state(4)
g0 = moments(v0)
g1 = moments(expm(-1j * H3 * 0.8) @ v0)
check("発展3 もう一歩 x³ の項があると G は一定でない", abs(g0[0] * g0[1] - g0[2] ** 2 - (g1[0] * g1[1] - g1[2] ** 2)) > 1e-3)

# ══ 発展4　井戸を、積に分けて解く ═════════════════════════════════
x = sp.symbols("x", real=True)
ka, k, m, h_ = sp.symbols("kappa k m hbar", positive=True)
f = sp.Function("f")(x)
hyp = lambda e: sp.simplify(sp.expand(e).rewrite(sp.exp))


def ops(c):
    W = c * ka * sp.tanh(ka * x)
    return (lambda g_: h_ / sp.sqrt(2 * m) * (W * g_ + sp.diff(g_, x))), (lambda g_: h_ / sp.sqrt(2 * m) * (W * g_ - sp.diff(g_, x)))


Kin = lambda g_: -(h_**2) / (2 * m) * sp.diff(g_, x, 2)
sech2 = 1 / sp.cosh(ka * x) ** 2
V = -(h_**2) * ka**2 / m * sech2
e0 = h_**2 * ka**2 / (2 * m)
Ao, Ado = ops(1)
check("発展4(1) A†A = H + ħ²κ²/2m、AA† = p²/2m + ħ²κ²/2m", hyp(Ado(Ao(f)) - (Kin(f) + V * f + e0 * f)) == 0 and hyp(Ao(Ado(f)) - (Kin(f) + e0 * f)) == 0)
ph0 = sp.sqrt(ka / 2) / sp.cosh(ka * x)
check("発展4(1) Aφ0 = 0、規格化、Hφ0 = −(ħ²κ²/2m)φ0", hyp(Ao(ph0)) == 0 and near(quad(lambda s: 0.5 / math.cosh(s) ** 2, -30, 30)[0], 1) and hyp(Kin(ph0) + V * ph0 + e0 * ph0) == 0)
check("発展4 確かめ φ0″ = κ²(1 − 2/cosh²κx)φ0", hyp(sp.diff(ph0, x, 2) - ka**2 * (1 - 2 * sech2) * ph0) == 0)
gx = np.linspace(-20, 20, 1601)
dx = gx[1] - gx[0]


def bound(depth):
    """深さ depth·ħ²κ²/m の井戸の、差分の行列の負の固有値（ħ²κ²/m を単位）。"""
    Hm = np.diag(1 / dx**2 - depth / np.cosh(gx) ** 2) - np.diag(np.full(len(gx) - 1, 0.5 / dx**2), 1) - np.diag(np.full(len(gx) - 1, 0.5 / dx**2), -1)
    w = np.linalg.eigvalsh(Hm)
    return w[w < -1e-3]


b1_, b3_ = bound(1), bound(3)
check("発展4(2) 差分の行列でも、束縛状態は1つだけで −ħ²κ²/2m", len(b1_) == 1 and near(b1_[0], -0.5, 1e-3))
check("発展4 もう一歩 深さ3倍の井戸の束縛状態は2つ（−2 と −1/2）", len(b3_) == 2 and near(b3_, [-2, -0.5], 5e-3))
pk = (ka * sp.tanh(ka * x) - sp.I * k) * sp.exp(sp.I * k * x)
check("発展4(3) A†e^{ikx} ∝ (κ tanhκx − ik)e^{ikx} は、エネルギー ħ²k²/2m の固有関数", hyp((Ado(sp.exp(sp.I * k * x)) - h_ / sp.sqrt(2 * m) * pk) * sp.exp(-sp.I * k * x)) == 0 and hyp((Kin(pk) + V * pk - h_**2 * k**2 / (2 * m) * pk) * sp.exp(-sp.I * k * x)) == 0)
tk = (ka - sp.I * k) / (-(ka + sp.I * k))
check("発展4(3) t = (k + iκ)/(k − iκ)、|t| = 1、t = e^{2iδ}（tanδ = κ/k）", zero(tk - (k + sp.I * ka) / (k - sp.I * ka)) and near((2 + 1.3j) / (2 - 1.3j), np.exp(2j * math.atan(0.65))))
check("発展4(3) −2 dδ/dk = 2κ/(k² + κ²)", zero(-2 * sp.diff(sp.atan(ka / k), k) - 2 * ka / (k**2 + ka**2)))


def scatter(q, Vf, half=14):
    """右端を e^{iqx} として左へ解き、(r, t) を返す（ħ = m = κ = 1）。"""
    so = solve_ivp(lambda s, y: [y[1], 2 * (Vf(s) - q * q / 2) * y[0]], [half, -half], [np.exp(1j * q * half), 1j * q * np.exp(1j * q * half)], rtol=1e-11, atol=1e-12)
    y0, y1 = so.y[0, -1], so.y[1, -1]
    ap = (y0 + y1 / (1j * q)) / 2 * np.exp(1j * q * half)
    am = (y0 - y1 / (1j * q)) / 2 * np.exp(-1j * q * half)
    return am / ap, 1 / ap


okk = True
for q in (0.3, 0.5, 1, 2):
    r_, t_ = scatter(q, lambda s: -1 / math.cosh(s) ** 2)
    okk &= abs(r_) < 1e-5 and near(t_, (q + 1j) / (q - 1j), 1e-5)
check("発展4(3) 微分方程式を数値で解いても r = 0、t = (k + iκ)/(k − iκ)", okk)
R05 = abs(scatter(0.5, lambda s: -0.5 / math.cosh(s) ** 2)[0]) ** 2
check("発展4 誤り3 深さ半分、k = 0.5κ の反射率は 0.14", round(R05, 2) == 0.14)
check("発展4 もう一歩 深さ3倍でも反射率 0", max(abs(scatter(q, lambda s: -3 / math.cosh(s) ** 2)[0]) for q in (0.3, 1, 2)) < 1e-4)
A2, A2d = ops(2)
check("発展4 もう一歩 ħκ → 2ħκ で、深さ3倍の井戸と、この問題の井戸が結びつく", hyp(A2d(A2(f)) - (Kin(f) + 3 * V * f + 4 * e0 * f)) == 0 and hyp(A2(A2d(f)) - (Kin(f) + V * f + 4 * e0 * f)) == 0)
check("発展4 確かめ 古典の前へ出る距離 ∫|V|/(mv²)dx = 2κ/k²", near(quad(lambda s: 1 / math.cosh(s) ** 2, -30, 30)[0] / 9, 2 / 9))
q = 30.0  # 速い古典の粒子を、井戸を通るあいだの道のりの差で直接
adv = quad(lambda s: 1 - 1 / math.sqrt(1 + 2 / (q * q * math.cosh(s) ** 2)), -30, 30)[0]
check("発展4 確かめ 古典の粒子の時間の差から求めた距離も、速いと 2κ/k²", abs(adv / (2 / q**2) - 1) < 0.01)
check("発展4 確かめ k = κ：t = i（90°）、1/κ だけ前", near((1 + 1j) / (1 - 1j), 1j) and near(2 / (1 + 1), 1))
check("発展4 誤り1 交換子を忘れると 1/cosh² の深さが V の半分", zero(h_**2 * ka**2 / (2 * m) - h_**2 * ka**2 / m / 2))
check("発展4 誤り2 A を使うと t = (k − iκ)/(k + iκ)", zero((ka + sp.I * k) / (-ka + sp.I * k) - (k - sp.I * ka) / (k + sp.I * ka)))
be1 = 1.0  # デルタ関数の井戸 β = κ/k = 1
td, rd = 1 / (1 - 1j * be1), 1j * be1 / (1 - 1j * be1)
xx = np.linspace(-4, 0, 50)
check("発展4(3) デルタ関数の井戸は E = E_b で反射率 1/2。図1の右の曲線 1.5 − cos2kx + sin2kx、右側 0.5", near(abs(rd) ** 2, 0.5) and near(np.abs(np.exp(1j * xx) + rd * np.exp(-1j * xx)) ** 2, 1.5 - np.cos(2 * xx) + np.sin(2 * xx)) and near(abs(td) ** 2, 0.5))
check("発展4 図1 この井戸の |φ|² = (k² + κ²tanh²κx)/(k² + κ²)", near(np.abs(np.tanh(xx) - 1j) ** 2 / 2, (1 + np.tanh(xx) ** 2) / 2))

# ══ 発展5　2回目の位置は、どこまで言い当てられるか ═══════════════════
okk = okr = True
B = 60
for _ in range(40):
    v = rand_state()
    vr = rand_state(real=True)
    for q in (0.2, 1.0, 3.0):
        Xt = X + q * P
        s_t = math.sqrt(ev(v, Xt @ Xt) - ev(v, Xt) ** 2)
        okk &= math.sqrt(moments(v)[0]) * s_t >= q / 2 - 1e-9
        okr &= ev(vr, Xt @ Xt) - ev(vr, Xt) ** 2 >= q - 1e-9
check("発展5(1) 自由な粒子：σx(0)σx(t) ≥ ħt/2m を、でたらめな状態 40 個で", okk)
check("発展5 誤り1 実数の波動関数なら σx(t) ≥ √(ħt/m)（ガウス型でなくても）", okr)
check("発展5(1) [x_H(t), x] = −iħt/m（関数にかけて）", zero(sp.expand(tT / m * (-sp.I * h_) * (sp.diff(x * f, x) - x * sp.diff(f, x)) + sp.I * h_ * tT / m * f)))
mir, ele = math.sqrt(hb * 1e-3 / 20), math.sqrt(hb * 1e-15 / (2 * me))
check("発展5(1) 鏡 √(5.275×10^-39) = 7.3×10^-20 m、電子 √(5.79×10^-20) = 2.4×10^-10 m", near(mir**2 / 5.275e-39, 1) and sig(mir, 2) == 7.3e-20 and sig(ele**2, 3) == 5.79e-20 and sig(ele, 2) == 2.4e-10)
okk = True
for q in (0.4, pi / 2, pi, 2.0):
    Ut = np.diag(U(q))
    Xh = Ut.conj().T @ X @ Ut
    Ph = Ut.conj().T @ P @ Ut
    okk &= near(Xh, X * math.cos(q) + P * math.sin(q)) and near(Ph, P * math.cos(q) - X * math.sin(q))
    okk &= near((Xh @ X - X @ Xh)[:B, :B], -1j * math.sin(q) * np.eye(B))
check("発展5(2) ばね：x_H・p_H の式と [x_H, x] = −(iħ/mω) sinωt（U†xU を行列で）", okk)
Ut = np.diag(U(pi))
check("発展5(2) 半周期で x_H = −x、p_H = −p（下限は (ℓ²/2)|sinωt| = 0）", near(Ut.conj().T @ X @ Ut, -X) and near(Ut.conj().T @ P @ Ut, -P))
sp0 = 1 / (2 * 0.1)
check("発展5(2) σx(0) = ℓ/10：σp ≥ 5ħ/ℓ、E ≥ 12.5 + 1/200 = 12.5ħω（ħω/2 の約25倍）、4分の1周期で 5ℓ（50倍）", near(sp0, 5) and near(sp0**2 / 2, 12.5) and near(0.01 / 2, 1 / 200) and round((12.5 + 0.005) / 0.5) == 25 and near(sp0 / 0.1, 50))
Fv, q = 0.7, 0.5  # 一様な力：小さい時間の行列の時間発展（低い準位だけで比べる）
UF = expm(-1j * (P @ P / 2 - Fv * X) * q)
XF, PF = UF.conj().T @ X @ UF, UF.conj().T @ P @ UF
b = 12
check("発展5(3) 一様な力：p_H = p + Ft、x_H = x + pt/m + Ft²/2m", near(PF[:b, :b], (P + Fv * q * np.eye(D))[:b, :b], 1e-6) and near(XF[:b, :b], (X + q * P + Fv * q * q / 2 * np.eye(D))[:b, :b], 1e-6))
check("発展5(3) [p_H, p] = 0 だが [p, H] ≠ 0（保存されない）", near(((P + 0.35 * np.eye(D)) @ P - P @ (P + 0.35 * np.eye(D))), 0) and np.abs((P @ (-Fv * X) - (-Fv * X) @ P)[:b, :b]).max() > 0.5)
sS, lam = sp.symbols("sigma_ lambda", positive=True)
pse = sp.exp(-(x**2) / (4 * sS**2) - sp.I * m * x**2 / (2 * h_ * tT))
xh = sp.simplify((x * pse + tT / m * (-sp.I * h_) * sp.diff(pse, x)) / pse)
check("発展5 もう一歩 等号の状態：x_Hψ = (iħt/2mσ²)xψ なので σx(t) = ħt/(2mσ)。σ = √(ħt/2m) で2つとも同じ", zero(xh - sp.I * h_ * tT / (2 * m * sS**2) * x) and zero((h_ * tT / (2 * m * sS)).subs(sS, sp.sqrt(h_ * tT / (2 * m))) - sp.sqrt(h_ * tT / (2 * m))))
check("発展5 誤り1 その σx(t) = √(ħt/2m) は √(ħt/m) より小さい", math.sqrt(0.5) < 1)
s1 = sp.symbols("s1", positive=True)
gm = s1**2 + (h_ * tT / (2 * m * s1)) ** 2
check("発展5 誤り1 実数のガウス型での最小は √(ħt/m)", zero(sp.diff(gm, s1).subs(s1, sp.sqrt(h_ * tT / (2 * m)))) and zero(gm.subs(s1, sp.sqrt(h_ * tT / (2 * m))) - h_ * tT / m))
check("発展5 確かめ σ²t/t0 = ħt/2m、ω → 0 で |sinωt|/ω → t", zero(sg**2 * tT / t0 - hS * tT / (2 * mS)) and sp.limit(sp.sin(aS * tT) / aS, aS, 0) == tT)

# ══ 総合1　右にも左にもいる振動 ═══════════════════════════════════
al, ee = 2.0, math.exp(-8)
Rk, Lk = coh(al), coh(-al)
C_ = (Rk + Lk) / np.linalg.norm(Rk + Lk)
Cd = (Rk - Lk) / np.linalg.norm(Rk - Lk)
A0 = 2 * math.sqrt(2)
check("総合1 e^{−8} = 3.4×10^-4、A = 2.8ℓ", sig(ee, 2) == 3.4e-4 and round(A0, 1) == 2.8)
check("総合1(1) <−α|α> = e^{−2α²}、N² = 1/(2(1 + e^{−2α²}))", near(np.vdot(Lk, Rk), ee) and near(1 / np.linalg.norm(Rk + Lk) ** 2, 1 / (2 * (1 + ee))))
check("総合1(2) P|α> = |−α>、P|C> = |C>、奇数の n は 0", near(Par @ Rk, Lk) and near(Par @ C_, C_) and near(C_[1::2], 0))
pn = np.abs(C_) ** 2
check("総合1(2) P(0), P(2), P(4), P(6) = 0.037、0.29、0.39、0.21", [round(pn[0], 3), round(pn[2], 2), round(pn[4], 2), round(pn[6], 2)] == [0.037, 0.29, 0.39, 0.21])
check("総合1(2) 前の数 0.0366、4^n/n! = 1、8、10.7、5.69。0.0183 を使っても同じ2けた", round(2 * math.exp(-4) / (1 + ee), 4) == 0.0366 and round(256 / 24, 1) == 10.7 and round(4096 / 720, 2) == 5.69 and [round(0.0366 * z, 2) for z in (8, 256 / 24, 4096 / 720)] == [0.29, 0.39, 0.21])
ts = np.linspace(0, 2 * pi, 13)
check("総合1(3) パリティは +1 のまま、<x> = <p> = 0", all(near(ev(C_ * U(q), Par), 1) and near([ev(C_ * U(q), X), ev(C_ * U(q), P)], 0) for q in ts))
check("総合1(3) <x²> = (ℓ²/2)(1 + 2α² tanhα² + 2α² cos2ωt)、<a†a> = α² tanhα²", near([ev(C_ * U(q), X @ X) for q in ts], 0.5 * (1 + 8 * math.tanh(4) + 8 * np.cos(2 * ts)), 1e-8) and near(ev(C_, np.diag(N)), 4 * math.tanh(4)))
xg = np.linspace(-10, 10, 2001)
Hn = [np.exp(-(xg**2) / 2) / pi**0.25]
Hn.append(math.sqrt(2) * xg * Hn[0])
for q in range(2, D):
    Hn.append(math.sqrt(2 / q) * xg * Hn[q - 1] - math.sqrt((q - 1) / q) * Hn[q - 2])
Hn = np.array(Hn)
dens = lambda v, q: np.abs((v * U(q)) @ Hn) ** 2


def model(q):
    a_, b_ = A0 * math.cos(q), A0 * math.sin(q)
    return (np.exp(-((xg - a_) ** 2)) + np.exp(-((xg + a_) ** 2)) + 2 * np.exp(-(xg**2) - a_**2) * np.cos(2 * b_ * xg)) / (2 * math.sqrt(pi) * (1 + ee))


check("総合1(4) T/4 の確率密度の式", near(dens(C_, pi / 2), np.exp(-(xg**2)) / math.sqrt(pi) * (1 + np.cos(2 * A0 * xg)) / (1 + ee), 1e-8))
check("総合1(4) 図1の曲線（0、T/8、T/4）は、固有関数を足した時間発展と一致", all(near(dens(C_, q), model(q), 1e-8) for q in (0, pi / 4, pi / 2)))
mp_ = np.array([np.trapezoid(np.exp(-1j * q * xg) * (C_ @ Hn), xg) for q in (0.0, 0.6, 1.7)]) / math.sqrt(2 * pi)
check("総合1(4) 運動量表示 2N g(p) cos(pA/ħ)、g² = (ℓ/√πħ)e^{−ℓ²p²/ħ²}", near(np.abs(mp_) ** 2, [4 / (2 * (1 + ee)) * math.exp(-q * q) / math.sqrt(pi) * math.cos(q * A0) ** 2 for q in (0.0, 0.6, 1.7)], 1e-8))
check("総合1(4) 縞の間隔 πℓ²/A = πℓ/(√2α) = 1.1ℓ、T/8 の中心は ±2ℓ", round(pi / A0, 1) == 1.1 and near(pi / A0, pi / (math.sqrt(2) * al)) and near(A0 * math.cos(pi / 4), 2))
m8 = model(pi / 4) / model(pi / 4).max()
check("総合1(4) T/8 のまんなかの値は、山の高さの 0.07 倍。まんなかの上下は山の 0.2% 以下で、縞は見えない", round(m8[1000], 2) == 0.07 and np.ptp(m8[1000 - 22:1000 + 23]) < 2e-3 and np.all(np.diff(m8[1000 + 22:1000 + 190]) > 0))
tail = 0.5 * erfc(A0)
check("総合1(5) |−α> が x > 0 に見つかる確率 3×10^-5、右の確率は 1/2", sig(tail, 1) == 3e-5 and near(np.trapezoid(dens(C_, 0)[1000:], xg[1000:]), 0.5, 1e-6))
after = np.where(xg > 0, (C_ @ Hn).real, 0)
after = after / math.sqrt(np.trapezoid(after**2, xg))
check("総合1(5) 射影したあとの状態と |α> の重なりの2乗は 1 − 10^-4 以上", np.trapezoid(after * (Rk @ Hn).real, xg) ** 2 > 1 - 1e-4)
check("総合1(5) T/4 後は縞のない e^{−x²/ℓ²}/(√πℓ)、パリティの期待値 e^{−8}", near(dens(Rk, pi / 2), np.exp(-(xg**2)) / math.sqrt(pi), 1e-8) and near(ev(Rk, Par), ee))
MX = np.array([[np.vdot(a_, X @ b_) for b_ in (C_, Cd)] for a_ in (C_, Cd)])
MP = np.array([[np.vdot(a_, Par @ b_) for b_ in (C_, Cd)] for a_ in (C_, Cd)])
check("総合1(6) x の行列 (0, A; A, 0)、P の行列 (1, 0; 0, −1)", near(MX, [[0, A0], [A0, 0]], 1e-5) and near(MP, [[1, 0], [0, -1]]))
XX, PP = np.array([[0, 1], [1, 0]]), np.diag([1, -1])
check("総合1(6) XP = (0, −A; A, 0)、PX = (0, A; −A, 0)、固有ケット (|C> ± |C′>)/√2 = |±α>", near(XX @ PP, [[0, -1], [1, 0]]) and near(PP @ XX, [[0, 1], [-1, 0]]) and near((C_ + Cd) / math.sqrt(2), Rk, 1e-3) and near((C_ - Cd) / math.sqrt(2), Lk, 1e-3))
mix = lambda q: (dens(Rk, q) + dens(Lk, q)) / 2
cross = dens(C_, 0) - mix(0) / (1 + ee)  # 2つの波動関数の積の項
check("総合1(7) 時刻0：積の項は x = 0 で最大で、山の高さの 2e^{−8} = 7×10^-4 倍。でたらめな集まりとの差も山の 0.1% より小さい", cross.argmax() == 1000 and near(cross[1000] / dens(C_, 0).max(), 2 * ee, 1e-6) and sig(2 * ee, 1) == 7e-4 and np.abs(dens(C_, 0) - mix(0)).max() < 1e-3 * mix(0).max())
check("総合1(7) T/4：でたらめな集まりは縞のない山、|C> の縞の谷は 0", near(mix(pi / 2), np.exp(-(xg**2)) / math.sqrt(pi), 1e-8) and dens(C_, pi / 2)[1000 + 50:1000 + 62].min() < 1e-3)
check("総合1(7) n：でたらめな集まりで奇数が出る確率 (1 − e^{−8})/2 = 0.50", near(np.sum(np.abs(Rk[1::2]) ** 2), (1 - ee) / 2) and round((1 - ee) / 2, 2) == 0.50)
fr = pi * hb / (1e-3 * 2 * pi * 1e-2)
check("総合1(8) 縞の間隔 5.3×10^-30 m（10^-15 m より 14 けた小さい）、T/4 = 0.25 s", sig(fr, 2) == 5.3e-30 and int(math.log10(1e-15 / fr)) == 14 and near(1 / 1.0 / 4, 0.25))
check("総合1 確かめ 確率の和 0.93、n = 8 は 0.06、<x²> は 8.5ℓ² と 0.50ℓ²（A² + ℓ²/2 = 8.5）", round(pn[0] + pn[2] + pn[4] + pn[6], 2) == 0.93 and round(pn[8], 2) == 0.06 and round(ev(C_, X @ X), 1) == 8.5 and round(ev(C_ * U(pi / 2), X @ X), 2) == 0.50 and near(A0**2 + 0.5, 8.5))
v0 = coh(1e-3) + coh(-1e-3)
check("総合1 確かめ α → 0 で N² → 1/4、|C> → |0>、<x²> → ℓ²/2", near(1 / np.linalg.norm(v0) ** 2, 0.25, 1e-5) and near(abs(v0[0]) / np.linalg.norm(v0), 1, 1e-6) and near(0.5 * (1 + 0 + 0), 0.5))
check("総合1 誤り1 x = 0 の値：正しくは 1.13/ℓ、確率を足すと 0.56/ℓ", round(dens(C_, pi / 2)[1000], 2) == 1.13 and round(mix(pi / 2)[1000], 2) == 0.56)
check("総合1 誤り3 N = 1/√2 とのずれは α = 2 で 0.02%、α = 0.5 では N² = 0.31", round((1 - 1 / math.sqrt(1 + ee)) * 100, 2) == 0.02 and round(1 / (2 * (1 + math.exp(-0.5))), 2) == 0.31)

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
