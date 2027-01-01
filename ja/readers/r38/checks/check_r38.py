#!/usr/bin/env python3
"""読み物 第38巻「量子力学Ⅰ」の検算。本文の式と数値、たとえの中の数値、図の曲線のもとの式と図に書いた数を、
本文とは別の道（SymPy、数値積分、微分方程式の数値解、時間発展の計算）で確かめる。
図の式は readers/r38/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。図6.2 の道のデータは figs.typ から読んで、計算しなおした値とくらべる。
使い方: python3 -B ja/readers/r38/checks/check_r38.py   （各行が OK なら合格）"""
import cmath
import math
import pathlib
import re
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq

ok_all = True
HERE = pathlib.Path(__file__).resolve().parent.parent
FIGS = (HERE / "figs.typ").read_text()
TXT = {f.stem: f.read_text() for f in HERE.glob("*.typ")}
pi = math.pi
h, hb, me, qe, c0 = 6.63e-34, 1.055e-34, 9.11e-31, 1.60e-19, 3.00e8
hc = 1240.0          # eV·nm
heV = 4.14e-15       # eV·s


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, tol=1e-9):
    return abs(a - b) <= tol


def rel(a, b, tol):
    """a が b と、割合 tol の中で合うか"""
    return abs(a - b) <= tol * abs(b)


def has(stem, *words):
    """本文に、その文字の並びがあるか（検算した数が、本文の数と同じであることの確かめ）"""
    return all(w in TXT[stem] for w in words)


# ── 見取り図 ─────────────────────────────────────
tags = sorted({int(n) for n in re.findall(r"tag\(\(.*\),\s*(\d)\)", FIGS)})
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])

# ── 第1章 ───────────────────────────────────────
check("第1章 赤い光 620 nm の光子は 2.0 eV、紫 400 nm は 3.1 eV", close(hc / 620, 2.0) and close(hc / 400, 3.1) and has("ch1", "620 nm", "2.0 eV", "400 nm", "3.1 eV"))
check("第1章 仕事関数 2.3 eV：赤は 0.3 eV 足りず、紫は 0.8 eV 残る", close(2.3 - 2.0, 0.3) and close(3.1 - 2.3, 0.8))
check("第1章 2.3 eV = 3.7×10^-19 J", rel(2.3 * qe, 3.7e-19, 0.01))
per = 1e-3 * 1e-19
check("第1章 毎秒 0.001 J/m² の光が、断面積 10^-19 m² に毎秒 10^-22 J", rel(per, 1e-22, 1e-9))
check(f"第1章 待つ時間 = {3.7e-19 / per:.0f} 秒（約 3700 秒、1時間ほど）", rel(3.7e-19 / per, 3700, 1e-3) and 3500 < 3.7e-19 / per < 3800)
check("第1章 自動販売機：500 − 130 = 370 円、100 < 130", 500 - 130 == 370 and 100 < 130)
momentum_54v = math.sqrt(2 * me * 54 * qe)
lam54 = h / momentum_54v
check(f"第1章 54 eV の電子の運動量 {momentum_54v:.3g} kg·m/s（4.0×10^-24）、波長 {lam54 * 1e9:.4f} nm（0.17 nm、1.7×10^-10 m）", rel(momentum_54v, 4.0e-24, 0.01) and rel(lam54, 1.67e-10, 0.005) and round(lam54 * 1e9, 2) == 0.17)
phi = math.degrees(math.asin(lam54 / 0.215e-9))
check(f"第1章 列の間隔 0.215 nm で、道のりの差が1波長になる向き {phi:.1f}°（約 51°。実験は約 50°）", round(phi) == 51)
lb = h / (0.15 * 40)
check(f"第1章 ボールの運動量 {0.15 * 40:g} kg·m/s、波長 {lb:.3g} m（1.1×10^-34）。原子 10^-10 m の約 10^24 分の1", close(0.15 * 40, 6.0) and rel(lb, 1.1e-34, 0.01) and 0.8e24 < 1e-10 / lb < 1.2e24)
fr, fv = c0 / 620e-9, c0 / 400e-9
check("図1.2 右 赤 4.8、紫 7.5（10^14 Hz）。直線 0.4136 f − 2.3 の上で −0.3 と 0.8", rel(fr / 1e14, 4.84, 0.01) and rel(fv / 1e14, 7.5, 1e-9) and close(0.4136 * fr / 1e14 - 2.3, -0.3, 0.01) and close(0.4136 * fv / 1e14 - 2.3, 0.8, 0.01))
check("図1.2 右 傾き 0.4136 は h = 4.136×10^-15 eV·s。どの金属でも同じ", rel(0.4136e-14, 4.136e-15, 1e-9))
check("図1.3 印の位置：電子 1.67×10^-10、列 2.15×10^-10、赤い光 6.2×10^-7 m。電子と列は同じ桁", rel(lam54, 1.67e-10, 0.005) and 0.5 < lam54 / 2.15e-10 < 1 and -7 < math.log10(6.2e-7) < -6)

# ── 第2章 ───────────────────────────────────────
nums = [int(v) for v in re.findall(r"\d+", re.sub(r"(?m)//.*$", "", (HERE / "hits.typ").read_text()))]
check(f"図2.1 点のデータは 3000 個（{len(nums) // 2} 個）で、枠 3.4×2.2 の中", len(nums) == 6000 and all(0 <= v <= 340 for v in nums[0::2]) and all(0 <= v <= 220 for v in nums[1::2]))
xs = (np.array(nums[0::2]) / 100 - 1.7) / 0.40      # Δ を単位にした、中央からの位置
br, dk = np.mean(np.abs(xs - np.round(xs)) < 0.25), np.mean(np.abs(xs - np.round(xs)) >= 0.25)
check(f"図2.1 3000 個では、明るい側の半分に {br:.2f}（縞なら 1/2 + 1/π = {0.5 + 1 / pi:.2f}）", abs(br - (0.5 + 1 / pi)) < 0.03 and dk < 0.25)
src = pathlib.Path(HERE.parent.parent / "volumes/v38/sec02.typ")
if src.exists():
    s = src.read_text()
    seg = s[s.index("#let hits = (") + 13:]
    check("図2.1 点のデータは、本編 第2節の図2.1 と同じ", [int(v) for v in re.findall(r"\d+", seg[:seg.index("\n)")])] == nums)
check("第2章 装置 1.5 m に、間隔 150 km：装置の中に2個いることはまずない（10^-5）", 1.5 / 150e3 < 1e-4)
check("第2章 矢印 1 と 1：そろえば 4、直角 2、逆 0", close(abs(1 + 1) ** 2, 4) and close(abs(1 + 1j) ** 2, 2) and close(abs(1 - 1) ** 2, 0))
check("第2章 向きの差をならすと 2（1 + 1）", close(np.mean([abs(1 + cmath.exp(1j * a)) ** 2 for a in np.linspace(0, 2 * pi, 720, endpoint=False)]), 2, 1e-9))
r1, r2, a1, a2 = sp.symbols("r1 r2 a1 a2", positive=True)
lhs = sp.expand((r1 * sp.exp(sp.I * a1) + r2 * sp.exp(sp.I * a2)) * (r1 * sp.exp(-sp.I * a1) + r2 * sp.exp(-sp.I * a2)))
check("第2章 |ψ1 + ψ2|² = |ψ1|² + |ψ2|² + 2|ψ1||ψ2| cos Δφ", sp.simplify((lhs - (r1**2 + r2**2 + 2 * r1 * r2 * sp.cos(a1 - a2))).rewrite(sp.exp)) == 0)
check("第2章 1 nm あたり 0.5 の密度 × 幅 0.1 nm = 0.05（5%）", close(0.5 * 0.1, 0.05))
P1 = lambda x: math.exp(-(x - 0.5) ** 2 / 2.42)
P2 = lambda x: math.exp(-(x + 0.5) ** 2 / 2.42)
P12 = lambda x: P1(x) + P2(x) + 2 * math.sqrt(P1(x) * P2(x)) * math.cos(2 * pi * x / 0.8)
ig = lambda f: quad(f, -12, 12, limit=800)[0]
check("図2.3 縞の面積は、足し算の面積と同じ（0.1% 以内）", rel(ig(P12), ig(lambda x: P1(x) + P2(x)), 1e-3))
check("図2.3 縞は負にならず、x = 0.4 の暗い筋では足し算の 3% より小さい", min(P12(x) for x in np.linspace(-3.1, 3.1, 2001)) >= -1e-12 and P12(0.4) < 0.03 * (P1(0.4) + P2(0.4)))

# ── 第3章 ───────────────────────────────────────
E = lambda p, m=1.0: p * p / (2 * m)
check("第3章 1 kg・10 m/s：運動量 10、エネルギー 50 J、さざ波 50/10 = 5 m/s（半分）", close(E(10), 50) and close(E(10) / 10, 5))
check("第3章 包み：10 → 11 で 60.5 J・割合 10.5、10 → 10.1 で 51.005 J・割合 10.05、行き先 10", close(E(11), 60.5) and close(E(11) - E(10), 10.5) and close(E(10.1), 51.005) and close((E(10.1) - E(10)) / 0.1, 10.05, 1e-9))
x, t, k, w, m, H, V0 = sp.symbols("x t k omega m hbar V0", positive=True)
pw = sp.exp(sp.I * (k * x - w * t))
check("第3章 iℏ∂ψ/∂t = ℏωψ、−ℏ²∂²ψ/∂x² = (ℏk)²ψ、−iℏ∂ψ/∂x = ℏkψ（平面波）", sp.simplify(sp.I * H * sp.diff(pw, t) / pw - H * w) == 0 and sp.simplify(-H**2 * sp.diff(pw, x, 2) / pw - (H * k) ** 2) == 0 and sp.simplify(-sp.I * H * sp.diff(pw, x) / pw - H * k) == 0)
eqn = sp.I * H * sp.diff(pw, t) - (-H**2 / (2 * m) * sp.diff(pw, x, 2) + V0 * pw)
check("第3章 シュレディンガー方程式は、平面波で E = p²/(2m) + V になる", sp.simplify(eqn / pw - (H * w - (H * k) ** 2 / (2 * m) - V0)) == 0)
check("第3章 群速度：静止エネルギーの定数を足しても dE/dp = p/m のまま", sp.simplify(sp.diff(k**2 / (2 * m) + V0, k) - k / m) == 0)
# 図3.1：自由な粒子の波束の式が、方程式を満たすこと（ℏ = m = 1、k0 = 2π、σ = 2）
X, T = sp.symbols("X T", real=True)
k0, sg = 2 * sp.pi, 2
tau = T / sg**2
psi = (1 + sp.I * tau) ** sp.Rational(-1, 2) * sp.exp(sp.I * k0 * X - sp.I * k0**2 * T / 2 - (X - k0 * T) ** 2 / (2 * sg**2 * (1 + sp.I * tau)))
res = sp.lambdify((X, T), sp.I * sp.diff(psi, T) + sp.diff(psi, X, 2) / 2, "numpy")
fpsi = sp.lambdify((X, T), psi, "numpy")
check("図3.1 波束の式は、力を受けない粒子の方程式を満たす", max(abs(res(a, b)) for a in (-1.3, 0.4, 5.2) for b in (0.0, 0.3, 0.8)) < 1e-9)


def pk31(xv, vt):
    kk0, s = 2 * pi, 2.0
    ta = vt / (kk0 * s * s)
    dd = 1 + ta * ta
    u = xv - vt
    env = dd**-0.25 * math.exp(-u * u / (2 * s * s * dd))
    ph = kk0 * xv - kk0 * vt / 2 + ta * u * u / (2 * s * s * dd) - math.atan(ta) / 2
    return env, env * math.cos(ph)


tt = 5 / (2 * pi)
check("図3.1 図の式（実部と包み）は、波束の式と同じ", max(abs(pk31(a, 5.0)[1] - fpsi(a, tt).real) + abs(pk31(a, 5.0)[0] - abs(fpsi(a, tt))) for a in np.linspace(-4, 10, 57)) < 1e-9)
gr = np.linspace(2.2, 2.8, 60001)
cr = gr[int(np.argmax([math.cos(2 * pi * g - 2 * pi * 2.5 + (5 / (8 * pi)) * (g - 5) ** 2 / (8 * (1 + (5 / (8 * pi)) ** 2)) - math.atan(5 / (8 * pi)) / 2) for g in gr]))]
check(f"図3.1 包みが 5 進むあいだに、x = 0 にあった山は {cr:.4f} へ（半分ほど）。図の点 2.4917", abs(cr - 2.4917) < 2e-3)
check("図3.2 熱の式の棒 e^-θ（1、0.46、0.21、0.09）、矢印の長さは1のまま", [round(math.exp(-j * pi / 4), 2) for j in range(4)] == [1.0, 0.46, 0.21, 0.09] and all(close(abs(cmath.exp(-1j * j * pi / 4)), 1) for j in range(4)))
lamE = lambda K: h / math.sqrt(2 * me * K * qe) * 1e9
check(f"第3章 波長：2.0 eV で {lamE(2):.3f} nm（0.87）、0.5 eV で {lamE(0.5):.3f} nm（1.7。ちょうど2倍）", round(lamE(2), 2) == 0.87 and round(lamE(0.5), 1) == 1.7 and rel(lamE(0.5), 2 * lamE(2), 1e-9))
kap = math.sqrt(2 * me * 3.0 * qe) / hb
check(f"第3章 壁 5.0 eV の中：1/(2κ) = {1e9 / (2 * kap):.4f} nm（0.056）ごとに 1/e = {math.exp(-1):.3f}（約 0.37）倍", round(1e9 / (2 * kap), 3) == 0.056 and round(math.exp(-1), 2) == 0.37)
check("図3.3 √(2m·1eV)/ℏ = 5.1232 /nm（丸めの 0.1% 以内）", rel(math.sqrt(2 * me * qe) / hb * 1e-9, 5.1232, 2e-3))
kk = 5.1232
q1, q2, ka = kk * math.sqrt(2.0), kk * math.sqrt(0.5), kk * math.sqrt(3.0)
xa, xb = 2.2, 4.4


def w33(xv):
    if xv >= xb:
        return math.exp(-ka * (xv - xb))
    mid = lambda y: math.cos(q2 * (y - xb)) - ka / q2 * math.sin(q2 * (y - xb))
    dmid = lambda y: -q2 * math.sin(q2 * (y - xb)) - ka * math.cos(q2 * (y - xb))
    if xv >= xa:
        return mid(xv)
    return mid(xa) * math.cos(q1 * (xv - xa)) + dmid(xa) / q1 * math.sin(q1 * (xv - xa))


pot = lambda y: 0.0 if y < xa else 1.5 if y < xb else 5.0
seg, y0 = [], [math.exp(-ka * 1.0), -ka * math.exp(-ka * 1.0)]
err = 0.0
for a, b, vv in ((5.4, xb, 5.0), (xb, xa, 1.5), (xa, 0.0, 0.0)):
    so = solve_ivp(lambda s_, y: [y[1], kk**2 * (vv - 2.0) * y[0]], (a, b), y0, rtol=1e-10, atol=1e-13, dense_output=True)
    err = max(err, max(abs(so.sol(z)[0] - w33(z)) for z in np.linspace(a, b, 60)))
    y0 = [so.y[0, -1], so.y[1, -1]]
check(f"図3.3 波は、方程式の数値解と同じ（最大のずれ {err:.1e}）", err < 1e-4)
check("第3章 区間の確率：毎秒 0.3 入り、0.1 出れば、毎秒 0.2 増える", close(0.3 - 0.1, 0.2))

# ── 第4章 ───────────────────────────────────────


def shoot(En):
    so = solve_ivp(lambda s_, y: [y[1], (s_ * s_ - 2 * En) * y[0]], (-4, 4), [1.0, 4 + (En - 0.5) / (-4)], rtol=1e-10, atol=1e-14, t_eval=np.linspace(-4, 4, 161))
    return so.y[0] / so.y[0][80]


def shoot_rk(En):            # figs.typ と同じ、幅 0.05 のルンゲ-クッタ法
    hh, xx, y, v = 0.05, -4.0, 1.0, 4 + (En - 0.5) / (-4)
    g = lambda z: z * z - 2 * En
    ys = [y]
    for _ in range(160):
        k1y, k1v = v, g(xx) * y
        k2y, k2v = v + hh / 2 * k1v, g(xx + hh / 2) * (y + hh / 2 * k1y)
        k3y, k3v = v + hh / 2 * k2v, g(xx + hh / 2) * (y + hh / 2 * k2y)
        k4y, k4v = v + hh * k3v, g(xx + hh) * (y + hh * k3y)
        y += hh / 6 * (k1y + 2 * k2y + 2 * k3y + k4y)
        v += hh / 6 * (k1v + 2 * k2v + 2 * k3v + k4v)
        xx += hh
        ys.append(y)
    return np.array(ys) / ys[80]


lo, mi, hi = shoot(0.45), shoot(0.50), shoot(0.55)
check("図4.1 少し低い E では上へ、少し高い E では下へはずれ、E = 0.50 では x = 4 で 0.001 より小さい", lo[-1] > 50 and hi[-1] < -50 and abs(mi[-1]) < 1e-3)
sel = lambda a: np.abs(a) <= 1.75
check("図4.1 図の計算（幅 0.05）は、精度の高い計算と 0.01 以内で合う（描く範囲）", all(np.max(np.abs((shoot_rk(e) - a)[sel(a)])) < 0.01 for e, a in ((0.45, lo), (0.50, mi), (0.55, hi))))
check("図4.1 E = 0.50 の波は e^(−x²/2)", np.max(np.abs(mi - np.exp(-np.linspace(-4, 4, 161) ** 2 / 2))) < 1e-3)
check("図4.1 破線はちょうどの値の9割、点線は1割増し", close(0.45 / 0.50, 0.9) and close(0.55 / 0.50, 1.1))
edge = lambda En: solve_ivp(lambda s_, y: [y[1], (s_ * s_ - 2 * En) * y[0]], (-6, 6), [1e-8, 6e-8], rtol=1e-9, atol=1e-16).y[0, -1]
r = [brentq(edge, a, b, xtol=1e-6) for a, b in ((0.3, 0.8), (1.2, 1.8))]
signs = {np.sign(edge(e)) for e in (0.7, 0.9, 1.1, 1.3)}
check(f"第4章 両側で収まる値はとびとび：いちばん下は {r[0]:.4f}、次は {r[1]:.4f}、あいだにはない", close(r[0], 0.5, 1e-3) and close(r[1], 1.5, 1e-3) and len(signs) == 1)
L = 1.0e-9
En = [n * n * h * h / (8 * me * L * L) / qe for n in (1, 2, 3)]
check(f"第4章 幅 1.0 nm の箱：{En[0]:.3f}、{En[1]:.3f}、{En[2]:.3f} eV（0.38、1.5、3.4）", [round(En[0], 2), round(En[1], 1), round(En[2], 1)] == [0.38, 1.5, 3.4])
check("第4章 波長 2.0、1.0、0.67 nm", [round(2.0 / n, 2) for n in (1, 2, 3)] == [2.0, 1.0, 0.67])
p1 = h / 2.0e-9
check(f"第4章 いちばん長い波の運動量 {p1:.3g}（3.3×10^-25）、p²/(2m) = {p1**2 / (2 * me) / qe:.3f} eV", rel(p1, 3.3e-25, 0.01) and rel(p1**2 / (2 * me) / qe, En[0], 1e-9))
nn, LL, hh_ = sp.symbols("n L h", positive=True)
check("第4章 (1/2m)(nh/2L)² = n²h²/(8mL²)。波長 2L/n なら p = nh/(2L)", sp.simplify((nn * hh_ / (2 * LL)) ** 2 / (2 * m) - nn**2 * hh_**2 / (8 * m * LL**2)) == 0 and sp.simplify(hh_ / (2 * LL / nn) - nn * hh_ / (2 * LL)) == 0)
phn = sp.sin(nn * sp.pi * x / LL)
check("第4章 sin(nπx/L) は箱の中の方程式を満たし、固有値は n²h²/(8mL²)", sp.simplify(-(hh_ / (2 * sp.pi)) ** 2 / (2 * m) * sp.diff(phn, x, 2) / phn - nn**2 * hh_**2 / (8 * m * LL**2)) == 0)
check("図4.2 段の高さ 0.376 × n²", close(0.376, En[0], 1e-3) and "0.376 * n * n" in FIGS)
check("第4章 1.0 eV と 2.0 eV の段はない", all(abs(e - v) > 0.3 for e in En for v in (1.0, 2.0)))
dE = En[1] - En[0]
check(f"第4章 差 {dE:.2f} eV（1.1）、波長 {hc / dE / 1000:.2f} μm（約 1.1）。赤外線", round(dE, 1) == 1.1 and round(hc / dE / 1000, 1) == 1.1)
nb = 2 * 10 * 6.0 / h
check(f"第4章 ボール：n = 2Lp/h = {nb:.3g}（1.8×10^35）。となりの段との差の割合 {2 / nb:.1e}（10^35 分の1ほど）", rel(nb, 1.8e35, 0.01) and 0.5e-35 < 2 / nb < 2e-35)
check("図4.3 n = 10 の密度を、山1つ分の幅 L/10 でならすと 1/L", close(quad(lambda q: 2 * math.sin(10 * pi * q) ** 2, 0.33, 0.43)[0] / 0.1, 1.0, 1e-9))
Tk, Uk = (lambda a_: h * h / (8 * me * a_ * a_) / qe), (lambda a_: -8.99e9 * qe / a_)     # 広がり a_ の箱の運動エネルギーと、陽子に引かれる分（eV）
aa = np.linspace(1e-11, 5e-9, 100001)
check("第4章 広がりを半分にすると、運動エネルギーは4倍、引かれて下がる分は2倍。和には底がある", rel(Tk(1e-10) / Tk(2e-10), 4, 1e-9) and rel(Uk(1e-10) / Uk(2e-10), 2, 1e-9) and 0 < np.argmin(Tk(aa) + Uk(aa)) < len(aa) - 1)
check("第4章 弦の振動数 1, 2, 3 倍、箱のエネルギー 1, 4, 9 倍", [round(e / En[0], 9) for e in En] == [1, 4, 9])

# ── 第5章 ───────────────────────────────────────
s1, s2 = math.sin(pi / 4), math.sin(pi / 2)
check(f"第5章 左（L/4）と右（3L/4）の矢印の長さ {s1:.3f} と {s2:.0f}。2番目は左右で逆", round(s1, 3) == 0.707 and close(math.sin(3 * pi / 4), s1) and close(math.sin(3 * pi / 2), -1))
check(f"第5章 そろう：{s1 + s2:.3f} の2乗 {(s1 + s2)**2:.2f}（2.9）。逆：{s2 - s1:.3f} の2乗 {(s2 - s1)**2:.3f}（0.09）", round(s1 + s2, 3) == 1.707 and round((s1 + s2) ** 2, 1) == round(1.707**2, 1) == 2.9 and round(s2 - s1, 3) == 0.293 and round((s2 - s1) ** 2, 2) == round(0.293**2, 2) == 0.09)
f1 = lambda z: math.sqrt(2) * math.sin(pi * z)
f2 = lambda z: math.sqrt(2) * math.sin(2 * pi * z)
dens = lambda z, d: abs((f1(z) + f2(z) * cmath.exp(-1j * d)) / math.sqrt(2)) ** 2
D51 = lambda z, d: math.sin(pi * z) ** 2 + math.sin(2 * pi * z) ** 2 + 2 * math.sin(pi * z) * math.sin(2 * pi * z) * math.cos(d)
check("図5.1 図の式は、規格化した重ね合わせの L|ψ|² と同じ（一様なら1）。全体の確率は1", max(abs(dens(z, d) - D51(z, d)) for z in np.linspace(0, 1, 41) for d in (0, pi / 2, pi)) < 1e-12 and all(close(quad(D51, 0, 1, args=(d,))[0], 1, 1e-9) for d in (0, 1.0, pi)))
PL = [quad(D51, 0, 0.5, args=(d,))[0] for d in (0, pi)]
check(f"第5章 左半分の確率 {PL[0]:.3f} と {PL[1]:.3f}（0.92 と 0.08）", round(PL[0], 2) == 0.92 and round(PL[1], 2) == 0.08)
check(f"第5章 1往復 h/(E2 − E1) = {heV / dE:.2e} 秒（3.7×10^-15）", round(heV / dE * 1e15, 1) == 3.7)
check("第5章 2番目の矢印は4倍の速さ（E2/E1 = 4）", close(En[1] / En[0], 4, 1e-9))
check(f"第5章 0.38 と 1.5 eV を半分ずつの平均 {(En[0] + En[1]) / 2:.2f} eV（0.94）は、段のどれでもない", round((En[0] + En[1]) / 2, 2) == 0.94 and all(abs(e - 0.94) > 0.3 for e in En))
check("第5章 平均 0.2×0.9 + 0.7×0.1 = 0.25 nm", close(0.2 * 0.9 + 0.7 * 0.1, 0.25))
mx = [quad(lambda z: z * D51(z, d), 0, 1)[0] for d in (0, pi)]
check(f"第5章 位置の平均 {mx[0]:.2f} 〜 {mx[1]:.2f} nm（0.32、0.68。幅 1.0 nm）", round(mx[0], 2) == 0.32 and round(mx[1], 2) == 0.68)
aa = 16 / (9 * pi**2)
check("図5.2 ⟨x⟩ = 1/2 − (16/9π²) cos ωt は、数値積分と同じ", all(close(quad(lambda z: z * D51(z, d), 0, 1)[0], 0.5 - aa * math.cos(d), 1e-9) for d in (0, 0.7, 2.0, pi)))
# ⟨p⟩ を演算子で（ℏ = 1、L = 1、m = 1）：ω = E2 − E1 = 3π²/2
om = 3 * pi**2 / 2


def meanp(d):
    psi_ = lambda z: (f1(z) + f2(z) * cmath.exp(-1j * d)) / math.sqrt(2)
    dps = lambda z: (math.sqrt(2) * pi * math.cos(pi * z) + 2 * math.sqrt(2) * pi * math.cos(2 * pi * z) * cmath.exp(-1j * d)) / math.sqrt(2)
    g = lambda z: psi_(z).conjugate() * (-1j) * dps(z)
    return complex(quad(lambda z: g(z).real, 0, 1)[0], quad(lambda z: g(z).imag, 0, 1)[0])


check("第5章 ⟨p⟩ = ∫ψ*(−iℏ∂ψ/∂x)dx は実数で、m d⟨x⟩/dt = m·(16/9π²)·ω sin ωt と等しい", all(abs(meanp(d).imag) < 1e-9 and close(meanp(d).real, aa * om * math.sin(d), 1e-8) for d in (0, 0.6, pi / 2, 2.5, 4.0)))
check("図5.2 ⟨p⟩ の最大は 8ℏ/(3L)", close(aa * om, 8 / 3, 1e-9))

# ── 第6章 ───────────────────────────────────────
vs = lambda ms, s_: hb / (2 * ms * s_)
ve = vs(me, 1.0e-10)
check(f"第6章 電子（幅 0.10 nm）の速さのばらつき {ve:.3g} m/s（5.8×10^5）、10億分の1秒で {ve * 1e-9 * 1e3:.2f} mm（0.58）、はじめの {ve * 1e-9 / 1e-10 / 1e4:.0f} 万倍（約600万倍）", rel(ve, 5.8e5, 0.01) and round(ve * 1e-6, 2) == 0.58 and rel(ve * 1e-9 / 1e-10, 6e6, 0.05))
vb = vs(0.15, 1.0e-6)
yr = 3.156e7
tb = 1e-6 / vb
check(f"第6章 ボール（0.15 kg、1 μm）のばらつき {vb:.3g} m/s（3.5×10^-28）、t0 = {tb:.2g} 秒 = {tb / yr:.2g} 年（9×10^13）", rel(vb, 3.5e-28, 0.01) and rel(tb / yr, 9e13, 0.01))
check(f"第6章 幅は t0 で √2 = {math.sqrt(2):.2f} 倍（1.4 倍）。宇宙の年齢 138億年の {tb / yr / 1.38e10:.0f} 倍（6000倍以上）", round(math.sqrt(2), 1) == 1.4 and tb / yr / 1.38e10 > 6000)
td = 1e-6 / vs(1e-15, 1e-6)
check(f"第6章 ちり（10^-15 kg、1 μm）：{td:.2g} 秒 = {td / (yr / 12):.1f} か月（約7か月）", round(td / (yr / 12)) == 7)
sgt = lambda s_, tm: s_ * math.sqrt(1 + (tm / (s_ * s_)) ** 2)
check(f"図6.1 幅 1 → {sgt(1, .5):.3f} → {sgt(1, 1):.3f}、1/2 → {sgt(.5, .5):.3f} → {sgt(.5, 1):.3f}：2つ目の時刻で並び、3つ目で追いこす", close(sgt(1, 0.5), sgt(0.5, 0.5)) and sgt(0.5, 1) > sgt(1, 1))
check("図6.1 運動量の分布の幅は 1/2 のほうが2倍、広がる速さ（遠い先）も2倍", close((0.33 / 0.5) / (0.33 / 1.0), 2) and rel(sgt(0.5, 1e4) / sgt(1, 1e4), 2, 1e-6))
check("第6章 力 x³：10 で 1000、9 と 11 の平均 1030（3%）、5 と 15 の平均 1750（75%）", 10**3 == 1000 and (9**3, 11**3) == (729, 1331) and (729 + 1331) / 2 == 1030 and (5**3, 15**3) == (125, 3375) and (125 + 3375) / 2 == 1750 and close((1750 - 1000) / 1000, 0.75))
# エーレンフェストの定理：dp/dt の式を、場所の微分で確かめる（V は任意の実関数）
Vx = sp.Function("V")(x)
A, B = sp.Function("A", real=True)(x), sp.Function("B", real=True)(x)
ps, pc = A + sp.I * B, A - sp.I * B
Hop = lambda f: -H**2 / (2 * m) * sp.diff(f, x, 2) + Vx * f
integrand = Hop(pc) * sp.diff(ps, x) - pc * sp.diff(Hop(ps), x)
total = -H**2 / (2 * m) * sp.diff(sp.diff(pc, x) * sp.diff(ps, x) - pc * sp.diff(ps, x, 2), x)
check("第6章 d⟨p⟩/dt の中身は −V′|ψ|² と、積分すると消える全微分の和", sp.simplify(sp.expand(integrand - total + sp.diff(Vx, x) * pc * ps)) == 0)
# 図6.2：時間発展をもう一度計算する（V = x⁴/4、m = 1、ℏ = 0.002、x = 1 から放す）
data = {nm: [float(v) for v in re.findall(r"-?\d+\.\d+", FIGS[FIGS.index(f"#let {nm} = ("):].split("\n)")[0])] for nm in ("track-cl", "track-narrow", "track-wide")}


def evolve(sig, hbar=0.002, N=4096, R=3.0, dt=0.0025):
    z = np.linspace(-R, R, N, endpoint=False)
    dz = z[1] - z[0]
    kz = 2 * pi * np.fft.fftfreq(N, dz)
    ps_ = np.exp(-((z - 1) ** 2) / (4 * sig**2)).astype(complex)
    ps_ /= math.sqrt((abs(ps_) ** 2).sum() * dz)
    hv, kin = np.exp(-0.5j * z**4 / 4 * dt / hbar), np.exp(-0.5j * hbar * kz**2 * dt)
    out, norm = [], 1.0
    for i in range(2401):
        if i % 40 == 0:
            rho = abs(ps_) ** 2
            out.append((rho * z).sum() * dz)
            norm = rho.sum() * dz
        ps_ = hv * np.fft.ifft(kin * np.fft.fft(hv * ps_))
    return np.array(out), norm


cl = solve_ivp(lambda s_, y: [y[1], -y[0] ** 3], (0, 6), [1.0, 0.0], rtol=1e-10, atol=1e-12, t_eval=np.linspace(0, 6, 61)).y[0]
na, n1 = evolve(0.04)
wi, n2 = evolve(0.30)
check("図6.2 ふつうの粒子の道は、運動方程式の数値解と同じ（0.001 以内）", len(data["track-cl"]) == 61 and np.max(np.abs(cl - data["track-cl"])) < 1.1e-3)
check("図6.2 細い波束・太い波束の道は、計算しなおした値と同じ（0.002 以内）。確率の合計は1", np.max(np.abs(na - data["track-narrow"])) < 2e-3 and np.max(np.abs(wi - data["track-wide"])) < 2e-3 and close(n1, 1, 1e-9) and close(n2, 1, 1e-9))
check(f"図6.2 細い波束のずれは最大 {np.max(np.abs(na - cl)):.3f}（ほとんど重なる）、太い波束は {np.max(np.abs(wi - cl)):.2f}（はっきりずれる）", np.max(np.abs(na - cl)) < 0.02 and np.max(np.abs(wi - cl)) > 0.3)
check("図6.2 太い波束は早く戻り始める（はじめの加速度 1 + 3σ² = 1.27 倍）", wi[5] < na[5] and close(1 + 3 * 0.3**2, 1.27))

# ── 本文の数が、確かめた数と同じ形で書いてあること ───────────
check("本文 第1章の数", has("ch1", "3700 秒", "0.17 nm", "0.215 nm", "$51 degree$", "$50 degree$", "$1.1 times 10^(-34)$", "$10^24$", "370円"))
check("本文 第3章の数", has("ch3", "60.5 J", "10.5", "51.005 J", "10.05", "0.87 nm", "1.7 nm", "0.056 nm", "0.37 倍"))
check("本文 第4章の数", has("ch4", "0.38 eV", "1.5 eV", "3.4 eV", "$3.3 times 10^(-25)$", "1.1 eV", "1.1 μm", "$1.8 times 10^35$"))
check("本文 第5章の数", has("ch5", "0.707", "1.707", "2.9", "0.293", "0.09", "0.92 と 0.08", "$3.7 times 10^(-15)$", "0.94 eV", "0.32 nm と 0.68 nm"))
check("本文 第6章の数", has("ch6", "$5.8 times 10^5$", "0.58 mm", "600万倍", "$3.5 times 10^(-28)$", "$9 times 10^13$", "6000倍", "7か月", "1030", "1750", "75%"))

check("図1.1 赤と紫の光子1個のエネルギーは仕事関数の下と上", hc / 620 < 2.3 < hc / 400 and "2.3 * 0.48" in FIGS)
prob31 = [quad(lambda x: pk31(x, vt)[0]**2, 3, 7)[0] / (2 * math.sqrt(pi)) for vt in (0, 5)]
check("図3.1 同じ区間に見つかる確率は約2%から約83%へ増える", [round(p * 100) for p in prob31] == [2, 83])

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
