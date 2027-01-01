#!/usr/bin/env python3
"""読み物第28巻「放射」の検算。本文の式と数値、図の曲線のもとの式と図に書いた数を、SymPy と数値で確かめる。
図の式は readers/r28/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r28/checks/check_r28.py   （各行が OK なら合格）"""
import cmath
import math
import pathlib
import re
import sys

import sympy as sp

HERE = pathlib.Path(__file__).resolve().parent.parent
ok_all = True
PI = math.pi
c = 2.99792458e8
eps0, mu0 = 8.8541878e-12, 1.25663706e-6
e, me = 1.602177e-19, 9.10938e-31


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(a, b, rel=0.01):
    return abs(float(a) - float(b)) <= rel * abs(float(b))


def zero(x):
    return sp.simplify(x) == 0


FIGS = (HERE / "figs.typ").read_text()
TXT = {f.stem: f.read_text() for f in HERE.glob("*.typ")}


def has(stem, *parts):
    return all(p in TXT[stem] for p in parts)


# ── はじめに・おわりに ───────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", FIGS))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])

# ── 第1章 ─────────────────────────────────────────
check("第1章月まで 3.84e8 m ÷ 3.00e8 = 1.28 s", near(3.84e8 / 3.00e8, 1.28, 1e-9) and has("ch1", "1.28 秒"))
check("第1章・図1.1 6 ns で 1.8 m、12 ns で 3.6 m、20 ns で 6.0 m", all(near(3e8 * t * 1e-9, d, 1e-9) for t, d in ((6, 1.8), (12, 3.6), (20, 6.0))))
check("第1章・図1.1 20 ns 後の波面の範囲は上下 √(6.0² − 3.6²) = 4.8 m", near(math.sqrt(6.0**2 - 3.6**2), 4.8, 1e-12) and "((0, 6, 1.8), (4.0, 12, 3.6), (8.9, 20, 6.0))" in FIGS)
check("第1章 0.3 m 遠いと 1 ns 古い", near(0.3 / 3e8, 1e-9, 1e-9))
r, t, th, k_, w, cc, p0, e0, a_ = sp.symbols("r t theta k omega c p_0 epsilon_0 a", positive=True)
q = sp.Function("q")
slope = sp.diff(q(t - r / cc) / r, r).doit()
u = sp.symbols("u")
qdot = sp.Subs(sp.diff(q(u), u), u, t - r / cc)
check("第1章遅れた値 q(t − r/c)/r の坂 = −q/r² − q̇/(rc)（電荷が増えていれば、外へ向かってさらに低くなる）", zero((slope + q(t - r / cc) / r**2 + qdot / (r * cc)).doit()))
check("第1章 50 Hz：1往復 0.020 s、波長 6000 km", near(1 / 50, 0.020, 1e-9) and near(3e8 / 50, 6.0e6, 1e-9))
check("第1章 5 m の部屋を横切る時間は約 17 ns、1往復のおよそ100万分の1", near(5 / 3e8, 17e-9, 0.03) and 0.5e-6 < (5 / 3e8) / 0.020 < 1.5e-6)
check("第1章携帯電話 1 GHz：波長 30 cm、5 m の部屋に波が 10 個以上", near(3e8 / 1e9, 0.30, 1e-9) and 5 / 0.30 > 10)
check("第1章・図1.3 原子 0.1 nm は光の波長 500 nm の数千分の1", 1000 < 500 / 0.1 < 10000)
check("図1.3 10 MHz の波長 30 m", near(3e8 / 1e7, 30, 1e-9) and "(30, [10 MHz の電波], [30 m])" in FIGS)

# ── 第2章 ─────────────────────────────────────────
d, f0, I0 = 0.50, 1.0e7, 2.0
lam, om = 3e8 / f0, 2 * PI * f0
check("第2章 10 MHz は1秒に1000万回、1往復 100 ns、波長 30 m、50 cm ≪ 30 m", near(1 / f0, 100e-9, 1e-9) and near(lam, 30, 1e-9) and d / lam < 0.02)
check("第2章距離の差の残り d/r：50 m で 1%、1 km で 0.05%", near(d / 50, 0.01, 1e-9) and near(d / 1000, 0.0005, 1e-9))
dt = d / 3e8
check("第2章遅れの差 0.50 m ÷ c = 約 1.7 ns = 1往復の60分の1", near(dt, 1.7e-9, 0.03) and near(dt * f0, 1 / 60, 1e-9))
check("第2章そのあいだの電荷の変化は最大で振れ幅の約 10%", near(2 * math.sin(om * dt / 2), 0.105, 0.01))
check("第2章・図2.2 2つの残りが同じになる距離 λ/2π = 約 4.8 m、そこで d/r = 2πd/λ", near(lam / (2 * PI), 4.8, 0.01) and near(d / (lam / (2 * PI)), 2 * PI * d / lam, 1e-12))
rest = lambda rr, thd: abs(cmath.exp(1j * om / 3e8 * -d * math.cos(math.radians(thd))) - (1 - d * math.cos(math.radians(thd)) / rr))  # 近い球 − 遠い球（1つの球の分を 1 とする）
check("第2章打ち消し残りは、真上なら 1 km でも 100 km でも約 10%（斜め 48° なら約 7%、真横では 0）", all(near(rest(rr, 0), 0.105, 0.01) for rr in (1e3, 1e5)) and near(rest(1e3, 48), 0.070, 0.01) and rest(1e3, 90) < 1e-9)
# φ：2つの点電荷の差から（θ 向き、d の1次）
dd = sp.symbols("d", positive=True)
Qf = sp.Function("Q")
g = lambda rr: Qf(t - rr / cc) / rr  # noqa: E731
first = -sp.cos(th) * sp.diff(g(r), r).doit()
target = sp.cos(th) * (Qf(t - r / cc) / r**2 + sp.Subs(sp.diff(Qf(u), u), u, t - r / cc) / (r * cc))
check("第2章 φ = cosθ/(4πε₀)·(p/r² + ṗ/(rc))（2つの球の差の1次）", zero((first - target).doit()))
# 放射場
P = sp.Function("p")
pr = P(t - r / cc)
Dn = lambda n: sp.diff(pr, t, n)  # noqa: E731
A0 = 1 / (4 * sp.pi * e0 * cc**2)
phi = sp.cos(th) / (4 * sp.pi * e0) * (pr / r**2 + Dn(1) / (r * cc))
Az = A0 * Dn(1) / r
Eth = -sp.diff(phi, th) / r + sp.diff(Az, t) * sp.sin(th)
Erad = -sp.diff(phi, r) - sp.diff(Az, t) * sp.cos(th)
Efull = sp.sin(th) / (4 * sp.pi * e0) * (pr / r**3 + Dn(1) / (r**2 * cc) + Dn(2) / (r * cc**2))
check("第2章 E_θ の 1/r の項は μ₀p̈ sinθ/(4πr)", zero((Eth - Efull).doit()))
check("第2章視線にそった電場 E_r に 1/r の項はない（φ の坂と A の変化が打ち消し合う）", zero(sp.limit(sp.expand((Erad.subs(P, sp.Lambda(u, sp.cos(w * u))).doit() * r).subs(t, 0) * 1), r, sp.oo)))
Bphi = -sp.diff(Az, r) * sp.sin(th)
check("第2章遠くでは B = E/c", zero(sp.expand((Bphi - A0 * sp.sin(th) * (Dn(1) / r**2 + Dn(2) / (r * cc))).doit())))
pp0 = I0 * d / om
E1km = 1e-7 * om**2 * pp0 / 1000
Est = pp0 / (4 * PI * eps0 * 1000**3)
check("第2章真横に 1 km で 6.3 mV/m（2.0 A、50 cm、10 MHz）", near(E1km, 6.3e-3, 0.005))
check("第2章揺れない双極子の電場は、その約4万分の1", 3.5e4 < E1km / Est < 4.6e4)
check("第2章 25 ns で知らせは 7.5 m", near(3e8 * 25e-9, 7.5, 1e-9))
check("図2.4 斜め 45° では sin45° = 約 0.7 倍", near(math.sin(PI / 4), 0.7, 0.02))
# 図2.3：電気力線は sin²θ·(p/r + ṗ/c) の等しい線
Psi = sp.sin(th) ** 2 / (4 * sp.pi * e0) * (pr / r + Dn(1) / cc)
check("図2.3 力線は sin²θ(p/r + ṗ/c) の等しい線（E_r = ∂_θΨ/(r² sinθ)、E_θ = −∂_rΨ/(r sinθ)）",
      zero((sp.diff(Psi, th) / (r**2 * sp.sin(th)) - Erad).doit()) and zero((-sp.diff(Psi, r) / (r * sp.sin(th)) - Efull).doit()))
F23 = lambda rho, tau: math.cos(tau - rho) / rho - math.sin(tau - rho)  # noqa: E731
rho = sp.symbols("rho", positive=True)
tau_ = sp.symbols("tau", real=True)
check("図2.3 図の f(ρ, τ) は p = p₀ cosωt のときの k(p/r + ṗ/c)/(k²p₀)",
      zero((sp.cos(tau_ - rho) / rho - sp.sin(tau_ - rho)) - ((sp.cos(w * t - k_ * r) / r - k_ * sp.sin(w * t - k_ * r)) / k_).subs({r: rho / k_, t: tau_ / w}))
      and "calc.cos(tau - rho) / rho - calc.sin(tau - rho)" in FIGS)
check("図2.3 0 ns では色の組が電荷につながり（ρ → 0 で f ≥ 0.15）、25 ns では離れている（ρ → 0 で f → 0）", F23(0.12, 0) > 0.15 and abs(F23(0.12, PI / 2)) < 0.02)


def loop_end(tau):  # いちばん内側の正の組（f ≥ 0.15）の始まりと終わり
    n, x0, X = 20000, 0.12, 10.2
    a = b = None
    for i in range(n + 1):
        x = x0 + (X - x0) * i / n
        inside = F23(x, tau) >= 0.15
        if inside and a is None:
            a = x
        if a is not None and not inside:
            b = x
            break
    return a, b


ends = [loop_end(i * PI / 4) for i in range(4)]
check(f"図2.3 色の組の外の端は外へ進み続ける（ρ = {[round(x[1], 2) for x in ends]}）", all(ends[i][1] < ends[i + 1][1] for i in range(3)) and ends[3][0] > 0.5)
check("図2.3 12.5 ns ごと（ωt = 45° ずつ）、目盛りの波長は 2π（ρ）", near(100 / 8, 12.5, 1e-9) and "2 * calc.pi * k" in FIGS)

# ── 第3章 ─────────────────────────────────────────
check("第3章・図3.1 距離 2・3 倍で、強さ 1/4・1/9、面積 4・9 倍、積は 1", all((1 / n**2) * n**2 == 1 for n in (1, 2, 3)))
check("第3章 1/r² で弱まる場なら、距離2倍で強さ 1/16、球面全体で 1/4", (1 / 2**2) ** 2 == 1 / 16 and 4 / 16 == 1 / 4)
mu, pdd = sp.symbols("mu pddot", positive=True)
S = (mu * pdd * sp.sin(th) / (4 * sp.pi * r)) ** 2 / (mu * cc)
check("第3章 P = μ₀p̈²/(6πc)（球面で足す）", zero(sp.integrate(S * r**2 * sp.sin(th), (th, 0, sp.pi)) * 2 * sp.pi - mu * pdd**2 / (6 * sp.pi * cc)))
Pav = mu0 * (I0 * d * om) ** 2 / (12 * PI * c)
check("第3章アンテナの平均の放射電力 0.44 W", near(Pav, 0.44, 0.01))
check("第3章振れ幅が同じで振動数2倍：p̈ は4倍、電力は16倍", 2**2 == 4 and 4**2 == 16)
# 折れた電気力線
v, T1 = 3.0e6, 1e-9
check("第3章 3.0e6 m/s は光の速さの100分の1", near(v / 3e8, 0.01, 1e-9))
for tt, R, s_, ratio in ((100e-9, 30, 0.30, 1), (1e-6, 300, 3.0, 10)):
    x = v * (tt - T1 / 2)
    check(f"第3章 {tt:.0e} s：殻の半径 {R} m、厚さ 30 cm、電荷のずれ {s_} m、横向き/外向き = {ratio}", near(3e8 * tt, R, 1e-9) and near(3e8 * T1, 0.30, 1e-9) and near(x, s_, 0.01) and near(x / (3e8 * T1), ratio, 0.01))
check("第3章外向き 1/100 × 10 = 1/10（1/r で弱まる）", near((1 / 100) * 10, 1 / 10, 1e-12))
Q, aa = sp.symbols("Q A", positive=True)
Er = Q / (4 * sp.pi * e0 * r**2)
check("第3章折れ目の電場 E_r·(at·r/c)sinθ/(ct) = μ₀qa sinθ/(4πr)", zero(Er * (aa * r / cc**2) * sp.sin(th) - Q * aa * sp.sin(th) / (4 * sp.pi * e0 * cc**2 * r)))
check("第3章ラーモアの公式 q²a²/(6πε₀c³) = μ₀(qa)²/(6πc)", zero(Q**2 * aa**2 / (6 * sp.pi * e0 * cc**3) - (1 / (e0 * cc**2)) * (Q * aa) ** 2 / (6 * sp.pi * cc)))
check("図3.2 力線：内の線は (x0,0) から向き t、外は (0,0) から同じ向き t、殻の厚さ w", has("figs", "let pin = (x0 + s * u.at(0), s * u.at(1))", "let pout = (R * u.at(0), R * u.at(1))"))
a0 = 5.3e-11
re_ = e**2 / (4 * PI * eps0 * me * c**2)
t0 = a0**3 / (4 * re_**2 * c)
check("第3章・図3.3 つぶれる時間 a₀³/(4r_e²c) = 1.6e-11 s", near(t0, 1.6e-11, 0.03))
turns = (a0 / re_) ** 1.5 / (4 * PI)
check(f"第3章そのあいだに回る数 (a₀/r_e)^1.5/(4π) = 約20万回（{turns:.3g}）", near(turns, 2.0e5, 0.05))
# 半径の曲線は dr/dt = −(4/3) r_e² c/r² の解
x = sp.symbols("x", positive=True)
rr = (1 - x) ** sp.Rational(1, 3)
check("図3.3 r = (1−x)^{1/3} は dr/dx = −1/(3r²)、図の軌道の角 1−√(1−x) は角速度 ∝ r^{−3/2}", zero(sp.diff(rr, x) + 1 / (3 * rr**2)) and zero(sp.diff(1 - sp.sqrt(1 - x), x) * 2 - rr ** sp.Rational(-3, 2)))
check("第3章 1周の時間は t₀ よりずっと短い（軌道はほぼ円）", 2 * PI * a0 / (c * math.sqrt(re_ / a0)) / t0 < 1e-4)

# ── 第4章 ─────────────────────────────────────────
sT = 8 * PI / 3 * re_**2
check("第4章 r_e = 約 2.8e-15 m、σ_T = 6.65e-29 m²", near(re_, 2.8e-15, 0.01) and near(sT, 6.65e-29, 0.002))
ee_, mm, E0 = sp.symbols("e m E_0", positive=True)
Pe = ee_**2 / (6 * sp.pi * e0 * cc**3) * (ee_ * E0 / mm) ** 2 / 2
check("第4章 σ_T = <P>/I = (8π/3) r_e²", zero(Pe / (cc * e0 * E0**2 / 2) - sp.Rational(8, 3) * sp.pi * (ee_**2 / (4 * sp.pi * e0 * mm * cc**2)) ** 2))
w0 = sp.symbols("omega_0", positive=True)
check("第4章 ω ≪ ω₀ で σ/σ_T → (ω/ω₀)⁴、ω ≫ ω₀ で → 1", sp.limit(w**4 / (w0**2 - w**2) ** 2 / (w / w0) ** 4, w, 0) == 1 and sp.limit(w**4 / (w0**2 - w**2) ** 2, w, sp.oo) == 1)
x4 = 700 / 450
check("第4章青/赤：振動数 1.56 倍、加速度 2.4 倍、電力 5.9 倍", near(x4, 1.56, 0.005) and near(x4**2, 2.4, 0.01) and near(x4**4, 5.9, 0.01))
check("第4章ずれの大きさは、共鳴 100 nm なら 450 nm と 700 nm でほとんど同じ（差 4% 未満）", (1 / (1 - (100 / 450) ** 2)) / (1 / (1 - (100 / 700) ** 2)) - 1 < 0.04)
n_air, s550 = 2.5e25, 4.5e-31  # 本編第28巻到達テスト4 の値
trans = lambda lam_, L: math.exp(-n_air * s550 * (550 / lam_) ** 4 * L)  # noqa: E731
check(f"第4章真上から 8 km：青は約2割が散る（{1 - trans(450, 8e3):.3f}）、赤は約3%（{1 - trans(700, 8e3):.3f}）", near(1 - trans(450, 8e3), 0.18, 0.05) and near(1 - trans(700, 8e3), 0.034, 0.05))
check(f"第4章地平線から 300 km：青は 1% も残らない（{trans(450, 3e5):.1e}）、赤は約3割（{trans(700, 3e5):.2f}）", trans(450, 3e5) < 0.01 and near(trans(700, 3e5), 0.28, 0.03))
check("第4章地上の濃さに直した空気の厚さ：気圧 1.013e5 Pa ÷ (質量 4.8e-26 kg × 9.8) ÷ 2.5e25 = 約 8 km 台", 7.9e3 < 1.013e5 / (4.81e-26 * 9.8) / n_air < 8.8e3)
check("図4.2 夕方の道のほうが、図の中でも長い（弦 √(8.0² − 7.43²) > 1.0）", math.sqrt(8.0**2 - 7.43**2) > 2.5)
check("図4.1 赤い矢印の長さ（r1 − r0）は sin²θ に比例（30° では真横の 25%）", "let r1 = r0 + 1.9 * s2" in FIGS and near(math.sin(PI / 6) ** 2, 0.25, 1e-9))
# 真横の偏光：視線にそった揺れは見えない
check("図4.3 真横（散乱角 90°）では、視線にそう揺れの分 cos²θ = 0、垂直な揺れの分は 1", abs(math.cos(PI / 2) ** 2) < 1e-12)

# ── 第5章 ─────────────────────────────────────────
Rrad = 2 * Pav / I0**2
check("第5章放射抵抗約 0.22 Ω、0.22 × 2.0² ÷ 2 = 0.44 W", near(Rrad, 0.22, 0.01) and near(0.22 * 4 / 2, 0.44, 1e-9))
check("第5章 789(d/λ)² = 0.22 Ω（長さの2乗に比例）", near(2 * PI / 3 * mu0 * c * (d / lam) ** 2, 0.22, 0.01))
b = 0.25
Pm = mu0 * (I0 * PI * b**2) ** 2 * om**4 / (12 * PI * c**3)
check(f"第5章直径 50 cm の輪：約 3 mW（{Pm * 1e3:.2f}）、棒の約150分の1（{Pav / Pm:.0f}）、放射抵抗 0.0015 Ω", near(Pm, 3e-3, 0.02) and near(Pav / Pm, 150, 0.03) and near(2 * Pm / I0**2, 0.0015, 0.02))
check(f"第5章輪の電場は棒の約 8%（{math.sqrt(Pm / Pav):.3f}）、2乗すると約150分の1", near(math.sqrt(Pm / Pav), 0.08, 0.04) and near(Pm / Pav, 1 / 150, 0.03))
check("第5章輪のほうが弱いのは、波長よりずっと小さいとき（π²b/λ < 1、直径が波長の約 0.2 倍まで）", near((PI**2 * b / lam) ** 2, Pm / Pav, 0.01) and near(2 / PI**2, 0.20, 0.02))
check("図5.1 向き：E × B は外向き（棒：右で E 下・B 奥、輪：右で B 下・E 手前。x 右、y 上、z 手前）", tuple(sp.Matrix([0, -1, 0]).cross(sp.Matrix([0, 0, -1]))) == (1, 0, 0) and tuple(sp.Matrix([0, 0, 1]).cross(sp.Matrix([0, -1, 0]))) == (1, 0, 0))
tau = e**2 / (6 * PI * eps0 * me * c**3)
check("第5章 τ = 6.3e-24 s", near(tau, 6.3e-24, 0.01))
w589 = 2 * PI * c / 589e-9
gam = w589**2 * tau
check("第5章黄色い光 589 nm：エネルギーが 1/e（約0.37倍）になるまで 16 ns", near(1 / gam, 16e-9, 0.03) and near(math.exp(-1), 0.37, 0.01))
check(f"第5章そのあいだに約800万回揺れる（{c / 589e-9 / gam:.3g}）", near(c / 589e-9 / gam, 8.0e6, 0.02))
check("第5章山の幅は振動数の約5000万分の1（γ/ω₀ = 2.0e-8）", near(gam / w589, 1 / 5e7, 0.02))
check("第5章実際のランプの線はもっと太い：500 K のナトリウムの原子の動きだけで、放射減衰の幅の100倍以上", 2 * math.sqrt(2 * math.log(2) * 1.380649e-23 * 500 / (22.99 * 1.66054e-27 * c**2)) > 100 * gam / w589)
check("第5章波長で測った幅 2πcτ = 1.2e-14 m（どの色でも同じ）", near(2 * PI * c * tau, 1.2e-14, 0.02))
A, W, TT = sp.symbols("A W T", positive=True)
xx = A * sp.cos(W * t)
check("第5章揺れでは ȧ = −ω²v（速度と逆向き）、1往復の仕事 ∫mτȧ·v = −∫mτa²", zero(sp.diff(xx, t, 3) + W**2 * sp.diff(xx, t)) and zero(sp.integrate(sp.diff(xx, t, 3) * sp.diff(xx, t) + sp.diff(xx, t, 2) ** 2, (t, 0, 2 * sp.pi / W))))
check("図5.2 高さが半分のところの幅は γ（u = ±γ/2）、γ/ω₀ = 0.20 と 0.05", near((0.2**2 / 4) / ((0.1) ** 2 + 0.2**2 / 4), 0.5, 1e-9) and "((2.45, 0.20, [早く弱まる揺れ]), (0, 0.05, [長く続く揺れ]))" in FIGS)

# ── 第6章 ─────────────────────────────────────────
be = 0.60
tr = 3.0 / ((1 - be) * 3e8)
check("第6章・図6.1 遅れ 25 ns、光 7.5 m、電荷 4.5 m、7.5 − 4.5 = 3.0", near(tr, 25e-9, 1e-9) and near(3e8 * tr, 7.5, 1e-9) and near(be * 3e8 * tr, 4.5, 1e-9))
check("第6章・図6.2 5.0 ns で光 1.5 m、棒 0.90 m、0.60 + 0.90 = 1.5 m、2.5 倍", near(3e8 * 5e-9, 1.5, 1e-9) and near(be * 3e8 * 5e-9, 0.90, 1e-9) and near(0.60 / (1 - be), 1.5, 1e-9) and near(1 / (1 - be), 2.5, 1e-9))
check("第6章 R − R·v/c = 7.5 − 4.5 = 3.0 m（いまの距離と同じ）、1/7.5 × 2.5 = 1/3.0", near(7.5 * (1 - be), 3.0, 1e-9) and near(2.5 / 7.5, 1 / 3.0, 1e-9))
check("第6章 1.5 m のうち、進んだ分は 0.60 倍（0.90 m）、もとの長さは 0.40 倍（0.60 m）、1 ÷ 0.40 = 2.5", near(1.5 * 0.60, 0.90, 1e-9) and near(1.5 * 0.40, 0.60, 1e-9) and near(1 / 0.40, 2.5, 1e-9))
Rb = 3.0 / (1 + be)
check("第6章後ろ側 3.0 m の点でも R(1 + v/c) = 3.0 m", near(Rb * (1 + be), 3.0, 1e-12))
check("第6章合図：10 ns ごとに出すと 4.0 ns ごとに届く", near(10 * (1 - be), 4.0, 1e-9))
check("第6章 10 ns 前の位置は 3.0 + 1.8 = 4.8 m、知らせは 16 ns かかる（まだ届いていない）", near(3.0 + be * 0.3 * 10, 4.8, 1e-9) and near(4.8 / 0.3, 16, 1e-9) and 16 > 10)
check("第6章止まった電荷（4.8 m 手前）は、3.0 m 手前まで来ていない。P が感じる位置は、5 ns あとには 2.1 m 手前（3.0 m のままではない）", 4.8 > 3.0 and near(3.0 - be * 0.3 * 5, 2.1, 1e-9) and 10 + 5 < 16)
check("第6章真横では 1/√(1 − 0.36) = 1.25 倍、等しい面は進む向きに 0.80 倍", near(1 / math.sqrt(1 - be**2), 1.25, 1e-9) and near(math.sqrt(1 - be**2), 0.80, 1e-9))
# 真横の値を、遅れた時刻から直接
y = 1.0
uu = y / math.sqrt(1 - be**2)  # c u：R = cu、R·v/c は (D + v u)·v/c = β² c u
check("第6章真横：R − R·v/c = y√(1 − v²/c²)", near(uu - be**2 * uu, y * math.sqrt(1 - be**2), 1e-12))


# 到着時刻とアンテナの位相
check("図1.2 3か所から30 nsに到着", all(t + d / .30 == 30 for d, t in ((3, 20), (6, 10), (9, 0)))
      and "30 - calc.round(d / 0.30)" in FIGS)
half28 = .5 / 1e7
check("図2.1 50 cmは波長の1/60、半周期は50 ns", near(.50 / (3e8/1e7), 1/60, 1e-12)
      and near(half28, 50e-9, 1e-12))
phase28 = PI/4
check("図2.1 半周期で電荷も電流も反転", all(abs(fn(phase28) + fn(phase28 + 2*PI*1e7*half28)) < 1e-12
      for fn in (math.sin, math.cos)) and "charge((x, -d2), -sign" in FIGS)

print("すべて OK" if ok_all else "NG あり")
sys.exit(0 if ok_all else 1)
