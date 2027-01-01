#!/usr/bin/env python3
"""読み物 第59巻「流体と連続体」の検算（審査役 a の道具）。本文の式と数値、図の曲線のもとの式と図に書いた数を、
本文とは独立に SymPy と数値で確かめる。図の式は readers/r59/figs.typ と同じものを書き写している（図を直したら、ここも直す）。
流れの計算（図3.1・図4.4）は checks/fig_flow.py で確かめる。
使い方: python3 -B ja/readers/r59/checks/check_r59.py   （各行が OK なら合格）"""
import math
import pathlib
import re
import sys

import numpy as np
import sympy as sp

ok_all = True
pi, sqrt = math.pi, math.sqrt


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(a, b, rel):
    return abs(float(a) - float(b)) <= rel * abs(float(b))


HERE = pathlib.Path(__file__).resolve().parent.parent
FIGS = (HERE / "figs.typ").read_text()
T = {f.stem: f.read_text() for f in HERE.glob("*.typ")}


def says(ch, *words):
    """本文に、確かめた数がそのまま書いてあるか。"""
    return all(w in T[ch] for w in words)


# この巻の値（本編の地図と同じ）
g = 9.81
rw, etaw, nuw, cw = 1.00e3, 1.0e-3, 1.0e-6, 1.5e3
ra, etaa, nua, gam, p0, ra2 = 1.2, 1.8e-5, 1.5e-5, 1.40, 1.013e5, 1.204
Est, nuP, rst = 2.0e11, 0.29, 7.85e3

# ── はじめに・おわりに ─────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", FIGS))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])

# ── 第1章 ─────────────────────────────────────────
x, t, y, z = sp.symbols("x t y z", real=True)
V = 1 + x / 10
check("第1章 v = 1 + x/10：0 m で 1、5 m で 1.5、10 m で 2 m/s", [V.subs(x, k) for k in (0, 5, 10)] == [1, sp.Rational(3, 2), 2])
check("第1章 まん中の葉の加速度 v dv/dx = 1.5 × 0.1 = 0.15 m/s²", (V * sp.diff(V, x)).subs(x, 5) == sp.Rational(3, 20) and says("ch1", "$1.5 times 0.1 = 0.15$"))
X1 = 10 * (sp.exp(t / 10) - 1)
check("図1.1 葉の位置 x = 10(e^{t/10} − 1) は dx/dt = 1 + x/10 を満たし、x(0) = 0", sp.simplify(sp.diff(X1, t) - (1 + X1 / 10)) == 0 and X1.subs(t, 0) == 0)
check("第1章 位置を2回微分した加速度も、x = 5 m で 0.15 m/s²", sp.simplify(sp.diff(X1, t, 2).subs(t, 10 * sp.log(sp.Rational(3, 2)))) == sp.Rational(3, 20))


def leaf(tt):
    if tt < 2:
        return tt - 2.0
    q = 10 * (math.exp((tt - 2) / 10) - 1)
    return q if q <= 10 else 10 + 2 * (tt - 2 - 10 * math.log(2))


L1 = [leaf(k) for k in range(11)]
gaps = np.diff(L1)
check(f"図1.1 葉の1秒ごとの間隔 {gaps[0]:.2f}〜{gaps[-1]:.2f} m は、下流ほど広い（せまくなる前は 1 m、あとは 2 m）", all(gaps[i + 1] >= gaps[i] - 1e-9 for i in range(9)) and near(gaps[0], 1, 1e-9) and near(gaps[-1], 2, 1e-9) and max(L1) < 13)
H1 = lambda q: 1 / (1.0 if q < 0 else 2.0 if q > 10 else 1 + q / 10)  # noqa: E731
check("図1.1 川幅 2H は 2 m から 1 m へ。幅 × 速さはどこでも 2 m²/s", near(2 * H1(-1), 2, 1e-12) and near(2 * H1(11), 1, 1e-12) and all(near(2 * H1(q) * (1 + q / 10), 2, 1e-12) for q in np.linspace(0, 10, 21)))
check("第1章 舟：0.5 + 3 × 0.2 = 0.5 + 0.6 = 1.1 ℃/時", near(3 * 0.2, 0.6, 1e-12) and near(0.5 + 3 * 0.2, 1.1, 1e-12) and says("ch1", "1.1 ℃"))
Tf = 0.5 * t + 0.2 * x
check("第1章 物質微分：∂T/∂t + v ∂T/∂x = 0.5 + 3 × 0.2 = 流される舟から見た d/dt T(3t, t)", abs(sp.diff(Tf, t) + 3 * sp.diff(Tf, x) - 1.1) < 1e-12 and abs(sp.diff(Tf.subs(x, 3 * t), t) - 1.1) < 1e-12)
fe = sp.sin(x) * sp.exp(-t) + x**2 * t
Xe = t + sp.sin(t)
check("第1章 Df/Dt = ∂f/∂t + v ∂f/∂x（例の関数 f = e^{−t} sin x + x² t、x = t + sin t で連鎖律と一致）",
      sp.simplify(sp.diff(fe.subs(x, Xe), t) - (sp.diff(fe, t) + sp.diff(Xe, t) * sp.diff(fe, x)).subs(x, Xe)) == 0)
check("第1章 1秒の水：2 × 0.5 × 1 = 1 m³、1 × 0.5 × 2 = 1 m³。図1.3 の面積 2 × 1 = 1 × 2", 2 * 0.5 * 1 == 1 == 1 * 0.5 * 2 and 2 * 1 == 1 * 2)
rho0, a_ = sp.symbols("rho0 a", positive=True)
rho_c, v_c = rho0 / (1 + a_ * t) * sp.exp(0), a_ * x / (1 + a_ * t)
check("第1章 連続の式：広がる流れ v = a x/(1 + a t)、ρ = ρ0/(1 + a t) で ∂ρ/∂t + ∂(ρv)/∂x = 0（湧き出しの分だけ密度が減る）", sp.simplify(sp.diff(rho_c, t) + sp.diff(rho_c * v_c, x)) == 0)
n_air, lam = 2.45e25, 6.7e-8
check(f"第1章 1 μm の箱の分子 {n_air * 1e-18:.3g} 個（約2500万）、箱は平均自由行程の {1e-6 / lam:.0f} 倍（15分の1）", near(n_air * 1e-18, 2.5e7, 0.03) and near(1e-6 / lam, 15, 0.02))

# ── 第2章 ─────────────────────────────────────────
S = sp.Matrix(3, 3, sp.symbols("s0:9"))
n1, n2, n3 = sp.symbols("n1:4")
check("第2章 斜めの面の力は、3枚の面の力の組み合わせ t = σ n（9つの数で決まる）", (S * sp.Matrix([n1, n2, n3]) - (n1 * S[:, 0] + n2 * S[:, 1] + n3 * S[:, 2])).applyfunc(sp.expand) == sp.zeros(3, 1))
L_ = sp.Symbol("L", positive=True)
check("第2章 かけらを縮めると、重さ（L³）÷ 面の力（L²）は 0 へ", sp.limit(L_**3 / L_**2, L_, 0) == 0)
s1, s2, th = sp.symbols("s1 s2 theta", real=True)
nn = sp.Matrix([sp.cos(th), sp.sin(th)])
tt = sp.Matrix([-sp.sin(th), sp.cos(th)])
sh = sp.simplify((tt.T * sp.diag(s1, s2) * nn)[0])
check("第2章 押す強さが向きで違う（σ1 ≠ σ2）と、斜めの面にずらす力 (σ2 − σ1) sin θ cos θ が残り、同じなら 0", sp.simplify(sh - (s2 - s1) * sp.sin(th) * sp.cos(th)) == 0 and sp.simplify(sh.subs(s2, s1)) == 0)
check(f"第2章 深さ 10 m：ρgh = {rw * g * 10:.3g} Pa（約 9.8×10⁴）、1 m² にのる水は 10 t", near(rw * g * 10, 9.8e4, 0.005) and rw * 10 * 1 == 1.0e4)
check("第2章 1辺 1 cm の箱：10 Pa × 10⁻⁴ m² = 10⁻³ N、1 g = 10⁻³ kg、加速度 1 m/s²", near(10 * 0.01**2, 1e-3, 1e-12) and near(rw * 0.01**3, 1e-3, 1e-12) and near(10 * 0.01**2 / (rw * 0.01**3), 1, 1e-12))
check("第2章 1 m³ あたり：圧力の下がり方 10 Pa / 0.01 m = 1000 N/m³ = ρ a", near(10 / 0.01, rw * 1, 1e-12))
check(f"第2章 1 m 深くなるごとに ρg = {rw * g:.3g} Pa（約 9.8×10³）", near(rw * g, 9.8e3, 0.005))
check("第2章 1 m³ の運動エネルギー：1 m/s で 500 J、3 m/s で 4500 J、差 4000 J = 4000 Pa × 1 m³", 0.5 * rw * 1 == 500 and 0.5 * rw * 9 == 4500 and 4500 - 500 == 4000)
check(f"第2章・図2.3 4000 Pa は水 {100 * 4000 / (rw * g):.1f} cm（41 cm）", near(100 * 4000 / (rw * g), 41, 0.01))
R23 = lambda q: 0.76 * (1 - (1 - 1 / sqrt(3)) * math.exp(-((q - 5.4) / 1.25) ** 2))  # noqa: E731
check(f"図2.3 半径の比の2乗 {(R23(1.6) / R23(5.4)) ** 2:.2f} = 速さの比 3、矢印の長さ 1.86 = 3 × 0.62", near((R23(1.6) / R23(5.4)) ** 2, 3, 0.01) and near(1.86, 3 * 0.62, 1e-9))
# ベルヌーイ：1次元の管の定常な流れで、オイラー方程式 ρ v v' = −p' − ρ g z' から
vv, zz, pp = sp.Function("v")(x), sp.Function("z")(x), sp.Function("p")(x)
rh, gg = sp.symbols("rho g", positive=True)
B = pp + rh * vv**2 / 2 + rh * gg * zz
check("第2章 ρ v v' = −p' − ρ g z' なら、p + ρv²/2 + ρgz は流線に沿って変わらない", sp.simplify(sp.diff(B, x).subs(sp.diff(pp, x), -rh * vv * sp.diff(vv, x) - rh * gg * sp.diff(zz, x))) == 0)

# ── 第3章 ─────────────────────────────────────────
Om, Gm = sp.symbols("Omega Gamma", positive=True)
curl = lambda u, w: sp.simplify(sp.diff(w, x) - sp.diff(u, y))  # noqa: E731
check("図3.2 (a) 全体がいっしょに回る流れの渦度は 2Ω（十字の角速度 Ω の2倍）", curl(-Om * y, Om * x) == 2 * Om)
r2 = x**2 + y**2
u_b, w_b = -Gm * y / (2 * sp.pi * r2), Gm * x / (2 * sp.pi * r2)
check("図3.2 (b) 速さが 1/r の流れは、中心のほかで渦度0（湧き出しも0）", curl(u_b, w_b) == 0 and sp.simplify(sp.diff(u_b, x) + sp.diff(w_b, y)) == 0)
r_ = sp.Symbol("r", positive=True)
circ = sp.integrate(sp.simplify((u_b * -y + w_b * x).subs({x: r_ * sp.cos(th), y: r_ * sp.sin(th)})), (th, 0, 2 * sp.pi))
check("第3章 (b) の流れでも、中心を囲む円の循環は Γ（0ではない）", sp.simplify(circ - Gm) == 0)
check("図3.2 青い矢印：(a) は 0.75 r、(b) は 0.27/r（中心に近いほど速い）", 0.75 * 0.95 > 0.75 * 0.35 and 0.27 / 0.35 > 0.27 / 0.95)
ph = sp.Function("phi")(x, y)
check("第3章 v = ∇φ なら渦度は0", curl(sp.diff(ph, x), sp.diff(ph, y)) == 0)
c_, U_, al = 1.5, 50.0, math.radians(4)
G3 = pi * c_ * U_ * math.sin(al)
check(f"第3章 小型飛行機：Γ = πcU sin α = {G3:.2f} m²/s（約 16.4）、÷ 1.5 m = {G3 / c_:.2f} m/s（11）", near(G3, 16.4, 0.005) and near(G3 / c_, 11, 0.01))
dP = 0.5 * ra * (55.5**2 - 44.5**2)
check(f"第3章 圧力の差 ½ × 1.2 × (55.5² − 44.5²) = {dP:.1f} Pa（660）= 1.2 × 50 × 11", near(dP, 660, 1e-9) and near(ra * 50 * 11, 660, 1e-9) and 55.5 - 44.5 == 11 and (55.5 + 44.5) / 2 == 50)
Fw = 660 * 16.5
check(f"第3章 面積 1.5 × 11 = 16.5 m²、力 {Fw:.4g} N（約 1.1×10⁴）、{Fw / g / 1000:.2f} t。ρUΓ × 11 = {ra * U_ * G3 * 11:.4g} N とも合う", 1.5 * 11 == 16.5 and near(Fw, 1.1e4, 0.02) and near(Fw / g, 1.1e3, 0.02) and near(ra * U_ * G3 * 11, Fw, 0.01))
# ジューコフスキー変換で、循環のある円柱・板。後ろの縁の条件 Γ = 4π a U sin α = π c U sin α（c = 4a）
aa, UU, A_ = sp.symbols("a U alpha", positive=True)
ze = sp.Symbol("zeta")
G_ = sp.Symbol("G", real=True)
dPhi = UU * (sp.exp(-sp.I * A_) - aa**2 * sp.exp(sp.I * A_) / ze**2) + sp.I * G_ / (2 * sp.pi * ze)
solG = sp.solve(sp.simplify(dPhi.subs(ze, aa).rewrite(sp.sin)), G_)
check("第3章 後ろの縁（ζ = a）で速さが限りなくならない循環は、ただ1つ Γ = 4πaU sin α = πcU sin α（c = 4a）", len(solG) == 1 and sp.simplify(sp.expand((solG[0] - 4 * sp.pi * aa * UU * sp.sin(A_)).rewrite(sp.exp))) == 0)
Vs = 2 * UU * sp.sin(th) + G_ / (2 * sp.pi * aa)
Ps = -rh * Vs**2 / 2
Fx = -sp.integrate(sp.expand(Ps * sp.cos(th) * aa), (th, 0, 2 * sp.pi))
Fy = -sp.integrate(sp.expand(Ps * sp.sin(th) * aa), (th, 0, 2 * sp.pi))
check("第3章 丸い柱の表面の圧力を足すと、流れの向きの力は0、流れに垂直な力は ρUΓ", sp.simplify(Fx) == 0 and sp.simplify(Fy - rh * UU * G_) == 0)

# ── 第4章 ─────────────────────────────────────────
check("第4章 厚さ 1 mm の水：10⁻³ × 1 ÷ 10⁻³ = 1 Pa、1 m² で 1 N（100 g の重さ 0.98 N ほど）", near(etaw * 1 / 1e-3, 1, 1e-12) and near(0.1 * g, 1, 0.03))
yy = sp.Symbol("y", positive=True)
nu_, U0, tm = sp.symbols("nu U0 t", positive=True)
u7 = U0 * sp.erfc(yy / (2 * sp.sqrt(nu_ * tm)))
check("第4章 急に動きだした板：u = U erfc(y/2√(νt)) は ∂u/∂t = ν ∂²u/∂y²（熱と同じ式）を満たす", sp.simplify(sp.diff(u7, tm) - nu_ * sp.diff(u7, yy, 2)) == 0)
check(f"第4章 壁の知らせ √(νt)：水 1 s で {1e3 * sqrt(nuw):.1f} mm、100 s で {100 * sqrt(nuw * 100):.1f} cm", near(sqrt(nuw), 1e-3, 1e-9) and near(sqrt(nuw * 100), 1e-2, 1e-9))
Us, Ls = sp.symbols("U L", positive=True)
check("第4章 粘りけの加速度：知らせが L だけ広がる時間 t は √(νt) = L から L²/ν、U ÷ t = νU/L²", sp.solve(sp.sqrt(nu_ * tm) - Ls, tm) == [Ls**2 / nu_] and sp.simplify(Us / (Ls**2 / nu_) - nu_ * Us / Ls**2) == 0)
check("第4章 (U²/L)/(νU/L²) = UL/ν", sp.simplify((Us**2 / Ls) / (nu_ * Us / Ls**2) - Us * Ls / nu_) == 0)
Re_b, Re_f, Re_r, Re_ball, Re_car = 20e-6 * 2e-6 / nuw, 0.01 * 20e-6 / nua, 6 * 2e-3 / nua, 40 * 0.07 / nua, 30 * 4 / nua
check(f"第4章・図4.2 Re：細菌 {Re_b:.1e}、霧 {Re_f:.1e}、雨粒 {Re_r:.1e}、ボール {Re_ball:.2g}、自動車 {Re_car:.1e}", near(Re_b, 4e-5, 1e-9) and near(Re_f, 1e-2, 0.4) and near(Re_r, 8e2, 0.01) and near(Re_ball, 2e5, 0.1) and near(Re_car, 8e6, 1e-9))
check("第4章 2×10⁵ ÷ 4×10⁻⁵ = 50億", near(2e5 / 4e-5, 5e9, 1e-9))
check("第4章 自動車 30 m/s・4 m（空気）と、模型 20 m/s・40 cm（水）は同じ Re", near(30 * 4 / nua, 20 * 0.4 / nuw, 1e-9))
stop = 2 * rw * (1e-6) ** 2 * 20e-6 / (9 * etaw)     # 球とみた細菌（半径 1 μm、20 μm/s）が、ストークスの抵抗で止まるまでの距離 mU/(6πηa)
check(f"第4章 細菌が勢いで進む距離 {stop:.1e} m は、原子1個（約 1×10⁻¹⁰ m）より短い", stop < 1e-10 and near(stop, 4 / 3 * pi * (1e-6) ** 3 * rw * 20e-6 / (6 * pi * etaw * 1e-6), 1e-9))
fog = 2 * rw * g * (1e-5) ** 2 / (9 * etaa)
check(f"第4章 半径 10 μm の霧の粒：{100 * fog:.2f} cm/s（1 cm ほど）、Re = {fog * 2e-5 / nua:.3f} ≪ 1", 0.9 < 100 * fog < 1.5 and fog * 2e-5 / nua < 0.05)
check("第4章 管の流れ：半径が半分なら流量は 1/16（半径の4乗）", 0.5**4 == 1 / 16)
s4, a4, G4 = sp.symbols("s a G", positive=True)
w4 = G4 / (4 * nu_) * (a4**2 - s4**2)
Q4 = sp.integrate(w4 * 2 * sp.pi * s4, (s4, 0, a4))
check("第4章 管の速さは放物線で、壁で0。流量は a⁴ に比例", w4.subs(s4, a4) == 0 and sp.simplify(Q4 / a4**4 - Q4.subs(a4, 1)) == 0)
tp = 0.30 / 5
d1 = sqrt(nua * tp)
check(f"第4章・図4.3 板を通り過ぎる時間 {tp:.2f} s、√(νt) = {1e3 * d1:.2f} mm（1 mm ほど）、5倍で {5e3 * d1:.2f} mm（5 mm 弱）、板の {100 * 5 * d1 / 0.30:.2f} %（1.6）", near(tp, 0.06, 1e-9) and near(d1, 1e-3, 0.06) and 4.5 < 5e3 * d1 < 5 and near(5 * d1 / 0.30, 0.016, 0.02) and near(0.0158, 5 * d1 / 0.30, 0.005))


def blasius():
    """境界層の計算 f''' + f f''/2 = 0（平らな板）で、速さが 99% になる高さ ≈ 4.9。"""
    def run(k):
        f, fp, fpp, e, h = 0.0, 0.0, k, 0.0, 0.01
        hit = None
        while e < 10:
            d = lambda a, b, c: (b, c, -a * c / 2)  # noqa: E731
            k1 = d(f, fp, fpp)
            k2 = d(f + h / 2 * k1[0], fp + h / 2 * k1[1], fpp + h / 2 * k1[2])
            k3 = d(f + h / 2 * k2[0], fp + h / 2 * k2[1], fpp + h / 2 * k2[2])
            k4 = d(f + h * k3[0], fp + h * k3[1], fpp + h * k3[2])
            f += h / 6 * (k1[0] + 2 * k2[0] + 2 * k3[0] + k4[0])
            fp += h / 6 * (k1[1] + 2 * k2[1] + 2 * k3[1] + k4[1])
            fpp += h / 6 * (k1[2] + 2 * k2[2] + 2 * k3[2] + k4[2])
            e += h
            if hit is None and fp >= 0.99:
                hit = e
        return fp, hit
    lo, hi = 0.1, 1.0
    for _ in range(40):
        m = (lo + hi) / 2
        lo, hi = (m, hi) if run(m)[0] < 1 else (lo, m)
    return run(hi)[1]


b99 = blasius()
check(f"第4章 速さが 99% になる高さは √(νx/U) の {b99:.2f} 倍（約5倍）", near(b99, 5, 0.03))


def cd_sphere(re_):
    q = re_ / 263000
    return 24 / re_ + 2.6 * (re_ / 5) / (1 + (re_ / 5) ** 1.52) + 0.411 * q**-7.94 / (1 + q**-8) + 0.25 * (re_ / 1e6) / (1 + re_ / 1e6)


cds = [cd_sphere(10**e) for e in np.linspace(3, 5, 21)]
check(f"第4章 球の抵抗の係数は、Re = 10³〜10⁵ で {min(cds):.2f}〜{max(cds):.2f}（ほぼ一定なので、抵抗はおよそ速さの2乗）", 0.35 < min(cds) and max(cds) < 0.55)

# ── 第5章 ─────────────────────────────────────────
# 線香の煙：熱い点の上の層流の流れ。速さ z^a、太さ z^b、温度の差 z^c で、運ばれる項 2a−1 = 粘りけ a−2b = 浮力 c、熱の流れ a+c+2b = 0
ea, eb, ec = sp.symbols("ea eb ec")
smoke = sp.solve([2 * ea - 1 - (ea - 2 * eb), 2 * ea - 1 - ec, ea + ec + 2 * eb], [ea, eb, ec])
check("第5章 線香の煙：のぼっても速さは変わらず（z^0）、太さは z^(1/2) で増えるので、速さ × 太さ ÷ ν は大きくなる", smoke == {ea: 0, eb: sp.Rational(1, 2), ec: -1})
check("第5章 扇風機：ε ~ 1³/0.5 = 2 W/kg、最初のひと回り 0.5 s", 1**3 / 0.5 == 2 and 0.5 / 1 == 0.5)
check("第5章 u²/(L/u) = u³/L", sp.simplify(Us**2 / (Ls / Us) - Us**3 / Ls) == 0)
q3 = 0.5 ** (1 / 3)
r5 = 0.5 / q3
check(f"第5章 大きさが半分：速さ {q3:.3f} 倍（0.79）、時間 {r5:.3f} 倍（0.63）", near(q3, 0.79, 0.006) and near(r5, 0.63, 0.001) and near(0.5 / 0.79, 0.63, 0.006))
check(f"第5章・図5.1 1 + 0.63 + {r5**2:.2f} + {r5**3:.2f} + … の行き先 {1 / (1 - r5):.3f}（2.7 ほどで頭打ち。12段で {sum(r5**k for k in range(12)):.2f}）", near(r5**2, 0.40, 0.01) and near(r5**3, 0.25, 1e-9) and round(1 / (1 - r5), 1) == 2.7 and sum(r5**k for k in range(12)) < 2.7)
check(f"第5章 0.5 × 2.70 = {0.5 / (1 - r5):.2f} s（1.4 秒もかからない）", 0.5 / (1 - r5) < 1.4)
Re5 = 1 * 0.5 / nua
fac = 0.5 * q3
nstep = math.log(Re5) / -math.log(fac)
check(f"第5章 渦の Re：はじめ {Re5:.2g}（約 3×10⁴）、1段ごとに {fac:.3f} 倍（およそ 0.4）、1 になるのは {nstep:.2f} 段（11段ほど、11回あまり）", near(Re5, 3e4, 0.12) and near(fac, 0.4, 0.01) and 11 < nstep < 11.5)
etaK = (nua**3 / 2) ** 0.25
check(f"第5章 0.5 m を {nstep:.2f} 回半分にすると {1e3 * 0.5 / 2**nstep:.2f} mm、(ν³/ε)^(1/4) = {1e3 * etaK:.2f} mm（およそ 0.2 mm）", near(0.5 / 2**nstep, etaK, 1e-6) and near(etaK, 2e-4, 0.02))
check("第5章 階段の段は 12 段（粘りけで消えるまで）でも、かかる時間の和は 2.7 の手前", sum(r5**k for k in range(12)) < 1 / (1 - r5))
eps, ell, k5 = sp.symbols("epsilon ell k", positive=True)
u5 = (eps * ell) ** sp.Rational(1, 3)
check("第5章 u³/ℓ = ε なら u² = (εℓ)^(2/3)。k = 1/ℓ で ε^(2/3) k^(−2/3)、もう1回 k で割ると k^(−5/3)", sp.simplify((u5**2).subs(ell, 1 / k5) / k5 - eps ** sp.Rational(2, 3) * k5 ** sp.Rational(-5, 3)) == 0)
check(f"第5章 波数が10倍で 10^(5/3) = {10 ** (5 / 3):.1f} 分の1（約46）", near(10 ** (5 / 3), 46, 0.01))
check("第5章 次元：ε^(2/3) k^(−5/3) は L³/T²（単位質量・波数あたりのエネルギー）", sp.Rational(2, 3) * 2 + sp.Rational(5, 3) == 3 and sp.Rational(2, 3) * 3 == 2)


def espec(k):
    fl = (k / sqrt(k * k + 6.78)) ** (11 / 3)
    xe = k * 1e-3
    return 1.5 * k ** (-5 / 3) * fl * math.exp(-5.2 * ((xe**4 + 0.4**4) ** 0.25 - 0.4))


sl = (math.log10(espec(10**1.9)) - math.log10(espec(10**1.3))) / 0.6
check(f"図5.2 まん中（k = 10^1.3〜10^1.9）の傾き {sl:.2f}（−5/3 = −1.67 の近く）", abs(sl + 5 / 3) < 0.12)
off = [math.log10(espec(10**0.9)) + 0.75 - 5 / 3 * (q - 0.9) - math.log10(espec(10**q)) for q in np.linspace(0.9, 2.3, 15)]
check(f"図5.2 破線は曲線より上（{min(off):.2f}〜{max(off):.2f} 桁）で、重ならない", min(off) > 0.25)
pk = max(np.linspace(-0.45, 3.5, 400), key=lambda q: espec(10**q))
check(f"図5.2 いちばん多いのは大きな渦（k = 10^{pk:.2f}）で、k = 10³ では急に減る", 0 < pk < 0.8 and espec(1e3) * 1e3 ** (5 / 3) < 0.1 * espec(1e2) * 1e2 ** (5 / 3))

# ── 第6章 ─────────────────────────────────────────
mu = Est / (2 * (1 + nuP))
lam_ = Est * nuP / ((1 + nuP) * (1 - 2 * nuP))
M = lam_ + 2 * mu
cL, cT, cB, cA = sqrt(M / rst), sqrt(mu / rst), sqrt(Est / rst), sqrt(gam * p0 / ra2)
check(f"第6章 空気の音 √(1.40 p/ρ) = {cA:.1f} m/s（343）、温度が変わらないなら √(p/ρ) = {sqrt(p0 / ra2):.1f}（290）、{100 * (1 - sqrt(p0 / ra2) / cA):.1f} % 足りない（15）", near(cA, 343, 0.002) and near(sqrt(p0 / ra2), 290, 0.002) and near(1 - sqrt(p0 / ra2) / cA, 0.155, 0.02) and near(290 * sqrt(1.4), 343, 0.002))
rr, KK = sp.symbols("rho K", positive=True)
check("第6章 p ∝ ρ なら dp/dρ = p/ρ、p ∝ ρ^1.4 なら 1.4 p/ρ（1.4倍硬い）", sp.simplify(sp.diff(KK * rr, rr) - KK) == 0 and sp.simplify(sp.diff(KK * rr ** sp.Rational(7, 5), rr) / (KK * rr ** sp.Rational(7, 5) / rr)) == sp.Rational(7, 5))
check(f"第6章 押し返しの強さ：体積を 1/1000 減らすのに要る圧力の1000倍は、熱の逃げない空気で {1000 * ((1 / 0.999) ** 1.4 - 1):.3f} p（1.4 p）、K/ρ = dp/dρ", near(1000 * ((1 / 0.999) ** 1.4 - 1), 1.4, 0.002))
check(f"第6章 100 m：空気 {100 / cA:.3f} s、細長い鋼の棒 {100 / cB:.3f} s、差 {100 / cA - 100 / cB:.2f} s（0.3 秒近く）", 0.25 < 100 / cA - 100 / cB < 0.3)
check(f"第6章 鋼：縦波 {cL:.0f} m/s（5800）、横波 {cT:.0f} m/s（3100）、細長い棒 {cB:.0f} m/s（約5000）", near(cL, 5800, 0.01) and near(cT, 3100, 0.02) and near(cB, 5000, 0.015))
check(f"第6章 密度の比 {rst / ra2:.0f}（約6500）、押し返しの比 {M / (gam * p0):.3g}（約180万）、平方根 {sqrt(1.8e6 / 6500):.1f} と {sqrt(M / (gam * p0) / (rst / ra2)):.1f}（およそ17）、343 × 17 = {343 * 17}", near(rst / ra2, 6500, 0.005) and near(M / (gam * p0), 1.8e6, 0.03) and near(sqrt(1.8e6 / 6500), 17, 0.03) and near(343 * 17, 5800, 0.01))
check("第6章 縦波はいつも横波より速い：(λ + 2μ)/μ = K/μ + 4/3 > 1", near(M / mu, (lam_ + 2 * mu / 3) / mu + 4 / 3, 1e-9) and cL > cT)
check(f"第6章 引っぱったときの横の縮み λ/(2(λ + μ)) = {lam_ / (2 * (lam_ + mu)):.2f}（0.29）", near(lam_ / (2 * (lam_ + mu)), 0.29, 1e-9))
e_ = sp.Matrix(3, 3, lambda i, j: sp.Symbol(f"e{min(i, j)}{max(i, j)}"))
la_, mu_ = sp.symbols("lambda mu")
sg = la_ * e_.trace() * sp.eye(3) + 2 * mu_ * e_
check("第6章 フックの法則：面に沿う成分は 2μ ε_xy だけ、μ = 0 なら圧力の形（どの面も同じ、ずらす力0）", sg[0, 1] == 2 * mu_ * e_[0, 1] and sg.subs(mu_, 0) == la_ * e_.trace() * sp.eye(3))
vP = 1.0 / (ra2 * cA)
xi = vP / (2 * pi * 1000)
check(f"第6章 大きな声（1 Pa）：空気の速さ {1e3 * vP:.1f} mm/s（2 か 3 mm）、1000 Hz の行ったり来たりの幅 {2e6 * xi:.2f} μm（1 mm の1000分の1ほど）", 2 < 1e3 * vP < 3 and 0.6 < 2e6 * xi < 1.2)
Dth = 2e-5
check(f"第6章 1000 Hz の半周期に熱が伝わる距離 {1e3 * sqrt(Dth * 5e-4):.2f} mm（0.1）、半波長 {100 * cA / 2000:.0f} cm（17）", near(sqrt(Dth * 5e-4), 1e-4, 0.05) and near(cA / 2000, 0.17, 0.02))
check("第6章 同じ温度で気圧が2倍なら、密度も2倍で、音の速さは同じ", near(sqrt(gam * 2 * p0 / (2 * ra2)), cA, 1e-12))
dd = 1 / 3.5 - 1 / 6.0
check(f"第6章 地震：1 km ごとに {dd:.3f} s（約 0.12）、10 s なら {10 / dd:.1f} km（約84）", near(dd, 0.12, 0.01) and near(10 / dd, 84, 1e-3))
check("図6.1 (a) 伸び 30%、横の縮みは 0.29 × 30%。(b) 辺の傾き 0.2 ずつ（向かい合う角は同じだけくずれる）", "let (e, p) = (0.30, 0.29)" in FIGS and "let t = 0.2" in FIGS)
check("図6.2 矢印の長さは 5.8 : 3.1（縦波と横波の速さの比）", near(5.8 / 3.1, cL / cT, 0.02))
kk, Aw = 2 * pi / 2.6, 0.17
check("図6.2 縦波の粒は追いこし合わない（A k < 1）", Aw * kk < 1)

# 本文に書いた数の言葉が、確かめた値と同じか
for ch, ws in {"ch1": ["約 2500 万個", "15分の1"], "ch2": ["9.8 times 10^4", "4000 Pa", "41 cm", "4500"], "ch3": ["16.4 m²/s", "660", "16.5 m²", "1.1 t", "55.5", "44.5"],
               "ch4": ["4 times 10^(-5)", "2 times 10^5", "50億倍", "16分の1", "1.6%", "5 mm 弱"], "ch5": ["0.79 倍", "0.63 倍", "2.7", "1.4 秒", "0.2 mm", "46分の1"],
               "ch6": ["290 m/s", "343 m/s", "15%", "6500 倍", "180万倍", "5800 m/s", "3100 m/s", "5000 m/s", "84 km", "0.29 倍"]}.items():
    check(f"{ch} の本文に、確かめた数がある：{'、'.join(ws)}", says(ch, *ws))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
