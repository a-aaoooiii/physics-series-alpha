#!/usr/bin/env python3
"""問題集 第40巻「量子力学Ⅲ」基本1〜10 の検算（甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と
数値（行列での時間発展、数値積分、乱数で作った状態）で確かめる。各行が OK か NG で始まる。
使い方: python3 -B ja/problems/p40/checks/check_p40_kihon.py"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad
from scipy.linalg import expm

pi = math.pi
hb = 1.055e-34
h = 2 * pi * hb
eV = 1.60e-19
me = 9.11e-31
rng = np.random.default_rng(40)
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(a, b, tol=1e-9):
    return bool(np.max(np.abs(np.asarray(a) - np.asarray(b))) <= tol)


def zero(e):
    return sp.simplify(e) == 0


def shown(exact, text):
    """解説に書いた丸めた値 text が、丸める前の値 exact を同じけた数で丸めたものか（text は "7.3e5" の形も可）"""
    mant, _, ex = text.partition("e")
    v = Decimal(repr(float(exact))) / (Decimal(10) ** int(ex or 0))
    return v.quantize(Decimal(mant), rounding=ROUND_HALF_UP) == Decimal(mant)


x, p, t = sp.symbols("x p t", real=True)
L, m, hs, k = sp.symbols("L m hbar k", positive=True)

# ── 基本1　確率流は、どんな観測量の期待値か ───────────────────
f = sp.Function("f", real=True)(x)
psi = f * sp.exp(sp.I * k * x)
one = sp.simplify(sp.conjugate(psi) * (-sp.I * hs) * sp.diff(psi, x))
check("基本1(1) ⟨δp⟩ = −iħψ*ψ′ = ħk f² − iħ f f′", zero(one - (hs * k * f**2 - sp.I * hs * f * sp.diff(f, x))))
check("基本1(1) f が一定（平面波、リングの φ_n）なら虚数の部分は0で、気づけない", zero(one.subs(f, 3).doit() - 9 * hs * k))
# (2) 数値：リングの上の格子で、δ を細いガウス型の山にして、2つの順番の期待値と確率流をくらべる（ħ = m = 1、円周 2π）
Ng = 512
th = np.arange(Ng) * 2 * pi / Ng
kk = np.fft.fftfreq(Ng, 1 / Ng)


def pop(g):
    return np.fft.ifft(kk * np.fft.fft(g))


def rand_state(nmax=5):
    c_ = rng.normal(size=2 * nmax + 1) + 1j * rng.normal(size=2 * nmax + 1)
    g = sum(c_[i] * np.exp(1j * (i - nmax) * th) for i in range(2 * nmax + 1))
    return g / math.sqrt(np.sum(np.abs(g) ** 2) * 2 * pi / Ng)


def ip(u, v):
    return np.sum(np.conj(u) * v) * 2 * pi / Ng


def window(c0, s):
    d = (th - c0 + pi) % (2 * pi) - pi
    w = np.exp(-d**2 / (2 * s * s))
    return w / (np.sum(w) * 2 * pi / Ng)


w = window(2.0, 0.05)
okA = okB = okC = True
for _ in range(5):
    u, v = rand_state(), rand_state()
    jop = lambda g: (pop(w * g) + w * pop(g)) / 2
    okA &= near(ip(u, jop(v)), ip(jop(u), v), 1e-9)
    j = np.imag(np.conj(u) * (1j * pop(u)))
    okB &= near(ip(u, jop(u)), np.sum(w * j) * 2 * pi / Ng, 1e-9)
    z = ip(u, w * pop(u))
    okC &= near(ip(u, pop(w * u)), np.conj(z), 1e-9)
check("基本1(2) (pδ + δp)/(2m) はエルミート（⟨u, jv⟩ = ⟨ju, v⟩、乱数の状態5組）", okA)
check("基本1(2)・もう一歩 期待値は確率流（幅のある山 w では ∫w j dx）", okB)
check("基本1(2) 2つの順番の期待値はたがいに共役（z と z*）", okC)
aa, bb = sp.symbols("a b", real=True)
check("基本1(2) Re[−iħ(a + ib)] = ħb", zero(sp.re(-sp.I * hs * (aa + sp.I * bb)) - hs * bb))
n = sp.symbols("n", integer=True)
phn = sp.exp(2 * sp.pi * sp.I * n * x / L) / sp.sqrt(L)
check("基本1(3) φ_n*φ_n′ = 2πin/L²、j = p_n/(mL)", zero(sp.conjugate(phn) * sp.diff(phn, x) - 2 * sp.pi * sp.I * n / L**2)
      and zero(hs / m * sp.im(sp.simplify(sp.conjugate(phn) * sp.diff(phn, x))) - 2 * sp.pi * hs * n / L / (m * L)))
v1 = h / (me * 1.0e-9)
check("基本1(3) p1/m = 7.3×10^5 m/s、j = 7.3×10^14 /s", shown(v1, "7.3e5") and shown(v1 / 1e-9, "7.3e14"))
check("基本1 確かめ：j を1周で積分すると p_n/m", zero((2 * sp.pi * hs * n / L / (m * L)) * L - 2 * sp.pi * hs * n / L / m))
ps = (2 + sp.exp(2 * sp.pi * sp.I * x / L)) / sp.sqrt(5 * L)
p1 = 2 * sp.pi * hs / L
jx = hs / m * sp.im(sp.expand(sp.conjugate(ps) * sp.diff(ps, x), complex=True))
check("基本1 もう一歩 (2φ0 + φ1)/√5 では j = p1(1 + 2cosθ)/(5mL)、x = L/2 で −p1/(5mL)",
      all(near(complex((jx - p1 * (1 + 2 * sp.cos(2 * sp.pi * x / L)) / (5 * m * L)).subs({x: q, L: 1.3, hs: 1, m: 2}).evalf()), 0, 1e-12) for q in (0.1, 0.4, 0.9))
      and zero((p1 * (1 + 2 * sp.cos(sp.pi)) / (5 * m * L)) + p1 / (5 * m * L)))

# ── 基本2　期待値は同じ、でも違う状態（E1 を単位、L = 1）─────────────
pa, pb = 5 / 8, 3 / 8
check("基本2(1) 期待値 4、標準偏差 √15 ≈ 3.9（B・C）。A は 4 と 0", near(pa + 9 * pb, 4) and near(pa * 9 + pb * 25, 15) and shown(math.sqrt(15), "3.9") and (45 + 75) / 8 == 15)
box = lambda q, s: math.sqrt(2) * math.sin(q * pi * s)
check("基本2(2) φ2 は B・C と直交（E2 が出る確率は0）", near([quad(lambda s: box(2, s) * box(q, s), 0, 1)[0] for q in (1, 3)], 0))
i11 = quad(lambda s: box(1, s) ** 2, 1 / 3, 2 / 3)[0]
i33 = quad(lambda s: box(3, s) ** 2, 1 / 3, 2 / 3)[0]
i13 = quad(lambda s: box(1, s) * box(3, s), 1 / 3, 2 / 3)[0]
check("基本2(3) 与えた積分 1/3 + √3/(2π)、1/3、−3√3/(4π)", near([i11, i33, i13], [1 / 3 + math.sqrt(3) / (2 * pi), 1 / 3, -3 * math.sqrt(3) / (4 * pi)]))
dens = lambda s, sg: (math.sqrt(pa) * box(1, s) + sg * math.sqrt(pb) * box(3, s)) ** 2
pB = quad(lambda s: dens(s, 1), 1 / 3, 2 / 3)[0]
pC = quad(lambda s: dens(s, -1), 1 / 3, 2 / 3)[0]
check("基本2(3) まんなかの確率：B 0.105（0.11）、C 0.906（0.91）", shown(pB, "0.105") and shown(pB, "0.11") and shown(pC, "0.906") and shown(pC, "0.91"))
check("基本2(3) 0.506 ∓ 0.400（√15/4 × 3√3/(4π)）", shown((pB + pC) / 2, "0.506") and shown((pC - pB) / 2, "0.400") and near((pC - pB) / 2, math.sqrt(15) / 4 * 3 * math.sqrt(3) / (4 * pi)))
check("基本2(3) 当たる確率 0.90", shown((1 - pB) / 2 + pC / 2, "0.90"))
tB = pi / 8
ph = np.exp(-1j * np.array([1, 9]) * tB)
check("基本2(4) t = πħ/(8E1) で位相の差が π（B → C）。それより前には −1 にならない", near(ph[1] / ph[0], -1) and all(abs(np.exp(-8j * s * tB) + 1) > 1e-3 for s in np.linspace(0, 0.99, 100)))
check("基本2 確かめ（極限）φ1 だけなら 1/3 + √3/(2π) ≈ 0.61", shown(i11, "0.61"))
check("基本2 確かめ・図1 x = L/2 で B 0.06、C 3.94（1/L 単位）", shown(dens(0.5, 1), "0.06") and shown(dens(0.5, -1), "3.94"))
check("基本2 誤り1 確率を足すと (5/8)×0.609 + (3/8)×0.333 = 0.51", shown(i11, "0.609") and shown(i33, "0.333") and shown(pa * i11 + pb * i33, "0.51"))
check("基本2 誤り2 t = πħ/(9E1) では φ1 が π/9、位相の差は 8π/9", near((9 - 1) * pi / 9, 8 * pi / 9))
okk = True
for s_ in (0.0, 0.11, 0.3, 0.77):
    c1, c3 = math.sqrt(pa) * np.exp(-1j * s_), math.sqrt(pb) * np.exp(-9j * s_)
    P = quad(lambda s: abs(c1 * box(1, s) + c3 * box(3, s)) ** 2, 1 / 3, 2 / 3)[0]
    okk &= near(P, (pB + pC) / 2 - (pC - pB) / 2 * math.cos(8 * s_))
check("基本2 もう一歩 まんなかの確率 0.506 − 0.400 cos(8E1t/ħ)", okk)

# ── 基本3　確率から、状態を読みもどす ─────────────────────────
s2 = math.sqrt(2)


def st3(th_, dl_):
    return np.array([math.cos(th_), np.exp(1j * dl_) * math.sin(th_)])


Pr = lambda b, v: abs(np.vdot(np.array(b), v)) ** 2
okk = True
for _ in range(20):
    a_, d_ = rng.uniform(0, pi / 2), rng.uniform(-pi, pi)
    v = st3(a_, d_)
    okk &= near(Pr([1 / s2, 1 / s2], v), 0.5 + math.sin(a_) * math.cos(a_) * math.cos(d_))
    okk &= near(Pr([1 / s2, 1j / s2], v), 0.5 + math.sin(a_) * math.cos(a_) * math.sin(d_))
    okk &= near((2 * Pr([1, 0], v) - 1) ** 2 + (2 * Pr([1 / s2, 1 / s2], v) - 1) ** 2 + (2 * Pr([1 / s2, 1j / s2], v) - 1) ** 2, 1)
check("基本3(1)(2)・確かめ 2つの確率の式と、(2P − 1) の2乗の和が1（乱数の状態20個）", okk)
gr = [(a_, d_) for a_ in np.radians(np.arange(0, 91, 1)) for d_ in np.radians(np.arange(-179, 181, 1))
      if near(Pr([1, 0], st3(a_, d_)), 0.25) and near(Pr([1 / s2, 1 / s2], st3(a_, d_)), 7 / 8)]
check("基本3(1) 1度きざみで全部調べると、合うのは θ = 60°、δ = ±30° だけ", sorted((round(math.degrees(a_)), round(math.degrees(d_))) for a_, d_ in gr) == [(60, -30), (60, 30)])
check("基本3(2) 0.717 と 0.283（1/2 ± √3/8）", shown(Pr([1 / s2, 1j / s2], st3(pi / 3, pi / 6)), "0.717") and shown(Pr([1 / s2, 1j / s2], st3(pi / 3, -pi / 6)), "0.283") and near(Pr([1 / s2, 1j / s2], st3(pi / 3, pi / 6)), 0.5 + math.sqrt(3) / 8))
check("基本3(3) |1>・|2> で測ったあとの粒子では |+> が 1/2。(2) も 1/2", near([Pr([1 / s2, 1 / s2], np.array(e)) for e in ([1, 0], [0, 1])], 0.5) and near([Pr([1 / s2, 1j / s2], np.array(e)) for e in ([1, 0], [0, 1])], 0.5))
check("基本3 確かめ（極限）θ = 0 ならどちらも 1/2（δ によらない）", near([Pr(b, st3(0, d_)) for d_ in (0.3, 2) for b in ([1 / s2, 1 / s2], [1 / s2, 1j / s2])], 0.5))
check("基本3 確かめ（数値）−1/2、3/4、±√3/4 の2乗の和 1", near(1 / 4 + 9 / 16 + 3 / 16, 1) and near(2 * 0.25 - 1, -0.5) and near(2 * 7 / 8 - 1, 0.75) and near(2 * (0.5 + math.sqrt(3) / 8) - 1, math.sqrt(3) / 4))
wrong = lambda v: abs(np.array([1, 1j]) @ v / s2) ** 2
check("基本3 誤り1 共役を忘れると 1/2 − sinθcosθ sinδ、|χ+> で 0", near(wrong(st3(0.7, 0.4)), 0.5 - math.sin(0.7) * math.cos(0.7) * math.sin(0.4)) and near(wrong(st3(pi / 4, pi / 2)), 0))
check("基本3 誤り2 |+> が 1/2 なら δ = ±90°、(2) は 1/2 ± √3/4 のはず", near([Pr([1 / s2, 1j / s2], st3(pi / 3, s_ * pi / 2)) for s_ in (1, -1)], [0.5 + math.sqrt(3) / 4, 0.5 - math.sqrt(3) / 4]))

# ── 基本4　行列の符号は、いつ消せるか（E0 = 0.7、Δ = 1）──────────────
E0 = 0.7
Hm = np.array([[E0, -1], [-1, E0]])
W = np.diag([1, -1])
Hp = W @ Hm @ W
check("基本4(1) |R'> = −|R> で対角はそのまま、対角でない成分は +Δ、固有値 E0 ∓ Δ", near(Hp, [[E0, 1], [1, E0]]) and near(np.linalg.eigvalsh(Hp), [E0 - 1, E0 + 1]))
g0 = np.linalg.eigh(Hp)[1][:, 0]
check("基本4(1) いちばん低い状態は、もとの基底にもどすと (|L> + |R>)/√2", near(abs(np.dot(W @ g0, np.array([1, 1]) / s2)), 1))
okk = True
for _ in range(10):
    ch = rng.uniform(0, 2 * pi, 3)
    Hr = rng.normal(size=(3, 3)) + 1j * rng.normal(size=(3, 3))
    Hr = Hr + Hr.conj().T
    Wp = np.diag(np.exp(1j * ch))
    H2 = Wp.conj().T @ Hr @ Wp
    okk &= near(H2, [[np.exp(1j * (ch[b] - ch[a])) * Hr[a, b] for b in range(3)] for a in range(3)])
    okk &= near(np.diag(H2), np.diag(Hr)) and near(H2[0, 1] * H2[1, 2] * H2[2, 0], Hr[0, 1] * Hr[1, 2] * Hr[2, 0])
check("基本4(2) H'_mn = e^{i(χn − χm)}H_mn、対角と1周の積は変わらない（乱数10組）", okk)
J3 = np.ones((3, 3)) - np.eye(3)
ln = np.array([[0, 1, 0], [1, 0, 1], [0, 1, 0]])
check("基本4(3) 輪：−Δ は −2, 1, 1、+Δ は −1, −1, 2", near(np.linalg.eigvalsh(-J3), [-2, 1, 1]) and near(np.linalg.eigvalsh(J3), [-1, -1, 2]))
check("基本4(3) (1,−1,0)、(0,1,−1) は +Δ の輪で固有値 −Δ、(1,1,1) は 2Δ", near(J3 @ [1, -1, 0], [-1, 1, 0]) and near(J3 @ [0, 1, -1], [0, -1, 1]) and near(J3 @ [1, 1, 1], [2, 2, 2]))
check("基本4(3) 1列：どちらも 0, ±√2。まんなかの符号で移り合う", near(np.linalg.eigvalsh(ln), [-s2, 0, s2]) and near(np.linalg.eigvalsh(-ln), [-s2, 0, s2]) and near(np.diag([1, -1, 1]) @ ln @ np.diag([1, -1, 1]), -ln))
Es, dl = sp.symbols("E Delta", real=True)
for s_ in (1, -1):
    Ms = sp.Matrix([[-Es, s_ * dl, 0], [s_ * dl, -Es, s_ * dl], [0, s_ * dl, -Es]])
    check(f"基本4(3) 1列の固有方程式 −E³ + 2Δ²E（符号 {s_:+d}）", zero(Ms.det() - (-Es**3 + 2 * dl**2 * Es)))
okk = all(not near(np.diag(q) @ J3 @ np.diag(q), -J3) for q in [(a, b, c_) for a in (1, -1) for b in (1, -1) for c_ in (1, -1)])
check("基本4(3) 輪では、どのケットの符号を変えても +Δ と −Δ は移り合わない", okk)
h12, h23, h31 = sp.symbols("h12 h23 h31", real=True)
check("基本4 確かめ 行列式 = 2 H12 H23 H31、∓2Δ³ と固有値の積", zero(sp.Matrix([[0, h12, h31], [h12, 0, h23], [h31, h23, 0]]).det() - 2 * h12 * h23 * h31) and near(np.linalg.det(-J3), -2) and near(np.linalg.det(J3), 2))
check("基本4 誤り1 (|L> − |R>)/√2 はもとの行列で E0 + Δ", near(Hm @ [1, -1], (E0 + 1) * np.array([1, -1])))
R4 = np.roll(np.eye(4), 1, axis=0) + np.roll(np.eye(4), -1, axis=0)
check("基本4 もう一歩 4つの輪は、1つおきに符号を変えると符号が全部変わる", near(np.diag([1, -1, 1, -1]) @ R4 @ np.diag([1, -1, 1, -1]), -R4))
R5 = np.roll(np.eye(5), 1, axis=0) + np.roll(np.eye(5), -1, axis=0)
check("基本4 もう一歩 5つの輪では固有値が違う（奇数個なら符号に意味がある）", not near(np.linalg.eigvalsh(R5), np.linalg.eigvalsh(-R5), 1e-3))

# ── 基本5　固有ケットを求めずに、射影演算子を作る ──────────────────
M = sp.Matrix([[2, 2 * sp.I], [-2 * sp.I, -1]])
I2 = sp.eye(2)
Z0 = sp.zeros(2)
lam = sp.symbols("lambda")
S = lambda q: sp.simplify(q)
check("基本5(1) λ² − λ − 6、固有値 3、−2、A² = (8, 2i; −2i, 5) = A + 6I", sp.expand((M - lam * I2).det() - (lam**2 - lam - 6)) == 0 and set(M.eigenvals()) == {3, -2} and S(M**2 - sp.Matrix([[8, 2 * sp.I], [-2 * sp.I, 5]])) == Z0 and S(M**2 - M - 6 * I2) == Z0)
P3, P2 = (M + 2 * I2) / 5, (3 * I2 - M) / 5
check("基本5(2) 2乗、積、和、AP3 = 3P3、AP−2 = −2P−2", S(P3**2 - P3) == Z0 and S(P2**2 - P2) == Z0 and S(P3 * P2) == Z0 and S(P3 + P2 - I2) == Z0 and S(M * P3 - 3 * P3) == Z0 and S(M * P2 + 2 * P2) == Z0)
check("基本5(3) P3 = (4, 2i; −2i, 1)/5、P−2 = (1, −2i; 2i, 4)/5", S(P3 - sp.Matrix([[4, 2 * sp.I], [-2 * sp.I, 1]]) / 5) == Z0 and S(P2 - sp.Matrix([[1, -2 * sp.I], [2 * sp.I, 4]]) / 5) == Z0)
va = sp.Matrix([2, -sp.I]) / sp.sqrt(5)
check("基本5(3) 確率 4/5・1/5、3 のあと (2, −i)/√5 は規格化された固有ケット", P3[0, 0] == sp.Rational(4, 5) and P2[0, 0] == sp.Rational(1, 5) and S(P3[:, 0] / sp.sqrt(sp.Rational(4, 5)) - va) == sp.zeros(2, 1) and S(M * va - 3 * va) == sp.zeros(2, 1) and S((va.H * va)[0]) == 1)
Ai = sp.Matrix([[sp.Rational(1, 6), sp.I / 3], [-sp.I / 3, -sp.Rational(1, 3)]])
check("基本5(4) A⁻¹ = P3/3 − P−2/2 = (A − 1)/6、AA⁻¹ = I", S(P3 / 3 - P2 / 2 - Ai) == Z0 and S((M - I2) / 6 - Ai) == Z0 and S(M * Ai - I2) == Z0)
check("基本5 確かめ 期待値 3×4/5 − 2×1/5 = 2 = A_11", 3 * sp.Rational(4, 5) - 2 * sp.Rational(1, 5) == 2 == M[0, 0])
check("基本5 誤り2 共役を忘れた2乗の和：3 と 12/25（正しくは 5 と 4/5）", S(4 + (-sp.I) ** 2) == 3 and S((P3[0, 0] ** 2 + P3[1, 0] ** 2)) == sp.Rational(12, 25) and S((P3[:, 0].H * P3[:, 0])[0]) == sp.Rational(4, 5))
Q = np.linalg.qr(rng.normal(size=(5, 5)) + 1j * rng.normal(size=(5, 5)))[0]
ev3 = np.array([1.0, 1.0, -0.5, 2.0, 2.0])
A5 = Q @ np.diag(ev3) @ Q.conj().T
Pa = (A5 + 0.5 * np.eye(5)) @ (A5 - 2 * np.eye(5)) / ((1 + 0.5) * (1 - 2))
check("基本5 もう一歩 3つの固有値（縮退あり、5行5列）でも (A−b)(A−c)/((a−b)(a−c)) が射影", near(Pa, Q[:, :2] @ Q[:, :2].conj().T))

# ── 基本6　離れた2つの山の位相を、運動量の縞で読む（ħ = 1、d = 4）────────
d = 4.0
xs = np.linspace(-4, 4, 16001)
dx = xs[1] - xs[0]
lump = lambda s: np.where(np.abs(s) < d / 4, np.sqrt(8 / (3 * d / 2)) * np.cos(pi * s / (d / 2)) ** 2, 0.0)
pp = np.linspace(-12, 12, 2401)
ker = np.exp(-1j * np.outer(pp, xs)) / math.sqrt(2 * pi)
g = ker @ lump(xs) * dx
check("基本6 f は規格化した偶関数で、g(p) は実数の偶関数", near(np.sum(lump(xs) ** 2) * dx, 1, 1e-6) and near(g.imag, 0, 1e-9) and near(g, g[::-1], 1e-9))
s2s = {}
for al in (0.0, 0.9, pi / 2, pi):
    ps_ = (lump(xs - d / 2) + np.exp(1j * al) * lump(xs + d / 2)) / s2
    s2s[al] = ps_
    den = np.abs(ker @ ps_ * dx) ** 2
    check(f"基本6(1)(2)(3) α = {al:.2f}：|ψ|² は同じ、分布 = g²(1 + cos(pd/ħ + α))、⟨p⟩ = 0",
          near(np.abs(ps_) ** 2, (lump(xs - d / 2) ** 2 + lump(xs + d / 2) ** 2) / 2) and near(den, np.abs(g) ** 2 * (1 + np.cos(pp * d + al)), 1e-6)
          and abs(np.sum(ps_.conj() * (-1j) * np.gradient(ps_, dx)) * dx) < 1e-9 and near(np.sum(np.abs(ps_) ** 2) * dx, 1, 1e-6))
check("基本6(2) α = 0 は p = 0 が山、α = π は p = 0 で0、山は ±h/(2d) の近く", abs(np.sum(s2s[pi]) * dx) < 1e-9 and near(math.cos(2 * pi / (2 * d) * d + pi), 1))
G06 = lambda u: 1.0 if abs(u) < 1e-9 else (0.5 if abs(abs(u) - 2) < 1e-9 else 8 * math.sin(pi * abs(u) / 2) / (pi * abs(u) * (4 - u * u)))
u_ = pp * d / (2 * pi)
check("基本6(2)・図2 縞は 2g² の中におさまり、g² はこえる（α = 0、π）", all(np.all(np.abs(ker @ s2s[q] * dx) ** 2 <= 2 * np.abs(g) ** 2 + 1e-9) and np.any(np.abs(ker @ s2s[q] * dx) ** 2 > 1.5 * np.abs(g) ** 2 + 1e-3) for q in (0.0, pi)))
check("基本6 図2 の包絡 g(p)/g(0) = 8 sin(πu/2)/(πu(4 − u²))（u = pd/h）", near([G06(q) for q in u_], g.real / g.real[len(g) // 2], 1e-5))
check("基本6(4) h/d = 6.6×10^-28、速さ 7.3×10²、h = 6.63×10^-34", shown(h, "6.63e-34") and shown(h / 1e-6, "6.6e-28") and shown(h / 1e-6 / me, "7.3e2"))
p0 = 0.6
check("基本6 確かめ α = −p0 d/ħ で縞は p0 だけ右へ", near(np.cos(pp * d - p0 * d), np.cos((pp - p0) * d)))
check("基本6 もう一歩 1.0 µs で縞の間隔 ht/(md) = 0.73 mm", shown(h * 1e-6 / (me * 1e-6) * 1e3, "0.73"))
# もう一歩：数値で放して、縞の間隔が ht/(md) に近づくことを確かめる（FFT、ħ = m = 1）
Nf = 2**15
xf = (np.arange(Nf) - Nf // 2) * 0.05
kf = 2 * pi * np.fft.fftfreq(Nf, 0.05)
psf = (lump(xf - d / 2) + lump(xf + d / 2)) / s2
tt = 60.0
pt_ = np.abs(np.fft.ifft(np.exp(-1j * kf**2 / 2 * tt) * np.fft.fft(psf))) ** 2
sp_ = 2 * pi * tt / d
zs = [xf[lo] for a_, b_ in ((0.2, 0.8), (1.2, 1.8)) for lo in [np.flatnonzero((xf > a_ * sp_) & (xf < b_ * sp_))[np.argmin(pt_[(xf > a_ * sp_) & (xf < b_ * sp_)])]]]
check("基本6 もう一歩 数値の時間発展でも、縞の切れ目の間隔はおよそ ht/(md)", abs((zs[1] - zs[0]) / sp_ - 1) < 0.02 and abs(zs[0] / (sp_ / 2) - 1) < 0.02)

# ── 基本7　位置の行列要素から、運動量の行列要素を出す ─────────────────
ph7 = lambda q: sp.sqrt(2 / L) * sp.sin(q * sp.pi * x / L)
x12 = sp.integrate(ph7(1) * x * ph7(2), (x, 0, L))
p12 = sp.integrate(ph7(1) * (-sp.I * hs) * sp.diff(ph7(2), x), (x, 0, L))
p21 = sp.integrate(ph7(2) * (-sp.I * hs) * sp.diff(ph7(1), x), (x, 0, L))
Eb = lambda q: q**2 * sp.pi**2 * hs**2 / (2 * m * L**2)
check("基本7(2) x12 = −16L/(9π²)、E1 − E2 = −3π²ħ²/(2mL²)", zero(x12 + 16 * L / (9 * sp.pi**2)) and zero(Eb(1) - Eb(2) + 3 * sp.pi**2 * hs**2 / (2 * m * L**2)))
check("基本7(2) (im/ħ)(E1 − E2)x12 = 直接の積分 = 8iħ/(3L)", zero(sp.I * m / hs * (Eb(1) - Eb(2)) * x12 - p12) and zero(p12 - 8 * sp.I * hs / (3 * L)))
u7 = sp.symbols("u", real=True)
check("基本7(2) ∫ sin u cos 2u du（0〜π）= −2/3", sp.integrate(sp.sin(u7) * sp.cos(2 * u7), (u7, 0, sp.pi)) == -sp.Rational(2, 3))
check("基本7 誤り2 p21 = p12* = −8iħ/(3L)", zero(p21 + 8 * sp.I * hs / (3 * L)))
check("基本7 誤り2 (E_k − E_j)x_jk を iħ/m で割ると (im/ħ)(E_j − E_k)x_jk（j = 1、k = 2）", zero((Eb(2) - Eb(1)) * x12 / (sp.I * hs / m) - sp.I * m / hs * (Eb(1) - Eb(2)) * x12))
q7 = 2 * sp.pi / L
f1 = sp.exp(sp.I * q7 * x) / sp.sqrt(L)
g7 = x * f1
br = sp.conjugate(f1) * sp.diff(g7, x) - sp.diff(sp.conjugate(f1), x) * g7
check("基本7(3) φ1*g′ − (φ1*)′g = (1 + 2iqx)/L", zero(br - (1 + 2 * sp.I * q7 * x) / L))
Hop = lambda F_: -(hs**2) / (2 * m) * sp.diff(F_, x, 2)
lhs = sp.integrate(sp.simplify(sp.conjugate(f1) * Hop(g7)), (x, 0, L))
mv = sp.integrate(sp.simplify(sp.conjugate(Hop(f1)) * g7), (x, 0, L))
check("基本7(3) 端の項 −iħp1/m（⟨φ1, H(xφ1)⟩ − ⟨Hφ1, xφ1⟩）", zero(lhs - mv + sp.I * hs * (hs * q7) / m))
check("基本7(3) ⟨xH⟩ − ⟨Hx⟩ = iħp1/m（正しい交換子の期待値）", zero(sp.integrate(sp.simplify(sp.conjugate(f1) * x * Hop(f1)), (x, 0, L)) - lhs - sp.I * hs * hs * q7 / m))
okk = True
for a in (1, 2, 3):
    for b in (1, 2, 3):
        ga_, gb_ = ph7(a), x * ph7(b)
        bb7 = ga_ * sp.diff(gb_, x) - sp.diff(ga_, x) * gb_
        okk &= zero(bb7.subs(x, L)) and zero(bb7.subs(x, 0))
check("基本7(3) 無限井戸では端の項が両端で0（j, k = 1〜3）", okk)
D = 60
A = np.diag(np.sqrt(np.arange(1, D)), 1).astype(complex)
Ad = A.conj().T
X = (A + Ad) / s2
P = 1j * (Ad - A) / s2
En = np.arange(D) + 0.5
check("基本7 確かめ 調和振動子：p10 = imωℓ/√2 = iħ/(√2ℓ)、どの行列要素でも成り立つ", near(P[1, 0], 1j / s2) and near(1j * 1.0 * X[1, 0], 1j / s2) and near([[1j * (En[a] - En[b]) * X[a, b] for b in range(20)] for a in range(20)], P[:20, :20]))
el7, y7 = sp.symbols("ell", positive=True), sp.symbols("y", real=True)
h0 = (sp.sqrt(sp.pi) * el7) ** sp.Rational(-1, 2) * sp.exp(-y7**2 / (2 * el7**2))
h1 = sp.sqrt(2) * y7 / el7 * h0
check("基本7 確かめ φ1 = √2(x/ℓ)φ0 は規格化、xφ0 = ℓφ1/√2、φ0′ = −(x/ℓ²)φ0 = −φ1/(√2ℓ)、積分でも p10 = iħ/(√2ℓ)",
      zero(sp.integrate(h1**2, (y7, -sp.oo, sp.oo)) - 1) and zero(y7 * h0 - el7 * h1 / sp.sqrt(2)) and zero(sp.diff(h0, y7) + y7 / el7**2 * h0)
      and zero(sp.diff(h0, y7) + h1 / (sp.sqrt(2) * el7)) and zero(sp.integrate(h1 * (-sp.I * hs) * sp.diff(h0, y7), (y7, -sp.oo, sp.oo)) - sp.I * hs / (sp.sqrt(2) * el7)))
tq = 0.37
Uq = np.diag(np.exp(-1j * En * tq))
check("基本7 もう一歩 x_jk には e^{i(Ej − Ek)t/ħ} がかかり、微分すると p_jk になる", near((Uq.conj().T @ X @ Uq)[2, 3], np.exp(1j * (En[2] - En[3]) * tq) * X[2, 3]))

# ── 基本8　途中で1回だけ、符号を変える（Δ = ħ = 1、順番は L, R）──────────
H8 = np.array([[0, -1.0], [-1.0, 0]])
Z8 = np.diag([1.0, -1.0])
U8 = lambda q: expm(-1j * H8 * q)
check("基本8 与えた式 U|L> = cos|L> + i sin|R>", all(near(U8(q) @ [1, 0], [math.cos(q), 1j * math.sin(q)]) for q in (0.2, 1.1, 2.9)))
okk = True
for q in (0.3, pi / 4, 1.9, 5.0):
    v = U8(q) @ [1, 0]
    okk &= near(np.abs(Z8 @ v) ** 2, np.abs(v) ** 2) and near(np.abs(v) ** 2, [math.cos(q) ** 2, math.sin(q) ** 2])
    okk &= near(abs(np.vdot(v, Z8 @ v)), abs(math.cos(2 * q)))
    okk &= near(Z8 @ U8(q) @ Z8, U8(-q)) and near(U8(q) @ Z8 @ v, [1, 0]) and near(abs((U8(q) @ v)[0]) ** 2, math.cos(2 * q) ** 2)
check("基本8(1)(2) 確率は同じ、ZHZ = −H、ZU(τ)Z = U(−τ)、2τ で必ず |L>、操作なしは cos²2φ", okk and near(Z8 @ H8 @ Z8, -H8))
okk = True
for q in np.linspace(pi / 4, pi / 2, 9):
    v = U8(q - pi / 4) @ Z8 @ U8(pi / 4) @ [1, 0]
    okk &= near(abs(v[0]) ** 2, math.cos(pi / 2 - q) ** 2) and near(abs(v[0]) ** 2, math.sin(q) ** 2)
check("基本8(3)・図1 τ のあとは、時刻 2τ − t の確率と同じ（折り返し）。τ で 1/2、2τ で 1 と 0", okk and near(math.cos(pi / 4) ** 2, 0.5) and near(math.cos(pi / 2) ** 2, 0))
V8, D8 = 0.010 * eV, 4.9e-5 * eV
s8 = pi * hb / V8
tmove = pi * hb / (2 * D8)
check("基本8(4) πħ/V = 2.1×10^-13 s、移りきる時間 2.1×10^-11 s、比 約1/100、Δs/ħ は 0.02 より小さい", shown(s8, "2.1e-13") and shown(tmove, "2.1e-11") and shown(s8 / tmove, "0.01") and 0.015 < D8 * s8 / hb < 0.016 and pi / 200 < 0.02)
Hv = np.array([[0, -D8], [-D8, V8]])
Zr = expm(-1j * Hv * s8 / hb)
check("基本8(4) 行き来も入れた計算で、Z との違いは 1% ほど（|L> が残る確率 0.999 以上）", abs(Zr[0, 0]) ** 2 > 0.999 and near(Zr / Zr[0, 0], Z8, 0.025))
check("基本8 確かめ φ = π/2 で cos²2φ = 1、Z は全体の符号", near(math.cos(pi) ** 2, 1) and near(Z8 @ (U8(pi / 2) @ [1, 0]), -(U8(pi / 2) @ [1, 0])))
check("基本8 確かめ U(τ)|R> = (|R> + i|L>)/√2", near(U8(pi / 4) @ [0, 1], [1j / s2, 1 / s2]) and near(U8(pi / 4) @ np.array([1, -1j]) / s2, [1, 0]))
c2 = math.cos(pi / 4) ** 2
check("基本8 誤り1 τ で測ったことにすると、2τ の左の確率は 1/2", near(c2 * c2 + (1 - c2) * (1 - c2), 0.5))
check("基本8 誤り2 2πħ/V = 4.1×10^-13 s では符号が変わらない", shown(2 * s8, "4.1e-13") and near(np.exp(-2j * pi), 1))
check("基本8 もう一歩 Δ がばらばらでも、2τ にはすべて左", all(near(np.abs(expm(-1j * H8 * q) @ Z8 @ expm(-1j * H8 * q) @ [1, 0]), [1, 0]) for q in rng.uniform(0.1, 9, 20)))

# ── 基本9　半周期あとの波の形（ħ = m = ω = 1）──────────────────────
Par = np.diag((-1.0) ** np.arange(D))
check("基本9(1) PxP = −x、PpP = −p、PaP = −a、Pa†P = −a†", near(Par @ X @ Par, -X) and near(Par @ P @ Par, -P) and near(Par @ A @ Par, -A) and near(Par @ Ad @ Par, -Ad))
from scipy.special import eval_hermite, gammaln
phi = lambda q, y: np.exp(-y * y / 2 - 0.5 * (q * math.log(2) + gammaln(q + 1) + 0.5 * math.log(pi))) * eval_hermite(q, y)
yy = np.linspace(-3, 3, 31)
check("基本9(1) 固有関数でも φ_n(−x) = (−1)^n φ_n(x)（n = 0〜8）", all(near(phi(q, -yy), (-1) ** q * phi(q, yy)) for q in range(9)))
Uh = np.exp(-1j * En * pi)
check("基本9(2) U(T/2) = −iP、U(T) = −1", near(np.diag(Uh), -1j * Par) and near(Uh * Uh, -np.ones(D)))
# (3) 図1の形の波を、固有関数で展開して時間発展させる
yg = np.linspace(-12, 12, 4801)
hy = yg[1] - yg[0]
ga = lambda y, mu, s: 0.5 * np.exp(-((y - mu) / s) ** 2 / 2) / (s * math.sqrt(2 * pi))
Pd = lambda y: ga(y, -2.2, 0.3) + ga(y, 1.4, 0.8)
check("基本9 図1 の形は面積1", near(np.sum(Pd(yg)) * hy, 1, 1e-9))
p9 = np.sqrt(Pd(yg)) * np.exp(1j * (0.7 * yg + 0.2 * yg**2))
nm = 150
B9 = np.array([phi(q, yg) for q in range(nm)])
c9 = B9 @ p9 * hy
half = (c9 * np.exp(-1j * (np.arange(nm) + 0.5) * pi)) @ B9
full = (c9 * np.exp(-1j * (np.arange(nm) + 0.5) * 2 * pi)) @ B9
check("基本9(3)・図2 図1 の波（位相もつけた）を展開して動かすと、T/2 で裏返し、T で同じ形", near(np.abs(half) ** 2, Pd(-yg), 2e-2) and near(np.abs(full) ** 2, Pd(yg), 2e-2) and near(half, -1j * (c9 @ B9)[::-1], 1e-9))
check("基本9 確かめ ωt = π で x_H = −x", near(Par @ X @ Par, X * math.cos(pi) + P * math.sin(pi)))
check("基本9(4) 古典：x0 cos π + (p0/mω) sin π = −x0", near(0.8 * math.cos(pi) + 1.7 * math.sin(pi), -0.8))
Pw = lambda y: ga(y, -1.4, 0.3) + ga(y, 2.2, 0.8)
check("基本9 誤り1 x = b の高さは、正しい図（時刻0の x = −b の値）が、誤った図の2倍以上", Pd(-2.2) > 2 * Pw(2.2))
check("基本9 誤り2 |0> の位相 e^{−i(ω/2)(T/2)} = −i", near(np.exp(-1j * 0.5 * pi), -1j))
Tr = 4 * 1.0e-3 * (1.0e-2) ** 2 / (pi * hb)
E1w = pi**2 * hb**2 / (2 * 1e-3 * 1e-4)
check("基本9 もう一歩 2πħ/E1 = 4mL²/(πħ) = 1.2×10^27 s", shown(Tr, "1.2e27") and near(2 * pi * hb / E1w / Tr, 1))

# ── 基本10　期待値がそろった3つの振動子（ℓ = ħ = ω = 1）───────────────
def ket(*pairs):
    v = np.zeros(D, complex)
    for q, c_ in pairs:
        v[q] = c_
    return v / np.linalg.norm(v)


def coh(al):
    v = np.zeros(D, complex)
    v[0] = 1
    for q in range(1, D):
        v[q] = v[q - 1] * al / math.sqrt(q)
    return v * math.exp(-abs(al) ** 2 / 2)


ev = lambda v, M_: (v.conj() @ M_ @ v).real
Nop = np.diag(np.arange(D)).astype(complex)
s3 = (ket((3, 1)), coh(math.sqrt(3)), ket((0, 1), (6, 1)))
check("基本10 与えた式 x² = (ℓ²/2)(a² + a†² + 2N + 1)", near((X @ X)[:40, :40], ((A @ A + Ad @ Ad + 2 * Nop + np.eye(D)) / 2)[:40, :40]))
check("基本10(1) ⟨N⟩ = 3、σ_n = 0、√3、3", near([ev(v, Nop) for v in s3], 3) and near([math.sqrt(max(ev(v, Nop @ Nop) - 9, 0)) for v in s3], [0, math.sqrt(3), 3], 1e-6))
ts = np.linspace(0, 2 * pi, 201)
ut = [np.exp(-1j * En * q) for q in ts]
x1 = np.array([[ev(v * q, X) for q in ut] for v in s3])
x2 = np.array([[ev(v * q, X @ X) for q in ut] for v in s3])
check("基本10(2) ⟨x⟩ = 0、√6 cos ωt、0", near(x1[0], 0) and near(x1[1], math.sqrt(6) * np.cos(ts), 1e-8) and near(x1[2], 0))
check("基本10(2) ⟨x²⟩ = 7/2、1/2 + 6cos²ωt = (6cos2ωt + 7)/2、7/2。平均はどれも 7/2", near(x2[0], 3.5) and near(x2[1], 0.5 + 6 * np.cos(ts) ** 2, 1e-7) and near(x2[1], (6 * np.cos(2 * ts) + 7) / 2, 1e-7) and near(x2[2], 3.5) and near([np.mean(q[:-1]) for q in x2], 3.5, 1e-7))
sg = np.sqrt(x2 - x1**2)
check("基本10(3)・図1 σ_x = √(7/2) ≈ 1.9、1/√2 ≈ 0.71、振幅 √6 ≈ 2.4（時間によらない）", near(sg[0], math.sqrt(3.5), 1e-7) and near(sg[1], 1 / s2, 1e-6) and near(sg[2], math.sqrt(3.5), 1e-7) and shown(math.sqrt(3.5), "1.9") and shown(1 / s2, "0.71") and shown(math.sqrt(6), "2.4"))
check("基本10(4) エネルギーはどれも 3.5ħω", near([ev(v, np.diag(En)) for v in s3], 3.5))
check("基本10 確かめ 3ħω の古典の振幅 √6 ℓ。B の ⟨x²⟩ は t = 0 で 6.5、T/4 で 0.5", near(math.sqrt(2 * 3), math.sqrt(6)) and near([x2[1][0], x2[1][50]], [6.5, 0.5], 1e-7))
check("基本10 誤り1 ⟨0|x|6⟩ = 0", near(X[0, 6], 0))
check("基本10 誤り2 時間平均の 7/2 には往復の分 3 がまざる（3.5 − 0.5）", near(np.mean(x1[1][:-1] ** 2), 3, 1e-7))
Xp = np.eye(D)
low = []
for q in range(1, 7):
    Xp = Xp @ X
    low.append(abs(Xp[0, 6]))
check("基本10 もう一歩 ⟨0|x^k|6⟩ は k = 1〜5 で0、k = 6 ではじめて0でない", near(low[:5], 0) and low[5] > 0.1)
v3 = s3[2]
yt = np.linspace(-5, 5, 41)
d6 = lambda q: np.abs(sum(v3[j] * np.exp(-1j * En[j] * q) * phi(j, yt) for j in (0, 6))) ** 2
check("基本10 もう一歩 C の確率密度は1周期に6回、同じ形にもどる（T/6 で一致、T/12 では違う）", near(d6(2 * pi / 6), d6(0)) and not near(d6(pi / 6), d6(0), 1e-3) and near(d6(0.4), d6(0.4)[::-1]))

print("すべて OK" if ok_all else "NG がある")
sys.exit(0 if ok_all else 1)
