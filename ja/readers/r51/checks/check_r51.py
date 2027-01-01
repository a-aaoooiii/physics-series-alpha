#!/usr/bin/env python3
"""読み物 第51巻「場の量子論入門Ⅱ」の検算。本文・図・ことばの表に出した式と数値を、本文とは別の道すじ
（行列、数値の積分、記号計算）で確かめる。図の式は readers/r51/figs.typ と同じものをここに書き写している。
使い方: python3 -B ja/readers/r51/checks/check_r51.py   （各行が OK なら合格）"""
import cmath
import math
import pathlib
import re
import sys

import numpy as np
import sympy as sp

ng = 0


def check(name, cond):
    global ng
    good = bool(cond)
    ng += not good
    print(("OK  " if good else "NG  ") + name)


def near(a, b, tol=1e-9):
    return abs(a - b) <= tol * max(1.0, abs(b))


def shown(value, text):
    """value を、本文に書いた文字列 text と同じ桁数に丸めると一致するか"""
    s = text.replace(",", "")
    if "e" in s:
        m, e = s.split("e")
        d = len(m.split(".")[1]) if "." in m else 0
        return abs(value / 10 ** int(e) - float(m)) <= 0.5 * 10 ** (-d) + 1e-12
    d = len(s.split(".")[1]) if "." in s else 0
    return abs(value - float(s)) <= 0.5 * 10 ** (-d) + 1e-12


HERE = pathlib.Path(__file__).resolve().parent.parent
T = {f.stem: f.read_text() for f in HERE.glob("*.typ") if not f.name.startswith("_")}
FIG = T["figs"]


def has(stem, *subs):
    return all(s in T[stem] for s in subs)


hbar = 1.054571817e-34      # J s
hbar_eV = 6.582119569e-16   # eV s
kB = 8.617333262e-5         # eV/K
alpha = 1 / 137.035999
me_eV = 0.51099895e6

# ── 見取り図 ────────────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\(.*?\),\s*(\d)(?:,|\))", FIG))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])

# ── 第1章 ───────────────────────────────────────────
K2 = np.array([[2.0, -1.0], [-1.0, 2.0]])   # 床 1、となり 1、質量 1
check("1章 A だけ1：A に −2、B に +1 の力（形が定まらない）", np.allclose(-K2 @ [1, 0], [-2, 1]))
check("1章 そろう形：どちらも −1", np.allclose(-K2 @ [1, 1], [-1, -1]))
check("1章 逆の形：A に −3、B に +3", np.allclose(-K2 @ [1, -1], [-3, 3]))
ev = np.sqrt(np.linalg.eigvalsh(K2))
check("1章 角振動数 1 と √3 = 1.73", near(ev[0], 1) and shown(ev[1], "1.73"))
check("1章 A だけ1 ＝ そろう形の半分 ＋ 逆の形の半分", np.allclose(0.5 * np.array([1, 1]) + 0.5 * np.array([1, -1]), [1, 0]))


def Vb(a, b):  # (床 A, 床 B, あいだ)
    return a * a / 2, b * b / 2, (a - b) ** 2 / 2


check("1章 A だけ1のばねのエネルギー：床 1/2 ＋ あいだ 1/2 = 1", Vb(1, 0) == (0.5, 0, 0.5))
check("1章 そろう形の半分：床 1/8 ずつで 1/4", Vb(.5, .5) == (0.125, 0.125, 0))
check("1章 逆の形の半分：床 1/4、あいだ 1/2（のび 1）で 3/4、2つの和は 1", Vb(.5, -.5) == (0.125, 0.125, 0.5) and sum(Vb(.5, .5)) + sum(Vb(.5, -.5)) == 1)
t = np.linspace(0, 20, 4001)
a_t = 0.5 * np.cos(ev[0] * t) + 0.5 * np.cos(ev[1] * t)
b_t = 0.5 * np.cos(ev[0] * t) - 0.5 * np.cos(ev[1] * t)
acc = np.gradient(np.gradient(a_t, t), t)[5:-5]
check("1章 2つの揺れの重ね合わせが、A の動きの式を満たす", np.max(np.abs(acc - (-2 * a_t + b_t)[5:-5])) < 1e-3)

x, k, m, tt = sp.symbols("x k m t", real=True)
f = sp.cos(k * x)
check("1章 波の形 cos kx：となり −k² 倍、床 −m² 倍（どの場所でも同じ割合）", sp.simplify((sp.diff(f, x, 2) - m**2 * f) / f + k**2 + m**2) == 0)
sol = sp.cos(k * x - sp.sqrt(k**2 + m**2) * tt)
check("1章 φ'' = ∇²φ − m²φ の解は ω = √(k² + m²)", sp.simplify(sp.diff(sol, tt, 2) - sp.diff(sol, x, 2) + m**2 * sol) == 0)
# 輪（長さ 2π）を 4000 点に刻んで、固有値から ω を求める
N = 400
h = 2 * math.pi / N
Lap = (np.roll(np.eye(N), 1, 0) + np.roll(np.eye(N), -1, 0) - 2 * np.eye(N)) / h**2
w = np.sqrt(np.linalg.eigvalsh(np.eye(N) - Lap))
check("1章 輪を刻んだ行列の固有値：1、1.41（2つ）、2.24（2つ）", np.allclose(w[:5], [1, 2**.5, 2**.5, 5**.5, 5**.5], atol=1e-3))
check("1章 数の丸め 1.41、2.24", shown(2**.5, "1.41") and shown(5**.5, "2.24"))
check("1章 倍率：k = 0, 1, 2 で 1、2、5 倍（となり 0、1、4 と 床 1）", [q * q + 1 for q in (0, 1, 2)] == [1, 2, 5])
# エネルギーの足し算（1次元の輪、m = 1、適当な複素振幅で）
rng = np.random.default_rng(1)
ks = np.arange(-6, 7)
al = rng.normal(size=ks.size) + 1j * rng.normal(size=ks.size)
wk = np.sqrt(ks**2 + 1.0)
X = np.linspace(0, 2 * math.pi, 512, endpoint=False)
V = 2 * math.pi


def field(t0):
    ph = np.exp(1j * (np.outer(X, ks) - wk * t0)) / np.sqrt(2 * wk * V) * al
    phi = 2 * ph.sum(1).real
    dphi = 2 * (ph * (-1j * wk)).sum(1).real
    gphi = 2 * (ph * (1j * ks)).sum(1).real
    return phi, dphi, gphi


Hs, Ps = [], []
for t0 in (0.0, 0.7, 3.1):
    p0, d0, g0 = field(t0)
    Hs.append(np.sum(d0**2 + g0**2 + p0**2) / 2 * V / X.size)
    Ps.append(-np.sum(d0 * g0) * V / X.size)
check("1章 場のエネルギー = Σ ω|α|²（どの時刻でも。交差する項はない）", np.allclose(Hs, np.sum(wk * abs(al) ** 2)))
check("2章 場の運動量 = Σ k|α|²（形 k の波では、運動量：エネルギー = k：ω）", np.allclose(Ps, np.sum(ks * abs(al) ** 2)))
check("図1.1 高さ 0.5 sin(2πx/8)：下の曲線と同じ式で、両端は 0", "0.5 * calc.sin(2 * calc.pi * x / 8)" in FIG and near(math.sin(2 * math.pi), 0))
check("図1.3 時計の角 60°・85°・134°（同じ時間に ω に比例）", [round(60 * math.sqrt(q * q + 1)) for q in (0, 1, 2)] == [60, 85, 134])

# ── 第2章 ───────────────────────────────────────────
M = 40
a = np.diag(np.sqrt(np.arange(1, M)), 1)
ad = a.T
C = a @ ad - ad @ a
check("2章 a a† − a†a = 1（作ってから消すほうが 1 だけ大きい。打ち切りの端を除く）", np.allclose(C[:-1, :-1], np.eye(M - 1)))
check("2章 a†a の値は段の番号 0, 1, 2, …", np.allclose(np.diag(ad @ a), np.arange(M)))
b3 = 8
a3 = np.diag(np.sqrt(np.arange(1, b3)), 1)
I3 = np.eye(b3)
A1, A2 = np.kron(a3, I3), np.kron(I3, a3)
check("2章 違う形どうしは入れかえても変わらない", np.allclose(A1 @ A2.T, A2.T @ A1) and np.allclose(A1.T @ A2.T, A2.T @ A1.T))
E3 = 2 * math.sqrt(2) + math.sqrt(5)
check("2章 1.414 × 2 + 2.236 = 5.06", shown(E3, "5.06") and shown(1.414 * 2 + 2.236, "5.06"))
check("2章 運動量 1 + 1 − 2 = 0、粒子は 3 つ", 1 + 1 - 2 == 0 and 2 + 1 == 3)
Z5 = 0.5 * (1 + 2 * math.sqrt(2) + 2 * math.sqrt(5))
check("2章 半段分の合計 0.5 + 1.414 + 2.236 = 4.15（k = 0, ±1, ±2）", shown(Z5, "4.15") and shown(0.5 + 1.414 + 2.236, "4.15"))
Zs = [sum(math.sqrt(q * q + 1) for q in range(-n, n + 1)) / 2 for n in (10, 100, 1000)]
check("2章 半段分の合計は、足し続けると限りなく大きくなる（k² ほどの勢い）", Zs[1] / Zs[0] > 80 and Zs[2] / Zs[1] > 90)
x2 = (a + ad) / math.sqrt(2)
check("2章 いちばん下の段：位置の平均 0、2乗の平均 1/2（1点に決まらない）", near(x2[0, 0], 0) and near((x2 @ x2)[0, 0], 0.5))
check("図2.1 段の高さ (n + 1/2)ω。いちばん上は 5.5、4.95、5.59（縦軸 5.8 より下）", all(shown(v, s) for v, s in ((5.5, "5.5"), (3.5 * 2**.5, "4.95"), (2.5 * 5**.5, "5.59"))) and 6.5 > 5.8 and 4.5 * 2**.5 > 5.8 and 3.5 * 5**.5 > 5.8)
check("図2.2 箱の玉の数：k = −2 に 1、k = 1 に 2", "let occ = (1, 0, 0, 2, 0)" in FIG)

# ── 第3章 ───────────────────────────────────────────
A, om_ = sp.symbols("A omega", positive=True)


def j0(phi):
    return sp.simplify(sp.I * (sp.conjugate(phi) * sp.diff(phi, tt) - phi * sp.diff(sp.conjugate(phi), tt)))


def e0(phi):
    return sp.simplify(sp.Abs(sp.diff(phi, tt)) ** 2 + om_**2 * sp.Abs(phi) ** 2)


cw, ccw, re_ = A * sp.exp(-sp.I * om_ * tt), A * sp.exp(sp.I * om_ * tt), A * sp.cos(om_ * tt)
check("3章 時計回り j⁰ = +2ωA²、反時計回り −2ωA²、往復 0", sp.simplify(j0(cw) - 2 * om_ * A**2) == 0 and sp.simplify(j0(ccw) + 2 * om_ * A**2) == 0 and j0(re_) == 0)
check("3章 エネルギーは、どちらに回っても同じ 2ω²A²、往復でも正", sp.simplify(e0(cw) - e0(ccw)) == 0 and sp.simplify(e0(cw) - 2 * om_**2 * A**2) == 0 and sp.simplify(sp.diff(re_, tt)**2 + om_**2 * re_**2 - om_**2 * A**2) == 0)
z = cmath.exp(-1j * 0.1)
check("3章 e^{−iωt} は時計回り（偏角が減る）", cmath.phase(z) < 0)
xx, yy = sp.Function("x")(tt), sp.Function("y")(tt)
Lz = xx * sp.diff(yy, tt) - yy * sp.diff(xx, tt)
jxy = sp.simplify(sp.expand(sp.I * ((xx - sp.I * yy) * (sp.diff(xx, tt) + sp.I * sp.diff(yy, tt)) - (xx + sp.I * yy) * (sp.diff(xx, tt) - sp.I * sp.diff(yy, tt)))))
check("3章 j⁰ は、値の平面での角運動量（反時計回りが正）の −2 倍", sp.simplify(jxy + 2 * Lz) == 0)
dLz = sp.diff(Lz, tt).subs({sp.diff(xx, tt, 2): -om_**2 * xx, sp.diff(yy, tt, 2): -om_**2 * yy})
check("3章 まん中へ引く力だけなら、角運動量は変わらない", sp.simplify(dLz) == 0)
# 複素スカラー場の a, b（2つの実数の場から）
a_ = (A1 + 1j * A2) / math.sqrt(2)
b_ = (A1 - 1j * A2) / math.sqrt(2)
dag = lambda m_: m_.conj().T
keep = [i * b3 + j for i in range(b3) for j in range(b3) if i + j < b3 - 2]
sub = lambda m_: m_[np.ix_(keep, keep)]
check("3章 a と b は、それぞれ a a† − a†a = 1 で、たがいに関係しない", np.allclose(sub(a_ @ dag(a_) - dag(a_) @ a_), np.eye(len(keep))) and np.allclose(sub(b_ @ dag(b_) - dag(b_) @ b_), np.eye(len(keep))) and np.allclose(sub(a_ @ dag(b_) - dag(b_) @ a_), 0))
check("3章 段の数の合計は同じ：a†a + b†b = a1†a1 + a2†a2", np.allclose(dag(a_) @ a_ + dag(b_) @ b_, A1.T @ A1 + A2.T @ A2))
H1 = np.diag(np.arange(b3) + 0.5)      # ω = 1
U = lambda s: np.diag(np.exp(1j * np.diag(H1) * s))
check("3章 エネルギーを減らす演算子は e^{−iωt}、増やす演算子は e^{+iωt} で回る", np.allclose(U(.3) @ a3 @ U(-.3), a3 * cmath.exp(-.3j)) and np.allclose(U(.3) @ a3.T @ U(-.3), a3.T * cmath.exp(.3j)))
check("3章 π⁺π⁻：2 × 139.57 = 279.1 MeV、電荷 1 − 1 = 0", shown(2 * 139.57, "279.1") and 1 - 1 == 0)
check("図3.3 点 (1.6, √(1.6² + 1)) と原点をはさんで反対の点", near(math.hypot(1.6, 1), math.sqrt(1.6**2 + 1)) and "(-k0 * s, -w0 * s)" in FIG)

# ── 第4章 ───────────────────────────────────────────
kv, eps = np.array([0.0, 0, 2.0]), [np.array([1.0, 0, 0]), np.array([0, 1.0, 0])]
check("4章 横の向きは2つ（k に垂直で、たがいに垂直）。前後の揺れは k·E ≠ 0 で電荷が要る", all(near(kv @ e, 0) for e in eps) and near(eps[0] @ eps[1], 0) and kv @ np.array([0, 0, 1.0]) != 0)
check("4章 a† をほどこした長さの2乗は n + 1", all(near(np.sum((ad @ np.eye(M)[n]) ** 2), n + 1) for n in range(6)))
E1 = (a - ad)
check("4章 光子の数が決まった状態では、電場の平均は 0", all(near(E1[n, n], 0) for n in range(10)))
kT_sun = kB * 5800
n_sun = 1 / (math.exp(2.0 / kT_sun) - 1)
check(f"4章 5800 K、2.0 eV：n = {n_sun:.4f} → 0.019 個、1 ÷ 1.019 → 98%", shown(n_sun, "0.019") and round(100 / (1 + n_sun)) == 98 and round(100 / 1.019) == 98)
n_ghz = 1 / (math.exp(2 * math.pi * hbar_eV * 1e9 / (kB * 300)) - 1)
check(f"4章 300 K、1 GHz：n = {n_ghz:.0f} → およそ 6300 個", shown(n_ghz, "6.3e3"))
r = sp.symbols("r", positive=True)
R10, R21 = 2 * sp.exp(-r), r * sp.exp(-r / 2) / (2 * sp.sqrt(6))
zme = sp.integrate(R10 * R21 * r**3, (r, 0, sp.oo)) / sp.sqrt(3)
check("4章 水素 ⟨1s|z|2p⟩ = 128√2/243 a0 = 0.745 a0", sp.simplify(zme - 128 * sp.sqrt(2) / 243) == 0 and shown(float(zme), "0.745"))
w_if = 0.75 * 13.6057
a0 = 1 / (me_eV * alpha)
d2 = 4 * math.pi * alpha * (float(zme) * a0) ** 2
Aa = w_if**3 * d2 / (3 * math.pi) / hbar_eV
check(f"4章 A = ω³|d|²/(3π)：10.2 eV、{Aa:.3e} s⁻¹、寿命 {1e9 / Aa:.2f} ns → 1.6 ns", shown(w_if, "10.2") and shown(1e9 / Aa, "1.6"))
th = np.linspace(0, math.pi, 20001)
ang = 2 * math.pi * np.trapezoid(np.sin(th) ** 3, th)
check("4章 係数 1/(3π) = (1/8π²) × ∫sin²θ dΩ（= 8π/3）", near(ang, 8 * math.pi / 3, 1e-6) and near(ang / (8 * math.pi**2), 1 / (3 * math.pi), 1e-6))
E = 1j * (a - ad) / math.sqrt(2)
check("4章 真空：電場の平均 0、2乗の平均は 0 でない", near(E[0, 0], 0) and near((E @ E)[0, 0], 0.5))
check("図4.3 つりがね形 e^{−x²} の広がりは 1/√2（2乗の平均 1/2）", near(np.trapezoid(X_ := np.linspace(-8, 8, 8001)**2 * np.exp(-np.linspace(-8, 8, 8001)**2), np.linspace(-8, 8, 8001)) / math.sqrt(math.pi), 0.5, 1e-6))

# ── 第5章 ───────────────────────────────────────────
cc = np.array([[0.0, 1], [0, 0]])
cd = cc.T
check("5章 c c† + c†c = 1、c² = 0、(c†)² = 0", np.allclose(cc @ cd + cd @ cc, np.eye(2)) and np.allclose(cc @ cc, 0) and np.allclose(cd @ cd, 0))
check("5章 段の番号は 0 と 1 だけ。c c† の値は 1 − 番号（1、0）", np.allclose(np.diag(cd @ cc), [0, 1]) and np.allclose(np.diag(cc @ cd), [1, 0]))
sz = np.diag([1.0, -1])
c1, c2 = np.kron(cc, np.eye(2)), np.kron(sz, cc)
vac = np.eye(4)[0]
check("5章 作る順番を入れかえると符号が逆になる", np.allclose(c1.T @ c2.T @ vac, -(c2.T @ c1.T @ vac)) and np.linalg.norm(c1.T @ c2.T @ vac) > 0.99)
check("5章 X = −X なら X = 0（同じ状態に2つ作ると 0）", np.allclose(c1.T @ c1.T @ vac, 0) and sp.solve(sp.Eq(sp.Symbol("X"), -sp.Symbol("X")), sp.Symbol("X")) == [0])
check("5章 第2章の決まりのまま：−E d d† は 0, 1, 2 個で −E, −2E, −3E（底がない）", np.allclose(np.diag(-(a @ ad))[:5], [-1, -2, -3, -4, -5]))
check("5章 決まりを変えると：−E d d† は 0 個で −E、1 個で 0。差は +E", np.allclose(np.diag(-(cc @ cd)), [-1, 0]))
check("図5.1 0個のときを0とする：左は 0, −1, −2, −3、右は 0, +1（E_p を単位に）", [-(n + 1) + 1 for n in range(4)] == [0, -1, -2, -3] and [v + 1 for v in (-1, 0)] == [0, 1])
# ディラック方程式：正と負の固有値、マイナスの波はエネルギーに −E で入る
s0 = np.eye(2)
sx, sy, szz = np.array([[0, 1], [1, 0]]), np.array([[0, -1j], [1j, 0]]), np.diag([1, -1])
al3 = [np.block([[np.zeros((2, 2)), s], [s, np.zeros((2, 2))]]) for s in (sx, sy, szz)]
be = np.diag([1, 1, -1, -1])
p = np.array([0.3, -0.7, 0.5])
hD = sum(p[i] * al3[i] for i in range(3)) + be * 1.0
Ep = math.sqrt(p @ p + 1)
check("5章 ディラック方程式の波のエネルギーは +E_p が2つ、−E_p が2つ", np.allclose(np.linalg.eigvalsh(hD), [-Ep, -Ep, Ep, Ep]))
evD, UD = np.linalg.eigh(hD)
enD = [(UD[:, j].conj() @ (1j * (-1j * evD[j] * UD[:, j]))).real for j in (3, 0)]   # ψ†·i∂ₜψ（時計回り、反時計回り）
check("5章 ディラック方程式の場：変わる速さは1乗で入るので、時計回りの波は +E_p、反時計回りの波は −E_p", near(enD[0], Ep) and near(enD[1], -Ep))
check("5章 電子と陽電子の1組：2 × 0.511 = 1.022 MeV（第50巻と同じ桁）", shown(2 * 0.511, "1.022"))

# ── 第6章 ───────────────────────────────────────────
hs = [0, .5, 1, 1.5, 2]
deg = [180 * v * v for v in hs]
check("6章・図6.2 角度 0°, 45°, 180°, 405°, 720°、となりとの差 45°, 135°, 225°, 315°", deg == [0, 45, 180, 405, 720] and [deg[i + 1] - deg[i] for i in range(4)] == [45, 135, 225, 315])
mm, TT, H, vb = sp.symbols("m T H v", positive=True)
y = H * sp.sin(sp.pi * tt / TT)
dS = sp.simplify(sp.integrate(mm / 2 * sp.expand((vb + sp.diff(y, tt)) ** 2), (tt, 0, TT)) - mm * vb**2 * TT / 2)
check("6章 まっすぐな道からのふくらみ H で、作用の増え分は π²mH²/(4T)（H の1次はない）", sp.simplify(dS - sp.pi**2 * mm * H**2 / (4 * TT)) == 0)
check("6章 ふくらみを2倍にすると、作用の増え分は4倍", sp.simplify(dS.subs(H, 2 * H) / dS) == 4)
check("6章 S が 2πℏ 増えるごとに1回転", near(abs(cmath.exp(1j * 2 * math.pi) - 1), 0, 1e-12))
hb = sp.symbols("hbar", positive=True)
Hh = sp.sqrt(4 * hb * TT / (sp.pi * mm))
check("6章 h = 1（半回転、増え分 πℏ）の幅は √(4ℏT/(πm))：時間÷質量の平方根に比例", sp.simplify(dS.subs(H, Hh) - sp.pi * hb) == 0)
yw = lambda m_, T_: math.sqrt(4 * hbar * T_ / (math.pi * m_))
we, wd, wb = yw(9.1093837e-31, 1e-9), yw(1e-15, 1.0), yw(1e-3, 1.0)
check(f"6章 幅：電子 1 ns で {we * 1e6:.3f} μm、ちり 1 s で {wd * 1e9:.3f} nm、1 g の玉 1 s で {wb:.2e} m", shown(we * 1e6, "0.38") and shown(wd * 1e9, "0.37") and shown(wb, "3.7e-16"))
check("6章 電子の幅は原子（0.1 nm）の数千倍", 2000 < we / 1e-10 < 9000)
check("6章 1兆分の1 g = 10⁻¹⁵ kg。水ほどの密さなら、さしわたし約 1 μm", near(1e-12 * 1e-3, 1e-15) and 0.5e-6 < (6 * 1e-15 / (math.pi * 1000)) ** (1 / 3) < 2e-6)
check("6章 玉の幅は、陽子の大きさ（約 10⁻¹⁵ m）より小さい。1 g の玉は約 1 cm", wb < 1e-15 and 0.5e-2 < (6 * 1e-3 / (math.pi * 1000)) ** (1 / 3) < 2e-2)
s_ = np.arange(-22, 23) * 0.1
arrows = 0.1 * np.exp(1j * math.pi * s_**2)
inner, outer = arrows[abs(s_) <= 1.0001].sum(), arrows[abs(s_) > 1.0001].sum()
check(f"図6.2 まん中（|h| ≤ 1）の21本は長さ {abs(inner):.2f} まで伸び、外の24本は合わせて {abs(outer):.2f} しか進まない", abs(inner) > 1.1 and abs(outer) < 0.45 and (abs(s_) <= 1.0001).sum() == 21)
check("図6.2 下の図は、全体を時計回りに 45° 回して描き、説明文でそう断っている", "180deg * h * h - 45deg" in FIG and has("ch6", "全体を時計回りに 45° 回して描いた"))
# 停留していない道のまわり（作用が1次で変わる）では打ち消し合う
s2 = np.linspace(-1, 1, 4001)
lin = np.trapezoid(np.exp(1j * math.pi * (40 * s2 + s2**2)), s2)
check(f"6章 作用がずれに比例して変わるところでは、足しても {abs(lin):.3f} しか残らない（停留のまわりは 1.26）", abs(lin) < 0.03)
# 刻んだ経路積分が、直接の答えと同じ（虚数の時間でなく、つなぐ式で）
x0, x1, xm, e1, e2 = sp.symbols("x0 x1 xm e1 e2", positive=True)
lhs = (x1 - xm) ** 2 / e2 + (xm - x0) ** 2 / e1
xs = sp.solve(sp.diff(lhs, xm), xm)[0]
check("6章 途中の位置を1つ足し合わせても、停留の値は (x1 − x0)²/(e1 + e2)（刻み方によらない）", sp.simplify(lhs.subs(xm, xs) - (x1 - x0) ** 2 / (e1 + e2)) == 0)
check("図6.3 目盛り：1 nm = 10⁻⁹、1 μm = 10⁻⁶、1 mm = 10⁻³ m、点の値は本文と同じ", all(s in FIG for s in ("3.8e-7", "3.7e-10", "3.7e-16")))

# ── 本文に書いた数が、ここで確かめた数と同じか ───────────────
check("本文 第1章の数", has("ch1", "sqrt(3) = 1.73", "1、1.41、2.24", "$1 \\/ 8$", "$3 \\/ 4$"))
check("本文 第2章の数", has("ch2", "1.414 times 2 + 2.236 = 5.06", "0.5 + 1.414 + 2.236 = 4.15", "1 + 1 - 2 = 0"))
check("本文 第3章の数", has("ch3", "2 times 139.57 = 279.1"))
check("本文 第4章の数", has("ch4", "0.019 個", "1 div 1.019", "98%", "およそ6300個", "10.2 eV", "1.6 ns", "5800 K", "2.0 eV", "1 GHz"))
check("本文 第5章の数", has("ch5", "2 times 0.511 = 1.022$"))
check("本文 第6章の数", has("ch6", "0°、45°、180°、405°、720°", "45°、135°、225°、315°", "0.38 μm", "0.37 nm", "3.7 times 10^(-16)"))

print("すべて OK" if ng == 0 else f"NG が {ng} 件")
sys.exit(1 if ng else 0)
