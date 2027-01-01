#!/usr/bin/env python3
"""第48巻「一般相対論Ⅰ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v48/checks/check_v48.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math

import numpy as np
import sympy as sp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(expr):
    if isinstance(expr, sp.MatrixBase):
        return all(zero(x) for x in expr)
    e = sp.simplify(expr)
    if e == 0:
        return True
    return sp.simplify(sp.expand_trig(e.rewrite(sp.sin))) == 0 or sp.simplify(sp.expand_trig(e.rewrite(sp.cos))) == 0


def rel(val, ref, tol):
    return abs(val - ref) <= tol * abs(ref)


c0 = 2.998e8
G0 = 6.674e-11
GM_E = 3.986e14
R_E = 6.371e6

# ── 第1節 等価原理 ──
gg, mI, mG, A_ = sp.symbols('g m_I m_G A', positive=True)
a_fall = sp.solve(sp.Eq(mI * sp.Symbol('a'), mG * gg), sp.Symbol('a'))[0]
check("1 ステップ1・3 a = (m_G/m_I) g；m_G = m_I なら落ちる箱の中で a' = m_G g − m_I g = 0",
      zero(a_fall - mG / mI * gg) and zero((mG * gg - mI * gg).subs(mG, mI)))
check("1 確認問題1.1(1) η = 1e-15：Δa ≈ 9.8e-15、1 s で 4.9e-15 m", rel(0.5 * 1e-15 * 9.8 * 1 ** 2, 4.9e-15, 1e-9))
ap = sp.Symbol('ap')
check("1 確認問題1.1(2) 上へ 2g で加速するロケット：a' = −3g", zero(sp.solve(sp.Eq(mI * ap, -mG * gg - 2 * mI * gg), ap)[0].subs(mG, mI) + 3 * gg))
check("1 ステップ4 幅 10 m の箱で光が下がる量 ≈ 5e-15 m", rel(9.8 / 2 * (10 / 3.0e8) ** 2, 5.4e-15, 0.02) and 4.5e-15 < 9.8 / 2 * (10 / 3.0e8) ** 2 < 5.5e-15)
xx, cc_, aa = sp.symbols('x c a', positive=True)
tt = xx / cc_
check("1 確認問題1.2(1) 慣性系で光は高さ一定、箱は a t²/2 上がる → y = −a x²/(2c²)", zero(-aa * tt ** 2 / 2 + aa * xx ** 2 / (2 * cc_ ** 2)))
check("1 確認問題1.2(2)(3) a = 9.8、3 m：4.9e-16 m、傾き 3.3e-16 rad",
      rel(9.8 * 9 / (2 * (3.0e8) ** 2), 4.9e-16, 0.01) and rel(9.8 * 3 / (3.0e8) ** 2, 3.27e-16, 0.01))
r_, dz, dx = sp.symbols('r dz dx', positive=True)
GM = sp.Symbol('GM', positive=True)
tid_z = sp.series(GM / r_ ** 2 - GM / (r_ + dz) ** 2, dz, 0, 2).removeO()
# 横：中心から角 dx/r だけ傾いた向きに GM/(r² + dx²) で引かれる → 横成分
tid_x = sp.series(-GM / (r_ ** 2 + dx ** 2) * dx / sp.sqrt(r_ ** 2 + dx ** 2), dx, 0, 2).removeO()
check("1 ステップ5・確認問題1.3 潮汐：縦 Δa_z = 2GMΔz/r³（遠ざかる向き）、横 Δa_x = −GMΔx/r³",
      zero(tid_z - 2 * GM * dz / r_ ** 3) and zero(tid_x + GM * dx / r_ ** 3))
# 図1.2：加速度 (GM/r³)(−Δx, 2Δz)：縦にのび横に縮む
ok12 = True
rc, rho_ = 10.0, 0.01
for k in range(8):
    th_ = k * math.pi / 4
    P = np.array([rho_ * math.sin(th_), rc + rho_ * math.cos(th_)])      # 地球の中心が原点、z は上
    gP = -P / np.linalg.norm(P) ** 3
    gC = -np.array([0, rc]) / rc ** 3
    rel_acc = (gP - gC) / (rho_ / rc ** 3)
    ok12 &= np.allclose(rel_acc, [-math.sin(th_), 2 * math.cos(th_)], atol=0.01)
check("1 図1.2 円の上の点 (Δx, Δz) = ρ(sinθ, cosθ) の相対的な加速度は (GM/r³)ρ(−sinθ, 2cosθ)（ニュートンの重力で数値）", ok12)
r_iss = R_E + 4.0e5
check("1 例題 ISS（r = 6.77e6）：g ≈ 8.7（地表の約90%）、2GM/r³ × 10 ≈ 2.6e-5、100 s で 0.13 m",
      rel(GM_E / r_iss ** 2, 8.7, 0.01) and 0.88 < (GM_E / r_iss ** 2) / 9.8 < 0.91 and rel(GM_E / r_iss ** 3, 1.28e-6, 0.01)
      and rel(2 * GM_E / r_iss ** 3 * 10, 2.6e-5, 0.02) and rel(0.5 * 2 * GM_E / r_iss ** 3 * 10 * 100 ** 2, 0.13, 0.03))
check("1 確認問題1.3(1) 地表で 2 m：2g/R × 2 ≈ 6.2e-6（g の約 6e-7 倍）",
      rel(2 * 9.8 / 6.37e6 * 2, 6.2e-6, 0.01) and 5.5e-7 < 2 * 9.8 / 6.37e6 * 2 / 9.8 < 6.5e-7)
check("1 確認問題1.3(2) 10 M_sun、1000 km、2 m：≈ 5.3e3 m/s²（約 540 g）",
      rel(2 * 1.33e21 / 1e18 * 2, 5.32e3, 0.01) and 535 < 2 * 1.33e21 / 1e18 * 2 / 9.8 < 545)
check("1 確認問題1.3(3) 月の潮汐 2GM R/d³ ≈ 1.1e-6（g の約 1e-7 倍）",
      rel(2 * 4.9e12 * 6.37e6 / (3.84e8) ** 3, 1.1e-6, 0.02))

# ── 第2節 重力と時間 ──
bb = sp.Symbol('beta', positive=True)
dop_away = sp.sqrt((1 - bb) / (1 + bb))
dop_toward = sp.sqrt((1 + bb) / (1 - bb))
check("2 思い出そう ドップラー：遠ざかる √((1−β)/(1+β)) ≈ 1 − β、近づく ≈ 1 + β（1次）",
      zero(sp.series(dop_away, bb, 0, 2).removeO() - (1 - bb)) and zero(sp.series(dop_toward, bb, 0, 2).removeO() - (1 + bb)))
# ステップ1：数値で、慣性系で光を追いかけて受ける時刻と天井の速さ → 振動数比（相対論的な世界線で）
def ceiling_freq(a, h, cl=1.0, n=1):
    # 双曲線運動 z(t) = (cl²/a)(√(1 + (a t/cl)²) − 1) + z0。床 z0 = 0、天井 z0 = h（どちらも同じ加速度とする近似）
    def zc(t): return (cl ** 2 / a) * (math.sqrt(1 + (a * t / cl) ** 2) - 1) + h
    def vc(t): return a * t / math.sqrt(1 + (a * t / cl) ** 2)
    lo, hi = 0.0, 10 * h / cl
    for _ in range(200):
        mid = (lo + hi) / 2
        if cl * mid < zc(mid): lo = mid
        else: hi = mid
    t2 = (lo + hi) / 2
    b_ = vc(t2) / cl
    return math.sqrt((1 - b_) / (1 + b_))
r1 = ceiling_freq(1e-3, 1.0)
check("2 ステップ1 床から天井：f/f0 ≈ 1 − ah/c²（a h/c² = 1e-3 の数値で）", abs((1 - r1) - 1e-3) < 2e-6)
check("2 確認問題2.1(1) 10 m、a = 9.8：Δf/f ≈ −1.1e-15", rel(9.8 * 10 / (3.0e8) ** 2, 1.09e-15, 0.01))
eps = sp.Symbol('epsilon', positive=True)
check("2 確認問題2.1(3) 往復で (1 − ε)(1 + ε) = 1 − ε²（1次では戻る）", zero((1 - eps) * (1 + eps) - (1 - eps ** 2)))
check("2 式を読む 地表 1 m：g h/c² ≈ 1.1e-16", rel(9.8 * 1 / c0 ** 2, 1.09e-16, 0.01))
check("2 例題 塔 22.5 m：g h/c² ≈ 2.5e-15；スカイツリー 450 m：4.9e-14、1日 4.2e-9 s",
      rel(9.8 * 22.5 / (3.0e8) ** 2, 2.45e-15, 0.01) and rel(9.8 * 450 / (3.0e8) ** 2, 4.9e-14, 0.01)
      and rel(9.8 * 450 / (3.0e8) ** 2 * 86400, 4.2e-9, 0.02))
check("2 図2.2 1日の差は高さに比例：450 m で約 4.2 ns、22.5 m で約 0.21 ns",
      rel(9.8 / c0 ** 2 * 86400 * 1e9 * 450, 4.24, 0.01) and rel(9.8 / c0 ** 2 * 86400 * 1e9 * 22.5, 0.212, 0.01))
check("2 確認問題2.2(1)(2)(3) 21 Hz、富士山 13 μs/年、1e-18 で 0.9 cm",
      rel(4.29e14 * 9.8 * 450 / 9.0e16, 21.0, 0.02) and rel(9.8 * 3776 / 9.0e16 * 3.16e7, 1.3e-5, 0.02)
      and rel(1e-18 * 9.0e16 / 9.8, 9.2e-3, 0.01))
check("2 確認問題2.3(1)(2)(3) 太陽 2.1e-6（640 m/s）、シリウスB 2.7e-4（81 km/s。半径 5.6e6 m）、中性子星 0.17",
      rel(1.33e20 / (6.96e8 * 9.0e16), 2.12e-6, 0.01) and rel(3.0e8 * 1.33e20 / (6.96e8 * 9.0e16), 637, 0.01)
      and rel(1.02 * 1.33e20 / (5.6e6 * 9.0e16), 2.7e-4, 0.01) and rel(3.0e8 * 1.02 * 1.33e20 / (5.6e6 * 9.0e16), 8.1e4, 0.01)
      and rel(1.4 * 1.33e20 / (1.2e4 * 9.0e16), 0.172, 0.01))

# ── 第3節 曲がった時空 ──
def christoffel(g, X):
    n = len(X)
    gi = sp.simplify(g.inv())
    return [[[sp.simplify(sum(gi[l_, k] * (sp.diff(g[j, k], X[i]) + sp.diff(g[i, k], X[j]) - sp.diff(g[i, j], X[k])) for k in range(n)) / 2)
              for j in range(n)] for i in range(n)] for l_ in range(n)]


def riemann(G, X):
    n = len(X)
    return [[[[sp.simplify(sp.diff(G[i][l][j], X[k]) - sp.diff(G[i][k][j], X[l])
                            + sum(G[i][k][m] * G[m][l][j] - G[i][l][m] * G[m][k][j] for m in range(n)))
               for l in range(n)] for k in range(n)] for j in range(n)] for i in range(n)]


check("3 ステップ1・確認問題3.1 1 ns = 0.30 m、1年 ≈ 9.5e15 m、g = 9.8 → 1.1e-16 m⁻¹",
      rel(3.0e8 * 1e-9, 0.30, 1e-9) and rel(3.0e8 * 3.16e7, 9.5e15, 0.01) and rel(9.8 / (3.0e8) ** 2, 1.09e-16, 0.01))
Ph = sp.Symbol('Phi')
check("3 ステップ3 −g00 = (1 + Φ)² ≈ 1 + 2Φ（Φ の1次）", zero(sp.series((1 + Ph) ** 2, Ph, 0, 2).removeO() - (1 + 2 * Ph)))
check("3 ステップ3・例題 地表 Φ = −GM/(Rc²) ≈ −7.0e-10、g00 ≈ −(1 − 1.4e-9)、1日 60 μs",
      rel(3.99e14 / (6.37e6 * 9.0e16), 6.96e-10, 0.01) and rel(2 * 6.96e-10, 1.4e-9, 0.01) and rel(6.96e-10 * 86400, 6.0e-5, 0.01))
tR, xR, gR = sp.symbols('t x g', positive=True)
TT = (1 / gR + xR) * sp.sinh(gR * tR)
XX = (1 / gR + xR) * sp.cosh(gR * tR) - 1 / gR
Jr = sp.Matrix([TT, XX]).jacobian([tR, xR])
gnew = sp.simplify(Jr.T * sp.diag(-1, 1) * Jr)
check("3 ステップ4・確認問題3.2(1) 加速する系の計量 −(1 + gx)²dt² + dx²", zero(gnew - sp.diag(-(1 + gR * xR) ** 2, 1)))
check("3 ステップ5 x = 0：X = (cosh gt − 1)/g ≈ g t²/2、T = sinh(gt)/g ≈ t",
      zero(sp.series(XX.subs(xR, 0), tR, 0, 3).removeO() - gR * tR ** 2 / 2) and zero(sp.series(TT.subs(xR, 0), tR, 0, 2).removeO() - tR))
rho = sp.Symbol('rho', positive=True)
uu = sp.Symbol('u', real=True)
Xh, Th = rho * sp.cosh(uu), rho * sp.sinh(uu)
# 4元速度と4元加速度：固有時 τ = ρ u、加速度の大きさ = 1/ρ
U = sp.Matrix([sp.diff(Th, uu), sp.diff(Xh, uu)]) / rho
Acc = sp.Matrix([sp.diff(U[0], uu), sp.diff(U[1], uu)]) / rho
check("3 確認問題3.2(2) 双曲線 X'² − T² = ρ²：固有時 dτ = ρ du、加速度の大きさ 1/ρ = g/(1 + gx)",
      zero(-sp.diff(Th, uu) ** 2 + sp.diff(Xh, uu) ** 2 + rho ** 2) and zero(-Acc[0] ** 2 + Acc[1] ** 2 - 1 / rho ** 2)
      and zero((1 / rho).subs(rho, 1 / gR + xR) - gR / (1 + gR * xR)))
check("3 ステップ5・確認問題3.2(3) 天井と床の時計の比 1 + gh（SI で 1 + gh/c²、第2節と同じ）",
      zero(sp.sqrt(-gnew[0, 0]).subs(xR, sp.Symbol('h')) / sp.sqrt(-gnew[0, 0]).subs(xR, 0) - (1 + gR * sp.Symbol('h'))))
Om, rr = sp.symbols('Omega r', positive=True)
check("3 確認問題3.3(1) 回る座標 √(1 − Ω²r²) = 時間の遅れ √(1 − V²)（V = Ωr）", zero(sp.sqrt(1 - Om ** 2 * rr ** 2) - sp.sqrt(1 - (Om * rr) ** 2)))
GRd = christoffel(gnew, [tR, xR])
RRd = riemann(GRd, [tR, xR])
check("3 確認問題3.3(2)(3) Γ^x_tt = g(1 + gx)、Γ^t_tx = g/(1 + gx)、ほか0；R はすべて0（平らな時空）",
      zero(GRd[1][0][0] - gR * (1 + gR * xR)) and zero(GRd[0][0][1] - gR / (1 + gR * xR))
      and all(zero(GRd[a][b][c_]) for (a, b, c_) in ((0, 0, 0), (0, 1, 1), (1, 0, 1), (1, 1, 1)))
      and all(zero(RRd[i][j][k][l]) for i in range(2) for j in range(2) for k in range(2) for l in range(2)))
check("3 図3.2 dτ/dt = 1 + gx：gx = −1 で0、gx = 1 で2", zero((1 + gR * xR).subs(xR, -1 / gR)) and zero((1 + gR * xR).subs(xR, 1 / gR) - 2))

# ── 第4節 自由落下は測地線 ──
check("4 図4.1・確認問題4.1(1)(2) 速さ 0.6 で往復 8 年、0.8 で 6 年、行き 0.6・帰り 0.8 で 50/7 ≈ 7.1 年",
      rel(10 * math.sqrt(1 - 0.36), 8, 1e-12) and rel(10 * math.sqrt(1 - 0.64), 6, 1e-12)
      and rel(40 / 7 * 0.8 + 30 / 7 * 0.6, 50 / 7, 1e-12) and abs(0.6 * 40 / 7 - 0.8 * 30 / 7) < 1e-12)
# ステップ1：任意の v(t) で ∫√(1 − v²) dt ≤ T（数値でいくつか）
rng = np.random.default_rng(5)
ok41 = True
for _ in range(50):
    ts = np.linspace(0, 1, 2001)
    v = 0.9 * np.sin(np.pi * ts * rng.integers(1, 4)) * rng.random()
    ok41 &= np.trapezoid(np.sqrt(1 - v ** 2), ts) <= 1 + 1e-12
check("4 ステップ1 どんな v(t) でも ∫√(1 − v²)dt ≤ T（数値）", ok41)
# ステップ3：一般の計量（2次元）で L = ½ g u u の E–L に g^{-1} をかけると測地線方程式
tau = sp.Symbol('tau')
x0f, x1f = sp.Function('x0')(tau), sp.Function('x1')(tau)
A_f, B_f, C_f = (sp.Function(nm) for nm in ('A', 'B', 'C'))
X2 = [sp.Symbol('p'), sp.Symbol('q')]
g2 = sp.Matrix([[A_f(*X2), B_f(*X2)], [B_f(*X2), C_f(*X2)]])
G2 = christoffel(g2, X2)
subs2 = {X2[0]: x0f, X2[1]: x1f}
xs2 = [x0f, x1f]
xd2 = [sp.diff(q, tau) for q in xs2]
L2 = sum(g2[i, j].subs(subs2) * xd2[i] * xd2[j] for i in range(2) for j in range(2)) / 2
EL2 = sp.Matrix([sp.diff(sp.diff(L2, xd2[k]), tau) - sp.diff(L2, xs2[k]) for k in range(2)])
geo2 = sp.Matrix([sp.diff(xs2[k], tau, 2) + sum(G2[k][i][j].subs(subs2) * xd2[i] * xd2[j] for i in range(2) for j in range(2)) for k in range(2)])
check("4 ステップ3・定理 L = ½g_μν u^μ u^ν の E–L に g^{-1} をかけると測地線方程式（一般の2次元の計量で）", zero(g2.subs(subs2).inv() * EL2 - geo2))
# ステップ4・確認問題4.2：加速する系
tq, xq = sp.Function('t')(tau), sp.Function('x')(tau)
gq = sp.Symbol('g', positive=True)
Lr = (-(1 + gq * xq) ** 2 * sp.diff(tq, tau) ** 2 + sp.diff(xq, tau) ** 2) / 2
ELx = sp.diff(sp.diff(Lr, sp.diff(xq, tau)), tau) - sp.diff(Lr, xq)
ELt = sp.diff(sp.diff(Lr, sp.diff(tq, tau)), tau) - sp.diff(Lr, tq)
check("4 ステップ4・確認問題4.2(1) x：ẍ + g(1 + gx)ṫ² = 0、t：d/dτ((1 + gx)²ṫ) = 0",
      zero(ELx - (sp.diff(xq, tau, 2) + gq * (1 + gq * xq) * sp.diff(tq, tau) ** 2))
      and zero(ELt + sp.diff((1 + gq * xq) ** 2 * sp.diff(tq, tau), tau)))
Ee, xx_ = sp.symbols('E x', positive=True)
td = Ee / (1 + gq * xx_) ** 2
check("4 確認問題4.2(2) ẋ² = E²/(1 + gx)² − 1（規格化 −(1 + gx)²ṫ² + ẋ² = −1 から）",
      zero(sp.solve(sp.Eq(-(1 + gq * xx_) ** 2 * td ** 2 + sp.Symbol('w'), -1), sp.Symbol('w'))[0] - (Ee ** 2 / (1 + gq * xx_) ** 2 - 1)))
tt4 = sp.Symbol('t', positive=True)
xfall = (1 / sp.cosh(gq * tt4) - 1) / gq
check("4 ステップ5・確認問題4.2(3) 慣性系で X = 0 の物体：x(t) = (1/cosh gt − 1)/g ≈ −gt²/2、t → ∞ で −1/g（g_tt = 0）",
      zero(((1 / gq + xfall) * sp.cosh(gq * tt4) - 1 / gq)) and zero(sp.series(xfall, tt4, 0, 3).removeO() + gq * tt4 ** 2 / 2)
      and sp.limit(xfall, tt4, sp.oo) == -1 / gq and zero(-(1 + gq * (-1 / gq)) ** 2))
# 数値：測地線方程式を解くと、慣性系で止まった物体の世界線になる（t, x を τ で）
gnum = 1.0
def rhs(y):
    t_, x_, td_, xd_ = y
    return np.array([td_, xd_, -2 * gnum / (1 + gnum * x_) * td_ * xd_, -gnum * (1 + gnum * x_) * td_ ** 2])
y = np.array([0.0, 0.0, 1.0, 0.0])
h4 = 1e-3
for _ in range(800):              # τ = 0.8（τ = 1/g で地平線に着き、t → ∞）
    k1 = rhs(y); k2 = rhs(y + h4 / 2 * k1); k3 = rhs(y + h4 / 2 * k2); k4 = rhs(y + h4 * k3)
    y = y + h4 / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
check("4 ステップ4・5 測地線方程式を数値で解くと x(t) = (1/cosh t − 1)（g = 1）に一致", abs(y[1] - (1 / math.cosh(y[0]) - 1)) < 1e-8)
kk, TT_, gg4 = sp.symbols('k T g', positive=True)
t4 = sp.Symbol('t', positive=True)
z4 = kk * t4 * (TT_ - t4)
gain = sp.integrate(gg4 * z4 - sp.diff(z4, t4) ** 2 / 2, (t4, 0, TT_))
check("4 例題・確認問題4.3(1)(2) ∫(gz − ż²/2)dt = (T³/6)(gk − k²)、最大は k = g/2、値 g²T³/24",
      zero(gain - TT_ ** 3 / 6 * (gg4 * kk - kk ** 2)) and sp.solve(sp.diff(gain, kk), kk) == [gg4 / 2]
      and zero(gain.subs(kk, gg4 / 2) - gg4 ** 2 * TT_ ** 3 / 24))
# 例題：√(1 + 2gz − ż²) ≈ 1 + gz − ż²/2（1次）
e1, e2 = sp.symbols('e1 e2')
check("4 例題 √(1 + 2gz − ż²) ≈ 1 + gz − ż²/2（小さな量の1次）", zero(sp.series(sp.sqrt(1 + e1), e1, 0, 2).removeO() - (1 + e1 / 2)))
check("4 確認問題4.3(3) T = 2 s：g²T³/(24c²) ≈ 3.6e-16 s", rel(9.8 ** 2 * 8 / (24 * (3.0e8) ** 2), 3.56e-16, 0.01))

# ── 第5節 ニュートン極限 ──
eps = sp.Symbol('epsilon')
X5 = sp.symbols('t x y z')
Phi5 = sp.Function('Phi')(*X5[1:])          # 時間によらない
def gam_direct(g, X):
    gi = g.inv()
    n = len(X)
    return [[[sum(gi[l_, k] * (sp.diff(g[j, k], X[i]) + sp.diff(g[i, k], X[j]) - sp.diff(g[i, j], X[k])) for k in range(n)) / 2
              for j in range(n)] for i in range(n)] for l_ in range(n)]
# 弱い場の計量（空間の部分も1次でずらした一般の形）：g00 = −(1 + 2εΦ)、gij = (1 − 2εΦ)δij
g5 = sp.diag(-(1 + 2 * eps * Phi5), 1 - 2 * eps * Phi5, 1 - 2 * eps * Phi5, 1 - 2 * eps * Phi5)
G5 = gam_direct(g5, X5)
def first(e):
    return sp.series(sp.simplify(e), eps, 0, 2).removeO()
check("5 ステップ2 Γ^i_00 = −∂_i h00/2 = ∂_iΦ（h の1次。空間の計量のずれによらない）",
      all(zero(first(G5[i][0][0]) - eps * sp.diff(Phi5, X5[i])) for i in (1, 2, 3)))
# ゆっくり動く：dx/dτ の項は dt/dτ の項にくらべて速さの分だけ小さい → d²x^i/dt² = −Γ^i_00 = −∂_iΦ
check("5 定理（ニュートン極限）d²x^i/dt² = −∂_iΦ（Γ^i_00 ṫ² の項だけ残す）",
      all(zero(-first(G5[i][0][0]) + eps * sp.diff(Phi5, X5[i])) for i in (1, 2, 3)))
def R_i0j0(G, X, i, j):
    n = len(X)
    return (sp.diff(G[i][0][0], X[j]) - sp.diff(G[i][j][0], X[0])
            + sum(G[i][j][m] * G[m][0][0] - G[i][0][m] * G[m][j][0] for m in range(n)))
check("5 ステップ4 R^i_0j0 = ∂_i∂_jΦ（h の1次。第47巻 第7節の定義から）",
      all(zero(first(R_i0j0(G5, X5, i, j)) - eps * sp.diff(Phi5, X5[i], X5[j])) for i in (1, 2, 3) for j in (1, 2, 3)))
# riemann 関数（第47巻の定義）と添字の向きが一致していることも確かめる（空間が平らな場合の厳密な式）
g5f = sp.diag(-(1 + 2 * Phi5), 1, 1, 1)
G5f = gam_direct(g5f, X5)
R5f = riemann(G5f, X5)
check("5 ステップ4 riemann の R[i][0][j][0] とステップ4の式が一致（空間が平らなら R^i_0j0 = ∂i∂jΦ − ∂iΦ∂jΦ/(1 + 2Φ)）",
      all(zero(R5f[i][0][j][0] - R_i0j0(G5f, X5, i, j)) and
          zero(R5f[i][0][j][0] - (sp.diff(Phi5, X5[i], X5[j]) - sp.diff(Phi5, X5[i]) * sp.diff(Phi5, X5[j]) / (1 + 2 * Phi5)))
          for i in (1, 2, 3) for j in (1, 2, 3)))
check("5 深追い R_00 = R^i_0i0 = ∇²Φ（h の1次）",
      zero(first(sum(R_i0j0(G5, X5, i, i) for i in (1, 2, 3))) - eps * sum(sp.diff(Phi5, X5[i], 2) for i in (1, 2, 3))))
# 点の質量のまわり
GMs, rr5 = sp.symbols('GM r', positive=True)
xs, ys, zs = sp.symbols('x y z', real=True)
Phi_pt = -GMs / sp.sqrt(xs ** 2 + ys ** 2 + zs ** 2)
H5 = sp.hessian(Phi_pt, (xs, ys, zs))
H5r = sp.simplify(H5.subs({xs: 0, ys: 0, zs: rr5}))
check("5 ステップ3・確認問題5.3(1) 点 (0,0,r) で ∂i∂jΦ = diag(GM/r³, GM/r³, −2GM/r³)",
      zero(H5r - sp.diag(GMs / rr5 ** 3, GMs / rr5 ** 3, -2 * GMs / rr5 ** 3)))
check("5 確認問題5.3(1) ∂i∂jΦ = GM(δij/r³ − 3xixj/r⁵)、対角成分の和は真空でどこでも0",
      zero(H5 - GMs * (sp.eye(3) / sp.sqrt(xs ** 2 + ys ** 2 + zs ** 2) ** 3
                       - 3 * sp.Matrix([xs, ys, zs]) * sp.Matrix([[xs, ys, zs]]) / sp.sqrt(xs ** 2 + ys ** 2 + zs ** 2) ** 5))
      and zero(H5.trace()))
om5, t5, xi0 = sp.symbols('omega t xi_0', positive=True)
vert = xi0 * sp.cosh(om5 * t5)
horiz = xi0 * sp.cos(om5 * t5 / sp.sqrt(2))
check("5 図5.2・確認問題5.3(2) 縦 ξ'' = ω²ξ（ω² = 2GM/r³）→ ξ0 cosh ωt、横 ξ'' = −(ω²/2)ξ → ξ0 cos(ωt/√2)（はじめの速さは同じ）",
      zero(sp.diff(vert, t5, 2) - om5 ** 2 * vert) and vert.subs(t5, 0) == xi0 and sp.diff(vert, t5).subs(t5, 0) == 0
      and zero(sp.diff(horiz, t5, 2) + om5 ** 2 / 2 * horiz) and sp.diff(horiz, t5).subs(t5, 0) == 0)
check("5 確認問題5.3(3) 地表 GM/R³ = 1.54e-6、1 m・3 s で 1.4e-5 m（cosh − 1 と ω²t²/2 の差も小さい）",
      rel(GM_E / R_E ** 3, 1.54e-6, 0.01) and rel(math.cosh(math.sqrt(3.08e-6) * 3) - 1, 1.39e-5, 0.01)
      and rel(3.08e-6 * 9 / 2, 1.4e-5, 0.02))
# 例題・図5.1
GM_sun = 1.327e20
R_sun = 6.96e8
check("5 例題・図5.1 太陽 2.1e-6、シリウスB（1.02 M☉、0.00810 R☉ = 5.63e6 m）2.7e-4、中性子星（1.4 M☉、12 km）0.17",
      rel(GM_sun / (R_sun * c0 ** 2), 2.1e-6, 0.02) and rel(1.02 * GM_sun / (0.00810 * R_sun * c0 ** 2), 2.7e-4, 0.02) and rel(0.00810 * R_sun, 5.6e6, 0.01)
      and rel(1.4 * GM_sun / (1.2e4 * c0 ** 2), 0.17, 0.02))
check("5 例題・確認問題5.2(1) 脱出速度 11.2 km/s → |Φ| = v²/2 ≈ 7.0e-10（GM/(Rc²) と一致）",
      rel((1.12e4 / 3.0e8) ** 2 / 2, 7.0e-10, 0.01) and rel(GM_E / (R_E * c0 ** 2), 7.0e-10, 0.01)
      and rel(math.sqrt(2 * GM_E / R_E), 1.12e4, 0.01))
check("5 確認問題5.2(2)(3) 太陽 2.1e-6 × 3.16e7 ≈ 66 s、|Φ| = 0.5 → v_esc = 1",
      rel(2.1e-6 * 3.16e7, 66, 0.01) and math.sqrt(2 * 0.5) == 1.0)
# 確認問題5.1
zz5, g5s = sp.symbols('z g')
check("5 確認問題5.1(1) Φ = gz → d²z/dt² = −g", sp.diff(g5s * zz5, zz5) == g5s)
Gst = gam_direct(sp.diag(-(1 + 2 * Phi5), 1, 1, 1), X5)
check("5 確認問題5.1(2) Γ^0_0i = ∂iΦ/(1 + 2Φ)、ほかの Γ^0 は0（静的・g0i = 0）",
      all(zero(Gst[0][0][i] - sp.diff(Phi5, X5[i]) / (1 + 2 * Phi5)) for i in (1, 2, 3))
      and zero(Gst[0][0][0]) and all(zero(Gst[0][i][j]) for i in (1, 2, 3) for j in (1, 2, 3)))
# t 成分の測地線方程式から d/dτ[(1 + 2Φ)ṫ] = 0：世界線に沿って一般の関数で確かめる
tau5 = sp.Symbol('tau')
xt = [sp.Function(nm)(tau5) for nm in ('T', 'Xx', 'Yy', 'Zz')]
PhiL = Phi5.subs({X5[1]: xt[1], X5[2]: xt[2], X5[3]: xt[3]})
tdd = -sum(Gst[0][a][b].subs({X5[1]: xt[1], X5[2]: xt[2], X5[3]: xt[3]}) * sp.diff(xt[a], tau5) * sp.diff(xt[b], tau5)
           for a in range(4) for b in range(4))
dE = sp.diff((1 + 2 * PhiL) * sp.diff(xt[0], tau5), tau5).subs(sp.diff(xt[0], tau5, 2), tdd)
check("5 確認問題5.1(2) 測地線方程式の t 成分を入れると d/dτ[(1 + 2Φ)ṫ] = 0", zero(sp.simplify(dE.doit())))
Ph5, v5 = sp.symbols('Phi v')
Eexp = sp.sqrt((1 + 2 * Ph5) * (1 + v5 ** 2))
lam = sp.Symbol('lambda')
check("5 確認問題5.1(3) E = √((1 + 2Φ)(1 + ẋ²)) ≈ 1 + Φ + ẋ²/2（Φ と ẋ² の1次）",
      zero(sp.series(Eexp.subs({Ph5: lam * Ph5, v5: sp.sqrt(lam) * v5}), lam, 0, 2).removeO() - (1 + lam * Ph5 + lam * v5 ** 2 / 2)))

# ── 第6節 シュヴァルツシルト時空 ──
kGc2 = G0 / c0 ** 2
check("6 ステップ1 G/c² = 7.42e-28 m/kg、地球 4.43 mm、太陽 1.48 km",
      rel(kGc2, 7.42e-28, 0.002) and rel(5.97e24 * kGc2, 4.43e-3, 0.005) and rel(1.99e30 * kGc2, 1.48e3, 0.005))
check("6 例題 2M：地球 8.87 mm（半径の 1.4e-9 倍）、太陽 2.95 km（4.2e-6 倍）、中性子星 1.4M☉ 4.1 km（12 km の 0.34 倍）",
      rel(2 * 5.97e24 * kGc2, 8.87e-3, 0.005) and rel(2 * 5.97e24 * kGc2 / 6.371e6, 1.4e-9, 0.02)
      and rel(2 * 1.99e30 * kGc2, 2.95e3, 0.005) and rel(2 * 1.99e30 * kGc2 / 6.96e8, 4.2e-6, 0.02)
      and rel(2 * 1.4 * 1.99e30 * kGc2, 4.1e3, 0.01) and rel(2 * 1.4 * 1.99e30 * kGc2 / 12e3, 0.34, 0.02))
Ms, rs_, th6, ph6, t6 = sp.symbols('M r theta phi t', positive=True)
X6 = [t6, rs_, th6, ph6]
f6 = 1 - 2 * Ms / rs_
g6 = sp.diag(-f6, 1 / f6, rs_ ** 2, rs_ ** 2 * sp.sin(th6) ** 2)
G6 = christoffel(g6, X6)
R6 = riemann(G6, X6)
Ric6 = sp.Matrix(4, 4, lambda j, l: sp.simplify(sum(R6[i][j][i][l] for i in range(4))))
check("6 定義 シュヴァルツシルト計量は真空の解（リッチテンソルが0。導出は第49巻）", zero(Ric6))
check("6 式を読む g_tt = −(1 + 2Φ)（Φ = −M/r、近似なし）、g_rr ≈ 1 + 2M/r、r → ∞ で平ら",
      zero(g6[0, 0] + (1 + 2 * (-Ms / rs_))) and zero(sp.series(g6[1, 1], Ms, 0, 2).removeO() - (1 + 2 * Ms / rs_))
      and sp.limit(g6[1, 1], rs_, sp.oo) == 1 and sp.limit(g6[0, 0], rs_, sp.oo) == -1)
check("6 式を読む r 一定の球面の面積 4πr²（√(g_θθ g_φφ) を積分）",
      zero(sp.integrate(sp.integrate(sp.sqrt(g6[2, 2] * g6[3, 3]).subs(sp.sin(th6), sp.sin(th6)), (ph6, 0, 2 * sp.pi)), (th6, 0, sp.pi)) - 4 * sp.pi * rs_ ** 2))
r1_, r2_ = sp.symbols('r_1 r_2', positive=True)
check("6 ステップ2・定理 dτ/dt = √(1 − 2M/r) ≈ 1 − M/r、f2/f1 ≈ 1 − M/r1 + M/r2 = 1 − (Φ2 − Φ1)",
      zero(sp.series(sp.sqrt(f6), Ms, 0, 2).removeO() - (1 - Ms / rs_))
      and zero(sp.series(sp.sqrt((1 - 2 * Ms / r1_) / (1 - 2 * Ms / r2_)), Ms, 0, 2).removeO() - (1 - Ms / r1_ + Ms / r2_)))
# ステップ3：動径方向の光（ds = 0）は dt/dr = 1/(1 − 2M/r)。かかる t は出た時刻によらない
ttrav = r2_ - r1_ + 2 * Ms * sp.log((r2_ - 2 * Ms) / (r1_ - 2 * Ms))
check("6 ステップ3 光の道のりにかかる t は r1、r2 だけで決まる（dt/dr = 1/(1 − 2M/r) の積分）",
      zero(sp.diff(ttrav, r2_) - 1 / (1 - 2 * Ms / r2_)) and zero(ttrav.subs(r2_, r1_)))
x61 = 5.8
check("6 図6.1 r = 5.8M：√(1 − 2/5.8) = 0.809、1 − 1/5.8 = 0.828、ずれ約2%",
      rel(math.sqrt(1 - 2 / x61), 0.809, 0.002) and rel(1 - 1 / x61, 0.828, 0.002)
      and 0.015 < (1 - 1 / x61 - math.sqrt(1 - 2 / x61)) / math.sqrt(1 - 2 / x61) < 0.03)
Fl = sp.sqrt(rs_ * (rs_ - 2 * Ms)) + 2 * Ms * sp.log(sp.sqrt(rs_) + sp.sqrt(rs_ - 2 * Ms))
check("6 ステップ4 [√(r(r − 2M)) + 2M ln(√r + √(r − 2M))]' = 1/√(1 − 2M/r)",
      zero(sp.simplify(sp.diff(Fl, rs_) - 1 / sp.sqrt(f6)).subs({Ms: sp.Rational(1, 3), rs_: 2}))
      and all(abs(float((sp.diff(Fl, rs_) - 1 / sp.sqrt(f6)).subs({Ms: 1, rs_: rv}))) < 1e-12 for rv in (2.5, 3.7, 10, 55)))
check("6 ステップ4・確認問題6.3(1) 弱い重力で長くなる分 M ln(r2/r1)（1/√(1 − 2M/r) ≈ 1 + M/r）",
      zero(sp.series(1 / sp.sqrt(f6), Ms, 0, 2).removeO() - (1 + Ms / rs_))
      and zero(sp.integrate(1 + Ms / rs_, (rs_, r1_, r2_)) - (r2_ - r1_ + Ms * sp.log(r2_ / r1_))))
dl_sun = 1476.6 * math.log(1.496e11 / 6.96e8)
check("6 ステップ4 太陽の表面から地球の軌道まで 1.48 km × ln 215 ≈ 7.9 km（正確な積分とも一致）",
      rel(1.48 * math.log(215), 7.9, 0.01) and rel(dl_sun, 7.93e3, 0.01)
      and rel(float(Fl.subs({Ms: 1476.6, rs_: 1.496e11}) - Fl.subs({Ms: 1476.6, rs_: 6.96e8})) - (1.496e11 - 6.96e8), dl_sun, 0.01))
# ステップ5：回転面 (r cos φ, r sin φ, z(r)) の第一基本形式と、z = √(8M(r − 2M))
zf = sp.Function('z')(rs_)
surf = sp.Matrix([rs_ * sp.cos(ph6), rs_ * sp.sin(ph6), zf])
Er = sp.simplify(surf.diff(rs_).dot(surf.diff(rs_)))
Fr = sp.simplify(surf.diff(rs_).dot(surf.diff(ph6)))
Gr = sp.simplify(surf.diff(ph6).dot(surf.diff(ph6)))
z5 = sp.sqrt(8 * Ms * (rs_ - 2 * Ms))
check("6 ステップ5 回転面の第一基本形式 (1 + z'²)dr² + r²dφ²、z = √(8M(r − 2M)) で 1 + z'² = 1/(1 − 2M/r)",
      zero(Er - (1 + sp.diff(zf, rs_) ** 2)) and zero(Fr) and zero(Gr - rs_ ** 2)
      and zero(1 + sp.diff(z5, rs_) ** 2 - 1 / f6)
      and zero((sp.diff(z5, rs_) - sp.sqrt(2 * Ms / (rs_ - 2 * Ms))).subs(rs_, 2 * Ms + sp.Symbol('x', positive=True))))   # r > 2M
# 図6.2：天体の中（密度一様）g_rr = 1/(1 − 2Mr²/R³) → 半径 a = √(R³/2M) の球の一部。表面で傾きがつながる
Rb = sp.Symbol('R', positive=True)
a_cap = sp.sqrt(Rb ** 3 / (2 * Ms))
zin_slope = rs_ / sp.sqrt(a_cap ** 2 - rs_ ** 2)
check("6 図6.2 中の面（球の一部）は 1 + z'² = 1/(1 − 2Mr²/R³)、表面 r = R で外の面と傾きが一致",
      zero(1 + zin_slope ** 2 - 1 / (1 - 2 * Ms * rs_ ** 2 / Rb ** 3))
      and zero((zin_slope ** 2 - sp.diff(z5, rs_) ** 2).subs(rs_, Rb)))
# ステップ6・定理：保存量（測地線方程式を入れて確かめる）
tau6 = sp.Symbol('tau')
T6, Rr6, Th6, Ph6 = [sp.Function(nm)(tau6) for nm in ('T6', 'R6', 'Th6', 'Ph6')]
xx6 = [T6, Rr6, Th6, Ph6]
subs6 = {t6: T6, rs_: Rr6, th6: Th6, ph6: Ph6}
acc6 = [-sum(G6[l][a][b].subs(subs6) * sp.diff(xx6[a], tau6) * sp.diff(xx6[b], tau6) for a in range(4) for b in range(4)) for l in range(4)]
def on_geo(e):
    e = e.subs({sp.diff(xx6[l], tau6, 2): acc6[l] for l in range(4)})
    return sp.simplify(e)
E6 = (1 - 2 * Ms / Rr6) * sp.diff(T6, tau6)
L6 = Rr6 ** 2 * sp.sin(Th6) ** 2 * sp.diff(Ph6, tau6)
check("6 定理 測地線方程式を入れると d/dτ[(1 − 2M/r)ṫ] = 0、d/dτ[r² sin²θ φ̇] = 0",
      zero(on_geo(sp.diff(E6, tau6))) and zero(on_geo(sp.diff(L6, tau6))))
check("6 ステップ6 θ の方程式：d(r²θ̇)/dτ = r² sinθ cosθ φ̇²（θ = π/2、θ̇ = 0 で右辺0）",
      zero(on_geo(sp.diff(Rr6 ** 2 * sp.diff(Th6, tau6), tau6)) - Rr6 ** 2 * sp.sin(Th6) * sp.cos(Th6) * sp.diff(Ph6, tau6) ** 2)
      and (sp.sin(sp.pi / 2) * sp.cos(sp.pi / 2)) == 0)
# 確認問題
check("6 確認問題6.1(1) 月 7.35e22 kg → 5.5e-5 m、木星 1.90e27 kg → 1.41 m",
      rel(7.35e22 * 7.42e-28, 5.5e-5, 0.01) and rel(1.90e27 * 7.42e-28, 1.41, 0.005))
check("6 確認問題6.1(2) シリウスB：M = 1.51 km、2M = 3.02 km、2M/R = 5.4e-4 = 2 × 2.7e-4（R = 5.6e6 m）",
      rel(1.02 * 1.48, 1.51, 0.005) and rel(2 * 1.02 * 1.48e3, 3.02e3, 0.005) and rel(3.02e3 / 5.6e6, 5.4e-4, 0.01)
      and rel(2 * 2.7e-4, 5.4e-4, 1e-9) and rel(2 * 1.02 * GM_sun / (c0 ** 2 * 5.6e6), 5.4e-4, 0.01))
Gs, cs = sp.symbols('G c', positive=True)
Mkg, tt_ = sp.symbols('M_kg t', positive=True)
check("6 確認問題6.1(3) SI に戻す：c dτ = √(1 − 2GM/(rc²)) c dt → dτ = √(1 − 2GM/(rc²)) dt",
      zero((sp.sqrt(f6) * cs).subs(Ms, Gs * Mkg / cs ** 2) / cs - sp.sqrt(1 - 2 * Gs * Mkg / (rs_ * cs ** 2))))
check("6 確認問題6.2(1)(2) 中性子星 M = 2.07 km、R = 12 km：0.81（近似 0.83）、波長 1.24 倍",
      rel(math.sqrt(1 - 4.14 / 12), 0.81, 0.005) and rel(1 - 2.07 / 12, 0.83, 0.005) and rel(1 / math.sqrt(1 - 4.14 / 12), 1.24, 0.005)
      and rel(1.4 * 1.48, 2.07, 0.002))
check("6 確認問題6.2(3) r = 4M と 8M の時計の比 √(0.5/0.75) = √(2/3) ≈ 0.82",
      rel(math.sqrt((1 - 2 / 4) / (1 - 2 / 8)), math.sqrt(2 / 3), 1e-12) and rel(math.sqrt(2 / 3), 0.82, 0.005))
Ee, Ll, rd = sp.symbols('E L rdot')
norm6 = -f6 * (Ee / f6) ** 2 + rd ** 2 / f6 + rs_ ** 2 * (Ll / rs_ ** 2) ** 2 + 1
check("6 確認問題6.3(2) 規格化の式から ṙ² = E² − (1 − 2M/r)(1 + L²/r²)",
      zero(sp.solve(norm6, rd ** 2)[0] - (Ee ** 2 - f6 * (1 + Ll ** 2 / rs_ ** 2))) if sp.solve(norm6, rd ** 2) else
      zero(sp.simplify(norm6 * f6).subs(rd ** 2, Ee ** 2 - f6 * (1 + Ll ** 2 / rs_ ** 2))))
rdot2 = (Ee ** 2 - f6 * (1 + Ll ** 2 / rs_ ** 2)).subs({Ee: 1, Ll: 0})
v_loc = sp.sqrt(rdot2) / (1 / f6) / f6     # |dr/dt| / (1 − 2M/r)、dr/dt = ṙ/ṫ、ṫ = 1/f
check("6 確認問題6.3(3) E = 1、L = 0：ṙ² = 2M/r、止まった観測者の測る速さ √(2M/r)、r = 5.8M で 0.59",
      zero(rdot2 - 2 * Ms / rs_) and zero(v_loc - sp.sqrt(2 * Ms / rs_)) and rel(math.sqrt(2 / 5.8), 0.59, 0.01))

# ── 第7節 近日点移動 ──
M7, r7, L7, E7 = sp.symbols('M r L E', positive=True)
f7 = 1 - 2 * M7 / r7
V7 = -M7 / r7 + L7 ** 2 / (2 * r7 ** 2) - M7 * L7 ** 2 / r7 ** 3
check("7 ステップ1・定理 (1 − 2M/r)(1 + L²/r²) の展開と ṙ²/2 + V = (E² − 1)/2",
      zero(sp.expand(f7 * (1 + L7 ** 2 / r7 ** 2)) - (1 - 2 * M7 / r7 + L7 ** 2 / r7 ** 2 - 2 * M7 * L7 ** 2 / r7 ** 3))
      and zero((E7 ** 2 - f7 * (1 + L7 ** 2 / r7 ** 2)) / 2 + V7 - (E7 ** 2 - 1) / 2))
check("7 式を読む 新しい項と遠心力の項の比 2M/r、水星で 5e-8；(E² − 1)/2 ≈ ε",
      zero((M7 * L7 ** 2 / r7 ** 3) / (L7 ** 2 / (2 * r7 ** 2)) - 2 * M7 / r7) and rel(2 * 1476.6 / 5.79e10, 5.1e-8, 0.02)
      and zero(sp.series(((1 + sp.Symbol('epsilon')) ** 2 - 1) / 2, sp.Symbol('epsilon'), 0, 2).removeO() - sp.Symbol('epsilon')))
dV7 = sp.diff(V7, r7)
check("7 ステップ2 dV/dr × r⁴ = Mr² − L²r + 3ML²、根 (L² ± √(L⁴ − 12M²L²))/(2M)",
      zero(sp.expand(dV7 * r7 ** 4) - (M7 * r7 ** 2 - L7 ** 2 * r7 + 3 * M7 * L7 ** 2))
      and all(zero((M7 * r7 ** 2 - L7 ** 2 * r7 + 3 * M7 * L7 ** 2).subs(r7, (L7 ** 2 + sg * sp.sqrt(L7 ** 4 - 12 * M7 ** 2 * L7 ** 2)) / (2 * M7))) for sg in (1, -1)))
V1 = V7.subs({M7: 1, L7: 4})
check("7 ステップ2・図7.1・確認問題7.1(1) L = 4M：円軌道 12M（谷、V = −1/27）と 4M（山、V = 0）",
      set(sp.solve(sp.diff(V1, r7), r7)) == {4, 12} and V1.subs(r7, 4) == 0 and V1.subs(r7, 12) == sp.Rational(-1, 27)
      and sp.diff(V1, r7, 2).subs(r7, 12) > 0 and sp.diff(V1, r7, 2).subs(r7, 4) < 0)
Vn1 = -1 / r7 + 8 / r7 ** 2
check("7 図7.1 ニュートン L = 4M の谷 C は r = 16M、V = −1/32", sp.solve(sp.diff(Vn1, r7), r7) == [16] and Vn1.subs(r7, 16) == sp.Rational(-1, 32))
V12 = V7.subs({M7: 1, L7: sp.sqrt(12)})
check("7 例題・図7.1 L² = 12M²：山と谷が r = 6M で重なる（V' = V'' = 0、V = −1/18）、中性子星 6M ≈ 12.4 km",
      sp.diff(V12, r7).subs(r7, 6) == 0 and sp.diff(V12, r7, 2).subs(r7, 6) == 0 and V12.subs(r7, 6) == sp.Rational(-1, 18)
      and rel(6 * 1.4 * 1.4766, 12.4, 0.005))
# ステップ3：軌道の方程式
phi7 = sp.Symbol('phi')
u7 = sp.Function('u')(phi7)
energy_u = L7 ** 2 * sp.diff(u7, phi7) ** 2 / 2 + V7.subs(r7, 1 / u7)
check("7 ステップ3 ṙ = −L u'（φ̇ = L u²）",
      zero(sp.diff(1 / u7, phi7) * L7 * u7 ** 2 + L7 * sp.diff(u7, phi7)))
check("7 定理（軌道の方程式）d/dφ[L²u'²/2 + V] = L²u'(u'' + u − M/L² − 3Mu²)",
      zero(sp.expand(sp.diff(energy_u, phi7) - L7 ** 2 * sp.diff(u7, phi7) * (sp.diff(u7, phi7, 2) + u7 - M7 / L7 ** 2 - 3 * M7 * u7 ** 2))))
check("7 式を読む 3L²u²：L² = Mr で 3M/r、水星 3M/a ≈ 8e-8", zero((3 * L7 ** 2 / r7 ** 2).subs(L7 ** 2, M7 * r7) - 3 * M7 / r7) and rel(3 * 1476.6 / 5.79e10, 7.7e-8, 0.02))
# ステップ5：u = A(1 + e cos kφ) を入れて係数をくらべる
A7, e7, k7 = sp.symbols('A e k', positive=True)
uA = A7 * (1 + e7 * sp.cos(k7 * phi7))
xk = sp.Symbol('X')
res_sub = sp.expand((sp.diff(uA, phi7, 2) + uA - M7 / L7 ** 2 - 3 * M7 * uA ** 2).subs(sp.cos(k7 * phi7), xk))
res_poly = sp.Poly(sp.expand(res_sub.subs(sp.cos(k7 * phi7), xk)), xk)
# cos² = (1 + cos 2kφ)/2：X² の係数の半分が定数と cos 2kφ に分かれる
c0_, c1_, c2_ = [res_poly.coeff_monomial(xk ** j) for j in (0, 1, 2)]
check("7 ステップ5 cos kφ の係数 Ae(1 − k²) − 6MA²e、定数 A − M/L² − 3MA²(1 + e²/2)、cos 2kφ は −(3/2)MA²e²",
      zero(c1_ - (A7 * e7 * (1 - k7 ** 2) - 6 * M7 * A7 ** 2 * e7))
      and zero(c0_ + c2_ / 2 - (A7 - M7 / L7 ** 2 - 3 * M7 * A7 ** 2 * (1 + e7 ** 2 / 2)))
      and zero(c2_ / 2 + sp.Rational(3, 2) * M7 * A7 ** 2 * e7 ** 2))
xs7 = sp.Symbol('x')
check("7 ステップ5・6 k = √(1 − 6MA) ≈ 1 − 3MA、2π/k ≈ 2π(1 + 3M²/L²)、余分 6πM²/L² = 6πM/p",
      zero(sp.series(sp.sqrt(1 - 6 * xs7), xs7, 0, 2).removeO() - (1 - 3 * xs7))
      and zero(sp.series(2 * sp.pi / (1 - 3 * xs7), xs7, 0, 2).removeO() - 2 * sp.pi * (1 + 3 * xs7))
      and zero((6 * sp.pi * M7 ** 2 / L7 ** 2).subs(L7 ** 2, M7 * sp.Symbol('p')) - 6 * sp.pi * M7 / sp.Symbol('p')))
bb = sp.Symbol('b')
check("7 手が止まりやすいところ u = A(1 + e cos kφ) + b cos 2kφ の u' = −k sin kφ (Ae + 4b cos kφ)",
      zero(sp.diff(uA + bb * sp.cos(2 * k7 * phi7), phi7) + k7 * sp.sin(k7 * phi7) * (A7 * e7 + 4 * bb * sp.cos(k7 * phi7))))
# 数値：軌道の方程式を解いて、近日点の進みが 6πM/p に合うか（M = 1、p = 2000、e = 0.5）
def perihelion_shift(Mv, pv, ev):
    L2 = Mv * pv
    def f(y):
        return np.array([y[1], Mv / L2 + 3 * Mv * y[0] ** 2 - y[0]])
    y = np.array([(1 + ev) / pv, 0.0])
    h = 2 * math.pi / 4000
    ph = 0.0
    prev = y.copy()
    peaks = []
    for _ in range(4000 * 3):
        k1 = f(y); k2 = f(y + h / 2 * k1); k3 = f(y + h / 2 * k2); k4 = f(y + h * k3)
        ynew = y + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        if y[1] > 0 and ynew[1] <= 0:       # u' が + から − ：u の極大（近日点）
            frac = y[1] / (y[1] - ynew[1])
            peaks.append(ph + frac * h)
        y = ynew; ph += h
    return peaks
pk = perihelion_shift(1.0, 2000.0, 0.5)
adv = pk[1] - pk[0] - 2 * math.pi if len(pk) >= 2 else None
check("7 定理（数値）軌道の方程式を解くと、近日点の進みは 6πM/p（M/p = 1/2000、e = 0.5）に 0.5% で一致",
      adv is not None and rel(adv, 6 * math.pi / 2000, 0.005))
d_merc = 6 * math.pi * 1.48e3 / (5.79e10 * (1 - 0.206 ** 2))
check("7 例題 水星：1周 5.03e-7 rad、100年 415 周、2.09e-4 rad ≈ 43 秒角（1 rad = 2.06e5 秒角）",
      rel(d_merc, 5.03e-7, 0.002) and rel(36525 / 88.0, 415, 0.002) and rel(415 * 5.03e-7, 2.09e-4, 0.002)
      and rel(2.09e-4 * 206265, 43.1, 0.005) and rel(180 / math.pi * 3600, 2.06e5, 0.002))
check("7 なぜ・よくある誤解 574 − 531 ≈ 43 秒角", abs(574 - 531 - 43) < 0.5)
check("7 図7.2 k = 0.9 で1周 40°、水星は1周約 0.1 秒角",
      rel(math.degrees(2 * math.pi * (1 / 0.9 - 1)), 40, 1e-9) and rel(d_merc * 206265, 0.10, 0.05))
# 確認問題7.1
rr = sp.Symbol('r', positive=True)
L2c = sp.solve(M7 * rr ** 2 - L7 ** 2 * rr + 3 * M7 * L7 ** 2, L7 ** 2)
check("7 確認問題7.1(2) 円軌道で L² = Mr²/(r − 3M)", len(L2c) == 1 and zero(L2c[0] - M7 * rr ** 2 / (rr - 3 * M7)))
E2c = ((1 - 2 * M7 / rr) * (1 + (M7 * rr ** 2 / (rr - 3 * M7)) / rr ** 2))
check("7 確認問題7.1(3) E² = (1 − 2M/r)²/(1 − 3M/r)、r = 6M で 8/9、E = 0.943、5.7%",
      zero(E2c - (1 - 2 * M7 / rr) ** 2 / (1 - 3 * M7 / rr)) and zero(E2c.subs(rr, 6 * M7) - sp.Rational(8, 9))
      and rel(math.sqrt(8 / 9), 0.943, 0.001) and rel(1 - math.sqrt(8 / 9), 0.057, 0.01))
# 確認問題7.2
u0, xi7 = sp.symbols('u_0 xi')
lin = sp.expand(3 * M7 * (u0 + xi7) ** 2).coeff(xi7, 1)
check("7 確認問題7.2(1)(2) 線形化 ξ'' + (1 − 6Mu0)ξ = 0、進み 2π(1/√(1 − 6M/r0) − 1) ≈ 6πM/r0",
      zero(lin - 6 * M7 * u0)
      and zero(sp.series(2 * sp.pi * (1 / sp.sqrt(1 - 6 * xs7) - 1), xs7, 0, 2).removeO() - 6 * sp.pi * xs7))
# 確認問題7.3
def prec7(a, e, P):
    return 6 * math.pi * 1.48e3 / (a * (1 - e * e)) * 36525 / P * 206265
check("7 確認問題7.3(1) 金星 8.6 秒角、地球 3.8 秒角", rel(prec7(1.08e11, 0.0068, 225), 8.6, 0.01) and rel(prec7(1.50e11, 0.017, 365), 3.8, 0.02))
aa = sp.Symbol('a', positive=True)
check("7 確認問題7.3(2) (1/a)·(1/a^(3/2)) = a^(−5/2)", zero((1 / aa) * aa ** sp.Rational(-3, 2) - aa ** sp.Rational(-5, 2)))
check("7 確認問題7.3(3) e = 0 で 41.2 秒角、離心率で 4.4% ふえる",
      rel(43.1 * (1 - 0.206 ** 2), 41.2, 0.005) and rel(1 / (1 - 0.206 ** 2), 1.044, 0.001))

# ── 第8節 光の曲がり ──
M8, r8, b8, E8, L8 = sp.symbols('M r b E L', positive=True)
rd8 = sp.Symbol('rdot')
null8 = -(1 - 2 * M8 / r8) * (E8 / (1 - 2 * M8 / r8)) ** 2 + rd8 ** 2 / (1 - 2 * M8 / r8) + r8 ** 2 * (L8 / r8 ** 2) ** 2
sol8 = sp.solve(null8, rd8 ** 2)
check("8 ステップ2 規格化 0 から ṙ² = E² − (1 − 2M/r)L²/r²", len(sol8) == 1 and zero(sol8[0] - (E8 ** 2 - (1 - 2 * M8 / r8) * L8 ** 2 / r8 ** 2)))
tt8, b8n = sp.symbols('t b_0', positive=True)
xs8, ys8 = tt8, b8n          # 直線 x = t、y = b
check("8 ステップ2 速さ1の直線 y = b では r² dφ/dt = x ẏ − y ẋ = −b（大きさ b が衝突径数）",
      zero(xs8 * sp.diff(ys8, tt8) - ys8 * sp.diff(xs8, tt8) + b8n))
phi8 = sp.Symbol('phi')
u8 = sp.Function('u')(phi8)
w8 = sp.Symbol('w')
expr8 = sp.expand(((E8 ** 2 - (1 - 2 * M8 * w8) * L8 ** 2 * w8 ** 2) / L8 ** 2).subs(E8, L8 / b8))
check("8 ステップ3 ṙ = −Lu' を入れて u'² = 1/b² − u² + 2Mu³（b = L/E）", zero(expr8 - (1 / b8 ** 2 - w8 ** 2 + 2 * M8 * w8 ** 3)))
lhs8 = sp.diff(sp.diff(u8, phi8) ** 2 - (1 / b8 ** 2 - u8 ** 2 + 2 * M8 * u8 ** 3), phi8)
check("8 定理（光の軌道の方程式）u'² = 1/b² − u² + 2Mu³ を微分すると 2u'(u'' + u − 3Mu²) = 0",
      zero(sp.expand(lhs8 - 2 * sp.diff(u8, phi8) * (sp.diff(u8, phi8, 2) + u8 - 3 * M8 * u8 ** 2))))
p0 = sp.Symbol('phi_0')
ul = sp.sin(phi8 - p0) / b8
check("8 式を読む・確認問題8.1(1) M = 0 で u = sin(φ − φ0)/b：u'' + u = 0、u'² + u² = 1/b²",
      zero(sp.diff(ul, phi8, 2) + ul) and zero(sp.diff(ul, phi8) ** 2 + ul ** 2 - 1 / b8 ** 2))
uW = sp.Symbol('u', positive=True)
W8 = uW ** 2 * (1 - 2 * M8 * uW)
check("8 例題・確認問題8.1(2) W = u²(1 − 2Mu) は u = 1/(3M) で最大 1/(27M²)、b_c = 3√3 M ≈ 5.2M、u = 3Mu² の円は r = 3M",
      sp.solve(sp.diff(W8, uW), uW) == [1 / (3 * M8)] and zero(W8.subs(uW, 1 / (3 * M8)) - 1 / (27 * M8 ** 2))
      and sp.diff(W8, uW, 2).subs(uW, 1 / (3 * M8)) < 0 and rel(3 * math.sqrt(3), 5.2, 0.002)
      and sp.solve(sp.Symbol('v') - 3 * M8 * sp.Symbol('v') ** 2, sp.Symbol('v')) == [0, 1 / (3 * M8)])
check("8 例題 3M：太陽 4.4 km、1.4M☉ の中性子星 6.2 km（どちらも星の中）", rel(3 * 1.4766, 4.4, 0.01) and rel(3 * 2.067, 6.2, 0.01) and 3 * 2.067 < 12)
u1 = M8 / (2 * b8 ** 2) * (3 + sp.cos(2 * phi8))
check("8 ステップ4 u1 = (M/(2b²))(3 + cos 2φ) は u1'' + u1 = 3M sin²φ/b² の解",
      zero(sp.diff(u1, phi8, 2) + u1 - 3 * M8 * sp.sin(phi8) ** 2 / b8 ** 2))
ufull = sp.sin(phi8) / b8 + u1
eps8 = sp.Symbol('epsilon')
z1 = sp.series(ufull.subs(phi8, eps8), eps8, 0, 2).removeO()
z2 = sp.series(ufull.subs(phi8, sp.pi + eps8), eps8, 0, 2).removeO()
check("8 ステップ5 u = 0 は φ ≈ −2M/b と π + 2M/b（M の1次）→ 曲がり 4M/b",
      zero(sp.solve(z1, eps8)[0] + 2 * M8 / b8) and zero(sp.solve(z2, eps8)[0] - 2 * M8 / b8))
def defl(bv, h=0.0005):
    u, v, psi, umax = 0.0, 1.0 / bv, 0.0, 0.0
    f = lambda w: 3 * w * w - w
    while psi < 3 * math.pi:
        k1u = v; k1v = f(u); k2u = v + h / 2 * k1v; k2v = f(u + h / 2 * k1u)
        k3u = v + h / 2 * k2v; k3v = f(u + h / 2 * k2u); k4u = v + h * k3v; k4v = f(u + h * k3u)
        un = u + h / 6 * (k1u + 2 * k2u + 2 * k3u + k4u); vn = v + h / 6 * (k1v + 2 * k2v + 2 * k3v + k4v)
        if un < 0:
            psi += h * u / (u - un)
            break
        u, v = un, vn; psi += h; umax = max(umax, u)
    return psi - math.pi, 1 / umax
dbig, _ = defl(500.0)
check("8 定理（数値）光の軌道の方程式を解くと、b = 500M で曲がりは 4M/b に 1% で一致", rel(dbig, 4 / 500, 0.01))
d75, rmin75 = defl(7.5)
d20, _ = defl(20.0)
check("8 図8.1 中性子星（5.8M）のそば：b = 7.5M で 56°（最も近い点 6.2M > 5.8M）、20M で 14°；4M/b は 31°、11°",
      abs(math.degrees(d75) - 56) < 1 and rmin75 > 5.8 and abs(math.degrees(d20) - 14) < 1
      and round(math.degrees(4 / 7.5)) == 31 and round(math.degrees(4 / 20)) == 11)
check("8 例題 太陽のふち：4 × 1.48e3/6.96e8 ≈ 8.5e-6 rad ≈ 1.75 秒角", rel(4 * 1.48e3 / 6.96e8, 8.5e-6, 0.01) and rel(4 * 1.48e3 / 6.96e8 * 206265, 1.75, 0.005))
ii8 = sp.integrate(M8 * b8 / (b8 ** 2 + tt8 ** 2) ** sp.Rational(3, 2), (tt8, -sp.oo, sp.oo))
check("8 式を読む・確認問題8.2(2) ニュートンの重力で ∫Mb/(b² + t²)^{3/2} dt = 2M/b（一般相対論の半分）", zero(ii8 - 2 * M8 / b8))
check("8 確認問題8.2(1)(3) 木星 0.017 秒角、シリウスB 222 秒角 ≈ 3.7 分角（R = 5.6e6 m）",
      rel(4 * 1.41 / 6.99e7 * 206265, 0.017, 0.03) and rel(4 * 1.51e3 / 5.6e6 * 206265, 222, 0.01) and rel(4 * 1.51e3 / 5.6e6, 1.08e-3, 0.01) and rel(1.08e-3 * 2.06e5, 222, 0.01) and rel(222 / 60, 3.7, 0.01))
DL, DS = sp.symbols('D_L D_S', positive=True)
DLS = DS - DL
alpha8 = sp.simplify(b8 / DLS + b8 / DL)
bsol = sp.solve(sp.Eq(4 * M8 / b8, alpha8), b8)
check("8 ステップ6 α = b/D_LS + b/D_L = bD_S/(D_L D_LS)、4M/b = α から θ_E = √(4M D_LS/(D_L D_S))",
      zero(alpha8 - b8 * DS / (DL * DLS)) and len(bsol) == 1 and zero(bsol[0] / DL - sp.sqrt(4 * M8 * DLS / (DL * DS))))
kpc = 3.09e19
def thE(Mm, dl, ds):
    return math.sqrt(4 * Mm * (ds - dl) / (dl * ds))
check("8 例題 星のレンズ：1.48 km、4 kpc、8 kpc → 1/(2.47e20 m)、4.9e-9 rad ≈ 1e-3 秒角",
      rel(8 * kpc, 2.47e20, 0.002) and rel(thE(1.48e3, 4 * kpc, 8 * kpc), 4.9e-9, 0.01) and abs(thE(1.48e3, 4 * kpc, 8 * kpc) * 206265 - 1e-3) < 0.05e-3)
check("8 確認問題8.3(1) 0.5M☉、2 kpc、8 kpc：1.21e-20 m⁻¹、6.0e-9 rad ≈ 1.2e-3 秒角",
      rel(6 / (2 * 8 * kpc), 1.21e-20, 0.005) and rel(thE(740, 2 * kpc, 8 * kpc), 6.0e-9, 0.01) and rel(thE(740, 2 * kpc, 8 * kpc) * 206265, 1.24e-3, 0.01))
check("8 確認問題8.3(2) D_L(D_S − D_L) は D_L = D_S/2 で最大", sp.solve(sp.diff(DL * (DS - DL), DL), DL) == [DS / 2])
Gpc = 3.09e25
check("8 確認問題8.3(3) 1.48e15 m、1 Gpc、2 Gpc：9.8e-6 rad ≈ 2 秒角",
      rel(thE(1.48e15, Gpc, 2 * Gpc), 9.8e-6, 0.01) and abs(thE(1.48e15, Gpc, 2 * Gpc) * 206265 - 2.0) < 0.05)
check("8 確認問題8.1(3) 中性子星の表面をかすめる光 b = R/√(1 − 2M/R) ≈ 14.8 km",
      rel(12 / math.sqrt(1 - 4.14 / 12), 14.8, 0.003) and rel(math.sqrt(1 - 4.14 / 12), 0.809, 0.001))
sg = sp.Symbol('sigma')
check("8 式を読む λ → aλ + c では直線のまま（2階微分0）、λ → σ² では余分な項がつく",
      sp.diff(2 * (3 * sg + 1), sg, 2) == 0 and sp.diff(2 * sg ** 2, sg, 2) != 0)

# ── 第9節 衛星の時計 ──
M9, r9, R9, Om9, vv9 = sp.symbols('M r R Omega v', positive=True)
dtau2 = (1 - 2 * M9 / r9) - r9 ** 2 * Om9 ** 2
check("9 ステップ1 dτ²/dt² = 1 − 2M/r − r²Ω²（赤道面の円運動）＝ 1 − 2M/r − v²",
      zero(dtau2.subs(Om9, vv9 / r9) - (1 - 2 * M9 / r9 - vv9 ** 2)))
lam9 = sp.Symbol('lambda')
check("9 定理 √(1 − 2M/r − v²) ≈ 1 − M/r − v²/2（M/r、v² の1次）",
      zero(sp.series(sp.sqrt(1 - 2 * lam9 * M9 / r9 - lam9 * vv9 ** 2), lam9, 0, 2).removeO().subs(lam9, 1) - (1 - M9 / r9 - vv9 ** 2 / 2)))
check("9 式を読む 円軌道 v² = M/r で 1 − 3M/(2r)", zero((1 - M9 / r9 - vv9 ** 2 / 2).subs(vv9 ** 2, M9 / r9) - (1 - 3 * M9 / (2 * r9))))
ME9 = GM_E / c0 ** 2
check("9 式を読む 自転 465 m/s の v²/(2c²) は M/R の約 0.2%", 0.0015 < (465 ** 2 / (2 * c0 ** 2)) / (ME9 / R_E) < 0.0025 and rel(ME9 / R_E, 7e-10, 0.01))
check("9 ステップ3 (1 − 3M/(2r))/(1 − M/R) ≈ 1 + M/R − M/r − M/(2r)（M の1次）",
      zero(sp.series(((1 - 3 * lam9 * M9 / (2 * r9)) / (1 - lam9 * M9 / R9)), lam9, 0, 2).removeO().subs(lam9, 1) - (1 + M9 / R9 - M9 / r9 - M9 / (2 * r9))))
day = 86400
rg = 2.656e7
grav9 = 4.43e-3 * (1 / 6.371e6 - 1 / rg)
vel9 = 4.43e-3 / (2 * rg)
check("9 例題 GPS：重力 5.29e-10（45.7 μs/日）、速さ 8.3e-11（7.2 μs/日）、合わせて 38.5 μs/日、光で 11.5 km",
      rel(grav9, 5.29e-10, 0.005) and rel(vel9, 8.3e-11, 0.01) and rel(grav9 * day * 1e6, 45.7, 0.005)
      and rel(vel9 * day * 1e6, 7.2, 0.01) and rel((grav9 - vel9) * day * 1e6, 38.5, 0.005) and rel(c0 * 38.5e-6, 11.5e3, 0.01))
check("9 例題 GPS の軌道 2.656e7 m は半日に1周（周期 ≈ 11.97 時間）", rel(2 * math.pi * math.sqrt(rg ** 3 / GM_E) / 3600, 11.97, 0.005))
check("9 例題・確認問題9.3(1) 10.23 MHz × 4.4647e-10 ≈ 4.57e-3 Hz、10.23 MHz − それ = 10.22999999543 MHz",
      rel(10.23e6 * 4.4647e-10, 4.57e-3, 0.002) and abs(10.23e6 * (1 - 4.4647e-10) - 10229999.99543) < 1e-5)
check("9 ステップ4 M/R − 3M/(2r) = 0 は r = 3R/2（高さ R/2 ≈ 3200 km）",
      sp.solve(M9 / R9 - 3 * M9 / (2 * r9), r9) == [3 * R9 / 2] and rel(6.371e6 / 2, 3.2e6, 0.01))
def net9(r):
    return 4.43e-3 * (1 / 6.371e6 - 1.5 / r) * day * 1e6
check("9 図9.1・確認問題9.2 ISS −24.7、GPS +38.5、静止衛星 +46.5 μs/日、k = 60.1 μs/日",
      rel(net9(6.771e6), -24.7, 0.005) and rel(net9(rg), 38.5, 0.005) and rel(net9(4.216e7), 46.5, 0.005)
      and rel(4.43e-3 / 6.371e6 * day * 1e6, 60.1, 0.002))
check("9 確認問題9.2(1)(2) ISS：重力で 3.6 μs 進み、速さで 28.3 μs 遅れる；1年で約 9.0 ms",
      rel(4.43e-3 * (1 / 6.371e6 - 1 / 6.771e6) * day * 1e6, 3.6, 0.02) and rel(4.43e-3 / (2 * 6.771e6) * day * 1e6, 28.3, 0.005)
      and rel(-net9(6.771e6) * 365 / 1e3, 9.0, 0.01))
E9sq = (1 - 2 * M9 / r9) ** 2 / (1 - 3 * M9 / r9)
L9sq = M9 * r9 ** 2 / (r9 - 3 * M9)
Om9sq = L9sq * (1 - 2 * M9 / r9) ** 2 / (E9sq * r9 ** 4)
check("9 確認問題9.1(1)(2) Ω² = M/r³（近似なし）、dτ/dt = √(1 − 3M/r) = (1 − 2M/r)/E",
      zero(Om9sq - M9 / r9 ** 3) and zero(sp.sqrt(1 - 2 * M9 / r9 - r9 ** 2 * M9 / r9 ** 3) - sp.sqrt(1 - 3 * M9 / r9))
      and zero(((1 - 2 * M9 / r9) ** 2 / E9sq) - (1 - 3 * M9 / r9)))
check("9 確認問題9.1(3) r = 6M で √(1/2) ≈ 0.71", rel(math.sqrt(0.5), 0.71, 0.005))
check("9 確認問題9.3(2)(3) 1 ns で 0.30 m、38.5 μs で 1.16e4 m；自転の遅れ 1.2e-12、1日 0.10 μs",
      rel(3.0e8 * 1e-9, 0.30, 1e-9) and rel(3.0e8 * 38.5e-6, 1.16e4, 0.005)
      and rel(465 ** 2 / (2 * (3.0e8) ** 2), 1.2e-12, 0.01) and rel(465 ** 2 / (2 * (3.0e8) ** 2) * day * 1e6, 0.10, 0.05))

# ── 入口テスト ──
xq = sp.Symbol('x')
check("入口1(1)(2) √(1 + x) ≈ 1 + x/2、1/√(1 − x) ≈ 1 + x/2；x = 1.4e-9 で差 ≈ x²/8 = 2.45e-19",
      zero(sp.series(sp.sqrt(1 + xq), xq, 0, 2).removeO() - (1 + xq / 2)) and zero(sp.series(1 / sp.sqrt(1 - xq), xq, 0, 2).removeO() - (1 + xq / 2))
      and zero(sp.series(sp.sqrt(1 - xq), xq, 0, 3).removeO() - (1 - xq / 2 - xq ** 2 / 8)) and rel((1.4e-9) ** 2 / 8, 2.45e-19, 1e-9))
GMq, Rq, zq, mq, rq = sp.symbols('GM R z m r', positive=True)
check("入口1(3) −GMm/(R + z) の z の1次の変化 = (GMm/R²) z = m g z",
      zero(sp.series(-GMq * mq / (Rq + zq), zq, 0, 2).removeO() - (-GMq * mq / Rq + GMq * mq / Rq ** 2 * zq)))
vq = sp.Symbol('v', positive=True)
check("入口2(1)(2) 脱出速度 √(2GM/R)；円軌道 v = √(GM/r)、T² = 4π²r³/GM",
      sp.solve(sp.Eq(vq ** 2 / 2 - GMq / Rq, 0), vq) == [sp.sqrt(2 * GMq / Rq)]
      and zero((2 * sp.pi * rq / sp.sqrt(GMq / rq)) ** 2 - 4 * sp.pi ** 2 * rq ** 3 / GMq))
check("入口2(3) 地球の脱出速度 ≈ 1.12e4 m/s", rel(math.sqrt(2 * 3.99e14 / 6.37e6), 1.12e4, 0.002))
bq = sp.Symbol('beta')
check("入口3(1)(3) 10√(1 − 0.36) = 8 年；√((1 − β)/(1 + β)) ≈ 1 − β",
      rel(10 * math.sqrt(1 - 0.36), 8, 1e-12) and zero(sp.series(sp.sqrt((1 - bq) / (1 + bq)), bq, 0, 2).removeO() - (1 - bq)))
uq, phq, ellq, Mq = sp.symbols('u phi ell M', positive=True)
uf = sp.Function('u')(phq)
# 入口4：エネルギーを u, u' で書き、φ で微分して (ℓ²/m)u' で割る
Eu = ellq ** 2 / (2 * mq) * sp.diff(uf, phq) ** 2 + ellq ** 2 / (2 * mq) * uf ** 2 - GMq * mq * uf
dE = sp.expand(sp.diff(Eu, phq) / (ellq ** 2 / mq * sp.diff(uf, phq)))
check("入口4(2)(3) U_eff = −GMm/r + ℓ²/(2mr²)；ṙ = −(ℓ/m)u'；エネルギーを微分して u'' + u = GMm²/ℓ²",
      zero(dE - (sp.diff(uf, phq, 2) + uf - GMq * mq ** 2 / ellq ** 2))
      and zero((mq / 2) * (ellq / mq) ** 2 * sp.diff(uf, phq) ** 2 - ellq ** 2 / (2 * mq) * sp.diff(uf, phq) ** 2))
aS, thS, phS = sp.symbols('a theta phi', positive=True)
gS = sp.diag(aS ** 2, aS ** 2 * sp.sin(thS) ** 2)
GS = christoffel(gS, [thS, phS])
RS = riemann(GS, [thS, phS])
check("入口5(1) 球面：Γ^θ_φφ = −sinθcosθ、Γ^φ_θφ = cotθ、ほかは0",
      zero(GS[0][1][1] + sp.sin(thS) * sp.cos(thS)) and zero(GS[1][0][1] - sp.cos(thS) / sp.sin(thS)) and zero(GS[1][1][0] - sp.cos(thS) / sp.sin(thS))
      and all(zero(GS[i][j][k]) for (i, j, k) in [(0, 0, 0), (0, 0, 1), (0, 1, 0), (1, 0, 0), (1, 1, 1)]))
check("入口5(2)(3) 赤道 θ = π/2：θ̈ = sinθcosθ φ̇² = 0；R^θ_φθφ = sin²θ、K = 1/a²",
      zero((sp.sin(thS) * sp.cos(thS)).subs(thS, sp.pi / 2)) and zero(RS[0][1][0][1] - sp.sin(thS) ** 2)
      and zero(aS ** 2 * RS[0][1][0][1] / gS.det() - 1 / aS ** 2))

# ── 到達テスト ──
check("到達1(3) gh/c² ≈ 1.09e-16、1日で 9.4e-12 s", rel(9.8 / 9.0e16, 1.09e-16, 0.002) and rel(9.8 / 9.0e16 * 86400, 9.4e-12, 0.005))
k1 = 2 * 3.99e14 / 6.37e6 ** 3
check("到達1(4) 2GM/R³ ≈ 3.09e-6 s⁻²、加速度 6.2e-6 m/s²、10 s で 3.1e-4 m（cosh の正確な解とも一致）",
      rel(k1, 3.09e-6, 0.002) and rel(k1 * 2.0, 6.2e-6, 0.005) and rel(0.5 * k1 * 2.0 * 100, 3.1e-4, 0.005)
      and rel(2.0 * (math.cosh(math.sqrt(k1) * 10) - 1), 0.5 * k1 * 2.0 * 100, 1e-4))
check("到達2(1) 1年 = 9.5e15 m、g = 1.09e-16 m⁻¹", rel(3.16e7 * 3.0e8, 9.5e15, 0.005) and rel(9.8 / 9.0e16, 1.09e-16, 0.002))
tq, xq2, gq, hq = sp.symbols('t x g h', positive=True)
check("到達2(2) dτ/dt = e^{gx}；比 e^{gh} ≈ 1 + gh", zero(sp.sqrt(sp.exp(2 * gq * xq2)) - sp.exp(gq * xq2))
      and zero(sp.series(sp.exp(gq * hq), hq, 0, 2).removeO() - (1 + gq * hq)))
fq = sp.Function('f')(xq2)
G2 = christoffel(sp.diag(-fq ** 2, 1), [tq, xq2])
R2 = riemann(G2, [tq, xq2])
check("到達2(4) −f²dt² + dx²：Γ^x_tt = f f'、Γ^t_tx = f'/f、R^x_txt = f f''",
      zero(G2[1][0][0] - fq * sp.diff(fq, xq2)) and zero(G2[0][0][1] - sp.diff(fq, xq2) / fq) and zero(R2[1][0][1][0] - fq * sp.diff(fq, xq2, 2)))
check("到達2(4) f = e^{gx} では g²e^{2gx}（平らでない）、f = 1 + gx では 0（平ら）",
      zero((fq * sp.diff(fq, xq2, 2)).subs(fq, sp.exp(gq * xq2)).doit() - gq ** 2 * sp.exp(2 * gq * xq2))
      and zero((fq * sp.diff(fq, xq2, 2)).subs(fq, 1 + gq * xq2).doit()))
vv = sp.Symbol('v', positive=True)
check("到達3(1) 往復の固有時 T√(1 − v²) < T（v = 0.6 で 0.8T）", rel(math.sqrt(1 - 0.36), 0.8, 1e-12))
Gexp = christoffel(sp.diag(-sp.exp(2 * gq * xq2), 1), [tq, xq2])
check("到達3(3) −e^{2gx}dt² + dx²：Γ^x_tt = g e^{2gx}、x = 0・ṫ = 1 で ẍ = −g",
      zero(Gexp[1][0][0] - gq * sp.exp(2 * gq * xq2)) and zero(-Gexp[1][0][0].subs(xq2, 0) + gq))
check("到達4(2) 白色矮星 |Φ| = 1.48e3/7.0e6 ≈ 2.1e-4", rel(1.48e3 / 7.0e6, 2.1e-4, 0.01))
Gr, rho4 = sp.symbols('G rho', positive=True)
x4 = sp.symbols('x1 x2 x3', real=True)
Phi4 = 2 * sp.pi * Gr * rho4 / 3 * sum(xx ** 2 for xx in x4)
H4 = sp.hessian(Phi4, x4)
check("到達4(3) 一様な球の中 ∂i∂jΦ = (4πGρ/3)δij、和は 4πGρ（= ∇²Φ）",
      zero(H4 - 4 * sp.pi * Gr * rho4 / 3 * sp.eye(3)) and zero(H4.trace() - 4 * sp.pi * Gr * rho4))
check("到達5(1)(2) 2M = 29.6 km；r = 100 km で g_tt = −0.704 = −(1 + 2Φ)；g_rr ≈ 1.42；√0.704 ≈ 0.839、1/0.839 ≈ 1.19",
      rel(2 * 14.8, 29.6, 1e-12) and rel(1 - 29.6 / 100, 0.704, 1e-12) and rel(1 + 2 * (-14.8 / 100), 0.704, 1e-12)
      and rel(1 / 0.704, 1.42, 0.002) and rel(math.sqrt(0.704), 0.839, 0.001) and rel(1 / math.sqrt(0.704), 1.19, 0.003))
M5 = 14.8
def F5(r):
    return math.sqrt(r * (r - 2 * M5)) + 2 * M5 * math.log(math.sqrt(r) + math.sqrt(r - 2 * M5))
num5 = sum(1 / math.sqrt(1 - 2 * M5 / (100 + (k + 0.5) * 100 / 200000)) for k in range(200000)) * 100 / 200000
check("到達5(3) 1次 100 + 14.8 ln2 ≈ 110.26 km；正確 F(200) − F(100) ≈ 112.28 km（数値積分と一致）、F(200) ≈ 282.38、F(100) ≈ 170.10",
      rel(100 + M5 * math.log(2), 110.26, 1e-4) and rel(F5(200) - F5(100), 112.28, 1e-4) and rel(num5, F5(200) - F5(100), 1e-6)
      and rel(F5(200), 282.38, 1e-4) and rel(F5(100), 170.10, 1e-4))
r6 = sp.Symbol('r', positive=True)
sol6 = sorted(float(x) for x in sp.solve(r6 ** 2 - 25 * r6 + 75, r6))
V6 = lambda r: -1 / r + 25 / (2 * r ** 2) - 25 / r ** 3
check("到達6(1) L = 5M：r² − 25Mr + 75M² = 0 → 3.49M（最大）と 21.5M（最小）",
      rel(sol6[0], 3.49, 0.002) and rel(sol6[1], 21.5, 0.002)
      and V6(sol6[1]) < V6(sol6[1] * 1.01) and V6(sol6[1]) < V6(sol6[1] * 0.99)
      and V6(sol6[0]) > V6(sol6[0] * 1.01) and V6(sol6[0]) > V6(sol6[0] * 0.99))
E6, L6, M6 = sp.symbols('E L M', positive=True)
u6 = sp.Function('u')(phq)
lhs6 = L6 ** 2 * sp.diff(u6, phq) ** 2 - (E6 ** 2 - (1 - 2 * M6 * u6) * (1 + L6 ** 2 * u6 ** 2))
d6 = sp.expand(sp.diff(lhs6, phq) / (2 * L6 ** 2 * sp.diff(u6, phq)))
check("到達6(2) L²u'² = E² − (1 − 2Mu)(1 + L²u²) を微分して u'' + u = M/L² + 3Mu²",
      zero(d6 - (sp.diff(u6, phq, 2) + u6 - M6 / L6 ** 2 - 3 * M6 * u6 ** 2)))
P6 = 2 * math.pi * math.sqrt((1.5e10) ** 3 / 1.33e20)
d6r = 6 * math.pi * 1.48e3 / (1.5e10 * 0.75)
N6 = 3.16e9 / P6
check("到達6(4) 1周 2.48e-6 rad、周期 1.00e6 s（11.6 日）、100年で約3160周、7.8e-3 rad ≈ 1.6e3 秒角（約27分角）、水星の約40倍",
      rel(d6r, 2.48e-6, 0.002) and rel(P6, 1.00e6, 0.002) and rel(P6 / 86400, 11.6, 0.005) and rel(N6, 3160, 0.002)
      and rel(d6r * N6, 7.8e-3, 0.01) and rel(d6r * N6 * 206265, 1.6e3, 0.02) and rel(d6r * N6 * 206265 / 60, 27, 0.02)
      and rel(d6r * N6 * 206265 / 43, 40, 0.1))
b7 = sp.Symbol('b', positive=True)
u7 = sp.Function('u')(phq)
e7 = sp.diff(u7, phq) ** 2 - (1 / b7 ** 2 - u7 ** 2 + 2 * M6 * u7 ** 3)
d7 = sp.expand(sp.diff(e7, phq) / (2 * sp.diff(u7, phq)))
check("到達7(1)(2) ヌル：L²u'² = E² − (1 − 2Mu)L²u² ⇔ u'² = 1/b² − u² + 2Mu³；微分して u'' + u = 3Mu²；r = 3M、b = 3√3M",
      zero(sp.expand((E6 ** 2 - (1 - 2 * M6 * uq) * L6 ** 2 * uq ** 2) / L6 ** 2 - ((E6 / L6) ** 2 - uq ** 2 + 2 * M6 * uq ** 3)))
      and zero(d7 - (sp.diff(u7, phq, 2) + u7 - 3 * M6 * u7 ** 2))
      and zero(((1 / (3 * M6)) ** 2 - 2 * M6 * (1 / (3 * M6)) ** 3) - 1 / (27 * M6 ** 2)) and rel(3 * math.sqrt(3), 5.2, 0.002))
check("到達7(3) 白色矮星のふち 4 × 1.48e3/7.0e6 ≈ 8.46e-4 rad ≈ 174 秒角（約2.9分角）、太陽の約100倍",
      rel(4 * 1.48e3 / 7.0e6, 8.46e-4, 0.002) and rel(4 * 1.48e3 / 7.0e6 * 206265, 174, 0.005) and rel(174 / 60, 2.9, 0.01)
      and rel(174 / 1.75, 100, 0.01))
Gpc = 3.09e25
check("到達7(4) 銀河団 θ_E = √(4M·2/(1·3)/Gpc) ≈ 1.13e-4 rad ≈ 23 秒角",
      rel(thE(1.48e17, Gpc, 3 * Gpc), 1.13e-4, 0.005) and rel(thE(1.48e17, Gpc, 3 * Gpc) * 206265, 23, 0.02))
M8, r8, v8 = sp.symbols('M r v', positive=True)
check("到達8(1) √(1 − 2M/r − v²) の1次、v² = M/r で 1 − 3M/(2r)",
      zero(sp.series(sp.sqrt(1 - 2 * M8 * sp.Symbol('e') / r8 - v8 ** 2 * sp.Symbol('e')), sp.Symbol('e'), 0, 2).removeO().subs(sp.Symbol('e'), 1).subs(v8 ** 2, M8 / r8)
           - (1 - 3 * M8 / (2 * r8))))
d8 = 4.43e-3 / 6.37e6 - 1.5 * 4.43e-3 / 2.96e7
check("到達8(2) ガリレオ：6.95e-10 − 2.24e-10 = 4.71e-10、1日 40.7 μs、12.2 km",
      rel(4.43e-3 / 6.37e6, 6.95e-10, 0.002) and rel(1.5 * 4.43e-3 / 2.96e7, 2.24e-10, 0.003) and rel(d8, 4.71e-10, 0.002)
      and rel(d8 * 86400 * 1e6, 40.7, 0.002) and rel(3.0e8 * d8 * 86400, 1.22e4, 0.002))
check("到達8(3) 火星：r = 3R/2、高さ R/2 ≈ 1.70e6 m（GM によらない）", rel(3.39e6 / 2, 1.70e6, 0.005))


# ── 審査のあとに足した検算（役7） ──
# SI に戻す：u'' + u = M/L² + 3Mu² で M → GM/c²、L → L/c とすると u'' + u = GM/L² + 3GMu²/c²
_G, _c, _M, _L, _u = sp.symbols('G c M L u', positive=True)
check("SI に戻す 軌道の方程式：M → GM/c²、L → L/c で u'' + u = GM/L² + 3GMu²/c²",
      sp.simplify((_M / _L**2 + 3 * _M * _u**2).subs({_M: _G * _M / _c**2, _L: _L / _c}) - (_G * _M / _L**2 + 3 * _G * _M * _u**2 / _c**2)) == 0)
# 第7節 例題：谷の位置 r₊ = (L² + √(L⁴ − 12M²L²))/(2M) は、L² ≥ 12M² のすべてで 6M 以上
_ok = True
for _L2 in np.linspace(12.0, 400.0, 2000):
    _rp = (_L2 + math.sqrt(_L2**2 - 12 * _L2)) / 2
    _ok &= _rp >= 6 - 1e-9
check("第7節 例題 安定な円軌道の半径 r₊ ≥ 6M（L² ≥ 12M² のすべて、M = 1）", _ok)
# 第7節 深追い注意：PSR B1913+16 の近日点移動 約4.2°/年（Pb = 7.752 h、e = 0.617、合わせて 2.83 太陽質量）
_Pb = 7.752 * 3600; _e = 0.617; _Tsun = 4.925490947e-6
_wdot = 3 * (2 * math.pi / _Pb)**(5 / 3) * (_Tsun * 2.828)**(2 / 3) / (1 - _e**2)
check("第7節 深追い注意 PSR B1913+16：近日点の向きが1年に約4.2°進む", round(math.degrees(_wdot) * 3.15576e7, 1) == 4.2)
# 第8節 深追い注意：g_rr を1に置きかえると、曲がる角は 2M/b（M/b = 1e-4 で数値積分）
from scipy.integrate import quad
_Mv = 1e-4; _b = 1.0
# 光：(dr/dλ)² = E²/(1 − 2M/r) − L²/r²（g_rr = 1）、dφ/dλ = L/r²。E = 1、L = b。
def _rhs(r):
    return 1 / (1 - 2 * _Mv / r) - _b**2 / r**2
from scipy.optimize import brentq
_r0 = brentq(_rhs, 0.5, 1.5)
# φ の変化：2∫ (b/r²) / √(rhs) dr を、r = r0/w（w ∈ (0, 1)）で積分しやすい形に
def _integrand(w):
    r = _r0 / w
    return (_b / r**2) / math.sqrt(_rhs(r)) * (_r0 / w**2)
_I, _ = quad(_integrand, 0, 1, limit=400, points=[1.0])
_defl = 2 * _I - math.pi
check("第8節 深追い注意 g_rr = 1 の計量では、曲がる角が 2M/b（相対 2% 以内）", rel(_defl, 2 * _Mv / _b, 0.02))
# 入口テスト5(3)：R^θ_φθφ = sin²θ（ガウス曲率の部分は外した）
_th = sp.symbols('theta')
_Gtpp = -sp.sin(_th) * sp.cos(_th); _Gptp = sp.cos(_th) / sp.sin(_th)
check("入口5(3) 球面の R^θ_φθφ = ∂θ Γ^θ_φφ − Γ^θ_φφ Γ^φ_θφ = sin²θ", sp.simplify(sp.diff(_Gtpp, _th) - _Gtpp * _Gptp - sp.sin(_th)**2) == 0)
# 第9節 深追い注意：ガリレオ 5・6 の軌道（長半径 27977 km、離心率 0.162）で、高さの上下 2ae ≈ 9000 km の程度（ESA の「約 8500 km」と同じ程度）
check("第9節 深追い注意 ガリレオの楕円軌道の上下 2ae が 8000〜9500 km", 8000 < 2 * 27977 * 0.162 < 9500)

print("すべて OK" if ok_all else "NG があります")
