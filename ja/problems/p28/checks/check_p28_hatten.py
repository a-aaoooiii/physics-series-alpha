#!/usr/bin/env python3
"""問題集 第28巻「放射」発展1〜5・総合1 の検算（丙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・もう一歩・図とヒントの中の数値を、解説の式をなぞらずに確かめる。
式は SymPy で、値は数値（遅延ポテンシャルの直接の計算、運動方程式の数値解、数値積分、球面波の展開の係数）で確かめる。
「≈」の値は、丸める前の値を四捨五入して比べる（関数 rd）。
使い方: python3 -B ja/problems/p28/checks/check_p28_hatten.py   （各行が OK なら合格）"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import dblquad, quad, solve_ivp
from scipy.optimize import brentq, minimize_scalar
from scipy.special import spherical_jn, spherical_yn

pi = math.pi
C = 3.00e8
ng = 0


def check(name, cond):
    global ng
    good = bool(cond)
    ng += not good
    print(("OK  " if good else "NG  ") + name)


def rd(x, s):
    """x を、文字列 s と同じ桁まで四捨五入すると s になるか（例 rd(5.053, "5.1")、rd(2.12e-9, "2.1e-9")）。"""
    t = Decimal(s)
    return Decimal(repr(float(x))).quantize(Decimal(1).scaleb(t.as_tuple().exponent), rounding=ROUND_HALF_UP) == t


def close(a, b, rel=1e-6, abs_=0.0):
    return abs(a - b) <= max(abs_, rel * abs(b))


def zero(x):
    return sp.simplify(sp.expand(x)) == 0


t, eps0, c, mu0 = sp.symbols("t epsilon_0 c mu_0", positive=True)
q, m = sp.symbols("q m", positive=True)
mu_c = 1 / (eps0 * c**2)

# ══ 発展1　自分の出した光に、引きもどされる ══════════════════════════════
X, Y, Z, d, a = sp.symbols("X Y Z d a", real=True)
qf = sp.Function("q")(t)
# 源の例1：z = ±d/2 の球（±q(t)）と、あいだの導線（電流 q'）。p = q d
R2 = lambda zz: X**2 + Y**2 + (Z - zz) ** 2
k0 = 1 / (4 * sp.pi * eps0)
phi1 = -k0 / c * (sp.diff(qf, t) - sp.diff(qf, t))
phi3 = -k0 / (6 * c**3) * sp.diff(qf, t, 3) * (R2(d / 2) - R2(-d / 2))
A1 = -mu_c / (4 * sp.pi * c) * sp.diff(qf, t, 2) * d
p3 = d * sp.diff(qf, t, 3)
check("発展1 (1) φ の1次の項は全電荷の変わる割合だけで、0", phi1 == 0)
check("発展1 (2) φ の3次の項 = r·p⃛/(12πε0c³) + g(t)（球2つの源）", zero(phi3 - Z * p3 / (12 * sp.pi * eps0 * c**3)))
E_phi = [-sp.diff(phi3, v) for v in (X, Y, Z)]
check("発展1 (2) −∇φ3 = −p⃛/(12πε0c³)、−∂A1/∂t = +p⃛/(4πε0c³)",
      zero(E_phi[2] + p3 / (12 * sp.pi * eps0 * c**3)) and E_phi[0] == 0 and zero(-sp.diff(A1, t) - p3 / (4 * sp.pi * eps0 * c**3)))
Eodd = E_phi[2] - sp.diff(A1, t)
check("発展1 (2) 合わせて E_奇 = p⃛/(6πε0c³) で、場所によらない", zero(Eodd - p3 / (6 * sp.pi * eps0 * c**3)) and sp.diff(sp.simplify(Eodd), Z) == 0)
# 源の例2：広がった分布。ρ = −∂g/∂z、J_z = ∂g/∂t（g はガウス形 × f(t)）なら連続の式を満たす
f = sp.Function("f")(t)
s_ = sp.symbols("s", positive=True)
g = f * sp.exp(-(X**2 + Y**2 + Z**2) / s_**2)
rho, Jz = -sp.diff(g, Z), sp.diff(g, t)
allspace = lambda h: sp.integrate(sp.integrate(sp.integrate(h, (X, -sp.oo, sp.oo)), (Y, -sp.oo, sp.oo)), (Z, -sp.oo, sp.oo))
pz = allspace(Z * rho)
check("発展1 (2) 広がった分布でも ∫J dV = ṗ（連続の式も満たす）", zero(sp.diff(rho, t) + sp.diff(Jz, Z)) and zero(allspace(Jz) - sp.diff(pz, t)))
Zp = sp.symbols("Z_p", real=True)
Rint = allspace(rho * ((sp.Symbol("x0") - X) ** 2 + (sp.Symbol("y0") - Y) ** 2 + (Zp - Z) ** 2))
check("発展1 (2) ∫ρR² dV' = r²Q − 2r·p + （r によらない項）（広がった分布）", zero(sp.diff(Rint, Zp) + 2 * pz) and zero(sp.diff(Rint, sp.Symbol("x0"))))
check("発展1 (2) R² = r² − 2r·r' + r'²、R の3次の係数は −1/6", zero(sp.series(sp.exp(-a), a, 0, 4).removeO().coeff(a, 3) + sp.Rational(1, 6)))
# (3) 仕事率の平均
T = sp.symbols("T", real=True)
av = lambda h: sp.integrate(h, (T, 0, 2 * sp.pi)) / (2 * sp.pi)
pt = sp.cos(T) + sp.Rational(1, 3) * sp.sin(2 * T) + sp.Rational(1, 5) * sp.cos(3 * T + 1)
check("発展1 (3) 周期運動なら <ṗ p⃛> = −<p̈²>（正弦波でなくても）", zero(av(sp.diff(pt, T) * sp.diff(pt, T, 3)) + av(sp.diff(pt, T, 2) ** 2)))
check("発展1 (3) 1/(ε0c³) = μ0/c なので、平均の仕事率は −μ0<p̈²>/(6πc)", zero(1 / (eps0 * c**3) - mu_c / c))
tau = q**2 / (6 * sp.pi * eps0 * m * c**3)
check("発展1 (3) 粒子が受ける力 q·qȧ/(6πε0c³) = mτȧ", zero(q * q / (6 * sp.pi * eps0 * c**3) - m * tau))
# 独立な確かめ：遅延ポテンシャルをそのまま使い、短いアンテナの電流が自分の場からされる仕事を数値で出す（位相のそろう分 sin(kR)/R だけが平均に残る）
kd = 0.05
i1 = dblquad(lambda y, z: math.sin(abs(y - z)) / abs(y - z) if abs(y - z) > 1e-12 else 1.0, 0, kd, 0, kd)[0]
Psrc = (i1 - 2 * (1 - math.sin(kd) / kd)) / (8 * pi)
check(f"発展1 (3) 展開しない遅延ポテンシャルから出した仕事率の平均も、放射電力に等しい（比 {Psrc / (kd**2 / (12 * pi)):.5f}）", close(Psrc, kd**2 / (12 * pi), 1e-3))
# 偶数次の項は、1周期で合わせて仕事をしない（でたらめな位置の5つの電荷と、周期的に変わる電荷の量）
rng = np.random.default_rng(28)
pos = rng.normal(size=(5, 3))
K = np.linalg.norm(pos[:, None] - pos[None], axis=2)
om = np.arange(1, 4)
co = rng.normal(size=(5, 3)) + 1j * rng.normal(size=(5, 3))


def even_work(n):  # <Σ ρ̇_i K_ij^(n−1) ∂_t^n ρ_j>（ρ = Re Σ c e^{−iωt}）
    Kn = K ** (n - 1)
    d1, dn = co * (-1j * om), co * (-1j * om) ** n
    return 0.5 * np.real(np.einsum("ik,ij,jk->", d1, Kn, dn.conj())), np.abs(d1).max() * np.abs(dn).max() * Kn.max()


check("発展1 (3) φ の偶数次（2次・4次）の項の仕事は、1周期の平均で0。3次は0でない",
      all(abs(even_work(n)[0]) < 1e-12 * even_work(n)[1] for n in (2, 4)) and abs(even_work(3)[0]) > 1e-6 * even_work(3)[1])
mu = 4e-7 * pi
w10 = 2 * pi * 1e7
E10 = mu * w10**2 * 1.0 / (6 * pi * C)
Rr10 = 2 * pi / 3 * mu * C * (0.50 / 30) ** 2
check(f"発展1 確かめ E_奇 の振れ幅 0.88 V/m（{E10:.4f}）、仕事率 0.44 W、放射抵抗 0.22 Ω、放射電力 0.44 W",
      rd(E10, "0.88") and rd(0.5 * E10 * 0.50 * 2.0, "0.44") and rd(Rr10, "0.22") and rd(0.5 * Rr10 * 4, "0.44") and close(0.50 * E10, Rr10 * 2.0, 1e-9)
      and rd(0.5 * 0.88 * 0.50 * 2.0, "0.44") and rd(0.5 * 0.22 * 4, "0.44"))
check("発展1 誤り1 A1 だけなら電場は 1/(4π)：1.5倍", sp.Rational(1, 4) / sp.Rational(1, 6) == sp.Rational(3, 2))
check("発展1 誤り2 符号を落とすと 1/12 + 1/4 = 1/3（1/(3πε0c³)）で2倍", sp.Rational(1, 12) + sp.Rational(1, 4) == sp.Rational(1, 3) and sp.Rational(1, 3) / sp.Rational(1, 6) == 2)
check("発展1 誤り3 <ṗ p̈> = 0", zero(av(sp.diff(pt, T) * sp.diff(pt, T, 2))))
check("発展1 もう一歩 N 個そろうと、電力 N²・エネルギー N で、弱まる速さは N 倍", all(n**2 / n == n for n in (2, 10)))

# ══ 発展2　2本のアンテナの向きと電力 ════════════════════════════════
F = lambda x: 1.5 * (math.sin(x) / x + math.cos(x) / x**2 - math.sin(x) / x**3)
mult = lambda nx, kD, de: 2 * (1 + math.cos(kD * nx - de))


def direct_mult(n, kD, de):
    """2つの双極子の放射場を、遠くの点までの本当の距離を使って足し、時間で平均した強さの比を出す（k = 1）。"""
    r = 1e7
    P = r * np.array(n)
    ts = np.linspace(0, 2 * pi, 64, endpoint=False)
    dA, dB = np.linalg.norm(P - [-kD / 2, 0, 0]), np.linalg.norm(P - [kD / 2, 0, 0])
    e = np.cos(ts - (dA - r)) + np.cos(ts - (dB - r) - de)
    return np.mean(e**2) / 0.5


vs = [np.array([math.cos(b) * math.cos(a_), math.cos(b) * math.sin(a_), math.sin(b)]) for a_, b in ((0.3, 0.2), (2.0, -0.7), (4.5, 0.9))]
check("発展2 (1) 倍率 2[1 + cos(kDn_x − δ)]（距離から直接足した値と比べる）", all(close(direct_mult(v, kD, de), mult(v[0], kD, de), 1e-5, 1e-6) for v in vs for kD, de in ((1.3, 0.4), (pi / 2, pi / 2), (7.0, 5.0))))
best = None
for kD in np.arange(0.005, 2.0, 0.005) * pi:
    for de in np.arange(0, 2, 0.005) * pi:
        if abs(mult(1, kD, de) - 4) < 1e-9 and abs(mult(-1, kD, de)) < 1e-9:
            best = best or (kD, de)
check("発展2 (1) +x で4倍、−x で0になる最小の間隔は kD = π/2（D = λ/4）、δ = π/2（総当たり）", best is not None and close(best[0], pi / 2) and close(best[1], pi / 2))
tab = {0: "4.00", 60: "3.41", 90: "2.00", 120: "0.59", 180: "0.00"}
check("発展2 (1) 表の値 4、3.41、2、0.59、0（図の 3.4 も）", all(rd(mult(math.cos(math.radians(k)), pi / 2, pi / 2) + 1e-12, v) for k, v in tab.items()) and rd(mult(0.5, pi / 2, pi / 2), "3.4"))


def Ptot(kD, de, w=lambda u, ps: 1 - (1 - u * u) * math.sin(ps) ** 2, norm=8 * pi / 3):
    """2本の全電力 ÷ P1（極軸は x 軸。重み w は1本の分布）。"""
    return dblquad(lambda ps, u: w(u, ps) * mult(u, kD, de), -1, 1, 0, 2 * pi, epsabs=1e-9)[0] / norm


def Ptot_z(kD, de):
    """同じ量を、z 軸を極軸にして積分する。"""
    return dblquad(lambda ph, th: math.sin(th) ** 3 * mult(math.sin(th) * math.cos(ph), kD, de), 0, pi, 0, 2 * pi, epsabs=1e-9)[0] / (8 * pi / 3)


check("発展2 (2) P = 2P1[1 + F(kD)cosδ]（極軸を z 軸にした数値積分と一致）", all(close(Ptot_z(k, de), 2 * (1 + F(k) * math.cos(de)), 1e-6) for k, de in ((0.7, 0.0), (pi, 0.0), (5.0, 1.1), (pi / 2, pi / 2))))
x, u = sp.symbols("x u", positive=True)
Fs = sp.Rational(3, 2) * (sp.sin(x) / x + sp.cos(x) / x**2 - sp.sin(x) / x**3)
check("発展2 (2) (3/8)∫(1+u²)cos(xu)du = F、∫u sin(xu)du = −2cosx/x + 2sinx/x²、∫(1+u²)du = 8/3",
      zero(sp.Rational(3, 8) * sp.integrate((1 + u**2) * sp.cos(x * u), (u, -1, 1)) - Fs) and zero(sp.integrate(u * sp.sin(x * u), (u, -1, 1)) + 2 * sp.cos(x) / x - 2 * sp.sin(x) / x**2) and sp.integrate(1 + u**2, (u, -1, 1)) == sp.Rational(8, 3))
check("発展2 (2) ψ の積分 π(1+u²)", close(quad(lambda ps: 1 - (1 - 0.36) * math.sin(ps) ** 2, 0, 2 * pi)[0], pi * 1.36))
check("発展2 (3) F(0) = 1（4P1、2倍）、F(∞) = 0（2P1、1倍）", sp.limit(Fs, x, 0) == 1 and sp.limit(Fs, x, sp.oo) == 0)
check(f"発展2 (3) F(π) = −3/(2π²) ≈ −0.152、P ≈ 1.70P1、放射抵抗 0.85 倍、1 + F = 0.848", close(F(pi), -3 / (2 * pi**2)) and rd(F(pi), "-0.152") and rd(2 * (1 + F(pi)), "1.70") and rd(1 + F(pi), "0.85") and rd(1 + F(pi), "0.848"))
check("発展2 (3) (1) の組は全体で 2P1", close(Ptot(pi / 2, pi / 2), 2.0, 1e-7))
check("発展2 (3) δ = 90° なら、反対向きの倍率の和はいつも4（3.41 + 0.59 など）", all(close(mult(nx, k, pi / 2) + mult(-nx, k, pi / 2), 4) for nx in (0.1, 0.5, 1) for k in (0.3, pi / 2, 4)) and close(3.41 + 0.59, 4))
check("発展2 確かめ F ≈ 1 − x²/5、逆位相は P → 0", zero(sp.series(Fs, x, 0, 3).removeO() - (1 - x**2 / 5)) and abs(2 * (1 - F(1e-2))) < 1e-4)
check("発展2 確かめ D = λ/2 の同位相で ±x は0、±y は4", abs(mult(1, pi, 0)) < 1e-12 and mult(0, pi, 0) == 4)


def mutual(kD, de):
    """B の電源が、A の電場に逆らってする仕事 ÷ P1（A の電場は、近くの項もすべて残した式）。e^{−iωt} の約束。"""
    E = -(1 / kD**3 - 1j / kD**2 - 1 / kD) * np.exp(1j * kD)  # p_A = 1、4πε0 = k = 1
    IB = -1j * np.exp(1j * de)
    return -0.5 * np.real(E * np.conj(IB)) * 3  # P1 = 1/3 × … を1にそろえる


check("発展2 (3) 同位相なら、もう1本の電場に逆らう仕事は P1 の F(kD) 倍（kD = 0.5, π/2, π）。λ/2 では負（助ける）", all(close(mutual(k, 0), F(k), 1e-9) for k in (0.5, pi / 2, pi)) and mutual(pi, 0) < 0 < mutual(0.5, 0))
PB, PA = 1 + mutual(pi / 2, pi / 2), 1 + mutual(pi / 2, -pi / 2)
check(f"発展2 もう一歩 (1) の組では B の電源 1.61P1、A の電源 0.39P1、合計 2P1（{PB:.3f}, {PA:.3f}）", rd(PB, "1.61") and rd(PA, "0.39") and close(PA + PB, 2))
check("発展2 誤り2 sin²θ を忘れると F = sinx/x で、D = λ/2 の同位相が 2P1", close(Ptot(1.7, 0, lambda u, ps: 1.0, 4 * pi), 2 * (1 + math.sin(1.7) / 1.7), 1e-6) and close(Ptot(pi, 0, lambda u, ps: 1.0, 4 * pi), 2, 1e-6))
check("発展2 誤り3 B を 90° 進めると +x が0、−x が4倍", abs(mult(1, pi / 2, -pi / 2)) < 1e-12 and close(mult(-1, pi / 2, -pi / 2), 4))

# ══ 発展3　金属の小さな球が散らす電波 ════════════════════════════════
E0s, B0s, asph, th, be = sp.symbols("E_0 B_0 a_s theta beta", positive=True)
mm = sp.symbols("m_m", real=True)
r3, r3p = sp.symbols("r r_p", positive=True)
# 磁気双極子の磁場の法線成分を A = (μ0/4π) m sinβ/r² φ̂ の回転から出す
Aphi = mu_c / (4 * sp.pi) * mm * sp.sin(be) / r3**2
Br = sp.simplify(sp.diff(sp.sin(be) * Aphi, be) / (r3 * sp.sin(be)))
msol = sp.solve(sp.Eq((B0s * sp.cos(be) + Br).subs(r3, asph), 0), mm)[0]
check("発展3 (1) 磁気双極子 m = −2πa³B0/μ0（磁場と逆向き、β によらない）", zero(msol + 2 * sp.pi * asph**3 * B0s / mu_c))
p0s = 4 * sp.pi * eps0 * asph**3 * E0s
check("発展3 (1) m0/c = p0/2（m0 = 2πa³E0/(μ0c)）", zero(-msol.subs(B0s, E0s / c) / c - p0s / 2) and zero(2 * sp.pi * asph**3 * E0s / (mu_c * c) / c - p0s / 2))
n = sp.Matrix([sp.sin(th), 0, sp.cos(th)])
exv, eyv, ezv = sp.Matrix([1, 0, 0]), sp.Matrix([0, 1, 0]), sp.Matrix([0, 0, 1])
thh = sp.Matrix([sp.cos(th), 0, -sp.sin(th)])


def scat(pol, sign=-1):  # E ∝ p − n(n·p) − n×m/c、m/c = sign·(1/2)(z × pol)
    mv = sign * ezv.cross(pol) / 2
    return sp.simplify(pol - n * n.dot(pol) - n.cross(mv))


fpar = sp.simplify(scat(exv).dot(thh))
fper = sp.simplify(scat(eyv).dot(eyv))
check("発展3 (2) 面の中 (cosθ − 1/2)θ̂、垂直 (1 − cosθ/2)e_y", zero(fpar - (sp.cos(th) - sp.Rational(1, 2))) and zero(fper - (1 - sp.cos(th) / 2)) and all(zero(v) for v in scat(exv) - fpar * thh) and all(zero(v) for v in scat(eyv) - fper * eyv))
ds = (fpar**2 + fper**2) / 2
check("発展3 (2) でたらめな偏光 (5/8)(1 + cos²θ) − cosθ", zero(ds - (sp.Rational(5, 8) * (1 + sp.cos(th) ** 2) - sp.cos(th))))
check("発展3 (2) 係数 μ0ω²p0/(4πE0) = k²a³", zero(mu_c * sp.Symbol("w") ** 2 * p0s / (4 * sp.pi * E0s) - (sp.Symbol("w") / c) ** 2 * asph**3))
dsn = sp.lambdify(th, ds)
check("発展3 (3) 前 1/4、うしろ 9/4、9倍、θ = 60° で面の中が0", close(dsn(0), 0.25) and close(dsn(pi), 2.25) and close(dsn(pi) / dsn(0), 9) and fpar.subs(th, sp.pi / 3) == 0)
sig = lambda fn: 2 * pi * quad(lambda y: fn(y) * math.sin(y), 0, pi)[0]
check("発展3 (3) σ = (10π/3)k⁴a⁶、電気 8π/3、磁気 2π/3、干渉の項の合計は0", close(sig(dsn), 10 * pi / 3) and close(sig(lambda y: (1 + math.cos(y) ** 2) / 2), 8 * pi / 3) and close(sig(lambda y: (1 + math.cos(y) ** 2) / 8), 2 * pi / 3) and abs(sig(lambda y: -math.cos(y))) < 1e-12)


# 独立な確かめ：完全導体の球による平面波の散乱の、厳密な級数（球面波の展開）で ka = 0.03
def pec(xk, y, nmax=4):
    S1 = S2 = 0
    p_1, p_0 = 0.0, 1.0
    for k in range(1, nmax + 1):
        h = lambda z, der=False: spherical_jn(k, z, der) + 1j * spherical_yn(k, z, der)
        an = (spherical_jn(k, xk) + xk * spherical_jn(k, xk, True)) / (h(xk) + xk * h(xk, True))
        bn = spherical_jn(k, xk) / h(xk)
        mu_ = math.cos(y)
        ta = k * mu_ * p_0 - (k + 1) * p_1
        w = (2 * k + 1) / (k * (k + 1))
        S1 += w * (an * p_0 + bn * ta)
        S2 += w * (an * ta + bn * p_0)
        p_1, p_0 = p_0, ((2 * k + 1) * mu_ * p_0 - (k + 1) * p_1) / k
    return abs(S1) ** 2 / xk**6, abs(S2) ** 2 / xk**6


vals = [(pec(0.03, y), ((1 - math.cos(y) / 2) ** 2, (math.cos(y) - 0.5) ** 2)) for y in (0.0, 0.7, 1.6, 2.5, pi)]
check("発展3 完全導体の球の厳密な級数（ka = 0.03）とも一致（前とうしろ、2つの偏光）", all(abs(v[0][i] - v[1][i]) < 0.01 for v in vals for i in (0, 1)))
check("発展3 問題文 1.0 GHz の波長 0.30 m、銅（5.96×10⁷ S/m）の表皮の深さ 約 2 μm", rd(C / 1e9, "0.30") and rd(math.sqrt(2 / (2 * pi * 1e9 * mu * 5.96e7)) * 1e6, "2"))
ka = 2 * pi * 0.010 / 0.30
check(f"発展3 確かめ ka = 0.21、σ/(πa²) = (10/3)(ka)⁴ = 0.0064（1% より小さい）、振動数2倍で16倍", rd(ka, "0.21") and rd(10 / 3 * ka**4, "0.0064") and 2**4 == 16 and rd(10 / 3 * (2 * ka) ** 4, "0.10"))
fw = [sp.simplify(scat(exv, 1).dot(thh)), sp.simplify(scat(eyv, 1).dot(eyv))]
dw = sp.lambdify(th, (fw[0] ** 2 + fw[1] ** 2) / 2)
check("発展3 誤り1 符号を逆にすると、前がうしろの9倍、120° で直線偏光、σ は同じ。法線成分は 2B0cosβ", close(dw(0) / dw(pi), 9) and zero(fw[0].subs(th, 2 * sp.pi / 3)) and close(sig(dw), 10 * pi / 3) and zero((B0s * sp.cos(be) + Br.subs(r3, asph)).subs(mm, -msol) - 2 * B0s * sp.cos(be)))
check("発展3 誤り2 強さで足すと (5/8)(1+cos²θ)：前とうしろが同じ、σ は同じ", close(sig(lambda y: 0.625 * (1 + math.cos(y) ** 2)), 10 * pi / 3) and min(math.cos(y) ** 2 / 2 + 1 / 8 for y in np.linspace(0, pi, 181)) > 0.1)
check("発展3 誤り3 磁気を無視すると σ は 8 割", close((8 / 3) / (10 / 3), 0.8))

# ══ 発展4　楕円軌道は、光を出しながらどう変わるか ════════════════════════
ep, ka_, L_, ts, ph = sp.symbols("varepsilon kappa L tau varphi", positive=True)
ell = L_**2 / (m * ka_)
rr = ell / (1 + ep * sp.cos(ph))
dtdph = m * rr**2 / L_
dE = sp.simplify(sp.integrate(sp.expand(sp.simplify(-m * ts * (ka_ / (m * rr**2)) ** 2 * dtdph)), (ph, 0, 2 * sp.pi)))
dL = sp.simplify(sp.integrate(sp.expand(sp.simplify(-ts * ka_ * L_ / (m * rr**3) * dtdph)), (ph, 0, 2 * sp.pi)))
check("発展4 (1) ΔE = −(2πτκ²/(Lℓ²))(1 + ε²/2)、ΔL = −2πτκ/ℓ", zero(dE + 2 * sp.pi * ts * ka_**2 / (L_ * ell**2) * (1 + ep**2 / 2)) and zero(dL + 2 * sp.pi * ts * ka_ / ell))
En = -m * ka_**2 * (1 - ep**2) / (2 * L_**2)
t1 = 2 / (m * ka_**2) * L_**2 * dE
t2 = 2 / (m * ka_**2) * 2 * En * L_ * dL
check("発展4 (2) 第1項 (2+ε²)ΔL/L、第2項 2(ε²−1)ΔL/L、合わせて 3ε²ΔL/L", zero(t1 - (2 + ep**2) * dL / L_) and zero(t2 - 2 * (ep**2 - 1) * dL / L_) and zero(t1 + t2 - 3 * ep**2 * dL / L_))
check("発展4 (2) ΔE = (κ/(Lℓ))(1 + ε²/2)ΔL", zero(dE - ka_ / (L_ * ell) * (1 + ep**2 / 2) * dL))
check("発展4 (2) ε = 0.50、ℓ が 1/16 で 0.0625 ≈ 0.063", close(0.5 * (1 / 16) ** 0.75, 0.0625) and rd(0.0625, "0.063"))


def run(tq, y0, t1_, drag=0.0):  # κ = m = 1。反作用は τ d/dt(−r/r³)
    def rhs(_, y):
        rv, v = y[:2], y[2:]
        R = math.hypot(*rv)
        return np.concatenate([v, -rv / R**3 + tq * (-v / R**3 + 3 * rv * (rv @ v) / R**5) - drag * v])

    so = solve_ivp(rhs, (0, t1_), y0, rtol=1e-10, atol=1e-12, method="DOP853")
    return so.y[:, -1]


def elem(y):
    Lz = y[0] * y[3] - y[1] * y[2]
    e2 = 1 + 2 * (0.5 * y[2:] @ y[2:] - 1 / math.hypot(*y[:2])) * Lz**2
    return math.sqrt(max(0.0, e2)), Lz


y0 = np.array([1.0, 0, 0, math.sqrt(1.5)])  # 近点から、ε = 0.5
e0, L0 = elem(y0)
e1, L1 = elem(run(4e-4, y0, 1000))
check(f"発展4 (2) 運動方程式を直接解いても ln(ε比)/ln(L比) = 1.5（{math.log(e1 / e0) / math.log(L1 / L0):.3f}）、丸くなる", close(e0, 0.5) and L1 < 0.95 * L0 and e1 < e0 and close(math.log(e1 / e0) / math.log(L1 / L0), 1.5, 0.01))
Tper = 2 * pi * (1 / 0.5) ** 1.5  # 長半径 a = r_min/(1−ε) = 2
tq = 1e-6
ye = run(tq, y0, Tper)
l0 = L0**2
check("発展4 (1) 1周の数値解でも ΔL、ΔE が式と一致", close(elem(ye)[1] - L0, -2 * pi * tq / l0, 2e-3) and close((0.5 * ye[2:] @ ye[2:] - 1 / math.hypot(*ye[:2])) + 0.25, -(2 * pi * tq / (L0 * l0**2)) * 1.125, 2e-3))
check("発展4 (3) 近点と遠点の力 ∝ 1/r⁴：ε = 0.50 で距離3倍、81倍", close(1.5 / 0.5, 3) and close(3.0**4, 81))
rmin, rmax = lambda l, e: l / (1 + e), lambda l, e: l / (1 - e)
e16 = 0.0625
check("発展4 (3) 遠点のほうが速く縮む（はじめも、1/16 になるまでも）", (rmax(1, .5) / rmax(1 / 16, e16)) > (rmin(1, .5) / rmin(1 / 16, e16)) and (rmax(.99, .5 * .99**.75) / rmax(1, .5)) < (rmin(.99, .5 * .99**.75) / rmin(1, .5)) < 1)
wB = math.sqrt(2.82e-15 * C**2 / 5.3e-11**3)
check(f"発展4 確かめ 半径 5.3×10⁻¹¹ m の円で ω = 4.1×10¹⁶ rad/s、1周で |ΔL|/L = 2πωτ = 1.6×10⁻⁶", rd(wB, "4.1e16") and rd(2 * pi * wB * 6.27e-24, "1.6e-6"))
w_, l_ = sp.symbols("omega ell", positive=True)
check("発展4 確かめ 円では ΔE/ΔL = κ/(Lℓ) = ω（κ = mω²ℓ³、L = mωℓ²）", zero((m * w_**2 * l_**3) / (m * w_ * l_**2 * l_) - w_) and zero((dE / dL).subs(ep, 0) - ka_ / (L_ * ell)))
check("発展4 確かめ 円のエネルギー E = −mκ²/(2L²) を L で微分すると κ/(Lℓ)", zero(sp.diff(-m * ka_**2 / (2 * L_**2), L_) - ka_ / (L_ * ell)) and zero(En.subs(ep, 0) + m * ka_**2 / (2 * L_**2)))
drL = sp.diff(L_**2 / (m * ka_), L_) * (dL * sp.sqrt(ka_ / (m * ell**3)) / (2 * sp.pi))
check("発展4 確かめ 円の dℓ/dt は、本編の −(4/3)r_e²c/r² と同じ（τ = 2r_e/3c、κ/m = r_e c²）", zero(sp.simplify(drL.subs(ts, 2 * sp.Symbol("re", positive=True) / (3 * c)).subs(ka_, m * sp.Symbol("re", positive=True) * c**2) + sp.Rational(4, 3) * sp.Symbol("re", positive=True) ** 2 * c / (L_**2 / (m * m * sp.Symbol("re", positive=True) * c**2)) ** 2)))
check("発展4 誤り1 ΔL = 0 とすると、円（ε = 0）で Δ(ε²) < 0", sp.simplify(t1.subs(ep, 0) / (2 * dL / L_)) == 1 and sp.simplify(dL * L_).could_extract_minus_sign())
yd = run(0.0, y0, 40 * Tper, drag=1e-3)
yb = run(0.0, y0, 40 * Tper, drag=2e-4)
check(f"発展4 誤り2 摩擦 −βv だと ε は変わらない（L が {elem(yb)[1] / L0:.3f} 倍でも ε = {elem(yb)[0]:.4f}）", elem(yb)[1] < 0.93 * L0 and close(elem(yb)[0], 0.5, 3e-3))
ang = (1 + 3 * 0.25 + 3 * 0.5**4 / 8) / ((1 - 0.25) ** 1.5 * (1 + 0.125))
num = quad(lambda y: (1 + 0.5 * math.cos(y)) ** 4, 0, 2 * pi)[0] / (2 * pi) / (0.75**1.5 * 1.125)
check(f"発展4 誤り3 角で平均すると、ε = 0.50 で約 2.4 倍（{ang:.3f}）", rd(ang, "2.4") and close(ang, num))
tr = lambda e_: quad(lambda s: 3 * s * s / (1 - e_**2 * s**1.5) ** 1.5, 0, 1)[0]
check(f"発展4 もう一歩 つぶれる時間は、同じ ℓ の円の 1.01 倍（0.10）、1.3 倍（0.50）（{tr(0.1):.4f}, {tr(0.5):.4f}）", rd(tr(0.1), "1.01") and rd(tr(0.5), "1.3"))
l1 = elem(run(1e-5, y0, 5 * Tper))[1] ** 2
check("発展4 もう一歩 dℓ/dt は円の (1 − ε²)^(3/2) 倍（数値解）", close((l1 - l0) / (5 * Tper), -2 * 1e-5 / l0**2 * 0.75**1.5, 5e-3))

# ══ 発展5　回る電荷の電波は、正弦波からどうずれるか ══════════════════════
wt, B5 = sp.symbols("wt beta", real=True)
tr5 = wt + B5 * sp.cos(wt)
Ay5 = sp.cos(tr5) / (1 + B5 * sp.sin(tr5))
check("発展5 (2) A_y ∝ cosωt' − (v/c)sin2ωt'、E_y ∝ sinωt' + (2v/c)cos2ωt'", zero(sp.series(Ay5, B5, 0, 2).removeO() - (sp.cos(wt) - B5 * sp.sin(2 * wt))) and zero(-sp.diff(sp.cos(wt) - B5 * sp.sin(2 * wt), wt) - sp.sin(wt) - 2 * B5 * sp.cos(2 * wt)))
part1 = sp.series(sp.cos(tr5), B5, 0, 2).removeO().coeff(B5, 1)
part2 = sp.cos(wt) * sp.series(1 / (1 + B5 * sp.sin(wt)), B5, 0, 2).removeO().coeff(B5, 1)
check("発展5 (2) ゆれからの分と係数からの分は、どちらも −sinωt'cosωt'（半分ずつ）", zero(part1 + sp.sin(wt) * sp.cos(wt)) and zero(part2 - part1))
check("発展5 (2) 双極子放射 −μ0p̈_y/(4πr) = μ0qvω sinωt'/(4πr)", zero(-sp.diff(sp.sin(wt), wt, 2) - sp.sin(wt)))
bv = 0.10


def lw_A(tt, r, b=1.0, w=bv, cc=1.0, axis="x"):
    """リエナール-ヴィーヒェルトポテンシャルを、遠くの近似をせずに計算する（μ0q/4π = 1、c = 1、b = 1、ω = v）。r をかけて返す。"""
    P = np.array([r, 0, 0]) if axis == "x" else np.array([0, 0, r])
    pos_ = lambda s: np.array([b * math.cos(w * s), b * math.sin(w * s), 0.0])
    g_ = lambda s: cc * (tt - s) - np.linalg.norm(P - pos_(s))
    s = brentq(g_, tt - (r + 2 * b) / cc, tt - (r - 2 * b) / cc, xtol=1e-12, rtol=1e-15)
    R = P - pos_(s)
    v = b * w * np.array([-math.sin(w * s), math.cos(w * s), 0.0])
    return r * v / (np.linalg.norm(R) - R @ v / cc)


rf = 1e5
N = 256
tp = np.arange(N) / N * 2 * pi / bv  # t' の1周期
Ax = np.array([lw_A(s + rf, rf) for s in tp])
Fc = np.fft.rfft(Ax[:, 1]) / N
Ef = [abs(k * Fc[k]) for k in range(4)]
check(f"発展5 近似しないポテンシャルから：2倍の波の振れ幅の比 0.20（{Ef[2] / Ef[1]:.4f}）、強度 0.040（4%）", close(Ef[2] / Ef[1], 0.20, 0.02) and rd((2 * bv) ** 2, "0.040") and close((Ef[2] / Ef[1]) ** 2, 0.04, 0.03))
ks = np.fft.rfftfreq(N, 1 / N)
Ey = np.fft.irfft(-1j * ks * np.fft.rfft(Ax[:, 1]), N) / bv  # −dA/d(ωt') ÷ v
ap = lambda y: math.sin(y) + 0.2 * math.cos(2 * y)
check("発展5 (2)(3) 波形 sin + 0.20cos2 と、近似しない電場の差は (v/c)² の数倍まで", max(abs(Ey[i] - ap(2 * pi * i / N)) for i in range(N)) < 0.05)
check("発展5 (3) 0°, 90°, 180°, 270° で 0.2, 0.8, 0.2, −1.2", all(close(ap(math.radians(k)), v, 1e-9) for k, v in ((0, 0.2), (90, 0.8), (180, 0.2), (270, -1.2))))
mn = minimize_scalar(ap, bounds=(pi, 2 * pi), method="bounded")
mx = minimize_scalar(lambda y: -ap(y), bounds=(0, pi), method="bounded")
z1, z2 = brentq(ap, pi, 1.5 * pi), brentq(ap, 1.5 * pi, 2 * pi)
check("発展5 (3) 谷は 270° で最も深く 1.2、山は 0.8（図の幅：谷はせまく、山は広い）", close(math.degrees(mn.x), 270, 1e-4) and close(-mn.fun, 1.2, 1e-6) and close(-mx.fun, 0.8, 1e-6) and (z2 - z1) < pi < 2 * pi - (z2 - z1))
check("発展5 (3) 270° で電荷は (0, −b)、速度は +x の向き（P へ近づく）、90° で (0, b)、−x の向き", close(math.sin(1.5 * pi), -1) and -math.sin(1.5 * pi) > 0 and -math.sin(pi / 2) < 0)
i270, i90 = 3 * N // 4, N // 4
check(f"発展5 確かめ 正確な値 1/(1−v/c)² = 1.23、1/1.21 = 0.83（近似しない電場 {-Ey[i270]:.4f}, {Ey[i90]:.4f}）、差は 0.03 くらい",
      rd(1 / 0.81, "1.23") and rd(1 / 1.1**2, "0.83") and close(-Ey[i270], 1 / 0.81, 1e-3) and close(Ey[i90], 1 / 1.21, 1e-3) and rd(1 / 0.81 - 1.2, "0.03") and rd(1 / 1.21 - 0.8, "0.03"))
Azx = np.array([lw_A(s + rf, rf, axis="z") for s in tp])
Fz = np.abs(np.fft.rfft(Azx[:, 1]))
check("発展5 (3) z 軸の上では2倍の波が現れない（近似しない計算）", Fz[2] / Fz[1] < 1e-4)
one = sp.series(sp.cos(wt) / (1 + B5 * sp.sin(wt)), B5, 0, 2).removeO()
E1 = sp.expand(-sp.diff(one, wt))
check("発展5 誤り1 係数だけなら 2倍の波は v/c（0.10、強度 1%）、最も強い値は 1.1。ゆれだけでも同じ", zero(E1 - sp.sin(wt) - B5 * sp.cos(2 * wt)) and zero(-sp.diff(sp.cos(wt) - B5 * sp.sin(wt) * sp.cos(wt), wt) - sp.sin(wt) - B5 * sp.cos(2 * wt)) and close(1 + 0.1, 1.1) and close(0.1**2, 0.01))
s5 = sp.symbols("s5", real=True)
bad = sp.series((-sp.diff(sp.cos(s5) / (1 + B5 * sp.sin(s5)), s5)).subs(s5, tr5), B5, 0, 2).removeO()
check("発展5 誤り2 t_r で微分すると、一定の値 v/(2c) と、2倍の波 3v/(2c)", zero(bad - (sp.sin(wt) + B5 / 2 + sp.Rational(3, 2) * B5 * sp.cos(2 * wt))))
Bf = 0.9


def exactE(b_):
    ss = np.linspace(0, 2 * pi, 4001)
    x_ = ss - b_ * np.cos(ss)
    A = np.cos(ss) / (1 + b_ * np.sin(ss))
    xx = np.linspace(x_[0], x_[0] + 2 * pi, 4096, endpoint=False)
    fc = np.abs(np.fft.rfft(np.interp(xx, x_, A)))
    return fc[1:8] * np.arange(1, 8)


check("発展5 もう一歩 v = 0.90c では、3倍・4倍の波も強い（もとの波より大きい）", exactE(Bf)[2] > exactE(Bf)[0] and exactE(Bf)[3] > exactE(Bf)[0] and exactE(0.1)[2] < 0.1 * exactE(0.1)[0])

# ══ 総合1　アンテナからアンテナへ、アンテナから原子へ ═══════════════════════
f1, d1, I1, r1, Z0, tau_e = 60e6, 0.40, 2.0, 1.5e3, 377.0, 6.27e-24
lam, w1 = C / f1, 2 * pi * f1
muq = Z0 / C
check("総合1 (1) λ = 5.0 m、遅れ 5.0×10⁻⁶ s、周期 1.7×10⁻⁸ s の300倍", rd(lam, "5.0") and rd(r1 / C, "5.0e-6") and rd(1 / f1, "1.7e-8") and close(r1 / C * f1, 300))
check("総合1 (1) d/λ = 0.080、d/r = 2.7×10⁻⁴、kr = 1.9×10³、ω = 3.77×10⁸、p0 = 2.1×10⁻⁹ C·m", rd(d1 / lam, "0.080") and rd(d1 / r1, "2.7e-4") and rd(2 * pi * r1 / lam, "1.9e3") and rd(w1, "3.77e8") and rd(I1 * d1 / w1, "2.1e-9") and rd(0.80 / 3.77e8, "2.1e-9"))
E1a = muq / (4 * pi) * w1 * I1 * d1 / r1
check(f"総合1 (2) μ0/4π = 1.0×10⁻⁷、E0 = 2.0×10⁻² V/m（{E1a:.5f}）、B0 = 6.7×10⁻¹¹ T", rd(muq / (4 * pi), "1.0e-7") and rd(E1a, "2.0e-2") and rd(E1a, "2.01e-2") and rd(E1a / C, "6.7e-11"))
pdd = np.array([0, 0, 1.0])
rh = np.array([1.0, 0, 0])
Ev = rh * (rh @ pdd) - pdd
check("総合1 (2) 電場は z 軸に、磁場は y 軸に平行", abs(Ev[0]) + abs(Ev[1]) == 0 and abs(Ev[2]) == 1 and abs(np.cross(rh, Ev)[1]) == 1 and abs(np.cross(rh, Ev)[0]) + abs(np.cross(rh, Ev)[2]) == 0)
Rr = 2 * pi / 3 * Z0 * (d1 / lam) ** 2
P1 = 0.5 * Rr * I1**2
P1b = muq * I1**2 * d1**2 * w1**2 / (12 * pi * C)
S1 = 3 * P1 / (8 * pi * r1**2)
check(f"総合1 (3) R_rad = 5.05 → 5.1 Ω、<P> = 10.1 → 10 W（{P1:.3f}）", rd(Rr, "5.05") and rd(Rr, "5.1") and rd(P1, "10.1") and rd(P1, "10") and close(P1, P1b, 1e-9))
check(f"総合1 (3) 強度 5.4×10⁻⁷ W/m²（電力から {S1:.3e}、電場から {E1a**2 / (2 * Z0):.3e}）", rd(S1, "5.4e-7") and rd(E1a**2 / (2 * Z0), "5.4e-7") and close(S1, E1a**2 / (2 * Z0), 1e-9) and rd((2.01e-2) ** 2 / (2 * 377), "5.4e-7"))
V0 = E1a * d1
Rl = np.linspace(0.05, 60, 240000)
PR = 0.5 * Rl * V0**2 / (Rl + Rr) ** 2
Pm = PR.max()
check(f"総合1 (4) V0 = 8.0×10⁻³ V（8.04）、R = R_rad で最大 1.6×10⁻⁶ W（{Pm:.3e}）= V0²/(8R_rad)", rd(V0, "8.0e-3") and rd(V0, "8.04e-3") and close(Rl[int(np.argmax(PR))], Rr, 1e-3) and rd(Pm, "1.6e-6") and close(Pm, V0**2 / (8 * Rr), 1e-6))
check("総合1 (4) 面積 3λ²/(8π) = 3.0 m² で、d によらない", rd(Pm / S1, "3.0") and close(Pm / S1, 3 * lam**2 / (8 * pi), 1e-6))
RR, Rs = sp.symbols("R R_r", positive=True)
check("総合1 (4) (R + R_r)²/R = (√R − R_r/√R)² + 4R_r", zero((RR + Rs) ** 2 / RR - (sp.sqrt(RR) - Rs / sp.sqrt(RR)) ** 2 - 4 * Rs))
ts_ = np.linspace(0, 2 * pi, 400, endpoint=False)
I_ = V0 / (2 * Rr) * np.cos(ts_)
check("総合1 (4) 起電力の仕事 = R の熱 + 出し直す電波（平均）、R = R_rad で半分ずつ、3.2×10⁻⁶ W", close(np.mean(V0 * np.cos(ts_) * I_), np.mean((Rr + Rr) * I_**2), 1e-9) and rd(np.mean(V0 * np.cos(ts_) * I_), "3.2e-6") and rd(np.mean(Rr * I_**2), "1.6e-6"))
s0 = 0.5 * V0**2 / Rr / S1
check(f"総合1 (5) R = 0 の散乱断面積 3λ²/(2π) = 12 m²（{s0:.2f}）、(4) の4倍", rd(s0, "12") and close(s0, 3 * lam**2 / (2 * pi), 1e-9) and close(s0 / (Pm / S1), 4, 1e-6))
check("総合1 (5) 電流は 1/d、ṗ = Id は d によらない", all(close(E1a * k * d1 / (Rr * k * k), V0 / Rr / k, 1e-12) for k in (0.5, 0.25)) and len({round(E1a * x_ / (2 * pi / 3 * Z0 * (x_ / lam) ** 2) * x_, 9) for x_ in (0.1, 0.2, 0.4)}) == 1)
e_, w, ds_ = sp.symbols("e omega d_s", positive=True)
taue = e_**2 / (6 * sp.pi * eps0 * m * c**3)
co_ = w**2 / (6 * sp.pi * eps0 * c**3)
check("総合1 (6) ṗ の係数 R_rad/d² = mω²τ/e² = ω²/(6πε0c³)", zero(mu_c * w**2 / (6 * sp.pi * c) - co_) and zero(m * w**2 * taue / e_**2 - co_))
zf = sp.Function("z")(t)
Et, w0 = sp.Function("E")(t), sp.symbols("omega_0", positive=True)
eom = m * sp.diff(zf, t, 2) + m * w0**2 * zf + m * w**2 * taue * sp.diff(zf, t) + e_ * Et
P_ = sp.Function("P")(t)
eom_p = eom.subs(zf, -P_ / e_).doit()
check("総合1 (6) 原子の式を p = −ez で書き直すと (m/e²)p̈ + (mω²τ/e²)ṗ + (mω0²/e²)p = E", zero(eom_p / (-e_) - (m / e_**2 * sp.diff(P_, t, 2) + m * w**2 * taue / e_**2 * sp.diff(P_, t) + m * w0**2 / e_**2 * P_ - Et)))
qc, Lc, Cc, Rc = sp.Function("q_c")(t), *sp.symbols("L_c C_c R_c", positive=True)
circ = Lc * sp.diff(qc, t, 2) + Rc * sp.diff(qc, t) + qc / Cc - Et * ds_
check("総合1 (6) 回路の式を p = qd で書き直すと (L/d²)p̈ + (R/d²)ṗ + p/(Cd²) = E", zero(circ.subs(qc, P_ / ds_).doit() / ds_ - (Lc / ds_**2 * sp.diff(P_, t, 2) + Rc / ds_**2 * sp.diff(P_, t) + P_ / (Cc * ds_**2) - Et)))
# 共鳴での断面積を、ローレンツ模型の断面積の式（別の道）と比べる
sT = e_**4 / (6 * sp.pi * eps0**2 * m**2 * c**4)
check("総合1 (6) 原子の共鳴の断面積 3λ0²/(2π)（σ_T(ω0/γ)² と一致）", zero(sT / (w * taue) ** 2 - 3 * (2 * sp.pi * c / w) ** 2 / (2 * sp.pi)))
la = 780e-9
wa = 2 * pi * C / la
ga = wa**2 * tau_e
check(f"総合1 (7) σ = 2.9×10⁻¹³ m²、ω0 = 2.42×10¹⁵、γ = 3.66×10⁷、1/γ = 2.7×10⁻⁸ s = 27 ns、Q = 6.6×10⁷", rd(3 * la**2 / (2 * pi), "2.9e-13") and rd(wa, "2.42e15") and rd(ga, "3.66e7") and rd(1 / ga, "2.7e-8") and rd(1e9 / ga, "27") and rd(wa / ga, "6.6e7"))
check("総合1 (7) 原子の断面の目安 10⁻²⁰ m² の約 3×10⁷ 倍", rd(3 * la**2 / (2 * pi) / 1e-20, "3e7"))
Pa = 3 * la**2 / (2 * pi) * 1.0  # 強度 1.0 W/m²
ez0 = math.sqrt(12 * pi * C * Pa / muq) / wa**2
z0a = ez0 / 1.60e-19
check(f"総合1 (7) 散乱する電力 2.9×10⁻¹³ W、μ0 = 1.26×10⁻⁶、ez0 = 8.8×10⁻³⁰ C·m、振れ幅 5.5×10⁻¹¹ m（{z0a:.3e}）、上下で 1.1×10⁻¹⁰ m",
      rd(Pa, "2.9e-13") and rd(muq, "1.26e-6") and rd(ez0, "8.8e-30") and rd(z0a, "5.5e-11") and rd(8.8e-30 / 1.60e-19, "5.5e-11") and rd(2 * z0a, "1.1e-10"))
check("総合1 (7) 同じ振れ幅が、共鳴で残る ω²ṗ/(6πε0c³) = E と、運動方程式 eE/(mγω0) からも出る。速さは光よりずっと遅い",
      close(6 * pi * C**2 / muq * math.sqrt(2 * Z0) / wa**3 / C, ez0, 1e-9) and close(1.60e-19 * math.sqrt(2 * Z0) / (9.11e-31 * ga * wa), z0a, 0.01) and wa * z0a / C < 1e-3)
vv = 7.5e3
# 届く時刻から：2つの山の出た時刻と場所
D = 1.5e3
T1 = 1 / f1
xb = 0.3
arr = lambda vs_: (T1 + (D - vs_ * T1) / C) - D / C
check("総合1 (8) 届く間隔 T(1 − v/c)（v = 7.5 km/s と 0.3c）", close(arr(vv), T1 * (1 - vv / C), 1e-6) and close(arr(xb * C), T1 * (1 - xb), 1e-6))
gA = 2 * Rr / 1.0e-6
check("総合1 (8) v/c = 2.5×10⁻⁵、ずれ 1.5×10³ Hz、幅 1.6×10⁶ Hz、比は約 1/1000", rd(vv / C, "2.5e-5") and rd(f1 / (1 - vv / C) - f1, "1.5e3") and rd(gA / (2 * pi), "1.6e6") and rd(1.5e3 / (gA / 2 / pi) * 1000, "0.9") and close(6.0e7 * 2.5e-5, 1.5e3))
ws = np.linspace(0.8 * w1, 1.2 * w1, 400001)
pw = 1 / ((2 * Rr) ** 2 + (1e-6 * ws - w1**2 * 1e-6 / ws) ** 2)
hw = ws[pw >= pw.max() / 2]
check("総合1 (8) 電力が半分以上の幅を回路の式から数値で：1.6 MHz", close((hw[-1] - hw[0]) / (2 * pi), gA / (2 * pi), 1e-3) and rd((hw[-1] - hw[0]) / (2 * pi) / 1e6, "1.6"))
check(f"総合1 (8) 回路の Q = 37、γ = 1.01×10⁷、エネルギーが 1/e になるまで約 6 回、原子では約 10⁷ 回", rd(w1 / gA, "37") and rd(gA, "1.01e7") and rd(w1 / gA / (2 * pi), "6") and rd(wa / ga / (2 * pi), "1e7") and rd(3.77e8 / 1.01e7, "37"))
va = C * ga / wa
check(f"総合1 (8) 原子では v = c/Q = 4.5 m/s（{va:.3f}）で、ずれが幅と同じ", rd(va, "4.5") and rd(3.00e8 / 6.6e7, "4.5") and close((C / la) / (1 - va / C) - C / la, ga / (2 * pi), 1e-6))
check("総合1 誤り1 放射抵抗を入れないと、R = 5.05 Ω で 6.4×10⁻⁶ W（4倍）", rd(V0**2 / (2 * Rr), "6.4e-6") and close(V0**2 / (2 * Rr) / Pm, 4, 1e-6))
check("総合1 誤り2 d² = 0.16 m² に当たる分 8.6×10⁻⁸ W は、約20分の1", rd(d1**2, "0.16") and rd(S1 * 0.16, "8.6e-8") and rd(5.4e-7 * 0.16, "8.6e-8") and 17 < Pm / (S1 * 0.16) < 22 and 3 * la**2 / (2 * pi) / 1e-20 > 1e7)
check("総合1 誤り3 1 + v/c とすると 0.04 Hz の差、v = 0.5c では 1.5 倍と 2 倍", rd(f1 * (vv / C) ** 2, "0.04") and 1 / (1 - 0.5) == 2)
check("総合1 もう一歩 300 m/s のずれは、幅の数十倍", 30 < 300 / va < 99)

print(f"\n{'NG が ' + str(ng) + ' 件あります' if ng else 'すべて OK'}")
sys.exit(1 if ng else 0)
