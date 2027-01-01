#!/usr/bin/env python3
"""問題集 第24巻「電磁波Ⅱ」基本1〜10 の検算（甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と数値
（境界条件の連立方程式、数値積分、波の和）で確かめる。書式は本編 volumes/v01/checks/check_v01.py と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p24/checks/check_p24_kihon.py"""
import cmath
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad

ok_all = True
pi = math.pi
C = 3.00e8
DEG = 180 / pi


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


def sind(x):
    return math.sin(x / DEG)


def cosd(x):
    return math.cos(x / DEG)


def boundary(Z1, Z2, c1=1.0, c2=1.0):
    """E1 + E1' = E2、(E1 − E1') c1/Z1 = E2 c2/Z2 を連立方程式として解く（s 偏光。垂直なら c1 = c2 = 1）。(E1'/E1, E2/E1)"""
    A = np.array([[1, -1], [-c1 / Z1, -c2 / Z2]], dtype=complex)
    b = np.array([-1, -c1 / Z1], dtype=complex)
    return np.linalg.solve(A, b)


def fresnel(n1, n2, th):
    """s は電場の連立方程式、p は磁場の強さの連立方程式（1/Z を Z に置きかえたもの）で、反射の比を求める"""
    c1 = math.cos(th)
    c2 = cmath.sqrt(1 - (n1 * math.sin(th) / n2) ** 2)
    rs = boundary(1 / n1, 1 / n2, c1, c2)[0]
    rp = boundary(n1, n2, c1, c2)[0]
    return rs, rp


# ── 基本1　曲がり方を決めるのは、波の速さ ───────────────────────
check("基本1 表の sin の値（10°, 13°, 20°, 26°, 30°, 40°）", all(shown(sind(a), t) for a, t in ((10, "0.17"), (13, "0.22"), (20, "0.34"), (26, "0.44"), (30, "0.50"), (40, "0.64"))))
v1, v2, n1, n2, t1, t2, f = sp.symbols("v1 v2 n1 n2 t1 t2 f", positive=True)
cs = sp.symbols("c", positive=True)
gap = lambda v, t: v / f / sp.sin(t)  # noqa: E731  境目の上の山の間隔 λ/sinθ
s2 = sp.solve(sp.Eq(gap(v1, t1), v2 / f / sp.Symbol("S2")), sp.Symbol("S2"))[0]
check("基本1(1) 山の間隔が等しい → sinθ2 = (v2/v1) sinθ1", eq(s2, v2 / v1 * sp.sin(t1)))
check("基本1(1) v = c/n なら n1 sinθ1 = n2 sinθ2", eq(n2 * s2.subs({v1: cs / n1, v2: cs / n2}), n1 * sp.sin(t1)))
# 数値：平面波の山を境目 y = 0 で並べて、間隔を測る（波数ベクトルの x 成分が等しいことを確かめる）
spd = [math.sqrt(9.8 * h) for h in (10, 2.5, 0.40)]
check("基本1(2) √(gh) の比 1 : 1/2 : 1/5", close(spd[1] / spd[0], 0.5) and close(spd[2] / spd[0], 0.2))
S = [sind(60), sind(60) / 2, sind(60) / 5]
check("基本1(2) sinθ = √3/4 ≈ 0.43、√3/10 ≈ 0.17", close(S[1], math.sqrt(3) / 4) and close(S[2], math.sqrt(3) / 10) and shown(S[1], "0.43") and shown(S[2], "0.17"))
check("基本1(2) 角は約 26° と 10°", shown(math.asin(S[1]) * DEG, "26") and shown(math.asin(S[2]) * DEG, "10"))
check("基本1(3) 音：sinθ1 = 340/1500 ≈ 0.227、約 13°", shown(340 / 1500, "0.227") and shown(math.asin(340 / 1500) * DEG, "13"))
check("基本1(3) 13° より大きいと 1500/340 sinθ1 > 1、小さいと < 1", 1500 / 340 * sind(13.2) > 1 > 1500 / 340 * sind(13.0))
T = 20.0
lam = [v * T for v in spd]
check("基本1 確かめ：√98 ≈ 9.9 m/s、波長 198 m、99 m、39.6 m", shown(spd[0], "9.9") and shown(lam[0], "198") and shown(lam[1], "99") and shown(lam[2], "39.6"))
check("基本1 確かめ：岸にそった間隔はどこも 229 m（丸めた値の割り算 198/0.866、99/0.433、39.6/0.173 でも）", all(shown(L / s, "229") for L, s in zip(lam, S)) and all(shown(x, "229") for x in (198 / 0.866, 99 / 0.433, 39.6 / 0.173)))
check("基本1 確かめ：波長 ÷ 水深 は 19.8、39.6、99（20倍近くか、それより長い）", all(L / h > 19.5 for L, h in zip(lam, (10, 2.5, 0.40))))
check("基本1 誤り：比を逆にすると 2 × √3/2 ≈ 1.7 > 1", shown(2 * sind(60), "1.7"))
check("基本1 誤り：角に比例とすると 30°・12°、sin30° = 0.50 ≠ 0.43", 60 / 2 == 30 and 60 / 5 == 12 and close(sind(30), 0.5))
check("基本1 誤り：水から空気への音は sinθ1 = 1500/340 ≈ 4.4", shown(1500 / 340, "4.4"))
xx = 1.0
for h0, h1 in zip(np.linspace(10, 0.40, 401)[:-1], np.linspace(10, 0.40, 401)[1:]):
    xx *= math.sqrt(h1 / h0)
check("基本1 もう一歩：400段に分けても 0.40 m での sinθ は √3/10", close(xx * sind(60), math.sqrt(3) / 10))

# ── 基本2　屈折率が違っても、反射しない物質 ─────────────────────
res = {}
for nm, er, mr in (("A", 4, 1), ("B", 2, 2), ("C", 1, 4)):
    z = math.sqrt(mr / er)
    r, t = boundary(1.0, z)
    res[nm] = (math.sqrt(er * mr), z, r.real, t.real, r.real**2, t.real**2 / z)
check("基本2(1) n はどれも 2、Z/Z0 = 1/2, 1, 2", all(close(res[k][0], 2) for k in "ABC") and close([res[k][1] for k in "ABC"], [0.5, 1, 2]))
check("基本2(2) E1'/E1 = −1/3, 0, +1/3、E2/E1 = 2/3, 1, 4/3", close([res[k][2] for k in "ABC"], [-1 / 3, 0, 1 / 3]) and close([res[k][3] for k in "ABC"], [2 / 3, 1, 4 / 3]))
check("基本2(2) R = 1/9, 0, 1/9、T = 8/9, 1, 8/9、和は 1", close([res[k][4] for k in "ABC"], [1 / 9, 0, 1 / 9]) and close([res[k][5] for k in "ABC"], [8 / 9, 1, 8 / 9]))
ze, e1, er1, e2 = sp.symbols("zeta E1 Er E2")
so = sp.solve([e1 + er1 - e2, ze * (e1 - er1) - e2], [er1, e2], dict=True)[0]
check("基本2(2) (ζ−1)/(ζ+1)、2ζ/(ζ+1)", eq(so[er1] / e1, (ze - 1) / (ze + 1)) and eq(so[e2] / e1, 2 * ze / (ze + 1)))
check("基本2(3) 波長 1/n = 1/2 倍", close(1 / res["B"][0], 0.5))
check("基本2 確かめ：ζ → 0 で −1、ζ = 1/n で (1−n)/(1+n)", (sp.limit((ze - 1) / (ze + 1), ze, 0) == -1) and eq(((ze - 1) / (ze + 1)).subs(ze, 1 / n1), (1 - n1) / (1 + n1)))
check("基本2 確かめ：C の磁場の強さ 1 − 1/3 = 2/3 = (4/3)/2", close(1 - res["C"][2], 2 / 3) and close(res["C"][3] / 2, 2 / 3))
check("基本2 誤り：(1−n)/(1+n) = −1/3 を B に使うと E2/E1 = 2/3、磁場の強さは 4/3 と 2/3 で合わない", close((1 - 2) / (1 + 2), -1 / 3) and close(1 + 1 / 3, 4 / 3) and close((1 - 1 / 3) / 1, 2 / 3))
check("基本2 誤り：T = (E2/E1)² とすると C は 16/9、A は 4/9 で R + T = 5/9", close(res["C"][3] ** 2, 16 / 9) and close(res["A"][3] ** 2, 4 / 9) and close(1 / 9 + 4 / 9, 5 / 9))
co2 = math.sqrt(1 - (sind(60) / 2) ** 2)
rs, rp = boundary(1, 1, 0.5, co2)[0].real, boundary(1, 1, 0.5, co2)[0].real  # Z が等しいと、s と p の連立方程式は同じ形
check("基本2 もう一歩：B に 60° で当てると cosθ2 ≈ 0.90、反射率 ≈ 0.08（(0.40/1.40)² でも）", shown(co2, "0.90") and shown(rs**2, "0.08") and shown((0.4 / 1.4) ** 2, "0.08") and close(rs, (0.5 - co2) / (0.5 + co2)))

# ── 基本3　すれすれの角度で見ると、どんな面も鏡になる ──────────────
ph, nn, u = sp.symbols("phi n u", positive=True)
ncos2 = sp.sqrt(nn**2 - sp.cos(ph) ** 2)  # n cosθ2 = √(n² − sin²θ1)、θ1 = 90° − φ
Rs = ((sp.sin(ph) - ncos2) / (sp.sin(ph) + ncos2)) ** 2
Rp = ((nn * sp.sin(ph) - ncos2 / nn) / (nn * sp.sin(ph) + ncos2 / nn)) ** 2
q = sp.sqrt(nn**2 - 1)
check("基本3(1) n cosθ2 = √(n²−1) + （φ の2次）", eq(ncos2.subs(ph, 0), q) and eq(sp.diff(ncos2, ph).subs(ph, 0)))
check("基本3(1) R_s の1次の係数 −4/√(n²−1)、R_p は −4n²/√(n²−1)", eq(sp.diff(Rs, ph).subs(ph, 0), -4 / q) and eq(sp.diff(Rp, ph).subs(ph, 0), -4 * nn**2 / q) and eq(Rs.subs(ph, 0), 1) and eq(Rp.subs(ph, 0), 1))
q43 = math.sqrt(7) / 3
check("基本3(2) √7 ≈ 2.65、√7/3 ≈ 0.883（2.65/3）", shown(math.sqrt(7), "2.65") and shown(2.65 / 3, "0.883"))
check("基本3(2) 0.080/0.883 ≈ 0.091、16/9 倍で 0.16、R_s ≈ 0.91、R_p ≈ 0.84、平均 0.87", shown(0.08 / q43, "0.091") and shown(16 / 9 * 0.08 / q43, "0.16") and shown(1 - 0.08 / q43, "0.91") and shown(1 - 16 / 9 * 0.08 / q43, "0.84") and shown(1 - (1 + 16 / 9) * 0.04 / q43, "0.87"))
check("基本3(2) 垂直なら 1/49 ≈ 0.02、すれすれはその約 40 倍", close(((1 - 4 / 3) / (1 + 4 / 3)) ** 2, 1 / 49) and shown(1 / 49, "0.02") and 38 < (1 - (1 + 16 / 9) * 0.04 / q43) * 49 < 45)
ex = [abs(x) ** 2 for x in fresnel(1, 4 / 3, pi / 2 - 0.020)]
check("基本3 確かめ：近似しない値 0.913、0.851", shown(ex[0], "0.913") and shown(ex[1], "0.851"))
check("基本3 確かめ：近似との差 0.004、0.012。落とした項 8u² は 0.004、0.013", shown(ex[0] - (1 - 0.08 / q43), "0.004") and shown(ex[1] - (1 - 16 / 9 * 0.08 / q43), "0.012") and shown(8 * (0.02 / q43) ** 2, "0.004") and shown(8 * (16 / 9 * 0.02 / q43) ** 2, "0.013"))
check("基本3 確かめ：((1−u)/(1+u))² = 1 − 4u + 8u² + …", eq(sp.series(((1 - u) / (1 + u)) ** 2, u, 0, 3).removeO(), 1 - 4 * u + 8 * u**2))
check("基本3 確かめ：n = 4、φ = 0.10 では φ/√(n²−1) は 0.03 でも、n² 倍は 0.41 で、R_p の近似は負になる（s は 0.01 以内で合う）", shown(0.1 / math.sqrt(15), "0.03") and shown(1.6 / math.sqrt(15), "0.41") and 1 - 6.4 / math.sqrt(15) < 0 < abs(fresnel(1, 4, pi / 2 - 0.1)[1]) ** 2 and abs(abs(fresnel(1, 4, pi / 2 - 0.1)[0]) ** 2 - (1 - 0.4 / math.sqrt(15))) < 0.01)
check("基本3(3) φ → 0 で反射率 → 1（n = 1.05, 1.5, 2.4, 10）、R_s > R_p", all(abs(abs(fresnel(1, m, pi / 2 - 1e-7)[i]) ** 2 - 1) < 1e-3 for m in (1.05, 1.5, 2.4, 10) for i in (0, 1)) and ex[0] > ex[1])
check("基本3(3) φ → 0 で r_s、r_p → −1", all(abs(x + 1) < 1e-5 for x in fresnel(1, 4 / 3, pi / 2 - 1e-7)))
check("基本3 φ = 0.020 rad は約 1.1°", shown(0.020 * DEG, "1.1"))
check("基本3 誤り：度のまま入れると 4 × 1.1/0.883 ≈ 5.0", shown(4.4 / 0.883, "5.0") and 1 - 4.4 / 0.883 < 0)
check("基本3 もう一歩：h = 1 μm なら 2h = 2 μm は 0.5 μm の4倍、2hφ = 0.04 μm は 0.5 μm の 1/10 より短い（位相のずれ 29°、重ねた強度は 0.94 倍）", close(2 * 1 / 0.5, 4) and close(2 * 1 * 0.020, 0.04) and 0.04 < 0.5 / 10 and shown(360 * 0.04 / 0.5, "29") and shown(math.cos(pi * 0.04 / 0.5) ** 2, "0.94"))

# ── 基本4　ブルースター角の窓 ──────────────────────────────
tB = math.atan(1.5)
th2 = math.asin(math.sin(tB) / 1.5)
check("基本4(1) 屈折角 = 90° − θB（56.3° と 33.7°）", close(th2, pi / 2 - tB) and shown(tB * DEG, "56.3") and shown(th2 * DEG, "33.7"))
check("基本4(1) p 偏光は、入る面でも出る面でも反射しない", abs(fresnel(1, 1.5, tB)[1]) < 1e-12 and abs(fresnel(1.5, 1, th2)[1]) < 1e-12)
rin, rout = fresnel(1, 1.5, tB)[0].real, fresnel(1.5, 1, th2)[0].real
check("基本4(2) r_s = ∓(n²−1)/(n²+1) = ∓5/13（入る面でマイナス、出る面でプラス）", close(rin, -5 / 13) and close(rout, 5 / 13) and close((1.5**2 - 1) / (1.5**2 + 1), 5 / 13))
check("基本4(2) 1つの面で (12/13)²、窓1枚で (12/13)⁴ = 20736/28561 ≈ 0.73", close(1 - rin**2, (12 / 13) ** 2) and close(1 - rout**2, (12 / 13) ** 2) and 12**4 == 20736 and 13**4 == 28561 and shown((1 - rin**2) * (1 - rout**2), "0.73"))
check("基本4(2) 1 − r² = (2n/(n²+1))²、3/3.25 = 12/13", eq(1 - ((nn**2 - 1) / (nn**2 + 1)) ** 2, (2 * nn / (nn**2 + 1)) ** 2) and close(3 / 3.25, 12 / 13))
check("基本4(3) ln(13/12) ≈ 0.0800、(12/13)^80 ≈ 1.7×10⁻³、e^(−6.4) ≈ 1.7×10⁻³", shown(math.log(13 / 12), "0.0800") and shown((12 / 13) ** 80, "0.0017") and shown(math.exp(-6.4), "0.0017"))
check("基本4 確かめ：−sin(θ1−θ2)/sin(θ1+θ2) = −sin 22.6° ≈ −0.38 = −5/13", close(-math.sin(tB - th2) / math.sin(tB + th2), rin) and shown((tB - th2) * DEG, "22.6") and shown(-rin, "0.38"))
check("基本4 確かめ：n → 1 で 2n/(n²+1) → 1", sp.limit(2 * nn / (nn**2 + 1), nn, 1) == 1)
check("基本4 誤り：ガラス → 空気の臨界角 41.8° < 56.3°（全反射）", shown(math.asin(1 / 1.5) * DEG, "41.8") and close(abs(fresnel(1.5, 1, tB)[0]), 1))
check("基本4 誤り：(12/13)^40 = e^(−3.2) ≈ 0.041", shown((12 / 13) ** 40, "0.041") and shown(math.exp(-3.2), "0.041"))
check("基本4 もう一歩：垂直なら 1面で 4%、0.96^40 ≈ 0.20", close((0.5 / 2.5) ** 2, 0.04) and shown(0.96**40, "0.20"))

# ── 基本5　表面のすぐ近くだけを照らす光 ───────────────────────
check("基本5(1) 1.33/1.52 = 0.875、約 61°", close(1.33 / 1.52, 0.875) and shown(math.asin(0.875) * DEG, "61"))
kap = math.sqrt(1.42**2 - 1.33**2)
check("基本5(2) 1.42² − 1.33² = 2.0164 − 1.7689 = 0.2475、平方根 0.4975、角 69°", close(1.42**2, 2.0164) and close(1.33**2, 1.7689) and close(kap**2, 0.2475) and shown(kap, "0.4975") and shown(math.asin(1.42 / 1.52) * DEG, "69") and shown(4 * pi, "12.57"))
dep = 488 / (4 * pi * kap)
check("基本5(2) 1/(2κ) ≈ 78 nm", shown(dep, "78") and shown(488 / (12.57 * 0.4975), "78"))
# 波動方程式から直接：kx = 1.42 k0 の場の z の向きの減り方
k0 = 2 * pi / 488
kz = cmath.sqrt((1.33 * k0) ** 2 - (1.42 * k0) ** 2)
check("基本5(2) 水の中の kz = iκ、|e^(ikz z)|² が 78 nm で 1/e", abs(kz.real) < 1e-15 and abs(abs(cmath.exp(1j * kz * dep)) ** 2 - math.exp(-1)) < 1e-12)
check("基本5(3) ln10 ≈ 2.30、明るさ 1/10 は約 180 nm", shown(math.log(10), "2.30") and shown(dep * math.log(10) / 10, "18") and shown(math.exp(-2.3), "0.10"))
along = [1 / 1.33 / sind(a) for a in range(1, 91)]
check("基本5(4) 水の中の平面波の山は境目にそって c/1.33 以上、c/1.42 はそれより遅い", min(along) >= 1 / 1.33 - 1e-12 and 1 / 1.42 < min(along))
check("基本5(4) 臨界角より小さいと kz は実数（振幅は変わらない）", abs(cmath.sqrt(1.33**2 - (1.52 * sind(55)) ** 2).imag) < 1e-15)
check("基本5 誤り：振幅の減り方とすると 156 nm、約 360 nm", shown(2 * dep, "156") and shown(2 * dep * math.log(10) / 10, "36"))
check("基本5 誤り：√(1.42² − 1) とすると約 39 nm（38.5）", shown(488 / (4 * pi * math.sqrt(1.42**2 - 1)), "39"))
check("基本5 もう一歩：θ1 → 90° で約 53 nm", shown(488 / (4 * pi * math.sqrt(1.52**2 - 1.33**2)), "53"))

# ── 基本6　100分の1の光が、明るさを2割変える ─────────────────────
dph = np.linspace(0, 2 * pi, 200001)


def fringe(q_):
    I = np.abs(1 + math.sqrt(q_) * np.exp(1j * dph)) ** 2  # 電場を足してから2乗
    return I.max(), I.min(), I[:-1].mean()


M, m_, av = fringe(0.01)
check("基本6(1) 最大 1.21、最小 0.81、平均 1.01（I1 の倍数）", abs(M - 1.21) < 1e-9 and abs(m_ - 0.81) < 1e-9 and abs(av - 1.01) < 1e-9 and close((M + m_) / 2, 1.01))
Vn = {}
for q_ in (0.01, 1 / 9, 1 / 4, 1):
    a_, b_, _ = fringe(q_)
    Vn[q_] = (a_ - b_) / (a_ + b_)
check("基本6(2) V = 2√q/(1+q)：0.198（0.2/1.01）、0.60、0.80、1", all(abs(Vn[x] - 2 * math.sqrt(x) / (1 + x)) < 1e-8 for x in Vn) and shown(Vn[0.01], "0.20") and close(0.2 / 1.01, 2 * 0.1 / 1.01) and abs(Vn[1 / 9] - 0.6) < 1e-8 and abs(Vn[1 / 4] - 0.8) < 1e-8 and abs(Vn[1] - 1) < 1e-8)
qs = sp.symbols("q", positive=True)
Vq = 2 * sp.sqrt(qs) / (1 + qs)
check("基本6(2) q が小さいと V ≈ 2√q、q = 1 で傾き 0、0 < q < 1 で増える", sp.limit(Vq / sp.sqrt(qs), qs, 0) == 2 and eq(sp.diff(Vq, qs).subs(qs, 1)) and all(float(sp.diff(Vq, qs).subs(qs, x)) > 0 for x in (0.01, 0.3, 0.9)))
a_, b_, _ = fringe(1 / 9)
check("基本6(3) I2/I1 = 1/9 で最大:最小 = 4:1、V = 3/5", abs(a_ / b_ - 4) < 1e-6 and close((4 - 1) / (4 + 1), 0.6))
a_, b_, _ = fringe(1 / 4)
check("基本6 誤り：I2/I1 = 1/4 なら 9:1", abs(a_ / b_ - 9) < 1e-6)
check("基本6 もう一歩：2√(10⁻⁶) = 2×10⁻³ = 0.2%", close(2 * math.sqrt(1e-6), 2e-3, 1e-12))

# ── 基本7　髪の毛の影で、太さを測る ─────────────────────────
lam7, L7 = 650e-9, 2.0
a7 = lam7 * L7 / 16e-3
check("基本7(3) a = λL/(16 mm) = 81 μm、a²/λ ≈ 1.0 cm、2.0 m の約 200 分の1", shown(a7 * 1e6, "81") and shown(a7**2 / lam7 * 100, "1.0") and shown((8.1e-5) ** 2 / 6.5e-7 * 100, "1.0") and 190 < 2.0 / (a7**2 / lam7) < 205)
# 各点からの波の和（r は正確な距離）。束は、端を cos² でなめらかにした幅 2 mm の束（端の急な切れ目がないので、中央の外にはほとんど届かない）
xs = np.linspace(-1.6e-3, 1.6e-3, 160001)
dx = xs[1] - xs[0]
A0 = np.where(np.abs(xs) < 1.6e-3, np.cos(pi * xs / 3.2e-3) ** 2, 0.0)
slit = np.abs(xs) <= a7 / 2
k7 = 2 * pi / lam7


def field(A, y):
    return np.sum(A * np.exp(1j * k7 * (np.sqrt(L7**2 + (y - xs) ** 2) - L7))) * dx


ys = [8e-3, 16e-3, 24e-3, 32e-3, 40e-3, 48e-3]
E0 = [field(A0, y) for y in ys]
Eh = [field(np.where(slit, 0, A0), y) for y in ys]
Ea = [field(np.where(slit, A0, 0), y) for y in ys]
check("基本7(1) E = E0 − Ea（正確な距離で足した和）", all(abs(h - (o - s)) < 1e-12 * 1e-3 + 1e-9 * abs(field(A0, 0)) for h, o, s in zip(Eh, E0, Ea)))
check("基本7(2) 中央の外（8, 24, 40 mm の明るいところ）で |E|² = |Ea|²（1% 以内）", all(abs(abs(Eh[i]) ** 2 / abs(Ea[i]) ** 2 - 1) < 0.01 for i in (0, 2, 4)))
check("基本7(3) 16, 32, 48 mm で暗い（となりの明るいところの 1/100 以下）", all(abs(Eh[i]) ** 2 < 0.01 * abs(Eh[j]) ** 2 for i, j in ((1, 2), (3, 4), (5, 4))))
check("基本7(4) 髪の毛を置くと、中央の外（24 mm）は明るくなる", abs(Eh[2]) > 100 * abs(E0[2]))
check("基本7(3) 太さ 0.10 mm の針金の暗いところは 13, 26, 39 mm、a = (13/16) × 0.10 mm ≈ 0.081 mm、針金の a²/λ ≈ 1.5 cm", close([m * lam7 * L7 / 0.10e-3 * 1e3 for m in (1, 2, 3)], [13, 26, 39]) and shown(0.10 * 13 / 16, "0.081") and shown(lam7 * L7 * 1e6, "1.3") and shown(1.3e-6 / 8.1e-5 * 100, "1.6") and close(0.10e-3 * 13 / 16, a7) and shown((0.10e-3) ** 2 / lam7 * 100, "1.5"))
wire = np.abs(xs) <= 0.05e-3
Ew = [field(np.where(wire, 0, A0), y) for y in (13e-3, 19.5e-3, 26e-3, 32.5e-3, 39e-3)]
check("基本7(3) 針金の模様も、各点からの波の和で 13, 26, 39 mm が暗い（となりの明るいところの 1/100 以下）", all(abs(Ew[i]) ** 2 < 0.01 * abs(Ew[j]) ** 2 for i, j in ((0, 1), (2, 3), (4, 3))))
check("基本7 誤り：比を逆にすると (16/13) × 0.10 mm ≈ 0.12 mm で、針金より太い", shown(0.10 * 16 / 13, "0.12"))
check("基本7 もう一歩：1.22 × 550 nm / sin1.9° ≈ 20 μm", shown(1.22 * 0.55 / sind(1.9), "20"))

# ── 基本8　斜めに当てた回折格子 ───────────────────────────
def total(sinth, sin0, lod, N=40):
    j = np.arange(N)
    return abs(np.sum(np.exp(2j * pi / lod * j * (sin0 - sinth)))) / N


grid = np.linspace(-0.99999, 0.99999, 400001)
val = np.abs(np.sin(40 * pi / 0.4 * (0.5 - grid)) / (40 * np.sin(pi / 0.4 * (0.5 - grid)) + 1e-300))
pk = [grid[i] for i in range(1, len(grid) - 1) if val[i] > 0.999 and val[i] >= val[i - 1] and val[i] > val[i + 1]]
check("基本8(2) 40本の和で強め合うのは sinθ = −0.70, −0.30, 0.10, 0.50, 0.90 の5本だけ", len(pk) == 5 and np.allclose(pk, [-0.7, -0.3, 0.1, 0.5, 0.9], atol=1e-4))
check("基本8(1) 5本の向きで全部のすき間がそろう（和 = N）", all(close(total(s, 0.5, 0.4), 1) for s in (-0.7, -0.3, 0.1, 0.5, 0.9)))
check("基本8(2) m = 2 は 1.30、m = −4 は −1.10 で範囲の外", close(0.5 + 0.8, 1.3) and close(0.5 - 1.6, -1.1))
check("基本8(2) 与えた sin の値（6°, 17°, 44°, 64°）と、線の角 64°, 30°, 6°, −17°, −44°", all(abs(sind(a) - s) < 0.01 for a, s in ((6, 0.10), (17, 0.30), (44, 0.70), (64, 0.90))) and [round(math.asin(s) * DEG) for s in (0.9, 0.5, 0.1, -0.3, -0.7)] == [64, 30, 6, -17, -44])
rng = np.random.default_rng(8)
lod = rng.uniform(2.0001, 2000, 20000)
s0 = rng.uniform(-1, 1, 20000)
check("基本8(3) d < λ/2 なら、m = ±1 の sinθ はいつも範囲の外", bool(np.all(np.abs(s0 + lod) > 1) and np.all(np.abs(s0 - lod) > 1)))
check("基本8(3) 0.3 nm < 250 nm", 0.3 < 500 / 2 / 100)
check("基本8 確かめ：m = −3 は 0.50d + 0.70d = 1.20d = 3λ", close(0.5 + 0.7, 3 * 0.4))
check("基本8 誤り：d sinθ = mλ なら 0, ±0.4, ±0.8 の5本", len([m for m in range(-9, 10) if abs(0.4 * m) < 1]) == 5)
check("基本8 誤り：sinθ + sinθ0 = 0 なら −30°", close(math.asin(-0.5) * DEG, -30))
check("基本8 誤り：λ/d = 1.25（d < λ）でも m = −1 が sinθ = −0.75 に出る", close(0.5 - 1.25, -0.75) and close(total(-0.75, 0.5, 1.25), 1))
check("基本8 もう一歩：θ = −θ0、m = −1 で 2d sinθ0 = λ", close(total(-0.3, 0.3, 0.6), 1))

# ── 基本9　厚さ δ の層と同じ抵抗 ─────────────────────────
z, d, J0, sg, om, mu = sp.symbols("z delta J0 sigma omega mu", positive=True)
K = sp.integrate(J0 * sp.exp(-z / d) * sp.cos(z / d), (z, 0, sp.oo)) + sp.I * sp.integrate(J0 * sp.exp(-z / d) * sp.sin(z / d), (z, 0, sp.oo))
check("基本9(1) K = J0δ/(1−i) = J0δ(1+i)/2、|K| = J0δ/√2、偏角 π/4", eq(sp.expand_complex(K - J0 * d / (1 - sp.I))) and eq(sp.expand_complex(K), J0 * d * (1 + sp.I) / 2) and eq(sp.sqrt(sp.re(K) ** 2 + sp.im(K) ** 2), J0 * d / sp.sqrt(2)) and eq(sp.re(K), sp.im(K)))
wt = np.linspace(0, 2 * pi, 100001)
cur = np.array([quad(lambda x: math.exp(-x) * math.cos(x - w), 0, 60, limit=200)[0] for w in wt[::500]])
check("基本9(1) 実際の電流が最大になるのは、表面より π/4 遅れ", abs(wt[::500][cur.argmax()] - pi / 4) < 0.02 and abs(cur.max() - 1 / math.sqrt(2)) < 1e-3)
heat = np.mean([quad(lambda x: (math.exp(-x) * math.cos(x - w)) ** 2, 0, 40, limit=200)[0] for w in np.linspace(0, 2 * pi, 60, endpoint=False)])
check("基本9(2) 熱の時間平均 = J0²δ/(4σ)（数値積分）", abs(heat - 0.25) < 1e-8)
P9 = J0**2 * d / (4 * sg)
K2 = (J0 * d) ** 2 / 2
check("基本9(2)(3) = |K|²/(2σδ) = 一様な層の熱 |K|²/(2σδ²) × δ", eq(P9, K2 / (2 * sg * d)) and eq(K2 / (2 * sg * d**2) * d, P9))
check("基本9(4) μωδ/2 = 1/(σδ)", eq((mu * om * d / 2).subs(om, 2 / (mu * sg * d**2)), 1 / (sg * d)))
d65 = math.sqrt(2 / (4e-7 * pi * 6.0e7 * 2 * pi * 1e6))
check("基本9(4) 銅の 1 MHz で δ ≈ 65 μm、a/(2δ) ≈ 7.7", shown(d65 * 1e6, "65") and shown(1.0e-3 / (2 * 65e-6), "7.7") and shown(1.0e-3 / (2 * d65), "7.7"))
check("基本9(3) z = δ で振幅は 1/e ≈ 0.37", shown(math.exp(-1), "0.37"))
check("基本9 図1：e^(−2z/δ) の面積と、高さ 1/2・幅 1 の長方形の面積は、どちらも 1/2", close(quad(lambda x: math.exp(-2 * x), 0, np.inf)[0], 0.5) and eq((K2 / (2 * sg * d**2)) / (J0**2 / (2 * sg)), sp.Rational(1, 2)))
check("基本9 誤り：|K| = J0δ とすると層の熱は J0²δ/(2σ)（2倍）。e^(−z/δ) で積分しても同じ値", eq((J0 * d) ** 2 / (2 * sg * d), 2 * P9) and eq(J0**2 / (2 * sg) * sp.integrate(sp.exp(-z / d), (z, 0, sp.oo)), 2 * P9))
ri = math.sqrt(3.0**2 - 1.0**2)
w9 = 3.0 - ri
uu = w9 / (d65 * 1e3)
kk = (1 - 1j)
Zs = kk * cmath.cosh(kk * uu) / cmath.sinh(kk * uu)  # 厚さ u δ の板の片側にだけ電流が流れるときの Re Z（1/(σδ) を1とする）
check("基本9 もう一歩：直径 6.0 mm の管の壁は 0.17 mm（> 2δ）、抵抗は約 1/3", shown(w9, "0.17") and uu > 2 and abs(Zs.real / 3 - 1 / 3) < 0.01)
check("基本9 確かめ：振動数4倍で δ は半分、抵抗 1/(σδ) は2倍", close(math.sqrt(1 / 4), 0.5))
# 丸い線の正確な抵抗（円筒の中の拡散の式を、半径の刻みで積分して解く）と a/(2δ) を比べる
Nr = 200000
r9 = np.linspace(0, 1.0, Nr + 1)
al2 = -2j * (1.0e-3 / d65) ** 2  # J'' + J'/r = −(2i/δ²) J（e^{−iωt}）
h = 1.0 / 4000
y, yp, r_, tot, ht = 1.0 + 0j, 0j, 0.0, 0j, 0.0


def rhs(rr, a_, b_):
    return b_, (al2 * a_ - (b_ / rr)) if rr > 0 else al2 * a_ / 2


for _ in range(4000):
    a1, b1 = rhs(r_, y, yp)
    a2, b2 = rhs(r_ + h / 2, y + h / 2 * a1, yp + h / 2 * b1)
    a3, b3 = rhs(r_ + h / 2, y + h / 2 * a2, yp + h / 2 * b2)
    a4, b4 = rhs(r_ + h, y + h * a3, yp + h * b3)
    ym = y + h / 2 * a2
    y1 = y + h / 6 * (a1 + 2 * a2 + 2 * a3 + a4)
    yp = yp + h / 6 * (b1 + 2 * b2 + 2 * b3 + b4)
    tot += h / 6 * (y * r_ + 4 * ym * (r_ + h / 2) + y1 * (r_ + h)) * 2 * pi
    ht += h / 6 * (abs(y) ** 2 * r_ + 4 * abs(ym) ** 2 * (r_ + h / 2) + abs(y1) ** 2 * (r_ + h)) * 2 * pi
    y, r_ = y1, r_ + h
ratio = ht / abs(tot) ** 2 * pi
check(f"基本9(4) 円い線を正確に解いた比 {ratio:.2f} と、見積もり 7.7 の差は 5% 以内", abs(ratio / 7.7 - 1) < 0.05)

# ── 基本10　風は通し、電波は止める窓 ─────────────────────────
a10 = 5.0e-3
fc = C / (2 * a10)
kapf = lambda f_, a_: math.sqrt((pi / a_) ** 2 - (2 * pi * f_ / C) ** 2)  # noqa: E731
check("基本10(1) κ = (π/a)√(1 − (f/fc)²)", all(close(kapf(x * fc, a10), pi / a10 * math.sqrt(1 - x**2)) for x in (0.01, 0.3, 0.9)))
check("基本10(2) 4 ln10/π ≈ 2.93（4 × 2.303/3.142 でも）、3倍なら足りる", shown(4 * math.log(10) / pi, "2.93") and shown(4 * 2.303 / 3.142, "2.93") and math.exp(-3 * pi) < 1e-4 < math.exp(-2.9 * pi))
check("基本10(3) fc = 30 GHz、f/fc ≈ 0.082、2乗 0.0067、κ は 0.997 π/a（1次の近似でも）", close(fc, 30e9) and shown(2.45 / 30, "0.082") and shown((2.45 / 30) ** 2, "0.0067") and shown(kapf(2.45e9, a10) * a10 / pi, "0.997") and shown(1 - 0.0067 / 2, "0.997"))
check("基本10(3) 目に見える光の振動数は 4.3〜7.5×10¹⁴ Hz > 10¹⁴ ≫ 30 GHz", C / 700e-9 > 1e14 and C / 400e-9 > C / 700e-9 > 1000 * fc)
modes = sorted((C / 2 * math.sqrt((m / 0.10) ** 2 + (p / 1e-3) ** 2), m, p) for m in range(4) for p in range(3) if m + p > 0)
check("基本10(4) 10 cm × 1 mm でいちばん低いのは TE10 の 1.5 GHz < 2.45 GHz（進める）", close(modes[0][0], 1.5e9) and modes[0][1:] == (1, 0) and (2 * pi * 2.45e9 / C) ** 2 > (pi / 0.10) ** 2)
check("基本10(4) 2.45 GHz の半波長 6.1 cm < 10 cm", shown(C / 2.45e9 / 2 * 100, "6.1"))
check("基本10 確かめ：a = 5.0 mm、ℓ = 15 mm で e^(−3π) ≈ 8.1×10⁻⁵", shown(math.exp(-pi * 15 / 5) * 1e5, "8.1"))
check("基本10 誤り：ℓ/a = 0.20 で e^(−0.63) ≈ 0.53", shown(pi * 0.2, "0.63") and shown(math.exp(-pi * 0.2), "0.53"))
check("基本10 誤り：4/π ≈ 1.3、e^(−1.3π) ≈ 0.017、ln10⁴ ≈ 9.2", shown(4 / pi, "1.3") and shown(math.exp(-1.3 * pi), "0.017") and shown(4 * math.log(10), "9.2"))
check("基本10 誤り：短い辺を使うと 150 GHz", close(C / (2 * 1e-3), 150e9))
from scipy.special import jnp_zeros  # noqa: E402

check("基本10 もう一歩：円い管（TE11）の係数 2 × 1.841 ≈ 3.7", shown(2 * jnp_zeros(1, 1)[0], "3.7"))

print("すべて OK" if ok_all else "NG がある")
sys.exit(0 if ok_all else 1)
