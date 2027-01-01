"""問題集 第48巻の目次案（/tmp/plans/p48.md）と読み物（r48.md）の、ねらいに書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq

pi = math.pi
c = 3.0e8
g = 9.8
RE = 6.37e6          # 地球の半径
GME = 3.99e14
ME = 4.43e-3         # 地球の質量（長さ）
MS = 1.48e3          # 太陽の質量（長さ）
RS = 6.96e8          # 太陽の半径
GMS = 1.33e20
AU = 1.50e11
KPC = 3.09e19
SEC = 2.06e5         # 1 rad = 2.06e5 秒角
YR = 3.16e7
DAY = 86400.0
ng = 0


def check(name, cond):
    global ng
    ok = bool(cond)
    print(("OK " if ok else "NG ") + name)
    if not ok:
        ng += 1


def rel(a, b, tol=0.02):
    return abs(a - b) <= tol * abs(b)


def zero(x):
    return sp.simplify(x) == 0


r, M, L, E, x, y, t, h, b, R, k, V, G = sp.symbols("r M L E x y t h b R k V G", positive=True)

# ── 基本1 加速する車の床は坂になる ──
A = 0.75 * g
check("基本1 A = 7.35、合わせた重力 1.25g = 12.25、傾き 36.9°",
      rel(A, 7.35, 1e-9) and rel(math.hypot(g, A), 12.25, 1e-6) and rel(math.degrees(math.atan(A / g)), 36.9, 0.002))
th = math.atan(0.75)
check("基本1 前後の時計の差 AL/c² = 1.6e-15（L = 20 m）。坂とみた高さ 12 m × 12.25 = 147 = AL",
      rel(A * 20 / c**2, 1.6e-15, 0.03) and rel(20 * math.sin(th), 12, 1e-9) and rel(12 * 12.25, A * 20, 1e-9))
check("基本1 誤り：坂とみた高さ 12 m に g = 9.8 をかけると 1.3e-15", rel(9.8 * 12 / c**2, 1.3e-15))

# ── 基本2 2つの質量の比をどこまで確かめたか ──
check("基本2 振り子：500 往復で 1/20 周期 → ΔT/T = 1.0e-4 → η = 2.0e-4", rel((1 / 20) / 500, 1.0e-4, 1e-9) and rel(2 * (1 / 20) / 500, 2.0e-4, 1e-9))
eta, w0 = sp.symbols("eta w0", positive=True)
check("基本2 T ∝ (m_I/m_G)^{1/2} → |Δa/a| = 2|ΔT/T|", zero(sp.diff(sp.log(w0 ** sp.Rational(-1, 2)), w0) * w0 + sp.Rational(1, 2)))
check("基本2 高さ 100 m（4.5 s）：ずれ ηH → 1.0 μm で η = 1.0e-8", rel(math.sqrt(2 * 100 / g), 4.5) and rel(1e-6 / 100, 1.0e-8, 1e-9))
check("基本2 潮汐のにせの差 η = 2δ/R：1e-8 なら δ = 3.2 cm", rel(1e-8 * RE / 2, 0.032))
check("基本2 r = 7.1e6 m で η = 1e-15 なら δ = 3.6 nm（2GM/r³·δ ÷ GM/r² = 2δ/r）", rel(1e-15 * 7.1e6 / 2, 3.6e-9))
# 装置を180°回す：本当の差は装置の軸に沿って符号が変わり、潮汐（ずれ δ も一緒に回る）は変わらない
ax = np.array([0, 0, 1.0])
T_tid = np.diag([-1.0, -1.0, 2.0])
gdir = np.array([0, 0, -1.0])
for s in (1,):
    real = [gdir @ (q * ax) for q in (1, -1)]
    fake = [(T_tid @ (q * ax)) @ (q * ax) for q in (1, -1)]
check("基本2 180°回すと、本当の差は符号が変わり、潮汐のにせの差は変わらない", real[0] == -real[1] and fake[0] == fake[1])

# ── 基本3 もし光の色が変わらなかったら ──
eps, m_ = sp.symbols("epsilon m", positive=True)
gain = (m_ + eps / sp.Symbol("c") ** 2) * G * h - m_ * G * h     # 下ろしてもらう仕事 − 上げる仕事（G は重力加速度の文字）
check("基本3 1回りで余るエネルギー ε g h/c²（m によらない）", zero(gain - eps * G * h / sp.Symbol("c") ** 2))
check("基本3 22.5 m：gh/c² = 2.45e-15、打ち消す速さ gh/c = 7.4e-7 m/s = g × 光が届く時間",
      rel(g * 22.5 / c**2, 2.45e-15, 0.005) and rel(g * 22.5 / c, 7.35e-7, 0.005) and rel(22.5 / c, 7.5e-8, 1e-6))

# ── 基本4 地球の中心は地表より若い ──
Phi_in = -G * M / (2 * R**3) * (3 * R**2 - r**2)
check("基本4 一様な球の中：Φ = −GM(3R² − r²)/(2R³)、dΦ/dr = GMr/R³、表面で −GM/R、中心で −(3/2)GM/R",
      zero(sp.diff(Phi_in, r) - G * M * r / R**3) and zero(Phi_in.subs(r, R) + G * M / R) and zero(Phi_in.subs(r, 0) + sp.Rational(3, 2) * G * M / R))
check("基本4 gR/(2c²) = 3.5e-10、45億年で 1.6 年", rel(g * RE / (2 * c**2), 3.5e-10) and rel(g * RE / (2 * c**2) * 4.5e9, 1.6, 0.03))
check("基本4 遠くの時計と比べた遅れ：地表 6.9e-10、中心 1.04e-9（3/2 倍）", rel(g * RE / c**2, 6.9e-10, 0.01) and rel(1.5 * g * RE / c**2, 1.04e-9, 0.01))

# ── 基本5 レーダーで測る部屋の高さ ──
tt = sp.integrate(1 / (1 + G * x), (x, 0, h))
check("基本5 片道の座標時間 (1/g) ln(1+gh)", zero(tt - sp.log(1 + G * h) / G))
fl = sp.series(sp.log(1 + G * h) / G, h, 0, 3).removeO()
ce = sp.series((1 + G * h) * sp.log(1 + G * h) / G, h, 0, 3).removeO()
check("基本5 床 h − gh²/2、天井 h + gh²/2（2次まで）", zero(fl - (h - G * h**2 / 2)) and zero(ce - (h + G * h**2 / 2)))
check("基本5 gh = 0.10：床 0.953h、天井 1.048h（ln 1.1 = 0.0953）",
      rel(math.log(1.1) / 0.1, 0.953, 0.001) and rel(1.1 * math.log(1.1) / 0.1, 1.048, 0.001))
check("基本5 h = 1.0 km の地上：gh²/(2c²) = 5.4e-11 m", rel(g * 1e6 / (2 * c**2), 5.4e-11, 0.01))

# ── 基本6 加速度計 ──
z = sp.symbols("z")
gtt = -(1 + 2 * G * z)
Gam = -sp.Rational(1, 2) * sp.diff(gtt, z)
check("基本6 g_tt = −(1+2gz) → Γ^z_tt = g、a = z̈ + g：止まる・終端速度は g、A = 2.0 で上へ加速は 11.8、自由落下は 0",
      zero(Gam - G) and rel(9.8 + 2.0, 11.8, 1e-9))
check("基本6 抵抗が v² に比例：加速度計は g(v/v_t)²。終端の半分の速さで g/4 = 2.45", rel(9.8 * 0.25, 2.45, 1e-9))

# ── 基本7 重力が0の2つの場所 ──
X, Y, Z, d = sp.symbols("X Y Z d", real=True)
Phi2 = -G * M / sp.sqrt(X**2 + Y**2 + (Z - d) ** 2) - G * M / sp.sqrt(X**2 + Y**2 + (Z + d) ** 2)
sub0 = {X: 0, Y: 0, Z: 0}
dp = sp.symbols("d", positive=True)
H2 = [[sp.simplify(sp.diff(Phi2, a1, a2).subs(sub0).subs(d, dp)) for a2 in (X, Y, Z)] for a1 in (X, Y, Z)]
check("基本7 2つの星の真ん中：Φ = −2GM/d、∇Φ = 0、∂∂Φ = diag(2, 2, −4)GM/d³、和0",
      zero(Phi2.subs(sub0).subs(d, dp) + 2 * G * M / dp) and all(zero(sp.diff(Phi2, q).subs(sub0).subs(d, dp)) for q in (X, Y, Z))
      and zero(H2[0][0] - 2 * G * M / dp**3) and zero(H2[1][1] - 2 * G * M / dp**3) and zero(H2[2][2] + 4 * G * M / dp**3) and zero(H2[0][2]))
dd = 1.5e11
check("基本7 太陽の質量・d = 1.5e11 m：2M/d = 2.0e-8、1年で 0.62 s", rel(2 * MS / dd, 2.0e-8) and rel(2 * MS / dd * YR, 0.62))
check("基本7 加速する箱 Φ = gx：2階微分は0", zero(sp.diff(G * x, x, 2)))
check("基本7 1.0 km 離れた2粒：4GMξ/d³ = 1.6e-10 m/s²、目安の時間 (d³/4GM)^{1/2} = 2.5e6 s（29日）",
      rel(4 * GMS * 1e3 / dd**3, 1.6e-10) and rel(math.sqrt(dd**3 / (4 * GMS)), 2.5e6) and rel(math.sqrt(dd**3 / (4 * GMS)) / DAY, 29, 0.02))

# ── 基本8 物差しで量る、時計で量る ──
check("基本8 余り 1.04 km ÷ ln2 = 1.5 km、時計の差 M/r1 − M/r2 = 7.5e-5、1日 6.5 s",
      rel(1.04 / math.log(2), 1.5, 0.002) and rel(1.5 / 1e4 - 1.5 / 2e4, 7.5e-5, 1e-6) and rel(7.5e-5 * DAY, 6.5, 0.005))
lex = quad(lambda q: 1 / math.sqrt(1 - 3.0 / q), 1e4, 2e4)[0] - 1e4
check("基本8 正確な積分でも余りは 1.04 km", rel(lex, 1.04, 0.002))
check("基本8 円周の差：2π × 1.0e4 km。平らなら物差しで 1.0e4 km ちょうど", rel((2 * pi * 2e4 - 2 * pi * 1e4) / (2 * pi), 1e4, 1e-9))


# ── 基本9 5つの玉の運命 ──
def Vg(q, l2=16.0):
    return -1 / q + l2 / (2 * q * q) - l2 / q**3


def Vn(q, l2=16.0):
    return -1 / q + l2 / (2 * q * q)


check("基本9 L = 4M：山 V(4M) = 0、谷 V(12M) = −1/27、ニュートンの谷 V(16M) = −1/32、ニュートンで0は 8M",
      abs(Vg(4)) < 1e-12 and rel(Vg(12), -1 / 27, 1e-9) and rel(Vn(16), -1 / 32, 1e-9) and abs(Vn(8)) < 1e-12)
rts = [8.0, 4 * (3 + math.sqrt(5)), 4 * (3 - math.sqrt(5))]
check("基本9 ε = −1/32 の折り返し点 8M、4(3±√5)M = 20.9M、3.06M",
      all(rel(Vg(q), -1 / 32, 1e-9) for q in rts) and rel(rts[1], 20.9, 0.003) and rel(rts[2], 3.06, 0.002))
w = sp.symbols("w")
check("基本9 w = 8M/r で (w−1)(w²−3w+1) = 0", zero(sp.expand((w - 1) * (w**2 - 3 * w + 1)) - (w**3 - 4 * w**2 + 4 * w - 1))
      and zero(sp.expand(32 * (-(w / 8) + 8 * (w / 8) ** 2 - 16 * (w / 8) ** 3 + sp.Rational(1, 32)) + (w**3 - 4 * w**2 + 4 * w - 1))))
check("基本9 ε = 0.02 は山（0）より高い、−0.045 は谷より低い", 0.02 > 0 and -0.045 < -1 / 27)

# ── 基本10 太陽の虫めがね ──
F = RS**2 / (4 * MS)
check("基本10 集まる距離 b²/(4M)：太陽のふち 8.2e13 m = 5.5e2 au、b = 2R で4倍 2.2e3 au",
      rel(F, 8.2e13, 0.01) and rel(F / AU, 5.5e2, 0.01) and rel(4 * F / AU, 2.2e3, 0.01))
Mm = 4.28e13 / c**2
co = 4 * Mm / 0.5
check("基本10 火星 M = 0.476 mm、樹脂 n = 1.5 の厚さの係数 4M/(n−1) = 3.8 mm、b = 1→4 cm で 5.3 mm、1 cm で 0.19 rad",
      rel(Mm, 0.476e-3, 0.002) and rel(co, 3.8e-3, 0.005) and rel(co * math.log(4), 5.3e-3, 0.01) and rel(4 * Mm / 0.01, 0.19, 0.01))
check("基本10 ガラスのレンズは曲がる角が b に比例（b/f）、重力は 4M/b（集まる距離 b²/4M の微分）", zero(sp.diff((b**2 / (4 * M)), b) - b / (2 * M)))

# ── 標準1 潮の満ち引き ──
thh = sp.symbols("theta", real=True)
# 潮汐のポテンシャル Φt = −(GM/d³)(z² − (x²+y²)/2) → 地表で
ht = lambda q: (3 * math.cos(q) ** 2 - 1) / 2
dh_m = 1.5 * RE / 81 / 60**3
dh_s = 1.5 * RE * 3.3e5 * (RE / AU) ** 3
check("標準1 cosθ の式の最大と最小の差は 3/2。月 0.55 m、太陽 0.24 m、比 0.44、大潮 0.79 m、小潮 0.30 m",
      rel(ht(0) - ht(pi / 2), 1.5, 1e-9) and rel(dh_m, 0.55, 0.01) and rel(dh_s, 0.24, 0.01) and rel(dh_s / dh_m, 0.44, 0.01)
      and rel(dh_m + dh_s, 0.79, 0.01) and rel(dh_m - dh_s, 0.30, 0.02))
PhiT = -G * M / dp**3 * (Z**2 - (X**2 + Y**2) / 2)
check("標準1 Φt の2階微分が第1節の潮汐の加速度（縦 2GM/d³、横 −GM/d³）",
      zero(-sp.diff(PhiT, Z, 2) - 2 * G * M / dp**3) and zero(-sp.diff(PhiT, X, 2) + G * M / dp**3))
check("標準1 密度の比 1.41/3.34 = 0.42（見かけの大きさが同じなら潮汐の比）", rel(1.41 / 3.34, 0.42, 0.01))
check("標準1 地表の引力の違いをそのまま使う誤り：引力の大きさは太陽のほうが約 170 倍", rel(3.3e5 * 81 * (60 * RE / AU) ** 2, 1.7e2, 0.03))

# ── 標準2 海面の時計 ──
v = 465.0
check("標準2 赤道の速さによる遅れ v²/(2c²) = 1.2e-12（1日 0.10 μs）、v²/2 = 1.1e5 J/kg、高さにして 11 km",
      rel(v**2 / (2 * c**2), 1.2e-12) and rel(v**2 / (2 * c**2) * DAY, 1.0e-7, 0.05) and rel(v**2 / 2, 1.1e5) and rel(v**2 / 2 / g, 1.1e4, 0.01))
check("標準2 海抜 1600 m：gh/c² = 1.7e-13、1年 5.5 μs", rel(g * 1600 / c**2, 1.7e-13, 0.03) and rel(g * 1600 / c**2 * YR, 5.5e-6, 0.01))
om = sp.symbols("Omega", positive=True)
Phg = sp.Function("Phi")(x)
check("標準2 1 + Φ − v²/2 と 1 + Φ_eff（Φ_eff = Φ − Ω²x²/2）は同じ", zero((Phg - (om * x) ** 2 / 2) - (Phg - om**2 * x**2 / 2)))

# ── 標準3 加速する箱の中で光は円を描く ──
xs = 1 / G * (1 / sp.cosh(G * t) - 1)
yl = sp.tanh(G * t) / G
check("標準3 光：(x + 1/g)² + y² = 1/g²", zero(sp.simplify(((xs + 1 / G) ** 2 + yl**2 - 1 / G**2).rewrite(sp.exp))))
check("標準3 速さ V のボール：(x + 1/g)² + y²/V² = 1/g²", zero(sp.simplify(((xs + 1 / G) ** 2 + (V * yl) ** 2 / V**2 - 1 / G**2).rewrite(sp.exp))))
check("標準3 光は ds² = 0", zero(sp.simplify((-(1 + G * xs) ** 2 + sp.diff(xs, t) ** 2 + sp.diff(yl, t) ** 2).rewrite(sp.exp))))
check("標準3 近くでは x ≈ −g y²/(2V²)", zero(sp.series(sp.sqrt(1 / G**2 - y**2 / V**2) - 1 / G, y, 0, 3).removeO() + G * y**2 / (2 * V**2)))
check("標準3 半径 c²/g = 9.2e15 m = 0.97 光年", rel(c**2 / g, 9.2e15, 0.005) and rel(c**2 / g / (c * YR), 0.97, 0.005))
check("標準3 gt = 1 で x = −0.352/g、y = 0.762/g（V = 0.5 なら 0.381/g）",
      rel(1 - 1 / math.cosh(1), 0.352, 0.002) and rel(math.tanh(1), 0.762, 0.001) and rel(0.5 * math.tanh(1), 0.381, 0.001))

# ── 標準4 トンネル・衛星・地上の時計 ──
T0 = 2 * pi * math.sqrt(RE / g)
s_ = sp.symbols("s", real=True)     # s = ωt
rateB = -(3 - sp.cos(s_) ** 2) / 2 - sp.sin(s_) ** 2 / 2       # 単位 M/R
check("標準4 トンネルの時計の割合 −3/2 + (1/2)cos2ωt（M/R 単位）、平均 −3/2、中心で −2、地表で −1",
      zero(rateB - (-sp.Rational(3, 2) + sp.cos(2 * s_) / 2)) and zero(sp.integrate(rateB, (s_, 0, 2 * sp.pi)) / (2 * sp.pi) + sp.Rational(3, 2))
      and zero(rateB.subs(s_, sp.pi / 2) + 2) and zero(rateB.subs(s_, 0) + 1))
check("標準4 半周でも平均は −3/2", zero(sp.integrate(rateB, (s_, 0, sp.pi)) / sp.pi + sp.Rational(3, 2)))
check("標準4 衛星 −1 − 1/2 = −3/2、地上 −1。1周 5.07e3 s（84分）で、地上が gR/(2c²)·T = 1.8 μs 長い",
      rel(T0, 5.07e3, 0.002) and rel(T0 / 60, 84, 0.01) and rel(g * RE / (2 * c**2) * T0, 1.8e-6, 0.03))


# 真上に投げて同じ T でもどるボール（M = R = 1 の単位で T = 2π）は地上より長い
def up(v0):
    f = lambda s, q: [q[1], -1 / q[0] ** 2, -1 / q[0] - q[1] ** 2 / 2]
    ev = lambda s, q: q[0] - 1 + (1 if s < 1e-3 else 0)
    ev.terminal, ev.direction = True, -1
    sol = solve_ivp(f, (0, 200), [1, v0, 0], events=ev, rtol=1e-10, atol=1e-12, max_step=0.05)
    return sol.t_events[0][0], sol.y_events[0][0][2]


v0s = brentq(lambda q: up(q)[0] - 2 * pi, 0.6, 1.35, xtol=1e-9)
TT, ph = up(v0s)
check(f"標準4 真上に投げて1周の時間でもどるボールは、地上に残る時計より長い（平均 {ph / TT:.3f} > −1）", ph / TT > -1)

# ── 標準5 揺れる飛行機から、地下を調べる ──
K_, xf = sp.symbols("K x_f", positive=True)
Ph5 = -K_ / sp.sqrt(X**2 + Z**2)
Tzz = sp.simplify(-sp.diff(Ph5, Z, 2).subs(Z, dp))
check("標準5 上下の差 −∂z²Φ = K(2d² − x²)/(x² + d²)^{5/2}、真上で 2K/d³、x = √2 d で0",
      zero(Tzz - K_ * (2 * dp**2 - X**2) / (X**2 + dp**2) ** sp.Rational(5, 2)) and zero(Tzz.subs(X, 0) - 2 * K_ / dp**3) and zero(Tzz.subs(X, sp.sqrt(2) * dp)))
Kn = 7.0e-8 * 600.0**3 / 2
dmm = Kn / 6.67e-11
check("標準5 0になる点が 850 m → 深さ 6.0e2 m、真上 7.0e-8 s⁻² → K = 7.6、質量の差 1.1e11 kg、密度の差 1.0e3 なら半径 3.0e2 m",
      rel(850 / math.sqrt(2), 6.0e2, 0.005) and rel(Kn, 7.6, 0.01) and rel(dmm, 1.1e11, 0.035) and rel((dmm / 1e3 * 3 / (4 * pi)) ** (1 / 3), 3.0e2, 0.01))
check("標準5 重力の変化 K/d² = 2.1e-5 m/s²（機体の揺れ 0.10 m/s² の約 5千分の1）、地球そのものの 2g/R = 3.1e-6 s⁻²",
      rel(Kn / 600**2, 2.1e-5) and rel(0.10 / (Kn / 600**2), 5e3, 0.06) and rel(2 * g / RE, 3.1e-6, 0.01))
check("標準5 時計で見つけるには K/(dc²) = 1.4e-19", rel(Kn / 600 / c**2, 1.4e-19, 0.01))
check("標準5 2つの加速度計の目盛りの不ぞろいが 7e-7 より小さいこと（7.0e-8 ÷ 0.10）", rel(7.0e-8 / 0.10, 7e-7, 1e-9))
wmin = sp.solve(sp.diff(Tzz, X), X)
check("標準5 いちばん負になるのは x = 2d、値は真上の −0.018 倍", rel(float((Tzz.subs(X, 2 * dp) / Tzz.subs(X, 0)).subs(dp, 1).subs(K_, 1)), -0.018, 0.02) and any(zero(q - 2 * dp) for q in wmin))

# ── 標準6 星のそばに張った糸 ──
ph0 = sp.symbols("phi0", real=True)
w_u = sp.symbols("w_u", positive=True)
upx = M * sp.cos(ph0) ** 2 / b**2
check("標準6 u'² = (1−2Mu)(1/b² − u²) → u'' + u = 3Mu² − M/b²",
      zero(sp.diff((1 - 2 * M * w_u) * (1 / b**2 - w_u**2), w_u) / 2 - (3 * M * w_u**2 - M / b**2 - w_u)))
check("標準6 1次の解 u1 = (M/b²)cos²φ", zero(sp.diff(upx, ph0, 2) + upx - (3 * M * sp.sin(ph0) ** 2 / b**2 - M / b**2)))


def bend_space(m):
    """空間だけの測地線（b = 1）の曲がる角"""
    ff = lambda q, y_: [y_[1], 3 * m * y_[0] ** 2 - m - y_[0]]
    ev = lambda q, y_: y_[0]
    ev.terminal, ev.direction = True, -1
    s_o = solve_ivp(ff, (0, 5), [1.0, 0.0], events=ev, rtol=1e-12, atol=1e-14)
    return 2 * s_o.t_events[0][0] - pi


check("標準6 糸の曲がる角 2M/b（数値積分で）", rel(bend_space(1e-4), 2e-4, 0.01))
check("標準6 太陽のふちで 0.88 秒角（光の半分）", rel(2 * MS / RS * SEC, 0.88, 0.01) and rel(4 * MS / RS * SEC / 2, 2 * MS / RS * SEC, 1e-12))
Asp = 1 / (1 - 2 * M / r)
check("標準6 赤道面のガウス曲率 A'/(2rA²) = −M/r³", zero(sp.diff(Asp, r) / (2 * r * Asp**2) + M / r**3))
check("標準6 3辺が b = 1.5e11 m の三角形：角の和の余り 6M/b = 5.9e-8 rad = 0.012 秒角", rel(6 * MS / AU, 5.9e-8, 0.01) and rel(6 * MS / AU * SEC, 0.012, 0.02))


def side_angle(b1, half, m):
    """中心から b1 の糸の、中心からの距離 half まで。両端を結ぶ弦と糸のなす角（両端の和）"""
    ff = lambda q, y_: [y_[1], 3 * m * y_[0] ** 2 - m / b1**2 - y_[0]]
    ev = lambda q, y_: y_[0] - 1 / half
    ev.terminal = True
    o = solve_ivp(ff, (0, 5), [1 / b1, 0.0], events=ev, rtol=1e-12, atol=1e-14)
    q = o.t_events[0][0]
    uu, du = o.y_events[0][0]
    rr_, dr_ = 1 / uu, -du / uu**2
    dirx, diry = dr_ * math.cos(q) - rr_ * math.sin(q), dr_ * math.sin(q) + rr_ * math.cos(q)
    return 2 * math.atan2(-dirx, diry)


check("標準6 遠くの頂点では、糸の辺1本ごとに角の和が 2M/b ふえる（弦に対して外へふくらむ）", rel(side_angle(1.0, 2000.0, 1e-5), 2e-5, 0.02) and side_angle(1.0, 2000.0, 1e-5) > 0)

# ── 標準7 太陽がつぶれているせいだとしたら ──
pM = 5.79e10 * (1 - 0.206**2)
pV = 1.08e11
J = 2 * MS * pM / RS**2
check("標準7 水星の43秒角を全部つぶれで説明する J = 2Mp/R² = 3.4e-4", rel(J, 3.4e-4, 0.01))
check("標準7 1周 3πJR²/p² = 6πM/p（p = 水星）", rel(3 * pi * J * RS**2 / pM**2, 6 * pi * MS / pM, 1e-9))
rG = (pM / pV) * (88.0 / 225)
rJ = (pM / pV) ** 2 * (88.0 / 225)
check("標準7 金星：つぶれなら 4.4、相対論なら 8.6 秒角（100年）", rel(43 * rJ, 4.4, 0.01) and rel(43 * rG, 8.6, 0.01))
check("標準7 J = 2e-7 なら水星への寄与は 0.025 秒角", rel(43 * 2e-7 / J, 0.025, 0.02))
check("標準7 比：相対論 0.20、つぶれ 0.10", rel(rG, 0.20, 0.01) and rel(rJ, 0.10, 0.04))


def precess(kap, l2, e0=0.2):
    """V = −1/r + l2/(2r²) − kap/r³（M = 1）で近点から近点までの角 − 2π"""
    p_ = l2
    u1 = (1 + e0) / p_
    ff = lambda ph_, q: [q[1], 1 / l2 + 3 * kap / l2 * q[0] ** 2 - q[0]]
    ev = lambda ph_, q: q[1]
    ev.direction = -1
    s = solve_ivp(ff, (0, 14), [u1, 0], events=ev, rtol=1e-11, atol=1e-14, max_step=0.05)
    ph_ = [q for q in s.t_events[0] if q > 1]
    return ph_[0] - 2 * pi


pp = precess(0.002 * 1e4 * 1e4 / 1e4, 1e4)     # κ = 20、p = 1e4
check("標準7 −κ/r³ の近点移動 6πκ/(M p²) を軌道の数値積分で", rel(pp, 6 * pi * 20 / 1e4**2, 0.02))

# ── 標準8 どこを通っても同じだけ曲げる銀河 ──
check("標準8 ∫ v²b/(b²+t²)dt = πv² → 2倍して 2πv²", zero(sp.integrate(V**2 * b / (b**2 + t**2), (t, -sp.oo, sp.oo)) - sp.pi * V**2))
al = 2 * pi * (3e5 / c) ** 2
check("標準8 v = 300 km/s：6.3e-6 rad = 1.3 秒角、D_S = 2D_L で輪は 0.65 秒角", rel(al, 6.3e-6, 0.01) and rel(al * SEC, 1.3, 0.01) and rel(al * SEC / 2, 0.65, 0.01))
bb = al / 2 * 1e6 * KPC
Mcyl = pi / 2 * 1e-6 * bb
check("標準8 D_L = 1 Gpc：b = 9.7e19 m（3.1 kpc）、筒の中の質量 πv²b/2 = 1.5e14 m = 太陽の 1.0e11 倍、球の中 v²b の π/2 倍",
      rel(bb, 9.7e19, 0.01) and rel(bb / KPC, 3.1, 0.02) and rel(Mcyl, 1.5e14, 0.02) and rel(Mcyl / MS, 1.0e11, 0.04) and rel(4 * Mcyl / bb, al, 1e-9))
# 球対称の密度 v²/(4πr²) を筒で積分しても πv²b/2
cyl = quad(lambda q: 2 * pi * q * quad(lambda zz: 1 / (4 * pi * (q * q + zz * zz)), -np.inf, np.inf)[0], 0, 1.0)[0]
check("標準8 密度 v²/(4πr²) を視線にそった筒で足すと πv²b/2", rel(cyl, pi / 2, 1e-4))
be, tE = sp.symbols("beta theta_E", positive=True)
check("標準8 像 β ± θ_E（間隔 2θ_E）、点の質量なら間隔 √(β²+4θ_E²)",
      zero((be + tE) - (be - tE) - 2 * tE) and zero((be + sp.sqrt(be**2 + 4 * tE**2)) / 2 - (be - sp.sqrt(be**2 + 4 * tE**2)) / 2 - sp.sqrt(be**2 + 4 * tE**2)))
lens = lambda q, sg: q - sg * 1.0
check("標準8 β < θ_E なら像は2つ（θ = β + θ_E と β − θ_E < 0）、β > θ_E なら1つ", lens(0.4 + 1, 1) - 0.4 < 1e-12 and 0.4 - 1 < 0 and 1.5 - 1 > 0)

# ── 標準9 細長い軌道の時計のゆらぎ ──
a_, e_ = 1.0, 0.16


def orbit(a0, e0):
    q0 = [a0 * (1 - e0), 0, 0, math.sqrt((1 + e0) / (a0 * (1 - e0))), 0]
    f_ = lambda s, q: [q[2], q[3], -q[0] / np.hypot(q[0], q[1]) ** 3, -q[1] / np.hypot(q[0], q[1]) ** 3,
                       -1 / np.hypot(q[0], q[1]) - (q[2] ** 2 + q[3] ** 2) / 2]
    return solve_ivp(f_, (0, 2 * pi * a0**1.5), q0, rtol=1e-11, atol=1e-13, dense_output=True)


so = orbit(a_, e_)
ts = np.linspace(0, 2 * pi, 200)
qq = so.sol(ts)
rv = qq[0] * qq[2] + qq[1] * qq[3]
check("標準9 τ − t = −(3M/2a)t − 2 r·v（数値の軌道で）", np.allclose(qq[4], -1.5 * ts - 2 * rv, atol=1e-7))
check("標準9 |r·v| の最大は e√(Ma)、r = a のとき", rel(np.max(np.abs(rv)), e_, 1e-3) and rel(np.hypot(qq[0], qq[1])[np.argmax(np.abs(rv))], 1.0, 0.02))
aG = 2.80e7
amp = 2 * 0.16 * math.sqrt(GME * aG) / c**2
check("標準9 a = 2.80e7 m、e = 0.16：±0.38 μs、距離 1.1e2 m", rel(amp, 0.38e-6, 0.015) and rel(amp * c, 1.1e2, 0.03))
aP = 2.656e7
ampP = 2 * 0.010 * math.sqrt(GME * aP) / c**2
check("標準9 e = 0.010 の GPS：±23 ns、6.9 m", rel(ampP, 23e-9, 0.01) and rel(ampP * c, 6.9, 0.01))
check("標準9 高さの変わる幅 2ae = 9.0e3 km", rel(2 * aG * 0.16, 9.0e6, 0.01))
check("標準9 誤り：−3M/(2r) にその時刻の r を入れると、ゆらぎは正しい値の 3/4（1/r の係数 3/2 と 2）", rel(1.5 / 2, 0.75, 1e-9))

# ── 発展1 落ちていく時計からの便り ──
bt = sp.symbols("beta", positive=True)
check("発展1 √(1−β²)·√((1−β)/(1+β)) = 1−β（β = √(2M/r)）", all(rel(math.sqrt(1 - q * q) * math.sqrt((1 - q) / (1 + q)), 1 - q, 1e-12) for q in (0.1, 0.25, 0.5, 0.7)))
tau = quad(lambda q: math.sqrt(q / 2), 8, 32)[0]
check("発展1 32M → 8M の自分の時計 224/3 M = 74.7M", rel(tau, 224 / 3, 1e-9) and rel(224 / 3, 74.7, 0.001))
rec = quad(lambda q: 1 / (math.sqrt(2 / q) * (1 - math.sqrt(2 / q))), 8, 32)[0]
check("発展1 受けとる時間 (320/3 + 4 ln 3)M = 111M", rel(rec, 320 / 3 + 4 * math.log(3), 1e-9) and rel(rec, 111, 0.001))
# 別の道：落ちる物体の t と、外へ出る光の t − ∫dr/(1−2M/r)
tco = quad(lambda q: 1 / (1 - 2 / q) / math.sqrt(2 / q), 8, 32)[0]
lig = quad(lambda q: 1 / (1 - 2 / q), 8, 32)[0]
check("発展1 別の道（座標の時間 + 光の道のりの差）でも同じ", rel(tco + lig, rec, 1e-9))
check("発展1 振動数：32M で 3/4、8M で 1/2（重力だけなら 0.97、0.87、ドップラー効果だけなら 0.77、0.58）",
      rel(1 - math.sqrt(2 / 32), 0.75, 1e-9) and rel(1 - math.sqrt(2 / 8), 0.5, 1e-9)
      and rel(math.sqrt(1 - 1 / 16), 0.97, 0.003) and rel(math.sqrt(0.75), 0.87, 0.005) and rel(math.sqrt(0.75 / 1.25), 0.77, 0.007) and rel(math.sqrt(1 / 3), 0.58, 0.005))
Ms10 = 1.48e4 / c
check("発展1 太陽の10倍（M = 14.8 km）：3.7 ms と 5.5 ms", rel(74.67 * Ms10, 3.7e-3, 0.01) and rel(rec * Ms10, 5.5e-3, 0.01))
check("発展1 1/(β⁴(1−β)) の部分分数", zero(sp.together(1 / bt**4 + 1 / bt**3 + 1 / bt**2 + 1 / bt + 1 / (1 - bt) - 1 / (bt**4 * (1 - bt)))))

# ── 発展2 光の半分の速さで投げ上げた時計（R = 5M、最高点 10M） ──
E2_ = sp.Rational(4, 5)
check("発展2 E² = 1 − 2M/10M = 4/5、その場の速さ：1 − v0² = (3/5)/(4/5) → v0 = 1/2。ニュートンでは √(1/5) = 0.45、脱出速度は √(2/5) = 0.63",
      zero(1 - sp.Rational(3, 5) / E2_ - sp.Rational(1, 4)) and rel(math.sqrt(2 * (1 / 5 - 1 / 10)), 0.45, 0.01) and rel(math.sqrt(0.4), 0.63, 0.005))
et = sp.symbols("eta", real=True)
rc = 5 * (1 + sp.cos(et))
check("発展2 r = 5M(1+cosη)、dτ = 5√5 M(1+cosη)dη が ṙ² = 2M/r − 1/5 を満たす",
      zero((sp.diff(rc, et) / (5 * sp.sqrt(5) * (1 + sp.cos(et)))) ** 2 - (2 / rc - sp.Rational(1, 5))))
tauU = 10 * math.sqrt(5) * (pi / 2 + 1)
tU = 20 + 14 * pi + 4 * math.log(3)
tauN = 2 * quad(lambda s__: 2 * s__ / math.sqrt(2 / (10 - s__ * s__) - 0.2), 0, math.sqrt(5))[0]
tN = 2 * quad(lambda s__: 2 * s__ * math.sqrt(0.8) / (1 - 2 / (10 - s__ * s__)) / math.sqrt(2 / (10 - s__ * s__) - 0.2), 0, math.sqrt(5))[0]
check("発展2 投げた時計 10√5(1 + π/2)M = 57.5M（r の積分を数値で）", rel(tauN, tauU, 1e-6) and rel(tauU, 57.5, 0.001))
check("発展2 遠くの時計 (20 + 14π + 4 ln 3)M = 68.4M（数値で）", rel(tN, tU, 1e-6) and rel(tU, 68.4, 0.001))
check("発展2 地面の時計 ×√(3/5) = 53.0M。投げた時計が 4.5M（8.5%）長い", rel(tU * math.sqrt(0.6), 53.0, 0.001) and rel(tauU - tU * math.sqrt(0.6), 4.5, 0.01) and rel(tauU / (tU * math.sqrt(0.6)) - 1, 0.085, 0.01))
check("発展2 分解 5(1+c)²/(3+5c) = c + 7/5 + (4/5)/(3+5c)、∫dη/(3+5cosη) = (1/4)ln 3",
      zero(5 * (1 + x) ** 2 / (3 + 5 * x) - x - sp.Rational(7, 5) - sp.Rational(4, 5) / (3 + 5 * x)) and rel(quad(lambda q: 1 / (3 + 5 * math.cos(q)), 0, pi / 2)[0], math.log(3) / 4, 1e-9))
check("発展2 M = 2.4 km なら R = 12 km、地面の時計 0.42 ms、投げた時計 0.46 ms", rel(53.0 * 2400 / c, 0.42e-3, 0.01) and rel(57.5 * 2400 / c, 0.46e-3, 0.01))

# ── 発展3 回る輪の赤い端と青い端 ──
vl = sp.sqrt(M / (r - 2 * M))
fp = sp.sqrt(1 - 2 * M / r) * sp.sqrt((1 + vl) / (1 - vl))
fm = sp.sqrt(1 - 2 * M / r) * sp.sqrt((1 - vl) / (1 + vl))
nv = lambda ex, q: float(ex.subs({M: 1, r: q}))
check("発展3 その場の速さ v² = M/(r−2M)：6M で 1/2、11M で 1/3", rel(nv(vl, 6), 0.5, 1e-9) and rel(nv(vl, 11), 1 / 3, 1e-9))
check("発展3 r = 6M：真上から √(1/2) = 0.71、横から √2/3 = 0.47 と √2 = 1.41",
      rel(math.sqrt(0.5), 0.71, 0.005) and rel(nv(fm, 6), math.sqrt(2) / 3, 1e-9) and rel(nv(fp, 6), math.sqrt(2), 1e-9) and rel(nv(fm, 6), 0.47, 0.005))
# 別の道：f = √(1−3M/r)/(1 ∓ Ωb)、|b| ≤ r/√(1−2M/r)
okb = True
for q in (6.0, 11.0, 20.0):
    Om = q**-1.5
    bmax = q / math.sqrt(1 - 2 / q)
    okb &= rel(math.sqrt(1 - 3 / q) / (1 - Om * bmax), nv(fp, q), 1e-9) and rel(math.sqrt(1 - 3 / q) / (1 + Om * bmax), nv(fm, q), 1e-9)
    okb &= bmax > 3 * math.sqrt(3)
check("発展3 衝突径数を使う別の道 √(1−3M/r)/(1 ∓ Ωb)（b の最大は接線の向き）でも同じ", okb)
check("発展3 観測 1.28 と 0.64：積 0.819 → r = 11M、比 2 → v = 1/3 → r = 11M",
      rel(1.28 * 0.64, 0.819, 0.001) and rel(2 / (1 - 1.28 * 0.64), 11, 0.01) and rel(2 + 1 / (1 / 3) ** 2, 11, 1e-9) and rel(nv(fp, 11), 1.28, 0.002) and rel(nv(fm, 11), 0.64, 0.002))
T11 = 2 * pi * 11**1.5
check("発展3 周期 2π√(r³/M) = 229M。11.3 ms なら M = 14.8 km（太陽の10倍）", rel(T11, 229, 0.002) and rel(11.3e-3 * c / T11, 1.48e4, 0.005))

# ── 発展4 明るさの山から量る ──
u = sp.symbols("u", positive=True)
thp = (u + sp.sqrt(u**2 + 4)) / 2
thm = (u - sp.sqrt(u**2 + 4)) / 2
mag = lambda q: q * sp.diff(q, u) / u
check("発展4 A = (u²+2)/(u√(u²+4))", all(rel(float((mag(thp) - mag(thm)).subs(u, q)), (q * q + 2) / (q * math.sqrt(q * q + 4)), 1e-9) for q in (0.3, 1.0, 1.7)))
Au = lambda q: (q * q + 2) / (q * math.sqrt(q * q + 4))
check("発展4 A = 5/3 → u² = 1/2、A = 5/4 → u² = 4/3、逆の式 u² = 2A/√(A²−1) − 2",
      rel(Au(math.sqrt(0.5)), 5 / 3, 1e-9) and rel(Au(math.sqrt(4 / 3)), 5 / 4, 1e-9) and rel(2 * (5 / 3) / math.sqrt(25 / 9 - 1) - 2, 0.5, 1e-9))
tEd = 36.5 / (2 * math.sqrt(4 / 3 - 1 / 2))
RE_ = 2.0e5 * 20 * DAY
Mls = RE_**2 / (8 * KPC)
check("発展4 t_E = 20日、輪の半径 3.5e11 m、M = 4.8e2 m = 太陽の 0.33 倍、θ_E = 5.8e-4 秒角",
      rel(tEd, 20, 0.002) and rel(RE_, 3.5e11, 0.015) and rel(Mls, 4.8e2, 0.01) and rel(Mls / MS, 0.33, 0.015) and rel(RE_ / (4 * KPC) * SEC, 5.8e-4, 0.01))
check("発展4 D_S/(4 D_L D_LS) = 1/(8 kpc)（4、8、4 kpc）", rel(8 / (4 * 4 * 4), 1 / 8, 1e-9))
check("発展4 u → 0 で 1/u、u → ∞ で 1 + 2/u⁴", rel(Au(0.01), 100, 0.001) and rel((Au(30.0) - 1), 2 / 30.0**4, 0.02))

# ── 発展5 もどってこない投げ方 ──
rr = sp.symbols("rho", positive=True)
Vs = -M / r + L**2 / (2 * r**2) - M * L**2 / r**3
sol = sp.solve([Vs.subs(M, 1), sp.diff(Vs, r).subs(M, 1)], [r, L], dict=True)
check("発展5 V = 0 と V' = 0 → L = 4M、r = 4M", any(q[r] == 4 and q[L] == 4 for q in sol))
ph_ = sp.symbols("phi", positive=True)
us = sp.tanh(ph_ / (2 * sp.sqrt(2))) ** 2 / 4
check("発展5 u = tanh²(φ/2√2)/(4M) が u'² = 2Mu(u − 1/4M)² と u'' + u = 1/(16M) + 3Mu² を満たす",
      all(abs(float((sp.diff(us, ph_) ** 2 - 2 * us * (us - sp.Rational(1, 4)) ** 2).subs(ph_, q))) < 1e-12
          and abs(float((sp.diff(us, ph_, 2) + us - sp.Rational(1, 16) - 3 * us**2).subs(ph_, q))) < 1e-12 for q in (0.3, 1.1, 2.9)))
rph = lambda q: 4 / math.tanh(q / (2 * math.sqrt(2))) ** 2
check("発展5 r(π/2) = 15.7M、r(π) = 6.2M、1周で 4.19M、2周で 4.002M",
      rel(rph(pi / 2), 15.7, 0.005) and rel(rph(pi), 6.2, 0.01) and rel(rph(2 * pi), 4.19, 0.002) and rel(rph(4 * pi), 4.002, 0.0005))
check("発展5 v0 = 300 km/s、太陽の質量：b = 4M/v0 = 5.9e3 km、的の面積 16πM²/v0²", rel(4 * MS / 1e-3, 5.9e6, 0.01))
Rn = 50 / 9
Lg = math.sqrt(2 * Rn**2 / (Rn - 2))
check("発展5 R = 50M/9：かすめる L = 25M/6 = 4.17M、ニュートンでは √(2MR) = 10M/3 = 3.33M、面積の比 1/(1−2M/R) = 1.56",
      rel(Lg, 25 / 6, 1e-9) and rel(math.sqrt(2 * Rn), 10 / 3, 1e-9) and rel((Lg / math.sqrt(2 * Rn)) ** 2, 1.5625, 1e-9) and rel(25 / 6, 4.17, 0.001))
check("発展5 かすめる L² = 2MR²/(R−2M) は R = 4M で最小 16M²", rel(brentq(lambda q: (2 * q * (q - 2) - q * q) , 3, 6), 4, 1e-9) and rel(2 * 16 / 2, 16, 1e-9))

# ── 総合1 見えない重い天体のまわりの星 ──
ms = 1000**3 / 16**2
Mb = ms * MS
Mau = Mb / AU
check("総合1(1) a = 1000 au、16年 → 太陽の 3.9e6 倍、M = 5.8e9 m = 0.0385 au、2M = 0.077 au",
      rel(ms, 3.9e6, 0.003) and rel(Mb, 5.8e9, 0.005) and rel(Mau, 0.0385, 0.002) and rel(2 * Mau, 0.077, 0.002))
rp, ra = 120.0, 1880.0
v2p = Mau * (2 / rp - 1 / 1000)
v2a = Mau * (2 / ra - 1 / 1000)
check("総合1(2) 近点 120 au = 3.1e3 M、M/r = 3.2e-4、速さ 0.025c（7.4e3 km/s）",
      rel(rp / Mau, 3.1e3, 0.01) and rel(Mau / rp, 3.2e-4, 0.005) and rel(math.sqrt(v2p), 0.025, 0.02) and rel(math.sqrt(v2p) * c, 7.4e6, 0.01))
shp, sha = Mau / rp + v2p / 2, Mau / ra + v2a / 2
check("総合1(3) 近点 3.2e-4 + 3.0e-4 = 6.2e-4（1.9e2 km/s）、遠点 2.2e-5（6.5 km/s）、差 1.8e2 km/s",
      rel(v2p / 2, 3.0e-4, 0.01) and rel(shp, 6.2e-4, 0.01) and rel(shp * c, 1.9e5, 0.02) and rel(sha, 2.2e-5, 0.02) and rel(sha * c, 6.5e3, 0.01) and rel((shp - sha) * c, 1.8e5, 0.01))
pS = 1000 * (1 - 0.88**2)
pr = 6 * pi * Mau / pS
check("総合1(4) p = 226 au、1周 3.2e-3 rad = 11 分角、遠点は 6.1 au 動き、8.0 kpc で 7.6e-4 秒角",
      rel(pS, 226, 0.003) and rel(pr, 3.2e-3, 0.01) and rel(pr * SEC / 60, 11, 0.01) and rel(ra * pr, 6.1, 0.01) and rel(ra * pr * AU / (8 * KPC) * SEC, 7.6e-4, 0.01))
tid = 2 * ms * (RS / (rp * AU)) ** 3
rtd = (2 * ms) ** (1 / 3) * RS
check("総合1(5) 太陽と同じ星：近点の潮汐は星の表面の重力の 4.5e-7 倍、引きちぎられる目安 1.4e11 m = 24M = 0.92 au",
      rel(tid, 4.5e-7, 0.02) and rel(rtd, 1.4e11, 0.02) and rel(rtd / Mb, 24, 0.01) and rel(rtd / AU, 0.92, 0.01))
Mcr = 0.5 * math.sqrt(RS**3 / MS)
check("総合1(5) r_t = 2M になるのは M = (1/2)(R³/m)^{1/2} = 太陽の 1.6e8 倍", rel(Mcr / MS, 1.6e8, 0.01) and rel((2 * Mcr / MS) ** (1 / 3) * RS, 2 * Mcr, 1e-9))
T6 = 2 * pi * 6**1.5 * Mb / c
check("総合1(6) 6M の円軌道：遠くの時計で 1.8e3 s（30分）、自分の時計で 21分", rel(T6, 1.8e3, 0.02) and rel(T6 / 60, 30, 0.02) and rel(T6 / 60 * math.sqrt(0.5), 21, 0.01))
sh = 2 * 3 * math.sqrt(3) * Mb / (8 * KPC)
check("総合1(7) 暗い円の直径 6√3M/D = 2.4e-10 rad = 5.0e-5 秒角、1.3 mm と 1.0e7 m で 1.3e-10 rad",
      rel(sh, 2.4e-10, 0.015) and rel(sh * SEC, 5.0e-5, 0.01) and rel(1.3e-3 / 1e7, 1.3e-10, 1e-9))


# (8) g_rr を 1 にすると近点移動は 4πM/p（2/3 倍）
def precess2(l2, e0=0.2):
    # u'' + u = (E²M/L²)/(1−2Mu)²（M = 1）。E² は近点の条件から
    u1 = (1 + e0) / l2
    E2 = (1 - 2 * u1) * (1 + l2 * u1**2)
    ff = lambda ph_, q: [q[1], E2 / l2 / (1 - 2 * q[0]) ** 2 - q[0]]
    ev = lambda ph_, q: q[1]
    ev.direction = -1
    s = solve_ivp(ff, (0, 14), [u1, 0], events=ev, rtol=1e-12, atol=1e-15, max_step=0.05)
    return [q for q in s.t_events[0] if q > 1][0] - 2 * pi


l2 = 2.0e4
check("総合1(8) g_rr = 1 と置くと近点移動は 4πM/p（正しい値 6πM/p の 2/3）", rel(precess2(l2), 4 * pi / l2, 0.01) and rel(precess(l2, l2), 6 * pi / l2, 0.01))
check("総合1(8) 円軌道の Ω、6M、b = 3√3M は g_tt だけで決まる（W = −g_tt/r² の最大、V は g_rr·ṙ² の式の右辺）",
      zero(sp.diff((1 - 2 * M / r) / r**2, r).subs(r, 3 * M)) and zero(((1 - 2 * M / r) / r**2).subs(r, 3 * M) - 1 / (27 * M**2)))

check("総合1(7) 暗い円の半径は 2M の 2.6 倍（3√3/2）", rel(3 * math.sqrt(3) / 2, 2.6, 0.001))
check("発展1(3) 2次まで：1/(1+β)·(1−β²/2)² = 1−β + O(β³)", zero(sp.series((1 - bt**2 / 2) ** 2 / (1 + bt), bt, 0, 3).removeO() - (1 - bt)))
check("基本9 (オ) r = 3M は V < −1/32 の側（出られるのは 3.06M まで）", Vg(3) < -1 / 32 and Vg(5) > -1 / 32)
check("発展3 r = 6M の接線の光は b = 7.3M > 3√3M = 5.2M", rel(6 / math.sqrt(2 / 3), 7.3, 0.01) and 6 / math.sqrt(2 / 3) > 3 * math.sqrt(3))
check("標準9 1/r の時間平均は 1/a（−3M/(2r) の平均も −3M/(2a)）", rel(np.trapezoid(1 / np.hypot(qq[0], qq[1]), ts) / (2 * pi), 1.0, 1e-3))
check("発展5 V の山のそばの M/r = 1/4 に比べて v0²/2 = 5e-7", rel((1e-3) ** 2 / 2, 5e-7, 1e-9))

# ── 読み物 ──
gn = lambda k_: 8 / 6 * (g * k_ - k_**2) / c**2
check("読み物 第3章 2 s のボール：k = g/2 で 3.6e-16 s、g/4 で 2.7e-16 s、g と 0 で 0、最高点 4.9 m（g/4 は 2.5 m、g は 9.8 m）",
      rel(gn(g / 2), 3.6e-16, 0.015) and rel(gn(g / 4), 2.7e-16, 0.015) and gn(g) == 0 and rel(g / 2, 4.9, 1e-9) and rel(g / 4, 2.45, 1e-9))
check("読み物 第2章 450 m で 4.9e-14、1日 4.2 ns。1 m で 1.1e-16", rel(g * 450 / c**2, 4.9e-14, 0.01) and rel(g * 450 / c**2 * DAY, 4.2e-9, 0.01) and rel(g / c**2, 1.1e-16, 0.02))
check("読み物 第1章 宇宙ステーション：重力は地表の約9割（8.7）、10 m で 2.6e-5、100 s で 0.13 m",
      rel(GME / 6.77e6**2, 8.7, 0.01) and rel(2 * GME / 6.77e6**3 * 10, 2.6e-5, 0.02) and rel(0.5 * 2.57e-5 * 1e4, 0.13, 0.02))
check("読み物 第4章 2M/r = 0.36 で 0.80 倍、太陽 2M = 3.0 km、地球 8.9 mm", rel(math.sqrt(0.64), 0.8, 1e-9) and rel(2 * MS, 2.96e3, 1e-6) and rel(2 * ME, 8.86e-3, 1e-6))
dphi = 6 * pi * MS / pM
check("読み物 第5章 水星 43 秒角（100年 415周）、太陽のふち 1.75 秒角", rel(dphi * 36525 / 88 * SEC, 43, 0.01) and rel(4 * MS / RS * SEC, 1.75, 0.005))
up_, dn_ = ME * (1 / 6.371e6 - 1 / 2.656e7) * DAY, ME / (2 * 2.656e7) * DAY
check("読み物 第6章 GPS：45.7 − 7.2 = 38.5 μs、11.5 km（光速 2.998e8）", rel(up_, 45.7e-6, 0.003) and rel(dn_, 7.2e-6, 0.003) and rel(up_ - dn_, 38.5e-6, 0.003) and rel((up_ - dn_) * 2.998e8, 11.5e3, 0.01))
check("読み物 第3章 赤道で 100 km 離れて北へ向かう2人（地球の半径 6.37e6 m）：緯度60°で 50 km", rel(100 * math.cos(math.radians(60)), 50, 1e-9))

iss = ME * (1.5 / 6.771e6 - 1 / 6.371e6) * DAY
check("読み物 第5・6章 3M = 4.4 km、6M = 8.9 km（太陽）、ステーションの1年 9.0 ms 若い、つり合う高さ 3.2e3 km、水星は1周 0.10 秒角",
      rel(3 * MS, 4.4e3, 0.01) and rel(6 * MS, 8.9e3, 0.003) and rel(iss * 365, 9.0e-3, 0.01) and rel(6.371e6 / 2, 3.2e6, 0.01) and rel(dphi * SEC, 0.10, 0.05))

print("NG の数:", ng)
sys.exit(1 if ng else 0)
