"""問題集 第35巻の目次案（/tmp/plans/p35.md）と読み物の目次案（r35.md）に書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。式をなぞるだけでなく、できるだけ別の道（数え上げ・数値積分・抜き取り）で確かめる。"""
import itertools
import math
import random
import sys
from math import comb, exp, lgamma, log, pi, sqrt

import numpy as np
import sympy as sp
from scipy.integrate import quad
from scipy.optimize import brentq, minimize, minimize_scalar

k = 1.381e-23
R = 8.314
h = 6.626e-34
NA = 6.022e23
u_ = 1.6605e-27
ng = 0
random.seed(35)
rng = np.random.default_rng(35)


def check(name, cond):
    global ng
    ok = bool(cond)
    print(("OK " if ok else "NG ") + name)
    if not ok:
        ng += 1


def rel(a, b, tol=0.02):
    return abs(a - b) <= tol * abs(b)


def s(x):
    return 0.0 if x <= 0 or x >= 1 else -x * log(x) - (1 - x) * log(1 - x)


def lnC(n, r):
    return lgamma(n + 1) - lgamma(r + 1) - lgamma(n - r + 1)


# ───────── 基本1：見方を変えると、状態数はどう変わる？（8つの席、4つ埋まる。左の4席に3つ、右の4席に1つ）
states = [c for c in itertools.product((0, 1), repeat=8)]
W_a = sum(1 for c in states if sum(c) == 4)
W_b = sum(1 for c in states if sum(c[:4]) == 3 and sum(c[4:]) == 1)
check("基本1 合計だけ見る人 W = 70、左右に分けて見る人 W = 16、全部見る人 W = 1", (W_a, W_b) == (70, 16))
check("基本1 ln W = 4.25、2.77、0", rel(log(70), 4.25, 0.002) and rel(log(16), 2.77, 0.002))
check("基本1 1 + 16 + 36 + 16 + 1 = 70", sum(comb(4, j) * comb(4, 4 - j) for j in range(5)) == 70 and [comb(4, j) ** 2 for j in range(5)] == [1, 16, 36, 16, 1])
for N in (400, 4000):
    d = lnC(N, N // 2) - 2 * lnC(N // 2, N // 4)
    check(f"基本1 ln W(合計) − ln W(左右) → (1/2)ln(πN/8)（N = {N}）", abs(d - 0.5 * log(pi * N / 8)) < 0.01)
check("基本1 N = 10²⁰ で差は 22.6、ln W は 6.9×10¹⁹", rel(0.5 * log(pi * 1e20 / 8), 22.6, 0.003) and rel(1e20 * log(2), 6.9e19, 0.005))

# ───────── 基本2：熱は逆向きに流れることがあるか（粒子3個と6個で6粒を分ける）
def compositions(n, q):
    if n == 1:
        yield (q,)
        return
    for a in range(q + 1):
        for rest in compositions(n - 1, q - a):
            yield (a,) + rest


w1 = [sum(1 for _ in compositions(3, j)) for j in range(7)]
w2 = [sum(1 for _ in compositions(6, 6 - j)) for j in range(7)]
prod = [a * b for a, b in zip(w1, w2)]
check("基本2 W1 = 1,3,6,10,15,21,28、W2 = 462,252,126,56,21,6,1", w1 == [1, 3, 6, 10, 15, 21, 28] and w2 == [462, 252, 126, 56, 21, 6, 1])
check("基本2 積 = 462,756,756,560,315,126,28、合計 3003 = C(14,8)", prod == [462, 756, 756, 560, 315, 126, 28] and sum(prod) == 3003 == comb(14, 8))
check("基本2 期待値 2 粒（1個あたり 2/3 粒で等しい）", sum(j * p for j, p in enumerate(prod)) == 2 * 3003)
check("基本2 全部が1へもどる確率 28/3003 = 0.93%、4粒以上 469/3003 = 16%", rel(28 / 3003, 0.0093, 0.005) and sum(prod[4:]) == 469 and rel(469 / 3003, 0.156, 0.005))
check("基本2 もう一歩：粒子も粒も10倍（30個・60個・60粒）なら、全部が1へもどる確率は 8×10⁻²⁰", rel(comb(89, 60) / comb(149, 60), 8.1e-20, 0.01))

# ───────── 基本3：曲がった針金（水平な部分と 60° の部分、x の幅は同じ）
yp = math.tan(pi / 3)
f = 1 + yp**2
check("基本3 60° の部分の長さは √(1+y'²) = 2 倍、いる時間の割合は 1/3 と 2/3", rel(sqrt(f), 2, 1e-12) and rel(sqrt(f) / (1 + sqrt(f)), 2 / 3, 1e-12))


def shell(ff, dE=1e-6):  # E = 1, m = 1。(x, v_x) と (x, p_x) で測った殻の幅（v_x>0, p_x>0）
    vx = lambda E: sqrt(2 * E / ff)
    px = lambda E: sqrt(2 * E * ff)
    return vx(1 + dE) - vx(1), px(1 + dE) - px(1)


v0, p0 = shell(1.0)
v1, p1 = shell(f)
check("基本3 (x, v_x) の殻の幅の比は 1/2（割合 2/3 と 1/3 になり誤り）、(x, p_x) では 2（正しい）", rel(v1 / v0, 0.5, 1e-5) and rel(p1 / p0, 2.0, 1e-5))
check("基本3 dx dp_x = ds dp_s（p_x = p_s ds/dx）：Jacobian は 1", rel((1 / sqrt(f)) * sqrt(f), 1, 1e-12))

# ───────── 基本4：トランプをよく切る
ln52 = lgamma(53)
st = 52 * log(52) - 52 + 0.5 * log(2 * pi * 52)
check("基本4 ln 52! = 156.4（スターリング 52 ln52 − 52 + (1/2)ln(104π) でも同じ）", rel(ln52, 156.4, 0.001) and abs(st - ln52) < 0.01)
S52 = k * ln52
check("基本4 S = 2.2×10⁻²¹ J/K", rel(S52, 2.2e-21, 0.02))
check("基本4 熱容量 120 J/K、300 K のトランプを温める ΔT = S T/C = 5.4×10⁻²¹ K と同じ", rel(S52 * 300 / 120, 5.4e-21, 0.01))
Nc = brentq(lambda N: N * log(N) - N - 1 / k, 1e20, 1e23)
check("基本4 1 J/K になる枚数は約 1.5×10²¹ 枚", rel(Nc, 1.5e21, 0.02))

# ───────── 基本5：S-E グラフの、まっすぐなところ（kJ、kJ/K）
def S5(E):
    if E <= 100:
        return log((100 + E) / 100)
    if E <= 200:
        return log(2) + (E - 100) / 200
    return log(2) + 0.5 + 2 * log((200 + (E - 200) / 2) / 200)


def T5(E):
    d = 1e-4
    return 2 * d / (S5(E + d) - S5(E - d))


check("基本5 傾きから T = 100（E=0 の右）, 150（E=50）, 200（E=150）, 300 K（E=400）", rel(1e-6 / S5(1e-6), 100, 1e-4) and rel(T5(50), 150, 1e-4) and rel(T5(150), 200, 1e-4) and rel(T5(400 - 1e-3), 300, 1e-3))
check("基本5 S(100) = 0.693、S(200) = 1.193、S(400) = 2.004 kJ/K", rel(S5(100), 0.693, 0.001) and rel(S5(200), 1.193, 0.001) and rel(S5(400), 2.004, 0.001))
check("基本5 融ける熱 100 kJ、増えるエントロピー 0.50 kJ/K = 100 kJ/200 K", rel(S5(200) - S5(100), 0.5, 1e-9))
check("基本5 どちらも融けかけ（E=120 と 180）なら、エネルギーを移しても全体の S は同じ", rel(S5(120) + S5(180), S5(150) * 2, 1e-12) and rel(S5(110) + S5(190), S5(150) * 2, 1e-12))
best = minimize_scalar(lambda e: -(S5(e) + S5(200 - e)), bounds=(1, 199), method="bounded")
check("基本5 E=50 と 150 を触れ合わせると、S の和が最大になるのは 100 ずつ（どちらも 200 K の固体）", abs(best.x - 100) < 0.1)
dS5 = 2 * S5(100) - S5(50) - S5(150)
check("基本5 ΔS = 0.038 kJ/K", rel(dS5, 0.0377, 0.005))

# ───────── 基本6：角ばった球 |x1|+…+|xn| ≤ R
check("基本6 n=2 の面積 2R²、n=3 の体積 4R³/3、一般に 2ⁿRⁿ/n!", 2**2 / math.factorial(2) == 2 and rel(2**3 / math.factorial(3), 4 / 3, 1e-12))
X = sp.symbols("x", positive=True)
for n in (2, 3, 5):
    Dn = sp.Integer(2) ** n / sp.factorial(n)
    check(f"基本6 2通りの積分が一致：∫e^(−r) n D_n r^(n−1) dr = 2ⁿ（n={n}）", sp.integrate(sp.exp(-X) * n * Dn * X ** (n - 1), (X, 0, sp.oo)) == 2**n)
pts = rng.uniform(-1, 1, size=(400000, 4))
check("基本6 立方体の中で占める割合は 1/n!（n=4 を抜き取りで）", rel(np.mean(np.abs(pts).sum(axis=1) <= 1), 1 / 24, 0.03))
check("基本6 n=10 では 1/10! = 2.8×10⁻⁷、ふつうの球では 2.5×10⁻³", rel(1 / math.factorial(10), 2.8e-7, 0.02) and rel(pi**5 / math.gamma(6) / 2**10, 2.5e-3, 0.01))
En, Nn, Ln, c_, h_ = sp.symbols("E N L c h", positive=True)
S6 = Nn * sp.log(Ln) + Nn * sp.log(2 * En / (c_ * h_)) - (Nn * sp.log(Nn) - Nn)
check("基本6 Ω=(2LE/(ch))^N/N!（番号つき）から 1/T = Nk/E（E = NkT）、P/T = Nk/L", sp.simplify(sp.diff(S6, En) - Nn / En) == 0 and sp.simplify(sp.diff(S6, Ln) - Nn / Ln) == 0)

# ───────── 基本7：N! で割るのは、いつ正しいか
M = 4
lab = list(itertools.product(range(M), repeat=2))
check("基本7 4区画・2原子：番号つき16、÷2! = 8、同じ区画も許して 10、許さないで 6", len(lab) == 16 and len({tuple(sorted(a)) for a in lab}) == 10 and len({tuple(sorted(a)) for a in lab if a[0] != a[1]}) == 6)
Mb, Nb = 10**6, 1000
exact = lnC(Mb + Nb - 1, Nb) - (Nb * log(Mb) - lgamma(Nb + 1))
exact2 = lnC(Mb, Nb) - (Nb * log(Mb) - lgamma(Nb + 1))
check("基本7 対数の差は ±N(N−1)/(2M)（M=10⁶, N=1000 で ±0.50）", abs(exact - Nb * (Nb - 1) / (2 * Mb)) < 2e-3 and abs(exact2 + Nb * (Nb - 1) / (2 * Mb)) < 2e-3 and rel(Nb * (Nb - 1) / (2 * Mb), 0.5, 0.01))


def cells(m, T, vol):  # 原子1つあたりの区画の数の目安
    return vol * (2 * pi * m * k * T / h**2) ** 1.5


check("基本7 アルゴン（298 K、1.0×10⁵ Pa）の M/N = 1.0×10⁷、原子1つあたりの差は 5×10⁻⁸", rel(cells(6.634e-26, 298, k * 298 / 1e5), 1.0e7, 0.02) and rel(1 / (2 * 1.0e7), 5e-8, 0.01))
check("基本7 4.2 K、1個あたり 5.3×10⁻²⁹ m³（125 kg/m³）のヘリウムでは M/N = 0.69", rel(6.646e-27 / 125, 5.3e-29, 0.01) and rel(cells(6.646e-27, 4.2, 5.3e-29), 0.69, 0.02))

# ───────── 基本8：正と負の温度の2準位系を触れ合わせる（ε/k を単位）
T2 = lambda x: 1 / log((1 - x) / x)
check("基本8 x=0.80 で T=−0.72、x=0.30 で +1.18、触れ合わせて x=0.55 で −5.0", rel(T2(0.8), -0.72, 0.003) and rel(T2(0.3), 1.18, 0.002) and rel(T2(0.55), -5.0, 0.005))
check("基本8 1/T は −1.39、+0.85、−0.20", rel(log(0.2 / 0.8), -1.39, 0.003) and rel(log(0.7 / 0.3), 0.85, 0.004) and rel(log(0.45 / 0.55), -0.20, 0.005))
check("基本8 終わりの温度が ±∞ になる比は N2 = 1.5 N1", rel(0.8 * 1 + 0.3 * 1.5, 0.5 * 2.5, 1e-12))
check("基本8 ΔS = [2s(0.55) − s(0.80) − s(0.30)]Nk = 0.27 Nk > 0", rel(2 * s(0.55) - s(0.8) - s(0.3), 0.27, 0.02))
check("基本8 よくある誤り：T の平均 0.23、1/T の平均 −0.27 は、どちらも −5.0、−0.20 と合わない", rel((T2(0.8) + T2(0.3)) / 2, 0.23, 0.01) and rel((log(0.25) + log(7 / 3)) / 2, -0.27, 0.01))

# ───────── 基本9：動く仕切り
N1, N2 = 3e3, 5e3
g = lambda x: N1 * np.log(x) + N2 * np.log(1 - x)
xs = np.linspace(0.3, 0.45, 200001)
check("基本9 W ∝ V1^N1 (V−V1)^N2 の最大は V1/V = N1/N（N/V がそろう）", abs(xs[int(np.argmax(g(xs)))] - N1 / (N1 + N2)) < 1e-5)
w = np.exp(g(xs) - g(xs).max())
mean = (w * xs).sum() / w.sum()
sig = sqrt((w * (xs - mean) ** 2).sum() / w.sum())
check("基本9 仕切りの位置の幅 σ_x = √(N1N2/N³)", rel(sig, sqrt(N1 * N2 / (N1 + N2) ** 3), 0.01))
check("基本9 N1=N2=N/2 では σ_x = 1/(2√N)。N = 1.0×10²⁰、長さ 1.0 m で 5.0×10⁻¹¹ m", rel(sqrt(0.25 / 1e20), 5.0e-11, 1e-9))

# ───────── 標準1：0が9割の記録は、どこまで縮められるか
check("標準1 下限は s(0.1)/ln2 = 0.469 倍", rel(s(0.1) / log(2), 0.469, 0.001))
Nx = 100000
check("標準1 1の数が 0.1N の並びは e^(Ns(0.1)) 通り（対数の差は1%未満。N = 10⁵）", rel(lnC(Nx, Nx // 10), Nx * s(0.1), 0.001))
check("標準1 1の数が 0.1N 以下の並びを全部数えても、対数はほとんど同じ", rel(lnC(20000, 2000) + log(sum(exp(lnC(20000, j) - lnC(20000, 2000)) for j in range(2001))), 20000 * s(0.1), 0.002))
code = {"000": "0", "001": "100", "010": "101", "100": "110", "011": "11100", "101": "11101", "110": "11110", "111": "11111"}
vals = list(code.values())
check("標準1 どの符号も、ほかの符号の頭になっていない（区切りがなくてももどせる）", all(not b_.startswith(a_) for a_ in vals for b_ in vals if a_ != b_))
avg = sum(0.9 ** w_.count("0") * 0.1 ** w_.count("1") * len(c__) for w_, c__ in code.items())
check("標準1 平均のけた数 1.598、1けたあたり 0.533（下限 0.469 より多い）", rel(avg, 1.598, 1e-9) and rel(avg / 3, 0.533, 0.001) and avg / 3 > s(0.1) / log(2))
rec = "".join("1" if random.random() < 0.1 else "0" for _ in range(300000))
enc = "".join(code[rec[i : i + 3]] for i in range(0, len(rec), 3))
check("標準1 でたらめに作った30万けたの記録を実際に縮めると 0.533 倍", rel(len(enc) / len(rec), 0.533, 0.01))
check("標準1 1けた = k ln2 = 9.6×10⁻²⁴ J/K、1 mol で R ln2 = 5.76 J/K、8.0×10¹² けたの装置 7.5×10¹⁰ 台分", rel(k * log(2), 9.6e-24, 0.005) and rel(R * log(2), 5.76, 0.001) and rel(NA / 8.0e12, 7.5e10, 0.01))

# ───────── 標準2：段差のある箱（E = 4U0/3）
E, U0 = 4.0, 3.0
r = sqrt((E - U0) / E)
check("標準2 右の速さは左の 1/2。いる割合の比（右÷左）は 1次元 2、2次元 1、3次元 1/2", rel(r, 0.5, 1e-12) and rel(r ** (1 - 2), 2, 1e-12) and rel(r ** (2 - 2), 1, 1e-12) and rel(r ** (3 - 2), 0.5, 1e-12))
for d in (1, 2, 3):
    vol = lambda e, d=d: pi ** (d / 2) / math.gamma(d / 2 + 1) * (2 * e) ** (d / 2)
    ratio = (vol(E - U0 + 1e-6) - vol(E - U0)) / (vol(E + 1e-6) - vol(E))
    check(f"標準2 殻の体積の比 ((E−U0)/E)^(d/2−1)（d={d}）", rel(ratio, ((E - U0) / E) ** (d / 2 - 1), 1e-4))
thc = math.asin(r)
check("標準2 越えられるのは正面から 30° 以内。通れる割合は 2次元 sinθc = 1/2、3次元 sin²θc = 1/4", rel(thc, pi / 6, 1e-12) and rel(quad(math.cos, 0, thc)[0], 0.5, 1e-9) and rel(quad(lambda t: math.cos(t) * math.sin(t), 0, thc)[0] / 0.5, 0.25, 1e-9))
check("標準2 通れる割合 × 速さの比の逆数 = 2、1、1/2", (1 * 2, 0.5 * 2, 0.25 * 2) == (2, 1, 0.5))
check("標準2 d = 22 では (1/4)^10 = 1×10⁻⁶", rel(0.25**10, 1e-6, 0.06))


# 2次元の円い容器（向きがまざるように、壁で向きを引き直す）での抜き取り
def billiard2d(steps=200000):
    # 1辺 2 の箱の左半分 U=0、右半分 U=U0。壁では余弦の重みの向きに引き直す（同じ面積に同じ確率を保つ）
    x, y = 0.3, 0.7
    sL, sR = sqrt(2 * E), sqrt(2 * (E - U0))
    ang = 1.0
    side = 0
    vx, vy = sL * math.cos(ang), sL * math.sin(ang)
    tL = tR = 0.0
    for _ in range(steps):
        x0, x1 = (0, 1) if side == 0 else (1, 2)
        tx = ((x1 - x) / vx) if vx > 0 else ((x0 - x) / vx) if vx < 0 else 1e9
        ty = ((2 - y) / vy) if vy > 0 else ((0 - y) / vy) if vy < 0 else 1e9
        t = min(tx, ty)
        if side == 0:
            tL += t
        else:
            tR += t
        x += vx * t
        y += vy * t
        sp_ = sL if side == 0 else sR
        if ty < tx:
            sn = 2 * random.random() - 1
            cs = sqrt(1 - sn * sn)
            vy = cs * sp_ * (-1 if y > 1 else 1)
            vx = sn * sp_
            y = 2 - 1e-12 if y > 1 else 1e-12
        elif side == 0 and vx > 0:
            if vx * vx / 2 > U0:
                vx = sqrt(vx * vx - 2 * U0)
                side = 1
                x = 1 + 1e-12
            else:
                vx = -vx
                x = 1 - 1e-12
        elif side == 1 and vx < 0:
            vx = -sqrt(vx * vx + 2 * U0)
            side = 0
            x = 1 - 1e-12
        else:
            sn = 2 * random.random() - 1
            cs = sqrt(1 - sn * sn)
            vx = cs * sp_ * (1 if side == 0 else -1)
            vy = sn * sp_
            x = 1e-12 if side == 0 else 2 - 1e-12
    return tR / tL


check("標準2 2次元で動かして数えると、右と左にいる時間は等しい（向きをでたらめに変える壁）", abs(billiard2d() - 1) < 0.03)

# ───────── 標準3：面積は変わらないのに、なぜ広がるのか（z = p_m t/(mL)）
def left_frac(z, n=400001):
    v = (np.arange(n) + 0.5) / n  # p を p_m で割った値（正だけでよい）
    shift = np.mod(v * z, 2.0)
    tri = np.where(shift <= 1, 1 - shift, shift - 1)
    return tri.mean()


def f_formula(z):
    kk = int(z // 2)
    y = z - 2 * kk
    dev = y * (1 - y) / 2 if y <= 1 else (y - 1) * (y - 2) / 2
    return 0.5 + dev / z


zs = (0.3, 0.5, 1.0, 1.5, 2.0, 2.7, 3.0, 4.4, 9.5)
check("標準3 左半分にいる割合の式（山形の平均）が、直接の計算と一致", all(abs(left_frac(z) - f_formula(z)) < 1e-4 for z in zs))
check("標準3 z = 1, 2, 3, … でちょうど 1/2、ずれはいつも 1/(8z) 以下", all(abs(f_formula(z) - 0.5) < 1e-12 for z in (1.0, 2.0, 3.0, 7.0)) and all(abs(f_formula(z) - 0.5) <= 1 / (8 * z) + 1e-12 for z in np.linspace(0.01, 30, 5000)))
check("標準3 z ≤ 1 では 1 − z/2（z=0.5 で 0.75）、z=1.5 で 0.42", rel(f_formula(0.5), 0.75, 1e-9) and rel(f_formula(1.5), 0.4167, 0.001))
q = rng.uniform(0, 1, 200)
pp = np.linspace(0, 1, 200001)
occ = [np.mean(np.mod(qq - 37.0 * pp + 0.5, 2.0) <= 1.0) for qq in q]
check("標準3 しまの1周期 2mL/t のうち、埋まっているのは半分（面積は半分のまま）", abs(np.mean(occ) - 0.5) < 0.01)
check("標準3 しまの間隔が p_m の1%になるのは t = 200 L/v_m = 0.050 s（L=0.10 m、v_m=400 m/s）", rel(200 * 0.10 / 400, 0.050, 1e-9))

# ───────── 標準4：氷の中の水素
ok = sum(1 for c in itertools.product((0, 1), repeat=4) if sum(c) == 2)
check("標準4 酸素1つのまわりの16通りのうち、決まりに合うのは6通り", ok == 6)
check("標準4 2^(2N)·(6/16)^N = (3/2)^N、S = R ln(3/2) = 3.37 J/(mol·K)", rel(4 * 6 / 16, 1.5, 1e-12) and rel(R * log(1.5), 3.37, 0.002))
two = sum(1 for c in itertools.product((0, 1), repeat=4) if sum(c) == 2 and 4 - sum(c) == 2)
check("標準4 2分子を4本の結びつきでつないだ場合：正しくは6通り、見積もりは 2.25", two == 6 and rel(1.5**2, 2.25, 1e-12))
check("標準4 別の道：分子の向き 6^N × 結びつき 2N 本がそれぞれ合う割合 (1/2)^(2N) = (3/2)^N", rel(6 / 4, 1.5, 1e-12))
check("標準4 くわしい計算 1.507^N なら R ln 1.507 = 3.41 J/(mol·K)", rel(R * log(1.507), 3.41, 0.001))
check("標準4 水1分子が3通りに向く（決まりなし）なら R ln 6 = 14.9、R ln 4 = 11.5 J/(mol·K)", rel(R * log(6), 14.9, 0.002) and rel(R * log(4), 11.5, 0.003))

# ───────── 標準5：エネルギーの粒と、相空間の区画
Nq, qq = 200000, 300000
S_ex = lnC(qq + Nq - 1, Nq - 1)
S_st = (Nq + qq) * log(Nq + qq) - Nq * log(Nq) - qq * log(qq)
check("標準5 S = k[(N+q)ln(N+q) − N ln N − q ln q]", rel(S_ex, S_st, 1e-4))
check("標準5 1/T = (k/ε) ln(1+N/q)", rel(lnC(qq + Nq, Nq - 1) - S_ex, log(1 + Nq / qq), 1e-4))
y = sp.symbols("y", positive=True)
check("標準5 E/N = ε/(e^(ε/kT)−1)。高温で kT − ε/2", sp.series(1 / (sp.exp(y) - 1), y, 0, 1).removeO() == 1 / y - sp.Rational(1, 2))
check("標準5 kT = ε で q/N = 0.58（古典なら1）、kT = 0.2ε で 0.0068（古典なら0.2）", rel(1 / (math.e - 1), 0.58, 0.004) and rel(1 / (exp(5) - 1), 0.0068, 0.005))
for n in (1, 2, 3):
    qn = 100000
    check(f"標準5 粒の合計が q 以下の数 C(q+N,N) → q^N/N!（N={n}）", rel(comb(qn + n, n), qn**n / math.factorial(n), 1e-3))
om, Es = sp.symbols("omega E", positive=True)
n_ = 3
vol2n = sp.pi**n_ / sp.gamma(n_ + 1) * (2 * Es / om) ** n_
check("標準5 相空間 Ω = (2πE/hω)^N/N!。(E/ε)^N/N! と等しいのは ε = hω/2π のとき", sp.simplify(vol2n / h_**n_ - (2 * sp.pi * Es / (h_ * om)) ** n_ / sp.factorial(n_)) == 0)
check("標準5 数え上げ：粒が3個・合計2粒以下は C(5,3) = 10 通り", sum(1 for t in range(3) for _ in compositions(3, t)) == 10 == comb(5, 3))

# ───────── 標準6：ゆっくり押すと、状態数は変わらない
def slow_wall(L0=1.0, L1=0.5, u=1e-4):
    x, v, L_, = 0.0, 1.0, L0
    while L_ > L1:
        t = (L_ - x) / (v + u)  # 壁に届くまで
        L_ -= u * t
        v = v + 2 * u
        t2 = L_ / v  # 左の壁まで（右の壁はそのあいだも動く）
        L_ -= u * t2
        x = 0.0
    return v * L_


check("標準6 1次元の箱の壁を速さ u でゆっくり押すと vL（EL²、つまり Ω）が一定（u/v = 10⁻⁴）", rel(slow_wall(), 1.0, 0.002))
d_, s_, V_, T_, C1 = sp.symbols("d s V T C1", positive=True)
S66 = Nn * sp.log(V_) + (d_ * Nn / s_) * sp.log(En)
Tinv = sp.diff(S66, En)
PoverT = sp.diff(S66, V_)
check("標準6 E = (d/s)NkT、PV = NkT = (s/d)E", sp.simplify(1 / Tinv - s_ * En / (d_ * Nn)) == 0 and sp.simplify(PoverT / Tinv * V_ - s_ * En / d_) == 0)
Ead = C1 * V_ ** (-s_ / d_)
Pad = s_ / d_ * Ead / V_
check("標準6 Ω 一定 ⇒ E V^(s/d) 一定、P V^(1+s/d) 一定、T V^(s/d) 一定", sp.simplify(sp.diff(sp.log(Pad * V_ ** (1 + s_ / d_)), V_)) == 0 and sp.simplify(sp.diff(S66.subs(En, Ead), V_)) == 0)
check("標準6 (d,s) = (3,2) で 5/3、(3,1) で 4/3、(2,1) で 3/2", (1 + sp.Rational(2, 3), 1 + sp.Rational(1, 3), 1 + sp.Rational(1, 2)) == (sp.Rational(5, 3), sp.Rational(4, 3), sp.Rational(3, 2)))
check("標準6 体積を半分に：ゆっくり押すと T は 2^(2/3) = 1.59 倍、真空へ2倍に広げると T は同じで状態数は 2^N 倍", rel(2 ** (2 / 3), 1.59, 0.002))

# ───────── 標準7：番号をつけたまま、まじめに数える
for Nt in (100, 10000):
    check(f"標準7 仕切りを取る前後の比 2^N/C(N,N/2) ≈ √(πN/2)（N={Nt}）", rel(Nt * log(2) - lnC(Nt, Nt // 2), 0.5 * log(pi * Nt / 2), 0.01))
check("標準7 N = 6.0×10²³ で ΔS = 27.6 k（3.8×10⁻²² J/K）。Nk ln2 = 5.7 J/K とくらべて 0 とみなせる", rel(0.5 * log(pi * 6.0e23 / 2), 27.6, 0.002) and rel(27.6 * k, 3.8e-22, 0.01) and rel(6.0e23 * k * log(2), 5.7, 0.01))
check("標準7 C(N,N/2)·W半² = N!·(W半/(N/2)!)²（W半 は半分ずつの番号つき状態数）", comb(10, 5) * 7**2 * (math.factorial(5) ** 2) == math.factorial(10) * 7**2)
V1, V2, Nt = 2.0, 1.0, 3000
ns = np.arange(0, Nt + 1)
good = np.array([lnC(Nt, int(n)) + n * log(V1) + (Nt - n) * log(V2) for n in ns])
bad = ns * log(V1) + (Nt - ns) * log(V2)
check("標準7 穴でつなぐと：C(N,n)V1^nV2^(N−n) の最大は n/N = V1/(V1+V2) = 2/3", abs(ns[int(np.argmax(good))] / Nt - 2 / 3) < 1e-3)
check("標準7 第6節の S をそのまま足すと、最大は n = N（全部が広いほうへ。誤り）", int(np.argmax(bad)) == Nt)

# ───────── 標準8：空気から二酸化炭素を取り出す（298 K）
RT = R * 298
wmin = lambda x: RT * (log(1 / x) + (1 - x) / x * log(1 / (1 - x)))
check("標準8 RT = 2.48 kJ/mol", rel(RT, 2480, 0.002))
check("標準8 CO2 1 mol あたり：空気（x=4.2×10⁻⁴）から 21.7 kJ、排ガス（x=0.12）から 7.6 kJ（2.9倍）", rel(wmin(4.2e-4), 21.7e3, 0.003) and rel(wmin(0.12), 7.6e3, 0.004) and rel(wmin(4.2e-4) / wmin(0.12), 2.9, 0.02))
check("標準8 x ≪ 1 では RT[ln(1/x)+1]", rel(RT * (log(1 / 4.2e-4) + 1), wmin(4.2e-4), 1e-3))
check("標準8 1 t（2.27×10⁴ mol）なら 4.9×10⁸ J と 1.7×10⁸ J", rel(1000 / 0.044, 2.27e4, 0.002) and rel(1000 / 0.044 * wmin(4.2e-4), 4.9e8, 0.01) and rel(1000 / 0.044 * wmin(0.12), 1.7e8, 0.02))
check("標準8 炭素を燃やして出る 394 kJ/mol の 5.5% と 1.9%", rel(wmin(4.2e-4) / 394e3, 0.055, 0.01) and rel(wmin(0.12) / 394e3, 0.019, 0.02))
check("標準8 ln の値：ln(1/4.2×10⁻⁴)=7.78、ln(1/0.12)=2.12、ln(1/0.88)=0.128", rel(log(1 / 4.2e-4), 7.78, 0.001) and rel(log(1 / 0.12), 2.12, 0.001) and rel(log(1 / 0.88), 0.128, 0.002))

# ───────── 標準9：すき間へ移った原子（すき間の数 N' = 4N、ε/k = 1.2×10⁴ K）
Nl, Nh = 10**7, 4 * 10**7
nn = 90800
lhs = (lnC(Nl, nn + 1) + lnC(Nh, nn + 1)) - (lnC(Nl, nn) + lnC(Nh, nn))
check("標準9 1/T = (k/ε) ln[(N−n)(N'−n)/n²]", rel(lhs, log((Nl - nn) * (Nh - nn) / nn**2), 1e-3))
nx = lambda T: 2 * exp(-1.2e4 / (2 * T))
check("標準9 n/N ≈ 2e^(−ε/2kT)：600 K で 9.1×10⁻⁵、1200 K で 1.3×10⁻²", rel(nx(600), 9.1e-5, 0.005) and rel(nx(1200), 1.35e-2, 0.005))
xe = brentq(lambda x: x * x / ((1 - x) * (4 - x)) - exp(-10), 1e-6, 0.5)
check("標準9 n ≪ N の近似は 1200 K でも 1% 以内", rel(xe, nx(1200), 0.01))
check("標準9 誤って e^(−ε/kT) とすると 600 K で 2.1×10⁻⁹（4万倍以上ちがう）", rel(exp(-20), 2.1e-9, 0.02) and nx(600) / exp(-20) > 4e4)
check("標準9 2点の比から ε/2k = ln(148)/(1/600−1/1200) = 6.0×10³ K", rel(log(nx(1200) / nx(600)) / (1 / 600 - 1 / 1200), 6.0e3, 1e-6) and rel(exp(5), 148, 0.003))
check("標準9 ε/2k = 6000 K の 2 倍が ε/k", 2 * 6000 == 12000)

# ───────── 標準10：準位の差がちがう2つの組
Nz = 30000
q_ = 11 * Nz // 15
best_n2 = max(range(q_ // 2 + 1), key=lambda n2: lnC(Nz, q_ - 2 * n2) + lnC(Nz, n2))
n1_ = q_ - 2 * best_n2
check("標準10 数え上げの最大（N=3×10⁴、n1+2n2 = 11N/15）は n1/N = 1/3、n2/N = 1/5", rel(n1_ / Nz, 1 / 3, 1e-3) and rel(best_n2 / Nz, 1 / 5, 1e-3))
check("標準10 (n1/(N−n1))² = n2/(N−n2)：(1/2)² = 1/4", rel((1 / 3 / (2 / 3)) ** 2, (1 / 5) / (4 / 5), 1e-12) and rel(1 / 3 + 2 / 5, 11 / 15, 1e-12))
check("標準10 はじめの甲の温度 −0.99 ε/k、終わりの温度 1/ln2 = 1.44 ε/k", rel(T2(11 / 15), -0.99, 0.003) and rel(T2(1 / 3), 1.44, 0.002) and rel(2 / log(4), 1.44, 0.002))
check("標準10 ΔS = [s(1/3)+s(1/5)−s(11/15)]Nk = 0.557 Nk（0.637、0.500、0.580）", rel(s(1 / 3) + s(0.2) - s(11 / 15), 0.557, 0.001) and rel(s(1 / 3), 0.637, 0.001) and rel(s(0.2), 0.500, 0.002) and rel(s(11 / 15), 0.580, 0.001))
eu = lambda u: u / (1 + u) + 2 * u * u / (1 + u * u)
check("標準10 u = e^(−ε/kT) = 1 で全体のエネルギーは 1.5 Nε。甲だけなら最大 Nε なので u < 1（T > 0）", rel(eu(1), 1.5, 1e-12) and all(eu(a_) < eu(a_ + 0.01) for a_ in np.arange(0, 3, 0.01)))
check("標準10 1個あたり 甲 0.33ε・乙 0.40ε（u=0.5）、甲 0.091ε・乙 0.020ε（u=0.1）", rel(1 / 3, 0.33, 0.02) and rel(2 / 5, 0.40, 1e-9) and rel(0.1 / 1.1, 0.091, 0.002) and rel(0.02 / 1.01, 0.020, 0.011))

# ───────── 発展1：水銀の蒸気から、プランク定数を読む
Tm, mHg, P, SL, Lv = 298.15, 200.6 * u_, 0.26, 75.9, 61.4e3
Sg = SL + Lv / Tm
hh = sqrt(2 * pi * mHg * k * Tm) * (k * Tm / P) ** (1 / 3) * exp(5 / 6 - Sg / (3 * R))
check("発展1 m = 3.33×10⁻²⁵ kg、S_気 = 75.9 + 205.9 = 281.8 J/(mol·K)", rel(mHg, 3.33e-25, 0.002) and rel(Lv / Tm, 205.9, 0.001) and rel(Sg, 281.8, 0.001))
check("発展1 h = 6.6×10⁻³⁴ J·s（計算値 6.64×10⁻³⁴、定数表の値との差 0.2%）", rel(hh, 6.64e-34, 0.001) and rel(hh, 6.626e-34, 0.004))
vv = k * Tm / P
S_ST = R * (log(vv * (2 * pi * mHg * k * Tm / h**2) ** 1.5) + 2.5)
check("発展1 逆向き：h の値からサッカー-テトロードの式で S_気 = 281.9 J/(mol·K)", rel(S_ST, 281.9, 0.001))
e1, e2, e3 = 0.12 / R, 40 / (R * Tm), 0.02
tot = sqrt(e1**2 + e2**2 + e3**2) / 3
check("発展1 ばらつき：S に ±0.12、L に ±40 J/mol、P に ±2% → h に ±1.0%（分は 0.5%、0.5%、0.7%）", rel(tot, 0.0098, 0.02) and rel(e1 / 3, 0.0048, 0.02) and rel(e2 / 3, 0.0054, 0.02) and rel(e3 / 3, 0.0067, 0.01))
Lh = sp.symbols("Lh")
check("発展1 番号つき（÷N! なし）で数えると h の見かけの値は (N/e)^(1/3) 倍：1 mol で 6.1×10⁷ 倍、2 mol ではさらに 1.26 倍", rel((NA / math.e) ** (1 / 3), 6.05e7, 0.002) and rel(2 ** (1 / 3), 1.26, 0.001))
check("発展1 固体に原子1つあたり2通りの並びが残っていたら、h の見かけの値は 2^(1/3) = 1.26 倍", rel(exp(R * log(2) / (3 * R)), 1.26, 0.001))

# ───────── 発展2：太さのある粒の1次元の気体
Nr, Lr, ar = 3, 1.0, 0.1
qs = np.sort(rng.uniform(0, Lr - ar, size=(400000, Nr)), axis=1)  # 左端の座標（並べかえて順番をつける）
okr = np.all(np.diff(qs, axis=1) >= ar, axis=1)
frac = okr.mean() * (Lr - ar) ** Nr / math.factorial(Nr)
check("発展2 並ぶ順が決まった N 個の置き場所の体積 = (L−Na)^N/N!（N=3 を抜き取りで）", rel(frac, (Lr - Nr * ar) ** Nr / math.factorial(Nr), 0.01))
ell, me, hs = sp.symbols("ell m h", positive=True)
Sr = Nn * sp.log(ell / Nn) + Nn / 2 * sp.log(4 * sp.pi * me * En / (Nn * hs**2)) + sp.Rational(3, 2) * Nn
S_raw = Nn * sp.log(ell) - (Nn * sp.log(Nn) - Nn) + Nn / 2 * sp.log(2 * sp.pi * me * En) - Nn * sp.log(hs) - (Nn / 2 * sp.log(Nn / 2) - Nn / 2)
check("発展2 S = Nk[ln((L−Na)/N) + (1/2)ln(4πmE/(Nh²)) + 3/2]", sp.simplify(sp.expand_log(Sr - S_raw, force=True)) == 0)
check("発展2 1/T = Nk/(2E)、P/T = Nk/(L−Na)", sp.simplify(sp.diff(Sr, En) - Nn / (2 * En)) == 0 and sp.simplify(sp.diff(Sr, ell) - Nn / ell) == 0)
gaps = np.diff(qs[okr], axis=1)[:, 0] - ar
g0 = 0.15
check("発展2 決まった1つのすき間が g 以上の確率 (1 − g/(L−Na))^N（抜き取り、N=3）", rel(np.mean(gaps >= g0), (1 - g0 / 0.7) ** 3, 0.01))
check("発展2 N が大きいと e^(−g/ḡ) = e^(−Pg/kT)、L = 2Na ではすき間の平均が a、a/2 より小さい確率 0.39", rel((1 - 0.5 / 1e6) ** 1e6, exp(-0.5), 1e-5) and rel(1 - exp(-0.5), 0.39, 0.01))
check("発展2 L = 2Na → 1.5Na のゆっくりした断熱圧縮で T は4倍、P は8倍。点の気体なら 1.78倍、2.37倍", rel((1 / 0.5) ** 2, 4, 1e-12) and rel((1 / 0.5) ** 3, 8, 1e-12) and rel((2 / 1.5) ** 2, 1.78, 0.002) and rel((2 / 1.5) ** 3, 2.37, 0.001))
check("発展2 L = 2Na の圧力は、同じ密度の点の気体の2倍", rel(2 / (2 - 1), 2, 1e-12))

# ───────── 発展3：気体を片側に集める機械
check("発展3 N=100、装置の広がりが同じ（Φ1=Φ0）なら成功の割合は 2^(−100) = 7.9×10⁻³¹ 以下", rel(2.0**-100, 7.9e-31, 0.002))
check("発展3 半分の割合で成功するには Φ1/Φ0 ≥ 2^99 = 6.3×10²⁹、装置のエントロピーは 99 k ln2 = 9.5×10⁻²² J/K 以上増える", rel(2.0**99, 6.3e29, 0.01) and rel(99 * k * log(2), 9.5e-22, 0.01))
# 有限の状態での写し：1対1の写しでは、成功した点の数は行き先の数をこえない
nstate = 2**8 * 4
perm = rng.permutation(nstate * 2)
start = np.arange(nstate)  # 気体 2^8 通り × 装置 4 通り（用意した状態）
target = set(range(4 * 1))  # 気体が全部左（1通り）× 装置 4 通り
succ = sum(1 for z in perm[start] if z in target)
check("発展3 1対1の写しなら、成功の割合 ≤ 2^(−N) Φ1/Φ0（小さな例）", succ / nstate <= 4 / nstate + 1e-15 and rel(4 / nstate, 2.0**-8, 1e-12))
check("発展3 1個の分子の機関：仕事 kT ln2 = 2.9×10⁻²¹ J（300 K）、装置をもとにもどすのに捨てる熱も kT ln2 以上", rel(k * 300 * log(2), 2.87e-21, 0.002))
check("発展3 V/2 → V の等温膨張の仕事 ∫kT dV/V = kT ln2", rel(quad(lambda v: 1 / v, 0.5, 1)[0], log(2), 1e-12))

# ───────── 発展4：負の温度から仕事を取り出す（x0 = 0.90）
check("発展4 熱源なしでは x = 0.10 まで、W = 0.80 Nε。ε/k = 2.0 K の 1 mol で 13.3 J", rel(s(0.9), s(0.1), 1e-12) and rel(0.8 * R * 2.0, 13.3, 0.002))
xT = lambda t: 1 / (exp(1 / t) + 1)
Wm = lambda t: 0.9 - xT(t) + t * (s(xT(t)) - s(0.9))
check("発展4 s(0.90) = 0.325、kT = ε で x = 0.269、s = 0.582", rel(s(0.9), 0.325, 0.001) and rel(xT(1), 0.269, 0.001) and rel(s(xT(1)), 0.582, 0.001))
check("発展4 kT = ε の熱源があると W = 0.888 Nε。エネルギーの減りは 0.631 Nε、残り 0.257 Nε は熱源からもらう熱", rel(Wm(1), 0.888, 0.001) and rel(0.9 - xT(1), 0.631, 0.001) and rel(s(xT(1)) - s(0.9), 0.257, 0.002))
mn = minimize_scalar(Wm, bounds=(0.05, 3), method="bounded")
check("発展4 W(T) は kT = ε/ln9 = 0.455ε で最小の 0.80 Nε（熱のやりとりが0）、kT → 0 で 0.90 Nε", rel(mn.x, 1 / log(9), 1e-3) and rel(mn.fun, 0.80, 1e-6) and rel(1 / log(9), 0.455, 0.001) and rel(Wm(0.02), 0.9 - 0.02 * s(0.9), 1e-6))
xT1 = xT(1.0)
E_line = xT1 + 1.0 * (s(0.9) - s(xT1))  # 接線 S = S_T + (E − E_T)/T が S = S0 になる E
check("発展4 W は、点 (E0, S0) から、傾き 1/T の接線までの横の距離", rel(0.9 - E_line, Wm(1.0), 1e-9))
Th, Tc = -1.0, 0.50
eta = 1 - Tc / Th
check("発展4 T_h = −1.0 K、T_c = +0.50 K：1.0 J もらうごとに W = 1.5 J、低温側からも 0.5 J もらう。エントロピーの和は0", rel(eta, 1.5, 1e-12) and rel(eta - 1.0, 0.5, 1e-12) and abs(-1.0 / Th - 0.5 / Tc) < 1e-12)

check("発展4 x_h = 0.90 の負の温度の熱源だけで回すサイクル：1回に W = Q = 0.80 Mε、熱源のエントロピーは 0.80 ln9 Mk = 1.76 Mk 増える", rel(0.8 * log(9), 1.76, 0.002))

# ───────── 発展5：動きがそろうまで
m = rng.uniform(1, 3, 5)
p = rng.normal(size=(5, 3))
Mtot = m.sum()
Ptot = p.sum(axis=0)
pr = p - np.outer(m / Mtot, Ptot)
check("発展5 Σp²/2m = P²/2M + Σp'²/2m、Σp' = 0", rel((p**2 / (2 * m[:, None])).sum(), (Ptot**2).sum() / (2 * Mtot) + (pr**2 / (2 * m[:, None])).sum(), 1e-12) and np.allclose(pr.sum(axis=0), 0))
u, M1, M2 = 2.0, 1.0, 1.0
mu = M1 * M2 / (M1 + M2)
check("発展5 1.0 kg どうし・速さの差 2.0 m/s・300 K：熱 1.0 J、ΔS = μu²/(2T) = 3.3×10⁻³ J/K、ΔS/k = 2.4×10²⁰", rel(mu * u * u / 2, 1.0, 1e-12) and rel(1 / 300, 3.3e-3, 0.02) and rel(1 / 300 / k, 2.4e20, 0.01))
# 多くの部分：P と L を決めて、まとまった動きの運動エネルギーを最小にすると、剛体の回転になる
rr = rng.normal(size=(6, 2))
mm = rng.uniform(1, 2, 6)
rr -= (mm[:, None] * rr).sum(axis=0) / mm.sum()
Ltot = 2.7
cons = (
    {"type": "eq", "fun": lambda v: (mm[:, None] * v.reshape(6, 2)).sum(axis=0)},
    {"type": "eq", "fun": lambda v: (mm * (rr[:, 0] * v.reshape(6, 2)[:, 1] - rr[:, 1] * v.reshape(6, 2)[:, 0])).sum() - Ltot},
)
sol = minimize(lambda v: 0.5 * (mm[:, None] * v.reshape(6, 2) ** 2).sum(), rng.normal(size=12), constraints=cons, method="SLSQP", options={"ftol": 1e-14, "maxiter": 500})
Irot = (mm * (rr**2).sum(axis=1)).sum()
vrigid = Ltot / Irot * np.stack([-rr[:, 1], rr[:, 0]], axis=1)
check("発展5 全体の P=0 と L を決めると、エントロピー最大は v_i = ω×r_i、ω = L/I（6つの部分で数値的に）", np.allclose(sol.x.reshape(6, 2), vrigid, atol=1e-4))
check("発展5 I = 0.010 kg·m² の円板2枚、40 rad/s と 0 → 20 rad/s、熱 4.0 J、300 K で ΔS = 0.013 J/K", rel((0.01 * 40) / 0.02, 20, 1e-12) and rel(0.5 * 0.01 * 1600 - 0.5 * 0.02 * 400, 4.0, 1e-12) and rel(4 / 300, 0.013, 0.03))

# ───────── 総合1：励起した原子の気体（ε/k = 500 K、はじめ 290 K・x = 0.90、1.0 mol）
def S_ST_(N, V, T):  # k を単位、(2πmk/h²)^(3/2) = 1 とした式
    return N * (log(V / N * T**1.5) + 2.5)


Na, x0, Va, Ta = 7.0, 0.3, 5.0e6, 3.0
check("総合1(2) S(並進) + Nk s(x) = 励起した原子の気体と、下の準位の原子の気体の S の和", rel(S_ST_(Na, Va, Ta) + Na * s(x0), S_ST_(Na * x0, Va, Ta) + S_ST_(Na * (1 - x0), Va, Ta), 1e-12))
check("総合1(1) (1/N!)·C(N,n) = 1/(n!(N−n)!)", sp.Rational(comb(9, 4), math.factorial(9)) == sp.Rational(1, math.factorial(4) * math.factorial(5)))
Nb_, Eb = 40000, 40000 * 1.7689414  # k = ε = 1、E/N = 1.5 T + x(T)、T = 1
lnP = lambda n: lnC(Nb_, n) + 1.5 * Nb_ * log(Eb - n)
nb = max(range(9000, 13000), key=lnP)
check("総合1(3) P(n) ∝ C(N,n)(E−nε)^(3N/2) の最大で ln((N−n)/n) = ε/(kT)（N=4×10⁴ の数え上げ）", rel(nb / Nb_, xT(1.0), 1e-3))
check("総合1(4) x = 0.90 の内部の温度は −500/ln9 = −228 K", rel(-500 / log(9), -228, 0.002))
Tf = brentq(lambda t: 1.5 * t + 500 * xT(t / 500) - 1.5 * 290 - 450, 300, 900)
check("総合1(5) 終わりの温度 500 K、x = 0.269", rel(Tf, 500, 0.002) and rel(xT(Tf / 500), 0.269, 0.002))
check("総合1(5) はじめ (3/2)·290 + 0.90·500 = 885 K、終わり 750 + 134 = 884 K（k で割ったエネルギー）", rel(1.5 * 290 + 450, 885, 1e-9) and rel(750 + 500 * xT(1), 884.5, 1e-4))
dSf = 1.5 * log(500 / 290) + s(xT(1)) - s(0.9)
check("総合1(6) 圧力は 1.72 倍、ΔS = 1.07 R = 8.9 J/K（並進 0.82 R、中の状態 0.26 R）", rel(500 / 290, 1.72, 0.003) and rel(dSf, 1.07, 0.005) and rel(dSf * R, 8.9, 0.005) and rel(1.5 * log(500 / 290), 0.82, 0.005) and rel(s(xT(1)) - s(0.9), 0.257, 0.002))
ratio = 2**1.5 * exp(s(xT(1)) - s(xT(0.5)))
check("総合1(7) ゆっくり断熱膨張して 250 K にするには体積 3.51 倍（中の状態がなければ 2.83 倍）、250 K で x = 0.119、s = 0.365", rel(ratio, 3.51, 0.002) and rel(2**1.5, 2.83, 0.001) and rel(xT(0.5), 0.119, 0.003) and rel(s(xT(0.5)), 0.365, 0.002))
check("総合1(7) 真空へ2倍に広げると温度も x も同じで、ΔS = R ln2 = 5.76 J/K", rel(R * log(2), 5.76, 0.001))
Tfast = 500 * ratio ** (-2 / 3)
check("総合1(8) x が追いつかないほど速く（並進だけ断熱で）3.51 倍にすると、並進の温度は 216 K、中の温度は 500 K のまま", rel(Tfast, 216, 0.003))
Teq = brentq(lambda t: 1.5 * t + 500 * xT(t / 500) - 1.5 * Tfast - 500 * xT(1), 150, 500)
dS8 = 1.5 * log(Teq / Tfast) + s(xT(Teq / 500)) - s(xT(1))
check("総合1(8) そのあとつり合うと 263 K（ゆっくりの 250 K より高い）、x = 0.130、ΔS = 0.095 R = 0.79 J/K > 0", rel(Teq, 263, 0.002) and rel(xT(Teq / 500), 0.130, 0.004) and rel(dS8, 0.095, 0.01) and rel(dS8 * R, 0.79, 0.01))
check("総合1(8) k で割ったエネルギー：1.5×216 + 134 = 459 K、1.5×263 + 65 = 459 K", rel(1.5 * Tfast + 500 * xT(1), 459, 0.001) and rel(1.5 * 263 + 500 * 0.130, 459, 0.002))

# ───────── 問題文で与える値、注意に書いた値
check("与える値 ln52 = 3.95、(1/2)ln(104π) = 2.89、ln2 = 0.693、ln3 = 1.10、ln10 = 2.30、ln9 = 2.20", rel(log(52), 3.95, 0.001) and rel(0.5 * log(104 * pi), 2.89, 0.002) and rel(log(2), 0.693, 0.001) and rel(log(3), 1.10, 0.002) and rel(log(10), 2.30, 0.002) and rel(log(9), 2.20, 0.002))
check("与える値 e^(−5) = 6.7×10⁻³、e^(−10) = 4.5×10⁻⁵、e^(−10.47) = 2.84×10⁻⁵、(1.58×10⁻²⁰)^(1/3) = 2.51×10⁻⁷", rel(exp(-5), 6.7e-3, 0.01) and rel(exp(-10), 4.5e-5, 0.01) and rel(exp(-10.47), 2.84e-5, 0.002) and rel(1.58e-20 ** (1 / 3), 2.51e-7, 0.001) and rel(k * 298.15 / 0.26, 1.58e-20, 0.003) and rel(5 / 6 - Sg / (3 * R), -10.47, 0.001))
check("与える値 s(0.80)=0.500、s(0.55)=0.688、s(0.30)=0.611、s(0.130)=0.386", rel(s(0.8), 0.500, 0.002) and rel(s(0.55), 0.688, 0.001) and rel(s(0.3), 0.611, 0.001) and rel(s(0.13), 0.386, 0.002))
check("標準8 大量の空気から少しだけ取り出すなら RT ln(1/x) = 19.3 kJ/mol", rel(RT * log(1 / 4.2e-4), 19.3e3, 0.003))
check("総合1(5) 1個あたり 1.5×290 = 435 K、0.90×500 = 450 K", 1.5 * 290 == 435 and rel(0.9 * 500, 450, 1e-12))
check("基本5 S の式の3つの部分がつながる（E=100, 200）", rel(log(2), log((100 + 100) / 100), 1e-12) and rel(1 + 0, (100 + 200 / 2) / 200, 1e-12))

# ───────── 読み物 r35.md の数
check("読み物 第1章 4個で16通り、2対2が6通り（6/16 = 38%）、100個で全部左 7.9×10⁻³¹", rel(6 / 16, 0.375, 1e-9) and rel(2.0**-100, 7.9e-31, 0.002))
check("読み物 第1章 100個なら 40〜60個に入るのは 96%、1000個なら 400〜600個はほぼ100%", rel(sum(comb(100, j) for j in range(40, 61)) / 2**100, 0.96, 0.01) and sum(comb(1000, j) for j in range(400, 601)) / 2**1000 > 0.999999)
check("読み物 第1章 1 cm³ の空気（2.5×10¹⁹ 個）の相対的な幅 1×10⁻¹⁰", rel(1 / (2 * sqrt(2.5e19)), 1e-10, 0.01))
check("読み物 第1章 1万個なら左の割合が 49〜51% に入るのは約95%", rel(sum(exp(lnC(10000, j) - 10000 * log(2)) for j in range(4900, 5101)), 0.955, 0.005))
check("読み物 第2章 1つの向きに動くアルゴン原子（1 cm、2.0×10⁻²¹ J）で約5億通り", rel(2 * 1e-2 * sqrt(2 * 6.6e-26 * 2.0e-21) / 6.63e-34, 4.9e8, 0.01))
check("読み物 第2章 気体の状態数 V^N E^(3N/2)：10個で E を2倍にすると 2^15 = 3.3万倍", rel(2.0**15, 3.3e4, 0.01))
check("読み物 第3章 1 mol が2倍に広がると状態数は 10^(1.8×10²³) 倍、エントロピーは 5.8 J/K", rel(NA * math.log10(2), 1.8e23, 0.01) and rel(R * log(2), 5.8, 0.01))
c2 = lambda q: comb(q + 2, 2)
check("読み物 第4章 3個ずつの集まり：6粒と1粒（28×3=84）→ 5粒と2粒（21×6=126）→ 4粒と3粒（15×10=150）で最大", (c2(6) * c2(1), c2(5) * c2(2), c2(4) * c2(3)) == (84, 126, 150) and max(c2(j) * c2(7 - j) for j in range(8)) == 150)
check("読み物 図4.1 0〜7粒の並び方の数 36, 84, 126, 150, 150, 126, 84, 36（合計 C(12,5) = 792）", [c2(j) * c2(7 - j) for j in range(8)] == [36, 84, 126, 150, 150, 126, 84, 36] and comb(12, 5) == 792)
check("読み物 第4章 1粒もらったときの増え方：1粒の側は 3→6（2倍）、6粒の側は 28→36（1.3倍）", c2(1) == 3 and c2(2) == 6 and c2(6) == 28 and c2(7) == 36 and rel(36 / 28, 1.29, 0.01))
check("読み物 第5章 皮の厚さが半径の10%：3次元で27%、30次元で96%、300次元でほぼ全部", rel(1 - 0.9**3, 0.27, 0.01) and rel(1 - 0.9**30, 0.96, 0.01) and 1 - 0.9**300 > 0.9999999)
check("読み物 第5章 10区画に2個：番号つき100、÷2 で 50、直接数えると 45（同じ区画なし）から 55（あり）", comb(10, 2) == 45 and comb(11, 2) == 55)
check("読み物 第5章 1 mol の仕切り：Nk ln2 = 5.8 J/K の食いちがい。アルゴンのエントロピー 154.8 J/(mol·K)", rel(R * (log(cells(6.634e-26, 298, k * 298 / 1e5)) + 2.5), 154.8, 0.002))
check("読み物 第6章 4個の要素：1, 4, 6, 4, 1。kT = ε で上にいる割合 27%、いくら熱くしても 50% どまり", [comb(4, j) for j in range(5)] == [1, 4, 6, 4, 1] and rel(xT(1), 0.27, 0.01) and rel(xT(1e6), 0.5, 1e-5))

check("読み物 第6章 12% をひっくり返すと 88%。kT = ε/2 と −ε/2", rel(xT(0.5), 0.12, 0.01) and rel(1 - xT(0.5), 0.88, 0.002) and rel(T2(1 - xT(0.5)), -0.5, 1e-9))
check("読み物 5節 100個を毎秒 10¹² 回、4×10¹⁷ s のぞくと 0.3 回", rel(4e29 * 2.0**-100, 0.3, 0.06))

print("----", "NG", ng, "件")
sys.exit(1 if ng else 0)
