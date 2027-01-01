#!/usr/bin/env python3
"""問題集 第28巻「放射」基本1〜9 の検算（甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と数値
（輪の積分、遅れた時刻の方程式の根、電荷ごとの場の和、時間平均の数値積分）で確かめる。
書式は本編 volumes/v01/checks/check_v01.py と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p28/checks/check_p28_kihon.py"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad
from scipy.optimize import brentq

ok_all = True
pi = math.pi
C = 3.0e8
MU0 = 4e-7 * pi
S5 = math.sqrt(5)


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b=0):
    return sp.simplify(sp.sympify(a) - sp.sympify(b)) == 0


def close(a, b, tol=1e-9):
    return bool(np.all(np.abs(np.asarray(a) - np.asarray(b)) <= tol * np.maximum(1.0, np.abs(np.asarray(b)))))


def shown(exact, text):
    """解説に書いた丸めた値 text（文字列）が、丸める前の値 exact を同じけた数で四捨五入したものか（指数の形 "1.7e-3" も可）"""
    v = Decimal(repr(float(exact)))
    t = Decimal(text)
    return v.quantize(Decimal((0, (1,), t.as_tuple().exponent)), rounding=ROUND_HALF_UP) == t


def favg(f, T, n=4096):
    """周期 T の関数の1周期の平均（等間隔の点の平均。三角関数の多項式なら正確）"""
    return float(np.mean([f(T * i / n) for i in range(n)]))


# ───────── 基本1：輪の知らせ（b = 1、P = (2,0)、c = 1、μ0 I0/4π = 1）
N1 = 200000
ang = (np.arange(N1) + 0.5) * 2 * pi / N1
Rl = np.hypot(2 - np.cos(ang), np.sin(ang))
dl = 2 * pi / N1 * np.array([-np.sin(ang), np.cos(ang)])


def Avec(T):
    on = Rl < T
    return (dl[:, on] / Rl[on]).sum(axis=1)


check("基本1(1) 最も近い点の距離 b、最も遠い点 3b、y 軸の上の点 √5 b", close([Rl.min(), Rl.max()], [1, 3], 1e-6) and close(math.hypot(2, 1), S5))
check("基本1(1) 距離は x = b の点から x = −b の点まで増え続ける", np.all(np.diff(Rl[ang < pi]) > 0))
on = Rl < S5
check("基本1(1) ct = √5 b で効くのは、ちょうど x > 0 の半分", np.array_equal(on, np.cos(ang) > 0) and close(on.mean(), 0.5, 1e-4))
check("基本1(1) ct = b では長さ0（触れるだけ）、3b では全体", (Rl < 1).mean() == 0 and (Rl < 3).mean() == 1.0)
b1 = 0.30
check("基本1(2) b/c = 1.0 ns、√5b/c = 2.2 ns、3b/c = 3.0 ns", shown(b1 / C * 1e9, "1.0") and shown(S5 * b1 / C * 1e9, "2.2") and shown(3 * b1 / C * 1e9, "3.0") and shown(2.24 * b1 / C * 1e9, "2.2") and shown(S5, "2.24"))
Tg = np.linspace(0.5, 3.6, 311)
Ag = np.array([Avec(T) for T in Tg])
check("基本1(2) t < b/c で A = 0、t > 3b/c で一定", np.all(Ag[Tg < 1] == 0) and np.ptp(Ag[Tg > 3.0001, 1]) < 1e-12)
check("基本1(3) A の x 成分はいつも 0", np.max(np.abs(Ag[:, 0])) < 1e-4)
up = (Tg > 1.01) & (Tg < S5)
dn = (Tg > S5 + 0.01) & (Tg < 2.99)
check("基本1(3) A_y は √5 b/c まで増え、そのあと減る（E_y = −∂A_y/∂t は負→正）", np.all(np.diff(Ag[up, 1]) > 0) and np.all(np.diff(Ag[dn, 1]) < 0))
Amax, Aend = Avec(S5)[1], Avec(4)[1]
check("基本1(3)・図3 最後の一定値は正で、最大の約0.55倍", Aend > 0 and shown(Aend / Amax, "0.55"))


def ay(T, n=60):  # 図3 の Typst の計算と同じ中点の和
    ca = (5 - T * T) / 4
    al = pi if ca <= -1 else math.acos(ca)
    f = (np.arange(n) + 0.5) / n * al
    return 2 * np.sum(np.cos(f) / np.sqrt(5 - 4 * np.cos(f))) * al / n


check("基本1 図3 の曲線（中点の和）は輪の和と 0.1% で一致", all(abs(ay(T) - Avec(T)[1]) < 1e-3 * Amax for T in (1.2, 1.7, S5, 2.6, 2.9, 3.5)))


def ends(D):  # O から D の点までの、輪の最も近い・遠い距離
    r = np.hypot(D - np.cos(ang), np.sin(ang))
    return r.min(), r.max()


check("基本1 確かめ：P を O に近づけると始まりも終わりも b/c。D = 2b では続く時間が 2b/c", close(ends(1e-9), (1, 1), 1e-6) and close(np.ptp(ends(2.0)), 2, 1e-6))
up_h, dn_h = Amax, Amax - Aend
check("基本1 確かめ：E_y の時間積分 = −(最後の A_y) < 0、下がった高さ < 上がった高さ", -Aend < 0 and dn_h < up_h)
check("基本1 誤り1：ct = 2b は 2.0 ns、効くのは輪の約42%", shown(2 * b1 / C * 1e9, "2.0") and shown((Rl < 2).mean() * 100, "42"))
ok = True
for T in (1.3, 1.8, 2.1, 2.5, 2.9):
    a_ = math.acos((5 - T * T) / 4)
    h = 1e-4
    al = lambda x: math.acos((5 - x * x) / 4)
    A_ = lambda x: 2 * quad(lambda f: math.cos(f) / math.sqrt(5 - 4 * math.cos(f)), 0, al(x), epsabs=1e-13)[0]
    ok &= abs((A_(T + h) - A_(T - h)) / (2 * h) - math.cos(a_) / math.sin(a_)) < 1e-5
check("基本1 もう一歩：E_y = −(μ0 I0 c/4πb) cosα/sinα（効く部分の中心角の半分 α）", ok)
check("基本1 もう一歩：始まりと終わりで cosα/sinα は限りなく大きい", 1 / math.tan(math.acos((5 - 1.000001**2) / 4)) > 900 and 1 / math.tan(math.acos((5 - 2.999999**2) / 4)) < -500)

# ───────── 基本2：近くでは遅れが見えない
w, p0, r, t, c_ = sp.symbols("omega p0 r t c", positive=True)
k = w / c_
u = t - r / c_
ptr = p0 * sp.cos(w * u)
inner = ptr / r**2 + sp.diff(ptr, t) / (r * c_)
F = sp.sqrt(1 + (k * r) ** 2)
psi = k * r - sp.atan(k * r)
g2 = sp.lambdify((r, t), (inner - p0 / r**2 * F * sp.cos(w * t - psi)).subs({p0: 1, w: 1.7, c_: 1}))
check("基本2(1) F = √(1+(kr)²)、ψ = kr − arctan kr", all(abs(g2(a, s)) < 1e-12 * max(1, a**-2) for a in (0.05, 0.6, 3.0, 9.0) for s in (0.0, 0.7, 2.2, 5.1)))
ps = lambda x: x - math.atan(x)


def peak_lag(x):  # ω = 1、c = 1、k = 1：cos u − x sin u が最大になる時刻（数値で探す）
    f = lambda s: math.cos(s - x) - x * math.sin(s - x)
    df = lambda s: -math.sin(s - x) - x * math.cos(s - x)
    s0 = max(np.linspace(-0.2, x + 0.1, 20001), key=f) if x < 3 else max(np.linspace(x - 2, x, 20001), key=f)
    return brentq(df, s0 - 1e-2, s0 + 1e-2, xtol=1e-14)


check("基本2(2) φ の山の遅れを数値で探しても ψ と同じ", all(abs(peak_lag(x) - ps(x)) < 1e-9 for x in (0.1, 1.0, 10.0)))
check("基本2(2) ψ(0.1) = 3.3×10⁻⁴、ψ(1) = 0.215、ψ(10) = 8.529（8.53）", shown(ps(0.1), "3.3e-4") and shown(0.1**3 / 3, "3.3e-4") and shown(ps(1), "0.215") and shown(ps(10), "8.529") and shown(ps(10), "8.53"))
check("基本2 与えた値：π/4 = 0.785、arctan 10 = 1.471、arctan x の展開", shown(pi / 4, "0.785") and shown(math.atan(10), "1.471") and sp.series(sp.atan(r), r, 0, 5).removeO() == r - r**3 / 3)
x_ = sp.symbols("x", positive=True)
check("基本2(2) ψ < kr、kr → ∞ で kr − π/2 に近づく", all(0 < ps(x) < x for x in np.linspace(0.01, 10, 200)) and sp.limit(sp.pi / 2 - sp.atan(x_), x_, sp.oo) == 0)
e_ = sp.symbols("epsilon", positive=True)
pf = sp.Function("p")
gen = sp.sin(t) + 3 * t**2 + sp.exp(-t)  # cos に限らない p でも
ser = sp.series(gen.subs(t, t - e_) + e_ * sp.diff(gen, t).subs(t, t - e_), e_, 0, 2).removeO()
check("基本2(3) p(t−ε) + εṗ(t−ε) は ε の1次まで p(t)", eq(sp.expand(ser - gen)))
osc = sp.cos(w * t)
ser2 = sp.series(osc.subs(t, t - e_) + e_ * sp.diff(osc, t).subs(t, t - e_), e_, 0, 3).removeO()
check("基本2(3) 2次の項は −ε²p̈/2 = (ωε)²p/2 で、p と同じ位相。ψ は3次から", eq(sp.expand(ser2 - osc), (w * e_) ** 2 * osc / 2) and eq(sp.series(x_ - sp.atan(x_), x_, 0, 5).removeO(), x_**3 / 3))
rise = lambda s: math.sin(s) ** 3 if s > 0 else 0.0
check("基本2(3) 時刻0まで p = 0 なら、φ は t = r/c まで 0（1次の先どりは効かない）", rise(1.99 - 2) == 0.0 and rise(2.01 - 2) > 0)
check("基本2 確かめ：kr → 0 で F → 1、kr が大きいと F/(kr) → 1", sp.limit(sp.sqrt(1 + x_**2), x_, 0) == 1 and sp.limit(sp.sqrt(1 + x_**2) / x_, x_, sp.oo) == 1)
lam = C / 80e6
r2 = 0.1 * lam / (2 * pi)
check("基本2 確かめ：80 MHz、λ = 3.75 m、r = 6.0 cm、r/c = 0.20 ns、ψ/ω = 6.6×10⁻¹³ s（約300分の1）", close(lam, 3.75) and shown(r2 * 100, "6.0") and shown(r2 / C * 1e9, "0.20") and shown(ps(0.1) / (2 * pi * 80e6), "6.6e-13") and 295 < (r2 / C) / (ps(0.1) / (2 * pi * 80e6)) < 305)
check("基本2 誤り1：kr + arctan kr は 0.1 で 0.20、1 で 1.785。誤り2：1 − 45 = −44", shown(0.1 + math.atan(0.1), "0.20") and shown(1 + math.atan(1), "1.785") and close(1 - math.degrees(math.atan(1)), -44))
vp = lambda x: 1 / (1 - 1 / (1 + x * x))
check("基本2 もう一歩：山の速さ c(1+(kr)²)/(kr)²、kr=1 で 2c、0.1 で約100c、遠くで c", eq(w / sp.diff(psi, r), c_ * (1 + (k * r) ** 2) / (k * r) ** 2) and close(vp(1), 2) and close(vp(0.1), 101) and abs(vp(1e4) - 1) < 1e-7)

# ───────── 基本3：見る向きで振動数が変わる（q a = 1、ω = 1）
T = sp.symbols("T", real=True)
pos = sp.Matrix([sp.cos(T), 0, sp.cos(2 * T)])
pdd = pos.diff(T, 2)


def Efar(n):  # E1 を単位とする
    n = sp.Matrix(n)
    return sp.simplify(n * n.dot(pdd) - pdd)


check("基本3(1) x 軸の上 (0,0,4cos2ωt)、z 軸の上 (cosωt,0,0)", Efar([1, 0, 0]) == sp.Matrix([0, 0, 4 * sp.cos(2 * T)]) and Efar([0, 0, 1]) == sp.Matrix([sp.cos(T), 0, 0]))
Ey = Efar([0, 1, 0])
check("基本3(2) y 軸の上 Z = 8X² − 4、電荷の道すじ z/a = 2(x/a)² − 1、縦が4倍", eq(sp.expand_trig(Ey[2] - (8 * Ey[0] ** 2 - 4))) and eq(sp.expand_trig(pos[2] - (2 * pos[0] ** 2 - 1))) and eq(Ey[2] - 4 * pos[2]) and eq(Ey[0] - pos[0]))
pnum = sp.lambdify(T, list(pdd))
avP = favg(lambda s: sum(v * v for v in pnum(s)), 2 * pi)
ax, az = favg(lambda s: pnum(s)[0] ** 2, 2 * pi), favg(lambda s: pnum(s)[2] ** 2, 2 * pi)
check("基本3(3) <|p̈|²> = 17/2 → 17μ0q²a²ω⁴/(12πc)、x と z の分は 1:16", close(avP, 8.5) and close(az / ax, 16) and close(avP / 6, 17 / 12))
# 遠くの球面で実際に積分しても同じ（方向ごとの |E|² を足す）
th, ph = np.meshgrid((np.arange(200) + 0.5) * pi / 200, (np.arange(200) + 0.5) * 2 * pi / 200, indexing="ij")
nn = np.array([np.sin(th) * np.cos(ph), np.sin(th) * np.sin(ph), np.cos(th)])
tot = 0.0
for s in np.arange(32) * 2 * pi / 32:
    v = np.array(pnum(s), dtype=float)
    e2 = v @ v - np.tensordot(v, nn, 1) ** 2
    tot += (e2 * np.sin(th)).sum() * (pi / 200) * (2 * pi / 200) / 32
check("基本3(3) 球面での積分（∫|E|²dΩ の平均 = (8π/3)·17/2）とも一致", abs(tot / (8 * pi / 3 * 8.5) - 1) < 1e-4)
check("基本3 確かめ：z を止めると <p̈²> = 1/2（μ0q²a²ω⁴/12πc）、45° で X = 1/√2、Z = 0", close(ax, 0.5) and eq(Ey[0].subs(T, sp.pi / 4), 1 / sp.sqrt(2)) and Ey[2].subs(T, sp.pi / 4) == 0 and 8 * sp.Rational(1, 2) - 4 == 0)
s2 = 1 / sp.sqrt(2)
Ed = Efar([s2, 0, s2])
thh = sp.Matrix([s2, 0, -s2])
check("基本3 もう一歩：まん中の向きは直線偏光で (cosωt − 4cos2ωt)/√2", eq(Ed.dot(thh) - (sp.cos(T) - 4 * sp.cos(2 * T)) / sp.sqrt(2)) and sp.simplify(Ed - thh * Ed.dot(thh)) == sp.zeros(3, 1))

# ───────── 基本4：2本のアンテナ（P1 = 1）
Pn = lambda ds: 2 * favg(lambda s: sum(math.cos(s - d) for d in ds) ** 2, 2 * pi, 256)
check("基本4(1) P = 2P1(1+cosδ) = 4P1cos²(δ/2)", all(close(Pn([0, d]), 2 * (1 + math.cos(d))) and close(Pn([0, d]), 4 * math.cos(d / 2) ** 2) for d in (0, 0.4, 1.9, 3.0, pi)))
check("基本4(1) 同位相 4、逆位相 0、δ の平均 2", close(Pn([0, 0]), 4) and close(Pn([0, pi]), 0) and close(np.mean([Pn([0, d]) for d in np.arange(64) * 2 * pi / 64]), 2))
check("基本4(1) 和を積に直す式", eq(sp.expand_trig(sp.cos(T) + sp.cos(T - x_) - 2 * sp.cos(x_ / 2) * sp.cos(T - x_ / 2)).subs({T: 0.3, x_: 1.1}).evalf(20).round(15)))
check("基本4(2) 1本あたり 4P1/2 = 2P1、同じ I0 で放射抵抗は2倍", Pn([0, 0]) / 2 == 2)
src = lambda P, Rw: (P / 2 + Rw) / (1 + Rw)  # 電源1つの電力の、1本だけのときとの比（Rw：導線の抵抗 ÷ 放射抵抗）
check("基本4 条件：電源の電力がちょうど2倍・0倍になるのは、導線の抵抗が0のときだけ（Rw = 1 なら 1.5倍・0.5倍）", close([src(4, 0), src(0, 0), src(4, 1), src(0, 1)], [2, 0, 1.5, 0.5]))


# 軸に垂直に間隔 x/k だけ離れた2つの双極子：相手の電場（近くの項も入れた正確な式）に対して電源がする仕事率 −(1/2)Re[J* E]（J = −iωp）を、P1 で割る
def mutual(d, x):
    E = -np.exp(1j * x) * (1 / x**3 - 1j / x**2 - 1 / x) * np.exp(1j * d)  # (k³ p/4πε0) を単位、p2 = p e^{+i d}（e^{-iωt} の約束で遅れ d）
    P = -0.5 * np.real(np.conj(-1j) * E)  # (ω k³ p²/4πε0) を単位
    return P * 3  # P1 = ωk³p²/(12πε0)


check("基本4(2) 相手の電場に対して電源がする仕事：δ=0 で +P1（合わせて 2P1）、δ=π で −P1（合わせて 0）", abs(mutual(0, 1e-2) - 1) < 1e-3 and abs(mutual(pi, 1e-2) + 1) < 1e-3)
rng = np.random.default_rng(28)
for N in (2, 10):
    d = rng.uniform(0, 2 * pi, (200000, N))
    av = np.mean(np.abs(np.exp(1j * d).sum(axis=1)) ** 2)
    check(f"基本4(3) N = {N}：同位相 N² = {N * N}、でたらめの平均 N = {N}", close(abs(sum([1] * N)) ** 2, N * N) and abs(av / N - 1) < 0.02)
check("基本4(3) P1 = 1.0 W、N = 10：100 W（1本 10 W）、10 W（1本 1.0 W）", 10**2 * 1.0 == 100 and 100 / 10 == 10 and 10 / 10 == 1)
check("基本4 確かめ：δ = 90° で 2P1、N = 1 で P1", close(Pn([0, pi / 2]), 2) and close(Pn([0.7]), 1))
Fx = lambda x: 1.5 * (math.sin(x) / x + math.cos(x) / x**2 - math.sin(x) / x**3)
check("基本4 もう一歩：間隔が波長よりずっと長いと、混ざった項 F → 0（20λ で 1.2% より小）", abs(Fx(2 * pi * 20.3)) < 0.012 and close(mutual(0, 2.3), Fx(2.3)))

# ───────── 基本5：放射する動き・しない動き（ω = 1）
zz = lambda s: 2 + 0.5 * math.cos(s)
check("基本5(1) (ア) p = q z − q z = 0、(ウ) p = 0", all(zz(s) + (-zz(s)) == 0 for s in (0, 1, 2)) and all(close(np.array([math.cos(s), math.sin(s)]) / 2 + np.array([-math.cos(s), -math.sin(s)]) / 2, 0) for s in (0, 1, 2)))
q_, l_ = sp.symbols("q ell", positive=True)
s_ = sp.Matrix([sp.cos(w * t), sp.sin(w * t)]) * l_ / 2
pI = q_ * s_ + (-q_) * (-s_)
pw = lambda v: sp.simplify(v.diff(t, 2).dot(v.diff(t, 2)))  # |p̈|²
pU = lambda Q: Q * s_ + q_ * (-s_)  # (ウ) の片方の電荷を Q にしたとき
check("基本5(1) (イ) |p̈| = qℓω²（一定で、0ではない）", eq(pw(pI), (q_ * l_ * w**2) ** 2))
check("基本5(2) 3q と q の棒は、p も電力も (イ) と同じ（1倍）", sp.simplify(pU(3 * q_) - pI) == sp.zeros(2, 1) and eq(pw(pU(3 * q_)) / pw(pI), 1))
rhoN = lambda N, f, s: sum(math.cos(f - 2 * pi * j / N - s) ** 40 for j in range(N))
check("基本5(1) (エ) 一様な輪：回しても電荷の分布は変わらない（粒が多いほど一様に近づく）", np.ptp([rhoN(400, 0.3, s) for s in np.linspace(0, 1, 50)]) < 1e-9)


def retard_pot(N, X, tt, v=0.3, h=0.8):
    """N 個の点電荷（合計1）が半径1の輪を角速度 v（c=1）で回るときの φ（正確な遅れた時刻とリエナール-ヴィーヒェルトの係数）"""
    out = 0.0
    for j in range(N):
        f = lambda s: 2 * pi * j / N + v * s
        g = lambda s: s - tt + math.dist(X, (math.cos(f(s)), math.sin(f(s)), 0))
        s = brentq(g, tt - 30, tt, xtol=1e-13)
        Rv = np.array(X) - np.array([math.cos(f(s)), math.sin(f(s)), 0])
        vv = v * np.array([-math.sin(f(s)), math.cos(f(s)), 0])
        out += 1 / N / (np.linalg.norm(Rv) - Rv @ vv)
    return out


X5 = (2.0, 0.5, 0.8)
stat = quad(lambda f: 1 / math.dist(X5, (math.cos(f), math.sin(f), 0)), 0, 2 * pi)[0] / (2 * pi)
vals = [retard_pot(40, X5, tt) for tt in (0.0, 0.13, 0.31)]
check("基本5(1) (エ) 粒を増やすと φ は時刻によらず、止まった輪の静的な値と一致", np.ptp(vals) < 1e-6 and abs(vals[0] / stat - 1) < 1e-6)
v1 = [retard_pot(3, X5, tt) for tt in np.linspace(0, 2 * pi / 0.3, 13)[:-1]]
check("基本5 もう一歩：粒が N 個なら 1/N 回転ごとに同じ値（N=3 で時間変化が残り、周期は1回転の1/3）", np.ptp(v1) > 1e-3 and close(retard_pot(3, X5, 0.4), retard_pot(3, X5, 0.4 + 2 * pi / 0.3 / 3), 1e-9))
shell = lambda R0, d: quad(lambda c0: 0.5 * (d - R0 * c0) / (R0 * R0 + d * d - 2 * R0 * d * c0) ** 1.5, -1, 1)[0]
check("基本5(1) (オ) 球面の電荷を足した外の電場は、半径によらず Q/(4πε0r²)", all(close(shell(R0, 3.0), 1 / 9, 1e-8) for R0 in (0.5, 1.0, 1.7, 2.5)))
check("基本5(3) 向かい合う部分の加速度の和は0（輪全体でも0）", abs(np.exp(1j * ang).sum()) < 1e-6)
alone = lambda Q: pw(Q * s_)  # 粒1つだけの |p̈|²
check("基本5 誤り1：電力の和で比べると 5倍、(ウ) は (イ) の1倍になってしまう", eq((alone(3 * q_) + alone(q_)) / (alone(q_) + alone(-q_)), 5) and eq((alone(q_) + alone(q_)) / (alone(q_) + alone(-q_)), 1))
Q_ = sp.symbols("Q", real=True)
check("基本5 確かめ：片方が Q なら電力は (Q − q)² に比例。Q = −q と 3q で 4q²、Q = q で 0", eq(pw(pU(Q_)), (Q_ - q_) ** 2 * (l_ * w**2 / 2) ** 2) and [sp.expand((v - q_) ** 2) for v in (-q_, 3 * q_, q_)] == [4 * q_**2, 4 * q_**2, 0])

# ───────── 基本6：2回の散乱（r_e² = 1）
n1 = np.array([1.0, 0, 0])
dsdo = lambda e, n: 1 - (np.array(e) @ np.array(n)) ** 2
exv, eyv, ezv = np.eye(3)
check("基本6(1) x 偏光は 0、y 偏光は 1、自然光では 1/2。届くのは y の偏光だけ", dsdo(exv, n1) == 0 and dsdo(eyv, n1) == 1 and (dsdo(exv, n1) + dsdo(eyv, n1)) / 2 == 0.5)
Esc = lambda e, n: np.array(n) * (np.array(n) @ np.array(e)) - np.array(e)
check("基本6(1) 散乱された電場の向きは y", close(np.abs(Esc(eyv, n1)), [0, 1, 0]) and close(Esc(exv, n1), 0))
nps = lambda s: np.array([0, math.sin(s), math.cos(s)])
deg = math.radians
check("基本6(2) r_e²cos²ψ。0°・180° で 1、45°・135°・225°・315° で 1/2、90°・270° で 0", all(close(dsdo(eyv, nps(s)), math.cos(s) ** 2) for s in np.linspace(0, 6, 30)) and close([dsdo(eyv, nps(deg(d))) for d in (0, 180, 45, 135, 225, 315, 90, 270)], [1, 1, 0.5, 0.5, 0.5, 0.5, 0, 0]))
check("基本6(3) 自然光を直接当てると、どの ψ でも 1/2", all(close((dsdo(eyv, nps(s)) + dsdo(ezv, nps(s))) / 2, 0.5) for s in np.linspace(0, 6, 30)))
check("基本6(3) z や x の向きにもゆれると ±y の向きに光が残る", dsdo(ezv, nps(pi / 2)) == 1 and dsdo(exv, nps(pi / 2)) == 1 and close(np.abs(Esc(ezv, n1)), [0, 0, 1]))
check("基本6 確かめ：cos²ψ の1周の平均は 1/2", close(favg(lambda s: math.cos(s) ** 2, 2 * pi), 0.5))
check("基本6 誤り：sin²ψ の最大は ±y、cos45° = 0.71、cosψ + sinψ は ψ による", close(math.sin(pi / 2) ** 2, 1) and shown(math.cos(pi / 4), "0.71") and abs(math.cos(0.2) + math.sin(0.2) - 1) > 0.1)

# ───────── 基本7：棒と輪
EA = Esc(ezv, exv)  # μ0 p̈/(4πr) を単位
BA = np.cross(exv, EA)
EB = np.cross(exv, ezv)
BB = np.cross(exv, EB)
check("基本7(1) A：E は −z、B は +y。B：E は −y、B は −z。E×B は +x", close(EA, -ezv) and close(BA, eyv) and close(EB, -eyv) and close(BB, -ezv) and close(np.cross(EA, BA), exv) and close(np.cross(EB, BB), exv))
tab = [[abs(E @ ezv), abs(E @ eyv), abs(B @ ezv), abs(B @ eyv)] for E, B in ((EA, BA), (EB, BB))]
check("基本7(2) 表：A →(できる, できない, できない, できる)、B →(できない, できる, できる, できない)", tab == [[1, 0, 0, 1], [0, 1, 1, 0]])


def emf(E0, n, kk=0.05, a=1.0, ph=0.7, M=720):
    """進む向き x の平面波 E = E0 cos(kx − ph) を、軸 n・半径 a の輪にそって線積分したもの。kπa² で割る（ph = π/2 が最大の時刻）"""
    n = np.array(n, float)
    h = np.array([0.3, 0.5, 0.81])
    e1 = np.cross(n, h); e1 /= np.linalg.norm(e1)
    e2 = np.cross(n, e1)
    f = np.arange(M) * 2 * pi / M
    pts = a * (np.outer(np.cos(f), e1) + np.outer(np.sin(f), e2))
    tl = a * (np.outer(-np.sin(f), e1) + np.outer(np.cos(f), e2)) * 2 * pi / M
    return float(np.sum((tl @ np.array(E0, float)) * np.cos(kk * pts[:, 0] - ph))) / (kk * pi * a * a)


check("基本7(2)・確かめ 輪にそった電場の線積分でも、輪の4つの組の判定が同じ", abs(emf(EA, ezv, ph=pi / 2)) < 1e-9 and abs(abs(emf(EA, eyv, ph=pi / 2)) - 1) < 1e-3 and abs(abs(emf(EB, ezv, ph=pi / 2)) - 1) < 1e-3 and abs(emf(EB, eyv, ph=pi / 2)) < 1e-9)
check("基本7(3) 軸を β 回した輪の起電力は |sinβ| に比例、β = 0 で 0、90° で最大", all(abs(abs(emf(EA, (math.cos(b), math.sin(b), 0), ph=pi / 2)) - abs(math.sin(b))) < 1e-3 for b in (0, 0.3, 1.0, pi / 2, 2.2)))
check("基本7(3) sin5° = 0.087（8.7%）、cos5° = 0.996（99.6%）", shown(math.sin(deg(5)), "0.087") and shown(100 * math.sin(deg(5)), "8.7") and shown(math.cos(deg(5)), "0.996") and shown(100 * math.cos(deg(5)), "99.6"))
check("基本7 誤り：軸 x の輪では、A でも B でも B·n = 0", BA @ exv == 0 and BB @ exv == 0)
check("基本7 もう一歩：最大の起電力 ωB0S = (2πS/λ)E0（線積分 = kπa²E0）", abs(abs(emf(EA, eyv, ph=pi / 2)) * 1 - 1) < 1e-3)

# ───────── 基本8：輪とコンデンサー
b8, L8, f8 = 0.050, 0.24e-6, 1.0e8
lam8 = C / f8
Rr = 3.07e5 * (b8 / lam8) ** 4
Rex = MU0 * pi * b8**4 * (2 * pi * f8) ** 4 / (6 * C**3)
check("基本8(2) λ = 3.0 m、b/λ = 1/60、60⁴ = 1.296×10⁷、R_rad = 0.0237 Ω（もとの式 μ0πb⁴ω⁴/6c³ でも）", close(lam8, 3.0) and close(b8 / lam8, 1 / 60) and 60**4 == 12960000 and shown(Rr, "0.0237") and shown(Rex, "0.0237") and shown(Rr, "0.024"))
g8 = Rr / L8
check("基本8(2) 1/γ = 1.01×10⁻⁵ s（約 10 μs）、Q = 6.4×10³、γT = 9.9×10⁻⁴", shown(1 / g8, "1.01e-5") and shown(1e6 / g8, "10") and shown(2 * pi * f8 / g8, "6.4e3") and shown(6.28e8 * 0.24e-6 / 0.0237, "6.4e3") and shown(g8 / f8, "9.9e-4"))
# 回路の式 L q'' + R q' + q/C = 0 を数値で解いて、エネルギーが e^{-γt} で減ることを確かめる
Cc = 1 / ((2 * pi * f8) ** 2 * L8)
s8 = np.roots([L8, Rr, 1 / Cc])
n8 = 1000
tt = np.arange(0, 3) * n8 / f8
A8 = np.linalg.solve(np.array([[1, 1], [s8[0], s8[1]]]), np.array([1, 0]))
qq = lambda s: (A8 @ np.exp(np.outer(s8, np.atleast_1d(s)))).real
ii = lambda s: ((A8 * s8) @ np.exp(np.outer(s8, np.atleast_1d(s)))).real
U8 = lambda s: 0.5 * L8 * ii(s) ** 2 + 0.5 * qq(s) ** 2 / Cc
check("基本8(1) 回路の方程式の解でも、エネルギーは e^{−R_rad t/L} で減る", close(U8(tt)[1:] / U8(tt)[0], np.exp(-g8 * tt[1:]), 1e-3))
m_, ta, A_s, w0 = sp.symbols("m tau A omega0", positive=True)
v0 = w0 * A_s
check("基本8(3) γ = ω0²τ、エネルギー mv0²/2、電力 (mω0²τ)v0²/2", eq((m_ * ta * w0**4 * A_s**2 / 2) / (m_ * w0**2 * A_s**2 / 2), w0**2 * ta) and eq(m_ * v0**2 / 2, m_ * w0**2 * A_s**2 / 2) and eq(m_ * w0**2 * ta * v0**2 / 2, m_ * ta * w0**4 * A_s**2 / 2))
check("基本8 確かめ：1/γ のあいだに約1000回振動", abs(f8 / g8 / 1000 - 1) < 0.02)
check("基本8 誤り：振れ幅が 1/e になる時間 20 μs、磁場の平均だけなら 5 μs", shown(2e6 / g8, "20") and shown(0.5e6 / g8, "5"))
a8, sig = 1.2e-3, 5.8e7
dsk = 1 / math.sqrt(pi * f8 * MU0 * sig)
Rcu = 2 * pi * b8 / (2 * pi * a8 * dsk * sig)
check("基本8 もう一歩：半径 1.2 mm の銅線で約 0.11 Ω、放射抵抗の4倍あまり（表皮の深さ 7 μm ≪ 1.2 mm）", shown(Rcu, "0.11") and 4 < Rcu / Rr < 5 and dsk < 1e-5)
check("基本8 L = 0.24 μH は半径 1.2 mm の導線の1巻きの輪としてもっともらしい（μ0b(ln(8b/a)−2)）", abs(MU0 * b8 * (math.log(8 * b8 / a8) - 2) / L8 - 1) < 0.02)

# ───────── 基本9：止まったことを、まだ知らない（m と ns で測る。c = 0.30 m/ns、v = 0.18 m/ns）
cc, vv = 0.30, 0.18


def phi9(X, tt):  # φ/φ0。遅れた時刻の方程式を数値で解く
    wp = lambda s: vv * s if s < 0 else 0.0
    s = brentq(lambda s: s - tt + abs(X - wp(s)) / cc, tt - 200, tt, xtol=1e-13)
    vel = vv if s < 0 else 0.0
    R = X - wp(s)
    return 3.0 / (abs(R) - R * vel / cc), s


check("基本9 v = 0.60c = 0.18 m/ns、t1 = 10 ns", close(vv, 0.6 * cc) and close(3.0 / cc, 10))
check("基本9(1) t < 10 ns では遅れた時刻が負で 3/(3 − 0.18t)、あとは正で 1", all(phi9(3.0, tt)[1] < 0 and close(phi9(3.0, tt)[0], 3 / (3 - 0.18 * tt), 1e-8) for tt in (-10, -3, 0.5, 5, 9.99)) and all(phi9(3.0, tt)[1] > 0 and close(phi9(3.0, tt)[0], 1) for tt in (10.01, 15, 20)))
check("基本9(2) −10 ns で 0.625、0 ns で 1、直前 2.5、直後 1", close([phi9(3.0, tt)[0] for tt in (-10, 0, 10 - 1e-9, 10 + 1e-9)], [0.625, 1, 2.5, 1], 1e-6))
check("基本9(3) (ア) 1/(1−0.60) = 2.5、(イ) x = 1.8 m、距離 1.2 m で 2.5", close(1 / 0.4, 2.5) and close(vv * 10, 1.8) and close(3 / (3 - 1.8), 2.5))
check("基本9(4) x = −3.0 m：3/(3 + 0.18t)、−10 ns で 2.5、直前 0.625、直後 1", all(close(phi9(-3.0, tt)[0], 3 / (3 + 0.18 * tt), 1e-8) for tt in (-10, -4, 3, 9.9)) and close([phi9(-3.0, tt)[0] for tt in (-10, 10 - 1e-9, 10 + 1e-9)], [2.5, 0.625, 1], 1e-6) and close(1 / 1.6, 0.625))
check("基本9 誤り1：t = 5 ns の遅れた時刻は負", phi9(3.0, 5)[1] < 0)
check("基本9 もう一歩：cA_x のとび 0.60×2.5 = 1.5 と φ のとび 2.5 − 1 = 1.5 が等しい（後ろも 0.375）", close(0.6 * 2.5, 2.5 - 1) and close(0.6 * 0.625, 1 - 0.625))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
