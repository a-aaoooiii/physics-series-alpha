#!/usr/bin/env python3
"""問題集 第23巻「電磁波Ⅰ」基本1〜10 の検算（甲）。
問題文・解説・確かめ・よくある誤り・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と数値（差分、運動を細かい刻みで追う計算、
数値積分）で確かめる。書式は問題集 第1巻と同じ（各行が OK か NG で始まる）。≈ の値は、丸める前の値を四捨五入して比べる。
使い方: python3 -B ja/problems/p23/checks/check_p23_kihon.py"""
import cmath
import math
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp

C, EPS, QE, ME, MU = 3.00e8, 8.85e-12, 1.60e-19, 9.11e-31, 1.26e-6
PI = math.pi
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, tol=1e-6):
    return abs(float(a) - float(b)) <= tol * max(1e-300, abs(float(b)))


def shown(exact, text):
    """解説の丸めた値 text（"2.8e7" のような文字列）が、丸める前の値 exact を同じけた数で四捨五入したものか"""
    t = Decimal(text)
    v = Decimal(repr(float(exact)))
    return v.quantize(Decimal((0, (1,), t.as_tuple().exponent)), rounding=ROUND_HALF_UP) == t


x, y, z, t = sp.symbols("x y z t", real=True)
c, k, w, E0 = sp.symbols("c k omega E_0", positive=True)


def div(F):
    return sp.diff(F[0], x) + sp.diff(F[1], y) + sp.diff(F[2], z)


def rot(F):
    return sp.Matrix([sp.diff(F[2], y) - sp.diff(F[1], z), sp.diff(F[0], z) - sp.diff(F[2], x), sp.diff(F[1], x) - sp.diff(F[0], y)])


def zero(e):
    return sp.simplify(sp.expand(sp.sympify(e).doit())) == 0


# ── 基本1　もしも変位電流がなかったら ─────────────────────
Fx, Fy, Fz = [sp.Function(n)(x, y, z, t) for n in ("Fx", "Fy", "Fz")]
F = sp.Matrix([Fx, Fy, Fz])
lap = F.applyfunc(lambda f: sum(sp.diff(f, q, 2) for q in (x, y, z)))
grad_div = sp.Matrix([sp.diff(div(F), q) for q in (x, y, z)])
check("基本1(1) 回転の回転の公式 rot rot E = ∇div E − ∇²E", all(zero(q) for q in rot(rot(F)) - (grad_div - lap)))
al, be = sp.Function("alpha")(t), sp.Function("beta")(t)
Eif = sp.Matrix([0, al * x + be, 0])
check("基本1(2) E_y = α(t)x + β(t) は ∂²E_y/∂x² = 0 の一般解（2つの積分定数）", sp.diff(Eif[1], x, 2) == 0
      and len(sp.dsolve(sp.Function("u")(x).diff(x, 2), sp.Function("u")(x)).rhs.free_symbols - {x}) == 2)
a_, b_ = sp.symbols("a_ b_", real=True)
check("基本1(2) α ≠ 0 なら x → ∞ で限りなく大きくなり、α = 0 なら遠くの値は β", sp.limit(sp.Symbol("p", positive=True) * x + b_, x, sp.oo) == sp.oo
      and sp.limit(0 * x + b_, x, sp.oo) == b_)
f = sp.Function("f")
Et, Bt = sp.Matrix([0, f(x - c * t), 0]), sp.Matrix([0, 0, f(x - c * t) / c])
check("基本1(2) 本当の法則：f(x − ct)、f(x − ct)/c は4つの式を満たす（f は一般の関数）", zero(div(Et)) and zero(div(Bt))
      and all(zero(q) for q in rot(Et) + sp.diff(Bt, t)) and all(zero(q) for q in rot(Bt) - sp.diff(Et, t) / c**2))
check("基本1(2) もしもの法則では rot B = −f'/c e_y が 0 でないので、解にならない", not zero(rot(Bt)[1]))
j1, j2 = EPS * 2 * PI * 5.0e14 * 1.0e3, EPS * 2 * PI * 50 * 1.0e3
check("基本1(3) 変位電流の密度 光 2.8e7、50 Hz 2.8e-6 A/m²、比 1e13", shown(j1, "2.8e7") and shown(j2, "2.8e-6") and close(j1 / j2, 1e13))
check("基本1(3) 1 m² で 2.8 μA、1 A の 36 万分の1、光は 1 A/mm² = 1.0e6 A/m² の 28 倍", shown(j2 * 1e6, "2.8") and shown(1 / j2 / 1e4, "36") and shown(j1 / 1e6, "28"))
s = sp.symbols("s", positive=True)
Es, Bs = sp.Matrix([0, f(x - c * t / sp.sqrt(s)), 0]), sp.Matrix([0, 0, sp.sqrt(s) * f(x - c * t / sp.sqrt(s)) / c])
check("基本1 確かめ 変位電流を s 倍にすると速さ c/√s の波が解", all(zero(q) for q in rot(Es) + sp.diff(Bs, t)) and all(zero(q) for q in rot(Bs) - s * sp.diff(Es, t) / c**2))
kk = 2 * PI * 5.0e14 / C
check("基本1 確かめ B0 = 3.3e-6 T、k = 1.05e7 rad/m、kB0 と μ0 j がどちらも約 35 T/m", shown(1e3 / C, "3.3e-6") and shown(kk, "1.05e7") and shown(kk * 1e3 / C, "35")
      and shown(MU * j1, "35") and shown(MU * 2.8e7, "35"))
check("基本1 誤り ω の代わりに f：4.4e6、4.4e-7 A/m²。比は 1e13 のまま、正しい値の 1/2π", shown(EPS * 5.0e14 * 1e3, "4.4e6") and shown(EPS * 50 * 1e3, "4.4e-7") and close(j1 / (EPS * 5e14 * 1e3), 2 * PI))

# ── 基本2　読み取れなかった電場の成分 ───────────────────────
a = sp.symbols("a", real=True)
ph = 6 * x + 8 * y - w * t
E2 = sp.Matrix([a, 3, 5]) * sp.cos(ph)
check("基本2(1) div E = −(6a + 24) sin θ から a = −4.0", zero(div(E2) + (6 * a + 24) * sp.sin(ph)) and sp.solve(6 * a + 24, a) == [-4])
kv, Ev = np.array([6.0, 8.0, 0]), np.array([-4.0, 3.0, 5.0])
om = C * np.linalg.norm(kv)
check("基本2(2) |k| = 10、ω = 3.0e9 rad/s、波長 0.63 m", np.linalg.norm(kv) == 10 and close(om, 3.0e9) and shown(2 * PI / 10, "0.63"))
B2 = np.cross(kv, Ev) / om
check("基本2(3) k×E0 = (40, −30, 50)、B0 = (1.33, −1.00, 1.67)e-8 T", np.allclose(np.cross(kv, Ev), [40, -30, 50]) and all(shown(v * 1e8, s_) for v, s_ in zip(B2, ("1.33", "-1.00", "1.67"))))
check("基本2(3) |E0| = 7.07、|E0|/c = |B0| = 2.36e-8 T、E0×(40,−30,50) = (300,400,0) = 50k", shown(np.linalg.norm(Ev), "7.07") and shown(np.linalg.norm(Ev) / C, "2.36e-8")
      and close(np.linalg.norm(B2), np.linalg.norm(Ev) / C) and np.allclose(np.cross(Ev, [40, -30, 50]), [300, 400, 0]))
E2s = E2.subs(a, -4)
B2s = sp.Matrix([40, -30, 50]) * sp.cos(ph) / w
check("基本2(3) 決めた E と B がマクスウェル方程式の解（ω = 10c）", zero(div(E2s)) and zero(div(B2s)) and all(zero(q) for q in rot(E2s) + sp.diff(B2s, t))
      and all(zero(q.subs(w, 10 * c)) for q in rot(B2s) - sp.diff(E2s, t) / c**2))
check("基本2(4) a = 0 なら div E = −24 sin θ、電荷密度の振幅 2.1e-10 C/m³", zero(div(E2.subs(a, 0)) + 24 * sp.sin(ph)) and shown(24 * EPS, "2.1e-10"))
check("基本2 確かめ 進む向きの成分 2.4 V/m、×10 rad/m = 24 V/m²", close(kv @ np.array([0, 3, 5]) / 10, 2.4) and close(2.4 * 10, 24))
bad = np.cross(kv, [4.0, 3.0, 5.0])
check("基本2 誤り a = +4.0 なら k×E0 = (40, −30, −14)、1.73e-8 T（2.36e-8 と合わない）", np.allclose(bad, [40, -30, -14]) and shown(np.linalg.norm(bad) / om, "1.73e-8"))
check("基本2 誤り |k| = 14 なら ω = 4.2e9 rad/s、1.68e-8 T", close(C * 14, 4.2e9) and shown(np.linalg.norm([40, -30, 50]) / 4.2e9, "1.68e-8"))
u1, u2 = np.array([-4, 3, 0]) / 5, np.array([0, 0, 1])
check("基本2 もう一歩 (−4,3,0)/5 の成分も z 成分も 5.0 V/m で、どちらも k に垂直", close(Ev @ u1, 5) and close(Ev @ u2, 5) and abs(u1 @ kv) < 1e-12 and u2 @ kv == 0 and abs(u1 @ u2) < 1e-12)

# ── 基本3　三角の形のまま進む電磁波 ─────────────────────────


def F3(zz):
    return np.interp(zz, [0, 2, 3], [0, 300, 0], left=0, right=0)


zs = np.linspace(-6, 12, 180001)
check("基本3(1) B の最大 1.0e-6 T は z = 2.0 m", close(F3(zs).max() / C, 1.0e-6) and close(zs[F3(zs).argmax()], 2.0))
ts = np.linspace(0, 30e-9, 300001)
Em = F3(6.0 - C * ts)
on = ts[Em > 1e-6]
check("基本3(2) z = 6.0 m：10 ns に始まり、13.3 ns に最大 300 V/m、20 ns に終わる", abs(on[0] - 10e-9) < 1e-12 and abs(on[-1] - 20e-9) < 1e-12
      and shown(ts[Em.argmax()] * 1e9, "13.3") and close(Em.max(), 300, 1e-4))
Bm = Em / C
dB = np.gradient(Bm, ts)
check("基本3(3) 測定器の ∂B/∂t：前の坂 +300 T/s、後ろの坂 −150 T/s（差分）", close(dB[np.argmin(abs(ts - 12e-9))], 300, 1e-4) and close(dB[np.argmin(abs(ts - 17e-9))], -150, 1e-4))
check("基本3(3) 坂の傾き −300、+150 V/m²。通る時間 3.33、6.67 ns。変化はどちらも 1.0e-6 T", close((0 - 300) / 1.0, -300) and close(300 / 2.0, 150)
      and shown(1.0 / C * 1e9, "3.33") and shown(2.0 / C * 1e9, "6.67") and close(300 * 1.0 / C, 1.0e-6) and close(150 * 2.0 / C, 1.0e-6)
      and shown(300 * 3.33e-9, "1.0e-6") and shown(150 * 6.67e-9, "1.0e-6"))
g_, f_ = sp.Function("g"), sp.Function("f")
Eg, Bg = f_(z - c * t) + g_(z + c * t), (f_(z - c * t) - g_(z + c * t)) / c
check("基本3(4) 問題文の一般の形が、残りの2つの法則を満たす", zero(sp.diff(Bg, t) + sp.diff(Eg, z)) and zero(-sp.diff(Bg, z) - sp.diff(Eg, t) / c**2))
# はじめ B = 0 の場を、差分（魔法の刻み c dt = dz）で 10 ns 進める
dz = 0.01
gz = np.arange(-8, 10 + dz / 2, dz)
Eg_ = F3(gz)
Bh = np.zeros(len(gz) - 1)  # 半分ずらした格子の cB
Bh -= 0.5 * np.diff(Eg_)
for _ in range(300):
    Eg_[1:-1] -= np.diff(Bh)
    Bh -= np.diff(Eg_)
Bmid = Bh[:-1] + 0.5 * np.diff(Eg_)[:-1]
an = (F3(gz - 3.0) + F3(gz + 3.0)) / 2
check("基本3(4) 差分で 10 ns 進めた E が、半分ずつの2つの三角形と一致", np.abs(Eg_ - an).max() < 1e-9 * 300 + 1e-6)
R, L = gz > 1.5, gz < 1.5
check("基本3(4) 頂点は 5.0 m と −1.0 m、高さ 150 V/m、右は 3.0〜6.0 m、左は −3.0〜0 m", close(gz[R][Eg_[R].argmax()], 5.0, 1e-6) and close(gz[L][Eg_[L].argmax()], -1.0, 1e-6)
      and close(Eg_[R].max(), 150) and close(Eg_[L].max(), 150) and abs(gz[Eg_ > 1e-6][0] + 3.0) < 0.02 and abs(gz[Eg_ > 1e-6][-1] - 6.0) < 0.02)
hz = gz[:-1] + dz / 2
check("基本3(4) 磁場は右で +0.50e-6 T、左で −0.50e-6 T", abs(Bh.max() / C - 0.50e-6) < 5e-9 and abs(Bh.min() / C + 0.50e-6) < 5e-9 and hz[Bh.argmax()] > 4 and hz[Bh.argmin()] < 0)
en0 = np.sum(F3(gz) ** 2) / 2
en1 = np.sum(an**2) / 2 + np.sum(((F3(gz - 3.0) - F3(gz + 3.0)) / 2) ** 2) / 2
check("基本3 確かめ 場のエネルギーは分かれる前と後で同じ（ε0F²/2 = 2×ε0F²/4）", close(en0, en1, 1e-9))
check("基本3 誤り 左へ進む磁場も正なら、t = 0 で B = F/c が残る", close((F3(1.0) / 2 + F3(1.0) / 2) / C, F3(1.0) / C) and F3(1.0) > 0)

# ── 基本4　暗くならない2つの光を見分ける ─────────────────────
th, phi = sp.symbols("theta phi", real=True)
plate = sp.diag(1, -sp.I)
pol = sp.Matrix([sp.cos(th), sp.sin(th)])


def inten(v):
    """複素振幅 v（2成分）の |v·p|²"""
    q = (v.T * pol)[0]
    return sp.simplify(sp.expand(q * sp.conjugate(q)))


circ = sp.Matrix([1, sp.I])
check("基本4 板なし：円偏光は θ によらず I/2（|E|² = 2）", zero(inten(circ) / 2 - sp.Rational(1, 2)))
circ2 = sp.Matrix([1, -sp.I])
check("基本4(1) (1, i) は板で (1, 1) になり 135° だけで消える。(1, −i) は (1, −1) になり 45° だけで消える", plate * circ == sp.Matrix([1, 1]) and plate * circ2 == sp.Matrix([1, -1])
      and [[d for d in range(180) if abs(complex((v[0] * math.cos(math.radians(d)) + v[1] * math.sin(math.radians(d))))) < 1e-12] for v in (plate * circ, plate * circ2)] == [[135], [45]])
check("基本4(1) (1, −i) が板と偏光板を通った強度は I cos²(θ+45°)。板なしなら θ によらず I/2", zero(sp.expand_trig(inten(plate * circ2) / 2 - sp.cos(th + sp.pi / 4) ** 2)) and zero(inten(circ2) / 2 - sp.Rational(1, 2)))
lin = sp.Matrix([sp.cos(phi), sp.sin(phi)])
av = lambda e: sp.simplify(sp.integrate(sp.expand(e), (phi, 0, 2 * sp.pi)) / (2 * sp.pi))  # noqa: E731
check("基本4(2) 角 φ の直線偏光：cos²φcos²θ + sin²φsin²θ。平均は板ありも板なしも 1/2", zero(inten(plate * lin) - (sp.cos(phi) ** 2 * sp.cos(th) ** 2 + sp.sin(phi) ** 2 * sp.sin(th) ** 2))
      and zero(av(inten(plate * lin)) - sp.Rational(1, 2)) and zero(av(inten(lin)) - sp.Rational(1, 2)))
i1, i2 = sp.symbols("i1 i2")
sol = sp.solve([i1 / 2 - 2, i1 / 2 + i2 - 8], [i1, i2])
check("基本4(3) 自然光 4.0、円偏光 6.0、板なし 5.0", sol == {i1: 4, i2: 6} and (sol[i1] + sol[i2]) / 2 == 5)
check("基本4 確かめ θ = 0 で I/2。最大 − 最小 = 円偏光、最小×2 = 自然光", close(math.cos(PI / 4) ** 2, 0.5) and 8 - 2 == 6 and 2 * 2 == 4)
check("基本4 誤り i をかけると、45° で消えるのは (1, i) のほうになる", sp.diag(1, sp.I) * circ == sp.Matrix([1, -1]) and zero(inten(sp.Matrix([1, -1])).subs(th, sp.pi / 4)))
check("基本4 誤り 自然光 2.0、円偏光 6.0 なら板なし 4.0", (2.0 + 6.0) / 2 == 4.0)
al4 = sp.symbols("alpha4", real=True)
plate_a = sp.diag(1, sp.exp(-sp.I * al4))
check("基本4 もう一歩 進める角 α なら (I/2)(1 − sin α sin 2θ)、自然光は α によらず 1/2", all(abs(complex((inten(plate_a * circ2) / 2 - (1 - sp.sin(al4) * sp.sin(2 * th)) / 2).subs({al4: p_, th: q_}).evalf())) < 1e-12 for p_ in (0.4, 1.1, 2.6) for q_ in (0.2, 1.0, 2.9))
      and all(abs(np.mean([abs(math.cos(u_) * math.cos(q_) + cmath.exp(-1j * p_) * math.sin(u_) * math.sin(q_)) ** 2 for u_ in np.linspace(0, 2 * PI, 720, endpoint=False)]) - 0.5) < 1e-12 for p_ in (0.4, 1.1, 2.6) for q_ in (0.2, 1.0, 2.9)))

# ── 基本5　光で支える薄い膜 ──────────────────────────────
Rs, Ts = sp.symbols("R T")
As = 1 - Rs - Ts
check("基本5(1) 1 − (−R + T) = 1 + R − T = A + 2R", zero(1 - (-Rs + Ts) - (1 + Rs - Ts)) and zero(As + 2 * Rs - (1 + Rs - Ts)))
W = 1.0e-3 * 9.8
I5 = W * C / (0.30 + 2 * 0.60)
check("基本5(2) A + 2R = 1.50、重さ 9.8e-3 N/m²、強度 1.96e6 → 2.0e6、熱 5.9e5 J", close(0.30 + 1.20, 1.5) and close(W, 9.8e-3) and shown(I5, "1.96e6") and shown(I5, "2.0e6") and shown(0.30 * I5, "5.9e5"))
check("基本5(3) c×重さ = 2.94e6。すべて反射 1.47e6 → 1.5e6、すべて吸収 2.94e6 → 2.9e6 W/m²", shown(W * C, "2.94e6") and shown(W * C / 2, "1.47e6") and shown(W * C / 2, "1.5e6") and shown(W * C, "2.9e6"))
p5 = lambda r_, t_: 1 + r_ - t_  # noqa: E731
check("基本5 確かめ 透明 0、鏡 2I/c、黒 I/c。(2) は太陽の光の約 1400 倍", (p5(0, 1), p5(1, 0), p5(0, 0)) == (0, 2, 1) and shown(I5 / 1.36e3 / 100, "14"))
check("基本5 誤り 2RI/c なら 2.45e6、(1−R−T)I/c なら 9.8e6（鏡で 0）", shown(W * C / 1.2, "2.45e6") and shown(W * C / 0.3, "9.8e6") and 1 - 1 - 0 == 0)
ps = 1.5 * 1.36e3 / C
check("基本5 もう一歩 圧力 6.8e-6 Pa、加速度 6.8e-3 m/s²、1日で約 590 m/s", shown(ps, "6.8e-6") and shown(ps / 1e-3, "6.8e-3") and shown(ps / 1e-3 * 86400 / 10, "59"))

# ── 基本6　太陽の光と電子 ────────────────────────────────
w0, w6, aB = 4.0e16, 3.6e15, 0.53e-10
E6 = 1.0e3  # 問題文で与える値
check("基本6 問題文の E0 = 1.0e3 V/m は、強度 1.36e3 W/m² の値と合う", shown(math.sqrt(2 * 1.36e3 / (C * EPS)), "1.0e3"))
X = QE * E6 / (ME * (w0**2 - w6**2))
X0 = QE * E6 / (ME * w0**2)
check("基本6(1) (ω/ω0)² = 0.0081、分数 1.008、誤差 0.8%", shown((w6 / w0) ** 2, "0.0081") and shown(1 / (1 - (w6 / w0) ** 2), "1.008") and shown((X / X0 - 1) * 100, "0.8"))
# 運動方程式を細かい刻みで追う（t = 0 で x = −X、v = 0 から始めると、揺れ続ける解だけになる）
n_ = 40000
dt = 4 * 2 * PI / w6 / n_
xx, vv, tt, big, vbig = -X, 0.0, 0.0, 0.0, 0.0
acc = lambda q, s_: -w0**2 * q - QE * E6 / ME * math.cos(w6 * s_)  # noqa: E731
for _ in range(n_):
    vv += 0.5 * dt * acc(xx, tt)
    xx += dt * vv
    tt += dt
    vv += 0.5 * dt * acc(xx, tt)
    big, vbig = max(big, abs(xx)), max(vbig, abs(vv))
check("基本6(1) 運動方程式を数値で追った振幅が eE0/(m(ω0²−ω²))、速さの振幅が ωX", close(big, X, 2e-3) and close(vbig, w6 * X, 2e-2))
check("基本6(2) 振幅 1.1e-19 m（E0 を丸めても同じ）、原子の 2.1e-9 倍", shown(X0, "1.1e-19") and shown(X, "1.1e-19") and shown(QE * 1e3 / (ME * w0**2), "1.1e-19") and shown(X0 / aB, "2.1e-9") and shown(1.1e-19 / aB, "2.1e-9"))
check("基本6(2) 地球の半径 6400 km に引きのばすと 1 cm あまり", 0.010 < 6.4e6 * X0 / aB < 0.015)
check("基本6(3) 速さ 4.0e-4 m/s、光速の 1.3e-12 倍。10^6 m/s なら 3e-3", shown(w6 * X0, "4.0e-4") and shown(w6 * 1.1e-19, "4.0e-4") and shown(w6 * X0 / C, "1.3e-12") and shown(1e6 / C, "3e-3"))
E10 = ME * w0**2 * 0.1 * aB / QE
I10 = C * EPS * E10**2 / 2
check("基本6(4) 電場 4.8e10 V/m、強度 3e18 W/m²、太陽の光の 2e15 倍", shown(E10, "4.8e10") and shown(I10, "3e18") and shown(C * EPS * 4.8e10**2 / 2, "3e18") and shown(I10 / 1.36e3, "2e15"))
Xa = 4 * PI * EPS * aB**3 * E6 / QE
w0m = math.sqrt(QE**2 / (4 * PI * EPS * aB**3 * ME))
check("基本6 確かめ 分極率の模型では 1.0e-19 m（6% ほど小さい。模型の ω0 = 4.12e16 は 3% 大きく、これを使えば一致）", shown(w0m / 1e16, "4.12") and shown((w0m / w0 - 1) * 100, "3") and shown(Xa, "1.0e-19") and 0.05 < 1 - Xa / X0 < 0.065
      and close(QE * E6 / (ME * (QE**2 / (4 * PI * EPS * aB**3 * ME))), Xa))
check("基本6 誤り 分母に ω：1.4e-17 m、100 倍以上", shown(QE * E6 / (ME * w6**2), "1.4e-17") and (w0 / w6) ** 2 > 100)
wrong = 1.36e3 * E10 / E6
check("基本6 誤り 強度を電場に比例：7e10 W/m²（E0 = 1.0e3、4.8e10 を使っても同じ）、10^7 分の1より小さい", shown(wrong, "7e10") and shown(1.36e3 * 4.8e10 / 1.0e3, "7e10") and wrong / I10 < 1e-7)

# ── 基本7　ガラスの板 ──────────────────────────────────
l0, d7, n7 = 500e-9, 1.0e-3, 1.50
check("基本7(1) 2000 個、3000 個、1000 個", close(d7 / l0, 2000) and close(n7 * d7 / l0, 3000) and close((n7 - 1) * d7 / l0, 1000))
check("基本7(1) 遅れ 1.67e-12 s、周期 1.67e-15 s、比 1000", shown((n7 - 1) * d7 / C, "1.67e-12") and shown(l0 / C, "1.67e-15") and close((n7 - 1) * d7 / C / (l0 / C), 1000))
check("基本7(2) 500 nm。それより薄い板では、山と谷は入れかわらない", close(l0 / (2 * (n7 - 1)), 500e-9) and all((n7 - 1) * q / l0 < 0.5 for q in np.linspace(0, 499e-9, 50)))
check("基本7(3) Δn = 5.0e-5、5.0 ℃", close(0.10 * l0 / d7, 5.0e-5) and close(5.0e-5 / 1.0e-5, 5.0))
E1, B1 = 1 / math.sqrt(n7), math.sqrt(n7)
check("基本7(4) 電場 0.82 倍、磁場 1.22 倍、波長 333 nm（2/3）、板の中は 1.5 個ぶん。強度は同じ", shown(E1, "0.82") and shown(B1, "1.22") and shown(500 / n7, "333") and close(500 / (500 / n7), 1.5) and close(n7 * E1**2, 1) and close(E1 * B1, 1))


def wave(q, amp):  # 図1 と同じ式（q は λ0 で測った位置）
    return math.sin(2 * PI * q) if q < 0 else amp * math.sin(2 * PI * n7 * q) if q <= 1 else math.sin(2 * PI * (q - 1) + 3 * PI)


check("基本7 図1 両方の面で0、板の後ろは板がないときの逆符号", abs(wave(1.0, E1)) < 1e-9 and abs(wave(1 + 1e-9, E1)) < 1e-6 and all(abs(wave(q, E1) + math.sin(2 * PI * q)) < 1e-9 for q in np.linspace(1.01, 3, 40)))
check("基本7 誤り nd/c = 5.0 ps（周期の 3000 倍）、真空 3.33 ps。167 nm の板の遅れは 0.17 個", shown(n7 * d7 / C * 1e12, "5.0") and shown(d7 / C * 1e12, "3.33") and close(n7 * d7 / l0, 3000) and shown(500 / n7 / 2, "167") and shown(0.5 * 167 / 500, "0.17"))
check("基本7 誤り 1.5×0.82² ≈ 1", shown(1.5 * 0.82**2, "1"))

# ── 基本8　電子は、光に遅れてついていく ─────────────────────
P0, gam, W0 = sp.symbols("P_0 gamma omega_0", positive=True)
wp = sp.symbols("omega_p", positive=True)
chi = wp**2 / (W0**2 - w**2 - sp.I * gam * w)
chi2 = wp**2 / ((W0**2 - w**2) ** 2 + gam**2 * w**2) * (W0**2 - w**2 + sp.I * gam * w)
check("基本8(1) 分母の共役をかけた形、tan φ = γω/(ω0² − ω²)", zero(sp.simplify(chi - chi2)))
arg = lambda q, g: cmath.phase(1 / (1 - q * q - 1j * g * q))  # noqa: E731
check("基本8(1) φ は ω ≪ ω0 で 0、ω0 で π/2、ω ≫ ω0 で π", arg(0.01, 0.01) < 2e-4 and close(arg(1.0, 0.01), PI / 2) and PI - arg(100, 0.01) < 2e-4)
# 強制振動を直接解いて、分極（−x に比例）の遅れを読む
g8, w8 = 0.2, 1.3
q, v, tt, dt = 0.0, 0.0, 0.0, 1e-3
rec = []
for i in range(200000):
    ac = lambda q_, v_, s_: -q_ - g8 * v_ - math.cos(w8 * s_)  # noqa: E731
    k1q, k1v = v, ac(q, v, tt)
    k2q, k2v = v + dt / 2 * k1v, ac(q + dt / 2 * k1q, v + dt / 2 * k1v, tt + dt / 2)
    q, v, tt = q + dt * k2q, v + dt * k2v, tt + dt
    if 100 < tt <= 200:  # はじめの揺れが消えたあと
        rec.append((tt, -q))
rec = np.array(rec)
M = np.c_[np.cos(w8 * rec[:, 0]), np.sin(w8 * rec[:, 0])]
cc, ss = np.linalg.lstsq(M, rec[:, 1], rcond=None)[0]
check("基本8(1) 運動方程式を数値で解いた分極の遅れが、χ の偏角と一致（ω = 1.3ω0、γ = 0.2ω0）", abs(math.atan2(ss, cc) - arg(w8, g8)) < 1e-3)
avg = sp.integrate(E0 * sp.cos(w * t) * sp.diff(P0 * sp.cos(w * t - phi), t), (t, 0, 2 * sp.pi / w)) * w / (2 * sp.pi)
check("基本8(2) 仕事率の平均 ωE0P0 sin φ/2、φ = 0、π で 0、φ = π/2 で最大", zero(sp.expand_trig(avg - w * E0 * P0 * sp.sin(phi) / 2)))
tau = np.linspace(0, 2 * PI, 100001)
pw = lambda p_: -np.cos(tau) * np.sin(tau - p_)  # noqa: E731
check("基本8(2) 図1 φ = π/2 では積がいつも 0 以上、φ = 0、π では、電場が負のあいだ（T/4〜3T/4）の前半と後半で仕事の符号が逆で、大きさは同じ", pw(PI / 2).min() > -1e-12
      and all(abs(pw(p_)[(tau > PI / 2) & (tau < PI)].mean() + pw(p_)[(tau > PI) & (tau < 3 * PI / 2)].mean()) < 1e-3 and abs(pw(p_)[(tau > PI / 2) & (tau < PI)].mean()) > 0.3 for p_ in (0, PI)))
root = float(sp.nsolve(1 - sp.Symbol("q") ** 2 - 0.10 * sp.Symbol("q"), 0.95))
check("基本8(3) γ = 0.10ω0 で ω = 0.951ω0（近似 0.950ω0）、そこで φ = π/4", shown(root, "0.951") and close(arg(root, 0.10), PI / 4))
g_s = 1e-4
q4 = -g_s / 2 + math.sqrt(1 + g_s**2 / 4)
X4, Xr = 1 / (1 - q4 * q4 - 1j * g_s * q4), 1 / (-1j * g_s)
check("基本8(3)(4) γ が小さいと ω0 − γ/2 に近づき、Re χ = Im χ、Im χ は共鳴の値の半分", close(1 - q4, g_s / 2, 1e-3) and close(X4.real, X4.imag, 1e-9) and close(X4.imag / Xr.imag, 0.5, 1e-3))
check("基本8(4) φ = π/4 で Im χ = ωp²/(2γω)", zero(sp.im(chi2.subs(W0, sp.sqrt(w**2 + gam * w))) - wp**2 / (2 * gam * w)))
g_t = 1e-7
nt = lambda q_: cmath.sqrt(1 + 1e-12 / (1 - q_ * q_ - 1j * g_t * q_))  # noqa: E731
check("基本8(4) 薄い気体の √(1+χ) の実部は、ω < ω0 で 1 より大きく、ω > ω0 で小さい", nt(0.999).real > 1 > nt(1.001).real)
check("基本8 誤り γ = 0.10ω0、ω = 2ω0：atan は −3.8°、正しくは 176°", shown(math.degrees(math.atan(0.2 / -3)), "-3.8") and shown(math.degrees(arg(2, 0.10)), "176"))

# ── 基本9　厚さで色あいが変わる液体 ─────────────────────────
kg, kr = 530e-9 / (4 * PI * 1.0e-3), 650e-9 / (4 * PI * 4.0e-3)
check("基本9(1) κ 緑 4.2e-5、赤 1.3e-5。その κ で強度が 1/e になる距離が 1.0、4.0 mm", shown(kg, "4.2e-5") and shown(kr, "1.3e-5") and close(math.exp(-kg * 2 * PI / 530e-9 * 1.0e-3) ** 2, math.exp(-1)) and close(math.exp(-kr * 2 * PI / 650e-9 * 4.0e-3) ** 2, math.exp(-1)))
G, Rr = lambda q_: 4 * math.exp(-q_), lambda q_: math.exp(-q_ / 4)  # noqa: E731
z9 = math.log(4) / 0.75
check("基本9(2) ln 4 = 1.39、交点 1.85 mm、そこで強度が等しい", shown(math.log(4), "1.39") and shown(z9, "1.85") and shown(1.39 / 0.75, "1.85") and close(G(z9), Rr(z9)))
check("基本9(3) e^3.75 = 42.5、比 11 倍、ln の差 2.36（図1 も）", shown(math.exp(3.75), "42.5") and shown(Rr(5) / G(5), "11") and shown(42.5 / 4, "11") and shown(math.log(Rr(5) / G(5)), "2.36") and shown(3.75 - 1.39, "2.36"))
check("基本9(4) 緑は 4 → 1.47 → 0.54、減る量 2.53、0.93", shown(G(1), "1.47") and shown(G(2), "0.54") and shown(4 - G(1), "2.53") and shown(G(1) - G(2), "0.93"))
check("基本9 確かめ 1.85 mm で緑も赤も 0.63。z → 0 で比 1/4", shown(G(1.85), "0.63") and shown(math.exp(-0.46), "0.63") and shown(Rr(1.85), "0.63") and close(Rr(0) / G(0), 0.25))
check("基本9 誤り λ/(2πL) なら緑 8.4e-5、1.0 mm で 1/e²", shown(530e-9 / (2 * PI * 1e-3), "8.4e-5") and close(math.exp(-2 * 530e-9 / (2 * PI * 1e-3) * 2 * PI / 530e-9 * 1e-3), math.exp(-2)))
check("基本9 誤り 2 mm で 5.06 減ると負になる", shown(2 * 2.53, "5.06") and 4 - 5.06 < 0)

# ── 基本10　接線で読む群屈折率 ────────────────────────────
lam, lam1 = sp.symbols("lambda lambda_1", positive=True)
nf = sp.Function("n")
tang = nf(lam1) + sp.diff(nf(lam1), lam1) * (lam - lam1)
check("基本10(1) 接線の λ = 0 の高さ = n − λ dn/dλ", zero(tang.subs(lam, 0) - (nf(lam1) - lam1 * sp.diff(nf(lam1), lam1))))
nw = sp.Function("n")
wl = 2 * sp.pi * c / lam
A, B = sp.symbols("A B", positive=True)
nn = A + B * w**2 / (2 * sp.pi * c) ** 2
check("基本10 式 n − λ dn/dλ が c dk/dω と一致（n = A + B/λ² で）", zero((c * sp.diff(nn * w / c, w)).subs(w, wl) - (A + B / lam**2 - lam * sp.diff(A + B / lam**2, lam))))
s10 = (1.3323 - 1.3360) / 100
ng = 1.3339 - 550 * s10
check("基本10(2) 傾き −3.7e-5、0.02035、群屈折率 1.354、比 0.985（98.5%）", shown(s10, "-3.7e-5") and close(550 * 3.7e-5, 0.02035) and shown(ng, "1.354") and shown(1.3339 / ng, "0.985") and shown(1.3339 / 1.354, "0.985"))
check("基本10 確かめ 片側の傾き −4.2e-5、−3.2e-5、平均 −3.7e-5", shown((1.3339 - 1.3360) / 50, "-4.2e-5") and shown((1.3323 - 1.3339) / 50, "-3.2e-5") and close(((1.3339 - 1.3360) / 50 + (1.3323 - 1.3339) / 50) / 2, s10))
worst = max(abs((1.3339 + e1) - 550 * ((1.3323 + e2) - (1.3360 + e3)) / 100 - ng) for e1 in (-5e-5, 5e-5) for e2 in (-5e-5, 5e-5) for e3 in (-5e-5, 5e-5))
check("基本10 確かめ 読みが 0.00005 ずれると、群屈折率は最大 0.0006 ずれる", shown(worst, "0.0006"))
om_ = lambda q_: q_ - 0.18 * q_ * q_  # noqa: E731  図1(b) の曲線
ks = np.linspace(0.05, 2.0, 400)
check("基本10(3) 図1(b) の曲線は正常分散（ω/k が減り、ω は増える）で、接線の傾きが ω/k より小さい", np.all(np.diff(om_(ks) / ks) < 0) and np.all(np.diff(om_(ks)) > 0) and np.all(1 - 0.36 * ks < om_(ks) / ks))
check("基本10(3) 手前では曲線が直線より上、先では下（k1 = 1.4）", np.all((om_(ks) - ks * om_(1.4) / 1.4)[ks < 1.39] > 0) and np.all((om_(ks) - ks * om_(1.4) / 1.4)[ks > 1.41] < 0))
check("基本10 図1(a) 接線の切片は A + 3B/λ1²", close(0.6 + 0.16 / 0.36 + 0.6 * 2 * 0.16 / 0.216, 0.6 + 3 * 0.16 / 0.36))
check("基本10 誤り 左端 500 nm での高さ 1.336、符号の誤り 1.314", shown(1.3339 + 50 * 3.7e-5, "1.336") and shown(1.3339 - 550 * 3.7e-5, "1.314"))
check("基本10 もう一歩 dn_g/dλ = −λ d²n/dλ²（曲線がまっすぐなら n_g は変わらない）", zero(sp.diff(nf(lam) - lam * sp.diff(nf(lam), lam), lam) + lam * sp.diff(nf(lam), lam, 2)))

print("すべて OK" if ok_all else "NG があります")
raise SystemExit(0 if ok_all else 1)
