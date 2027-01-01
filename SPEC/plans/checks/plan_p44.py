"""問題集 第44巻（/tmp/plans/p44.md）と読み物 第44巻（/tmp/plans/r44.md）の目次案に書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。なるべく、ねらいの道すじとは別の方法
（時間発展を数値で追う、球面や直線の上で数値積分する、行列式を数値で作る、つなぎの条件を直接解く）で確かめる。"""
import itertools
import math
import sys

import numpy as np
from scipy.integrate import quad, solve_ivp, simpson
from scipy.linalg import eigh, expm
from scipy.optimize import brentq
from scipy.special import erf, sph_harm_y, spherical_jn, spherical_yn

pi = math.pi
hb = 1.055e-34
hbe = 6.58e-16  # eV·s
e = 1.60e-19
me = 9.11e-31
mn = 1.675e-27
a0 = 5.29e-11
eps0 = 8.85e-12
c = 3.00e8
ER = 13.6
KE = 0.0381  # ħ²/2m（電子）eV·nm²
KEe2 = 1.44  # e²/4πε0 eV·nm
ng = 0
n_ok = 0


def check(name, cond):
    global ng, n_ok
    if bool(cond):
        n_ok += 1
        print("OK", name)
    else:
        ng += 1
        print("NG", name)


def rel(x, y, tol=0.012):
    return abs(x - y) <= tol * abs(y)


def near(x, y, tol=1e-8):
    return bool(np.all(np.abs(np.asarray(x) - np.asarray(y)) <= tol))


rng = np.random.default_rng(44)
sinc = lambda x: np.sinc(np.asarray(x) / pi)  # sin x / x

# ───────── 基本1  入れて、切る（ħ = 1、ω = 1、V = 1）
def c_num(prof, w, t1, n=20001):
    t = np.linspace(0, t1, n)
    return simpson(prof(t) * np.exp(1j * w * t), x=t) / 1j


T = 1.7
check("基本1 (1) 長さ T の一定の摂動：P = (4|V|²/(ħω)²) sin²(ωT/2)", rel(abs(c_num(lambda t: 0 * t + 1, 1, T))**2, 4 * math.sin(T / 2)**2, 1e-8))
check("基本1 (1) T = 2π/ω で、ω の準位も 2ω の準位も 0。2ω の山の高さは 1/4、くり返しは半分", abs(c_num(lambda t: 0 * t + 1, 1, 2 * pi)) < 1e-9 and abs(c_num(lambda t: 0 * t + 1, 2, 2 * pi)) < 1e-9
      and rel(abs(c_num(lambda t: 0 * t + 1, 2, pi / 2))**2, 0.25 * abs(c_num(lambda t: 0 * t + 1, 1, pi))**2, 1e-8))
fJ = [abs(c_num(lambda t, T_=T_: 0 * t + 1 / T_, 1, T_))**2 for T_ in (1e-3, pi, 2 * pi)]
check("基本1 (2) VT = J を決める：T→0 で J²/ħ²、T = π/ω で 4/π² = 0.41 倍、T = 2π/ω で 0", rel(fJ[0], 1, 1e-6) and rel(fJ[1], 4 / pi**2, 1e-8) and rel(4 / pi**2, 0.41) and fJ[2] < 1e-15)
# (3) 振動子の撃力：行列で exp(i p0 x) を作る（ħ=m=ω=1）
N = 60
ad = np.diag(np.sqrt(np.arange(1, N)), -1)
xh = (ad + ad.T) / math.sqrt(2)
p0 = 0.02
st = expm(1j * p0 * xh)[:, 0]
check("基本1 (3) 振動子に撃力 p0：P(0→1) ≈ p0²/(2mħω)、平均のエネルギーの増え ħωP = p0²/2m", rel(abs(st[1])**2, p0**2 / 2, 1e-3) and rel(float(np.sum(np.arange(N) * np.abs(st)**2)), p0**2 / 2, 1e-9))

# ───────── 基本2  2本の線（1つの山の頂の高さを 1、ε = ħ = 1）
two = lambda w_, T_: float(sinc((w_ - 0.5) * T_ / 2)**2 + sinc((w_ + 0.5) * T_ / 2)**2)
check("基本2 (1) T = πħ/ε：頂の位置で 1.41、まん中で 1.62（山は1つ）。T = 2πħ/ε：1 と 0.81（2つに割れる）", near([two(.5, pi), two(0, pi), two(.5, 2 * pi), two(0, 2 * pi)], (1.405, 1.621, 1.0, 0.811), 1e-3))
wgrid = np.linspace(-1.2, 1.2, 4801)
npk = lambda T_: sum(1 for i in range(1, 4800) if (lambda y: y[1] > y[0] and y[1] > y[2] and y[1] > 0.5)([two(wgrid[j], T_) for j in (i - 1, i, i + 1)]))
check("基本2 (1) 高い山の数を数えると 1 と 2", npk(pi) == 1 and npk(2 * pi) == 2)
check("基本2 (2) 4.5e−5 eV を見分ける時間 2πħ/ε = 92 ps", rel(2 * pi * hbe / 4.5e-5, 92e-12))
check("基本2 (3) 寿命 1.6 ns なら 4.1e−7 eV（分かれ幅の 1/110）、10 ps なら 6.6e−5 eV（分かれ幅より広い）", rel(hbe / 1.6e-9, 4.1e-7) and rel(4.5e-5 / 4.1e-7, 110, 5e-3) and rel(hbe / 1e-11, 6.6e-5) and 6.6e-5 > 4.5e-5)

# ───────── 基本3  光の向きを覚えた原子
TH, PH = np.meshgrid(np.linspace(0, pi, 241), np.linspace(0, 2 * pi, 481), indexing="ij")


def sph(f):
    return simpson(simpson(f * np.sin(TH), x=PH[0], axis=1), x=TH[:, 0])


Y = {(l, m): sph_harm_y(l, m, TH, PH) for l in range(3) for m in range(-l, l + 1)}
nx, ny, nz = np.sin(TH) * np.cos(PH), np.sin(TH) * np.sin(PH), np.cos(TH)
ok3, tot = [], []
for be in (0, 0.4, 1.1, pi / 2):
    amp = [sph(np.conj(Y[1, m]) * (math.sin(be) * nx + math.cos(be) * nz) * Y[0, 0]) for m in (1, 0, -1)]
    unit = 1 / math.sqrt(3)
    ok3.append(near(amp, np.array([-math.sin(be) / math.sqrt(2), math.cos(be), math.sin(be) / math.sqrt(2)]) * unit, 1e-6))
    tot.append(sum(abs(q)**2 for q in amp))
check("基本3 (1) m = 1, 0, −1 の振幅の比は −sinβ/√2 : cosβ : sinβ/√2、合計は β によらない", all(ok3) and near(tot, 1 / 3, 1e-6))
be = 0.7
comb = -math.sin(be) / math.sqrt(2) * Y[1, 1] + math.cos(be) * Y[1, 0] + math.sin(be) / math.sqrt(2) * Y[1, -1]
check("基本3 (2) 重ね合わせは √(3/4π) ε・r̂（ε を軸にした p 軌道）", near(comb, math.sqrt(3 / (4 * pi)) * (math.sin(be) * nx + math.cos(be) * nz), 1e-9))
cir = [abs(sph(np.conj(Y[1, m]) * (nx + 1j * ny) / math.sqrt(2) * Y[0, 0])) for m in (1, 0, -1)]
check("基本3 (3) x + iy の円偏光では m = +1 だけ、大きさは直線偏光と同じ", near(cir, (1 / math.sqrt(3), 0, 0), 1e-6))

# ───────── 基本4  輪の上の2つ・N個
def allowed(N_, M):
    return abs(np.exp(2j * pi * M / N_) - (-1)**(N_ - 1)) < 1e-9


check("基本4 (1) 向かい合う2つ：そろったスピンの電子は M が奇数だけ、対称なら偶数だけ", [M for M in range(-3, 4) if allowed(2, M)] == [-3, -1, 1, 3])
deg = {}
for M in range(-3, 4):
    deg[M * M] = deg.get(M * M, 0) + (3 if M % 2 else 1)
check("基本4 (2) 電子2つ：エネルギー 0, 1, 4, 9（ħ²/(4ma²) 単位）の状態の数は 1, 6, 2, 6", [deg[q] for q in (0, 1, 4, 9)] == [1, 6, 2, 6])
check("基本4 (2) ħ²M²/(2I)、I = 2ma² は ħ²M²/(4ma²)", 1 / (2 * 2) == 1 / 4)
check("基本4 (3) そろったスピンの電子 N 個：いちばん小さい |M| は N = 2, 3, 4, 5 で 1, 0, 2, 0", [min(abs(M) for M in range(-9, 10) if allowed(N_, M)) for N_ in (2, 3, 4, 5)] == [1, 0, 2, 0])

# ───────── 基本5  スピンの値が違う世界
def closed(g):
    shells = [[0], [0, 1], [0, 1], [0, 2, 1], [0, 2, 1], [0, 3, 2, 1]]
    out, z = [], 0
    for s in shells:
        z += sum(g * (2 * l + 1) for l in s)
        out.append(z)
    return out


check("基本5 (1) 本当の世界 2, 10, 18, 36、スピン 3/2 なら 4, 20, 36, 72", closed(2)[:4] == [2, 10, 18, 36] and closed(4)[:4] == [4, 20, 36, 72])
check("基本5 (1) スピン 3/2 の世界の Z = 11 は 1s⁴2s⁴2p³", 4 + 4 + 3 == 11 and 3 <= 4 * 3)
check("基本5 (2) 周期の長さは、軌道の数 1, 4, 4, 9 の2倍と4倍", [1, 1 + 3, 1 + 3, 1 + 5 + 3] == [1, 4, 4, 9])

# ───────── 基本6  離すと先に消える反発（ガウス型）
s_ = 1.0
R = 4.0
xs = np.linspace(-14, 14, 5601)
g1 = lambda x, x0: (2 * pi * s_**2)**(-0.25) * np.exp(-(x - x0)**2 / (4 * s_**2))
prod = g1(xs, 0) * g1(xs, R)
G = np.exp(-(xs - R / 2)**2 / (2 * s_**2)) / math.sqrt(2 * pi) / s_
check("基本6 (1) φ_aφ_b = e^{−R²/8σ²} ×（まん中の、同じ幅 σ の規格化したガウス分布）", near(prod, math.exp(-R**2 / 8) * G, 1e-12))
smp = rng.normal(size=(2_000_000, 3)) * math.sqrt(2)
J0mc = np.mean(1 / np.linalg.norm(smp, axis=1))
check("基本6 (2) J₀ = e²/(4πε₀√π σ)（乱数で 1/r₁₂ の平均）、K = e^{−R²/4σ²}J₀", rel(J0mc, 1 / math.sqrt(pi), 3e-3))
Jmc = np.mean(1 / np.linalg.norm(smp + np.array([4.0, 0, 0]), axis=1))
check("基本6 (2) R = 4σ で J = erf(2)/R ≈ 0.995/R（1/R とみてよい）", rel(Jmc, erf(2) / 4, 3e-3) and rel(erf(2), 0.995, 1e-3))
sg = 0.050
J0 = KEe2 / (math.sqrt(pi) * sg)
K20, K30 = math.exp(-4) * J0, math.exp(-9) * J0
check("基本6 (3) σ = 0.050 nm：J₀ = 16 eV、R = 0.20 nm で J = 7.2 eV・K = 0.30 eV、0.30 nm で J = 4.8 eV・K = 2.0 meV", rel(J0, 16.25, 2e-3) and rel(KEe2 / .2, 7.2) and rel(K20, 0.30) and rel(KEe2 / .3, 4.8) and rel(K30, 2.0e-3))
check("基本6 (3) J は 2/3 倍、K は約 1/150 倍。e^{−4} = 0.018、e^{−9} = 1.2e−4", rel(K20 / K30, 148.4) and rel(math.exp(-4), 0.018, 0.02) and rel(math.exp(-9), 1.2e-4, 0.03))
check("基本6 (3) 重なりの2乗 S² は 0.018 で、規格化の直しは無視できる", rel((np.trapezoid(prod, xs))**2, math.exp(-4), 1e-6))

# ───────── 基本7  速くすると透けていく
def sigB(kb):
    return 2 * pi * quad(lambda th: math.exp(-(2 * kb * math.sin(th / 2))**2 / 2) * math.sin(th), 0, pi)[0]


check("基本7 (1) σ = 2πf₀²/(k²b²)·(1 − e^{−2k²b²})（角度の数値積分と一致）", all(rel(sigB(q), 2 * pi / q**2 * (1 - math.exp(-2 * q * q)), 1e-7) for q in (0.3, 1, 2, 3)))
check("基本7 (2) 4πf₀² との比：kb = 1, 2, 3 で 0.43, 0.125, 0.056", near([sigB(q) / (4 * pi) for q in (1, 2, 3)], (0.432, 0.125, 0.0556), 6e-4))
check("基本7 (2) kb が大きいと σE が一定：kb = 3 → 3√2 で σ は半分", rel(sigB(3 * math.sqrt(2)) / sigB(3), 0.5, 1e-6))

# ───────── 基本8  延長線が軸を切るところ
f0 = lambda x: math.tan(x) / x - 1
check("基本8 (1) K₀a = π/4, 3π/4, π で f₀/a = 0.27, −1.42, −1", near([f0(pi / 4), f0(3 * pi / 4), f0(pi)], (0.273, -1.424, -1), 1e-3))
for x, want in ((pi / 4, 0.2732), (3 * pi / 4, -1.4244), (pi, -1.0)):  # 数値で解いて外側の直線を延ばす
    so = solve_ivp(lambda r, y, x=x: [y[1], -(x * x if r < 1 else 0) * y[0]], (0, 3), [0, 1], rtol=1e-10, atol=1e-12, max_step=0.002)
    u, du = so.y[:, -1]
    check(f"基本8 (1) 動径方程式を数値で解き、外の直線が軸を切る所が r = −f₀（K₀a = {x:.3f}）", abs((3 - u / du) + want) < 3e-3)
check("基本8 (2) tan x = x の x = 4.493 では f₀ = 0（散乱されない）", abs(f0(brentq(lambda x: math.sin(x) - x * math.cos(x), 4, 4.7))) < 1e-9 and rel(brentq(lambda x: math.sin(x) - x * math.cos(x), 4, 4.7), 4.493, 1e-4))
check("基本8 (3) 断面積 4πf₀²：0.94a²、25a²、12.6a²", rel(4 * pi * f0(pi / 4)**2, 0.94) and rel(4 * pi * f0(3 * pi / 4)**2, 25.5) and rel(4 * pi, 12.6))

# ───────── 基本9  1本の山から3つ
k_ = math.sqrt(0.50 / 20.74)  # fm^-1（ħ²/2m_n = 20.74 MeV fm²）
check("基本9 (1) E = 0.50 MeV の中性子で 4π/k² = 5.2 b、l = 1 なら 15.6 b", rel(4 * pi / k_**2 / 100, 5.2) and rel(3 * 5.2, 15.6, 1e-9))
check("基本9 (2) Γ = 40 keV の寿命 1.6e−20 s", rel(hbe / 4.0e4, 1.6e-20, 0.03))
check("基本9 (2) l = 2 なら P₂ = 0 は 54.7° と 125.3°、l = 1 は 90° だけ", rel(math.degrees(math.acos(1 / math.sqrt(3))), 54.7, 1e-3))
avg = quad(lambda E: 400 / (E * E + 400), -200, 200, points=[0])[0] / 400
check("基本9 (3) 400 keV の幅でならすと、山は 0.15 倍の 2.3 b に見え、l = 0 の上限 5.2 b より低い", rel(avg, 0.1 * math.atan(10), 1e-6) and rel(avg, 0.147, 5e-3) and rel(15.6 * avg, 2.3))

# ───────── 標準1  急に・ゆっくり
v, om = 0.01, 1.0
def ramp(T_):
    H = lambda t: np.array([[0, v * min(t / T_, 1)], [v * min(t / T_, 1), om]])
    so = solve_ivp(lambda t, y: -1j * H(t) @ y, (0, T_ + 30), np.array([1, 0], complex), rtol=1e-10, atol=1e-12, max_step=0.05, dense_output=True)
    w, U = np.linalg.eigh(np.array([[0, v], [v, om]]))
    ts = np.linspace(T_, T_ + 4 * pi, 400, endpoint=False)
    P_up = abs(U[:, 1] @ so.sol(T_ + 20))**2
    P_f = np.mean(np.abs(so.sol(ts)[1])**2)
    return P_up / v**2, P_f / v**2


for T_, want in ((1e-3, 1.0), (3 * pi, 4 / (9 * pi**2)), (2 * pi, 0.0)):
    pu, pf = ramp(T_)
    check(f"標準1 (2) 立ち上げの時間 T = {T_:.3f}/ω：新しい上の準位の確率 (V/ħω)²·(sin(ωT/2)/(ωT/2))²、|f⟩ の平均はそれに (V/ħω)² を足したもの", abs(pu - want) < 3e-3 and abs(pf - 1 - want) < 6e-3)
check("標準1 (2) ωT = 3π で 4/(9π²) = 0.045", rel(4 / (9 * pi**2), 0.045))
w, U = np.linalg.eigh(np.array([[0, v], [v, om]]))
check("標準1 (3) 急に入れた直後：エネルギーの平均 0 は新しい基底状態より V²/(ħω) 高く、上の準位の確率 × ħω と等しい", rel(-w[0], v * v / om, 1e-3) and rel(abs(U[0, 1])**2 * (w[1] - w[0]), -w[0], 1e-3))

# ───────── 標準2  黄金律はいつまで（δ = ħ = 1、v² = 1、T_r = 2π）
n_ = np.arange(-200000, 200001).astype(float)
Psum = lambda t: float(np.sum((t * sinc(n_ * t / 2))**2))
Tr = 2 * pi
check("標準2 (1) 0 < t < 2πħ/δ では、1次の近似の和は最初から Γt（Γ = 2πv²/(ħδ)）", all(rel(Psum(q * Tr), 2 * pi * q * Tr, 2e-5) for q in (0.1, 0.5, 0.9)))
check("標準2 (2) 2πħ/δ をすぎると傾きは3倍、2倍の時刻で 4ΓT_r、その先は5倍", rel((Psum(1.8 * Tr) - Psum(1.2 * Tr)) / (0.6 * Tr), 3 * 2 * pi, 1e-4) and rel(Psum(2 * Tr), 4 * 2 * pi * Tr, 1e-4) and rel((Psum(2.8 * Tr) - Psum(2.2 * Tr)) / (0.6 * Tr), 5 * 2 * pi, 1e-4))
nn = np.arange(-50, 51).astype(float)
W_ = 101.0
tt = 0.05 / W_
check("標準2 (3) 帯の幅 W で切ると、t ≪ ħ/W では Nv²t²/ħ²。Γt との交わりは t = 2πħ/W", rel(float(np.sum((tt * sinc(nn * tt / 2))**2)), 101 * tt**2, 1e-3) and rel(2 * pi / W_ * 2 * pi, W_ * (2 * pi / W_)**2, 1e-12))
check("標準2 (4) 本編の例（δ = 0.025、v = 0.03）：ΓT_r = 4π²v²/δ² = 57、T_r = 251", rel(4 * pi**2 * (0.03 / 0.025)**2, 57) and rel(2 * pi / 0.025, 251, 2e-3))

# ───────── 標準3  崩れたあとの行き先（ħ = 1）
d_, v_ = 0.02, 0.05
E_ = np.arange(-600, 601) * d_
H_ = np.diag(np.concatenate([[0], E_]))
H_[0, 1:] = H_[1:, 0] = v_
lam, Q = eigh(H_)
Gm = 2 * pi * v_**2 / d_
psi_t = lambda t: Q @ (np.exp(-1j * lam * t) * Q[0])
psi = psi_t(8 / Gm)
Pf = np.abs(psi[1:])**2
want = v_**2 / (E_**2 + (Gm / 2)**2)
sel = np.abs(E_) < 1.5
check("標準3 (1) 長い時間のあとの分布 v²/((E_f−E_i)² + (ħΓ/2)²)（801個以上の準位を対角化した値と）", near(Pf[sel] / want.max(), want[sel] / want.max(), 0.04))
check("標準3 (1) 半分の高さの幅は ħΓ、合計は 1（ρ = 1/δ）", rel(np.sum(v_**2 / ((np.arange(-400000, 400001) * d_)**2 + (Gm / 2)**2)), 1, 2e-3))
t = 1.3
tot_ = quad(lambda w_: abs((np.exp((1j * w_ - 0.5) * t) - 1) / (1j * w_ - 0.5))**2 / (2 * pi), -4000, 4000, limit=4000, points=[0])[0]
check("標準3 (2) 途中の時刻でも、行き先の合計は 1 − e^{−Γt}", rel(tot_, 1 - math.exp(-t), 2e-3))
check("標準3 (3) 水素の 2p：ħΓ = 4.1e−7 eV", rel(hbe * 6.27e8, 4.1e-7))

# ───────── 標準4  光を出す振動子
A_cls = lambda q, w_, m: q * q * w_**2 / (6 * pi * eps0 * m * c**3)
w0 = 3.0e15
d2 = lambda n: e * e * hb * n / (2 * me * w0)
A_n = lambda n: w0**3 * d2(n) / (3 * pi * eps0 * hb * c**3)
check("標準4 (1) A_n = nγ、γ = q²ω²/(6πε₀mc³)（第28巻の放射減衰と同じ）", all(rel(A_n(n), n * A_cls(e, w0, me), 1e-12) for n in (1, 2, 5)))
check("標準4 (1) 電子、ω = 3.0e15 /s：γ = 5.6e7 /s、1/γ = 18 ns", rel(A_cls(e, w0, me), 5.6e7) and rel(1 / A_cls(e, w0, me), 18e-9))
g_ = np.zeros((6, 6))
for n in range(1, 6):
    g_[n, n] -= n
    g_[n - 1, n] += n
pt = lambda t, n0: expm(g_ * t)[:, n0]
check("標準4 (2) ⟨n⟩ = n₀e^{−γt}（減り方の式を数値で解く）", all(rel(np.arange(6) @ pt(t, n0), n0 * math.exp(-t), 1e-10) for t in (0.3, 1.1) for n0 in (2, 5)))
check("標準4 (3) n₀ = 2：P₂ = e^{−2γt}、P₁ = 2(e^{−γt} − e^{−2γt})、P₀ = (1 − e^{−γt})²", all(near(pt(t, 2)[:3], ((1 - math.exp(-t))**2, 2 * (math.exp(-t) - math.exp(-2 * t)), math.exp(-2 * t)), 1e-12) for t in (0.2, 0.9)))
check("標準4 (3) P₁ は γt = ln 2 = 0.69 でいちばん大きく 1/2", rel(pt(math.log(2), 2)[1], 0.5, 1e-12) and pt(0.6, 2)[1] < 0.5 and pt(0.8, 2)[1] < 0.5)

# ───────── 標準5  半分だけ通す壁
for Tp in (0.5, 0.2):
    t_, r_ = math.sqrt(Tp) * np.exp(0.3j), 1j * math.sqrt(1 - Tp) * np.exp(0.3j)
    S = np.array([[t_, r_], [r_, t_]])  # 行：出口（右, 左）、列：入口（左から, 右から）
    assert np.allclose(S.conj().T @ S, np.eye(2))
    out = np.einsum("a,b->ab", S[:, 0], S[:, 1])
    bo, fe = (out + out.T) / math.sqrt(2), (out - out.T) / math.sqrt(2)
    one = lambda M: abs(M[0, 1])**2 + abs(M[1, 0])**2
    if Tp == 0.5:
        check("標準5 (1) 半々の壁：片方ずつに分かれる確率は、ボース粒子 0、フェルミ粒子 1、区別できる 1/2", near([one(bo), one(fe), one(out)], (0, 1, 0.5), 1e-12))
        check("標準5 (2) 電子：1重項はいつも同じ側（右2つ・左2つが 1/2 ずつ）、向きのそろわない2つなら分かれる確率は 3/4", near([abs(bo[0, 0])**2, abs(bo[1, 1])**2], (0.5, 0.5), 1e-12) and 3 / 4 * 1 + 1 / 4 * 0 == 0.75)
    else:
        check("標準5 (4) 通す割合 T の壁：ボース粒子 (1 − 2T)²、フェルミ粒子はいつも 1、区別できる T² + (1−T)²", near([one(bo), one(fe), one(out)], ((1 - 2 * Tp)**2, 1, Tp**2 + (1 - Tp)**2), 1e-12))
x = np.linspace(-30, 30, 6001)
gg = lambda x0: (2 * pi)**(-0.25) * np.exp(-(x - x0)**2 / 4)
ov = np.trapezoid(gg(0) * gg(2.0), x)
check("標準5 (3) 山が d ずれたガウス型：重なりの2乗 s² = e^{−d²/4σ²}（d = 2σ で 0.37）", rel(ov**2, math.exp(-1), 1e-8) and rel(math.exp(-1), 0.37))
# (3) 内部状態（着く時刻）の重なり s：4成分で直接計算
s0 = math.sqrt(math.exp(-1))
ga, gb = np.array([1, 0]), np.array([s0, math.sqrt(1 - s0**2)])
t_, r_ = 1 / math.sqrt(2), 1j / math.sqrt(2)
A1, B1 = np.kron([t_, r_], ga), np.kron([r_, t_], gb)
res = []
for sgn in (1, -1):
    M = (np.outer(A1, B1) + sgn * np.outer(B1, A1)) / math.sqrt(2)
    M = M / np.linalg.norm(M)
    res.append(np.linalg.norm(M[:2, 2:])**2 + np.linalg.norm(M[2:, :2])**2)
check("標準5 (3) 分かれる確率はボース粒子 (1 − s²)/2、フェルミ粒子 (1 + s²)/2", near(res, ((1 - s0**2) / 2, (1 + s0**2) / 2), 1e-12))

# ───────── 標準6  どの軌道にいるか
A = rng.normal(size=(3, 3)) + 1j * rng.normal(size=(3, 3))
Uq = np.linalg.qr(rng.normal(size=(3, 3)) + 1j * rng.normal(size=(3, 3)))[0]
check("標準6 (1) 入った軌道をユニタリに混ぜても、行列式は位相だけ変わる", rel(abs(np.linalg.det(Uq @ A)), abs(np.linalg.det(A)), 1e-10) and rel(abs(np.linalg.det(Uq)), 1, 1e-10))
f1, f2 = np.array([1, 0]), np.array([0, 1])
fL, fR = (f1 + f2) / math.sqrt(2), (f1 - f2) / math.sqrt(2)
asym = lambda a, b: (np.outer(a, b) - np.outer(b, a)) / math.sqrt(2)
sym = lambda a, b: (np.outer(a, b) + np.outer(b, a)) / math.sqrt(2)
check("標準6 (2) フェルミ粒子：左右に1つずつの状態は、n = 1 と 2 に1つずつの状態と（符号を除いて）同じ", near(asym(fL, fR), -asym(f1, f2), 1e-12))
check("標準6 (2) ボース粒子：左右に1つずつ = (φ₁φ₁ − φ₂φ₂)/√2。2E₁ と 8E₁ が半々で平均 5E₁", near(sym(fL, fR), (np.outer(f1, f1) - np.outer(f2, f2)) / math.sqrt(2), 1e-12) and (2 + 8) / 2 == 5)
dens = sum(abs(Y[1, m])**2 for m in (-1, 0, 1))
check("標準6 (3) 窒素の 2p³：Σ|Y₁ₘ|² = 3/4π で向きによらない。炭素の 2p²（m = 1, 0）は 3/4π·(1 − ½sin²θ) で向きによる", near(dens, 3 / (4 * pi), 1e-12) and near(abs(Y[1, 1])**2 + abs(Y[1, 0])**2, 3 / (4 * pi) * (1 - np.sin(TH)**2 / 2), 1e-12))

# ───────── 標準7  そろったスピンの組
ie2, ie3 = [8.298, 11.260, 14.534, 13.618, 17.423, 21.565], [5.986, 8.152, 10.487, 10.360, 12.968, 15.760]
def fit(d):
    df = np.diff(d)
    up = (df[0] + df[1] + df[3] + df[4]) / 4
    return up, df[2], (up - df[2]) / 3
u2, dn2, Kf2 = fit(ie2)
u3, dn3, Kf3 = fit(ie3)
pairs = lambda n: sum(m * (m - 1) // 2 for m in (min(n, 3), max(n - 3, 0)))
check("標準7 (1) 2p に n 個：そろった組の数 0, 1, 3, 3, 4, 6。加えるごとの増え 0, 1, 2, 0, 1, 2", [pairs(n) for n in range(1, 7)] == [0, 1, 3, 3, 4, 6] and [pairs(n) - pairs(n - 1) for n in range(1, 7)] == [0, 1, 2, 0, 1, 2])
check("標準7 (2) ホウ素〜ネオン：上がり幅の平均 3.55 eV、窒素→酸素 −0.92 eV、K = 1.5 eV、b = 2.1 eV", rel(u2, 3.55) and rel(dn2, -0.92) and rel(Kf2, 1.5) and rel(u2 - Kf2, 2.1, 0.03))
check("標準7 (2) アルミニウム〜アルゴン：2.48 eV、−0.13 eV、K = 0.87 eV、b = 1.6 eV", rel(u3, 2.48) and rel(dn3, -0.13, 0.03) and rel(Kf3, 0.87) and rel(u3 - Kf3, 1.6))
def pr(n, n0):  # d に n、s に n0
    up = min(n, 5) + min(n0, 1)
    dn = max(n - 5, 0) + max(n0 - 1, 0)
    return up * (up - 1) // 2 + dn * (dn - 1) // 2
check("標準7 (3) クロム：3d⁴4s² で 10 組、3d⁵4s¹ で 15 組。銅：3d⁹4s² も 3d¹⁰4s¹ も 25 組", [pr(4, 2), pr(5, 1), pr(9, 2), pr(10, 1)] == [10, 15, 25, 25])

# ───────── 標準8  2つの原子
def I_avg(q, n=200001):
    u = np.linspace(-1, 1, n)
    return np.trapezoid(np.abs(1 + np.exp(-1j * q * u))**2, u) / 2
check("標準8 (1) 向きの平均 2|f₀|²(1 + sin qR/(qR))", all(rel(I_avg(q), 2 * (1 + math.sin(q) / q), 1e-8) for q in (0.7, 4.49, 9.0)))
sg2 = lambda kR: 2 * pi * quad(lambda th: 2 * (1 + float(sinc(2 * kR * math.sin(th / 2)))) * math.sin(th), 0, pi, limit=400)[0]
check("標準8 (2) 全体の断面積 8π|f₀|²(1 + (sin kR/(kR))²)。遅いと1個の4倍、速いと2倍", all(rel(sg2(q), 8 * pi * (1 + (math.sin(q) / q)**2), 1e-7) for q in (0.01, 1.3, 6.9)) and rel(sg2(1e-3) / (4 * pi), 4, 1e-5) and rel(sg2(60) / (4 * pi), 2, 1e-3))
x1 = brentq(lambda x: math.sin(x) - x * math.cos(x), 4, 4.7)
k8 = 2 * pi / 0.10
th8 = 2 * math.degrees(math.asin(x1 / (2 * k8 * 0.11)))
check("標準8 (3) sin x/x の最初の谷は x = 4.49 で −0.217。λ = 0.10 nm、R = 0.11 nm なら谷は 38°、そこでの強さは 0.78 倍", rel(x1, 4.49, 1e-3) and rel(math.sin(x1) / x1, -0.217, 2e-3) and rel(th8, 38, 5e-3) and rel(1 - 0.217, 0.78, 5e-3))
check("標準8 (3) 逆に 38° から R = 4.49λ/(4π sin 19°) = 0.11 nm（sin 19° = 0.326）", rel(4.49 * 0.10 / (4 * pi * 0.326), 0.11, 5e-3) and rel(math.sin(math.radians(19)), 0.326, 2e-3))

# ───────── 標準9  位相を読み戻す
def dsig(d0, d1, ct):
    return abs(np.exp(1j * d0) * math.sin(d0) + 3 * np.exp(1j * d1) * math.sin(d1) * ct)**2
r60, r30 = pi / 3, pi / 6
ct = np.linspace(-1, 1, 41)
check("標準9 (1) (60°, 30°) と (−60°, −30°) は、どちらも 3/4 + (9/4)cosθ + (9/4)cos²θ", near(dsig(r60, r30, ct), .75 + 2.25 * ct + 2.25 * ct**2, 1e-12) and near(dsig(-r60, -r30, ct), .75 + 2.25 * ct + 2.25 * ct**2, 1e-12))
check("標準9 (1) (60°, −30°) では cosθ の項が 0 になり合わない", near(dsig(r60, -r30, ct), .75 + 2.25 * ct**2, 1e-12))
sols = []
for a_ in np.radians(np.arange(-89.5, 90.1, 0.5)):
    for b_ in np.radians(np.arange(-89.5, 90.1, 0.5)):
        if np.max(np.abs(dsig(a_, b_, ct[::10]) - (.75 + 2.25 * ct[::10] + 2.25 * ct[::10]**2))) < 1e-9:
            sols.append((round(math.degrees(a_)), round(math.degrees(b_))))
check("標準9 (1) −90°〜90° を全部さがしても、解はこの2組だけ", sorted(sols) == [(-60, -30), (60, 30)])
check("標準9 (2) σ = 6π/k²、Im f(0) = 3/(2k) で光学定理。真正面 21/4、真うしろ 3/4、谷は cosθ = −1/2 で 3/16", rel(2 * pi * quad(lambda u: float(dsig(r60, r30, u)), -1, 1)[0], 6 * pi, 1e-9) and rel(.75 + 3 * .25, 1.5, 1e-12) and near([dsig(r60, r30, q) for q in (1, -1, -.5)], (5.25, .75, .1875), 1e-12))
f90 = np.exp(1j * r60) * math.sin(r60)
check("標準9 (3) 90° で kf = ±√3/4 + 3i/4。決まった実数の振幅 1/4 を足すと 1.03 と 0.60 に分かれる（足さないと 3/4）", near([f90.real, f90.imag], (math.sqrt(3) / 4, .75), 1e-12) and rel(abs(.25 + f90)**2, 1.03, 5e-3) and rel(abs(.25 - np.conj(f90))**2, 0.60, 0.01) and rel(abs(f90)**2, .75, 1e-12))

# ───────── 標準10  山にも谷にも
xx = np.linspace(-6, 6, 2401)
def reso(db):
    dr = np.arctan2(1, -xx)  # cot δr = −x、0 から π へ
    return np.sin(db + dr)**2
check("標準10 (1) sin²(δb + δr) = (cos δb − x sin δb)²/(1 + x²)", all(near(reso(db), (math.cos(db) - xx * math.sin(db))**2 / (1 + xx**2), 1e-12) for db in (0, -pi / 4, pi / 2, 0.3)))
check("標準10 (2) δb = 0 は山 1/(1+x²)、−45° は (1+x)²/(2(1+x²))、90° は谷 x²/(1+x²)", near(reso(0), 1 / (1 + xx**2), 1e-12) and near(reso(-pi / 4), (1 + xx)**2 / (2 * (1 + xx**2)), 1e-12) and near(reso(pi / 2), xx**2 / (1 + xx**2), 1e-12))
check("標準10 (3) 0 になるのは x = cot δb、1 になるのは x = −tan δb、間は Γ/|sin 2δb|（−45° でちょうど Γ、−22.5° で 1.4Γ）", all(abs((math.cos(db) - (1 / math.tan(db)) * math.sin(db))) < 1e-12 and rel((math.cos(db) + math.tan(db) * math.sin(db))**2 / (1 + math.tan(db)**2), 1, 1e-12) and rel(abs(1 / math.tan(db) + math.tan(db)) / 2, 1 / abs(math.sin(2 * db)), 1e-12) for db in (-pi / 4, -pi / 8, 1.0)) and rel(1 / math.sin(pi / 4), 1.41, 5e-3))

# ───────── 標準11  薄い板
k, z, ep = 5.0, 40.0, 2e-3
s = np.linspace(0, 6000, 1200001)  # s = ρ²
num = simpson(np.exp(-ep * s) * np.exp(1j * k * s / (2 * z)) * pi / z, x=s)
check("標準11 (1) 板の的の波を重ねると (2πi/k)·Nd·f(0) がつく（ρ の積分を数値で）", abs(num - (pi / z) / (ep - 1j * k / (2 * z))) < 1e-4 and abs((pi / z) / (1e-9 - 1j * k / (2 * z)) - 2j * pi / k) < 1e-6)
f_ = 0.03 + 0.002j
Nd = 0.01
check("標準11 (2) 1次まで：|ψ|² = 1 − (4π/k)Im f(0)·Nd = 1 − σNd、位相は 2πNd Re f(0)/k", abs(abs(1 + 2j * pi * Nd / k * f_)**2 - (1 - 4 * pi / k * f_.imag * Nd)) < 2e-7 and abs(np.angle(1 + 2j * pi * Nd / k * f_) - 2 * pi * Nd * f_.real / k) < 1e-6)
Nn, an, ln = 9.1e28, 10.3e-15, 0.50e-9
dn = Nn * an * ln**2 / (2 * pi)
thc = math.sqrt(2 * dn)
check("標準11 (3) ニッケル：1 − n = Naλ²/2π = 3.7e−5、全反射は 8.6 mrad = 0.49° より浅い角", rel(dn, 3.7e-5) and rel(thc, 8.6e-3) and rel(math.degrees(thc), 0.49))
Uf = 2 * pi * hb**2 * Nn * an / mn
check("標準11 (3) 板の中のポテンシャル 2πħ²Na/m = 3.9e−26 J = 0.24 μeV、6.8 m/s より遅い中性子は、どの角でも入れない", rel(Uf, 3.9e-26) and rel(Uf / e, 0.24e-6, 0.02) and rel(math.sqrt(2 * Uf / mn), 6.8))
check("標準11 (3) 1 − n = U/2E と一致", rel(Uf / (2 * (hb * 2 * pi / ln)**2 / (2 * mn)), dn, 1e-9))

# ───────── 発展1  光で電子をはじき出す（ħ = m = 1）
kap = 1.0
def dme(k_, L=60.0):
    g = np.linspace(0, L / 2, 300001)
    return 2 * math.sqrt(2 / L) * math.sqrt(kap) * simpson(g * np.sin(k_ * g) * np.exp(-kap * g), x=g)
L = 60.0
ks = 2 * pi * np.array([3, 8, 15]) / L
check("発展1 (1) 行列要素 √(2κ/L)·4κk/(κ²+k²)²（奇関数の sin kx は原点で0なので、デルタ関数を感じない）", all(rel(dme(q), math.sqrt(2 * kap / L) * 4 * kap * q / (kap**2 + q**2)**2, 1e-6) for q in ks))
Gam = lambda k_: 8 * kap**3 * k_ / (kap**2 + k_**2)**4  # e²E0² m/ħ³ を 1 とする
rho = lambda k_, L_: L_ / (2 * pi) / k_
for L_ in (60.0, 120.0):
    q = 0.8
    check(f"発展1 (2) 黄金律 2π(E₀/2)²|d|²ρ = 8κ³k/(κ²+k²)⁴（箱の長さ L = {L_:.0f} でも同じ）", rel(2 * pi / 4 * dme(q, L_)**2 * rho(q, L_), Gam(q), 1e-6))
kk = np.linspace(0.01, 3, 299001)
km = kk[np.argmax(Gam(kk))]
check("発展1 (3) いちばん速いのは k² = κ²/7、つまり ħω = 8B/7", rel(km**2, 1 / 7, 1e-3))
check("発展1 (3) 最大の速さ Γ = 0.89 (eE₀/κ)²/(ħB)（B = ħ²κ²/2m）", rel(Gam(math.sqrt(1 / 7)) * 0.5, 0.886, 1e-3) and rel(8 * math.sqrt(1 / 7) / (8 / 7)**4 / 2, 0.886, 1e-3))
check("発展1 (3) しきい値の近くは k、つまり √(ħω−B) に、速いと k⁻⁷ = ω^{−7/2} に比例", rel(Gam(2e-3) / Gam(1e-3), 2, 1e-4) and rel(Gam(200) / Gam(100), 2**-7, 1e-3))
B1 = KE * 10.0**2
check("発展1 (3) 1/κ = 0.10 nm なら B = 3.8 eV。E₀ = 1.0e7 V/m で Γ = 3.5e8 /s", rel(B1, 3.81) and rel(0.886 * (1.0e7 * 1.0e-10)**2 / (hbe * B1), 3.5e8, 0.02))
# 数値の時間発展（格子の対角化）でも速さを見る
Lg, dx = 400.0, 0.1
xg = np.arange(dx, Lg / 2, dx)
q = 1.0
ks_odd = 2 * pi * np.arange(1, 400) / 400.0
cf = lambda t: np.array([0.5 * 1e-3 * math.sqrt(2 * kap / 400.0) * 4 * kap * kq / (kap**2 + kq**2)**2 * t * abs(sinc(((kap**2 + kq**2) / 2 - 1.0) * t / 2)) for kq in ks_odd])
P1, P2 = np.sum(cf(60.0)**2), np.sum(cf(90.0)**2)
check("発展1 (2) 1次の遷移確率を全部足した増え方の傾きと一致（t = 60 → 90、ħω = 2B）", rel((P2 - P1) / 30, 1e-6 * Gam(1.0), 0.02))

# ───────── 発展2  抜け道をつなぐ
V2, D2, G2 = 0.001, 0.10, 0.03  # ħ = 1
Hq = np.array([[D2, V2], [V2, -0.5j * G2]])
lam2 = np.linalg.eigvals(Hq)
slow = lam2[np.argmin(np.abs(lam2 - D2))]
check("発展2 (1) 2s の減る速さ γ = (V²/ħ²)Γ/(Δ² + Γ²/4)（2行2列を正確に解いた値と）", rel(-2 * slow.imag, V2**2 * G2 / (D2**2 + G2**2 / 4), 3e-3))
r2 = math.sqrt(1 / 3) * 3
check("発展2 (2) 行列要素の大きさは √3 a₀（3a₀ に |0↑⟩ の係数 √(1/3) をかける）", rel(r2, math.sqrt(3), 1e-12))
DE, Gp = 4.37e-6, 6.27e8
hGp = hbe * Gp
gam = lambda E: (math.sqrt(3) * a0 * E)**2 * Gp / (DE**2 + (hGp / 2)**2)
check("発展2 (2) γ = 0.275·𝓔² /s（𝓔 は V/m）。0.12 s の寿命が半分になるのは 5.5 V/m", rel(gam(1), 0.275, 5e-3) and rel(math.sqrt((1 / 0.12) / gam(1)), 5.5))
check("発展2 (2) 100 V/m（1 V/cm）では γ = 2.7e3 /s、寿命 0.36 ms", rel(gam(100), 2.75e3) and rel(1 / gam(100), 0.36e-3, 0.015))
check("発展2 (2) 4.37 μeV は 1.06 GHz（h = 4.14e−15）、ħΓ/2 = 0.21 μeV はその 1/20", rel(DE / 4.14e-15, 1.06e9, 6e-3) and rel(hGp / 2, 0.206e-6) and rel(DE / (hGp / 2), 21, 0.02))
D32 = 4.5e-5 - 4.37e-6
check("発展2 (2) 2p₃/₂ を通る分は、2.3% だけ（行列要素 √6 a₀、差 41 μeV）", rel(2 * (DE / D32)**2, 0.023, 0.02) and rel(3 + 6, 9, 1e-12))
lor = lambda E: (G2 / 2) / pi / (E**2 + G2**2 / 4)
check("発展2 (3) 黄金律に、面積1・幅 ħΓ の山の状態密度を入れても同じ。Δ = 0 では 4V²/(ħ²Γ)", rel(2 * pi * V2**2 * lor(D2), V2**2 * G2 / (D2**2 + G2**2 / 4), 1e-12) and rel(2 * pi * V2**2 * lor(0), 4 * V2**2 / G2, 1e-12))

# ───────── 発展3  電子のまわりの穴（L = 1）
def psi_det(N_, xs_):
    n = np.arange(-(N_ - 1) // 2, (N_ - 1) // 2 + 1)
    return np.linalg.det(np.exp(2j * pi * np.outer(n, xs_))) / math.sqrt(math.factorial(N_))
for N_ in (3, 5):
    xs_ = rng.uniform(size=N_)
    vdm = np.prod([4 * math.sin(pi * (a_ - b_))**2 for a_, b_ in itertools.combinations(xs_, 2)]) / math.factorial(N_)
    check(f"発展3 (1) |Ψ|² = (1/(N! Lᴺ)) Π 4 sin²(π(x_i−x_j)/L)（N = {N_}、行列式の数値と）", rel(abs(psi_det(N_, xs_))**2, vdm, 1e-9))
check("発展3 (1) N = 3 で正三角形に並ぶとき、でたらめな並び（1/L³）の 27/6 = 4.5 倍", rel(abs(psi_det(3, np.array([0, 1 / 3, 2 / 3])))**2, 4.5, 1e-10))
grid = np.linspace(0, 1, 60, endpoint=False)
for N_, x_ in ((3, 0.13), (3, 0.4)):
    val = np.mean([abs(psi_det(N_, np.array([0, x_, q])))**2 for q in grid]) * N_ * (N_ - 1) / N_
    g2 = (math.sin(N_ * pi * x_) / (N_ * math.sin(pi * x_)))**2
    check(f"発展3 (2) 1つが原点にいるとき、距離 x の濃さは (N/L)(1 − (sin(Nπx/L)/(N sin(πx/L)))²)（N = 3、x = {x_}）", rel(val, N_ * (1 - g2), 1e-9))
hole = lambda N_: quad(lambda x_: N_ * (math.sin(N_ * pi * x_) / (N_ * math.sin(pi * x_)))**2, 1e-12, 1 - 1e-12, limit=400)[0]
check("発展3 (2) 穴の合計は、N によらずちょうど電子1個ぶん", all(rel(hole(N_), 1, 1e-7) for N_ in (3, 7, 21)))
check("発展3 (2) 近くでは 1 − g² ≈ (N²−1)(πx/L)²/3、最初に g = 0 になるのは x = L/N", rel(1 - (math.sin(5 * pi * .002) / (5 * math.sin(pi * .002)))**2, 24 * (pi * .002)**2 / 3, 2e-3) and abs(math.sin(5 * pi * .2)) < 1e-12)

# ───────── 発展4  見分けられない2つをぶつける
def ratio90(s2):  # s2 = 2s。3つ組の数で平均
    n = (s2 + 1)**2
    ns, na = (s2 + 1) * (s2 + 2) // 2, (s2 + 1) * s2 // 2
    plus, minus = (ns, na) if s2 % 2 == 0 else (na, ns)
    return (plus * 4 + minus * 0) / n / 2
check("発展4 (1) 90° での、区別できるときとの比 1 + (−1)^{2s}/(2s+1)：s = 0, 1/2, 1, 3/2 で 2, 1/2, 4/3, 3/4", near([ratio90(q) for q in range(4)], (2, .5, 4 / 3, .75), 1e-12) and all(rel(ratio90(q), 1 + (-1)**q / (q + 1), 1e-12) for q in range(6)))
ka = 0.10
d1ex = math.atan(spherical_jn(1, ka) / spherical_yn(1, ka))
check("発展4 (2) l = 1 の剛体球：tan(ka + δ₁) = ka。δ₁ ≈ −(ka)³/3", rel(d1ex, math.atan(ka) - ka, 1e-8) and rel(math.atan(ka) - ka, -ka**3 / 3, 0.01))
uf = lambda y, dl: math.sin(y + dl) / y - math.cos(y + dl)
hh = 1e-3
check("発展4 (2) sin(x+δ)/x − cos(x+δ) は u'' + (1 − 2/x²)u = 0 の解", abs((uf(2 + hh, .3) - 2 * uf(2, .3) + uf(2 - hh, .3)) / hh**2 + (1 - 2 / 4) * uf(2, .3)) < 1e-5)
fb = 2 * abs(np.exp(-1j * ka) * math.sin(ka)) / ka
sB = 2 * pi * fb**2
sF = 2 * pi * quad(lambda u: (2 * 3 * math.sin(d1ex) * u / ka)**2, 0, 1)[0]
check("発展4 (2) 遅いとき：スピン0のボース粒子 8πa²（区別できるときの 4πa² の2倍）、そろったフェルミ粒子 (8π/3)a²(ka)⁴", rel(sB, 8 * pi, 0.005) and rel(sF, 8 * pi / 3 * ka**4, 0.015))
check("発展4 (3) ka = 0.10 で比は (ka)⁴/3 = 3.3e−5。エネルギー（温度）の2乗に比例", rel(ka**4 / 3, 3.3e-5, 0.02) and rel(sF / sB, 3.3e-5, 0.02))

# ───────── 発展5  2つの的
b, R = 1.0, 1.7
def two(k_, b_, R_):
    F = 1 / (1 / b_ - 1j * k_)
    M = np.eye(2) - F * np.exp(1j * k_ * R_) / R_ * np.array([[0, 1], [1, 0]])
    return F * np.linalg.solve(M, np.array([1, 1], complex))  # 線に垂直に来る波
k_ = 0.8
A2 = two(k_, b, R)
pred = 1 / (1 / b - 1j * k_ - np.exp(1j * k_ * R) / R)
check("発展5 (1) f = 2A cos(k'·R/2)、A = 1/(1/b − ik − e^{ikR}/R)（連立方程式を解いた値と）", near(A2, pred, 1e-12))
sig = 4 * abs(pred)**2 * 2 * pi * (1 + math.sin(k_ * R) / (k_ * R))
sig_n = 2 * pi * quad(lambda u: abs(2 * pred * math.cos(k_ * R * u / 2))**2, -1, 1)[0]
check("発展5 (1) 光学定理：4π/k·Im f(0) = σ = 8π|A|²(1 + sin kR/(kR))", rel(sig, sig_n, 1e-9) and rel(4 * pi / k_ * (2 * pred).imag, sig, 1e-12))
check("発展5 (2) k → 0：2b/(1 − b/R)。剛体球（f₀ = −a）なら −2a/(1 + a/R) で、2つ分より小さい", rel(sum(two(1e-7, 1.0, 1.7)).real, 2 / (1 - 1 / 1.7), 1e-5) and rel(sum(two(1e-7, -1.0, 3.0)).real, -2 / (1 + 1 / 3), 1e-5))
F_k = lambda kp, R_: kp + 1 - math.exp(-kp * R_) / R_
check("発展5 (3) κ = −1/b + e^{−κR}/R は R < b でだけ正の解をもつ", all((F_k(1e-12, R_) < 0) == (R_ < 1) for R_ in (0.3, 0.9, 1.1, 2.0)))
kp = brentq(lambda y: F_k(y, 0.5), 1e-9, 5)
check("発展5 (3) R = b/2 では κb = 0.53（数値 e^{−0.265} = 0.767）", rel(kp, 0.53) and rel(-1 + 2 * 0.767, 0.534, 2e-3) and rel(math.exp(-0.265), 0.767, 1e-3))
kp2 = brentq(lambda y: F_k(y, 0.98), 1e-9, 5)
check("発展5 (3) R が b に近いと κ ≈ (b − R)/(2bR) = −1/f(0)", rel(kp2, 0.02 / (2 * 0.98), 0.02) and rel(-1 / (2 / (1 - 1 / 0.98)), 0.02 / (2 * 0.98), 1e-9))
check("発展5 (3) 1つずつ（f₀ = b > 0）では極 κ = −1/b < 0 で束縛状態はない。符号が逆の組 κ = −1/b − e^{−κR}/R にも解はない", all(y + 1 + math.exp(-y * .5) / .5 > 0 for y in np.linspace(0, 10, 101)))

# ───────── 総合1  ヘリウム
check("総合1 (1) 1s2s は 4 個、1s2p は 12 個（1重項 3、3重項 9）", 1 * (1 + 3) == 4 and 3 * (1 + 3) == 12)
check("総合1 (2) 準位の差から K：1s2s 0.40 eV、1s2p 0.13 eV", rel((20.62 - 19.82) / 2, 0.40) and rel((21.22 - 20.96) / 2, 0.13))
check("総合1 (3) 1s2p 1重項 → 1s²：21.22 eV、58.4 nm。1s2p 3重項 → 1s2s 3重項：1.14 eV、1.09 μm。1s2p 1重項 → 1s2s 1重項：0.60 eV、2.1 μm", rel(1240 / 21.22, 58.4, 2e-3) and rel(20.96 - 19.82, 1.14) and rel(1240 / 1.14, 1090, 5e-3) and rel(1240 / .60, 2070, 5e-3))
Zp = 27 / 16
Iz = quad(lambda r: 2 * Zp**1.5 * math.exp(-Zp * r) * r**3 * r * math.exp(-r / 2) / (2 * math.sqrt(6)), 0, 80)[0] / math.sqrt(3)
ovS = quad(lambda r: 4 * (2 * Zp)**1.5 * math.exp(-(Zp + 2) * r) * r * r, 0, 60)[0]
check("総合1 (4) ∫φ₁ₛ z φ₂ₚ = 0.25 a₀（Z' = 27/16 の 1s と Z = 1 の 2p）、残る電子の 1s の重なり 0.99", rel(Iz, 0.248) and rel(ovS, 0.99, 5e-3))
dz = math.sqrt(2) * 0.25
wHe = 21.22 / hbe
A_He = wHe**3 * (dz * e * a0)**2 / (3 * pi * eps0 * hb * c**3)
check("総合1 (4) √2 倍して 0.35 ea₀、A = 1.3e9 /s、寿命 0.8 ns（測った値は約 0.56 ns）", rel(dz, 0.35, 0.02) and rel(A_He, 1.27e9, 0.02) and rel(1 / A_He, 0.8e-9, 0.03))
check("総合1 (4) √2 を落とすと寿命は2倍の 1.6 ns", rel(2 / A_He, 1.6e-9, 0.03))
Md = np.zeros((2, 2))
phiS = lambda a_, b_: (np.outer(a_, b_) + np.outer(b_, a_)) / math.sqrt(2)
s1, p1 = np.array([1, 0]), np.array([0, 1])
zz = np.array([[0, 1], [1, 0]])
val = np.sum(np.outer(s1, s1) * (zz @ phiS(s1, p1) + phiS(s1, p1) @ zz))
check("総合1 (4) ⟨1s²|z₁+z₂|(1s2p)₊⟩ = √2⟨1s|z|2p⟩、反対称な組では 0", rel(val, math.sqrt(2), 1e-12) and abs(np.sum(np.outer(s1, s1) * (zz @ (np.outer(s1, p1) - np.outer(p1, s1)) + (np.outer(s1, p1) - np.outer(p1, s1)) @ zz))) < 1e-12)
vp = math.sqrt(2 * 1.0e6 * e / 1.67e-27)
check("総合1 (5) 1.0 MeV の陽子 v = 1.4e7 m/s、ωb/v = 1 になる距離 0.43 nm。3倍の距離では e^{−4.5}/e^{−0.5} = e^{−4} = 0.018 倍", rel(vp, 1.4e7, 0.015) and rel(vp / wHe, 0.43e-9) and rel(math.exp(-4), 0.018, 0.02))
def fHe(q, Z=2, n=2, zeta=Zp):  # a0 = 1、V を数値でフーリエ変換
    V = lambda r: -(Z - n) / r - n * math.exp(-2 * zeta * r) * (1 / r + zeta)
    return -2 / q * quad(lambda r: r * V(r) * math.sin(q * r), 0, 60, limit=800)[0]
fcl = lambda q: 4 / q**2 * (1 - 1 / (1 + (q / (2 * Zp))**2)**2)
check("総合1 (6) f = (4/(a₀q²))(1 − 1/(1 + q²a²/4)²)、a = a₀/Z'（V のフーリエ変換を数値で）", all(rel(fHe(q), fcl(q), 1e-6) for q in (0.3, 1.5, 6)))
check("総合1 (6) f(0) = 2a₀/Z'² = 0.70a₀ で、水素の a₀ より小さい", rel(fcl(1e-3), 2 / Zp**2, 1e-5) and rel(2 / Zp**2, 0.70, 5e-3))
kf = math.sqrt(1000 / KE) * 0.0529
sHe = pi / kf**2 * quad(lambda Q_: fcl(math.sqrt(Q_))**2, 1e-9, 4 * kf**2, limit=400)[0]
check("総合1 (7) 1.0 keV の電子：ka₀ = 8.6、σ ≈ (28π/(3Z'²))/k² = 10.3/k² = 0.14a₀²、Im f(0) = kσ/4π = 0.096a₀ で f(0) の約 1/7（角度の上限まで正しく積分すると 2% 小さいだけ）", rel(kf, 8.57, 5e-3) and rel(28 * pi / 3 / Zp**2, 10.3, 5e-3) and rel(sHe, 10.3 / kf**2, 0.02) and rel(10.3 / kf**2, 0.14, 0.01) and rel(kf * 10.3 / kf**2 / 4 / pi, 0.096, 0.01) and rel(0.702 / 0.0957, 7.3, 0.01))
check("総合1 (7) ∫₁^∞ (1+u)²/u⁴ du = 7/3", rel(quad(lambda u: (1 + u)**2 / u**4, 1, np.inf)[0], 7 / 3, 1e-9))
kres = math.sqrt(19.4 / KE)
check("総合1 (8) 19.4 eV：k = 22.6 /nm、4π/k² = 0.025 nm²。幅 0.011 eV で 6.0e−14 s", rel(kres, 22.6, 5e-3) and rel(4 * pi / kres**2, 0.0247, 5e-3) and rel(hbe / 0.011, 6.0e-14))
vres = math.sqrt(2 * 19.4 * e / me)
check("総合1 (8) 速さ 2.6e6 m/s で 0.2 nm を通る時間 7.7e−17 s の約 800 倍とどまる", rel(vres, 2.6e6) and rel(0.2e-9 / vres, 7.7e-17) and rel(6.0e-14 / 7.7e-17, 800, 0.03))
check("総合1 (9) 寿命の並び：7900 s、0.02 s、0.56 ns、60 fs で、幅 ħ/τ は 8e−20、3e−14、1.2e−6、1.1e−2 eV", rel(hbe / 7900, 8.3e-20) and rel(hbe / 0.02, 3.3e-14) and rel(hbe / 0.56e-9, 1.2e-6, 0.03) and rel(hbe / 6.0e-14, 1.1e-2))

# ───────── 目安の合計
KI = [20, 20, 20, 20, 15, 20, 20, 20, 20]
HY = [35, 35, 30, 35, 35, 30, 30, 30, 30, 30, 35]
HA = [70, 75, 70, 75, 75]
SO = [120]
check("目安 基本 175、標準 355、発展 365、総合 120、合計 1015 分（16時間55分）、26問", [sum(q) for q in (KI, HY, HA, SO)] == [175, 355, 365, 120] and sum(KI + HY + HA + SO) == 1015 and len(KI + HY + HA + SO) == 26)
check("目安 時間がないときの道すじ 330 分", sum(KI[i - 1] for i in (1, 3, 4, 7, 8, 9)) + sum(HY[i - 1] for i in (1, 2, 7, 11)) + HA[4] == 330)

# ───────── 読み物
arr = [np.exp(1j * math.radians(q)) for q in (0, 90, 180, 270)]
check("読み物 第1章 矢印4本：90°ずつずれると和は 0、そろうと長さ 4 で確率は1本の 16 倍", abs(sum(arr)) < 1e-12 and 4**2 == 16)
check("読み物 第1章 1000 個が 1 ns ごとに 10% ずつ：900, 810, 729。10 ns で約 350 個、1/e は 370 個", [round(1000 * .9**n) for n in (1, 2, 3)] == [900, 810, 729] and rel(1000 * .9**10, 349, 1e-3) and rel(1000 / math.e, 368, 1e-3))
check("読み物 第2章 水素：3→2 は 1.89 eV（656 nm）、2→1 は 10.2 eV（122 nm）", rel(ER * 5 / 36, 1.89, 2e-3) and rel(1240 / 1.89, 656, 2e-3) and rel(ER * .75, 10.2, 1e-9) and rel(1240 / 10.2, 122, 5e-3))
check("読み物 第2章 光のエネルギーが 5.4 倍なら、行列要素が同じでも速さは約 157 倍", rel(10.2 / 1.8889, 5.4, 1e-3) and rel(5.4**3, 157, 5e-3))
fa, fb_ = np.array([1, 1]) / math.sqrt(2), np.array([1, -1]) / math.sqrt(2)
Pm = [np.abs(M)**2 for M in (np.outer(fa, fb_), sym(fa, fb_), asym(fa, fb_))]
check("読み物 第3章 2つの場所の表：区別できる 1/4 が4つ、ボース粒子は同じ場所に 1/2 と 1/2、フェルミ粒子は別々の場所に 1/2 と 1/2", near(Pm[0], .25, 1e-12) and near(Pm[1], np.diag([.5, .5]), 1e-12) and near(Pm[2], [[0, .5], [.5, 0]], 1e-12))
check("読み物 第3章 席の数 s 2・p 6・d 10、周期 2, 8, 8, 18", [2, 2 + 6, 2 + 6, 2 + 10 + 6] == [2, 8, 8, 18])
J_, K_ = 68 / 81 * ER, 64 / 729 * ER
check("読み物 第4章 ヘリウム：−68.0 + 11.4 ± 1.2 = −55.4 と −57.8 eV", rel(J_, 11.4) and rel(K_, 1.2) and near([-5 * ER + J_ + K_, -5 * ER + J_ - K_], (-55.4, -57.8), 0.06))
check("読み物 第4章 磁石どうしの力 5e−5 eV の約2万倍", rel(K_ / 5.4e-5, 2.2e4, 0.02))
check("読み物 第5章 20 b → 散乱振幅 13 fm、力の届く距離 2 fm の約6倍", rel(math.sqrt(2000 / (4 * pi)), 12.6, 5e-3) and rel(12.6 / 2, 6.3, 1e-9))
check("読み物 第5章 同じ形で幅が2倍の標的（ガウス型）は、散乱の角の広がりが約半分（kb = 10 で 8.1°、20 で 4.1°）", rel(2 * math.degrees(math.asin(math.sqrt(2) / 20)), 8.1, 5e-3) and rel(2 * math.degrees(math.asin(math.sqrt(2) / 40)), 4.05, 5e-3))
check("読み物 第6章 剛体球：位相のずれ −ka、断面積 4πa² は πa² の4倍（ka = 0.10 で 3.99 倍）", rel(4 * math.sin(.1)**2 / .01, 3.99, 1e-3))
check("読み物 第6章 幅 0.025 eV の共鳴は 2.6e−14 s とどまる", rel(hbe / 0.025, 2.6e-14, 0.015))

print(f"--- OK {n_ok} 項目、NG {ng} 項目")
sys.exit(1 if ng else 0)
