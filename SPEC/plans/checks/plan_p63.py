"""問題集 第63巻（/tmp/plans/p63.md）と読み物 第63巻（/tmp/plans/r63.md）の目次案に書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。なるべく、ねらいの道すじとは別の方法
（乱数、行列の固有値、実際に時間を進める計算、すべての場合を数える、少ないけたの十進計算）で確かめる。"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal, getcontext
from fractions import Fraction as F

import numpy as np
import sympy as sp
from scipy.integrate import quad
from scipy.optimize import brentq, minimize_scalar
from scipy.special import ellipk

pi = math.pi
ln = math.log
rng = np.random.default_rng(63)
ng = 0


def check(name, cond):
    global ng
    ok = bool(cond)
    print(("OK " if ok else "NG ") + name)
    if not ok:
        ng += 1


def near(a, b, rel=5e-3):
    return abs(a - b) <= rel * max(abs(b), 1e-300)


def rd(a, b, nd):
    """a を小数第 nd 位まで丸めると b になる"""
    return abs(a - b) <= 0.5 * 10 ** (-nd) + 1e-12


# ───────── 基本1　天びんを左右で入れかえる ─────────
Lr = np.array([50.31, 50.29, 50.32, 50.28])
Rr = np.array([49.91, 49.89, 49.92, 49.88])
M1, M2 = Lr.mean(), Rr.mean()
s1, s2 = Lr.std(ddof=1), Rr.std(ddof=1)
u1 = s1 / 2
check("基本1 平均 50.30 と 49.90、s=0.018、平均の不確かさ 0.009",
      near(M1, 50.30, 1e-9) and near(M2, 49.90, 1e-9) and rd(s1, 0.018, 3) and rd(s2, 0.018, 3) and rd(u1, 0.009, 3))
check("基本1 差 0.40 は差の不確かさ 0.013 の約31倍", rd(math.sqrt(2) * u1, 0.013, 3) and round(0.40 / (math.sqrt(2) * u1)) == 31)
m, al, be = sp.symbols("m a b", positive=True)
check("基本1 M1=ma/b、M2=mb/a から m=√(M1M2)、a/b=√(M1/M2)",
      sp.simplify(sp.sqrt((m * al / be) * (m * be / al)) - m) == 0 and sp.simplify(sp.sqrt((m * al / be) / (m * be / al)) - al / be) == 0)
mg = math.sqrt(M1 * M2)
check("基本1 √(M1M2)=50.0996、ふつうの平均との差 0.0004、u(m)=u/√2=0.006、a/b=1.0040±0.0001",
      rd(mg, 50.0996, 4) and rd((M1 + M2) / 2 - mg, 0.0004, 4) and rd(u1 / math.sqrt(2), 0.006, 3)
      and rd(math.sqrt(M1 / M2), 1.0040, 4) and rd(math.sqrt(M1 / M2) * u1 / math.sqrt(2) / 50.1, 0.0001, 4))
check("基本1 片側だけ400回なら u=0.0009 g、それでも 0.20 g ずれる（約220倍）",
      rd(s1 / 20, 0.0009, 4) and rd(M1 - mg, 0.20, 2) and 210 < 0.20 / (s1 / 20) < 230)

# ───────── 基本2　±1% の抵抗を10本つなぐ ─────────
u0 = 1 / math.sqrt(3)
check("基本2 1本の u=0.58 Ω（0.58%）、直列10本 1.8 Ω（0.18%）", rd(u0, 0.58, 2) and rd(math.sqrt(10) * u0, 1.8, 1) and rd(math.sqrt(10) * u0 / 10, 0.18, 2))
x = 100 * (1 + rng.uniform(-0.01, 0.01, (200000, 10)))
ser, par = x.sum(1), 1 / (1 / x).sum(1)
check("基本2 乱数：直列も並列も相対 0.18%（並列は 10 Ω で 0.018 Ω）",
      near(ser.std() / 1000, 0.0018257, 0.01) and near(par.std() / 10, 0.0018257, 0.01) and rd(math.sqrt(10) * u0 / 100, 0.018, 3))
check("基本2 感度 ∂R/∂Ri=(R/Ri)²=1/100", F(1, 10) ** 2 == F(1, 100))
check("基本2 95%が ±0.37% に入る（乱数）、±1% は不確かさの約5.5倍",
      0.945 < np.mean(abs(ser / 1000 - 1) < 2 * 0.0018257) < 0.965 and rd(2 * 0.18257, 0.37, 2) and rd(1 / 0.18257, 5.5, 1))

# ───────── 基本3　曲がった両対数のグラフ ─────────
d = np.array([2, 4, 6, 10, 18.0])
nn = np.array([900, 400, 225, 100, 36.0])
check("基本3 n=14400/(d+2)²、1/√n=(d+2)/120", np.allclose(14400 / (d + 2) ** 2, nn) and np.allclose(1 / np.sqrt(nn), (d + 2) / 120))
sl = -np.diff(np.log(nn)) / np.diff(np.log(d))
check("基本3 となりどうしの傾き −1.17, −1.42, −1.59, −1.74", all(rd(a, b, 2) for a, b in zip(sl, [1.17, 1.42, 1.59, 1.74])))
D_, d0 = sp.symbols("d d0", positive=True)
check("基本3 両対数の傾き −2d/(d+d0)、d=2 で −1、d=18 で −1.8",
      sp.simplify(D_ * sp.diff(sp.log((D_ + d0) ** -2), D_) + 2 * D_ / (D_ + d0)) == 0 and 2 * 2 / 4 == 1 and 2 * 18 / 20 == 1.8)
check("基本3 直線の値は 1/30,1/20,1/15,1/10,1/6、切片 1/60、傾き 1/120", [F(int(k) + 2, 120) for k in d] == [F(1, 30), F(1, 20), F(1, 15), F(1, 10), F(1, 6)] and F(1, 60) / F(1, 120) == 2)

check("基本3 両はしの2点からのべきは −1.5", rd(ln(900 / 36) / ln(18 / 2), 1.5, 1))

# ───────── 基本4　悪い測定を混ぜる ─────────
v = lambda p, c=2.0: p * p + (1 - p) ** 2 * c * c
check("基本4 p=4/5 で u²=4/5（u=0.89）、p=1/2 で u=1.12", near(minimize_scalar(v).x, 0.8, 1e-6) and rd(math.sqrt(v(.8)), 0.89, 2) and rd(math.sqrt(v(.5)), 1.12, 2))
check("基本4 ふつうの平均が y1 だけより悪くなるのは c>√3", v(.5, math.sqrt(3) + 1e-6) > 1 > v(.5, math.sqrt(3) - 1e-6))
check("基本4 重みの比を 2:1、8:1 とまちがえても u=0.94、0.92", rd(math.sqrt(v(2 / 3)), 0.94, 2) and rd(math.sqrt(v(8 / 9)), 0.92, 2))
check("基本4 正しい重みなら u²=c²/(1+c²)<1", all(near(minimize_scalar(lambda p: v(p, c)).fun, c * c / (1 + c * c), 1e-6) for c in (0.5, 2, 5)))

# ───────── 基本5　分散が0になる計算機 ─────────
getcontext().prec = 6
getcontext().rounding = ROUND_HALF_UP


def s2_6(xs):
    sx = Decimal(0)
    sq = Decimal(0)
    for q in xs:
        sx += Decimal(q)
        sq += Decimal(q) * Decimal(q)
    mean = sx / 3
    return (sq - 3 * (mean * mean)) / 2


check("基本5 6けたの計算：1001,1002,1003 で s²=5（正しくは1）、1002,1003,1004 で 0", s2_6([1001, 1002, 1003]) == 5 and s2_6([1002, 1003, 1004]) == 0)
check("基本5 1000 を引いてからなら、どちらも s²=1", s2_6([1, 2, 3]) == 1 and s2_6([2, 3, 4]) == 1)
check("基本5 途中の値 3.01201e6 と 3.01200e6、3.01803e6 どうし、s=2.2", rd(math.sqrt(5), 2.2, 1)
      and Decimal(1001) * 1001 + Decimal(1002) * 1002 + Decimal(1003) * 1003 == Decimal("3.01201E6"))
check("基本5 倍精度：1.8e9 の2乗のあたりの数の間隔は 512", np.spacing(1.8e9 ** 2) == 512)
ts = 1.8e9 + np.array([0, 0.001, 0.002, 0.003])
bad = np.sum(ts * ts) - 4 * ts.mean() ** 2
check("基本5 時刻 1.8e9 s のミリ秒のばらつきは、2乗の差では0か512の倍数になる。引いてからなら出る", bad % 512 == 0 and near((ts - ts[0]).var(ddof=1), 5e-6 / 3, 0.01))

check("基本5 失うけた数 2log10(x̄/s)：1002 と 1 で約6、1.8e9 s と 1.3 ms で約24（倍精度の16より多い）", rd(2 * math.log10(1002), 6, 0) and rd(2 * math.log10(1.8e9 / 1.29e-3), 24, 0))

# ───────── 基本6　まん中の長方形と台形 ─────────
f6 = lambda z: 1 / F(z) ** 2
T1 = (f6(1) + f6(2)) / 2
Md1 = f6(F(3, 2))
T2 = f6(1) / 4 + f6(F(3, 2)) / 2 + f6(2) / 4
check("基本6 T1=5/8、M1=4/9、正しい値 1/2、ずれ +1/8 と −1/18", T1 == F(5, 8) and Md1 == F(4, 9) and T1 - F(1, 2) == F(1, 8) and Md1 - F(1, 2) == -F(1, 18))
check("基本6 (T1+2M1)/3=109/216≈0.5046、シンプソン則と同じ", (T1 + 2 * Md1) / 3 == F(109, 216) == F(1, 6) * (f6(1) + 4 * f6(F(3, 2)) + f6(2)) and rd(109 / 216, 0.5046, 4))
check("基本6 T2=(T1+M1)/2=77/144≈0.535", T2 == (T1 + Md1) / 2 == F(77, 144) and rd(77 / 144, 0.535, 3))
h, z = sp.symbols("h z")
g6 = sp.exp(z)
exact = sp.integrate(g6, (z, -h / 2, h / 2))
et = sp.series(h * (sp.exp(-h / 2) + sp.exp(h / 2)) / 2 - exact, h, 0, 5).removeO()
em = sp.series(h * 1 - exact, h, 0, 5).removeO()
check("基本6 1区間のずれ 台形 +f''h³/12、まん中 −f''h³/24", et.coeff(h, 3) == sp.Rational(1, 12) and em.coeff(h, 3) == -sp.Rational(1, 24))

# ───────── 基本7　歩幅が大きすぎると、冷めすぎる ─────────
g7 = {q: 1 - q for q in (0.5, 1, 1.5, 2, 2.5)}
check("基本7 倍率 0.5, 0, −0.5, −1, −1.5", list(g7.values()) == [0.5, 0, -0.5, -1, -1.5])
check("基本7 4歩の値：0.0625、0、0.0625、1、5.0625", [round(a ** 4, 4) for a in g7.values()] == [0.0625, 0, 0.0625, 1, 5.0625])
check("基本7 5000 s を h<2 s で 2500 段より多く、陰的 h=100 s で 50 段", 5000 / 2 == 2500 and 5000 / 100 == 50)
check("基本7 陰的な方法 t=1000 s：0.386（正しくは 0.368）、速い成分の倍率 1/101", rd(1.1 ** -10, 0.386, 3) and rd(math.exp(-1), 0.368, 3))

# ───────── 基本8　格子の拡散は、でたらめな歩み ─────────


def spread(r, n, size=41):
    u = [F(0)] * size
    c = size // 2
    u[c] = F(1)
    for _ in range(n):
        u = [F(0)] + [r * u[j - 1] + (1 - 2 * r) * u[j] + r * u[j + 1] for j in range(1, size - 1)] + [F(0)]
    return u, c


u8, c8 = spread(F(1, 3), 2)
check("基本8 r=1/3 の2段：(1,2,3,2,1)/9", [9 * u8[c8 + k] for k in (-2, -1, 0, 1, 2)] == [1, 2, 3, 2, 1])
w8, _ = spread(F(3, 4), 2)
check("基本8 r=3/4 の2段：(9,−12,22,−12,9)/16", [16 * w8[c8 + k] for k in (-2, -1, 0, 1, 2)] == [9, -12, 22, -12, 9])
mom = lambda u, c: (sum(u), sum((j - c) ** 2 * a for j, a in enumerate(u)))
check("基本8 合計は1、Σj²u=2rn（4/3 と 3）", mom(u8, c8) == (1, F(4, 3)) and mom(w8, c8) == (1, 3))
check("基本8 どの r・n でも Σj²u=2rn", all(mom(*spread(F(a, 12), n)) == (1, 2 * F(a, 12) * n) for a in (1, 3, 6, 9, 14) for n in (1, 4, 7)))

# ───────── 基本9　たわんだ形から振動数 ─────────
K3 = np.array([[2, -1, 0], [-1, 2, -1], [0, -1, 2.0]])
ray = lambda y: float(y @ K3 @ y / (y @ y))
y1 = np.linalg.solve(K3, np.ones(3))
y2 = np.linalg.solve(K3, np.array([3, 4, 3.0]))
lam = 2 - math.sqrt(2)
check("基本9 K y=(1,1,1) の解 (3,4,3)/2、次は (5,7,5)", np.allclose(y1, [1.5, 2, 1.5]) and np.allclose(y2, [5, 7, 5]))
check("基本9 レイリー商 2/3、10/17=0.5882、58/99=0.58586、正しい値 2−√2=0.58579",
      near(ray(np.ones(3)), 2 / 3, 1e-12) and near(ray(y1), 10 / 17, 1e-12) and near(ray(y2), 58 / 99, 1e-12) and rd(10 / 17, .5882, 4) and rd(58 / 99, .58586, 5) and rd(lam, .58579, 5))
check("基本9 10/17 のずれ 0.42%（角振動数で 0.21%）、形のずれ 4/3 と √2 で 6%", rd((10 / 17 / lam - 1) * 100, 0.42, 2) and rd((math.sqrt(10 / 17 / lam) - 1) * 100, 0.21, 2) and rd((1 - 4 / 3 / math.sqrt(2)) * 100, 6, 0))
rat = (58 / 99 - lam) / (10 / 17 - lam)
check("基本9 ずれは1回で約 1/34、(λ1/λ3)²=1/34", rd(1 / rat, 34, 0) and rd(((2 + math.sqrt(2)) / lam) ** 2, 34, 0))

# ───────── 基本10　くじを、ペアで引く ─────────
fbar = 2 / 3
var = 1 / 2 - 4 / 9
cov = pi / 8 - 4 / 9
check("基本10 σ_f²=1/18、共分散 π/8−4/9=−0.0517、相関係数 −0.93", near(var, 1 / 18, 1e-12) and rd(cov, -0.0517, 4) and rd(cov / var, -0.93, 2))
check("基本10 ⟨√(u(1−u))⟩=π/8", near(quad(lambda t: math.sqrt(t * (1 - t)), 0, 1)[0], pi / 8, 1e-6))
vp = (var + cov) / 2
uu = rng.random(1000000)
check("基本10 1組の平均の分散 0.0019、独立な2点なら 0.028、約15分の1（乱数でも）",
      rd(vp, 0.0019, 4) and rd(var / 2, 0.028, 3) and rd(var / 2 / vp, 15, 0) and near(((np.sqrt(uu) + np.sqrt(1 - uu)) / 2).var(), vp, 0.01))
check("基本10 標準偏差 0.001 に 約1900組（3800点）、独立なら約 5.6×10⁴ 点", rd(vp / 1e-6 / 100, 19, 0) and rd(var / 1e-6 / 1e4, 5.6, 1))
fs = np.sqrt(uu * (1 - uu))
check("基本10 √(x(1−x)) では組の2つが同じ値で、分散は独立な2点の2倍", near((((fs + np.sqrt((1 - uu) * uu)) / 2).var()) / (fs.var() / 2), 2, 1e-9))

# ───────── 基本11　動かなかった回も、数に入れる ─────────
W = [[F(3, 4), F(1, 4), 0], [F(1, 2), F(1, 4), F(1, 4)], [0, F(1, 2), F(1, 2)]]


def stat(W):
    M = sp.Matrix(W).T - sp.eye(3)
    v = M.nullspace()[0]
    return [a / sum(v) for a in v]


check("基本11 定常分布 (4,2,1)/7", stat(W) == [sp.Rational(4, 7), sp.Rational(2, 7), sp.Rational(1, 7)])
Wn = [[0, 1, 0], [F(2, 3), 0, F(1, 3)], [0, 1, 0]]
check("基本11 動いた回だけ数えると (2,3,1)/6", stat(Wn) == [sp.Rational(1, 3), sp.Rational(1, 2), sp.Rational(1, 6)])
Wb = [[F(1, 2), F(1, 2), 0], [F(1, 2), F(1, 4), F(1, 4)], [0, 1, 0]]
check("基本11 端で必ず内がわを候補にすると (4,4,1)/9", stat(Wb) == [sp.Rational(4, 9), sp.Rational(4, 9), sp.Rational(1, 9)])
check("基本11 平均エネルギー 4/7=0.57、5/6=0.83、2/3=0.67（ε 単位）", F(2 + 2, 7) == F(4, 7) and F(3 + 2, 6) == F(5, 6) and F(4 + 2, 9) == F(2, 3))

# ───────── 基本12　かけ算の筆算は、畳み込みだった ─────────
a12, b12 = [3, 2, 1], [1, 2, 3]
full = np.convolve(a12, b12)
check("基本12 (3,2,1)*(1,2,3)=(3,8,14,8,3) → 39483=123×321", list(full) == [3, 8, 14, 8, 3] and sum(int(c) * 10 ** k for k, c in enumerate(full)) == 39483 == 123 * 321)
ring = [sum((a12 + [0])[k] * (b12 + [0])[(n - k) % 4] for k in range(4)) for n in range(4)]
check("基本12 4つの輪では (6,8,14,8) → 9486、差は 3×9999", ring == [6, 8, 14, 8] and 6 + 80 + 1400 + 8000 == 9486 and 39483 - 9486 == 3 * 9999)
fft = np.fft.ifft(np.fft.fft(a12 + [0] * 5) * np.fft.fft(b12 + [0] * 5)).real
check("基本12 8つの輪なら正しい", np.allclose(fft, [3, 8, 14, 8, 3, 0, 0, 0]))
check("基本12 1000けた：10⁶ 回と 3×11264+2048=35840 回（約28分の1）、c_n は 81000 以下", 1024 * 11 == 11264 and 3 * 11264 + 2048 == 35840 and rd(1e6 / 35840, 28, 0) and 81 * 1000 == 81000)

# ───────── 標準1　ぶれのおかげで、細かく読める ─────────
N1 = 400000
for xx in (0.1, 0.27, 0.8):
    rdg = np.floor(12 + xx + rng.uniform(-.5, .5, N1) + .5)
    check(f"標準1 幅1のぶれ x={xx}：平均 x、分散 x(1−x)", abs(rdg.mean() - 12 - xx) < 0.004 and abs(rdg.var() - xx * (1 - xx)) < 0.004)
check("標準1 73回と27回 → 12.27±0.04", near((73 * 12 + 27 * 13) / 100, 12.27, 1e-9) and rd(math.sqrt(.27 * .73 / 100), 0.044, 3))


def step_mean(xx, w):
    return min(1, max(0, (xx - .5) / w + .5))


ok = all(abs(np.floor(xx + rng.uniform(-.25, .25, N1) + .5).mean() - step_mean(xx, .5)) < 0.004 for xx in (0.1, 0.3, 0.5, 0.6, 0.9))
grid = np.linspace(0, 1, 401)
check("標準1 幅1/2：平均の読みは 0 → 2x−1/2 → 1 の折れ線、ずれは最大 1/4（x=1/4、3/4）", ok and near(max(abs(step_mean(q, .5) - q) for q in grid), .25, 1e-9))
check("標準1 ぶれなしの2乗平均 1/12（0.289）、幅1のぶれは1回で 1/6。平均で得になるのは3回から",
      near(quad(lambda q: min(q, 1 - q) ** 2, 0, 1)[0], 1 / 12, 1e-6) and near(quad(lambda q: q * (1 - q), 0, 1)[0], 1 / 6, 1e-9) and F(1, 6) / 2 == F(1, 12) and F(1, 6) / 3 < F(1, 12) and rd(1 / math.sqrt(12), 0.289, 3))
check("標準1 もう一歩：幅2のぶれでも平均は x", abs(np.floor(0.3 + rng.uniform(-1, 1, N1) + .5).mean() - .3) < 0.005)

# ───────── 標準2　測る電流が、抵抗を温める ─────────
c2, v2 = 0.020, 0.040
I = np.array([1, 2, 3, 4.0])
R = np.array([100.05, 100.07, 100.19, 100.32])
o = minimize_scalar(lambda i: c2 * i * i + v2 / i, bounds=(.1, 5), method="bounded")
check("標準2 1つの電流だけなら I=1.0 mA で E=0.06 Ω", near(o.x, 1.0, 1e-3) and near(o.fun, 0.06, 1e-6))
check("標準2 (4R(I)−R(2I))/3 の不確かさ 1.34 v/I、I=2 mA で 0.027 Ω、値 99.99", rd(math.sqrt(16 + .25) / 3, 1.34, 2) and rd(math.sqrt(16.25) / 3 * v2 / 2, .027, 3) and rd((4 * 100.07 - 100.32) / 3, 99.99, 2))
w = I ** 2
X, Y = I ** 2, R - 100
S, Sx, Sxx, Sy, Sxy = w.sum(), (w * X).sum(), (w * X * X).sum(), (w * Y).sum(), (w * X * Y).sum()
Dl = S * Sxx - Sx ** 2
A, B = (S * Sxy - Sx * Sy) / Dl, (Sxx * Sy - Sx * Sxy) / Dl
check("標準2 和 S=30, Sx=354, Sxx=4890, Sy=7.16, Sxy=98.48, Δ=21384", (S, Sx, Sxx, Dl) == (30, 354, 4890, 21384) and near(Sy, 7.16, 1e-6) and near(Sxy, 98.48, 1e-6))
check("標準2 傾き 0.0196±0.0015、切片 0.007±0.019", rd(A, .0196, 4) and rd(v2 * math.sqrt(S / Dl), .0015, 4) and rd(B, .007, 3) and rd(v2 * math.sqrt(Sxx / Dl), .019, 3))
pf = np.polyfit(X, Y, 1, w=I / v2)
check("標準2 numpy の重みつき当てはめと一致", near(pf[0], A, 1e-6) and near(pf[1], B, 1e-5))
check("標準2 χ²=1.2、ν=2。4 mA だけなら 0.32 は不確かさ 0.01 の32倍", rd(((Y - A * X - B) ** 2 * w / v2 ** 2).sum(), 1.2, 1) and near(.32 / .01, 32, 1e-9))

# ───────── 標準3　動画のコマから、加速度を読む ─────────
A3, om, ux = 0.050, 10.0, 2.0e-4
check("標準3 h=10 ms で 4.9 m/s²、1 ms で約 490 m/s²", rd(math.sqrt(6) * ux / 1e-4, 4.9, 1) and rd(math.sqrt(6) * ux / 1e-6 / 10, 49, 0))
o = minimize_scalar(lambda q: A3 * om ** 4 * q * q / 12 + math.sqrt(6) * ux / q ** 2, bounds=(.01, .3), method="bounded", options={"xatol": 1e-9})
check("標準3 いちばんよい h=(12√6 u/(Aω⁴))^{1/4}=0.059 s", rd(o.x, .059, 3) and near((12 * math.sqrt(6) * ux / (A3 * om ** 4)) ** .25, o.x, 1e-4))
check("標準3 h=60 ms：打ち切り 0.15、ばらつき 0.14", rd(A3 * om ** 4 * .0036 / 12, .15, 2) and rd(math.sqrt(6) * ux / .0036, .14, 2))
a3 = (4.14 + 4.13 - 2 * 5.01) * 1e-2 / .0036
w2 = -a3 / .0501
check("標準3 差分の値 −4.86、ω²=97、直した値 −5.00", rd(a3, -4.86, 2) and rd(w2, 97, 0) and rd(a3 * (1 + w2 * .0036 / 12), -5.00, 2))
check("標準3 模型の正しい値 −5.00、差分は (sin(ωh/2)/(ωh/2))² 倍", rd(-A3 * om ** 2, -5.0, 2) and near((2 - 2 * math.cos(.6)) / .36, (math.sin(.3) / .3) ** 2, 1e-12))
sim = [(A3 * math.cos(-.6) + A3 * math.cos(.6) - 2 * A3 + e1 + e3 - 2 * e2) / .0036 for e1, e2, e3 in rng.normal(0, ux, (100000, 3))]
check("標準3 乱数：差分の加速度のばらつき 0.136", near(np.std(sim), .1361, .02))

# ───────── 標準4　上れば育つ、下りれば消える ─────────
I4 = [quad(lambda q: q ** n / (q + 3), 0, 1, epsabs=1e-14)[0] for n in range(0, 41)]
check("標準4 I_n+3I_{n−1}=1/n、I_0=ln(4/3)=0.28768", all(near(I4[n] + 3 * I4[n - 1], 1 / n, 1e-10) for n in range(1, 10)) and rd(ln(4 / 3), .28768, 5))
up = [Fraction_ for Fraction_ in [F(288, 1000)]]
for n in range(1, 6):
    up.append(F(1, n) - 3 * up[-1])
check("標準4 0.288 から上ると 0.136, 0.092, 0.057, 0.078, −0.034", all(rd(float(a), b, 3) for a, b in zip(up[1:], [.136, .092, .057, .078, -.034])))
check("標準4 正しい値 0.137, 0.089, 0.066, 0.052, 0.043", all(rd(a, b, 3) for a, b in zip(I4[1:6], [.137, .089, .066, .052, .043])))
check("標準4 はじめのずれ 0.0003 が 5段で (−3)^5=−243 倍の −0.077", rd(.288 - I4[0], .0003, 4) and near(float(up[5]) - I4[5], -243 * (.288 - I4[0]), 1e-6) and rd(float(up[5]) - I4[5], -.077, 3))
dn = {8: .032}
for n in range(8, 0, -1):
    dn[n - 1] = (1 / n - dn[n]) / 3
check("標準4 上下のはさみ 1/36≤I_8≤1/27、0.032 から下りて I_0=0.28768、I_5=0.0431", 1 / 36 < I4[8] < 1 / 27 and rd(dn[0], .28768, 5) and rd(dn[5], .0431, 4))
check("標準4 はじめのずれは 0.005 以下、8段で 6561 分の1の 10⁻⁶ 以下", max(.032 - 1 / 36, 1 / 27 - .032) < .0051 and 3 ** 8 == 6561 and .0051 / 6561 < 1e-6)
zz = ln(4 / 3)
k = 0
while abs(zz - I4[k]) < I4[k]:
    k += 1
    zz = 1 / k - 3 * zz
check(f"標準4 倍精度でも n≈31 でくずれる（実際は {k}）", 28 <= k <= 36)
nx = lambda bits: min(n for n in range(1, 200) if 2.0 ** -(bits + 2) * 3.0 ** n > 1 / (4 * n))
check(f"標準4 見積もり：倍精度で n={nx(53)}（31 ごろ）、けたを2倍にしても n={nx(106)}（65 ごろ）", nx(53) == 31 and 62 <= nx(106) <= 66)

i3 = round(1 / 3 - 3 * .092, 3)
i4 = round(.25 - 3 * i3, 3)
check("標準4 途中も3けたに丸めると I_5=−0.037", (i3, i4, round(.2 - 3 * i4, 3)) == (.057, .079, -.037))

# ───────── 標準5　歩幅が粗くても、ぴったり守られるもの ─────────
qx, qy, px, py, hh = sp.symbols("q_x q_y p_x p_y h", real=True)
V = sp.Function("V")
rr = sp.symbols("r", positive=True)
Fc = sp.symbols("k", real=True)  # 中心力 F=-k q（k=V'(r)/r は位置だけで決まる数）
P1, P2 = px - hh * Fc * qx, py - hh * Fc * qy
Q1, Q2 = qx + hh * P1, qy + hh * P2
check("標準5 先に p、次に q：q×p は変わらない（どんな中心力、どんな h でも）", sp.expand(Q1 * P2 - Q2 * P1 - (qx * py - qy * px)) == 0)
E1, E2 = qx + hh * px, qy + hh * py
check("標準5 オイラー法：q×p は 1+h²V'(r)/r 倍", sp.simplify((E1 * P2 - E2 * P1) - (qx * py - qy * px) * (1 + hh ** 2 * Fc)) == 0)
q, p = np.array([1.0, 0.0]), np.array([0.0, 1.0])
pts, Es, Ls = [q.copy()], [p @ p / 2 - 1 / np.linalg.norm(q)], [1.0]
for _ in range(2):
    p = p - .5 * q / np.linalg.norm(q) ** 3
    q = q + .5 * p
    pts.append(q.copy())
    Es.append(p @ p / 2 - 1 / np.linalg.norm(q))
    Ls.append(q[0] * p[1] - q[1] * p[0])
check("標準5 h=0.5 の2段：(0.75,0.5)、(0.244,0.829)、q×p=1 のまま", np.allclose(pts[1], [.75, .5]) and rd(pts[2][0], .244, 3) and rd(pts[2][1], .829, 3) and np.allclose(Ls, 1))
check("標準5 途中の値 r1³=0.732、p2=(−1.012, 0.659)", rd(np.linalg.norm(pts[1]) ** 3, .732, 3) and rd(p[0], -1.012, 3) and rd(p[1], .659, 3))
tri = [abs(pts[i][0] * pts[i + 1][1] - pts[i][1] * pts[i + 1][0]) / 2 for i in range(2)]
check("標準5 原点と続く2点の三角形の面積はどれも h/2×(q×p)=0.25", np.allclose(tri, .25))
check("標準5 エネルギーは −0.500 → −0.484 → −0.428 と変わる", all(rd(a, b, 3) for a, b in zip(Es, [-.5, -.484, -.428])))

# ───────── 標準6　いちばん速い歩幅、いちばん正確な歩幅 ─────────
th, r_ = sp.symbols("theta r", positive=True)
ser6 = sp.series(-sp.log(1 - 2 * r_ * (1 - sp.cos(th))) / (r_ * th ** 2) - 1, th, 0, 6).removeO()
check("標準6 減る速さの相対的なずれ θ²(r/2−1/12)+…、r=1/6 で −θ⁴/540",
      sp.simplify(ser6.coeff(th, 2) - (r_ / 2 - sp.Rational(1, 12))) == 0 and sp.simplify(ser6.coeff(th, 4).subs(r_, sp.Rational(1, 6))) == -sp.Rational(1, 540))
rate = lambda r, t: -ln(1 - 2 * r * (1 - math.cos(t))) / (r * t * t) - 1
t10 = pi / 10
check("標準6 N=10：r=1/2 で +1.7%、1/4 で +0.41%、r→0 で −0.82%、1/6 で −0.002%",
      rd(rate(.5, t10) * 100, 1.7, 1) and rd(rate(.25, t10) * 100, .41, 2) and rd(rate(1e-7, t10) * 100, -.82, 2) and rd(rate(1 / 6, t10) * 100, -.002, 3))
fac = math.sqrt(rate(.5, t10) / -rate(1 / 6, t10))
check("標準6 r=1/2 で同じ正確さにするには格子を約30倍細かく、手間は約3万倍（r=1/6 は3倍）", rd(fac, 30, 0) and 2.7e4 < fac ** 3 < 3.0e4)


def ftcs(N, r, steps):
    u = np.sin(pi * np.arange(N + 1) / N)
    for _ in range(steps):
        u[1:-1] = u[1:-1] + r * (u[2:] - 2 * u[1:-1] + u[:-2])
    return u[N // 2]


check("標準6 実際に Dt=0.1 L² まで進めて確かめる（r=1/2 は20段、1/6 は60段）",
      near(-ln(ftcs(10, .5, 20)) / (pi ** 2 * .1) - 1, rate(.5, t10), 1e-6) and abs(-ln(ftcs(10, 1 / 6, 60)) / (pi ** 2 * .1) - 1) < 2e-5)

# ───────── 標準7　谷から谷へ、なかなか移れない ─────────
a7 = sp.symbols("a", positive=True)
Mt = sp.Matrix([[1 - a7 / 2, sp.Rational(1, 2), 0], [a7 / 2, 0, a7 / 2], [0, sp.Rational(1, 2), 1 - a7 / 2]])
vecs = {1: sp.Matrix([1, a7, 1]), 1 - a7 / 2: sp.Matrix([1, 0, -1]), -a7 / 2: sp.Matrix([1, -2, 1])}
check("標準7 固有値 1、1−a/2、−a/2 と固有ベクトル (1,a,1)、(1,0,−1)、(1,−2,1)", all(sp.simplify(Mt * v - l * v) == sp.zeros(3, 1) for l, v in vecs.items()))
check("標準7 βΔ=ln100 で a=0.01、1/e まで 200 回、1% まで約920回", near(-1 / ln(.995), 200, 5e-3) and rd(ln(100) / -ln(.995), 919, 0))
check("標準7 温度を半分にすると a=10⁻⁴、2×10⁴ 回", near(-1 / ln(1 - .5e-4), 2e4, 1e-3))
check("標準7 10⁵ 回の記録：独立な標本 250 個、0.063。無視すると 0.0032", 1e5 / 400 == 250 and rd(1 / math.sqrt(250), .063, 3) and rd(1 / math.sqrt(1e5), .0032, 4))
lam7 = .995
check("標準7 相関を全部足した (1+λ)/(1−λ)=399 ≈ 2τ=400", rd((1 + lam7) / (1 - lam7), 399, 0))
qj = .1
Mj = np.array([[1 - .005 - qj, .5, qj], [.005, 0, .005], [qj, .5, 1 - .005 - qj]])
check("標準7 左右の直接の候補を確率 0.1 で足すと固有値 0.795、4〜5回で 1/e", near(sorted(np.linalg.eigvals(Mj).real)[1], .795, 1e-9) and 4 < -1 / ln(.795) < 5)

# ───────── 標準8　目盛りのあいだの振動数 ─────────
N8 = 1024
n8 = np.arange(N8)
U = np.abs(np.fft.fft(1.0 * np.exp(2j * pi * 50.25 * n8 / N8)))
check("標準8 δ=1/4、A=1 で |U_50|=922、|U_51|=307、|U_49|=184", rd(U[50], 922, 0) and rd(U[51], 307, 0) and rd(U[49], 184, 0))
dl = 307 / (922 + 307)
check("標準8 δ=0.250、振動数 50.25 Hz、A=1.00", rd(dl, .25, 3) and rd(922 * pi * dl / (N8 * math.sin(pi * dl)), 1.00, 2))
check("標準8 式 |sin πδ|/sin(π(j0+δ−j)/N) と一致", all(near(U[j], abs(math.sin(pi * .25) / math.sin(pi * (50.25 - j) / N8)), 1e-9) for j in (47, 49, 50, 51, 54)))
Uh = np.abs(np.fft.fft(np.exp(2j * pi * 50.5 * n8 / N8))) / N8
check("標準8 δ=1/2 では2本が同じ高さ 2/π=0.64", near(Uh[50], Uh[51], 1e-2) and rd(Uh[50], .64, 2) and rd(2 / pi, .64, 2))
Uc = np.abs(np.fft.fft(np.cos(2 * pi * 50.25 * n8 / N8 + .7))) / N8 * 2
check("標準8 もう一歩：実数の cos でも、2本の比から 50.25 が 0.01 以内で出る", abs(50 + Uc[51] / (Uc[50] + Uc[51]) - 50.25) < .01)

# ───────── 発展1　3点の台形則が、放物線に勝つ ─────────
f1 = lambda t: 1 / (5 - 4 * np.cos(t))
for n in (2, 4, 8):
    ex = (1 + 2.0 ** -n) / (1 - 2.0 ** -n) / 3
    check(f"発展1 1/(5−4cosθ)：{n}点の平均 (1/3)(1+2^-{n})/(1−2^-{n})", near(f1(2 * pi * np.arange(n) / n).mean(), ex, 1e-12))
check("発展1 4点の平均 17/45=0.378", near(f1(2 * pi * np.arange(4) / 4).mean(), 17 / 45, 1e-12) and rd(17 / 45, .378, 3))
gph = lambda t: 1 / np.sqrt(1 - .5 * np.sin(t) ** 2)
K_ = ellipk(.5) * 2 / pi
T2_, T4_, T8_ = (gph(pi * np.arange(n) / n).mean() for n in (2, 4, 8))
check("発展1 T/T0：2点 1.2071、4点 1.1809、正しい値 1.1803", rd(T2_, 1.2071, 4) and rd(T4_, 1.1809, 4) and rd(K_, 1.1803, 4))
check("発展1 2点と4点の式 (1+√2)/2、(1+4/√3+√2)/4", near(T2_, (1 + math.sqrt(2)) / 2, 1e-12) and near(T4_, (1 + 4 / math.sqrt(3) + math.sqrt(2)) / 4, 1e-12))
S4_ = (1 + 4 * 2 / math.sqrt(3) + math.sqrt(2)) / 6
check("発展1 シンプソン則 1.1722=(4T4−T2)/3、ずれ −0.7%、台形則 +0.05%", rd(S4_, 1.1722, 4) and near(S4_, (4 * T4_ - T2_) / 3, 1e-12) and rd((S4_ / K_ - 1) * 100, -.7, 1) and rd((T4_ / K_ - 1) * 100, .05, 2))
check("発展1 8点のずれは 10⁻⁷ の桁（見積もり 2.5e-7）", 1e-8 < abs(T8_ - K_) < 1e-6 and 1e-7 < (T4_ - K_) * ((T4_ - K_) / (T2_ - K_)) ** 2 < 5e-7)


def period(th0, n=200000):
    val, _ = quad(lambda ph: 1 / math.sqrt(1 - math.sin(th0 / 2) ** 2 * math.sin(ph) ** 2), 0, pi / 2)
    return val * 2 / pi


yq, pq, tq, dt = pi / 2, 0.0, 0.0, 1e-4
while yq > 0:
    pq -= dt * math.sin(yq)
    yq += dt * pq
    tq += dt
check("発展1 運動方程式を直接進めた周期も 1.180 倍", abs(4 * (tq + yq / -pq) / (2 * pi) - K_) < 2e-4 and near(period(pi / 2), K_, 1e-9))

# ───────── 発展2　流れながら広がるインクを、計算機で追う ─────────
r_, c_, s_ = sp.symbols("r c s", positive=True)
C_ = 1 - s_
G2 = sp.expand((1 - 2 * r_ * (1 - C_)) ** 2 + c_ ** 2 * (1 - C_ ** 2) - 1)
check("発展2 |G|²−1=s(−4r+4r²s+c²(2−s))（s=1−cosθ）、両はしで 2(c²−2r)、4r(2r−1)",
      sp.expand(G2 - s_ * (-4 * r_ + 4 * r_ ** 2 * s_ + c_ ** 2 * (2 - s_))) == 0
      and sp.expand((G2 / s_).expand().subs(s_, 0) - 2 * (c_ ** 2 - 2 * r_)) == 0 and sp.expand((G2 / s_).expand().subs(s_, 2) - 4 * r_ * (2 * r_ - 1)) == 0)
ths = np.linspace(0, pi, 2001)
good = True
for rr_ in np.arange(.03, .7, .035):
    for cc_ in np.arange(.02, 1.3, .06):
        g = np.abs(1 - 2 * rr_ * (1 - np.cos(ths)) - 1j * cc_ * np.sin(ths)).max()
        if abs(cc_ ** 2 - 2 * rr_) > 1e-3 and abs(rr_ - .5) > 1e-3:
            good &= (g <= 1 + 1e-9) == (cc_ ** 2 < 2 * rr_ and rr_ < .5)
check("発展2 総あたり：|G|≤1 は c²≤2r≤1 のときだけ", good)


def flow(r, c, n, N=64, up=False):
    u = np.exp(-(np.arange(N) - N / 2) ** 2 / 20) + 1e-6 * rng.normal(size=N)
    for _ in range(n):
        l, rgt = np.roll(u, 1), np.roll(u, -1)
        u = (1 - c) * u + c * l if up else u + r * (rgt - 2 * u + l) - c / 2 * (rgt - l)
    return abs(u).max()


check("発展2 実際に進める：(r,c)=(0.2,0.6) はしずまり、(0.1,0.6) は爆発。拡散0ではどの c でも育つ", flow(.2, .6, 4000) < 1 and flow(.1, .6, 4000) > 1e3 and flow(0, .1, 8000) > 1e3)
check("発展2 拡散0：|G|²=1+c² sin²θ で、オイラー法の調和振動子（1+h²ω²）と同じ形", sp.simplify(sp.expand((1 + c_ ** 2 * sp.sin(sp.Symbol("t", real=True)) ** 2) - sp.Abs(1 - sp.I * c_ * sp.sin(sp.Symbol("t", real=True))) ** 2)) == 0)
Dk, vk, dxk = 1.0e-5, 1.0, 0.10
dtA = min(2 * Dk / vk ** 2, dxk ** 2 / 2 / Dk)
check("発展2 v=1.0 cm/s、D=1.0e-5 cm²/s、Δx=0.10 cm：Δt≤2D/v²=2.0e-5 s、10 s で 5×10⁵ 段", near(dtA, 2e-5, 1e-9) and near(10 / dtA, 5e5, 1e-9))
check("発展2 上流の値を使う方法：Δt=0.05 s（c=0.5）で 200 段、にせの拡散 vΔx(1−c)/2=0.025 cm²/s（本物の2500倍）", near(10 / .05, 200, 1e-9) and near(vk * dxk * .5 / 2, .025, 1e-9) and near(.025 / Dk, 2500, 1e-9))
u = np.zeros(400)
u[20] = 1
for _ in range(200):
    u = .5 * u + .5 * np.roll(u, 1)
xs_ = (np.arange(400) - 20) * dxk
mu_ = (u * xs_).sum()
sd_ = math.sqrt((u * (xs_ - mu_) ** 2).sum())
check("発展2 200段進めると中心は 10 cm、広がりは 0.71 cm（本物の拡散だけなら 0.014 cm）", near(mu_, 10, 1e-9) and rd(sd_, .71, 2) and rd(math.sqrt(2 * Dk * 10), .014, 3) and near(sd_ ** 2, 2 * .025 * 10, 1e-9))
check("発展2 上流の方法 |G|²=1−2c(1−c)(1−cosθ)、安定は c≤1", all(near(abs(1 - q + q * np.exp(-1j * t)) ** 2, 1 - 2 * q * (1 - q) * (1 - math.cos(t)), 1e-9) for q in (.3, .8, 1.0) for t in (.4, 1.7, 3.0)) and flow(0, 1.1, 400, up=True) > 1e3 and flow(0, 1.0, 400, up=True) < 1.1)
check("発展2 上流の差分 = まん中の差分 + r=c/2 の拡散", all(near((1 - q) * 3 + q * 7, 3 + q / 2 * (5 - 2 * 3 + 7) - q / 2 * (5 - 7), 1e-12) for q in (.2, .5, .9)))
check("発展2 にせの拡散（c=0.5）を本物より小さくするには Δx<4D/v=4×10⁻⁵ cm", near(4 * Dk / vk, 4e-5, 1e-9))

# ───────── 発展3　見えた分だけから、寿命を言い当てる ─────────
ts = np.array([.4, .9, 1.3, 2.0, 2.6, 3.2])
T3 = 4.0
tau1 = (ts.sum() + 4 * T3) / 6
check("発展3 時刻の和 10.4 s、N=10 を知っているとき τ=4.4±1.8 s", near(ts.sum(), 10.4, 1e-9) and rd(tau1, 4.4, 1) and rd(tau1 / math.sqrt(6), 1.8, 1))
nll = lambda t: 2 * (6 * ln(t) + (ts.sum() + 16) / t)
check("発展3 −2lnL は τ=4.4 で最小、2階微分は 2n/τ²", near(minimize_scalar(nll, bounds=(1, 20), method="bounded").x, 4.4, 1e-4) and near((nll(4.401) - 2 * nll(4.4) + nll(4.399)) / 1e-6, 2 * 6 / 4.4 ** 2, 1e-3))
nll2 = lambda t: 2 * (6 * ln(t) + ts.sum() / t + 6 * ln(1 - math.exp(-T3 / t)))
tau2 = brentq(lambda t: t - T3 / (math.exp(T3 / t) - 1) - ts.mean(), 1, 50)
print("   発展3 τ2 =", tau2)
check("発展3 N を知らないとき平均 1.73=τ−T/(e^{T/τ}−1)、τ=4.9 s", rd(ts.mean(), 1.73, 2) and rd(tau2, 4.9, 1) and near(minimize_scalar(nll2, bounds=(1, 40), method="bounded").x, tau2, 1e-3))
check("発展3 T≪τ の近似 T/2−T²/(12τ) でも 5.0 s", rd(16 / (12 * (2 - ts.mean())), 5.0, 1))
x3 = sp.symbols("x", positive=True)
check("発展3 展開 1/x−1/(e^x−1)=1/2−x/12+…", sp.series(1 / x3 - 1 / (sp.exp(x3) - 1), x3, 0, 3).removeO().expand() == sp.Rational(1, 2) - x3 / 12)
info = lambda q: 1 - q * q * math.exp(q) / (math.exp(q) - 1) ** 2
check("発展3 1個あたりの情報 x²/12（x=0.5 で 48 倍の個数、正確には 48.6）", near(info(.05), .05 ** 2 / 12, 1e-3) and 12 / .25 == 48 and rd(1 / info(.5), 48.6, 1))
check("発展3 この記録では ±9 s ほど（ほとんど決まらない）", rd(5.0 * math.sqrt(12) / .8 / math.sqrt(6), 8.8, 1) and rd(5.0 / math.sqrt(6 * info(.8)), 9, 0))
tt = -5 * np.log(1 - rng.random((20000, 400)) * (1 - math.exp(-.5)))  # τ=5, T=2.5
est = [brentq(lambda t: t - 2.5 / math.expm1(2.5 / t) - a, .5, 1e6) if a < 1.249 else np.inf for a in tt.mean(1)]
inv = 1 / np.array(est)
check("発展3 乱数：x=0.5、n=400 で 1/τ の相対的なばらつき ≈ √12/(x√n)=0.35", near(inv.std() / .2, math.sqrt(12) / .5 / 20, .05))
check("発展3 平均が T/2 をこえると有限の解がない（右辺は T/2 より小さい）", all(t - T3 / math.expm1(T3 / t) < T3 / 2 for t in (1, 10, 100, 1000)))
check("発展3 N を知らずに時刻だけ平均すると 1.73 で、4.4 の4割", rd(1.7333 / 4.4, .39, 2))

# ───────── 発展4　となりの温度も読む ─────────
E0, sE, dlt = sp.symbols("E0 sigma delta", real=True)
E_ = sp.symbols("E", real=True)
expo = -(E_ - E0) ** 2 / (2 * sE ** 2) - dlt * E_
check("発展4 ガウス分布×e^{−δE} は、中心が E0−δσ² に動いた同じ幅のガウス分布", sp.simplify(sp.expand(expo + (E_ - (E0 - dlt * sE ** 2)) ** 2 / (2 * sE ** 2) - (-dlt * E0 + dlt ** 2 * sE ** 2 / 2))) == 0)
z4 = rng.normal(0, 1, 2000000)
w4 = np.exp(-.8 * z4)
check("発展4 ⟨w⟩²/⟨w²⟩=e^{−δ²σ²}（乱数、δσ=0.8）", near(w4.mean() ** 2 / (w4 ** 2).mean(), math.exp(-.64), .02))


def lnZ(K, n):  # カウフマンの式：n×n の輪の上の2次元イジング模型
    ks = pi * np.arange(2 * n) / n
    g = np.arccosh(np.maximum(1, np.cosh(2 * K) ** 2 / np.sinh(2 * K) - np.cos(ks)))
    g[0] = 2 * K + ln(math.tanh(K))
    o, e_ = g[1::2], g[0::2]
    lt = [np.sum(np.log(2 * np.cosh(n * o / 2))), np.sum(np.log(np.abs(2 * np.sinh(n * o / 2)))),
          np.sum(np.log(2 * np.cosh(n * e_ / 2))), np.sum(np.log(np.abs(2 * np.sinh(n * e_ / 2)) + 1e-300))]
    sg = [1, 1, 1, np.sign(np.prod(np.sign(np.sinh(n * e_ / 2))))]
    mx = max(lt)
    return n * n / 2 * ln(2 * math.sinh(2 * K)) - ln(2) + mx + ln(sum(s * math.exp(a - mx) for s, a in zip(sg, lt)))


import itertools

Kt = .3
brute = 0
for cfg in itertools.product((1, -1), repeat=9):
    c = np.array(cfg).reshape(3, 3)
    brute += math.exp(Kt * float((c * np.roll(c, 1, 0)).sum() + (c * np.roll(c, 1, 1)).sum()))
check("発展4 カウフマンの式を 3×3 の全状態の和で確かめる", near(lnZ(Kt, 3), ln(brute), 1e-9))
Kc = 1 / 2.27
hK = 1e-3
for L_, c_ in ((32, 1.9), (64, 2.2)):
    cc = (lnZ(Kc + hK, L_) - 2 * lnZ(Kc, L_) + lnZ(Kc - hK, L_)) / hK ** 2 * Kc ** 2 / L_ ** 2
    check(f"発展4 L={L_} の k_BT=2.27J の1個あたりの熱容量 {c_}k_B（厳密な式）", rd(cc, c_, 1))
sig32 = 2.27 * math.sqrt(1024 * 1.9)
check("発展4 L=32：σ_E=100J、δ=0.010/J、k_BT の幅 0.05J（2.3%）", rd(sig32 / 10, 10, 0) and rd(1 / sig32, .010, 3) and rd(2.27 ** 2 / sig32, .05, 2) and rd(2.27 / sig32 * 100, 2.3, 1))
check("発展4 L=64（c は同じとみなす）で半分の 1.1%", rd(2.27 / (2 * sig32) * 100, 1.1, 1))
Nmol = 6.0e23
check("発展4 6×10²³ 個では幅は 10⁻¹² ほど", 5e-13 < 1 / math.sqrt(Nmol * 1.9) < 2e-12)
check("発展4 でたらめな状態から 2.27J を読む：δσ₀=0.44×45=20、e^{−400}", rd(math.sqrt(2 * 1024), 45, 0) and rd(math.sqrt(2048) / 2.27, 20, 0))
c = rng.choice((1, -1), (4000, 32, 32))
Er = -(c * np.roll(c, 1, 1)).sum((1, 2)) - (c * np.roll(c, 1, 2)).sum((1, 2))
check("発展4 でたらめな状態のエネルギーの分散は 2NJ²（乱数）", near(Er.var(), 2048, .06))

# ───────── 発展5　不安定な歩幅を、わざと混ぜる ─────────
best = (0, 0, 0)
mu = np.linspace(0, 4, 801)
for r1 in np.arange(.5, 2.5, .02):
    for r2 in np.arange(.02, 1.0, .02):
        if r1 + r2 > best[0] and np.abs((1 - r1 * mu) * (1 - r2 * mu)).max() <= 1 + 1e-9:
            best = (r1 + r2, r1, r2)
check("発展5 総あたり：2歩の合計はいちばん大きくて 2（格子点 0.02 で 1.9 以上）、r は 1±1/√2 の近く", 1.9 <= best[0] <= 2.0001 and abs(best[1] - 1.707) < .1 and abs(best[2] - .293) < .1)
rp, rm = 1 + 1 / math.sqrt(2), 1 - 1 / math.sqrt(2)
Pp = (1 - rp * mu) * (1 - rm * mu)
check("発展5 r=1.71、0.29、積 1/2、P=1−2μ+μ²/2、|P|≤1（μ=0,4 で1、μ=2 で −1）",
      rd(rp, 1.71, 2) and rd(rm, .29, 2) and near(rp * rm, .5, 1e-12) and np.allclose(Pp, 1 - 2 * mu + mu ** 2 / 2) and abs(Pp).max() <= 1 + 1e-12 and near(Pp[400], -1, 1e-9))
check("発展5 ギザギザの成分は 1歩目で −5.83 倍、2歩目で −0.172 倍、合わせて 1", rd(1 - 4 * rp, -5.83, 2) and rd(1 - 4 * rm, -.172, 3) and near((1 - 4 * rp) * (1 - 4 * rm), 1, 1e-12))


def relax(u, rs):
    u = np.array(u, float)
    hist = [u.copy()]
    for r in rs:
        v = u.copy()
        v[1:-1] = u[1:-1] + r * (u[2:] - 2 * u[1:-1] + u[:-2])
        u = v
        hist.append(u.copy())
    return hist


hs = relax([0, 0, 1, 0, 0], [rp, rm])
check("発展5 (0,1,0) → (1.71,−2.41,1.71) → (0,0,0)", np.allclose(hs[1][1:4], [rp, -1 - math.sqrt(2), rp]) and rd(hs[1][2], -2.41, 2) and np.allclose(hs[2], 0, atol=1e-14))
check("発展5 4区間の格子の μ は 2−√2、2、2+√2 で、1/μ が 1.71、1/2、0.29", np.allclose(np.linalg.eigvalsh(K3), [2 - math.sqrt(2), 2, 2 + math.sqrt(2)]) and near(1 / (2 - math.sqrt(2)), rp, 1e-12) and near(1 / (2 + math.sqrt(2)), rm, 1e-12))
check("発展5 両はし 0 と 1、内部 0 から、3つの r で (1/4,1/2,3/4) にちょうど着く（順番によらない）",
      all(np.allclose(relax([0, 0, 0, 0, 1], o)[-1], [0, .25, .5, .75, 1], atol=1e-13) for o in itertools.permutations((rp, rm, .5))))
check("発展5 r=1/2 だけでは、3回でまだ (1/8,1/4,5/8)", np.allclose(relax([0, 0, 0, 0, 1], [.5] * 3)[-1], [0, .125, .25, .625, 1]))
check("発展5 大きい歩だけ20回で 5.83²⁰=2×10¹⁵（丸め誤差 1.1×10⁻¹⁶ が 0.2 に）、40回で 4×10³⁰", rd(5.8284 ** 20 / 1e15, 2, 0) and rd(5.8284 ** 20 * 1.1e-16, .2, 1) and rd(5.8284 ** 40 / 1e30, 4, 0))
u20 = np.r_[0, rng.random(3), 0]
alt = relax(u20, [rp, rm, .5] * 40)[-1]
blk = relax(u20, [rp] * 40 + [rm] * 40 + [.5] * 40)[-1]
print("   発展5 まとめたとき残る大きさ:", abs(blk).max())
check("発展5 同じ120歩でも、交互なら0（10⁻¹² 以下）、まとめると0に戻らない（0.01 より大きいずれが残る）", abs(alt).max() < 1e-12 and abs(blk).max() > .01)
check("発展5 一定の r の2歩の合計は1まで（|1−rμ|≤1 は r≤1/2）", 2 * .5 == 1)

# ───────── 総合1　金属の棒 ─────────
uu1 = math.sqrt(2 * .14 ** 2 + 2 * (.05 ** 2 / 3))
check("総合1-1 u の不確かさ √(2×0.14²+2×0.05²/3)=0.20 ℃。ずれ 0.3 は打ち消し合う", rd(uu1, .20, 2))
t_ = np.array([0, 20, 40, 60.0])
um = np.array([20.0, 11.5, 6.8, 3.8])
check("総合1-2 ln u=3.00, 2.44, 1.92, 1.34、誤差棒 0.010, 0.017, 0.029, 0.053", all(rd(a, b, 2) for a, b in zip(np.log(um), [3.00, 2.44, 1.92, 1.34])) and all(rd(a, b, 3) for a, b in zip(.2 / um, [.010, .017, .029, .053])))
w = (um / .2) ** 2
yy = np.log(um)
S, Sx, Sxx, Sy, Sxy = w.sum(), (w * t_).sum(), (w * t_ ** 2).sum(), (w * yy).sum(), (w * t_ * yy).sum()
Dl = S * Sxx - Sx ** 2
a_, b_ = (S * Sxy - Sx * Sy) / Dl, (Sxx * Sy - Sx * Sxy) / Dl
print("   総合1-3 和:", S, Sx, Sxx, Sy, Sxy, Dl, a_, b_)
check("総合1-3 S=1.4823e4, Sx=1.3403e5, Sxx=4.4717e6, Sy=4.0730e4, Sxy=2.7905e5",
      all(near(p_, q_, 5e-5) for p_, q_ in ((S, 1.4823e4), (Sx, 1.3403e5), (Sxx, 4.4717e6), (Sy, 4.0730e4), (Sxy, 2.7905e5))))
Sr, Sxr, Sxxr, Syr, Sxyr = 1.4823e4, 1.3403e5, 4.4717e6, 4.0730e4, 2.7905e5
Dr = Sr * Sxxr - Sxr ** 2
check("総合1-3 与える5けたの和からでも傾き −0.0274", rd((Sr * Sxyr - Sxr * Syr) / Dr, -.0274, 4))
ua = math.sqrt(S / Dl)
tau = -1 / a_
Dth = .2 ** 2 / pi ** 2 / tau
check("総合1-3 傾き −(0.0274±0.0006)、2.0%、τ=36.5±0.7 s、D=(1.11±0.02)e-4", rd(a_, -.0274, 4) and rd(ua, .0006, 4) and rd(ua / -a_ * 100, 2.0, 1) and rd(tau, 36.5, 1) and rd(tau * ua / -a_, .7, 1) and rd(Dth * 1e4, 1.11, 2) and rd(Dth * 1e4 * .0202, .02, 2))
check("総合1-3 χ²=0.53、ν=2", rd((w * (yy - a_ * t_ - b_) ** 2).sum(), .53, 2))
lat = lambda N: 2 * (1 - math.cos(pi / N)) / (pi / N) ** 2 - 1
check("総合1-4 格子の減る速さのずれ −(π/N)²/12、0.2% 以下は N≥21、N=25 で −0.13%", abs(lat(20)) > .002 >= abs(lat(21)) and rd(lat(25) * 100, -.13, 2))
check("総合1-4 Δx=8.0 mm、Δt≤0.29 s、60 s まで約210段、点の計算 約5×10³ 回", rd(.2 / 25 * 1e3, 8.0, 1) and rd(6.4e-5 / 2 / 1.11e-4, .29, 2) and math.ceil(60 / (6.4e-5 / 2.22e-4)) == 209 and rd(24 * 209 / 1e3, 5, 0))
check("総合1-4 r=1/2 で進めると時間のきざみの分も入って +0.26%。2% より小さい", rd(rate(.5, pi / 25) * 100, .26, 2))
m5 = np.array([0, 8.2, 11.5, 8.1, 0])
sm = (4 * 8.2 + 2 * 11.5 + 4 * 8.1) / 12
tm = (8.2 + 11.5 + 8.1) / 4
check("総合1-5 棒の平均：台形則 6.95、シンプソン則 7.35、模型 (2/π)×11.5=7.32", rd(tm, 6.95, 2) and rd(sm, 7.35, 2) and rd(2 / pi * 11.5, 7.32, 2))
check("総合1-5 シンプソン則の測定の不確かさ 0.10、公式のずれ +0.2%（0.02）、台形則 −5.2%（−0.38）",
      rd(.2 * math.sqrt(16 + 4 + 16) / 12, .10, 2) and rd(((8 / math.sqrt(2) + 2) / 12 / (2 / pi) - 1) * 100, .2, 1) and rd(7.32 * .0023, .02, 2) and rd(((math.sqrt(2) + 1) / 4 / (2 / pi) - 1) * 100, -5.2, 1) and rd(-7.32 * .052, -.38, 2))
check("総合1-6 t=τ で p=0.37、1% に約 1.7×10⁴ 個", rd(math.exp(-1), .37, 2) and rd((math.e - 1) / 1e-4 / 1e4, 1.7, 1))
o = minimize_scalar(lambda q: (math.exp(q) - 1) / q ** 2, bounds=(.2, 5), method="bounded")
check("総合1-6 もう一歩：いちばん少なくてすむのは t=1.6τ の 1.5×10⁴ 個", rd(o.x, 1.6, 1) and rd(o.fun, 1.5, 1))
pos = rng.choice(np.arange(1, 25), 200000, p=(lambda q: q / q.sum())(np.sin(pi * np.arange(1, 25) / 25)))
alive = np.ones(len(pos), bool)
nst = round(1 / -ln(math.cos(pi / 25)))
for _ in range(nst):
    pos = pos + rng.choice((-1, 1), len(pos))
    alive &= (pos > 0) & (pos < 25)
    pos = np.where(alive, pos, 0)
check(f"総合1-6 格子の上の歩き（{nst}歩）で残る割合が cos^n(π/N)≈e⁻¹", near(alive.mean(), math.cos(pi / 25) ** nst, .01) and near(alive.mean(), math.exp(-1), .02))
check("総合1-7 0.2 s ごと（5 Hz）では 50 Hz も 60 Hz も 0 Hz に見える", 50 % 5 == 0 and 60 % 5 == 0 and np.ptp(np.cos(2 * pi * 50 * .2 * np.arange(50) + .8)) < 1e-9 and np.ptp(np.cos(2 * pi * 60 * .2 * np.arange(50) + .8)) < 1e-9)
check("総合1-7 0.1 s のあいだの平均は 5 周期と 6 周期で0", all(abs(quad(lambda q: math.cos(2 * pi * f_ * q + .8), 0, .1, limit=200)[0]) < 1e-9 for f_ in (50, 60)))
check("総合1-8 単精度で 273 のあたりの間隔 3.1e-5、半分 1.5e-5", rd(float(np.spacing(np.float32(273.15))) * 1e5, 3.1, 1) and rd(float(np.spacing(np.float32(273.15))) / 2 * 1e5, 1.5, 1))
est8 = 1.526e-5 / .5 / (pi / 25) ** 2
check("総合1-8 r=1/2、N=25 で約 0.002 K のところで止まる見積もり", rd(est8, .002, 3))
Tb = np.float32(273.15)
uf = (Tb + np.float32(20) * np.sin(pi * np.arange(26) / 25)).astype(np.float32)
uf[0] = uf[-1] = Tb
for nn_ in range(20000):
    vf = uf.copy()
    vf[1:-1] = uf[1:-1] + np.float32(.5) * ((uf[2:] - uf[1:-1]) - (uf[1:-1] - uf[:-2]))
    if np.array_equal(uf, vf):
        break
    uf = vf
stuck = float(uf[12] - Tb)
print("   総合1-8 単精度で止まった中央の値:", stuck, nn_)
check("総合1-8 実際に単精度で進めると、0.0005〜0.004 K のところで変わらなくなる", nn_ < 19999 and 5e-4 < stuck < 4e-3)

# ───────── 読み物 ─────────
t10v = np.array([2.01, 1.98, 2.03, 2.00, 1.97, 2.02, 1.99, 2.04, 2.00, 1.96])
check("読み物1章 10回の平均 2.000、s=0.026、u=0.008。40回で半分、1000回で10分の1", near(t10v.mean(), 2, 1e-9) and rd(t10v.std(ddof=1), .026, 3) and rd(t10v.std(ddof=1) / math.sqrt(10), .008, 3) and 10 * 4 == 40 and 10 * 100 == 1000)
check("読み物1章 3 と 1 を2乗で足すと 3.2、3 を半分にすると 1.8、1 を0にしても 3.0", rd(math.sqrt(10), 3.2, 1) and rd(math.sqrt(1.5 ** 2 + 1), 1.8, 1) and near(math.sqrt(9), 3, 1e-9))
m2 = (4 * 10 + 1 * 13) / 5
chi2 = lambda q: (10 - q) ** 2 + ((13 - q) / 2) ** 2
check("読み物2章 10±1 と 13±2 → 10.6±0.9、χ²(10.6)=1.8、10 で 2.25、11.5 で 2.81、13 で 9", near(m2, 10.6, 1e-9) and rd(math.sqrt(.8), .9, 1) and near(chi2(10.6), 1.8, 1e-9) and chi2(10) == 2.25 and rd(chi2(11.5), 2.81, 2) and chi2(13) == 9 and near(minimize_scalar(chi2).x, 10.6, 1e-6))
vals = {hs_: Decimal(str(round(1 / (3 + float(hs_)), 4))) for hs_ in ("0", "0.1", "0.01", "0.001", "0.0001")}
df = {hs_: float((vals[hs_] - vals["0"]) / Decimal(hs_)) for hs_ in ("0.1", "0.01", "0.001", "0.0001")}
check("読み物2章 食いちがい 3 は差の不確かさ 2.2 の約1.3倍、ふつうの平均 11.5、重みの比 4:1", rd(math.sqrt(5), 2.2, 1) and rd(3 / math.sqrt(5), 1.3, 1) and (10 + 13) / 2 == 11.5 and (1 / 1 ** 2) / (1 / 2 ** 2) == 4)
check("読み物3章 4けたの計算機で 1/x の x=3 の傾き：−0.107、−0.11、−0.1、0（正しくは −0.111）", [vals[q] for q in vals] == [Decimal(q) for q in ("0.3333", "0.3226", "0.3322", "0.3332", "0.3333")] and near(df["0.1"], -.107, 1e-9) and near(df["0.01"], -.11, 1e-9) and near(df["0.001"], -.1, 1e-9) and df["0.0001"] == 0)
check("読み物3章 正しい値からの差 0.004、0.001、0.011、0.111", all(rd(abs(df[a] + 1 / 9), b, 3) for a, b in (("0.1", .004), ("0.01", .001), ("0.001", .011), ("0.0001", .111))))
check("読み物3章 倍精度の細かさ 2.2e-16、前進差分で良いのは 10⁻⁸ のあたり", rd(2.0 ** -52 * 1e16, 2.2, 1) and 1e-8 < math.sqrt(2 * 2.2e-16) < 3e-8)
check("読み物4章 1.01^1000≈2.1×10⁴（約2万）、0.99^1000≈4.3×10⁻⁵（約2万分の1）", rd(1.01 ** 1000 / 1e4, 2.1, 1) and rd(.99 ** 1000 * 1e5, 4.3, 1) and rd(1 / .99 ** 1000 / 1e4, 2, 0))
check("読み物4章 オイラー法 h=0.1：1周 63 段でエネルギー 1.9 倍", round(2 * pi / .1) == 63 and rd(1.01 ** 63, 1.9, 1))
check("読み物4章 (1,−1) の並び：r=1/4 で 0倍、1/2 で −1倍、0.6 で −1.4 倍、10段で 29倍", 1 - 4 * .25 == 0 and 1 - 4 * .5 == -1 and near(1 - 4 * .6, -1.4, 1e-9) and rd(1.4 ** 10, 29, 0))
vv = np.array([1, 0])
seq = []
for _ in range(4):
    vv = np.array([[2, 1], [1, 2]]) @ vv
    seq.append(tuple(int(q) for q in vv))
check("読み物4章 べき乗法 (2,1),(5,4),(14,13),(41,40)、2つの成分の比 0.5, 0.8, 0.93, 0.98", seq == [(2, 1), (5, 4), (14, 13), (41, 40)] and [round(b / a, 2) for a, b in seq] == [.5, .8, .93, .98])
check("読み物5章 円周率 100点で ±0.16、1万点で ±0.016、30次元を10点ずつで 10³⁰", rd(4 * math.sqrt(pi / 4 * (1 - pi / 4) / 100), .16, 2) and rd(4 * math.sqrt(pi / 4 * (1 - pi / 4) / 1e4), .016, 3))
lo, hi = 960, 0
tr = []
for _ in range(5):
    lo, hi = lo // 2 + hi, lo // 2
    tr.append((lo, hi))
check("読み物5章 960人：(480,480),(720,240),(600,360),(660,300),(630,330) → (640,320)", tr == [(480, 480), (720, 240), (600, 360), (660, 300), (630, 330)] and 640 / 2 == 320)
UU = np.fft.fft([3, 1, 2, 0])
check("読み物6章 (3,1,2,0) → 6, 1−i, 4, 1+i", np.allclose(UU, [6, 1 - 1j, 4, 1 + 1j]))
check("読み物6章 かけ算：N=8 で 64 と 12、N=2²⁰ で 1.1×10¹² と 1.0×10⁷、約10万倍", 8 * 8 == 64 and 4 * 3 == 12 and rd(2.0 ** 40 / 1e12, 1.1, 1) and rd(2 ** 19 * 20 / 1e7, 1.0, 1) and rd(2.0 ** 40 / (2 ** 19 * 20) / 1e5, 1, 0))
check("読み物6章 1秒24コマ、毎秒23回転の輪は −1回転（逆向き）に見える、25回転なら +1", 23 - 24 == -1 and 25 - 24 == 1)

print(f"\nNG {ng} 件" if ng else "\nすべて OK")
sys.exit(1 if ng else 0)
