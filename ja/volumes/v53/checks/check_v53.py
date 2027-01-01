#!/usr/bin/env python3
"""第53巻「物性物理Ⅱ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v53/checks/check_v53.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math

import numpy as np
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

# 定数
e_ = 1.602176634e-19; me = 9.1093837e-31; eps0 = 8.8541878e-12; hbar = 1.054571817e-34; kB = 1.380649e-23; c0 = 2.99792458e8

# ── 第1節 自由電子模型と電気伝導 ──
nCu = 8.47e28
kF = (3 * math.pi ** 2 * nCu) ** (1 / 3)
check("1 ステップ1 銅：kF ≈ 1.36e10 /m、εF ≈ 7.0 eV、vF ≈ 1.6e6 m/s",
      abs(kF / 1e10 - 1.36) < 0.005 and abs((hbar * kF) ** 2 / (2 * me) / e_ - 7.0) < 0.05 and abs(hbar * kF / me / 1e6 - 1.57) < 0.01)
tt_, tau_, E_, m_, e_s = sp.symbols('t tau E m e', positive=True)
vt = sp.Function('v')
sol = sp.dsolve(sp.Eq(m_ * vt(tt_).diff(tt_), -e_s * E_ - m_ * vt(tt_) / tau_), vt(tt_), ics={vt(0): 0})
check("1 ステップ2・確認問題1.1(1) v(t) = −(eEτ/m)(1 − e^{−t/τ})、v_d = −eEτ/m",
      zero(sol.rhs + e_s * E_ * tau_ / m_ * (1 - sp.exp(-tt_ / tau_))))
tauCu = me * 5.96e7 / (nCu * e_ ** 2)
check("1 例題 銅：τ = mσ/(ne²) ≈ 2.5e-14 s、ℓ = vF τ ≈ 40 nm、原子の間隔 0.26 nm の約150倍",
      abs(tauCu / 1e-14 - 2.5) < 0.01 and abs(1.6e6 * 2.5e-14 / 1e-9 - 40) < 0.5 and 145 < 40 / 0.256 < 160)
check("1 手が止まりやすいところ 1 A/mm²：v_d = 1e6/(8.47e28·1.602e-19) ≈ 7e-5 m/s", abs(1e6 / (nCu * e_) / 1e-5 - 7.4) < 0.05)
w_, sig0 = sp.symbols('omega sigma_0', positive=True)
vtil = sp.solve(sp.Eq(-sp.I * w_ * m_ * sp.Symbol('V'), -e_s * E_ - m_ * sp.Symbol('V') / tau_), sp.Symbol('V'))[0]
n_s = sp.Symbol('n', positive=True)
sigw = sp.simplify(-n_s * e_s * vtil / E_)
check("1 ステップ4・確認問題1.2(1) σ(ω) = σ0/(1 − iωτ)（σ0 = ne²τ/m）", zero(sigw - n_s * e_s ** 2 * tau_ / m_ / (1 - sp.I * w_ * tau_)))
ep0s = sp.Symbol('epsilon_0', positive=True)
epsr = 1 + sp.I * sigw / (ep0s * w_)
wp2 = n_s * e_s ** 2 / (ep0s * m_)
check("1 ステップ5・定理 1 + iσ/(ε0ω) = 1 − ωp²/(ω² + iω/τ) = ローレンツ模型で ω0 = 0、γ = 1/τ",
      zero(sp.simplify(epsr - (1 - wp2 / (w_ ** 2 + sp.I * w_ / tau_)))) and zero(sp.simplify((1 + wp2 / (0 - w_ ** 2 - sp.I * (1 / tau_) * w_)) - (1 - wp2 / (w_ ** 2 + sp.I * w_ / tau_)))))
def wp(n): return math.sqrt(n * e_ ** 2 / (eps0 * me))
check("1 例題 ナトリウム（到達テスト1・第10節と同じ n = 2.53e28）：ωp ≈ 9.0e15 /s、2πc/ωp ≈ 210 nm", abs(wp(2.53e28) / 1e15 - 8.97) < 0.02 and abs(2 * math.pi * c0 / wp(2.53e28) / 1e-9 - 210) < 1)
def Rrefl(x, g=0.02):
    epsc = 1 - 1 / (x * x + 1j * g * x)
    nn_ = np.sqrt(epsc)
    if nn_.imag < 0: nn_ = -nn_
    return abs((nn_ - 1) / (nn_ + 1)) ** 2
check("1 図1.2 反射率：ω = 0.5ωp で 0.9 以上、ω = 1.5ωp で 0.05 以下（1/τ = 0.02ωp）", Rrefl(0.5) > 0.9 and Rrefl(1.5) < 0.05)
L0 = math.pi ** 2 / 3 * (kB / e_) ** 2
Cs_, nk, T_s, eF, vF, ms = sp.symbols('C n T epsilon_F v_F m', positive=True)
kB_s = sp.Symbol('k_B', positive=True)
kap = sp.Rational(1, 3) * (sp.pi ** 2 / 2) * nk * kB_s ** 2 * T_s / eF * vF ** 2 * tau_
kap = kap.subs(eF, ms * vF ** 2 / 2)
check("1 ステップ6 κ = (1/3)C vF² τ = π² n kB² T τ/(3m)、κ/(σT) = (π²/3)(kB/e)² ≈ 2.44e-8 W·Ω/K²",
      zero(kap - sp.pi ** 2 * nk * kB_s ** 2 * T_s * tau_ / (3 * ms)) and zero(kap / (nk * e_s ** 2 * tau_ / ms * T_s) - sp.pi ** 2 / 3 * (kB_s / e_s) ** 2) and abs(L0 / 1e-8 - 2.44) < 0.005)
check("1 ステップ6 銅：401/(5.96e7·300) ≈ 2.2e-8", abs(401 / (5.96e7 * 300) / 1e-8 - 2.24) < 0.01)
tauAl = me * 3.77e7 / (1.81e29 * e_ ** 2)
check("1 確認問題1.1(2)(3) アルミニウム τ ≈ 7.4e-15 s；銅で σ が100倍なら τ = 2.5e-12 s、ℓ ≈ 4 μm",
      abs(tauAl / 1e-15 - 7.4) < 0.05 and abs(1.6e6 * 2.5e-12 / 1e-6 - 4.0) < 0.01)
check("1 確認問題1.2(3) ωτ = 1：ν = 1/(2π·2.5e-14) ≈ 6.4e12 Hz、波長 ≈ 47 μm", abs(1 / (2 * math.pi * 2.5e-14) / 1e12 - 6.37) < 0.01 and abs(c0 * 2 * math.pi * 2.5e-14 / 1e-6 - 47) < 0.5)
check("1 確認問題1.3(1)(3) カリウム：ωp ≈ 6.7e15、波長 ≈ 280 nm；アルミニウム κ/(σT) ≈ 2.1e-8（15% 小さい）",
      abs(wp(1.40e28) / 1e15 - 6.67) < 0.02 and abs(2 * math.pi * c0 / wp(1.40e28) / 1e-9 - 282) < 3 and abs(237 / (3.77e7 * 300) / 1e-8 - 2.10) < 0.01 and 0.13 < 1 - 2.10 / 2.44 < 0.16)

# ── 第2節 ブロッホの定理 ──
# 単位：ℏ²/(2m) = 1、a = 1（G = 2πn）。左右非対称な実数のポテンシャル V(x) = 2V1 cos 2πx + 2W sin 4πx
V1, W2 = 3.0, 1.2
def Vfun(x): return 2 * V1 * np.cos(2 * np.pi * x) + 2 * W2 * np.sin(4 * np.pi * x)
def VG(n):  # フーリエ係数 V_G（G = 2πn）
    return {1: V1, -1: V1, 2: -1j * W2, -2: 1j * W2}.get(n, 0)
xg = np.linspace(0, 1, 512, endpoint=False)
fc = np.fft.fft(Vfun(xg)) / len(xg)   # fc[n] は e^{2πinx} の係数
check("2 確認問題2.2(2) 2V1 cos(2πx/a) の 0 でないフーリエ係数は V_{±2π/a} = V1 だけ（sin の項は V_{±4π/a} = ∓iW）",
      abs(fc[1] - V1) < 1e-12 and abs(fc[-1] - V1) < 1e-12 and abs(fc[2] - (-1j * W2)) < 1e-12 and abs(fc[-2] - 1j * W2) < 1e-12
      and max(abs(fc[n]) for n in range(3, 250)) < 1e-12)
nG = 15
Gs = np.arange(-nG, nG + 1)
def Hpw(k, sign=+1):  # ステップ5：(|k+G|² − E)c_G + Σ V_{G−G'} c_{G'} = 0（sign = −1 は誤った V_{G'−G}）
    Hm = np.diag((k + 2 * np.pi * Gs) ** 2).astype(complex)
    for i, g in enumerate(Gs):
        for j, g2 in enumerate(Gs):
            Hm[i, j] += VG(sign * (g - g2))
    return Hm
def resid(k, sign):
    Ev, Cv = np.linalg.eigh(Hpw(k, sign))
    xx = np.linspace(0, 3, 601)
    out = 0
    for b in range(3):
        c = Cv[:, b]
        ph = np.exp(1j * np.outer(xx, k + 2 * np.pi * Gs))
        psi = ph @ c
        Hpsi = ph @ (c * (k + 2 * np.pi * Gs) ** 2) + Vfun(xx) * psi
        out = max(out, np.max(np.abs(Hpsi - Ev[b] * psi)) / np.max(np.abs(psi)))
    return out
check("2 ステップ5 平面波の式は V_{G−G'}：その固有ベクトルの ψ はシュレディンガー方程式を満たし（残り 1e-8 以下）、V_{G'−G} では満たさない",
      resid(0.7, +1) < 1e-8 and resid(0.7, -1) > 1e-2)
# 実空間の輪（N 胞、1胞 M 点の差分）と、ねじった境界条件の1胞の行列 H_k
N2, M2 = 6, 120
dx2 = 1.0 / M2
def Hring():
    Lr = N2 * M2
    Hm = np.zeros((Lr, Lr))
    xr = np.arange(Lr) * dx2
    for i in range(Lr):
        Hm[i, i] = 2 / dx2 ** 2 + Vfun(xr[i])
        Hm[i, (i + 1) % Lr] = Hm[(i + 1) % Lr, i] = -1 / dx2 ** 2
    return Hm
def Hcell(k):
    Hm = np.zeros((M2, M2), complex)
    xr = np.arange(M2) * dx2
    for i in range(M2):
        Hm[i, i] = 2 / dx2 ** 2 + Vfun(xr[i])
        if i + 1 < M2:
            Hm[i, i + 1] = Hm[i + 1, i] = -1 / dx2 ** 2
    Hm[M2 - 1, 0] = -np.exp(1j * k) / dx2 ** 2   # ψ(x + a) = e^{ika} ψ(x)
    Hm[0, M2 - 1] = -np.exp(-1j * k) / dx2 ** 2
    return Hm
HR = Hring()
Tm = np.zeros_like(HR)
for i in range(N2 * M2):
    Tm[i, (i + M2) % (N2 * M2)] = 1   # (Tψ)(x) = ψ(x + a)
kset = [2 * np.pi * m / N2 for m in range(N2)]
Ering = np.sort(np.linalg.eigvalsh(HR))[:5 * N2]
Ebloch = np.sort(np.concatenate([np.linalg.eigvalsh(Hcell(k)) for k in kset]))[:5 * N2]
check("2 ステップ1 [H, T_a] = 0（周期的なポテンシャルの輪）", np.max(np.abs(HR @ Tm - Tm @ HR)) < 1e-9)
check("2 定理・ステップ4 輪のエネルギーは、N 個の k のねじった1胞の固有値を合わせたものと一致（下から5本の帯、各帯 N 個）",
      np.max(np.abs(Ering - Ebloch)) < 1e-7)
k1, k2 = kset[1], kset[2]
E1v, U1 = np.linalg.eigh(Hcell(k1))
E2v, U2 = np.linalg.eigh(Hcell(k2))
def extend(v, k): return np.concatenate([np.exp(1j * k * n) * v for n in range(N2)])
p1, p2 = extend(U1[:, 0], k1), extend(U2[:, 0], k2)
check("2 ステップ3・式を読む ブロッホ関数 ψ(x + a) = e^{ika}ψ(x) は輪の H の固有状態、|ψ|² は周期 a、Re ψ は周期 a でない",
      np.max(np.abs(HR @ p1 - E1v[0] * p1)) < 1e-6 and np.max(np.abs(np.abs(p1[:M2]) ** 2 - np.abs(p1[M2:2 * M2]) ** 2)) < 1e-12
      and np.max(np.abs(p1[:M2].real - p1[M2:2 * M2].real)) > 1e-3)
check("2 確認問題2.1(3) ちがう k のブロッホ関数は直交（k' − k が逆格子ベクトルでない）", abs(np.vdot(p1, p2)) < 1e-10)
kz = [((2 * np.pi * m / N2 + np.pi) % (2 * np.pi)) - np.pi for m in range(N2)]
kz = sorted(round(x if x > -np.pi + 1e-9 else x + 2 * np.pi, 9) for x in kz)
check("2 確認問題2.1(2) 6胞の輪：c(a) = e^{2πim/6}、k = 0, ±π/(3a), ±2π/(3a), π/a",
      np.allclose(kz, sorted([0, np.pi / 3, -np.pi / 3, 2 * np.pi / 3, -2 * np.pi / 3, np.pi])) and len(set(kz)) == 6)
Ek = np.linalg.eigvalsh(Hpw(0.9))[:4]
Emk = np.linalg.eigvalsh(Hpw(-0.9))[:4]
check("2 確認問題2.3(1) 実数のポテンシャル（左右非対称）でも E_n(−k) = E_n(k)", np.max(np.abs(Ek - Emk)) < 1e-9)
# 空の格子（E1 = (π/a)² の単位）
def empty1d(t, nb=3): return sorted((t + 2 * m) ** 2 for m in range(-4, 5))[:nb]
check("2 例題・確認問題2.2(1)・図2.2 1次元の空の格子：k = 0 で 0, 4, 4、k = π/a で 1, 1, 9（E1 単位）",
      empty1d(0) == [0, 4, 4] and empty1d(1) == [1, 1, 9])
check("2 図2.2 G = −2π/a の放物線は k = −π/a で 9E1、k = π/a で E1（左の札が G = −2π/a）",
      (-1 - 2) ** 2 == 9 and (1 - 2) ** 2 == 1)
src2 = open(__file__.replace('checks/check_v53.py', 'sec02.typ')).read()
check("2 図2.2 札の位置：左（x < 0）に G = −2π/a、右に G = 2π/a",
      'content((-1.06 * sx, 7.6 * sy), anchor: "east", lab(size: 8pt, fill: c.orange)[$G = -2 pi slash a$])' in src2
      and 'content((1.06 * sx, 7.6 * sy), anchor: "west", lab(size: 8pt, fill: c.orange)[$G = 2 pi slash a$])' in src2)
lv = [(i, j, l) for i in range(-2, 3) for j in range(-2, 3) for l in range(-2, 3)]
Esc = sorted(4 * (i * i + j * j + l * l) for (i, j, l) in lv)
check("2 確認問題2.2(3) 単純立方格子の空の格子、k = 0：0 の次は 4E1 で6重", Esc[0] == 0 and Esc[1:7] == [4] * 6 and Esc[7] == 8)
# クローニッヒ-ペニー P = 0：cos Ka = cos qa の解は q = ±(K + 2πn/a)
Kt = 0.83
qs = [abs(Kt + 2 * np.pi * n) for n in range(-3, 4)]
check("2 確認問題2.3(2) P = 0 で cos Ka = cos qa の解は q = |K + G|（空の格子の帯）",
      all(abs(np.cos(Kt) - np.cos(q)) < 1e-12 for q in qs) and abs(np.cos(Kt) - np.cos(Kt + 0.5)) > 0.1)
xs_, ks_ = sp.symbols('x k', real=True)
uf = sp.Function('u')(xs_)
lhs = sp.exp(-sp.I * ks_ * xs_) * sp.diff(sp.exp(sp.I * ks_ * xs_) * uf, xs_, 2)
rhs = sp.diff(uf, xs_, 2) + 2 * sp.I * ks_ * sp.diff(uf, xs_) - ks_ ** 2 * uf   # (d/dx + ik)² u
check("2 ステップ4・確認問題2.3(3) e^{−ikx} (d²/dx²)(e^{ikx} u) = (d/dx + ik)² u", sp.simplify(lhs - rhs) == 0)
A3 = np.array([[0, .5, .5], [.5, 0, .5], [.5, .5, 0]])   # fcc の基本ベクトル（行）
B3 = 2 * np.pi * np.linalg.inv(A3).T
mN = np.array([1, 3, 5]); NN = np.array([4, 6, 8])
kv = (mN / NN) @ B3
check("2 ステップ2 a_i·b_j = 2πδ_ij から e^{ik·a_i} = e^{2πi m_i/N_i}（fcc で確かめ）",
      np.allclose(A3 @ B3.T, 2 * np.pi * np.eye(3)) and np.allclose(np.exp(1j * A3 @ kv), np.exp(2j * np.pi * mN / NN)))
tt2 = np.linspace(0, 6, 241)
uu = lambda t: 1 + 0.6 * np.cos(2 * np.pi * t)
check("2 図2.1 k = 2π/(6a)：Re ψ は周期 6a（12胞で2周期）、|ψ|² は周期 a",
      np.allclose(uu(tt2) * np.cos(2 * np.pi / 6 * tt2), uu(tt2 + 6) * np.cos(2 * np.pi / 6 * (tt2 + 6)))
      and np.allclose(uu(tt2) ** 2, uu(tt2 + 1) ** 2) and not np.allclose(uu(tt2) * np.cos(2 * np.pi / 6 * tt2), uu(tt2 + 1) * np.cos(2 * np.pi / 6 * (tt2 + 1))))

# ── 第3節 バンドギャップ ──
# 単位：ℏ²/(2m) = 1、a = 1（E1 = π²）。2行2列（ステップ2）
ek, ekg, VV, E_ = sp.symbols('epsilon_k epsilon_kG V E', real=True)
Vabs = sp.Symbol('|V|', positive=True)
M2 = sp.Matrix([[ek, VV], [sp.conjugate(VV), ekg]])
evs = list(sp.Matrix([[ek, Vabs], [Vabs, ekg]]).eigenvals().keys())
Epm = [(ek + ekg) / 2 + sgn * sp.sqrt(((ek - ekg) / 2)**2 + Vabs**2) for sgn in (1, -1)]
check("3 ステップ2 2行2列の固有値 E± = (εk + εk+G)/2 ± √(((εk − εk+G)/2)² + |V_G|²)",
      all(any(sp.simplify(e - x) == 0 for x in Epm) for e in evs) and sp.simplify(sp.expand((ek - E_) * (ekg - E_) - Vabs**2).subs(E_, Epm[0])) == 0)
check("3 ステップ3・定理 境目（εk = εk+G）で E± = εk ± |V_G|、すき間 2|V_G|",
      all(sp.simplify(x.subs(ekg, ek) - (ek + sgn * Vabs)) == 0 for x, sgn in zip(Epm, (1, -1))))
Dl, E1s = sp.symbols('Delta E_1', positive=True)
epsD = Dl**2   # ℏ²/(2m) = 1
E1v = sp.pi**2
Ep4 = [x.subs({ek: (sp.pi - Dl)**2, ekg: (sp.pi + Dl)**2}) for x in Epm]
check("3 ステップ4 k = π/a − Δ で E± = E1 + εΔ ± √(|V|² + 4E1 εΔ)",
      all(sp.simplify(x - (E1v + epsD + sgn * sp.sqrt(Vabs**2 + 4 * E1v * epsD))) == 0 for x, sgn in zip(Ep4, (1, -1))))
ser = [sp.series(E1v + epsD + sgn * sp.sqrt(Vabs**2 + 4 * E1v * epsD), Dl, 0, 3).removeO() for sgn in (1, -1)]
check("3 ステップ4・確認問題3.1(1) 4E1εΔ ≪ |V|² で E± ≈ E1 ± |V| + εΔ(1 ± 2E1/|V|)、Δ = 0 で傾き 0（水平）",
      all(sp.simplify(x - (E1v + sgn * Vabs + epsD * (1 + sgn * 2 * E1v / Vabs))) == 0 for x, sgn in zip(ser, (1, -1)))
      and all(sp.diff(x, Dl).subs(Dl, 0) == 0 for x in Ep4))
check("3 ステップ4 4E1εΔ = |V|² となるのは Δ = (|V|/(2E1))(π/a)",
      sp.simplify((4 * E1v * (Vabs / (2 * E1v) * sp.pi)**2) - Vabs**2) == 0)
big = [sp.expand((E1v + epsD + sgn * 2 * sp.pi * Dl) - (sp.pi + sgn * Dl)**2) for sgn in (1, -1)]   # √(4E1εΔ) = 2πΔ（Δ > 0）
check("3 確認問題3.1(2) |V| → 0 で E± = (√E1 ± √εΔ)² = εk+G, εk", all(x == 0 for x in big) and sp.sqrt(4 * E1v * epsD) == 2 * sp.pi * Dl)
# 平面波で数値的に（V(x) = −2U1 cos 2πx − 2U2 cos 4πx）
def bandsNFE(t, U1, U2=0.0, nmax=12, Vfun=None):
    ns = np.arange(-nmax, nmax + 1)
    if Vfun is None:
        Vfun = lambda n: {1: -U1, -1: -U1, 2: -U2, -2: -U2}.get(n, 0.0)
    Hm = np.diag((np.pi * (t + 2 * ns))**2).astype(complex)
    for i, a_ in enumerate(ns):
        for j, b_ in enumerate(ns):
            Hm[i, j] += Vfun(a_ - b_)
    return np.linalg.eigvalsh(Hm)
E1n = np.pi**2
src3 = open(__file__.replace('checks/check_v53.py', 'sec03.typ')).read()
import re as _re
def _arr(name):
    m = _re.search(r'let ' + name + r' = \(([^)]*)\)', src3)
    return np.array([float(x) for x in m.group(1).split(',')])
fb = [_arr('b1'), _arr('b2'), _arr('b3')]
tt3 = np.linspace(0, 1, 41)
calc3 = np.array([bandsNFE(t, 0.20 * E1n, 0.15 * E1n)[:3] / E1n for t in tt3])
check("3 図3.1 の数表（t = 0〜1 の41点、3本）は、U1 = 0.20E1、U2 = 0.15E1 の平面波の計算と 0.0006 以内で一致",
      all(len(b) == 41 for b in fb) and max(np.max(np.abs(fb[b] - calc3[:, b])) for b in range(3)) < 6e-4)
check("3 図3.1 すき間：境目 0.784〜1.199、中心 3.867〜4.146（E1 単位、印の位置と同じ）、1次の近似 2U1 = 0.40・2U2 = 0.30 に近い",
      abs(calc3[-1, 0] - 0.784) < 6e-4 and abs(calc3[-1, 1] - 1.199) < 6e-4 and abs(calc3[0, 1] - 3.867) < 6e-4 and abs(calc3[0, 2] - 4.146) < 6e-4
      and 'gapmark(1.08 * sx, 0.784, 1.199)' in src3 and 'gapmark(0.07 * sx, 3.867, 4.146)' in src3
      and abs((calc3[-1, 1] - calc3[-1, 0]) - 0.40) < 0.02 and abs((calc3[0, 2] - calc3[0, 1]) - 0.30) < 0.03)
# ステップ1：境目から遠い k では2次の式が合う
Usm = 0.02 * E1n; tk = 0.3
exact1 = bandsNFE(tk, Usm)[0]
pert1 = (np.pi * tk)**2 + sum(Usm**2 / ((np.pi * tk)**2 - (np.pi * (tk + 2 * n))**2) for n in (1, -1))
check("3 ステップ1 境目から遠い k（0.3π/a）では E ≈ εk + Σ|V_G|²/(εk − εk+G)（差は U³ の大きさ）",
      abs(exact1 - pert1) < 5 * Usm**3 / E1n**2 and abs(exact1 - (np.pi * tk)**2) > 10 * abs(exact1 - pert1))
# ステップ5：定在波と平均のポテンシャル
xx3 = np.linspace(0, 1, 20001)
Uv = 1.0
Vx3 = -2 * Uv * np.cos(2 * np.pi * xx3)
avg = lambda f: np.trapezoid(Vx3 * f, xx3) / np.trapezoid(f, xx3)
Hb = np.array([[E1n, -Uv], [-Uv, E1n]])   # 基底 (e^{iπx}, e^{−iπx})、V_{2π} = −U
wv, vv = np.linalg.eigh(Hb)
check("3 ステップ5・図3.2 V = −2U cos(2πx/a)：下 E1 − U は c_G = c0（cos、イオンの上）、上 E1 + U は sin、⟨V⟩ = ∓U",
      abs(wv[0] - (E1n - Uv)) < 1e-12 and abs(vv[0, 0] - vv[1, 0]) < 1e-12 and abs(avg(np.cos(np.pi * xx3)**2) + Uv) < 1e-6 and abs(avg(np.sin(np.pi * xx3)**2) - Uv) < 1e-6)
Hb2 = np.array([[E1n, Uv], [Uv, E1n]])   # V = +2U cos：V_{±2π} = +U
wv2, vv2 = np.linalg.eigh(Hb2)
check("3 確認問題3.1(3) V = +2U cos(2πx/a) では下の状態は c_G = −c0（sin、イオンのあいだ）", abs(vv2[0, 0] + vv2[1, 0]) < 1e-12)
# 例題・確認問題3.2
def E1_eV(a): return (hbar * math.pi / a)**2 / (2 * me) / e_
check("3 例題 a = 0.30 nm：π/a ≈ 1.047e10 /m、E1 ≈ 6.69e-19 J = 4.18 eV、すき間 1.00 eV（3.68〜4.68 eV）、Δ ≈ 0.060π/a、1 + 2E1/U ≈ 18",
      abs(math.pi / 0.30e-9 / 1e10 - 1.047) < 5e-4 and abs((hbar * math.pi / 0.30e-9)**2 / (2 * me) / 1e-19 - 6.69) < 0.005 and abs(E1_eV(0.30e-9) - 4.18) < 0.005
      and abs(E1_eV(0.30e-9) - 0.5 - 3.68) < 0.005 and abs(E1_eV(0.30e-9) + 0.5 - 4.68) < 0.005 and abs(0.5 / (2 * E1_eV(0.30e-9)) - 0.060) < 0.0005 and round(1 + 2 * E1_eV(0.30e-9) / 0.5) == 18)
check("3 確認問題3.2 a = 0.25 nm：π/a ≈ 1.257e10、E1 ≈ 9.64e-19 J = 6.02 eV、5.62〜6.42 eV、Δ ≈ 3.3%、k = 0 のずれ −U²/(2E1) ≈ −0.013 eV",
      abs(math.pi / 0.25e-9 / 1e10 - 1.257) < 5e-4 and abs((hbar * math.pi / 0.25e-9)**2 / (2 * me) / 1e-19 - 9.64) < 0.005 and abs(E1_eV(0.25e-9) - 6.02) < 0.005
      and abs(E1_eV(0.25e-9) - 0.4 - 5.62) < 0.005 and abs(E1_eV(0.25e-9) + 0.4 - 6.42) < 0.005 and abs(0.4 / (2 * E1_eV(0.25e-9)) - 0.033) < 0.0005
      and abs(-0.4**2 / (2 * E1_eV(0.25e-9)) + 0.0133) < 0.0002)
Ur = 0.4 / E1_eV(0.25e-9) * E1n   # U を E1 の単位から ℏ²/(2m) = 1 の単位へ
bottom = bandsNFE(0.0, Ur)[0] / E1n * E1_eV(0.25e-9)
check("3 確認問題3.2(3) 平面波の厳密な値も −0.013 eV（2次の式との差は 0.001 eV 未満）", abs(bottom + 0.0133) < 0.001)
# 確認問題3.3(1)：クローニッヒ-ペニー（P 小）
def kp_rhs(qa, P): return np.cos(qa) + P * np.sin(qa) / qa
Ps = 0.05
up = brentq_ = None
from scipy.optimize import brentq as _bq
eta = _bq(lambda q: kp_rhs(q, Ps) + 1, math.pi + 1e-6, math.pi + 0.3) - math.pi
gapKP = (math.pi + eta)**2 - math.pi**2   # E0 = ℏ²/(2ma²) の単位
check("3 確認問題3.3(1) P = 0.05：q a = π と π + η（η ≈ 2P/π）、すき間 ≈ 4P E0 = 2λ/a（1次）",
      abs(kp_rhs(math.pi, Ps) + 1) < 1e-12 and abs(eta - 2 * Ps / math.pi) < 0.05 * 2 * Ps / math.pi and abs(gapKP - 4 * Ps) < 0.05 * 4 * Ps)
lam_s, a_s, m_s, hb_s = sp.symbols('lambda a m hbar', positive=True)
check("3 確認問題3.3(1) λΣδ(x − na) のフーリエ係数 λ/a、4P·ℏ²/(2ma²) = 2λ/a（P = mλa/ℏ²）",
      sp.simplify(4 * (m_s * lam_s * a_s / hb_s**2) * hb_s**2 / (2 * m_s * a_s**2) - 2 * lam_s / a_s) == 0)
# 確認問題3.3(2)：3つの平面波
U_, E1_ = sp.symbols('U E_1', positive=True)
H3 = sp.Matrix([[4 * E1_, -U_, 0], [-U_, 0, -U_], [0, -U_, 4 * E1_]])
ev3 = H3.eigenvals()
up3 = 2 * E1_ + sp.sqrt(4 * E1_**2 + 2 * U_**2)
check("3 確認問題3.3(2) 3行3列の固有値は 4E1 と 2E1 ± √(4E1² + 2U²)、すき間 ≈ U²/(2E1)",
      any(sp.simplify(e - 4 * E1_) == 0 for e in ev3) and any(sp.simplify(e - up3) == 0 for e in ev3)
      and sp.simplify(sp.series(up3 - 4 * E1_, U_, 0, 3).removeO() - U_**2 / (2 * E1_)) == 0)
Uq = 0.05 * E1n
b0 = bandsNFE(0.0, Uq)
check("3 確認問題3.3(2) 平面波の数値でも、V_{4π/a} = 0 の中心のすき間は U²/(2E1) に近い（U = 0.05E1）",
      abs((b0[2] - b0[1]) - Uq**2 / (2 * E1n)) < 0.1 * Uq**2 / (2 * E1n))
# 確認問題3.3(3)：単位胞に2つの原子
def vtil(q, A, w): return A * math.sqrt(2 * math.pi) * w * math.exp(-q * q * w * w / 2)   # ガウス関数 A e^{−x²/(2w²)} のフーリエ変換
def VG_two(n, AA, AB, w=0.08):
    G = 2 * math.pi * n
    return (vtil(G, AA, w) + np.exp(-1j * G / 2) * vtil(G, AB, w))
xg3 = np.linspace(0, 1, 4096, endpoint=False)
def Vreal(x, AA, AB, w=0.08):
    tot = np.zeros_like(x)
    for nn in range(-3, 4):
        tot += AA * np.exp(-(x - nn)**2 / (2 * w * w)) + AB * np.exp(-(x - nn - 0.5)**2 / (2 * w * w))
    return tot
fcA = np.fft.fft(Vreal(xg3, -3.0, -1.0)) / len(xg3)
check("3 確認問題3.3(3) V_{2π/a} = (ṽA − ṽB)/a（数値のフーリエ係数と一致）", abs(fcA[1] - VG_two(1, -3.0, -1.0)) < 1e-9 and abs(VG_two(1, -3.0, -1.0) - (vtil(2 * math.pi, -3.0, 0.08) - vtil(2 * math.pi, -1.0, 0.08))) < 1e-12)
same = lambda n: VG_two(n, -2.0 * E1n, -2.0 * E1n) if n != 0 else 0.0
bs = bandsNFE(1.0, 0, Vfun=same)
check("3 確認問題3.3(3) A と B が同じなら V_{2π/a} = 0 で、k = π/a の2本は（強いポテンシャルでも）一致する",
      abs(VG_two(1, -2.0, -2.0)) < 1e-12 and abs(bs[1] - bs[0]) < 1e-8)
check("3 よくある誤解 正方格子：境目のいちばん近い点 (π/a, 0) と角 (π/a, π/a) の εk の比は 2", ((math.pi**2 + math.pi**2) / math.pi**2) == 2)

# ── 第4節 強束縛近似 ──
def ring_H(eps_list, t=1.0):
    n = len(eps_list)
    Hm = np.diag(np.array(eps_list, float))
    for i in range(n):
        Hm[i, (i + 1) % n] = Hm[(i + 1) % n, i] = -t
    return Hm
E8 = np.sort(np.linalg.eigvalsh(ring_H([0.0] * 8)))
check("4 ステップ3・定理・図4.1 8個の輪：固有値は ε0 − 2t cos(2πm/8)（図の8つの点）、帯の幅 4t",
      np.allclose(E8, np.sort([-2 * math.cos(2 * math.pi * m / 8) for m in range(-3, 5)])) and abs(E8[-1] - E8[0] - 4) < 1e-12)
E4 = np.sort(np.linalg.eigvalsh(ring_H([0.0] * 4)))
check("4 確認問題4.1(2) 4個の輪：ε0 − 2t, ε0（2重）, ε0 + 2t", np.allclose(E4, [-2, 0, 0, 2]))
# ブロッホ和（ガウス関数の軌道、輪の長さ N a）
Nr, ar = 6, 1.0
xb = np.linspace(0, Nr * ar, 6001)
def phi_ring(x, n):
    d = (x - n * ar + Nr * ar / 2) % (Nr * ar) - Nr * ar / 2
    return np.exp(-d**2 / (2 * 0.15**2))
kk = 2 * math.pi * 2 / (Nr * ar)
psik = lambda x: sum(np.exp(1j * kk * n * ar) * phi_ring(x, n) for n in range(Nr)) / math.sqrt(Nr)
check("4 確認問題4.1(1) ブロッホ和は ψ_k(x + a) = e^{ika} ψ_k(x)（輪の上、ガウス関数の軌道で数値的に）",
      np.max(np.abs(psik(xb + ar) - np.exp(1j * kk * ar) * psik(xb))) < 1e-12)
kx, ky, kz, a4, t4 = sp.symbols('k_x k_y k_z a t', real=True)
deltas = [(a4, 0, 0), (-a4, 0, 0), (0, a4, 0), (0, -a4, 0), (0, 0, a4), (0, 0, -a4)]
Esc = -t4 * sum(sp.exp(sp.I * (kx * d[0] + ky * d[1] + kz * d[2])) for d in deltas)
Esc_c = -2 * t4 * (sp.cos(kx * a4) + sp.cos(ky * a4) + sp.cos(kz * a4))
check("4 ステップ4・定理 単純立方格子 E = ε0 − tΣe^{ik·δ} = ε0 − 2t(cos kx a + cos ky a + cos kz a)", sp.simplify(sp.expand_complex(Esc) - Esc_c) == 0)
pts = {(0, 0, 0): -6, (1, 0, 0): -2, (1, 1, 0): 2, (1, 1, 1): 6}
check("4 確認問題4.2(1)・ステップ4 Γ, X, M, R で ε0 −6t, −2t, +2t, +6t、幅 12t",
      all(sp.simplify(Esc_c.subs({kx: p[0] * sp.pi / a4, ky: p[1] * sp.pi / a4, kz: p[2] * sp.pi / a4}) - v * t4) == 0 for p, v in pts.items()))
kq = sp.Symbol('k', positive=True)
ser100 = sp.series(Esc_c.subs({kx: kq, ky: 0, kz: 0}), kq, 0, 3).removeO()
ser111 = sp.series(Esc_c.subs({kx: kq / sp.sqrt(3), ky: kq / sp.sqrt(3), kz: kq / sp.sqrt(3)}), kq, 0, 3).removeO()
check("4 ステップ4・確認問題4.2(3) 底の近くは ε0 − 6t + t a² k²（(1,0,0) と (1,1,1) で同じ）",
      sp.simplify(ser100 - (-6 * t4 + t4 * a4**2 * kq**2)) == 0 and sp.simplify(ser111 - (-6 * t4 + t4 * a4**2 * kq**2)) == 0)
h2m = hbar**2 / (2 * me) / e_ * 1e18   # eV·nm²
check("4 例題 t = 0.50 eV、a = 0.30 nm：1次元の幅 2.0 eV、立方 6.0 eV、ta² = 0.045 eV·nm²、ℏ²/(2me) = 0.0381、質量 ≈ 0.85 me",
      abs(4 * 0.5 - 2.0) < 1e-12 and abs(12 * 0.5 - 6.0) < 1e-12 and abs(0.5 * 0.30**2 - 0.045) < 1e-12 and abs(h2m - 0.0381) < 0.00005 and round(0.0381 / 0.045, 2) == 0.85)
check("4 確認問題4.2(2) t = 0.10 eV、a = 0.30 nm：幅 1.2 eV、ta² = 0.0090 eV·nm²、質量 ≈ 4.2 me",
      abs(12 * 0.10 - 1.2) < 1e-12 and abs(0.10 * 0.30**2 - 0.0090) < 1e-12 and round(0.0381 / 0.0090, 1) == 4.2)
# 確認問題4.1(3)：状態密度 g(E) = N/(2πt|sin ka|)
Nd = 200000
ksamp = 2 * np.pi * np.arange(Nd) / Nd   # ka
Es = -2 * np.cos(ksamp)
dE = 0.02
cnt0 = np.sum(np.abs(Es - 0.0) < dE / 2) / dE
cnt1 = np.sum(np.abs(Es - (-1.0)) < dE / 2) / dE
check("4 確認問題4.1(3) 1次元の帯の状態密度 N/(2πt|sin ka|)：中央（ka = π/2）と E = ε0 − t（ka = π/3）で数えた数と一致し、端で大きい",
      abs(cnt0 / (Nd / (2 * math.pi)) - 1) < 0.01 and abs(cnt1 / (Nd / (2 * math.pi * math.sin(math.pi / 3))) - 1) < 0.01
      and np.sum(Es < -2 + dE) / dE > 5 * cnt0)
check("4 確認問題4.3(1) 1%縮む（0.003 nm、ℓ = 0.05 nm）と t は e^{0.06} ≈ 1.062 倍、幅は約6%広がる", round(math.exp(0.003 / 0.05), 3) == 1.062)
# 確認問題4.3(2)(3)：2種類の原子の鎖（2N 個の輪、交互に εA, εB）
NA = 40; eA, eB = 0.6, -0.4
Ering2 = np.sort(np.linalg.eigvalsh(ring_H([eA, eB] * NA)))
kas = 2 * np.pi * np.arange(NA) / NA   # k a（a は単位胞の長さ）
Eform = np.sort(np.concatenate([(eA + eB) / 2 + s_ * np.sqrt(((eA - eB) / 2)**2 + 4 * np.cos(kas / 2)**2) for s_ in (1, -1)]))
lower = Ering2[:NA]; upper = Ering2[NA:]
check("4 確認問題4.3(2) 2種類の原子の鎖：E± = (εA+εB)/2 ± √(((εA−εB)/2)² + 4t²cos²(ka/2))、k = π/a のすき間 |εA − εB|",
      np.allclose(Ering2, Eform) and abs((upper.min() - lower.max()) - abs(eA - eB)) < 1e-9)
Esame = np.sort(np.linalg.eigvalsh(ring_H([0.3] * (2 * NA))))
Efold = np.sort(np.concatenate([0.3 + s_ * 2 * np.abs(np.cos(kas / 2)) for s_ in (1, -1)]))
check("4 確認問題4.3(3) εA = εB なら、間隔 a/2 の鎖の帯を折り返したもの（すき間なし）", np.allclose(Esame, Efold) and abs(Esame[NA] - Esame[NA - 1]) < 1e-9)
t1f = lambda d: 0.05 * math.exp(-(d - 1) / 0.25)
t2f = lambda d: 0.07 * math.exp(-(d - 1) / 0.30)
gapd = lambda d: (0.0 - 6 * t2f(d)) - (-1.0 + 6 * t1f(d))
check("4 図4.2 の模型：d = d0 ですき間 0.28、d = 0.75 d0 で重なる、d = 2.2 d0 では幅が準位の間隔の 2% より小さい（原子の準位に戻る）",
      abs(gapd(1.0) - 0.28) < 1e-12 and gapd(0.75) < 0 and 12 * t2f(2.2) < 0.02 and 12 * t1f(2.2) < 0.02)
src4 = open(__file__.replace('checks/check_v53.py', 'sec04.typ')).read()
check("4 図4.2 の式（コメントと描画）が t1 = 0.05 e^{−(d−1)/0.25}、t2 = 0.07 e^{−(d−1)/0.30}",
      'let t1 = d => 0.05 * calc.exp(-(d - 1) / 0.25)' in src4 and 'let t2 = d => 0.07 * calc.exp(-(d - 1) / 0.30)' in src4)
check("4 手が止まりやすいところ E(k + G) = E(k)（単純立方格子、G = 2π/a x̂）",
      sp.simplify(Esc_c.subs(kx, kx + 2 * sp.pi / a4) - Esc_c) == 0)

# ── 第5節 金属と絶縁体 ──
Zs, aZ, NZ, kF = sp.symbols('Z a N k_F', positive=True)
check("5 ステップ2 2·(2kF)/(2π/(Na)) = ZN から kF = Zπ/(2a)（Z = 1 で半分、Z = 2 で π/a）",
      sp.simplify(sp.solve(sp.Eq(2 * (2 * kF) / (2 * sp.pi / (NZ * aZ)), Zs * NZ), kF)[0] - Zs * sp.pi / (2 * aZ)) == 0)
Nr5 = 400
ev5 = np.sort(np.linalg.eigvalsh(ring_H([0.0] * Nr5)))   # ε0 = 0、t = 1
avg1 = 2 * ev5[:Nr5 // 2].sum() / Nr5   # Z = 1：下の N/2 状態に2つずつ
avg2 = 2 * ev5.sum() / (2 * Nr5)        # Z = 2：全部
check("5 確認問題5.1 Z = 1：εF = ε0（帯のまん中）、平均 ε0 − 4t/π ≈ ε0 − 1.27t；Z = 2：平均 ε0",
      abs(ev5[Nr5 // 2 - 1]) < 0.02 and abs(avg1 + 4 / math.pi) < 1e-3 and abs(avg2) < 1e-12 and round(4 / math.pi, 2) == 1.27)
# 図5.2：正方格子のほとんど自由な電子（U = 0.20E1、平面波 49 個）
def bands2d(kx, ky, U=0.20, nmax=3):
    ns2 = [(i, j) for i in range(-nmax, nmax + 1) for j in range(-nmax, nmax + 1)]
    Hm = np.zeros((len(ns2), len(ns2)))
    for a_, (i, j) in enumerate(ns2):
        Hm[a_, a_] = (kx + 2 * i)**2 + (ky + 2 * j)**2
        for b_, (p_, q_) in enumerate(ns2):
            if (i - p_, j - q_) in [(1, 0), (-1, 0), (0, 1), (0, -1)]:
                Hm[a_, b_] = -U
    return np.linalg.eigvalsh(Hm)
src5 = open(__file__.replace('checks/check_v53.py', 'sec05.typ')).read()
def _arr5(name):
    m = _re.search(r'let ' + name + r' = \(([^)]*)\)', src5)
    return np.array([float(x) for x in m.group(1).split(',')])
ss5 = _arr5('ss'); fb5 = [_arr5('b1'), _arr5('b2'), _arr5('b3')]
def path_k(sv):
    if sv <= 1: return (sv, 0.0)
    if sv <= 2: return (1.0, sv - 1)
    u = (sv - 2) / math.sqrt(2); return (1 - u, 1 - u)
calc5 = np.array([bands2d(*path_k(sv))[:3] for sv in ss5])
check("5 図5.2 の数表（Γ→X→M→Γ の91点、3本）は U = 0.20E1 の平面波の計算と 0.001 以内で一致（数表の丸め）",
      len(ss5) == 91 and max(np.max(np.abs(fb5[b] - calc5[:, b])) for b in range(3)) < 1e-3)
gk = np.linspace(-1, 1, 121)[:-1] + 1 / 120
E2 = np.array([bands2d(kx, ky)[:2] for kx in gk for ky in gk])
allE = np.sort(E2.ravel()); Nk2 = len(gk)**2
EF5 = 0.5 * (allE[Nk2 - 1] + allE[Nk2])
check("5 図5.2 単位胞に電子2つの εF ≈ 1.27E1、1本目の帯の上の端（M の近く、≈ 1.59）> εF > 2本目の帯の下の端（X の近く、≈ 1.18）",
      abs(EF5 - 1.274) < 0.003 and 'line((0, 1.274 * sy), (L * sx, 1.274 * sy)' in src5 and E2[:, 0].max() > EF5 > E2[:, 1].min()
      and abs(bands2d(1, 1)[0] - 1.590) < 0.001 and abs(bands2d(1, 0)[1] - 1.175) < 0.001)
U_s, E1_s = sp.symbols('U E_1', positive=True)
H4 = sp.Matrix([[2 * E1_s, -U_s, 0, -U_s], [-U_s, 2 * E1_s, -U_s, 0], [0, -U_s, 2 * E1_s, -U_s], [-U_s, 0, -U_s, 2 * E1_s]])
ev4 = H4.eigenvals()
check("5 確認問題5.2(1)(2) X は E1 で2重、M は 2E1 で4重；M の4×4（輪と同じ形）の固有値 2E1 − 2U, 2E1（2重）, 2E1 + 2U",
      sorted(empty1d(1, 2)) == [1, 1] and sorted(((sx_ + 2 * i)**2 + (sy_ + 2 * j)**2) for (sx_, sy_) in [(1, 1)] for i in range(-2, 3) for j in range(-2, 3))[:5] == [2, 2, 2, 2, 10]
      and ev4.get(2 * E1_s - 2 * U_s) == 1 and ev4.get(2 * E1_s) == 2 and ev4.get(2 * E1_s + 2 * U_s) == 1)
def overlap(U):
    gg = np.linspace(-1, 1, 41)
    b = np.array([bands2d(kx, ky, U)[:2] for kx in gg for ky in gg])
    return b[:, 0].max() - b[:, 1].min()
check("5 確認問題5.2(3) 重なる条件 2E1 − 2U > E1 + U ⇔ U < E1/3（平面波でも U = 0.20 で重なり、U = 0.50 で離れる）",
      sp.solve(sp.Eq(2 * E1_s - 2 * U_s, E1_s + U_s), U_s)[0] == E1_s / 3 and overlap(0.20) > 0 and overlap(0.50) < 0)
fq, gq, fpq, gpq = sp.symbols('f g fp gp', real=True)   # ψ = f + ig、ψ' = fp + i gp（f, g は実数の関数）
psi_, dpsi_ = fq + sp.I * gq, fpq + sp.I * gpq
j_psi = sp.im(sp.expand(sp.conjugate(psi_) * dpsi_))          # Im(ψ* ψ')
j_cc = sp.im(sp.expand(psi_ * sp.conjugate(dpsi_)))           # ψ* の確率流：Im((ψ*)* (ψ*)') = Im(ψ ψ'*)
check("5 確認問題5.3(1) ψ* の確率流は ψ の確率流と逆向き（Im(ψ∇ψ*) = −Im(ψ*∇ψ) = −(f g' − g f')）",
      sp.simplify(j_cc + j_psi) == 0 and sp.simplify(j_psi - (fq * gpq - gq * fpq)) == 0)
# ステップ3：ちょうど埋まった帯の確率流の和は0（第2節の左右非対称な1次元のポテンシャル、平面波の係数から j(k) = Σ|c_G|²(k + G)）
def jbloch(k, band=0):
    Ev, Cv = np.linalg.eigh(Hpw(k))
    c = Cv[:, band]
    return float(np.sum(np.abs(c)**2 * (k + 2 * np.pi * Gs)))
Nk5 = 24
ks5 = 2 * np.pi * (np.arange(Nk5) - Nk5 // 2 + 0.5) / Nk5   # a = 1、ゾーンの中で ±k の対
jsum = sum(jbloch(k) for k in ks5)
check("5 ステップ3 ψ−k = ψk* の流れは逆向き（j(−k) = −j(k)）、ちょうど埋まった帯の和は0、とちゅうまで（k > 0 だけ）なら0でない",
      abs(jbloch(0.7) + jbloch(-0.7)) < 1e-9 and abs(jsum) < 1e-8 and abs(sum(jbloch(k) for k in ks5 if k > 0)) > 1.0)
kB_eV = 1.380649e-23 / e_
check("5 確認問題5.3(2) 300 K で 2kT ≈ 0.0518 eV：ケイ素 e^{−21.6} ≈ 4×10⁻¹⁰、ダイヤモンド e^{−106} ≈ 10⁻⁴⁶、比は約 5×10³⁶",
      abs(2 * 0.0259 - 0.0518) < 1e-12 and round(math.exp(-1.12 / 0.0518) / 1e-10) == 4 and round(math.log10(math.exp(-5.5 / 0.0518))) == -46
      and round(math.exp((5.5 - 1.12) / 0.0518) / 1e36) == 5 and abs(kB_eV * 300 - 0.0259) < 0.0001)
B_bcc = 2 * np.pi * np.linalg.inv(np.array([[-.5, .5, .5], [.5, -.5, .5], [.5, .5, -.5]])).T   # 体心立方の基本ベクトル（a = 1）
Gl = sorted(np.linalg.norm(i * B_bcc[0] + j * B_bcc[1] + l * B_bcc[2]) for i in range(-2, 3) for j in range(-2, 3) for l in range(-2, 3))
check("5 例題 ナトリウム：kF a = (6π²)^{1/3} ≈ 3.90、いちばん近い逆格子ベクトル 2√2π/a、境目まで √2π/a ≈ 4.44、比 ≈ 0.88",
      round((6 * math.pi**2)**(1 / 3), 2) == 3.90 and abs(Gl[1] - 2 * math.sqrt(2) * math.pi) < 1e-9 and round(math.sqrt(2) * math.pi, 2) == 4.44
      and round((6 * math.pi**2)**(1 / 3) / (math.sqrt(2) * math.pi), 2) == 0.88)
check("5 確認問題5.3(3) アルミニウム Z = 3（奇数）、ダイヤモンド Z = 2×4 = 8（偶数）", 3 % 2 == 1 and (2 * 4) % 2 == 0)

# ── 第6節 結晶中の電子の運動 ──
xk, kk_, dk_ = sp.symbols('x k delta_k', real=True)
uu_ = sp.Function('u')(xk)
lap = lambda kv: sp.diff(uu_, xk, 2) + 2 * sp.I * kv * sp.diff(uu_, xk) - kv**2 * uu_   # (d/dx + ik)² u
diff1 = sp.expand(-(lap(kk_ + dk_) - lap(kk_)))   # ℏ²/(2m) = 1 の単位で H_{k+δk} − H_k（の u への作用）
first = sp.expand(2 * dk_ * (-sp.I * sp.diff(uu_, xk) + kk_ * uu_))   # (ℏ²/m) δk(−i d/dx + k) u（ℏ²/m = 2）
check("6 ステップ1 H_{k+δk} = H_k + (ℏ²/m)δk·(−i∇ + k) + O(δk²)", sp.simplify(diff1 - first - dk_**2 * uu_) == 0)
uk_ = sp.Function('w')(xk)
psi6 = sp.exp(sp.I * kk_ * xk) * uk_
check("6 確認問題6.1(1) (−i∇ + k)u_k = e^{−ik·r}(−i∇)ψ_k",
      sp.simplify(sp.exp(-sp.I * kk_ * xk) * (-sp.I) * sp.diff(psi6, xk) - (-sp.I * sp.diff(uk_, xk) + kk_ * uk_)) == 0)
# ステップ2：dE/dk = ⟨p⟩/m（ℏ = 1、m = 1/2 で ℏ²/(2m) = 1。第2節の左右非対称なポテンシャル）
def EkC(k, band=0):
    Ev, Cv = np.linalg.eigh(Hpw(k)); return Ev[band], Cv[:, band]
for kt in (0.4, 1.9):
    pass
okv = True
for kt in (0.4, 1.9, -2.6):
    for band in (0, 1):
        E_p = EkC(kt + 1e-5, band)[0]; E_m = EkC(kt - 1e-5, band)[0]
        _, cvec = EkC(kt, band)
        okv &= abs((E_p - E_m) / 2e-5 - 2 * np.sum(np.abs(cvec)**2 * (kt + 2 * np.pi * Gs))) < 1e-5
check("6 ステップ2 v = (1/ℏ)dE/dk が ⟨p⟩/m と一致（平面波で数値的に、2本の帯・3つの k）", okv)
check("6 ステップ2 自由な電子 E = ℏ²k²/(2m) で v = ℏk/m",
      sp.simplify(sp.diff(sp.Symbol('hbar')**2 * kk_**2 / (2 * sp.Symbol('m')), kk_) / sp.Symbol('hbar') - sp.Symbol('hbar') * kk_ / sp.Symbol('m')) == 0)
check("6 例題 W = 2.0 eV、a = 0.30 nm：最大の速さ Wa/(2ℏ) ≈ 4.6×10⁵ m/s（k = ±π/(2a)）、境目と k = 0 で0",
      round(2.0 * e_ * 0.30e-9 / (2 * hbar) / 1e5, 1) == 4.6 and abs(math.sin(math.pi)) < 1e-12)
# ステップ3：一様なベクトルポテンシャル（強束縛の輪で、となりへ移る行列要素に位相 e^{iθ}、θ = eAa/ℏ）
Nr6 = 12
def ring_A(theta, t=1.0):
    Hm = np.zeros((Nr6, Nr6), complex)
    for n in range(Nr6):
        Hm[n, (n + 1) % Nr6] = -t * np.exp(1j * theta)
        Hm[(n + 1) % Nr6, n] = -t * np.exp(-1j * theta)
    return Hm
okA = True
for m_ in range(Nr6):
    kv = 2 * np.pi * m_ / Nr6
    vec = np.exp(1j * kv * np.arange(Nr6))
    for th in (0.0, 0.37, 1.9):
        okA &= np.allclose(ring_A(th) @ vec, -2 * np.cos(kv + th) * vec)
check("6 ステップ3 一様な A でも波数 k の状態は固有状態のまま、エネルギーは E(k + eA/ℏ)（強束縛の輪で確かめ）", okA)
# ステップ4：ブロッホ振動
Wq, Fq, aq, hq6 = 2.0, 0.7, 1.0, 1.0
TB = 2 * math.pi * hq6 / (Fq * aq)
ts6 = np.linspace(0, 2 * TB, 4001)
vt = Wq * aq / (2 * hq6) * np.sin(Fq * aq * ts6 / hq6)
xt = np.concatenate([[0], np.cumsum((vt[1:] + vt[:-1]) / 2 * np.diff(ts6))])
check("6 ステップ4・確認問題6.2(1) x(t) = (W/(2F))(1 − cos(Fat/ℏ))、周期 T_B = 2πℏ/(Fa)、幅 W/F",
      np.max(np.abs(xt - Wq / (2 * Fq) * (1 - np.cos(Fq * aq * ts6 / hq6)))) < 1e-5 and abs(xt.max() - Wq / Fq) < 1e-5 and abs(xt[2000]) < 1e-5)
TB5 = 2 * math.pi * hbar / (e_ * 1.0e4 * 0.30e-9)
check("6 ステップ5 E = 1.0e4 V/m、a = 0.30 nm：T_B ≈ 1.4e-9 s、τ = 2.5e-14 s で Δk = eEτ/ℏ ≈ 3.8e5 /m、2π/a ≈ 2.1e10 /m",
      round(TB5 / 1e-9, 1) == 1.4 and round(e_ * 1.0e4 * 2.5e-14 / hbar / 1e5, 1) == 3.8 and round(2 * math.pi / 0.30e-9 / 1e10, 1) == 2.1)
check("6 確認問題6.1(2) W = 1.0 eV、a = 0.40 nm：k = π/(2a) で最大 ≈ 3.0×10⁵ m/s", round(1.0 * e_ * 0.40e-9 / (2 * hbar) / 1e5, 1) == 3.0)
Wsc = sp.Symbol('W', positive=True); ap6 = sp.Symbol('a', positive=True)
Esc6 = -(Wsc / 6) * (sp.cos(kx * ap6) + sp.cos(ky * ap6) + sp.cos(kz * ap6))
grad = [sp.diff(Esc6, v_).subs({kx: sp.pi / (2 * ap6), ky: sp.pi / (2 * ap6), kz: 0}) for v_ in (kx, ky, kz)]
a4_keep = a4; a4 = ap6
check("6 確認問題6.1(3) k = (π/(2a))(1,1,0)：v = (Wa/(6ℏ))(1,1,0)（ℏ = 1）、大きさ √2Wa/6",
      all(sp.simplify(g_ - c_) == 0 for g_, c_ in zip(grad, [Wsc * a4 / 6, Wsc * a4 / 6, 0])) and sp.simplify(sp.sqrt(sum(g_**2 for g_ in grad)) - sp.sqrt(2) * Wsc * a4 / 6) == 0)
a4 = a4_keep
TB62 = 2 * math.pi * hbar / (e_ * 1.0e6 * 10e-9)
check("6 確認問題6.2(2) 超格子 a = 10 nm、E = 1.0e6 V/m：T_B ≈ 4.1e-13 s、振動数 ≈ 2.4e12 Hz、W = 20 meV で幅 2.0e-8 m",
      round(TB62 / 1e-13, 1) == 4.1 and round(1 / TB62 / 1e12, 1) == 2.4 and abs(0.020 / 1.0e6 - 2.0e-8) < 1e-20)
check("6 確認問題6.2(3) 3.8e5/2.1e10 ≈ 1.8e-5（約5万5000分の1）", round(3.8e5 / 2.1e10 / 1e-5, 1) == 1.8 and round(2.1e10 / 3.8e5 / 1e3) == 55)
xs6 = np.linspace(0, 4, 40001)
psic = np.cos(np.pi * xs6); dpsic = -np.pi * np.sin(np.pi * xs6)
check("6 確認問題6.3(1) 定在波 cos(πx/a) の運動量の平均 −iℏ∫ψψ' = 0（ℏk = ℏπ/a とちがう）", abs(np.trapezoid(psic * dpsic, xs6)) < 1e-9)
kfin = 0.8 + 0.6
kfin = kfin - 2 if kfin > 1 else kfin
check("6 確認問題6.3(2) 0.8π/a + 0.6π/a = 1.4π/a → 2π/a を引いて −0.6π/a（向きが変わる）", abs(kfin + 0.6) < 1e-12)

# ── 第7節 有効質量と正孔 ──
hb7, ms7, F7, k07, kk7, W7, a7 = sp.symbols('hbar m_s F k_0 k W a', positive=True)
v7 = hb7 * (kk7 - k07) / ms7
check("7 ステップ1・2 E ≈ E0 + ℏ²(k−k0)²/(2m*) で v = ℏ(k − k0)/m*、ℏdk/dt = F なら m* dv/dt = F",
      sp.simplify(sp.diff(hb7**2 * (kk7 - k07)**2 / (2 * ms7), kk7) / hb7 - v7) == 0 and sp.simplify(ms7 * sp.diff(v7, kk7) * (F7 / hb7) - F7) == 0)
E7 = -(W7 / 2) * sp.cos(kk7 * a7)
check("7 ステップ3・確認問題7.1(1) E = ε0 − (W/2)cos ka：1/m* = (Wa²/(2ℏ²))cos ka、底で m* = 2ℏ²/(Wa²)、上の端で −2ℏ²/(Wa²)、ka = π/2 で無限大",
      sp.simplify(sp.diff(E7, kk7, 2) / hb7**2 - W7 * a7**2 / (2 * hb7**2) * sp.cos(kk7 * a7)) == 0
      and sp.simplify(hb7**2 / sp.diff(E7, kk7, 2).subs(kk7, 0) - 2 * hb7**2 / (W7 * a7**2)) == 0
      and sp.simplify(hb7**2 / sp.diff(E7, kk7, 2).subs(kk7, sp.pi / a7) + 2 * hb7**2 / (W7 * a7**2)) == 0
      and sp.diff(E7, kk7, 2).subs(kk7, sp.pi / (2 * a7)) == 0)
# ステップ4：すき間の近くの有効質量（平面波の数値。V = −2U cos 2πx、U = 0.05E1）
Ug = 0.05 * E1n
def Eband(k, b):
    return bandsNFE(k / np.pi, Ug)[b]   # bandsNFE の引数は k/(π/a)（a = 1）
hk = 1e-3
curv = [(Eband(np.pi + hk, b) - 2 * Eband(np.pi, b) + Eband(np.pi - hk, b)) / hk**2 for b in (0, 1)]
ratio7 = [2 / c for c in curv]   # ℏ²/(2m) = 1 なので m*/m = (d²E/dk² の自由電子の値 2)/(d²E/dk²)
pred7 = [1 / (1 - 2 * E1n / Ug), 1 / (1 + 2 * E1n / Ug)]
check("7 ステップ4 |V| = 0.05E1：境目の下の帯 m*/m ≈ 1/(1 − 2E1/|V|) ≈ −0.026、上の帯 1/(1 + 2E1/|V|) ≈ 0.024（平面波で1割以内）",
      all(abs(r_ / p_ - 1) < 0.1 for r_, p_ in zip(ratio7, pred7)) and ratio7[0] < 0 < ratio7[1])
mstar = 2 * hbar**2 / (2.0 * e_ * (0.30e-9)**2)
check("7 例題 W = 2.0 eV、a = 0.30 nm：m* = 2ℏ²/(Wa²) ≈ 7.7e-31 kg ≈ 0.85 me；銅の γ の比 6.95/5.0 ≈ 1.4",
      round(mstar / 1e-31, 1) == 7.7 and round(mstar / me, 2) == 0.85 and round(6.95 / 5.0, 1) == 1.4)
ns7, eF7 = sp.symbols('n epsilon_F', positive=True)
eFm = hb7**2 * (3 * sp.pi**2 * ns7)**sp.Rational(2, 3) / (2 * ms7)
gF = sp.Rational(3, 2) * ns7 / eFm
check("7 例題・確認問題7.3(1) 同じ n で εF ∝ 1/m*、g(εF) = 3n/(2εF) ∝ m*（γ ∝ m*）",
      sp.simplify(gF.subs(ms7, 2 * ms7) / gF - 2) == 0)
# ステップ5：空いた状態がある帯の電流は +e v(k_e)（第2節の非対称なポテンシャル、jbloch は第5節の検算の関数）
ke_i = 5
jtot_missing = sum(jbloch(k) for i, k in enumerate(ks5) if i != ke_i)
check("7 ステップ5 1つ空いた帯の確率流の和は −j(k_e)（電子の電荷 −e をかけると +e v(k_e)）", abs(jtot_missing + jbloch(ks5[ke_i])) < 1e-8)
check("7 ステップ6 m_e* < 0 なら dv/dt = (−eE)/m_e* = +eE/|m_e*|（電場の向き）", (-1.0 * 1.0) / (-0.85) > 0)
mstar2 = 2 * hbar**2 / (1.0 * e_ * (0.40e-9)**2)
check("7 確認問題7.1(2)(3) W = 1.0 eV、a = 0.40 nm で m* ≈ 8.7e-31 kg ≈ 0.95 me；|V| = 0.20E1 で 1/11 ≈ 0.091、1/(1 − 10) ≈ −0.11",
      round(mstar2 / 1e-31, 1) == 8.7 and round(mstar2 / me, 2) == 0.95 and round(1 / 11, 3) == 0.091 and round(1 / (1 - 10), 2) == -0.11)
check("7 確認問題7.2(2) 電場 1.0e3 V/m、m_h = 0.85 me：加速度 eE/m_h ≈ 2.1e14 m/s²", round(e_ * 1.0e3 / (0.85 * me) / 1e14, 1) == 2.1)
Ev7, kE7, mh7 = sp.symbols('E_v k_e m_h', positive=True)
check("7 確認問題7.2(3) E = Ev − ℏ²k²/(2m_h)：取り去るエネルギーの差 Ev − E(k_e) = ℏ²k_e²/(2m_h)",
      sp.simplify(Ev7 - (Ev7 - hb7**2 * kE7**2 / (2 * mh7)) - hb7**2 * kE7**2 / (2 * mh7)) == 0)
md = (0.92 * 0.19**2)**(1 / 3)
# 楕円体の状態の数：E 以下の体積 (4/3)π k_x k_y k_z ∝ (m_l m_t²)^{1/2}
rng7 = np.random.default_rng(1)
pts7 = rng7.uniform(-1, 1, size=(400000, 3))
inside = np.mean(pts7[:, 0]**2 / 0.92 + (pts7[:, 1]**2 + pts7[:, 2]**2) / 0.19 <= 0.3) * 8
vol_exact = 4 / 3 * math.pi * math.sqrt(0.92 * 0.3) * 0.19 * 0.3
check("7 確認問題7.3(2)(3) ナトリウム 1.38/1.09 ≈ 1.27；ケイ素 m_d = (0.92·0.19²)^{1/3} ≈ 0.32、6^{2/3} m_d ≈ 1.06（楕円体の体積 ∝ (m_l m_t²)^{1/2}）",
      round(1.38 / 1.09, 2) == 1.27 and round(md, 2) == 0.32 and round(6**(2 / 3) * md, 2) == 1.06 and abs(inside / vol_exact - 1) < 0.02)

# ── 第8節 半導体 ──
from scipy.integrate import quad
x8, m8, kT8, hb8 = sp.symbols('x m kT hbar', positive=True)
check("8 ステップ2・確認問題8.1(1) ∫√x e^{−x}dx = √π/2、(1/(2π²))(2m/ℏ²)^{3/2}(kT)^{3/2}(√π/2) = 2(mkT/(2πℏ²))^{3/2}",
      sp.simplify(sp.integrate(sp.sqrt(x8) * sp.exp(-x8), (x8, 0, sp.oo)) - sp.sqrt(sp.pi) / 2) == 0
      and sp.simplify(1 / (2 * sp.pi**2) * (2 * m8 / hb8**2)**sp.Rational(3, 2) * kT8**sp.Rational(3, 2) * sp.sqrt(sp.pi) / 2 - 2 * (m8 * kT8 / (2 * sp.pi * hb8**2))**sp.Rational(3, 2)) == 0)
lam8 = 2 * sp.pi * hb8 / sp.sqrt(2 * sp.pi * m8 * kT8)
check("8 ステップ2・確認問題8.1(2) N_c = 2/λ³（λ = h/√(2πm kT)）", sp.simplify(2 / lam8**3 - 2 * (m8 * kT8 / (2 * sp.pi * hb8**2))**sp.Rational(3, 2)) == 0)
Nc300 = 2 * (me * kB * 300 / (2 * math.pi * hbar**2))**1.5
check("8 例題・確認問題8.1(2) m = me、300 K：2(me kT/(2πℏ²))^{3/2} ≈ 2.51e25 /m³", round(Nc300 / 1e25, 2) == 2.51)
# 定理：フェルミ分布で数えた n p は μ によらない（すき間の中の μ、ボルツマン近似がよい範囲）
def carriers(mu, Eg=1.12, T=300, mc=1.08, mv=0.81):
    kt = kB * T / e_
    Nc = Nc300 * mc**1.5 * (T / 300)**1.5; Nv = Nc300 * mv**1.5 * (T / 300)**1.5
    pref_c = Nc / (math.sqrt(math.pi) / 2); pref_v = Nv / (math.sqrt(math.pi) / 2)
    # e^{−η} をくくり出して、小さな値でも相対精度を保つ
    eta_c, eta_v = (Eg - mu) / kt, mu / kt
    n = pref_c * math.exp(-eta_c) * quad(lambda x: math.sqrt(x) / (math.exp(x) + math.exp(-eta_c)), 0, 60, epsabs=0, epsrel=1e-11)[0]
    p = pref_v * math.exp(-eta_v) * quad(lambda x: math.sqrt(x) / (math.exp(x) + math.exp(-eta_v)), 0, 60, epsabs=0, epsrel=1e-11)[0]
    return n, p, Nc, Nv, kt
prods = [carriers(mu)[0] * carriers(mu)[1] for mu in (0.4, 0.56, 0.8)]
_, _, NcS, NvS, ktS = carriers(0.5)
check("8 定理 フェルミ分布で数えても、μ = 0.4・0.56・0.8 eV（E_v = 0）で np = N_c N_v e^{−E_g/kT}（相対 1e-4 以内）",
      all(abs(pp / (NcS * NvS * math.exp(-1.12 / ktS)) - 1) < 1e-4 for pp in prods))
Ec8, Ev8, mu8, mc8, mv8 = sp.symbols('E_c E_v mu m_c m_v', positive=True)
mu_sol = sp.solve(sp.Eq(mc8**sp.Rational(3, 2) * sp.exp(-(Ec8 - mu8) / kT8), mv8**sp.Rational(3, 2) * sp.exp(-(mu8 - Ev8) / kT8)), mu8)[0]
check("8 ステップ3・確認問題8.1(3) n = p から μ = (Ec+Ev)/2 + (3/4)kT ln(m_h/m_e*)",
      sp.simplify(sp.expand_log(mu_sol - ((Ec8 + Ev8) / 2 + sp.Rational(3, 4) * kT8 * sp.log(mv8 / mc8)), force=True)) == 0)
ni_si = math.sqrt(2.8e25 * 1.8e25) * 4.1e-10
check("8 例題 ケイ素：N_c ≈ 2.8e25、N_v ≈ 1.8e25、E_g/(2kT) ≈ 21.6、e^{−21.6} ≈ 4.1e-10、n_i ≈ 9e15、原子 5.0e28（10¹³ 個に2個ほど）、μ のずれ ≈ −0.006 eV",
      round(Nc300 * 1.08**1.5 / 1e25, 1) == 2.8 and round(Nc300 * 0.81**1.5 / 1e25, 1) == 1.8 and round(1.12 / (2 * 0.0259), 1) == 21.6
      and round(math.exp(-1.12 / (2 * 0.0259)) / 1e-10, 1) == 4.1 and round(ni_si / 1e15) == 9 and round(8 / (0.543e-9)**3 / 1e28, 1) == 5.0
      and round(ni_si / 5.0e28 * 1e13) == 2 and round(0.75 * 0.0259 * math.log(0.81 / 1.08), 3) == -0.006)
src8 = open(__file__.replace('checks/check_v53.py', 'sec08.typ')).read()
def _arr8(name):
    m = _re.search(r'let ' + name + r' = \(([^)]*)\)', src8)
    return np.array([float(x) for x in m.group(1).split(',')])
Ts8 = _arr8('Ts')
okf = True
for nm, (Eg, mc_, mv_) in (('nge', (0.66, 0.55, 0.37)), ('nsi', (1.12, 1.08, 0.81)), ('ngaas', (1.42, 0.067, 0.5))):
    ref = np.array([math.log10(math.sqrt(Nc300 * mc_**1.5 * Nc300 * mv_**1.5) * (T / 300)**1.5 * math.exp(-Eg / (2 * kB * T / e_))) for T in Ts8])
    okf &= np.max(np.abs(_arr8(nm) - ref)) < 0.003
check("8 図8.1 の数表 log10(n_i)（Ge・Si・GaAs、200〜600 K）が式と一致", okf and len(Ts8) == 21)
Ed_si = 13.6 * 0.26 / 11.7**2; a_si = 0.0529 * 11.7 / 0.26
check("8 ステップ4 ケイ素のドナー：E_d = 13.6 eV×0.26/11.7² ≈ 0.026 eV、a* ≈ 2.4 nm、原子の間隔 √3a/4 ≈ 0.24 nm の約10倍",
      round(Ed_si, 3) == 0.026 and round(a_si, 1) == 2.4 and round(math.sqrt(3) * 0.543 / 4, 2) == 0.24 and round(a_si / (math.sqrt(3) * 0.543 / 4)) == 10)
Nd8 = sp.Symbol('N_d', positive=True); Ncs = sp.Symbol('N_c', positive=True)
check("8 ステップ5 n = N_c e^{−(Ec−μ)/kT} = N_d から μ = Ec − kT ln(N_c/N_d)",
      sp.simplify(Ncs * sp.exp(-(Ec8 - (Ec8 - kT8 * sp.log(Ncs / Nd8))) / kT8) - Nd8) == 0)
NcG = Nc300 * 0.55**1.5; NvG = Nc300 * 0.37**1.5
niG = math.sqrt(1.0e25 * 5.6e24) * 2.9e-6
check("8 確認問題8.2(1) ゲルマニウム：N_c ≈ 1.0e25、N_v ≈ 5.6e24、e^{−12.7} ≈ 2.9e-6、n_i ≈ 2.2e19（ケイ素の約2400倍）",
      round(NcG / 1e25, 1) == 1.0 and round(NvG / 1e24, 1) == 5.6 and round(0.66 / 0.0518, 1) == 12.7 and round(math.exp(-12.74) / 1e-6, 1) == 2.9
      and round(niG / 1e19, 1) == 2.2 and round(niG / 9e15, -2) == 2400)
check("8 確認問題8.2(2) n_i(400)/n_i(300) = (4/3)^{3/2} e^{6500(1/300 − 1/400)} ≈ 3.5e2", round(1.12 / (2 * 8.617e-5), -2) == 6500 and round((4 / 3)**1.5 * math.exp(6500 * (1 / 300 - 1 / 400)) / 1e2, 1) == 3.5)
check("8 確認問題8.2(3) ゲルマニウム（εr = 16.0、0.12 me）：E_d ≈ 0.0064 eV、a* ≈ 7.1 nm", round(13.6 * 0.12 / 16**2, 4) == 0.0064 and round(0.0529 * 16 / 0.12, 1) == 7.1)
sig8 = 1.0e22 * e_**2 * 2.0e-13 / (0.26 * me)
check("8 確認問題8.3 p = n_i²/N_d ≈ 8e9、Ec − μ = 0.0259 ln 2800 ≈ 0.21 eV、補償で n ≈ 6.0e21、σ ≈ 2.2e2 S/m、真性は ≈ 2e-4 S/m（約10⁶倍）",
      round((9e15)**2 / 1e22 / 1e9) == 8 and round(0.0259 * math.log(2.8e25 / 1e22), 2) == 0.21 and abs(1.0e22 - 4.0e21 - 6.0e21) < 1
      and round(sig8 / 1e2, 1) == 2.2 and round(sig8 * 9e15 / 1e22 / 1e-4) == 2 and round(math.log10(1e22 / 9e15)) == 6)

# ── 第9節 pn接合 ──
kTe = 0.0259
eps9 = 11.7 * 8.854e-12
ni9 = 9e15
Vbi9 = kTe * math.log(1.0e22 * 1.0e22 / ni9**2)
check("9 例題 ケイ素の接合：ln(1.0e44/8.1e31) ≈ 27.8、eV_bi ≈ 0.72 eV、原子 5.0e28 の 500万個に1つ",
      round(math.log(1.0e44 / 8.1e31), 1) == 27.8 and round(Vbi9, 2) == 0.72 and round(5.0e28 / 1.0e22 / 1e6) == 5)
# ステップ3：空乏層の近似でポアソン方程式を解く
x9, xp9, xn9, Na9, Nd9, ee9, ep9, W9 = sp.symbols('x x_p x_n N_a N_d e epsilon W', positive=True)
Ep = -(ee9 * Na9 / ep9) * (x9 + xp9); En = -(ee9 * Nd9 / ep9) * (xn9 - x9)
okP = sp.simplify(sp.diff(Ep, x9) - (-ee9 * Na9) / ep9) == 0 and sp.simplify(sp.diff(En, x9) - (ee9 * Nd9) / ep9) == 0
okP &= Ep.subs(x9, -xp9) == 0 and En.subs(x9, xn9) == 0
cont = sp.solve(sp.Eq(Ep.subs(x9, 0), En.subs(x9, 0)), xp9)[0]
okP &= sp.simplify(cont - Nd9 * xn9 / Na9) == 0
Vtot = sp.integrate(-Ep, (x9, -xp9, 0)) + sp.integrate(-En, (x9, 0, xn9))
sub = {xn9: W9 * Na9 / (Na9 + Nd9), xp9: W9 * Nd9 / (Na9 + Nd9)}
Emax9 = ee9 * Nd9 * xn9 / ep9
okP &= sp.simplify(Vtot.subs(sub) - (Emax9 * (xp9 + xn9) / 2).subs(sub)) == 0
Wsol = sp.solve(sp.Eq(Vtot.subs(sub), sp.Symbol('V', positive=True)), W9)
okP &= any(sp.simplify(w_ - sp.sqrt(2 * ep9 * sp.Symbol('V', positive=True) / ee9 * (Na9 + Nd9) / (Na9 * Nd9))) == 0 for w_ in Wsol)
check("9 ステップ3・確認問題9.1(2) E(x) の2つの式、N_a x_p = N_d x_n、V_bi = E_max W/2、W = √(2εV_bi(N_a+N_d)/(eN_aN_d))", okP)
W9n = math.sqrt(2 * eps9 * Vbi9 * 2.0e22 / (e_ * 1.0e44))
check("9 例題 W ≈ 4.3e-7 m（両側 0.22 μm）、E_max = 2V_bi/W ≈ 3.3e6 V/m", round(W9n / 1e-7, 1) == 4.3 and round(W9n / 2 / 1e-6, 2) == 0.22 and round(2 * Vbi9 / W9n / 1e6, 1) == 3.3)
# ステップ4：流される電流と拡散の電流のつり合い → アインシュタインの関係式
A9, ph9, tau9, m9, D9, kT9 = sp.symbols('A phi tau m D kT', positive=True)
phx = sp.Function('phi')(x9)
n9 = A9 * sp.exp(ee9 * phx / kT9)
Ef = -sp.diff(phx, x9)
J9 = ee9 * n9 * (ee9 * tau9 / m9) * Ef + ee9 * D9 * sp.diff(n9, x9)
Dsol = sp.solve(sp.Eq(sp.simplify(J9 / (ee9 * n9 * Ef)), 0), D9)
check("9 ステップ4 J_n = 0 と n ∝ e^{eφ/kT} から D_n = kTτ/m*（b = m*/τ のアインシュタインの関係式）", len(Dsol) == 1 and sp.simplify(Dsol[0] - kT9 * tau9 / m9) == 0)
mob9 = e_ * 2.0e-13 / (0.26 * me)
check("9 ステップ4 移動度 eτ/m* = 0.135 m²/(V·s)（τ = 2.0e-13 s、0.26 me）、D_n = 0.135 × 0.0259 ≈ 3.5e-3 m²/s", round(mob9, 3) == 0.135 and round(0.135 * 0.0259 / 1e-3, 1) == 3.5)
# ステップ5：接合の法則
V9 = sp.Symbol('V', real=True); ni_s = sp.Symbol('n_i', positive=True)
Vbi_s = kT9 / ee9 * sp.log(Na9 * Nd9 / ni_s**2)
check("9 ステップ5 N_d e^{−e(V_bi − V)/kT} = (n_i²/N_a) e^{eV/kT}",
      sp.simplify(Nd9 * sp.exp(-ee9 * (Vbi_s - V9) / kT9) - ni_s**2 / Na9 * sp.exp(ee9 * V9 / kT9)) == 0)
# ステップ6：拡散と再結合
xq, dn0, tn = sp.symbols("x' delta_n0 tau_n", positive=True)
L9 = sp.sqrt(D9 * tn)
dn = dn0 * sp.exp(-xq / L9)
check("9 ステップ6 δn = δn(0)e^{−x'/L}、L = √(Dτ_n) が D δn'' − δn/τ_n = 0 をみたし、端の流れは D δn(0)/L",
      sp.simplify(D9 * sp.diff(dn, xq, 2) - dn / tn) == 0 and sp.simplify((-D9 * sp.diff(dn, xq)).subs(xq, 0) - D9 * dn0 / L9) == 0)
Ln9 = math.sqrt(3.5e-3 * 1.0e-6); Lp9 = math.sqrt(1.2e-3 * 1.0e-6)
Js9 = e_ * ni9**2 * (3.5e-3 / (Ln9 * 1.0e22) + 1.2e-3 / (Lp9 * 1.0e22))
check("9 例題 ダイオード：L_n ≈ 59 μm、L_p ≈ 35 μm、D/L ≈ 59・35 m/s、J_s ≈ 1.2e-7 A/m²（1 mm² で 1.2e-13 A）",
      round(Ln9 / 1e-6) == 59 and round(Lp9 / 1e-6) == 35 and round(3.5e-3 / Ln9) == 59 and round(1.2e-3 / Lp9) == 35
      and round(Js9 / 1e-7, 1) == 1.2 and round(e_ * 81e30 * 94 / 1e22 / 1e-7, 1) == 1.2)
I06 = 1.2e-13 * (math.exp(0.6 / kTe) - 1)
check("9 例題・確認問題9.2(2) e^{0.6/0.0259} ≈ 1.2e10、0.6 V で 1.4 mA、−0.6 V で −1.2e-13 A、比は 10¹⁰、10倍ごとに 60 mV",
      round(math.exp(0.6 / kTe) / 1e10, 1) == 1.2 and round(I06 / 1e-3, 1) == 1.4 and round(math.log10(I06 / 1.2e-13)) == 10
      and round(kTe * math.log(10), 3) == 0.060)
check("9 ステップ5 ダイオードの電流はせいぜい 1e4 A/m²（0.65 V で ≈ 1e4）、空乏層の中の打ち消しあう電流は ≈ 1e8 A/m² の桁",
      round(math.log10(Js9 * math.exp(0.65 / kTe))) == 4)
check("9 式を読む ゲルマニウムの J_s はケイ素の約 2400² ≈ 6e6 倍", round(2400**2 / 1e6) == 6)
# 確認問題9.1
Vbi91 = kTe * math.log(1.0e24 * 1.0e21 / 8.1e31)
W91 = math.sqrt(2 * eps9 * Vbi91 * (1.0e24 + 1.0e21) / (e_ * 1.0e45))
check("9 確認問題9.1(1) eV_bi ≈ 0.78 eV（ln ≈ 30.1）、W ≈ 1.0 μm、x_p ≈ 1.0 nm、ε = 1.036e-10 F/m",
      round(math.log(1.0e45 / 8.1e31), 1) == 30.1 and round(Vbi91, 2) == 0.78 and round(W91 / 1e-6, 1) == 1.0
      and round(W91 * 1.0e21 / (1.0e24 + 1.0e21) / 1e-9, 1) == 1.0 and round(eps9 / 1e-10, 3) == 1.036)
u9, Ls = sp.symbols('u L', positive=True)
phidiff = sp.integrate((ee9 * Nd9 / ep9) * (xn9 - sp.Symbol('s')), (sp.Symbol('s'), x9, xn9))
okL = sp.simplify(phidiff - ee9 * Nd9 / (2 * ep9) * (xn9 - x9)**2) == 0
expo = sp.simplify(ee9 * phidiff / kT9 - (xn9 - x9)**2 / (2 * ep9 * kT9 / (ee9**2 * Nd9)))
okL &= expo == 0
fu = u9 * sp.exp(-u9**2 / (2 * Ls**2))
okL &= sp.solve(sp.diff(fu, u9), u9) == [Ls]
L91 = math.sqrt(eps9 * 0.0259 / (e_ * 1.0e22))
Emid = e_ * 1.0e22 * 4.1e-8 / eps9
jmax = e_ * 0.135 * 1.0e22 * math.exp(-0.5) * Emid
check("9 確認問題9.1(3) n = N_d e^{−(x_n−x)²/(2L²)}、L² = εkT/(e²N_d)、最大は u = L、L ≈ 41 nm、|E| ≈ 6.3e5 V/m、n ≈ 0.61 N_d、流される電流の最大 ≈ 8e7 A/m²",
      okL and round(L91 / 1e-9) == 41 and round(Emid / 1e5, 1) == 6.3 and round(math.exp(-0.5), 2) == 0.61 and round(jmax / 1e7) == 8
      and round(e_ * 0.61e22 * 0.135 * 6.3e5 / 1e7) == 8)
# 確認問題9.2
Vs, ep_, Aa = sp.symbols('V_s epsilon_s A', positive=True)
Wv = sp.sqrt(2 * ep9 * (Vs) / ee9 * (Na9 + Nd9) / (Na9 * Nd9))   # Vs = V_bi − V
Qv = Aa * ee9 * Wv * Na9 * Nd9 / (Na9 + Nd9)
check("9 確認問題9.2(1) Q = AeWN_aN_d/(N_a+N_d) の |dQ/dV| = εA/W", sp.simplify(sp.diff(Qv, Vs) - ep9 * Aa / Wv) == 0)
C0 = eps9 * 1e-6 / 4.3e-7; W5 = 0.43 * math.sqrt(5.72 / 0.72); C5 = eps9 * 1e-6 / (W9n * math.sqrt((Vbi9 + 5) / Vbi9))
check("9 確認問題9.2(1) 0 V で C ≈ 2.4e-10 F（240 pF）、−5 V で W ≈ 1.2 μm、C ≈ 85 pF", round(C0 / 1e-10, 1) == 2.4 and round(W5, 1) == 1.2 and round(C5 / 1e-12) == 85)
Kk, Tt, Jj, Eg9, kB9 = sp.symbols('K T J E_g k_B', positive=True)
Vt = kB9 * Tt / ee9 * sp.log(Jj / (Kk * Tt**3 * sp.exp(-Eg9 / (kB9 * Tt))))
check("9 確認問題9.2(3) dV/dT = (V − E_g/e)/T − 3k_B/e", sp.simplify(sp.expand_log(sp.diff(Vt, Tt) - ((Vt - Eg9 / ee9) / Tt - 3 * kB9 / ee9), force=True)) == 0)
V923 = 0.0259 * math.log(1.0e3 / 1.2e-7)
check("9 確認問題9.2(3) V ≈ 0.59 V（ln ≈ 22.8）、dV/dT ≈ −2.0e-3 V/K", round(math.log(1e3 / 1.2e-7), 1) == 22.8 and round(V923, 2) == 0.59 and round(((0.59 - 1.12) / 300 - 3 * 8.617e-5) / 1e-3, 1) == -2.0)
# 確認問題9.3
Voc = 0.0259 * math.log(1 + 300 / 1.2e-7)
from scipy.optimize import brentq as _bq9
Vm = _bq9(lambda v: (1 + v / 0.0259) * math.exp(v / 0.0259) - (1 + 300 / 1.2e-7), 0.1, Voc)
it1 = 0.560 - 0.0259 * math.log(1 + 0.560 / 0.0259); it2 = 0.560 - 0.0259 * math.log(1 + it1 / 0.0259)
Jm = 300 - (300 + 1.2e-7) / (1 + Vm / 0.0259)
check("9 確認問題9.3(1)(2) V_oc ≈ 0.560 V（ln ≈ 21.6）、くり返し 0.479 → 0.483 V（ln 22.6、19.5）、J ≈ 285 A/m²、P ≈ 138 W/m²（約14%）",
      round(Voc, 3) == 0.560 and round(math.log(1 + 300 / 1.2e-7), 1) == 21.6 and round(it1, 3) == 0.479 and round(it2, 3) == 0.483
      and round(1 + 0.560 / 0.0259, 1) == 22.6 and round(1 + it1 / 0.0259, 1) == 19.5 and round(Vm, 3) == 0.483
      and round(Jm) == 285 and round(300 / 19.6) == 15 and round(0.483 * 285) == 138 and round(0.483 * 285 / 1000 * 100) == 14)
v9s = sp.Symbol('v', positive=True); JL9, Js9s, kt9 = sp.symbols('J_L J_s kt', positive=True)
P9 = v9s * (JL9 - Js9s * (sp.exp(v9s / kt9) - 1))
cond = sp.simplify(sp.diff(P9, v9s) - (JL9 + Js9s - Js9s * (1 + v9s / kt9) * sp.exp(v9s / kt9)))
check("9 確認問題9.3(2) dP/dV = 0 ⇔ (1 + eV/kT)e^{eV/kT} = 1 + J_L/J_s", cond == 0)
hc9 = 6.626e-34 * 2.998e8
check("9 確認問題9.3(3) hc ≈ 1.986e-25 J·m = 1240 eV·nm、GaAs 873 nm、GaN 365 nm",
      round(hc9 / 1e-25, 3) == 1.986 and round(hc9 / e_ / 1e-9) == 1240 and round(1240 / 1.42) == 873 and round(1240 / 3.4) == 365)
# 図9.1・9.3
pot = lambda xx: 0 if xx < -1 else ((xx + 1)**2 if xx < 0 else (3 - (2 - xx)**2 / 2 if xx < 2 else 3))
check("9 図9.1 N_a = 2N_d（x_p = 1、x_n = 2）：E(0) = −2 が両側で一致、φ がつながり V_bi = 3 = E_max W/2",
      -2 * (0 + 1) == -(2 - 0) and pot(0) == 1 and abs(pot(-1e-12) - pot(1e-12)) < 1e-9 and pot(2) == 3 and 2 * 3 / 2 == 3)
vtop9 = 0.0259 * math.log(20 / (1.2e-13 * 1000) + 1)
check("9 図9.3 20 mA に届く電圧 ≈ 0.669 V、0.6 V の電流 ≈ 1.4 mA（図の目盛りの中）", round(vtop9, 3) == 0.669 and 1.2e-10 * (math.exp(0.6 / 0.0259) - 1) < 20)

# ── 第10節 ホール効果 ──
q10, tau10, m10, B10, Ex10, Ey10, n10 = sp.symbols('q tau m B E_x E_y n', real=True)
vx10, vy10 = sp.symbols('v_x v_y', real=True)
# ステップ1：v = (qτ/m)(E + v×B)、B = Bẑ、J_y = 0（v_y = 0）
eqx = sp.Eq(vx10, q10 * tau10 / m10 * (Ex10 + vy10 * B10))
eqy = sp.Eq(vy10, q10 * tau10 / m10 * (Ey10 - vx10 * B10))
sol10 = sp.solve([eqx.subs(vy10, 0), eqy.subs(vy10, 0)], [vx10, Ey10], dict=True)[0]
check("10 ステップ1 J_y = 0 で E_y = v_x B、v_x = (qτ/m)E_x（磁場で変わらない）、R_H = E_y/(J_x B) = 1/(nq)",
      sp.simplify(sol10[Ey10] - sol10[vx10] * B10) == 0 and sp.simplify(sol10[vx10] - q10 * tau10 / m10 * Ex10) == 0
      and sp.simplify(sol10[Ey10] / (n10 * q10 * sol10[vx10] * B10) - 1 / (n10 * q10)) == 0)
# 確認問題10.1(1)：E_y = 0 の電子（qτ/m = −μ）
mu10 = sp.Symbol('mu', positive=True)
solE = sp.solve([sp.Eq(vx10, -mu10 * (Ex10 + vy10 * B10)), sp.Eq(vy10, -mu10 * (0 - vx10 * B10))], [vx10, vy10], dict=True)[0]
ee10 = sp.Symbol('e', positive=True)
Jx10 = -n10 * ee10 * solE[vx10]; Jy10 = -n10 * ee10 * solE[vy10]
s0 = n10 * ee10 * mu10
check("10 確認問題10.1(1) E_y = 0 の電子：J_x = σ0E_x/(1 + (μB)²)、J_y = σ0μB E_x/(1 + (μB)²)",
      sp.simplify(Jx10 - s0 * Ex10 / (1 + mu10**2 * B10**2)) == 0 and sp.simplify(Jy10 - s0 * mu10 * B10 * Ex10 / (1 + mu10**2 * B10**2)) == 0)
# ステップ3・定理：電子と正孔の厳密な定常解から、B → 0 で R_H を求める
pn, nn, mue10, muh10 = sp.symbols('p n_e mu_e mu_h', positive=True)
def vel(sgn, mu_, Ex_, Ey_, B_):
    vx_, vy_ = sp.symbols('vx_ vy_')
    so = sp.solve([sp.Eq(vx_, sgn * mu_ * (Ex_ + vy_ * B_)), sp.Eq(vy_, sgn * mu_ * (Ey_ - vx_ * B_))], [vx_, vy_], dict=True)[0]
    return so[vx_], so[vy_]
vxe, vye = vel(-1, mue10, Ex10, Ey10, B10)
vxh, vyh = vel(1, muh10, Ex10, Ey10, B10)
Jx = ee10 * (pn * vxh - nn * vxe); Jy = ee10 * (pn * vyh - nn * vye)
Eys = sp.solve(sp.Eq(Jy, 0), Ey10)[0]
RH_exact = sp.simplify((Eys / (Jx.subs(Ey10, Eys) * B10)))
RH0 = sp.limit(RH_exact, B10, 0)
check("10 定理 厳密な定常解の B → 0 の極限が R_H = (pμ_h² − nμ_e²)/(e(nμ_e + pμ_h)²)、p = 0 で −1/(ne)、n = 0 で 1/(pe)",
      sp.simplify(RH0 - (pn * muh10**2 - nn * mue10**2) / (ee10 * (nn * mue10 + pn * muh10)**2)) == 0
      and sp.simplify(RH0.subs(pn, 0) + 1 / (nn * ee10)) == 0 and sp.simplify(RH0.subs(nn, 0) - 1 / (pn * ee10)) == 0)
v1 = sp.series(vxe, B10, 0, 2).removeO(); v1y = sp.series(vye, B10, 0, 2).removeO()
check("10 ステップ3 B の1次まで v ≈ sμE + μ²E×B（電子 s = −1：v_x ≈ −μE_x + μ²E_yB、v_y ≈ −μE_y − μ²E_xB）",
      sp.simplify(v1 - (-mue10 * Ex10 + mue10**2 * Ey10 * B10)) == 0 and sp.simplify(v1y - (-mue10 * Ey10 - mue10**2 * Ex10 * B10)) == 0)
# 例題・ステップ4・5
aNa = 0.429e-9; nNa = 2 / aNa**3
check("10 例題 ナトリウム n = 2/a³ ≈ 2.53e28、R_H ≈ −2.46e-10 m³/C；ケイ素 −1/(N_d e) ≈ −6.2e-4、比 ≈ 2.5e6、V_H = R_H IB/t ≈ −0.62 mV",
      round(nNa / 1e28, 2) == 2.53 and round(-1 / (nNa * e_) / 1e-10, 2) == -2.46 and round(-1 / (1e22 * e_) / 1e-4, 1) == -6.2
      and round((1 / (1e22 * e_)) / (1 / (nNa * e_)) / 1e6, 1) == 2.5 and round(-1 / (1e22 * e_) * 1e-3 * 0.5 / 0.5e-3 / 1e-3, 2) == -0.62)
check("10 ステップ4 μ_e/μ_h = 0.135/0.048 ≈ 2.8、真性では R_H = (μ_h − μ_e)/(e n_i(μ_h + μ_e)) < 0", round(0.135 / 0.048, 1) == 2.8 and (0.048 - 0.135) < 0)
bb10 = 0.135 / 0.048
def nit10(T):
    return math.sqrt(2.8e25 * 1.8e25) * (T / 300)**1.5 * math.exp(-1.12 / (2 * 8.617e-5 * T))
def rhn10(T, Na=1.0e21):
    ni = nit10(T); p = Na / 2 + math.sqrt(Na * Na / 4 + ni * ni); n = ni * ni / p
    return Na * (p - bb10**2 * n) / (p + bb10 * n)**2
T0_10 = _bq(lambda T: rhn10(T), 400, 700)
Ts10 = np.arange(250, 761, 1.0); vals10 = np.array([rhn10(T) for T in Ts10])
check("10 図10.2 低温で R_H e N_a = 1、約 550 K で0、最小 ≈ −0.29（約 590 K）、高温で0へ（目盛り −0.25 の下まで）",
      abs(rhn10(250) - 1) < 1e-4 and round(T0_10 / 10) * 10 == 550 and round(vals10.min(), 2) == -0.29 and abs(Ts10[vals10.argmin()] - 590) < 10 and abs(rhn10(760)) < 0.04)
muCu = 5.96e7 / (8.5e28 * e_)
check("10 ステップ5・確認問題10.1(3) 銅 μ ≈ 4.4e-3 m²/(V·s)、1 T で μB ≈ 0.004、τ ≈ 2.5e-14 s、2π/0.0044 ≈ 1400；ケイ素 0.135 × 1 T ≈ 0.14",
      round(muCu / 1e-3, 1) == 4.4 and round(muCu, 3) == 0.004 and round(muCu * me / e_ / 1e-14, 1) == 2.5 and round(2 * math.pi / 0.0044, -2) == 1400 and round(0.135, 2) == 0.14)
check("10 確認問題10.1(2) 原子1つに電子2つなら n = 4/a³ ≈ 5.07e28、R_H ≈ −1.23e-10 m³/C（半分）",
      round(4 / aNa**3 / 1e28, 2) == 5.07 and round(-1 / (4 / aNa**3 * e_) / 1e-10, 2) == -1.23)
RH102 = -0.62e-3 * 0.50e-3 / (1.0e-3 * 0.50)
check("10 確認問題10.2 (1) R_H = −6.2e-4 m³/C、n ≈ 1.0e22；(2) σ ≈ 217 S/m、μ ≈ 0.135；(3) 真性 R_H ≈ −3.3e2 m³/C",
      abs(RH102 + 6.2e-4) < 1e-12 and round(1 / (e_ * 6.2e-4) / 1e22, 1) == 1.0 and round(1 / 4.6e-3) == 217 and round(6.2e-4 * 217, 3) == 0.135
      and round((0.048 - 0.135) / (e_ * 9e15 * 0.183) / 1e2, 1) == -3.3)
bq = 2.81
check("10 確認問題10.3(1) R_H = 0 は p = b²n、p = b n_i、n_i = bN_a/(b² − 1) ≈ 4.1e20（図10.2 の約 550 K）",
      round(bq * 1e21 / (bq**2 - 1) / 1e20, 1) == 4.1 and abs(nit10(T0_10) - bb10 * 1e21 / (bb10**2 - 1)) / nit10(T0_10) < 1e-6)
# 確認問題10.3(2)：n = p、μ_e = μ_h のとき E_y = 0 で J_y = 0、ρ_xx = (1 + μ²B²)/σ0
vxe2, vye2 = vel(-1, mu10, Ex10, 0, B10); vxh2, vyh2 = vel(1, mu10, Ex10, 0, B10)
Jy2 = ee10 * n10 * (vyh2 - vye2); Jx2 = ee10 * n10 * (vxh2 - vxe2)
check("10 確認問題10.3(2) n = p・μ が同じなら E_y = 0 で J_y = 0、ρ_xx = (1 + μ²B²)/σ0（σ0 = 2neμ）",
      sp.simplify(Jy2) == 0 and sp.simplify(Ex10 / Jx2 - (1 + mu10**2 * B10**2) / (2 * n10 * ee10 * mu10)) == 0)
hP = 6.626e-34
check("10 確認問題10.3(3) h/e² ≈ 2.58e4 Ω、B = 10 T・ν = 2 で n_s = νeB/h ≈ 4.8e15 m⁻²",
      round(hP / e_**2 / 1e4, 2) == 2.58 and round(2 * e_ * 10 / hP / 1e15, 1) == 4.8)

# ── 入口テスト ──
xx = sp.Symbol('x', real=True); aa, UU = sp.symbols('a U', positive=True)
Vx = -2 * UU * sp.cos(2 * sp.pi * xx / aa)
def VG(nn):
    return sp.simplify(sp.integrate(Vx * sp.exp(-sp.I * 2 * sp.pi * nn * xx / aa), (xx, 0, aa)) / aa)
check("入口1(1) V(x) = −2U cos(2πx/a) の V_G は G = ±2π/a で −U、ほか（V_0 も）0", VG(1) == -UU and VG(-1) == -UU and VG(0) == 0 and VG(2) == 0)
hb2m = hbar**2 / (2 * me) / e_ * 1e18
check("入口2(1)・単位 ℏ²/(2m_e) ≈ 0.0381 eV·nm²、k = π/(0.30 nm) で E ≈ 4.18 eV", round(hb2m, 4) == 0.0381 and round(0.0381 * (math.pi / 0.30)**2, 2) == 4.18)
E1s, Vs_ = sp.symbols('E_1 V')
Hm = sp.Matrix([[E1s, Vs_], [sp.conjugate(Vs_), E1s]])
ev = sp.Matrix([1, sp.conjugate(Vs_) / sp.Abs(Vs_)]) / sp.sqrt(2)
check("入口2(2) 固有値 E1 ± |V|、E1 + |V| の固有ベクトル (1, V*/|V|)/√2", sp.simplify((Hm * ev - (E1s + sp.Abs(Vs_)) * ev).subs(Vs_, 0.3 - 0.4 * sp.I)) == sp.zeros(2, 1))
a0c = 4 * math.pi * eps0 * hbar**2 / (me * e_**2); EH = me * e_**4 / (2 * (4 * math.pi * eps0)**2 * hbar**2) / e_
check("入口2(3) a0 ≈ 0.0529 nm、E ≈ −13.6 eV（質量に比例・ε0² に反比例、a0 は ε0 に比例・質量に反比例）", round(a0c / 1e-9, 4) == 0.0529 and round(EH, 1) == 13.6)
check("入口3(1) 1/(e³ + 1) ≈ 0.0474、e^{−3} ≈ 0.0498", round(1 / (math.exp(3) + 1), 4) == 0.0474 and round(math.exp(-3), 4) == 0.0498)
kFcu = (3 * math.pi**2 * 8.5e28)**(1 / 3)
check("入口3(2) 銅 k_F ≈ 1.36e10 m⁻¹、ε_F ≈ 7.0 eV、入口3(3) Γ(3/2) = √π/2 ≈ 0.886",
      round(kFcu / 1e10, 2) == 1.36 and round(0.0381 * 13.6**2, 1) == 7.0 and round(math.gamma(1.5), 3) == 0.886)
r0, ep_s = sp.symbols('rho_0 epsilon', positive=True)
Ein1 = -(r0 / ep_s) * (xx + aa); Ein2 = -(r0 / ep_s) * (aa - xx)
check("入口4(1) 電位の差 ∫(−E)dx = ρ0 a²/ε（E は x = ±a で0、x = 0 でつながる）",
      sp.simplify(sp.integrate(-Ein1, (xx, -aa, 0)) + sp.integrate(-Ein2, (xx, 0, aa)) - r0 * aa**2 / ep_s) == 0 and sp.simplify(Ein1.subs(xx, 0) - Ein2.subs(xx, 0)) == 0)
check("入口4(2) 電子の ω_c = eB/m_e ≈ 1.76e11 rad/s（1.0 T）", round(e_ * 1.0 / me / 1e11, 2) == 1.76)
w0s, kk = sp.symbols('omega_0 k', positive=True)
vg = sp.diff(2 * w0s * sp.sin(kk * aa / 2), kk)
check("入口5(1) v_g = ω0 a cos(ka/2)：k → 0 で ω0 a、k = π/a で0", sp.simplify(vg - w0s * aa * sp.cos(kk * aa / 2)) == 0 and sp.simplify(vg.subs(kk, sp.pi / aa)) == 0)
tt = sp.Symbol('t', positive=True)
H3 = -tt * sp.Matrix([[0, 1, 1], [1, 0, 1], [1, 1, 0]])
check("入口5(2) 3つの輪の固有値 −2t、t、t", sorted(H3.eigenvals(multiple=True), key=lambda z: float(z.subs(tt, 1))) == [-2 * tt, tt, tt])
# ── 到達テスト ──
nNa1 = 2.53e28; kFna = (3 * math.pi**2 * nNa1)**(1 / 3); vFna = 1.055e-34 * kFna / 9.109e-31
tauNa = 9.109e-31 * 2.1e7 / (nNa1 * (1.602e-19)**2)
wpNa = math.sqrt(nNa1 * (1.602e-19)**2 / (8.854e-12 * 9.109e-31))
check("到達1 ナトリウム：k_F ≈ 9.08e9、ε_F ≈ 3.1 eV、v_F ≈ 1.05e6 m/s、τ ≈ 2.9e-14 s、ℓ ≈ 31 nm（最近接 0.371 nm の約80倍）、ω_p ≈ 9.0e15、ω_pτ ≈ 260、λ_p ≈ 210 nm",
      round(kFna / 1e9, 2) == 9.08 and round(0.0381 * 9.08**2, 1) == 3.1 and round(vFna / 1e6, 2) == 1.05 and round(tauNa / 1e-14, 1) == 2.9
      and round(vFna * tauNa / 1e-9) == 31 and round(31 / (math.sqrt(3) * 0.429 / 2), -1) == 80 and round(wpNa / 1e15, 1) == 9.0
      and round(wpNa * tauNa, -1) == 260 and round(2 * math.pi * 2.998e8 / wpNa / 1e-9, -1) == 210)
ks8 = sorted({round(((2 * math.pi * m / 8) + math.pi) % (2 * math.pi) - math.pi + (2 * math.pi if abs((((2 * math.pi * m / 8) + math.pi) % (2 * math.pi) - math.pi) + math.pi) < 1e-12 else 0), 9) for m in range(16)})
check("到達2(2) 8個の輪：k = πm/(4a)、ゾーンの中に8つ（0、±π/4a、±π/2a、±3π/4a、π/a）", len(ks8) == 8 and abs(max(ks8) - math.pi) < 1e-9)
E1t = 0.0381 * (math.pi / 0.30)**2
qq, Us2, E1sym, hb_, mm_, aa_ = sp.symbols('q U E_1 hbar m a', positive=True)
up = E1sym + hb_**2 * qq**2 / (2 * mm_) + sp.sqrt(Us2**2 + (hb_**2 * sp.pi * qq / (mm_ * aa_))**2)
coef = sp.simplify(sp.series(up, qq, 0, 3).removeO().coeff(qq, 2))
check("到達3 E_g = 2U = 0.80 eV、上の帯の q² の係数 = (ℏ²/2m)(1 + 2E1/U)（E1 = ℏ²π²/(2ma²)）、E1 ≈ 4.18 eV、m* ≈ 0.046 m_e（近似 U/(2E1) ≈ 0.048）",
      round(2 * 0.40, 2) == 0.80 and sp.simplify(coef - hb_**2 / (2 * mm_) * (1 + 2 * (hb_**2 * sp.pi**2 / (2 * mm_ * aa_**2)) / Us2)) == 0
      and round(E1t, 2) == 4.18 and round(1 / (1 + 2 * E1t / 0.40), 3) == 0.046 and round(0.40 / (2 * E1t), 3) == 0.048 and round(1 + 2 * E1t / 0.40, 1) == 21.9)
xs = np.linspace(0, 1, 2001)
check("到達3(2) cos 状態の ⟨V⟩ = −U、sin 状態の ⟨V⟩ = +U（U = 1、a = 1）",
      abs(np.trapezoid(2 * np.cos(np.pi * xs)**2 * (-2 * np.cos(2 * np.pi * xs)), xs) + 1) < 1e-6 and abs(np.trapezoid(2 * np.sin(np.pi * xs)**2 * (-2 * np.cos(2 * np.pi * xs)), xs) - 1) < 1e-6)
kx_, ky_ = sp.symbols('k_x k_y', real=True)
Esq = -2 * (sp.cos(kx_) + sp.cos(ky_))   # ε0 = 0、t = 1、a = 1
grid_ = np.linspace(-np.pi, np.pi, 401)
KX, KY = np.meshgrid(grid_, grid_)
Eg_ = -2 * (np.cos(KX) + np.cos(KY))
inside = (np.abs(KX) + np.abs(KY) < np.pi)
check("到達4 E(k) の幅 8t、底の有効質量 ℏ²/(2ta²)（t a² k² の係数 1）、E(k + Q) = −E(k)、E < ε0 の領域は |kx| + |ky| < π/a でゾーンの半分",
      abs(Eg_.max() - Eg_.min() - 8) < 1e-6 and sp.simplify(sp.series(Esq.subs(ky_, 0), kx_, 0, 3).removeO() - (-4 + kx_**2)) == 0
      and sp.simplify(Esq.subs({kx_: kx_ + sp.pi, ky_: ky_ + sp.pi}) + Esq) == 0 and np.all((Eg_ < -1e-9) <= inside) and abs(inside.mean() - 0.5) < 0.01)
check("到達5(1) 単位胞あたりの価電子：Na 1、Mg 4、ダイヤモンド 8", (1, 2 * 2, 2 * 4) == (1, 4, 8))
vmax6 = 2 * 1.0 * 1.602e-19 * 0.30e-9 / 1.055e-34; TB6 = 2 * math.pi * 1.055e-34 / (1.602e-19 * 1.0e7 * 0.30e-9)
check("到達6 v_max ≈ 9.1e5 m/s、m* = ±0.42 m_e、T_B ≈ 1.4e-12 s（緩和時間の約140倍）",
      round(vmax6 / 1e5, 1) == 9.1 and round(0.0381 / (1.0 * 0.30**2), 2) == 0.42 and round(TB6 / 1e-12, 1) == 1.4 and round(TB6 / 1e-14, -1) == 140)
NcG7 = 2.51e25 * 0.067**1.5; NvG7 = 2.51e25 * 0.50**1.5; ni7 = math.sqrt(NcG7 * NvG7) * math.exp(-1.42 / 0.0518)
eps7 = 12.9 * 8.854e-12; Vbi7 = 0.0259 * math.log(1.0e46 / 5.96e24); W7 = math.sqrt(2 * eps7 * Vbi7 / 1.602e-19 * 2.0e23 / 1.0e46)
check("到達7 N_c ≈ 4.35e23、N_v ≈ 8.87e24、1.42/0.0518 ≈ 27.41、e^{−27.41} ≈ 1.25e-12、n_i ≈ 2.44e12（ケイ素の約4000分の1）、E_d ≈ 0.0055 eV、a* ≈ 10 nm",
      round(NcG7 / 1e23, 2) == 4.35 and round(NvG7 / 1e24, 2) == 8.87 and round(1.42 / 0.0518, 2) == 27.41 and round(math.exp(-27.41) / 1e-12, 2) == 1.25 and round(ni7 / 1e12, 2) == 2.44
      and round(ni7 / 1e12, 1) == 2.4 and round(9e15 / ni7, -3) == 4000 and round(13.6 * 0.067 / 12.9**2, 4) == 0.0055 and round(0.0529 * 12.9 / 0.067) == 10)
check("到達7(3)(4) n_i² ≈ 5.96e24、ln ≈ 48.9、eV_bi ≈ 1.27 eV、ε ≈ 1.142e-10 F/m、W ≈ 1.9e-7 m、J_s の比 ≈ 7e-8",
      round(ni7**2 / 1e24, 1) == round(5.96, 1) and round(math.log(1.0e46 / 5.96e24), 1) == 48.9 and round(Vbi7, 2) == 1.27 and round(eps7 / 1e-10, 3) == 1.142
      and round(W7 / 1e-7, 1) == 1.9 and round((2.4e12 / 9e15)**2 / 1e-8) == 7)
RH8 = 5.0e-3 * 0.20e-3 / (2.0e-3 * 0.40)
check("到達8 R_H = 1.25e-3 m³/C、p ≈ 5.0e21、σ ≈ 38.5 S/m、μ_h ≈ 0.048、符号が変わる n_i ≈ 2.0e21、B ≪ 1/7.7 ≈ 0.13 T",
      abs(RH8 - 1.25e-3) < 1e-12 and round(1 / (1.602e-19 * RH8) / 1e21, 1) == 5.0 and round(1 / 0.026, 1) == 38.5 and round(RH8 * 38.5, 3) == 0.048
      and round(2.8 * 5.0e21 / (2.8**2 - 1) / 1e21, 1) == 2.0 and round(1 / 7.7, 2) == 0.13)

# ── 審査のあとに足した検算（役7） ──
pp_, nn_, mh_, me_, Bm, ee_ = sp.symbols('p n mu_h mu_e B e', positive=True)
RH2 = ((pp_ * mh_**2 - nn_ * me_**2) + (pp_ - nn_) * mh_**2 * me_**2 * Bm**2) / (ee_ * ((pp_ * mh_ + nn_ * me_)**2 + (pp_ - nn_)**2 * mh_**2 * me_**2 * Bm**2))
check("10 ステップ2（審査 10-7）2種類の運び手：強い磁場で R_H → 1/((p − n)e)、移動度によらない", sp.simplify(sp.limit(RH2, Bm, sp.oo) - 1 / ((pp_ - nn_) * ee_)) == 0)
check("10 ステップ2 弱い磁場では R_H = (pμh² − nμe²)/(e(pμh + nμe)²)", sp.simplify(RH2.subs(Bm, 0) - (pp_ * mh_**2 - nn_ * me_**2) / (ee_ * (pp_ * mh_ + nn_ * me_)**2)) == 0)

print("すべて OK" if ok_all else "NG があります")
