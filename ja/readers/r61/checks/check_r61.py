#!/usr/bin/env python3
"""読み物 第61巻「非線形力学とカオス」の検算。本文と図に出した式と数を、本文とは独立に確かめる。
図の式は readers/r61/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
画像：bif.png は本編 図5.3 の画像の写し。stdmap_05.png・stdmap_2.png は、本編 図8.2 の画像を上下に半分ずらしたもの
（勢い p = 0 をまん中に置く）。lorenz.json は本編 図7.1(a) の軌道。--make をつけると、この4つを本編から作り直す。
使い方: python3 -B ja/readers/r61/checks/check_r61.py   （各行が OK なら合格）"""
import json
import math
import pathlib
import re
import sys

import numpy as np
import sympy as sp
from PIL import Image
from scipy.integrate import solve_ivp

HERE = pathlib.Path(__file__).resolve().parent.parent
VOL = HERE.parent.parent / "volumes" / "v61"
ng = 0


def check(name, cond):
    global ng
    good = bool(cond)
    ng += not good
    print(("OK  " if good else "NG  ") + name)


def near(a, b, tol=1e-9):
    return bool(np.all(np.abs(np.asarray(a, float) - np.asarray(b, float)) < tol))


def rolled(name):
    im = np.array(Image.open(VOL / name).convert("RGB"))
    return np.roll(im, im.shape[0] // 2, axis=0)


if "--make" in sys.argv:
    (HERE / "bif.png").write_bytes((VOL / "bif.png").read_bytes())
    for n in ("stdmap_05.png", "stdmap_2.png"):
        Image.fromarray(rolled(n)).save(HERE / n, dpi=(430, 430))
    (HERE / "lorenz.json").write_text(json.dumps({"xz": json.loads((VOL / "lorenz.json").read_text())["xz"]}, separators=(",", ":")))

figs = (HERE / "figs.typ").read_text()

# ── はじめに・おわりに ─────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\(.*?\),\s*(\d)\)", figs))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])

# ── 第1章 ─────────────────────────────────────────
x, m, A, t, r = sp.symbols("x mu A t r", real=True)


def per(q):  # 1匹あたりの割合
    return 0.5 * (1 - q / 1000)


def G(q):
    return per(q) * q


check("第1章 1匹あたりの割合：100・500・900・1200 匹で 0.45・0.25・0.05・−0.1", near([per(q) for q in (100, 500, 900, 1200)], [0.45, 0.25, 0.05, -0.1]))
check("第1章・図1.1 ふえる速さ：45・125・45・−120 匹/年", near([G(q) for q in (100, 500, 900, 1200)], [45, 125, 45, -120]))
check("第1章 950 匹で約 24 匹/年、990 匹で約 5 匹/年（ずれ 50・10 の約半分）", near([G(950), G(990)], [23.75, 4.95]) and round(G(950)) == 24 and round(G(990)) == 5)
g = sp.Rational(1, 2) * x * (1 - x / 1000)
check("第1章 固定点 0 と 1000、傾き +0.5 と −0.5", sp.solve(g, x) == [0, 1000] and sp.diff(g, x).subs(x, 0) == sp.Rational(1, 2) and sp.diff(g, x).subs(x, 1000) == -sp.Rational(1, 2))
check("第1章 2年でずれは e^{−1} = 0.37 倍、e^{+1} = 2.7 倍", near(math.exp(-1), 0.37, 0.005) and near(math.exp(1), 2.7, 0.05))
check("第1章 どこから始めても 1000 匹へ（1・100・1200 匹から 60 年）", all(abs(solve_ivp(lambda _, y: [G(y[0])], (0, 60), [s], rtol=1e-9).y[0][-1] - 1000) < 0.1 for s in (1, 100, 1200)))

B = 0.3


def pend(_, y):
    return [y[1], -math.sin(y[0]) - B * y[1]]


def turns(v):
    """長さ 1 m の振り子を真下から v m/s ではじいたとき、落ち着く角（回転の数）"""
    s = solve_ivp(pend, (0, 90), [0, v / math.sqrt(9.8)], rtol=1e-10, atol=1e-12)
    return s.y[0][-1] / (2 * math.pi)


check("図1.2 摩擦のある振り子：8.2 m/s なら元の真下、8.3 m/s なら1回転した先の真下", near(turns(8.2), 0, 1e-3) and near(turns(8.3), 1, 1e-3))
lo, hi = 8.2, 8.3
for _ in range(40):
    mid = (lo + hi) / 2
    lo, hi = (mid, hi) if turns(mid) < 0.5 else (lo, mid)
check(f"図1.2 境目の速さ {lo:.3f} m/s は 8.2 と 8.3 のあいだ", 8.2 < lo < 8.3)
ls = (-B - math.sqrt(B * B + 4)) / 2
sm = solve_ivp(lambda _, y: [-y[1], math.sin(y[0]) + B * y[1]], (0, 30), [math.pi - 1e-5, -1e-5 * ls], rtol=1e-11, atol=1e-13, events=lambda _, y: y[0])
check("図1.2 真上に入る赤い線は、θ = 0 で境目の速さを通る", near(sm.y_events[0][0][1] * math.sqrt(9.8), lo, 1e-3))
lam_t = np.linalg.eigvals(np.array([[0, 1], [1, -B]]))
lam_b = np.linalg.eigvals(np.array([[0, 1], [-1, -B]]))
check("第1章 真上は鞍点（固有値の符号が逆）、真下は渦状点（複素数で実部が負）", lam_t.real.min() < 0 < lam_t.real.max() and abs(lam_b[0].imag) > 0 and lam_b.real.max() < 0)
check("第1章 摩擦がなければ真下は渦心点（実部 0）、わずかな摩擦で渦状点", near(np.linalg.eigvals(np.array([[0, 1], [-1, 0]])).real, 0) and np.linalg.eigvals(np.array([[0, 1], [-1, -0.01]])).real.max() < 0)
det = {"鞍点": [[1, 0], [0, -1]], "結節点": [[-1, 0], [0, -2]], "渦状点": [[-0.2, -1], [1, -0.2]], "渦心点": [[0, 1], [-2, 0]]}


def kind(M):
    M = np.array(M, float)
    T, Dd = np.trace(M), np.linalg.det(M)
    return "鞍点" if Dd < 0 else "渦心点" if T == 0 else "渦状点" if Dd > T * T / 4 else "結節点"


check("図1.3 4つの絵の式が、それぞれの型になる", all(kind(M) == k for k, M in det.items()))

# ── 第2章 ─────────────────────────────────────────
s2 = sp.integrate(sp.sin(t) ** 2, (t, 0, 2 * sp.pi)) / (2 * sp.pi)
s4 = sp.integrate(sp.cos(t) ** 2 * sp.sin(t) ** 2, (t, 0, 2 * sp.pi)) / (2 * sp.pi)
check("第2章 1周の平均：もらう分 A²/2、失う分 A⁴/8", s2 == sp.Rational(1, 2) and s4 == sp.Rational(1, 8))
net = A**2 / 2 - A**4 / 8
check("第2章 式の組み立て A²/2 − A⁴/8 = (A²/2)(1 − A²/4)、正の解は A = 2 だけ", sp.expand(net - A**2 / 2 * (1 - A**2 / 4)) == 0 and [q for q in sp.solve(net, A) if q > 0] == [2])
check("第2章 A = 1：0.5 と 0.125、A = 3：4.5 と 10.1（10.125）、A = 2：どちらも 2", near([1 / 2, 1 / 8, 9 / 2, 81 / 8, 4 / 2, 16 / 8], [0.5, 0.125, 4.5, 10.125, 2, 2]))


def vdp(mu, x0, T):
    return solve_ivp(lambda _, y: [y[1], mu * (1 - y[0] ** 2) * y[1] - y[0]], (0, T), [x0, 0], rtol=1e-10, atol=1e-12, dense_output=True, events=lambda _, y: y[1])


s = vdp(0.3, 0.5, 40)
pk = [y[0] for y in s.y_events[0] if y[0] > 0][1:]
check(f"第2章・図2.1 μ = 0.3、0.5 から：1周ごとの振れ {pk[0]:.2f}、{pk[1]:.2f}、{pk[2]:.2f}（本文 1.1、1.7、1.9）", near(pk[:3], [1.1, 1.7, 1.94], 0.02))
s = vdp(0.3, 3.5, 80)
tt = np.linspace(70, 80, 4001)
check(f"図2.1 μ = 0.3 の輪の幅 {s.sol(tt)[0].max():.3f}（ほぼ 2。描きはじめは 2.0009）", near(s.sol(tt)[0].max(), 2.0009, 1e-3))
T1 = [q for q, y in zip(vdp(0.3, 2.0009, 10).t_events[0], vdp(0.3, 2.0009, 10).y_events[0]) if y[0] > 0 and q > 1][0]
check(f"図2.1 1周の時間 {T1:.3f} は、描いた長さ 127 × 0.05 = 6.35 の中", 6.25 < T1 <= 6.35)
sb = vdp(6.0, 0.5, 200)
check("第2章 μ が大きくても、輪は1本（μ = 6：0.5 と 3.5 から始めて、同じ振れに落ち着く）", near(sb.sol(np.linspace(170, 200, 9001))[0].max(), vdp(6.0, 3.5, 200).sol(np.linspace(170, 200, 9001))[0].max(), 1e-3))
check("図2.2 もうけは A < 2 で正、A > 2 で負", all(net.subs(A, q) > 0 for q in (0.3, 1, 1.9)) and all(net.subs(A, q) < 0 for q in (2.1, 2.62)))

# ── 第3章 ─────────────────────────────────────────
f3 = m * x - x**3
check("第3章 μ = 0.04：x = 0.1・0.2・0.3 で 0.003・0・−0.015", near([float(f3.subs({m: 0.04, x: q})) for q in (0.1, 0.2, 0.3)], [0.003, 0, -0.015], 1e-12))
check("第3章 0.012 − 0.027 と 0.008 − 0.008", near([0.04 * 0.3, 0.3**3, 0.04 * 0.2, 0.2**3], [0.012, 0.027, 0.008, 0.008]))
check("第3章・図3.1 ±√μ：0.0001・0.01・0.04・0.25 で 0.01・0.1・0.2・0.5", near(np.sqrt([1e-4, 0.01, 0.04, 0.25]), [0.01, 0.1, 0.2, 0.5]))
check("第3章 安定性：x = 0 の傾き μ、x = ±√μ の傾き −2μ", sp.diff(f3, x).subs(x, 0) == m and sp.simplify(sp.diff(f3, x).subs(x, sp.sqrt(m)) + 2 * m).subs(m, sp.Rational(1, 25)) == 0)
g5 = lambda a, mu: mu * a + a**3 - a**5  # noqa: E731


def settle(mu, a):
    return solve_ivp(lambda _, y: [g5(y[0], mu)], (0, 4000), [a], rtol=1e-9, atol=1e-12, method="LSODA").y[0][-1]


a, up, down = 1e-3, {}, {}
for mu in (-0.4, -0.3, -0.2, -0.1, -0.02, 0.02, 0.1):
    a = max(settle(mu, max(a, 1e-3)), 0)
    up[mu] = a
for mu in (0.1, 0.02, -0.02, -0.1, -0.2, -0.24, -0.26, -0.3):
    a = max(settle(mu, max(a, 1e-3)), 0)
    down[mu] = a
check(f"第3章・図3.3 上げるとき：μ = −0.02 では 0、0.02 で {up[0.02]:.2f}（ほぼ 1）", up[-0.02] < 1e-3 and near(up[0.02], 1, 0.02))
check(f"第3章・図3.3 下げるとき：μ = −0.24 で {down[-0.24]:.2f} が残り、−0.26 で 0", down[-0.24] > 0.7 and down[-0.26] < 0.01)
check("第3章 μ = −1/4 での大きさ 1/√2 = 0.71、μ = 0 で 1", near(math.sqrt(0.5), 0.71, 0.003) and near(math.sqrt((1 + math.sqrt(1)) / 2), 1))

# ── 第4章 ─────────────────────────────────────────


def seq(rr, x0, n):
    out = [x0]
    for _ in range(n):
        out.append(rr * out[-1] * (1 - out[-1]))
    return out


check("第4章・図4.2 r = 2.5：0.2 → 0.4 → 0.6 → 0.6", near(seq(2.5, 0.2, 3), [0.2, 0.4, 0.6, 0.6]))
q = seq(2.5, 0.61, 3)
check("第4章 0.61 → 0.595 → 0.603 → 0.599（ずれ +0.01、−0.005、+0.003、−0.001）", near(q[1:], [0.595, 0.603, 0.599], 6e-4) and near([v - 0.6 for v in q], [0.01, -0.005, 0.003, -0.001], 6e-4))
fr = r * x * (1 - x)
check("第4章 固定点 1 − 1/r での倍率は 2 − r（r = 2.5 で −0.5、3 で −1、3.2 で −1.2）", sp.simplify(sp.diff(fr, x).subs(x, 1 - 1 / r) - (2 - r)) == 0)
check("第4章・図4.2 r = 3.2：0.2 の次は 0.512、0.799、0.513、0.799", near(seq(3.2, 0.2, 4)[1:], [0.512, 0.799, 0.513, 0.799], 6e-4))
o = seq(3.5, 0.2, 2000)[-8:]
k = min(range(4), key=lambda i: abs(o[i] - 0.501))
check("第4章 r = 3.5：0.501 → 0.875 → 0.383 → 0.827 の順", near(o[k:k + 4], [0.501, 0.875, 0.383, 0.827], 6e-4))
p1, p2 = [((rv + 1) + sg * math.sqrt((rv + 1) * (rv - 3))) / (2 * rv) for rv in (3.2,) for sg in (1, -1)]
two = lambda rv: -rv * rv + 2 * rv + 4  # noqa: E731
check("第4章 2年分の倍率：r = 3.2 で 0.16、3.4 で −0.76、3.5 で −1.25", near([two(3.2), two(3.4), two(3.5)], [0.16, -0.76, -1.25]) and near(3.2 * (1 - 2 * p1) * 3.2 * (1 - 2 * p2), 0.16))


def period(rv, tol=1e-7):
    x_ = 0.3
    for _ in range(400000):
        x_ = rv * x_ * (1 - x_)
    y = x_
    for n in range(1, 65):
        y = rv * y * (1 - y)
        if abs(y - x_) < tol:
            return n
    return 0


R = [3.0, 3.449490, 3.544090, 3.564407]
check("第4章・図4.3 分かれる r：3、3.449、3.544、3.564 の両側で、くり返しの長さが 1・2・4・8・16", [period(v) for v in (2.99, 3.01, 3.448, 3.451, 3.5435, 3.5447, 3.5641, 3.5647)] == [1, 2, 2, 4, 4, 8, 8, 16])
d = np.diff(R)
check("第4章・図4.3 間隔 0.449、0.095、0.020、比 4.75、4.66", near(d, [0.449, 0.095, 0.020], 6e-4) and near([d[0] / d[1], d[1] / d[2]], [4.75, 4.66], 6e-3))
check(f"第4章 間隔が 1/4.669 ずつ縮むと、たまり点は {R[3] + d[2] / 3.669:.4f}（約 3.570）", near(R[3] + d[2] / 3.669, 3.570, 5e-4))
check("第4章 r = 4 までなら 0 ≤ x ≤ 1（最大値 r/4）", sp.solve(sp.diff(fr, x), x) == [sp.Rational(1, 2)] and fr.subs({x: sp.Rational(1, 2), r: 4}) == 1)
check("図4.3 右の窓：r = 3.835 で3つの値のくり返し", period(3.835) == 3)
check("本編では：2周期が不安定になる r = 1 + √6 = 3.449", near(1 + math.sqrt(6), 3.44949, 1e-5) and near(two(1 + math.sqrt(6)), -1))

# ── 第5章 ─────────────────────────────────────────
a, b = seq(4, 0.3, 20), seq(4, 0.301, 20)
check("第5章 0.3 → 0.84 → 0.5376 → 0.9943", near(a[:4], [0.3, 0.84, 0.5376, 0.9943], 6e-5))
check("第5章 0.301 → 0.842 → 0.533 → 0.996", near(b[:4], [0.301, 0.842, 0.533, 0.996], 6e-4))
check("第5章 10回目：0.043 と 0.620", near([a[10], b[10]], [0.043, 0.620], 6e-4))
first = lambda u, v: next(i for i in range(len(u)) if abs(u[i] - v[i]) > 0.3)  # noqa: E731
check("第5章 差が 0.3 をこえるのは、0.300 と 0.301 で 10 回目、0.300000 と 0.300001 で 19 回目", first(a, b) == 10 and first(seq(4, 0.3, 40), seq(4, 0.300001, 40)) == 19)
check("第5章 はじめの4回の倍率：1.6、2.7、0.3、4.0", near([abs(4 * (1 - 2 * v)) for v in a[:4]], [1.6, 2.7, 0.3, 4.0], 0.05))
v, tot, av = 0.3, 0.0, 0.0
N = 400000
for _ in range(N):
    tot += math.log(abs(4 * (1 - 2 * v)))
    av += v
    v = 4 * v * (1 - v)
check(f"第5章 r = 4 のリアプノフ指数 {tot / N:.3f} = ln 2 = 0.69、平均 {av / N:.3f} = 0.5", near(tot / N, math.log(2), 5e-3) and near(av / N, 0.5, 5e-3) and near(math.log(2), 0.69, 5e-3))
check("第5章 平均 1/2（密度 1/(π√(x(1 − x)))）", sp.integrate(sp.sin(t) ** 2, (t, 0, sp.pi)) / sp.pi == sp.Rational(1, 2))
check("第5章 r = 2.5 のリアプノフ指数 ln|−0.5| = −0.69", near(math.log(0.5), -0.69, 5e-3))
check("第5章 ln 1000/ln 2 ≈ 10、2^10 = 1024、100万倍なら約 20 回", near(math.log(1000) / math.log(2), 10, 0.05) and 2**10 == 1024 and near(math.log(1e6) / math.log(2), 20, 0.1))
dl = [math.log10(abs(p - q)) for p, q in zip(a[:16], b[:16])]
check("図5.1 差の対数は枠（−3.3〜0.3）の中", min(dl) > -3.3 and max(dl) < 0.3)

# ── 第6章 ─────────────────────────────────────────
check("第6章 r = 4 の写像：0 から 0.5 は 0 から 1 へふえ、0.5 から 1 は 1 から 0 へ減る", all(np.diff([4 * u * (1 - u) for u in np.linspace(0, 0.5, 50)]) > 0) and all(np.diff([4 * u * (1 - u) for u in np.linspace(0.5, 1, 50)]) < 0) and near([0, 4 * 0.25, 0], [0, 1, 0]))


def fold_state(k):
    layers = [(sp.Rational(1, 2), sp.Integer(1))]
    for _ in range(k):
        layers = [(y / 3, w / 3) for y, w in layers] + [(1 - y / 3, w / 3) for y, w in layers]
    return layers


def fold_pt(p):
    return (2 * p[0], p[1] / 3) if p[0] < 0.5 else (2 - 2 * p[0], 1 - p[1] / 3)


for k in range(1, 4):
    L = fold_state(k)
    check(f"図6.1 {k} 回目：層 {len(L)} 枚、厚さの合計 {sum(w for _, w in L)}（広さは 2/3 の {k} 乗）", len(L) == 2**k and sum(w for _, w in L) == sp.Rational(2, 3) ** k)
pa, pb, ds, inl = (0.30, 0.5), (0.36, 0.5), [], []
for k in range(4):
    ds.append(abs(pa[0] - pb[0]))
    inl.append(near(pa[1], pb[1]) and any(abs(pa[1] - float(y)) <= float(w) / 2 + 1e-12 for y, w in fold_state(k)))
    pa, pb = fold_pt(pa), fold_pt(pb)
check("図6.1 2点のあいだは 0.06、0.12、0.24、0.48（2倍ずつ）で、いつも同じ層の中", near(ds, [0.06, 0.12, 0.24, 0.48]) and all(inl))
cant = [(0.0, 1.0)]
for _ in range(3):
    cant = [z for u, v in cant for z in ((u, u + (v - u) / 3), (v - (v - u) / 3, v))]
lay = sorted((float(y - w / 2), float(y + w / 2)) for y, w in fold_state(3))
check("図6.1 縦の切り口は、カントール集合の3段目と同じ", near(lay, sorted(cant)))
check("第6章 ローレンツ：体積は時間1で e^{−(10 + 1 + 8/3)} ≈ 100万分の1", near(math.exp(-(10 + 1 + 8 / 3)) * 1e6, 1, 0.2))
check("第6章 3^1 = 3、3^2 = 9、ln 2/ln 3 = 0.63、3^0.63 ≈ 2", near(math.log(2) / math.log(3), 0.63, 1e-3) and near(3**0.63, 2, 3e-3))
check("第6章 箱で数えても：3^{−k} の箱で 2^k 個 → ln 2/ln 3", near([math.log(2**k) / math.log(3**k) for k in (1, 5, 20)], math.log(2) / math.log(3)))
check("第6章 ローレンツのアトラクタの次元 2 + 0.91/14.6 = 2.06", near(2 + 0.91 / 14.6, 2.06, 3e-3))
check("図6.1 右の軌道は枠（横 ±20、縦 0〜50）の中で、本編の軌道と同じ", (lambda z: np.abs(z[:, 0]).max() < 20 and 0 < z[:, 1].min() and z[:, 1].max() < 50)(np.array(json.loads((HERE / "lorenz.json").read_text())["xz"])) and json.loads((HERE / "lorenz.json").read_text())["xz"] == json.loads((VOL / "lorenz.json").read_text())["xz"])
check("図4.3 の画像は本編の画像と同じ", (HERE / "bif.png").read_bytes() == (VOL / "bif.png").read_bytes())
bim = np.array(Image.open(HERE / "bif.png").convert("L")).astype(float)
hh, ww = bim.shape


def marks(rv):
    """画像の、r = rv の列で点のある高さ（上の端が 1、下の端が 0）"""
    col = bim[:, int((rv - 2.8) / 1.2 * ww)]
    return [1 - (i + 0.5) / hh for i in np.where(col < 250)[0]]


check("図4.3 の画像の軸：r = 3.2 の点は 0.513 と 0.799 だけ（枠いっぱいに引きのばして置く。切り取らない）", all(min(abs(v - 0.513), abs(v - 0.799)) < 0.004 for v in marks(3.2)) and len(marks(3.2)) >= 2 and 'image("bif.png", width: W * 1cm, height: H * 1cm, fit: "stretch")' in figs)
check("図6.3 の画像は、本編の画像を上下に半分ずらしたもの", all(np.array_equal(np.array(Image.open(HERE / n).convert("RGB")), rolled(n)) for n in ("stdmap_05.png", "stdmap_2.png")))


def kicks(w, th0, n):
    return sum(math.sin(th0 + 2 * math.pi * w * i) for i in range(n))


ths = np.linspace(0, 2 * math.pi, 721)
check("第6章 1コマ1回転：10回分が、そのまま積もる（いちばん速める角で 10）", near(kicks(1, math.pi / 2, 10), 10))
check(f"第6章 1コマ 0.618 回転：10回分の合計は、どの角から始めても {max(abs(kicks(0.618, h, 10)) for h in ths):.2f}（1 より小さい）", max(abs(kicks(0.618, h, 10)) for h in ths) < 1)


K = 1e-4
p, th = math.pi, math.pi / 4          # 1コマに半回転する勢いから始める
left = []
for _ in range(50):
    p0 = p
    for _ in range(2):
        p += K * math.sin(th)
        th += p
    left.append((p - p0) / K**2)
check(f"第6章 1コマ半回転：となりどうしは打ち消し合う（同じ速さなら10回分の合計 0）が、2コマごとに同じ向きの {left[0]:.3f} K² が残り、積もる", max(abs(kicks(0.5, h, 10)) for h in ths) < 1e-9 and near(left, -0.5, 0.02))


def island(q, K, n=4000):
    """1コマの平均の回転が、ちょうど 1/q に固まる勢いの幅（島の高さの半分）"""
    d, best = np.linspace(-1, 1, 801) * (2.5 * math.sqrt(K) if q == 1 else 1.5 * K), 0.0
    for t0 in np.linspace(0, 2 * math.pi / q, 8)[:-1]:
        th, p, w = np.full_like(d, t0), 2 * math.pi / q + d, np.zeros_like(d)
        for _ in range(n):
            p = p + K * np.sin(th)
            th = th + p
            w += p - 2 * math.pi / q
        best = max(best, np.count_nonzero(np.abs(w) < 2 * math.pi / q) * (d[1] - d[0]) / 2)
    return best


wd = [island(q, 0.1) for q in (1, 2, 3)]
check(f"第6章 分母が大きいほど、こわす幅はずっと狭い（K = 0.1 で、1回転 {wd[0]:.3f}、半回転 {wd[1]:.3f}、3分の1回転 {wd[2]:.4f}）", wd[0] > 4 * wd[1] > 16 * wd[2] > 0)


def std_range(K, n=200000):
    """θ = 0 の双曲点のそばから標準写像をくり返したときの、p（まとめない）の動く幅"""
    th = np.linspace(1e-4, 2e-2, 200)
    p = np.zeros_like(th)
    hi_ = 0.0
    for _ in range(n // 100):
        p = p + K * np.sin(th)
        th = (th + p) % (2 * math.pi)
        hi_ = max(hi_, float(np.abs(p).max()))
    return hi_


w05, w2 = std_range(0.5), std_range(2.0)
check(f"第6章・図6.3 K = 0.5 では細いカオスの層の |p| は {w05:.2f} まで（1回転 2π の中）、K = 2 では {w2:.0f} まで広がる", w05 < math.pi and w2 > 4 * math.pi)
check(f"第6章 K = 2 で1回転ぶんの違いも区別して追うと、|勢い| は {w2 / (2 * math.pi):.0f} 回転/コマまで広がり、くり返しをふやすと、もっと広がる", w2 > 2 * std_range(2.0, 10000))
check("第6章 島のまん中（角 180°、勢い 0）は、K = 0.5 でも 2 でも、まわりの点が回る点（|2 − K| < 2）", abs(2 - 0.5) < 2 and abs(2 - 2.0) < 2)

print("検算：すべて OK" if ng == 0 else f"NG が {ng} 件")
sys.exit(1 if ng else 0)
