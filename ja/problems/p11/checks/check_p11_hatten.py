#!/usr/bin/env python3
"""問題集 第11巻「粒子から場へ」発展1〜5・総合1〜2 の検算（係 丙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・もう一歩・図の数値を、解説の式をなぞらずに確かめる。
式は SymPy で、値は数値（小さな刻みで弦やおもりを追う計算、数値積分）で確かめる。≈ の値は、丸める前の値を四捨五入して比べる。
使い方: python3 -B ja/problems/p11/checks/check_p11_hatten.py   （各行が OK なら合格）"""
import cmath
import math
import sys

import sympy as sp

ok_all = True
pi = math.pi


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(a - b)) == 0


def close(a, b, rel=1e-9, abs_=1e-12):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def sig(x, n):
    """有効数字 n 桁に四捨五入した値（文字列）。"""
    return f"{float(x):.{n - 1}e}"


def r_eq(x, shown, n):
    """x を有効数字 n 桁に丸めると shown になるか。"""
    return sig(x, n) == sig(shown, n)


def simpson(f, a, b, n=4000):
    h = (b - a) / n
    s = f(a) + f(b)
    for i in range(1, n):
        s += (4 if i % 2 else 2) * f(a + i * h)
    return s * h / 3


t, s, x, y, r = sp.symbols("t s x y r", real=True)
Z, M, V, tau, om, t0, S, v, k, g, A, b, d, a, L, h, rho, be = sp.symbols("Z M V tau omega t_0 S v k g A b d a L h rho beta", positive=True)

# ══ 発展1　弦についたおもりと、崩れる波の形 ═══════════════════════════
yin = sp.Function("yin")(t)
ym = sp.Function("ym")(t)
f = sp.Function("f")
gg = sp.Function("gg")
u1 = f(x - v * t) + gg(x + v * t)
check("発展1(1) 右へ進む波の傾き＝−速度/v、左へ進む波の傾き＝＋速度/v",
      eq((sp.diff(f(x - v * t), x) + sp.diff(f(x - v * t), t) / v).doit(), 0) and eq((sp.diff(gg(x + v * t), x) - sp.diff(gg(x + v * t), t) / v).doit(), 0))
vin, vm, am = sp.symbols("vin vm am", real=True)  # 来る波の速度、おもりの速度・加速度
slopeL = -vin / v + (vm - vin) / v
slopeR = -vm / v
force = (S * slopeR - S * slopeL).subs(S, Z * v)
check("発展1(1) 左の傾き (1/v)(y'−2y_in')、合力 2Z(y_in'−y')、τ=M/(2Z)", eq(slopeL, (vm - 2 * vin) / v) and eq(force, 2 * Z * (vin - vm)))
CA = 1 / (1 - sp.I * om * tau)
check("発展1(2) C/A=1/(1−iωτ) は (−ω²τ−iω)C=−iωA を満たし、B/A=iωτ/(1−iωτ)", eq((-om**2 * tau - sp.I * om) * CA + sp.I * om, 0) and eq(CA - 1, sp.I * om * tau / (1 - sp.I * om * tau)))
check("発展1(2) T=1/(1+ω²τ²)、R=ω²τ²/(1+ω²τ²)、R+T=1",
      eq(sp.simplify(CA * sp.conjugate(CA)), 1 / (1 + om**2 * tau**2)) and eq(sp.simplify((CA - 1) * sp.conjugate(CA - 1)), om**2 * tau**2 / (1 + om**2 * tau**2)))
tn = 0.40e-3 / (2 * 0.20)
check("発展1(2) τ=1.0 ms、半分通る振動数 約160 Hz（159.2）", close(tn, 1.0e-3) and r_eq(1 / (2 * pi * tn), 160, 2))
y1 = V * t - V * tau * (1 - sp.exp(-t / tau))
y2 = V * t0 - V * tau * (1 - sp.exp(-t0 / tau)) * sp.exp(-(t - t0) / tau)
check("発展1(3) y(t) は2つの区間で微分方程式を満たし、t=0 で止まり、t0 で位置と速度がつながる",
      eq(tau * sp.diff(y1, t, 2) + sp.diff(y1, t), V) and eq(tau * sp.diff(y2, t, 2) + sp.diff(y2, t), 0) and sp.diff(y1, t).subs(t, 0) == 0 and y1.subs(t, 0) == 0
      and eq(y1.subs(t, t0), y2.subs(t, t0)) and eq(sp.diff(y1, t).subs(t, t0), sp.diff(y2, t).subs(t, t0)))
E0 = sp.exp(-t0 / tau)
Er = Z * (sp.integrate((sp.diff(y1, t) - V)**2, (t, 0, t0)) + sp.integrate(sp.expand(sp.diff(y2, t)**2), (t, t0, sp.oo)))
check("発展1(3) はね返るエネルギー Zτ V²(1−e^{−t0/τ})、途中の形 (ZV²τ/2)[(1−E0²)+(1−E0)²]",
      eq(sp.simplify(Er), Z * V**2 * tau * (1 - E0)) and eq(Z * V**2 * tau / 2 * ((1 - E0**2) + (1 - E0)**2), Z * V**2 * tau * (1 - E0)))
q = sp.symbols("q", positive=True)
fr = (1 - sp.exp(-q)) / q
check("発展1(3) 割合は急な坂で1、ゆるやかな坂で0（τ/t0 に近づく）、t0=2τ で 0.43", sp.limit(fr, q, 0) == 1 and sp.limit(fr, q, sp.oo) == 0 and sp.limit(fr * q, q, sp.oo) == 1 and round(float(fr.subs(q, 2)), 2) == 0.43)
check("発展1(3) ゆるやかな坂のはね返り ZV²τ=(1/2)MV²", eq((Z * V**2 * tau).subs(tau, M / (2 * Z)), M * V**2 / 2))
check("発展1 e^{-1}≈0.368、e^{-2}≈0.135、1−e^{-2}≈0.865", round(math.exp(-1), 3) == .368 and round(math.exp(-2), 3) == .135 and round(1 - math.exp(-2), 3) == .865)
Y = lambda T: T - (1 - math.exp(-T)) if T <= 2 else 2 - (1 - math.exp(-2)) * math.exp(-(T - 2))
check("発展1(3) t0=2τ：t0 で 0.57h、4τ で 0.94h（h=2Vτ）", round(Y(2) / 2, 2) == .57 and round(Y(4) / 2, 2) == .94)
# 弦とおもりを直接、細かい時間で追う（V=1, τ=1, Z=1, M=2）
n1 = 2000
dt = 1 / n1
yv = yw = Ere = Etr = 0.0
y_at = {}
for i in range(20 * n1):
    vi = 1.0 if (i + .5) * dt < 2 else 0.0
    wn = (yw * (1 - dt / 2) + dt * vi) / (1 + dt / 2)
    wm = (yw + wn) / 2
    yv += wm * dt
    yw = wn
    Ere += (wm - vi)**2 * dt
    Etr += wm**2 * dt
    if i + 1 in (2 * n1, 4 * n1):
        y_at[(i + 1) // n1] = yv
check("発展1 細かい時間で追った結果：y(2τ)、y(4τ)、はね返り 0.43、透過 0.57、和が1、最後は高さ h",
      abs(y_at[2] - Y(2)) < 1e-5 and abs(y_at[4] - Y(4)) < 1e-5 and round(Ere / 2, 2) == .43 and round(Etr / 2, 2) == .57 and abs(Ere + Etr - 2) < 1e-5 and abs(yv - 2) < 1e-5)
i1 = simpson(lambda T: (1 - math.exp(-T))**2, 0, 2)
i2 = (1 - math.exp(-2))**2 / 2
check("発展1 確かめ：坂のあいだ 0.762τ、坂のあと 0.374τ、合わせて 1.14、送った2に対して 0.57", round(i1, 3) == .762 and round(i2, 3) == .374 and round(i1 + i2, 2) == 1.14 and round((i1 + i2) / 2, 2) == .57)
check("発展1 誤り1：τ=M/Z なら約80 Hz、R+T=1 はそのままでも成り立つ", r_eq(1 / (2 * pi * 2e-3), 80, 2))
check("発展1 誤り2：|C/A|=1/2 は ωτ=√3、約280 Hz（275.7）、そのとき T=1/4", r_eq(math.sqrt(3) / (2 * pi * 1e-3), 280, 2) and close(1 / (1 + 3), .25))
check("発展1 誤り3：坂のあとの反射を落とすと 0.25（0.245）、t0 での速度 0.865V", round((1 - math.exp(-4)) / 4, 2) == .25 and round(1 - math.exp(-2), 3) == .865)
K = sp.symbols("K", positive=True)
CK = 1 / (1 + sp.I * K / (2 * Z * om))
check("発展1 もう一歩：ばねなら 2Z(−iω)(A−C)=KC、T=1/(1+(K/2Zω)²)", eq(2 * Z * (-sp.I * om) * (1 - CK) - K * CK, 0) and eq(sp.simplify(CK * sp.conjugate(CK)), 1 / (1 + (K / (2 * Z * om))**2)))
check("発展1 図2：時刻4τの左の弦のいちばん低いところ（x=−2vτ）は h−0.865Vτ", close(2 + (Y(2) - 2), 2 - (1 - math.exp(-2))))

# ══ 発展2　はね返さずに渡す ═══════════════════════════════════════
lnQ = math.log(1 / 4)
H = lambda N: (2 / (1 + math.exp(lnQ / N)))**N
En = lambda N: (4 * math.exp(lnQ / N) / (1 + math.exp(lnQ / N))**2)**N
ss = sp.symbols("ss", real=True)
ser = sp.series(sp.log((1 + sp.exp(ss)) / 2), ss, 0, 3).removeO()
check("発展2(1) ln((1+e^s)/2)≈s/2+s²/8、(1+e^s)/2≈1+s/2+s²/4", eq(ser, ss / 2 + ss**2 / 8) and eq(sp.series((1 + sp.exp(ss)) / 2, ss, 0, 3).removeO(), 1 + ss / 2 + ss**2 / 4))
check("発展2(1) N→∞ で √(Z_a/Z_b)=2", abs(H(10**6) - 2) < 1e-5)
Lam, N = sp.symbols("Lambda N", positive=True)
check("発展2(2) ln[4q/(1+q)²]≈−s²/4、N 回で −Λ²/(4N)", eq(sp.series(sp.log(4 * sp.exp(ss) / (1 + sp.exp(ss))**2), ss, 0, 3).removeO(), -ss**2 / 4) and eq(N * (Lam / N)**2 / 4, Lam**2 / (4 * N)))
check("発展2(2) 失う割合×N は Λ²/4 に近づく", abs((1 - En(10**4)) * 10**4 / (lnQ**2 / 4) - 1) < 1e-3)
check("発展2(2) 高さの2乗×Z の比が、エネルギーの割合と同じ（N=1,4,7）", all(close(H(n)**2 / 4, En(n), 1e-12) for n in (1, 4, 7)))
check("発展2(3) 直接：1.6 倍、0.64。4か所：1.1716、1.3726、1.884→1.88、0.89", close(H(1), 1.6) and close(En(1), .64) and round(4 - 2 * math.sqrt(2), 4) == 1.1716 and round((4 - 2 * math.sqrt(2))**2, 4) == 1.3726 and round(H(4), 3) == 1.884 and round(H(4), 2) == 1.88 and round(En(4), 2) == .89 and close(H(4), (4 - 2 * math.sqrt(2))**4))
check("発展2(3) 近似：失う割合 1.39²/16≈0.12、残り 0.88。N=1 では残り 0.52", round(1.39**2 / 16, 2) == .12 and round(1 - lnQ**2 / 16, 2) == .88 and round(1 - 1.39**2 / 4, 2) == .52)
Nmin = next(n for n in range(1, 200) if 1 - En(n) <= .01)
check(f"発展2(3) 1%以下：1.39²/0.04≈48、正確に数えた最小の N は {Nmin}（およそ50か所）", round(1.39**2 / .04) == 48 and 47 <= Nmin <= 50)
check("発展2 √2≈1.4142、ln4≈1.39", round(math.sqrt(2), 4) == 1.4142 and round(math.log(4), 2) == 1.39)
rr = 4 - 2 * math.sqrt(2)
check("発展2 図1：高さ 1.17、1.37、1.61、1.88", [round(rr**i, 2) for i in range(1, 5)] == [1.17, 1.37, 1.61, 1.88])
check("発展2 誤り1：1.0001^10000≈2.7", round(1.0001**10000, 1) == 2.7)
check("発展2 誤り2：q=1/2 なら高さ 3.2 倍、エネルギー 0.62 倍（0.64 より少ない）", round((4 / 3)**4, 1) == 3.2 and round((8 / 9)**4, 2) == .62)
check("発展2 誤り3：1.88²≈3.5", round(1.88**2, 1) == 3.5 and round(H(4)**2, 1) == 3.5)
mn = min(((lnQ * p)**2 + (lnQ * (1 - p))**2, p) for p in [i / 100 for i in range(101)])
check("発展2 もう一歩：2か所なら、s を半分ずつにしたとき Σs² が最小で、エネルギーの割合も最大",
      mn[1] == .5 and max((4 * math.exp(lnQ * p) / (1 + math.exp(lnQ * p))**2 * 4 * math.exp(lnQ * (1 - p)) / (1 + math.exp(lnQ * (1 - p)))**2, p) for p in [i / 100 for i in range(101)])[1] == .5)

# ══ 発展3　はじける球 ═══════════════════════════════════════════
FF = sp.Function("FF")
ur = (FF(r - v * t) + FF(r + v * t)) / (2 * r)
check("発展3(1) u=[F(r−vt)+F(r+vt)]/(2r) は球対称の3次元の波動方程式を満たす", sp.simplify((sp.diff(ur, t, 2) - v**2 * (sp.diff(ur, r, 2) + 2 / r * sp.diff(ur, r))).doit()) == 0)
Fo = lambda q_: q_ if abs(q_) < 1 else 0.0           # 一様な球（A=b=1）
uo = lambda R, T: (Fo(R - T) + Fo(R + T)) / (2 * R)
check("発展3(2) r=4b：3b/v に +A/8、4b/v で0、5b/v の直前に −A/8、前後は0", close(uo(4, 3 + 1e-9), 1 / 8, 1e-6) and abs(uo(4, 4)) < 1e-12 and close(uo(4, 5 - 1e-9), -1 / 8, 1e-6) and uo(4, 2.9) == 0 and uo(4, 5.1) == 0)
check("発展3(2) 続く時間 2b/v=8.8×10⁻⁴ s", r_eq(.30 / 340, 8.8e-4, 2))
for nm, uf in (("一様", lambda q_: 1.0), ("1−r²", lambda q_: 1 - q_**2), ("途中で符号が変わる形", lambda q_: math.cos(4 * q_)), ("e^r", math.exp)):
    Fg = lambda q_, uf=uf: (q_ * uf(abs(q_)) if abs(q_) < 1 else 0.0)
    val = simpson(lambda T: Fg(3 - T) / 6, 2, 4)
    check(f"発展3(2) 球の外（r=3b）で ∫u dt=0（{nm}）", abs(val) < 1e-9)
F3 = A * (s - s**3 / b**2)
check("発展3(3) F'(vt)=A(1−3v²t²/b²)、t→b/v で −2A、0 になるのは b/(√3 v)", eq(sp.diff(F3, s).subs(s, v * t), A * (1 - 3 * v**2 * t**2 / b**2)) and eq(sp.diff(F3, s).subs(s, b), -2 * A) and eq(sp.diff(F3, s).subs(s, b / sp.sqrt(3)), 0))
u0f = A * (1 - s**2 / b**2)
check("発展3(3) F'(s)=u0+s u0'、s=b で 0+b(−2A/b)", eq(sp.diff(s * u0f, s), u0f + s * sp.diff(u0f, s)) and eq(sp.diff(u0f, s).subs(s, b), -2 * A / b))
check("発展3 確かめ：中心の時間の積分は0", eq(sp.integrate(A * (1 - 3 * v**2 * t**2 / b**2), (t, 0, b / v)), 0))
# 3次元の波動方程式を差分で直接追う（ru の弦、A=b=v=1、u0=1−r²。中心の値は ru/r の r→0）
nr = 2000
dr = 3.0 / nr
Fp = lambda q_: q_ * (1 - q_ * q_) if abs(q_) < 1 else 0.0
w0 = [Fp(i * dr) for i in range(nr + 1)]
w1 = [0.0] + [(w0[i + 1] + w0[i - 1]) / 2 for i in range(1, nr)] + [0.0]
cen = {}
for step in range(1, int(1.2 / dr)):
    cen[step] = w1[1] / dr
    w2 = [0.0] + [w1[i + 1] + w1[i - 1] - w0[i] for i in range(1, nr)] + [0.0]
    w0, w1 = w1, w2
st1, st2 = int(.5 / dr), int(.98 / dr)
check("発展3 差分で直接追った中心の値：vt=0.5b で A/4、0.98b で約−1.88A、1.1b で0", abs(cen[st1] - (1 - 3 * (st1 * dr)**2)) < 1e-2 and abs(cen[st2] - (1 - 3 * (st2 * dr)**2)) < 1e-2 and abs(cen[int(1.1 / dr)]) < 1e-9)
check("発展3 誤り1：u 自身を弦とすると r=4b に A/2 の押しだけ、r=400b でも A/2", close((1 + 0) / 2, .5))
check("発展3 誤り2：F(s<0)=0 とすると、r=4b の u は 3b/v から 4b/v の押しだけ（積分 >0）", simpson(lambda T: max(4 - T, 0) / 8, 3, 4) > 0)
check("発展3 確かめ：球の外の大きさは A b/(2r) 以下（一様な球の r=4b で A/8）", close(1 / (2 * 4), 1 / 8))

# ══ 発展4　遠いうねりから、嵐をさがす ═══════════════════════════════
kf = sp.Function("k")(x, t)
wfun = sp.Function("w")
kk = sp.symbols("kk", positive=True)
th = kf * x - wfun(kf) * t
dwx = sp.diff(th, x)
vg_sym = sp.Subs(sp.Derivative(wfun(kk), kk), kk, kf)
check("発展4(1) ∂θ/∂x=k+(x−v_g t)∂k/∂x、∂θ/∂t=−ω+(x−v_g t)∂k/∂t（分散関係を決めずに）",
      sp.simplify((dwx - kf - (x - vg_sym * t) * sp.diff(kf, x)).doit()) == 0 and sp.simplify((sp.diff(th, t) + wfun(kf) - (x - vg_sym * t) * sp.diff(kf, t)).doit()) == 0)
xp, tp, n_ = sp.symbols("xp tp n_", positive=True)
kd = g * tp**2 / (4 * xp**2)
wd = sp.sqrt(g * kd)
thd = sp.simplify(kd * xp - wd * tp)
check("発展4(2) 深い水：v_g=x/t、ω=gt/(2x)、θ=−gt²/(4x)、∂θ/∂x=k、∂θ/∂t=−ω", eq(sp.sqrt(g / kd) / 2, xp / tp) and eq(wd, g * tp / (2 * xp)) and eq(thd, -g * tp**2 / (4 * xp)) and eq(sp.diff(thd, xp), kd) and eq(sp.diff(thd, tp), -wd))
wc = 3.0
kbed = lambda X, T: wc * X / (2.0 * math.sqrt(4.0 * T * T - X * X))
thb = lambda X, T: kbed(X, T) * X - math.sqrt(4 * kbed(X, T)**2 + wc**2) * T
e_ = 1e-5
check("発展4(1) ばねの床の弦（v=2、ω_c=3）でも成り立つ（数値微分）", abs((thb(1.3 + e_, 1.1) - thb(1.3 - e_, 1.1)) / (2 * e_) - kbed(1.3, 1.1)) < 1e-6 and abs((thb(1.3, 1.1 + e_) - thb(1.3, 1.1 - e_)) / (2 * e_) + math.sqrt(4 * kbed(1.3, 1.1)**2 + 9)) < 1e-6)
xn = g * tp**2 / (8 * sp.pi * n_)
check("発展4(2) 山：x=gt²/(8πn)、速さ gt/(4πn)=2x/t、加速度 g/(4πn)", eq(-g * tp**2 / (4 * xn), -2 * sp.pi * n_) and eq(sp.diff(xn, tp), g * tp / (4 * sp.pi * n_)) and eq(sp.diff(xn, tp), 2 * xn / tp) and eq(sp.diff(xn, tp, 2), g / (4 * sp.pi * n_)))
df = .020 / 86400
D4 = 9.8 / (4 * pi * df)
check("発展4(3) 上がる割合 2.31×10⁻⁷ Hz/s、距離 3.4×10⁶ m、60時間＝2.5日", r_eq(df, 2.31e-7, 3) and r_eq(D4, 3.4e6, 2) and close(.050 / .020 * 24, 60) and close(60 / 24, 2.5))
check("発展4(3) t=2.16×10⁵ s、群速度 約16 m/s（直接の式でも）", close(2.5 * 86400, 2.16e5) and round(D4 / 2.16e5) == 16 and round(9.8 / (4 * pi * .05)) == 16 and round(3.4e6 / 2.16e5) == 16)
check("発展4(3) 6時間で 0.0050 Hz、200 s、10波", close(.020 * 6 / 24, .0050) and close(1 / .0050, 200) and close(.050 * 200, 10))
# 幅 0.0050 Hz に一様に混ざった波の強弱：最初に弱まるまでの時間が 200 s ほど
env = lambda T: abs(sum(cmath.exp(2j * pi * .0050 * j / 200 * T) for j in range(201))) / 201
check("発展4(3) 幅 0.0050 Hz に一様に混ぜた波の振幅は、200 s でほぼ0まで弱まる", env(200) < .02 and env(100) > .6)
check("発展4 確かめ：波長 g/(2πf²)≈620 m", r_eq(9.8 / (2 * pi * .05**2), 620, 2))
check("発展4 誤り1：位相速度を使うと 6.7×10⁶ m、約31 m/s", r_eq(2 * D4, 6.7e6, 2) and round(2 * D4 / 2.16e5) == 31)
check("発展4 誤り1：ω/k=x/t なら θ=kx−ωt=0", eq(k * (om / k * tp) - om * tp, 0))
check("発展4 誤り2：f を ω とすると 2.1×10⁷ m で、地球の半周 2.0×10⁷ m をこえる", r_eq(9.8 / (2 * df), 2.1e7, 2) and r_eq(pi * 6.37e6, 2.0e7, 2) and 9.8 / (2 * df) > pi * 6.37e6)
check("発展4 もう一歩：∂k/∂t=−∂ω/∂x", eq(sp.diff(kd, tp), -sp.diff(g * tp / (2 * xp), xp)))
check("発展4 図1：放物線 0.12t² と直線 0.42t の交点 t=3.5、傾き 0.84", close(.12 * 3.5**2, .42 * 3.5) and close(2 * .12 * 3.5, .84))

# ══ 発展5　近くに並べた2つの音源 ═══════════════════════════════════
snc = lambda q_: math.sin(q_) / q_
check("発展5(1) P=2P0(1+sin kd/kd)：球面の和を数値積分", all(close(simpson(lambda al: (1 + math.cos(q_ * math.cos(al))) * math.sin(al), 0, pi), 2 * (1 + snc(q_)), 1e-9) for q_ in (.3, 1.7, 6.0, 12.0)))
# 遠くの球面の上で、2つの球面波を直接足す（r=2000、d=1、k=1.7）
kq, Rq = 1.7, 5000.0
def inten(al):
    r1 = math.sqrt(Rq**2 + .25 + Rq * math.cos(al))
    r2 = math.sqrt(Rq**2 + .25 - Rq * math.cos(al))
    return abs(cmath.exp(1j * kq * r1) / r1 + cmath.exp(1j * kq * r2) / r2)**2 * Rq**2
check("発展5(1) 2つの球面波を遠くで直接足しても同じ", close(simpson(lambda al: inten(al) * math.sin(al), 0, pi) / 2, 2 * (1 + snc(kq)), 1e-3))
check("発展5(2) 極限 4P0 と 2P0", sp.limit(2 * (1 + sp.sin(q) / q), q, 0) == 4 and sp.limit(2 * (1 + sp.sin(q) / q), q, sp.oo) == 2)
kd1 = 2 * pi * 34 / 340 * 1.0
check("発展5(2) λ=10 m、kd=0.20π≈0.628（36°）、3.87倍、d=5.0 m で kd=π、2倍", close(340 / 34, 10) and round(kd1, 3) == .628 and close(math.degrees(kd1), 36) and round(2 * (1 + snc(kd1)), 2) == 3.87 and round(2 * (1 + .588 / .628), 2) == 3.87 and close(2 * (1 + snc(5 * kd1)), 2))
check("発展5(2) sin36°≈0.588、kd≥10 は d≥1.6λ（1.59）で、そこから先はずっと10%以下", round(math.sin(math.radians(36)), 3) == .588 and round(10 / (2 * pi), 1) == 1.6 and max(abs(snc(10 + .01 * i)) for i in range(40000)) <= .1)
check("発展5(2) 逆の位相は 2P0(1−sin kd/kd)≈P0(kd)²/3、d=1.0 m で 0.13倍", eq(sp.series(2 * (1 - sp.sin(q) / q), q, 0, 4).removeO(), q**2 / 3) and round(.628**2 / 3, 2) == .13 and round(2 * (1 - snc(kd1)), 2) == .13)
check("発展5(2) 逆の位相：球面の和を数値積分", close(simpson(lambda al: (1 - math.cos(1.7 * math.cos(al))) * math.sin(al), 0, pi), 2 * (1 - snc(1.7)), 1e-9))
Q0 = sp.symbols("Q_0", positive=True)
T_ = 2 * sp.pi / om
avg = lambda ex: sp.simplify(sp.integrate(sp.expand(sp.expand_trig(ex)), (t, 0, T_)) / T_)
own = avg(A / r * sp.cos(k * r - om * t) * Q0 * sp.sin(om * t))
par = avg(A / d * sp.cos(k * d - om * t) * Q0 * sp.sin(om * t))
check("発展5(3) 自分の波 (AQ0/2)(sin kr)/r→AQ0k/2、相手の波 (AQ0/2)(sin kd)/d＝P0 sin kd/kd", eq(own, A * Q0 * sp.sin(k * r) / (2 * r)) and eq(sp.limit(own, r, 0), A * Q0 * k / 2) and eq(par, A * Q0 * k / 2 * sp.sin(k * d) / (k * d)))
check("発展5(3) 相手の波に対する分は、d が半波長の整数倍（kd=nπ）なら0で、和はちょうど 2P0（球面の和でも）", eq(sp.simplify(par.subs(k, sp.pi * sp.Symbol('m_', integer=True, positive=True) / d)), 0) and all(close(simpson(lambda al: (1 + math.cos(j * pi * math.cos(al))) * math.sin(al), 0, pi), 2, 1e-9) for j in (1, 2, 3)))
check("発展5 確かめ：同じ位相と逆の位相の和は 4P0（3.87+0.13）。kd=π で軸の向き 0、垂直な向き 4I0", close(3.87 + .13, 4) and close(2 * (1 + math.cos(pi)), 0, abs_=1e-12) and close(2 * (1 + math.cos(0)), 4))
check("発展5 誤り2：角で単純に平均すると kd=π で約1.4P0、kd→0 では 4P0", round(2 * (1 + simpson(lambda al: math.cos(pi * math.cos(al)), 0, pi) / pi), 1) == 1.4)
check("発展5 誤り3：sin kd を落とすと kd=0.20π で 5.2P0", round(2 * (1 + 1 / kd1), 1) == 5.2)

# ══ 総合1　はじいた弦の音が、耳に届くまで ═══════════════════════════════
Ln, rn, hn = .625, 1.6e-3, 4.0e-3
vn = 2 * Ln * 200
Sn, Zn = rn * vn**2, rn * vn
check("総合1(1) v=250 m/s、S=100 N、Z=0.40 kg/s", close(vn, 250) and close(Sn, 100) and close(Zn, .40))
ka = 10 * pi / 100
ratio = math.sin(ka / 2) / (ka / 2)
check("総合1(2) ka≈0.314、(ka)²≈0.0987、比 1−0.0041、約8 Hz 低い", round(ka, 3) == .314 and round(ka**2, 4) == .0987 and round(1 - ratio, 4) == .0041 and round(2000 * (1 - ratio)) == 8 and round(2000 * .0041) == 8)
# 99個のビーズの列の固有振動数を、行列を使わずに形 sin(jnπ/100) で直接確かめる
wbead2 = (vn / (Ln / 100))**2 * (2 - 2 * math.cos(ka))
check("総合1(2) ビーズの運動方程式に sin(j·10π/100) を入れた振動数も同じ", close(math.sqrt(wbead2) / (2 * pi), 2000 * ratio, 1e-9))
u0n = lambda q_: hn * q_ / (Ln / 5) if q_ < Ln / 5 else hn * (Ln - q_) / (.8 * Ln)
An = lambda n: 25 * hn / (2 * pi**2 * n**2) * math.sin(n * pi / 5)
ok3 = all(abs(2 / Ln * (simpson(lambda q_: u0n(q_) * math.sin(n * pi * q_ / Ln), 0, Ln / 5) + simpson(lambda q_: u0n(q_) * math.sin(n * pi * q_ / Ln), Ln / 5, Ln)) - An(n)) < 1e-10 for n in range(1, 11))
# 右端を押す力 −S ∂u/∂x(L,t) を、ダランベールの解（u0 を奇関数・周期 2L でのばした形の傾き）から直接作り、1周期のフーリエ成分をとる
slp = lambda q_: (hn / (Ln / 5) if abs((q_ + Ln) % (2 * Ln) - Ln) < Ln / 5 else -hn / (.8 * Ln))
Tn, Nf = 2 * Ln / vn, 20000
fco = [abs(2 / Nf * sum(-Sn * (slp(Ln - vn * Tn * (i + .5) / Nf) + slp(Ln + vn * Tn * (i + .5) / Nf)) / 2 * math.cos(2 * pi * n * (i + .5) / Nf) for i in range(Nf))) for n in (1, 2)]
check("総合1(3) 駒を押す力の2倍振動の分は、基本振動の分の 2|A2/A1|=cos36°≈0.81 倍", close(2 * An(2) / An(1), math.cos(pi / 5)) and round(2 * An(2) / An(1), 2) == .81 and round(fco[1] / fco[0], 2) == .81)
check("総合1(3) A_n を数値積分で（n=1〜10）、5の倍数は0、|A2/A1|=cos36°/2≈0.40、cos36°≈0.809", ok3 and abs(An(5)) < 1e-15 and close(An(2) / An(1), math.cos(pi / 5) / 2) and round(An(2) / An(1), 2) == .40 and round(math.cos(pi / 5), 3) == .809)
Es = 25 * Sn * hn**2 / (8 * Ln)
En1 = lambda n: rn * Ln * (n * pi * vn / Ln)**2 * An(n)**2 / 4
Edir = .5 * Sn * (hn / (Ln / 5))**2 * Ln / 5 + .5 * Sn * (hn / (.8 * Ln))**2 * .8 * Ln
check("総合1(4) E=8.0 mJ（傾きから直接、モードの和からも）", close(Es, 8.0e-3) and close(Edir, Es) and abs(sum(En1(n) for n in range(1, 40000)) / Es - 1) < 1e-4)
check("総合1(4) E1/E=(12.5/π²)sin²36°≈0.44、sin²36°≈0.3455", close(En1(1) / Es, 12.5 / pi**2 * math.sin(pi / 5)**2) and round(En1(1) / Es, 2) == .44 and round(math.sin(pi / 5)**2, 4) == .3455)
Tb = 4 * Zn * 800 / (Zn + 800)**2
check("総合1(5) T≈4Z/Z_b=2.0×10⁻³、違いは約0.1%", close(4 * Zn / 800, 2.0e-3) and round(abs(Tb / 2.0e-3 - 1) * 100, 1) == .1)
gam = 2.0e-3 / (2 * Ln / vn)
check("総合1(6) 5.0 ms、γ=0.40 1/s、2.5 s、Q≈3.1×10³", close(2 * Ln / vn, 5.0e-3) and close(gam, .40) and close(1 / gam, 2.5) and r_eq(2 * pi * 200 / gam, 3.1e3, 2))
check("総合1(6) 往復ごとに (1−T) 倍をくり返しても、2.5 s（500往復）で 1/e", close((1 - 2.0e-3)**500, math.exp(-1), 2e-3))
Iear = gam * Es / (4 * pi * 3.4**2)
check("総合1(7) 3.2 mW、球面 145 m²、2.2×10⁻⁵ W/m²", close(gam * Es, 3.2e-3) and round(4 * pi * 3.4**2) == 145 and r_eq(Iear, 2.2e-5, 2))
rat = lambda n: abs(cmath.exp(1j * 2 * pi * 200 * n / 340 * 3.4) / 3.4 + cmath.exp(1j * 2 * pi * 200 * n / 340 * 4.25) / 4.25)**2 * 3.4**2
check("総合1(8) 奇数 0.040 倍、偶数 3.24 倍（球面波を直接足して）", all(close(rat(n), .04 if n % 2 else 3.24, 1e-9) for n in range(1, 9)) and close(3.4 + 2 * .425, 4.25))
check("総合1(8) 0.425 m=nλ_n/4、λ_n=1.7/n", all(close(n * (340 / (200 * n)) / 4, .425) for n in range(1, 9)))
bet = .050
k10 = 10 * pi / Ln
f10 = math.sqrt(vn**2 * k10**2 + bet * k10**4) / (2 * pi)
check("総合1(9) k≈50.3、0.10%、約2.0 Hz 高い", round(k10, 1) == 50.3 and r_eq(bet * k10**2 / (2 * vn**2), 1.0e-3, 2) and round(f10 - 2000, 1) == 2.0)
w9 = sp.sqrt(v**2 * k**2 + be * k**4)
u9 = sp.sin(k * x) * sp.cos(w9 * t)
check("総合1(9) 分散関係、v_g=v_p(v²+2βk²)/(v²+βk²)>v_p>v", sp.simplify(sp.diff(u9, t, 2) - v**2 * sp.diff(u9, x, 2) + be * sp.diff(u9, x, 4)) == 0 and eq(sp.diff(w9, k), w9 / k * (v**2 + 2 * be * k**2) / (v**2 + be * k**2)))
shares = [En1(n) / Es for n in range(1, 5)]
check("総合1 確かめ：44%、29%、13%、3%、合わせて約88%", [round(q_ * 100) for q_ in shares] == [44, 29, 13, 3] and round(sum(shares) * 100) == 88)
check("総合1 誤り2：1往復で2回と数えると γ=0.80、1.25 s", close(2 * gam, .80) and close(1 / (2 * gam), 1.25))
rev = lambda n: abs(cmath.exp(1j * 2 * pi * 200 * n / 340 * 3.4) / 3.4 - cmath.exp(1j * 2 * pi * 200 * n / 340 * 4.25) / 4.25)**2 * 3.4**2
check("総合1 誤り3：逆さにはね返るとすると、奇数 3.24 倍、偶数 0.040 倍", all(close(rev(n), 3.24 if n % 2 else .04, 1e-9) for n in range(1, 9)))
check("総合1 誤り1：中央の式では n=2 が0、正しい式では A2≠0", abs(math.sin(2 * pi / 2)) < 1e-15 and abs(An(2)) > 1e-4)

# ══ 総合2　帯のように細長い膜を伝わる波 ═══════════════════════════════
nn = sp.symbols("nn", positive=True, integer=True)
wn2 = sp.sqrt(v**2 * k**2 + (nn * sp.pi * v / d)**2)
ub = a * sp.sin(nn * sp.pi * y / d) * sp.cos(k * x - wn2 * t)
check("総合2(1) 解と分散関係、へりで0", eq(sp.simplify(sp.diff(ub, t, 2) - v**2 * (sp.diff(ub, x, 2) + sp.diff(ub, y, 2))), 0) and ub.subs(y, 0) == 0 and sp.simplify(ub.subs(y, d)) == 0)
al, bb = sp.symbols("al bb", real=True)
check("総合2(2) sinα cosβ=(1/2)[sin(β+α)−sin(β−α)]、波数ベクトルの大きさ ω/v", eq(sp.expand_trig((sp.sin(bb + al) - sp.sin(bb - al)) / 2), sp.sin(al) * sp.cos(bb)) and eq(k**2 + (nn * sp.pi / d)**2, wn2**2 / v**2))
check("総合2(3) v_g=v²k/ω、v_p v_g=v²", eq(sp.diff(wn2, k), v**2 * k / wn2) and eq(sp.simplify(sp.diff(wn2, k) * wn2 / k), v**2))
# 図2 の幾何（θ=40°、n=1）：へりで山と谷、まん中で山と山
th_ = math.radians(40)
dq = 2.5
qq = pi / dq
kq2 = qq / math.tan(th_)
hx = dq * math.tan(th_)
wavp = lambda X, Y_: .5 * math.cos(kq2 * X + qq * Y_)
wavm = lambda X, Y_: -.5 * math.cos(kq2 * X - qq * Y_)
check("総合2 図2：π/k=d tanθ。山の線の上で +1/2、へりの赤丸で山と谷、まん中で山と山", close(pi / kq2, hx) and close(wavp(hx * 2, 0), .5) and close(wavp(hx, dq), .5) and close(wavm(hx * 2, 0), -.5) and close(wavp(hx * 1.5, dq / 2), .5) and close(wavm(hx * 1.5, dq / 2), .5))
# (4) 幅で足して時間平均（数値）
kk4, qq4, w4, S4, r4, a4, d4 = 9.4, 2 * pi / .5, 2 * pi * 125, 250., .10, 1.0, .5
kk4 = math.sqrt((w4 / 50)**2 - qq4**2)
Nt = 40
eb = pb = 0.0
for i in range(Nt):
    ph = 2 * pi * i / Nt
    eb += simpson(lambda Y_: .5 * r4 * (w4 * math.sin(qq4 * Y_) * math.sin(ph))**2 + .5 * S4 * ((kk4 * math.sin(qq4 * Y_) * math.sin(ph))**2 + (qq4 * math.cos(qq4 * Y_) * math.cos(ph))**2), 0, d4, 200) / Nt
    pb += simpson(lambda Y_: S4 * kk4 * w4 * (math.sin(qq4 * Y_) * math.sin(ph))**2, 0, d4, 200) / Nt
check("総合2(4) エネルギーの平均 ρω²a²d/4、流れの平均 Skωa²d/4、比は v_g=30 m/s（n=2、125 Hz）", close(eb, r4 * w4**2 * d4 / 4, 1e-6) and close(pb, S4 * kk4 * w4 * d4 / 4, 1e-6) and close(pb / eb, 30, 1e-6))
cs = [math.sqrt(1 - .16 * n * n) for n in (1, 2)]
check("総合2(5) v=50、境目 50・100・150 Hz、n=3 は k²<0", close(math.sqrt(250 / .10), 50) and [50 * n / (2 * .5) for n in (1, 2, 3)] == [50, 100, 150] and 1 - .16 * 9 < 0)
check("総合2(5) cosθ≈0.92 と0.60、群速度 10√21≈45.8（約46）と30 m/s、√21≈4.58", close(cs[0], math.sqrt(21) / 5) and round(10 * 4.58, 1) == 45.8 and round(cs[0], 2) == .92 and close(cs[1], .6) and round(50 * cs[0]) == 46 and round(50 * cs[0], 1) == 45.8 and close(50 * cs[1], 30) and round(math.sqrt(21), 2) == 4.58)
check("総合2 図3：125 Hz との交点 k=14.39、9.42 rad/m", round(2 * pi * 125 / 50 * cs[0], 1) == 14.4 and round(2 * pi * 125 / 50 * cs[1], 2) == 9.42)
check("総合2(6) 0.26 s、0.40 s、差 0.14 s、10回の振動 0.08 s", round(12 / (50 * cs[0]), 2) == .26 and close(12 / 30, .40) and round(12 / 30 - 12 / (50 * cs[0]), 2) == .14 and close(10 / 125, .08))
# 10波の列には、125 Hz のまわり ±1/(2·0.08) Hz ほどの振動数が混ざる。それでも届く時刻の範囲は重ならない
arr = lambda n, f_: 12 / (50 * math.sqrt(1 - (50 * n / f_)**2))
check("総合2(6) 振動数の幅（125±6 Hz）を考えても、n=1 の終わりは n=2 の始まりより早い", arr(1, 119) + .08 < arr(2, 131))
kap = math.sqrt((pi / .30)**2 - (2 * pi * 60 / 50)**2)
check("総合2(7) 境目 約83 Hz、π/0.30≈10.5（10.47）、ω/v≈7.54、52.8、κ≈7.3、1/κ≈0.14 m", round(50 / .6) == 83 and round(pi / .3, 1) == 10.5 and round(pi / .3, 2) == 10.47 and round(2 * pi * 60 / 50, 2) == 7.54 and round(kap**2, 1) == 52.8 and round(kap, 1) == 7.3 and round(1 / kap, 2) == .14)
kp = sp.symbols("kp", positive=True)
uv = sp.sin(sp.pi * y / d) * sp.exp(-kp * x) * sp.cos(om * t)
check("総合2(7) 流れは sin2ωt に比例し、時間平均0", eq(sp.integrate(-S * sp.diff(uv, x) * sp.diff(uv, t), (t, 0, 2 * sp.pi / om)), 0))
check("総合2(7) 広い帯では 60 Hz で進めるのは n=1 だけ（50<60<100）、κ_n は n とともに大きい", 50 < 60 < 100 and math.sqrt((2 * pi / .3)**2 - (2 * pi * 60 / 50)**2) > kap)
uf = a * sp.cos(nn * sp.pi * y / d)
check("総合2(8) cos(nπy/d) はへりで傾き0、n=0 で ω=vk", sp.diff(uf, y).subs(y, 0) == 0 and sp.simplify(sp.diff(uf, y).subs(y, d)) == 0 and eq(sp.sqrt(v**2 * k**2), v * k))
check("総合2 確かめ：n=2 で 83×30、n=1 で 54.6×45.8≈2500", round(50 / .6) == 83 and close(50 / cs[1] * 30, 2500) and round(50 / cs[0], 1) == 54.6 and r_eq(54.6 * 45.8, 2500, 3))
check("総合2 誤り2：位相速度なら n=1 が 0.22 s、n=2 が 0.14 s、直進でも 0.24 s", round(12 / (50 / cs[0]), 2) == .22 and round(12 / (50 / cs[1]), 2) == .14 and close(12 / 50, .24))

print("すべて OK" if ok_all else "NG あり")
sys.exit(0 if ok_all else 1)
