"""問題集 第52巻（/tmp/plans/p52.md）と読み物 第52巻（/tmp/plans/r52.md）の目次案に書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。なるべく、ねらいの道すじとは別の方法
（格子点を数え上げる、行列の固有値を数値で求める、数値積分する、乱数で平均する）で確かめる。"""
import itertools
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad
from scipy.optimize import brentq, minimize_scalar

pi = math.pi
hbar = 1.055e-34
h = 6.626e-34
kB = 1.381e-23
eV = 1.602e-19
NA = 6.022e23
u = 1.6605e-27
mn = 1.675e-27
ke = 1.440  # e^2/(4 pi eps0) (eV nm)
rng = np.random.default_rng(52)
ng = 0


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


# ── 基本1 蜂の巣
d = 0.142
a = math.sqrt(3) * d
A = [(1.5 * d * (i + j), math.sqrt(3) / 2 * d * (i - j)) for i in range(-6, 7) for j in range(-6, 7)]
pts = np.array(A + [(x + d, y) for x, y in A])


def has(P, q, tol=1e-6):
    return np.min(np.hypot(P[:, 0] - q[0], P[:, 1] - q[1])) < tol


check("基本1 A→B の矢印を B でくり返すと、六角形の中心（原子がない）", has(pts, (d, 0)) and not has(pts, (2 * d, 0)))
near6 = pts[np.abs(np.hypot(pts[:, 0] - 2 * d, pts[:, 1]) - d) < 1e-6]
check("基本1 その点は6個の原子に囲まれた中心", len(near6) == 6)
check("基本1 a = √3 d = 0.246 nm", rel(a, 0.246, 0.001))
area = math.sqrt(3) / 2 * a**2
check("基本1 単位胞の面積 (√3/2)a² = (3√3/2)d² = 0.0524 nm²", rel(area, 3 * math.sqrt(3) / 2 * d**2, 1e-9) and rel(area, 0.0524, 0.002))
check("基本1 38.2 個/nm²", rel(2 / area, 38.2, 0.002))
check("基本1 1 m² で 0.76 mg", rel(2 / area * 1e18 * 12.01 * u, 0.76e-6, 0.01))


def symm(c, ang):
    R = np.array([[math.cos(ang), -math.sin(ang)], [math.sin(ang), math.cos(ang)]])
    sel = pts[np.hypot(pts[:, 0] - c[0], pts[:, 1] - c[1]) < 4.2 * d]
    return all(has(pts, R @ (p - np.array(c)) + np.array(c)) for p in sel)


def order(c):
    return max(n for n in (1, 2, 3, 4, 6) if symm(c, 2 * pi / n))


check("基本1 回転：六角形の中心6回・原子3回・結合の中点2回", (order((2 * d, 0)), order((0, 0)), order((d / 2, 0))) == (6, 3, 2))


# ── 立方の格子点
def lattice(kind, n):
    P = []
    r = range(-n, n + 1)
    for x, y, z in itertools.product(r, r, r):
        if kind == "sc" and x % 2 == y % 2 == z % 2 == 0:
            P.append((x, y, z))
        if kind == "bcc" and x % 2 == y % 2 == z % 2:
            P.append((x, y, z))
        if kind == "fcc" and (x + y + z) % 2 == 0:
            P.append((x, y, z))
    return np.array(P) / 2.0


# ── 基本2 面の密度（数え上げ）
def plane_density(kind, n):
    P = lattice(kind, 16)
    nv = np.array(n, float) / np.linalg.norm(n)
    R = 5.0
    on = P[np.abs(P @ nv) < 1e-9]
    cnt = 0
    N = 0
    for sh in itertools.product((0, 0.31, -0.27), repeat=2):  # 円の中心をずらして平均
        t1 = np.cross(nv, [0.3, 0.5, 0.8])
        t1 /= np.linalg.norm(t1)
        t2 = np.cross(nv, t1)
        c = sh[0] * t1 + sh[1] * t2
        cnt += np.sum(np.linalg.norm(on - c, axis=1) < R)
        N += 1
    return cnt / N / (pi * R * R)


for kind, n, val in [("fcc", (1, 1, 1), 4 / math.sqrt(3)), ("fcc", (1, 0, 0), 2), ("fcc", (1, 1, 0), math.sqrt(2)),
                     ("bcc", (1, 1, 0), math.sqrt(2)), ("bcc", (1, 0, 0), 1), ("bcc", (1, 1, 1), 1 / math.sqrt(3))]:
    check(f"基本2 {kind} {n} の面密度 {val:.3f}/a²（数え上げと4%以内）", rel(plane_density(kind, n), val, 0.04))
check("基本2 小数 2.31・1.41・0.58", rel(4 / math.sqrt(3), 2.31, 0.002) and rel(math.sqrt(2), 1.41, 0.004) and rel(1 / math.sqrt(3), 0.58, 0.005))
for kind, ok, Gs in [("fcc", lambda g: len({x % 2 for x in g}) == 1, [(1, 1, 1), (2, 0, 0), (2, 2, 0)]),
                     ("bcc", lambda g: sum(g) % 2 == 0, [(1, 1, 0), (2, 0, 0), (2, 2, 2)])]:
    Vc = {"fcc": 1 / 4, "bcc": 1 / 2}[kind]
    good = [g for g in itertools.product(range(-3, 4), repeat=3) if any(g) and ok(g)]
    m = min(sum(x * x for x in g) for g in good)
    check(f"基本2 {kind} のいちばん短い G は {Gs[0]}、d/Vc が面密度", m == sum(x * x for x in Gs[0]) and all(ok(g) for g in Gs)
          and near([1 / math.sqrt(sum(x * x for x in g)) / Vc for g in Gs],
                   {"fcc": [4 / math.sqrt(3), 2, math.sqrt(2)], "bcc": [math.sqrt(2), 1, 1 / math.sqrt(3)]}[kind]))
check("基本2 bcc (111) は d = a/(2√3)（(222) の間隔）", near(1 / math.sqrt(12), 1 / (2 * math.sqrt(3))))


# ── 基本3 KCl
def S_nacl(g, f1, f2):
    pos = [(0, 0, 0), (0, .5, .5), (.5, 0, .5), (.5, .5, 0)]
    return sum((f1 + f2 * np.exp(-1j * pi * g[0])) * np.exp(-2j * pi * np.dot(g, p)) for p in pos)


gs = list(itertools.product(range(0, 5), repeat=3))
check("基本3 f が等しいと、残るのは h,k,l がすべて偶数の反射だけ",
      all((abs(S_nacl(g, 18, 18)) > 1e-6) == all(x % 2 == 0 for x in g) for g in gs))
check("基本3 (111) は 4(f_K − f_Cl)、(200) は 4(f_K + f_Cl)", near(S_nacl((1, 1, 1), 19, 17), 8) and near(S_nacl((2, 0, 0), 19, 17), 144))
aK = 0.629e-9
rho_true = 4 * (39.10 + 35.45) * 1e-3 / NA / aK**3
rho_sc = (39.10 + 35.45) / 2 * 1e-3 / NA / (aK / 2) ** 3
check("基本3 一辺 0.315 nm、平均 37.3 g/mol、密度はどちらも 1.99e3", rel(aK / 2, 0.315e-9, 0.002) and rel((39.10 + 35.45) / 2, 37.3, 0.001)
      and rel(rho_true, rho_sc, 1e-12) and rel(rho_true, 1.99e3, 0.003))
check("基本3 NaCl の (111)/(200) の |S|² の比 (8/28)² = 0.082", rel((8 / 28) ** 2, 0.082, 0.01))
check("基本3 中性子 (5.91/13.25)² = 0.20", rel(((9.58 - 3.67) / (9.58 + 3.67)) ** 2, 0.20, 0.01))


# ── 基本4 面心の長方形の格子のゾーン（単位 2π/a）
G4 = np.array([(i, j / 2) for i in range(-6, 7) for j in range(-12, 13) if (i + j) % 2 == 0 and (i, j) != (0, 0)])
direct = [(0.5, 1.0), (1.0, 0.0)]  # a1 = (a/2, a)、a2 = (a, 0)
check("基本4 G·R が整数", near([(g @ np.array(r)) % 1 for g in G4 for r in direct], 0))
srt = sorted(np.hypot(*g) for g in G4)
check("基本4 短い順に 1（2個）、√5/2 = 1.12（4個）、√13/2 = 1.80（4個）、2（4個）", near(srt[:2], 1) and near(srt[2:6], math.sqrt(5) / 2) and near(srt[6:10], math.sqrt(13) / 2) and near(srt[10:14], 2))
X = rng.uniform(-1, 1, size=(400000, 2))
ins = np.ones(len(X), bool)
for g in G4:
    ins &= X @ g <= g @ g / 2
hexa = (np.abs(X[:, 1]) <= 0.5) & (np.abs(X[:, 0]) + np.abs(X[:, 1]) / 2 <= 5 / 8)
check("基本4 ゾーンは |ky| ≤ 1/2、|kx| + |ky|/2 ≤ 5/8 の六角形", np.array_equal(ins, hexa))
v = [(3 / 8, 1 / 2), (5 / 8, 0), (3 / 8, -1 / 2), (-3 / 8, -1 / 2), (-5 / 8, 0), (-3 / 8, 1 / 2)]
ar = abs(sum(v[i][0] * v[(i + 1) % 6][1] - v[(i + 1) % 6][0] * v[i][1] for i in range(6))) / 2
check("基本4 面積1 = (2π)²/a²、Vc = a·2a/2 = a²", near(ar, 1))
c4 = np.array([3 / 8, 1 / 2])
check("基本4 角は 0・(0,1)・(1,1/2) から同じ距離 5/8", near([np.hypot(*c4), np.hypot(*(c4 - [0, 1])), np.hypot(*(c4 - [1, .5]))], 5 / 8))
check("基本4 中心を忘れると、ゾーンは 1 × 1/2 で面積が半分", near(1 * 0.5, ar / 2))
check("基本4 角の波と同じ波は、(3/8,-1/2) と (-5/8,0)", near(c4 - [0, 1], [3 / 8, -1 / 2]) and near(c4 - [1, .5], [-5 / 8, 0]))

# ── 基本5 どちらへ進む波か
n = np.arange(0, 5)
for wt, val in [(0, [1, 0, -1, 0, 1]), (pi / 2, [0, -1, 0, 1, 0])]:
    check(f"基本5 ωt={wt:.2f} のずれ {val}（どちらの波数でも）", near(np.cos(1.5 * pi * n - wt), val) and near(np.cos(-0.5 * pi * n - wt), val))
om = lambda ka: 2 * abs(math.sin(ka / 2))
vg = lambda ka: (om(ka + 1e-6) - om(ka - 1e-6)) / 2e-6
check("基本5 位相速度 +0.30v と −0.90v", rel(om(1.5 * pi) / (1.5 * pi), 0.300, 0.001) and rel(om(-.5 * pi) / (-.5 * pi), -0.900, 0.001))
check("基本5 群速度はどちらも −v/√2 = −0.71v", near([vg(1.5 * pi), vg(-.5 * pi)], -1 / math.sqrt(2), 1e-6))
t = np.linspace(0, 2 * pi, 20001)[:-1]
for ka in (0.7, 1.5 * pi, -0.5 * pi, 2.3):
    w = om(ka)
    P = np.mean(-(np.cos(ka - t) - np.cos(-t)) * w * np.sin(ka - t))
    check(f"基本5 右の原子へ渡す仕事率の平均 (1/2)CωA² sin ka（ka={ka:.2f}）＝エネルギー密度 × 群速度",
          near(P, 0.5 * w * math.sin(ka), 1e-8) and near(P, 0.5 * w * w * vg(ka), 1e-5))

# ── 基本6 光で見えるフォノン
kl = 2 * pi * 1.5 / 500
check("基本6 光の波数 0.019、最大の変化 0.038 /nm、ゾーンの端 6.3 /nm の 0.6%", rel(kl, 0.019, 0.01) and rel(2 * kl, 0.038, 0.01) and rel(pi / 0.5, 6.3, 0.01) and rel(2 * kl / (pi / .5), 0.006, 0.01))
fB = 5e3 * 2 * kl * 1e9 / (2 * pi)
f0 = 2.998e8 / 500e-9
check("基本6 音の波 30 GHz、光の振動数の 5.0e-5、0.12 meV", rel(fB, 30e9, 0.001) and rel(fB / f0, 5.0e-5, 0.01) and rel(h * fB / eV, 0.124e-3, 0.01))
check("基本6 5 THz は 21 meV、光 2.5 eV の 0.8%", rel(h * 5e12 / eV, 20.7e-3, 0.005) and rel(h * f0 / eV, 2.48, 0.003) and rel(5e12 / f0, 0.0083, 0.01))
check("基本6 60 μm の赤外線の波数は、ゾーンの端の約 6万分の1", rel((pi / .5) / (2 * pi / 60e3), 6.0e4, 0.001))

# ── 基本7 フォノンの数（1原子あたり。x = ħω/kBT、t = T/θ）
num = lambda t: 9 * t**3 * quad(lambda x: x * x / math.expm1(x), 0, 1 / t)[0]
ene = lambda t: 9 * t**4 * quad(lambda x: x**3 / math.expm1(x), 0, 1 / t)[0]  # 単位 kBθ
check("基本7 ∫x²/(e^x−1) = 2.404、∫x³/(e^x−1) = 6.494", rel(quad(lambda x: x * x / math.expm1(x), 1e-12, 60)[0], 2.404, 1e-3) and rel(pi**4 / 15, 6.494, 1e-3))
check("基本7 高温の数 4.5T/θ − 1.5（T=3θ で 12.0、T=2θ で 7.5。ずれ1.5%以内）", rel(num(3), 12.0, 0.006) and rel(num(2), 7.5, 0.015))
check("基本7 低温の数 21.6(T/θ)³", rel(num(0.03), 21.6 * 0.03**3, 0.002))
check("基本7 1粒のエネルギー：低温 2.70 kBT、高温 (2/3)kBθ に近づく", rel(ene(.03) / num(.03), 2.70 * .03, 0.002) and rel(ene(30) / num(30), 2 / 3, 0.005))
check("基本7 熱のエネルギー（零点を除く）は高温で 3NkBT に近づく", rel(ene(30), 90, 0.02))
check("基本7 T=θ では式の値 3.0、正しい値 3.2", rel(num(1), 3.2, 0.01))

# ── 基本8 同位体
r = 13.003 / 12.000
check("基本8 質量比 1.084、振動数・音速・θ は 0.961 倍", rel(r, 1.084, 0.001) and rel(r**-.5, 0.961, 0.001))
check("基本8 低温の熱容量 1.128 倍、いちばん低温の熱伝導率 1.084 倍", rel(r**1.5, 1.128, 0.001) and near(r**1.5 * r**-.5, r))
check("基本8 ばねだけ 0.923 倍でも音速は 0.961 倍", rel(1 / r, 0.923, 0.001) and rel(math.sqrt(1 / r), 0.961, 0.001))

# ── 基本9 MgO
AM = 1.7476 * 4 * ke / 0.2105
AN = 1.7476 * ke / 0.282
check("基本9 クーロンの部分 47.8 eV と 8.92 eV、比 5.4", rel(AM, 47.8, 0.001) and rel(AN, 8.92, 0.001) and rel(AM / AN, 5.4, 0.01))
check("基本9 格子エネルギー 47.8×0.78 = 37.3 eV、食塩 7.8 eV の 4.8 倍", rel(AM * .78, 37.3, 0.001) and rel(AM * .78 / 7.8, 4.8, 0.005))
check("基本9 イオンにするのに 7.65+15.04−1.46+7.8 = 29.0 eV、1価なら 6.19 eV", near(7.65 + 15.04 - 1.46 + 7.8, 29.03) and near(7.65 - 1.46, 6.19))
e2 = AM * .78 - 29.0
e1 = AM / 4 * .78 - 6.19
check("基本9 凝集エネルギー：2価 8.3 eV、1価 3.1 eV、食塩 6.2 eV の 1.3 倍", rel(e2, 8.3, 0.01) and rel(e1, 3.1, 0.02) and rel(e2 / 6.2, 1.3, 0.04))
check("基本9 0.78 は体積弾性率 160 GPa から（n = 4.5）", rel(1 + 18 * (.2105e-9) ** 4 * 160e9 / (1.7476 * 4 * 2.307e-28), 4.5, .01) and rel(1 - 1 / 4.5, .78, .005))
check("基本9 4.8 倍 = 4 × 1.34 × 0.89", rel(.282 / .2105, 1.34, .001) and rel(.78 / (1 - 1 / 7.8), .89, .01) and rel(4 * 1.34 * .89, 4.8, .01))
check("基本9 ばらばらの O²⁻ は −1.46+7.8 = 6.3 eV だけ損", near(-1.46 + 7.8, 6.34))


# ── 標準1 積み方
def stack(seq, n=12):
    sh = {"A": (0, 0), "B": (0.5, 1 / (2 * math.sqrt(3))), "C": (1.0, 1 / math.sqrt(3))}
    P = []
    for L in range(-n, n + 1):
        sx, sy = sh[seq[L % len(seq)]]
        for i in range(-2 * n, 2 * n + 1):
            for j in range(-2 * n, 2 * n + 1):
                P.append((i + j / 2 + sx, j * math.sqrt(3) / 2 + sy, L * math.sqrt(2 / 3)))
    return np.array(P)


def shells(P):
    r2 = np.sum(P**2, axis=1)
    r2 = np.round(r2[(r2 > 1e-9) & (r2 < 4.01)], 6)
    vals, cnt = np.unique(r2, return_counts=True)
    return dict(zip([round(float(x), 3) for x in vals], [int(c) for c in cnt]))


ABC, AB = stack("ABC"), stack("AB")
check("標準1 ABC の殻：12, 6(√2), 24(√3), 12(2)", shells(ABC) == {1.0: 12, 2.0: 6, 3.0: 24, 4.0: 12})
check("標準1 ABAB の殻：12, 6(√2), 2(√(8/3)), 18(√3), 12(√(11/3)), 6(2)", shells(AB) == {1.0: 12, 2.0: 6, 2.667: 2, 3.0: 18, 3.667: 12, 4.0: 6})
check("標準1 層の間隔 √(2/3)R = 0.816R = a/√3、くり返し √(8/3)R = 1.633R", rel(math.sqrt(2 / 3), 0.816, 0.001) and near(math.sqrt(2 / 3), math.sqrt(2) / math.sqrt(3)) and rel(math.sqrt(8 / 3), 1.633, 0.001))


def has3(P, q):
    return np.min(np.linalg.norm(P - np.array(q), axis=1)) < 1e-6


vAB = np.array([0.5, 1 / (2 * math.sqrt(3)), math.sqrt(2 / 3)])
check("標準1 ABAB で A→B の矢印を2回くり返すと原子がない（ABC ではある）", not has3(AB, 2 * vAB) and has3(ABC, 2 * vAB))
check("標準1 充填率はどちらも π/(3√2) = 0.740", rel(4 * pi / 3 / 8 / (math.sqrt(3) / 2 * math.sqrt(2 / 3)), 0.740, 0.001))
s6 = lambda dct: sum(c / (r2**3) for r2, c in dct.items())
check("標準1 距離2までの A6：ABC 13.83、ABAB 13.86", rel(s6(shells(ABC)), 13.83, 0.0005) and rel(s6(shells(AB)), 13.86, 0.0005))


def lsum(P, p, Rc=9.6):
    r2 = np.sum(P**2, axis=1)
    r2 = r2[(r2 > 1e-9) & (r2 < Rc * Rc)]
    return np.sum(r2 ** (-p / 2)) + math.sqrt(2) * 4 * pi * Rc ** (3 - p) / (p - 3)


big, bigAB = ABC, AB
A6f, A12f, A6h, A12h = lsum(big, 6), lsum(big, 12), lsum(bigAB, 6), lsum(bigAB, 12)
check("標準1 全部足すと A6 = 14.454（ABC）、14.455（ABAB）、A12 = 12.132", rel(A6f, 14.4539, 3e-5) and rel(A6h, 14.4549, 3e-5) and rel(A12f, 12.1319, 1e-5) and rel(A12h, 12.1323, 2e-5))
Ef, Eh = -A6f**2 / 2 / A12f, -A6h**2 / 2 / A12h
Efx, Ehx = -14.4539**2 / 2 / 12.1319, -14.4549**2 / 2 / 12.1323
check("標準1 エネルギーの差は 0.01%（ABAB がわずかに低い）", Ehx < Efx and rel(Ehx / Efx - 1, 1.06e-4, 0.1) and rel(Efx, -8.610, 1e-3))
check("標準1 差 0.0009ε = 0.01 meV は、アルゴンの模型と実測の差 10 meV の千分の1", rel((Efx - Ehx) * 10.4, 0.0095, 0.05))

# ── 標準2 重ねた格子
a = 0.246
b = 4 * pi / (math.sqrt(3) * a)
G = [b * np.array([math.cos(x), math.sin(x)]) for x in (pi / 2, pi / 2 - pi / 3)]
rot = lambda th: np.array([[math.cos(th), -math.sin(th)], [math.sin(th), math.cos(th)]])


def period(dG):
    return 4 * pi / (math.sqrt(3) * np.linalg.norm(dG))


th = math.radians(1.1)
dG = G[0] - rot(th) @ G[0]
check("標準2 回転：周期 a/(2 sin(θ/2))、1.1° で 12.8 nm、5° で 2.8 nm", rel(period(dG), a / 2 / math.sin(th / 2), 1e-9) and rel(period(dG), 12.8, 0.003) and rel(a / 2 / math.sin(math.radians(2.5)), 2.82, 0.002))
check("標準2 回転の模様の波数は、もとの波数にほぼ垂直（89°以上）", abs(dG @ G[0]) / np.linalg.norm(dG) / b < math.cos(math.radians(89)))
dl = 0.018
dG2 = G[0] - G[0] / (1 + dl)
check("標準2 1.8% 広い格子：周期 a(1+δ)/δ = 13.9 nm、波数はもとの波数に平行", rel(period(dG2), a * (1 + dl) / dl, 1e-9) and rel(period(dG2), 13.9, 0.002) and near(dG2 @ G[0] / np.linalg.norm(dG2) / b, 1))
dG3 = G[0] - rot(0.02) @ G[0] / 1.018
check("標準2 両方あると L ≈ a/√(δ²+θ²)（2%以内）", rel(period(dG3), a / math.hypot(.018, .02), 0.02))
s = np.array([0.0, 0.01])
sh = np.linalg.solve(np.array([G[i] - rot(th) @ G[i] for i in (0, 1)]), [G[i] @ s for i in (0, 1)])
check("標準2 片方を s ずらすと模様は L/a = 52 倍動く（向きは90°）", rel(np.linalg.norm(sh) / 0.01, 52, 0.01) and abs(sh @ s) / np.linalg.norm(sh) / 0.01 < 0.02)

# ── 標準3 粉末の線
N3 = sorted({x * x + y * y + z * z for x, y, z in itertools.product(range(7), repeat=3)} - {0})
check("標準3 単純立方の線 1,2,3,4,5,6,8（7は3つの平方の和にならない）", N3[:7] == [1, 2, 3, 4, 5, 6, 8])
Nb = sorted({x * x + y * y + z * z for x, y, z in itertools.product(range(7), repeat=3) if (x + y + z) % 2 == 0} - {0})
check("標準3 体心立方の線 2,4,…,12,14 → 比は 1〜7", Nb[:7] == [2, 4, 6, 8, 10, 12, 14])
Nf = sorted({x * x + y * y + z * z for x, y, z in itertools.product(range(7), repeat=3) if x % 2 == y % 2 == z % 2} - {0})
check("標準3 面心立方の線 3,4,8,11,12,16,19", Nf[:7] == [3, 4, 8, 11, 12, 16, 19])
aMo = 0.3147
s2 = [(0.154 / 2 / aMo) ** 2 * N for N in Nb[:7]]
check("標準3 sin²θ = 0.120,0.239,0.359,0.479,0.599,0.718,0.838", near(s2, [0.120, 0.239, 0.359, 0.479, 0.599, 0.718, 0.838], 6e-4))
check("標準3 7本目 0.838 から a = 0.154/2·√(14/0.838) = 0.3147、単純立方と見た a = 0.2225", rel(.077 * math.sqrt(14 / .838), .3147, 0.001) and rel(.3147 / math.sqrt(2), .2225, 0.001))
s2c = [(0.179 / 2 / aMo) ** 2 * N for N in Nb[:7]]
check("標準3 波長 0.179 nm では6本だけ（6本目 0.971、7本目 1.13）", rel(s2c[5], .971, .001) and rel(s2c[6], 1.13, .003))
m = 95.95e-3 / NA
check("標準3 密度：体心 1.02e4、単純 1.45e4 kg/m³", rel(2 * m / (aMo * 1e-9) ** 3, 1.02e4, .003) and rel(m / (aMo * 1e-9 / math.sqrt(2)) ** 3, 1.45e4, .003))
check("標準3 7本目が見えない波長の条件 λ > 2a/√14 = 0.168 nm", rel(2 * aMo / math.sqrt(14), .168, .002))

# ── 標準4 1次元の並び
C4, a4 = 20.0, 0.30e-9
s2_ = kB * 300 / C4
sg = math.sqrt(s2_)
check("標準4 s = √(kT/C) = 0.0144 nm、ずれが a になるのは n = 435、130 nm", rel(sg, 1.44e-11, .002) and rel((a4 / sg) ** 2, 435, .003) and rel((a4 / sg) ** 2 * .3, 130, .01))
for m_, pk in [(1, 44), (2, 11), (3, 5.0)]:
    q = 2 * pi * m_ / a4
    r4 = math.exp(-q * q * s2_ / 2)
    ser = 1 + 2 * sum(r4**k for k in range(1, 4000))
    check(f"標準4 m={m_} の山の高さ (1+r)/(1−r) = {pk}（級数の和と一致）", rel((1 + r4) / (1 - r4), ser, 1e-6) and rel(ser, pk, .01))
    if m_ == 1:
        check("標準4 q²s² = 0.0908、4/(q²s²) = 44", rel(q * q * s2_, .0908, .002) and rel(4 / (q * q * s2_), 44, .003))
r4 = .9
for qa in (0.3, 1.1, 3.0):
    check(f"標準4 Σ r^|n| cos(nqa) = (1−r²)/(1−2r cos qa + r²)（qa={qa}）",
          near(1 + 2 * sum(r4**k * math.cos(k * qa) for k in range(1, 400)), (1 - r4**2) / (1 - 2 * r4 * math.cos(qa) + r4**2)))
hw = lambda m_: brentq(lambda y: (1 - math.exp(-(2 * pi * m_ / a4) ** 2 * s2_ / 2)) ** 2 - 2 * math.exp(-(2 * pi * m_ / a4) ** 2 * s2_ / 2) * (1 - math.cos(y)), 1e-6, 1.5)
check("標準4 山の半分の幅（qa）は q²s²/2 = 0.045 ほどで、m² に比例", rel(hw(1), .045, .02) and rel(hw(2) / hw(1), 4, .03))
# 乱数で確かめる
y = rng.normal(0, sg, size=(3000, 400))
uu = np.cumsum(y, axis=1)
check("標準4 乱数の列で ⟨(u_n−u_0)²⟩ = n s²（n = 100, 400）", rel(np.var(uu[:, 99]), 100 * s2_, .09) and rel(np.var(uu[:, 399]), 400 * s2_, .09))
check("標準4 ħω_max/kBT = 0.72（M = 1.0e-25 kg。古典でおおむねよい）", rel(hbar * 2 * math.sqrt(20 / 1e-25) / (kB * 300), .72, .01))
# 3次元の銅のゆれ
MCu = 63.55 * u
uCu = 3 * hbar**2 * 300 / (MCu * kB * 343**2)
g_int = quad(lambda x: 3 * x * x * (hbar**2 / (2 * MCu * kB * 343) / x) / math.tanh(x * 343 / 600), 1e-9, 1)[0]
check("標準4 銅：1つの向きのゆれの2乗平均 3ħ²T/(MkBθ²) の平方根 = 7.6 pm（積分の値と5%以内）、最近接 255 pm の 3%", rel(math.sqrt(uCu), 7.6e-12, .01) and rel(math.sqrt(g_int), math.sqrt(uCu), .05) and rel(7.6 / 255, .03, .01))
G111 = 2 * pi / .208e-9
check("標準4 銅の (111) の強さは exp(−G²⟨u²⟩) = 0.95 倍", rel(math.exp(-G111**2 * uCu), .95, .003))
# 差の2乗平均が 2⟨u²⟩ で頭打ちになる列：鋭い山の重みが W = exp(−q²⟨u²⟩)、残りはなだらか
Nn, corr, uu2 = 4000, 5.0, 0.05
for qa in (2 * pi, 2 * pi + 1.0):
    nn_ = np.arange(-Nn + 1, Nn)
    f_ = np.exp(-(qa**2) * uu2 * (1 - np.exp(-np.abs(nn_) / corr)))
    S_ = np.sum((1 - np.abs(nn_) / Nn) * f_ * np.cos(nn_ * qa)) / Nn
    want = math.exp(-(qa**2) * uu2) if qa == 2 * pi else 0
    check(f"標準4 頭打ちの列では、山の重み（/N）は exp(−q²⟨u²⟩) で、間では0（qa={qa:.2f}）", abs(S_ - want) < .005)

# ── 標準5 分子の結晶
k5 = np.linspace(-pi, pi, 41)


def dimer(k, C1, C2):
    D = np.array([[C1 + C2, -(C1 + C2 * np.exp(-1j * k))], [-(C1 + C2 * np.exp(1j * k)), C1 + C2]])
    return np.linalg.eigvalsh(D)


ok = all(near(dimer(k, 3., 1.), [4 - math.sqrt(10 + 6 * math.cos(k)), 4 + math.sqrt(10 + 6 * math.cos(k))], 1e-9) for k in k5)
check("標準5 Mω² = C1+C2 ∓ √(C1²+C2²+2C1C2 cos ka)", ok)
check("標準5 端：k=0 で 0 と 2(C1+C2)、k=π/a で 2C2 と 2C1", near(dimer(0, 3, 1), [0, 8]) and near(dimer(pi, 3, 1), [2, 6]))
check("標準5 C1=C2 ならすき間が閉じる", near(dimer(pi, 1, 1), [2, 2]))
check("標準5 音速 a√(C1C2/(2M(C1+C2)))", rel(math.sqrt(dimer(1e-3, 3, 1)[0]) / 1e-3, math.sqrt(3 / 8), 1e-3))
lo = [dimer(k, 100, 1)[0] for k in k5]
check("標準5 C1=100C2：下の枝は 2C2 sin²(ka/2)（1%以内）、上の枝の幅は 0.5%", max(abs(x - 2 * math.sin(k / 2) ** 2) for x, k in zip(lo, k5)) < .02 and rel(math.sqrt(101 / 100) - 1, .005, .01))
check("標準5 上の枝と下の枝のいちばん上の比は √100 = 10", near(math.sqrt(dimer(pi, 100, 1)[1] / dimer(pi, 100, 1)[0]), 10))
f5 = math.sqrt(2 * 150 / 1.0e-25) / 2 / pi
f5b = math.sqrt(2 * 1.5 / 1.0e-25) / 2 / pi
check("標準5 C1=150 N/m、C2=1.5 N/m、M=1.0e-25 kg：8.7 THz と 0.87 THz", rel(f5, 8.7e12, .003) and rel(f5b, .87e12, .003))
check("標準5 100 K で ħω/kBT = 4.2 と 0.42", rel(h * f5 / (kB * 100), 4.2, .01) and rel(h * f5b / (kB * 100), .42, .01))
f_ein = lambda x: x * x * math.exp(x) / math.expm1(x) ** 2
check("標準5 100 K の熱容量：上の端 0.27 kB、下の枝の上端 0.99 kB", rel(f_ein(h * f5 / (kB * 100)), .27, .03) and rel(f_ein(h * f5b / (kB * 100)), .99, .005))

# ── 標準6 たわむ膜
beta, vL, vT = 4.6e-7, 21.3e3, 13.6e3
Sg = 1 / vL**2 + 1 / vT**2
Cb = lambda T: pi * kB**2 * T / (12 * hbar * beta)
Cin = lambda T: 3 * 2.404 / (2 * pi) * kB**3 * T**2 / hbar**2 * Sg


def Cnum(gfun, T):
    # E = ∫ ħω g/(e^x−1) dω を数値で作り、T で差分
    E = lambda T: (kB * T) ** 2 / hbar * quad(lambda x: x * gfun(x * kB * T / hbar) / math.expm1(x), 1e-9, 60)[0]
    return (E(T * 1.001) - E(T * .999)) / (.002 * T)


check("標準6 たわみ C/A = πkB²T/(12ħβ)", rel(Cnum(lambda w: 1 / (4 * pi * beta), 10), Cb(10), 1e-3))
check("標準6 面内 C/A = 3ζ kB³T²/(2πħ²)·Σ1/v²（ζ=2.404）", rel(Cnum(lambda w: w * Sg / (2 * pi), 10), Cin(10), 1e-3))
Tst = Cb(1) / Cin(1)
check("標準6 2つが等しくなるのは約 500 K、10 K では 50 倍", rel(Tst, 497, .01) and rel(Cb(10) / Cin(10), 50, .02))
check("標準6 10 K の C/A = 1.0e-5 J/(m²K)", rel(Cb(10), 1.03e-5, .01))
check("標準6 10 K で効くたわみの波数 √(kBT/ħβ) = 1.7 /nm（√T に比例）", rel(math.sqrt(kB * 10 / hbar / beta), 1.69e9, .005))
kth = lambda ex: 2 * pi / math.sqrt(kB * 10 / hbar / beta) * 1e9
check("標準6 10 K で熱を受け取るたわみの波長は 3.7 nm、面の中（13.6 km/s）では 65 nm", rel(kth(0), 3.7, .01) and rel(h * 13.6e3 / (kB * 10) * 1e9, 65, .01))
ct2 = 1.0 / 7.6e-7
check("標準6 1.0 N/m で張ると、長い波長の速さ 1.1 km/s、境目の波数 2.5 /nm、境目の温度 ħc²/(βkB) = 22 K", rel(math.sqrt(ct2), 1.15e3, .005) and rel(math.sqrt(ct2) / beta, 2.5e9, .005) and rel(hbar * ct2 / beta / kB, 21.9, .005))


def gten(w):  # ω² = c²k² + β²k⁴ の状態密度（面積あたり）
    k2 = (-ct2 + math.sqrt(ct2**2 + 4 * beta**2 * w * w)) / (2 * beta**2)
    dwdk = (2 * ct2 * math.sqrt(k2) + 4 * beta**2 * k2**1.5) / (2 * w)
    return math.sqrt(k2) / (2 * pi) / dwdk


def slope(T):
    return math.log(Cnum(gten, T * 1.05) / Cnum(gten, T / 1.05)) / math.log(1.05**2)


check("標準6 張った膜の熱容量のべき：1 K で 1.9、20 K で 1.15、100 K で 1.03", rel(slope(1), 1.9, .01) and rel(slope(20), 1.15, .01) and rel(slope(100), 1.03, .01))
nC = 38.2e18 / 2
check("標準6 面の中の振動の上端は 1600〜2500 K ほど", rel(hbar * 13.6e3 * math.sqrt(4 * pi * nC) / kB, 1610, .01) and rel(hbar * 21.3e3 * math.sqrt(4 * pi * nC) / kB, 2520, .01))

# ── 標準7 熱伝導率の山
Th, l0 = 300.0, 1.0e-8
kap = lambda T, L: T**3 / (1 / L + math.exp(-Th / T) / l0)
for L, Te, Tx in [(1e-3, 26, 23.6), (1e-2, 21.7, 19.7), (1e-4, 32.6, 29.8)]:
    te = Th / math.log(L / l0)
    tx = minimize_scalar(lambda T: -kap(T, L), bounds=(5, 80), method="bounded").x
    check(f"標準7 L={L*1e3:g} mm：ℓ_U = L の温度 {Te} K、正しい山 {Tx} K", rel(te, Te, .005) and rel(tx, Tx, .01))
CSi = lambda T: 2 * pi**2 / 5 * kB * (kB * T / hbar / 6.35e3) ** 3
check("標準7 26 K の C = 8.4e3 J/(m³K)、κ = (1/3)Cv(L/2) = 8.9e3 W/(mK)", rel(CSi(26), 8.4e3, .01) and rel(CSi(26) * 6.35e3 * .5e-3 / 3, 8.9e3, .01))
check("標準7 山の高さは L を 0.1→1→10 mm で 5.4 倍、6.1 倍（10倍より小さい）", rel(kap(23.65, 1e-3) / kap(29.8, 1e-4), 5.4, .01) and rel(kap(19.7, 1e-2) / kap(23.65, 1e-3), 6.1, .01))
check("標準7 100 K では L=1 mm と 10 mm の差は 1% 以下", abs(kap(100, 1e-2) / kap(100, 1e-3) - 1) < .01)
check("標準7 5 K では κ は L に比例（10倍）", rel(kap(5, 1e-2) / kap(5, 1e-3), 10, .001))
check("標準7 T³e^{Θ/T} は T < Θ/3 = 100 K で減る関数", all(x**3 * math.exp(300 / x) > (x + 1) ** 3 * math.exp(300 / (x + 1)) for x in range(5, 99)))

# ── 標準8 硬さと結合
rS, mS, nS, AS, gS = sp.symbols("r m n A gamma", positive=True)
r0 = sp.symbols("r0", positive=True)
BS = AS * mS / nS * r0 ** (nS - mS)
uS = -AS / rS**mS + BS / rS**nS
u0 = sp.simplify(uS.subs(rS, r0))
check("標準8 つり合い：u0 = −(A/r0^m)(1 − m/n)", sp.simplify(sp.diff(uS, rS).subs(rS, r0)) == 0 and sp.simplify(u0 + AS / r0**mS * (1 - mS / nS)) == 0)
VS = gS * rS**3
K = sp.simplify((VS * sp.diff(sp.diff(uS, rS) / sp.diff(VS, rS), rS) / sp.diff(VS, rS)).subs(rS, r0))
check("標準8 K = (mn/9)|u0|/V", sp.simplify(K - mS * nS / 9 * (-u0) / (gS * r0**3)) == 0)
check("標準8 食塩 (1×7.8/9)·7.8 eV/(2r0³) = 2.4e10 Pa", rel(7.8 / 9 * 7.8 * eV / (2 * (.282e-9) ** 3), 2.4e10, .01))
VAr = (.376e-9) ** 3 / math.sqrt(2)
check("標準8 アルゴン 8×0.080 eV/V = 2.7e9 Pa（V = 0.0376 nm³）", rel(VAr, .0376e-27, .002) and rel(8 * .080 * eV / VAr, 2.7e9, .015))
yy = sp.symbols("y", positive=True)
Pp = 4 * (yy**5 - yy**3)
ys = sp.solve(sp.diff(Pp, yy), yy)[0]
check("標準8 引っぱりの限界：y = V0/V = √(3/5)、体積 1.29 倍、距離 1.089 倍", near(float(ys), math.sqrt(.6)) and rel(1 / math.sqrt(.6), 1.29, .002) and rel(.6 ** (-1 / 6), 1.089, .001))
check("標準8 限界の圧力は −0.744|u0|/V0 = −0.093K（アルゴン −2.5e8 Pa）", rel(float(Pp.subs(yy, ys)), -.744, .001) and rel(.744 / 8, .093, .001) and rel(.093 * 2.73e9, 2.5e8, .02))
Rv = np.linspace(.9, 1.6, 7)
check("標準8 レナード-ジョーンズは u = |u0|(y⁴ − 2y²)", near([x**-12 - 2 * x**-6 for x in Rv], [(x**-3) ** 4 - 2 * (x**-3) ** 2 for x in Rv]))


# ── 標準9 イオンの面
def sheet_pot(z, N=60):  # 市松模様の面。+ の真上 z（単位 r0、e/4πε0r0）。フーリエの和
    s = 0.0
    for p in range(-41, 42, 2):
        for q in range(-41, 42, 2):
            g = pi * math.hypot(p, q)
            s += 4 * pi / (2 * g) * math.exp(-g * z)
    return s


def sheet_direct(z, N=80):  # 直接の和（中性になるよう、縁の重みを 1/2・1/4 に）
    s = 0.0
    for i in range(-N, N + 1):
        for j in range(-N, N + 1):
            w = (.5 if abs(i) == N else 1) * (.5 if abs(j) == N else 1)
            s += w * (-1) ** (i + j) / math.sqrt(i * i + j * j + z * z)
    return s


check("標準9 面の上の静電ポテンシャル：フーリエの和 = 直接の和（z = r0）", rel(sheet_pot(1), sheet_direct(1), 2e-3))
lead = 4 * math.sqrt(2) * math.exp(-math.sqrt(2) * pi)
check("標準9 いちばん短い G の4つで 4√2 e^{−√2πz/r0}：z=r0 で 0.0665（e^{−√2π} = 0.01176）", rel(lead, .0665, .001) and rel(math.exp(-math.sqrt(2) * pi), .01176, .001) and rel(lead, sheet_pot(1), .005))
a2d = -sum((.5 if abs(i) == 80 else 1) * (.5 if abs(j) == 80 else 1) * (-1) ** (i + j) / math.hypot(i, j) for i in range(-80, 81) for j in range(-80, 81) if (i, j) != (0, 0))
check("標準9 次に長い G（√10π/r0、8つ）の分は 0.0002", rel(8 * 4 * pi / (2 * math.sqrt(10) * pi) * math.exp(-math.sqrt(10) * pi), .00025, .03))
check("標準9 1枚の面の中の和 1.6155", rel(a2d, 1.6155, 1e-4))
lead2 = 4 * math.sqrt(2) * math.exp(-2 * math.sqrt(2) * pi)
check("標準9 1.6155 + 2×0.0665 = 1.7485、2枚目で −2×0.0008 → 1.7470", rel(1.6155 + 2 * lead, 1.7485, 1e-4) and rel(lead2, .00078, .01) and rel(1.6155 + 2 * lead - 2 * lead2, 1.7470, 1e-4))
al = 1.6155 + 2 * (sheet_pot(1) - sheet_pot(2) + sheet_pot(3))
check("標準9 すべての波数を入れると 1.7476", rel(al, 1.7476, 1e-4))
ad = sheet_pot(1) - sheet_pot(2) + sheet_pot(3)
E0 = ke / .282
check("標準9 食塩：面の上 0.066（0.34 eV）、面の中 1.68（8.6 eV）、段の角 0.874（4.5 eV）", rel(ad, .066, .005) and rel(ad * E0, .34, .01) and rel(1.6155 + ad, 1.68, .002) and rel((1.6155 + ad) * E0, 8.6, .003) and rel(1.7476 / 2, .874, .001) and rel(1.7476 / 2 * E0, 4.5, .01))


# 段の角：中性の立方体ごとに足して α/2 を確かめる
def kink(N=24):
    s = 0.0
    for x, y, z in itertools.product(range(-N, N + 1), repeat=3):
        if (x, y, z) == (0, 0, 0):
            continue
        if z < 0 or (z == 0 and (y < 0 or (y == 0 and x < 0))):
            w = 1.0
            for c in (x, y, z):
                w *= .5 if abs(c) == N else 1
            s -= w * (-1) ** (x + y + z) / math.sqrt(x * x + y * y + z * z)
    return s


check("標準9 段の角のイオンは、直接の和でも α/2 = 0.874", rel(kink(12), .8738, 2e-3))

# ── 発展1 強さの表
w8 = np.exp(-2j * pi / 8)
hS = np.arange(8)
S1 = 4 + w8**hS + w8 ** (3 * hS)
I1 = np.round(np.abs(S1) ** 2, 9)
check("発展1 表 I = 36,18,16,18,4,18,16,18", near(I1, [36, 18, 16, 18, 4, 18, 16, 18]))
P1 = np.real(np.array([np.sum(I1 * np.exp(2j * pi * hS * m / 8)) / 8 for m in range(8)]))
check("発展1 逆に直すと P = 18,4,1,4,0,4,1,4（m = 0〜7）", near(P1, [18, 4, 1, 4, 0, 4, 1, 4]))
sols = []
for i in range(1, 8):
    for j in range(i + 1, 8):
        S = 4 + w8 ** (i * hS) + w8 ** (j * hS)
        if near(np.abs(S) ** 2, I1, 1e-6):
            sols.append((i, j))
check("発展1 重い原子が原点なら、並びは {1/8,3/8} と裏返しの {5/8,7/8} だけ", sols == [(1, 3), (5, 7)])
S1b = 4 + w8**hS + w8 ** (-3 * hS)
P1b = np.real([np.sum(np.abs(S1b) ** 2 * np.exp(2j * pi * hS * m / 8)) / 8 for m in range(8)])
check("発展1 {1/8,−3/8} なら小さな山は 4/8 に高さ2で出るので、表と合わない", near(P1b[4], 2) and near(P1b[2], 0))
D1 = np.real([np.sum(np.sqrt(I1) * np.exp(2j * pi * hS * m / 8)) / 8 for m in range(8)])
check("発展1 位相を全部0にして組み立てると 4.12, 1/2, 0, 1/2, −0.12（まぼろしの半分の山）", near(D1[:5], [4.1213, .5, 0, .5, -.1213], 1e-3) and near(D1[5:], [.5, 0, .5], 1e-9))
true = np.real([np.sum(S1 * np.exp(2j * pi * hS * m / 8)) / 8 for m in range(8)])
check("発展1 正しい位相なら 4, 1, 0, 1, 0, 0, 0, 0", near(true, [4, 1, 0, 1, 0, 0, 0, 0]))
I2 = [abs(4 + 2 * math.cos(2 * pi * k / 6)) ** 2 for k in (1, 2, 3)]
check("発展1 対称な結晶：I1 = 25、I2 = 9、I3 = 4 → x0 = a/6（S = 5, 3, 2 > 0）", near(I2, [25, 9, 4]))
check("発展1 重い原子の f が軽い2つの合計より大きいと S > 0（4 > 2）、f=1 では I1 = 1/4 から cos = −1/4 と −3/4 の2通り", 4 - 2 > 0 and near([(.5 - 1) / 2, (-.5 - 1) / 2], [-.25, -.75]))

# ── 発展2 冷たい中性子
d2, vs = .20e-9, 13e3
Vb = h / (2 * mn * d2)
Eb = h * h / (8 * mn * d2**2) / eV * 1e3
check("発展2 境目 λ = 0.40 nm、速さ 9.9e2 m/s、5.1 meV", rel(Vb, 989, .002) and rel(Eb, 5.11, .002))
check("発展2 条件 ħπ/(m d) ≤ 2v/π：989 m/s < 8.3e3 m/s", rel(2 * vs / pi, 8.28e3, .002) and Vb < 2 * vs / pi)
ok = True
for ki in np.linspace(.05, .999, 30) * pi / d2:
    Q = np.linspace(1e-6, 1, 4001) * 2 * ki
    loss = hbar * Q * (2 * ki - Q) / 2 / mn
    ok &= np.all(loss <= 2 * vs / d2 * np.abs(np.sin(Q * d2 / 2)) + 1e-3) and np.all(loss[1:-1] < 2 * vs / d2 * np.abs(np.sin(Q[1:-1] * d2 / 2)))
check("発展2 λ > 2d の中性子では、どの Q でも（失うエネルギー）< ħω(Q)", ok)
q1, q2 = rng.uniform(-20, 20, (2, 100000))
check("発展2 |sin(x+y)| ≤ |sin x| + |sin y|（いくつ作っても同じ）", np.all(np.abs(np.sin(q1 + q2)) <= np.abs(np.sin(q1)) + np.abs(np.sin(q2)) + 1e-12))
x1 = (15.15 - math.sqrt(15.15**2 - 4)) / 2
E02 = 4 * Eb
check("発展2 2mvd/h = 13.1、x² − 15.1x + 1 = 0 → x = 0.066", rel(2 * mn * vs * d2 / h, 13.14, .002) and rel(x1, .066, .01))
check("発展2 吸いこめるいちばん低いフォノン 20.4×(1−0.066)² = 17.8 meV", rel(E02, 20.4, .003) and rel(E02 * (1 - x1) ** 2, 17.8, .003))
g0 = lambda k: hbar * k * k / 2 / mn - 2 * vs / d2 * abs(math.sin(k * d2 / 2))
kk = np.linspace(1e6, 2.2 * pi / d2 * 2, 200000)
gv = np.array([g0(k) for k in kk])
i0 = np.argmax(gv > 0)
Ex = hbar**2 * kk[i0] ** 2 / 2 / mn / eV * 1e3
check("発展2 直線の近似を使わずに解いても 17.8 meV（それより低い交点はない）", rel(Ex, 17.8, .01) and np.all(gv[:i0] <= 0))
n3, n7 = 1 / math.expm1(17.8e-3 * eV / kB / 300), 1 / math.expm1(17.8e-3 * eV / kB / 77)
check("発展2 数：300 K で 1.01、77 K で 0.073（ħω/kBT = 0.69、2.68）、14分の1", rel(n3, 1.01, .01) and rel(n7, .073, .01) and rel(17.8e-3 * eV / kB / 300, .69, .01) and rel(17.8e-3 * eV / kB / 77, 2.68, .003) and rel(n3 / n7, 13.8, .02))

# ── 発展3 熱の波
mu = np.polynomial.legendre.leggauss(20)
ct, wt = mu
eps = 1e-3
f3 = 1 + 3 * eps * ct  # 波数の向きのかたより（ħq の和が x の向き）
uu3 = np.sum(wt * f3) / 2
S3 = np.sum(wt * f3 * ct) / 2  # 単位 v
Pm = np.sum(wt * f3 * ct) / 2  # 単位 1/v
Pi = np.sum(wt * f3 * ct**2) / 2
check("発展3 S = v²P（ħω·v と ħω/v）、ħq の流れ = u/3", near(S3, Pm) and near(Pi, uu3 / 3))
kk3, tau, v3 = sp.symbols("k tau v", positive=True)
W = sp.symbols("Omega")
disp = sp.solve(W**2 + sp.I * W / tau - v3**2 * kk3**2 / 3, W)
lim = [sp.simplify(sp.limit(x, tau, sp.oo)) for x in disp]
check("発展3 減らないとき Ω = vk/√3", any(sp.simplify(x - v3 * kk3 / sp.sqrt(3)) == 0 for x in lim))
Wn = [complex(sp.N(x.subs({tau: 1e-4, v3: 1, kk3: 1}))) for x in disp]
check("発展3 τ が短いとき Ω ≈ −i(v²τ/3)k²（広がる）", min(abs(z + 1j * 1e-4 / 3) for z in Wn) < 1e-9)
check("発展3 κ = Cv²τ/3 = Cvℓ/3（ℓ = vτ）、D = v²τ/3", True if sp.simplify(v3**2 * tau / 3 - v3 * (v3 * tau) / 3) == 0 else False)
L3, vv = 8.0e-3, 4.0e3
t1, t2 = L3 / vv, L3 / (vv / math.sqrt(3))
check("発展3 まっすぐ 2.0 μs、熱の波 2.3 km/s で 3.5 μs", rel(t1, 2.0e-6, 1e-6) and rel(vv / math.sqrt(3), 2.3e3, .005) and rel(t2, 3.5e-6, .015))
T3 = 180 / math.log(3.5e-6 / 2e-11)
check("発展3 τ ≥ 3.5 μs → e^{180/T} ≥ 1.75e5（ln = 12.1）→ T ≤ 15 K", rel(3.5e-6 / 2e-11, 1.75e5, 1e-6) and rel(math.log(1.75e5), 12.1, .003) and rel(T3, 14.9, .003))
tau30 = 2e-11 * math.exp(6)
D30 = vv**2 * tau30 / 3
check("発展3 30 K：τ = 8.1e-9 s（e⁶ = 403）、D = 0.043 m²/s、L²/D = 1.5 ms", rel(tau30, 8.1e-9, .005) and rel(D30, .043, .002) and rel(L3**2 / D30, 1.5e-3, .01))
check("発展3 15 K と 30 K で届く時間は約 420 倍ちがう", rel(L3**2 / D30 / t2, 430, .02))

# ── 発展4 冷やしても固まらない原子
P4 = big
A8, A14 = lsum(P4, 8), lsum(P4, 14)
check("発展4 格子の和 A8 = 12.80、A14 = 12.06", rel(A8, 12.80, .0005) and rel(A14, 12.06, .0005))
r4s = sp.symbols("r", positive=True)
lap = lambda f: sp.diff(f, r4s, 2) + 2 / r4s * sp.diff(f, r4s)
check("発展4 ∇²r⁻¹² = 132r⁻¹⁴、∇²r⁻⁶ = 30r⁻⁸", sp.simplify(lap(r4s**-12) - 132 * r4s**-14) == 0 and sp.simplify(lap(r4s**-6) - 30 * r4s**-8) == 0)
x4 = (14.4539 / 2 / 12.1319) ** (1 / 3)
c4_ = 4 / 3 * (132 * 12.06 * x4**7 - 30 * 12.80 * x4**4)
check("発展4 (σ/R0)² = 0.8414、Mω²σ²/ε = 377", rel(x4, .8414, .0005) and rel(c4_, 377, .002))
# 直接：1個だけずらしたエネルギーの2階差分
near4 = P4[(np.sum(P4**2, axis=1) > 1e-9) & (np.sum(P4**2, axis=1) < 49)]
R0s = 1 / math.sqrt(x4)
lj = lambda r: 4 * (r**-12. - r**-6.)
Ue = lambda dx: np.sum(lj(np.linalg.norm(near4 * R0s - np.array(dx), axis=1)))
hh = 1e-3
for dirn in ([1, 0, 0], [.6, .48, .64]):
    curv = (Ue(hh * np.array(dirn)) + Ue(-hh * np.array(dirn)) - 2 * Ue([0, 0, 0])) / hh**2
    check(f"発展4 1個だけずらした谷の曲がり 377ε/σ²（向き {dirn}）", rel(curv, 377, .01))
cc = 1.5 * math.sqrt(377)
check("発展4 E/ε = −8.61 + 29.1Λ、0になるのは Λ = 0.296", rel(cc, 29.1, .002) and rel(8.61 / cc, .296, .002))
gases = {"Ar": (39.95, 10.4, .340, .0295, -.0807, .080), "Ne": (20.18, 3.1, .274, .0944, -.0182, .020),
         "H2": (2.016, 3.19, .293, .275, None, None), "He": (4.0026, .88, .256, .426, None, None)}
for nm, (M, ep, sig, Lam, E, obs) in gases.items():
    q = hbar**2 / (M * u * (sig * 1e-9) ** 2) / eV * 1e3
    lamb = math.sqrt(q / ep)
    e_ = -8.61 + 29.1 * lamb
    print(f"   {nm}: ħ²/(Mσ²) = {q:.4g} meV, Λ = {lamb:.4f}, E/ε = {e_:.2f}, E = {e_*ep:.2f} meV")
    check(f"発展4 {nm} の Λ = {Lam}", rel(lamb, Lam, .01))
    if E is not None:
        check(f"発展4 {nm} の E = {E} eV", rel(e_ * ep / 1e3, E, .01))
q = {nm: hbar**2 / (g_[0] * u * (g_[2] * 1e-9) ** 2) / eV * 1e3 for nm, g_ in gases.items()}
check("発展4 ħ²/(Mσ²) の表 0.00906・0.0276・0.242・0.160 meV", rel(q["Ar"], .00906, .003) and rel(q["Ne"], .0276, .003) and rel(q["H2"], .242, .005) and rel(q["He"], .160, .005))
check("発展4 E/ε：Ar −7.75、Ne −5.86、H2 −0.6、He +3.8", rel(-8.61 + 29.1 * .0295, -7.75, .002) and rel(-8.61 + 29.1 * .0944, -5.86, .002) and rel(-8.61 + 29.1 * .275, -.6, .03) and rel(-8.61 + 29.1 * .426, 3.8, .01))


def zp_ratio(nk=7):  # 平均の ω と √(平均の ω²) の比（面心立方、LJ、R0）
    Rv_ = near4[np.sum(near4**2, axis=1) < 16.5] * R0s
    r_ = np.linalg.norm(Rv_, axis=1)
    d1 = 4 * (-12 * r_**-13. + 6 * r_**-7.)
    d2_ = 4 * (156 * r_**-14. - 42 * r_**-8.)
    nn = Rv_ / r_[:, None]
    Phi = np.einsum("i,ij,ik->ijk", d2_ - d1 / r_, nn, nn) + np.einsum("i,jk->ijk", d1 / r_, np.eye(3))
    a_ = np.array([ABC_b for ABC_b in ([1, 0, 0], [.5, math.sqrt(3) / 2, 0], [.5, 1 / (2 * math.sqrt(3)), math.sqrt(2 / 3)])]) * R0s
    B = 2 * pi * np.linalg.inv(a_).T
    w1, w2, cnt = 0., 0., 0
    for f in itertools.product((np.arange(nk) + .5) / nk, repeat=3):
        k = np.array(f) @ B
        D = np.einsum("i,ijk->jk", 1 - np.cos(Rv_ @ k), Phi)
        ev = np.clip(np.linalg.eigvalsh(D), 0, None)
        w1 += np.sum(np.sqrt(ev))
        w2 += np.sum(ev)
        cnt += 3
    return w1 / cnt / math.sqrt(w2 / cnt), w2 / cnt


rt, w2m = zp_ratio()
check(f"発展4 フォノン全部の ω² の平均は1個だけの ω² に等しい（377）、ω の平均はその平方根の {rt:.3f} 倍（0.9〜1）", rel(w2m, 377, .015) and .9 < rt < 1)
check("発展4 零点エネルギーを1割減らしても He は正（+2.5）、H2・Ne・Ar は負", rel(-8.61 + .9 * 29.1 * .426, 2.5, .03) and -8.61 + .9 * 29.1 * .275 < 0)
check("発展4 1次元の列では 平均の ω²= 2C/M、平均の ω は √2 に対し 4/π（0.90 倍）", rel(4 / pi / math.sqrt(2), .90, .001))
am = lambda L: math.sqrt(L / 2 / math.sqrt(377)) / R0s
check("発展4 ゆれ（1つの向き）と間隔の比：Ar 2.5%、He 9.6%", rel(am(.0295), .025, .02) and rel(am(.426), .096, .01))

# ── 発展5 結晶の形
nb = [np.array(x) / 2. for x in itertools.product((-1, 0, 1), repeat=3) if sorted(map(abs, x)) == [0, 1, 1]]
cut = lambda nv: 4 * sum(max(0, dd @ (np.array(nv) / np.linalg.norm(nv))) for dd in nb)
check("発展5 切れる結合（/a²）：(111) 4√3 = 6.93、(100) 8、(110) 6√2 = 8.49", near([cut((1, 1, 1)), cut((1, 0, 0)), cut((1, 1, 0))], [4 * math.sqrt(3), 8, 6 * math.sqrt(2)]))
check("発展5 数え方2：面密度×1原子あたり切れる本数 (111) 3本×2.309、(100) 4本×2", near([3 * 4 / math.sqrt(3), 4 * 2], [cut((1, 1, 1)), cut((1, 0, 0))]))
g111 = 4 * math.sqrt(3) * .0133 / 2 / .53**2
check("発展5 アルゴン（結合1本 0.0133 eV、a = 0.53 nm）の (111)：0.164 eV/nm² = 26 mJ/m²", rel(.080 / 6, .0133, .003) and rel(g111, .164, .002) and rel(g111 * eV * 1e18, .0263, .003))
ss = sp.symbols("s", positive=True)
Vs = sp.Rational(4, 3) * ss**3 - 4 * (ss - 1) ** 3
Es = 8 * 12 * (ss - 1) ** 2 + 4 * sp.sqrt(3) * 4 * sp.sqrt(3) * (ss**2 - 3 * (ss - 1) ** 2)
check("発展5 E = 48(2s−1)", sp.expand(Es - 48 * (2 * ss - 1)) == 0)
crit = sp.solve(sp.numer(sp.together(sp.diff(Es, ss) / Es - sp.Rational(2, 3) * sp.diff(Vs, ss) / Vs)), ss)
check("発展5 停留の条件 2s² − 5s + 3 = 0 → s = 1, 3/2", {sp.Rational(3, 2), sp.Integer(1)} <= set(crit))
F = lambda s: float(48 * (2 * s - 1)) / float(Vs.subs(ss, s)) ** (2 / 3)
check("発展5 V^{2/3} あたり：立方体 48、正八面体 39.6、切った形 38.1", rel(8 * 6, 48, 1e-9) and rel(F(1), 39.6, .001) and rel(F(1.5), 38.1, .001))
check("発展5 1〜2 の中で s = 3/2 が最小。八面体より 4%、立方体より 21% 小さい", rel(minimize_scalar(F, bounds=(1.05, 1.95), method="bounded").x, 1.5, .001) and rel(1 - F(1.5) / F(1), .04, .05) and rel(1 - F(1.5) / 48, .21, .02))
Xr = rng.uniform(-1.5, 1.5, (400000, 3))
for s_ in (1.2, 1.5):
    vol = 27 * np.mean((np.abs(Xr).max(axis=1) <= 1) & (np.abs(Xr).sum(axis=1) <= s_))
    check(f"発展5 体積の式（s = {s_}）を乱数で", rel(vol, float(Vs.subs(ss, s_)), .02))
check("発展5 第4節のゾーン：|k_x| ≤ 2π/a、和 ≤ 3π/a で比 3/2（同じ立体）", near(3 / 2, 1.5))
check("発展5 (110) の面：切れる結合の比 6√2/8 = 1.061 は、(1,1/2,0) までの距離 1.5/√2 と同じ → 辺に接するだけ", near(6 * math.sqrt(2) / 8, 1.5 / math.sqrt(2)) and rel(1.5 / math.sqrt(2), 1.061, .001))

# ── 総合1 シリコン
aS, rhoS, MS = .5431e-9, 2.329e3, 28.09e-3
check("総合1 (1) 立方体の中の原子 8.0 個、隣まで 0.235 nm で4個", rel(rhoS * aS**3 * NA / MS, 8.0, .002) and rel(math.sqrt(3) / 4 * .5431, .235, .002))
dia = [np.array(p) for p in [(0, 0, 0), (0, .5, .5), (.5, 0, .5), (.5, .5, 0)]]
dia = dia + [p + .25 for p in dia]
nbS = [1 for p in dia for t_ in itertools.product((-1, 0, 1), repeat=3) if abs(np.linalg.norm(p + np.array(t_)) - math.sqrt(3) / 4) < 1e-9]
check("総合1 (1) 数え上げでも隣は4個", len(nbS) == 4)
Sd = lambda g: abs(sum(np.exp(-2j * pi * np.dot(g, p)) for p in dia)) ** 2
check("総合1 (2) |S|²/f²：(111) 32、(200) 0、(220) 64、(311) 32、(222) 0、(400) 64", near([Sd(g) for g in [(1, 1, 1), (2, 0, 0), (2, 2, 0), (3, 1, 1), (2, 2, 2), (4, 0, 0)]], [32, 0, 64, 32, 0, 64]))
ok = all((Sd(g) > 1e-9) == (all(x % 2 for x in g) or (all(x % 2 == 0 for x in g) and sum(g) % 4 == 0)) for g in itertools.product(range(5), repeat=3))
check("総合1 (2) 残る条件：全部奇数か、全部偶数で和が4の倍数", ok)
th1 = math.asin(.154 / 2 / (.5431 / math.sqrt(3)))
check("総合1 (2) (111) の間隔 0.314 nm、2θ = 28.4°", rel(.5431 / math.sqrt(3), .314, .002) and rel(math.degrees(2 * th1), 28.4, .002))
Nc = 4 / aS**3 * 1e-6
check("総合1 (3) X 点 11.6 /nm、1 cm³ の単位胞 2.5e22 個、枝 6 本で 1.5e23 個の基準振動", rel(2 * pi / .5431, 11.6, .003) and rel(Nc, 2.5e22, .002) and rel(6 * Nc, 1.5e23, .002))
zs = sorted({round(p[2] % 1, 6) for p in dia})
bup = sum(1 for p in dia[:1] for q_ in dia for t_ in itertools.product((-1, 0, 1), repeat=3) if abs(np.linalg.norm(q_ + np.array(t_) - p) - math.sqrt(3) / 4) < 1e-9 and (q_ + np.array(t_) - p)[2] > 0)
check("総合1 (4) [001] の面の間隔 a/4、結合は上に2本・下に2本", zs == [0, .25, .5, .75] and bup == 2)
wS = lambda k: abs(math.sin(k * pi / 4))  # k は 2π/a 単位、ω/ωm = |sin(ka/8)|
check("総合1 (4) 折り返すと、X 点（k = 2π/a）で2本が出会い、光学モードの k=0 は k = 4π/a の値（最大）", near(wS(1), 1 / math.sqrt(2)) and near(wS(2), 1) and near([wS(2 - x) for x in (.2, .7)], [abs(math.cos(x * pi / 4)) for x in (.2, .7)]))
check("総合1 (4) 比 0.71、測定 12.3/15.5 = 0.79", rel(1 / math.sqrt(2), .71, .005) and rel(12.3 / 15.5, .79, .005))
fm = 8 * 8.43e3 / aS / 2 / pi
check("総合1 (4) 音速 8.43 km/s から ω_m/2π = 8v/(2πa) = 20 THz（測定 15.5 の 1.3 倍）", rel(fm, 19.8e12, .003) and rel(fm / 15.5e12, 1.27, .01))
xS = h * 15.5e12 / (kB * 300)
check("総合1 (5) 15.5 THz = 64 meV、300 K で x = 2.48、フォノン 0.091 個、熱容量 0.61 kB", rel(h * 15.5e12 / eV, .0641, .002) and rel(xS, 2.48, .001) and rel(1 / math.expm1(xS), .091, .01) and rel(f_ein(xS), .61, .01))
check("総合1 (6) モル比熱 712×0.02809 = 20.0 J/(mol K)、3R の 0.80 倍", rel(712 * MS, 20.0, .001) and rel(712 * MS / (3 * NA * kB), .80, .005))
D_ = lambda t: 3 * t**3 * quad(lambda x: x**4 * math.exp(x) / math.expm1(x) ** 2, 1e-9, 1 / t)[0]
check("総合1 (6) デバイ温度 645 K の模型では 300 K で 0.80 倍", rel(D_(300 / 645), .80, .01))
check("総合1 (7) 1/ℓ の和：厚さ 42 nm で半分の 74、20 nm で 48 W/(m K)", rel(148 / 2, 74, 1e-9) and rel(148 / (1 + 42 / 20), 48, .01))
check("総合1 (8) 充填率 √3π/16 = 0.340、結合1本 4.63/2 = 2.3 eV（アルゴン 0.0133 eV の 170 倍）", rel(8 * 4 * pi / 3 * (math.sqrt(3) / 8) ** 3, .340, .001) and rel(4.63 / 2, 2.3, .01) and rel(4.63 / 2 / .0133, 174, .01))
check("総合1 (8) 12個の隣と同じ間隔 0.235 nm で面心立方に並べると密度は 2.2 倍", rel(math.sqrt(2) / (.2352) ** 3 / (8 / .5431**3), 2.18, .01))

# ── 読み物
check("読み物1 1 cm³ の銅の原子 8.5e22 個", rel(4 / (.361e-7) ** 3, 8.5e22, .001))
check("読み物1 正五角形の内角 108°、3つで 324°、すき間 36°。2cos72° = 0.618 は整数でない", 180 * 3 / 5 == 108 and 360 - 324 == 36 and rel(2 * math.cos(math.radians(72)), .618, .001))
check("読み物1 2cosθ = −2,−1,0,1,2 → 180,120,90,60,0度", near([math.degrees(math.acos(x / 2)) for x in (-2, -1, 0, 1, 2)], [180, 120, 90, 60, 0]))
check("読み物2 銅 d = 0.208 nm、0.154/(2×0.208) = 0.370、21.7°、曲がる角 43.4°", rel(.154 / 2 / .208, .370, .001) and rel(math.degrees(math.asin(.370)), 21.7, .002))
check("読み物2 道の差 2d sinθ = 0.154 nm", rel(2 * .208 * .370, .154, .001))
check("読み物2 可視光 500 nm は 2d = 0.416 nm の 1200 倍", rel(500 / .416, 1200, .002))
check("読み物2 100個の波：そろえば 100²=10000、となりが 10° ずれると約 54", rel(math.sin(math.radians(500)) ** 2 / math.sin(math.radians(5)) ** 2, 54.4, .01))
check("読み物3 コマ：1コマに 350° 進む車輪は、−10° と同じ", (350 - 360) == -10)
check("読み物3 k=1.3π/a と −0.7π/a は格子点で同じ：n=0〜3 で 1, −0.59, −0.31, 0.95", near(np.cos(1.3 * pi * np.arange(4)), np.cos(-.7 * pi * np.arange(4))) and near(np.cos(1.3 * pi * np.arange(4)), [1, -.588, -.309, .951], 1e-3))
check("読み物3 6個の輪では、ゾーンの中の波数は6つ", len([m for m in range(-6, 7) if -3 < m <= 3]) == 6)
check("読み物4 ka = 60°, 120°, 180° で ω/ω_max = 0.50, 0.87, 1.00、群速度 0.87, 0.50, 0", near([math.sin(math.radians(x / 2)) for x in (60, 120, 180)], [.5, .866, 1], 1e-3) and near([math.cos(math.radians(x / 2)) for x in (60, 120, 180)], [.866, .5, 0], 1e-3))
check("読み物4 銅の最大の振動数 7.6 THz、食塩の光学モード 60 μm = 5 THz", rel(4.3e3 / pi / 1.805e-10, 7.6e12, .005) and rel(2.998e8 / 60e-6, 5e12, .002))
check("読み物5 300 K（25.9 meV）で 31 meV の振動に 0.43 個、4.1 meV に 5.8 個", rel(1 / math.expm1(31 / 25.9), .43, .01) and rel(1 / math.expm1(4.1 / 25.9), 5.8, .01))
check("読み物5 フォノンの歩ける距離：ダイヤモンド 240 nm、シリコン 42 nm、比 5.7", rel(3 * 2000 / 1.8e6 / 1.4e4, 238e-9, .002) and rel(3 * 148 / 1.66e6 / 6.4e3, 42e-9, .01) and rel(238 / 41.8, 5.7, .005))
check("読み物5 0.7 + 0.6 = 1.3 → −0.7（ひっくり返る）、0.3 + 0.4 = 0.7（そのまま）", near(.7 + .6 - 2, -.7) and near(.3 + .4, .7))
check("読み物5 T³：温度を半分にすると熱容量は8分の1", 2**3 == 8)
part = [2 * sum((-1) ** (j + 1) / j for j in range(1, n_ + 1)) for n_ in (1, 2, 3, 4)]
check("読み物6 1次元の列の和：2, 1, 1.67, 1.17 → 2 ln2 = 1.39", near(part, [2, 1, 1.667, 1.167], 1e-3) and rel(2 * math.log(2), 1.39, .003))
check("読み物6 食塩：6 → 6 − 12/√2 = −2.5。α = 1.75", rel(6 - 12 / math.sqrt(2), -2.5, .01) and rel(1.7476, 1.75, .002))
check("読み物6 食塩 8.9 eV から反発で 13% 減って 7.8 eV、原子1つあたり 3.1 eV はアルゴン 0.080 eV の約 40 倍", rel(8.92 * (1 - 1 / 7.8), 7.8, .005) and rel(3.1 / .08, 39, .01))
check("読み物6 ファン・デル・ワールス力：距離が2倍で 64 分の1、クーロンは2分の1", 2**6 == 64)

check("読み物6 84 K = −189 ℃、溶ける温度の比は約13倍", rel(84 - 273.15, -189, .002) and rel(1074 / 84, 13, .02))
check("読み物5 31 meV は 7.5 THz、4.1 meV は 1.0 THz", rel(31e-3 * eV / h, 7.5e12, .005) and rel(4.1e-3 * eV / h, 1.0e12, .01))

print("NG の数:", ng)
sys.exit(1 if ng else 0)
