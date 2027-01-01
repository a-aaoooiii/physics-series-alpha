#!/usr/bin/env python3
"""読み物第19巻「静磁場」の検算。本文の式と数値、たとえの中の言い切り、図の曲線のもとの式と図に書いた数を、
SymPy と数値で確かめる。図の式は readers/r19/figs.typ と同じものを書き写している（図を直したら、ここも直す）。
流線のデータ（lines.json）は lines_r19.py で確かめる。
使い方: python3 -B ja/readers/r19/checks/check_r19.py   （各行が OK なら合格）"""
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


def sig(x, n=2):
    """有効数字 n 桁に丸める。"""
    return float(f"{x:.{n - 1}e}")


def near(a, b, rel=1e-9):
    return abs(a - b) <= rel * max(abs(a), abs(b), 1e-300)


HERE = pathlib.Path(__file__).resolve().parent.parent
FIGS = (HERE / "figs.typ").read_text()
e, me, mu0 = 1.6e-19, 9.1e-31, 1.257e-6
k0 = mu0 / (4 * math.pi)
n_cu = 8.5e28  # 銅の自由電子（1 m³ あたり。本編第1節）

# ── 見取り図 ─────────────────────────────────────
tags = sorted({int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", FIGS)})
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"図0.2 章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])

# ── 第1章 ────────────────────────────────────────
check("第1章銅の自由電子 8.5×10²⁸ /m³（密度・モル質量・アボガドロ定数から）", sig(8.96e3 / 0.0635 * 6.02e23) == 8.5e28)
N1 = 1.0 / e
check(f"第1章 1.0 A で1秒に通る電子 6.3×10¹⁸ 個（{N1:.3g}）", sig(N1) == 6.3e18 or near(N1, 6.25e18))
Nmm = n_cu * 1e-9
check(f"第1章 1.0 mm² × 1 mm の中の電子 8.5×10¹⁹ 個（{Nmm:.3g}）", near(Nmm, 8.5e19))
v = N1 / Nmm * 1e-3
check(f"第1章 1秒に通るのは約 0.07 倍、流れの速さ 1秒に 0.07 mm（{v * 1e3:.4f} mm/s）", round(N1 / Nmm, 2) == 0.07 and round(v * 1e3, 2) == 0.07)
check(f"第1章 1 m 進むのに4時間近く（{1 / v / 3600:.2f} 時間）", 3.6 < 1 / v / 3600 < 4)
check("第1章 J = I/A：1.0 A ÷ 1.0 mm² = 1.0×10⁶ A/m²、4.0 mm² ではその4分の1", near(1.0 / 1e-6, 1e6) and near(1.0 / 4e-6, 0.25e6))
check("第1章 J = nqv から出す速さも同じ（v = J/(nq)）", near(1e6 / (n_cu * e), v))
check(f"図1.2 太いところは1秒に 0.018 mm 分（{v * 1e3 / 4:.4f}）、細いところ 0.07 mm 分、断面積が4分の1なら速さ4倍", round(v * 1e3 / 4, 3) == 0.018)
check("図1.2 半分の高さの比 0.76：0.38 = 2：1（断面積 4：1）、色の長さの比 0.45：1.8 = 1：4（体積は同じ）",
      near(0.76 / 0.38, 2) and near(1.8 / 0.45, 4) and "(H, h) = (0.76, 0.38)" in FIGS and "(2.6, 0.45, H), (8.6, 1.8, h)" in FIGS)
check(f"第1章導体の中の電場は0でない（1.0 mm² の銅線、σ = 6.0×10⁷ S/m で E = {1e6 / 6e7:.3f} V/m）", 1e6 / 6e7 > 0.01)

# ── 第2章 ────────────────────────────────────────
vx, vy, vz, Bx, By, Bz, q = sp.symbols("v_x v_y v_z B_x B_y B_z q", real=True)
V, B = sp.Matrix([vx, vy, vz]), sp.Matrix([Bx, By, Bz])
F = q * V.cross(B)
check("第2章 v×B は v にも B にも垂直（仕事率 F·v = 0）", sp.simplify(F.dot(V)) == 0 and sp.simplify(F.dot(B)) == 0)
ex, ey, ez = sp.eye(3).col(0), sp.eye(3).col(1), sp.eye(3).col(2)  # 紙面：x 右、y 上、z 手前
check("図2.1 右へ動く正の電荷・上向きの B で、力は手前向き（⊙）。B の向きに動くと0", ex.cross(ey) == ez and ey.cross(ey) == sp.zeros(3, 1))
Be, ve = 5.0e-5, 1.0e6
Fe = e * ve * Be
r1 = me * ve ** 2 / Fe
T1 = 2 * math.pi * r1 / ve
check(f"第2章地球の磁場の中の電子：力 8.0×10⁻¹⁸ N（{Fe:.3g}）", near(Fe, 8.0e-18))
check(f"第2章半径約0.11 m（{r1:.4f}）、1周 7.1×10⁻⁷ s（{T1:.4g}）", round(r1, 2) == 0.11 and sig(T1) == 7.1e-7)
r2 = me * (2 * ve) ** 2 / (e * 2 * ve * Be)
check("第2章速さ2倍：力2倍、v² 4倍、半径2倍、1周の時間は同じ", near(r2, 2 * r1) and near(2 * math.pi * r2 / (2 * ve), T1))
check("第2章 r = mv/(|q|B)、1周 = 2πm/(|q|B)", near(r1, me * ve / (e * Be)) and near(T1, 2 * math.pi * me / (e * Be)))
g = 1 / math.sqrt(1 - (1.0e6 / 3.0e8) ** 2)
check(f"第2章 10⁶ m/s は光の速さよりずっと遅い（γ − 1 = {g - 1:.1e}）", g - 1 < 1e-4)
# 図2.2：正の電荷（⊙ の B）は時計回り、電子は反時計回り
t = sp.symbols("t", real=True)
for sg, name in ((1, "正の電荷：時計回り"), (-1, "電子：反時計回り")):
    pos = sp.Matrix([sp.cos(-sg * t), sp.sin(-sg * t), 0])
    vel, acc = pos.diff(t), pos.diff(t, 2)
    check(f"図2.2 {name}（加速度が q v×B の向き）", sp.simplify(acc - sg * vel.cross(ez)) == sp.zeros(3, 1))
q1 = lambda r, th: np.array([-r + r * math.cos(th), r * math.sin(th)])
check("図2.2 右：同じ時刻の2つの位置は、出発点から見て一直線の上（2倍の比）", all(np.allclose(q1(1.6, th), 2 * q1(0.8, th)) for th in (math.pi / 2, math.pi, 1.5 * math.pi)))
f1 = e * 7.4e-5 * 0.50
Nw = n_cu * 1e-6 * 1.0
check(f"第2章導線の中の電子1個の力 5.9×10⁻²⁴ N（{f1:.3g}）、1.0 m の中に 8.5×10²² 個", sig(f1) == 5.9e-24 and near(Nw, 8.5e22))
check(f"第2章合計 0.50 N（{f1 * Nw:.3f}）= I L B、50 g ほどのおもりの重さ（{0.5 / 9.8 * 1000:.0f} g）", round(f1 * Nw, 2) == 0.50 and near(1.0 * 1.0 * 0.50, 0.5) and abs(0.5 / 9.8 - 0.05) < 0.002)
check("図2.3 電流が右・B が手前なら、正の電荷も電子も下へ押される", (ex.cross(ez) == -ey) and (-1 * (-ex).cross(ez) == -ey))
Fel = -1 * (-ex).cross(ez)  # 電子（−1）が左へ動くときの磁場からの力
EH = Fel  # つり合い：(−1) E_H + Fel = 0
check("第2章ホール効果の横向きの電場は電子の力とつり合い、動かない正の電荷を、磁場が電子を押した向き（下）へ押す", -1 * EH + Fel == sp.zeros(3, 1) and 1 * EH == Fel == -ey)
a, b, I, B0, th = sp.symbols("a b I B_0 theta", positive=True)
# 図2.4：z 手前、B 上向き。左上の辺は電流 +z、右下は −z（長さ a）
p1 = sp.Matrix([-b / 2 * sp.cos(th), b / 2 * sp.sin(th), 0])
F1, F2 = (I * a * ez).cross(B0 * ey), (-I * a * ez).cross(B0 * ey)
tq = p1.cross(F1) + (-p1).cross(F2)
nn = sp.Matrix([sp.sin(th), sp.cos(th), 0])
check("図2.4 左上の辺の力は左、右下は右。合計0", F1[0] == -I * a * B0 and F2[0] == I * a * B0 and F1 + F2 == sp.zeros(3, 1))
check("図2.4 トルクは I S n × B（大きさ I S B sinθ、直角で最大電流×面積×磁場、法線を B へ回す）", sp.simplify(tq - I * a * b * nn.cross(B0 * ey)) == sp.zeros(3, 1))

# ── 第3章 ────────────────────────────────────────


def dB(dl, r, rp=np.zeros(3), cur=1.0):
    d = np.asarray(r, float) - rp
    return k0 * cur * np.cross(dl, d) / np.linalg.norm(d) ** 3


up = np.array([0, 1.0, 0])
bR, bL = dB(up, (1, 0, 0)), dB(up, (-1, 0, 0))
check("図3.1 上向きの電流の右では紙面の裏へ（⊗）、左では表へ（⊙）", bR[2] < 0 < bL[2])
rel = lambda x, y: np.linalg.norm(dB(up, (x, y, 0))) / np.linalg.norm(bR)
s2 = math.sqrt(0.5)
check(f"図3.1 強さ：真横1、斜め45°で 0.7（{rel(s2, s2):.3f}）、2倍の距離で 0.25、延長線の上で0", round(rel(s2, s2), 1) == 0.7 and near(rel(2, 0), 0.25) and rel(0, 1) == 0)
check("第3章 μ0/(4π) はほぼ 1.0×10⁻⁷、μ0/(2π) は 2.0×10⁻⁷ N/A²", sig(k0) == 1.0e-7 and sig(2 * k0) == 2.0e-7)
z, s, R, zz = sp.symbols("z s R zeta", positive=True)
Bline = sp.integrate(s / (s ** 2 + z ** 2) ** sp.Rational(3, 2), (z, -sp.oo, sp.oo)) / (4 * sp.pi)
check("第3章まっすぐな長い導線の足し合わせは 1/(2πs)（× μ0 I）", sp.simplify(Bline - 1 / (2 * sp.pi * s)) == 0)
check("第3章距離2倍：1つの部分は1/4、同じ角度の長さは2倍、合わせて1/2", near(0.25 * 2, 0.5) and near((2 * math.tan(0.3)) / math.tan(0.3), 2))
Bs = lambda I_, s_: 2 * k0 * I_ / s_
check(f"第3章 1.0 A から 1.0 cm で 2.0×10⁻⁵ T（{Bs(1, .01):.3g}。地球の磁場の {Bs(1, .01) / 5e-5:.0%}）、2.0 cm で 1.0×10⁻⁵ T", sig(Bs(1, .01)) == 2.0e-5 and sig(Bs(1, .02)) == 1.0e-5)
b2 = dB(up, (0.5, 0, 0))  # 導線1（上向き、原点）が、右にある導線2の場所につくる磁場の向き
check("第3章同じ向きの平行な電流は引き合う（導線2の力は左向き）", np.cross(up, b2)[0] < 0)
Bring = lambda z_, R_=0.01, I_=1.0: mu0 * I_ * R_ ** 2 / (2 * (R_ ** 2 + z_ ** 2) ** 1.5)
check(f"第3章輪の中心 μ0I/(2R) = 6.3×10⁻⁵ T（{Bring(0):.3g}）、まっすぐな導線の約3倍（{Bring(0) / Bs(1, .01):.2f}）", sig(Bring(0)) == 6.3e-5 and near(Bring(0) / Bs(1, .01), math.pi))
# 図3.2：上から見た断面の2点。電流は紙面の手前へ向く。
wire = FIGS.split("#let fig32 =")[1].split("#let fig33 =")[0]
radii = [float(r) for r in re.search(r"for r in \(([^)]+)\)", wire)[1].split(",")]
r0, r1 = radii
check("図3.2 同じ電流で半径が2倍なら接線方向の磁場は半分",
      near(r1, 2 * r0) and "0.85 / r" in wire and near(0.85 / r1, 0.5 * 0.85 / r0))
check("図3.2 電流を上から見ると右で上向き、左で下向き",
      ez.cross(ex) == ey and ez.cross(-ex) == -ey
      and "(x + r, 0.85 / r)" in wire and "(x - r, -0.85 / r)" in wire)

# 図3.3：向かい合う部分の磁場の横向きの成分は逆、軸の向きは同じ（輪は x–z 平面、軸は y）
pt = (0, 1.45, 0)
br = dB(np.array([0, 0, -1.0]), pt, np.array([1.3, 0, 0]))
bl = dB(np.array([0, 0, 1.0]), pt, np.array([-1.3, 0, 0]))
check("図3.3 横向きは打ち消し合い、軸の向き（上）だけ残る。右の部分の磁場は右上（矢印の比 1.45：1.3）", near(br[0], -bl[0]) and br[1] > 0 and near(br[0] / br[1], 1.45 / 1.3))
L33 = lambda x: (1 + x * x) ** -1.5
G33 = lambda m, x: sum(L33(x - k) for k in range(-m, m + 1))
check(f"図3.4 1個の山は1、3個のまん中 {G33(1, 0):.2f}（1.7）、21個のまん中 {G33(10, 0):.3f} ≈ 2", near(G33(0, 0), 1) and 1.7 < G33(1, 0) < 1.72 and abs(G33(10, 0) - 2) < 0.03)
inner = [G33(10, x) for x in np.linspace(-7, 7, 281)]
check(f"図3.4 21個の中（−7〜7 cm）は {min(inner):.3f}〜{max(inner):.3f} で、ほとんど同じ", max(inner) - min(inner) < 0.08 and min(inner) > 1.93)
check(f"図3.4 端（10.5 cm）で {G33(10, 10.5):.3f}：中の半分", abs(G33(10, 10.5) - 1) < 0.02)
check("図3.4 長いソレノイドの μ0nI（n = 100 /m）は、輪1個の中心のちょうど2倍", near(mu0 * 100 * 1.0, 2 * Bring(0)))
tot = sp.integrate(R ** 2 / (2 * (R ** 2 + z ** 2) ** sp.Rational(3, 2)), (z, -sp.oo, sp.oo))
half = sp.integrate(R ** 2 / (2 * (R ** 2 + z ** 2) ** sp.Rational(3, 2)), (z, 0, sp.oo))
check("第3章長いソレノイドの中は μ0nI（半径によらない）、端ではその半分", sp.simplify(tot - 1) == 0 and sp.simplify(half - sp.Rational(1, 2)) == 0)
prof = lambda x, r_: r_ ** 2 / (r_ ** 2 + x ** 2) ** 1.5
check("第3章輪の半径2倍で、中心の磁場は半分、軸にそって2倍遠くまで同じ割合で届く", all(near(prof(2 * x, 2.0), 0.5 * prof(x, 1.0)) for x in (0, .3, 1, 2.7)))
Bsol = mu0 * 2000 * 2.0
check(f"第3章 50 cm に1000回、2.0 A：n = 2000 /m、5.0×10⁻³ T（{Bsol:.4g}）、地球の磁場の {Bsol / 5e-5:.0f} 倍", 1000 / 0.5 == 2000 and sig(Bsol) == 5.0e-3 and 95 < Bsol / 5e-5 < 105)

# ── 第4章 ────────────────────────────────────────
X, Y, Z = sp.symbols("x y z", real=True)
rr = sp.sqrt(X ** 2 + Y ** 2 + Z ** 2)
el = sp.Matrix([0, 0, 1]).cross(sp.Matrix([X, Y, Z])) / rr ** 3
div = sum(el[i].diff(c_) for i, c_ in enumerate((X, Y, Z)))
check("第4章電流の小さな部分の磁場の発散は0", sp.simplify(div) == 0)
ph = sp.symbols("phi", real=True)
mag = sp.simplify(el.dot(el).subs({X: s * sp.cos(ph), Y: s * sp.sin(ph)}))
check("第4章その磁場は、電流を軸とする1つの円の上で、どこでも同じ強さ・円の向き", not mag.has(ph) and sp.simplify(el.dot(sp.Matrix([X, Y, 0]))) == 0 and el[2] == 0)
c1, c2 = Bs(1, .01) * 2 * math.pi * .01, Bs(1, .02) * 2 * math.pi * .02
check(f"第4章 1.0 cm の円：1周 0.063 m、循環 1.3×10⁻⁶ T·m（{c1:.3g}）。2.0 cm でも同じ。μ0 × 1.0 A に等しい", round(2 * math.pi * .01, 3) == 0.063 and sig(c1) == 1.3e-6 and near(c1, c2) and near(c1, mu0))


def circ(path, n=20000):
    """まっすぐな導線（原点、手前向き）の磁場の、折れ線でない閉じた道 path(t) にそった循環 ÷ (μ0 I)。"""
    tt = np.linspace(0, 1, n + 1)
    p = np.array([path(u) for u in tt])
    m, d = (p[1:] + p[:-1]) / 2, np.diff(p, axis=0)
    r2_ = (m ** 2).sum(1)
    return float(((-m[:, 1] * d[:, 0] + m[:, 0] * d[:, 1]) / r2_).sum() / (2 * math.pi))


wob = lambda u: ((1.5 + .5 * math.cos(3 * 2 * math.pi * u)) * math.cos(2 * math.pi * u) + .2, (1.5 + .5 * math.cos(3 * 2 * math.pi * u)) * math.sin(2 * math.pi * u))
off = lambda u: (3 + math.cos(2 * math.pi * u), .4 + 2 * math.sin(2 * math.pi * u))
check(f"第4章でこぼこの道でも、囲めば μ0I（{circ(wob):.5f}）、囲まなければ0（{circ(off):.1e}）", abs(circ(wob) - 1) < 1e-4 and abs(circ(off)) < 1e-4)

check("第4章囲む道を逆向きにたどると、循環の符号が変わる（親指と逆向きの電流は負）", abs(circ(lambda u: wob(-u)) + 1) < 1e-4)


def sector(u):
    a0, a1, ra, rb = math.radians(-24), math.radians(24), 1.28, 1.72
    if u < .25:
        r_, an = ra + (rb - ra) * 4 * u, a0
    elif u < .5:
        r_, an = rb, a0 + (a1 - a0) * (4 * u - 1)
    elif u < .75:
        r_, an = rb - (rb - ra) * (4 * u - 2), a1
    else:
        r_, an = ra, a1 - (a1 - a0) * (4 * u - 3)
    return r_ * math.cos(an), r_ * math.sin(an)


check(f"図4.2 囲まない道（扇形の帯）の循環は0（{circ(sector):.1e}）", abs(circ(sector)) < 1e-6)
check("図4.2 磁場の矢印の長さ：1.0 cm で 0.9、2.0 cm で 0.45（1/s）", near(0.9 / 0.45, 2) and "((1.0, 0.9), (2.0, 0.45))" in FIGS)
W = sp.Matrix([-Y, X, 0]) / (X ** 2 + Y ** 2)
check("第4章導線の外では回転が0（1/s の流れ）", sp.simplify(W[1].diff(X) - W[0].diff(Y)) == 0)
# 羽根車：横の腕の回る速さ ∂v_y/∂x と、縦の腕の回る速さ −∂v_x/∂y が逆向きで同じ大きさ（(1, 0) の点）
arm1, arm2 = W[1].diff(X).subs({X: 1, Y: 0}), (-W[0].diff(Y)).subs({X: 1, Y: 0})
check(f"図4.2 羽根車の2本の腕の回り方（{arm1} と {arm2}）が打ち消し合う", arm1 == -1 and arm2 == 1)
Ws = sp.Matrix([-Y, X, 0]) / 2
check("第4章導線の中（B = μ0 J (−y, x, 0)/2）では、回転が μ0 J", Ws[1].diff(X) - Ws[0].diff(Y) == 1)
Bin = lambda s_, a_=1e-3, I_=1.0: mu0 * I_ * (s_ / a_) ** 2 / (2 * math.pi * s_) if s_ <= a_ else mu0 * I_ / (2 * math.pi * s_)
check(f"第4章半径 1.0 mm：表面 2.0×10⁻⁴ T（{Bin(1e-3):.3g}）、0.50 mm で半分の 1.0×10⁻⁴ T。囲む電流は 1/4、1周は 1/2", sig(Bin(1e-3)) == 2.0e-4 and sig(Bin(5e-4)) == 1.0e-4 and near(.25 / .5, .5))
B43 = lambda x: 2 * x if x <= 1 else 2 / x
check("図4.3 曲線（中 2s、外 2/s。単位 mm と 10⁻⁴ T）が式と合う", all(abs(B43(x) - Bin(x * 1e-3) * 1e4) < 2e-3 * B43(x) for x in (.2, .5, 1, 1.7, 4)))
# 無限に長いソレノイド：まっすぐな長い筒を、軸にそった磁場の足し合わせで調べる（中 1、外 0。壁のすぐ外も）
from scipy.special import ellipe, ellipk  # noqa: E402


def bz_loop(s_, z_):
    """半径1の円電流の B_z（μ0 I を1とする）。"""
    al, be = (1 - s_) ** 2 + z_ ** 2, (1 + s_) ** 2 + z_ ** 2
    m_ = 4 * s_ / be
    return (ellipk(m_) + (1 - s_ ** 2 - z_ ** 2) / al * ellipe(m_)) / (2 * math.pi * np.sqrt(be))


u = np.linspace(-9.5, 9.5, 400001)
w = np.sinh(u)
for s_, want in ((0.5, 1), (0.9, 1), (1.05, 0), (1.5, 0), (3.0, 0)):
    val = np.trapezoid(bz_loop(s_, w) * np.cosh(u), u)
    check(f"第4章長いソレノイドの {'中' if want else '外'}（軸から {s_}R）：μ0nI の {val:.4f} 倍", abs(val - want) < 2e-3)

# ── 第5章 ────────────────────────────────────────
Az = -sp.log(sp.sqrt(X ** 2 + Y ** 2)) / (2 * sp.pi)
rotA = sp.Matrix([Az.diff(Y), -Az.diff(X), 0])
check("第5章直線電流の A = −(μ0I/2π) ln s（電流の向き）の回転は、μ0I/(2πs) で導線を囲む向き", sp.simplify(rotA - W / (2 * sp.pi)) == sp.zeros(3, 1))
check("第5章 φ = −(λ/2πε0) ln s と同じ形（ρ/ε0 を μ0J に取りかえる）。電流の外で ∇² は0", sp.simplify(Az.diff(X, 2) + Az.diff(Y, 2)) == 0)
soft = 1 / sp.sqrt(rr ** 2 + 1)  # 広がった電荷（電流）の例：∇²(…) が負 → まわりの平均より高い
lap = sum(soft.diff(c_, 2) for c_ in (X, Y, Z))
check("第5章源のあるところでは ∇² が負（まわりの平均より高い）", lap.subs({X: 0, Y: 0, Z: 0}) < 0)
H51 = lambda x: math.log(5 / x)
hs = [H51(x) for x in (.7, 1.4, 2.1, 2.8, 3.5, 4.2)]
check("図5.1 棒と矢印の長さは同じ ln(5/s) で、離れるほど小さい（すべて正）", all(p > q_ > 0 for p, q_ in zip(hs, hs[1:])) and FIGS.count("H51(s)") >= 4)
# 図5.1 右：上向きの流れが左（導線側）で速い → 右回り → ⊗。電流の右側の磁場も ⊗（図3.1）
curl_z = H51(2.1) - H51(1.4)  # ∂A_y/∂x の符号
check("図5.1 羽根車は右回り（回転は紙面の裏向き ⊗）で、電流の右側の磁場の向きと同じ", curl_z < 0 and bR[2] < 0)
Phi = 5.0e-3 * math.pi * 0.020 ** 2
check(f"第5章磁束 5.0×10⁻³ × π × 0.020² = 6.3×10⁻⁶ T·m²（{Phi:.3g}）", sig(Phi) == 6.3e-6)
gr = sp.Matrix([3 * X ** 2, 0, 0])  # 渦のない場の例：傾き ∇(x³)
check("第5章渦のない場を足した A は、回転は同じでも、∇²A = −μ0J を満たすとは限らない（湧き出しのない A を選ぶ）",
      gr[1].diff(X) - gr[0].diff(Y) == 0 and gr[0].diff(X, 2) + gr[0].diff(Y, 2) == 6)
nIR = sp.symbols("k", positive=True)
Ain, Aout = sp.Matrix([-Y, X, 0]) / 2, sp.Matrix([-Y, X, 0]) / (2 * (X ** 2 + Y ** 2))  # μ0nI = 1、R = 1
c2d = lambda A_: sp.simplify(A_[1].diff(X) - A_[0].diff(Y))
check("第5章ソレノイドの A：中の回転は μ0nI、外の回転は0。外の円の循環は中の磁束 μ0nIπR²", c2d(Ain) == 1 and c2d(Aout) == 0 and abs(circ(lambda u_: (2 * math.cos(2 * math.pi * u_), 2 * math.sin(2 * math.pi * u_))) * 2 * math.pi * .5 - math.pi) < 1e-6)
A52 = lambda s_, R_: s_ / R_ if s_ <= R_ else R_ / s_
check("図5.2 A の矢印の長さ（中 s/R、外 R/s）が壁でつながり、外の円（2R）では壁の半分", near(A52(.95, .95), 1) and near(A52(1.9, .95), .5))
check("図5.2 円の半径 4.0 cm = 巻き線の半径 2.0 cm の2倍（図でも 2R）", near(4.0 / 2.0, 2) and "radius: 2 * R" in FIGS)
chi = sp.Function("chi")(X, Y)
check("第5章渦のない場（傾き）を足しても、回転は変わらない", sp.simplify(chi.diff(Y).diff(X) - chi.diff(X).diff(Y)) == 0)

# ── 第6章 ────────────────────────────────────────
b10, b20 = Bring(.10), Bring(.20)
check(f"第6章軸の上 10 cm で 6.2×10⁻⁸ T（{b10:.3g}）、20 cm で 7.8×10⁻⁹ T（{b20:.3g}）、比 {b10 / b20:.2f} ≈ 8", sig(b10) == 6.2e-8 and sig(b20) == 7.8e-9 and abs(b10 / b20 - 8) < 0.15)
m1 = 1.0 * math.pi * .010 ** 2
check(f"第6章磁気モーメント 3.1×10⁻⁴ A·m²（{m1:.3g}）", sig(m1) == 3.1e-4)
check(f"第6章双極子の式 (μ0/4π) 2m/z³ との差：10 cm で {1 - b10 / (2 * k0 * m1 / .1 ** 3):.1%}", abs(1 - b10 / (2 * k0 * m1 / .1 ** 3)) < 0.02)
check("第6章半径を半分、電流を4倍で、磁気モーメントは同じ", near(4.0 * math.pi * .005 ** 2, m1))
# 1辺 a の正方形の輪と、同じ面積の円の輪は、遠くで同じ磁場


def poly_axis(z_, side):
    """1辺 side の正方形の輪の、軸の上の磁場 ÷ (μ0 I)。"""
    h_ = side / 2
    d_ = math.sqrt(h_ ** 2 + z_ ** 2)
    return 4 * (1 / (4 * math.pi * d_)) * (2 * h_ / math.sqrt(d_ ** 2 + h_ ** 2)) * h_ / d_


side = math.sqrt(math.pi) * .01
check(f"第6章同じ面積の円と四角は、遠く（20 cm）でほぼ同じ磁場（比 {poly_axis(.2, side) * mu0 / b20:.4f}）", abs(poly_axis(.2, side) * mu0 / b20 - 1) < 0.005)
# まん中と遠くの軸の上の向き：輪は同じ、電荷の組は逆
Epair = lambda z_, h_=.2: (z_ - h_) / abs(z_ - h_) ** 3 - (z_ + h_) / abs(z_ + h_) ** 3
check("第6章電荷の組（+ が上）は、遠くの軸の上で上向き、まん中で下向き。輪はどちらも上向き", Epair(3) > 0 > Epair(0) and Bring(0) > 0 and Bring(3) > 0)
al, m_, Bo = sp.symbols("alpha m B_o", positive=True)
U = -m_ * Bo * sp.cos(al)
check("第6章 U = −m·B は同じ向きで最小、逆向きで最大。傾きはトルク mB sinα", U.subs(al, 0) == -m_ * Bo and U.subs(al, sp.pi) == m_ * Bo and sp.simplify(U.diff(al) - m_ * Bo * sp.sin(al)) == 0)
# 図6.2 右：上ほど強い磁場。流線 x = k e^(−0.34 y) の傾き dx/dy = −0.34 x。右端（電流 −z）と左端（+z）の力
eps = 0.34 * 0.95
Fr = np.cross([0, 0, -1.0], [-eps, 1, 0])
Fl = np.cross([0, 0, 1.0], [eps, 1, 0])
check(f"図6.2 右端の力は外向きと上向き（{Fr[0]:.2f}, {Fr[1]:.2f}）、左右で外向きは打ち消し、上向きが残る", Fr[0] > 0 and Fr[1] > 0 and near(Fr[0], -Fl[0]) and near(Fr[1], Fl[1]) and near(Fr[1] / Fr[0], eps))
check("図6.2 m が逆向き（電流が逆）なら、力は下向き＝弱いほうへ", (-Fr)[1] < 0)
qs, Ms, rs, Ts = sp.symbols("q M r T", positive=True)
mm = qs / Ts * sp.pi * rs ** 2
LL = Ms * rs * (2 * sp.pi * rs / Ts)
check("第6章磁気モーメント πr²q/T、角運動量 2πr²M/T、比は q/(2M)（半径も時間も消える）", sp.simplify(LL - 2 * sp.pi * rs ** 2 * Ms / Ts) == 0 and sp.simplify(mm / LL - qs / (2 * Ms)) == 0)
# 電荷と質量が同じように広がった球殻：m = QωR²/3、L = (2/3)MR²ω
Q, Mm, om = sp.symbols("Q M_s omega", positive=True)
ths = sp.symbols("vartheta", positive=True)
msh = sp.integrate(Q / 2 * sp.sin(ths) * om / (2 * sp.pi) * sp.pi * (R * sp.sin(ths)) ** 2, (ths, 0, sp.pi))
check("第6章電荷と質量が同じように広がって回る球面でも、比は q/(2M)", sp.simplify(msh / (sp.Rational(2, 3) * Mm * R ** 2 * om) - Q / (2 * Mm)) == 0)
check("第6章電子が生まれつきもつ磁気モーメントの比は、q/(2M) のおよそ2倍（g = 2.0023。鉄の磁石の実測は g′ ≈ 1.92）", abs(2.0023 - 2) < 0.01 and abs(1.92 - 2) < 0.1)

raise SystemExit(0 if ok_all else 1)
