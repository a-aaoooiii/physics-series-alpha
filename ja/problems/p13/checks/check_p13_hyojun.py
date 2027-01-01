#!/usr/bin/env python3
"""問題集 第13巻「解析力学Ⅱ」標準1〜8 の検算（係 乙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・もう一歩・図の中の数値を、解説の式をなぞらずに確かめる。
式は SymPy で、値は数値（固有値の計算、運動方程式を小さな時間の刻みで追う計算、回転行列の積）で確かめる。
使い方: python3 -B ja/problems/p13/checks/check_p13_hyojun.py   （各行が OK なら合格）"""
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


def close(a, b, tol=1e-6):
    return abs(float(a) - float(b)) <= tol * max(1.0, abs(float(a)), abs(float(b)))


def shown(val, txt):
    """原稿に書いた小数 txt が、丸める前の値 val を、その桁で四捨五入したものになっているか。"""
    d = Decimal(repr(float(val)))
    return d.quantize(Decimal(txt), rounding=ROUND_HALF_UP) == Decimal(txt)


def rk4(f, y0, t1, n):
    """dy/dt = f(t, y) を、n 等分の刻みで追う（4次のルンゲ-クッタ）。時刻と値の列を返す。"""
    y = np.array(y0, dtype=float)
    h = t1 / n
    ts, ys = [0.0], [y.copy()]
    for i in range(n):
        s = i * h
        k1 = f(s, y)
        k2 = f(s + h / 2, y + h / 2 * k1)
        k3 = f(s + h / 2, y + h / 2 * k2)
        k4 = f(s + h, y + h * k3)
        y = y + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        ts.append(s + h)
        ys.append(y.copy())
    return np.array(ts), np.array(ys)


t = sp.symbols("t", real=True)
m, k, g, ell = sp.symbols("m k g ell", positive=True)
q = sp.symbols("q", real=True)
X = sp.Function("x")(t)
R = sp.Rational


def d(f, n=1):
    return sp.diff(f, t, n)


def dL1(L, xi):
    """1つの座標 x(t) の微小変換 δx = ε ξ による L の1次の変わり方（ε で割ったもの）。"""
    return sp.diff(L, X) * xi + sp.diff(L, d(X)) * d(xi)


# ── 標準1　進む山に押された物体 ──────────────────────────
u, w, U0 = sp.symbols("u w U_0", positive=True)
U = sp.Function("U")
L1 = m / 2 * d(X) ** 2 - U(X - u * t)
xi1 = d(X) - u
check("標準1(1) δL = ε dL/dt（運動方程式を使わずに、どんな x(t) でも）", zero((dL1(L1, xi1) - d(L1)).doit()))
h1 = d(X) * m * d(X) - L1
check("標準1(1) pξ − L = h − u p、h = m x'^2/2 + U", zero(m * d(X) * xi1 - L1 - (h1 - u * m * d(X))) and zero(h1 - (m / 2 * d(X) ** 2 + U(X - u * t))))
eom1 = sp.solve(sp.Eq(m * d(X, 2), sp.diff(L1, X)), d(X, 2))[0]
check("標準1(1) 運動の上で h' = u p'（h も p も別々には一定でない）", zero((d(h1) - u * m * d(X, 2)).subs(d(X, 2), eom1).doit()))
check("標準1(2) m v^2/2 − u m v = 0 の解は 0 と 2u", set(sp.solve(m * q**2 / 2 - u * m * q, q)) == {0, 2 * u})
s1 = sp.symbols("sdot", real=True)
check("標準1(3) m s'^2/2 + U = (h − up) + m u^2/2", zero(m * s1**2 / 2 - (m * (s1 + u) ** 2 / 2 - u * m * (s1 + u) + m * u**2 / 2)))
check("標準1(3) 与えたエネルギー m(2u)^2/2 = 2mu^2 = u × 2mu", zero(m * (2 * u) ** 2 / 2 - u * 2 * m * u))
sd = -sp.sqrt((m * u**2 / 2 - R(3, 4) * m * u**2 / 2) * 2 / m)
check("標準1(4) 頂上で s' = −u/2、x' = u/2、時間 2w/u、進む距離 w", zero(sd + u / 2) and zero(sd + u - u / 2) and zero(w / (-sd) - 2 * w / u) and zero((sd + u) * w / (-sd) - w))
eta = sp.symbols("eta", positive=True)
shift = w * (1 / sp.sqrt(1 - eta) - 1)  # U0 = η m u²/2 のときに運ばれる距離
check("標準1 極限 U0 → 0 で運ばれる距離 0、U0 → mu²/2 で無限大", shift.subs(eta, 0) == 0 and float((shift / w).subs(eta, 1 - R(1, 10**10))) > 9e4 and zero(shift.subs(eta, R(3, 4)) - w))
check("標準1 確かめ m=1, u=2：境目 2 J、U0=1.5 J で x'=1、h−up = 0.5+1.5−2 = 0", 0.5 * 1 * 4 == 2 and close(2 - np.sqrt(2 * (2 - 1.5)), 1.0) and 0.5 + 1.5 - 2 * 1 == 0)


def hill(U0v, uu=1.0, width=None, dt=0.002, T=60.0):
    """なめらかな山（幅 width があれば頂上が平ら）が速さ uu で通るときの、最後の速度と進んだ距離（m = 1）。"""
    if width is None:
        dU = lambda s: -2 * U0v / np.cosh(s) ** 2 * np.tanh(s)  # noqa: E731
        x0 = 12.0
    else:
        e = 0.02 * width
        # U = U0 [σ((s + w/2)/e) − σ((s − w/2)/e)]、σ(z) = (1 + tanh z)/2
        dU = lambda s: U0v / (2 * e) * (1 / np.cosh(np.clip((s + width / 2) / e, -300, 300)) ** 2 - 1 / np.cosh(np.clip((s - width / 2) / e, -300, 300)) ** 2)  # noqa: E731
        x0 = 0.5 * width + 20 * e
    _, y = rk4(lambda tt, y: np.array([y[1], -dU(y[0] - uu * tt)]), [x0, 0.0], T, int(T / dt))
    return y[-1, 1], y[-1, 0] - x0


v_lo, _ = hill(0.3)
v_hi, _ = hill(0.7)
check("標準1(3) 数値 U0 = 0.6(mu²/2) なら最後は止まり、1.4(mu²/2) なら 2u", abs(v_lo) < 1e-4 and close(v_hi, 2.0, 1e-4))
v_fl, dx_fl = hill(0.375, width=5.0, dt=0.001, T=25.0)
check("標準1(4) 数値 頂上が平らな山（坂は幅の数%）で、進む距離はほぼ w", abs(v_fl) < 1e-3 and abs(dx_fl / 5.0 - 1) < 0.05)
check("標準1 誤り3 時間を w/u とすると w/2。山が進む距離は w で、要る w + w/2 に足りない（正しくは 2w = w + w）", zero(u / 2 * w / u - w / 2) and zero(u * 2 * w / u - (w + w)))

# ── 標準2　抵抗のある振動に、変わらない量を作る ───────────────
gam, w0 = sp.symbols("gamma omega_0", positive=True)
L2 = sp.exp(gam * t) * (m / 2 * d(X) ** 2 - m / 2 * w0**2 * X**2)
E2 = m / 2 * d(X) ** 2 + m / 2 * w0**2 * X**2
acc = -gam * d(X) - w0**2 * X
check("標準2(1) ラグランジュ方程式は x'' + γx' + ω0²x = 0", zero((d(sp.diff(L2, d(X))) - sp.diff(L2, X)) * sp.exp(-gam * t) / m - (d(X, 2) - acc)))
h2 = d(X) * sp.diff(L2, d(X)) - L2
check("標準2(1) h = e^{γt}E、h' = −∂L/∂t = −γL（運動の上で）", zero(h2 - sp.exp(gam * t) * E2) and zero(d(h2).subs(d(X, 2), acc) + gam * L2))
xi2 = d(X) + gam / 2 * X
check("標準2(2) δL = ε dL/dt（どんな x(t) でも）", zero(dL1(L2, xi2) - d(L2)))
Q2 = sp.exp(gam * t) * (E2 + m * gam / 2 * X * d(X))
check("標準2(2) pξ − L = Q、運動の上で Q' = 0", zero(sp.diff(L2, d(X)) * xi2 - L2 - Q2) and zero(d(Q2).subs(d(X, 2), acc)))
check("標準2(2) 係数の消し合い：x'^2、x x'、x^2", zero(m * gam / 2 - m * gam + m * gam / 2) and zero(m * gam**2 / 2 - m * w0**2 - m * gam**2 / 2 + m * w0**2) and zero(m * gam * w0**2 / 2 - m * gam * w0**2 / 2))
a_, b_ = sp.symbols("a_ b_", real=True)
check("標準2(3) (|x'| − ω0|x|)² ≥ 0 から ω0|x||x'| ≤ (x'² + ω0²x²)/2", zero((a_ - w0 * b_) ** 2 / 2 - ((a_**2 + w0**2 * b_**2) / 2 - w0 * a_ * b_)))
check("標準2(3) 1/1.1 ≈ 0.91、1/0.9 ≈ 1.11、γ/(2ω0) = 0.10", shown(1 / 1.1, "0.91") and shown(1 / 0.9, "1.11") and close(0.20 / 2, 0.10))
ts, ys = rk4(lambda tt, y: np.array([y[1], -0.2 * y[1] - y[0]]), [1.0, 0.0], 40.0, 8000)
Ev = 0.5 * ys[:, 1] ** 2 + 0.5 * ys[:, 0] ** 2
Qv = np.exp(0.2 * ts) * (Ev + 0.1 * ys[:, 0] * ys[:, 1])
rat = Ev * np.exp(0.2 * ts) / Qv
check("標準2(3) 数値 γ = 0.20ω0 で Q は一定、E e^{γt}/Q は 1/1.1 と 1/0.9 のあいだ（両端に届く）", np.ptp(Qv) < 1e-8 and rat.min() >= 1 / 1.1 - 1e-9 and rat.max() <= 1 / 0.9 + 1e-9 and rat.max() > 1.111 and rat.min() < 0.9092)
x_, v_ = sp.symbols("x_ v_", real=True)
brac = m / 2 * v_**2 + m * gam / 2 * x_ * v_ + m / 2 * w0**2 * x_**2
check("標準2(4) 平方完成 m(x' + γx/2)²/2 + m(ω0² − γ²/4)x²/2", zero(brac - (m / 2 * (v_ + gam * x_ / 2) ** 2 + m / 2 * (w0**2 - gam**2 / 4) * x_**2)))
check("標準2(4) x' = −γx/2 で値は m(ω0² − γ²/4)x²/2（γ ≥ 2ω0 で 0 以下）", zero(brac.subs(v_, -gam * x_ / 2) - m / 2 * (w0**2 - gam**2 / 4) * x_**2))
C1, C2 = sp.symbols("C1 C2", real=True)
xc = (C1 + C2 * t) * sp.exp(-w0 * t)
Ec = (m / 2 * sp.diff(xc, t) ** 2 + m / 2 * w0**2 * xc**2) * sp.exp(2 * w0 * t)
check("標準2(4) 臨界減衰 E e^{γt} は t² で増える（係数 mω0²C2²）", zero(sp.Poly(sp.expand(sp.simplify(Ec)), t).coeff_monomial(t**2) - m * w0**2 * C2**2))
lam1 = gam / 2 - sp.sqrt(gam**2 / 4 - w0**2)
check("標準2(4) 過減衰 λ1 は λ² − γλ + ω0² = 0 の解で、2λ1 < γ", zero(lam1**2 - gam * lam1 + w0**2) and float((gam - 2 * lam1).subs({gam: 3, w0: 1})) > 0)
T1 = 2 * np.pi / np.sqrt(1 - 0.01)
check("標準2 確かめ 1周期 T ≈ 6.31/ω0、e^{−γT} ≈ 0.28", shown(T1, "6.31") and shown(np.exp(-0.2 * T1), "0.28"))
i1 = int(round(T1 / (ts[1] - ts[0])))
check("標準2 確かめ 数値でも1周期で x、x' が e^{−γT/2} 倍", abs(ys[i1, 0] - np.exp(-0.1 * T1)) < 3e-3 and abs(ys[i1, 1]) < 5e-3)
check("標準2 極限 γ → 0 で ξ → x'、Q → E", zero(xi2.subs(gam, 0) - d(X)) and zero(Q2.subs(gam, 0) - E2))
check("標準2 誤り1 E' = −mγx'²（折り返し点で 0）", zero(d(E2).subs(d(X, 2), acc) + m * gam * d(X) ** 2))
check("標準2 誤り2 e^{γt} の微分を忘れた式は、ξ = x' のときの δL と一致", zero(dL1(L2, d(X)) - (d(L2) - gam * L2)))
check("標準2 誤り3 x' = −ω0x、γ = 0.2ω0 で Qe^{−γt} = 0.9E", zero(brac.subs({v_: -w0 * x_, gam: w0 / 5}) - R(9, 10) * (m / 2 * v_**2 + m / 2 * w0**2 * x_**2).subs(v_, -w0 * x_)))
Yf = sp.exp(gam * t / 2) * X
check("標準2 もう一歩 y = e^{γt/2}x で Q = my'²/2 + m(ω0² − γ²/4)y²/2", zero(Q2 - (m / 2 * d(Yf) ** 2 + m / 2 * (w0**2 - gam**2 / 4) * Yf**2)))
check("標準2 もう一歩 y の式：γ < 2ω0 で係数が正、γ > 2ω0 で負。y'' = −(ω0² − γ²/4)y", zero((d(Yf, 2) + (w0**2 - gam**2 / 4) * Yf).subs(d(X, 2), acc)) and float((w0**2 - gam**2 / 4).subs({w0: 1, gam: 1})) > 0 > float((w0**2 - gam**2 / 4).subs({w0: 1, gam: 3})))

# ── 標準3　台車につるした3つの振り子 ────────────────────────────
m0, th0 = sp.symbols("m_0 theta_0", positive=True)
xs = sp.symbols("x1:5", real=True)      # x, θ1, θ2, θ3
vs = sp.symbols("v1:5", real=True)
Tk = m0 / 2 * vs[0] ** 2 + sum(m / 2 * ((vs[0] + ell * vs[j] * sp.cos(xs[j])) ** 2 + (ell * vs[j] * sp.sin(xs[j])) ** 2) for j in (1, 2, 3))
Uk = -sum(m * g * ell * sp.cos(xs[j]) for j in (1, 2, 3))
at0 = {s_: 0 for s_ in xs}
M3 = sp.Matrix(4, 4, lambda i, j: sp.simplify(sp.diff(Tk, vs[i], vs[j]).subs(at0)))
K3 = sp.Matrix(4, 4, lambda i, j: sp.simplify(sp.diff(Uk, xs[i], xs[j]).subs(at0)))
Mw = sp.Matrix([[m0 + 3 * m, m * ell, m * ell, m * ell], [m * ell, m * ell**2, 0, 0], [m * ell, 0, m * ell**2, 0], [m * ell, 0, 0, m * ell**2]])
check("標準3(1) 角が小さくない T と U の2階微分から M、K", sp.simplify(M3 - Mw) == sp.zeros(4) and K3 == m * g * ell * sp.diag(0, 1, 1, 1))
a0 = sp.Matrix([1, 0, 0, 0])
vv = sp.Matrix(vs)
check("標準3(2) K a0 = 0、a0ᵀM η' = m0 x' + Σ m(x' + ℓθ')", K3 * a0 == sp.zeros(4, 1) and zero((a0.T * M3 * vv)[0] - (m0 * vs[0] + sum(m * (vs[0] + ell * vs[j]) for j in (1, 2, 3)))))
w1s, w2s = g / ell, g / ell * (m0 + 3 * m) / m0
b1, b2, b3 = sp.Matrix([0, 1, -1, 0]), sp.Matrix([0, 0, 1, -1]), sp.Matrix([-3 * m * ell / (m0 + 3 * m), 1, 1, 1])
check("標準3(3) (0,1,−1,0)・(0,0,1,−1) は ω² = g/ℓ、残りは ω² = (g/ℓ)(m0+3m)/m0", all(sp.simplify(K3 * b_ - w_ * M3 * b_) == sp.zeros(4, 1) for b_, w_ in ((b1, w1s), (b2, w1s), (b3, w2s))))
check("標準3(3) 残りの形は a0 とも、和が0の形とも M をはさんで直交", all(sp.simplify((p_.T * M3 * b3)[0]) == 0 for p_ in (a0, b1, b2)))
W = sp.symbols("W")
det3 = sp.factor((K3 - W * M3).det())
check("標準3(3) 行列式でも同じ：根は 0、g/ℓ（2重）、(g/ℓ)(m0+3m)/m0", zero(det3 / (W * (W * ell - g) ** 2 * (W * ell * m0 - g * (m0 + 3 * m))) - m**3 * ell**3))
O1, O2 = sp.symbols("Omega_1 Omega_2", positive=True)
th1 = th0 / 3 * (sp.cos(O2 * t) + 2 * sp.cos(O1 * t))
th2 = th0 / 3 * (sp.cos(O2 * t) - sp.cos(O1 * t))
xcart = m * ell * th0 / (m0 + 3 * m) * (1 - sp.cos(O2 * t))
et = sp.Matrix([xcart, th1, th2, th2])
res = (M3 * et.diff(t, 2) + K3 * et).applyfunc(lambda e: sp.simplify(sp.expand(e.subs({O1: sp.sqrt(w1s), O2: sp.sqrt(w2s)}))))
check("標準3(4) θ1、θ2 = θ3、台車の式は運動方程式とはじめの条件を満たす", res == sp.zeros(4, 1) and list(et.subs(t, 0)) == [0, th0, 0, 0] and all(sp.simplify(e) == 0 for e in et.diff(t).subs(t, 0)))
r3 = np.sqrt(1 + 3 / 50)
check("標準3(4) 1次の近似 π/(0.030π) ≈ 33 s、近似なし √1.06 ≈ 1.0296 で約 34 s（違い 2% ほど）", shown(1 / 0.030, "33") and shown(r3, "1.0296") and shown(1 / (r3 - 1), "34") and 0.01 < (1 / (r3 - 1)) / (1 / 0.03) - 1 < 0.025)
tt = np.linspace(0, 60, 600001)
amp1 = np.abs(2 + np.exp(1j * np.pi * (r3 - 1) * tt)) / 3
check("標準3(4) 数値 振り子1の振れ幅が初めて最小になるのは約 34 s、最小は 1/3 倍", shown(tt[np.argmin(amp1[:400000])], "34") and close(amp1[:400000].min(), 1 / 3, 1e-6))
check("標準3(4) エネルギーの割合 1/9 + 4/9 + 4/9 = 1、台車の振れ幅 ℓθ0/53", R(1, 9) + R(4, 9) + R(4, 9) == 1 and zero((m * ell * th0 / (m0 + 3 * m)).subs(m0, 50 * m) - ell * th0 / 53))
bad = sp.Matrix([0, 1, 1, 1])
check("標準3 誤り1 (0,1,1,1)：M をかけると1行目 3mℓ、K では 0。運動量の和が 0 でない", (M3 * bad)[0] == 3 * m * ell and (K3 * bad)[0] == 0)
check("標準3 誤り2 θ0(1,0,0) = (θ0/3)(1,1,1) + (θ0/3)(2,−1,−1)、角の和で割合 1/3", sp.Matrix([1, 0, 0]) == sp.Matrix([1, 1, 1]) / 3 + sp.Matrix([2, -1, -1]) / 3)
N = sp.symbols("N", positive=True)
check("標準3 もう一歩 N 個なら最小の振れ幅は (N − 2)/N（(N−1)/N − 1/N）。N = 2 で 0、N = 3 で 1/3", zero((N - 1) / N - 1 / N - (N - 2) / N) and R(3 - 2, 3) == R(1, 3))
check("標準3 極限 m0 → ∞ で ω2² → g/ℓ", sp.limit(w2s, m0, sp.oo) == g / ell)

# ── 標準4　アセチレン ────────────────────────────────
mH, mC, k1, k2 = sp.symbols("m_H m_C k_1 k_2", positive=True)
y = sp.symbols("y1:5", real=True)
U4 = k1 / 2 * (y[1] - y[0]) ** 2 + k2 / 2 * (y[2] - y[1]) ** 2 + k1 / 2 * (y[3] - y[2]) ** 2
K4 = sp.hessian(U4, y)
M4 = sp.diag(mH, mC, mC, mH)
aa, bb = sp.symbols("aa bb", real=True)
same = sp.Matrix([aa, bb, bb, aa])
opp = sp.Matrix([aa, bb, -bb, -aa])
rs, ro = K4 * same - W * M4 * same, K4 * opp - W * M4 * opp
check("標準4(1) 同じ向き：k1(b−a) = −m_Hω²a、−k1(b−a) = −m_Cω²b、下の2つは同じ式", zero(rs[0] + k1 * (bb - aa) + W * mH * aa) and zero(rs[1] - k1 * (bb - aa) + W * mC * bb) and zero(rs[3] - rs[0]) and zero(rs[2] - rs[1]))
check("標準4(1) 逆向き：2つめは −k1(b−a) − 2k2b、下の2つは符号が逆", zero(ro[1] - k1 * (bb - aa) - 2 * k2 * bb + W * mC * bb) and zero(ro[3] + ro[0]) and zero(ro[2] + ro[1]))
w3sq = k1 * (1 / mH + 1 / mC)
S4 = w3sq + 2 * k2 / mC
P4 = 2 * k1 * k2 / (mH * mC)
full = sp.factor((K4 - W * M4).det())
check("標準4(2) 4行4列の行列式 = ω²(ω²−ω3²)(ω⁴ − 和 ω² + 積) × 質量", zero(full - mH**2 * mC**2 * W * (W - w3sq) * (W**2 - S4 * W + P4)))
check("標準4(2) m_Hm_Cω⁴ − (m_H(k1+2k2) + m_Ck1)ω² + 2k1k2 = 0", zero((k1 - mH * W) * (k1 + 2 * k2 - mC * W) - k1**2 - (mH * mC * W**2 - (mH * (k1 + 2 * k2) + mC * k1) * W + 2 * k1 * k2)))
check("標準4(3) 積 = m_C/(m_H+m_C) ω3²(和 − ω3²)", zero(P4 - mC / (mH + mC) * w3sq * (S4 - w3sq)))
c4 = 12 / 13 * 97.2
F1 = c4 * 62.2 / (c4 - 35.0)
check("標準4(4) 5.92² = 35.0、9.86² = 97.2、10.1² = 102", shown(5.92**2, "35.0") and shown(9.86**2, "97.2") and shown(10.1**2, "102"))
check("標準4(4) 12/13×97.2 ≈ 89.7、89.7×62.2 ≈ 5579、89.7−35.0 = 54.7、F ≈ 102、f1 ≈ 10.1", shown(c4, "89.7") and shown(89.7 * 62.2, "5579") and close(89.7 - 35.0, 54.7) and shown(F1, "102") and shown(np.sqrt(F1), "10.1") and shown(5579 / 54.7, "102"))
F1x = (12 / 13 * 9.86**2) * (9.86**2 - 5.92**2) / (12 / 13 * 9.86**2 - 5.92**2)
check("標準4(4) 丸める前の値でも f1 ≈ 10.1", shown(np.sqrt(F1x), "10.1"))
# 数値：k1、k2 を f2、f3 から決めて、4行4列の固有値から f1 を出す（質量 1:12、f は 10^13 Hz、(2π) は落とす）
k1n = 9.86**2 * 12 / 13
k2n = 6 * (F1x + 5.92**2 - 9.86**2)
Kn = np.array(K4.subs({k1: k1n, k2: k2n}).tolist(), dtype=float)
Mi = np.diag([1, 1 / np.sqrt(12), 1 / np.sqrt(12), 1])
ev, vec = np.linalg.eigh(Mi @ Kn @ Mi)
fs = np.sqrt(np.clip(ev, 0, None))
check("標準4(4) 数値 固有値から f = 0、5.92、9.86、10.1", abs(fs[0]) < 1e-5 and close(fs[1], 5.92, 1e-6) and close(fs[2], 9.86, 1e-6) and shown(fs[3], "10.1"))
shp = [(Mi @ vec[:, i]) / (Mi @ vec[:, i])[0] for i in range(4)]
check("標準4 図2 の形 b/a：遅い逆向き 0.610、同じ向き −0.083、速い逆向き −0.137", shown(1 - 35.0 / c4, "0.610") and shown(1 / 12, "0.083") and shown(F1 / c4 - 1, "0.137") and all(abs(shp[i][1] - v) < 1e-3 for i, v in ((1, 0.610), (2, -0.0833), (3, -0.137))))
check("標準4 極限 k2 → 0 で積 0、和 ω3²", P4.subs(k2, 0) == 0 and zero(S4.subs(k2, 0) - w3sq))
quad = mH * mC * W**2 - (mH * (k1 + 2 * k2) + mC * k1) * W + 2 * k1 * k2
check("標準4 確かめ k1 → ∞ で (m_H+m_C)ω² = 2k2、数では 12/13×39.8 ≈ 36.7", zero(sp.limit(quad / k1, k1, sp.oo) - (2 * k2 - (mH + mC) * W)) and shown(102 + 35.0 - 97.2, "39.8") and shown(12 / 13 * 39.8, "36.7"))
S4b, P4b = w3sq + k2 / mC, k1 * k2 / (mH * mC)
check("標準4 誤り1 2k2 を k2 としても (3) は同じ式（気づけない）", zero(P4b - mC / (mH + mC) * w3sq * (S4b - w3sq)))
c4b = 12 / 13 * 9.86
check("標準4 誤り2 2乗せずに入れると約 11.3", shown(c4b * (9.86 - 5.92) / (c4b - 5.92), "11.3"))
c4c = 97.2 / 13
check("標準4 誤り3 比を 1/13 とすると F ≈ −16.9", shown(-(c4c * 62.2 / (c4c - 35.0)), "16.9"))
check("標準4 もう一歩 k2/k1 ≈ 2.7", shown(k2n / k1n, "2.7"))

# ── 標準5　ひねらずに1周しても、向きは元にもどらない ──────────────


def Rx(a):
    return sp.Matrix([[1, 0, 0], [0, sp.cos(a), -sp.sin(a)], [0, sp.sin(a), sp.cos(a)]])


def Ry(a):
    return sp.Matrix([[sp.cos(a), 0, sp.sin(a)], [0, 1, 0], [-sp.sin(a), 0, sp.cos(a)]])


def Rz(a):
    return sp.Matrix([[sp.cos(a), -sp.sin(a), 0], [sp.sin(a), sp.cos(a), 0], [0, 0, 1]])


h90 = sp.pi / 2
ex, ey, ez = sp.Matrix([1, 0, 0]), sp.Matrix([0, 1, 0]), sp.Matrix([0, 0, 1])
st = [sp.eye(3), Ry(h90), Rz(h90) * Ry(h90), Rx(h90) * Rz(h90) * Ry(h90)]
check("標準5(1) e1: x→−z→−z→y、e2: y→y→−x→−x、e3: z→x→y→z", [s_ * ex for s_ in st] == [ex, -ez, -ez, ey] and [s_ * ey for s_ in st] == [ey, ey, -ex, -ex] and [s_ * ez for s_ in st] == [ez, ex, ey, ez])
check("標準5(1) 3回の合成は e3 = z のまわりの 90° の回転", st[3] == Rz(h90))
al = sp.symbols("alpha", real=True)
check("標準5(1) どの回転でも、軸と e3 はいつも垂直（内積 0）", all(sp.simplify((ax_.T * (rot(al) * s_ * ez))[0]) == 0 for ax_, rot, s_ in ((ey, Ry, st[0]), (ez, Rz, st[1]), (ex, Rx, st[2]))))
tq, p0 = sp.symbols("theta_q psi_0", real=True)
Dp = -2 * sp.pi * sp.cos(tq)
R0 = Rx(tq) * Rz(p0)
R1 = Rz(2 * sp.pi) * Rx(tq) * Rz(p0 + Dp)
check("標準5(2) 1周あとの R = R0 Rz(−2πcosθ0)", (R1 - R0 * Rz(Dp)).applyfunc(sp.simplify) == sp.zeros(3))
check("標準5(2) −2πcosθ0 と 2π(1 − cosθ0) は 2π の違い", zero(2 * sp.pi * (1 - sp.cos(tq)) - Dp - 2 * sp.pi))


def om_body(Ra, Rb, dt):
    """回転行列 Ra → Rb の小さな回転から、物体の軸での角速度の成分。"""
    S_ = Ra.T @ Rb / dt
    return np.array([S_[2, 1] - S_[1, 2], S_[0, 2] - S_[2, 0], S_[1, 0] - S_[0, 1]]) / 2


def Rn(f, t_, p):
    return rz(f) @ rx(t_) @ rz(p)


def rz(a):
    c_, s_ = np.cos(a), np.sin(a)
    return np.array([[c_, -s_, 0], [s_, c_, 0], [0, 0, 1]])


def rx(a):
    c_, s_ = np.cos(a), np.sin(a)
    return np.array([[1, 0, 0], [0, c_, -s_], [0, s_, c_]])


thn = np.pi / 3
dt = 1e-5
w3n = om_body(Rn(0.7, thn, 0.2 - 0.7 * np.cos(thn)), Rn(0.7 + dt, thn, 0.2 - (0.7 + dt) * np.cos(thn)), dt)[2]
rel = Rn(0, thn, 0.2).T @ Rn(2 * np.pi, thn, 0.2 - 2 * np.pi * np.cos(thn))
check("標準5(2)(3) 数値 ψ = −φcosθ0 で ω3 = 0、θ0 = 60° なら1周で e3 のまわりに 180°", abs(w3n) < 1e-6 and close(rel[0, 0], -1) and close(rel[2, 2], 1))
r_ = sp.symbols("r", positive=True)
check("標準5(3) S = ∫2πr sinθ r dθ = 2πr²(1 − cosθ0)、θ0 = 60° で立体角 π", zero(sp.integrate(2 * sp.pi * r_**2 * sp.sin(q), (q, 0, tq)) - 2 * sp.pi * r_**2 * (1 - sp.cos(tq))) and 2 * sp.pi * (1 - sp.cos(sp.pi / 3)) == sp.pi)
check("標準5(3) 球面の8分の1の立体角 4π/8 = π/2 = 90°", 4 * sp.pi / 8 == h90)
lm = sp.symbols("lambda", real=True)
check("標準5(4) θ0 = 90° − λ で ψ' = −Ωsinλ", zero(-sp.cos(h90 - lm) + sp.sin(lm)))
check("標準5 確かめ λ = 30° で1回転ごとに半回転、θ0 → 0 で 0、θ0 = 90° で Δψ = 0", 2 * sp.pi * sp.sin(sp.pi / 6) == sp.pi and 2 * sp.pi * (1 - sp.cos(0)) == 0 and Dp.subs(tq, h90) == 0)
check("標準5 誤り1 物体の軸のまわりに e2、e3、e1 の順だと e3 は −z", Ry(h90) * Rz(h90) * Rx(h90) * ez == -ez)
check("標準5 誤り2 ψ' = 0 なら1周で元の向き", (Rz(2 * sp.pi) * Rx(tq) * Rz(p0) - R0).applyfunc(sp.simplify) == sp.zeros(3))

# ── 標準6　空中のひねりは、どこから来るのか ────────────────────
I1, I3, L0 = sp.symbols("I_1 I_3 L_0", positive=True)
fd, td, pd, th, ps = sp.symbols("phid thetad psid theta psi", real=True)
o1 = fd * sp.sin(th) * sp.sin(ps) + td * sp.cos(ps)
o2 = fd * sp.sin(th) * sp.cos(ps) - td * sp.sin(ps)
o3 = fd * sp.cos(th) + pd
sol = sp.solve([I1 * o1 - L0 * sp.sin(th) * sp.sin(ps), I1 * o2 - L0 * sp.sin(th) * sp.cos(ps), I3 * o3 - L0 * sp.cos(th)], [fd, td, pd], dict=True)[0]
psid = L0 * sp.cos(th) * (1 / I3 - 1 / I1)
check("標準6(1) θ' = 0、φ' = L0/I1、ψ' = L0cosθ(1/I3 − 1/I1)", zero(sol[td]) and zero(sol[fd] - L0 / I1) and zero(sol[pd] - psid))
o3v = sp.symbols("omega3", positive=True)
check("標準6(2) I3 = 2I1、cosθ ≈ 1 で φ' = 2ω3。ψ' = −Ω_b = −ω3（近似なし）", zero((L0 / I1).subs(L0, I3 * o3v).subs(I3, 2 * I1) - 2 * o3v) and zero(psid.subs(L0, I3 * o3v / sp.cos(th)) + (I3 - I1) / I1 * o3v) and zero(((I3 - I1) / I1).subs(I3, 2 * I1) - 1))
de = sp.symbols("delta", positive=True)
tw = sp.simplify((psid / (L0 / I1)).subs(th, h90 - de))
check("標準6(3) ひねりの回数 sinδ(I1/I3 − 1)、δ = 0.10、比 16 で約 1.5 回", zero(tw - sp.sin(de) * (I1 / I3 - 1)) and shown(np.sin(0.10) * 15, "1.5") and close(0.10 * 15, 1.5))


def euler_free(I, w):
    return np.array([(I[1] - I[2]) * w[1] * w[2] / I[0], (I[2] - I[0]) * w[2] * w[0] / I[1], (I[0] - I[1]) * w[0] * w[1] / I[2]])


# 数値：オイラーの運動方程式と回転行列を時間で追い、宙返り1回（φ が 2π）ごとのひねり（ψ）を数える
In = np.array([16.0, 16.0, 1.0])
th_n = np.pi / 2 - 0.10
L0n = 16.0 * 2 * np.pi  # φ' = 2π（宙返り1回 1 s）
RT = Rn(0.0, th_n, 0.3)
wb = np.array([L0n * np.sin(th_n) * np.sin(0.3), L0n * np.sin(th_n) * np.cos(0.3), L0n * np.cos(th_n)]) / In


def rhs6(tt_, y_):
    Rm, wv = y_[:9].reshape(3, 3), y_[9:]
    Sk = np.array([[0, -wv[2], wv[1]], [wv[2], 0, -wv[0]], [-wv[1], wv[0], 0]])
    return np.concatenate([(Rm @ Sk).ravel(), euler_free(In, wv)])


_, y6 = rk4(rhs6, np.concatenate([RT.ravel(), wb]), 1.0, 4000)
psi_tr = np.unwrap(np.arctan2(y6[:, 6], y6[:, 7]))  # R の3行目 = (sinθ sinψ, sinθ cosψ, cosθ)
phi_tr = np.unwrap(np.arctan2(y6[:, 2], -y6[:, 5]))  # R の3列目 = (sinφ sinθ, −cosφ sinθ, cosθ)
check("標準6(3) 数値 1 s に宙返り1回、ひねり約 1.5 回、傾きは一定", close(phi_tr[-1] - phi_tr[0], 2 * np.pi, 1e-6) and shown((psi_tr[-1] - psi_tr[0]) / (2 * np.pi), "1.5") and np.ptp(y6[:, 8]) < 1e-8)
f6 = 2 * np.pi
check("標準6 確かめ φ' ≈ 6.28、ω3 ≈ 10.0、ψ' ≈ 9.4 rad/s、約 1.5 回/s", shown(f6, "6.28") and shown(16 * f6 * np.sin(0.1), "10.0") and shown(16 * f6 * np.sin(0.1) - f6 * np.sin(0.1), "9.4") and shown(15 * np.sin(0.1), "1.5"))
check("標準6 極限 δ → 0 でひねり 0、I1 = I3 で ψ' = 0", sp.limit(tw, de, 0) == 0 and zero(psid.subs(I3, I1)))
check("標準6 誤り1 ω3 で数えると 16 sinδ ≈ 1.6 回、I1 = I3 でも sinδ 回が残る", shown(16 * np.sin(0.1), "1.6") and zero((L0 * sp.cos(th) / I3 / (L0 / I1)).subs({I3: I1, th: h90 - de}) - sp.sin(de)))
check("標準6 誤り2 cosδ を入れると約 15 回（δ = 0 でも 15 回）", shown(15 * np.cos(0.1), "15") and 15 * np.cos(0) == 15)
T6 = L0**2 / 2 * (sp.sin(th) ** 2 / I1 + sp.cos(th) ** 2 / I3)
w_sub = {fd: L0 / I1, td: 0, pd: psid}
check("標準6 もう一歩 T = (L0²/2)(sin²θ/I1 + cos²θ/I3)、傾けると 1 + 15sin²δ ≈ 1.15 倍", zero((I1 * (o1**2 + o2**2) / 2 + I3 * o3**2 / 2).subs(w_sub) - T6) and zero((T6 / (L0**2 / (2 * I1))).subs({th: h90 - de}).subs(I3, I1 / 16) - (1 + 15 * sp.sin(de) ** 2)) and shown(1 + 15 * np.sin(0.1) ** 2, "1.15"))

# ── 標準7　中の見えない箱の主軸 ─────────────────────────────
Ixx, Iyy, Ixy, be = sp.symbols("Ixx Iyy Ixy beta", real=True)
n7 = sp.Matrix([sp.cos(be), sp.sin(be)])
Ib = (n7.T * sp.Matrix([[Ixx, Ixy], [Ixy, Iyy]]) * n7)[0]
check("標準7(1) I(β) = (Ixx+Iyy)/2 + (Ixx−Iyy)/2 cos2β + Ixy sin2β", sp.simplify(Ib - ((Ixx + Iyy) / 2 + (Ixx - Iyy) / 2 * sp.cos(2 * be) + Ixy * sp.sin(2 * be))) == 0)
check("標準7(1) Ixy = 5.73 − 4.00 = 1.73 ≈ √3", close(5.73 - (5.00 + 3.00) / 2, 1.73) and shown(np.sqrt(3), "1.73"))
r3s = sp.sqrt(3)
J7 = sp.Matrix([[5, r3s], [r3s, 3]])
I7 = 4 + 2 * sp.cos(2 * be - sp.pi / 3)
check("標準7(2) 4 + 2cos(2β − 60°) が測った 5、4+√3、3 を通り、テンソルの式と一致", sp.simplify(I7 - Ib.subs({Ixx: 5, Iyy: 3, Ixy: r3s})) == 0 and [sp.simplify(I7.subs(be, b_)) for b_ in (0, sp.pi / 4, h90)] == [5, 4 + r3s, 3])
check("標準7(2) (√3, 1) は固有値 6、(−1, √3) は固有値 2", J7 * sp.Matrix([r3s, 1]) == 6 * sp.Matrix([r3s, 1]) and (J7 * sp.Matrix([-1, r3s]) - 2 * sp.Matrix([-1, r3s])).applyfunc(sp.simplify) == sp.zeros(2, 1))
ev7, vc7 = np.linalg.eigh(np.array([[5.0, 1.73], [1.73, 3.0]]))
check("標準7(2) 測った値のままでも 6.0・2.0、向き 30°・120°", shown(ev7[1], "6.0") and shown(ev7[0], "2.0") and shown(np.degrees(np.arctan2(vc7[1, 1], vc7[0, 1])) % 180, "30") and shown(np.degrees(np.arctan2(vc7[1, 0], vc7[0, 0])) % 180, "120"))
s7 = [(2 + 7 - 6) / 2, (7 + 6 - 2) / 2, (6 + 2 - 7) / 2]
check("標準7(3) Σmx1² = 1.5、Σmx2² = 5.5、Σmx3² = 0.50。逆に足すと 6、2、7 にもどる", s7 == [1.5, 5.5, 0.5] and [s7[1] + s7[2], s7[2] + s7[0], s7[0] + s7[1]] == [6, 2, 7])
w7 = [np.sqrt(v * 1e-3 / 0.50) for v in s7]
check("標準7(3) 広がり 0.055 m、0.10 m、0.032 m（5.5 cm、10 cm、3.2 cm）", shown(w7[0], "0.055") and shown(w7[1], "0.10") and shown(w7[2], "0.032"))
check("標準7(3) 平方根の中 3.0、11、1.0（×10^-3）", close(1.5 / 0.5, 3.0) and close(5.5 / 0.5, 11) and close(0.5 / 0.5, 1.0))


def box7(mu7):
    """z = ±0.10 m に質量 mu7 のおもりを1つずつ足した箱の慣性テンソル（単位 10^-3 kg·m²）。定義の和で足す。"""
    J = np.array([[5.0, np.sqrt(3), 0.0], [np.sqrt(3), 3.0, 0.0], [0.0, 0.0, 7.0]])
    for z7 in (0.10, -0.10):
        r7 = np.array([0.0, 0.0, z7])
        J += 1e3 * mu7 * (r7 @ r7 * np.eye(3) - np.outer(r7, r7))
    return J


ax7 = np.array([[np.sqrt(3) / 2, 0.5, 0.0], [-0.5, np.sqrt(3) / 2, 0.0], [0.0, 0.0, 1.0]])   # 30°、120°、z の向き
ok7, un7 = True, []
for mu7 in (0.0, 0.03, 0.10, 0.20, 0.30, 0.50):
    D7 = ax7 @ box7(mu7) @ ax7.T
    s_ = 2 * mu7 * 0.10**2 * 1e3
    ok7 &= np.allclose(D7, np.diag([6 + s_, 2 + s_, 7.0]))
    big = []
    for ax in range(3):
        w_i = np.full(3, 1e-5)
        w_i[ax] = 1.0
        _, y7 = rk4(lambda tt_, w_: euler_free(np.diag(D7), w_), w_i, 40.0, 4000)
        big.append(np.abs(y7[:, [j for j in range(3) if j != ax]]).max() > 1e-3)
    un7.append([k7 for k7 in range(3) if big[k7]])
check("標準7(4) おもりを足しても主軸は 30°・120°・z のまま、主慣性モーメントは 6+s、2+s、7", ok7)
check("標準7(4) 数値 不安定な軸は μ = 0・0.03 で 30°、0.10・0.20 で z、0.30・0.50 で 120°", un7 == [[0], [0], [2], [2], [1], [1]])
check("標準7(4) 境目は μ = 0.050 kg（6 + s = 7）と 0.25 kg（2 + s = 7）", close(box7(0.050)[2, 2], ax7[0] @ box7(0.050) @ ax7[0]) and close(box7(0.25)[2, 2], ax7[1] @ box7(0.25) @ ax7[1]) and close(1.0e-3 / 0.020, 0.050) and close(5.0e-3 / 0.020, 0.25))
w7inf = np.linalg.eigh(box7(100.0))
check("標準7 極限 おもりがとても重いと、z 軸の慣性モーメントが最小", close(w7inf[0][0], 7.0) and abs(w7inf[1][2, 0]) > 0.999)
check("標準7 確かめ 薄い板なら I3 = 8.0、I(β) + I(β+90°) = 8", 6 + 2 == 8 and sp.simplify(I7 + I7.subs(be, be + h90)) == 8)
amp7 = np.sqrt(1 + 5.73**2)
check("標準7 誤り1 振れ幅 約 5.8、最小 −1.8", shown(amp7, "5.8") and shown(-(4 - amp7), "1.8") and close(5.8 - 4, 1.8))
check("標準7 誤り2 (1,1) にかけると (6.73, 4.73)", close(5 + 1.73, 6.73) and close(1.73 + 3, 4.73))
check("標準7 誤り3 2cos(2β+60°) だと 45° で約 2.27、最大は 150°・最小は 60°", shown(4 + 2 * np.cos(np.radians(150)), "2.27") and close(np.cos(np.radians(2 * 150 + 60)), 1) and close(np.cos(np.radians(2 * 60 + 60)), -1))

# ── 標準8　回る車輪をつるすと、振り子の振動面が回る ─────────────────
tq8 = sp.symbols("tq8")
wo8, pI8 = sp.symbols("wo8 pI8", positive=True)   # Mgd/I1 と p/I1
ux8, uy8 = sp.Function("ux8")(tq8), sp.Function("uy8")(tq8)
ev8 = sp.Matrix([ux8, uy8, -1])   # 小さな振れの e3（1次まで）
dL8 = ev8.cross(ev8.diff(tq8, 2)) + pI8 * ev8.diff(tq8) - ev8.cross(sp.Matrix([0, 0, -wo8]))   # （振れの角運動量 ＋ 車輪の角運動量）の変わり方 − 重力のトルク
check("標準8(4) 「振れと車輪の角運動量の変わり方の和 = 重力のトルク」が、(3) の x、y の式と同じ", zero(dL8[0] - (uy8.diff(tq8, 2) + wo8 * uy8 + pI8 * ux8.diff(tq8))) and zero(dL8[1] + (ux8.diff(tq8, 2) + wo8 * ux8 - pI8 * uy8.diff(tq8))))
C, p, Mgd = sp.symbols("C p Mgd", positive=True)
eq8 = I1 * q**2 * sp.cos(th) - p * q + Mgd  # θ'' = 0、sinθ で割った式
check("標準8(1) cosθ0 = −C で I1Cφ'² + pφ' − Mgd = 0", zero(-eq8.subs(sp.cos(th), -C) - (I1 * C * q**2 + p * q - Mgd)))
rt = sp.solve(I1 * C * q**2 + p * q - Mgd, q)
check("標準8(1) 解の式、積 −Mgd/(I1C) < 0、判別式 p² + 4I1CMgd > 0", zero(sp.prod(rt) + Mgd / (I1 * C)) and all(zero(I1 * C * r8**2 + p * r8 - Mgd) for r8 in rt) and set(sp.simplify(2 * I1 * C * r8 + p) ** 2 for r8 in rt) == {4 * C * I1 * Mgd + p**2})
check("標準8(1) p = 0 で φ' = ±√(Mgd/(I1C))。おもり1つ（I1 = Mℓ²、d = ℓ）なら √(g/(ℓC)) の円錐振り子", all(zero(r8.subs(p, 0) ** 2 - Mgd / (I1 * C)) for r8 in rt) and zero((Mgd / (I1 * C)).subs({Mgd: m * g * ell, I1: m * ell**2}) - g / (ell * C)))
check("標準8(2) C = 1 で Ω1 + Ω2 = −p/I1", zero(sum(rt).subs(C, 1) + p / I1))
Oi, a8 = sp.symbols("Omega_i a", real=True)
wo2 = Mgd / I1
xx, yy = a8 * sp.cos(Oi * t), a8 * sp.sin(Oi * t)
e1_ = sp.diff(xx, t, 2) + wo2 * xx - p / I1 * sp.diff(yy, t)
e2_ = sp.diff(yy, t, 2) + wo2 * yy + p / I1 * sp.diff(xx, t)
fac = -(I1 * Oi**2 + p * Oi - Mgd) / I1
check("標準8(3) 円運動を入れると、どちらの式も (2) の2次方程式になる", zero(e1_ - fac * xx) and zero(e2_ - fac * yy))
A1, A2 = sp.symbols("A1 A2", real=True)
sx8 = a8 * sp.cos(A1 * t) + a8 * sp.cos(A2 * t)
sy8 = a8 * sp.sin(A1 * t) + a8 * sp.sin(A2 * t)
cm = 2 * a8 * sp.cos((A1 - A2) * t / 2)
check("標準8(3) 和 = 2a cos((Ω1−Ω2)t/2)(cos, sin)((Ω1+Ω2)t/2)", zero(sp.expand((sx8 - cm * sp.cos((A1 + A2) * t / 2)).rewrite(sp.exp))) and zero(sp.expand((sy8 - cm * sp.sin((A1 + A2) * t / 2)).rewrite(sp.exp))))
pn = 5.0e-3 * 20
check("標準8(4) p = 0.10、p/(2I1) = 0.050 rad/s、1周 126 s", close(pn, 0.10) and close(pn / 2.0, 0.050) and shown(2 * np.pi / 0.050, "126"))
rn = np.sort(np.roots([1.0, pn, -9.8]))
check("標準8 確かめ Ω1 ≈ 3.08、Ω2 ≈ −3.18、和 −0.10", shown(rn[1], "3.08") and shown(-rn[0], "3.18") and close(rn.sum(), -0.10))


def hang(tt_, z_):
    """つるしたこまの、近似のない運動方程式（軸の向き n、I1 n×n'' + p n' = トルク）。Mgd = 9.8、I1 = 1、p = 0.10。"""
    n_, v8 = z_[:3], z_[3:]
    rhs = 9.8 * np.cross(n_, [0, 0, -1.0]) - pn * v8
    return np.concatenate([v8, -np.cross(n_, rhs) - (v8 @ v8) * n_])


amp = 0.05
nu = -pn / 2
z0 = np.array([np.sin(amp), 0, -np.cos(amp), 0, np.sin(amp) * nu, 0.0])  # 2つの円運動の重ね合わせのはじめの速度
_, y8 = rk4(hang, z0, 20.0, 20000)
seg = y8[19000:]
j8 = np.argmax(np.hypot(seg[:, 0], seg[:, 1]))
ang8 = np.arctan2(seg[j8, 1], seg[j8, 0])
ang8 = (ang8 + np.pi / 2) % np.pi - np.pi / 2
t8 = (19000 + j8) * 20.0 / 20000
check("標準8(3)(4) 数値 近似のない式でも、振動面は約 −0.050 rad/s（時計回り）で回る", abs(ang8 / t8 + 0.050) < 0.002)
fast = [r8.subs({I1: 1, C: 1, Mgd: 1, p: 100}) for r8 in rt]
check("標準8 極限 p が大きいと Mgd/p と −p/(I1C)", any(close(f8, 1 / 100, 1e-3) for f8 in fast) and any(close(f8, -100, 1e-3) for f8 in fast))
check("標準8 極限 p → 0 で直線の回る角速度 0", (p / (2 * I1)).subs(p, 0) == 0)
check("標準8 誤り1 I1Cφ'² − pφ' + Mgd = 0 は p = 0 で φ'² < 0", zero(sp.solve((I1 * C * q - p * 0 + Mgd), q)[0] + Mgd / (I1 * C)))
check("標準8 誤り2 半分を忘れると 0.10 rad/s、約 63 s", shown(2 * np.pi / 0.10, "63"))
check("標準8 図2 線の回る向きは時計回り（ν = −0.08 < 0）、ω3 > 0 は e3（下向き）のまわりの右ねじで、上から見て時計回り", -0.08 < 0 and nu < 0 and np.cross([0, 0, -1.0], [1.0, 0, 0])[1] < 0)
# フーコーの振り子の式で、向きの回る角速度が −Ω sinλ になること（同じ形の式で p/I1 = 2Ω sinλ）
Of = sp.symbols("Omega_F", positive=True)
wt = sp.sqrt(wo2 + Of**2)
xf = sp.cos(wt * t) * sp.cos(Of * t)
yf = -sp.cos(wt * t) * sp.sin(Of * t)
check("標準8(4) 2Ωsinλ = p/I1 と置くと、時計回りに Ωsinλ で回る線の上の往復が解", zero(sp.diff(xf, t, 2) + wo2 * xf - 2 * Of * sp.diff(yf, t)) and zero(sp.diff(yf, t, 2) + wo2 * yf + 2 * Of * sp.diff(xf, t)))

if not ok_all:
    print("NG があります")
    sys.exit(1)
