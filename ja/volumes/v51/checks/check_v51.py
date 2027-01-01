#!/usr/bin/env python3
"""第51巻「場の量子論入門Ⅱ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v51/checks/check_v51.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math

import sympy as sp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(expr):
    if isinstance(expr, sp.MatrixBase):
        return all(zero(x) for x in expr)
    e = sp.simplify(expr)
    if e == 0:
        return True
    return sp.simplify(sp.expand_trig(e.rewrite(sp.sin))) == 0 or sp.simplify(sp.expand_trig(e.rewrite(sp.cos))) == 0


def rel(val, ref, tol):
    return abs(val - ref) <= tol * abs(ref)


t, x, y, z = sp.symbols('t x y z', real=True)
m = sp.Symbol('m', positive=True)
X3 = (x, y, z)

# ── 第1節 場のラグランジアン ──
ph = sp.Function('phi', real=True)(x, y, z, t)
phd, g1, g2, g3, phv = sp.symbols('phid g1 g2 g3 phiv', real=True)
Lsym = phd ** 2 / 2 - (g1 ** 2 + g2 ** 2 + g3 ** 2) / 2 - m ** 2 * phv ** 2 / 2
subs_ = {phd: sp.diff(ph, t), g1: sp.diff(ph, x), g2: sp.diff(ph, y), g3: sp.diff(ph, z), phv: ph}
EL = (sp.diff(sp.diff(Lsym, phd).subs(subs_), t) + sum((sp.diff(sp.diff(Lsym, gi).subs(subs_), X3[i]) for i, gi in enumerate((g1, g2, g3))), sp.Integer(0))
      - sp.diff(Lsym, phv).subs(subs_))
KG = sp.diff(ph, t, 2) - sum((sp.diff(ph, v_, 2) for v_ in X3), sp.Integer(0)) + m ** 2 * ph
check("1 ステップ2・定義 場のオイラー-ラグランジュ方程式 → φ̈ − ∇²φ + m²φ = 0", zero(sp.expand(EL - KG)))
eta = sp.diag(-1, 1, 1, 1)
dph = sp.Matrix([sp.diff(ph, t), sp.diff(ph, x), sp.diff(ph, y), sp.diff(ph, z)])
check("1 定義 −(1/2)∂_μφ∂^μφ = (1/2)φ̇² − (1/2)(∇φ)²（η = diag(−1,1,1,1)）",
      zero(sp.expand(-(dph.T * eta * dph)[0] / 2 - (sp.diff(ph, t) ** 2 / 2 - sum((sp.diff(ph, v_) ** 2 for v_ in X3), sp.Integer(0)) / 2))))
Hd = (sp.diff(ph, t) ** 2 / 2 + sum((sp.diff(ph, v_) ** 2 for v_ in X3), sp.Integer(0)) / 2 + m ** 2 * ph ** 2 / 2)
dHdt = sp.diff(Hd, t)
# 全微分を除いて φ̇(KG) に等しい：dℋ/dt − φ̇·KG = ∇·(φ̇ ∇φ)
divflux = sum((sp.diff(sp.diff(ph, t) * sp.diff(ph, v_), v_) for v_ in X3), sp.Integer(0))
check("1 ステップ4・定理 dℋ/dt = φ̇(φ̈ − ∇²φ + m²φ) + ∇·(φ̇∇φ)（積分すると dH/dt = 0）", zero(sp.expand(dHdt - sp.diff(ph, t) * KG - divflux)))
A_, w_, k_ = sp.symbols('A omega k', positive=True)
check("1 式を読む 一様な場 A cos mt の ℋ = m²A²/2（一定）", zero(sp.simplify((sp.diff(A_ * sp.cos(m * t), t) ** 2 + m ** 2 * (A_ * sp.cos(m * t)) ** 2) / 2 - m ** 2 * A_ ** 2 / 2)))
pc = sp.Function('phi')(x, y, z, t)
j0 = sp.I * (sp.conjugate(pc) * sp.diff(pc, t) - pc * sp.diff(sp.conjugate(pc), t))
jv = [-sp.I * (sp.conjugate(pc) * sp.diff(pc, v_) - pc * sp.diff(sp.conjugate(pc), v_)) for v_ in X3]
lap = lambda f: sum((sp.diff(f, v_, 2) for v_ in X3), sp.Integer(0))
dj0 = sp.diff(j0, t).subs({sp.diff(pc, t, 2): lap(pc) - m ** 2 * pc, sp.diff(sp.conjugate(pc), t, 2): lap(sp.conjugate(pc)) - m ** 2 * sp.conjugate(pc)})
check("1 ステップ6 ∂t j⁰ + ∇·j = 0（KG を使う）", zero(sp.expand(dj0 + sum((sp.diff(jv[i], v_) for i, v_ in enumerate(X3)), sp.Integer(0)))))
tt = sp.Symbol('t', real=True)
f1 = A_ * sp.exp(-sp.I * w_ * tt); f2 = A_ * sp.exp(sp.I * w_ * tt); f3 = A_ * sp.cos(w_ * tt)
J0 = lambda f: sp.simplify(sp.I * (sp.conjugate(f) * sp.diff(f, tt) - f * sp.diff(sp.conjugate(f), tt)))
check("1 例題・図1.2 j⁰：A e^{−iωt} で +2ωA²、A e^{iωt} で −2ωA²、A cos ωt で 0", zero(J0(f1) - 2 * w_ * A_ ** 2) and zero(J0(f2) + 2 * w_ * A_ ** 2) and zero(J0(f3)))
p1, p2 = sp.symbols('p1 p2', real=True)
p1d, p2d = sp.symbols('p1d p2d', real=True)
phic = (p1 + sp.I * p2) / sp.sqrt(2); phicd = (p1d + sp.I * p2d) / sp.sqrt(2)
check("1 確認問題1.2(1) |φ̇|² = (φ̇1² + φ̇2²)/2", zero(sp.expand(sp.conjugate(phicd) * phicd - (p1d ** 2 + p2d ** 2) / 2)))
check("1 確認問題1.2(2) j⁰ = φ2 φ̇1 − φ1 φ̇2", zero(sp.expand(sp.I * (sp.conjugate(phic) * phicd - phic * sp.conjugate(phicd)) - (p2 * p1d - p1 * p2d))))
aa, bb = sp.symbols('a b')
fab = aa * sp.exp(-sp.I * w_ * tt) + bb * sp.exp(sp.I * w_ * tt)
avg = sp.simplify(sp.integrate(sp.expand(J0(fab)), (tt, 0, 2 * sp.pi / w_)) * w_ / (2 * sp.pi))
check("1 確認問題1.2(3) j⁰ の時間平均 2ω(|a|² − |b|²) = 2m × (ω/m)(|a|² − |b|²)", zero(sp.simplify(avg - 2 * w_ * (aa * sp.conjugate(aa) - bb * sp.conjugate(bb)))))
kx = sp.Symbol('k_x', real=True)
pw = A_ * sp.cos(kx * x - w_ * tt)
Hpw = (sp.diff(pw, tt) ** 2 + sp.diff(pw, x) ** 2 + m ** 2 * pw ** 2) / 2
Havg = sp.simplify(sp.integrate(Hpw, (tt, 0, 2 * sp.pi / w_)) * w_ / (2 * sp.pi))
check("1 確認問題1.1(2) 平面波の ℋ の時間平均 (A²/4)(ω² + k² + m²) = ω²A²/2（ω² = k² + m²）",
      zero(sp.simplify(Havg - A_ ** 2 / 4 * (w_ ** 2 + kx ** 2 + m ** 2))) and zero(sp.simplify((A_ ** 2 / 4 * (w_ ** 2 + kx ** 2 + m ** 2)).subs(kx ** 2, w_ ** 2 - m ** 2) - w_ ** 2 * A_ ** 2 / 2)))
lam = sp.Symbol('lambda', positive=True)
check("1 確認問題1.1(3) ∂/∂φ[(λ/4!)φ⁴] = (λ/6)φ³", zero(sp.diff(lam / 24 * phv ** 4, phv) - lam / 6 * phv ** 3))
check("1 確認問題1.3(2) m = √(κ/S) = 1.0 m^-1、ω_min = √(κ/ρ) = 1.0e2 rad/s", rel(math.sqrt(1.0e2 / 1.0e2), 1.0, 1e-12) and rel(math.sqrt(1.0e2 / 1.0e-2), 1.0e2, 1e-12))

# ── 第2節 振動子の集まりとしての場 ──
Lb = sp.Symbol('L', positive=True)
n1, n2 = sp.symbols('n1 n2', integer=True)
xs_ = sp.Symbol('x_s', real=True)
I_same = sp.integrate(sp.exp(sp.I * 0 * xs_), (xs_, 0, Lb))
I_diff = sp.simplify(sp.integrate(sp.exp(sp.I * 2 * sp.pi * 3 * xs_ / Lb), (xs_, 0, Lb)))
check("2 ステップ1・確認問題2.1(1) ∫_0^L e^{i(k−k')x} dx = L（同じ）、0（ちがう、例 n − n' = 3）", zero(I_same - Lb) and zero(I_diff))
kk, ww = sp.symbols('k_k omega_k', positive=True)
qk = sp.Function('q')(t)
eqk = sp.diff(qk, t, 2) + (kk ** 2 + m ** 2) * qk
sol = sp.dsolve(eqk, qk).rhs
check("2 ステップ2 q̈_k + (k² + m²) q_k = 0 の解は角振動数 √(k² + m²)", zero(sp.diff(sol, t, 2) + (kk ** 2 + m ** 2) * sol))
ak, amk = sp.symbols('alpha_k alpha_mk')   # 複素数
qk_ = (ak + sp.conjugate(amk)) / sp.sqrt(2 * ww)
qdk = -sp.I * ww * (ak - sp.conjugate(amk)) / sp.sqrt(2 * ww)
E_k = sp.expand(qdk * sp.conjugate(qdk) + ww ** 2 * qk_ * sp.conjugate(qk_))
check("2 ステップ4・確認問題2.2(2) |q̇_k|² + ω²|q_k|² = ω(|α_k|² + |α_−k|²)（交差する項が消える）",
      zero(sp.simplify(E_k - ww * (ak * sp.conjugate(ak) + amk * sp.conjugate(amk)))))
th_ = sp.Symbol('theta', real=True)
al_ = sp.Symbol('alpha_c')
phs = (al_ * sp.exp(sp.I * th_) + sp.conjugate(al_) * sp.exp(-sp.I * th_)) / sp.sqrt(2 * ww)
dth = lambda f: sp.diff(f, th_)
avg_th = lambda f: sp.simplify(sp.integrate(sp.expand(f), (th_, 0, 2 * sp.pi)) / (2 * sp.pi))
# φ̇ = −ω ∂θφ、∇φ = k ∂θφ（θ = kx − ωt）
dens = (ww ** 2 * dth(phs) ** 2 + kk ** 2 * dth(phs) ** 2 + m ** 2 * phs ** 2) / 2
check("2 確認問題2.2(3) 1つの成分のエネルギーの密度の平均 = ω|α|²/V（ω² = k² + m²、V = 1 として）",
      zero(sp.simplify(avg_th(dens).subs(kk ** 2, ww ** 2 - m ** 2) - ww * al_ * sp.conjugate(al_))))
Kq, Mq, w0, aq = sp.symbols('K M omega_0 a', positive=True)
disp = sp.simplify((Kq * (sp.exp(sp.I * kk * aq) - 2 + sp.exp(-sp.I * kk * aq)) - Mq * w0 ** 2) / (-Mq))
check("2 ステップ5・確認問題2.3(1) ω² = ω0² + (4K/M) sin²(ka/2)", zero(sp.simplify(disp - (w0 ** 2 + 4 * Kq / Mq * sp.sin(kk * aq / 2) ** 2))))
check("2 ステップ6 ka ≪ 1 で ω² ≈ ω0² + (Ka²/M)k²", zero(sp.series(w0 ** 2 + 4 * Kq / Mq * sp.sin(kk * aq / 2) ** 2, kk, 0, 3).removeO() - (w0 ** 2 + Kq * aq ** 2 / Mq * kk ** 2)))
lat = lambda ka: math.sqrt(1 + 4 * math.sin(ka / 2) ** 2)
con = lambda ka: math.sqrt(1 + ka ** 2)
check("2 確認問題2.3(2) ka = 0.1：1.004983 と 1.004988；ka = π：√5 ≈ 2.24 と √(1+π²) ≈ 3.30",
      abs(lat(0.1) - 1.004983) < 2e-6 and abs(con(0.1) - 1.004988) < 2e-6 and abs(lat(math.pi) - 2.236) < 1e-3 and abs(con(math.pi) - 3.297) < 1e-3)
Kw = 1.0 / 1.973e-7
Nmodes = 1.0e-6 * Kw ** 3 / (6 * math.pi ** 2)
check("2 例題 K = 1.0 eV/(ℏc) ≈ 5.07e6 m^-1、N = VK³/(6π²) ≈ 2.2e12", rel(Kw, 5.07e6, 0.002) and rel(Nmodes, 2.2e12, 0.01))
# 図2.2 の2次元の格子点の数：半径 R = 2.2、間隔 0.42 → (π R²)/0.42² ≈ 86.2
cnt = sum(1 for i in range(-6, 7) for j in range(-6, 7) if (i * 0.42) ** 2 + (j * 0.42) ** 2 < 2.2 ** 2)
check("2 図2.2 半径 2.2 の円の中の格子点の数 89 が、面積/(間隔²) ≈ 86 に近い", cnt == 89 and abs(math.pi * 2.2 ** 2 / 0.42 ** 2 - 86.2) < 0.1)
kE = 2 * math.pi / 1.0e6 * 197.3   # 1.0 nm = 1.0e6 fm、MeV
check("2 確認問題2.1(3) L = 1.0 nm：ℏck ≈ 1.24e-3 MeV、ω − m ≈ k²/(2m) ≈ 1.5e-6 MeV", rel(kE, 1.24e-3, 0.003) and rel(math.sqrt(0.511 ** 2 + kE ** 2) - 0.511, 1.5e-6, 0.02))

# ── 第3節 スカラー場の量子化 ──
import numpy as np


def ladder(N):
    a = np.zeros((N, N))
    for n in range(1, N):
        a[n - 1, n] = math.sqrt(n)
    return a


# 確認問題3.1(1)：q = x、p = −i d/dx で [a, a†] f = f
xs, wo = sp.Symbol('x_s', real=True), sp.Symbol('omega_o', positive=True)
fq = sp.Function('f')(xs)
A_ = lambda g: (wo * xs * g + sp.diff(g, xs)) / sp.sqrt(2 * wo)
Ad_ = lambda g: (wo * xs * g - sp.diff(g, xs)) / sp.sqrt(2 * wo)
check("3 確認問題3.1(1) a = (ωq + ip)/√(2ω) で [a, a†] = 1（q = x、p = −i d/dx に作用させて）",
      zero(sp.expand(A_(Ad_(fq)) - Ad_(A_(fq)) - fq)))
Nn = 10
a1 = ladder(Nn)
Hm = 1.7 * (a1.T @ a1 + 0.5 * np.eye(Nn))
comm = Hm @ a1.T - a1.T @ Hm
check("3 定理・確認問題3.1(2) [H, a†] = ω a†（打ち切った行列、ω = 1.7）", np.allclose(comm[:Nn - 1, :Nn - 1], 1.7 * a1.T[:Nn - 1, :Nn - 1]))
tt = 0.83
U = np.diag(np.exp(-1j * np.diag(Hm) * tt))
at = U.conj().T @ a1 @ U
check("3 ステップ5・確認問題3.1(3) e^{iHt} a e^{−iHt} = a e^{−iωt}", np.allclose(at, a1 * np.exp(-1j * 1.7 * tt)))

# 1次元の箱（L = 1、n = −6..6、m = 0.9）で、場の交換関係の係数を数値で
Lb_, mm = 1.0, 0.9
ns = range(-6, 7)
kn = {n: 2 * math.pi * n / Lb_ for n in ns}
wn = {n: math.sqrt(kn[n] ** 2 + mm ** 2) for n in ns}
Acoef = lambda n, xx: np.exp(1j * kn[n] * xx) / math.sqrt(2 * wn[n] * Lb_)
Bcoef = lambda n, xx: -1j * math.sqrt(wn[n] / (2 * Lb_)) * np.exp(1j * kn[n] * xx)
xa, ya = 0.23, 0.61
c_phipi = sum(Acoef(n, xa) * np.conj(Bcoef(n, ya)) - np.conj(Acoef(n, xa)) * Bcoef(n, ya) for n in ns)
c_ref = 1j / Lb_ * sum(np.exp(1j * kn[n] * (xa - ya)) for n in ns)
check("3 ステップ3・確認問題3.2(1) [φ(x), π(y)] = (i/L)Σ e^{ik(x−y)}（1次元の箱、13個の基準振動で）", abs(c_phipi - c_ref) < 1e-12)
c_phiphi = sum(Acoef(n, xa) * np.conj(Acoef(n, ya)) - np.conj(Acoef(n, xa)) * Acoef(n, ya) for n in ns)
c_pipi = sum(Bcoef(n, xa) * np.conj(Bcoef(n, ya)) - np.conj(Bcoef(n, xa)) * Bcoef(n, ya) for n in ns)
check("3 確認問題3.2(2) [φ(x), φ(y)] = 0、[π(x), π(y)] = 0（k と −k をそろえた和）", abs(c_phiphi) < 1e-12 and abs(c_pipi) < 1e-12)
yy_ = np.linspace(0, Lb_, 2001)[:-1]
kern = np.array([sum(np.exp(1j * kn[n] * (xa - yv)) for n in ns) / Lb_ for yv in yy_])
check("3 思い出そう (1/L)Σ e^{ik(x−y)} を y で積分すると 1（デルタ関数の重み）", abs(kern.sum() * (Lb_ / 2000) - 1) < 1e-9)
# 確認問題3.2(3)：a_k を φ、π から取り出す（係数で）
kq, wq, Lq = sp.symbols('k_q omega_q L_q', positive=True)
xq = sp.Symbol('x_q', real=True)
proj = lambda g: sp.simplify(sp.integrate(sp.expand(sp.exp(-sp.I * kq * xq) * g), (xq, 0, Lq)) / sp.sqrt(Lq))
A_k = sp.exp(sp.I * kq * xq) / sp.sqrt(2 * wq * Lq)
B_k = -sp.I * sp.sqrt(wq / (2 * Lq)) * sp.exp(sp.I * kq * xq)
A_mk_dag = sp.exp(sp.I * kq * xq) / sp.sqrt(2 * wq * Lq)   # a†_{−k} の係数（e^{−i(−k)x}）
B_mk_dag = sp.I * sp.sqrt(wq / (2 * Lq)) * sp.exp(sp.I * kq * xq)
coef_a = proj(sp.sqrt(wq / 2) * A_k + sp.I * B_k / sp.sqrt(2 * wq))
coef_ad = proj(sp.sqrt(wq / 2) * A_mk_dag + sp.I * B_mk_dag / sp.sqrt(2 * wq))
check("3 確認問題3.2(3) (1/√V)∫e^{−ikx}(√(ω/2)φ + iπ/√(2ω)) の a_k の係数は 1、a†_{−k} の係数は 0", zero(coef_a - 1) and zero(coef_ad))
# 確認問題3.3(1)：場で書いた H を、2つの基準振動（n = ±1）で行列にして、Σ ω(a†a + 1/2) と一致するか
Nf = 7
a_s = ladder(Nf)
I_ = np.eye(Nf)
ops = {1: np.kron(a_s, I_), -1: np.kron(I_, a_s)}
nsel = (1, -1)
xg = np.linspace(0, Lb_, 65)[:-1]
dxg = Lb_ / 64
Hf = np.zeros((Nf * Nf, Nf * Nf), dtype=complex)
for xv in xg:
    ph = sum(Acoef(n, xv) * ops[n] + np.conj(Acoef(n, xv)) * ops[n].T for n in nsel)
    pi_ = sum(Bcoef(n, xv) * ops[n] + np.conj(Bcoef(n, xv)) * ops[n].T for n in nsel)
    gph = sum(1j * kn[n] * (Acoef(n, xv) * ops[n] - np.conj(Acoef(n, xv)) * ops[n].T) for n in nsel)
    Hf += dxg * (0.5 * pi_ @ pi_ + 0.5 * gph @ gph + 0.5 * mm ** 2 * ph @ ph)
Hn = sum(wn[n] * (ops[n].T @ ops[n] + 0.5 * np.eye(Nf * Nf)) for n in nsel)
low = [i * Nf + j for i in range(Nf - 2) for j in range(Nf - 2)]
check("3 ステップ4・確認問題3.3(1) ∫(π²/2 + (∇φ)²/2 + m²φ²/2) = Σ ω(a†a + 1/2)（a a と a†a† の項は打ち消す）",
      np.allclose(Hf[np.ix_(low, low)], Hn[np.ix_(low, low)], atol=1e-10))
wk_, kk_ = sp.symbols('w_k k_k', positive=True)
cf_aa = sp.Rational(1, 2) * (-wk_ / 2) + sp.Rational(1, 2) * (kk_ ** 2 + m ** 2) / (2 * wk_)
cf_ad = sp.Rational(1, 2) * (wk_ / 2) + sp.Rational(1, 2) * (kk_ ** 2 + m ** 2) / (2 * wk_)
check("3 確認問題3.3(1) 係数：aa の項 (1/2)(−ω/2) + (1/2)(k²+m²)/(2ω) = 0、a†a の項 = ω/2",
      zero(cf_aa.subs(kk_ ** 2, wk_ ** 2 - m ** 2)) and zero(cf_ad.subs(kk_ ** 2, wk_ ** 2 - m ** 2) - wk_ / 2))
km = sp.Symbol('k_m', positive=True)
kv = sp.Symbol('k_v', positive=True)
E0V = sp.integrate(4 * sp.pi * kv ** 2 * kv / 2, (kv, 0, km)) / (2 * sp.pi) ** 3
check("3 例題 E0/V = ∫ d³k/(2π)³ (k/2) = k_max⁴/(16π²)", zero(E0V - km ** 4 / (16 * sp.pi ** 2)))
hbarc = 1.97327e-7   # eV·m
rho1 = 1.0 / (16 * math.pi ** 2 * hbarc ** 3)
check("3 例題 ℏck_max = 1 eV：E0/V ≈ 8.2e17 eV/m³ ≈ 0.13 J/m³（16π² ≈ 158）",
      rel(rho1, 8.2e17, 0.01) and rel(rho1 * 1.602e-19, 0.13, 0.03) and abs(16 * math.pi ** 2 - 158) < 0.2)
check("3 確認問題3.3(2) ℏck_max = 1 MeV：E0/V ≈ 8.2e41 eV/m³", rel(rho1 * 1e24, 8.2e41, 0.01))
kav = sp.integrate(kv * kv ** 2, (kv, 0, km)) / sp.integrate(kv ** 2, (kv, 0, km))
Nm = 1.0e-6 * (1 / hbarc) ** 3 / (6 * math.pi ** 2)
check("3 確認問題3.3(3) 球の中の k の平均 = (3/4)k_max", zero(kav - sp.Rational(3, 4) * km))
check("3 確認問題3.3(3) 1 cm³ で 8.2e11 eV、N(3/4)(1 eV)/2 = 同じ（2.2e12 × 0.375 ≈ 8.3e11）",
      rel(rho1 * 1e-6, 8.2e11, 0.01) and rel(Nm * 0.375, rho1 * 1e-6, 1e-9) and rel(2.2e12 * 0.375, 8.3e11, 0.01))
# 図3.2：傾き4の直線 log10(E0/V) = 4 log10(E) + 17.916、暗黒エネルギー、プランク
off = math.log10(rho1)
H0 = 67.4e3 / 3.0857e22
rho_c = 3 * H0 ** 2 / (8 * math.pi * 6.674e-11) * (2.998e8) ** 2 / 1.602e-19
rho_L = 0.685 * rho_c
E_cross = (rho_L / rho1) ** 0.25
EP = math.sqrt(1.0546e-34 * (2.998e8) ** 5 / 6.674e-11) / 1.602e-19
ratio = rho1 * EP ** 4 / rho_L
check("3 図3.2 縦軸の切片 log10(1/(16π²(ℏc)³)) ≈ 17.916", abs(off - 17.916) < 0.002)
check("3 図3.2 暗黒エネルギーの密度 ≈ 3.3e9 eV/m³（H0 = 67.4、Ω_Λ = 0.685）、log10 ≈ 9.52", rel(rho_L, 3.3e9, 0.02) and abs(math.log10(rho_L) - 9.52) < 0.01)
check("3 図3.2 交点 ℏck_max ≈ 0.008 eV（log10 ≈ −2.1）", rel(E_cross, 0.0079, 0.02) and abs(math.log10(E_cross) + 2.1) < 0.01)
check("3 図3.2・深追い注意 プランクエネルギー ≈ 1.2e28 eV（log10 ≈ 28.09）、比は約 1e120（5.6e120）",
      rel(EP, 1.22e28, 0.01) and abs(math.log10(EP) - 28.09) < 0.01 and 120 <= math.log10(ratio) < 121)

# ── 第4節 フォック空間 ──
# ステップ3：T^{0i} = −(∂ℒ/∂(∂_0φ))∂^iφ = −φ̇ ∂_iφ、平面波で（運動量の密度）/（エネルギー密度）= k/ω
ph_t, ph_x, ph_ = sp.symbols('phi_t phi_x phi_v', real=True)
Lsc = ph_t ** 2 / 2 - ph_x ** 2 / 2 - m ** 2 * ph_ ** 2 / 2
T01 = -sp.diff(Lsc, ph_t) * ph_x
check("4 ステップ3 スカラー場の T^{0i} = −φ̇ ∂_iφ（第31巻の式から）", zero(T01 + ph_t * ph_x))
Aw, kw = sp.symbols('A_w k_w', positive=True)
ww_ = sp.sqrt(kw ** 2 + m ** 2)
thw = sp.Symbol('theta_w', real=True)
pw = Aw * sp.cos(thw)   # θ = kx − ωt
pw_t, pw_x = ww_ * Aw * sp.sin(thw), -kw * Aw * sp.sin(thw)
avg2 = lambda f: sp.integrate(sp.expand(f), (thw, 0, 2 * sp.pi)) / (2 * sp.pi)
mom = avg2(-pw_t * pw_x)
ene = avg2((pw_t ** 2 + pw_x ** 2 + m ** 2 * pw ** 2) / 2)
check("4 ステップ3 平面波で 運動量の密度/エネルギー密度 = k/ω", zero(sp.simplify(mom / ene - kw / ww_)))
# 確認問題4.1(1)：−∫π∂φ = Σ k a†a（1次元の箱、n = ±1 の2つの基準振動、行列で）
Pf = np.zeros((Nf * Nf, Nf * Nf), dtype=complex)
for xv in xg:
    pi_ = sum(Bcoef(n, xv) * ops[n] + np.conj(Bcoef(n, xv)) * ops[n].T for n in nsel)
    gph = sum(1j * kn[n] * (Acoef(n, xv) * ops[n] - np.conj(Acoef(n, xv)) * ops[n].T) for n in nsel)
    Pf += dxg * (-0.5) * (pi_ @ gph + gph @ pi_)
Pn = sum(kn[n] * ops[n].T @ ops[n] for n in nsel)
check("4 ステップ3・確認問題4.1(1) −∫π∇φ = Σ k a†a（aa と a†a† の項、零点の項は k と −k で打ち消す）",
      np.allclose(Pf[np.ix_(low, low)], Pn[np.ix_(low, low)], atol=1e-10))
vac = np.zeros(Nf * Nf); vac[0] = 1.0
st2 = ops[1].T @ ops[-1].T @ vac
check("4 確認問題4.1(2) P a†_k a†_l |0⟩ = (k + l) a†_k a†_l |0⟩（k = 2π、l = −2π で 0）", np.allclose(Pn @ st2, 0 * st2))
st3 = ops[1].T @ ops[1].T @ vac
check("4 確認問題4.1(2) P (a†_k)² |0⟩ = 2k (a†_k)² |0⟩", np.allclose(Pn @ st3, 2 * kn[1] * st3))
kk4, ww4, VV = sp.symbols('k_4 omega_4 V_4', positive=True)
wf = sp.exp(sp.I * (kk4 * x - ww4 * t)) / sp.sqrt(2 * ww4 * VV)
kg = -sp.diff(wf, t, 2) + sp.diff(wf, x, 2) - m ** 2 * wf
check("4 読む式・確認問題4.1(3) ⟨0|φ(x,t)|k⟩ = e^{i(kx−ωt)}/√(2ωV) はクライン-ゴルドン方程式を満たす（ω² = k² + m²）",
      zero(sp.simplify(kg.subs(ww4, sp.sqrt(kk4 ** 2 + m ** 2)))))
a7 = ladder(7)
v7 = np.zeros(7); v7[0] = 1.0
s2_ = a7.T @ a7.T @ v7
check("4 確認問題4.2(1) (a†)²|0⟩ の大きさの2乗 = 2", abs(s2_ @ s2_ - 2) < 1e-12)
Hn2 = sum(wn[n] * ops[n].T @ ops[n] for n in nsel)
st21 = ops[1].T @ ops[1].T @ ops[-1].T @ vac / math.sqrt(2)
Nop = sum(ops[n].T @ ops[n] for n in nsel)
check("4 確認問題4.2(2) |n_1 = 2, n_2 = 1⟩：N = 3、E = 2ω_1 + ω_2、P = 2k_1 + k_2",
      np.allclose(Nop @ st21, 3 * st21) and np.allclose(Hn2 @ st21, (2 * wn[1] + wn[-1]) * st21) and np.allclose(Pn @ st21, (2 * kn[1] + kn[-1]) * st21))
xv0 = 0.37
ph0 = sum(Acoef(n, xv0) * ops[n] + np.conj(Acoef(n, xv0)) * ops[n].T for n in nsel)
fl = vac @ ph0 @ ph0 @ vac
check("4 よくある誤解・確認問題4.2(3) ⟨0|φ(x)²|0⟩ = Σ 1/(2ωV)（2つの基準振動で）、⟨0|φ|0⟩ = 0",
      abs(fl - sum(1 / (2 * wn[n] * Lb_) for n in nsel)) < 1e-12 and abs(vac @ ph0 @ vac) < 1e-14)
check("4 よくある誤解 1つの振動子の基底状態で ⟨q²⟩ = 1/(2ω)（ω = 1.7）",
      abs(v7 @ ((a7 + a7.T) / math.sqrt(2 * 1.7)) @ ((a7 + a7.T) / math.sqrt(2 * 1.7)) @ v7 - 1 / (2 * 1.7)) < 1e-12)
# ステップ6・確認問題4.3：a = (a1 + i a2)/√2、b = (a1 − i a2)/√2
N6 = 6
a6 = ladder(N6)
I6 = np.eye(N6)
A1, A2 = np.kron(a6, I6), np.kron(I6, a6)
Aa = (A1 + 1j * A2) / math.sqrt(2)
Bb = (A1 - 1j * A2) / math.sqrt(2)
lo6 = [i * N6 + j for i in range(N6 - 1) for j in range(N6 - 1)]
cm = lambda P_, Q_: P_ @ Q_ - Q_ @ P_
check("4 ステップ6・確認問題4.3(1) [a, a†] = [b, b†] = 1、[a, b†] = 0、[a, b] = 0",
      np.allclose(cm(Aa, Aa.conj().T)[np.ix_(lo6, lo6)], np.eye(len(lo6))) and np.allclose(cm(Bb, Bb.conj().T)[np.ix_(lo6, lo6)], np.eye(len(lo6)))
      and np.allclose(cm(Aa, Bb.conj().T)[np.ix_(lo6, lo6)], 0) and np.allclose(cm(Aa, Bb), 0))
check("4 ステップ7・確認問題4.3(2) a1†a1 + a2†a2 = a†a + b†b", np.allclose(A1.T @ A1 + A2.T @ A2, Aa.conj().T @ Aa + Bb.conj().T @ Bb))
# 場の展開：φ = (φ1 + iφ2)/√2 の e^{ikx} の係数が a、e^{−ikx} の係数が b†
check("4 ステップ6 (φ1 + iφ2)/√2 で、e^{ikx} の係数 (a1 + i a2)/√2 = a、e^{−ikx} の係数 (a1† + i a2†)/√2 = b†",
      np.allclose((A1 + 1j * A2) / math.sqrt(2), Aa) and np.allclose((A1.T + 1j * A2.T) / math.sqrt(2), Bb.conj().T))
# ステップ7：古典的な電荷 Q = i∫(φ*φ̇ − φφ̇*) = Σ(|α|² − |β|²)（1次元の箱、n = −2..2、乱数の振幅、時刻 t = 0.4）
rng = np.random.default_rng(5)
nn = range(-2, 3)
al = {n: complex(*rng.normal(size=2)) for n in nn}
be = {n: complex(*rng.normal(size=2)) for n in nn}
t4 = 0.4
xq4 = np.linspace(0, Lb_, 400, endpoint=False)
phc = sum((al[n] * np.exp(1j * (kn[n] * xq4 - wn[n] * t4)) + np.conj(be[n]) * np.exp(-1j * (kn[n] * xq4 - wn[n] * t4))) / math.sqrt(2 * wn[n] * Lb_) for n in nn)
phdc = sum((-1j * wn[n] * al[n] * np.exp(1j * (kn[n] * xq4 - wn[n] * t4)) + 1j * wn[n] * np.conj(be[n]) * np.exp(-1j * (kn[n] * xq4 - wn[n] * t4))) / math.sqrt(2 * wn[n] * Lb_) for n in nn)
Qc = (1j * (np.conj(phc) * phdc - phc * np.conj(phdc))).sum() * (Lb_ / 400)
check("4 ステップ7 古典的な電荷 Q = Σ(|α_k|² − |β_k|²)（e^{±2iωt} の交差する項は消える）",
      abs(Qc - sum(abs(al[n]) ** 2 - abs(be[n]) ** 2 for n in nn)) < 1e-10)
mpi = 139.57
E100 = 2 * math.sqrt(100 ** 2 + mpi ** 2)
E300 = 2 * math.sqrt(300 ** 2 + mpi ** 2)
check("4 例題 E = 2√(100² + 139.57²) = 2 × 171.7 = 343.4 MeV、2m = 279.1 MeV",
      abs(math.sqrt(100 ** 2 + mpi ** 2) - 171.7) < 0.05 and abs(E100 - 343.4) < 0.05 and abs(2 * mpi - 279.1) < 0.05)
check("4 確認問題4.3(3) |k| = 300 MeV：E = 2 × 330.9 ≈ 661.8 MeV", abs(math.sqrt(300 ** 2 + mpi ** 2) - 330.9) < 0.05 and abs(E300 - 661.8) < 0.05)

# ── 第5節 光子 ──
check("5 思い出そう e = √(4πα) ≈ 0.303（α = 1/137.0）", abs(math.sqrt(4 * math.pi / 137.0) - 0.303) < 5e-4)
# ステップ2・確認問題5.1：箱（L = 1）の中の電磁場 A = Σ ε (α e^{i(kx−ωt)} + c.c.)/√(2ωV) で、
# (1/2)∫(E² + B²) = Σ ω|α|²、∫E×B = Σ k|α|²（格子 8³ の和は、この波数では積分と一致する）
rng5 = np.random.default_rng(11)
modes = [(1, 0, 0), (-1, 0, 0), (0, 1, 1), (1, -1, 0), (0, 0, -1), (1, 1, 1), (-1, -1, -1)]
def pols(kv):
    kh = kv / np.linalg.norm(kv)
    tmp = np.array([1.0, 0.3, 0.2]) if abs(kh[0]) < 0.9 else np.array([0.2, 1.0, 0.3])
    e1 = tmp - (tmp @ kh) * kh
    e1 /= np.linalg.norm(e1)
    e2 = np.cross(kh, e1)
    return e1, e2
Ng = 8
gr = np.arange(Ng) / Ng
X5, Y5, Z5 = np.meshgrid(gr, gr, gr, indexing='ij')
Ef = np.zeros((3, Ng, Ng, Ng)); Bf = np.zeros((3, Ng, Ng, Ng))
Hsum = 0.0; Psum = np.zeros(3); t5 = 0.37
for mvec in modes:
    kv = 2 * math.pi * np.array(mvec, dtype=float)
    om = np.linalg.norm(kv)
    for ev in pols(kv):
        a_ = complex(*rng5.normal(size=2))
        ph = np.exp(1j * (kv[0] * X5 + kv[1] * Y5 + kv[2] * Z5 - om * t5))
        for j in range(3):
            Ef[j] += np.real(1j * om * ev[j] * a_ * ph - 1j * om * ev[j] * np.conj(a_) * np.conj(ph)) / math.sqrt(2 * om)
        kxe = np.cross(kv, ev)
        for j in range(3):
            Bf[j] += np.real(1j * kxe[j] * a_ * ph - 1j * kxe[j] * np.conj(a_) * np.conj(ph)) / math.sqrt(2 * om)
        Hsum += om * abs(a_) ** 2
        Psum += kv * abs(a_) ** 2
Hnum = 0.5 * ((Ef ** 2).sum() + (Bf ** 2).sum()) / Ng ** 3
Pnum = np.array([(np.cross(Ef, Bf, axis=0)[j]).sum() for j in range(3)]) / Ng ** 3
check("5 ステップ2・確認問題5.1 (1/2)∫(E² + B²) = Σ ω|α|²（7つの波数、偏り2つずつ、乱数の振幅、ε_{−k} は任意）", abs(Hnum - Hsum) < 1e-9 * Hsum)
check("5 ステップ3 電磁場の運動量 ∫E×B = Σ k|α|²", np.allclose(Pnum, Psum, atol=1e-9 * np.linalg.norm(Psum) + 1e-9))
A0s, ws5, th5 = sp.symbols('A_0 omega_5 theta_5', positive=True)
Esq = (A0s * ws5 * sp.sin(th5)) ** 2
Bsq = (A0s * ws5 * sp.sin(th5)) ** 2   # |k × ε| = k = ω
avg5 = lambda f: sp.integrate(f, (th5, 0, 2 * sp.pi)) / (2 * sp.pi)
check("5 確認問題5.1(2) エネルギー密度の時間平均 = A0²ω²/2（E² と B² は同じ）", zero(avg5((Esq + Bsq) / 2) - A0s ** 2 * ws5 ** 2 / 2))
check("5 確認問題5.1(3) 500 nm：2πℏc/λ ≈ 2.48 eV", abs(2 * math.pi * 197.3 / 500 - 2.48) < 0.005)
check("5 確認問題5.2(1) ⟨n+1|a†|n⟩ = √(n+1)（n = 0..5）", all(abs(a7.T[n + 1, n] - math.sqrt(n + 1)) < 1e-12 for n in range(6)))
# 1次元にした2つの基準振動（同じ偏り）で ⟨n|E|n⟩ = 0、⟨0|E²|0⟩ = Σ ω/(2V)
Eop = sum(1j * np.sqrt(wn[n] / (2 * Lb_)) * (np.exp(1j * kn[n] * xv0) * ops[n] - np.exp(-1j * kn[n] * xv0) * ops[n].T) for n in nsel)
st_n = ops[1].T @ ops[1].T @ vac / math.sqrt(2)
check("5 確認問題5.2(2)(3) ⟨n|E|n⟩ = 0、⟨0|E²|0⟩ = Σ ω/(2V)",
      abs(st_n.conj() @ Eop @ st_n) < 1e-12 and abs(vac @ Eop @ Eop @ vac - sum(wn[n] / (2 * Lb_) for n in nsel)) < 1e-12)
dvec = rng5.normal(size=3) + 1j * rng5.normal(size=3)
kdir = rng5.normal(size=3); kdir /= np.linalg.norm(kdir)
e1_, e2_ = pols(kdir)
lhs = abs(e1_ @ dvec) ** 2 + abs(e2_ @ dvec) ** 2
rhs = np.vdot(dvec, dvec).real - abs(kdir @ dvec) ** 2
check("5 ステップ5・手が止まりやすいところ Σ_λ |ε_λ·d|² = |d|² − |k̂·d|²（= |d|² sin²θ）", abs(lhs - rhs) < 1e-12)
thv, phv = sp.symbols('theta_v phi_v', positive=True)
check("5 確認問題5.3(1) ∫ sin²θ dΩ = 8π/3", zero(sp.integrate(sp.integrate(sp.sin(thv) ** 3, (thv, 0, sp.pi)), (phv, 0, 2 * sp.pi)) - 8 * sp.pi / 3))
wv5, dd5, VV5 = sp.symbols('omega_f d_f V_f', positive=True)
check("5 ステップ5・定理 A = 2π (ω/2V)|d|² (Vω²/(2π)³)(8π/3) = ω³|d|²/(3π)",
      zero(2 * sp.pi * wv5 / (2 * VV5) * dd5 ** 2 * VV5 * wv5 ** 2 / (2 * sp.pi) ** 3 * 8 * sp.pi / 3 - wv5 ** 3 * dd5 ** 2 / (3 * sp.pi)))
# 確認問題5.3(2)：次元 [M, L, T, Q]
dimJ = np.array([1, 2, -2, 0]); dim_eps0 = np.array([0, 0, 0, 2]) - dimJ - np.array([0, 1, 0, 0])
dim_hbar = dimJ + np.array([0, 0, 1, 0]); dim_c3 = 3 * np.array([0, 1, -1, 0])
dim_num = 3 * np.array([0, 0, -1, 0]) + np.array([0, 2, 0, 2])
check("5 確認問題5.3(2) ω³|d|²/(3πε0ℏc³) の次元は s^-1", np.array_equal(dim_num - (dim_eps0 + dim_hbar + dim_c3), np.array([0, 0, -1, 0])))
rr = sp.Symbol('r_h', positive=True)
R10_ = 2 * sp.exp(-rr)
R21_ = rr * sp.exp(-rr / 2) / (2 * sp.sqrt(6))
R31_ = sp.Rational(8, 27) / sp.sqrt(6) * rr * (1 - rr / 6) * sp.exp(-rr / 3)
z21 = sp.integrate(R10_ * R21_ * rr ** 3, (rr, 0, sp.oo)) / sp.sqrt(3)
z31 = sp.integrate(R10_ * R31_ * rr ** 3, (rr, 0, sp.oo)) / sp.sqrt(3)
check("5 例題・確認問題5.3(3) ⟨100|z|210⟩ = (128√2/243)a0 ≈ 0.745a0、⟨100|z|310⟩ = (27√2/128)a0 ≈ 0.298a0",
      zero(z21 - 128 * sp.sqrt(2) / 243) and zero(z31 - 27 * sp.sqrt(2) / 128) and abs(float(z21) - 0.745) < 5e-4 and abs(float(z31) - 0.298) < 5e-4)
a0e = 137.0 / 0.511e6
A2p = 4 / 3 / 137.0 * 10.2 ** 3 * (0.745 * a0e) ** 2
check("5 例題 a0 = 1/(mα) ≈ 2.68e-4 eV^-1、0.745a0 ≈ 2.00e-4 eV^-1、A ≈ 4.1e-7 eV ≈ 6.3e8 s^-1、τ ≈ 1.6 ns",
      rel(a0e, 2.68e-4, 0.002) and rel(0.745 * a0e, 2.00e-4, 0.003) and rel(A2p, 4.1e-7, 0.01) and rel(A2p / 6.58e-16, 6.3e8, 0.01) and abs(6.58e-16 / A2p * 1e9 - 1.6) < 0.02)
# SI の式で同じ値になるか
eC, a0m, eps0, hbarSI, cSI = 1.602176634e-19, 0.529177e-10, 8.8541878e-12, 1.054571817e-34, 2.99792458e8
omSI = 10.2 * eC / hbarSI
ASI = omSI ** 3 * (eC * 0.745 * a0m) ** 2 / (3 * math.pi * eps0 * hbarSI * cSI ** 3)
check("5 定理 SI の式 ω³|d|²/(3πε0ℏc³) でも 2p は 6.3e8 s^-1（自然単位系の値と一致）", rel(ASI, A2p / 6.582e-16, 0.003) and rel(ASI, 6.3e8, 0.01))
A3p = 4 / 3 / 137.0 * 12.1 ** 3 * (0.298 * a0e) ** 2
check("5 確認問題5.3(3) A(3p→1s) ≈ 1.10e-7 eV ≈ 1.67e8 s^-1、合計 1.89e8 s^-1、τ ≈ 5.3 ns",
      rel(A3p, 1.10e-7, 0.01) and rel(A3p / 6.58e-16, 1.67e8, 0.01) and abs(A3p / 6.58e-16 + 2.2e7 - 1.89e8) < 0.01e8 and abs(1e9 / (A3p / 6.58e-16 + 2.2e7) - 5.3) < 0.05)

# ── 第6節 フェルミ場 ──
cF = np.array([[0.0, 1.0], [0.0, 0.0]])
NF = cF.T @ cF
check("6 ステップ1・確認問題6.1(1) c = [[0,1],[0,0]]：{c, c†} = 1、c² = 0、N² = N（固有値 0、1）",
      np.allclose(cF @ cF.T + cF.T @ cF, np.eye(2)) and np.allclose(cF @ cF, 0) and np.allclose(NF @ NF, NF) and np.allclose(NF, np.diag([0, 1])))
check("6 確認問題6.1(2) c†|1⟩ = 0、c|1⟩ = |0⟩", np.allclose(cF.T @ np.array([0, 1.0]), 0) and np.allclose(cF @ np.array([0, 1.0]), [1, 0]))
sz2 = np.diag([1.0, -1.0])
c1F = np.kron(cF, np.eye(2))
c2F = np.kron(sz2, cF)   # ジョルダン-ウィグナーで反交換させる
v0F = np.zeros(4); v0F[0] = 1.0
acm = lambda P_, Q_: P_ @ Q_ + Q_ @ P_
st12 = c1F.T @ c2F.T @ v0F
check("6 定義・ステップ2 2つの状態の反交換関係：{c1, c2†} = 0、{c1, c2} = 0、{c_i, c_i†} = 1",
      np.allclose(acm(c1F, c2F.T), 0) and np.allclose(acm(c1F, c2F), 0) and np.allclose(acm(c1F, c1F.T), np.eye(4)) and np.allclose(acm(c2F, c2F.T), np.eye(4)))
check("6 ステップ2・確認問題6.1(3) c1†c2†|0⟩ = −c2†c1†|0⟩、大きさの2乗は1、(c1†)² = 0",
      np.allclose(st12, -(c2F.T @ c1F.T @ v0F)) and abs(st12 @ st12 - 1) < 1e-12 and np.allclose(c1F.T @ c1F.T, 0))
# ディラックの行列（第50巻：ディラック表示）
s1 = np.array([[0, 1], [1, 0]], dtype=complex); s2m = np.array([[0, -1j], [1j, 0]]); s3 = np.array([[1, 0], [0, -1]], dtype=complex)
Z2 = np.zeros((2, 2)); I2 = np.eye(2)
alph = [np.block([[Z2, sm], [sm, Z2]]) for sm in (s1, s2m, s3)]
betaD = np.block([[I2, Z2], [Z2, -I2]])
CD = 1j * betaD @ alph[1]
check("6 思い出そう C = iβα2 は [[0,0,0,1],[0,0,−1,0],[0,−1,0,0],[1,0,0,0]] でユニタリ",
      np.allclose(CD, np.array([[0, 0, 0, 1], [0, 0, -1, 0], [0, -1, 0, 0], [1, 0, 0, 0]])) and np.allclose(CD.conj().T @ CD, np.eye(4)))
mD = 0.7
def uD(pv, sgn):
    E = math.sqrt(pv @ pv + mD ** 2)
    ph_ = np.array([1, 0], dtype=complex) if sgn > 0 else np.array([0, 1], dtype=complex)
    sp_ = pv[0] * s1 + pv[1] * s2m + pv[2] * s3
    return math.sqrt(E + mD) * np.concatenate([ph_, sp_ @ ph_ / (E + mD)])
HD = lambda pv: sum(pv[i] * alph[i] for i in range(3)) + mD * betaD
pD = np.array([0.3, -0.8, 0.5]); ED = math.sqrt(pD @ pD + mD ** 2)
us = [uD(pD, 1), uD(pD, -1)]
vs = [CD @ np.conj(u_) for u_ in us]
okv = all(np.allclose((-sum(pD[i] * alph[i] for i in range(3)) + mD * betaD) @ v_, -ED * v_) for v_ in vs)
check("6 ステップ3 v = C u* は (−α·p + βm) v = −E_p v を満たす", okv)
gram_u = np.array([[np.vdot(a_, b_) for b_ in us] for a_ in us])
gram_v = np.array([[np.vdot(a_, b_) for b_ in vs] for a_ in vs])
check("6 思い出そう・ステップ3 u†u = 2E δ、v†v = 2E δ", np.allclose(gram_u, 2 * ED * np.eye(2)) and np.allclose(gram_v, 2 * ED * np.eye(2)))
vm = [CD @ np.conj(uD(-pD, sg)) for sg in (1, -1)]
check("6 ステップ4・手が止まりやすいところ u(p,s)†v(−p,s') = 0（同じエルミート行列 α·p + βm の、固有値 E と −E）",
      all(abs(np.vdot(u_, v_)) < 1e-12 for u_ in us for v_ in vm) and all(np.allclose(HD(pD) @ v_, -ED * v_) for v_ in vm))
cb = np.array([[np.vdot(a_, HD(pD) @ b_) for b_ in us] for a_ in us]) / (2 * ED)
cdd = np.array([[np.vdot(a_, (-sum(pD[i] * alph[i] for i in range(3)) + mD * betaD) @ b_) for b_ in vs] for a_ in vs]) / (2 * ED)
check("6 ステップ4・確認問題6.2(2) 係数：b†b の項 E_p δ、d d† の項 −E_p δ", np.allclose(cb, ED * np.eye(2)) and np.allclose(cdd, -ED * np.eye(2)))
check("6 ステップ6・確認問題6.2(3) ∫ψ†ψ の係数：b†b と d d† でどちらも 1（u†u/2E = v†v/2E = 1）",
      np.allclose(gram_u / (2 * ED), np.eye(2)) and np.allclose(gram_v / (2 * ED), np.eye(2)))
cmom = np.array([[np.vdot(a_, -pD[0] * b_) for b_ in vs] for a_ in vs]) / (2 * ED)
check("6 手が止まりやすいところ 運動量：d の項の係数は −p δ（e^{−ipx} に −i∇）で、反交換関係から −p d d† = p d†d − p",
      np.allclose(cmom, -pD[0] * np.eye(2)) and np.allclose(-pD[0] * cF @ cF.T, pD[0] * cF.T @ cF - pD[0] * np.eye(2)))
u0 = uD(np.zeros(3), 1); v0_ = CD @ np.conj(u0)
check("6 確認問題6.2(1) v(0,+) = √(2m)(0,0,0,1)、βm v = −m v", np.allclose(v0_, math.sqrt(2 * mD) * np.array([0, 0, 0, 1])) and np.allclose(mD * betaD @ v0_, -mD * v0_))
SigZ = np.diag([1, -1, 1, -1])
check("6 ステップ6（スピンのラベル）v(0,+) の Σz は −1 なので、d d† = 1 − d†d から d†_{0+} の陽電子の Sz は +1/2",
      abs(np.vdot(v0_, SigZ @ v0_).real / (2 * mD) + 1) < 1e-12)
# 確認問題6.3：交換関係なら H = −E d d† のエネルギーは −(n+1)E、反交換関係なら −E と 0
Eb = 1.3
aB = ladder(8)
HB = -Eb * aB @ aB.T
check("6 ステップ5・確認問題6.3(1) 交換関係：H = −E d d† の (d†)^n|0⟩ のエネルギーは −(n+1)E（下限なし）",
      np.allclose(np.diag(HB)[:7], [-(n + 1) * Eb for n in range(7)]))
HF_ = -Eb * cF @ cF.T
check("6 確認問題6.3(2) 反交換関係：固有値は −E と 0", np.allclose(sorted(np.linalg.eigvalsh(HF_)), [-Eb, 0]))
bF, dF = c1F, c2F
Hbd = Eb * (bF.T @ bF - dF @ dF.T)
check("6 ステップ5・定理 1つの (p,s) で H = E(b†b − d d†) = E(b†b + d†d) − E（固有値 −E, 0, 0, E）",
      np.allclose(Hbd, Eb * (bF.T @ bF + dF.T @ dF) - Eb * np.eye(4)) and np.allclose(sorted(np.linalg.eigvalsh(Hbd)), [-Eb, 0, 0, Eb]))
check("6 例題 2√(1.0² + 0.511²) ≈ 2.25 MeV、2m ≈ 1.02 MeV；確認問題6.3(3) 2√(0.50² + 0.511²) ≈ 1.43 MeV",
      abs(2 * math.sqrt(1 + 0.511 ** 2) - 2.25) < 0.005 and abs(2 * 0.511 - 1.02) < 0.005 and abs(2 * math.sqrt(0.25 + 0.511 ** 2) - 1.43) < 0.005 and abs(math.sqrt(0.25 + 0.511 ** 2) - 0.715) < 0.0005)

# ── 第7節 経路積分 ──
aG, bG, xG = sp.symbols('a_G b_G x_G', positive=True)
_gint = sp.simplify(sp.integrate(sp.exp(-aG * (xG - bG / (2 * aG)) ** 2), (xG, -sp.oo, sp.oo)))
_sq = sp.expand(-aG * (xG - bG / (2 * aG)) ** 2 + bG ** 2 / (4 * aG) - (-aG * xG ** 2 + bG * xG))
from scipy import integrate as _si
_ok_num = all(abs(_si.quad(lambda xx: math.exp(-av * xx ** 2 + bv * xx), -50, 50)[0] - math.sqrt(math.pi / av) * math.exp(bv ** 2 / (4 * av))) < 1e-8 * math.exp(bv ** 2 / (4 * av)) for av, bv in ((0.7, 1.3), (2.0, -0.4), (0.3, 0.9)))
check("7 思い出そう・確認問題7.1(1) 平方完成 −ax²+bx = −a(x−b/2a)² + b²/4a と ∫e^{−a u²} du = √(π/a)、数値でも ∫e^{−ax²+bx} dx = √(π/a)e^{b²/4a}",
      _sq == 0 and zero(_gint - sp.sqrt(sp.pi / aG)) and _ok_num)
import cmath
from scipy import integrate as sint
hb_, m_, eps_, Dl = 1.0, 1.3, 0.4, 0.7
def kern_num(delta):
    f = lambda pp: cmath.exp(-delta * pp ** 2 + 1j * pp * Dl / hb_ - 1j * pp ** 2 * eps_ / (2 * m_ * hb_))
    re_ = sint.quad(lambda pp: f(pp).real, -60, 60, limit=4000)[0]
    im_ = sint.quad(lambda pp: f(pp).imag, -60, 60, limit=4000)[0]
    return (re_ + 1j * im_) / (2 * math.pi * hb_)
def kern_formula(delta):
    a_ = delta + 1j * eps_ / (2 * m_ * hb_)
    b_ = 1j * Dl / hb_
    return cmath.sqrt(math.pi / a_) * cmath.exp(b_ ** 2 / (4 * a_)) / (2 * math.pi * hb_)
target = cmath.sqrt(m_ / (2 * math.pi * 1j * hb_ * eps_)) * cmath.exp(1j * m_ * Dl ** 2 / (2 * hb_ * eps_))
check("7 ステップ3・確認問題7.1(2) 短い時間の振幅：減衰 e^{−δp²}（δ = 0.05）つきの数値積分が公式と一致し、δ → 0 の公式が √(m/(2πiℏε)) e^{imΔ²/(2ℏε)}",
      abs(kern_num(0.05) - kern_formula(0.05)) < 1e-6 and abs(kern_formula(1e-12) - target) < 1e-8)
T1_, T2_ = 0.6, 1.1
al1, al2 = m_ / (2 * hb_ * T1_), m_ / (2 * hb_ * T2_)
pref = cmath.sqrt(m_ / (2 * math.pi * 1j * hb_ * T2_)) * cmath.sqrt(m_ / (2 * math.pi * 1j * hb_ * T1_)) * cmath.sqrt(math.pi / (1e-15 - 1j * (al1 + al2)))
check("7 確認問題7.1(3) つなぐと時間が足し算：α1α2/(α1+α2) = m/(2ℏ(T1+T2))、前の係数 = √(m/(2πiℏ(T1+T2)))",
      abs(al1 * al2 / (al1 + al2) - m_ / (2 * hb_ * (T1_ + T2_))) < 1e-12 and abs(pref - cmath.sqrt(m_ / (2 * math.pi * 1j * hb_ * (T1_ + T2_)))) < 1e-9)
# 刻んだ式で x1 を数値積分（減衰つき）して確かめる
def Kfree(xb, xa, T, delta=0.0):
    return cmath.sqrt(m_ / (2 * math.pi * 1j * hb_ * T)) * cmath.exp(1j * m_ * (xb - xa) ** 2 / (2 * hb_ * T))
xs_g = np.linspace(-40, 40, 400001)
dxs = xs_g[1] - xs_g[0]
x0_, x2_ = 0.3, -0.5
damp = np.exp(-1e-4 * xs_g ** 2)
vals = np.array([Kfree(x2_, xv, T2_) * Kfree(xv, x0_, T1_) for xv in xs_g[::40]])
comp = (vals * damp[::40]).sum() * dxs * 40
check("7 ステップ5 刻んだ式で途中の位置を積分すると、時間 T1 + T2 の振幅になる（数値、ゆるい減衰つき）", abs(comp - Kfree(x2_, x0_, T1_ + T2_)) < 2e-2)
TT, mm7, hh7, xx7 = sp.symbols('T_7 m_7 hbar_7 x_7', positive=True)
Ks = sp.sqrt(mm7 / (2 * sp.pi * sp.I * hh7 * TT)) * sp.exp(sp.I * mm7 * xx7 ** 2 / (2 * hh7 * TT))
check("7 確認問題7.3(1) K は自由な粒子のシュレディンガー方程式 iℏ∂_T K = −(ℏ²/2m)∂²_x K を満たす",
      zero(sp.simplify((sp.I * hh7 * sp.diff(Ks, TT) + hh7 ** 2 / (2 * mm7) * sp.diff(Ks, xx7, 2)) / Ks)))
check("7 確認問題7.3(2) |K|² = m/(2πℏT)（x_b によらない）", zero(sp.simplify(Ks * sp.conjugate(Ks) - mm7 / (2 * sp.pi * hh7 * TT))))
tt7 = sp.Symbol('t_7', positive=True)
xa7, xb7 = sp.symbols('x_a7 x_b7', real=True)
xcl = xa7 + (xb7 - xa7) * tt7 / TT
Scl = sp.integrate(mm7 / 2 * sp.diff(xcl, tt7) ** 2, (tt7, 0, TT))
check("7 定理・確認問題7.2(1) S_cl = m(x_b − x_a)²/(2T)", zero(Scl - mm7 * (xb7 - xa7) ** 2 / (2 * TT)))
yb = tt7 * (TT - tt7) * (1 + 3 * tt7 / TT) ** 2   # y(0) = y(T) = 0 の例
Sy = sp.integrate(mm7 / 2 * sp.diff(xcl + yb, tt7) ** 2, (tt7, 0, TT))
check("7 ステップ6・確認問題7.2(2) S[x_cl + y] = S_cl + (m/2)∫ẏ²（y(0) = y(T) = 0 の例で）",
      zero(sp.expand(Sy - Scl - sp.integrate(mm7 / 2 * sp.diff(yb, tt7) ** 2, (tt7, 0, TT)))))
Dy = sp.Symbol('Delta_y', positive=True)
ys = Dy * sp.sin(sp.pi * tt7 / TT)
check("7 例題・確認問題7.2(3) y = Δy sin(πt/T) で (m/2)∫ẏ² = π²mΔy²/(4T)",
      zero(sp.integrate(mm7 / 2 * sp.diff(ys, tt7) ** 2, (tt7, 0, TT)) - sp.pi ** 2 * mm7 * Dy ** 2 / (4 * TT)))
wid = lambda mass, T: math.sqrt(4 * 1.055e-34 * T / (math.pi * mass))
check("7 例題 Δy = √(4ℏT/(πm))：電子 1.0 ns で 3.8e-7 m、ちり 1.0e-15 kg・1.0 s で 3.7e-10 m",
      rel(wid(9.11e-31, 1e-9), 3.8e-7, 0.015) and rel(wid(1e-15, 1.0), 3.7e-10, 0.015))
check("7 確認問題7.3(3) C60（1.2e-24 kg）・10 ms で Δy ≈ 1.1e-6 m", rel(wid(1.2e-24, 0.01), 1.1e-6, 0.04))
# 手が止まりやすいところ：e^{−i(A+B)ε} − e^{−iAε}e^{−iBε} は ε² に比例（乱数のエルミート行列で）
from scipy.linalg import expm
rngT = np.random.default_rng(3)
def herm(n):
    M_ = rngT.normal(size=(n, n)) + 1j * rngT.normal(size=(n, n))
    return (M_ + M_.conj().T) / 2
HA, HB_ = herm(4), herm(4)
errs = [np.linalg.norm(expm(-1j * (HA + HB_) * e_) - expm(-1j * HA * e_) @ expm(-1j * HB_ * e_)) for e_ in (0.02, 0.01)]
lead = np.linalg.norm((HA @ HB_ - HB_ @ HA) / 2) * 0.01 ** 2
check("7 手が止まりやすいところ 分けたときのちがいは ε²[A,B]/2 ほど（ε を半分にすると 1/4）",
      abs(errs[0] / errs[1] - 4) < 0.1 and abs(errs[1] / lead - 1) < 0.05)
check("7 図7.2 S − S_cl = ℏa² で、|a| = √π のとき位相のずれは π（cos = −1）", abs(math.cos(math.sqrt(math.pi) ** 2) + 1) < 1e-12)

# ── 入口テスト ──
mI, wI, xI, vI, pI = sp.symbols('m_I omega_I x_I v_I p_I', positive=True)
LI = mI * vI ** 2 / 2 - mI * wI ** 2 * xI ** 2 / 2
HI = sp.simplify((pI * vI - LI).subs(vI, pI / mI))
check("入口1(1) L = mẋ²/2 − mω²x²/2 → p = mẋ、H = p²/(2m) + mω²x²/2", zero(sp.diff(LI, vI) - mI * vI) and zero(HI - (pI ** 2 / (2 * mI) + mI * wI ** 2 * xI ** 2 / 2)))
rhoI, SI_ = sp.symbols('rho_I S_I', positive=True)
uf = sp.Function('u')(x, t)
LdI = rhoI * sp.diff(uf, t) ** 2 / 2 - SI_ * sp.diff(uf, x) ** 2 / 2
elI = sp.euler_equations(LdI, uf, [x, t])[0].lhs
check("入口1(2) 弦の ℒ から ρu_tt = S u_xx", zero(sp.expand(elI) - sp.expand(-rhoI * sp.diff(uf, t, 2) + SI_ * sp.diff(uf, x, 2))))
aI = ladder(12); wq_ = 1.6
qI = (aI + aI.T) / math.sqrt(2 * wq_); pI_ = -1j * math.sqrt(wq_ / 2) * (aI - aI.T)
HIm = pI_ @ pI_ / 2 + wq_ ** 2 * qI @ qI / 2
cmI = lambda P_, Q_: P_ @ Q_ - Q_ @ P_
blk = slice(0, 9)
check("入口2(1) [H, q] = −ip、[H, p] = iω²q（打ち切った行列の内側で）",
      np.allclose(cmI(HIm, qI)[blk, blk], (-1j * pI_)[blk, blk]) and np.allclose(cmI(HIm, pI_)[blk, blk], (1j * wq_ ** 2 * qI)[blk, blk]))
v12 = np.zeros(12); v12[0] = 1
check("入口2(2) 基底状態で ⟨q⟩ = 0、⟨q²⟩ = 1/(2ω)", abs(v12 @ qI @ v12) < 1e-14 and abs(v12 @ qI @ qI @ v12 - 1 / (2 * wq_)) < 1e-12)
kI = sp.symbols('k_I1:4', real=True); E0v = sp.symbols('E_I1:4', real=True); wI2 = sp.Symbol('w_I2', real=True)
X3I = (x, y, z)
phase = sum(kI[i] * X3I[i] for i in range(3)) - wI2 * t
divE = sum(sp.diff(E0v[i] * sp.cos(phase), X3I[i]) for i in range(3))
check("入口4(2) ∇·E = −(k·E0) sin(k·x − ωt)", zero(divE + sum(kI[i] * E0v[i] for i in range(3)) * sp.sin(phase)))
# ── 到達テスト ──
phf = sp.Function('phi')(x, y, z, t)
LT1 = sp.diff(phf, t) ** 2 / 2 - sum(sp.diff(phf, v) ** 2 for v in (x, y, z)) / 2 - m ** 2 * phf ** 2 / 2
elT1 = sp.euler_equations(LT1, phf, [x, y, z, t])[0].lhs
check("到達1(1) ℒ からクライン-ゴルドン方程式", zero(sp.expand(elT1 - (sum(sp.diff(phf, v, 2) for v in (x, y, z)) - sp.diff(phf, t, 2) - m ** 2 * phf))))
Ar, Br, wT = sp.symbols('A_r B_r omega_T', real=True)
phT = Ar * sp.exp(-sp.I * wT * t) + Br * sp.exp(sp.I * wT * t)
j0T = sp.simplify(sp.expand(sp.I * (sp.conjugate(phT) * sp.diff(phT, t) - phT * sp.diff(sp.conjugate(phT), t))))
check("到達1(3) 一様な φ = A e^{−iωt} + B e^{iωt}：j^0 = 2ω(A² − B²)（交差する項は消える）", zero(j0T - 2 * wT * (Ar ** 2 - Br ** 2)))
NT2 = 1.0 * (1 / 1.973e-7) ** 3 / (6 * math.pi ** 2)
check("到達2(3) 1.0 m³、1.0 eV 以下の基準振動の数 ≈ 2.2e18", rel(NT2, 2.2e18, 0.01))
wa, wb = sp.symbols('w_a w_b', positive=True)
coefT3 = (sp.sqrt(wa / wb) + sp.sqrt(wb / wa)) / 2
check("到達3(1) [a_k, a_k'†] の係数 (1/2)(√(ω/ω') + √(ω'/ω)) は k = k' で 1", zero(coefT3.subs(wb, wa) - 1))
check("到達3(3) ℏck_max = 10 eV：E0/V ≈ 8.2e21 eV/m³（1 eV の 10^4 倍）", rel(rho1 * 1e4, 8.2e21, 0.01))
stT4a = ops[1].T @ ops[-1].T @ vac
stT4b = ops[1].T @ ops[1].T @ vac
check("到達4(1) a_k†a_l†|0⟩ の大きさの2乗 1、(a_k†)²|0⟩ は 2", abs(stT4a @ stT4a - 1) < 1e-12 and abs(stT4b @ stT4b - 2) < 1e-12)
vac6 = np.zeros(N6 * N6); vac6[0] = 1.0
stQ = Aa.conj().T @ Aa.conj().T @ Bb.conj().T @ vac6
Qop = Aa.conj().T @ Aa - Bb.conj().T @ Bb
check("到達4(3) (a†)²b†|0⟩ の電荷は 2 − 1 = +1（a、b を2つの実数の場から作って）", np.allclose(Qop @ stQ, 1 * stQ))
check("到達5(2) 波長 1.0 μm：|p|c = 2πℏc/λ ≈ 1.24 eV", abs(2 * math.pi * 197.3 / 1000 - 1.24) < 0.002)
xh = 10.2 / 0.0259; xl = 4.1e-6 / 0.0259
check("到達5(3) n̄：10.2 eV で ℏω/kT ≈ 394、n̄ ≈ 10^-171；4.1e-6 eV で n̄ ≈ 6.3e3",
      abs(xh - 394) < 0.5 and abs(-xh / math.log(10) + 171) < 0.5 and rel(1 / math.expm1(xl), 6.3e3, 0.01))
AT5 = 4 / 3 / 137.0 * 2.0 ** 3 * (2.68e-4) ** 2
check("到達5(4) |d| = e a0、2.0 eV：A ≈ 5.6e-9 eV ≈ 8.5e6 s^-1、寿命 ≈ 1.2e-7 s",
      rel(AT5, 5.6e-9, 0.01) and rel(AT5 / 6.58e-16, 8.5e6, 0.01) and rel(6.58e-16 / AT5, 1.2e-7, 0.03))
HT6 = -Eb * aB @ aB.T
check("到達6(3) 交換関係なら (d†)²|0⟩ は真空より 2E 低い（−3E と −E）", abs(HT6[2, 2] - HT6[0, 0] + 2 * Eb) < 1e-12)
check("到達6(4) 止まった電子と陽電子：E = 2m = 1.022 MeV、光子1つ 0.511 MeV", abs(2 * 0.511 - 1.022) < 1e-12)
FT, epsT = sp.symbols('F_T epsilon_T', real=True)
v0T = sp.Symbol('v_0T', real=True)
xclT = xa7 + v0T * tt7 + FT * tt7 ** 2 / (2 * mm7)
yT = tt7 * (TT - tt7) * (2 + tt7 / TT)
ST = sp.integrate(mm7 / 2 * sp.diff(xclT + epsT * yT, tt7) ** 2 + FT * (xclT + epsT * yT), (tt7, 0, TT))
check("到達7(3) V = −Fx で m ẍ_cl = F の道では、S[x_cl + εy] の ε の1次の係数が0（y(0) = y(T) = 0 の例）",
      zero(sp.diff(ST, epsT).subs(epsT, 0)))
check("到達7(4) 1.0 g・1.0 s：Δy ≈ 3.7e-16 m", rel(wid(1.0e-3, 1.0), 3.7e-16, 0.015))

# ── 審査の前の直し（第6節の思い出そう） ──
_px, _py, _pz = sp.symbols('p_x p_y p_z', real=True); _m = sp.symbols('m', positive=True)
_Ep = sp.sqrt(_px**2 + _py**2 + _pz**2 + _m**2)
_sx = sp.Matrix([[0, 1], [1, 0]]); _sy = sp.Matrix([[0, -sp.I], [sp.I, 0]]); _sz = sp.Matrix([[1, 0], [0, -1]])
_sp_ = _px * _sx + _py * _sy + _pz * _sz
def _u(phi):
    low = _sp_ * phi / (_Ep + _m)
    return sp.sqrt(_Ep + _m) * sp.Matrix([phi[0], phi[1], low[0], low[1]])
_ups = [_u(sp.Matrix([1, 0])), _u(sp.Matrix([0, 1]))]
check("審査の前 6 思い出そう u(p,s)†u(p,s′) = 2E_p δ_ss′（s ≠ s′ も）",
      all(sp.simplify((_ups[i].H * _ups[j])[0] - (2 * _Ep if i == j else 0)) == 0 for i in range(2) for j in range(2)))
_C = sp.Matrix([[0, 0, 0, 1], [0, 0, -1, 0], [0, -1, 0, 0], [1, 0, 0, 0]])
check("審査の前 6 思い出そう C は実数の対称行列で C² = I、C†C = I",
      _C == _C.T and all(x.is_real for x in _C) and _C * _C == sp.eye(4) and _C.H * _C == sp.eye(4))

# ── 審査のあと（役7）：審査役の申し送りから足した検算 ──
_t, _x = sp.symbols('t x', real=True)
_m, _lam = sp.symbols('m lambda', positive=True)
_f = sp.Function('f', real=True)(_t, _x)
# 1.1(3)：φ⁴ の項を加えても、場の方程式からエネルギーが保存する（1次元で ∂t H − ∂x(φt φx) = 0）
_H4 = sp.diff(_f, _t)**2 / 2 + sp.diff(_f, _x)**2 / 2 + _m**2 * _f**2 / 2 + _lam / 24 * _f**4
_eom4 = sp.diff(_f, _x, 2) - _m**2 * _f - _lam / 6 * _f**3          # φtt = φxx − m²φ − (λ/6)φ³
_cons = sp.diff(_H4, _t) - sp.diff(sp.diff(_f, _t) * sp.diff(_f, _x), _x)
check("審査のあと 1.1(3) φ⁴ を加えても ∂t ℋ = ∇·(φ̇∇φ)（エネルギーの保存）",
      sp.simplify(_cons.subs(sp.Derivative(_f, (_t, 2)), _eom4)) == 0)
# 1.2(2)：φ = (φ1 + iφ2)/√2 で j⁰ = φ2 φ̇1 − φ1 φ̇2、j = φ1∇φ2 − φ2∇φ1、連続の式
_p1 = sp.Function('p1', real=True)(_t, _x); _p2 = sp.Function('p2', real=True)(_t, _x)
_c = (_p1 + sp.I * _p2) / sp.sqrt(2); _cs = (_p1 - sp.I * _p2) / sp.sqrt(2)
_j0 = sp.expand(sp.I * (_cs * sp.diff(_c, _t) - _c * sp.diff(_cs, _t)))
_j1 = sp.expand(-sp.I * (_cs * sp.diff(_c, _x) - _c * sp.diff(_cs, _x)))
_kg = {sp.Derivative(_p1, (_t, 2)): sp.diff(_p1, _x, 2) - _m**2 * _p1, sp.Derivative(_p2, (_t, 2)): sp.diff(_p2, _x, 2) - _m**2 * _p2}
check("審査のあと 1.2(2) j⁰ = φ2φ̇1 − φ1φ̇2、j = φ1∇φ2 − φ2∇φ1、∂t j⁰ + ∇·j = 0",
      sp.simplify(_j0 - (_p2 * sp.diff(_p1, _t) - _p1 * sp.diff(_p2, _t))) == 0
      and sp.simplify(_j1 - (_p1 * sp.diff(_p2, _x) - _p2 * sp.diff(_p1, _x))) == 0
      and sp.simplify((sp.diff(_j0, _t) + sp.diff(_j1, _x)).subs(_kg)) == 0)
# 第1節 ステップ5（案 1-8）：複素スカラー場の ℋ = |φ̇|² + |∇φ|² + m²|φ|²（π = φ̇*、π* = φ̇ から）
_a, _b, _g = sp.symbols('a b g')      # φ̇, φ̇*, ∇φ（1成分）とその共役は独立な記号で
_ac, _bc, _gc = sp.symbols('ac bc gc')
_Lc = _a * _ac - _g * _gc - _m**2 * _b * _bc
_Hc = sp.diff(_Lc, _a) * _a + sp.diff(_Lc, _ac) * _ac - _Lc
check("審査のあと 1 ステップ5 複素スカラー場の ℋ = |φ̇|² + |∇φ|² + m²|φ|²",
      sp.expand(_Hc - (_a * _ac + _g * _gc + _m**2 * _b * _bc)) == 0)
# 第3節 深追い注意：カシミールの力 π²ℏc/(240 d⁴)、d = 1 μm で約 1.3 mPa
_hbar, _cc = 1.054571817e-34, 2.99792458e8
check("審査のあと 3 深追い注意 カシミールの圧力 π²ℏc/(240 d⁴) = 1.3 mPa（d = 1 μm）",
      rel(math.pi**2 * _hbar * _cc / (240 * 1e-6**4), 1.3e-3, 0.01))
# 記号と言葉（案 F-1）：v = C u* は (−α·p + βm) v = −E_p v を満たし、C v* = u
_s = [np.array([[0, 1], [1, 0]], complex), np.array([[0, -1j], [1j, 0]], complex), np.array([[1, 0], [0, -1]], complex)]
_Z = np.zeros((2, 2), complex); _I2 = np.eye(2)
_beta = np.block([[_I2, _Z], [_Z, -_I2]]); _al = [np.block([[_Z, s_], [s_, _Z]]) for s_ in _s]
_Cm = 1j * _beta @ _al[1]
_pv = np.array([0.3, -0.7, 1.1]); _mm = 0.8; _E = np.sqrt(_pv @ _pv + _mm**2)
_sp = sum(_pv[i] * _s[i] for i in range(3))
_okv = True
for _chi in (np.array([1, 0], complex), np.array([0, 1], complex)):
    _u = np.concatenate([np.sqrt(_E + _mm) * _chi, _sp @ _chi / np.sqrt(_E + _mm)])
    _v = _Cm @ _u.conj()
    _op = -sum(_pv[i] * _al[i] for i in range(3)) + _mm * _beta
    _okv &= np.allclose(_op @ _v, -_E * _v) and np.allclose(_Cm @ _v.conj(), _u)
check("審査のあと 記号と言葉 v = Cu* は (−α·p + βm)v = −E_p v、C v* = u", _okv)
# 入口3：∇ × (∇ × A) = ∇(∇·A) − ∇²A
_X = sp.symbols('X Y Zc', real=True)
_A = [sp.Function(n_, real=True)(*_X) for n_ in ('A1', 'A2', 'A3')]
def _curl(F):
    return [sp.diff(F[2], _X[1]) - sp.diff(F[1], _X[2]), sp.diff(F[0], _X[2]) - sp.diff(F[2], _X[0]), sp.diff(F[1], _X[0]) - sp.diff(F[0], _X[1])]
_divA = sum(sp.diff(_A[i], _X[i]) for i in range(3))
check("審査のあと 入口3 ∇×(∇×A) = ∇(∇·A) − ∇²A",
      all(sp.simplify(_curl(_curl(_A))[i] - (sp.diff(_divA, _X[i]) - sum(sp.diff(_A[i], _X[j], 2) for j in range(3)))) == 0 for i in range(3)))
# 到達2(3)（R に書きかえた答え）：R = 1 eV/(ℏc)、N = V R³/(6π²) ≈ 2.2e18（V = 1 m³）
_R = 1.0 / 1.973e-7
check("審査のあと 到達2(3) R = 5.07e6 /m、N = R³/(6π²) ≈ 2.2e18", rel(_R, 5.07e6, 1e-3) and rel(_R**3 / (6 * math.pi**2), 2.2e18, 0.01))

print("すべて OK" if ok_all else "NG があります")
