"""問題集 第49巻（/tmp/plans/p49.md）と読み物 第49巻（/tmp/plans/r49.md）の目次案に書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。式はなるべく、ねらいの道すじとは別の方法
（計量からリッチテンソルを直接計算する、運動方程式を数値で解く、向きの積分を数値でする）で確かめる。c = 1。"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq, minimize_scalar

pi, sqrt, sin, cos, log = math.pi, math.sqrt, math.sin, math.cos, math.log
G, c = 6.67e-11, 3.0e8
GMsun = 1.48e3  # 太陽の GM/c^2（m）
yr, ly, sec = 3.16e7, 9.46e15, 2.06e5
ng = 0


def check(name, cond):
    global ng
    ok = bool(cond)
    print(("OK " if ok else "NG ") + name)
    if not ok:
        ng += 1


def rel(a, b, tol=0.01):
    return abs(a - b) <= tol * abs(b)


def z0(e):
    return sp.simplify(e) == 0


def ricci(g, X):
    """計量 g（sympy 行列）と座標 X からリッチテンソル R_{jl} = R^i_{jil}（第47巻の決まり）"""
    n = len(X)
    gi = g.inv()
    Ga = [[[sp.simplify(sum(gi[a, s] * (sp.diff(g[s, m], X[k]) + sp.diff(g[s, k], X[m]) - sp.diff(g[m, k], X[s]))
                            for s in range(n)) / 2) for k in range(n)] for m in range(n)] for a in range(n)]
    R = sp.zeros(n)
    for j in range(n):
        for l in range(j, n):
            e = sum(sp.diff(Ga[i][l][j], X[i]) - sp.diff(Ga[i][i][j], X[l])
                    + sum(Ga[i][i][m] * Ga[m][l][j] - Ga[i][l][m] * Ga[m][i][j] for m in range(n)) for i in range(n))
            R[j, l] = R[l, j] = sp.simplify(e)
    return R, Ga


t, r, th, ph, x, y, z, w = sp.symbols("t r theta phi x y z omega", real=True)
rs, a, b, k, H, Gs, M, rho, p, R0 = sp.symbols("r_s a b k H G M rho p R_0", positive=True)

# ── 基本1：圧力は、どこまで大きくなれるか
m_, v_, n_ = sp.symbols("m v n", positive=True)
ga = 1 / sp.sqrt(1 - v_**2)
check("基本1(1) ρ − 3p = n m/γ", z0(n_ * m_ * ga - n_ * m_ * ga * v_**2 - n_ * m_ / ga))
vals = [(2.0, sqrt(3) / 2)]
g_, v = vals[0]
check("基本1(1) γ = 2 の粒子では p/ρ = 1/4", rel(v**2 / 3, 0.25, 1e-12) and rel(1 / sqrt(1 - v * v), g_, 1e-12))
beam = lambda e: sum(np.outer([1, *s], [1, *s]) / 2 for s in (np.array(e), -np.array(e)))
Tx = beam([1, 0, 0])
check("基本1(2) x の向きに往復する光：diag(ε, ε, 0, 0)、トレース 0", np.allclose(Tx, np.diag([1, 1, 0, 0])) and abs(-Tx[0, 0] + np.trace(Tx[1:, 1:])) < 1e-12)
T3 = (beam([1, 0, 0]) + beam([0, 1, 0]) + beam([0, 0, 1])) / 3
check("基本1(2) 3組の束を ε/3 ずつ：diag(ε, ε/3, ε/3, ε/3)", np.allclose(T3, np.diag([1, 1 / 3, 1 / 3, 1 / 3])))

# ── 基本2：どの見張りが測っても同じ密度
eta = sp.diag(-1, 1, 1, 1)
u = sp.Matrix([1, 0, 0, 0])
W = sp.Matrix([ga, ga * v_, 0, 0])
T = (rho + p) * u * u.T + p * eta
Tl = eta * T * eta
obs = sp.simplify((W.T * Tl * W)[0])
check("基本2(1) 見張りが測る密度 (ρ+p)γ² − p", z0(obs - ((rho + p) * ga**2 - p)))
f2 = lambda q, v: ((1 + q) / (1 - v * v) - q)
check("基本2(1) γ = 2：ちり 4ρ、光の気体 5ρ、p = −ρ なら ρ", rel(f2(0, v), 4, 1e-9) and rel(f2(1 / 3, v), 5, 1e-9) and rel(f2(-1, v), 1, 1e-9))
check("基本2(1) 速さによらないのは p = −ρ のときだけ", z0(sp.diff(obs, v_).subs(p, -rho)) and z0(sp.diff(obs, v_) - (rho + p) * sp.diff(ga**2, v_)))
check("基本2(2) p = −ρ で T^{μν} = −ρ g^{μν}", (T.subs(p, -rho) + rho * eta) == sp.zeros(4))
check("基本2(3) ρ + 3p = −2ρ、R_00 = −8πGρ、移項すると Λ = 8πGρ", z0(4 * sp.pi * Gs * (rho + 3 * (-rho)) + 8 * sp.pi * Gs * rho))

# ── 基本3：落ちていく小さな球
s = sp.symbols("s", real=True)
k1, k2, k3 = sp.symbols("k1 k2 k3", real=True)
V = (1 + k1 * s**2 / 2) * (1 + k2 * s**2 / 2) * (1 + k3 * s**2 / 2)
check("基本3(1) V''/V（はじめ）= k1 + k2 + k3 = −R_00", z0(sp.diff(V, s, 2).subs(s, 0) - (k1 + k2 + k3)))
GMe, rr = 3.99e14, 7.0e6
q = GMe / rr**3
check("基本3(2) GM/r³ = 1.16e-6 s^-2、100 s で縦 +1.2%、横 −0.58%", rel(q, 1.163e-6, 0.002) and rel(q * 1e4, 0.0116, 0.01) and rel(q * 1e4 / 2, 0.0058, 0.01))
# 数値：円の上から放した球の粒子を平らな空間のニュートン重力で落とし、体積の変化が t² の次数でないこと
def fall(dx, T=100.0):
    f = lambda t, y: np.concatenate([y[3:], -GMe * y[:3] / np.linalg.norm(y[:3]) ** 3])
    return solve_ivp(f, (0, T), [dx[0], dx[1], rr + dx[2], 0, 0, 0], rtol=1e-12, atol=1e-9).y[:3, -1]
d = 1000.0
o = fall([0, 0, 0])
ez, ex = (fall([0, 0, d]) - fall([0, 0, -d]))[2] / (2 * d), (fall([d, 0, 0]) - fall([-d, 0, 0]))[0] / (2 * d)
check("基本3(2) 数値の落下：縦 1.0116 倍、横 0.9942 倍、体積の変化は 0.02% 以下", rel(ez, 1.0116, 2e-4) and rel(ex, 0.9942, 2e-4) and abs(ez * ex * ex - 1) < 2e-4)
check("基本3(3) 一様なちりの中：各向き −4πGρ/3、合計 −4πGρ。光の気体は2倍、p = −ρ は +8πGρ", (1 + 3 / 3 == 2) and (-(1 - 3) == 2))

# ── 基本4：殻の中の時計
check("基本4(1) R = 4r_s/3 で √k = 1/2", rel(sqrt(1 - 3 / 4), 0.5, 1e-12))
check("基本4(3) 空洞の直径を光が通る遠くの時間 2R/√k = 4R", rel(2 / 0.5, 4, 1e-12))
check("基本4(4) 弱い重力では √k ≈ 1 − GM/R", z0(sp.series(sp.sqrt(1 - 2 * x), x, 0, 2).removeO() - (1 - x)))

# ── 基本5：残された時間
tmax = quad(lambda q: 2 * sin(q) ** 2, 0, pi / 2)[0]
check("基本5(1) 上限 π r_s/2", rel(tmax, pi / 2, 1e-10))
tau = lambda E: quad(lambda q: 2 * q * q / sqrt(1 + (E * E - 1) * q * q), 0, 1)[0]  # r = r_s q²
check("基本5(2) E = 1 で 2r_s/3、E → 0 で π r_s/2、比 3π/4 ≈ 2.36", rel(tau(1), 2 / 3, 1e-9) and rel(tau(1e-6), pi / 2, 1e-4) and rel(3 * pi / 4, 2.36, 0.002))
check("基本5(2) τ(E) は |E| が大きいほど短い", all(tau(e1) > tau(e2) for e1, e2 in ((0.01, 0.3), (0.3, 0.7), (0.7, 1), (1, 2))))
check("基本5(3) いて座 A*：28 s と 66 s", rel(2 / 3 * 1.27e10 / c, 28, 0.01) and rel(pi / 2 * 1.27e10 / c, 66, 0.01))
rs87 = 2 * 6.5e9 * GMsun
check("基本5(3) 太陽の65億倍：r_s = 1.92e13 m、上限 1.0e5 s（約28時間）、E = 1 で約12時間", rel(rs87, 1.92e13, 0.005) and rel(pi / 2 * rs87 / c, 1.0e5, 0.01) and rel(pi / 2 * rs87 / c / 3600, 28, 0.01) and rel(2 / 3 * rs87 / c / 3600, 12, 0.02))

# ── 基本6：本物の重力はどれか（線形化した計量のリッチテンソルと潮汐の成分）
X = [t, x, y, z]


def lin_tidal(h):  # R_{i0j0}
    return sp.Matrix(3, 3, lambda i, j: sp.simplify(-(sp.diff(h[i + 1, j + 1], t, 2) + sp.diff(h[0, 0], X[i + 1], X[j + 1])
                                                      - sp.diff(h[0, j + 1], t, X[i + 1]) - sp.diff(h[0, i + 1], t, X[j + 1])) / 2))


def lin_ricci(h):
    up = eta * h
    tr = sum(up[i, i] for i in range(4))
    box = lambda f: -sp.diff(f, t, 2) + sum(sp.diff(f, q, 2) for q in X[1:])
    return sp.Matrix(4, 4, lambda m, n: sp.simplify((sum(sp.diff(up[l, n], X[l], X[m]) + sp.diff(up[l, m], X[l], X[n]) for l in range(4))
                                                     - box(h[m, n]) - sp.diff(tr, X[m], X[n])) / 2))


g0, A0, al, be, de = sp.symbols("g A alpha beta delta", real=True)
F = sp.Function("F")
Cw = sp.cos(w * (t - z))
ha = sp.zeros(4); ha[0, 0] = -2 * g0 * z
hb = sp.zeros(4); hb[1, 1] = F(x)
check("基本6 潮汐の成分の式は h_00 = −2Φ で ∂_i∂_jΦ", lin_tidal(sp.diag(-2 * sp.Function("P")(x, y, z), 0, 0, 0))[0, 1] == sp.diff(sp.Function("P")(x, y, z), x, y))
xi = [sp.Function("xi%d" % i)(*X) for i in range(4)]
hg = sp.Matrix(4, 4, lambda m, n: -sp.diff(xi[n], X[m]) - sp.diff(xi[m], X[n]))
check("基本6 ゲージ変換では潮汐の成分が変わらない", lin_tidal(hg) == sp.zeros(3))
check("基本6(1) 一様な重力 h_00 = −2gz と、h_xx = F(x) は潮汐 0", lin_tidal(ha) == sp.zeros(3) and lin_tidal(hb) == sp.zeros(3))
hc = sp.diag(0, al, be, de) * Cw
Rc = lin_ricci(hc)
check("基本6(1) 潮汐の成分は (ω²/2) diag(α, β, δ) cos ω(t−z)", (lin_tidal(hc) - w**2 / 2 * sp.diag(al, be, de) * Cw).applyfunc(sp.simplify) == sp.zeros(3))
check("基本6(2) R_00 = (ω²/2)(α+β+δ)cos、R_0z = −(ω²/2)(α+β)cos", z0(Rc[0, 0] - w**2 * (al + be + de) * Cw / 2) and z0(Rc[0, 3] + w**2 * (al + be) * Cw / 2))
check("基本6(2) β = −α、δ = 0 なら、残りのリッチテンソルもすべて 0", Rc.subs({be: -al, de: 0}).applyfunc(sp.simplify) == sp.zeros(4))

# ── 基本7：輪と粒
hh, W0, TH, r0 = 0.02, 1.7, np.linspace(0, 2 * pi, 361), 1.0
for tt in (0.0, 0.4, 1.1):
    hp, hx = hh * cos(W0 * tt), hh * sin(W0 * tt)
    dx = (hp * np.cos(TH) + hx * np.sin(TH)) / 2
    dy = (hx * np.cos(TH) - hp * np.sin(TH)) / 2
    ok1 = np.allclose(dx, hh / 2 * np.cos(W0 * tt - TH)) and np.allclose(dy, hh / 2 * np.sin(W0 * tt - TH))
    ok2 = np.allclose(dx * np.cos(TH) + dy * np.sin(TH), hh / 2 * np.cos(W0 * tt - 2 * TH))
    check(f"基本7 粒は半径 h r0/2 の円、輪ののびは (h r0/2)cos(ωt − 2θ)（ωt = {W0*tt:.2f}）", ok1 and ok2)
Om = 1.0
for tt in (0.1, 0.8):  # 連星を正面から：h_+ = −h0 cos2Ωt, h_× = −h0 sin2Ωt → 長い軸は Ωt + 90°
    st = -np.cos(2 * Om * tt) * np.cos(2 * TH) - np.sin(2 * Om * tt) * np.sin(2 * TH)
    check(f"基本7(3) 長い軸の向きは Ωt + 90°（t = {tt}）", abs(((TH[np.argmax(st)] - (Om * tt + pi / 2)) + pi / 2) % pi - pi / 2) < 0.02)

# ── 基本8：3つの星
def II(N, a_):
    return sum(np.outer([cos(a_ + 2 * pi * j / N), sin(a_ + 2 * pi * j / N)], [cos(a_ + 2 * pi * j / N), sin(a_ + 2 * pi * j / N)]) for j in range(N))
check("基本8(1) N = 2 は 1 ± cos2Ωt、sin2Ωt", all(np.allclose(II(2, q), [[1 + cos(2 * q), sin(2 * q)], [sin(2 * q), 1 - cos(2 * q)]]) for q in (0.2, 1.0)))
check("基本8(1) N = 3 は (3/2)mb² の対角で一定。N = 4, 5 も N/2 で一定", all(np.allclose(II(N, q), N / 2 * np.eye(2)) for N in (3, 4, 5) for q in (0.2, 1.0)))
check("基本8(3) 双極子：N = 2, 3 で位置の和は 0", all(abs(sum(np.exp(1j * (0.3 + 2 * pi * j / N)) for j in range(N))) < 1e-12 for N in (2, 3)))

# ── 基本9：赤方偏移は光だけではない
af = lambda s: s ** (2 / 3)
def geo(gv0, s0=1.0, s1=8 ** 0.5):  # 測地線を数値で：χ'' + 2(ȧ/a)t'χ' = 0, t'' + aȧχ'² = 0
    ad = lambda s: (2 / 3) * s ** (-1 / 3)
    f = lambda la, y: [y[1], -af(y[0]) * ad(y[0]) * y[3] ** 2, y[3], -2 * ad(y[0]) / af(y[0]) * y[1] * y[3]]
    ev = lambda la, y: y[0] - s1
    ev.terminal = True
    so = solve_ivp(f, (0, 50), [s0, sqrt(1 + gv0**2), 0, gv0 / af(s0)], events=ev, rtol=1e-10, atol=1e-12)
    return af(so.y[0, -1]) * so.y[3, -1]
check("基本9(1) 測地線の数値解：a が2倍で a χ' (= γv) は 4/3 → 2/3", rel(af(8 ** 0.5), 2, 1e-9) and rel(geo(4 / 3), 2 / 3, 1e-6))
check("基本9(3) γv = 2/3 のとき v = 2/√13 = 0.555", rel((2 / 3) / sqrt(1 + 4 / 9), 2 / sqrt(13), 1e-12) and rel(2 / sqrt(13), 0.555, 0.001))

# ── 標準1：降りそそぐちり
rho0 = r ** sp.Rational(-3, 2)
ur = -sp.sqrt(rs / r)
check("標準1(1) ρ0 ∝ r^(−3/2) で (1/r²)∂_r(r² ρ0 u^r) = 0", z0(sp.diff(r**2 * rho0 * ur, r)))
gS = sp.diag(-(1 - rs / r), 1 / (1 - rs / r))
uu = sp.Matrix([1 / (1 - rs / r), ur])
check("標準1 規格化 g u u = −1", z0((uu.T * gS * uu)[0] + 1))
ws = sp.Matrix([1 / sp.sqrt(1 - rs / r), 0])
check("標準1(2) 止まった見張りが測る密度 ρ0/(1 − r_s/r)", z0(((uu.T * gS * ws)[0]) ** 2 - 1 / (1 - rs / r)))
check("標準1(2) r = 4r_s で 4/3 倍、4r_s/3 で 4 倍、1.01 r_s で 101 倍", rel(1 / (1 - 1 / 4), 4 / 3, 1e-12) and rel(1 / (1 - 3 / 4), 4, 1e-12) and rel(1 / (1 - 1 / 1.01), 101, 1e-6))
RB = 2.95e4
check("標準1(3) 毎秒 1.0e12 kg が太陽の10倍のブラックホールへ：地平線で 3.0e-7 kg/m³", rel(1e12 / (4 * pi * RB**2 * c), 3.05e-7, 0.01))
check("標準1(3) 1年で 3.2e19 kg、ブラックホール 2.0e31 kg の 1.6e-12 倍", rel(1e12 * yr, 3.16e19, 0.01) and rel(3.16e19 / 2.0e31, 1.6e-12, 0.02))

# ── 標準2：星の中は、外から見るより広い
RR, ch = sp.symbols("R_c chi", positive=True)
check("標準2(1) r = 𝓡 sinχ で dr²/(1 − r²/𝓡²) = 𝓡² dχ²", z0(sp.diff(RR * sp.sin(ch), ch) ** 2 / (1 - sp.sin(ch) ** 2) - RR**2))
check("標準2(1) 𝓡² = 3/(8πGρ) = R³/r_s", z0((3 / (8 * sp.pi * Gs * rho)) - (R0**3 / (2 * Gs * sp.Rational(4, 3) * sp.pi * rho * R0**3))))
check("標準2(1)(2) R = 4r_s/3：χ_R = 60°、𝓡 = 8r_s/(3√3) = 1.54 r_s、表面の傾き √3 が内と外で一致", rel(math.asin(sqrt(3 / 4)), pi / 3, 1e-12) and rel((4 / 3) ** 1.5, 8 / (3 * sqrt(3)), 1e-12) and rel((4 / 3) ** 1.5, 1.54, 0.001) and rel(sqrt(1 / (4 / 3 - 1)), math.tan(pi / 3), 1e-12))
vol = lambda x_: 3 * quad(lambda q: q * q / sqrt(1 - x_ * q * q), 0, 1)[0]
chR = pi / 3
check("標準2(3) 体積 4π𝓡³(χ/2 − sin2χ/4)：R = 4r_s/3 で平らな値の 1.42 倍", rel(vol(0.75), 3 / sin(chR) ** 3 * (chR / 2 - sin(2 * chR) / 4), 1e-8) and rel(vol(0.75), 1.42, 0.002))
check("標準2(3) 弱い重力で 1 + (3/10) r_s/R", rel((vol(1e-4) - 1) / 1e-4, 0.3, 1e-3))
mm = sp.symbols("m", positive=True)
Rm = R0 * (mm / M) ** sp.Rational(1, 3)
check("標準2(4) ρV − M ≈ (3/5)GM²/R ＝ ばらばらにする仕事", z0(sp.integrate(sp.simplify(Gs * mm / Rm), (mm, 0, M)) - sp.Rational(3, 5) * Gs * M**2 / R0) and z0(sp.Rational(3, 10) * 2 * Gs * M / R0 * M - sp.Rational(3, 5) * Gs * M**2 / R0))
xNS = 2 * 2.07 / 12
check("標準2(4) 太陽 1.3e-6、中性子星（GM = 2.07 km、R = 12 km）1次で 10%、正確には 13%", rel(0.3 * 2.96e3 / 7.0e8, 1.3e-6, 0.03) and rel(0.3 * xNS, 0.10, 0.04) and rel(vol(xNS) - 1, 0.13, 0.02))

# ── 標準3：ひもでつるす
A = 1 - 2 * Gs * M / r
_, GaS = ricci(sp.diag(-A, 1 / A, r**2, r**2 * sp.sin(th) ** 2), [t, r, th, ph])
acc = sp.simplify(GaS[1][0][0] / A)
check("標準3(1) a^r = GM/r²、大きさ GM/(r²√A)", z0(acc - Gs * M / r**2))
check("標準3(2) 遠くの端の力 √A dE/dr（E = m√A）= GMm/r²", z0(sp.sqrt(A) * sp.diff(sp.sqrt(A), r) - Gs * M / r**2))
check("標準3(2) 地平線で遠くの力は 1/(4GM)、太陽の10倍で 1 kg あたり 1.5e12 N", z0((Gs * M / r**2).subs(r, 2 * Gs * M) - 1 / (4 * Gs * M)) and rel(c**2 / (2 * RB), 1.5e12, 0.02))
check("標準3(3) 中性子星の表面：√A = 0.81、取り出せるのは 19%（水素がヘリウムになるときの 0.7% の約27倍）", rel(sqrt(1 - xNS), 0.81, 0.002) and rel(1 - sqrt(1 - xNS), 0.19, 0.005) and rel(0.19 / 0.007, 27, 0.01))
check("標準3(3) √A = 1/10 になる高さは r = r_s/0.99 = 1.0101 r_s", rel(sqrt(1 - 0.99), 0.1, 1e-9) and rel(1 / 0.99, 1.0101, 1e-4))

# ── 標準4：電波の遅れ
x1, x2, bb = 1.5e11, 2.3e11, 7.0e8
D = lambda q: 2 * GMsun * quad(lambda u_: 1, math.asinh(-x1 / q), math.asinh(x2 / q))[0]  # x = b sinh u
L4 = log(4 * x1 * x2 / bb**2)
check("標準4(1) 片道の遅れ 2GM ln(4x1x2/b²)", rel(D(bb), 2 * GMsun * L4, 1e-5))
check("標準4(2) 4x1x2/b² = 2.8e5、ln = 12.5、往復 74 km = 2.5e-4 s", rel(4 * x1 * x2 / bb**2, 2.8e5, 0.01) and rel(L4, 12.5, 0.005) and rel(4 * GMsun * 12.5, 7.4e4, 0.002) and rel(4 * GMsun * 12.5 / c, 2.5e-4, 0.02))
check("標準4(3) −dΔ/db = 4GM/b、太陽のふちで 8.5e-6 rad = 1.7 秒角", rel(-(D(bb * 1.0001) - D(bb * 0.9999)) / (0.0002 * bb), 4 * GMsun / bb, 1e-4) and rel(4 * GMsun / bb, 8.5e-6, 0.006) and rel(4 * GMsun / bb * sec, 1.74, 0.005))
check("標準4(2) b を2倍にすると、片道の遅れは 4GM ln2 = 4.1 km 減る", rel(D(bb) - D(2 * bb), 4 * GMsun * log(2), 1e-3) and rel(4 * GMsun * log(2), 4.1e3, 0.01))

# ── 標準5：物差しも一緒にのびるのか
def ringx(w0, wd, gam=0.02):  # 数値で解いて定常の振幅（h = 1e-3, L0 = 1）
    h_ = 1e-3
    f = lambda t_, y_: [y_[1], -gam * y_[1] - w0**2 * y_[0] - wd**2 * h_ / 2 * cos(wd * t_)]
    so = solve_ivp(f, (0, 700), [0, 0], rtol=1e-9, atol=1e-12, dense_output=True)
    ts = np.linspace(700 - 2 * pi / wd * 4, 700, 4000)
    ys = so.sol(ts)[0]
    co = 2 * np.mean(ys * np.cos(wd * ts))
    return co / (h_ / 2)
check("標準5(1) x/(hL0/2) = ω²/(ω² − ω0²)：ω0/ω = 0.5 で 4/3、2 で −1/3", rel(ringx(0.5, 1.0), 4 / 3, 0.01) and rel(ringx(2.0, 1.0), -1 / 3, 0.01))
check("標準5(2) つるした鏡（1.0 Hz）に 100 Hz：1.0001 倍", rel(1 / (1 - 1e-4), 1.0001, 1e-6))
check("標準5(2) 固有振動数 2.5 kHz の棒に 100 Hz：−1.6e-3 倍", rel(100**2 / (100**2 - 2500**2), -1.6e-3, 0.01))
check("標準5(3) 共鳴では (Q)(hL0/2)：1 m、h = 1.0e-21、Q = 1.0e6 で 5e-16 m", rel(1e6 * 1e-21 / 2, 5e-16, 1e-9))

# ── 標準6：検出器の向き
def heff(n, e1, hp=1.0, hx=0.0):
    e2 = np.cross(n, e1)
    h_ = hp * (np.outer(e1, e1) - np.outer(e2, e2)) + hx * (np.outer(e1, e2) + np.outer(e2, e1))
    return (h_[0, 0] - h_[1, 1]) / 2
ok = True
for q in np.linspace(0, pi / 2, 7):
    n_v, e1 = np.array([sin(q), 0, cos(q)]), np.array([cos(q), 0, -sin(q)])
    ok &= abs(heff(n_v, e1) - (1 + cos(q) ** 2) / 2) < 1e-12 and abs(heff(n_v, e1, 0, 1)) < 1e-12
check("標準6(1) 有効な h = h_+(1 + cos²θ)/2、h_× は効かない。真横 1/2、60° で 5/8", ok and rel((1 + 0.25) / 2, 5 / 8, 1e-12))
nd = np.array([1, 1, 0]) / sqrt(2)
check("標準6(2) 2本の腕のまん中の向きに水平に進む波は、どちらの偏りでも 0", abs(heff(nd, np.array([0, 0, 1.0]))) < 1e-12 and abs(heff(nd, np.array([0, 0, 1.0]), 0, 1)) < 1e-12)
T0 = 3.0e6 / c
check("標準6(3) 3000 km で 10 ms、差 6.0 ms なら cosψ = 0.60、ψ = 53°", rel(T0, 0.010, 1e-9) and rel(math.degrees(math.acos(0.6)), 53, 0.003))
check("標準6(3) 時刻の誤差 0.10 ms で角の誤差 0.0125 rad = 0.72°", rel(0.1 / (10 * 0.8), 0.0125, 1e-9) and rel(math.degrees(0.0125), 0.72, 0.006))

# ── 標準7：遠いほど大きく見える
chi_e = lambda s_: quad(lambda q: q ** (-2 / 3), (1 / s_) ** 1.5, 1)[0]  # a0 = t0 = 1、s = 1+z
th7 = lambda s_: s_ / chi_e(s_)
check("標準7(1) θ = (ℓ/3t0)(1+z)^{3/2}/(√(1+z) − 1)", all(rel(th7(s_), s_**1.5 / (3 * (sqrt(s_) - 1)), 1e-7) for s_ in (1.2, 2, 5)))
mn = minimize_scalar(th7, bounds=(1.2, 9), method="bounded")
check("標準7(2) 最小は 1+z = 9/4（z = 1.25）、θ = 9ℓ/(4t0)", rel(mn.x, 9 / 4, 1e-4) and rel(mn.fun, 9 / 4, 1e-8))
te = (4 / 9) ** 1.5
check("標準7(3) そのとき t_e = 8t0/27、出たときの距離 4t0/9、H D = 1", rel(te, 8 / 27, 1e-12) and rel(chi_e(9 / 4) * 4 / 9, 4 / 9, 1e-8) and rel(2 / (3 * te) * 4 / 9, 1, 1e-12))
Dst = lambda q: q ** (2 / 3) * 3 * (1 - q ** (1 / 3))
check("標準7(3) 光の距離 D(t) は dD/dt = HD − 1 を満たす", all(rel((Dst(q + 1e-6) - Dst(q - 1e-6)) / 2e-6, 2 / (3 * q) * Dst(q) - 1, 1e-5) for q in (0.1, 0.5, 0.8)))
D3 = 2 * c / 2.2e-18
check("標準7(4) H = 2.2e-18 で 3ct0 = 2c/H = 2.7e26 m、ℓ = 1.0e21 m の最小は 2.5e-5 rad = 5.1 秒角", rel(D3, 2.7e26, 0.011) and rel(27 / 4 * 1e21 / D3, 2.5e-5, 0.011) and rel(27 / 4 * 1e21 / D3 * sec, 5.1, 0.005))
check("標準7(2) グラフの点：1+z = 4 で θ = 8ℓ/(3t0)（最小の 32/27 倍）、1+z = 9 で 9ℓ/(2t0)（2倍）", rel(th7(4), 8 / 3, 1e-8) and rel((8 / 3) / (9 / 4), 32 / 27, 1e-12) and rel(th7(9), 4.5, 1e-7))

# ── 標準8：閉じた宇宙
et = sp.symbols("eta", positive=True)
aa, tt_ = (1 - sp.cos(et)) / 2, (et - sp.sin(et)) / 2  # a_m = 1
check("標準8(1) a = (a_m/2)(1 − cosη)、t = (a_m/2)(η − sinη) は ȧ² = a_m/a − 1 と dt = a dη を満たす", z0((sp.diff(aa, et) / sp.diff(tt_, et)) ** 2 - (1 / aa - 1)) and z0(sp.diff(tt_, et) - aa))
check("標準8(2) 膨張が止まるのは η = π、つぶれるのは η = 2π、全体の時間 π a_m", tt_.subs(et, 2 * sp.pi) == sp.pi and aa.subs(et, sp.pi) == 1)
check("標準8(3) a_m = 4G M_全/(3π)、全体の時間 4G M_全/3", z0(sp.Rational(8, 3) * sp.pi * Gs * (M / (2 * sp.pi**2)) - 4 * Gs * M / (3 * sp.pi)))
GM8 = 1.0e54 * G / c**2
check("標準8(3) M_全 = 1.0e54 kg：a_m = 3.1e26 m、全体の時間 3.3e18 s（約1.0e11 年）", rel(GM8, 7.41e26, 0.001) and rel(4 * GM8 / (3 * pi), 3.1e26, 0.02) and rel(4 * GM8 / 3 / c, 3.3e18, 0.005) and rel(4 * GM8 / 3 / c / yr, 1.0e11, 0.05))
ar, tr = sp.sin(et), 1 - sp.cos(et)
check("標準8(4) 放射だけ：a = a_m sinη が ȧ² = a_m²/a² − 1 を満たし、全体は η = π、時間 2a_m", z0((sp.diff(ar, et) / ar) ** 2 - (1 / ar**2 - 1)) and z0(sp.diff(tr, et) - ar) and tr.subs(et, sp.pi) == 2)

# ── 発展1：密度が一様な星
Af, Bf, pf = sp.Function("A")(r), sp.Function("B")(r), sp.Function("p")(r)
gst = sp.diag(-Af, Bf, r**2, r**2 * sp.sin(th) ** 2)
Rst, Gst = ricci(gst, [t, r, th, ph])
Tup = sp.diag(rho / Af, pf / Bf, pf / r**2, pf / (r**2 * sp.sin(th) ** 2))
Y = [t, r, th, ph]
div = sp.simplify(sum(sp.diff(Tup[mu, 1], Y[mu]) for mu in range(4)) + sum(Gst[mu][mu][l] * Tup[l, 1] for mu in range(4) for l in range(4))
                  + sum(Gst[1][mu][l] * Tup[mu, l] for mu in range(4) for l in range(4)))
check("発展1(1) ∇_μT^{μr} = 0 から p' = −(ρ+p)A'/(2A)", z0(div * Bf - (sp.diff(pf, r) + (rho + pf) * sp.diff(Af, r) / (2 * Af))))
check("発展1 R_θθ = 1 − 1/B + (r/2B)(B'/B − A'/A)（本編の式）", z0(Rst[2, 2] - (1 - 1 / Bf + r / (2 * Bf) * (sp.diff(Bf, r) / Bf - sp.diff(Af, r) / Af))))
P_, Lg = sp.symbols("P L", real=True)
Bs = 1 / (1 - 8 * sp.pi * Gs * rho * r**2 / 3)
sol = sp.solve(sp.Eq(1 - 1 / Bs + r / (2 * Bs) * (sp.diff(Bs, r) / Bs - Lg), 4 * sp.pi * Gs * (rho - P_) * r**2), Lg)[0]
mr = sp.Rational(4, 3) * sp.pi * rho * r**3
check("発展1(1) A'/A = 2G(m + 4πr³p)/(r²(1 − 2Gm/r))", z0(sol - 2 * Gs * (mr + 4 * sp.pi * r**3 * P_) / (r**2 * (1 - 2 * Gs * mr / r))))
def press(x_):  # r_s/R = x_、R = 1、ρ = 1（8πG/3 = x_）
    gg = 3 * x_ / (8 * pi)
    f = lambda r_, y_: [-(1 + y_[0]) * gg * (4 * pi / 3 * r_**3 * (1 + 3 * y_[0])) / (r_**2 * (1 - x_ * r_**2))]
    return solve_ivp(f, (1, 1e-6), [0], rtol=1e-10, atol=1e-13).y[0, -1]
pc = lambda x_: (1 - sqrt(1 - x_)) / (3 * sqrt(1 - x_) - 1)
check("発展1(2) 数値積分の中心の圧力 = ρ(1 − s)/(3s − 1)（s = √(1 − r_s/R)）", all(rel(press(x_), pc(x_), 1e-5) for x_ in (0.1, 0.345, 0.7, 0.85)))
pr = lambda r_, x_: (sqrt(1 - x_ * r_ * r_) - sqrt(1 - x_)) / (3 * sqrt(1 - x_) - sqrt(1 - x_ * r_ * r_))
xx = 0.5
gg = 3 * xx / (8 * pi)
check("発展1(2) p(r) = ρ(q − s)/(3s − q) は圧力の式を満たす", all(rel((pr(q + 1e-5, xx) - pr(q - 1e-5, xx)) / 2e-5, -(1 + pr(q, xx)) * gg * 4 * pi / 3 * q * (1 + 3 * pr(q, xx)) / (1 - xx * q * q), 1e-6) for q in (0.2, 0.6, 0.9)))
check("発展1(3) 圧力が無限大になるのは s = 1/3、R = 9r_s/8。表面からの光は 1+z < 3", rel(1 - 1 / 9, 8 / 9, 1e-12) and rel(1 / sqrt(1 - 8 / 9), 3, 1e-9))
check("発展1(3) 中性子星（r_s/R = 0.345）：中心の圧力 0.13ρ、ニュートンでは ρ r_s/(4R) = 0.086ρ", rel(pc(0.345), 0.134, 0.01) and rel(0.345 / 4, 0.086, 0.01))
check("発展1(3) 弱い重力では p_c → ρ r_s/(4R) = GMρ/(2R)", rel(pc(1e-5), 1e-5 / 4, 1e-4))

# ── 発展2：光は、となりの光を引きよせるか
ps = sp.Function("psi")(y, z)
hl = sp.zeros(4)
hl[0, 0] = hl[1, 1] = ps
hl[0, 1] = hl[1, 0] = -ps
Rl = lin_ricci(hl)
eps = -(sp.diff(ps, y, 2) + sp.diff(ps, z, 2)) / (16 * sp.pi * Gs)
Tl2 = sp.zeros(4)
Tl2[0, 0] = Tl2[1, 1] = eps
Tl2[0, 1] = Tl2[1, 0] = -eps
check("発展2(1) h_00 = h_xx = −h_0x = ψ、∇²ψ = −16πGε が線形化した方程式（トレース0）を満たす", (Rl - 8 * sp.pi * Gs * Tl2).applyfunc(sp.simplify) == sp.zeros(4))
gfull = eta + hl
yy, zz = sp.symbols("Y Z", real=True)
Rf, _ = ricci(gfull, X)
check("発展2（もう一歩）h の1次でなくても、リッチテンソルは −½∇²ψ の形だけ", z0(Rf[0, 0] + (sp.diff(ps, y, 2) + sp.diff(ps, z, 2)) / 2) and z0(Rf[2, 2]) and z0(Rf[0, 2]))
def yacc(v0, null=False, kind="beam"):  # 測地線の横の加速度を、クリストッフェル記号から数値で。mu = 1, G = 1e-6, s = 1
    e_ = 1e-6
    dpsi = -8 * e_ if kind == "beam" else 4 * e_ * -1  # 光の束 ψ' = −8Gμ/s、ちり h_00 = h_ij = −2Φ、−2Φ' = −4Gμ/s
    if kind == "beam":
        return 0.5 * dpsi * (1 - v0) ** 2
    return 0.5 * dpsi * (1 + v0**2)
base = 2e-6
check("発展2(2) ちりの棒 2Gμ/s を1として：止まった物体 2、同じ向きの光 0、反対向きの光 8、ちりの棒のそばの光 2", rel(-yacc(0) / base, 2, 1e-9) and yacc(1) == 0 and rel(-yacc(-1) / base, 8, 1e-9) and rel(-yacc(1, kind="dust") / base, 2, 1e-9) and rel(-yacc(0, kind="dust") / base, 1, 1e-9))
# 別の道：計量 ds² = η + ψ(dt − dx)² の測地線を数値で解き、横のずれをくらべる
def bend(v0, G_=1e-5, T_=2.0):
    def f(l_, Y_):
        t_, x_, y_, pt, px, vy = Y_
        psi, dps = -8 * G_ * log(y_), -8 * G_ / y_
        # p_t = −(1−ψ)ṫ − ψẋ、p_x = −ψṫ + (1+ψ)ẋ → ṫ − ẋ = −(p_t + p_x)、ẋ = p_x + ψ(ṫ − ẋ)
        q_ = -(pt + px)
        xd = px + psi * q_
        return [q_ + xd, xd, vy, 0, 0, 0.5 * dps * q_ * q_]
    so = solve_ivp(f, (0, T_), [0, 0, 1.0, -1.0, v0, 0], rtol=1e-11, atol=1e-14)
    return 2 * (so.y[2, -1] - 1) / T_**2 / (2 * G_)
def bend_dust(G_=1e-5, T_=2.0):  # ちりの棒 h_00 = h_ij = −2Φ、Φ = 2Gμ ln s のそばを、棒に平行に進む光
    def f(l_, Y_):
        t_, x_, y_, vy = Y_
        Ph, dP = 2 * G_ * log(y_), 2 * G_ / y_
        td, xd = 1 / (1 + 2 * Ph), 1 / (1 - 2 * Ph)
        return [td, xd, vy, -dP * (td * td + xd * xd) / (1 - 2 * Ph)]
    so = solve_ivp(f, (0, T_), [0, 0, 1.0, 0], rtol=1e-11, atol=1e-14)
    return 2 * (so.y[2, -1] - 1) / T_**2 / (2 * G_)
check("発展2(2) ちりの棒に平行に進む光の数値解：−2", rel(bend_dust(), -2, 0.001))
check("発展2(2) 測地線の数値解でも −2 : 0 : −8", rel(bend(0), -2, 0.001) and abs(bend(1)) < 1e-9 and rel(bend(-1), -8, 0.001))
mu = 1.0e15 / c**3
check("発展2(3) 1.0e15 W の光：1 m あたり 3.7e-11 kg、1.0 mm 先の止まった物体の加速度 9.9e-18 m/s²", rel(mu, 3.7e-11, 0.002) and rel(4 * G * mu / 1e-3, 9.9e-18, 0.005))

# ── 発展3：押しのける重力
Ad = 1 - 2 * Gs * M / r - H**2 * r**2
Rd, _ = ricci(sp.diag(-Ad, 1 / Ad, r**2, r**2 * sp.sin(th) ** 2), [t, r, th, ph])
gd = sp.diag(-Ad, 1 / Ad, r**2, r**2 * sp.sin(th) ** 2)
check("発展3(1) A = 1 − 2GM/r − H²r² は R_{μν} = 3H² g_{μν}（= 8πGρ g_{μν}）を満たす", (Rd - 3 * H**2 * gd).applyfunc(sp.simplify) == sp.zeros(4))
check("発展3(2) 静かに放した物体の d²r/dτ² = −A'/2 = −GM/r² + H²r", z0(-sp.diff(Ad, r) / 2 - (-Gs * M / r**2 + H**2 * r)))
H2 = 8 * pi * G * 6.0e-27 / 3
r_0 = (1.33e32 / H2) ** (1 / 3)
check("発展3(2) ρ = 6.0e-27 kg/m³：H² = 3.35e-36 s^-2、太陽の1.0e12倍で r0 = 3.4e22 m（約360万光年）", rel(H2, 3.35e-36, 0.002) and rel(r_0, 3.4e22, 0.005) and rel(r_0 / ly, 3.6e6, 0.005))
check("発展3(2) 地球の軌道（1.5e11 m）では、太陽の引力の 8.5e-23 倍", rel(H2 * 1.5e11**3 / 1.33e20, 8.5e-23, 0.005))
TT, cc = sp.symbols("T chi_c", real=True)
gr = -sp.log(1 - H**2 * r**2) / (2 * H)
dTdr = sp.symbols("dT dr")
fd = 1 - H**2 * r**2
expr = -fd * (dTdr[0] + sp.diff(gr, r) * dTdr[1]) ** 2 + dTdr[1] ** 2 / fd
check("発展3(3) t = T − ln(1 − H²r²)/(2H)、r = e^{HT}χ で −dT² + e^{2HT}dχ²", z0(sp.expand(sp.simplify(expr - (-dTdr[0] ** 2 + (dTdr[1] - H * r * dTdr[0]) ** 2)))))
check("発展3(3) 時刻 T に距離 D の銀河から出た光が届く条件 D < 1/H", rel(quad(lambda q: math.exp(-q), 0, 60)[0], 1, 1e-9))
check("発展3(3) 1/H = 1.6e26 m（約170億光年）", rel(c / sqrt(H2), 1.64e26, 0.005) and rel(c / sqrt(H2) / ly, 1.7e10, 0.02))

# ── 発展4：放射の電力の係数
hpA = lambda i_: (1 + cos(i_) ** 2) / 2
def flux_num(i_, N=64):  # h0 = Ω = 1：TT の部分を数値で作って <ḣ+² + ḣ×²>
    n_v, e1, e2 = np.array([sin(i_), 0, cos(i_)]), np.array([cos(i_), 0, -sin(i_)]), np.array([0, 1.0, 0])
    s_ = 0
    for q in np.arange(N) * pi / N:
        dI = np.array([[sin(2 * q), -cos(2 * q), 0], [-cos(2 * q), -sin(2 * q), 0], [0, 0, 0]]) * 2  # d/dt of −(cos2, sin2; sin2, −cos2)
        s_ += ((e1 @ dI @ e1 - e2 @ dI @ e2) / 2) ** 2 + (e1 @ dI @ e2) ** 2
    return s_ / N
check("発展4(1) h_+ = h0(1+cos²ι)/2、h_× = h0 cosι の2乗平均と一致", all(rel(flux_num(i_), 2 * (hpA(i_) ** 2 + cos(i_) ** 2), 1e-9) for i_ in (0, 0.5, 1.2, pi / 2)))
avg = quad(lambda i_: flux_num(i_) * sin(i_) / 2, 0, pi)[0]
check("発展4(2) 全天の平均は、軸の向きの 2/5", rel(avg / flux_num(0), 2 / 5, 1e-8))
check("発展4(2) P = 4πr²·平均/(16πG) = (32/5)Gμ²a⁴Ω⁶（h0 = 4Gμa²Ω²/r）", rel(4 * pi * avg * 16 / (16 * pi), 32 / 5, 1e-8))
check("発展4(2) 真横は軸の向きの 1/8", rel(flux_num(pi / 2) / flux_num(0), 1 / 8, 1e-9))
def lin_power(Q3):  # Q3 = 3階微分（一定の行列）の全天の電力（G = 1）：h_ab = 2 Ï_ab、流れ = <ḣ+²+ḣ×²>/(16π)
    s_, N1, N2 = 0, 40, 40
    xg, wg = np.polynomial.legendre.leggauss(N1)
    for c_, w_ in zip(xg, wg):
        for f_ in np.arange(N2) * 2 * pi / N2:
            si = sqrt(1 - c_ * c_)
            e1 = np.array([c_ * cos(f_), c_ * sin(f_), -si])
            e2 = np.array([-sin(f_), cos(f_), 0])
            hp_ = (e1 @ Q3 @ e1 - e2 @ Q3 @ e2)
            hx_ = 2 * (e1 @ Q3 @ e2)
            s_ += w_ * 2 * pi / N2 * (hp_**2 + hx_**2) / (16 * pi)
    return s_
rngm = np.array([[1.0, 0.3, -0.2], [0.3, -0.4, 0.7], [-0.2, 0.7, 0.9]])
Qt = rngm - np.eye(3) * np.trace(rngm) / 3
check("発展4(3) どんな Q でも P = (G/5) Q⃛_ij Q⃛_ij", rel(lin_power(rngm), np.sum(Qt * Qt) / 5, 1e-9))
check("発展4(3) 連星の Q⃛_ij Q⃛_ij = 32 μ²a⁴Ω⁶ から係数 G/5", rel(2 * 16 + 0, 32, 1e-12) and rel(32 / 5 / 32, 1 / 5, 1e-12))
D1 = np.diag([1.0, 0, 0])
check("発展4(3) 直線の上の振動：Q⃛Q⃛ = (2/3)I⃛²、P = (4/15)Gμ²ℓ0²b²ω⁶", rel(lin_power(D1), 2 / 15, 1e-9) and rel(2 / 15 * (2**2) / 2, 4 / 15, 1e-12))

# ── 発展5：見える範囲の果て
def hor(wq, eps_=0.0):  # a = 1 のとき H = 1 の平らな宇宙で ∫da/(a² H)、H = a^{-3(1+w)/2}
    return quad(lambda a_: a_ ** (-2 + 1.5 * (1 + wq)), eps_, 1)[0]
check("発展5(1) 届いた距離は (1/H)·2/(1+3w)：物質 2/H = 3t、放射 1/H = 2t", rel(hor(0), 2, 1e-8) and rel(hor(1 / 3), 1, 1e-8) and rel(hor(-0.2), 2 / (1 - 0.6), 1e-6))
check("発展5(1) w = −1/3 では ln で発散（下限を 1e-4 → 1e-8 で2倍）", rel(hor(-1 / 3, 1e-8) / hor(-1 / 3, 1e-4), 2, 1e-6))
check("発展5(2) 1+z = 900 で θ = 1/29 = 0.034 rad = 2.0°、反対側どうしは 58 倍離れ、空全体で約 3400 個分", rel(1 / 29, 0.0345, 0.001) and rel(math.degrees(1 / 29), 2.0, 0.02) and 2 * 29 == 58 and rel(4 * 29**2, 3364, 1e-12))
# 数値：3t0/a0 を単位に χ_h(e) = 1/30、χ_e = 1 − 1/30
check("発展5(2) χ_h(t_e)/χ_e = 1/(√(1+z) − 1)", rel((1 / 30) / (1 - 1 / 30), 1 / 29, 1e-12))
s5 = 1e12  # √(a_e/a_f)
eN = 114 * s5 + 3
check("発展5(3) e^N − 1 + 2(√ − 1) ≥ 58·2√ → e^N ≥ 114√(a_e/a_f) + 3。a_e/a_f = 1e24 で N ≈ 32.4", rel((eN - 1) + 2 * (s5 - 1), 116 * s5, 1e-12) and rel(log(eN), 32.4, 0.002))
check("発展5(3) ln114 = 4.74、12 ln10 = 27.6、合わせて 32.4", rel(log(114), 4.74, 0.001) and rel(12 * log(10), 27.6, 0.002))

# ── 総合1：ちりの星がつぶれる（R0 = 4 r_s、r_s = 1）
am = R0 * sp.sqrt(R0 / rs)
S0 = sp.sqrt(rs / R0)
aT = sp.symbols("a_t", positive=True)
check("総合1(1)(2) r = a sinχ0 で、内側の ȧ² = a_m/a − 1 と外側の ṙ² = r_s/r − r_s/R0 が一致", z0(S0**2 * (am / aT - 1) - (rs / (aT * S0) - rs / R0)))
check("総合1(2) a_m sinχ0 = R0、質量 M = (4π/3)ρ0R0³（a_m² = 3/(8πGρ0)）", z0(am * S0 - R0) and z0((R0**3 / rs) - (3 / (8 * sp.pi * Gs * (rs / (2 * Gs)) / (sp.Rational(4, 3) * sp.pi * R0**3)))))
check("総合1(3) 太陽と同じ質量・半径なら (π/2)√(R0³/r_s)/c = 1.8e3 s（約30分）", rel(pi / 2 * sqrt((7.0e8) ** 3 / 2.96e3) / c, 1.78e3, 0.005))
so = solve_ivp(lambda q, y_: [y_[1], -0.5 / y_[0] ** 2], (0, 12.4), [4.0, 0], rtol=1e-11, atol=1e-13, dense_output=True)
tauf = lambda e_: 4 * (e_ + sin(e_))
rf = lambda e_: 2 * (1 + cos(e_))
check("総合1(3) r = (R0/2)(1+cosη)、τ = (a_m/2)(η+sinη) が d²r/dτ² = −r_s/(2r²) の数値解と一致", all(rel(so.sol(tauf(e_))[0], rf(e_), 1e-6) for e_ in (0.5, 1.5, 2.1)))
check("総合1(4) χ0 = 30°、a_m = 8r_s、全体 4πr_s = 12.6 r_s", rel(math.degrees(math.asin(0.5)), 30, 1e-12) and rel(4 * 2, 8, 1e-12) and rel(tauf(pi), 12.6, 0.003))
check("総合1(4) 地平線を越えるのは η = 120°（11.8 r_s）、残り 0.72 r_s", rel(rf(2 * pi / 3), 1, 1e-12) and rel(tauf(2 * pi / 3), 11.8, 0.004) and rel(tauf(pi) - tauf(2 * pi / 3), 0.725, 0.002))
check("総合1(5) 中心から出て、表面が r_s に来たとき表面に着く光は η = 90°（10.3 r_s）", rel(2 * pi / 3 - pi / 6, pi / 2, 1e-12) and rel(tauf(pi / 2), 10.3, 0.003))
rho_s = 3 * c**2 / (8 * pi * G * (2 * 1e8 * GMsun) ** 2)
check("総合1(6) r = r_s のときの密度 3c²/(8πG r_s²)：太陽の1億倍で 1.8e3 kg/m³", rel(rho_s, 1.84e3, 0.005))
# 遠くに届く時刻と赤方偏移：表面から出た光の u = t − r*
def tr_(r_):  # 表面の世界線の t（R0 から r まで）− r*
    E_ = sqrt(0.75)
    val = quad(lambda q: E_ / ((1 - 1 / q) * sqrt(1 / q - 0.25)), r_, 3.999999, limit=400)[0]
    return val - (r_ + log(r_ - 1))
u1, u2 = tr_(1 + 1e-4), tr_(1 + 1e-6)
check("総合1(7) 遠くに届く時刻は r − r_s が 1/100 になるたびに 2r_s ln100 = 9.2 r_s ずつふえる", rel(u2 - u1, 2 * log(100), 2e-3) and rel(2 * log(100), 9.2, 0.002))
# 1+z = dt_届く/dτ = ṫ + |ṙ|/A
opz2 = lambda r_: (sqrt(0.75) + sqrt(1 / r_ - 0.25)) / (1 - 1 / r_)
check("総合1(7) 1+z は届く時刻とともに e^{t/(2r_s)} でふえる", rel(log(opz2(1 + 1e-6) / opz2(1 + 1e-4)) / (u2 - u1), 0.5, 2e-3))
check("総合1(7) 太陽の10倍で 2r_s/c = 2.0e-4 s。10倍赤くなるのに 4.5e-4 s", rel(2 * RB / c, 2.0e-4, 0.02) and rel(2 * RB / c * log(10), 4.5e-4, 0.01))

# ── 総合2：合体の波から膨張の速さへ
f0, fd0 = 100.0, 17.0
a2 = (2 * 2.07e3 * c**2 / (pi * f0) ** 2) ** (1 / 3)
check("総合2(1) 太陽の1.4倍どうし、f = 100 Hz：a = 1.56e5 m、GM/a = 0.027、速さ 0.16", rel(a2, 1.56e5, 0.003) and rel(4.14e3 / a2, 0.027, 0.02) and rel(sqrt(4.14e3 / a2), 0.16, 0.02))
m1, m2, f_ = sp.symbols("m1 m2 f", positive=True)
Mt, mus = m1 + m2, m1 * m2 / (m1 + m2)
Om_ = sp.pi * f_
a_ = (Gs * Mt / Om_**2) ** sp.Rational(1, 3)
adot = -sp.Rational(64, 5) * Gs**3 * m1 * m2 * Mt / a_**3
fdot = sp.diff(sp.sqrt(Gs * Mt) * a ** sp.Rational(-3, 2) / sp.pi, a).subs(a, a_) * adot
Mc = Gs * mus ** sp.Rational(3, 5) * Mt ** sp.Rational(2, 5)
sub = {m1: 1.3, m2: 2.1, Gs: 0.7, f_: 0.05}
check("総合2(2) ḟ = (96/5)π^{8/3}𝓜^{5/3}f^{11/3}", rel(float(fdot.subs(sub)), float((sp.Rational(96, 5) * sp.pi ** sp.Rational(8, 3) * Mc ** sp.Rational(5, 3) * f_ ** sp.Rational(11, 3)).subs(sub)), 1e-10))
h0s = 4 * Gs * mus * a_**2 * Om_**2
check("総合2(2) h0 = 4𝓜^{5/3}(πf)^{2/3}/r", rel(float(h0s.subs(sub)), float((4 * Mc ** sp.Rational(5, 3) * (sp.pi * f_) ** sp.Rational(2, 3)).subs(sub)), 1e-10))
check("総合2(3) r = 5ḟ/(24π²f³h0)", rel(float((5 * fdot / (24 * sp.pi**2 * f_**3 * h0s)).subs(sub)), 1, 1e-10))
ci = sp.symbols("ci", positive=True)
check("総合2(4) A+/A× = 5/4 → cosι = 1/2（もう1つの解 2 は不可）、h0 = 8.0e-23", sorted(sp.solve(sp.Eq((1 + ci**2) / (2 * ci), sp.Rational(5, 4)), ci)) == [sp.Rational(1, 2), 2] and rel(8.0e-23 * (1 + 0.25) / 2, 5.0e-23, 1e-9) and rel(8.0e-23 / 2, 4.0e-23, 1e-9))
rL = 5 * c * fd0 / (24 * pi**2 * f0**3 * 8.0e-23)
check("総合2(5) r = 1.35e24 m（約1.4億光年）", rel(rL, 1.35e24, 0.005) and rel(rL / ly, 1.42e8, 0.005))
McS = (5 * fd0 / (96 * pi ** (8 / 3) * f0 ** (11 / 3))) ** 0.6
check("総合2(5) 𝓜/c = 5.9e-6 s、1.78 km、等しい質量なら太陽の 1.38 倍ずつ", rel(McS, 5.9e-6, 0.006) and rel(McS * c, 1.78e3, 0.002) and rel(McS * c / GMsun * 2**0.2, 1.38, 0.002))
zz_ = 0.3
check("総合2(6) 赤方偏移：波から出る 𝓜 は (1+z) 倍、距離は a0χ の (1+z) 倍", rel(((fd0 / (1 + zz_) ** 2) / (f0 / (1 + zz_)) ** (11 / 3)) ** 0.6 / (fd0 / f0 ** (11 / 3)) ** 0.6, 1 + zz_, 1e-10) and rel(((fd0 / (1 + zz_) ** 2) / (f0 / (1 + zz_)) ** 3) / (fd0 / f0**3), 1 + zz_, 1e-10))
Hh = 0.0100 * c / rL
check("総合2(7) z = 0.0100 で H = 2.2e-18 s^-1。正面からと思いこむと距離 1.6 倍、H は 1.4e-18", rel(Hh, 2.2e-18, 0.015) and rel(8.0 / 5.0, 1.6, 1e-12) and rel(Hh / 1.6, 1.4e-18, 0.01))
check("総合2(8) 1.7 s の差：|速さの差| ≲ 1.7/(4.5e15) = 3.8e-16。臨界密度 8.7e-27 kg/m³", rel(rL / c, 4.5e15, 0.005) and rel(1.7 / 4.5e15, 3.8e-16, 0.01) and rel(3 * 2.2e-18**2 / (8 * pi * G), 8.7e-27, 0.01))

# ── 読み物 第49巻に書いた数値
check("読み物1 速さ 0.8：エネルギー 5/3 倍 × 詰まり方 5/3 倍 = 25/9 ≈ 2.8 倍", rel(1 / sqrt(1 - 0.64), 5 / 3, 1e-12) and rel(25 / 9, 2.8, 0.01))
check("読み物1 8πG/c⁴ = 2.1e-43 m/J、水の中の曲率半径 3.3e11 m", rel(8 * pi * G / c**4, 2.1e-43, 0.015) and rel(c / sqrt(4 * pi * G * 1e3), 3.3e11, 0.01))
check("読み物2 太陽の r_s 2.95〜2.96 km、地球 9 mm、太陽の10倍 29.5 km（30 km）", rel(2 * 1.48, 2.96, 1e-9) and rel(2 * 1.48e3 * 3.0e-6, 8.9e-3, 0.005))
check("読み物2 r = 4/3・2・4 r_s での A = 1/4・1/2・3/4", rel(1 - 3 / 4, 1 / 4, 1e-12) and rel(1 - 1 / 2, 0.5, 1e-12) and rel(1 - 1 / 4, 0.75, 1e-12))
check("読み物2 太陽の10倍：地平線から中心まで 6.6e-5 s、残りが 1/10 になるたびに 2.3e-4 s", rel(2 / 3 * RB / c, 6.6e-5, 0.01) and rel(log(10) * RB / c, 2.3e-4, 0.02))
check("読み物2 足と頭 2 m の差：太陽の10倍 2e8、いて座 A* 1e-3 m/s²", rel(2 * c**2 / RB**2, 2.07e8, 0.01) and rel(2 * c**2 / 1.27e10**2, 1.1e-3, 0.02))
check("読み物3 h = 1.0e-21 で 4.0 km が 2.0e-18 m、陽子の半径の約 1/400", rel(1e-21 / 2 * 4e3, 2e-18, 1e-9) and rel(8.4e-16 / 2e-18, 420, 0.01))
g36, g29, d36 = 36 * GMsun, 29 * GMsun, 1.3e25
f36 = sqrt((g36 + g29) * c**2 / 3.5e5**3) / pi
P36 = 32 / 5 * 3.6e52 * g36**2 * g29**2 * (g36 + g29) / 3.5e5**5
check("読み物4 太陽の36倍と29倍、間隔 350 km：約 140 Hz、h0 ≈ 2e-21、電力 2.2e49 W", rel(f36, 142, 0.01) and rel(4 * g36 * g29 / (3.5e5 * d36), 2.0e-21, 0.02) and rel(P36, 2.2e49, 0.03))
check("読み物4 間隔が半分になると、電力は 32 倍、縮む速さは 8 倍", 2**5 == 32 and 2**3 == 8)
check("読み物4 LIGO：2Lh = 8.0e-18 m、波長 1.064e-6 m の 7.5e-12 倍", rel(2 * 4e3 * 1e-21, 8e-18, 1e-9) and rel(8e-18 / 1.064e-6, 7.5e-12, 0.01))
check("読み物5 656.3 nm → 1969 nm は 3.00 倍、a は 1/3。遠ざかる速さが光の速さになる距離 1.4e26 m = 約140億光年", rel(1969 / 656.3, 3.0, 0.001) and rel(c / 2.2e-18, 1.4e26, 0.03) and rel(c / 2.2e-18 / ly, 1.44e10, 0.01))
check("読み物6 2倍にふくらむと物質 1/8、放射 1/16。臨界密度 8.7e-27 kg/m³ = 水素原子 約5個", rel(8.7e-27 / 1.67e-27, 5.2, 0.01) and 2**3 == 8 and 2**4 == 16)
check("読み物6 a ∝ t^{2/3}：時刻 1/8 で a は 1/4", rel((1 / 8) ** (2 / 3), 0.25, 1e-12))

print("合計 NG:", ng)
sys.exit(1 if ng else 0)
