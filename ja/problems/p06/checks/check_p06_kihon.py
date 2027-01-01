#!/usr/bin/env python3
"""問題集 第6巻「惑星の軌道」基本1〜10 の検算（甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と、
運動を小さな時間の刻みで追う計算・数値積分（数値）で確かめる。書式は本編の check_v01.py と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p06/checks/check_p06_kihon.py"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq

pi = math.pi
ok_all = True


def check(name, *conds):
    global ok_all
    good = all(bool(c) for c in conds)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


def near(a, b, rel=1e-6):
    return abs(float(a) - float(b)) <= rel * max(1e-300, abs(float(b)))


def shown(exact, text):
    """≈ の右に書いた値 text（"2.5e3" のような文字列）が、丸める前の値 exact を同じけた数で四捨五入したものか"""
    t = Decimal(text)
    q = Decimal(1).scaleb(t.as_tuple().exponent)
    return Decimal(repr(float(exact))).quantize(q, rounding=ROUND_HALF_UP) == t


G, g, RE = 6.67e-11, 9.8, 6.37e6
GME = g * RE**2


def orbit(f, r0, v0, tmax, n=4001):
    """平面の運動 r'' = f(r) r̂（f は 1 kg あたりの力）を小さな刻みで追う"""
    def rhs(t, s):
        r = math.hypot(s[0], s[1])
        a = f(r) / r
        return [s[2], s[3], a * s[0], a * s[1]]
    return solve_ivp(rhs, (0, tmax), [*r0, *v0], method="DOP853", rtol=1e-10, atol=1e-12, t_eval=np.linspace(0, tmax, n))


# ── 基本1　浮くのはなぜか ─────────────────────────────
check("基本1(1) 1/1.21 ≈ 0.83 倍", shown(1 / 1.21, "0.83"), near(1.1**2, 1.21))
m, Ms, GM, r, N, aA, as_ = sp.symbols("m M_s GM r N a_A a_s", positive=True)
Nr, a = sp.symbols("N a", real=True)
eqA = sp.Eq(m * a, GM * m / r**2 - Nr)
eqS = sp.Eq(Ms * a, GM * Ms / r**2 + Nr)
s1 = sp.solve([eqA, eqS], [Nr, a], dict=True)
check("基本1(2) 同じ加速度で動くなら N = 0、a = GM/r²（A と衛星の運動方程式を連立）", len(s1) == 1, s1[0][Nr] == 0, zero(s1[0][a] - GM / r**2))
check("基本1(2) 差 (GM/r² + N/M_s) − (GM/r² − N/m) = N(1/m + 1/M_s)",
      zero((GM / r**2 + Nr / Ms) - (GM / r**2 - Nr / m) - Nr * (1 / m + 1 / Ms)))
check("基本1(2) 塔の上（a = 0）では N = GMm/r² = mg/1.21 ≈ 0.83 mg", zero(sp.solve(eqA.subs(a, 0), Nr)[0] - GM * m / r**2), shown(1 / 1.1**2, "0.83"))


def shell_force(A, q):
    """半径 A、質量1（GMm = 1）の薄い殻が、中心から q の点におよぼす中心向きの力（輪に分けた和）"""
    th = (np.arange(40000) + 0.5) * pi / 40000
    l2 = q * q + A * A - 2 * A * q * np.cos(th)
    return float(np.sum(0.5 * np.sin(th) * (q - A * np.cos(th)) / l2**1.5) * pi / 40000)


check("基本1(3) 空洞の中の点（中心から 0、0.3、0.9）で、外側の殻からの引力は0",
      all(abs(shell_force(A, q)) < 1e-6 for A in (1.0, 1.4, 2.0) for q in (1e-9, 0.3, 0.9)))
check("基本1(1) 殻の外では質点と同じ 1/r²（数値）", near(shell_force(1.0, 1.1), 1 / 1.21, 1e-5))
check("基本1 確かめ（極限）r = R でも N = 0 のまま（連立の解は r によらない）", s1[0][Nr].subs(r, 1) == 0)
aS = g / 1.21
rS = 1.1 * RE
check("基本1 確かめ（数値）加速度 8.1 m/s²、r ≈ 7.0×10⁶ m、速さ ≈ 7.5×10³ m/s", shown(aS, "8.1"), shown(rS, "7.0e6"), shown(math.sqrt(aS * rS), "7.5e3"))
check("基本1 誤り1 高さ 0.1R を入れると 1/0.1² = 100 倍（地表より強い）", near(1 / 0.1**2, 100), 100 > 1)
# もう一歩：ずれた空洞の中の引力は一様（球を引き算。乱数の点で、一様な球の要素を足した力と比べる代わりに、式と差分で確かめる）
rho, Rb = 1.0, 2.0
cav = np.array([0.6, 0.2, 0.0])
rng = np.random.default_rng(6)


def ball(p, cen, rad):  # 一様な球（Gρ = 1）が点 p におよぼす力（1 kg あたり）
    d = p - cen
    R_ = np.linalg.norm(d)
    return -(4 / 3) * pi * d * (min(R_, rad) ** 3 / R_**3)


fs = []
for _ in range(20):
    u = rng.normal(size=3)
    p = cav + 0.7 * rng.random() * u / np.linalg.norm(u)
    fs.append(ball(p, np.zeros(3), Rb) - ball(p, cav, 0.8))
fs = np.array(fs)
check("基本1 もう一歩 中心のずれた空洞では、どこでも同じ引力 −(4/3)πGρ a（空洞の中心から天体の中心への向き）", np.allclose(fs, -(4 / 3) * pi * cav, atol=1e-12))

# ── 基本2　トンネルを落ちる物体と、地表すれすれの衛星 ─────────
w2 = math.sqrt(g / RE)
T2 = pi / w2
check("基本2(1) R/g = 65×10⁴ s²、√65 ≈ 8.06、√(R/g) ≈ 8.06×10² s", near(RE / g, 65e4), shown(math.sqrt(65), "8.06"), shown(math.sqrt(RE / g), "806"))
check("基本2(1) π√(R/g) ≈ 2.5×10³ s ≈ 42 分、速さ √(gR) ≈ 7.9×10³ m/s", shown(T2, "2.5e3"), shown(T2 / 60, "42"), shown(math.sqrt(g * RE), "7.9e3"))
sat = orbit(lambda q: -GME / q**2, (RE, 0), (0, math.sqrt(g * RE)), T2)
tun = solve_ivp(lambda t, s: [s[1], -(g / RE) * s[0]], (0, T2), [RE, 0], rtol=1e-11, atol=1e-6, t_eval=sat.t)
check("基本2(1) 数値：衛星の x 座標と物体1の x 座標がいつも等しい（ずれ < 10⁻⁶ R）", np.max(np.abs(sat.y[0] - tun.y[0])) < 1e-6 * RE)
check("基本2(1) 数値：π√(R/g) で衛星は半周、物体1は x = −R で止まる", near(sat.y[0][-1], -RE, 1e-6), near(tun.y[0][-1], -RE, 1e-6), abs(tun.y[1][-1]) < 1e-2)
t, R, gg, h, s = sp.symbols("t R g h s", positive=True)
xs = R * sp.cos(sp.sqrt(gg / R) * t)
check("基本2(1) x = R cos ωt は x'' = −(g/R)x、x(0) = R、x'(0) = 0", zero(sp.diff(xs, t, 2) + gg / R * xs), xs.subs(t, 0) == R, sp.diff(xs, t).subs(t, 0) == 0)
check("基本2(2) 沿った成分 −(mg/R) r·(s/r) = −(mg/R)s（h によらない）、r = √(h² + s²)", zero(-(m * gg / R) * sp.sqrt(h**2 + s**2) * s / sp.sqrt(h**2 + s**2) + m * gg / R * s))
for hh in (0.0, 0.6, 0.95):
    S = math.sqrt(1 - hh**2) * RE

    def rhs(tt, y, hh=hh):
        d = math.hypot(hh * RE, y[0])
        return [y[1], -(g / RE) * d * (y[0] / d if d else 0)]
    ev = lambda tt, y: y[1] if tt > 1 else -1.0
    ev.terminal = True
    q = solve_ivp(rhs, (0, 5000), [S, 0], events=ev, rtol=1e-10, atol=1e-6)
    check("基本2(2) 数値：h = %.2fR のトンネルでも、反対側まで %.1f 分" % (hh, q.t[-1] / 60), near(q.t[-1], T2, 1e-5), near(q.y[0][-1], -S, 1e-5))
check("基本2(3) h = 0.6R で S = 0.8R、力 0.8mg、余弦 1, 1/2, −1/2, −1、時刻 14・28・42 分", near(math.sqrt(1 - 0.36), 0.8), all(near(math.cos(math.radians(60 * k)), v) for k, v in enumerate((1, .5, -.5, -1))), shown(T2 / 180, "14"), shown(T2 / 90, "28"))
check("基本2 確かめ 半周の長さ 2.0×10⁷ m、割って 2.5×10³ s", shown(pi * RE, "2.0e7"), shown(pi * RE / math.sqrt(g * RE), "2.5e3"))
check("基本2 誤り1 一定の g なら O まで 19 分、衛星が真上に来るのは 21 分", shown(math.sqrt(2 * RE / g) / 60, "19"), shown(T2 / 120, "21"))
check("基本2 誤り2 s = 0 でも (mg/R)h ≠ 0 が残る", (m * gg / R * sp.sqrt(h**2 + s**2)).subs(s, 0) == m * gg / R * h)
Gs, rh = sp.symbols("G rho", positive=True)
gr = Gs * sp.Rational(4, 3) * sp.pi * R**3 * rh / R**2
check("基本2 もう一歩 π√(R/g) = √(3π/(4Gρ))（R が消える）", zero(sp.simplify((sp.pi * sp.sqrt(R / gr)) ** 2 - 3 * sp.pi / (4 * Gs * rh))))

# ── 基本3　脱出速度をこえた分 ───────────────────────────
v0, ve, eps = sp.symbols("v0 ve epsilon", positive=True)
vinf = sp.sqrt(v0**2 - ve**2)
check("基本3(1) (1/2)v0² − (1/2)ve² = (1/2)v∞²", zero(v0**2 / 2 - ve**2 / 2 - vinf**2 / 2))
# 数値：地球から 1.25 v_esc で打ち出し、遠く（10⁴ R）までの速さを追う（斜め 40°）
ves = math.sqrt(2 * g * RE)
fa = solve_ivp(lambda tt, y: [y[2], y[3], *(-GME * np.array(y[:2]) / math.hypot(y[0], y[1]) ** 3)], (0, 1e4 * RE / (0.75 * ves)), [RE, 0, 1.25 * ves * math.cos(0.7), 1.25 * ves * math.sin(0.7)], method="DOP853", rtol=1e-10, atol=1e-3)
check("基本3(2) 数値：1.25 v_esc で打ち出すと、遠くで 0.75 v_esc（向きによらない）", near(math.hypot(fa.y[2][-1], fa.y[3][-1]) / ves, 0.75, 3e-4))
check("基本3(2) √(25/16 − 1) = 3/4、14.0 km/s → 8.4 km/s、v_esc ≈ 11.2 km/s", sp.sqrt(sp.Rational(25, 16) - 1) == sp.Rational(3, 4), near(1.25 * 11.2, 14.0), near(0.75 * 11.2, 8.4), shown(ves / 1e3, "11.2"))
check("基本3(2) グラフの点 (1, 0)、(1.25, 0.75)、(2, √3 ≈ 1.73)、(1.02, 0.20)、v∞ < v0", shown(math.sqrt(3), "1.73"), shown(math.sqrt(1.02**2 - 1), "0.20"), all(math.sqrt(x * x - 1) < x for x in np.linspace(1, 9, 50)))
check("基本3(3) √((1+ε)² − 1) → √(2ε)（比の極限が1）、ε = 0.02 で 0.20、運動エネルギーは約4%増", sp.limit(sp.sqrt((1 + eps) ** 2 - 1) / sp.sqrt(2 * eps), eps, 0) == 1, near(math.sqrt(0.04), 0.2), shown((1.02**2 - 1) * 100, "4"))
check("基本3 確かめ（極限）v0 = ve で 0、v0 → ∞ で v∞/v0 → 1", vinf.subs(v0, ve) == 0, sp.limit(sp.sqrt(v0**2 - 1) / v0, v0, sp.oo) == 1)
check("基本3 確かめ（数値）1.02² − 1 = 0.0404、√ ≈ 0.201、11.2² + 8.4² = 196 = 14.0²", near(1.02**2 - 1, 0.0404), shown(math.sqrt(0.0404), "0.201"), near(11.2**2 + 8.4**2, 196), near(14.0**2, 196))
check("基本3 誤り1 14.0 − 11.2 = 2.8、11.2² + 2.8² ≈ 133 ≠ 196", near(14.0 - 11.2, 2.8), shown(11.2**2 + 2.8**2, "133"))
check("基本3 誤り2 (1+ε)² を 1 + ε² とすると残りは ε = 2%（速さの引き算 v0 − ve = 0.02 ve と同じ）、本当は 1.0404", zero(sp.sqrt(1 + eps**2 - 1) - eps), near(1.02 - 1, 0.02), near(1.02**2, 1.0404))
check("基本3 もう一歩 √(v∞² + ve²) は ve 以上（v∞ → 0 で 11.2 km/s、およそ 11 km/s）", shown(ves / 1e3, "11"), math.sqrt(0**2 + ves**2) == ves)

# ── 基本4　ジャンプで飛び出せる小惑星 ─────────────────────
rho4 = 3.0e3
k4 = math.sqrt(8 * pi * G * rho4 / 3)
check("基本4(1) √(2GM/R) = R√(8πGρ/3)", zero(2 * Gs * sp.Rational(4, 3) * sp.pi * R**3 * rh / R - R**2 * 8 * sp.pi * Gs * rh / 3))
check("基本4 与えた値 8π/3 ≈ 8.38、√1.68 ≈ 1.30、√9.8 ≈ 3.13、√47 ≈ 6.86", shown(8 * pi / 3, "8.38"), shown(math.sqrt(1.68), "1.30"), shown(math.sqrt(9.8), "3.13"), shown(math.sqrt(47), "6.86"))
check("基本4(1) Gρ ≈ 2.00×10⁻⁷、8.38 × Gρ ≈ 1.68×10⁻⁶、比例の定数 ≈ 1.3×10⁻³ /s、1 km ごとに 1.3 m/s", shown(G * rho4 * 1e7, "2.00"), shown(8 * pi / 3 * G * rho4 * 1e6, "1.68"), shown(k4 * 1e3, "1.3"), shown(k4 * 1000, "1.3"))
v4 = math.sqrt(2 * g * 0.50)
check("基本4(2) 踏み切り √9.8 ≈ 3.13 m/s、R ≤ 2.4×10³ m（丸めた値で割っても同じ）", shown(v4, "3.13"), shown(v4 / k4 / 1e3, "2.4"), shown(3.13 / 1.3, "2.4"))
R4 = v4 / k4
for f_, want in ((0.9, True), (1.1, False)):
    RR = f_ * R4
    gm = G * 4 / 3 * pi * RR**3 * rho4
    E = v4**2 / 2 - gm / RR
    check("基本4(2) 数値：半径 %.1f 倍では 1 kg あたりの全エネルギーが%s" % (f_, "正（もどらない）" if want else "負（もどる）"), (E > 0) == want)
T4 = math.sqrt(3 * pi / (G * rho4))
check("基本4(3) 速さ v_esc/√2（約0.71倍）、T² = 3π/(Gρ)", zero((Gs * m / R) - (2 * Gs * m / R) / 2), shown(1 / math.sqrt(2), "0.71"), zero(4 * sp.pi**2 * R**3 / (Gs * sp.Rational(4, 3) * sp.pi * R**3 * rh) - 3 * sp.pi / (Gs * rh)))
check("基本4(3) 3π ≈ 9.42、T² ≈ 47×10⁶ s²、T ≈ 6.9×10³ s ≈ 1.9 時間", shown(3 * pi, "9.42"), shown(T4**2 / 1e6, "47"), shown(T4 / 1e3, "6.9"), shown(T4 / 3600, "1.9"))
gm = G * 4 / 3 * pi * 2400.0**3 * rho4
o4 = orbit(lambda q: -gm / q**2, (2400.0, 0), (0, math.sqrt(gm / 2400)), T4)
check("基本4(3) 数値：半径 2.4 km でも、1周は %.2f 時間" % (T4 / 3600), near(o4.y[0][-1], 2400, 1e-5), abs(o4.y[1][-1]) < 1)
check("基本4(3) 1周の長さ ÷ 速さ：2πR/(k4 R/√2) は R によらない", all(near(2 * pi * q / (k4 * q / math.sqrt(2)), T4, 1e-9) for q in (500, 2400, 1e6)))
kE = math.sqrt(8 * pi * G * 5.5e3 / 3)
check("基本4 確かめ（数値）地球 1.75×10⁻³ /s、v_esc ≈ 1.1×10⁴ m/s（平均の密度は約 5.5×10³ kg/m³）", shown(kE * 1e3, "1.75"), shown(kE * RE / 1e4, "1.1"), shown(GME / G / (4 / 3 * pi * RE**3) / 1e3, "5.5"))
gA = G * 4 / 3 * pi * 2400 * rho4
check("基本4 誤り1 重力の比 ≈ 1/4900、0.50 m × 比 ≈ 2.4 km あまり（半径と同じくらい）", shown(g / gA / 100, "49"), 2400 < 0.5 * g / gA < 2500)
check("基本4 誤り2 同じ天体なら T ∝ r^(3/2)、ここでは 2倍の半径で r³ も M も 8 倍", 2**3 == 8)
check("基本4 もう一歩 半径 500 m なら約 0.65 m/s", shown(k4 * 500, "0.65"))

# ── 基本5　離して止めておいた2つの星 ──────────────────────
mm, d, n = sp.symbols("m d n", positive=True)
mu = sp.simplify(2 * mm * mm / (2 * mm + mm))
vv = sp.sqrt(2 * (2 * Gs * mm**2 / (d / 2) - 2 * Gs * mm**2 / d) / mu)
check("基本5(2) μ = (2/3)m、v = √(6Gm/d)", zero(mu - sp.Rational(2, 3) * mm), zero(vv**2 - 6 * Gs * mm / d))


def two(tt, y):  # G = m = d = 1。x1（質量2）、x2（質量1）
    q = y[1] - y[0]
    return [y[2], y[3], 1 / q**2, -2 / q**2]


ev5 = lambda tt, y: (y[1] - y[0]) - 0.5
ev5.terminal = True
q5 = solve_ivp(two, (0, 5), [0, 1, 0, 0], rtol=1e-11, atol=1e-13, events=ev5)
x1, x2, u1, u2 = q5.y[:, -1]
check("基本5(1) 数値：重心は d/3 のまま（出会う位置）", near((2 * x1 + x2) / 3, 1 / 3, 1e-8))
check("基本5(2) 数値：相対 √6、星1 √(2/3)、星2 √(8/3)", near(u1 - u2, math.sqrt(6), 1e-7), near(u1, math.sqrt(2 / 3), 1e-7), near(-u2, math.sqrt(8 / 3), 1e-7))
check("基本5(2) √(6)/3 = √(2/3)、2√6/3 = √(8/3)", zero(sp.sqrt(6) / 3 - sp.sqrt(sp.Rational(2, 3))), zero(2 * sp.sqrt(6) / 3 - sp.sqrt(sp.Rational(8, 3))))
check("基本5(3) 星1を止めると √4、比 √1.5 ≈ 1.22", near(math.sqrt(4) / math.sqrt(8 / 3), math.sqrt(1.5)), shown(math.sqrt(1.5), "1.22"))
check("基本5(3) 運動エネルギー：星1 (2/3)、星2 (4/3)、和 2（Gm²/d の何倍か）、割合 1/3 と 2/3", near(0.5 * 2 * 2 / 3, 2 / 3), near(0.5 * 8 / 3, 4 / 3), near(2 / 3 + 4 / 3, 2))
ratio2 = sp.simplify(2 * Gs * n * mm * (1 / (d / 2) - 1 / d) / ((n / (n + 1)) ** 2 * 2 * Gs * (n + 1) * mm * (1 / (d / 2) - 1 / d)))
check("基本5 確かめ（極限）星1が n m なら、位置 d/(n+1)、比 √((n+1)/n)。n → ∞ で 0 と 1", zero(ratio2 - (n + 1) / n), sp.limit(1 / (n + 1), n, sp.oo) == 0, sp.limit(ratio2, n, sp.oo) == 1, zero(ratio2.subs(n, 2) - sp.Rational(3, 2)))
check("基本5 誤り1 星2は 2d/3、星1は d/3 動く（2倍）。真ん中 d/2 ≠ d/3", near(1 - 1 / 3, 2 * (1 / 3)))
check("基本5 誤り2 星2だけで (1/2)m·6Gm/d = 3Gm²/d > 2Gm²/d", 0.5 * 6 == 3, 3 > 2)
Tm = quad(lambda th: 2 * math.cos(th) ** 2, 0, pi / 2)[0] / math.sqrt(2 * 3)  # r = cos²θ の置きかえ（GM = 3、d = 1）
check("基本5 もう一歩 相対の加速度 3Gm/r²、出会うまで π√(d³/(24Gm))", near(1 + 2, 3), near(Tm, pi / math.sqrt(24), 1e-9))
ev5b = lambda tt, y: (y[1] - y[0]) - 1e-4
ev5b.terminal = True
q5b = solve_ivp(two, (0, 5), [0, 1, 0, 0], rtol=1e-10, atol=1e-12, events=ev5b)
check("基本5 もう一歩 数値：出会うまで %.4f ≈ π/√24 = %.4f" % (q5b.t[-1], pi / math.sqrt(24)), near(q5b.t[-1], pi / math.sqrt(24), 1e-4))

# ── 基本6　円の上の点を原点にとると ──────────────────────
w, Rc = sp.symbols("omega R", positive=True)
rr = 2 * Rc * sp.cos(w * t)
ph = w * t
vr, vp = sp.diff(rr, t), rr * sp.diff(ph, t)
ar = sp.diff(rr, t, 2) - rr * sp.diff(ph, t) ** 2
ap = 2 * sp.diff(rr, t) * sp.diff(ph, t) + rr * sp.diff(ph, t, 2)
check("基本6(1) 成分 −2Rω sin ωt、2Rω cos ωt、速さ 2Rω", zero(vr + 2 * Rc * w * sp.sin(w * t)), zero(vp - 2 * Rc * w * sp.cos(w * t)), zero(vr**2 + vp**2 - 4 * Rc**2 * w**2))
check("基本6(2) 成分 −4Rω² cos ωt、−4Rω² sin ωt、大きさ 4Rω²", zero(ar + 4 * Rc * w**2 * sp.cos(w * t)), zero(ap + 4 * Rc * w**2 * sp.sin(w * t)), zero(ar**2 + ap**2 - 16 * Rc**2 * w**4))
check("基本6(2) r²φ' = 4R²ω cos²ωt は一定でない、e_φ 成分が0になるのは t = 0 だけ", zero(rr**2 * w - 4 * Rc**2 * w * sp.cos(w * t) ** 2), sp.solveset(sp.sin(sp.Symbol("q")), sp.Symbol("q"), sp.Interval.open(-sp.pi / 2, sp.pi / 2)) == sp.FiniteSet(0))
X, Y = rr * sp.cos(ph), rr * sp.sin(ph)
check("基本6(3) x = R + R cos 2ωt、y = R sin 2ωt、(x − R)² + y² = R²", zero(sp.simplify(X - Rc - Rc * sp.cos(2 * w * t))), zero(sp.simplify(Y - Rc * sp.sin(2 * w * t))), sp.simplify((X - Rc) ** 2 + Y**2 - Rc**2) == 0)
q45 = sp.pi / (4 * w)
at = lambda e: sp.simplify(e.subs(t, q45))
check("基本6(3) φ = 45°：P(R, R)、速度 (−2Rω, 0)、加速度 (0, −4Rω²)（直交座標で微分）", zero(at(X) - Rc), zero(at(Y) - Rc), zero(at(sp.diff(X, t)) + 2 * Rc * w), zero(at(sp.diff(Y, t))), zero(at(sp.diff(X, t, 2))), zero(at(sp.diff(Y, t, 2)) + 4 * Rc * w**2))
check("基本6(3) φ = 45° の成分：r = √2R、∓√2Rω、−2√2Rω²（2つとも）", zero(at(rr) - sp.sqrt(2) * Rc), zero(at(vr) + sp.sqrt(2) * Rc * w), zero(at(vp) - sp.sqrt(2) * Rc * w), zero(at(ar) + 2 * sp.sqrt(2) * Rc * w**2), zero(at(ap) + 2 * sp.sqrt(2) * Rc * w**2))
check("基本6 加速度はいつも C を向く：a = −(2ω)²(P − C)", sp.simplify(sp.diff(X, t, 2) + 4 * w**2 * (X - Rc)) == 0, sp.simplify(sp.diff(Y, t, 2) + 4 * w**2 * Y) == 0)
check("基本6 確かめ C のまわり：R·2ω = 2Rω、R(2ω)² = 4Rω²。t = 0 で成分 (0, 2Rω)、(−4Rω², 0)、位置 2R", vr.subs(t, 0) == 0, zero(vp.subs(t, 0) - 2 * Rc * w), zero(ar.subs(t, 0) + 4 * Rc * w**2), ap.subs(t, 0) == 0, rr.subs(t, 0) == 2 * Rc)
check("基本6 誤り1 r'' だけなら t = 0 で 2Rω²（正しい 4Rω² の半分）", zero(sp.diff(rr, t, 2).subs(t, 0) + 2 * Rc * w**2))
check("基本6 誤り2 角速度 ω なら Rω²（4Rω² の 4分の1）", zero(Rc * w**2 * 4 - 4 * Rc * w**2))

# ── 基本7　力がなくても、近づけない ───────────────────────
b, V, k = sp.symbols("b v0 k", positive=True)
L7, E7 = m * V * b, m * V**2 / 2
U7 = L7**2 / (2 * m * r**2)
check("基本7(1) U_eff = E b²/r²、交わるのは r = b だけ", zero(U7 - E7 * b**2 / r**2), sp.solve(U7 - E7, r) == [b])
rl = sp.sqrt(b**2 + V**2 * t**2)
check("基本7(2) r' = v0²t/r、r'² = v0²(1 − b²/r²)、(1/2)mr'² = E − U_eff", zero(sp.diff(rl, t) - V**2 * t / rl), zero(sp.diff(rl, t) ** 2 - V**2 * (1 - b**2 / rl**2)), zero(m * sp.diff(rl, t) ** 2 / 2 - (E7 - U7.subs(r, rl))))
k7 = sp.Rational(3, 4) * m * V**2 * b
Ug = -k7 / r + U7
check("基本7(3) 交わるのは r = b/2 だけ、r² + (3/2)br − b² = (r − b/2)(r + 2b)、速さ 2v0", sp.solve(Ug - E7, r) == [b / 2], zero(r**2 + sp.Rational(3, 2) * b * r - b**2 - (r - b / 2) * (r + 2 * b)), zero(L7 / (m * b / 2) - 2 * V))
check("基本7(3) 途中：−(3/2)br + b² = r²（両辺に 2r²/(mv0²)）", zero((Ug - E7) * 2 * r**2 / (m * V**2) - (-sp.Rational(3, 2) * b * r + b**2 - r**2)))
# 数値：遠く（x = −4000b）から、v0 = b = 1、k/m = 3/4（−4 なら反発）で近づける
def closest(kk):
    x0 = -4000.0
    v_in = math.sqrt(1 + 2 * kk / math.hypot(x0, 1))  # 遠くでの速さが1になるように
    evc = lambda tt, y: y[0] * y[2] + y[1] * y[3]
    evc.terminal = True
    evc.direction = 1
    q = solve_ivp(lambda tt, y: [y[2], y[3], -kk * y[0] / math.hypot(y[0], y[1]) ** 3, -kk * y[1] / math.hypot(y[0], y[1]) ** 3], (0, 9000), [x0, 1 / v_in, v_in, 0], method="DOP853", rtol=1e-11, atol=1e-11, events=evc)
    return math.hypot(q.y[0][-1], q.y[1][-1]), math.hypot(q.y[2][-1], q.y[3][-1])


c1, c0, cm = closest(0.75), closest(0.0), closest(-0.75)
check("基本7(3) 数値：引力ありで最も近い距離 %.4f b、速さ %.4f v0" % c1, near(c1[0], 0.5, 2e-3), near(c1[1], 2, 2e-3))
check("基本7(2) 数値：力なしで %.4f b、速さ %.4f v0" % c0, near(c0[0], 1, 1e-6), near(c0[1], 1, 1e-6))
check("基本7 もう一歩 反発する力なら %.4f b = 2b、(r − 2b)(r + b/2) = r² − (3/2)br − b²" % cm[0], near(cm[0], 2, 2e-3), zero((r - 2 * b) * (r + b / 2) - (r**2 - sp.Rational(3, 2) * b * r - b**2)))
rmin = sp.solve(r**2 + 2 * k / (m * V**2) * r - b**2, r)
check("基本7 確かめ（極限）k → 0 で r = b", any(sp.limit(q, k, 0) == b for q in rmin), zero((-k / r + U7 - E7) * 2 * r**2 / (m * V**2) + (r**2 + 2 * k / (m * V**2) * r - b**2)))
check("基本7 確かめ（数値）2mv0² − (3/2)mv0² = (1/2)mv0²", zero(m * (2 * V) ** 2 / 2 - 2 * m * V**2), zero(-k7 / (b / 2) + sp.Rational(3, 2) * m * V**2), zero(2 - sp.Rational(3, 2) - sp.Rational(1, 2)))
check("基本7 誤り2 r = b では U_eff = (1/2 − 3/4)mv0² < E（まだ r' ≠ 0）", zero(Ug.subs(r, b) - (sp.Rational(1, 2) - sp.Rational(3, 4)) * m * V**2), sp.Rational(-1, 4) < sp.Rational(1, 2))

# ── 基本8　楕円の上の4つの点 ───────────────────────────
A8, e8 = sp.Integer(5), sp.Rational(3, 5)
b8, p8 = A8 * sp.sqrt(1 - e8**2), A8 * (1 - e8**2)
rf = lambda cc: p8 / (1 + e8 * cc)
check("基本8(1) b = 4d、p = 3.2d、ae = 3d", b8 == 4, p8 == sp.Rational(16, 5), A8 * e8 == 3)
check("基本8(1) 分母 1.6、1、0.64、0.4、距離 2d、3.2d、5d、8d", [1 + e8 * q for q in (1, 0, -e8, -1)] == [sp.Rational(8, 5), 1, sp.Rational(16, 25), sp.Rational(2, 5)], [rf(q) for q in (1, 0, -e8, -1)] == [2, sp.Rational(16, 5), 5, 8])
check("基本8(1) cos φ = −0.6 の点は F から横 −3d、縦 4d（C の真上、b と同じ高さ）", 5 * (-e8) == -3, 5 * sp.sqrt(1 - e8**2) == 4)
q8 = orbit(lambda q: -1 / q**2, (2.0, 0), (0, 2 / math.sqrt(5)), 2 * pi * 5**1.5, 200001)  # GM = 1、v_c = 1/√5、近点から 2v_c
rq = np.hypot(q8.y[0], q8.y[1])
vq = np.hypot(q8.y[2], q8.y[3]) * math.sqrt(5)
top = np.argmax(q8.y[1])
check("基本8(2) 数値：近点 2d から 2v_c で出すと、遠点 8d で v_c/2、いちばん高い点は (−3d, 4d) で v_c", near(rq.max(), 8, 1e-6), near(vq[rq.argmax()], 0.5, 1e-5), near(q8.y[0][top], -3, 1e-3), near(q8.y[1][top], 4, 1e-6), near(vq[top], 1, 1e-4))
check("基本8(2) 数値：いちばん高い点で、速度は長い軸と平行（縦の成分 0、−x の向き）", abs(q8.y[3][top]) < 1e-4, q8.y[2][top] < 0)
check("基本8(2) 数値：1周で元に戻る（周期 2π√(a³/GM)）", near(q8.y[0][-1], 2, 1e-5), abs(q8.y[1][-1]) < 1e-4)
check("基本8(2) v² = v_c²(10d/r − 1)：4、1、1/4", [sp.Rational(10, q) - 1 for q in (2, 5, 8)] == [4, 1, sp.Rational(1, 4)])
check("基本8(2) 角運動量 2·2 = 1·4 = (1/2)·8 = 4", 2 * 2 == 1 * 4 == sp.Rational(1, 2) * 8 == 4)
check("基本8 確かめ L = m v_c √(ap)、ap = 16d²", A8 * p8 == 16, sp.sqrt(A8 * p8) == 4)
ee = sp.symbols("e", positive=True)
check("基本8 確かめ（極限）e → 0 で b/a、p/a → 1、ae → 0", sp.limit(sp.sqrt(1 - ee**2), ee, 0) == 1, sp.limit(1 - ee**2, ee, 0) == 1)
check("基本8 誤り1 短軸の端で r を使うと 5 m v_c d（近点の 4 と合わない）", 1 * 5 == 5 != 4)
check("基本8 誤り2 φ = 90° の高さは 3.2d < 4d", p8 < b8)
check("基本8 もう一歩 (ae)² + b² = a²（どんな e でも）、r < a で v > v_c", zero((ee) ** 2 + (1 - ee**2) - 1), 2 / 0.9 - 1 > 1 > 2 / 1.1 - 1)

# ── 基本9　3つの軌道をくらべる ─────────────────────────
Q = sp.Rational


def ell(rn, rx):
    aa = (rn + rx) / 2
    e_ = (rx - rn) / (rx + rn)
    return aa, e_, aa * (1 - e_**2)


A9, B9, C9 = ell(Q(4), Q(4)), ell(Q(2), Q(6)), ell(Q(5, 2), Q(10))
check("基本9(1) (a, e, p)：A (4, 0, 4)、B (4, 1/2, 3)、C (6.25, 3/5, 4)", A9 == (4, 0, 4), B9 == (4, Q(1, 2), 3), C9 == (Q(25, 4), Q(3, 5), 4))
check("基本9(2) T：1 : 1 : 125/64 ≈ 1.95、|E|：1 : 1 : 16/25 = 0.64、L：1 : √3/2 : 1", (C9[0] / 4) == Q(25, 16), Q(25, 16) ** Q(3, 2) == Q(125, 64), shown(125 / 64, "1.95"), 4 / C9[0] == Q(16, 25), sp.sqrt(B9[2] / 4) == sp.sqrt(3) / 2, C9[2] == 4)


def run(rn, aa):  # GM = 1。近点 rn から出し、1周の時間（近点に戻るまで）、エネルギー、角運動量
    vn = math.sqrt(2 / rn - 1 / aa)
    evp = lambda tt, y: y[1]
    evp.direction = 1
    q = solve_ivp(lambda tt, y: [y[2], y[3], -y[0] / math.hypot(y[0], y[1]) ** 3, -y[1] / math.hypot(y[0], y[1]) ** 3], (0, 150), [rn, 0, 0, vn], method="DOP853", rtol=1e-11, atol=1e-12, events=evp)
    return [z for z in q.t_events[0] if z > 1][0], abs(vn**2 / 2 - 1 / rn), rn * vn


TA, TB, TC = run(4.0, 4.0), run(2.0, 4.0), run(2.5, 6.25)
check("基本9(2) 数値：周期の比 %.4f、%.4f" % (TB[0] / TA[0], TC[0] / TA[0]), near(TB[0], TA[0], 1e-6), near(TC[0] / TA[0], 125 / 64, 1e-6))
check("基本9(2) 数値：|E| の比 %.3f、%.3f、L の比 %.4f、%.4f" % (TB[1] / TA[1], TC[1] / TA[1], TB[2] / TA[2], TC[2] / TA[2]), near(TB[1], TA[1], 1e-9), near(TC[1] / TA[1], 0.64, 1e-9), near(TB[2] / TA[2], math.sqrt(3) / 2, 1e-9), near(TC[2], TA[2], 1e-9))
check("基本9(3) A と B は cos φ = −1/2（±120°）、A と C は cos φ = 0（±90°）で r = 4d", 3 / (1 + Q(1, 2) * Q(-1, 2)) == 4, 4 / (1 + Q(3, 5) * 0) == 4, sp.cos(2 * sp.pi / 3) == Q(-1, 2))
check("基本9(3) B と C は交わらない（図：B は C の内側）", all(3 / (1 + 0.5 * math.cos(q)) < 4 / (1 + 0.6 * math.cos(q)) for q in np.linspace(0, 2 * pi, 721)))
check("基本9(3) B：ae = 2d、b ≈ 3.5d。C：ae = 3.75d、b = 5d。交わる点は B の短軸の端（x = −2d）", B9[0] * B9[1] == 2, shown(4 * math.sqrt(3) / 2, "3.5"), C9[0] * C9[1] == Q(15, 4), C9[0] * Q(4, 5) == 5, 4 * Q(-1, 2) == -2)
check("基本9 確かめ（数値）b/(4d) = √3/2", zero(4 * sp.sqrt(1 - Q(1, 4)) / 4 - sp.sqrt(3) / 2))
check("基本9 確かめ（極限）近点 4−h、遠点 4+h で h → 0：a = 4、e → 0、p → 4", (lambda E_: E_[0] == 4 and sp.limit(E_[1], h, 0) == 0 and sp.limit(E_[2], h, 0) == 4)(ell(4 - h, 4 + h)))
check("基本9 誤り1 3/4 = 0.75 と √3/2 ≈ 0.87", shown(math.sqrt(3) / 2, "0.87"), 0.75 != 0.87)
check("基本9 誤り2 中心をそろえた円 x² + y² = 16 と楕円 x²/16 + y²/12 = 1 は (±4, 0) で触れるだけ", {(sp.simplify(q[0]), sp.simplify(q[1])) for q in sp.solve([sp.Symbol("x") ** 2 + sp.Symbol("y") ** 2 - 16, sp.Symbol("x") ** 2 / 16 + sp.Symbol("y") ** 2 / 12 - 1], [sp.Symbol("x"), sp.Symbol("y")])} == {(4, 0), (-4, 0)})
check("基本9 もう一歩 交わる点（r = 4d）での速さは A と B で同じ：√(2/4 − 1/4)", near(math.sqrt(2 / 4 - 1 / 4), math.sqrt(1 / 4)))

# ── 基本10　距離に反比例する引力 ───────────────────────
c, L = sp.symbols("c L", positive=True)
r1 = sp.symbols("r1", positive=True)
Ue = c * sp.log(r / r1) + L**2 / (2 * m * r**2)
r0 = L / sp.sqrt(m * c)
check("基本10(2) −dU/dr = −c/r、U_eff の最小は r0 = L/√(mc) だけ", zero(-sp.diff(c * sp.log(r / r1), r) + c / r), [sp.simplify(q - r0) for q in sp.solve(sp.diff(Ue, r), r)] == [0])
check("基本10(1) 円軌道の速さ √(c/m)（L/(m r0) と同じ、半径によらない）", zero(L / (m * r0) - sp.sqrt(c / m)))
check("基本10(2) r1 = r0 で U_eff = c(ln(r/r0) + r0²/(2r²))、谷の底は c/2、遠くで限りなく大きい", zero(Ue.subs(r1, r0) - c * (sp.log(r / r0) + r0**2 / (2 * r**2))), sp.simplify(Ue.subs(r1, r0).subs(r, r0) - c / 2) == 0, sp.limit(sp.log(r), r, sp.oo) == sp.oo)
d2 = sp.simplify(sp.diff(Ue, r, 2).subs(r, r0))
check("基本10(3) j/√2 = k（j² = 2k²）となる正の整数の組はない（√2 は整数の比で表せない。k ≦ 5000 でも確かめる）", sp.sqrt(2).is_rational is False, all(math.isqrt(2 * q * q) ** 2 != 2 * q * q for q in range(1, 5001)))
check("基本10 確かめ U_eff'' = −c/r² + 3L²/(mr⁴)、r0 で 2c/r0²、ω_r²/ω_φ² = 2", zero(sp.diff(Ue, r, 2) - (-c / r**2 + 3 * L**2 / (m * r**4))), zero(d2 - 2 * c / r0**2), zero(d2 / m / (c / (m * r0**2)) - 2))
check("基本10(3) 360°/√2 ≈ 255°、たりない分 105°、3つ目は 509°、1周と 149°", shown(360 / math.sqrt(2), "255"), shown(360 - 360 / math.sqrt(2), "105"), shown(720 / math.sqrt(2), "509"), shown(720 / math.sqrt(2) - 360, "149"), shown(math.sqrt(2), "1.414"))
for eta in (0.02, 0.05):
    q = orbit(lambda z: -1 / z, (1 - eta, 0), (0, 1 / (1 - eta)), 14, 140001)  # c = m = 1、L = 1、r0 = 1
    rq = np.hypot(q.y[0], q.y[1])
    pq = np.unwrap(np.arctan2(q.y[1], q.y[0]))
    ii = [i for i in range(1, len(rq) - 1) if rq[i] < rq[i - 1] and rq[i] <= rq[i + 1]]
    check("基本10(3) 数値：ずれ %d%% で、近点から次の近点まで %.1f°、3つ目まで %.1f°" % (100 * eta, math.degrees(pq[ii[0]]), math.degrees(pq[ii[1]])), abs(math.degrees(pq[ii[0]]) - 254.56) < 0.6, abs(math.degrees(pq[ii[1]]) - 509.1) < 1.2)
ue = lambda z: math.log(z) + 1 / (2 * z * z)
lo, hi = brentq(lambda z: ue(z) - 1.3, 0.2, 1), brentq(lambda z: ue(z) - 1.3, 1, 9)
check("基本10 図1：E = 1.3c の線は r = %.4f r0 と %.4f r0 で交わる（図の点 0.5011、3.5245）" % (lo, hi), abs(lo - 0.5011) < 1e-4, abs(hi - 3.5245) < 1e-4)
check("基本10 問題文・確かめ ω_r/ω_φ：1/r の引力（n = 1）で √2、万有引力（n = 2）で 1", all(zero((lambda nn: (nn * -1 + 3))(nn) - v) for nn, v in ((1, 2), (2, 1))))
nn = sp.symbols("nn", positive=True)
rn = sp.symbols("r_n", positive=True)
L2n = m * c * rn ** (3 - nn)  # 円軌道の条件 L²/(m r³) = c/rⁿ
d2n = -nn * c / rn ** (nn + 1) + 3 * L2n / (m * rn**4)
check("基本10 確かめ 一般の n：ω_r²/ω_φ² = 3 − n", sp.simplify(d2n / m / (L2n / (m**2 * rn**4)) - (3 - nn)) == 0)
check("基本10 誤り1 r から 2r までの仕事はどの r でも c ln 2", zero(sp.integrate(c / s, (s, r, 2 * r)) - c * sp.log(2)))
check("基本10 誤り2 360° × √2 ≈ 509° は1周（360°）より先（正しくは手前の 255°）", shown(360 * math.sqrt(2), "509"), 360 * math.sqrt(2) > 360 > 360 / math.sqrt(2), near(360 * math.sqrt(2), 2 * 360 / math.sqrt(2)))
check("基本10 もう一歩 速さが半径によらない円運動 v²/r = f/m なら f ∝ 1/r", zero(sp.sqrt(c / m) ** 2 * m / r - c / r))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
