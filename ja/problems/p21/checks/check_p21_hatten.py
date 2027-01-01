#!/usr/bin/env python3
"""問題集 第21巻「マクスウェル方程式の完成」発展1〜5・総合1〜2 の検算（丙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・もう一歩・図の中の数値を、解説の式をなぞらずに確かめる。
式は SymPy で、値は数値（数値積分、時間を刻んで追う計算、乱数の抜き取り）で確かめる。
使い方: python3 -B ja/problems/p21/checks/check_p21_hatten.py   （各行が OK なら合格）"""
import math
import random
import sys

import numpy as np
import sympy as sp
from scipy import integrate, optimize, special

random.seed(20261225)
np.random.seed(20261225)
ok_all = True

MU0 = 1.25663706e-6
EPS0 = 8.8541878e-12
C = 1 / math.sqrt(MU0 * EPS0)


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, rel=1e-6, ab=0.0):
    return abs(float(a) - float(b)) <= max(ab, rel * abs(float(b)))


def sig(v, n):
    """丸める前の値 v を、有効数字 n 桁に四捨五入する。"""
    return float(f"{float(v):.{n - 1}e}")


def r2(v, shown):
    """v を有効数字2桁に四捨五入すると shown になるか。"""
    return close(sig(v, 2), shown, 1e-9)


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


def vzero(v):
    return all(sp.simplify(sp.expand(e)) == 0 for e in v)


x, y, z, t = sp.symbols("x y z t", real=True)
s, r, a, b, d, w, n, g, al, I0 = sp.symbols("s r a b d w n g alpha I0", positive=True)
mu0, eps0 = sp.symbols("mu0 epsilon0", positive=True)
c = 1 / sp.sqrt(mu0 * eps0)
q, I, V, v, lam, om, E0 = sp.symbols("q I V v lambda omega E0", positive=True)
X = (x, y, z)
ez = sp.Matrix([0, 0, 1])


def grad(f):
    return sp.Matrix([sp.diff(f, k) for k in X])


def div(F):
    return sum(sp.diff(F[i], X[i]) for i in range(3))


def rot(F):
    return sp.Matrix([sp.diff(F[2], y) - sp.diff(F[1], z), sp.diff(F[0], z) - sp.diff(F[2], x), sp.diff(F[1], x) - sp.diff(F[0], y)])


# ══ 発展1　磁場のない場所を、エネルギーはどう渡るか ══════════════════
It = I0 + al * t
K = -g * mu0 * n * al * a**2 / (2 * b)
B1, B2 = mu0 * (n * It + K), mu0 * K
Ein, Eout = -mu0 * n * al * s / 2, -mu0 * n * al * a**2 / (2 * s)
# デカルト座標で、4つの式を場所ごとに確かめる
rho_ = sp.sqrt(x**2 + y**2)
ephi = sp.Matrix([-y, x, 0]) / rho_
for nm, Ef, Bf in (("ソレノイドの中", Ein, B1), ("すき間", Eout, B2), ("管の外", Eout, sp.Integer(0))):
    Ec = (Ef.subs(s, rho_) * ephi)
    Bc = Bf * ez
    check(f"発展1 (1) {nm}：rot E = −∂B/∂t、div E = 0、rot B = μ0ε0∂E/∂t（= 0）",
          vzero(rot(Ec) + sp.diff(Bc, t)) and zero(div(Ec)) and vzero(rot(Bc) - mu0 * eps0 * sp.diff(Ec, t)) and sp.diff(Ef, t) == 0)
check("発展1 (1) 管の面電流 K = g E(b)、s = b での磁場の跳び μ0K、s = a での跳び μ0nI、E は s = a でつながる",
      zero(g * Eout.subs(s, b) - K) and zero(B2 - 0 - mu0 * K) and zero(B1 - B2 - mu0 * n * It) and zero(Ein.subs(s, a) - Eout.subs(s, a)))
es_ = sp.Matrix([x, y, 0]) / rho_
check("発展1 (2) e_φ×e_z = e_s", vzero(ephi.cross(ez) - es_))
Sgap = Eout * B2 / mu0
heat = 2 * sp.pi * b * K * Eout.subs(s, b)
check("発展1 (2) 2πs S_s = −πμ0nαa²K で、s によらず、管の熱 2πb K E(b) に等しい",
      zero(2 * sp.pi * s * Sgap + sp.pi * mu0 * n * al * a**2 * K) and zero(2 * sp.pi * s * Sgap - heat))
check("発展1 (2) その値は πg(μ0nαa²)²/(2b)（正）", zero(heat - sp.pi * g * (mu0 * n * al * a**2) ** 2 / (2 * b)))
Pw = -2 * sp.pi * a * n * It * Ein.subs(s, a)
check("発展1 (3) 電源の仕事率（長さあたり）πa²μ0n²αI", zero(Pw - sp.pi * a**2 * mu0 * n**2 * al * It))
Uin = sp.pi * a**2 * B1**2 / (2 * mu0)
inn = -2 * sp.pi * a * Ein.subs(s, a) * B1 / mu0
outf = 2 * sp.pi * a * Ein.subs(s, a) * B2 / mu0
check("発展1 (3) 内側へ πa²μ0nα(nI+K) = dU_in/dt", zero(inn - sp.pi * a**2 * mu0 * n * al * (n * It + K)) and zero(inn - sp.diff(Uin, t)))
check("発展1 (3) 外側へ −πa²μ0nαK = 管の熱、和が電源の仕事率", zero(outf - heat) and zero(inn + outf - Pw))
m0, n1, al1, a1, b1, g1 = 1.257e-6, 1.0e3, 1.0e3, 0.020, 0.040, 6.0e4
emf1 = m0 * n1 * al1 * math.pi * a1**2
K1 = g1 * emf1 / (2 * math.pi * b1)
check("発展1 数値 起電力 1.6e-3 V、|K| = 3.8e2 A/m、すき間の磁場 4.7e-4 T、熱 0.60 W/m",
      r2(emf1, 1.6e-3) and r2(K1, 3.8e2) and r2(m0 * K1, 4.7e-4) and r2(emf1 * K1, 0.60))
check("発展1 数値 (2) の式 πg(μ0nαa²)²/(2b) も 0.60 W/m", close(math.pi * g1 * (m0 * n1 * al1 * a1**2) ** 2 / (2 * b1), emf1 * K1))
check("発展1 極限 g→0 で K も熱も0、電源の仕事率は中の磁場のエネルギーの増え方に一致",
      zero(sp.limit(K, g, 0)) and zero(sp.limit(heat, g, 0)) and zero(sp.limit(sp.diff(Uin, t), g, 0) - Pw))
Kbad = g1 * m0 * n1 * al1 * b1 / 2
check("発展1 誤り E(b) = −μ0nαb/2：K が b²/a² = 4 倍の 1.5e3 A/m", close(Kbad / K1, 4) and r2(Kbad, 1.5e3))
check("発展1 誤り そのとき（E ∝ s）2πs S_s は s によって変わる", not zero(sp.diff(s * (-mu0 * n * al * s / 2) * K, s)))
Ubad = sp.pi * a**2 * (mu0 * n * It) ** 2 / (2 * mu0)
check("発展1 誤り B = μ0nI のまま：増える割合だけで電源の仕事率を使いきる", zero(sp.diff(Ubad, t) - Pw))
# 管の電流が落ち着くまで：2πbK/g = −d/dt[πa²μ0nI + πb²μ0K] を時間で追う
tau1 = m0 * g1 * b1 / 2
sol = integrate.solve_ivp(lambda tt, k: [(-(emf1) - 2 * math.pi * b1 * k[0] / g1) / (math.pi * b1**2 * m0)], (0, 12 * tau1), [0.0], rtol=1e-10, atol=1e-9, dense_output=True)
check("発展1 もう一歩 落ち着くまでの目安 μ0gb/2 = 1.5e-3 s、時間を追うと K はこの時定数で −3.8e2 A/m に近づく",
      r2(tau1, 1.5e-3) and close(sol.y[0][-1], -K1, 1e-4) and close(sol.sol(tau1)[0], -K1 * (1 - math.exp(-1)), 1e-6))
check("発展1 もう一歩 S_s = g E(b) E(s) は α の符号によらず正", zero(Sgap - g * Eout.subs(s, b) * Eout))

# ══ 発展2　止まった電荷とソレノイドの、場の運動量 ══════════
f = sp.Function("f")(x, y, z)
Bv = sp.Matrix([sp.Function(k)(x, y, z) for k in ("Bx", "By", "Bz")])
check("発展2 (1) rot(φB) = φ rot B + ∇φ×B", vzero(rot(f * Bv) - f * rot(Bv) - grad(f).cross(Bv)))
check("発展2 (1) (rot F)_x = div(0, F_z, −F_y)", zero(rot(Bv)[0] - div(sp.Matrix([0, Bv[2], -Bv[1]]))))
# 3つの積分を数値で：半径 0.3 の円電流（少し太らせた輪は使わず、線の輪）と、軸の外に置いた点電荷。場の積分は、球対称に広げた電荷（一様な球）で特異点をならす
ring_R = 0.30


def A_loop(rh, zz):
    """円電流（I = 1、μ0 = 1）の A_φ（楕円積分）。"""
    k2 = 4 * ring_R * rh / ((ring_R + rh) ** 2 + zz**2)
    k = np.sqrt(k2)
    return (1 / (np.pi * k)) * np.sqrt(ring_R / rh) * ((1 - k2 / 2) * special.ellipk(k2) - special.ellipe(k2))


th = np.linspace(0, 2 * math.pi, 4001)[:-1]
ring = np.stack([ring_R * np.cos(th), ring_R * np.sin(th), 0 * th], 1)
dl = np.stack([-np.sin(th), np.cos(th), 0 * th], 1) * ring_R * (2 * math.pi / len(th))
pos = np.array([0.8, 0.0, 0.25])
phiJ = (dl / np.linalg.norm(ring - pos, axis=1)[:, None]).sum(0) / (4 * math.pi)  # μ0/(4π) ∮ q I dl/|r−r'|（μ0 = q = I = 1）
check("発展2 (1) (1/c²)∫φJ dV = ∫ρA dV（円電流と点電荷、線の和と楕円積分）", np.allclose(phiJ, [0, A_loop(0.8, 0.25), 0], atol=1e-9))
# ∫ε0 E×B dV = qA を、ソレノイドの磁場（中だけ一様）と点電荷で直接数値積分（z は解析的でなく有限の長さで足す）
s0, a0, q0, Bz0 = 0.050, 0.020, 1.0e-6, 1.0


def Ex_line(rh, tt, Lz):
    """点電荷 q（(s0,0,0)）の電場の x・y 成分を z = −Lz〜Lz で足したもの（数値）。"""
    dx, dy = rh * math.cos(tt) - s0, rh * math.sin(tt)
    l2 = dx * dx + dy * dy
    fac = integrate.quad(lambda u: 1 / (l2 + math.sinh(u) ** 2 * l2) ** 1.5 * math.cosh(u) * math.sqrt(l2), -math.asinh(Lz / math.sqrt(l2)), math.asinh(Lz / math.sqrt(l2)))[0]
    return q0 / (4 * math.pi * EPS0) * fac * dx


check("発展2 (2) ∫ℓdz/(ℓ²+z²)^{3/2} = 2/ℓ", close(integrate.quad(lambda zz: 0.03 / (0.03**2 + zz**2) ** 1.5, -np.inf, np.inf)[0], 2 / 0.03, 1e-6))
rg, rw = np.polynomial.legendre.leggauss(24)
rr = a0 * (rg + 1) / 2
tt = 2 * math.pi * (np.arange(48) + 0.5) / 48
Sx = sum(rw[i] * a0 / 2 * rr[i] * (2 * math.pi / 48) * Ex_line(rr[i], tj, 200.0) for i in range(24) for tj in tt)
Phi0 = math.pi * a0**2 * Bz0
Py = EPS0 * (-Sx) * Bz0  # (E×B)_y = −E_x B_z
check("発展2 (2) ソレノイドの中で ε0E×B を直接足すと、+e_y の向きに qΦ/(2πs0)", close(Py, q0 * Phi0 / (2 * math.pi * s0), 1e-5))
check("発展2 (2) 断面の和 ∫E_⊥dV = −qπa²/(2πε0 s0) e_x", close(Sx, -q0 * math.pi * a0**2 / (2 * math.pi * EPS0 * s0), 1e-5))
Aout = sp.Symbol("Phi", positive=True) / (2 * sp.pi * rho_) * ephi
check("発展2 (2) 外の A = Φ/(2πs) e_φ は rot A = 0、div A = 0（クーロンゲージ）", vzero(rot(Aout)) and zero(div(Aout)))
Lh_ = 100 * s0  # 有限の長さ（半分の長さが s0 の100倍）のソレノイド。面電流 K = B/μ0 を、∮cosβ dβ/R と z で足す
bt_ = 2 * math.pi * (np.arange(400) + 0.5) / 400
Afin = Bz0 * a0 / (4 * math.pi) * sum(math.cos(b_) * 2 * math.asinh(Lh_ / math.sqrt(s0**2 + a0**2 - 2 * s0 * a0 * math.cos(b_))) for b_ in bt_) * (2 * math.pi / 400)
check("発展2 (2) 長さが有限でも、s0 よりずっと長ければ、まん中の A は Φ/(2πs0) とみなせる（ずれは1万分の1より小さい）", close(Afin, Phi0 / (2 * math.pi * s0), 1e-4))
check("発展2 (2) 向き：e_x×e_z = −e_y", sp.Matrix([1, 0, 0]).cross(ez) == sp.Matrix([0, -1, 0]))
# (3) 磁束を適当な形で0にして、力積を時間で足す
imp = integrate.quad(lambda u: -q0 / (2 * math.pi * s0) * (Phi0 * (-3 * (1 - u) ** 2)), 0, 1)[0]
check("発展2 (3) 磁束を (1−t)³ の形で0にしても、力積は +qΦ/(2πs0)", close(imp, q0 * Phi0 / (2 * math.pi * s0), 1e-9))
A0_ = a0**2 * Bz0 / (2 * s0)
check("発展2 数値 A = 4.0e-3 T·m、P = 4.0e-9 N·s、1.0 g なら 4.0e-6 m/s", close(A0_, 4.0e-3) and close(q0 * A0_, 4.0e-9) and close(q0 * A0_ / 1.0e-3, 4.0e-6))
check("発展2 極限 s0 → a で qaB/2（中の A = Bs/2 とつながる）", close(q0 * math.pi * a0**2 / (2 * math.pi * a0), q0 * a0 / 2))
bad2 = q0 * Bz0 * s0 / 2
check("発展2 誤り 中の式 Bs/2：2.5e-8 N·s で、正しい値の約6倍（6.25 倍）", close(bad2, 2.5e-8) and close(bad2 / (q0 * A0_), 6.25))

# ══ 発展3　縮む帯電円筒は、なぜ回りだすのか ══════════════════════
A1, A2, Bs = sp.symbols("a1 a2 B", positive=True)
R_ = sp.Function("R", positive=True)(t)
B_ = sp.Function("B", positive=True)(t)
Lf = sp.integrate(s * (-(eps0 * lam / (2 * sp.pi * eps0 * s) * Bs)) * 2 * sp.pi * s, (s, A1, b))
check("発展3 (1) 場の角運動量 −λB(b²−a1²)/2", zero(Lf + lam * Bs * (b**2 - A1**2) / 2))
check("発展3 (1) 密度の z 成分 −λB/(2π) は場所によらない", zero(sp.diff(s * (-(lam * Bs) / (2 * sp.pi * s)), s)))
check("発展3 (1) e_s×e_z = −e_φ、e_s×e_φ = e_z", vzero(es_.cross(ez) + ephi) and vzero(es_.cross(ephi) - ez))
tq = (R_ * es_).cross(lam * (sp.diff(R_, t) * es_).cross(Bs * ez))
check("発展3 (2) 磁場の力のトルク −λBR dR/dt = −d(λBR²/2)/dt", zero(tq[2] + lam * Bs * R_ * sp.diff(R_, t)) and zero(tq[2] + sp.diff(lam * Bs * R_**2 / 2, t)))
Om = sp.symbols("v_phi", real=True)
check("発展3 (2) 回る速度の磁場の力は e_s の向きでトルク0", vzero((Om * ephi).cross(Bs * ez) - Om * Bs * es_))
Lin = lam * Bs * (A1**2 - A2**2) / 2
check("発展3 (2) 円筒が得た分と、場の角運動量の減った分が等しい", zero(Lf.subs(A1, A2) - Lf + Lin))
Efar = -s / 2 * sp.diff(B_, t)
check("発展3 (3) 一様な磁場を弱める電場 E_φ = −(s/2)dB/dt（rot E = −∂B/∂t）", vzero(rot(Efar.subs(s, rho_) * ephi) + sp.diff(B_ * ez, t)))
tq2 = -lam * B_ * R_ * sp.diff(R_, t) + R_ * lam * Efar.subs(s, R_)
check("発展3 (3) 2つのトルクの和 = −d(λBR²/2)/dt（順番によらない）", zero(tq2 + sp.diff(lam * B_ * R_**2 / 2, t)))
check("発展3 (3) 内側 λBa1²/2、外側 −λBb²/2 の和 = はじめの場の角運動量", zero(Lin + lam * Bs * A2**2 / 2 - lam * Bs * A1**2 / 2) and zero(lam * Bs * A1**2 / 2 - lam * Bs * b**2 / 2 - Lf))
L_, B0_, a1_, b_, a2_ = 1.0e-6, 1.0, 0.10, 0.20, 0.050


def final_L(Rf, Bf):
    """0〜1 の時間で R(t)、B(t) を動かし、内側の円筒が受けるトルクを数値で足す。"""
    N = 20000
    h = 1.0 / N
    L = 0.0
    for i in range(N):
        tm = (i + 0.5) * h
        Rm, Bm = Rf(tm), Bf(tm)
        dR = (Rf(tm + h / 2) - Rf(tm - h / 2)) / h
        dB = (Bf(tm + h / 2) - Bf(tm - h / 2)) / h
        L += h * (-L_ * Bm * Rm * dR - L_ * Rm**2 / 2 * dB)
    return L


ramp = lambda u: min(1.0, max(0.0, u))
orders = (
    (lambda u: a1_ + (a2_ - a1_) * ramp(2 * u), lambda u: B0_ * (1 - ramp(2 * u - 1))),   # 縮めてから磁場を切る
    (lambda u: a1_ + (a2_ - a1_) * ramp(2 * u - 1), lambda u: B0_ * (1 - ramp(2 * u))),   # 磁場を切ってから縮める
    (lambda u: a1_ + (a2_ - a1_) * ramp(u) ** 2, lambda u: B0_ * (1 - ramp(u)) ** 1.5),   # 同時に
)
check("発展3 (3) 3通りの順番で、数値で足しても内側は 5.0e-9 N·s", all(close(final_L(*o), 5.0e-9, 1e-5) for o in orders))
check("発展3 数値 はじめの場 −1.5e-8、縮むとき 3.75e-9、切るとき 1.25e-9、外側 −2.0e-8、和 −1.5e-8",
      close(-L_ * B0_ * (b_**2 - a1_**2) / 2, -1.5e-8) and close(L_ * (a1_**2 - a2_**2) / 2, 3.75e-9)
      and close(L_ * a2_**2 / 2, 1.25e-9) and close(-L_ * b_**2 / 2, -2.0e-8) and close(5.0e-9 - 2.0e-8, -1.5e-8))
check("発展3 極限 b→a1 で L_f = 0、a2→a1 で (2) は0", zero(Lf.subs(b, A1)) and zero(Lin.subs(A2, A1)))
check("発展3 誤り 軸から b まで足すと −λBb²/2 で a1 によらない（縮んでも変わらない）", zero(sp.diff(-lam * Bs * b**2 / 2, A1)))
check("発展3 誤り λBa2²/2 だけだと、a2 ≠ a1 では和が L_f に合わない", not zero(lam * Bs * A2**2 / 2 - lam * Bs * b**2 / 2 - Lf)
      and zero((lam * Bs * A2**2 / 2 - lam * Bs * b**2 / 2 - Lf).subs(A2, A1)))
check("発展3 もう一歩 A_φ = Bs/2 で λR A_φ(R) = λBR²/2", vzero(rot(Bs * rho_ / 2 * ephi) - Bs * ez) and zero(lam * s * (Bs * s / 2) - lam * Bs * s**2 / 2))

# ══ 発展4　閉じた缶の中で、振動し続ける場 ══════════════════════════
J0c, J1c = special.j0, special.j1
kk = sp.symbols("k", positive=True)
M = 9
ser = sum((-1) ** m * (kk * s / 2) ** (2 * m) / sp.factorial(m) ** 2 for m in range(M))
res = sp.expand(sp.diff(s * sp.diff(ser, s), s) + kk**2 * s * ser)
check("発展4 (1) 級数は (s f')' = −(ω/c)² s f を満たす（残りは最後の項だけ）", zero(res - kk**2 * s * (-1) ** (M - 1) * (kk * s / 2) ** (2 * (M - 1)) / sp.factorial(M - 1) ** 2))
fs = sp.Function("f")(s)
Ez = E0 * fs * sp.cos(om * t)
Bp = E0 / om * sp.diff(fs, s) * sp.sin(om * t)
check("発展4 (1) ∂E_z/∂s = ∂B_φ/∂t、t = 0 で B_φ = 0", zero(sp.diff(Ez, s) - sp.diff(Bp, t)) and Bp.subs(t, 0) == 0)
check("発展4 (1) ∂(sB_φ)/∂s = (s/c²)∂E_z/∂t は (s f')' = −(ω/c)² s f と同じ",
      zero(sp.diff(s * Bp, s) - s * mu0 * eps0 * sp.diff(Ez, t) - E0 / om * sp.sin(om * t) * (sp.diff(s * sp.diff(fs, s), s) + om**2 * mu0 * eps0 * s * fs)))
check("発展4 (1) デカルト座標で：E = E_z(s,t)e_z の回転は −∂E_z/∂s e_φ、発散は0",
      vzero((rot(sp.sin(rho_) * ez) + sp.cos(rho_) * ephi)) and zero(div(sp.sin(rho_) * ez)) and zero(div(sp.sin(rho_) * ephi)))


def F(yv, m=30):
    return sum((-1) ** i * yv**i / math.factorial(i) ** 2 for i in range(m))


def dF(yv, m=30):
    return sum((-1) ** i * i * yv ** (i - 1) / math.factorial(i) ** 2 for i in range(1, m))


check("発展4 (2) F(1) ≈ 0.224、F(2) ≈ −0.197、F(1.4) ≈ +0.020、F(1.5) ≈ −0.023",
      round(F(1), 3) == 0.224 and round(F(2), 3) == -0.197 and round(F(1.4), 3) == 0.020 and round(F(1.5), 3) == -0.023)
terms14 = [1.4**i / math.factorial(i) ** 2 for i in range(6)]
terms15 = [1.5**i / math.factorial(i) ** 2 for i in range(6)]
check("発展4 (2) 項の値（1.4：0.49、0.0762、0.0067、0.0004。1.5：0.5625、0.0938、0.0088、0.0005）",
      [round(v_, 4) for v_ in terms14] == [1.0, 1.4, 0.49, 0.0762, 0.0067, 0.0004] and [round(v_, 4) for v_ in terms15] == [1.0, 1.5, 0.5625, 0.0938, 0.0088, 0.0005])
check("発展4 (2) F(1) の項 0.25、0.028、0.002", close(1 / 4, 0.25) and round(1 / 36, 3) == 0.028 and round(1 / 576, 3) == 0.002)
check("発展4 (2) m = 6 の項 1.5^6/720² ≈ 2e-5", close(sig(1.5**6 / 720**2, 1), 2e-5))
ys = np.linspace(0.001, 1.999, 2000)
check("発展4 (2) 0 < y < 2 で F′ < −1 + y/2 < 0（F は減り続ける）", all(dF(v_) < -1 + v_ / 2 < 0 for v_ in ys))
check("発展4 (2) F′ は、1項めまでの値 −1 と2項めまでの値 −1 + y/2 のあいだ。もっと先でも、続く2つの部分和のあいだ",
      all(-1 < dF(v_) < -1 + v_ / 2 for v_ in ys) and all((dF(v_, m_) - dF(v_)) * (dF(v_, m_ + 1) - dF(v_)) < 0 for v_ in (0.5, 1.0, 1.9) for m_ in range(2, 9)))
check("発展4 (2) F′ の項の大きさは 1、y/2、y²/12、y³/144", all(close(k_ / math.factorial(k_) ** 2, v_) for k_, v_ in ((1, 1), (2, 1 / 2), (3, 1 / 12), (4, 1 / 144))))
root = optimize.brentq(F, 1.4, 1.5)
j01 = 2 * math.sqrt(root)
check("発展4 (2) 1.183² < 1.4、1.225² > 1.5 で 2.366 < ωa/c < 2.450。本当の値 2.405 は中、幅 0.084",
      1.183**2 < 1.4 and 1.225**2 > 1.5 and 2.366 < j01 < 2.450 and round(j01, 3) == 2.405 and close(2.450 - 2.366, 0.084, 1e-9) and close(j01, special.jn_zeros(0, 1)[0], 1e-9))
fq = lambda xv: xv * 3.0e8 / (2 * math.pi * 0.12)
check("発展4 (2) c/(2πa) ≈ 3.98e8 Hz、2π×0.12 ≈ 0.754", round(fq(1) / 1e8, 2) == 3.98 and round(2 * math.pi * 0.12, 3) == 0.754)
check("発展4 (2) 振動数 0.94 GHz 以上（切り捨て）0.98 GHz 以下（切り上げ）", math.floor(fq(2.366) / 1e7) == 94 and math.ceil(fq(2.450) / 1e7) == 98 and 0.94e9 < fq(j01) < 0.98e9)
yi = 1.4 + 0.1 * F(1.4) / (F(1.4) - F(1.5))
check("発展4 確かめ 直線でつなぐと y ≈ 1.447、ωa/c ≈ 2.41。2.405 なら 0.96 GHz", round(yi, 3) == 1.447 and round(2 * math.sqrt(yi), 2) == 2.41 and round(fq(j01) / 1e9, 2) == 0.96)
# エネルギー：時刻ごとに缶の中で数値積分（半径1、c = 1、ε0 = μ0 = 1）
En = lambda wt: integrate.quad(lambda u: ((J0c(j01 * u) * math.cos(wt)) ** 2 + (J1c(j01 * u) * math.sin(wt)) ** 2) / 2 * u, 0, 1)[0]
check("発展4 (3) エネルギーの合計は時刻によらない（6つの時刻で数値積分）", all(close(En(wt), En(0), 1e-9) for wt in (0.2, 0.7, 1.2, math.pi / 2, 2.0, 2.9)))
grid = np.linspace(0.02, 0.98, 60)
Srad = lambda u, wt: -(J0c(j01 * u) * math.cos(wt)) * (-J1c(j01 * u) * math.sin(wt))
check("発展4 (3) 0 < ωt < π/2 では缶の中のどこでも S_s > 0、次の1/4周期では S_s < 0",
      all(Srad(u, wt) > 0 for u in grid for wt in (0.1, 0.8, 1.5)) and all(Srad(u, wt) < 0 for u in grid for wt in (1.7, 2.4, 3.0)))
check("発展4 (3) e_z×e_φ = −e_s。壁で E_z = 0 なので S = 0", vzero(ez.cross(ephi) + es_) and abs(Srad(1.0, 0.8)) < 1e-12)
Bfirst = s * mu0 * eps0 * sp.diff(E0 * sp.cos(om * t), t) / 2
dE1 = sp.integrate(sp.diff(Bfirst, t), (s, 0, s))
check("発展4 極限 最初の補正 −(ωs/2c)² は、一様な電場の変位電流の磁場 s/(2c²)∂E/∂t からのずれと同じ", zero(dE1 + E0 * sp.cos(om * t) * om**2 * mu0 * eps0 * s**2 / 4))
check("発展4 誤り 1 − y で止めると ωa/c = 2、0.80 GHz。F(1) ≈ 0.22", round(fq(2.0) / 1e9, 2) == 0.80 and round(F(1), 2) == 0.22)
check("発展4 誤り f″ = −k²f なら cos で ωa/c = π/2 ≈ 1.57。s² の係数 −1/2 と −1/4",
      round(math.pi / 2, 2) == 1.57 and sp.series(sp.cos(kk * s), s, 0, 3).removeO().coeff(s, 2) == -kk**2 / 2 and ser.coeff(s, 2) == -kk**2 / 4)
check("発展4 図1 の磁場の形 −(c/ω)f′ は級数 Σ(−1)^{m+1}(x/2)^{2m−1}/(m!(m−1)!)（x = 1、2.405 で）",
      all(close(sum((-1) ** (m + 1) * (xv / 2) ** (2 * m - 1) / (math.factorial(m) * math.factorial(m - 1)) for m in range(1, 13)), J1c(xv), 1e-9) for xv in (1.0, 2.405)))

# ══ 発展5　一瞬で変わるポテンシャルと、遅れて変わるポテンシャル ══════
E5 = -I * t / (4 * sp.pi * eps0 * r**2)
rk = sp.sqrt(x**2 + y**2 + z**2)
rh_ = sp.Matrix([x, y, z]) / rk
J5 = I / (4 * sp.pi * r**2)
sub = lambda e: e.subs(r, rk)
check("発展5 (1) ε0∂E/∂t = −J、rot E = 0、r > 0 で div E = 0", zero(eps0 * sp.diff(E5, t) + J5) and vzero(rot(sub(E5) * rh_)) and zero(div(sub(E5) * rh_)))
phC = -I * t / (4 * sp.pi * eps0 * r)
check("発展5 (1) −∇φ_C = E（A_C = 0）", zero(-sp.diff(phC, r) - E5))
phL = -I * (t - r / c) / (4 * sp.pi * eps0 * r)
Ain, Aou = mu0 * I / (8 * sp.pi), I * t**2 / (8 * sp.pi * eps0 * r**2)
check("発展5 (2) φ_L は r → 0 で rφ_L → −It/(4πε0)、波動方程式を満たす", zero(sp.limit(r * phL, r, 0) + I * t / (4 * sp.pi * eps0)) and zero(sp.diff(r * phL, r, 2) / r - mu0 * eps0 * sp.diff(phL, t, 2)))
check("発展5 (2) 両側で E = −∇φ − ∂A/∂t", zero(-sp.diff(phL, r) - sp.diff(Ain, t) - E5) and zero(-sp.diff(Aou, t) - E5))
check("発展5 (2) r = ct で φ_L も A_L もつながる", zero(phL.subs(t, r / c)) and zero(Aou.subs(t, r / c) - Ain))
dv = lambda G: sp.diff(r**2 * G, r) / r**2
check("発展5 (2) ローレンツゲージの条件：r < ct で μ0I/(4πr) − μ0I/(4πr) = 0、r > ct で 0",
      zero(dv(Ain) - mu0 * I / (4 * sp.pi * r)) and zero(mu0 * eps0 * sp.diff(phL, t) + mu0 * I / (4 * sp.pi * r)) and zero(dv(Aou)))
check("発展5 (2) rot A_L = 0", vzero(rot(sub(Aou) * rh_)) and vzero(rot(Ain * rh_)))
wA = lambda G: sp.diff(dv(G), r) - mu0 * eps0 * sp.diff(G, t, 2)
check("発展5 (3) A_L は両側で ∇²A − (1/c²)∂²A/∂t² = −μ0J", zero(wA(Ain) + mu0 * J5) and zero(wA(Aou) + mu0 * J5))
# A_L を、まわりの電流からの遅れた寄与の和として数値で（単位 μ0 = c = I = 1）
def A_ret(R, T):
    """(μ0/4π)∫J(r')θ(T−|r−r'|)/|r−r'| dV'。源の球面 r' ごとに、間の距離 l で積分する。"""
    def shell(rp):
        # 面の上の J の r̂ 成分：cosγ/(4πr'²)、l² = R² + r'² − 2Rr'cosγ、dΩ → 2π l dl/(R r')
        lo, hi = abs(R - rp), min(R + rp, T)
        if hi <= lo:
            return 0.0
        g_ = lambda l: (R * R + rp * rp) * l - l**3 / 3
        return 2 * math.pi / (R * rp) * (g_(hi) - g_(lo)) / (2 * R * rp) / (4 * math.pi)
    pts = sorted({max(0.0, R - T), R, R + T, abs(T - R)})
    tot = sum(integrate.quad(shell, p_, q_, limit=400)[0] for p_, q_ in zip([1e-9] + pts, pts) if q_ > p_)
    return tot / (4 * math.pi)


check("発展5 もう一歩 遅れて届く電流の寄与を足すと、r > ct で t²/(8πr²)、r < ct で 1/(8π)",
      close(A_ret(3.0, 1.2), 1.2**2 / (8 * math.pi * 9), 1e-5) and close(A_ret(1.0, 2.5), 1 / (8 * math.pi), 1e-5))
ch_o = -I * t**2 / (8 * sp.pi * eps0 * r)
ch_i = mu0 * I * r / (8 * sp.pi) - I * t / (4 * sp.pi * eps0 * c)
check("発展5 別の確かめ χ：A_L = ∇χ、φ_L = φ_C − ∂χ/∂t が両側で成り立ち、r = ct でつながる",
      zero(sp.diff(ch_o, r) - Aou) and zero(phC - sp.diff(ch_o, t)) and zero(sp.diff(ch_i, r) - Ain) and zero(phC - sp.diff(ch_i, t) - phL) and zero((ch_o - ch_i).subs(t, r / c)))
kC = 9.0e9
check("発展5 数値 5.0 ns：5.0 V/m、φ_C = −15 V。20 ns：20 V/m、φ_C = −60 V、φ_L = −30 V、r/c = 10 ns",
      close(kC * 5e-9 / 9, 5.0) and close(-kC * 5e-9 / 3, -15) and close(kC * 20e-9 / 9, 20) and close(-kC * 20e-9 / 3, -60) and close(-kC * (20e-9 - 10e-9) / 3, -30) and close(3.0 / 3.0e8, 10e-9))
check("発展5 誤り 遅れを忘れた φ は r = ct で −I/(4πε0c) = −30 V", close(-kC / 3.0e8, -30))
check("発展5 誤り A_L = 0 だと、条件に −μ0I/(4πr) が残る", zero(0 + mu0 * eps0 * sp.diff(phL, t) + mu0 * I / (4 * sp.pi * r)))
check("発展5 極限 c → ∞（μ0 → 0）で φ_L → φ_C、A_L → 0", zero(sp.limit(phL, mu0, 0) - phC) and zero(sp.limit(Ain, mu0, 0)))

# ══ 総合1　長い2枚の帯に、電池をつないだ瞬間から ════════════════════
Ee = V / d
I1 = eps0 * V * w * v / d
z0, z1, h = sp.symbols("z0 z1 h", positive=True)
check("総合1 (1)(2) λv = ε0Vwv/d、S2 を通る変位電流 ε0 d/dt(Ew(vt − z0)) = I", zero(eps0 * Ee * w * v - I1) and zero(eps0 * sp.diff(Ee * w * (v * t - z0), t) - I1))
BB, EE = sp.symbols("B E", positive=True)
s1 = sp.solve(sp.Eq(-EE * d, -sp.diff(BB * d * (v * t - z1), t)), EE)[0]
s2 = sp.solve(sp.Eq(BB * h, mu0 * eps0 * sp.diff(EE * h * (v * t - z1), t)), BB)[0]
check("総合1 (3) E = vB、B = μ0ε0vE から v = 1/√(μ0ε0)", zero(s1 - v * BB) and zero(s2 - mu0 * eps0 * v * EE) and sp.solve(sp.Eq(v * mu0 * eps0 * v, 1), v) == [1 / sp.sqrt(mu0 * eps0)])
# 長方形のまわる向きと法線（右手の関係）：頂点から面積ベクトルを計算
area = lambda P: sum((sp.Matrix(P[i]).cross(sp.Matrix(P[(i + 1) % 4])) for i in range(4)), sp.zeros(3, 1)) / 2
rect1 = [(d, 0, 1), (0, 0, 1), (0, 0, 2), (d, 0, 2)]  # z1 の辺を −x の向き、z2 の辺を +x の向き
rect2 = [(0, 0, 1), (0, h, 1), (0, h, 2), (0, 0, 2)]  # z1 の辺を +y の向き
check("総合1 (3) まわる向き：左の長方形の法線は +y、右の長方形の法線は +x", area(rect1) == sp.Matrix([0, d, 0]) and area(rect2) == sp.Matrix([h, 0, 0]))
I1c = I1.subs(v, c)
check("総合1 (4) V/I = (d/w)√(μ0/ε0)", zero(V / I1c - d / w * sp.sqrt(mu0 / eps0)))
e0, cc, Zc = 8.85e-12, 3.0e8, 377.0
Vn, dn, wn = 12.0, 2.0e-3, 2.0e-2
RR = dn / wn * Zc
In = Vn / RR
En1 = Vn / dn
check("総合1 (4) 37.7 ≈ 38 Ω、0.318 ≈ 0.32 A", close(RR, 37.7) and r2(RR, 38) and r2(In, 0.32) and round(In, 3) == 0.318)
check("総合1 (4) ε0Vwc/d から直接でも 0.32 A", r2(e0 * Vn * wn * cc / dn, 0.32))
check("総合1 (5) 電場と磁場のエネルギー密度が等しい", zero((EE / c) ** 2 / (2 * mu0) - eps0 * EE**2 / 2))
uL = e0 * En1**2 * wn * dn
check("総合1 (5) E = 6.0e3 V/m、wd = 4.0e-5 m²、長さあたり 1.3e-8 J/m、c をかけて 3.8 W、VI = 3.8 W",
      close(En1, 6.0e3) and close(wn * dn, 4.0e-5) and r2(uL, 1.3e-8) and r2(uL * cc, 3.8) and r2(Vn * In, 3.8) and r2(12 * 0.318, 3.8))
check("総合1 (5) ε0E²wdc = VI", zero(eps0 * Ee**2 * w * d * c - V * I1c))
check("総合1 (6) ε0EB·wdc = VI/c、値 1.3e-8 N", zero(eps0 * Ee * Ee / c * w * d * c - V * I1c / c) and r2(Vn * In / cc, 1.3e-8) and r2(3.8 / 3.0e8, 1.3e-8))
check("総合1 (6) e_x×e_y = e_z", sp.Matrix([1, 0, 0]).cross(sp.Matrix([0, 1, 0])) == ez)
Av = sp.Matrix([-EE * (t - z / c), 0, 0])
check("総合1 (7) A = (−E(t−z/c),0,0)：E = (E,0,0)、B = (0,E/c,0)、div A = 0", vzero(-sp.diff(Av, t) - sp.Matrix([EE, 0, 0])) and vzero(rot(Av) - sp.Matrix([0, EE / c, 0])) and zero(div(Av)))
ch = EE * x * (t - z / c)
ph2, A2v = -sp.diff(ch, t), Av + grad(ch)
check("総合1 (7) φ' = −Ex、A' = (0,0,−Ex/c) = (0,0,φ'/c)、同じ場", zero(ph2 + EE * x) and vzero(A2v - sp.Matrix([0, 0, ph2 / c])) and vzero(-grad(ph2) - sp.diff(A2v, t) - sp.Matrix([EE, 0, 0])) and vzero(rot(A2v) - rot(Av)))
check("総合1 (8) 10 ns、B w = μ0I（定常のアンペールの法則）", close(3.0 / cc, 10e-9) and zero(Ee / c * w - mu0 * I1c))
check("総合1 数値 B = 2.0e-5 T、I/w = 15.9 A/m、μ0I/w = 2.0e-5 T、3.0 m のエネルギー 3.8e-8 J = 10 ns の仕事",
      r2(En1 / cc, 2.0e-5) and round(In / wn, 1) == 15.9 and r2(1.257e-6 * In / wn, 2.0e-5) and r2(uL * 3.0, 3.8e-8) and r2(Vn * In * 10e-9, 3.8e-8))
vb = sp.solve(sp.Eq(1, v * mu0 * eps0 * v / 2), v)[0]
check("総合1 誤り 帯1枚の磁場 μ0I/(2w)：v = √2 c ≈ 4.2e8 m/s", zero(vb - sp.sqrt(2) * c) and r2(math.sqrt(2) * cc, 4.2e8))
# 先頭が進む場を、1次元の格子で時間を追って（差分）確かめる：z = 0 に E = 1 を保つと、先頭は速さ1（= c）で進み、手前で B = E
Nz, cfl = 800, 1.0
Eg, Bg = np.zeros(Nz + 1), np.zeros(Nz)
for step in range(500):
    Eg[0] = 1.0
    Bg -= cfl * (Eg[1:] - Eg[:-1])
    Eg[1:-1] -= cfl * (Bg[1:] - Bg[:-1])
check("総合1 時間を刻んだ計算：先頭は速さ c で進み、手前は E = cB で一様", np.allclose(Eg[1:499], 1.0) and np.allclose(Bg[:499], 1.0) and np.allclose(Eg[502:], 0) and np.allclose(Bg[502:], 0))
# 端に V/I の抵抗：最後の格子で E = B（単位を c = 1 にした V/I = 1 の抵抗）
Nz = 200
Eg, Bg = np.zeros(Nz + 1), np.zeros(Nz)
for step in range(1500):
    Eg[0] = 1.0
    Bg -= Eg[1:] - Eg[:-1]
    old = Eg.copy()
    Eg[1:-1] -= Bg[1:] - Bg[:-1]
    Eg[-1] = old[-1] + 2 * (Bg[-1] - old[-1]) / 2  # 端：半格子の電荷の収支と I = V/R
check("総合1 (8) 端に同じ値の抵抗をつなぐと、先頭が着いたあとも場は変わらない（時間を刻んだ計算）", np.allclose(Eg, 1.0, atol=1e-6) and np.allclose(Bg, 1.0, atol=1e-6))

# ══ 総合2　動く帯電球は、場も一緒に運ぶ ══════════════════════════════
rq = sp.sqrt(x**2 + y**2 + (z - v * t) ** 2)
Eo = q / (4 * sp.pi * eps0) * sp.Matrix([x, y, z - v * t]) / rq**3
vv = v * ez
Bo = mu0 * eps0 * vv.cross(Eo)
check("総合2 (2) B = (v/c²)(−E_y, E_x, 0)", vzero(Bo - mu0 * eps0 * v * sp.Matrix([-Eo[1], Eo[0], 0])))
check("総合2 (2) 外で div B = 0、rot B = μ0ε0∂E/∂t（ちょうど）、∂E/∂t = −v∂E/∂z", zero(div(Bo)) and vzero(rot(Bo) - mu0 * eps0 * sp.diff(Eo, t)) and vzero(sp.diff(Eo, t) + v * sp.diff(Eo, z)))
# 電荷のある場所も：なめらかな球対称の電荷分布 ρ = f(r)、E = G(r) r で rot B = μ0ρv + μ0ε0∂E/∂t
Gf = sp.exp(-(x**2 + y**2 + (z - v * t) ** 2))
Eg3 = Gf * sp.Matrix([x, y, z - v * t])
Bg3 = mu0 * eps0 * vv.cross(Eg3)
check("総合2 (2) 電荷のある場所でも rot B = μ0ρv + μ0ε0∂E/∂t（なめらかな球対称の電荷で）", vzero(rot(Bg3) - mu0 * eps0 * div(Eg3) * vv - mu0 * eps0 * sp.diff(Eg3, t)))
check("総合2 (2) ファラデーの法則の右辺 −∂B/∂t = (v/c²) v×∂E/∂z（v² の大きさ）", vzero(-sp.diff(Bo, t) - v * mu0 * eps0 * vv.cross(sp.diff(Eo, z))))
So = Eo.cross(Bo) / mu0
check("総合2 (3) S = ε0(E²v − (E·v)E)", vzero(So - eps0 * (Eo.dot(Eo) * vv - Eo.dot(vv) * Eo)))
check("総合2 (3) ∂u/∂t + div S = 0（u = ε0E²/2、外で）", zero(sp.diff(eps0 * Eo.dot(Eo) / 2, t) + div(So)))
thv = sp.symbols("theta", positive=True)
Er = q / (4 * sp.pi * eps0 * r**2)
Sth = -eps0 * Er**2 * v * sp.sin(thv)
dut = 2 * eps0 * Er**2 * v * sp.cos(thv) / r
check("総合2 (3) 球座標で div S = −2ε0E²v cosθ/r", zero(sp.diff(sp.sin(thv) * Sth, thv) / (r * sp.sin(thv)) + dut) and zero(-v * sp.cos(thv) * sp.diff(eps0 * Er**2 / 2, r) - dut))
pt = {x: sp.Rational(3, 5), y: 0, z: sp.Rational(4, 5), t: 0}
check("総合2 (3) S の大きさ ε0E²v sinθ、向きは θ の減る向き（θ = 0 の側へ）", zero((So.subs(pt).norm() - eps0 * Er.subs(r, 1) ** 2 * v * sp.Rational(3, 5))) and sp.simplify(So.subs(pt)[2] / v / q**2 * eps0) > 0 and sp.simplify(So.subs(pt)[0] / v / q**2 * eps0) < 0)
dV = 2 * sp.pi * r**2 * sp.sin(thv)
sph = lambda e: sp.integrate(sp.integrate(e * dV, (thv, 0, sp.pi)), (r, a, sp.oo))
Isin = sph(Er**2 * sp.sin(thv) ** 2)
mp_ = mu0 * q**2 / (6 * sp.pi * a)
check("総合2 (4) ∫E²sin²θ dV = q²/(6πε0²a)、向きの積分 8π/3、P = μ0q²v/(6πa)",
      zero(Isin - q**2 / (6 * sp.pi * eps0**2 * a)) and zero(2 * sp.pi * sp.integrate(sp.sin(thv) ** 3, (thv, 0, sp.pi)) - 8 * sp.pi / 3) and zero(eps0 * v * mu0 * eps0 * Isin - mp_ * v))
check("総合2 (5) 磁場のエネルギー = m'v²/2 = Pv/2", zero(sph((mu0 * eps0 * v * Er * sp.sin(thv)) ** 2 / (2 * mu0)) - mp_ * v**2 / 2))
pho = q / (4 * sp.pi * eps0 * rq)
check("総合2 (6) A = φv/c²：div A + (1/c²)∂φ/∂t = 0、rot A = B", zero(div(mu0 * eps0 * pho * vv) + mu0 * eps0 * sp.diff(pho, t)) and vzero(rot(mu0 * eps0 * pho * vv) - Bo))
# クーロンゲージの A を、源から直接：∇²A = −μ0J_⊥ の解 A_C = (μ0q/8π)[v + (v·R̂)R̂]/R を球殻の電荷で足す（ダーウィンの形）
Nq = 60
cg, cw = np.polynomial.legendre.leggauss(Nq)
pg = 2 * math.pi * (np.arange(2 * Nq) + 0.5) / (2 * Nq)


def Ashell(P):
    tot = np.zeros(3)
    for ci, wi in zip(cg, cw):
        si = math.sqrt(1 - ci * ci)
        pts = np.stack([si * np.cos(pg), si * np.sin(pg), np.full_like(pg, ci)], 1)
        Rv = P - pts
        Rm = np.linalg.norm(Rv, axis=1)
        term = (np.array([0, 0, 1.0]) + (Rv[:, 2] / Rm)[:, None] * Rv / Rm[:, None]) / Rm[:, None]
        tot += wi / 2 * term.mean(0)
    return tot / (8 * math.pi)


vals = [Ashell(np.array(P)) for P in ((0, 0, 0), (0.3, 0, 0.2), (0, 0.4, -0.5), (0.55, 0.1, 0.4))]
check("総合2 (7) 球の中では A_C = μ0qv/(6πa) で一様（球殻の電荷の寄与を数値で足す）", all(np.allclose(k_, [0, 0, 1 / (6 * math.pi)], atol=2e-6) for k_ in vals))
check("総合2 (7) q A_C = P", zero(q * mu0 * q / (6 * sp.pi * a) * v - mp_ * v))
check("総合2 (7) 磁場の力は v に垂直で z 成分0", zero((vv.cross(Bo))[2]))
m6 = 1.26e-6
mpn = m6 * 1e-12 / (6 * math.pi * 0.10)
ae = m6 * (1.6e-19) ** 2 / (6 * math.pi * 9.1e-31)
check("総合2 (8) E = 9.0e5 V/m、m' = 6.7e-19 kg、半径 1.9e-15 m、原子の約5万分の1", close(9.0e9 * 1e-6 / 0.01, 9.0e5) and r2(mpn, 6.7e-19) and r2(ae, 1.9e-15) and close(sig(1e-10 / ae, 1), 5e4))
check("総合2 数値 v = 3.0e6 m/s：(v/c)² = 1e-4、横の磁場 vE/c² = 3.0e-5 T、点電荷の式でも 3.0e-5 T",
      close((3.0e6 / 3.0e8) ** 2, 1e-4) and r2(3.0e6 * 9.0e5 / 9.0e16, 3.0e-5) and r2(m6 / (4 * math.pi) * 1e-6 * 3.0e6 / 0.01, 3.0e-5))
Pbad = eps0 * v * mu0 * eps0 * sph(Er**2)
check("総合2 誤り 第2項を忘れると P は 1.5 倍の μ0q²v/(4πa)、m' = 1.0e-18 kg", zero(Pbad - mu0 * q**2 * v / (4 * sp.pi * a)) and zero(Pbad / (mp_ * v) - sp.Rational(3, 2)) and r2(1.5 * mpn, 1.0e-18))
check("総合2 誤り ローレンツゲージの表面の A = μ0qv/(4πa) は A_C の 1.5 倍", zero(mu0 * eps0 * q / (4 * sp.pi * eps0 * a) - mu0 * q / (4 * sp.pi * a)) and close((1 / 4) / (1 / 6), 1.5))
# 加速があるとき、ローレンツゲージの φ の遅れの補正 −q(a·r̂)/(8πε0c²) からの力の面平均を足すと 1/6 に戻る
gphi = sp.integrate(sp.integrate((1 - sp.cos(thv) ** 2) * sp.sin(thv), (thv, 0, sp.pi)), (x, 0, 2 * sp.pi)) / (4 * sp.pi)
check("総合2 誤り φ の項の力（(1/8π)×2/3 = 1/12π）を足すと 1/4π − 1/12π = 1/6π に戻る", gphi == sp.Rational(2, 3) and sp.Rational(1, 4) - sp.Rational(1, 8) * gphi == sp.Rational(1, 6))
U0 = q**2 / (8 * sp.pi * eps0 * a)
check("総合2 もう一歩 m' = (4/3)U/c²、U = q²/(8πε0a)", zero(mp_ - sp.Rational(4, 3) * U0 * mu0 * eps0) and zero(sph(eps0 * Er**2 / 2) - U0))
check("総合2 (1) 近づくと、先の円板を通る流束 (q/2ε0)(1 − h/√(h²+s²)) は増え、変位電流から B = μ0qvs/(4πr³) = vE sinθ/c²",
      zero(mu0 * eps0 * (-v) * sp.diff(q / (2 * eps0) * (1 - h / sp.sqrt(h**2 + s**2)), h) / (2 * sp.pi * s) - mu0 * q * v * s / (4 * sp.pi * (h**2 + s**2) ** sp.Rational(3, 2))))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
