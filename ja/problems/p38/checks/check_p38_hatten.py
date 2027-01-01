#!/usr/bin/env python3
"""問題集 第38巻「量子力学Ⅰ」発展1〜5・総合1 の検算（係 丙）。
問題文の答え・解説の要になる途中の結果・図の数・「よくある誤り」の値・確かめの極限を、解説の式をなぞらずに確かめる。
式は SymPy で、値は数値（フーリエ変換による時間発展、固有関数の和、微分方程式の数値解、数値積分）で確かめる。
使い方: python3 -B ja/problems/p38/checks/check_p38_hatten.py   （各行が OK なら合格）"""
import cmath
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq, minimize_scalar

pi = math.pi
h, hb, kB = 6.63e-34, 1.055e-34, 1.38e-23
me, mn, mHe, mR = 9.11e-31, 1.675e-27, 6.64e-27, 1.44e-25
qe = 1.60e-19
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, rel=1e-6, abs_=1e-12):
    return abs(a - b) <= max(abs_, rel * abs(b))


def sig(a, n):
    """有効数字 n けたに四捨五入した文字列（丸める前の値を、解説の ≈ の値とくらべる）。"""
    return f"{a:.{n - 1}e}"


def zero(e):
    return sp.simplify(e) == 0


x, t, k = sp.symbols("x t k", real=True)
m, H, g, w, L, s, d, a = sp.symbols("m hbar g omega L s d a", positive=True)

# ══ 発展1　2スリットの縞は、どこで決まるか ══════════════════════════
al = H * t / (2 * m)
T = sp.symbols("T", positive=True)
alT = H * T / (2 * m)
check("発展1(1) 平方完成：kx − αk² = −α(k − mx/(ℏt))² + mx²/(2ℏt)",
      zero(k * x - alT * k**2 + alT * (k - m * x / (H * T)) ** 2 - m * x**2 / (2 * H * T)))
u_ = np.linspace(-200, 200, 4000001)
for A in (0.7, 2.0):
    # 収束を助ける因子 e^(−εu²) をつけて ε→0 の値とくらべる
    eps = 2e-3
    val = np.trapezoid(np.exp((1j * A - eps) * u_**2), u_)
    check(f"発展1 与えた積分 ∫e^(iαu²)du = √(π/α)e^(iπ/4)、共役をとると e^(−iαu²) の値（α = {A}）",
          abs(val - cmath.sqrt(pi / A) * cmath.exp(1j * pi / 4)) < 5e-3 and abs(np.conj(val) - cmath.sqrt(pi / A) * cmath.exp(-1j * pi / 4)) < 5e-3)
check("発展1(1) (1/4π²)(2πm/ℏt) = m/(2πℏt)", zero(1 / (4 * sp.pi**2) * 2 * sp.pi * m / (H * T) - m / (2 * sp.pi * H * T)))
check("発展1(1) 幅 1/√α = √(2m/(ℏt)) が 1/a よりずっと小さい ⇔ t ≫ 2ma²/ℏ", zero(sp.solve(sp.Eq(2 * m / (H * T), 1 / a**2), T)[0] - 2 * m * a**2 / H))


def evolve(f0, X, tt):
    """ℏ = m = 1 の自由な粒子の時間発展（FFT）。"""
    kk = 2 * pi * np.fft.fftfreq(len(X), X[1] - X[0])
    return np.fft.ifft(np.fft.fft(f0) * np.exp(-0.5j * kk**2 * tt))


X = np.linspace(-1500, 1500, 2**17, endpoint=False)
dX = X[1] - X[0]
# |x| ≤ 1 の外では0の、左右対称でも実数でもない形（a = 1）
f0 = np.where(np.abs(X) < 1, (1 - X**2) ** 2 * (1 + 0.6 * X) * np.exp(1.5j * X), 0)
f0 = f0 / math.sqrt(np.sum(np.abs(f0) ** 2) * dX)
xs0 = X[np.abs(X) < 1]
fs0 = f0[np.abs(X) < 1]


def far(xv, tt):
    kv = xv / tt
    ft = np.array([np.sum(fs0 * np.exp(-1j * q * xs0)) * dX for q in kv])
    return np.abs(ft) ** 2 / (2 * pi * tt)


errs = []
for tt in (0.5, 5.0, 50.0):
    p = np.abs(evolve(f0, X, tt)) ** 2
    pick = slice(None, None, 97)
    errs.append(np.max(np.abs(p[pick] - far(X[pick], tt))) / p.max())
check(f"発展1(1) 遠くの式は、t = 50ma²/ℏ で誤差1%以内、t = 0.5ma²/ℏ では大きくずれる（{errs[0]:.2f}, {errs[1]:.3f}, {errs[2]:.4f}）",
      errs[2] < 0.01 and errs[0] > 0.1 and errs[0] > errs[1] > errs[2])

g1 = sp.integrate(sp.exp(-x**2 / (4 * s**2)) * sp.exp(-sp.I * k * x), (x, -sp.oo, sp.oo), conds="none")
check("発展1(2) e^(−x²/4s²) のフーリエ変換は 2√π s e^(−s²k²)", zero(g1 - 2 * sp.sqrt(sp.pi) * s * sp.exp(-s**2 * k**2)))
gd = sp.integrate(sp.exp(-(x - d / 2) ** 2 / (4 * s**2)) * sp.exp(-sp.I * k * x), (x, -sp.oo, sp.oo), conds="none")
check("発展1(2) 右へ d/2 ずらすと e^(−ikd/2) がかかる", zero(sp.simplify(gd / g1 - sp.exp(-sp.I * k * d / 2))))
Sg = H * T / (2 * m * s)
check("発展1(2) 2s²k² = x²/(2Σ²)（k = mx/ℏt、Σ = ℏt/(2ms)）", zero(2 * s**2 * (m * x / (H * T)) ** 2 - x**2 / (2 * Sg**2)))
De = 2 * sp.pi * H * T / (m * d)
check("発展1(2) 縞の数 2Σ/Δ = d/(2πs)", zero(2 * Sg / De - d / (2 * sp.pi * s)))
v_, D_ = sp.symbols("v D", positive=True)
lam_ = 2 * sp.pi * H / (m * v_)
check("発展1(2) t = D/v で Δ = λD/d、Σ = λD/(4πs)", zero(De.subs(T, D_ / v_) - lam_ * D_ / d) and zero(Sg.subs(T, D_ / v_) - lam_ * D_ / (4 * sp.pi * s)))
v1, d1, s1, D1 = 1.0e3, 1.0e-6, 0.050e-6, 1.0
t1 = D1 / v1
lam1 = h / (mHe * v1)
Del, Sig = 2 * pi * hb * t1 / (mHe * d1), hb * t1 / (2 * mHe * s1)
check("発展1(2) λ ≈ 1.0×10^-10 m、Δ = 0.10 mm、Σ ≈ 0.16 mm、約3.2本", sig(lam1, 2) == "1.0e-10" and sig(Del, 2) == "1.0e-04" and sig(lam1 * D1 / d1, 2) == "1.0e-04" and sig(Sig, 2) == "1.6e-04" and sig(2 * Sig / Del, 2) == "3.2e+00")
check("発展1(2) md²/ℏ ≈ 6.3×10^-5 s、t はその約16倍", sig(mHe * d1**2 / hb, 2) == "6.3e-05" and round(t1 / (mHe * d1**2 / hb)) == 16)


def two(xv, tv, sw=s1):  # ガウス型2つの、近似なしの時間発展
    s2 = 2 * sw**2 + 1j * hb * tv / mHe
    pre = (2 * pi * sw**2) ** -0.25 * cmath.sqrt(2 * sw**2 / s2) / math.sqrt(2)
    return pre * (np.exp(-(xv - d1 / 2) ** 2 / (2 * s2)) + np.exp(-(xv + d1 / 2) ** 2 / (2 * s2)))


xv = np.linspace(-0.8e-3, 0.8e-3, 80001)
p1 = np.abs(two(xv, t1)) ** 2
q1 = p1.max() * np.exp(-xv**2 / (2 * Sig**2)) * np.cos(pi * xv / Del) ** 2
check("発展1(2) 近似なしの時間発展と、包絡線×cos² が、山の高さの1%以内で一致。全体の確率は1", np.max(np.abs(p1 - q1)) < 0.01 * p1.max() and close(np.trapezoid(p1, xv), 1, 1e-3))
pk = xv[(xv > 1.6e-4) & (xv < 2.4e-4)][np.argmax(p1[(xv > 1.6e-4) & (xv < 2.4e-4)])]
check("発展1(3) 2本目の山は 0.20 mm の近く（包絡線によるずれは間隔の5%以内）、包絡線の指数 −0.79、高さ約0.45倍",
      abs(pk - 2 * Del) < 0.05 * Del and round((2 * Del) ** 2 / (2 * Sig**2), 2) == 0.79 and round(math.exp(-((2 * Del) ** 2) / (2 * Sig**2)), 2) == 0.45)
check("発展1(3) 全体の幅 2nδ 本分、n = 2 で 4δ ≤ 1/4 → δ ≤ 1/16 ≈ 0.06。正確な 1/(1 ± δ) でも 1/4 本分（1%以内）",
      close(4 / 16, 0.25) and round(1 / 16, 2) == 0.06 and close(2 * (1 / (1 - 1 / 16) - 1 / (1 + 1 / 16)), 0.25, 0.01))


def blur(n, dl):  # 速さ v(1±δ) の原子の、n 本目の山の位置の範囲（間隔で割る）
    pos = []
    for f in (1 - dl, 1 + dl):
        xx = np.linspace((n - 0.4) * Del, (n + 0.4) * Del, 40001)
        c2 = np.cos(mHe * d1 * xx / (2 * hb * D1 / (v1 * f))) ** 2
        pos.append(xx[np.argmax(c2)])
    return abs(pos[0] - pos[1]) / Del


check("発展1(3) 速さを変えて縞の山を探すと、0本目は動かず、1・2・3本目は 1/8・1/4・3/8 本分", blur(0, 1 / 16) < 1e-3 and all(close(blur(n, 1 / 16), n / 8, 0.01) for n in (1, 2, 3)))
check("発展1 確かめ d → 0：包絡線 ℏt/(2ms) は、広がりの式の t が大きいときの値", sp.limit(s * sp.sqrt(1 + (H * T / (2 * m * s**2)) ** 2) / (H * T / (2 * m * s)), T, sp.oo) == 1)
ts = mHe * s1**2 / hb
xm = np.linspace(-1.5e-6, 1.5e-6, 6001)
pm = np.abs(two(xm, 10 * ts)) ** 2
wing = np.sum(pm[np.abs(xm) > 0.25e-6]) / np.sum(pm)
envw = hb * 10 * ts / (2 * mHe * s1)
check(f"発展1 誤り1 ms²/ℏ ≈ 1.6×10^-7 s。10倍の時刻に (1) の式は原点に標準偏差 0.25 μm の山（|x| > 0.25 μm は 32%）と言うが、本当は ±0.50 μm の山に集まったまま（{100 * wing:.0f}%）",
      sig(ts, 2) == "1.6e-07" and round(envw * 1e6, 2) == 0.25 and wing > 0.75 and abs(abs(xm[np.argmax(pm)]) - 0.5e-6) < 0.1e-6)
bad = hb * t1 / (math.sqrt(2) * mHe * s1)
check("発展1 誤り2 指数を −x²/(2s²) とすると、包絡線は √2 倍の 0.22 mm、縞は約4.5本", close(bad / Sig, math.sqrt(2)) and sig(bad, 2) == "2.2e-04" and round(2 * bad / Del, 1) == 4.5)
check("発展1 誤り3 片側だけで数えると δ ≤ 1/8 ≈ 13%、本当の全体の幅は間隔の約半分", 2 * 1 / 8 == 0.25 and round(100 / 8) in (12, 13) and abs(blur(2, 1 / 8) - 0.5) < 0.02)
th = sp.symbols("theta0", real=True)
check("発展1 もう一歩：右の波に位相 α → |e^(iα)e^(−ikd/2) + e^(ikd/2)|² = 4cos²((kd − α)/2)", zero(sp.simplify(sp.expand_complex((sp.exp(sp.I * th - sp.I * k * d / 2) + sp.exp(sp.I * k * d / 2)) * (sp.exp(-sp.I * th + sp.I * k * d / 2) + sp.exp(-sp.I * k * d / 2))) - 4 * sp.cos((k * d - th) / 2) ** 2)))

# ══ 発展2　落ちる波束に、自由落下する人が乗る ════════════════════════
chi = sp.Function("chi")
Y, tau = sp.symbols("Y tau", real=True)
theta = -(m * g * t * x + m * g**2 * t**3 / 6) / H
for nm, c_ in (("平面波", sp.exp(sp.I * (k * Y - H * k**2 * tau / (2 * m)))),
               ("ガウス型", sp.exp(-Y**2 / (4 * s**2 * (1 + sp.I * H * tau / (2 * m * s**2)))) / sp.sqrt(1 + sp.I * H * tau / (2 * m * s**2)))):
    check(f"発展2 χ（{nm}）は力を受けない粒子の方程式の解", zero(sp.simplify((sp.I * H * sp.diff(c_, tau) + H**2 / (2 * m) * sp.diff(c_, Y, 2)) / c_)))
    ps = c_.subs({Y: x + g * t**2 / 2, tau: t}, simultaneous=True) * sp.exp(sp.I * theta)
    check(f"発展2(1) ψ = χe^(iθ) は V = mgx の方程式を満たす（χ：{nm}）", zero(sp.simplify((sp.I * H * sp.diff(ps, t) + H**2 / (2 * m) * sp.diff(ps, x, 2) - m * g * x * ps) / ps)))
check("発展2(1) θ(x, 0) = 0、∂θ/∂x = −mgt/ℏ、−ℏ∂θ/∂t = mg²t²/2 + mgx", theta.subs(t, 0) == 0 and zero(sp.diff(theta, x) + m * g * t / H) and zero(-H * sp.diff(theta, t) - m * g**2 * t**2 / 2 - m * g * x))
check("発展2 誤り3 ガウス型の χ では、いつでも中心 y = 0 で ∂χ/∂y = 0、つまり j_χ = 0", zero(sp.diff(c_, Y).subs(Y, 0)))
R, F = sp.Function("R", real=True), sp.Function("F", real=True)
chir = R(x) * sp.exp(sp.I * F(x))
psr = chir * sp.exp(sp.I * theta)
jx = lambda f: H / m * sp.im(sp.expand(sp.simplify(sp.conjugate(f) * sp.diff(f, x))))
check("発展2(2) j = j_χ − gt|χ|²（ある時刻の、任意の振幅と位相で）", zero(sp.simplify(jx(psr) - jx(chir) + g * t * R(x) ** 2)))
# 数値：重力の中で時間発展させて、落ちる距離と幅をくらべる（ℏ = m = 1、g = 2）
Xg = np.linspace(-60, 60, 4096, endpoint=False)
dg = Xg[1] - Xg[0]
kg = 2 * pi * np.fft.fftfreq(len(Xg), dg)
for M in (1.0, 3.0):
    ps = (2 * pi) ** -0.25 * np.exp(-Xg**2 / 4 + 0j)
    dt = 0.002
    for _ in range(1500):
        ps = ps * np.exp(-0.5j * dt * M * 2.0 * Xg)
        ps = np.fft.ifft(np.exp(-0.5j * dt * kg**2 / M) * np.fft.fft(ps))
        ps = ps * np.exp(-0.5j * dt * M * 2.0 * Xg)
    rho = np.abs(ps) ** 2
    mean = np.sum(Xg * rho) * dg
    sd = math.sqrt(np.sum((Xg - mean) ** 2 * rho) * dg)
    fk = np.abs(np.fft.fft(ps)) ** 2
    check(f"発展2(3) 質量 {M:g}：中心は −gt²/2 = −9、幅は √(1 + (t/2m)²)、運動量の平均は −mgt（重力の中の時間発展の計算で）",
          close(mean, -9, 1e-4) and close(sd, math.sqrt(1 + (3 / (2 * M)) ** 2), 1e-4) and close(np.sum(kg * fk) / np.sum(fk), -M * 6, 1e-4))
check("発展2(3) 落ちる距離 0.196 m（19.6 cm）", close(0.5 * 9.8 * 0.20**2, 0.196))
wn, wR = (math.hypot(1e-6, hb * 0.20 / (2 * M * 1e-6)) for M in (mn, mR))
check("発展2(3) 幅は中性子 6.3 mm、原子 73 μm（7.3×10^-5 m）、比は約86倍、質量の比も86倍", sig(wn, 2) == "6.3e-03" and sig(wR, 2) == "7.3e-05" and round(wn / wR) == 86 and round(mR / mn) == 86)
check("発展2 図1 の係数：σ_t = 3.1493 t cm（中性子）、原子の5倍の幅は 0.2 s で 0.37 mm", close(hb / (2 * mn * 1e-6) * 100, 3.1493, 1e-4) and round(5 * wR * 1e3, 2) == 0.37)
check("発展2 確かめ χ = 定数なら、iℏ∂ψ/∂t = ((mgt)²/2m + mgx)ψ", zero(sp.simplify(sp.I * H * sp.diff(sp.exp(sp.I * theta), t) / sp.exp(sp.I * theta) - (m * g * t) ** 2 / (2 * m) - m * g * x)))
bad2 = sp.exp(-sp.I * m * g * t * x / H)
check("発展2 誤り2 t だけの項を落とすと、方程式が (mg²t²/2)ψ だけ合わない", zero(sp.simplify((sp.I * H * sp.diff(bad2, t) + H**2 / (2 * m) * sp.diff(bad2, x, 2) - m * g * x * bad2) / bad2 + m * g**2 * t**2 / 2)))
P0 = sp.Function("P0")
yy = x + g * t**2 / 2
check("発展2 誤り3 χ が実数で静止していても、|χ(x + gt²/2)|² の変化は gt·∂|χ|²/∂y で、j = −gt|χ|² がないと連続の式が合わない", zero(sp.simplify((sp.diff(P0(yy), t) + sp.diff(-g * t * P0(yy), x)).doit())) and not zero(sp.diff(P0(yy), t).doit()))

# ══ 発展3　温めた箱 ══════════════════════════════════════════════


def box(ta, nmax=4000):  # ta = k_B T/E1。⟨E⟩/E1、C/k_B（ゆらぎから）
    n = np.arange(1, nmax, dtype=float)
    ww = np.exp(-(n * n - 1) / ta)
    z = ww.sum()
    e = (n * n * ww).sum() / z
    return e, ((n**4 * ww).sum() / z - e * e) / ta**2


lowC = lambda ta: 9 / ta**2 * math.exp(-3 / ta)
highC = lambda ta: 0.5 + 0.25 / math.sqrt(pi * ta)
check("発展3(1) 低温の式：τ = 0.1、0.2、0.3 で、和から求めた値と 0.5% 以内", all(close(box(ta)[1], lowC(ta), 5e-3) for ta in (0.1, 0.2, 0.3)))
check("発展3(1) Z ≈ (√(πτ) − 1)/2（τ = 5 で 10^-8 以内）", close(sum(math.exp(-n * n / 5) for n in range(1, 60)), (math.sqrt(5 * pi) - 1) / 2, 1e-8))
ta = sp.symbols("tau", positive=True)
Zh = (sp.sqrt(sp.pi * ta) - 1) / 2
Eh = ta**2 * sp.diff(Zh, ta) / Zh
check("発展3(1) dZ/dτ = √π/(4√τ)、⟨E⟩/E1 = (τ/2)/(1 − 1/√(πτ))", zero(sp.diff(Zh, ta) - sp.sqrt(sp.pi) / (4 * sp.sqrt(ta))) and zero(sp.simplify(Eh - ta / 2 / (1 - 1 / sp.sqrt(sp.pi * ta)))))
check("発展3(1) 高温で C/k_B − 1/2 のいちばん大きい項は 1/(4√(πτ))、符号は正", sp.limit((sp.diff(Eh, ta) - sp.Rational(1, 2)) * 4 * sp.sqrt(sp.pi * ta), ta, sp.oo) == 1)
check("発展3(1) 高温の式：τ = 20、100、500 で、和から求めた値と 0.2% 以内", all(close(box(q)[1], highC(q), 2e-3) for q in (20, 100, 500)))
mx = minimize_scalar(lambda q: -box(q)[1], bounds=(0.5, 20), method="bounded")
check("発展3(1) 山は k_BT ≈ 2.9E1、高さ約 0.56k_B。山は1つで、そのあと 1/2 より上から下がり続ける", round(mx.x, 1) == 2.9 and round(-mx.fun, 2) == 0.56 and np.all(np.diff([box(q)[1] for q in np.linspace(0.1, 2.8, 60)]) > 0) and np.all(np.diff([box(q)[1] for q in np.linspace(3.0, 60, 120)]) < 0) and all(box(q)[1] > 0.5 for q in (3, 10, 100, 1000)))


def dens(u, q, nmax=400):  # 確率密度 × L
    n = np.arange(1, nmax, dtype=float)
    ww = np.exp(-n * n / q)
    return float(np.sum(ww * 2 * np.sin(n * pi * u) ** 2) / ww.sum())


q = 1.0e4
check("発展3(2) 左の壁の近くの確率密度は (1/L)(1 − e^(−π²τx²/L²))（τ = 10^4、x = 0.001〜0.02L で 1% 以内）", all(close(dens(u, q), 1 - math.exp(-(pi**2) * q * u * u), 0.01) for u in (0.001, 0.003, 0.005, 0.01, 0.02)))
check("発展3(2) 正確には √(πτ)/(√(πτ) − 1) がかかる（10^-6 以内）", all(close(dens(u, 100.0), (1 - math.exp(-(pi**2) * 100 * u * u)) * math.sqrt(100 * pi) / (math.sqrt(100 * pi) - 1), 1e-6) for u in (0.01, 0.05, 0.1, 0.3)))
check("発展3(2) 図2：中ほどは 1/L より6%高い。右の壁の近くは左右対称", round(100 * (dens(0.5, 100.0) - 1)) == 6 and close(dens(0.97, 100.0), dens(0.03, 100.0), 1e-9))
kT = sp.symbols("theta_T", positive=True)
E1s = (2 * sp.pi * H) ** 2 / (8 * m * L**2)
check("発展3(2) E1 = π²ℏ²/(2mL²)、π²τ/L² = 2mk_BT/ℏ²（L が消える）", zero(E1s - sp.pi**2 * H**2 / (2 * m * L**2)) and zero(sp.pi**2 * kT / (E1s * L**2) - 2 * m * kT / H**2))
check("発展3(2) 厚さは運動エネルギー k_BT の粒子の波長の 1/2π、2倍の距離で 1 − e^(−4) ≈ 0.98", zero(2 * sp.pi * H / sp.sqrt(2 * m * kT) / (2 * sp.pi) - H / sp.sqrt(2 * m * kT)) and round(1 - math.exp(-4), 2) == 0.98)
check("発展3 図2 の印 x = L/(π√τ) = 0.0318L（τ = 100）、そこで 1 − 1/e = 0.632", round(1 / (pi * 10), 4) == 0.0318 and round(1 - math.exp(-1), 3) == 0.632)
E1e, E1h = (h * h / (8 * M * 1e-18) for M in (me, mHe))
check("発展3(3) E1 は電子 6.03×10^-20 J、ヘリウム原子 8.3×10^-24 J、温度は 4.4×10³ K（4.37×10³）と 0.60 K、比は約7300", sig(E1e, 3) == "6.03e-20" and sig(E1h, 2) == "8.3e-24" and sig(E1e / kB, 3) == "4.37e+03" and sig(E1h / kB, 2) == "6.0e-01" and sig(E1e / E1h, 2) == "7.3e+03")
kT3 = kB * 300
le, lh = (hb / math.sqrt(2 * M * kT3) for M in (me, mHe))
check("発展3(3) 300 K で k_BT = 4.14×10^-21 J、層の厚さは 1.2 nm と 0.014 nm（箱の 1.4%）", sig(kT3, 3) == "4.14e-21" and sig(le, 2) == "1.2e-09" and sig(lh, 2) == "1.4e-11" and le > 1e-9 and round(100 * lh / 1e-9, 1) == 1.4)
te, thh = kT3 / E1e, kT3 / E1h
check("発展3(3) 電子は τ ≈ 0.069、3/τ ≈ 43.7、9/τ² ≈ 1.9×10³、e^(−43.7) ≈ 10^-19、C ≈ 2×10^-16 k_B", round(te, 3) == 0.069 and round(3 / te, 1) == 43.7 and sig(9 / te**2, 2) == "1.9e+03" and sig(math.exp(-3 / te), 1) == "1e-19" and sig(lowC(te), 1) == "2e-16" and round(math.exp(2.3)) == 10)
check("発展3(3) ヘリウム原子は τ ≈ 500、C ≈ 0.506k_B（和でも同じ）", round(thh, -1) == 500 and round(highC(thh), 3) == 0.506 and round(box(thh)[1], 3) == 0.506)
check("発展3(3) 300 K の k_BT は約 0.026 eV", round(kT3 / qe, 3) == 0.026)
check("発展3 確かめ τ = 0.5 で 0.089 と 0.089、τ = 10 で 0.545 と 0.542", round(lowC(0.5), 3) == 0.089 and round(box(0.5)[1], 3) == 0.089 and round(highC(10), 3) == 0.545 and round(box(10)[1], 3) == 0.542)
Zb = sp.sqrt(sp.pi * ta) / 2
check("発展3 誤り1 Z = √(πτ)/2 とすると C はちょうど k_B/2", zero(sp.diff(ta**2 * sp.diff(Zb, ta) / Zb, ta) - sp.Rational(1, 2)))
check("発展3 誤り2 S だけ −1 を忘れると P(0) = −(1/L)/(√(πτ) − 1) < 0、両方で忘れると 1 − e^(…) で同じ形", zero((Zh - sp.sqrt(sp.pi * ta) / 2) / Zh + 1 / (sp.sqrt(sp.pi * ta) - 1)))
check("発展3 誤り3 300 K の電子に高温の式を使うと約 1.04k_B、第2項 0.54 が第1項 0.5 より大きい", round(highC(te), 2) == 1.04 and highC(te) - 0.5 > 0.5)

# ══ 発展4　波束の幅が従う運動方程式 ═══════════════════════════════
S = sp.Function("s", positive=True)(t)
be = m * sp.diff(S, t) / (2 * H * S)
gam = sp.Function("gamma", real=True)(t)
ps4 = (2 * sp.pi * S**2) ** sp.Rational(-1, 4) * sp.exp(-x**2 / (4 * S**2) + sp.I * be * x**2 + sp.I * gam)
res = sp.expand(sp.simplify((sp.I * H * sp.diff(ps4, t) + H**2 / (2 * m) * sp.diff(ps4, x, 2) - m * w**2 * x**2 / 2 * ps4) / ps4))
res = res.subs(sp.diff(S, t, 2), -w**2 * S + H**2 / (4 * m**2 * S**3)).subs(sp.diff(gam, t), -H / (4 * m * S**2))
check("発展4(1) β = mṡ/(2ℏs)、s̈ = −ω²s + ℏ²/(4m²s³)、γ̇ = −ℏ/(4ms²) で、シュレディンガー方程式を満たす", zero(res))
rho4 = sp.exp(-x**2 / (2 * S**2)) / (sp.sqrt(2 * sp.pi) * S)
check("発展4(1) 確率の連続の式 ∂ρ/∂t + ∂(2ℏβxρ/m)/∂x = 0", zero(sp.simplify(sp.diff(rho4, t) + sp.diff(2 * H * be * x / m * rho4, x))))
b_ = sp.symbols("beta", real=True)
mu = sp.I * b_ - 1 / (4 * s**2)
check("発展4(1) μ² = 1/(16s⁴) − β² − iβ/(2s²)、|μ|² = β² + 1/(16s⁴)", zero(sp.expand(mu**2) - (1 / (16 * s**4) - b_**2 - sp.I * b_ / (2 * s**2))) and zero(sp.expand(mu * sp.conjugate(mu)) - b_**2 - 1 / (16 * s**4)))
s0, u0, sm = sp.symbols("s_0 u_0 s_m", positive=True)
wv = H / (2 * m * s0)
sf = sp.sqrt(s0**2 - 2 * s0 * u0 * t + (u0**2 + wv**2) * t**2)
check("発展4(2) ω = 0 の解 s² = s0² − 2s0u0t + (u0² + (ℏ/2ms0)²)t² は、方程式と初めの条件を満たす", zero(sp.simplify(sp.diff(sf, t, 2) - H**2 / (4 * m**2 * sf**3))) and sf.subs(t, 0) == s0 and zero(sp.diff(sf, t).subs(t, 0) + u0))
tm = s0 * u0 / (u0**2 + wv**2)
check("発展4(2) その最小から 1/s_min² = 1/s0² + 4m²u0²/ℏ²", zero(sp.simplify(1 / sf.subs(t, tm) ** 2 - 1 / s0**2 - 4 * m**2 * u0**2 / H**2)))
check("発展4(2) u0 = 0 では s0√(1 + (ℏt/2ms0²)²)", zero(sp.simplify(sf.subs(u0, 0) ** 2 - s0**2 * (1 + (H * t / (2 * m * s0**2)) ** 2))))
smin = 1 / math.sqrt(1 / 1e-5**2 + (2 * mR * 1e-3 / hb) ** 2)
check("発展4(2) 2mu0/ℏ ≈ 2.7×10^6 /m、s_min ≈ 3.7×10^-7 m = 0.37 μm、s0/u0 = 10 ms", sig(2 * mR * 1e-3 / hb, 2) == "2.7e+06" and sig(smin, 2) == "3.7e-07" and sig(hb / (2 * mR * 1e-3), 2) == "3.7e-07" and close(1e-5 / 1e-3, 1e-2))
# 自由な粒子の時間発展（ℏ = m = 1）で、すぼまる波束の最小の幅
Xf = np.linspace(-200, 200, 2**14, endpoint=False)
s00, u00 = 5.0, 0.8
f4 = np.exp(-Xf**2 / (4 * s00**2) - 1j * u00 / (2 * s00) * Xf**2)
sds = []
for tt in np.linspace(4, 8, 401):
    r = np.abs(evolve(f4, Xf, tt)) ** 2
    sds.append(math.sqrt(np.sum(Xf**2 * r) / np.sum(r)))
check("発展4(2) β = −mu0/(2ℏs0) の波束を時間発展させると、最小の幅が式と一致（ℏ = m = 1、s0 = 5、u0 = 0.8）", close(min(sds), 1 / math.sqrt(1 / 25 + 4 * 0.64), 1e-4))
Kin = 4 * (b_**2 + 1 / (16 * s**4)) * s**2 * H**2 / (2 * m)
sdot = sp.symbols("sdot", real=True)
check("発展4(2) ⟨p²⟩/2m = mṡ²/2 + ℏ²/(8ms²)", zero(sp.expand(Kin.subs(b_, m * sdot / (2 * H * s))) - m * sdot**2 / 2 - H**2 / (8 * m * s**2)))
check("発展4 図1 s_min = s0/4 のとき (s/s0)² = 1 − 2q + (16/15)q²、最小は q = 15/16", close(1 - 2 * (15 / 16) + 16 / 15 * (15 / 16) ** 2, 1 / 16))
ss = sp.sqrt(H / (2 * m * w))
check("発展4(3) s* = √(ℏ/2mω) で s̈ = 0、γ̇ = −ω/2", zero(-w**2 * ss + H**2 / (4 * m**2 * ss**3)) and zero(-H / (4 * m * ss**2) + w / 2))
ph0 = sp.exp(-m * w * x**2 / (2 * H))
check("発展4(3) その形は Hφ = (ℏω/2)φ、指数は −x²/(4s*²)", zero(sp.simplify((-H**2 / (2 * m) * sp.diff(ph0, x, 2) + m * w**2 * x**2 / 2 * ph0) / ph0 - H * w / 2)) and zero(1 / (4 * ss**2) - m * w / (2 * H)))
check("発展4(3) 小さなずれ：微分は −ω² − 3ℏ²/(4m²s*⁴) = −4ω²", zero(sp.diff(-w**2 * s + H**2 / (4 * m**2 * s**3), s).subs(s, ss) + 4 * w**2))
check("発展4 確かめ 運動エネルギーとポテンシャルエネルギーは ℏω/4 ずつ", zero(H**2 / (8 * m * ss**2) - H * w / 4) and zero(m * w**2 * ss**2 / 2 - H * w / 4))
check("発展4 誤り1 指数を −x²/(2s²) とすると、第2項は4倍の ℏ²/(m²s³)、最小の幅は約 0.73 μm", zero((H**2 / (4 * m**2 * (s / sp.sqrt(2)) ** 3)) * sp.sqrt(2) - H**2 / (m**2 * s**3)) and round(1e6 / math.sqrt(1e10 + (mR * 1e-3 / hb) ** 2), 2) == 0.73)
check("発展4 誤り2 β̇ を落とすと ṡ² = ℏ²/(4m²s²) − ω²s²", zero(sp.solve(sp.Eq(0, -2 * H**2 / m * (1 / (16 * s**4) - (m * sdot / (2 * H * s)) ** 2) + m * w**2 / 2), sdot**2)[0] - H**2 / (4 * m**2 * s**2) + w**2 * s**2))
sol = solve_ivp(lambda _, y: [y[1], -y[0] + 0.25 / y[0] ** 3], (0, 4 * pi), [1.3, 0], rtol=1e-10, atol=1e-12, dense_output=True)
tv = np.linspace(0, 4 * pi, 2001)
hi, lo = 1.69, 0.25 / 1.69
check("発展4 もう一歩：大きな振れでも s² は角振動数 2ω の単振動", np.max(np.abs(sol.sol(tv)[0] ** 2 - ((hi + lo) / 2 + (hi - lo) / 2 * np.cos(2 * tv)))) < 1e-6)

# ══ 発展5　再生の途中の時刻 ══════════════════════════════════════
w3 = cmath.exp(-2j * pi / 3)
A5, B5 = -1j / math.sqrt(3), cmath.exp(1j * pi / 6) / math.sqrt(3)
check("発展5(1) 位相は、n が3の倍数で1、ほかは e^(−2πi/3)。A + 2Bcos(2πn/3) と一致", all(abs(cmath.exp(-2j * pi * n * n / 3) - (1 if n % 3 == 0 else w3)) < 1e-9 and abs(cmath.exp(-2j * pi * n * n / 3) - A5 - 2 * B5 * math.cos(2 * pi * n / 3)) < 1e-9 for n in range(1, 60)))
check("発展5(1) A + 2B = 1、A − B = e^(−2πi/3)、3B = 3/2 + i√3/2、|A|² = |B|² = 1/3", abs(A5 + 2 * B5 - 1) < 1e-12 and abs(A5 - B5 - w3) < 1e-12 and abs(3 * B5 - 1.5 - 0.5j * math.sqrt(3)) < 1e-12 and close(abs(A5) ** 2, 1 / 3) and close(abs(B5) ** 2, 1 / 3))
xg = np.linspace(0, 1, 8001)
ns = np.arange(1, 201)
ph = math.sqrt(2) * np.sin(np.outer(ns, pi * xg))


def expand(f):
    return np.trapezoid(ph * f, xg, axis=1)


def at(cn, fr):  # t = fr·T_rev での波動関数（固有関数の和）
    return (cn * np.exp(-2j * pi * ns.astype(float) ** 2 * fr)) @ ph


def ext(func, u):  # 奇関数・周期2の延長
    u = (np.asarray(u) + 1) % 2 - 1
    return np.where(u >= 0, func(np.abs(u)), -func(np.abs(u)))


shape = lambda u: u**2 * (1 - u) * np.exp(3j * u)  # でたらめに選んだ、壁で0の形
want = A5 * ext(shape, xg) + B5 * (ext(shape, xg + 2 / 3) + ext(shape, xg - 2 / 3))
check("発展5(1) ψ(x, T_rev/3) の式は、固有関数の和で時間発展させた値と一致（左右対称でない形で）", np.max(np.abs(at(expand(shape(xg)), 1 / 3) - want)) < 2e-3 * np.max(np.abs(want)) + 2e-4)


def packet(u, n0, sw=0.018):
    return np.exp(-(u - 0.25) ** 2 / (4 * sw**2) + 1j * n0 * pi * u)


def lump(p, c0, r=0.045):
    q_ = np.abs(xg - c0) < r
    return np.trapezoid(p[q_], xg[q_])


for n0 in (60, 61, 62):
    f5 = packet(xg, n0)
    f5 = f5 / math.sqrt(np.trapezoid(np.abs(f5) ** 2, xg))
    e5 = at(expand(f5), 1 / 3)
    p5 = np.abs(e5) ** 2
    j5 = np.imag(np.conj(e5) * np.gradient(e5, xg))
    check(f"発展5(2) n0 = {n0}：L/4、5L/12、11L/12 に 1/3 ずつ、向きは右・左・右、山の高さは初めの 1/3",
          all(close(lump(p5, c0), 1 / 3, 0.02) for c0 in (1 / 4, 5 / 12, 11 / 12)) and lump(j5, 1 / 4) > 0 and lump(j5, 5 / 12) < 0 and lump(j5, 11 / 12) > 0 and close(p5.max() / np.max(np.abs(f5) ** 2), 1 / 3, 0.02))
    e56 = np.abs(at(expand(f5), 5 / 6)) ** 2
    j56 = at(expand(f5), 5 / 6)
    j56 = np.imag(np.conj(j56) * np.gradient(j56, xg))
    check(f"発展5 もう一歩：n0 = {n0}、5T_rev/6 には L/12、7L/12、3L/4 に 1/3 ずつ、向きは左・右・左", all(close(lump(e56, c0), 1 / 3, 0.02) for c0 in (1 / 12, 7 / 12, 3 / 4)) and lump(j56, 1 / 12) < 0 and lump(j56, 7 / 12) > 0 and lump(j56, 3 / 4) < 0)
check("発展5(2) 図1：f の山 ∓1/4（周期2）を 2/3 ずらして −1〜2 に入るもの", sorted(round(z, 6) for c0 in (-0.25, 0.25) for j in range(-3, 4) for z in [c0 + 2 / 3 + 2 * j] if -1 <= z <= 2) == [round(5 / 12, 6), round(11 / 12, 6)] and sorted(round(z, 6) for c0 in (-0.25, 0.25) for j in range(-3, 4) for z in [c0 - 2 / 3 + 2 * j] if -1 <= z <= 2) == [round(z, 6) for z in (-11 / 12, -5 / 12, 13 / 12, 19 / 12)])
nq = sp.symbols("n", positive=True)
check("発展5(3) T_rev = 4mL²/(πℏ)、T_rev/3 に進む道のり 4n0L/3", zero(2 * sp.pi * H / (sp.pi**2 * H**2 / (2 * m * L**2)) - 4 * m * L**2 / (sp.pi * H)) and zero(nq * sp.pi * H / (m * L) * 4 * m * L**2 / (3 * sp.pi * H) - 4 * nq * L / 3))


def bounce(n0):  # 小さな刻みで、壁ではね返る粒子を追う
    pos, dr, left = 0.25, 1, 4 * n0 / 3
    while left > 1e-12:
        step = min(left, (1 - pos) if dr > 0 else pos)
        pos += dr * step
        left -= step
        if left > 1e-12:
            dr = -dr
    return pos, dr


check("発展5(3) 壁ではね返る粒子を追うと、n0 を3で割った余り 0・1・2 で L/4 右、5L/12 左、11L/12 右", all(close(bounce(n)[0], (1 / 4, 5 / 12, 11 / 12)[n % 3], 1e-9) and bounce(n)[1] == (1, -1, 1)[n % 3] for n in range(1, 40)))
check("発展5 確かめ φ1 では (A − B)φ1 = e^(−2πi/3)φ1、φ3 では元に戻る", close(2 * math.cos(2 * pi / 3), -1) and abs(A5 + 2 * B5 * math.cos(2 * pi) - 1) < 1e-12)
check("発展5 誤り1 折り返した山を忘れると確率の和は 2/3", close(abs(A5) ** 2 + abs(B5) ** 2, 2 / 3))
check("発展5 誤り3 L で割った余りだと、余り1で 7L/12（ほかの2つは場所だけ合う）", close((0.25 + 4 / 3) % 1, 7 / 12) and close((0.25 + 8 / 3) % 1, 11 / 12) and close((0.25 + 4) % 1, 0.25))

# ══ 総合1　1個の原子を、箱に入れて、放して、写す ═════════════════════
Lb = 1.0e-6
E1b = h * h / (8 * mR * Lb**2)
check("総合1(1) E1 ≈ 3.8×10^-31 J（3.82）、E1/k_B ≈ 2.8×10^-8 K = 28 nK", sig(E1b, 3) == "3.82e-31" and sig(E1b / kB, 2) == "2.8e-08")
lT = h / math.sqrt(3 * mR * kB * 300)
check("総合1(1) 300 K の波長 1.6×10^-11 m = 0.016 nm、2L の約13万分の1。x の向きの k_BT/2 は E1 の約54億倍で、n は約7万", sig(lT, 2) == "1.6e-11" and round(2 * Lb / lT / 1e4) == 13 and round(0.5 * kB * 300 / E1b / 1e8) == 54 and round(math.sqrt(0.5 * kB * 300 / E1b) / 1e4) == 7)
pr = 2 * quad(lambda z: math.sin(pi * z) ** 2, 0.25, 0.75)[0]
check("総合1(2) 確率 1/2 + 1/π = 0.818、1000枚で 818 ± 12 枚", close(pr, 0.5 + 1 / pi, 1e-9) and round(pr, 3) == 0.818 and round(1000 * pr) == 818 and round(math.sqrt(1000 * pr * (1 - pr))) == 12)
z_ = sp.symbols("z", real=True)
f_, g_ = sp.Function("f"), sp.Function("g2")
V1, V2 = sp.Function("V1"), sp.Function("V2")
ft = (-H**2 / (2 * m) * sp.diff(f_(x, t), x, 2) + V1(x) * f_(x, t)) / (sp.I * H)
gt = (-H**2 / (2 * m) * sp.diff(g_(z_, t), z_, 2) + V2(z_) * g_(z_, t)) / (sp.I * H)
lhs = sp.I * H * (ft * g_(z_, t) + f_(x, t) * gt)
rhs = -H**2 / (2 * m) * (sp.diff(f_(x, t) * g_(z_, t), x, 2) + sp.diff(f_(x, t) * g_(z_, t), z_, 2)) + (V1(x) + V2(z_)) * f_(x, t) * g_(z_, t)
check("総合1(3) 積 ψ1ψ2 は、V1 + V2 の2次元の方程式を満たす", zero(sp.expand(lhs - rhs)))
q = h / 780e-9
vb = q / mR
check("総合1(4) q = 8.5×10^-28 kg·m/s、v ≈ 5.9 mm/s、増えは (2L/λ)²E1 ≈ 6.6E1", sig(q, 2) == "8.5e-28" and sig(vb, 2) == "5.9e-03" and round((2000 / 780) ** 2, 1) == 6.6 and close(q * q / (2 * mR) / E1b, (2000 / 780) ** 2, 1e-9))
ka = 2 * pi * Lb / 780e-9
psk = math.sqrt(2) * np.sin(pi * xg) * np.exp(1j * ka * xg)
dps = np.gradient(psk, xg)
check("総合1(4) 数値積分でも ⟨p⟩ = q、⟨p²⟩ = (πℏ/L)² + q²", close(np.trapezoid(np.imag(np.conj(psk) * dps), xg), ka, 1e-4) and close(np.trapezoid(np.abs(dps) ** 2, xg), pi**2 + ka**2, 1e-4))
# (5)(7)：ℏ = m = L = 1 で時間発展させる。k0 = ka（実際の値と同じ比）、T0 = ℏt1/(mL²)
T0 = hb * 0.020 / (mR * Lb**2)
Xs = np.linspace(-600, 900, 2**17, endpoint=False)
dXs = Xs[1] - Xs[0]
p0 = np.where(np.abs(Xs) < 0.5, math.sqrt(2) * np.cos(pi * Xs) * np.exp(1j * ka * Xs), 0)
s02 = 1 / 12 - 1 / (2 * pi**2)
okm = True
for tt in (0.7, 3.0, T0):
    r = np.abs(evolve(p0, Xs, tt)) ** 2
    nrm = np.sum(r) * dXs
    mn_ = np.sum(Xs * r) * dXs / nrm
    # 裾が 1/y⁴ でゆっくり減るので、分散の数値は少しだけ小さめに出る
    sd2 = np.sum((Xs - mn_) ** 2 * r) * dXs / nrm
    okm &= close(mn_, ka * tt, 0.01) and close(sd2, s02 + (pi * tt) ** 2, 0.03)
check("総合1(5) 時間発展の計算で ⟨y⟩ = vt、σ² = σ0² + (πℏt/mL)²（3つの時刻で）", okm)
check("総合1(5) σ0 = 0.18L", round(math.sqrt(s02), 2) == 0.18)
wb = pi * hb * 0.020 / (mR * Lb)
check("総合1(5) 20 ms：横へ 1.2×10^-4 m、下へ 2.0×10^-3 m、幅 4.6×10^-5 m（h/2 を使っても同じ）", sig(vb * 0.020, 2) == "1.2e-04" and sig(0.5 * 9.8 * 0.020**2, 2) == "2.0e-03" and sig(wb, 2) == "4.6e-05" and sig(h * 0.020 / (2 * mR * Lb), 2) == "4.6e-05")
ftk = lambda kk: quad(lambda y: math.sqrt(2) * math.cos(pi * y) * math.cos(kk * y), -0.5, 0.5)[0]
check("総合1(6) |φ̃1(0)|² = 8L/π² ≈ 0.81L、|φ̃1(±π/L)|² = L/2、比は約1.6（逆は 0.62）", close(ftk(0) ** 2, 8 / pi**2) and round(8 / pi**2, 2) == 0.81 and close(ftk(pi) ** 2, 0.5) and round(16 / pi**2, 1) == 1.6 and round(pi**2 / 16, 2) == 0.62)
qs = np.linspace(-20, 20, 801)
vals = np.array([ftk(z) ** 2 for z in qs])
check("総合1(6) まん中がいちばん高く、−3π/L〜3π/L では山は1つ。図1 の式 cos²(πq/2)/(1 − q²)² と一致", np.argmax(vals) == 400 and np.all(np.diff(vals[(qs >= 0) & (qs <= 3 * pi - 0.05)]) < 0) and all(close(ftk(pi * z) ** 2 / ftk(0) ** 2, (math.cos(pi * z / 2) / (1 - z * z)) ** 2, 1e-6) for z in (0.3, 0.8, 1.5, 2.4)))
check("総合1(6) 図1 の説明：k' = ±3π/L で0、その外の山の高さはまん中の 0.5%", abs(ftk(3 * pi)) < 1e-9 and round(1000 * np.max(vals[qs > 3 * pi]) / vals[400]) == 5)
check("総合1(6) 長さ L で切れた波 e^(iπy/L) の運動量の分布は、中心から 2π/L 離れて初めて0になる", abs(quad(lambda y: math.cos(2 * pi * y), -0.5, 0.5)[0]) < 1e-12 and quad(lambda y: math.cos(pi * y), -0.5, 0.5)[0] > 0.6)
check("総合1(6) mL²/ℏ ≈ 1.4 ms ≪ 20 ms、図1 の目盛り 0.118 mm と 0.046 mm", sig(mR * Lb**2 / hb, 2) == "1.4e-03" and round(vb * 20, 3) == 0.118 and round(wb * 1e3, 3) == 0.046)
rT = np.abs(evolve(p0, Xs, T0)) ** 2
pred = np.array([ftk(z) ** 2 for z in (np.linspace(-6, 6, 25))]) / (2 * pi * T0)
got = np.interp(ka * T0 + np.linspace(-6, 6, 25) * T0, Xs, rT)
check("総合1(6) 20 ms の分布は、|φ̃1(k')|² を引きのばした形と 2% 以内で一致（時間発展の計算で）", np.max(np.abs(got - pred)) < 0.02 * pred.max())
check("総合1(7) t1 に面の右側にいる確率は 1/2（時間発展の計算で）、初めは0", close(np.sum(rT[Xs > ka * T0]) * dXs, 0.5, 2e-3) and np.sum(np.abs(p0[Xs > 10]) ** 2) == 0)
# 確率流を時刻で積分する（中心が面に着くまで）
yw, tw = 12.0, 12.0 / ka
kf = np.linspace(-150, 170, 32001)
dk = kf[1] - kf[0]
u = kf - ka
with np.errstate(divide="ignore", invalid="ignore"):
    ff = 2 * math.sqrt(2) * pi * np.cos(u / 2) / (pi**2 - u**2)
ff = np.where(np.isfinite(ff), ff, math.sqrt(2) / 2)
tj = np.linspace(0, tw, 801)[1:]
jt = []
for tt in tj:
    e = ff * np.exp(1j * kf * yw - 0.5j * kf**2 * tt)
    a0, a1 = np.sum(e) * dk / (2 * pi), np.sum(1j * kf * e) * dk / (2 * pi)
    jt.append((np.conj(a0) * a1).imag)
check(f"総合1(7) 面での確率流 j を時刻で積分しても 1/2（{np.trapezoid(jt, tj):.4f}）", close(np.trapezoid(jt, tj), 0.5, 0.01))
Tr = h / E1b
check("総合1(8) T_rev ≈ 1.7×10^-3 s、半分は 0.87 ms（8.7×10^-4 s）、進む道のりは約 5.13 μm = 5.13L", sig(Tr, 2) == "1.7e-03" and sig(Tr / 2, 2) == "8.7e-04" and round(vb * Tr / 2 / Lb, 2) == 5.13 and round(5.9 * 0.87, 2) == 5.13)
ck = expand(psk)
hf = at(ck, 0.5)
check("総合1(8) ψ(x, T_rev/2) = −e^(iqL/ℏ)φ1 e^(−iqx/ℏ)（固有関数の和で）", np.max(np.abs(hf + np.exp(1j * ka) * math.sqrt(2) * np.sin(pi * xg) * np.exp(-1j * ka * xg))) < 0.01)
ov = lambda f: abs(np.trapezoid(math.sqrt(2) * np.sin(pi * xg) * f, xg)) ** 2
check("総合1(8) 同じ向きの光子で、基底状態の割合が 1.00 に戻る。時間を 5% ずらすと戻らない", close(ov(hf * np.exp(1j * ka * xg)), 1, 2e-3) and ov(at(ck, 0.525) * np.exp(1j * ka * xg)) < 0.9)


def hits(x0, run):
    return math.floor(x0 + run)


run = vb * Tr / 2 / Lb
hs = {hits(z, run) for z in np.linspace(0.01, 0.99, 99)}
check("総合1(8) 古典的な粒子が壁に当たる回数は、初めの位置で5回（左向き）か6回（右向き）、境は x0 = 0.87L", hs == {5, 6} and hits(0.80, run) == 5 and hits(0.95, run) == 6 and round(6 - run, 2) == 0.87)
check("総合1 確かめ 速さのばらつき πℏ/(mL) ≈ 2.3 mm/s、20 ms で 46 μm", round(pi * hb / (mR * Lb) * 1e3, 1) == 2.3 and round(pi * hb / (mR * Lb) * 0.020 * 1e6) == 46)
r2 = 2000 / 780
check("総合1 誤り1 (πℏ/L + q)²/2m − E1 ≈ 11.7E1、−q では別の値（約 1.4E1）", round((1 + r2) ** 2 - 1, 1) == 11.7 and round((1 - r2) ** 2 - 1, 1) == 1.4)
gw = hb * 0.020 / (2 * mR * math.sqrt(s02) * Lb)
check("総合1 誤り2 ガウス型の式では約 41 μm、46 μm より1割ほど小さい", round(gw * 1e6) == 41 and round(hb * 0.020 / (2 * mR * 0.18 * Lb) * 1e6) == 41 and 0.08 < 1 - gw / wb < 0.15)
check("総合1 誤り3 逆向きの光子なら e^(−2iqx/ℏ) で、エネルギーは約 27E1", round(1 + (2 * r2) ** 2) == 27)

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
