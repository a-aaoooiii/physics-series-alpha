#!/usr/bin/env python3
"""問題集 第22巻「物質中の電磁場」発展1〜5・総合1 の検算（丙）。
答え・途中の要の式・確かめ・「よくある誤り」の値・図の中の数を、解説の式をなぞらずに確かめる。
式は SymPy で、場は数値（電荷や電流からの直接の積分、境界条件の連立の数値解、乱数の抜き取り）で確かめる。
使い方: python3 -B ja/problems/p22/checks/check_p22_hatten.py   （各行が OK なら合格）"""
import math
import random
import sys

import numpy as np
import sympy as sp
from scipy import integrate, optimize

random.seed(20261225)
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(name, expr):
    check(name, sp.simplify(sp.expand(expr)) == 0)


def close(a, b, rel=1e-6, abs_=1e-12):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def rounds(name, val, shown, digits):
    """丸める前の値 val を有効数字 digits 桁に四捨五入すると、書いた値 shown になるか。"""
    v = float(val)
    e = math.floor(math.log10(abs(v)))
    r = round(v / 10**(e - digits + 1)) * 10**(e - digits + 1)
    check(f"{name}（計算 {v:.5g}、書いた値 {shown:.5g}）", close(r, shown, 1e-9))


pi = math.pi
e0, mu0 = 8.85e-12, 4e-7 * math.pi
qe, grav = 1.6e-19, 9.8

# ───────── 発展1 ─────────
x, y, z = sp.symbols("x y z", real=True)
P, r0, ep = sp.symbols("P rho_0 epsilon_0", positive=True)

# ずらしの式：一様な電荷密度の直方体の電場 E1 を面電荷でない体積積分から数値で求め、−(1/ρ0)(P·∇)E1 と、
# 分極電荷 ±P の2つの面から直接求めた電場を比べる（ε0 = ρ0 = 1）
H1, H2, H3 = 1.0, 0.7, 0.45      # 直方体の半分の長さ


def gauss(n, a, b):
    t, w = np.polynomial.legendre.leggauss(n)
    return 0.5 * (b - a) * t + 0.5 * (b + a), 0.5 * (b - a) * w


def E1_box(p):
    """密度1の直方体の電場。体積積分を、ガウスの定理で表面の積分 E = (1/4π)∮ n dS′/|r−r′| に直して数値で求める"""
    out = []
    dims = (H1, H2, H3)
    for i in range(3):
        j, k = [m for m in range(3) if m != i]
        tj, wj = gauss(80, -dims[j], dims[j])
        tk, wk = gauss(80, -dims[k], dims[k])
        J, K = np.meshgrid(tj, tk, indexing="ij")
        W = np.outer(wj, wk)
        s = 0.0
        for sg in (1, -1):
            R = np.sqrt((p[i] - sg * dims[i])**2 + (p[j] - J)**2 + (p[k] - K)**2)
            s += sg * (W / R).sum()
        out.append(s / (4 * pi))
    return np.array(out)


def E_faces(p, i):
    """i の向きの分極 1 の直方体：面 +dims[i] に +1、面 −dims[i] に −1 の面電荷の電場"""
    dims = (H1, H2, H3)
    j, k = [m for m in range(3) if m != i]
    tj, wj = gauss(80, -dims[j], dims[j])
    tk, wk = gauss(80, -dims[k], dims[k])
    J, K = np.meshgrid(tj, tk, indexing="ij")
    W = np.outer(wj, wk)
    out = np.zeros(3)
    for sg in (1, -1):
        d = [None] * 3
        d[i] = np.full_like(J, p[i] - sg * dims[i])
        d[j], d[k] = p[j] - J, p[k] - K
        R3 = (d[0]**2 + d[1]**2 + d[2]**2)**1.5
        for m in range(3):
            out[m] += sg * (W * d[m] / R3).sum() / (4 * pi)
    return out


h = 1e-3
good_in = good_out = good_sum_in = good_sum_out = True
for pt, inside in (((0.2, -0.15, 0.1), True), ((-0.3, 0.2, -0.05), True), ((1.6, 0.5, 0.4), False), ((0.2, 1.3, -0.9), False)):
    etas = []
    for i in range(3):
        dp = np.zeros(3)
        dp[i] = h
        shift = -(E1_box(np.array(pt) + dp) - E1_box(np.array(pt) - dp)) / (2 * h)
        direct = E_faces(np.array(pt), i)
        same = np.allclose(shift, direct, atol=2e-5)
        if inside:
            good_in &= same
        else:
            good_out &= same
        etas.append(-direct[i])
    if inside:
        good_sum_in &= abs(sum(etas) - 1) < 1e-5
    else:
        good_sum_out &= abs(sum(etas)) < 1e-5
check("発展1(1) 直方体の中の2点：−(1/ρ0)(P·∇)E1 が、表面の分極電荷の電場と一致（3つの向き、全成分）", good_in)
check("発展1(1) 直方体の外の2点でも一致", good_out)
check("発展1(2) 直方体の中の2点で η の和が 1（どの点でも同じ）", good_sum_in)
check("発展1 よくある誤り：外の点では η の和が 0", good_sum_out)


def rect_omega(u1, u2, v1, v2, d):
    f = lambda u, v: math.atan(u * v / (d * math.sqrt(u * u + v * v + d * d)))
    return f(u2, v2) - f(u1, v2) - f(u2, v1) + f(u1, v1)


def eta_box(p, dims):
    out = []
    for i in range(3):
        j, k = [m for m in range(3) if m != i]
        s = 0
        for sg in (1, -1):
            s += rect_omega(-dims[j] - p[j], dims[j] - p[j], -dims[k] - p[k], dims[k] - p[k], dims[i] - sg * p[i])
        out.append(s / (4 * pi))
    return out


E1s = [r0 * v / (3 * ep) for v in (x, y, z)]
zero("発展1 確かめ：球で −(P/ρ0)∂E1x/∂x = −P/(3ε0)", -(P / r0) * sp.diff(E1s[0], x) + P / (3 * ep))
check("発展1(2) 広い板（厚さ/幅 = 1/2000）の中心で (0, 0, 1)", np.allclose(eta_box((0, 0, 0), (1, 1, 0.0005)), (0, 0, 1), atol=2e-3))
check("発展1(2) 長い角柱（長さ/幅 = 200）の中心で (1/2, 1/2, 0)", np.allclose(eta_box((0, 0, 0), (1, 1, 200)), (0.5, 0.5, 0), atol=1e-3))
# 円柱の軸の上：端の円板2枚を見る立体角
L = 200.0
check("発展1(2) 長い円柱の軸の上で η_z → 0（端の円板の立体角）", 2 * 2 * pi * (1 - L / math.sqrt(L * L + 1)) / (4 * pi) < 1e-4)
check("発展1(3) 立方体の1つの面の立体角 = 4π/6、η = 1/3", close(rect_omega(-1, 1, -1, 1, 1), 4 * pi / 6) and close(eta_box((0, 0, 0), (1, 1, 1))[0], 1 / 3))
# 中心の H を面の積分で直接（M=1、向きは x）。面にそった成分は 0
tj, wj = gauss(120, -1, 1)
J, K = np.meshgrid(tj, tj, indexing="ij")
Wj = np.outer(wj, wj)
Hx = sum(sg * (Wj * (0 - sg * 1.0) / (1 + J**2 + K**2)**1.5).sum() / (4 * pi) for sg in (1, -1))
Hy = sum(sg * (Wj * (0 - J) / (1 + J**2 + K**2)**1.5).sum() / (4 * pi) for sg in (1, -1))
check("発展1(3) 中心の H = −M/3（面の直接の積分）、横の成分は 0", close(Hx, -1 / 3, 1e-8) and abs(Hy) < 1e-12)
check("発展1(3) B = μ0(H + M) = (2/3)μ0M", close(Hx + 1, 2 / 3, 1e-8))
# 極限：遠くでは双極子 vP
far = np.array((40.0, 25.0, -18.0))
v = 8 * H1 * H2 * H3
R = np.linalg.norm(far)
dip = v * (3 * far[0] * far / R**5 - np.array((1, 0, 0)) / R**3) / (4 * pi)
check("発展1 確かめ：遠くで双極子モーメント vP の電場", np.allclose(E_faces(far, 0), dip, rtol=2e-3, atol=1e-9))
rr = sp.symbols("r", positive=True)
Eout = sp.Rational(1, 3) / rr**2          # 半径1、ρ0=ε0=1 の球の外の電場
check("発展1 よくある誤り：球のすぐ外の η = dE/dr（軸の向き）= −2/3、E/r（横の向き）= 1/3（r=1）", sp.diff(Eout, rr).subs(rr, 1) == -sp.Rational(2, 3) and (Eout / rr).subs(rr, 1) == sp.Rational(1, 3))
rounds("発展1 もう一歩：+M の面のまん中のすぐ内側の H/M", -eta_box((1 - 1e-9, 0, 0), (1, 1, 1))[0], -0.56, 2)
n_ = 12
tg, wg = gauss(n_, -1, 1)
avg = sum(wa * wb * wc * eta_box((a, b, cc), (1, 1, 1))[0] for a, wa in zip(tg, wg) for b, wb in zip(tg, wg) for cc, wc in zip(tg, wg)) / 8
check("発展1 もう一歩：立方体の中で平均した η は 1/3", close(avg, 1 / 3, 1e-3))

# ───────── 発展2 ─────────
q, q1, q2, hh, k1, k2, s = sp.symbols("q q1 q2 h epsilon_1 epsilon_2 s", positive=True)
Q1 = (k1 - k2) / (k1 + k2) * q
Q2 = 2 * k2 / (k1 + k2) * q
zz = sp.symbols("z", real=True)
ph1 = (q / sp.sqrt(s**2 + (zz - hh)**2) + Q1 / sp.sqrt(s**2 + (zz + hh)**2)) / (4 * sp.pi * k1)
ph2 = Q2 / sp.sqrt(s**2 + (zz - hh)**2) / (4 * sp.pi * k2)
zero("発展2(1) z=0 でポテンシャルがつながる（すべての s）", (ph1 - ph2).subs(zz, 0))
zero("発展2(1) z=0 で D の法線成分がつながる（すべての s）", (k1 * sp.diff(ph1, zz) - k2 * sp.diff(ph2, zz)).subs(zz, 0))
lap = lambda f: sp.diff(s * sp.diff(f, s), s) / s + sp.diff(f, zz, 2)
zero("発展2(1) 上側のポテンシャルは（q の点を除いて）ラプラス方程式を満たす", lap(ph1))
zero("発展2(1) 下側のポテンシャルはラプラス方程式を満たす", lap(ph2))
solq = sp.solve([(q + q1) / k1 - q2 / k2, q - q1 - q2], [q1, q2], dict=True)
qa, qb = sp.symbols("qa qb", real=True)
solq = sp.solve([(q + qa) / k1 - qb / k2, q - qa - qb], [qa, qb], dict=True)[0]
zero("発展2(1) 連立の答え q′", solq[qa] - Q1)
zero("発展2(1) 連立の答え q″", solq[qb] - Q2)
# エネルギー：場の側から。境目があるときと、ないときの (1/2)∫D·E の差（q のまわりの発散は、両方で同じなので差は有限）
lam = sp.symbols("lambda", positive=True)
U = sp.integrate(lam * Q1 / (4 * sp.pi * k1 * 2 * hh) * q, (lam, 0, 1))
zero("発展2(2) U = qq′/(16πε1h)", U - q * Q1 / (16 * sp.pi * k1 * hh))
Fz = -sp.diff(U, hh)
zero("発展2(2) F = −dU/dh = qq′/(4πε1(2h)²)", Fz - q * Q1 / (4 * sp.pi * k1 * (2 * hh)**2))
# 力を、境目の分極電荷から直接積分（真空の中のクーロン力）で確かめる
sigb = -ep * (sp.diff(ph1, zz) - sp.diff(ph2, zz)).subs(zz, 0)
zero("発展2(3) σ_b = (ε0/ε1) q′ h/(2π(s²+h²)^{3/2})", sigb - ep / k1 * Q1 * hh / (2 * sp.pi * (s**2 + hh**2)**sp.Rational(3, 2)))
num = {q: 1.0, k1: 80.0, k2: 1.0, ep: 1.0, hh: 0.7}
sb = sp.lambdify(s, sigb.subs(num))
Fdir = integrate.quad(lambda t: sb(t) * 2 * pi * t * 0.7 / (4 * pi * (t * t + 0.49)**1.5), 0, np.inf)[0]
check("発展2 確かめ：分極電荷から直接積分した力が F と一致（ε1=80、ε2=1、h=0.7）", close(Fdir, Fz.subs(num), 1e-7))
tot = integrate.quad(lambda t: sb(t) * 2 * pi * t, 0, np.inf)[0]
check("発展2 確かめ：分極電荷の合計 = ε0q′/ε1", close(tot, 79 / 81 / 80, 1e-6))
rounds("発展2 確かめ：0.975e/80 [e]", 79 / 81 / 80, 0.012, 2)
rounds("発展2(3) q′/e", 79 / 81, 0.975, 3)
ke2 = 1.44
rounds("発展2(3) (a) 水の中 [eV]", ke2 * 79 / 81 / (4 * 80 * 0.30), 0.015, 2)
rounds("発展2(3) (b) 空気の中 [eV]", -ke2 * 79 / 81 / (4 * 0.30), -1.2, 2)
rounds("発展2 よくある誤り：1/2 を忘れると (a) [eV]", 2 * ke2 * 79 / 81 / (4 * 80 * 0.30), 0.029, 2)
rounds("発展2 よくある誤り：1/2 を忘れると (b) [eV]", -2 * ke2 * 79 / 81 / (4 * 0.30), -2.3, 2)
check("発展2 よくある誤り：E の法線成分をつなげると q′ = 0", sp.simplify(sp.solve([(q + qa) / k1 - qb / k2, (q - qa) / k1 - qb / k2], [qa, qb], dict=True)[0][qa]) == 0)
check("発展2(2) ε2→∞ で q′→−q、q″→2q、下側のポテンシャル→0", sp.limit(Q1, k2, sp.oo) == -q and sp.limit(Q2, k2, sp.oo) == 2 * q and sp.limit(ph2, k2, sp.oo) == 0)
check("発展2 確かめ：ε1=ε2 で q′=0、q″=q、U=0、σ_b=0", all(sp.simplify(e.subs(k2, k1)) == t for e, t in ((Q1, 0), (Q2, q), (U, 0), (sigb, 0))))
rounds("発展2 もう一歩：2価のイオン、水の中 0.30 nm [eV]", 4 * ke2 * 79 / 81 / (4 * 80 * 0.30), 0.059, 2)
check("発展2 もう一歩：0.059 eV は 0.04 eV より大きく、1価の 0.015 eV は小さい", 4 * ke2 * 79 / 81 / 96 > 0.04 > ke2 * 79 / 81 / 96)

# ───────── 発展3 ─────────
v1, v2, w1, w2 = [sp.Matrix(sp.symbols(f"{n}1:4", real=True)) for n in ("E", "Ea", "D", "Da")]
zero("発展3(1) D·E − D0·E0 の分け方（3成分のベクトルで）", w1.dot(v1) - w2.dot(v2) - (v1.dot(w2) - w1.dot(v2)) - (v1 + v2).dot(w1 - w2))
E0, Rr, r, a, b = sp.symbols("E_0 R r a b", positive=True)
C_, K_ = sp.symbols("C K", real=True)
so = sp.solve([C_ * Rr - E0 * Rr + K_ / Rr**2, k2 * C_ - k1 * (E0 + 2 * K_ / Rr**3)], [C_, K_], dict=True)[0]
zero("発展3(2) 球の中の電場 3ε1E0/(ε2+2ε1)", so[C_] - 3 * k1 * E0 / (k2 + 2 * k1))
beta = (k2 - k1) / (k2 + 2 * k1)
dU = -2 * sp.pi * k1 * Rr**3 * beta * E0**2
zero("発展3(2) ΔU = −(1/2)(ε2−ε1)E·E0×体積 = −2πε1R³βE0²", -sp.Rational(1, 2) * (k2 - k1) * so[C_] * E0 * 4 * sp.pi * Rr**3 / 3 - dU)
# 別の道：点電荷から遠く離れた球の ΔU を、像を使わず「液体の中の双極子のポテンシャルが、点電荷の位置につくる値」×q/2 で確かめる
d_ = sp.symbols("d", positive=True)
pot_at_q = 4 * sp.pi * k1 * Rr**3 * beta * (q / (4 * sp.pi * k1 * d_**2)) * (-1) / (4 * sp.pi * k1 * d_**2)
zero("発展3(2) 別の道：遠くの点電荷 q のポテンシャルの変化×q/2 も同じ ΔU", q * pot_at_q / 2 - dU.subs(E0, q / (4 * sp.pi * k1 * d_**2)))
# 定理(1)：同心の球殻（近似なし）
Ushell = sp.integrate((q / (4 * sp.pi * r**2))**2 / 2 * (1 / k2 - 1 / k1) * 4 * sp.pi * r**2, (r, a, b))
Uthm = -sp.Rational(1, 2) * sp.integrate((k2 - k1) * q / (4 * sp.pi * k2 * r**2) * q / (4 * sp.pi * k1 * r**2) * 4 * sp.pi * r**2, (r, a, b))
zero("発展3 別の確かめ：同心の球殻で、直接の差 = 定理の値", Ushell - Uthm)
zero("発展3 別の確かめ：その値 (q²/8π)(1/ε2−1/ε1)(1/a−1/b)", Ushell - q**2 / (8 * sp.pi) * (1 / k2 - 1 / k1) * (1 / a - 1 / b))
G = sp.symbols("G", positive=True)
fvol = -sp.diff(dU.subs(E0, G / s), s) / (4 * sp.pi * Rr**3 / 3)
zero("発展3(3) 体積あたりの力 −3ε1βE0²/s", fvol - (-3 * k1 * beta * (G / s)**2 / s))


def f3(er, E=2.0e6, sv=2.0e-3):
    return -3 * 2.0 * e0 * (er - 2) / (er + 4) * E**2 / sv


rounds("発展3(3) 共通の部分 3ε1E0²/s [N/m³]", 3 * 2.0 * e0 * 4.0e12 / 2.0e-3, 1.06e5, 3)
check("発展3(3) β：泡 −0.20", close((1 - 2) / (1 + 4), -0.20))
rounds("発展3(3) β：水滴", 78 / 84, 0.93, 2)
rounds("発展3(3) 泡の力（外向き）[N/m³]", f3(1), 2.1e4, 2)
rounds("発展3(3) 水滴の力 [N/m³]", f3(80), -9.9e4, 2)
rounds("発展3(3) 浮力 [N/m³]", 900 * grav, 8.8e3, 2)
rounds("発展3(3) 重さと浮力の差 [N/m³]", 100 * grav, 9.8e2, 2)
rounds("発展3(3) 泡の力 ÷ 浮力", f3(1) / (900 * grav), 2.4, 2)
rounds("発展3(3) 水滴の力 ÷（重さ−浮力）は約100", abs(f3(80)) / (100 * grav), 1.0e2, 2)
check("発展3 確かめ：泡の中 1.2 倍で 2.4×10⁶ V/m（放電の目安 3×10⁶ より小さい）", close(3 * 2 / (1 + 4), 1.2) and close(1.2 * 2.0e6, 2.4e6) and 2.4e6 < 3e6)
check("発展3 確かめ：ε2=ε1 で ΔU=0", sp.simplify(dU.subs(k2, k1)) == 0)
pd = 4 * sp.pi * ep * Rr**3 * (k2 - ep) / (k2 + 2 * ep) * E0
zero("発展3 確かめ：まわりが真空なら ΔU = −pE0/2", dU.subs(k1, ep) + pd * E0 / 2)
naive = lambda e2, e1: 0.5 * (e2 * (3 * e1 / (e2 + 2 * e1))**2 - e1)
true_ = lambda e2, e1: -0.5 * (e2 - e1) * 3 * e1 / (e2 + 2 * e1)
rounds("発展3 よくある誤り：泡の正しい ΔU/(ε0E0²v)", true_(1, 2), 0.60, 2)
rounds("発展3 よくある誤り：中のエネルギーの差だけだと", naive(1, 2), -0.28, 2)
check("発展3 よくある誤り：真空の中の εr=4 の球では、その誤った式が 0（正しい値は −0.75）", close(naive(4, 1), 0) and close(true_(4, 1), -0.75))
check("発展3 よくある誤り：中の電場を E0 のままにすると水滴の力は14倍", close((0.5 * 78) / abs(true_(80, 2)), 14))
rounds("発展3 よくある誤り：その力 [N/m³]", 14 * abs(f3(80)), 1.4e6, 2)

# ───────── 発展4 ─────────
def shell(radii, mus):
    """同心の球面で区切られた領域（内側から）の u = −(A r − F/r²)cosθ をつなぎ、中心の H / 遠くの H を返す"""
    A, F = 1.0, 0.0
    for i, R_ in enumerate(radii):
        m1, m2 = mus[i], mus[i + 1]
        X = A - F / R_**3
        Y = m1 * (A + 2 * F / R_**3) / m2
        A, F = (2 * X + Y) / 3, (Y - X) / 3 * R_**3
    return 1 / A


form = lambda m, k: 9 * m / ((2 * m + 1) * (m + 2) - 2 * (m - 1)**2 * k)
check("発展4(1) 式と、境目を1つずつつないだ数値が一致（乱数20組）", all(
    close(shell([aa, 1.0], [1, m, 1]), form(m, aa**3), 1e-9)
    for aa, m in ((random.uniform(0.05, 0.99), 10**random.uniform(-1, 4)) for _ in range(20))))
mr, A_, F_, G_, H0 = sp.symbols("mu_r A F G H_0", positive=True)
Cc = 9 * mr / ((2 * mr + 1) * (mr + 2) - 2 * (mr - 1)**2 * (a / b)**3) * H0
Aa = (2 * mr + 1) / (3 * mr) * Cc
Ff = -(mr - 1) / (3 * mr) * Cc * a**3
Gg = b**3 * (H0 - Aa + Ff / b**3)
zero("発展4(1) r=a の2つの条件", (Cc - (Aa - Ff / a**3)) + 7 * (Cc - mr * (Aa + 2 * Ff / a**3)))
zero("発展4(1) r=b の H の接線成分", Aa - Ff / b**3 - (H0 - Gg / b**3))
zero("発展4(1) r=b の B の法線成分", mr * (Aa + 2 * Ff / b**3) - (H0 + 2 * Gg / b**3))
zero("発展4(1) 途中の式 (μr+2)A + 2(μr−1)F/b³ = 3H0", (mr + 2) * Aa + 2 * (mr - 1) * Ff / b**3 - 3 * H0)
kk = sp.symbols("k", positive=True)
zero("発展4(2) 分母の整理", (2 * mr + 1) * (mr + 2) - 2 * (mr - 1)**2 * kk - (2 * (1 - kk) * mr**2 + (5 + 4 * kk) * mr + 2 * (1 - kk)))
check("発展4(2) 0.90³=0.729、2×5000×0.271 = 2710", close(0.9**3, 0.729) and close(2 * 5000 * (1 - 0.729), 2710))
rounds("発展4(2) 近い式", 9 / 2710, 3.3e-3, 2)
rounds("発展4 確かめ：近い式（3桁）", 9 / 2710, 3.32e-3, 3)
rounds("発展4 確かめ：近似なし（3桁）", form(5000, 0.729), 3.31e-3, 3)
check("発展4 確かめ：違いは1%より小さい", abs(9 / 2710 / form(5000, 0.729) - 1) < 0.01)
check("発展4(2) およそ300分の1（2けたで）", close(round(1 / form(5000, 0.729), -1), 300))
check("発展4(2) うすい殻：厚さを2倍にすると約 1/2（μr=10⁵、t/b=0.01→0.02）", abs(form(1e5, 0.98**3) / form(1e5, 0.99**3) - 0.5) < 0.01)
check("発展4(2) うすい殻の式 3b/(2μr t)（μr=10⁵、t/b=0.01）", abs(form(1e5, 0.99**3) / (3 / (2 * 1e5 * 0.01)) - 1) < 0.02)
check("発展4(2) 厚さを増やしても 9/(2μr) = 9×10⁻⁴（約1100分の1）より小さくならない（近い式で）", close(9 / 1e4, 9e-4) and round(1 / 9e-4, -2) == 1100)
check("発展4(2) 近似なしの極限 9μr/((2μr+1)(μr+2)) は 9/(2μr) と0.1%以内", abs(form(5000, 0) / 9e-4 - 1) < 1e-3)
rounds("発展4(3) εr=10 の殻", form(10, 0.729), 0.67, 2)
rounds("発展4(3) 途中の 118.1", 2 * 81 * 0.729, 118.1, 4)
# 流線：中心を通る断面での流束の比（殻／空洞）
def flux_ratio(m, aa=0.9):
    C = form(m, aa**3)
    A = (2 * m + 1) * C / (3 * m)
    F = -(m - 1) * aa**3 * C / (3 * m)
    cav = C * aa**2 / 2
    tot_ = m * (A / 2 + F)
    return (tot_ - cav) / cav


check("発展4(3) 殻と空洞の流束の比：鉄は約1000倍（実際 {:.0f}）、誘電体は約2倍（実際 {:.2f}）".format(flux_ratio(5000), flux_ratio(10)),
      900 < flux_ratio(5000) < 1200 and 1.8 < flux_ratio(10) < 2.4)
zero("発展4 確かめ：μr=1 で 1", Cc.subs(mr, 1) - H0)
zero("発展4 確かめ：a→0 で 3/(μr+2)×3μr/(2μr+1)", sp.limit(Cc, a, 0) / H0 - 3 / (mr + 2) * 3 * mr / (2 * mr + 1))
rounds("発展4 よくある誤り：空洞を μrμ0C とすると", 5000 * form(5000, 0.729), 17, 2)
rounds("発展4 よくある誤り：近い式に εr=10", 9 / (20 * 0.271), 1.7, 2)
rounds("発展4 よくある誤り：2εr(1−a³/b³)", 20 * 0.271, 5.4, 2)
two = shell([0.75, 0.8, 0.95, 1.0], [1, 5000, 1, 5000, 1])
vol = 1 - 0.95**3 + 0.8**3 - 0.75**3
one = shell([0.75, (0.75**3 + vol)**(1 / 3)], [1, 5000, 1])
check(f"発展4 もう一歩：同じ量の鉄でも、2枚に分けたほうがよくさえぎる（{two:.1e} と {one:.1e}）", two < one / 10)

# ───────── 発展5 ─────────
chi, rhow = -9.0e-6, 1.0e3
KK = mu0 * rhow * grav / chi
rounds("発展5(1) B dB/dz [T²/m]", KK, -1.4e3, 2)
rounds("発展5(3) 丸める前の値 [T²/m]", -KK, 1.37e3, 3)
bx, by, bz = [sp.Function(n)(x, y, z) for n in ("Bx", "By", "Bz")]
mx, my, mz = sp.symbols("m_x m_y m_z")
mdB = sp.diff(mx * bx + my * by + mz * bz, x).subs({mx: bx, my: by, mz: bz})
zero("発展5(1) m を一定とみて微分し m ∝ B を入れると (1/2)∂(B²)/∂x", mdB - sp.diff(bx**2 + by**2 + bz**2, x) / 2)
fb = sp.Function("b")(z)
ss = sp.symbols("s", positive=True)
Bs, Bz = -ss / 2 * sp.diff(fb, z), fb - ss**2 / 4 * sp.diff(fb, z, 2)
zero("発展5(2) 回転0：∂B_z/∂s = ∂B_s/∂z（最低次）", sp.diff(Bz, ss) - sp.diff(Bs, z))
zero("発展5(2) 発散0（s⁰ の項）", (sp.diff(ss * Bs, ss) / ss + sp.diff(Bz, z)).subs(ss, 0))
B2 = sp.expand(Bs**2 + Bz**2)
zero("発展5(2) B² の s² の係数 (b′² − 2bb″)/4", B2.coeff(ss, 2) - (sp.diff(fb, z)**2 - 2 * fb * sp.diff(fb, z, 2)) / 4)
zero("発展5(2) (b²)″ = 2(b′² + bb″)", sp.diff(fb**2, z, 2) - 2 * (sp.diff(fb, z)**2 + fb * sp.diff(fb, z, 2)))
B1, B2s, B3 = sp.symbols("b b1 b2", real=True)
zero("発展5(2) 上下の2倍 + 横 = 3b′²", 2 * (B2s**2 + B1 * B3) + (B2s**2 - 2 * B1 * B3) - 3 * B2s**2)


def loopB(sv, zv, n=720):
    """半径1の円電流の磁場（中心の値を1とする）を、ビオ-サバールの法則で直接足す"""
    ph = (np.arange(n) + 0.5) * 2 * pi / n
    rx, ry, rz = sv - np.cos(ph), -np.sin(ph), zv
    r3 = (rx**2 + ry**2 + rz**2)**1.5
    bxv = (np.cos(ph) * rz / r3).sum() / n
    bzv = (-np.sin(ph) * ry - np.cos(ph) * rx) / r3
    return bxv, bzv.sum() / n


check("発展5(3) 軸の上の b(z) = (1+z²)^(−3/2)", all(close(loopB(0, zv)[1], (1 + zv * zv)**-1.5, 1e-9) for zv in (0, 0.3, 0.5, 1.2)))
bbz = lambda t: (1 + t * t)**-1.5
def near_axis(sv, zv):
    b0 = bbz(zv)
    b1 = -3 * zv * (1 + zv**2)**-2.5
    b2 = 3 * (4 * zv**2 - 1) * (1 + zv**2)**-3.5
    return b0**2 + sv**2 / 4 * (b1**2 - 2 * b0 * b2)


check("発展5(2) 軸の近くの B² の式が、直接足した磁場と合う（s=0.03）", all(
    abs(sum(t * t for t in loopB(0.03, zv)) - near_axis(0.03, zv)) < 3e-6 for zv in (0.2, 0.45, 0.6, 0.9)))


def stable(zv):
    hs = 1e-2
    f = lambda sv, zz_: sum(t * t for t in loopB(sv, zz_))
    return (f(0, zv + hs) - 2 * f(0, zv) + f(0, zv - hs)) > 0, (f(hs, zv) - f(0, zv)) > 0


check("発展5(3) 直接足した磁場で：0.36 は上下に不安定、0.40・0.50・0.62 は両方安定、0.65・0.70 は横に不安定",
      stable(0.36) == (False, True) and all(stable(t) == (True, True) for t in (0.40, 0.50, 0.62)) and all(stable(t) == (True, False) for t in (0.65, 0.70)))
qq = sp.symbols("q", positive=True)
bz_ = (1 + z**2)**sp.Rational(-3, 2)
zero("発展5(3) bb″/b′² = (4q−1)/(3q)", sp.simplify(bz_ * sp.diff(bz_, z, 2) / sp.diff(bz_, z)**2) - (4 * z**2 - 1) / (3 * z**2))
check("発展5(3) 端は q=1/7 と 2/5", sp.solve((4 * qq - 1) / (3 * qq) + 1, qq) == [sp.Rational(1, 7)] and sp.solve((4 * qq - 1) / (3 * qq) - sp.Rational(1, 2), qq) == [sp.Rational(2, 5)])
rounds("発展5(3) 下の端 z/a", 1 / math.sqrt(7), 0.38, 2)
rounds("発展5(3) 上の端 z/a", math.sqrt(0.4), 0.63, 2)
rounds("発展5(3) (5/4)^4", 1.25**4, 2.44, 3)
B0sq = -KK * 2 * 0.050 / 3 * 1.25**4
rounds("発展5(3) B0² [T²]", B0sq, 111, 3)
check("発展5(3) 途中の丸めた数でも 111", round(1.37e3 * 0.1 / 3 * 2.44) == 111)
B00 = math.sqrt(B0sq)
rounds("発展5(3) B0 [T]", B00, 11, 2)
W = lambda t: t + 1 / 3 * 1.25**4 * (1 + t * t)**-3       # W/(ρ_m g a)
kap = -chi * B0sq / (2 * mu0) / (rhow * grav * 0.050)
check("発展5 図1：W/(ρga) の係数 (1/3)(5/4)^4", close(kap, 1.25**4 / 3, 1e-9))
dW = lambda t: 1 - 2 * 1.25**4 * t * (1 + t * t)**-4
roots = [optimize.brentq(dW, lo, hi) for lo, hi in ((0.05, 0.37), (0.39, 0.9))]
check("発展5(3) つり合いは2つだけ（z≥0 を細かく調べて符号の変わりが2回）", sum(1 for t in np.linspace(0.00037, 6.00037, 6001)[:-1] if dW(t) * dW(t + 1e-3) < 0) == 2)
check("発展5(3) 1つは z=a/2（谷の底）", close(roots[1], 0.5, 1e-9) and W(0.5) < W(0.45) and W(0.5) < W(0.55))
rounds("発展5(3) もう1つ（山の頂上）z/a", roots[0], 0.27, 2)
for t_, v_ in ((0.50, 0.205), (0.27, 0.204), (0.28, 0.207)):
    rounds(f"発展5(3) z(1+q)^(−4)/a（z = {t_:.2f}a）", t_ * (1 + t_ * t_)**-4, v_, 3)
check("発展5(3) そこは山の頂上で、0.38 より小さい。z(1+q)^(−4) の最大は a/√7", W(roots[0]) > max(W(0.22), W(0.32)) and roots[0] < 1 / math.sqrt(7)
      and close(optimize.minimize_scalar(lambda t: -t * (1 + t * t)**-4, bounds=(0, 1), method="bounded", options={"xatol": 1e-9}).x, 1 / math.sqrt(7), 1e-5))
check("発展5 確かめ：q→∞ で 4/3、双極子 b∝z⁻³ でも 4/3", sp.limit((4 * qq - 1) / (3 * qq), qq, sp.oo) == sp.Rational(4, 3) and sp.simplify(z**-3 * sp.diff(z**-3, z, 2) / sp.diff(z**-3, z)**2) == sp.Rational(4, 3))
check("発展5 確かめ：z=a/2 で bb″=0", (4 * 0.25 - 1) == 0)
rounds("発展5 確かめ：粒のところの磁場／B0", 1.25**-1.5, 0.72, 2)
rounds("発展5 確かめ：粒のところの磁場 [T]", B00 * 1.25**-1.5, 7.6, 2)
rounds("発展5 よくある誤り：力を2倍にすると B dB/dz [T²/m]", KK / 2, -6.8e2, 2)
rounds("発展5 よくある誤り：そのときの B0 [T]", B00 / math.sqrt(2), 7.5, 2)
rounds("発展5 よくある誤り：z=0.70a の bb″/b′²", (4 * 0.49 - 1) / (3 * 0.49), 0.65, 2)
rounds("発展5 もう一歩：ビスマスの |χ| は水の何倍", 1.6e-4 / 9.0e-6, 18, 2)
rounds("発展5 もう一歩：ビスマスの B0 [T]", B00 * math.sqrt(9.8 / (1.6e-4 / 9.0e-6)), 7.8, 2)

# ───────── 総合1 ─────────
V, g, t, er, Ar, N, I, ell, Q, Phi = sp.symbols("V g t epsilon_r A N I ell Q Phi", positive=True)
Eg = V / (g + t / er)
zero("総合1(1) E_m t + E_g g = V", Eg / er * t + Eg * g - V)
zero("総合1(1) D の法線成分がつながる", er * ep * Eg / er - ep * Eg)
zero("総合1(2) P = ε0(εr−1)E_m = (1−1/εr)ε0E_g", ep * (er - 1) * Eg / er - (1 - 1 / er) * ep * Eg)
# 4つの面電荷から、板のところの電場（板自身を除く）を直接足す
sg = ep * Eg
faces = (sg, -(1 - 1 / er) * sg, (1 - 1 / er) * sg)
zero("総合1(2) 板を引く力 = 電極と膜の2面の電場の和 × σ_f = ε0E_g²/2", sg * sum(f / (2 * ep) for f in faces) - ep * Eg**2 / 2)
Cg = 2 * ep * Ar / (g + t / er)
zero("総合1(3) V 一定：F = −ε0E_g²A", V**2 / 2 * sp.diff(Cg, g) + ep * Eg**2 * Ar)
zero("総合1(3) Q 一定：F = −ε0E_g²A", (-sp.diff(Q**2 / (2 * Cg), g)).subs(Q, 2 * Ar * ep * Eg) + ep * Eg**2 * Ar)
fe = e0 * (3.0e6)**2 / 2
rounds("総合1(4) 面積あたり [N/m²]", fe, 40, 2)
rounds("総合1(4) 力 [N]", fe * 2.0e-3, 0.080, 2)
rounds("総合1(4) 何 g の物の重さか", fe * 2.0e-3 / grav * 1e3, 8, 1)
rounds("総合1(4) ε0E_g [C/m²]", e0 * 3.0e6, 2.7e-5, 2)
rounds("総合1(4) 原子1個あたり [C·m]", e0 * 3.0e6 / 1.0e29, 2.7e-34, 2)
rounds("総合1(4) 電荷のずれ [m]", e0 * 3.0e6 / 1.0e29 / qe, 1.7e-15, 2)
check("総合1(4) 原子の大きさ 10⁻¹⁰ m のおよそ6万分の1", 5.5e4 < 1e-10 / (e0 * 3.0e6 / 1.0e29 / qe) < 6.5e4)
Bf = sp.symbols("mu_0", positive=True) * N * I / (2 * g + ell / mr)
m0 = sp.symbols("mu_0", positive=True)
zero("総合1(5) H の循環 = NI", Bf / (mr * m0) * ell + Bf / m0 * 2 * g - N * I)
Lc = m0 * N**2 * Ar / (2 * g + ell / mr)
zero("総合1(6) L = NBA/I", N * Bf * Ar / I - Lc)
# LI²/2 が、鉄とすき間の場のエネルギー B²/(2μ) の体積積分と等しい
zero("総合1(6) LI²/2 = 鉄とすき間の B²/(2μ) の合計", Lc * I**2 / 2 - (Bf**2 / (2 * mr * m0) * Ar * ell + Bf**2 / (2 * m0) * Ar * 2 * g))
zero("総合1(6) I 一定：F = −B²A/μ0", I**2 / 2 * sp.diff(Lc, g) + Bf**2 * Ar / m0)
zero("総合1(6) 磁束一定：F = −B²A/μ0", (-sp.diff((N * Phi)**2 / (2 * Lc), g)).subs(Phi, Bf * Ar) + Bf**2 * Ar / m0)
fm = 1.5**2 / (2 * mu0)
rounds("総合1(7) 面積あたり [N/m²]", fm, 9.0e5, 2)
rounds("総合1(7) 力 [N]", fm * 2.0e-3, 1.8e3, 2)
rounds("総合1(7) 何 kg の物の重さか", fm * 2.0e-3 / grav, 180, 2)
NI = 1.5 / mu0 * (1.0e-3 + 0.40 / 2000)
rounds("総合1(7) NI [A]", NI, 1.4e3, 2)
Hfe = 1.5 / (2000 * mu0)
rounds("総合1(7) 鉄の中の H [A/m]", Hfe, 6.0e2, 2)
rounds("総合1(7) B/μ0 [A/m]", 1.5 / mu0, 1.19e6, 3)
M = 1.5 / mu0 - Hfe
rounds("総合1(7) 磁化 [A/m]", M, 1.2e6, 2)
rounds("総合1(7) 原子1個あたり [A·m²]", M / 8.5e28, 1.4e-23, 2)
rounds("総合1(8) 力の比", fm / fe, 2.2e4, 2)
rounds("総合1(8) 磁場の側の力（3桁）[N/m²]", fm, 8.95e5, 3)
rounds("総合1(8) 電場の側の力（3桁）[N/m²]", fe, 39.8, 3)
rounds("総合1(8) 同じ力の電場 [V/m]", math.sqrt(2 * fm / e0), 4.5e8, 2)
check("総合1(8) 1.5×3.0×10⁸ = 4.5×10⁸ で、放電の150倍", close(1.5 * 3.0e8, 4.5e8) and close(4.5e8 / 3.0e6, 150))
rounds("総合1(8) 同じ H でのアルミニウムの磁化 [A/m]", 2.2e-5 * Hfe, 0.013, 2)
check("総合1(8) 膜が極性分子（水、6.2×10⁻³⁰ C·m、1 m³ に 3.3×10²⁸ 個）でも、そろう割合は 1/1000 より小さい", e0 * 3.0e6 / 3.3e28 / 6.2e-30 < 1e-3)
rounds("総合1(8) 磁化電流の合計 [A]", M * 0.40, 4.8e5, 2)
rounds("総合1(8) 磁化電流 ÷ NI", M * 0.40 / NI, 330, 2)
check("総合1 確かめ：t→0、μr→∞、g→0", sp.limit(Eg, t, 0) == V / g and sp.simplify(sp.limit(Bf, mr, sp.oo) - m0 * N * I / (2 * g)) == 0 and sp.simplify(sp.limit(Bf, g, 0) - mr * m0 * N * I / ell) == 0)
rounds("総合1 よくある誤り：板自身の電場も数えると [N]", 2 * fe * 2.0e-3, 0.16, 2)
rounds("総合1 よくある誤り：すき間を1つだけ数えると NI [A]", 1.5 / mu0 * (0.5e-3 + 0.2e-3), 8.4e2, 2)
rounds("総合1 よくある誤り：すき間の H で磁化を出すと [A/m]", 1999 * 1.5 / mu0, 2.4e9, 2)
rounds("総合1 よくある誤り：原子1個あたり [A·m²]", 1999 * 1.5 / mu0 / 8.5e28, 2.8e-20, 2)
check("総合1 よくある誤り：電子1個分の目安の約3000倍", round(1999 * 1.5 / mu0 / 8.5e28 / 1e-23, -3) == 3000)

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
