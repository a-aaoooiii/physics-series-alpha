#!/usr/bin/env python3
"""読み物 第44巻「量子力学Ⅶ」の検算（審査役 a の道具）。本文の式と数値、図の曲線のもとの式と図に書いた数を、
本文とは独立に SymPy と数値で確かめる。図の式は readers/r44/figs.typ と同じものを書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r44/checks/check_r44.py   （各行が OK なら合格）"""
import math
import pathlib
import re

import numpy as np
import sympy as sp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(a, b, tol):
    return abs(float(a) - float(b)) <= tol


def integ(f, a, b, n=20001):
    x = np.linspace(a, b, n)
    y = f(x)
    return float(np.sum((y[1:] + y[:-1]) / 2) * (x[1] - x[0]))


HERE = pathlib.Path(__file__).resolve().parent.parent
FIGS = (HERE / "figs.typ").read_text()
TXT = {f.stem: f.read_text() for f in HERE.glob("*.typ")}
ALL = "\n".join(TXT[k] for k in sorted(TXT) if k != "figs")

# 定数（SI と eV）
hbar = 1.054572e-34
hbar_eV = 6.582120e-16      # eV·s
h_eV = 4.135668e-15
e = 1.602177e-19
eps0 = 8.854188e-12
mu0 = 4 * math.pi * 1e-7
c0 = 2.997925e8
a0 = 5.291772e-11
me = 9.109384e-31
muB = 9.274010e-24
ER = 13.6                   # 本編と同じ丸めた値

# ── はじめに・おわりに ─────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\(.*\),\s*(\d)\)", FIGS))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])

# ── 第1章 ─────────────────────────────────────────
arr = [1j**k for k in range(4)]
check("図1.1 (a) そろった4本：長さ 4、2乗 16（1本の16倍）", abs(sum([1] * 4)) == 4 and 4**2 == 16)
check("図1.1 (b) 90°ずつの2本：長さ √2 = 約1.4、2乗 2", near(abs(sum(arr[:2])), 1.4, 0.02) and near(abs(sum(arr[:2]))**2, 2, 1e-12))
check("図1.1 (c) 90°ずつの4本：合計 0", abs(sum(arr)) < 1e-12)
t, w = sp.symbols("t omega", positive=True)
s = sp.symbols("s", real=True)
amp = sp.integrate(sp.exp(sp.I * w * s), (s, 0, t))
check("矢印の和（積分）の2乗は sin²(ωt/2)/(ω/2)²", sp.simplify(sp.expand_complex(amp * sp.conjugate(amp)) - sp.sin(w * t / 2)**2 / (w / 2)**2) == 0)
P12 = lambda d, T: np.where(np.abs(d) < 1e-9, T * T, np.sin(d * T / 2)**2 / np.where(np.abs(d) < 1e-9, 1, d / 2)**2)
check("図1.2 高さ：時間 2 で 4、時間 4 で 16（4倍）", near(P12(np.array(0.0), 2), 4, 1e-9) and near(P12(np.array(0.0), 4), 16, 1e-9))
check("図1.2 最初の0：Δ = 2π/t（時間 2 で π、4 で π/2。幅は半分）", near(P12(np.array(math.pi), 2), 0, 1e-12) and near(P12(np.array(math.pi / 2), 4), 0, 1e-12))
A2, A4 = (integ(lambda d: P12(d, T), -4000, 4000, 4000001) for T in (2, 4))
check(f"図1.2 山の面積は 2πt：{A2:.2f}、{A4:.2f}（2倍）", near(A2, 4 * math.pi, 0.01) and near(A4, 8 * math.pi, 0.01) and near(A4 / A2, 2, 2e-3))
check("許されるずれ 2πħ/t：1 fs で約 4 eV、1 ps で約 0.004 eV", near(h_eV / 1e-15, 4.14, 0.01) and near(h_eV / 1e-12, 0.004, 2e-4))
check("光の電場は1秒に何百兆回も向きを変える（500 nm で 600 兆回）", near(c0 / 500e-9 / 1e12, 600, 1))
check("目に見える光は 2〜3 eV ほど（400〜700 nm で 3.1〜1.8 eV）", near(1240 / 400, 3.1, 0.01) and near(1240 / 700, 1.77, 0.01))
check("1000個から1割ずつ：900、810、729。引かれる数 100、90、81", [round(1000 * .9**n) for n in range(4)] == [1000, 900, 810, 729])
tau = -1 / math.log(.9)
check(f"その寿命は約 9.5 ns（{tau:.2f}）、残りは 1/e = 約37%（1000個のうち 370個ほど）", near(tau, 9.5, 0.03) and near(1000 / math.e, 370, 3))
check("図1.3 棒 0.9^k と曲線 e^{-t/τ} が重なる", max(abs(.9**k - math.exp(-k / tau)) for k in range(21)) < 1e-12)
L = lambda x, W: 1 / (1 + (2 * x / W)**2)
check("図1.3 右：半分の高さの幅が 2.4 と 0.6（寿命の短いほうが広い）", near(L(1.2, 2.4), .5, 1e-12) and near(L(.3, .6), .5, 1e-12))

# 水素の 2p → 1s
om21 = 10.2 * e / hbar
d2 = (e * 128 * math.sqrt(2) / 243 * a0)**2
A21 = om21**3 * d2 / (3 * math.pi * eps0 * hbar * c0**3)
check(f"水素の 2p の寿命 1.6 ns（A = {A21:.3g} /s）", near(1e9 / A21, 1.6, 0.02))
check(f"色の幅は 10.2 eV の 2500万分の1（{10.2 / (hbar_eV * A21):.3g}）", near(10.2 / (hbar_eV * A21) / 2.5e7, 1, 0.03))
check("寿命は光の1回の振動よりずっと長い（390万倍）", 1 / A21 / (2 * math.pi / om21) > 1e6)

# ── 第2章 ─────────────────────────────────────────
check("原子 0.05 nm は、波長 500 nm の1万分の1", near(500 / .05, 1e4, 1))
S = lambda x, y: np.exp(-np.hypot(x, y))
Pp = lambda x, y: .6 * x * np.exp(-np.hypot(x, y) / 2)
B = lambda x, y: .55 * np.exp(-np.hypot(x, y) / 2)
g = np.linspace(-4.2, 4.2, 401)
X, Y = np.meshgrid(g, g)
right = lambda f: ((f**2) * (X > 0)).sum() / ((f**2) * (X != 0)).sum()
check("図2.1 s だけ・p だけ・s＋s は左右同じ、s＋p は右に寄る", near(right(S(X, Y)), .5, 1e-9) and near(right(Pp(X, Y)), .5, 1e-9) and near(right(S(X, Y) + B(X, Y)), .5, 1e-9) and right(S(X, Y) + Pp(X, Y)) > .6)
check("図2.1 の数：1＋(−1) = 0、1＋1 = 2 → 0 と 4。1＋0.5 = 1.5 → 2.25", (1 - 1)**2 == 0 and (1 + 1)**2 == 4 and 1.5**2 == 2.25)
check("準位 −13.6、−3.4、−1.5 eV", near(ER / 4, 3.4, 1e-9) and near(ER / 9, 1.5, .02))
check("3d→2p は 1.89 eV（約656 nm で赤）、2p→1s は 10.2 eV（122 nm で紫外線）", near(ER * 5 / 36, 1.89, 2e-3) and near(1240 / 1.889, 656, 1) and near(ER * .75, 10.2, 1e-9) and near(1240 / 10.2, 122, .5))
check(f"2s の 0.12 秒は、2p の 1.6 ns の約7500万倍（{.12 / 1.6e-9:.3g}）", near(.12 / 1.6e-9 / 7.5e7, 1, .01))
# 選択則：角度の積分が0でないのは Δl = ±1、Δm = 0, ±1 だけ（l, l' ≦ 3 を全部）。向きの積分は x の数値積分で
from scipy.special import lpmv
from scipy.integrate import quad
bad = []
for l in range(4):
    for lp in range(4):
        for m in range(-l, l + 1):
            for mp in range(-lp, lp + 1):
                for q in (-1, 0, 1):
                    if mp != m + q:
                        continue
                    f = lambda x: lpmv(abs(mp), lp, x) * (x if q == 0 else math.sqrt(1 - x * x)) * lpmv(abs(m), l, x)
                    v = quad(f, -1, 1)[0]
                    if (abs(v) > 1e-9) != (abs(lp - l) == 1):
                        bad.append((l, m, lp, mp))
check("選択則：l, l' ≦ 3 の全部の組で、0でないのは Δl = ±1 の組だけ", not bad)
xx, yy, zz = sp.symbols("x y z", real=True)
flip = {xx: -xx, yy: -yy, zz: -zz}
check("裏返すと l 回符号が変わる：l = 0, 1, 2, 3 の形 1、z、xy、z(5z² − 3r²) で確かめる", all(sp.expand(h.subs(flip, simultaneous=True) - (-1)**l * h) == 0 for l, h in enumerate((sp.Integer(1), zz, xx * yy, zz * (5 * zz**2 - 3 * (xx**2 + yy**2 + zz**2))))))
check("光のエネルギーの比 5.4 倍、3乗で約160倍", near(10.2 / 1.8889, 5.4, .01) and near(5.4**3, 160, 3))
# 3d→2p と 2p→1s の速さの比（動径の積分から。A ∝ ω³ l_> R²/(2l+1)）
r = sp.symbols("r", positive=True)
R10 = 2 * sp.exp(-r)
R21 = r * sp.exp(-r / 2) / sp.sqrt(24)
R32 = 4 * r**2 * sp.exp(-r / 3) / (81 * sp.sqrt(30))
I21 = sp.integrate(R10 * R21 * r**3, (r, 0, sp.oo))
I32 = sp.integrate(R21 * R32 * r**3, (r, 0, sp.oo))
ratio = float((sp.Rational(27, 5))**3 * (I21**2 * sp.Rational(1, 3)) / (I32**2 * sp.Rational(2, 5)))
check(f"実際の速さの比（2p→1s は 3d→2p の約10倍：{ratio:.2f}）、偏りは 3d と 2p の組のほうが大きい", near(ratio, 9.7, .1) and I32 > I21)
w_, d_ = sp.symbols("w d", positive=True)
mu, ep, cc, hh = sp.symbols("mu epsilon c hbar", positive=True)
power = mu * (2 * d_)**2 * w_**4 / (12 * sp.pi * cc)
check("自然放出：電力（ω⁴）÷ ħω = ω³d²/(3πε₀ħc³)", sp.simplify((power / (hh * w_)).subs(mu, 1 / (ep * cc**2)) - w_**3 * d_**2 / (3 * sp.pi * ep * hh * cc**3)) == 0)

# ── 第3章 ─────────────────────────────────────────
A_, B_ = np.array([1, 1]), np.array([1, -1])          # （左, 右）
one = np.outer(B_, A_)     # 行が粒子2（左, 右）、列が粒子1（左, 右）：A(x1)B(x2)
two = np.outer(A_, B_)     # B(x1)A(x2)
tabs = [tuple(int(v) for v in M.flatten()) for M in (one, two, one + two, one - two)]
fig = eval("[" + re.search(r"let tabs = \((.*)\)\n", FIGS)[1] + "]")
check(f"図3.1 上の表 {tabs} が図と同じ", tabs == fig)
prob = [M**2 / (M**2).sum() for M in (one, one + two, one - two)]
check("見分けがつくなら 1/4 ずつ、足すと同じ場所に 1/2 ずつ、引くと別々の場所に 1/2 ずつ", np.allclose(prob[0], .25) and np.allclose(prob[1], [[.5, 0], [0, .5]]) and np.allclose(prob[2], [[0, .5], [.5, 0]]))
check("「1が右、2が左」は 1、「1が左、2が右」は −1（①）", one[0][1] == 1 and one[1][0] == -1)
x, y = sp.symbols("x y", real=True)
p1, p2 = sp.sqrt(2) * sp.sin(sp.pi * x), sp.sqrt(2) * sp.sin(2 * sp.pi * x)
ov = sp.integrate(p1 * p2, (x, 0, sp.Rational(1, 2)))
check("井戸の左半分に2つとも：0.25、足すと 0.43、引くと 0.07", near(.25 + ov**2, .43, .001) and near(.25 - ov**2, .07, .001))
psi_m = p1 * p2.subs(x, y) - p2 * p1.subs(x, y)
check("引いた波は x1 = x2 でいつも0", sp.simplify(psi_m.subs(y, x)) == 0)
gx = (np.arange(400) + .5) / 400
G1, G2 = np.meshgrid(gx, gx)
f1, f2 = (lambda u: math.sqrt(2) * np.sin(math.pi * u)), (lambda u: math.sqrt(2) * np.sin(2 * math.pi * u))
mx = [(.5 * (f1(G1) * f2(G2) + sg * f2(G1) * f1(G2))**2).max() for sg in (1, -1)]
check(f"図3.1 下：いちばん濃いところは 4.74（足す {mx[0]:.2f}、引く {mx[1]:.2f}）で、目盛りの上限 4.75 に収まる", max(mx) < 4.75 and near(max(mx), 4.74, .01))
check("席の数：s 2、p 6、d 10（2(2l+1)）、区切りは 2、8、8、18", [2 * (2 * l + 1) for l in range(3)] == [2, 6, 10] and [2, 2 + 6, 2 + 6, 2 + 10 + 6] == [2, 8, 8, 18])
check("図3.3 左：ナトリウムの席 2＋2＋6＋1 = 11", sum(int(m) for m in re.findall(r'\("\d[spd]", [\d.]+, [\d.]+, \d, (\d+)\)', FIGS)) == 11)
check("リチウム：5.39 − 3.54 = 1.85 eV、光は 670 nm ほど（赤）", near(5.39 - 3.54, 1.85, 1e-9) and near(1240 / 1.85, 670, 1))
ie = [float(v) for v in re.search(r"let ie32 = \((.*?)\)", FIGS)[1].split(",")]
v44 = (HERE.parent.parent / "volumes/v44/sec05.typ").read_text()
ie0 = [float(v) for v in re.search(r"let ie-data = \((.*?)\)", v44)[1].split(",")]
check("図3.3 右：イオン化エネルギーは本編 図5.2 と同じ36個", ie == ie0 and len(ie) == 36)
check("ネオン 21.6 eV → ナトリウム 5.1 eV、窒素 14.5 → 酸素 13.6 eV", near(ie[9], 21.6, .04) and near(ie[10], 5.1, .04) and near(ie[6], 14.5, .04) and near(ie[7], 13.6, .02))
check("図3.3 満席の元素（2, 10, 18, 36）で山、次（3, 11, 19）で前後より低い谷", all(ie[z - 1] > ie[z - 2] and (z == 36 or ie[z - 1] > ie[z]) for z in (2, 10, 18, 36)) and all(ie[z - 1] < ie[z - 2] and ie[z - 1] < ie[z] for z in (3, 11, 19)))

# ── 第4章 ─────────────────────────────────────────
check("測った値の差：−58.4 − (−59.2) = 0.8 eV", near(-58.4 + 59.2, .8, 1e-9))
dip = mu0 * muB**2 / (4 * math.pi * (1e-10)**3) / e
check(f"0.1 nm 離れた2つの磁石のエネルギー 0.00005 eV ほど（{dip:.2g}）。0.8 eV はその1万倍以上（{.8 / dip:.3g}）", near(dip, 5e-5, .5e-5) and .8 / dip > 1e4)
U = 2.0
same = np.eye(2)
vals = [float((q * same).sum() * U) for q in prob]
check(f"左と右の世界で、同じ場所なら 2 eV：平均は {vals}（見分けがつく 1、足す 2、引く 0）", np.allclose(vals, [1, 2, 0]))
J, K = 68 / 81 * ER, 64 / 729 * ER
check("ヘリウム：E0 = −68.0、J = 11.4、K = 1.2 eV", near(-5 * ER, -68.0, 1e-9) and near(J, 11.4, .03) and near(K, 1.2, .01))
check("1重項 −55.4、3重項 −57.8 eV（−68.0 + 11.4 ± 1.2）", near(-68 + J + K, -55.4, .03) and near(-68 + J - K, -57.8, .03) and near(-68 + 11.4, -56.6, 1e-9))
check("測った値は計算より低く、差も小さい（0.8 < 2.4）。順は同じ", -58.4 < -55.4 and -59.2 < -57.8 and .8 < 2 * K)
# 本物のヘリウム（原子核は動かないとする）：r1、r2、r12 の指数関数 60 個を重ねて解き、エネルギーの内わけをくらべる
def tri(l, m, n, a, b, c):   # ∫ r1^l r2^m r12^n e^{-a r1 - b r2 - c r12}（三角形になる範囲）
    A, B, C = a + b, b + c, c + a
    co, fa = math.comb, math.factorial
    return 2 * sum(co(l, i) * co(m, j) * co(n, k) * fa(i + j) * fa(m - j + k) * fa(l - i + n - k) / (A**(i + j + 1) * B**(m - j + k + 1) * C**(l - i + n - k + 1))
                   for i in range(l + 1) for j in range(m + 1) for k in range(n + 1))
def helium(sign, state, n=60):   # sign：足す +1、引く −1。返すのは（エネルギー、反発、引力。eV）と r1 + r2 の平均
    g_ = np.random.default_rng(1)
    a, b, c = g_.uniform(1.5, 2.6, n), np.exp(g_.uniform(math.log(.35), math.log(2.2), n)), g_.uniform(-.15, .6, n)
    S_ = T_ = N_ = R_ = D_ = 0
    for p, q, sg in ((a, b, 1), (b, a, sign)):
        I = lambda l, m, k: sg * tri(l, m, k, a[:, None] + p, b[:, None] + q, c[:, None] + c)
        S_, N_, R_, D_ = S_ + I(1, 1, 1), N_ + I(0, 1, 1) + I(1, 0, 1), R_ + I(1, 1, 0), D_ + I(2, 1, 1) + I(1, 2, 1)
        T_ = T_ + .5 * ((a[:, None] * p + b[:, None] * q + 2 * c[:, None] * c) * I(1, 1, 1)
                        + (a[:, None] * c + c[:, None] * p) * (I(2, 1, 0) + I(0, 1, 2) - I(0, 3, 0)) / 2
                        + (b[:, None] * c + c[:, None] * q) * (I(1, 2, 0) + I(1, 0, 2) - I(3, 0, 0)) / 2)
    d = 1 / np.sqrt(np.diag(S_))
    S_, T_, N_, R_, D_ = ((M + M.T) / 2 * d[:, None] * d for M in (S_, T_, N_, R_, D_))
    w_e, U_ = np.linalg.eigh(S_)
    X_ = U_[:, w_e > 1e-10] / np.sqrt(w_e[w_e > 1e-10])
    e_, C_ = np.linalg.eigh(X_.T @ (T_ - 2 * N_ + R_) @ X_)
    v_ = X_ @ C_[:, state]
    return [float(z) for z in (27.2114 * e_[state], 27.2114 * (v_ @ R_ @ v_), -54.4228 * (v_ @ N_ @ v_), v_ @ D_ @ v_)]
h1, h3 = helium(1, 1), helium(-1, 0)
check(f"本物のヘリウムを解くと、測った値になる（1重項 {h1[0]:.1f}、3重項 {h3[0]:.1f} eV）", near(h1[0], -58.4, .05) and near(h3[0], -59.2, .05))
check(f"反発は3重項のほうが少し大きい（{h3[1]:.1f} と {h1[1]:.1f} eV）、引力は3重項のほうが強い（{h3[2]:.1f} と {h1[2]:.1f} eV）、雲は縮んでいる（r1 + r2 の平均 {h3[3]:.2f} と {h1[3]:.2f}）", 0 < h3[1] - h1[1] < 1 and h3[2] < h1[2] - 1.5 and h3[3] < h1[3])

# ── 第5章 ─────────────────────────────────────────
f2_ = 2000 / (4 * math.pi)
check(f"断面積 2000 fm²（20 b）：|f|² = 約160 fm²（{f2_:.0f}）、|f| = 約 13 fm（{math.sqrt(f2_):.1f}）、2 fm の約6倍", near(f2_, 160, 1.5) and near(math.sqrt(f2_), 12.6, .02) and near(math.sqrt(f2_) / 2, 6.3, .02))
check("1 fm = 1e-15 m は、1兆分の1 mm", near(1e-15 / 1e-3, 1e-12, 1e-24))
z_, kk = sp.symbols("z k", positive=True)
sph = sp.exp(sp.I * kk * r) / r
check("広がる波 e^{ikr}/r は、標的の外で (∇²+k²)ψ = 0 を満たす", sp.simplify(sp.diff(r * sph, r, 2) / r + kk**2 * sph) == 0)
a4, a2 = math.degrees(math.asin(1 / 4)), math.degrees(math.asin(1 / 2))
check(f"幅が波長の4倍：となりとの差 λ sinθ = λ/4 で {a4:.1f}°、2倍：30°", near(a4, 14.5, .03) and near(a2, 30, 1e-9))
I52 = lambda th, W: np.sinc(W * np.sin(np.radians(th)))**2       # np.sinc(x) = sin(πx)/(πx)
check("図5.2 右：(sin u/u)²、u = πW sinθ/λ の最初の0が 14.5° と 30°", near(I52(a4, 4), 0, 1e-12) and near(I52(30, 2), 0, 1e-12) and I52(np.linspace(.1, a4 - .1, 200), 4).min() > 0 and I52(np.linspace(.1, 29.9, 200), 2).min() > 0)
n = 4000
xs = (np.arange(n) + .5) / n * 4        # 波長を1とした、幅4の棒
part = [np.exp(2j * math.pi * xs[i * n // 4:(i + 1) * n // 4] * math.sin(math.radians(a4))).sum() for i in range(4)]
check("4つの部分の矢印は同じ長さで 90° ずつ回り、合計 0", np.allclose([part[i + 1] / part[i] for i in range(3)], 1j, atol=1e-6) and abs(sum(part)) < 1e-6 * n)
half = lambda W: next(th for th in np.linspace(0, 90, 90001) if I52(th, W) < .5)
check(f"幅が2倍なら、前に集まる角はおよそ半分（半分の強さになる角 {half(4):.1f}° と {half(2):.1f}°）", near(half(2) / half(4), 2, .05))
gau = lambda kb: 2 * math.degrees(math.asin(math.sqrt(2) / (2 * kb)))
check(f"ふちのぼやけた標的（ガウス型）でも同じ：{gau(10):.1f}° と {gau(20):.1f}°", near(gau(10) / gau(20), 2, .01))
th = sp.symbols("theta", positive=True)
check("q = 2k sin(θ/2) は 2k をこえない。小さな角では小さい", sp.simplify(sp.sqrt(2 - 2 * sp.cos(th)).subs(th, sp.pi)) == 2)
check("ラザフォードの式：真うしろは 90° の 1/4", near(math.sin(math.pi / 4)**4 / 1, .25, 1e-12))
m_, ka_, q_, hb, a_, E_ = sp.symbols("m kappa q hbar a E", positive=True)
Vq = 4 * sp.pi / q_ * ka_ * sp.integrate(sp.exp(-r / a_) * sp.sin(q_ * r), (r, 0, sp.oo))
fB = sp.limit(sp.simplify(-m_ / (2 * sp.pi * hb**2) * Vq), a_, sp.oo)
fR = fB.subs(q_, 2 * sp.sqrt(2 * m_ * E_) / hb * sp.sin(th / 2))
check("ボルン近似 f = −m Ṽ/(2πħ²) で電気の力：f² = (κ/4E)²/sin⁴(θ/2)、ħ は消える", sp.simplify(fR**2 - (ka_ / (4 * E_))**2 / sp.sin(th / 2)**4) == 0)
check("力の符号を逆にすると f は −f、f² は同じ", sp.simplify(fB.subs(ka_, -ka_) + fB) == 0)

# ── 第6章 ─────────────────────────────────────────
f_ = sp.symbols("f", real=True)
check("かたい球：1 + f/a = 0 → f = −a、断面積 4πa² は正面の面積の4倍", sp.solve(1 + f_ / a_, f_) == [-a_])
kat = .01
check("遅い粒子（ka = 0.01）の (4π/k²) sin²(ka) は 4πa² とほぼ同じ", near(4 * math.sin(kat)**2 / kat**2, 4, 1e-3))
K61 = math.sqrt(1 + 1.44)
d61 = math.atan(math.tan(K61) / K61) - 1
check(f"図6.1 (b) 井戸 K0a = 1.2、ka = 1：位相のずれ {d61:.2f} rad（本編 図9.1 の 0.56）、内へ", near(d61, .56, .005))
Bc = math.sin(1 + d61) / math.sin(K61)
check("図6.1 (b) 表面で値も傾きもつながる", near(Bc * math.sin(K61), math.sin(1 + d61), 1e-12) and near(Bc * K61 * math.cos(K61), math.cos(1 + d61), 1e-9))
check("図6.1 (a) かたい球：山は 7.854 から 8.854 へ、半径のぶん外へ", near(math.sin(8.854 - 1), 1, 1e-6) and near(math.sin(7.854), 1, 1e-6))
dl = sp.symbols("delta", real=True)
f0 = sp.exp(sp.I * dl) * sp.sin(dl) / kk
check("光学定理：回っていない波だけなら 4π|f|² = (4π/k) Im f(0)", sp.simplify(sp.expand_complex(4 * sp.pi * f0 * sp.conjugate(f0) - 4 * sp.pi / kk * sp.im(f0))) == 0)
sig = 3 / 4 * 4 * math.pi * 5.4**2 + 1 / 4 * 4 * math.pi * 23.7**2
check(f"中性子と陽子の断面積（本編 第10節の測った値から）：{sig:.0f} fm² で 2000 fm² ほど", near(sig, 2000, 80))
# 薄い殻：半径 1 nm、g = 20、電子
unit = hbar**2 / (me * (1e-9)**2) / e       # ħ²/(ma²)（eV）
check(f"ħ²/(2ma²) = 0.0381 eV（{unit / 2:.4f}）", near(unit / 2, .0381, 5e-5))
gg = 20
F = lambda u: math.cos(u) / math.sin(u) + gg / u
lo, hi = 2.9, 3.05
for _ in range(80):
    mid = (lo + hi) / 2
    lo, hi = (mid, hi) if F(mid) > 0 else (lo, mid)
xr = lo
Er = unit / 2 * xr**2
Gam = 2 * xr**3 / (xr**2 + gg**2 + gg) * unit
check(f"殻の共鳴：ka = {xr:.3f}、エネルギー {Er:.4f} eV（0.34 eV）、幅 Γ = {Gam:.5f} eV（0.0095 eV）", near(Er, .3413, 2e-4) and near(Gam, .0095, 5e-5))
v = hbar * xr / (me * 1e-9)
trip = 2e-9 / v
T = 1 / (1 + gg**2 / (4 * xr**2))
check(f"殻から殻まで {trip * 1e15:.1f} fs（5.8 fs）、通りぬける確率 {T:.3f}（約8%）、平均 {1 / T:.1f} 回（12回ほど）", near(trip * 1e15, 5.8, .05) and near(T, .08, .003) and near(1 / T, 12, .3))
check(f"とどまる時間：回数から {trip / T * 1e15:.0f} fs（約70）、ħ/Γ から {hbar_eV / Gam * 1e15:.0f} fs（約69）", near(trip / T * 1e15, 70, 1) and near(hbar_eV / Gam * 1e15, 69, .5))
def S63(En):
    u = math.sqrt(En / .0381)
    Th = math.atan2(1, math.cos(u) / math.sin(u) + gg / u)
    return math.sin(Th - u)**2, Th - u
Es = np.linspace(.24, .445, 4001)
sv = np.array([S63(E0)[0] for E0 in Es])
near_r = (Es > .32) & (Es < .36)
pk = Es[near_r][sv[near_r].argmax()]
check(f"図6.3 山の頂上は {pk:.4f} eV で高さ {sv[near_r].max():.3f}（上限1）", near(pk, .3405, .002) and sv[near_r].max() > .995)
ab = Es[near_r][sv[near_r] > .5]
def A63(En):
    u = np.sqrt(En / .0381)
    return 1 / (np.sin(u)**2 + (np.cos(u) + gg * np.sin(u) / u)**2)
for En in (.30, .3413, .36):         # 表面 r = a で、中の B sin kr と外の sin(kr + δ0) がつながる
    u = math.sqrt(En / .0381)
    check(f"図6.3 中の波の強さの式（{En} eV）：sin²(ka + δ0)/sin²(ka)", near(A63(En), math.sin(u + S63(En)[1])**2 / math.sin(u)**2, 1e-9 * A63(En)))
Ef = np.linspace(.32, .36, 40001)
Af = A63(Ef)
wi = Ef[Af > Af.max() / 2]
check(f"図6.3 中の波（青）：いちばん強いのは {Ef[Af.argmax()]:.4f} eV で {Af.max():.2f}（図のコードの 0.3420 と 46.54）", near(Ef[Af.argmax()], .3420, 1e-4) and near(Af.max(), 46.54, .01))
check(f"図6.3 中の波（青）の、半分の高さの幅 {wi.max() - wi.min():.5f} eV は Γ と2%以内で同じ", near((wi.max() - wi.min()) / Gam, 1, .02))
check(f"図6.3 赤い線の両はしは、青い山の半分の高さの上（{wi.min():.4f}〜{wi.max():.4f} eV）", near(wi.min(), .3420 - .0095 / 2, 2e-4) and near(wi.max(), .3420 + .0095 / 2, 2e-4))
check(f"図6.3 散乱の山（橙）の、半分の高さの幅 {ab.max() - ab.min():.4f} eV は Γ より2割ほど広く、左へふくらむ", 1.15 < (ab.max() - ab.min()) / Gam < 1.35 and .3420 - ab.min() > 1.5 * (ab.max() - .3420))
ph = np.unwrap([2 * S63(E0)[1] for E0 in np.linspace(.30, .39, 2001)]) / 2
back = math.sqrt(.39 / .0381) - math.sqrt(.30 / .0381)
check(f"山を通るあいだに、位相のずれは 180° ほど増える（{math.degrees(ph[-1] - ph[0] + back):.0f}°、球の分のゆっくりした減りを除く）", 145 < math.degrees(ph[-1] - ph[0] + back) < 185)
check("図6.3 の数：0.3420、Γ = 0.0095、g = 20 が図のコードと同じ", "let Er = 0.3420" in FIGS and "/ 46.54" in FIGS and "let Ga = 0.0095" in FIGS and "let g63 = 20" in FIGS)

# 弾性散乱では入射波と散乱波の波数の大きさは同じ。長さの単位は入射波の波長。
lengths53 = [1 / abs(np.exp(1j * math.radians(angle)) - 1) for angle in (30, 90)]
check("図5.3 2つの波数ベクトルの差から求めた長さ", [round(d, 2) for d in lengths53] == [1.93, 0.71])

raise SystemExit(0 if ok_all else 1)
