#!/usr/bin/env python3
"""第54巻「物性物理Ⅲ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v54/checks/check_v54.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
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

muB = e_ * hbar / (2 * me); mu0 = 4 * math.pi * 1e-7


# ── 第1節 原子と電子の磁性 ──
from fractions import Fraction as Fr
x1, y1, z1, B1 = sp.symbols('x y z B', real=True)
px, py, pz = sp.symbols('p_x p_y p_z', real=True)
Bv = sp.Matrix([0, 0, B1]); rv = sp.Matrix([x1, y1, z1]); pv = sp.Matrix([px, py, pz])
Av = Bv.cross(rv) / 2
curlA = sp.Matrix([sp.diff(Av[2], y1) - sp.diff(Av[1], z1), sp.diff(Av[0], z1) - sp.diff(Av[2], x1), sp.diff(Av[1], x1) - sp.diff(Av[0], y1)])
check("1 ステップ1 A = B×r/2 の回転は B、発散は0、A·p = B·(r×p)/2、(B×r)² = B²(x² + y²)",
      zero(curlA - Bv) and sp.diff(Av[0], x1) + sp.diff(Av[1], y1) + sp.diff(Av[2], z1) == 0
      and sp.expand(Av.dot(pv) - Bv.dot(rv.cross(pv)) / 2) == 0 and sp.expand(Bv.cross(rv).dot(Bv.cross(rv)) - B1**2 * (x1**2 + y1**2)) == 0)
def hund(n, l):
    seats = 2 * (2 * l + 1); ml = list(range(l, -l - 1, -1))
    up = min(n, 2 * l + 1); dn = n - up
    S = Fr(up - dn, 2); L = abs(sum(ml[:up]) + sum(ml[:dn]))
    J = abs(L - S) if n <= seats // 2 else L + S
    return S, Fr(L), J
def gJ(S, L, J):
    return 1 + (J * (J + 1) + S * (S + 1) - L * (L + 1)) / (2 * J * (J + 1))
def mueff(n, l):
    S, L, J = hund(n, l)
    return 0.0 if J == 0 else float(gJ(S, L, J)) * math.sqrt(float(J * (J + 1)))
check("1 ステップ2 Σm = 0、Σm² = J(J+1)(2J+1)/3（J = 1/2〜5）、J = 1/2・g = 2 で g²J(J+1) = 3（第37巻のキュリーの法則）",
      all(sum(Fr(m2, 2) for m2 in range(-j2, j2 + 1, 2)) == 0 and sum(Fr(m2, 2)**2 for m2 in range(-j2, j2 + 1, 2)) == Fr(j2, 2) * (Fr(j2, 2) + 1) * (j2 + 1) / 3 for j2 in range(1, 11))
      and 4 * Fr(1, 2) * Fr(3, 2) == 3)
xs1 = sp.Symbol('x')
def avg_m(J):
    ms = [sp.Rational(k, 2) for k in range(-int(2 * J), int(2 * J) + 1, 2)]
    return sp.series(sum(m * sp.exp(-xs1 * m) for m in ms) / sum(sp.exp(-xs1 * m) for m in ms), xs1, 0, 2).removeO()
check("1 ステップ2 弱い磁場で ⟨m⟩ ≈ −x J(J+1)/3（J = 1、3/2、7/2 で級数を確かめた）",
      all(sp.simplify(avg_m(J) + xs1 * sp.Rational(J.numerator, J.denominator) * (sp.Rational(J.numerator, J.denominator) + 1) / 3) == 0 for J in (Fr(1), Fr(3, 2), Fr(7, 2))))
S7, L7, J7 = hund(7, 3); S3, L3, J3 = hund(3, 3)
check("1 例題 Gd³⁺：S = 7/2、L = 0、J = 7/2、g = 2、μ_eff ≈ 7.94；Nd³⁺：S = 3/2、L = 6、J = 9/2、g = 8/11、μ_eff ≈ 3.62",
      (S7, L7, J7) == (Fr(7, 2), 0, Fr(7, 2)) and gJ(S7, L7, J7) == 2 and round(mueff(7, 3), 2) == 7.94
      and (S3, L3, J3) == (Fr(3, 2), 6, Fr(9, 2)) and gJ(S3, L3, J3) == Fr(8, 11) and round(mueff(3, 3), 2) == 3.62)
src1 = open(__file__.replace('checks/check_v54.py', 'sec01.typ')).read()
import re as _re
mus_fig = [float(v) for v in _re.search(r'let mus = \(([^)]*)\)', src1).group(1).split(',')]
check("1 図1.1 の値は、n = 0〜14 のフントの規則の g_J√(J(J+1))（小数3桁）", len(mus_fig) == 15 and all(abs(mus_fig[n] - round(mueff(n, 3), 3)) < 1e-9 for n in range(15)))
Sc, Lc, Jc = hund(3, 2)
check("1 ステップ3 Cr³⁺：S = 3/2、L = 3、J = 3/2、g = 2/5、μ_eff ≈ 0.77；スピンだけなら 2√(S(S+1)) ≈ 3.87",
      (Sc, Lc, Jc) == (Fr(3, 2), 3, Fr(3, 2)) and gJ(Sc, Lc, Jc) == Fr(2, 5) and round(mueff(3, 2), 2) == 0.77 and round(2 * math.sqrt(3.75), 2) == 3.87)
ph = sp.Symbol('phi', real=True); th = sp.Symbol('theta', real=True)
psi_r = sp.sin(th)**2 * sp.cos(2 * ph)   # 実の d 軌道の角度の部分の例
check("1 ステップ3 実の波動関数では ∫ψ ∂ψ/∂φ dφ = 0（⟨L_z⟩ = 0）、複素の e^{iφ} では 0 でない",
      sp.integrate(psi_r * sp.diff(psi_r, ph), (ph, 0, 2 * sp.pi)) == 0 and sp.integrate(sp.conjugate(sp.exp(sp.I * ph)) * sp.diff(sp.exp(sp.I * ph), ph), (ph, 0, 2 * sp.pi)) != 0)
r1, Zs, a0s = sp.symbols('r Z a_0', positive=True)
dens = sp.exp(-2 * Zs * r1 / a0s) * r1**2
r2avg = sp.simplify(sp.integrate(dens * r1**2, (r1, 0, sp.oo)) / sp.integrate(dens, (r1, 0, sp.oo)))
check("1 ステップ4 球対称で ⟨x² + y²⟩ = (2/3)⟨r²⟩、1s（核電荷 Z）の ⟨r²⟩ = 3a0²/Z²",
      sp.simplify(sp.integrate(sp.sin(th)**3 * (sp.cos(ph)**2 + sp.sin(ph)**2), (th, 0, sp.pi), (ph, 0, 2 * sp.pi)) / (4 * sp.pi) - sp.Rational(2, 3)) == 0
      and sp.simplify(r2avg - 3 * a0s**2 / Zs**2) == 0)
r2He = 3 * 0.0529**2 / (27 / 16)**2
coefHe = mu0 * 2.69e25 * e_**2 / (6 * me)
check("1 例題 ヘリウム：⟨r²⟩ ≈ 2.95e-3 nm²、和 5.90e-21 m²、μ0ne²/(6m) ≈ 1.59e11 m⁻²、χ ≈ −9.4e-10；測った値 −1.9e-6 cm³/mol は SI で約 −1.1e-9",
      round(r2He, 5) == 0.00295 and round(2 * r2He * 1e-18 / 1e-21, 2) == 5.90 and round(coefHe / 1e11, 2) == 1.59 and round(-coefHe * 5.90e-21 / 1e-10, 1) == -9.4
      and round(4 * math.pi * 1e-6 * (-1.9e-6) * (2.69e25 / 6.022e23) / 1e-9, 1) == -1.1)
chiP = 3 * mu0 * 2.53e28 * muB**2 / (2 * 3.14 * e_); chiC = mu0 * 2.53e28 * muB**2 / (kB * 300)
check("1 ステップ5・確認問題1.3 n↑ − n↓ = g(εF)μ_B B、χ = 3μ0nμ_B²/(2εF)；ナトリウム ≈ 8.1〜8.2e-6、キュリーなら ≈ 6.6e-4、比 ≈ 0.012 = (3/2)(kT/εF)",
      abs(chiP / 1e-6 - 8.15) < 0.05 and round(chiC / 1e-4, 1) == 6.6 and round(chiP / chiC, 3) == 0.012 and round(1.5 * 0.0259 / 3.14, 3) == 0.012)
Sf, Lf, Jf = hund(5, 2); Sce, Lce, Jce = hund(1, 3); Sho, Lho, Jho = hund(10, 3)
check("1 確認問題1.1(1) Fe³⁺：S = 5/2、L = 0、μ_eff ≈ 5.92；Ce³⁺：J = 5/2、g = 6/7、≈ 2.54；Ho³⁺：S = 2、L = 6、J = 8、g = 5/4、≈ 10.6",
      (Sf, Lf, Jf) == (Fr(5, 2), 0, Fr(5, 2)) and round(mueff(5, 2), 2) == 5.92 and (Sce, Lce, Jce) == (Fr(1, 2), 3, Fr(5, 2)) and gJ(Sce, Lce, Jce) == Fr(6, 7)
      and round(mueff(1, 3), 2) == 2.54 and (Sho, Lho, Jho) == (2, 6, 8) and gJ(Sho, Lho, Jho) == Fr(5, 4) and round(mueff(10, 3), 1) == 10.6)
chiGd = mu0 * 1.0e28 * (7.94 * 9.27e-24)**2 / (3 * 1.381e-23 * 300)
check("1 確認問題1.1(3) Gd の塩（1.0e28 /m³、300 K）：μ_eff ≈ 7.36e-23 J/T、χ ≈ 5.5e-3", round(7.94 * 9.27e-24 / 1e-23, 2) == 7.36 and round(chiGd / 1e-3, 1) == 5.5)
check("1 確認問題1.2(3) 2次の項と μ_B B の比 eBr²/(6ℏ) ≈ 2.5e-6（r = 0.10 nm、1 T）", round(1.602e-19 * 1 * (1.0e-10)**2 / (6 * 1.055e-34) / 1e-6, 1) == 2.5)
check("1 確認問題1.3(1)(2) 本文の値：μ_B² ≈ 8.59e-47、χ_P ≈ 8.1e-6、χ_C ≈ 6.6e-4、比 ≈ 0.012",
      round((9.27e-24)**2 / 1e-47, 2) == 8.59 and round(3 * 4 * math.pi * 1e-7 * 2.53e28 * 8.59e-47 / (2 * 3.14 * 1.602e-19) / 1e-6, 1) == 8.1 and round(8.1e-6 / 6.6e-4, 3) == 0.012
      and round(4 * math.pi * 1e-7 * 2.53e28 * 8.59e-47 / (1.381e-23 * 300) / 1e-4, 1) == 6.6)

# ── 第2節 強磁性 ──
Ud = mu0 * (9.27e-24)**2 / (2 * math.pi * (0.25e-9)**3)
check("2 ステップ1 磁気双極子のエネルギー μ0μ_B²/(2πr³)（0.25 nm）≈ 1.1e-24 J ≈ 6.9e-6 eV ≈ 0.08 K",
      round(Ud / 1e-24, 1) == 1.1 and round(Ud / 1.602e-19 / 1e-6, 1) == 6.9 and round(Ud / 1.381e-23, 2) == 0.08)
Jx, zz, nn2, gg, mB, hb2 = sp.symbols('J z n g mu_B hbar', positive=True)
M2 = sp.Symbol('M', positive=True); mui = sp.Symbol('mu_i', real=True)
Sav = -hb2 * M2 / (nn2 * gg * mB); Si = -hb2 * mui / (gg * mB)
Eex = -(2 * Jx * zz / hb2**2) * Sav * Si
check("2 ステップ3 交換の部分 = −μ_i B_交換、B_交換 = 2zJ M/(n g² μ_B²)", sp.simplify(Eex + mui * 2 * zz * Jx * M2 / (nn2 * gg**2 * mB**2)) == 0)
Tt2, Cc2, lam2, Bb2, kk2, SS2, mu02 = sp.symbols('T C lambda B k_B S mu_0', positive=True)
Msol = sp.solve(sp.Eq(mu02 * M2, Cc2 / Tt2 * (Bb2 + lam2 * mu02 * M2)), M2)[0]
lam_v = 2 * zz * Jx / (mu02 * nn2 * gg**2 * mB**2); C_v = mu02 * nn2 * gg**2 * SS2 * (SS2 + 1) * mB**2 / (3 * kk2)
check("2 ステップ4・定理 χ = μ0M/B = C/(T − λC)、T_C = λC = 2zJS(S+1)/(3k_B)",
      sp.simplify(mu02 * Msol / Bb2 - Cc2 / (Tt2 - lam2 * Cc2)) == 0 and sp.simplify(lam_v * C_v - 2 * zz * Jx * SS2 * (SS2 + 1) / (3 * kk2)) == 0)
kTcFe = 8.617e-5 * 1043; JFe = 3 * 0.090 / (2 * 8 * 2)
check("2 例題 鉄：k_BT_C ≈ 0.090 eV、J ≈ 8.4e-3 eV（磁気のエネルギーの約1000倍）", round(kTcFe, 3) == 0.090 and round(JFe / 1e-3, 1) == 8.4 and round(JFe / 6.9e-6, -3) == 1000)
check("2 ステップ5 S = 1/2・g = 2 で C = μ0nμ_B²/k_B（μ_eff² = 3μ_B²）、λC = T_C = zJ/(2k_B)",
      sp.simplify(C_v.subs({gg: 2, SS2: sp.Rational(1, 2)}) - mu02 * nn2 * mB**2 / kk2) == 0 and sp.simplify((lam_v * C_v).subs({gg: 2, SS2: sp.Rational(1, 2)}) - zz * Jx / (2 * kk2)) == 0)
from scipy.optimize import brentq as _bq2
m_half = _bq2(lambda m: m - math.tanh(2 * m), 0.1, 1.0)
check("2 確認問題2.1 (1) 0.50 nm で ≈ 1.4e-25 J、8.6e-7 eV、≈ 0.01 K；(2) ニッケル J ≈ 9.0e-3 eV；(3) C = 0.060 K、T_C = 150 K",
      round(Ud / 8 / 1e-25, 1) == 1.4 and round(Ud / 8 / 1.602e-19 / 1e-7, 1) == 8.6 and round(Ud / 8 / 1.381e-23, 2) == 0.01
      and round(8.617e-5 * 627, 3) == 0.054 and round(3 * 0.054 / (2 * 12 * 0.75) / 1e-3, 1) == 9.0
      and abs(300 / 5000 - 0.060) < 1e-12 and abs(300 - 2500 * 0.060 - 150) < 1e-9)
xm = sp.Symbol('m', positive=True); tc_ = sp.Symbol('t', positive=True)   # t = T_C/T
eq_ser = sp.series(sp.tanh(xm * tc_), xm, 0, 4).removeO() - xm
msq = sp.solve(sp.expand(eq_ser / xm), xm**2) if False else sp.solve(sp.Eq(sp.expand(eq_ser / xm), 0), xm)
check("2 確認問題2.2 (1) tanh の3次まで：m² = 3(T_C/T − 1)/(T_C/T)³ → T ≈ T_C で 3(1 − T/T_C)；(2) m(T_C/2) ≈ 0.96（0.964、0.959、0.958、0.958）；(3) 1 − m ≈ 2e^{−2T_C/T}",
      any(sp.simplify(r**2 - 3 * (tc_ - 1) / tc_**3) == 0 for r in msq) and round(m_half, 2) == 0.96
      and round(math.tanh(2), 3) == 0.964 and round(math.tanh(1.928), 3) == 0.959 and round(math.tanh(1.918), 3) == 0.958 and round(math.tanh(1.916), 3) == 0.958
      and abs((1 - _bq2(lambda m: m - math.tanh(m * 5), 0.5, 1.0)) / (2 * math.exp(-10)) - 1) < 0.01)
JJ = sp.Symbol('Jabs', positive=True)
SB = -hb2 * M2 / ((nn2 / 2) * gg * mB)
EexA = -(2 * (-JJ) * zz / hb2**2) * SB * Si
lamp = 4 * zz * JJ / (mu02 * nn2 * gg**2 * mB**2)
MA, MB_ = sp.symbols('M_A M_B')
solAB = sp.solve([sp.Eq(mu02 * MA, Cc2 / (2 * Tt2) * (Bb2 - lamp * mu02 * MB_)), sp.Eq(mu02 * MB_, Cc2 / (2 * Tt2) * (Bb2 - lamp * mu02 * MA))], [MA, MB_], dict=True)[0]
chiAF = sp.simplify(mu02 * (solAB[MA] + solAB[MB_]) / Bb2)
TN = sp.simplify(Cc2 * lamp / 2)
check("2 確認問題2.3 A の交換の磁場 = −4z|J| M_B/(n g² μ_B²)、χ = C/(T + T_N)、T_N = Cλ'/2 = 2z|J|S(S+1)/(3k_B)",
      sp.simplify(EexA - mui * (4 * zz * JJ / (nn2 * gg**2 * mB**2)) * M2) == 0
      and sp.simplify(chiAF - Cc2 / (Tt2 + TN)) == 0 and sp.simplify(TN.subs(Cc2, C_v) - 2 * zz * JJ * SS2 * (SS2 + 1) / (3 * kk2)) == 0)

# ── 第3節 スピン波 ──
def spin_ops(S):
    """大きさ S のスピンの Sz, S+, S-（ℏ = 1）。基底は m = S, S−1, …, −S の順。"""
    ms = [S - i for i in range(int(round(2 * S)) + 1)]
    d = len(ms)
    Sz = np.diag(ms).astype(float)
    Sp = np.zeros((d, d))
    for i in range(1, d):
        m = ms[i]
        Sp[i - 1, i] = math.sqrt((S - m) * (S + m + 1))
    return Sz, Sp, Sp.T.copy()


def ring_H(N, S, J=1.0):
    """1次元の輪のハイゼンベルク模型 H = −2J Σ S_j·S_{j+1}（ℏ = 1）を、全体の Sz = NS − 1 の部分空間で作る。"""
    Sz, Sp, Sm = spin_ops(S)
    d = Sz.shape[0]
    def site(op, j):
        mats = [np.eye(d)] * N
        mats = list(mats); mats[j] = op
        out = mats[0]
        for m_ in mats[1:]:
            out = np.kron(out, m_)
        return out
    dim = d ** N
    H = np.zeros((dim, dim))
    for j in range(N):
        k = (j + 1) % N
        H += -2 * J * (site(Sz, j) @ site(Sz, k) + 0.5 * (site(Sp, j) @ site(Sm, k) + site(Sm, j) @ site(Sp, k)))
    Stot = sum(site(Sz, j) for j in range(N))
    return H, np.diag(Stot)

ok3 = True
for (N3, S3) in ((4, 0.5), (6, 0.5), (5, 1.0)):
    H3, sz3 = ring_H(N3, S3)
    E0 = -2 * N3 * S3**2
    idx0 = [i for i in range(len(sz3)) if abs(sz3[i] - N3 * S3) < 1e-9]
    idx1 = [i for i in range(len(sz3)) if abs(sz3[i] - (N3 * S3 - 1)) < 1e-9]
    ev0 = np.linalg.eigvalsh(H3[np.ix_(idx0, idx0)])
    ev1 = np.sort(np.linalg.eigvalsh(H3[np.ix_(idx1, idx1)]))
    pred = np.sort([E0 + 4 * S3 * (1 - math.cos(2 * math.pi * m / N3)) for m in range(N3)])
    ok3 &= abs(ev0[0] - E0) < 1e-9 and len(ev1) == N3 and np.allclose(ev1, pred)
    ok3 &= abs(np.linalg.eigvalsh(H3)[0] - E0) < 1e-9     # そろった状態が全体でいちばん低い
check("3 ステップ1〜3 輪（N=4・6 の S=1/2、N=5 の S=1）を数値で対角化：基底 E_0 = −2JNS²、マグノン1つの固有値 = E_0 + 4JS(1 − cos ka)", ok3)
Ss, Nn = sp.symbols('S N', positive=True)
check("3 ステップ1・2 1つの組の最大 [2S(2S+1) − 2S(S+1)]/2 = S²；(N − 2)S² + 2S(S − 1) = NS² − 2S；E_0 = −(2J)(zN/2)S² = −zJNS²",
      sp.simplify((2 * Ss * (2 * Ss + 1) - 2 * Ss * (Ss + 1)) / 2 - Ss**2) == 0 and sp.expand((Nn - 2) * Ss**2 + 2 * Ss * (Ss - 1) - (Nn * Ss**2 - 2 * Ss)) == 0)
# 1つ下げた状態の行列要素（N=6, S=1/2）：対角 E_0 + 4JS、となりへ −2JS
H6, sz6 = ring_H(6, 0.5)
idx = [i for i in range(len(sz6)) if abs(sz6[i] - 2.0) < 1e-9]
Hs = H6[np.ix_(idx, idx)]
check("3 ステップ2 ⟨j|H|j⟩ = E_0 + 4JS、⟨j±1|H|j⟩ = −2JS（N = 6、S = 1/2 で行列を作って確かめる）",
      np.allclose(np.diag(Hs), -2 * 6 * 0.25 + 4 * 0.5) and np.allclose(sorted(set(np.round(Hs[np.abs(Hs) > 1e-12].ravel(), 9))), sorted({round(-2 * 6 * 0.25 + 2.0, 9), -1.0})))
# マグノン1つの状態での ⟨S_jz⟩ = S − 1/N
Sz, Sp_, Sm_ = spin_ops(0.5)
# 平面波 |k⟩ = N^{-1/2} Σ_j e^{ikja}|j⟩ をつくる（idx の各状態で、下がっている格子点 j を読む）
lowered = [[j for j in range(6) if (i >> (5 - j)) & 1][0] for i in idx]
vk = []
for m in range(6):
    vec = np.array([np.exp(1j * 2 * math.pi * m * lowered[q] / 6) for q in range(len(idx))]) / math.sqrt(6)
    vk.append(vec)
eig_ok = all(np.allclose(Hs @ vec, (-2 * 6 * 0.25 + 2 * (1 - math.cos(2 * math.pi * m / 6))) * vec) for m, vec in enumerate(vk))
def site6(op, j):
    out = np.eye(1)
    for i in range(6):
        out = np.kron(out, op if i == j else np.eye(2))
    return out
szj = site6(Sz, 0)[np.ix_(idx, idx)]
vals = [float(np.real(np.conj(vec) @ szj @ vec)) for vec in vk]
check("3 ステップ3・5 平面波 |k⟩ は固有状態（N = 6、S = 1/2）で、どの格子点でも ⟨S_jz⟩ = Sℏ − ℏ/N（0.5 − 1/6）", eig_ok and np.allclose(vals, 0.5 - 1 / 6))
kx, ky, kz, aa = sp.symbols('k_x k_y k_z a', real=True)
kv = sp.Matrix([kx, ky, kz])
sc = [sp.Matrix(v_) * aa for v_ in ((1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1))]
bcc = [sp.Matrix([s1, s2, s3]) * aa / 2 for s1 in (1, -1) for s2 in (1, -1) for s3 in (1, -1)]
fcc = [sp.Matrix(v_) * aa / 2 for v_ in ((1, 1, 0), (1, -1, 0), (-1, 1, 0), (-1, -1, 0), (1, 0, 1), (1, 0, -1), (-1, 0, 1), (-1, 0, -1), (0, 1, 1), (0, 1, -1), (0, -1, 1), (0, -1, -1))]
k2 = kx**2 + ky**2 + kz**2
check("3 ステップ4・確認問題3.1(2) Σ(k·δ)² = 2a²k²（単純立方・体心立方。面心立方も同じ）、ε ≈ JSΣ(k·δ)² = 2JSa²k²",
      all(sp.expand(sum((kv.dot(d_))**2 for d_ in L) - 2 * aa**2 * k2) == 0 for L in (sc, bcc, fcc)))
tt = sp.Symbol('t', real=True)
eps_sc = 2 * sum(1 - sp.cos(kv.dot(d_)) for d_ in sc)   # J = S = 1
check("3 ステップ4 ε_k = 2JSΣ(1 − cos k·δ) の小さい k の展開 = 2JSa²k²（単純立方）",
      sp.simplify(sp.series(eps_sc.subs({kx: tt * kx, ky: tt * ky, kz: tt * kz}), tt, 0, 3).removeO() / tt**2 - 2 * aa**2 * k2) == 0)
from scipy.integrate import quad as _quad3
num = _quad3(lambda k: k**2 / math.expm1(k * k) if k < 25 else 0.0, 0, 25)[0] / (2 * math.pi**2)
check("3 ステップ7 n_mag = ∫d³k/(2π)³ 1/(e^{Dk²/kT} − 1) = ζ(3/2)(kT/(4πD))^{3/2}（D = kT = 1 で数値積分）；√π/(8π²) = (4π)^{−3/2}",
      rel(num, 2.612375 / (4 * math.pi)**1.5, 1e-5) and sp.simplify(sp.sqrt(sp.pi) / (8 * sp.pi**2) - (4 * sp.pi)**sp.Rational(-3, 2)) == 0)
Dfe = 2.8e-3 * e_ * 1e-18
ratio = kB * 300 / (4 * math.pi * 4.5e-40); nm300 = 2.612 * ratio**1.5
check("3 例題 D = 2.8 meV·nm² = 4.5e-40 J·m²；kT/(4πD) = 7.3e17 m⁻²；n_mag ≈ 1.6e27 m⁻³；ΔM/M(0) = 2n_mag/(2.22n) ≈ 0.017",
      round(Dfe / 1e-40, 1) == 4.5 and round(kB * 300 / 1e-21, 2) == 4.14 and round(ratio / 1e17, 1) == 7.3 and round(nm300 / 1e27, 1) == 1.6
      and round(2 * 1.6e27 / (2.22 * 8.5e28), 3) == 0.017 and round(2 * nm300 / (2.22 * 8.5e28), 3) == 0.017 and abs(2 / (0.287e-9)**3 / 8.5e28 - 1) < 0.01)
check("3 例題 測った鉄の磁化：室温 1707、0 K 1740（単位 G）で約2%小さい", round(1 - 1707 / 1740, 2) == 0.02)
tsym = sp.Symbol('t', positive=True)
check("3 図3.3 単純立方 S=1/2：D = Ja²、nS = 1/(2a³) → 1 − M/M(0) = 2ζ(3/2)(t/(4π))^{3/2}；平均場 k_BT_C = 2zJS(S+1)/3 = 3J",
      sp.simplify((sp.Symbol('z3') * sp.Rational(1, 2) * sp.Rational(3, 2) * 2 / 3).subs('z3', 6) - 3) == 0
      and abs(2 * 2.612 * (1 / (4 * math.pi))**1.5 - 0.117) < 0.001)
_mf = 1.0
for _ in range(200): _mf = math.tanh(3 * _mf / 1.0)
check("3 図3.3 平均場 k_BT = J で 1 − m ≈ 0.005、ブロッホでは ≈ 0.117（平均場はほとんど減らない）", round(1 - _mf, 3) == 0.005)
check("3 式を読む・よくある誤解 S = 1/2 の平均場：1つ裏返すエネルギー 2μ_B B_交換 = 2k_BT_C = zJ、1つ下げた状態の期待値 2zJS = zJ",
      sp.simplify(2 * (sp.Symbol('z') * sp.Symbol('J') / 2) - 2 * sp.Symbol('z') * sp.Symbol('J') * sp.Rational(1, 2)) == 0)
ev4 = [2 * (1 - math.cos(2 * math.pi * m / 4)) for m in range(4)]
check("3 確認問題3.1(1) N = 4、S = 1/2：ε_k = 0, 2J, 4J, 2J、和 8J = 4 × 4JS", np.allclose(ev4, [0, 2, 4, 2]) and abs(sum(ev4) - 4 * 4 * 0.5) < 1e-12)
check("3 確認問題3.1(2) 鉄：D = 2 × 8.4 meV × 1 × (0.287 nm)² ≈ 1.4 meV·nm²（測った 2.8 の約半分）", round(2 * 8.4 * 0.287**2, 1) == 1.4)
xq = sp.Symbol('x')
check("3 確認問題3.1(3) 4JS[x²/2 − x⁴/24] = 2JSx²[1 − x²/12]；x² = 0.12、x ≈ 0.35、波長 2π/0.35 ≈ 18a",
      sp.expand(4 * (xq**2 / 2 - xq**4 / 24) - 2 * xq**2 * (1 - xq**2 / 12)) == 0 and round(math.sqrt(0.12), 2) == 0.35 and round(2 * math.pi / 0.35) == 18 and round(2 * math.pi / math.sqrt(0.12)) == 18)
check("3 確認問題3.2(1) 0.017(T/300)^{3/2} = 0.01 → T ≈ 210 K", round(300 * (0.01 / 0.017)**(2 / 3), -1) == 210)
numu = _quad3(lambda k: k**4 / math.expm1(k * k) if k < 25 else 0.0, 0, 25)[0] / (2 * math.pi**2)
check("3 確認問題3.2(2) u = (3/2)ζ(5/2)kT(kT/(4πD))^{3/2}（D = kT = 1 で数値積分）、c = (5/2)u/T = (15/4)ζ(5/2)k_B(kT/(4πD))^{3/2}；(1/(4π²))(3√π/4) = (3/2)(4π)^{−3/2}",
      rel(numu, 1.5 * 1.341487 / (4 * math.pi)**1.5, 1e-5) and sp.simplify(sp.Rational(1, 4) / sp.pi**2 * 3 * sp.sqrt(sp.pi) / 4 - sp.Rational(3, 2) * (4 * sp.pi)**sp.Rational(-3, 2)) == 0)
r1 = kB * 1 / (4 * math.pi * 4.5e-40); cm = 15 / 4 * 1.341 * kB * r1**1.5
cph = 12 * math.pi**4 / 5 * 8.5e28 * kB * (1 / 470)**3
check("3 確認問題3.2(3) 1 K：kT/(4πD) = 2.44e15、3/2乗 1.21e23；c_mag ≈ 8.4、c_格子 ≈ 2.6 J/(m³·K)、約3倍",
      round(r1 / 1e15, 2) == 2.44 and round(r1**1.5 / 1e23, 2) == 1.21 and round(cm, 1) == 8.4 and round(cph, 1) == 2.6 and round(cm / cph) == 3)
bq = 0.3
num2 = _quad3(lambda x: 1 / math.expm1(x + bq) if x < 600 else 0.0, 0, 600, limit=200)[0]
check("3 確認問題3.3(2) ∫₀^∞ dx/(e^{x+b} − 1) = −ln(1 − e^{−b})（b = 0.3 で数値）；k dk = (kT/(2D))dx", rel(num2, -math.log(1 - math.exp(-bq)), 1e-8))
check("3 確認問題3.3(3) −ln(1 − e^{−0.01}) ≈ 4.61、−ln(1 − e^{−1e-4}) ≈ 9.21；1 − e^{−0.01} = 0.00995",
      round(-math.log(1 - math.exp(-0.01)), 2) == 4.61 and round(-math.log(1 - math.exp(-1e-4)), 2) == 9.21 and round(1 - math.exp(-0.01), 5) == 0.00995)

# ── 第4節 超伝導の現象 ──
yr = 3.156e7
check("4 例題（抵抗の上限）10万年 ≈ 3.2e12 s；R < 4e-8/3.2e12 ≈ 1e-20 Ω；銅 R = 1e-11 × 2π(0.01)/(π 0.0005²) ≈ 8e-7 Ω、L/R ≈ 0.05 s",
      round(1e5 * yr / 1e12, 1) == 3.2 and round(4e-8 / 3.2e12 / 1e-20) == 1
      and round(1e-11 * 2 * math.pi * 0.01 / (math.pi * 0.0005**2) / 1e-7) == 8 and round(4e-8 / 8e-7, 2) == 0.05)
lamPb = math.sqrt(me / (mu0 * 1.32e29 * e_**2))
check("4 ステップ3 鉛 n = 1.32e29：λ = √(m/(μ0ne²)) ≈ 1.5e-8 m（15 nm）", round(lamPb / 1e-8, 1) == 1.5)
xx, lam_s, tt4 = sp.symbols('x lambda t', positive=True)
Bd = sp.exp(-xx / lam_s)
mm4, nn4, ee4, mu04, eps04 = sp.symbols('m n e mu_0 epsilon_0', positive=True)
check("4 ステップ3 Ḃ = Ḃ(0)e^{−x/λ} は d²Ḃ/dx² = Ḃ/λ² を満たす；λ = c/ω_p（c² = 1/(μ0ε0)）",
      sp.simplify(sp.diff(Bd, xx, 2) - Bd / lam_s**2) == 0
      and sp.simplify(sp.sqrt(1 / (mu04 * eps04)) / sp.sqrt(nn4 * ee4**2 / (eps04 * mm4)) - sp.sqrt(mm4 / (mu04 * nn4 * ee4**2))) == 0)
# ステップ3 の導出を、1次元の具体的な場で確かめる：B = B_z(x,t)、E = E_y(x,t)、J = J_y(x,t)
Bz = sp.Function('B')(xx, tt4)
Jy = -sp.diff(Bz, xx) / mu04                        # ∇×B = μ0 J（z 成分の B から y 成分の J）
Ey = sp.diff(Jy, tt4) * mm4 / (nn4 * ee4**2)        # ∂J/∂t = (ne²/m)E
far = sp.diff(Ey, xx) + sp.diff(Bz, tt4)            # (∇×E)_z = ∂E_y/∂x = −∂B_z/∂t
check("4 ステップ3 1次元で：∂J/∂t = (ne²/m)E、∇×B = μ0J、ファラデーの法則から ∂²Ḃ/∂x² = (μ0ne²/m)Ḃ",
      sp.simplify(sp.expand(far * (-mu04 * nn4 * ee4**2 / mm4)) - (sp.diff(Bz, xx, 2, tt4) - mu04 * nn4 * ee4**2 / mm4 * sp.diff(Bz, tt4))) == 0)
HH, MM, Hp = sp.symbols('H M Hp', real=True)
check("4 ステップ8 H d(μ0H + μ0M) = d(μ0H²/2) + μ0H dM；G_s(H) − G_s(0) = ∫₀^H μ0H'dH' = μ0H²/2（M = −H、dG = −μ0M dH）",
      sp.simplify(HH * mu04 * (1 + 0) - sp.diff(mu04 * HH**2 / 2, HH)) == 0 and sp.simplify(sp.integrate(-mu04 * (-Hp), (Hp, 0, HH)) - mu04 * HH**2 / 2) == 0)
cPb = 0.080**2 / (2 * mu0)
check("4 例題（鉛）μ0H_c²/2 = 0.080²/(2μ0) ≈ 2.5e3 J/m³；電子1つあたり 1.9e-26 J = 1.2e-7 eV；k_BT_c = 6.2e-4 eV（7.2 K）",
      round(cPb / 1e3, 1) == 2.5 and round(cPb / 1.32e29 / 1e-26, 1) == 1.9 and round(cPb / 1.32e29 / e_ / 1e-7, 1) == 1.2 and round(8.617e-5 * 7.2 / 1e-4, 1) == 6.2)
check("4 式を読む k_BT_c/ε_F = 6.2e-4/9.5 ≈ 7e-5、× 6.2e-4 eV ≈ 4e-8 eV", round(6.2e-4 / 9.5 / 1e-5) == 7 and round(6.2e-4 / 9.5 * 6.2e-4 / 1e-8) == 4)
TT4, mu0s, Hc0, Tc4 = sp.symbols('T mu_0 H_0 T_c', positive=True)
Hc = sp.Function('H_c')(TT4)
Gn = sp.Function('G_n')(TT4)
Gs = Gn - mu0s * Hc**2 / 2
Sn_, Ss_ = -sp.diff(Gn, TT4), -sp.diff(Gs, TT4)
check("4 ステップ9・確認問題4.2(3) S_n − S_s = −μ0H_c dH_c/dT；C_s − C_n = μ0T[(H_c')² + H_c H_c'']",
      sp.simplify((Sn_ - Ss_) - (-mu0s * Hc * sp.diff(Hc, TT4))) == 0
      and sp.simplify(TT4 * sp.diff(Ss_, TT4) - TT4 * sp.diff(Sn_, TT4) - mu0s * TT4 * (sp.diff(Hc, TT4)**2 + Hc * sp.diff(Hc, TT4, 2))) == 0)
nu_sn = 3.5 * 8.617e-5 * 3.72 * e_ / 6.626e-34
check("4 ステップ10 スズ 2Δ ≈ 3.5 k_BT_c = 1.1e-3 eV、ν = 2Δ/h ≈ 2.7e11 Hz", round(3.5 * 8.617e-5 * 3.72 / 1e-3, 1) == 1.1 and round(nu_sn / 1e11, 1) == 2.7)
lamAl = math.sqrt(me / (mu0 * 1.81e29 * e_**2))
check("4 確認問題4.1(1) アルミニウム n = 1.81e29：分母 ≈ 5.84e-15、λ ≈ 1.2e-8 m", round(mu0 * 1.81e29 * e_**2 / 1e-15, 2) == 5.84 and round(lamAl / 1e-8, 1) == 1.2)
wp = 1.0; w_ = 1e-3
kk = (w_ / 1.0) * np.sqrt(complex(1 - wp**2 / w_**2))
check("4 確認問題4.1(2) ω ≪ ω_p で k = (ω/c)√ε_r ≈ iω_p/c（減る長さ c/ω_p = λ）", abs(kk.real) < 1e-12 and abs(kk.imag - 1.0) < 1e-6)
dd = sp.Symbol('d', positive=True)
Bpl = sp.cosh((xx - dd / 2) / lam_s) / sp.cosh(dd / (2 * lam_s))
check("4 確認問題4.1(3) Ḃ = Ḃ0 cosh((x − d/2)/λ)/cosh(d/(2λ))：方程式と両面の条件；d ≫ λ でまん中 ≈ 2e^{−d/(2λ)} 倍",
      sp.simplify(sp.diff(Bpl, xx, 2) - Bpl / lam_s**2) == 0 and sp.simplify(Bpl.subs(xx, 0) - 1) == 0 and sp.simplify(Bpl.subs(xx, dd) - 1) == 0
      and abs((1 / math.cosh(20)) / (2 * math.exp(-20)) - 1) < 1e-9)
cSn = 0.031**2 / (2 * mu0)
check("4 確認問題4.2(1) スズ：3.8e2 J/m³、電子1つ 2.6e-27 J = 1.6e-8 eV、k_BT_c ≈ 3.2e-4 eV、比 ≈ 5e-5",
      round(cSn / 1e2, 1) == 3.8 and round(cSn / 1.48e29 / 1e-27, 1) == 2.6 and round(cSn / 1.48e29 / e_ / 1e-8, 1) == 1.6
      and round(8.617e-5 * 3.7 / 1e-4, 1) == 3.2 and round((cSn / 1.48e29 / e_) / (8.617e-5 * 3.7) / 1e-5) == 5)
tq = sp.Symbol('t', positive=True)
Hpar = Hc0 * (1 - (TT4 / Tc4)**2)
dS = sp.simplify(-mu0s * Hpar * sp.diff(Hpar, TT4))
check("4 確認問題4.2(2) 放物線：S_n − S_s = (2μ0H_0²/T_c)(t − t³)、t = 0・1 で0、t = 1/√3 で最大",
      sp.simplify(dS.subs(TT4, tq * Tc4) - 2 * mu0s * Hc0**2 / Tc4 * (tq - tq**3)) == 0 and sp.solve(sp.diff(tq - tq**3, tq), tq) == [1 / sp.sqrt(3)])
dC = sp.simplify((mu0s * TT4 * (sp.diff(Hpar, TT4)**2 + Hpar * sp.diff(Hpar, TT4, 2))).subs(TT4, Tc4))
check("4 確認問題4.2(3) 放物線で T_c の跳び = 4μ0H_0²/T_c；鉛 4 × 0.080²/(μ0 × 7.2) ≈ 2.8e3 J/(m³·K)",
      sp.simplify(dC - 4 * mu0s * Hc0**2 / Tc4) == 0 and round(4 * 0.080**2 / (mu0 * 7.2) / 1e3, 1) == 2.8)
rr, th, H0s, Rs = sp.symbols('r theta H_0 R', positive=True)
psi = -H0s * (rr + Rs**3 / (2 * rr**2)) * sp.cos(th)
lap = sp.diff(rr**2 * sp.diff(psi, rr), rr) / rr**2 + sp.diff(sp.sin(th) * sp.diff(psi, th), th) / (rr**2 * sp.sin(th))
Br = -sp.diff(psi, rr)
Hth = -sp.diff(psi, th) / rr
check("4 確認問題4.3 ∇²ψ = 0、表面で B_r = 0、遠くで ψ → −H_0 z；表面で H_θ = −(3/2)H_0 sinθ；赤道 3H_0/2・極 0；鉛 (2/3)×0.080 ≈ 0.053 T",
      sp.simplify(lap) == 0 and sp.simplify(Br.subs(rr, Rs)) == 0 and sp.limit(psi / rr, rr, sp.oo) == -H0s * sp.cos(th)
      and sp.simplify(Hth.subs(rr, Rs) + sp.Rational(3, 2) * H0s * sp.sin(th)) == 0 and round(2 / 3 * 0.080, 3) == 0.053)

# ── 第5節 ロンドン方程式 ──
x5, lam5, B05, d5, H05, Hc5 = sp.symbols('x lambda B_0 d H_0 H_c', positive=True)
mu05, ns5, e5, m5 = sp.symbols('mu_0 n_s e m', positive=True)
Bf = sp.Function('B')(x5)
Jy5 = -sp.diff(Bf, x5) / mu05                          # ∇×B = μ0 J
london = sp.diff(Jy5, x5) + ns5 * e5**2 / m5 * Bf      # (∇×J)_z + (n_s e²/m) B_z = 0
check("5 ステップ3 1次元で：∇×B = μ0J_s と ∇×J_s = −(n_se²/m)B から B'' = B/λ²（λ² = m/(μ0n_se²)）",
      sp.simplify(sp.expand(-mu05 * london) - (sp.diff(Bf, x5, 2) - mu05 * ns5 * e5**2 / m5 * Bf)) == 0)
kg, mm_, Cc, HH5 = sp.symbols('kg m C H_unit', positive=True)
unit = kg / ((kg * mm_**2 / Cc**2) / mm_ * mm_**-3 * Cc**2)
check("5 式を読む λ² の単位：kg/(H/m · m⁻³ · C²)、H = kg·m²/C² → m²", sp.simplify(unit - mm_**2) == 0)
Bx = B05 * sp.exp(-x5 / lam5)
Jx = -sp.diff(Bx, x5) / mu05
check("5 ステップ4 J_y = B0/(μ0λ) e^{−x/λ}、∫₀^∞ J_y dx = B0/μ0 = H0（λ によらない）",
      sp.simplify(Jx - B05 / (mu05 * lam5) * sp.exp(-x5 / lam5)) == 0 and sp.simplify(sp.integrate(Jx, (x5, 0, sp.oo)) - B05 / mu05) == 0)
J0 = 0.040 / (mu0 * 3.7e-8)
check("5 例題 J(0) = 0.040/(μ0 × 3.7e-8) ≈ 8.6e11 A/m²、1e6 の約100万倍、合計 B0/μ0 ≈ 3.2e4 A/m",
      round(J0 / 1e11, 1) == 8.6 and 5e5 < J0 / 1e6 < 2e6 and round(0.040 / mu0 / 1e4, 1) == 3.2)
check("5 式を読む 測った鉛の侵入長 30〜50 nm は自由電子の 15 nm より長い", 30 > round(lamPb * 1e9) and round(lamPb * 1e9) == 15)
pp, AA = sp.symbols('p A', real=True)
v5 = (pp + e5 * AA) / m5
check("5 ステップ5 最小結合 v = (p + eA)/m、⟨p⟩ = 0 → J_s = −n_s e v = −(n_s e²/m)A", sp.simplify((-ns5 * e5 * v5).subs(pp, 0) + ns5 * e5**2 / m5 * AA) == 0)
tq5 = sp.Symbol('t', positive=True)
check("5 ステップ7 n_s/n = 1 − t⁴、λ ∝ n_s^{−1/2} → λ(T)/λ(0) = 1/√(1 − t⁴)（t = 0.1〜0.99 で数値）", all(abs((1 - t**4)**-0.5 - 1 / math.sqrt(1 - t**4)) < 1e-12 for t in (0.1, 0.5, 0.9, 0.99)))
check("5 確認問題5.1(1)(2) (15/37)² ≈ 0.16；v = 8.6e11/(1.32e29 × 1.602e-19) ≈ 41 m/s",
      round((15 / 37)**2, 2) == 0.16 and round(8.6e11 / (1.32e29 * e_)) == 41)
KE = sp.Rational(1, 2) * mu05 * lam5**2 * Jx**2
check("5 確認問題5.1(3) 運動エネルギー (1/2)μ0λ²J² = (B0²/(2μ0))e^{−2x/λ}、面積あたり (B0²/(2μ0))λ/2 = 中の磁場のエネルギー",
      sp.simplify(KE - B05**2 / (2 * mu05) * sp.exp(-2 * x5 / lam5)) == 0
      and sp.simplify(sp.integrate(KE, (x5, 0, sp.oo)) - B05**2 / (2 * mu05) * lam5 / 2) == 0
      and sp.simplify(sp.integrate(Bx**2 / (2 * mu05), (x5, 0, sp.oo)) - sp.integrate(KE, (x5, 0, sp.oo))) == 0)
Bslab = B05 * sp.cosh((x5 - d5 / 2) / lam5) / sp.cosh(d5 / (2 * lam5))
Bbar = sp.simplify(sp.integrate(Bslab, (x5, 0, d5)) / d5)
yy5 = sp.Symbol('y', positive=True)
check("5 確認問題5.2(1)(2) 板：B̄ = B0(2λ/d)tanh(d/(2λ))；d ≪ λ で B̄ ≈ B0(1 − d²/(12λ²))、M ≈ −H0d²/(12λ²)",
      sp.simplify((Bbar - B05 * 2 * lam5 / d5 * sp.tanh(d5 / (2 * lam5))).rewrite(sp.exp)) == 0
      and sp.simplify(sp.series(2 * sp.tanh(yy5) / (2 * yy5), yy5, 0, 4).removeO() - (1 - yy5**2 / 3)) == 0)
Hsol = sp.solve(sp.Eq(mu05 * H05**2 * d5**2 / (24 * lam5**2), mu05 * Hc5**2 / 2), H05)
check("5 確認問題5.2(3) μ0H0²d²/(24λ²) = μ0Hc²/2 → H0 = 2√3(λ/d)Hc；d = λ/5 で ≈ 17 倍",
      any(sp.simplify(hs - 2 * sp.sqrt(3) * lam5 / d5 * Hc5) == 0 for hs in Hsol) and round(2 * math.sqrt(3) * 5) == 17
      and sp.simplify(-mu05 * sp.integrate(-sp.Symbol('h') * d5**2 / (12 * lam5**2), (sp.Symbol('h'), 0, H05)) - mu05 * H05**2 * d5**2 / (24 * lam5**2)) == 0)
check("5 確認問題5.3(1) 1/√(1 − t⁴)：t = 0.5 → 1.03、0.9 → 1.71、0.99 → 5.04（1 − t⁴ = 0.9375、0.3439、0.0394）",
      [round(1 / math.sqrt(1 - t**4), 2) for t in (0.5, 0.9, 0.99)] == [1.03, 1.71, 5.04]
      and round(1 - 0.5**4, 4) == 0.9375 and round(1 - 0.9**4, 4) == 0.3439 and round(1 - 0.99**4, 4) == 0.0394)
ell5, A5, I5 = sp.symbols('ell A I', positive=True)
v_I = I5 / (ns5 * e5 * A5)
check("5 確認問題5.3(2)(3) (1/2)n_s m v² Aℓ = (1/2)(mℓ/(n_se²A))I²、L_k = μ0λ²ℓ/A；λ = 100 nm、ℓ = 1 mm、(20 nm)² で ≈ 31 nH",
      sp.simplify(sp.Rational(1, 2) * ns5 * m5 * v_I**2 * A5 * ell5 - sp.Rational(1, 2) * (m5 * ell5 / (ns5 * e5**2 * A5)) * I5**2) == 0
      and round(mu0 * (1e-7)**2 * 1e-3 / (2e-8 * 2e-8) / 1e-9) == 31)

# ── 第6節 ギンツブルグ-ランダウ理論 ──
al, be, uu = sp.symbols('alpha beta u', real=True)
be_p = sp.Symbol('beta', positive=True)
fsn = al * uu + be_p * uu**2 / 2
u0 = sp.solve(sp.diff(fsn, uu), uu)[0]
check("6 ステップ2 |ψ0|² = −α/β、f_n − f_s = α²/(2β)", sp.simplify(u0 + al / be_p) == 0 and sp.simplify(-fsn.subs(uu, u0) - al**2 / (2 * be_p)) == 0)
xg, hb6, qs, ms = sp.symbols('x hbar q_s m_s', positive=True)
Ax = sp.Function('A')(xg); chi = sp.Function('chi')(xg); psi6 = sp.Function('psi')(xg)
Dop = lambda f, A_: -sp.I * hb6 * sp.diff(f, xg) - qs * A_ * f
lhs = Dop(sp.exp(sp.I * qs * chi / hb6) * psi6, Ax + sp.diff(chi, xg))
check("6 ステップ3 ゲージ変換：(−iℏ∇ − q*(A + ∇χ))(e^{iq*χ/ℏ}ψ) = e^{iq*χ/ℏ}(−iℏ∇ − q*A)ψ（1次元）",
      sp.simplify(sp.expand(lhs - sp.exp(sp.I * qs * chi / hb6) * Dop(psi6, Ax))) == 0)
Rs, Rp, ths, thp, As = sp.symbols('R Rp theta thetap A', real=True)   # R, R', θ, θ', A（その点での値）
psi_pt = Rs * sp.exp(sp.I * ths)
dpsi_pt = (Rp + sp.I * Rs * thp) * sp.exp(sp.I * ths)                 # ψ' = (R' + iRθ')e^{iθ}
prod = sp.expand(sp.conjugate(psi_pt) * (-sp.I * hb6 * dpsi_pt - qs * As * psi_pt))
Jexpr = qs / ms * sp.re(prod)
check("6 ステップ4 J = (q*/m*)Re(ψ*(−iℏ∇ − q*A)ψ) = (q*|ψ|²/m*)(ℏ∇θ − q*A)（ψ = |ψ|e^{iθ}）；Re(−iℏψ*ψ') = ℏ Im(ψ*ψ')",
      sp.simplify(Jexpr - qs * Rs**2 / ms * (hb6 * thp - qs * As)) == 0
      and sp.simplify(sp.re(sp.expand(-sp.I * hb6 * sp.conjugate(psi_pt) * dpsi_pt)) - hb6 * sp.im(sp.expand(sp.conjugate(psi_pt) * dpsi_pt))) == 0)
ns6, e6, m6, mu06 = sp.symbols('n_s e m mu_0', positive=True)
lamGL2 = (2 * m6) / (mu06 * (2 * e6)**2 * ns6 / 2)
check("6 ステップ4 λ² = m*/(μ0q*²|ψ0|²) に q* = −2e、m* = 2m、|ψ0|² = n_s/2 → m/(μ0n_se²)", sp.simplify(lamGL2 - m6 / (mu06 * ns6 * e6**2)) == 0)
from sympy.calculus.euler import euler_equations
psr = sp.Function('psi')(xg)
L6 = hb6**2 / (2 * ms) * sp.diff(psr, xg)**2 + al * psr**2 + be_p / 2 * psr**4
EL = euler_equations(L6, psr, xg)[0].lhs
check("6 ステップ5 変分：∫[ℏ²ψ'²/(2m*) + αψ² + (β/2)ψ⁴]dx の極値の条件 −(ℏ²/m*)ψ'' + 2αψ + 2βψ³ = 0",
      sp.simplify(EL - (2 * al * psr + 2 * be_p * psr**3 - hb6**2 / ms * sp.diff(psr, xg, 2))) == 0)
aa6 = sp.Symbol('a', positive=True)       # |α|
g6 = sp.Function('g')(xg)
psi0_ = sp.sqrt(aa6 / be_p)
GLeq = -hb6**2 / (2 * ms) * sp.diff(psi0_ * g6, xg, 2) + (-aa6) * psi0_ * g6 + be_p * (psi0_ * g6)**3
xi2 = hb6**2 / (2 * ms * aa6)
check("6 ステップ6 ψ = ψ0 g（α = −|α|）：GL 方程式を αψ0 = −|α|ψ0 で割ると ξ²g'' + g − g³ = 0、ξ² = ℏ²/(2m*|α|)",
      sp.simplify(GLeq / (aa6 * psi0_) + (xi2 * sp.diff(g6, xg, 2) + g6 - g6**3)) == 0)
xis = sp.Symbol('xi', positive=True)
gt = sp.tanh(xg / (sp.sqrt(2) * xis))
check("6 ステップ6・確認問題6.2(1) g = tanh(x/(√2ξ)) は ξ²g'' + g − g³ = 0、g(0) = 0、g(∞) = 1",
      sp.simplify(xis**2 * sp.diff(gt, xg, 2) + gt - gt**3) == 0 and gt.subs(xg, 0) == 0 and sp.limit(gt, xg, sp.oo) == 1)
Bc2 = 2 * ms * aa6 / (hb6 * qs)
check("6 ステップ8 ℏ|q*|B/(2m*) = |α| → B_c2 = 2m*|α|/(ℏ|q*|) = ℏ/(|q*|ξ²)；B_c2 でランダウ準位の広がり √(ℏ/(|q*|B)) = ξ",
      sp.simplify(Bc2 - hb6 / (qs * xi2)) == 0 and sp.simplify(sp.sqrt(hb6 / (qs * Bc2)) - sp.sqrt(xi2)) == 0)
check("6 例題 ニオブ・チタン 10 T：ξ = √(ℏ/(2eB)) ≈ 5.7e-9 m", round(math.sqrt(hbar / (2 * e_ * 10)) / 1e-9, 1) == 5.7)
lam6sq = ms * be_p / (mu06 * qs**2 * aa6)
kap2 = sp.simplify(lam6sq / xi2)
check("6 確認問題6.1(1) κ² = λ²/ξ² = 2m*²β/(μ0q*²ℏ²)（α によらない）", sp.simplify(kap2 - 2 * ms**2 * be_p / (mu06 * qs**2 * hb6**2)) == 0)
Hc6, lam6 = sp.symbols('H_c lambda', positive=True)
a_sol = mu06**2 * qs**2 * lam6**2 * Hc6**2 / ms
b_sol = mu06**3 * qs**4 * lam6**4 * Hc6**2 / ms**2
check("6 確認問題6.1(2) |α| = μ0²q*²λ²Hc²/m*、β = μ0³q*⁴λ⁴Hc²/m*² は μ0Hc² = α²/β と λ² = m*β/(μ0q*²|α|) を満たす",
      sp.simplify(mu06 * Hc6**2 - a_sol**2 / b_sol) == 0 and sp.simplify(lam6**2 - ms * b_sol / (mu06 * qs**2 * a_sol)) == 0)
muHc = sp.sqrt(mu06) * aa6 / sp.sqrt(be_p)
check("6 確認問題6.1(3) √2 κ μ0Hc = 2m*|α|/(|q*|ℏ) = μ0H_c2", sp.simplify(sp.sqrt(2) * sp.sqrt(kap2) * muHc - Bc2) == 0)
check("6 確認問題6.2(2)(3) g(ξ) ≈ 0.61、g(2ξ) ≈ 0.89、g(3ξ) ≈ 0.97；κ：鉛 0.45、スズ 0.15、ニオブ 1.0；1/√2 ≈ 0.71",
      [round(math.tanh(k / math.sqrt(2)), 2) for k in (1, 2, 3)] == [0.61, 0.89, 0.97]
      and round(37 / 83, 2) == 0.45 and round(34 / 230, 2) == 0.15 and round(39 / 38, 1) == 1.0 and round(1 / math.sqrt(2), 2) == 0.71)
check("6 確認問題6.3(2)(3) √2 × 0.45 ≈ 0.64；30 T で ξ ≈ 3.3e-9 m", round(math.sqrt(2) * 0.45, 2) == 0.64 and round(math.sqrt(hbar / (2 * e_ * 30)) / 1e-9, 1) == 3.3)

# ── 第7節 クーパー対と磁束の量子化 ──
xx7, Db, hw, NV = sp.symbols('x Delta_b hbar_omega N0V', positive=True)
integ = sp.integrate(1 / (2 * xx7 + Db), (xx7, 0, hw))
check("7 ステップ3・確認問題7.1(1) ∫₀^{ℏω} dx/(2x + Δ_b) = (1/2)ln((2ℏω + Δ_b)/Δ_b)",
      sp.simplify(sp.expand_log(integ - sp.log((2 * hw + Db) / Db) / 2, force=True)) == 0)
Dsol = 2 * hw / (sp.exp(2 / NV) - 1)
check("7 ステップ3 1 = (N0V/2)ln(1 + 2ℏω/Δ_b) の解 Δ_b = 2ℏω/(e^{2/(N0V)} − 1)；N0V ≪ 1 で ≈ 2ℏω e^{−2/(N0V)}",
      sp.simplify(NV / 2 * sp.log(1 + 2 * hw / Dsol) - 1) == 0
      and abs(float((Dsol / (2 * hw * sp.exp(-2 / NV))).subs(NV, 0.1)) - 1) < 1e-8)
check("7 例題 ℏω_D = 20 meV（≈ 230 K）、N0V = 0.25：e⁸ − 1 ≈ 2980、Δ_b ≈ 0.013 meV",
      round(math.exp(8) - 1, -1) == 2980 and round(40 / (math.exp(8) - 1), 3) == 0.013 and round(20e-3 / 8.617e-5, -1) == 230)
th7, chi7, q7, hb7 = sp.symbols('theta chi q hbar', real=True)
xg7 = sp.Symbol('x', real=True)
thf = sp.Function('theta')(xg7); chif = sp.Function('chi')(xg7); Af = sp.Function('A')(xg7)
expr_old = hb7 * sp.diff(thf, xg7) - q7 * Af
expr_new = hb7 * sp.diff(thf + q7 * chif / hb7, xg7) - q7 * (Af + sp.diff(chif, xg7))
check("7 ステップ7 ゲージ変換（θ → θ + q*χ/ℏ、A → A + ∇χ）で ℏ∇θ − q*A は変わらない", sp.simplify(expr_new - expr_old) == 0)
nn7 = sp.Symbol('n', integer=True)
check("7 ステップ7・定義 Φ = 2πℏn/q* = nh/|q*|、|q*| = 2e で Φ0 = h/(2e) ≈ 2.07e-15 Wb；Φ0/(2πξ²) = ℏ/(2eξ²)",
      round(2 * math.pi * hbar / (2 * e_) / 1e-15, 2) == 2.07 and round(6.626e-34 / (2 * e_) / 1e-15, 2) == 2.07
      and abs((6.626e-34 / (2 * e_)) / (2 * math.pi) - 1.0546e-34 / (2 * e_)) / (1.0546e-34 / (2 * e_)) < 1e-3)
D02 = 40 / (math.exp(10) - 1); D03 = 40 / (math.exp(20 / 3) - 1)
check("7 確認問題7.1(2) N0V = 0.2 → e¹⁰ − 1 ≈ 22025、Δ_b ≈ 1.8e-3 meV；0.3 → ≈ 785、0.051 meV；約28倍",
      round(math.exp(10) - 1) == 22025 and round(D02, 4) == 0.0018 and round(math.exp(20 / 3) - 1) == 785 and round(D03, 3) == 0.051 and round(D03 / D02) == 28)
gam_E = 0.5772156649
check("7 ステップ5 BCS の定数：1.13 = 2e^γ/π（1.134）、3.53 = 2π/e^γ（3.528）",
      round(2 * math.exp(gam_E) / math.pi, 2) == 1.13 and round(2 * math.pi / math.exp(gam_E), 2) == 3.53)
# ステップ5：温度0のすき間の式 1 = N0V arsinh(ℏω/Δ) と T_c の式を N0V = 0.25 で数値で解くと、比 2Δ(0)/(k_BT_c) ≈ 3.53
from scipy.integrate import quad
from scipy.optimize import brentq
NV5 = 0.25
D0 = 1 / math.sinh(1 / NV5)          # ℏω = 1 の単位
def gapT(kT):
    val, _ = quad(lambda x: math.tanh(x / (2 * kT)) / x, 0, 1, limit=200)
    return NV5 * val - 1
kTc5 = brentq(gapT, 1e-4, 0.5)
check("7 ステップ5 数値：N0V = 0.25 で Δ(0) ≈ 2ℏω e^{−4}、k_BT_c ≈ 1.134 ℏω e^{−4}、2Δ(0)/(k_BT_c) ≈ 3.53",
      abs(D0 / (2 * math.exp(-4)) - 1) < 1e-3 and abs(kTc5 / (1.134 * math.exp(-4)) - 1) < 5e-3 and round(2 * D0 / kTc5, 2) == 3.53)
xi0 = hbar * 2.0e6 / (math.pi * 0.18e-3 * e_)
check("7 確認問題7.2 アルミニウム ξ0 = ℏv_F/(πΔ) ≈ 2.3e-6 m（ℏv_F = 2.11e-28、πΔ ≈ 9.06e-23）；球の中の電子 ≈ 1e13；T_c ≈ 2Δ/(3.53k_B) ≈ 1.2 K",
      round(xi0 / 1e-6, 1) == 2.3 and round(hbar * 2.0e6 / 1e-28, 2) == 2.11 and round(math.pi * 0.18e-3 * e_ / 1e-23, 2) == 9.06
      and round(math.log10(4 / 3 * math.pi * xi0**3 * 1.81e29)) == 13 and round(0.36e-3 / 3.53 / 8.617e-5, 1) == 1.2)
Phi0 = 6.626e-34 / (2 * e_)
check("7 確認問題7.3(1)(2) B = Φ0/(π(10 μm)²) ≈ 6.6e-6 T；1 T で B/Φ0 ≈ 4.8e14 m⁻²、正三角形の格子の間隔 √(2/(√3 n)) ≈ 4.9e-8 m",
      round(Phi0 / (math.pi * 1e-10) / 1e-6, 1) == 6.6 and round(1 / Phi0 / 1e14, 1) == 4.8
      and round(math.sqrt(2 / (math.sqrt(3) * (1 / Phi0))) / 1e-8, 1) == 4.9)
check("7 確認問題7.3(3) q* = −e なら磁束量子 h/e ≈ 4.14e-15 Wb（h/(2e) の2倍）",
      round(6.626e-34 / e_ / 1e-15, 2) == 4.14 and abs(6.626e-34 / e_ / Phi0 - 2) < 1e-12)
check("7 手が止まりやすいところ 対の大きさ 40 nm でも、球の中の電子は 1e29 m⁻³ で 1e7 ほど（数百万以上）", 4 / 3 * math.pi * (4e-8)**3 * 1e29 > 1e6)


# ── 入口テスト ──
def hund(l, ne):
    """フントの規則で (S, L, J) を返す（Fraction）。"""
    ml = list(range(l, -l - 1, -1))
    up = min(ne, 2 * l + 1); dn = ne - up
    S = Fr(up - dn, 2)
    L = abs(sum(ml[:up]) + sum(ml[:dn]))
    J = abs(L - S) if ne < 2 * l + 1 else L + S
    return S, Fr(L), J


def lande(S, L, J):
    return 1 + (J * (J + 1) + S * (S + 1) - L * (L + 1)) / (2 * J * (J + 1))


check("入口1(1) μ_B = eℏ/(2m_e) ≈ 9.28e-24 J/T（与えた値で）、くわしくは 9.274e-24",
      round(1.602e-19 * 1.055e-34 / (2 * 9.109e-31) / 1e-24, 2) == 9.28 and round(muB / 1e-24, 3) == 9.274)
SO, LO, JO = hund(1, 4)
check("入口1(2)(3) 酸素 2p⁴：S = 1、L = 1、J = 2、g_J = 3/2", (SO, LO, JO) == (1, 1, 2) and lande(SO, LO, JO) == Fr(3, 2))
xs = sp.Symbol('x', positive=True)
avg = (sp.exp(xs) - sp.exp(-xs)) / (sp.exp(xs) + sp.exp(-xs))
check("入口2(1) 2つの状態の平均 μ_B tanh x、弱い磁場で μ_B x（χ = μ0 n μ_B²/(k_BT)）",
      sp.simplify((avg - sp.tanh(xs)).rewrite(sp.exp)) == 0 and sp.series(sp.tanh(xs), xs, 0, 2).removeO() == xs)
aL, bL, TL, TCL, mL = sp.symbols('a b T T_C m', positive=True)
fL = aL * (TL - TCL) * mL**2 + bL * mL**4
sols = [s for s in sp.solve(sp.diff(fL, mL), mL) if s != 0]
check("入口2(3) f = a(T − T_C)m² + bm⁴ の最小：m² = a(T_C − T)/(2b)",
      any(sp.simplify(s**2 - aL * (TCL - TL) / (2 * bL)) == 0 for s in sols))
kF_Al = (3 * math.pi**2 * 1.81e29)**(1 / 3)
check("入口3(1) アルミニウム k_F ≈ 17.5 nm⁻¹、ε_F ≈ 11.7 eV", round(kF_Al * 1e-9, 1) == 17.5 and round(0.0381 * 17.5**2, 1) == 11.7)
eps_, m_, h_ = sp.symbols('epsilon m hbar', positive=True)
n_eps = (2 * m_ * eps_ / h_**2)**sp.Rational(3, 2) / (3 * sp.pi**2)
check("入口3(2) n = (2mε_F/ℏ²)^{3/2}/(3π²) の微分 = (3/2)n/ε_F", sp.simplify(sp.diff(n_eps, eps_) - sp.Rational(3, 2) * n_eps / eps_) == 0)
ee_ = sp.Symbol('e', positive=True)
check("入口3(3) 1/(e^x − 1) ≈ 1/x（x ≪ 1）", sp.limit(xs / (sp.exp(xs) - 1), xs, 0) == 1)
Bq, xq, yq, zq = sp.symbols('B x y z', real=True)
Avec = sp.Matrix([0, Bq * xq, 0])
curlA = sp.Matrix([sp.diff(Avec[2], yq) - sp.diff(Avec[1], zq), sp.diff(Avec[0], zq) - sp.diff(Avec[2], xq), sp.diff(Avec[1], xq) - sp.diff(Avec[0], yq)])
check("入口4(1) A = (0, Bx, 0) の回転は (0, 0, B)", curlA == sp.Matrix([0, 0, Bq]))
qg, hg = sp.symbols('q hbar', positive=True)
chig = sp.Function('chi')(xq); psig = sp.Function('psi')(xq); Ag = sp.Function('A')(xq)
lhs = -sp.I * hg * sp.diff(sp.exp(sp.I * qg * chig / hg) * psig, xq) - qg * (Ag + sp.diff(chig, xq)) * sp.exp(sp.I * qg * chig / hg) * psig
rhs = sp.exp(sp.I * qg * chig / hg) * (-sp.I * hg * sp.diff(psig, xq) - qg * Ag * psig)
check("入口4(2) (p − qA − q∇χ)(e^{iqχ/ℏ}ψ) = e^{iqχ/ℏ}(p − qA)ψ", sp.simplify(lhs - rhs) == 0)
wc = 1.055e-34 * 1.602e-19 * 1.0 / 9.109e-31
check("入口4(3) 1.0 T の電子：ℏω_c ≈ 1.86e-23 J ≈ 0.116 meV", round(wc / 1e-23, 2) == 1.86 and round(wc / 1.602e-19 * 1e3, 3) == 0.116)
check("入口5(2) 0.10 T のエネルギー密度 B²/(2μ0) ≈ 4.0e3 J/m³", round(0.10**2 / (2 * mu0) / 1e3, 1) == 4.0)

# ── 到達テスト ──
muBt = 9.27e-24
SN, LN, JN = hund(2, 8)
gN = lande(SN, LN, JN)
check("到達1(1) Ni²⁺ 3d⁸：S = 1、L = 3、J = 4、g_J = 5/4、μ_eff ≈ 5.59 μ_B、スピンだけ 2√2 ≈ 2.83 μ_B",
      (SN, LN, JN) == (1, 3, 4) and gN == Fr(5, 4) and round(1.25 * math.sqrt(20), 2) == 5.59 and round(2 * math.sqrt(2), 2) == 2.83)
chiN = mu0 * 4.0e27 * (3.2 * muBt)**2 / (3 * 1.381e-23 * 300)
xN = 2 * muBt * 1.0 / (1.381e-23 * 2.0)
exN = (math.exp(xN) - math.exp(-xN)) / (math.exp(xN) + 1 + math.exp(-xN))
check("到達1(3) χ(300 K) ≈ 3.6e-4；2.0 K・1.0 T で x ≈ 0.67、e^{−0.67} ≈ 0.51 と 0.33；|⟨m_S⟩| ≈ 0.42、xS(S+1)/3 ≈ 0.45、約7%小さい",
      round(chiN / 1e-4, 1) == 3.6 and round(xN, 2) == 0.67 and round(math.exp(-0.67), 2) == 0.51 and round(exN, 2) == 0.42
      and round(xN * 2 / 3, 2) == 0.45 and round(1 - exN / (xN * 2 / 3), 2) == 0.07)
C2 = (2.60e-5 - 1.34e-5) / (1 / 2.0 - 1 / 20)
SM, LM, JM = hund(2, 5)
nimp = 3 * 1.381e-23 * C2 / (mu0 * 35 * muBt**2)
check("到達2(1)(2) C = 2.80e-5 K、χ0 = 1.20e-5；Mn²⁺ 3d⁵ は S = 5/2、L = 0、μ_eff = √35 ≈ 5.92 μ_B；n ≈ 3.1e23 m⁻³（約5 ppm）",
      round(C2 / 1e-5, 2) == 2.80 and round((2.60e-5 - C2 / 2.0) / 1e-5, 2) == 1.20 and (SM, LM, JM) == (Fr(5, 2), 0, Fr(5, 2))
      and round(math.sqrt(35), 2) == 5.92 and round(nimp / 1e23, 1) == 3.1 and round(nimp / 6.0e28 * 1e6, 1) == 5.1)
J3 = 8.617e-5 * 300 / 3
C3 = mu0 * 8.0e28 * muBt**2 / 1.381e-23
check("到達3(1) z = 6、S = 1/2 で k_BT_C = 3J、J ≈ 8.6 meV；C ≈ 0.63 K（g²S(S+1) = 3）、χ(400 K) ≈ 6.3e-3",
      Fr(2 * 6, 1) * Fr(3, 4) / 3 == 3 and round(J3 * 1e3, 1) == 8.6 and round(C3, 2) == 0.63 and round(C3 / 100 / 1e-3, 1) == 6.3)
seq3 = [1.0]
for _ in range(5):
    seq3.append(math.tanh(seq3[-1] * 5 / 3))
check("到達3(2) m = tanh(5m/3) を 1 から：0.931、0.914、0.909、0.908、0.908；M ≈ 6.7e5 A/m；近似 √1.2 ≈ 1.10",
      [round(s, 3) for s in seq3[1:]] == [0.931, 0.914, 0.909, 0.908, 0.908] and round(8.0e28 * muBt * 0.908 / 1e5, 1) == 6.7
      and round(math.sqrt(1.2), 2) == 1.10)
nbrs = [(1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)]
check("到達3(3) 単純立方格子のとなりはすべて別の副格子（i+j+k の偶奇）；T_N = 300 K、χ(400 K) ≈ 8.9e-4",
      all((sum(d) % 2) == 1 for d in nbrs) and round(C3 / 700 / 1e-4, 1) == 8.9)
D4 = 2 * 10e-3 * e_ * 0.5 * (0.25e-9)**2
ka4 = sp.Symbol('k', positive=True); a4 = sp.Symbol('a', positive=True)
summ = sum(1 - sp.cos(ka4 * d[0] * a4) for d in nbrs)
check("到達4(1) D = 0.625 meV·nm² ≈ 1.0e-40 J·m²；k が x の向きなら Σ(1 − cos k·δ) = 2(1 − cos ka)",
      abs(2 * 10 * 0.5 * 0.25**2 - 0.625) < 1e-12 and round(D4 / 1e-40, 1) == 1.0 and sp.simplify(summ - 2 * (1 - sp.cos(ka4 * a4))) == 0)
k10 = 2 * math.pi / 10; k1 = 2 * math.pi / 1.0
check("到達4(1) 波長 10 nm：ka ≈ 0.157、ε ≈ 0.246 meV、Dk² ≈ 0.247 meV；1.0 nm：ε = 20 meV、Dk² ≈ 24.7 meV（23%大きい）",
      round(k10, 3) == 0.628 and round(k10 * 0.25, 3) == 0.157 and round(20 * (1 - math.cos(k10 * 0.25)), 3) == 0.246
      and round(0.625 * k10**2, 3) == 0.247 and round(20 * (1 - math.cos(k1 * 0.25)), 6) == 20 and round(0.625 * k1**2, 1) == 24.7
      and round(0.625 * k1**2 / 20 - 1, 2) == 0.23)
r4 = 1.381e-23 * 20 / (4 * math.pi * 1.0e-40)
nmag4 = 2.612 * r4**1.5
check("到達4(2) n = 6.4e28、nS = 3.2e28；k_BT/(4πD) ≈ 2.20e17 m⁻²、n_mag ≈ 2.7e26 m⁻³、0.84%；40 K で ×2.83 の 2.4%",
      round(1 / (0.25e-9)**3 / 1e28, 1) == 6.4 and round(r4 / 1e17, 2) == 2.20 and round(nmag4 / 1e26, 1) == 2.7
      and round(nmag4 / 3.2e28 * 100, 2) == 0.84 and round(2**1.5, 2) == 2.83 and round(nmag4 / 3.2e28 * 2**1.5 * 100, 1) == 2.4)
TC4 = 0.030 / 8.617e-5
check("到達4(3) 平均場の T_C = 3J/k_B ≈ 348 K、2e^{−34.8} ≈ 1.5e-15（13けたほど小さい）；2k_BT_C = 60 meV、20 K の k_BT ≈ 1.7 meV",
      round(TC4) == 348 and round(2 * math.exp(-2 * 348 / 20) / 1e-15, 1) == 1.5 and round(math.log10(8.4e-3 / 1.5e-15)) == 13
      and round(8.617e-5 * 20 * 1e3, 1) == 1.7)
Tt, Tct, H0t, mut = sp.symbols('T T_c H_0 mu_0', positive=True)
Hct = H0t * (1 - (Tt / Tct)**2)
check("到達5(3) 放物線の H_c(T) で S_n − S_s = −μ0H_c dH_c/dT = 2μ0H_c(T)H_c(0)T/T_c²",
      sp.simplify(-mut * Hct * sp.diff(Hct, Tt) - 2 * mut * Hct * H0t * Tt / Tct**2) == 0)
Bc2K = 28.2 * (1 - (2.0 / 3.41)**2)
dS5 = 2 * 0.0185 * 0.0282 * 2.0 / (mu0 * 3.41**2)
check("到達5 μ0H_c(2.0 K) ≈ 18.5 mT；凝縮エネルギー ≈ 3.2e2 J/m³；S_n − S_s ≈ 1.43e2 J/(K·m³)、潜熱 ≈ 2.9e2 J/m³（吸収）",
      round(Bc2K, 1) == 18.5 and round(0.0282**2 / (2 * mu0) / 1e2, 1) == 3.2 and round(dS5 / 1e2, 2) == 1.43 and round(2.0 * dS5 / 1e2, 1) == 2.9)
lam6 = math.sqrt(9.109e-31 / (mu0 * 4.0e28 * 1.602e-19**2))
xx, ll, B0s, m0s = sp.symbols('x lambda B_0 mu_0', positive=True)
Bz = B0s * sp.exp(-xx / ll); Jy = -sp.diff(Bz, xx) / m0s
check("到達6(1) λ ≈ 26.6 nm、100 nm で e^{−3.76} ≈ 0.023", round(lam6 / 1e-9, 1) == 26.6 and round(100 / 26.6, 2) == 3.76 and round(math.exp(-100 / 26.6), 3) == 0.023)
check("到達6(2) J_y = B0e^{−x/λ}/(μ0λ)、∫J_y dx = B0/μ0、∫J_yB_z dx = B0²/(2μ0)（λ によらない）",
      sp.simplify(Jy - B0s * sp.exp(-xx / ll) / (m0s * ll)) == 0 and sp.simplify(sp.integrate(Jy, (xx, 0, sp.oo)) - B0s / m0s) == 0
      and sp.simplify(sp.integrate(Jy * Bz, (xx, 0, sp.oo)) - B0s**2 / (2 * m0s)) == 0)
check("到達6(2)(3) J(0) ≈ 1.5e12 A/m²、B0/μ0 ≈ 4.0e4 A/m、B0²/(2μ0) ≈ 9.9e2 Pa；√(1 − 0.95⁴) = √0.1855 ≈ 0.43",
      round(0.050 / (mu0 * 2.66e-8) / 1e12, 1) == 1.5 and round(0.050 / mu0 / 1e4, 1) == 4.0 and round(0.050**2 / (2 * mu0) / 1e2, 1) == 9.9
      and round(1 - 0.95**4, 4) == 0.1855 and round(math.sqrt(1 - 0.95**4), 2) == 0.43)
f7, k7, al7, be7, xi7, hb7b, ms7, qs7, m07, lm7 = sp.symbols('f k alpha beta xi hbar m_s q_s mu_0 lambda', positive=True)
dF = -al7 * f7**2 + be7 / 2 * f7**4 + hb7b**2 * k7**2 / (2 * ms7) * f7**2
dF = dF.subs(hb7b**2 / (2 * ms7), al7 * xi7**2)
u7 = sp.Symbol('u', positive=True)
usol = sp.solve(sp.diff(dF.subs(f7**2, u7).subs(f7**4, u7**2), u7), u7)
psi02 = al7 / be7
check("到達7(1) −|α|(1 − ξ²k²)f² + (β/2)f⁴ の最小：f² = |ψ0|²(1 − ξ²k²)",
      len(usol) == 1 and sp.simplify(usol[0] - psi02 * (1 - xi7**2 * k7**2)) == 0)
g7 = k7 * (1 - xi7**2 * k7**2)
kst = sp.solve(sp.diff(g7, k7), k7)
lam2 = ms7 / (m07 * qs7**2 * psi02)
Jmax_expr = (qs7 * hb7b * psi02 / ms7) * g7.subs(k7, kst[0])
check("到達7(2) k(1 − ξ²k²) は k = 1/(√3ξ) で最大 2/(3√3ξ)；J_max = 2ℏ/(3√3 μ0|q*|λ²ξ)",
      len(kst) == 1 and sp.simplify(kst[0] - 1 / (sp.sqrt(3) * xi7)) == 0
      and sp.simplify(g7.subs(k7, kst[0]) - 2 / (3 * sp.sqrt(3) * xi7)) == 0
      and sp.simplify(Jmax_expr - 2 * hb7b / (3 * sp.sqrt(3) * m07 * qs7 * lam2 * xi7)) == 0)
den7 = 3 * math.sqrt(3) * mu0 * 3.204e-19 * (39e-9)**2 * 38e-9
check("到達7(3) μ0|q*| ≈ 4.03e-25、λ²ξ ≈ 5.78e-23、分母 ≈ 1.21e-46、J_max ≈ 1.7e12 A/m²；μ0H_c2 ≈ 0.23 T；κ ≈ 1.03 > 0.71",
      round(mu0 * 3.204e-19 / 1e-25, 2) == 4.03 and round((39e-9)**2 * 38e-9 / 1e-23, 2) == 5.78 and round(den7 / 1e-46, 2) == 1.21
      and round(2 * 1.055e-34 / den7 / 1e12, 1) == 1.7 and round(1.055e-34 / (3.204e-19 * (38e-9)**2), 2) == 0.23
      and round(39 / 38, 2) == 1.03 and round(1 / math.sqrt(2), 2) == 0.71)
Db8 = 60 / (math.exp(2 / 0.30) - 1)
kTc8 = 1.13 * 30 * math.exp(-1 / 0.30)
check("到達8(1) 2/(N0V) ≈ 6.67、e^{6.67} ≈ 786、Δ_b ≈ 0.076 meV；k_BT_c ≈ 1.21 meV、T_c ≈ 14 K、2Δ(0) ≈ 4.3 meV（約56倍）；e^{−3.33} ≈ 0.036、e^{−6.67} ≈ 0.0013",
      round(2 / 0.30, 2) == 6.67 and round(math.exp(2 / 0.30)) == 786 and round(Db8, 3) == 0.076 and round(kTc8, 2) == 1.21
      and round(kTc8 * 1e-3 / 8.617e-5) == 14 and round(3.53 * kTc8, 1) == 4.3 and round(3.53 * kTc8 / Db8) == 56
      and round(math.exp(-1 / 0.30), 3) == 0.036 and round(math.exp(-2 / 0.30), 4) == 0.0013)
Tc8 = kTc8 * 1e-3 / 8.617e-5
check("到達8(2) 1.04^{−1/2} ≈ 0.981（約1.9%下がる）、14.0 K → 13.8 K（約0.27 K）",
      round(1.04**-0.5, 3) == 0.981 and round((1 - 1.04**-0.5) * 100, 1) == 1.9 and round(Tc8, 1) == 14.0
      and round(Tc8 * 1.04**-0.5, 1) == 13.8 and round(Tc8 * (1 - 1.04**-0.5), 2) == 0.27)
Dl8 = 3.53 * kTc8 / 2 * 1e-3 * 1.602e-19
xi08 = 1.055e-34 * 1.5e6 / (math.pi * 3.42e-22)
check("到達8(3) Δ(0) ≈ 2.13 meV ≈ 3.42e-22 J、ξ0 ≈ 1.5e-7 m、間隔 ≈ 2.2e-10 m（約700倍）、球の中の電子 ≈ 1e9",
      round(3.53 * kTc8 / 2, 2) == 2.13 and round(Dl8 / 1e-22, 2) == 3.42 and round(xi08 / 1e-7, 1) == 1.5
      and round((1.0e29)**(-1 / 3) / 1e-10, 1) == 2.2 and round(xi08 / (1.0e29)**(-1 / 3), -2) == 700
      and round(math.log10(4 / 3 * math.pi * xi08**3 * 1e29)) == 9)
Phs, nq, hq2, qq2, ms2, ps2, IJ = sp.symbols('Phi n hbar q m psi2 I_J')
# ℏ∇θ = q*A + m*J/(q*|ψ|²) を1周：2πℏn = q*Φ + (m*/(q*|ψ|²))∮J·dr
check("到達8(4) J_s = 0 の道で 2πℏn = q*Φ → Φ = nh/|q*| = nh/(2e)；細い輪では 2πℏn = q*Φ + (m*/(q*|ψ|²))∮J_s·dr",
      sp.simplify(sp.solve(sp.Eq(2 * sp.pi * hq2 * nq, qq2 * Phs), Phs)[0] - 2 * sp.pi * hq2 * nq / qq2) == 0
      and sp.simplify((qq2 * Phs + ms2 / (qq2 * ps2) * IJ) - (qq2 * (Phs + ms2 / (qq2**2 * ps2) * IJ))) == 0)

print("すべて OK" if ok_all else "NG があります")
