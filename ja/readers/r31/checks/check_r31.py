#!/usr/bin/env python3
"""読み物第31巻「電磁気学の共変形式」の検算。本文の式と数値、図の曲線のもとの式と図に書いた数を、
本文とは独立に SymPy と数値で確かめる。図の式は readers/r31/figs.typ と同じものをここに書き写している
（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r31/checks/check_r31.py   （各行が OK なら合格）"""
import itertools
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


def close(a, b, tol=1e-9):
    return bool(np.all(np.abs(np.asarray(a, float) - np.asarray(b, float)) < tol))


def rel(a, b, tol):
    return abs(a - b) <= tol * abs(b)


def gam(b):
    return 1 / math.sqrt(1 - b * b)


c = 3.0e8
mu0 = 4 * math.pi * 1e-7
eps0 = 1 / (mu0 * c**2)
e = 1.6e-19
eta = np.diag([-1.0, 1, 1, 1])


def boost(b):
    g = gam(b)
    L = np.eye(4)
    L[0, 0] = L[1, 1] = g
    L[0, 1] = L[1, 0] = -g * b
    return L


def F(E, B):
    """電磁場テンソル F^{μν}（E は E/c、または cB と同じ単位の E）"""
    Ex, Ey, Ez = E
    Bx, By, Bz = B
    return np.array([[0, Ex, Ey, Ez], [-Ex, 0, Bz, -By], [-Ey, -Bz, 0, Bx], [-Ez, By, -Bx, 0]], float)


def fields(M):
    return np.array([M[0, 1], M[0, 2], M[0, 3]]), np.array([M[2, 3], M[3, 1], M[1, 2]])


# ── はじめに・おわりに ─────────────────────────────────
HERE = pathlib.Path(__file__).resolve().parent.parent
tags = sorted({int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", (HERE / "figs.typ").read_text())})
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5])

# ── 第1章 ─────────────────────────────────────────
g6 = gam(0.6)
check("第1章 0.60c：γ = 1.25、長さは 0.80 倍", close(g6, 1.25) and close(1 / g6, 0.80))
check("第1章陽イオン 100 ÷ 0.80 = 125、電子の間隔 1 ÷ 0.80 = 1.25 m、100 ÷ 1.25 = 80", close([100 / .8, 1 / .8, 100 / 1.25], [125, 1.25, 80]))
check("第1章差 45 個/m = γβ² × 100（本編第1節の例題の式）", close(125 - 80, 45) and close(g6 * .36 * 100, 45))
ub = (-.6 - .6) / (1 + .36)  # 帰り道の電子を、走る人が見た速度
check("第1章帰り道の導線：電子は走る人から 0.88c、密度 80γ = 170 個/m、陽イオン 125 で差 −45", close(80 * gam(ub), 170) and close(125 - 80 * gam(ub), -45))
check("第1章帰り道の分を4元電流の変換でも：(0, +60) → −45", close((boost(.6) @ [0, 60, 0, 0])[0], -45))
I, u0 = 2.0, 1.5e-4
check("第1章銅線の電子の速さ 1.5×10⁻⁴ m/s = 0.15 mm/s（1 mm²、2 A、自由な電子 8.4×10²⁸ 個/m³）", rel(I / (8.4e28 * e * 1e-6), u0, 0.02))
check("第1章止まった電荷 (4, 0) → 走る人には (5, −3)", close((boost(.6) @ [4, 0, 0, 0])[:2], [5, -3]) and close([4 / .8, 5 * .6], [5, 3]))
check("第1章 5² − 3² = 4²", 25 - 9 == 16)
check("第1章導線 (0, −60) → (45, −75)、陽イオンの流れ 125 × 0.60 = 75、75² − 45² = 60²", close((boost(.6) @ [0, -60, 0, 0])[:2], [45, -75]) and close(125 * .6, 75) and 75**2 - 45**2 == 3600)
# 図1.1：1つの印が5個分
check("図1.1 印の数 20・20・25・16 は 100・100・125・80 個", [5 * n for n in (20, 20, 25, 16)] == [100, 100, 125, 80])
# 図1.2：双曲線の上を q = 0 → ln 2 で動く
q1 = math.log(2)
check("図1.2 tanh(ln 2) = 0.60", close(math.tanh(q1), .6))
check("図1.2 (4cosh q, −4sinh q) は q = ln 2 で (5, −3)、(4sinh q, −4cosh q) は (3, −5)", close([4 * math.cosh(q1), 4 * math.sinh(q1)], [5, 3]))
check("図1.2 (0, −4) → (3, −5) は (0, −60) → (45, −75) の 1/15", close((boost(.6) @ [0, -4, 0, 0])[:2], [3, -5]) and close(np.array([45, -75]) / 15, [3, -5]))
# 「同じ瞬間」のずれ：同時で x が離れた2つのできごとは、走る人には同時でない
check("第1章離れた2点の同時のできごと（Δt = 0、Δx = 1）は、走る人には cΔt' = −γβ ≠ 0。走る向きで前後が入れかわる", close((boost(.6) @ [0, 1, 0, 0])[0], -.75) and (boost(-.6) @ [0, 1, 0, 0])[0] > 0)
# ∂_μ J^μ
t, x, y, z = sp.symbols("t x y z", real=True)
cs, g_, b_ = sp.symbols("c gamma beta", positive=True)
rho, Jx, Jy, Jz = [sp.Function(n)(t, x, y, z) for n in ("rho", "J_x", "J_y", "J_z")]
check("第1章 ∂_μJ^μ = ∂ρ/∂t + div J", sp.simplify(sp.diff(cs * rho, t) / cs + sp.diff(Jx, x) + sp.diff(Jy, y) + sp.diff(Jz, z) - (sp.diff(rho, t) + sp.diff(Jx, x) + sp.diff(Jy, y) + sp.diff(Jz, z))) == 0)
# 動く電荷のポテンシャル
k9 = 9.0e9 * 1.0e-9
phi = lambda X, Y, b: gam(b) * k9 / math.sqrt((gam(b) * X) ** 2 + Y**2)  # noqa: E731
check("第1章 1.0×10⁻⁹ C が止まっていると 1.0 m で 9.0 V", close(phi(1, 0, 0), 9.0))
check("第1章 0.60c：真横 1.0 m で 11.25 V（約 11 V）、前 1.0 m で 9.0 V", close(phi(0, 1, .6), 11.25) and round(phi(0, 1, .6)) == 11 and close(phi(1, 0, .6), 9.0))
check("第1章前の 1.0 m は、電荷の人には 1.25 m", close(g6 * 1.0, 1.25))
for a, V in ((.5, 18), (1.0, 9), (1.5, 6)):
    th = np.linspace(0, 2 * math.pi, 13)
    check(f"図1.4 楕円（進む向き {a}、横 {1.25 * a}）の上で φ = {V} V、止まった電荷の円の半径 {a} m も {V} V", close([phi(a * math.cos(q), 1.25 * a * math.sin(q), .6) for q in th], V, 1e-9) and close(k9 / a, V))
# □A^μ = −μ0 J^μ：一様に帯電した球の中のポテンシャル φ = −ρ r²/(6 ε0) で確かめる（時間によらない場）
r0, eps, mu = sp.symbols("rho0 epsilon0 mu0", positive=True)
ph = -r0 * (x**2 + y**2 + z**2) / (6 * eps)
lapl = lambda f: sum(sp.diff(f, v, 2) for v in (x, y, z))  # noqa: E731
check("第1章 □A⁰ = −μ0 J⁰（一様な電荷密度の φ、μ0ε0 = 1/c²）", sp.simplify((lapl(ph / cs) + mu * cs * r0).subs(mu, 1 / (eps * cs**2))) == 0)
check("第1章 □f = 0 の解は光の速さで伝わる：f(x − ct)", sp.simplify(sp.diff(sp.sin(x - cs * t), x, 2) - sp.diff(sp.sin(x - cs * t), t, 2) / cs**2) == 0)

# ── 第2章 ─────────────────────────────────────────
check("第2章極板：電荷の混みぐあいも電場も 1.25 倍（4 → 5）。図2.1 の印 8:10、矢印 4:5", close(4 * g6, 5) and 8 * 1.25 == 10 and 4 * 1.25 == 5)
check("第2章 4元ベクトルなら、x の向きのブーストで y 成分は変わらない", close((boost(.6) @ [7, 2, 4, 0])[2], 4))
E1, B1 = fields(boost(.6) @ F((0, 4, 0), (0, 0, 0)) @ boost(.6).T)
check("第2章極板のあいだ：走る人には電場 5 と、磁場（cB）3 が現れる", close(E1, [0, 5, 0]) and close(B1, [0, 0, -3]))
check("第2章走る人から見た板の電流がつくる磁場：cB = β × 5 = 3（B = μ0 σ'v、E' = σ'/ε0）", close(.6 * 5, 3) and rel(mu0 * eps0 * c * c, 1, 1e-12))
check("第2章向き2つの組は 6 組", len(list(itertools.combinations("txyz", 2))) == 6)
# 図2.2 の表が F^{μν} = ∂^μ A^ν − ∂^ν A^μ と同じこと
X = (t, x, y, z)
fphi, Ax, Ay, Az = [sp.Function(n)(t, x, y, z) for n in ("phi", "A_x", "A_y", "A_z")]
A = (fphi / cs, Ax, Ay, Az)
dup = lambda m, f: -sp.diff(f, t) / cs if m == 0 else sp.diff(f, X[m])  # noqa: E731
Fm = sp.Matrix(4, 4, lambda m, n: dup(m, A[n]) - dup(n, A[m]))
Es = [-sp.diff(fphi, X[i]) - sp.diff(A[i], t) for i in (1, 2, 3)]
Bs = [sp.diff(Az, y) - sp.diff(Ay, z), sp.diff(Ax, z) - sp.diff(Az, x), sp.diff(Ay, x) - sp.diff(Ax, y)]
tab = sp.Matrix([[0, Es[0] / cs, Es[1] / cs, Es[2] / cs], [-Es[0] / cs, 0, Bs[2], -Bs[1]], [-Es[1] / cs, -Bs[2], 0, Bs[0]], [-Es[2] / cs, Bs[1], -Bs[0], 0]])
check("図2.2 表の16マスは F^{μν} = ∂^μA^ν − ∂^νA^μ の成分", sp.simplify(Fm - tab) == sp.zeros(4, 4))
chi = sp.Function("chi")(t, x, y, z)
A2 = tuple(A[m] + dup(m, chi) for m in range(4))
check("第2章ゲージ変換 A^μ + ∂^μχ で、表は変わらない", sp.simplify(sp.Matrix(4, 4, lambda m, n: dup(m, A2[n]) - dup(n, A2[m])) - Fm) == sp.zeros(4, 4))
check("第2章 cB = 5×10³ V/m のとき B = 1.7×10⁻⁵ T", rel(5e3 / c, 1.7e-5, 0.02))
for b, want in ((0, 3), (.8, -1), (.6, 0)):
    U = gam(b) * np.array([-1, b, 0, 0])  # U_ν / c
    K = F((0, 3, 0), (0, 0, 5)) @ U
    check(f"第2章速さ {b}c：力は 3 − {b}×5 = {want} に比例（表の y の行 × 4元速度、γ 倍）", close(K[2], gam(b) * want) and close(3 - b * 5, want))
    check(f"第2章時の行は力 × 速度（ここでは電場が進む向きに垂直なので0）", close(K[0], 0))
check("第2章 y の行は (−3, −5) とどちらもマイナス。4元速度の時間の成分の符号を変えないと −6 で、変えると 0（0.60c）", close(F((0, 3, 0), (0, 0, 5))[2, :2], [-3, -5]) and close(F((0, 3, 0), (0, 0, 5))[2] @ np.array([1, .6, 0, 0]), -6) and close(F((0, 3, 0), (0, 0, 5))[2] @ np.array([-1, .6, 0, 0]), 0))
# 2本の式：左はガウスとアンペール-マクスウェル、右は自動的に成り立つ
dlo = lambda m, f: sp.diff(f, t) / cs if m == 0 else sp.diff(f, X[m])  # noqa: E731
E_, B_ = [sp.Function(n)(t, x, y, z) for n in ("E1", "E2", "E3")], [sp.Function(n)(t, x, y, z) for n in ("B1", "B2", "B3")]
T_ = lambda E, B: sp.Matrix([[0, E[0] / cs, E[1] / cs, E[2] / cs], [-E[0] / cs, 0, B[2], -B[1]], [-E[1] / cs, -B[2], 0, B[0]], [-E[2] / cs, B[1], -B[0], 0]])  # noqa: E731
G = T_(E_, B_)
rot = lambda V: [sp.diff(V[2], y) - sp.diff(V[1], z), sp.diff(V[0], z) - sp.diff(V[2], x), sp.diff(V[1], x) - sp.diff(V[0], y)]  # noqa: E731
div = lambda V: sp.diff(V[0], x) + sp.diff(V[1], y) + sp.diff(V[2], z)  # noqa: E731
left = [sum(dlo(n, G[m, n]) for n in range(4)) for m in range(4)]
check("第2章 ∂_νF^{0ν} = div E / c（時の行がガウスの法則）", sp.simplify(left[0] - div(E_) / cs) == 0)
check("第2章 ∂_νF^{iν} = (rot B − (1/c²)∂E/∂t)_i（残りの3行）", all(sp.simplify(left[i + 1] - (rot(B_)[i] - sp.diff(E_[i], t) / cs**2)) == 0 for i in range(3)))
Gd = T_([cs * b for b in B_], [-q / cs for q in E_])  # E/c → B、B → −E/c
right = [sum(dlo(m, Gd[m, n]) for m in range(4)) for n in range(4)]
check("第2章 ∂_μF̃^{μ0} = −div B", sp.simplify(right[0] + div(B_)) == 0)
check("第2章 ∂_μF̃^{μi} = (1/c)(∂B/∂t + rot E)_i", all(sp.simplify(right[i + 1] - (sp.diff(B_[i], t) + rot(E_)[i]) / cs) == 0 for i in range(3)))
Gp = T_([cs * b for b in Bs], [-q / cs for q in Es])
check("第2章ポテンシャルからつくると、右の式ははじめから成り立つ", all(sp.simplify(sp.expand(sum(dlo(m, Gp[m, n]) for m in range(4)))) == 0 for n in range(4)))
check("第2章条件の数 1+3+1+3 = 4+4 = 8", 1 + 3 + 1 + 3 == 4 + 4 == 8)

# ── 第3章 ─────────────────────────────────────────


def tr(E, B, V):
    """本文の式（c = 1 の単位）"""
    E, B, V = map(np.asarray, (E, B, V))
    v = np.linalg.norm(V)
    n = V / v
    g = gam(v)
    par = lambda Q: (Q @ n) * n  # noqa: E731
    Ep = g * (E + np.cross(V, B))
    Bp = g * (B - np.cross(V, E))
    return par(E) + Ep - par(Ep), par(B) + Bp - par(Bp)


rng = np.random.default_rng(31)
good = True
for _ in range(20):
    E, B = rng.normal(size=3), rng.normal(size=3)
    b = rng.uniform(-.95, .95)
    L = boost(b)
    good &= close(np.concatenate(tr(E, B, (b, 0, 0))), np.concatenate(fields(L @ F(E, B) @ L.T)), 1e-9)
check("第3章変換の式は、表の変わり方 ΛΛF と同じ（20通りの場と速さ）", good)
good = True
for _ in range(20):
    E, B, V = rng.normal(size=3), rng.normal(size=3), rng.uniform(-.5, .5, size=3)
    E2, B2 = tr(E, B, V)
    good &= close([B2 @ B2 - E2 @ E2, E2 @ B2], [B @ B - E @ E, E @ B], 1e-9)
check("第3章 B² − E²/c² と E·B は、どの向きへ走っても変わらない（20通り）", good)
good = True
for _ in range(200):
    E, B, V = rng.normal(size=3), rng.normal(size=3), rng.uniform(-.55, .55, size=3)
    E2, B2 = tr(E, B, V)
    good &= np.linalg.norm(E2) * np.linalg.norm(B2) >= abs(E @ B) * (1 - 1e-9)
check("第3章内積が0でなければ、電場も磁場も消せない（大きさの積は、いつも |E·B| 以上）。図3.2 の2つの例は内積 0", good and np.dot((0, 4, 0), (0, 0, 0)) == 0 == np.dot((0, 3, 0), (0, 0, 5)))
check("第3章電場 4 だけ → 電場 5、磁場 3（奥向き）", close(np.concatenate(tr((0, 4, 0), (0, 0, 0), (.6, 0, 0))), [0, 5, 0, 0, 0, -3]) and close(.6 * 5, 3))
check("第3章電場 3、磁場 5 → 電場 0、磁場 4", close(np.concatenate(tr((0, 3, 0), (0, 0, 5), (.6, 0, 0))), [0, 0, 0, 0, 0, 4]) and close([1.25 * (3 - .6 * 5), 1.25 * (5 - .6 * 3)], [0, 4]))
check("第3章走る向きの電場は変わらない", close(tr((2, 0, 0), (0, 0, 0), (.6, 0, 0))[0], [2, 0, 0]))
# 輪と磁石（図3.1）：磁場は手前（+z）、輪は右（+x）へ。電子にはたらく力は、どちらでも上（+y）
q = -1
f1 = q * np.cross((1, 0, 0), (0, 0, 1))
Eloop = np.cross((1e-6, 0, 0), (0, 0, 1))  # 輪の人が測る電場（遅いとき V×B）
check("図3.1 磁場の力も、輪の人の電場の力も、電子には上向き。電場は下向き", f1[1] > 0 and q * Eloop[1] > 0 and Eloop[1] < 0)
check("図3.1 電流は反時計回り（下の辺で右向き）：左の辺で電子が上へ動くので、電流は下へ", f1[1] > 0)
# 図3.2
check("図3.2 (4sinh q, 4cosh q) は q = −ln 2 で (−3, 5)、(4cosh q, 4sinh q) は q = ln 2 で (5, 3)", close([4 * math.sinh(-q1), 4 * math.cosh(-q1)], [-3, 5]) and close([4 * math.cosh(q1), 4 * math.sinh(q1)], [5, 3]))
# 導線のそばの電荷
s = 0.010
B0 = mu0 * I / (2 * math.pi * s)
Ew = gam(u0 / c) * I * u0 / c**2 / (2 * math.pi * eps0 * s)
check("第3章 2.0 A、1.0 cm の磁場 4.0×10⁻⁵ T", rel(B0, 4.0e-5, 1e-9))
check("第3章走る人が測る電場 6.0×10⁻⁹ V/m、帯電した導線の電場と同じ", rel(u0 * B0, 6.0e-9, 1e-9) and rel(Ew, u0 * B0, 1e-12))
check("第3章帯電の割合 (u/c)² = 2.5×10⁻²⁵", rel((u0 / c) ** 2, 2.5e-25, 1e-9))
lam = I / u0
check("第3章 1 m の電子の電荷 1.33×10⁴ C、× 6.0×10⁻⁹ V/m = 8.0×10⁻⁵ N = μ0I²/(2πd)", rel(lam, 1.33e4, 0.003) and rel(lam * 6.0e-9, 8.0e-5, 1e-9) and rel(mu0 * I * I / (2 * math.pi * s), 8.0e-5, 1e-9))
check("第3章 2本目の電子は負なので、1本目へ引かれる。電流 × 長さ × 磁場 = 2.0 × 1 × 4.0×10⁻⁵ = 8.0×10⁻⁵ N", -lam * Ew < 0 and rel(I * 1 * B0, 8.0e-5, 1e-9))
# 図3.3：電流は −x、電子と電荷は +x。導線の上（+y）で磁場は奥向き、力は上向き
Bw = np.cross((-1, 0, 0), (0, 1, 0))
check("図3.3 導線の上では磁場は奥向き、右へ動く正の電荷の力は上向き（導線から遠ざかる）", Bw[2] < 0 and np.cross((1, 0, 0), Bw)[1] > 0)
b8 = 0.6
Bion, Eion = -1.0, 0.0  # 導線の系（電場0）で止まっている陽イオン
Ea, Ba = tr((0, 0, 0), (0, 0, -1.0), (b8, 0, 0))
check("第3章走る人から見て左へ動く陽イオンは、電場の力と磁場の力が打ち消し合う", close(Ea + np.cross((-b8, 0, 0), Ba), [0, 0, 0]))
check("図3.3 印の数 12・12 → 15・10 は 1.25 倍と 0.80 倍（0.80 倍なら 9.6 で、四捨五入して 10）", 12 * 1.25 == 15 and round(12 * .8) == 10)
# 速い電荷
g8 = gam(.8)
check("第3章 0.80c：γ = 1.67、前後 1 ÷ 1.67² = 0.36 倍、真横 1.67 倍", rel(g8, 1.67, 0.002) and close(1 / g8**2, .36) and rel(1 / 1.67**2, .36, 0.005))


def Eq(th, b):
    return (1 - b * b) / (1 - (b * math.sin(th)) ** 2) ** 1.5


check("第3章本編第6節の式でも 0.36 と 1.67", close(Eq(0, .8), .36) and close(Eq(math.pi / 2, .8), g8))
u = sp.symbols("u", real=True)
bt = sp.Rational(4, 5)
flux = sp.integrate((1 - bt**2) / (1 - bt**2 + bt**2 * u**2) ** sp.Rational(3, 2), (u, -1, 1)) / 2
check("第3章湧き出す量の合計は変わらない（流束の比 = 1）", sp.simplify(flux - 1) == 0)
angs = [math.degrees(math.atan2(g8 * math.sin(math.radians(22.5 * k)), math.cos(math.radians(22.5 * k)))) for k in range(5)]
check(f"図3.4 力線の角 0、{angs[1]:.1f}、{angs[2]:.1f}、{angs[3]:.1f}、90 度：tan θ = γ tan θ'、真横へ寄る", all(a >= 22.5 * k - 1e-9 for k, a in enumerate(angs)) and close(angs[4], 90) and rel(angs[2], 59, 0.01))
check("図3.4(c) 3：4：5：知らせ 5 m のあいだに、電荷は 0.80 × 5 = 4 m 進む", close(math.hypot(3, 4), 5) and close(.8 * 5, 4))

# ── 第4章 ─────────────────────────────────────────
Bf, qf, vf = 0.50, 2.0e-6, 10.0
check("第4章磁束 0.50 × 0.010 = 0.0050 T·m²、作用の差 1.0×10⁻⁸ J·s", close(Bf * .010, .0050) and rel(qf * Bf * .010, 1.0e-8, 1e-9))
dS = qf * Bf * .10 * .010
check("第4章ずらした分の面積 0.0010 m²、作用の変化 1.0×10⁻⁹ J·s", close(.10 * .010, .0010) and rel(dS, 1.0e-9, 1e-9))
tm = .10 / vf
check("第4章通る時間 0.010 s、力 1.0×10⁻⁵ N = q v B", close(tm, .010) and rel(dS / (.010 * tm), 1.0e-5, 1e-9) and rel(qf * vf * Bf, 1.0e-5, 1e-9))
BB, w, h = sp.symbols("B w h", positive=True)
loop = sp.integrate(0 * x, (x, 0, w)) + sp.integrate(BB * w, (y, 0, h)) + 0 + sp.integrate(BB * 0, (y, h, 0))
check("第4章 A = (0, Bx, 0) を長方形で1周（反時計回り）足すと、囲む磁束 B × 面積", sp.simplify(loop - BB * w * h) == 0)
# 図4.1：実際の道は上にふくらんだ円弧。内側の道のほうが ∫A·dr が大きい（磁場は手前、右へ進む）


def arc(hh, X, a=3.4):
    r = (a * a + hh * hh) / (2 * hh)
    return math.sqrt(r * r - X * X) - (r - hh)


xs = np.linspace(-3.4, 3.4, 4001)
mid = (xs[1:] + xs[:-1]) / 2


def intA(hh):  # A = (−y, 0, 0)（B = 1、手前向き）
    return float(np.sum([-arc(hh, X) for X in mid]) * (xs[1] - xs[0]))


def length(hh):
    ys = np.array([arc(hh, X) for X in xs])
    return float(np.sum(np.hypot(np.diff(xs), np.diff(ys))))


area = float(np.sum([arc(2.0, X) - arc(.85, X) for X in mid]) * (xs[1] - xs[0]))
check("図4.1 端は (±3.4, 0)、まん中の高さは 2.0 と 0.85", close([arc(2.0, 3.4), arc(2.0, 0), arc(.85, 3.4), arc(.85, 0)], [0, 2.0, 0, .85], 1e-9))
check("図4.1 内側の道のほうが qA の足し算が大きく、差は塗った面積 × 磁場", intA(.85) > intA(2.0) and rel(intA(.85) - intA(2.0), area, 1e-6))
check("図4.1 内側の道のほうが短い（同じ時間なら、運動エネルギーの足し算は小さい）", length(.85) < length(2.0))
# 実際の道で、ずらした大きさに比例する分が打ち消し合うこと（m = q = B = v = 1。半径 1 の円弧を、両端を止めて sin の形にずらす）
eps_, tt = sp.symbols("epsilon t", real=True)
T0 = sp.Rational(3, 2)
rr = 1 + eps_ * sp.sin(sp.pi * tt / T0)
xx, yy = rr * sp.sin(tt), rr * sp.cos(tt)  # 時計回り（正の電荷、磁場は手前向き）
Kin = (sp.diff(xx, tt) ** 2 + sp.diff(yy, tt) ** 2) / 2
Mag = (-yy * sp.diff(xx, tt) + xx * sp.diff(yy, tt)) / 2  # A = (−y/2, x/2)
dK = sp.integrate(sp.simplify(sp.diff(Kin, eps_).subs(eps_, 0)), (tt, 0, T0))
dM = sp.integrate(sp.simplify(sp.diff(Mag, eps_).subs(eps_, 0)), (tt, 0, T0))
check("第4章実際の円弧を外へずらすと、運動エネルギーの分は増え、磁場の項は同じだけ減る（1次の変化の和が0）", sp.simplify(dK + dM) == 0 and dK > 0 and dM < 0)
# 固有時の項
m_, v_, c_ = sp.symbols("m v c", positive=True)
ser = sp.series(-m_ * c_**2 * sp.sqrt(1 - v_**2 / c_**2), v_, 0, 4).removeO()
check("第4章 −mc² dτ/dt = −mc² + mv²/2 + …（遅いとき）", sp.simplify(ser - (-m_ * c_**2 + m_ * v_**2 / 2)) == 0)
dx = np.array([1.0, .3, .2, -.1])
Au = np.array([.7, -.4, .5, .2])
L6 = boost(.6)
check("第4章 A_μ dx^μ は見る人によらず、−φ dt + A·dr と同じ", close(Au @ eta @ dx, (L6 @ Au) @ eta @ (L6 @ dx)) and close(Au @ eta @ dx, -Au[0] * dx[0] + Au[1:] @ dx[1:]))
# 陽子の円軌道
mp, vp = 1.67e-27, 1.0e6
R = mp * vp / (e * Bf)
check("第4章陽子：半径 2.1 cm、直径 4.2 cm（0.50 T、1.0×10⁶ m/s）", rel(R, .021, 0.01) and rel(2 * R, .042, 0.01))
check("第4章 qA は x = 2.1 cm で mv、4.2 cm で 2mv", rel(e * Bf * R, mp * vp, 1e-12) and rel(e * Bf * 2 * R, 2 * mp * vp, 1e-12))
good = True
for ph_ in np.linspace(0, 2 * math.pi, 17):
    xp = R * (1 - math.cos(ph_))
    vy = vp * math.cos(ph_)
    good &= rel(mp * vy + e * Bf * xp, mp * vp, 1e-9)
check("第4章・図4.2 軌道の上のどこでも、m v_y + qBx = mv", good)
check("図4.2 正の電荷は、手前向きの磁場の中で時計回り（原点で上へ動くと、力は右向き）", np.cross((0, 1, 0), (0, 0, 1))[0] > 0)

# ── 第5章 ─────────────────────────────────────────
check("第5章和は 3² + 5² = 34 と 0² + 4² = 16、差は 3² − 5² = −16 と 0² − 4² = −16", 9 + 25 == 34 and 0 + 16 == 16 and 9 - 25 == -16 and 0 - 16 == -16)
check("第5章時刻と場所の広さは変わらない：0.80 × 1.25 = 1、ローレンツ変換の行列式も 1", close(.80 * 1.25, 1) and close(np.linalg.det(boost(.6)), 1))
# 弦：場のオイラー-ラグランジュ方程式
rs, Ss = sp.symbols("rho S", positive=True)
ux, ut = sp.symbols("u_x u_t")
Lden = rs * ut**2 / 2 - Ss * ux**2 / 2
uf = sp.Function("u")(x, t)
EL = sp.diff(sp.diff(Lden, ut).subs({ut: sp.diff(uf, t), ux: sp.diff(uf, x)}), t) + sp.diff(sp.diff(Lden, ux).subs({ut: sp.diff(uf, t), ux: sp.diff(uf, x)}), x)
check("第5章弦の停留の条件は ρ u_tt − S u_xx = 0（弦の運動方程式）", sp.simplify(EL - (rs * sp.diff(uf, t, 2) - Ss * sp.diff(uf, x, 2))) == 0)
# 電磁場のラグランジアン密度：4つのポテンシャルをずらす
D = {}
names = []
pot = [fphi, Ax, Ay, Az]
for a, f in enumerate(pot):
    for m, v in enumerate(X):
        D[(a, m)] = sp.Symbol(f"d{a}{m}")
fs = sp.symbols("f0 f1 f2 f3")
r_, J1, J2, J3 = sp.symbols("rho J1 J2 J3")
Esy = [-D[(0, i)] - D[(i, 0)] for i in (1, 2, 3)]
Bsy = [D[(3, 2)] - D[(2, 3)], D[(1, 3)] - D[(3, 1)], D[(2, 1)] - D[(1, 2)]]
Lem = eps / 2 * sum(q_**2 for q_ in Esy) - sum(b**2 for b in Bsy) / (2 * mu) - r_ * fs[0] + J1 * fs[1] + J2 * fs[2] + J3 * fs[3]
back = {D[(a, m)]: sp.diff(pot[a], X[m]) for a in range(4) for m in range(4)}
el = []
for a in range(4):
    expr = sum(sp.diff(sp.diff(Lem, D[(a, m)]).subs(back), X[m]) for m in range(4)) - sp.diff(Lem, fs[a])
    el.append(sp.expand(expr))
check("第5章 φ をずらすとガウスの法則 div E = ρ/ε0", sp.simplify(el[0] - (r_ - eps * div(Es))) == 0)
check("第5章 A をずらすとアンペール-マクスウェルの法則 rot B/μ0 − ε0 ∂E/∂t = J（3成分）", all(sp.simplify(el[i + 1] - (rot(Bs)[i] / mu - eps * sp.diff(Es[i], t) - (J1, J2, J3)[i])) == 0 for i in range(3)))
E, B = rng.normal(size=3), rng.normal(size=3)
Fu = F(E, B)
Fl = eta @ Fu @ eta
check("第5章 −F_{μν}F^{μν}/4 = (E² − B²)/2（場の部分は、第3章の不変量に決まった数をかけたもの）", close(-np.sum(Fl * Fu) / 4, (E @ E - B @ B) / 2))
Jv = rng.normal(size=4)
check("第5章 J^μA_μ = −ρφ + J·A", close(Jv @ eta @ Au, -Jv[0] * Au[0] + Jv[1:] @ Au[1:]))
check("第5章 A の時間変化の2乗は電場の分にだけ、プラスで入り（動きの分）、磁場の分は A の場所ごとの違いだけで決まり、マイナスで入る（のびの分）", sp.simplify(sp.diff(Lem, D[(1, 0)], 2) - eps) == 0 and sp.simplify(sp.diff(Lem, D[(2, 1)], 2) + 1 / mu) == 0 and not any(b.has(D[(a, 0)]) for b in Bsy for a in range(4)))


def Tem(E, B):
    M = F(E, B)
    return M @ eta @ M.T - eta * np.sum((eta @ M @ eta) * M) / 4


TT = Tem(E, B)
check("第5章 T の左上 = (E² + B²)/2、1行目 = 1列目 = E × B", close(TT[0, 0], (E @ E + B @ B) / 2) and close(TT[0, 1:], np.cross(E, B)) and close(TT[1:, 0], np.cross(E, B)))
Tz = Tem((0, 0, 0), (1, 0, 0))
check("第5章・図5.4 磁場の向きには −B²/2（引く）、横には +B²/2（押す）、同じ大きさ", close(np.diag(Tz), [.5, -.5, .5, .5]) and close(Tz - np.diag(np.diag(Tz)), 0))
check("図5.4 右向きの磁場：上の巻き線の電流は手前向き（まわりの右ねじ）、力は外向き", np.cross((0, 0, 1), (1, 0, 0))[1] > 0 and np.cross((0, 1, 0), (1, 0, 0))[2] < 0)
# ∂_μT^{μν} = −F^{νλ}J_λ を、平面波でない場で確かめる：ポテンシャルを決めて、場も電流も、そこから計算する
Ap = [x * y * t / 7, x**2 * t + z * y, t**2 * z + x, y**2 * x * t]  # c = μ0 = 1
dU = lambda m, f: -sp.diff(f, t) if m == 0 else sp.diff(f, X[m])  # noqa: E731
dL = lambda m, f: sp.diff(f, X[m])  # noqa: E731
FF = sp.Matrix(4, 4, lambda m, n: dU(m, Ap[n]) - dU(n, Ap[m]))
et = sp.diag(-1, 1, 1, 1)
Ju = sp.Matrix([sum(dL(n, FF[m, n]) for n in range(4)) for m in range(4)])
inv = sum((et * FF * et)[a, b] * FF[a, b] for a in range(4) for b in range(4))
TS = FF * et * FF.T - et * inv / 4
lhs = [sp.expand(sum(dL(m, TS[m, n]) for m in range(4))) for n in range(4)]
rhs = [sp.expand(-(FF * et * Ju)[n]) for n in range(4)]
check("第5章 ∂_μT^{μν} = −F^{νλ}J_λ（場と電流を1つのポテンシャルから計算して、4つの成分とも）", all(sp.expand(a - b) == 0 for a, b in zip(lhs, rhs)) and any(r != 0 for r in rhs))
check("第5章電荷の保存 ∂_μJ^μ = 0 も成り立つ", sp.expand(sum(dL(m, Ju[m]) for m in range(4))) == 0)
P2 = 2.0**2 / (2 * mu0)
check("第5章 2.0 T：B²/(2μ0) = 1.6×10⁶ Pa、大気圧の約16倍", rel(P2, 1.6e6, 0.01) and rel(P2 / 1.0e5, 16, 0.01))
check("第5章太陽の光 1400 W/m² ÷ c = 4.7×10⁻⁶ Pa", rel(1400 / c, 4.7e-6, 0.01))
check("第5章・図5.3 16マス = 1 + 3 + 3 + 9 = 4 × 4", 1 + 3 + 3 + 9 == 16)


# 図2.3と図5.2で使う場は同じ。速さは光速を単位とする。
figures31 = (HERE / "figs.typ").read_text()
speeds31 = [0, .60, .80]
check("図2.3 上向きの力は3、0、−1", [3 - 5*v for v in speeds31] == [3, 0, -1]
      and "let f = 3 - 5 * speed" in figures31)
fields31 = [(3., 5.), (1.25*(3 - .6*5), 1.25*(5 - .6*3))]
check("図5.2 正方形の面積", [(e*e, b*b) for e, b in fields31] == [(9, 25), (0, 16)]
      and "let a = n * u / 2" in figures31)
check("図5.2 和と差", [(e*e + b*b, e*e - b*b) for e, b in fields31] == [(34, -16), (16, -16)])

print("すべて OK" if ok_all else "NG があります")

raise SystemExit(0 if ok_all else 1)
