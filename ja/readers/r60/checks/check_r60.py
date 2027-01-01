#!/usr/bin/env python3
"""読み物 第60巻「プラズマ物理」の検算。本文の式と数値、たとえの中の数、図の曲線のもとの式と図に書いた数を、
本文とは独立に SymPy と数値で確かめる。図の式は readers/r60/figs.typ と同じものを書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r60/checks/check_r60.py   （各行が OK なら合格）"""
import cmath
import math
import pathlib
import re
import sys

import sympy as sp

ok_all = True
HERE = pathlib.Path(__file__).resolve().parent.parent
FIG = (HERE / "figs.typ").read_text()
TXT = {f.stem: f.read_text() for f in HERE.glob("*.typ")}


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(a, b, tol=0.02):
    return abs(a - b) <= tol * abs(b)


def zero(x):
    return sp.simplify(sp.expand(x)) == 0


# 定数（本編 第60巻の地図の値）
e, me, mp = 1.602e-19, 9.109e-31, 1.673e-27
eps0, mu0 = 8.854e-12, 4 * math.pi * 1e-7
kB, c = 1.381e-23, 2.998e8
pi = math.pi
lamD = lambda n, T: math.sqrt(eps0 * kB * T / (n * e * e))
wp = lambda n: math.sqrt(n * e * e / (eps0 * me))
fp = lambda n: wp(n) / (2 * pi)

# ── 見取り図 ─────────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\(.*?\), (\d)\)\n", FIG))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"図0.2 章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])

# ── 第1章 ─────────────────────────────────────────
n0, T0 = 1e12, 1000.0
L0 = lamD(n0, T0)
check(f"第1章 電離層の λ_D = {L0*1e3:.2f} mm（2.2 mm）", rel(L0, 2.2e-3, 0.02))
check("第1章 真空にくらべて：λ_D で 37%、3λ_D（6.6 mm）で 5%", rel(math.exp(-1), 0.37, 0.01) and rel(math.exp(-3), 0.05, 0.01) and rel(3 * 2.2, 6.6, 1e-9))
scr = lambda x: (1 + x) * math.exp(-x)      # 真空のときとくらべた電場。−dφ/dr の比で、本編 確認問題1.2 の Q内/Q と同じ
check(f"第1章 電場は、6.6 mm で {scr(6.6e-3/L0)*100:.1f}%（20%）、2.2 cm で 1/{1/scr(2.2e-2/L0):.0f}（約2000分の1）", rel(scr(6.6e-3 / L0), 0.20, 0.03) and rel(1 / scr(2.2e-2 / L0), 2000, 0.1))
# 1次まで書いたポアソン方程式の解
r, lam, Q, ep = sp.symbols("r lambda Q epsilon_0", positive=True)
phi = Q / (4 * sp.pi * ep * r) * sp.exp(-r / lam)
check("第1章 式1 は ∇²φ = φ/λ_D² を満たす（球対称）", zero(sp.diff(r**2 * sp.diff(phi, r), r) / r**2 - phi / lam**2))
x_s = sp.symbols("x", positive=True)
check("第1章 電場の比は (1 + x)e^(−x)（x = r/λ_D）", zero(sp.diff(sp.exp(-x_s) / x_s, x_s) / sp.diff(1 / x_s, x_s) - (1 + x_s) * sp.exp(-x_s)))
check("第1章 雲の電荷の合計は −Q（ρ = −ε0 φ/λ_D²）", zero(sp.integrate(-ep * phi / lam**2 * 4 * sp.pi * r**2, (r, 0, sp.oo)) + Q))
check("第1章 φ は λ_D 進むごとに e^(−1) 倍が上から重なる", zero(sp.simplify((phi.subs(r, r + lam) * (r + lam)) / (phi * r)) - sp.exp(-1)))
check("第1章 イオンは電子の1800倍以上重い（1836）", mp / me > 1800)
check("第1章 蛍光灯：1.0e17 m⁻³ は 1 cm³ に1000億個", rel(1e17 * 1e-6, 1e11, 1e-9))
Tl = 2.0 * e / kB
Ll = lamD(1e17, Tl)
check(f"第1章 蛍光灯：k_BT = 2.0 eV は {Tl:.0f} K（2万度ほど）、λ_D = {Ll*1e3:.3f} mm（0.03 mm）", 2.0e4 < Tl < 2.4e4 and round(Ll * 1e3, 2) == 0.03)
check(f"第1章 管の太さ 2.5 cm は λ_D の {0.025/Ll:.0f} 倍（750倍ほど）", rel(0.025 / Ll, 750, 0.02))
check(f"第1章 蛍光灯の 0.3 mm（{3e-4/Ll:.1f} λ_D）では、電場は {scr(3e-4/Ll)*100:.2f}% まで弱まる", scr(3e-4 / Ll) < 0.002)
ND = 4 / 3 * pi * n0 * L0**3
check(f"第1章 半径 2.2 mm の球の中の電子 {ND:.3g} 個（約4万個）", rel(ND, 4e4, 0.12))
check("第1章 温度が高いほど λ_D は長く、濃いほど短い", lamD(n0, 2 * T0) > L0 > lamD(2 * n0, T0))
Ef = lambda xi: e * n0 * xi / eps0
check(f"第1章 1 mm ずらすと {Ef(1e-3):.1f} V/m（18）、2 mm で {Ef(2e-3):.1f} V/m（36）", rel(Ef(1e-3), 18, 0.01) and rel(Ef(2e-3), 36, 0.01))
xi = sp.Function("xi")
t, w = sp.symbols("t omega", positive=True)
check("第1章 式2 の解 cos ωt の ω² = n0e²/(ε0 me)", zero(sp.diff(sp.cos(w * t), t, 2) + w**2 * sp.cos(w * t)))
check(f"第1章 電離層の f_p = {fp(n0)/1e6:.2f} MHz（1秒に約900万回）", rel(fp(n0), 9.0e6, 0.01))
check("第1章 濃さ4倍で λ_D は半分、ω_p は2倍", rel(lamD(4 * n0, T0) / L0, 0.5, 1e-9) and rel(wp(4 * n0) / wp(n0), 2, 1e-9))
vt = math.sqrt(kB * T0 / me)
check(f"第1章 λ_D ω_p = √(k_BT/m_e) = {vt/1e3:.0f} km/s（120 km/s ほど）", rel(L0 * wp(n0), vt, 1e-6) and rel(vt, 1.2e5, 0.03))
check(f"第1章 揺れ1回 {1/fp(n0)*1e6:.3f} μs（0.11）、その 1/(2π) は {1/wp(n0)*1e6:.4f} μs（0.018）", rel(1 / fp(n0) * 1e6, 0.11, 0.02) and rel(1 / wp(n0) * 1e6, 0.018, 0.02))
check(f"第1章 毎秒 120 km × 0.018 μs = {1.2e5*0.018e-6*1e3:.2f} mm（約 2.2 mm）", round(1.2e5 * 0.018e-6 * 1e3, 1) == 2.2)
check("第1章 1/(2π) は6分の1ほど", rel(1 / (2 * pi), 1 / 6, 0.05))
check("図1.1 点の濃さ 1 + 3e^(−x)/x は、玉に近いほど大きく、遠くで1", all(1 + 3 * math.exp(-a) / a > 1 + 3 * math.exp(-b) / b for a, b in ((0.3, 1), (1, 2), (2, 3))) and rel(1 + 3 * math.exp(-4) / 4, 1, 0.02))
check("図1.2 1/x と e^(−x)/x の比は x = 1 で 37%、x = 3 で 5%", rel(math.exp(-1) / 1 / (1 / 1), 0.37, 0.01) and rel((math.exp(-3) / 3) / (1 / 3), 0.05, 0.01))

# ── 第2章 ─────────────────────────────────────────
check("第2章 電子の電流（E = sin ωt を積み重ねたもの）と、電場の変わる割合は逆符号で、比は (ω_p/ω)²",
      zero(sp.integrate(sp.sin(w * t), t) * w**2 + sp.diff(sp.sin(w * t), t)))
R = lambda f: (9.0 / f) ** 2
check("第2章・図2.1 じゃまする分 18 MHz で 1/4、9 MHz で 1、4.5 MHz で 4。差し引き 3/4、0、−3", (R(18), R(9), R(4.5)) == (0.25, 1, 4) and (1 - R(18), 1 - R(9), 1 - R(4.5)) == (0.75, 0, -3))
W, Wp, K, C = sp.symbols("W W_p K C", positive=True)
check("第2章 式4 は c²k² = ω²(1 − ω_p²/ω²) と同じ", zero((W**2 * (1 - Wp**2 / W**2)) - (W**2 - Wp**2)))
dl = c / (2 * pi * math.sqrt(9.0e6**2 - 6.0e6**2))
check(f"第2章 f_p = 9 MHz に 6 MHz を当てると、弱まる深さ {dl:.1f} m（約 7 m）", rel(dl, 7.0, 0.02))
# 横の波数 (ω/c) sinθ は残るので、上へ進む分が0になるのは ω² = ω_p² + ω² sin²θ のところ
check("第2章 ななめに当てると：境目は f cosθ = f_p なので、9 MHz より高くてもはね返る（60° では上へ進む分が半分で、18 MHz まで）",
      rel(math.cos(pi / 3), 0.5, 1e-9) and rel(9 / math.cos(pi / 3), 18, 1e-9) and rel(18**2, 9**2 + (18 * math.sin(pi / 3)) ** 2, 1e-9))
check(f"第2章 1 GHz では (9/1000)² = {R(1000):.1e}（約1万分の1）", 0.7e-4 < R(1000) < 1.1e-4)
vph, vgr = 1 / math.sqrt(0.75), math.sqrt(0.75)
check(f"第2章 18 MHz：山 {vph:.3f}c（1.15）、かたまり {vgr:.3f}c（0.87）、かけると 1", rel(vph, 1.15, 0.005) and rel(vgr, 0.87, 0.005) and rel(vph * vgr, 1, 1e-12))
kk = sp.sqrt(W**2 - Wp**2) / C
check("第2章 群速度 dω/dk = c√(1 − ω_p²/ω²)", zero(sp.simplify(1 / sp.diff(kk, W) - C * sp.sqrt(W**2 - Wp**2) / W)))
coef = e * e / (8 * pi**2 * eps0 * me * c)
dt = coef * 1.5e24 * (1 / 4e8**2 - 1 / 8e8**2)
check(f"第2章 パルサー：1.5e24 m⁻² で 400 MHz は 800 MHz より {dt:.3f} s 遅れる（0.94）", rel(dt, 0.94, 0.01))
check("第2章 人工衛星（10億回以上）は短波（3〜30 MHz）より速い", 1e9 > 30e6)
# 図2.3：ω = 2、k = √3（ω_p = c = 1）。山は t だけ進んでも、いつも cos = 1 のところ
k3 = math.sqrt(3)
check("図2.3 黒い点は山の上（cos の中が 0）で、x0 + v_p t", all(abs(math.cos(k3 * (2 / k3 * tt) - 2 * tt) - 1) < 1e-12 for tt in (0, 7, 14)) and rel(2**2, 1 + k3**2, 1e-12))
check("図2.3 3回めでも、山はかたまりの中（中心から 3.4 の1.2倍以内）", (2 / k3 - k3 / 2) * 14 < 3.4 * 1.2)

# ── 第3章 ─────────────────────────────────────────
rad = lambda m: math.sqrt(2 * m * 1e3 * e) / (e * 1.0)
check(f"第3章 1 T、1 keV の半径：陽子 {rad(mp)*1e3:.2f} mm（4.6）、電子 {rad(me)*1e3:.3f} mm（0.11）", rel(rad(mp), 4.6e-3, 0.01) and rel(rad(me), 0.11e-3, 0.04))
check(f"第3章 1 keV は {1e3*e/kB:.2e} K（1000万度ほど）", rel(1e3 * e / kB, 1.0e7, 0.2))
check("第3章 E/B = 1000/0.10 = 1.0e4 m/s（毎秒 10 km）", rel(1000 / 0.10, 1.0e4, 1e-9))
E, B, q, m = sp.symbols("E B q m", positive=True)
for name, qq in (("イオン", q), ("電子", -q)):
    wc = qq * B / m      # 符号つき
    vE = E / B
    x = vE * (t - sp.sin(wc * t) / wc)
    y = vE / wc * (1 - sp.cos(wc * t))
    check(f"図3.2 {name}：x = v(t − sin ωt/ω)、y = (v/ω)(1 − cos ωt) は運動方程式を満たし、静止から出て、右へ v = E/B で流れる",
          zero(m * sp.diff(x, t, 2) - qq * sp.diff(y, t) * B) and zero(m * sp.diff(y, t, 2) - qq * (E - sp.diff(x, t) * B))
          and sp.diff(x, t).subs(t, 0) == 0 and sp.diff(y, t).subs(t, 0) == 0)
wc_ = q * B / m
check("第3章 速さ E/B で動きながら見ると、円（速さはいつも E/B のまま）", zero((E / B * (1 - sp.cos(wc_ * t)) - E / B) ** 2 + (E / B * sp.sin(wc_ * t)) ** 2 - (E / B) ** 2))
Ev, Bv = sp.Matrix([0, E, 0]), sp.Matrix([0, 0, B])
check("図3.2 E（上）× B（手前）は右向きで、大きさ E/B", Ev.cross(Bv) / B**2 == sp.Matrix([E / B, 0, 0]))
F = sp.symbols("F", positive=True)
vF = lambda qq: sp.Matrix([0, F, 0]).cross(Bv) / (qq * B**2)
check("第3章 電荷によらない力では、イオンと電子は逆向き", vF(q) == -vF(-q))
W0 = 8.0
split = lambda b, W0=8.0, wp0=4.0: (wp0 * b, W0 - wp0 * b)
check("第3章・図3.3 合計 8 keV、45°：1倍で (4, 4)、1.5倍で (6, 2)、2倍で (8, 0)", [split(b) for b in (1, 1.5, 2)] == [(4, 4), (6, 2), (8, 0)] and rel(math.sin(pi / 4) ** 2, 0.5, 1e-12))
check("第3章 30° では回る分が合計の4分の1（2 keV）、引き返すには4倍の磁場", rel(8 * math.sin(pi / 6) ** 2, 2, 1e-12) and rel(1 / math.sin(pi / 6) ** 2, 4, 1e-12))
check(f"第3章・図3.4 逃げる割合 1 − cos30° = {1-math.cos(pi/6):.3f}（13%）、残り 87%", round((1 - math.cos(pi / 6)) * 100) == 13 and round(math.cos(pi / 6) * 100) == 87)
check("図3.4 15° の粒子は逃げ、45° の粒子は引き返す（両端 4倍）", math.sin(math.radians(15)) ** 2 < 0.25 < math.sin(math.radians(45)) ** 2)
check("図3.3 B = B0(1 + 3u²) は端で4倍、u = 1/√3 で2倍、u = √(1/6) で1.5倍", rel(1 + 3, 4, 1e-12) and rel(1 + 3 / 3, 2, 1e-12) and rel(1 + 3 * 0.5 / 3, 1.5, 1e-12))
# μ の保存を、本当の道すじで確かめる（しぼられた磁場 B_z = B0(1 + 3z²/L²)、B_r = −(r/2)B_z'。45° で出発）
def mirror():
    L, B0 = 400.0, 1.0           # 円の半径（約 0.7）よりずっと長い
    bz = lambda z: B0 * (1 + 3 * (z / L) ** 2)
    dbz = lambda z: B0 * 6 * z / L**2
    def acc(p, v):
        bx, by, b = -p[0] / 2 * dbz(p[2]), -p[1] / 2 * dbz(p[2]), bz(p[2])
        return (v[1] * b - v[2] * by, v[2] * bx - v[0] * b, v[0] * by - v[1] * bx)
    s = math.sqrt(0.5)
    p, v = [0.0, s, 0.0], [s, 0.0, s]     # q = m = 1。円の中心が軸の上
    h, zmax, mu = 0.05, 0.0, []
    for i in range(40000):
        def f(p, v):
            return v, acc(p, v)
        k1 = f(p, v)
        k2 = f([p[j] + h / 2 * k1[0][j] for j in range(3)], [v[j] + h / 2 * k1[1][j] for j in range(3)])
        k3_ = f([p[j] + h / 2 * k2[0][j] for j in range(3)], [v[j] + h / 2 * k2[1][j] for j in range(3)])
        k4 = f([p[j] + h * k3_[0][j] for j in range(3)], [v[j] + h * k3_[1][j] for j in range(3)])
        p = [p[j] + h / 6 * (k1[0][j] + 2 * k2[0][j] + 2 * k3_[0][j] + k4[0][j]) for j in range(3)]
        v = [v[j] + h / 6 * (k1[1][j] + 2 * k2[1][j] + 2 * k3_[1][j] + k4[1][j]) for j in range(3)]
        zmax = max(zmax, p[2])
        mu.append((v[0] ** 2 + v[1] ** 2) / 2 / bz(p[2]))
        if v[2] < -0.3:
            break
    return bz(zmax), min(mu) / 0.25, max(mu) / 0.25, math.sqrt(sum(a * a for a in v))
bt, mu1, mu2, sp_end = mirror()
check(f"第3章 道すじを数値で追うと、45° の粒子は磁場が {bt:.3f} 倍のところで引き返し、μ は {mu1:.3f}〜{mu2:.3f} 倍、速さは {sp_end:.5f} 倍", rel(bt, 2, 0.02) and mu1 > 0.97 and mu2 < 1.03 and rel(sp_end, 1, 1e-4))

# ── 第4章 ─────────────────────────────────────────
Rm = lambda s, U, L: mu0 * s * U * L
check(f"第4章 磁気レイノルズ数：コロナ {Rm(1e6,1e4,1e7):.2e}（およそ1000億）、液体の金属 {Rm(1e7,1,1):.1f}（10 を少しこえる）", 1e11 <= Rm(1e6, 1e4, 1e7) < 1.5e11 and 10 < Rm(1e7, 1, 1) < 15)
check("第4章 長さ2倍（体積同じ）で断面積 1/2、磁束が同じなら磁場2倍、エネルギー（B²/2μ0 × 体積）4倍", 1 / 2 * 2 == 1 and 2**2 * 1 == 4)
pB = lambda b: b * b / (2 * mu0)
check(f"第4章 磁気圧：1.0 T で {pB(1)/1.013e5:.2f} 気圧（4）、2.0 T で {pB(2)/1.013e5:.1f} 気圧（16）", rel(pB(1) / 1.013e5, 4, 0.03) and rel(pB(2) / 1.013e5, 16, 0.03))
pg = 2 * 1e15 * kB * 1e6
check(f"第4章 コロナ：磁気圧 {pB(1e-3):.3f} Pa（0.40）、ガスの圧力 {pg:.4f} Pa（約 0.03）、比 {pg/pB(1e-3):.3f}（10分の1より小さい）", rel(pB(1e-3), 0.40, 0.01) and round(pg, 2) == 0.03 and pg / pB(1e-3) < 0.1)
vA = 1e-3 / math.sqrt(mu0 * 1e15 * mp)
check(f"第4章 アルヴェン速度 {vA/1e3:.0f} km/s（690）、10万 km を {1e8/vA:.0f} s（2分半ほど）", rel(vA, 6.9e5, 0.005) and 135 < 1e8 / vA < 155)
check(f"第4章 10万 km は地球の直径（12742 km）の {1e5/12742:.1f} 倍（何個も並ぶ）", 1e5 / 12742 > 5)
b0, rh, mm = sp.symbols("B_0 rho_0 mu_0", positive=True)
check("第4章 √(張力 ÷ 質量) = √((B0²/μ0)/ρ0) = B0/√(μ0ρ0)", zero(sp.sqrt(b0**2 / mm / rh) - b0 / sp.sqrt(mm * rh)))
# J×B の分け方（任意の多項式の場で）
X = sp.symbols("x y z")
A = sp.Matrix([X[1] * X[2] ** 2, X[0] ** 2 * X[2], X[0] * X[1] ** 2 + X[2] * X[0]])
curl = lambda V: sp.Matrix([sp.diff(V[2], X[1]) - sp.diff(V[1], X[2]), sp.diff(V[0], X[2]) - sp.diff(V[2], X[0]), sp.diff(V[1], X[0]) - sp.diff(V[0], X[1])])
Bf = curl(A)
lhs = curl(Bf).cross(Bf)
rhs = sp.Matrix([-sp.diff(Bf.dot(Bf) / 2, X[i]) + sum(Bf[j] * sp.diff(Bf[i], X[j]) for j in range(3)) for i in range(3)])
check("第4章 式8：(∇×B)×B = −∇(B²/2) + (B·∇)B", (lhs - rhs).applyfunc(sp.expand) == sp.zeros(3, 1))
# 図4.1：流れ v(y) = sin(πy/H) で運ばれる磁場は、∂B/∂t = ∇×(v×B) を満たし、磁力線は x = x0 + v(y)t
yy, H = sp.symbols("y H", positive=True)
V = sp.sin(sp.pi * yy / H)
Bx = b0 * t * sp.diff(V, yy)
check("図4.1 曲がった磁力線の傾き B_x/B_y = v'(y)t は、磁場の変わり方の式（∂B_x/∂t = B_y dv/dy）どおり", zero(sp.diff(Bx, t) - b0 * sp.diff(V, yy)) and zero(sp.diff(V * t, yy) - Bx / b0))
z, kz, om, Am = sp.symbols("z k omega_A A", positive=True)
disp = Am * sp.sin(kz * z - om * t)
check("図4.3 右へ進む波のずれ A sin(kz − ωt) の速度は、時刻0で −Aω cos kz", zero(sp.diff(disp, t).subs(t, 0) + Am * om * sp.cos(kz * z)))

# ── 第5章 ─────────────────────────────────────────
check("第5章 走者 1、2、3 m/s：平均 2 m/s、10 s 後に 10、20、30 m。そろった列は 20 m", sum((1, 2, 3)) / 3 == 2 and [v * 10 for v in (1, 2, 3)] == [10, 20, 30] and 2 * 10 == 20)
poly = [(5, 1), (15, 1), (35, 3), (25, 3)]
sq = [(-5, 1), (5, 1), (5, 3), (-5, 3)]
area = lambda P: abs(sum(P[i][0] * P[(i + 1) % 4][1] - P[(i + 1) % 4][0] * P[i][1] for i in range(4))) / 2
check("第5章・図5.2 はじめの四角 (x, v) → (x + 10v, v) が平行四辺形になり、面積はどちらも 20", sorted((x + 10 * v, v) for x, v in sq) == sorted(poly) and area(sq) == area(poly) == 20)
# 混みぐあい一定：力 a(x, v) = E(x) + (磁場は v と直交) で、相空間の流れの発散が 0
vx, vy, vz = sp.symbols("v_x v_y v_z")
Bs = sp.symbols("b_x b_y b_z")
Es = [sp.Function(f"E{i}")(*X) for i in "xyz"]
acc = sp.Matrix(Es) + sp.Matrix([vx, vy, vz]).cross(sp.Matrix(Bs))
check("第5章 電場と磁場の加速度は、速度で微分した発散が 0（面積・体積を変えない）", zero(sum(sp.diff(acc[i], [vx, vy, vz][i]) for i in range(3))))
x_, v_ = sp.symbols("x v")
g = sp.Function("g")
fsol = g(x_ - v_ * t, v_)
check("第5章 式10：場のないとき f = g(x − vt, v) は ∂f/∂t + v ∂f/∂x = 0 を満たす", zero(sp.diff(fsol, t).doit() + v_ * sp.diff(fsol, x_).doit()))

# ── 第6章 ─────────────────────────────────────────
u = 10
ref = lambda v: 2 * u - v      # 波と並んで見て、向きだけ逆になる
check("第6章・図6.1 波の速さ 10：9 の電子は 11 に、11 の電子は 9 に", ref(9) == 11 and ref(11) == 9)
check("第6章 もらう量も、わたす量も (11² − 9²)/2 = 20", (11**2 - 9**2) / 2 == 20)
check("第6章 100 × 20 − 90 × 20 = 200", 100 * 20 - 90 * 20 == 200)
wr = lambda k: math.sqrt(1 + 3 * k * k)          # ω_r/ω_p
gam = lambda k: math.sqrt(pi / 8) / k**3 * math.exp(-1 / (2 * k * k) - 1.5)   # |γ|/ω_p（本編 第7節の見積もり）
check(f"第6章 kλ_D = 0.2、0.3 の波長は λ_D の {2*pi/0.2:.1f}、{2*pi/0.3:.1f} 倍（31、21）", round(2 * pi / 0.2) == 31 and round(2 * pi / 0.3) == 21)
N2, N3 = wr(0.2) / (2 * pi * gam(0.2)), wr(0.3) / (2 * pi * gam(0.3))
check(f"第6章 弱まるまでの揺れの回数（見積もり）：{N2:.0f} 回（2600）、{N3:.1f} 回（9）", rel(N2, 2600, 0.02) and round(N3) == 9)
u2, u3 = wr(0.2) / 0.2, wr(0.3) / 0.3
check(f"第6章・図6.2 波の速さは熱の速さの目安の {u2:.2f}、{u3:.2f} 倍", rel(u2, 5.29, 0.002) and rel(u3, 3.76, 0.002) and u3 < u2)
F0 = lambda v: math.exp(-v * v / 2) / math.sqrt(2 * pi)
sp3 = lambda v: v * v * math.exp(-v * v / 2)      # 向きを問わない速さの分布（第36巻 図5.2 の形）
check("第6章・図6.2 1つの向きの速度の分布は 0 でいちばん高く、全部足すと 1。向きを問わない速さの分布は 0 で 0（別の形）",
      F0(0) > F0(0.1) and F0(1) == F0(-1) and rel(sum(F0(-8 + 0.01 * i) for i in range(1601)) * 0.01, 1, 1e-6) and sp3(0) == 0 < sp3(1.4))
check(f"第6章 並んで走る電子は {F0(u3)/F0(u2):.0f} 倍に増える（約1000倍）", rel(F0(u3) / F0(u2), 1000, 0.06))
check(f"第6章 電離層なら波長 {2*pi/0.2*L0*100:.2f} cm（6.9）と {2*pi/0.3*L0*100:.2f} cm（4.6）", round(2 * pi / 0.2 * L0 * 100, 1) == 6.9 and round(2 * pi / 0.3 * L0 * 100, 1) == 4.6)
check(f"第6章 揺れの回数は f_p に近い（{wr(0.2):.2f}、{wr(0.3):.2f} 倍）、波長が短いほど少し速い", 1 < wr(0.2) < wr(0.3) < 1.15)
# 式11 と見積もりの式のつながり（前の係数で u ≈ ω_p/k）
for k in (0.2, 0.3):
    g11 = pi / (2 * k * k) * (1 / k) * math.exp(-(wr(k) / k) ** 2 / 2) / math.sqrt(2 * pi)
    check(f"第6章 式11 に熱平衡の分布を入れると、見積もりの式になる（kλ_D = {k}）", rel(g11, gam(k), 1e-9))
# 近似をせずに解く：1 + (1 + ζZ(ζ))/k² = 0、ζ = ω/(√2 k)
from scipy.special import wofz
def root(k):
    D = lambda om: 1 + (1 + om / (math.sqrt(2) * k) * 1j * math.sqrt(pi) * wofz(om / (math.sqrt(2) * k))) / k**2
    a, b = complex(wr(k), -gam(k)), complex(wr(k) * 1.01, -gam(k) * 0.8)
    for _ in range(80):
        fa, fb = D(a), D(b)
        if abs(b - a) < 1e-15 or fb == fa:
            break
        a, b = b, b - fb * (b - a) / (fb - fa)
    return b, abs(D(b))
for k, want in ((0.2, 3100), (0.3, 15)):
    o, res = root(k)
    cnt = o.real / (2 * pi * -o.imag)
    check(f"第6章 近似なしの解：kλ_D = {k} で ω = {o.real:.4f}、γ = {o.imag:.3e}、{cnt:.1f} 回（およそ {want}）", res < 1e-7 and rel(cnt, want, 0.04))
# 速い電子の束を足した分布（本編 第7節の確認問題と同じ 0.9 と 0.1、平均 4、幅 0.5）では、傾きが正のところに波の速さがあると育つ
def Dbeam(om, k):
    s_ = 1
    for nj, vj, wj in ((0.9, 0, 1.0), (0.1, 4.0, 0.5)):
        ze = (om / k - vj) / (math.sqrt(2) * wj)
        s_ += nj / (k * wj) ** 2 * (1 + ze * 1j * math.sqrt(pi) * wofz(ze))
    return s_
def rootb(k, om):
    a_, b_ = om, om * 1.01 + 0.01j
    for _ in range(100):
        fa, fb = Dbeam(a_, k), Dbeam(b_, k)
        if abs(b_ - a_) < 1e-14 or fb == fa:
            break
        a_, b_ = b_, b_ - fb * (b_ - a_) / (fb - fa)
    return b_, abs(Dbeam(b_, k))
dF = lambda v: -0.9 * v * F0(v) - 0.1 * (v - 4) / 0.25 * math.exp(-(v - 4) ** 2 / 0.5) / (0.5 * math.sqrt(2 * pi))
cand = [(k, *rootb(k, complex(3.4 * k, 0.05))) for k in (0.25, 0.28, 0.3, 0.32)]
grow = [(k, o) for k, o, res in cand if res < 1e-8 and o.imag > 0.01 and 3.0 < o.real / k < 4.0]
check(f"第6章 速い電子の束を足すと、傾きが正のところで波が育つ解がある（{[(k, round(o.real/k, 2), round(o.imag, 3)) for k, o in grow]}）", grow and all(dF(o.real / k) > 0 for k, o in grow))
# 小さな波の中の電子を、いろいろな場所から出して平均する（波と並んで見る：x'' = −a sin x）。はね返りきる前でも、遅い電子は平均でもらい、速い電子は平均でわたす
def mean_dE(w0, a=0.02, T=3.0, n=200, steps=300, u0=10.0):
    tot, h = 0.0, T / steps
    for i in range(n):
        x0_, w_ = 2 * pi * (i + 0.5) / n, w0
        x1 = x0_
        for _ in range(steps):          # リープフロッグ
            w_ += -a * math.sin(x1) * h / 2
            x1 += w_ * h
            w_ += -a * math.sin(x1) * h / 2
        tot += ((u0 + w_) ** 2 - (u0 + w0) ** 2) / 2
    return tot / n
slow, fast = mean_dE(-0.5), mean_dE(0.5)
check(f"第6章 たとえの限界：はね返りきる前の平均でも、遅い電子はもらい（{slow:+.2e}）、速い電子はわたす（{fast:+.2e}）", slow > 0 > fast)
check("第6章 1/(v − u) は、0.1 小さいところで −10、0.1 大きいところで +10", rel(1 / -0.1, -10, 1e-12) and rel(1 / 0.1, 10, 1e-12))
# 点の下（上）をまわる半円上の積分は +iπ（−iπ）
def half(sign, n=2000):
    s = 0
    for i in range(n):
        th = pi + sign * pi * (i + 0.5) / n       # 左（π）から右へ。sign = +1 が下まわり（π → 2π）
        zz = cmath.exp(1j * th)
        s += 1 / zz * 1j * zz * sign * pi / n
    return s
check("第6章 0で割る点の下をまわる半円は +iπ、上をまわる半円は −iπ（符号が逆）", abs(half(+1) - 1j * pi) < 1e-9 and abs(half(-1) + 1j * pi) < 1e-9)
check("図6.2 拡大の倍率 300：v = 3.4 で高さ 2.0 cm（枠の中）、5.29 ではほとんど 0", 1.8 < F0(3.4) * 5.4 * 300 < 2.2 and F0(u2) * 5.4 * 300 < 0.01)

# ── 別行の式の本数、図とことばの数 ─────────────────────
eqs = {k: len(re.findall(r"(?m)^\$ ", v)) for k, v in TXT.items() if k.startswith("ch")}
check(f"別行の式 {sum(eqs.values())} 本（12本まで、1章3本まで）", sum(eqs.values()) <= 12 and max(eqs.values()) <= 3)
figs = [x for v in TXT.values() for x in re.findall(r"#?zu\(\[(\d\.\d)\]", v)]
used = {x for v in TXT.values() for x in re.findall(r"図(\d\.\d)", v)}
expected_figs = {"0.1", "0.2"} | {
    f"{ch}.{j}" for ch, count in enumerate((3, 3, 4, 3, 2, 2), 1) for j in range(1, count + 1)
}
check(f"図 {len(figs)} 枚（0.1 と 0.2 は同じ図）の番号がそろい、どれも本文で触れている",
      len(figs) == len(expected_figs) and set(figs) == expected_figs and expected_figs <= used)
check("この巻のことばは 20 語", len(re.findall(r'(?m)^  \(\[', TXT["words"])) == 20)

sys.exit(0 if ok_all else 1)
