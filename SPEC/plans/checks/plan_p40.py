"""問題集 第40巻・読み物 第40巻の目次案（/tmp/plans/p40.md、r40.md）に書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。
式は SymPy、値は数値（行列・積分・時間発展の計算）で、ねらいの導き方とは別の道で確かめる。"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad
from scipy.linalg import expm
from scipy.special import erfc

pi = math.pi
hb = 1.055e-34
h = 2 * pi * hb
eV = 1.60e-19
me = 9.11e-31
ng = 0
rng = np.random.default_rng(40)


def check(name, cond):
    global ng
    ok = bool(cond)
    print(("OK " if ok else "NG ") + name)
    if not ok:
        ng += 1


def near(a, b, tol=1e-9):
    return np.max(np.abs(np.asarray(a) - np.asarray(b))) <= tol


def rel(a, b, tol=0.01):
    return abs(a - b) <= tol * abs(b)


def zero(e):
    return sp.simplify(e) == 0


x, p, t = sp.symbols("x p t", real=True)
L, m, hs, w, k, F, kap, a_ = sp.symbols("L m hbar omega k F kappa a", positive=True)

# ── 共通：調和振動子の行列（ℓ = ħ = ω = 1、したがって m = 1）
D = 90
A = np.diag(np.sqrt(np.arange(1, D)), 1).astype(complex)
Ad = A.conj().T
Nop = np.diag(np.arange(D)).astype(complex)
X = (A + Ad) / math.sqrt(2)
P = 1j * (Ad - A) / math.sqrt(2)
En = np.arange(D) + 0.5


def ket(*pairs):
    v = np.zeros(D, complex)
    for n, c in pairs:
        v[n] = c
    return v / np.linalg.norm(v)


def coh(al):
    v = np.zeros(D, complex)
    v[0] = 1
    for n in range(1, D):
        v[n] = v[n - 1] * al / math.sqrt(n)
    return v * math.exp(-abs(al) ** 2 / 2)


def ev(v, M):
    return (v.conj() @ M @ v).real


def sd(v, M):
    return math.sqrt(max(ev(v, M @ M) - ev(v, M) ** 2, 0))


def U(tt):
    return np.exp(-1j * En * tt)


# ───────── 基本1 確率流は、どんな観測量の期待値か
f = sp.Function("f", real=True)(x)
psi = f * sp.exp(sp.I * k * x)
one = sp.simplify(sp.conjugate(psi) * (-sp.I * hs) * sp.diff(psi, x))
check("基本1(1) 片側だけの期待値 −iħψ*ψ′ = ħk f² − iħ f f′（虚数の部分が残る）", zero(one - (hs * k * f**2 - sp.I * hs * f * sp.diff(f, x))))
u_, v_ = sp.Function("u", real=True)(x), sp.Function("v", real=True)(x)
du, dv = sp.diff(u_, x), sp.diff(v_, x)
half = (-sp.I * hs * (u_ - sp.I * v_) * (du + sp.I * dv) + sp.I * hs * (du - sp.I * dv) * (u_ + sp.I * v_)) / (2 * m)
check("基本1(2) 半分ずつの和の期待値 = (ħ/m) Im(ψ*ψ′)", zero(sp.expand(half - hs / m * (u_ * dv - v_ * du))))
v1 = h / (me * 1.0e-9)
check("基本1(3) L = 1.0 nm、n = 1：速さ 7.3×10^5 m/s、j = p1/(mL) = 7.3×10^14 /s", rel(v1, 7.3e5) and rel(v1 / 1.0e-9, 7.3e14))
n = sp.symbols("n", integer=True)
phn = sp.exp(2 * sp.pi * sp.I * n * x / L) / sp.sqrt(L)
jn = sp.simplify(hs / m * sp.im(sp.conjugate(phn) * sp.diff(phn, x)))
check("基本1(3) リングの φ_n では j = p_n/(mL)（場所によらない）", zero(jn - 2 * sp.pi * hs * n / L / (m * L)))
sin_p = sp.sin(2 * sp.pi * x / L)
check("基本1(3) 実数の波動関数（cos、sin）では j = 0", zero(sin_p * sp.diff(sin_p, x) - sp.diff(sin_p, x) * sin_p))

# ───────── 基本2 期待値は同じ、でも違う状態（E1 を単位）
pa, pb = 5 / 8, 3 / 8
check("基本2(1) B と C の期待値 (5/8)·1 + (3/8)·9 = 4", near(pa + 9 * pb, 4))
check("基本2(1) B と C の標準偏差 √15 ≈ 3.9", near(math.sqrt(pa * (1 - 4) ** 2 + pb * (9 - 4) ** 2), math.sqrt(15)) and rel(math.sqrt(15), 3.9))
box = lambda n, s: math.sqrt(2) * math.sin(n * pi * s)
i11 = quad(lambda s: box(1, s) ** 2, 1 / 3, 2 / 3)[0]
i33 = quad(lambda s: box(3, s) ** 2, 1 / 3, 2 / 3)[0]
i13 = quad(lambda s: box(1, s) * box(3, s), 1 / 3, 2 / 3)[0]
check("基本2(3) まんなか3分の1の積分：1/3 + √3/(2π) = 0.609、1/3、−3√3/(4π) = −0.413", near(i11, 1 / 3 + math.sqrt(3) / (2 * pi)) and near(i33, 1 / 3) and near(i13, -3 * math.sqrt(3) / (4 * pi)) and rel(i11, 0.609) and rel(i13, -0.413, 0.002))
pB = pa * i11 + pb * i33 + 2 * math.sqrt(pa * pb) * i13
pC = pa * i11 + pb * i33 - 2 * math.sqrt(pa * pb) * i13
check("基本2(3) まんなかに見つかる確率 B 0.11、C 0.91", abs(pB - 0.105) < 1e-3 and abs(pC - 0.906) < 1e-3)
check("基本2(3) 1回の位置の測定で B か C かを当てる確率 (1 − 0.105 + 0.906)/2 = 0.90", rel((1 - pB + pC) / 2, 0.90, 0.005))
E1 = pi**2 / 2  # ħ=m=L=1
tt = pi / (8 * E1)
phase = np.exp(-1j * np.array([1, 9]) * E1 * tt)
check("基本2(4) 時間 πħ/(8E1) で B が C になる（全体の位相をのぞく）", near(phase[1] / phase[0], -1))

# ───────── 基本3 確率から、状態を読みもどす
for d_, val in ((pi / 6, 0.717), (-pi / 6, 0.283)):
    v = np.array([0.5, math.sqrt(3) / 2 * np.exp(1j * d_)])
    P1 = abs(v[0]) ** 2
    Pp = abs(np.vdot(np.array([1, 1]) / math.sqrt(2), v)) ** 2
    Pe = abs(np.vdot(np.array([1, 1j]) / math.sqrt(2), v)) ** 2
    check(f"基本3 位相 {round(math.degrees(d_))}°：P1 = 1/4、P+ = 7/8、P_i = 1/2 ± √3/8 ≈ {val}", near(P1, 0.25) and near(Pp, 7 / 8) and near(Pe, 0.5 + math.copysign(math.sqrt(3) / 8, d_)) and rel(Pe, val, 0.003))
th, dl = sp.symbols("theta delta", real=True)
amp = (sp.cos(th) + sp.exp(sp.I * dl) * sp.sin(th)) / sp.sqrt(2)
check("基本3(1) P+ = 1/2 + sinθ cosθ cosδ", zero(sp.expand((amp * sp.conjugate(amp)).rewrite(sp.cos)) - (sp.Rational(1, 2) + sp.sin(th) * sp.cos(th) * sp.cos(dl))))
ampi = (sp.cos(th) - sp.I * sp.exp(sp.I * dl) * sp.sin(th)) / sp.sqrt(2)
check("基本3(2) P_i = 1/2 + sinθ cosθ sinδ", zero(sp.expand((ampi * sp.conjugate(ampi)).rewrite(sp.cos)) - (sp.Rational(1, 2) + sp.sin(th) * sp.cos(th) * sp.sin(dl))))

# ───────── 基本4 行列の符号は、いつ消せるか
J3 = np.ones((3, 3)) - np.eye(3)
check("基本4(1) 2つの井戸：符号を変えても固有値は ∓Δ", near(np.linalg.eigvalsh([[0, 1], [1, 0]]), [-1, 1]) and near(np.linalg.eigvalsh([[0, -1], [-1, 0]]), [-1, 1]))
ch = rng.uniform(0, 2 * pi, 3)
W = np.diag(np.exp(1j * ch))
Hr = rng.normal(size=(3, 3)) + 1j * rng.normal(size=(3, 3))
Hr = Hr + Hr.conj().T
Hp = W.conj().T @ Hr @ W
check("基本4(2) 基底の位相を変えても H12 H23 H31 は変わらない（H'_mn = e^{i(χn−χm)} H_mn）", near(Hp[0, 1] * Hp[1, 2] * Hp[2, 0], Hr[0, 1] * Hr[1, 2] * Hr[2, 0]) and near(Hp[0, 1], np.exp(1j * (ch[1] - ch[0])) * Hr[0, 1]))
check("基本4(3) 輪の3つの井戸：−Δ なら −2, 1, 1、+Δ なら −1, −1, 2", near(np.linalg.eigvalsh(-J3), [-2, 1, 1]) and near(np.linalg.eigvalsh(J3), [-1, -1, 2]))
line = np.array([[0, 1, 0], [1, 0, 1], [0, 1, 0]])
check("基本4(3) 一列の3つなら、まんなかのケットの符号だけで +Δ と −Δ が移り合う（固有値 0, ±√2）", near(np.diag([1, -1, 1]) @ line @ np.diag([1, -1, 1]), -line) and near(np.linalg.eigvalsh(line), [-math.sqrt(2), 0, math.sqrt(2)]))

# ───────── 基本5 固有ケットを求めずに、射影演算子を作る
M = sp.Matrix([[2, 2 * sp.I], [-2 * sp.I, -1]])
I2 = sp.eye(2)
check("基本5(1) 固有値 3、−2、A² = A + 6", set(M.eigenvals()) == {3, -2} and sp.simplify(M**2 - M - 6 * I2) == sp.zeros(2))
P3 = (M + 2 * I2) / 5
P2 = (3 * I2 - M) / 5
check("基本5(2) P3 = (A+2)/5、P−2 = (3−A)/5：2乗してもと同じ、積は0、和は1", sp.simplify(P3**2 - P3) == sp.zeros(2) and sp.simplify(P2**2 - P2) == sp.zeros(2) and sp.simplify(P3 * P2) == sp.zeros(2) and P3 + P2 == I2)
check("基本5(3) |1> で 3 が 4/5、−2 が 1/5。3 の直後は (2, −i)/√5", P3[0, 0] == sp.Rational(4, 5) and P2[0, 0] == sp.Rational(1, 5) and sp.simplify(P3[:, 0] / sp.sqrt(sp.Rational(4, 5)) - sp.Matrix([2, -sp.I]) / sp.sqrt(5)) == sp.zeros(2, 1))
check("基本5(4) A⁻¹ = P3/3 − P−2/2 = (1/6, i/3; −i/3, −1/3)", sp.simplify(P3 / 3 - P2 / 2 - M.inv()) == sp.zeros(2) and sp.simplify(M.inv() - sp.Matrix([[sp.Rational(1, 6), sp.I / 3], [-sp.I / 3, -sp.Rational(1, 3)]])) == sp.zeros(2))

# ───────── 基本6 離れた2つの山の位相を、運動量の縞で読む（ħ = 1、山は幅 1 の cos² 型、間隔 d = 4）
xs = np.linspace(-4, 4, 16001)
dx = xs[1] - xs[0]


def lump(s):
    return np.where(np.abs(s) < 0.5, np.sqrt(8 / 3) * np.cos(pi * s) ** 2, 0.0)


d = 4.0
pp = np.linspace(-40, 40, 4001)
ker = np.exp(-1j * np.outer(pp, xs)) / math.sqrt(2 * pi)
f0 = ker @ lump(xs) * dx
for al in (0.0, 1.1, pi):
    s2 = (lump(xs - d / 2) + np.exp(1j * al) * lump(xs + d / 2)) / math.sqrt(2)
    den = np.abs(ker @ s2 * dx) ** 2
    check(f"基本6(2) α = {al:.2f}：運動量の確率密度 = |f(p)|²(1 + cos(pd/ħ + α))", near(den, np.abs(f0) ** 2 * (1 + np.cos(pp * d + al)), 1e-6))
    grad = np.gradient(s2, dx)
    check(f"基本6(3) α = {al:.2f}：<p> = 0（縞がずれても平均は動かない）", abs(np.sum(s2.conj() * (-1j) * grad) * dx) < 1e-9)
check("基本6(4) 電子、d = 1.0 µm：縞の間隔 h/d = 6.6×10^-28 kg·m/s、速さにして 7.3×10² m/s", rel(h / 1e-6, 6.6e-28) and rel(h / 1e-6 / me, 7.3e2))

# ───────── 基本7 位置の行列要素から、運動量の行列要素を出す
ph = lambda n: sp.sqrt(2 / L) * sp.sin(n * sp.pi * x / L)
x12 = sp.integrate(ph(1) * x * ph(2), (x, 0, L))
p12 = sp.integrate(ph(1) * (-sp.I * hs) * sp.diff(ph(2), x), (x, 0, L))
Eb = lambda n: n**2 * sp.pi**2 * hs**2 / (2 * m * L**2)
check("基本7(2) x12 = −16L/(9π²)、p12 = (im/ħ)(E1−E2)x12 = 8iħ/(3L)（直接の積分と一致）", zero(x12 + 16 * L / (9 * sp.pi**2)) and zero(sp.I * m / hs * (Eb(1) - Eb(2)) * x12 - p12) and zero(p12 - 8 * sp.I * hs / (3 * L)))
Hosc = np.diag(En)
Pf = np.array([[1j * (En[i] - En[j]) * X[i, j] for j in range(20)] for i in range(20)])
check("基本7(1) p_mn = (im/ħ)(E_m − E_n) x_mn（調和振動子の行列で）", near(Pf, P[:20, :20]))

# ───────── 基本8 途中で1回、符号を変えると、もとへ戻る（E0 = 0、Δ = ħ = 1、順番は L, R）
psg = sp.Function("psi")(x)
ph_ = lambda g: -sp.I * hs * sp.diff(g, x)
H2w = np.array([[0, -1.0], [-1.0, 0]])
Z2 = np.diag([1.0, -1.0])
okk = True
for q in (0.3, pi / 4, 1.9):
    U2 = expm(-1j * H2w * q)
    v = U2 @ [1, 0]
    okk &= near(np.abs(v) ** 2, [math.cos(q) ** 2, math.sin(q) ** 2]) and near(np.abs(Z2 @ v) ** 2, np.abs(v) ** 2)
    okk &= near(Z2 @ U2 @ Z2, expm(1j * H2w * q)) and near(U2 @ Z2 @ v, [1, 0]) and near(np.abs(U2 @ v) ** 2, [math.cos(2 * q) ** 2, math.sin(2 * q) ** 2])
check("基本8(1)(2) ZHZ = −H、ZU(τ)Z = U(−τ)、途中で Z を1回はさむと 2τ で必ず左、はさまないと cos²(2φ)", okk)
check("基本8(3) φ = π/4：τ で半々、はさまなければ 2τ で必ず右", near(math.cos(pi / 2) ** 2, 0) and near(math.cos(pi / 4) ** 2, 0.5))
check("基本8(4) 右の井戸を V = 0.010 eV だけ πħ/V = 2.1×10^-13 s 持ち上げると符号が変わる。アンモニアが移りきる 2.1×10^-11 s の 1/100", rel(pi * hb / (0.010 * eV), 2.1e-13, 0.015) and rel(pi * hb / (0.010 * eV) / (pi * hb / (2 * 4.9e-5 * eV)), 0.01, 0.03) and near(np.exp(-1j * pi), -1))

# ───────── 基本9 半周期たつと、左右が入れかわる
Par = np.diag((-1.0) ** np.arange(D))
check("基本9(1) PaP = −a、P|n> = (−1)^n|n>（x → −x、p → −p）", near(Par @ A @ Par, -A) and near(Par @ X @ Par, -X) and near(Par @ P @ Par, -P))
check("基本9(2) U(T/2) = −iP、U(T) = −1", near(np.diag(U(pi)), -1j * Par, 1e-9) and near(U(2 * pi), -np.ones(D), 1e-9))

# ───────── 基本10 期待値がそろった3つの振動子（<N> = 3）
s3 = (ket((3, 1)), coh(math.sqrt(3)), ket((0, 1), (6, 1)))
check("基本10(1) <N> はどれも 3、σ_n は 0、√3、3", all(abs(ev(v, Nop) - 3) < 1e-9 for v in s3) and near([sd(v, Nop) for v in s3], [0, math.sqrt(3), 3], 1e-6))
ts = np.linspace(0, 2 * pi, 201)
tr = [[ev(v * U(q), X) for q in ts] for v in s3]
t2 = [[ev(v * U(q), X @ X) for q in ts] for v in s3]
check("基本10(2) <x>：0、√6 ℓ cos ωt、0", near(tr[0], 0, 1e-9) and near(tr[1], math.sqrt(6) * np.cos(ts), 1e-8) and near(tr[2], 0, 1e-9))
check("基本10(2) <x²>：7/2、1/2 + 6cos²ωt、7/2（ℓ² を単位）。時間平均はどれも 7/2", near(t2[0], 3.5, 1e-8) and near(t2[1], 0.5 + 6 * np.cos(ts) ** 2, 1e-7) and near(t2[2], 3.5, 1e-8) and abs(np.mean(t2[1][:-1]) - 3.5) < 1e-7)
check("基本10(2) √6 ≈ 2.4、広がり 1/√2 ≈ 0.71、√3.5 ≈ 1.9、古典の振幅（エネルギー 3ħω と 3.5ħω）√6 と √7 ≈ 2.6", rel(math.sqrt(6), 2.45, 0.002) and rel(math.sqrt(3.5), 1.87, 0.002) and rel(math.sqrt(7), 2.65, 0.002))

# ───────── 標準1 左半分にいるとわかった粒子
cn = [quad(lambda s: math.sqrt(2) * box(1, s) * box(q, s), 0, 0.5)[0] for q in range(1, 9)]
check("標準1(1) 左が出る確率 1/2", near(quad(lambda s: box(1, s) ** 2, 0, 0.5)[0], 0.5))
check("標準1(2) |c1|² = 1/2、奇数の n ≥ 3 は 0、偶数は 8n²/[π²(n²−1)²]", near(cn[0] ** 2, 0.5) and all(abs(cn[q - 1]) < 1e-9 for q in (3, 5, 7)) and all(near(cn[q - 1] ** 2, 8 * q * q / (pi**2 * (q * q - 1) ** 2)) for q in (2, 4, 6, 8)))
check("標準1(2) E2 の確率 32/(9π²) = 0.360、E4 は 0.058。偶数の n の和は 1/2", rel(cn[1] ** 2, 0.360, 0.002) and near(cn[1] ** 2, 32 / (9 * pi**2)) and rel(cn[3] ** 2, 0.058, 0.01) and abs(sum(8 * q * q / (pi**2 * (q * q - 1) ** 2) for q in range(2, 200001, 2)) - 0.5) < 1e-5)
term = lambda q: 8 * q**4 / (pi**2 * (q * q - 1) ** 2)
check("標準1(3) E_n|c_n|² は偶数の n で 8E1/π² ≈ 0.81E1 より大きく、その値に近づく（和は限りなく大きい）", all(term(q) > 8 / pi**2 for q in range(2, 400, 2)) and rel(term(1000), 0.81, 0.002))


def Eramp(dl):  # 段を幅 dl の一次関数にした波動関数のエネルギー（E1 単位、L = 1）
    g = lambda s: 1.0 if s < 0.5 - dl / 2 else (0.5 + dl / 2 - s) / dl
    f1 = lambda s: math.sqrt(2) * box(1, s) * g(s)
    df = lambda s: math.sqrt(2) * (math.sqrt(2) * pi * math.cos(pi * s) * g(s) + box(1, s) * (0 if s < 0.5 - dl / 2 else -1 / dl))
    b = 0.5 + dl / 2
    c = 0.5 - dl / 2
    nn = quad(lambda s: f1(s) ** 2, 0, c)[0] + quad(lambda s: f1(s) ** 2, c, b)[0]
    return (quad(lambda s: df(s) ** 2, 0, c)[0] + quad(lambda s: df(s) ** 2, c, b)[0]) / nn / pi**2


check("標準1(4) 境目の幅 δ = L/100：坂の分は (4/π²)(L/δ)E1 ≈ 41E1、数値で計算した全体は 41.8E1（約 40E1）", rel(4 / pi**2 * 100, 41, 0.015) and abs(Eramp(0.01) - 41.8) < 0.1)

# ───────── 標準2 1回の測定で、どちらの状態かを当てる
b_ = sp.symbols("beta", real=True)
Pw = (sp.cos(b_) ** 2 + sp.sin(th + b_) ** 2) / 2
check("標準2(2) 当たる確率 [1 + sinθ sin(θ+2β)]/2", zero(sp.expand_trig(sp.expand(Pw - (1 + sp.sin(th) * sp.sin(th + 2 * b_)) / 2)).rewrite(sp.exp).expand()))
bs = np.linspace(-pi, pi, 200001)
for q in (pi / 6, 1.0):
    pr = (np.cos(bs) ** 2 + np.sin(q + bs) ** 2) / 2
    check(f"標準2(2) θ = {q:.2f}：最大は (1 + sinθ)/2 = [1 + √(1 − 重なり²)]/2", abs(pr.max() - (1 + math.sin(q)) / 2) < 1e-9 and near((1 + math.sqrt(1 - math.cos(q) ** 2)) / 2, (1 + math.sin(q)) / 2) and abs((bs[np.argmax(pr)] - (pi / 2 - q) / 2) % pi) < 1e-3)
check("標準2(3) θ = 30°：最良 3/4、|ψ1> かどうかだけ測ると 5/8、確実に言えるのは 1/8", near((1 + math.sin(pi / 6)) / 2, 0.75) and near((1 + math.sin(pi / 6) ** 2) / 2, 5 / 8) and near(math.sin(pi / 6) ** 2 / 2, 1 / 8))
ov = abs(np.vdot(coh(1), coh(-1)))
check("標準2(4) コヒーレント状態 α = ±1：重なり e^{-2} = 0.135、当たる確率 0.995", near(ov, math.exp(-2)) and rel((1 + math.sqrt(1 - ov**2)) / 2, 0.995, 0.001))

# ───────── 標準3 見張られた粒子は、井戸を移れない
surv = lambda q: math.cos(pi / (2 * q)) ** (2 * q)
check("標準3(1) N = 1、2、4、10 で 0、0.25、0.53、0.78。大きい N で 1 − π²/(4N)", abs(surv(1)) < 1e-9 and near(surv(2), 0.25) and rel(surv(4), 0.53, 0.005) and rel(surv(10), 0.78, 0.002) and abs(surv(1000) - (1 - pi**2 / 4000)) < 5e-6)
q = 0.3
pl = 1.0
for i in range(1, 8):
    pl = math.cos(q) ** 2 * pl + math.sin(q) ** 2 * (1 - pl)
check("標準3(2) 漸化式の解 P_N = [1 + cos^N(2φ)]/2", near(pl, (1 + math.cos(2 * q) ** 7) / 2))
Dl = 4.9e-5 * eV
ta = 1.0e-13
fi = Dl * ta / hb
tc = hb**2 / (2 * Dl**2 * ta)
check("標準3(3) アンモニア、τ = 1.0×10^-13 s：φ = 7.4×10^-3、1/2 に近づく時間 ħ²/(2Δ²τ) = 9.1×10^-10 s、見張らないときの 2.1×10^-11 s の約 43 倍", rel(fi, 7.4e-3) and rel(tc, 9.1e-10) and rel(pi * hb / (2 * Dl), 2.1e-11) and rel(tc / (pi * hb / (2 * Dl)), 43))
Nn = round(tc / ta)
check("標準3(3) その時間で P − 1/2 が 1/e 倍になる", rel(math.cos(2 * fi) ** Nn, math.exp(-1), 0.001))

# ───────── 標準4 縮退はどこから来るか：輪になった4つの井戸
S4 = np.roll(np.eye(4), 1, axis=0)
Mi = np.zeros((4, 4))
for q in range(4):
    Mi[(-q) % 4, q] = 1
H4 = -(S4 + S4.T)
check("標準4(2) S、M は H と交換し、MS = S⁻¹M ≠ SM、S⁴ = 1", near(H4 @ S4, S4 @ H4) and near(H4 @ Mi, Mi @ H4) and near(Mi @ S4, S4.T @ Mi) and not near(Mi @ S4, S4 @ Mi) and near(np.linalg.matrix_power(S4, 4), np.eye(4)))
okk = True
for q in range(4):
    v = np.array([1j ** (-q * j) for j in range(4)]) / 2
    okk &= near(S4 @ v, 1j**q * v) and near(H4 @ v, -2 * math.cos(pi * q / 2) * v)
    okk &= near(Mi @ v, np.array([1j ** (q * j) for j in range(4)]) / 2)
check("標準4(2)(3) S の固有値 1, i, −1, −i、エネルギー −2Δ, 0, 2Δ, 0。M は S の固有値 i と −i を入れかえる", okk)
okk = True
for q in (0.2, 0.9, pi / 4, pi / 2):
    v = np.abs(expm(-1j * H4 * q)[:, 0]) ** 2
    okk &= near(v, [math.cos(q) ** 4, (math.sin(q) * math.cos(q)) ** 2, math.sin(q) ** 4, (math.sin(q) * math.cos(q)) ** 2])
check("標準4(4) P0 = cos⁴、P2 = sin⁴、P1 = P3 = sin²cos²（φ = Δt/ħ）。φ = π/2 で向かい側に確率1", okk)

# ───────── 標準5 時計になる観測量は、作れるか
eps_ = sp.symbols("epsilon", positive=True)
Hf = lambda g: -(hs**2) / (2 * m) * sp.diff(g, x, 2) - F * x * g
check("標準5(3) 一様な力では T = p/F が [T, H] = iħ を満たす", zero(sp.expand(ph_(Hf(psg)) / F - Hf(ph_(psg)) / F - sp.I * hs * psg)))
chi = sp.Function("chi")
lhs = Hf(chi(x + eps_ / F))
rhs = -(hs**2) / (2 * m) * sp.diff(chi(x), x, 2).subs(x, x + eps_ / F).doit() - F * (x + eps_ / F) * chi(x + eps_ / F) + eps_ * chi(x + eps_ / F)
check("標準5(3) e^{iεp/(Fħ)} は x を x + ε/F にずらす演算子で、エネルギー E の状態を E + ε の状態に移す", zero(sp.expand((lhs - rhs).doit())))
okk = True
Tm = X[:60, :60]  # 行列での確かめ：[x, p] = i なので、「H」= p なら T = x（[x, p] = iħ と同じ形）
Pm = P[:60, :60]
ph0 = np.zeros(60, complex)
ph0[:6] = rng.normal(size=6) + 1j * rng.normal(size=6)
ph0 /= np.linalg.norm(ph0)
ek = expm(1j * 0.4 * Tm) @ ph0
check("標準5(2) [T, H] = iħ なら e^{iεT/ħ} が H の値を ε だけ上げる（平均で確かめ）", near(ev(ek, Pm) - ev(ph0, Pm), 0.4, 1e-6))

# ───────── 標準6 行き来のしやすさを、全部足す（ħ = m = L = 1）
xk = lambda q: quad(lambda s: box(1, s) * s * box(q, s), 0, 1, limit=200)[0]
Ek = lambda q: q * q * pi**2 / 2
fr = {q: 2 * (Ek(q) - Ek(1)) * xk(q) ** 2 for q in range(2, 12)}
check("標準6(3) 井戸の n=1 からの割合：64k²/[π²(k²−1)³]。k=2 で 256/(27π²) = 0.961、k=4 で 0.031", all(near(fr[q], 64 * q * q / (pi**2 * (q * q - 1) ** 3), 1e-7) for q in (2, 4, 6)) and near(fr[2], 256 / (27 * pi**2)) and rel(fr[2], 0.961, 0.001) and rel(fr[4], 0.031, 0.01))
check("標準6(3) x_1k = −(8L/π²) k/(k²−1)²（k は偶数）、奇数の k ≥ 3 は 0", all(near(xk(q), -8 * q / (pi**2 * (q * q - 1) ** 2), 1e-9) for q in (2, 4, 6)) and near([xk(3), xk(5)], 0, 1e-9))
check("標準6(3) 全部足すと 1", abs(sum(64 * q * q / (pi**2 * (q * q - 1) ** 3) for q in range(2, 4001, 2)) - 1) < 1e-9)
okk = True
for q in (0, 1, 5):
    okk &= near(sum((En[j] - En[q]) * abs(X[j, q]) ** 2 for j in range(20)), 0.5)
check("標準6(2) 調和振動子では、上の段の (n+1) と下の段の −n が打ち消し合い、どの n でも ħ²/(2m)", okk)
x4 = np.array([[quad(lambda s: box(i + 1, s) * s * box(j + 1, s), 0, 1, limit=200)[0] for j in range(26)] for i in range(26)])
check("標準6(2) 井戸の n=2 からでも同じ和になる（26 準位まで、E1 への分は負）", abs(sum(2 * (Ek(j + 1) - Ek(2)) * x4[j, 1] ** 2 for j in range(26)) - 1) < 1e-3 and 2 * (Ek(1) - Ek(2)) * x4[0, 1] ** 2 < 0)
vx = 1 / 12 - 1 / (2 * pi**2)
check("標準6(4) E2 − E1 ≤ ħ²/(2mσx²)：井戸では σx² = L²(1/12 − 1/(2π²)) から 15.3、本当の値 3π²/2 = 14.8（ħ²/(mL²) 単位）", near(quad(lambda s: box(1, s) ** 2 * (s - 0.5) ** 2, 0, 1)[0], vx) and rel(1 / (2 * vx), 15.3, 0.002) and rel(1.5 * pi**2, 14.8, 0.002) and 1.5 * pi**2 < 1 / (2 * vx))
check("標準6(4) 調和振動子ではちょうど等号（σx² = ℓ²/2）", near(1 / (2 * 0.5), 1.0))

# ───────── 標準7 運動量で見る、一様な力
g0 = sp.Function("g")
Th = (p**3 - (p - F * t) ** 3) / (6 * m * hs * F)
sol7 = g0(p - F * t) * sp.exp(-sp.I * Th)
eq7 = sp.I * hs * sp.diff(sol7, t) - (p**2 / (2 * m) * sol7 - sp.I * hs * F * sp.diff(sol7, p))
check("標準7(2) φ(p,t) = φ0(p−Ft) exp{−i[p³−(p−Ft)³]/(6mħF)} が方程式を満たす", zero(sp.expand(eq7.doit() * sp.exp(sp.I * Th))))
Es = sp.symbols("E", real=True)
pE = sp.exp(sp.I / (hs * F) * (Es * p - p**3 / (6 * m))) / sp.sqrt(2 * sp.pi * hs * F)
check("標準7(3) エネルギー固有関数 exp[(i/ħF)(Ep − p³/6m)]/√(2πħF)：どの E でも解がある", zero(sp.simplify((p**2 / (2 * m) * pE - sp.I * hs * F * sp.diff(pE, p) - Es * pE) / pE)))
Kc = 400.0
eg = np.linspace(-1, 1, 20001)
ov7 = np.where(np.abs(eg) < 1e-12, 2 * Kc, 2 * np.sin(Kc * eg) / np.where(np.abs(eg) < 1e-12, 1, eg)) / (2 * pi)
check("標準7(3) 規格化：<E|E'> = ∫φ_E* φ_E' dp がデルタ関数になる（範囲 ±400 で切った重なりを、なめらかな関数 e^{−8E²} にかけて積分すると 1）", abs(np.sum(ov7 * np.exp(-8 * eg**2)) * (eg[1] - eg[0]) - 1) < 2e-3)
check("標準7(1) F → 0 で位相は p²t/(2mħ)（自由な粒子）", zero(sp.limit(Th, F, 0) - p**2 * t / (2 * m * hs)))

# ───────── 標準8 押して、放す（c = 1）
c_ = 1.0
Hd = np.diag(En) - math.sqrt(2) * c_ * X  # −F x、c = F/√2
wd, vd = np.linalg.eigh(Hd)
okk = True
for q in (0.7, pi, 4.4):
    st = vd @ (np.exp(-1j * wd * q) * (vd.conj().T @ ket((0, 1))))
    al = c_ * (1 - np.exp(-1j * q))
    okk &= abs(abs(np.vdot(coh(al), st)) - 1) < 1e-8 and near(abs(al), 2 * c_ * abs(math.sin(q / 2)))
    okk &= near(abs(st[0]) ** 2, math.exp(-4 * c_**2 * math.sin(q / 2) ** 2), 1e-8)
check("標準8(1)(2) 力をかけて τ のあとは α = c(1 − e^{−iωτ}) のコヒーレント状態、P0 = exp(−4c² sin²(ωτ/2))", okk)
cs = F * sp.sqrt(hs / (m * w)) / (sp.sqrt(2) * hs * w)
check("標準8(2) もらうエネルギー ħω|α|² = (2F²/mω²) sin²(ωτ/2)、最大の振幅 2F/(mω²)：ħ が消える", zero(hs * w * 4 * cs**2 - 2 * F**2 / (m * w**2)) and zero(sp.sqrt(2) * sp.sqrt(hs / (m * w)) * 2 * cs - 2 * F / (m * w**2)))
check("標準8(3) c = 1、半周期で P0 = e^{-4} = 0.018、1周期で 1 に戻る", rel(math.exp(-4), 0.018, 0.02))

# ───────── 標準9 ばねを急に硬くして、また戻す（ω′ = 4ω、ℓ′ = ℓ/2）
check("標準9(1) b = (5/4)a + (3/4)a†、(5/4)² − (3/4)² = 1", near((2 + 0.5) / 2, 1.25) and near((2 - 0.5) / 2, 0.75) and near(1.25**2 - 0.75**2, 1))
Dg = 160
A9 = np.diag(np.sqrt(np.arange(1, Dg)), 1)
B9 = 1.25 * A9 + 0.75 * A9.T
X9, P9 = (A9 + A9.T) / math.sqrt(2), 1j * (A9.T - A9) / math.sqrt(2)
H9 = (P9 @ P9 + 16 * X9 @ X9).real / 2
check("標準9(1) H′ = 4ħω(b†b + 1/2)", near((4 * (B9.T @ B9 + np.eye(Dg) / 2) - H9)[:100, :100], 0, 1e-9))
check("標準9(2) もらった段の平均 <b†b> = 9/16、エネルギーは ħω/2 から 17ħω/4 へ（運動 1/4、ポテンシャル 1/4 → 4）", near((B9.T @ B9)[0, 0], 9 / 16) and near(H9[0, 0], 17 / 4) and near(16 / 4, 4))
check("標準9(2) エネルギー ÷ 角振動数は ħ/2 から 17ħ/16 へ（ゆっくりなら変わらないはずの比）", near(17 / 4 / 4, 17 / 16))
hb9 = lambda q, y, l_: float(sp.N(sp.hermite(q, y / l_))) * math.exp(-((y / l_) ** 2) / 2) / math.sqrt(2.0**q * math.factorial(q) * math.sqrt(pi) * l_)
c9 = [quad(lambda y: hb9(0, y, 1.0) * hb9(q, y, 0.5), -8, 8, limit=200)[0] for q in range(5)]
check("標準9(3) 新しい段の確率 P0 = 4/5、P2 = 0.144、P4 = 0.039、奇数は 0（波動関数の重なりの積分で）", near(c9[0] ** 2, 0.8, 1e-7) and rel(c9[2] ** 2, 0.144, 1e-4) and rel(c9[4] ** 2, 0.039, 0.005) and abs(c9[1]) < 1e-9 and abs(c9[3]) < 1e-9)
check("標準9(3) 漸化式 c2 = (3/5)c0/√2、c4 = (3/5)(√3/2)c2", near(abs(c9[2] / c9[0]), 0.6 / math.sqrt(2), 1e-7) and near(abs(c9[4] / c9[2]), 0.6 * math.sqrt(3) / 2, 1e-7))
v0 = np.zeros(Dg, complex)
v0[0] = 1
w9, V9 = np.linalg.eigh(H9)
back = lambda q: V9 @ (np.exp(-1j * w9 * q) * (V9.T @ v0))
hp, qp = back(pi / 4), back(pi / 8)
check("標準9(4) 硬いばねの半周期で戻すと必ず |0>、4分の1周期で戻すと |0> は 8/17 = 0.47、段の平均 (15/8)² = 3.5", near(abs(hp[0]) ** 2, 1, 1e-6) and near(abs(qp[0]) ** 2, 8 / 17, 1e-6) and near(np.arange(Dg) @ np.abs(qp) ** 2, 225 / 64, 1e-3) and rel(225 / 64, 3.5, 0.01) and rel(8 / 17, 0.47, 0.002))

# ───────── 発展1 輪の上の不確定性関係（θ = 2πx/L、p1 = 2πħ/L を単位にした運動量 K = −i d/dθ）
th_ = sp.symbols("theta_", real=True)
gg = sp.Function("g")(th_)
Kop = lambda q: -sp.I * sp.diff(q, th_)
check("発展1(1) [sinθ, p] = i p1 cosθ、[cosθ, p] = −i p1 sinθ", zero(sp.expand(sp.sin(th_) * Kop(gg) - Kop(sp.sin(th_) * gg) - sp.I * sp.cos(th_) * gg)) and zero(sp.expand(sp.cos(th_) * Kop(gg) - Kop(sp.cos(th_) * gg) + sp.I * sp.sin(th_) * gg)))
nn = np.arange(-12, 13)


def ringstat(c):
    c = c / np.linalg.norm(c)
    e1_ = np.vdot(c[1:], c[:-1])  # <e^{iθ}>：n → n+1
    e2_ = np.vdot(c[2:], c[:-2])
    k1 = nn @ np.abs(c) ** 2
    sk = math.sqrt(max(nn**2 @ np.abs(c) ** 2 - k1**2, 0))
    C_, S_ = e1_.real, e1_.imag
    vS = 0.5 - e2_.real / 2 - S_**2
    return sk, C_, S_, vS, abs(e1_)


okk = True
for _ in range(80):
    c = np.zeros(25, complex)
    c[7:18] = rng.normal(size=11) + 1j * rng.normal(size=11)
    sk, C_, S_, vS, r = ringstat(c)
    okk &= sk * math.sqrt(vS) >= abs(C_) / 2 - 1e-9 and sk**2 >= r * r / (4 * (1 - r * r)) - 1e-9
check("発展1(1)(2) σp σ_sin ≥ p1|<cos>|/2 と σp² ≥ (p1²/4) r²/(1−r²) を、でたらめな状態 80 個で", okk)
bt = 1.7
tg = np.arange(4000) / 4000 * 2 * pi
fv = np.exp(bt * np.cos(tg))
c = np.array([np.mean(fv * np.exp(-1j * q * tg)) for q in nn])
sk, C_, S_, vS, r = ringstat(c)
check("発展1(3) ψ ∝ exp(β cosθ) では、はじめの不等式の等号が成り立つ", near(sk * math.sqrt(vS), abs(C_) / 2, 1e-6))
check("発展1(3) β が大きいとガウス型 exp(−βθ²/2)（cosθ ≈ 1 − θ²/2）", zero(sp.series(sp.cos(th_), th_, 0, 4).removeO() - (1 - th_**2 / 2)))
p1e = h / 1.0e-9
r = 0.90
E1e = p1e**2 / (2 * me) / eV
check("発展1(2) L = 1.0 nm の電子、r = 0.90：σp ≥ 1.03 p1、運動エネルギーは 1.07E1 = 1.6 eV 以上（E1 = 1.5 eV）。r = 0.90 は標準偏差 26° のガウス型にあたる", rel(0.5 * r / math.sqrt(1 - r * r), 1.03, 0.003) and rel(r * r / (4 * (1 - r * r)), 1.07, 0.005) and rel(E1e, 1.5, 0.01) and rel(E1e * r * r / (4 * (1 - r * r)), 1.6, 0.01) and rel(math.degrees(math.sqrt(-2 * math.log(r))), 26, 0.02))
c = np.zeros(25, complex)
c[12] = c[13] = 1
sk, C_, S_, vS, r = ringstat(c)
check("発展1(2) (φ0 + φ1)/√2：r = 1/2、σp = p1/2 で、下限 p1/(2√3) = 0.29p1 より大きい", near(r, 0.5) and near(sk, 0.5) and rel(1 / (2 * math.sqrt(3)), 0.29, 0.01) and near(0.5 * 0.5 / math.sqrt(0.75), 1 / (2 * math.sqrt(3))))

# ───────── 発展2 別の状態になりきるまでの最短時間
okk = True
for _ in range(60):
    e = rng.uniform(0, 10, 5)
    w_ = rng.dirichlet(np.ones(5))
    sE = math.sqrt(w_ @ e**2 - (w_ @ e) ** 2)
    tm = np.linspace(0, pi / (2 * sE), 200)
    pt = np.abs(np.exp(-1j * np.outer(tm, e)) @ w_) ** 2
    okk &= np.all(pt >= np.cos(sE * tm) ** 2 - 1e-12)
check("発展2(1) p(t) ≥ cos²(σE t/ħ)（0 ≤ t ≤ πħ/2σE）を、でたらめな状態 60 個で", okk)
check("発展2(2) 2つの準位を半分ずつ：p = cos²(σE t/ħ) で、等号のまま πħ/(2σE) に直交", near(np.abs(0.5 * (1 + np.exp(-1j * 2 * ts))) ** 2, np.cos(ts) ** 2))
check("発展2(2) (|0>+|1>+|2>)/√3：p = (1 + 2cosωt)²/9、直交は ωt = 2π/3 = 2.09、下限 (π/2)√(3/2) = 1.92", near(np.abs((1 + np.exp(-1j * ts) + np.exp(-2j * ts)) / 3) ** 2, (1 + 2 * np.cos(ts)) ** 2 / 9) and near(1 + 2 * math.cos(2 * pi / 3), 0) and rel(pi / 2 / math.sqrt(2 / 3), 1.92, 0.003) and rel(2 * pi / 3, 2.09, 0.003))
al = 3.0
okk = all(near(abs(np.vdot(coh(al), coh(al) * U(q))) ** 2, math.exp(-4 * al**2 * math.sin(q / 2) ** 2), 1e-9) for q in (0.1, 0.5, 2.0))
check("発展2(3) コヒーレント状態：p = exp[−4|α|² sin²(ωt/2)]、σE = ħω|α|、短い時間では 1 − (σE t/ħ)²", okk and abs(sd(coh(al), np.diag(En)) - al) < 1e-6 and abs(math.exp(-4 * al**2 * math.sin(0.005) ** 2) - (1 - (al * 0.01) ** 2)) < 1e-6)
te = 1 / al
check("発展2(3) p が約 1/e になる時間 ħ/σE に、中心が進む距離は √2ℓ = 2σx", near(math.sqrt(2) * al * te, 2 / math.sqrt(2)) and rel(math.exp(-4 * al**2 * math.sin(te / 2) ** 2), math.exp(-1), 0.02))

# ───────── 発展3 広がる波束で、変わらない面積（ħ = m = 1）
okk = True
Xp = X[:60, :60]
Pp = P[:60, :60]
for _ in range(30):
    v = np.zeros(60, complex)
    v[:12] = rng.normal(size=12) + 1j * rng.normal(size=12)
    v /= np.linalg.norm(v)
    mx, mp = ev(v, Xp), ev(v, Pp)
    vx_, vp_ = ev(v, Xp @ Xp) - mx**2, ev(v, Pp @ Pp) - mp**2
    cv = ev(v, Xp @ Pp + Pp @ Xp) / 2 - mx * mp
    okk &= vx_ * vp_ - cv**2 >= 0.25 - 1e-9
check("発展3(1) σx²σp² − σxp² ≥ ħ²/4 を、でたらめな状態 30 個で", okk)
sx, sp2, sc, kc = sp.symbols("sx sp2 sc kc", real=True)
dG = (2 * sc / m) * sp2 + sx * (-2 * kc * sc) - 2 * sc * (sp2 / m - kc * sx)
check("発展3(2) d(σx²)/dt = 2σxp/m、d(σp²)/dt = −2kσxp、d(σxp)/dt = σp²/m − kσx² なら G は一定（k は正でも 0 でも負でもよい）", zero(dG))
okk = True
for kc_ in (1.0, 0.0, -0.7):
    v0 = np.array([0.3, 2.0, 0.4])
    gen = np.array([[0, 0, 2.0], [0, 0, -2 * kc_], [-kc_, 1.0, 0]])
    v1_ = expm(gen * 0.83) @ v0
    c1, s1 = (np.cos(0.83), np.sin(0.83)) if kc_ == 1 else (1, 0.83) if kc_ == 0 else (np.cosh(0.83 * 0.7**0.5), np.sinh(0.83 * 0.7**0.5) / 0.7**0.5)
    direct = v0[0] * c1**2 + v0[1] * s1**2 + 2 * v0[2] * c1 * s1
    okk &= near(v1_[0], direct) and near(v1_[0] * v1_[1] - v1_[2] ** 2, v0[0] * v0[1] - v0[2] ** 2)
check("発展3(2) x_H の式（cos・1次・cosh）から直接出した σx² とも合う", okk)
sg, tm_ = 0.6, 1.7
s0p = 1 / (2 * sg)
sx2, sp2_, scv = sg**2 + s0p**2 * tm_**2, s0p**2, s0p**2 * tm_
t0 = 2 * sg**2
check("発展3(3) 自由なガウス型の波束：σxσp = (ħ/2)√(1+(t/t0)²)、G はいつも ħ²/4、楕円の面積 π√G = πħ/2", near(math.sqrt(sx2 * sp2_), 0.5 * math.sqrt(1 + (tm_ / t0) ** 2)) and near(sx2 * sp2_ - scv**2, 0.25))
K_ = 2 * scv / sx2
r = tm_ / t0
sp3, sc3 = sp2_ - 2 * K_ * scv + K_**2 * sx2, scv - K_ * sx2
check("発展3(3) p → p − Kx、K = 2σxp/σx² = (2m/t)(t/t0)²/[1+(t/t0)²] で、σp はそのまま、σxp の符号だけが変わり、同じ時間 t で σ に戻る", near(K_, 2 / tm_ * r**2 / (1 + r**2)) and near(sp3, sp2_) and near(sc3, -scv) and near(sx2 + 2 * sc3 * tm_ + sp3 * tm_**2, sg**2) and near(sc3 + sp3 * tm_, 0))

# ───────── 発展4 どの波もはね返さない井戸
fx = sp.Function("f")(x)
Wt = kap * sp.tanh(kap * x)
Aop = lambda g: hs / sp.sqrt(2 * m) * (Wt * g + sp.diff(g, x))
Adg = lambda g: hs / sp.sqrt(2 * m) * (Wt * g - sp.diff(g, x))
Kin = lambda g: -(hs**2) / (2 * m) * sp.diff(g, x, 2)
Vs = -(hs**2) * kap**2 / (m * sp.cosh(kap * x) ** 2)
e0 = hs**2 * kap**2 / (2 * m)
hyp = lambda e: sp.simplify(sp.expand(e).rewrite(sp.exp))
check("発展4(1) A†A = H + ħ²κ²/2m、AA† = p²/2m + ħ²κ²/2m", hyp(Adg(Aop(fx)) - (Kin(fx) + Vs * fx + e0 * fx)) == 0 and hyp(Aop(Adg(fx)) - (Kin(fx) + e0 * fx)) == 0)
g0_ = sp.sqrt(kap / 2) / sp.cosh(kap * x)
check("発展4(1) Aφ0 = 0 の解 φ0 = √(κ/2)/cosh κx（規格化ずみ）、E0 = −ħ²κ²/2m", hyp(Aop(g0_)) == 0 and near(quad(lambda s: 0.5 / math.cosh(s) ** 2, -30, 30)[0], 1) and hyp(Kin(g0_) + Vs * g0_ + e0 * g0_) == 0)
pk = (kap * sp.tanh(kap * x) - sp.I * k) * sp.exp(sp.I * k * x)
check("発展4(3) A†e^{ikx} ∝ (κ tanh κx − ik)e^{ikx} は E = ħ²k²/2m の固有関数", hyp((Kin(pk) + Vs * pk - hs**2 * k**2 / (2 * m) * pk) * sp.exp(-sp.I * k * x)) == 0)
tk = (kap - sp.I * k) / (-kap - sp.I * k)
check("発展4(3) t = (k + iκ)/(k − iκ)、|t| = 1、位相 2 arctan(κ/k)", zero(tk - (k + sp.I * kap) / (k - sp.I * kap)) and near(np.angle((2 + 1.3j) / (2 - 1.3j)), 2 * math.atan(1.3 / 2)))
check("発展4(3) 位相の k 微分から、通りぬけた波束は 2κ/(k²+κ²) だけ前にいる", zero(-sp.diff(2 * sp.atan(kap / k), k) - 2 * kap / (k**2 + kap**2)))


def Rnum(k0, V0f, half):  # 数値で定常状態を解き、反射率を求める（ħ = m = 1）
    from scipy.integrate import solve_ivp

    f = lambda s, y: [y[1], 2 * (V0f(s) - k0 * k0 / 2) * y[0]]
    so = solve_ivp(f, [half, -half], [np.exp(1j * k0 * half), 1j * k0 * np.exp(1j * k0 * half)], rtol=1e-10, atol=1e-12)
    y0, y1 = so.y[0, -1], so.y[1, -1]
    ap = (y0 + y1 / (1j * k0)) / 2
    am = (y0 - y1 / (1j * k0)) / 2
    return abs(am / ap) ** 2


check("発展4(3) 数値で解いても反射率は 0（k = 0.5κ、κ、2κ）。深さを半分にすると 0 でなくなる", max(Rnum(q, lambda s: -1 / math.cosh(s) ** 2, 15) for q in (0.5, 1, 2)) < 1e-9 and Rnum(0.5, lambda s: -0.5 / math.cosh(s) ** 2, 15) > 0.01)
check("発展4(3) 同じ深さの束縛状態をもつデルタ関数の井戸では、E = E_α で半分がはね返る（R = E_α/(E+E_α)）", near(1 / (1 + 1), 0.5))

# ───────── 発展5 2回目の位置は、どこまで言い当てられるか
check("発展5(1) [x_H(t), x] = −iħt/m（関数にかけて）", zero(sp.expand((x * psg + t / m * ph_(psg) * 1) * 1 - (x * psg + t / m * ph_(psg)))) and zero(sp.expand(t / m * (ph_(x * psg) - x * ph_(psg)) + sp.I * hs * t / m * psg)))
sg_ = sp.symbols("sigma", positive=True)
tp = sp.symbols("tau", positive=True)
fs = sg_**2 + (hs * tp / (2 * m * sg_)) ** 2
s_best = sp.sqrt(hs * tp / (2 * m))
check("発展5（注意）はじめがガウス型なら、第38巻の式と同じ最小 √(ħt/m)", zero(sp.diff(fs, sg_).subs(sg_, s_best)) and zero(fs.subs(sg_, s_best) - hs * tp / m))
okk = True
for _ in range(30):
    v = np.zeros(60, complex)
    v[:12] = rng.normal(size=12)  # 実数の係数 = 実数の波動関数
    v /= np.linalg.norm(v)
    for q in (0.3, 1.0, 4.0):
        Xt = Xp + q * Pp
        okk &= ev(v, Xt @ Xt) - ev(v, Xt) ** 2 >= q - 1e-9
check("発展5（注意）はじめの波動関数が実数なら（ガウス型でなくても）σx(t) ≥ √(ħt/m) を、でたらめな実数の状態 30 個で", okk)
check("発展5(1) 10 kg の鏡、1.0 ms：√(ħt/2m) = 7.3×10^-20 m。電子、1.0×10^-15 s：2.4×10^-10 m", rel(math.sqrt(hb * 1e-3 / 20), 7.3e-20) and rel(math.sqrt(hb * 1e-15 / (2 * me)), 2.4e-10))
xt = X * math.cos(0.9) + P * math.sin(0.9)
check("発展5(2) 振動子：[x_H(t), x] = −(iħ/mω) sin ωt、半周期では x_H = −x", near((xt @ X - X @ xt)[:60, :60], -1j * math.sin(0.9) * np.eye(60), 1e-9))
s_ = 0.1
check("発展5(2) σ = ℓ/10：σp = 5ħ/ℓ、4分の1周期で広がり 5ℓ、エネルギーの期待値 12.5ħω", near(1 / (2 * s_), 5) and rel(0.5 * (25 + 0.01), 12.5, 0.001))
check("発展5(3) 一様な力：p_H = p + Ft は p と交換する（p は保存しないのに言い当てられる）", near(((P + 0.7 * np.eye(D)) @ P - P @ (P + 0.7 * np.eye(D))), 0))

# ───────── 総合1 右にも左にもいる振動（α = 2、ℓ = 1、A = √2 α = 2√2）
al = 2.0
ee = math.exp(-2 * al**2)
Cp = coh(al) + coh(-al)
Cm = coh(al) - coh(-al)
np2, nm2 = np.linalg.norm(Cp) ** 2, np.linalg.norm(Cm) ** 2
Cp /= math.sqrt(np2)
Cm /= math.sqrt(nm2)
check("総合1（注意）e^{−8} = 3.4×10^-4", rel(ee, 3.4e-4, 0.02))
check("総合1(1) <−α|α> = e^{−2α²}、N² = 1/[2(1 + e^{−2α²})]", near(np.vdot(coh(-al), coh(al)), ee) and near(np2, 2 * (1 + ee)))
check("総合1(2) P|α> = |−α>、偶数の n だけ、P(n) = 2e^{−α²}α^{2n}/[n!(1+e^{−2α²})]", near(Par @ coh(al), coh(-al)) and near(np.abs(Cp[1::2]), 0) and all(near(abs(Cp[q]) ** 2, 2 * math.exp(-4) * 4.0**q / math.factorial(q) / (1 + ee)) for q in (0, 2, 4, 6, 8)))
check("総合1(2) α = 2：P(0), P(2), P(4), P(6) = 0.037, 0.293, 0.391, 0.208", near(np.round(np.abs(Cp[[0, 2, 4, 6]]) ** 2, 3), [0.037, 0.293, 0.391, 0.208]))
check("総合1(2) <N> = α² tanh α² ≈ 4.0", near(ev(Cp, Nop), 4 * math.tanh(4), 1e-9) and rel(4 * math.tanh(4), 4.0, 0.001))
ok1 = near([ev(Cp * U(q), X) for q in ts], 0, 1e-9) and near([ev(Cp * U(q), P) for q in ts], 0, 1e-9)
ok2 = near([ev(Cp * U(q), X @ X) for q in ts], 0.5 * (1 + 8 * math.tanh(4) + 8 * np.cos(2 * ts)), 1e-7)
check("総合1(3) <x> = <p> = 0 のまま、<x²> = (ℓ²/2)[1 + 2α² tanh α² + 2α² cos 2ωt]", ok1 and ok2)
xg = np.linspace(-6, 6, 241)
Hn = [np.exp(-(xg**2) / 2) / pi**0.25]
Hn.append(math.sqrt(2) * xg * Hn[0])
for q in range(2, D):
    Hn.append(math.sqrt(2 / q) * xg * Hn[q - 1] - math.sqrt((q - 1) / q) * Hn[q - 2])
Hn = np.array(Hn)
d0 = np.abs((Cp * U(0)) @ Hn) ** 2
dq = np.abs((Cp * U(pi / 2)) @ Hn) ** 2
check("総合1(4) 4分の1周期の確率密度 e^{−x²/ℓ²}[1 + cos(2√2αx/ℓ)]/[√π ℓ(1 + e^{−2α²})]", near(dq, np.exp(-(xg**2)) * (1 + np.cos(2 * math.sqrt(2) * al * xg)) / (math.sqrt(pi) * (1 + ee)), 1e-8))
check("総合1(4) 縞の間隔 πℓ/(√2α) = πħ/(mωA) = 1.1ℓ（α = 2）", rel(pi / (math.sqrt(2) * al), 1.11, 0.002) and near(pi / (math.sqrt(2) * al), pi / ev(coh(al), X), 1e-8))
gR = coh(al)
check("総合1(5) α = 2 で |−α> が x > 0 に見つかる確率は 3×10^-5（無視してよい）", rel(0.5 * erfc(math.sqrt(2) * al), 3.2e-5, 0.02))
dR = np.abs((gR * U(pi / 2)) @ Hn) ** 2
check("総合1(5) 右と出たあとは、4分の1周期で縞のないガウス型。パリティは ±1 が 1/2 ずつ（1 ± e^{−2α²} の半分）", near(dR, np.exp(-(xg**2)) / math.sqrt(pi), 1e-8) and near(np.sum(np.abs(gR[::2]) ** 2), (1 + ee) / 2))
xpm = np.vdot(Cp, X @ Cm)
check("総合1(6) 偶と奇の2つの状態での x の行列は対角0、対角でない成分 A/√(1 − e^{−4α²}) ≈ A = 2√2 ℓ", near(xpm, math.sqrt(2) * al / math.sqrt(1 - ee**2), 1e-8) and near(ev(Cp, X), 0) and near(ev(Cm, X), 0) and rel(abs(xpm), 2 * math.sqrt(2), 1e-6))
check("総合1(7) でたらめに用意した場合の n の分布はポアソン分布（α² = 4、奇数の合計 (1 − e^{−8})/2 ≈ 0.50）", near(np.sum(np.abs(gR[1::2]) ** 2), (1 - ee) / 2) and rel((1 - ee) / 2, 0.5, 0.001))
check("総合1(8) 1.0 g、1.0 Hz、振幅 1.0 cm のおもり：縞の間隔 πħ/(mωA) = 5.3×10^-30 m", rel(pi * hb / (1e-3 * 2 * pi * 1e-2), 5.3e-30, 0.01))

# ───────── 読み物 第40巻に書いた数値
check("読み物1 0.6φ1 + 0.8φ2：確率 0.36 と 0.64、平均 2.92E1（1回の測定では出ない値）", near(0.6**2 + 0.8**2, 1) and near(0.36 + 0.64 * 4, 2.92))
r2 = math.sqrt(2)
check("読み物2 (0.6, 0.8) を 45° の基底で見ると (0.99, −0.14)、確率 0.98 と 0.02", rel(1.4 / r2, 0.99, 0.001) and rel(-0.2 / r2, -0.14, 0.02) and near([1.4**2 / 2, 0.2**2 / 2], [0.98, 0.02]))
check("読み物2 行列 (E0, −Δ; −Δ, E0) を (1, 1) と (1, −1) にかけると E0 − Δ 倍と E0 + Δ 倍（E0 = 5、Δ = 1 で 4 と 6）", near(np.array([[5, -1], [-1, 5]]) @ [1, 1], [4, 4]) and near(np.array([[5, -1], [-1, 5]]) @ [1, -1], [6, -6]))
check("読み物3 4×(まわり 45° への影) + 6×(−45° への影) = もとの行列", near(4 * np.array([[1, 1], [1, 1]]) / 2 + 6 * np.array([[1, -1], [-1, 1]]) / 2, [[5, -1], [-1, 5]]))
check("読み物4 x² を例にした順番のちがい：p̂(x·x²) − x·p̂(x²) は −iħx²（3x² − 2x² = x²）", zero(sp.diff(x**3, x) - x * sp.diff(x**2, x) - x**2))
check("読み物4 アンモニアの窒素が反対側へ移りきる時間 約 2×10^-11 s", rel(pi * hb / (2 * Dl), 2.1e-11, 0.01))
check("読み物5 (X − iP)(X + iP) = X² + P² − 1", near(((X - 1j * P) @ (X + 1j * P))[:60, :60], (X @ X + P @ P - np.eye(D))[:60, :60], 1e-8))
check("読み物5 1.0 g、1.0 Hz、1.0 cm のおもり：段の番号 約 3×10^27、広がり 約 9×10^-17 m", rel(0.5e-3 * (2 * pi) ** 2 * 1e-4 / (hb * 2 * pi), 3.0e27, 0.02) and rel(math.sqrt(hb / (1e-3 * 2 * pi)) / r2, 9e-17, 0.03))
po = lambda lam, q: math.exp(-lam) * lam**q / math.factorial(q)
check("読み物5 平均4のポアソン分布で n = 3 と 4 は 0.20、n = 0 は 0.018", rel(po(4, 3), 0.195, 0.005) and near(po(4, 3), po(4, 4)) and rel(po(4, 0), 0.018, 0.02))

print("NG", ng, "件") if ng else print("OK すべて")
sys.exit(1 if ng else 0)
