#!/usr/bin/env python3
"""問題集 第31巻「電磁気学の共変形式」発展1〜5・総合1 の検算（丙）。
問題文の答え・解説の要になる途中の結果・確かめ・よくある誤り・もう一歩・図とヒントの中の数値を、解説の式をなぞらずに確かめる。
運動は微分方程式の数値解、場の合計は数値積分、方程式は差分と SymPy で確かめる。
「≈」の値は、丸める前の値を四捨五入して比べる（関数 rd）。
使い方: python3 -B ja/problems/p31/checks/check_p31_hatten.py   （各行が OK なら合格）"""
import math
import sys
import warnings
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq

warnings.filterwarnings("ignore")
pi = math.pi
C = 3.0e8
KE = 9.0e9
MU0 = 4e-7 * pi
EPS0 = 1 / (4 * pi * KE)
QE = 1.6e-19
ng = 0


def check(name, cond):
    global ng
    good = bool(cond)
    ng += not good
    print(("OK  " if good else "NG  ") + name)


def rd(x, s):
    """x を、文字列 s と同じ桁まで四捨五入すると s になるか（例 rd(5.053, "5.1")、rd(2.12e-9, "2.1e-9")）。"""
    t = Decimal(s)
    return Decimal(repr(float(x))).quantize(Decimal(1).scaleb(t.as_tuple().exponent), rounding=ROUND_HALF_UP) == t


def close(a, b, rel=1e-6, abs_=0.0):
    return bool(np.all(np.abs(np.asarray(a, float) - np.asarray(b, float)) <= np.maximum(abs_, rel * np.abs(np.asarray(b, float)))))


def zero(x):
    return sp.simplify(sp.expand(x)) == 0


def gam(b):
    return 1 / math.sqrt(1 - b * b)


eta = np.diag([-1.0, 1, 1, 1])
rng = np.random.default_rng(31)


def boost(n, b):
    """向き n（単位ベクトル）に速さ b で動く系への変換"""
    g = gam(b)
    n = np.asarray(n, float)
    L = np.eye(4)
    L[0, 0] = g
    L[0, 1:] = L[1:, 0] = -g * b * n
    L[1:, 1:] += (g - 1) * np.outer(n, n)
    return L


def Fup(E, B):
    """F^{μν}（E は E/c）"""
    (a, b, c), (x, y, z) = E, B
    return np.array([[0, a, b, c], [-a, 0, z, -y], [-b, -z, 0, x], [-c, y, -x, 0]], float)


def EB(F):
    return np.array([F[0, 1], F[0, 2], F[0, 3]]), np.array([F[2, 3], F[3, 1], F[1, 2]])


# ══ 発展1　1つの行列が、3種類の運動を生む（c = 1、q/m = 1） ════════════════
ok = ok2 = ok3 = True
for _ in range(30):
    E, B = rng.normal(size=3), rng.normal(size=3)
    n = rng.normal(size=3)
    L = boost(n / np.linalg.norm(n), rng.uniform(0, .95))
    M, F2 = Fup(E, B) @ eta, L @ Fup(E, B) @ L.T
    ok &= close(F2 @ eta, L @ M @ np.linalg.inv(L), 1e-8, 1e-8) and close(L.T @ eta @ L, eta, 1e-9, 1e-9)
    ok2 &= close(np.poly(F2 @ eta), np.poly(M), 1e-6, 1e-6)
    ok3 &= close(np.poly(M), [1, 0, B @ B - E @ E, 0, -(E @ B) ** 2], 1e-8, 1e-8)
check("発展1 (1) Λ^TηΛ = η、M′ = ΛMΛ^{-1}（向きも速さも乱数で）", ok)
check("発展1 (1) 固有値の方程式は、どの系で作っても同じ", ok2)
check("発展1 (1) λ⁴ + (B²−E²/c²)λ² − (E·B)²/c² = 0（乱数の E、B で行列式を直接）", ok3)
E, B = rng.normal(size=3), rng.normal(size=3)  # 平行に見える系があること（問題文で与えた事実）
S, u = np.cross(E, B), (E @ E + B @ B) / 2
b = brentq(lambda q: 2 * q / (1 + q * q) - np.linalg.norm(S) / u, 0, 1)
E1, B1 = EB(boost(S / np.linalg.norm(S), b) @ Fup(E, B) @ boost(S / np.linalg.norm(S), b).T)
check("発展1 (1) 与えた事実：E·B≠0 なら、E×B の向きに動く系で E′ と B′ が平行", np.linalg.norm(np.cross(E1, B1)) < 1e-9)
e_, B_, lam = sp.symbols("epsilon B lambda", positive=True)
Ms = sp.Matrix([[0, 0, e_, 0], [0, 0, B_, 0], [e_, -B_, 0, 0], [0, 0, 0, 0]])
check("発展1 (1) 書いた M の表が F^{μρ}η_{ρν} と一致", close(np.array(Ms.subs({e_: .7, B_: 1.3}), float), Fup([0, .7, 0], [0, 0, 1.3]) @ eta, 1e-12, 1e-12)
      and close(Fup([.7, 0, 0], [1.3, 0, 0]) @ eta, [[0, .7, 0, 0], [.7, 0, 0, 0], [0, 0, 0, 1.3], [0, 0, -1.3, 0]], 1e-12, 1e-12))
check("発展1 (1) 垂直な場の行列式 λ²(λ²+B²−E²/c²)", zero((Ms - lam * sp.eye(4)).det() - lam**2 * (lam**2 + B_**2 - e_**2)))
check("発展1 (2) M² の表と M³ = (ε²−B²)M", sp.simplify(Ms**2 - sp.Matrix([[e_**2, -e_ * B_, 0, 0], [e_ * B_, -B_**2, 0, 0], [0, 0, e_**2 - B_**2, 0], [0, 0, 0, 0]])) == sp.zeros(4) and sp.simplify(Ms**3 - (e_**2 - B_**2) * Ms) == sp.zeros(4))


def run(e, b, T):
    M = Fup([0, e, 0], [0, 0, b]) @ eta
    return solve_ivp(lambda s, Y: np.concatenate([Y[4:], M @ Y[4:]]), (0, T), [0, 0, 0, 0, 1, 0, 0, 0], rtol=1e-11, atol=1e-13, dense_output=True).sol


for e, b in ((.6, 1.0), (.3, .5)):
    D = math.sqrt(b * b - e * e)
    Y = run(e, b, 12)
    s = np.linspace(.1, 12, 40)
    w = s - np.sin(D * s) / D
    check(f"発展1 (2) E<cB の t、x、y の式（E/c={e}、B={b}、数値解と）", close(Y(s)[:3], [s + e * e / D**2 * w, e * b / D**2 * w, e / D**2 * (1 - np.cos(D * s))], 1e-6, 1e-7))
Y = run(1, 1, 5)
s = np.linspace(.1, 5, 30)
check("発展1 (2) E=cB の ct、x、y の式と、y³ = (9/2)x²", close(Y(s)[:3], [s + s**3 / 6, s**3 / 6, s**2 / 2], 1e-6) and close(Y(s)[2] ** 3, 4.5 * Y(s)[1] ** 2, 1e-6))
for e, b in ((5 / 3, 1.0), (1.0, .6)):
    D = math.sqrt(e * e - b * b)
    Y = run(e, b, 12)
    s = np.linspace(.1, 5, 30)
    w = np.sinh(D * s) / D - s
    check(f"発展1 (2) E>cB の t、x、y の式（E/c={e:.2f}、B={b}）", close(Y(s)[:3], [s + e * e / D**2 * w, e * b / D**2 * w, e / D**2 * (np.cosh(D * s) - 1)], 1e-6))
    Z = Y(12)
    check(f"発展1 (2) 進む向きの傾き → D/B = {D / b:.3f}、エネルギー/t → q c√(E²−c²B²)", close(Z[6] / Z[5], D / b, 1e-3) and close(Z[4] / Z[0], D, 1e-3))
check("発展1 図1 E=(5/3)cB の傾きは 4/3", close(math.sqrt(25 / 9 - 1), 4 / 3))
check("発展1 図1 緑の曲線は w=3.55 で (7.5, 6.3)、橙は w=2.08 で (3.7, 6.6)：図の枠の中", rd(3.55**3 / 6, "7.5") and rd(3.55**2 / 2, "6.3") and rd(.9375 * (.75 * math.sinh(4 * 2.08 / 3) - 2.08), "3.7") and rd(.9375 * (math.cosh(4 * 2.08 / 3) - 1), "6.6"))
E1, B1 = EB(boost([1, 0, 0], .6) @ Fup([0, .6, 0], [0, 0, 1]) @ boost([1, 0, 0], .6).T)
E2, B2 = EB(boost([1, 0, 0], .6) @ Fup([0, 1, 0], [0, 0, .6]) @ boost([1, 0, 0], .6).T)
check("発展1 (2) E<cB は速さ E/B の系で電場が0、E>cB は速さ c²B/E の系で磁場が0", close(E1, 0, 0, 1e-12) and close(B1[2], .8) and close(B2, 0, 0, 1e-12) and close(E2[1], .8))
e = .6
D = .8
Tp = 2 * pi / D
Y = run(e, 1, Tp)
check("発展1 (3) γ0 = 1.25、D = B/γ0、固有時の周期は 1.25 倍", close(gam(.6), 1.25) and close(1 / 1.25, D) and close(Tp / (2 * pi), 1.25))
check("発展1 (3) 実験室の周期は 2πm/(qB) の 1.95 倍 = γ0³、そこで止まる", rd(Y(Tp)[0] / (2 * pi), "1.95") and close(Y(Tp)[0] / (2 * pi), 1.25**3, 1e-7) and close(Y(Tp)[4:], [1, 0, 0, 0], 0, 1e-7))
check("発展1 (3) 平均の速さ 0.60c", close(Y(Tp)[1] / Y(Tp)[0], .6, 1e-7))
ss = np.linspace(0, Tp, 4001)
Z = Y(ss)
vv = np.hypot(Z[5], Z[6]) / Z[4]
i = int(np.argmax(vv))
check("発展1 (3) y の最大 1.9 倍（1.875）、いちばん速いのもそこで、15c/17 = 0.88c", rd(Z[2].max(), "1.9") and close(Z[2].max(), 1.875, 1e-6) and i == int(np.argmax(Z[2])) and close(vv[i], 15 / 17, 1e-6) and rd(vv[i], "0.88"))
check("発展1 (3) 遅いときの式に入れた値：y 1.2 倍、速さ 1.2c（c をこえる）", close(2 * .6, 1.2))
Y1 = run(.01, 1, 2 * pi * gam(.01))
Zs = Y1(np.linspace(0, 2 * pi * gam(.01), 4001))
check("発展1 (3) E≪cB では、周期 1 倍、y の最大 2mE/(qB²)、最大の速さ 2E/B に近づく", close(Zs[0, -1] / (2 * pi), 1, 1e-3) and close(Zs[2].max(), .02, 1e-3) and close((np.hypot(Zs[5], Zs[6]) / Zs[4]).max(), .02, 1e-3))
Y = run(1, 1e-9, 3)
check("発展1 確かめ B→0 で双曲線運動 y = (mc²/qE)(cosh−1)、ct = (mc²/qE) sinh", close(Y(3)[:3], [math.sinh(3), 0, math.cosh(3) - 1], 1e-6, 1e-6))
s = sp.symbols("s", positive=True)
Ds = sp.symbols("D", positive=True)
check("発展1 確かめ D→0 で τ − sin(Ωτ)/Ω → Ω²τ³/6", sp.limit((s - sp.sin(Ds * s) / Ds) / Ds**2, Ds, 0) == s**3 / 6)
check("発展1 確かめ U⁰/c = 2.125、U¹/c = 1.875、2乗の差 4.516 − 3.516 = 1", close(Z[4][i], 2.125) and close(Z[5][i], 1.875) and rd(2.125**2, "4.516") and rd(1.875**2, "3.516"))
check("発展1 誤り1 E=(5/3)cB の E/B は 1.67c", rd(5 / 3, "1.67"))
check("発展1 誤り2 固有時で割ると 0.94c（E=0.80cB では 2.2c）", rd(1.25**2 * .6, "0.94") and rd(gam(.8) ** 2 * .8, "2.2"))
check("発展1 誤り3 F をそのまま使うと、電場だけで λ² = −E²/c²", close(np.sort(np.linalg.eigvals(Fup([.7, 0, 0], [0, 0, 0])).imag), [-.7, 0, 0, .7], 1e-9, 1e-9))

# ══ 発展2　もし電磁場に、床のばねの項があったら ═══════════════════════════
t, x, y, z = co = sp.symbols("t x y z", real=True)  # t は ct
kp = sp.symbols("kappa", positive=True)
fs = [sp.Function(f"a{i}")(*co) for i in range(4)]  # A^μ
js = [sp.Function(f"j{i}")(*co) for i in range(4)]  # μ0 J^μ
sg = [-1, 1, 1, 1]
Alow = [sg[m] * fs[m] for m in range(4)]
Fl = [[sp.diff(Alow[n], co[m]) - sp.diff(Alow[m], co[n]) for n in range(4)] for m in range(4)]
Fu = [[sg[m] * sg[n] * Fl[m][n] for n in range(4)] for m in range(4)]
Lag = -sp.Rational(1, 4) * sum(Fl[m][n] * Fu[m][n] for m in range(4) for n in range(4)) - kp**2 / 2 * sum(Alow[m] * fs[m] for m in range(4)) + sum(js[m] * Alow[m] for m in range(4))
okm = True
eqs = []
for m in range(4):
    EL = sum(sp.diff(sp.diff(Lag, sp.diff(fs[m], q)), q) for q in co) - sp.diff(Lag, fs[m])
    eq = sum(sp.diff(Fu[m][n], co[n]) for n in range(4)) + kp**2 * fs[m] - js[m]
    eqs.append(eq)
    okm &= sp.expand(EL.doit() - sg[m] * eq) == 0
check("発展2 (1) 場の方程式 ∂_νF^{μν} + κ²A^μ = μ0J^μ（4成分とも、作用から SymPy で）", okm)
divA = sum(sp.diff(fs[m], co[m]) for m in range(4))
divJ = sum(sp.diff(js[m], co[m]) for m in range(4))
check("発展2 (1) 発散をとると κ²∂_μA^μ − μ0∂_μJ^μ だけが残る", sp.expand(sum(sp.diff(eqs[m], co[m]) for m in range(4)) - kp**2 * divA + divJ) == 0)
box = lambda f: -sp.diff(f, t, 2) + sum(sp.diff(f, q, 2) for q in (x, y, z))
check("発展2 (1) ∂_μA^μ = 0 なら □A^μ − κ²A^μ = −μ0J^μ", all(sp.expand(eqs[m] - (sg[m] * sp.diff(divA, co[m]) - box(fs[m]) + kp**2 * fs[m] - js[m])) == 0 for m in range(4)))
chi = sp.Function("chi")(*co)
sub = [eqs[m].subs({fs[k]: fs[k] + sg[k] * sp.diff(chi, co[k]) for k in range(4)}).doit() for m in range(4)]
check("発展2 (1) A^μ → A^μ + ∂^μχ で、方程式は κ²∂^μχ だけ変わる", all(sp.expand(sub[m] - eqs[m] - kp**2 * sg[m] * sp.diff(chi, co[m])) == 0 for m in range(4)))
r, q = sp.symbols("r q", positive=True)
ph = q * sp.exp(-kp * r) / (4 * pi * r)  # ε0 = 1
ph = q * sp.exp(-kp * r) / (4 * sp.pi * r)
check("発展2 (2) φ は (rφ)″ = κ²(rφ)、球座標のラプラシアンでも ∇²φ = κ²φ", zero(sp.diff(r * ph, r, 2) - kp**2 * r * ph) and zero(sp.diff(r**2 * sp.diff(ph, r), r) / r**2 - kp**2 * ph))
fl = 4 * sp.pi * r**2 * (-sp.diff(ph, r))
check("発展2 (2) 流束 (q/ε0)(1+κr)e^{−κr}、r→0 で q/ε0", zero(fl - q * (1 + kp * r) * sp.exp(-kp * r)) and sp.limit(fl, r, 0) == q)
check("発展2 (2) 真空の電荷密度 −ε0κ²φ の合計は −q、半径 r までの分は流束の足りない分と同じ", zero(sp.integrate(-kp**2 * ph * 4 * sp.pi * r**2, (r, 0, sp.oo)) + q) and zero(sp.integrate(-kp**2 * ph * 4 * sp.pi * r**2, (r, 0, r)) + q - fl))


# 小さな輪の磁場を直接積分して確かめる（μ0 I/4π = 1、輪の半径 ρ、磁気モーメント πρ² ẑ）
def Aloop(p, k, rho=1e-3, n=400):
    w = (np.arange(n) + .5) * 2 * pi / n
    pts = np.c_[rho * np.cos(w), rho * np.sin(w), 0 * w]
    dl = np.c_[-rho * np.sin(w), rho * np.cos(w), 0 * w] * 2 * pi / n
    d = np.linalg.norm(p - pts, axis=1)
    return (np.exp(-k * d) / d) @ dl / (pi * rho**2)


def Bloop(p, k, h=1e-3):
    J = np.array([(Aloop(p + h * v, k) - Aloop(p - h * v, k)) / (2 * h) for v in np.eye(3)])  # J[i][j] = ∂_i A_j
    return np.array([J[1, 2] - J[2, 1], J[2, 0] - J[0, 2], J[0, 1] - J[1, 0]])


okA = okB = okC = True
mz = np.array([0, 0, 1.0])
for _ in range(12):
    p = rng.normal(size=3)
    p *= rng.uniform(.7, 1.6) / np.linalg.norm(p)
    k = rng.uniform(.3, 2)
    R = np.linalg.norm(p)
    n = p / R
    okA &= close(Aloop(p, k), (1 + k * R) * np.exp(-k * R) / R**3 * np.cross(mz, p), 1e-4, 1e-5)
    f0 = np.exp(-k * R) / R**3
    form = f0 * ((1 + k * R + k * k * R * R / 3) * (3 * n[2] * n - mz) - 2 / 3 * k * k * R * R * mz)
    one = f0 * ((3 + 3 * k * R + k * k * R * R) * n[2] * n - (1 + k * R + k * k * R * R) * mz)
    okB &= close(Bloop(p, k), form, 1e-4, 1e-4)
    okC &= close(one, form, 1e-10, 1e-12)
check("発展2 (3) 輪を直接積分した A が (μ0/4π)∇f×m と一致", okA)
check("発展2 (3) 輪を直接積分した B が「双極子の形 + 一様な部分」と一致（12点、κ も乱数）", okB)
check("発展2 (3) 分ける前と後の式が同じ", okC)
kf = sp.exp(-kp * r) / r
hh = sp.diff(kf, r) / r
check("発展2 (3) h と r dh/dr の式", zero(hh + (1 + kp * r) * sp.exp(-kp * r) / r**3) and zero(r * sp.diff(hh, r) - (3 + 3 * kp * r + kp**2 * r**2) * sp.exp(-kp * r) / r**3))
xk = math.sqrt(1.5 * 1.5e-3)
check("発展2 (3) κR < 0.047、1/κ > 21R = 1.3×10⁸ m、1.0 m なら 21 m", rd(xk, "0.047") and rd(1 / xk, "21") and rd(6.4e6 / xk, "1.3e8") and math.floor(1 / xk) == 21)
xe = brentq(lambda v: 2 / 3 * v * v / (1 + v + v * v / 3) - 1.5e-3, 1e-4, 1)
check("発展2 (3) 分母の κR の補正を入れても 1.3×10⁸ m、21倍のまま（ずれ 3% 以内）", rd(6.4e6 / xe, "1.3e8") and rd(1 / xe, "21") and close(xe, xk, .03))
check("発展2 確かめ 流束は (q/ε0)(1 − κ²r²/2) から始まる", zero(sp.series(fl / q, r, 0, 3).removeO() - 1 + kp**2 * r**2 / 2))
check("発展2 確かめ 軸の上：2(1+κr+κ²r²/3) − (2/3)κ²r² = 2(1+κr)", zero(2 * (1 + r + r**2 / 3) - sp.Rational(2, 3) * r**2 - 2 * (1 + r)) and close(Bloop(np.array([0, 0, 1.2]), .9)[2], 2 * (1 + 1.08) * math.exp(-1.08) / 1.2**3, 1e-4))
phb = sp.cos(kp * r) / r
check("発展2 誤り1 符号が逆なら cos(κr)/r で、流束は cos κr + κr sin κr と大きくゆれる", zero(sp.diff(r * phb, r, 2) + kp**2 * r * phb) and zero(-r**2 * sp.diff(phb, r) - sp.cos(kp * r) - kp * r * sp.sin(kp * r)))
check("発展2 誤り2 κr=1 で 0.37 倍（正しくは 0.74 倍）、遠くではどちらも0", rd(math.exp(-1), "0.37") and rd(2 * math.exp(-1), "0.74"))
check("発展2 誤り3 κR < 1.5×10⁻³ なら 1/κ > 670R", rd(1 / 1.5e-3 / 10, "67"))

# ══ 発展3　速い粒子は、通り道にどれだけエネルギーを残すか ═══════════════════
RE, W0, NE, MC2 = 2.8e-15, 1.1e17, 3.3e29, .51


def kick(b, g_only=False):
    """b = 1、c = m = 1、e²/(4πε0) = r_e = 1e-6 で、電子の運動を直接解く（電場と磁場の両方）"""
    g, k = gam(b), 1e-6

    def f(tt, Y):
        X = np.array([Y[0] - b * tt, 1 + Y[1]])
        R3 = (g * g * X[0] ** 2 + X[1] ** 2) ** 1.5
        Ex, Ey = g * X[0] / R3, g * X[1] / R3
        Bz = b * Ey
        return [Y[2], Y[3], -k * (Ex + Y[3] * Bz), -k * (Ey - Y[2] * Bz)]

    s = solve_ivp(f, (-3e3, 3e3), [0, 0, 0, 0], rtol=1e-10, atol=1e-16, max_step=5.0)
    return s.y[2:, -1] / k


for b in (.1, .6, .96):
    v = kick(b)
    check(f"発展3 (1) 電子の運動を直接解くと、もらう速さは 2r_e c/(βb)（γ によらない、β={b}）。平行な向きは0に近い", close(abs(v[1]), 2 / b, 2e-3) and abs(v[0]) < 1e-2 * abs(v[1]))
b = .96
val = quad(lambda u: gam(b) / (1 + gam(b) ** 2 * b * b * u * u) ** 1.5, -np.inf, np.inf)[0]
check("発展3 (1) パルスの面積は 2/(bV)", close(val, 2 / b, 1e-7))
check("発展3 図1 γ=1 と γ=2.5 のパルスの面積が同じ（どちらも2）", all(close(quad(lambda u: g / (1 + g * g * u * u) ** 1.5, -np.inf, np.inf)[0], 2, 1e-8) for g in (1, 2.5)))
bmax = lambda b: gam(b) * b * C / W0
bmin = lambda b: RE / (gam(b) * b * b)
C0 = 4 * pi * NE * RE**2 * MC2 / 100
arg = lambda b: gam(b) ** 2 * b**3 * C / (RE * W0)
dE = lambda b: C0 / b**2 * math.log(arg(b))
Eb = lambda b, d: 2 * RE**2 * MC2 / (b * d) ** 2
check("発展3 (2) 殻の足し算を数値積分しても 4πN r_e² mc² ln(b_max/b_min)/β²", all(close(quad(lambda w: Eb(b, math.exp(w)) * NE * 2 * pi * math.exp(2 * w), math.log(bmin(b)), math.log(bmax(b)))[0] / 100, dE(b), 1e-8) for b in (.1, .96)))
check("発展3 (2) b_min で (1) の答えが 2γ²β²mc² に等しい、比は γ²β³c/(r_e ω0)", all(close(Eb(b, bmin(b)), 2 * gam(b) ** 2 * b * b * MC2) and close(bmax(b) / bmin(b), arg(b)) for b in (.1, .5, .96)))
b0 = .6  # 重い粒子の系で、電子が向きを変えてはね返る
Lb = boost([1, 0, 0], b0)
pe = np.linalg.inv(Lb) @ np.diag([1, -1, 1, 1]) @ Lb @ np.array([1.0, 0, 0, 0])
check("発展3 (2) 与えた上限 2γ²β²mc²（重い粒子の系ではね返る電子）", close(pe[0] - 1, 2 * gam(b0) ** 2 * b0**2))


def osc(ratio):
    """幅 T（電場 1/(1+(t/T)²)^{3/2}）のパルスを、ω0=1 のばねの電子が受けたとき残るエネルギー ÷ 自由な電子の分"""
    T = ratio
    I = quad(lambda s: math.cos(s) / (1 + (s / T) ** 2) ** 1.5, 0, 60 * T + 40, limit=2000)[0] * 2
    return (I / (2 * T)) ** 2


check("発展3 (2) ばねの電子：パルスが 1/ω0 の 0.1 倍の長さなら自由な電子の9割以上、5倍なら 1% 以下しか残らない", osc(.1) > .9 and osc(5) < .01)
check("発展3 (2) 内側の電子の分は多くても対数に 1/2 を足すだけ", all(close(NE * pi * bmin(b) ** 2 * 2 * gam(b) ** 2 * b * b * MC2 / 100, C0 / b**2 / 2) for b in (.1, .96)))
check("発展3 (2) 端が2倍ずれると対数は 0.7 変わる：β=0.10 の 6.9 でも1割くらい", rd(math.log(2), "0.7") and rd(math.log(2) / math.log(arg(.1)), "0.10"))
check("発展3 (2) p = mc になるのは b = 2r_e/β = 2γβ b_min（β=0.96 で約7倍、β=0.10 では b_min より内側）", all(close(2 * RE / b / bmin(b), 2 * gam(b) * b) for b in (.1, .96)) and rd(2 * gam(.96) * .96, "7") and 2 * gam(.1) * .1 < 1)
less = lambda b: quad(lambda w: (Eb(b, math.exp(w)) - MC2 * (math.sqrt(1 + 2 * Eb(b, math.exp(w)) / MC2) - 1)) * NE * 2 * pi * math.exp(2 * w), math.log(bmin(b)), math.log(bmax(b)), limit=200)[0] / 100 / (C0 / b**2)
check("発展3 (2) 相対論の運動エネルギーで足し直すと、β=0.96 では対数が約1減る（答えは1割より小さい変化）、β=0.10 では 0.01 も減らない", rd(less(.96), "1.0") and less(.96) / math.log(arg(.96)) < .1 and less(.1) < .01)
check("発展3 (3) 係数 17 MeV/m = 0.17 MeV/cm、c/(r_eω0) = 9.7×10⁵", rd(C0 * 100, "17") and rd(C0, "0.17") and rd(C / (RE * W0), "9.7e5"))
check("発展3 (3) β=0.96：γ²=12.8、γ²β³=11.3、対数の中 1.1×10⁷、対数 16、2.9 MeV/cm", rd(gam(.96) ** 2, "12.8") and rd(gam(.96) ** 2 * .96**3, "11.3") and rd(arg(.96), "1.1e7") and rd(math.log(arg(.96)), "16") and rd(dE(.96), "2.9"))
check("発展3 (3) 手の計算：7×2.3+0.1=16.2、0.17/0.92×16 = 2.96 → 約3", rd(7 * 2.3 + .1, "16.2") and rd(.17 / .92 * 16, "3") and rd(.96**2, "0.92"))
check("発展3 (3) β=0.10：γ²=1.01、γ²β³=1.0×10⁻³、対数の中 9.8×10²、対数 6.9、1.1×10² MeV/cm、約40倍", rd(gam(.1) ** 2, "1.01") and rd(gam(.1) ** 2 * 1e-3, "1.0e-3") and rd(arg(.1), "9.8e2") and rd(math.log(arg(.1)), "6.9") and rd(dE(.1), "1.1e2") and rd(dE(.1) / dE(.96), "39") and rd(.17 / .01 * 6.9, "1.2e2"))
check("発展3 (3) γ が10倍で対数は 2 ln 10 = 4.6 増える（β≈1）", rd(2 * math.log(10), "4.6") and close(math.log(arg(math.sqrt(1 - 1e-8))) - math.log(arg(math.sqrt(1 - 1e-6))), 2 * math.log(10), 1e-4))
gr = np.linspace(.05, .9999, 4000)
vals = np.array([dE(v) for v in gr])
check("発展3 (3) 遅いほうから減り、β≈0.95 あたりで最小になり、そのあと増える", .9 < gr[vals.argmin()] < .98 and vals[-1] > vals.min() and vals[0] > vals.min())
check("発展3 確かめ β=0.96 の b_max=9.4×10⁻⁹ m、b_min=8.5×10⁻¹⁶ m、7けた", rd(bmax(.96), "9.4e-9") and rd(bmin(.96), "8.5e-16") and rd(math.log10(arg(.96)), "7"))
check("発展3 確かめ 陽子 938 MeV：2.4×10³ MeV、1 cm で約0.1%、β=0.10 では 4.7 MeV", rd((gam(.96) - 1) * 938, "2.4e3") and rd(dE(.96) / ((gam(.96) - 1) * 938) * 100, "0.1") and rd((gam(.1) - 1) * 938, "4.7"))
check("発展3 確かめ β≪1：c² r_e = e²/(4πε0 m) なので c が消える", zero(sp.Symbol("k") / (sp.Symbol("m") * sp.Symbol("c") ** 2) * sp.Symbol("c") ** 2 - sp.Symbol("k") / sp.Symbol("m")))
check("発展3 誤り1 γ² をかけると 37 MeV/cm、約13倍", rd(dE(.96) * gam(.96) ** 2, "37") and rd(gam(.96) ** 2, "13"))
d = NE ** (-1 / 3)
check("発展3 誤り2 N^{-1/3}=1.4×10⁻¹⁰ m：対数 12、2.2 MeV/cm、力の続く時間 1.4×10⁻¹⁹ s、1/ω0=9.1×10⁻¹⁸ s", rd(d, "1.4e-10") and rd(math.log(d / bmin(.96)), "12") and rd(C0 / .96**2 * math.log(d / bmin(.96)), "2.2") and rd(d / (gam(.96) * .96 * C), "1.4e-19") and rd(1 / W0, "9.1e-18"))
check("発展3 誤り3 ∫db/b² は近くの端だけで決まる", close(quad(lambda v: 1 / v**2, 1, 1e4)[0], 1, 2e-4))

# ══ 発展4　走る帯電球の場は、粒子のようにふるまうか ═════════════════════════
def total(b, kind):
    """S の1つの時刻で、走る球殻（γ²X²+ρ²=1 の楕円体）の外の場を直接積分する（4πε0=1、q=1、c=1）。u=(E²+B²)/8π、運動量 E×B/4π"""
    g = gam(b)

    def f(rr, ct):  # X = r ct/γ、ρ = r√(1−ct²) と置いて外を覆う
        X, rho = rr * ct / g, rr * math.sqrt(1 - ct * ct)
        R3 = (g * g * X * X + rho * rho) ** 1.5
        Ex, Ep = g * X / R3, g * rho / R3
        Bp = b * Ep
        d = (Ex * Ex + Ep * Ep + Bp * Bp) / (8 * pi) if kind == "W" else Ep * Bp / (4 * pi)
        return d * 2 * pi * rr * rr / g

    return quad(lambda rr: quad(lambda c_: f(rr, c_), -1, 1)[0], 1, np.inf)[0]


U = .5  # q²/(8πε0a) = (1/2)(q²/4πε0a)
for b in (.3, .6, .9):
    W, P = total(b, "W"), total(b, "P")
    g = gam(b)
    check(f"発展4 (1) 直接積分した W=γU(1+β²/3)、P=(4/3)γβU/c（β={b}）", close(W, g * U * (1 + b * b / 3), 1e-7) and close(P, 4 / 3 * g * b * U, 1e-7))
    check(f"発展4 (2) W²−c²P² = U²(1−β²/9)（β={b}）", close(W * W - P * P, U * U * (1 - b * b / 9), 1e-7))
bb = sp.symbols("beta", positive=True)
check("発展4 (2) (1+β²/3)² − (16/9)β² = 1 − (10/9)β² + β⁴/9 = (1−β²)(1−β²/9)", zero((1 + bb**2 / 3) ** 2 - sp.Rational(16, 9) * bb**2 - (1 - sp.Rational(10, 9) * bb**2 + bb**4 / 9)) and zero(1 - sp.Rational(10, 9) * bb**2 + bb**4 / 9 - (1 - bb**2) * (1 - bb**2 / 9)))
F = Fup(rng.normal(size=3), rng.normal(size=3))
T = F @ eta @ F.T - eta * np.sum(F * (eta @ F @ eta)) / 4
E, B = EB(F)
T2 = boost([-1, 0, 0], .6) @ np.diag([1.0, -.2, .5, .7]) @ boost([-1, 0, 0], .6).T
check("発展4 (1) T^{μν} の時間成分 u と E×B、トレースは0、S への変換 T⁰⁰=γ²(T′⁰⁰+β²T′¹¹)、T⁰¹=γ²β(T′⁰⁰+T′¹¹)", close(T[0, 0], (E @ E + B @ B) / 2) and close(T[0, 1:], np.cross(E, B)) and abs(np.trace(eta @ T)) < 1e-12 and close(T2[0, 0], 1.5625 * (1 - .36 * .2)) and close(T2[0, 1], 1.5625 * .6 * .8))
# 厚みのある殻（a<r<a+d）で、つり合う応力をじかに作って ∫T^{11}dV=0 を確かめる
check("発展4 (3) ∂_k(x^i T^{kj}) = T^{ij} + x^i∂_kT^{kj}（SymPy、1成分の例）", (lambda Tt: zero(sum(sp.diff(x * Tt[k], v) for k, v in enumerate((x, y, z))) - Tt[0] - x * sum(sp.diff(Tt[k], v) for k, v in enumerate((x, y, z)))))([sp.Function(f"T{k}")(x, y, z) for k in range(3)]))
# 静電場の T^{ij} = ε0(−E_iE_j + δE²/2)。外側の T^{11} の合計が U/3（数値積分）
val = quad(lambda rr: quad(lambda c_: 2 * pi * rr * rr * (.5 - c_ * c_) / rr**4 / (4 * pi), -1, 1)[0], 1, np.inf)[0]
check("発展4 (1) 静電場の T′¹¹ の合計は U/3", close(val, U / 3, 1e-8))
val = lambda R: quad(lambda c_: 2 * pi * R * R * R * c_ * c_ * (-1 / R**4 / (8 * pi)), -1, 1)[0]
check("発展4 (3) 遠くの球面の項は 1/r で0へ（半径10倍で 1/10）", close(val(100) / val(10), .1, 1e-9))
p = 1 / (8 * pi)  # 面積あたり ε0E²/2（a=1）
xi = brentq(lambda v: 2 * pi * v - quad(lambda th: p * math.cos(th) * 2 * pi * math.sin(th), 0, pi / 2)[0], 0, 1)
check("発展4 (3) 半球のつり合い（面の上で直接積分）：引っぱり = q²/(64π²ε0a³)", close(xi, 4 * pi / (64 * pi**2)) and close(p, 4 * pi / (32 * pi**2)))
val = quad(lambda c_: -xi * (1 - c_ * c_) * 2 * pi, -1, 1)[0]
check("発展4 (3) 殻の T′¹¹ の合計 −(8πa²/3)×引っぱり = −U/3、場と合わせて0", close(val, -U / 3) and close(val, -8 * pi / 3 * xi))
Us = 2.3
for b in (.3, .6, .9):
    g = gam(b)
    Wt, Pt = total(b, "W") + g * (Us + b * b * val), total(b, "P") + g * b * (Us + val)
    check(f"発展4 (3) 殻も足すと W=γMc²、P=γMV（β={b}）", close(Wt, g * (U + Us), 1e-7) and close(Pt, g * b * (U + Us), 1e-7))
check("発展4 確かめ β=0.60：W=1.40U、cP=1.00U、差 0.96", close(1.25 * 1.12, 1.4) and close(4 / 3 * .75, 1) and close(1.4**2 - 1, .96) and close(1 - .36 / 9, .96))
check("発展4 確かめ 遅いとき：E_⊥² の平均 (2/3)E²、ε0E² の合計 2U から 4/3", close(quad(lambda c_: (1 - c_ * c_) / 2, -1, 1)[0] * 2, 4 / 3))
check("発展4 誤り1 遅いとき、直接の合計は γUV/c² の 4/3 倍", close(total(.01, "P") / (.01 * U), 4 / 3, 1e-3))
check("発展4 誤り2 縮みを忘れると W=1.75U、cP=1.25U", close(1.25**2 * 1.12, 1.75) and close(1.25**2 * .6 * 4 / 3, 1.25))

# ══ 発展5　細い磁石の端のそばを飛ぶ粒子 ═══════════════════════════════
th, Ph = sp.symbols("theta Phi", positive=True)
Af = Ph * (1 - sp.cos(th)) / (4 * sp.pi * r * sp.sin(th))
check("発展5 (1) rot A の r 成分 Φ/(4πr²)、θ 成分 0", zero(sp.diff(sp.sin(th) * Af, th) / (r * sp.sin(th)) - Ph / (4 * sp.pi * r**2)) and zero(sp.diff(r * Af, r)))
check("発展5 (1) θ→0 で A_φ→0、θ→180° で1周の和が Φ", sp.limit(Af, th, 0) == 0 and sp.limit(2 * sp.pi * r * sp.sin(th) * Af, th, sp.pi) == Ph)


def fly(g_, Y0, T):
    f = lambda tt, Y: np.concatenate([Y[3:], g_ * np.cross(Y[3:], Y[:3]) / np.linalg.norm(Y[:3]) ** 3])
    return solve_ivp(f, (0, T), Y0, rtol=1e-11, atol=1e-13, dense_output=True)


# ラグランジュ方程式から出る運動が、ローレンツ力と同じか（球座標の L を SymPy で微分）
tt = sp.symbols("t")
g_ = sp.symbols("g")
rf, tf, pf = [sp.Function(n)(tt) for n in ("r", "theta", "phi")]
Lg = (rf.diff(tt) ** 2 + rf**2 * tf.diff(tt) ** 2 + rf**2 * sp.sin(tf) ** 2 * pf.diff(tt) ** 2) / 2 + g_ * (1 - sp.cos(tf)) * pf.diff(tt)
X = sp.Matrix([rf * sp.sin(tf) * sp.cos(pf), rf * sp.sin(tf) * sp.sin(pf), rf * sp.cos(tf)])
res = X.diff(tt, 2) - g_ * X.diff(tt).cross(X) / rf**3
okL = True
for v in (rf, tf, pf):
    lhs = sp.diff(sp.diff(Lg, v.diff(tt)), tt) - sp.diff(Lg, v)
    okL &= sp.simplify(lhs - res.dot(X.diff(v))) == 0
check("発展5 (1) 球座標のラグランジアンから、ローレンツ力の運動方程式が出る（m=1）", okL)
okp = okD = okc = okr = True
for _ in range(6):
    Y0 = np.concatenate([rng.normal(size=3) * 3, rng.normal(size=3)])
    gg = rng.uniform(.5, 3)
    s = fly(gg, Y0, 30)
    Q = s.sol(np.linspace(0, 30, 200))
    P, V = Q[:3].T, Q[3:].T
    R = np.linalg.norm(P, axis=1)
    Lv = np.cross(P, V)
    D = Lv - gg * P / R[:, None]
    okp &= np.ptp(Lv[:, 2] + gg * (1 - P[:, 2] / R)) < 1e-6
    okD &= np.max(np.ptp(D, axis=0)) < 1e-6
    ell = np.linalg.norm(Lv, axis=1)
    psi = np.arccos(np.clip(-(P / R[:, None]) @ D[0] / np.linalg.norm(D[0]), -1, 1))
    okc &= np.ptp(ell) < 1e-6 and np.max(abs(np.tan(psi) - ell / gg)) < 1e-5
    v2 = V[0] @ V[0]
    rm2 = (ell[0] ** 2) / v2
    t0 = -(P[0] @ V[0]) / v2
    okr &= np.max(abs(R**2 - rm2 - v2 * (np.linspace(0, 30, 200) - t0) ** 2)) < 1e-5
check("発展5 (1) m r² sin²θ φ̇ + g(1−cosθ) が一定（乱数の6つの運動）", okp)
check("発展5 (2) D = r×mv − g r̂ の3成分がどれも一定", okD)
check("発展5 (2) −D との角 ψ が一定で tanψ = ℓ/g、ℓ も一定", okc)
check("発展5 (3) r² = r_min² + v²(t−t0)²、ℓ = m v r_min", okr)


def orbit(g_, T=3000.0):
    a = fly(g_, [1, 0, 0, 0, 1, 0], T)
    b = fly(-g_, [1, 0, 0, 0, -1, 0], T)  # 時間を逆にたどる（速度と磁場の向きを逆にする）
    D = np.array([0, 0, 1.0]) - g_ * np.array([1.0, 0, 0])
    ax = -D / np.linalg.norm(D)
    e1 = np.array([1.0, 0, 0]) - ax[0] * ax
    e1 /= np.linalg.norm(e1)
    e2 = np.cross(ax, e1)
    tot, ends = 0, []
    for s in (a, b):
        P = s.sol(np.concatenate([[0], np.geomspace(1e-3, T, 6000)]))[:3].T
        an = np.unwrap(np.arctan2(P @ e2, P @ e1))
        tot += abs(an[-1] - an[0])
        ends.append(P[-1] / np.linalg.norm(P[-1]))
    vin, vout = -b.y[3:, -1], a.y[3:, -1]
    turn = math.degrees(math.acos(np.clip(vin @ vout, -1, 1)))
    return tot / (2 * pi), turn, math.degrees(math.acos(np.clip(ends[0] @ ends[1], -1, 1)))


for gg in (.05, 1.0, math.sqrt(3), math.sqrt(8)):
    nt, turn, sep = orbit(gg)
    check(f"発展5 (3) g/ℓ={gg:.3f}：軸のまわりに √(1+g²/ℓ²)/2 = {math.sqrt(1 + gg * gg) / 2:.3f} 回転", close(nt, math.sqrt(1 + gg * gg) / 2, 2e-3))
    if gg < .1:
        check("発展5 確かめ 弱い磁場では、向きの変化は 2g/ℓ ラジアン（180°−2ψ も同じ）", close(math.radians(turn), 2 * gg, 1e-2) and close(pi - 2 * math.atan(1 / gg), 2 * gg, 1e-2))
    if gg > 2.5:
        check("発展5 (3) 1回転半で、向きの変化は 141°、来た場所と去る場所の角は 39°", rd(turn, "141") and rd(sep, "39"))
psi = math.asin(1 / 3)
check("発展5 (3) ψ=19.5°、tanψ=1/√8、1回転分の扇形は 120°、180°−2ψ=141°", rd(math.degrees(psi), "19.5") and close(math.tan(psi), 1 / math.sqrt(8)) and close(360 * math.sin(psi), 120) and rd(180 - 2 * math.degrees(psi), "141"))
gE = QE * 1.0e-4 / (4 * pi)
el = gE / math.sqrt(8)
check("発展5 (3) |g|=1.27×10⁻²⁴、ℓ=4.5×10⁻²⁵ J·s、r_min=4.9 cm", rd(gE, "1.27e-24") and rd(el, "4.5e-25") and rd(el / (9.1e-31 * 1.0e7), "4.9e-2") and rd(4.5e-25 / 9.1e-24, "4.9e-2"))
val = quad(lambda w: 1 / (1 + w * w) ** 1.5, -np.inf, np.inf)[0]
check("発展5 確かめ 力積：g v r_min ∫dt/r³ = 2g/r_min", close(val, 2))
Aw = Ph / (2 * sp.pi * r * sp.sin(th))
check("発展5 誤り2 全部の Φ を使うと、rot A が0（磁場が効かない）", zero(sp.diff(sp.sin(th) * Aw, th)) and zero(sp.diff(r * Aw, r)))
check("発展5 図2 円錐の点 P(α)：r=1/cosα、軸のまわりの角の大きさ 3α で、平らにすると直線", close(1 / math.sin(psi), 3))
gg = math.sqrt(8)
s = fly(gg, [1, 0, 0, 0, 1, 0], 50)
D = np.array([0, 0, 1.0]) - gg * np.array([1.0, 0, 0])
Q = s.sol(np.linspace(0, 50, 400))
turnax = np.cross(Q[:3].T, Q[3:].T) @ (-D / np.linalg.norm(D))
fa = lambda al: math.radians(-3 * al - 90)  # 図2(a) の、軸のまわりの角（上から見て右ねじの向きが正、−90° が手前）
check("発展5 図2(a) q>0 では −D のまわりに右ねじと逆へ回る（手前を右から左へ）。来るのは左、去るのは右で (c) と同じ", np.all(turnax < 0) and fa(1) < fa(0) and close(math.cos(fa(-90)), -1) and close(math.cos(fa(90)), 1))

# ══ 総合1　1本の陽子ビーム ══════════════════════════════════════
b, I, a, m = .60, .10, 1.0e-3, 1.67e-27
g, V = gam(b), b * C
lam = I / V
rho0 = lam / (g * pi * a * a)
check("総合1 (1) λ=5.6×10⁻¹⁰ C/m（途中 5.56）、ρ0=1.4×10⁻⁴ C/m³", rd(lam, "5.6e-10") and rd(lam, "5.56e-10") and rd(rho0, "1.4e-4") and close(g, 1.25))
Js = boost([-1, 0, 0], b) @ np.array([C * rho0, 0, 0, 0])
check("総合1 (1) 4元電流を変換すると γρ0(c, V, 0, 0)、J_x πa² = I", close(Js, [g * rho0 * C, g * rho0 * V, 0, 0], 1e-9) and close(Js[1] * pi * a * a, I))
r0, e0, c, Vs = sp.symbols("rho0 epsilon0 c V", positive=True)
gs = 1 / sp.sqrt(1 - Vs**2 / c**2)
ps = -r0 * (y**2 + z**2) / (4 * e0)
A0, Ax = gs * ps / c, gs * Vs / c**2 * ps
lap = lambda f: sp.diff(f, x, 2) + sp.diff(f, y, 2) + sp.diff(f, z, 2)
mu = 1 / (e0 * c**2)
check("総合1 (2) S′ で ∇²φ′=−ρ0/ε0、S で □A^μ=−μ0J^μ（μ=0、1）", zero(lap(ps) + r0 / e0) and zero(lap(A0) + mu * gs * r0 * c) and zero(lap(Ax) + mu * gs * r0 * Vs))
check("総合1 (3) rot A と −∇φ：y 軸の上で E_y=γρ0s/(2ε0)、B_z=VE/c²、B_y=0", zero(-sp.diff(c * A0, y) - gs * r0 * y / (2 * e0)) and zero(-sp.diff(Ax, y) - Vs / c**2 * gs * r0 * y / (2 * e0)) and sp.diff(Ax, z).subs(z, 0) == 0)
F = boost([-1, 0, 0], b) @ Fup([0, rho0 * a / (2 * EPS0) / C, 0], [0, 0, 0]) @ boost([-1, 0, 0], b).T
Es, Bs = F[0, 2] * C, F[1, 2]
check("総合1 (3) 場の変換でも同じ：表面で E=1.0×10⁴ V/m、B=2.0×10⁻⁵ T = μ0I/(2πa)。ほかの成分は0", rd(Es, "1.0e4") and rd(Bs, "2.0e-5") and close(Es, 2 * KE * lam / a) and close(Bs, MU0 * I / (2 * pi * a), 1e-9) and np.count_nonzero(abs(F) > 1e-12) == 4)
s2 = 2.0e-3
one = max(g * KE * QE * s2 / (g * g * X * X + s2 * s2) ** 1.5 for X in np.linspace(-.01, .01, 20001))
allb = quad(lambda X: lam * g * KE * s2 / (g * g * X * X + s2 * s2) ** 1.5, -np.inf, np.inf, points=None)[0]
allb = 2 * quad(lambda w: lam * KE / s2 * math.cos(w), 0, pi / 2)[0]
check("総合1 (4) 1個の最大 4.5×10⁻⁴ V/m、全体 5.0×10³ V/m", rd(one, "4.5e-4") and rd(allb, "5.0e3") and close(allb, 2 * KE * lam / s2))
check("総合1 (4) 比 1.1×10⁷ = 長さ 2s/γ=3.2 mm の中の陽子の数、約1100万個", rd(allb / one, "1.1e7") and close(2 * s2 / g, 3.2e-3) and close(lam / QE * 2 * s2 / g, allb / one, 1e-6))
check("総合1 (4) 粒の間隔 (ρ0/e)^{-1/3} ≈ 10 μm", rd((rho0 / QE) ** (-1 / 3), "1.0e-5"))
Om = math.sqrt(QE * rho0 / (2 * EPS0 * m)) / g
check("総合1 (5) Ω=2.2×10⁷ 1/s、1割ふえるのは 2.0×10⁻⁸ s 後、3.6 m（√0.20=0.447）", rd(Om, "2.2e7") and rd(math.sqrt(.2) / Om, "2.0e-8") and rd(math.sqrt(.2) / Om * V, "3.6") and rd(math.sqrt(.2), "0.447") and rd(.447 / 2.2e7, "2.0e-8"))


def beam(fmag=1.0, shrink=True):
    """表面の陽子の相対論的な運動を直接解き（電場と磁場の両方）、半径が1割ふえる時刻を返す。半径とともに場が弱まる"""
    def f(tt, Y):
        px, ps_, s_ = Y
        ga = math.sqrt(1 + (px * px + ps_ * ps_) / (m * C) ** 2)
        vx, vs = px / (ga * m), ps_ / (ga * m)
        E = 2 * KE * lam / (s_ if shrink else a * a / s_)
        Bz = fmag * V * E / C**2
        return [QE * vs * Bz, QE * (E - vx * Bz), vs]
    ev = lambda tt, Y: Y[2] - 1.1 * a
    ev.terminal = True
    s = solve_ivp(f, (0, 1e-7), [g * m * V, 0, a], events=ev, rtol=1e-10, atol=[1e-30, 1e-32, 1e-14])
    return s.t[-1]


check("総合1 (5) 相対論的な運動方程式を直接解いても 2.0×10⁻⁸ s（場が弱まる分も入れて 2% 以内）", rd(beam(), "2.0e-8") and rd(beam(shrink=False), "2.0e-8") and close(beam(), math.sqrt(.2) / Om, .02))
check("総合1 (5) S′ の固有角振動数の2乗 ÷ γ² が同じ", close(QE * rho0 / (2 * EPS0 * m) / g**2, Om**2) and close(QE * (Es - V * Bs) / (g * m) / a, Om**2, 1e-9))
check("総合1 (6) 外向きの力 eE_s(1/γ²−f)：f=0.64 で0、β=0.99 で 1/γ²=0.020", close(Es * (1 - .64) - V * Bs, 0, 0, 1e-6) and close(1 - .36, .64) and rd(1 - .99**2, "0.020"))
# (7)：乱数の ∇ψ で、S と S′ の両方の成分から L を計算する（c=μ0=ε0=1）
okL = True
for bt in (0, .6):
    U4 = boost([-1, 0, 0], bt) @ np.array([1.0, 0, 0, 0]) if bt else np.array([1.0, 0, 0, 0])
    dps = np.array([0, 0, .7, -1.3])  # ∂^μψ
    F = np.outer(dps, U4) - np.outer(U4, dps)
    okL &= close(-np.sum(F * (eta @ F @ eta)) / 4, (.7**2 + 1.3**2) / 2) and close(U4 @ eta @ U4, -1) and close(U4 @ eta @ dps, 0, 0, 1e-12)
check("総合1 (7) S でも S′ でも −FF/4μ0 = (ε0/2)|∇ψ|²、U·U=−c²、U·∂ψ=0", okL)
check("総合1 (7) φ′ は ∇²ψ=−ρ0/ε0 を満たす", zero(lap(ps) + r0 / e0))
bt_ = 2.0e-2
Sx = lambda s_: Es * min(s_ / a, a / s_) * V * Es * min(s_ / a, a / s_) / C**2 / MU0
Pw = quad(lambda s_: Sx(s_) * 2 * pi * s_, 0, a)[0] + quad(lambda s_: Sx(s_) * 2 * pi * s_, a, bt_)[0]
check("総合1 (8) S=E×B/μ0 を断面で直接足して 3.2 W、式とも一致。係数 1.0 W", rd(Pw, "3.2") and close(Pw, 2 * KE * V * lam**2 * (.25 + math.log(20)), 1e-6) and close(2 * KE * I**2 / V, 1.0) and rd(math.log(20), "2.996"))
Kp = (g - 1) * m * C**2 * I / QE
check("総合1 (8) 陽子の運動エネルギーの流れ 2.3×10⁷ W、比 1.4×10⁻⁷、運動量 3.6×10⁻¹⁷ kg/s", rd(Kp, "2.3e7") and rd(Pw / Kp, "1.4e-7") and rd(Pw / C**2, "3.6e-17") and rd(3.2 / 9e16, "3.6e-17"))
check("総合1 確かめ 不変量：√(1−β²)E_s = 8.0×10³ V/m = S′ の電場 ρ0a/(2ε0)", rd(math.sqrt(1 - b * b) * Es, "8.0e3") and close(rho0 * a / (2 * EPS0), .8 * Es) and close((Es / C) ** 2 - Bs**2, (.8 * Es / C) ** 2, 1e-9))
bad = lam / (pi * a * a)
check("総合1 誤り1 ρ0=1.8×10⁻⁴、表面で 1.25×10⁴ V/m、2.5×10⁻⁵ T", rd(bad, "1.8e-4") and rd(g * bad * a / (2 * EPS0), "1.25e4") and rd(g * bad * a / (2 * EPS0) * V / C**2, "2.5e-5"))
tw = math.sqrt(.2) / (Om * g)
check("総合1 誤り2 電場だけ：1.6×10⁻⁸ s、2.9 m、時刻は γ 分の1", rd(tw, "1.6e-8") and rd(tw * V, "2.9") and rd(beam(0.0, False), "1.6e-8"))
check("総合1 図1 磁場の力は β²eE_s = 0.36 倍、s=2 mm の電場は表面の半分", close(V * Bs / Es, .36) and close(allb / Es, .5))

print(f"---- NG {ng} 件")
sys.exit(1 if ng else 0)
