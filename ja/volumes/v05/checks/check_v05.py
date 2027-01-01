#!/usr/bin/env python3
"""第5巻「保存則」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy で計算して確かめる。
使い方: python3 -B ja/volumes/v05/checks/check_v05.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import sympy as sp
import math

t, x, y, z, s, u = sp.symbols("t x y z s u", real=True)
om, g, m, k, R = sp.symbols("omega g m k R", positive=True)
I = sp.I
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, tol):
    return abs(float(a) - float(b)) <= tol


V = sp.Matrix
dot = lambda a, b: (a.T * b)[0]
cross = lambda a, b: a.cross(b)
norm = lambda a: sp.sqrt(dot(a, a))





# ── 第1節 ─────────────────────────────────────────
F0, T0, m1, m2 = sp.symbols("F_0 T m_1 m_2", positive=True)
ft = lambda tt: 20 * sp.sin(sp.pi * (tt - 1) / 4) ** 2
check("1 図1.1 山の面積 40、平均 10（幅 4）", sp.integrate(ft(t), (t, 1, 5)) == 40)
check("1 例題 バット：Δp = −10.5、平均 ≈ −1.1×10⁴ N、重さの約7000倍", close(0.15 * (-40) - 0.15 * 30, -10.5, 1e-12) and close(-10.5 / 1e-3, -1.05e4, 1e-6) and close(10.5e3 / (0.15 * 9.8), 7143, 1))
check("1 例題 氷の上：70 v_A + 50×1.4 = 0 → v_A = −1.0、運動エネルギー 84 J", sp.solve(70 * x + 50 * sp.Rational(14, 10), x) == [-1] and close(0.5 * 70 * 1.0**2 + 0.5 * 50 * 1.4**2, 84, 1e-9))
check("1 step1 一定の力なら力積 F(t2 − t1)", sp.integrate(F0, (t, 0, T0)) == F0 * T0)
check("1.1 Δp = −0.87 − 1.16 = −2.03、平均 ≈ 5.1×10² N", close(0.058 * (-15) - 0.058 * 20, -2.03, 1e-9) and close(2.03 / 4.0e-3, 507.5, 1e-9))
J12 = sp.integrate(F0 * sp.sin(sp.pi * t / T0), (t, 0, T0))
check("1.2 J = 2F0T/π、速さ 2F0T/(πm)、平均 2F0/π ≈ 0.64F0", sp.simplify(J12 - 2 * F0 * T0 / sp.pi) == 0 and close(2 / math.pi, 0.64, 0.005))
check("1.3 V = −1.5 m/s、運動エネルギー 270 + 135 = 405 J", sp.solve(60 * 3 + 120 * x, x) == [sp.Rational(-3, 2)] and close(0.5 * 60 * 9 + 0.5 * 120 * 2.25, 405, 1e-9))
check("1.4 v3 = (−6, −8)、速さ 10", V([0, 0]) - V([6, 0]) - V([0, 8]) == V([-6, -8]) and sp.sqrt(36 + 64) == 10)


# ── 第2節 ─────────────────────────────────────────
v1s, v2s, e_ = sp.symbols("v_1 v_2 e", real=True)
M2 = m1 + m2; u2 = v1s - v2s
v1p = v1s - (1 + e_) * m2 / M2 * u2
v2p = v2s + (1 + e_) * m1 / M2 * u2
check("2 step2 あとの速度は運動量を保存し、離れる速さ = e × 近づく速さ", sp.simplify(m1 * v1p + m2 * v2p - (m1 * v1s + m2 * v2s)) == 0 and sp.simplify((v2p - v1p) - e_ * u2) == 0)
dK = sp.Rational(1, 2) * (m1 * v1p**2 + m2 * v2p**2 - m1 * v1s**2 - m2 * v2s**2)
check("2 step3 K' − K = −(1/2) m1m2/(m1+m2) (1 − e²)(v1 − v2)²", sp.simplify(dK + sp.Rational(1, 2) * m1 * m2 / M2 * (1 - e_**2) * u2**2) == 0)
check("2 確かめ 同じ質量・e = 1・v2 = 0 で速度が入れかわる", sp.simplify(v1p.subs({m2: m1, e_: 1, v2s: 0})) == 0 and sp.simplify(v2p.subs({m2: m1, e_: 1, v2s: 0}) - v1s) == 0)
Vb = (2 * 9.8 * 0.20) ** 0.5
check("2 例題 振り子：V ≈ 1.98、v = 201V ≈ 4.0×10²、失われる割合 2.0/2.01 ≈ 0.995", close(Vb, 1.98, 0.005) and close(201 * Vb, 398, 1) and close(2.0 / 2.01, 0.995, 0.0005) and sp.simplify((sp.Rational(1, 2) * m1 * m2 / M2 * v1s**2) / (sp.Rational(1, 2) * m1 * v1s**2) - m2 / M2) == 0)
va, vb_ = sp.symbols("va vb", real=True)
check("2 step4 |v|² = |v1'|² + |v2'|² + 2 v1'·v2'（内積の展開）", sp.expand((V([va, vb_]) + V([x, y])).dot(V([va, vb_]) + V([x, y])) - (V([va, vb_]).dot(V([va, vb_])) + V([x, y]).dot(V([x, y])) + 2 * V([va, vb_]).dot(V([x, y])))) == 0)
sub21 = {m1: 2, m2: 1, v1s: 3, v2s: 0, e_: sp.Rational(1, 2)}
check("2.1 v1' = 1.5、v2' = 3.0、失われる 2.25 J（9.0 − 6.75）", v1p.subs(sub21) == sp.Rational(3, 2) and v2p.subs(sub21) == 3 and -dK.subs(sub21) == sp.Rational(9, 4) and close(0.5 * 2 * 9 - (0.5 * 2 * 2.25 + 0.5 * 9), 2.25, 1e-12))
check("2.2 弾性：v1' = (m1 − m2)v1/(m1 + m2)、v2' = 2m1v1/(m1 + m2)、極限 −v1・0 と v1・2v1", sp.simplify(v1p.subs({e_: 1, v2s: 0}) - (m1 - m2) / M2 * v1s) == 0 and sp.simplify(v2p.subs({e_: 1, v2s: 0}) - 2 * m1 / M2 * v1s) == 0 and sp.limit(((m1 - m2) / M2).subs(m1, x * m2), x, 0) == -1 and sp.limit(((2 * m1) / M2).subs(m1, x * m2), x, sp.oo) == 2)
check("2.3 0.80² × 1.0 = 0.64 m、n 回で 0.64ⁿ", close(0.80**2, 0.64, 1e-12))
check("2.4 60°、成分の式 2.0 = v1'cos30° + v2'cos60°・0 = v1'sin30° − v2'sin60° → v2' = 1.0、v1' = √3 ≈ 1.7、(√3)² + 1² = 4", sp.solve([sp.Eq(2, sp.Symbol("a") * sp.cos(sp.pi / 6) + sp.Symbol("b") * sp.cos(sp.pi / 3)), sp.Eq(0, sp.Symbol("a") * sp.sin(sp.pi / 6) - sp.Symbol("b") * sp.sin(sp.pi / 3))], [sp.Symbol("a"), sp.Symbol("b")]) == {sp.Symbol("a"): sp.sqrt(3), sp.Symbol("b"): 1} and close(2 * math.cos(math.radians(30)), 1.73, 0.005) and close(2 * math.sin(math.radians(30)), 1.0, 1e-12))


# ── 第3節 ─────────────────────────────────────────
check("3 例題 X = (0 + 12)/4 = 3.0 m、距離の比 3 : 1", sp.Rational(1 * 0 + 3 * 4, 4) == 3 and (3 - 0) / (4 - 3) == 3)
zf3 = lambda xx: 25 - 25 * ((xx - 50) / 50) ** 2
zf3b = lambda xx: 25 - 25 * ((xx - 50) / 100) ** 2
check("3 例題・図3.1 花火：重心 100 m、かけら1 50 m → かけら2 150 m（水平の速さ2倍で同じ時刻に着地）", sp.solve(sp.Eq((50 + x) / 2, 100), x) == [150] and zf3(100) == 0 and zf3b(150) == 0 and zf3(50) == 25 and zf3b(50) == 25)
check("3.1 重心 (1.0, 2.0)", (sp.Rational(0 + 6 + 0, 6), sp.Rational(0 + 0 + 12, 6)) == (1, 2))
db = sp.symbols("d_b", real=True)
check("3.2 50d_p + 100d_b = 0、d_p − d_b = 3 → d_b = −1.0、d_p = 2.0", sp.solve([50 * x + 100 * db, x - db - 3], [x, db]) == {x: 2, db: -1})
check("3.3 (m·R/2 + 2m·x)/3m = R → x = 5R/4", sp.solve(sp.Eq((R / 2 + 2 * x) / 3, R), x) == [5 * R / 4])


# ── 第4節 ─────────────────────────────────────────
v0s, d_ = sp.symbols("v_0 d", positive=True)
rr4 = V([v0s * t, d_, 0]); vv4 = V([v0s, 0, 0])
check("4 例題 まっすぐ進む質点：L = (0, 0, −m v0 d) で一定", m * cross(rr4, vv4) == V([0, 0, -m * v0s * d_]))
th4 = sp.symbols("theta", positive=True)
check("4 例題 ドア：16 N·m、30°で 8.0、0.20 m なら 80 N", close(0.80 * 20, 16, 1e-12) and close(0.80 * 20 * 0.5, 8.0, 1e-12) and close(16 / 0.20, 80, 1e-12))
foot = (2.6 - 2.6 * math.cos(math.radians(60)) ** 2, -2.6 * math.cos(math.radians(60)) * math.sin(math.radians(60)))
check("4 図4.2 うでの長さ = 2.6 sin60° で、垂線の足は作用線の上", close(math.hypot(*foot), 2.6 * math.sin(math.radians(60)), 1e-9) and close((foot[0] - 2.6) * math.sin(math.radians(60)) - foot[1] * math.cos(math.radians(60)), 0, 1e-9))
fx, fy, fz, gx, gy, gz = [sp.Function(n)(t) for n in ("rx", "ry", "rz", "px", "py", "pz")]
rv, pv = V([fx, fy, fz]), V([gx, gy, gz])
check("4 step2 外積の微分 (r × p)' = r' × p + r × p'", sp.simplify(cross(rv, pv).diff(t) - (cross(rv.diff(t), pv) + cross(rv, pv.diff(t)))) == sp.zeros(3, 1))
ri, rj, Fij = V(sp.symbols("a1 a2 a3")), V(sp.symbols("b1 b2 b3")), sp.symbols("lam")
check("4 step3 結ぶ直線に沿う内力のトルクは打ち消し合う", sp.simplify(cross(ri, Fij * (ri - rj)) + cross(rj, -Fij * (ri - rj))) == sp.zeros(3, 1))
check("4.1 L = 2·(0, 0, 25) = (0, 0, 50)、r·v = 0、m|r||v| = 50", 2 * cross(V([3, 4, 0]), V([-4, 3, 0])) == V([0, 0, 50]) and dot(V([3, 4, 0]), V([-4, 3, 0])) == 0)
check("4.2 N = (0, 0, 1.5)（反時計回り）", cross(V([sp.Rational(1, 5), sp.Rational(1, 10), 0]), V([5, 10, 0])) == V([0, 0, sp.Rational(3, 2)]))
check("4.3 30×1.5 = 45×d → d = 1.0 m", sp.solve(30 * sp.Rational(3, 2) - 45 * x, x) == [1])
gg = sp.symbols("g", positive=True)
r44 = V([v0s * t, 0, -gg * t**2 / 2]); L44 = m * cross(r44, r44.diff(t)); N44 = cross(r44, V([0, 0, -m * gg]))
check("4.4 L = (0, m g v0 t²/2, 0)、N = (0, m g v0 t, 0)、dL/dt = N", sp.simplify(L44 - V([0, m * gg * v0s * t**2 / 2, 0])) == sp.zeros(3, 1) and sp.simplify(N44 - V([0, m * gg * v0s * t, 0])) == sp.zeros(3, 1) and sp.simplify(L44.diff(t) - N44) == sp.zeros(3, 1))


# ── 第5節 ─────────────────────────────────────────
fF = sp.symbols("f")
rr5 = V(sp.symbols("x1 x2 x3")); rn5 = sp.sqrt(dot(rr5, rr5))
check("5 step1 中心力のトルク r × f r̂ = 0", sp.simplify(cross(rr5, fF * rr5 / rn5)) == sp.zeros(3, 1))
xs = [sp.Function(n)(t) for n in ("X", "Y", "Z")]; rt5 = V(xs)
check("5 最も近い・遠い点：d(r·r)/dt = 2 r·v", sp.simplify(dot(rt5, rt5).diff(t) - 2 * dot(rt5, rt5.diff(t))) == 0)
Rr, w5 = sp.symbols("R omega", positive=True)
check("5 式を読む 円：πR²/(2π/ω) = R²ω/2 = |L|/(2m)", sp.simplify(sp.pi * Rr**2 / (2 * sp.pi / w5) - Rr**2 * w5 / 2) == 0 and sp.simplify(m * Rr**2 * w5 / (2 * m) - Rr**2 * w5 / 2) == 0)
v2e = 1.47e11 * 3.03e4 / 1.52e11
check("5 例題 地球：v2 ≈ 2.93×10^4 m/s、3%ほど遅い", abs(v2e - 2.93e4) < 0.005e4 and 0.025 < (3.03e4 - v2e) / 3.03e4 < 0.035)
wq = sp.solve(2 * sp.Rational(64, 100) * 2 - 2 * sp.Rational(16, 100) * x, x)
check("5 例題 腕：ω' = 8.0、速さ 1.6 → 3.2、運動エネルギー4倍", wq == [8] and close(0.80 * 2.0, 1.6, 1e-12) and close(0.40 * 8.0, 3.2, 1e-12) and close((3.2 / 1.6) ** 2, 4, 1e-12))
# 図5.2：楕円の上の点、2つの扇形の面積、速度の矢印の長さの比
S1 = [(0.688, -1.045), (0.785, -0.899), (0.870, -0.739), (0.942, -0.567), (0.995, -0.384), (1.029, -0.194), (1.040, 0.000), (1.029, 0.194), (0.995, 0.384), (0.942, 0.567), (0.870, 0.739), (0.785, 0.899), (0.688, 1.045)]
S2 = [(-4.134, 0.292), (-4.142, 0.243), (-4.149, 0.195), (-4.154, 0.146), (-4.157, 0.097), (-4.159, 0.049), (-4.160, 0.000), (-4.159, -0.049), (-4.157, -0.097), (-4.154, -0.146), (-4.149, -0.195), (-4.142, -0.243), (-4.134, -0.292)]
onell = all(abs((px + 1.56) ** 2 / 2.6**2 + py**2 / 2.08**2 - 1) < 2e-3 for px, py in S1 + S2)
def fan(pts):
    return sum(0.5 * (x1 * y2 - x2 * y1) for (x1, y1), (x2, y2) in zip(pts, pts[1:]))
check("5 図5.2 点は楕円の上、2つの扇形の面積は 1% 以内で等しい", onell and abs(fan(S1) - fan(S2)) / fan(S1) < 0.01)
check("5 図5.2 速度の矢印の長さ 1.0 : 0.25 = 4.16 : 1.04", close(1.0 / 0.25, 4.16 / 1.04, 1e-9))
d5, v05, t15, Dt = sp.symbols("d v_0 t_1 Delta_t", positive=True)
tri = sp.Rational(1, 2) * cross(V([v05 * t15, d5, 0]), V([v05 * (t15 + Dt), d5, 0]))[2]
check("5.1 三角形の面積 = d v0 Δt / 2（t1 によらない）、Δt で割ると |L|/(2m)", sp.simplify(sp.Abs(tri) - d5 * v05 * Dt / 2) == 0 and sp.simplify(d5 * v05 * Dt / 2 / Dt - m * v05 * d5 / (2 * m)) == 0)
rs = sp.symbols("r", positive=True)
L52 = sp.Rational(1, 5) * sp.Rational(1, 2) * 2
v52 = L52 / (sp.Rational(1, 5) * rs); T52 = sp.Rational(1, 5) * v52**2 / rs
W52 = sp.integrate(T52, (rs, sp.Rational(1, 4), sp.Rational(1, 2)))
K1 = sp.Rational(1, 2) * sp.Rational(1, 5) * 2**2; K2 = sp.Rational(1, 2) * sp.Rational(1, 5) * 4**2
check("5.2 v = 4.0、K: 0.40 → 1.6 J、T = 0.20/r³、W = 1.2 J = ΔK", v52.subs(rs, sp.Rational(1, 4)) == 4 and K1 == sp.Rational(2, 5) and K2 == sp.Rational(8, 5) and sp.simplify(T52 - sp.Rational(1, 5) / rs**3) == 0 and W52 == sp.Rational(6, 5) and W52 == K2 - K1)
v53 = 8.8e10 * 5.5e4 / 5.3e12
check("5.3 v2 ≈ 9.1×10^2 m/s（60分の1ほど）、面積速度 ≈ 2.4×10^15 m²/s", abs(v53 - 9.1e2) < 5 and 55 < 5.5e4 / v53 < 65 and abs(0.5 * 8.8e10 * 5.5e4 - 2.4e15) < 0.05e15)
r54 = Rr * V([sp.cos(w5 * t), sp.sin(w5 * t), 0]); v54 = r54.diff(t); F54 = -m * w5**2 * r54; rA = V([Rr, 0, 0])
LO = m * cross(r54, v54); LA = m * cross(r54 - rA, v54); NA = cross(r54 - rA, F54)
check("5.4 L_O = (0,0,mR²ω)、L_A = (0,0,mR²ω(1−cos ωt))、N_A = (0,0,mR²ω² sin ωt) = dL_A/dt", sp.simplify(LO - V([0, 0, m * Rr**2 * w5])) == sp.zeros(3, 1) and sp.simplify(LA - V([0, 0, m * Rr**2 * w5 * (1 - sp.cos(w5 * t))])) == sp.zeros(3, 1) and sp.simplify(NA - V([0, 0, m * Rr**2 * w5**2 * sp.sin(w5 * t)])) == sp.zeros(3, 1) and sp.simplify(LA.diff(t) - NA) == sp.zeros(3, 1))


# ── 第6節 ─────────────────────────────────────────
X, Y, Z = sp.symbols("X Y Z", real=True)
sig = 1 + X * Y
check("6 例題 板：先に x でも先に y でも 3 kg（内側 2 + 2y、1 + x/2）", sp.integrate(sig, (X, 0, 2)) == 2 + 2 * Y and sp.integrate(sp.integrate(sig, (X, 0, 2)), (Y, 0, 1)) == 3 and sp.integrate(sig, (Y, 0, 1)) == 1 + X / 2 and sp.integrate(sp.integrate(sig, (Y, 0, 1)), (X, 0, 2)) == 3)
nn = 400
rs6 = sum((1 + (2 * i / nn) * (j / nn)) * (2 / nn) * (1 / nn) for i in range(nn) for j in range(nn))
check("6 ステップ1 和は n を大きくすると 3 に近づく（n = 400 で 1% 以内）", abs(rs6 - 3) < 0.03)
check("6 例題 三角形 xy：どちらの順でも 1/8、面積 1/2", sp.integrate(sp.integrate(X * Y, (Y, 0, X)), (X, 0, 1)) == sp.Rational(1, 8) and sp.simplify(sp.integrate(X * Y, (X, Y, 1)) - Y * (1 - Y**2) / 2) == 0 and sp.integrate(sp.integrate(X * Y, (X, Y, 1)), (Y, 0, 1)) == sp.Rational(1, 8) and sp.integrate(X, (X, 0, 1)) == sp.Rational(1, 2))
inner6 = sp.integrate(1 - X - Y, (Y, 0, 1 - X))
check("6 例題 四面体：内側 (1−x)²/2、体積 1/6 = (1/2)·1/3", sp.simplify(inner6 - (1 - X)**2 / 2) == 0 and sp.integrate(inner6, (X, 0, 1)) == sp.Rational(1, 6))
rr, dr, dph = sp.symbols("r Delta_r Delta_phi", positive=True)
check("6 ステップ6 扇形の差 = rΔrΔφ + (Δr)²Δφ/2", sp.expand(sp.Rational(1, 2) * (rr + dr)**2 * dph - sp.Rational(1, 2) * rr**2 * dph - (rr * dr * dph + dr**2 * dph / 2)) == 0)
RR = sp.symbols("R", positive=True); ph = sp.symbols("phi")
check("6 式を読む 円の面積 πR²", sp.integrate(sp.integrate(rr, (rr, 0, RR)), (ph, 0, 2 * sp.pi)) == sp.pi * RR**2)
hin = sp.integrate(sp.sqrt(RR**2 - rr**2) * rr, (rr, 0, RR))
check("6 例題 半球：内側 R³/3、体積 (2/3)πR³", sp.simplify(hin - RR**3 / 3) == 0 and sp.simplify(2 * sp.pi * hin - sp.Rational(2, 3) * sp.pi * RR**3) == 0)
nr, nph = 300, 300
pol = sum(((k + 0.5) / nr) * (1 / nr) * (2 * math.pi / nph) for k in range(nr) for _ in range(nph))
check("6 極座標の和（r Δr Δφ）で半径1の円の面積 π に近づく", abs(pol - math.pi) < 1e-3)
check("6.1 (x + 2y)：どちらの順でも 21（内側 9/2 + 6y、2x + 4）", sp.integrate(X + 2 * Y, (X, 0, 3)) == sp.Rational(9, 2) + 6 * Y and sp.integrate(X + 2 * Y, (Y, 0, 2)) == 2 * X + 4 and sp.integrate(sp.integrate(X + 2 * Y, (X, 0, 3)), (Y, 0, 2)) == 21 and sp.integrate(sp.integrate(X + 2 * Y, (Y, 0, 2)), (X, 0, 3)) == 21)
check("6.1 (2) x y² = (9/2)(8/3) = 12", sp.integrate(sp.integrate(X * Y**2, (X, 0, 3)), (Y, 0, 2)) == 12 and sp.integrate(X, (X, 0, 3)) * sp.integrate(Y**2, (Y, 0, 2)) == 12)
check("6.2 面積 1/6、∬x = 1/12、逆順（x: y → √y）でも 1/6", sp.integrate(X - X**2, (X, 0, 1)) == sp.Rational(1, 6) and sp.integrate(X * (X - X**2), (X, 0, 1)) == sp.Rational(1, 12) and sp.integrate(sp.sqrt(Y) - Y, (Y, 0, 1)) == sp.Rational(1, 6))
aa, r0 = sp.symbols("a rho_0", positive=True)
M63 = sp.integrate(sp.integrate(sp.integrate(r0 * (1 + Z / aa), (Z, 0, aa)), (Y, 0, aa)), (X, 0, aa))
check("6.3 (1) M = (3/2) ρ0 a³、数値 12 kg", sp.simplify(M63 - sp.Rational(3, 2) * r0 * aa**3) == 0 and close(1.5 * 1.0e3 * 0.20**3, 12, 1e-9))
zi = sp.integrate(Z, (Z, 0, 1 - X - Y)); zj = sp.integrate(zi, (Y, 0, 1 - X))
check("6.3 (2) 四面体の ∭z dV = 1/24（途中 (1−x)³/6）", sp.simplify(zj - (1 - X)**3 / 6) == 0 and sp.integrate(zj, (X, 0, 1)) == sp.Rational(1, 24))
s0 = sp.symbols("sigma_0", positive=True)
M64 = sp.integrate(sp.integrate(s0 * (1 - rr / RR) * rr, (rr, 0, RR)), (ph, 0, 2 * sp.pi))
check("6.4 (1) M = πσ0R²/3（一様な円板の 1/3）、(2) 扇形の差 rΔrΔφ + (Δr)²Δφ/2：0.01025 と 0.0100、差 0.00025 は 2.5% = Δr/(2r)", sp.simplify(M64 - sp.pi * s0 * RR**2 / 3) == 0 and sp.simplify(M64 / (s0 * sp.pi * RR**2)) == sp.Rational(1, 3) and sp.expand(sp.Rational(1, 2) * (rr + sp.Symbol("dr"))**2 * sp.Symbol("dp") - sp.Rational(1, 2) * rr**2 * sp.Symbol("dp") - (rr * sp.Symbol("dr") * sp.Symbol("dp") + sp.Rational(1, 2) * sp.Symbol("dr")**2 * sp.Symbol("dp"))) == 0 and close(0.5 * (2.1**2 - 2.0**2) * 0.050, 0.01025, 1e-12) and close(2.0 * 0.10 * 0.050, 0.0100, 1e-12) and close((0.01025 - 0.0100) / 0.0100, 0.025, 1e-9) and close(0.10 / 4.0, 0.025, 1e-12))
fbad = (X**2 - Y**2) / (X**2 + Y**2)**2
check("6 深追い：y が先なら π/4、x が先なら −π/4", sp.simplify(sp.diff(Y / (X**2 + Y**2), Y) - fbad) == 0 and sp.integrate(1 / (1 + X**2), (X, 0, 1)) == sp.pi / 4 and sp.simplify(sp.diff(-X / (X**2 + Y**2), X) - fbad) == 0)


# ── 第7節 ─────────────────────────────────────────
s7, ph7, z7, r7, th7, h7 = sp.symbols("s phi z r theta h", positive=True)
R7 = sp.symbols("R", positive=True)
check("7 例題 円柱の体積 πR²h", sp.integrate(sp.integrate(sp.integrate(s7, (s7, 0, R7)), (ph7, 0, 2 * sp.pi)), (z7, 0, h7)) == sp.pi * R7**2 * h7)
check("7 例題 球の体積 (4/3)πR³", sp.integrate(sp.integrate(sp.integrate(r7**2 * sp.sin(th7), (r7, 0, R7)), (th7, 0, sp.pi)), (ph7, 0, 2 * sp.pi)) == sp.Rational(4, 3) * sp.pi * R7**3)
rs7 = V([r7 * sp.sin(th7) * sp.cos(ph7), r7 * sp.sin(th7) * sp.sin(ph7), r7 * sp.cos(th7)])
dr_, dth_, dph_ = rs7.diff(r7), rs7.diff(th7), rs7.diff(ph7)
check("7 例題 球座標：∂θ×∂φ = (r² sin²θ cosφ, r² sin²θ sinφ, r² sinθ cosθ)、J = r² sinθ", sp.simplify(cross(dth_, dph_) - V([r7**2 * sp.sin(th7)**2 * sp.cos(ph7), r7**2 * sp.sin(th7)**2 * sp.sin(ph7), r7**2 * sp.sin(th7) * sp.cos(th7)])) == sp.zeros(3, 1) and sp.simplify(dot(dr_, cross(dth_, dph_)) - r7**2 * sp.sin(th7)) == 0)
check("7 ステップ4 3つの向きは互いに垂直で、長さは 1、r、r sinθ", sp.simplify(dot(dr_, dth_)) == 0 and sp.simplify(dot(dr_, dph_)) == 0 and sp.simplify(dot(dth_, dph_)) == 0 and sp.simplify(dot(dr_, dr_)) == 1 and sp.simplify(dot(dth_, dth_) - r7**2) == 0 and sp.simplify(dot(dph_, dph_) - r7**2 * sp.sin(th7)**2) == 0)
check("7 極座標のヤコビアン J = r", sp.simplify(sp.cos(ph7) * r7 * sp.cos(ph7) - (-r7 * sp.sin(ph7)) * sp.sin(ph7) - r7) == 0)
cyl = V([s7 * sp.cos(ph7), s7 * sp.sin(ph7), z7])
check("7.3 (1) 円筒座標：∂φ×∂z = (s cosφ, s sinφ, 0)、J = s", sp.simplify(cross(cyl.diff(ph7), cyl.diff(z7)) - V([s7 * sp.cos(ph7), s7 * sp.sin(ph7), 0])) == sp.zeros(3, 1) and sp.simplify(dot(cyl.diff(s7), cross(cyl.diff(ph7), cyl.diff(z7))) - s7) == 0)
uu, vv = sp.symbols("u v", real=True)
xd, yd = (uu + vv) / 2, (uu - vv) / 2
Jd = sp.diff(xd, uu) * sp.diff(yd, vv) - sp.diff(xd, vv) * sp.diff(yd, uu)
direct = sp.integrate(sp.integrate((X + Y)**2, (Y, -1 + X, 1 - X)), (X, 0, 1)) + sp.integrate(sp.integrate((X + Y)**2, (Y, -1 - X, 1 + X)), (X, -1, 0))
check("7 例題 斜めの正方形：J = −1/2、∬(x+y)² = 2/3（直接の計算とも一致）、面積 2", Jd == sp.Rational(-1, 2) and sp.integrate(sp.integrate(uu**2 / 2, (uu, -1, 1)), (vv, -1, 1)) == sp.Rational(2, 3) and sp.simplify(direct - sp.Rational(2, 3)) == 0 and sp.integrate(sp.integrate(sp.Rational(1, 2), (uu, -1, 1)), (vv, -1, 1)) == 2)
rho0 = sp.symbols("rho_0", positive=True)
M71 = sp.integrate(sp.integrate(sp.integrate(rho0 * (1 + s7**2 / R7**2) * s7, (s7, 0, R7)), (ph7, 0, 2 * sp.pi)), (z7, 0, h7))
cone = sp.integrate(sp.integrate(sp.integrate(s7, (s7, 0, R7 * (1 - z7 / h7))), (ph7, 0, 2 * sp.pi)), (z7, 0, h7))
check("7.1 M = (3/2)πρ0R²h（内側 3ρ0R²/4）、円錐の体積 πR²h/3", sp.simplify(sp.integrate(rho0 * (1 + s7**2 / R7**2) * s7, (s7, 0, R7)) - sp.Rational(3, 4) * rho0 * R7**2) == 0 and sp.simplify(M71 - sp.Rational(3, 2) * sp.pi * rho0 * R7**2 * h7) == 0 and sp.simplify(cone - sp.pi * R7**2 * h7 / 3) == 0)
a7, b7 = sp.symbols("a b", positive=True)
M72 = sp.integrate(rho0 * (1 - r7 / R7) * r7**2, (r7, 0, R7)) * 2 * 2 * sp.pi
check("7.2 M = πρ0R³/3（一様な球の 1/4）、球殻 (4/3)π(b³−a³)、∭z² = 4πR⁵/15", sp.simplify(M72 - sp.pi * rho0 * R7**3 / 3) == 0 and sp.simplify(M72 / (sp.Rational(4, 3) * sp.pi * R7**3 * rho0)) == sp.Rational(1, 4) and sp.simplify(sp.integrate(r7**2, (r7, a7, b7)) * 4 * sp.pi - sp.Rational(4, 3) * sp.pi * (b7**3 - a7**3)) == 0 and sp.simplify(sp.integrate(sp.integrate(sp.integrate(r7**4 * sp.cos(th7)**2 * sp.sin(th7), (r7, 0, R7)), (th7, 0, sp.pi)), (ph7, 0, 2 * sp.pi)) - 4 * sp.pi * R7**5 / 15) == 0)
check("7.3 (2) J = 5、(2,1)×(1,3) の z 成分 = 5", 2 * 3 - 1 * 1 == 5 and cross(V([2, 1, 0]), V([1, 3, 0]))[2] == 5)
c7 = sp.symbols("c", positive=True)
xe, ye = a7 * s7 * sp.cos(ph7), b7 * s7 * sp.sin(ph7)
Je = sp.diff(xe, s7) * sp.diff(ye, ph7) - sp.diff(xe, ph7) * sp.diff(ye, s7)
ell3 = V([a7 * r7 * sp.sin(th7) * sp.cos(ph7), b7 * r7 * sp.sin(th7) * sp.sin(ph7), c7 * r7 * sp.cos(th7)])
J3 = dot(ell3.diff(r7), cross(ell3.diff(th7), ell3.diff(ph7)))
check("7.4 J = abs、楕円の面積 πab、J = abc r² sinθ、楕円体の体積 (4/3)πabc", sp.simplify(Je - a7 * b7 * s7) == 0 and sp.integrate(sp.integrate(a7 * b7 * s7, (s7, 0, 1)), (ph7, 0, 2 * sp.pi)) == sp.pi * a7 * b7 and sp.simplify(J3 - a7 * b7 * c7 * r7**2 * sp.sin(th7)) == 0 and sp.simplify(sp.integrate(r7**2, (r7, 0, 1)) * 4 * sp.pi * a7 * b7 * c7 - sp.Rational(4, 3) * sp.pi * a7 * b7 * c7) == 0)
check("7 図7.4 a = (∂r/∂u)Δu = (0.5, 0.15)、b = (∂r/∂v)Δv = (0.12, 0.5)（u = 1.5、v = 1.0、Δ = 0.5）", close(1 * 0.5, 0.5, 1e-12) and close(0.2 * 1.5 * 0.5, 0.15, 1e-12) and close(0.24 * 1.0 * 0.5, 0.12, 1e-12))


# ── 第8節 ─────────────────────────────────────────
L8, l0, R8, sg, h8, a8 = sp.symbols("L lambda_0 R sigma h a", positive=True)
xx8, ph8, th8, r8, z8 = sp.symbols("x phi theta r z", positive=True)
lam = l0 * (1 + xx8 / L8)
M8 = sp.integrate(lam, (xx8, 0, L8)); X8 = sp.integrate(lam * xx8, (xx8, 0, L8)) / M8
check("8 例題 棒：M = (3/2)λ0 L、X = 5L/9", sp.simplify(M8 - sp.Rational(3, 2) * l0 * L8) == 0 and sp.simplify(X8 - sp.Rational(5, 9) * L8) == 0)
Mh = sg * sp.pi * R8**2 / 2
Yh = sp.integrate(sp.integrate(sg * r8 * sp.sin(ph8) * r8, (r8, 0, R8)), (ph8, 0, sp.pi)) / Mh
check("8 例題 半円板：Y = 4R/(3π) ≈ 0.42R", sp.simplify(Yh - 4 * R8 / (3 * sp.pi)) == 0 and abs(4 / (3 * math.pi) - 0.42) < 0.005)
Iz = sp.integrate(sp.integrate(sp.integrate(r8 * sp.cos(th8) * r8**2 * sp.sin(th8), (r8, 0, R8)), (th8, 0, sp.pi / 2)), (ph8, 0, 2 * sp.pi))
check("8 例題 半球：∭z dV = πR⁴/4、Z = 3R/8", sp.simplify(Iz - sp.pi * R8**4 / 4) == 0 and sp.simplify(Iz / (sp.Rational(2, 3) * sp.pi * R8**3) - sp.Rational(3, 8) * R8) == 0)
Mr = sp.integrate(l0 * xx8 / L8, (xx8, 0, L8)); Xr = sp.integrate(l0 * xx8**2 / L8, (xx8, 0, L8)) / Mr
Yw = sp.integrate(R8 * sp.sin(ph8) * R8, (ph8, 0, sp.pi)) / (sp.pi * R8)
check("8.1 M = λ0L/2、X = 2L/3、半円の針金 Y = 2R/π ≈ 0.64R", sp.simplify(Mr - l0 * L8 / 2) == 0 and sp.simplify(Xr - sp.Rational(2, 3) * L8) == 0 and sp.simplify(Yw - 2 * R8 / sp.pi) == 0 and abs(2 / math.pi - 0.64) < 0.005)
Vc = sp.integrate(sp.pi * R8**2 * (1 - z8 / h8)**2, (z8, 0, h8)); Zc = sp.integrate(z8 * sp.pi * R8**2 * (1 - z8 / h8)**2, (z8, 0, h8))
check("8.2 円錐：V = πR²h/3、∫z dV = πR²h²/12、Z = h/4", sp.simplify(Vc - sp.pi * R8**2 * h8 / 3) == 0 and sp.simplify(Zc - sp.pi * R8**2 * h8**2 / 12) == 0 and sp.simplify(Zc / Vc - h8 / 4) == 0)
check("8.3 穴のあいた円板：X = −a/3", sp.simplify((4 * sp.pi * a8**2 * 0 - sp.pi * a8**2 * a8) / (4 * sp.pi * a8**2 - sp.pi * a8**2) + a8 / 3) == 0)
Ash = sp.integrate(sp.integrate(R8**2 * sp.sin(th8), (th8, 0, sp.pi / 2)), (ph8, 0, 2 * sp.pi))
Zsh = sp.integrate(sp.integrate(R8 * sp.cos(th8) * R8**2 * sp.sin(th8), (th8, 0, sp.pi / 2)), (ph8, 0, 2 * sp.pi))
check("8.4 殻：面積 2πR²、∬z dA = πR³、Z = R/2 > 3R/8", sp.simplify(Ash - 2 * sp.pi * R8**2) == 0 and sp.simplify(Zsh - sp.pi * R8**3) == 0 and sp.simplify(Zsh / Ash - R8 / 2) == 0)


# ── 第9節 ─────────────────────────────────────────
M9, L9, R9, w9, a9, b9 = sp.symbols("M L R omega a b", positive=True)
xx9, r9, th9, ph9 = sp.symbols("x r theta phi", real=True)
check("9 式を読む 輪：I = MR²、K = (1/2)M(Rω)²", sp.simplify(sp.Rational(1, 2) * M9 * R9**2 * w9**2 - sp.Rational(1, 2) * M9 * (R9 * w9)**2) == 0)
check("9 例題 棒（まん中）：I = ML²/12", sp.simplify(sp.integrate(M9 / L9 * xx9**2, (xx9, -L9 / 2, L9 / 2)) - M9 * L9**2 / 12) == 0)
sg9 = M9 / (sp.pi * R9**2)
check("9 例題 円板：I = MR²/2", sp.simplify(sp.integrate(sp.integrate(sg9 * r9**3, (r9, 0, R9)), (ph9, 0, 2 * sp.pi)) - M9 * R9**2 / 2) == 0)
rho9 = M9 / (sp.Rational(4, 3) * sp.pi * R9**3)
Isph = sp.integrate(sp.integrate(sp.integrate(rho9 * r9**4 * sp.sin(th9)**3, (r9, 0, R9)), (th9, 0, sp.pi)), (ph9, 0, 2 * sp.pi))
check("9 例題 球：∫sin³θ = 4/3、I = (2/5)MR²", sp.integrate(sp.sin(th9)**3, (th9, 0, sp.pi)) == sp.Rational(4, 3) and sp.simplify(Isph - sp.Rational(2, 5) * M9 * R9**2) == 0)
check("9 例題 回る円板：I = 12.5、K ≈ 5.6×10^5 J、約48回転/秒", close(0.5 * 100 * 0.5**2, 12.5, 1e-12) and abs(0.5 * 12.5 * 300**2 - 5.6e5) < 0.05e5 and abs(300 / (2 * math.pi) - 48) < 0.5)
xs9, ys9, zs9, a_, b_ = sp.symbols("x y z a_ b_", real=True)
f9 = sp.Function("rho")(xs9, ys9, zs9)
expand_ok = sp.expand((xs9 - a_)**2 + (ys9 - b_)**2 - ((xs9**2 + ys9**2) - 2 * a_ * xs9 - 2 * b_ * ys9 + (a_**2 + b_**2))) == 0
check("9 ステップ2 (x−a)² + (y−b)² の展開", expand_ok)
check("9 よくある誤解 棒の端：ML²/12 + M(L/2)² = ML²/3（4倍）", sp.simplify(M9 * L9**2 / 12 + M9 * (L9 / 2)**2 - M9 * L9**2 / 3) == 0 and sp.simplify((M9 * L9**2 / 3) / (M9 * L9**2 / 12)) == 4)
check("9.1 端の軸：積分で ML²/3", sp.simplify(sp.integrate(M9 / L9 * xx9**2, (xx9, 0, L9)) - M9 * L9**2 / 3) == 0)
sg92 = M9 / (4 * sp.pi * R9**2)
Ish = sp.integrate(sp.integrate(sg92 * R9**2 * sp.sin(th9)**2 * R9**2 * sp.sin(th9), (th9, 0, sp.pi)), (ph9, 0, 2 * sp.pi))
check("9.2 球殻：I = (2/3)MR² > (2/5)MR²", sp.simplify(Ish - sp.Rational(2, 3) * M9 * R9**2) == 0 and sp.Rational(2, 3) > sp.Rational(2, 5))
I93 = 0.5 * 2.0 * 0.10**2
check("9.3 I = 0.010、K = 12.5 J、並進 25 J（2倍）", close(I93, 0.010, 1e-12) and close(0.5 * I93 * 50**2, 12.5, 1e-9) and close(0.5 * 2.0 * (0.10 * 50) ** 2, 25, 1e-9))
Ipl = M9 / (a9 * b9) * sp.integrate(sp.integrate(xx9**2 + r9**2, (r9, -a9 / 2, a9 / 2)), (xx9, -b9 / 2, b9 / 2))
check("9.4 長方形の板：I = M(a² + b²)/12", sp.simplify(Ipl - M9 * (a9**2 + b9**2) / 12) == 0)


# ── 第10節 ────────────────────────────────────────
m1s, m2s = sp.symbols("m_1 m_2", positive=True)
v1s = V(sp.symbols("p1 p2 p3")); v2s = V(sp.symbols("q1 q2 q3"))
Ms = m1s + m2s; Vs = (m1s * v1s + m2s * v2s) / Ms
Ktot = m1s * dot(v1s, v1s) / 2 + m2s * dot(v2s, v2s) / 2
vrel = v1s - v2s
check("10 ステップ5 2体：K = MV²/2 + (1/2)(m1m2/M)v²、r'1 = (m2/M)r", sp.simplify(Ktot - (Ms * dot(Vs, Vs) / 2 + m1s * m2s / Ms * dot(vrel, vrel) / 2)) == 0 and sp.simplify(v1s - Vs - m2s / Ms * vrel) == sp.zeros(3, 1))
# 3体で L = R×MV + L'（ランダムな値で）
import random
random.seed(5)
ms3 = [sp.Rational(random.randint(1, 5)) for _ in range(3)]
rs3 = [V([sp.Rational(random.randint(-5, 5)) for _ in range(3)]) for _ in range(3)]
vs3 = [V([sp.Rational(random.randint(-5, 5)) for _ in range(3)]) for _ in range(3)]
M3 = sum(ms3); R3 = sum((mm * rr for mm, rr in zip(ms3, rs3)), sp.zeros(3, 1)) / M3; V3 = sum((mm * vv for mm, vv in zip(ms3, vs3)), sp.zeros(3, 1)) / M3
L3 = sum((mm * cross(rr, vv) for mm, rr, vv in zip(ms3, rs3, vs3)), sp.zeros(3, 1))
Lp3 = sum((mm * cross(rr - R3, vv - V3) for mm, rr, vv in zip(ms3, rs3, vs3)), sp.zeros(3, 1))
K3 = sum(mm * dot(vv, vv) / 2 for mm, vv in zip(ms3, vs3)); Kp3 = sum(mm * dot(vv - V3, vv - V3) / 2 for mm, vv in zip(ms3, vs3))
check("10 定理 3体の例で L = R×MV + L'、K = MV²/2 + K'、Σm r' = 0", sp.simplify(L3 - (M3 * cross(R3, V3) + Lp3)) == sp.zeros(3, 1) and sp.simplify(K3 - (M3 * dot(V3, V3) / 2 + Kp3)) == 0 and sum((mm * (rr - R3) for mm, rr in zip(ms3, rs3)), sp.zeros(3, 1)) == sp.zeros(3, 1))
ee = sp.symbols("e", positive=True); u1, u2 = sp.symbols("u_1 u_2", real=True)
Kp = m1s * m2s / Ms * (u1 - u2)**2 / 2
check("10 例題 衝突：K' − e²K' = (1/2)(m1m2/M)(1 − e²)(v1 − v2)²（第2節の式）", sp.simplify(Kp - ee**2 * Kp - m1s * m2s / (2 * Ms) * (1 - ee**2) * (u1 - u2)**2) == 0)
Id, Mq, dd, wq = sp.symbols("I_G M d omega", positive=True)
check("10 式を読む 確かめ：Md²ω²/2 + I_Gω²/2 = (I_G + Md²)ω²/2", sp.simplify(Mq * dd**2 * wq**2 / 2 + Id * wq**2 / 2 - (Id + Mq * dd**2) * wq**2 / 2) == 0)
V101 = (1.0 * sp.Matrix([3, 0, 0]) + 2.0 * sp.Matrix([0, 3, 0])) / 3.0
check("10.1 V = (1, 2, 0)、K = 13.5、MV²/2 = 7.5、K' = 6.0", close(float(V101[0]), 1.0, 1e-12) and close(float(V101[1]), 2.0, 1e-12) and close(0.5 * 1 * 9 + 0.5 * 2 * 9, 13.5, 1e-12) and close(0.5 * 3 * 5, 7.5, 1e-12) and close(0.5 * (2 / 3) * 18, 6.0, 1e-12))
IG = 0.60 * 0.90**2 / 12
check("10.2 7.5 J、I_G = 0.0405、回る部分 ≈ 2.0 J、合計 ≈ 9.5 J", close(0.5 * 0.6 * 25, 7.5, 1e-12) and close(IG, 0.0405, 1e-12) and abs(0.5 * IG * 100 - 2.0) < 0.05 and abs(7.5 + 0.5 * IG * 100 - 9.5) < 0.05)
L103 = cross(V([3, 0, 0]), V([0, 3, 0]))
Lp103 = 1 * cross(V([2, 0, 0]), V([0, 2, 0])) + 2 * cross(V([-1, 0, 0]), V([0, -1, 0]))
check("10.3 L = (0,0,9)、R×MV = (0,0,3)、L' = (0,0,6)", L103 == V([0, 0, 9]) and cross(V([1, 0, 0]), 3 * V([0, 1, 0])) == V([0, 0, 3]) and Lp103 == V([0, 0, 6]))
check("10.4 v = 2.0、9.0 → 6.0 J（3.0 J）、K' = 3.0 J", close(2.0 * 3.0 / 3.0, 2.0, 1e-12) and close(0.5 * 2 * 9 - 0.5 * 3 * 4, 3.0, 1e-12) and close(0.5 * (2 / 3) * 9, 3.0, 1e-12))


# ── 入口テスト ────────────────────────────────────
xe = sp.symbols("x_e", positive=True); te = sp.symbols("t_e", real=True); the = sp.symbols("theta_e")
check("入口1 29/2、1/8、2", sp.integrate(4 * xe**3 - 1 / xe**2, (xe, 1, 2)) == sp.Rational(29, 2) and sp.integrate(xe * (1 - xe**2)**3, (xe, 0, 1)) == sp.Rational(1, 8) and sp.integrate(sp.sin(the), (the, 0, sp.pi)) == 2)
Ae, Be = V([1, 2, 2]), V([2, 0, 1])
check("入口2 |A| = 3、A·B = 4、A×B = (2,3,−4)（両方と直交）、面積 √29 ≈ 5.4", sp.sqrt(dot(Ae, Ae)) == 3 and dot(Ae, Be) == 4 and cross(Ae, Be) == V([2, 3, -4]) and dot(Ae, cross(Ae, Be)) == 0 and dot(Be, cross(Ae, Be)) == 0 and abs(math.sqrt(29) - 5.4) < 0.05)
re3 = V([3 * sp.cos(2 * te), 3 * sp.sin(2 * te), 0]); ve3 = re3.diff(te); ae3 = ve3.diff(te)
check("入口3 v = (−6 sin2t, 6 cos2t, 0)、速さ 6、r·v = 0、a = −4r、|a| = 12 = 36/3", sp.simplify(ve3 - V([-6 * sp.sin(2 * te), 6 * sp.cos(2 * te), 0])) == sp.zeros(3, 1) and sp.simplify(dot(ve3, ve3)) == 36 and sp.simplify(dot(re3, ve3)) == 0 and sp.simplify(ae3 + 4 * re3) == sp.zeros(3, 1) and 36 / 3 == 12)
check("入口4 a = 3、v = 9、距離 13.5 m、仕事 81 J = 運動エネルギー、√98 ≈ 9.9", close(6.0 / 2.0 * 3.0, 9.0, 1e-12) and close(0.5 * 3 * 9, 13.5, 1e-12) and close(6 * 13.5, 81, 1e-12) and close(0.5 * 2 * 81, 81, 1e-12) and abs(math.sqrt(98) - 9.9) < 0.01)
fe = x**2 * y + 3 * x * y**2
check("入口5 偏微分 5・7、弧 π ≈ 3.1 m、面積 3π/2 ≈ 4.7 m²、1+i = √2(cos π/4 + i sin π/4)", fe.diff(x).subs({x: 1, y: 1}) == 5 and fe.diff(y).subs({x: 1, y: 1}) == 7 and abs(math.pi - 3.1) < 0.05 and abs(1.5 * math.pi - 4.7) < 0.05 and sp.simplify(sp.sqrt(2) * (sp.cos(sp.pi / 4) + sp.I * sp.sin(sp.pi / 4)) - (1 + sp.I)) == 0)

# ── 到達テスト ────────────────────────────────────
F0 = sp.symbols("F_0", positive=True); tau = sp.symbols("tau", positive=True)
Jsin = sp.integrate(F0 * sp.sin(sp.pi * te / tau), (te, 0, tau))
check("到達1 Δp = 7.5、F̄ = 7.5×10² N、∫F0 sin = 2F0τ/π → F0 ≈ 1.2×10³ N（1(4) は審査で外した）", close(0.15 * 20 + 0.15 * 30, 7.5, 1e-12) and close(7.5 / 0.010, 750, 1e-9) and sp.simplify(Jsin - 2 * F0 * tau / sp.pi) == 0 and abs(math.pi * 7.5 / 0.020 - 1.2e3) < 30 and close(-0.5 * 12 / 60, -0.10, 1e-12))
vA, vB = sp.symbols("v_A v_B")
solAB = sp.solve([sp.Eq(4, vA + 3 * vB), sp.Eq(vB - vA, sp.Rational(1, 2) * 4)], [vA, vB])
check("到達2 vA = −0.50、vB = 1.5、8.0 → 3.5 J（4.5 J）、K' = 6.0、(1 − e²)K' = 4.5", solAB[vA] == sp.Rational(-1, 2) and solAB[vB] == sp.Rational(3, 2) and close(0.5 * 0.25 + 0.5 * 3 * 2.25, 3.5, 1e-12) and close(0.5 * 0.75 * 16, 6.0, 1e-12) and close(0.75 * 6.0, 4.5, 1e-12))
check("到達2(4) 同じ質量の弾性衝突 5.0 → 3.0：|v2'| = √(25 − 9) = 4.0、v1'·v2' = 0、角 53°・37°（和 90°）", abs(math.sqrt(5.0**2 - 3.0**2) - 4.0) < 1e-12 and abs(math.degrees(math.acos(3 / 5)) - 53.13) < 0.01 and abs(math.degrees(math.acos(4 / 5)) - 36.87) < 0.01 and abs(math.degrees(math.acos(3 / 5)) + math.degrees(math.acos(4 / 5)) - 90) < 1e-9)
tf = math.sqrt(2 * 45 / 9.8)
check("到達3（旧(1) の重心 (1.0, 2.0) は審査で外した）t ≈ 3.03 s、40t ≈ 1.2×10² m、重心 20t ≈ 61 m、棒とおもり 3L/4", close((2 * 3) / 6, 1.0, 1e-12) and close((3 * 4) / 6, 2.0, 1e-12) and abs(tf - 3.03) < 0.005 and abs(40 * tf - 121) < 1 and abs(20 * tf - 61) < 0.5 and sp.simplify((m * L8 / 2 + m * L8) / (2 * m) - sp.Rational(3, 4) * L8) == 0)
check("到達4 L = (0,0,4.0)、N = (0,0,3.0)、支点 2.0 m、v2 = 4.0×10³、面積速度 2.8×10^10", sp.Rational(1, 2) * cross(V([2, 1, 0]), V([0, 4, 0])) == V([0, 0, 4]) and cross(V([2, 1, 0]), V([-3, 0, 0])) == V([0, 0, 3]) and sp.solve(20 * x - 40 * (3 - x), x) == [2] and close(8.0e3 * 7.0e6 / 1.4e7, 4.0e3, 1e-9) and close(0.5 * 7.0e6 * 8.0e3, 2.8e10, 1e-9))
check("到達4(4)(5) 近い点 8.7e3（地球の GM と合う）、遠い点 v2 = 7.0e6×8.7e3/1.4e7 ≈ 4.4e3、面積速度 ≈ 3.0e10、ellipse の近い点の速さ √(2GM r_max/(r_min(r_min + r_max))) ≈ 8.7e3", abs(7.0e6 * 8.7e3 / 1.4e7 - 4.35e3) < 1 and abs(0.5 * 7.0e6 * 8.7e3 - 3.045e10) < 1e7 and abs(math.sqrt(2 * 3.986e14 * 1.4e7 / (7.0e6 * 2.1e7)) - 8.71e3) < 0.01e3)
check("到達5 ∬xy（0 ≤ y ≤ 2x）= 1/2 をどちらの順でも、体積 8π", sp.integrate(sp.integrate(x * y, (y, 0, 2 * x)), (x, 0, 1)) == sp.Rational(1, 2) and sp.integrate(sp.integrate(x * y, (x, y / 2, 1)), (y, 0, 2)) == sp.Rational(1, 2) and sp.integrate(sp.integrate((4 - rr**2) * rr, (rr, 0, 2)), (ph, 0, 2 * sp.pi)) == 8 * sp.pi)
r0_ = sp.symbols("rho_0", positive=True)
M6 = sp.integrate(r0_ * r7 / R7 * r7**2, (r7, 0, R7)) * 4 * sp.pi
check("到達6 M = πρ0R³、平均 (3/4)ρ0、J = −3、面積 3", sp.simplify(M6 - sp.pi * r0_ * R7**3) == 0 and sp.simplify(M6 / (sp.Rational(4, 3) * sp.pi * R7**3) - sp.Rational(3, 4) * r0_) == 0 and (1 * (-2) - 1 * 1) == -3 and abs(cross(V([1, 1, 0]), V([1, -2, 0]))[2]) == 3)
rq6, thq6, phq6 = sp.symbols("r theta phi", positive=True)
Jsph = sp.Matrix([rq6 * sp.sin(thq6) * sp.cos(phq6), rq6 * sp.sin(thq6) * sp.sin(phq6), rq6 * sp.cos(thq6)]).jacobian([rq6, thq6, phq6]).det()
check("到達6(3) 球座標のヤコビアン = r² sin θ（体積要素と一致）", sp.simplify(Jsph - rq6**2 * sp.sin(thq6)) == 0)
R1_, R2_ = sp.symbols("R_1 R_2", positive=True)
sg_ = M9 / (sp.pi * (R2_**2 - R1_**2))
Iann = sp.integrate(sp.integrate(sg_ * rr**3, (rr, R1_, R2_)), (ph, 0, 2 * sp.pi))
Xq = sp.integrate(sp.integrate(rr * sp.cos(ph) * rr, (rr, 0, R8)), (ph, 0, sp.pi / 2)) / (sp.pi * R8**2 / 4)
check("到達7 四分円 4R/(3π)、円環 M(R1² + R2²)/2（極限で円板・輪）、縁の軸 3MR²/2、球:球殻 = 3:5", sp.simplify(Xq - 4 * R8 / (3 * sp.pi)) == 0 and sp.simplify(Iann - M9 * (R1_**2 + R2_**2) / 2) == 0 and sp.limit(M9 * (R1_**2 + R2_**2) / 2, R1_, 0) == M9 * R2_**2 / 2 and sp.simplify((M9 * (R1_**2 + R2_**2) / 2).subs(R1_, R2_) - M9 * R2_**2) == 0 and sp.Rational(2, 5) / sp.Rational(2, 3) == sp.Rational(3, 5))
R1c, R2c, hc, Mc, sc, zc, pc = sp.symbols("R_1 R_2 h M s z p", positive=True)
rhoc = Mc / (sp.pi * (R2c**2 - R1c**2) * hc)
Icyl = sp.integrate(sp.integrate(sp.integrate(rhoc * sc**2 * sc, (sc, R1c, R2c)), (pc, 0, 2 * sp.pi)), (zc, 0, hc))
rq7, tq7, Rq7 = sp.symbols("r theta R", positive=True)
Isph = sp.integrate(sp.integrate(sp.integrate(Mc / (sp.Rational(4, 3) * sp.pi * Rq7**3) * (rq7 * sp.sin(tq7))**2 * rq7**2 * sp.sin(tq7), (rq7, 0, Rq7)), (tq7, 0, sp.pi)), (pc, 0, 2 * sp.pi))
check("到達7(2)(3)(4) 厚い円筒（円筒座標）M(R1² + R2²)/2（R1→0 で MR²/2、R1→R2 で MR²）、縁の軸 MR²/2 + MR² = 3MR²/2、球（球座標）2MR²/5、球:球殻 = (2/5):(2/3) = 3:5", sp.simplify(Icyl - Mc * (R1c**2 + R2c**2) / 2) == 0 and sp.limit(Icyl, R1c, 0) == Mc * R2c**2 / 2 and sp.simplify(sp.limit(Icyl, R1c, R2c) - Mc * R2c**2) == 0 and sp.simplify(Isph - sp.Rational(2, 5) * Mc * Rq7**2) == 0 and sp.Rational(2, 5) / sp.Rational(2, 3) == sp.Rational(3, 5))
check("到達8 棒：4.0 J + 0.75 J（I_G = 0.060）≈ 4.8 J", close(0.5 * 0.5 * 16, 4.0, 1e-12) and close(0.5 * 1.44 / 12, 0.060, 1e-12) and close(0.5 * 0.060 * 25, 0.75, 1e-12) and abs(4.75 - 4.8) < 0.06)
check("到達8(1)(2) L = R×MV + L′（3質点の例）と、一様な重力では重心のまわりのトルクの和 (Σm r′)×g = 0", sp.simplify(L3 - (M3 * cross(R3, V3) + Lp3)) == sp.zeros(3, 1) and sp.simplify(sum((mm * cross(rr - R3, V([0, 0, -sp.Symbol("g")])) for mm, rr in zip(ms3, rs3)), sp.zeros(3, 1))) == sp.zeros(3, 1))


# ── 審査で足した問いと、審査役が挙げた検算（第9・10節）──────────
check("9.1(3) 端から L/4（まん中から L/4）：ML²/12 + M(L/4)² = 7ML²/48、端の値に足した 19/48 とは違う（積分で 7/48）", sp.simplify(M9 * L9**2 / 12 + M9 * (L9 / 4)**2 - sp.Rational(7, 48) * M9 * L9**2) == 0 and sp.simplify(sp.integrate(M9 / L9 * (xx9 - L9 / 4)**2, (xx9, 0, L9)) - sp.Rational(7, 48) * M9 * L9**2) == 0 and sp.simplify(M9 * L9**2 / 3 + M9 * (L9 / 4)**2 - sp.Rational(19, 48) * M9 * L9**2) == 0)
# 平行軸の定理：対称でない物体（質点3つ）で確かめる
_ms = [1, 2, 3]; _ps = [(1, 0), (-2, 1), (0, -1)]
_M = sum(_ms); _X = sum(m * p[0] for m, p in zip(_ms, _ps)) / sp.Integer(_M); _Y = sum(m * p[1] for m, p in zip(_ms, _ps)) / sp.Integer(_M)
_IA = lambda ax, ay: sum(m * ((p[0] - ax)**2 + (p[1] - ay)**2) for m, p in zip(_ms, _ps))
check("9 平行軸の定理（対称でない3質点）：I_A = I_G + Md²", all(sp.simplify(_IA(ax, ay) - (_IA(_X, _Y) + _M * ((ax - _X)**2 + (ay - _Y)**2))) == 0 for ax, ay in ((0, 0), (2, 3), (-1, sp.Rational(1, 2)))))
# L_z = Iω：軸の上の点 O から見て、位置に z 軸に平行なベクトルを足しても z 成分は変わらない
s9q, z9q, w9q, m9q, ph9q = sp.symbols("s z omega m phi", real=True)
rr9 = V([s9q * sp.cos(ph9q), s9q * sp.sin(ph9q), z9q]); vv9 = V([-s9q * w9q * sp.sin(ph9q), s9q * w9q * sp.cos(ph9q), 0])
Lr9 = m9q * cross(rr9, vv9)
check("9 L_z = m s² ω（z 成分は軸の上のどの点から見ても同じ）、横の成分は z があると 0 でない", sp.simplify(Lr9[2] - m9q * s9q**2 * w9q) == 0 and sp.simplify(Lr9[0] + m9q * z9q * s9q * w9q * sp.cos(ph9q)) == 0)
# 傾いた棒：|L| ≠ Iω の例（中心を通り、軸と角 α をなす細い棒を z 軸のまわりに回す）
al9, lam9, ll9 = sp.symbols("alpha lambda l", positive=True)
uu = sp.symbols("u", real=True)
pos9 = V([uu * sp.sin(al9), 0, uu * sp.cos(al9)]); vel9 = V([0, w9q * uu * sp.sin(al9), 0])
Lbar = (lam9 * cross(pos9, vel9)).applyfunc(lambda e_: sp.integrate(e_, (uu, -ll9, ll9)))
Ibar = sp.integrate(lam9 * (uu * sp.sin(al9))**2, (uu, -ll9, ll9))
check("9 傾いた棒：L_z = Iω だが |L| = Iω/sin α（α = 30° で 2Iω）", sp.simplify(Lbar[2] - Ibar * w9q) == 0 and sp.simplify((Lbar[0]**2 + Lbar[2]**2 - (Ibar * w9q / sp.sin(al9))**2)) == 0 and sp.simplify((sp.sqrt(Lbar[0]**2 + Lbar[2]**2) / (Ibar * w9q)).subs({al9: sp.pi / 6, w9q: 1})) == 2)
# 10 ステップ4：r'_i − r'_j = r_i − r_j、内力が直線に沿わないと重心のまわりのトルクの和が 0 にならない反例
RR = V(sp.symbols("R_x R_y R_z")); a1 = V(sp.symbols("a1:4")); a2 = V(sp.symbols("b1:4"))
check("10 ステップ4 r'_i − r'_j = (r_i − R) − (r_j − R) = r_i − r_j", sp.simplify((a1 - RR) - (a2 - RR) - (a1 - a2)) == sp.zeros(3, 1))
_r1, _r2 = V([1, 0, 0]), V([-1, 0, 0]); _F12 = V([0, 1, 0])  # 2 が 1 に、直線に垂直な力（作用反作用は満たす）
_tq = cross(_r1, _F12) + cross(_r2, -_F12)
check("10 反例：作用反作用だけで直線に沿わない内力では、重心のまわりのトルクの和が 0 でない（(0,0,2)）、直線に沿えば 0", _tq == V([0, 0, 2]) and cross(_r1, V([1, 0, 0])) + cross(_r2, V([-1, 0, 0])) == sp.zeros(3, 1))
# 10 定理：加速する重心のまわりで dL'/dt = Σ r'_i × F_i（2質点、外力あり、内力は直線に沿う）を数値で
tt10 = sp.symbols("t", real=True)
m1q, m2q = 2, 3
r1t = V([sp.cos(tt10) + tt10**2, sp.sin(2 * tt10), tt10]); r2t = V([tt10**3 / 3, sp.cos(tt10), 1 - tt10])
Rt = (m1q * r1t + m2q * r2t) / (m1q + m2q)
Lp = m1q * cross(r1t - Rt, (r1t - Rt).diff(tt10)) + m2q * cross(r2t - Rt, (r2t - Rt).diff(tt10))
F1 = m1q * r1t.diff(tt10, 2); F2 = m2q * r2t.diff(tt10, 2)
check("10 定理 dL'/dt = Σ r'_i × F_i（重心が加速していても。F_i は合力 m_i a_i）", sp.simplify(Lp.diff(tt10) - (cross(r1t - Rt, F1) + cross(r2t - Rt, F2))) == sp.zeros(3, 1))


# ── 審査で直した図と式の検算（第1・2節）──────────────
check("図1.2 押し合ったあと A 1.0 m/s（70 kg、左）・B 1.4 m/s（50 kg、右）：運動量の和 0、矢印 0.7・0.98（1 m/s を 0.7）、重心 2.51 は前後で同じ", 70 * (-1.0) + 50 * 1.4 == 0 and close(0.6 - (-0.1), 0.7, 1e-12) and close(6.01 - 5.03, 1.4 * 0.7, 1e-9) and close((70 * 2.2 + 50 * 2.95) / 120, 2.51, 0.005))
check("図2.1 m1 = 2m2、e = 0.5：前 v1 = 1.1・v2 = 0.5、あと v1' = 0.8・v2' = 1.1（運動量 2.7、離れる速さ 0.3 = 0.5 × 0.6）", close(2 * 1.1 + 0.5, 2 * 0.8 + 1.1, 1e-12) and close(1.1 - 0.8, 0.3, 1e-12) and close((1.1 - 0.8) / (1.1 - 0.5), 0.5, 1e-12) and close(1.1 - 1.5 * (1 / 3) * 0.6, 0.8, 1e-12) and close(0.5 + 1.5 * (2 / 3) * 0.6, 1.1, 1e-12))
m1s, m2s, v1s, v2s, es = sp.symbols("m1 m2 v1 v2 e")
Ms = m1s + m2s; us = v1s - v2s
v1p = v1s - (1 + es) * m2s / Ms * us
check("2 ステップ2 v2' = v1' + eu = v2 + (1+e)u − (1+e)(m2/M)u = v2 + (1+e)(m1/M)u、運動量保存", sp.simplify(v1p + es * us - (v2s + (1 + es) * us - (1 + es) * m2s / Ms * us)) == 0 and sp.simplify(v2s + (1 + es) * us - (1 + es) * m2s / Ms * us - (v2s + (1 + es) * m1s / Ms * us)) == 0 and sp.simplify(m1s * v1p + m2s * (v1p + es * us) - (m1s * v1s + m2s * v2s)) == 0)


# ── 審査で足した問いと直した記述の検算（第7・8節）──────────────
thq7 = sp.symbols("theta", real=True)
check("7 よくある誤解 θ を 0〜2π まで動かして r² sinθ のまま積分すると ∫sinθ = 0（体積 0）、|J| で数えると 2 倍", sp.integrate(sp.sin(thq7), (thq7, 0, 2 * sp.pi)) == 0 and sp.integrate(sp.Abs(sp.sin(thq7)), (thq7, 0, 2 * sp.pi)) == 2 * sp.integrate(sp.sin(thq7), (thq7, 0, sp.pi)))
sq7, phq7, zq7 = sp.symbols("s phi z", positive=True)
Jcyl = sp.Matrix([sq7 * sp.cos(phq7), sq7 * sp.sin(phq7), zq7]).jacobian([sq7, phq7, zq7]).det()
check("7.1(3) 円筒座標：3つの向きは直交、長さ Δs・sΔφ・Δz、体積 sΔsΔφΔz（ヤコビアン s と一致）", sp.simplify(Jcyl - sq7) == 0 and sp.simplify(sp.Matrix([sp.cos(phq7), sp.sin(phq7), 0]).dot(sp.Matrix([-sp.sin(phq7), sp.cos(phq7), 0]))) == 0)
check("8.1(3) 1 μm の立方体の空気：1.2e−18 kg、分子 2.5e7 個", close(1.2 * (1.0e-6)**3, 1.2e-18, 1e-30) and close(1.2e-18 / 4.8e-26, 2.5e7, 1))


# ── 審査で直した記述の検算（第3・4節）──────────────
tt4 = sp.symbols("t", real=True); mm4 = sp.symbols("m", positive=True)
rr4 = V([sp.Function(f"r{i}")(tt4) for i in range(3)]); oo4 = V([sp.Function(f"o{i}")(tt4) for i in range(3)])
pp4 = mm4 * rr4.diff(tt4); FF4 = mm4 * rr4.diff(tt4, 2)
Lmov = cross(rr4 - oo4, pp4)
check("4 定理の条件：動く点 O(t) のまわりでは dL/dt = (r − O)×F − u×p（u = dO/dt）。止まった点（u = 0）でだけ dL/dt = N", sp.simplify(Lmov.diff(tt4) - (cross(rr4 - oo4, FF4) - cross(oo4.diff(tt4), pp4))) == sp.zeros(3, 1))
check("4.3(2) 左の子どものトルクの z 成分 (−1.5)(−30×9.8) = 441 N·m", close((-1.5) * (-30 * 9.8), 441, 1e-9))

print("すべて OK" if ok_all else "NG があります")
