#!/usr/bin/env python3
"""読み物 第50巻「場の量子論入門Ⅰ」の検算。本文・図・ことばの表に書いた数と式を、本文とは独立に確かめる。
図の曲線の式は readers/r50/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r50/checks/check_r50.py   （各行が OK なら合格）"""
import math
import pathlib
import re

import numpy as np
import sympy as sp
from scipy.integrate import dblquad, quad

ok_all = True
HERE = pathlib.Path(__file__).resolve().parent.parent
pi = math.pi


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(a, b, tol):
    return abs(a - b) <= tol * abs(b)


def near(a, b, tol=1e-12):
    a, b = np.atleast_1d(a), np.atleast_1d(b)
    return a.shape == b.shape and bool(np.all(np.abs(a - b) <= tol))


# 本編 第50巻の地図と同じ値（MeV、MeV·fm、eV·s、eV/T）
me, hbarc, hbar, al, muB, ER = 0.511, 197.3, 6.582e-16, 1 / 137.0, 5.79e-5, 13.6
h = 2 * pi * hbar
txt = {f.stem: f.read_text() for f in HERE.glob("*.typ")}
figs = txt["figs"]
I2 = np.eye(2)
sx, sy, sz = np.array([[0, 1], [1, 0]], complex), np.array([[0, -1j], [1j, 0]]), np.array([[1, 0], [0, -1]], complex)
Z = np.zeros((2, 2))
beta = np.block([[I2, Z], [Z, -I2]])
alpha = [np.block([[Z, s], [s, Z]]) for s in (sx, sy, sz)]
Sigma = [np.block([[s, Z], [Z, s]]) for s in (sx, sy, sz)]


def comm(a, b):
    return a @ b - b @ a


def anti(a, b):
    return a @ b + b @ a


# ── はじめに・おわりに ─────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\(.*?\),\s*(\d)\)", figs))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])
check("はじめに 電子の質量 0.511 MeV の逆数は 386 fm", rel(hbarc / me, 386, 1e-3))

# ── 第1章 ─────────────────────────────────────────
g1 = 1 + 1 / me
v1 = math.sqrt(1 - 1 / g1**2)
check(f"1章 運動エネルギー 1 MeV：遅い式の速さは光の {math.sqrt(2 / me):.2f} 倍（およそ2倍）", rel(math.sqrt(2 / me), 2, .02))
check(f"1章 相対論では光の {v1:.3f}（94%）", rel(v1, .94, 3e-3))
p1 = math.sqrt(g1**2 - 1)
check(f"1章・図1.1 1 MeV の電子は p/m = {p1:.3f}、E/m = {g1:.3f}（図の p1MeV と同じ）", near(p1, float(re.search(r"p1MeV = ([\d.]+)", figs)[1]), 1e-3))
check(f"1章 同じ運動量で、遅い式の運動エネルギーは {p1**2 / 2 * me:.2f} MeV（約2倍）", rel(p1**2 / 2 * me, 2, .02))
check("図1.1 遅い式の曲線は p = 2.57 で 4.3 まで（軸の中）、相対論は光の線より上で、遅い式より下",
      1 + 2.57**2 / 2 <= 4.31 and all(x < math.sqrt(1 + x * x) <= 1 + x * x / 2 for x in np.linspace(0.01, 3.25, 60)))
check("1章 3² + 4² = 25 = 5²、速さ 3 ÷ 5 = 60%", 3**2 + 4**2 == 25 == 5**2 and 3 / 5 == .6)
t, x, E, p, m = sp.symbols("t x E p m", real=True)
pw = sp.exp(sp.I * (p * x - E * t))
check("1章 時刻で1回微分して i をかけると E 倍、2回で E² 倍。場所で2回微分してマイナスで p² 倍",
      all(sp.simplify(e) == 0 for e in (sp.I * sp.diff(pw, t) - E * pw, -sp.diff(pw, t, 2) - E**2 * pw, -sp.diff(pw, x, 2) - p**2 * pw)))
check("1章 クライン-ゴルドン方程式に平面波を入れると E² = p² + m²", sp.simplify((-sp.diff(pw, t, 2) + sp.diff(pw, x, 2) - m**2 * pw) / pw - (E**2 - p**2 - m**2)) == 0)
check("1章 止まった電子の矢印は1秒に 1.2 × 10²⁰ 回", rel(me * 1e6 / h, 1.2e20, .04))
check(f"1章 13.6 eV は静止エネルギーの {me * 1e6 / ER:.0f} 分の1（約4万分の1）", rel(me * 1e6 / ER, 4e4, .07))
check("1章 101² − 100² = 201 = 2 × 100 × 1 + 1²、201 ÷ 200 = 1.005", 101**2 - 100**2 == 201 == 2 * 100 * 1 + 1 and 201 / 200 == 1.005)
psi = sp.Function("psi")(t, x)
phi = sp.exp(-sp.I * m * t) * psi
kg = sp.simplify(sp.exp(sp.I * m * t) * (sp.diff(phi, t, 2) - sp.diff(phi, x, 2) + m**2 * phi))
check("1章 速い回転をくくり出すと −2im ∂ψ/∂t + ∂²ψ/∂t² − ∂²ψ/∂x² = 0（m² の項は消える）",
      sp.simplify(kg - (-2 * sp.I * m * sp.diff(psi, t) + sp.diff(psi, t, 2) - sp.diff(psi, x, 2))) == 0)
check(f"1章 忘れた項と残した項の比 {ER / (2 * me * 1e6) * 100:.4f}%（0.001% ほど）", rel(ER / (2 * me * 1e6), 1e-5, .4))
check("1章 E = −5 も 2乗すれば 25", (-5)**2 == 25)
check("図1.2 1コマ 70° のうち 60° が速い回転、10° が残り", 70 - 60 == 10 and "(1, 70, c.blue" in figs and "(0, 10, c.blue" in figs)

# ── 第2章 ─────────────────────────────────────────
ts = np.linspace(0, 2 * pi, 121)
check("2章・図2.2 cos mt = (e^{−imt} + e^{imt})/2。はじめの値 1、変わる速さ 0", near(np.cos(ts), (np.exp(-1j * ts) + np.exp(1j * ts)) / 2))
check("2章 60° では、片方の横の成分が 1/4、足して 1/2 = cos 60°。上下の成分は打ち消す",
      near(.5 * math.cos(pi / 3), .25) and near(2 * .25, math.cos(pi / 3)) and near(.5 * math.sin(-pi / 3) + .5 * math.sin(pi / 3), 0))
check("2章 cos mt は −∂²φ/∂t² = m²φ の解", sp.simplify(sp.diff(sp.cos(m * t), t, 2) + m**2 * sp.cos(m * t)) == 0)


def AB(phi0, dphi0, w):
    return (phi0 + 1j * dphi0 / w) / 2, (phi0 - 1j * dphi0 / w) / 2


check("2章 φ = 1、変わる速さ 0 なら、正も負も 1/2", near(AB(1, 0, 1), (.5, .5)))
check("2章 負の分が0になるのは、変わる速さが −im のとき", near(AB(1, -1j, 1), (1, 0)))
check("2章 質量が2倍になる作り話：正の分 3/4、負の分 1/4（足して1、差は 1/2）", near(AB(1, -1j, 2), (.75, .25)) and near(sum(AB(1, -1j, 2)), 1) and near(AB(1, -1j, 2)[0] - AB(1, -1j, 2)[1], 1 / 2))


def rho(f, df, mm=1.0):
    return (1j / (2 * mm) * (np.conj(f) * df - f * np.conj(df))).real


check("2章 cos mt は、mt = 90° でどこでも0（長さの2乗の合計は変わってしまう）", near(math.cos(pi / 2), 0))
R, w = 1.7, .6
check("2章 ρ は「長さの2乗 × 時計回りの速さ ÷ m」", near(rho(R * np.exp(-1j * w * .4), -1j * w * R * np.exp(-1j * w * .4)), R**2 * w))
f = np.exp(-1j * ts) + 2 * np.exp(1j * ts)
df = -1j * np.exp(-1j * ts) + 2j * np.exp(1j * ts)
check("2章 正の長さ1、負の長さ2：ρ = 1² − 2² = −3（どの時刻でも）", near(rho(f, df), np.full(ts.shape, -3.0), 1e-12))
f0, df0 = 1.5 - 1, -1.5j + 2j
check(f"2章 正のエネルギーだけの重ね合わせでも ρ = {float(rho(f0, df0)):.2f} < 0 の場所ができる", near(rho(f0, df0), -.25))
check("図2.3 すき間は m から −m まで（0.75 と −0.75 に描き、幅は 2m）", "(0, 0.75), (W, 2.0)" in figs and "(0, -2.35), (W, -0.75)" in figs)

# ── 第3章 ─────────────────────────────────────────
a, b = sp.symbols("a b", commutative=False)
check("3章・図3.1 (3a + 4b)² = 9a² + 12ab + 12ba + 16b²", sp.expand((3 * a + 4 * b)**2 - (9 * a**2 + 12 * a * b + 12 * b * a + 16 * b**2)) == 0)
check("3章 ふつうの数では ab + ba = ±2 で、0にならない", {i * j + j * i for i in (1, -1) for j in (1, -1)} == {2, -2})
v = np.array([2, 1])
check("3章・図3.2 (2, 1) → σz → (2, −1) → σx → (−1, 2)", near(sz @ v, [2, -1]) and near(sx @ sz @ v, [-1, 2]))
check("3章・図3.2 (2, 1) → σx → (1, 2) → σz → (1, −2)", near(sx @ v, [1, 2]) and near(sz @ sx @ v, [1, -2]))
check("3章 どんな組でも足すと0（σxσz + σzσx = 0）、2乗は1", near(anti(sx, sz), Z) and near(sx @ sx, I2) and near(sz @ sz, I2))
M5 = 3 * sx + 4 * sz
check("3章 (3σx + 4σz)² = 25 I", near(M5 @ M5, 25 * I2))
check("3章 (3, 1) → (15, 5) = 5倍、(1, −3) → (−5, 15) = −5倍", near(M5 @ [3, 1], [15, 5]) and near(M5 @ [1, -3], [-5, 15]))
check("3章 途中：σx(3, 1) = (1, 3)、σz(3, 1) = (3, −1)、σx(1, −3) = (−3, 1)、σz(1, −3) = (1, 3)",
      near(sx @ [3, 1], [1, 3]) and near(sz @ [3, 1], [3, -1]) and near(sx @ [1, -3], [-3, 1]) and near(sz @ [1, -3], [1, 3]))
check("3章・図3.3 2行2列では、σx・σy・σz のどれとも反交換する行列は0だけ（4つ目はない）",
      np.linalg.matrix_rank(np.vstack([np.kron(s, I2) + np.kron(I2, s.T) for s in (sx, sy, sz)])) == 4)
mats = alpha + [beta]
check("3章・図3.3 4行4列の α・β は、どの2つも順番で符号が変わり、2乗は1、エルミート",
      all(near(anti(A, B), 2 * np.eye(4) * (i == j)) for i, A in enumerate(mats) for j, B in enumerate(mats)) and all(near(A, A.conj().T) for A in mats))
check("3章 2乗が1で、反交換する相手がある行列はトレースが0なので、奇数の行列（3行3列）では作れない", all(abs(sum(s)) != 0 for s in ((1, 1, 1), (1, 1, -1), (1, -1, -1), (-1, -1, -1))))
rng = np.random.default_rng(0)
P = rng.normal(size=3)
H = sum(P[i] * alpha[i] for i in range(3)) + .8 * beta
check("3章 (α·p + βm)² = p² + m²（空間の中でも）", near(H @ H, (P @ P + .64) * np.eye(4), 1e-10))
check("3章 β の対角は 1、1、−1、−1", near(np.diag(beta), [1, 1, -1, -1]))
u0 = rng.normal(size=4) + 1j * rng.normal(size=4)
ev, U = np.linalg.eigh(H)
ut = U @ (np.exp(-1j * ev * 1.9) * (U.conj().T @ u0))
check("3章 4つの大きさの2乗の和は、時間がたっても変わらない", near(np.vdot(ut, ut).real, np.vdot(u0, u0).real, 1e-10))

# ── 第4章 ─────────────────────────────────────────
gm = [beta] + [beta @ A for A in alpha]
# 運動量は水平面、大きさ 3、向きは一様（軌道の縦の成分 0）、出発は1つ目の成分だけ
pp, mm, EE = 3.0, 4.0, 5.0
N = 64
ang = 2 * pi * np.arange(N) / N


def ledger(tt):
    psi = np.zeros((N, 4), complex)
    for i, th in enumerate(ang):
        Hp = pp * (math.cos(th) * alpha[0] + math.sin(th) * alpha[1]) + mm * beta
        psi[i] = (math.cos(EE * tt) * np.eye(4) - 1j * math.sin(EE * tt) / EE * Hp) @ np.array([1, 0, 0, 0])
    nrm = np.sum(abs(psi)**2)
    S = np.einsum("ia,ab,ib->", psi.conj(), Sigma[2] / 2, psi).real / nrm
    k = np.fft.fftfreq(N, 1 / N)[:, None]
    c_ = np.fft.fft(psi, axis=0)
    L = np.sum(k * abs(c_)**2).real / np.sum(abs(c_)**2)
    return L, S


us = np.linspace(0, 2, 41)
led = np.array([ledger(u * pi / EE) for u in us])
check("4章・図4.2 軌道 0.36 sin²(Et)、スピン 0.50 − 0.36 sin²(Et)（4行4列の行列で時間発展させて計算）",
      near(led[:, 0], .36 * np.sin(pi * us)**2, 1e-10) and near(led[:, 1], .5 - .36 * np.sin(pi * us)**2, 1e-10))
check("4章・図4.2 いちばん大きいとき、軌道 0.36、スピン 0.14、和はいつも 0.50", near(max(led[:, 0]), .36, 1e-10) and near(min(led[:, 1]), .14, 1e-10) and near(led.sum(axis=1), np.full(41, .5), 1e-10))
check("4章 1 や 1/4 で数えると、和はゆれる", all(np.ptp(led[:, 0] + 2 * k_ * led[:, 1]) > .1 for k_ in (1, .25)))
check("図4.2 の式が同じ（0.36、0.5）", "0.5 - 0.36 * calc.pow(calc.sin(u * 180deg), 2)" in figs and "0.36 * calc.pow(calc.sin(u * 180deg), 2)" in figs)
eps = np.zeros((3, 3, 3))
for i, j, k_ in ((0, 1, 2), (1, 2, 0), (2, 0, 1)):
    eps[i, j, k_], eps[j, i, k_] = 1, -1
cross = [sum(eps[k_, i, j] * alpha[i] * P[j] for i in range(3) for j in range(3)) for k_ in range(3)]
check("4章 どの向きでも、[H, Σ/2] = i(α × p) で、軌道の [H, L] = −i(α × p) と打ち消し合う", all(near(comm(H, Sigma[k_] / 2), 1j * cross[k_], 1e-10) for k_ in range(3)))
ep = math.sqrt(P @ P + .64)
Pl = (np.eye(4) + H / ep) / 2
check("4章 正のエネルギーの波だけなら、α は p/E と同じで、外積の平均は0（平均はゆれない）", all(near(Pl @ alpha[k_] @ Pl, P[k_] / ep * Pl, 1e-10) and near(Pl @ cross[k_] @ Pl, np.zeros((4, 4)), 1e-10) for k_ in range(3)))
check("4章 出発の波 (1, 0, 0, 0) は、正と負のエネルギーの混ぜ合わせ", 0 < np.vdot(Pl[:, 0], Pl[:, 0]).real < 1)
check("4章 Σz の値は、成分の順に 1、−1、1、−1（1・3つ目が上向き、2・4つ目が下向き）", near(np.diag(Sigma[2]), [1, -1, 1, -1]))
check("4章 3と4と5の電子：3 ÷ (5 + 4) = 1/3、確率は 9 対 1", near(3 / (5 + 4), 1 / 3) and near((3 / 9)**2, 1 / 9))
u345 = np.array([1, 0, 1 / 3, 0])
check("4章 (1, 0, 1/3, 0) は、縦に進む3と4と5の電子の、エネルギー 5 の解", near((3 * alpha[2] + 4 * beta) @ u345, 5 * u345, 1e-12))
check("4章 水素原子の電子では 0.36%、運動量 1.0 MeV で 61%", rel(al / 2, .0036, .02) and rel(1 / (math.hypot(1, me) + me), .61, 5e-3))
ev345 = np.linalg.eigvalsh(3 * alpha[2] + 4 * beta)
check("4章 運動量を決めると、エネルギー 5 が2つ、−5 が2つ", near(ev345, [-5, -5, 5, 5], 1e-10))

# ── 第5章 ─────────────────────────────────────────
check("5章 1 T で、g = 2 なら 28 GHz、g = 1 なら 14 GHz", rel(2 * muB / h, 28e9, 2e-3) and rel(muB / h, 14e9, 2e-3))
X, Y, q, B = sp.symbols("x y q B", real=True)
F = sp.Function("f")(X, Y)
px = lambda g: -sp.I * sp.diff(g, X) + q * B * Y / 2 * g      # A = (−By/2, Bx/2)
py = lambda g: -sp.I * sp.diff(g, Y) - q * B * X / 2 * g
check("5章 πxπy − πyπx = iqB（順番の差が、磁場の分だけ残る）", sp.simplify(px(py(F)) - py(px(F)) - sp.I * q * B * F) == 0)
check("5章 σxσy = iσz なので、(σ·π)² の残りは i × iqB σz = −qBσz", near(sx @ sy, 1j * sz) and near(anti(sx, sy), Z) and near(1j * 1j, -1))
cx, cy = .3, -.2
s1, s2 = 1.1, .7
A_ = lambda X_, Y_: (-Y_ / 2, X_ / 2)
leg = lambda x0, y0, x1, y1: quad(lambda s: A_(x0 + s * (x1 - x0), y0 + s * (y1 - y0))[0] * (x1 - x0) + A_(x0 + s * (x1 - x0), y0 + s * (y1 - y0))[1] * (y1 - y0), 0, 1)[0]
r_u = leg(cx, cy, cx + s1, cy) + leg(cx + s1, cy, cx + s1, cy + s2)
u_r = leg(cx, cy, cx, cy + s2) + leg(cx, cy + s2, cx + s1, cy + s2)
check("5章・図5.1 右→上 と 上→右 で、A を足した値の差は、囲んだ面積 × 磁場", near(r_u - u_r, s1 * s2, 1e-10))
check("5章 スピンの ±1/2 は σ の ±1 の半分（σ = 2S なので g = 2）", near(np.linalg.eigvalsh(sz), [-1, 1]) and near(np.linalg.eigvalsh(sz / 2), [-.5, .5]))
check("5章 水素原子の電子の速さは光の 0.7%（百分の一より遅い）", rel(al, .0073, .01) and al < .01)
check("5章 201² ÷ (8 × 100³) は約 0.005、1.005 から引くとほぼ1（0.99995）", rel(201**2 / (8 * 100**3), .005, .011) and near(1.005 - 201**2 / (8 * 100**3), 1, 1e-4))
z = sp.symbols("z", positive=True)
check("5章 √(p² + m²) の展開の3つ目は −p⁴/(8m³)", sp.series(sp.sqrt(z**2 + 1), z, 0, 6).removeO().coeff(z, 4) == -sp.Rational(1, 8))
r, aa, M, A = sp.symbols("r a m alpha", positive=True)
psi1 = sp.exp(-r / aa) / sp.sqrt(sp.pi * aa**3)
mean = lambda g: sp.integrate(4 * sp.pi * r**2 * g * psi1**2, (r, 0, sp.oo))
E1 = -M * A**2 / 2
sub = {aa: 1 / (M * A)}
kin = sp.simplify((-(E1**2 + 2 * E1 * A * mean(1 / r) + A**2 * mean(1 / r**2)) / (2 * M)).subs(sub))
dar = sp.simplify((sp.pi * A / (2 * M**2) * psi1.subs(r, 0)**2).subs(sub))
check(f"5章・図5.3 1s：速さの直し {sp.simplify(kin / (M * A**4))}、場所のぼやけ {sp.simplify(dar / (M * A**4))}（mα⁴ が単位）", sp.simplify(kin + sp.Rational(5, 8) * M * A**4) == 0 and sp.simplify(dar - M * A**4 / 2) == 0)
check("5章・図5.3 合計 −5/8 + 1/2 + 0 = −1/8", -5 / 8 + 1 / 2 + 0 == -1 / 8 and "-5 / 8, [$-5" in figs and "1 / 2, [$+1" in figs and "-1 / 8, [$-1" in figs)
j_, n_ = sp.Rational(1, 2), 1
gam = sp.sqrt(1 - A**2)
check("5章 厳密な 1s のエネルギー m√(1 − α²) を展開しても −mα⁴/8", sp.series(gam, A, 0, 6).removeO().coeff(A, 4) == -sp.Rational(1, 8))
ma4 = me * 1e6 * al**4
check(f"5章 mα⁴ = {ma4:.3e} eV（1.45 × 10⁻³）、8分の1は {ma4 / 8:.2e} eV（1.8 × 10⁻⁴）", rel(ma4, 1.45e-3, 1e-2) and rel(ma4 / 8, 1.8e-4, .01))
check(f"5章 13.6 eV の {ER / (ma4 / 8):.0f} 分の1（約75000分の1）", rel(ER / (ma4 / 8), 7.5e4, .01))
check("5章 2p の差 mα⁴/32 = 4.5 × 10⁻⁵ eV（第43巻と同じ）", rel(ma4 / 32, 4.5e-5, .01))
check("5章・図5.2 ならす幅 1/m は、原子の大きさ 1/(mα) の 1/137。386 fm", near((1 / me) / (1 / (me * al)), al) and rel(hbarc / me, 386, 1e-3))
hh, d0 = .6, 1.5
avg = lambda d: quad(lambda c_: -.5 / math.sqrt(d * d + hh * hh - 2 * d * hh * c_), -1, 1)[0]
check("図5.2(a) 半径 h の球面の平均は、外では −1/r のまま、内では −1/h（橙の破線）", near(avg(d0), -1 / d0, 1e-8) and near(avg(.2), -1 / hh, 1e-8) and "-sy / h), (h * sx, -sy / h)" in figs)
check("5章 6つのとなりの平均は (h²/6)∇²V なので、h = 1/m なら係数 1/6（正しくは 1/8）",
      sp.limit((sum(sp.exp(s_ * z) for s_ in (1, -1)) + 4 - 6) / 6 / z**2, z, 0) == sp.Rational(1, 6))
check("図5.2(b) s 状態は中心で0でなく、p 状態は中心で0", 1.5 * math.exp(0) > 0 and 1.1 * 0**2 / 4 * math.exp(2) == 0)

# ── 第6章 ─────────────────────────────────────────
check("6章 空席：0 − (−5) = 5、0 − 3 = −3、0 − (−1) = 1、質量は √(5² − 3²) = 4", (0 - (-5), 0 - 3, 0 - (-1)) == (5, -3, 1) and math.sqrt(5**2 - (-3)**2) == 4)
# 磁場の中の準位は E = ±√(m² + (σ·π)²)、(σ·π)² = π² − qBσz。いちばん低い段で、スピンによる差から磁石の強さを読む（m = 1、電子は q = −1）
Bz = 1e-4
Ez = lambda sign, sg: sign * math.sqrt(1 + Bz + Bz * sg)
mag = lambda sign, sg: -sg * (Ez(sign, 1) - Ez(sign, -1)) / (2 * Bz)
check("6章 磁石は、正のエネルギーの電子ではスピンと逆向き、海の電子では同じ向き（大きさは 1/(2m)）", near(mag(1, 1), -.5, 1e-3) and near(mag(-1, 1), .5, 1e-3))
check("6章 空席（引き算でスピンも磁石も符号が逆）では、磁石はスピンと同じ向きで、電子と逆", all((0 - mag(-1, s_)) * (0 - s_) > 0 > mag(1, s_) * s_ for s_ in (1, -1)))
check("6章・図6.3 2 × 0.511 = 1.022 MeV、対消滅の光は 511 keV ずつ", near(2 * me, 1.022) and me * 1000 == 511)
pa, pb = rng.normal(size=(2000, 3)) * 5, rng.normal(size=(2000, 3)) * 5
Eab = np.sqrt((pa**2).sum(1) + me**2) + np.sqrt((pb**2).sum(1) + me**2)
check("6章 光1つ（E = |p|）は1組になれない：どんな1組でも、エネルギーの和は運動量の和より大きい（不変質量は 2m 以上）",
      np.all(Eab**2 - ((pa + pb)**2).sum(1) >= (2 * me)**2 - 1e-9))
check("6章・図6.2 右どなりの人が左の空席へ移ると、空席は番号2から3へ（右へ1つ）", "row(0, 0, 2)" in figs and "row(ox2, 0, 3)" in figs)
C_ = 1j * gm[2]
check("6章 C = iγ² は、成分を（符号もつけて）並べかえるだけの行列", near(C_, [[0, 0, 0, 1], [0, 0, -1, 0], [0, -1, 0, 0], [1, 0, 0, 0]]))
# 電荷 q、一様なポテンシャル (a0, A) の中の平面波：H(q) w = E w なら、C w* は H(−q) の固有値 −E、運動量 −p の解
a0, Av, qq = .37, np.array([.2, -.5, .9]), 1.3
Hq = lambda Q, Pv: sum((Pv - Q * Av)[i] * alpha[i] for i in range(3)) + .8 * beta + Q * a0 * np.eye(4)
ew, W = np.linalg.eigh(Hq(qq, P))
check("6章 ψc = iγ²ψ* は、電荷が逆・エネルギーが逆・運動量が逆の粒子の解", all(near(Hq(-qq, -P) @ (C_ @ W[:, i].conj()), -ew[i] * (C_ @ W[:, i].conj()), 1e-10) for i in range(4)))
wneg = np.linalg.eigh(3 * alpha[2] + 4 * beta)[1][:, 0]
check("6章 3と4と5：エネルギー −5、運動量 3 の解は、読みかえると 5 と −3", near((-3 * alpha[2] + 4 * beta) @ (C_ @ wneg.conj()), 5 * (C_ @ wneg.conj()), 1e-10))

# ── 数が原稿にあるか（直したときの取りこぼしを防ぐ） ──────────
for ch, words in {"ch1": ("94%", "4万分の1", "1.005", "0.001%", "60%"), "ch2": ("1^2 - 2^2 = -3", "3 \\/ 4", "1 \\/ 4"), "ch3": ("(15, 5)", "(-5, 15)"), "ch4": ("0.36", "0.14", "0.50", "0.36%", "61%", "9 対 1"),
                  "ch5": ("28 GHz", "14 GHz", "2.0023", "75000分の1", "4.5 times 10^(-5)", "0.005"), "ch6": ("1.022", "511 keV")}.items():
    check(f"{ch} に書いた数 {'、'.join(words)} がある", all(w_ in txt[ch] for w_ in words))

raise SystemExit(0 if ok_all else 1)
