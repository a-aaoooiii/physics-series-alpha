#!/usr/bin/env python3
"""問題集 第22巻「物質中の電磁場」基本1〜9 の検算（甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と数値
（表面の電荷や電流の足し合わせ、数値積分）で確かめる。書式は本編と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p22/checks/check_p22_kihon.py"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy import integrate

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(sp.sympify(a) - sp.sympify(b))) == 0


def close(a, b, tol=1e-6):
    return abs(float(a) - float(b)) <= tol * max(abs(float(b)), 1e-300)


def shown(exact, text):
    """解説に書いた丸めた値 text（"6.3e-4" の形でもよい）が、丸める前の値を同じけた数で丸めたものか"""
    v = Decimal(repr(float(exact)))
    t = Decimal(text)
    return v.quantize(t, rounding=ROUND_HALF_UP) == t


R_ = sp.Rational
pi = sp.pi
eps0 = 8.85e-12
mu0 = 1.26e-6
MU0 = 4e-7 * math.pi

# ── 基本1　となりの原子がいると、分極はどう変わるか ───────────────
a, r, E0, p, e0 = sp.symbols("a r E_0 p varepsilon_0", positive=True)
al = 4 * pi * e0 * a**3
par = sp.solve(sp.Eq(p, al * (E0 + 2 * p / (4 * pi * e0 * r**3))), p)[0]
per = sp.solve(sp.Eq(p, al * (E0 - p / (4 * pi * e0 * r**3))), p)[0]
check("基本1(2) (a) p = αE0/(1 − 2a³/r³)", eq(par, al * E0 / (1 - 2 * a**3 / r**3)))
check("基本1(2) (b) p = αE0/(1 + a³/r³)", eq(per, al * E0 / (1 + a**3 / r**3)))


def dipole_num(pos, d=1e-5):
    """x の向きの双極子（p = 1、4πε0 = 1）を、小さく離した ±q で作ったときの電場"""
    q = 1 / d
    out = np.zeros(3)
    for s in (1, -1):
        v = np.array(pos) - np.array([s * d / 2, 0, 0])
        out += s * q * v / np.linalg.norm(v) ** 3
    return out


check("基本1(1) 軸の上の電場は 2p/r³（同じ向き）、真横は −p/r³（逆向き）", np.allclose(dipole_num((2, 0, 0)), [2 / 8, 0, 0], atol=1e-6) and np.allclose(dipole_num((0, 2, 0)), [-1 / 8, 0, 0], atol=1e-6))
f1 = sp.simplify((par / (al * E0)).subs(r, 2 * a))
f2 = sp.simplify((per / (al * E0)).subs(r, 2 * a))
check("基本1(3) r = 2a で 4/3 倍、8/9 倍、比 3/2（分母 3/4、9/8）", f1 == R_(4, 3) and f2 == R_(8, 9) and f1 / f2 == R_(3, 2))
check("基本1(4) 3.3³ ≈ 35.9、0.38³ ≈ 0.0549", shown(3.3**3, "35.9") and shown(0.38**3, "0.0549"))
a3 = 1.64e-30
xg, xs = a3 / (3.3e-9) ** 3, a3 / (0.38e-9) ** 3
check("基本1(4) 気体 r³ ≈ 3.59e-26、2a³/r³ ≈ 9.1e-5", shown((3.3e-9) ** 3, "3.59e-26") and shown(2 * xg, "9.1e-5"))
check("基本1(4) 気体 (a) +0.009%、(b) −0.005%", shown((1 / (1 - 2 * xg) - 1) * 100, "0.009") and shown((1 / (1 + xg) - 1) * 100, "-0.005"))
check("基本1(4) 固体 r³ ≈ 5.49e-29、a³/r³ ≈ 0.0299、2a³/r³ ≈ 0.0598", shown((0.38e-9) ** 3, "5.49e-29") and shown(xs, "0.0299") and shown(2 * xs, "0.0598"))
check("基本1(4) 固体の倍率 1.064、0.971", shown(1 / (1 - 2 * xs), "1.064") and shown(1 / (1 + xs), "0.971"))
check("基本1(4) 固体 (a) +6.4%、(b) −2.9%", shown((1 / (1 - 2 * xs) - 1) * 100, "6.4") and shown((1 / (1 + xs) - 1) * 100, "-2.9"))
check("基本1(4) 気体の間隔 3.3 nm は 1 m³ に 2.7e25 個（0 ℃、1気圧）と合う", shown(2.7e25 ** (-1 / 3) * 1e9, "3.3"))
fcc = [np.array(v_, float) for v_ in ((s1 * (k_ != 0), (s1 if k_ == 0 else s2 * (k_ == 2)), s2 * (k_ != 2)) for k_ in range(3) for s1 in (1, -1) for s2 in (1, -1))]
check("基本1(4) どの向きにも同じように並ぶ結晶（面心立方。アルゴンの固体）では、いちばん近い12個の双極子の電場の和は 0", len({tuple(v_) for v_ in fcc}) == 12 and all(np.isclose(v_ @ v_, 2) for v_ in fcc) and np.allclose(sum(3 * v_ * v_[0] / 2**2.5 - np.array([1, 0, 0]) / 2**1.5 for v_ in fcc), 0))
check("基本1 確かめ（極限）r → ∞ で αE0", sp.limit(par, r, sp.oo) == al * E0 and sp.limit(per, r, sp.oo) == al * E0)
n = sp.symbols("n", integer=True, nonnegative=True)
check("基本1 確かめ 1 + 1/4 + 1/16 + … = 4/3、1 − 1/8 + 1/64 − … = 8/9", sp.summation(R_(1, 4) ** n, (n, 0, sp.oo)) == R_(4, 3) and sp.summation(R_(-1, 8) ** n, (n, 0, sp.oo)) == R_(8, 9))
u = 1.0
for _ in range(60):
    u = 1 + 2 * u / 8
check("基本1 確かめ くり返しの計算でも 4/3 に近づく", close(u, 4 / 3, 1e-12))
check("基本1 誤り 1回だけ数えると 5/4、7/8。5/4 を右辺に入れると 21/16", 1 + R_(1, 4) == R_(5, 4) and 1 - R_(1, 8) == R_(7, 8) and 1 + R_(1, 4) * R_(5, 4) == R_(21, 16))
check("基本1 誤り 固体の (a) は +6.0%、気体では差が見えない", shown(2 * xs * 100, "6.0") and shown(2 * xg * 100, "0.009"))
check("基本1 誤り (b) の符号を逆にすると 8/7", 1 / (1 - R_(1, 8)) == R_(8, 7))
z3 = float(sp.zeta(3))
la, lb = 1 / (1 - 4 * z3 / 8), 1 / (1 + 2 * z3 / 8)
check("基本1 もう一歩 1 + 1/2³ + 1/3³ + … ≈ 1.202", shown(z3, "1.202"))
check("基本1 もう一歩 長い列で約2.5倍、約0.77倍、比は約3.3", shown(la, "2.5") and shown(lb, "0.77") and shown(la / lb, "3.3"))
N = 401
G = np.zeros((N, N))
for i in range(N):
    for j in range(N):
        if i != j:
            G[i, j] = 1 / (8 * abs(i - j) ** 3)
one = np.ones(N)
check("基本1 もう一歩 401個の列を連立して解いた真ん中の値と合う", close(np.linalg.solve(np.eye(N) - 2 * G, one)[N // 2], la, 2e-3) and close(np.linalg.solve(np.eye(N) + G, one)[N // 2], lb, 1e-3))

# ── 基本2　穴のあいた球 ─────────────────────────────


def sphere_field(center, R, sgn, x, m=160):
    """一様な分極 sgn·e_z の球（ε0 = 1）の表面の電荷 sgn·cosθ が点 x につくる電場（数値積分）"""
    t, wt = np.polynomial.legendre.leggauss(m)
    ph = (np.arange(m) + 0.5) * 2 * np.pi / m
    T, PH = np.meshgrid(t, ph, indexing="ij")
    W = np.outer(wt, np.full(m, 2 * np.pi / m)) * R**2
    st = np.sqrt(1 - T**2)
    pts = np.stack([R * st * np.cos(PH), R * st * np.sin(PH), R * T], -1) + center
    dv = np.asarray(x) - pts
    dd = np.linalg.norm(dv, axis=-1)
    return ((sgn * T * W / dd**3)[..., None] * dv).sum((0, 1)) / (4 * np.pi)


cen = np.array([0.35, 0.0, 0.45]) / 1.6      # 図1 の位置（半径 1.6 と 0.65。P の向きを z にとる）
ah = 0.65 / 1.6
check("基本2 図1 の空洞は球の中に完全に入る", np.linalg.norm(cen) + ah < 1)
good = True
for off in ([0, 0, 0], [0.1, 0.05, -0.12], [-0.15, 0.1, 0.1]):
    x = cen + np.array(off)
    good &= np.abs(sphere_field(np.zeros(3), 1.0, 1, x) + sphere_field(cen, ah, -1, x)).max() < 1e-6
check("基本2(2) ずらした空洞の中の3点で、電場は 0", good)
check("基本2(2) 穴のない球の中は −P/(3ε0)", np.allclose(sphere_field(np.zeros(3), 1.0, 1, [0.1, 0.2, 0.3]), [0, 0, -1 / 3], atol=1e-6))
b_, a_ = 1.0, 0.4
far = sphere_field(np.zeros(3), b_, 1, [0, 0, 300.0]) + sphere_field(cen * 0.5, a_, -1, [0, 0, 300.0])
check("基本2(3) 遠くの電場から読んだ双極子モーメント (4π/3)(b³ − a³)P", close(far[2] * 4 * np.pi * 300.0**3 / 2, 4 * np.pi / 3 * (b_**3 - a_**3), 1e-2))


def disc_pair(z0, thick, rad):
    """半径 rad の円板の2つの面（右の壁 −1、左の壁 +1）が、軸の上の中央につくる電場（ε0 = 1）"""
    def one(sig, dz):   # 面から dz（符号つき）の点
        return sig / 2 * (np.sign(dz) - dz / np.hypot(dz, rad))
    return one(+1, thick / 2) + one(-1, -thick / 2)


check("基本2(4) うすい円板の中は +P/ε0（半径/厚さ = 1000 で数値）", close(disc_pair(0, 1e-3, 1.0), 1.0, 2e-3))
check("基本2(4) −1/3 + 1 = 2/3", -R_(1, 3) + 1 == R_(2, 3))
check("基本2 確かめ（極限）a → b で 0、a → 0 で穴のない球", eq((sp.Symbol("b") ** 3 - a**3).subs(a, sp.Symbol("b")), 0))
check("基本2 確かめ 円板の左の壁の跳び 2/3 − (−1/3) = 1、右の壁（−1）を越えると −1/3 にもどる", R_(2, 3) - R_(-1, 3) == 1 and R_(2, 3) - 1 == R_(-1, 3))
x = cen + np.array([0.05, 0.05, 0.0])
wrong = sphere_field(np.zeros(3), 1.0, 1, x) + sphere_field(cen, ah, +1, x)
check("基本2 誤り 壁の符号を逆にすると −2P/(3ε0)", np.allclose(wrong, [0, 0, -2 / 3], atol=1e-6))
er = sp.symbols("epsilon_r", positive=True)
C, K, R0 = sp.symbols("C K R", positive=True)
s_ = sp.solve([sp.Eq(-C * R0, -E0 * R0 + K / R0**2), sp.Eq(C, er * (E0 + 2 * K / R0**3))], [C, K], dict=True)[0]
check("基本2 もう一歩 線形な誘電体の球形の空洞 3ε_r E0/(2ε_r + 1)、ε_r = 4 で 4/3 倍", eq(s_[C], 3 * er * E0 / (2 * er + 1)) and s_[C].subs(er, 4) / E0 == R_(4, 3))

# ── 基本3　電荷を埋めこんだ板 ──────────────────────────
X, w, h, rf = sp.symbols("x w h rho_f", positive=True)
D1, D2 = rf * X, rf * w
k = 1 - 1 / er
check("基本3(1) P = (1 − 1/ε_r)D、ρ_b = −(1 − 1/ε_r)ρ_f", eq(-sp.diff(D1 - D1 / er, X), -k * rf) and sp.diff(D2 - D2 / er, X) == 0)
# すべての電荷（自由な電荷＋分極電荷）を1枚ずつの面として足した電場と比べる（ε_r = 4、h = 2w、w = ρ_f = ε0 = 1）
xs_ = np.linspace(-1, 1, 200001)
mid = (xs_[1:] + xs_[:-1]) / 2
dq = (1 - 0.75) * np.diff(xs_)


def E_all(x0):
    v = (dq * np.sign(x0 - mid)).sum() / 2
    return v + 0.75 * (np.sign(x0 - 2) + np.sign(x0 + 2)) / 2


check("基本3(2) ε0E：層の中 x/4、板の中 1/4、板の外 1（全電荷を足した数値）", all(close(E_all(x0), v, 1e-4) for x0, v in ((0.4, 0.1), (0.8, 0.2), (1.5, 0.25), (2.5, 1.0))))
check("基本3(2) 図2 の値：D(w) = 1、ε0E(w) = 1/4、面で4倍に跳ぶ", close(E_all(2.0001) / E_all(1.9999), 4, 1e-6))
check("基本3(3) 2つの面 +2(1 − 1/ε_r)ρ_f w と内部 −2(1 − 1/ε_r)ρ_f w で 0", eq(2 * k * rf * w - k * rf * 2 * w, 0))
check("基本3(3) 板の外の電場は、自由な電荷だけのとき（2wρ_f/2 = 1）と同じ", close(E_all(5.0), 1.0))
check("基本3 確かめ（極限）ε_r = 1 で分極電荷 0、ε_r → ∞ で面密度 ρ_f w、板の中の電場 0", k.subs(er, 1) == 0 and sp.limit(k * rf * w, er, sp.oo) == rf * w and sp.limit(D2 / er, er, sp.oo) == 0)
check("基本3 確かめ 跳び 1 − 1/4 = 3/4 は面密度（ε_r = 4）と一致", 1 - R_(1, 4) == k.subs(er, 4))
check("基本3 誤り 表面を忘れると合計は −3ρ_f w/2（ε_r = 4）", eq((-k * rf * 2 * w).subs(er, 4), -R_(3, 2) * rf * w))
ef = sp.Function("e")(X)
Df = sp.Function("D")(X)
check("基本3 もう一歩 誘電率が場所で変わると −D·∇(1 − 1/ε_r) が加わる", eq(-sp.diff((1 - 1 / ef) * Df, X), -(1 - 1 / ef) * sp.diff(Df, X) - Df * sp.diff(1 - 1 / ef, X)))

# ── 基本4　板を斜めに通り抜ける電場 ─────────────────────
En, Et = R_(4, 5), R_(3, 5)
check("基本4 手前の成分は 4/5 と 3/5 で、大きさ 1", En**2 + Et**2 == 1)
En2 = En / 4
check("基本4(1) 中の法線成分 1/5、接線成分 3/5、大きさ √10/5 ≈ 0.63", En2 == R_(1, 5) and eq(sp.sqrt(En2**2 + Et**2), sp.sqrt(10) / 5) and shown(math.sqrt(10) / 5, "0.63"))
check("基本4(1) tan は 3/4 と 3", Et / En == R_(3, 4) and Et / En2 == 3)
check("基本4(2) 分極電荷 ∓3/5、向こう側の法線成分 4/5", 3 * En2 == R_(3, 5) and 4 * En2 == En)
check("基本4(3) 法線成分 4/(5ε_r) → 0", sp.limit(En / er, er, sp.oo) == 0 and (En / er).subs(er, 4) == En2)
check("基本4 確かめ tan の比 4、4/5 − 3/5 = 1/5", (Et / En2) / (Et / En) == 4 and En - 3 * En2 == En2)
check("基本4 誤り 面から測った tan 4/3 → 16/3、法線成分 3.2E0", En / Et * 4 == R_(16, 3) and R_(16, 3) * Et == R_(16, 5))
T, d_ = 0.8, 0.4
check("基本4 図2 面での間隔：板の中へ続くのは4本に1本（法線成分の比 1/4）、傾き 3/4 と 3", En2 / En == R_(1, 4) and close(3 * T / d_, 6))
check("基本4 図2 左の −1.6 から入る線は、右の 0.8 から出る（どちらも −2.0 + 0.4k の上）", close(-1.6 + 3 * T, 0.8) and close((-1.6 + 2.0) / d_, 1) and close((0.8 + 2.0) / d_, 7))
check("基本4 図2 左の面で電荷のない所（k を4で割って1余る −1.6、0、1.6）は、どれも板の中へ続く。1.6 からの線は x = 0.2 で上の端 2.2 に出る", [round(-2.0 + d_ * k_, 6) for k_ in range(11) if k_ % 4 == 1] == [-1.6, 0.0, 1.6] and close((2.2 - 1.6) / 3, 0.2) and 0.2 < T)
check("基本4 もう一歩 (2/π)(ε_r − 1)t/L：ε_r = 4、t/L = 1/100 で約2%、ε_r = 1000 では1をこえる", shown(2 / math.pi * 3 / 100 * 100, "2") and 2 / math.pi * 999 / 100 > 1)
th, Lw = 0.01, 1.0
val = integrate.quad(lambda y: 2 * (Lw / 2) / (2 * math.pi * ((Lw / 2) ** 2 + y**2)), -th / 2, th / 2)[0]
check("基本4 もう一歩 端の面の電荷（面密度 1、ε0 = 1）が真ん中につくる電場 (2/π)t/L（数値積分）", close(val, 2 / math.pi * th / Lw, 1e-3))

# ── 基本5　板を引き抜く仕事 ─────────────────────────
Q = 4
UiA, UfA = R_(1, 2) * 4, R_(Q**2, 2)
check("基本5(1) V = 4V0、エネルギー 2 → 8、手の仕事 6", Q / 1 == 4 and UiA == 2 and UfA == 8 and UfA - UiA == 6)
dU, Wb = R_(1, 2) - 2, 1 * (1 - 4)
check("基本5(2) 変化 −3/2、電池 −3、手 +3/2", dU == -R_(3, 2) and Wb == -3 and dU - Wb == R_(3, 2))


def shoelace(ps):
    return abs(sum(p0[0] * p1[1] - p1[0] * p0[1] for p0, p1 in zip(ps, ps[1:] + ps[:1]))) / R_(2)


check("基本5(3) 三角形の面積 6 と 3/2（頂点の座標から）", shoelace([(0, 0), (1, 4), (4, 4)]) == 6 and shoelace([(0, 0), (1, 4), (1, 1)]) == R_(3, 2))
uu = sp.symbols("u", positive=True)
# 力 (dC/du)V²/2（C = (1+3u)C0）を、抜く道にそって積分する
WA = sp.integrate(R_(3, 2) * (4 / (1 + 3 * uu)) ** 2, (uu, 0, 1))
WB = sp.integrate(R_(3, 2) * 1, (uu, 0, 1))
check("基本5(4) 引きこむ力を道にそって積分しても 6 と 3/2、比 4", WA == 6 and WB == R_(3, 2) and WA / WB == 4)
check("基本5 確かめ（極限）W_A = ε_r(ε_r − 1)/2、W_B = (ε_r − 1)/2、比 ε_r、ε_r = 1 で 0", eq(er**2 / 2 - er / 2, er * (er - 1) / 2) and eq((R_(1, 2) - er / 2) - (1 - er), (er - 1) / 2))
check("基本5 確かめ ∫16/(1 + 3u)² du = (16/3)(1 − 1/4) = 4", sp.integrate(16 / (1 + 3 * uu) ** 2, (uu, 0, 1)) == 4 and R_(16, 3) * (1 - R_(1, 4)) == 4)
check("基本5 誤り 電池を忘れると −3/2、電池の仕事を半分にすると手の仕事 0", dU == -R_(3, 2) and dU - R_(1, 2) * (-3) == 0)
v = sp.symbols("v")
check("基本5 もう一歩 充電 2、放電 8、差 6", sp.integrate(v / 4, (v, 0, 4)) == 2 and sp.integrate(v, (v, 0, 4)) == 8)

# ── 基本6　回る帯電した球面と、磁石の球 ───────────────────


def shell_B(x, m=400):
    """面電流 K = sinθ e_φ（半径1、μ0 = 1）の球面が点 x につくる磁場（ビオ-サバールの数値積分）"""
    t, wt = np.polynomial.legendre.leggauss(m)
    ph = (np.arange(m) + 0.5) * 2 * np.pi / m
    Tt, PH = np.meshgrid(t, ph, indexing="ij")
    W = np.outer(wt, np.full(m, 2 * np.pi / m))
    st = np.sqrt(1 - Tt**2)
    pts = np.stack([st * np.cos(PH), st * np.sin(PH), Tt], -1)
    Kv = np.stack([-st * np.sin(PH), st * np.cos(PH), 0 * Tt], -1)
    dv = np.asarray(x) - pts
    dd = np.linalg.norm(dv, axis=-1)
    return ((W / dd**3)[..., None] * np.cross(Kv, dv)).sum((0, 1)) / (4 * np.pi)


check("基本6(2) 中の磁場は一様で (2/3)μ0σωR（2点、数値）", np.allclose(shell_B([0, 0, 0]), [0, 0, 2 / 3], atol=1e-8) and np.allclose(shell_B([0.3, 0.2, -0.4]), [0, 0, 2 / 3], atol=1e-6))
tt = sp.symbols("theta", positive=True)
S_, O_, RR = sp.symbols("sigma omega R", positive=True)
check("基本6(1) M e_z × n の大きさは M sinθ、向きは e_φ", sp.simplify(sp.Matrix([0, 0, 1]).cross(sp.Matrix([sp.sin(tt), 0, sp.cos(tt)])) - sp.Matrix([0, sp.sin(tt), 0])) == sp.zeros(3, 1))
mring = sp.integrate(S_ * O_ * RR * sp.sin(tt) * RR * pi * (RR * sp.sin(tt)) ** 2, (tt, 0, pi))
Qt = 4 * pi * RR**2 * S_
check("基本6(2) 磁気モーメント（輪の足し算）= (4πR³/3)σωR = QR²ω/3", eq(mring, R_(4, 3) * pi * RR**3 * S_ * O_ * RR) and eq(mring, Qt * RR**2 * O_ / 3))
check("基本6(3) H は +2/3 と 2/3 − 1 = −1/3", R_(2, 3) - 1 == -R_(1, 3))
sg = eps0 * 3.0e6
om = 2 * math.pi * 50
M6 = sg * om * 0.10
check("基本6(4) σ = 2.655e-5、ω ≈ 314", close(sg, 2.655e-5) and shown(om, "314") and shown(2.655e-5 * 314 * 0.10, "8.3e-4"))
check("基本6(4) σωR ≈ 8.3e-4 A/m、B ≈ 7.0e-10 T", shown(M6, "8.3e-4") and shown(2 / 3 * mu0 * M6, "7.0e-10") and shown(2 / 3 * mu0 * 8.3e-4, "7.0e-10"))
check("基本6(4) 磁石との比 1.2e9（約12億分の1）", shown(1.0e6 / M6 / 1e9, "1.2") and shown(1.0e6 / 8.3e-4 / 1e9, "1.2"))
check("基本6 確かめ 赤道の輪に集めると Qω/(2π)·πR² = QR²ω/2、1/3 < 1/2", eq(Qt * O_ / (2 * pi) * pi * RR**2, Qt * RR**2 * O_ / 2) and R_(1, 3) < R_(1, 2))
eqo = shell_B([1.03, 0, 0], 800)[2]
check("基本6 確かめ 赤道のすぐ外は −M/3（1.03R での数値 −(1/3)/1.03³）", close(eqo, -1 / 3 / 1.03**3, 1e-3))
check("基本6 確かめ 跳び：回る球面 2/3 + 1/3 = 1、磁石 −1/3 + 1/3 = 0", R_(2, 3) + R_(1, 3) == 1)
check("基本6 もう一歩 ωR = M/σ ≈ 3.8e10 m/s、光の速さの100倍をこえる", shown(1.0e6 / sg / 1e10, "3.8") and 1.0e6 / sg / 3.0e8 > 100)

# ── 基本7　輪の形の磁石 ─────────────────────────────
x_, y_, z_ = sp.symbols("x y z", real=True)
rr = sp.sqrt(x_**2 + y_**2)
Mv = (-y_ / rr, x_ / rr, 0)
rotz = sp.simplify(sp.diff(Mv[1], x_) - sp.diff(Mv[0], y_))
check("基本7(1) 直交座標の回転でも J_b = (M0/s)e_z", sp.simplify(rotz - 1 / rr) == 0)
check("基本7(4) div M = 0", sp.simplify(sp.diff(Mv[0], x_) + sp.diff(Mv[1], y_)) == 0)
es, ep, ez = sp.Matrix([1, 0, 0]), sp.Matrix([0, 1, 0]), sp.Matrix([0, 0, 1])
check("基本7 e_s × e_φ = e_z、e_φ × e_z = e_s", es.cross(ep) == ez and ep.cross(ez) == es)
check("基本7(1) 内側 +e_z、外側 −e_z、上 +e_s、下 −e_s", ep.cross(-es) == ez and ep.cross(es) == -ez and ep.cross(ez) == es and ep.cross(-ez) == -es)
s, bb, M0, S0 = sp.symbols("s b M_0 S", positive=True)
inner = 2 * pi * a * M0
bulk = lambda up: sp.integrate(M0 / s * 2 * pi * s, (s, a, up))
check("基本7(2) 上向き 2πaM0 + 2π(b − a)M0 = 2πbM0 = 下向き", eq(inner + bulk(bb), 2 * pi * bb * M0))
check("基本7(1) 上の面を外へ流れる電流 2πsM0 は、半径 s までの上向きの電流と等しい（たまらない）", eq(inner + bulk(S0), 2 * pi * S0 * M0))
check("基本7(3) B = μ0M0（円板を通る電流 2πsM0）", eq((inner + bulk(S0)) / (2 * pi * S0), M0))
check("基本7 誤り 内部を忘れると外に μ0(a − b)M0/s", eq((inner - 2 * pi * bb * M0) / (2 * pi * s), (a - bb) * M0 / s))
check("基本7 確かめ（極限）s → ∞ で内部の電流 M0/s → 0", sp.limit(M0 / s, s, sp.oo) == 0)
g, Hm, Hg = sp.symbols("g H_m H_g", real=True)
sol = sp.solve([sp.Eq(Hm * (2 * pi * s - g) + Hg * g, 0), sp.Eq(Hm + M0, Hg)], [Hm, Hg], dict=True)[0]
check("基本7 もう一歩 せまいすき間の磁場は μ0M0 に近い（1 − g/(2πs) 倍）", eq(sol[Hg], M0 * (1 - g / (2 * pi * s))) and sp.limit(sol[Hg], g, 0) == M0)

# ── 基本8　導体か誘電体かは、見る時間で決まる ───────────────
t = sp.symbols("t", positive=True)
e, sig = sp.symbols("epsilon sigma", positive=True)
fr = sp.Function("rho")
solr = sp.dsolve(sp.Eq(fr(t).diff(t), -sig / e * fr(t)), fr(t), ics={fr(0): 1}).rhs
check("基本8(1) ρ_f(t) = ρ_f(0)e^(−t/τ)、τ = ε/σ、t = τ で約37%", eq(solr, sp.exp(-t * sig / e)) and shown(math.exp(-1) * 100, "37"))
mats = {"ポリエチレン": (2.3, 1.0e-16, "2.0e5"), "窓ガラス": (7.0, 1.0e-12, "62"), "純水": (80, 5.5e-6, "1.3e-4"), "海水": (80, 4.0, "1.8e-10")}
tau = {m: k_[0] * eps0 / k_[1] for m, k_ in mats.items()}
for m, k_ in mats.items():
    check(f"基本8(2) {m} τ ≈ {k_[2]} s", shown(tau[m], k_[2]))
check("基本8(2) ポリエチレンは約2.4日（1日 8.64e4 s）", shown(tau["ポリエチレン"] / 86400, "2.4") and 86400 == 8.64e4)
check("基本8(3) 周期 1 s：純水・海水 ≪ 1 s ≪ 窓ガラス・ポリエチレン", tau["純水"] < 1e-3 and tau["海水"] < 1e-3 and tau["窓ガラス"] > 10 and tau["ポリエチレン"] > 10)
check("基本8(3) 周期 1 μs：海水だけが短い。純水の τ は周期の約130倍", tau["海水"] < 1e-9 and shown(round(tau["純水"] / 1e-6, -1), "130"))
check("基本8(3) 電流の比 σ/(εω) でも同じ分け方（導体の側 > 100、誘電体の側 < 0.01）", all((T_ / (2 * math.pi * tau[m]) > 100) == c_ and (c_ or T_ / (2 * math.pi * tau[m]) < 0.01) for T_, m, c_ in ((1, "純水", True), (1, "海水", True), (1, "窓ガラス", False), (1, "ポリエチレン", False), (1e-6, "海水", True), (1e-6, "純水", False), (1e-6, "窓ガラス", False), (1e-6, "ポリエチレン", False))))
fs = 4.0 / (2 * math.pi * 80 * eps0)
check("基本8(4) 海水 f = σ/(2πε) ≈ 9.0e8 Hz", shown(fs / 1e8, "9.0"))
wt = np.linspace(0, 2 * np.pi, 100001)
check("基本8(4) その振動数で、σE と ∂D/∂t の振幅が等しい（数値微分）", close(np.abs(np.gradient(80 * eps0 * np.cos(wt), wt / (2 * math.pi * fs))).max(), 4.0, 1e-4))
check("基本8 図1 の点の位置（log10 τ = 5.309、1.792、−3.890、−9.752）", all(abs(math.log10(tau[m]) - v_) < 6e-4 for m, v_ in (("ポリエチレン", 5.309), ("窓ガラス", 1.792), ("純水", -3.890), ("海水", -9.752))))
A_, dd_ = sp.symbols("A d", positive=True)
check("基本8 確かめ RC = (d/(σA))(εA/d) = ε/σ", eq(dd_ / (sig * A_) * e * A_ / dd_, e / sig))
check("基本8 誤り ε0 のままだと純水 1.6e-6 s（1/80）", shown(eps0 / 5.5e-6, "1.6e-6") and close(tau["純水"] / (eps0 / 5.5e-6), 80))
check("基本8 誤り σ/ε ≈ 5.6e9 rad/s、正しい周期 2πτ ≈ 1.1e-9 s", shown(4.0 / (80 * eps0) / 1e9, "5.6") and shown(2 * math.pi * tau["海水"], "1.1e-9"))

# ── 基本9　コイルに鉄を入れる ─────────────────────────
nI = 1000 * 0.50
Bair, Bfe = mu0 * nI, 1000 * mu0 * nI
check("基本9(1) H = 500 A/m、空気 6.3e-4 T、鉄 0.63 T（μ0 = 4πe-7 でも同じ）", nI == 500 and shown(Bair, "6.3e-4") and shown(Bfe, "0.63") and shown(MU0 * nI, "6.3e-4") and shown(1000 * MU0 * nI, "0.63"))
Kb = 999 * nI
check("基本9(2) 磁化電流 4.995e5 ≈ 5.0e5 A/m", close(Kb, 4.995e5) and shown(Kb / 1e5, "5.0"))
check("基本9(2) μ0K_b ≈ 0.629 T = 跳び 0.63 − 0.00063", shown(mu0 * Kb, "0.629") and shown(0.63 - 6.3e-4, "0.629") and close(mu0 * Kb, Bfe - Bair))
check("基本9(3) 管の空洞：μ0(nI + M − M) = 6.3e-4 T、鉄の中 μ0(nI + M) = 0.63 T、すき間 6.3e-4 T", shown(mu0 * (nI + Kb - Kb), "6.3e-4") and shown(mu0 * (nI + Kb), "0.63"))
check("基本9 確かめ 500 + 4.995e5 = 5.0e5 A/m、μ0 倍で 0.63 T", nI + Kb == 5.0e5 and shown(mu0 * 5.0e5, "0.63"))
check("基本9 誤り 空気で B = 0.63 T なら H = 5.0e5 A/m（nI の1000倍）", close(0.63 / mu0, 5.0e5) and close(0.63 / mu0 / nI, 1000))
# もう一歩：軸に垂直な磁場をかけた長い管（内側の半径 a/2、外側 a、μ_r = 1000）の空洞の磁場。r cosφ と cosφ/r を4つの境界条件でつなぐ
mr, q_ = 1000.0, 0.5
Mx = np.array([[q_, -q_, -1 / q_, 0], [1, -mr, mr / q_**2, 0], [0, 1, 1, -1], [0, mr, -mr, 1]])
hx = np.linalg.solve(Mx, [0, 0, 1, 1])
check("基本9 もう一歩 軸に垂直な磁場なら、空洞の磁場は外の1/100より弱い（約0.005倍、式 4μ_r/((μ_r+1)² − (μ_r−1)²/4) とも一致）", close(hx[0], 4 * mr / ((mr + 1) ** 2 - (mr - 1) ** 2 / 4)) and hx[0] < 0.01)

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
