#!/usr/bin/env python3
"""問題集 第1巻「変化を数える」基本1〜10 の検算（係 P1）。
問題文・解説・確かめ・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と数値（細かい刻みで運動を追う計算、
数値積分）で確かめる。書式は本編 volumes/v01/checks/check_v01.py と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p01/checks/check_p01_kihon.py"""
import math

import numpy as np
import sympy as sp

t, s, x, u, h = sp.symbols("t s x u h", real=True)
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(a - b)) == 0


def close(a, b, tol=1e-6):
    return abs(float(a) - float(b)) <= tol * max(1.0, abs(float(b)))


def shown(exact, text):
    """解説に書いた丸めた値 text（文字列）が、丸める前の値 exact を同じけた数で丸めたものか"""
    from decimal import ROUND_HALF_UP, Decimal
    v = Decimal(str(sp.N(sp.sympify(exact), 30)))
    return v.quantize(Decimal(text), rounding=ROUND_HALF_UP) == Decimal(text)


# ── 基本1　2人が出会うとき、いちばん離れるとき ─────────────────
xA = 2 * t
xB1 = 8 * t - t**2          # 0 <= t <= 4（ブレーキ中）
xB2 = sp.Integer(16)        # t >= 4（止まっている）


def xB(tt):
    return xB1.subs(t, tt) if tt <= 4 else xB2


check("基本1(1) 表 xA(0,2,…,10) = 0,4,8,12,16,20", [xA.subs(t, k) for k in range(0, 11, 2)] == [0, 4, 8, 12, 16, 20])
check("基本1(1) 表 xB(0,2,…,10) = 0,12,16,16,16,16", [xB(k) for k in range(0, 11, 2)] == [0, 12, 16, 16, 16, 16])
check("基本1(1) t = 4 で xB と vB がつながる（16 m、0 m/s）", xB1.subs(t, 4) == 16 and sp.diff(xB1, t).subs(t, 4) == 0)
check("基本1(1) ブレーキの加速度 −2 m/s²、t = 0 の速度 8 m/s", sp.diff(xB1, t, 2) == -2 and sp.diff(xB1, t).subs(t, 0) == 8)
sol = sp.solve(sp.Eq(xB1, xA), t)
check("基本1(2) 8t − t² = 2t の解は 0 と 6（0 < t <= 4 には出会わない）", sorted(sol) == [0, 6] and all(not (0 < r <= 4) for r in sol))
check("基本1(2) 止まったあと 16 = 2t → t = 8 s、x = 16 m", sp.solve(sp.Eq(xB2, xA), t) == [8] and xA.subs(t, 8) == 16)
check("基本1 誤り 6 s のとき式の上の xB = 12 m（実際の B は 16 m）", xB1.subs(t, 6) == 12 and xB(6) == 16)
d1 = sp.expand(xB1 - xA)
check("基本1(3) 差 L = 6t − t²、L' = vB − vA", eq(d1, 6 * t - t**2) and eq(sp.diff(d1, t), sp.diff(xB1, t) - sp.diff(xA, t)))
check("基本1(3) いちばん離れるのは t = 3 s、9 m", sp.solve(sp.diff(d1, t), t) == [3] and d1.subs(t, 3) == 9)
check("基本1(3) t = 3 で vB = vA = 2 m/s", sp.diff(xB1, t).subs(t, 3) == 2 and sp.diff(xA, t) == 2)
check("基本1(3) 4 <= t <= 8 の差 16 − 2t は 8 m から 0 へ減る", (xB2 - xA).subs(t, 4) == 8 and (xB2 - xA).subs(t, 8) == 0)
ts = np.linspace(0, 8, 80001)
dnum = np.array([float(xB(sp.Float(tt))) - 2 * tt for tt in ts[::200]])
check("基本1(3) 数値：0〜8 s の差の最大は 9 m（t = 3 s）", abs(dnum.max() - 9) < 1e-6 and abs(ts[::200][dnum.argmax()] - 3) < 1e-9)
check("基本1 確かめ t = 2.9、3.1 s の差 8.99 m < 9 m", close(d1.subs(t, sp.Rational(29, 10)), 8.99) and close(d1.subs(t, sp.Rational(31, 10)), 8.99))
uu = sp.symbols("u", positive=True)
dg = (8 - uu) * t - t**2
check("基本1 確かめ（極限）A の速さ u なら最大は t = (8 − u)/2、(8 − u)²/4。u → 0 で 4 s・16 m", eq(sp.solve(sp.diff(dg, t), t)[0], (8 - uu) / 2) and eq(dg.subs(t, (8 - uu) / 2), (8 - uu) ** 2 / 4) and (8 - 0) ** 2 / 4 == 16)

# ── 基本2　2通りの道で微分する ─────────────────────────────
tp = sp.symbols("tp", real=True)
f2 = tp**2 / sp.sqrt(1 + tp**2)
target = tp * (tp**2 + 2) / (1 + tp**2) ** sp.Rational(3, 2)
check("基本2 f' = t(t² + 2)/(1 + t²)^(3/2)", eq(sp.diff(f2, tp), target))
quot = (2 * tp * sp.sqrt(1 + tp**2) - tp**2 * tp / sp.sqrt(1 + tp**2)) / (1 + tp**2)
check("基本2(1) 商の微分の形 (2t√(1+t²) − t²·t/√(1+t²))/(1+t²)", eq(quot, target))
check("基本2(1) 分子分母に √(1+t²)：分子 2t(1+t²) − t³ = t³ + 2t", eq(2 * tp * (1 + tp**2) - tp**3, tp**3 + 2 * tp))
prod = 2 * tp * (1 + tp**2) ** sp.Rational(-1, 2) + tp**2 * sp.Rational(-1, 2) * (1 + tp**2) ** sp.Rational(-3, 2) * 2 * tp
check("基本2(2) 積の微分の形 2t(1+t²)^(−1/2) − t³(1+t²)^(−3/2)", eq(prod, target) and eq(prod, 2 * tp * (1 + tp**2) ** sp.Rational(-1, 2) - tp**3 * (1 + tp**2) ** sp.Rational(-3, 2)))
uP = sp.symbols("uP", positive=True)
check("基本2 (u^(−1/2))' = −(1/2)u^(−3/2)（1/√u の商の微分と同じ）", eq(sp.diff(uP ** sp.Rational(-1, 2), uP), -sp.Rational(1, 2) * uP ** sp.Rational(-3, 2)) and eq(-(1 / (2 * sp.sqrt(uP))) / uP, -sp.Rational(1, 2) * uP ** sp.Rational(-3, 2)))
check("基本2 確かめ f'(1) = 3/(2√2) = 3√2/4 ≈ 1.06", eq(target.subs(tp, 1), 3 * sp.sqrt(2) / 4) and shown(target.subs(tp, 1), "1.06"))
ff = sp.lambdify(tp, f2)
hh = 1e-5
check("基本2 確かめ 差分商 (f(1+h) − f(1−h))/(2h) ≈ 1.0607", abs((ff(1 + hh) - ff(1 - hh)) / (2 * hh) - 1.0606601717798212) < 1e-8)
check("基本2 確かめ（極限）t → ∞ で f' → 1、t → 0 で f'/(2t) → 1", sp.limit(target, tp, sp.oo) == 1 and sp.limit(target / (2 * tp), tp, 0) == 1)

# ── 基本3　1 m ごとに同じだけ速くなる台車 ───────────────────
xp = sp.symbols("xp", nonnegative=True)
V3 = 2 + xp / 2
a3 = sp.expand(V3 * sp.diff(V3, xp))
check("基本3(1) a = V dV/dx = 1 + x/4", eq(a3, 1 + xp / 4))
check("基本3(1) a(0) = 1、a(4) = 2 m/s²", a3.subs(xp, 0) == 1 and a3.subs(xp, 4) == 2)
check("基本3(1) a = V/2（速度に比例）", eq(a3, V3 / 2))
au = sp.Rational(4**2 - 2**2, 2 * 4)
check("基本3(2) 一定の加速度の台車 a = (4² − 2²)/(2·4) = 1.5 m/s²", au == sp.Rational(3, 2))
check("基本3(2) x = 2 で一定の加速度の台車は √10 m/s、もう一方は 3 m/s、√10 > 3", sp.sqrt(2**2 + 2 * au * 2) == sp.sqrt(10) and V3.subs(xp, 2) == 3 and 10 > 9)
check("基本3(2) √10 ≈ 3.16", shown(sp.sqrt(10), "3.16"))
# 数値：dx/dt = V(x) を細かい刻み（RK4）で追い、加速度（速度の時間変化）を確かめる
def rk4_path(Vfun, x0, tend, dt):
    xs, tt, xx = [x0], 0.0, x0
    while tt < tend - 1e-12:
        k1 = Vfun(xx); k2 = Vfun(xx + dt * k1 / 2); k3 = Vfun(xx + dt * k2 / 2); k4 = Vfun(xx + dt * k3)
        xx += dt * (k1 + 2 * k2 + 2 * k3 + k4) / 6
        tt += dt
        xs.append(xx)
    return np.array(xs)


dt = 1e-4
path = rk4_path(lambda q: 2 + q / 2, 0.0, 1.5, dt)
vel = np.gradient(path, dt)
acc = np.gradient(vel, dt)
i4 = np.argmin(abs(path - 4.0))
check("基本3 数値：x = 4 m を通るとき速さ 4 m/s、加速度 2 m/s²", abs(vel[i4] - 4) < 1e-3 and abs(acc[i4] - 2) < 1e-3)
check("基本3 数値：出発直後の加速度 1 m/s²", abs(acc[5] - 1) < 2e-3)
check("基本3 数値：区間を通る時間 2 ln 2 ≈ 1.39 s、一定の加速度なら 4/3 s", abs(i4 * dt - 2 * math.log(2)) < 2e-4 and sp.Rational(4 - 2, 1) / au == sp.Rational(4, 3))
check("基本3 確かめ 単位 (m/s)·(1/s) = m/s²、極限 0.5 → 0 で a → 0", eq((sp.Symbol("v0") + sp.Symbol("c") * xp) * sp.Symbol("c"), sp.Symbol("c") * (sp.Symbol("v0") + sp.Symbol("c") * xp)) and (sp.Symbol("v0") * 0) == 0)

# ── 基本4　速度計の記録から、走った距離をはさみうちにする ─────
T4 = [0, 2, 4, 6, 8, 10]
V4 = [0, 6, 10, 13, 15, 16]
check("基本4 記録は減らない（速さが増えるか変わらない）", all(V4[i] <= V4[i + 1] for i in range(5)))
lower = sum(2 * V4[i] for i in range(5))
upper = sum(2 * V4[i + 1] for i in range(5))
check("基本4(1) 0〜2 s は 0 m 以上 12 m 以下", 2 * V4[0] == 0 and 2 * V4[1] == 12)
check("基本4(2) 左端の和 88 m、右端の和 120 m", lower == 88 and upper == 120)
check("基本4(2) まん中 104 m、ずれ 16 m 以下", (lower + upper) / 2 == 104 and (upper - lower) / 2 == 16)
check("基本4 幅 = 2 × (16 − 0) = 32 m（途中が打ち消し合う）", upper - lower == 2 * (V4[-1] - V4[0]) == 32)
# 記録に合う、減らない速度の例を3つ作り、本当の距離が 88〜120 m に入ることを確かめる
from scipy.integrate import quad  # noqa: E402
from scipy.interpolate import PchipInterpolator  # noqa: E402

pchip = PchipInterpolator(T4, V4)
Dp = quad(lambda q: float(pchip(q)), 0, 10, limit=200)[0]
Dlin = quad(lambda q: float(np.interp(q, T4, V4)), 0, 10, points=T4[1:-1])[0]
Dstep_lo = quad(lambda q: float(V4[min(int(q // 2), 4)]), 0, 10, points=T4[1:-1])[0]
check("基本4 例：折れ線でつなぐと 104 m（台形の和）", abs(Dlin - 104) < 1e-9)
check("基本4 例：なめらかな単調な曲線（PCHIP）でも 88〜120 m に入る（%.1f m）" % Dp, 88 <= Dp <= 120 and all(np.diff(pchip(np.linspace(0, 10, 1001))) >= -1e-12))
check("基本4 例：記録の直後まで前の速さのままなら、ちょうど下の値 88 m", abs(Dstep_lo - 88) < 1e-9)
check("基本4(3) 200 m に届く時刻は 15 s 以上 17 s 以下", 10 + sp.Rational(200 - 120, 16) == 15 and 10 + sp.Rational(200 - 88, 16) == 17)
check("基本4(3) 折れ線の例なら 10 + 96/16 = 16 s（はさんだ範囲に入る）", 10 + sp.Rational(200 - 104, 16) == 16)

# ── 基本5　部分積分で解き、置換積分で確かめる ─────────────────
I5 = sp.integrate(t**3 * sp.sqrt(1 + t**2), (t, 0, 1))
check("基本5 ∫0^1 t³√(1+t²) dt = 2(√2 + 1)/15", eq(I5, 2 * (sp.sqrt(2) + 1) / 15))
F5 = (1 + t**2) ** sp.Rational(3, 2) / 3
check("基本5(1) F = (1+t²)^(3/2)/3 は t√(1+t²) の原始関数", eq(sp.diff(F5, t), t * sp.sqrt(1 + t**2)))
check("基本5(1) ∫ t√(1+t²) dt を u = 1+t² で：(1/2)·(2/3)u^(3/2)", eq(sp.integrate(sp.sqrt(u) / 2, u), u ** sp.Rational(3, 2) / 3))
bd = (F5 * t**2).subs(t, 1) - (F5 * t**2).subs(t, 0)
check("基本5(1) 境界の項 [F t²]0^1 = 2√2/3", eq(bd, 2 * sp.sqrt(2) / 3))
rest = sp.integrate(F5 * 2 * t, (t, 0, 1))
check("基本5(1) 残りの積分 ∫ F·2t dt = (1/3)∫1^2 u^(3/2) du = (2/15)(4√2 − 1)", eq(rest, sp.Rational(2, 15) * (4 * sp.sqrt(2) - 1)) and eq(sp.integrate(u ** sp.Rational(3, 2), (u, 1, 2)) / 3, rest))
check("基本5(1) 2√2/3 − (2/15)(4√2 − 1) = (2√2 + 2)/15", eq(2 * sp.sqrt(2) / 3 - sp.Rational(2, 15) * (4 * sp.sqrt(2) - 1), (2 * sp.sqrt(2) + 2) / 15))
sub = sp.integrate((u - 1) * sp.sqrt(u) / 2, (u, 1, 2))
check("基本5(2) 置換 (1/2)∫1^2 (u − 1)√u du = 2(√2 + 1)/15", eq(sub, 2 * (sp.sqrt(2) + 1) / 15))
check("基本5(2) 途中 (1/2)[(2/5)u^(5/2) − (2/3)u^(3/2)]1^2、2^(5/2) = 4√2、2^(3/2) = 2√2", eq(sp.Rational(1, 2) * ((sp.Rational(2, 5) * 4 * sp.sqrt(2) - sp.Rational(2, 3) * 2 * sp.sqrt(2)) - (sp.Rational(2, 5) - sp.Rational(2, 3))), sub) and eq(2 ** sp.Rational(5, 2), 4 * sp.sqrt(2)))
check("基本5 確かめ 値 ≈ 0.322", shown(I5, "0.322"))
check("基本5 確かめ 1/4 <= I <= √2/4（√(1+t²) を 1 と √2 ではさむ）", sp.Rational(1, 4) <= I5 <= sp.sqrt(2) / 4)
check("基本5 確かめ 数値積分と一致", abs(quad(lambda q: q**3 * math.sqrt(1 + q * q), 0, 1)[0] - float(I5)) < 1e-12)
check("基本5 誤りの例 F' = t³ にとると、残りは ∫ t⁵/(4√(1+t²)) dt（もとより重い）", eq((t**4 / 4) * sp.diff(sp.sqrt(1 + t**2), t), t**5 / (4 * sp.sqrt(1 + t**2))))

# ── 基本6　力の組を見分ける：加速するエレベーターの中の人 ─────
m, M, g, a = sp.symbols("m M g a", positive=True)
N1, N2 = sp.symbols("N1 N2")
solN = sp.solve([sp.Eq(m * a, N1 - m * g), sp.Eq(M * a, N2 - N1 - M * g)], [N1, N2])
check("基本6(3) 人の運動方程式から N1 = m(g + a)", eq(solN[N1], m * (g + a)))
check("基本6(3) 体重計の運動方程式から N2 = (m + M)(g + a)", eq(solN[N2], (m + M) * (g + a)))
check("基本6(3) 人と体重計をひとまとまりで見ても N2 = (m + M)(g + a)", eq(sp.solve(sp.Eq((m + M) * a, N2 - (m + M) * g), N2)[0], (m + M) * (g + a)))
check("基本6(3) a = 0.98、g = 9.8 で表示は止まっているときの 1.1 倍", sp.nsimplify(sp.Rational(98, 10) + sp.Rational(98, 100)) / sp.Rational(98, 10) == sp.Rational(11, 10))
check("基本6 確かめ（極限）a → 0 で N1 → mg、自由落下 a = −g で N1 → 0", eq(solN[N1].subs(a, 0), m * g) and eq(m * (g + (-g)), 0))
check("基本6 確かめ（数値）m = 50、M = 2、a = 0.98 で N1 = 539 N、N2 = 560.56 N", close(50 * (9.8 + 0.98), 539) and close(52 * (9.8 + 0.98), 560.56))

# ── 基本7　ロープでたぐり寄せる2台の台車 ─────────────────────
mA, mB, L7 = 60, 20, 8
check("基本7(3) 出会う位置 x = mB L/(mA + mB) = 2 m", sp.Rational(mB * L7, mA + mB) == 2)
check("基本7(3) A は 2 m、B は 6 m 動く（60·2 = 20·6）", 2 - 0 == 2 and 8 - 2 == 6 and 60 * 2 == 20 * 6)
check("基本7(2) 60 xA + 20 xB = 160 m·kg（はじめ）", 60 * 0 + 20 * 8 == 160)
Tf = sp.Function("T")
vA = sp.integrate(Tf(s) / 60, (s, 0, t))
vB = -sp.integrate(Tf(s) / 20, (s, 0, t))
check("基本7(2) 60 vA + 20 vB = 0（T(t) の形によらない）", sp.simplify(60 * vA + 20 * vB) == 0)


def meet_point(Tfun, dt=2e-4):
    xa, xb, va, vb, tt = 0.0, 8.0, 0.0, 0.0, 0.0
    while xb - xa > 0:
        T = Tfun(tt)
        va += T / 60 * dt
        vb -= T / 20 * dt
        xa += va * dt
        xb += vb * dt
        tt += dt
    return (xa + xb) / 2, tt


pts = [meet_point(fn) for fn in (lambda q: 40.0, lambda q: 30 * (1 + math.sin(3 * q)) + 5, lambda q: 80.0 if q < 0.5 else 2.0)]
check("基本7 数値：引き方を3通り変えても出会う位置は 2 m（%s）" % ", ".join("%.3f" % p[0] for p in pts), all(abs(p[0] - 2) < 2e-3 for p in pts))
check("基本7 数値：出会う時刻は引き方で変わる（%s s）" % ", ".join("%.2f" % p[1] for p in pts), max(p[1] for p in pts) - min(p[1] for p in pts) > 0.3)
check("基本7 確かめ（極限）mB → 0 なら出会う位置 → 0（A は動かない）、mA → ∞ でも同じ", sp.limit(sp.Symbol("b") * 8 / (60 + sp.Symbol("b")), sp.Symbol("b"), 0) == 0 and sp.limit(20 * 8 / (sp.Symbol("A") + 20), sp.Symbol("A"), sp.oo) == 0)
check("基本7 確かめ 同じ質量なら まん中 4 m", sp.Rational(20 * 8, 40) == 4)
check("基本7 T = 40 N 一定なら aA = 2/3、aB = −2 m/s²、出会う時刻 √6 s（数値 %.3f）" % pts[0][1], abs(pts[0][1] - math.sqrt(6)) < 2e-3 and sp.Rational(40, 60) * 6 / 2 == 2)

# ── 基本8　あとから投げて追いつく ───────────────────────────
G = sp.Rational(98, 10)
v0 = sp.Rational(294, 10)
xP = v0 * t - G * t**2 / 2
xQ = v0 * (t - 2) - G * (t - 2) ** 2 / 2
check("基本8(1) xP = 29.4t − 4.9t²、xQ = 29.4(t−2) − 4.9(t−2)²", eq(xP, sp.Rational(294, 10) * t - sp.Rational(49, 10) * t**2))
check("基本8(1) xP − xQ = 78.4 − 19.6t（1次式）", eq(xP - xQ, sp.Rational(784, 10) - sp.Rational(196, 10) * t))
check("基本8(1) 差の2階微分は0（加速度が同じ）", sp.diff(xP - xQ, t, 2) == 0)
check("基本8(2) 出会うのは t = 4 s、高さ 39.2 m", sp.solve(sp.Eq(xP, xQ), t) == [4] and xP.subs(t, 4) == sp.Rational(392, 10) and xQ.subs(t, 4) == sp.Rational(392, 10))
check("基本8(2) t = 4 で vP = −9.8（下り）、vQ = +9.8（上り）", sp.diff(xP, t).subs(t, 4) == -G and sp.diff(xQ, t).subs(t, 4) == G)
check("基本8 P が地面に戻るのは t = 6 s、Q は t = 8 s", sp.solve(sp.Eq(xP, 0), t) == [0, 6] and sp.solve(sp.Eq(xQ, 0), t) == [2, 8])
tau = sp.symbols("tau", positive=True)
xQg = v0 * (t - tau) - G * (t - tau) ** 2 / 2
tm = sp.solve(sp.Eq(xP, xQg), t)
check("基本8(3) 間隔 τ なら出会う時刻 3 + τ/2", len(tm) == 1 and eq(tm[0], 3 + tau / 2))
hm = sp.expand(xP.subs(t, 3 + tau / 2))
check("基本8(3) 出会う高さ 44.1 − 1.225τ² = 4.9(9 − τ²/4)", eq(hm, sp.Rational(441, 10) - sp.Rational(1225, 1000) * tau**2) and eq(hm, sp.Rational(49, 10) * (9 - tau**2 / 4)))
check("基本8(3) 高さが正 ⇔ τ < 6 s（P が空中にあるうちに Q を投げる）", sp.solve(sp.Eq(hm, 0), tau) == [6] and hm.subs(tau, 5) > 0 and hm.subs(tau, 7) < 0)
check("基本8(3) τ < 6 なら 3 + τ/2 は P と Q がどちらも空中にある時刻", all(tt0 < 3 + tt0 / 2 < 6 for tt0 in (0.5, 2, 5.9)))
check("基本8 確かめ（極限）τ → 0 で 3 s・44.1 m（いちばん高いところ）、τ = 2 で 39.2 m", tm[0].subs(tau, 0) == 3 and hm.subs(tau, 0) == sp.Rational(441, 10) and hm.subs(tau, 2) == sp.Rational(392, 10))
check("基本8 確かめ v0²/(2g) = 44.1 m", v0**2 / (2 * G) == sp.Rational(441, 10))

# ── 基本9　硬くなるばねの仕事 ───────────────────────────────
k9, b9, A9, m9 = 100, 5000, sp.Rational(2, 10), 1
F9 = -k9 * s - b9 * s**3
W9 = sp.integrate(F9, (s, A9, x))
check("基本9(1) W(x) = 50(0.04 − x²) + 1250(0.0016 − x⁴) = 4 − 50x² − 1250x⁴", eq(W9, 4 - 50 * x**2 - 1250 * x**4) and eq(W9, 50 * (sp.Rational(4, 100) - x**2) + 1250 * (sp.Rational(16, 10000) - x**4)))
kk, bb, AA = sp.symbols("k beta A", positive=True)
check("基本9(1) 一般に W = (k/2)(A² − x²) + (β/4)(A⁴ − x⁴)", eq(sp.integrate(-kk * s - bb * s**3, (s, AA, x)), kk / 2 * (AA**2 - x**2) + bb / 4 * (AA**4 - x**4)))
check("基本9(2) W(0) = 4 J（ふつうのばねの分 2 J ＋ x³ の分 2 J）", W9.subs(x, 0) == 4 and sp.Rational(k9, 2) * A9**2 == 2 and sp.Rational(b9, 4) * A9**4 == 2)
check("基本9(2) いちばん大きな速さ 2√2 m/s（ふつうのばねは 2 m/s、√2 倍）", sp.sqrt(2 * W9.subs(x, 0) / m9) == 2 * sp.sqrt(2) and sp.sqrt(sp.Integer(2 * 2) / m9) == 2)
check("基本9(2) W は x = 0 でいちばん大きい（W' = F = 0 は x = 0 だけ）", sp.solve(sp.diff(W9, x), x) == [0] or set(sp.solve(sp.diff(W9, x), x)) == {0})
y9 = sp.symbols("y")
check("基本9(3) W = 0 ⇔ 1250y² + 50y − 4 = 0（y = x²）の解 y = 0.04、−0.08", set(sp.solve(1250 * y9**2 + 50 * y9 - 4, y9)) == {sp.Rational(4, 100), sp.Rational(-8, 100)})
check("基本9(3) 折り返し点 x = −0.2 m（W(−0.2) = 0）", W9.subs(x, -A9) == 0)
check("基本9(3) F は奇関数 F(−x) = −F(x)", eq(F9.subs(s, -s), -F9))
check("基本9 x = 0.2 m で F = −60 N（ふつうのばねは −20 N）", F9.subs(s, A9) == -60 and -k9 * A9 == -20)
# 数値：運動方程式を細かい刻みで追う
xx9, vv9, dt9, vmax9, xmin9 = 0.2, 0.0, 1e-5, 0.0, 0.2
for _ in range(40000):
    acc9 = (-k9 * xx9 - b9 * xx9**3) / m9
    vv9 += acc9 * dt9 / 2
    xx9 += vv9 * dt9
    acc9 = (-k9 * xx9 - b9 * xx9**3) / m9
    vv9 += acc9 * dt9 / 2
    vmax9 = max(vmax9, abs(vv9))
    xmin9 = min(xmin9, xx9)
check("基本9 数値：いちばん大きな速さ %.4f m/s ≈ 2√2、折り返し %.4f m ≈ −0.2" % (vmax9, xmin9), abs(vmax9 - 2 * math.sqrt(2)) < 1e-4 and abs(xmin9 + 0.2) < 1e-4)
check("基本9 確かめ（極限）β → 0 で A√(k/m) = 2 m/s に戻る", sp.sqrt(sp.Rational(k9, m9)) * A9 == 2)
check("基本9 もう一歩 ふつうのばねで同じ 4 J なら A = 0.2√2 ≈ 0.28 m", sp.sqrt(2 * 4 / sp.Integer(k9)) == A9 * sp.sqrt(2) and close(A9 * sp.sqrt(2), 0.2828, 1e-3))

# ── 基本10　エネルギー図だけで運動を語る ─────────────────────
# 図の曲線：区間ごとの5次式（5次のエルミート補間。節点で値・傾き・2階微分がつながる）。図（kihon10.typ・kihon10-ans.typ）と同じ節点
K10 = [(0.4, 7.4, -9.28, 5.65), (0.5, 6.5, -8.72, 5.74), (1, 3, -5, 8.55), (2, 1, 0, 4.37), (3, 3, 2.43, -2.89), (4, 4, 0, -1.71), (5, 3, -1.64, 0.05), (6, 2, 0, 2.03), (7, 3, 2.43, 4.72), (7.5, 5, 5.92, 8.65), (7.75, 6.75, 8.08, 8.5), (7.85, 7.6, 8.92, 8.47)]


def U10(q, der=0):
    for (x0, y0, m0, a0), (x1, y1, m1, a1) in zip(K10, K10[1:]):
        if x0 <= q <= x1:
            hh0 = x1 - x0
            r = (q - x0) / hh0
            if der == 0:
                H, p = [1 - 10 * r**3 + 15 * r**4 - 6 * r**5, r - 6 * r**3 + 8 * r**4 - 3 * r**5, (r**2 - 3 * r**3 + 3 * r**4 - r**5) / 2, (r**3 - 2 * r**4 + r**5) / 2, -4 * r**3 + 7 * r**4 - 3 * r**5, 10 * r**3 - 15 * r**4 + 6 * r**5], 1
            elif der == 1:
                H, p = [-30 * r**2 + 60 * r**3 - 30 * r**4, 1 - 18 * r**2 + 32 * r**3 - 15 * r**4, (2 * r - 9 * r**2 + 12 * r**3 - 5 * r**4) / 2, (3 * r**2 - 8 * r**3 + 5 * r**4) / 2, -12 * r**2 + 28 * r**3 - 15 * r**4, 30 * r**2 - 60 * r**3 + 30 * r**4], hh0
            else:
                H, p = [-60 * r + 180 * r**2 - 120 * r**3, -36 * r + 96 * r**2 - 60 * r**3, (2 - 18 * r + 36 * r**2 - 20 * r**3) / 2, (6 * r - 24 * r**2 + 20 * r**3) / 2, -24 * r + 84 * r**2 - 60 * r**3, 60 * r - 180 * r**2 + 120 * r**3], hh0**2
            return (H[0] * y0 + H[1] * hh0 * m0 + H[2] * hh0**2 * a0 + H[3] * hh0**2 * a1 + H[4] * hh0 * m1 + H[5] * y1) / p
    raise ValueError(q)


xs10 = np.linspace(0.4, 7.85, 74501)
U = np.array([U10(q) for q in xs10])
dU = np.array([U10(q, 1) for q in xs10])
d2U = np.array([U10(q, 2) for q in xs10])
check("基本10 図：節点で値・傾き・2階微分がつながる（力のグラフもなめらか）", all(abs(U10(x1 - 1e-12, k) - U10(x1 + 1e-12, k)) < 1e-6 for (x1, *_r) in K10[1:-1] for k in (0, 1, 2)))
check("基本10 図：各区間で単調（谷・山は節点だけ）", all((np.diff(U[(xs10 >= a0) & (xs10 <= a1)]) * np.sign(y1 - y0) >= -1e-12).all() for (a0, y0, *_r), (a1, y1, *_q) in zip(K10, K10[1:])))
infl = xs10[np.where(np.diff(np.sign(d2U)) != 0)[0]]
check("基本10 図：曲がり方が変わるのは 2 か所だけ（x ≈ 2.74、4.99 m。谷は下に凸、山は上に凸）", len(infl) == 2 and abs(infl[0] - 2.74) < 0.01 and abs(infl[1] - 4.99) < 0.01)
check("基本10 図：谷の底 (2 m, 1 J)・(6 m, 2 J)、山の頂上 (4 m, 4 J)", U10(2) == 1 and U10(6) == 2 and U10(4) == 4 and U10(2, 1) == 0 and U10(4, 1) == 0 and U10(6, 1) == 0)
check("基本10 図：U = 3 J は x = 1, 3, 5, 7 m、U = 5 J は右で x = 7.5 m", all(abs(U10(q) - 3) < 1e-12 for q in (1, 3, 5, 7)) and abs(U10(7.5) - 5) < 1e-12)
from scipy.optimize import brentq  # noqa: E402
xl5 = brentq(lambda q: U10(q) - 5, 0.5, 1)
check("基本10(3) U = 5 J は左で x ≈ 0.7 m（%.3f m。図の点も 0.684）" % xl5, abs(xl5 - 0.684) < 0.001)
inL = (xs10 > 1 + 1e-6) & (xs10 < 3 - 1e-6)
inR = (xs10 > 5 + 1e-6) & (xs10 < 7 - 1e-6)
mid = (xs10 > 3 + 1e-6) & (xs10 < 5 - 1e-6)
check("基本10(1) E = 3 J：1 < x < 3 と 5 < x < 7 で U < 3、3 < x < 5 で U > 3", (U[inL] < 3).all() and (U[inR] < 3).all() and (U[mid] > 3).all())
check("基本10(1) E = 3 J：x < 1、x > 7 では U > 3（左の谷は 1〜3 m に閉じこめられる）", (U[xs10 < 1 - 1e-9] > 3).all() and (U[xs10 > 7 + 1e-9] > 3).all())
check("基本10(1) いちばん速いのは x = 2 m、K = 2 J、m = 1 kg で 2 m/s", math.isclose(math.sqrt(2 * (3 - U10(2)) / 1), 2.0))
iL = (xs10 >= 1) & (xs10 <= 3)
imax = np.argmax(abs(dU[iL]))
check("基本10(2) 1〜3 m で力の大きさがいちばん大きいのは x = 1 m（F ≈ +5 N）", abs(xs10[iL][imax] - 1) < 1e-3 and abs(-dU[iL][imax] - 5) < 1e-2 and abs(-U10(1, 1) - 5) < 1e-12)
check("基本10(2) 2〜3 m の坂はゆるやか（傾きは 2.9 J/m 以下、右の折り返し点で F = −2.43 N）", dU[(xs10 >= 2) & (xs10 <= 3)].max() < 2.9 and abs(U10(3, 1) - 2.43) < 1e-12)
check("基本10(2) F = −dU/dx の符号：(0.4, 2) で正、(2, 4) で負、(4, 6) で正、(6, 7.85) で負", (-dU[(xs10 < 2 - 1e-6)] > 0).all() and (-dU[(xs10 > 2 + 1e-6) & (xs10 < 4 - 1e-6)] < 0).all() and (-dU[(xs10 > 4 + 1e-6) & (xs10 < 6 - 1e-6)] > 0).all() and (-dU[(xs10 > 6 + 1e-6)] < 0).all())
check("基本10(2) F の図の値：x = 0.5 で +8.72 N、x = 7.5 で −5.92 N、3〜5 m の山の両側は 2.5 N 以下", abs(-U10(0.5, 1) - 8.72) < 1e-12 and abs(-U10(7.5, 1) + 5.92) < 1e-12 and abs(dU[(xs10 >= 3) & (xs10 <= 5)]).max() <= 2.5)
check("基本10(3) E = 5 J：0.68 m < x < 7.5 m で U < 5（山 4 J をこえて行き来する）", (U[(xs10 > xl5 + 1e-6) & (xs10 < 7.5 - 1e-6)] < 5).all())
check("基本10(3) E = 5 J：x = 4 m の速さ √2 ≈ 1.4 m/s", math.isclose(math.sqrt(2 * (5 - U10(4))), math.sqrt(2)))
check("基本10 確かめ 単位 √(2 J / 1 kg) = 2 m/s（J = kg·m²/s²）", math.isclose(math.sqrt(2 * 2 / 1), 2))
# 数値：E = 3 J で x = 2 から正の向きに動き出した物体を、細かい刻みで追う（折り返し点 1 m と 3 m）
xx10, vv10, dt10, lo10, hi10 = 2.0, 2.0, 1e-4, 2.0, 2.0
for _ in range(120000):
    vv10 += -U10(xx10, 1) * dt10 / 2
    xx10 += vv10 * dt10
    vv10 += -U10(xx10, 1) * dt10 / 2
    lo10, hi10 = min(lo10, xx10), max(hi10, xx10)
check("基本10 数値：動ける範囲 %.3f〜%.3f m ≈ 1〜3 m" % (lo10, hi10), abs(lo10 - 1) < 2e-3 and abs(hi10 - 3) < 2e-3)


# ── 解説の「もう一歩」などに書いた数値 ─────────────────────────
xB_slow = 8 * t - t**2 / 2
check("基本1 もう一歩 x_B = 8t − t²/2：t = 8 s に 32 m で止まる、式だけなら t = 12、実際は 16 s、いちばん離れるのは 6 s・18 m", sp.diff(xB_slow, t).subs(t, 8) == 0 and xB_slow.subs(t, 8) == 32 and sorted(sp.solve(sp.Eq(xB_slow, 2 * t), t)) == [0, 12] and sp.solve(sp.Eq(32, 2 * t), t) == [16] and sp.solve(sp.diff(xB_slow - 2 * t, t), t) == [6] and (xB_slow - 2 * t).subs(t, 6) == 18)
check("基本1 確かめ（単位）6²/(2·2) = 9 m", sp.Rational(6**2, 2 * 2) == 9)
check("基本2 もう一歩 f = √(1+t²) − (1+t²)^(−1/2) と書け、微分も同じ形", eq(sp.sqrt(1 + tp**2) - (1 + tp**2) ** sp.Rational(-1, 2), f2) and eq(tp / sp.sqrt(1 + tp**2) + tp * (1 + tp**2) ** sp.Rational(-3, 2), target))
check("基本2 確かめ t = 1：2/√2 − 1/(2√2) = 3/(2√2)", eq(2 / sp.sqrt(2) - 1 / (2 * sp.sqrt(2)), 3 / (2 * sp.sqrt(2))))
check("基本3 確かめ（数値）0.05 × 2.025/0.1 = 1.0125 ≈ 1.01", sp.Rational(5, 100) * sp.Rational(2025, 1000) / sp.Rational(1, 10) == sp.Rational(10125, 10000) and shown(sp.Rational(10125, 10000), "1.01") and shown(sp.Rational(5, 100) / (2 * sp.log(sp.Rational(2050, 2000))), "1.01"))
check("基本3(3) 一定の加速度の台車の 1 m あたりの増え方 1.5/2 = 0.75、1.5/4 = 0.375", au / 2 == sp.Rational(3, 4) and au / 4 == sp.Rational(3, 8))
check("基本5 もう一歩 ∫0^1 t⁵√(1+t²) dt = 2(11√2 − 4)/105", eq(sp.integrate(t**5 * sp.sqrt(1 + t**2), (t, 0, 1)), 2 * (11 * sp.sqrt(2) - 4) / 105))
check("基本5 確かめ √2/4 ≈ 0.354、√2 + 1 ≈ 2.414", shown(sp.sqrt(2) / 4, "0.354") and shown(sp.sqrt(2) + 1, "2.414"))
check("基本6 確かめ (9.8 + 0.98)/9.8 = 10.78/9.8 = 1.1", sp.Rational(1078, 100) / sp.Rational(98, 10) == sp.Rational(11, 10))
check("基本8 もう一歩 t = 2 で P は 39.2 m・9.8 m/s、39.2/(29.4 − 9.8) = 2 s", xP.subs(t, 2) == sp.Rational(392, 10) and sp.diff(xP, t).subs(t, 2) == sp.Rational(98, 10) and sp.Rational(392, 10) / (v0 - sp.Rational(98, 10)) == 2)
check("基本8 確かめ（単位）v0²/(2g) − gτ²/8 が 44.1 − 1.225τ² に等しい", eq(v0**2 / (2 * G) - G * tau**2 / 8, hm))
check("基本9(2) v² = 8 − 100x² − 2500x⁴", eq(2 * W9 / m9, 8 - 100 * x**2 - 2500 * x**4))
check("基本9(3) 判別式 50² + 4·1250·4 = 150²", 50**2 + 4 * 1250 * 4 == 150**2)
check("基本9 図：F(±0.2) = ∓60 N、0.2〜0 の面積 4 J", F9.subs(s, sp.Rational(-2, 10)) == 60 and sp.integrate(-F9, (s, 0, A9)) == 4)

# ── 「よくある誤り」の誤りの側の数値、「〜に近づく」「〜で気づける」 ───────────
# 誤った計算をその場で実際に行い、書いた値になることと、正しい値と区別がつくことの両方を確かめる
check("基本1 誤り 8t − t² を t = 6 で使うと、16 m で止まったはずの B が 12 m まで戻る（速度も負）", xB1.subs(t, 4) == 16 and xB1.subs(t, 6) == 12 and sp.diff(xB1, t).subs(t, 6) < 0)
wrong2a = 2 * tp * (1 + tp**2) ** sp.Rational(-1, 2) + tp**2 * sp.Rational(-1, 2) * (1 + tp**2) ** sp.Rational(-3, 2)
wrong2b = (2 * tp * sp.sqrt(1 + tp**2) - tp**2 / (2 * sp.sqrt(1 + tp**2))) / (1 + tp**2)
check("基本2 誤り1 中の導関数 2t をかけ忘れると、t → ∞ で 1 ではなく 2 に近づく（積の道 %s、商の道 %s。t = 1000 で %.4f）" % (sp.limit(wrong2a, tp, sp.oo), sp.limit(wrong2b, tp, sp.oo), float(wrong2a.subs(tp, 1000))), sp.limit(wrong2a, tp, sp.oo) == 2 and sp.limit(wrong2b, tp, sp.oo) == 2 and sp.limit(target, tp, sp.oo) == 1)
wrong2c = (tp**3 + 2 * tp) / (1 + tp**2) ** 2
check("基本2 誤り2 分母を (1+t²)² にすると t = 1 で 3/4（正しい値は 1.06…）", wrong2c.subs(tp, 1) == sp.Rational(3, 4) and target.subs(tp, 1) > 1)
check("基本2 確かめ（極限）t → ∞ で f/t → 1、(1 + 2/t²)/(1/t² + 1)^(3/2) は f' と同じで 1 に近づく", sp.limit(f2 / tp, tp, sp.oo) == 1 and eq(((1 + 2 / uP**2) / (1 / uP**2 + 1) ** sp.Rational(3, 2)).subs(uP, 3), target.subs(tp, 3)))
check("基本3 誤り1 dV/dx = 0.5 は加速度（1〜2 m/s²）のどの値とも違う", sp.diff(V3, xp) == sp.Rational(1, 2) and a3.subs(xp, 0) > sp.Rational(1, 2))
T3 = sp.Rational(4 - 2, 1) / au
check("基本3 誤り2 まん中で v² = 10、3² = 9 と合わない。時間のまん中（2/3 s）では 3 m/s", 2**2 + 2 * au * 2 == 10 and 3**2 == 9 and 2 + au * T3 / 2 == 3)
c3, V0 = sp.symbols("c3 V0", positive=True)
check("基本3(3) dV/dx = c と a = 一定が両立するのは c = 0（速度が変わらない）だけ", sp.solve(sp.diff((V0 + c3 * xp) * c3, xp), c3) == [] and sp.diff((V0 + c3 * xp) * c3, xp) == c3**2)
check("基本3 もう一歩 V = v0 − cx では、止まる位置までの時間 ∫dx/V が限りなく大きくなる", sp.limit(-sp.log(1 - u) / c3, u, 1, "-") == sp.oo and eq(sp.diff(-sp.log(1 - c3 * x / V0) / c3, x), 1 / (V0 - c3 * x)))
check("基本4 誤り1 88 m になるのは、記録の直後まで前の速さのままのときだけ（少なめの値）。例の曲線はどれも 88 m より長い", Dp > 88 and Dlin > 88)
check("基本4 誤り2 D = 120 と t = 17 を戻すと 232 m（200 m をこえる）。正しい組は 120 と 15、88 と 17", 120 + 16 * (17 - 10) == 232 and 120 + 16 * (15 - 10) == 200 and 88 + 16 * (17 - 10) == 200)
wid = [n4 and sp.Rational(10, n4) * 16 for n4 in (5, 10, 100, 10000)]
check("基本4 確かめ・もう一歩 差は 16Δt：2 s で 32 m、1 s で 16 m、細かくすると 0 に近づく", wid[0] == 32 and wid[1] == 16 and wid[3] < 0.02 and all(abs(sum(float(pchip((i + 1) * 10 / n4)) - float(pchip(i * 10 / n4)) for i in range(n4)) * 10 / n4 - 160 / n4) < 1e-9 for n4 in (5, 10, 100)))
w5a = sp.integrate((u - 1) * sp.sqrt(u), (u, 1, 2))
w5b = 2 * bd - 2 * rest
check("基本5 誤り2 1/2 を落とすと、(2) でも (1) でも 2 倍の 0.64 になり、0.354 をこえる", eq(w5a, 2 * I5) and eq(w5b, 2 * I5) and shown(w5a, "0.64") and w5a > sp.sqrt(2) / 4)
check("基本5(2) u = 2 での値 8√2/5 − 4√2/3 = 4√2/15、u = 1 での値 2/5 − 2/3 = −4/15", eq(8 * sp.sqrt(2) / 5 - 4 * sp.sqrt(2) / 3, 4 * sp.sqrt(2) / 15) and sp.Rational(2, 5) - sp.Rational(2, 3) == sp.Rational(-4, 15))
check("基本6 誤り1 a > 0 なら N1 − mg = ma > 0（大きさが違う）", eq(solN[N1] - m * g, m * a) and (m * a).is_positive)
wrong6 = solN[N1] + M * g
check("基本6 誤り2 N1 + Mg は正しい N2 より Ma だけ足りず、a = 0 のときだけ正しい", eq(solN[N2] - wrong6, M * a) and eq((solN[N2] - wrong6).subs(a, 0), 0))
check("基本6(2) (1) の5つの力は4つの組に入る（人・体重計・床・地球）", len({frozenset(p6) for p6 in (("地球", "人"), ("体重計", "人"), ("地球", "体重計"), ("人", "体重計"), ("床", "体重計"))}) == 4)


def pull7(Tfun, va0=0.0, dt=1e-4):
    xa, xb, va, vb, tt = 0.0, 8.0, va0, 0.0, 0.0
    while xb > xa:
        T = Tfun(tt)
        va += T / 60 * dt
        vb -= T / 20 * dt
        xa += va * dt
        xb += vb * dt
        tt += dt
    return (xa + xb) / 2, tt, va, vb


r40, r160, r40v = pull7(lambda q: 40.0), pull7(lambda q: 160.0), pull7(lambda q: 40.0, 1.0)
check("基本7 誤り2 T = 160 N なら (4/3)t² = 8 − 4t² から t² = 1.5、位置は 2 m（数値 %.3f s、%.3f m）" % (r160[1], r160[0]), sp.Rational(8, 1) / (sp.Rational(4, 3) + 4) == sp.Rational(3, 2) and sp.Rational(4, 3) * sp.Rational(3, 2) == 2 and abs(r160[1] ** 2 - 1.5) < 2e-3 and abs(r160[0] - 2) < 2e-3)
check("基本7(3) 引き方で、出会う時刻と、そのときの速さが変わる（T を4倍にすると時刻は半分、速さは2倍）", abs(r160[1] / r40[1] - 0.5) < 1e-3 and abs(r160[2] / r40[2] - 2) < 1e-2 and abs(r160[3] / r40[3] - 2) < 1e-2)
check("基本7(3) はじめに止まっていなければ、位置は 2 m でなくなる（A がはじめ 1 m/s なら %.2f m）" % r40v[0], abs(r40v[0] - 2) > 0.5)
check("基本7 もう一歩 (60·0 + 20·8)/80 = 2 m（出会う位置と同じ）", sp.Rational(60 * 0 + 20 * 8, 80) == 2)
check("基本8(1) 位置の差は 1 s ごとに 19.6 m ずつ減る", eq((xP - xQ).subs(t, t + 1) - (xP - xQ), -sp.Rational(196, 10)))
check("基本8 誤り1 P と同じ式だと t = 2 で 39.2 m（正しい式では 0）", xP.subs(t, 2) == sp.Rational(392, 10) and xQ.subs(t, 2) == 0)
check("基本8 誤り2 τ = 7 では高さ 44.1 − 1.225 × 49 = −15.925 m（およそ −16 m）", hm.subs(tau, 7) == sp.Rational(-15925, 1000) and shown(hm.subs(tau, 7), "-16"))
check("基本8(3) 途中 29.4τ − 9.8τt + 4.9τ²、88.2 + 14.7τ − (44.1 + 14.7τ + 1.225τ²)", eq(xP - xQg, sp.Rational(294, 10) * tau - sp.Rational(98, 10) * tau * t + sp.Rational(49, 10) * tau**2) and eq(v0 * (3 + tau / 2), sp.Rational(882, 10) + sp.Rational(147, 10) * tau) and eq(sp.Rational(49, 10) * (3 + tau / 2) ** 2, sp.Rational(441, 10) + sp.Rational(147, 10) * tau + sp.Rational(1225, 1000) * tau**2))
check("基本9 誤り1 逆向きに積分すると x = 0 で −4 J（正しくは +4 J）", sp.integrate(F9, (s, 0, A9)) == -4 and W9.subs(x, 0) == 4)
check("基本9 誤り2 端の x = ±0.2 m では W = 0（速さ0）、あいだでは W > 0", W9.subs(x, A9) == 0 and W9.subs(x, -A9) == 0 and all(W9.subs(x, sp.Rational(k, 100)) > 0 for k in range(-19, 20)))
check("基本9(1) 下端 0.2 m での値は −4 J", (-50 * s**2 - 1250 * s**4).subs(s, A9) == -4)
Wgen0 = kk / 2 * AA**2 + bb / 4 * AA**4
check("基本9 確かめ（極限）β → 0 で、いちばん大きな速さは A√(k/m)", eq(sp.limit(sp.sqrt(2 * Wgen0 / m), bb, 0, "+") ** 2, AA**2 * kk / m))
check("基本9 2√2 ≈ 2.8、√2 ≈ 1.4", shown(2 * sp.sqrt(2), "2.8") and shown(sp.sqrt(2), "1.4"))
check("基本9 もう一歩 U = kx²/2 + βx⁴/4 で −dU/dx = F", eq(-sp.diff(kk * s**2 / 2 + bb * s**4 / 4, s), -kk * s - bb * s**3))
check("基本10 誤り1 x = 4 m の山では K = 3 − 4 = −1 J < 0", 3 - U10(4) == -1)
check("基本10 誤り2 左の折り返し点 x = 1 m の力は、1〜3 m の中でいちばん大きい（0 ではない）", abs(U10(1, 1)) > 4.9 and abs(dU[iL]).max() <= abs(U10(1, 1)) + 1e-9)
reg10 = xs10[(xs10 < 4) & (U <= 1.01)]
check("基本10 確かめ（極限）E を 1 J に近づけると、動ける範囲は x = 2 m に縮む（E = 1.01 J で幅 %.2f m）" % (reg10.max() - reg10.min()), reg10.max() - reg10.min() < 0.2 and abs((reg10.max() + reg10.min()) / 2 - 2) < 0.02)
check("基本10(3) 左の折り返し点はおよそ 0.7 m", shown(xl5, "0.7"))

print("すべて OK" if ok_all else "NG があります")
