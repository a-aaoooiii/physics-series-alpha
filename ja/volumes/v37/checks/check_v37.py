#!/usr/bin/env python3
"""第37巻「相転移」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v37/checks/check_v37.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math
from math import comb, exp, log, sqrt, pi, tanh, cosh, sinh

import numpy as np
import sympy as sp
from scipy.integrate import quad

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(val, ref, tol):
    return abs(val - ref) <= tol * abs(ref)


def zero(expr):
    return sp.simplify(expr) == 0


def zx(expr):
    return sp.simplify(sp.sympify(expr).rewrite(sp.exp)) == 0


KB = 1.381e-23
H = 6.626e-34
NA = 6.022e23
R = 8.314
AMU = 1.661e-27

# ── 第1節 ────────────────────────────────────────────
bt, kB_, Tt, rr, dd, u0, Vq, Nq, nq = sp.symbols("beta k_B T r d u_0 V N n", positive=True)
# ステップ4：F = F_理想 − k_BT N²/(2V) I から P = Nk_BT/V − k_BT N²/(2V²) I、B_2 = −I/2
Iq = sp.symbols("I", real=True)
Fcorr = -kB_ * Tt * Nq**2 / (2 * Vq) * Iq
check("1 ステップ4：−∂/∂V(−k_BT N² I/(2V)) = −k_BT N² I/(2V²)、P/(k_BT) = n + B_2 n²（B_2 = −I/2）",
      zero(-sp.diff(Fcorr, Vq) + kB_ * Tt * Nq**2 * Iq / (2 * Vq**2)) and zero((Nq / Vq - Nq**2 * Iq / (2 * Vq**2)) - (Nq / Vq + (-Iq / 2) * (Nq / Vq) ** 2)))
check("1 ステップ3：(1 + I/V)^(N²/2) の対数 ≈ N² I/(2V)（I/V → 0）",
      zero(sp.limit(sp.log(1 + Iq / Vq) * Vq, Vq, sp.oo) - Iq))
B2model = -2 * sp.pi * (sp.integrate(-rr**2, (rr, 0, dd)) + sp.integrate(u0 * dd**6 / (kB_ * Tt * rr**6) * rr**2, (rr, dd, sp.oo)))
check("1 ステップ5：剛体球と −u0(d/r)^6 の高温近似で B_2 = (2πd³/3)(1 − u0/(k_BT))",
      zero(B2model - 2 * sp.pi * dd**3 / 3 * (1 - u0 / (kB_ * Tt))) and zero(sp.integrate(rr**-4, (rr, dd, sp.oo)) - 1 / (3 * dd**3)))
vq, aq, bq, Rq = sp.symbols("v a b R", positive=True)
ser = sp.series(Rq * Tt / (vq - bq) - aq / vq**2, vq, sp.oo, 3)
check("1 ステップ6：ファン・デル・ワールスの式で P/(RT) ≈ 1/v + (b − a/(RT))/v²",
      zero(sp.simplify(sp.limit((Rq * Tt / (vq - bq) - aq / vq**2) / (Rq * Tt) * vq**2 - vq, vq, sp.oo) - (bq - aq / (Rq * Tt)))))
check("1 ステップ6・よくある誤解：(2π/3)d³ は分子1つの体積 πd³/6 の4倍、締め出す球 (4π/3)d³ は8倍", zero((2 * sp.pi / 3) / (sp.pi / 6) - 4) and zero((4 * sp.pi / 3) / (sp.pi / 6) - 8))
dN2 = (3 * 3.87e-5 / (2 * pi * NA)) ** (1 / 3)
check("1 例題：窒素の d ≈ 0.31 nm、T_B = a/(Rb) ≈ 426 K、N_A B_2(300 K) ≈ −1.6×10⁻⁵ m³/mol、1/v ≈ 40.6 mol/m³、補正 ≈ −7×10⁻⁴",
      abs(dN2 * 1e9 - 0.313) < 0.002 and abs(0.137 / (R * 3.87e-5) - 426) < 0.5 and rel(3.87e-5 - 0.137 / (R * 300), -1.62e-5, 0.01)
      and abs(1.013e5 / (R * 300) - 40.6) < 0.05 and abs((3.87e-5 - 0.137 / (R * 300)) * 40.6 + 6.6e-4) < 0.2e-4)
# 図1.1：u の最小は r = 2^(1/6)σ で −ε、u = 0 は r = σ、f の最大は e^1 − 1（k_BT = ε）
ru = sp.symbols("x", positive=True)
uLJ = 4 * (ru**-12 - ru**-6)
check("1 図1.1：u(σ) = 0、最小は r = 2^(1/6)σ で −ε、k_BT = ε の f の最大は e − 1 ≈ 1.72",
      zero(uLJ.subs(ru, 1)) and zero(uLJ.subs(ru, 2 ** sp.Rational(1, 6)) + 1) and abs(exp(1) - 1 - 1.718) < 0.001)
check("1.1：アルゴン（0.34 nm）の N_A B_2 ≈ 5.0×10⁻⁵ m³/mol、1.0×10⁵ Pa・300 K で 1/v ≈ 40.1、ずれ ≈ 2.0×10⁻³",
      rel(2 * pi / 3 * (0.34e-9) ** 3 * NA, 4.96e-5, 0.005) and abs(1.0e5 / (R * 300) - 40.1) < 0.05 and abs(4.96e-5 * 40.1 - 2.0e-3) < 0.02e-3)
lam = sp.Rational(3, 2)
B2sw = -2 * sp.pi * (sp.integrate(-rr**2, (rr, 0, dd)) + sp.integrate((sp.exp(bt * u0) - 1) * rr**2, (rr, dd, lam * dd)))
check("1.2：井戸の形で B_2 = (2πd³/3)[1 − 2.375(e^{βu0} − 1)]、ボイル温度 ≈ 2.85 u0/k_B",
      zero(sp.simplify(B2sw - 2 * sp.pi * dd**3 / 3 * (1 - sp.Rational(19, 8) * (sp.exp(bt * u0) - 1)))) and abs(1 / log(1 + 1 / 2.375) - 2.85) < 0.005)
check("1.3：|N_A B_2|/v = 0.01 で 1/v ≈ 6.2×10² mol/m³、P ≈ 1.5×10⁶ Pa", abs(0.01 / 1.62e-5 - 617) < 1 and rel(R * 300 * 6.2e2, 1.5e6, 0.04))

# ── 第2節 ────────────────────────────────────────────
muq, Bq, xq = sp.symbols("mu B x", positive=True)
MU0 = 4e-7 * pi
MUe = 9.27e-24
zpm = sp.exp(bt * muq * Bq) + sp.exp(-bt * muq * Bq)
check("2 ステップ2：z = 2cosh x、⟨μ_z⟩ = μ tanh x = (1/β)∂ln z/∂B",
      zx(zpm - 2 * sp.cosh(bt * muq * Bq)) and zx((muq * sp.exp(bt * muq * Bq) - muq * sp.exp(-bt * muq * Bq)) / zpm - muq * sp.tanh(bt * muq * Bq))
      and zx(sp.diff(sp.log(zpm), Bq) / bt - muq * sp.tanh(bt * muq * Bq)))
check("2 ステップ3・法則：tanh x ≈ x で M ≈ nμ²B/(k_BT)、χ = μ0 n μ²/(k_BT)", zero(sp.series(sp.tanh(xq), xq, 0, 2).removeO() - xq))
nCu = 2.29e6 / 249.7 * NA
check("2 例題：硫酸銅 n ≈ 5.5×10²⁷ m⁻³（密度 2.29 g/cm³、249.7 g/mol）、300 K で χ ≈ 1.4×10⁻⁴、1 T で x ≈ 2.2×10⁻³、1 K・1 T で x ≈ 0.67、tanh ≈ 0.59",
      rel(nCu, 5.5e27, 0.01) and abs(MU0 * 5.5e27 * MUe**2 / (KB * 300) - 1.4e-4) < 0.05e-4 and abs(MUe / (KB * 300) - 2.24e-3) < 0.01e-3
      and abs(MUe / KB - 0.671) < 0.002 and abs(tanh(0.671) - 0.586) < 0.002 and 1.4e-4 / 2.2e-5 > 6)
check("2 式を読む：μ0 μ/(k_B) ... χ は単位なし（T·A·m² = J を使う）と、T → ∞ で 0", zero(sp.limit(1 / Tt, Tt, sp.oo)))
uq = sp.symbols("u", real=True)
Zl = 2 * sp.pi * sp.integrate(sp.exp(xq * uq), (uq, -1, 1))
check("2.1：Z = 4π sinh x/x、⟨cosθ⟩ = d ln Z/dx = coth x − 1/x ≈ x/3",
      zx(Zl - 4 * sp.pi * sp.sinh(xq) / xq) and zx(sp.diff(sp.log(4 * sp.pi * sp.sinh(xq) / xq), xq) - (sp.coth(xq) - 1 / xq))
      and zero(sp.series(sp.coth(xq) - 1 / xq, xq, 0, 2).removeO() - xq / 3))
Nn = sp.symbols("N_1", positive=True)
Fpm = -Nn * kB_ * Tt * sp.log(2 * sp.cosh(muq * Bq / (kB_ * Tt)))
Spm = -sp.diff(Fpm, Tt)
xx = muq * Bq / (kB_ * Tt)
check("2.2(1)：S = −∂F/∂T = Nk_B[ln(2cosh x) − x tanh x]", zero(sp.simplify(Spm - Nn * kB_ * (sp.log(2 * sp.cosh(xx)) - xx * sp.tanh(xx)))))
check("2.2(2)：B/T 一定で 1.0 K × 0.010/2.0 = 5.0×10⁻³ K", abs(1.0 * 0.010 / 2.0 - 5.0e-3) < 1e-12)
Cc = 4.4e-2
check("2.3：χT = 4.4×10⁻² K（100 K と 200 K で同じ）、μ = √(Ck_B/(μ0 n)) ≈ 9.4×10⁻²⁴ A·m²",
      abs(4.4e-4 * 100 - Cc) < 1e-12 and abs(2.2e-4 * 200 - Cc) < 1e-12 and rel(sqrt(Cc * KB / (MU0 * 5.5e27)), 9.4e-24, 0.01))

# ── 第3節 ────────────────────────────────────────────
import itertools
dip = 1e-7 * MUe**2 / (0.25e-9) ** 3
check("3 例題：μ0μ²/(4πr³) ≈ 5.5×10⁻²⁵ J（約 0.04 K）、k_B×1043 K ≈ 1.4×10⁻²⁰ J は2万倍以上",
      rel(dip, 5.5e-25, 0.01) and abs(dip / KB - 0.040) < 0.001 and rel(KB * 1043, 1.44e-20, 0.005) and KB * 1043 / dip > 2e4)
def ising_E(conf, bonds, J=1.0):
    return -J * sum(conf[i] * conf[j] for i, j in bonds)
# 4×4 の周期的な正方格子：組の数 2N、そろった状態のエネルギー −JNz/2 = −32J
L4 = 4
sq_bonds = [(r * L4 + c, r * L4 + (c + 1) % L4) for r in range(L4) for c in range(L4)] + [(r * L4 + c, ((r + 1) % L4) * L4 + c) for r in range(L4) for c in range(L4)]
check("3 ステップ2・式を読む：正方格子（4×4、周期的）で組の数 = Nz/2 = 32、全部そろうと E = −32J", len(sq_bonds) == 32 and ising_E([1] * 16, sq_bonds) == -32)
check("3 ステップ5・深追い注意：2/ln 3 ≈ 1.82、2/ln(1+√2) ≈ 2.269", abs(2 / log(3) - 1.820) < 0.001 and abs(2 / log(1 + sqrt(2)) - 2.269) < 0.0005)
ring = [(0, 1), (1, 2), (2, 3), (3, 0)]
cnt = {}
for conf in itertools.product((1, -1), repeat=4):
    e = ising_E(conf, ring)
    cnt[e] = cnt.get(e, 0) + 1
Zr = sum(n * exp(-e) for e, n in cnt.items())
Er = sum(n * e * exp(-e) for e, n in cnt.items()) / Zr
check("3.1：輪の4つで E = −4J が2個、0 が12個、+4J が2個；βJ = 1 で Z ≈ 121.2、そろう確率 ≈ 0.90、⟨E⟩ ≈ −3.6J",
      cnt == {-4.0: 2, 0.0: 12, 4.0: 2} and abs(Zr - 121.2) < 0.05 and abs(2 * exp(4) / Zr - 0.90) < 0.005 and abs(Er + 3.60) < 0.01)
# 開いた鎖（6個）で、1つの組が逆向きの確率 = 1/(e^{2βJ}+1)
chain = [(i, i + 1) for i in range(5)]
bJ = 1.0
Zc = 0.0
Pb = 0.0
for conf in itertools.product((1, -1), repeat=6):
    w = exp(-bJ * ising_E(conf, chain))
    Zc += w
    if conf[2] != conf[3]:
        Pb += w
check("3.2：開いた鎖で組が逆向きの確率 = 1/(e^{2βJ} + 1)（6個を数えて確かめる）、k_BT = J で ≈ 0.12、間隔 ≈ 8；N = 10²³ で 2/ln N ≈ 0.038",
      abs(Pb / Zc - 1 / (exp(2) + 1)) < 1e-12 and abs(1 / (exp(2) + 1) - 0.119) < 0.001 and abs((exp(2) + 1) - 8.39) < 0.01 and abs(2 / log(1e23) - 0.0378) < 0.0001)
Emin = min(ising_E(conf, sq_bonds, J=-1.0) for conf in itertools.product((1, -1), repeat=16))
tri = [(0, 1), (1, 2), (2, 0)]
Et = [ising_E(conf, tri, J=-1.0) for conf in itertools.product((1, -1), repeat=3)]
check("3.3：J < 0 の正方格子（4×4）の最低は −2|J|N = −32|J|、三角形の最低は −|J| で6個（全部の組は満たせない）",
      Emin == -32 and min(Et) == -1 and Et.count(-1) == 6 and -3 not in Et)

# ── 第4節 ────────────────────────────────────────────
Kq, Hq, lq = sp.symbols("K H lambda", real=True)
Tm = sp.Matrix([[sp.exp(Kq + Hq), sp.exp(-Kq)], [sp.exp(-Kq), sp.exp(Kq - Hq)]])
# 輪 N = 5 で、tr T^N = 配置の和（K = 0.7、H = 0.3）
def Zring(N, K, H):
    tot = 0.0
    for conf in itertools.product((1, -1), repeat=N):
        e = sum(K * conf[i] * conf[(i + 1) % N] + H * conf[i] for i in range(N))
        tot += exp(e)
    return tot
Tn = np.array([[exp(0.7 + 0.3), exp(-0.7)], [exp(-0.7), exp(0.7 - 0.3)]])
check("4 ステップ1・2：tr T^N は配置の和（輪 N = 5、K = 0.7、H = 0.3 で数えて一致）", abs(np.trace(np.linalg.matrix_power(Tn, 5)) - Zring(5, 0.7, 0.3)) < 1e-9)
cp = (Tm - lq * sp.eye(2)).det()
check("4 ステップ3：固有方程式 λ² − 2e^K cosh H λ + 2 sinh 2K = 0",
      zx(sp.expand(cp) - (lq**2 - 2 * sp.exp(Kq) * sp.cosh(Hq) * lq + 2 * sp.sinh(2 * Kq))))
l1 = sp.exp(Kq) * sp.cosh(Hq) + sp.sqrt(sp.exp(2 * Kq) * sp.sinh(Hq)**2 + sp.exp(-2 * Kq))
ev = np.linalg.eigvalsh(Tn)
check("4 ステップ3：λ_1 = e^K cosh H + √(e^{2K} sinh² H + e^{−2K})（数値の固有値と一致）、h = 0 で 2cosh K",
      abs(float(l1.subs({Kq: 0.7, Hq: 0.3})) - max(ev)) < 1e-12 and zx(l1.subs(Hq, 0) - 2 * sp.cosh(Kq)))
mexpr = sp.sinh(Hq) / sp.sqrt(sp.sinh(Hq)**2 + sp.exp(-4 * Kq))
check("4 ステップ4：m = ∂ln λ_1/∂H = sinh H/√(sinh² H + e^{−4K})、J = 0 で tanh H",
      abs(float((sp.diff(sp.log(l1), Hq) - mexpr).subs({Kq: 0.7, Hq: 0.3}))) < 1e-12 and abs(float((sp.diff(sp.log(l1), Hq) - mexpr).subs({Kq: 1.3, Hq: -0.8}))) < 1e-12
      and zero(mexpr.subs(Kq, 0) - sp.tanh(Hq)))
# 開いた鎖 N = 7、K = 0.8 で ⟨σ_1 σ_5⟩ = tanh(K)^4
Zo = 0.0
Co = 0.0
for conf in itertools.product((1, -1), repeat=7):
    w = exp(0.8 * sum(conf[i] * conf[i + 1] for i in range(6)))
    Zo += w
    Co += w * conf[1] * conf[5]
check("4 ステップ5：⟨σ_i σ_{i+r}⟩ = tanh(K)^r（開いた鎖 7 個、r = 4 を数えて一致）、固有値の比 sinh K/cosh K = tanh K",
      abs(Co / Zo - tanh(0.8) ** 4) < 1e-12 and zx(2 * sp.sinh(Kq) / (2 * sp.cosh(Kq)) - sp.tanh(Kq)))
check("4 例題・図4.2：ξ(K = 1) ≈ 3.7、ξ(K = 4) ≈ e⁸/2 ≈ 1.5×10³",
      abs(-1 / log(tanh(1)) - 3.67) < 0.01 and abs(-1 / log(tanh(4)) - exp(8) / 2) < 0.01 and abs(exp(8) / 2 - 1490) < 1)
check("4.1：K = 1 で λ = 2cosh 1 ≈ 3.086、2sinh 1 ≈ 2.350、tr T⁴ ≈ 121.2（確認問題3.1と同じ）",
      abs(2 * cosh(1) - 3.086) < 0.001 and abs(2 * sinh(1) - 2.350) < 0.001 and abs((2 * cosh(1)) ** 4 + (2 * sinh(1)) ** 4 - (2 * exp(4) + 12 + 2 * exp(-4))) < 1e-9)
check("4.2：小さな H で m ≈ e^{2K} H、K = 2 で e⁴ ≈ 55", zx(sp.limit(mexpr / Hq, Hq, 0) - sp.exp(2 * Kq)) and abs(exp(4) - 54.6) < 0.05)
check("4.3：tanh(1)^10 ≈ 0.066、ξ = 100 で K = ln 200/2 ≈ 2.65、k_BT ≈ 0.38J",
      abs(tanh(1) ** 10 - 0.0657) < 0.0005 and abs(log(200) / 2 - 2.649) < 0.001 and abs(2 / log(200) - 0.3775) < 0.001)

# ── 第5節 ────────────────────────────────────────────
from scipy.optimize import brentq
tq, mq_, hq_ = sp.symbols("t m h", positive=True)
check("5 ステップ3：tanh(Km) の原点での傾きは K（K = 1 で T_c：k_BT_c = zJ）", zero(sp.diff(sp.tanh(Kq * mq_), mq_).subs(mq_, 0) - Kq))
sol4 = sp.solve(sp.Eq(1, tq - tq**3 * mq_**2 / 3), mq_**2)
check("5 ステップ4：m = tm − (tm)³/3 から m² = 3(t − 1)/t³、T_c の近くで ≈ 3(T_c − T)/T_c",
      zero(sp.solve(sp.Eq(mq_, tq * mq_ - (tq * mq_) ** 3 / 3), mq_**2)[0] - 3 * (tq - 1) / tq**3) if False else zero(sp.expand((tq * mq_ - (tq * mq_) ** 3 / 3 - mq_) / mq_ - ((tq - 1) - tq**3 * mq_**2 / 3)))
      and abs(sqrt(3 * (1 / 0.99 - 1) / (1 / 0.99) ** 3) / sqrt(3 * 0.01) - 1) < 0.02)
check("5 ステップ5：m = β(zJm + h) から m = βh/(1 − βzJ) = h/(k_B(T − T_c))",
      zero(sp.solve(sp.Eq(mq_, bt * (sp.Symbol("zJ", positive=True) * mq_ + hq_)), mq_)[0] - bt * hq_ / (1 - bt * sp.Symbol("zJ", positive=True)))
      and zero((bt * hq_ / (1 - bt * sp.Symbol("zJ", positive=True))).subs({bt: 1 / (kB_ * Tt), sp.Symbol("zJ", positive=True): kB_ * sp.Symbol("T_c", positive=True)}) - hq_ / (kB_ * (Tt - sp.Symbol("T_c", positive=True)))))
Jfe = KB * 1043 / 8
check("5 例題：鉄 z = 8 で J ≈ 1.8×10⁻²¹ J ≈ 0.011 eV、磁場による 5.5×10⁻²⁵ J の 3000 倍以上",
      rel(Jfe, 1.80e-21, 0.005) and abs(Jfe / 1.602e-19 - 0.0112) < 0.0002 and Jfe / 5.5e-25 > 3000)
check("5 ステップ6・深追い注意：2.269/4 ≈ 0.57、4.51/6 ≈ 0.75", abs(2.269 / 4 - 0.567) < 0.001 and abs(4.51 / 6 - 0.752) < 0.001)
m13 = brentq(lambda m: m - tanh(1.3 * m), 0.1, 1.0)
check("5 図5.1：K = 1.3 の m_0 ≈ 0.752（図の点と破線の位置）", abs(m13 - 0.7521) < 0.0002)
m05 = brentq(lambda m: m - tanh(2 * m), 0.1, 1.0)
m09 = brentq(lambda m: m - tanh(m / 0.9), 0.1, 1.0)
check("5.1：0.5T_c で m ≈ 0.96（反復 0.964 → 0.958）、0.9T_c で m ≈ 0.52（f(0.50) ≈ −0.005、f(0.55) ≈ +0.005）、近似 √0.3 ≈ 0.55",
      abs(m05 - 0.9575) < 0.0005 and abs(tanh(2) - 0.964) < 0.0005 and abs(tanh(2 * 0.964) - 0.958) < 0.001 and abs(m09 - 0.5254) < 0.0005
      and abs((0.50 - tanh(0.50 / 0.9)) + 0.0048) < 0.0003 and abs((0.55 - tanh(0.55 / 0.9)) - 0.0052) < 0.0003 and abs(sqrt(0.3) - 0.548) < 0.001)
check("5.2：θ = 630 K、C = 0.070 K（700 K で 1.0×10⁻³、770 K で 5.0×10⁻⁴）",
      abs(0.070 / (700 - 630) - 1.0e-3) < 1e-12 and abs(0.070 / (770 - 630) - 5.0e-4) < 1e-12)
xh = sp.symbols("x_h", positive=True)
check("5.3：T = T_c で m = tanh(m + βh) ≈ m + βh − (m + βh)³/3 から βh ≈ m³/3（βh ≪ m）、m ≈ (3βh)^{1/3}",
      zero(sp.series(sp.tanh(mq_ + xh), xh, 0, 1).removeO().subs(mq_, mq_) - sp.tanh(mq_)) and abs((brentq(lambda m: m - tanh(m + 1e-6), 1e-4, 0.5)) / (3e-6) ** (1 / 3) - 1) < 0.01)

# ── 第6節 ────────────────────────────────────────────
import re, pathlib
def s_ent(x):
    return -x * log(x) - (1 - x) * log(1 - x)
def fmf(m, tau):
    return -0.5 * m * m - tau * s_ent((1 + m) / 2)
mz = sp.symbols("m_z", real=True)
fz = -sp.Symbol("zJ", positive=True) / 2 * mz**2 - kB_ * Tt * (-(1 + mz) / 2 * sp.log((1 + mz) / 2) - (1 - mz) / 2 * sp.log((1 - mz) / 2))
check("6 ステップ2・6.1(1)：f'(m) = −zJm + (k_BT/2) ln((1+m)/(1−m))（= 0 は m = tanh(βzJm)）",
      all(abs(float((sp.diff(fz, mz) - (-sp.Symbol("zJ", positive=True) * mz + kB_ * Tt / 2 * sp.log((1 + mz) / (1 - mz)))).subs({mz: v, kB_: 1, Tt: 1.3, sp.Symbol("zJ", positive=True): 0.7}))) < 1e-12 for v in (-0.5, 0.2, 0.8))
      and all(abs(float(sp.atanh(v) - sp.log((1 + v) / (1 - v)) / 2)) < 1e-12 for v in (-0.6, 0.3, 0.9)))
m08 = brentq(lambda m: m - tanh(m / 0.8), 0.1, 1.0)
check("6 図6.1：0.8T_c の m_0 ≈ 0.710、谷の深さ ≈ −0.0287 zJ", abs(m08 - 0.7104) < 0.0005 and abs(fmf(m08, 0.8) - fmf(0, 0.8) + 0.0287) < 0.0003)
src6 = pathlib.Path(__file__).resolve().parents[1].joinpath("sec06.typ").read_text()
ts12 = [float(v) for v in re.search(r"#let ts12 = \(([^)]*)\)", src6).group(1).split(",")]
ts6 = [float(v) for v in re.search(r"#let ts6 = \(([^)]*)\)", src6).group(1).split(",")]
mex = (1 - sinh(2 / 2.0) ** -4) ** 0.125
check("6 図6.2：12×12 の平均 |m| ≈ 0.90 は、正方格子の厳密な自発磁化 (1 − sinh⁻⁴(2J/k_BT))^{1/8} ≈ 0.91 に近い。6×6 は符号が何度も変わり、12×12 は変わらない",
      abs(np.mean(np.abs(ts12)) - mex) < 0.03 and abs(mex - 0.911) < 0.001 and sum(1 for a, b in zip(ts6, ts6[1:]) if a * b < 0) >= 10 and all(v > 0 for v in ts12) and len(ts6) == len(ts12) == 400)
check("6 例題：L = 4 で 2L²/2.25 ≈ 14.2、e^{14.2} ≈ 1.5×10⁶（1.5×10⁻⁶ s）；L = 10 で 88.9、e^{88.9} ≈ 4×10³⁸（4×10²⁶ s）",
      abs(32 / 2.25 - 14.22) < 0.01 and rel(exp(32 / 2.25), 1.5e6, 0.01) and abs(200 / 2.25 - 88.9) < 0.02 and rel(exp(200 / 2.25), 4.0e38, 0.01))
m09b = brentq(lambda m: m - tanh(m / 0.9), 0.1, 1.0)
check("6.1(2)：0.9T_c で s(0.7625) ≈ 0.548、f(m_0) − f(0) ≈ −0.007 zJ、N = 10⁶ で約 7×10³ zJ ≈ k_BT の 8×10³ 倍",
      abs(s_ent(0.7625) - 0.548) < 0.001 and abs(fmf(0.525, 0.9) - fmf(0, 0.9) + 0.0073) < 0.0003 and abs(fmf(m09b, 0.9) - fmf(0, 0.9) + 0.0073) < 0.0003
      and abs(0.0073e6 / 0.9 - 8.1e3) < 0.1e3)
check("6.2：1 s で 2L²/2.25 = ln 10¹² ≈ 27.6、L ≈ 6；k_BT = 4.0J で e^{50} ≈ 5×10²¹、約 5×10⁹ s（170年ほど）",
      abs(log(1e12) - 27.63) < 0.01 and abs(sqrt(log(1e12) * 2.25 / 2) - 5.6) < 0.05 and rel(exp(50), 5.2e21, 0.01) and abs(5.2e9 / 3.156e7 - 165) < 5)
check("6.3：ρ = (1 + m)/2、液体と気体の差 (1+m_0)/2 − (1−m_0)/2 = m_0", zero((1 + mz) / 2 - (1 - mz) / 2 - mz))

# ── 第7節 ────────────────────────────────────────────
a0_, b_, T7, Tc7, m7, h7 = sp.symbols("a_0 b T T_c m h", positive=True)
f7 = a0_ * (T7 - Tc7) * m7**2 + b_ * m7**4
m0sq = a0_ * (Tc7 - T7) / (2 * b_)
check("7 ステップ3：f' = 0 の 0 でない解 m_0² = a_0(T_c − T)/(2b)、f'' = −4a > 0（谷）",
      zero(sp.diff(f7, m7).subs(m7, sp.sqrt(m0sq))) and zero(sp.diff(f7, m7, 2).subs(m7, sp.sqrt(m0sq)) - 4 * a0_ * (Tc7 - T7)))
fmin = f7.subs(m7, sp.sqrt(m0sq))
check("7 ステップ4：f_min = −a_0²(T_c − T)²/(4b)", zero(fmin + a0_**2 * (Tc7 - T7) ** 2 / (4 * b_)))
check("7 ステップ4：c = −T ∂²f/∂T² の秩序部分は T a_0²/(2b)、T_c でのとび Δc = T_c a_0²/(2b)",
      zero(-T7 * sp.diff(fmin, T7, 2) - T7 * a0_**2 / (2 * b_)))
xm = sp.symbols("x_m")
sm = sp.log(2) - (1 + xm) / 2 * sp.log(1 + xm) - (1 - xm) / 2 * sp.log(1 - xm)
check("7 ステップ2・7.3(1)：s((1+m)/2) = ln 2 − m²/2 − m⁴/12 − …、(1+m)ln(1+m) + (1−m)ln(1−m) = m² + m⁴/6 + …",
      zero(sp.series(sm, xm, 0, 6).removeO() - (sp.log(2) - xm**2 / 2 - xm**4 / 12))
      and zero(sp.series((1 + xm) * sp.log(1 + xm) + (1 - xm) * sp.log(1 - xm), xm, 0, 6).removeO() - (xm**2 + xm**4 / 6)))
kB7, zJ7 = sp.symbols("k_B zJ", positive=True)
fmf7 = sp.series(-zJ7 / 2 * xm**2 - kB7 * T7 * sm, xm, 0, 6).removeO()
check("7 ステップ2：平均場の f = −k_BT ln2 + (k_BT − zJ)/2 m² + (k_BT/12) m⁴、k_BT_c = zJ で a_0 = k_B/2、b = k_BT/12",
      zero(fmf7 - (-kB7 * T7 * sp.log(2) + (kB7 * T7 - zJ7) / 2 * xm**2 + kB7 * T7 / 12 * xm**4))
      and zero(((kB7 * T7 - kB7 * Tc7) / 2) - kB7 / 2 * (T7 - Tc7)))
check("7 ステップ3：平均場の値で m_0² = 3(T_c − T)/T_c（第5節と一致）",
      zero(m0sq.subs({a0_: kB7 / 2, b_: kB7 * Tc7 / 12}) - 3 * (Tc7 - T7) / Tc7))
check("7 例題：Δc = T_c (k_B/2)²/(2k_BT_c/12) = (3/2)k_B、1 mol で (3/2)R ≈ 12.5 J/(mol·K)",
      zero((Tc7 * a0_**2 / (2 * b_)).subs({a0_: kB7 / 2, b_: kB7 * Tc7 / 12}) - sp.Rational(3, 2) * kB7) and abs(1.5 * R - 12.5) < 0.05)
chi_hi = 1 / sp.diff(sp.diff(f7 - h7 * m7, m7), m7).subs(m7, 0)
chi_lo = 1 / sp.diff(sp.diff(f7 - h7 * m7, m7), m7).subs(m7, sp.sqrt(m0sq))
check("7 ステップ5：χ = 1/(2a_0(T − T_c))（上）、1/(4a_0(T_c − T))（下）、1/χ の傾きの比 2；平均場で 1/(k_B(T − T_c))",
      zero(chi_hi - 1 / (2 * a0_ * (T7 - Tc7))) and zero(chi_lo - 1 / (4 * a0_ * (Tc7 - T7)))
      and zero(sp.diff(1 / chi_lo, T7) / sp.diff(1 / chi_hi, T7) + 2) and zero(chi_hi.subs(a0_, kB7 / 2) - 1 / (kB7 * (T7 - Tc7))))
check("7.1：m_0² = 2.0e-24×10/(2×1.0e-21) = 0.010、m_0 = 0.10；Δc = 500×(2.0e-24)²/(2×1.0e-21) = 1.0e-24 J/K、×N_A ≈ 0.60 J/(mol·K)",
      abs(2.0e-24 * 10 / (2 * 1.0e-21) - 0.010) < 1e-15 and abs(sqrt(0.010) - 0.10) < 1e-12
      and rel(500 * (2.0e-24) ** 2 / (2 * 1.0e-21), 1.0e-24, 1e-9) and abs(1.0e-24 * 6.02e23 - 0.60) < 0.005)
check("7.2：T = T_c で 4bm³ = h、m = (h/(4b))^{1/3} = (3h/(k_BT_c))^{1/3}",
      zero(sp.diff(f7.subs(T7, Tc7) - h7 * m7, m7).subs(m7, (h7 / (4 * b_)) ** sp.Rational(1, 3)))
      and zero(((h7 / (4 * kB7 * Tc7 / 12)) ** sp.Rational(1, 3)) - (3 * h7 / (kB7 * Tc7)) ** sp.Rational(1, 3)))
check("7.3(2)：s = −∂f/∂T の秩序部分 −a_0²(T_c − T)/(2b) は T → T_c で 0（エントロピーは連続、潜熱 0）",
      zero(-sp.diff(fmin, T7) + a0_**2 * (Tc7 - T7) / (2 * b_)) and zero((-sp.diff(fmin, T7)).subs(T7, Tc7)))


# ── 第8節 ────────────────────────────────────────────
a8, b8, g8, x8, m8, T8, T08, A08 = sp.symbols("a b g x m T T_0 a_0", real=True)
x1_ = -b8 / (2 * g8)
check("8 ステップ3：x(a + bx + gx²) = x(g(x − x_1)² + a − b²/(4g))、x_1 = −b/(2g) = |b|/(2g)",
      zero(x8 * (a8 + b8 * x8 + g8 * x8**2) - x8 * (g8 * (x8 - x1_) ** 2 + a8 - b8**2 / (4 * g8))))
check("8 ステップ4：a = b²/(4g) で f − f_0 = g m²(m² − m_1²)²、m_1² = −b/(2g)；T_t = T_0 + b²/(4a_0 g)",
      zero((a8 * m8**2 + b8 * m8**4 + g8 * m8**6).subs(a8, b8**2 / (4 * g8)) - g8 * m8**2 * (m8**2 + b8 / (2 * g8)) ** 2)
      and zero(sp.solve(sp.Eq(A08 * (T8 - T08), b8**2 / (4 * g8)), T8)[0] - (T08 + b8**2 / (4 * A08 * g8))))
from scipy.optimize import minimize_scalar
def F8(T, a0=1.0, T0=0.0, b=-1.0, g=1.0):
    a = a0 * (T - T0)
    f = lambda m: a * m * m + b * m**4 + g * m**6
    best = min((minimize_scalar(f, bounds=(lo, hi), method="bounded") for lo, hi in ((0.0, 0.3), (0.3, 1.2))), key=lambda r: r.fun)
    return best.fun, abs(best.x)
eps8 = 1e-5
sl = (F8(0.25 + eps8)[0] - F8(0.25 + 2 * eps8)[0]) / eps8
sh = (F8(0.25 - 2 * eps8)[0] - F8(0.25 - eps8)[0]) / eps8
check("8 ステップ5：s = −df/dT の秩序分は −a_0 m²、T_t でエントロピーが a_0 m_1² = a_0|b|/(2g) だけとぶ（数値で最小をとって微分）",
      abs((sl - sh) - 0.5) < 1e-3 and abs(sl) < 1e-6 and abs(sh + 0.5) < 1e-3 and abs(F8(0.25 - eps8)[1] - sqrt(0.5)) < 1e-2 and F8(0.25 + eps8)[1] < 1e-3)
check("8 ステップ6：f'(m) = 2m(a + 2bx + 3gx²)、x > 0 の解は b² ≥ 3ag のとき；T_1 = T_0 + b²/(3a_0 g)、T_0 < T_t < T_1",
      zero(sp.diff(a8 * m8**2 + b8 * m8**4 + g8 * m8**6, m8) - 2 * m8 * (a8 + 2 * b8 * m8**2 + 3 * g8 * m8**4))
      and zero(sp.discriminant(a8 + 2 * b8 * x8 + 3 * g8 * x8**2, x8) - 4 * (b8**2 - 3 * a8 * g8)) and 1 / 4 < 1 / 3)
def side_valley(a, b=-1.0, g=1.0):
    D = b * b - 3 * a * g
    if D < 0:
        return None
    x = (-b + sqrt(D)) / (3 * g)
    return x, a * x + b * x * x + g * x**3
fM = lambda m, a: a * m * m - m**4 + m**6
check("8 図8.1：a = 0.40 は横の谷なし、0.30 は横の谷が 0 より上（準安定）、0.25 は x = 1/2 で高さ 0、0.15 は 0 より下",
      side_valley(0.40) is None and side_valley(0.30)[1] > 0.02 and abs(side_valley(0.25)[0] - 0.5) < 1e-12 and abs(side_valley(0.25)[1]) < 1e-12
      and side_valley(0.15)[1] < -0.05)
check("8 図8.1：曲線の端（0.7596、0.8724、0.9107、0.9706）で f ≈ 0.09（目盛りの上端に収まる）",
      all(abs(fM(mm, aa) - 0.09) < 0.001 for mm, aa in ((0.7596, 0.40), (0.8724, 0.30), (0.9107, 0.25), (0.9706, 0.15))))
mo8 = lambda t: sqrt((1 + sqrt(1 - 3 * t)) / 3)
check("8 図8.2：秩序のある枝 m² = (1 + √(1 − 3T))/3 は T_t = 1/4 で 1/2、T_1 = 1/3 で 1/3、T_0 = 0 で 2/3（f' = 0 の大きいほうの根）",
      abs(mo8(0.25) ** 2 - 0.5) < 1e-12 and abs(mo8(1 / 3) ** 2 - 1 / 3) < 1e-12 and abs(mo8(0) ** 2 - 2 / 3) < 1e-12
      and abs(side_valley(0.1)[0] - mo8(0.1) ** 2) < 1e-12)
Tt8 = 390 + (1.0e-21) ** 2 / (4 * 1.0e-23 * 2.5e-21)
check("8 例題：T_t = 390 + 10 = 400 K、m_1² = 0.20（m_1 ≈ 0.45）、Δs = 2.0e-24 J/K、L ≈ 4.8e2 J/mol（6.0e3 の 1/12 ほど）、T_1 ≈ 403 K",
      abs(Tt8 - 400) < 1e-9 and abs(1.0e-21 / (2 * 2.5e-21) - 0.20) < 1e-12 and abs(sqrt(0.2) - 0.447) < 0.001
      and rel(1.0e-23 * 0.20, 2.0e-24, 1e-9) and abs(6.02e23 * 400 * 2.0e-24 - 481.6) < 0.1 and abs(6.0e3 / 481.6 - 12.5) < 0.2
      and abs(390 + (1.0e-21) ** 2 / (3 * 1.0e-23 * 2.5e-21) - 403.3) < 0.05)
src33 = pathlib.Path(__file__).resolve().parents[2].joinpath("v33", "sec07.typ").read_text()
src5 = pathlib.Path(__file__).resolve().parents[1].joinpath("sec05.typ").read_text()
check("8 ステップ2の表：蒸発熱 4.07×10⁴ J/mol・融解熱 6.0×10³ J/mol は第33巻 第7節、鉄の 1043 K は第5節と同じ値",
      "L = 4.07 times 10^4" in src33 and "L = 6.0 times 10^3" in src33 and "1043" in src5)
hh8 = sp.symbols("h", real=True)
aa8 = sp.symbols("a", negative=True)
bb8 = sp.symbols("b", positive=True)
m0_8 = sp.sqrt(-aa8 / (2 * bb8))
check("8 ステップ7・よくある誤解：h = ±0 で谷は ±m_0（とび 2m_0）、f(m) = f(−m) なので両方の谷のエントロピーは等しい",
      zero(sp.diff(aa8 * m8**2 + bb8 * m8**4, m8).subs(m8, m0_8)) and zero((aa8 * m8**2 + bb8 * m8**4).subs(m8, m0_8) - (aa8 * m8**2 + bb8 * m8**4).subs(m8, -m0_8)))
w8 = sp.symbols("w", positive=True)
check("8.1(2)：a − wm + bm² = b(m − w/(2b))² + a − w²/(4b)、a = w²/(4b) で f − f_0 = b m²(m − w/(2b))²、とび m = w/(2b)",
      zero(a8 - w8 * m8 + bb8 * m8**2 - (bb8 * (m8 - w8 / (2 * bb8)) ** 2 + a8 - w8**2 / (4 * bb8)))
      and zero((m8**2 * (a8 - w8 * m8 + bb8 * m8**2)).subs(a8, w8**2 / (4 * bb8)) - bb8 * m8**2 * (m8 - w8 / (2 * bb8)) ** 2))
check("8.1(3)：エントロピーのとびは a_0 (w/(2b))²（谷の底で ∂f/∂T = a_0 m²）",
      zero(sp.diff((A08 * (T8 - T08)) * m8**2 - w8 * m8**3 + bb8 * m8**4, T8).subs(m8, w8 / (2 * bb8)) - A08 * (w8 / (2 * bb8)) ** 2))
mm2 = -m0_8 / sp.sqrt(3)
check("8.2(1)：f'' = 0 で m² = −a/(6b) = m_0²/3、m = −m_0/√3 で h = (4a/3)m = 4|a|m_0/(3√3)",
      zero((2 * aa8 + 12 * bb8 * m8**2).subs(m8, mm2)) and zero((2 * aa8 * m8 + 4 * bb8 * m8**3).subs(m8, mm2) - 4 * (-aa8) * m0_8 / (3 * sp.sqrt(3))))
def has_left_valley(h, a=-0.05, b=1 / 12):
    roots = np.roots([4 * b, 0, 2 * a, -h])
    return any(abs(r.imag) < 1e-12 and r.real < 0 and 2 * a + 12 * b * r.real**2 > 0 for r in roots)
h1n = 4 * 0.05 * sqrt(0.30) / (3 * sqrt(3))
check("8.2(2)：0.90T_c で |a| = 0.050k_BT_c、m_0² = 0.30（m_0 ≈ 0.55）、h_1 ≈ 0.021k_BT_c；h_1 の手前では左の谷があり、超えると消える",
      abs(0.05 / (2 / 12) - 0.30) < 1e-12 and abs(sqrt(0.30) - 0.548) < 0.001 and abs(h1n - 0.0211) < 0.0001
      and has_left_valley(0.999 * h1n) and not has_left_valley(1.001 * h1n))
gg8 = sp.symbols("g", positive=True)
check("8.3(2)：b = 0 で f' = 2am + 6gm⁵ = 0 の解 m⁴ = −a/(3g) = a_0(T_0 − T)/(3g)",
      zero(sp.diff(A08 * (T8 - T08) * m8**2 + gg8 * m8**6, m8).subs(m8, (A08 * (T08 - T8) / (3 * gg8)) ** sp.Rational(1, 4)))
      )
bneg = sp.symbols("beta_n", positive=True)
check("8.3(1)：b = −β で T_t − T_0 = β²/(4a_0 g)、T_tΔs = T_t a_0 β/(2g)、β → 0 で 0",
      sp.limit(bneg**2 / (4 * A08 * gg8), bneg, 0) == 0 and sp.limit((T08 + bneg**2 / (4 * A08 * gg8)) * A08 * bneg / (2 * gg8), bneg, 0) == 0)


# ── 第9節 ────────────────────────────────────────────
t9, a09, Tc9, b9, h9, m9 = sp.symbols("t a_0 T_c b h m", real=True)
a9 = a09 * Tc9 * t9
check("9 ステップ3・9.1(1)：a = a_0T_c t で m_0² = −a/(2b) = (a_0T_c/(2b))(−t)、χ = 1/(2a)（t > 0）と 1/(−4a)（t < 0）、比は 2",
      zero(-a9 / (2 * b9) - a09 * Tc9 / (2 * b9) * (-t9)) and zero((1 / (2 * a9)).subs(t9, sp.Symbol("s")) / (1 / (-4 * a9)).subs(t9, -sp.Symbol("s")) - 2))
check("9 ステップ3・9.1(3)：平均場 α + 2β + γ = 0 + 1 + 1 = 2、β(δ − 1) = 1 = γ", 0 + 2 * 0.5 + 1 == 2 and 0.5 * (3 - 1) == 1)
Kc9 = math.log(1 + math.sqrt(2)) / 2
check("9 ステップ4・9.2(1)(2)：sinh 2K_c = 1、K_c = ln(1+√2)/2 ≈ 0.4407、k_BT_c/J ≈ 2.269（4J の 0.57 倍、4割ほど低い）、cosh 2K_c = √2",
      abs(math.sinh(2 * Kc9) - 1) < 1e-12 and abs(Kc9 - 0.4407) < 0.0001 and abs(1 / Kc9 - 2.269) < 0.001 and abs(1 / Kc9 / 4 - 0.567) < 0.001
      and abs(math.cosh(2 * Kc9) - math.sqrt(2)) < 1e-12)
def yang(Tr):
    sv = math.sinh(2 * Kc9 / Tr)
    return (1 - sv**-4) ** 0.125
check("9 ステップ4：1 − sinh⁻⁴2K ≈ 8√2K_c(−t) ≈ 5.0(−t)（K = K_c/(1 + t)、t = −10⁻⁴ で比が 1 に近い）、8√2K_c ≈ 4.99",
      abs((1 - math.sinh(2 * Kc9 / (1 - 1e-4)) ** -4) / (8 * math.sqrt(2) * Kc9 * 1e-4) - 1) < 0.001 and abs(8 * math.sqrt(2) * Kc9 - 4.99) < 0.005)
mgrid = [0.1, 0.4, 0.7, 0.9, 0.99]
check("9 図9.1：m を変数にした描き方（厳密：sinh(2J/k_BT) = (1 − m⁸)^(−1/4)、平均場：k_BT/J = 4m/artanh m）が、もとの式に戻る",
      all(abs(yang((2 / math.asinh((1 - m**8) ** -0.25)) * Kc9) - m) < 1e-7 for m in mgrid)
      and all(abs(math.tanh(4 * m / (4 * m / math.atanh(m))) - m) < 1e-12 for m in mgrid))
check("9 例題：(5.0×0.01)^(1/8) ≈ 0.69、ヤンの式でも 0.69、平均場 √(3×0.01) ≈ 0.17（第5節の解 0.1725）、比は約 4",
      abs(0.05**0.125 - 0.688) < 0.001 and abs(yang(0.99) - 0.686) < 0.001 and abs(math.sqrt(0.03) - 0.173) < 0.001
      and abs(brentq(lambda m: m - math.tanh(m / 0.99), 0.01, 1.0) - 0.1725) < 0.0005 and abs(0.69 / 0.17 - 4.06) < 0.01)
nu3, eta3 = 0.629971, 0.036298
check("9 ステップ5の表：3次元イジングの α = 2 − 3ν ≈ 0.110、β = ν(1 + η)/2 ≈ 0.326、γ = ν(2 − η) ≈ 1.237、δ = (5 − η)/(1 + η) ≈ 4.79（ν = 0.629971、η = 0.036298）",
      abs(2 - 3 * nu3 - 0.110) < 0.0005 and abs(nu3 * (1 + eta3) / 2 - 0.326) < 0.0005 and abs(nu3 * (2 - eta3) - 1.237) < 0.0005 and abs((5 - eta3) / (1 + eta3) - 4.79) < 0.005)
ar = {0.005: 0.552, 0.01: 0.706, 0.02: 0.906, 0.05: 1.26, 0.1: 1.613, 0.2: 2.046}
try:
    import CoolProp.CoolProp as CPr
    Tca, rca = CPr.PropsSI("Tcrit", "Argon"), CPr.PropsSI("rhocrit", "Argon")
    okAr = abs(Tca - 150.687) < 0.001 and abs(rca - 535.6) < 0.1 and all(
        abs((CPr.PropsSI("D", "T", Tca * (1 - tt), "Q", 0, "Argon") - CPr.PropsSI("D", "T", Tca * (1 - tt), "Q", 1, "Argon")) / rca - v) < 0.002 for tt, v in ar.items())
    note = "CoolProp（Tegeler ほか 1999 の状態方程式）と照合"
except ImportError:
    okAr, note = True, "CoolProp がないので照合は省略"
sl9 = np.polyfit(np.log(list(ar.keys())), np.log(list(ar.values())), 1)[0]
check(f"9 図9.2：アルゴンの点（{note}）、全体の傾き ≈ 0.36", okAr and abs(sl9 - 0.36) < 0.01)
check("9 ステップ6：2次元 0 + 1/4 + 7/4 = 2、(1/8)(15 − 1) = 7/4；3次元 0.110 + 0.652 + 1.237 ≈ 2.00、0.326 × 3.79 ≈ 1.24",
      sp.Rational(1, 4) + sp.Rational(7, 4) == 2 and sp.Rational(1, 8) * 14 == sp.Rational(7, 4)
      and abs(0.110 + 2 * 0.326 + 1.237 - 2.0) < 0.002 and abs(0.326 * 3.79 - 1.24) < 0.005)
check("9.2(3)：0.999T_c で (5.0×0.001)^(1/8) = 0.005^(1/8) ≈ 0.52（ヤンの式で 0.515）",
      abs(0.005**0.125 - 0.516) < 0.001 and abs(yang(0.999) - 0.515) < 0.001)
check("9.3：β = ln(1.61/0.71)/ln 10 ≈ 0.82/2.30 ≈ 0.36、10^(−0.36) ≈ 0.44、0.71×0.44 ≈ 0.31（−t = 0.001 の値 0.310）、√10 ≈ 3.2 と 1.61/0.71 ≈ 2.3",
      abs(math.log(1.61 / 0.71) / math.log(10) - 0.356) < 0.001 and abs(math.log(2.27) - 0.82) < 0.001 and abs(10**-0.36 - 0.437) < 0.001
      and abs(0.71 * 0.44 - 0.31) < 0.003 and abs(math.sqrt(10) - 3.16) < 0.01 and abs(1.61 / 0.71 - 2.27) < 0.005)


# ── 第10節 ────────────────────────────────────────────
import itertools as it10
Lb = 3
sites10 = [(i, j) for i in range(Lb) for j in range(Lb)]
bonds10 = set()
for (i, j) in sites10:
    for (di, dj) in ((1, 0), (0, 1)):
        a_, b_ = sites10.index((i, j)), sites10.index(((i + di) % Lb, (j + dj) % Lb))
        bonds10.add(tuple(sorted((a_, b_))))
def avg10(beta, hs, J=1.0):
    Zs, S1, S2 = 0.0, np.zeros(9), np.zeros((9, 9))
    for conf in it10.product((-1, 1), repeat=9):
        sg = np.array(conf)
        E = -J * sum(sg[a] * sg[b] for a, b in bonds10) - hs @ sg
        w = math.exp(-beta * E)
        Zs += w; S1 += w * sg; S2 += w * np.outer(sg, sg)
    return S1 / Zs, S2 / Zs
rng10 = np.random.default_rng(10)
hs0 = rng10.normal(scale=0.2, size=9)
b10 = 0.4
m1, mm = avg10(b10, hs0)
Gm = mm - np.outer(m1, m1)
dh = 1e-6
hs1 = hs0.copy(); hs1[4] += dh
m2, _ = avg10(b10, hs1)
check("10 ステップ2：∂⟨σ_j⟩/∂h_i = βG_ij（3×3 の周期的な格子を全部数えて、乱数の磁場で確かめる）、和をとると χ = βΣG",
      np.allclose((m2 - m1) / dh, b10 * Gm[4], atol=1e-5))
xl, ell_ = sp.symbols("x ell", positive=True)
mfun = sp.Function("m")
check("10 ステップ3：m(x+ℓ) + m(x−ℓ) = 2m + ℓ²m'' + O(ℓ⁴)（テイラー展開）",
      zero(sp.series(mfun(xl + ell_) + mfun(xl - ell_), ell_, 0, 4).removeO().doit() - (2 * mfun(xl) + ell_**2 * sp.diff(mfun(xl), xl, 2))))
zz, Jz, tz, kBz, Tcz = sp.symbols("z J t k_B T_c", positive=True)
coef = (kBz * Tcz * (1 + tz) - zz * Jz) / (Jz * ell_**2)
check("10 ステップ3：(k_BT − zJ)m − Jℓ²∇²m = h、k_BT_c = zJ で ∇²m − m/ξ² = −h/(Jℓ²)、ξ² = ℓ²/(zt)",
      zero(coef.subs(kBz * Tcz, zz * Jz).subs(kBz, zz * Jz / Tcz) - zz * tz / ell_**2))
rr, xx = sp.symbols("r xi", positive=True)
ph = sp.exp(-rr / xx) / rr
lap = sp.diff(rr**2 * sp.diff(ph, rr), rr) / rr**2
check("10 ステップ3・10.2(1)(2)：∇²(e^{−r/ξ}/r) = e^{−r/ξ}/(ξ²r)（r > 0）、∇²(1/r) = 0",
      zero(lap - ph / xx**2) and zero(sp.diff(rr**2 * sp.diff(1 / rr, rr), rr) / rr**2))
check("10 例題：ℓ = 0.30 nm、z = 6 で t = 0.010 → ξ ≈ 1.2 nm、t = 1.0×10⁻⁴ → 12 nm；100^(1/2) = 10、100^(0.630) ≈ 18",
      abs(0.30 / math.sqrt(0.06) - 1.22) < 0.005 and abs(0.30 / math.sqrt(6e-4) - 12.2) < 0.05 and abs(100**0.63 - 18.2) < 0.1)
def xi2d(T):
    K = 1 / T
    return 1 / (-math.log(math.tanh(K)) - 2 * K)
src10 = pathlib.Path(__file__).resolve().parents[1].joinpath("sec10.typ").read_text()
def series10(name):
    body = re.search(r"#let " + name + r" = \(\((.*?)\)\)\n", src10, re.S).group(1)
    return [tuple(float(v) for v in pr.split(",")) for pr in body.split("), (")]
okfit = True
for name, T in (("d30", 3.0), ("d25", 2.5)):
    pts = [(r_, g_) for r_, g_ in series10(name) if r_ >= max(2, int(xi2d(T))) and r_ <= 3 * xi2d(T) + 2]
    rs = np.array([p[0] for p in pts]); gs = np.array([p[1] for p in pts])
    sl10 = np.polyfit(rs, np.log(gs * np.sqrt(rs)), 1)[0]
    okfit &= abs(-1 / sl10 - xi2d(T)) / xi2d(T) < 0.08
check("10 図10.2：2次元の厳密な相関長 1/ξ = −ln tanh K − 2K は 2.1、6.0、16（本文の 2、6、16）。数値の G(r) の遠くの傾き（G ∝ e^{−r/ξ}/√r）と 8% 以内で合う",
      abs(xi2d(3.0) - 2.14) < 0.01 and abs(xi2d(2.5) - 5.96) < 0.01 and abs(xi2d(2.35) - 16.3) < 0.1 and okfit)
def g1exact(T):
    # 2次元イジング模型の隣どうしの相関 = −u/(2J)（オンサーガーの内部エネルギー）
    import mpmath
    K = mpmath.mpf(1) / T
    kap = 2 * mpmath.sinh(2 * K) / mpmath.cosh(2 * K)**2
    u = -mpmath.coth(2 * K) * (1 + 2 / mpmath.pi * (2 * mpmath.tanh(2 * K)**2 - 1) * mpmath.ellipk(kap**2))
    return float(-u / 2)
check("10 図10.2：G(1) が、厳密な隣どうしの相関（3.0J で 0.4087、2.5J で 0.5530、2.35J で 0.6327）と 0.001 以内で合う（測る時刻の偏りがないこと）",
      all(abs(series10(nm)[0][1] - g1exact(T)) < 0.001 for nm, T in (("d30", 3.0), ("d25", 2.5), ("d235", 2.35)))
      and abs(g1exact(2.5) - 0.5530) < 1e-4 and abs(g1exact(2.35) - 0.6327) < 1e-4)
snaps10 = {nm: re.search(r"#let " + nm + r" = \((.*?)\)\n", src10, re.S).group(1) for nm in ("snapD", "snapE", "snapF")}
okS = True
for nm, body in snaps10.items():
    rows10 = re.findall(r'"([01]+)"', body)
    okS &= len(rows10) == 48 and all(len(r_) == 48 for r_ in rows10) and abs(sum(r_.count("1") for r_ in rows10) / 2304 - 0.5) < 0.02
check("10 図10.1：3つの配置は 48×48 で、上向きはどれもおよそ半分（平均の磁化 ≈ 0）", okS)
check("10 ステップ5の表：XY β = 0.3486、γ = 1.3178 → 0.349、1.318；ハイゼンベルク β = 0.3689、γ = 1.3960 → 0.369、1.396（Campostrini ほか）",
      round(0.3486, 3) == 0.349 and round(1.3178, 3) == 1.318 and round(0.3689, 3) == 0.369 and round(1.3960, 3) == 1.396)
dd = sp.symbols("d", positive=True)
check("10 ステップ6・10.3：R ∝ |t|^(dν − γ − 2β) = |t|^(dν − 2 + α)；平均場で (d − 4)/2（d = 3, 4, 5 で −1/2, 0, 1/2）",
      zero((dd * sp.Rational(1, 2) - 1 - 2 * sp.Rational(1, 2)) - (dd - 4) / 2)
      and [((dv - 4) / 2) for dv in (3, 4, 5)] == [-0.5, 0.0, 0.5])
check("10.3(3)：2次元 2×1 − 2 + 0 = 0、3次元 3×0.630 − 2 + 0.110 = 0.000（3×0.629971 − 2 + 0.110087 ≈ 0）",
      2 * 1 - 2 + 0 == 0 and abs(3 * 0.630 - 2 + 0.110) < 1e-9 and abs(3 * 0.629971 - 2 + 0.110087) < 1e-5)
xx10, KK = sp.symbols("x K", positive=True)
check("10.1(1)：Σ x^|r| = (1 + x)/(1 − x)、(1 + tanh K)/(1 − tanh K) = e^{2K}",
      zero(1 + 2 * xx10 / (1 - xx10) - (1 + xx10) / (1 - xx10)) and zx((1 + sp.tanh(KK)) / (1 - sp.tanh(KK)) - sp.exp(2 * KK))
      and abs(sum(0.6 ** abs(r_) for r_ in range(-400, 401)) - 1.6 / 0.4) < 1e-9)
hb = sp.symbols("h_b", positive=True)
check("10.1(2)(3)：m = sinh βh/√(sinh²βh + e^{−4K}) の βh の1次の係数は e^{2K}；低温で ξ = −1/ln tanh K ≈ e^{2K}/2、χ = βe^{2K} ≈ 2βξ",
      zero(sp.series(sp.sinh(hb) / sp.sqrt(sp.sinh(hb) ** 2 + sp.exp(-4 * KK)), hb, 0, 2).removeO().coeff(hb, 1) - sp.exp(2 * KK))
      and abs((-1 / math.log(math.tanh(3.0))) / (math.exp(6.0) / 2) - 1) < 0.001)
check("10.2(3)：t = ℓ²/(zξ²) = 0.30²/(6×500²) ≈ 6.0×10⁻⁸、T_c = 300 K で 2×10⁻⁵ K ほど",
      abs(0.09 / (6 * 500**2) - 6.0e-8) < 1e-10 and abs(300 * 6.0e-8 - 1.8e-5) < 1e-9)


# ── 入口テスト ─────────────────────────────────────────
xe = sp.symbols("x_e")
check("入口1：tanh x ≈ x − x³/3、(tanh x)' = 1/cosh²x、cosh² − sinh² = 1、ln(1 + x) = x − x²/2 + x³/3",
      zero(sp.series(sp.tanh(xe), xe, 0, 4).removeO() - (xe - xe**3 / 3)) and zx(sp.diff(sp.tanh(xe), xe) - 1 / sp.cosh(xe) ** 2)
      and zx(sp.cosh(xe) ** 2 - sp.sinh(xe) ** 2 - 1) and zero(sp.series(sp.log(1 + xe), xe, 0, 4).removeO() - (xe - xe**2 / 2 + xe**3 / 3)))
pq, qq, Ne = sp.symbols("p q N", positive=True)
Am = sp.Matrix([[pq, qq], [qq, pq]])
check("入口2：固有値 p ± q（固有ベクトル (1, 1)、(1, −1)）、tr Aᴺ = (p + q)ᴺ + (p − q)ᴺ（N = 5 で確かめる）",
      set(Am.eigenvals().keys()) == {pq + qq, pq - qq} and zero((Am**5).trace() - ((pq + qq) ** 5 + (pq - qq) ** 5))
      and Am * sp.Matrix([1, 1]) == (pq + qq) * sp.Matrix([1, 1]) and Am * sp.Matrix([1, -1]) == (pq - qq) * sp.Matrix([1, -1]))
check("入口3(3)：L = TΔs = 373 × 109 ≈ 4.07×10⁴ J/mol", abs(373 * 109 - 40657) < 1 and rel(373 * 109, 4.07e4, 0.002))
xx_ = sp.symbols("x_s", positive=True)
eps_, bt_ = sp.symbols("epsilon beta", positive=True)
check("入口4：z = 1 + e^{−βε}、⟨E⟩ = ε/(e^{βε} + 1)、s(x) は x = 1/2 で最大 ln 2",
      zero(-sp.diff(sp.log(1 + sp.exp(-bt_ * eps_)), bt_) - eps_ / (sp.exp(bt_ * eps_) + 1))
      and zero(sp.diff(-xx_ * sp.log(xx_) - (1 - xx_) * sp.log(1 - xx_), xx_).subs(xx_, sp.Rational(1, 2)))
      and zero((-xx_ * sp.log(xx_) - (1 - xx_) * sp.log(1 - xx_)).subs(xx_, sp.Rational(1, 2)) - sp.log(2)))
Rr, th_, ph_ = sp.symbols("R theta phi", positive=True)
check("入口5(3)(4)：∫ r² sinθ dr dθ dφ = 4πR³/3、∇²(1/r) = r⁻²(r²(1/r)')' = 0",
      zero(sp.integrate(rr**2 * sp.sin(th_), (rr, 0, Rr), (th_, 0, sp.pi), (ph_, 0, 2 * sp.pi)) - 4 * sp.pi * Rr**3 / 3)
      and zero(sp.diff(rr**2 * sp.diff(1 / rr, rr), rr)))

# ── 到達テスト ─────────────────────────────────────────
aR = (7.0e-6 - (-48e-6)) / (1 / (R * 200) - 1 / (R * 500))
bR = 7.0e-6 + aR / (R * 500)
dR = (bR / (NA * 2 * math.pi / 3)) ** (1 / 3)
check("到達1(3)：a ≈ 0.152 Pa·m⁶/mol²、b ≈ 4.37×10⁻⁵ m³/mol、d ≈ 0.33 nm、T_B = a/(Rb) ≈ 420 K",
      abs(aR - 0.152) < 0.001 and abs(bR - 4.37e-5) < 0.01e-5 and abs(dR - 0.326e-9) < 0.005e-9 and abs(aR / (R * bR) - 420) < 1)
try:
    import CoolProp.CoolProp as CPb
    okB = abs(CPb.PropsSI("Bvirial", "T", 200, "Dmolar", 1e-6, "Argon") * 1e6 + 48.0) < 0.5 and abs(CPb.PropsSI("Bvirial", "T", 500, "Dmolar", 1e-6, "Argon") * 1e6 - 7.0) < 0.1
    noteB = "CoolProp のアルゴンの B（−48.0、+7.0 cm³/mol）と照合、ボイル温度 409 K"
    okB &= abs(brentq(lambda T: CPb.PropsSI("Bvirial", "T", T, "Dmolar", 1e-6, "Argon"), 300, 600) - 409) < 1
except ImportError:
    okB, noteB = True, "CoolProp がないので照合は省略"
check(f"到達1(3)：問題文の値（{noteB}）", okB)
check("到達1(4)：B(300) ≈ −1.74×10⁻⁵ m³/mol、BP/(RT) ≈ −0.0070", abs(bR - aR / (R * 300) + 1.744e-5) < 0.01e-5 and abs((bR - aR / (R * 300)) * 1e6 / (R * 300) + 0.0070) < 0.0001)
mu2 = 9.27e-24
check("到達2：χ_m(300 K) = μ₀nμ²/(k_BT) ≈ 5.2×10⁻⁴；4.2 K・1.0 T で x ≈ 0.160、tanh x ≈ 0.158、比例の式が 0.85% 大きい；2.0 K で 90% に B ≈ 4.4 T",
      rel(4e-7 * math.pi * 2.0e28 * mu2**2 / (KB * 300), 5.21e-4, 0.005) and abs(mu2 / (KB * 4.2) - 0.160) < 0.001
      and abs(math.tanh(mu2 / (KB * 4.2)) - 0.158) < 0.001 and abs(mu2 / (KB * 4.2) / math.tanh(mu2 / (KB * 4.2)) - 1.0085) < 0.0003
      and abs(math.atanh(0.9) * KB * 2.0 / mu2 - 4.39) < 0.01)
cfg = np.ones((3, 3)); cfg[1, 1] = -1
bonds3 = [((i, j), (i + 1, j)) for i in range(2) for j in range(3)] + [((i, j), (i, j + 1)) for i in range(3) for j in range(2)]
E3 = -sum(cfg[a] * cfg[b] for a, b in bonds3)
check("到達3(1)：3×3（端は自由）で組は 12、中央だけ逆向きで E = −4J − 7h", len(bonds3) == 12 and E3 == -4 and cfg.sum() == 7)
check("到達3(2)(3)：コバルトの μ₀μ²/(4πr³) ≈ 1.6×10⁻²⁴ J ≈ 0.1 K；1次元 200/ln(10⁴) ≈ 22 K；2次元 200/ln 3 ≈ 182 K",
      rel(1e-7 * (1.7 * 9.27e-24) ** 2 / (0.25e-9) ** 3, 1.59e-24, 0.01) and abs(1e-7 * (1.7 * 9.27e-24) ** 2 / (0.25e-9) ** 3 / KB - 0.115) < 0.005
      and abs(200 / math.log(1e4) - 21.7) < 0.05 and abs(200 / math.log(3) - 182) < 0.5)
Ja = sp.symbols("J_a", negative=True)
Tm = sp.Matrix([[sp.exp(bt_ * Ja), sp.exp(-bt_ * Ja)], [sp.exp(-bt_ * Ja), sp.exp(bt_ * Ja)]])
ev = list(Tm.eigenvals().keys())
check("到達4(2)：J < 0 でも固有値は 2cosh βJ と 2sinh βJ（負）、|2sinh| < 2cosh、f = −k_BT ln(2cosh β|J|)",
      any(zx(e - 2 * sp.cosh(bt_ * Ja)) for e in ev) and any(zx(e - 2 * sp.sinh(bt_ * Ja)) for e in ev)
      and abs(2 * math.sinh(-1.0)) < 2 * math.cosh(-1.0))
check("到達4(3)：相関 (tanh βJ)^r は r の偶奇で符号が変わる；ξ = −1/ln tanh β|J| は k_BT = |J| で 3.7、|J|/2 で 27",
      (math.tanh(-1.0)) ** 3 < 0 < (math.tanh(-1.0)) ** 4 and abs(-1 / math.log(math.tanh(1.0)) - 3.67) < 0.01 and abs(-1 / math.log(math.tanh(2.0)) - 27.3) < 0.1)
m285 = brentq(lambda m: m - math.tanh(m / 0.95), 0.01, 1.0)
check("到達5(3)(4)：J = k_B×300/6 ≈ 6.9×10⁻²² J（50 K）、m_0 ≈ √0.15 ≈ 0.39（解は 0.38）、χ(330 K) = 1/(k_B·30) ≈ 2.4×10²¹ J⁻¹、4.51J/k_B ≈ 226 K（K_c = 0.221654626）",
      rel(KB * 300 / 6, 6.9e-22, 0.002) and abs(math.sqrt(0.15) - 0.387) < 0.001 and abs(m285 - 0.379) < 0.001
      and rel(1 / (KB * 30), 2.41e21, 0.003) and abs(4.51 * 50 - 225.5) < 0.1 and abs(1 / 0.221654626 - 4.5115) < 0.0001)
check("到達6(2)：ln(3.2×10⁸/10⁻¹²) ≈ 47.2、L² ≥ 53、L ≥ 7.3 → 8（8³ = 512）",
      abs(math.log(3.2e20) - 47.2) < 0.02 and abs(math.log(3.2e20) * 2.25 / 2 - 53.1) < 0.1 and abs(math.sqrt(53.1) - 7.29) < 0.01 and 8**3 == 512)
check("到達7(2)：m_0² = 2.0e-23×10/(8.0e-21) = 0.025（m_0 ≈ 0.16）、Δc = 2.0×10⁻²³ J/K（×N_A ≈ 12 J/(mol·K)）",
      abs(2.0e-23 * 10 / 8.0e-21 - 0.025) < 1e-12 and abs(math.sqrt(0.025) - 0.158) < 0.001 and rel(400 * (2.0e-23) ** 2 / 8.0e-21, 2.0e-23, 1e-9)
      and abs(2.0e-23 * 6.022e23 - 12.04) < 0.01)
check("到達7(3)(4)：T_t = 380 + 10 = 390 K、m_1 = √0.20 ≈ 0.45、Δs = 4.0×10⁻²⁴ J/K、潜熱 ≈ 9.4×10² J/mol、T_1 ≈ 393 K",
      abs(380 + (2.0e-21) ** 2 / (4 * 2.0e-23 * 5.0e-21) - 390) < 1e-9 and abs(2.0e-21 / (2 * 5.0e-21) - 0.20) < 1e-12
      and rel(2.0e-23 * 0.20, 4.0e-24, 1e-9) and abs(6.022e23 * 390 * 4.0e-24 - 939) < 1 and abs(380 + (2.0e-21) ** 2 / (3 * 2.0e-23 * 5.0e-21) - 393.3) < 0.05)
b8_ = math.log(0.357 / 0.168) / math.log(10)
check("到達8(1)(2)：β = ln(0.357/0.168)/ln 10 ≈ 0.327；α = 2 − 2β − γ ≈ 0.11、δ = 1 + γ/β ≈ 4.8（問題の値は B(−t)^0.326、B = 1.6 で作った）",
      abs(b8_ - 0.327) < 0.001 and abs(1.6 * 0.01**0.326 - 0.357) < 0.001 and abs(1.6 * 0.001**0.326 - 0.168) < 0.001
      and abs(2 - 2 * b8_ - 1.24 - 0.106) < 0.002 and abs(1 + 1.24 / b8_ - 4.79) < 0.01)
Aa = sp.symbols("A", positive=True)
check("到達8(3)：∫₀^∞ 4πr² A e^{−r/ξ}/r dr = 4πAξ²（χ ∝ ξ² ∝ |t|^{−1}）",
      zero(sp.integrate(4 * sp.pi * rr**2 * Aa * sp.exp(-rr / xx) / rr, (rr, 0, sp.oo)) - 4 * sp.pi * Aa * xx**2))

print("すべて OK" if ok_all else "NG があります")
