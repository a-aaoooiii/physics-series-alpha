#!/usr/bin/env python3
"""第24巻「電磁波Ⅱ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v24/checks/check_v24.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import cmath
import math

import numpy as np
import sympy as sp
from scipy.integrate import quad
from scipy.optimize import brentq, minimize_scalar

x, y, z, t = sp.symbols("x y z t", real=True)
k, w, c, E0, a, b, L, R, d = sp.symbols("k omega c E_0 a b L R d", positive=True)
n1, n2, Z1, Z2, th1, th2 = sp.symbols("n_1 n_2 Z_1 Z_2 theta_1 theta_2", positive=True)
I_ = sp.I
C_ = 3.00e8
EPS0, MU0 = 8.85e-12, 4 * math.pi * 1e-7
Z0 = math.sqrt(MU0 / EPS0)
SIG_CU = 6.0e7
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(u, v_, tol):
    return abs(float(u) - float(v_)) <= tol * abs(float(v_))


def zz(e):
    return sp.simplify(sp.expand(e)) == 0


def near(u, v_, atol):
    return abs(float(u) - float(v_)) <= atol


def deg(v_):
    return math.degrees(v_)


def snell(nA, nB, tA):
    return math.asin(nA * math.sin(tA) / nB)


def fres(nA, nB, tA_deg):
    tA = math.radians(tA_deg)
    tB = snell(nA, nB, tA)
    cA, cB = math.cos(tA), math.cos(tB)
    rs = (nA * cA - nB * cB) / (nA * cA + nB * cB)
    ts = 2 * nA * cA / (nA * cA + nB * cB)
    rp = (nB * cA - nA * cB) / (nB * cA + nA * cB)
    tp = 2 * nB * cA / (nB * cA + nA * cB)
    Ts = nB * cB / (nA * cA) * ts**2
    Tp = nA * cB / (nB * cA) * tp**2
    return dict(tB=tB, rs=rs, ts=ts, rp=rp, tp=tp, Ts=Ts, Tp=Tp)


# ── 第1節 ──
# 位相がそろう：2つの項の和の大きさは、波数が違えば x とともに変わる
A_, B_ = 1.0, 0.4
mags = [abs(A_ * cmath.exp(1j * 1.0 * xx) + B_ * cmath.exp(1j * 1.3 * xx)) for xx in np.linspace(0, 30, 300)]
check("ステップ2：波数が違う2項の和の大きさは x で変わる（|A|−|B| から |A|+|B| まで）", max(mags) > 1.35 and min(mags) < 0.65)
check("ステップ4：境目にそった山の間隔 λ1/sinθ1 = λ2/sinθ2（スネルと同じ）", zz((2 * sp.pi / (n1 * k)) / sp.sin(th1) - (2 * sp.pi / (n2 * k)) / (n1 * sp.sin(th1) / n2)))
check("例題：空気→水 45° で屈折角 32.1°", rel(deg(snell(1.00, 1.33, math.radians(45))), 32.1, 2e-3))
check("例題：水→空気 30° で屈折角 41.7°", rel(deg(math.asin(1.33 * 0.5)), 41.7, 2e-3))
check("例題：見かけの深さ 1.33 m → 1.0 m（小さい角で h/n）", rel(1.33 / 1.33, 1.0, 1e-9) and rel(math.tan(math.asin(0.05 / 1.33)) / math.tan(0.05) * 1.33, 1.0 / 1.0 * 1.0, 2e-3))
check("よくある誤解：45° で比例の値 33.8°、80° で 47.8° と 60.2°", rel(45 / 1.33, 33.8, 2e-3) and rel(deg(snell(1, 1.33, math.radians(80))), 47.8, 2e-3) and rel(80 / 1.33, 60.2, 2e-3))
check("確認問題1.1：60° で屈折角 35.3°、波長 400 nm、間隔 693 nm", rel(deg(snell(1, 1.5, math.radians(60))), 35.3, 2e-3) and rel(600 / 1.5, 400, 1e-9) and rel(600 / math.sin(math.radians(60)), 693, 1e-3) and rel(400 / math.sin(snell(1, 1.5, math.radians(60))), 693, 1e-3))
tp_ = snell(1, 1.5, math.radians(45))
check("確認問題1.2：ずれ d sin(θ−θ')/cosθ' = 0.33 cm", rel(1.0 * math.sin(math.radians(45) - tp_) / math.cos(tp_), 0.329, 3e-3))
Tx = n1 / c * sp.sqrt(x**2 + a**2) + n2 / c * sp.sqrt((L - x)**2 + b**2)
dT = sp.diff(Tx, x)
check("確認問題1.3：T'(x) = (n1 sinθ1 − n2 sinθ2)/c", zz(dT - (n1 / c * x / sp.sqrt(x**2 + a**2) - n2 / c * (L - x) / sp.sqrt((L - x)**2 + b**2))))
check("確認問題1.3：T''(x) > 0（2つの正の項）", zz(sp.diff(Tx, x, 2) - (n1 / c * a**2 / (x**2 + a**2)**sp.Rational(3, 2) + n2 / c * b**2 / ((L - x)**2 + b**2)**sp.Rational(3, 2))))
res = minimize_scalar(lambda xx: 1.0 * math.hypot(xx, 1.0) + 1.5 * math.hypot(3.0 - xx, 2.0), bounds=(0, 3), method="bounded")
xm = res.x
check("確認問題1.3：最小の点でスネルの法則（数値）", rel(1.0 * xm / math.hypot(xm, 1.0), 1.5 * (3.0 - xm) / math.hypot(3.0 - xm, 2.0), 1e-4))

# ── 第2節 ──
check("定義：Z0 = √(μ0/ε0) = μ0 c ≈ 377 Ω", rel(Z0, 376.7, 2e-3) and rel(MU0 * 2.998e8, 376.7, 2e-3))
E1, Er, Et = sp.symbols("E_1 E_r E_t")
sol = sp.solve([E1 + Er - Et, (E1 - Er) / Z1 - Et / Z2], [Er, Et], dict=True)[0]
check("ステップ2：E'1/E1 = (Z2 − Z1)/(Z1 + Z2)、E2/E1 = 2Z2/(Z1 + Z2)", zz(sol[Er] / E1 - (Z2 - Z1) / (Z1 + Z2)) and zz(sol[Et] / E1 - 2 * Z2 / (Z1 + Z2)))
check("ステップ2：R + T = 1（T = (Z1/Z2)|E2/E1|²）", zz(((Z2 - Z1) / (Z1 + Z2))**2 + Z1 / Z2 * (2 * Z2 / (Z1 + Z2))**2 - 1))
check("ステップ2：Z = Z0/n で (n1 − n2)/(n1 + n2)", zz(((1 / n2) - (1 / n1)) / ((1 / n1) + (1 / n2)) - (n1 - n2) / (n1 + n2)))
check("ステップ2：磁場の比 −E'1/E1 は弦の (Z1 − Z2)/(Z1 + Z2)", zz(-(Z2 - Z1) / (Z1 + Z2) - (Z1 - Z2) / (Z1 + Z2)))
check("例題「ガラスの窓」：r = −0.200、R = 0.0400、T = 0.960", rel((1 - 1.5) / 2.5, -0.2, 1e-9) and rel(1.5 * 0.8**2, 0.96, 1e-9))
check("例題「ガラスの窓」：2つの面で約 8%（0.04 + 0.96²×0.04 ≈ 0.077）", rel(0.04 + 0.96**2 * 0.04, 0.0769, 2e-3))
# s 偏光：境界条件から
c1, c2 = sp.symbols("c_1 c_2", positive=True)
sols = sp.solve([E1 + Er - Et, (E1 - Er) * c1 / Z1 - Et * c2 / Z2], [Er, Et], dict=True)[0]
rs_n = (sols[Er] / E1).subs({Z1: 1 / n1, Z2: 1 / n2})
check("ステップ4：r_s = (n1 cosθ1 − n2 cosθ2)/(n1 cosθ1 + n2 cosθ2)", zz(sp.simplify(rs_n) - (n1 * c1 - n2 * c2) / (n1 * c1 + n2 * c2)))
check("ステップ4：t_s = 2n1 cosθ1/(…)", zz(sp.simplify((sols[Et] / E1).subs({Z1: 1 / n1, Z2: 1 / n2})) - 2 * n1 * c1 / (n1 * c1 + n2 * c2)))
H1, Hr, Ht = sp.symbols("H_1 H_r H_t")
solp = sp.solve([H1 + Hr - Ht, Z1 * (H1 - Hr) * c1 - Z2 * Ht * c2], [Hr, Ht], dict=True)[0]
check("ステップ5：r_p = (n2 cosθ1 − n1 cosθ2)/(n2 cosθ1 + n1 cosθ2)", zz(sp.simplify((solp[Hr] / H1).subs({Z1: 1 / n1, Z2: 1 / n2})) - (n2 * c1 - n1 * c2) / (n2 * c1 + n1 * c2)))
check("ステップ5：t_p = 2n2 cosθ1/(…)", zz(sp.simplify((solp[Ht] / H1).subs({Z1: 1 / n1, Z2: 1 / n2})) - 2 * n2 * c1 / (n2 * c1 + n1 * c2)))
# 図2.1 の向き：H = k̂×E/Z（s）と E = Z H×k̂（p）
kin = sp.Matrix([sp.sin(th1), 0, sp.cos(th1)])
kre = sp.Matrix([sp.sin(th1), 0, -sp.cos(th1)])
ey_ = sp.Matrix([0, 1, 0])
check("図2.1(a)：入射 H ∝ (−cosθ, 0, sinθ)、反射 H ∝ (cosθ, 0, sinθ)", zz((kin.cross(ey_) - sp.Matrix([-sp.cos(th1), 0, sp.sin(th1)])).norm()) and zz((kre.cross(ey_) - sp.Matrix([sp.cos(th1), 0, sp.sin(th1)])).norm()))
check("図2.1(b)：入射 E ∝ (cosθ, 0, −sinθ)、反射 E ∝ (−cosθ, 0, −sinθ)", zz((ey_.cross(kin) - sp.Matrix([sp.cos(th1), 0, -sp.sin(th1)])).norm()) and zz((ey_.cross(kre) - sp.Matrix([-sp.cos(th1), 0, -sp.sin(th1)])).norm()))
check("式を読む：θ1 = 0 で r_p = −r_s", zz(((n2 - n1) / (n2 + n1)) + ((n1 - n2) / (n1 + n2))))
aa, bb = sp.symbols("a b", positive=True)
check("ステップ6・確認問題2.2：(a−b)²/(a+b)² + 4ab/(a+b)² = 1", zz(((aa - bb) / (aa + bb))**2 + 4 * aa * bb / (aa + bb)**2 - 1))
f45 = fres(1.0, 1.5, 45)
check("例題 45°：r_s ≈ −0.303、r_p ≈ 0.092、R_s ≈ 0.092、R_p ≈ 0.0085、平均 0.050", rel(f45["rs"], -0.3033, 2e-3) and rel(f45["rp"], 0.0920, 3e-3) and rel(f45["rs"]**2, 0.0920, 3e-3) and rel(f45["rp"]**2, 0.00847, 5e-3) and rel((f45["rs"]**2 + f45["rp"]**2) / 2, 0.0502, 3e-3))
check("例題 45°：R + T = 1（s と p、数値）", rel(f45["rs"]**2 + f45["Ts"], 1, 1e-12) and rel(f45["rp"]**2 + f45["Tp"], 1, 1e-12))
check("確認問題2.1：水 2.0%、ダイヤ 17.2%、ダイヤ→空気 +0.415", near(((1 - 1.33) / 2.33)**2, 0.020, 5e-4) and rel(((1 - 2.42) / 3.42)**2, 0.172, 3e-3) and rel((2.42 - 1) / 3.42, 0.415, 2e-3))
# 角の形
for tdeg in (20, 45, 70):
    f = fres(1.0, 1.7, tdeg)
    t1_, t2_ = math.radians(tdeg), f["tB"]
    good = rel(f["rs"], -math.sin(t1_ - t2_) / math.sin(t1_ + t2_), 1e-10) and rel(f["rp"], math.tan(t1_ - t2_) / math.tan(t1_ + t2_), 1e-10)
    check(f"確認問題2.3(1)：角の形（n = 1.7、θ1 = {tdeg}°）", good)
check("確認問題2.3(2)：45° で r_p = r_s²（n = 1.5、2.4）", rel(fres(1, 1.5, 45)["rp"], fres(1, 1.5, 45)["rs"]**2, 1e-10) and rel(fres(1, 2.4, 45)["rp"], fres(1, 2.4, 45)["rs"]**2, 1e-10))
check("手が止まりやすいところ：ωB_z = k_x E_y（k_y = 0）", zz((sp.Matrix([k, 0, w]).cross(sp.Matrix([0, E0, 0])))[2] - k * E0))

# ── 第3節 ──
s2 = sp.symbols("s", positive=True)
eqB = sp.Eq(n1**2 / n2**2 * s2 + n2**2 / n1**2 * (1 - s2), 1)
sB = sp.solve(eqB, s2)[0]
check("ステップ1：sin²θB = n2²/(n1² + n2²)", zz(sB - n2**2 / (n1**2 + n2**2)))
check("ステップ1：cosθ2 = (n2/n1)cosθB = sinθB", zz((n2 / n1 * n1 / sp.sqrt(n1**2 + n2**2)) - n2 / sp.sqrt(n1**2 + n2**2)))
tB = math.atan(1.5)
check("ステップ1：ガラスで θB = 56.3°、θB + θ2 = 90°", rel(deg(tB), 56.31, 1e-3) and rel(deg(tB) + deg(snell(1, 1.5, tB)), 90, 1e-10))
check("ステップ1：θB で r_p = 0（フレネルの式）", abs(fres(1, 1.5, deg(tB))["rp"]) < 1e-12)
check("ステップ2：θB で r_s ≈ −0.385、R_s ≈ 0.148、反射 7.4%", rel(fres(1, 1.5, deg(tB))["rs"], -0.3846, 1e-3) and rel(fres(1, 1.5, deg(tB))["rs"]**2 / 2, 0.074, 3e-3))
check("例題（水面）：θB = 53.1°、太陽の高さ 36.9°", rel(deg(math.atan(1.33)), 53.1, 1e-3) and rel(90 - deg(math.atan(1.33)), 36.9, 2e-3))
check("ステップ3：θc（ガラス 41.8°）で r → 1", rel(deg(math.asin(1 / 1.5)), 41.8, 1e-3) and rel(fres(1.5, 1, deg(math.asin(1 / 1.5)) - 1e-9)["rs"], 1, 1e-3))
kap45 = math.sqrt(1.5**2 * 0.5 - 1)
check("例題：45° で κ = 0.354 k0、深さ 270 nm（600 nm）", rel(kap45, 0.3536, 1e-3) and rel(600 / (2 * math.pi * kap45), 270, 2e-3))
rs_t = (1.5 * math.cos(math.radians(45)) - 1j * kap45) / (1.5 * math.cos(math.radians(45)) + 1j * kap45)
rp_t = (1.0 * math.cos(math.radians(45)) - 1j * 1.5 * kap45 / 1.0) / (1.0 * math.cos(math.radians(45)) + 1j * 1.5 * kap45 / 1.0)
check("ステップ5：全反射で |r_s| = |r_p| = 1", rel(abs(rs_t), 1, 1e-12) and rel(abs(rp_t), 1, 1e-12))
check("例題：ファイバー 1.46/1.44 で θc = 80.5°（軸から 9.5°）", rel(deg(math.asin(1.44 / 1.46)), 80.5, 1e-3))
check("確認問題3.1：水 θB = 53.1°、θ2 = 36.9°、水中から 36.9° と θc = 48.8°", rel(deg(snell(1, 1.33, math.atan(1.33))), 36.9, 2e-3) and rel(deg(math.atan(1 / 1.33)), 36.9, 2e-3) and rel(deg(math.asin(1 / 1.33)), 48.8, 1e-3))
check("確認問題3.2：NA = √(1.46² − 1.44²) = 0.241、α = 13.9°", rel(math.sqrt(1.46**2 - 1.44**2), 0.241, 2e-3) and near(deg(math.asin(math.sqrt(1.46**2 - 1.44**2))), 13.9, 0.05))
kx_, kap_, w_, mu_ = sp.symbols("k_x kappa omega mu", positive=True)
Bt = sp.Matrix([kx_, 0, I_ * kap_]).cross(sp.Matrix([0, E0, 0])) / w_
check("確認問題3.3(1)：B̃ = (E0/ω)(−iκ, 0, k_x)", zz((Bt - E0 / w_ * sp.Matrix([-I_ * kap_, 0, kx_])).norm()))
Sz = -sp.Rational(1, 2) * sp.re(E0 * sp.conjugate(Bt[0] / mu_))
Sx = sp.Rational(1, 2) * sp.re(E0 * sp.conjugate(Bt[2] / mu_))
check("確認問題3.3(2)：⟨S_z⟩ = 0、⟨S_x⟩ = k_x E0²/(2μω) > 0", zz(Sz) and zz(Sx - kx_ * E0**2 / (2 * mu_ * w_)))
check("確認問題3.3(3)：60° で深さ 115 nm", rel(600 / (2 * math.pi * math.sqrt(1.5**2 * 0.75 - 1)), 115, 3e-3))

# ── 第4節 ──
a1, a2, p1, p2 = sp.symbols("a_1 a_2 phi_1 phi_2", real=True)
I12 = sp.Rational(1, 2) * sp.expand((a1 * sp.exp(I_ * p1) + a2 * sp.exp(I_ * p2)) * (a1 * sp.exp(-I_ * p1) + a2 * sp.exp(-I_ * p2)))
check("ステップ1：|Ẽ1 + Ẽ2|²/2 = a1²/2 + a2²/2 + a1a2 cos(φ1−φ2)", zz(sp.simplify(sp.expand_complex(I12) - (a1**2 / 2 + a2**2 / 2 + a1 * a2 * sp.cos(p1 - p2)))))
check("式を読む：I1 = I2 = I0 で 4I0 cos²(Δφ/2)", zz(sp.simplify(2 + 2 * sp.cos(x) - 4 * sp.cos(x / 2)**2)))
check("ステップ2：白い光 Δf ≈ 3×10¹⁴ Hz、ℓ ≈ 1 μm；1 MHz で 300 m", rel(C_ / 400e-9 - C_ / 700e-9, 3.2e14, 2e-2) and 0.8e-6 < C_ / (C_ / 400e-9 - C_ / 700e-9) < 1.2e-6 and rel(C_ / 1e6, 300, 1e-9))
check("例題：縞の間隔 5.1 mm", rel(633e-9 * 2.0 / 0.25e-3, 5.06e-3, 2e-3))
check("ステップ5：膜の中の位相 2π(2d)/(λ0/n) = 2π·2nd/λ0", zz(2 * sp.pi * 2 * d / (L / n1) - 2 * sp.pi * 2 * n1 * d / L))
check("例題（反射防止膜）：d = 99.6 nm、r1 = −0.1597、r2 = −0.0483、−0.1597 − (−0.0483) ≈ −0.111、0.111² ≈ 0.012、裸 0.043", rel(550 / (4 * 1.38), 99.6, 1e-3) and rel((1 - 1.38) / 2.38, -0.1597, 1e-3) and rel((1.38 - 1.52) / 2.90, -0.0483, 1e-3) and rel(-0.1597 + 0.0483, -0.111, 5e-3) and round(0.111**2, 3) == 0.012 and rel(((1 - 1.52) / 2.52)**2, 0.0426, 2e-3))
check("確認問題4.1：λ = 600 nm、水で 3.4 mm", rel(4.5e-3 * 0.20e-3 / 1.50, 600e-9, 1e-9) and rel(4.5 / 1.33, 3.38, 2e-3))
strong = [1330 / (m + 0.5) for m in range(6) if 400 <= 1330 / (m + 0.5) <= 700]
weak = [1330 / m for m in range(1, 6) if 400 <= 1330 / m <= 700]
check("確認問題4.2：強め合う 532 nm、弱め合う 665・443 nm", len(strong) == 1 and rel(strong[0], 532, 1e-9) and len(weak) == 2 and rel(weak[0], 665, 1e-9) and rel(weak[1], 443.3, 1e-3))
check("確認問題4.3(1)：R − √(R² − r²) ≈ r²/(2R)", zz(sp.series(R - sp.sqrt(R**2 - x**2), x, 0, 4).removeO() - x**2 / (2 * R)))
check("確認問題4.3(3)：r1 = 0.77 mm、r10 = 2.4 mm", rel(math.sqrt(589e-9), 7.67e-4, 2e-3) and rel(math.sqrt(10 * 589e-9), 2.43e-3, 3e-3))

# ── 第5節 ──
eps = sp.symbols("epsilon")
ser = sp.series(sp.sqrt(1 + eps), eps, 0, 3).removeO()
check("ステップ2：√(1+ε) ≈ 1 + ε/2 − ε²/8", zz(ser - (1 + eps / 2 - eps**2 / 8)))
sth = sp.symbols("s_theta", positive=True)
rr = sp.series(sp.sqrt(R**2 - 2 * x * R * sth + x**2), x, 0, 3).removeO()
check("ステップ2：r(x) ≈ R − x sinθ + x²cos²θ/(2R)", zz(sp.simplify(rr - (R - x * sth + x**2 * (1 - sth**2) / (2 * R)))))
check("確認問題5.2(1)：落とす位相 ≤ πa²/(4λR)", zz((2 * sp.pi / L) / (2 * R) * (a / 2)**2 - sp.pi * a**2 / (4 * L * R)))
kxs = sp.symbols("k_x", positive=True)
check("ステップ4：∫_{−a/2}^{a/2} e^{−ik_x x} dx = 2 sin(k_x a/2)/k_x", zz(sp.simplify(sp.integrate(sp.exp(-I_ * kxs * x), (x, -a / 2, a / 2)).rewrite(sp.sin) - 2 * sp.sin(kxs * a / 2) / kxs)))
bmax = brentq(lambda bb_: math.tan(bb_) - bb_, math.pi + 0.1, 1.5 * math.pi - 1e-6)
check("ステップ4：2番目の山の高さ 4.7%", rel((math.sin(bmax) / bmax)**2, 0.0472, 3e-3))
check("例題：a²/λ = 0.016 m、最初の0 12.7 mm、帯の幅 25 mm（250倍）", rel((1e-4)**2 / 633e-9, 0.0158, 1e-2) and rel(2.0 * 6.33e-3, 0.01266, 1e-3) and rel(2 * 12.66 / 0.10, 253, 1e-2))
check("ステップ5：e^{−ik_x d/2} + e^{ik_x d/2} = 2cos(k_x d/2)", zz(sp.simplify((sp.exp(-I_ * kxs * d / 2) + sp.exp(I_ * kxs * d / 2)).rewrite(sp.cos) - 2 * sp.cos(kxs * d / 2))))
check("よくある誤解：1 mm の光で 6×10⁻⁴ rad、1 km で 0.6 m", rel(633e-9 / 1e-3, 6.3e-4, 1e-2) and rel(633e-9 / 1e-3 * 1e3, 0.63, 1e-2))
check("確認問題5.1：a = 0.10 mm", rel(2 * 633e-9 * 1.5 / 0.019, 1.0e-4, 1e-3))
check("確認問題5.2(2)：a²/λ = 0.016 m と 39 m", rel((0.10e-3)**2 / 633e-9, 0.0158, 1e-2) and rel((5.0e-3)**2 / 633e-9, 39.5, 1e-2))
missing = [m for m in range(-9, 10) if m != 0 and m % 3 == 0]
check("確認問題5.3：欠けるのは m = ±3, ±6, …、帯の中は5本", missing == [-9, -6, -3, 3, 6, 9] and len([m for m in range(-5, 6) if abs(m) < 3]) == 5)

# ── 第6節 ──
ph = sp.symbols("phi", real=True)
for N_ in (2, 3, 5):
    S = sum(sp.exp(-I_ * j * ph) for j in range(N_))
    val = [complex(abs(complex(S.subs(ph, pv).evalf()))**2) for pv in (0.3, 1.1, 2.0)]
    ref = [(math.sin(N_ * pv / 2) / math.sin(pv / 2))**2 for pv in (0.3, 1.1, 2.0)]
    check(f"ステップ1：|S|² = sin²(Nφ/2)/sin²(φ/2)（N = {N_}、数値）", all(rel(v_.real, r_, 1e-10) for v_, r_ in zip(val, ref)))
check("ステップ1：|1 − e^{−iθ}| = 2|sin(θ/2)|", all(rel(abs(1 - cmath.exp(-1j * th)), 2 * abs(math.sin(th / 2)), 1e-12) for th in (0.4, 1.7, 3.0)))
check("式を読む：N = 2 で sin²φ/sin²(φ/2) = 4cos²(φ/2)", zz(sp.simplify(sp.sin(ph)**2 / sp.sin(ph / 2)**2 - 4 * sp.cos(ph / 2)**2)))
check("ステップ4：dsinθ = mλ + λ/N と m(λ+Δλ) から λ/Δλ = mN", zz(sp.solve(sp.Eq(k * (L + sp.Symbol("D")), k * L + L / sp.Symbol("N")), sp.Symbol("D"))[0] - L / (k * sp.Symbol("N"))))
dg = 1e-3 / 600
check("ステップ3：600本/mm で 400 nm 13.9°、700 nm 24.8°、700 nm は2次まで", rel(deg(math.asin(400e-9 / dg)), 13.9, 2e-3) and rel(deg(math.asin(700e-9 / dg)), 24.8, 2e-3) and int(dg / 700e-9) == 2)
check("例題（ナトリウム）：λ/Δλ ≈ 980", rel(589.3 / 0.6, 982, 1e-3))
check("例題（目）：2.2×10⁻⁴ rad（約 0.8 分）、10 cm で 6.7×10⁻⁶ rad（約 1.4 秒）", rel(1.22 * 550e-9 / 3e-3, 2.24e-4, 1e-2) and rel(deg(1.22 * 550e-9 / 3e-3) * 60, 0.77, 1e-2) and rel(1.22 * 550e-9 / 0.1, 6.71e-6, 1e-2) and rel(deg(1.22 * 550e-9 / 0.1) * 3600, 1.38, 1e-2))
check("確認問題6.1：500本/mm、600 nm で m ≤ 3、17.5°・36.9°・64.2°", int(2.0e-6 / 600e-9) == 3 and near(deg(math.asin(0.3)), 17.5, 0.05) and near(deg(math.asin(0.6)), 36.9, 0.05) and near(deg(math.asin(0.9)), 64.2, 0.05))
check("確認問題6.2：N = 3 の0は 1/3・2/3、φ = π で 1/9", abs(math.sin(3 * math.pi / 3)) < 1e-12 and abs(math.sin(3 * 2 * math.pi / 3)) < 1e-12 and rel((math.sin(3 * math.pi / 2) / math.sin(math.pi / 2))**2 / 9, 1 / 9, 1e-12))
check("確認問題6.3：ヘッドライト約 7 km、幅 3.3 mm", rel(1.2 / (1.22 * 550e-9 / 4e-3), 7150, 1e-2) and rel(980 / 300, 3.27, 1e-2))

# ── 第7節 ──
sig, eps_, mu = sp.symbols("sigma epsilon mu", positive=True)
check("ステップ2：σ − iωε = −iω(ε + iσ/ω)", zz(sig - I_ * w * eps_ - (-I_ * w * (eps_ + I_ * sig / w))))
kk = (1 + I_) / sp.sqrt(2 / (mu * sig * w))
check("ステップ3：k = (1+i)/δ は k² = iμσω を満たす", zz(sp.simplify(kk**2 - I_ * mu * sig * w)))
check("ステップ3：√i = (1+i)/√2", zz(sp.expand(((1 + I_) / sp.sqrt(2))**2) - I_))
delta = lambda f, s=SIG_CU, m=MU0: math.sqrt(2 / (m * s * 2 * math.pi * f))
check("例題：銅 δ = 0.065/√f、50 Hz 9.2 mm、1 MHz 65 μm、1 GHz 2.1 μm", rel(delta(1) , 0.0650, 2e-3) and rel(delta(50), 9.19e-3, 2e-3) and rel(delta(1e6), 6.50e-5, 2e-3) and rel(delta(1e9), 2.05e-6, 3e-3))
check("ステップ3：銅 1 GHz で σ/(ε0ω) ≈ 10⁹", 0.5e9 < SIG_CU / (EPS0 * 2 * math.pi * 1e9) < 2e9)
check("ステップ3：e^{−2π} ≈ 0.0019", rel(math.exp(-2 * math.pi), 0.00187, 1e-2))
Hfac = kk / (mu * w)
check("ステップ4：H̃/Ẽ の偏角 +45°（磁場は 45° 遅れる）", zz(sp.simplify(sp.arg(sp.expand(Hfac)) - sp.pi / 4)))
check("ステップ4：|E|/|H| = μωδ/√2 = √(μω/σ)", zz(sp.simplify((mu * w * sp.sqrt(2 / (mu * sig * w)) / sp.sqrt(2))**2 - mu * w / sig)))
check("ステップ4：銅 1 GHz で 0.011 Ω（377 Ω の約 3 万分の1）", rel(math.sqrt(MU0 * 2 * math.pi * 1e9 / SIG_CU), 0.01147, 2e-3) and 30000 < Z0 / math.sqrt(MU0 * 2 * math.pi * 1e9 / SIG_CU) < 35000)
zc = sp.symbols("z")
check("ステップ5：−(1−z)/(1+z) ≈ −(1 − 2z)", zz(sp.series(-(1 - zc) / (1 + zc), zc, 0, 2).removeO() + (1 - 2 * zc)))
Zc = (1 - I_) * mu * w * sp.sqrt(2 / (mu * sig * w)) / 2
check("ステップ5：Z = (1−i)μωδ/2 は E/H", zz(sp.simplify(Zc - 1 / Hfac)))
check("確認問題7.1：海水 10 kHz で 9.0×10⁴、1 MHz で 900、δ = 2.5 m・0.25 m", rel(4.0 / (80 * EPS0 * 2 * math.pi * 1e4), 9.0e4, 1e-2) and rel(4.0 / (80 * EPS0 * 2 * math.pi * 1e6), 900, 1e-2) and rel(delta(1e4, 4.0), 2.52, 1e-2) and rel(delta(1e6, 4.0), 0.252, 1e-2))
check("確認問題7.2(2)：μ|H|²/(ε|E|²) = σ/(εω)", zz(sp.simplify(mu / eps_ * (sig / (mu * w)) - sig / (eps_ * w))))
ReZ10 = MU0 * 2 * math.pi * 1e10 * delta(1e10) / 2
check("確認問題7.3：10 GHz で δ = 0.65 μm、Re Z = 0.026 Ω、1 − R = 2.7×10⁻⁴", rel(delta(1e10), 6.50e-7, 2e-3) and rel(ReZ10, 0.02565, 2e-3) and rel(4 * ReZ10 / 376.7, 2.72e-4, 1e-2))
# 1 − R の近似と正確な値
Zcx = (1 - 1j) * ReZ10
rx = (Zcx - Z0) / (Zcx + Z0)
check("ステップ5：正確な 1 − |r|² と 4ReZ/Z0 の一致（10 GHz）", rel(1 - abs(rx)**2, 4 * ReZ10 / Z0, 1e-3))

# ── 第8節 ──
kz = sp.symbols("k_z", positive=True)
Ey = E0 * sp.sin(sp.pi * x / a) * sp.exp(I_ * (kz * z - w * t))
wave = sp.diff(Ey, x, 2) + sp.diff(Ey, z, 2) - sp.diff(Ey, t, 2) / c**2
check("ステップ2：TE10 は k_z² = ω²/c² − (π/a)² で波動方程式を満たす", zz(sp.simplify((wave / Ey).subs(kz, sp.sqrt(w**2 / c**2 - (sp.pi / a)**2)))))
check("ステップ2：x = 0, a で E_y = 0", Ey.subs(x, 0) == 0 and zz(Ey.subs(x, a)))
rotE = sp.Matrix([-sp.diff(Ey, z), 0, sp.diff(Ey, x)])
Bv = rotE / (I_ * w)
check("ステップ2：B_x = −(k_z/ω)E_y、B_z = −i(π/(ωa))E0 cos(πx/a)e^{…}", zz(sp.simplify(Bv[0] + kz / w * Ey)) and zz(sp.simplify(Bv[2] + I_ * sp.pi / (w * a) * E0 * sp.cos(sp.pi * x / a) * sp.exp(I_ * (kz * z - w * t)))))
check("ステップ2：x = 0, a で B_x = 0", zz(Bv[0].subs(x, 0)) and zz(Bv[0].subs(x, a)))
check("ステップ2：rot E = iωB の B は div B = 0", zz(sp.diff(Bv[0], x) + sp.diff(Bv[2], z)))
m_, p_ = sp.symbols("m p", positive=True, integer=True)
Aa, Bb = sp.symbols("A B")
Ex4 = Aa * sp.cos(m_ * sp.pi * x / a) * sp.sin(p_ * sp.pi * y / b)
Ey4 = Bb * sp.sin(m_ * sp.pi * x / a) * sp.cos(p_ * sp.pi * y / b)
dv = sp.diff(Ex4, x) + sp.diff(Ey4, y)
check("ステップ4：div E = 0 ⇔ (mπ/a)A + (pπ/b)B = 0", zz(sp.simplify(dv + (m_ * sp.pi / a * Aa + p_ * sp.pi / b * Bb) * sp.sin(m_ * sp.pi * x / a) * sp.sin(p_ * sp.pi * y / b))))
check("ステップ4：壁で接線成分0（E_x は y = 0, b、E_y は x = 0, a）", zz(Ex4.subs(y, 0)) and zz(Ex4.subs(y, b)) and zz(Ey4.subs(x, 0)) and zz(Ey4.subs(x, a)))
aW, bW = 22.86e-3, 10.16e-3
check("例題：WR-90 の f10 = 6.56、f20 = 13.1、f01 = 14.8 GHz", near(C_ / (2 * aW) / 1e9, 6.56, 0.005) and near(C_ / aW / 1e9, 13.1, 0.05) and near(C_ / (2 * bW) / 1e9, 14.8, 0.05))
kz10 = math.sqrt((2 * math.pi * 1e10 / C_)**2 - (math.pi / aW)**2)
check("例題：10 GHz で k_z ≈ 158 rad/m、管の中の波長 39.8 mm（まるめの一致）", rel(kz10, 158.2, 2e-3) and round(2 * math.pi / kz10 * 1e3, 1) == 39.8)
check("ステップ5：2つの平面波の和 = sin(πx/a)e^{ik_z z}", zz(sp.simplify(((sp.exp(I_ * (sp.pi * x / a + kz * z)) - sp.exp(I_ * (-sp.pi * x / a + kz * z))) / (2 * I_)).rewrite(sp.sin) - sp.sin(sp.pi * x / a) * sp.exp(I_ * kz * z))))
wd = c * sp.sqrt(kz**2 + (sp.pi / a)**2)
check("ステップ6：v_g = dω/dk_z = c²k_z/ω、v_p v_g = c²", zz(sp.simplify(sp.diff(wd, kz) - c**2 * kz / wd)) and zz(sp.simplify(sp.diff(wd, kz) * wd / kz - c**2)))
check("ステップ6：10 GHz で v_g ≈ 0.755c、v_p ≈ 1.32c", rel(kz10 / (2 * math.pi * 1e10 / C_), 0.755, 2e-3) and rel((2 * math.pi * 1e10 / C_) / kz10, 1.324, 2e-3))
kz12 = math.sqrt((2 * math.pi * 12e9 / C_)**2 - (math.pi / aW)**2)
check("確認問題8.1：12 GHz は TE10 だけ、k_z = 210 rad/m、29.9 mm、2.51・3.58×10⁸ m/s", C_ / (2 * aW) < 12e9 < C_ / aW and rel(kz12, 210.4, 2e-3) and rel(2 * math.pi / kz12 * 1e3, 29.9, 2e-3) and rel(C_**2 * kz12 / (2 * math.pi * 12e9), 2.51e8, 2e-3) and rel(2 * math.pi * 12e9 / kz12, 3.58e8, 2e-3))
kapT = math.sqrt((math.pi / 10)**2 - (2 * math.pi * 1e6 / C_)**2)
check("確認問題8.2：トンネル 15 MHz、κ ≈ 0.31 /m、100 m で e^{−31}", rel(C_ / 20 / 1e6, 15, 1e-9) and rel(kapT, 0.3135, 2e-3) and rel(math.exp(-kapT * 100), 2.4e-14, 0.3) and 80e6 > C_ / 20)
check("確認問題8.3：a = L = 0.30 m で 707 MHz", rel(C_ / 2 * math.sqrt(2) / 0.30, 7.07e8, 2e-3))

# ── 入口テスト ──
check("入口1：E2 = (3, 0, 2) V/m", rel(2 * 4 / 4, 2, 1e-12))
check("入口2：λ = 1.26 μm、36.9°、k = 1.57×10⁷ rad/m", rel(2 * math.pi / 5e6, 1.257e-6, 1e-3) and rel(deg(math.acos(0.8)), 36.87, 1e-3) and rel(1.5 * 2 * math.pi / 600e-9, 1.571e7, 1e-3))
check("入口3：R = 0.25、T = 0.75", rel(((1 - 3) / 4)**2, 0.25, 1e-12) and rel(12 / 16, 0.75, 1e-12))
check("入口4：四角い山 2 sin(ka)/k、2つの山 2cos(kx0)f̃", zz(sp.simplify(sp.integrate(sp.exp(-I_ * k * x), (x, -a, a)).rewrite(sp.sin) - 2 * sp.sin(k * a) / k)))
check("入口5：√i = ±(1+i)/√2、⟨cos·sin⟩ = 0", abs(((1 + 1j) / math.sqrt(2))**2 - 1j) < 1e-12 and abs(quad(lambda tt: math.cos(tt) * math.sin(tt), 0, 2 * math.pi)[0]) < 1e-12)

# ── 到達テスト ──
f60 = fres(1.0, 1.5, 60)
check("到達1：35.3°、r_s = −0.420、R_s = 0.177、r_p = −0.042、R_p = 0.0018、T_s = 0.823、自然光 0.089", rel(deg(f60["tB"]), 35.26, 1e-3) and rel(f60["rs"], -0.4202, 1e-3) and rel(f60["rs"]**2, 0.1766, 2e-3) and rel(f60["rp"], -0.0424, 3e-3) and rel(f60["rp"]**2, 0.0018, 2e-2) and rel(f60["Ts"], 0.8234, 1e-3) and rel((f60["rs"]**2 + f60["rp"]**2) / 2, 0.0892, 2e-3))
check("到達2：n ≥ √2、深さ 225 nm", rel(math.sqrt(2), 1.414, 1e-3) and rel(500 / (2 * math.pi * kap45), 225, 2e-3))
check("到達2：r_s = (3−i)/(3+i)、r_p = (4−3i)/(4+3i)、位相の差 36.9°", abs(rs_t - (3 - 1j) / (3 + 1j)) < 1e-12 and abs(rp_t - (4 - 3j) / (4 + 3j)) < 1e-12 and rel(deg(cmath.phase(rs_t) - cmath.phase(rp_t)), 36.87, 1e-3))
check("到達3：θB = 56.3°、反射 7.4%、p : s = 1 : 0.852", rel(fres(1, 1.5, deg(tB))["rs"]**2 / 2, 0.0740, 3e-3) and rel(1 - fres(1, 1.5, deg(tB))["rs"]**2, 0.852, 1e-3))
Dw = 589e-9 * 0.10 / (2 * 0.50e-3)
check("到達4：D = 59 μm、水で 0.38 mm、白い光は x < 0.85 mm", rel(Dw, 5.89e-5, 1e-3) and rel(0.50 / 1.33, 0.376, 2e-3) and rel(0.5e-6 * 0.10 / Dw, 0.85e-3, 1e-2))
gw = 0.37
val, _ = quad(lambda xx: math.exp(-xx**2 / (2 * 0.5**2)) * math.cos(gw * xx), -20, 20)
check("到達5：ガウスのフーリエ変換 √(2π) w e^{−k²w²/2}（数値）", rel(val, math.sqrt(2 * math.pi) * 0.5 * math.exp(-gw**2 * 0.5**2 / 2), 1e-8))
check("到達5：θe = λ/(2πw) = 2.0×10⁻⁴ rad、1 km で 0.40 m", near(633e-9 / (2 * math.pi * 0.5e-3), 2.0e-4, 0.05e-4) and rel(2 * 1000 * 633e-9 / (2 * math.pi * 0.5e-3), 0.403, 2e-3))
check("到達6：23.2°・17.0°、2次まで、2次の 486.1 は 35.7°、Δλ = 0.055 nm", rel(deg(math.asin(656.3e-9 / dg)), 23.19, 1e-3) and rel(deg(math.asin(486.1e-9 / dg)), 16.96, 1e-3) and int(dg / 656.3e-9) == 2 and rel(deg(math.asin(2 * 486.1e-9 / dg)), 35.7, 2e-3) and rel(656.3 / 12000, 0.0547, 1e-2))
check("到達7：0.30 mm、4.2 cm、表面の電場 1.9×10⁻⁴ 倍、0.27 W", rel(delta(1e6) * math.log(100), 2.99e-4, 2e-3) and rel(delta(50) * math.log(100), 0.0423, 2e-3) and rel(abs(2 * Zcx / (Zcx + Z0)), 1.93e-4, 1e-2) and rel(4 * ReZ10 / Z0 * 1000, 0.272, 1e-2))
kz9 = math.sqrt((2 * math.pi * 9e9 / C_)**2 - (math.pi / aW)**2)
check("到達8：k_z = 129 rad/m、v_g = 2.05×10⁸ m/s、49 ns と 33 ns、46.8°、4.37 GHz", rel(kz9, 129.0, 2e-3) and rel(C_**2 * kz9 / (2 * math.pi * 9e9), 2.053e8, 2e-3) and rel(10 / (C_**2 * kz9 / (2 * math.pi * 9e9)) * 1e9, 48.7, 2e-3) and rel(deg(math.acos(kz9 / (2 * math.pi * 9e9 / C_))), 46.8, 2e-3) and rel(C_ / (2 * 1.5 * aW) / 1e9, 4.37, 2e-3))

# ── 審査（第24巻）の直し込みで変えた数・足した検算 ──
f60b = fres(1.0, 1.5, 60)
check("到達1(1)：35.3° は 60°/1.50 = 40.0° より 4.7° 小さい", rel(40.0 - deg(f60b["tB"]), 4.7, 1e-2))
check("到達2(2)：境目にそった山の間隔 500/(1.50 sin45°) ≈ 471 nm", rel(500 / (1.50 * math.sin(math.radians(45))), 471, 2e-3))
tB173 = math.atan(1.73)
f173 = fres(1, 1.73, deg(tB173))
check("到達3：n = 1.73 で θB ≈ 60.0°、R_s = 0.250、反射 12.5%、T_s = 0.750、R_p ≈ 0",
      rel(deg(tB173), 60.0, 1e-3) and rel(f173["rs"]**2, 0.250, 5e-3) and rel(f173["rs"]**2 / 2, 0.125, 5e-3) and rel(1 - f173["rs"]**2, 0.750, 5e-3) and abs(f173["rp"]) < 1e-3
      and rel((math.sin(math.radians(30)) / math.sin(math.radians(90)))**2, 0.25, 1e-12))
check("到達5(5)：縞の間隔 λ/d = 633e-9/5.0e-3 ≈ 1.3×10⁻⁴ rad、1 km で 0.13 m、幅 0.40 m に約3本",
      rel(633e-9 / 5.0e-3, 1.27e-4, 1e-2) and rel(1000 * 633e-9 / 5.0e-3, 0.13, 3e-2) and 2.5 < 0.40 / (1000 * 633e-9 / 5.0e-3) < 3.5)
check("到達6(2)：1.22 × 656.3e-9 / 0.020 ≈ 4.0×10⁻⁵ rad（約 8 秒）", rel(1.22 * 656.3e-9 / 0.020, 4.0e-5, 1e-2) and rel(math.degrees(1.22 * 656.3e-9 / 0.020) * 3600, 8.3, 1e-2))
w245 = 2 * math.pi * 2.45e9
Z245 = math.sqrt(MU0 * w245 / 6.0e7)
ReZ245 = MU0 * w245 * delta(2.45e9) / 2
Zc245 = (1 - 1j) * ReZ245
check("到達7(3)(4)：2.45 GHz で |Z| ≈ 0.018 Ω、|1 + r| ≈ 9.5×10⁻⁵、Re Z ≈ 0.0127 Ω、1 − R ≈ 1.35×10⁻⁴（厳密な |r|² とも一致）、0.13 W",
      rel(Z245, 0.0180, 1e-2) and rel(abs(2 * Zc245 / (Zc245 + Z0)), 9.5e-5, 1e-2) and rel(ReZ245, 0.0127, 1e-2) and rel(4 * ReZ245 / Z0, 1.35e-4, 1e-2)
      and rel(1 - abs((Zc245 - Z0) / (Zc245 + Z0))**2, 4 * ReZ245 / Z0, 1e-3) and round(4 * ReZ245 / Z0 * 1000, 2) == 0.13)
check("7-1：銅の ε0/σ ≈ 1.5×10⁻¹⁹ s", rel(8.854e-12 / 5.96e7, 1.5e-19, 2e-2))
check("7-8：1 GHz で T/8 = 1.25×10⁻¹⁰ s", rel(1 / (8 * 1.0e9), 1.25e-10, 1e-12))
check("第6節：円い穴の 1.22 は J1 の最初の0 3.8317 を π で割った値", rel(3.8317 / math.pi, 1.22, 2e-3))
check("第5節 よくある誤解：中心から最初の暗いところまで 1 km で 0.63 m（帯の幅は 1.27 m）", rel(1000 * 633e-9 / 1.0e-3, 0.633, 1e-3) and round(2 * 1000 * 633e-9 / 1.0e-3, 2) == 1.27)
check("第6節 例題：500 本/mm で 2 mm は 1000 本 ≥ 982", 500 * 2 >= 982)
check("第3節 臨界角に近づくと r_p → 1 も（n = 1.5 から 1.0）", abs(abs(fres(1.5, 1.0, math.degrees(math.asin(1 / 1.5)) * (1 - 1e-9))["rp"]) - 1) < 1e-3 and abs(abs(fres(1.5, 1.0, math.degrees(math.asin(1 / 1.5)) * (1 - 1e-9))["rs"]) - 1) < 1e-3)

print("すべて OK" if ok_all else "NG があります")
