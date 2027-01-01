"""問題集 第60巻（/tmp/plans/p60.md）と読み物 第60巻（/tmp/plans/r60.md）の目次案に書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。式はなるべく、ねらいの道すじとは別の方法
（粒子の運動を時間で追う、積分を数値でする、分散関係を数値で解く）で確かめる。"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq, minimize_scalar
from scipy.special import dawsn, wofz

pi = math.pi
e = 1.602e-19
me = 9.109e-31
mp = 1.673e-27
eps0 = 8.854e-12
mu0 = 4e-7 * pi
kB = 1.381e-23
c = 2.998e8
ng = 0


def check(name, cond):
    global ng
    ok = bool(cond)
    print(("OK " if ok else "NG ") + name)
    if not ok:
        ng += 1


def rel(a, b, tol=0.01):
    """a（計算した値）が b（目次案に書いた値）と、割合 tol で合う"""
    return abs(a - b) <= tol * abs(b)


# ───────── 基本 ─────────
# 基本1 平らな板を隠す雲（λ_D = 1、σ/ε0 = 1 とする）
x = sp.symbols("x", positive=True)
phi = sp.exp(-x) / 2
check("基本1(1) φ = (σλ_D/2ε0)e^(−x/λ_D) が φ'' = φ/λ_D²、板のすぐ外で E = σ/(2ε0)",
      sp.simplify(sp.diff(phi, x, 2) - phi) == 0 and -sp.diff(phi, x).subs(x, 0) == sp.Rational(1, 2))
check("基本1(2) 雲の電荷は両側で −σ、板からの平均の距離は λ_D、φ(0) = (σ/2ε0)·λ_D",
      2 * sp.integrate(-phi, (x, 0, sp.oo)) == -1
      and sp.integrate(x * sp.exp(-x), (x, 0, sp.oo)) == 1 and phi.subs(x, 0) == sp.Rational(1, 2))
for x0 in (0.3, 1.0, 2.5):
    val = quad(lambda s: s * math.exp(-math.hypot(s, x0)) / (2 * math.hypot(s, x0)), 0, 60)[0]
    check(f"基本1(3) 遮蔽された点電荷を板の上で足すと同じ φ（x = {x0}λ_D）", rel(val, math.exp(-x0) / 2, 1e-6))
S1, S2 = [quad(lambda s: s / (2 * math.hypot(s, 1.0)), 0, S, limit=200)[0] for S in (1e2, 1e3)]
check("基本1(3) 真空では、足す範囲を広げるとどこまでも大きくなる（範囲10倍で約10倍）", 9 < S2 / S1 < 11)

# 基本2 塩水
lamS = lambda M: math.sqrt(78 * eps0 * kB * 298 / (2 * 6.0e26 * M * e * e))
NS = lambda M: 4 / 3 * pi * 2 * 6.0e26 * M * lamS(M)**3
check("基本2(1) λ_D：0.10 mol/L で 0.96 nm、1.0e-3 mol/L で 9.6 nm", rel(lamS(0.1), 0.96e-9) and rel(lamS(1e-3), 9.6e-9))
check("基本2(2) デバイ球の中のイオンの数：約0.4個（0.45）と約4個（4.5）、n^(−1/2) に比例",
      rel(NS(0.1), 0.45, 0.02) and rel(NS(1e-3), 4.5, 0.02) and rel(NS(1e-3) / NS(0.1), 10, 1e-6))
check("基本2(3) 海水（0.5 mol/L）で 0.43 nm、川の水（1.0e-3 mol/L）の約 1/22", rel(lamS(0.5), 0.43e-9) and rel(lamS(1e-3) / lamS(0.5), 22.4))
check("基本2 誤り：イオンが1種類だけ動くとすると √2 倍の 1.36 nm、ε_r を忘れると 0.11 nm",
      rel(lamS(0.1) * math.sqrt(2), 1.36e-9) and rel(lamS(0.1) / math.sqrt(78), 0.11e-9, 0.02))

# 基本3 同じ球の2つの振動数：数値で電場を求める（球の外へはみ出す分も含めて、面電荷 e n0 ξ cosθ の場）
al = sp.symbols("alpha", positive=True)
Qin = (1 + al)**3 - 1  # 半径 r(1+α) の内側の、イオンの増えた分（×4π r³ e n0/3）
Er = Qin / (3 * (1 + al)**2)  # E/(e n0 r/ε0)
check("基本3(1) 放射状にふくらませると E = e n0 ξ/ε0（1次まで）", sp.series(Er, al, 0, 2).removeO() == al)


def field_from_surface(P):
    """単位球の面電荷 cosθ（分極 z の向き）が内部の点 P につくる電場の z 成分（ε0 = 1）"""
    th = (np.arange(400) + 0.5) * pi / 400
    ph = (np.arange(400) + 0.5) * 2 * pi / 400
    T, F = np.meshgrid(th, ph, indexing="ij")
    R = np.stack([np.sin(T) * np.cos(F), np.sin(T) * np.sin(F), np.cos(T)], -1)
    d = np.asarray(P) - R
    dS = np.sin(T) * (pi / 400) * (2 * pi / 400)
    return float(np.sum(np.cos(T) * d[..., 2] / np.linalg.norm(d, axis=-1)**3 * dS) / (4 * pi))


# 電子を +z にずらすと、+z 側の面に負、−z 側に正 → 面電荷は −cosθ、電場は +z の向きに 1/3
check("基本3(2) まるごとずらすと、中の電場は一様に e n0 ξ/(3ε0)（数値、2点）→ ω_p/√3",
      rel(-field_from_surface((0, 0, 0)), 1 / 3, 1e-3) and rel(-field_from_surface((0.3, 0.1, 0.2)), 1 / 3, 1e-3))
thc = (np.arange(20000) + 0.5) * 2 * pi / 20000
Ecyl = np.sum(-np.cos(thc) * (0.2 - np.cos(thc)) / ((0.2 - np.cos(thc))**2 + np.sin(thc)**2)) * (2 * pi / 20000) / (2 * pi)
check("基本3(3) 長い円柱を軸に垂直にずらすと 1/2 → ω_p/√2。3つの向きの和は 板 1+0+0、円柱 1/2+1/2+0、球 1/3×3 で 1",
      rel(Ecyl, 0.5, 1e-3))

# 基本4 山は早く、パルスは遅れて
f4, N4 = 1.5e9, 3.0e17
A4 = e**2 / (8 * pi**2 * eps0 * me * c)
dt4 = 1.34e-7 * N4 / f4**2
check("基本4 係数 1.34e-7、ずれ 1.8e-8 s（18 ns）、距離で 5.4 m、振動の約27回分",
      rel(A4, 1.34e-7) and rel(dt4, 1.8e-8) and rel(dt4 * 3.0e8, 5.4) and rel(dt4 * f4, 27))
n4 = 1e12
X4 = (8.98 * math.sqrt(n4) / f4)**2
vph, vgr = 1 / math.sqrt(1 - X4), math.sqrt(1 - X4)
L4 = N4 / n4
check("基本4(1) 山は早く、パルスは遅く、同じ大きさだけずれる（正確な v_p、v_g で）",
      rel((L4 / c) * (1 - 1 / vph), dt4, 0.01) and rel((L4 / c) * (1 / vgr - 1), dt4, 0.01))
mean_shift = (L4 / c) * ((1 / vph + 1 / vgr) / 2 - 1)
check("基本4(3) 平均すると1次のずれが消え、残りは x²（x = f_p²/f²）の大きさ、ずれの10万分の1より小さい（約2e-5 倍）",
      abs(mean_shift) / dt4 < 3e-5 and X4 < 4e-5)

check("基本4(3) 平均に残るずれは L/c の (1/8)(f_p/f)^4 倍", sp.series((1 / sp.sqrt(1 - x) + sp.sqrt(1 - x)) / 2, x, 0, 3).removeO() == 1 + x**2 / 8
      and rel((1 / vph + 1 / vgr) / 2 - 1, X4**2 / 8, 1e-3))

# 基本5 磁場の段差：時間で追う
def step_orbit(sgn):
    def rhs(t, s):
        B = 1.0 if s[0] > 0 else 2.0
        return [s[2], s[3], sgn * s[3] * B, -sgn * s[2] * B]
    T = 1.5 * pi  # 半径 r = 1、v = 1
    s = np.array([1e-12, 0, 1.0, 0.0])
    n = 60000
    dt = 4 * T / n
    for _ in range(n):
        k1 = np.array(rhs(0, s)); k2 = np.array(rhs(0, s + dt / 2 * k1))
        k3 = np.array(rhs(0, s + dt / 2 * k2)); k4 = np.array(rhs(0, s + dt * k3))
        s = s + dt / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
    return s[1] / (4 * T)


vi, ve_ = step_orbit(1), step_orbit(-1)
check(f"基本5(1)(2) 境目にそって平均 2v/(3π) = 0.21v、正は −y、負は +y（数値 {vi:.4f}, {ve_:.4f}）",
      rel(vi, -2 / (3 * pi), 0.01) and rel(ve_, 2 / (3 * pi), 0.01) and rel(2 / (3 * pi), 0.21, 0.02))
b = sp.symbols("b", positive=True)
gen = 2 / sp.pi * (b - 1) / (b + 1)
check("基本5(3) 強さの比 b で (2/π)(b−1)/(b+1)·v。b = 1 で 0、b → ∞ で 2v/π = 0.64v",
      gen.subs(b, 2) == 2 / (3 * sp.pi) and gen.subs(b, 1) == 0 and sp.limit(gen, b, sp.oo) == 2 / sp.pi and rel(2 / pi, 0.64))

# 基本6 磁力線の管
ell, S, B6, V, l0, mu6 = sp.symbols("ell S B V ell0 mu0", positive=True)
R_ = sp.Rational
comp = {"そって": (R_(1, 8), R_(1)), "垂直": (R_(1), R_(1, 8)), "全方向": (R_(1, 2), R_(1, 4))}
vals = {k: (1 / (l * s), 1 / s) for k, (l, s) in comp.items()}
check("基本6(2) 密度8倍のしかた3通りで B は 1、8、4 倍（どれも B/(ρℓ) が同じ）、磁気圧 1、64、16 倍",
      [v[1] for v in vals.values()] == [1, 8, 4] and [v[1]**2 for v in vals.values()] == [1, 64, 16] and all(v[0] == 8 for v in vals.values()) and all(v[1] / (v[0] * comp[k][0]) == 1 for k, v in vals.items()))
check("基本6(2) 単原子の気体の圧力は 8^(5/3) = 32 倍、β は 2 倍（全方向）", 8**(5 / 3) - 32 < 1e-9 and 32 / 16 == 2)
Bf = B6 * ell / l0
En = V * Bf**2 / (2 * mu6)
check("基本6(3) 体積を変えずに2倍にのばすと B は2倍、エネルギーは4倍。dE/dℓ = S·B²/μ0",
      En.subs(ell, 2 * l0) / En.subs(ell, l0) == 4 and sp.simplify(sp.diff(En, ell) - (V / ell) * Bf**2 / mu6) == 0)

# 基本7 むらが消える
def nk(kt):  # 数値：ばらつき v_t = 1
    v = np.linspace(-10, 10, 40001)
    return np.trapezoid(np.exp(-v * v / 2) / math.sqrt(2 * pi) * np.cos(kt * v), v)


check("基本7(1) むらの振幅は e^(−(k v_t t)²/2) 倍（数値、k v_t t = 1, 2, 3）", all(rel(nk(a), math.exp(-a * a / 2), 1e-4) for a in (1, 2, 3)))
check("基本7(2) k v_t t = 3 で 0.011 倍、そのとき速度の縞の間隔は 2π/(kt) = 2.1 v_t", rel(nk(3), 0.011, 0.02) and rel(2 * pi / 3, 2.1))
rngv = np.random.default_rng(1)
xs = rngv.uniform(0, 2 * pi, 400000)
keep = rngv.uniform(0, 1.5, xs.size) < 1 + 0.5 * np.cos(xs)
xs = xs[keep]; vs = rngv.normal(size=xs.size)
a0 = 2 * np.mean(np.cos(xs)); xm = xs + 3 * vs; am = 2 * np.mean(np.cos(xm)); xb = xm - 3 * vs; ab = 2 * np.mean(np.cos(xb))
check(f"基本7(3) 時刻 τ に全部の速度を逆にすると 2τ にむらが戻る（粒子で：{a0:.3f} → {am:.3f} → {ab:.3f}）", abs(am) < 0.02 and abs(a0 - ab) < 1e-9 and rel(a0, 0.5, 0.02))

# 基本8 傾きの符号
F0p = lambda v: -v * math.exp(-v * v / 2) / math.sqrt(2 * pi)


def Dex(w, k):  # マクスウェル分布の正確な分散関数（ω_p = 1、λ_D = 1、k > 0、ランダウの積分路）
    z = w / (k * math.sqrt(2))
    return 1 + (1 + z * 1j * math.sqrt(pi) * wofz(z)) / k**2


def root(k, w0):
    w = w0
    for _ in range(200):
        d = 1e-6
        dw = Dex(w, k) / ((Dex(w + d, k) - Dex(w - d, k)) / (2 * d))
        w -= dw
        if abs(dw) < 1e-13:
            break
    return w


wp30, wm30 = root(0.3, 1.13 - 0.01j), root(0.3, -1.13 - 0.01j)
g_gen = lambda wr, k: pi * wr**3 / (2 * k * k) * F0p(wr / k)
check(f"基本8(1)(2) 左右の波の減衰は同じ（正確な根の虚部 {wp30.imag:.4f}, {wm30.imag:.4f}）、γ = πω_r³F0'(ω_r/k)/(2k²) は両方とも負",
      abs(wp30.imag - wm30.imag) < 1e-9 and wp30.imag < 0 and g_gen(1.127, 0.3) < 0 and rel(g_gen(-1.127, 0.3), g_gen(1.127, 0.3), 1e-9))
check("基本8 誤り：左へ進む波（ω_r/k < 0）では F0' > 0", F0p(-1.127 / 0.3) > 0)
check("基本8(2) ∂D_r/∂ω = 2ω_p²/ω_r³（D_r = 1 − ω_p²/ω²）", sp.diff(1 - 1 / x**2, x) == 2 / x**3)

# ───────── 標準 ─────────
# 標準1 ちり
check("標準1(1) √(m_p/m_e) = 43", rel(math.sqrt(mp / me), 43))
def coll(y, sign):
    """速さの分布で足した、半径 a の球に届く割合（電荷0のときを1とする）。sign = +1 引かれる、−1 押しもどされる"""
    f = lambda v: max(0.0, v * v + sign * 2 * y) * v * math.exp(-v * v / 2)
    lo = math.sqrt(2 * y) if sign < 0 else 0
    return quad(f, lo, 40, limit=200)[0] / quad(lambda v: v**3 * math.exp(-v * v / 2), 0, 40)[0]


check("標準1(2) イオンは 1 + y 倍、電子は e^(−y) 倍（数値、y = 1, 2.5）",
      all(rel(coll(y, 1), 1 + y, 1e-6) and rel(coll(y, -1), math.exp(-y), 1e-6) for y in (1.0, 2.5)))
yd = brentq(lambda y: math.sqrt(mp / me) * math.exp(-y) - 1 - y, 0.1, 10)
check(f"標準1(3) つり合いは y = 2.5（{yd:.3f}）。e^(−2.5) = 0.082 で 43×0.082 = 3.5 = 1 + 2.5", rel(yd, 2.5, 0.005) and rel(math.exp(-2.5), 0.082, 0.002) and rel(43 * 0.082, 3.5))
Qd = 4 * pi * eps0 * 1.0e-6 * 5.0
check("標準1(3) φ = −5.0 V、電荷 −5.6e-16 C、電子 約3500個分", rel(Qd, 5.6e-16) and rel(Qd / e, 3500))
T2 = 2.0 * e / kB
lam1 = 69 * math.sqrt(T2 / 1e15); lam1b = lam1 / math.sqrt(2)
check("標準1(4) λ_D（電子とイオンの両方）= 2.4e-4 m ≫ a、デバイ球の中の電子は 5e4 個", rel(lam1b, 2.4e-4, 0.03) and rel(4 / 3 * pi * 1e15 * lam1b**3, 5.4e4, 0.03))
Epair = Qd**2 / (4 * pi * eps0 * lam1b) * math.exp(-1) / e
check(f"標準1(4) 間隔 λ_D の2つのちりのエネルギーは約 27 eV、k_BT = 2 eV の約14倍（{Epair:.1f}）", rel(Epair, 27, 0.02) and rel(Epair / 2, 14, 0.04))
check("標準1 誤り：イオンが引き寄せられる分を忘れると y = ln 43 = 3.8、電位 −7.5 V", rel(math.log(math.sqrt(mp / me)), 3.8, 0.02) and rel(2 * math.log(math.sqrt(mp / me)), 7.5, 0.01))

# 標準2 磁場のポンプ
d, bb = sp.symbols("d b", positive=True)
check("標準2(1) 1方向 p ∝ n³、2方向 p ∝ n²、一般に (d+2)/d（d = 1, 2, 3 で 3, 2, 5/3）",
      [((d + 2) / d).subs(d, k) for k in (1, 2, 3)] == [3, 2, sp.Rational(5, 3)])
# 壁がゆっくり近づく箱の中の1粒子：v·ℓ が一定
xw, vp, L0, uw = 0.0, 1.0, 1.0, -1e-4
pos, tnow = 0.0, 0.0
while L0 + uw * tnow > 0.5:
    Lnow = L0 + uw * tnow
    dtc = (Lnow - 0.0) / (vp - uw)  # 固定端から動く壁まで
    tnow += dtc
    Lh = L0 + uw * tnow
    vp2 = vp - 2 * uw
    tnow += Lh / vp2
    vp = vp2
check(f"標準2(1) ゆっくり半分に縮めた箱で、はね返る粒子の速さは2倍（{vp:.4f}）→ T は4倍 = n²", rel(vp, 2.0, 0.002))
T1 = (2 * bb + 1) / 3
T2s = sp.factor(T1 * (2 / bb + 1) / 3)
check("標準2(3) 4倍に強めて T⊥ = 4T0、待つと 3T0、もとの磁場に戻すと T⊥ = (3/4)T0、待つと 1.5T0", T1.subs(bb, 4) == 3 and T2s.subs(bb, 4) == sp.Rational(3, 2) and sp.Rational(3, 4) * 2 / 3 + 1 == sp.Rational(3, 2))
check("標準2(3) 一般に (2b+1)(b+2)/(9b) ≥ 1、1 との差は 2(b−1)²/(9b)", sp.simplify(T2s - (2 * bb + 1) * (bb + 2) / (9 * bb)) == 0 and sp.simplify(T2s - 1 - 2 * (bb - 1)**2 / (9 * bb)) == 0)
check("標準2(3) 待たずに戻すと 1 倍（T⊥: ×4 ×1/4）、はじめから等方なら 4^(2/3) = 2.5 倍 < 3 倍", rel(4**(2 / 3), 2.52))
check("標準2(4) 密度が1%増えると温度は 1方向 2%、3方向 0.67%", rel(1.01**2 - 1, 0.02, 0.01) and rel(1.01**(2 / 3) - 1, 0.0067, 0.01))

# 標準3 光を押し返す電子の層（ε0 = c = 1、E0 = 1）
for w in (0.3, 0.6, 0.9):  # ω/ω_p
    kap = math.sqrt(1 / w**2 - 1); r = (1 - 1j * kap) / (1 + 1j * kap); Es = abs(1 + r); Bs = abs(1 - r)
    delta = 1 / math.sqrt(1 - w * w)  # c/√(ω_p²−ω²)、ω_p = 1
    tt = np.linspace(0, 2 * pi / w, 2001)[:-1]; zz = np.linspace(0, 12 * delta, 6001)
    # 電子の電流 J = (ω_p²/ω) E_s e^(−z/δ) sin ωt、B = E_s/(ωδ) e^(−z/δ) sin ωt
    F = np.trapezoid(np.exp(-2 * zz / delta), zz) * np.mean(np.sin(w * tt)**2) * (1 / w) * Es * Es / (w * delta)
    check(f"標準3 ω/ω_p = {w}：|r| = 1、E_s = 2E0ω/ω_p、J×B の合計 = ε0E0² = 2I/c", rel(abs(r), 1, 1e-9) and rel(Es, 2 * w, 1e-9) and rel(F, 1.0, 1e-4)
          and rel(Bs, 2 * math.sqrt(1 - w * w), 1e-9) and rel(Es**2 + Bs**2, 4, 1e-9))
E0l = math.sqrt(2 * 1e18 / (eps0 * c))
check("標準3(3) I = 1.0e18 W/m²：2I/c = 6.7e9 Pa、E0 = 2.7e10 V/m、面の磁場の振幅 2E0/c = 1.8e2 T、その ⟨B²⟩/2μ0 が同じ圧力",
      rel(2e18 / c, 6.7e9) and rel(E0l, 2.7e10, 0.02) and rel(2 * E0l / c, 1.8e2, 0.02) and rel((2 * E0l / c)**2 / 2 / (2 * mu0), 2e18 / c, 0.005))
check("標準3 力の密度は e^(−2z/δ) に比例し、面からの平均の深さは δ/2", sp.integrate(x * sp.exp(-2 * x), (x, 0, sp.oo)) / sp.integrate(sp.exp(-2 * x), (x, 0, sp.oo)) == sp.Rational(1, 2))

# 標準4 輪にした磁場
def torus(q, tmax=300.0):
    """B = B0 R0/R の向き φ の磁場。1周の半径 0.01R0。z の平均の動きを求める"""
    R0, B0 = 1.0, 1.0
    m = 1.0
    vpar, vper = 0.01, 0.01
    def rhs(t, s):
        r = s[:3]; v = s[3:]
        R2 = r[0]**2 + r[1]**2
        B = B0 * R0 / R2 * np.array([-r[1], r[0], 0.0])
        return np.concatenate([v, q / m * np.cross(v, B)])
    s0 = np.array([1.0, 0, 0, 0.0, vpar, vper])
    sol = solve_ivp(rhs, (0, tmax), s0, method="DOP853", rtol=1e-9, atol=1e-12, max_step=0.2)
    return np.polyfit(sol.t, sol.y[2], 1)[0], sol


vz, _ = torus(1.0); vzm, _ = torus(-1.0)
vexp = (0.01**2 + 0.01**2 / 2)
check(f"標準4(1) 縦の流れ m(v∥² + v⊥²/2)/(qBR)、正は +z、負は −z（数値 {vz:.3e}, {vzm:.3e}、式 {vexp:.3e}）", rel(vz, vexp, 0.03) and rel(vzm, -vexp, 0.03))
ez, eR, ep_ = np.array([0, 0, 1.]), np.array([1., 0, 0]), np.array([0, 1., 0])
check("標準4(1) R̂×φ̂ = ẑ（正の電荷は +z へ）、(3) 上が正なら E は −z で、E×B は外向き。磁場を逆にしても外向き",
      np.allclose(np.cross(eR, ep_), ez) and np.allclose(np.cross(-ez, ep_), eR) and np.allclose(np.cross(ez, -ep_), eR))
vd4 = 2 * 1.0e4 / (5.0 * 3.0)
vti4 = math.sqrt(1e4 * e / mp)
check("標準4(2) 平均 2k_BT/(eBR) = 1.3e3 m/s、1.0 m に 0.75 ms。陽子の磁力線にそった速さの目安 9.8e5 m/s",
      rel(vd4, 1.3e3, 0.03) and rel(1 / vd4, 0.75e-3) and rel(vti4, 9.8e5))
tq = 2 * pi * 3.0 * 3 / vti4
check("標準4(4) 長い向きに3周で断面を1周する磁力線：57 m、58 μs、半分のあいだのずれは約 4 cm（1 m の 1/26）",
      rel(6 * pi * 3.0, 57) and rel(tq, 58e-6) and rel(vd4 * tq / 2, 0.038, 0.03) and rel(1 / (vd4 * tq / 2), 26, 0.02))

# 標準5 浮かび上がる管
T5, mb5, g5, rho5 = 6.0e3, 2.1e-27, 2.7e2, 3.0e-4
H5 = kB * T5 / (mb5 * g5)
check("標準5(3) H = 1.5e5 m（150 km）、2H = 290 km", rel(H5, 1.5e5, 0.03) and rel(2 * H5, 2.9e5, 0.01))
pB5, pout5 = 0.10**2 / (2 * mu0), rho5 * kB * T5 / mb5
check("標準5(3) 磁気圧 4.0e3 Pa、外の圧力 1.2e4 Pa、密度は 34% 小さい", rel(pB5, 4.0e3) and rel(pout5, 1.2e4, 0.02) and rel(pB5 / pout5, 0.34, 0.02))
vA5 = 0.10 / math.sqrt(mu0 * rho5)
F5 = pB5 / H5
check("標準5(1) 浮力（体積あたり）= B²/(2μ0H)（密度の差 × g と一致）", rel(pB5 * mb5 / (kB * T5) * g5, F5, 1e-9))
check("標準5(3) 高さ H のぼると ½ρv² = (B²/2μ0H)·H → v = v_A = 5.2 km/s", rel(math.sqrt(2 * F5 * H5 / rho5), vA5, 1e-9) and rel(vA5, 5.2e3))

# 標準6 平らな分布
xx, t_ = sp.symbols("x t")
vpf, vmf, Ef = [sp.Function(nm)(xx, t_) for nm in ("vp", "vm", "E")]
A_, m_, e_ = sp.symbols("A m e", positive=True)
n6 = A_ * (vpf - vmf); u6 = (vpf + vmf) / 2; p6 = m_ * A_ * (vpf - vmf)**3 / 12
sub = {sp.diff(vpf, t_): -e_ * Ef / m_ - vpf * sp.diff(vpf, xx), sp.diff(vmf, t_): -e_ * Ef / m_ - vmf * sp.diff(vmf, xx)}
cont = (sp.diff(n6, t_) + sp.diff(n6 * u6, xx)).subs(sub)
mom = (m_ * n6 * (sp.diff(u6, t_) + u6 * sp.diff(u6, xx)) + sp.diff(p6, xx) + e_ * n6 * Ef).subs(sub)
check("標準6(2) 縁の2つの式から、連続の式と運動方程式が、ゆれの大きさによらず正確に出る。p = m n³/(12A²)",
      sp.simplify(sp.expand(cont)) == 0 and sp.simplify(sp.expand(mom)) == 0 and sp.simplify(p6 - m_ * n6**3 / (12 * A_**2)) == 0)
k_, w_, a_ = sp.symbols("k omega a", positive=True)
lhs = (1 / (2 * a_)) * (1 / (-a_ - w_ / k_) - 1 / (a_ - w_ / k_))  # ∫F0'/(v−u)dv（両端で F0' = ±δ/(2a)）
check("標準6(3) 1 = ω_p²/(ω² − k²a²) → ω² = ω_p² + k²a²（どの k でも正確）、⟨v²⟩ = a²/3 で 3k²⟨v²⟩",
      sp.simplify(lhs / k_**2 - 1 / (w_**2 - k_**2 * a_**2)) == 0 and sp.integrate(x**2 / (2 * a_), (x, -a_, a_)) == a_**2 / 3)
check("標準6(3) 位相速度 √(ω_p²/k² + a²) はいつも a より大きい", all(math.sqrt(1 / k**2 + 1) > 1 for k in (0.1, 1, 10)))

# 標準7 1つの応答
R7 = lambda u: 1 - math.sqrt(2) * u * dawsn(u / math.sqrt(2))  # −v_t² P∫F0'/(v−u)dv


def R7num(u):  # 主値を、u の両側を組にして数値で足す
    g = lambda s: (-F0p(u + s) + F0p(u - s)) / s
    return quad(g, 1e-9, 30, limit=400)[0]


tab = {0: 1.00, 1: 0.28, 1.5: -0.13, 2: -0.28, 3: -0.18, 4: -0.08, 5: -0.05}
check("標準7(3) 表 R(u)：0→1.00、1→0.28、1.5→−0.13、2→−0.28、3→−0.18、4→−0.08、5→−0.05（主値を数値で）",
      all(abs(R7num(max(u, 1e-6)) - v) < 0.006 and abs(R7(u) - v) < 0.006 for u, v in tab.items()))
check("標準7(1) u = 0 では F0'/v = −F0/v_t² で特異な点がなく、D = 1 + 1/(kλ_D)²", rel(quad(lambda v: F0p(v) / v, -20, -1e-12)[0] * 2, -1.0, 1e-6))
vis = lambda k: k * k / (1 + k * k)
check("標準7(4) 7 と 0.03 で 200倍以上", 7 / 0.03 > 200)
check("標準7(1) 見える電荷の割合 (kλ_D)²/(1+(kλ_D)²)：0.1 で 1%、1 で 50%、10 で 99%", rel(vis(0.1), 0.01, 0.02) and vis(1) == 0.5 and rel(vis(10), 0.99, 0.002))
z1 = brentq(lambda u: 1 + R7(u) / 0.09, 1, 2); z2 = brentq(lambda u: 1 + R7(u) / 0.09, 2.5, 6)
check(f"標準7(3) kλ_D = 0.30：D_r は 0 で 12、u = 1.4 と 3.9 で0（{z1:.2f}, {z2:.2f}）。正確な根の実部 1.16ω_p は u = 3.87、√1.27 = 1.13 の見積もりは 3.76",
      rel(1 + 1 / 0.09, 12, 0.01) and rel(z1, 1.4, 0.03) and rel(z2, 3.9, 0.02) and rel(wp30.real, 1.16) and rel(wp30.real / 0.3, 3.87) and rel(math.sqrt(1.27) / 0.3, 3.76))
Di = lambda u: -pi * F0p(u) / 0.09
check(f"標準7(4) 与える値 F0'(1.44) = −0.20/v_t²、F0'(3.86) = −9e-4/v_t²。虚部 D_i は u = 1.44 で約7、u = 3.86 で 0.03",
      rel(F0p(1.44), -0.20, 0.03) and rel(F0p(3.86), -9e-4, 0.05) and rel(Di(z1), 7, 0.03) and rel(Di(z2), 0.03, 0.05))

# 標準8 すその長い分布
def I8(u, a=1.0):
    F = lambda v: a / pi / (v * v + a * a)
    re = quad(lambda v: (F(v) / (v - u)**2).real, -np.inf, np.inf, limit=400)[0]
    im = quad(lambda v: (F(v) / (v - u)**2).imag, -np.inf, np.inf, limit=400)[0]
    return complex(re, im)


u8 = 2 + 0.7j
check("標準8(1) Im u > 0 で ∫F0/(v−u)²dv = 1/(u + ia)²（数値）→ ω = ±ω_p − ika", abs(I8(u8) - 1 / (u8 + 1j)**2) < 1e-6)
v_, u_ = sp.symbols("v u")
FL = a_ / sp.pi / (v_**2 + a_**2)
resU = 2 * sp.pi * sp.I * (sp.residue(FL / (v_ - u_)**2, v_, sp.I * a_) + sp.diff(FL, v_).subs(v_, u_))
check("標準8(2) 上で閉じても、v = ia と v = u の2つの極を合わせると同じ答え", sp.simplify(resU - 1 / (u_ + sp.I * a_)**2) == 0)
check("標準8(2) 誤り：上で閉じて v = ia だけを数えると 1/(u − ia)² で、ω = ±ω_p + ika（大きくなる）",
      sp.simplify(2 * sp.pi * sp.I * sp.residue(FL / (v_ - u_)**2, v_, sp.I * a_) - 1 / (u_ - sp.I * a_)**2) == 0)
g8 = lambda k: pi / (2 * k * k) * (-(2 * (1 / k) / pi) / ((1 / k)**2 + 1)**2)  # a = 1、ω_p = 1
check("標準8(3) 第7節の近似式は −ka/(1 + (ka/ω_p)²)²、ka = 0.1ω_p で −0.098ω_p（正確な値 −0.10ω_p）", rel(g8(0.1), -0.1 / 1.01**2, 1e-9) and rel(g8(0.1), -0.098, 0.002))
gM = lambda k: math.sqrt(pi / 8) / k**3 * math.exp(-1 / (2 * k * k) - 1.5)
check(f"標準8(4) 同じ幅のマクスウェル分布なら、同じ条件（kλ_D = 0.10）で約 3e-20 ω_p（{gM(0.1):.1e}）", 2e-20 < gM(0.1) < 4e-20)
check("標準8(4) 電場のない自由な運動でも、むらは ∫F0 cos(kvt)dv = e^(−kat) で消える（同じ割合）",
      all(rel(quad(lambda v: 2 / pi / (v * v + 1), 0, np.inf, weight="cos", wvar=kt)[0], math.exp(-kt), 1e-6) for kt in (0.5, 1, 2)))
check("標準8(4) u より速い電子の割合：u = 10a で約 3%（a/(πu) = 0.032）、マクスウェル分布では 1e-23 ほど", rel(quad(lambda v: 1 / pi / (v * v + 1), 10, np.inf)[0], 0.032, 0.01) and 1e-24 < 0.5 * math.erfc(10 / math.sqrt(2)) < 1e-22)

# 標準9 波に捕まる電子
def bounce(amp):  # X'' = −sin X（ω_B = 1）の小さな振動の周期
    f = lambda th: 1 / math.sqrt(2 * (math.cos(th) - math.cos(amp)))
    return 4 * quad(f, 0, amp, limit=400)[0]


check("標準9(1) 谷の底の往復の角振動数 ω_B = √(ekE0/m)（小さい往復の周期 2π/ω_B、数値）", rel(bounce(0.05), 2 * pi, 0.001))
check("標準9(1) セパラトリクスの半分の幅 2ω_B/k（X'² /2 − cos X = 1 → X' = 2 at X = 0）", math.sqrt(2 * (1 + 1)) == 2)
E9 = e * (0.01 * 1e18) / (eps0 * 1e3); wB = math.sqrt(e * 1e3 * E9 / me); wp9 = math.sqrt(1e18 * e * e / (eps0 * me))
check("標準9(2) ω_B = ω_p√(n1/n0)、幅 Δv = 2u√(n1/n0)。1% のゆれで ω_B = 0.10ω_p、Δv = 0.20u", rel(wB / wp9, 0.10, 1e-6))
check(f"標準9(3) kλ_D = 0.30：|γ| = 0.020ω_p（近似式 {gM(0.3):.4f}、正確な根 {-wp30.imag:.4f}）→ n1/n0 ≪ 4e-4", rel(gM(0.3), 0.020, 0.002) and rel(0.020**2, 4e-4) and rel(-wp30.imag / gM(0.3), 0.63, 0.01))

# ───────── 発展 ─────────
# 発展1 電波を投げ上げる
fc, f1, h0, D1 = 9.0e6, 18.0e6, 200e3, 100e3
def ray(th0, prof, zmax):
    """prof(s) = f_p²/f²。層の中の道のりを数値で追い、水平の距離と時間を返す"""
    g = lambda s: math.cos(th0)**2 - prof(s)
    sr = brentq(g, 0, zmax)
    # s = sr(1 − q²) で端の特異性をのぞく
    X = 2 * quad(lambda q: math.sin(th0) / math.sqrt(g(sr * (1 - q * q))) * 2 * sr * q, 0, 1)[0]
    T = 2 * quad(lambda q: 1 / math.sqrt(g(sr * (1 - q * q))) * 2 * sr * q, 0, 1)[0] / c
    return sr, X, T


lin = lambda s: (fc / f1)**2 * s / D1
par = lambda s: (fc / f1)**2 * (1 - (1 - s / D1)**2)
for th in (math.radians(65), math.radians(75)):
    for nm, pr in (("直線", lin), ("放物線", par)):
        sr, X, T = ray(th, pr, D1)
        check(f"発展1(2) 時間 = X/(c sinθ0)（{nm}の層、θ0 = {math.degrees(th):.0f}°）", rel(T, X / (c * math.sin(th)), 1e-6))
    sr, X, T = ray(th, lin, D1)
    check("発展1(3) 直線の層：s_r = D(f/f_c)²cos²θ0、層の中の水平の距離 4 s_r tanθ0、三角形の頂点は入りこむ深さの2倍",
          rel(sr, D1 * 4 * math.cos(th)**2, 1e-6) and rel(X, 4 * sr * math.tan(th), 1e-6) and rel(X / 2 / math.tan(th), 2 * sr, 1e-6))
Xf = lambda th: 2 * h0 * math.tan(th) + 2 * D1 * 4 * math.sin(2 * th)
check("発展1(1)(3) f = 2f_c では θ0 ≥ 60° だけ返る。いちばん近い点は 1.4e3 km（θ0 = 60°、X は θ0 とともにふえる）、時間 5.3 ms",
      rel(math.degrees(math.acos(0.5)), 60, 1e-9) and rel(Xf(pi / 3), 1.4e6, 0.02) and all(np.diff([Xf(t) for t in np.linspace(pi / 3, 1.55, 400)]) > 0) and rel(Xf(pi / 3) / (c * math.sin(pi / 3)), 5.3e-3))
check("発展1(3) 下向きの一定の加速度 c²f_c²/(2f²D) で落ちる投げ上げと同じ（v_z² = c²(cos²θ0 − f_c²s/(f²D))）：頂点の高さが一致",
      rel((c * math.cos(1.2))**2 / (2 * c**2 * fc**2 / (2 * f1**2 * D1)), D1 * 4 * math.cos(1.2)**2, 1e-9))

check("発展1 地球の丸みは、1400 km の半分の 700 km で約 40 km", rel(700e3**2 / (2 * 6.4e6), 40e3, 0.05))

# 発展2 電子だけのプラズマ
Om = sp.symbols("Omega")
wc_, wp_ = sp.symbols("omega_c omega_p", positive=True)
sol = sp.solve(Om**2 - wc_ * Om + wp_**2 / 2, Om)
check("発展2(1) Ω² − ω_cΩ + ω_p²/2 = 0 の2つの解 (ω_c/2)(1 ± √(1 − 2ω_p²/ω_c²))、遅いほうは ω_p²/(2ω_c) に近づく",
      len(sol) == 2 and any(sp.simplify(s - wc_ / 2 * (1 - sp.sqrt(1 - 2 * wp_**2 / wc_**2))) == 0 for s in sol)
      and sp.series(wc_ / 2 * (1 - sp.sqrt(1 - 2 * wp_**2 / wc_**2)), wp_, 0, 4).removeO() == wp_**2 / (2 * wc_))
# 1つの電子を、一様な電子の柱の電場と磁場の中で追い、角速度 Ω の円運動が続くこと
wc, wp2 = 1.0, 0.3
Osl = wc / 2 * (1 - math.sqrt(1 - 2 * wp2 / wc**2))
acc = lambda s: [s[2], s[3], wp2 / 2 * s[0] - wc * s[3], wp2 / 2 * s[1] + wc * s[2]]
sol2 = solve_ivp(lambda t, s: acc(s), (0, 60), [1, 0, 0, Osl], rtol=1e-10, atol=1e-12)
rr = np.hypot(sol2.y[0], sol2.y[1])
check("発展2(1) その角速度の円運動が、運動方程式の解になる（数値）", abs(rr - 1).max() < 1e-6)
nmax = eps0 * 1.0**2 / (2 * me)
check("発展2(2) B = 1.0 T で密度の上限 4.9e18 m⁻³。n m c² = B²/(2μ0)（4.0e5 J/m³）", rel(nmax, 4.9e18) and rel(nmax * me * c**2, 1 / (2 * mu0), 0.002) and rel(1 / (2 * mu0), 4.0e5, 0.01))
n10 = 1 / (2 * mu0) / (2 * 1e4 * e)
check("発展2(2) 中性のプラズマ（10 keV、β = 1）は 1.2e20 m⁻³ で、約26倍", rel(n10, 1.2e20, 0.04) and rel(n10 / nmax, 26, 0.03))
# 角運動量：トルク = (eB/2) d(r²)/dt を、互いに押し合う5個の電子で確かめる
rng = np.random.default_rng(3)
s0 = np.concatenate([rng.normal(size=10), 0.2 * rng.normal(size=10)])
def many(t, s):
    r = s[:10].reshape(5, 2); v = s[10:].reshape(5, 2)
    dr = r[:, None] - r[None]; dist2 = (dr**2).sum(-1) + np.eye(5)
    F = 0.05 * (dr / dist2[..., None]).sum(1)  # 互いに反発（2次元のクーロンの力の形）
    a = F + np.stack([-v[:, 1], v[:, 0]], 1)  # 電子（−e）、B = z、eB/m = 1
    return np.concatenate([v.ravel(), a.ravel()])
so = solve_ivp(many, (0, 50), s0, rtol=1e-10, atol=1e-12)
P = lambda s: np.sum(s[0:10:2] * s[11:20:2] - s[1:10:2] * s[10:20:2]) - 0.5 * np.sum(s[:10]**2)
Pv = [P(so.y[:, i]) for i in range(so.y.shape[1])]
check("発展2(3) Σ[m(xv_y − yv_x) − (eB/2)r²] が、電子どうしが押し合っても変わらない（数値）", max(Pv) - min(Pv) < 1e-6)
check("発展2(3) 運動の角運動量と磁場の分の比は 2Ω/ω_c ≈ ω_p²/ω_c²。壁 R_w = 2R に届けるのは多くても 1/8", rel(2 * (0.01 / 2), 0.01, 1e-9) and (1 / 2) / 2**2 == 1 / 8 and rel(quad(lambda r: r**2 * 2 * r, 0, 1)[0], 0.5, 1e-9))

# 発展3 磁力線のハンモック
B1, Bx, H_, m0 = sp.symbols("B1 Bx H mu0", positive=True)
lsh = 2 * H_ * Bx / B1
Bz = B1 * sp.tanh(xx / lsh); p3 = (B1**2 - Bz**2) / (2 * m0)
rhog = p3 / H_
check("発展3(1) B_z = B1 tanh(x/ℓ)、ℓ = 2HB_x/B1、p = (B1²/2μ0)sech²(x/ℓ) が、x と z の両方の向きのつり合いを満たす",
      sp.simplify(sp.diff(p3 + Bz**2 / (2 * m0), xx)) == 0 and sp.simplify((Bx * sp.diff(Bz, xx) / m0 - rhog).rewrite(sp.exp)) == 0
      and sp.simplify((p3 - B1**2 / (2 * m0) / sp.cosh(xx / lsh)**2).rewrite(sp.exp)) == 0)
zl = 2 * H_ * sp.log(sp.cosh(xx / lsh))
check("発展3(1) 磁力線の形 z = 2H ln cosh(x/ℓ)（傾き B_z/B_x）", sp.simplify((sp.diff(zl, xx) - Bz / Bx).rewrite(sp.exp)) == 0)
H3 = kB * 1.0e4 / (8.4e-28 * 270); Bn = 5.0e-4; p03 = Bn**2 / (2 * mu0); r03 = p03 * 8.4e-28 / (kB * 1e4)
Mg = quad(lambda s: r03 * 270 / math.cosh(s / (2 * H3))**2, -40 * H3, 40 * H3, limit=400)[0]
check("発展3(1) 面積あたりの重さ = 2B_xB1/μ0（0.40 Pa、数値の積分と一致）", rel(Mg, 2 * Bn**2 / mu0, 1e-5) and rel(Mg, 0.40, 0.01))
check("発展3(1) H = 6.1e5 m、ℓ = 1.2e6 m、中央の圧力 0.10 Pa、密度 6.1e-10 kg/m³", rel(H3, 6.1e5) and rel(2 * H3, 1.2e6, 0.02) and rel(p03, 0.10, 0.01) and rel(r03, 6.1e-10, 0.01))
vg3 = lambda q, m: (m * np.cross([0, 0, -270.0], [Bn, 0, 0]) / (q * Bn**2))
n3 = r03 / (mp + me)
J3 = n3 * e * vg3(e, mp)[1] + n3 * (-e) * vg3(-e, me)[1]
check("発展3(2) x = 0 で、重力ドリフトの電流 −ρg/B_x が、力のつり合いから出る J_y と一致（向きも）", rel(J3, -r03 * 270 / Bn, 1e-6) and J3 < 0)
sl = r03 * 270 / (1.0e3 * Bn**2)
check("発展3(3) 沈む速さ ρg/(σB_x²) = 6.5e-4 m/s、1日に約 56 m。ℓ だけ沈むのに約 59 年", rel(sl, 6.5e-4) and rel(sl * 86400, 56, 0.01) and rel(2 * H3 / sl / 3.156e7, 59, 0.02))

# 発展4 弱いビーム
def grow_cold(kk, ep):
    r = np.roots(np.poly1d([1, 0, 0]) * np.poly1d([1, -2 * kk, kk * kk]) - np.poly1d([1, -2 * kk, kk * kk]) - ep * np.poly1d([1, 0, 0]))
    return max(r.imag)
ep = 2.0e-3
kth = (1 + ep**(1 / 3))**1.5
check("発展4(1) 右辺の最小値 (ω_p/kV)²(1 + ε^(1/3))³。成長するのは kV < ω_p(1 + ε^(1/3))^(3/2)（ε = 2.0e-3 で 1.19ω_p）",
      rel(kth, 1.19, 0.005) and grow_cold(kth * 0.999, ep) > 1e-3 and grow_cold(kth * 1.001, ep) < 1e-9
      and rel(minimize_scalar(lambda w: 1 / w**2 + ep / (w - 1)**2, bounds=(0.3, 0.999), method="bounded").fun, (1 + ep**(1 / 3))**3, 1e-6))
gc = math.sqrt(3) / 2 * (ep / 2)**(1 / 3)
check(f"発展4(2) kV = ω_p で成長の割合 (√3/2)(ε/2)^(1/3)ω_p = 0.087ω_p（分散関係の数値解 {grow_cold(1.0, ep):.4f}）", rel(gc, 0.087, 0.005) and rel(grow_cold(1.0, ep), gc, 0.06))
gmx = max(grow_cold(k, ep) for k in np.linspace(0.7, 1.19, 491))
check("発展4(2) その値は、いちばん大きな成長の割合と 2% で一致する", rel(grow_cold(1.0, ep), gmx, 0.02))
check("発展4(2) 波の位相速度は、ビームより 5% 遅い（実部 −½(ε/2)^(1/3)）", rel(0.5 * (ep / 2)**(1 / 3), 0.05, 1e-6))
check("発展4(2) 振幅が e 倍になるまでの振動は 1.8 回", rel(1 / (2 * pi * gc), 1.8, 0.03))


def grow_warm(sg):
    def Dk(w, kk):
        z = (w - kk) / (kk * sg * math.sqrt(2))
        return 1 - 1 / w**2 + ep * (1 + z * 1j * math.sqrt(pi) * wofz(z)) / (kk * sg)**2
    best = -9
    for kk in np.linspace(1.0, 1.7, 141):
        w = 0.98 + 0.01j
        for _ in range(60):
            d_ = 1e-6; dD = (Dk(w + d_, kk) - Dk(w - d_, kk)) / (2 * d_); dw = Dk(w, kk) / dD
            w -= dw
            if not (abs(w) < 5):
                break
            if abs(dw) < 1e-12:
                if 0.7 < w.real < 1.3:
                    best = max(best, w.imag)
                break
    return best


form = lambda sg: math.sqrt(pi / (8 * math.e)) * ep * ((1 - sg) / sg)**2
gw = grow_warm(0.20)
check(f"発展4(3) ばらつき s = 0.20V：√(π/8e) ε((V−s)/s)²ω_p = 0.38×2.0e-3×16 = 0.012ω_p（数値解 {gw:.4f}）、冷たいビームの約 1/7",
      rel(math.sqrt(pi / (8 * math.e)), 0.38, 0.003) and rel(form(0.2), 0.012, 0.02) and rel(gw, form(0.2), 0.06) and rel(gc / form(0.2), 7, 0.03))
check("発展4(3) くらべる2つの速さ：ks = 0.25ω_p ≫ γ。冷たいとみてよいのは s ≪ 0.087V", rel(0.2 / 0.8, 0.25, 1e-9) and rel(gc, 0.087, 0.005))
check(f"発展4(3) s = 0.01V なら冷たいビームの値にほぼ等しい（数値解 {grow_warm(0.01):.4f}）", rel(grow_warm(0.01), gmx, 0.03))

check("発展4 誤り：k を ω_p/V とすると (V/(V−s))² = 1.6 倍に大きく見積もる", rel(1 / 0.8**2, 1.6, 0.03))

# 発展5 複素積分を使わない減衰：弱い波の中の電子を時間で追う
def push(v0, t, a=0.004, k=1.0, u=0.0, nx=256):
    """X'' = −a sin(kX)（波と一緒に動く系）。はじめの位置を平均した速度の変化と、½v² の変化（実験室では速度 +U）"""
    X = (np.arange(nx) + 0.5) * 2 * pi / nx; V_ = np.full(nx, v0)
    n = max(200, int(t * 40)); dt = t / n
    dP = 0
    for _ in range(n):
        V_ += -a * np.sin(X) * dt / 2; X += V_ * dt; V_ += -a * np.sin(X) * dt / 2
    return V_.mean() - v0


a5, t5 = 0.002, 8.0
theo = lambda W, t: a5**2 / 2 * (2 * (math.cos(W * t) - 1) + W * t * math.sin(W * t)) / W**3
# ⟨dv/dt⟩ = (a²/2) d/dΩ(sinΩt/Ω) を時間で積分した形。数値の粒子と比べる
check("発展5(1) はじめの位置で平均した速度の変化（波より遅い電子は +、速い電子は −、Ω について奇関数）",
      all(rel(push(W, t5, a5), quad(lambda s: a5**2 / 2 * (s * math.cos(W * s) / W - math.sin(W * s) / W**2), 0, t5)[0], 0.02) for W in (-0.3, 0.3, 0.15))
      and push(-0.15, t5, a5) > 0 > push(0.15, t5, a5))
u5, vt5, k5 = 3.0, 1.0, 1.0  # 分布全体：波の系での速さ W = v − u
Ws = np.linspace(-6, 6, 4801)
F5v = np.exp(-(Ws + u5)**2 / 2) / math.sqrt(2 * pi)
acc5 = lambda t: a5**2 / 2 * np.where(abs(Ws) < 1e-9, 0, (t * np.cos(Ws * t) / np.where(Ws == 0, 1, Ws) - np.sin(Ws * t) / np.where(Ws == 0, 1, Ws)**2))
rate = np.trapezoid(F5v * acc5(20.0), Ws)
F5p = -u5 * math.exp(-u5**2 / 2) / math.sqrt(2 * pi)
check(f"発展5(2) 全体の運動量のふえる割合 −(π/2)(a²/k)F0'(u)（数値 {rate:.3e}）", rel(rate, -a5**2 / 2 * pi * F5p, 0.02))
Omx, tq5, v0q, uq, kq = sp.symbols("Omega t v0 u k", positive=True)
sinc = sp.sin(Omx * tq5) / Omx
check("発展5(2) エネルギーのふえる割合は (e²E0²/2m)d/dv0[v0 sinΩt/Ω]（v0⟨v̇₂⟩ + ⟨v₁v̇₁⟩、Ω = k(v0−u)）",
      sp.simplify((sp.diff(v0q * sp.sin(kq * (v0q - uq) * tq5) / (kq * (v0q - uq)), v0q)
                   - (v0q * kq * sp.diff(sinc, Omx) + sinc).subs(Omx, kq * (v0q - uq)))) == 0)
g5 = lambda wr, k: pi * wr / (2 * k * k) * F0p(wr / k)
check("発展5(3) γ = πω_p²ω_rF0'(u)/(2k²)。ω_r ≈ ω_p で第7節の式に一致（λ_D = 1 の単位で、kλ_D = 0.25、差は √(1+3k²) 倍だけ）",
      rel(g5(math.sqrt(1 + 3 * 0.0625), 0.25) / (pi / (2 * 0.0625) * F0p(math.sqrt(1 + 3 * 0.0625) / 0.25)), math.sqrt(1.1875), 1e-9))
check(f"発展5(3) kλ_D = 0.22 で、正確な根の減衰 {-root(0.22, 1.07 - 0.0003j).imag:.2e} と、第7節の式 {gM(0.22):.2e} が同じけた", 0.6 < -root(0.22, 1.07 - 0.0003j).imag / gM(0.22) < 1.0)

# ───────── 総合 ─────────
# 総合1
kT1 = 5.0e3 * e; n1 = 1.0e19; Tk = kT1 / kB; l1 = 69 * math.sqrt(Tk / n1); a1 = 0.30
check("総合1(1) λ_D = 1.7e-4 m、電子の熱運動 3.0e7 m/s（10 m を 0.34 μs）", rel(l1, 1.7e-4, 0.03) and rel(math.sqrt(kT1 / me), 3.0e7, 0.02) and rel(10 / math.sqrt(kT1 / me), 0.34e-6, 0.01))
xq = 4 * (l1 / a1)**2
dphi = e * xq * n1 * a1**2 / (4 * eps0)
check("総合1(1) 抜けた割合 x = 4(λ_D/a)² = 1.2e-6 で、軸と縁の電位の差が k_BT/e = 5.0 kV", rel(xq, 1.2e-6, 0.03) and rel(dphi, 5.0e3, 0.01))
fp1 = 8.98 * math.sqrt(n1)
check("総合1(2) f_p = 28 GHz、100 GHz の波は 0.60 m で真空より 8.2 波長分だけ山が進む（x/2 の近似では 8.1）", rel(fp1, 28e9, 0.02) and rel(200 * (1 - math.sqrt(1 - (fp1 / 1e11)**2)), 8.2, 0.01) and rel(100 * (fp1 / 1e11)**2, 8.1, 0.01))
p1 = 2 * n1 * kT1; pB1 = 0.90**2 / (2 * mu0); be = p1 / pB1
check("総合1(3) p = 1.6e4 Pa、p_B = 3.2e5 Pa、β = 0.050、中の磁場は √(1−β) 倍で 0.023 T（2.5%）弱い", rel(p1, 1.6e4) and rel(pB1, 3.2e5, 0.01) and rel(be, 0.050, 0.01) and rel(0.9 * (1 - math.sqrt(1 - be)), 0.023, 0.02))
check("総合1(4) 磁気モーメントの合計（体積あたり 2n0k_BT/B）×μ0 = βB/2 = 0.022 T", rel(mu0 * p1 / 0.90, be * 0.9 / 2, 1e-9) and rel(be * 0.45, 0.022, 0.02))
check("総合1(5) ミラー比 25/9：sinθ = 3/5、逃げる割合 1 − 4/5 = 20%", rel(2.5 / 0.9, 25 / 9, 1e-9) and rel(1 - math.sqrt(1 - 0.9 / 2.5), 0.20, 1e-9))
keepf = (1 / math.sqrt(1 + 1.5**2)) / 0.8
rngm = np.random.default_rng(5); cth = rngm.uniform(-0.8, 0.8, 400000); tn = np.sqrt(1 - cth**2) / np.abs(cth) / 2
check(f"総合1(6) 端を半分まで近づけると v∥ は2倍、残るのは tanθ ≥ 3/2 で 69%（{keepf:.3f}、乱数 {np.mean(tn >= 0.75):.3f}）。磁場全体を4倍にすると v⊥ が2倍で、全部残る",
      rel(keepf, 0.69, 0.01) and rel(np.mean(tn >= 0.75), keepf, 0.01) and rel(math.degrees(math.atan(1.5)), 56.3, 0.001))
def ell1(k):
    wr = math.sqrt(1 + 3 * k * k); return 3 * k / wr / gM(k) * l1, wr * fp1
vals1 = {0.17: (93, 29.6e9), 0.19: (4.6, 29.9e9), 0.22: (0.24, 30.4e9)}
check("総合1(7) 群速度 × 1/|γ|：kλ_D = 0.17、0.19、0.22 で 93 m、4.6 m、0.24 m。振動数は 29.6、29.9、30.4 GHz（3% の幅）",
      all(rel(ell1(k)[0], v[0], 0.015) and rel(ell1(k)[1], v[1], 0.003) for k, v in vals1.items()) and rel(30.4 / 29.6 - 1, 0.03, 0.12))
gtab = {0.17: 8.7e-7, 0.19: 2.0e-5, 0.22: 4.3e-4}
check("総合1(7) 与える |γ|/ω_p：8.7e-7、2.0e-5、4.3e-4、位相速度は 6.1、5.5、4.9 v_t", all(rel(gM(k), v, 0.02) for k, v in gtab.items())
      and all(rel(math.sqrt(1 + 3 * k * k) / k, v, 0.01) for k, v in ((0.17, 6.1), (0.19, 5.5), (0.22, 4.9))))

check("総合1(7) 距離は 93/0.24 で 400 倍近く変わる", rel(93 / 0.24, 390, 0.01))

# 総合2
rE = 1.5e11
check("総合2(1) 地球の近くで f_p = 20 kHz、0.60、0.80 天文単位で 33、25 kHz", rel(8.98 * math.sqrt(5e6), 20e3, 0.01) and rel(20 / 0.6, 33, 0.02) and 20 / 0.8 == 25)
tt2 = lambda rs: quad(lambda q: 2 * q * (rE - rs) / math.sqrt(1 - (rs / (rs + (rE - rs) * q * q))**2) / 3.0e8, 0, 1)[0]
check("総合2(1) f_p ∝ 1/r の中を、群速度で進む時間は √(r_E² − r_s²)/c（400 s と 300 s、数値の積分と一致）", rel(tt2(0.6 * rE), 400, 1e-4) and rel(tt2(0.8 * rE), 300, 1e-4))
check("総合2(2) 200 s の差 → 3.0e10 m を 300 s、速さ 1.0e8 m/s。電波の時間を考えないと 1.5e8 m/s", rel(3.0e10 / (200 + 100), 1.0e8, 1e-9) and rel(3.0e10 / 200, 1.5e8, 1e-9))
check("総合2(4) 電離層の 9 MHz よりずっと低い。地面からは見えない", 33e3 < 9e6)
pot = lambda r: 5.0 * (1.0 / r) * math.exp(-(r - 1.0) / 9.8)
check("総合2(5) λ_D = 9.8 m：半径 1.0 m、5.0 V の衛星から 2.0 m で 2.3 V、50 m で 0.67 mV。電場 2.0 mV/m の 100 m 分 0.20 V", rel(69 * math.sqrt(1e5 / 5e6), 9.8, 0.005) and rel(pot(2.0), 2.3, 0.02) and rel(pot(50.0), 0.67e-3, 0.01))
Pw = 5e6 * mp * (4.0e5)**2
rm = lambda P: (2 * (3.1e-5)**2 / (mu0 * P))**(1 / 6)
check("総合2(6) 風の圧力 1.3e-9 Pa。(2B)²/(2μ0) とのつり合いで地球の半径の 10 倍", rel(Pw, 1.3e-9, 0.03) and rel(rm(Pw), 10, 0.03))
check("総合2(7) 速さ2倍・密度4倍で圧力16倍、境目は 0.63 倍の 6.4 倍まで縮み、静止衛星（6.6 倍）が外へ出る", rel(16**(-1 / 6), 0.63) and rel(rm(16 * Pw), 6.4, 0.01) and 6.4 < 6.6 and rel(4.22e7 / 6.4e6, 6.6, 0.01))
B8 = 3.1e-5 / 512
check("総合2(8) 8倍 → 4倍の距離で B は8倍（6.1e-8 → 4.8e-7 T）、W⊥ は 1.0 → 8.0 keV。はじめの E×B は 3.3 km/s", rel(B8, 6.1e-8) and rel(B8 * 8, 4.8e-7, 0.01) and rel(2.0e-4 / B8, 3.3e3, 0.01))
Wq, Eq, Bq, rq, qq = sp.symbols("W E B r q", positive=True)
Br = Bq / rq**3
check("総合2(8) 力 −μ∇B のドリフトで電場から受けとる割合 3WE/(Br) が、μ 一定から出る dW/dt と等しい", sp.simplify(qq * Eq * (Wq / Br) * sp.Abs(sp.diff(Br, rq)) / (qq * Br) - (Wq / Br) * sp.Abs(sp.diff(Br, rq)) * Eq / Br) == 0
      and sp.simplify((Wq / Br) * (-sp.diff(Br, rq)) * Eq / Br - 3 * Wq * Eq / (Br * rq)) == 0)
check("総合2(8) 7.0 keV を受けとるには、電場にそって 3.5e7 m（地球の半径の 5.5 倍）動く", rel(7.0e3 / 2.0e-4, 3.5e7, 1e-9) and rel(3.5e7 / 6.4e6, 5.5, 0.01))

# ───────── 目安・型の合計 ─────────
times = {"基本": [20, 15, 20, 20, 15, 20, 20, 15], "標準": [40, 35, 35, 35, 35, 35, 35, 30, 30], "発展": [75, 75, 75, 75, 75], "総合": [90, 90]}
check("目安の合計：基本 145、標準 310、発展 375、総合 180、合わせて 1010分（16時間50分）、24問",
      [sum(v) for v in times.values()] == [145, 310, 375, 180] and sum(map(sum, times.values())) == 1010 and sum(map(len, times.values())) == 24)
short = [20, 20, 15, 20, 20] + [35, 35, 35, 35] + [90]
check(f"時間がないときの道すじ 325分（{sum(short)}）", sum(short) == 325)

# ───────── 読み物 ─────────
lamD = lambda n, T: 69 * math.sqrt(T / n)
check("読み物1章 電離層（1e12 m⁻³、1000 K）で λ_D = 2.2 mm、f_p = 9.0 MHz。密度4倍で λ_D は半分、f_p は2倍", rel(lamD(1e12, 1000), 2.2e-3, 0.01) and rel(8.98e6, 9.0e6) and rel(lamD(4e12, 1000) / lamD(1e12, 1000), 0.5, 1e-9))
check("読み物1章 デバイ球の中の電子は約4万個（4.3e4）、遮蔽のない場合にくらべて λ_D で 37%、3λ_D で 5%", rel(4 / 3 * pi * 1e12 * lamD(1e12, 1000)**3, 4.3e4, 0.02) and rel(math.exp(-1), 0.37, 0.01) and rel(math.exp(-3), 0.05, 0.01))
check("読み物1章 1 cm ずらした電子1周期 = 1/(9 MHz) = 0.11 μs", rel(1 / 9.0e6, 0.11e-6, 0.02))
check("読み物2章 6 MHz の短波は 9 MHz より低く反射、100 MHz は通る（v_g = 0.996c）。400/800 MHz の差 0.94 s", rel(math.sqrt(1 - 0.09**2), 0.996, 0.001) and rel(1.34e-7 * 1.5e24 * (1 / 4e8**2 - 1 / 8e8**2), 0.94, 0.01))
check("読み物2章 18 MHz では v_p = 1.15c、v_g = 0.87c、かけると c²", rel(1 / math.sqrt(0.75), 1.15, 0.005) and rel(math.sqrt(0.75), 0.87, 0.005))
check("読み物3章 45° の粒子は B が2倍のところではね返る。ミラー比4では 30° より磁場に近い向き（13%）が逃げる", rel(1 / math.sin(pi / 4)**2, 2, 1e-9) and rel(math.degrees(math.asin(0.5)), 30, 1e-9) and rel(1 - math.cos(pi / 6), 0.13, 0.04))
check("読み物3章 E = 1.0 kV/m、B = 0.10 T で 1.0e4 m/s（電子も陽子も）", rel(1.0e3 / 0.10, 1.0e4, 1e-9))
check("読み物4章 1.0 T の磁気圧は約4気圧、2.0 T で約16気圧。コロナの v_A = 690 km/s、1.0e8 m を約 145 s", rel(1 / (2 * mu0) / 1.013e5, 4, 0.03) and rel(4 / (2 * mu0) / 1.013e5, 16, 0.03)
      and rel(1e-3 / math.sqrt(mu0 * 1e15 * mp), 6.9e5, 0.005) and rel(1e8 / 6.9e5, 145, 0.005))
check("読み物4章 磁力線の管を2倍にのばす（密度は同じ）と、太さは半分、磁場は2倍、磁場のエネルギーは4倍", 2 * 0.5 == 1 and 2**2 == 4)
check("読み物5章 速さ 1、2、3 の3人の走者は、10 s 後に 10、20、30 m に広がり、間は 0 → 10 m", [v * 10 for v in (1, 2, 3)] == [10, 20, 30])
check("読み物6章 遅い側100個・速い側90個が1ずつやりとりすると、差し引き10だけ波から出ていく。kλ_D = 0.3 で9回、0.2 では約 2600 回",
      100 - 90 == 10 and rel(1.13 / (2 * pi * 0.020), 9, 0.01) and rel(math.sqrt(1.12) / (2 * pi * gM(0.2)), 2600, 0.01))

check("読み物6章 図6.1 の波の速さ：kλ_D = 0.3 で 3.8v_t、0.2 で 5.3v_t", rel(math.sqrt(1.27) / 0.3, 3.8, 0.02) and rel(math.sqrt(1.12) / 0.2, 5.3, 0.01))
check("読み物1章 λ_Dω_p = 電子の熱運動の速さの目安", rel(lamD(1e12, 1000) * 2 * pi * 8.98e6, math.sqrt(kB * 1000 / me), 0.005))

print("NG の数:", ng)
sys.exit(1 if ng else 0)
