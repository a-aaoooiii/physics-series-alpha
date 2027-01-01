"""問題集 第14巻の目次案（/tmp/plans/p14.md）の「ねらい」に書いた式と数値を確かめる。
使い方: python3 /tmp/plans/checks/plan_p14.py   （1行ずつ OK / NG。1つでも NG なら終了コード1）
読み物の目次案（/tmp/plans/r14.md）の数値も、最後の「読み物」の行で確かめる。"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq
from scipy.special import ellipe, ellipk

ok_all = True


def ck(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(e):
    return sp.simplify(e) == 0


def near(a, b, tol=1e-6):
    return abs(a - b) <= tol * max(1.0, abs(b))


def pb(f, g, qs, ps):
    """ポアソン括弧（本編 第4節の符号）"""
    return sum(sp.diff(f, a) * sp.diff(g, b) - sp.diff(f, b) * sp.diff(g, a) for a, b in zip(qs, ps))


m, w, k, g, t, E, al, Om, R, a, b, c, lam = sp.symbols("m omega k g t E alpha Omega R a b c lambda", positive=True)
q, p, x, y, z, px, py, pz, Q, P = sp.symbols("q p x y z p_x p_y p_z Q P", real=True)

# ───────── 基本1
xx, pp, aa, bb = sp.symbols("xx pp aa bb", real=True)
f0 = xx**2 / 2
f1 = (xx - 2) ** 2 / 2 + 1
g0 = pp * pp - f0.subs(xx, pp)
g1 = pp * (pp + 2) - f1.subs(xx, pp + 2)
ck("基本1 g = p²/2、g1 = p²/2 + 2p − 1", zero(g0 - pp**2 / 2) and zero(g1 - (pp**2 / 2 + 2 * pp - 1)))
gen = sp.Function("f")
ck("基本1 f(x−a)+b の変換は g(p)+ap−b（f = x⁴/4 でも確かめる）",
   zero((pp * (pp ** sp.Rational(1, 3) + aa) - ((pp ** sp.Rational(1, 3)) ** 4 / 4 + bb))
        - ((pp * pp ** sp.Rational(1, 3) - (pp ** sp.Rational(1, 3)) ** 4 / 4) + aa * pp - bb)))
ck("基本1 傾き1の接線：接点 (3, 3/2)、縦軸と −3/2 で交わり、−g1(1) と同じ",
   f1.subs(xx, 3) == sp.Rational(3, 2) and sp.diff(f1, xx).subs(xx, 3) == 1
   and sp.Rational(3, 2) - 3 == -g1.subs(pp, 1) == -sp.Rational(3, 2))
ck("基本1 値だけの f(x(p)) は、横にずらしても同じ p²/2",
   zero(((xx - 2) ** 2 / 2).subs(xx, pp + 2) - f0.subs(xx, pp)))

# ───────── 基本2
v = sp.symbols("v", real=True)
Lp = m / 2 * (1 + x**2 / R**2) * v**2 - m * g * x**2 / (2 * R)
psol = sp.diff(Lp, v)
Hp = p**2 / (2 * m * (1 + x**2 / R**2)) + m * g * x**2 / (2 * R)
ck("基本2 p = m(1+x²/R²)ẋ と H", zero(psol - m * (1 + x**2 / R**2) * v) and zero((psol * v - Lp) - Hp.subs(p, psol)))
pdot = p**2 * x / (m * R**2 * (1 + x**2 / R**2) ** 2) - m * g * x / R
ck("基本2 ṗ = p²x/(mR²(1+x²/R²)²) − mgx/R（∂L/∂x と同じ値）",
   zero(-sp.diff(Hp, x) - pdot) and zero(pdot.subs(p, psol) - sp.diff(Lp, x)))
ck("基本2 高さ h で放すと、底で |p| = m√(2gh) = 0.70、x の端 √(2Rh) = 0.40、小さな振動 √(g/R) = 3.5",
   near(0.5 * math.sqrt(2 * 9.8 * 0.10), 0.70) and near(math.sqrt(2 * 0.80 * 0.10), 0.40) and near(math.sqrt(9.8 / 0.80), 3.5))

# ───────── 基本3（図のもとの式 U = (q²−1)² + 0.3q。問題文には式を書かない）
U3 = lambda s: (s * s - 1) ** 2 + 0.3 * s
r3 = sorted(np.roots([4, 0, -4, 0.3]).real)
vals = [U3(s) for s in r3]


def nbands(En):
    s = np.linspace(-2.2, 2.2, 200001)
    inside = U3(s) < En
    return int(np.sum(inside[1:] & ~inside[:-1]))


ck("基本3 谷 −0.31（左、深い）、山 1.01、谷 0.29（右、浅い）", near(vals[0], -0.305, 2e-3) and near(vals[1], 1.0113, 2e-3) and near(vals[2], 0.294, 2e-3))
ck("基本3 E = 0 → 閉じた軌道1つ（左だけ）、0.6 → 2つ、1.6 → 1つ（両方を囲む）", (nbands(0.0), nbands(0.6), nbands(1.6)) == (1, 2, 1))

# ───────── 基本4
Hg = p**2 / (2 * m) + m * g * q
b1 = pb(q, Hg, [q], [p]); b2 = pb(b1, Hg, [q], [p]); b3 = pb(b2, Hg, [q], [p])
ck("基本4 一様な重力：{q,H} = p/m、{{q,H},H} = −g、その次は0", zero(b1 - p / m) and zero(b2 + g) and b3 == 0)
c1 = pb(p, Hg, [q], [p])
ck("基本4 {p,H} = −mg、その次は0 → q + pt/m − gt²/2、p − mgt", zero(c1 + m * g) and pb(c1, Hg, [q], [p]) == 0)
Hs = p**2 / (2 * m) + m * w**2 * q**2 / 2
s1 = pb(q, Hs, [q], [p]); s2 = pb(s1, Hs, [q], [p])
ser = q; term = q
for n in range(1, 9):
    term = sp.expand(pb(term, Hs, [q], [p])); ser += term * t**n / sp.factorial(n)
target = sp.series(q * sp.cos(w * t) + p / (m * w) * sp.sin(w * t), t, 0, 9).removeO()
ck("基本4 単振動：{{q,H},H} = −ω²q、級数は q cos ωt + (p/mω) sin ωt（8次まで一致）", zero(s2 + w**2 * q) and zero(sp.expand(ser - target)))

# ───────── 基本5
Q5 = sp.sqrt(m * w) * q; P5 = p / sp.sqrt(m * w)
ck("基本5 {√(mω)q, p/√(mω)} = 1、H = (ω/2)(P²+Q²)", zero(pb(Q5, P5, [q], [p]) - 1) and zero(w / 2 * (P5**2 + Q5**2) - Hs))
ck("基本5 円の面積 π·2E/ω = 楕円の面積 2πE/ω", zero(sp.pi * (sp.sqrt(2 * E / w)) ** 2 - sp.pi * sp.sqrt(2 * E / (m * w**2)) * sp.sqrt(2 * m * E)))
th = sp.symbols("theta", real=True)
Q6 = Q * sp.cos(th) + P * sp.sin(th); P6 = -Q * sp.sin(th) + P * sp.cos(th)
ck("基本5 (Q,P) の回転は正準で、H は変わらない", zero(pb(Q6, P6, [Q], [P]) - 1) and zero(Q6**2 + P6**2 - Q**2 - P**2))
ck("基本5 時間の進みは、角 ωt の回転", zero(sp.diff(Q6, th) - P6) and zero(sp.diff(P6, th) + Q6))

# ───────── 基本6
Ha = lam * q * p; Hc = lam * (p**2 - q**2) / 2
ck("基本6 (a) q̇ = λq、ṗ = −λp は H = λqp", zero(sp.diff(Ha, p) - lam * q) and zero(-sp.diff(Ha, q) + lam * p))
ck("基本6 (c) q̇ = λp、ṗ = λq は H = (λ/2)(p²−q²)", zero(sp.diff(Hc, p) - lam * p) and zero(-sp.diff(Hc, q) - lam * q))
def flowdet(A2):
    """行列 A2 の流れを時刻 ln2/λ まで進めた写像（λ = 1）と、その行列式"""
    M2 = (sp.Matrix(A2) * sp.log(2)).exp()
    return sp.simplify(M2), sp.simplify(M2.det())


Ma, da = flowdet([[1, 0], [0, -1]]); Mb, db = flowdet([[1, 0], [0, 1]]); Mc, dc = flowdet([[0, 1], [1, 0]])
ck("基本6 e^(λt) = 2 の時刻：(a) 1≤q,p≤2 → 2≤q≤4、1/2≤p≤1（面積1）、(b) 面積4、(c) 面積1（tr A = 0、2λ、0）",
   list(Ma * sp.Matrix([1, 1])) == [2, sp.Rational(1, 2)] and list(Ma * sp.Matrix([2, 2])) == [4, 1] and (da, db, dc) == (1, 4, 1))
ck("基本6 (c) の写像のヤコビアン cosh² − sinh² = 1", zero(sp.cosh(lam * t) ** 2 - sp.sinh(lam * t) ** 2 - 1))

# ───────── 基本7
V, U0, X0 = sp.symbols("V U_0 X_0", positive=True)
ck("基本7 S 一定の線の速さ E/p = V/2、U0 を足すと (mV²/2 + U0)/(mV)、∂S/∂E 一定の点の速さは V",
   zero((m * V**2 / 2) / (m * V) - V / 2)
   and zero(sp.solve(sp.diff(sp.sqrt(2 * m * (E - U0)) * q - E * t, E), q)[0] - t * sp.sqrt(2 * (E - U0) / m)))
ck("基本7 U0 = mV²/2 なら S 一定の線の速さは V", zero(((m * V**2 / 2 + U0) / (m * V)).subs(U0, m * V**2 / 2) - V))

# ───────── 基本8（表のもと：長さ0.20 m、質量0.50 kg の振り子。J は完全楕円積分で計算）
mm, ll, gg = 0.50, 0.20, 9.8
W = math.sqrt(gg / ll); I0 = mm * ll**2; mgl = mm * gg * ll
Jp = lambda En: 16 * I0 * W * (ellipe(En / (2 * mgl)) - (1 - En / (2 * mgl)) * ellipk(En / (2 * mgl)))
Tp = lambda En: 4 * ellipk(En / (2 * mgl)) / W
tab = [0, 0.369, 0.762, 1.188, 1.670]
ck("基本8 表の値 J(0.4, 0.8, 1.2, 1.6 J) = 0.369, 0.762, 1.188, 1.670 J·s", all(abs(Jp(0.4 * i) - tab[i]) < 6e-4 for i in range(5)))
sl = [(tab[i + 1] - tab[i]) / 0.4 for i in range(4)]
ck("基本8 傾きから T ≈ 0.92, 0.98, 1.07, 1.21 s（本当の値と1%以内）",
   all(abs(s - r) < 0.0051 for s, r in zip(sl, [0.92, 0.98, 1.07, 1.21])) and all(abs(sl[i] / Tp(0.4 * i + 0.2) - 1) < 0.01 for i in range(4)))
ck("基本8 E → 0 へ延ばすと T ≈ 0.89 s、ω ≈ 7.0 rad/s（本当は 0.898 s、7.0）",
   abs(sl[0] - (sl[1] - sl[0]) / 2 - 0.89) < 0.006 and abs(2 * math.pi / (sl[0] - (sl[1] - sl[0]) / 2) - 7.0) < 0.1 and near(W, 7.0))

# ───────── 基本9
Lx = y * pz - z * py; Ly = z * px - x * pz; Lz = x * py - y * px
S3 = ([x, y, z], [px, py, pz])
HL = Om * Lz
ck("基本9 H = ΩL_z：ẋ = −Ωy、ẏ = Ωx、ż = 0、p も同じ",
   zero(pb(x, HL, *S3) + Om * y) and zero(pb(y, HL, *S3) - Om * x) and pb(z, HL, *S3) == 0
   and zero(pb(px, HL, *S3) + Om * py) and zero(pb(py, HL, *S3) - Om * px))
ck("基本9 L̇_x = −ΩL_y、L̇_y = ΩL_x、L̇_z = 0、|L|² は一定",
   zero(pb(Lx, HL, *S3) + Om * Ly) and zero(pb(Ly, HL, *S3) - Om * Lx) and zero(pb(Lz, HL, *S3))
   and zero(pb(Lx**2 + Ly**2 + Lz**2, HL, *S3)))

# ───────── 標準1
xs, ys = sp.symbols("x_s y_s", positive=True)
b_ = a / (a - 1)
gg1 = sp.powsimp(sp.simplify((ys * ys ** (1 / (a - 1)) - (ys ** (1 / (a - 1))) ** a / a)))
okp = all(abs(float(gg1.subs({a: A, ys: Y})) - Y ** (A / (A - 1)) * (A - 1) / A) < 1e-9 for A in (1.5, 2.0, 3.0, 4.2) for Y in (0.3, 1.0, 2.7))
ck("標準1 f = x^a/a の変換は p^b/b（1/a + 1/b = 1）", okp and zero(1 / a + 1 / b_ - 1))
rng = np.random.default_rng(1)
Xr = rng.uniform(0.01, 4, 4000); Yr = rng.uniform(0.01, 9, 4000)
ck("標準1 a = 3：xy ≤ x³/3 + (2/3)y^(3/2)、等号は y = x²", np.all(Xr**3 / 3 + 2 / 3 * Yr**1.5 - Xr * Yr >= -1e-12)
   and zero(xs**3 / 3 + sp.Rational(2, 3) * (xs**2) ** sp.Rational(3, 2) - xs * xs**2))
ck("標準1 x = 2、y = 1 では 2 ≤ 10/3、y = 4 では 8 = 8", sp.Rational(8, 3) + sp.Rational(2, 3) == sp.Rational(10, 3) and sp.Rational(8, 3) + sp.Rational(16, 3) == 8)
U_ = sp.symbols("U", real=True)
ck("標準1 pv − (mv²/2 − U) の v についての最大は p²/(2m) + U", zero((p * v - m * v**2 / 2 + U_) - (p**2 / (2 * m) + U_ - (p - m * v) ** 2 / (2 * m))))

# ───────── 標準2
X, Y, pX, pY, VX, VY = sp.symbols("X Y p_X p_Y V_X V_Y", real=True)
Uf = sp.Function("U")(X, Y)
Lr = m / 2 * ((VX - Om * Y) ** 2 + (VY + Om * X) ** 2) - Uf
eqs = {pX: sp.diff(Lr, VX), pY: sp.diff(Lr, VY)}
Hr = (pX**2 + pY**2) / (2 * m) - Om * (X * pY - Y * pX) + Uf
ck("標準2 p_X = m(Ẋ − ΩY)、p_Y = m(Ẏ + ΩX)、H = p²/(2m) − Ω(Xp_Y − Yp_X) + U",
   zero(eqs[pX] - m * (VX - Om * Y)) and zero(eqs[pY] - m * (VY + Om * X)) and zero((eqs[pX] * VX + eqs[pY] * VY - Lr) - Hr.subs(eqs)))
pXd = -sp.diff(Hr, X)
mXdd = (pXd + m * Om * VY).subs(eqs)
ck("標準2 mẌ = −∂U/∂X + mΩ²X + 2mΩẎ（コリオリ力と遠心力）", zero(mXdd - (-sp.diff(Uf, X) + m * Om**2 * X + 2 * m * Om * VY)))
ck("標準2 {X, −Ωℓ_z} = ΩY（後ろ向きの回転）", zero(pb(X, -Om * (X * pY - Y * pX), [X, Y], [pX, pY]) - Om * Y))
ck("標準2 慣性系で静止：p = 0 で H = 0、回る座標から見た運動エネルギーと遠心力のポテンシャルエネルギーは打ち消す",
   zero((m / 2 * (VX**2 + VY**2) - m / 2 * Om**2 * (X**2 + Y**2)).subs({VX: Om * Y, VY: -Om * X})))

# ───────── 標準3
u = sp.symbols("u", real=True)
ck("標準3 セパラトリクスで θ̇ = 2ω cos(θ/2)、s = sin(θ/2) は ṡ = ω(1−s²)、s = tanh ωt",
   zero(sp.diff(sp.tanh(w * t), t) - w * (1 - sp.tanh(w * t) ** 2))
   and zero(sp.cos(u / 2) / 2 * 2 * w * sp.cos(u / 2) - w * (1 - sp.sin(u / 2) ** 2)))


def t_left(deg):  # 真上まであと deg 度になる時刻
    d = math.radians(deg)
    return math.atanh(math.cos(d / 2)) / 7.0


ck("標準3 ω = 7.0（ℓ = 0.20 m）", near(math.sqrt(9.8 / 0.20), 7.0))
ck("標準3 あと δ のときの時刻は (1/ω) ln(4/δ) に近い：10° 0.45 s、1° 0.78 s、0.1° 1.1 s",
   all(abs(t_left(d) - math.log(4 / math.radians(d)) / 7) < 1e-3 for d in (10, 1, 0.1))
   and abs(t_left(10) - 0.447) < 1e-3 and abs(t_left(1) - 0.776) < 1e-3 and abs(t_left(0.1) - 1.105) < 1e-3)
ck("標準3 残りの角を 1/10 にするごとに ln 10/ω ≈ 0.33 s、真横（90°）は 0.13 s", abs(math.log(10) / 7 - 0.329) < 1e-3 and abs(math.atanh(math.sin(math.pi / 4)) / 7 - 0.126) < 1e-3)
ck("標準3 与える値だけで計算できる：ln(4/δ) = ln229 = 2×2.30 + 0.83、artanh(1/√2) = ln(1+√2) = 0.88",
   abs(4 / 0.01745 - 229.2) < 0.1 and abs(math.log(2.29) - 0.83) < 2e-3 and near(math.atanh(1 / math.sqrt(2)), math.log(1 + math.sqrt(2)))
   and abs(math.log(1 + math.sqrt(2)) - 0.88) < 2e-3 and [round((2.30 * n_ + 0.83) / 7, 2) for n_ in (1, 2, 3)] == [0.45, 0.78, 1.10])
sol = solve_ivp(lambda s, Y_: [Y_[1], -49 * math.sin(Y_[0])], (0, 0.776), [0, 14.0], rtol=1e-11, atol=1e-12)
ck("標準3 運動方程式を数値で解くと、0.776 s に 179°", abs(math.degrees(sol.y[0, -1]) - 179) < 0.02)

# ───────── 標準4
qq0, pp0 = sp.symbols("q_0 p_0", real=True)
Hi = p**2 / (2 * m) + al / q**2
ck("標準4 {qp, H} = 2H、{H, qp} = −2H", zero(pb(q * p, Hi, [q], [p]) - 2 * Hi) and zero(pb(Hi, q * p, [q], [p]) + 2 * Hi))
E0 = pp0**2 / (2 * m) + al / qq0**2
q2 = qq0**2 + 2 * qq0 * pp0 * t / m + 2 * E0 * t**2 / m
tmin = sp.solve(sp.diff(q2, t), t)[0]
ck("標準4 q² = q0² + 2q0p0t/m + 2Et²/m、いちばん近い距離は q² = α/E", zero(q2.subs(t, tmin) - al / E0)
   and zero(sp.diff(q2, t) - 2 / m * (qq0 * pp0 + 2 * E0 * t)))
sol = solve_ivp(lambda s, Y_: [Y_[1] / 2.0, 2 * 3.0 / Y_[0] ** 3], (0, 5), [4.0, -3.0], rtol=1e-11, atol=1e-12)
ck("標準4 数値で解いた運動と一致（m = 2、α = 3、q0 = 4、p0 = −3、t = 5）",
   near(sol.y[0, -1] ** 2, float(q2.subs({m: 2, al: 3, qq0: 4, pp0: -3, t: 5})), 1e-7))
ck("標準4 止まった状態から2倍の距離まで √(3m/(2α)) q0²", zero((q2.subs(pp0, 0) - 4 * qq0**2).subs(t, sp.sqrt(3 * m / (2 * al)) * qq0**2)))
ph = sp.symbols("p_phi", positive=True)
ck("標準4 α = p_φ²/(2m) なら自由な物体：r² = b² + V²(t−t0)²、b = p_φ/(mV)",
   zero((al / E).subs({al: ph**2 / (2 * m), E: m * V**2 / 2}) - (ph / (m * V)) ** 2))

# ───────── 標準5
uu, pu, vu = sp.symbols("u p_u v_u", real=True)
xc = R * (uu + sp.sin(uu)); zc = R * (1 - sp.cos(uu))
sc = 4 * R * sp.sin(uu / 2)
ck("標準5 (dx/du)² + (dz/du)² = 4R²cos²(u/2)、s = 4R sin(u/2)、z = s²/(8R)",
   zero(sp.diff(xc, uu) ** 2 + sp.diff(zc, uu) ** 2 - 4 * R**2 * sp.cos(uu / 2) ** 2)
   and zero(sp.diff(sc, uu) - 2 * R * sp.cos(uu / 2)) and zero(zc - sc**2 / (8 * R)))
Hu = pu**2 / (8 * m * R**2 * sp.cos(uu / 2) ** 2) + m * g * zc
Pu = pu / (2 * R * sp.cos(uu / 2))
ck("標準5 F2 = 4R sin(u/2) P から Q = s、P = p_u/(2R cos(u/2))、{Q,P} = 1", zero(pb(sc, Pu, [uu], [pu]) - 1)
   and zero(sp.diff(sc * P, uu) - 2 * R * sp.cos(uu / 2) * P))
ck("標準5 K = P²/(2m) + mgQ²/(8R)", zero(Pu**2 / (2 * m) + m * g * sc**2 / (8 * R) - Hu))
ck("標準5 ω = √(g/(4R)) = 3.5 rad/s（R = 0.20 m）、底までの時間 π√(R/g) ≈ 0.45 s（どこから放しても同じ）",
   near(math.sqrt(9.8 / 0.8), 3.5) and near(math.pi * math.sqrt(0.2 / 9.8), (math.pi / 2) / 3.5) and abs(math.pi * math.sqrt(0.2 / 9.8) - 0.449) < 1e-3)
# 2つの出発点で、底までの時間を数値で比べる
def tdown(u1):
    f = lambda s: 2 * 0.2 * math.cos(s / 2) / math.sqrt(2 * 9.8 * 0.2 * (math.cos(s) - math.cos(u1)))
    return quad(lambda r: f(u1 * math.sin(r)) * u1 * math.cos(r), 0, math.pi / 2 - 1e-9)[0]
ck("標準5 出発点 u = 0.5 と 2.5 で、底までの時間が同じ（数値積分）", abs(tdown(0.5) - 0.4488) < 1e-3 and abs(tdown(2.5) - 0.4488) < 1e-3)
ck("標準5 J = 2πE/ω で T = 2π/ω（E によらない）", zero(sp.diff(2 * sp.pi * E / w, E) - 2 * sp.pi / w))

# ───────── 標準6
q1 = qq0 + pp0 * t / m; p1 = pp0 - m / t * q1
ck("標準6 進む→ひと押し κ = m/t：p' = −(m/t)q0、ヤコビアン1", zero(p1 + m / t * qq0) and zero(sp.diff(q1, qq0) * sp.diff(p1, pp0) - sp.diff(q1, pp0) * sp.diff(p1, qq0) - 1))
a6, vb, t6 = 1.0e-4, 1.0e-2, 0.10
ck("標準6 速さのばらつき 1.0 cm/s → 1.0 mm/s（1/10）、位置の広がり 0.10 mm → 1.1 mm", near(a6 / t6, 1.0e-3) and near(a6 + vb * t6, 1.1e-3))
corn = [(s1_ * a6, s2_ * vb) for s1_, s2_ in ((-1, -1), (1, -1), (1, 1), (-1, 1))]
im = [(q_ + v_ * t6, v_ - (q_ + v_ * t6) / t6) for q_, v_ in corn]
sh = lambda pts: abs(sum(pts[i][0] * pts[(i + 1) % 4][1] - pts[(i + 1) % 4][0] * pts[i][1] for i in range(4))) / 2
ck("標準6 平行四辺形の面積は、はじめの長方形 4ab と同じ", near(sh(im) / sh(corn), 1.0))

# ───────── 標準7
s1_, s2_ = math.sin(math.radians(30)), math.sin(math.radians(60))
ck("標準7 √E sinθ1 = √(E−U0) sinθ2：U0 = 2E/3、θ1 = 30° → θ2 = 60°", near(s1_, math.sqrt(1 / 3) * s2_))
ck("標準7 W 一定の線の間隔の比は √3（遅い側が広い）、越えられない角 sinθ = 1/√3（35.3°）",
   near(1 / math.sqrt(1 / 3), math.sqrt(3)) and abs(math.degrees(math.asin(1 / math.sqrt(3))) - 35.26) < 0.01)
E7, U7, c7 = sp.symbols("E7 U7 c7", positive=True)
W7 = c7 * y + sp.sqrt(2 * m * (E7 - U7) - c7**2) * x
ck("標準7 W = p_y y + √(2m(E−U0)−p_y²) x は H = E を満たす", zero((sp.diff(W7, x) ** 2 + sp.diff(W7, y) ** 2) / (2 * m) + U7 - E7))

# ───────── 標準8（数値：k = 1、m を1から4へ、または4から1へゆっくり変える）
def slow(kind, m0, m1, TT=2000.0):
    mf = lambda s: m0 + (m1 - m0) * s / TT
    md = (m1 - m0) / TT
    if kind == "snow":
        rhs = lambda s, Y_: [Y_[1] / mf(s), -Y_[0]]
    else:
        rhs = lambda s, Y_: [Y_[1] / mf(s), -Y_[0] + md / mf(s) * Y_[1]]
    so = solve_ivp(rhs, (0, TT), [1.0, 0.0], rtol=1e-9, atol=1e-11)
    qf, pf = so.y[:, -1]
    return qf**2 + pf**2 / m1  # 振幅の2乗（k = 1）
As, Al = slow("snow", 1, 4), slow("sand", 4, 1)
ck("標準8 雪：m が4倍で a は 1/√2（a ∝ m^(−1/4)）、E = ka²/2 は 1/2", abs(As - 0.5) < 5e-3 and near(4 ** (-0.25), 1 / math.sqrt(2)))
ck("標準8 砂：m が1/4で a は 1/√2（a ∝ m^(1/4)）、E は 1/2", abs(Al - 0.5) < 5e-3 and near(0.25**0.25, 1 / math.sqrt(2)))
A_, mt = sp.symbols("A m_t", positive=True)
ck("標準8 J = πa²√(km)", zero(2 * sp.pi * (k * A_**2 / 2) / sp.sqrt(k / mt) - sp.pi * A_**2 * sp.sqrt(k * mt)))
ck("標準8 砂の面積：tr A = ṁ/m で面積は m に比例 → a²√m ∝ m → a ∝ m^(1/4)", zero(sp.sqrt(sp.sqrt(mt)) ** 4 - mt) and zero((mt ** sp.Rational(1, 4)) ** 2 * sp.sqrt(mt) - mt))

# ───────── 標準9
lz = x * py - y * px; lzA = (x - a) * py - y * px
S2 = ([x, y], [px, py])
ck("標準9 ℓ_z − ℓ_z' = a p_y、{ℓ_z, p_y} = −p_x、{ℓ_z, p_x} = p_y", zero(lz - lzA - a * py) and zero(pb(lz, py, *S2) + px) and zero(pb(lz, px, *S2) - py))
rO = sp.Matrix([-y, x]); rA = -sp.Matrix([-y, x - a])
ck("標準9 O のまわりに ε、A のまわりに −ε の回転の和は、y の向きの平行移動 εa", zero((rO + rA)[0]) and zero((rO + rA)[1] - a))

# ───────── 発展1
r = sp.sqrt(x**2 + y**2)
Hk = (px**2 + py**2) / (2 * m) - al / r
Ax = py * lz / (m * al) - x / r; Ay = -px * lz / (m * al) - y / r
ck("発展1 {A_x, H} = {A_y, H} = 0", zero(pb(Ax, Hk, *S2)) and zero(pb(Ay, Hk, *S2)))
ck("発展1 xA_x + yA_y = ℓ_z²/(mα) − r", zero(x * Ax + y * Ay - lz**2 / (m * al) + r))
ck("発展1 A_x² + A_y² = 1 + 2Hℓ_z²/(mα²)", zero(Ax**2 + Ay**2 - 1 - 2 * Hk * lz**2 / (m * al**2)))
ck("発展1 {ℓ_z, A_x} = A_y、{ℓ_z, A_y} = −A_x", zero(pb(lz, Ax, *S2) - Ay) and zero(pb(lz, Ay, *S2) + Ax))
ck("発展1 {A_x, A_y} = −2Hℓ_z/(mα²)", zero(pb(Ax, Ay, *S2) + 2 * Hk * lz / (m * al**2)))
pt = {x: 1.0, y: 0.3, px: -0.2, py: 0.9, m: 1.0, al: 1.0}
fac = sp.sqrt(m * al**2 / (-2 * Hk))
Kx, Ky = Ax * fac, Ay * fac
ck("発展1 H < 0 で K = A√(mα²/(−2H)) とすると {K_x, K_y} = ℓ_z、H = −mα²/(2(K_x²+K_y²+ℓ_z²))",
   near(float(pb(Kx, Ky, *S2).subs(pt)), float(lz.subs(pt)), 1e-9)
   and near(float((-m * al**2 / (2 * (Kx**2 + Ky**2 + lz**2))).subs(pt)), float(Hk.subs(pt)), 1e-9))

# ───────── 発展2
be = sp.symbols("beta", real=True)
ck("発展2 sin⁴ の1周期の平均は 3/8", sp.integrate(sp.sin(u) ** 4, (u, 0, 2 * sp.pi)) / (2 * sp.pi) == sp.Rational(3, 8))
M = sp.symbols("M", positive=True)  # M = mgℓ
Jser = 2 * sp.pi * E / w + (2 * sp.pi / w) * (M / 24) * sp.Rational(3, 8) * (2 * E / M) ** 2
ck("発展2 振り子：J ≈ (2π/ω)(E + E²/(16mgℓ))、T ≈ (2π/ω)(1 + E/(8mgℓ)) = (2π/ω)(1 + θ0²/16)",
   zero(Jser - 2 * sp.pi / w * (E + E**2 / (16 * M))) and zero(sp.diff(Jser, E) - 2 * sp.pi / w * (1 + E / (8 * M)))
   and zero((E / (8 * M)).subs(E, M * th**2 / 2) - th**2 / 16))
ck("発展2 本当の周期との差は、θ0 = 0.5 rad で 0.1% 以下", abs(2 / math.pi * ellipk(math.sin(0.25) ** 2) / (1 + 0.25 / 16) - 1) < 1e-3)
f4 = lambda en, l4: 2 * quad(lambda r_: math.sqrt(max(0, 2 * (en - (A4(en, l4) * math.sin(r_)) ** 2 / 2 - l4 * (A4(en, l4) * math.sin(r_)) ** 4))) * A4(en, l4) * math.cos(r_), -math.pi / 2, math.pi / 2)[0]
A4 = lambda en, l4: math.sqrt((-0.5 + math.sqrt(0.25 + 4 * l4 * en)) / (2 * l4))
en, l4 = 1.0, 1e-3
ck("発展2 J(E,λ) ≈ J0 − λT0⟨V⟩（V = q⁴、m = ω = 1、数値積分）", abs((f4(en, l4) - 2 * math.pi * en) / (-l4 * 2 * math.pi * 3 / 8 * (2 * en) ** 2) - 1) < 0.01)
d5, d4 = math.radians(5) ** 2 / 16 * 86400, math.radians(4) ** 2 / 16 * 86400
ck("発展2 振れ 5.0° → 4.0° で、1日に約 15 s 進む（41 s と 26 s の差）", abs(d5 - 41.1) < 0.1 and abs(d4 - 26.3) < 0.1 and abs(d5 - d4 - 14.8) < 0.1)

# ───────── 発展3
eps = sp.symbols("epsilon", positive=True)  # eps = −E
Jr = 2 * sp.pi * (al * sp.sqrt(m / (2 * eps)) - ph)
ck("発展3 T = 2π√(ma³/α)、a = α/(2|E|) → T = 2πα√m/(2|E|)^(3/2) = ∂J_r/∂E",
   zero(2 * sp.pi * sp.sqrt(m * (al / (2 * eps)) ** 3 / al) - 2 * sp.pi * al * sp.sqrt(m) / (2 * eps) ** sp.Rational(3, 2))
   and zero(-sp.diff(Jr, eps) - 2 * sp.pi * al * sp.sqrt(m) / (2 * eps) ** sp.Rational(3, 2)))
ck("発展3 円軌道 E = −mα²/(2p_φ²) で J_r = 0", zero(Jr.subs(eps, m * al**2 / (2 * ph**2))))
def Jrnum(en, l_):
    r1 = (1 - math.sqrt(1 - 2 * en * l_ * l_)) / (2 * en); r2 = (1 + math.sqrt(1 - 2 * en * l_ * l_)) / (2 * en)
    c0, h0 = (r1 + r2) / 2, (r2 - r1) / 2
    fn = lambda s: math.sqrt(max(0, -2 * en + 2 / (c0 + h0 * math.sin(s)) - l_**2 / (c0 + h0 * math.sin(s)) ** 2)) * h0 * math.cos(s)
    return 2 * quad(fn, -math.pi / 2, math.pi / 2)[0]
ck("発展3 J_r の式を、数値積分で確かめる（m = α = 1、E = −0.3、p_φ = 0.8）", abs(Jrnum(0.3, 0.8) - float(Jr.subs({m: 1, al: 1, eps: 0.3, ph: 0.8}))) < 1e-6)
ck("発展3 E = −2π²mα²/(J_r + 2πp_φ)²", zero(-eps + 2 * sp.pi**2 * m * al**2 / (Jr + 2 * sp.pi * ph) ** 2))
ck("発展3 ゆっくり α → α/2：|E| は 1/4、a は 2倍、周期は4倍、離心率は同じ",
   zero((al**2 / eps) - ((al / 2) ** 2 / (eps / 4))) and (sp.Rational(1, 2) / sp.Rational(1, 4)) == 2 and math.sqrt(2**3 / 0.5) == 4)
rr = sp.symbols("r", positive=True)
Enew = -al / (2 * a) + al / (2 * rr)
ck("発展3 急に α → α/2：E' = (α/2)(1/r − 1/a) で、r > a のときだけ束縛。新しい長半径 ar/(2(r−a))",
   zero(Enew - al / 2 * (1 / rr - 1 / a)) and zero((al / 2) / (-2 * Enew) - a * rr / (2 * (rr - a))) and Enew.subs(rr, a) == 0)
# ゆっくり変えたとき（数値）
def kep(TT):
    af = lambda s: 1 - 0.5 * min(s / TT, 1)
    rhs = lambda s, Y_: [Y_[2], Y_[3], -af(s) * Y_[0] / (Y_[0] ** 2 + Y_[1] ** 2) ** 1.5, -af(s) * Y_[1] / (Y_[0] ** 2 + Y_[1] ** 2) ** 1.5]
    so = solve_ivp(rhs, (0, TT), [1.3, 0, 0, math.sqrt(0.7 / 1.3)], rtol=1e-9, atol=1e-11)
    X_ = so.y[:, -1]; r_ = math.hypot(X_[0], X_[1]); e_ = (X_[2] ** 2 + X_[3] ** 2) / 2 - 0.5 / r_; l_ = X_[0] * X_[3] - X_[1] * X_[2]
    return 0.5 / (-2 * e_), math.sqrt(1 + 2 * e_ * l_ * l_ / 0.25)
anew, enew = kep(4000.0)
ck("発展3 数値で解くと、長半径 1 → 約2、離心率 0.3 のまま", abs(anew - 2) < 0.02 and abs(enew - 0.3) < 0.01)

# ───────── 発展4
Rr = sp.symbols("R_r", positive=True)
phi = sp.symbols("phi", real=True)
ratio = (sp.cos(phi) ** 2 + Rr**2 * sp.sin(phi) ** 2) / Rr
ck("発展4 J2/J1 = (ω1/ω2)cos²φ + (ω2/ω1)sin²φ、平均は (1/2)(ω1/ω2 + ω2/ω1)",
   zero(ratio - (sp.cos(phi) ** 2 / Rr + Rr * sp.sin(phi) ** 2)) and zero(sp.integrate(ratio, (phi, 0, 2 * sp.pi)) / (2 * sp.pi) - (Rr + 1 / Rr) / 2))
ck("発展4 ω2 = 2ω1 なら J2/J1 は 1/2〜2、平均 5/4", ratio.subs({Rr: 2, phi: 0}) == sp.Rational(1, 2) and ratio.subs({Rr: 2, phi: sp.pi / 2}) == 2 and (2 + sp.Rational(1, 2)) / 2 == sp.Rational(5, 4))
cN = lambda N: math.cosh(math.log(2) / N) ** N - 1
ck("発展4 N 段：(cosh(ln2/N))^N − 1 = 0.25（N=1）、0.125（N=2）、0.024（N=10）、およそ (ln2)²/(2N)",
   near(cN(1), 0.25) and near(cN(2), 0.125) and abs(cN(10) - 0.0243) < 1e-4 and abs(math.log(2) ** 2 / 20 - 0.0240) < 1e-4)
ck("発展4 1% より小さくするのは、およそ 25 段（近似の式では N > 24.02）", cN(25) < 0.01 < cN(24) and abs(math.log(2) ** 2 / 0.02 - 24.02) < 0.01)
J = np.ones(200000)
for _ in range(10):
    ph_ = rng.uniform(0, 2 * np.pi, J.size); r_ = 2 ** 0.1
    J = J * (np.cos(ph_) ** 2 / r_ + r_ * np.sin(ph_) ** 2)
ck("発展4 乱数で位相を散らした10段の平均も 1.024", abs(J.mean() - 1.0243) < 1.5e-3)

# ───────── 発展5
qb, qa, s_ = sp.symbols("q_b q_a s", real=True)
path = (qa * sp.sin(w * (t - s_)) + qb * sp.sin(w * s_)) / sp.sin(w * t)
Sf = m * w * ((qb**2 + qa**2) * sp.cos(w * t) - 2 * qb * qa) / (2 * sp.sin(w * t))
half = m / 2 * (qb * sp.diff(path, s_).subs(s_, t) - qa * sp.diff(path, s_).subs(s_, 0))
ck("発展5 S = (m/2)[q q̇] = mω((q²+q0²)cos ωt − 2qq0)/(2 sin ωt)", zero(half - Sf))
vals5 = {m: 1.3, w: 0.9, t: 1.7, qa: 0.4, qb: -1.1}
Lnum = sp.lambdify(s_, (m / 2 * sp.diff(path, s_) ** 2 - m * w**2 * path**2 / 2).subs(vals5))
ck("発展5 作用の積分を数値で確かめる", abs(quad(Lnum, 0, 1.7)[0] - float(Sf.subs(vals5))) < 1e-8)
ck("発展5 ハミルトン-ヤコビ方程式を満たす", zero(sp.diff(Sf, qb) ** 2 / (2 * m) + m * w**2 * qb**2 / 2 + sp.diff(Sf, t)))
p0e = -sp.diff(Sf, qa)
qsol = sp.solve(sp.Eq(pp0, p0e), qb)[0]
ck("発展5 p0 = −∂S/∂q0 を解くと q = q0 cos ωt + (p0/mω) sin ωt、p = ∂S/∂q = −mωq0 sin ωt + p0 cos ωt",
   zero(qsol - (qa * sp.cos(w * t) + pp0 / (m * w) * sp.sin(w * t)))
   and zero(sp.diff(Sf, qb).subs(qb, qsol) - (-m * w * qa * sp.sin(w * t) + pp0 * sp.cos(w * t))))
ck("発展5 ω → 0 で m(q−q0)²/(2t)、ωt = π では q = −q0（p0 によらない）", zero(sp.limit(Sf, w, 0) - m * (qb - qa) ** 2 / (2 * t)) and zero(qsol.subs(t, sp.pi / w) + qa))

# ───────── 総合1
F, F0, ell, cc, r_s, pr = sp.symbols("F F_0 ell c_s r_s p_r", positive=True)
H1 = pr**2 / (2 * m) + ell**2 / (2 * m * r_s**2) + F * r_s
r0 = (ell**2 / (m * F)) ** sp.Rational(1, 3)
Ueff = ell**2 / (2 * m * r_s**2) + F * r_s
ck("総合1 r0 = (ℓ²/(mF))^(1/3)、E0 = (3/2)F r0、ω_r² = 3F/(m r0)、φ̇0² = F/(m r0)",
   zero(sp.diff(Ueff, r_s).subs(r_s, r0)) and zero(sp.powsimp(sp.expand(Ueff.subs(r_s, r0) - sp.Rational(3, 2) * F * r0), force=True))
   and zero(sp.powsimp(sp.diff(Ueff, r_s, 2).subs(r_s, r0) / m - 3 * F / (m * r0), force=True)) and zero(sp.powsimp((ell / (m * r0**2)) ** 2 - F / (m * r0), force=True)))
ck("総合1 数値：m = 0.10、F = 0.80、ℓ = 0.10 → r0 = 0.50 m、φ̇0 = 4.0、ω_r = 4√3 ≈ 6.9 rad/s、E0 = 0.60 J",
   near((0.01 / (0.1 * 0.8)) ** (1 / 3), 0.5) and near(math.sqrt(0.8 / 0.05), 4.0) and near(math.sqrt(2.4 / 0.05), 4 * math.sqrt(3)) and near(1.5 * 0.8 * 0.5, 0.6))
ck("総合1 近い点から次の近い点まで 2π/√3 ≈ 208°", abs(360 / math.sqrt(3) - 207.8) < 0.1)
Rp = sp.sqrt(2 * m * (E - F * r_s) - ell**2 / r_s**2)
ck("総合1 ∂W/∂ℓ から dφ/dr = (ℓ/r²)/p_r = φ̇/ṙ", zero(-sp.diff(Rp, ell) - (ell / r_s**2) / Rp) and zero((ell / (m * r_s**2)) / (Rp / m) - (ell / r_s**2) / Rp))
RR, PP = sp.symbols("R_n P_n", positive=True)
Hsc = H1.subs({r_s: cc * RR, pr: PP / cc}, simultaneous=True).subs(F, F0 / cc**3)
ck("総合1 r = cQ、p_r = P/c、c = (F0/F)^(1/3) で H = c^(−2) × (F0 のハミルトニアン)",
   zero(Hsc - (PP**2 / (2 * m) + ell**2 / (2 * m * RR**2) + F0 * RR) / cc**2))
ck("総合1 F を8倍：r0 0.25 m、φ̇0 16 rad/s、E 4倍（2.4 J）、E の増え分 ∫r0 dF = 1.8 J",
   near((0.01 / (0.1 * 6.4)) ** (1 / 3), 0.25) and near(math.sqrt(6.4 / 0.025), 16) and near(8 ** (2 / 3) * 0.6, 2.4)
   and near(quad(lambda f_: (0.01 / (0.1 * f_)) ** (1 / 3), 0.8, 6.4)[0], 1.8))
ck("総合1 糸が物体にした仕事 −∫F dr0 = 0.60 J = 運動エネルギーの増え分（0.20 → 0.80 J）",
   near(quad(lambda r_: 0.01 / (0.1 * r_**3), 0.25, 0.5)[0], 0.60)
   and near(0.5 * 0.1 * (0.5 * 4.0) ** 2, 0.20) and near(0.5 * 0.1 * (0.25 * 16) ** 2, 0.80))
ck("総合1 小さな振動の振れ幅 A ∝ ω_r^(−1/2) ∝ F^(−1/3)（r0 と同じ割合）", near((8 ** (2 / 3)) ** (-0.5), 0.5))
rt = np.roots([6.4, -3.4, 0, 0.05]); rt = sorted(rt[rt > 0].real)
ck("総合1 円軌道で急に8倍：E' = 3.4 J、r は 0.14〜0.50 m", near(0.6 + 5.6 * 0.5, 3.4) and near(rt[-1], 0.5, 1e-9) and abs(rt[0] - 0.1416) < 1e-3)

# ───────── 総合2
kU, Uz, vv, ac = sp.symbols("k_U U_z v_v a_c", positive=True)
Hm = p**2 / (2 * m) - Uz * sp.cos(kU * (q - vv * t))
G = Hm - vv * p
ck("総合2 G = H − vp は一定（{G,H} + ∂G/∂t = 0）", zero(pb(G, Hm, [q], [p]) + sp.diff(G, t)))
Xt = sp.Function("X")(t)
Hx = p**2 / (2 * m) - Uz * sp.cos(kU * (q - Xt))
F2 = (q - Xt) * (P + m * sp.diff(Xt, t))
K = (Hx + sp.diff(F2, t)).subs(p, P + m * sp.diff(Xt, t)).subs(q, Q + Xt)
ck("総合2 K = P²/(2m) − U0 cos kQ + mẌQ −（時刻だけの項 mẊ²/2）", zero(K - (P**2 / (2 * m) - Uz * sp.cos(kU * Q) + m * sp.diff(Xt, t, 2) * Q - m * sp.diff(Xt, t) ** 2 / 2)))
ck("総合2 一定の速度では K = G + mv²/2", zero((P**2 / (2 * m) - Uz * sp.cos(kU * Q)).subs({P: p - m * vv, Q: q - vv * t}) - (G + m * vv**2 / 2)))
ck("総合2 セパラトリクス P = ±2√(mU0) cos(kQ/2)、面積 S0 = 16√(mU0)/k、ω0 = k√(U0/m)",
   zero((2 * sp.sqrt(m * Uz) * sp.cos(kU * Q / 2)) ** 2 / (2 * m) - Uz * sp.cos(kU * Q) - Uz)
   and zero(2 * sp.integrate(2 * sp.sqrt(m * Uz) * sp.cos(kU * Q / 2), (Q, -sp.pi / kU, sp.pi / kU)) - 16 * sp.sqrt(m * Uz) / kU))
ck("総合2 止まっていた粒子が v = √(U0/m) の谷につかまる割合は 2/3", near(2 * math.acos(0.5) / math.pi, 2 / 3))
ck("総合2 a > 0：つり合いは sin kQ = −ma/(kU0)。ma = kU0/2 なら kQ = −π/6（安定）、−5π/6（不安定）、ω = ω0(√3/2)^(1/2) ≈ 0.93ω0",
   near(math.sin(-math.pi / 6), -0.5) and near(math.sin(-5 * math.pi / 6), -0.5) and math.cos(-math.pi / 6) > 0 > math.cos(-5 * math.pi / 6)
   and abs(math.sqrt(math.sqrt(3) / 2) - 0.931) < 1e-3)
Ut = lambda s: -math.cos(s) + 0.5 * s
xu = -5 * math.pi / 6; xr = brentq(lambda s: Ut(s) - Ut(xu), -math.pi / 6, math.pi)
St = 2 * quad(lambda s: math.sqrt(max(0, 2 * (Ut(xu) - Ut(s)))), xu, xr, limit=200)[0]
ck("総合2 ma = kU0/2 のとき、つかまる領域の面積は S0 の約 1/3（0.333）", abs(St / 16 - 1 / 3) < 1e-3)
tt = sp.symbols("tau", positive=True)
Qs = -ac / w**2 * (1 - sp.cos(w * t))
ck("総合2 小さな一定の加速：Q = −(a/ω0²)(1 − cos ω0t)、t = 2π/ω0 で Q = Q̇ = 0。それ以外は残る振れ幅 (2a/ω0²)|sin(ω0t/2)|",
   zero(sp.diff(Qs, t, 2) + w**2 * Qs + ac) and zero(Qs.subs(t, 2 * sp.pi / w)) and zero(sp.diff(Qs, t).subs(t, 2 * sp.pi / w))
   and zero(Qs**2 + (sp.diff(Qs, t) / w) ** 2 - (2 * ac / w**2 * sp.sin(w * t / 2)) ** 2))
ck("総合2 U0 をゆっくり16倍：振れ幅 1/2、運動量の幅 2倍（積は同じ）", near(16 ** (-0.25), 0.5) and near(16**0.25, 2.0)
   and zero(2 * sp.pi * (m * (kU * sp.sqrt(Uz / m)) ** 2 * a**2 / 2) / (kU * sp.sqrt(Uz / m)) - sp.pi * a**2 * kU * sp.sqrt(m * Uz)))

# ───────── 読み物 r14
ck("読み物 第1章 傾き2の接線：f = x² は −1、f = (x−3)² は −7 で縦軸と交わる", (1 - 2 * 1, 1 - 2 * 4) == (-1, -7))
ck("読み物 第2章 ℓ = 1.0 m の軽い棒の振り子：真下で 2√(gℓ) ≈ 6.3 m/s が、往復と回転の境目", abs(2 * math.sqrt(9.8) - 6.26) < 0.01)
ck("読み物 第4章 e^(−0.3·4) ≈ 0.30（抵抗のある振動の面積。図4.2）", abs(math.exp(-1.2) - 0.301) < 1e-3)
ck("読み物 第5章 箱の長さを半分 → 速さ2倍、エネルギー4倍、周期 1/4", [f_(c * V) for f_ in (lambda v_: 2 * m * v_ * a / c,)] == [2 * m * V * a]
   and zero(((2 * m * (2 * V) * (a / 2)) - 2 * m * V * a)) and (2 * (0.5) / 2.0) / (2 * 1.0 / 1.0) == 0.25)
kk = 4 ** 0.75
ck("読み物 第5章 振り子の長さを 1/4：角の半径 2.83倍、運動量の半径 1/2.83（面積は同じ）、エネルギー2倍",
   abs(kk - 2.83) < 0.01 and near((kk**2 * 0.25), 2.0)          # E = mgℓθ0²/2
   and near(0.25**2 * 2.0 * kk, 1 / kk))                        # p の半径 = mℓ²ωθ0（ω は2倍）
ck("読み物 第2章 図2.3 谷 U = q²/2 は楕円、山 U = −q²/2 は双曲線（U'' の符号）", sp.diff(q**2 / 2, q, 2) > 0 and sp.diff(-q**2 / 2, q, 2) < 0)
R_x = sp.Matrix([[1, 0, 0], [0, 0, -1], [0, 1, 0]]); R_y = sp.Matrix([[0, 0, 1], [0, 1, 0], [-1, 0, 0]])
e3 = sp.Matrix([0, 0, 1])
ck("読み物 第6章 90° ずつ：z 向きの矢印を x 軸→y 軸の順に回すと −y 向き、y 軸→x 軸の順では +x 向き",
   list(R_y * R_x * e3) == [0, -1, 0] and list(R_x * R_y * e3) == [1, 0, 0])

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
