#!/usr/bin/env python3
"""読み物第18巻「静電場Ⅱ」の検算。本文の式と数値、図の曲線・流線のもとの式と図に書いた数を、
本文とは独立に SymPy と数値で確かめる。図の式は readers/r18/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r18/checks/check_r18.py   （各行が OK なら合格）"""
import math
import pathlib
import re

import sympy as sp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, rel=1e-9):
    return abs(float(a) - float(b)) <= rel * max(1e-300, abs(float(b)))


def sig(x, n):
    """x を有効数字 n けたに丸めた値"""
    return float(f"{float(x):.{n - 1}e}")


def is0(e):
    return sp.simplify(sp.expand(e)) == 0


EPS0 = 8.854e-12
KE = 8.99e9       # 1/(4πε0)
E_CH = 1.602e-19
G = 9.8
nC = 1e-9
k9 = 9.0          # 「1 nC、1 m、9 V」

HERE = pathlib.Path(__file__).resolve().parent.parent
FIG = (HERE / "figs.typ").read_text()
TXT = {n: (HERE / f"{n}.typ").read_text() for n in ("intro", "ch1", "ch2", "ch3", "ch4", "ch5", "outro", "words")}

# ── 全体で使う数 ───────────────────────────────────────
check("1 nC は 1 m 離れたところにおよそ 9 V（8.99e9 × 1e-9 = 8.99）", sig(KE * nC, 1) == 9 and abs(KE * nC - 9) < 0.02)
check("1/(4πε0) = 8.99e9", sig(1 / (4 * math.pi * EPS0), 3) == 8.99e9)

# ── はじめに・おわりに ─────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", FIG))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"図0.2 章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5])
used = sorted(set(re.findall(r"#zu\(\[(\d\.\d)\]", "".join(TXT.values())) + re.findall(r"zu\(\[(\d\.\d)\]", TXT["outro"])))
check(f"図の番号が章ごとに連番（{len(used)} 枚）", used == ["0.1", "0.2", "1.1", "1.2", "1.3", "1.4", "2.1", "2.2", "2.3", "2.4", "3.1", "3.2", "4.1", "4.2", "4.3", "5.1", "5.2"])
for n, t in TXT.items():
    refs = set(re.findall(r"図(\d\.\d)", t))
    own = set(re.findall(r"zu\(\[(\d\.\d)\]", t))
    if own:
        check(f"{n}：置いた図 {sorted(own)} を本文で触れている", own <= refs)

# ── 第1章 ─────────────────────────────────────────────
sig100 = EPS0 * 100
check("第1章 100 V/m を打ち消す面電荷密度 8.9e-10 C/m²", sig(sig100, 2) == 8.9e-10)
ne = sig100 * 1e-4 / E_CH
check(f"第1章　電子の数は 1 cm² あたり約55万個（{ne:.3g}）", sig(ne, 2) == 5.5e5)
nat = 2 / (0.361e-9) ** 2 * 1e-4   # 銅の (100) 面：一辺 0.361 nm の正方形に2個
check(f"第1章　表面の原子は 1 cm² におよそ1000兆個（銅の面で {nat:.2g}）", 0.5e15 < nat < 2e15)
check("図1.1 途中：100 − 60 = 40 V/m。矢印の長さ 1.0、0.4、0 cm、印の数 0、3、5 が打ち消した分 0、60、100 に比例",
      100 - 60 == 40 and [(100 - x) / 100 for x in (0, 60, 100)] == [1.0, 0.4, 0.0] and [5 * x / 100 for x in (0, 60, 100)] == [0, 3, 5]
      and "(0, 1.0, 0," in FIG and "(1, 0.4, 3," in FIG and "(2, 0.0, 5," in FIG)
half = 100 / 2
right_others = 100 - half            # 外から右へ 100、左の負の面が左へ 50
left_others = 100 - half             # 外から右へ 100、右の正の面が左へ 50
check("図1.2 この面の分 ±50、ほかの分 +50 → 中 0、外 100 V/m", right_others == 50 and -half + right_others == 0 and half + right_others == 100)
check("第1章 σ/(2ε0) が 50 V/m、σ/ε0 が 100 V/m", close(sig100 / (2 * EPS0), 50) and close(sig100 / EPS0, 100))
# 空洞に +1 nC：壁 −1 nC、外側 +1 nC（合計0）
check("第1章　空洞に +1 nC：壁 −1 nC、外側の表面 +1 nC、箱全体は 0", 1 + (-1) == 0 and (-1) + 1 == 0)
# 図1.3左：q と2つの像で、外側の球面のポテンシャルが一定、球の全電荷0
a13 = 2.1
pot = [1 / math.hypot(math.cos(t) + a13, math.sin(t)) - (1 / a13) / math.hypot(math.cos(t) + 1 / a13, math.sin(t)) + (1 / a13) for t in [i * math.pi / 12 for i in range(13)]]
check("図1.3 左：3つの電荷で、球の表面のポテンシャルが一定（1/a）", max(pot) - min(pot) < 1e-12 and close(pot[0], 1 / a13))
# 誘導電荷の符号の境目が、描いた印の向きと合うか（外向きの電場の符号）
def en13(t):
    x, y = math.cos(t), math.sin(t)
    s = 0
    for cx, q in ((-a13, 1), (-1 / a13, -1 / a13), (0, 1 / a13)):
        dx, dy = x - cx, y
        r3 = (dx * dx + dy * dy) ** 1.5
        s += q * (dx * x + dy * y) / r3
    return s
check("図1.3 左：− の印（140°〜220°）で電場は内向き、＋の印（−60°〜60°）で外向き", all(en13(math.radians(d)) < 0 for d in (140, 158, 172, 188, 202, 220)) and all(en13(math.radians(d)) > 0 for d in (-60, -36, -12, 12, 36, 60)))
check("図1.3 左は球に入る流線4本と出る流線4本、右は壁の − 7個と外側の ＋ 7個（電荷の合計が 0 と合う）",
      "for an in (-54deg, -18deg, 18deg, 54deg)" in FIG and "for k in range(7) { let an = 360deg / 7 * k;" in FIG and "for an in (-20deg, 5deg, 30deg, 55deg, 80deg, 150deg, 250deg)" in FIG)
check("第1章　半径 10 cm の球：1、2、3 nC で 90、180、270 V", [round(k9 * q / 0.1) for q in (1, 2, 3)] == [90, 180, 270])
check("第1章　球の静電容量 1 nC / 90 V = 約 11 pF（4πε0R とも同じ）", sig(nC / 90, 2) == 1.1e-11 and sig(4 * math.pi * EPS0 * 0.1, 2) == 1.1e-11)
check("図1.4 2つの水そうの水の量は同じ（底 1.75・4.0、高さは 2.8 ÷ 底）", "2.8 / 1.75" in FIG and "2.8 / 4.0" in FIG and close(1.75 * 2.8 / 1.75, 4.0 * 2.8 / 4.0))
A, d = 0.01, 0.885e-3
Eplate = (nC / A) / EPS0
check("第1章 10 cm 四方・0.885 mm・1 nC：電場 1.13e4 V/m、差 10 V、100 pF", sig(Eplate, 3) == 1.13e4 and sig(Eplate * d, 3) == 10.0 and sig(EPS0 * A / d, 3) == 1.0e-10)

# ── 第2章 ─────────────────────────────────────────────
C = EPS0 * A / d
steps = [((10 * k) + (10 * (k + 1))) / 2 * 1 for k in range(4)]   # nC × 平均の V = nJ
check("第2章 1 nC ずつ4回：5、15、25、35 nJ、合計 80 nJ = QV/2（4 nC × 40 V / 2）", steps == [5, 15, 25, 35] and sum(steps) == 80 == 4 * 40 / 2 and 4 * 40 == 160)
q_ = sp.symbols("q", nonnegative=True)
check("図2.1 直線 V = 10Q の下の帯の面積が 5、15、25、35", [sp.integrate(10 * q_, (q_, n, n + 1)) for n in range(4)] == [5, 15, 25, 35] and "#let V21(q) = 10 * q" in FIG)
e0, As, Es, ds = sp.symbols("epsilon0 A E d", positive=True)
check("第2章　組み立て：QV/2 = (ε0AE)(Ed)/2 = (ε0/2)E²(Ad)", is0((e0 * As * Es) * (Es * ds) / 2 - e0 / 2 * Es**2 * As * ds))
E40 = 40 / d
u40 = EPS0 * E40**2 / 2
check("第2章 40 V / 0.885 mm = 4.5e4 V/m、密度 9.0e-3 J/m³、体積 8.85e-6 m³、積 80 nJ", sig(E40, 2) == 4.5e4 and sig(u40, 2) == 9.0e-3 and close(A * d, 8.85e-6) and sig(u40 * A * d, 2) == 8.0e-8)
check("第2章 3つの電荷の組は3つ", math.comb(3, 2) == 3)
r, R, Q = sp.symbols("r R Q", positive=True)
Eout = Q / (4 * sp.pi * e0 * r**2)
Uout = sp.integrate(e0 / 2 * Eout**2 * 4 * sp.pi * r**2, (r, R, sp.oo))
check("第2章　金属球：電場で数えたエネルギー = QV/2 = Q²/(8πε0R)", is0(Uout - Q * (Q / (4 * sp.pi * e0 * R)) / 2))
check("第2章 1 nC、90 V で 45 nJ", 1 * 90 / 2 == 45)
rr = sp.symbols("rho", positive=True)
frac = sp.simplify(sp.integrate(e0 / 2 * Eout**2 * 4 * sp.pi * r**2, (r, R, rr)) / Uout)
f_ = [frac.subs({R: 10, rr: x}) for x in (20, 40, 100)]
check("図2.2 20、40、100 cm までに 50、75、90%（帯は 50、25、15、残り 10%）", f_ == [sp.Rational(1, 2), sp.Rational(3, 4), sp.Rational(9, 10)])
check("第2章　左右の面を引く電場はどちらも右向き 50 V/m → ＋は右、−は左（どちらも外向き）", right_others == left_others == 50 and (+1) * right_others > 0 and (-1) * left_others < 0)
sg_ = sp.symbols("sigma", real=True)
check("第2章　面積あたりの力 σ × σ/(2ε0) = σ²/(2ε0) = ε0E²/2（E = |σ|/ε0）", is0(sg_ * sg_ / (2 * e0) - e0 / 2 * (sg_ / e0) ** 2))
f_br = EPS0 * (3e6) ** 2 / 2
check("第2章 3e6 V/m でおよそ 40 N/m²、約 4 kg の重さ", sig(f_br, 2) == 40 and sig(f_br / G, 1) == 4)
# 1% 広げる
U0 = 80.0
dUq = U0 * 1.01 - U0
Fq = dUq * 1e-9 / (0.01 * d)
check("第2章　電荷一定で1%広げる：80.8 nJ（+0.8）、動かした距離 8.85e-6 m、力 9.0e-5 N（9 mg の重さ）", close(U0 * 1.01, 80.8) and close(0.01 * d, 8.85e-6) and sig(Fq, 2) == 9.0e-5 and sig(Fq / G * 1e6, 1) == 9)
check("第2章　同じ力が (σ²/2ε0)A からも出る", sig((4 * nC / A) ** 2 / (2 * EPS0) * A, 2) == 9.0e-5)
Uv = U0 / 1.01
qback = 4 - 4 / 1.01
batt = qback * 40
hand = batt - (U0 - Uv)
check("第2章　差を一定で1%広げる：79.2 nJ（約 −0.8）、戻る電荷 0.04 nC、電池へ 1.6 nJ、手 0.8 nJ", round(Uv, 1) == 79.2 and round(qback, 2) == 0.04 and round(batt, 1) == 1.6 and round(hand, 1) == 0.8 and round(U0 - Uv, 1) == 0.8)
x, V, Qs = sp.symbols("x V Q_s", positive=True)
Cx = e0 * As / x
F1 = -sp.diff(Qs**2 / (2 * Cx), x)
F2 = sp.diff(Cx * V**2 / 2, x).subs(V, Qs / Cx)
check("第2章 2つの数え方の力は同じ −Q²/(2ε0A)", is0(F1 - F2) and is0(F1 + Qs**2 / (2 * e0 * As)))
check("図2.4 帯の太さはエネルギーに比例（0.8 と 1.6）", "y, 0.8, c.purple)" in FIG and "y, 1.6, c.purple)" in FIG and "let h = e * 0.2" in FIG)

# ── 第3章 ─────────────────────────────────────────────
check("第3章　真下：+90 V と −90 V、面にそって 10 cm：約 14 cm で ±64 V", k9 / 0.1 == 90 and round(math.hypot(10, 10)) == 14 and round(k9 / math.hypot(0.1, 0.1)) == 64)
X, Y, Z, D = sp.symbols("X Y Z D", positive=True)
phi_im = 1 / sp.sqrt(X**2 + Y**2 + (Z - D) ** 2) - 1 / sp.sqrt(X**2 + Y**2 + (Z + D) ** 2)
check("第3章　像のポテンシャルは面の上（Z = 0）で 0", is0(phi_im.subs(Z, 0)))
s = sp.symbols("s", nonnegative=True)
sigma_s = -D / (2 * sp.pi * (s**2 + D**2) ** sp.Rational(3, 2))      # q = 1
check("第3章　面の電荷：−ε0 ∂φ/∂z = −D/(2π(s²+D²)^{3/2})、真下でいちばん濃く、合計 −1", is0(sp.simplify(-sp.diff(phi_im, Z).subs(Z, 0).subs({X: s, Y: 0}) / (4 * sp.pi) - sigma_s))
      and sp.simplify(sp.integrate(sigma_s * 2 * sp.pi * s, (s, 0, sp.oo))) == -1 and all(abs(sigma_s.subs({D: 1, s: v}).evalf()) < abs(sigma_s.subs({D: 1, s: 0}).evalf()) for v in (0.5, 1, 2)))
check("第3章 20 cm 離れた −1 nC に引かれる力およそ 2.2e-7 N", sig(KE * nC**2 / 0.2**2, 2) == 2.2e-7)
Q0 = -(k9 / 0.4) * 0.1 / k9
check("第3章　球の中心：+1 nC（40 cm）から 22.5 V、表面の電荷の合計 −0.25 nC", close(k9 / 0.4, 22.5) and close(Q0, -0.25) and close(k9 * Q0 / 0.1, -22.5))
b = 10**2 / 40
qp = -10 / 40
check("第3章　像：中心から 2.5 cm、−0.25 nC", b == 2.5 and qp == -0.25)
check("第3章　近い点：30 cm で 30 V、像まで 7.5 cm で −30 V", close(k9 / 0.30, 30) and close(10 - b, 7.5) and close(k9 * qp / 0.075, -30))
check("第3章　遠い点：50 cm で 18 V、像まで 12.5 cm で −18 V", close(k9 / 0.50, 18) and close(10 + b, 12.5) and close(k9 * qp / 0.125, -18))
mx = max(abs(k9 / math.hypot(0.4 - 0.1 * math.cos(t), 0.1 * math.sin(t)) + k9 * qp / math.hypot(0.025 - 0.1 * math.cos(t), 0.1 * math.sin(t))) for t in [i * math.pi / 50 for i in range(51)])
check(f"第3章　球の表面のどの点でも打ち消し合う（いちばん大きいずれ {mx:.1e} V）", mx < 1e-9)
a, th = sp.symbols("a theta", positive=True)
r1 = R**2 + a**2 - 2 * a * R * sp.cos(th)
r2 = R**2 + (R**2 / a) ** 2 - 2 * (R**2 / a) * R * sp.cos(th)
check("第3章 b = R²/a、q' = −(R/a)q：r2² = (R/a)² r1²", is0(r2 - (R / a) ** 2 * r1))
check("図3.2 右：中心から 12.5 cm で像は −0.8 nC、8 cm", 10 / 12.5 == 0.8 and 100 / 12.5 == 8 and "one(8.5, 1.25" in FIG and "one(0, 4," in FIG)
check("第3章　電荷0の球：中心の像 +0.25 nC、表面は 22.5 V で一定、像の合計 0、引く像のほうが近い（37.5 < 40 cm）", close(k9 * 0.25 / 0.1, 22.5) and 0.25 + qp == 0 and 40 - b == 37.5 < 40)
F0 = qp / 0.375**2 + 0.25 / 0.4**2
check("第3章　電荷0の球と電荷は引き合う（合計の力が負）", F0 < 0)

# ── 第4章 ─────────────────────────────────────────────
near, far, side = k9 / 0.9, k9 / 1.1, k9 / math.hypot(1, 0.1)
check("第4章 10.00、8.18、8.96 V（くわしくは 8.955 V）", round(near, 2) == 10.00 and round(far, 2) == 8.18 and round(side, 2) == 8.96 and round(side, 3) == 8.955)
check("第4章 6つの平均 9.00 V（丸めた数でも同じ）", round((near + far + 4 * side) / 6, 2) == 9.00 and round((10.00 + 8.18 + 8.96 * 4) / 6, 2) == 9.00)
check("第4章 +1.00、−0.82、差し引き 0.18、横は約 0.045 V ずつ低い", round(near - 9, 2) == 1.00 and round(9 - far, 2) == 0.82 and round(near + far - 18, 2) == 0.18 and round(9 - side, 3) == 0.045 and round(4 * (9 - side), 2) == 0.18)
check("第4章 6つの点だけでは、ごくわずかなずれが残る（1e-4 V より大きく 1e-3 V より小さい）", 1e-4 < abs((near + far + 4 * side) / 6 - 9) < 1e-3)
t = sp.symbols("t", real=True)
Lq, rs = sp.symbols("L r_s", positive=True)
# 球面の平均：中心から L の点電荷。u = cosθ で積分する（r_s < L）
avg = sum(9 / math.sqrt(1 + 0.01 - 0.2 * (-1 + (i + 0.5) / 2000 * 2)) for i in range(4000 // 2)) / 2000
check(f"第4章　球面全体の平均は中心の値と同じ（数値で {avg:.6f} V）", abs(avg - 9) < 1e-5)
check("第4章 2つの電荷のまん中：18 V、近づくと 18.18 V、横は 17.91 V", 9 + 9 == 18 and round(near + far, 2) == 18.18 and round(2 * side, 2) == 17.91 and round(2 * 8.955, 2) == 17.91)
hx, hy = sp.symbols("h_x h_y")
H = hx**2 - hy**2
check("図4.2 膜の形 X² − Y² は平面のラプラス方程式を満たし、X の向きに谷、Y の向きに山", sp.diff(H, hx, 2) + sp.diff(H, hy, 2) == 0 and sp.diff(H, hx, 2) > 0 > sp.diff(H, hy, 2) and "#let H42(x, y) = x * x - y * y" in FIG)
u_, l_ = 0.0, 0.0
seq = [(u_, l_)]
for _ in range(60):
    u_, l_ = (100 + u_ + l_ + 0) / 4, (u_ + l_ + 0 + 0) / 4
    seq.append((u_, l_))
check("第4章　緩和法：上 25、31.25、34.4、35.9、下 0、6.25、9.4、10.9", [seq[1][0], seq[2][0]] == [25, 31.25] and [round(seq[i][0], 1) for i in (3, 4)] == [34.4, 35.9] and [seq[1][1], seq[2][1]] == [0, 6.25] and [round(seq[i][1], 1) for i in (3, 4)] == [9.4, 10.9])
check("第4章　行き先 37.5 と 12.5 V（となりの平均とちょうど同じ）", close(seq[-1][0], 37.5) and close(seq[-1][1], 12.5) and (100 + 37.5 + 12.5 + 0) / 4 == 37.5 and (37.5 + 12.5) / 4 == 12.5)
check("図4.3 描いた値", "#let G43 = ((0, 0), (25, 0), (31.25, 6.25), (37.5, 12.5))" in FIG)
exact = sum(400 / (n * math.pi) * math.sin(n * math.pi / 3) * math.sinh(n * math.pi * 2 / 3) / math.sinh(n * math.pi) for n in range(1, 60, 2))


def fine(N):
    """1辺を 3N に分けた格子の、同じ点の値（緩和法。新しい値をすぐ使い、行きすぎも入れて速くする）"""
    n = 3 * N
    g = [[0.0] * (n + 1) for _ in range(n + 1)]
    for i in range(1, n):
        g[n][i] = 100.0
    w = 2 / (1 + math.sin(math.pi / n))
    for _ in range(12 * n):
        for j in range(1, n):
            for i in range(1, n):
                g[j][i] += w * ((g[j + 1][i] + g[j - 1][i] + g[j][i + 1] + g[j][i - 1]) / 4 - g[j][i])
    return g[2 * N][N]


g2, g8 = fine(2), fine(8)
check(f"第4章　格子を細かくすると 38.1 V に近づく（級数 {exact:.3f}、2倍の細かさ {g2:.3f}、8倍 {g8:.3f}）", round(exact, 1) == 38.1 and abs(g8 - exact) < abs(g2 - exact) < abs(37.5 - exact) and abs(g8 - exact) < 0.05)

# ── 第5章 ─────────────────────────────────────────────


def one(r_):
    return k9 / r_


def two(r_):
    return k9 / (r_ - 0.01) - k9 / r_


def three(r_):
    return k9 / (r_ - 0.01) + k9 / (r_ + 0.01) - 2 * k9 / r_


check("図5.1 10 cm：90、10、1.8 V", round(one(0.1)) == 90 and round(two(0.1), 6) == 10 and round(three(0.1), 1) == 1.8)
check("図5.1 1 m：9.0、0.091、0.0018 V", one(1) == 9 and round(two(1), 3) == 0.091 and round(three(1), 4) == 0.0018)
rat = [f(1) / f(0.1) for f in (one, two, three)]
check(f"図5.1 比 1/10、約 1/100、約 1/1000（1/{1 / rat[0]:.1f}、1/{1 / rat[1]:.0f}、1/{1 / rat[2]:.0f}）", close(rat[0], 0.1) and sig(1 / rat[1], 1) == 100 and sig(1 / rat[2], 1) == 1000)
alt3 = lambda r_: k9 / (r_ + 0.01) + k9 / r_ - 2 * k9 / (r_ - 0.01)   # 同じ3つの電荷を +1、+1、−2 の順に
check(f"第5章　決め手は並べ方：+1、+1、−2 の順なら約 1/100（1/{alt3(0.1) / alt3(1):.0f}）", 90 < alt3(0.1) / alt3(1) < 120)
check("第5章 100 + 82 − 180", round(k9 / 0.09) == 100 and round(k9 / 0.11) == 82 and round(2 * k9 / 0.1) == 180)
sidev = 2 * k9 / math.hypot(0.1, 0.01) - 2 * k9 / 0.1
check("第5章　横から 10 cm：両はしまで 10.05 cm、約 −0.9 V", round(math.hypot(10, 1), 2) == 10.05 and round(sidev, 1) == -0.9)
# 多重極展開の3つの項：3つ並びの4重極の項 q d²(3cos²θ − 1)/r³
eps = sp.symbols("epsilon", positive=True)
c_ = sp.symbols("c", real=True)
exact3 = 1 / sp.sqrt(1 - 2 * eps * c_ + eps**2) + 1 / sp.sqrt(1 + 2 * eps * c_ + eps**2) - 2
check("第5章 +、−2、+ の並びは、いちばん低い項が 1/r³ の 3cos²θ − 1", is0(sp.series(exact3, eps, 0, 3).removeO() - eps**2 * (3 * c_**2 - 1)))
E0, p_ = sp.symbols("E_0 p", positive=True)
phi = -E0 * (r - R**3 / r**2) * sp.cos(th)
lap = sp.diff(r**2 * sp.diff(phi, r), r) / r**2 + sp.diff(sp.sin(th) * sp.diff(phi, th), th) / (r**2 * sp.sin(th))
Er, Et = -sp.diff(phi, r), -sp.diff(phi, th) / r
check("第5章　球の外のポテンシャル：ラプラス方程式、表面で 0、遠くで −E0 r cosθ", is0(lap) and is0(phi.subs(r, R)) and sp.limit(phi + E0 * r * sp.cos(th), r, sp.oo) == 0)
num = {E0: 100, R: sp.Rational(1, 10)}
check("第5章　球を置く前：右の端 −10 V、左 +10 V、60° で −5 V（右へ 5 cm）、真上 0 V", [(-E0 * R * sp.cos(v)).subs(num) for v in (0, sp.pi, sp.pi / 3, sp.pi / 2)] == [-10, 10, -5, 0])
check("第5章　双極子の分：右の端 +10 V、60° で +5 V、真上 0 V、左の端 −10 V", [(E0 * R**3 / r**2 * sp.cos(v)).subs(r, R).subs(num) for v in (0, sp.pi / 3, sp.pi / 2, sp.pi)] == [10, 5, 0, -10])
check("図5.2 右の端：一様 100 ＋ 双極子 200 ＝ 300 V/m（10 V ÷ 10 cm × 2 = 200）", Er.subs(th, 0).subs(r, R).subs(num) == 300 and (-sp.diff(E0 * R**3 / r**2, r)).subs(r, R).subs(num) == 200 == 10 / sp.Rational(1, 10) * 2)
check("図5.2 真上の端：右へ 100 と左へ 100 で 0（E_θ、E_r とも 0）", is0(Et.subs(r, R)) and is0(Er.subs(r, R).subs(th, sp.pi / 2)) and (-sp.diff(E0 * R**3 / r**2 * sp.cos(th), th) / r).subs(r, R).subs(th, sp.pi / 2).subs(num) == 100)
# E_θ > 0 は真上で「左向き」（θ̂ は右の端から上へ回る向き）
check("第5章　表面の電荷 ε0E_r = 3ε0E0cosθ（両はしでいちばん濃く、真上と真下で 0）", is0(Er.subs(r, R) - 3 * E0 * sp.cos(th)))
check("第5章　球全体の電荷は 0（ε0E_r を球面で足す）", is0(sp.integrate(Er.subs(r, R) * 2 * sp.pi * R**2 * sp.sin(th), (th, 0, sp.pi))))
kq = sp.symbols("k_q", positive=True)
phiq = phi + kq / r - kq / R      # 電荷をもつ球。表面 0 V、遠くの電場、外に電荷なし、は同じように満たす
check("第5章 「球全体の電荷は0」がないと答えは1つに決まらない（電荷をもつ球の答えも、ほかの条件をすべて満たす）",
      is0(phiq.subs(r, R)) and sp.limit(sp.diff(phiq - phi, r), r, sp.oo) == 0 and is0(sp.diff(r**2 * sp.diff(phiq - phi, r), r)) and not is0(phiq - phi))
check("第5章　双極子モーメント 4πε0R³E0：p cosθ/(4πε0r²) が第2項と同じ", is0(4 * sp.pi * e0 * R**3 * E0 * sp.cos(th) / (4 * sp.pi * e0 * r**2) - E0 * R**3 * sp.cos(th) / r**2))
check("第5章　極の3倍は球の大きさによらない", is0(sp.diff(Er.subs(r, R).subs(th, 0), R)))
check("第5章　遠くの2つの電荷の像：(QR/D)(2R²/D) = 4πε0R³E0（Q = 2πε0D²E0）", is0((2 * sp.pi * e0 * D**2 * E0) * R / D * 2 * R**2 / D - 4 * sp.pi * e0 * R**3 * E0))
# 図5.2 の流線の式：双極子の r = L sin²θ は、双極子の電場にそっている
L = sp.symbols("L", positive=True)
rl = L * sp.sin(th) ** 2
check("図5.2 双極子の流線 r = L sin²θ（dr/r dθ = E_r/E_θ = 2cosθ/sinθ）", is0(sp.diff(rl, th) / rl - 2 * sp.cos(th) / sp.sin(th)))


def sphere_field(x_, y_, R_=0.6):
    r2_ = x_ * x_ + y_ * y_
    k_ = R_**3 / (r2_ * math.sqrt(r2_))
    return 1 + k_ * (3 * x_ * x_ / r2_ - 1), k_ * 3 * x_ * y_ / r2_


ph_n = sp.lambdify((r, th), [Er.subs({E0: 1, R: 0.6}), Et.subs({E0: 1, R: 0.6})])
okf = True
for x_, y_ in ((0.9, 0.3), (-0.7, 0.5), (0.1, 1.0), (-1.2, -0.4)):
    rr_, tt_ = math.hypot(x_, y_), math.atan2(y_, x_)
    er, et = ph_n(rr_, tt_)
    ex, ey = er * math.cos(tt_) - et * math.sin(tt_), er * math.sin(tt_) + et * math.cos(tt_)
    fx, fy = sphere_field(x_, y_)
    okf &= abs(ex - fx) < 1e-12 and abs(ey - fy) < 1e-12
check("図5.2 図の流線のもとの電場（sphere-field）が、本文の式と同じ", okf)

check("図2.3 直内で相殺し、直外で加わる", (-50+right_others,50+right_others) == (0,100))
check("図5.2 極と赤道の拡大図", all(math.isclose(100*math.hypot(*sphere_field(u,v)), field, abs_tol=1e-10)
      for u,v,field in ((.6,0,300),(-.6,0,300),(0,.6,0),(0,-.6,0))))

print("── すべて OK" if ok_all else "── NG があります")
raise SystemExit(0 if ok_all else 1)
