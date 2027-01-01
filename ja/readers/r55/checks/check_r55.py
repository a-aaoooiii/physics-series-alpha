#!/usr/bin/env python3
"""読み物 第55巻「原子・分子・光の物理」の検算。本文の式と数値、図の曲線のもとの式と図に書いた数を、
本文とは独立に SymPy と数値で確かめる。図の式は readers/r55/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r55/checks/check_r55.py   （各行が OK なら合格）"""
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


def rel(a, b, tol):
    return abs(float(a) - float(b)) <= tol * abs(float(b))


def near(a, b, tol=1e-9):
    return abs(float(a) - float(b)) <= tol


HERE = pathlib.Path(__file__).resolve().parent.parent
figs = (HERE / "figs.typ").read_text()

# 定数（SI。本編 第55巻の地図と同じ値）
h, hb, c, e, eps0 = 6.626e-34, 1.055e-34, 2.998e8, 1.602e-19, 8.854e-12
me, mp, u, kB = 9.109e-31, 1.673e-27, 1.6605e-27, 1.381e-23
ER = 13.6
R = sp.Rational

# ── 見取り図 ─────────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", figs))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} を全部ふくむ（第6章は冷やす・数えるの2か所）", sorted(set(tags)) == chs == [1, 2, 3, 4, 5, 6] and tags.count(6) == 2)
check("見取り図・第6章「室温の約100万分の1」：240 μK ÷ 300 K = 0.8e-6", rel(240e-6 / 300, 0.8e-6, 1e-9))

# ── 第1章 ─────────────────────────────────────────
alpha = e**2 / (4 * math.pi * eps0 * hb * c)
check("第1章 α = e²/(4πε0ħc) は約 1/137", rel(1 / alpha, 137, 0.002))
v1s = math.sqrt(2 * ER * e / me)
check("第1章 運動エネルギー 13.6 eV の速さは秒速約 2200 km、光の速さの約 1/137", rel(v1s, 2.2e6, 0.01) and rel(c / v1s, 137, 0.003))
check("第1章 137² = 18769 は約 18800、約2万分の1", rel(137**2, 18800, 0.002) and rel(137**2, 2e4, 0.07))
E2 = ER / 4
check("第1章 赤い光（3→2）1.89 eV", rel(ER * (1 / 4 - 1 / 9), 1.89, 0.001))
unit = E2 * alpha**2 / 16
check("第1章 数える単位 |E2|α²/16 は約 1.1e-5 eV", rel(unit, 1.1e-5, 0.03))
# 補正を、角運動量の数だけから計算し直す（単位は |E_n|α²/n² × 1/4… を使わず、式のまま）
n, l, j, a = sp.symbols("n l j alpha", positive=True)


def shift(nv, lv, jv):
    """速さの補正とスピン軌道の補正（E_n の大きさ |E_n|α²/n² を単位）。本編 第1節の2つの結果から"""
    rel_ = -(R(nv) / (lv + R(1, 2)) - R(3, 4))
    if lv == 0:
        so = R(0)
    else:
        so = R(nv) * (jv * (jv + 1) - lv * (lv + 1) - R(3, 4)) / (2 * lv * (lv + R(1, 2)) * (lv + 1))
    return rel_, so


# |E_2|α²/4 を単位にした値の4倍が、|E_2|α²/16 を単位にした値
r32, s32 = (4 * x for x in shift(2, 1, R(3, 2)))
r12, s12 = (4 * x for x in shift(2, 1, R(1, 2)))
check("第1章 2p の速さの補正はどちらも −7/3", r32 == r12 == -R(7, 3))
check("第1章 2p のスピンと軌道の分は +4/3 と −8/3", s32 == R(4, 3) and s12 == -R(8, 3))
check("第1章 合計は −1 と −5（−7/3 + 4/3、−7/3 − 8/3）", r32 + s32 == -1 and r12 + s12 == -5)
r2s, _ = (4 * x for x in shift(2, 0, R(1, 2)))
check("第1章 2s：速さの補正 −13 と、別の補正 +8（本編 図1.2）で −5", r2s == -13 and r2s + 8 == -5)
F = lambda nv, jv: R(nv) / (jv + R(1, 2)) - R(3, 4)  # noqa: E731  まるいかっこの中
check("第1章 式のまるいかっこの中：n = 2 で j = 3/2 が 1/4、j = 1/2 が 5/4（1対5）", F(2, R(3, 2)) == R(1, 4) and F(2, R(1, 2)) == R(5, 4))
check("第1章 2つの補正の和は、n = 1〜5 のどの l（≥1）でも n と j だけの式と同じ",
      all(sum(shift(nv, lv, jv)) == -F(nv, jv) for nv in range(2, 6) for lv in range(1, nv) for jv in (lv + R(1, 2), lv - R(1, 2))))
check("第1章 かっこの中はいつも正（準位は下がる）で、j が大きいほど小さい", all(F(nv, k + R(1, 2)) > 0 for nv in range(1, 8) for k in range(nv)) and F(3, R(1, 2)) > F(3, R(3, 2)) > F(3, R(5, 2)))
fs = 4 * unit
check("第1章 n = 2 の2段の間隔 4.5e-5 eV、赤い光の約4万分の1", rel(fs, 4.5e-5, 0.01) and rel(1.89 / fs, 4.2e4, 0.02))
check("第1章 2p の間隔は、スピンと軌道の分だけの差 4/3 − (−8/3) = 4 と同じ（よくある誤解）", s32 - s12 == 4)
muB, muN = e * hb / (2 * me), e * hb / (2 * mp)
check("第1章 質量の比 1836、陽子の磁石 2.79 μ_N は約2.8倍、電子の約 660 分の1", rel(mp / me, 1836, 0.001) and rel(5.586 / 2, 2.8, 0.01) and rel(muB / (2.793 * muN), 660, 0.01))
hf = 2 * (4e-7 * math.pi) * 2.002 * 9.274e-24 * 5.586 * 5.051e-27 / (3 * math.pi * (5.292e-11) ** 3)
check("第1章 1s の分かれ幅 5.9e-6 eV（本編 第2節の式）", rel(hf / 1.602e-19, 5.9e-6, 0.01))
check("第1章 1秒に14.2億回、波長 21 cm（30万 km ÷ 14.2億）", rel(hf / h, 1.42e9, 0.005) and rel(3e8 / 1.42e9, 0.21, 0.01))
S = lambda f: (f * (f + 1) - R(3, 2)) / 2  # noqa: E731
check("第1章 そろいの度合い：3重項 +1/4、1重項 −3/4、差は1、3 × 1/4 = 1 × 3/4", S(1) == R(1, 4) and S(0) == -R(3, 4) and S(1) - S(0) == 1 and 3 * S(1) + S(0) == 0)
check("第1章 超微細構造（5.9e-6）は、2p の微細構造（4.5e-5）の8分の1ほど", rel(fs / 5.9e-6, 8, 0.06))
# 電子が感じる磁場の強さを、磁石の強さを同じにしてくらべる：1s は (8π/3)|ψ(0)|² = 8/3、2p は ⟨1/r³⟩ = 1/24（1/a0³ が単位）で64倍。
# 分かれ幅は μ0/(4π) を単位に、2p が 3 μ_B²/24、1s が (8/3)(g_e μ_B)(g_p μ_N) = (32/3) μ_B μ_p
check("第1章 磁石は約660分の1、1s は原子核に近い分だけ磁場が64倍 → 分かれ方は8分の1ほど",
      R(8, 3) / R(1, 24) == 64 and rel((32 / 3) * 2.793 * muN / (muB * 3 / 24), 5.9e-6 / fs, 0.02))
check("第1章 セシウム：1秒 = 9192631770 回", "9192631770" in (HERE / "ch1.typ").read_text())
# 図1.1・1.2
check("図1.1 準位 −13.6、−3.4、−1.511 eV", rel(-ER / 4, -3.4, 1e-9) and rel(ER / 9, 1.511, 0.001))
check("図1.1 右上：0.26 cm × (1, 5)、右下：0.95 cm × (1/4, 3/4) = 0.2375、0.7125", near(0.26 * 5, 1.3) and near(0.95 / 4, 0.2375) and near(0.95 * 3 / 4, 0.7125))
check("図1.2 高さ 0.25 が3つ、−0.75 が1つ", "((0, 0.25), (1, 0.25), (2, 0.25), (3, -0.75))" in figs)

# ── 第2章 ─────────────────────────────────────────
Ena = lambda nv, d: ER / (nv - d) ** 2  # noqa: E731
check("第2章 11 − 10 = 1、水素の n = 3 は 1.5 eV", 11 - 10 == 1 and rel(Ena(3, 0), 1.5, 0.01))
check("第2章 3 − 1.37 = 1.63、13.6 ÷ 1.63² = 5.1 eV（測った値 5.14）", near(3 - 1.37, 1.63) and rel(Ena(3, 1.37), 5.1, 0.005) and rel(Ena(3, 1.37), 5.14, 0.005))
check("第2章 4s：4 − 1.37 = 2.63、13.6 ÷ 2.63² = 1.97 eV（測った値 1.95、本編 図3.2）", near(4 - 1.37, 2.63) and rel(Ena(4, 1.37), 1.97, 0.003) and rel(Ena(4, 1.37), 1.95, 0.01))
check("第2章 3p：3 − 0.88 = 2.12、3.0 eV。差 5.1 − 3.0 = 2.1 eV、約 590 nm", near(3 - 0.88, 2.12) and rel(Ena(3, 0.88), 3.0, 0.01) and rel(1240 / 2.1, 590, 0.005) and rel(1240 / 589, 2.1, 0.005))
check("第2章 d の 0.01 では水素とほとんど同じ（1.52 と 1.51 eV）", rel(Ena(3, 0.01), Ena(3, 0), 0.01))
Ka = lambda Z: 0.75 * (Z - 1) ** 2 * ER  # noqa: E731
check("第2章 銅：28² = 784、784 × 13.6 × 3/4 = 約 8000 eV（測った値 8050）、目に見える光（約2 eV）の約4000倍", 28**2 == 784 and rel(Ka(29), 8000, 0.001) and rel(Ka(29), 8050, 0.01) and rel(8000 / 2, 4000, 1e-9))
check("第2章 コバルト（27）6900 eV、ニッケル（28）7400 eV。測った値（6930、7478 eV）もニッケルが上", rel(Ka(27), 6900, 0.002) and rel(Ka(28), 7400, 0.006) and 6930 < 7478)
check("第2章 原子の平均の重さはコバルト（58.93）がニッケル（58.69）より重い", 58.93 > 58.69)
check("第2章 水素の 2 → 1 は 13.6 の 3/4 倍", 1 - R(1, 4) == R(3, 4))
import itertools
seats = [(ml, ms) for ml in (1, 0, -1) for ms in (R(1, 2), -R(1, 2))]
pairs2 = list(itertools.combinations(seats, 2))
tab = {}
for p, q in pairs2:
    k = (p[0] + q[0], p[1] + q[1])
    tab[k] = tab.get(k, 0) + 1
sizes = []
while any(v > 0 for v in tab.values()):
    L = max(k[0] for k, v in tab.items() if v > 0)
    Sm = max(k[1] for k, v in tab.items() if v > 0 and k[0] == L)
    sizes.append(int((2 * L + 1) * (2 * Sm + 1)))
    for M in range(-int(L), int(L) + 1):
        for ms in [Sm - k for k in range(int(2 * Sm) + 1)]:
            tab[(M, ms)] -= 1
check(f"第2章 2p の2つの電子の座り方は 15 通りで、組は {sorted(sizes, reverse=True)}（9、5、1）", len(pairs2) == 15 and sorted(sizes, reverse=True) == [9, 5, 1])
check("第2章 炭素の組の差 1.26、2.68 eV は「1〜3 eV ほど」（本編 第3節）", 1 <= 1.26 <= 3 and 1 <= 2.68 <= 3)
check("図2.1 ナトリウムの準位 −5.14、−3.04、−1.52、水素 −1.51", rel(Ena(3, 1.373), 5.14, 0.002) and rel(Ena(3, 0.883), 3.04, 0.003) and rel(Ena(3, 0.01), 1.52, 0.002))

# ── 第3章 ─────────────────────────────────────────
check("第3章 まん中：足すと 2、引くと 0、2乗で 4 と 0、濃さを先に足すと 2", (1 + 1) ** 2 == 4 and (1 - 1) ** 2 == 0 and 1**2 + 1**2 == 2)
Sf = lambda r: math.exp(-r) * (1 + r + r * r / 3)  # noqa: E731
Jf = lambda r: -(1 / r) * (1 - (1 + r) * math.exp(-2 * r))  # noqa: E731
Kf = lambda r: -(1 + r) * math.exp(-r)  # noqa: E731
Up = lambda r: (1 / r + (Jf(r) + Kf(r)) / (1 + Sf(r))) * 27.2114  # noqa: E731
Um = lambda r: (1 / r + (Jf(r) - Kf(r)) / (1 - Sf(r))) * 27.2114  # noqa: E731
rs = np.linspace(1.2, 8, 6801)
ups = np.array([Up(r) for r in rs])
i0 = int(ups.argmin())
check("図3.2 足した波の谷：R = 2.49 a0（0.132 nm）、−1.76 eV", near(rs[i0], 2.49, 0.01) and near(ups[i0], -1.764, 0.002))
check("図3.2 引いた波はどこでも正（谷ができない）", all(Um(r) > 0 for r in rs) and all(np.diff([Um(r) for r in rs]) < 0))
check("図3.2・説明文 本当の谷 2.00 a0 = 0.106 nm、2.79 eV は、計算の谷より内側で深い", rel(2.0 * 0.0529, 0.106, 0.002) and 0.106 < 2.49 * 0.0529 and 2.79 > 1.764)
kk = (Up(2.49 + 0.02) - 2 * Up(2.49) + Up(2.49 - 0.02)) / 0.02**2
hw = math.sqrt(kk / 27.2114 / 918) * 27.2114
check(f"図3.2 揺れの段の間隔 0.2245 eV（曲線の曲がり {kk:.2f} eV/a0² と換算質量 918 m_e から {hw:.4f}）", rel(hw, 0.2245, 0.03))
N31 = lambda sg_: 1 / math.sqrt(2 * (1 + sg_ * Sf(2.5)))  # noqa: E731
f31 = lambda z, sg_: N31(sg_) * (math.exp(-abs(z + 1.25)) + sg_ * math.exp(-abs(z - 1.25)))  # noqa: E731
check("図3.1 重なり S = 0.458。まん中の濃さは、引いた波で 0、足した波で 0.11（濃さの目盛りの 0.78 より小さい）", rel(Sf(2.5), 0.458, 0.002) and f31(0, -1) == 0 and rel(f31(0, 1) ** 2, 0.1126, 0.01) and max(f31(-1.25, q) ** 2 for q in (1, -1)) <= 0.79)
check("第3章 43 = √1836、段の比 1 : 1/43 : 1/1836", rel(math.sqrt(1836), 43, 0.005))
lev = [J * (J + 1) for J in range(5)]
d = [b - a_ for a_, b in zip(lev, lev[1:])]
check(f"第3章 回転の段 {lev}、となりとの差 {d}、線の間隔はいつも 2", lev == [0, 2, 6, 12, 20] and d == [2, 4, 6, 8] and {y - x for x, y in zip(d, d[1:])} == {2})
I = hb / (4 * math.pi * 115.27e9 / 2)
R0 = math.sqrt(I / (12 * 16 / 28 * u))
check("第3章 一酸化炭素：間隔 115 GHz から 0.113 nm", rel(R0, 0.113e-9, 0.003))
check("第3章 長さが2倍なら、間隔 2B = ħ²/(μR²) は4分の1", R(1, 2**2) == R(1, 4))
w = 2 * math.pi * c * 2886e2
kHCl = 0.980 * u * w**2
check("第3章 塩化水素：波長 3.5 μm、ばね定数 約 480 N/m で、1 cm のばすのに約 5 N", rel(1 / 2886e2, 3.5e-6, 0.011) and rel(kHCl * 0.01, 5, 0.05))
vib = [k for k in (-6, -4, -2, 2, 4, 6)]
check("図3.3 揺れながら回る線は ±2、±4、±6（まん中 0 にはない）：ΔJ = +1 で 2(J+1)、−1 で −2J", vib == sorted([2 * (J + 1) for J in range(3)] + [-2 * J for J in range(1, 4)]))
# 図3.4：伸び縮みは 120° 回しても同じ、ゆがむ揺れは同じでない
rot = np.array([[-0.5, -math.sqrt(3) / 2], [math.sqrt(3) / 2, -0.5]])
br = np.array([(0, 0.4), (-0.346, -0.2), (0.346, -0.2)])
be = np.array([(0, -0.4), (-0.346, 0.2), (0.346, 0.2)])
turn = lambda m: np.array([rot @ m[2], rot @ m[0], rot @ m[1]])  # noqa: E731
check("図3.4 伸び縮みの矢印は 120° 回しても同じ、ゆがむ揺れは変わる。どちらも重心は動かない", np.allclose(turn(br), br, atol=2e-3) and not np.allclose(turn(be), be, atol=0.05) and np.allclose(br.sum(0), 0, atol=1e-9) and np.allclose(be.sum(0), 0, atol=1e-9))
check("第3章 120° ごとに3つ並べた同じ大きさの矢印の和は 0（偏りは1つの向きをもてない）", np.allclose(np.array([1.0, 0]) + rot @ [1.0, 0] + rot @ rot @ [1.0, 0], 0))

# ── 第4章 ─────────────────────────────────────────
t, Om, de = sp.symbols("t Omega delta", positive=True)
Op = sp.sqrt(Om**2 + de**2)
ce = -sp.I * Om / Op * sp.sin(Op * t / 2)
cg = sp.cos(Op * t / 2) - sp.I * de / Op * sp.sin(Op * t / 2)
check("第4章 ラビ振動の式は、2つの状態の方程式 i c_e' = (−δ c_e + Ω c_g)/2、i c_g' = (Ω c_e + δ c_g)/2 の解",
      sp.simplify(sp.I * sp.diff(ce, t) - (-de * ce + Om * cg) / 2) == 0 and sp.simplify(sp.I * sp.diff(cg, t) - (Om * ce + de * cg) / 2) == 0)
P = Om**2 / Op**2 * sp.sin(Op * t / 2) ** 2
check("第4章 式4：|c_e|² = Ω²/(Ω²+δ²) sin²(√(Ω²+δ²) t/2)", sp.simplify(ce * sp.conjugate(ce) - P) == 0)
P41 = lambda x, dd: 1 / (1 + dd * dd) * math.sin(math.sqrt(1 + dd * dd) * math.pi * x) ** 2  # noqa: E731
check("第4章・図4.1 1往復を1とすると、0.25 で 1/2、0.5 で 1、0.75 で 1/2、1 で 0", all(near(P41(x, 0), y, 1e-12) for x, y in ((0.25, 0.5), (0.5, 1), (0.75, 0.5), (1, 0))))
check("第4章・図4.1 δ = Ω では、いちばん高くて 1/(1+1) = 1/2、行き来は √2 倍速い", near(max(P41(x / 1000, 1) for x in range(2001)), 0.5, 1e-5) and near(P41(1 / math.sqrt(2), 1), 0, 1e-12))


def pop(p, k):
    N, out = 0.0, [0.0]
    for _ in range(k):
        N = N + p * (100 - N) - p * N
        out.append(N)
    return out


A, B = pop(0.1, 200), pop(0.3, 200)
check("第4章 10%：0、10、18、約24、約30、…（2回目は 90 の 9 個が上がり、10 の 1 個が下りる）", [round(x, 1) for x in A[:5]] == [0, 10, 18, 24.4, 29.5] and near(0.1 * 90 - 0.1 * 10, 8))
check("第4章 30%：0、30、42、47、49", [round(x) for x in B[:5]] == [0, 30, 42, 47, 49])
check("第4章・図4.2 どちらも50個で止まり、50個を超えない（50 の 10% は 5 個）", near(A[-1], 50, 1e-6) and near(B[-1], 50, 1e-6) and max(A + B) <= 50 + 1e-9 and near(0.1 * 50, 5))
check("第4章 熱い箱：100w = 50w + 50 × A から、1個あたり A = w", sp.solve(sp.Eq(100 * sp.Symbol("w"), 50 * sp.Symbol("w") + 50 * sp.Symbol("A")), sp.Symbol("A")) == [sp.Symbol("w")])
x = sp.Symbol("x", positive=True)
A21, B21, B12, g1, g2 = sp.symbols("A21 B21 B12 g1 g2", positive=True)
planck = 1 / (sp.exp(x) - 1)  # 単位 ħω³/(π²c³)
uu = (A21 / B21) / ((g1 * B12 / (g2 * B21)) * sp.exp(x) - 1)
check("第4章 式5：g1 B12 = g2 B21、A21 = B21（単位 ħω³/π²c³）なら、どの温度でもプランク分布", sp.simplify(uu.subs(B12, g2 * B21 / g1).subs(A21, B21) - planck) == 0)
w0, d_, e0, h_, c_ = sp.symbols("w0 d e0 hbar c", positive=True)
check("第4章 この関係から、第44巻の自然放出 A = ω³d²/(3πε0ħc³) が出る（B = πd²/(3ε0ħ²)）",
      sp.simplify(h_ * w0**3 / (sp.pi**2 * c_**3) * sp.pi * d_**2 / (3 * e0 * h_**2) - w0**3 * d_**2 / (3 * sp.pi * e0 * h_ * c_**3)) == 0)
check("第4章 100個と50個のとき x = ln 2 で、光の粒の平均は1個（誘導放出と自然放出が同じ）", near(1 / (math.exp(math.log(2)) - 1), 1, 1e-12))
check("第4章 係数 ħω³/(π²c³) は、波の数（体積と ω あたり ω²/(π²c³)、偏り2つ分）× ħω × 平均1個",
      sp.simplify(2 * 4 * sp.pi * (w0 / c_) ** 2 / (2 * sp.pi) ** 3 / c_ * h_ * w0 - h_ * w0**3 / (sp.pi**2 * c_**3)) == 0)
xr = 2.1 / (8.617e-5 * 300)
check("第4章 室温で 2.1 eV：自然放出 ÷ 誘導放出 = e^x − 1 は約 10^35", 34.7 < math.log10(math.exp(xr) - 1) < 35.7)
W, G = sp.symbols("W Gamma", positive=True)
check("第4章・第6章 当て続けたときの上の割合 W/(Γ + 2W) は半分を超えず、強くすると半分に近づく", sp.limit(W / (G + 2 * W), W, sp.oo) == R(1, 2) and sp.simplify(R(1, 2) - W / (G + 2 * W)).is_positive)

# ── 第5章 ─────────────────────────────────────────
check("第5章 上 200 個（状態3つ）と下 100 個（状態1つ）：1つの状態あたり約 67 個と 100 個", round(200 / 3) == 67 and 200 / 3 < 100 / 1)
check("第5章 1.05 × 0.98 = 1.029、約3%", near(1.05 * 0.98, 1.029, 1e-12))
check("第5章 100往復で約17倍、500往復で約160万倍", rel(1.029**100, 17, 0.03) and rel(1.029**500, 1.6e6, 0.01))
check("第5章 鏡の間隔 30 cm：500往復は約 100万分の1秒、収まる波は 500 MHz おき", rel(500 * 2 * 0.30 / c, 1e-6, 0.001) and rel(c / (2 * 0.30), 500e6, 0.001))
I52 = [1e-6]
for _ in range(3000):
    I52.append(0.98 * I52[-1] * (1 + 0.05 / (1 + I52[-1])))
check("図5.2 はじめは1往復 1.029 倍、100往復で約17倍、終わりは一定（増える分 = 失う分、I/I_s = 1.45）", rel(I52[1] / I52[0], 1.029, 1e-6) and rel(I52[100] / I52[0], 17.4, 0.01) and rel(I52[-1], 1.45, 0.001) and rel(I52[800], 1.45, 0.05) and rel(0.98 * (1 + 0.05 / 2.45), 1, 1e-6))
check("図5.2 縦の1目盛り 0.88 cm が100倍、頭打ちは約 145万倍（6目盛り分 = 100万の少し上）", 6 < math.log10(I52[800] / I52[0]) < 6.3)
Gam = 1 / 16e-9
check("第5章 寿命 16 ns：自然幅 1/(2πτ) は約 10 MHz", rel(Gam / (2 * math.pi), 10e6, 0.01))
mNa = 23 * u
v500 = math.sqrt(kB * 500 / mNa)
nuNa = c / 589e-9
check("第5章 500 K のナトリウム：秒速約 400 m（425）、光の速さの約70万分の1、510兆回、ずれ約 0.7 GHz", rel(v500, 400, 0.07) and rel(c / v500, 7e5, 0.01) and rel(nuNa, 510e12, 0.003) and rel(nuNa / 7e5, 0.7e9, 0.05))
fw = lambda nu, T, m: nu * math.sqrt(8 * math.log(2) * kB * T / (m * c * c))  # noqa: E731
check("第5章 ドップラー幅 1.7 GHz、自然幅の約170倍", rel(fw(nuNa, 500, mNa), 1.7e9, 0.005) and rel(fw(nuNa, 500, mNa) / (Gam / 2 / math.pi), 170, 0.01))
xs, sg = sp.symbols("xs sigma", positive=True)
hwhm = sp.solve(sp.Eq(sp.exp(-xs**2 / (2 * sg**2)), R(1, 2)), xs)[0]
check("第5章 式9：半分の高さの幅は 2√(2 ln 2) σ = √(8 ln 2) σ（σ = ω0 √(k_BT/mc²)）", sp.simplify((2 * hwhm) ** 2 - 8 * sp.log(2) * sg**2) == 0)
nuH = c / 656.3e-9
check("第5章 水素の赤い線：室温のドップラー幅 約 5.6 GHz、n = 2 の段の差 11 GHz", rel(fw(nuH, 300, 1.6735e-27), 5.6e9, 0.01) and rel(fs * e / h, 11e9, 0.01))
check("第5章 赤い線の n = 3 側の分かれ（3.2 GHz）は、幅 5.6 GHz に埋もれる", (ER / 9 * alpha**2 / 9 * float(F(3, R(1, 2)) - F(3, R(3, 2)))) * e / h < 5.6e9)
check("図5.3 半分の高さの半幅 1.1774 = √(2 ln 2)", rel(math.sqrt(2 * math.log(2)), 1.1774, 1e-4))

# ── 第6章 ─────────────────────────────────────────
vr = h / 589e-9 / mNa
check("第6章 粒1つで秒速 2.9 cm、300 ÷ 0.029 は約1万回", rel(vr, 0.029, 0.02) and rel(300 / 0.029, 1e4, 0.04))
Rmax = Gam / 2
check("第6章 1秒に約3000万個まで、約 0.3 ミリ秒、約 5 cm", rel(Rmax, 3e7, 0.05) and rel(300 / vr / Rmax, 0.3e-3, 0.1) and rel(0.5 * 300 * (300 / vr / Rmax), 0.05, 0.03))
kNa = 2 * math.pi / 589e-9
check("第6章 自然幅の半分は約 5 MHz、秒速 3 m のずれも約 5 MHz（ぴったりは秒速 2.9 m）", rel(Gam / 2 / math.pi / 2, 5e6, 0.01) and rel(3 / 589e-9, 5e6, 0.02) and rel(Gam / 2 / kNa, 3, 0.03))
L61 = lambda y: 1 / (1 + 4 * y * y)  # noqa: E731
check("第6章・図6.2 吸う回数の比：止まっていれば 1/2 と 1/2（5対5）、動けば 1 と 1/5（10対2）、差し引き 8", L61(-0.5) == 0.5 and L61(0) == 1 and near(L61(-1), 0.2) and near(10 * (L61(0) - L61(-1)), 8))
v, k, s, D = sp.symbols("v k s D", real=True)
Rr = lambda q: G / 2 * s / (1 + 4 * q**2 / G**2)  # noqa: E731  弱い光
Fz = h_ * k * (Rr(D - k * v) - Rr(D + k * v))
beta = -sp.diff(Fz, v).subs(v, 0)
check("第6章 式10：v が小さいと F ≈ −βv、β = −8ħk²sδ/(Γ(1+4δ²/Γ²)²)", sp.simplify(beta + 8 * h_ * k**2 * s * D / (G * (1 + 4 * D**2 / G**2) ** 2)) == 0 and Fz.subs(v, 0) == 0)
bv = lambda dd: float(beta.subs({h_: 1, k: 1, s: 0.1, G: 1, D: dd}))  # noqa: E731
check("第6章 低い色（δ < 0）で β > 0、ぴったりで 0、高い色で β < 0", bv(-0.5) > 0 and bv(0) == 0 and bv(0.5) < 0)
check("第6章 速すぎると押されなくなる（向かい風との違い）", abs(L61(-0.5 - 20) - L61(-0.5 + 20)) < 0.02 * abs(L61(-1) - L61(0)))
y = sp.Symbol("y", positive=True)
Ty = (1 / y + 4 * y) / 8
check("第6章 式11：k_BT/(ħΓ) = (1/y + 4y)/8 は y = |δ|/Γ = 1/2 で最小 1/2", sp.solve(sp.diff(Ty, y), y) == [R(1, 2)] and Ty.subs(y, R(1, 2)) == R(1, 2))
TD = hb * Gam / (2 * kB)
check("第6章 ナトリウムの限界は約 240 μK", rel(TD, 240e-6, 0.01))
vT = lambda T: math.sqrt(kB * T / mNa)  # noqa: E731
check("第6章 室温で秒速 300 m ほど、限界で 0.3 m ほど、約1000分の1。2乗で約100万分の1", rel(vT(300), 300, 0.1) and rel(vT(TD), 0.3, 0.03) and rel(vT(300) / vT(TD), 1000, 0.13))
g2 = lambda seq: (sum(q * (q - 1) for q in seq) / len(seq)) / (sum(seq) / len(seq)) ** 2  # noqa: E731
check("第6章 A「1,1,1,1」は 0、B「0,2,0,2」は 1、C「0,0,0,4」は 3（平均はどれも1個）", (g2([1, 1, 1, 1]), g2([0, 2, 0, 2]), g2([0, 0, 0, 4])) == (0, 1, 3) and all(sum(q) == 4 for q in ([1] * 4, [0, 2, 0, 2], [0, 0, 0, 4])))
nb, m_ = 1.7, range(0, 400)
poi = [math.exp(-nb + q * math.log(nb) - math.lgamma(q + 1)) for q in m_]
th = [nb**q / (1 + nb) ** (q + 1) for q in m_]
gg = lambda P_: sum(q * (q - 1) * a_ for q, a_ in zip(m_, P_)) / sum(q * a_ for q, a_ in zip(m_, P_)) ** 2  # noqa: E731
check("第6章・図6.3 レーザー（ポアソン分布）は 1、熱の光は 2、1個だけの状態は 0", near(gg(poi), 1, 1e-9) and near(gg(th), 2, 1e-6) and g2([1]) == 0)
rng = np.random.default_rng(55)
Ic = rng.exponential(size=100000)
check("第6章 波の強さのゆらぎだけなら ⟨I²⟩/⟨I⟩² は1より小さくならない（分散 ≥ 0）", (Ic**2).mean() / Ic.mean() ** 2 >= 1 and sp.simplify(sp.Symbol("V", nonnegative=True) + 1 >= 1) == True)  # noqa: E712
ev = {k_: [float(q) for q in re.search(rf"#let ev62-{k_} = \(([^)]*)\)", figs)[1].split(",") if q.strip()] for k_ in ("th", "coh", "ab")}
close = {k_: sum(1 for a_, b in zip(q, q[1:]) if b - a_ < 0.3) for k_, q in ev.items()}
check(f"図6.3 粒の数はほぼ同じ（{[len(q) for q in ev.values()]}）、0.3 より近い組は 熱 {close['th']} > レーザー {close['coh']} > 1つの原子 {close['ab']}", max(map(len, ev.values())) - min(map(len, ev.values())) <= 1 and close["th"] > close["coh"] > close["ab"] == 0)

# ── 図の文字 ─────────────────────────────────────
sizes_ = [float(q) for q in re.findall(r"size: ([\d.]+)pt", figs)]
check("図の文字はすべて 8pt 以上", min(sizes_) >= 8)

print("すべて OK" if ok_all else "NG がある")
raise SystemExit(0 if ok_all else 1)
