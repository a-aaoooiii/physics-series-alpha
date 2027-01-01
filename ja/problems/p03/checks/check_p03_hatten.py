#!/usr/bin/env python3
"""問題集 第3巻「運動方程式を解く」発展1〜5・総合1〜2 の検算（丙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・ヒントと図の中の数値を、解説の式をなぞらずに確かめる。
式は SymPy、運動は小さな時間の刻みで追う計算（SciPy）で、別の道から確かめる。≈ の値は、丸める前の値を四捨五入して比べる。
使い方: python3 -B ja/problems/p03/checks/check_p03_hatten.py   （各行が OK なら合格）"""
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq

ok_all = True
pi = math.pi


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


def close(a, b, rel=1e-6, abs_=1e-12):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def sig(x, n):
    """x を有効数字 n 桁に四捨五入した値"""
    x = float(x)
    if x == 0:
        return 0.0
    return round(x, n - 1 - math.floor(math.log10(abs(x))))


def rd(x, shown, n):
    """丸める前の x を n 桁に丸めると、書いた値 shown になるか"""
    return math.isclose(sig(x, n), shown, rel_tol=1e-9)


def run(f, y0, T, events=None, rtol=1e-10, atol=1e-13, max_step=np.inf, dense=True):
    return solve_ivp(f, (0, T), y0, method="DOP853", rtol=rtol, atol=atol, dense_output=dense, events=events, max_step=max_step)


t, x, u, s, w, r = sp.symbols("t x u s w r", real=True)
a, a0, b, be, c, d, ep, g, gam, k, m, om0, om1, Q, al = sp.symbols("a a0 b beta c d epsilon g gamma k m omega0 omega1 Q alpha", positive=True)
I = sp.I

# ══ 発展1　2種類の抵抗が混ざった振り子 ══════════════════════════
v = sp.Symbol("v", real=True)
check("発展1 (1) dE/dt = v(−bv − cv|v|) = −bv² − c|v|³", zero(v * (-b * v - c * v * sp.Abs(v)) + b * v**2 + c * sp.Abs(v) ** 3))
check("発展1 (1) ⟨sin²⟩ = 1/2、∫₀^π sin³ = 4/3、⟨|sin|³⟩ = 4/(3π) ≈ 0.424",
      zero(sp.integrate(sp.sin(u) ** 2, (u, 0, 2 * sp.pi)) / (2 * sp.pi) - sp.Rational(1, 2)) and sp.integrate(sp.sin(u) ** 3, (u, 0, sp.pi)) == sp.Rational(4, 3)
      and close(quad(lambda z: abs(math.sin(z)) ** 3, 0, 2 * pi, points=[pi])[0] / (2 * pi), 4 / (3 * pi), 1e-9) and rd(4 / (3 * pi), 0.424, 3))
prim = -sp.cos(u) + sp.cos(u) ** 3 / 3
check("発展1 (1) −cos α + cos³α/3 は sin³α の原始関数で、端の値は 2/3 と −2/3", zero(sp.simplify(sp.diff(prim, u) - sp.sin(u) ** 3)) and prim.subs(u, sp.pi) == sp.Rational(2, 3) and prim.subs(u, 0) == -sp.Rational(2, 3))
beta1 = 4 * c * om0 / (3 * sp.pi * m)
dEa = -b * om0**2 / 2 * a**2 - 4 * c * om0**3 / (3 * sp.pi) * a**3
check("発展1 (1) dE/dt を mω0²a で割ると −(b/2m)a − βa²、β = 4cω0/(3πm)", zero(dEa / (m * om0**2 * a) + b / (2 * m) * a + beta1 * a**2))
ast = gam / (2 * be)
at = a0 * sp.exp(-gam * t / 2) / (1 + (a0 / ast) * (1 - sp.exp(-gam * t / 2)))
inv = (1 / a0 + 1 / ast) * sp.exp(gam * t / 2) - 1 / ast
check("発展1 (2) a(t) は a' = −(γ/2)a − βa²、a(0) = a0 を満たす", zero(sp.diff(at, t) + gam / 2 * at + be * at**2) and at.subs(t, 0) == a0)
check("発展1 (2) u = 1/a は u' − (γ/2)u = β、1/a = (1/a0 + 1/a*)e^(γt/2) − 1/a*", zero(sp.diff(inv, t) - gam / 2 * inv - be) and zero(sp.simplify(inv * at - 1)))
check("発展1 (2) u = −2β/γ = −1/a* は定数の解。a = a* で2つの項が等しい", zero(-gam / 2 * (-1 / ast) - be) and zero(gam / 2 * ast - be * ast**2))
check("発展1 (2) 1/a − (e^(γt/2) − 1)/a* = e^(γt/2)/a0 > 0（a0 によらず a < a*/(e^(γt/2) − 1)）", zero(inv - (sp.exp(gam * t / 2) - 1) / ast - sp.exp(gam * t / 2) / a0)
      and zero(sp.limit(at.subs({gam: sp.Rational(1, 50), be: sp.Rational(1, 5), t: 30}), a0, sp.oo) - (sp.Rational(1, 20) / (sp.exp(sp.Rational(3, 10)) - 1))))
gh = 0.693 / 69.3
check("発展1 (3) γ/2 = 0.693/69.3 = 0.0100 1/s（ln2/69.3 でも同じ桁）", rd(gh, 0.0100, 3) and rd(math.log(2) / 69.3, 0.0100, 3))
check("発展1 (3) 半分になる時刻：e^(γt/2) = (2 + r)/(1 + r)（r = a0/a*）", zero(sp.solve(sp.Eq((1 + r) * w - r, 2), w)[0] - (2 + r) / (1 + r)))
check("発展1 (3) e^0.182 = 1.20、(2 + r)/(1 + r) = 1.20 → r = 4.0、a* = 0.050 m", rd(math.exp(0.182), 1.20, 3) and sp.solve(sp.Eq((2 + r) / (1 + r), sp.Rational(6, 5)), r) == [4] and close(0.20 / 4, 0.050))
b1n = 0.0100 / 0.050
c1n = 3 * pi * 0.50 * b1n / (4 * 3.0)
check("発展1 (3) β = 0.20 1/(m·s)、c ≈ 0.079 kg/m（π = 3.14 でも同じ）", close(b1n, 0.20) and rd(c1n, 0.079, 2) and rd(3 * 3.14 * 0.5 * 0.2 / 12, 0.079, 2))
amp1 = lambda T, A: A * math.exp(-0.01 * T) / (1 + A / 0.05 * (1 - math.exp(-0.01 * T)))
half = lambda A: brentq(lambda T: amp1(T, A) - A / 2, 0, 200)
check(f"発展1 (3) 半分になる時間：18.2 s、28.8 s、40.5 s、振れ幅が小さいと 69.3 s（{half(.2):.2f}, {half(.1):.2f}, {half(.05):.2f}, {half(1e-7):.2f}）",
      rd(half(.2), 18.2, 3) and rd(half(.1), 28.8, 3) and rd(half(.05), 40.5, 3) and rd(half(1e-7), 69.3, 3) and rd(math.log(4 / 3), 0.288, 3) and rd(math.log(1.5), 0.405, 3) and close(0.288 / 0.0100, 28.8) and close(0.405 / 0.0100, 40.5))
check("発展1 図1 の時刻 18.2、47.0、87.5 s（足し算。式の a も 0.10、0.050、0.025 m）", close(18.2 + 28.8, 47.0) and close(47.0 + 40.5, 87.5) and all(abs(amp1(T, .2) - A) < 0.002 * A for T, A in ((18.2, .1), (47.0, .05), (87.5, .025))))
check("発展1 確かめ c → 0 で a0 e^(−γt/2)、b → 0 で a0/(1 + βa0t)（a' = −βa² の解）", zero(sp.limit(at, be, 0) - a0 * sp.exp(-gam * t / 2)) and zero(sp.limit(at, gam, 0) - a0 / (1 + be * a0 * t)) and zero(sp.diff(a0 / (1 + be * a0 * t), t) + be * (a0 / (1 + be * a0 * t)) ** 2))
z1 = run(lambda T, Y: [Y[1], -9.0 * Y[0] - 0.02 * Y[1] - c1n / 0.5 * Y[1] * abs(Y[1])], [0.20, 0.0], 92, rtol=1e-9, atol=1e-12, events=lambda T, Y: Y[1])
err1 = [abs(abs(z1.sol(T)[0]) / amp1(T, .2) - 1) for T in z1.t_events[0]]
check(f"発展1 確かめ もとの運動方程式を追った、両端での変位（{len(err1)} 回）と式とのずれは 0.01% 未満（最大 {max(err1) * 100:.5f}%）", len(err1) > 80 and max(err1) < 1e-4)
loss1 = 1 - (amp1(2 * pi / 3, .2) / .2) ** 2
check(f"発展1 確かめ はじめの1周期に失うエネルギーは2割近く（{loss1:.3f}）", 0.17 < loss1 < 0.20)
check("発展1 誤り1 (1/2)^(3/2) ≈ 0.354 とすると c は 1.2 倍の約 0.094 kg/m", rd(0.5**1.5, 0.354, 3) and rd(4 / (3 * pi) / 0.5**1.5, 1.2, 2) and rd(c1n * 4 / (3 * pi) / 0.5**1.5, 0.094, 2))
check("発展1 誤り3 0.693/18.2 ≈ 0.038、3回で 54.6 s", rd(0.693 / 18.2, 0.038, 2) and close(3 * 18.2, 54.6))
nn = sp.Symbol("n", positive=True)
check("発展1 もう一歩 抵抗力が |v|^n なら dE/dt ∝ a^(n+1) で a' ∝ a^n", zero(sp.simplify(a ** (nn + 1) / a / a**nn - 1)))

# ══ 発展2　振り子の周期は、どれだけ延びるか ══════════════════════
per = lambda q0: 2 / pi * quad(lambda z: 1 / math.sqrt(1 - (math.sin(q0 / 2) * math.sin(z)) ** 2), 0, pi / 2, epsabs=1e-13)[0]


def agm(q):
    p, y = 1.0, math.cos(q / 2)
    for _ in range(12):
        p, y = (p + y) / 2, math.sqrt(p * y)
    return 1 / p


for q0 in (0.5, pi / 2, 2.6):
    zz = run(lambda T, Y: [Y[1], -math.sin(Y[0])], [q0, 0.0], 12, events=lambda T, Y: Y[0])
    check(f"発展2 (1) θ0 = {q0:.2f} rad：運動方程式を追った 4 分の 1 周期 × 4 が、積分の式と一致", close(zz.t_events[0][0] * 4 / (2 * pi), per(q0), 1e-8))
check("発展2 図1 の「正しい値」の計算（くり返しの平均）は (1) の積分と一致", all(close(agm(q), per(q), 1e-9) for q in (0.1, 1, 2, 2.6)))
th, th0 = sp.symbols("theta theta0", positive=True)
check("発展2 (1) (2g/ℓ)(cos θ − cos θ0) = (4g/ℓ)(p² − sin²(θ/2))", zero(sp.simplify(sp.expand_trig(2 * (sp.cos(2 * s) - sp.cos(2 * u)) - 4 * (sp.sin(u) ** 2 - sp.sin(s) ** 2)))))
p = sp.Symbol("p", positive=True)
thu = 2 * sp.asin(p * sp.sin(u))
check("発展2 (1) sin(θ/2) = p sin u なら dθ/du = 2p cos u/√(1 − p² sin²u)", zero(sp.simplify(sp.diff(thu, u) - 2 * p * sp.cos(u) / sp.sqrt(1 - p**2 * sp.sin(u) ** 2))))
check("発展2 (2) はさみうち 1 < T/T0 < 1/cos(θ0/2)", all(1 < per(q) < 1 / math.cos(q / 2) for q in (.01, .1, .5, 1, 2, 3, 3.1)))
check("発展2 (2) ∫₀^{π/2} sin²u du = π/4、2次まで 1 + θ0²/16、上限の2次は 1 + θ0²/8",
      sp.integrate(sp.sin(u) ** 2, (u, 0, sp.pi / 2)) == sp.pi / 4 and zero(sp.series(1 + sp.sin(th0 / 2) ** 2 / 4, th0, 0, 3).removeO() - 1 - th0**2 / 16)
      and zero(sp.series(1 / sp.cos(th0 / 2), th0, 0, 3).removeO() - 1 - th0**2 / 8) and all(abs((per(q) - 1) / (q * q / 16) - 1) < 0.02 for q in (.05, .1, .2)))
check("発展2 (2) θ²/2 − (1 − cos θ) の微分は θ − sin θ > 0（θ > 0）", zero(sp.diff(th**2 / 2 - 1 + sp.cos(th), th) - (th - sp.sin(th))) and all(q - math.sin(q) > 0 for q in (.01, .5, 1, 2, 3)))
check("発展2 (2) 同じ角での運動エネルギーは放物線より小さい（図1：θ0 = 120°、θ = 0.95）", math.cos(.95) - math.cos(2 * pi / 3) < ((2 * pi / 3) ** 2 - .95**2) / 2)
check("発展2 (3) 0.10 rad：6.25×10⁻⁴、1日 54 s（正確な周期でも 54 s）", close(0.1**2 / 16, 6.25e-4) and close(86400 * 6.25e-4, 54) and rd(86400 * (1 - 1 / per(.1)), 54, 2))
check("発展2 (3) 0.080 rad：4.0×10⁻⁴、約 35 s、差は約 19 s", close(.08**2 / 16, 4.0e-4) and rd(86400 * 4e-4, 35, 2) and rd(86400 * 2.25e-4, 19, 2) and rd(86400 * (1 / per(.08) - 1 / per(.1)), 19, 2))
q2 = 1 + (pi / 2) ** 2 / 16
check(f"発展2 (3) 90°：1.154、正しい値 1.180、差 0.026、ずれ約 2%（{(per(pi / 2) - q2) / per(pi / 2) * 100:.2f}%）", rd(q2, 1.154, 4) and close(q2, 1 + pi**2 / 64) and rd(per(pi / 2), 1.180, 4) and rd(per(pi / 2) - q2, 0.026, 2) and rd((per(pi / 2) - q2) / per(pi / 2), 0.02, 1))
check("発展2 確かめ 上限 1/cos45° = 1.414、θ0 → π で周期が限りなく長くなる", rd(1 / math.cos(pi / 4), 1.414, 4) and per(pi - 1e-3) > 5 and per(pi - 1e-5) > 7.8)
check("発展2 誤り1 1 + θ0²/4 なら 0.10 rad で 216 s（4倍）で、上限 1 + θ0²/8 をこえる", close(86400 * .01 / 4, 216) and .01 / 4 > 1 / math.cos(.05) - 1)
q4 = q2 + 11 * (pi / 2) ** 4 / 3072
check(f"発展2 もう一歩 4次まで 1 + θ0²/16 + 11θ0⁴/3072、90° で 1.176、ずれ約 0.4%（{(per(pi / 2) - q4) / per(pi / 2) * 100:.2f}%）、170° は 2.44 倍",
      rd(q4, 1.176, 4) and rd((per(pi / 2) - q4) / per(pi / 2), 0.004, 1) and rd(per(math.radians(170)), 2.44, 3)
      and zero(sp.series(1 + sp.sin(th0 / 2) ** 2 / 4 + sp.Rational(9, 64) * sp.sin(th0 / 2) ** 4, th0, 0, 5).removeO() - 1 - th0**2 / 16 - sp.Rational(11, 3072) * th0**4))

# ══ 発展3　鳴っているおんさが、もう1つを鳴らす ══════════════════
Om = om1 - I * gam / 2
w0s = om1**2 + gam**2 / 4
B0 = sp.Symbol("B")
check("発展3 (1) Ω² + iγΩ = ω1² + γ²/4 = ω0²", zero(Om**2 + I * gam * Om - w0s))
zt = B0 * t * sp.exp(-I * Om * t)
check("発展3 (1) z = B t e^(−iΩt) の z'、z'' と、左辺が −2iω1 B e^(−iΩt) になること",
      zero(sp.diff(zt, t) - B0 * (1 - I * Om * t) * sp.exp(-I * Om * t)) and zero(sp.simplify((sp.diff(zt, t, 2) - B0 * (-2 * I * Om - Om**2 * t) * sp.exp(-I * Om * t)) * sp.exp(I * Om * t)))
      and zero(sp.simplify((sp.diff(zt, t, 2) + gam * sp.diff(zt, t) + w0s * zt) * sp.exp(I * Om * t) + 2 * I * om1 * B0)))
x1 = a * sp.exp(-gam * t / 2) * sp.cos(om1 * t)
x2 = ep * w0s * a / (2 * om1) * t * sp.exp(-gam * t / 2) * sp.sin(om1 * t)
check("発展3 (1) x2 = (εω0²a/(2ω1)) t e^(−γt/2) sin ω1t は方程式の解で、t = 0 で静止", zero(sp.diff(x2, t, 2) + gam * sp.diff(x2, t) + w0s * x2 - ep * w0s * x1) and x2.subs(t, 0) == 0 and zero(sp.diff(x2, t).subs(t, 0)))
check("発展3 (2) (t e^(−γt/2))' = (1 − γt/2)e^(−γt/2) は t = 2/γ で0、最大は 2/(eγ)", zero(sp.diff(t * sp.exp(-gam * t / 2), t) - (1 - gam * t / 2) * sp.exp(-gam * t / 2)) and zero((t * sp.exp(-gam * t / 2)).subs(t, 2 / gam) - 2 / (sp.E * gam)))
W3, Q3, e3 = 2 * pi * 440, 1000.0, 1e-4
check("発展3 (2) ω0 = 2.76×10³ rad/s、2Q/ω0 ≈ 0.72 s、εQ/e ≈ 0.037", rd(W3, 2.76e3, 3) and rd(2 * Q3 / W3, 0.72, 2) and rd(2000 / 2.76e3, 0.72, 2) and rd(e3 * Q3 / math.e, 0.037, 2) and rd(0.10 / 2.72, 0.037, 2))
# 運動方程式を直接追う（ω0 = 1、Q = 60）。押し返す影響も入れて、(εQ)² の程度かを見る
gz = 1 / 60.0


def pair(wb, eps, back):
    f = lambda T, Y: [Y[1], -gz * Y[1] - Y[0] + (eps * Y[2] if back else 0.0), Y[3], -gz * Y[3] - wb**2 * Y[2] + eps * Y[0]]
    return run(f, [1.0, -gz / 2, 0.0, 0.0], 400)


TT = np.linspace(0, 400, 80001)
free = pair(1.0, 1.7e-3, False).sol(TT)
pair_sol = run(lambda T, Y: [Y[1], -gz * Y[1] - Y[0], Y[3], -gz * Y[3] - Y[2] + 1.7e-3 * Y[0]], [1.0, -gz / 2, 0.0, 0.0], 700).sol
check("発展3 (2) Q = 60 で追うと、2つ目の最大は εQ/e（1%以内）で、時刻は 2Q/ω0 の近く", abs(np.abs(free[2]).max() / (1.7e-3 * 60 / math.e) - 1) < .01 and abs(TT[np.abs(free[2]).argmax()] / 120 - 1) < .03)
with_b = pair(1.0, 1.7e-3, True).sol(TT)
chg = np.abs(with_b[0] - free[0]).max()
check(f"発展3 (2) 押し返す影響で1つ目が変わる分は a の (εQ)² 倍くらい（(εQ)² = {(1.7e-3 * 60) ** 2:.4f}、追った値 {chg:.4f}）", 0.1 < chg / (1.7e-3 * 60) ** 2 < 1)
E1z = .5 * (free[0][0] ** 2 + free[1][0] ** 2)
heldE = (.5 * (free[2] ** 2 + free[3] ** 2)).max() / E1z
movedE = quad(lambda T: gz * pair_sol(T)[3] ** 2, 0, 700, limit=2000)[0] / E1z
check(f"発展3 (2) 2つ目がもつエネルギーの最大は (εQ/e)² 倍、抵抗で失う分も合わせて移るエネルギーは (εQ)²/2 倍（{heldE:.5f}、{movedE:.5f}）",
      close(heldE, (1.7e-3 * 60 / math.e) ** 2, .03) and close(movedE, (1.7e-3 * 60) ** 2 / 2, .02) and 3 < movedE / heldE < 4)
w0p2 = sp.Symbol("w0p2", positive=True)
w1p = sp.sqrt(w0p2 - gam**2 / 4)
x2p = ep * w0s * a / (w0p2 - w0s) * sp.exp(-gam * t / 2) * (sp.cos(om1 * t) - sp.cos(w1p * t))
check("発展3 (3) ずれた場合の x2 は方程式の解で、t = 0 で静止", zero(sp.diff(x2p, t, 2) + gam * sp.diff(x2p, t) + w0p2 * x2p - ep * w0s * x1) and x2p.subs(t, 0) == 0 and zero(sp.diff(x2p, t).subs(t, 0)))
B3 = e3 / (1.06**2 - 1)
check(f"発展3 (3) 1.06² − 1 = 0.1236、2B/a ≈ 0.0016、(2) の最大の約 1/23（{e3 * Q3 / math.e / (2 * B3):.1f}）", close(1.06**2 - 1, .1236) and rd(2 * B3, .0016, 2) and rd(e3 * Q3 / math.e / (2 * B3), 23, 2) and rd(.037 / .0016, 23, 2))
td = pi / (.06 * W3)
check(f"発展3 確かめ 2つの cos が食いちがう時刻 ≈ 0.019 s、e^(−γt/2) ≈ 0.97（{math.exp(-W3 / Q3 * td / 2):.3f}）", rd(td, .019, 2) and rd(math.exp(-W3 / Q3 * td / 2), .97, 2))
gr = W3 / Q3
TQ = np.linspace(0, .1, 400001)
w1n, w1pn = math.sqrt(W3**2 - gr**2 / 4), math.sqrt((1.06 * W3) ** 2 - gr**2 / 4)
mx = np.abs(B3 * np.exp(-gr * TQ / 2) * (np.cos(w1n * TQ) - np.cos(w1pn * TQ))).max()
check(f"発展3 確かめ |x2| の最大は 2B の約 97%（{mx / (2 * B3):.3f}）で、2B をこえない", .965 < mx / (2 * B3) < .98)
x2lim = sp.limit(x2p.subs({om1: 1, gam: sp.Rational(1, 10), a: 1, ep: 1, t: 3}), w0p2, 1 + sp.Rational(1, 400))
check("発展3 確かめ ω0' → ω0 で (1) に戻る。γ → 0 で (εω0a/2) t sin ω0t", abs(float(x2lim) - float(x2.subs({om1: 1, gam: sp.Rational(1, 10), a: 1, ep: 1, t: 3}))) < 1e-9 and zero(x2.subs(gam, 0) - ep * om1 * a / 2 * t * sp.sin(om1 * t)))
check("発展3 誤り1 εQ = 0.10 は 0.037 の約 2.7 倍。誤り2 1/γ ≈ 0.36 s、0.61/γ < 0.74/γ", rd(math.e, 2.7, 2) and rd(1 / gr, .36, 2) and rd(math.exp(-.5), .61, 2) and rd(2 / math.e, .74, 2))
check("発展3 誤り3 B/a ≈ 0.0008", rd(B3, .0008, 1))

# ══ 発展4　一瞬ずつ押すブランコ ══════════════════════════════════
T1, Q4, U4 = 3.0, 30.0, 0.10
W1 = 2 * pi / T1
g4 = brentq(lambda y: math.sqrt(W1**2 + y * y / 4) / y - Q4, 1e-3, 1)  # Q = ω0/γ、ω0² = ω1² + γ²/4
W0 = Q4 * g4


def swing(tau, n=900, x0=0.0, v0=0.0):
    """位置と速度で、1回ずつ押して追う。押した直後の振れ幅を返す"""
    xk, vk = x0, v0
    e, co, si = math.exp(-g4 * tau / 2), math.cos(W1 * tau), math.sin(W1 * tau)
    A = 0
    for _ in range(n):
        vk += U4
        C1, C2 = xk, (vk + g4 / 2 * xk) / W1
        A = math.hypot(C1, C2)
        xk, vk = e * (C1 * co + C2 * si), e * ((W1 * C2 - g4 / 2 * C1) * co - (W1 * C1 + g4 / 2 * C2) * si)
    return A


A4 = lambda tau: U4 / W1 / math.sqrt(1 - 2 * math.exp(-g4 * tau / 2) * math.cos(W1 * tau) + math.exp(-g4 * tau))
check("発展4 (1) A の式は、1回ずつ押して追った値と一致（いろいろな間隔）", all(close(swing(z), A4(z), 1e-9) for z in (1.6, 2.4, 3.0, 3.05, 4.5, 6.0, 7.3, 9.0)))
check("発展4 (1) はじめの揺れ方を変えても同じ値に近づく", all(close(swing(3.1, x0=xx, v0=vv), A4(3.1), 1e-9) for xx, vv in ((1.0, 0), (-.5, 2.0), (0, -3.0))))
qq = sp.Symbol("q", real=True)
check("発展4 (1) Re[−iΩ·iq] = ω1 q（1回押すと複素振幅に iu/ω1）", zero(sp.re(sp.expand(-I * Om * I * qq)) - om1 * qq))
rho = sp.Symbol("rho", positive=True)
check("発展4 (1)(2) |1 − ρe^(−iθ)|² = 1 − 2ρcosθ + ρ² = (1 − ρ)² + 2ρ(1 − cosθ)", zero((1 - rho * sp.cos(th)) ** 2 + (rho * sp.sin(th)) ** 2 - (1 - 2 * rho * sp.cos(th) + rho**2)) and zero((1 - rho) ** 2 + 2 * rho * (1 - sp.cos(th)) - (1 - 2 * rho * sp.cos(th) + rho**2)))
tg = np.linspace(1.5, 12, 200001)
Ag = np.array([A4(z) for z in tg[::20]])
check("発展4 (2) τ ≥ T1/2 では、いちばん大きいのは τ ≈ T1", abs(tg[::20][Ag.argmax()] - 3.0) < .002)
check("発展4 (2) 問題文で τ を T1 の半分より長いとした理由：τ をごく短くすると A は T1 のときより大きくなる", A4(.03) > A4(3.0))
check("発展4 (2) τ がごく短いと、A は一定の力 u/τ で押したときのずれ (u/τ)/ω0² とほぼ同じ", close(A4(.001), U4 / .001 / W0**2, .01))
ap = lambda n: U4 / (2 * pi / 3) * Q4 / (n * pi)
check("発展4 (2) u/ω0 ≈ 0.048 m、A ≈ 0.46、0.23、0.15 m", rd(.1 * 3 / (2 * pi), .048, 2) and rd(ap(1), .46, 2) and rd(.048 * 30 / pi, .46, 2) and rd(ap(2), .23, 2) and rd(ap(3), .15, 2))
check(f"発展4 (2) e^(−0.157) = 0.85、1.5 往復ごと ≈ 0.026 m、毎回の約 1/18（{A4(4.5) / ap(1):.4f}, {A4(4.5) / A4(3):.4f}）", rd(1.5 * pi / 30, .157, 3) and rd(math.exp(-.157), .85, 2) and rd(A4(4.5), .026, 2) and rd(.048 / 1.85, .026, 2) and 17 < ap(1) / A4(4.5) < 19 and 17 < A4(3) / A4(4.5) < 19)
check("発展4 確かめ 近似なしで 0.48、0.25、0.18 m、n = 3 で約 15% のずれ", rd(A4(3), .48, 2) and rd(A4(6), .25, 2) and rd(A4(9), .18, 2) and .13 < 1 - ap(3) / A4(9) < .16)
d1 = brentq(lambda z: A4(3 + z) - A4(3) / math.sqrt(2), 0, .5)
d2 = brentq(lambda z: A4(3 - z) - A4(3) / math.sqrt(2), 0, .5)
check(f"発展4 (3) A² が半分になるずれ T1/(2Q) = 0.050 s（近似なしでは {d1:.4f}、{d2:.4f} s）、周期の 2% 足らず", close(3 / 60, .05) and rd(d1, .05, 1) and rd(d2, .05, 1) and .05 / 3 < .02)
wid = 2 * pi / (3 - d2) - 2 * pi / (3 + d1)
check(f"発展4 (3) 角振動数の幅は γ と同じ（{wid:.4f} と {g4:.4f}、2% 以内）", abs(wid / g4 - 1) < .02)
check("発展4 図1 Q = 10、τ = 1.05T1 では A² が τ = T1 の約半分", (lambda f: .45 < (f(1.05) / f(1.0)) ** 2 < .56)(lambda n: 1 / math.sqrt(1 - 2 * math.exp(-pi * n / 10) * math.cos(2 * pi * n) + math.exp(-2 * pi * n / 10))))
check("発展4 確かめ 別の道すじ mω0Au = (2π/Q)(1/2)mω0²A² → A = uQ/(πω0)", zero(sp.solve(sp.Eq(m * om0 * a * u, 2 * sp.pi / Q * m * om0**2 * a**2 / 2), a)[0] - u * Q / (sp.pi * om0)))
check("発展4 確かめ τ → ∞ で A → u/ω1", close(A4(3000.4), U4 / W1, 1e-6))
check("発展4 誤り1 ρ = e^(−γτ) なら約 0.23 m。誤り2 (u/ω1)/(1 − ρ) ≈ 0.33 m（1.5 往復）", rd(.1 / (2 * pi / 3) / (2 * pi / 30), .23, 2) and rd(U4 / W1 / (1 - math.exp(-1.5 * pi / 30)), .33, 2))
sst = U4 / W1 * sp.exp(-g4 * t / 2) * sp.sin(W1 * t)
check("発展4 もう一歩 1回押したあと (u/ω1)e^(−γs/2) sin ω1s：x(0) = 0、x'(0) = u", close(sst.subs(t, 0), 0) and close(sp.diff(sst, t).subs(t, 0), U4))

# ══ 発展5　近づけると、吸いつく ═════════════════════════════════
h5 = x * (d - x) ** 2
U5 = k * x**2 / 2 - al / (d - x)
F5 = -k * x + al / (d - x) ** 2
check("発展5 (1) −U' = −kx + α/(d − x)² = k(α/k − h)/(d − x)²", zero(-sp.diff(U5, x) - F5) and zero(sp.simplify(F5 - k * (al / k - h5) / (d - x) ** 2)))
check("発展5 (1) h' = (d − x)(d − 3x)、h(d/3) = 4d³/27", zero(sp.diff(h5, x) - (d - x) * (d - 3 * x)) and zero(h5.subs(x, d / 3) - 4 * d**3 / 27))


def nroot(A):
    z = np.linspace(1e-9, 1 - 1e-9, 400001)
    return int(np.sum(np.diff(np.sign(z * (1 - z) ** 2 - A)) != 0))


check("発展5 (1) α/(kd³) = 2/27 で平衡点2つ、6/27 で0個（数えて確かめる）", nroot(2 / 27) == 2 and nroot(6 / 27) == 0 and nroot(4 / 27 - 1e-6) == 2 and nroot(4 / 27 + 1e-6) == 0)
check("発展5 (1) d_c = (27α/(4k))^(1/3)", zero(sp.simplify(4 * (27 * al / (4 * k)) / 27 - al / k)))
xx = np.linspace(-50, .999999, 2000001)
check("発展5 (1) d < d_c なら x < d のどこでも F > 0 で、いちばん小さい値も正（A = 4.2/27、6/27）", all((-xx + A / (1 - xx) ** 2).min() > 0 for A in (4.2 / 27, 6 / 27)))
zc = run(lambda T, Y: [Y[1], -Y[0] + 4.2 / 27 / (1 - Y[0]) ** 2], [0.0, -2.0], 60, events=(lambda T, Y: .999 - Y[0]), max_step=.01)
check("発展5 (1) d が d_c より少し小さい場合、遠ざかる向きに動き出しても x = d に届く（数値）", len(zc.t_events[0]) > 0)
xe = sp.Symbol("x_e", positive=True)
U2 = sp.diff(U5, x, 2)
check("発展5 (2) U'' = k − 2α/(d − x)³、平衡点で k(d − 3x_e)/(d − x_e)", zero(U2 - k + 2 * al / (d - x) ** 3) and zero(sp.simplify(U2.subs(al, k * xe * (d - xe) ** 2).subs(x, xe) - k * (d - 3 * xe) / (d - xe))))
check("発展5 (2) r³ − 2r² + r − 2/27 = (r − 2/3)(r² − (4/3)r + 1/9)、残りの解 (2 ± √3)/3",
      zero(r**3 - 2 * r**2 + r - sp.Rational(2, 27) - (r - sp.Rational(2, 3)) * (r**2 - sp.Rational(4, 3) * r + sp.Rational(1, 9))) and set(sp.solve(r**2 - sp.Rational(4, 3) * r + sp.Rational(1, 9), r)) == {(2 - sp.sqrt(3)) / 3, (2 + sp.sqrt(3)) / 3})
r1 = (2 - math.sqrt(3)) / 3
check("発展5 (2) r ≈ 0.089（0.0893）、3r ≈ 0.268、0.732/0.911、ω ≈ 0.90ω0", rd(r1, .089, 2) and rd(r1, .0893, 3) and rd(3 * r1, .268, 3) and rd(1 - 3 * r1, .732, 3) and rd(1 - r1, .911, 3) and rd(math.sqrt((1 - 3 * r1) / (1 - r1)), .90, 2) and rd(math.sqrt(.732 / .911), .90, 2) and rd((2 - 1.732) / 3, .0893, 3))
zz = run(lambda T, Y: [Y[1], -Y[0] + 2 / 27 / (1 - Y[0]) ** 2], [r1 + 1e-4, 0], 60, events=lambda T, Y: Y[0] - r1)
ev = zz.t_events[0]
check("発展5 (2) 小さな振動を追った角振動数も 0.897ω0", close(pi / np.diff(ev).mean(), math.sqrt((1 - 3 * r1) / (1 - r1)), 1e-4))
check("発展5 (3) h'' = 6x − 4d、h''(d/3) = −2d、η = (2d/3)√(ε/3)", zero(sp.diff(h5, x, 2) - 6 * x + 4 * d) and zero(sp.diff(h5, x, 2).subs(x, d / 3) + 2 * d) and zero(d * (2 * d / 3 * sp.sqrt(ep / 3)) ** 2 - 4 * d**3 / 27 * ep))
eta = 2 * d / 3 * sp.sqrt(ep / 3)
check("発展5 (3) 3η/(2d/3) = 9η/(2d) = 3√(ε/3) = √(3ε)", zero(sp.simplify(3 * eta / (2 * d / 3) - sp.sqrt(3 * ep))) and zero(sp.simplify(9 * eta / (2 * d) - 3 * sp.sqrt(ep / 3))))
xs = lambda e: brentq(lambda z: z * (1 - z) ** 2 - 4 / 27 * (1 - e), 0, 1 / 3)
xu = lambda e: brentq(lambda z: z * (1 - z) ** 2 - 4 / 27 * (1 - e), 1 / 3, .9999)
ex = lambda e: math.sqrt((1 - 3 * xs(e)) / (1 - xs(e)))
check(f"発展5 (3) ε = 0.010：√0.030 ≈ 0.173、約 0.42（正確には {ex(.01):.3f}）、10⁻⁴：0.0173、約 0.13（正確には {ex(1e-4):.4f}）", rd(math.sqrt(.03), .173, 3) and rd(.03**.25, .42, 2) and rd(math.sqrt(3e-4), .0173, 3) and rd(3e-4**.25, .13, 2) and rd(ex(1e-4), .13, 2))
check("発展5 (3) 限りまであと1%で、ω はもう ω0 の半分より小さい", ex(.01) < .5)
check(f"発展5 確かめ ε = 0.010 で x_e ≈ 0.296d、ω ≈ 0.40ω0、ずれ約 4%（{.03**.25 / ex(.01) - 1:.3f}）。10⁻⁴ では 0.5% 未満", rd(xs(.01), .296, 3) and rd(ex(.01), .40, 2) and rd(.03**.25 / ex(.01) - 1, .04, 1) and 3e-4**.25 / ex(1e-4) - 1 < .005)
un = lambda A, z: z * z / 2 - A / (1 - z)
check("発展5 図2 谷と山は d/3 の両側にあり、ε が小さいほど近づく", all(xs(e) < 1 / 3 < xu(e) for e in (.1, .03, .001)) and xu(.03) - xs(.03) < xu(.1) - xs(.1))
check("発展5 誤り3 η が ε に比例すると、h は限りの値から ε² に比例する分しか下がらない", zero(sp.series(h5.subs(x, d / 3 - ep * d), ep, 0, 3).removeO() - 4 * d**3 / 27 + d**3 * ep**2))
dep = lambda e: un(4 / 27 * (1 - e), xu(e)) - un(4 / 27 * (1 - e), xs(e))
check("発展5 もう一歩 谷の深さ ≈ (8/9)kd²(ε/3)^(3/2)", all(abs(dep(e) / (8 / 9 * (e / 3) ** 1.5) - 1) < tol for e, tol in ((.01, .01), (1e-4, .001))))

# ══ 総合1　探査機を、そっと着陸させる ═══════════════════════════
M, G1 = 500.0, 4.0
check("総合1 (1) v_t = √(2000/5) = 20 m/s、τ1 = 20/8 = 2.5 s", close(math.sqrt(M * G1 / 5), 20) and close(20 / 8, 2.5))
vt = sp.Symbol("v_t", positive=True)
check("総合1 (1) mg − c(v_t + u)² = −2cv_t u − cu²、2cv_t/m = 2g/v_t", zero((m * g - c * (vt + u) ** 2).subs(c, m * g / vt**2) - (-2 * c * vt * u - c * u**2).subs(c, m * g / vt**2)) and zero((2 * c * vt / m).subs(c, m * g / vt**2) - 2 * g / vt))
zz = run(lambda T, Y: [G1 - 5 / M * Y[0] ** 2], [20.2], 6)
check("総合1 (1) 20.2 m/s から追うと、ずれは 2.5 s 後に 1/e（1% 以内）", abs((zz.sol(2.5)[0] - 20) / .2 / math.exp(-1) - 1) < .01)
V0, ac, ta = sp.symbols("V0 a_c tau", positive=True)
vv = V0 - ac * t + ac * ta * (1 - sp.exp(-t / ta))
check("総合1 (2) v = v_c + aτ(1 − e^(−t/τ)) は v' = −(v − v_c)/τ、v(0) = V0 の解", zero(sp.diff(vv, t) + (vv - (V0 - ac * t)) / ta) and vv.subs(t, 0) == V0)
num = {V0: 20, ac: 2, ta: sp.Rational(3, 4)}
dist = sp.integrate(vv.subs(num), (t, 0, 10))
check(f"総合1 (2) t = 10 s で 1.5 m/s、降りた距離 約 114 m（{float(dist):.2f}）", rd(vv.subs(num).subs(t, 10), 1.5, 3) and rd(dist, 114, 3) and rd(100 + 1.5 * 9.25, 114, 3))
check("総合1 (2) はじめのあとは v ≈ V0 − a(t − τ)（横のずれ τ）。エンジンの力 mg + (m/τ)(v − v_c) はいつも上向き", zero(vv + ac * ta * sp.exp(-t / ta) - (V0 - ac * (t - ta))))
check("総合1 (3) x_e = 0.25 m、ω0 = 4.0 rad/s、b = 2mω0 = 4.0×10³ kg/s", close(M * G1 / 8000, .25) and close(math.sqrt(8000 / M), 4) and close(2 * M * 4, 4000))
X4 = sp.Rational(1, 4) + (t / 2 - sp.Rational(1, 4)) * sp.exp(-4 * t)
check("総合1 (4) mx'' = mg − kx − bx'、x(0) = 0、x'(0) = 1.5 を満たす", zero(500 * sp.diff(X4, t, 2) - 2000 + 8000 * X4 + 4000 * sp.diff(X4, t)) and X4.subs(t, 0) == 0 and sp.diff(X4, t).subs(t, 0) == sp.Rational(3, 2))
check("総合1 (4) x' = (1.5 − 2.0t)e^(−4t)、0.75 s で約 0.256 m、行き過ぎ 6 mm", zero(sp.diff(X4, t) - (sp.Rational(3, 2) - 2 * t) * sp.exp(-4 * t)) and rd(X4.subs(t, .75), .256, 3) and rd(.25 + .125 * .05, .256, 3) and rd(math.exp(-3), .050, 2) and rd(float(X4.subs(t, .75)) - .25, .006, 1))
check("総合1 (5) x'' = 8(t − 1)e^(−4t)、x''(0) = −8、N(0) = 6.0×10³ N = 3mg", zero(sp.diff(X4, t, 2) - 8 * (t - 1) * sp.exp(-4 * t)) and close(M * (4 + 8), 6000) and close(6000 / (M * G1), 3))
check("総合1 (5) N = kx + bx' = m(g − x'')", zero(8000 * X4 + 4000 * sp.diff(X4, t) - 500 * (4 - sp.diff(X4, t, 2))))
check("総合1 (5) x'' の微分 8(5 − 4t)e^(−4t)、t = 1.25 s で最大 2e^(−5) ≈ 0.013", zero(sp.diff(X4, t, 3) - 8 * (5 - 4 * t) * sp.exp(-4 * t)) and rd(2 * math.exp(-5), .013, 2) and rd(2 * .0067, .013, 2) and rd(math.exp(-5), .0067, 2))
Nf = sp.lambdify(t, 500 * (4 - sp.diff(X4, t, 2)))
check("総合1 (5) N は 0〜10 s でいつも正", Nf(np.linspace(0, 10, 200001)).min() > 1900)
am5 = math.hypot(.25, .375)
check("総合1 (5) 抵抗なし：振幅 0.125√13 ≈ 0.45 m、最大の縮み 0.70 m", close(am5, .125 * math.sqrt(13)) and rd(math.sqrt(13), 3.61, 3) and rd(am5, .45, 2) and rd(.25 + am5, .70, 2))
zz = run(lambda T, Y: [Y[1], G1 - 16 * Y[0]], [0.0, 1.5], 3, events=lambda T, Y: Y[0] if T > .1 else 1.0, max_step=.01)
tl = (2 * pi - 2 * math.atan(1.5)) / 4
check("総合1 (5) x = 0 に戻る時刻（図2）と、そのときの速さ 1.5 m/s（上向き）、はね上がる高さ 0.28 m", close(zz.t_events[0][0], tl, 1e-7) and close(zz.sol(tl)[1], -1.5, 1e-7) and rd(1.5**2 / 8, .28, 2))
g6 = 2 * math.log(2) / 5
check("総合1 (6) γ/2 = 0.1386、γ ≈ 0.28（0.277）1/s、ω0 ≈ 12.6 rad/s、Q ≈ 45、25 s", rd(.693 / 5, .1386, 4) and rd(g6, .28, 2) and rd(g6, .277, 3) and rd(4 * pi, 12.6, 3) and rd(4 * pi / g6, 45, 2) and rd(12.6 / .277, 45, 2) and close(.10 / 3.2, 2**-5) and 5 * 5 == 25)
Q6 = 4 * pi / g6
ra = lambda z: 1 / math.hypot(1 - z * z, z / Q6)
check(f"総合1 (7) ω0 で約 45 倍、1.1ω0 で約 5 倍（{ra(1.1):.2f}）。(r/Q)² ≈ 0.0006、0.21² ≈ 0.044", rd(ra(1), 45, 2) and rd(ra(1.1), 5, 1) and rd(1 / .21, 5, 1) and rd((1.1 / Q6) ** 2, .0006, 1) and rd(.21**2, .044, 2))
check("総合1 (7) 2/γ ≈ 7.2 s、ω0t/2 ≈ 6", rd(2 / g6, 7.2, 2) and rd(4 * pi / 2, 6, 1) and rd(12.6 / 2, 6, 1))
xp = t * sp.sin(om0 * t) / (2 * om0)
check("総合1 (7) 使ってよい式：x = (f0/(2ω0)) t sin ω0t は x'' + ω0²x = f0 cos ω0t の解", zero(sp.diff(xp, t, 2) + om0**2 * xp - sp.cos(om0 * t)))
W6 = 4 * pi
zz = run(lambda T, Y: [Y[1], W6**2 * math.cos(pi * T * T) - g6 * Y[1] - W6**2 * Y[0]], [0, 0], 6, rtol=1e-8, atol=1e-10, max_step=.01)
sw = np.abs(zz.sol(np.linspace(0, 6, 120001))[0]).max()
check(f"総合1 確かめ 振動数を 1 s ごとに 1 Hz 上げる運動を追うと、最大は約 6.0 倍（{sw:.2f}）", rd(sw, 6.0, 2))
check("総合1 確かめ エネルギー 562.5 J（四捨五入で 563 J）と 560 J", close(.5 * 500 * 2.25, 562.5) and close(-2000 * .7 + .5 * 8000 * .49, 560))
check("総合1 誤り3 (1/2)mv² = (1/2)kx² なら 0.375 m", close(1.5 * math.sqrt(500 / 8000), .375))
Ki = sp.Symbol("K", positive=True)
wf = sp.Function("w")
check("総合1 もう一歩 w' = −w/τ − K∫w + a を微分すると w'' + w'/τ + Kw = 0（2階、残る遅れは0）", sp.dsolve(sp.Eq(wf(t).diff(t, 2) + wf(t).diff(t) * 3 + 2 * wf(t), 0), wf(t)) is not None and sp.solve(Ki * w, w) == [0])

# ══ 総合2　波で揺れるブイから、電力を取り出す ═══════════════════
K2, M2 = 1000 * 1.0 * 9.8, 4000.0
w2 = math.sqrt(K2 / M2)
check("総合2 (1) ω0 = √2.45 ≈ 1.57 rad/s（1.565）、周期 約 4.0 s", close(w2**2, 2.45) and rd(w2, 1.57, 3) and rd(w2, 1.565, 4) and rd(2 * pi / w2, 4.0, 2) and rd(math.sqrt(2.46), 1.568, 4))
check("総合2 (2) γ/2 ≈ 0.050、γ ≈ 0.10 1/s、b ≈ 4.0×10² kg/s、Q ≈ 16", rd(.693 / 13.9, .050, 2) and rd(2 * .693 / 13.9, .10, 2) and rd(M2 * 2 * math.log(2) / 13.9, 400, 2) and rd(w2 / (2 * math.log(2) / 13.9), 16, 2) and rd(1.57 / .10, 16, 2))
hh, bb, BB, rS, wq = sp.symbols("h b2 beta2 k2 omega", positive=True)
Gm = (bb + BB) / m
A2 = (rS / m) * hh / (rS / m - wq**2 - I * Gm * wq)
check("総合2 (3) A は mx'' = k(h cos ωt − x) − (b + β)x' の複素振幅（k = ρSg）", zero(sp.simplify(-m * wq**2 * A2 - rS * (hh - A2) - I * wq * (bb + BB) * A2)))
b2 = 400.0


def Pn(w_, B_, h_=.10):
    A = w2**2 * h_ / complex(w2**2 - w_**2, -(b2 + B_) / M2 * w_)
    return .5 * B_ * (w_ * abs(A)) ** 2


check("総合2 (4) ω = ω0 で βF0²/(2(b + β)²)、β = b で F0²/(8b) = 3.0×10² W", close(Pn(w2, 150), 150 * 980**2 / (2 * 550**2), 1e-9) and rd(980**2 / 3200, 300, 2) and close(Pn(w2, 400), 980**2 / 3200, 1e-9))
check("総合2 (4) β/(b + β)² の微分は (b − β)/(b + β)³", zero(sp.diff(BB / (bb + BB) ** 2, BB) - (bb - BB) / (bb + BB) ** 3))
check("総合2 (4) 振れ幅 980/(800×1.565) ≈ 0.78 m、h の約 8 倍", rd(980 / (800 * w2), .78, 2) and rd(980 / (800 * w2) / .1, 8, 1))
for w_, B_ in ((w2, 400.0), (1.3, 700.0)):
    Tp = 2 * pi / w_
    zz = run(lambda T, Y: [Y[1], (K2 * (.1 * math.cos(w_ * T) - Y[0]) - (b2 + B_) * Y[1]) / M2, 980 * math.cos(w_ * T) * Y[1], B_ * Y[1] ** 2], [0, 0, 0, 0], 60 * Tp, rtol=1e-9, atol=1e-11)
    e1, e2 = zz.sol(60 * Tp), zz.sol(50 * Tp)
    check(f"総合2 (4)(5) ω = {w_:.3f}、β = {B_:.0f}：運動を追った P は式と一致し、波の仕事の β/(b + β) = {B_ / (b2 + B_):.3f}", close((e1[3] - e2[3]) / (10 * Tp), Pn(w_, B_), 1e-4) and close((e1[3] - e2[3]) / (e1[2] - e2[2]), B_ / (b2 + B_), 1e-4))
    if w_ == w2:
        s0 = zz.sol(59 * Tp)
        check("総合2 (6) 水面がいちばん高い瞬間、x ≈ 0 で、速度は上向きの最大", abs(s0[0]) < .003 and close(s0[1], 980 / 800, 1e-3))
Gb = 800 / M2
wm, wpp = math.sqrt(w2**2 + Gb**2 / 4) - Gb / 2, math.sqrt(w2**2 + Gb**2 / 4) + Gb / 2
check("総合2 (7) β = b：Γ = 0.20、1.468 と 1.668 rad/s、周期 約 4.3 s と 3.8 s で P は最大の半分", close(Gb, .20) and rd(wm, 1.468, 4) and rd(wpp, 1.668, 4) and rd(2 * pi / wm, 4.3, 2) and rd(2 * pi / wpp, 3.8, 2) and close(Pn(wm, 400) / Pn(w2, 400), .5, 1e-9) and close(Pn(wpp, 400) / Pn(w2, 400), .5, 1e-9))
check("総合2 (7) β = 3b：最大 3/4 倍（約 225 W）、幅2倍。高さ×幅 = (F0²/2m)·β/(b + β)", close(Pn(w2, 1200) / Pn(w2, 400), .75, 1e-9) and rd(Pn(w2, 1200), 225, 3) and close(1600 / 800, 2) and close(Pn(w2, 1200) * 1600 / M2, 980**2 / (2 * M2) * .75, 1e-9))
G3 = 1600 / M2
check("総合2 図3 の矢印の両端（3.766・4.279 s、3.534・4.560 s）", abs(2 * pi / wpp - 3.766) < .001 and abs(2 * pi / wm - 4.279) < .001 and abs(2 * pi / (math.sqrt(2.45 + G3**2 / 4) + G3 / 2) - 3.534) < .001 and abs(2 * pi / (math.sqrt(2.45 + G3**2 / 4) - G3 / 2) - 4.560) < .001)
sp_avg = lambda B_: quad(lambda T: Pn(2 * pi / T, B_), 3.0, 5.5)[0] / 2.5
check(f"総合2 (7) 周期 3.0〜5.5 s にならしても β = 3b のほうが多い（{sp_avg(400):.0f} W と {sp_avg(1200):.0f} W）", sp_avg(1200) > sp_avg(400))
F8 = K2 * .30
B8 = F8 / 1.565 - 400
check("総合2 (8) β = b で 2.3 m。1.0 m に抑えるには b + β ≈ 1.88×10³、β ≈ 1.5×10³（1.48×10³）kg/s、P ≈ 1.8×10³ W", close(F8, 2940) and rd(F8 / (800 * w2), 2.3, 2) and rd(F8 / w2, 1.88e3, 3) and rd(B8, 1.5e3, 2) and rd(B8, 1.48e3, 3) and rd(.5 * B8 * 2.45, 1.8e3, 2) and close(Pn(w2, F8 / w2 - 400, .3), .5 * (F8 / w2 - 400) * 2.45, 1e-9))
check("総合2 (8) 水面とのずれの振幅 √(1.0² + 0.30²) ≈ 1.04 m < 1.5 m。β = b では 1.5 m をこえる。h = 0.10 m では収まる", rd(math.hypot(1, .3), 1.04, 3) and math.hypot(2.35, .3) > 1.5 and math.hypot(.78, .1) < 1.5)
check("総合2 確かめ 波の力の仕事率 (1/2)·980·(980/800) ≈ 600 W は 300 W の2倍", rd(.5 * 980 * 980 / 800, 600, 2) and close(.5 * 980 * 980 / 800, 2 * 980**2 / 3200))
check("総合2 誤り1 深さ 2.5 m なら周期 約 3.2 s、質量 2500 kg。誤り3 9 × 300 = 2700 W", rd(2 * pi * math.sqrt(2.5 / 9.8), 3.2, 2) and 9 * 300 == 2700)
Jw = lambda h_: 1000 * 9.8**2 * (2 * h_) ** 2 * 4.0 / (32 * pi)  # 深い水の波が、幅 1 m あたりに運ぶ仕事率
cap = lambda h_: Jw(h_) * 9.8 * 4.0**2 / (4 * pi**2)
check("総合2 数値の選び方 取り出す仕事率は、点とみなしたブイが波から受け取れる上限より小さい（h = 0.10、0.30 m）", 300 < cap(.10) and 1810 < cap(.30))

print("すべて OK" if ok_all else "NG あり")
sys.exit(0 if ok_all else 1)
