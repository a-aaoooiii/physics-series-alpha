#!/usr/bin/env python3
"""問題集 第4巻「空間へ」発展1〜5・総合1 の検算（丙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・もう一歩・図の数値を、解説の式をなぞらずに確かめる。
式は SymPy で、値は数値（運動方程式を小さな刻みで追う計算、角の総当たり、数値積分、乱数の抜き取り）で確かめる。
使い方: python3 -B ja/problems/p04/checks/check_p04_hatten.py   （各行が OK なら合格）"""
import cmath
import math
import random
import sys

import sympy as sp

random.seed(20261225)
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


def close(a, b, rel=1e-6, abs_=1e-9):
    return abs(a - b) <= max(abs_, rel * abs(b))


def rnd(v, shown, d):
    """丸める前の値 v を小数 d けたに四捨五入すると、書いた値 shown になるか"""
    return abs(round(float(v), d) - shown) < 10 ** (-d) * 1e-6


def rk4(f, y, h, n, stop=None):
    """y' = f(t, y) を刻み h で n 歩追う。stop(y) が真になったら、その時刻とその前後の値を返す"""
    t = 0.0
    for _ in range(n):
        k1 = f(t, y)
        k2 = f(t + h / 2, [a + h / 2 * b for a, b in zip(y, k1)])
        k3 = f(t + h / 2, [a + h / 2 * b for a, b in zip(y, k2)])
        k4 = f(t + h, [a + h * b for a, b in zip(y, k3)])
        new = [a + h / 6 * (p + 2 * q + 2 * r + s) for a, p, q, r, s in zip(y, k1, k2, k3, k4)]
        t += h
        if stop and stop(new):
            return t, new, y
        y = new
    return t, y, y


g_ = 9.8
g, m, k, b, t, z, x, y, s = sp.symbols("g m k b t z x y s", positive=True)

# ══ 発展1　いちばん遠くへ投げる ════════════════════════════════════
v0, al, be = sp.symbols("v_0 alpha beta", positive=True)
V0 = sp.Matrix([v0 * sp.cos(al), 0, v0 * sp.sin(al)])
G = sp.Matrix([0, 0, -g])
V = V0 + t * G
check("発展1(1) v0 × v = (0, g x, 0)（x = v0 cosα t）", sp.simplify(V0.cross(V) - sp.Matrix([0, g * v0 * sp.cos(al) * t, 0])) == sp.zeros(3, 1))
zt = v0 * sp.sin(al) * t - g * t**2 / 2
check("発展1(1) |v|² = v0² − 2 g z", zero(V.dot(V) - (v0**2 - 2 * g * zt)))
ts = v0 / (g * sp.sin(al))
check("発展1(2) t* = v0/(g sinα) で v0・v = 0", zero(V0.dot(V).subs(t, ts)))
check("発展1(2) そのときの高さ z = (v0²/2g)(1 − 1/tan²α)", zero(sp.trigsimp(zt.subs(t, ts) - v0**2 / (2 * g) * (1 - 1 / sp.tan(al) ** 2))))


def land(a, v, h):
    """高さ h だけ下の水平面に落ちるまでの水平距離"""
    vz = v * math.sin(a)
    return v * math.cos(a) * (vz + math.sqrt(vz * vz + 2 * g_ * h)) / g_


def best(f, lo, hi, n=20001):
    """総当たりで最大の点を探し、まわりを細かく探し直す"""
    for _ in range(4):
        pts = [lo + (hi - lo) * i / (n - 1) for i in range(n)]
        i = max(range(n), key=lambda j: f(pts[j]))
        lo, hi, n = pts[max(i - 1, 0)], pts[min(i + 1, n - 1)], 2001
    return (lo + hi) / 2


ab = best(lambda a: land(a, 14, 30), -0.5, 1.5)
check("発展1(2) がけ 30 m・14 m/s：総当たりの最大は 40 m、tanα = 1/2", close(land(ab, 14, 30), 40, 1e-9) and abs(math.tan(ab) - 0.5) < 1e-4)
check("発展1(2) 海面での速さ 28 m/s（√784）、x = 14×28/9.8 = 40", close(math.sqrt(196 + 2 * g_ * 30), 28) and close(14 * 28 / g_, 40) and 196 + 588 == 784)
check("発展1(2) tan 27° ≈ 0.51、tan⁻¹(1/2) は約 27°", rnd(math.tan(math.radians(27)), 0.51, 2) and rnd(math.degrees(math.atan(0.5)), 27, 0))
x45 = land(math.pi / 4, 14, 30)
check("発展1(2) 45° なら 10(1 + √7) ≈ 36.5 m（√7 ≈ 2.65 でも同じ）。差は約 3.5 m", close(x45, 10 * (1 + math.sqrt(7))) and rnd(x45, 36.5, 1) and rnd(10 * 3.65, 36.5, 1) and rnd(40 - x45, 3.5, 1) and rnd(math.sqrt(7), 2.65, 2))
t45 = (7 * math.sqrt(2) + 7 * math.sqrt(14)) / 9.8
check("発展1(2) 45° の落ちる時刻の式", close(7 * math.sqrt(2) * t45 - 4.9 * t45**2, -30))
check("発展1(1)(2) 乱数の角と時刻で x ≤ v0√(v0² − 2gz)/g（等号は直交のとき）", all(
    (lambda a, u: (lambda xx, zz: xx <= 14 * math.sqrt(max(0, 196 - 2 * g_ * zz)) / g_ + 1e-9)(14 * math.cos(a) * u, 14 * math.sin(a) * u - 4.9 * u * u))(random.uniform(-1.5, 1.5), random.uniform(0, 5)) for _ in range(5000)))
edge = v0**2 / (2 * g) - g * x**2 / (2 * v0**2)
check("発展1(3) 縁 z = v0²/(2g) − g x²/(2v0²) は g x = v0√(v0² − 2gz) と同じ", zero(v0**2 * (v0**2 - 2 * g * edge) - g**2 * x**2))
T = sp.symbols("T", real=True)
zz = sp.symbols("Z0", real=True)
quad = g * x**2 / (2 * v0**2) * T**2 - x * T + zz + g * x**2 / (2 * v0**2)
check("発展1(3) 軌道の式は T = tanα の2次方程式", zero((zz - (x * T - g * x**2 / (2 * v0**2) * (1 + T**2))) - quad))
check("発展1(3) 判別式 = (2 g x²/v0²)(縁の z − z)", zero(sp.discriminant(quad, T) - 2 * g * x**2 / v0**2 * (edge - zz)))
check("発展1(3) v0 = 14：縁は 10 − x²/40", close(196 / (2 * g_), 10) and close(g_ / (2 * 196), 1 / 40))
sg = sp.symbols("sigma", positive=True)
check("発展1(3) 斜面の2次式の因数分解", zero(sp.trigsimp(sg**2 * sp.cos(be) ** 2 + 2 * sg * sp.sin(be) - 1 - ((1 + sp.sin(be)) * sg - 1) * ((1 - sp.sin(be)) * sg + 1))))


def slope(a, v, B):
    return 2 * v * v * math.cos(a) * math.sin(a - B) / (g_ * math.cos(B) ** 2)


for deg in (10, 30, 55):
    B = math.radians(deg)
    a = best(lambda q: slope(q, 14, B), B, math.pi / 2)
    check(f"発展1(3) β = {deg}°：総当たりの最大は v0²/(g(1 + sinβ))、α = 45° + β/2", close(slope(a, 14, B), 196 / (g_ * (1 + math.sin(B))), 1e-8) and abs(math.degrees(a) - 45 - deg / 2) < 1e-2)
B30 = math.radians(30)
check("発展1(3) β = 30°：13.3 m、60°", rnd(196 / (9.8 * 1.5), 13.3, 1) and rnd(slope(math.radians(60), 14, B30), 13.3, 1))
check("発展1(3) v0² − 2 g z = v0²(1 − sinβ)/(1 + sinβ)、tan²α = (1 + sinβ)/(1 − sinβ)", zero(v0**2 - 2 * g * v0**2 / (g * (1 + sp.sin(be))) * sp.sin(be) - v0**2 * (1 - sp.sin(be)) / (1 + sp.sin(be))))
check("発展1(3) 1 + sinβ = 2 sin²γ、1 − sinβ = 2 cos²γ（γ = 45° + β/2）", all(close(1 + math.sin(q), 2 * math.sin(math.pi / 4 + q / 2) ** 2) and close(1 - math.sin(q), 2 * math.cos(math.pi / 4 + q / 2) ** 2) for q in (0.1, 0.6, 1.3)))
check("発展1 確かめ z = 0 で v0²/g と tanα = 1、β → 90° で v0²/(2g)", close(land(math.pi / 4, 14, 0), 196 / g_) and close(196 / (g_ * 2), 10))
ca, sa = 2 / math.sqrt(5), 1 / math.sqrt(5)
tst = 14 / (g_ * sa)
check("発展1 確かめ t* = 14√5/9.8 = 10√5/7 ≈ 3.2 s、x = 40、z = 20 − 50 = −30", close(tst, 10 * math.sqrt(5) / 7) and rnd(tst, 3.2, 1) and close(14 * ca * tst, 40) and close(14 * sa * tst, 20) and close(4.9 * tst**2, 50))
check("発展1 誤り1 45° のとき v0・v = 98(1 − √7) < 0", close(98 + 7 * math.sqrt(2) * (7 * math.sqrt(2) - g_ * t45), 98 * (1 - math.sqrt(7))) and 98 * (1 - math.sqrt(7)) < 0)
check("発展1 誤り3 斜面 30° で 75° も 45° も約 9.8 m", rnd(slope(math.radians(75), 14, B30), 9.8, 1) and close(slope(math.radians(75), 14, B30), slope(math.radians(45), 14, B30)))
# もう一歩：縁の放物線の焦点は原点。準線は z = v0²/g
check("発展1 もう一歩 縁の点は、原点からの距離と、直線 z = v0²/g までの距離が等しい", zero(x**2 + edge**2 - (v0**2 / g - edge) ** 2))
check("発展1 図1 軌道の右の端（z = −30 の x）40・36.4575・28.0252・15.2657", all(
    abs(land(math.atan(tn), 14, 30) - xe) < 2e-3 for tn, xe in ((0.5, 40.0), (1.0, 36.4575), (math.sqrt(3), 28.0252), (math.tan(math.radians(75)), 15.2657))))

# ══ 発展2　いつも相手を向いて追う ══════════════════════════════════


def chase(u, W, th0, L, h=1e-4, tmax=40.0, eps=1e-3):
    """s = P − Q を追う。s' = W e − u s/|s|"""
    def f(_, q):
        n = math.hypot(*q)
        return [W - u * q[0] / n, -u * q[1] / n]
    return rk4(f, [L * math.cos(th0), L * math.sin(th0)], h, int(tmax / h), stop=lambda q: math.hypot(*q) < eps)


def speeds(u, W, th, L):
    h = 1e-6
    q0 = [L * math.cos(th), L * math.sin(th)]
    _, q1, _ = rk4(lambda _, q: [W - u * q[0] / math.hypot(*q), -u * q[1] / math.hypot(*q)], q0, h, 1)
    return (math.hypot(*q1) - L) / h, (q1[0] - q0[0]) / h


check("発展2(1) dℓ/dt = V cosθ − u、dq/dt = V − u cosθ（差をとった値と一致）", all(
    abs(speeds(u, W, th, 30)[0] - (W * math.cos(th) - u)) < 1e-4 and abs(speeds(u, W, th, 30)[1] - (W - u * math.cos(th))) < 1e-4
    for u, W, th in ((15, 12, 0.4), (15, 12, 2.0), (7, 9, 1.1))))
uu, VV, th = sp.symbols("u V theta", positive=True)
check("発展2(2) u dℓ/dt + V dq/dt = −(u² − V²)", zero(uu * (VV * sp.cos(th) - uu) + VV * (VV - uu * sp.cos(th)) + uu**2 - VV**2))
T1, _, _ = chase(15, 12, math.pi / 2, 54)
check("発展2(2) 54 m・15 m/s・12 m/s・90°：追う計算で 10 s。P 120 m、Q 150 m", abs(T1 - 10) < 2e-3 and close(54 * 15 / 81, 10) and 12 * 10 == 120 and 15 * 10 == 150)
T2, _, _ = chase(15, 12, math.radians(60), 54)
T3, _, _ = chase(15, 12, math.radians(140), 54)
check("発展2(2) ほかの角（60°・140°）でも T = L(u + V cosθ0)/(u² − V²)", abs(T2 - 54 * (15 + 6) / 81) < 2e-3 and abs(T3 - 54 * (15 + 12 * math.cos(math.radians(140))) / 81) < 2e-3)
check("発展2 確かめ θ0 = 0 で L/(u − V)、180° で L/(u + V)、V = 0 で L/u", close(54 * 27 / 81, 54 / 3) and close(54 * 3 / 81, 54 / 27) and close(54 * 15 / 225, 54 / 15))
check("発展2 確かめ √(120² + 54²) ≈ 132 m < 150 m", rnd(math.hypot(120, 54), 132, 0))
_, qe, _ = rk4(lambda _, q: [12 - 12 * q[0] / math.hypot(*q), -12 * q[1] / math.hypot(*q)], [0.0, 54.0], 1e-3, 40000)
check("発展2(3) u = V：40 s 後の長さは L/2 = 27 m（ℓ(1 + cosθ) = L も保たれる）", abs(math.hypot(*qe) - 27) < 1e-3 and abs(math.hypot(*qe) + qe[0] - 54) < 1e-6)
ok = True
q = [0.0, 54.0]
prev = 54.0
for _ in range(200):
    _, q, _ = rk4(lambda _, r: [12 - 12 * r[0] / math.hypot(*r), -12 * r[1] / math.hypot(*r)], q, 1e-2, 5)
    n = math.hypot(*q)
    ok &= n <= prev and n >= 27
    prev = n
check("発展2(3) 長さは増えず、27 m より小さくならない", ok)
check("発展2 誤り1 54/3 = 18 s、はじめの縮む速さは 15 m/s", 54 / 3 == 18 and abs(12 * math.cos(math.pi / 2) - 15 + 15) < 1e-12)
check("発展2 誤り2 15²t² = 12²t² + 54² の解は 6 s", close(math.sqrt(54**2 / (225 - 144)), 6))
# もう一歩：正方形の4人
pts = [[0.0, 0.0], [1.0, 0.0], [1.0, 1.0], [0.0, 1.0]]
tt, h = 0.0, 1e-4
while math.hypot(pts[1][0] - pts[0][0], pts[1][1] - pts[0][1]) > 1e-3:
    new = []
    for i in range(4):
        a, c = pts[i], pts[(i + 1) % 4]
        n = math.hypot(c[0] - a[0], c[1] - a[1])
        new.append([a[0] + h * (c[0] - a[0]) / n, a[1] + h * (c[1] - a[1]) / n])
    pts = new
    tt += h
check(f"発展2 もう一歩 正方形の4人：時間は L/u（追う計算 {tt:.3f}）", abs(tt - 1) < 3e-3)


def Xq(h, kk):
    return 27 * (-math.log(h) - (1 - h * h) / 2) if kk == 1 else 27 * ((1 - h ** (1 - kk)) / (1 - kk) - (1 - h ** (1 + kk)) / (1 + kk))


ok = True
for u, pl in ((15.0, ((2, 7.74, -25.44), (4, 30.75, -6.96), (6, 60.02, -0.94))), (12.0, ((2, 5.92, -31.03), (4, 22.95, -14.51), (6, 45.35, -6.15), (8, 69.06, -2.54), (10, 93.01, -1.05)))):
    for tq, X, Y in pl:
        _, q, _ = rk4(lambda _, r: [12 - u * r[0] / math.hypot(*r), -u * r[1] / math.hypot(*r)], [0.0, 54.0], 1e-4, int(round(tq / 1e-4)))
        ok &= abs(12 * tq - q[0] - X) < 0.01 and abs(-q[1] - Y) < 0.01
        ok &= abs(Xq(q[1] / 54, 12 / u) - (12 * tq - q[0])) < 1e-3
check("発展2 図2 2 s ごとの Q の位置と、曲線の式", ok)

# ══ 発展3　丘を越える物体は、いつ面を離れるか ══════════════════════
R, L = sp.symbols("R L", positive=True)
hf = sp.Function("h")
h1, h2 = sp.Derivative(hf(x), x), sp.Derivative(hf(x), x, 2)
vx2 = (v0**2 + 2 * g * (hf(0) - hf(x))) / (1 + h1**2)
N1 = m * sp.sqrt(1 + h1**2) / (-h1) * sp.diff(vx2, x) / 2
N2 = m * (g + h2 * vx2) / sp.sqrt(1 + h1**2)
check("発展3(1)・もう一歩 水平の式から出した N と、鉛直の式から出した N = m(g + h'' vx²)/√(1 + h'²) が一致", sp.simplify(sp.expand((N1 - N2).doit())) == 0)
C = sp.symbols("C", positive=True)
f = C**2 * (v0**2 + 2 * g * R * (1 - C))
check("発展3(2) df/dC = 2C(v0² + 2gR − 3gRC)、0 になるのは C = 2/3 + v0²/(3gR)", zero(sp.diff(f, C) - 2 * C * (v0**2 + 2 * g * R - 3 * g * R * C)) and zero([q for q in sp.solve(sp.diff(f, C), C)][0] - (sp.Rational(2, 3) + v0**2 / (3 * g * R))))
check("発展3(2) 円い丘の N = m(3g cosθ − 2g − v0²/R) が同じ角で 0", zero((3 * g * C - 2 * g - v0**2 / R).subs(C, sp.Rational(2, 3) + v0**2 / (3 * g * R))))


def slide(hh, dh, ddh, v, xmax, dt=1e-4):
    """面の上の運動を x について追い、N = m(g + h'' vx²)/√(1 + h'²) が 0 になる x を返す（m = 1）"""
    xx, vx = 0.0, v
    while xx < xmax:
        N = (g_ + ddh(xx) * vx * vx) / math.sqrt(1 + dh(xx) ** 2)
        if N <= 0:
            return xx, vx
        ax = -dh(xx) * N / math.sqrt(1 + dh(xx) ** 2)
        xm, vm = xx + vx * dt / 2, vx + ax * dt / 2
        Nm = (g_ + ddh(xm) * vm * vm) / math.sqrt(1 + dh(xm) ** 2)
        am = -dh(xm) * Nm / math.sqrt(1 + dh(xm) ** 2)
        xx, vx = xx + vm * dt, vx + am * dt
    return None, vx


Rn = 5.0
circ = (lambda q: math.sqrt(Rn**2 - q * q), lambda q: -q / math.sqrt(Rn**2 - q * q), lambda q: -Rn**2 / (Rn**2 - q * q) ** 1.5)
xl, vl = slide(*circ, 3.5, 4.99)
drop = Rn - math.sqrt(Rn**2 - xl**2)
check(f"発展3(2) R = 5.0 m、3.5 m/s：運動を追うと {drop:.3f} m 下（1.25 m、cosθ = 3/4）で N = 0", abs(drop - 1.25) < 2e-3 and close(3.5**2 / (g_ * 5), 0.25) and close(2 / 3 + 1 / 12, 0.75))
xl0, _ = slide(*circ, 0.05, 4.99)
check("発展3(2) v0 → 0 では R/3 下がったところに近づく", abs(Rn - math.sqrt(Rn**2 - xl0**2) - Rn / 3) < 2e-3)
Ln = 2.0
par = (lambda q: -q * q / (2 * Ln), lambda q: -q / Ln, lambda q: -1 / Ln)
r1, vfar = slide(*par, 0.9 * math.sqrt(g_ * Ln), 60.0, 1e-3)
r2, _ = slide(*par, 1.1 * math.sqrt(g_ * Ln), 60.0)
check("発展3(3) 放物線の丘：v0² < gL なら x = 60 m まで離れず、vx は √(gL) に近づく。v0² > gL なら頂上ですぐ離れる", r1 is None and r2 == 0.0 and abs(vfar / math.sqrt(g_ * Ln) - 1) < 2e-3)
hp = -x**2 / (2 * L)
vp = (v0**2 + 2 * g * (0 - hp)) / (1 + sp.diff(hp, x) ** 2)
check("発展3(3) vx² = gL − L²(gL − v0²)/(L² + x²)", zero(vp - (g * L - L**2 * (g * L - v0**2) / (L**2 + x**2))))
check("発展3(3) (1/2) d(vx²)/dx = L²(gL − v0²)x/(L² + x²)²", zero(sp.diff(vp, x) / 2 - L**2 * (g * L - v0**2) * x / (L**2 + x**2) ** 2))
Np = m * sp.sqrt(1 + sp.diff(hp, x) ** 2) / (-sp.diff(hp, x)) * sp.diff(vp, x) / 2
check("発展3(3) N = m L²(gL − v0²)/(L² + x²)^(3/2)", sp.simplify(Np - m * L**2 * (g * L - v0**2) / (L**2 + x**2) ** sp.Rational(3, 2)) == 0)
check("発展3(3) 投げ出された物体の軌道 −g x²/(2v0²) は、v0² = gL で丘と重なる", zero((-g * x**2 / (2 * v0**2)).subs(v0, sp.sqrt(g * L)) - hp))
check("発展3 確かめ v0 = 0、x → 0 で N = mg", zero(sp.limit(Np.subs(v0, 0), x, 0) - m * g))
check("発展3 確かめ 離れる点の速さの2乗 3.5² + 2×9.8×1.25 = 36.75 = gR cosθ = 49×3/4", close(3.5**2 + 2 * g_ * 1.25, 36.75) and close(49 * 0.75, 36.75) and close(g_ * 5, 49))
check("発展3 誤り2 cosθ = 3/4 で mg cosθ − N = 0（N = mg cosθ とした場合）、本当は m v²/R = 7.35 m が要る", close(36.75 / 5, 7.35))
v_l = math.sqrt(36.75)
ct, st_ = 0.75, math.sqrt(1 - 0.75**2)
check("発展3 図2 離れる点 (3.3072, 3.75)、速度 (4.5466, −4.0098)、落ちる時間 0.5566 s、角 41.41°", rnd(5 * st_, 3.3072, 4) and rnd(v_l * ct, 4.5466, 4) and rnd(v_l * st_, 4.0098, 4) and rnd((-v_l * st_ + math.sqrt(36.75 * st_**2 + 4 * 4.9 * 3.75)) / 9.8, 0.5566, 4) and rnd(math.degrees(math.acos(0.75)), 41.41, 2))
check("発展3 図2 離れたあとの軌道は、円の外を通る", all(math.hypot(3.3072 + 4.5466 * q, 3.75 - 4.0098 * q - 4.9 * q * q) >= 5 - 1e-3 for q in [0.5566 * i / 50 for i in range(51)]))

vxs2 = lambda X_, k_: 1 - (1 - k_) / (1 + X_ * X_)  # vx²/(gL)。X_ = x/L、k_ = v0²/(gL)
check("発展3 もう一歩 v0² < gL なら、下るほど g/vx² は小さくなるが、1/L より大きいまま", all(vxs2(q / 10, k_) < vxs2((q + 1) / 10, k_) < 1 for k_ in (0.0, 0.5, 0.99) for q in range(1000)))

# ══ 発展4　3つの距離から、場所を決める ════════════════════════════
ok1 = True
for _ in range(3000):
    A = [random.uniform(-5, 5) for _ in range(3)]
    r = [random.uniform(-5, 5) for _ in range(3)]
    ell = math.dist(A, r)
    if ell < 0.5:
        continue
    d = [random.gauss(0, 1) for _ in range(3)]
    n = math.hypot(*d)
    dd = random.uniform(0, 0.4) * ell
    d = [q * dd / n for q in d]
    e = math.dist(A, [p + q for p, q in zip(r, d)]) - ell
    p = sum((ri - ai) / ell * di for ri, ai, di in zip(r, A, d))
    ok1 &= -1e-12 <= e - p <= dd * dd / (2 * ell) + 1e-12
check("発展4(1) 乱数の配置 3000 組で 0 ≤ ε − û・δr ≤ |δr|²/(2ℓ)", ok1)
check("発展4(1) 10 m・2.0×10⁷ m で 2.5×10⁻⁶ m", close(100 / 4.0e7, 2.5e-6))
ok2 = True
for _ in range(200):
    us = []
    for _ in range(3):
        q = sp.Matrix([sp.Rational(random.randint(-9, 9)) for _ in range(3)])
        us.append(q)
    D = us[0].dot(us[1].cross(us[2]))
    if D == 0:
        continue
    es = [sp.Rational(random.randint(-9, 9)) for _ in range(3)]
    dr = (es[0] * us[1].cross(us[2]) + es[1] * us[2].cross(us[0]) + es[2] * us[0].cross(us[1])) / D
    ok2 &= all(us[i].dot(dr) == es[i] for i in range(3))
check("発展4(2) 乱数の3つのベクトルで、式の δr が3本の条件をちょうど満たす", ok2)
check("発展4(2) D = 0 の例：3つとも水平なら、鉛直の向きに動いても û・δr は変わらない", sp.Matrix([1, 0, 0]).dot(sp.Matrix([0, 1, 0]).cross(sp.Matrix([1, 1, 0]))) == 0)
cb, sb = sp.cos(be), sp.sin(be)
U = [-sp.Matrix([cb * sp.cos(sp.rad(d)), cb * sp.sin(sp.rad(d)), sb]) for d in (0, 120, 240)]
check("発展4(3) û2・û3 の成分", sp.simplify(U[1] - sp.Matrix([cb / 2, -sp.sqrt(3) * cb / 2, -sb])) == sp.zeros(3, 1) and sp.simplify(U[2] - sp.Matrix([cb / 2, sp.sqrt(3) * cb / 2, -sb])) == sp.zeros(3, 1))
D = sp.simplify(U[0].dot(U[1].cross(U[2])))
check("発展4(3) û2 × û3 = (√3 cs, 0, √3c²/2)、D = −(3√3/2)c²s", sp.simplify(U[1].cross(U[2]) - sp.Matrix([sp.sqrt(3) * cb * sb, 0, sp.sqrt(3) * cb**2 / 2])) == sp.zeros(3, 1) and zero(sp.trigsimp(D + 3 * sp.sqrt(3) / 2 * cb**2 * sb)))
rec = [U[1].cross(U[2]) / D, U[2].cross(U[0]) / D, U[0].cross(U[1]) / D]
check("発展4(3) 1つだけ：δr = ε(−2/(3cosβ), 0, −1/(3sinβ))", all(zero(q) for q in rec[0] - sp.Matrix([-2 / (3 * cb), 0, -1 / (3 * sb)])))
check("発展4(3) 3つとも：δr = (0, 0, −ε/sinβ)", all(zero(q) for q in rec[0] + rec[1] + rec[2] - sp.Matrix([0, 0, -1 / sb])))
# 近似を使わずに、3つの距離をちょうど満たす場所を数値で求める（ニュートン法）
import numpy as np  # noqa: E402

an = [2.0e7 * np.array([math.cos(B30) * math.cos(math.radians(d)), math.cos(B30) * math.sin(math.radians(d)), 0.5]) for d in (0, 120, 240)]


def locate(eps):
    r = np.zeros(3)
    for _ in range(20):
        dist = [np.linalg.norm(r - a) for a in an]
        J = np.array([(r - a) / q for a, q in zip(an, dist)])
        r = r - np.linalg.solve(J, np.array([q - (2.0e7 + e) for q, e in zip(dist, eps)]))
    return r


r3, r1_ = locate([3.0, 3.0, 3.0]), locate([3.0, 0.0, 0.0])
check(f"発展4(3) β = 30°、3つとも 3.0 m：連立の距離の式を直接解いても真下へ 6.0 m（{r3[2]:.4f}）", abs(r3[2] + 6.0) < 1e-3 and abs(r3[0]) < 1e-3 and abs(r3[1]) < 1e-3)
check(f"発展4(3) 1つだけ 3.0 m：({r1_[0]:.3f}, {r1_[1]:.3f}, {r1_[2]:.3f}) ≈ (−2.31, 0, −2.0) m（図2 では 2.3 m と 2.0 m）", rnd(r1_[0], -2.31, 2) and rnd(r1_[2], -2.0, 2) and abs(r1_[1]) < 1e-3 and rnd(-r1_[0], 2.3, 1))
check("発展4(3) 光の速さ × 1.0×10⁻⁸ s = 3.0 m、3.0/0.5 = 6.0 m", close(3.0e8 * 1.0e-8, 3.0) and 3.0 / 0.5 == 6.0)
S = sp.symbols("S", positive=True)
amp = 4 / (9 * (1 - S)) + 1 / (9 * S)
check("発展4(3) |δr|² は S = 1/3 で最小の1、tan²β = 1/2", sp.solve(sp.diff(amp, S), S) in ([sp.Rational(1, 3)], [-1, sp.Rational(1, 3)]) and amp.subs(S, sp.Rational(1, 3)) == 1 and sp.diff(amp, S, 2).subs(S, sp.Rational(1, 3)) > 0 and sp.Rational(1, 3) / sp.Rational(2, 3) == sp.Rational(1, 2))
check("発展4(3) そのとき3つの û は互いに直交", all(zero(U[i].dot(U[j]).subs(be, sp.atan(1 / sp.sqrt(2)))) for i, j in ((0, 1), (1, 2), (2, 0))))
check("発展4 確かめ 0.866×2.31 + 0.5×2.0 ≈ 3.0、−0.433×2.31 + 0.5×2.0 ≈ 0", rnd(0.866 * 2.31 + 1.0, 3.0, 1) and rnd(-0.433 * 2.31 + 1.0, 0.0, 1))
check("発展4 誤り2 Σ ε_i û_i は真下へ 4.5 m、û1 との内積は 2.25 m。直交のとき（3sin²β = 1）は正しい", close(3 * 3.0 * 0.5, 4.5) and close(0.5 * 4.5, 2.25) and close(3 * (1 / 3), 1))
check("発展4 誤り3 真下へ 3.0 m 動いても、距離は 1.5 m しかのびない", close(3.0 * 0.5, 1.5) and abs(np.linalg.norm(np.array([0, 0, -3.0]) - an[0]) - 2.0e7 - 1.5) < 1e-5)

# ══ 発展5　回る風は、ゆれを育てるか、しずめるか ════════════════════
Om, w, Rr, w0, gam = sp.symbols("Omega omega R_r omega_0 gamma", positive=True)
X, Y, vxs, vys = sp.symbols("X Y v_x v_y", real=True)
F = sp.Matrix([-k * X - b * (vxs + Om * Y), -k * Y - b * (vys - Om * X)])
dE = F[0] * vxs + F[1] * vys + k * (X * vxs + Y * vys)
check("発展5(1) dE/dt = −b(vx² + vy²) + bΩ(x vy − y vx)", zero(dE - (-b * (vxs**2 + vys**2) + b * Om * (X * vys - Y * vxs))))
check("発展5(1) 円に沿う瞬間は bR²ω(Ω − ω)", zero(sp.trigsimp(dE.subs({vxs: -w * Y, vys: w * X}).subs({X: Rr * sp.cos(th), Y: Rr * sp.sin(th)}) - b * Rr**2 * w * (Om - w))))
Fw = [-b * Om * Y, b * Om * X]
check("発展5(1) ∂Fx/∂y = −bΩ、∂Fy/∂x = bΩ、1周の仕事 2πbΩR²", sp.diff(Fw[0], Y) == -b * Om and sp.diff(Fw[1], X) == b * Om and zero(sp.integrate((b * Om * Rr**2 * (sp.sin(th) ** 2 + sp.cos(th) ** 2)), (th, 0, 2 * sp.pi)) - 2 * sp.pi * b * Om * Rr**2))
Zs = sp.symbols("Z_s")
ax = -w0**2 * X - gam * vxs - gam * Om * Y
ay = -w0**2 * Y - gam * vys + gam * Om * X
check("発展5(2) x'' + i y'' + γZ' + (ω0² − iγΩ)Z = 0", zero(ax + sp.I * ay + gam * (vxs + sp.I * vys) + (w0**2 - sp.I * gam * Om) * (X + sp.I * Y)))


def roots(g5, W0, O):
    d = cmath.sqrt(g5 * g5 - 4 * (W0 * W0 - 1j * g5 * O))
    r = sorted(((-g5 + d) / 2, (-g5 - d) / 2), key=lambda q: -q.real)
    return r


ok = True
for _ in range(3000):
    g5, W0, O = random.uniform(0.01, 5), random.uniform(0.1, 3), random.uniform(0.01, 6)
    if abs(O - W0) < 1e-3:
        continue
    l1, l2 = roots(g5, W0, O)
    A, Bq = 2 * l1.real + g5, 2 * l1.imag
    ok &= (l1.real < 0) == (O < W0) and l2.real < 0 and l1.imag > 0 and abs(l2.imag + l1.imag) < 1e-9
    ok &= abs(A * A - Bq * Bq - (g5 * g5 - 4 * W0 * W0)) < 1e-7 and abs(A * Bq - 2 * g5 * O) < 1e-7
    ok &= min(g5, g5 * O / W0) - 1e-9 <= A <= max(g5, g5 * O / W0) + 1e-9
check("発展5(2)(3) 乱数 3000 組：反時計回りの λ の実部が負 ⇔ Ω < ω0、時計回りはいつも負、A は γ と γΩ/ω0 のあいだ", ok)
GA = lambda q, g5, O: q * q - 4 * g5 * g5 * O * O / (q * q)
check("発展5(3) Ω > ω0 なら G(γ) < G(A) < G(γΩ/ω0)、Ω < ω0 なら逆", all((GA(g5, g5, O) < g5 * g5 - 4 * W0 * W0 < GA(g5 * O / W0, g5, O)) == (O > W0) and (GA(g5, g5, O) > g5 * g5 - 4 * W0 * W0 > GA(g5 * O / W0, g5, O)) == (O < W0) for g5, W0, O in ((0.3, 2.0, 3.0), (0.3, 2.0, 1.0), (1.5, 1.0, 1.2), (1.5, 1.0, 0.7))))
l1, l2 = roots(0.3, 2.0, 2.0)
check("発展5 ヒント λ = iν を2次方程式に入れると、虚部から ν = Ω、実部から Ω = ω0", all(abs((1j * v_) ** 2 + g_5 * 1j * v_ + v_ * v_ - 1j * g_5 * v_) < 1e-12 for g_5, v_ in ((0.3, 2.0), (1.7, 0.6))))
check("発展5(2) Ω = ω0 では λ = iω0 と −γ − iω0（A = γ、B = 2ω0）", abs(l1 - 2j) < 1e-12 and abs(l2 - (-0.3 - 2j)) < 1e-12)
m5, k5, b5, O5 = 0.10, 10.0, 0.020, 15.0


def wind(_, q, O=O5):
    return [q[2], q[3], (-k5 * q[0] - b5 * (q[2] + O * q[1])) / m5, (-k5 * q[1] - b5 * (q[3] - O * q[0])) / m5]


check("発展5(3) ω0 = 10 rad/s、γ = 0.20 /s", close(math.sqrt(k5 / m5), 10) and close(b5 / m5, 0.20))
l1, l2 = roots(0.20, 10.0, 15.0)
check(f"発展5(3) 正確な λ は {l1.real:.5f}・{l2.real:.5f} /s で、近似 0.050・−0.25 と一致", rnd(l1.real, 0.050, 3) and rnd(l2.real, -0.25, 2) and close(0.10 * 0.5, 0.05) and close(0.10 * 2.5, 0.25) and close(1 / 0.05, 20) and close(1 / 0.25, 4.0))
_, qa, _ = rk4(wind, [0.01, 0.0, 0.0, 0.0], 1e-3, 30000)
_, qb, _ = rk4(wind, qa, 1e-3, 20000)
ra, rb = math.hypot(qa[0], qa[1]), math.hypot(qb[0], qb[1])
check(f"発展5(3) 運動方程式を追うと、30 s から 50 s までの 20 s で半径は {rb / ra:.4f} 倍（e = 2.718）、反時計回り", abs(rb / ra - math.e) < 0.02 and qb[0] * qb[3] - qb[1] * qb[2] > 0)
_, qm, _ = rk4(wind, qa, 1e-3, 10000)
rm = math.hypot(qm[0], qm[1])
check(f"発展5(2) 30・40・50 s の半径は、同じ倍率（{rm / ra:.3f}、{rb / rm:.3f}）で大きくなり、同じ量ずつではない", abs(rm / ra - rb / rm) < 0.02 and (rb - rm) > 1.5 * (rm - ra))
_, qc, _ = rk4(lambda a, q: wind(a, q, 5.0), [0.01, 0.0, 0.0, 0.0], 1e-3, 60000)
check("発展5 誤り1 Ω = 5 rad/s では −0.050 /s で、しずまる", close(0.10 * (0.5 - 1), -0.05) and math.hypot(qc[0], qc[1]) < 0.01 * math.exp(-0.05 * 60) * 1.01)
E5 = lambda q: 0.5 * m5 * (q[2] ** 2 + q[3] ** 2) + 0.5 * k5 * (q[0] ** 2 + q[1] ** 2)
check("発展5(3) エネルギーの増える割合 γ(Ω/ω0 − 1) = 0.10 /s は σ の2倍（追う計算でも e² 倍/20 s）", close(0.20 * 0.5, 0.10) and abs(E5(qb) / E5(qa) - math.e**2) < 0.1)
check("発展5(3) E = kR²（ω = ω0 の円運動）", zero(m * Rr**2 * (k / m) / 2 + k * Rr**2 / 2 - k * Rr**2))
check("発展5 確かめ λ1 + λ2 = −γ：0.050 − 0.25 = −0.20、Ω → 0 で −γ/2", close((l1 + l2).real, -0.20) and close(0.050 - 0.25, -0.20) and close(roots(0.2, 10.0, 1e-9)[0].real, -0.1, 1e-6))
check("発展5(3) 静かにはなすと、10 s 後の時計回りの部分は反時計回りの部分の約 1/20", close(abs(l1 / l2) * math.exp((l2 - l1).real * 10), 1 / 20, 0.02))
check("発展5 誤り2 0.10 /s とすると 10 s", close(1 / 0.10, 10))
lm = [(-0.2 + q * cmath.sqrt(0.04 - 4 * (100 + 1j * 0.2 * 15))) / 2 for q in (1, -1)]
check("発展5 誤り3 符号を逆にすると、育つのは時計回り（虚部が負）", max(lm, key=lambda q: q.real).imag < 0 < max(lm, key=lambda q: q.real).real)
ok = True
for O, a0, vals in ((0.5, 1.0, (-0.0498119, 0.9962524, -0.1501881, -0.9962524, 0.5025219, -0.0500610, 0.4974781, 0.0500610)), (1.5, 0.35, (0.0490912, 1.0060955, -0.2490912, -1.0060955, 0.1775222, -0.0170202, 0.1724778, 0.0170202))):
    l1, l2 = roots(0.2, 1.0, O)
    c1, c2 = -a0 * l2 / (l1 - l2), a0 * l1 / (l1 - l2)
    ok &= all(abs(p - q) < 1e-6 for p, q in zip(vals, (l1.real, l1.imag, l2.real, l2.imag, c1.real, c1.imag, c2.real, c2.imag)))
check("発展5 図2 に使った λ と C の値（静かにはなす）", ok)

# ══ 総合1　お椀の中を回る玉 ═══════════════════════════════════════
a, om = sp.symbols("a omega", positive=True)
Lb, mb = 0.20, 0.010
rc = sp.Matrix([a * sp.cos(om * t), a * sp.sin(om * t), a**2 / (2 * L)])
check("総合1(1) v と加速度。加速度 = −ω²(x, y, 0)", rc.diff(t) == sp.Matrix([-a * om * sp.sin(om * t), a * om * sp.cos(om * t), 0]) and sp.simplify(rc.diff(t, 2) + om**2 * sp.Matrix([rc[0], rc[1], 0])) == sp.zeros(3, 1))
fz = z - (x**2 + y**2) / (2 * L)
rs = sp.Matrix([x, y, (x**2 + y**2) / (2 * L)])
check("総合1(2) ∇f = (−x/L, −y/L, 1) = ∂r/∂x × ∂r/∂y", sp.simplify(sp.Matrix([fz.diff(x), fz.diff(y), fz.diff(z)]) - rs.diff(x).cross(rs.diff(y))) == sp.zeros(3, 1) and rs.diff(x).cross(rs.diff(y)) == sp.Matrix([-x / L, -y / L, 1]))
Nm = m * g * sp.sqrt(1 + a**2 / L**2)
nh = sp.Matrix([-a / L, 0, 1]) / sp.sqrt(1 + a**2 / L**2)
check("総合1(3) N = mg√(1 + a²/L²)、ω² = g/L が運動方程式を満たす", sp.simplify(Nm * nh + sp.Matrix([0, 0, -m * g]) - m * sp.Matrix([-a * g / L, 0, 0])) == sp.zeros(3, 1))
check("総合1(3) ω = 7.0 rad/s、1周 0.90 s（π = 3.14 でも）", close(math.sqrt(g_ / Lb), 7.0) and rnd(2 * math.pi / 7, 0.90, 2) and rnd(6.28 / 7.0, 0.90, 2))


def bowl(gm):
    """面の上の運動（x, y の式）。x'' = −(x/L)Nz/m − γx'、z'' = Nz/m − g − γz'、z = (x² + y²)/(2L) から Nz を消す"""
    def f(_, q):
        X_, Y_, u_, v_ = q
        zd = (X_ * u_ + Y_ * v_) / Lb
        # z'' = (u² + v² + x x'' + y y'')/L に代入
        nz = (g_ + gm * zd + (u_ * u_ + v_ * v_) / Lb - gm * zd) / (1 + (X_ * X_ + Y_ * Y_) / Lb**2)
        return [u_, v_, -X_ / Lb * nz - gm * u_, -Y_ / Lb * nz - gm * v_]
    return f


_, qc, _ = rk4(bowl(0.0), [0.1, 0.0, 0.0, 0.7], 1e-4, 30000)
check("総合1(3) 運動を追っても、a = 0.10 m・0.70 m/s なら円のまま、角速度 7.0 rad/s", abs(math.hypot(qc[0], qc[1]) - 0.1) < 1e-8 and abs(math.sin(math.atan2(qc[1], qc[0]) - 21.0)) < 1e-5 and math.cos(math.atan2(qc[1], qc[0]) - 21.0) > 0)
check("総合1(4) K = U = mga²/(2L)、E = mga²/L", zero(m * a**2 * (g / L) / 2 - m * g * a**2 / (2 * L)))
_, q0, qp = rk4(bowl(0.0), [0.1, 0.0, 0.0, 0.0], 1e-5, 200000, stop=lambda q: q[0] <= 0)
check("総合1(4) a = 0.10 m から静かにはなすと、底を通る速さ 0.70 m/s", abs(abs(q0[2]) - 0.70) < 1e-4)


def path_work(fr):
    """重力の仕事を、道を細かく切って足し合わせる"""
    n, tot = 20000, 0.0
    p = fr(0.0)
    for i in range(1, n + 1):
        q = fr(i / n)
        tot += -mb * g_ * (q[2] - p[2])
        p = q
    return tot


def on(s_, ph):
    return (s_ * math.cos(ph), s_ * math.sin(ph), s_ * s_ / (2 * Lb))


w1 = path_work(lambda u: on(0.1 + 0.1 * u, 0.0))
w2 = path_work(lambda u: on(0.1 + 0.1 * u + 0.05 * math.sin(3 * math.pi * u), 9 * u))
check("総合1(5) 重力の仕事は、まっすぐな道でも、うずまきの道でも −3mga²/(2L) = −7.35×10⁻³ J", close(w1, w2) and close(w1, -7.35e-3) and close(3 * mb * g_ * 0.01 / (2 * Lb), 7.35e-3))
xw, yw, Nw = (sp.Function(q)(t) for q in ("x_w", "y_w", "N_w"))
rw = sp.Matrix([xw, yw, (xw**2 + yw**2) / (2 * L)])
check("総合1(5) 面に沿うどんな道でも、N_z がどう変わっても、垂直抗力と速度の内積は0。dz/dt = (x x' + y y')/L",
      zero((Nw * sp.Matrix([-xw / L, -yw / L, 1])).dot(rw.diff(t))) and zero(rw[2].diff(t) - (xw * xw.diff(t) + yw * yw.diff(t)) / L))
check("総合1(5) E = 4.9×10⁻³ J、加えるエネルギー 3mga²/L = 1.47×10⁻² J（位置の分の2倍）", close(mb * g_ * 0.01 / Lb, 4.9e-3) and close(mb * g_ * (0.04 - 0.01) / Lb, 1.47e-2) and close(1.47e-2, 2 * 7.35e-3))
# (6)
ft = sp.Function("X_t")(t), sp.Function("Y_t")(t)
zq = (ft[0] ** 2 + ft[1] ** 2) / (2 * L)
xp, yp = ft[0].diff(t), ft[1].diff(t)
Az = sp.symbols("A_z")
expr = zq.diff(t, 2).subs({ft[0].diff(t, 2): -ft[0] / L * (g + Az), ft[1].diff(t, 2): -ft[1] / L * (g + Az)})
s2 = ft[0] ** 2 + ft[1] ** 2
check("総合1(6) (1 + s²/L²)z'' = v²/L − z'²/L − g s²/L²", zero((Az - expr) - ((1 + s2 / L**2) * Az - ((xp**2 + yp**2 + zq.diff(t) ** 2) / L - zq.diff(t) ** 2 / L - g * s2 / L**2))))
ok = True
for _ in range(300):
    X0, Y0, u0, w_ = (random.uniform(-0.15, 0.15), random.uniform(-0.15, 0.15), random.uniform(-0.7, 0.7), random.uniform(-0.7, 0.7))
    q = [X0, Y0, u0, w_]
    zd = (X0 * u0 + Y0 * w_) / Lb
    E = 0.5 * (u0 * u0 + w_ * w_ + zd * zd) + g_ * (X0 * X0 + Y0 * Y0) / (2 * Lb)
    d2 = 2 * Lb * E / g_
    for _ in range(40):
        dq = bowl(0.0)(0, q)
        zdd = (q[2] ** 2 + q[3] ** 2 + q[0] * dq[2] + q[1] * dq[3]) / Lb
        ok &= abs(zdd) <= g_ * d2 / Lb**2 + 1e-9 and q[0] ** 2 + q[1] ** 2 <= d2 + 1e-9
        ok &= abs(dq[2] + q[0] / Lb * (g_ + zdd)) < 1e-9 and abs(dq[3] + q[1] / Lb * (g_ + zdd)) < 1e-9
        _, q, _ = rk4(bowl(0.0), q, 1e-3, 20)
check("総合1(6) 乱数 300 通りの運動で s ≤ d、|z''| ≤ g d²/L²、x'' = −(x/L)(g + z'')", ok)
check("総合1(6) d = L/20 なら 1/400", close((1 / 20) ** 2, 1 / 400))
_, qe, _ = rk4(bowl(0.0), [0.004, 0.0, 0.0, 0.002 * 7], 2 * math.pi / 7 / 20000, 20000)
_, qh, _ = rk4(bowl(0.0), [0.004, 0.0, 0.0, 0.002 * 7], 2 * math.pi / 7 / 20000, 5000)
check("総合1(6) 底の近く（4 mm × 2 mm）の運動は、1周 2π√(L/g) の楕円", abs(qe[0] - 0.004) < 1e-5 and abs(qe[1]) < 1e-5 and abs(qh[0]) < 1e-5 and abs(qh[1] - 0.002) < 1e-5)
# (7)
gm = 1.0e-4 / mb
th_ = 2 * mb * math.log(2) / 1.0e-4
check("総合1(7) 半分になるのは 139 s（ln 2 = 0.693 でも）", rnd(th_, 139, 0) and rnd(2 * 0.010 * 0.693 / 1.0e-4, 139, 0))
_, qf, _ = rk4(bowl(gm), [0.10, 0.0, 0.0, 0.70], 5e-3, int(round(th_ / 5e-3)))
rf = math.hypot(qf[0], qf[1])
wf = (qf[0] * qf[3] - qf[1] * qf[2]) / rf**2
check(f"総合1(7) 抵抗つきの運動を追うと、139 s 後の半径 {rf:.4f} m（0.05 m）、角速度 {wf:.3f} rad/s、速さ {math.hypot(qf[2], qf[3]):.3f} m/s", abs(rf - 0.05) < 5e-4 and abs(wf - 7.0) < 0.05 and abs(math.hypot(qf[2], qf[3]) - 0.35) < 5e-3)
check("総合1(7) 1周で縮むのは 0.0045（0.45%）", rnd(1.0e-4 * 0.90 / (2 * mb), 0.0045, 4) and rnd((1 - math.exp(-gm / 2 * 2 * math.pi / 7)) * 100, 0.45, 2))
# (8)
hs = sp.Function("H")
sol = sp.dsolve(sp.Eq(hs(s).diff(s), om**2 * s / g), hs(s)).rhs
check("総合1(8) h' = ω²s/g の解は ω²s²/(2g) + 定数", zero(sol.diff(s) - om**2 * s / g) and zero((sol - om**2 * s**2 / (2 * g)).diff(s)))
hp_ = sp.symbols("h_p", positive=True)
check("総合1(8) (1, 0, h') × (0, 1, 0) = (−h', 0, 1)、s ω² = g h'", sp.Matrix([1, 0, hp_]).cross(sp.Matrix([0, 1, 0])) == sp.Matrix([-hp_, 0, 1]))
check("総合1(8) 円すい h = s：周期 2π√(s/g) は半径4倍で2倍", close(math.sqrt(4), 2))


def cone(_, q):
    # 円すい z = s の上の円運動：s'' = sφ'² − g/2 − s'... を直交座標で：N ∝ (−x/s, −y/s, 1)
    X_, Y_, u_, v_ = q
    s_ = math.hypot(X_, Y_)
    # z = s：z'' = (u² + v² − s'² )/s + (x x'' + y y'')/s、x'' = −(x/s)n、n = Nz/m = g + z''
    sd = (X_ * u_ + Y_ * v_) / s_
    n = (g_ + (u_ * u_ + v_ * v_ - sd * sd) / s_) / 2
    return [u_, v_, -X_ / s_ * n, -Y_ / s_ * n]


ok = True
for s0 in (0.1, 0.4):
    v_ = math.sqrt(g_ * s0)
    T_ = 2 * math.pi * math.sqrt(s0 / g_)
    _, q, _ = rk4(cone, [s0, 0.0, 0.0, v_], T_ / 20000, 20000)
    ok &= abs(q[0] - s0) < 1e-6 and abs(q[1]) < 1e-6
check("総合1(8) 円すいの上の運動を追うと、半径 0.1 m と 0.4 m で1周の時間が 1:2", ok)
check("総合1 確かめ a → 0 で N → mg。円運動は d² = 2a² で、右辺が0", zero(sp.limit(Nm, a, 0) - m * g) and zero((g * (2 * a**2 - a**2) / L) / L - g * a**2 / L**2))
check("総合1 誤り1 a = L：mg cos45° ≈ 0.71mg、√2 mg ≈ 1.41mg（半分）", rnd(math.cos(math.pi / 4), 0.71, 2) and rnd(math.sqrt(2), 1.41, 2) and close(math.sqrt(2) / 2, math.cos(math.pi / 4)))
check("総合1 誤り3 m ln2/b ≈ 69 s、E が 1/4 になるのは 139 s", rnd(mb * math.log(2) / 1.0e-4, 69, 0) and rnd(mb * math.log(4) / 1.0e-4, 139, 0))
check("総合1 図2 a = 0.75L：垂直抗力 (−0.75, 1)mg、合力は水平", close(0.75**2 + 1, 1.25**2))

sys.exit(0 if ok_all else 1)
