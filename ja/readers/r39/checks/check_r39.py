#!/usr/bin/env python3
"""読み物 第39巻「量子力学Ⅱ」の検算。本文と図に出した数と式を、本文とは別に計算し直す。
図の式は readers/r39/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
束縛状態と許される帯は、つなぎの式とは別に、シュレディンガー方程式を差分で解いた値とも照らす。
使い方: python3 -B ja/readers/r39/checks/check_r39.py   （各行が OK なら合格）"""
import cmath
import math
import pathlib
import re

import numpy as np
import sympy as sp

ok_all = True
HERE = pathlib.Path(__file__).resolve().parent.parent
FIGS = (HERE / "figs.typ").read_text()
TEXT = {f.stem: f.read_text() for f in HERE.glob("*.typ")}
HB, ME, EV, KB = 1.054571817e-34, 9.1093837e-31, 1.602176634e-19, 1.380649e-23
H = HB**2 / (2 * ME) / EV * 1e18  # ℏ²/(2m)（eV·nm²）
pi = math.pi


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(a, b, rel=1e-9):
    return abs(a - b) <= rel * max(abs(a), abs(b), 1e-300)


def says(ch, *ss):
    """本文に、その言葉が書いてある（数を直したときに、検算とずれないように）"""
    return all(s in TEXT[ch] for s in ss)


def wn(e):
    return math.sqrt(e / H)  # 波数（1/nm）


def root(f, a, b):
    fa = f(a)
    for _ in range(200):
        m = (a + b) / 2
        if (f(m) > 0) == (fa > 0):
            a = m
        else:
            b = m
    return (a + b) / 2


# ── 図の番号と見取り図 ───────────────────────────────
seg = FIGS[FIGS.index("let tag(p, n)"):FIGS.index("#let figmap =")]
tags = sorted({int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", seg)})
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])
check("図の数：本文の図は 16（見取り図と合わせて 17）", len(set(re.findall(r"#let (fig\d\d) =", FIGS))) == 16)
for f in sorted(HERE.glob("ch[0-9].typ")):
    t = f.read_text()
    nos = re.findall(r"#zu\(\[(\d\.\d)\], (fig\d\d)", t)
    body = re.sub(r"#zu\(\[[^\n]*", "", t)
    check(f"{f.name}：図の番号と中身の名前が合い、本文で触れている", nos and all(a.replace(".", "") == b[3:] for a, b in nos) and all(re.search(rf"図{a}|図 {a}", body) for a, _ in nos))
check("図の定数 ℏ²/(2m) = 0.0381 eV·nm²", round(H, 4) == 0.0381 and "#let H = 0.0381" in FIGS)

# ── 第1章 ─────────────────────────────────────────
q = math.sqrt((1.0 - 0.64) / 1.0)
check("第1章 運動エネルギー 0.36 eV、波数 0.6 倍、波長 約1.7倍", near(q, 0.6) and round(1 / q, 1) == 1.7 and says("ch1", "0.36 eV", "約1.7倍"))
r, t = sp.symbols("r t")
sol = sp.solve([1 + r - t, 1 - r - sp.Rational(3, 5) * t], [r, t])
check("第1章 値と傾きをそろえると r = 1/4、t = 1.25", sol[r] == sp.Rational(1, 4) and sol[t] == sp.Rational(5, 4))
k, kp = sp.symbols("k kp", positive=True)
s2 = sp.solve([1 + r - t, k * (1 - r) - kp * t], [r, t])
check("第1章 R = ((k − k′)/(k + k′))²", sp.simplify(s2[r] ** 2 - ((k - kp) / (k + kp)) ** 2) == 0)
check("第1章 R + T = 1（T = (k′/k)t²）", sp.simplify(s2[r] ** 2 + kp / k * s2[t] ** 2 - 1) == 0)
check("第1章 1/16 は約6%、100個のうち約6個", round(100 / 16) == 6)
check("第1章 1.25² ≈ 1.56、× 0.6 ≈ 0.94 = 15/16", round(1.25**2, 2) == 1.56 and near(1.25**2 * 0.6, 15 / 16) and round(15 / 16, 2) == 0.94)


def rstep(e):
    if e <= 1:
        return 1.0
    s = math.sqrt(1 - 1 / e)
    return ((1 - s) / (1 + s)) ** 2


check("第1章 段の高さの10倍なら 0.07%", round(100 * rstep(10), 2) == 0.07)
check("図1.2 印の点 E/V0 = 1/0.64 で R = 1/16、R は E とともに減る", near(rstep(1 / 0.64), 1 / 16) and all(rstep(1 + 0.05 * i) > rstep(1.05 + 0.05 * i) for i in range(60)))
check("図1.1 山：高さ 1/4 と 1.25、速さと幅は 1/0.6 倍、進んだ時間は同じ（2.4 と 2.4/0.6）", "h / 4 * g(x, J - 2.4, 0.4)" in FIGS and "1.25 * h * g(x, J + 2.4 / 0.6, 0.4 / 0.6)" in FIGS)
# ロープの山：つなぎ目で値と傾きが続く（来る山 f(τ)、はね返る山 f/4、進む山 1.25f、速さ 1 と 1/0.6）
f = lambda u: math.exp(-u * u)  # noqa: E731
df = lambda u: -2 * u * math.exp(-u * u)  # noqa: E731
check("図1.1 ロープ：つなぎ目で高さと傾きがそろう", all(near(f(u) + f(u) / 4, 1.25 * f(u)) and near(-df(u) + df(u) / 4, -0.6 * 1.25 * df(u)) for u in (-1.0, -0.3, 0.4, 0.9)))
kap = wn(0.25)
check("第1章 0.25 eV 足りない：しみ出す深さ 約 0.39 nm", round(1 / kap, 2) == 0.39 and says("ch1", "0.39 nm"))
check("図1.3 深さ 1/κ で、見つかりやすさは入口の約7分の1", round(1 / math.exp(-2 * kap * (1 / kap))) == 7)
check("第1章 1/e ≈ 0.37", round(1 / math.e, 2) == 0.37)
k1 = wn(1.0)
d = math.atan(kap / k1)
check("図1.3 κ/k = 0.5、境目の値 4cos²δ = 3.2 で、つながる", near(kap / k1, 0.5) and near(4 * math.cos(d) ** 2, 3.2))
check("図1.3 傾きもつながる（−4k sin 2δ = −2κ·3.2）", near(-4 * k1 * math.sin(2 * d), -2 * kap * 3.2))


# ── 第2章 ─────────────────────────────────────────
def barrier(E, V, a):
    """壁の両端で値と傾きをそろえる連立方程式を、そのまま解く。戻り値は r、壁の中の係数 A, B、t"""
    kk = wn(E)
    kc = cmath.sqrt((V - E) / H)
    e1, e2 = cmath.exp(kc * a), cmath.exp(-kc * a)
    M = np.array([[-1, 1, 1, 0], [1j * kk, kc, -kc, 0], [0, e1, e2, -1], [0, kc * e1, -kc * e2, -1j * kk]], dtype=complex)
    return np.linalg.solve(M, np.array([1, 1j * kk, 0, 0], dtype=complex)), kc


(x, kc) = barrier(1.0, 1.25, 0.59)
T59 = abs(x[3]) ** 2
check(f"第2章 1.25 eV・0.59 nm の壁：T = {T59:.3f} → 100個のうち、およそ12個", round(100 * T59) == 12 and says("ch2", "およそ12個", "0.59 nm"))
check("第2章 R + T = 1", near(abs(x[0]) ** 2 + T59, 1, 1e-9))
a21 = 1.5 / kap
check("図2.1 κa = 1.5 の厚さは 0.59 nm", round(a21, 2) == 0.59)
(x, kc) = barrier(1.0, 1.25, a21)
lam = 2 * pi / k1
ch, sh = math.cosh, math.sinh
left = lambda z: 1.876300 + 1.872218 * math.cos(-0.974399 - 4 * pi * z / lam)  # noqa: E731
mid = lambda z: 2.927861 * ch(pi * z / lam) ** 2 + 3.298960 * sh(pi * z / lam) ** 2 - 2 * 3.098014 * ch(pi * z / lam) * sh(pi * z / lam)  # noqa: E731
true_l = lambda z: abs(cmath.exp(1j * k1 * z) + x[0] * cmath.exp(-1j * k1 * z)) ** 2  # noqa: E731
true_m = lambda z: abs(x[1] * cmath.exp(kc * z) + x[2] * cmath.exp(-kc * z)) ** 2  # noqa: E731
check("図2.1 左・中・右の曲線が、連立方程式の解と合う", all(abs(left(-1.9 * i / 50) - true_l(-1.9 * i / 50)) < 1e-4 for i in range(51)) and all(abs(mid(a21 * i / 50) - true_m(a21 * i / 50)) < 1e-4 for i in range(51)) and abs(abs(x[3]) ** 2 - 0.123699) < 1e-5)
check("第2章 壁の中：減る波とふくらむ波が混じる（ふくらむ波は、x = 0 では小さい）", 0 < abs(x[1]) < 0.2 * abs(x[2]))
check("第2章 壁の中の流れは (ℏk/m)T に等しい", near((kc.real * 2 * (x[1].conjugate() * x[2] * -1).imag) / k1, abs(x[3]) ** 2, 1e-9) or near(abs(kc.real * 2 * (x[1].conjugate() * x[2]).imag) / k1, abs(x[3]) ** 2, 1e-9))
k38 = wn(3.8)
check("第2章 3.8 eV 足りない：κ ≈ 10 /nm", round(k38, 1) == 10.0)
check("第2章 0.10 nm ごとに e^(−2) ≈ 約7分の1（電流は約7倍変わる）", round(math.exp(2)) == 7 and round(math.exp(2 * k38 * 0.1)) == 7)
check("第2章 5回かけて 4.5 × 10⁻⁵", round(math.exp(-10) * 1e5, 1) == 4.5)
pre = 16 * 1.0 * 3.8 / 4.8**2
check("第2章 前の分数は約 2.6、割合は約 1.2 × 10⁻⁴（正確な式とも合う）", round(pre, 1) == 2.6 and round(pre * math.exp(-2 * k38 * 0.5) * 1e4, 1) == 1.2 and round(abs(barrier(1.0, 4.8, 0.5)[0][3]) ** 2 * 1e4, 1) == 1.2)
check("第2章 陽子：質量 約1840倍、κ は約43倍", round(1836.15 / 10) * 10 == 1840 and round(math.sqrt(1836.15)) == 43)
lg = math.log10(pre) - 2 * k38 * math.sqrt(1836.15) * 0.5 / math.log(10)
check(f"第2章 陽子：割合は 10^({lg:.1f})。小数点のあとに 0 が 180 個以上", -lg - 1 >= 180)
at = (-0.28, 0.0, 0.28, 0.56, 1.12, 1.40, 1.68, 1.96)
hs = lambda z: sum(0.10 * math.exp(-(z - p) ** 2 / (2 * 0.09**2)) for p in at)  # noqa: E731
cur = lambda z: math.exp(-20 * (0.60 - hs(z) - 0.50))  # noqa: E731
check("図2.2 原子の真上で 0.50 nm、抜けたところで 0.60 nm", abs(0.60 - hs(0.28) - 0.50) < 0.003 and abs(0.60 - hs(0.84) - 0.60) < 0.003)
check(f"図2.2 電流：真上で 1、抜けたところで {cur(0.84):.3f}（約7分の1）", abs(cur(0.28) - 1) < 0.05 and round(1 / cur(0.84)) == 7)
e1 = 1.4 + pi**2 * H / 0.25
check("第2章 1.4 eV・0.50 nm の壁：半波長が1つ入るのは 2.9 eV で、T = 1", round(e1, 1) == 2.9 and near(abs(barrier(e1, 1.4, 0.5)[0][3]) ** 2, 1, 1e-9))
check("第2章 半波長が2つ入るときも T = 1", near(abs(barrier(1.4 + 4 * pi**2 * H / 0.25, 1.4, 0.5)[0][3]) ** 2, 1, 1e-9))


def tun(e, V=1.4, a=0.5, h=0.0381):
    if e < V:
        return 1 / (1 + V * V * sh(math.sqrt((V - e) / h) * a) ** 2 / (4 * e * (V - e)))
    return 1 / (1 + V * V * math.sin(math.sqrt((e - V) / h) * a) ** 2 / (4 * e * (e - V)))


check("図2.3 曲線の式が連立方程式の解と合う", all(abs(tun(e, h=H) - abs(barrier(e, 1.4, 0.5)[0][3]) ** 2) < 1e-9 for e in (0.2, 0.7, 1.2, 1.7, 2.3, 3.5, 4.9)))
check("図2.3 E = V0 での値 1/(1 + V0a²/(4·ℏ²/2m)) につながる", abs(tun(1.4 * 0.9995) - 1 / (1 + 1.4 * 0.25 / (4 * 0.0381))) < 1e-3)
rl, rr = (0.8 - 0.5) / (0.8 + 0.5), (0.5 - 0.8) / (0.5 + 0.8)
check("第2章 波数が減る境目と増える境目で、はね返りの符号が逆", rl > 0 > rr and near(rl, -rr))

# ── 第3章 ─────────────────────────────────────────
V3 = 16 * H / 0.25
check("第3章 R = 4 の井戸：深さ 2.4 eV", round(V3, 1) == 2.4)
xi = [root(lambda z: z * math.tan(z) - math.sqrt(16 - z * z), 0.5, 1.5), root(lambda z: -z / math.tan(z) - math.sqrt(16 - z * z), 1.7, 3.0), root(lambda z: z * math.tan(z) - math.sqrt(16 - z * z), 3.2, 3.99)]
E3 = [(z / 4) ** 2 * V3 for z in xi]
check("第3章 3つの準位 0.24、0.93、2.0 eV", [round(E3[0], 2), round(E3[1], 2), round(E3[2], 1)] == [0.24, 0.93, 2.0])
# 別の方法：差分で解く
N, L = 4000, 6.0
g = np.linspace(-L / 2, L / 2, N + 1)[1:-1]
hh = L / N
V = np.where(np.abs(g) < 0.5 - 1e-12, 0.0, V3) - np.where(np.isclose(np.abs(g), 0.5), V3 / 2, 0.0)
from scipy.linalg import eigh_tridiagonal  # noqa: E402

w, v = eigh_tridiagonal(2 * H / hh**2 + V, -H / hh**2 * np.ones(len(g) - 1), select="v", select_range=(0, V3 * 0.999))
check(f"第3章 差分で解いた束縛状態も3つで、値が合う {np.round(w, 4)}", len(w) == 3 and all(abs(a - b) < 2e-3 for a, b in zip(w, E3)))
nod = []
for j in range(3):
    u = v[:, j]
    m = np.abs(u) > 1e-3 * np.abs(u).max()
    nod.append(int(np.sum(np.diff(np.sign(u[m])) != 0)))
out = [float(np.sum(v[np.abs(g) > 0.5, j] ** 2)) for j in range(3)]
check(f"第3章 節は 0、1、2 個 {nod}", nod == [0, 1, 2])
check("第3章 左右で同じ・反対・同じ", [int(np.sign(np.sum(v[:, j] * v[::-1, j]))) for j in range(3)] == [1, -1, 1])
check(f"第3章 井戸の外で見つかる確率 2%、9%、29% {np.round(out, 3)}", [round(100 * o) for o in out] == [2, 9, 29])
box = [n * n * pi**2 * H for n in (1, 2, 3)]
check("第3章 幅 1.0 nm のかたい壁の箱 0.38、1.5、3.4 eV", [round(box[0], 2), round(box[1], 1), round(box[2], 1)] == [0.38, 1.5, 3.4])
sm = 0.5 / math.sqrt(16 - xi[0] ** 2)
check("第3章 いちばん低い状態のしみ出す深さ 0.13 nm、両側で 0.26 nm、0.38 ÷ 1.26² ≈ 0.24", round(sm, 2) == 0.13 and round(2 * sm, 2) == 0.26 and round(0.38 / 1.26**2, 2) == 0.24)
xs = root(lambda z: z * math.tan(z) - math.sqrt(0.25 - z * z), 0.01, 0.4999)
es = math.sqrt(0.25 - xs * xs)
os_ = (math.cos(xs) ** 2 / es) / (1 + math.sin(2 * xs) / (2 * xs) + math.cos(xs) ** 2 / es)
check(f"第3章 深さ 64分の1（0.038 eV）：井戸の外に {os_:.3f}（およそ3回に2回）", round(V3 / 64, 3) == 0.038 and round(3 * os_, 1) == 2.0)


def shoot(E, z, h=0.0381):
    v3 = 16 * h / 0.25
    X, e = 0.5 * math.sqrt(E / h), 0.5 * math.sqrt((v3 - E) / h)
    u, pk = z / 0.5, math.sqrt(1 + (e / X) ** 2)
    if u < -1:
        return math.exp(e * (u + 1)) / pk
    if u <= 1:
        return (math.cos(X * (u + 1)) + e / X * math.sin(X * (u + 1))) / pk
    p = math.cos(2 * X) + e / X * math.sin(2 * X)
    dd = -X * math.sin(2 * X) + e * math.cos(2 * X)
    return ((p + dd / e) / 2 * math.exp(e * (u - 1)) + (p - dd / e) / 2 * math.exp(-e * (u - 1))) / pk


ex = (1.2523532 / 4) ** 2 * 16 * 0.0381 / 0.25
check("図3.1 0.22 eV は上へ、0.26 eV は下へはずれ、0.239 eV は0に収まる", shoot(0.22, 1.0) > 1.25 and shoot(0.26, 1.0) < -1.25 and abs(shoot(ex, 0.95)) < 0.02)
ok = True
for E in (0.22, 0.26):
    for z in (-0.8, -0.2, 0.3, 0.7):
        d2 = (shoot(E, z + 1e-3) - 2 * shoot(E, z) + shoot(E, z - 1e-3)) / 1e-6
        ok &= abs(d2 - ((16 * 0.0381 / 0.25 if abs(z) > 0.5 else 0) - E) / 0.0381 * shoot(E, z)) < 1e-3 * max(1, abs(d2))
check("図3.1 曲線は φ″ = (2m/ℏ²)(V − E)φ を満たす", ok)
check("図3.1 0.26 eV の波は、右の壁の中で軸を横切る", shoot(0.26, 0.5) > 0 > shoot(0.26, 0.7))
check("第3章 0.02 eV の違い", near(0.26 - 0.24, 0.02, 1e-9) and near(0.24 - 0.22, 0.02, 1e-9))
check("図3.2 3番目の節は x = ±0.25π/ξ nm で、井戸の中", abs(math.cos(xi[2] * (0.25 * pi / xi[2]) / 0.5)) < 1e-9 and 0.25 * pi / xi[2] < 0.5)

# ── 第4章 ─────────────────────────────────────────
s, m_, w_, hb, sg, X = sp.symbols("s m omega hbar sigma x", positive=True)
xx = sp.symbols("xx", real=True)
psi = (2 * sp.pi * sg**2) ** sp.Rational(-1, 4) * sp.exp(-(xx**2) / (4 * sg**2))
KE = sp.simplify(hb**2 / (2 * m_) * sp.integrate(sp.diff(psi, xx) ** 2, (xx, -sp.oo, sp.oo)))
PE = sp.simplify(m_ * w_**2 / 2 * sp.integrate(xx**2 * psi**2, (xx, -sp.oo, sp.oo)))
check("第4章 ガウス型の平均：ℏ²/(8mσ²) と mω²σ²/2", sp.simplify(KE - hb**2 / (8 * m_ * sg**2)) == 0 and sp.simplify(PE - m_ * w_**2 * sg**2 / 2) == 0)
check("第4章 単位をそろえると 1/(8s²) + s²/2", sp.simplify((KE + PE).subs(sg, s * sp.sqrt(hb / (m_ * w_))) / (hb * w_) - (1 / (8 * s**2) + s**2 / 2)) == 0)
g4 = lambda z: (1 / (8 * z * z), z * z / 2)  # noqa: E731
check("第4章 s = 1 で 1/8 + 1/2 = 0.625、s = 1/2 で 1/2 + 1/8 = 0.625", g4(1) == (0.125, 0.5) and g4(0.5) == (0.5, 0.125) and sum(g4(1)) == sum(g4(0.5)) == 0.625)
smin = sp.solve(sp.diff(1 / (8 * s**2) + s**2 / 2, s), s)
check("第4章 最小は s² = 1/2（約 0.71）で 1/4 + 1/4 = 0.5", len(smin) == 1 and sp.simplify(smin[0] ** 2 - sp.Rational(1, 2)) == 0 and round(float(smin[0]), 2) == 0.71 and near(sum(g4(float(smin[0]))), 0.5))
y = np.linspace(-9, 9, 6001)[1:-1]
hy = 18 / 6000
wv, vv = eigh_tridiagonal(1 / hy**2 + y**2 / 2, -0.5 / hy**2 * np.ones(len(y) - 1), select="i", select_range=(0, 10))
check(f"第4章 差分で解いたばね：1/2、3/2、5/2、7/2 {np.round(wv[:4], 4)}", all(abs(wv[n] - n - 0.5) < 1e-3 for n in range(4)))
check("第4章 いちばん下は、幅 1/√2 のつり鐘", abs(math.sqrt(np.sum(y**2 * vv[:, 0] ** 2)) - 1 / math.sqrt(2)) < 1e-4 and np.max(np.abs(np.abs(vv[:, 0]) / math.sqrt(hy) - pi**-0.25 * np.exp(-(y**2) / 2))) < 1e-4)
check("図4.2 箱は 1、4、9、16。ばねの水平な線の端は √(2E) で、谷の線の上", [round(b / box[0]) for b in box + [16 * box[0]]] == [1, 4, 9, 16] and all(near(math.sqrt(2 * e) ** 2 / 2, e) for e in (0.5, 1.5, 2.5, 3.5)))
hw = KB * 3390 / EV
kT = KB * 300 / EV
check("第4章 窒素：ℏω ≈ 0.29 eV、kT ≈ 0.026 eV、11分の1ほど", round(hw, 2) == 0.29 and round(kT, 3) == 0.026 and round(hw / kT) == 11)
check("第4章 e^(−11.3) ≈ 1 × 10⁻⁵（10万個に1個）", round(3390 / 300, 1) == 11.3 and round(math.exp(-11.3) * 1e5) == 1)
mu = 7.0 * 1.66054e-27
wd = math.sqrt(HB / (mu * KB * 3390 / HB)) / math.sqrt(2)
check(f"第4章 原子どうしの距離の広がり：{wd * 1e9:.4f} nm は 0.11 nm の約3%", round(100 * wd / 0.11e-9) == 3)


def herm(n, z):
    a, b = np.ones_like(z), 2 * z
    if n == 0:
        return a
    for j in range(1, n):
        a, b = b, 2 * z * b - 2 * j * a
    return b


p10 = herm(10, y) ** 2 * np.exp(-(y**2)) / (2**10 * math.factorial(10) * math.sqrt(pi))
check("図4.3 |φ_10|² の式が、差分の解と合い、面積は1", np.max(np.abs(p10 - vv[:, 10] ** 2 / hy)) < 2e-3 and abs(np.sum(p10) * hy - 1) < 1e-9)
yt = math.sqrt(21)
check("図4.3 往復するおもり：折り返し点 √21、面積は1", near(yt * yt / 2, 10.5) and abs((math.asin(1) - math.asin(-1)) / pi - 1) < 1e-12)
cq = np.cumsum(p10) * hy
cc = 0.5 + np.arcsin(np.clip(y / yt, -1, 1)) / pi
dmax = float(np.max(np.abs(cq - cc)))
check(f"図4.3 左から積み上げた確率の差は、いちばん大きくても {dmax:.3f}（ならすと、おもりに近い）", dmax < 0.06)
check("第4章 いちばん低い状態では、おもりと逆に、中心がいちばん見つかりやすい", vv[len(y) // 2, 0] ** 2 >= np.max(vv[:, 0] ** 2) * (1 - 1e-9) and np.argmin(1 / np.sqrt(np.clip(21 - y**2, 1e-9, None))[np.abs(y) < yt]) == np.sum(np.abs(y) < yt) // 2)
check("第4章 折り返し点の外へも、少ししみ出す", 0 < float(np.sum(p10[np.abs(y) > yt]) * hy) < 0.1)

# ── 第5章 ─────────────────────────────────────────
al, ka = sp.symbols("alpha kappa", positive=True)
kk = m_ * al / hb**2
check("第5章 点の井戸：傾きの折れ −2κ = −2mα/ℏ²、E = −ℏ²κ²/(2m) = −mα²/(2ℏ²)、規格化 √κ", sp.simplify(-(hb**2) * kk**2 / (2 * m_) + m_ * al**2 / (2 * hb**2)) == 0 and sp.integrate(2 * ka * sp.exp(-2 * ka * X), (X, 0, sp.oo)) == 1)
check("第5章 強さ2倍で、広がり 1/κ は半分、エネルギーは4倍", sp.simplify(kk.subs(al, 2 * al) / kk) == 2)
check("第5章 −1.0 eV なら広がり 約 0.20 nm", round(1 / wn(1.0), 2) == 0.20)
for aa, X0, e0 in ((0.2, 0.41013, 0.17832), (0.5, 0.58825, 0.39238)):
    check(f"図5.1 κa = {aa} の井戸：ξ tan ξ = η、ξ² + η² = {aa}", abs(X0 * math.tan(X0) - e0) < 1e-4 and abs(X0**2 + e0**2 - aa) < 1e-4)
check("図5.1 幅を狭めるほど、減り方 η/a が 1（点の井戸）に近づく", 0.39238 / 0.5 < 0.17832 / 0.2 < 1 and "(0.5, 0.58825, 0.39238, \"dotted\"), (0.2, 0.41013, 0.17832, \"dashed\")" in FIGS)
# 点の散乱：1 + r = t、ik t − ik(1 − r) = −(2mα/ℏ²)t
b = sp.symbols("beta", real=True)
rs = sp.solve([1 + r - t, sp.I * t - sp.I * (1 - r) + 2 * b * t], [r, t])
Rb = sp.simplify(sp.Abs(rs[r]) ** 2)
check("第5章 点ではね返る割合 β²/(1 + β²) = E_α/(E + E_α)。引力（β > 0）でも斥力（β < 0）でも同じ", all(near(float(Rb.subs(b, z)), z * z / (1 + z * z)) for z in (0.3, 1.0, -0.3, -1.0)))
check("第5章 E = E_α で半分（100個のうち50個）、10倍なら 1/11 ≈ 9個", 1 / (1 + 1) == 0.5 and round(100 / 11) == 9)
P = 3


def fj(z):
    return math.cos(z) + P * math.sin(z) / z


def M(z):
    """壁を1つ越える行列（値 φ と、傾き aφ′ の組）：自由に a 進み、壁で傾きが 2Pφ だけとぶ"""
    free = np.array([[math.cos(z), math.sin(z) / z], [-z * math.sin(z), math.cos(z)]])
    return np.array([[1, 0], [2 * P, 1]]) @ free


check("第5章 2つの倍率：かけると1、足して2で割ると 判定の数", all(near(np.linalg.det(M(z)), 1, 1e-9) and near(np.trace(M(z)) / 2, fj(z), 1e-9) for z in (0.7, 1.9, 3.3, 5.0)))
check("第5章 倍率が2と 1/2 なら、判定の数は 1.25", (2 + 0.5) / 2 == 1.25)
check("第5章 ka = π/2：3 ÷ 1.57 ≈ 1.91、とれない", round(pi / 2, 2) == 1.57 and round(fj(pi / 2), 2) == 1.91)
check("第5章 ka = 3π/2：−3 ÷ 4.71 ≈ −0.64、とれる", round(1.5 * pi, 2) == 4.71 and round(fj(1.5 * pi), 2) == -0.64)
ev = sorted(abs(np.linalg.eigvals(M(pi / 2))))
check(f"第5章 倍率は約 3.5 と 0.28 {np.round(ev, 3)}、3.5倍・13倍・44倍・157倍", round(ev[1], 1) == 3.5 and round(ev[0], 2) == 0.28 and [round(ev[1] ** 2), round(ev[1] ** 3), round(ev[1] ** 4)] == [13, 44, 157])
check("第5章 ka = 3π/2 の倍率の大きさは1", all(near(abs(z), 1, 1e-9) for z in np.linalg.eigvals(M(1.5 * pi))))
for z in (pi / 2, 1.5 * pi):
    muv = fj(z) + cmath.sqrt(fj(z) ** 2 - 1)
    phi = lambda u, z=z, muv=muv: (math.sin(z * (1 - u)) + muv * math.sin(z * u)) / math.sin(z)  # noqa: E731
    dl = z * (-1 + muv * math.cos(z)) / math.sin(z)  # u = 1 の傾き
    d0 = z * (-math.cos(z) + muv) / math.sin(z)  # u = 0 の傾き
    check(f"図5.2 ka = {z / pi:.1f}π：1区間で μ 倍、壁での折れが 2Pφ", abs(phi(1) - muv * phi(0)) < 1e-12 and abs(muv * d0 - dl - 2 * P * phi(1)) < 1e-9)
thb = math.acos(fj(1.5 * pi))
reb = [math.cos(n * thb) for n in range(6)]
check(f"図5.2の上：壁での矢印の長さはどこでも1、横の成分（実部）は壁ごとに違う {np.round(reb, 2)}", all(near(abs(cmath.exp(1j * n * thb)), 1) for n in range(6)) and max(reb) - min(reb) > 1.5)
edges = [(1.9765, pi), (4.3493, 2 * pi), (7.0843, 3 * pi), (10.0073, 4 * pi)]
check("図5.3 帯の下の端で |判定の数| = 1、上の端は π の整数倍", all(abs(abs(fj(a)) - 1) < 2e-4 and near(abs(fj(c_)), 1, 1e-9) for a, c_ in edges))
grid = [0.01 + i * (4 * pi - 0.02) / 5000 for i in range(5001)]
check("図5.3 とれる範囲は、ちょうどこの4つ", all((abs(fj(z)) <= 1) == any(a <= z <= c_ for a, c_ in edges) for z in grid if min(abs(z - e) for ed in edges for e in ed) > 1e-3))
E0 = H / 0.30**2
bands = [round(z * z * E0, 1) for ed in edges[:2] for z in ed]
check(f"第5章 間隔 0.30 nm の帯 {bands} eV", bands == [1.7, 4.2, 8.0, 16.7] and says("ch5", "1.7〜4.2 eV", "8.0〜16.7 eV", "4.2〜8.0 eV"))
check("第5章 1.0 eV と 5 eV は、とれない", abs(fj(math.sqrt(1.0 / E0))) > 1 and abs(fj(math.sqrt(5.0 / E0))) > 1)
check("第5章 ka = nπ のとき、往復 2a は波長の n 倍", all(near(2 * 1.0 / (2 * pi / (n * pi)), n) for n in (1, 2, 3)))
for n, (_, c_) in enumerate(edges[:2], 1):
    q_ = edges[n][0]  # n 番目のすき間の上の端
    # 壁のまわりで左右同じ波：n が奇数なら sin(k(a/2 − x))、偶数なら cos(k(a/2 − x))
    kink, wall = (-q_ / math.tan(q_ / 2), abs(math.sin(q_ / 2))) if n % 2 else (q_ * math.tan(q_ / 2), abs(math.cos(q_ / 2)))
    check(f"第5章 すき間 {n}：下の端は壁で0の波、上の端は壁で大きい波（最大の {wall:.2f} 倍）で、折れが 2Pφ", abs(math.sin(c_)) < 1e-9 and near(kink, P, 1e-3) and wall > 0.8 and q_ > c_)
# 有限個の点の壁を順につないで、とれない帯の中では通り抜けが急に減ることを見る（ka = π/2、P = 3）


def many(z, n):
    MM = np.linalg.matrix_power(M(z), n)
    # 左から来る波：φ = e^{ikx} + r e^{−ikx}、右へ t e^{ikx}（傾きは aφ′）
    A = np.array([[MM[0, 0] - 1j * z * MM[0, 1], -1], [MM[1, 0] - 1j * z * MM[1, 1], -1j * z]])
    B = -np.array([MM[0, 0] + 1j * z * MM[0, 1], MM[1, 0] + 1j * z * MM[1, 1]])
    return abs(np.linalg.solve(A, B)[1]) ** 2


check("第5章 たとえの限界：枚数が限られれば少しは通り抜け、増やすと急に減る", 0 < many(pi / 2, 6) < 1e-4 < many(pi / 2, 2) < 1 and many(1.5 * pi, 6) > 0.05)

# ── 第6章 ─────────────────────────────────────────
check("第6章 つり鐘の形：σxσp = ℏ/2", sp.simplify(sp.sqrt(2 * m_ * KE) * sg - hb / 2) == 0)
check("図6.1 (0.5, 1.0) と (1.0, 0.5) の積は、どちらも 1/2", 0.5 * 1.0 == 0.5 and "[位置の分布], 0.5, 1.0" in FIGS and "[運動量の分布], 1.0, 0.5" in FIGS)
for tt in (0.5, 1.0, 2.0):  # 力を受けずに広がったガウス型 e^{−x²/(4(1 + it))}（はじめの σ = 1、t は 2mσ²/ℏ が単位）
    gw = np.exp(-(y**2) / (4 * (1 + 1j * tt)))
    gn, dw = np.sum(np.abs(gw) ** 2), -y / (2 * (1 + 1j * tt)) * gw
    sxt, spt = math.sqrt(np.sum(y**2 * np.abs(gw) ** 2) / gn), math.sqrt(np.sum(np.abs(dw) ** 2) / gn)
    check(f"第6章 広がったつり鐘（t = {tt}）：σp は 1/2 のまま、積 {sxt * spt:.3f} は 1/2 より大きい", near(spt, 0.5, 1e-2) and sxt * spt > 0.55)
lm = sp.symbols("lambda", real=True)
test = xx * sp.exp(-(xx**2) / 2) + sp.exp(-(xx**2) / 2) / 3  # 中心が0でない例は中心をずらす
test = sp.exp(-(xx**2) / 2) * (1 + xx**2)
Nn = sp.integrate(test**2, (xx, -sp.oo, sp.oo))
I = sp.integrate((xx * test + lm * sp.diff(test, xx)) ** 2, (xx, -sp.oo, sp.oo)) / Nn
sx2 = sp.integrate(xx**2 * test**2, (xx, -sp.oo, sp.oo)) / Nn
sp2 = sp.integrate(sp.diff(test, xx) ** 2, (xx, -sp.oo, sp.oo)) / Nn
check("第6章 積分の右辺 σx² − λ + λ²σp²/ℏ²（つり鐘でない形で確かめる）", sp.simplify(I - (sx2 - lm + lm**2 * sp2)) == 0)
check("第6章 この形でも積は 1/2 より大きい", float(sp.sqrt(sx2 * sp2)) > 0.5)
check("第6章 1/4 − 2 + 1 = −3/4", sp.Rational(1, 4) - 2 + sp.Rational(4, 4) == -sp.Rational(3, 4))
check("第6章 1/4 − λ + λ² = (λ − 1/2)²", sp.expand((lm - sp.Rational(1, 2)) ** 2 - (sp.Rational(1, 4) - lm + lm**2)) == 0)
sx, spp = sp.symbols("sx spp", positive=True)
check("第6章 λ = 2σx² を入れると、4σx²σp²/ℏ² ≥ 1", sp.simplify((sx**2 - lm + lm**2 * spp**2 / hb**2).subs(lm, 2 * sx**2) - sx**2 * (4 * sx**2 * spp**2 / hb**2 - 1)) == 0)
check("第6章 かたい壁の箱 約 0.57、点の井戸 約 0.71", round(math.sqrt(pi**2 / 12 - 0.5), 2) == 0.57 and round(1 / math.sqrt(2), 2) == 0.71)
bx = sp.sqrt(2) * sp.sin(sp.pi * X)
check("第6章 箱の値を積分で確かめる", abs(float(sp.sqrt((sp.integrate(X**2 * bx**2, (X, 0, 1)) - sp.Rational(1, 4)) * sp.pi**2)) - 0.5679) < 1e-4)
check("第6章 点の井戸の値を積分で確かめる（⟨x²⟩ = 1/(2κ²)、⟨p²⟩ = ℏ²κ²）", sp.integrate(2 * ka * X**2 * sp.exp(-2 * ka * X), (X, 0, sp.oo)) * ka**2 == sp.Rational(1, 2))
vd = HB / (2 * 1e-6 * 1e-6)
check("第6章 1 mg・1 μm：1秒に 5 × 10⁻²³ m、1年で原子核1個分ほど（10⁻¹⁵ m の桁）", round(vd * 1e23) == 5 and 1e-15 < vd * 3.156e7 < 1e-14)
ve = HB / (2 * ME * 1e-10)
check("第6章 電子・0.10 nm：秒速 6 × 10⁵ m（約 600 km）", round(ve / 1e5) == 6)
A_, B_ = sp.symbols("A B", real=True)
check("第6章 A² + B² − 2AB = (A − B)²、2·(σp/√(2m))·(√(m/2)ωσx) = ωσxσp", sp.expand((A_ - B_) ** 2 - (A_**2 + B_**2 - 2 * A_ * B_)) == 0 and sp.simplify(2 * spp / sp.sqrt(2 * m_) * sp.sqrt(m_ / 2) * w_ * sx - w_ * sx * spp) == 0)
lo = H / 1.0**2
check("第6章 幅 1.0 nm：下限 0.038 eV、本当の値 0.38 eV はその10倍ほど", round(lo, 3) == 0.038 and round(box[0] / lo) == 10)

# 位置と運動量の広がりがそれぞれ1/2と1のガウス波束。換算プランク定数は1。
axis62 = np.linspace(-10, 10, 20001)
for sigma in (0.5, 1.0):
    rho = np.exp(-0.5 * (axis62 / sigma)**2) / (sigma * math.sqrt(2 * pi))
    check(f"図6.2 広がり {sigma} の確率密度の規格化と分散",
          near(rho.sum() * 0.001, 1, 1e-10) and near((axis62**2 * rho).sum() * 0.001, sigma**2, 1e-10))
minima62 = []
for sigma_p in (0.5, 1.0):
    slope = 1 / (2 * sigma_p**2)
    minima62.append((slope, 0.25 - slope + (slope * sigma_p)**2))
check("図6.2 仮定した組では最小値が負になり、下限に達する組では0", minima62 == [(2, -0.75), (0.5, 0)])

print("すべて OK" if ok_all else "NG があります")
raise SystemExit(0 if ok_all else 1)
