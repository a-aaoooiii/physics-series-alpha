#!/usr/bin/env python3
"""読み物 第63巻「実験と誤差、計算物理」の検算。本文の式と数値、たとえの中の数値、図の曲線のもとの式と図に書いた数を、
本文とは独立に SymPy と数値で確かめる。図の式と点の並びは readers/r63/figs.typ から読むか、同じものを書き写している。
使い方: python3 -B ja/readers/r63/checks/check_r63.py   （各行が OK なら合格）"""
import cmath
import math
import pathlib
import re
import sys
from decimal import ROUND_HALF_EVEN, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import solve_ivp

HERE = pathlib.Path(__file__).resolve().parent.parent
FIG = (HERE / "figs.typ").read_text()
TXT = {f.stem: f.read_text() for f in HERE.glob("*.typ")}
pi = math.pi
ng = 0


def check(name, cond):
    global ng
    good = bool(cond)
    ng += not good
    print(("OK  " if good else "NG  ") + name)


def rd(a, b, nd):
    """a を小数第 nd 位まで丸めると b になる"""
    return abs(a - b) <= 0.5 * 10 ** (-nd) + 1e-12


def near(a, b, rel=1e-9):
    return abs(a - b) <= rel * max(abs(b), 1e-300)


def has(stem, *words):
    """本文（または図）に、その数の書き方がある"""
    return all(w in TXT[stem] for w in words)


# ── 見取り図・おわりに ───────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\([^\n]*\),\s*(\d)\)", FIG))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"図0.2 章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])
parts = [int(n) for n in re.findall(r"\((\d+), \[[^\]]*\], c\.\w+\)", FIG.split("#let parts03")[1].split("\n")[0])]
check(f"図0.3 部ごとの巻の数 {parts} は、1〜7、8〜14、15〜24、25〜31、32〜37、38〜45、46〜63 巻で、合わせて63", parts == [7, 7, 10, 7, 6, 8, 18] and sum(parts) == 63)
series = (HERE.parents[2] / "SPEC" / "series.md").read_text()
rows = re.findall(r"^\| (\d+) \| (\d)", series, flags=re.M)
check("図0.3 部ごとの巻の数が SPEC/series.md の一覧と同じ", [sum(1 for v, p in rows if p == str(k)) for k in range(1, 8)] == parts)
h = 10 * 1 - 9.80 * 1 / 2
uh = math.hypot(0.3 * 1, 0.08 / 2)
check("おわりに 10 m/s で投げて 1 s 後の高さ 5.1 m、不確かさ √(0.3² + 0.04²) = 0.3 m（最初の数字が3なので1けた）", near(h, 5.1) and rd(uh, 0.3, 1) and has("outro", "5.1 m", "10.0 plus.minus 0.3", "5.1 plus.minus 0.3"))
check("おわりに 5.2 m は不確かさの 0.3 倍、6.1 m は 3.3 倍のずれ", rd((5.2 - h) / uh, 0.3, 1) and rd((6.1 - h) / uh, 3.3, 1))

# ── 第1章 ───────────────────────────────────────────
t10 = np.array([float(v) for v in re.search(r"#let vals11 = \(([^)]*)\)", FIG)[1].split(",")])
check("第1章 本文の10個の値と図1.1の値が同じ", "、".join(f"{v:.2f}" for v in t10) in TXT["ch1"] and len(t10) == 10)
s, u = t10.std(ddof=1), t10.std(ddof=1) / math.sqrt(10)
check("第1章 平均 2.000 s、s = 0.026 s、u = 0.008 s", near(t10.mean(), 2) and rd(s, 0.026, 3) and rd(u, 0.008, 3) and rd(0.026 / math.sqrt(10), 0.008, 3))
check("図1.1 帯の半分の幅 0.0258 と 0.0082", rd(s, 0.0258, 4) and rd(u, 0.0082, 4))
check("第1章 68%（外は3回に1回ほど）、2倍で 95%", rd(math.erf(1 / math.sqrt(2)), 0.68, 2) and rd(1 - math.erf(1 / math.sqrt(2)), 0.32, 2) and rd(math.erf(math.sqrt(2)), 0.95, 2))
check("第1章 40回で 0.004 s、1000回で 0.0008 s（10回の10分の1）", rd(s / math.sqrt(40), 0.004, 3) and rd(s / math.sqrt(1000), 0.0008, 4) and near(math.sqrt(1000 / 10), 10))
check("第1章 1000秒につき1秒の遅れは、2秒で 0.002 s", near(2 * 1 / 1000, 0.002))
arrows = [np.array([[float(q) for q in p] for p in re.findall(r"\((-?[\d.]+), (-?[\d.]+)\)", ln)]) for ln in FIG.split("#let arrows12 = (")[1].split("\n")[1:4]]
sds = [a.std(ddof=1) for a in arrows]
ms = [np.hypot(*a.mean(0)) for a in arrows]
check(f"図1.2 ばらつき (a) {sds[0]:.2f}・(b) {sds[1]:.2f} は同じくらい、(c) {sds[2]:.2f} は大きい", abs(sds[0] - sds[1]) < 0.02 and sds[2] > 2 * sds[0])
check(f"図1.2 かたより (a) {ms[0]:.2f}・(c) {ms[2]:.2f} は小さく、(b) {ms[1]:.2f} だけ大きい", ms[1] > 0.4 and max(ms[0], ms[2]) < 0.1)
tot = lambda n: math.hypot(0.026 / math.sqrt(n), 0.002)
check("図1.3 合わせたずれ：10回で 0.0085、1000回で 0.0022、10万回で 0.0020", rd(tot(10), 0.0085, 4) and rd(tot(1000), 0.0022, 4) and rd(tot(1e5), 0.0020, 4))
for n_ in (10, 1000):               # 0.002 s 短く出る時計で n_ 回測ることを4000回くり返す
    m_ = np.random.default_rng(63).normal(-0.002, 0.026, (4000, n_))
    rms_, sn_ = math.sqrt((m_.mean(1) ** 2).mean()), (m_.std(1, ddof=1) / math.sqrt(n_)).mean()
    check(f"図1.3 {n_}回：平均のずれ {rms_:.4f} は太い線、くり返しから出る s/√N {sn_:.4f} は青の破線", near(rms_, tot(n_), 0.05) and near(sn_, 0.026 / math.sqrt(n_), 0.05))
check("図1.3 破線の右はし：0.026/√N = 0.0001 は N = 10^4.83", rd(2 * math.log10(0.026 / 0.0001), 4.83, 2))
x, a = sp.symbols("x a", positive=True)
check("第1章 幅 ±a の一様分布の標準偏差は a/√3", sp.simplify(sp.sqrt(sp.integrate(x**2 / (2 * a), (x, -a, a))) - a / sp.sqrt(3)) == 0)
ul = math.hypot(1 / math.sqrt(3), 2 / math.sqrt(3))
check("第1章 ±1 mm・±2 mm は 0.6・1.2 mm、合わせて 1.3 mm、993 mm の 0.13%", rd(1 / math.sqrt(3), 0.6, 1) and rd(2 / math.sqrt(3), 1.2, 1) and rd(ul, 1.3, 1) and rd(ul / 993 * 100, 0.13, 2))
check("第1章 3 と 1 で 3.2、1 を 0 にして 3.0、3 を半分にして 1.8", rd(math.hypot(3, 1), 3.2, 1) and math.hypot(3, 0) == 3 and rd(math.hypot(1.5, 1), 1.8, 1))
g = 4 * pi**2 * 0.993 / 2**2
rel = math.hypot(ul / 993, 2 * u / 2)
check("第1章 周期 0.4% が2倍で 0.8%、合わせて 0.81〜0.83%、g = 9.80 ± 0.08", rd(u / 2 * 100, 0.4, 1) and rd(math.hypot(0.13, 0.8), 0.81, 2) and rd(g, 9.80, 2) and rd(g * rel, 0.08, 2) and rd(9.80 * 0.0081, 0.08, 2))
L, T = sp.symbols("L T", positive=True)
gs = 4 * sp.pi**2 * L / T**2
uL, uT = sp.symbols("uL uT", positive=True)
check("第1章 合成の式から (u/g)² = (u_L/L)² + (2u_T/T)²", sp.simplify(((sp.diff(gs, L) * uL) ** 2 + (sp.diff(gs, T) * uT) ** 2) / gs**2 - (uL / L) ** 2 - (2 * uT / T) ** 2) == 0)
check("第1章 10往復まとめて 0.0026 s、1往復ずつ10回の平均 0.008 s の約3分の1、どちらも約20秒", near(0.026 / 10, 0.0026) and rd((0.026 / math.sqrt(10)) / 0.0026, 3, 0) and 10 * 2 == 20)

# ── 第2章 ───────────────────────────────────────────
chi = lambda m: (10 - m) ** 2 + ((13 - m) / 2) ** 2
check("第2章 カイ2乗：10 で 2.25、11.5 で 2.81、13 で 9、10.6 で 1.8", chi(10) == 2.25 and rd(chi(11.5), 2.81, 2) and chi(13) == 9 and near(chi(10.6), 1.8) and near(0.6**2 + 1.2**2, 1.8))
m = sp.symbols("m")
sol = sp.solve(sp.diff((10 - m) ** 2 + ((13 - m) / 2) ** 2, m), m)
check("第2章 いちばん小さいのは 10.6。重み 4:1 の平均と同じ", sol == [sp.Rational(53, 5)] and sp.Rational(4 * 10 + 13, 5) == sp.Rational(53, 5) and (10 + 13) / 2 == 11.5)
check("第2章 まとめた不確かさ 1/√(1 + 1/4) = 0.894427191、丸めて 0.9。1 と 2 のどちらより小さい", f"{1 / math.sqrt(1.25):.9f}" == "0.894427191" and near(1 + 1 / 4, 1.25) and has("ch2", "0.894427191", "sqrt(1.25)") and rd(1 / math.sqrt(1.25), 0.9, 1))
check("第2章 差 3 m、差の不確かさ 2.2 m、1.3倍", rd(math.hypot(1, 2), 2.2, 1) and rd(3 / math.hypot(1, 2), 1.3, 1))
check("図2.1 描く範囲 8.2〜13 で、カイ2乗は 9 まで（左はしと右はしが同じ高さ）", near(chi(8.2), 9) and near(chi(13), 9))
# 尤度の最大とカイ2乗の最小が同じ（数値で）
ms_ = np.linspace(8, 14, 60001)
like = np.exp(-((10 - ms_) ** 2) / 2) * np.exp(-((13 - ms_) ** 2) / 8)
check("第2章 尤度を直接かけ算して最大にしても 10.6", abs(ms_[like.argmax()] - 10.6) < 1e-3)


def wfit(xx, yy, ss):
    w = 1 / ss**2
    S, Sx, Sxx, Sy, Sxy = w.sum(), (w * xx).sum(), (w * xx * xx).sum(), (w * yy).sum(), (w * xx * yy).sum()
    D = S * Sxx - Sx**2
    aa, bb = (S * Sxy - Sx * Sy) / D, (Sxx * Sy - Sx * Sxy) / D
    return aa, bb, (w * (yy - aa * xx - bb) ** 2).sum()


pend = np.array([[float(q) for q in p] for p in re.findall(r"\(([\d.]+), ([\d.]+)\)", re.search(r"#let pend22 = (.*)", FIG)[1])])
l5, T5 = pend[:, 0], pend[:, 1]
A, B, C2 = wfit(l5, T5**2, 2 * T5 * 0.02)
check(f"図2.2 重みつきの直線：傾き {A:.4f}、切片 {B:.4f}、カイ2乗 {C2:.3f}（図の 4.0229・0.0028）", rd(A, 4.0229, 4) and rd(B, 0.0028, 4) and "0.0028 + 4.0229" in FIG)
check("第2章 傾き約 4.02、g = 4π²/傾き は約 9.8、自由度 5 − 2 = 3、カイ2乗 0.03", rd(A, 4.02, 2) and rd(4 * pi**2 / A, 9.8, 1) and rd(C2, 0.03, 2))
check("図2.2 誤差棒（周期の不確かさ 0.02 s）は、点の印（半径 0.065 cm）に隠れる", 0.02 * 1.2 < 0.065 and max(2 * T5 * 0.02 * 0.57) < 0.065 and "let s1 = 1.2" in FIG and "let s2 = 0.57" in FIG and "0.02 s としたのが" in TXT["ch2"])
check("図2.2 左の点は、原点と右端を結ぶ直線より上（曲がっている）", all(T5[:-1] > 2.005 * l5[:-1] + 0.15))
check("図2.2 長さを 5 cm 短く測ると、T² の直線は傾きを変えずに 0.20 だけ上へずれる", rd(A * 0.05, 0.20, 2))
for name, chi_s, ys, fa, fb in re.findall(r"name: \[([^\]]*)\], chi: \[([\d.]+)\], y: \(([^)]*)\), a: ([\d.]+), b: ([\d.]+)", FIG):
    yy = np.array([float(v) for v in ys.split(",")])
    aa, bb, cc = wfit(np.arange(1, 7.0), yy, np.full(6, 0.25))
    nd = len(chi_s.split(".")[1]) if "." in chi_s else 0
    check(f"図2.3 {name}：直線 {aa:.4f}x + {bb:.4f}、カイ2乗 {cc:.2f} → {chi_s}、自由度 4", rd(aa, float(fa), 4) and rd(bb, float(fb), 4) and rd(cc, float(chi_s), nd))

# ── 第3章 ───────────────────────────────────────────
r4 = lambda v: Decimal(repr(v)).quantize(Decimal("0.0001"), rounding=ROUND_HALF_EVEN)
f0 = r4(1 / 3)
check("第3章 4けたの計算機：1 ÷ 3 = 0.3333、3 をかけて 0.9999", f0 == Decimal("0.3333") and f0 * 3 == Decimal("0.9999"))
want = {"0.1": ("0.3226", "-0.0107", "-0.107", "0.004"), "0.01": ("0.3322", "-0.0011", "-0.11", "0.001"), "0.001": ("0.3332", "-0.0001", "-0.10", "0.011"), "0.0001": ("0.3333", "0", "0", "0.111")}
errs = []
for hs, (v, d, sl, e) in want.items():
    fv = r4(1 / (3 + float(hs)))
    dv = fv - f0
    sv = dv / Decimal(hs)
    err = abs(float(sv) + 1 / 9)
    errs.append(err)
    check(f"第3章 表：幅 {hs} で {fv}、差 {dv}、傾き {float(sv):.3f}、ずれ {err:.4f}", fv == Decimal(v) and dv == Decimal(d) and sv == Decimal(sl) and rd(err, float(e), 3) and f"[{v}]" in TXT["ch3"])
pts32 = [tuple(map(float, p)) for p in re.findall(r"\(([\d.]+), ([\d.]+)\)", re.search(r"#let pts32 = (.*)", FIG)[1])]
check("図3.2 4つの点の高さが、計算したずれと同じ", all(rd(e, p[1], 4) for e, p in zip(errs, pts32)))
xs = sp.symbols("xs", positive=True)
check("図3.2 青の線：f''(3)/2 = 1/27", sp.diff(1 / xs, xs, 2).subs(xs, 3) / 2 == sp.Rational(1, 27) and sp.diff(1 / xs, xs).subs(xs, 3) == -sp.Rational(1, 9))
check("図3.2 4つの点は、2本の目安の線の和の 0.6〜1.4 倍の中", all(0.6 < e / (float(hh) / 27 + 1.1e-5 / float(hh)) < 1.4 for e, hh in zip(errs, want)))
check("第3章 計算機イプシロン 2.2e−16、0.1 + 0.2 = 0.30000000000000004", rd(sys.float_info.epsilon * 1e16, 2.2, 1) and repr(0.1 + 0.2) == "0.30000000000000004")
hh, eps, F, F2 = sp.symbols("h epsilon F F2", positive=True)
hopt = sp.solve(sp.diff(F2 * hh / 2 + eps * F / hh, hh), hh)[0]
hb = math.sqrt(2 * 2.2e-16 * (1 / 3) / (2 / 27))
check(f"第3章 本物の計算機で、いちばんよい幅は 10⁻⁸ のあたり（1/x の x = 3 では {hb:.1e}）", sp.simplify(hopt - sp.sqrt(2 * eps * F / F2)) == 0 and 1e-8 < hb < 1e-7)
best = min((abs(((1 / (3 + q)) - 1 / 3) / q + 1 / 9), q) for q in 10.0 ** np.arange(-14, 0))
check(f"第3章 倍精度で実際に計算すると、いちばんよいのは幅 {best[1]:.0e}、ずれ {best[0]:.1e}（8けたほど）", 1e-9 < best[1] < 1e-6 and 1e-10 < best[0] < 1e-7)
f = lambda q: 1 / q


def trap(n):
    v = f(np.linspace(1, 3, n + 1))
    return 2 / n * (v.sum() - (v[0] + v[-1]) / 2)


def simp(n):
    v = f(np.linspace(1, 3, n + 1))
    return 2 / n / 3 * (v[0] + v[-1] + 4 * v[1:-1:2].sum() + 2 * v[2:-1:2].sum())


I = math.log(3)
check("第3章 台形則 1.1667・1.1167、正しい値 1.0986、ずれ 0.068・0.018（3.8分の1）", rd(trap(2), 1.1667, 4) and rd(trap(4), 1.1167, 4) and rd(I, 1.0986, 4) and rd(trap(2) - I, 0.068, 3) and rd(trap(4) - I, 0.018, 3) and rd((trap(2) - I) / (trap(4) - I), 3.8, 1))
check("第3章 細かくすると、ずれは4分の1に近づく", abs((trap(32) - I) / (trap(64) - I) - 4) < 0.01)
check("第3章 差 0.0500、その3分の1 0.0167、直すと 1.1000、残るずれ 0.0014", rd(trap(2) - trap(4), 0.05, 4) and rd((trap(2) - trap(4)) / 3, 0.0167, 4) and rd(trap(4) - (trap(2) - trap(4)) / 3, 1.1, 4) and rd(1.1 - I, 0.0014, 4))
check("第3章 直した値は、4つに分けたシンプソン則と同じ。2つに分けたシンプソン則は 1.111", near((4 * trap(4) - trap(2)) / 3, simp(4)) and near(simp(4), 1.1) and rd(simp(2), 1.111, 3) and rd(trap(2), 1.167, 3))
check("第3章 シンプソン則のずれは、幅を半分にすると16分の1に近づく", abs((simp(64) - I) / (simp(128) - I) - 16) < 0.1)
q33 = (xs - 2) * (xs - 3) / 2 - (xs - 1) * (xs - 3) / 2 + (xs - 1) * (xs - 2) / 6
check("図3.3 放物線は3点 (1, 1)、(2, 1/2)、(3, 1/3) を通り、面積は 10/9", [q33.subs(xs, k) for k in (1, 2, 3)] == [1, sp.Rational(1, 2), sp.Rational(1, 3)] and sp.integrate(q33, (xs, 1, 3)) == sp.Rational(10, 9))
check("図3.3 放物線は、左の区間で曲線より上（多すぎる）、右の区間で下（足りない）", all((q33 - 1 / xs).subs(xs, sp.Rational(k, 10)) > 0 for k in range(11, 20)) and all((q33 - 1 / xs).subs(xs, sp.Rational(k, 10)) < 0 for k in range(21, 30)))
toy = sorted(mm * 2.0**e for e in (-1, 0, 1, 2) for mm in (1, 1.25, 1.5, 1.75)) + [8]
check("図3.1 間隔は 1/8、1/4、1/2、1", [toy[4 * k + 1] - toy[4 * k] for k in range(4)] == [1 / 8, 1 / 4, 1 / 2, 1])

# ── 第4章 ───────────────────────────────────────────
check("第4章 1.01^1000 は約2万、0.99^1000 は約2万分の1", rd(1.01**1000 / 1e4, 2, 0) and rd(1 / 0.99**1000 / 1e4, 2, 0))


def orbit(n, hs, sym):
    q, p = 1.0, 0.0
    E = [1.0]
    area = 1.0
    for _ in range(n):
        if sym:
            p -= hs * q
            q += hs * p
        else:
            q, p = q + hs * p, p - hs * q
        E.append(q * q + p * p)
    return np.array(E)


E1, E2 = orbit(1000, 0.1, False), orbit(100000, 0.1, True)
check("第4章 同時に進めると、エネルギーは1歩で 1 + h² = 1.01 倍、63歩で 1.9 倍、1000歩で約2万倍", near(E1[1], 1.01) and rd(E1[63], 1.9, 1) and rd(E1[1000] / 1e4, 2, 0))
check("第4章 1周は約63歩（2π/0.1）、1000歩は約16周、1周は 6.28", rd(2 * pi / 0.1, 63, 0) and rd(1000 / (2 * pi / 0.1), 16, 0) and rd(2 * pi, 6.28, 2))
check(f"第4章 順番に進めると、10万歩でもエネルギーは {E2.min():.3f}〜{E2.max():.3f} 倍（±5% ほど）", rd(E2.min(), 0.95, 2) and rd(E2.max(), 1.05, 2) and abs(E2[-1000:].max() - E2[:1000].max()) < 1e-3)
H = sp.symbols("H", positive=True)
Jeu = sp.Matrix([[1, H], [-H, 1]])
Jse = sp.Matrix([[1 - H**2, H], [-H, 1]])
check("第4章 面積の倍率：同時なら 1 + h²、順番なら 1", sp.simplify(Jeu.det() - 1 - H**2) == 0 and sp.simplify(Jse.det() - 1) == 0)
w = -sp.I * H
Rk = 1 + w + w**2 / 2 + w**3 / 6 + w**4 / 24
check("第4章 4次のルンゲ-クッタ法：1歩のエネルギーの倍率 1 − h⁶/72 + h⁸/576（いつも同じ向き）", sp.expand(sp.expand(Rk * sp.conjugate(Rk)) - (1 - H**6 / 72 + H**8 / 576)) == 0)
q1, p1 = math.cos(math.radians(55)), math.sin(math.radians(55))
check("図4.2 左：接線にそって h = 0.5 進むと、中心からの距離は √1.25 倍で円の外", near(math.hypot(q1 + 0.5 * p1, p1 - 0.5 * q1), math.sqrt(1.25)) and abs(q1 * p1 - p1 * q1) < 1e-15)


def heat(r, n):
    v = np.array([1 - abs(2 * j / 20 - 1) for j in range(21)])
    for _ in range(n):
        v[1:-1] = v[1:-1] + r * (v[2:] - 2 * v[1:-1] + v[:-2])
    return v


check("図4.3 r = 0.4 の10・40・100歩後の山の高さ 0.775・0.549・0.302（本編 図8.1と同じ）、いつもなめらかで1以下", [round(heat(0.4, n)[10], 3) for n in (10, 40, 100)] == [0.775, 0.549, 0.302])
check("図4.3 r = 0.6 の16歩後は 1.827 と −0.495 に振れる（本編 図8.1と同じ）", round(heat(0.6, 16)[10], 3) == 1.827 and round(heat(0.6, 16)[9], 3) == -0.495)
zig = np.array([(-1.0) ** j for j in range(41)])
for r, want_ in ((0.25, 0), (0.5, -1), (0.6, -1.4)):
    nxt = zig[20] + r * (zig[21] - 2 * zig[20] + zig[19])
    check(f"第4章 ギザギザの倍率 r = {r} で {want_} 倍", abs(nxt - want_) < 1e-12 and abs(1 - 4 * r - want_) < 1e-12)
check("第4章 −1.4 倍を10歩で29倍、歩幅を5割ふやすと 0.4 から 0.6、|1 − 4r| ≤ 1 は r ≤ 1/2", rd(1.4**10, 29, 0) and near(0.4 * 1.5, 0.6) and abs(1 - 4 * 0.5) == 1 and abs(1 - 4 * 0.501) > 1)
ks = np.linspace(0, pi, 1001)
check("第4章 r ≤ 1/2 なら、どの細かさの波も倍率は −1〜1", all((np.abs(1 - 4 * r * np.sin(ks / 2) ** 2) <= 1 + 1e-12).all() for r in (0.1, 0.25, 0.4, 0.5)) and np.abs(1 - 4 * 0.6 * np.sin(ks / 2) ** 2).max() > 1)
M = sp.Matrix([[2, 1], [1, 2]])
v = sp.Matrix([1, 0])
seq = []
for k in range(1, 5):
    v = M * v
    seq.append(tuple(v))
check("第4章 (2, 1)、(5, 4)、(14, 13)、(41, 40)", seq == [(2, 1), (5, 4), (14, 13), (41, 40)])
check("第4章 (1, 1) は3倍、(1, −1) は1倍。4回で81倍と1倍：½·81(1, 1) + ½(1, −1) = (41, 40)", M * sp.Matrix([1, 1]) == 3 * sp.Matrix([1, 1]) and M * sp.Matrix([1, -1]) == sp.Matrix([1, -1]) and (81 * sp.Matrix([1, 1]) + sp.Matrix([1, -1])) / 2 == sp.Matrix([41, 40]))

def grav3(_, z):                    # 引き合う3つの天体（質量 3・4・5）
    x1, y1, x2, y2, x3, y3 = z[:6].tolist()
    ds = ((x2 - x1, y2 - y1), (x3 - x2, y3 - y2), (x1 - x3, y1 - y3))
    p3, q3, r3 = (1 / math.hypot(*d) ** 3 for d in ds)
    acc = [(4 * p3 * ds[0][i] - 5 * r3 * ds[2][i], 5 * q3 * ds[1][i] - 3 * p3 * ds[0][i], 3 * r3 * ds[2][i] - 4 * q3 * ds[1][i]) for i in (0, 1)]
    return np.array([*z[6:], *(acc[i][k] for k in range(3) for i in (0, 1))])


def run3(shift, tol):               # 止めた状態から放して、時刻 45 での位置
    return solve_ivp(grav3, (0, 45), [1 + shift, 3, -2, -1, 1, -1, 0, 0, 0, 0, 0, 0], method="DOP853", rtol=tol, atol=tol).y[:6, -1]


z3 = run3(0, 1e-13)
grow, numer = np.abs(run3(1e-6, 1e-13) - z3).max(), np.abs(run3(0, 1e-12) - z3).max()
check(f"第4章 3つの天体：はじめの 1e-6 の違いは {grow:.0e} に育つ。計算の細かさを変えたときの差 {numer:.0e} よりずっと大きいので、育てたのは本物の動き", grow > 1e3 * 1e-6 and numer < grow / 20)

# ── 第5章 ───────────────────────────────────────────
MOD, st = 2147483647, 63
for _ in range(20):
    st = st * 48271 % MOD
hit = []
for _ in range(10000):
    st = st * 48271 % MOD
    xx = st / MOD
    st = st * 48271 % MOD
    hit.append(xx * xx + (st / MOD) ** 2 < 1)
check(f"図5.1 100点で {sum(hit[:100])} 個（{4 * sum(hit[:100]) / 100:.2f}）、1万点で {sum(hit)} 個（{4 * sum(hit) / 1e4:.2f}）", sum(hit[:100]) == 75 and sum(hit) == 7904 and rd(4 * 0.75, 3.00, 2) and rd(4 * 0.7904, 3.16, 2) and "75個" in FIG and "7904個" in FIG)
sg = 4 * math.sqrt(pi / 4 * (1 - pi / 4))
check("第5章 ばらつき：100点で 0.16、1万点で 0.016。図5.1の2つのずれは、その1.3倍まで", rd(sg / 10, 0.16, 2) and rd(sg / 100, 0.016, 3) and abs(3.00 - pi) < 1.3 * sg / 10 and abs(3.1616 - pi) < 1.3 * sg / 100)
check("第5章 1けた良くするのに100倍の点", math.sqrt(100) == 10)
check("第5章 粒子10個で30個の変数、10³⁰ 点を1秒に 10¹⁸ 点で約3万年", 10 * 3 == 30 and rd(1e30 / 1e18 / (365.25 * 86400) / 1e4, 3, 0))
check("第5章 32 × 32 個の向きの組み合わせは 2^1024 で約 10^308 通り", rd(1024 * math.log10(2), 308, 0))
lo, hi = 960, 0
tr = []
for _ in range(5):
    lo, hi = lo // 2 + hi, lo // 2
    tr.append((lo, hi))
check("第5章 2つの部屋 (480, 480)、(720, 240)、(600, 360)、(660, 300)、(630, 330)", tr == [(480, 480), (720, 240), (600, 360), (660, 300), (630, 330)] and all(f"$({p}, {q})$" in TXT["ch5"] for p, q in tr))
check("第5章 (640, 320) で動かない：上がる 320 人、下りる 320 人、2対1", 640 / 2 == 320 and 640 // 2 + 320 == 640 and 640 / 320 == 2)
# メトロポリス法の決まりが、詳細つり合いとボルツマン分布を作ること（3つの状態、エネルギー 0, 1, 3、候補は3分の1ずつ）
En = np.array([0.0, 1.0, 3.0])
W = np.array([[0 if i == j else min(1, math.exp(-(En[j] - En[i]))) / 3 for j in range(3)] for i in range(3)])
W += np.diag(1 - W.sum(1))
P = np.exp(-En) / np.exp(-En).sum()
check("第5章 メトロポリス法：P(i)W(i→j) = P(j)W(j→i)、くり返すとボルツマン分布になる", np.allclose(P[:, None] * W, (P[:, None] * W).T) and np.allclose(np.linalg.matrix_power(W, 500)[2], P))
Wc = np.array([[0, 0.9, 0.1], [0.1, 0, 0.9], [0.9, 0.1, 0]])
check("第5章 たとえの限界：3つの部屋では、割合が変わらなくても、ぐるぐる回る流れがありうる", np.allclose(np.ones(3) / 3 @ Wc, np.ones(3) / 3) and not np.allclose(Wc, Wc.T))

# ── 第6章 ───────────────────────────────────────────
uu = [3, 1, 2, 0]
U = [sum(uu[n] * cmath.exp(-2j * pi * j * n / 4) for n in range(4)) for j in range(4)]
check("第6章 (3, 1, 2, 0) の変換は 6、1 − i、4、1 + i", np.allclose(U, [6, 1 - 1j, 4, 1 + 1j]))
Ev, Od = (3 + 2, 3 - 2), (1 + 0, 1 - 0)
check("第6章 和 5・差 1、和 1・差 1 から組み立てても同じ", Ev == (5, 1) and Od == (1, 1) and np.allclose([Ev[0] + Od[0], Ev[1] - 1j * Od[1], Ev[0] - Od[0], Ev[1] + 1j * Od[1]], U))
rng = np.random.default_rng(63)
z = rng.normal(size=16)
e_, o_ = np.fft.fft(z[::2]), np.fft.fft(z[1::2])
wj = np.exp(-2j * pi * np.arange(8) / 16)
check("第6章 U_j = E_j + w^j O_j、U_(j+M) = E_j − w^j O_j（N = 16 の乱数で）", np.allclose(np.concatenate([e_ + wj * o_, e_ - wj * o_]), np.fft.fft(z)))
check("第6章 N = 8：64回と 3 × 4 = 12回", 8 * 8 == 64 and 3 * 4 == 8 // 2 * int(math.log2(8)) == 12)
check("第6章 約100万個（2²⁰）：20段、1.1兆回が 1.0 千万回ほど", 2**20 == 1048576 and rd(2**40 / 1e12, 1.1, 1) and rd(2**19 * 20 / 1e7, 1.0, 1))
check("第6章 1兆回は1秒に10億回で約17分、1千万回は100分の1秒", rd(1e12 / 1e9 / 60, 17, 0) and near(1e7 / 1e9, 0.01))
check("第6章 100万個の音は、1秒に44100回の読み取りで20秒あまり（22.7 s）", rd(1e6 / 44100, 22.7, 1))
check("第6章 毎秒23回転を24コマで：1コマで 345°、逆に 15°、毎秒1回転で逆回り、限界は毎秒12回転", 23 / 24 * 360 == 345 and 360 - 345 == 15 and 23 - 24 == -1 and 24 / 2 == 12)
n24 = np.arange(24)
check("図6.2 印の位置：毎秒23回転と、逆向きの毎秒1回転は、どのコマでも同じ", np.allclose(np.exp(-2j * pi * 23 * n24 / 24), np.exp(2j * pi * n24 / 24)) and "j * 15deg" in FIG)

print(f"\nNG {ng} 件" if ng else "\nすべて OK")
sys.exit(1 if ng else 0)
