#!/usr/bin/env python3
"""問題集 第21巻「マクスウェル方程式の完成」標準1〜8 の検算（乙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・ヒントと図の中の数値を、
解説の式をなぞらずに確かめる。式は SymPy で、値は数値（数値積分、乱数の場、円電流の足し合わせ）で確かめる。
使い方: python3 -B ja/problems/p21/checks/check_p21_hyojun.py   （各行が OK なら合格）"""
import math
import pathlib
import random
import re
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy import integrate, special

random.seed(2102)
np.random.seed(2102)
ok_all = True
HERE = pathlib.Path(__file__).resolve().parent.parent

MU0, EPS0, C = 1.26e-6, 8.85e-12, 3.0e8     # 問題集で使う値


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(e):
    return sp.simplify(sp.expand(sp.simplify(e))) == 0


def vzero(v):
    return all(zero(e) for e in v)


def close(a, b, rel=1e-6, ab=0.0):
    return abs(float(a) - float(b)) <= max(ab, rel * abs(float(b)))


def shown(val, txt):
    """原稿に書いた数 txt（"2.8e6" など）が、丸める前の値 val をその桁で四捨五入したものか。"""
    m, _, e = txt.partition("e")
    d = Decimal(repr(float(val))) / (Decimal(10) ** int(e or 0))
    return d.quantize(Decimal(m), rounding=ROUND_HALF_UP) == Decimal(m)


x, y, z, t = sp.symbols("x y z t", real=True)
s, r, a, b, d, h, R, A_, D, ell, N, n, k = sp.symbols("s r a b d h R A D ell N n k", positive=True)
mu0, eps0, q, I, Q, V, v, sig, L, qm = sp.symbols("mu0 epsilon0 q I Q V v sigma L q_m", positive=True)
c2 = 1 / (mu0 * eps0)
X = (x, y, z)


def grad(f):
    return sp.Matrix([sp.diff(f, u) for u in X])


def div(F):
    return sum(sp.diff(F[i], X[i]) for i in range(3))


def rot(F):
    return sp.Matrix([sp.diff(F[2], y) - sp.diff(F[1], z), sp.diff(F[0], z) - sp.diff(F[2], x),
                      sp.diff(F[1], x) - sp.diff(F[0], y)])


ex, ey, ez = sp.Matrix([1, 0, 0]), sp.Matrix([0, 1, 0]), sp.Matrix([0, 0, 1])

# ── 標準1　形の決まっていない2つの導体の放電 ─────────────────
rho0 = sp.symbols("rho0")
rh = rho0 * sp.exp(-sig * t / eps0)
check("標準1(1) ∂ρ/∂t = −(σ/ε0)ρ の解は ρ(0)e^{−σt/ε0} で、ρ(0) = 0 ならずっと 0",
      zero(sp.diff(rh, t) + sig / eps0 * rh) and rh.subs(rho0, 0) == 0)
Q0 = sp.symbols("Q0", positive=True)
Qt = Q0 * sp.exp(-sig * t / eps0)
check("標準1(1) Q(t) = Q0 e^{−σt/ε0} が dQ/dt = −σQ/ε0 を満たす", zero(sp.diff(Qt, t) + sig * Qt / eps0) and Qt.subs(t, 0) == Q0)
# 閉じた面の流束を、形の崩れた配置（点電荷3つ・外に2つ、楕円の面）で数値で確かめる
inn = [(0.2, 0.1, 0.0, 1.3), (-0.3, 0.0, 0.2, -0.4), (0.1, -0.2, -0.1, 0.9)]
out = [(2.5, 0.3, 0.1, -1.1), (-2.0, 1.5, 0.7, -0.7)]


def flux(chs, na=400, nb=400):
    th = (np.arange(na) + .5) * np.pi / na
    ph = (np.arange(nb) + .5) * 2 * np.pi / nb
    T, P = np.meshgrid(th, ph, indexing="ij")
    aa = (1.0, 0.8, 1.2)
    p = np.stack([aa[0] * np.sin(T) * np.cos(P), aa[1] * np.sin(T) * np.sin(P), aa[2] * np.cos(T)], -1)
    nn = np.stack([aa[1] * aa[2] * np.sin(T)**2 * np.cos(P), aa[0] * aa[2] * np.sin(T)**2 * np.sin(P), aa[0] * aa[1] * np.sin(T) * np.cos(T)], -1)
    f = 0
    for (x0, y0, z0, qq) in chs:
        dd = p - np.array([x0, y0, z0])
        f = f + qq * (dd * nn).sum(-1) / np.linalg.norm(dd, axis=-1)**3 / (4 * np.pi)
    return f.sum() * (np.pi / na) * (2 * np.pi / nb)


check("標準1(1) 囲んだ電荷だけで流束が決まる（中 1.8、外の電荷と面の形によらない）", close(flux(inn + out), 1.8, 1e-3))
ph1 = 1 / sp.sqrt(x**2 + y**2 + (z - 1)**2) - 2 / sp.sqrt((x - 1)**2 + y**2 + z**2)
E1 = -grad(ph1) * sp.exp(-sig * t / eps0)
check("標準1(2) div E = 0、rot E = 0、J + ε0∂E/∂t = 0（形の決まらない静電場の例で）",
      zero(div(E1)) and vzero(rot(E1)) and vzero(sig * E1 + eps0 * sp.diff(E1, t)))
e2 = (E1.T * E1)[0]
check("標準1(3) ∂u/∂t = −σE²", zero(sp.diff(eps0 * e2 / 2, t) + sig * e2))
Ez0 = sp.symbols("E_0", positive=True)
tt = sp.symbols("tt", positive=True)
heat = sp.integrate(sig * Ez0**2 * sp.exp(-2 * sig * tt / eps0), (tt, 0, sp.oo))
check("標準1(3) ∫σE0²e^{−2σt/ε0}dt = ε0E0²/2（はじめのエネルギー密度）", zero(heat - eps0 * Ez0**2 / 2))
thalf = eps0 / sig * sp.log(2)
heath = sp.integrate(sig * Ez0**2 * sp.exp(-2 * sig * tt / eps0), (tt, 0, thalf))
check("標準1(3) 電荷が半分になる時刻までに σE² を足すと、はじめのエネルギーの 3/4 倍（誤り1 は 1/2 倍）",
      zero(Qt.subs(t, thalf) - Q0 / 2) and zero(heath / (eps0 * Ez0**2 / 2) - sp.Rational(3, 4)) and zero(1 - Qt.subs(t, thalf) / Q0 - sp.Rational(1, 2)))
Cc = sp.symbols("C", positive=True)
Rr = V / (sig * Cc * V / eps0)
check("標準1(4) I = σCV/ε0、R = ε0/(σC)、RC = ε0/σ", zero(Rr * Cc - eps0 / sig))
check("標準1(4) 金属球 R = 1/(4πσa)、σ = 1.0e-2 S/m、a = 0.10 m で 80 Ω",
      zero(eps0 / (sig * 4 * sp.pi * eps0 * a) - 1 / (4 * sp.pi * sig * a)) and shown(1 / (4 * math.pi * 1e-2 * .1) / 10, "8.0"))
# 球のまわりの抵抗を、球殻の抵抗 dr/(4πσr²) の足し算で（別の道）
check("標準1(4) 球殻の抵抗を足しても 80 Ω", close(integrate.quad(lambda u: 1 / (4 * math.pi * 1e-2 * u * u), .1, np.inf)[0], 1 / (4 * math.pi * 1e-3)))
check("標準1 確かめ 平行板 R = d/(σA)、C = ε0A/d で RC = ε0/σ", zero(d / (sig * A_) * eps0 * A_ / d - eps0 / sig))
check("標準1 確かめ 極限 σ → 0 で Q → Q0、R → ∞", sp.limit(Qt.subs(t, tt), sig, 0) == Q0 and sp.limit(Rr, sig, 0) == sp.oo)
bad = sp.integrate(sig * Ez0**2 * sp.exp(-sig * tt / eps0), (tt, 0, sp.oo))
check("標準1 誤り1 e^{−σt/ε0} で減るとすると、熱は ε0E0² で2倍", zero(bad - 2 * heat))
check("標準1 誤り3 平行板の面積を2倍にすると C は2倍、R は半分、積は同じ",
      zero((d / (sig * 2 * A_)) * (eps0 * 2 * A_ / d) - eps0 / sig))

# ── 標準2　端のある導線 ────────────────────────────────
F2 = z / (s**2 * sp.sqrt(s**2 + z**2))
check("標準2(1) 与えた積分 2h/(s²√(s²+h²))", zero(sp.diff(F2, z) - (s**2 + z**2)**sp.Rational(-3, 2)) and zero(F2.subs(z, h) - F2.subs(z, -h) - 2 * h / (s**2 * sp.sqrt(s**2 + h**2))))
B2 = mu0 * I * h / (2 * sp.pi * s * sp.sqrt(s**2 + h**2))


def bs_num(s_, h_, m=20000):  # ベクトルのまま足す（μ0/4π = 1、I = 1）
    zz = (np.arange(m) + .5) * 2 * h_ / m - h_
    dl = np.zeros((m, 3)); dl[:, 2] = 2 * h_ / m
    rr = np.stack([np.full(m, s_), 0 * zz, -zz], 1)
    return (np.cross(dl, rr) / np.linalg.norm(rr, axis=1)[:, None]**3).sum(0)


bn = bs_num(0.7, 1.1)
check("標準2(1) ベクトルで足しても同じ大きさ、向きは +y（導線を囲む右ねじの向き）",
      close(bn[1], 2 * 1.1 / (0.7 * math.hypot(0.7, 1.1)), 1e-6) and abs(bn[0]) + abs(bn[2]) < 1e-12)
cosal = h / sp.sqrt(s**2 + h**2)
PhiE = -Q / eps0 * (1 - cosal)
# 流束を円板の上で直接積分
u = sp.symbols("u", positive=True)
Ezdisk = -2 * Q / (4 * sp.pi * eps0) * h / (u**2 + h**2)**sp.Rational(3, 2)
check("標準2(2) 円板の流束 −(Q/ε0)(1 − h/√(s²+h²))（円板の上で E_z を直接積分）",
      zero(sp.integrate(Ezdisk * 2 * sp.pi * u, (u, 0, s)) - PhiE))
Id = eps0 * sp.diff(PhiE, Q) * I
check("標準2(2) 変位電流 −I(1 − h/√(s²+h²))、アンペール-マクスウェルで (1) と同じ B",
      zero(Id + I * (1 - cosal)) and zero(mu0 * (I + Id) / (2 * sp.pi * s) - B2))
rat = (mu0 * I / (2 * sp.pi * s)) / B2
check("標準2(3) 変位電流を忘れると √(s²+h²)/h 倍、s = h で √2 ≈ 1.41、変位電流 −0.29I",
      zero(rat - sp.sqrt(s**2 + h**2) / h) and zero(rat.subs(s, h) - sp.sqrt(2)) and shown(math.sqrt(2), "1.41") and shown(1 - 1 / math.sqrt(2), "0.29"))
check("標準2(3) h → ∞ で μ0I/(2πs)、s ≫ h で μ0I(2h)/(4πs²)",
      zero(sp.limit(B2, h, sp.oo) - mu0 * I / (2 * sp.pi * s)) and sp.limit(B2 / (mu0 * I * 2 * h / (4 * sp.pi * s**2)), s, sp.oo) == 1)
# (4) 勾配の形の J は、ビオ-サバールの積分で0：点電荷2つの E を大きな球の中で数値積分するかわりに、
#     ∫E(r')×(r−r')/|r−r'|³ dV' = ∮…→ 点電荷1つの E について、軸の上の点を原点にとる対称性で確かめる（球対称な場 → どの点でも0）
check("標準2(4) 点電荷の E（球対称）を J に入れたビオ-サバールの積分は、点と電荷を結ぶ軸のまわりの対称性で0（方位角で足して確認）",
      np.allclose(sum(np.cross([math.cos(f), math.sin(f), .4], np.array([0, 0, 2.0]) - np.array([math.cos(f), math.sin(f), .4]))
                      for f in np.linspace(0, 2 * math.pi, 73)[:-1]), 0, atol=1e-10))
check("標準2 確かめ 極限 h → 0 で B → 0、変位電流 → −I", sp.limit(B2, h, 0) == 0 and zero(sp.limit(Id, h, 0) + I))
check("標準2 確かめ 別の面 袋を通る流束 Q/ε0 + Φ_E から、変位電流は I h/√(s²+h²)",
      zero(eps0 * sp.diff(Q / eps0 + PhiE, Q) * I - I * cosal))
wrong1 = (1 + (1 - 1 / math.sqrt(2))) * math.sqrt(2)
wrong2 = (1 - (1 - 1 / math.sqrt(2)) / 2) * math.sqrt(2)
check("標準2 誤り1 符号ちがいで s = h は 1.83 倍、s → ∞ で 2I の長い導線", shown(wrong1, "1.83") and sp.limit((I - Id) / I, s, sp.oo) == 2)
check("標準2 誤り2 片方の球だけだと s = h で 1.21 倍", shown(wrong2, "1.21"))

# ── 標準3　光の速さを測る ───────────────────────────────
Fe = eps0 * A_ * V**2 / (2 * d**2)
Iav = n * eps0 * A_ / d * V
Fm = mu0 * (N * Iav)**2 * ell / (2 * sp.pi * D)
check("標準3(1) 比 μ0ε0N²n²Aℓ/(πD)（V と d が消える）", zero(Fm / Fe - mu0 * eps0 * N**2 * n**2 * A_ * ell / (sp.pi * D)))
check("標準3(1) F_e は、相手の板の電場 E/2 が電荷 ε0EA を引く力と同じ", zero(Fe - (eps0 * (V / d) * A_) * (V / d) / 2))
Nn, nn_, Aa, ll, DD, ra = 200, 2.0e3, 0.040, 0.50, 0.020, 5.7e-7
G = (Nn * nn_)**2 * Aa * ll / (math.pi * DD)
check("標準3(2) (Nn)² = 1.6e11、Aℓ = 0.020、πD = 0.0628、G = 5.1e10、G/比 = 8.9e16、速さ 3.0e8 m/s",
      close((Nn * nn_)**2, 1.6e11) and close(Aa * ll, .020) and shown(math.pi * DD, "0.0628") and shown(G, "5.1e10")
      and shown(G / ra, "8.9e16") and shown(math.sqrt(G / ra), "3.0e8"))
Vv, dd = 2.0e3, 2.0e-3
Fe_n = EPS0 * (Vv / dd)**2 / 2 * Aa
Cn = EPS0 * Aa / dd
In = nn_ * Cn * Vv
Fm_n = MU0 * (Nn * In)**2 * ll / (2 * math.pi * DD)
check("標準3(3) E = 1.0e6 V/m、F_e = 0.18 N（0.177）、C = 1.77e-10 F、I = 7.1e-4 A（7.08e-4）",
      close(Vv / dd, 1e6) and shown(Fe_n, "0.18") and shown(Fe_n, "0.177") and shown(Cn, "1.77e-10") and shown(In, "7.1e-4") and shown(In, "7.08e-4"))
check("標準3(3) F_m = 1.0e-7 N（比からも、μ0 を使って直接でも）、質量 0.010 mg の重さ",
      shown(ra * Fe_n, "1.0e-7") and shown(Fm_n, "1.0e-7") and shown(Nn * In, "0.142") and shown(Fm_n / 9.8 * 1e6, "0.010"))
check("標準3(3) N か n を10倍にすると比は100倍。V を変えても比は同じで、力は V² に比例",
      zero((Fm / Fe).subs(N, 10 * N) - 100 * Fm / Fe) and zero((Fm / Fe).subs(n, 10 * n) - 100 * Fm / Fe) and zero(Fm.subs(V, k * V) - k**2 * Fm))
check("標準3(4) 電荷の数が k 倍 → ε0 は k² 倍、μ0 は 1/k² 倍で力は同じ、μ0ε0 は不変",
      zero((k * q)**2 / (4 * sp.pi * k**2 * eps0 * r**2) - q**2 / (4 * sp.pi * eps0 * r**2))
      and zero(mu0 / k**2 * (k * I)**2 - mu0 * I**2) and zero(k**2 * eps0 * mu0 / k**2 - eps0 * mu0))
check("標準3 確かめ 極限 n → 0 で F_m → 0、比は 1/D に比例", sp.limit(Fm, n, 0) == 0 and zero((Fm / Fe).subs(D, 2 * D) * 2 - Fm / Fe))
check("標準3 誤り1 F_e = QE とすると 2.1e8 m/s、誤り2 N² を N とすると 2.1e7 m/s（光の速さの10分の1より小さい）",
      shown(math.sqrt(G / 2 / ra), "2.1e8") and shown(math.sqrt(G / Nn / ra), "2.1e7") and math.sqrt(G / Nn / ra) < C / 10)
check("標準3 誤り3 時間の1/10だけ10倍の電流 → 平均は同じ、2乗の平均は10倍", close(0.1 * 10, 1) and close(0.1 * 100, 10))

# ── 標準4　もし磁荷があったら ─────────────────────────────
Fs = [sp.Function(nm)(x, y, z, t) for nm in ("Jx", "Jy", "Jz")]
Jm = sp.Matrix(Fs)
rmt = -div(Jm)   # ∂ρ_m/∂t（保存の式）
check("標準4(2) X = −μ0J_m で、右辺の発散 −μ0∂ρ_m/∂t + div X = 0", zero(-mu0 * rmt + div(-mu0 * Jm)))
check("標準4 誤り1 X = +μ0J_m だと −2μ0∂ρ_m/∂t が残る", zero(-mu0 * rmt + div(mu0 * Jm) + 2 * mu0 * rmt))
ze = sp.symbols("zeta", real=True)
w = ze / sp.sqrt(ze**2 + b**2)
# 磁荷の磁束を、円板の上で B_z を直接積分して確かめる
zp = sp.symbols("zp", positive=True)
ph_bel = sp.integrate(mu0 * qm / (4 * sp.pi) * zp / (u**2 + zp**2)**sp.Rational(3, 2) * 2 * sp.pi * u, (u, 0, b))
check("標準4(3) 磁荷の磁束（手前の距離 ζ' で (μ0q_m/2)(1 − ζ'/√)）", zero(ph_bel - (mu0 * qm / 2 * (1 + w)).subs(ze, -zp)))
Pm_b, Pm_a = mu0 * qm / 2 * (1 + w), -mu0 * qm / 2 * (1 - w)
LI = -mu0 * qm / 2 * (1 + w)
check("標準4(3) 面の直前 +μ0q_m/2、直後 −μ0q_m/2、とびは −μ0q_m", zero(Pm_b.subs(ze, 0) - mu0 * qm / 2) and zero(Pm_a.subs(ze, 0) + mu0 * qm / 2))
check("標準4(3) L I + Φ_m は、通る前 0、通ったあと −μ0q_m で一定。L I は面で −μ0q_m/2、最後に −μ0q_m",
      zero(LI + Pm_b) and zero(LI + Pm_a + mu0 * qm) and zero(LI.subs(ze, 0) + mu0 * qm / 2) and zero(sp.limit(LI, ze, sp.oo) + mu0 * qm)
      and sp.limit(LI, ze, -sp.oo) == 0)
g = sp.symbols("g", positive=True)
LIm = LI - LI.subs(ze, ze - g)
check("標準4(4) 棒磁石（+q_m と −q_m の組）では、L I ははじめも終わりも0、途中は負",
      sp.limit(LIm, ze, sp.oo) == 0 and sp.limit(LIm, ze, -sp.oo) == 0 and float(LIm.subs({mu0: 1, qm: 1, b: 1, g: 1.5, ze: .75})) < 0)
check("標準4 確かめ 極限 q_m → 0、L → ∞ で I → 0", sp.limit(-mu0 * qm / L, qm, 0) == 0 and sp.limit(-mu0 * qm / L, L, sp.oo) == 0)
check("標準4 誤り2 いまの法則（L I + Φ_m = 0）だと、面で L I が +μ0q_m とび、最後は0",
      zero((-Pm_a - (-Pm_b)).subs(ze, 0) - mu0 * qm) and sp.limit(-Pm_a, ze, sp.oo) == 0)

# ── 標準5　エネルギーの流れる速さ ───────────────────────────
E_, B_ = sp.symbols("E B", positive=True)
cs = 1 / sp.sqrt(mu0 * eps0)
u5 = eps0 * E_**2 / 2 + B_**2 / (2 * mu0)
check("標準5(1) cu − EB/μ0 = (c/2μ0)(E/c − B)²", zero(cs * u5 - E_ * B_ / mu0 - cs / (2 * mu0) * (E_ / cs - B_)**2))
okk = True
for _ in range(500):
    e, bb = np.random.normal(size=3), np.random.normal(size=3) * 10**random.uniform(-2, 2)
    okk &= np.linalg.norm(np.cross(e, bb)) <= (e @ e + bb @ bb) / 2 * (1 + 1e-12)
check("標準5(1) |S| ≤ cu（乱数の場で。c = μ0 = ε0 = 1）", okk)
Lam = sp.symbols("Lambda", positive=True)
Ec, Bc = V / (s * Lam), mu0 * (V / R) / (2 * sp.pi * s)
lnab = sp.log(b / a)
WE = sp.integrate(sp.expand(eps0 / 2 * (V / (s * Lam))**2 * 2 * sp.pi * s), (s, a, b))
WB = sp.integrate(sp.expand(1 / (2 * mu0) * Bc**2 * 2 * sp.pi * s), (s, a, b))
sub = {b: a * sp.exp(Lam)}
WE, WB = [sp.simplify(sp.expand_log(W_.subs(sub), force=True)) for W_ in (WE, WB)]
R0 = sp.sqrt(mu0 / eps0) * Lam / (2 * sp.pi)
check("標準5(2) W_E = πε0V²/ln(b/a)、W_B = μ0I²ln(b/a)/(4π)", zero(WE - sp.pi * eps0 * V**2 / Lam) and zero(WB - mu0 * (V / R)**2 * Lam / (4 * sp.pi)))
check("標準5(2) W_B/W_E = (R0/R)²、VI/W_E = 2cR0/R", zero(WB / WE - (R0 / R)**2) and zero(V**2 / R / WE - 2 * cs * R0 / R))
xx = R / R0
check("標準5(2) v_E = 2c(R/R0)/(1 + (R/R0)²)", zero(V**2 / R / (WE + WB) - 2 * cs * xx / (1 + xx**2)))
Sint = sp.simplify(sp.expand_log(sp.integrate(sp.expand(Ec * Bc / mu0 * 2 * sp.pi * s), (s, a, b)).subs(sub), force=True))
check("標準5(2) 断面で S を足すと VI", zero(Sint - V**2 / R))
f5 = lambda q_: 2 * q_ / (1 + q_ * q_)  # noqa: E731
check("標準5(3) R0 = 377/2π = 60 Ω。R = 60、600、6.0 Ω で 1、0.20、0.20 倍",
      shown(377 / (2 * math.pi), "60") and close(f5(1), 1) and shown(f5(10), "0.20") and shown(f5(.1), "0.20") and close(f5(10), f5(.1)))
check("標準5(3) R0 を丸めずに使っても 1.00、0.20、0.20", shown(f5(60 / 60.0), "1.00") and all(shown(f5(r_ / (377 / 2 / math.pi)), "0.20") for r_ in (600, 6.0)))
check("標準5(4) R = 600 Ω で W_E/W_B = 100、6.0 Ω で 1/100。R → 0・∞ で v_E → 0", close(10**2, 100) and close(.1**2, .01)
      and sp.limit(2 * xx / (1 + xx**2), R, 0) == 0 and sp.limit(2 * xx / (1 + xx**2), R, sp.oo) == 0)
check("標準5(4) V を一定にすると、R → 0 で仕事率は 1/R、W_B は 1/R² に比例。R → ∞ で仕事率は 0、W_E は変わらない",
      zero((V**2 / R).subs(R, R / 10) - 10 * V**2 / R) and zero(WB.subs(R, R / 10) - 100 * WB) and sp.limit(V**2 / R, R, sp.oo) == 0 and not WE.has(R))
check("標準5 確かめ E/(cB) = R/R0 で s によらない（= 2πR/(cμ0 ln(b/a))）", zero(Ec / (cs * Bc) - xx) and zero(Ec / (cs * Bc) - 2 * sp.pi * R / (cs * mu0 * Lam)))
WEn, WBn = math.pi * EPS0 * 60**2, MU0 * 1.0**2 / (4 * math.pi)
check("標準5 確かめ V = 60 V、R = 60 Ω：1.0 A、60 W、W_E = W_B = 1.0e-7 J/m、速さ 3.0e8 m/s",
      shown(WEn, "1.0e-7") and shown(WBn, "1.0e-7") and shown(60 / (WEn + WBn), "3.0e8") and close(60 / 2.0e-7, 3.0e8))
check("標準5 誤り1 磁場を忘れると R = 60 Ω で 2c、6.0 Ω で 20c", close(2 / 1, 2) and close(2 / .1, 20))
check("標準5 誤り2 R = 600 Ω で VI/c は本当の値の約5分の1（v_E/c = 0.198）", shown(f5(10), "0.198"))

# ── 標準6　ソレノイドの半分どうしの力 ─────────────────────────
B6 = sp.symbols("B_6", positive=True)
Tz = 1 / mu0 * (B6 * B6 - B6**2 / 2)
check("標準6(1) 面 z = 0 の流束 −πa²B²/(2μ0)", zero(-Tz * sp.pi * a**2 + sp.pi * a**2 * B6**2 / (2 * mu0)))
es, ep = sp.Matrix([1, 0, 0]), sp.Matrix([0, 1, 0])
check("標準6(3) e_φ×e_s = −e_z、e_φ×e_z = e_s。巻き線の e_φ 向きの電流の中の磁場は +z", ep.cross(es) == -ez and ep.cross(ez) == es)


def Af(sr, zr):  # 半径1の円電流（μ0I = 1）の A_φ
    m = 4 * sr / ((1 + sr)**2 + zr * zr)
    kk = math.sqrt(m)
    return 1 / (math.pi * kk) * math.sqrt(1 / sr) * ((1 - m / 2) * special.ellipk(m) - special.ellipe(m))


Lz = 60.0
psi = lambda sr, z0: 2 * math.pi * sr * integrate.quad(lambda q_: Af(sr, q_), z0, z0 + Lz, limit=400, points=[p for p in (z0 + .02, z0 + .1, z0 + 1, z0 + 10)])[0]  # noqa: E731
half = psi(1 - 1e-7, 0.0)
check("標準6(2) 数値：下半分だけの磁束は、端の円板で πa²B/2（円電流60個ぶんの長さで足す）", close(half / math.pi, .5, 1e-3))
check("標準6(2) 円板の上の B_z はどこでも B/2（s = 0.3、0.6、0.9 の円の中の磁束が πs²B/2）", all(close(psi(q_, 0.0), math.pi * q_**2 / 2, 2e-3) for q_ in (.3, .6, .9)))
top = psi(1 - 1e-7, 10.0)
check("標準6(3) 離れた面（z = 10a）を通る下半分の磁束は、入った分の1%より小さい", top / half < .01)
# 力を直接：F = K ∫B_s 2πa dz、B_s = −∂A/∂z を下半分で積分したもの = A(z) − A(z+L)
Fdir = 2 * math.pi * integrate.quad(lambda z_: Af(1 - 1e-7, z_) - Af(1 - 1e-7, z_ + Lz), 0, Lz, limit=600, points=[1e-4, 1e-2, .1, 1, 10])[0]
check("標準6(3) 数値：巻き線にはたらく力を直接足しても πa²B²/(2μ0)（μ0 = B = a = 1）", close(Fdir, math.pi / 2, 2e-2))
pr = 3.0**2 / (2 * MU0)
check("標準6(4) 単位面積あたり 3.6e6 Pa（3.57e6）、大気圧の36倍、面積 0.785 m²、F = 2.8e6 N、約290トン",
      shown(pr, "3.6e6") and shown(pr, "3.57e6") and shown(pr / 1e5, "36") and shown(math.pi * .25, "0.785") and shown(pr * math.pi * .25, "2.8e6")
      and shown(pr * math.pi * .25 / 9.8 / 1e3 / 10, "29"))
gx = sp.symbols("gx", positive=True)
check("標準6 確かめ 磁束（B）を一定にして gx だけ引き離すと、増えるエネルギーは F·gx",
      zero(sp.diff(B6**2 / (2 * mu0) * sp.pi * a**2 * (ell + gx), gx) - sp.pi * a**2 * B6**2 / (2 * mu0)))


def mut(gp):  # 2つの半分（長さ Lz、μ0 = K = a = 1）の相互作用のエネルギー。すき間 gp
    return integrate.quad(lambda w_: 2 * math.pi * Af(1 - 1e-7, w_) * min(w_ - gp, 2 * Lz + gp - w_), gp, 2 * Lz + gp,
                          limit=800, points=[gp + .01, gp + .1, gp + 1, gp + Lz])[0]


check("標準6 確かめ 電流を一定にして引き離すと、磁場のエネルギーは減る（F·gx にあたる大きさ）", close((mut(.02) - mut(0)) / .02, -math.pi / 2, 5e-2))
check("標準6 誤り1 磁束を πa²B とすると2倍の 5.6e6 N", shown(2 * pr * math.pi * .25, "5.6e6"))
check("標準6 もう一歩 1.0 T で 1 cm² あたり約 40 N", shown(1 / (2 * MU0) * 1e-4, "40"))
# 図2の流線：原稿の座標が、同じ流束関数の値の上にある（z > 0 と、巻き線の外の部分）
src = (HERE / "hyojun06-ans.typ").read_text()
for nm in ("l25", "l50", "l69", "l80", "l92"):
    pts = [tuple(map(float, p)) for p in re.findall(r"\((-?[\d.]+), (-?[\d.]+)\)", re.search(rf"#let {nm} = (.*)", src).group(1))]

    def psih(p):
        sr, zz = abs(p[0]), p[1]
        f_ = lambda q_: Af(sr, q_)  # noqa: E731
        lo, hi = zz, zz + 40.0
        br = [q_ for q_ in (-1, -.1, 0, .1, 1, 5) if lo < q_ < hi]
        return sr * integrate.quad(f_, lo, hi, limit=400, points=br)[0]
    vals = [psih(p) for p in pts if abs(abs(p[0]) - 1) > .01]
    check(f"標準6 図2 流線 {nm} は、磁束の値が一定の線の上にある（ずれ {(max(vals) - min(vals)) / vals[0]:.3f}）", (max(vals) - min(vals)) / vals[0] < .06)
    if nm in ("l25", "l50", "l69"):
        side = [pts[i][1] for i in range(len(pts) - 1) if pts[i][0] < 1 <= pts[i + 1][0]]
        check(f"標準6 図2 {nm} は円板を通り、z > 0 で側面 s = 1 を外へ横切る", side and side[0] > 0)
    else:
        check(f"標準6 図2 {nm} は、面 z = 0 に着く前に下半分の側面から抜ける", all(not (abs(p[0]) < 1 and p[1] > 0) for p in pts))

# ── 標準7　解が1つである理由 ──────────────────────────────
okk = True
for _ in range(100):
    nh = np.random.normal(size=3); nh /= np.linalg.norm(nh)
    okk &= abs(np.cross(random.gauss(0, 1) * nh, np.random.normal(size=3)) @ nh) < 1e-12
    okk &= abs(np.cross(np.random.normal(size=3), random.gauss(0, 1) * nh) @ nh) < 1e-12
check("標準7(2)(4) e ∥ n（または b ∥ n）なら (e×b)·n = 0", okk)
ef = sp.Matrix([sp.Function(nm)(x, y, z, t) for nm in ("e1", "e2", "e3")])
bf = sp.Matrix([sp.Function(nm)(x, y, z, t) for nm in ("b1", "b2", "b3")])
et = (rot(bf) - mu0 * sig * ef) / (mu0 * eps0)     # 回転の式から決まる ∂e/∂t
bt = -rot(ef)
ut = eps0 * (ef.T * et)[0] + (bf.T * bt)[0] / mu0
check("標準7(2)(3) ∂u/∂t + div(e×b)/μ0 = −σe²（2つの回転の式だけから）", zero(ut + div(ef.cross(bf)) / mu0 + sig * (ef.T * ef)[0]))
e0, c_ = sp.symbols("e0 c", positive=True)
om = sp.pi * c_ / ell
ew = sp.Matrix([e0 * sp.sin(sp.pi * z / ell) * sp.cos(om * t), 0, 0])
bw = sp.Matrix([0, -e0 / c_ * sp.cos(sp.pi * z / ell) * sp.sin(om * t), 0])
check("標準7 確かめ 例の e、b が (1) の4つの式を満たし、両端で e = 0",
      zero(div(ew)) and zero(div(bw)) and vzero(rot(ew) + sp.diff(bw, t)) and vzero(rot(bw) - sp.diff(ew, t) / c_**2)
      and ew[0].subs(z, 0) == 0 and zero(ew[0].subs(z, ell)))
Ww = sp.integrate(eps0 / 2 * (ew[0]**2 + c_**2 * bw[1]**2), (z, 0, ell))
check("標準7 確かめ 面積あたりのエネルギーは ε0e0²ℓ/4 で一定", zero(Ww - eps0 * e0**2 * ell / 4))

# ── 標準8　2つのベクトルポテンシャル ─────────────────────────
zt = z - v * t
rt = sp.sqrt(x**2 + y**2 + zt**2)
rv = sp.Matrix([x, y, zt])
vv = v * ez
K1 = mu0 * q / (4 * sp.pi)
phi = q / (4 * sp.pi * eps0 * rt)
A1 = K1 * vv / rt
vr = v * zt / rt        # v·r̂
A2 = K1 / 2 / rt * (vv + vr * rv / rt)
check("標準8 準備 ∂/∂t = −v·∇、∇(1/r) = −r/r³", zero(sp.diff(1 / rt, t) + v * sp.diff(1 / rt, z)) and vzero(grad(1 / rt) + rv / rt**3))
check("標準8(1) div A1 = −(μ0q/4π)(v·r̂)/r²、μ0ε0∂φ/∂t はその逆符号、足して0",
      zero(div(A1) + K1 * vr / rt**2) and zero(mu0 * eps0 * sp.diff(phi, t) - K1 * vr / rt**2))
check("標準8(1) rot A1 = (μ0/4π) q v×r̂/r²", vzero(rot(A1) - K1 * vv.cross(rv) / rt**3))
check("標準8(2) div(v/r) = −(v·r̂)/r²、div((v·r)r/r³) = +(v·r̂)/r²、div A2 = 0",
      zero(div(vv / rt) + vr / rt**2) and zero(div(v * zt * rv / rt**3) - vr / rt**2) and zero(div(A2)))
chi = -K1 / 2 * vr
check("標準8(2) ∇(v·r̂) = (v − (v·r̂)r̂)/r、A2 = A1 + ∇χ、rot A2 = rot A1",
      vzero(grad(vr) - (vv - vr * rv / rt) / rt) and vzero(A2 - A1 - grad(chi)) and vzero(rot(A2) - rot(A1)))
at = lambda F, p: F.subs({t: 0, x: p[0], y: p[1], z: p[2]})  # noqa: E731
check("標準8(2) 真正面で1倍、真横で1/2倍、斜め45°では向きが変わる",
      vzero(at(A2 - A1, (0, 0, 2))) and vzero(at(A2 - A1 / 2, (3, 0, 0))) and not zero(at(A2, (1, 0, 1))[0]))
sin2 = (x**2 + y**2) / rt**2
check("標準8(3) ∂(v·r̂)/∂t = −v² sin²θ/r、φ' = φ(1 − (v²/2c²) sin²θ)",
      zero(sp.diff(vr, t) + v**2 * sin2 / rt) and zero((phi - sp.diff(chi, t)) / phi - 1 + mu0 * eps0 * v**2 / 2 * sin2))
dA = sp.diff(A1, t)
check("標準8(3) |∂A1/∂t| ≤ μ0qv²/(4πr²) で、クーロンの電場の v²/c² 倍以下",
      zero(sp.sqrt(sp.simplify((dA.T * dA)[0])) - K1 * v**2 * sp.Abs(zt) / rt**3) and zero(K1 * v**2 / r**2 / (q / (4 * sp.pi * eps0 * r**2)) - v**2 * mu0 * eps0))
dA2 = sp.diff(A2, t)
check("標準8(3) |∂A2/∂t| = (μ0qv²/8πr²)|1 − 3cos²θ| で、μ0qv²/(4πr²) 以下",
      zero((dA2.T * dA2)[0] - (K1 / 2 * v**2 / rt**2 * (1 - 3 * zt**2 / rt**2))**2) and max(abs(1 - 3 * q_ / 100) for q_ in range(101)) <= 2)
check("標準8(3) v = 3.0e6 m/s で v/c = 0.010、最大 5.0e-5", close(3.0e6 / C, .010) and close((3.0e6 / C)**2 / 2, 5.0e-5))
A1n, phn = 1.26e-6 / (4 * math.pi) * 1e-6 * 3e6 / .1, 1e-6 / (4 * math.pi * EPS0 * .1)
check("標準8 確かめ A1 = 3.0e-6 T·m、φ = 9.0e4 V、φv/c² = 3.0e-6 T·m", shown(A1n, "3.0e-6") and shown(phn, "9.0e4") and shown(phn * 3e6 / C**2, "3.0e-6")
      and vzero(A1 - phi * vv * mu0 * eps0))
check("標準8 確かめ 極限 v → 0 で A1、A2、χ → 0", all(sp.limit(e, v, 0) == 0 for e in (A1[2], A2[0], A2[2], chi)))
check("標準8 誤り2 div(r̂/r²) = 0、div(r̂/r) = 1/r²、∇(v·r̂)·r̂ = 0", zero(div(rv / rt**3)) and zero(div(rv / rt**2) - 1 / rt**2) and zero((grad(vr).T * rv)[0]))
# もう一歩：一定の速さの電荷のローレンツゲージの φ は q/(4πε0)/√(z̃² + (1 − β²)s²)
bet = sp.symbols("beta", positive=True)
rho2 = x**2 + y**2
phL = 1 / sp.sqrt(zt**2 + (1 - bet**2) * rho2)
check("標準8 もう一歩 正しい φ は2次まで 1 + (v²/2c²) sin²θ 倍で、波動方程式を満たす",
      zero(sp.series(phL * rt, bet, 0, 4).removeO() - 1 - bet**2 / 2 * sin2)
      and zero(sum(sp.diff(phL, u_, 2) for u_ in X) - (bet / v)**2 * sp.diff(phL, t, 2)))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
