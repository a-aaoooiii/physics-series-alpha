#!/usr/bin/env python3
"""読み物第21巻「マクスウェル方程式の完成」の検算。本文と図に出した数と式を、本文とは独立に確かめる。
図3.4 の流れの線は、回路を長方形とみなした2次元のラプラス方程式を解き直して照らし、
図5.2 の帯は、動く点電荷の場（リエナール-ヴィーヒェルトの式）を数値で計算して確かめる。
使い方: python3 -B ja/readers/r21/checks/check_r21.py   （各行が OK なら合格）"""
import math
import pathlib
import re
import sys

import numpy as np
import sympy as sp

HERE = pathlib.Path(__file__).resolve().parent.parent
FIGS = (HERE / "figs.typ").read_text()
TXT = {f.stem: f.read_text() for f in HERE.glob("*.typ")}
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, rel=0.01):
    return abs(a - b) <= rel * abs(b)


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


def has(stem, s):
    return s in TXT[stem]


MU0, EPS0, C = 1.257e-6, 8.85e-12, 2.998e8
x, y, z, t = sp.symbols("x y z t", real=True)
grad = lambda f: sp.Matrix([sp.diff(f, v) for v in (x, y, z)])  # noqa: E731
div = lambda F: sum(sp.diff(F[i], v) for i, v in enumerate((x, y, z)))  # noqa: E731
rot = lambda F: sp.Matrix([sp.diff(F[2], y) - sp.diff(F[1], z), sp.diff(F[0], z) - sp.diff(F[2], x), sp.diff(F[1], x) - sp.diff(F[0], y)])  # noqa: E731
lap = lambda f: sum(sp.diff(f, v, 2) for v in (x, y, z))  # noqa: E731
cross = lambda a, b: tuple(np.cross(a, b))  # noqa: E731

# ── 見取り図 ───────────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", FIGS))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5])

# ── 第1章 ─────────────────────────────────────────
I, r = 0.50, 0.10
B = MU0 * I / (2 * math.pi * r)
check("第1章・図1.1 平らな面：B = μ0 I/(2πr) = 1.0e-6 T（0.50 A、10 cm）", close(B, 1.0e-6) and has("ch1", "$1.0 times 10^(-6)$~T") and "$1.0 times 10^(-6)$~T" in FIGS)
check("第1章袋の面：通る電流0なら B = 0", MU0 * 0 / (2 * math.pi * r) == 0)
check("第1章・図1.2 ため池：3 m³/s ÷ 6000 m² = 0.5 mm/s、0.0005 × 6000 = 3", close(3 / 6000 * 1e3, 0.5) and close(0.0005 * 6000, 3))
A, dt = 0.010, 1.0e-7
check("第1章面積 0.010 m² の円の半径はおよそ 5.6 cm（輪の半径 10 cm より小さい）", close(math.sqrt(A / math.pi), 0.056, 0.01) and math.sqrt(A / math.pi) < r)
dQ = I * dt
dE = dQ / (EPS0 * A)
check("第1章 1.0e-7 s で 5.0e-8 C、電場は 5.6e5 V/m 増える。1秒あたり 5.6e12", close(dQ, 5.0e-8) and close(dE, 5.6e5, 0.012) and close(dE / dt, 5.6e12, 0.012))
check("第1章電流が 0.50 A のまま変わらなくても、極板の電荷は同じ割合で増え続ける（定常電流ではない）", close(I * 2 * dt - I * dt, dQ) and dQ > 0)
check("第1章 ε0 × 変わる割合 = 1 m² あたり 50 A、× 0.010 m² = 0.50 A", close(EPS0 * dE / dt, 50) and close(EPS0 * dE / dt * A, 0.50))
check("第1章丸めた値 5.6e12 で計算しても、1 m² あたり 50 A（2桁）", round(EPS0 * 5.6e12) == 50)
# 組み立て：div(ε0 ∂E/∂t) = ∂/∂t(ε0 div E)
F = [sp.Function(n)(x, y, z, t) for n in ("E1", "E2", "E3")]
e0, m0, c = sp.symbols("epsilon_0 mu_0 c", positive=True)
check("第1章 div(ε0 ∂E/∂t) = ∂/∂t(ε0 div E)", zero(div([e0 * sp.diff(f, t) for f in F]) - sp.diff(e0 * div(F), t)))
check("第1章すき間の外の 10 cm の輪も 1.0e-6 T（変位電流 0.50 A が全部通る）", close(MU0 * (EPS0 * dE / dt * A) / (2 * math.pi * 0.10), 1.0e-6))
check("第1章・図1.3 極板と輪の半径の比 0.56 : 1.0 は 5.6 cm : 10 cm", "(0.62, 0.56, 1.0, 0.26)" in FIGS)
# 図1.3：電流 +x、手前（-y、右の手前から見ると輪の左側）では磁場は下（-z）
check("図1.3 手前の磁場は下向き：x × (−y) = −z", cross((1, 0, 0), (0, -1, 0)) == (0, 0, -1))
check("第1章銅の中の変位電流 ÷ 電流 = ε0 ω/σ = 4.6e-17（50 Hz、σ = 6.0e7 S/m）", close(EPS0 * 2 * math.pi * 50 / 6.0e7, 4.6e-17))

# ── 第2章 ─────────────────────────────────────────
G = [sp.Function(n)(x, y, z, t) for n in ("G1", "G2", "G3")]
check("第2章どんな場でも div(rot F) = 0", zero(div(rot(G))))
check("第2章 1.257e-6 × 8.85e-12 = 1.11e-17、逆数 9.0e16、平方根 3.00e8 m/s", close(MU0 * EPS0, 1.11e-17, 0.005) and close(1 / (MU0 * EPS0), 9.0e16, 0.005) and close(1 / math.sqrt(MU0 * EPS0), 3.00e8, 0.002))
check("第2章コイルの変位電流 ÷ 巻き線の電流 = μ0ε0ω²a²/4：1.0 cm・1.0 MHz で 1.1e-8、ωa = 2c でちょうど1", close(MU0 * EPS0 * (2 * math.pi * 1e6 * 0.01)**2 / 4, 1.1e-8, 0.02) and close(MU0 * EPS0 * (2 / math.sqrt(MU0 * EPS0))**2 / 4, 1.0))
check("第2章 1秒に30万 km = 3.0e8 m", close(3.0e5 * 1e3, 3.0e8))
# 図2.1・2.2・2.3：充電中のすき間 E = (0,0,αt)、B = (μ0ε0α/2)(−y,x,0) は源なしの4つの式を満たす。渦の向き
al = sp.symbols("alpha", positive=True)
E1, B1 = sp.Matrix([0, 0, al * t]), m0 * e0 * al / 2 * sp.Matrix([-y, x, 0])
check("図2.2 電場が一定の割合で強まり、磁場は変わらない場が、4つの式を満たす", zero(div(E1)) and zero(div(B1)) and rot(E1) + sp.diff(B1, t) == sp.zeros(3, 1) and sp.simplify(rot(B1) - m0 * e0 * sp.diff(E1, t)) == sp.zeros(3, 1))
check("図2.1〜2.3 上向きに強まる電場：手前（y < 0）の磁場は右（+x）", B1.subs({x: 0, y: -1})[0].is_positive)
b = sp.symbols("b", positive=True)
B2, E2 = sp.Matrix([0, 0, b * t]), b / 2 * sp.Matrix([y, -x, 0])
check("図2.1〜2.3 上向きに強まる磁場：手前（y < 0）の電場は左（−x）で、向きが逆", rot(E2) + sp.diff(B2, t) == sp.zeros(3, 1) and E2.subs({x: 0, y: -1})[0].is_negative)
check("図2.1〜2.3 描いた向き：電場の渦は dir: -1、磁場の渦は dir: 1", "c.blue, dir: -1" in FIGS and "c.green, dir: 1" in FIGS and 'one(8.0, c.green, c.blue, -1' in FIGS and 'one(1.4, c.blue, c.green, 1' in FIGS)
check("図2.2 電荷の印と電場の矢印の数が、どのコマでも同じ（2・3・4）", '((0, 2, [いま]), (1, 3, [少しあと]), (2, 4, [さらに少しあと]))' in FIGS)
# 電荷の保存：div J = −∂ρ/∂t（ρ = ε0 div E、J = rot B/μ0 − ε0 ∂E/∂t）
rho = e0 * div(F)
J = [rot(G)[i] / m0 - e0 * sp.diff(F[i], t) for i in range(3)]
check("第2章ガウスの法則とアンペール-マクスウェルの法則から ∂ρ/∂t + div J = 0", zero(sp.diff(rho, t) + div(J)))

# ── 第3章 ─────────────────────────────────────────
V, L, a = 3.0, 0.010, 0.025e-3
check("第3章 3.0 V × 0.50 A = 1.5 W", close(V * I, 1.5))
Ef, Bf = V / L, MU0 * I / (2 * math.pi * a)
S = Ef * Bf / MU0
check("第3章フィラメント：E = 300 V/m、B = 4.0e-3 T", close(Ef, 300) and close(Bf, 4.0e-3))
check("第3章 S = 9.5e5 W/m²、側面 1.6e-6 m²、かけると 1.5 W", close(S, 9.5e5) and close(300 * 4.0e-3 / MU0, 9.5e5) and close(2 * math.pi * a * L, 1.6e-6, 0.02) and close(S * 2 * math.pi * a * L, 1.5) and round(9.5e5 * 1.6e-6, 1) == 1.5)
# ポインティングの定理（どんな場でも、ファラデーの法則と J の式から）
Ev, Bv = sp.Matrix(F), sp.Matrix(G)
Sv = Ev.cross(Bv) / m0
u_t = e0 * Ev.dot(sp.diff(Ev, t)) + Bv.dot(-rot(Ev)) / m0
Jv = rot(Bv) / m0 - e0 * sp.diff(Ev, t)
check("第3章ポインティングの定理 ∂u/∂t + div S = −J·E", zero(u_t + div(Sv) + Jv.dot(Ev)))
check("第3章 S に、ある場の回転（ぐるっと回って戻る流れ）を足しても、div S は変わらない", zero(div(rot(G))))
# 図3.1：定常電流で導線の抵抗を無視した場合
lamp = FIGS.split("#let fig31 =")[1].split("#let fig32 =")[0]
volts, amps, watts = [float(re.search(rx, lamp)[1]) for rx in
                      (r"電池 ([\d.]+) V", r"\[([\d.]+) A\]", r"電球へ ([\d.]+) W")]
check("図3.1 電池から出る電力は電球の消費電力 1.5 W に等しい",
      volts * amps == watts == 1.5 and "1.5 W" in TXT["ch3"])
check("図3.1 行きと帰りで電流は同じ。電球に電荷はたまらない",
      sum(s * amps for s in (-1, 1)) == 0 and "for s in (-1, 1)" in lamp
      and "(-0.97 * s, 1.15 * s), (0.97 * s, 1.15 * s)" in lamp)

check("図3.3 電流・電場は右、磁場は上で手前・下で奥。E × B は上で下向き、下で上向き（軸へ向かう）",
      cross((1, 0, 0), (0, 0, 1)) == (0, -1, 0) and cross((1, 0, 0), (0, 0, -1)) == (0, 1, 0))
check("図3.4 輪の中：電場は下、磁場は奥。E × B は右（電池から電球へ）", cross((0, -1, 0), (0, 0, -1)) == (1, 0, 0))
check("図3.4 上の導線の上：電場は上、磁場は手前。下の導線の下も同じ。E × B は右", cross((0, 1, 0), (0, 0, 1)) == (1, 0, 0))
check("第3章 50 Hz・60 Hz の交流が1秒に向きを変えるのは 100 回以上", min(2 * 50, 2 * 60) >= 100)
check("第3章交流：E と B の両方の符号が変わっても、E × B の向きは同じ", cross((0, 1, 0), (0, 0, 1)) == cross((0, -1, 0), (0, 0, -1)))
# 同軸ケーブル：∫ S 2πs ds = V I
lam, Ic, s, aa, bb = sp.symbols("lambda I s a b", positive=True)
flow = sp.integrate(lam / (2 * sp.pi * e0 * s) * m0 * Ic / (2 * sp.pi * s) / m0 * 2 * sp.pi * s, (s, aa, bb))
check("第3章同軸ケーブルのあいだを通るエネルギー = 電圧 × 電流", zero(sp.expand_log(flow - lam / (2 * sp.pi * e0) * sp.log(bb / aa) * Ic, force=True)))


def circuit_phi(W=6.0, H=2.4, h=0.15, Lb=15.0):
    """上の辺 1、下の辺 0、左右の辺は直線的に変わる長方形の、外側と内側のラプラス方程式（差分）。"""
    import scipy.sparse as sps
    import scipy.sparse.linalg as sla
    n = int(round(2 * Lb / h)) + 1
    xs = np.linspace(-Lb, Lb, n)
    X, Y = np.meshgrid(xs, xs)
    fix = np.full((n, n), np.nan)
    side = (abs(abs(X) - W / 2) < 1e-6) & (abs(Y) <= H / 2 + 1e-6)
    fix[side] = (Y[side] + H / 2) / H
    fix[(abs(Y - H / 2) < 1e-6) & (abs(X) <= W / 2 + 1e-6)] = 1
    fix[(abs(Y + H / 2) < 1e-6) & (abs(X) <= W / 2 + 1e-6)] = 0
    fix[0] = fix[-1] = 0.5
    fix[:, 0] = fix[:, -1] = 0.5
    free = np.isnan(fix)
    idx = -np.ones((n, n), int)
    idx[free] = np.arange(free.sum())
    rr, cc = np.where(free)
    k = idx[rr, cc]
    rows, cols, vals, rhs = [k], [k], [np.full(len(k), 4.0)], np.zeros(len(k))
    for dr, dc in ((1, 0), (-1, 0), (0, 1), (0, -1)):
        r2, c2 = rr + dr, cc + dc
        f = free[r2, c2]
        rows.append(k[f]); cols.append(idx[r2[f], c2[f]]); vals.append(np.full(f.sum(), -1.0))
        np.add.at(rhs, k[~f], fix[r2[~f], c2[~f]])
    M = sps.csr_matrix((np.concatenate(vals), (np.concatenate(rows), np.concatenate(cols))), shape=(len(k), len(k)))
    out = fix.copy()
    out[free] = sla.spsolve(M, rhs)
    return xs, out


try:
    from scipy.interpolate import RegularGridInterpolator
    xs, phi = circuit_phi()
    f = RegularGridInterpolator((xs, xs), phi)
    blk = re.search(r"#let flow33 = \((.*?)\n\)", FIGS, re.S)[1]
    curves = [[(float(p), float(q)) for p, q in re.findall(r"\((-?[\d.]+), (-?[\d.]+)\)", ln)] for ln in blk.splitlines() if "((" in ln]
    for pts, lev in zip(curves, (0.90, 0.96)):
        # 導線・電池・電球のすぐそば（差分の1目盛り以内）は除く
        far = [(p, q) for p, q in pts if not (abs(p) < 3.2 and abs(q) < 1.4)]
        dev = max(abs(float(f((q, p))) - lev) for p, q in far) if far else 1
        check(f"図3.4 外側の流れの線（電圧の割合 {lev}）は等ポテンシャル線の上（ずれ {dev:.3f}）", dev < 0.012)
    mid = abs(xs) < 2.9
    in_dev = max(abs(phi[np.argmin(abs(xs - yy))][mid] - (yy + 1.2) / 2.4).max() for yy in (-0.9, -0.3, 0.3, 0.9))
    check("図3.4 輪の中の等ポテンシャル線は、水平なまっすぐな線", in_dev < 1e-6)
except ImportError:
    check("図3.4 の確かめに scipy が要る", False)

# ── 第4章 ─────────────────────────────────────────
k = 1 / (4 * math.pi * EPS0)
Fc, Fm = k * 1e-12 / 0.10**2, MU0 / (4 * math.pi) * 1e-12 * 1000**2 / 0.10**2
check("第4章 1.0e-6 C・10 cm・1000 m/s：反発力 0.90 N、磁場の力 1.0e-11 N", close(Fc, 0.90) and close(Fm, 1.0e-11))
be2 = (1000 / C)**2
check("第4章動いているせいで出る電気の力の差（上下の向き）は、磁場の力の 1.5 倍（どちらも反発力の 1e-11 倍ほど）", close(Fc * ((1 + be2 / 2) - (1 - be2)), 1.5 * Fm, 0.01))
check("図4.1 電荷2の場所の磁場は手前向き（x × y = z）、力は右向き（y × z = x）", cross((1, 0, 0), (0, 1, 0)) == (0, 0, 1) and cross((0, 1, 0), (0, 0, 1)) == (1, 0, 0))
check("図4.1 電荷2の速度と、電荷2から電荷1への向きは平行で、磁場は0", cross((0, 1, 0), (0, -1, 0)) == (0, 0, 0))
check("第4章 ε0 E×B = S/c²（ε0 = 1/(μ0 c²)）", close(EPS0 * MU0 * C**2, 1.0, 0.002))
Q, d, B0 = 5.0e-8, 0.010, 1.0
E4 = Q / (EPS0 * A)
check("第4章電場は第1章と同じ 5.6e5 V/m、1 m³ あたり 5.0e-6 N·s", close(E4, 5.6e5, 0.012) and close(EPS0 * E4 * B0, 5.0e-6) and close(EPS0 * 5.6e5, 5.0e-6, 0.01))
check("第4章すき間の体積 1.0e-4 m³、場の運動量 5.0e-10 N·s", close(A * d, 1.0e-4) and close(EPS0 * E4 * B0 * A * d, 5.0e-10))
check("第4章放電の力積 Q d B = 5.0e-10 N·s で、場の運動量と同じ", close(Q * d * B0, 5.0e-10) and close(Q * d * B0, EPS0 * E4 * B0 * A * d, 1e-9))
check("第4章 10 g なら 5.0e-8 m/s、1日でおよそ 4 mm", close(5.0e-10 / 0.010, 5.0e-8) and round(5.0e-8 * 86400 * 1e3) == 4)
check("第4章 1.5 W を送る空間の運動量は、長さ 1 m あたり 1.5 ÷ c² = 1.7e-17 N·s（c² = 9.0e16）", close(C**2, 9.0e16, 0.005) and close(1.5 / C**2, 1.7e-17, 0.02))
check("図4.2 電場は上、磁場は手前：E × B は右。上向きの電流が受ける力も右", cross((0, 1, 0), (0, 0, 1)) == (1, 0, 0))

# ── 第5章 ─────────────────────────────────────────
ph = sp.Function("phi")(x, y, z, t)
Ap = sp.Matrix([sp.Function(n)(x, y, z, t) for n in ("A1", "A2", "A3")])
Ep, Bp = -grad(ph) - sp.diff(Ap, t), rot(Ap)
check("第5章どんな φ・A でも div B = 0 と rot E = −∂B/∂t が成り立つ", zero(div(Bp)) and all(zero(q) for q in rot(Ep) + sp.diff(Bp, t)))
ch = sp.Function("chi")(x, y, z, t)
A2, ph2 = Ap + grad(ch), ph - sp.diff(ch, t)
check("第5章ゲージ変換で E と B は変わらない", all(zero(q) for q in (-grad(ph2) - sp.diff(A2, t) - Ep)) and all(zero(q) for q in rot(A2) - Bp))
m1, m2 = (-3 * x, sp.zeros(3, 1)), (sp.Integer(0), sp.Matrix([-3 * t, 0, 0]))
fld = lambda p, q: (-grad(p) - sp.diff(q, t), rot(q))  # noqa: E731
check("第5章・図5.1 2組の材料は、どちらも右向き 3.0 V/m・磁場0", fld(*m1) == fld(*m2) == (sp.Matrix([3, 0, 0]), sp.zeros(3, 1)))
chi = -3 * x * t
check("第5章 2組は χ = −3.0 x t でつながる", m1[1] + grad(chi) == m2[1] and zero(m1[0] - sp.diff(chi, t) - m2[0]))
# ローレンツゲージの式：条件を入れると、残りの2つの式が分かれる
lor = div(Ap) + sp.diff(ph, t) / c**2
check("第5章ガウスの法則 → ∇²φ − (1/c²)∂²φ/∂t²（ローレンツゲージの条件の分を除く）", zero(div(Ep) + (lap(ph) - sp.diff(ph, t, 2) / c**2) + sp.diff(lor, t)))
gl = grad(lor)
check("第5章アンペール-マクスウェルの法則 → ∇²A − (1/c²)∂²A/∂t²（同じく）",
      all(zero(rot(Bp)[i] - sp.diff(Ep[i], t) / c**2 + (lap(Ap[i]) - sp.diff(Ap[i], t, 2) / c**2) - gl[i]) for i in range(3)))
check("第5章クーロンゲージ：div A = 0 なら ∇²φ = −div E = −ρ/ε0", zero(div(Ep) + lap(ph) + sp.diff(div(Ap), t)))
check("第5章・図5.2 3.0 m ÷ 3.0e8 m/s = 1.0e-8 s = 10 × 10⁻⁹ s", close(3.0 / 3.0e8, 1.0e-8))

# 図5.2：電荷が点に向かって 0〜2 ns のあいだに 6 cm だけ動く。その直線の上の、3.0 m 先の点（q/(4πε0) = 1、時刻は ns、c = 0.3 m/ns）
cc, R0, T, dd = 0.3, 3.0, 2.0, 0.06
pos = lambda q: dd * np.where(q <= 0, 0, np.where(q >= T, 1, 10 * (q / T)**3 - 15 * (q / T)**4 + 6 * (q / T)**5))  # noqa: E731
vel = lambda q: dd / T * np.where((q <= 0) | (q >= T), 0, 30 * (q / T)**2 - 60 * (q / T)**3 + 30 * (q / T)**4)  # noqa: E731
tr = np.linspace(-15, 20, 700001)            # 出発の時刻
arr = tr + (R0 - pos(tr)) / cc               # 届く時刻
tt = np.linspace(-2, 20, 220001)
tret = np.interp(tt, arr, tr)
Rr, be = R0 - pos(tret), vel(tret) / cc
Eret = (1 + be) / ((1 - be) * Rr**2)         # 直線の上のリエナール-ヴィーヒェルトの電場
phiL, AL = 1 / (Rr * (1 - be)), be / (Rr * (1 - be)) / cc
Eins = 1 / (R0 - pos(tt))**2                 # クーロンゲージの φ の傾きからの分
AC = -np.concatenate([[0], np.cumsum((Eret - Eins)[1:] + (Eret - Eins)[:-1]) * (tt[1] - tt[0]) / 2])
E0 = 1 / R0**2


def span(v, base, tol):
    w = np.where(abs(v - base) > tol)[0]
    return tt[w[0]], tt[w[-1]]


def changing(v, tol):
    w = np.where(abs(np.gradient(v, tt)) > tol)[0]
    return tt[w[0]], tt[w[-1]]


sE = changing(Eret, 1e-4 * E0)
check(f"図5.2 電場が変わるのは {sE[0]:.2f}〜{sE[1]:.2f} ns（図では 10〜12）", abs(sE[0] - 10) < 0.2 and abs(sE[1] - 12) < 0.35)
sC = changing(1 / (R0 - pos(tt)), 1e-4 / R0)
check(f"図5.2 クーロンゲージの φ が変わるのは {sC[0]:.2f}〜{sC[1]:.2f} ns（図では 0〜2）", abs(sC[0]) < 0.2 and abs(sC[1] - 2) < 0.2)
sL = changing(phiL, 1e-4 / R0)
sLA = changing(AL, 1e-4 / R0 / cc)
check(f"図5.2 ローレンツゲージの φ・A が変わるのは {sL[0]:.2f}〜{sL[1]:.2f} ns（図では 10〜12）", all(abs(q[0] - 10) < 0.2 and abs(q[1] - 12) < 0.35 for q in (sL, sLA)))
sA = changing(AC, 1e-4 * E0)
check(f"図5.2 クーロンゲージの A が変わるのは {sA[0]:.2f}〜{sA[1]:.2f} ns（図では 0〜12。途中も変わり続ける）",
      abs(sA[0]) < 0.6 and abs(sA[1] - 12) < 0.35 and (abs(np.gradient(AC, tt))[(tt > 2.1) & (tt < 9.9)] > 1e-4 * E0).all())
check("図5.2 クーロンゲージの A は、変化が通りすぎると0に戻る（はじめと同じ）", abs(AC[-1]) < 1e-3 * abs(AC).max())
check("第5章光が届くまで、φ の分と A の分が打ち消し合って電場は変わらない", abs(Eret[(tt > 0) & (tt < 9.9)] - E0).max() < 1e-9)
check("図5.2 の帯の並び（0〜T、0〜T、0〜D+T、D〜D+T、D〜D+T）", re.findall(r"\], (\S+), (\S+(?: \+ T)?), c\.", FIGS) == [("0", "T"), ("0", "T"), ("0", "D + T"), ("D", "D + T"), ("D", "D + T")])

# ── 本文の数が残っているか（書きかえたときに気づくため） ─────────
for stem, items in {
    "ch1": ["0.50 A", "半径 10 cm", "毎秒 3 m³", "6000 m²", "0.5 mm", "0.010 m²", "5.6 cm", "$5.6 times 10^5$", "$5.6 times 10^12$", "50 A", "$4.6 times 10^(-17)$"],
    "ch2": ["$1.11 times 10^(-17)$", "$9.0 times 10^16$", "30万 km"],
    "ch3": ["1.5$~J", "0.025 mm", "300 V/m", "$4.0 times 10^(-3)$", "$9.5 times 10^5$", "$1.6 times 10^(-6)$", "1.5 W"],
    "ch4": ["0.90 N", "$1.0 times 10^(-11)$", "$5.0 times 10^(-6)$", "$1.0 times 10^(-4)$", "$5.0 times 10^(-10)$", "$5.0 times 10^(-8)$~m/s", "4 mm", "$1.7 times 10^(-17)$"],
    "ch5": ["3.0 V/m", "$chi = -3.0 x t$", "$1.0 times 10^(-8)$~s", "3.0 m"],
}.items():
    miss = [q for q in items if q not in TXT[stem]]
    check(f"{stem}：確かめた数が本文にある {miss or ''}", not miss)

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
