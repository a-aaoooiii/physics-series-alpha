#!/usr/bin/env python3
"""問題集 第14巻「解析力学Ⅲ」基本1〜9 の検算（甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と、
運動を小さな時間の刻みで追う計算・数値積分（数値）で確かめる。書式は本編の check_v01.py と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p14/checks/check_p14_kihon.py"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq
from scipy.special import ellipe, ellipk

pi = math.pi
ok_all = True


def check(name, *conds):
    global ok_all
    good = all(bool(c) for c in conds)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


def near(a, b, rel=1e-6):
    return abs(float(a) - float(b)) <= rel * max(1e-300, abs(float(b)))


def shown(exact, text):
    """≈ の右に書いた値 text が、丸める前の値 exact を同じけた数で四捨五入したものか"""
    t = Decimal(text)
    q_ = Decimal(1).scaleb(t.as_tuple().exponent)
    return Decimal(repr(round(float(exact), 12))).quantize(q_, rounding=ROUND_HALF_UP) == t


def pb(f, g, qs, ps):
    """ポアソン括弧（本編と同じ符号）"""
    return sum(sp.diff(f, a) * sp.diff(g, b) - sp.diff(f, b) * sp.diff(g, a) for a, b in zip(qs, ps))


m, w, g, t, E, R, c, lam, Om, V = sp.symbols("m omega g t E R c lambda Omega V", positive=True)
q, p, x, v, Q, P = sp.symbols("q p x v Q P", real=True)
a, b = sp.symbols("a b", real=True)


def legendre(f, var, pp):
    """f(var) のルジャンドル変換を、p = f' を解いて作る"""
    s = [r for r in sp.solve(sp.Eq(sp.diff(f, var), pp), var) if r.is_real is not False]
    return sp.expand(sp.simplify(pp * s[0] - f.subs(var, s[0]))), s[0]


# ── 基本1　グラフをずらすと、接線の切片はどう動くか ───────────
f0, f1 = x**2 / 2, (x - 2) ** 2 / 2 + 1
g0, x0 = legendre(f0, x, p)
g1, x1 = legendre(f1, x, p)
check("基本1(1) g = p²/2、g1 = p²/2 + 2p − 1（x = p、x = p + 2）", zero(g0 - p**2 / 2), zero(g1 - (p**2 / 2 + 2 * p - 1)), x0 == p, zero(x1 - p - 2))
check("基本1(1) f1 の値は p²/2 + 1", zero(f1.subs(x, p + 2) - (p**2 / 2 + 1)))
half = sp.Rational(1, 2)
for nm, f_, xs, ys, cut, gg in (("f", f0, 1, half, -half, g0), ("f1", f1, 3, 3 * half, -3 * half, g1)):
    tan = f_.subs(x, xs) + sp.diff(f_, x).subs(x, xs) * (x - xs)
    check(f"基本1(2) {nm} の傾き1の接点 ({xs}, {ys})、接線 y = x {cut}、切片 = −g(1)",
          sp.diff(f_, x).subs(x, xs) == 1, f_.subs(x, xs) == ys, zero(tan - (x + cut)), tan.subs(x, 0) == cut == -gg.subs(p, 1))
for nm, F in (("x²/2", x**2 / 2), ("eˣ", sp.exp(x)), ("3x² + x", 3 * x**2 + x)):
    G, _ = legendre(F, x, p)
    pv = sp.Rational(7, 5)
    Fs = F.subs(x, x - a) + b
    xs = sp.solve(sp.Eq(sp.diff(Fs, x), pv), x)[0]
    check(f"基本1(3) f(x − a) + b の変換は g(p) + ap − b（f = {nm}、p = 7/5）", zero(sp.simplify(pv * xs - Fs.subs(x, xs) - (G.subs(p, pv) + a * pv - b))))
    check(f"基本1(3) 接点の高さは b だけ変わり、a によらない（f = {nm}）", zero(sp.simplify(Fs.subs(x, xs) - F.subs(x, xs - a) - b)), zero(sp.diff(sp.simplify(Fs.subs(x, xs)), a)))
check("基本1 確かめ p = −2：f1 の接点 (0, 3)、−g1(−2) = 3", x1.subs(p, -2) == 0, f1.subs(x, 0) == 3, -g1.subs(p, -2) == 3)
check("基本1 確かめ g1' = p + 2", zero(sp.diff(g1, p) - x1))
check("基本1 誤り g(p − 2) + 1 は p = 1 で 3/2（同じ）、p = 2 で 1（正しくは 5）", g0.subs(p, -1) + 1 == 3 * half == g1.subs(p, 1), g0.subs(p, 0) + 1 == 1, g1.subs(p, 2) == 5)
check("基本1 誤り b を足すと g1(1) = 7/2", half + 2 + 1 == 7 * half)
cc = sp.symbols("c_0", positive=True)
Fe = sp.exp(x / cc)
xe = sp.solve(sp.Eq(sp.diff(Fe, x), sp.Rational(7, 5)), x)[0]
Ge = lambda s: s * sp.log(s) - s
check("基本1 もう一歩 f(x/c) の変換は g(cp)（f = eˣ）", zero(sp.simplify(sp.expand_log(sp.Rational(7, 5) * xe - Fe.subs(x, xe) - Ge(cc * sp.Rational(7, 5)), force=True))))

# ── 基本2　くぼんだ針金のビーズ ─────────────────────────
zf = x**2 / (2 * R)
zd = sp.diff(zf, x) * v
Lb = sp.expand(m / 2 * (v**2 + zd**2) - m * g * zf)
check("基本2 問題文 ż = xẋ/R、L = (1/2)m(1 + x²/R²)ẋ² − mgx²/(2R)", zero(zd - x * v / R), zero(Lb - (m / 2 * (1 + x**2 / R**2) * v**2 - m * g * x**2 / (2 * R))))
M = m * (1 + x**2 / R**2)
pv = sp.diff(Lb, v)
vs = sp.solve(sp.Eq(p, pv), v)[0]
Hb = sp.simplify(p * vs - Lb.subs(v, vs))
check("基本2(1) p = m(1 + x²/R²)ẋ、H = p²/(2M) + mgx²/(2R)", zero(pv - M * v), zero(Hb - (p**2 / (2 * M) + m * g * x**2 / (2 * R))))
pd = -sp.diff(Hb, x)
check("基本2(2) ṗ = p²x/(mR²(1 + x²/R²)²) − mgx/R", zero(pd - (p**2 * x / (m * R**2 * (1 + x**2 / R**2) ** 2) - m * g * x / R)))
check("基本2(2) ṗ は ∂L/∂x = mxẋ²/R² − mgx/R と同じ値", zero(pd.subs(p, pv) - sp.diff(Lb, x)), zero(sp.diff(Lb, x) - (m * x * v**2 / R**2 - m * g * x / R)), zero(sp.diff(M, x) - 2 * m * x / R**2))
Hv = m / 2 * (1 + x**2 / R**2) * v**2 + m * g * x**2 / (2 * R)
check("基本2(3) ẋ を止めると −mxẋ²/R² − mgx/R（1つめの項だけ符号が逆）", zero(-sp.diff(Hv, x) + m * x * v**2 / R**2 + m * g * x / R), zero(Hv - Hb.subs(p, pv)))
Tp, Tv = p**2 / (2 * M), M * v**2 / 2
num = {m: 0.5, R: 0.8, x: 0.3}
check("基本2(3) x が離れると、T は ẋ を止めると増え、p を止めると減る", sp.diff(Tv, x).subs({**num, v: 1.0}) > 0, sp.diff(Tp, x).subs({**num, p: 1.0}) < 0)
mb, Rb, gb, hb = 0.50, 0.80, 9.8, 0.10
xe_, pe_ = math.sqrt(2 * Rb * hb), mb * math.sqrt(2 * gb * hb)
check("基本2(4) x = ±0.40 m、p = ±0.70 kg·m/s", near(xe_, 0.40), near(pe_, 0.70), near(math.sqrt(2 * gb * hb), 1.4), near(xe_**2 / (2 * Rb), hb))


def bead(h, tmax):
    Mx = lambda s: mb * (1 + s * s / Rb**2)
    rhs = lambda s, y: [y[1] / Mx(y[0]), y[1] ** 2 * y[0] / (mb * Rb**2 * (1 + y[0] ** 2 / Rb**2) ** 2) - mb * gb * y[0] / Rb]
    return solve_ivp(rhs, (0, tmax), [math.sqrt(2 * Rb * h), 0.0], method="DOP853", rtol=1e-11, atol=1e-13, t_eval=np.linspace(0, tmax, 40001))


s_ = bead(0.10, 4.0)
check("基本2(4) 数値で追うと |x| の最大 0.40、|p| の最大 0.70（最下点で）", near(np.abs(s_.y[0]).max(), 0.40, 1e-5), near(np.abs(s_.y[1]).max(), 0.70, 1e-5), abs(s_.y[0][np.abs(s_.y[1]).argmax()]) < 1e-3)
check("基本2 確かめ 小さな振れの角振動数 √(g/R) = 3.5 rad/s", near(math.sqrt(gb / Rb), 3.5), zero(sp.series(Hb, x, 0, 3).removeO().subs(p, 0) - m * g * x**2 / (2 * R)))
sm = bead(1e-6, 4.0)
cr = [i for i in range(1, len(sm.t)) if sm.y[0][i - 1] > 0 >= sm.y[0][i]]
check("基本2 確かめ 数値で追った小さな振れの周期も 2π/3.5", near(sm.t[cr[1]] - sm.t[cr[0]], 2 * pi / 3.5, 1e-3))
pn = 0.50 * 2 * 1.0
check("基本2 確かめ x = R、ẋ = 1.0：p = 1.0、1つめの項は 0.625 N（p の式も ẋ の式も）", near(pn, 1.0), near(pn**2 * 0.8 / (0.5 * 0.64 * 4), 0.625), near(0.5 * 0.8 * 1.0 / 0.64, 0.625))
check("基本2 誤り p = mẋ とすると x = R で運動エネルギーは半分（正しくは mẋ²）", zero(Tv.subs(x, R) - m * v**2), zero((m * v) ** 2 / (2 * m) * 2 - m * v**2))
check("基本2 誤り p = mẋ でも (4) は ±0.40、±0.70 のまま", near(math.sqrt(2 * Rb * hb), 0.40), near(math.sqrt(2 * mb * mb * gb * hb), 0.70))
s2, s3 = bead(0.38, 4.0), bead(0.60, 4.0)
check("基本2 もう一歩 h > R/2 = 0.40 m なら |p| の最大は最下点ではない（0.38 m では最下点、0.60 m では離れる）",
      abs(s2.y[0][np.abs(s2.y[1]).argmax()]) < 1e-2, abs(s3.y[0][np.abs(s3.y[1]).argmax()]) > 0.1)
h_ = sp.symbols("h", positive=True)
check("基本2 もう一歩 最下点の近くの ṗ の係数 p²/(mR²) − mg/R は、p² = 2m²gh で (mg/R)(2h/R − 1)", zero(sp.diff(pd, x).subs(x, 0) - (p**2 / (m * R**2) - m * g / R)), zero((2 * m**2 * g * h_) / (m * R**2) - m * g / R - m * g / R * (2 * h_ / R - 1)))
check("基本2 もう一歩 |p| の最大は x² = R(h − R/2)（h = 0.60 m で 0.40 m）、折り返し点で0", abs(abs(s3.y[0][np.abs(s3.y[1]).argmax()]) - math.sqrt(0.8 * (0.60 - 0.40))) < 2e-3, zero(sp.diff(2 * M * (m * g * h_ - m * g * x**2 / (2 * R)), x).subs(x, sp.sqrt(R * (h_ - R / 2)))), zero((2 * M * (m * g * h_ - m * g * x**2 / (2 * R))).subs(x, sp.sqrt(2 * R * h_))))
i0 = np.where((s3.y[0] < 0) & (s3.t < 1.0))[0]
xd = np.abs(s3.y[1] / (mb * (1 + s3.y[0] ** 2 / Rb**2)))
check("基本2 もう一歩 最下点を過ぎると |ẋ| は減り、|p| は増える（h = 0.60 m）", xd[i0[200]] < xd[i0[0]], abs(s3.y[1][i0[200]]) > abs(s3.y[1][i0[0]]))

# ── 基本3　ポテンシャルの図から、相空間の図を描く ───────────────
U3 = lambda s: (s * s - 1) ** 2 + 0.3 * s
cr3 = sorted(np.roots([4, 0, -4, 0.3]).real)
qa, qb, qc = cr3
check("基本3 図 谷底 qA = −1.03558、山 qB = 0.07543、谷底 qC = 0.96015", near(qa, -1.03558, 1e-5), near(qb, 0.07543, 1e-4), near(qc, 0.96015, 1e-5))
check("基本3 図 左の谷のほうが深く、E1 = 0 は右の谷底より低く、E2 = 0.6 は谷底と山のあいだ、E4 = 1.6 は山より高い", U3(qa) < 0 < U3(qc) < 0.6 < U3(qb) < 1.6)
turn = {0.0: (-1.27189, -0.72951), 0.6: (-1.41871, -0.39119, 0.59159, 1.21830), U3(qb): (-1.48561, 0.07543, 1.33476), 1.6: (-1.56148, 1.44236)}
check("基本3 図 軌道の端（折り返し点）は E = U の点", all(abs(U3(s) - e) < 2e-4 for e, ss in turn.items() for s in ss))


def bands(e):
    s = np.linspace(-2.2, 2.2, 400001)
    ins = U3(s) < e
    st = np.where(ins[1:] & ~ins[:-1])[0]
    en = np.where(~ins[1:] & ins[:-1])[0]
    return [(s[i], s[j]) for i, j in zip(st, en)]


enc = lambda lo, hi: "".join(n for n, s in zip("ABC", cr3) if lo < s < hi)
check("基本3(1) E1 → 1つ（A）、E2 → 2つ（A と C）、E4 → 1つ（ABC）", [enc(*r) for r in bands(0.0)] == ["A"], [enc(*r) for r in bands(0.6)] == ["A", "C"], [enc(*r) for r in bands(1.6)] == ["ABC"])
gr = np.linspace(-1.56, 1.44, 60001)
pm = lambda e, s: np.sqrt(np.maximum(0, 2 * (e - U3(s))))
check("基本3(2) |p| が最大なのは qA（左を通る軌道）、右だけの軌道では qC", all(abs(gr[gr < qb][pm(e, gr[gr < qb]).argmax()] - qa) < 1e-3 for e in (0.0, 0.6, U3(qb), 1.6)), abs(gr[pm(1.6, gr).argmax()] - qa) < 1e-3, all(abs(gr[gr > qb][pm(e, gr[gr > qb]).argmax()] - qc) < 1e-3 for e in (0.6, U3(qb))))
check("基本3(2) E4 の軌道は qB でくびれるが p は0にならない", 0 < pm(1.6, qb) < pm(1.6, qc) < pm(1.6, qa))
sol = solve_ivp(lambda s, y: [y[1], -(4 * y[0] ** 3 - 4 * y[0] + 0.3)], (0, 14), [-1.0, pm(U3(qb), -1.0)], method="DOP853", rtol=1e-12, atol=1e-13, t_eval=np.linspace(0, 14, 1401))
gap = qb - sol.y[0]
check("基本3(3) E3 で左の谷から頂上へ向かうと、残りの距離は減り続けるが0にならない（1〜7 の時刻）", np.all(np.diff(gap[100:700]) < 0), gap[699] > 0, gap[699] < 1e-3)
check("基本3 確かめ 同じ q では E が大きいほど |p| が大きい（軌道は交わらない）", np.all(pm(1.6, gr) >= pm(U3(qb), gr)), np.all(pm(U3(qb), gr) >= pm(0.6, gr)), np.all(pm(0.6, gr) >= pm(0.0, gr)))
check("基本3 確かめ E が大きいと、くびれが目立たない（|p|(qB)/|p|(qA) → 1）", pm(100.0, qb) / pm(100.0, qa) > 0.99)
check("基本3 誤り E4 の水平線が U と交わるのは2か所", int(np.sum(np.abs(np.diff(np.sign(U3(np.linspace(-3, 3, 100001)) - 1.6))) > 0)) == 2)
check("基本3 誤り 頂上では力も0", abs(4 * qb**3 - 4 * qb + 0.3) < 1e-9)


def ends(p0):
    s = solve_ivp(lambda u, y: [y[1], -(4 * y[0] ** 3 - 4 * y[0] + 0.3) - 0.03 * y[1]], (0, 400), [-1.0, p0], method="DOP853", rtol=1e-9, atol=1e-11)
    return s.y[0, -1]


e_ = [ends(p0) for p0 in np.arange(1.95, 2.35, 0.05)]
check("基本3 もう一歩 わずかな抵抗があると、出発の違いで左右どちらの谷底へも行く", any(abs(s - qa) < 0.02 for s in e_), any(abs(s - qc) < 0.02 for s in e_), all(min(abs(s - qa), abs(s - qc)) < 0.02 for s in e_))

# ── 基本4　括弧をくり返すと、未来が出てくる ───────────────────
H1 = p**2 / (2 * m) + m * g * q
B = lambda f, H: sp.simplify(pb(f, H, [q], [p]))


def chain(f, H, n):
    out = [f]
    for _ in range(n):
        out.append(B(out[-1], H))
    return out


series = lambda f, H, n: sp.expand(sum(u * t**k / sp.factorial(k) for k, u in enumerate(chain(f, H, n))))
ch = chain(q, H1, 5)
check("基本4(1) {q,H} = p/m、{{q,H},H} = −g、そのあとは0", zero(ch[1] - p / m), zero(ch[2] + g), all(u == 0 for u in ch[3:]))
chp = chain(p, H1, 4)
check("基本4(1) {p,H} = −mg、そのあとは0", zero(chp[1] + m * g), all(u == 0 for u in chp[2:]))
qt, pt = series(q, H1, 5), series(p, H1, 4)
check("基本4(1) q(t) = q + pt/m − gt²/2、p(t) = p − mgt で、正準方程式を満たす", zero(qt - (q + p * t / m - g * t**2 / 2)), zero(pt - (p - m * g * t)), zero(sp.diff(qt, t) - pt / m), zero(sp.diff(pt, t) + m * g))
Uf = sp.Function("U")
HU = p**2 / (2 * m) + Uf(q)
cu = chain(q, HU, 3)
check("基本4(2) {{q,H},H} = −U'/m、3回目は −U''p/m²", zero(cu[2] + sp.diff(Uf(q), q) / m), zero(cu[3] + sp.diff(Uf(q), q, 2) * p / m**2))
kk, F0 = sp.symbols("kk F_0", real=True)
check("基本4(2) 力が一定（U = −F0 q）なら3回目から0、ばね・q³ では0でない", all(u == 0 for u in chain(q, p**2 / (2 * m) - F0 * q, 5)[3:]), chain(q, p**2 / (2 * m) + kk * q**2 / 2, 3)[3] != 0, chain(q, p**2 / (2 * m) + kk * q**3, 3)[3] != 0)
H2 = p**2 / (2 * m) + m * w**2 * q**2 / 2
co = chain(q, H2, 5)
check("基本4(3) {{q,H},H} = −ω²q、並びは q, p/m, −ω²q, −ω²p/m, ω⁴q, ω⁴p/m", all(zero(u - s) for u, s in zip(co, (q, p / m, -(w**2) * q, -(w**2) * p / m, w**4 * q, w**4 * p / m))))
qo = q * sp.cos(w * t) + p / (m * w) * sp.sin(w * t)
check("基本4(3) 級数は q cos ωt + (p/mω) sin ωt（t の9次まで一致）", zero(series(q, H2, 9) - sp.expand(sp.series(qo, t, 0, 10).removeO())))
check("基本4(3) q(t) は運動方程式とはじめの条件を満たす", zero(sp.diff(qo, t, 2) + w**2 * qo), qo.subs(t, 0) == q, zero(sp.diff(qo, t).subs(t, 0) - p / m))
check("基本4 確かめ ω → 0 で q + pt/m", zero(sp.limit(qo, w, 0) - (q + p * t / m)))
check("基本4 確かめ (1) を H に入れると時刻0の値のまま（−pgt + mg²t²/2 と pgt − mg²t²/2）", zero(H1.subs({q: qt, p: pt}, simultaneous=True) - H1), zero((p - m * g * t) ** 2 / (2 * m) - p**2 / (2 * m) - (-p * g * t + m * g**2 * t**2 / 2)), zero(m * g * (qt - q) - (p * g * t - m * g**2 * t**2 / 2)))
rev = [q]
for _ in range(3):
    rev.append(sp.simplify(pb(H1, rev[-1], [q], [p])))
qr = sp.expand(sum(u * t**k / sp.factorial(k) for k, u in enumerate(rev)))
check("基本4 誤り {H,q} から始めると q − pt/m − gt²/2（時間を逆にたどる）", zero(qr - (q - p * t / m - g * t**2 / 2)), zero(qr - qt.subs(t, -t)))
check("基本4 誤り 1/2! を忘れると速度 p/m − 2gt で、p(t)/m = p/m − gt と合わない", zero(sp.diff(q + p * t / m - g * t**2, t) - (p / m - 2 * g * t)), not zero(p / m - 2 * g * t - pt / m))

# ── 基本5　楕円を、面積を変えずに円にする ─────────────────────
check("基本5(1) {cq, p/c} = 1（どんな c でも）", zero(pb(c * q, p / c, [q], [p]) - 1))
HQ = H2.subs({q: Q / c, p: c * P}, simultaneous=True)
check("基本5(1) H = c²P²/(2m) + mω²Q²/(2c²)", zero(HQ - (c**2 * P**2 / (2 * m) + m * w**2 * Q**2 / (2 * c**2))))
cs = sp.solve(sp.Eq(c**2 / (2 * m), m * w**2 / (2 * c**2)), c)
check("基本5(1) 係数が等しいのは c = √(mω) で、H = (ω/2)(P² + Q²)", len(cs) == 1, zero(cs[0] - sp.sqrt(m * w)), zero(HQ.subs(c, sp.sqrt(m * w)) - w / 2 * (P**2 + Q**2)))
Ar = lambda qmax, pf: 2 * quad(lambda u: pf(qmax * math.sin(u)) * qmax * math.cos(u), -pi / 2, pi / 2)[0]
check("基本5(2) 面積（数値積分）：m = 1、ω = 2、E = 1 で、楕円も円も 2πE/ω = π", near(Ar(1 / math.sqrt(2), lambda s: math.sqrt(max(0, 2 * (1 - 2 * s * s)))), pi, 1e-8), near(Ar(1.0, lambda s: math.sqrt(max(0, 1 - s * s))), pi, 1e-8))
check("基本5(2) 楕円の半径 1/√2 ≈ 0.71、√2 ≈ 1.41、円の半径1、c = √2", shown(1 / math.sqrt(2), "0.71"), shown(math.sqrt(2), "1.41"), near(math.sqrt(2 * 1 / (1 * 4)), 1 / math.sqrt(2)), near(math.sqrt(2 * 1 * 1), math.sqrt(2)), near(math.sqrt(2 * 1 / 2), 1))
check("基本5(2) 一般の面積 π√(2E/(mω²))√(2mE) = 2πE/ω = 円の面積", zero(sp.pi * sp.sqrt(2 * E / (m * w**2)) * sp.sqrt(2 * m * E) - 2 * sp.pi * E / w), zero(sp.pi * (2 * E / w) - 2 * sp.pi * E / w))
al = sp.symbols("alpha", real=True)
Q1, P1 = Q * sp.cos(al) + P * sp.sin(al), -Q * sp.sin(al) + P * sp.cos(al)
check("基本5(3) {Q',P'} = 1、Q'² + P'² = Q² + P²", zero(pb(Q1, P1, [Q], [P]) - 1), zero(Q1**2 + P1**2 - Q**2 - P**2))
Qt, Pt = Q1.subs(al, w * t), P1.subs(al, w * t)
check("基本5(3) α = ωt で Q̇ = ωP、Ṗ = −ωQ、t = 0 で (Q, P)", zero(sp.diff(Qt, t) - w * Pt), zero(sp.diff(Pt, t) + w * Qt), Qt.subs(t, 0) == Q, Pt.subs(t, 0) == P)
s5 = solve_ivp(lambda s, y: [y[1] / 1.0, -4.0 * y[0]], (0, 0.37), [0.3, 0.9], rtol=1e-11, atol=1e-13)
c5 = math.sqrt(2.0)
Qn = [c5 * 0.3, 0.9 / c5]
check("基本5(3) もとの (q, p) を数値で追い、(Q, P) に直しても、角 ωt の回転（m = 1、ω = 2、t = 0.37）", near(c5 * s5.y[0, -1], Qn[0] * math.cos(0.74) + Qn[1] * math.sin(0.74), 1e-8), near(s5.y[1, -1] / c5, -Qn[0] * math.sin(0.74) + Qn[1] * math.cos(0.74), 1e-8))
check("基本5 確かめ α = 2π で戻り、α = π/2 で Q' = P、P' = −Q、(0,1) → (1,0)", zero(Q1.subs(al, 2 * sp.pi) - Q), zero(Q1.subs(al, sp.pi / 2) - P), zero(P1.subs(al, sp.pi / 2) + Q))
check("基本5 誤り Q = mωq、P = p：{Q,P} = mω、H = (P² + Q²)/(2m)、1周 2πm = 2π（正しくは 2π/ω = π）", zero(pb(m * w * q, p, [q], [p]) - m * w), zero(H2.subs(q, Q / (m * w)) - (p**2 + Q**2) / (2 * m)), near(2 * pi * 1, 2 * pi), near(2 * pi / 2, pi))
check("基本5 誤り 反時計回りだと P > 0、Q = 0 の少しあとに Q < 0", (Q * sp.cos(al) - P * sp.sin(al)).subs({Q: 0, P: 1, al: 0.1}) < 0, Q1.subs({Q: 0, P: 1, al: 0.1}) > 0)

# ── 基本6　ハミルトニアンのある流れ、ない流れ ───────────────────
fl = {"a": (lam * q, -lam * p), "b": (lam * q, lam * p), "c": (lam * p, lam * q)}
tr = {k: sp.simplify(sp.diff(u, q) + sp.diff(v_, p)) for k, (u, v_) in fl.items()}
check("基本6(1) tr A は 0、2λ、0", tr["a"] == 0, zero(tr["b"] - 2 * lam), tr["c"] == 0)
for k, H in (("a", lam * q * p), ("c", lam / 2 * (p**2 - q**2))):
    check(f"基本6(1) ({k}) の H から流れに戻る", zero(sp.diff(H, p) - fl[k][0]), zero(-sp.diff(H, q) - fl[k][1]))
Am = {"a": [[1, 0], [0, -1]], "b": [[1, 0], [0, 1]], "c": [[0, 1], [1, 0]]}
Mt = {k: sp.simplify((sp.Matrix(A) * sp.log(2)).exp()) for k, A in Am.items()}
mv = lambda k, s: tuple(Mt[k] * sp.Matrix(s))
check("基本6(2) (a) 角は (2,1/2)、(4,1/2)、(2,1)、(4,1)（2≤q≤4、1/2≤p≤1）、面積1", mv("a", (1, 1)) == (2, half), mv("a", (2, 1)) == (4, half), mv("a", (1, 2)) == (2, 1), mv("a", (2, 2)) == (4, 1), Mt["a"].det() == 1)
check("基本6(2) (b) 角は (2,2)、(4,2)、(2,4)、(4,4)、面積4", mv("b", (1, 1)) == (2, 2), mv("b", (2, 1)) == (4, 2), mv("b", (1, 2)) == (2, 4), mv("b", (2, 2)) == (4, 4), Mt["b"].det() == 4)
rng = np.random.default_rng(14)
pts = rng.uniform(1, 2, (2, 200000))
den = {}
for k, (sq, sp_) in (("a", (2, 0.5)), ("b", (2, 2))):
    X, Y = pts[0] * sq, pts[1] * sp_
    cx, cy = 1.5 * sq, 1.5 * sp_
    den[k] = np.mean((abs(X - cx) < 0.2) & (abs(Y - cy) < 0.2)) / 0.16
check("基本6(3) 密度は (a) 1倍、(b) 1/4倍（20万点の抜き取り）", abs(den["a"] - 1) < 0.02, abs(den["b"] - 0.25) < 0.01)
check("基本6 確かめ (2,1) → (4,1/2) で qp = 2 のまま、面積は e^(tr A t) 倍（1、4）", 2 * 1 == 4 * half, 2**0 == 1, 2**2 == 4)
check("基本6 誤り (b) に H = λqp を使うと ṗ = −λp（符号が合わない）", zero(-sp.diff(lam * q * p, q) + lam * p))
e1 = [sp.Rational(5, 4), sp.Rational(3, 4)]
check("基本6 誤り (c) の角は (2,2)、(13/4,11/4)、(11/4,13/4)、面積 25/16 − 9/16 = 1", mv("c", (1, 1)) == (2, 2), mv("c", (2, 1)) == (sp.Rational(13, 4), sp.Rational(11, 4)), mv("c", (1, 2)) == (sp.Rational(11, 4), sp.Rational(13, 4)), sp.simplify(Mt["c"].det()) == 1, e1[0] ** 2 - e1[1] ** 2 == 1, sp.Rational(25, 16) - sp.Rational(9, 16) == 1)
X_, Y_ = (q + p) / sp.sqrt(2), (p - q) / sp.sqrt(2)
Hc = lam / 2 * (p**2 - q**2)
check("基本6 もう一歩 X = (q+p)/√2、Y = (p−q)/√2：{X,Y} = 1、H = λXY、Ẋ = λX、Ẏ = −λY", zero(pb(X_, Y_, [q], [p]) - 1), zero(lam * X_ * Y_ - Hc), zero(pb(X_, Hc, [q], [p]) - lam * X_), zero(pb(Y_, Hc, [q], [p]) + lam * Y_))

# ── 基本7　S が一定の線は、物体の半分の速さで進む ─────────────────
U0, S1, be = sp.symbols("U_0 S_1 beta", real=True)
px, py, X2, Y2 = sp.symbols("p_x p_y x_2 y_2", real=True)
s = sp.symbols("s", real=True)
E7 = m * V**2 / 2
sl = sp.solve(sp.Eq(m * V * s - E * t, S1), s)[0]
check("基本7(1) S = S1 の線は s = (S1 + Et)/(mV)、速さ E/(mV) = V/2", zero(sl - (S1 + E * t) / (m * V)), zero(sp.diff(sl, t).subs(E, E7) - V / 2))
Sxy = px * X2 + py * Y2 - E * t
check("基本7(1) S が一定の線は p に垂直（(−p_y, p_x) の向きに S は変わらない）", zero(-py * sp.diff(Sxy, X2) + px * sp.diff(Sxy, Y2)))
check("基本7(2) 速さ V/2 + U0/(mV)、U0 = mV²/2 で V", zero((E7 + U0) / (m * V) - (V / 2 + U0 / (m * V))), zero(((E7 + U0) / (m * V)).subs(U0, E7) - V))
Sq = sp.sqrt(2 * m * (E - U0)) * q - E * t
check("基本7 S は U0 を足したハミルトン-ヤコビ方程式を満たす", zero(sp.diff(Sq, q) ** 2 / (2 * m) + U0 + sp.diff(Sq, t)))
dS = sp.diff(Sq, E)
dq, Dc = sp.symbols("Delta_p D", positive=True)
Ep = lambda u: u**2 / (2 * m) + U0
SA, SB = m * V * q - Ep(m * V) * t, (m * V + dq) * q - Ep(m * V + dq) * t
vD = sp.simplify(sp.diff(sp.solve(sp.Eq(SB - SA, Dc), q)[0], t))
check("基本7(3) S_A、S_B は U0 を足したハミルトン-ヤコビ方程式を満たす", *[zero(sp.diff(u, q) ** 2 / (2 * m) + U0 + sp.diff(u, t)) for u in (SA, SB)])
check("基本7(3) 差が一定の点の速さは V + Δp/(2m)（A の V と B の V + Δp/m のまん中）で、U0 を含まず、Δp → 0 で V", zero(vD - (V + dq / (2 * m))), zero(vD - (V + (V + dq / m)) / 2), not vD.has(U0), sp.limit(vD, dq, 0) == V)
check("基本7(3) ΔE = pΔp/m + (Δp)²/(2m)", zero(Ep(p + dq) - Ep(p) - (p * dq / m + dq**2 / (2 * m))))
check("基本7 誤り ΔE = (Δp)²/(2m) とすると速さ Δp/(2m) で、Δp → 0 で0", zero(dq**2 / (2 * m) / dq - dq / (2 * m)), sp.limit(dq / (2 * m), dq, 0) == 0)
check("基本7 もう一歩 差 ÷ ΔE → ∂S/∂E = q/V − t で、一定の点は速さ V", zero(sp.limit(sp.simplify((SB - SA) / (Ep(m * V + dq) - Ep(m * V))), dq, 0) - (q / V - t)), zero(sp.simplify(dS.subs(E, E7 + U0)) - (q / V - t)), zero(sp.solve(sp.Eq(q / V - t, be), q)[0] - V * (t + be)))
check("基本7 確かめ U0 = −mV²/2 で線は止まり、もっと小さいと逆向き", zero(((E7 + U0) / (m * V)).subs(U0, -E7)), ((E7 + U0) / (m * V)).subs({U0: -3, m: 1, V: 1}) < 0)
check("基本7 確かめ 物体にそった dS/dt = mV² − E = mV²/2 − U0 = L（U0 = mV²/2 で0）", zero(sp.diff((m * V * s - (E7 + U0) * t).subs(s, V * t), t) - (E7 - U0)), zero((E7 - U0).subs(U0, E7)))
check("基本7 誤り U0 = mV²/2 で √(2mE) は √2 mV", zero(sp.sqrt(2 * m * (2 * E7)) - sp.sqrt(2) * m * V))
check("基本7 もう一歩 E/p は (1)(2) の線の速さ、dE/dp = p/m = V（U0 は消える）", zero(Ep(m * V) / (m * V) - (V / 2 + U0 / (m * V))), zero(sp.diff(p**2 / (2 * m) + U0, p).subs(p, m * V) - V))

# ── 基本8　軌道の面積の表から、周期を読む ─────────────────────
mm, ll = 0.50, 0.20
om0, mgl, top = math.sqrt(9.8 / ll), mm * 9.8 * ll, 2 * mm * 9.8 * ll
J8 = lambda e: 16 * mm * ll**2 * om0 * (ellipe(e / top) - (1 - e / top) * ellipk(e / top))
T8 = lambda e: 4 / om0 * ellipk(e / top)
U8 = lambda s_: mgl * (1 - math.cos(s_ / ll))
qm = lambda e: ll * math.acos(1 - e / mgl)


def Jnum(e):
    qx = qm(e)
    return 2 * quad(lambda u: math.sqrt(max(0, 2 * mm * (e - U8(qx * math.sin(u))))) * qx * math.cos(u), -pi / 2, pi / 2)[0]


Es, Js = (0.4, 0.8, 1.2, 1.6), ("0.369", "0.762", "1.188", "1.670")
check("基本8 表 J = 0.369、0.762、1.188、1.670（振り子の面積の数値積分と、だ円積分の式）", all(shown(Jnum(e), s_) and near(J8(e), Jnum(e), 1e-7) for e, s_ in zip(Es, Js)))
tab = [0.0] + [float(s_) for s_ in Js]
sl8 = [(tab[i + 1] - tab[i]) / 0.4 for i in range(4)]
check("基本8(2) J の差 0.369、0.393、0.426、0.482 → 0.92、0.98、1.07、1.21 s", all(near(tab[i + 1] - tab[i], d) for i, d in enumerate((0.369, 0.393, 0.426, 0.482))), all(shown(u, s_) for u, s_ in zip(sl8, ("0.92", "0.98", "1.07", "1.21"))))
check("基本8(2) 区間のまん中での正しい周期 0.92、0.98、1.06、1.20 s と1%以内", all(shown(T8(0.2 + 0.4 * i), s_) for i, s_ in enumerate(("0.92", "0.98", "1.06", "1.20"))), all(abs(u / T8(0.2 + 0.4 * i) - 1) < 0.01 for i, u in enumerate(sl8)))
check("基本8(2) 誤り 区間の右の端での周期とは1.5%以上ちがう", all(abs(u / T8(0.4 * (i + 1)) - 1) > 0.015 for i, u in enumerate(sl8)))
qq = 0.13
dp = math.sqrt(2 * mm * (0.801 - U8(qq))) - math.sqrt(2 * mm * (0.8 - U8(qq)))
check("基本8(1) 輪の太さ Δp ≈ ΔE/|q̇|、輪の面積 ≈ TΔE（E = 0.8、ΔE = 0.001）", near(dp, 0.001 / (math.sqrt(2 * mm * (0.8 - U8(qq))) / mm), 2e-3), near(Jnum(0.801) - Jnum(0.8), T8(0.8) * 0.001, 1e-3))


def endpart(dE):
    """E = 0.8 の軌道の右の端の外側（内側の軌道がない部分）の面積"""
    q0, q1_ = qm(0.8), qm(0.8 + dE)
    return 2 * quad(lambda s_: math.sqrt(max(0, 2 * mm * (0.8 + dE - U8(s_)))), q0, q1_)[0]


check("基本8(1) 端の部分の面積は ΔE より速く小さくなる（ΔE を 1/100 に→約 1/1000）", abs(endpart(1e-3) / endpart(1e-5) / 1000 - 1) < 0.02)
T0 = sl8[0] - (sl8[1] - sl8[0]) / 2
check("基本8(3) T0 ≈ 0.92 − 0.03 = 0.89 s、2π/T0 は約 7 rad/s", shown(T0, "0.89"), near(0.92 - 0.03, 0.89), shown(2 * pi / 0.89, "7"), shown(2 * pi / T0, "7"), shown(2 * pi, "6.28"))
check("基本8(4) ばねの谷の面積 0.89 × 1.6 ≈ 1.42 < 1.670", shown(0.89 * 1.6, "1.42"), 0.89 * 1.6 < 1.670)
kspr = mm * (2 * pi / T8(1e-9)) ** 2
wid = lambda u: 2 * qm(u)
check("基本8(4) もとの谷の幅は、どの高さでもばねの谷より広い（底の近くは同じ）", all(wid(u) > 2 * math.sqrt(2 * u / kspr) for u in np.linspace(0.05, 1.6, 40)), near(wid(1e-6), 2 * math.sqrt(2e-6 / kspr), 1e-5))
pc = 0.6
check("基本8(4) 軌道を p = 0.6 で切った長さは、高さ E − p²/(2m) での谷の幅", near(2 * brentq(lambda s_: 2 * mm * (1.6 - U8(s_)) - pc**2, 0, qm(1.6)), wid(1.6 - pc**2 / (2 * mm)), 1e-9))
check("基本8 確かめ J は E が2倍・4倍で 2.07倍・4.53倍", shown(0.762 / 0.369, "2.07"), shown(1.670 / 0.369, "4.53"))
check("基本8 確かめ √(9.8/0.20) = 7.0 rad/s、周期 0.90 s、(3) のずれは約1%", near(om0, 7.0), shown(2 * pi / om0, "0.90"), 0.005 < 1 - 0.89 / (2 * pi / om0) < 0.015)
check("基本8 誤り J/E：1.6 J で 1.04 s、0.4 J では同じ 0.92 s", shown(1.670 / 1.6, "1.04"), shown(0.369 / 0.4, "0.92"))
check("基本8 誤り 右の端とみると T0 ≈ 0.86 s。0.4 J での周期は 0〜0.4 J の平均より長い", shown(sl8[0] - (sl8[1] - sl8[0]), "0.86"), T8(0.4) > J8(0.4) / 0.4)
check("基本8 もう一歩 真上に届くのは 1.96 J で、近づくと周期は限りなく長くなる", near(top, 1.96), T8(1.96 * (1 - 1e-12)) > 4 * T8(1e-9), T8(1.96 * (1 - 1e-12)) > T8(1.96 * (1 - 1e-6)) > T8(1.95))

# ── 基本9　H = ΩL_z という「運動」 ─────────────────────────
xx, yy, zz, p1, p2, p3 = sp.symbols("x y z p_1 p_2 p_3", real=True)
S3 = ([xx, yy, zz], [p1, p2, p3])
Lx, Ly, Lz = yy * p3 - zz * p2, zz * p1 - xx * p3, xx * p2 - yy * p1
H9 = Om * Lz
check("基本9(1) ẋ = −Ωy、ẏ = Ωx、ż = 0", *[zero(sp.diff(H9, a_) - r_) for a_, r_ in ((p1, -Om * yy), (p2, Om * xx), (p3, 0))])
check("基本9(1) ṗx = −Ωp_y、ṗy = Ωp_x、ṗz = 0", *[zero(-sp.diff(H9, a_) - r_) for a_, r_ in ((xx, -Om * p2), (yy, Om * p1), (zz, 0))])
s0, ph = sp.symbols("s_0 phi_0", real=True)
xc, yc = s0 * sp.cos(Om * t + ph), s0 * sp.sin(Om * t + ph)
check("基本9(1) x = s cos(Ωt + φ0)、y = s sin(Ωt + φ0) は正準方程式を満たす", zero(sp.diff(xc, t) + Om * yc), zero(sp.diff(yc, t) - Om * xc))
check("基本9(2) {Lx,Ly} = Lz、{Ly,Lz} = Lx、{Lz,Lx} = Ly", zero(pb(Lx, Ly, *S3) - Lz), zero(pb(Ly, Lz, *S3) - Lx), zero(pb(Lz, Lx, *S3) - Ly))
dL = [pb(u, H9, *S3) for u in (Lx, Ly, Lz)]
check("基本9(2) L̇x = −ΩLy、L̇y = ΩLx、L̇z = 0、|L|² は一定", zero(dL[0] + Om * Ly), zero(dL[1] - Om * Lx), zero(dL[2]), zero(pb(Lx**2 + Ly**2 + Lz**2, H9, *S3)))
r0, pp0 = np.array([0.7, -0.4, 0.5]), np.array([0.2, 0.9, -0.3])
rhs9 = lambda u, y: [-1.3 * y[1], 1.3 * y[0], 0, -1.3 * y[4], 1.3 * y[3], 0]
s9 = solve_ivp(rhs9, (0, 2.0), [*r0, *pp0], rtol=1e-11, atol=1e-13).y[:, -1]
ang = 2.6
Rz = np.array([[math.cos(ang), -math.sin(ang), 0], [math.sin(ang), math.cos(ang), 0], [0, 0, 1]])
check("基本9(3) 数値で追うと、r・p・L がどれも z 軸のまわりに角 Ωt 回る（Ω = 1.3、t = 2）", np.allclose(s9[:3], Rz @ r0, atol=1e-8), np.allclose(s9[3:], Rz @ pp0, atol=1e-8), np.allclose(np.cross(s9[:3], s9[3:]), Rz @ np.cross(r0, pp0), atol=1e-8))
R90 = np.array([[0, -1, 0], [1, 0, 0], [0, 0, 1]])
check("基本9 確かめ r = (1,0,0)、p = (0,0,1)：L = (0,−1,0) → (1,0,0)", np.array_equal(np.cross([1, 0, 0], [0, 0, 1]), [0, -1, 0]), np.array_equal(R90 @ [1, 0, 0], [0, 1, 0]), np.array_equal(np.cross([0, 1, 0], [0, 0, 1]), [1, 0, 0]), np.array_equal(R90 @ [0, -1, 0], [1, 0, 0]))
lx, ly = sp.symbols("l_x l_y", real=True)
check("基本9 誤り L̇x = +ΩLy だと |L|² の時間微分は 4ΩLxLy", zero(2 * lx * Om * ly + 2 * ly * Om * lx - 4 * Om * lx * ly))
check("基本9 もう一歩 −ΩL_z では逆向きに回る（{x, −ΩL_z} = Ωy）", zero(pb(xx, -Om * Lz, *S3) - Om * yy), zero(pb(yy, -Om * Lz, *S3) + Om * xx))

sys.exit(0 if ok_all else 1)
