#!/usr/bin/env python3
"""第40巻「量子力学Ⅲ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v40/checks/check_v40.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math
from math import exp, log, sqrt, pi

import numpy as np
import sympy as sp
from scipy.integrate import quad

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(val, ref, tol):
    return abs(val - ref) <= tol * abs(ref)


def zero(expr):
    return sp.simplify(expr) == 0


HB = 1.055e-34
H = 6.626e-34
ME = 9.11e-31
EV = 1.60e-19

# 数値の内積（格子の上）
X = np.linspace(-12, 12, 24001)
DX = X[1] - X[0]


def ip(f, g):
    return np.sum(np.conj(f) * g) * DX


def deriv(f):
    return np.gradient(f, DX)


# ── 第1節 ────────────────────────────────────────────
# ステップ2：c X + c* Y = 0 が c = 1 と c = i で成り立てば X = Y = 0
Xs, Ys = sp.symbols("X Y")
sol = sp.solve([Xs + Ys, sp.I * Xs - sp.I * Ys], [Xs, Ys], dict=True)[0]
check("1 ステップ2 c = 1、i から X = Y = 0", sol[Xs] == 0 and sol[Ys] == 0)

# ステップ3：p̂ はエルミート（ℏ = 1 の数値）
f = np.exp(-(X - 0.7)**2 / 2) * np.exp(1j * 1.3 * X)
g = np.exp(-(X + 0.4)**2 / 3) * np.exp(-0.6j * X) * (1 + 0.3 * X)
pf, pg = -1j * deriv(f), -1j * deriv(g)
check("1 ステップ3 ⟨f, p̂g⟩ = ⟨p̂f, g⟩", abs(ip(f, pg) - ip(pf, g)) < 1e-6)
check("1 式を読む d/dx は符号が逆 ⟨f, g'⟩ = −⟨f', g⟩", abs(ip(f, deriv(g)) + ip(deriv(f), g)) < 1e-6)
# 確かめ：ψ = f e^{ik0x} で ⟨ψ, ψ'⟩ = i k0
k0 = 1.7
fr = np.exp(-X**2 / 2) / pi**0.25
psi = fr * np.exp(1j * k0 * X)
check("1 式を読む ⟨ψ, ψ'⟩ = i k0（純虚数）", abs(ip(psi, deriv(psi)) - 1j * k0) < 1e-5)
# ステップ4：p̂² と x̂ もエルミート
p2g = -deriv(deriv(g))
p2f = -deriv(deriv(f))
check("1 ステップ4 ⟨f, p̂²g⟩ = ⟨p̂²f, g⟩", abs(ip(f, p2g) - ip(p2f, g)) < 1e-5)
check("1 ステップ4 ⟨f, xg⟩ = ⟨xf, g⟩", abs(ip(f, X * g) - ip(X * f, g)) < 1e-9)
# 確認問題1.1(3)：x̂p̂ + p̂x̂ はエルミート、x̂p̂ はエルミートでない
xp = lambda u: X * (-1j * deriv(u))
px = lambda u: -1j * deriv(X * u)
check("1 確認問題1.1(3) x̂p̂ + p̂x̂ はエルミート", abs(ip(f, xp(g) + px(g)) - ip(xp(f) + px(f), g)) < 1e-5)
check("1 よくある誤解 ⟨f, x̂p̂g⟩ = ⟨p̂x̂f, g⟩", abs(ip(f, xp(g)) - ip(px(f), g)) < 1e-5)
check("1 よくある誤解 x̂p̂ − p̂x̂ = iℏ（ℏ = 1）", np.max(np.abs((xp(g) - px(g) - 1j * g)[100:-100])) < 1e-5)

# 例題：リング
xs, Ls = sp.symbols("x L", positive=True)
nn, mm = 3, 1
ortho = sp.integrate(sp.exp(2 * sp.pi * sp.I * (nn - mm) * xs / Ls), (xs, 0, Ls))
check("1 例題 m ≠ n で ∫ e^{2πi(n−m)x/L} dx = 0", zero(ortho))
w = [sp.Rational(1, 4), sp.Rational(1, 2), sp.Rational(1, 4)]
check("1 例題 重み 1/4、1/2、1/4 の和が1", sum(w) == 1)
check("1 例題 ⟨p⟩ = p1", sum(n * wn for n, wn in enumerate(w)) == 1)
# 直接の積分でも ⟨p⟩ = p1（ℏ = 1、L = 1）
L1 = 1.0
phi = lambda n, x: np.exp(2j * pi * n * x / L1) / sqrt(L1)
xx = np.linspace(0, L1, 20001)
ps = (phi(0, xx) + sqrt(2) * phi(1, xx) + phi(2, xx)) / 2
dps = (2j * pi / L1) * (0 * phi(0, xx) + sqrt(2) * 1 * phi(1, xx) + 2 * phi(2, xx)) / 2
pexp = np.trapezoid(np.conj(ps) * (-1j) * dps, xx)
check("1 例題 積分でも ⟨p⟩ = p1 = 2πℏ/L", abs(pexp - 2 * pi / L1) < 1e-6)
p1 = H / 1.0e-9
check("1 例題 p1 = h/L ≈ 6.6e-25 kg·m/s", rel(p1, 6.6e-25, 0.01))
check("1 例題 p1 = 2πℏ/L と h/L が一致（2πℏ ≈ h）", rel(2 * pi * HB, H, 0.001))

# 確認問題1.2
check("1 確認問題1.2(1) √(2/L)cos(2πx/L) = (φ1 + φ−1)/√2",
      np.max(np.abs(sqrt(2 / L1) * np.cos(2 * pi * xx / L1) - (phi(1, xx) + phi(-1, xx)) / sqrt(2))) < 1e-12)
ps12 = sqrt(2 / L1) * np.cos(2 * pi * xx / L1)
dps12 = -sqrt(2 / L1) * (2 * pi / L1) * np.sin(2 * pi * xx / L1)
d2ps12 = -sqrt(2 / L1) * (2 * pi / L1)**2 * np.cos(2 * pi * xx / L1)
pm12 = np.trapezoid(ps12 * (-1j) * dps12, xx)          # ℏ = 1
p2m12 = np.trapezoid(ps12 * (-1) * d2ps12, xx)
cpm = [np.trapezoid(np.conj(phi(k, xx)) * ps12, xx) for k in (1, -1)]
check("1 確認問題1.2(2) 重み |c_±1|² = 1/2 で ⟨p⟩ = 0、⟨p²⟩ = p1²（積分でも）",
      all(abs(abs(cc)**2 - 0.5) < 1e-6 for cc in cpm) and abs(pm12) < 1e-9 and abs(p2m12 - (2 * pi / L1)**2) < 1e-6
      and abs(0.5 * (2 * pi / L1) + 0.5 * (-2 * pi / L1)) < 1e-12)
ps2 = sqrt(2 / L1) * np.cos(2 * pi * xx / L1)
dps2 = -sqrt(2 / L1) * (2 * pi / L1) * np.sin(2 * pi * xx / L1)
check("1 確認問題1.2(3) 積分で ⟨p⟩ = 0", abs(np.trapezoid(ps2 * (-1j) * dps2, xx)) < 1e-9)

# 確認問題1.3：x(L − x) の井戸
x, L, hb, m = sp.symbols("x L hbar m", positive=True)
psi3 = sp.sqrt(30 / L**5) * x * (L - x)
check("1 確認問題1.3 規格化", zero(sp.integrate(psi3**2, (x, 0, L)) - 1))
E3 = hb**2 / (2 * m) * sp.integrate(sp.diff(psi3, x)**2, (x, 0, L))
check("1 確認問題1.3(1) ⟨E⟩ = 5ℏ²/(mL²)", zero(E3 - 5 * hb**2 / (m * L**2)))
n = sp.symbols("n", positive=True, integer=True)
cn = sp.integrate(sp.sqrt(2 / L) * sp.sin(n * sp.pi * x / L) * psi3, (x, 0, L))
check("1 確認問題1.3 c_n（奇数）= 8√15/(nπ)³", zero(cn.subs(n, 3) - 8 * sp.sqrt(15) / (3 * sp.pi)**3) and zero(cn.subs(n, 2)))
s_odd = sum(1 / k**4 for k in range(1, 200001, 2))
check("1 確認問題1.3 奇数の Σ1/n⁴ = π⁴/96", rel(s_odd, pi**4 / 96, 1e-9))
Esum = sum((k**2 * pi**2 / 2) * 960 / (k * pi)**6 for k in range(1, 20001, 2))
check("1 確認問題1.3(2) Σ E_n|c_n|² = 5（ℏ²/(mL²) を単位）", rel(Esum, 5.0, 1e-9))
check("1 確認問題1.3(3) ⟨E⟩/E1 = 10/π² ≈ 1.013", rel(10 / pi**2, 1.013, 0.001))
check("1 確認問題1.3(3) |c1|² = 960/π⁶ ≈ 0.9986", rel(960 / pi**6, 0.9986, 0.0001))

# ── 第2節 ────────────────────────────────────────────
check("2 例題 |c1|² = 960/π⁶ ≈ 0.9986", rel(960 / pi**6, 0.9986, 1e-4))
check("2 例題 |c3|² = 960/(3⁶π⁶) ≈ 0.0014", rel(960 / (3**6 * pi**6), 0.0014, 0.03))
# ステップ4：φ1 を偶と奇に分ける（L = 1）
xr = np.linspace(-0.5, 0.5, 20001)
ph1 = np.exp(2j * pi * xr) / 1.0
ev = (ph1 + ph1[::-1]) / 2
od = (ph1 - ph1[::-1]) / 2
check("2 ステップ4 偶の部分 = cos/√L、奇の部分 = i sin/√L", np.max(np.abs(ev - np.cos(2 * pi * xr))) < 1e-12 and np.max(np.abs(od - 1j * np.sin(2 * pi * xr))) < 1e-12)
check("2 ステップ4 パリティ ±1 の確率 1/2 ずつ", abs(np.trapezoid(np.abs(ev)**2, xr) - 0.5) < 1e-6 and abs(np.trapezoid(np.abs(od)**2, xr) - 0.5) < 1e-6)
# ステップ5：p̂P̂ = −P̂p̂、Ĥ と P̂ は交換（ℏ = 1、2m = 1）
xs5 = np.linspace(-6, 6, 12001)
d5 = xs5[1] - xs5[0]
u = np.exp(-(xs5 - 0.8)**2) * (1 + 0.5j * xs5)
P = lambda f: f[::-1]
pp = lambda f: -1j * np.gradient(f, d5)
Hh = lambda f: -np.gradient(np.gradient(f, d5), d5)
check("2 ステップ5 p̂P̂ = −P̂p̂", np.max(np.abs(pp(P(u)) + P(pp(u)))[50:-50]) < 1e-6)
check("2 ステップ5 Ĥ P̂ = P̂ Ĥ（自由な粒子）", np.max(np.abs(Hh(P(u)) - P(Hh(u)))[50:-50]) < 1e-5)
# 確認問題2.1
th = sp.symbols("theta")
check("2 確認問題2.1 sin³θ = (3 sinθ − sin3θ)/4", zero(sp.expand_trig(sp.sin(th)**3 - (3 * sp.sin(th) - sp.sin(3 * th)) / 4)))
A21 = sp.symbols("A", positive=True)
normA = sp.integrate((A21 * sp.sin(sp.pi * x / L)**3)**2, (x, 0, L))
check("2 確認問題2.1 A = 4/√(5L)", zero(sp.solve(sp.Eq(normA, 1), A21)[0] - 4 / sp.sqrt(5 * L)))
psi21 = 4 / sp.sqrt(5 * L) * sp.sin(sp.pi * x / L)**3
c1_21 = sp.integrate(sp.sqrt(2 / L) * sp.sin(sp.pi * x / L) * psi21, (x, 0, L))
c3_21 = sp.integrate(sp.sqrt(2 / L) * sp.sin(3 * sp.pi * x / L) * psi21, (x, 0, L))
check("2 確認問題2.1 c1 = 3/√10、c3 = −1/√10", zero(c1_21 - 3 / sp.sqrt(10)) and zero(c3_21 + 1 / sp.sqrt(10)))
check("2 確認問題2.1(2) ⟨E⟩ = 1.8 E1", sp.Rational(9, 10) + sp.Rational(1, 10) * 9 == sp.Rational(9, 5))
# 確認問題2.2（L = 1）
xq = np.linspace(0, 1, 40001)
thq = 2 * pi * xq
ps22 = (np.exp(1j * thq) + np.exp(2j * thq)) / sqrt(2)
evq = (np.cos(thq) + np.cos(2 * thq)) / sqrt(2)
check("2 確認問題2.2(1) パリティ +1 の確率 1/2", abs(np.trapezoid(evq**2, xq) - 0.5) < 1e-6)
st = (np.cos(thq) + np.cos(2 * thq))
check("2 確認問題2.2(1) 直後の状態 (cosθ + cos2θ)/√L は規格化されている", abs(np.trapezoid(st**2, xq) - 1) < 1e-6)
cn22 = [np.trapezoid(np.exp(-2j * pi * k * xq) * st, xq) for k in (1, -1, 2, -2)]
check("2 確認問題2.2(2) ±p1、±2p1 の係数 1/2（確率 1/4 ずつ）", all(abs(cc - 0.5) < 1e-6 for cc in cn22))
# 確認問題2.3
xx3 = sp.symbols("x", real=True)
fpsi = sp.Function("psi")(xx3)
hbs = sp.symbols("hbar", positive=True)
pop = lambda e: -sp.I * hbs * sp.diff(e, xx3)
lhs = xx3 * pop(pop(fpsi)) - pop(pop(xx3 * fpsi))
check("2 確認問題2.3(1) [x̂, p̂²] = 2iℏp̂", zero(lhs - 2 * sp.I * hbs * pop(fpsi)))
Vs = np.cos(xs5) + 0.3 * xs5**2
Hv = lambda f: Hh(f) + Vs * f
check("2 確認問題2.3(3) 対称な V で Ĥ と P̂ は交換", np.max(np.abs(Hv(P(u)) - P(Hv(u)))[50:-50]) < 1e-5)
check("2 確認問題2.3(2) P̂x̂ = −x̂P̂", np.max(np.abs(P(xs5 * u) + xs5 * P(u))) < 1e-12)

# ── 第3節 ────────────────────────────────────────────
cs31 = [0.6, 0.6, -0.4, 0.3, sqrt(0.03)]
check("3 図3.1 係数の2乗の和 = 1", abs(sum(c * c for c in cs31) - 1) < 1e-12)
check("3 図3.2 cos35° ≈ 0.819、sin35° ≈ 0.574、cos10° ≈ 0.985",
      rel(math.cos(math.radians(35)), 0.819, 0.001) and rel(math.sin(math.radians(35)), 0.574, 0.001) and rel(math.cos(math.radians(10)), 0.985, 0.001))
# ステップ1：関数の内積 = 係数の内積（井戸、L = 1）
xw = np.linspace(0, 1, 20001)
phw = lambda n: sqrt(2) * np.sin(n * pi * xw)
dd = [0.3 + 0.1j, -0.5, 0.2j, 0.4]
cc = [0.6, 0.6j, -0.4, 0.3]
chi_f = sum(d * phw(k + 1) for k, d in enumerate(dd))
psi_f = sum(c * phw(k + 1) for k, c in enumerate(cc))
check("3 ステップ1 ∫χ*ψ dx = Σ d_n* c_n", abs(np.trapezoid(np.conj(chi_f) * psi_f, xw) - sum(np.conj(d) * c for d, c in zip(dd, cc))) < 1e-8)
# 例題
k1, k2 = np.array([1, 0]), np.array([0, 1])
psv = (k1 + 1j * k2) / sqrt(2)
chv = (k1 + k2) / sqrt(2)
ov = np.vdot(chv, psv)
check("3 例題 ⟨χ|ψ⟩ = (1 + i)/2、|⟨χ|ψ⟩|² = 1/2", abs(ov - (1 + 1j) / 2) < 1e-12 and abs(abs(ov)**2 - 0.5) < 1e-12)
check("3 例題 ⟨ψ|Ĥ|ψ⟩ = (E1 + 4E1)/2 = 5E1/2", abs(np.vdot(psv, np.diag([1, 4]) @ psv) - 2.5) < 1e-12)
ovf = np.trapezoid((phw(1) + phw(2)) / sqrt(2) * (phw(1) + 1j * phw(2)) / sqrt(2), xw)
check("3 例題 関数の積分でも (1 + i)/2", abs(ovf - (1 + 1j) / 2) < 1e-8)
# 確認問題3.1
ps31 = (k1 + (1 + 1j) * k2) / sqrt(3)
cp = (k1 + k2) / sqrt(2)
cm = (k1 - k2) / sqrt(2)
check("3 確認問題3.1(1) 規格化と ⟨χ+|χ−⟩ = 0", abs(np.vdot(ps31, ps31) - 1) < 1e-12 and abs(np.vdot(cp, cm)) < 1e-12)
check("3 確認問題3.1(2) ⟨χ+|ψ⟩ = (2 + i)/√6、⟨ψ|χ+⟩ = (2 − i)/√6",
      abs(np.vdot(cp, ps31) - (2 + 1j) / sqrt(6)) < 1e-12 and abs(np.vdot(ps31, cp) - (2 - 1j) / sqrt(6)) < 1e-12)
check("3 確認問題3.1(3) 確率 5/6、1/6", abs(abs(np.vdot(cp, ps31))**2 - 5 / 6) < 1e-12 and abs(abs(np.vdot(cm, ps31))**2 - 1 / 6) < 1e-12)
check("3 確認問題3.1(3) ⟨χ−|ψ⟩ = −i/√6", abs(np.vdot(cm, ps31) + 1j / sqrt(6)) < 1e-12)
# 確認問題3.2：コーシー-シュワルツ（乱数のベクトル）
rng = np.random.default_rng(1)
okcs = True
for _ in range(200):
    a = rng.normal(size=5) + 1j * rng.normal(size=5)
    b = rng.normal(size=5) + 1j * rng.normal(size=5)
    lam = np.vdot(a, b) / np.vdot(a, a)
    u_ = b - lam * a
    okcs &= abs(np.vdot(a, u_)) < 1e-10
    okcs &= abs(np.vdot(u_, u_) - (np.vdot(b, b) - abs(np.vdot(a, b))**2 / np.vdot(a, a))) < 1e-9
    okcs &= abs(np.vdot(a, b))**2 <= (np.vdot(a, a) * np.vdot(b, b)).real + 1e-12
check("3 確認問題3.2 直交と ⟨u|u⟩ の式、不等式", okcs)
# 確認問題3.3（L = 1）
v1 = (math.sin(pi / 4) + math.sin(pi / 2))**2
v3 = (math.sin(3 * pi / 4) + math.sin(3 * pi / 2))**2
check("3 確認問題3.3(1) x = L/4 で |ψ|² ≈ 2.91/L、3L/4 で ≈ 0.086/L", rel(v1, 2.91, 0.002) and rel(v3, 0.086, 0.01))
check("3 確認問題3.3(1) 0.707 + 1 = 1.707、0.707 − 1 = −0.293", rel(math.sin(pi / 4) + 1, 1.707, 0.001) and rel(math.sin(pi / 4) - 1, -0.293, 0.002))

# ── 第4節 ────────────────────────────────────────────
# 図4.1：2つの井戸（外の壁 ±1.5、まんなかの壁 |x| < 0.25、高さ 40、ℏ²/(2m) = 1）
from scipy.optimize import brentq
AO, BB, VB = 1.5, 0.25, 40.0
fe4 = lambda k: -k / math.tan(k * (AO - BB)) - math.sqrt(VB - k * k) * math.tanh(math.sqrt(VB - k * k) * BB)
fo4 = lambda k: -k / math.tan(k * (AO - BB)) - math.sqrt(VB - k * k) / math.tanh(math.sqrt(VB - k * k) * BB)
ke4 = brentq(fe4, 2.1, 2.22)
ko4 = brentq(fo4, 2.22, 2.3)
check("4 図4.1 偶 k = 2.200920、奇 k = 2.249056", abs(ke4 - 2.200920) < 2e-6 and abs(ko4 - 2.249056) < 2e-6)
kae, kao = math.sqrt(VB - ke4**2), math.sqrt(VB - ko4**2)
check("4 図4.1 κ = 5.929245、5.911154", abs(kae - 5.929245) < 2e-6 and abs(kao - 5.911154) < 2e-6)
Ce4 = math.sin(ke4 * (AO - BB)) / math.cosh(kae * BB)
Co4 = math.sin(ko4 * (AO - BB)) / math.sinh(kao * BB)
check("4 図4.1 C = 0.164397、0.156098", abs(Ce4 - 0.164397) < 2e-6 and abs(Co4 - 0.156098) < 2e-6)
pe4 = lambda x: math.sin(ke4 * (AO - abs(x))) if abs(x) >= BB else Ce4 * math.cosh(kae * x)
po4 = lambda x: (math.sin(ko4 * (AO + x)) if x <= -BB else (-math.sin(ko4 * (AO - x)) if x >= BB else -Co4 * math.sinh(kao * x)))
Ne4 = math.sqrt(quad(lambda x: pe4(x)**2, -AO, AO, points=[-BB, BB], limit=200)[0])
No4 = math.sqrt(quad(lambda x: po4(x)**2, -AO, AO, points=[-BB, BB], limit=200)[0])
check("4 図4.1 規格化 0.833709、0.845138", abs(1 / Ne4 - 0.833709) < 2e-6 and abs(1 / No4 - 0.845138) < 2e-6)
E04 = (ke4**2 + ko4**2) / 2
D4 = (ko4**2 - ke4**2) / 2
check("4 図4.1 E0 = 4.951、Δ = 0.1071、Δ/E0 ≈ 0.022", abs(E04 - 4.951) < 1e-3 and abs(D4 - 0.1071) < 1e-4 and abs(D4 / E04 - 0.022) < 5e-4)
# 差分法でも同じ2つのエネルギー
from scipy.linalg import eigh_tridiagonal
Nf = 6000
xf = np.linspace(-AO, AO, Nf + 2)[1:-1]
hf = xf[1] - xf[0]
wf = eigh_tridiagonal(2 / hf**2 + np.where(np.abs(xf) < BB, VB, 0.0), -np.ones(Nf - 1) / hf**2, select="i", select_range=(0, 1))[0]
check("4 図4.1 差分法でも 4.844、5.058", abs(wf[0] - ke4**2) < 2e-3 and abs(wf[1] - ko4**2) < 2e-3)
phL = lambda x: (pe4(x) / Ne4 + po4(x) / No4) / sqrt(2)
check("4 図4.1 |L⟩ は左に集まる（右の井戸の中で小さい）", abs(phL(0.875)) < 0.02 and phL(-0.875) > 1.1)
# ステップ6：2行2列の対角化
E0s, Ds = sp.symbols("E_0 Delta", positive=True)
H2 = sp.Matrix([[E0s, -Ds], [-Ds, E0s]])
check("4 ステップ6 固有値 E0 ∓ Δ", set(H2.eigenvals().keys()) == {E0s - Ds, E0s + Ds})
check("4 ステップ6 H(1,1) = (E0 − Δ)(1,1)、H(1,−1) = (E0 + Δ)(1,−1)",
      zero((H2 * sp.Matrix([1, 1]) - (E0s - Ds) * sp.Matrix([1, 1])).norm()) and zero((H2 * sp.Matrix([1, -1]) - (E0s + Ds) * sp.Matrix([1, -1])).norm()))
U2 = sp.Matrix([[1, 1], [1, -1]]) / sp.sqrt(2)
check("4 式を読む U†HU = diag(E0 − Δ, E0 + Δ)", zero((U2.H * H2 * U2 - sp.diag(E0s - Ds, E0s + Ds)).norm()))
# 例題：アンモニア
f_nh3 = 9.8e-5 * EV / 6.63e-34
check("4 例題 f = 2Δ/h ≈ 2.4e10 Hz", rel(f_nh3, 2.4e10, 0.02))
check("4 例題 λ = c/f ≈ 1.3 cm", rel(3.0e8 / f_nh3, 0.013, 0.03))
# 確認問題4.1
I41 = sp.integrate(x * sp.sin(sp.pi * x / L) * sp.sin(2 * sp.pi * x / L), (x, 0, L))
check("4 確認問題4.1 ∫x sin sin dx = −8L²/(9π²)", zero(I41 + 8 * L**2 / (9 * sp.pi**2)))
x11 = sp.integrate(2 / L * x * sp.sin(sp.pi * x / L)**2, (x, 0, L))
x22 = sp.integrate(2 / L * x * sp.sin(2 * sp.pi * x / L)**2, (x, 0, L))
check("4 確認問題4.1(1) x11 = x22 = L/2", zero(x11 - L / 2) and zero(x22 - L / 2))
check("4 確認問題4.1(1) x12 = −16L/(9π²) ≈ −0.180L", rel(-16 / (9 * pi**2), -0.180, 0.002))
check("4 確認問題4.1(3) 範囲 0.320L〜0.680L", rel(0.5 - 16 / (9 * pi**2), 0.320, 0.002) and rel(0.5 + 16 / (9 * pi**2), 0.680, 0.002))
bet = 0.7
v41 = np.array([1, np.exp(1j * bet)]) / sqrt(2)
X41 = np.array([[0.5, -16 / (9 * pi**2)], [-16 / (9 * pi**2), 0.5]])
check("4 確認問題4.1(2) ⟨x⟩ = L/2 + x12 cosβ", abs(np.vdot(v41, X41 @ v41) - (0.5 - 16 / (9 * pi**2) * math.cos(bet))) < 1e-12)
# 確認問題4.2（乱数の行列）
Am = rng.normal(size=(3, 3)) + 1j * rng.normal(size=(3, 3))
Bm = rng.normal(size=(3, 3)) + 1j * rng.normal(size=(3, 3))
check("4 確認問題4.2(1) (AB)† = B†A†", np.allclose((Am @ Bm).conj().T, Bm.conj().T @ Am.conj().T))
Ah = Am + Am.conj().T
Bh = Bm + Bm.conj().T
Cm = Ah @ Bh - Bh @ Ah
check("4 確認問題4.2(2) [A,B]† = −[A,B]、i[A,B] はエルミート", np.allclose(Cm.conj().T, -Cm) and np.allclose((1j * Cm).conj().T, 1j * Cm))
# 確認問題4.3
eps_, Dl = sp.symbols("epsilon Delta", positive=True)
H43 = sp.Matrix([[E0s + eps_, -Dl], [-Dl, E0s - eps_]])
check("4 確認問題4.3(1) 固有値 E0 ± √(ε² + Δ²)", set(H43.eigenvals().keys()) == {E0s - sp.sqrt(eps_**2 + Dl**2), E0s + sp.sqrt(eps_**2 + Dl**2)})
Hn = np.array([[1.0, -1.0], [-1.0, -1.0]])
wv, vv = np.linalg.eigh(Hn)
check("4 確認問題4.3(2) 右に見つかる確率 (2 + √2)/4 ≈ 0.85", abs(vv[1, 0]**2 - (2 + sqrt(2)) / 4) < 1e-12 and rel((2 + sqrt(2)) / 4, 0.85, 0.01))

# ── 第5節 ────────────────────────────────────────────
check("5 図5.1 模式図の成分 (0.71, 0.5, 0.5) はほぼ大きさ1", abs(0.71**2 + 0.5**2 + 0.5**2 - 1) < 0.01)
# ステップ2・3：射影の性質と完全性（乱数のユニタリ行列の列）
Qm, _ = np.linalg.qr(rng.normal(size=(4, 4)) + 1j * rng.normal(size=(4, 4)))
Ps = [np.outer(Qm[:, k], Qm[:, k].conj()) for k in range(4)]
check("5 ステップ2 P² = P、P† = P、P_m P_n = 0", all(np.allclose(P_ @ P_, P_) and np.allclose(P_.conj().T, P_) for P_ in Ps) and np.allclose(Ps[0] @ Ps[1], 0))
check("5 ステップ3 Σ|n⟩⟨n| = 1", np.allclose(sum(Ps), np.eye(4)))
# ステップ4・5：スペクトル分解と関数
Hr = rng.normal(size=(4, 4)) + 1j * rng.normal(size=(4, 4))
Hr = Hr + Hr.conj().T
ev, U_ = np.linalg.eigh(Hr)
check("5 ステップ4 A = Σ a_n |n⟩⟨n|", np.allclose(sum(ev[k] * np.outer(U_[:, k], U_[:, k].conj()) for k in range(4)), Hr))
from scipy.linalg import expm
fA = sum(np.exp(-0.3j * ev[k]) * np.outer(U_[:, k], U_[:, k].conj()) for k in range(4))
check("5 ステップ5 f(A) = Σ f(a_n)|n⟩⟨n|（指数関数で確かめ）", np.allclose(fA, expm(-0.3j * Hr)))
Ainv = sum((1 / ev[k]) * np.outer(U_[:, k], U_[:, k].conj()) for k in range(4))
check("5 式を読む 逆演算子 A⁻¹ = Σ a_n⁻¹|n⟩⟨n|", np.allclose(Ainv @ Hr, np.eye(4)))
# 例題：縮退したエネルギーの測定（基底 |0⟩, |1⟩, |−1⟩）
ps5 = np.array([1, sqrt(2), 1j]) / 2
PE1 = np.diag([0, 1, 1])
pe1 = np.vdot(ps5, PE1 @ ps5).real
after = PE1 @ ps5 / sqrt(pe1)
check("5 例題 p(E1) = 3/4", abs(pe1 - 0.75) < 1e-12)
check("5 例題 直後の状態 (√2|1⟩ + i|−1⟩)/√3", np.allclose(after, np.array([0, sqrt(2), 1j]) / sqrt(3)))
check("5 例題 続けて運動量 p1 が 2/3、−p1 が 1/3", abs(abs(after[1])**2 - 2 / 3) < 1e-12 and abs(abs(after[2])**2 - 1 / 3) < 1e-12)
check("5 図5.2 測る前 1/4、1/2、1/4", np.allclose(np.abs(ps5)**2, [0.25, 0.5, 0.25]))
# 確認問題5.1
chp = np.array([1, 1]) / sqrt(2)
chm = np.array([1, -1]) / sqrt(2)
Pp, Pm = np.outer(chp, chp), np.outer(chm, chm)
check("5 確認問題5.1(1) P+ = [[1,1],[1,1]]/2、P− = [[1,−1],[−1,1]]/2、和は1、積は0",
      np.allclose(Pp, [[0.5, 0.5], [0.5, 0.5]]) and np.allclose(Pm, [[0.5, -0.5], [-0.5, 0.5]]) and np.allclose(Pp + Pm, np.eye(2)) and np.allclose(Pp @ Pm, 0))
check("5 確認問題5.1(2) B = b[[0,1],[1,0]]、固有値 ±b", np.allclose(Pp - Pm, [[0, 1], [1, 0]]) and np.allclose(np.linalg.eigvalsh(Pp - Pm), [-1, 1]))
check("5 確認問題5.1(3) |1⟩ で確率 1/2 ずつ", abs(Pp[0, 0] - 0.5) < 1e-12 and abs(Pm[0, 0] - 0.5) < 1e-12)
# 確認問題5.2
E0n, Dn = 3.0, 0.4
Hdw = np.array([[E0n, -Dn], [-Dn, E0n]])
check("5 確認問題5.2(1) H = (E0 − Δ)P+ + (E0 + Δ)P−", np.allclose((E0n - Dn) * Pp + (E0n + Dn) * Pm, Hdw))
check("5 確認問題5.2(2) H² の2通りが一致", np.allclose((E0n - Dn)**2 * Pp + (E0n + Dn)**2 * Pm, Hdw @ Hdw) and np.allclose(Hdw @ Hdw, [[E0n**2 + Dn**2, -2 * E0n * Dn], [-2 * E0n * Dn, E0n**2 + Dn**2]]))
check("5 確認問題5.2(3) (H − E0)² = Δ²·1", np.allclose((Hdw - E0n * np.eye(2)) @ (Hdw - E0n * np.eye(2)), Dn**2 * np.eye(2)))
# 確認問題5.3（基底 |0⟩, |1⟩, |−1⟩, |2⟩）
ps53 = np.array([1, 1, 1, 1]) / 2
probs = {"0": abs(ps53[0])**2, "E1": abs(ps53[1])**2 + abs(ps53[2])**2, "E2": abs(ps53[3])**2}
check("5 確認問題5.3(1) 確率 1/4、1/2、1/4", abs(probs["0"] - 0.25) < 1e-12 and abs(probs["E1"] - 0.5) < 1e-12 and abs(probs["E2"] - 0.25) < 1e-12)
xq5 = np.linspace(0, 1, 2001)
st53 = (np.exp(2j * pi * xq5) + np.exp(-2j * pi * xq5)) / sqrt(2)
check("5 確認問題5.3(2) (|1⟩ + |−1⟩)/√2 = √(2/L)cos(2πx/L)", np.allclose(st53, sqrt(2) * np.cos(2 * pi * xq5)))
xr5 = np.linspace(-0.5, 0.5, 2001)
cs53 = sqrt(2) * np.cos(2 * pi * xr5)
check("5 確認問題5.3(3) cos は偶関数（パリティ +1 が確率1）", np.allclose(cs53, cs53[::-1]))

# ── 第6節 ────────────────────────────────────────────
# 図6.1：2 sin(uX)/u の面積は 2π、山の高さ 2X、最初の0は π/X
for Xv in (1, 2, 4):
    area = quad(lambda u: 2 * math.sin(u * Xv) / u if u != 0 else 2 * Xv, -2000, 2000, limit=20000)[0]
    check(f"6 図6.1 X = {Xv} で面積 ≈ 2π", abs(area - 2 * pi) < 0.01)
check("6 図6.1 最初の0は u = π/X", abs(math.sin(pi / 2 * 2)) < 1e-12)
# ステップ2：δ((p − p')/ℏ) = ℏ δ(p − p')（ガウスの山で確かめ）
hb_ = 0.37
gsm = lambda t, s_: math.exp(-t * t / (2 * s_ * s_)) / (s_ * sqrt(2 * pi))
lhs = quad(lambda q: gsm(q / hb_, 0.01) * math.cos(q), -1, 1, points=[0])[0]
check("6 ステップ2 δ(q/ℏ) = ℏ δ(q)", abs(lhs - hb_) < 1e-3)
# 図6.2：井戸の運動量の確率密度
def Pw(u, n):
    d = n * n - u * u
    if abs(d) < 1e-9:
        return 0.25 if n == 3 else 1.0 / 4
    f = math.cos(pi * u / 2)**2 if n % 2 == 1 else math.sin(pi * u / 2)**2
    return 4 * n * n / pi**2 * f / d**2
for nn_ in (1, 3):
    tot = quad(lambda u: Pw(u, nn_), -400, 400, limit=4000, points=[-nn_, nn_])[0]
    check(f"6 図6.2 n = {nn_} の密度の面積 ≈ 1", abs(tot - 1) < 2e-3)
check("6 図6.2 n = 1 の u = 0 で 4/π² ≈ 0.405", rel(Pw(0, 1), 0.405, 0.002))
check("6 図6.2 n = 3 の u = ±3 の近くで ≈ 0.25", abs(Pw(2.999, 3) - 0.25) < 0.002)
# 図6.2 の式と、直接の数値積分（L = 1、ℏ = 1）
def phi_p(pv, n):
    re = quad(lambda x_: sqrt(2) * math.sin(n * pi * x_) * math.cos(pv * x_), 0, 1)[0]
    im = quad(lambda x_: -sqrt(2) * math.sin(n * pi * x_) * math.sin(pv * x_), 0, 1)[0]
    return complex(re, im) / sqrt(2 * pi)
for uu in (0.0, 0.7, 2.5):
    dens = abs(phi_p(pi * uu, 3))**2 * pi
    check(f"6 図6.2 n = 3、u = {uu} で式と数値積分が一致", abs(dens - Pw(uu, 3)) < 1e-6)
# 例題：ガウス型の波束（ℏ = 1）
sg, p0 = 0.8, 1.3
xs6 = np.linspace(-15, 15, 30001)
ps6 = (2 * pi * sg**2)**-0.25 * np.exp(-xs6**2 / (4 * sg**2)) * np.exp(1j * p0 * xs6)
def ptrans(pv, f=ps6, xs=xs6):
    return np.trapezoid(np.exp(-1j * pv * xs) * f, xs) / sqrt(2 * pi)
for pv in (0.5, 1.3, 2.2):
    num = abs(ptrans(pv))**2
    form = sqrt(2 / pi) * sg * math.exp(-2 * sg**2 * (pv - p0)**2)
    check(f"6 例題 |⟨p|ψ⟩|² の式（p = {pv}）", abs(num - form) < 1e-8)
check("6 例題 係数の2乗 = √(2/π) σ/ℏ", rel(((2 * pi * sg**2)**-0.25 / sqrt(2 * pi) * 2 * sg * sqrt(pi))**2, sqrt(2 / pi) * sg, 1e-12))
check("6 例題 σ_p = ℏ/(2σ)（2σ²(p − p0)² = (p − p0)²/(2σ_p²)）", rel(1 / sqrt(4 * sg**2), 1 / (2 * sg), 1e-12))
# 確認問題6.1（ℏ = 1、a = 1.5）
aa = 1.5
box = np.where(np.abs(xs6) < aa / 2, 1 / sqrt(aa), 0.0)
for pv in (0.4, 2.0):
    check(f"6 確認問題6.1(2) ⟨p|ψ⟩ = √(2ℏ/(πa)) sin(pa/2ℏ)/p（p = {pv}）", abs(ptrans(pv, box) - sqrt(2 / (pi * aa)) * math.sin(pv * aa / 2) / pv) < 2e-3)
check("6 確認問題6.1(3) ∫sin²u/u² du = π", abs(quad(lambda u: (math.sin(u) / u)**2 if u != 0 else 1.0, -5000, 5000, limit=20000)[0] - pi) < 1e-3)
# 確認問題6.2：ずらすと位相がつき、⟨x⟩ = x0
x0s = 2.0
fe6 = (2 * pi * sg**2)**-0.25 * np.exp(-xs6**2 / (4 * sg**2))
fs6 = (2 * pi * sg**2)**-0.25 * np.exp(-(xs6 - x0s)**2 / (4 * sg**2))
check("6 確認問題6.2(1) ⟨p|ψ2⟩ = e^{−ipx0/ℏ} f(p)", abs(ptrans(0.9, fs6) - np.exp(-0.9j * x0s) * ptrans(0.9, fe6)) < 1e-8)
pg = np.linspace(-8, 8, 4001)
gv = np.array([ptrans(pv, fs6) for pv in pg])
xexp = np.trapezoid(np.conj(gv) * 1j * np.gradient(gv, pg[1] - pg[0]), pg)
check("6 確認問題6.2(3) 運動量表示の x̂ で ⟨x⟩ = x0", abs(xexp - x0s) < 1e-3)
# 確認問題6.3
kk, aL, Ls6 = sp.symbols("k a L", positive=True)
intg = sp.integrate(sp.sin(sp.pi * x / Ls6) * sp.exp(-sp.I * kk * x), (x, 0, Ls6))
form63 = (sp.pi / Ls6) * (1 + sp.exp(-sp.I * kk * Ls6)) / ((sp.pi / Ls6)**2 - kk**2)
check("6 確認問題6.3(1) 積分の式", abs(complex((intg - form63).subs({kk: 1.7, Ls6: 1.3}).evalf())) < 1e-12)
dens0 = abs(phi_p(0.0, 1))**2
check("6 確認問題6.3(2) p = 0 で 4L/(π³ℏ)", rel(dens0, 4 / pi**3, 1e-8))
check("6 確認問題6.3(2) pL/ℏ = 3π で0", abs(phi_p(3 * pi, 1)) < 1e-9)

# ── 第7節 ────────────────────────────────────────────
pp_, hb7 = sp.symbols("p hbar", positive=True)
ph7 = sp.Function("phi")(pp_)
xop_p = lambda e: sp.I * hb7 * sp.diff(e, pp_)
check("7 ステップ1 運動量表示でも [x̂, p̂]φ = iℏφ", zero(xop_p(pp_ * ph7) - pp_ * xop_p(ph7) - sp.I * hb7 * ph7))
xx7 = sp.symbols("x", real=True)
ps7 = sp.Function("psi")(xx7)
P7 = lambda e: -sp.I * hb7 * sp.diff(e, xx7)
check("7 ステップ3 [x̂², p̂] = 2iℏx̂", zero(xx7**2 * P7(ps7) - P7(xx7**2 * ps7) - 2 * sp.I * hb7 * xx7 * ps7))
check("7 ステップ3 [x̂³, p̂] = 3iℏx̂²", zero(xx7**3 * P7(ps7) - P7(xx7**3 * ps7) - 3 * sp.I * hb7 * xx7**2 * ps7))
fV = sp.Function("V")(xx7)
check("7 ステップ3 [f(x̂), p̂] = iℏ f'(x̂)", zero(fV * P7(ps7) - P7(fV * ps7) - sp.I * hb7 * sp.diff(fV, xx7) * ps7))
g_of_p = sp.Function("g")(pp_)
check("7 ステップ3 [x̂, g(p̂)] = iℏ g'(p̂)（運動量表示）", zero(xop_p(g_of_p * ph7) - g_of_p * xop_p(ph7) - sp.I * hb7 * sp.diff(g_of_p, pp_) * ph7))
ms7 = sp.symbols("m", positive=True)
Hx = lambda e: -hb7**2 / (2 * ms7) * sp.diff(e, xx7, 2) + fV * e
check("7 ステップ3 [x̂, Ĥ] = iℏp̂/m", zero(xx7 * Hx(ps7) - Hx(xx7 * ps7) - sp.I * hb7 * P7(ps7) / ms7))
check("7 ステップ3 [p̂, Ĥ] = −iℏV'(x̂)", zero(P7(Hx(ps7)) - Hx(P7(ps7)) + sp.I * hb7 * sp.diff(fV, xx7) * ps7))
Xr = rng.normal(size=(5, 5)); Pr = rng.normal(size=(5, 5))
check("7 式を読む 有限の行列では tr[X, P] = 0", abs(np.trace(Xr @ Pr - Pr @ Xr)) < 1e-12)
# 例題：リングのパリティの行列
Pm7 = np.array([[0, 1], [1, 0]])
w7, v7 = np.linalg.eigh(Pm7)
check("7 例題 P̂ の行列の固有値 ±1、固有ケット (|1⟩ ± |−1⟩)/√2", np.allclose(w7, [-1, 1]) and np.allclose(np.abs(v7), 1 / sqrt(2)))
th7 = np.linspace(0, 2 * pi, 101)
check("7 例題 (|1⟩ + |−1⟩)/√2 = √2 cosθ、(|1⟩ − |−1⟩)/√2 = i√2 sinθ（L = 1）",
      np.allclose((np.exp(1j * th7) + np.exp(-1j * th7)) / sqrt(2), sqrt(2) * np.cos(th7)) and np.allclose((np.exp(1j * th7) - np.exp(-1j * th7)) / sqrt(2), 1j * sqrt(2) * np.sin(th7)))
# ステップ6：I(λ) の展開と一般の不確定性関係（乱数のエルミート行列と状態）
okR = True
for _ in range(100):
    Ar = rng.normal(size=(4, 4)) + 1j * rng.normal(size=(4, 4)); Ar = Ar + Ar.conj().T
    Br = rng.normal(size=(4, 4)) + 1j * rng.normal(size=(4, 4)); Br = Br + Br.conj().T
    ps_ = rng.normal(size=4) + 1j * rng.normal(size=4); ps_ /= np.linalg.norm(ps_)
    ea = np.vdot(ps_, Ar @ ps_).real; eb = np.vdot(ps_, Br @ ps_).real
    A1 = Ar - ea * np.eye(4); B1 = Br - eb * np.eye(4)
    sA = sqrt(np.vdot(ps_, A1 @ A1 @ ps_).real); sB = sqrt(np.vdot(ps_, B1 @ B1 @ ps_).real)
    Cm = -1j * (Ar @ Br - Br @ Ar)
    eC = np.vdot(ps_, Cm @ ps_)
    okR &= abs(eC.imag) < 1e-10
    lam = rng.normal()
    vv_ = (A1 + 1j * lam * B1) @ ps_
    okR &= abs(np.vdot(vv_, vv_).real - (sA**2 - lam * eC.real + lam**2 * sB**2)) < 1e-9
    okR &= sA * sB >= abs(eC.real) / 2 - 1e-12
check("7 ステップ6 I(λ) = σA² − λ⟨C⟩ + λ²σB²、⟨C⟩ は実数、σAσB ≥ |⟨[A,B]⟩|/2", okR)
lg72 = np.linspace(-0.5, 1.5, 200001)
I72 = lambda sA2, l: sA2 - l * 1.0 + l**2 * 1.0        # σB = 1、⟨C⟩ = 1
ok72 = True
for sA2, mval in ((0.5, 0.25), (0.25, 0.0)):
    yv = I72(sA2, lg72)
    ok72 &= abs(lg72[np.argmin(yv)] - 0.5) < 1e-4 and abs(yv.min() - mval) < 1e-9 and abs(mval - (sA2 - 1.0**2 / (4 * 1.0**2))) < 1e-12
    ok72 &= np.allclose(yv, 0.5 - lg72 + lg72**2 if sA2 == 0.5 else 0.25 - lg72 + lg72**2)   # 図の原稿の式と同じ
check("7 図7.2 I(λ) = σA² − λ⟨C⟩ + λ²σB²（σB = 1、⟨C⟩ = 1）：最小は λ = 0.5、最小値 σA² − 1/4 = 0.25 と 0", ok72)
# 確認問題7.1
check("7 確認問題7.1(1) [x̂², p̂²] = 2iℏ(x̂p̂ + p̂x̂)",
      zero(xx7**2 * P7(P7(ps7)) - P7(P7(xx7**2 * ps7)) - 2 * sp.I * hb7 * (xx7 * P7(ps7) + P7(xx7 * ps7))))
om7 = sp.symbols("omega", positive=True)
Hho = lambda e: -hb7**2 / (2 * ms7) * sp.diff(e, xx7, 2) + ms7 * om7**2 * xx7**2 / 2 * e
check("7 確認問題7.1(2) [x̂, Ĥ] = iℏp̂/m、[p̂, Ĥ] = −iℏmω²x̂",
      zero(xx7 * Hho(ps7) - Hho(xx7 * ps7) - sp.I * hb7 * P7(ps7) / ms7) and zero(P7(Hho(ps7)) - Hho(P7(ps7)) + sp.I * hb7 * ms7 * om7**2 * xx7 * ps7))
# 確認問題7.2
A72 = np.diag([1, 2, 2]); B72 = np.array([[1, 0, 0], [0, 0, 1], [0, 1, 0]])
check("7 確認問題7.2(1) AB = BA = [[1,0,0],[0,0,2],[0,2,0]]", np.allclose(A72 @ B72, B72 @ A72) and np.allclose(A72 @ B72, [[1, 0, 0], [0, 0, 2], [0, 2, 0]]))
vs72 = [np.array([1, 0, 0]), np.array([0, 1, 1]) / sqrt(2), np.array([0, 1, -1]) / sqrt(2)]
labs = [(1, 1), (2, 1), (2, -1)]
ok72 = all(np.allclose(A72 @ v, a * v) and np.allclose(B72 @ v, b * v) for v, (a, b) in zip(vs72, labs))
check("7 確認問題7.2(2)(3) 同時固有状態と組 (1,1)、(2,1)、(2,−1)", ok72 and len(set(labs)) == 3)
# 確認問題7.3
sE = 1.055e-34 * 1.0e6 / (2 * 1.0e-9)
check("7 確認問題7.3(2) σE ≥ 5.3e-20 J ≈ 0.33 eV", rel(sE, 5.3e-20, 0.01) and rel(sE / EV, 0.33, 0.01))
# (3) ガウス分布の p で σE ≈ p0 σp/m
p0n, spn, mn = 10.0, 0.3, 1.0
ps_s = rng.normal(p0n, spn, size=400000)
check("7 確認問題7.3(3) σE ≈ p0σp/m（σp ≪ p0）", rel(np.std(ps_s**2 / (2 * mn)), p0n * spn / mn, 0.01))

# ── 第8節 ────────────────────────────────────────────
Hr8 = rng.normal(size=(4, 4)) + 1j * rng.normal(size=(4, 4)); Hr8 = Hr8 + Hr8.conj().T
ev8, U8 = np.linalg.eigh(Hr8)
Ut = lambda t: sum(np.exp(-1j * ev8[k] * t) * np.outer(U8[:, k], U8[:, k].conj()) for k in range(4))
check("8 ステップ1 Σ e^{−iE_n t}|n⟩⟨n| = e^{−iHt}（ℏ = 1）", np.allclose(Ut(0.7), expm(-1j * Hr8 * 0.7)))
dt8 = 1e-6
check("8 ステップ2 iℏ dU/dt = HU、U(0) = 1", np.allclose(1j * (Ut(0.7 + dt8) - Ut(0.7 - dt8)) / (2 * dt8), Hr8 @ Ut(0.7), atol=1e-6) and np.allclose(Ut(0), np.eye(4)))
check("8 ステップ3 U†U = 1、U(t1)U(t2) = U(t1 + t2)", np.allclose(Ut(0.7).conj().T @ Ut(0.7), np.eye(4)) and np.allclose(Ut(0.3) @ Ut(0.4), Ut(0.7)))
# 例題：2つの井戸（ℏ = 1、E0 = 3、Δ = 0.4）
E08, D8 = 3.0, 0.4
H8 = np.array([[E08, -D8], [-D8, E08]])
for tt in (0.3, 1.1, 2.5):
    st = expm(-1j * H8 * tt) @ np.array([1, 0])
    form = np.exp(-1j * E08 * tt) * np.array([math.cos(D8 * tt), 1j * math.sin(D8 * tt)])
    check(f"8 例題 |ψ(t)⟩ = e^(−iE0t)(cos Δt|L⟩ + i sin Δt|R⟩)（t = {tt}）", np.allclose(st, form))
check("8 図8.1 周期 πℏ/Δ で戻る", np.allclose(expm(-1j * H8 * pi / D8) @ np.array([1, 0]) * np.exp(1j * E08 * pi / D8), [-1, 0]))
Dam = 9.8e-5 / 2 * EV
check("8 例題 アンモニアで πℏ/(2Δ) ≈ 2e-11 s", rel(pi * HB / (2 * Dam), 2.1e-11, 0.02))
# ステップ5：ハイゼンベルクの運動方程式（乱数の行列）
Ar8 = rng.normal(size=(4, 4)) + 1j * rng.normal(size=(4, 4)); Ar8 = Ar8 + Ar8.conj().T
AH = lambda t: Ut(t).conj().T @ Ar8 @ Ut(t)
lhs8 = (AH(0.5 + dt8) - AH(0.5 - dt8)) / (2 * dt8)
check("8 ステップ5 dA_H/dt = [A_H, H]/(iℏ)", np.allclose(lhs8, (AH(0.5) @ Hr8 - Hr8 @ AH(0.5)) / 1j, atol=1e-6))
# 例題：自由な粒子の波束（ℏ = m = 1）
sg8, p08 = 0.6, 1.4
x8 = np.linspace(-20, 20, 40001); d8 = x8[1] - x8[0]
f8 = (2 * pi * sg8**2)**-0.25 * np.exp(-x8**2 / (4 * sg8**2))
psi8 = f8 * np.exp(1j * p08 * x8)
xp8 = np.trapezoid(np.conj(psi8) * x8 * (-1j) * np.gradient(psi8, d8), x8)
check("8 例題 ⟨x̂p̂⟩ = iℏ/2（実数の偶関数 f に e^{ip0x/ℏ}）", abs(xp8 - 0.5j) < 1e-5)
check("8 例題 ∫x f f' dx = −1/2", abs(np.trapezoid(x8 * f8 * np.gradient(f8, d8), x8) + 0.5) < 1e-6)
sp8 = 1 / (2 * sg8)
for tt in (0.5, 2.0):
    st2 = sg8**2 + sp8**2 * tt**2
    check(f"8 例題 σ_t² = σ² + σp²t²/m² = σ²(1 + (t/t0)²)（t = {tt}）", rel(st2, sg8**2 * (1 + (tt / (2 * sg8**2))**2), 1e-12))
# 数値の時間発展でも確かめる（運動量表示で位相をかける）
kk8 = 2 * pi * np.fft.fftfreq(x8.size, d=d8)
tt = 2.0
psit = np.fft.ifft(np.fft.fft(psi8) * np.exp(-1j * kk8**2 * tt / 2))
rho = np.abs(psit)**2
mx = np.trapezoid(x8 * rho, x8)
vx = np.trapezoid((x8 - mx)**2 * rho, x8)
check("8 例題 数値の時間発展で σ_t² と ⟨x⟩ = p0 t/m", abs(vx - (sg8**2 + sp8**2 * tt**2)) < 1e-4 and abs(mx - p08 * tt) < 1e-4)
# 確認問題8.1
phi8 = 0.9
Uq = np.exp(-1j * E08 * phi8 / D8) * np.array([[math.cos(phi8), 1j * math.sin(phi8)], [1j * math.sin(phi8), math.cos(phi8)]])
check("8 確認問題8.1(1) U の行列とユニタリ", np.allclose(Uq, expm(-1j * H8 * phi8 / D8)) and np.allclose(Uq.conj().T @ Uq, np.eye(2)))
check("8 確認問題8.1(2) P_R = 1/2 は Δt/ℏ = π/4", abs(math.sin(pi / 4)**2 - 0.5) < 1e-12)
check("8 確認問題8.1(3) Δ ≈ 7.8e-24 J、時間 ≈ 2.1e-11 s", rel(Dam, 7.8e-24, 0.01) and rel(3.14 * 1.055e-34 / (2 * 7.8e-24), 2.1e-11, 0.02))
# 確認問題8.2
tsym, wsym, msym = sp.symbols("t omega m", positive=True)
X0, P0 = sp.symbols("X0 P0")
xH = X0 * sp.cos(wsym * tsym) + P0 / (msym * wsym) * sp.sin(wsym * tsym)
pH = P0 * sp.cos(wsym * tsym) - msym * wsym * X0 * sp.sin(wsym * tsym)
check("8 確認問題8.2(2) x_H、p_H が運動方程式と初めの値を満たす",
      zero(sp.diff(xH, tsym) - pH / msym) and zero(sp.diff(pH, tsym) + msym * wsym**2 * xH) and zero(xH.subs(tsym, 0) - X0) and zero(pH.subs(tsym, 0) - P0))
# 確認問題8.3
psL = np.array([1.0, 0.0])                                   # |L⟩
mE = psL @ H8 @ psL
sE = sqrt(psL @ H8 @ H8 @ psL - mE**2)
tau8 = pi / (2 * D8)                                           # ℏ = 1
PR = lambda tt_: abs((expm(-1j * H8 * tt_) @ psL)[1])**2
check("8 確認問題8.3(2)(3) |L⟩ で σE = Δ（行列から）、τ = πℏ/(2Δ) で右へ移りきる、σE τ = πℏ/2 ≈ 1.57ℏ ≥ ℏ/2",
      abs(sE - D8) < 1e-12 and abs(PR(tau8) - 1) < 1e-12 and abs(sE * tau8 - pi / 2) < 1e-12 and sE * tau8 >= 0.5)
okeq = True
for tt in np.linspace(0.1, 3, 7):
    pr = math.sin(D8 * tt)**2
    sA = sqrt(pr * (1 - pr)); dA = D8 * math.sin(2 * D8 * tt)
    okeq &= abs(sA * D8 - 0.5 * abs(dA)) < 1e-12
check("8 確認問題8.3 A = |R⟩⟨R| では σAσE = (ℏ/2)|d⟨A⟩/dt|（等号）", okeq)

# ── 第9節 ────────────────────────────────────────────
# 数の基底（N = 40 で切る）の行列で確かめる
Nn = 40
am = np.diag(np.sqrt(np.arange(1, Nn)), 1)
ad = am.T.conj()
Xh = (am + ad) / sqrt(2)          # x̂/ℓ
Ph = 1j * (ad - am) / sqrt(2)     # ℓp̂/ℏ
comm = am @ ad - ad @ am
check("9 ステップ2 [â, â†] = 1（切った端をのぞく）", np.allclose(comm[:Nn - 1, :Nn - 1], np.eye(Nn - 1)))
check("9 ステップ2 [X̂, P̂] = i（切った端をのぞく）", np.allclose((Xh @ Ph - Ph @ Xh)[:Nn - 1, :Nn - 1], 1j * np.eye(Nn - 1)))
Hd = (Xh @ Xh + Ph @ Ph) / 2
check("9 ステップ2 (X̂² + P̂²)/2 = â†â + 1/2", np.allclose(Hd[:Nn - 1, :Nn - 1], (ad @ am + 0.5 * np.eye(Nn))[:Nn - 1, :Nn - 1]))
Nop = ad @ am
check("9 ステップ3 [N̂, â] = −â、[N̂, â†] = â†", np.allclose(Nop @ am - am @ Nop, -am) and np.allclose((Nop @ ad - ad @ Nop)[:Nn - 1, :Nn - 1], ad[:Nn - 1, :Nn - 1]))
# 差分法の調和振動子でエネルギー (n + 1/2)（ℏω = 1、ℓ = 1）
Nx = 4000
xg = np.linspace(-10, 10, Nx); hg = xg[1] - xg[0]
wv9 = eigh_tridiagonal(1 / hg**2 + xg**2 / 2, -np.ones(Nx - 1) / (2 * hg**2), select="i", select_range=(0, 4))[0]
check("9 定理 E_n = (n + 1/2)ℏω（差分法で n = 0〜4）", np.allclose(wv9, np.arange(5) + 0.5, atol=2e-3))
# ステップ7：φ0 と φ1
y9 = sp.symbols("y", real=True)
ph0 = sp.exp(-y9**2 / 2) / sp.pi**sp.Rational(1, 4)
check("9 ステップ7 (y + d/dy)φ0 = 0、規格化", zero(y9 * ph0 + sp.diff(ph0, y9)) and zero(sp.integrate(ph0**2, (y9, -sp.oo, sp.oo)) - 1))
adag = lambda f: (y9 * f - sp.diff(f, y9)) / sp.sqrt(2)
ph1 = adag(ph0)
check("9 ステップ7 φ1 = √2 y φ0 = 第39巻の φ1", zero(ph1 - sp.sqrt(2) * y9 * ph0) and zero(ph1 - (2 * y9) * sp.exp(-y9**2 / 2) / sp.sqrt(2 * sp.sqrt(sp.pi))))
ph2 = adag(ph1) / sp.sqrt(2)
check("9 確認問題9.3(1) φ2 = (a†)²φ0/√2 = 第39巻の φ2", zero(ph2 - (4 * y9**2 - 2) * sp.exp(-y9**2 / 2) / sp.sqrt(8 * sp.sqrt(sp.pi))))
# ステップ8：行列要素
check("9 ステップ8 ⟨m|x̂|n⟩ = (ℓ/√2)(√n δ_{m,n−1} + √(n+1) δ_{m,n+1})", abs(Xh[2, 3] - sqrt(3) / sqrt(2)) < 1e-12 and abs(Xh[4, 3] - 2 / sqrt(2)) < 1e-12 and abs(Xh[1, 3]) < 1e-12)
check("9 ステップ8 ⟨n|x̂²|n⟩ = (n + 1/2)ℓ²", np.allclose(np.diag(Xh @ Xh)[:Nn - 1], np.arange(Nn - 1) + 0.5))
# 例題：(|0⟩ + |1⟩)/√2 の ⟨x⟩_t = (ℓ/√2) cos ωt
v0 = np.zeros(Nn, complex); v0[0] = v0[1] = 1 / sqrt(2)
for tt in (0.4, 1.3):
    vt = np.exp(-1j * (np.arange(Nn) + 0.5) * tt) * v0
    check(f"9 例題 ⟨x⟩_t = (ℓ/√2)cos ωt（ωt = {tt}）", abs(np.vdot(vt, Xh @ vt) - math.cos(tt) / sqrt(2)) < 1e-12)
# 確認問題9.2
check("9 確認問題9.2(1) ⟨n|p̂²|n⟩ = (n + 1/2)（ℏ²/ℓ² を単位）", np.allclose(np.diag(Ph @ Ph).real[:Nn - 1], np.arange(Nn - 1) + 0.5))
v00 = np.zeros(Nn); v00[0] = 1
check("9 確認問題9.2(2) (â + â†)²|0⟩ = |0⟩ + √2|2⟩、⟨0|x̂⁴|0⟩ = 3ℓ⁴/4",
      np.allclose(((am + ad) @ (am + ad) @ v00)[:3], [1, 0, sqrt(2)]) and abs((Xh @ Xh @ Xh @ Xh)[0, 0] - 0.75) < 1e-12)
check("9 確認問題9.2(3) σxσp = (n + 1/2)ℏ", np.allclose(np.sqrt(np.diag(Xh @ Xh).real * np.diag(Ph @ Ph).real)[:Nn - 1], np.arange(Nn - 1) + 0.5))
check("9 確認問題9.3(2) ⟨1|x̂|0⟩ = ℓ/√2 ≈ 3.2e-12 m（ℓ = 4.5e-12 m）", rel(4.5e-12 / sqrt(2), 3.2e-12, 0.01))
v03 = np.zeros(Nn, complex); v03[0] = 1 / sqrt(2); v03[1] = 1j / sqrt(2)
for tt in (0.0, 0.7):
    vt = np.exp(-1j * (np.arange(Nn) + 0.5) * tt) * v03
    check(f"9 確認問題9.3(3) ⟨x⟩ = (ℓ/√2) sin ωt、⟨p⟩ = (ℏ/(√2ℓ)) cos ωt（ωt = {tt}）",
          abs(np.vdot(vt, Xh @ vt) - math.sin(tt) / sqrt(2)) < 1e-12 and abs(np.vdot(vt, Ph @ vt) - math.cos(tt) / sqrt(2)) < 1e-12)

# ── 第10節 ───────────────────────────────────────────
def coh(alpha, N=Nn):
    v = np.zeros(N, complex)
    for n in range(N):
        v[n] = math.exp(-abs(alpha)**2 / 2) * alpha**n / math.sqrt(math.factorial(n))
    return v
al = 1.2 + 0.7j
ca = coh(al, Nn)
check("10 ステップ1 â|α⟩ = α|α⟩（切った端をのぞく）", np.allclose((am @ ca)[:Nn - 2], (al * ca)[:Nn - 2], atol=1e-10))
check("10 ステップ1 規格化 Σ|c_n|² = 1", abs(np.vdot(ca, ca) - 1) < 1e-10)
check("10 ステップ2 ⟨N⟩ = |α|²、σ_n = |α|", abs(np.vdot(ca, Nop @ ca).real - abs(al)**2) < 1e-9 and abs(sqrt(np.vdot(ca, Nop @ Nop @ ca).real - abs(al)**4) - abs(al)) < 1e-9)
# 図10.1：ポアソン分布の山
pois = lambda lam, n: math.exp(-lam) * lam**n / math.factorial(n)
check("10 図10.1 λ = 2 の最大 0.27（n = 1、2）、λ = 8 の最大 ≈ 0.14（n = 7、8）", rel(pois(2, 1), 0.2707, 0.001) and rel(pois(8, 8), 0.1396, 0.001))
# ステップ3：時間発展で α → α e^{−iωt}
for tt in (0.5, 2.0):
    ct = np.exp(-1j * (np.arange(Nn) + 0.5) * tt) * ca
    check(f"10 ステップ3 |α(t)⟩ = e^{{−iωt/2}}|α e^{{−iωt}}⟩（ωt = {tt}）", np.allclose(ct, np.exp(-0.5j * tt) * coh(al * np.exp(-1j * tt), Nn), atol=1e-10))
    ax_ = al * np.exp(-1j * tt)
    check(f"10 ステップ4 ⟨x⟩ = √2ℓ Re α(t)、⟨p⟩ = (√2ℏ/ℓ) Im α(t)（ωt = {tt}）",
          abs(np.vdot(ct, Xh @ ct) - sqrt(2) * ax_.real) < 1e-9 and abs(np.vdot(ct, Ph @ ct) - sqrt(2) * ax_.imag) < 1e-9)
    sx_ = sqrt(np.vdot(ct, Xh @ Xh @ ct).real - np.vdot(ct, Xh @ ct).real**2)
    sp_ = sqrt(np.vdot(ct, Ph @ Ph @ ct).real - np.vdot(ct, Ph @ ct).real**2)
    check(f"10 ステップ5 σx = ℓ/√2、σp = ℏ/(√2ℓ)、積 ℏ/2（ωt = {tt}）", abs(sx_ - 1 / sqrt(2)) < 1e-9 and abs(sp_ - 1 / sqrt(2)) < 1e-9)
check("10 式を読む エネルギー mω²A²/2 = ℏω|α|²（A = √2ℓ|α|、ℏ = m = ω = 1）", abs((sqrt(2) * abs(al))**2 / 2 - abs(al)**2) < 1e-12)
# 例題：ばねのおもり
m10, w10, A10 = 1.0e-3, 2 * pi * 1.0, 1.0e-2
E10 = m10 * w10**2 * A10**2 / 2
l10 = sqrt(HB / (m10 * w10))
check("10 例題 E ≈ 2.0e-6 J、ℏω ≈ 6.6e-34 J、|α|² ≈ 3.0e27", rel(E10, 2.0e-6, 0.02) and rel(HB * w10, 6.6e-34, 0.01) and rel(E10 / (HB * w10), 3.0e27, 0.02))
check("10 例題 ℓ ≈ 1.3e-16 m、ℓ/√2 ≈ 9e-17 m、比 ≈ 1e-14", rel(l10, 1.3e-16, 0.02) and rel(l10 / sqrt(2), 9.2e-17, 0.03) and 0.5e-14 < l10 / sqrt(2) / A10 < 1.5e-14)
check("10 例題 1/|α| ≈ 2e-14", 1.5e-14 < 1 / sqrt(E10 / (HB * w10)) < 2.5e-14)
# 確認問題10.1
check("10 確認問題10.1(2) P(3) ≈ P(4) ≈ 0.195、P(5) ≈ 0.156", rel(pois(4, 3), 0.195, 0.005) and rel(pois(4, 4), 0.195, 0.005) and rel(pois(4, 5), 0.156, 0.005))
check("10 確認問題10.1(2) e^{−4} ≈ 0.0183", rel(math.exp(-4), 0.0183, 0.001))
# 確認問題10.2：波動関数と重なり
xg10 = np.linspace(-12, 12, 24001)
ar = 1.5
psi10 = np.exp(-xg10**2 / 2 + sqrt(2) * ar * xg10)
psi10 /= sqrt(np.trapezoid(psi10**2, xg10))
mu10 = np.trapezoid(xg10 * psi10**2, xg10)
sd10 = sqrt(np.trapezoid((xg10 - mu10)**2 * psi10**2, xg10))
check("10 確認問題10.2(2) 中心 √2ℓα、標準偏差 ℓ/√2", abs(mu10 - sqrt(2) * ar) < 1e-8 and abs(sd10 - 1 / sqrt(2)) < 1e-8)
be = -0.4 + 0.9j
check("10 確認問題10.2(3) |⟨β|α⟩|² = e^{−|α−β|²}", abs(abs(np.vdot(coh(be, Nn), ca))**2 - math.exp(-abs(al - be)**2)) < 1e-10)
# 確認問題10.3
check("10 確認問題10.3(1) A = 3√2ℓ ≈ 4.2ℓ", rel(3 * sqrt(2), 4.24, 0.002))
check("10 確認問題10.3(2) σx/A = 1/6", abs((1 / sqrt(2)) / (3 * sqrt(2)) - 1 / 6) < 1e-12)
check("10 確認問題10.3(3) λ = 9 で n = 8 と 9 が同じ最大 ≈ 0.13", abs(pois(9, 8) - pois(9, 9)) < 1e-12 and abs(max(pois(9, n) for n in range(30)) - pois(9, 9)) < 1e-12 and rel(pois(9, 9), 0.1318, 0.002))

# ===== 入口テスト =====
H1 = np.array([[1, 1j], [-1j, 1]])
ev1, vec1 = np.linalg.eigh(H1)
check("入口1(1) エルミートで固有値 0, 2", np.allclose(H1, H1.conj().T) and np.allclose(ev1, [0, 2]))
u0 = np.array([1, 1j]) / sqrt(2); u2 = np.array([1, -1j]) / sqrt(2)
check("入口1(2) 固有ベクトル (1,i)/√2, (1,−i)/√2 が直交", np.allclose(H1 @ u0, 0) and np.allclose(H1 @ u2, 2 * u2) and abs(np.vdot(u0, u2)) < 1e-12)
z1 = np.array([1, 1j]); w1 = np.array([1, 2])
check("入口1(3) ⟨z,w⟩ = 1−2i、⟨w,z⟩ = 1+2i", abs(np.vdot(z1, w1) - (1 - 2j)) < 1e-12 and abs(np.vdot(w1, z1) - (1 + 2j)) < 1e-12)
from scipy.linalg import expm
A2 = np.array([[0, 1], [1, 0]]); th2 = 0.73
U2 = expm(1j * th2 * A2)
check("入口2(1)(2)(3) e^{iθA} = cosθ I + i sinθ A、ユニタリ、(1,0) → (cosθ, i sinθ)", np.allclose(U2, math.cos(th2) * np.eye(2) + 1j * math.sin(th2) * A2) and np.allclose(U2.conj().T @ U2, np.eye(2)) and np.allclose(U2 @ [1, 0], [math.cos(th2), 1j * math.sin(th2)]))
xs = sp.symbols('x', real=True); ks = sp.symbols('k', real=True)
check("入口3(1) ∫(x²+1)δ(2x−4)dx = 5/2", sp.integrate((xs**2 + 1) * sp.DiracDelta(2 * xs - 4), (xs, -sp.oo, sp.oo)) == sp.Rational(5, 2))
ft1 = sp.integrate(sp.exp(-xs**2 / 2) * sp.exp(-sp.I * ks * xs), (xs, -sp.oo, sp.oo))
ft2 = sp.integrate(sp.exp(-xs**2 / 2) * sp.exp(2 * sp.I * xs) * sp.exp(-sp.I * ks * xs), (xs, -sp.oo, sp.oo))
check("入口3(2) FT[e^{−x²/2}] = √(2π)e^{−k²/2}、ずらしたもの √(2π)e^{−(k−2)²/2}", zero(ft1 - sp.sqrt(2 * sp.pi) * sp.exp(-ks**2 / 2)) and zero(ft2 - sp.sqrt(2 * sp.pi) * sp.exp(-(ks - 2)**2 / 2)))
X, P, M, W = sp.symbols('x p m omega', positive=True)
Hc = P**2 / (2 * M) + M * W**2 * X**2 / 2
pb = lambda f, g: sp.diff(f, X) * sp.diff(g, P) - sp.diff(f, P) * sp.diff(g, X)
check("入口4(1)(2) {x,H} = p/m、{p,H} = −mω²x、{x²,p} = 2x", zero(pb(X, Hc) - P / M) and zero(pb(P, Hc) + M * W**2 * X) and zero(pb(X**2, P) - 2 * X))
Ls = sp.symbols('L', positive=True)
check("入口4(3) sin(nπx/L) の直交（n=1,2,3）", all(sp.integrate(sp.sin(a * sp.pi * xs / Ls) * sp.sin(b * sp.pi * xs / Ls), (xs, 0, Ls)) == 0 for a in (1, 2, 3) for b in (1, 2, 3) if a != b))
lam = 3.7
check("入口5(3) ポアソン分布の和 1、期待値 λ", abs(sum(pois(lam, n) for n in range(80)) - 1) < 1e-12 and abs(sum(n * pois(lam, n) for n in range(80)) - lam) < 1e-10)
fx = sp.Function('f')
check("入口5(2) (x̂p̂ − p̂x̂)ψ = iℏψ", zero((X * (-sp.I * sp.Symbol('hbar') * sp.diff(fx(X), X)) - (-sp.I * sp.Symbol('hbar') * sp.diff(X * fx(X), X))) - sp.I * sp.Symbol('hbar') * fx(X)))

# ===== 到達テスト =====
# 1
u = sp.symbols('u', real=True)
psiT1 = sp.sin(sp.pi * xs / Ls) * (1 + sp.cos(sp.pi * xs / Ls))
phi = lambda n: sp.sqrt(2 / Ls) * sp.sin(n * sp.pi * xs / Ls)
nrm = sp.integrate(psiT1**2, (xs, 0, Ls))
cT1 = [sp.simplify(sp.integrate(phi(n) * psiT1, (xs, 0, Ls)) / sp.sqrt(nrm)) for n in (1, 2, 3)]
check("到達1(1) A² = 8/(5L)、係数 2/√5, 1/√5, 0", zero(1 / nrm - sp.Rational(8, 5) / Ls) and zero(cT1[0] - 2 / sp.sqrt(5)) and zero(cT1[1] - 1 / sp.sqrt(5)) and zero(cT1[2]))
check("到達1(2) ⟨E⟩ = 8E1/5", sp.Rational(4, 5) * 1 + sp.Rational(1, 5) * 4 == sp.Rational(8, 5))
PT1 = sp.integrate(psiT1**2, (xs, 0, Ls / 2)) / nrm
check("到達1(4) 左半分の確率 1/2 + 16/(15π) ≈ 0.84、∫φ1φ2 = 4/(3π)", zero(PT1 - (sp.Rational(1, 2) + 16 / (15 * sp.pi))) and abs(float(PT1) - 0.8395) < 0.0005 and zero(sp.integrate(phi(1) * phi(2), (xs, 0, Ls / 2)) - 4 / (3 * sp.pi)))
# 2
AT = np.array([[1, 0], [0, -1]]); BT = np.array([[0, 1], [1, 0]])
CT = AT @ BT - BT @ AT
check("到達2(1) [A,B] = [[0,2],[−2,0]]", np.allclose(CT, [[0, 2], [-2, 0]]))
pB = [abs(np.vdot(v, [1, 0]))**2 for v in (np.array([1, 1]) / sqrt(2), np.array([1, -1]) / sqrt(2))]
check("到達2(2) B のあと A で +1 の確率 1/2", abs(sum(pp * abs(np.vdot([1, 0], v))**2 for pp, v in zip(pB, (np.array([1, 1]) / sqrt(2), np.array([1, -1]) / sqrt(2)))) - 0.5) < 1e-12)
ps2 = np.array([1, 1j]) / sqrt(2)
ex = lambda Mx: np.vdot(ps2, Mx @ ps2)
sA = sqrt((ex(AT @ AT) - ex(AT)**2).real); sB = sqrt((ex(BT @ BT) - ex(BT)**2).real)
check("到達2(3) σA = σB = 1、⟨[A,B]⟩ = 2i、等号", abs(sA - 1) < 1e-12 and abs(sB - 1) < 1e-12 and abs(ex(CT) - 2j) < 1e-12)
# 3
E0s, Ds = 1.3, 0.4
HLR = np.array([[E0s, -Ds], [-Ds, E0s]]); DLR = np.diag([-1.0, 1.0])
S = np.array([[1, 1], [1, -1]]) / sqrt(2)  # 列が |+>, |->
check("到達3(2) D' = [[0,−1],[−1,0]]、H' = diag(E0−Δ, E0+Δ)", np.allclose(S.T @ DLR @ S, [[0, -1], [-1, 0]]) and np.allclose(S.T @ HLR @ S, np.diag([E0s - Ds, E0s + Ds])))
c3 = np.array([sqrt(3), 1]) / 2; cp = S.T @ c3
check("到達3(3) ⟨D⟩ = −1/2、⟨E⟩ = E0 − (√3/2)Δ（2つの基底で一致）", abs(c3 @ DLR @ c3 + 0.5) < 1e-12 and abs(c3 @ HLR @ c3 - (E0s - sqrt(3) / 2 * Ds)) < 1e-12 and abs(cp @ (S.T @ DLR @ S) @ cp + 0.5) < 1e-12 and abs(cp[0] * cp[1] - 0.25) < 1e-12 and abs(cp[0]**2 - cp[1]**2 - sqrt(3) / 2) < 1e-12)
# 4
D4 = 0.7
H3 = -D4 * (np.ones((3, 3)) - np.eye(3))
sv = np.ones(3) / sqrt(3)
check("到達4(1)(2) |s> は固有値 −2Δ、H = Δ1 − 3Δ|s><s|、Δ が2重", np.allclose(H3 @ sv, -2 * D4 * sv) and np.allclose(H3, D4 * np.eye(3) - 3 * D4 * np.outer(sv, sv)) and np.allclose(np.linalg.eigvalsh(H3), [-2 * D4, D4, D4]))
e1 = np.array([1.0, 0, 0]); Pp = np.eye(3) - np.outer(sv, sv)
post = Pp @ e1; post /= np.linalg.norm(post)
check("到達4(3) p(−2Δ) = 1/3、測った後 (2,−1,−1)/√6", abs((sv @ e1)**2 - 1 / 3) < 1e-12 and np.allclose(post, np.array([2, -1, -1]) / sqrt(6)))
okt = True
for t in np.linspace(0, 10, 23):
    Ut = expm(-1j * H3 * t)
    okt &= abs(abs(Ut[0, 0])**2 - (5 + 4 * math.cos(3 * D4 * t)) / 9) < 1e-10
check("到達4(4) P1(t) = (5 + 4cos(3Δt/ℏ))/9", okt)
# 5
kap = 1.3; hb = 1.0
phik = lambda q: quad(lambda x: math.sqrt(kap) * math.exp(-kap * abs(x)) * math.cos(q * x / hb), -60, 60, points=[0], limit=400)[0] / math.sqrt(2 * pi * hb)
ok5 = all(abs(phik(q)**2 - 2 * kap**3 * hb**3 / (pi * (hb**2 * kap**2 + q**2)**2)) < 1e-8 for q in (0.0, 0.5, 2.0, 5.0))
check("到達5(1) |<p|ψ>|² = 2κ³ℏ³/(π(ℏ²κ²+p²)²)", ok5)
check("到達5(2) 規格化 1、∫dp/(a²+p²)² = π/(2a³)", abs(quad(lambda q: 2 * kap**3 / (pi * (kap**2 + q**2)**2), -np.inf, np.inf)[0] - 1) < 1e-10 and abs(quad(lambda q: 1 / (kap**2 + q**2)**2, -np.inf, np.inf)[0] - pi / (2 * kap**3)) < 1e-10)
p2m = quad(lambda q: q**2 * 2 * kap**3 / (pi * (kap**2 + q**2)**2), -np.inf, np.inf)[0]
p2x = 2 * quad(lambda x: kap**3 * math.exp(-2 * kap * x), 0, np.inf)[0]
check("到達5(3) ⟨p²⟩ = ℏ²κ²（運動量表示と位置表示）", abs(p2m - kap**2) < 1e-8 and abs(p2x - kap**2) < 1e-10)
# 6
hb6 = sp.Symbol('hbar', positive=True); F6 = sp.Symbol('F', positive=True); m6 = sp.Symbol('m', positive=True)
g6 = sp.Function('g')(X)
pop = lambda q: -sp.I * hb6 * sp.diff(q, X)
Hop = lambda q: pop(pop(q)) / (2 * m6) - F6 * X * q
check("到達6(1) [x,p³] = 3iℏp²、[p,H] = iℏF（関数にかけて）", zero(X * pop(pop(pop(g6))) - pop(pop(pop(X * g6))) - 3 * sp.I * hb6 * pop(pop(g6))) and zero(pop(Hop(g6)) - Hop(pop(g6)) - sp.I * hb6 * F6 * g6))
Fs, ts, sig, p0 = sp.symbols('F t sigma p_0', positive=True)
mm = sp.Symbol('m', positive=True); hbs = sp.Symbol('hbar', positive=True)
sigp = hbs / (2 * sig)
var_t = sig**2 + ts**2 / mm**2 * (sigp**2 + p0**2) - (p0 * ts / mm)**2
check("到達6(3) σt² = σ²(1 + (ℏt/(2mσ²))²)（力によらない）", zero(var_t - sig**2 * (1 + (hbs * ts / (2 * mm * sig**2))**2)))
# 数値でも：ガウス波束を一様な力のもとで時間発展（分割演算子法）
Ng = 4096; Lg = 80.0
xg = (np.arange(Ng) - Ng / 2) * (Lg / Ng); kg = 2 * pi * np.fft.fftfreq(Ng, d=Lg / Ng)
s0, pz, F0, mz, T6 = 1.0, 0.8, 0.5, 1.0, 3.0
ps = (2 * pi * s0**2)**(-0.25) * np.exp(-xg**2 / (4 * s0**2) + 1j * pz * xg)
nst = 600; dt = T6 / nst
for _ in range(nst):
    ps = ps * np.exp(1j * F0 * xg * dt / 2)
    ps = np.fft.ifft(np.exp(-1j * kg**2 / (2 * mz) * dt) * np.fft.fft(ps))
    ps = ps * np.exp(1j * F0 * xg * dt / 2)
rho = abs(ps)**2; rho /= rho.sum()
mx = (xg * rho).sum(); sx = math.sqrt(((xg - mx)**2 * rho).sum())
check("到達6(3) 数値：中心 p0t/m + Ft²/(2m)、幅は自由な粒子と同じ", abs(mx - (pz * T6 / mz + F0 * T6**2 / (2 * mz))) < 1e-3 and abs(sx - s0 * math.sqrt(1 + (T6 / (2 * mz * s0**2))**2)) < 1e-3)
# 7
Nn7 = 40
a7 = np.diag(np.sqrt(np.arange(1, Nn7)), 1)
x7 = (a7 + a7.T) / sqrt(2)
check("到達7(1) <2|x²|0> = ℓ²/√2", abs((x7 @ x7)[2, 0] - 1 / sqrt(2)) < 1e-12)
Fq = 0.37  # ℏ = m = ω = 1
Hq = np.diag(np.arange(Nn7) + 0.5) - Fq * x7
evq = np.linalg.eigvalsh(Hq)[:5]
check("到達7(2) E'_n = (n+1/2)ℏω − F²/(2mω²)", np.allclose(evq, np.arange(5) + 0.5 - Fq**2 / 2, atol=1e-9))
gq = np.linalg.eigh(Hq)[1][:, 0]
check("到達7(3) 基底状態の ⟨x⟩ = F/(mω²)", abs(gq @ x7 @ gq - Fq) < 1e-9)
# 8
al8 = 2j
c8 = coh(al8, 60)
N8 = np.diag(np.arange(60))
mN = np.vdot(c8, N8 @ c8).real; vN = np.vdot(c8, N8 @ N8 @ c8).real - mN**2
check("到達8(1) ⟨N⟩ = 4、σn = 2、⟨E⟩ = 9ℏω/2", abs(mN - 4) < 1e-10 and abs(math.sqrt(vN) - 2) < 1e-10)
a60 = np.diag(np.sqrt(np.arange(1, 60)), 1); x60 = (a60 + a60.T) / sqrt(2); p60 = (a60 - a60.T) / (1j * sqrt(2))
ok8 = True
for t in (0.0, 0.4, 1.3):
    ct = coh(al8 * np.exp(-1j * t), 60)
    xm = np.vdot(ct, x60 @ ct).real; pm = np.vdot(ct, p60 @ ct).real
    sxx = math.sqrt(np.vdot(ct, x60 @ x60 @ ct).real - xm**2); spp = math.sqrt(np.vdot(ct, p60 @ p60 @ ct).real - pm**2)
    ok8 &= abs(xm - 2 * sqrt(2) * math.sin(t)) < 1e-9 and abs(pm - 2 * sqrt(2) * math.cos(t)) < 1e-9 and abs(sxx - 1 / sqrt(2)) < 1e-9 and abs(spp - 1 / sqrt(2)) < 1e-9
check("到達8(2)(3) ⟨x⟩ = 2√2ℓ sin ωt、⟨p⟩ = 2√2(ℏ/ℓ)cos ωt、σx = ℓ/√2、σp = ℏ/(√2ℓ)", ok8)
l8 = sqrt(HB / (1.0 * 1.0))
check("到達8(4) ℓ ≈ 1.03e-17 m、|α| ≈ 6.9e14、σx ≈ 7.3e-18 m、1/|α| ≈ 1.5e-15", rel(l8, 1.03e-17, 0.005) and rel(1.0e-2 / (sqrt(2) * l8), 6.9e14, 0.005) and rel(l8 / sqrt(2), 7.3e-18, 0.01) and rel(sqrt(2) * l8 / 1.0e-2, 1.45e-15, 0.01))

# ── 役7（書き手）が審査の申し送りから足した検算 ──
# 確認問題2.2(3)：交換しても確率まで同じとは限らない（反例）。L = 1、θ = 2πx
xr = np.linspace(0, 1, 40001)
ph1 = np.exp(2j * pi * xr)
chi2 = sqrt(2) * np.cos(4 * pi * xr)
psr = (ph1 + chi2) / sqrt(2)
psr_m = (np.exp(-2j * pi * xr) + chi2) / sqrt(2)              # ψ(−x)（リングでは x → 1 − x と同じ）
ev = (psr + psr_m) / 2
pplus = np.trapezoid(abs(ev)**2, xr)
evn = ev / sqrt(pplus)
pE1 = abs(np.trapezoid(np.exp(-2j * pi * xr) * evn, xr))**2 + abs(np.trapezoid(np.exp(2j * pi * xr) * evn, xr))**2
pE2 = abs(np.trapezoid(np.exp(-4j * pi * xr) * evn, xr))**2 + abs(np.trapezoid(np.exp(4j * pi * xr) * evn, xr))**2
check("2 確認問題2.2(3) 反例 (φ1 + √(2/L)cos(4πx/L))/√2：+1 の確率 3/4、そのあと E1・E2 が 1/3・2/3、結果を問わない平均は 1/2・1/2",
      abs(pplus - 0.75) < 1e-6 and abs(pE1 - 1 / 3) < 1e-6 and abs(pE2 - 2 / 3) < 1e-6
      and abs(0.75 * pE1 + 0.25 * 1.0 - 0.5) < 1e-6 and abs(0.75 * pE2 - 0.5) < 1e-6)
# 第5節：縮退した固有値への射影（射影の和）
okP = True
for _ in range(20):
    Q, _r = np.linalg.qr(rng.normal(size=(5, 5)) + 1j * rng.normal(size=(5, 5)))
    Pa = Q[:, :2] @ Q[:, :2].conj().T
    okP &= np.allclose(Pa @ Pa, Pa) and np.allclose(Pa.conj().T, Pa) and abs(np.trace(Pa).real - 2) < 1e-10
check("5 定義 縮退した固有値の射影 P_a = Σ_k |k⟩⟨k|：P_a² = P_a、エルミート、トレース = 縮退の数", okP)
# 第6節：⟨x|p̂|ψ⟩ = −iℏψ′(x)、⟨p|x̂|ψ⟩ = iℏ d⟨p|ψ⟩/dp（ℏ = 1、ガウス型、数値）
sg6, p06 = 0.7, 1.3
xg = np.linspace(-12, 12, 6001)
psg = (2 * pi * sg6**2)**(-0.25) * np.exp(-xg**2 / (4 * sg6**2)) * np.exp(1j * p06 * xg)
pg = np.linspace(-10, 12, 4401)
php = np.array([np.trapezoid(np.exp(-1j * pv * xg) * psg, xg) for pv in pg]) / sqrt(2 * pi)
ok6 = True
for x0 in (-0.8, 0.3, 1.1):
    lhs6 = np.trapezoid(pg * np.exp(1j * pg * x0) * php, pg) / sqrt(2 * pi)
    dps0 = np.interp(x0, xg, np.gradient(psg.real, xg)) + 1j * np.interp(x0, xg, np.gradient(psg.imag, xg))
    ok6 &= abs(lhs6 - (-1j) * dps0) < 1e-4
for p0v in (0.5, 1.3, 2.0):
    i0 = np.argmin(abs(pg - p0v))
    lhs6b = np.trapezoid(np.exp(-1j * pg[i0] * xg) * xg * psg, xg) / sqrt(2 * pi)
    rhs6b = 1j * (php[i0 + 1] - php[i0 - 1]) / (pg[i0 + 1] - pg[i0 - 1])
    ok6 &= abs(lhs6b - rhs6b) < 1e-4
check("6 式を読む・ステップ5 ⟨x|p̂|ψ⟩ = ∫p⟨x|p⟩⟨p|ψ⟩dp = −iℏψ′(x)、⟨p|x̂|ψ⟩ = iℏ d⟨p|ψ⟩/dp（ガウス型、数値）", ok6)
# 第6節 例題：σ_x = σ、σ_p = ℏ/(2σ)、σ_x σ_p = ℏ/2
mx6 = np.trapezoid(xg * abs(psg)**2, xg)
sx6 = sqrt(np.trapezoid((xg - mx6)**2 * abs(psg)**2, xg))
wp = abs(php)**2
mp6 = np.trapezoid(pg * wp, pg)
sp6 = sqrt(np.trapezoid((pg - mp6)**2 * wp, pg))
check("6 例題 ガウス型：σ_x = σ、⟨p⟩ = p0、σ_p = ℏ/(2σ)、σ_x σ_p = ℏ/2；|⟨p|ψ⟩|² の係数 √(2/π)σ/ℏ",
      abs(sx6 - sg6) < 1e-6 and abs(mp6 - p06) < 1e-6 and abs(sp6 - 1 / (2 * sg6)) < 1e-6 and abs(sx6 * sp6 - 0.5) < 1e-6
      and abs(wp.max() - sqrt(2 / pi) * sg6) < 1e-4)
# 第10節 例題：σ_E/⟨E⟩ = |α|/(|α|² + 1/2)
ok10 = True
for al_ in (0.8, 1.5 + 0.4j, 2.2):
    ca_ = coh(al_, Nn)
    En = np.arange(Nn) + 0.5                                     # ℏω = 1
    mE_ = np.sum(abs(ca_)**2 * En)
    sE_ = sqrt(np.sum(abs(ca_)**2 * En**2) - mE_**2)
    ok10 &= abs(sE_ / mE_ - abs(al_) / (abs(al_)**2 + 0.5)) < 1e-9
check("10 例題 σ_E/⟨E⟩ = |α|/(|α|² + 1/2)（大きな |α| で ≈ 1/|α|）", ok10)

print("すべて OK" if ok_all else "NG があります")
