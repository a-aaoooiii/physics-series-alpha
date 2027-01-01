#!/usr/bin/env python3
"""読み物 第42巻「量子力学Ⅴ」の検算。本文の式と数値、たとえの中の数値、図の曲線のもとの式と図に書いた数を確かめる。
図の式は readers/r42/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r42/checks/check_r42.py   （各行が OK なら合格）"""
import itertools
import math
import pathlib
import re
import sys
from fractions import Fraction as Fr

import numpy as np

HERE = pathlib.Path(__file__).resolve().parent.parent
ng = 0


def check(name, cond):
    global ng
    good = bool(cond)
    ng += not good
    print(("OK  " if good else "NG  ") + name)


def near(a, b, tol=1e-12):
    return np.allclose(a, b, rtol=0, atol=tol)


def rel(a, b, tol):
    return abs(a / b - 1) < tol


pi = math.pi
hbar, h, me, e, c0 = 1.0546e-34, 6.626e-34, 9.109e-31, 1.602e-19, 2.998e8
muB = e * hbar / (2 * me)
sx = np.array([[0, 1], [1, 0]], complex)
sy = np.array([[0, -1j], [1j, 0]])
sz = np.array([[1, 0], [0, -1]], complex)
I2 = np.eye(2)
sig = (sx, sy, sz)
up, dn = np.array([1, 0], complex), np.array([0, 1], complex)
rng = np.random.default_rng(42)


def dot(n):
    return sum(a * s for a, s in zip(n, sig))


def nvec(th, ph):
    return np.array([math.sin(th) * math.cos(ph), math.sin(th) * math.sin(ph), math.cos(th)])


def chi(th, ph):
    return np.array([math.cos(th / 2), np.exp(1j * ph) * math.sin(th / 2)])


def unit():
    v = rng.normal(size=3)
    return v / np.linalg.norm(v)


def ev(psi, op):
    return (psi.conj() @ op @ psi).real


# ── 見取り図 ─────────────────────────────────────────
src = (HERE / "figs.typ").read_text()
tags = sorted(int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", src))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"図0.2 章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])

# ── 第1章 ─────────────────────────────────────────
check("第1章・図1.2 段の数 2l + 1：l = 0, 1/2, 1, 3/2, 2 で 1, 2, 3, 4, 5", [int(2 * l + 1) for l in (0, .5, 1, 1.5, 2)] == [1, 2, 3, 4, 5])
check("第1章 整数の l では段の数はいつも奇数で、2になるのは l = 1/2 だけ", all((2 * l + 1) % 2 == 1 for l in range(50)) and [k / 2 for k in range(50) if k + 1 == 2] == [.5])
check("第1章 l = 1 は 1, 0, −1、l = 2 は 2〜−2、l = 1/2 は 1/2 と −1/2（間隔1）",
      [[l - k for k in range(int(2 * l + 1))] for l in (1, 2, .5)] == [[1, 0, -1], [2, 1, 0, -1, -2], [.5, -.5]])
check("第1章 ボーア磁子 約 9.3 × 10⁻²⁴ J/T（ことばの表は 9.27）", rel(muB, 9.3e-24, 5e-3) and rel(muB, 9.27e-24, 1e-3))
check("第1章 磁石の縦の成分 −g μ_B m_s は、m_s = ±1/2 で ∓1.001 μ_B（ほぼ ±μ_B）", near([-2.002 * m for m in (.5, -.5)], [-1.001, 1.001]))
R = 3e-15
v_surf = (hbar / 2) / (0.4 * me * R)  # 一様な球：L = (2/5) m R² ω、v = ωR
check(f"第1章 半径 3 × 10⁻¹⁵ m の球が ℏ/2 をもつには表面の速さ {v_surf / c0:.0f} c（100倍をこえる）", v_surf / c0 > 100)
check("図1.1 スクリーンの2つの点の高さ ±0.52（磁石の出口 0.2 ＋ 傾き × 2.1）", rel(0.2 + 2 * 0.2 / 2.6 * 2.1, 0.523, 1e-2))

# ── 第2章 ─────────────────────────────────────────
P = lambda d: math.cos(math.radians(d) / 2)**2  # noqa: E731
check("第2章・図2.1 cos²(Θ/2)：0, 60, 90, 120, 180° で 1, 3/4, 1/2, 1/4, 0", near([P(d) for d in (0, 60, 90, 120, 180)], [1, .75, .5, .25, 0]))
check("第2章 cos 30° ≈ 0.866、2乗で 3/4", abs(math.cos(pi / 6) - .866) < 5e-4 and near(math.cos(pi / 6)**2, .75))
check("第2章 平均：60° で 3/4 − 1/4 = 1/2 = cos 60°、どの角でも P₊ − P₋ = cos Θ", all(near(2 * P(d) - 1, math.cos(math.radians(d))) for d in range(0, 181, 5)))
ok = True
for _ in range(30):
    n, m = unit(), unit()
    th, ph = math.acos(n[2]), math.atan2(n[1], n[0])
    s = chi(th, ph)
    ok &= near([ev(s, q) for q in sig], n, 1e-10) and near(dot(n) @ s, s, 1e-10)
    ok &= near(ev(s, (I2 + dot(m)) / 2), math.cos(math.acos(np.clip(n @ m, -1, 1)) / 2)**2, 1e-9)
check("第2章 χ_n = cos(θ/2)|↑⟩ + e^{iφ} sin(θ/2)|↓⟩ は n の向きの状態で、向き m で＋の確率は cos²(Θ/2)（でたらめな30組）", ok)
ok = True
for _ in range(30):
    s = rng.normal(size=2) + 1j * rng.normal(size=2)
    s /= np.linalg.norm(s)
    ok &= near(np.linalg.norm([ev(s, q) for q in sig]), 1, 1e-10)
check("第2章 どんなスピン状態も、平均の矢印は長さ1（1つの向きを指す）", ok)
check("第2章 数え：複素数2つ＝実数4、合計と位相で2つ減って2つ＝角2つ", 2 * 2 - 2 == 2)
check("第2章 上と下は直交（内積0。−1 ではない）", near(up.conj() @ dn, 0))
plus_x = chi(pi / 2, 0)
Pz, Px = (I2 + sz) / 2, (I2 + sx) / 2
after = Px @ up
check("第2章・図2.3 縦＋(1)→横＋ 1/2 →縦＋ 1/4、縦− 1/4。まん中をはずすと 1 と 0",
      near([np.vdot(after, after).real, ev(after, Pz), ev(after, I2 - Pz)], [.5, .25, .25]) and near([ev(up, Pz), ev(up, I2 - Pz)], [1, 0]))
check("第2章 パウリ行列の答えは 1 と −1 だけ", all(near(np.linalg.eigvalsh(q), [-1, 1]) for q in sig))
check("第2章 σ_z(1,0) = (1,0)、σ_x(1,1) = (1,1)、σ_x(1,0) = (0,1)", near(sz @ up, up) and near(sx @ [1, 1], [1, 1]) and near(sx @ up, dn))
check("第2章 σ_xσ_y = −σ_yσ_x（順番を入れかえると符号が逆。0 ではない）", near(sx @ sy, -(sy @ sx)) and near(sx @ sy, 1j * sz))
check("第2章 横向きの状態の係数は上も下も 1/√2", near(plus_x, [1 / math.sqrt(2)] * 2))

lam = rng.normal(size=(200000, 3))
lam /= np.linalg.norm(lam, axis=1)[:, None]
check("第2章 1つのスピンだけなら「前もって決まった答え」でも cos²(Θ/2) が出る（答え＝ n＋でたらめな単位ベクトル の、装置の向きの成分の符号）",
      all(abs(np.mean((np.array([0, 0, 1.]) + lam) @ nvec(math.radians(d), 0) > 0) - P(d)) < 6e-3 for d in (60, 90, 120)))

# ── 第3章 ─────────────────────────────────────────
gp = 2.675e8  # 陽子の磁気回転比 rad/(s·T)
f0 = gp * 1.5 / (2 * pi)
check(f"第3章 1.5 T の陽子は1秒に {f0 / 1e6:.1f} 百万回（約6400万回）、1 T の電子は約280億回", rel(f0, 6.4e7, 5e-3) and rel(2.0 * muB / h, 2.8e10, 1e-2))
S0 = np.array([math.sin(.6), 0, math.cos(.6)])
dS = gp * np.cross(S0, [0, 0, 1.5])
check("第3章 dS/dt = γ S × B は S にも B にも垂直（長さと傾きが変わらない）", abs(dS @ S0) < 1e-3 and abs(dS[2]) < 1e-9)
check("図3.1・3.2 陽子（γ > 0）は、上から見て時計回り（+x のとき −y へ）。図の弧の角は減る向き（−62 → −112 など）",
      dS[1] < 0 and "-62, -112" in src and "-62, -115" in src and "-45, -100" in src)
check("図3.1 時計回りに自転するこま（L が下向き）も、上から見て時計回りに首振り", (lambda ax: (-np.cross(ax, [0, 0, -1.]))[1] < 0)(S0))
check("第3章 1.0 × 10⁻⁵ T は 1.5 T の15万分の1", rel(1.5 / 1.0e-5, 1.5e5, 1e-9))
check("第3章 止まった弱い磁場では、傾きは最大でも 2 × (1/15万) rad = 0.0008°（1000分の1度未満）", math.degrees(2 * math.atan(1e-5 / 1.5)) < 1e-3)
w1 = gp * 1e-5
f1 = w1 / (2 * pi)
check(f"第3章 弱い磁場だけで回る速さ {f1:.0f} 回/秒（約430回）、1回り {1e3 / f1:.2f} ms（約 2.3）、半回り {1e3 * pi / w1:.2f} ms（約 1.2）",
      rel(f1, 430, .012) and rel(1 / f1, 2.3e-3, .025) and rel(pi / w1, 1.2e-3, .025) and rel(6.4e7 / 1.5e5, 430, .01))
check(f"第3章 そのあいだに強い磁場のまわりを {f0 * pi / w1:.3g} 回（約7万5千回）", rel(f0 * pi / w1, 7.5e4, 1e-2))
check("図3.2 右：止まった弱い磁場（手前向き）のまわりで、上向きの矢印は右へ倒れる（上 × 手前 ＝ 右）",
      near(np.cross([0, 1, 0], [0, 0, 1]), [1, 0, 0]))  # 画面の座標：右、上、手前
ax_t = math.degrees(math.atan(1 / 2))
check(f"第3章 Δ = 2ω₁：軸の傾き {ax_t:.1f}°（約27°）、いちばん遠くて {2 * ax_t:.1f}°（約53°）、下に見つかる確率 sin²(θ/2) = 1/5",
      abs(ax_t - 27) < .5 and abs(2 * ax_t - 53) < .5 and near(math.sin(math.radians(ax_t))**2, .2))


def P33(d, t):  # d = Δ/ω₁、t は ミリ秒
    W = math.sqrt(d * d + 1) * 2.675
    return math.sin(W * t / 2)**2 / (d * d + 1)


ok = True
for d in (0, 1, 2, 10):
    H = d * sz / 2 + sx / 2  # ω₁ = 1 の単位
    w, V = np.linalg.eigh(H)
    for t in (.4, 1.3, 2.9):
        U = V @ np.diag(np.exp(-1j * w * t)) @ V.conj().T
        ok &= near(abs((U @ up)[1])**2, P33(d, t / 2.675), 1e-10)
check("第3章・図3.3 P↓(t) の式は、回る座標系の時間発展と一致（Δ/ω₁ = 0, 1, 2, 10）", ok)
# 実験室系で回る磁場をそのまま積分しても同じ
W0, W1, dt = 20.0, 1.0, 2e-4
for D in (0.0, 2.0):
    s, t = up.copy(), 0.0
    for _ in range(int(1.3 / dt)):
        a = (W0 - D) * (t + dt / 2)
        G = W0 * sz / 2 + W1 * (math.cos(a) * sx + math.sin(a) * sy) / 2
        k = np.linalg.norm([W0 / 2, W1 / 2])
        s = (math.cos(k * dt) * I2 - 1j * math.sin(k * dt) * G / k) @ s
        t += dt
    check(f"第3章 外から見た回る磁場のまま数値で解いても P↓ は同じ（Δ = {D:.0f}ω₁）", abs(abs(s[1])**2 - P33(D, t / 2.675)) < 1e-4)
check("図3.3 青は 1.17 ms で1、2.35 ms で0（止まらずに戻る）。緑の最大は 1/5", near(P33(0, pi / 2.675), 1) and near(P33(0, 2 * pi / 2.675), 0) and abs(max(P33(2, t / 1000) for t in range(5000)) - .2) < 1e-5)
check("第3章 1 cm で1万分の1 T：1秒に約4300回の違い、Δ = 10ω₁、最大 1/101（約1%）", rel(gp * 1e-4 / (2 * pi), 4300, .012) and near(gp * 1e-4 / w1, 10, 1e-9) and rel(1 / 101, .01, .011))

check("第3章 1.5 T・310 K の陽子のかたよりは、0ではなく、100万分の5ほど（ごくわずか）", 4e-6 < math.tanh(hbar * gp * 1.5 / (2 * 1.381e-23 * 310)) < 6e-6)

# ── 第4章 ─────────────────────────────────────────
r = 1 / math.sqrt(2)
A, B = np.full((2, 2), .5), np.array([[0, r], [-r, 0]])
check("第4章・図4.1 左の表 ＝ (横向き) ⊗ (横向き)、右の表は1重項。どちらも2乗の和が1", near(np.outer(plus_x, plus_x), A) and near([(A**2).sum(), (B**2).sum()], [1, 1]))
check("第4章 ななめの引き算：左 1/4 − 1/4 = 0、右 1/2", near([np.linalg.det(A), np.linalg.det(B)], [0, .5]))
ok = all(abs(np.linalg.det(np.outer(rng.normal(size=2) + 1j * rng.normal(size=2), rng.normal(size=2) + 1j * rng.normal(size=2)))) < 1e-12 for _ in range(50))
check("第4章 かけ算で作った表は、いつも行が比例（行列式0）。でたらめな状態はほとんど0にならない", ok and np.mean([abs(np.linalg.det(rng.normal(size=(2, 2)) + 1j * rng.normal(size=(2, 2)))) > 1e-6 for _ in range(1000)]) == 1)
check("第4章 数え：状態 2×4 − 2 = 6、矢印2本 2×2 = 4。10個なら角 20、係数 2^10 = 1024", 2 * 4 - 2 == 6 and 2 * 2 == 4 and 2 * 10 == 20 and 2**10 == 1024)
check("第4章・図4.2 右の表：粒子1が上（1/2）なら粒子2は必ず下、下（1/2）なら必ず上", near((B**2).sum(axis=1), [.5, .5]) and near(B[0] / r, [0, 1]) and near(B[1] / r, [-1, 0]))
check("第4章 左の表は、粒子1がどちらでも粒子2は半々。右の表の列ごとの和は 1/2 ずつ", near(A[0]**2 / (A[0]**2).sum(), [.5, .5]) and near(A[1]**2 / (A[1]**2).sum(), [.5, .5]) and near((B**2).sum(axis=0), [.5, .5]))

# ── 第5章 ─────────────────────────────────────────
Ms = sorted((a + b for a in (.5, -.5) for b in (.5, -.5)), reverse=True)
check("第5章・図5.1 縦の成分は 1, 0, 0, −1（1, 2, 1 個）＝ 3段 ＋ 1段", Ms == [1, 0, 0, -1] and sorted([1, 0, -1] + [0], reverse=True) == Ms)
S = [np.kron(q / 2, I2) + np.kron(I2, q / 2) for q in sig]
S2 = sum(q @ q for q in S)
trip = [np.kron(up, up), (np.kron(up, dn) + np.kron(dn, up)) * r, np.kron(dn, dn)]
sing = (np.kron(up, dn) - np.kron(dn, up)) * r
check("第5章 3重項は S² = 2（大きさの数1）、1重項は S² = 0", all(near(S2 @ q, 2 * q) for q in trip) and near(S2 @ sing, 0 * sing))
low = S[0] - 1j * S[1]
check("第5章 |↑↑⟩ を1段下げると |↑↓⟩ ＋ |↓↑⟩（同じ割合）。引き算の状態と直交", near(low @ trip[0], np.kron(up, dn) + np.kron(dn, up)) and near(trip[1] @ sing, 0))
corr = lambda s, q: ev(s, np.kron(q, q))  # noqa: E731
check("第5章 縦ではどちらも必ず逆（−1）。横では |1,0⟩ は必ず同じ（＋1）、1重項は必ず逆（−1）", near([corr(trip[1], sz), corr(sing, sz), corr(trip[1], sx), corr(sing, sx)], [-1, -1, 1, -1]))
check("第5章 |↑↓⟩ は |1,0⟩ と |0,0⟩ が半々", near([abs(trip[1] @ np.kron(up, dn))**2, abs(sing @ np.kron(up, dn))**2], [.5, .5]))
check("第5章・図5.2 5.87 × 10⁻⁶ eV（約 5.9）で波長 21.1 cm、目に見える光（約2 eV）の約30万分の1", rel(1240e-7 / 5.87e-6, 21, .01) and rel(5.87, 5.9, .01) and 2.7e5 < 2 / 5.87e-6 < 3.5e5)
ok = True
for a2, b2 in itertools.product(range(0, 7), repeat=2):  # 2j₁、2j₂
    cnt = {}
    for m, n_ in itertools.product(range(-a2, a2 + 1, 2), range(-b2, b2 + 1, 2)):
        cnt[m + n_] = cnt.get(m + n_, 0) + 1
    Js = [J for J in range(0, a2 + b2 + 1) if (J - a2 - b2) % 2 == 0 and cnt.get(J, 0) - cnt.get(J + 2, 0) == 1]
    ok &= Js == list(range(abs(a2 - b2), a2 + b2 + 1, 2)) and sum(J + 1 for J in Js) == (a2 + 1) * (b2 + 1)
check("第5章 差から和まで1ずつ、それぞれ1回（j₁、j₂ ≤ 3 の全部を段の数えで）", ok)
half_counts = {}
for m, s_ in itertools.product((1, 0, -1), (Fr(1, 2), Fr(-1, 2))):
    half_counts[m + s_] = half_counts.get(m + s_, 0) + 1
check("第5章 l = 1 と 1/2：縦の成分は 3/2, 1/2, −1/2, −3/2 が 1, 2, 2, 1 個（6 = 4 + 2）", [half_counts[Fr(k, 2)] for k in (3, 1, -1, -3)] == [1, 2, 2, 1])
L_ = np.array([[0, 0, 0], [math.sqrt(2), 0, 0], [0, math.sqrt(2), 0]])
Lz = np.diag([1., 0, -1])
Lx, Ly = (L_ + L_.T) / 2, (L_.T - L_) / 2j
J = [np.kron(a, I2) + np.kron(np.eye(3), b / 2) for a, b in zip((Lx, Ly, Lz), sig)]
J2 = sum(q @ q for q in J)
top = np.kron([1, 0, 0], up)
s32 = (J[0] - 1j * J[1]) @ top / math.sqrt(3)
zu_, od_ = np.kron([0, 1, 0], up), np.kron([1, 0, 0], dn)  # 軌道0・上、軌道1・下
s12 = math.sqrt(2 / 3) * od_ - math.sqrt(1 / 3) * zu_
check("第5章・図5.4 J = 3/2 は（軌道0・上）2/3 と（軌道1・下）1/3、J = 1/2 は 1/3 と 2/3",
      near([abs(zu_ @ s32)**2, abs(od_ @ s32)**2, abs(zu_ @ s12)**2, abs(od_ @ s12)**2], [2 / 3, 1 / 3, 1 / 3, 2 / 3]) and near(J2 @ s32, 15 / 4 * s32) and near(J2 @ s12, 3 / 4 * s12))
L2 = np.kron(sum(q @ q for q in (Lx, Ly, Lz)), I2)
check("第5章 J = 1/2 の状態も l = 1 のまま（L² = 2）", near(L2 @ s12, 2 * s12))

# ── 第6章 ─────────────────────────────────────────
check("第6章 矢印の組（n と −n）：60° なら＋は 3/4 と 1/4、そろうのは 3/4·1/4 + 1/4·3/4 = 3/8", Fr(3, 4) * Fr(1, 4) * 2 == Fr(3, 8) and near([P(60), P(120)], [.75, .25]))
cards = list(itertools.product((1, -1), repeat=3))
opp = [Fr(sum(s[i] * -s[j] == -1 for i in range(3) for j in range(3)), 9) for s in cards]
check("第6章・図6.2 指示書8通り：全部同じ2通りは 9/9、1つだけ違う6通りは 5/9", len(cards) == 8 and sorted(opp) == [Fr(5, 9)] * 6 + [Fr(1)] * 2)
fr_ = [Fr(sum(a[i] == -b[j] for i in range(3) for j in range(3)), 9) for a in cards for b in cards]
check("第6章 「同じ向きなら必ず逆」を外すと、逆の割合は 0 にもなり、でたらめな答えなら平均 1/2", min(fr_) == 0 and sum(fr_) / len(fr_) == Fr(1, 2))
s_ = (1, 1, -1)
pairs = [(i, j) for i in range(3) for j in range(3) if s_[i] * -s_[j] == -1]
check("第6章 「＋＋−」では、同じ向き3通りと、0° と 120° の2通りの合わせて5通りが逆", pairs == [(0, 0), (0, 1), (1, 0), (1, 1), (2, 2)])
figc = [tuple(int(x) for x in q.split(",")) for q in re.findall(r"\((-?1, -?1, -?1)\)", re.search(r"#let cards62 = (.*)", src)[1])]
check("図6.2 の8枚は、8通りの指示書とちょうど同じ", sorted(figc) == sorted(cards))
check("第6章 1重項：1/3 × 1 + 2/3 × 1/4 = 1/3 + 1/6 = 1/2 < 5/9", Fr(1, 3) + Fr(2, 3) * Fr(1, 4) == Fr(1, 3) + Fr(1, 6) == Fr(1, 2) < Fr(5, 9))
check("第6章 900回：指示書なら 500 回以上、1重項なら 450 回", 900 * Fr(5, 9) == 500 and 900 * Fr(1, 2) == 450)
ok = True
dirs = [nvec(math.radians(d), 0) for d in (0, 120, 240)]
tot = 0
for a, b in itertools.product(dirs, repeat=2):
    tot += (1 - ev(sing, np.kron(dot(a), dot(b)))) / 2 / 9
check("第6章 1重項の状態から直接：3つの向きの9通りの平均で、逆になる割合は 1/2", near(tot, .5))
for _ in range(30):
    a, b = unit(), unit()
    E = ev(sing, np.kron(dot(a), dot(b)))
    ct = a @ b
    th = math.acos(np.clip(ct, -1, 1))
    ok &= near(E, -ct, 1e-10) and near((1 - E) / 2, math.cos(th / 2)**2, 1e-10)
    ok &= near(ev(sing, np.kron(I2, dot(b))), 0, 1e-10) and near(ev(sing, np.kron(dot(a), I2)), 0, 1e-10)
check("第6章 1重項：E = −cos θ、逆の確率 cos²(θ/2)、片方だけならどの向きでも半々（でたらめな30組）", ok)
ok = True
for _ in range(30):  # 粒子1を a で測ったあとの粒子2（結果を知らない人）の答えは、測らないときと同じ
    a, b = unit(), unit()
    p = 0
    for s1 in (1, -1):
        q = np.kron((I2 + s1 * dot(a)) / 2, I2) @ sing
        p += ev(q, np.kron(I2, (I2 + dot(b)) / 2))
    ok &= near(p, .5, 1e-10)
check("第6章 粒子1をどの向きで測っても、粒子2の＋は 1/2 のまま（信号は送れない）", ok)
check("第6章 粒子2の矢印と装置のなす角は 180° − θ：そろう確率 cos²(90° − θ/2) = sin²(θ/2)、逆は cos²(θ/2)", all(near(P(180 - d), math.sin(math.radians(d / 2))**2) and near(1 - P(180 - d), P(d)) for d in range(0, 181, 5)))
check("第6章 120° の相関：3/4 − 1/4 = 1/2 = −cos 120°", near(-math.cos(math.radians(120)), .5) and Fr(3, 4) - Fr(1, 4) == Fr(1, 2))
ok = True
for s_ in cards:  # 「5/9 以上」は、本編のベルの不等式の仲間（指示書では E の和が1以下。確認問題7.3(2)の形から出る）
    Es = [-s_[i] * s_[j] for i, j in ((0, 1), (0, 2), (1, 2))]
    ok &= sum(Es) <= 1 and all(abs(Es[i] - Es[j]) <= 1 + Es[k] and abs(Es[i] + Es[j]) <= 1 - Es[k] for i, j, k in ((0, 1, 2), (0, 2, 1), (1, 2, 0)))
check("第6章 「5/9 以上」⇔ 3つの相関の和が1以下。どの指示書も満たし、1重項（3 × 1/2）は破る", ok and 3 * .5 > 1 and Fr(1, 3) + Fr(2, 3) * (1 - Fr(1, 3)) / 2 == Fr(5, 9))

shift34 = [round(gp / (2 * math.pi) * x * 1e-4, -2) for x in (0, 1, 2)]
check("図3.4 1 cmごとに100 μT強くなる磁場での周波数差", shift34 == [0, 4300, 8500])
sums53 = [ml + ms for ml in (1, 0, -1) for ms in (Fr(1, 2), Fr(-1, 2))]
check("図5.3 6通りの組で成分の和が同じになる個数", [sums53.count(Fr(m, 2)) for m in (3, 1, -1, -3)] == [1, 2, 2, 1])
angles63 = np.deg2rad([0, 120, 240])
opposite63 = np.cos(np.subtract.outer(angles63, angles63) / 2)**2
check("図6.3 1重項で答えが逆になる確率は対角で1、ほかは1/4、平均は1/2",
      near(opposite63, 0.25 + 0.75 * np.eye(3)) and near(opposite63.mean(), 0.5))

sys.exit(1 if ng else 0)
