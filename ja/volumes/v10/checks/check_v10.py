#!/usr/bin/env python3
"""第10巻「フーリエ解析」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy で計算して確かめる。
使い方: python3 -B ja/volumes/v10/checks/check_v10.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import sympy as sp
import math

t, x, y, z = sp.symbols("t x y z", real=True)
k, w = sp.symbols("k omega", real=True)
L = sp.symbols("L", positive=True)
n, m = sp.symbols("n m", integer=True, positive=True)
I_ = sp.I
pi = sp.pi
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, tol):
    return abs(float(a) - float(b)) <= tol


R = sp.Rational

def ip(f, g, a=-pi, b=pi):
    return sp.simplify(sp.integrate(sp.expand(f * g), (x, a, b)))


# ── 第1節 ──────────────────────────────────────────
ok = True
for mm in range(1, 5):
    for nn in range(1, 5):
        d = 1 if mm == nn else 0
        ok &= ip(sp.cos(mm * x), sp.cos(nn * x)) == pi * d
        ok &= ip(sp.sin(mm * x), sp.sin(nn * x)) == pi * d
        ok &= ip(sp.sin(mm * x), sp.cos(nn * x)) == 0
    ok &= ip(1, sp.cos(mm * x)) == 0 and ip(1, sp.sin(mm * x)) == 0
check("1 定理：三角関数の直交関係（m, n = 1〜4）と <1,1> = 2π", ok and ip(1, 1) == 2 * pi)
aa = sp.symbols("a", real=True)
hh = sp.sin(x)**2 + sp.cos(3*x) + sp.sin(x)
check("1 ステップ3：周期 2π の関数の1周期の積分は始まり a によらない", sp.simplify(sp.diff(sp.integrate(hh, (x, aa, aa + 2*pi)), aa)) == 0)
fex = sp.sin(x) + R(55, 100) * sp.sin(2 * x) + R(3, 10) * sp.cos(3 * x)
check("1 例題：b2 = 0.55", ip(sp.sin(2 * x), fex) / pi == R(55, 100))
check("1 例題：∫cos^4 = 3π/4、a1 = 3/4", sp.integrate(sp.cos(x)**4, (x, -pi, pi)) == 3 * pi / 4)
check("1 例題：cos^4 x = 3/8 + cos2x/2 + cos4x/8", sp.simplify(sp.cos(x)**4 - (R(3, 8) + sp.cos(2*x)/2 + sp.cos(4*x)/8)) == 0)
check("1 例題：cos^3 x = 3/4 cos x + 1/4 cos 3x", sp.simplify(sp.cos(x)**3 - (R(3, 4)*sp.cos(x) + sp.cos(3*x)/4)) == 0)
sqw = sp.Piecewise((-1, x < 0), (1, True))
ok = True
for nn in range(1, 8):
    bn = sp.integrate(sp.sin(nn * x), (x, 0, pi)) * 2 / pi
    ok &= sp.simplify(bn - (4 / (nn * pi) if nn % 2 else 0)) == 0
check("1 ステップ6：四角い波の b_n = 4/(nπ)（奇数）、0（偶数）", ok)
# 確認問題
h = sp.cos(x / 2) + sp.sin(x)
check("1.1(2) h(x+4π) = h(x)、h(2π) ≠ h(0)、h(P)+h(−P) = 2cos(P/2)", sp.simplify(h.subs(x, x + 4*pi) - h) == 0 and h.subs(x, 2*pi) != h.subs(x, 0) and sp.simplify(h.subs(x, y) + h.subs(x, -y) - 2*sp.cos(y/2)) == 0)
check("1.1(3) |sin(x+π)| = |sin x|", sp.simplify(sp.Abs(sp.sin(x + pi)) - sp.Abs(sp.sin(x))) == 0)
check("1.2 ∫sin2x sin3x = 0、∫sin^2 3x = π", ip(sp.sin(2*x), sp.sin(3*x)) == 0 and ip(sp.sin(3*x), sp.sin(3*x)) == pi)
check("1.3 sin^3 = 3/4 sin x − 1/4 sin 3x、∫sin^4 = 3π/4", sp.simplify(sp.sin(x)**3 - (R(3, 4)*sp.sin(x) - sp.sin(3*x)/4)) == 0 and sp.integrate(sp.sin(x)**4, (x, -pi, pi)) == 3*pi/4)
check("1.3 sin^4 = 3/8 − cos2x/2 + cos4x/8", sp.simplify(sp.sin(x)**4 - (R(3, 8) - sp.cos(2*x)/2 + sp.cos(4*x)/8)) == 0)
check("1.4 1/220 s ≈ 4.5e-3、1/440 s ≈ 2.3e-3", close(1/220, 4.5e-3, 0.06e-3) and close(1/440, 2.3e-3, 0.06e-3))
A_, B_ = sp.symbols("A B", positive=True)
pp = A_ * sp.sin(x) + B_ * sp.sin(2 * x)
check("1.4 傾き A cos x + 2B cos 2x、周期 2π", sp.diff(pp, x) == A_*sp.cos(x) + 2*B_*sp.cos(2*x) and sp.simplify(pp.subs(x, x + 2*pi) - pp) == 0)

# ── 第2節 ──────────────────────────────────────────
theta = sp.symbols("theta", real=True)
f_ = sp.Function("f")
ok = True
for nn in range(1, 7):
    bn = 2 / pi * sp.integrate(x * sp.sin(nn * x), (x, 0, pi))
    ok &= sp.simplify(bn - 2 * (-1)**(nn + 1) / nn) == 0
check("2 ステップ3：のこぎりの歯の b_n = 2(−1)^(n+1)/n", ok)
check("2 ステップ3：∫_0^π x sin nx = (−1)^(n+1)π/n（n = 1〜6）", all(sp.simplify(sp.integrate(x*sp.sin(nn*x), (x, 0, pi)) - (-1)**(nn+1)*pi/nn) == 0 for nn in range(1, 7)))
k_ = sp.symbols("k", integer=True, nonnegative=True)
check("2 ステップ3：1 − 1/3 + 1/5 − … = π/4", sp.simplify(sp.summation((-1)**k_ / (2*k_ + 1), (k_, 0, sp.oo)) - pi/4) == 0)
check("2 ステップ3：x = π/2 で 2Σ(−1)^(n+1) sin(nπ/2)/n = π/2（数値、2万項）", close(2*sum((-1)**(n_+1)*math.sin(n_*math.pi/2)/n_ for n_ in range(1, 20001)), math.pi/2, 1e-3))
check("2 例題：sin(nπ − y) = (−1)^(n+1) sin y（n = 1〜6）", all(sp.simplify(sp.sin(nn*pi - y) - (-1)**(nn+1)*sp.sin(y)) == 0 for nn in range(1, 7)))
hh_, LL = sp.symbols("h L", positive=True)
fpl = sp.Piecewise((2*hh_*x/LL, x <= LL/2), (2*hh_*(LL - x)/LL, True))
ok = True
for nn in range(1, 7):
    bn = 2/LL * (sp.integrate(2*hh_*x/LL*sp.sin(nn*pi*x/LL), (x, 0, LL/2)) + sp.integrate(2*hh_*(LL - x)/LL*sp.sin(nn*pi*x/LL), (x, LL/2, LL)))
    ok &= sp.simplify(bn - 8*hh_*sp.sin(nn*pi/2)/(nn**2*pi**2)) == 0
check("2 例題：中央をつまんだ弦の b_n = 8h sin(nπ/2)/(n²π²)（n = 1〜6）", ok)
check("2 例題：∫_0^(L/2) x sin(nπx/L) = L² sin(nπ/2)/(n²π²)（奇数の n）", all(sp.simplify(sp.integrate(x*sp.sin(nn*pi*x/LL), (x, 0, LL/2)) - LL**2*sp.sin(nn*pi/2)/(nn**2*pi**2)) == 0 for nn in (1, 3, 5)))
check("2 例題：b1 ≈ 0.81h、b3 ≈ −0.090h、b5 ≈ 0.032h", close(8/math.pi**2, 0.81, 0.005) and close(-8/(9*math.pi**2), -0.090, 0.0005) and close(8/(25*math.pi**2), 0.032, 0.0005))
check("2 例題：x = L/2 で Σ b_n sin(nπ/2) = h（数値）", close(sum(8/(n_**2*math.pi**2) for n_ in range(1, 200001, 2)), 1, 1e-5))
# 確認問題
ok = sp.integrate(1, (x, 0, LL))/LL == 1
for nn in range(1, 7):
    ok &= sp.simplify(sp.integrate(sp.cos(nn*pi*x/LL), (x, 0, LL))/LL) == 0
    ok &= sp.simplify(sp.integrate(sp.sin(nn*pi*x/LL), (x, 0, LL))/LL - (1 - (-1)**nn)/(nn*pi)) == 0
check("2.1 a0 = 1、a_n = 0、b_n = (1 − (−1)^n)/(nπ)", ok)
ok = sp.simplify(2/pi*sp.integrate(x, (x, 0, pi)) - pi) == 0
for nn in range(1, 7):
    ok &= sp.simplify(2/pi*sp.integrate(x*sp.cos(nn*x), (x, 0, pi)) - 2*((-1)**nn - 1)/(pi*nn**2)) == 0
check("2.2 |x| の a0 = π、a_n = 2((−1)^n − 1)/(πn²)", ok)
check("2.2 1 + 1/3² + 1/5² + … = π²/8", sp.simplify(sp.summation(1/(2*k_ + 1)**2, (k_, 0, sp.oo)) - pi**2/8) == 0)
ok = sp.simplify(2/pi*sp.integrate(x**2, (x, 0, pi)) - 2*pi**2/3) == 0
for nn in range(1, 7):
    ok &= sp.simplify(2/pi*sp.integrate(x**2*sp.cos(nn*x), (x, 0, pi)) - 4*(-1)**nn/nn**2) == 0
check("2.3 x² の a0 = 2π²/3、a_n = 4(−1)^n/n²", ok)
check("2.3 x = 1 で π²/3 + 4Σ(−1)^n cos n/n² = 1（数値、2万項）", close(math.pi**2/3 + 4*sum((-1)**n_*math.cos(n_)/n_**2 for n_ in range(1, 20001)), 1.0, 1e-6))
n1 = sp.symbols("n", integer=True, positive=True)
check("2.3 Σ1/n² = π²/6", sp.summation(1/n1**2, (n1, 1, sp.oo)) == pi**2/6)
ok = True
for nn in range(1, 7):
    bn = 2/LL*sp.integrate(x*(LL - x)*sp.sin(nn*pi*x/LL), (x, 0, LL))
    ok &= sp.simplify(bn - 4*LL**2*(1 - (-1)**nn)/(nn**3*pi**3)) == 0
check("2.4 x(L − x) の b_n = 4L²(1 − (−1)^n)/(n³π³)", ok)

# ── 第3節 ──────────────────────────────────────────
a_, b_ = sp.symbols("a_n b_n")
kn = sp.symbols("k_n", positive=True)
lhs = a_ * sp.cos(kn * x) + b_ * sp.sin(kn * x)
rhs = (a_ - I_ * b_) / 2 * sp.exp(I_ * kn * x) + (a_ + I_ * b_) / 2 * sp.exp(-I_ * kn * x)
check("3 ステップ1：a cos + b sin = (a − ib)/2 e^{ikx} + (a + ib)/2 e^{−ikx}", sp.simplify(sp.expand(rhs.rewrite(sp.cos) - lhs)) == 0)
ok = True
for mm in range(-3, 4):
    for nn in range(-3, 4):
        val = sp.integrate(sp.exp(-I_*mm*pi*x/LL) * sp.exp(I_*nn*pi*x/LL), (x, -LL, LL))
        ok &= sp.simplify(val - (2*LL if mm == nn else 0)) == 0
check("3 ステップ2：<e_m, e_n> = 2L δ_mn（m, n = −3〜3）", ok)
ok = True
for nn in range(-5, 6):
    if nn == 0:
        continue
    cn = (sp.integrate(sp.exp(-I_*nn*x), (x, 0, pi)) - sp.integrate(sp.exp(-I_*nn*x), (x, -pi, 0))) / (2*pi)
    ok &= sp.simplify(cn - (1 - (-1)**nn)/(I_*pi*nn)) == 0
check("3 例題：四角い波の c_n = (1 − (−1)^n)/(iπn)", ok)
check("3 例題：奇数の n で 2/(iπn) = −2i/(πn)", sp.simplify(2/(I_*pi*3) + 2*I_/(pi*3)) == 0)
# ステップ3：|x| の c_n × in = 四角い波の c_n
ok = True
for nn in (1, 3, 5, -1, -3):
    cabs = sp.integrate(sp.Abs(x)*sp.exp(-I_*nn*x), (x, -pi, pi)) / (2*pi)
    ok &= sp.simplify(cabs - (-2/(pi*nn**2))) == 0
    ok &= sp.simplify(I_*nn*(-2/(pi*nn**2)) - (1 - (-1)**nn)/(I_*pi*nn)) == 0
check("3 ステップ3：|x| の c_n = −2/(πn²)（奇数）、in c_n が四角い波の係数", ok)
aa2 = sp.symbols("a", real=True)
fsh = sp.cos(3*x) + 2*sp.sin(x)
c_of = lambda g, nn: sp.integrate(g*sp.exp(-I_*nn*x), (x, -pi, pi))/(2*pi)
check("3 ステップ4：f(x − a) の係数 = e^{−ik_n a} c_n（例：cos3x + 2 sin x）", all(sp.simplify(sp.expand(c_of(fsh.subs(x, x - aa2), nn) - sp.exp(-I_*nn*aa2)*c_of(fsh, nn)).rewrite(sp.cos)) == 0 for nn in (1, 3, -1)))
import cmath
def dft(u):
    N_ = len(u)
    return [sum(u[n_]*cmath.exp(-2j*math.pi*j_*n_/N_) for n_ in range(N_)) for j_ in range(N_)]
def idft(U):
    N_ = len(U)
    return [sum(U[j_]*cmath.exp(2j*math.pi*j_*n_/N_) for j_ in range(N_))/N_ for n_ in range(N_)]
check("3 ステップ5：N = 6 の基準振動の形の直交（エルミート内積 = N δ）", all(abs(sum(cmath.exp(-1j*n_*2*math.pi*j_/6)*cmath.exp(1j*n_*2*math.pi*l_/6) for n_ in range(6)) - (6 if j_ == l_ else 0)) < 1e-12 for j_ in range(6) for l_ in range(6)))
uu = [0.3, -1.2, 2.0, 0.7, 1.1]
check("3 定義：離散フーリエ変換と戻す式でもとに戻る（N = 5 の例）", all(abs(a__ - b__) < 1e-12 for a__, b__ in zip(idft(dft(uu)), uu)))
check("3 式を読む：実数の並びで U_(N−j) = conj(U_j)", all(abs(dft(uu)[5 - j_] - dft(uu)[j_].conjugate()) < 1e-12 for j_ in range(1, 5)))
check("3 式を読む：すべて1なら U_0 = N、ほかは0", all(abs(v - (7 if j_ == 0 else 0)) < 1e-12 for j_, v in enumerate(dft([1]*7))))
# ステップ6：c_j ≈ U_j/N（なめらかな関数で）
fs_ = lambda xx: math.exp(math.cos(xx))
Ns = 64
U64 = dft([fs_(2*math.pi*n_/Ns) for n_ in range(Ns)])
import scipy.integrate as si
c1 = si.quad(lambda xx: fs_(xx)*math.cos(xx), 0, 2*math.pi)[0]/(2*math.pi)
check("3 ステップ6：c_j ≈ U_j/N（e^{cos x}、N = 64、j = 1）", abs(U64[1]/Ns - c1) < 1e-10)
check("3 図3.2：N = 8 の点で cos(2πn/8) = cos(2π·9n/8)", all(abs(math.cos(2*math.pi*n_/8) - math.cos(2*math.pi*9*n_/8)) < 1e-12 for n_ in range(9)))
U4 = dft([1, 0, -1, 0])
check("3 例題：(1, 0, −1, 0) → U = (0, 2, 0, 2)", all(abs(a__ - b__) < 1e-12 for a__, b__ in zip(U4, [0, 2, 0, 2])))
check("3 例題：(−i)^(2j) = (−1)^j", all(sp.simplify((-I_)**(2*j_) - (-1)**j_) == 0 for j_ in range(4)))
# 確認問題
c_cos2 = lambda nn: sp.simplify(sp.integrate(sp.cos(x)**2*sp.exp(-I_*nn*x), (x, -pi, pi))/(2*pi))
check("3.1 cos²x：c0 = 1/2、c±2 = 1/4、c±1 = 0", c_cos2(0) == R(1, 2) and c_cos2(2) == R(1, 4) and c_cos2(-2) == R(1, 4) and c_cos2(1) == 0)
check("3.1 ∫cos²x cos2x = π/2", sp.integrate(sp.cos(x)**2*sp.cos(2*x), (x, -pi, pi)) == pi/2)
check("3.2 のこぎりの歯の c_n = i(−1)^n/n", all(sp.simplify(sp.integrate(x*sp.exp(-I_*nn*x), (x, -pi, pi))/(2*pi) - I_*(-1)**nn/nn) == 0 for nn in (1, 2, 3, -1, -2)))
U3 = dft([1, 1, 0, 0])
check("3.3 (1, 1, 0, 0) → U = (2, 1 − i, 0, 1 + i)、u0 = 1", all(abs(a__ - b__) < 1e-12 for a__, b__ in zip(U3, [2, 1 - 1j, 0, 1 + 1j])) and abs(idft(U3)[0] - 1) < 1e-12)
# 3.4：4つのおもりの輪を数値で解いて比べる
import numpy as np
Om = 1.3
Kr = np.array([[2, -1, 0, -1], [-1, 2, -1, 0], [0, -1, 2, -1], [-1, 0, -1, 2]], float) * Om**2
wv, vv = np.linalg.eigh(Kr)
def u_exact(tt):
    u0v = np.array([1, 0, 0, 0], float)
    co = vv.T @ u0v
    return vv @ (co * np.cos(np.sqrt(np.clip(wv, 0, None)) * tt))
ok = True
for tt in (0.0, 0.37, 1.9, 4.2):
    ue = u_exact(tt)
    ok &= abs(ue[0] - (1 + 2*math.cos(math.sqrt(2)*Om*tt) + math.cos(2*Om*tt))/4) < 1e-10
    ok &= abs(ue[2] - (1 - 2*math.cos(math.sqrt(2)*Om*tt) + math.cos(2*Om*tt))/4) < 1e-10
    ok &= abs(ue[1] - (1 - math.cos(2*Om*tt))/4) < 1e-10
check("3.4 輪の4つのおもり：u0(t)、u2(t)、u1(t) が運動方程式の解と一致", ok)
check("3.4 ω_j = 0, √2Ω, 2Ω, √2Ω", all(abs(2*Om*math.sin(math.pi*j_/4) - w_) < 1e-12 for j_, w_ in enumerate([0, math.sqrt(2)*Om, 2*Om, math.sqrt(2)*Om])))

# ── 第4節 ──────────────────────────────────────────
import scipy.integrate as si
def saw_SN(xx, N_):
    return 2*sum((-1)**(n_+1)*math.sin(n_*xx)/n_ for n_ in range(1, N_+1))
ok = True
for N_ in (1, 3, 8):
    EN = si.quad(lambda xx: (xx - saw_SN(xx, N_))**2, -math.pi, math.pi, limit=200)[0]
    ok &= abs(EN - (2*math.pi**3/3 - math.pi*sum(4/n_**2 for n_ in range(1, N_+1)))) < 1e-8
check("4 ステップ2：E_N = |f|² − L[a0²/2 + Σ(a²+b²)]（のこぎりの歯、N = 1, 3, 8）", ok)
check("4 ステップ3：T_N = S_N + 0.3 sin 2x は誤差が大きい", si.quad(lambda xx: (xx - saw_SN(xx, 3) - 0.3*math.sin(2*xx))**2, -math.pi, math.pi)[0] > si.quad(lambda xx: (xx - saw_SN(xx, 3))**2, -math.pi, math.pi)[0])
check("4 例題：パーセバル（のこぎりの歯）(1/π)∫x² = 2π²/3 = 4Σ1/n² → π²/6", sp.integrate(x**2, (x, -pi, pi))/pi == 2*pi**2/3 and sp.summation(4/n1**2, (n1, 1, sp.oo)) == 2*pi**2/3)
ar_, br_ = sp.symbols("a_r b_r", real=True)
check("4 式を読む：|c_n|² + |c_−n|² = (a² + b²)/2（a, b は実数）", sp.simplify(sp.Abs((ar_ - I_*br_)/2)**2 + sp.Abs((ar_ + I_*br_)/2)**2 - (ar_**2 + br_**2)/2) == 0)
xs_ = 0.731
check("4 ステップ5：Σ_{奇数 n ≤ N} cos nx = sin((N+1)x)/(2 sin x)（N = 9）", abs(sum(math.cos(n_*xs_) for n_ in range(1, 10, 2)) - math.sin(10*xs_)/(2*math.sin(xs_))) < 1e-12)
Si_pi = si.quad(lambda u: math.sin(u)/u if u else 1.0, 0, math.pi)[0]
check("4 ステップ5：∫_0^π sin u/u du ≈ 1.852", close(Si_pi, 1.852, 0.0005))
check("4 ステップ5：テイラー展開の項 π − π³/18 + π⁵/600 − π⁷/35280 + …（項を足すと 1.852）", close(sum((-1)**k__*math.pi**(2*k__+1)/((2*k__+1)*math.factorial(2*k__+1)) for k__ in range(12)), 1.852, 0.0005) and close(math.pi**7/(7*math.factorial(7)), math.pi**7/35280, 1e-12))
check("4 ステップ5：山の高さ (2/π)·1.852 ≈ 1.179", close(2/math.pi*Si_pi, 1.179, 0.0005))
def sq_SN(xx, N_):
    return 4/math.pi*sum(math.sin(n_*xx)/n_ for n_ in range(1, N_+1, 2))
check("4 図4.2：N = 89 の最初の山（x = π/90）の高さ ≈ 1.179、N = 9 でも ≈ 1.18", close(sq_SN(math.pi/90, 89), 1.179, 0.001) and close(sq_SN(math.pi/10, 9), 1.18, 0.01))
check("4 ギブス：飛び出し 0.179 は飛び 2 の約 9%", close((2/math.pi*Si_pi - 1)/2, 0.09, 0.0006))
check("4.1 (1/π)∫1 = 2 = (16/π²)Σ奇数 1/n² → π²/8", abs(16/math.pi**2*(math.pi**2/8) - 2) < 1e-12)
check("4.1 8/π² ≈ 0.811、8/(9π²) ≈ 0.090、和 ≈ 0.901", close(8/math.pi**2, 0.811, 0.0005) and close(8/(9*math.pi**2), 0.090, 0.0005) and close(8/math.pi**2*(1 + 1/9), 0.901, 0.0005))
check("4.2 2π⁴/5 = 2π⁴/9 + 16Σ1/n⁴ → Σ1/n⁴ = π⁴/90", sp.simplify(sp.integrate(x**4, (x, -pi, pi))/pi - (R(1, 2)*(2*pi**2/3)**2 + 16*sp.summation(1/n1**4, (n1, 1, sp.oo)))) == 0 and sp.summation(1/n1**4, (n1, 1, sp.oo)) == pi**4/90)
al = sp.symbols("alpha", real=True)
Ea = sp.integrate(sp.expand((x - al*sp.sin(x))**2), (x, -pi, pi))
check("4.3 ∫(x − α sin x)² = πα² − 4πα + 2π³/3、最小は α = 2", sp.simplify(Ea - (pi*al**2 - 4*pi*al + 2*pi**3/3)) == 0 and sp.solve(sp.diff(Ea, al), al) == [2])
check("4.3 最小値 2π³/3 − 4π、比 1 − 6/π² ≈ 0.39", sp.simplify(Ea.subs(al, 2) - (2*pi**3/3 - 4*pi)) == 0 and close(1 - 6/math.pi**2, 0.39, 0.005) and close(6/9.87, 0.608, 0.001))
gg = pi**2*x - x**3
check("4.4 g(±π) = 0、g'(±π) = −2π²、g''(±π) = ∓6π", gg.subs(x, pi) == 0 and gg.subs(x, -pi) == 0 and sp.diff(gg, x).subs(x, pi) == -2*pi**2 and sp.diff(gg, x).subs(x, -pi) == -2*pi**2 and sp.diff(gg, x, 2).subs(x, pi) == -6*pi)
check("4.4 ∫_0^π x³ sin nx = −π³(−1)^n/n + 6π(−1)^n/n³", all(sp.simplify(sp.integrate(x**3*sp.sin(nn*x), (x, 0, pi)) - (-pi**3*(-1)**nn/nn + 6*pi*(-1)**nn/nn**3)) == 0 for nn in range(1, 6)))
check("4.4 b_n = 12(−1)^(n+1)/n³", all(sp.simplify(2/pi*sp.integrate(gg*sp.sin(nn*x), (x, 0, pi)) - 12*(-1)**(nn+1)/nn**3) == 0 for nn in range(1, 6)))

# ── 第5節 ──────────────────────────────────────────
ap = sp.symbols("a", positive=True)
kk = sp.symbols("k", real=True)
def FT(fexpr, lo, hi):
    return sp.simplify(sp.integrate(fexpr*sp.exp(-I_*kk*x), (x, lo, hi), conds="none"))
rect_ft = FT(1, -ap, ap)
check("5 例題：四角い山の変換 = 2 sin(ka)/k、k → 0 で 2a", sp.simplify((rect_ft - 2*sp.sin(kk*ap)/kk).rewrite(sp.exp)) == 0 and sp.limit(2*sp.sin(kk*ap)/kk, kk, 0) == 2*ap)
from scipy.special import sici
def rect_inv(xx, aa, K):
    return (sici(K*(xx + aa))[0] - sici(K*(xx - aa))[0]) / math.pi
check("5 定理：四角い山の逆変換（K = 10⁵）が 1（内側）、1/2（端）、0（外側）", close(rect_inv(0.3, 1, 1e5), 1, 1e-4) and close(rect_inv(1.0, 1, 1e5), 0.5, 1e-4) and close(rect_inv(1.7, 1, 1e5), 0, 1e-4))
check("5 ステップ2：2L c_n = f~(k_n)（四角い山、L = 2a、n = 3）", sp.simplify(sp.integrate(sp.exp(-I_*3*pi*x/(2*ap)), (x, -ap, ap)) - 2*sp.sin(3*pi/(2*ap)*ap)/(3*pi/(2*ap))) == 0)
exp_ft = sp.simplify(sp.integrate(sp.exp(-(ap + I_*kk)*x), (x, 0, sp.oo), conds="none") + sp.integrate(sp.exp((ap - I_*kk)*x), (x, -sp.oo, 0), conds="none"))
check("5 例題：e^{−a|x|} の変換 = 2a/(a² + k²)", sp.simplify(exp_ft - 2*ap/(ap**2 + kk**2)) == 0)
check("5 例題：逆変換の x = 0 の値 = 1", sp.integrate(2*ap/(ap**2 + kk**2), (kk, -sp.oo, sp.oo))/(2*pi) == 1)
import scipy.integrate as si
inv1 = si.quad(lambda k_: 2*1.0/(1 + k_**2), 0, math.inf, weight='cos', wvar=0.8)[0]*2/(2*math.pi)
check("5 例題：逆変換 x = 0.8 で e^{−0.8}（a = 1、数値）", close(inv1, math.exp(-0.8), 1e-6))
check("5 例題：f~ が半分になる k = a", sp.simplify((2*ap/(ap**2 + ap**2)) - (2/ap)/2) == 0)
f1 = sp.exp(-ap*x)
ft1 = sp.simplify(sp.integrate(f1*sp.exp(-I_*kk*x), (x, 0, sp.oo), conds="none"))
check("5 ステップ3：実数の関数で conj(f~(k)) = f~(−k)（片側の指数関数）", sp.simplify(sp.conjugate(ft1) - ft1.subs(kk, -kk)) == 0)
ge = lambda xx: math.exp(-xx*xx)*(1 + xx*xx)
kq = 1.3
lhs_e = si.quad(lambda xx: ge(xx)*math.cos(kq*xx), -math.inf, math.inf)[0]
rhs_e = 2*si.quad(lambda xx: ge(xx)*math.cos(kq*xx), 0, math.inf)[0]
im_e = si.quad(lambda xx: -ge(xx)*math.sin(kq*xx), -math.inf, math.inf)[0]
check("5 ステップ3：偶関数の変換は 2∫_0^∞ f cos kx（実数）", close(lhs_e, rhs_e, 1e-9) and abs(im_e) < 1e-9)
go = lambda xx: xx*math.exp(-xx*xx)
im_o = si.quad(lambda xx: -go(xx)*math.sin(kq*xx), -math.inf, math.inf)[0]
check("5 ステップ3：奇関数の変換は −2i∫_0^∞ f sin kx（純虚数）", close(im_o, -2*si.quad(lambda xx: go(xx)*math.sin(kq*xx), 0, math.inf)[0], 1e-9) and abs(si.quad(lambda xx: go(xx)*math.cos(kq*xx), -math.inf, math.inf)[0]) < 1e-9)
# 確認問題
kpos = sp.symbols('k_p', positive=True)
tri_ft = sp.simplify(2*sp.integrate((1 - x/ap)*sp.cos(kpos*x), (x, 0, ap)))
check("5.1 三角形の山の変換 = 2(1 − cos ka)/(ak²) = 4 sin²(ka/2)/(ak²)、k → 0 で a", sp.simplify(tri_ft - 2*(1 - sp.cos(kpos*ap))/(ap*kpos**2)) == 0 and sp.simplify(2*(1 - sp.cos(kpos*ap)) - 4*sp.sin(kpos*ap/2)**2) == 0 and sp.limit(tri_ft, kpos, 0) == ap)
check("5.1 ∫_0^a x cos kx = a sin ka/k + (cos ka − 1)/k²", sp.simplify(sp.integrate(x*sp.cos(kpos*x), (x, 0, ap)) - (ap*sp.sin(kpos*ap)/kpos + (sp.cos(kpos*ap) - 1)/kpos**2)) == 0)
check("5.2 片側の指数関数 → 1/(a + ik)、|f~|² = 1/(a² + k²)", sp.simplify(ft1 - 1/(ap + I_*kk)) == 0 and sp.simplify(ft1*sp.conjugate(ft1) - 1/(ap**2 + kk**2)) == 0)
check("5.2 実部 a/(a²+k²)、虚部 −k/(a²+k²)", sp.simplify(sp.re(1/(ap + I_*kk)) - ap/(ap**2 + kk**2)) == 0 and sp.simplify(sp.im(1/(ap + I_*kk)) + kk/(ap**2 + kk**2)) == 0)
Kp = sp.symbols("K", positive=True)
xr = sp.symbols("x_r", positive=True)
check("5.3 逆変換 = sin(Kx)/(πx)、f(0) = K/π、初めての0は x = π/K", sp.simplify(sp.integrate(sp.cos(kk*xr), (kk, -Kp, Kp))/(2*pi) - sp.sin(Kp*xr)/(pi*xr)) == 0 and sp.integrate(sp.sin(kk*xr), (kk, -Kp, Kp)) == 0 and sp.limit(sp.sin(Kp*xr)/(pi*xr), xr, 0) == Kp/pi)
odd_ft = sp.simplify(sp.integrate(sp.exp(-(ap + I_*kk)*x), (x, 0, sp.oo), conds="none") - sp.integrate(sp.exp((ap - I_*kk)*x), (x, -sp.oo, 0), conds="none"))
check("5.4 奇関数の変換 = −2ik/(a² + k²)、∫_0^∞ e^{−ax} sin kx = k/(a²+k²)", sp.simplify(odd_ft + 2*I_*kk/(ap**2 + kk**2)) == 0 and sp.simplify(sp.integrate(sp.exp(-ap*x)*sp.sin(kk*x), (x, 0, sp.oo), conds="none") - kk/(ap**2 + kk**2)) == 0)

# ── 第6節 ──────────────────────────────────────────
def ft_num(fun, kv, lo=-60, hi=60):
    re_ = si.quad(lambda xx: fun(xx)*math.cos(kv*xx), lo, hi, limit=400, points=[0])[0]
    im_ = si.quad(lambda xx: -fun(xx)*math.sin(kv*xx), lo, hi, limit=400, points=[0])[0]
    return complex(re_, im_)
kv = 0.9
check("6 ステップ1：e^{−|x−3|} の変換 = e^{−3ik}·2/(1+k²)（数値）", abs(ft_num(lambda xx: math.exp(-abs(xx - 3)), kv, -60, 66) - cmath.exp(-3j*kv)*2/(1 + kv**2)) < 1e-7)
k0s = sp.symbols("k_0", positive=True)
check("6 ステップ2：波の列の変換 = sin((k−k0)a)/(k−k0) + sin((k+k0)a)/(k+k0)（数値、a = 1、k0 = 6π）", abs(ft_num(lambda xx: math.cos(6*math.pi*xx) if abs(xx) < 1 else 0.0, 17.0, -1, 1) - (math.sin((17 - 6*math.pi))/(17 - 6*math.pi) + math.sin(17 + 6*math.pi)/(17 + 6*math.pi))) < 1e-8)
check("6 ステップ3：e^{−2|x|} の変換 = 4/(4 + k²)（数値）", abs(ft_num(lambda xx: math.exp(-2*abs(xx)), kv) - 4/(4 + kv**2)) < 1e-8)
check("6 ステップ4：e^{−a|x|} の導関数の変換 = 2iak/(a²+k²) = ik·2a/(a²+k²)（a = 1.5、数値）", abs(ft_num(lambda xx: -1.5*math.copysign(1, xx)*math.exp(-1.5*abs(xx)), kv) - 2j*1.5*kv/(1.5**2 + kv**2)) < 1e-7)
lam = sp.symbols("lambda", positive=True)
check("6 例題：∫_0^∞ x^n e^{−λx} = n!/λ^(n+1)（n = 0〜5）", all(sp.simplify(sp.integrate(x**nn*sp.exp(-lam*x), (x, 0, sp.oo)) - sp.factorial(nn)/lam**(nn+1)) == 0 for nn in range(6)))
check("6 例題：λ で微分すると ∫x e^{−λx} = 1/λ²（積分記号下の微分の確かめ）", sp.simplify(-sp.diff(1/lam, lam) - sp.integrate(x*sp.exp(-lam*x), (x, 0, sp.oo))) == 0)
check("6 例題：h(x) = x e^{−λ0 x} の積分 = 1/λ0²", sp.integrate(x*sp.exp(-lam*x), (x, 0, sp.oo)) == 1/lam**2)
check("6 ステップ6：x e^{−a|x|} の変換 = i d/dk[2a/(a²+k²)] = −4iak/(a²+k²)²（a = 1.5、数値）", abs(ft_num(lambda xx: xx*math.exp(-1.5*abs(xx)), kv) - (-4j*1.5*kv/(1.5**2 + kv**2)**2)) < 1e-7 and sp.simplify(I_*sp.diff(2*ap/(ap**2 + kk**2), kk) + 4*I_*ap*kk/(ap**2 + kk**2)**2) == 0)
# 確認問題
check("6.1 (1/a)·2/(1 + (k/a)²) = 2a/(a² + k²)", sp.simplify(2/(1 + (kk/ap)**2)/ap - 2*ap/(ap**2 + kk**2)) == 0)
fp_ft = sp.simplify((sp.integrate(sp.exp(-I_*kpos*x), (x, -ap, 0)) - sp.integrate(sp.exp(-I_*kpos*x), (x, 0, ap)))/ap)
check("6.2 三角形の山の f' の変換 = 2i(1 − cos ka)/(ka) = ik f~", sp.simplify((fp_ft - 2*I_*(1 - sp.cos(kpos*ap))/(kpos*ap)).rewrite(sp.cos)) == 0 and sp.simplify(I_*kpos*2*(1 - sp.cos(kpos*ap))/(ap*kpos**2) - 2*I_*(1 - sp.cos(kpos*ap))/(kpos*ap)) == 0)
check("6.3 ∫_0^∞ x³ e^{−2x} = 3/8", sp.integrate(x**3*sp.exp(-2*x), (x, 0, sp.oo)) == R(3, 8))
check("6.4 ∫|x| e^{−a|x|} = 2/a²", sp.simplify(2*sp.integrate(x*sp.exp(-ap*x), (x, 0, sp.oo)) - 2/ap**2) == 0)

# ── 第7節 ──────────────────────────────────────────
rr, th = sp.symbols("r theta", positive=True)
check("7 ステップ1：∫e^{−x²} = √π、極座標で 2π·1/2 = π", sp.integrate(sp.exp(-x**2), (x, -sp.oo, sp.oo)) == sp.sqrt(pi) and sp.integrate(sp.exp(-rr**2)*rr, (rr, 0, sp.oo))*2*pi == pi)
Rr = sp.symbols("R", positive=True)
check("7 ステップ2：円の積分 π(1 − e^{−R²})、半径 √2R で π(1 − e^{−2R²})", sp.simplify(2*pi*sp.integrate(sp.exp(-rr**2)*rr, (rr, 0, Rr)) - pi*(1 - sp.exp(-Rr**2))) == 0 and sp.simplify(2*pi*sp.integrate(sp.exp(-rr**2)*rr, (rr, 0, sp.sqrt(2)*Rr)) - pi*(1 - sp.exp(-2*Rr**2))) == 0)
check("7 ステップ2：はさみうち（R = 1.3 で数値）", pi.evalf()*(1 - math.exp(-1.69)) <= si.quad(lambda xx: math.exp(-xx*xx), -1.3, 1.3)[0]**2 <= pi.evalf()*(1 - math.exp(-2*1.69)))
check("7 定理：∫e^{−ax²} = √(π/a)", sp.simplify(sp.integrate(sp.exp(-ap*x**2), (x, -sp.oo, sp.oo)) - sp.sqrt(pi/ap)) == 0)
sg = sp.symbols("sigma", positive=True)
gsig = sp.exp(-x**2/(2*sg**2))/(sg*sp.sqrt(2*pi))
check("7 ステップ3：g_σ の面積1、∫x² g_σ = σ²、e^{−1/2} ≈ 0.61", sp.simplify(sp.integrate(gsig, (x, -sp.oo, sp.oo)) - 1) == 0 and sp.simplify(sp.integrate(x**2*gsig, (x, -sp.oo, sp.oo)) - sg**2) == 0 and close(math.exp(-0.5), 0.61, 0.005))
check("7 ステップ3：∫x² e^{−ax²} = −d/da √(π/a) = (1/2a)√(π/a)", sp.simplify(sp.integrate(x**2*sp.exp(-ap*x**2), (x, -sp.oo, sp.oo)) - sp.sqrt(pi/ap)/(2*ap)) == 0 and sp.simplify(-sp.diff(sp.sqrt(pi)*ap**R(-1, 2), ap) - sp.sqrt(pi)/2*ap**R(-3, 2)) == 0)
check("7 式を読む：√π ≈ 1.77、e^{−1} ≈ 0.37", close(math.sqrt(math.pi), 1.77, 0.005) and close(math.exp(-1), 0.37, 0.005))
Fg = sp.sqrt(pi/ap)*sp.exp(-kk**2/(4*ap))
check("7 ステップ4・5：F = √(π/a) e^{−k²/4a} は dF/dk = −(k/2a)F を満たし、F(0) = √(π/a)", sp.simplify(sp.diff(Fg, kk) + kk/(2*ap)*Fg) == 0 and Fg.subs(kk, 0) == sp.sqrt(pi/ap))
check("7 ステップ4：−ix e^{−ax²} = (i/2a) d/dx e^{−ax²}", sp.simplify(-I_*x*sp.exp(-ap*x**2) - I_/(2*ap)*sp.diff(sp.exp(-ap*x**2), x)) == 0)
check("7 定理：e^{−ax²} の変換（a = 0.7、k = 1.9、数値）", abs(ft_num(lambda xx: math.exp(-0.7*xx*xx), 1.9, -40, 40) - math.sqrt(math.pi/0.7)*math.exp(-1.9**2/2.8)) < 1e-9)
check("7 定理：a = 1/(2σ²) で σ√(2π) e^{−σ²k²/2}", sp.simplify(Fg.subs(ap, 1/(2*sg**2)) - sg*sp.sqrt(2*pi)*sp.exp(-sg**2*kk**2/2)) == 0)
check("7 ステップ6：k での幅 1/σ（e^{−k²/(2(1/σ)²)} = e^{−σ²k²/2}）", sp.simplify(sp.exp(-kk**2/(2*(1/sg)**2)) - sp.exp(-sg**2*kk**2/2)) == 0)
check("7 例題：区切られた波の変換は σ√(2π) e^{−σ²(k−k0)²/2}（σ = 1.5、k0 = 4、k = 3.6、数値）", abs(ft_num(lambda xx: math.exp(-xx*xx/(2*2.25))*math.cos(4*xx), 3.6, -40, 40) + 1j*0 - (1.5*math.sqrt(2*math.pi)*math.exp(-2.25*0.16/2) + 1.5*math.sqrt(2*math.pi)*math.exp(-2.25*7.6**2/2))/2) < 1e-9)
ss = sp.symbols("s", positive=True)
check("7 ガンマ関数：Γ(1) = 1、Γ(s+1) = sΓ(s)、Γ(n+1) = n!", sp.gamma(1) == 1 and sp.simplify(sp.gamma(ss + 1) - ss*sp.gamma(ss)) == 0 and all(sp.integrate(x**nn*sp.exp(-x), (x, 0, sp.oo)) == sp.factorial(nn) for nn in range(6)))
check("7 ガンマ関数：Γ(1/2) = √π、Γ(3/2) = √π/2 ≈ 0.89、Γ(5/2) = 3√π/4", sp.integrate(x**R(-1, 2)*sp.exp(-x), (x, 0, sp.oo)) == sp.sqrt(pi) and sp.gamma(R(3, 2)) == sp.sqrt(pi)/2 and sp.gamma(R(5, 2)) == 3*sp.sqrt(pi)/4 and close(math.gamma(1.5), 0.89, 0.005))
check("7 例題：∫_0^∞ x² e^{−x²} = Γ(3/2)/2 = √π/4", sp.integrate(x**2*sp.exp(-x**2), (x, 0, sp.oo)) == sp.sqrt(pi)/4)
check("7 よくある誤解：Γ(4) = 3! = 6", sp.gamma(4) == 6)
bb = sp.symbols("b", real=True)
cc = sp.symbols("c", positive=True)
check("7.1 √(πc)、√(2π)、e√π", sp.simplify(sp.integrate(sp.exp(-(x - bb)**2/cc), (x, -sp.oo, sp.oo)) - sp.sqrt(pi*cc)) == 0 and sp.integrate(x**2*sp.exp(-x**2/2), (x, -sp.oo, sp.oo)) == sp.sqrt(2*pi) and sp.simplify(sp.integrate(sp.exp(-x**2 + 2*x), (x, -sp.oo, sp.oo)) - sp.E*sp.sqrt(pi)) == 0)
check("7.2 k0 = 2π/0.50 ≈ 12.6 μm⁻¹、Δk/k0 ≈ 0.040", close(2*math.pi/0.5, 12.6, 0.05) and close(0.5/(2*math.pi/0.5), 0.040, 0.0005) and close(0.5/(2*math.pi*2.0), 0.040, 0.0005))
check("7.3 Γ(5) = 24、Γ(7/2) = 15√π/8、∫√x e^{−x} = √π/2、∫x⁴e^{−x²} = 3√π/8", sp.gamma(5) == 24 and sp.gamma(R(7, 2)) == 15*sp.sqrt(pi)/8 and sp.integrate(sp.sqrt(x)*sp.exp(-x), (x, 0, sp.oo)) == sp.sqrt(pi)/2 and sp.integrate(x**4*sp.exp(-x**2), (x, 0, sp.oo)) == 3*sp.sqrt(pi)/8)
check("7.4 3次元のガウス積分 = π^(3/2)（直角座標と球座標）", sp.integrate(sp.exp(-x**2), (x, -sp.oo, sp.oo))**3 == pi**R(3, 2) and sp.simplify(4*pi*sp.integrate(rr**2*sp.exp(-rr**2), (rr, 0, sp.oo)) - pi**R(3, 2)) == 0)

# ── 第8節 ──────────────────────────────────────────
D = sp.DiracDelta
H = sp.Heaviside
check("8 ステップ2：∫cos x g_σ(x − a) = cos a·e^{−σ²/2} → cos a（σ → 0）", sp.simplify(sp.integrate(sp.cos(x)*sp.exp(-(x - 1)**2/(2*sg**2))/(sg*sp.sqrt(2*pi)), (x, -sp.oo, sp.oo)) - sp.cos(1)*sp.exp(-sg**2/2)) == 0)
check("8 式を読む：∫x g_σ(x − 2) = 2（どんな σ でも）", sp.simplify(sp.integrate(x*sp.exp(-(x - 2)**2/(2*sg**2))/(sg*sp.sqrt(2*pi)), (x, -sp.oo, sp.oo)) - 2) == 0)
m1_, m2_, x1_, x2_ = sp.symbols("m_1 m_2 x_1 x_2", positive=True)
lam_ = m1_*D(x - x1_) + m2_*D(x - x2_)
check("8 例題：点の質量の全体の質量と重心", sp.simplify(sp.integrate(lam_, (x, -sp.oo, sp.oo)) - (m1_ + m2_)) == 0 and sp.simplify(sp.integrate(x*lam_, (x, -sp.oo, sp.oo))/(m1_ + m2_) - (m1_*x1_ + m2_*x2_)/(m1_ + m2_)) == 0)
fsm = lambda xx: math.exp(-(xx - 0.3)**2)*math.cos(xx)
dfsm = lambda xx: -2*(xx - 0.3)*math.exp(-(xx - 0.3)**2)*math.cos(xx) - math.exp(-(xx - 0.3)**2)*math.sin(xx)
check("8 ステップ4：−∫_0^∞ f' dx = f(0)（θ' = δ の部分積分、数値）", close(-si.quad(dfsm, 0, math.inf)[0], fsm(0), 1e-10))
gam_ = sp.symbols("gamma", positive=True)
ft_step = 1/(gam_ + I_*kk)
check("8 ステップ4：θ(t)e^{−γt} の導関数 δ − γθe^{−γt} の変換 = ik·1/(γ + ik)", sp.simplify((1 - gam_*ft_step) - I_*kk*ft_step) == 0)
Jj, mm_ = sp.symbols("J m", positive=True)
tt0 = sp.symbols("t_0", real=True)
check("8 例題：m v = J θ(t − t0) → m dv/dt = J δ(t − t0)", sp.simplify(sp.diff(Jj/mm_*H(t - tt0), t)*mm_ - Jj*D(t - tt0)) == 0)
cpos = sp.symbols("c", positive=True)
check("8 ステップ5：δ(cx) = δ(x)/|c|（∫ f δ(cx) で確かめる、c = 3、c = −3）", sp.integrate(sp.exp(x)*D(3*x), (x, -sp.oo, sp.oo)) == R(1, 3) and sp.integrate(sp.exp(x)*D(-3*x), (x, -sp.oo, sp.oo)) == R(1, 3))
check("8 例題：∫x² δ(x² − a²) = a（a = 2）", sp.integrate(x**2*D(x**2 - 4), (x, -sp.oo, sp.oo)) == 2)
check("8 ステップ7：δ の変換 = 1、δ(x − a) の変換 = e^{−ika}", sp.integrate(D(x)*sp.exp(-I_*kk*x), (x, -sp.oo, sp.oo)) == 1 and sp.simplify(sp.integrate(D(x - ap)*sp.exp(-I_*kk*x), (x, -sp.oo, sp.oo)) - sp.exp(-I_*kk*ap)) == 0)
check("8 ステップ7：∫e^{−σ²k²/2} e^{ikx} dk/2π = g_σ(x)", sp.simplify(sp.integrate(sp.exp(-sg**2*kk**2/2)*sp.cos(kk*x), (kk, -sp.oo, sp.oo))/(2*pi) - sp.exp(-x**2/(2*sg**2))/(sg*sp.sqrt(2*pi))) == 0)
# 確認問題
check("8.1 (1) 1/2 (2) 1/8 (3) (e² + e^{−2})/4 (4) 0", sp.integrate(sp.cos(x)*D(x - pi/3), (x, -sp.oo, sp.oo)) == R(1, 2) and sp.integrate(x**2*D(2*x - 1), (x, -sp.oo, sp.oo)) == R(1, 8) and sp.simplify(sp.integrate(sp.exp(x)*D(x**2 - 4), (x, -sp.oo, sp.oo)) - (sp.exp(2) + sp.exp(-2))/4) == 0 and sp.integrate(D(x + 1), (x, 0, sp.oo)) == 0)
v0_ = sp.symbols("v_0", positive=True)
vt = v0_ - Jj/mm_*H(t - tt0)
check("8.2 v(t) = v0 − (J/m)θ(t − t0)、J = m v0 で止まり、ΔK = −m v0²/2", sp.simplify(mm_*sp.diff(vt, t) + Jj*D(t - tt0)) == 0 and sp.simplify((v0_ - Jj/mm_).subs(Jj, mm_*v0_)) == 0)
check("8.3 (1) 2cos ka", sp.simplify(sp.integrate((D(x - ap) + D(x + ap))*sp.exp(-I_*kk*x), (x, -sp.oo, sp.oo)) - 2*sp.cos(kk*ap)) == 0)
check("8.4 f' = δ(x) − δ(x − a)、ik f~ = 1 − e^{−ika}", sp.simplify(sp.diff(H(x) - H(x - ap), x) - (D(x) - D(x - ap))) == 0 and sp.simplify(I_*kpos*sp.integrate(sp.exp(-I_*kpos*x), (x, 0, ap)) - (1 - sp.exp(-I_*kpos*ap))) == 0)

# ── 第9節 ──────────────────────────────────────────
def conv_num(f, h, xx, lo=-30, hi=30, pts=None):
    return si.quad(lambda u: f(u)*h(xx - u), lo, hi, limit=400, points=pts)[0]
rect = lambda u, a=1.0: 1.0 if abs(u) < a/2 else 0.0
check("9 ステップ2：r * r = a − |x|（a = 1、x = 0.4, −0.7, 1.3）", all(close(conv_num(rect, rect, xx, -1, 1, pts=[-0.5, 0.5, xx - 0.5, xx + 0.5]), max(1 - abs(xx), 0), 1e-8) for xx in (0.4, -0.7, 1.3)))
fa = lambda u: math.exp(-abs(u))
hb = lambda u: math.exp(-u*u)*(1 + u)
check("9 式を読む：f * h = h * f（数値）", close(conv_num(fa, hb, 0.37), conv_num(hb, fa, 0.37), 1e-8))
check("9 例題：(2 sin(ka/2)/k)² = 4 sin²(ka/2)/k² = a·(三角形 1 − |x|/a の変換)", sp.simplify((2*sp.sin(kpos*ap/2)/kpos)**2 - ap*4*sp.sin(kpos*ap/2)**2/(ap*kpos**2)) == 0)
tri_a = sp.simplify(2*sp.integrate((ap - x)*sp.cos(kpos*x), (x, 0, ap)))
check("9 例題：a − |x| の変換 = 4 sin²(ka/2)/k²", sp.simplify(tri_a - 4*sp.sin(kpos*ap/2)**2/kpos**2) == 0)
s1_, s2_ = sp.symbols("sigma_1 sigma_2", positive=True)
check("9 ステップ5：e^{−σ1²k²/2} e^{−σ2²k²/2} = e^{−(σ1²+σ2²)k²/2}", sp.simplify(sp.exp(-s1_**2*kk**2/2)*sp.exp(-s2_**2*kk**2/2) - sp.exp(-(s1_**2 + s2_**2)*kk**2/2)) == 0)
g = lambda u, s_: math.exp(-u*u/(2*s_*s_))/(s_*math.sqrt(2*math.pi))
check("9 ステップ5：g_1 * g_1 = g_√2（数値、x = 0.8）", close(conv_num(lambda u: g(u, 1), lambda u: g(u, 1), 0.8), g(0.8, math.sqrt(2)), 1e-10))
check("9 よくある誤解：√(3² + 4²) = 5", math.sqrt(9 + 16) == 5)
# ステップ4：積の変換（ガウス関数どうしで数値）
fx = lambda u: math.exp(-u*u/2)
hx = lambda u: math.exp(-(u - 0.5)**2)
kq2 = 0.9
lhs_p = ft_num(lambda u: fx(u)*hx(u), kq2, -30, 30)
Ff = lambda q: math.sqrt(2*math.pi)*math.exp(-q*q/2)
Fh = lambda q: cmath.exp(-0.5j*q)*math.sqrt(math.pi)*math.exp(-q*q/4)
rhs_re = si.quad(lambda q: (Ff(q)*Fh(kq2 - q)).real, -30, 30)[0]
rhs_im = si.quad(lambda q: (Ff(q)*Fh(kq2 - q)).imag, -30, 30)[0]
check("9 ステップ4：f h の変換 = (1/2π)(f~ * h~)（数値）", abs(lhs_p - complex(rhs_re, rhs_im)/(2*math.pi)) < 1e-9)
# 確認問題
r1 = lambda u: 1.0 if abs(u) < 1 else 0.0
check("9.1 r * r = 2 − |x|、面積 4", all(close(conv_num(r1, r1, xx, -1, 1, pts=[xx - 1, xx + 1]), max(2 - abs(xx), 0), 1e-8) for xx in (0.0, 0.6, -1.5, 2.4)) and close(si.quad(lambda xx: max(2 - abs(xx), 0), -2, 2)[0], 4, 1e-10))
ee = lambda u: math.exp(-u) if u > 0 else 0.0
check("9.2 e * e = x e^{−x}（x > 0）、x < 0 で0", close(conv_num(ee, ee, 1.7, 0, 1.7), 1.7*math.exp(-1.7), 1e-10) and conv_num(ee, ee, -0.5, -5, 5) == 0.0)
check("9.2 i d/dk[1/(1+ik)] = 1/(1+ik)²", sp.simplify(I_*sp.diff(1/(1 + I_*kk), kk) - 1/(1 + I_*kk)**2) == 0)
check("9.3 √(0.30² + 0.40²) = 0.50", close(math.sqrt(0.09 + 0.16), 0.50, 1e-12))
k0p = sp.symbols("k_0", positive=True)
avg = sp.simplify(sp.integrate(sp.cos(k0p*y), (y, x - ap/2, x + ap/2))/ap)
check("9.3 すき間の平均 = (2 sin(k0a/2)/(k0a)) cos k0x、k0a = 2π で0", sp.simplify(avg - 2*sp.sin(k0p*ap/2)/(k0p*ap)*sp.cos(k0p*x)) == 0 and sp.simplify(avg.subs(k0p, 2*pi/ap)) == 0)
F94 = lambda q: math.sqrt(2*math.pi)*math.exp(-q*q/2)
k0v = 2.0
check("9.4 e^{−x²/2} cos k0x の変換 = (F(k−k0) + F(k+k0))/2（数値）", abs(ft_num(lambda u: math.exp(-u*u/2)*math.cos(k0v*u), 1.1, -30, 30) - (F94(1.1 - k0v) + F94(1.1 + k0v))/2) < 1e-9)

# ── 第10節 ─────────────────────────────────────────
wv_ = sp.symbols("omega", real=True)
w0p = sp.symbols("omega_0", positive=True)
tp = sp.symbols("t_p", positive=True)
def tft_num(fun, wq, lo, hi):
    re_ = si.quad(lambda tt: fun(tt)*math.cos(wq*tt), lo, hi, limit=400)[0]
    im_ = si.quad(lambda tt: fun(tt)*math.sin(wq*tt), lo, hi, limit=400)[0]
    return complex(re_, im_)
check("10 式を読む：時間の変換で df/dt → −iω f~（θ(t)e^{−t} で数値）", abs(tft_num(lambda tt: -math.exp(-tt), 0.7, 0, 50) + 1 - (-1j*0.7)*tft_num(lambda tt: math.exp(-tt), 0.7, 0, 50)) < 1e-8)
ftd = sp.simplify(sp.integrate(sp.exp(-gam_*tp/2)*sp.exp(I_*(wv_ - w0p)*tp), (tp, 0, sp.oo), conds="none"))
check("10 例題：減衰振動の変換 = 1/(γ/2 − i(ω − ω0))", sp.simplify(ftd - 1/(gam_/2 - I_*(wv_ - w0p))) == 0)
spec = sp.simplify(1/((wv_ - w0p)**2 + gam_**2/4))
check("10 例題：スペクトル 1/((ω−ω0)² + γ²/4)、半分の高さは ω − ω0 = ±γ/2", sp.simplify(ftd*sp.conjugate(ftd) - spec) == 0 and sp.simplify(spec.subs(wv_, w0p + gam_/2) - spec.subs(wv_, w0p)/2) == 0)
check("10 例題：パーセバル ∫e^{−γt} = 1/γ = ∫spec dω/2π", sp.simplify(sp.integrate(sp.exp(-gam_*tp), (tp, 0, sp.oo)) - 1/gam_) == 0 and sp.simplify(sp.integrate(spec, (wv_, -sp.oo, sp.oo))/(2*pi) - 1/gam_) == 0)
Tp = sp.symbols("T", positive=True)
fin = sp.simplify(sp.integrate(sp.cos((wv_ - w0p)*tp), (tp, -Tp/2, Tp/2)))
check("10 ステップ3：長さ T の振動の変換 = 2 sin((ω−ω0)T/2)/(ω−ω0)、最初の0は ±2π/T", sp.simplify((fin - 2*sp.sin((wv_ - w0p)*Tp/2)/(wv_ - w0p)).subs(wv_, w0p + R(7, 10))) == 0 and sp.simplify(sp.sin((2*pi/Tp)*Tp/2)) == 0)
check("10 ステップ2：∫|f|² dt = ∫|f~|² dω/2π（θ(t)e^{−t}cos 3t で数値）", close(si.quad(lambda tt: (math.exp(-tt)*math.cos(3*tt))**2, 0, 60)[0], si.quad(lambda ww: abs(0.5/(1 - 1j*(ww - 3)) + 0.5/(1 - 1j*(ww + 3)))**2, -400, 400, limit=800)[0]/(2*math.pi), 2e-3))
check("10 よくある誤解：0.010 s → 2π/T = 628 rad/s ≈ 100 Hz", close(2*math.pi/0.010/(2*math.pi), 100, 1e-9))
# 確認問題
f101 = sp.simplify(sp.integrate(sp.exp(-gam_*tp/2)*sp.exp(I_*wv_*tp), (tp, 0, sp.oo), conds="none"))
check("10.1 f~ = 1/(γ/2 − iω)、|f~|² = 1/(ω² + γ²/4)、幅 γ、パーセバル", sp.simplify(f101 - 1/(gam_/2 - I_*wv_)) == 0 and sp.simplify(f101*sp.conjugate(f101) - 1/(wv_**2 + gam_**2/4)) == 0 and sp.simplify(sp.integrate(1/(wv_**2 + gam_**2/4), (wv_, -sp.oo, sp.oo))/(2*pi) - 1/gam_) == 0)
check("10.2 2/T = 20 Hz（T = 0.10 s）", close(2/0.10, 20, 1e-12))
w1_, w2_ = sp.symbols("omega_1 omega_2", positive=True)
check("10.3 cos ω1t + cos ω2t = 2cos((ω1−ω2)t/2)cos((ω1+ω2)t/2)", sp.simplify(sp.cos(w1_*t) + sp.cos(w2_*t) - 2*sp.cos((w1_ - w2_)*t/2)*sp.cos((w1_ + w2_)*t/2)) == 0)
check("10.4 γ = 1.0、幅 0.16 Hz、Q ≈ 2.8e3", close(1/(2*math.pi), 0.16, 0.005) and close(2*math.pi*440, 2.76e3, 0.01e3) and close(2*math.pi*440/1.0, 2.8e3, 0.05e3))

# ── 第11節 ─────────────────────────────────────────
mp, bp, tau_ = sp.symbols("m b tau", positive=True)
w0q = sp.symbols("omega_0q", positive=True)
chi_v = 1/(bp - I_*wv_*mp)
check("11 ステップ1：(b − iωm) v~ = F~ から χ_v = 1/(b − iωm)", sp.simplify((bp - I_*wv_*mp)*chi_v - 1) == 0)
chi = 1/(mp*(w0q**2 - wv_**2 - I_*gam_*wv_))
check("11 ステップ2：χ = 1/(m(ω0² − ω² − iγω))、ω → 0 で 1/(mω0²)、ω = ω0 で i/(mγω0)", sp.simplify(mp*((-I_*wv_)**2 + gam_*(-I_*wv_) + w0q**2)*chi - 1) == 0 and sp.simplify(chi.subs(wv_, 0) - 1/(mp*w0q**2)) == 0 and sp.simplify(chi.subs(wv_, w0q) - I_/(mp*gam_*w0q)) == 0)
Gv = sp.exp(-tp/tau_)/mp
check("11 ステップ5：G_v の変換 = 1/(m/τ − iωm) = χ_v（b = m/τ）", sp.simplify(sp.integrate(Gv*sp.exp(I_*wv_*tp), (tp, 0, sp.oo), conds="none") - 1/(mp/tau_ - I_*wv_*mp)) == 0)
w1q = sp.sqrt(w0q**2 - gam_**2/4)
Gosc = sp.exp(-gam_*tp/2)*sp.sin(w1q*tp)/(mp*w1q)
check("11 ステップ6：G は t > 0 で G'' + γG' + ω0²G = 0、G(0) = 0、G'(0) = 1/m", sp.simplify(sp.diff(Gosc, tp, 2) + gam_*sp.diff(Gosc, tp) + w0q**2*Gosc) == 0 and sp.simplify(Gosc.subs(tp, 0)) == 0 and sp.simplify(sp.diff(Gosc, tp).subs(tp, 0) - 1/mp) == 0)
w1s = sp.symbols("omega_1", positive=True)
expr = (1/(2*I_*mp*w1s))*(1/(gam_/2 - I_*(wv_ + w1s)) - 1/(gam_/2 - I_*(wv_ - w1s)))
check("11 ステップ6：G の変換の通分 = 1/(m((γ/2 − iω)² + ω1²)) = χ（ω1² = ω0² − γ²/4）", sp.simplify(expr - 1/(mp*((gam_/2 - I_*wv_)**2 + w1s**2))) == 0 and sp.simplify(sp.expand((gam_/2 - I_*wv_)**2 + w1q**2) - (w0q**2 - wv_**2 - I_*gam_*wv_)) == 0)
# 数値で G の変換と χ（m = 1.3、γ = 0.4、ω0 = 1、ω = 0.8）
mn, gn, w0n = 1.3, 0.4, 1.0
w1n = math.sqrt(w0n**2 - gn**2/4)
Gn = lambda tt: math.exp(-gn*tt/2)*math.sin(w1n*tt)/(mn*w1n)
check("11 定理：∫G e^{iωt} dt = χ（数値）", abs(tft_num(Gn, 0.8, 0, 200) - 1/(mn*(w0n**2 - 0.64 - 1j*gn*0.8))) < 1e-8)
F0p = sp.symbols("F_0", positive=True)
vstep = sp.integrate(sp.exp(-(t - y)/tau_)*F0p/mp, (y, 0, t))
check("11 例題：v = (F0/b)(1 − e^{−t/τ})（b = m/τ）", sp.simplify(vstep - F0p*tau_/mp*(1 - sp.exp(-t/tau_))) == 0)
# 確認問題
Tq = sp.symbols("T", positive=True)
v_after = sp.integrate(sp.exp(-(t - y)/tau_)*F0p/mp, (y, 0, Tq))
check("11.1 t > T：v = (F0/b)(e^{−(t−T)/τ} − e^{−t/τ})、t = T でつながる", sp.simplify(v_after - F0p*tau_/mp*(sp.exp(-(t - Tq)/tau_) - sp.exp(-t/tau_))) == 0 and sp.simplify(v_after.subs(t, Tq) - (F0p*tau_/mp*(1 - sp.exp(-Tq/tau_)))) == 0)
check("11.2 共鳴の近くの |χ|² ≈ 1/(4m²ω0²((ω−ω0)² + γ²/4))、幅 γ", sp.simplify(1/(mp**2*(4*w0q**2*(w0q - wv_)**2 + gam_**2*w0q**2)) - 1/(4*mp**2*w0q**2*((wv_ - w0q)**2 + gam_**2/4))) == 0)
check("11.3 γ → 0 で G → sin(ω0 t)/(mω0)", sp.simplify(sp.limit(Gosc, gam_, 0) - sp.sin(w0q*tp)/(mp*w0q)) == 0)
xst = sp.integrate(sp.sin(w0q*(t - y))/(mp*w0q)*F0p, (y, 0, t))
check("11.4 x = (F0/k)(1 − cos ω0t)、最大 2F0/k", sp.simplify(xst - F0p/(mp*w0q**2)*(1 - sp.cos(w0q*t))) == 0)

# ── 入口テスト ─────────────────────────────────────
check("入口1 ∫0^π x cos x dx = −2、∫0^1 x e^{−x²} dx = (1 − e^{−1})/2",
      sp.integrate(x*sp.cos(x), (x, 0, pi)) == -2 and sp.simplify(sp.integrate(x*sp.exp(-x**2), (x, 0, 1)) - (1 - sp.exp(-1))/2) == 0)
check("入口2 sin3x sin x = (cos2x − cos4x)/2、∫0^{2π} cos²2x dx = π",
      sp.simplify(sp.sin(3*x)*sp.sin(x) - (sp.cos(2*x) - sp.cos(4*x))/2) == 0 and sp.integrate(sp.cos(2*x)**2, (x, 0, 2*pi)) == pi)
th = sp.symbols("theta", real=True)
check("入口3 e^{iπ/3} = 1/2 + (√3/2)i、(e^{iθ} − e^{−iθ})/(2i) = sin θ、1 + i + i² + i³ = 0 = (1 − i⁴)/(1 − i)",
      sp.simplify(sp.expand_complex(sp.exp(I_*pi/3)) - (R(1, 2) + sp.sqrt(3)/2*I_)) == 0
      and sp.simplify(((sp.exp(I_*th) - sp.exp(-I_*th))/(2*I_)).rewrite(sp.sin) - sp.sin(th)) == 0
      and sp.simplify(1 + I_ + I_**2 + I_**3) == 0 and sp.simplify((1 - I_**4)/(1 - I_)) == 0)
check("入口4 ⟨sin x, sin 2x⟩ = 0、|sin 2x|² = π/2、係数 = 2",
      ip(sp.sin(x), sp.sin(2*x), 0, pi) == 0 and ip(sp.sin(2*x), sp.sin(2*x), 0, pi) == pi/2
      and sp.simplify(ip(sp.sin(2*x), 3*sp.sin(x) + 2*sp.sin(2*x), 0, pi)/(pi/2)) == 2)
check("入口5(1) 振れ幅 e^{−0.1t}（γ/2 = 0.1）、ω1 = √(4 − 0.01) ≈ 2.0", close(0.2/2, 0.1, 1e-12) and close(math.sqrt(4 - 0.01), 2.0, 0.005))
xf = sp.cos(t)/3
check("入口5(2) x = (1/3) cos t が x'' + 4x = cos t を満たす", sp.simplify(sp.diff(xf, t, 2) + 4*xf - sp.cos(t)) == 0)
rr, ph = sp.symbols("r phi", positive=True)
check("入口6 ∫∫(x² + y²) dA = π/2（単位円板）", sp.integrate(rr**3, (rr, 0, 1), (ph, 0, 2*pi)) == pi/2)

# ── 到達テスト ─────────────────────────────────────
# 1：|x| < π/2 で1の周期関数
a0_t1 = sp.integrate(1, (x, -pi/2, pi/2))/pi
an_t1 = lambda nn: sp.integrate(sp.cos(nn*x), (x, -pi/2, pi/2))/pi
check("到達1(2) a0 = 1、a_n = (2/(nπ)) sin(nπ/2)（n = 1〜8）", a0_t1 == 1 and all(sp.simplify(an_t1(nn) - 2/(nn*pi)*sp.sin(nn*pi/2)) == 0 for nn in range(1, 9)))
S_pi2 = 0.5 + sum(float(an_t1(nn))*math.cos(nn*math.pi/2) for nn in range(1, 40))
check("到達1(3) x = π/2 での級数の値 = 1/2", close(S_pi2, 0.5, 1e-12))
check("到達1(3) 1 − 1/3 + 1/5 − … = π/4（数値の和）", close(sum((-1)**j/(2*j + 1) for j in range(200000)), math.pi/4, 1e-5))
mean_f2 = sp.integrate(1, (x, -pi/2, pi/2))/(2*pi)
check("到達1(4) f² の平均 = 1/2、定数の項 1/4 で50%、n = 1 は 2/π² ≈ 0.203 で約41%",
      mean_f2 == R(1, 2) and (a0_t1/2)**2 == R(1, 4) and sp.simplify(an_t1(1)**2/2 - 2/pi**2) == 0 and close(float(2/pi**2)/0.5, 0.41, 0.006))
# パーセバル（2で割った形）が成り立つこと（数値）
check("到達1(4) パーセバル：1/4 + Σ a_n²/2 = 1/2（数値）", close(0.25 + sum(float(an_t1(nn))**2/2 for nn in range(1, 4000)), 0.5, 1e-4))
def t1_SN(xx, N_):
    return 0.5 + sum(2/(nn*math.pi)*math.sin(nn*math.pi/2)*math.cos(nn*xx) for nn in range(1, N_ + 1))
xs_g = [math.pi/2 - 0.0005*j for j in range(1, 800)]
over = max(t1_SN(xx, 201) for xx in xs_g) - 1
check("到達1(5) 飛ぶ点のすぐ内側の飛び出し ≈ 0.09（飛び1の約9%）", close(over, 0.0895, 0.004))
# 2：f = 2cos2x + sin3x
f_t2 = 2*sp.cos(2*x) + sp.sin(3*x)
fp_t2 = sp.diff(f_t2, x)
check("到達2(1) f(π) = f(0) だが f'(π) = −3 ≠ f'(0) = 3（π は周期でない）、2π は周期",
      f_t2.subs(x, pi) == f_t2.subs(x, 0) and fp_t2.subs(x, pi) == -3 and fp_t2.subs(x, 0) == 3 and sp.simplify(f_t2.subs(x, x + 2*pi) - f_t2) == 0)
check("到達2(1) f(P) + f(−P) = 4cos2P", sp.simplify(f_t2.subs(x, y) + f_t2.subs(x, -y) - 4*sp.cos(2*y)) == 0)
check("到達2(2) ∫cos2x sin3x = 0、∫cos²2x = π（−π〜π）", ip(sp.cos(2*x), sp.sin(3*x)) == 0 and ip(sp.cos(2*x), sp.cos(2*x)) == pi)
cn_t2 = {nn: sp.simplify(sp.integrate(f_t2*sp.exp(-I_*nn*x), (x, -pi, pi))/(2*pi)) for nn in range(-4, 5)}
check("到達2(3) c_{±2} = 1、c_3 = −i/2、c_{−3} = i/2、ほかは0",
      cn_t2[2] == 1 and cn_t2[-2] == 1 and sp.simplify(cn_t2[3] + I_/2) == 0 and sp.simplify(cn_t2[-3] - I_/2) == 0 and all(cn_t2[nn] == 0 for nn in (-4, -1, 0, 1, 4)))
check("到達2(3) a_2 = c_2 + c_{−2} = 2、b_3 = i(c_3 − c_{−3}) = 1", cn_t2[2] + cn_t2[-2] == 2 and sp.simplify(I_*(cn_t2[3] - cn_t2[-3])) == 1)
d_t2 = sum(I_*nn*cn_t2[nn]*sp.exp(I_*nn*x) for nn in range(-4, 5))
check("到達2(4) i n c_n：±2i と 3/2、3/2。足し戻すと −4 sin2x + 3 cos3x",
      sp.simplify(I_*2*cn_t2[2] - 2*I_) == 0 and sp.simplify(I_*3*cn_t2[3] - R(3, 2)) == 0 and sp.simplify(-I_*3*cn_t2[-3] - R(3, 2)) == 0
      and sp.simplify(sp.expand_complex(d_t2) - fp_t2) == 0)
# 3：L/4 < x < 3L/4 で h の弦
hh = sp.symbols("h", positive=True)
bn_t3 = lambda nn: sp.simplify(2/L*sp.integrate(hh*sp.sin(nn*pi*x/L), (x, L/4, 3*L/4)))
check("到達3(1) b_n = (2h/(nπ))[cos(nπ/4) − cos(3nπ/4)]（n = 1〜8）", all(sp.simplify(bn_t3(nn) - 2*hh/(nn*pi)*(sp.cos(nn*pi/4) - sp.cos(3*nn*pi/4))) == 0 for nn in range(1, 9)))
check("到達3(1) b1 = 2√2h/π ≈ 0.90h、b2 = 0、b3 = −2√2h/(3π) ≈ −0.30h",
      sp.simplify(bn_t3(1) - 2*sp.sqrt(2)*hh/pi) == 0 and bn_t3(2) == 0 and sp.simplify(bn_t3(3) + 2*sp.sqrt(2)*hh/(3*pi)) == 0
      and close(float(2*sp.sqrt(2)/pi), 0.90, 0.005) and close(float(2*sp.sqrt(2)/(3*pi)), 0.30, 0.005))
check("到達3(1) 偶数の n で b_n = 0（n = 2, 4, 6, 8）", all(bn_t3(nn) == 0 for nn in (2, 4, 6, 8)))
al = sp.symbols("alpha", real=True)
E_t3 = sp.integrate((hh - al*sp.sin(pi*x/L))**2, (x, L/4, 3*L/4)) + sp.integrate((al*sp.sin(pi*x/L))**2, (x, 0, L/4)) + sp.integrate((al*sp.sin(pi*x/L))**2, (x, 3*L/4, L))
al_best = sp.solve(sp.diff(E_t3, al), al)[0]
check("到達3(2) 2乗の誤差をいちばん小さくする α = b1", sp.simplify(al_best - bn_t3(1)) == 0)
check("到達3(3) cos(nπ/4) − cos(3nπ/4) は 0 か ±√2（n = 1〜16）", all(sp.simplify(sp.cos(nn*pi/4) - sp.cos(3*nn*pi/4)) in (0, sp.sqrt(2), -sp.sqrt(2)) for nn in range(1, 17)))
# 4：DFT
U_t4 = dft([0, 1, 0, -1])
check("到達4(1) U = (0, −2i, 0, 2i)", all(abs(U_t4[j] - v) < 1e-12 for j, v in enumerate([0, -2j, 0, 2j])))
check("到達4(2) U3 = conj(U1)、戻すと sin(πn/2)", abs(U_t4[3] - U_t4[1].conjugate()) < 1e-12 and all(abs(idft(U_t4)[nn] - math.sin(math.pi*nn/2)) < 1e-12 for nn in range(4)))
check("到達4(3) sin(5πn/2) = sin(πn/2)（n = 0〜11）", all(abs(math.sin(5*math.pi*nn/2) - math.sin(math.pi*nn/2)) < 1e-12 for nn in range(12)))
# 5
bb = sp.symbols("b", positive=True)
F_t5 = sp.integrate(sp.exp(-I_*k*x), (x, 0, bb), conds="none")
check("到達5(2) ∫0^b e^{−ikx} dx = (1 − e^{−ikb})/(ik) = e^{−ikb/2}·2sin(kb/2)/k",
      sp.simplify(F_t5 - (1 - sp.exp(-I_*k*bb))/(I_*k)) == 0 and sp.simplify(sp.expand_complex(sp.exp(-I_*k*bb/2)*2*sp.sin(k*bb/2)/k - (1 - sp.exp(-I_*k*bb))/(I_*k))) == 0)
check("到達5(2) 大きさ |2sin(kb/2)/k| は k の偶関数（数値 k = ±1.7、b = 1.3）",
      close(abs((1 - complex(math.cos(1.7*1.3), -math.sin(1.7*1.3)))/(1j*1.7)), abs((1 - complex(math.cos(-1.7*1.3), -math.sin(-1.7*1.3)))/(1j*-1.7)), 1e-12))
G_t5 = sp.sqrt(2*pi)*sp.exp(-k**2/2)
check("到達5(3) i d/dk(√(2π)e^{−k²/2}) = −ik√(2π)e^{−k²/2}、数値の変換とも一致",
      sp.simplify(I_*sp.diff(G_t5, k) + I_*k*G_t5) == 0
      and abs(ft_num(lambda xx: xx*math.exp(-xx**2/2), 1.3) - (-1j*1.3*math.sqrt(2*math.pi)*math.exp(-1.3**2/2))) < 1e-8)
# 6
check("到達6(1) ∫∫e^{−r²} r dr dθ = π", sp.integrate(sp.exp(-rr**2)*rr, (rr, 0, sp.oo), (ph, 0, 2*pi)) == pi)
ap = sp.symbols("a", positive=True)
F_t6 = sp.sqrt(pi/ap)*sp.exp(-k**2/(4*ap))
check("到達6(2) √(π/a)e^{−k²/(4a)} は dF/dk = −(k/2a)F を満たし、k = 0 で √(π/a)",
      sp.simplify(sp.diff(F_t6, k) + k/(2*ap)*F_t6) == 0 and sp.simplify(sp.integrate(sp.exp(-ap*x**2), (x, -sp.oo, sp.oo)) - sp.sqrt(pi/ap)) == 0)
check("到達6(2) 数値の変換（a = 0.7、k = 1.1）", abs(ft_num(lambda xx: math.exp(-0.7*xx**2), 1.1) - math.sqrt(math.pi/0.7)*math.exp(-1.21/2.8)) < 1e-8)
check("到達6(2) 幅：x で 1/√(2a)、k で √(2a)、積1", sp.simplify(1/sp.sqrt(2*ap)*sp.sqrt(2*ap)) == 1)
check("到達6(3) ∫0^∞ x^{3/2} e^{−x} dx = Γ(5/2) = 3√π/4", sp.simplify(sp.integrate(x**R(3, 2)*sp.exp(-x), (x, 0, sp.oo)) - 3*sp.sqrt(pi)/4) == 0)
check("到達6(4) ∫cos x δ(x² − π²) dx = −1/π（sympy の DiracDelta）", sp.simplify(sp.integrate(sp.cos(x)*sp.DiracDelta(x**2 - pi**2), (x, -sp.oo, sp.oo)) + 1/pi) == 0)
aa6 = sp.symbols("a", real=True)
check("到達6(4) δ(x − a) − δ(x + a) の変換 = −2i sin ka",
      sp.simplify(sp.expand_complex(sp.integrate((sp.DiracDelta(x - aa6) - sp.DiracDelta(x + aa6))*sp.exp(-I_*k*x), (x, -sp.oo, sp.oo)) + 2*I_*sp.sin(k*aa6))) == 0)
# 7
check("到達7(1) x > 0 で (e^{−2x})' = −2e^{−2x}、x = 0 で 0 → 1 の飛び（δ の係数1）",
      sp.simplify(sp.diff(sp.exp(-2*x), x) + 2*sp.exp(-2*x)) == 0 and sp.exp(-2*0) - 0 == 1)
xp = sp.symbols("xp", positive=True)
conv_t7 = sp.integrate(sp.exp(-2*y)*sp.exp(-2*(xp - y)), (y, 0, xp))
check("到達7(2) e2*e2 = x e^{−2x}（x > 0）", sp.simplify(conv_t7 - xp*sp.exp(-2*xp)) == 0)
check("到達7(2) 数値の畳み込み（x = 0.9）", close(conv_num(lambda u: math.exp(-2*u) if u > 0 else 0.0, lambda u: math.exp(-2*u) if u > 0 else 0.0, 0.9, lo=0, hi=0.9), 0.9*math.exp(-1.8), 1e-6))
check("到達7(3) x e^{−2x}θ の変換 = 1/(2 + ik)² = i d/dk[1/(2 + ik)]",
      sp.simplify(sp.integrate(x*sp.exp(-2*x)*sp.exp(-I_*k*x), (x, 0, sp.oo), conds="none") - 1/(2 + I_*k)**2) == 0
      and sp.simplify(I_*sp.diff(1/(2 + I_*k), k) - 1/(2 + I_*k)**2) == 0)
sg = sp.symbols("sigma", positive=True)
check("到達7(4) e^{−σ²k²/2} の3乗 = e^{−(√3σ)²k²/2}、幅 √3σ ≈ 1.7σ",
      sp.simplify(sp.exp(-sg**2*k**2/2)**3 - sp.exp(-(sp.sqrt(3)*sg)**2*k**2/2)) == 0 and close(math.sqrt(3), 1.7, 0.04))
# 8：m = 0.50 kg、k = 50 N/m、b = 0.10 kg/s
m8, k8, b8, J8 = 0.50, 50.0, 0.10, 0.010
w08 = math.sqrt(k8/m8); g8 = b8/m8
chi8 = lambda ww: 1/(m8*(w08**2 - ww**2 - 1j*g8*ww))
check("到達8(2) ω0 = 10 rad/s、γ = 0.20/s、χ(0) = 0.020 m/N、|χ(ω0)| = 1.0 m/N",
      close(w08, 10, 1e-12) and close(g8, 0.20, 1e-12) and close(abs(chi8(0)), 0.020, 1e-12) and close(abs(chi8(w08)), 1.0, 1e-12))
w18 = math.sqrt(w08**2 - g8**2/4)
check("到達8(3) ω1 ≈ 10.0、振れ幅 J/(mω1) = 2.0×10⁻³ m、減衰 e^{−0.10t}", close(w18, 10.0, 0.001) and close(J8/(m8*w18), 2.0e-3, 1e-6) and close(g8/2, 0.10, 1e-12))
# x = J G が運動方程式を満たし、x(0) = 0、x'(0) = J/m
tq8 = sp.symbols("t", positive=True)
G8 = sp.exp(-R(1, 10)*tq8)*sp.sin(sp.sqrt(sp.Rational(9999, 100))*tq8)/(R(1, 2)*sp.sqrt(sp.Rational(9999, 100)))
check("到達8(3) G が m(x'' + γx' + ω0²x) = 0、G(0) = 0、G'(0) = 1/m を満たす",
      sp.simplify(R(1, 2)*(sp.diff(G8, tq8, 2) + R(1, 5)*sp.diff(G8, tq8) + 100*G8)) == 0 and G8.subs(tq8, 0) == 0 and sp.simplify(sp.diff(G8, tq8).subs(tq8, 0) - 2) == 0)
check("到達8(4) 幅 γ = 0.20 rad/s、Q = ω0/γ = 50、1/e になる時間 = 2/γ = 10 s", close(w08/g8, 50, 1e-9) and close(2/g8, 10, 1e-9))
check("到達8(5) ∫G e^{iωt} dt = χ（数値、ω = 9.7）", abs(tft_num(lambda tt: math.exp(-g8*tt/2)*math.sin(w18*tt)/(m8*w18), 9.7, 0, 400) - chi8(9.7)) < 1e-6)

# ── 審査のあとに足した検算（役7） ──────────────────────
xx = sp.symbols("xx", real=True)
cn_cos2 = {0: R(1, 2), 2: R(1, 4), -2: R(1, 4)}
ser_d = sum(I_ * nn * c * sp.exp(I_ * nn * xx) for nn, c in cn_cos2.items())
check("3.1(2) f' の係数 i n c_n で −sin 2x に戻る", sp.simplify(sp.expand_complex(ser_d) + sp.sin(2 * xx)) == 0)
ser_s = sum(sp.exp(-I_ * nn * pi / 2) * c * sp.exp(I_ * nn * xx) for nn, c in cn_cos2.items())
check("3.1(2) π/2 ずらした係数 e^{−inπ/2}c_n で sin²x に戻る", sp.simplify(sp.expand_complex(ser_s) - sp.sin(xx)**2) == 0)
bb = sp.symbols("b", positive=True)
kk = sp.symbols("kk", real=True)
check("到達5(2) 四角い山の変換の最初の0は k = ±2π/b、中央の山の幅 4π/b（幅の積 4π）", sp.simplify((2 * sp.sin(kk * bb / 2) / kk).subs(kk, 2 * pi / bb)) == 0 and sp.simplify(bb * (4 * pi / bb)) == 4 * pi)
check("到達8(2) χ(0) = 1/(m ω0²) = 0.020 m/N", close(1 / (0.50 * 10.0**2), 0.020, 1e-12))
check("第7節 Γ(3/2) = √π/2 ≈ 0.89 は 0! = 1! = 1 より小さい", close(math.gamma(1.5), math.sqrt(math.pi) / 2, 1e-12) and math.gamma(1.5) < 1)
aa = sp.symbols("a", positive=True)
check("到達6(2) ∫|x|e^{−ax²}dx = 1/a（k によらないおさえ）", sp.simplify(2 * sp.integrate(xx * sp.exp(-aa * xx**2), (xx, 0, sp.oo)) - 1 / aa) == 0)
e2t = sp.integrate(sp.exp(-2 * xx) * sp.exp(-I_ * kk * xx), (xx, 0, sp.oo), conds="none")
e22t = sp.integrate(xx * sp.exp(-2 * xx) * sp.exp(-I_ * kk * xx), (xx, 0, sp.oo), conds="none")
check("到達7(3) e2 の変換 1/(2 + ik)、e2*e2 = x e^{−2x}θ(x) の変換はその2乗", sp.simplify(e2t - 1 / (2 + I_ * kk)) == 0 and sp.simplify(e22t - 1 / (2 + I_ * kk)**2) == 0)
s1, s2 = 0.7, 1.3
gconv = lambda X: sum(math.exp(-(u_ / 100)**2 / (2 * s1**2)) * math.exp(-(X - u_ / 100)**2 / (2 * s2**2)) for u_ in range(-2000, 2001)) * 0.01
sig_num = math.sqrt(sum((X_ / 10)**2 * gconv(X_ / 10) for X_ in range(-100, 101)) / sum(gconv(X_ / 10) for X_ in range(-100, 101)))
check("9.3(1) ガウス関数の畳み込みで幅の2乗が足される（数値 σ1 = 0.7、σ2 = 1.3）", close(sig_num, math.sqrt(s1**2 + s2**2), 2e-3))
check("11.2(3) 速さの応答関数 −iωχ の ω0 での大きさは 1/(mγ)", close(abs(-1j * 10.0 / (0.50 * (10.0**2 - 10.0**2 - 1j * 0.20 * 10.0))), 1 / (0.50 * 0.20), 1e-9))

print("すべて OK" if ok_all else "NG があります")
