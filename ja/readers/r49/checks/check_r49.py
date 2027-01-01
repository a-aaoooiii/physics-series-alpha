#!/usr/bin/env python3
"""読み物 第49巻「一般相対論Ⅱ」の検算。本文の式と数値、たとえの中の数値、図の曲線のもとの式と図に書いた数を、
本文とは独立に SymPy と数値で確かめる。図の式は readers/r49/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r49/checks/check_r49.py   （各行が OK なら合格）"""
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


def rel(a, b, tol=0.01):
    return abs(float(a) - float(b)) <= tol * abs(float(b))


G, c = 6.674e-11, 2.998e8
Msun = 1.989e30
GMsun = G * Msun / c**2          # 太陽の質量（長さ、m）
ly = 9.461e15
au = 1.496e11
HERE = pathlib.Path(__file__).resolve().parent.parent
figs = (HERE / "figs.typ").read_text()


def ricci(g, X):
    """計量 g（行列）と座標 X から、リッチテンソル R_{jl} = ∂_i Γ^i_{lj} − ∂_l Γ^i_{ij} + Γ^i_{im}Γ^m_{lj} − Γ^i_{lm}Γ^m_{ij}"""
    n = len(X)
    gi = g.inv()
    Gam = [[[sum(gi[i, s] * (sp.diff(g[s, j], X[k]) + sp.diff(g[s, k], X[j]) - sp.diff(g[j, k], X[s])) for s in range(n)) / 2
             for k in range(n)] for j in range(n)] for i in range(n)]
    R = sp.zeros(n)
    for j in range(n):
        for l in range(n):
            R[j, l] = sp.simplify(sum(sp.diff(Gam[i][l][j], X[i]) - sp.diff(Gam[i][i][j], X[l])
                                      + sum(Gam[i][i][m] * Gam[m][l][j] - Gam[i][l][m] * Gam[m][i][j] for m in range(n)) for i in range(n)))
    return R


# ── 見取り図 ─────────────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", figs))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])
check("はじめに 1秒は長さで約30万 km", rel(c * 1, 3.0e8))
check("はじめに 2015年の合体の距離 1.3e25 m は10億光年より遠い", 1.3e25 / ly > 1.0e9 and rel(1.3e25 / ly, 1.37e9))
check("はじめに 変化 2.0e-18 m は陽子の半径 8.4e-16 m よりずっと小さい", 2.0e-18 < 8.4e-16 / 100)

# ── 第1章 ─────────────────────────────────────────
v = sp.Rational(4, 5)
gam = 1 / sp.sqrt(1 - v**2)
check("第1章 80%：γ = 5/3、間隔は 0.6 倍", gam == sp.Rational(5, 3) and 1 / gam == sp.Rational(3, 5))
check("第1章 5/3 × 5/3 = 25/9 ≈ 2.8", gam**2 == sp.Rational(25, 9) and rel(25 / 9, 2.8))
u = sp.Matrix([gam, gam * v, 0, 0])
eta = sp.diag(-1, 1, 1, 1)
T = u * u.T
check("第1章・図1.2 走る人の表：25/9, 20/9, 20/9, 16/9、ほかは0", (T[0, 0], T[0, 1], T[1, 0], T[1, 1]) == tuple(sp.Rational(k, 9) for k in (25, 20, 20, 16)) and T[2, 2] == 0 and T[0, 2] == 0)
check("第1章 25/9 × 0.8 = 20/9、20/9 × 0.8 = 16/9", sp.Rational(25, 9) * v == sp.Rational(20, 9) and sp.Rational(20, 9) * v == sp.Rational(16, 9))
check("第1章 左上から斜めの残りを引くと 1（どちらの人も）", T[0, 0] - T[1, 1] - T[2, 2] - T[3, 3] == 1)
rho, p, w = sp.symbols("rho p w", positive=True)
gw = 1 / sp.sqrt(1 - w**2)
uw = sp.Matrix([gw, gw * w, 0, 0])
Tf = (rho + p) * uw * uw.T + p * eta
check("第1章 式1：止まった流体で diag(ρ, p, p, p)、p = 0 でちりの表", Tf.subs(w, 0) == sp.diag(rho, p, p, p) and sp.simplify(Tf.subs(p, 0) - rho * uw * uw.T) == sp.zeros(4))
check("第1章 式1：T00 − (斜めの残り) = ρ − 3p は、流れの速さによらない", sp.simplify(Tf[0, 0] - Tf[1, 1] - Tf[2, 2] - Tf[3, 3] - (rho - 3 * p)) == 0)
check("第1章 欄の数 4 + 12 = 16、対称な表の別々の数は10", 4 + 3 * 4 == 16 and 4 * 5 // 2 == 10)
check("第1章 曲がりの数は4次元で20個（n²(n²−1)/12）", 4**2 * (4**2 - 1) // 12 == 20)
# 式3：トレースを逆にした形 R_μν = 8πG(T_μν − g_μν T/2)
Tr = -rho + 3 * p
check("第1章 式3：R00 = 8πG(ρ − (−1)T/2) = 4πG(ρ + 3p)", sp.simplify(8 * sp.pi * (rho + Tr / 2) - 4 * sp.pi * (rho + 3 * p)) == 0)
check("第1章 光の中：p = ρ/3 で ρ + 3p = 2ρ（ちりの2倍）", sp.simplify((rho + 3 * p).subs(p, rho / 3) - 2 * rho) == 0)
check("第1章 8πG/c⁴ = 2.1e-43 m/J", rel(8 * math.pi * G / c**4, 2.1e-43, 0.02))
rc = c / math.sqrt(4 * math.pi * G * 1e3)
check("第1章 水の中の曲率半径 3.3e11 m、太陽と地球の距離の約2倍", rel(rc, 3.3e11) and 2.0 < rc / au < 2.4)
psun = 2.5e16 / (1.5e5 * c**2)
check("第1章 太陽の中心の p/ρ は約50万分の1", rel(1 / psun, 5e5, 0.1))
m13 = re.search(r"#let S13 = \(vac: ([\d.]+), dust: ([\d.]+), light: ([\d.]+)\)", figs)
va, du, li = map(float, m13.groups())
check("図1.3 真空は縦 1.24 倍・横 1/√1.24 倍で体積が同じ、光はちりの2倍の縮み", abs(va * (1 / math.sqrt(va))**2 - 1) < 1e-12 and abs(li - 2 * du) < 1e-12)
x, y, z, r, M = sp.symbols("x y z r M", positive=True)
Phi = -M / sp.sqrt(x**2 + y**2 + z**2)
H = sp.hessian(Phi, (x, y, z)).subs({x: 0, y: 0})
check("第1章 真空の潮汐力：縦に 2、横に −1、−1 の割合で、足すと0（体積は変わり始めない）", sp.simplify(H.trace()) == 0 and sp.simplify(-H[2, 2] / H[0, 0]) == 2)

# ── 第2章 ─────────────────────────────────────────
t, th, ph, rs = sp.symbols("t theta phi r_s", positive=True)
A = 1 - rs / r
gS = sp.diag(-A, 1 / A, r**2, r**2 * sp.sin(th)**2)
check("第2章 式4：シュヴァルツシルト解は R_μν = 0 を満たす", ricci(gS, (t, r, th, ph)) == sp.zeros(4))
check("第2章 太陽の r_s 約 3 km、地球 約 9 mm、太陽の10倍 約 30 km", rel(2 * GMsun, 2.95e3) and rel(2 * G * 5.972e24 / c**2, 8.9e-3) and rel(20 * GMsun, 3.0e4, 0.03))
check("第2章 太陽の半径 約70万 km は r_s よりずっと大きい", rel(6.96e8, 7.0e8) and 6.96e8 / (2 * GMsun) > 1e5)
f = lambda q: 1 - sp.Integer(1) / q
check("第2章・図2.2 r = 4, 2, 4/3 r_s で 3/4, 1/2, 1/4、r_s で0", [f(sp.Integer(4)), f(sp.Integer(2)), 1 - sp.Rational(3, 4), f(sp.Integer(1))] == [sp.Rational(3, 4), sp.Rational(1, 2), sp.Rational(1, 4), 0])
check("第2章 式5：ds² = 0 から dr/dt = ±(1 − r_s/r)", sp.simplify(-A + (A)**2 / A) == 0)
X = sp.symbols("X", positive=True)
check("図2.2 光の世界線 t = r + ln|r − 1| の傾きは 1/(1 − 1/r)（外でも内でも）", sp.simplify(sp.diff(X + sp.log(X - 1), X) - 1 / (1 - 1 / X)) == 0 and sp.simplify(sp.diff(X + sp.log(1 - X), X) - 1 / (1 - 1 / X)) == 0)
check("図2.2 内側 r = 0.62：1 − 1/r < 0 で、r の減る向きに開く", 1 - 1 / 0.62 < 0)
check("第2章 落ちてきた速さ √(r_s/r) は r_s でちょうど光の速さ", math.sqrt(1 / 1) == 1 and math.sqrt(1 / 0.5) > 1 > math.sqrt(1 / 2))
vr = sp.sqrt(rs / r)
check("第2章 川の速さ √(r_s/r) から、時計の遅れ √(1 − r_s/r) と縦の潮汐力 r_s/r³ が出る（たとえの限界に「出てこない」と書かない）",
      sp.simplify(1 - vr**2 - A) == 0 and sp.simplify(sp.diff(vr * sp.diff(vr, r), r) - rs / r**3) == 0)
R10 = 20 * GMsun
check("第2章 太陽の10倍：地平線から中心まで 6.6e-5 s（1万分の1秒より短い）", rel(2 / 3 * R10 / c, 6.6e-5) and 6.6e-5 < 1e-4)


def far_time(x1, x2, n=200000):
    """遠くの時計で x1 r_s から x2 r_s まで落ちる時間（r_s/c が単位）。中点則を ln(x − 1) の刻みで"""
    a, b = math.log(x1 - 1), math.log(x2 - 1)
    s, d = 0.0, (a - b) / n
    for i in range(n):
        q = math.exp(b + (i + 0.5) * d)
        X_ = 1 + q
        s += X_**1.5 / (X_ - 1) * q * d
    return s


for a_, b_ in ((300, 30), (30, 3), (3, 0.3)):
    dt = far_time(1 + a_ / R10, 1 + b_ / R10, 20000) * R10 / c
    check(f"第2章 残り {a_} m → {b_} m：遠くの時計で {dt:.2e} s（2.3e-4 s）", rel(dt, 2.3e-4, 0.02))
F = lambda yy: 2 * (yy**3 / 3 + yy) + math.log((yy - 1) / (yy + 1))
check("図2.3 橙の式 F(√6) − F(√r) は、積分と合う（6 r_s → 1.5 r_s）", rel(F(math.sqrt(6)) - F(math.sqrt(1.5)), far_time(6, 1.5), 1e-4))
tauf = lambda x1, x2: 2 / 3 * (x1**1.5 - x2**1.5)
check("図2.3 青：6 r_s から地平線まで 9.13、中心まで 9.80（r_s/c が単位）", rel(tauf(6, 1), 9.13) and rel(tauf(6, 0), 9.80))
tide = lambda Mm: 2 * G * Mm / (2 * G * Mm / c**2)**3 * 2
check("第2章 2 m の潮汐力：太陽の10倍 2e8、430万倍 1e-3 m/s²", rel(tide(10 * Msun), 2e8, 0.05) and rel(tide(4.3e6 * Msun), 1.1e-3, 0.02))
check("第2章 地表の重力の約2000万倍、約1万分の1", rel(tide(10 * Msun) / 9.8, 2e7, 0.1) and rel(9.8 / tide(4.3e6 * Msun), 1e4, 0.15))
check("第2章 安定な円軌道の限界 6GM = 3 r_s", sp.Rational(6, 2) == 3)

# ── 第3章 ─────────────────────────────────────────
hp = sp.Function("h")
tt, zz = sp.symbols("t z", real=True)
check("第3章 h(t − z) は、光の速さで進む波の方程式の解", sp.simplify(sp.diff(hp(tt - zz), zz, 2) - sp.diff(hp(tt - zz), tt, 2)).doit() == 0)
check("第3章 10 − 4 − 4 = 2 種類、見かけは8個", 10 - 4 - 4 == 2 and 4 + 4 == 8)
e = sp.symbols("e")
check("第3章 式7：√(1 + h) − 1 の1次は h/2（縮む向きは −h/2）", sp.series(sp.sqrt(1 + e), e, 0, 2).removeO() == 1 + e / 2 and sp.series(sp.sqrt(1 - e), e, 0, 2).removeO() == 1 - e / 2)
check("第3章 体積は h の1次で変わらない：(1 + h/2)(1 − h/2) = 1 − h²/4", sp.expand((1 + e / 2) * (1 - e / 2)) == 1 - e**2 / 4)
dL = 4000 * 1.0e-21 / 2
check("第3章 4 km で 2.0e-18 m、陽子の半径の約400分の1", rel(dL, 2.0e-18) and rel(8.4e-16 / dL, 400, 0.06))
check("第3章 太陽と地球の距離で 7.5e-11 m（原子1つ分ほど）", rel(au * 1e-21 / 2, 7.5e-11) and 3e-11 < au * 1e-21 / 2 < 3e-10)
check("図3.1 1年後と3年後の半径は1光年と3光年、4光年の私たちには届いていない", 1 < 4 and 3 < 4 and "(0, 1), (1, 3)" in figs and "4 * ly" in figs)
AA = float(re.search(r"#let A33 = ([\d.]+)", figs)[1])
hs = [AA * math.cos(k * math.pi / 2) for k in range(4)]
check("図3.3 はじめ横長、4分の1で丸、半周期で縦長、4分の3で丸", hs[0] > 0 and abs(hs[1]) < 1e-12 and hs[2] < 0 and abs(hs[3]) < 1e-12)
rot = sp.Matrix([[1, -1], [1, 1]]) / sp.sqrt(2)
check("図3.3 × の偏りは、＋ を45°回したもの", sp.simplify(rot * sp.diag(1, -1) * rot.T) == sp.Matrix([[0, 1], [1, 0]]))

# ── 第4章 ─────────────────────────────────────────
m1, m2, a0, Om, s = sp.symbols("m1 m2 a Omega s", positive=True)
Mt, mu = m1 + m2, m1 * m2 / (m1 + m2)
pos = sp.Matrix([a0 * sp.cos(Om * s), a0 * sp.sin(Om * s)])
I = m1 * (m2 / Mt)**2 * pos * pos.T + m2 * (m1 / Mt)**2 * pos * pos.T
check("第4章 I_ij は半周で元に戻る（質量が違っても）", sp.simplify(I.subs(s, s + sp.pi / Om) - I) == sp.zeros(2))
hplus = sp.simplify((sp.diff(I[0, 0], s, 2) - sp.diff(I[1, 1], s, 2)))
check("第4章・図4.1 真上の h_+ ∝ −cos 2Ωt（4分の1周と4分の3周が山、1周に2回）", sp.simplify(hplus + 4 * mu * a0**2 * Om**2 * sp.cos(2 * Om * s)) == 0)
qn = sp.Matrix([sp.sin(th), 0, sp.cos(th)])
Pn = sp.eye(3) - qn * qn.T
check("第4章 どの向きにも同じだけ変わる分（I_ij ∝ δ_ij）は、横波でトレース0の部分が0で、波にならない", sp.simplify(Pn * Pn - Pn * sp.trace(Pn) / 2) == sp.zeros(3))
g36, g29 = 36 * GMsun, 29 * GMsun
Oms = math.sqrt((g36 + g29) / 3.5e5**3) * c
check(f"第4章 間隔 350 km で1秒に {Oms / 2 / math.pi:.1f} 周（約70周）、波は {Oms / math.pi:.0f} Hz（約 140 Hz）", rel(Oms / 2 / math.pi, 70, 0.03) and rel(Oms / math.pi, 140, 0.03))
aa, KK = sp.symbols("aa K", positive=True)
P = 1 / aa**5
check("第4章 間隔が半分で、電力は32倍、縮む速さは8倍（P ∝ a^-5、da/dt ∝ a²P）", sp.simplify(P.subs(aa, aa / 2) / P) == 32 and sp.simplify((aa**2 * P).subs(aa, aa / 2) / (aa**2 * P)) == 8)
U = -KK / aa
E, K = U / 2, -U / 2
check("第4章 円軌道：重力が速くする分の半分を波が持ち去り、残りの半分だけ速くなる（E = U/2、K = −U/2）", sp.simplify(sp.diff(E, aa) / sp.diff(U, aa)) == sp.Rational(1, 2) and sp.simplify(sp.diff(K, aa) / sp.diff(U, aa)) == -sp.Rational(1, 2))
fr = lambda tau: 35 * (tau / 0.2)**(-3 / 8)
check(f"図4.2 0.2 s 前に 35 Hz、0.005 s 前に {fr(0.005):.0f} Hz（約 140 Hz）", rel(fr(0.005), 140, 0.01))
ts = sp.symbols("tau", positive=True)
phase = -(sp.Rational(16, 5) * sp.pi) * 35 * sp.Rational(1, 5) * (ts / sp.Rational(1, 5))**sp.Rational(5, 8)
check("図4.2 位相の変わる割合が 2πf（時刻は −τ）", sp.simplify(-sp.diff(phase, ts) - 2 * sp.pi * 35 * (ts / sp.Rational(1, 5))**sp.Rational(-3, 8)) == 0)
Mc = (g36 * g29)**0.6 / (g36 + g29)**0.2 / c
tau35 = 5 / 256 * Mc**(-5 / 3) * (math.pi * 35)**(-8 / 3)
check(f"図4.2 太陽の36倍と29倍で 35 Hz から合体まで {tau35:.2f} s（図の 0.2 s と同じ程度）", 0.15 < tau35 < 0.25)
LL, hh = sp.symbols("L h", positive=True)
check("第4章 式9：2L(1 + h/2) − 2L(1 − h/2) = 2Lh", sp.expand(2 * LL * (1 + hh / 2) - 2 * LL * (1 - hh / 2) - 2 * LL * hh) == 0)
check("第4章 2Lh = 8.0e-18 m、光の波長 1.064e-6 m の約1300億分の1", rel(2 * 4000 * 1e-21, 8.0e-18) and rel(1.064e-6 / 8.0e-18, 1.3e11, 0.03))
trip = 2 * 4000 / c
check("第4章 1往復 約 3e-5 s は、140 Hz の周期の200分の1より短い", rel(trip, 3e-5, 0.12) and trip < (1 / 140) / 200)
check("第4章 何百回も往復すると、周期と同じ程度になる（だから「1往復」と断る）", 0.3 < 100 * trip * 140 and 300 * trip * 140 < 3)

# ── 第5章 ─────────────────────────────────────────
check("第5章 1.5倍：1→1.5、2→3、3→4.5。のびは 0.5、1、1.5 で距離に比例", [q * 1.5 for q in (1, 2, 3)] == [1.5, 3, 4.5] and [q * 1.5 - q for q in (1, 2, 3)] == [0.5, 1, 1.5])
s1, s2 = (float(re.search(rf"let {n} = ([\d.]+)", figs[figs.index("#let fig51"):])[1]) for n in ("s1", "s2"))
check("図5.1 格子の倍率は 1.5、波長（1ます）も 1.5 倍", abs(s2 / s1 - 1.5) < 1e-9)
check("第5章 c/H は約140億光年（H = 2.2e-18 /s）", rel(c / 2.2e-18 / ly, 1.4e10, 0.04))
check("第5章 1969/656.3 = 3.00、z = 2、出たとき 1/3", rel(1969 / 656.3, 3.00, 0.001))
ch = sp.symbols("chi", positive=True)
check("第5章 曲がり −S''/S：sin → 1、χ → 0、sinh → −1。円の周は 2π×半径 より短い・同じ・長い", [sp.simplify(-sp.diff(S, ch, 2) / S) for S in (sp.sin(ch), ch, sp.sinh(ch))] == [1, 0, -1] and math.sin(1) < 1 < math.sinh(1))
# 赤方偏移：a ∝ t^(2/3) で、番地の間隔が同じ2つの山。光が届くまでに a が3倍 → 間隔も3倍
te, dte = 1.0, 1e-6
t0_ = 3**1.5 * te
chi_ = 3 * (t0_**(1 / 3) - te**(1 / 3))
t0b = (chi_ / 3 + (te + dte)**(1 / 3))**3
check("第5章 式11：a が3倍になる旅で、波の山の間隔も3倍", rel((t0b - t0_) / dte, 3.0, 1e-3))

# ── 第6章 ─────────────────────────────────────────
af = sp.Function("a")(t)
k = sp.symbols("k", real=True)
rr = sp.symbols("r", positive=True)
gF = sp.diag(-1, af**2 / (1 - k * rr**2), af**2 * rr**2, af**2 * rr**2 * sp.sin(th)**2)
RF = ricci(gF, (t, rr, th, ph))
ad, add = sp.diff(af, t), sp.diff(af, t, 2)
check("第6章 R_tt = −3 a''/a（体積の縮む勢いの3分の1が、1つの向き）", sp.simplify(RF[0, 0] + 3 * add / af) == 0)
check("第6章 体積 a³ の勢いは 3a''/a + 6(a'/a)²。長さの勢いの3倍になるのは、止めておいた球（a' = 0）だけ", sp.simplify(sp.diff(af**3, t, 2) / af**3 - 3 * add / af - 6 * ad**2 / af**2) == 0)
Rsc = sum(gF.inv()[i, i] * RF[i, i] for i in range(4))
Gtt = sp.simplify(RF[0, 0] + Rsc / 2)
check("第6章 式12：G_tt = 3(a'²+k)/a² = 8πGρ から (a'/a)² = (8πG/3)ρ − k/a²", sp.simplify(Gtt - 3 * (ad**2 + k) / af**2) == 0)
check("第6章 2倍にふくらむと、体積8倍、物質 1/8、光 1/16", 2**3 == 8 and sp.Rational(1, 8) * sp.Rational(1, 2) == sp.Rational(1, 16))
# 保存 ρ' + 3(a'/a)(ρ + p) = 0
aa2 = sp.symbols("a", positive=True)
check("第6章 保存の式：p = 0 で a^-3、p = ρ/3 で a^-4", sp.simplify(sp.diff(aa2**-3, aa2) + 3 / aa2 * aa2**-3) == 0 and sp.simplify(sp.diff(aa2**-4, aa2) + 3 / aa2 * sp.Rational(4, 3) * aa2**-4) == 0)
check("第6章・図6.1 光が物質の1万分の1なら、a = 1万分の1で等しい（密度 1e12 倍）", abs(-3 * -4 - (-4 * -4 - 4)) < 1e-12 and -3 * -4 == 12)
rc0 = 3 * 2.2e-18**2 / (8 * math.pi * G)
check(f"第6章 臨界密度 {rc0:.2e} kg/m³、1 m³ に水素原子 {rc0 / 1.67e-27:.1f} 個（およそ5個）", rel(rc0, 8.7e-27, 0.01) and 4.5 < rc0 / 1.67e-27 < 5.5)
check("第6章 時刻 1/8 で a は 1/4", sp.Rational(1, 8)**sp.Rational(2, 3) == sp.Rational(1, 4))
at = t**sp.Rational(2, 3)
Hm = sp.simplify(sp.diff(at, t) / at)
check("第6章 a ∝ t^(2/3)：H = 2/(3t)、H² ∝ a^-3。時刻 1/8 で H は8倍、密度は64倍 = 8²", Hm == 2 / (3 * t) and sp.simplify(Hm**2 * at**3) == sp.Rational(4, 9) and 4**3 == 64 == 8**2)
# 図6.2：いま a = 1、膨張率 1。(a')² = Ω/a + (1 − Ω)
eta_ = sp.symbols("eta", positive=True)
a1, t1 = 1 - sp.cos(eta_), eta_ - sp.sin(eta_)
check("図6.2 k = 1（臨界密度の2倍）：a'² = 2/a − 1、最大は 2、いまは η = π/2", sp.simplify((sp.diff(a1, eta_) / sp.diff(t1, eta_))**2 - (2 / a1 - 1)) == 0 and a1.subs(eta_, sp.pi) == 2 and a1.subs(eta_, sp.pi / 2) == 1)
tau_ = sp.symbols("tau_", positive=True)
ak0 = (1 + sp.Rational(3, 2) * tau_)**sp.Rational(2, 3)
check("図6.2 k = 0：a'² = 1/a、いま a = 1", sp.simplify(sp.diff(ak0, tau_)**2 - 1 / ak0) == 0 and ak0.subs(tau_, 0) == 1)
A_, B_ = 0.3 / 1.4, 0.3 / (2 * 0.7**1.5)
ok = True
for q in (0.5, 1.0, 2.0, 3.0):
    a_ = A_ * (math.cosh(q) - 1)
    da = A_ * math.sinh(q) / (B_ * (math.cosh(q) - 1))
    ok &= abs(da**2 - (0.3 / a_ + 0.7)) < 1e-9
check("図6.2 k = −1（0.3倍）：a'² = 0.3/a + 0.7", ok)
check("第6章 臨界密度以下では a'² がいつも正で、止まらない", all(Om0 / q + (1 - Om0) > 0 for Om0 in (0.3, 1.0) for q in (1, 10, 1e3, 1e6)))

# ── 別行の式の数 ───────────────────────────────────
cnt = {n: len(re.findall(r"(?m)^\$ ", (HERE / f"ch{n}.typ").read_text())) for n in range(1, 7)}
check(f"別行の式：{cnt}、合わせて12本", sum(cnt.values()) == 12 and max(cnt.values()) <= 3)

print("ALL OK" if ok_all else "SOME NG")
