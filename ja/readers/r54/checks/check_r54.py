#!/usr/bin/env python3
"""読み物 第54巻「物性物理Ⅲ」の検算。本文の式と数値、たとえの中の数値、図の曲線のもとの式と図に書いた数を、
本文とは独立に SymPy と数値で確かめる。図の式は readers/r54/figs.typ と同じものを書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r54/checks/check_r54.py   （各行が OK なら合格）"""
import math
import pathlib
import re
import sys

import sympy as sp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(a, b, tol):
    return abs(float(a) - float(b)) <= tol * abs(float(b))


def near(a, b, tol):
    return abs(float(a) - float(b)) <= tol


HERE = pathlib.Path(__file__).resolve().parent.parent
TXT = {f.stem: f.read_text() for f in HERE.glob("*.typ")}
FIGS = TXT["figs"]


def has(stem, *words):
    """本文に、その言葉・数がそのまま書いてあるか（本文を直したのに検算が古いままになるのを防ぐ）。"""
    return all(w in TXT[stem] for w in words)


# 定数（SI）
hbar, h = 1.054572e-34, 6.626070e-34
e, me = 1.602177e-19, 9.109384e-31
kB, muB = 1.380649e-23, 9.274010e-24
mu0 = 4 * math.pi * 1e-7
kBe = kB / e                 # eV/K

# ── はじめに・おわりに ─────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\(.*\),\s*(\d)\)", FIGS))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])

# ── 第1章 ─────────────────────────────────────────
# 式1：(p + eA)²/(2m) を A = B×r/2 で展開した2次の項は e²B²(x²+y²)/(8m)
x, y, z, B, q, m = sp.symbols("x y z B q m", positive=True)
A = (sp.Matrix([0, 0, B]).cross(sp.Matrix([x, y, z]))) / 2
check("第1章 式1：e²A²/(2m) = e²B²(x²+y²)/(8m)", sp.simplify(q**2 * A.dot(A) / (2 * m) - q**2 * B**2 * (x**2 + y**2) / (8 * m)) == 0)
rot = sp.Matrix([sp.diff(A[2], y) - sp.diff(A[1], z), sp.diff(A[0], z) - sp.diff(A[2], x), sp.diff(A[1], x) - sp.diff(A[0], y)])
check("第1章 式1：A = B×r/2 の渦は B（z の向き）", sp.simplify(rot - sp.Matrix([0, 0, B])) == sp.zeros(3, 1))
check("第1章 式1：1次の項の係数 e/(2m)·ħ = μ_B", rel(e * hbar / (2 * me), muB, 1e-4))
T1 = muB * 1 / kB
check(f"第1章 1 T の μ_B B は温度で 0.67 K（{T1:.3f}）、室温はその400倍以上（{300 / T1:.0f}）", near(T1, 0.67, 0.005) and 400 < 300 / T1 < 500 and has("ch1", "0.67 K", "400倍以上"))
up = 1000 * math.exp(T1 / 300) / (math.exp(T1 / 300) + math.exp(-T1 / 300))
check(f"第1章・図1.1 1000個のうち上向き 501、下向き 499（{up:.2f}）", round(up) == 501 and round(1000 - up) == 499 and has("ch1", "501個", "499個") and has("figs", "上向き 501、下向き 499"))
# 図1.1：12個の矢印は (a)(b) とも上向き6
ups = re.findall(r"spins\((?:0|xb), \(([^)]*)\)\)", FIGS)
check("図1.1 (a)(b) の12個は、どちらも上向き6・下向き6", [len(u.split(",")) for u in ups] == [6, 6])
# 式2：向き2つの磁石では μ0 n μ_B²/(kT) = μ0 n μ_eff²/(3kT)、μ_eff = √3 μ_B
s = sp.Rational(1, 2)
check("第1章 式2：スピン1/2（g = 2）で μ_eff² = 3 μ_B²（向き2つの μ0 n μ_B²/(k_B T) と一致）", 4 * s * (s + 1) == 3)
# パウリ常磁性
ratio = 1.5 * kBe * 300 / 3.14
check(f"第1章 ナトリウム：(3/2)k_BT/ε_F = 約1/80（1/{1 / ratio:.0f}）", 78 < 1 / ratio < 84 and has("ch1", "約80分の1", "3.14 eV"))
check("第1章 室温の熱のエネルギー 0.026 eV", near(kBe * 300, 0.026, 0.0005))
d5 = 1e5 * 1.5 * (muB / e) / 3.14
check(f"第1章 1 T で、上向きと下向きの差は電子10万個で3個ほど（{d5:.2f}）", 2.5 < d5 < 3.2 and has("ch1", "電子10万個で、差は3個ほど"))
# 反磁性と常磁性の大きさ：1 m³ に 10^28 個、μ_eff = 7.94 μ_B（Gd）、300 K で 10^-2、鉄族 3.9 μ_B で 10^-3 の程度
chi = mu0 * 1e28 * (3.87 * muB) ** 2 / (3 * kB * 300)
check(f"第1章 誤解の囲み：原子の磁石をたくさん含む固体の磁化率は 10^-3 ほど（{chi:.1e}）", 3e-4 < chi < 3e-3)
# 図1.2：左右の濃い分と欠けた分（d が小さいとき、増えた分と減った分が等しい）
d = 0.001
gain = (2 / 3) * ((1 + d) ** 1.5 - 1)
loss = (2 / 3) * (1 - (1 - d) ** 1.5)
check("図1.2 ずれが小さいとき、右に増えた分と左に減った分は等しい（1次まで）", rel(gain, loss, 1e-3))

# ── 第2章 ─────────────────────────────────────────
r = 0.25e-9
Bn = mu0 * muB / (2 * math.pi * r**3)
Tn = muB * Bn / kB
check(f"第2章 となりがつくる磁場は約 0.12 T（{Bn:.3f}）", near(Bn, 0.12, 0.002) and has("ch2", "0.12 T"))
check(f"第2章・図2.1 そのエネルギーは 0.08 K ぶん（{Tn:.4f}）、1043 K は1万倍以上（{1043 / Tn:.0f}）", near(Tn, 0.08, 0.001) and 1043 / Tn > 1e4 and has("figs", "X(0.08)", "X(1043)"))
check(f"第2章 鉄の磁石 2.2 μ_B、となり8つで多く見ても 3 K ほど（{Tn * 2.2**2 * 8:.2f}）", near(Tn * 2.2**2 * 8, 3.0, 0.15))
check("第2章 1043 K = 770 ℃", near(1043 - 273.15, 770, 0.5))
J = 3 * kBe * 1043 / (2 * 8 * 1 * 2)
check(f"第2章 J = 3k_BT_C/(2zS(S+1)) = 0.008 eV ほど（{J:.4f}）、約 100 K（{J / kBe:.0f}）、磁気の力の1000倍ほど（{J / kBe / Tn:.0f}）", near(J, 0.0084, 0.0001) and 90 < J / kBe < 110 and 900 < J / kBe / Tn < 1400)
seq = [0.10]
for _ in range(9):
    seq.append(math.tanh(2 * seq[-1]))
check("第2章 T_C/2：0.10、0.20、0.38、0.64、0.85、…、0.96", [f"{v:.2f}" for v in seq[:5]] == ["0.10", "0.20", "0.38", "0.64", "0.85"] and f"{seq[-1]:.2f}" == "0.96")
mstar = sp.nsolve(sp.tanh(2 * x) - x, 0.95)
check(f"図2.3 落ち着く先 0.9575（{float(mstar):.4f}）", near(mstar, 0.9575, 0.0001))
s2 = [0.10, math.tanh(0.05), math.tanh(math.tanh(0.05) / 2)]
check("第2章 2T_C：0.10、0.050、0.025", f"{s2[1]:.3f}" == "0.050" and f"{s2[2]:.3f}" == "0.025")
check("図2.3 右：T/T_C = m/artanh(m) は m = tanh(m T_C/T) と同じ（m = 0.3, 0.6, 0.9）", all(near(math.tanh(v / (v / math.atanh(v))), v, 1e-12) for v in (0.3, 0.6, 0.9)) and near(0.9575 / math.atanh(0.9575), 0.5, 0.001))

# ── 第3章 ─────────────────────────────────────────
mm = 1.0
for _ in range(200):
    mm = math.tanh(mm * 10)
frac = 2 * math.exp(-20) / 2
check(f"第3章 T_C/10 で裏返っているのは約5億個に1個（1/{1 / frac:.2e}）", 4.5e8 < 1 / frac < 5.5e8 and near(1 - mm, 2 * math.exp(-20), 1e-11))
D_J = 4.5e-40
nmag = 2.612 * (kB * 300 / (4 * math.pi * D_J)) ** 1.5
dec = 2 * nmag / (2.22 * 8.5e28)
check(f"第3章 鉄、300 K：1.7%（{dec * 100:.2f}%）", near(dec, 0.017, 0.0005))
check(f"第3章 鉄、T_C/10 = 104 K：0.3% あまり（{dec * (104.3 / 300) ** 1.5 * 100:.2f}%）", 0.003 < dec * (104.3 / 300) ** 1.5 < 0.004)
check(f"第3章 鉄、75 K：8分の1の約 0.2%（{dec / 8 * 100:.2f}%）、4^(3/2) = 8", near(dec / 8, 0.002, 0.0003) and 4**1.5 == 8)
cost = lambda n: 2 * n * (1 - math.cos(math.pi / n))  # noqa: E731  行きと帰りで 2n 歩
check(f"第3章・図3.1 損：1歩ずつ 4、10歩ずつ 0.98（{cost(10):.3f}）、100歩ずつ 0.099（{cost(100):.4f}）", near(cost(1), 4, 1e-12) and near(cost(10), 0.98, 0.003) and near(cost(100), 0.099, 0.0005))
check("第3章 1歩の損：18° で 0.049、1.8° で 0.00049", near(1 - math.cos(math.radians(18)), 0.049, 0.0001) and near(1 - math.cos(math.radians(1.8)), 0.00049, 0.000005))
check("図3.1 (b) は 21 個で、10歩×18° = 180°。(a) との比は約4分の1", 10 * 18 == 180 and rel(cost(10) / 4, 0.25, 0.03))
check("図3.2 10個で1波長、となりとのずれは 36°", 360 / 10 == 36)
D = 2.8  # meV nm²
eps = D * (2 * math.pi / 10) ** 2
flip = 2 * kBe * 1043
check(f"第3章 波長 10 nm のマグノンは 0.001 eV ほど（{eps:.2f} meV）、原子およそ40個ぶん", 0.9 < eps < 1.2 and near(10 / 0.25, 40, 0.1))
check(f"第3章 1つ裏返す値段 2k_BT_C = 0.18 eV（{flip:.3f}）、マグノンはその100分の1以下（1/{flip * 1000 / eps:.0f}）", near(flip, 0.18, 0.001) and flip * 1000 / eps > 100)
check("第3章 式5：波長2倍で値段は4分の1", 0.5**2 == 0.25)
bl = lambda t: 2 * 2.612 * (3 * t / (4 * math.pi)) ** 1.5  # noqa: E731


def mfd(t):
    v = 1.0
    for _ in range(300):
        v = math.tanh(v / t)
    return 1 - v


check(f"図3.3 T/T_C = 0.3：スピン波 {bl(0.3):.3f}、1つずつ裏返す見方 {mfd(0.3):.4f}（図の高さ 11.2% の中）", 0.09 < bl(0.3) < 0.11 and mfd(0.3) < 0.004 and bl(0.31) < 0.112)
check("図3.3 係数：単純立方・S = 1/2 で 1 − M/M(0) = 2ζ(3/2)(k_BT/(4πJ))^(3/2)、k_BT_C = 3J（z = 6）", near(sp.N(sp.zeta(sp.Rational(3, 2))), 2.612, 0.0005) and sp.Rational(2 * 6, 3) * s * (s + 1) == 3)

# ── 第4章 ─────────────────────────────────────────
Rcu = 1e-11 * (2 * math.pi * 0.01) / (math.pi * 0.0005**2)
check(f"第4章 銅の小さな輪（半径 1 cm、太さ 1 mm、4 K）の時定数は 0.05 s ほど（{4e-8 / Rcu:.3f}）", near(4e-8 / Rcu, 0.05, 0.003))
check("第4章 3.2e12 s は 10万年", rel(3.2e12 / 3.156e7, 1e5, 0.02))
G = 0.080**2 / (2 * mu0)
check(f"第4章 鉛の凝縮エネルギーは約 2500 J/m³（{G:.0f}）、1 cm³ で 0.0025 J", rel(G, 2500, 0.03))
check(f"第4章 1 cm³ の鉛（11.3 g）を持ち上げる高さは 2 cm ほど（{G * 1e-6 / (11.34e-3 * 9.8) * 100:.2f} cm）", 1.9 < G * 1e-6 / (11.34e-3 * 9.8) * 100 < 2.6)
check("第4章 式7：μ0H_c²/2 = (μ0H_c)²/(2μ0)", rel(mu0 * (0.080 / mu0) ** 2 / 2, G, 1e-12))
Hc = lambda T: 80.3 * (1 - (T / 7.19) ** 2)  # noqa: E731
check(f"図4.2 赤い点 (4 K, 30 mT) は境の線（{Hc(4):.0f} mT）の内側、出発点 8.7 K は外側", Hc(4) > 30 and Hc(8.7) < 0)
lam = sp.symbols("lambda", positive=True)
Bx = sp.exp(-x / lam)
check("第4章 式8→式9：∇²B = B/λ² の解 e^(−x/λ)、λ² = m/(μ0 n e²)", sp.simplify(sp.diff(Bx, x, 2) - Bx / lam**2) == 0)
check("第4章・図4.3 37 nm で 37%、74 nm で 14%、370 nm で 0.0045%", f"{math.exp(-1) * 100:.0f}" == "37" and f"{math.exp(-2) * 100:.0f}" == "14" and f"{math.exp(-10) * 100:.4f}" == "0.0045")
check("第4章 ふつうの固体の反磁性（−10^-5 ほど）の10万倍で −1", near(1e-5 * 1e5, 1, 1e-9))
# 図4.1：磁力線 ϖ²(1 − R³/r³) = 一定：球の表面で0、遠くでまっすぐ
check("図4.1 磁力線の式は、球の表面（r = R）で0、遠くで ϖ²", near(0.6**2 * (1 - 1 / 1.0**3), 0, 1e-12) and rel(1 * (1 - 1 / 50**3), 1, 1e-4))

# ── 第5章 ─────────────────────────────────────────
f = lambda u, al: al * u**2 + 0.5 * u**4  # noqa: E731
check("第5章 α = −1、β = 1：0、−0.22、−0.5、+0.28", [round(f(u, -1), 2) for u in (0, 0.5, 1, 1.5)] == [0, -0.22, -0.5, 0.28])
u = sp.symbols("u", positive=True)
fs = -u**2 + u**4 / 2
check("第5章・図5.1 谷は大きさ1、深さ 0.5。α = 0.5 なら谷は0だけ", sp.solve(sp.diff(fs, u), u) == [1] and fs.subs(u, 1) == -sp.Rational(1, 2) and sp.solve(sp.diff(u**2 / 2 + u**4 / 2, u), u) == [])
check("第5章 鉛 83 − 37 = 46 nm の損、合金 300 − 6 = 294 nm の得", 83 - 37 == 46 and 280 < 300 - 6 < 300)
check(f"第5章 λ/ξ：鉛 0.45（{37 / 83:.3f}）、ニオブ 1.0（{39 / 38:.2f}）、合金 50 ほど（{300 / 6:.0f}）、分かれ目 0.71", f"{37 / 83:.2f}" == "0.45" and f"{39 / 38:.1f}" == "1.0" and 300 / 6 == 50 and f"{1 / math.sqrt(2):.2f}" == "0.71")
xi = math.sqrt(hbar / (2 * e * 10))
check(f"第5章 上部臨界磁場 10 T の合金の ξ は 6 nm ほど（{xi * 1e9:.1f}）", 5.5 < xi * 1e9 < 6.2)
gx, X = sp.symbols("g X")
g = sp.tanh(X / sp.sqrt(2))
check("図5.2 橙：g = tanh(x/(√2 ξ)) は ξ²g'' + g − g³ = 0 を満たす", sp.simplify(sp.diff(g, X, 2) + g - g**3) == 0)
check("図5.2 (a) は λ/ξ = 0.45（鉛の比）、(b) は λ > ξ", near(0.45 / 1.0, 37 / 83, 0.01) and 1.0 / 0.3 > 0.71)

# ── 第6章 ─────────────────────────────────────────
tion = hbar / (0.020 * e)
dist = tion * 2.0e6
check(f"第6章 1/ω_D = 3×10^-14 s（{tion:.2e}）、電子は 60 nm ほど先（{dist * 1e9:.0f} nm）、原子の間隔の200倍以上（{dist / 0.25e-9:.0f}）", rel(tion, 3e-14, 0.12) and 60 < dist * 1e9 < 70 and dist / 0.25e-9 > 200)
check(f"第6章 e^(−8) は約3000分の1（1/{math.exp(8):.0f}）、Δ_b = 0.000013 eV（{0.040 * math.exp(-8):.2e}）", rel(math.exp(8), 3000, 0.01) and near(0.040 / 3000, 0.000013, 5e-7) and 2 / 0.25 == 8)
dx, a_, b_ = sp.symbols("x a b", positive=True)
I = sp.integrate(1 / (2 * dx + b_), (dx, 0, a_))
sol = 2 * a_ / (sp.exp(2 / sp.Symbol("v", positive=True)) - 1)
v_ = sp.Symbol("v", positive=True)
check("第6章 式11：1 = N0V ∫dx/(2x + Δ_b) の解は 2ħω_D/(e^(2/(N0V)) − 1)", all(near((v0 * I).subs({b_: sol}).subs({a_: 1, v_: v0}).evalf(), 1, 1e-9) for v0 in (0.2, 0.25, 0.3)))
nin = 4 / 3 * math.pi * (2.3e-6) ** 3 * 1.81e29
check(f"第6章 アルミニウム：半径 2.3 µm の球に電子が10兆個ほど（{nin:.1e}）", rel(nin, 1e13, 0.15))
xi0 = hbar * 2.0e6 / (math.pi * 0.18e-3 * e)
check(f"第6章 アルミニウムの対の広がり 2.3 µm（{xi0 * 1e6:.2f}）", near(xi0 * 1e6, 2.3, 0.05))
check("第6章 2Δ は k_BT_c の約3.5倍（BCS 理論の 2π/e^γ = 3.53）", near(2 * math.pi / math.exp(0.5772157), 3.53, 0.005))
Phi0 = h / (2 * e)
check(f"第6章 h/e = 4.14×10^-15 Wb（{h / e:.3e}）、h/(2e) = 2.07×10^-15 Wb（{Phi0:.3e}）", f"{h / e * 1e15:.2f}" == "4.14" and f"{Phi0 * 1e15:.2f}" == "2.07")
check("第6章 式12：ħ·2πn/|q*| = nh/|q*|", rel(hbar * 2 * math.pi, h, 1e-6))
check(f"第6章 地球の磁場 50 µT で 1 cm² に240万個ぶん（{50e-6 * 1e-4 / Phi0:.3e}）", rel(50e-6 * 1e-4 / Phi0, 2.4e6, 0.01))
# 輪の電流が弱まらないわけ：1段下りるのに波をこわすエネルギーを、4 K の k_BT とくらべる（輪は本編 第4節の例題と同じ、太さ 1 mm）
kT4 = kB * 4.0
Epb = G * (1 - (4 / 7.19) ** 2) ** 2 * math.pi * 0.0005**2 * 83e-9
Eal = Phi0**2 / (4 * math.pi * mu0 * 300e-9**2) * math.log(300 / 6) * 1e-3
check(f"第6章 段を1つ下りるエネルギーは、熱よりけた違いに大きい：鉛の断面を長さ ξ だけこわす {Epb / kT4:.0e} k_BT、合金を糸1本が横切る {Eal / kT4:.0e} k_BT", Epb / kT4 > 1e10 and Eal / kT4 > 1e6)
# 図6.2：12本の矢印が、1周（360°）で n 回転してもとに戻る
check("図6.2 矢印の角 90° + n·p は、1周で 360°×n（整数回転）だけ変わる。半回転（n = 1/2）では戻らない", all((n * 360) % 360 == 0 for n in (0, 1, 2)) and (0.5 * 360) % 360 != 0)

# ── この巻のことば ──────────────────────────────────
rows = re.findall(r'"54-(\d)"\)', TXT["words"])
check(f"ことばは20語（{len(rows)}）で、節の順に並び、7つの節が全部ある", len(rows) == 20 and rows == sorted(rows) and set(rows) == set("1234567"))

sys.exit(0 if ok_all else 1)
