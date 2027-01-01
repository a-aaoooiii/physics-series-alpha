"""問題集 第51巻（/tmp/plans/p51.md）と読み物 第51巻（/tmp/plans/r51.md）の目次案に書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。式はなるべく、ねらいの道すじとは別の方法（生成消滅演算子を
行列で作る、数値で積分する、状態を全部数える、時間発展を行列で追う）で確かめる。"""
import itertools
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad
from scipy.linalg import expm

pi = math.pi
al = 1 / 137.0
hbar = 1.055e-34
hbar_eV = 6.582e-16
hc = 197.3  # MeV fm = eV nm
c0 = 2.998e8
eps0 = 8.854e-12
qe = 1.602e-19
ng = 0
rng = np.random.default_rng(51)


def check(name, cond):
    global ng
    ok = bool(cond)
    print(("OK " if ok else "NG ") + name)
    if not ok:
        ng += 1


def rel(a, b, tol=0.01):
    return abs(a - b) <= tol * abs(b)


def near(a, b, tol=1e-9):
    return np.max(np.abs(np.asarray(a) - np.asarray(b))) < tol


def zero(ex):
    return sp.simplify(sp.expand(ex)) == 0


# ── 道具：ボースとフェルミの演算子の行列
def bos(N):
    return np.diag(np.sqrt(np.arange(1, N)), 1).astype(complex)


def kron(*ms):
    r = np.array([[1.0 + 0j]])
    for m_ in ms:
        r = np.kron(r, m_)
    return r


def dag(m_):
    return m_.conj().T


def com(a_, b_):
    return a_ @ b_ - b_ @ a_


def acom(a_, b_):
    return a_ @ b_ + b_ @ a_


s1 = np.array([[0, 1], [0, 0]], complex)  # |0><1|
sz = np.diag([1, -1]).astype(complex)
I2 = np.eye(2, dtype=complex)


def fermi(n):
    """n 個の状態のフェルミ型の消滅演算子（前の状態の (-1)^N をかける）"""
    return [kron(*([sz] * j + [s1] + [I2] * (n - 1 - j))) for j in range(n)]


t, x = sp.symbols("t x", real=True)
k, m, w, A, B = sp.symbols("k m omega A B", positive=True)

# ═══ 基本1 電荷をためるのに、最低いくらかかるか
fr, fi, dr, di = sp.symbols("fr fi dr di", real=True)
ph, dph = fr + sp.I * fi, dr + sp.I * di
j0 = sp.I * (sp.conjugate(ph) * dph - ph * sp.conjugate(dph))
check("基本1 |φ̇ ± imφ|² = |φ̇|² + m²|φ|² ∓ m j⁰（どちらも0以上 → 密度で |φ̇|²+m²|φ|² ≥ m|j⁰|）",
      all(zero(sp.expand((dph + s_ * sp.I * m * ph) * sp.conjugate(dph + s_ * sp.I * m * ph)
                         - (dph * sp.conjugate(dph) + m**2 * ph * sp.conjugate(ph) - s_ * m * j0))) for s_ in (1, -1)))
W = sp.sqrt(k**2 + m**2)


def dens(f):
    f_ = sp.conjugate(f)
    H_ = sp.diff(f, t) * sp.diff(f_, t) + sp.diff(f, x) * sp.diff(f_, x) + m**2 * f * f_
    J_ = sp.I * (f_ * sp.diff(f, t) - f * sp.diff(f_, t))
    return sp.simplify(H_), sp.simplify(J_)


H1, J1 = dens(A * sp.exp(sp.I * (k * x - W * t)))
check("基本1 進む波 A e^{i(kx−ωt)}：密度 2ω²A²、電荷 2ωA²、比 H/(m|Q|) = ω/m", zero(H1 - 2 * W**2 * A**2) and zero(J1 - 2 * W * A**2) and zero(H1 / (m * J1) - W / m))
H2, J2 = dens(A * sp.cos(k * x) * sp.exp(-sp.I * W * t))
Lx = 2 * sp.pi / k
r2 = sp.simplify(sp.integrate(sp.expand(H2.rewrite(sp.cos)), (x, 0, Lx)) / sp.integrate(sp.expand(J2.rewrite(sp.cos)), (x, 0, Lx)) / m)
check("基本1 止まった波 A cos kx e^{−iωt} も、箱で足すと比は ω/m", zero(r2 - W / m))
check("基本1 k = m なら比は √2 = 1.41、速さ k/ω = 0.71 のローレンツ因子と同じ", rel(math.sqrt(2), 1 / math.sqrt(1 - 0.5), 1e-12) and rel(1 / math.sqrt(2), 0.71))
check("基本1 π中間子で電荷 +3 の最低エネルギー 3×139.57 = 418.7 MeV、対を1組足すと 697.9 MeV", rel(3 * 139.57, 418.7, 1e-4) and rel(5 * 139.57, 697.9, 1e-4))

# ═══ 基本2 場の波は、どれだけの運動量を運ぶか
f = A * sp.cos(k * x - W * t) + B * sp.cos(k * x + W * t)
ed = (sp.diff(f, t)**2 + sp.diff(f, x)**2 + m**2 * f**2) / 2
pd = -sp.diff(f, t) * sp.diff(f, x)
av = lambda q_: sp.simplify(sp.integrate(sp.expand(sp.expand_trig(q_)), (x, 0, Lx)) / Lx)
u_, p_ = av(ed), av(pd)
check("基本2 2つの波：u = ½ω²(A²+B²)、p = ½ωk(A²−B²)（時刻によらない）", zero(u_ - W**2 * (A**2 + B**2) / 2) and zero(p_ - W * k * (A**2 - B**2) / 2))
NA, NB = W * A**2 / 2, W * B**2 / 2
check("基本2 u = ω(N_A+N_B)、p = k(N_A−N_B)、u²−p² = m²(N_A+N_B)² + 4k²N_A N_B", zero(u_ - W * (NA + NB)) and zero(p_ - k * (NA - NB)) and zero(u_**2 - p_**2 - m**2 * (NA + NB)**2 - 4 * k**2 * NA * NB))
check("基本2 p/u = k/ω = dω/dk < 1、ω/k > 1", zero(sp.diff(W, k) - k / W))
check("基本2 k = m：k/ω = 0.71、ω/k = 1.41", rel(1 / math.sqrt(2), 0.71) and rel(math.sqrt(2), 1.41))

# ═══ 基本3 細いすき間の中では、質量0の場も重くなる
kk, dd, y, z = sp.symbols("k_x d y z", positive=True)
n = sp.symbols("n", positive=True, integer=True)
g_ = sp.sin(n * sp.pi * z / dd) * sp.cos(kk * x - sp.sqrt(kk**2 + (n * sp.pi / dd)**2) * t)
check("基本3 sin(nπz/d) の波は波動方程式と端の条件を満たし、ω² = k² + (nπ/d)²",
      zero(sp.diff(g_, t, 2) - sp.diff(g_, x, 2) - sp.diff(g_, z, 2)) and g_.subs(z, 0) == 0 and sp.simplify(g_.subs(z, dd)) == 0)
m1 = pi * 197.3e-9 / 1e-2  # eV
check("基本3 d = 1.0 cm：m_1 = πħc/d = 6.2×10⁻⁵ eV、振動数 15 GHz", rel(m1, 6.2e-5) and rel(m1 / (2 * pi * hbar_eV), 15e9, 0.01))
check("基本3 2周めは2倍 1.2×10⁻⁴ eV", rel(2 * m1, 1.24e-4))
ell = 2 * pi * hc / 1.0e6 * 1e-15
check("基本3 丸まった方向の周 ℓ：m_1 = 2πħc/ℓ > 1 TeV なら ℓ < 1.2×10⁻¹⁸ m", rel(ell, 1.24e-18, 0.005))
check("基本3 陽子の大きさ 約10⁻¹⁵ m の約1000分の1", rel(ell / 1e-15, 1.24e-3, 0.01))

# ═══ 基本4 3つの保存量は、場の何を動かすか（1次元の輪、k = ±1、各3段までの行列）
Nb = 4
ab = bos(Nb)
idb = np.eye(Nb, dtype=complex)
ops = [kron(*[ab if i == j else idb for i in range(4)]) for j in range(4)]  # a(+1), a(-1), b(+1), b(-1)
ks = [1, -1, 1, -1]
om1 = math.sqrt(1 + 0.7**2)
Hm = sum(om1 * dag(o) @ o for o in ops)
Pm = sum(ks[j] * dag(ops[j]) @ ops[j] for j in range(4))
Qm = sum((1 if j < 2 else -1) * dag(ops[j]) @ ops[j] for j in range(4))
nrm = 1 / math.sqrt(2 * om1 * 2 * pi)


def phi(x_, t_=0.0):
    r = 0
    for j in range(2):
        r = r + nrm * (ops[j] * np.exp(1j * (ks[j] * x_ - om1 * t_)) + dag(ops[j + 2]) * np.exp(-1j * (ks[j + 2] * x_ - om1 * t_)))
    return r


h_ = 1e-5
x0 = 0.37
dphx = (phi(x0 + h_) - phi(x0 - h_)) / (2 * h_)
dpht = (phi(x0, h_) - phi(x0, -h_)) / (2 * h_)
check("基本4 [H,φ] = −iφ̇、[P,φ] = i∂φ、[Q,φ] = −φ", near(com(Hm, phi(x0)), -1j * dpht, 1e-6) and near(com(Pm, phi(x0)), 1j * dphx, 1e-6) and near(com(Qm, phi(x0)), -phi(x0)))
ex = lambda M_, s_: np.diag(np.exp(1j * s_ * np.real(np.diag(M_))))
check("基本4 e^{−iPs}φ(x)e^{iPs} = φ(x+s)、e^{iHt}φe^{−iHt} = φ(x,t)、e^{iθQ}φe^{−iθQ} = e^{−iθ}φ",
      near(ex(Pm, -0.8) @ phi(x0) @ ex(Pm, 0.8), phi(x0 + 0.8)) and near(ex(Hm, 1.3) @ phi(x0) @ ex(Hm, -1.3), phi(x0, 1.3)) and near(ex(Qm, 0.6) @ phi(x0) @ ex(Qm, -0.6), np.exp(-0.6j) * phi(x0)))
vac = np.zeros(Nb**4, complex)
vac[0] = 1
g2 = [vac.conj() @ phi(a_) @ dag(phi(b_)) @ vac for a_, b_ in ((0.2, 1.0), (1.2, 2.0), (-0.5, 0.3))]
check("基本4 ⟨0|φ(x)φ†(y)|0⟩ は x − y だけで決まる", near(g2[0], g2[1]) and near(g2[0], g2[2]))
bvec = phi(x0) @ vac
check("基本4 φ|0⟩ は電荷 −1（反粒子1つ）だけ", near(Qm @ bvec, -bvec))

# ═══ 基本5 真空の電場は、どのくらい強いか
q_ = sp.symbols("q", positive=True)
l_ = sp.symbols("ell", positive=True)
gx = sp.exp(-x**2 / (2 * l_**2)) / sp.sqrt(2 * sp.pi) / l_
check("基本5 重み e^{−r²/(2ℓ²)}/(2πℓ²)^{3/2} のフーリエ変換は e^{−k²ℓ²/2}（1方向で）", zero(sp.integrate(gx * sp.cos(k * x), (x, -sp.oo, sp.oo)) - sp.exp(-k**2 * l_**2 / 2)))
I5 = sp.integrate(q_**3 * sp.exp(-q_**2 * l_**2), (q_, 0, sp.oo))
check("基本5 ⟨E_ℓ²⟩ = (1/2π²)∫k³e^{−k²ℓ²}dk = 1/(4π²ℓ⁴)", zero(I5 / (2 * sp.pi**2) - 1 / (4 * sp.pi**2 * l_**4)))
E0 = lambda L_: math.sqrt(hbar * c0 / eps0) / (2 * pi * L_**2)
check("基本5 SI：√(ħc/ε0) = 5.98×10⁻⁸ V·m、ℓ = 100 nm で 9.5×10⁵ V/m、1 µm で 9.5×10³ V/m", rel(math.sqrt(hbar * c0 / eps0), 5.98e-8, 0.002) and rel(E0(1e-7), 9.5e5) and rel(E0(1e-6), 9.5e3))
Ec = qe / (4 * pi * eps0 * (0.0529e-9)**2)
check("基本5 水素の a0 での陽子の電場 5.1×10¹¹ V/m。ℓ = a0 の真空の電場 3.4×10¹² V/m はその 6.6 倍 = 2/e（e = 0.303）", rel(Ec, 5.14e11) and rel(E0(0.0529e-9), 3.4e12) and rel(E0(0.0529e-9) / Ec, 6.6) and rel(2 / math.sqrt(4 * pi * al), 6.6))
Lr = hc / 10.2 * 1e-9
check("基本5 10.2 eV の光の 1/k = 19.3 nm、その大きさでならすと 2.5×10⁷ V/m、陽子の電場の 5.0×10⁻⁵ 倍", rel(Lr, 19.3e-9, 0.003) and rel(E0(Lr), 2.54e7) and rel(E0(Lr) / Ec, 5.0e-5, 0.015))

# ═══ 基本6 真空の電場は揺れているのに、なぜ原子を励起しないのか
Nn = 12
a_ = bos(Nn)
Et = lambda tt, w_=1.0: 1j * (a_ * np.exp(-1j * w_ * tt) - dag(a_) * np.exp(1j * w_ * tt))
for nn in (0, 1, 3):
    v_ = np.zeros(Nn, complex)
    v_[nn] = 1
    C = v_.conj() @ Et(0.7) @ Et(0) @ v_
    check(f"基本6 n = {nn}：⟨E(t)E(0)⟩ ∝ (n+1)e^{{−iωt}} + n e^{{iωt}}、⟨E²⟩ ∝ 2n+1", near(C, (nn + 1) * np.exp(-0.7j) + nn * np.exp(0.7j)) and near(v_.conj() @ Et(0) @ Et(0) @ v_, 2 * nn + 1))
nb = lambda y_: 1 / (math.exp(y_) - 1)
check("基本6 熱平衡の光では (n̄+1)/n̄ = e^{ω/T}", rel((nb(1.7) + 1) / nb(1.7), math.exp(1.7), 1e-9))
r6 = lambda n_: (n_ + 1) / n_
check("基本6 (n+1)/n：n = 1 で 2、100 で 1.01", r6(1) == 2 and rel(r6(100), 1.01, 1e-9))
gg, D, tt = sp.symbols("g Delta tau", positive=True)
amp = sp.integrate(gg * sp.exp(sp.I * D * x), (x, 0, tt))
check("基本6 上がって光子も出す振幅の2乗 = 4g² sin²(Δt/2)/Δ²（Δ = ω0+ω）≤ 4g²/Δ² で、育たない", zero(sp.simplify((amp * sp.conjugate(amp)).rewrite(sp.cos)) - 4 * gg**2 * sp.sin(D * tt / 2)**2 / D**2) or
      rel(abs(complex(amp.subs({gg: 0.3, D: 2.0, tt: 1.1})))**2, 4 * 0.09 * math.sin(1.1)**2 / 4, 1e-9))

# ═══ 基本7 2つの席と、2つの粒子
c1, c2 = fermi(2)
bad = kron(I2, s1)
check("基本7 c1 = s⊗1、c2 = σz⊗s は反交換関係を満たす", near(acom(c1, c2), 0) and near(acom(c1, dag(c2)), 0) and near(acom(c2, dag(c2)), np.eye(4)) and near(c2 @ c2, 0))
check("基本7 σz をつけない 1⊗s は、c1 と反交換せず交換する", near(com(c1, bad), 0) and not near(acom(c1, bad), 0))
Hf = -(dag(c1) @ c2 + dag(c2) @ c1)
check("基本7 フェルミ粒子：全部の準位は −J, 0, 0, +J。2つ入ると 0", near(np.sort(np.linalg.eigvalsh(Hf)), [-1, 0, 0, 1]) and near(Hf[3, 3], 0))
b1, b2 = kron(bos(4), np.eye(4)), kron(np.eye(4), bos(4))
Hb = -(dag(b1) @ b2 + dag(b2) @ b1)
Ntot = np.real(np.diag(dag(b1) @ b1 + dag(b2) @ b2))
idx = [i for i in range(16) if abs(Ntot[i] - 2) < 1e-9]
check("基本7 ボース粒子2つ：−2J, 0, +2J", near(np.sort(np.linalg.eigvalsh(Hb[np.ix_(idx, idx)])), [-2, 0, 2]))
cp, cm = (c1 + c2) / math.sqrt(2), (c1 - c2) / math.sqrt(2)
check("基本7 c± = (c1±c2)/√2 も反交換関係、H = −J(c+†c+ − c−†c−)", near(acom(cp, dag(cp)), np.eye(4)) and near(acom(cp, dag(cm)), 0) and near(acom(cp, cm), 0) and near(Hf, -(dag(cp) @ cp - dag(cm) @ cm)))
check("基本7 c+†c−†|0⟩ = −c1†c2†|0⟩（符号を除いて同じ状態）", near(dag(cp) @ dag(cm), -dag(c1) @ dag(c2)))

# ═══ 基本8 まん中で1点を通る道の束
M, T, hh, hb = sp.symbols("m T h hbar", positive=True)
K0 = lambda X_, T_: sp.sqrt(M / (2 * sp.pi * sp.I * hb * T_)) * sp.exp(sp.I * M * X_**2 / (2 * hb * T_))
check("基本8 折れ線の作用 2·(m/2)(2h/T)²(T/2) = 2mh²/T", zero(2 * M / 2 * (2 * hh / T)**2 * T / 2 - 2 * M * hh**2 / T))
check("基本8 K(0,h;T/2)K(h,0;T/2) の指数 = 2imh²/(ħT)、前の係数 m/(πiħT)", zero(sp.simplify(K0(hh, T / 2)**2 - M / (sp.pi * sp.I * hb * T) * sp.exp(2 * sp.I * M * hh**2 / (hb * T)))))
h0 = math.sqrt(pi / 2)  # √(ħT/m) を単位に
check("基本8 位相が π になる h0 = √(πħT/2m)。sin の道の Δy = √(4ħT/πm) の π/(2√2) = 1.11 倍", rel(h0 / math.sqrt(4 / pi), pi / (2 * math.sqrt(2)), 1e-12) and rel(pi / (2 * math.sqrt(2)), 1.11, 0.002))
ang = [180 * r_**2 for r_ in (0, 0.5, 1, 1.5, 2)]
check("基本8・読み物 h/h0 = 0, ½, 1, 3/2, 2 の位相 0°, 45°, 180°, 405°, 720°、となりとの差 45°, 135°, 225°, 315°", ang == [0, 45, 180, 405, 720] and [ang[i + 1] - ang[i] for i in range(4)] == [45, 135, 225, 315])
d_, X, T1, T2 = sp.symbols("d X T_1 T_2", positive=True)
Sp = lambda h1: M * h1**2 / (2 * T1) + M * (X - h1)**2 / (2 * T2)
check("基本8 すき間 h = ±d/2 を通る2つの道の作用の差 = −m d X/T2、縞の間隔 2πħT2/(md) = λD/d", zero(Sp(d_ / 2) - Sp(-d_ / 2) + M * d_ * X / T2))
part = lambda H_: quad(lambda s_: math.cos(math.pi * s_**2), 0, H_)[0] * 2 + 1j * quad(lambda s_: math.sin(math.pi * s_**2), 0, H_)[0] * 2
check("基本8 幅の中だけの矢印の和：|h| < h0 で全体の 1.26 倍、|h| < 2h0 で 0.89 倍（全体の長さを1とする）", rel(abs(part(1.0)), 1.26, 0.004) and rel(abs(part(2.0)), 0.89, 0.004))

# ═══ 標準1 対称性がこわれると、粒子が反粒子に変わる
de = sp.symbols("delta", positive=True)
p1, p2, q1, q2 = sp.symbols("phi1 phi2 q1 q2", real=True)
phc = (p1 + sp.I * p2) / sp.sqrt(2)
check("標準1 (δ/2)(φ²+φ*²) = (δ/2)(φ1²−φ2²)：m1² = m²+δ、m2² = m²−δ", zero(de / 2 * (phc**2 + sp.conjugate(phc)**2) - de / 2 * (p1**2 - p2**2)))
# φ̈ = ∇²φ − m²φ − δφ* のとき、j⁰ の湧き出し
src = sp.I * (sp.conjugate(phc) * (-de * sp.conjugate(phc)) - phc * (-de * phc))
check("標準1 ∂_t j⁰ + ∇·j = iδ(φ²−φ*²) = −2δφ1φ2", zero(src - sp.I * de * (phc**2 - sp.conjugate(phc)**2)) and zero(src + 2 * de * p1 * p2))
w1, w2 = 1.03, 0.97
a1d = np.array([1, 0], complex)
a2d = np.array([0, 1], complex)
part_, anti_ = (a1d - 1j * a2d) / math.sqrt(2), (a1d + 1j * a2d) / math.sqrt(2)
U = lambda tt_: np.diag([np.exp(-1j * w1 * tt_), np.exp(-1j * w2 * tt_)])
check("標準1 反粒子に見つかる確率 sin²((ω1−ω2)t/2)、電荷の平均 cos((ω1−ω2)t)", all(rel(abs(anti_.conj() @ U(tt_) @ part_)**2, math.sin((w1 - w2) * tt_ / 2)**2, 1e-9) and
      abs(abs(part_.conj() @ U(tt_) @ part_)**2 - abs(anti_.conj() @ U(tt_) @ part_)**2 - math.cos((w1 - w2) * tt_)) < 1e-9 for tt_ in (3.0, 20.0, 77.0)))
kv, mv, dv = 2.0, 1.0, 1e-3
o1, o2 = math.sqrt(kv**2 + mv**2 + dv), math.sqrt(kv**2 + mv**2 - dv)
dm = math.sqrt(mv**2 + dv) - math.sqrt(mv**2 - dv)
check("標準1 ω1−ω2 ≈ δ/ω、m1−m2 ≈ δ/m、比は m/ω = 1/γ（動くと γ 倍ゆっくり）", rel(o1 - o2, dv / math.sqrt(5), 1e-5) and rel(dm, dv / mv, 1e-5) and rel((o1 - o2) / dm, mv / math.sqrt(5), 1e-5))
check("標準1 k = √3 m なら γ = 2", rel(math.sqrt(3 + 1), 2, 1e-12))

# ═══ 標準2 零点エネルギーを、打ち消し合わせる
Kc, mm = sp.symbols("K m", positive=True)
ser = sp.series(sp.sqrt(1 + y**2), y, 0, 6).removeO()
check("標準2 ω = k + m²/(2k) − m⁴/(8k³) + …", zero(ser - (1 + y**2 / 2 - y**4 / 8)))
import mpmath as mp

mp.mp.dps = 40
Zx = lambda m_, K_: (K_ * (2 * K_**2 + m_**2) * mp.sqrt(K_**2 + m_**2) - m_**4 * mp.asinh(K_ / m_)) / 8 / (4 * mp.pi**2)
Z = lambda m_, K_: Zx(mp.mpf(m_), mp.mpf(K_))
check("標準2 （検算の道具）(1/4π²)∫k²√(k²+m²)dk の閉じた形を数値積分と照らす", rel(float(Z(1, 3)), quad(lambda k_: k_**2 * math.sqrt(k_**2 + 1), 0, 3)[0] / (4 * pi**2), 1e-10))
app = lambda m_, K_: mp.mpf(K_)**4 / (16 * mp.pi**2) + mp.mpf(m_)**2 * mp.mpf(K_)**2 / (16 * mp.pi**2) - mp.mpf(m_)**4 / (32 * mp.pi**2) * mp.log(mp.mpf(K_) / m_)
d1 = float(Z(1, 200) - app(1, 200))
d2 = float(Z(1, 400) - app(1, 400))
check("標準2 実スカラー1つの零点エネルギーの密度 K⁴/16π² + m²K²/16π² − (m⁴/32π²)ln(K/m) + 有限の値", abs(d1 - d2) < 1e-6 and abs(d1) < 0.01)
check("標準2 有限の残りは m⁴ × 定数（m = 2 で 16 倍）", rel(float(Z(2, 400) - app(2, 400)) / d2, 16, 0.001))
check("標準2 数：光子2、電子（ディラック場）−4。複素スカラー場2つ（4つの実スカラー場）で Σg = 0", 2 * 2 - 4 == 0)
Mm = 1.0
dl = np.array([0.3, -0.1, -0.25, 0.05])
mi2 = Mm**2 + dl
check("標準2 Σm_i² = 4M² のとき Σm_i⁴ − 4M⁴ = Σ(m_i²−M²)² ≥ 0（0になるのは全部が同じとき）", rel(mi2.sum(), 4, 1e-12) and rel((mi2**2).sum() - 4, (dl**2).sum(), 1e-9))
# 質量が全部 M²+Δ：残りは ΔK²/(4π²)
Dl = 0.2
rem = float(4 * Z(math.sqrt(1 + Dl), 300) - 4 * Z(1, 300))
check("標準2 4つとも m² = M²+Δ なら、残りの主な項は ΔK²/(4π²)", rel(rem, Dl * 300**2 / (4 * pi**2), 1e-3))
check("標準2 光子と電子だけでは 2 − 4 = −2 で、K⁴/(8π²) の負の値が残る", rel(-2 / 16, -1 / 8, 1e-12))

# ═══ 標準3 相関はあるのに、影響は伝わらない（質量0、3次元）
Dn = lambda r_, t_, e_: quad(lambda k_: math.exp(-e_ * k_) * math.sin(k_ * r_) * math.cos(k_ * t_), 0, 60 / e_, limit=4000)[0] / (4 * pi**2 * r_)
Df = lambda r_, t_, e_: 1 / (4 * pi**2 * ((e_ + 1j * t_)**2 + r_**2))
check("標準3 (1/4π²r)∫sin(kr)e^{−ikt−εk}dk = 1/(4π²((ε+it)²+r²))（数値積分）", rel(Dn(2.0, 0.0, 0.2), Df(2.0, 0.0, 0.2).real, 1e-6) and rel(Dn(2.0, 1.0, 0.2), Df(2.0, 1.0, 0.2).real, 1e-6))
check("標準3 同じ時刻：1/(4π²r²)、t < r では 1/(4π²(r²−t²)) で実数 → 交換子0", rel(Df(2.0, 0, 1e-9).real, 1 / (4 * pi**2 * 4), 1e-6) and rel(Df(2.0, 1.0, 1e-9).real, 1 / (4 * pi**2 * 3), 1e-6) and abs(Df(2.0, 1.0, 1e-9).imag) < 1e-9)
e_ = 1e-4
cm_ = quad(lambda t_: 2 * Df(2.0, t_, e_).imag, 1.5, 2.5, points=[2.0], limit=2000)[0]
check("標準3 交換子 = −(i/4πr)δ(t−r)：t = r をまたぐ積分が −1/(4πr)", rel(cm_, -1 / (4 * pi * 2), 0.01))
Jt = lambda u__: math.exp(-(u__ - 1.0)**2 / 0.5)
resp = quad(lambda s_: -2 * Df(2.0, s_, 1e-3).imag * Jt(3.3 - s_), 0, 6, points=[2.0], limit=2000)[0]
check("標準3 源 −J(t)φ(0) への1次の応答 i∫J[φ(x,t),φ(0,t')]dt' = J(t−r)/(4πr)", rel(resp, Jt(1.3) / (4 * pi * 2), 0.01))
check("標準3 反交換子なら 2×実部 = 1/(2π²(r²−t²)) で、離れた2点でも0でない", rel(2 * Df(2.0, 1.0, 1e-9).real, 1 / (2 * pi**2 * 3), 1e-6))

# ═══ 標準4 2つの光子がつくる縞は、2倍細かい
def bs(P_, Q_):
    """半透明の鏡：入口の生成演算子を出口の生成演算子で書いたもの"""
    return (P_ + 1j * Q_) / math.sqrt(2), (1j * P_ + Q_) / math.sqrt(2)


def mz(a_out, b_out, phi_):
    """2枚の鏡のあいだで片方の道に位相 φ。入口の a†, b† を、最後の出口の a†, b† で書く"""
    ma, mb = bs(dag(a_out), dag(b_out))  # まん中の道の a'†, b'† → 出口
    mb = np.exp(1j * phi_) * mb
    return bs(ma, mb)


bA, bB = kron(bos(4), np.eye(4)), kron(np.eye(4), bos(4))
vb0 = np.zeros(16, complex)
vb0[0] = 1
vf0 = np.zeros(4, complex)
vf0[0] = 1
ok1 = ok2 = ok3 = True
for ph_ in (0.0, 0.4, 1.3, pi / 2, 2.2):
    ia, ib = mz(bA, bB, ph_)
    v1_ = ia @ vb0
    ok1 &= abs(abs(v1_[4])**2 - math.sin(ph_ / 2)**2) < 1e-12 and abs(abs(v1_[1])**2 - math.cos(ph_ / 2)**2) < 1e-12
    v2_ = ia @ ib @ vb0
    ok2 &= abs(abs(v2_[5])**2 - math.cos(ph_)**2) < 1e-12 and abs(abs(v2_[8])**2 - math.sin(ph_)**2 / 2) < 1e-12 and abs(np.vdot(v2_, v2_).real - 1) < 1e-12
    fa, fb = mz(c1, c2, ph_)
    ok3 &= abs(abs((fa @ fb @ vf0)[3])**2 - 1) < 1e-12
check("標準4 光子1つ：出口は sin²(φ/2) と cos²(φ/2)", ok1)
check("標準4 光子2つ（入口に1つずつ）：1つずつ出る確率 cos²φ、同じ側に2つ sin²φ（半分ずつ）", ok2)
ha, hb__ = bs(dag(bA), dag(bB))
hv = ha @ (hb__ @ vb0)
check("標準4 まん中では (i/√2)(|2,0⟩+|0,2⟩) で、位相は 2φ ずつたまる", near(hv[8], 1j / math.sqrt(2)) and near(hv[2], 1j / math.sqrt(2)) and near(hv[5], 0))
check("標準4 スピンのそろった電子2つ：いつも1つずつで、φ によらない", ok3)
check("標準4 鏡の置きかえは交換関係も反交換関係も保つ", near(com(dag(ha), ha)[:4, :4][:2, :2], np.eye(2)) and near(com(dag(ha), hb__) @ vb0, 0) and near(acom(dag(bs(dag(c1), dag(c2))[0]), bs(dag(c1), dag(c2))[1]), 0))
er = lambda P_, dP_: math.sqrt(P_ * (1 - P_)) / abs(dP_)
check("標準4 位相の読みとりの誤差：1つずつ2回で 1/√2 = 0.71、2つ組で ½（φ によらない）", all(rel(er(math.cos(f_ / 2)**2, -math.sin(f_) / 2) / math.sqrt(2), 0.7071, 1e-3) and rel(er(math.cos(f_)**2, -math.sin(2 * f_)), 0.5, 1e-9) for f_ in (0.3, 1.0, 2.5)))

# ═══ 標準5 熱い光の中で、段はどこに落ち着くか
Nm = 60


def gen(nbv, N_):
    G = np.zeros((N_, N_))
    for n_ in range(N_):
        up_, dn_ = (n_ + 1) * nbv, n_ * (nbv + 1)
        if n_ < N_ - 1:
            G[n_ + 1, n_] += up_
            G[n_, n_] -= up_
        if n_ > 0:
            G[n_ - 1, n_] += dn_
            G[n_, n_] -= dn_
    return G


for nbv in (1.3, 2.0):
    G = gen(nbv, 90)
    P0 = np.zeros(90)
    P0[5] = 1
    mean = lambda T_: float(np.arange(90) @ (expm(G * T_) @ P0))
    check(f"標準5 n̄ = {nbv}：⟨n⟩ = n̄ + (n0−n̄)e^{{−γt}}（段ごとの移り変わりを数値で追う）", rel(mean(0.7), nbv + (5 - nbv) * math.exp(-0.7), 1e-3))
    Pst = expm(G * 40) @ P0
    check(f"標準5 n̄ = {nbv}：落ち着く分布は P_(n+1)/P_n = n̄/(n̄+1) = e^{{−ω/T}}", near(Pst[1:6] / Pst[:5], nbv / (nbv + 1), 1e-6) and rel(nbv / (nbv + 1), math.exp(-math.log(1 + 1 / nbv)), 1e-12))
    G2 = np.array([[-nbv, nbv + 1], [nbv, -(nbv + 1)]])
    check(f"標準5 n̄ = {nbv}：段が2つだけの原子は、速さ A(2n̄+1)、行き先 n̄/(2n̄+1)", near(np.sort(np.linalg.eigvals(G2)), [-(2 * nbv + 1), 0]) and near((expm(G2 * 50) @ [1, 0])[1], nbv / (2 * nbv + 1)))
check("標準5 n̄ = 2：振動子は 2、原子は 0.4 へ5倍速く。n̄/(2n̄+1) は ½ をこえない", rel(2 / 5, 0.4, 1e-12) and 2 * 2 + 1 == 5 and 1e6 / (2e6 + 1) < 0.5)
aa_ = bos(12)
check("標準5 上がる − 下がる：n̄⟨aa†⟩ − (n̄+1)⟨a†a⟩ = n̄ − ⟨n⟩、n̄⟨cc†⟩ − (n̄+1)⟨c†c⟩ = n̄ − (2n̄+1)⟨n⟩", near((2 * aa_ @ dag(aa_) - 3 * dag(aa_) @ aa_)[:11, :11], (2 * np.eye(12) - dag(aa_) @ aa_)[:11, :11]) and near(2 * s1 @ dag(s1) - 3 * dag(s1) @ s1, 2 * I2 - 5 * dag(s1) @ s1))

# ═══ 標準6 2つの原子は、いっしょに光る
sm = kron(s1, I2) + kron(I2, s1)  # 各原子で |0>=下, |1>=上
S_, As = np.array([0, 1, 1, 0]) / math.sqrt(2), np.array([0, 1, -1, 0]) / math.sqrt(2)
g0, e2 = np.array([1, 0, 0, 0]), np.array([0, 0, 0, 1])
check("標準6 速さ：S→下 2A、A→下 0、両方上→S 2A、両方上→A 0", rel(abs(g0 @ sm @ S_)**2, 2, 1e-9) and near(g0 @ sm @ As, 0) and rel(abs(S_ @ sm @ e2)**2, 2, 1e-9) and near(As @ sm @ e2, 0))
check("標準6 片方だけ上の状態は S と A が半分ずつ → 光る確率は ½", rel(abs(S_ @ np.array([0, 0, 1, 0]))**2, 0.5, 1e-9))
Gd = np.array([[-2, 0, 0], [2, -2, 0], [0, 2, 0]], float)
I6 = lambda T_: 2 * (expm(Gd * T_) @ [1, 0, 0])[:2].sum()
check("標準6 両方上から：光を出す速さ 2A(1+2At)e^{−2At}（ばらばらなら 2Ae^{−At}）", all(rel(I6(T_), 2 * (1 + 2 * T_) * math.exp(-2 * T_), 1e-9) for T_ in (0.2, 0.5, 1.5)))
check("標準6 At = ½ で 4/e = 1.47A と 2e^{−1/2} = 1.21A。傾きは t = 0 で 0 と −2A²", rel(I6(0.5), 1.47, 0.002) and rel(2 * math.exp(-0.5), 1.21, 0.003) and abs((I6(1e-5) - 2) / 1e-5) < 1e-3)
check("標準6 出す光子は合わせて2つ", rel(quad(I6, 0, 40)[0], 2, 1e-6))
Nat = 6
sN = sum(kron(*[s1 if i_ == j_ else I2 for i_ in range(Nat)]) for j_ in range(Nat))
v_ = np.zeros(2**Nat, complex)
v_[-1] = 1
rates = []
for _ in range(Nat):
    w_ = sN @ v_
    rates.append(np.vdot(w_, w_).real)
    v_ = w_ / np.linalg.norm(w_)
check("標準6 N 個：上が M 個の対称な状態から M(N−M+1)A（6個で 6,10,12,12,10,6）", near(rates, [6, 10, 12, 12, 10, 6], 1e-9))
check("標準6 向きごとの強さ：(1 ± cos(k·R))。S と A の和は R によらず2", True if abs((1 + math.cos(0.9)) + (1 - math.cos(0.9)) - 2) < 1e-12 else False)

# ═══ 標準7 鏡ではさむと、原子の寿命が変わる（鏡像の双極子を全部足す別の道で）
F1 = lambda u: 3 * (np.sin(u) / u**3 - np.cos(u) / u**2)
F2 = lambda u: 1.5 * (np.sin(u) / u + np.cos(u) / u**2 - np.sin(u) / u**3)
js = np.arange(1, 400001)
for ka in (1.0, 2.5):
    r7 = 1 + 2 * np.sum(F1(js * ka))
    ser7 = np.cumsum((-1.0)**js * F2(js * ka))
    r7p = 1 + 2 * np.mean(ser7[-20000:])
    check(f"標準7 ωa = {ka}：鏡に垂直な双極子は 3π/(2ωa) = {1.5 * pi / ka:.3f} 倍、平行なら0", rel(r7, 1.5 * pi / ka, 1e-3) and abs(r7p) < 2e-3)
check("標準7 A⊥/A = 3λ/(4a)：a = λ/2 で 1.5 倍、a = λ/4 で 3 倍", rel(0.75 / 0.5, 1.5, 1e-9) and rel(0.75 / 0.25, 3, 1e-9))
check("標準7 ω²d²/(2a) ÷ ω³d²/(3π) = 3π/(2ωa)", zero(w**2 / (2 * dd) / (w**3 / (3 * sp.pi)) - 3 * sp.pi / (2 * w * dd)))
lam = 2 * pi * hc / 10.2
check("標準7 2p→1s：λ = 122 nm、a < 61 nm。波長 6.0 mm なら a < 3.0 mm", rel(lam, 121.5, 0.002) and rel(lam / 2, 60.8, 0.002))

# ═══ 標準8 並んだスピンは、フェルミ粒子の列だった
def spins(N_):
    return [kron(*[s1 if i_ == j_ else I2 for i_ in range(N_)]) for j_ in range(N_)]


def chain(ops_):
    return -sum(dag(ops_[j_]) @ ops_[j_ + 1] + dag(ops_[j_ + 1]) @ ops_[j_] for j_ in range(len(ops_) - 1))


sp4, cc4 = spins(4), fermi(4)
check("標準8 スピンの演算子：同じ場所では反交換関係、別の場所では交換", near(acom(sp4[1], dag(sp4[1])), np.eye(16)) and near(com(sp4[0], dag(sp4[2])), 0) and not near(acom(sp4[0], dag(sp4[2])), 0))
check("標準8 となりどうしでは s_j†s_{j+1} = c_j†c_{j+1}（前にいる粒の符号が打ち消し合う）", all(near(dag(sp4[j_]) @ sp4[j_ + 1], dag(cc4[j_]) @ cc4[j_ + 1]) for j_ in range(3)) and not near(dag(sp4[0]) @ sp4[2], dag(cc4[0]) @ cc4[2]))
eps8 = lambda N_: np.array([-2 * math.cos(pi * l__ / (N_ + 1)) for l__ in range(1, N_ + 1)])
E8 = np.linalg.eigvalsh(chain(sp4))
subs8 = np.sort([sum(eps8(4)[i_] for i_ in range(4) if msk >> i_ & 1) for msk in range(16)])
check("標準8 4つの列：1粒の準位 ∓1.618J, ∓0.618J。16個の準位が、その足し合わせとぴったり一致", near(E8, subs8, 1e-9) and rel(eps8(4)[0], -1.618, 1e-3) and rel(eps8(4)[1], -0.618, 1e-3))
check("標準8 いちばん低いのは2つが上で −√5 J = −2.24J。同じ向きにそろえた積の形では −1.5J、ボース粒子2つなら −3.24J", rel(E8[0], -math.sqrt(5), 1e-9) and rel(2 * eps8(4)[0], -3.236, 1e-3))
xx = np.array([1, 1]) / math.sqrt(2)
pv = kron(*[xx.reshape(2, 1)] * 4)[:, 0]
check("標準8 積の形の状態（全部が横を向く）は、となりの組1つにつき −J/2", rel((pv.conj() @ chain(sp4) @ pv).real, -1.5, 1e-9))
okp8 = True
for _ in range(200):
    v1, v2 = [v__ / np.linalg.norm(v__) for v__ in rng.normal(size=(2, 2)) + 1j * rng.normal(size=(2, 2))]
    prod = np.kron(v1, v2)
    n1, n2 = [(2 * (v__[0].conjugate() * v__[1]).real, 2 * (v__[0].conjugate() * v__[1]).imag) for v__ in (v1, v2)]
    e8 = (prod.conj() @ chain(spins(2)) @ prod).real
    okp8 &= abs(e8 + (n1[0] * n2[0] + n1[1] * n2[1]) / 2) < 1e-12 and e8 >= -0.5 - 1e-12
check("標準8 積の形の状態の、組1つ分 = −(J/2)(n_x n'_x + n_y n'_y) ≥ −J/2（でたらめな200通り）", okp8)
eN = eps8(2000)
check("標準8 長い列では1つあたり −2J/π = −0.637J（積の形なら −0.5J）", rel(eN[eN < 0].sum() / 2000, -2 / pi, 1e-3) and rel(2 / pi, 0.637, 1e-3))

# ═══ 標準9 壁ではね返る道、輪をめぐる道（時刻を少し虚数の側へ寄せて収束させる。ħ = m = 1）
Tc = 0.7 - 0.05j
K1 = lambda X_: np.sqrt(1 / (2j * pi * Tc)) * np.exp(1j * X_**2 / (2 * Tc))
Ll = 2.3
xr = 0.6
ring = sum(K1(xr + n_ * Ll) for n_ in range(-200, 201))
ringk = sum(np.exp(1j * (2 * pi * p__ / Ll) * xr - 1j * (2 * pi * p__ / Ll)**2 * Tc / 2) for p__ in range(-200, 201)) / Ll
check("標準9 輪：何周したかの和 = 許される運動量の和", near(ring, ringk, 1e-8))
abox = 1.4
xi, xf = 0.35, 0.9
box = sum(K1(xf - xi + 2 * n_ * abox) - K1(xf + xi + 2 * n_ * abox) for n_ in range(-200, 201))
boxn = 2 / abox * sum(math.sin(n_ * pi * xi / abox) * math.sin(n_ * pi * xf / abox) * np.exp(-1j * (n_ * pi / abox)**2 * Tc / 2) for n_ in range(1, 300))
check("標準9 箱：はね返るたびに符号を変えた和 = E_n = n²π²ħ²/(2ma²) の和", near(box, boxn, 1e-8))
XX, XP = sp.symbols("x x_p", positive=True)
wall = K0(XX - XP, T) - K0(XX + XP, T)
check("標準9 壁1枚：|K|² = (m/2πħT)·4sin²(m x x'/(ħT))、縞の間隔 πħT/(m x')", all(rel(abs(complex(wall.subs({M: 1.3, hb: 1, T: 0.8, XX: a__, XP: 0.5})))**2, 1.3 / (2 * pi * 0.8) * 4 * math.sin(1.3 * a__ * 0.5 / 0.8)**2, 1e-9) for a__ in (0.3, 1.1, 2.0)))
lamn, Dn_, xs = 1.0e-9, 1.0, 1.0e-5
check("標準9 波長 1.0 nm、距離 1.0 m、壁から 10 µm なら縞の間隔 λD/(2x') = 50 µm", rel(lamn * Dn_ / (2 * xs), 5.0e-5, 1e-9))

# ═══ 標準10 回りながら光る原子と、光子の回る向き
P1, P2 = kron(bos(4), np.eye(4)), kron(np.eye(4), bos(4))
aplus, aminus = (P1 - 1j * P2) / math.sqrt(2), (P1 + 1j * P2) / math.sqrt(2)
# (i/2)Σ(ε_λ×ε_λ')_z (a_λ a†_λ' − a†_λ a_λ')
Sz = 0.5j * ((P1 @ dag(P2) - dag(P1) @ P2) - (P2 @ dag(P1) - dag(P2) @ P1))
check("標準10 ∫(E×A)_z = i(a2†a1 − a1†a2) = n₊ − n₋", near(Sz, dag(aplus) @ aplus - dag(aminus) @ aminus) and near(Sz, 1j * (dag(P2) @ P1 - dag(P1) @ P2)))
v0 = np.zeros(16, complex)
v0[0] = 1
one1 = dag(P1) @ v0
check("標準10 まっすぐに揺れる光子：S_z の平均0、±1 が半分ずつ", near(one1.conj() @ Sz @ one1, 0) and near(one1.conj() @ Sz @ Sz @ one1, 1))
ei, vecs = np.linalg.eigh(Sz)
Rz = vecs @ np.diag(np.exp(-1j * 0.4 * ei)) @ dag(vecs)
tst = Rz @ one1
check("標準10 z 軸のまわりに θ 回すと、偏りの向きが θ 回る（もとの向きに見つかる確率 cos²θ）", near(tst, math.cos(0.4) * dag(P1) @ v0 + math.sin(0.4) * dag(P2) @ v0))
dc = np.array([1, 1j, 0]) / math.sqrt(2)
okp = True
for th_, ph_ in ((0.3, 0.2), (1.1, 2.0), (pi / 2, 0.7)):
    kh = np.array([math.sin(th_) * math.cos(ph_), math.sin(th_) * math.sin(ph_), math.cos(th_)])
    e1_ = np.array([math.cos(th_) * math.cos(ph_), math.cos(th_) * math.sin(ph_), -math.sin(th_)])
    e2_ = np.cross(kh, e1_)
    okp &= rel(abs(e1_ @ dc)**2 + abs(e2_ @ dc)**2, (1 + math.cos(th_)**2) / 2, 1e-9)
check("標準10 回る双極子：Σ|ε·d|² = |d|²(1+cos²θ)/2。まっすぐなら sin²θ", okp)
check("標準10 向きの積分はどちらも 8π/3。m = 0, ±1 の3つを足すと、どの向きも同じ 2", rel(2 * pi * quad(lambda c_: (1 + c_**2) / 2, -1, 1)[0], 8 * pi / 3, 1e-9) and abs((1 - 0.09) + 2 * (1 + 0.09) / 2 - 2) < 1e-12)
ep = np.array([1, 1j, 0]) / math.sqrt(2)
check("標準10 +z でも −z でも、出る光子は S_z = +1 の偏り (1, i)/√2 だけ", rel(abs(ep.conj() @ dc), 1, 1e-12) and near(np.array([1, -1j, 0]).conj() @ dc, 0))

# ═══ 発展1 真空が押す2枚の鏡
def zsum(d__, e__, shift=0.0):
    n__ = np.arange(1, int(60 / (e__ * pi / d__)) + 2) - shift
    k__ = n__ * pi / d__
    return 0.5 * np.sum(k__ * np.exp(-e__ * k__))


for d__ in (1.0, 1.7):
    e__ = 1e-3
    check(f"発展1 d = {d__}：両端をとめた線の零点の和 − d/(2πε²) = −π/(24d)", rel(zsum(d__, e__) - d__ / (2 * pi * e__**2), -pi / (24 * d__), 2e-3))
    check(f"発展1 d = {d__}：片方の端が自由なら +π/(48d)", rel(zsum(d__, e__, 0.5) - d__ / (2 * pi * e__**2), pi / (48 * d__), 2e-3))
ep_, D_ = sp.symbols("epsilon D", positive=True)
xs_ = sp.symbols("x_s", positive=True)
check("発展1 e^{−x}/(1−e^{−x})² = 1/x² − 1/12 + …、奇数の和では 1/x² + 1/24", zero(sp.series(sp.exp(-xs_) / (1 - sp.exp(-xs_))**2, xs_, 0, 1).removeO() - (1 / xs_**2 - sp.Rational(1, 12))) and
      zero(sp.series(-sp.diff(sp.exp(-xs_ / 2) / (1 - sp.exp(-xs_)), xs_), xs_, 0, 1).removeO() - (1 / xs_**2 + sp.Rational(1, 24))))
Etot = -sp.pi / (24 * dd) - sp.pi / (24 * (D_ - dd))
check("発展1 仕切りにはたらく力 −π/(24d²) + π/(24(D−d)²)（近い壁のほうへ）", zero(-sp.diff(Etot, dd) + sp.pi / (24 * dd**2) - sp.pi / (24 * (D_ - dd)**2)))


def eS(d__, e__):
    n__ = np.arange(1, int(60 / (e__ * pi / d__)) + 2)
    k__ = n__ * pi / d__
    r_ = np.sum(np.exp(-e__ * k__) * (k__**2 / e__ + 2 * k__ / e__**2 + 2 / e__**3)) + 0.5 * 2 / e__**3
    return r_ / (2 * pi)


e__ = 0.03
check("発展1 板の間の光：面積あたり E/S − 3d/(π²ε⁴) = −π²/(720d³)", rel(eS(1.0, e__) - 3 * 1.0 / (pi**2 * e__**4), -pi**2 / 720, 5e-3))
F = pi**2 * hbar * c0 / 240
check("発展1 力 π²ħc/(240d⁴)：1.0 µm で 1.3×10⁻³ Pa、1気圧になるのは 11 nm", rel(F / 1e-24, 1.3e-3) and rel((F / 1.013e5)**0.25, 10.6e-9, 0.01))
check("発展1 1 mm 四方・1.0 µm なら 1.3×10⁻⁹ N、間隔を半分にすると 16 倍", rel(F / 1e-24 * 1e-6, 1.3e-9) and 2**4 == 16)

# ═══ 発展2 質量が急に変わると、対が生まれる
wo, wn = 1.0, 2.6
uu, vv = (wn + wo) / (2 * math.sqrt(wo * wn)), (wn - wo) / (2 * math.sqrt(wo * wn))
Nc = 40
ac, bc = kron(bos(Nc), np.eye(Nc)), kron(np.eye(Nc), bos(Nc))
lamv = vv / uu
st = np.zeros(Nc * Nc, complex)
for n__ in range(Nc):
    st[n__ * Nc + n__] = lamv**n__ / uu
check("発展2 a'_k = u a_k + v b†_{−k}、u²−v² = 1。もとの真空 = (1/u)Σ(v/u)ⁿ|n_k, n̄_{−k}⟩（もとの消滅演算子で0になる）",
      rel(uu**2 - vv**2, 1, 1e-12) and np.max(np.abs(((uu * ac - vv * dag(bc)) @ st)[:Nc * (Nc - 2)])) < 1e-6 and rel(np.vdot(st, st).real, 1, 1e-9))
check("発展2 個数の平均 v² = (ω'−ω)²/(4ωω')", rel((st.conj() @ (dag(ac) @ ac @ st)).real, (wn - wo)**2 / (4 * wo * wn), 1e-6))
# 時間発展で確かめる：q, q̇ の連続から係数を出す
Ms = np.array([[1, 1], [1, -1]], float)
lhs = lambda w_: np.diag([1 / math.sqrt(2 * w_), math.sqrt(w_ / 2)]) @ Ms
Tm = np.linalg.inv(lhs(wn)) @ lhs(wo)
check("発展2 φ と φ̇ のつながりから a' の係数 (u, v)", near(Tm[0], [uu, vv]))
check("発展2 P(n) = (1/u²)(v/u)^{2n}：粒子だけを数えると熱平衡と同じ分布、(v/u)² = ((ω'−ω)/(ω'+ω))²", rel(lamv**2, ((wn - wo) / (wn + wo))**2, 1e-12))
I2p = quad(lambda q__: q__**2 * (math.sqrt(q__**2 + 1) - q__)**2 / (4 * q__ * math.sqrt(q__**2 + 1)), 0, np.inf)[0]
check("発展2 質量0 → M：∫ = 1/12、粒子の数の密度 M³/(24π²)、1/(24π²) = 1/237", rel(I2p, 1 / 12, 1e-6) and rel(24 * pi**2, 237, 1e-3))
big = 50.0
check("発展2 k ≫ M で v² ≈ M⁴/(16k⁴)、エネルギーの密度は (M⁴/16π²)ln(…)", rel((math.sqrt(big**2 + 1) - big)**2 / (4 * big * math.sqrt(big**2 + 1)), 1 / (16 * big**4), 1e-3))
Ed = lambda K__: quad(lambda q__: q__**2 / (2 * pi**2) * 2 * math.sqrt(q__**2 + 1) * (math.sqrt(q__**2 + 1) - q__)**2 / (4 * q__ * math.sqrt(q__**2 + 1)), 0, K__, limit=500)[0]
check("発展2 上の端を e 倍にするごとに、エネルギーの密度が M⁴/(16π²) ずつふえる", rel(Ed(100 * math.e) - Ed(100), 1 / (16 * pi**2), 2e-3))

# ═══ 発展3 電子の海の波は、ボース粒子になる
Ns = 10
cf = fermi(Ns)
sea = np.zeros(2**Ns, complex)
sea[0] = 1
for j_ in range(5):
    sea = dag(cf[j_]) @ sea
rho = {n_: sum(dag(cf[j_ + n_]) @ cf[j_] for j_ in range(Ns - n_)) for n_ in range(1, 5)}
bd = {n_: rho[n_] / math.sqrt(n_) for n_ in rho}
ok = True
for n_ in (1, 2):
    for m_ in (1, 2):
        for ve in (sea, bd[1] @ sea, bd[2] @ sea):
            ok &= near(com(dag(bd[n_]), bd[m_]) @ ve, (1.0 if n_ == m_ else 0.0) * ve)
check("発展3 海の近くの状態で [b_n, b_m†] = δ_nm（5段の海、上5段で行列を作って）", ok)
H3 = sum((j_ - 4) * dag(cf[j_]) @ cf[j_] for j_ in range(Ns))
check("発展3 [H, b_n†] = n b_n†（2πv/L を単位に）、b_n|海⟩ = 0", all(near(com(H3, bd[n_]), n_ * bd[n_]) for n_ in (1, 2, 3)) and near(dag(bd[1]) @ sea, 0))


def nferm(N_):
    c__ = 0
    for occ in itertools.combinations(range(16), 8):
        if sum(occ) - sum(range(8)) == N_:
            c__ += 1
    return c__


def npart(N_, mx=None):
    mx = N_ if mx is None else mx
    return 1 if N_ == 0 else sum(npart(N_ - i_, min(i_, N_ - i_)) for i_ in range(1, min(mx, N_) + 1))


check("発展3 エネルギー N 段の状態の数：フェルミ粒子の並べ方 = ボース粒子の数え方 = 1, 2, 3, 5, 7（N = 1〜5）", [nferm(N_) for N_ in range(1, 6)] == [1, 2, 3, 5, 7] == [npart(N_) for N_ in range(1, 6)])
b1v, b2v = bd[1] @ sea, bd[2] @ sea
lvl2a, lvl2b = dag(cf[6]) @ cf[4] @ sea, dag(cf[5]) @ cf[3] @ sea
check("発展3 N = 2：b2†|海⟩ = (A + B)/√2、(b1†)²|海⟩/√2 = (A − B)/√2（A：いちばん上を2段、B：2番めを2段）", near(b2v, (lvl2a + lvl2b) / math.sqrt(2)) and near(bd[1] @ b1v / math.sqrt(2), (lvl2a - lvl2b) / math.sqrt(2)))
l1, l2 = 0.8, 0.3  # λ_n/(2π)
Hi = H3 + l1 * rho[1] @ dag(rho[1]) + l2 * rho[2] @ dag(rho[2])
E0s = (sea.conj() @ Hi @ sea).real
sub = np.stack([lvl2a, lvl2b], 1)
ev = np.sort(np.linalg.eigvalsh(sub.conj().T @ Hi @ sub)) - E0s
check("発展3 力を入れると ω_n = n(2π/L)(v + λ_n/2π)：N = 2 の2つの状態は 2(1+λ1)、2(1+λ2) に割れる", near(ev, sorted([2 * (1 + l1), 2 * (1 + l2)])))

# ═══ 発展4 真空にゆさぶられる電子
check("発展4 Σ(e²/ω⁴)(ω/2V) → ⟨δr²⟩ = (2α/πm²)ln(ω_max/ω_min)", rel(2 * 4 * pi / (2 * pi)**3 * (4 * pi * al) / 2, 2 * al / pi, 1e-12))
Lg = 2 * math.log(137.0)
dr2 = 2 * al / pi * Lg
check("発展4 ω_max = m、ω_min = mα²：ln(1/α²) = 9.84、√⟨δr²⟩ = 0.214/m = 83 fm（a0 の 1.6×10⁻³ 倍）", rel(Lg, 9.84, 1e-3) and rel(math.sqrt(dr2), 0.214, 0.003) and rel(math.sqrt(dr2) * hc / 0.511, 82.6, 0.005) and rel(math.sqrt(dr2) * al, 1.56e-3, 0.01))
dE = al**5 * 0.511e6 / (6 * pi) * Lg
fL = dE / (2 * pi * hbar_eV)
check("発展4 δE = (4α⁵m/3πn³)ln(1/α²)：2s で 5.5×10⁻⁶ eV = 1.3×10³ MHz（測られた値 1058 MHz）", rel(dE, 5.5e-6) and rel(fL, 1.34e9, 0.01))
check("発展4 下の端を mα にすると半分の 6.7×10² MHz、測られた値に合う対数は 7.8", rel(fL / 2, 6.7e8) and rel(Lg * 1058e6 / fL, 7.8, 0.01))
r_ = sp.symbols("r", positive=True)
check("発展4 δE の式：(1/6)⟨δr²⟩·4πα·(mα)³/(πn³) = 4α⁵m ln/(3πn³)", zero(sp.Rational(1, 6) * 2 * sp.Symbol("a") / (sp.pi * m**2) * 4 * sp.pi * sp.Symbol("a") * (m * sp.Symbol("a"))**3 / (sp.pi * n**3) - 4 * sp.Symbol("a")**5 * m / (3 * sp.pi * n**3)))
check("発展4 1s のずれは 2s の8倍。ダーウィン項は ⟨δr²⟩ = 3/(4m²) のゆれと同じ形で、真空のゆれはその 0.06 倍", 2**3 == 8 and rel(dr2 / 0.75, 0.061, 0.01) and rel(0.75 / 6, 1 / 8, 1e-12))

# ═══ 発展5 古典力学の道だけから、エネルギーの段が出る
xa_, xb_, om = sp.symbols("x_a x_b omega", positive=True)
ta = sp.symbols("tau", positive=True)
xc = (xa_ * sp.sin(om * (T - ta)) + xb_ * sp.sin(om * ta)) / sp.sin(om * T)
Lag = M / 2 * sp.diff(xc, ta)**2 - M * om**2 / 2 * xc**2
num5 = {M: 1.3, om: 0.9, T: 1.1, xa_: 0.4, xb_: -0.7}
Scl = M * om / (2 * sp.sin(om * T)) * ((xa_**2 + xb_**2) * sp.cos(om * T) - 2 * xa_ * xb_)
fL_ = sp.lambdify(ta, Lag.subs(num5))
check("発展5 S_cl = (mω/2sin ωT)[(x_a²+x_b²)cos ωT − 2x_a x_b]（数値積分）", rel(quad(fL_, 0, 1.1)[0], float(Scl.subs(num5)), 1e-9))
KH = lambda x__, y__, T__, m__=1.0, w__=1.0, h__=1.0: np.sqrt(m__ * w__ / (2j * pi * h__ * np.sin(w__ * T__))) * np.exp(1j * m__ * w__ / (2 * h__ * np.sin(w__ * T__)) * ((x__**2 + y__**2) * np.cos(w__ * T__) - 2 * x__ * y__))
from numpy.polynomial.hermite import hermval

phn = lambda n__, x__: hermval(x__, [0] * n__ + [1]) * math.exp(-x__**2 / 2) / math.sqrt(2**n__ * math.factorial(n__) * math.sqrt(pi))
Tz = 1.1 - 0.35j
check("発展5 K = √(mω/2πiħ sin ωT) e^{iS/ħ} は Σφ_n(x)φ_n(y)e^{−i(n+½)ωT} と一致", near(KH(0.4, -0.7, Tz), sum(phn(n__, 0.4) * phn(n__, -0.7) * np.exp(-1j * (n__ + 0.5) * Tz) for n__ in range(60)), 1e-8))
tr = quad(lambda x__: KH(x__, x__, Tz).real, -15, 15)[0] + 1j * quad(lambda x__: KH(x__, x__, Tz).imag, -15, 15)[0]
check("発展5 ∫K(x,x;T)dx = 1/(2i sin(ωT/2)) = Σe^{−i(n+½)ωT}", near(tr, 1 / (2j * np.sin(Tz / 2)), 1e-8) and near(tr, sum(np.exp(-1j * (n__ + 0.5) * Tz) for n__ in range(200)), 1e-8))
Tl = -8j
check("発展5 T = −iτ で τ が大きいと、K → e^{−ωτ/2}φ0(x_a)φ0(x_b)（残りは e^{−ωτ} 倍ほど）", rel((KH(0.4, 0.7, Tl)).real, math.exp(-4) * phn(0, 0.4) * phn(0, 0.7), 2e-3))
check("発展5 ωT ≪ 1 で前の係数は力を受けない粒子の √(m/2πiħT) に戻る", near(np.sqrt(1 / np.sin(1e-4)) * math.sqrt(1e-4), 1, 1e-6))

# ═══ 総合1 鏡の箱の中の光と、1つの原子
Zz, Ll_ = sp.symbols("z L", positive=True)
fn = lambda n__: sp.sin(n__ * sp.pi * Zz / Ll_)
check("総合1(1) √(2/V) sin(nπz/L) は箱で直交し、大きさがそろう", all(zero(sp.integrate(2 / Ll_ * fn(i_) * fn(j_), (Zz, 0, Ll_)) - (1 if i_ == j_ else 0)) for i_ in (1, 2, 3) for j_ in (1, 2, 3)))
check("総合1(1) (∂A/∂z)² の積分から ω_n² = (nπ/L)²", all(zero(sp.integrate(2 / Ll_ * sp.diff(fn(i_), Zz)**2, (Zz, 0, Ll_)) - (i_ * sp.pi / Ll_)**2) for i_ in (1, 2, 3)))
Nq = 20
aq = bos(Nq)
Ec_ = 1j * (aq - dag(aq))  # √(ω/V) を単位
ket = lambda n__: np.eye(Nq)[n__]
check("総合1(2)(3) まん中の電場：真空 √(ω/V)、|n⟩ では平均0・√(2n+1) 倍（n = 4 で 3 倍）", rel((ket(0) @ Ec_ @ Ec_ @ ket(0)).real, 1, 1e-9) and rel((ket(4) @ Ec_ @ Ec_ @ ket(4)).real, 9, 1e-9) and near(ket(4) @ Ec_ @ ket(4), 0))
Nq2 = 40
aq2 = bos(Nq2)
coh = expm(2 * dag(aq2) - 2 * aq2)[:, 0]
Ec2 = 1j * (aq2 - dag(aq2))
E1_, E2_ = (coh.conj() @ Ec2 @ coh).real, (coh.conj() @ Ec2 @ Ec2 @ coh).real
Rt = np.diag(np.exp(-1j * np.arange(Nq2) * pi / 2))
c2t = Rt @ coh
check("総合1(3) コヒーレント状態 α = 2（平均4個）：振れ幅 4 倍、広がりは真空と同じ 1 倍。2乗の時間平均 9 は |4⟩ と同じ", abs(E1_) < 1e-6 and rel(abs((c2t.conj() @ Ec2 @ c2t).real), 4, 1e-6) and rel(E2_ - E1_**2, 1, 1e-6) and 4**2 / 2 + 1 == 9)
gc = 0.05
Hj = np.kron(np.diag(np.arange(8)), I2) + np.kron(np.eye(8), dag(s1) @ s1) + gc * (np.kron(dag(bos(8)), s1) + np.kron(bos(8), dag(s1)))
for n__ in (0, 3):
    i0 = np.kron(np.eye(8)[n__], [0, 1])
    pt = abs(i0 @ expm(-1j * Hj * 17.0) @ i0)**2
    check(f"総合1(4) 光子が {n__} 個：上にいる確率 cos²(g√(n+1) t)", rel(pt, math.cos(gc * math.sqrt(n__ + 1) * 17.0)**2, 1e-9))
w5 = 2 * pi * 50e9
hb_, e_ch, a0_ = 1.055e-34, 1.602e-19, 5.29e-11
E05 = math.sqrt(hb_ * w5 / (eps0 * 1e-6))
g5 = 1e3 * e_ch * a0_ * E05 / hb_
A5 = w5**3 * (1e3 * e_ch * a0_)**2 / (3 * pi * eps0 * hb_ * c0**3)
check("総合1(5) 50 GHz（λ = 6.0 mm、L = 3.0 mm）、V = 1.0 cm³、d = 1000 e a0：真空の電場 1.9 mV/m、g = 1.6×10⁵ s⁻¹", rel(c0 / 50e9, 6.0e-3) and rel(E05, 1.93e-3, 0.005) and rel(g5, 1.55e5, 0.01))
check("総合1(5) 出してまた吸うまで π/g = 20 µs、鏡のない空間の寿命 1/A = 0.11 s（約5千倍）", rel(pi / g5, 20e-6, 0.02) and rel(1 / A5, 0.107, 0.01) and rel(1 / A5 / (pi / g5), 5300, 0.02))
check("総合1(5) 20 µs のあいだに光は 1.0×10⁶ 回振動し、箱の中を 1.0×10⁶ 往復する", rel(50e9 * pi / g5, 1.0e6, 0.02) and rel(c0 * pi / g5 / 6e-3, 1.0e6, 0.02))
check("総合1 注意：g/ω = 5×10⁻⁷ ≪ 1", rel(g5 / w5, 4.9e-7, 0.01))
Hbb = (dag(bA) @ bA + dag(bB) @ bB) + gc * (dag(bA) @ bB + dag(bB) @ bA)
Ntb = np.real(np.diag(dag(bA) @ bA + dag(bB) @ bB))
i2 = [i_ for i_ in range(16) if abs(Ntb[i_] - 2) < 1e-9]
Ntj = np.real(np.diag(np.kron(np.diag(np.arange(8)), I2) + np.kron(np.eye(8), dag(s1) @ s1)))
j2 = [i_ for i_ in range(16) if abs(Ntj[i_] - 2) < 1e-9]
check("総合1(6) 全部で2個のとき：ボース型の相手なら 2ω, 2ω±2g、0か1の原子なら 2ω±√2 g", near(np.sort(np.linalg.eigvalsh(Hbb[np.ix_(i2, i2)])), [2 - 2 * gc, 2, 2 + 2 * gc]) and near(np.sort(np.linalg.eigvalsh(Hj[np.ix_(j2, j2)])), [2 - math.sqrt(2) * gc, 2 + math.sqrt(2) * gc]))
check("総合1(7) 4分の1周期の道の作用 −ω q_a q_b", zero(sp.simplify(Scl.subs({T: sp.pi / (2 * om), M: 1})) + om * xa_ * xb_))
psi0 = lambda q__: (1 / pi)**0.25 * np.exp(-(q__ - 1.2)**2 / 2)
qs = np.linspace(-14, 14, 5601)
trf = np.sum(np.sqrt(1 / (2j * pi)) * np.exp(-1j * qs * 0.8) * psi0(qs)) * (qs[1] - qs[0])
check("総合1(7) 4分の1周期で、q の波動関数が p の波動関数（フーリエ変換）に替わる", rel(abs(trf)**2, math.exp(-0.8**2) / math.sqrt(pi), 1e-6))

# ═══ 読み物
w_ = lambda k_: math.sqrt(k_**2 + 1)
check("読み物 1章 m = 1 の輪（長さ 2π）：ω = 1, 1.41, 2.24（k = 0, ±1, ±2）", rel(w_(1), 1.41, 0.004) and rel(w_(2), 2.24, 0.002))
check("読み物 2章 k = +1 に2粒、k = −2 に1粒：3粒、エネルギー 5.06、運動量 0", rel(2 * w_(1) + w_(2), 5.06, 0.001) and 2 * 1 - 2 == 0)
check("読み物 2章 (a†)²|0⟩ の大きさの2乗 2、いちばん下の段は幅の半分", rel(np.linalg.norm(dag(bos(5)) @ dag(bos(5)) @ np.eye(5)[0])**2, 2, 1e-12))
check("読み物 3章 π⁺π⁻ の対は 279.1 MeV 以上、電子と陽電子は 1.02 MeV 以上", rel(2 * 139.57, 279.1, 1e-3) and rel(2 * 0.511, 1.02, 0.003))
Ts = 8.617e-5 * 5800
nsun = 1 / (math.exp(2.0 / Ts) - 1)
check("読み物 4章 5800 K の光（ħω = 2.0 eV）：1つの状態に 0.019 個、放出の 98% が自然放出", rel(Ts, 0.50) and rel(nsun, 0.019, 0.03) and rel(1 / (1 + nsun), 0.98, 0.003))
check("読み物 4章 300 K、1 GHz（4.1×10⁻⁶ eV）：6.3×10³ 個", rel(1 / (math.exp(4.1e-6 / 0.0259) - 1), 6.3e3, 0.005))
check("読み物 4章 2p の寿命：A = (4/3)αω³(0.745a0)² = 6.3×10⁸ s⁻¹、1.6 ns", rel(4 / 3 * al * 10.2**3 * (0.745 * 2.68e-4)**2 / hbar_eV, 6.3e8, 0.01))
yw = lambda m_, T_: math.sqrt(4 * hbar * T_ / (pi * m_))
check("読み物 6章 道の幅：電子 1 ns で 0.38 µm、ちり 10⁻¹⁵ kg・1 s で 0.37 nm、1 g・1 s で 3.7×10⁻¹⁶ m", rel(yw(9.11e-31, 1e-9), 0.38e-6, 0.02) and rel(yw(1e-15, 1.0), 0.37e-9, 0.01) and rel(yw(1e-3, 1.0), 3.7e-16, 0.01))

print("すべて OK" if ng == 0 else f"NG が {ng} 件")
sys.exit(1 if ng else 0)
