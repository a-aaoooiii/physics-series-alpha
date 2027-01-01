#!/usr/bin/env python3
"""問題集 第16巻「ベクトル解析Ⅱ」発展1〜5・総合1〜2 の検算（丙）。
問題文の答え・解説の途中の結果・確かめ・よくある誤り・もう一歩の数値を、解説の式をなぞらずに確かめる。
式は SymPy で、値は数値（機械の動きを追う、面の圧力を直接足す、流れを小さな刻みで追う、数値積分）で確かめる。
使い方: python3 -B ja/problems/p16/checks/check_p16_hatten.py   （各行が OK なら合格）"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import dblquad, quad, solve_ivp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name, flush=True)


def zz(e):
    return sp.simplify(sp.expand(e)) == 0


def vec0(m):
    return all(zz(e) for e in m)


def close(p, q, tol=1e-6):
    return abs(float(p) - float(q)) <= tol * max(1.0, abs(float(q)))


def sig(u, s_, n):
    """丸める前の値 u を有効数字 n けたに四捨五入すると s_ か"""
    return math.isclose(float(f"{float(u):.{n - 1}e}"), float(s_), rel_tol=1e-9)


x, y, z = sp.symbols("x y z", real=True)
a, b, k, R, L, h, U, Om, kap, rho, g, m = sp.symbols("a b k R L h U Omega kappa rho g m", positive=True)
s, r, th, ph, t, lam = sp.symbols("s r theta phi t lambda", positive=True)
pi = sp.pi
Rat = sp.Rational
rv = sp.Matrix([x, y, z])
rr = sp.sqrt(x**2 + y**2 + z**2)


def curl(F):
    return sp.Matrix([sp.diff(F[2], y) - sp.diff(F[1], z), sp.diff(F[0], z) - sp.diff(F[2], x), sp.diff(F[1], x) - sp.diff(F[0], y)])


def div(F):
    return sp.diff(F[0], x) + sp.diff(F[1], y) + sp.diff(F[2], z)


def grad(f):
    return sp.Matrix([sp.diff(f, v) for v in (x, y, z)])


def lap(f):
    return sum(sp.diff(f, v, 2) for v in (x, y, z))


def curl_cyl(E):
    return [sp.diff(E[2], ph) / s - sp.diff(E[1], z), sp.diff(E[0], z) - sp.diff(E[2], s), (sp.diff(s * E[1], s) - sp.diff(E[0], ph)) / s]


def div_cyl(E):
    return sp.diff(s * E[0], s) / s + sp.diff(E[1], ph) / s + sp.diff(E[2], z)


def curl_sph(E):
    return [(sp.diff(sp.sin(th) * E[2], th) - sp.diff(E[1], ph)) / (r * sp.sin(th)),
            (sp.diff(E[0], ph) / sp.sin(th) - sp.diff(r * E[2], r)) / r,
            (sp.diff(r * E[1], r) - sp.diff(E[0], th)) / r]


def lap_sph(f):
    return sp.diff(r**2 * sp.diff(f, r), r) / r**2 + sp.diff(sp.sin(th) * sp.diff(f, th), th) / (r**2 * sp.sin(th)) + sp.diff(f, ph, 2) / (r * sp.sin(th)) ** 2


# ══ 発展1　縁をなぞるだけで、面積を測る機械 ══════════════════════
def joint(X, Y, B=16.0, LL=12.0):
    """先端 P から、2本の腕の向きの角を決める（0 < ψ − β < π の側）"""
    rP = np.hypot(X, Y)
    gam = np.arccos((B**2 + rP**2 - LL**2) / (2 * B * rP))
    bet = np.arctan2(Y, X) - gam
    psi = np.arctan2(Y - B * np.sin(bet), X - B * np.cos(bet))
    return bet, psi


def wheel(path, B=16.0, LL=12.0, n=40000, at_p=False):
    """P が道 path を1周するあいだ、車輪の転がり（Q の動きの、QP に垂直な成分）を小さな刻みで足す"""
    q = np.linspace(0, 2 * np.pi, n + 1)
    X, Y = path(q)
    bet, psi = joint(X, Y, B, LL)
    bet, psi = np.unwrap(bet), np.unwrap(psi)
    QX, QY = B * np.cos(bet), B * np.sin(bet)
    if at_p:
        QX, QY = X, Y
    mid = (psi[1:] + psi[:-1]) / 2
    w = float((-np.sin(mid) * np.diff(QX) + np.cos(mid) * np.diff(QY)).sum())
    mm = lambda v: (v[1:] + v[:-1]) / 2
    area = float((mm(X) * np.diff(Y) - mm(Y) * np.diff(X)).sum() / 2)
    gap = np.mod(psi - bet, 2 * np.pi)
    return w, area, bet[-1] - bet[0], psi[-1] - psi[0], gap.min(), gap.max()


out1 = lambda q: (17 + 4 * np.cos(q) + np.cos(2 * q), 3 + 3 * np.sin(q))
in1 = lambda q: (1 + 17 * np.cos(q), 0.5 + 15 * np.sin(q))
w, A, db, dp, lo, hi = wheel(out1)
check("発展1(1) O が外側：A = Lw、Δβ = Δψ = 0（曲がった道を小さな刻みで追う）", close(A, 12 * w, 1e-6) and abs(db) < 1e-9 and abs(dp) < 1e-9 and 0 < lo < hi < math.pi)
w5, A5, *_ = wheel(lambda q: (8 + 2.5 * np.cos(q), 6 + 2.0 * np.sin(q)), B=10.0, LL=7.0)
check("発展1(1) 腕の長さを変えても（b = 10、L = 7）A = Lw で、b によらない", close(A5, 7 * w5, 1e-6))
w, A, db, dp, lo, hi = wheel(in1)
check("発展1(2) O が内側：A = π(b² + L²) + Lw、Δβ = Δψ = 2π", close(A, math.pi * 400 + 12 * w, 1e-6) and close(db, 2 * math.pi) and close(dp, 2 * math.pi) and 0 < lo < hi < math.pi)
w0, A0, *_ = wheel(lambda q: (20 * np.cos(q), 20 * np.sin(q)))
bt, ps = joint(np.array([20.0, 3.0]), np.array([0.0, math.sqrt(391.0)]))
check("発展1(2) 半径 √(b² + L²) = 20 cm の円では、転がりが0で、2本の腕は直角", abs(w0) < 1e-9 and np.allclose(ps - bt, math.pi / 2))
check("発展1(2) 数値 12.0×5.00 = 60.0 cm²、400π − 120 = 1257 − 120 = 1137 ≈ 1.14×10³ cm²",
      12.0 * 5.00 == 60.0 and round(400 * math.pi) == 1257 and round(400 * math.pi - 120) == 1137 and sig(400 * math.pi - 120, 1.14e3, 3))
bf, pf = sp.Function("beta")(t), sp.Function("psi")(t)
Bv, Lv = b * sp.Matrix([sp.cos(bf), sp.sin(bf)]), L * sp.Matrix([sp.cos(pf), sp.sin(pf)])
cr = lambda p_, q_: p_[0] * q_[1] - p_[1] * q_[0]
tz = lambda e: sp.simplify(sp.expand_trig(sp.expand(e))) == 0
dw = b * sp.cos(pf - bf) * bf.diff(t)
Pv = Bv + Lv
check("発展1(1) dw = b cos(ψ − β)dβ は、dQ の、QP を 90° 回した向きの成分。(L×db)_z = L dw", tz((-sp.sin(pf) * Bv.diff(t)[0] + sp.cos(pf) * Bv.diff(t)[1]) - dw) and tz(cr(Lv, Bv.diff(t)) - L * dw))
check("発展1(1) (r×dr)_z = b²dβ + L²dψ + 2L dw + d(b×L)_z", tz(cr(Pv, Pv.diff(t)) - b**2 * bf.diff(t) - L**2 * pf.diff(t) - 2 * L * dw - sp.diff(cr(Bv, Lv), t)))
check("発展1(1) (b×dL)_z = d(b×L)_z + L dw", tz(cr(Bv, Lv.diff(t)) - sp.diff(cr(Bv, Lv), t) - L * dw))
# E の回転：E = b cos(ψ − β)∇β を差分で作り、回転の z 成分を数値で
e = 1e-4


def Efield(X, Y):
    bb = lambda u, v: joint(np.array([u]), np.array([v]))[0][0]
    be, ps_ = joint(np.array([X]), np.array([Y]))
    gx = (bb(X + e, Y) - bb(X - e, Y)) / (2 * e)
    gy = (bb(X, Y + e) - bb(X, Y - e)) / (2 * e)
    cc = 16 * math.cos(ps_[0] - be[0])
    return cc * gx, cc * gy


ds = 1e-2
rots = []
for X, Y in ((15.0, 9.0), (-6.0, 11.0), (3.0, -22.0)):
    rots.append((Efield(X + ds, Y)[1] - Efield(X - ds, Y)[1]) / (2 * ds) - (Efield(X, Y + ds)[0] - Efield(X, Y - ds)[0]) / (2 * ds))
check("発展1(3) E = b cos(ψ − β)∇β の回転の z 成分は、3か所とも 1/L = 1/12", all(close(v, 1 / 12, 1e-4) for v in rots))
Ephi = (r**2 - b**2 - L**2) / (2 * L * r)  # b cos(ψ − β)/r、OP² = b² + L² + 2bL cos(ψ − β)
check("発展1(3) 極座標でも (1/r)d(rE_φ)/dr = 1/L、半径 r の円の循環は (πr² − π(b² + L²))/L", zz(sp.diff(r * Ephi, r) / r - 1 / L) and zz(2 * pi * r * Ephi - (pi * r**2 - pi * (b**2 + L**2)) / L))
w1, *_ = wheel(lambda q: (4.0005 * np.cos(q), 4.0005 * np.sin(q)))
check("発展1(3) 穴のふち（半径 |b − L| = 4 cm）のすぐ外の円で w → −2πb", close(w1, -2 * math.pi * 16, 1e-3) and zz((2 * pi * r * Ephi).subs(r, sp.Abs(b - L)) + 2 * pi * b))
check("発展1(3) 2πbL + π(b − L)² = π(b² + L²)、穴が満たされた値との差は π(b² + L²)/L", zz(2 * pi * b * L + pi * (b - L) ** 2 - pi * (b**2 + L**2)) and zz(pi * (b - L) ** 2 / L + 2 * pi * b - pi * (b**2 + L**2) / L))
w24, A24, *_ = wheel(lambda q: (24 * np.cos(q), 24 * np.sin(q)))
check("発展1 確かめ 半径 24 cm：cos = 11/24、w = 46.1 cm、Lw = 553、+1257 = 1810 = π·24²",
      sp.Rational(24**2 - 400, 2 * 16 * 12) == Rat(11, 24) and round(w24, 1) == 46.1 and round(12 * w24) == 553 and round(12 * w24 + 400 * math.pi) == 1810 and round(math.pi * 576) == 1810 and close(w24, 2 * math.pi * 16 * 11 / 24))
wb, Ab, *_ = wheel(lambda q: (12.0005 * np.cos(q), 12.0005 * np.sin(q)), B=0.01)
check("発展1 極限 b → 0：w → 0、面積は πL²", abs(wb) < 0.07 and close(math.pi * 144, math.pi * (0 + 144)))
wp, Ap_, *_ = wheel(out1, at_p=True)
wp2, Ap2, *_ = wheel(in1, at_p=True)
check("発展1 誤り1 P の動きで測ると、外側では同じ A = Lw、内側では A = π(b² − L²) + Lw で、w = −10 なら 232 cm²", close(Ap_, 12 * wp, 1e-6) and close(Ap2, math.pi * (256 - 144) + 12 * wp2, 1e-6) and round(math.pi * 112 - 120) == 232)
check("発展1 誤り1 b → 0、w = 0 で、誤りの式は −πL²", zz((pi * (b**2 - L**2)).subs(b, 0) + pi * L**2) and abs(wb) < 0.07)
check("発展1 誤り2 A = Lw なら −120 cm²", 12.0 * -10.0 == -120)
weq, Aeq, *_ = wheel(lambda q: (0.02 * np.cos(q), 0.02 * np.sin(q)), B=12.0, LL=12.0)
check("発展1 もう一歩 b = L でも、O のごく近くの円の循環は −2πb、残る項は 2πb²", close(weq, -2 * math.pi * 12, 1e-4) and zz((pi * (b**2 + L**2)).subs(L, b) - 2 * pi * b**2))

# ══ 発展2　まっすぐな道だけで、ポテンシャルを作る ══════════════════
f3 = x**3 * y + 2 * y**2 * z**2 - x * y * z**2
E3 = -grad(f3)
check("発展2 n = 3 の渦なしの場：r·∇E_i = 3E_i、∇(r·E) = 4E、φ = −r·E/4", all(zz(rv.dot(grad(c_)) - 3 * c_) for c_ in E3) and vec0(grad(rv.dot(E3)) - 4 * E3) and vec0(-grad(-rv.dot(E3) / 4) - E3))
Em = (rv / rr**5 * 3 * z - sp.Matrix([0, 0, 1]) / rr**3)  # n = −3、原点の外で渦なし・湧き出しなし
check("発展2 n = −3 の場でも φ = r·E/2、A = −B×r", vec0((curl(Em)).applyfunc(sp.simplify)) and vec0((-grad(rv.dot(Em) / 2) - Em).applyfunc(sp.simplify)) and vec0((curl(-Em.cross(rv)) - Em).applyfunc(sp.simplify)))
rho2 = x**2 + y**2
Ex2 = sp.Matrix([2 * x * y, y**2 - x**2, 0]) / rho2**2 * -1  # z 軸を除いた領域で n = −2 の渦なし（−∇(y/ρ²) の符号違い）
check("発展2 z 軸を除いた領域の n = −2 の渦なしの場でも、φ = r·E", vec0(curl(Ex2).applyfunc(sp.simplify)) and vec0((-grad(rv.dot(Ex2)) - Ex2).applyfunc(sp.simplify)))
B2 = curl(sp.Matrix([x * y * z, z**3 - x**2 * y, x**2 * z + y**3]))
check("発展2 n = 2 の湧き出しなしの場：rot(B×r) = 4B", zz(div(B2)) and vec0(curl(B2.cross(rv)) - 4 * B2))
n_ = sp.symbols("n")
check("発展2 ∫₀¹λⁿdλ = 1/(n+1)（n = 0〜3）、∫_∞¹λⁿdλ = 1/(n+1)（n = −2〜−5）",
      all(sp.integrate(lam**q, (lam, 0, 1)) == Rat(1, q + 1) for q in range(4)) and all(sp.integrate(lam**q, (lam, sp.oo, 1)) == Rat(1, q + 1) for q in range(-5, -1)))
Bt = sp.Matrix([y, z, x])
At = Bt.cross(rv) / 3
check("発展2(2) B = (y, z, x) では A = (1/3)(z² − xy, x² − yz, y² − zx)、rot A = B", vec0(At - sp.Matrix([z**2 - x * y, x**2 - y * z, y**2 - z * x]) / 3) and vec0(curl(At) - Bt) and zz(div(Bt)))
Vv = sp.Matrix([-y, x, 0]) / rho2
Iv = rv / rr**3
sc = lambda F: F.subs({x: lam * x, y: lam * y, z: lam * z}, simultaneous=True)
check("発展2(3) 渦の場は −1 次、逆2乗の場は −2 次", vec0((sc(Vv) - Vv / lam).applyfunc(sp.simplify)) and vec0((sc(Iv) - Iv / lam**2).applyfunc(sp.simplify)))
check("発展2(3) 渦の場は r·E = 0、逆2乗の場は B×r = 0", zz(rv.dot(Vv)) and vec0(Iv.cross(rv)))
check("発展2(3) 渦の場に (2)：A = B×r = (xz, yz, −x² − y²)/(x² + y²)、rot A = B", zz(div(Vv)) and vec0((Vv.cross(rv) - sp.Matrix([x * z, y * z, -x**2 - y**2]) / rho2).applyfunc(sp.simplify)) and vec0((curl(Vv.cross(rv)) - Vv).applyfunc(sp.simplify)))


def circ_R(F, RR):
    c_ = {x: RR * sp.cos(t), y: RR * sp.sin(t), z: 0}
    return sp.integrate(sp.simplify(F.subs(c_).dot(sp.Matrix([-RR * sp.sin(t), RR * sp.cos(t), 0]))), (t, 0, 2 * pi))


check("発展2(3) 循環の倍率は λ^(n+1)：渦の場で同じ 2π、回る場（n = 1）で λ² 倍", circ_R(Vv, R) == 2 * pi and circ_R(Vv, 2 * R) == 2 * pi and zz(circ_R(sp.Matrix([-y, x, 0]), 2 * R) / circ_R(sp.Matrix([-y, x, 0]), R) - 4))
check("発展2(3) n ≠ −1 の渦なしの場（z 軸を除いた n = −2 の例）の循環は0、2^(n+1) = 1 は n = −1 だけ", zz(circ_R(Ex2, R)) and [q for q in range(-6, 7) if 2.0 ** (q + 1) == 1] == [-1] and [q for q in range(-6, 7) if 2.0 ** (q + 2) == 1] == [-2])
Eq = sp.Matrix([y * z, z * x, x * y])
check("発展2 確かめ E = (yz, zx, xy)：r·E = 3xyz、φ = −xyz。逆2乗の場：r·E = 1/r、φ = 1/r", zz(rv.dot(Eq) - 3 * x * y * z) and vec0(grad(x * y * z) - Eq) and zz(sp.simplify(rv.dot(Iv) - 1 / rr)) and vec0((-grad(1 / rr) - Iv).applyfunc(sp.simplify)))
check("発展2 誤り1 φ = −r·E では、一様な場は合い、(yz, zx, xy) は3倍になる", vec0(grad(rv.dot(sp.Matrix([a, b, k]))) - sp.Matrix([a, b, k])) and vec0(grad(rv.dot(Eq)) - 3 * Eq))
Er2 = rv / rr**2
check("発展2 誤り2 回る場は r·E = 0。誤り3 r/r² は −1 次の渦なしで、φ = −ln r、円の循環は0", zz(rv.dot(sp.Matrix([-y, x, 0]))) and vec0(curl(Er2).applyfunc(sp.simplify)) and vec0((grad(sp.log(rr)) - Er2).applyfunc(sp.simplify)) and circ_R(Er2, R) == 0)
check("発展2 もう一歩 (1/2)(1,0,0)×r = (0, −z/2, y/2) を足すと、回転は (1 + y, z, x)", vec0(sp.Matrix([1, 0, 0]).cross(rv) / 2 - sp.Matrix([0, -z / 2, y / 2])) and vec0(curl(At + sp.Matrix([0, -z / 2, y / 2])) - sp.Matrix([1 + y, z, x])))

# ══ 発展3　逆2乗の場を回転で書くと、ひげが残る ══════════════════════
Ap = (1 - sp.cos(th)) / (r * sp.sin(th))
Am = -(1 + sp.cos(th)) / (r * sp.sin(th))
for nm, Aq in (("A", Ap), ("A′", Am)):
    c_ = curl_sph([0, 0, Aq])
    check(f"発展3 {nm} の回転は r̂/r²（0 < θ < π）", zz(sp.simplify(c_[0] - 1 / r**2)) and zz(c_[1]) and zz(c_[2]))
u_ = sp.symbols("u", positive=True)
check("発展3(1) かさの立体角 2π(1 − cosθ) = 円の循環 2πr sinθ A_φ", zz(sp.integrate(2 * pi * sp.sin(u_), (u_, 0, th)) - 2 * pi * (1 - sp.cos(th))) and zz(2 * pi * r * sp.sin(th) * Ap - 2 * pi * (1 - sp.cos(th))))
Ac = sp.Matrix([-y, x, 0]) / (rr * (rr + z))
check("発展3(1) 直交座標 A = (−y, x, 0)/(r(r + z)) の回転は r/r³", vec0((curl(Ac) - Iv).applyfunc(sp.simplify)))
pt = {x: 0.3, y: -0.7, z: 0.5}
rn = float(rr.subs(pt))
thn = math.acos(0.5 / rn)
check("発展3(1) (1 − cosθ)/(r sinθ) = sinθ/(r(1 + cosθ)) = |(−y, x, 0)|/(r(r + z))（数値）", close((1 - math.cos(thn)) / (rn * math.sin(thn)), math.sin(thn) / (rn * (1 + math.cos(thn)))) and close(math.hypot(0.3, 0.7) / (rn * (rn + 0.5)), math.sin(thn) / (rn * (1 + math.cos(thn)))))
check("発展3(2) θ → π で細い円の循環は 4π、A_φ は限りなく大きい。球面の流束は 4π", sp.limit(2 * pi * (1 - sp.cos(th)), th, pi) == 4 * pi and sp.limit(Ap.subs(r, 1), th, pi, "-") == sp.oo and 4 * pi * r**2 / r**2 == 4 * pi)
check("発展3(3) 負の側のかさの立体角 2π(1 + cosθ) = −2πr sinθ A′_φ", zz(sp.integrate(2 * pi * sp.sin(u_), (u_, th, pi)) - 2 * pi * (1 + sp.cos(th))) and zz(-2 * pi * r * sp.sin(th) * Am - 2 * pi * (1 + sp.cos(th))))
check("発展3(3) A − A′ = 2/(r sinθ) φ̂ = ∇(2φ)", zz(sp.simplify(Ap - Am - 2 / (r * sp.sin(th)))) and zz(sp.diff(2 * ph, ph) / (r * sp.sin(th)) - 2 / (r * sp.sin(th))))
# 波打った道 θ(φ) での循環を、立体角の数値積分と比べる
thc = lambda q: 1.2 + 0.4 * math.sin(2 * q) + 0.2 * math.cos(3 * q)
cA = quad(lambda q: 1 - math.cos(thc(q)), 0, 2 * math.pi)[0]
cAm = quad(lambda q: -(1 + math.cos(thc(q))), 0, 2 * math.pi)[0]
OmP = dblquad(lambda v, q: math.sin(v), 0, 2 * math.pi, 0, thc)[0]
OmM = dblquad(lambda v, q: math.sin(v), 0, 2 * math.pi, thc, math.pi)[0]
check("発展3(3) 波打った道でも、A の循環 = Ω₊、A′ の循環 = −Ω₋、差 = 4π", close(cA, OmP) and close(cAm, -OmM) and close(cA - cAm, 4 * math.pi))
check("発展3 極限 θ → 0 で A_φ → θ/(2r) = Bs/2（B = 1/r²、s = rθ）", sp.limit(Ap / (th / (2 * r)), th, 0) == 1)
check("発展3 確かめ 赤道の循環は 2π、A′ では −2π、差 4π", (2 * pi * r * Ap).subs(th, pi / 2) == 2 * pi and (2 * pi * r * Am).subs(th, pi / 2) == -2 * pi)
check("発展3 誤り3 A′ の符号を逆にすると、回転は −r̂/r²", zz(sp.simplify(curl_sph([0, 0, -Am])[0] + 1 / r**2)))

# ══ 発展4　場の強さの山は、何もない場所には作れない ══════════════════
ph4 = x**3 - 3 * x * y**2 + 2 * y * z + x**2 - z**2
E4 = grad(ph4)
f4 = E4.dot(E4)
check("発展4(1) div = 0、rot = 0 の場で、各成分のラプラシアンは0、∇²|E|² = 2Σ|∇E_i|²", zz(div(E4)) and vec0(curl(E4)) and all(zz(lap(c_)) for c_ in E4) and zz(lap(f4) - 2 * sum(grad(c_).dot(grad(c_)) for c_ in E4)))
gl, wl = np.polynomial.legendre.leggauss(16)
fn4 = sp.lambdify((x, y, z), f4)
ln4 = sp.lambdify((x, y, z), lap(f4))
cen = (0.3, -0.2, 0.5)


def sph_avg(fn, rad_):
    tot = 0.0
    for c_, w_ in zip(gl, wl):
        s_ = math.sqrt(1 - c_**2)
        for q in np.arange(32) * 2 * np.pi / 32:
            tot += w_ / 2 / 32 * fn(cen[0] + rad_ * s_ * math.cos(q), cen[1] + rad_ * s_ * math.sin(q), cen[2] + rad_ * c_)
    return tot


vals = [sph_avg(fn4, q) for q in (1e-9, 0.2, 0.4, 0.6)]
check("発展4(2) 球面の上の平均は、中心の値から始まり、ρ とともに増える", close(vals[0], fn4(*cen)) and vals[0] < vals[1] < vals[2] < vals[3])
dM = (sph_avg(fn4, 0.4 + 1e-4) - sph_avg(fn4, 0.4 - 1e-4)) / 2e-4
vol = quad(lambda q: 4 * math.pi * q**2 * sph_avg(ln4, q), 0, 0.4)[0]
check("発展4(2) dM/dρ = (1/4πρ²)∫∇²f dV", close(dM, vol / (4 * math.pi * 0.16), 1e-5))
c = sp.symbols("c", positive=True)  # |c|
E4s = kap * sp.Matrix([x, y, -2 * z])
U4 = c * E4s.dot(E4s) + m * g * z
z0 = -m * g / (8 * c * kap**2)
check("発展4(3) E = κ(x, y, −2z) は div = 0、rot = 0。つり合いは z₀ = −mg/(8|c|κ²)", zz(div(E4s)) and vec0(curl(E4s)) and all(zz(sp.diff(U4, v).subs({x: 0, y: 0, z: z0})) for v in (x, y, z)))
check("発展4(3) 平方完成 U = |c|κ²(x² + y²) + 4|c|κ²(z − z₀)² − 4|c|κ²z₀²", zz(U4 - c * kap**2 * (x**2 + y**2) - 4 * c * kap**2 * (z - z0) ** 2 + 4 * c * kap**2 * z0**2))
wx, wz = kap * sp.sqrt(2 * c / m), kap * sp.sqrt(8 * c / m)
check("発展4(3) 角振動数 κ√(2|c|/m) と κ√(8|c|/m)、比 2", zz(sp.diff(U4, x, 2) / m - wx**2) and zz(sp.diff(U4, z, 2) / m - wz**2) and sp.simplify(wz / wx) == 2)
sol = solve_ivp(lambda tt, q: [q[2], q[3], -2 * q[0], -8 * q[1] - 9.8], (0, 40), [0.1, -9.8 / 8 + 0.1, 0, 0], rtol=1e-10, atol=1e-12, dense_output=True)
tt = np.linspace(0, 40, 40001)
q = sol.sol(tt)
per = lambda v: 2 * np.diff(tt[:-1][np.sign(v[1:]) != np.sign(v[:-1])]).mean()
check("発展4(3) 運動を追うと、周期の比（水平：鉛直）は 2：1（|c|κ²/m = 1）", close(per(q[0]) / per(q[1] + 9.8 / 8), 2, 2e-3) and close(per(q[0]), 2 * math.pi / math.sqrt(2), 2e-3))
check("発展4 確かめ ω_鉛直 = √(g/|z₀|)、|z₀| = 1.0 cm で 31 rad/s、水平 16 rad/s", zz(wz**2 - g / -z0) and round(math.sqrt(9.8 / 0.010)) == 31 and round(math.sqrt(9.8 / 0.010) / 2) == 16)
check("発展4 誤り1 E = κ(x, y, −2z) では ∇²|E|² = κ²(2 + 2 + 8) = 12κ²", zz(lap(E4s.dot(E4s)) - 12 * kap**2))
check("発展4 誤り3 原点では −mg が残り、角振動数は同じ", zz(-sp.diff(U4, z).subs(z, 0) + m * g) and zz(sp.diff(U4, z, 3)))
check("発展4 図1 U/(mg|z₀|) = u²/2 + u（u = z/|z₀|）", zz((U4.subs({x: 0, y: 0, z: -z0 * u_}) / (m * g * -z0)) - u_**2 / 2 - u_))
avgp = [sph_avg(sp.lambdify((x, y, z), ph4), q) for q in (1e-9, 0.3, 0.6)]
check("発展4 もう一歩 ∇²φ = 0 なら、球面の上の平均は一定", close(avgp[0], avgp[1]) and close(avgp[0], avgp[2]))

# ══ 発展5　木の角材は、まっすぐ浮いていられるか ══════════════════════
G5 = sp.Matrix([sp.Function(f"G{i}")(x, y, z) for i in range(3)])
cv = sp.Matrix(sp.symbols("c1 c2 c3", real=True))
nv = sp.Matrix(sp.symbols("n1 n2 n3", real=True))
H5 = sp.Matrix(sp.symbols("H1 H2 H3", real=True))
pf5 = sp.Function("p")(x, y, z)
check("発展5(1) div(G×c) = c·rot G、(G×c)·n̂ = c·(n̂×G)", zz(div(G5.cross(cv)) - cv.dot(curl(G5))) and zz(H5.cross(cv).dot(nv) - cv.dot(nv.cross(H5))))
check("発展5(2) rot(p r) = ∇p×r、r×(−p n̂) = n̂×(p r)", vec0(curl(pf5 * rv) - grad(pf5).cross(rv)) and vec0(rv.cross(-nv) - nv.cross(rv)))
Gt = sp.Matrix([y * z**2, x**2 * y, z * x + y**3])  # 直方体 [0,1]×[0,2]×[0,3] で (1) を直接確かめる
lim = {x: (0, 1), y: (0, 2), z: (0, 3)}
lhs = sp.zeros(3, 1)
for i, v in enumerate((x, y, z)):
    o = [q for q in (x, y, z) if q != v]
    for sg, val in ((-1, lim[v][0]), (1, lim[v][1])):
        nn = sp.zeros(3, 1)
        nn[i] = sg
        lhs += nn.cross(Gt).subs(v, val).applyfunc(lambda q: sp.integrate(q, (o[0], *lim[o[0]]), (o[1], *lim[o[1]])))
rhs = curl(Gt).applyfunc(lambda q: sp.integrate(q, (x, 0, 1), (y, 0, 2), (z, 0, 3)))
check("発展5(1) 直方体と多項式の場で、∮n̂×G dS = ∫rot G dV", vec0(lhs - rhs))
check("発展5 確かめ 球と回る場：両辺とも (8π/3)R³、∫sin³θdθ = 4/3", zz(2 * pi * R**3 * sp.integrate(sp.sin(th) ** 3, (th, 0, pi)) - 8 * pi * R**3 / 3) and sp.integrate(sp.sin(th) ** 3, (th, 0, pi)) == Rat(4, 3) and zz(2 * Rat(4, 3) * pi * R**3 - 8 * pi * R**3 / 3))
al, X = sp.symbols("alpha X", real=True)
XB = 2 / (a * h) * sp.integrate(X * (h / 2 - al * X), (X, -a / 2, a / 2))
YB = 2 / (a * h) * sp.integrate((al**2 * X**2 - h**2 / 4) / 2, (X, -a / 2, a / 2))
check("発展5(3) X_B = −a²α/(6h)、Y_B = −h/4 + O(α²)", zz(XB + a**2 * al / (6 * h)) and zz(YB.subs(al, 0) + h / 4) and zz(sp.diff(YB, al).subs(al, 0)))


def torque_num(aa, hh, alp, n=40000):
    """傾けた断面のふちにそって、水の圧力を直接足す（中心のまわり、ρg = 1、奥行き1）"""
    ca, sa = math.cos(alp), math.sin(alp)
    cs = [(X_ * ca - Y_ * sa, X_ * sa + Y_ * ca) for X_, Y_ in ((-aa / 2, -hh / 2), (aa / 2, -hh / 2), (aa / 2, hh / 2), (-aa / 2, hh / 2))]
    N = Fy = 0.0
    tm = (np.arange(n) + 0.5) / n
    for i in range(4):
        p0, p1 = cs[i], cs[(i + 1) % 4]
        dx, dy = p1[0] - p0[0], p1[1] - p0[1]
        PX, PY = p0[0] + dx * tm, p0[1] + dy * tm
        pr = np.maximum(-PY, 0)
        fx, fy = -pr * dy, pr * dx  # 外向きの法線は (dy, −dx)
        N += float((PX * fy - PY * fx).mean())
        Fy += float(fy.mean())
    return N, Fy


N1, F1 = torque_num(1.0, 1.0, 0.01)
N2, F2 = torque_num(1.5, 1.0, 0.01)
N3, _ = torque_num(1.21, 1.0, 0.002)
N4, _ = torque_num(1.24, 1.0, 0.002)
check("発展5(3) 圧力を直接足したトルク：−Wα(a²/(6h) − h/4) と一致（a/h = 1 で +Waα/12、1.5 で戻す向き）", close(F1, 0.5) and close(N1 / (F1 * 0.01), 1 / 12, 1e-3) and close(N2 / (F2 * 0.01), -(1.5**2 / 6 - 0.25), 1e-3))
check("発展5(3) 境目は a/h = √(3/2) ≈ 1.22（1.21 では傾きを増し、1.24 では戻す）", sig(math.sqrt(1.5), 1.22, 3) and N3 > 0 > N4)
check("発展5(2) 面で足したトルクは、水面より下の部分の重心にはたらく浮力のトルクと同じ（α = 0.3 でも）", all(close(torque_num(aa, 1.0, 0.3)[0], (aa / 2) * (-math.tan(0.3) * aa**2 / 6 * math.cos(0.3) - (-0.25 + math.tan(0.3) ** 2 * aa**2 / 12) * math.sin(0.3)), 1e-4) for aa in (1.0, 1.5, 2.0)))
check("発展5 誤り1 X_B = 0 とすると x_B = +αh/4。誤り2 αY を忘れると x_B = −a²α/(6h)", zz(-al * YB.subs(al, 0) - al * h / 4) and zz(XB + a**2 * al / (6 * h)))
dB = lambda q: math.sin(q) ** 2 / (12 * math.cos(q)) + math.cos(q) / 4  # 正方形（a = 1）の B の深さ
grid_ = np.linspace(0, math.pi / 4, 2001)
check("発展5 もう一歩 正方形の B の深さは 0.250a から減り、45° で最小 a/(3√2) ≈ 0.236a", close(dB(0), 0.25) and close(dB(math.pi / 4), 1 / (3 * math.sqrt(2))) and round(1 / (3 * math.sqrt(2)), 3) == 0.236 and int(np.argmin([dB(q) for q in grid_])) == 2000)
check("発展5 もう一歩 トルクは、W×(B の深さ) の傾きの符号違いで、45° で0", close(torque_num(1.0, 1.0, 0.5)[0], -0.5 * (dB(0.5 + 1e-5) - dB(0.5 - 1e-5)) / 2e-5, 1e-4) and abs(torque_num(1.0, 1.0, math.pi / 4)[0]) < 1e-6)

# ══ 総合1　輪の形の水路を流れる水 ══════════════════════════════
v1, v2 = [0, Om * s, 0], [0, kap / s, 0]
check("総合1(1) 発散は0、回転は 2Ω と 0", zz(div_cyl(v1)) and zz(div_cyl(v2)) and zz(curl_cyl(v1)[2] - 2 * Om) and zz(curl_cyl(v2)[2]))


def spin(vf, T):
    """流れに運ばれる十字の向き：中心を流れとともに動かし、2本の腕の角速度の平均で回す"""
    d_ = 1e-4

    def rhs_(tt, q_):
        p_, be = q_[:2], q_[2]
        rate = 0
        for ang in (be, be + math.pi / 2):
            e1 = np.array([math.cos(ang), math.sin(ang)])
            nn = np.array([-e1[1], e1[0]])
            rate += (np.array(vf(*(p_ + d_ * e1))) - np.array(vf(*(p_ - d_ * e1)))) @ nn / (2 * d_) / 2
        return [*vf(*p_), rate]

    return solve_ivp(rhs_, (0, T), [1.5, 0, 0], rtol=1e-9, atol=1e-10).y[:, -1]


e1 = spin(lambda X_, Y_: (-Y_, X_), 2 * math.pi)
e2 = spin(lambda X_, Y_: (-Y_ / (X_**2 + Y_**2), X_ / (X_**2 + Y_**2)), 2 * math.pi * 1.5**2)
check("総合1(1) 羽根車を流れにのせて追う：Ⅰは1周で1回転、Ⅱは向きを変えない", close(e1[2], 2 * math.pi, 1e-5) and abs(e2[2]) < 1e-5 and np.allclose(e1[:2], [1.5, 0], atol=1e-5) and np.allclose(e2[:2], [1.5, 0], atol=1e-5))
e12 = spin(lambda X_, Y_: (-Y_ * (1 + 1.5**2 / (X_**2 + Y_**2)), X_ * (1 + 1.5**2 / (X_**2 + Y_**2))), math.pi)  # Ω = 1、κ = 1.5²：s = 1.5 で Ωs = κ/s
check("総合1(1) 足した流れでは、速さの等しい円の上を角速度 2Ω で1周し、羽根車は半回転", close(e12[2], math.pi, 1e-5) and np.allclose(e12[:2], [1.5, 0], atol=1e-5))
s1, s2, dph = sp.symbols("s1 s2 Delta", positive=True)
gf = sp.Function("g")
arc = gf(s2) * s2 * dph - gf(s1) * s1 * dph
check("総合1(2) 扇形の循環 = 回転の面積分（g = s³ の例）。sg が一定なら0", zz(arc.subs(gf, sp.Lambda(s, s**3)).doit() - sp.integrate(curl_cyl([0, s**3, 0])[2] * s, (s, s1, s2)) * dph) and zz(arc.subs(gf, sp.Lambda(s, kap / s)).doit()))
check("総合1(3) −∇(−κφ) = κ/s、1周の循環 2πκ、仕切りの両側の差 2πκ", zz(-sp.diff(-kap * ph, ph) / s - kap / s) and zz(kap / s * 2 * pi * s - 2 * pi * kap) and zz((-kap * ph).subs(ph, 0) - (-kap * ph).subs(ph, 2 * pi) - 2 * pi * kap))
check("総合1(3) 流れⅠの扇形の循環 ΩΔφ(s₂² − s₁²) = 回転 2Ω × 扇形の面積", zz(arc.subs(gf, sp.Lambda(s, Om * s)).doit() - Om * dph * (s2**2 - s1**2)) and zz(sp.integrate(2 * Om * s, (s, s1, s2)) * dph - Om * dph * (s2**2 - s1**2)))
Az = -kap * sp.log(s / a)
cAz = curl_cyl([0, 0, Az])
Q2 = h * sp.integrate(kap / s, (s, a, b))
lnba = sp.log(b) - sp.log(a)
lz = lambda e_: sp.simplify(sp.expand_log(sp.expand(e_), force=True)) == 0
check("総合1(4) rot(−κ ln(s/a) e_z) = (κ/s)φ̂、流量 κh ln(b/a) = 縁の循環 −hA_z(b)", zz(cAz[0]) and zz(cAz[1] - kap / s) and zz(cAz[2]) and lz(Q2 - kap * h * lnba) and lz(-h * Az.subs(s, b) - kap * h * lnba) and zz(Az.subs(s, a)))
Q1 = h * sp.integrate(Om * s, (s, a, b))
Omv = 2 * kap * lnba / (b**2 - a**2)
K1 = rho / 2 * 2 * pi * h * sp.integrate((Om * s) ** 2 * s, (s, a, b))
K2 = rho / 2 * 2 * pi * h * sp.integrate((kap / s) ** 2 * s, (s, a, b))
check("総合1(5) Ω = 2κ ln(b/a)/(b² − a²)、K_Ⅱ = πρhκ² ln(b/a)、K_Ⅰ = πρhΩ²(b⁴ − a⁴)/4", lz(Q1.subs(Om, Omv) - Q2) and lz(K2 - pi * rho * h * kap**2 * lnba) and zz(K1 - pi * rho * h * Om**2 * (b**4 - a**4) / 4))
check("総合1(5) 比 (b² + a²)/(b² − a²)·ln(b/a)", lz(sp.simplify(K1.subs(Om, Omv) / (pi * rho * h * kap**2 * lnba)) - (b**2 + a**2) / (b**2 - a**2) * lnba))
l2 = math.log(2)
On = 2 * l2 / 3
check("総合1(5) b = 2a：(5/3)×0.693 = 1.155 ≈ 1.16、Ω = 0.462κ/a²、内側 0.46κ/a、外側 0.92κ/a", round(5 / 3 * 0.693, 3) == 1.155 and round(5 / 3 * l2, 2) == 1.16 and round(On, 3) == 0.462 and round(On, 2) == 0.46 and round(2 * On, 2) == 0.92)
check("総合1 図3 2つの曲線の下の面積は同じ（流量が同じ）", close(quad(lambda q: 1 / q, 1, 2)[0], quad(lambda q: On * q, 1, 2)[0]))
psi_ = (s - 1) * (2 - s) * z * (1 - z) * sp.sin(ph)
W1 = curl_cyl([0, 0, psi_])  # 上下の動きのない、φ にもよる流れ
W2 = curl_cyl([0, (s - 1) ** 2 * (2 - s) ** 2 * z * (1 - z) * (1 + sp.cos(ph)), 0])  # 断面の中を回る流れ（上下にも動く）
flat = lambda W: (zz(sp.simplify(div_cyl(W))) and all(zz(sp.simplify(W[0].subs(s, q_))) for q_ in (1, 2)) and all(zz(sp.simplify(W[2].subs(z, q_))) for q_ in (0, 1)))
flux0 = lambda W: zz(sp.integrate(sp.integrate(sp.expand(W[1]), (s, 1, 2)), (z, 0, 1)))
dotv = lambda W: sp.integrate(sp.integrate(sp.integrate(sp.expand(W[1]), (ph, 0, 2 * pi)), (s, 1, 2)), (z, 0, 1))
check("総合1(6) 発散0・壁を通らない・流量0の w の例2つで、∫v_Ⅱ·w dV = 0", all(flat(W) and flux0(W) and zz(dotv(W)) for W in (W1, W2)))
gw = Om * s - kap / s
check("総合1(6) w = v_Ⅰ − v_Ⅱ でも、流量が等しければ ∫v_Ⅱ·w dV = 0", lz(sp.simplify(sp.integrate(kap / s * gw * s, (s, a, b)).subs(Om, Omv))))
Kw = On**2 * 15 / 4 - On * 3 + l2
check("総合1 確かめ 0.8008 − 1.3863 + 0.6931 = 0.1076、÷0.6931 = 0.155 = 1.155 − 1", round(On**2 * 15 / 4, 4) == 0.8008 and round(On * 3, 4) == 1.3863 and round(l2, 4) == 0.6931 and round(Kw, 4) == 0.1076 and round(Kw / l2, 3) == 0.155 and close(Kw / l2, 5 / 3 * l2 - 1) and round(On, 4) == 0.4621 and close(Kw, quad(lambda q: (On * q - 1 / q) ** 2 * q, 1, 2)[0]))
ep = sp.symbols("epsilon", positive=True)
check("総合1 極限 b → a で比 → 1", sp.limit(((1 + ep) ** 2 + 1) / ((1 + ep) ** 2 - 1) * sp.log(1 + ep), ep, 0) == 1)
Qn, K2n = 5 * l2, math.pi * 1e3 * 25 * l2
Onn = 2 * 5 * l2 / 75
check("総合1(7) Ⅱ：1.0 m/s、0.50 m/s、Q = 3.5 m³/s、K_Ⅱ = 5.4×10⁴ J", 5.0 / 5.0 == 1.0 and 5.0 / 10 == 0.50 and sig(Qn, 3.5, 2) and sig(K2n, 5.4e4, 2) and sig(K2n, 5.44e4, 3))
check("総合1(7) Ⅰ：Ω = 0.0924 rad/s、外側 0.92 m/s、K_Ⅰ = 6.3×10⁴ J", sig(Onn, 0.0924, 3) and sig(Onn * 10, 0.92, 2) and sig(math.pi * 1e3 * Onn**2 * (1e4 - 625) / 4, 6.3e4, 2) and sig(1.155 * 5.44e4, 6.3e4, 2))
check("総合1 誤り1 円にそった腕 v/s = κ/s²、半径の腕 dv/ds = −κ/s²", zz(sp.diff(kap / s, s) + kap / s**2))
check("総合1 誤り2 体積要素の s を忘れると比は (7/3)×0.462²/0.5 = 0.996（1より小さい）", round(On**2 * 7 / 3 / 0.5, 3) == 0.996 and close(quad(lambda q: (On * q) ** 2, 1, 2)[0] / quad(lambda q: 1 / q**2, 1, 2)[0], On**2 * 7 / 3 / 0.5))
check("総合1 誤り3 v = 2v_Ⅱ なら ∫v_Ⅱ·w dV = ∫v_Ⅱ² dV > 0", K2n > 0)

# ══ 総合2　球の形をした渦 ══════════════════════════════════
Aph = k * s * (a**2 - s**2 - z**2)
v = [sp.expand(q_) for q_ in curl_cyl([0, Aph, 0])]
check("総合2(1) v = 2ksz ŝ + 2k(a² − z² − 2s²)e_z、発散0", zz(v[0] - 2 * k * s * z) and zz(v[1]) and zz(v[2] - 2 * k * (a**2 - z**2 - 2 * s**2)) and zz(div_cyl(v)))
check("総合2(1) v_r = 2kz(a² − r²)/r", zz(s * v[0] + z * v[2] - 2 * k * z * (a**2 - s**2 - z**2)))
c2 = curl_cyl(v)
check("総合2(2) rot v = 10ks φ̂（2ks + 8ks）。羽根車は s = a で 5ka", zz(c2[0]) and zz(c2[2]) and zz(c2[1] - 10 * k * s) and zz(sp.diff(v[0], z) - 2 * k * s) and zz(sp.diff(v[2], s) + 8 * k * s) and zz((c2[1] / 2).subs(s, a) - 5 * k * a))
on = {s: a * sp.sin(th), z: a * sp.cos(th)}
check("総合2(3) 球面の上：v_s = 2ka² sinθcosθ、v_z = −2ka² sin²θ、まとめて 2ka² sinθ θ̂", zz(sp.simplify(v[0].subs(on) - 2 * k * a**2 * sp.sin(th) * sp.cos(th))) and zz(sp.simplify(v[2].subs(on) + 2 * k * a**2 * sp.sin(th) ** 2)) and zz(sp.simplify((v[0] * sp.cos(th) - v[2] * sp.sin(th)).subs(on) - 2 * k * a**2 * sp.sin(th))))
ax = sp.integrate(v[2].subs(s, 0), (z, -a, a))
me = sp.integrate(2 * k * a**2 * sp.sin(th) * a, (th, 0, pi))
hd = sp.integrate(sp.integrate(10 * k * r * sp.sin(th) * r, (r, 0, a)), (th, 0, pi))
check("総合2(3) 8ka³/3 + 4ka³ = 20ka³/3 = 半円板の面積分", zz(ax - Rat(8, 3) * k * a**3) and zz(me - 4 * k * a**3) and zz(ax + me - hd) and zz(hd - Rat(20, 3) * k * a**3))
zeros = sp.solve([s * z, 1 - z**2 - 2 * s**2], [s, z], dict=True)
S_, Z_ = sp.symbols("S Z", real=True)
zr = {(sp.nsimplify(q_[S_]), sp.nsimplify(q_[Z_])) for q_ in sp.solve([S_ * Z_, 1 - Z_**2 - 2 * S_**2], [S_, Z_], dict=True) if q_[S_] >= 0}
check("総合2(4) 速度が0の点は (s, z) = (0, ±a)、(a/√2, 0) だけ", zr == {(0, 1), (0, -1), (sp.sqrt(2) / 2, 0)})
ps_ = s**2 * (a**2 - s**2 - z**2)
check("総合2(4) ∂ψ/∂s = (s/k)v_z、∂ψ/∂z = −(s/k)v_s、v·∇ψ = 0", zz(sp.diff(ps_, s) - s / k * v[2]) and zz(sp.diff(ps_, z) + s / k * v[0]) and zz(v[0] * sp.diff(ps_, s) + v[2] * sp.diff(ps_, z)))
tr = solve_ivp(lambda tt_, q_: [2 * q_[0] * q_[1], 2 * (1 - q_[1] ** 2 - 2 * q_[0] ** 2)], (0, 30), [0.3, 0.0], rtol=1e-10, atol=1e-12, dense_output=True)
yy = tr.sol(np.linspace(0, 30, 3001))
psn = yy[0] ** 2 * (1 - yy[0] ** 2 - yy[1] ** 2)
check("総合2(4) 水を追うと、s²(a² − r²) は一定で、球の中を回り続け、軸の近くで上向き", np.ptp(psn) < 1e-7 and (yy[0] ** 2 + yy[1] ** 2).max() < 1 and 2 * (1 - 2 * 0.09) > 0 and yy[0].max() > 1 / math.sqrt(2) > yy[0].min())
Phi = U * (r + a**3 / (2 * r**2)) * sp.cos(th)
f_ = sp.Function("f")(r)
al_, be_ = sp.symbols("alpha_ beta_")
check("総合2(5) ∇²(f cosθ) = (f″ + 2f′/r − 2f/r²)cosθ = ((r²f)′/r²)′cosθ", zz(sp.simplify(lap_sph(f_ * sp.cos(th)) / sp.cos(th) - (f_.diff(r, 2) + 2 * f_.diff(r) / r - 2 * f_ / r**2))) and zz(sp.simplify(sp.diff(sp.diff(r**2 * f_, r) / r**2, r) - (f_.diff(r, 2) + 2 * f_.diff(r) / r - 2 * f_ / r**2))) and zz(sp.simplify(f_.diff(r) + 2 * f_ / r - sp.diff(r**2 * f_, r) / r**2)))
fs = al_ * r + be_ / r**2
check("総合2(5) f = αr + β/r² は解で、(r²f)′ = 3αr²", zz(sp.simplify(lap_sph(fs * sp.cos(th)))) and zz(sp.diff(r**2 * fs, r) - 3 * al_ * r**2))
vr, vt = -sp.diff(Phi, r), -sp.diff(Phi, th) / r
check("総合2(5) Φ は ∇²Φ = 0、r = a で v_r = 0、遠くで −U e_z", zz(sp.simplify(lap_sph(Phi))) and zz(vr.subs(r, a)) and zz(sp.limit(vr, r, sp.oo) + U * sp.cos(th)) and zz(sp.limit(vt, r, sp.oo) - U * sp.sin(th)))
kk = 3 * U / (4 * a**2)
check("総合2(6) 球面の上で (3/2)U sinθ = 2ka² sinθ、k = 3U/(4a²)", zz(sp.simplify(vt.subs(r, a) - Rat(3, 2) * U * sp.sin(th))) and zz(2 * kk * a**2 - Rat(3, 2) * U))
arm_in = (sp.diff(v[0], z) - sp.diff(v[2], s)).subs({s: a, z: 0}).subs(k, kk) / 2
vz_o = -U * (1 + a**3 / (2 * s**3))  # 赤道の面（z = 0）の、球の外の v_z
arm_on = (sp.diff(v[0], z).subs({s: a, z: 0}).subs(k, kk) - (sp.diff(v[2], s).subs({s: a, z: 0}).subs(k, kk) + sp.diff(vz_o, s).subs(s, a)) / 2) / 2
check("総合2(2) 赤道のすぐ内側で 5ka、球面をまたぐと 5ka/2", zz(arm_in - 5 * kk * a) and zz(arm_on - Rat(5, 2) * kk * a) and zz(vt.subs({th: pi / 2, r: s}) + vz_o))
check("総合2(7) 中心の水は (3/2)U + U = (5/2)U。誤り：U を引くと U/2、遠くは −2U", zz(v[2].subs({s: 0, z: 0}).subs(k, kk) + U - Rat(5, 2) * U) and Rat(3, 2) - 1 == Rat(1, 2) and -1 - 1 == -2)
ins = sp.integrate(v[2].subs(s, 0).subs(k, kk) + U, (z, -a, a))
ous = sp.integrate((vr.subs(th, 0) + U), (r, a, sp.oo))
oub = sp.integrate((-vr.subs(th, pi) + U), (r, a, sp.oo))
check("総合2(8) 中 4Ua、外 Ua/2 + Ua/2、合わせて 5Ua = 20ka³/3", zz(ins - 4 * U * a) and zz(ous - U * a / 2) and zz(oub - U * a / 2) and zz(ins + ous + oub - 5 * U * a) and zz(Rat(20, 3) * kk * a**3 - 5 * U * a))
far = quad(lambda q_: (float((vt.subs({U: 1, a: 1, r: 200})).subs(th, q_)) - math.sin(q_)) * 200, 0, math.pi)[0]
check("総合2(8) 遠く（R = 200a）を回る分は 1/R² の程度で0に近づく", abs(far) < 2 / 200**2)


def helm(zp):
    """球の中の回転 10ks φ̂ だけから、軸の上の v_z を足し合わせる（a = 1、k = 3/4、遠くが止まる立場）"""
    # 軸の上では、半径 s' の輪にそう渦 w φ̂ の寄与は (1/4π)·2πs'·w·s'/(s'² + (z − z')²)^(3/2)
    return dblquad(lambda s_, z_: 0.5 * 7.5 * s_ * s_**2 / (s_**2 + (zp - z_) ** 2) ** 1.5, -1, 1, 0, lambda z_: math.sqrt(1 - z_**2), epsabs=1e-7)[0]


check("総合2(8) 球の中の渦だけを足すと、中心で 5U/2、軸の上 z = 1.5a で U(a/z)³、z = 0.5a で 2k(a² − z²) + U", close(helm(1e-6), 2.5, 1e-4) and close(helm(1.5), 1 / 1.5**3, 1e-5) and close(helm(0.5), 1.5 * 0.75 + 1, 1e-4))
check("総合2 確かめ 円 s = a/√2 を上へ通る流量は、面積分でも A の循環でも πka⁴/2", zz(sp.integrate(2 * k * (a**2 - 2 * s**2) * 2 * pi * s, (s, 0, a / sp.sqrt(2))) - pi * k * a**4 / 2) and zz((2 * pi * s * Aph).subs({z: 0, s: a / sp.sqrt(2)}) - pi * k * a**4 / 2))
check("総合2 極限 a → 0 で Φ → Uz", zz(sp.limit(Phi, a, 0) - U * r * sp.cos(th)))
check("総合2 誤り2 角の項を忘れると (r²f′)′ = 0 で f = C₁ + C₂/r（Ur は解でない）", zz(sp.diff(r**2 * sp.diff(al_ + be_ / r, r), r)) and not zz(sp.diff(r**2 * U, r)))
po = s**2 * (1 - a**3 / (s**2 + z**2) ** Rat(3, 2))
vso = (vr * sp.sin(th) + vt * sp.cos(th)).subs({sp.sin(th): s / r, sp.cos(th): z / r}).subs(r, sp.sqrt(s**2 + z**2))
vzo = (vr * sp.cos(th) - vt * sp.sin(th)).subs({sp.sin(th): s / r, sp.cos(th): z / r}).subs(r, sp.sqrt(s**2 + z**2))
check("総合2 図3 外の流線の上で s²(1 − a³/r³) は一定", zz(sp.simplify(vso * sp.diff(po, s) + vzo * sp.diff(po, z))))

print("すべて OK" if ok_all else "NG あり")
sys.exit(0 if ok_all else 1)
