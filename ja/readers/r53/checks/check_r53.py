#!/usr/bin/env python3
"""読み物 第53巻「物性物理Ⅱ」の検算（審査役 a の道具）。本文の式と数値、図の曲線のもとの式と図に書いた数を、
本文とは独立に数値と SymPy で確かめる。図の式は readers/r53/figs.typ と同じものを書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r53/checks/check_r53.py   （各行が OK なら合格）"""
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


def near(a, b, rel):
    return abs(float(a) - float(b)) <= rel * abs(float(b))


HERE = pathlib.Path(__file__).resolve().parent.parent
FIGS = (HERE / "figs.typ").read_text()
TXT = {f.stem: f.read_text() for f in HERE.glob("*.typ")}


def has(stem, *words):
    """本文に、その数（文字のならび）が書いてあること。本文を直したら、検算も見直すため。"""
    return all(w in TXT[stem] for w in words)


# 定数（本編 第53巻「この巻の単位」と同じ）
hbar = 1.055e-34
me = 9.109e-31
e = 1.602e-19
kT = 0.0259            # eV、300 K
kB = 1.381e-23

# ── はじめに・おわりに ─────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\(.*\),\s*(\d)\)", FIGS))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])
check("はじめに 0.3 nm は 1 mm の約300万分の1", near(1e-3 / 0.3e-9, 3.3e6, 0.02) and has("intro", "約300万分の1"))
check("はじめに 室温の k_BT は 0.026 eV（300 K）", near(kB * 300 / e, 0.026, 0.01) and has("intro", "0.026 eV"))

# ── 第1章 ─────────────────────────────────────────
n_cu = 8.47e28
sig = 5.96e7
kF = (3 * math.pi**2 * n_cu) ** (1 / 3)
vF = hbar * kF / me
vd = 1 / 1e-6 / (n_cu * e)          # 1 A、1 mm²
tau = me * sig / (n_cu * e**2)
check(f"第1章 銅のいちばん上の電子の速さ {vF/1e3:.0f} km/s は 秒速 1600 km ほど", near(vF / 1e3, 1600, 0.02))
check(f"第1章 流れの速さ {vd*1e3:.3f} mm/s は 0.07 mm/s", near(vd * 1e3, 0.07, 0.06))
check(f"第1章 1 m 進むのに {1/vd/3600:.1f} 時間（約4時間）", 3.5 < 1 / vd / 3600 < 4.2)
check(f"第1章 片寄りは速さの {vF/vd:.2e} 分の1（およそ200億分の1）", near(vF / vd, 2e10, 0.08))
check(f"第1章 τ = {tau:.2e} s（2.5×10⁻¹⁴ s）", near(tau, 2.5e-14, 0.01))
check("第1章 2.5×10⁻¹⁴ s は 40兆分の1秒", near(1 / 2.5e-14, 40e12, 1e-9))
check("第1章 1.6×10⁶ × 2.5×10⁻¹⁴ = 4×10⁻⁸ m = 40 nm", near(1.6e6 * 2.5e-14, 4e-8, 1e-9))
a_cu = (4 / (n_cu)) ** (1 / 3)        # 面心立方（1辺 a に原子4つ）
check(f"第1章 銅の原子の間隔 a/√2 = {a_cu/math.sqrt(2)*1e9:.3f} nm（0.26 nm）", near(a_cu / math.sqrt(2) * 1e9, 0.26, 0.02))
check(f"第1章 40/0.26 = {40/0.26:.0f}（およそ150個ぶん）", near(40 / 0.26, 150, 0.03))
# σ = (片寄りの速さ) × ne / E
E_, t_, m_, n_, q_ = sp.symbols("E tau m n e", positive=True)
check("第1章 (eEτ/m)·ne/E = ne²τ/m", sp.simplify(q_ * E_ * t_ / m_ * n_ * q_ / E_ - n_ * q_**2 * t_ / m_) == 0)
wp = math.sqrt(2.53e28 * e**2 / (8.854e-12 * me))
check(f"第1章 ナトリウムの境の波長 {2*math.pi*2.998e8/wp*1e9:.0f} nm（およそ 210 nm）", near(2 * math.pi * 2.998e8 / wp * 1e9, 210, 0.02))
# 熱と電気の比：銅とアルミニウムと理論値
L0 = math.pi**2 / 3 * (kB / e) ** 2
Lcu, Lal = 401 / (sig * 300), 237 / (3.77e7 * 300)
check(f"第1章 κ/(σT)：理論 {L0:.2e}、銅 {Lcu:.2e}、アルミニウム {Lal:.2e}（ほぼ同じ）", near(Lcu, L0, 0.15) and near(Lal, L0, 0.15) and near(Lcu, Lal, 0.1))
# 図1.1：点は左右対称（合計0）、ずれは −0.32 が全員に
pts = [(0, 0)]
for r, n, o in ((0.42, 6, 0), (0.8, 12, 15), (1.17, 18, 0)):
    pts += [(r * math.cos(math.radians(360 * k / n + o)), r * math.sin(math.radians(360 * k / n + o))) for k in range(n)]
check("図1.1 左：点の速度の合計は0。右：平均が −0.32（左へずれる）", abs(sum(p[0] for p in pts)) < 1e-9 and abs(sum(p[0] - 0.32 for p in pts) / len(pts) + 0.32) < 1e-9)
check("図1.1 点は円（半径 1.35）の中", max(math.hypot(*p) for p in pts) < 1.35)
# 図1.2：縦に並んだ列（間隔 0.52、波長 0.38）からの波。前（0°）はそろい、間隔どおりに並んだ列は横で消える
ky = 2 * math.pi / 0.38
N = 400
amp = lambda th, sh=0.0: abs(sum(np.exp(-1j * ky * 0.52 * j * math.sin(th)) for j in range(N))) / N
check("図1.2 等間隔の列：進む向き（0°）では全部そろう（1）、10°・30°・60° では打ち消す（0.03 より小）", near(amp(0), 1, 1e-12) and max(amp(math.radians(t)) for t in (10, 30, 60)) < 0.03)
rng = np.random.default_rng(0)
full = lambda th: sum(np.exp(-1j * ky * 0.52 * j * math.sin(th)) for j in range(N))
j0 = 200
def shifted(th):
    s = full(th) - np.exp(-1j * ky * 0.52 * j0 * math.sin(th))
    return s + np.exp(-1j * ky * (0.52 * j0 + 0.17) * math.sin(th) - 1j * ky * 0.2 * (math.cos(th) - 1))
check("図1.2 1つずらすと、横（60°）へ、原子1つぶんほどの波が残る", 0.3 < abs(shifted(math.radians(60)) - full(math.radians(60))) < 2.01)
# ブロッホ関数：|ψ|² はくり返しの単位ごとに同じ、1つ進むと位相だけ変わる
x = np.linspace(0, 1, 50)
u = lambda x: 1 + 0.9 * np.cos(2 * np.pi * x)
psi = lambda x, k=1.1: np.exp(1j * k * x) * u(x)
check("第1章 ブロッホ関数：|ψ(x+1)|² = |ψ(x)|²、ψ(x+1) = e^{ik}ψ(x)", np.allclose(abs(psi(x + 1)) ** 2, abs(psi(x)) ** 2) and np.allclose(psi(x + 1), np.exp(1.1j) * psi(x)))

# ── 第2章 ─────────────────────────────────────────
a = 0.30e-9
E1 = (hbar * math.pi / a) ** 2 / (2 * me) / e
U = 0.5
check("第2章 行って戻る道の差 2a = 0.60 nm、波長 0.60 nm の波数は π/a", near(2 * 0.30, 0.60, 1e-12) and near(2 * math.pi / 0.60, math.pi / 0.30, 1e-12))
check(f"第2章 動きのエネルギー E1 = {E1:.3f} eV（4.2 eV）", near(E1, 4.2, 0.005))
X = np.linspace(0, 1, 20001)[:-1]
V = -2 * U * np.cos(2 * math.pi * X)
check("第2章 V は原子の上で −1.0 eV、ちょうど中間で +1.0 eV、平均0", near(V[0], -1, 1e-9) and near(V[10000], 1, 1e-9) and abs(V.mean()) < 1e-12)
cb, co = 2 * np.cos(math.pi * X) ** 2, 2 * np.sin(math.pi * X) ** 2
check("第2章 青（原子の上）の平均 −0.5 eV、橙（あいだ）+0.5 eV", near((V * cb).mean(), -0.5, 1e-6) and near((V * co).mean(), 0.5, 1e-6))
check(f"第2章 {E1-U:.2f} と {E1+U:.2f}（3.7 と 4.7 eV）、すき間 1.0 eV = 2×0.5", near(E1 - U, 3.7, 0.006) and near(E1 + U, 4.7, 0.006) and 2 * U == 1.0)
VG = (V * np.exp(-2j * math.pi * X)).mean()
check("第2章 |V_G| = 0.5 eV（G = 2π/a の成分）", near(abs(VG), 0.5, 1e-9))


def bands(t, u, M=10):
    """平面波 2M+1 個で対角化した帯（E1 単位）。t = k/(π/a)、V = −2u cos(2πx/a)"""
    H = np.diag([(t + 2 * m) ** 2 for m in range(-M, M + 1)]).astype(float)
    for i in range(2 * M):
        H[i, i + 1] = H[i + 1, i] = -u
    return np.linalg.eigvalsh(H)


uu = 0.5 / 4.182


def E22(t):
    q = abs(t)
    r = math.sqrt(uu**2 + 4 * (1 - q) ** 2)
    return 4.182 * (1 + (1 - q) ** 2 + (-r if q <= 1 else r))


check("図2.3 切れ目：3.68 と 4.68 eV", near(E22(1), 3.682, 1e-3) and near(E22(1.0000001), 4.682, 1e-3))
d1 = max(abs(E22(t) - 4.182 * bands(t, uu)[0]) for t in np.linspace(0, 1, 41))
d2 = max(abs(E22(t) - 4.182 * bands(t - 2, uu)[1]) for t in np.linspace(1.001, 1.62, 30))
check(f"図2.3 2つの波だけの式は、21個の波での計算と {max(d1,d2):.3f} eV 以内で合う", max(d1, d2) < 0.06)
check("図2.3 間隔より長い波は 3.68 eV より下、短い波は 4.68 eV より上", all(E22(t) < 3.683 for t in np.linspace(0, 1, 200)) and all(E22(t) > 4.681 for t in np.linspace(1.0001, 1.62, 200)))
check("図2.3 切れ目から離れる（k = 0.8π/a）と、自由な電子とのずれは 4% より小", abs(E22(0.8) - 4.182 * 0.64) / (4.182 * 0.64) < 0.04)


def ring(n):
    H = np.zeros((n, n))
    for i in range(n):
        H[i, (i + 1) % n] -= 1
        H[(i + 1) % n, i] -= 1
    return np.linalg.eigvalsh(H)


check("第2章 4つの輪：−2t, 0, 0, +2t", np.allclose(ring(4), [-2, 0, 0, 2]))
H4 = -np.array([[0, 1, 0, 1], [1, 0, 1, 0], [0, 1, 0, 1], [1, 0, 1, 0]])
for v, ev in (((1, 1, 1, 1), -2), ((1, -1, 1, -1), 2), ((1, 0, -1, 0), 0), ((0, 1, 0, -1), 0)):
    check(f"第2章 波 {v} のエネルギーは {ev}t", np.allclose(H4 @ np.array(v), ev * np.array(v)))
r2 = math.sqrt(2)
check("図2.4 8つの輪：−2, −√2×2, 0×2, √2×2, 2", np.allclose(ring(8), [-2, -r2, -r2, 0, 0, r2, r2, 2]))
check("図2.4 2つ：±1", np.allclose(np.linalg.eigvalsh(np.array([[0, -1], [-1, 0]])), [-1, 1]))
check("第2章 どんな大きさの輪でも −2t〜+2t の中（N = 3〜60）", all(ring(n).min() > -2 - 1e-9 and ring(n).max() < 2 + 1e-9 for n in range(3, 61)))
check("第2章 輪の準位は −2t cos(ka)、ka = 2πj/N（N = 12）", np.allclose(ring(12), sorted(-2 * math.cos(2 * math.pi * j / 12) for j in range(12))))
check("第2章 0° でいちばん低く −2t、180° でいちばん高く +2t、幅 4t", -2 * math.cos(0) == -2 and near(-2 * math.cos(math.pi), 2, 1e-12))
t1 = lambda d: 0.05 * math.exp(-(d - 1) / 0.25)
t2 = lambda d: 0.07 * math.exp(-(d - 1) / 0.30)
gapd = lambda d: (0 - 6 * t2(d)) - (-1 + 6 * t1(d))
check(f"図2.4 右：間隔 1 ではすき間 {gapd(1):.2f}、0.8 では重なる（{gapd(0.8):.2f}）", gapd(1) > 0.2 and gapd(0.8) < 0)

# ── 第3章 ─────────────────────────────────────────
ka = np.radians(45 * np.arange(8))
v8 = np.sin(ka)
check("第3章 右側の3つ 0.71, 1, 0.71、左側 −0.71, −1, −0.71、下と上は0", np.allclose(np.round(v8, 2), [0, 0.71, 1, 0.71, 0, -0.71, -1, -0.71]))
check("第3章 満席の合計 0、1つずれても 0", abs(v8.sum()) < 1e-12 and abs(np.sin(ka + math.pi / 4).sum()) < 1e-12)
five = np.radians([-90, -45, 0, 45, 90])
check("第3章 5人は低い席から（−2t cos ka の小さい5つ）", sorted(np.round(-np.cos(ka), 6))[:5] == sorted(np.round(-np.cos(five), 6)))
check("第3章 5人：はじめ 0、1つずれると −0.71, 0, 0.71, 1, 0.71 で合計 1.71", abs(np.sin(five).sum()) < 1e-12 and np.allclose(np.round(np.sin(five + math.pi / 4), 2), [-0.71, 0, 0.71, 1, 0.71]) and near(np.sin(five + math.pi / 4).sum(), 1.71, 0.002))
check("第3章 ダイヤモンド：単位胞に原子2つ × 外側の電子4つ = 8個 = 4本の帯", 2 * 4 == 8 and 8 // 2 == 4)
fd, fs = math.exp(-5.5 / (2 * kT)), math.exp(-1.12 / (2 * kT))
check(f"第3章 ダイヤモンド {fd:.1e}（10⁻⁴⁶）、ケイ素 {fs:.1e}（4×10⁻¹⁰）", abs(math.log10(fd) + 46) < 0.2 and near(fs, 4e-10, 0.03))
check(f"第3章 すき間の比 {5.5/1.12:.1f}（5倍）、割合の比 {fs/fd:.0e}（10³⁶ 倍）", near(5.5 / 1.12, 5, 0.03) and 1e36 < fs / fd < 1e37)
nd = 2.51e25 * fd
check(f"第3章 ダイヤモンドの熱で上がった電子は 1 m³ に {nd:.0e} 個（手に持てる大きさなら、まず0）", nd < 1e-15)
check("図3.3 ある向きの上の帯の底 1.175 < 別の向きの下の帯の上端 1.590。ε_F = 1.27 はそのあいだ", 1.175 < 1.27 < 1.590)


def sq(kx, ky, u=0.20, M=3):
    G = [(i, j) for i in range(-M, M + 1) for j in range(-M, M + 1)]
    H = np.zeros((len(G), len(G)))
    for a_, g in enumerate(G):
        H[a_, a_] = (kx + 2 * g[0]) ** 2 + (ky + 2 * g[1]) ** 2
        for b_, h in enumerate(G):
            if abs(g[0] - h[0]) + abs(g[1] - h[1]) == 1:
                H[a_, b_] = -u
    return np.linalg.eigvalsh(H)


eX, eM, eG = sq(1, 0), sq(1, 1), sq(0, 0)
check("図3.3 X で 0.775 と 1.175、M で 1.590 と 1.990、底 −0.040（本編 図5.2 と同じ計算）", near(eX[0], 0.775, 2e-3) and near(eX[1], 1.175, 2e-3) and near(eM[0], 1.590, 2e-3) and near(eM[1], 1.990, 2e-3) and abs(eG[0] + 0.04) < 1e-3)
g = (np.arange(40) + 0.5) / 40
lev = np.sort(np.concatenate([sq(x_, y_)[:4] for x_ in g for y_ in g if y_ <= x_ for _ in range(1 if x_ == y_ else 2)]))
eF = lev[40 * 40 - 1]
check(f"図3.3 電子2つのときの、いちばん上 {eF:.3f}（1.27）", near(eF, 1.27, 0.01))

# ── 第4章 ─────────────────────────────────────────
k_, a_s, W_, h_ = sp.symbols("k a W hbar", positive=True)
Eb = -W_ / 2 * sp.cos(k_ * a_s)
vb = sp.diff(Eb, k_) / h_
check("第4章 速度 = 傾き/ħ：底と頂上で0、中腹 π/(2a) で最大、④ −π/(2a) では負", vb.subs(k_, 0) == 0 and sp.simplify(vb.subs(k_, sp.pi / a_s)) == 0 and sp.simplify(sp.diff(vb, k_).subs(k_, sp.pi / (2 * a_s))) == 0 and (vb.subs(k_, -sp.pi / (2 * a_s)) / (W_ * a_s / h_)).subs({}) < 0)
kt_, F_ = sp.Function("k")(sp.Symbol("t")), sp.Symbol("F")
En = sp.Function("E")
s_ = sp.Symbol("s")
dv = sp.diff(sp.diff(En(s_), s_).subs(s_, kt_) / h_, sp.Symbol("t")).doit()
want = sp.diff(En(s_), s_, 2).subs(s_, kt_) / h_ * sp.diff(kt_, sp.Symbol("t"))
check("第4章 1行目 dv/dt = (1/ħ)(d²E/dk²)(dk/dt)（帯の式で）", sp.simplify((sp.diff(vb.subs(k_, kt_), sp.Symbol("t")) - sp.diff(Eb, k_, 2).subs(k_, kt_) / h_ * sp.diff(kt_, sp.Symbol("t")))) == 0)
check("第4章 2行目 dk/dt = F/ħ を入れると F/m*（1/m* = (1/ħ²) d²E/dk²）", sp.simplify(sp.diff(Eb, k_, 2) / h_ * F_ / h_ - F_ * sp.diff(Eb, k_, 2) / h_**2) == 0)
TB = 2 * math.pi * hbar / (e * 1e4 * a)
check(f"第4章 100 V/cm で一周 {TB:.2e} s（10億分の1.4秒）", near(TB, 1.4e-9, 0.02))
check(f"第4章 散乱までに進むのは1周の {TB/tau:.0f} 分の1（55000分の1）", near(TB / tau, 5.5e4, 0.01))
check("第4章 ヒ化ガリウム 1/0.067 = 14.9（約15倍）", near(1 / 0.067, 15, 0.01))
check("図4.1 底で接する放物線 −1 + (πt)²/2：t = 0.15 でのずれは 1% より小", abs((-1 + (math.pi * 0.15) ** 2 / 2) - (-math.cos(math.pi * 0.15))) < 0.01)
rise = (1 - math.cos(2 * math.pi * 0.125)) / 2
check(f"図4.1(b) 0.125 周期ごとに {rise:.3f} 進み、2周期で {16*rise:.2f}（往復の幅の倍以上、一方へ）", near(rise, 0.146, 0.01) and 16 * rise > 2)
seven = v8.sum() - v8[3]
check(f"第4章 空席 135° の速度 +0.71、残り7人の合計 {seven:.2f}", near(v8[3], 0.71, 0.01) and near(seven, -0.71, 0.01))
check("第4章 7人の電流 (−e)(−0.71) = (+e)(+0.71)", near((-1) * seven, v8[3], 1e-12))
check("第4章 1つずれると空席は 180°、速度0、合計0（空席の速度は +0.71 から減る）", abs(math.sin(math.pi)) < 1e-12 and abs(v8.sum() - math.sin(math.pi)) < 1e-12)
check("第4章 ②→③：135° では −2t cos ka の曲がりは負（有効質量が負）", math.cos(3 * math.pi / 4) < 0)

# ── 第5章 ─────────────────────────────────────────
c0 = 2 * (me * kB * 300 / (2 * math.pi * hbar**2)) ** 1.5
Nc, Nv = 2.51e25 * 1.08**1.5, 2.51e25 * 0.81**1.5
ni = math.sqrt(Nc * Nv) * math.exp(-1.12 / (2 * kT))
check(f"第5章 2(m_e k_BT/2πħ²)^(3/2) = {c0:.2e}", near(c0, 2.51e25, 0.01))
check(f"第5章 ケイ素の n_i = {ni:.1e}（9×10¹⁵）", near(ni, 9e15, 0.04))
check(f"第5章 原子10兆個に {9e15/5e28*1e13:.1f} 個（2個ほど）", near(9e15 / 5e28 * 1e13, 2, 0.12))
check("第5章 5×10²⁸ ÷ 500万 = 1×10²²", near(5e28 / 5e6, 1e22, 1e-9))
check("第5章 500万個のうち1つを除くと 4999999", 5_000_000 - 1 == 4_999_999 and has("ch5", "4999999"))
check(f"第5章 電子は {1e22/9e15:.2e} 倍（約100万倍）", near(1e22 / 9e15, 1e6, 0.12))
check(f"第5章 電気の流れやすさ（電子と正孔の動きやすさ 0.135、0.048 で） {1e22*0.135/(9e15*0.183):.1e} 倍（約100万倍）", 0.7e6 < 1e22 * 0.135 / (9e15 * 0.183) < 1.4e6)
check(f"第5章 11.7² = {11.7**2:.0f}（約140分の1）、有効質量 0.26（4分の1ほど）、合わせて {11.7**2/0.26:.0f} 分の1（約500）", near(11.7**2, 140, 0.03) and near(0.26, 0.25, 0.05) and near(11.7**2 / 0.26, 500, 0.06))
check(f"第5章 結びつき {13.6*0.26/11.7**2:.3f} eV（0.03 eV ほど。測った値 0.045 eV と桁が合う）", near(13.6 * 0.26 / 11.7**2, 0.03, 0.15))
ast = 0.0529 * 11.7 / 0.26
check(f"図5.1 雲の半径 {ast:.2f} nm（2.4 nm）、原子の間隔 0.24 nm の {ast/0.24:.1f} 倍、水素原子の {ast/0.0529:.0f} 倍（約45倍）", near(ast, 2.4, 0.01) and near(ast / 0.24, 10, 0.02) and near(ast / 0.0529, 45, 1e-6))
nin = 4 / 3 * math.pi * (2.4e-9) ** 3 * 5e28
check(f"第5章 雲の中のケイ素の原子 {nin:.0f} 個（3000個ほど）", near(nin, 3000, 0.05))
p_ = (9e15) ** 2 / 1e22
check(f"第5章 正孔 {p_:.1e} 個（8×10⁹）、{9e15/p_:.1e} 分の1（約100万分の1）", near(p_, 8e9, 0.02) and near(9e15 / p_, 1e6, 0.12))
Ec, Ev, mu, T_, A_, B_ = sp.symbols("E_c E_v mu T N_c N_v", positive=True)
prod = A_ * sp.exp(-(Ec - mu) / T_) * B_ * sp.exp(-(mu - Ev) / T_)
check("第5章 n p = N_c N_v e^{−(E_c − E_v)/k_BT}（μ が消える）", sp.simplify(prod - A_ * B_ * sp.exp(-(Ec - Ev) / T_)) == 0 and sp.simplify(sp.diff(prod, mu)) == 0)
Eg_ = sp.Symbol("E_g", positive=True)
check("第5章 n_i = √(N_cN_v) e^{−E_g/(2k_BT)} は積の平方根", sp.simplify(sp.sqrt(A_ * B_) ** 2 * sp.exp(-Eg_ / (2 * T_)) ** 2 - A_ * B_ * sp.exp(-Eg_ / T_)) == 0)
mu_d = kT * math.log(Nc / 1e22)
check(f"第5章 リンを混ぜたとき E_c − μ = {mu_d:.2f} eV は k_BT の {mu_d/kT:.0f} 倍（何倍も離れている）", mu_d / kT > 5)
check("図5.2 log10：n_i 15.954、混ぜもの 22、少ないほう 9.908", near(math.log10(9e15), 15.954, 1e-4) and near(math.log10(p_), 9.908, 1e-4) and near(22 - 15.954, 15.954 - 9.908, 1e-3))
check("図5.2 目盛り 10¹⁰, 10¹³, …, 10²² は1つ右へ1000倍", all(b - c_ == 3 for b, c_ in zip((13, 16, 19, 22), (10, 13, 16, 19))))

# ── 第6章 ─────────────────────────────────────────
mv = kT * math.log(10) * 1e3
check(f"第6章 電子が10倍になる段差 {mv:.1f} meV（60 meV）", near(mv, 60, 0.01))
check(f"第6章 両側の電子の比 {1e22/p_:.2e}（約1兆倍、10を12回）", near(math.log10(1e22 / p_), 12, 0.01))
Vbi = kT * math.log(1e22 * 1e22 / (9e15) ** 2)
check(f"第6章 60×12 = 720 meV、式では {Vbi:.3f} eV（0.72）", 60 * 12 == 720 and near(Vbi, 0.72, 0.003))
eps = 11.7 * 8.854e-12
Wd = math.sqrt(2 * eps * Vbi / e * 2e22 / 1e44)
check(f"第6章 空乏層の厚さ {Wd*1e6:.2f} μm（0.4 μm ほど）", near(Wd * 1e6, 0.4, 0.09))
check(f"第6章 電場 {2*Vbi/Wd:.1e} V/m（空気の放電 約 3×10⁶ V/m と同じくらい）", near(2 * Vbi / Wd, 3e6, 0.15))
f06 = math.exp(0.6 / kT)
check(f"第6章 0.6 V で {f06:.2e} 倍（およそ100億倍、10倍を10回）", near(math.log10(f06), 10, 0.01))
Is = 1.2e-13
check(f"第6章 0.6 V の順向き {Is*(f06-1)*1e3:.2f} mA（1.4 mA）、逆向きはその {f06:.1e} 分の1", near(Is * (f06 - 1) * 1e3, 1.4, 0.03))
Js = e * (9e15) ** 2 * (59 + 35) / 1e22
check(f"第6章 J_s = {Js:.1e} A/m²、1 mm² で {Js*1e-6:.1e} A", near(Js * 1e-6, 1.2e-13, 0.03))
check("図6.2 逆向き −0.2 V の電流は 0 とみえる（−1.2×10⁻¹⁰ mA）", abs(Is * (math.exp(-0.2 / kT) - 1) * 1e3) < 1e-9)
check("図6.2 縦軸の上端 20.5 mA になる電圧は 0.67 V", near(kT * math.log(20.5 / 1.2e-10 + 1), 0.67, 0.01))
stepf = lambda x, w: 1 - (0 if x < -w else 0.5 * ((x + w) / w) ** 2 if x < 0 else 1 - 0.5 * ((w - x) / w) ** 2 if x < w else 1)
check("図6.1・6.2 段差の形：p 側で1、まん中で 1/2、n 側で0、つなぎ目でなめらか", stepf(-2, 1) == 1 and near(stepf(0, 1), 0.5, 1e-12) and stepf(2, 1) == 0 and near(stepf(-1e-6, 1), stepf(1e-6, 1), 1e-5))
# 図6.3：右手系で x 右、y 上、z 手前。電流 +x、磁場 +z
for name, q, vx in (("電子", -1, -1), ("正孔", +1, +1)):
    F = q * np.cross([vx, 0, 0], [0, 0, 1])
    check(f"図6.3 {name}：電流は右（qv > 0）、磁場の力は下（−y）", q * vx > 0 and F[1] < 0)
check("図6.3 横の電場：下に負がたまる（電子）と下向き、下に正がたまる（正孔）と上向き。E_y/(J_x B) = 1/(nq) の符号と合う", (1 / (1 * -1) < 0) and (1 / (1 * 1) > 0))
nn, qq, vv, BB = sp.symbols("n q v B", nonzero=True)
check("第6章 qE_y = qvB、J = nqv から E_y/(JB) = 1/(nq)", sp.simplify(vv * BB / (nn * qq * vv * BB) - 1 / (nn * qq)) == 0)
check(f"第6章 ケイ素とナトリウムの横の電圧の比 {2.53e28/1e22:.2e}（約250万倍）", near(2.53e28 / 1e22, 2.5e6, 0.02))

print("すべて OK" if ok_all else "NG があります")
raise SystemExit(0 if ok_all else 1)
