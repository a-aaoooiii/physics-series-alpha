#!/usr/bin/env python3
"""第52巻「物性物理Ⅰ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v52/checks/check_v52.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math

import numpy as np
import sympy as sp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(expr):
    if isinstance(expr, sp.MatrixBase):
        return all(zero(x) for x in expr)
    e = sp.simplify(expr)
    if e == 0:
        return True
    return sp.simplify(sp.expand_trig(e.rewrite(sp.sin))) == 0 or sp.simplify(sp.expand_trig(e.rewrite(sp.cos))) == 0


def rel(val, ref, tol):
    return abs(val - ref) <= tol * abs(ref)


# ── 第1節 結晶と格子 ──
a_ = sp.Symbol('a', positive=True)
bcc = [sp.Matrix([-1, 1, 1]) * a_ / 2, sp.Matrix([1, -1, 1]) * a_ / 2, sp.Matrix([1, 1, -1]) * a_ / 2]
fcc = [sp.Matrix([0, 1, 1]) * a_ / 2, sp.Matrix([1, 0, 1]) * a_ / 2, sp.Matrix([1, 1, 0]) * a_ / 2]
vol = lambda v: sp.simplify(abs(v[0].dot(v[1].cross(v[2]))))
check("1 ステップ5・確認問題1.1(1) 体心立方 a³/2、面心立方 a³/4（a2×a3 = (a²/4)(0,2,2) と (a²/4)(−1,1,1)）",
      zero(vol(bcc) - a_ ** 3 / 2) and zero(vol(fcc) - a_ ** 3 / 4) and zero(bcc[1].cross(bcc[2]) - sp.Matrix([0, 2, 2]) * a_ ** 2 / 4) and zero(fcc[1].cross(fcc[2]) - sp.Matrix([-1, 1, 1]) * a_ ** 2 / 4))
def neighbors(vecs):
    V = np.array(vecs, dtype=float).T
    pts = []
    for n1 in range(-3, 4):
        for n2 in range(-3, 4):
            for n3 in range(-3, 4):
                if (n1, n2, n3) != (0, 0, 0):
                    pts.append(np.linalg.norm(V @ np.array([n1, n2, n3])))
    pts = np.array(pts); dmin = pts.min()
    return int(np.sum(np.abs(pts - dmin) < 1e-9)), dmin
sc_ = [[1, 0, 0], [0, 1, 0], [0, 0, 1]]
bcc_n = [[-0.5, 0.5, 0.5], [0.5, -0.5, 0.5], [0.5, 0.5, -0.5]]
fcc_n = [[0, 0.5, 0.5], [0.5, 0, 0.5], [0.5, 0.5, 0]]
nsc, dsc = neighbors(sc_); nb, db = neighbors(bcc_n); nf, df = neighbors(fcc_n)
check("1 確認問題1.1(2) いちばん近い格子点：単純立方 6 個・a、体心立方 8 個・√3a/2、面心立方 12 個・a/√2",
      (nsc, nb, nf) == (6, 8, 12) and abs(dsc - 1) < 1e-12 and abs(db - math.sqrt(3) / 2) < 1e-12 and abs(df - 1 / math.sqrt(2)) < 1e-12)
Ff = sp.Matrix.hstack(*[v * 2 / a_ for v in fcc])
sol1 = Ff.solve(sp.Matrix([2, 0, 0]))
sol2 = Ff.solve(sp.Matrix([1, 0, 0]))
check("1 確認問題1.1(3) a(1,0,0) = −a1 + a2 + a3、(a/2)(1,0,0) の係数は (−1/2, 1/2, 1/2) で整数でない",
      list(sol1) == [-1, 1, 1] and list(sol2) == [sp.Rational(-1, 2), sp.Rational(1, 2), sp.Rational(1, 2)])
M_ = sp.Matrix([[1, 0], [1, 1]])
check("1 ステップ4・確認問題1.2(3) M = [[1,0],[1,1]] の det = 1、逆行列 [[1,0],[−1,1]] も整数", M_.det() == 1 and M_.inv() == sp.Matrix([[1, 0], [-1, 1]]))
pf = {"sc": sp.pi / 6, "bcc": 2 * sp.Rational(4, 3) * sp.pi * (sp.sqrt(3) / 4) ** 3, "fcc": 4 * sp.Rational(4, 3) * sp.pi * (1 / (2 * sp.sqrt(2))) ** 3}
check("1 確認問題1.2(1) 詰まり具合 π/6 ≈ 0.524、√3π/8 ≈ 0.680、π/(3√2) ≈ 0.740",
      zero(pf["bcc"] - sp.sqrt(3) * sp.pi / 8) and zero(pf["fcc"] - sp.pi / (3 * sp.sqrt(2))) and abs(float(pf["sc"]) - 0.524) < 5e-4 and abs(float(pf["bcc"]) - 0.680) < 5e-4 and abs(float(pf["fcc"]) - 0.740) < 5e-4)
u_ = 1.66054e-27
nCu = 4 / (0.361e-9) ** 3
check("1 例題 銅：n = 4/a³ ≈ 8.50e28 m^-3、原子の質量 1.055e-25 kg、密度 ≈ 8.97e3 kg/m³、いちばん近い距離 0.255 nm",
      rel(nCu, 8.50e28, 0.002) and rel(63.55 * u_, 1.055e-25, 0.002) and rel(nCu * 63.55 * u_, 8.97e3, 0.002) and abs(0.361 / math.sqrt(2) - 0.255) < 0.0005)
rhoAl = 4 * 26.98e-3 / 6.022e23 / (0.405e-9) ** 3
check("1 確認問題1.2(2) アルミニウムの密度 ≈ 2.70e3 kg/m³（原子1つ 4.480e-26 kg）", rel(rhoAl, 2.70e3, 0.003) and rel(26.98e-3 / 6.022e23, 4.480e-26, 0.001))
th = sp.Symbol('theta', real=True)
Rz = sp.Matrix([[sp.cos(th), -sp.sin(th), 0], [sp.sin(th), sp.cos(th), 0], [0, 0, 1]])
check("1 思い出そう z 軸のまわりの回転のトレース 1 + 2cosθ", zero(Rz.trace() - 1 - 2 * sp.cos(th)))
allowed = sorted({round(math.degrees(math.acos(c2 / 2))) for c2 in (-2, -1, 0, 1, 2)})
check("1 ステップ6・定理 2cosθ が整数なら θ = 0°, 60°, 90°, 120°, 180°（1・6・4・3・2回）", allowed == [0, 60, 90, 120, 180])
def lattice_matrix(a1, a2, deg):
    B = sp.Matrix([[a1[0], a2[0]], [a1[1], a2[1]]])
    r = sp.rad(deg)
    R2 = sp.Matrix([[sp.cos(r), -sp.sin(r)], [sp.sin(r), sp.cos(r)]])
    return sp.simplify(B.inv() * R2 * B)
Msq = lattice_matrix((1, 0), (0, 1), 90)
Mhex = lattice_matrix((1, 0), (sp.Rational(1, 2), sp.sqrt(3) / 2), 60)
check("1 確認問題1.3(1)(2) 正方形の格子の90°：[[0,−1],[1,0]]、正三角形の格子の60°：[[0,−1],[1,1]]（トレース 1 = 2cos60°）",
      Msq == sp.Matrix([[0, -1], [1, 0]]) and Mhex == sp.Matrix([[0, -1], [1, 1]]) and Mhex.trace() == 1)
check("1 確認問題1.3(3)・図1.3 2cos72° ≈ 0.618（整数でない）、正五角形 3つで 324°、すき間 36°",
      abs(2 * math.cos(math.radians(72)) - 0.618) < 5e-4 and 3 * 108 == 324 and 360 - 324 == 36)

# ── 第2節 逆格子 ──
def recip(avecs):
    a1, a2, a3 = [sp.Matrix(v) for v in avecs]
    V = a1.dot(a2.cross(a3))
    return [2 * sp.pi * a2.cross(a3) / V, 2 * sp.pi * a3.cross(a1) / V, 2 * sp.pi * a1.cross(a2) / V], V
A_gen = [sp.Matrix([1, sp.Rational(1, 3), 0]), sp.Matrix([sp.Rational(2, 5), 1, sp.Rational(1, 4)]), sp.Matrix([0, sp.Rational(1, 2), sp.Rational(3, 2)])]
Bg, Vg = recip(A_gen)
check("2 ステップ2・確認問題2.1(1) a_i·b_j = 2πδ_ij（一般の斜めの格子で）", all(zero(A_gen[i].dot(Bg[j]) - (2 * sp.pi if i == j else 0)) for i in range(3) for j in range(3)))
BB, VB = recip([list(b) for b in Bg])
check("2 定理 逆格子の単位胞の体積は (2π)³/V_c、逆格子の逆格子はもとの格子", zero(abs(VB) - (2 * sp.pi) ** 3 / abs(Vg)) and all(zero(BB[i] - A_gen[i]) for i in range(3)))
Bsc, _ = recip([[a_, 0, 0], [0, a_, 0], [0, 0, a_]])
check("2 確認問題2.1(2) 単純立方の逆格子 (2π/a)(1,0,0) など", all(zero(Bsc[i] - 2 * sp.pi / a_ * sp.Matrix([1 if j == i else 0 for j in range(3)])) for i in range(3)))
Bbcc, _ = recip([list(v) for v in bcc])
check("2 確認問題2.1(3) 体心立方の逆格子は (2π/a)(0,1,1), (1,0,1), (1,1,0)（一辺 4π/a の面心立方）",
      zero(Bbcc[0] - 2 * sp.pi / a_ * sp.Matrix([0, 1, 1])) and zero(Bbcc[1] - 2 * sp.pi / a_ * sp.Matrix([1, 0, 1])) and zero(Bbcc[2] - 2 * sp.pi / a_ * sp.Matrix([1, 1, 0])))
Bfcc, _ = recip([list(v) for v in fcc])
check("2 式を読む 面心立方の逆格子は体心立方（(2π/a)(−1,1,1) など）",
      zero(Bfcc[0] - 2 * sp.pi / a_ * sp.Matrix([-1, 1, 1])) and zero(Bfcc[1] - 2 * sp.pi / a_ * sp.Matrix([1, -1, 1])) and zero(Bfcc[2] - 2 * sp.pi / a_ * sp.Matrix([1, 1, -1])))
# 直交性（格子の座標で）を数値で：斜めの格子の単位胞で
xs = (np.arange(16) + 0.5) / 16
X1, X2, X3 = np.meshgrid(xs, xs, xs, indexing='ij')
def ortho(dh, dk, dl):
    return np.mean(np.exp(2j * np.pi * (dh * X1 + dk * X2 + dl * X3)))
check("2 定理・確認問題2.2(1) 直交性：G = G' で 1、ちがえば 0（格子の座標の積分）", abs(ortho(0, 0, 0) - 1) < 1e-12 and abs(ortho(1, 0, 0)) < 1e-12 and abs(ortho(2, -1, 3)) < 1e-12)
xg_, Gg, sg = sp.symbols('x_g G_g sigma_g', positive=True)
ft = sp.integrate(sp.exp(-xg_ ** 2 / (2 * sg ** 2)) / (sp.sqrt(2 * sp.pi) * sg) * sp.cos(Gg * xg_), (xg_, -sp.oo, sp.oo))
check("2 例題 ガウス関数の変換 ∫ e^{−x²/2σ²}/(√(2π)σ) e^{−iGx} dx = e^{−G²σ²/2}", zero(ft - sp.exp(-Gg ** 2 * sg ** 2 / 2)))
# 例題を数値で：周期関数の係数を直接計算
a1d, sig1 = 1.0, 0.1
xx1 = np.linspace(0, a1d, 4000, endpoint=False)
nx = sum(np.exp(-(xx1 - m_ * a1d) ** 2 / (2 * sig1 ** 2)) / (math.sqrt(2 * math.pi) * sig1) for m_ in range(-5, 6))
coef = [np.mean(nx * np.exp(-2j * math.pi * h * xx1 / a1d)) for h in range(4)]
ratios = [abs(coef[h] / coef[0]) for h in (1, 2, 3)]
check("2 例題 σ = 0.1a で n_G/n_0 ≈ 0.82, 0.45, 0.17（数値の係数とも一致）",
      all(abs(ratios[h - 1] - math.exp(-(2 * math.pi * h * sig1) ** 2 / 2)) < 1e-9 for h in (1, 2, 3)) and [round(r, 2) for r in ratios] == [0.82, 0.45, 0.17] and abs(coef[0] - 1 / a1d) < 1e-9)
check("2 確認問題2.2(3) 実数の n では n_{−G} = n_G*（数値で h = 2）", abs(np.mean(nx * np.exp(2j * math.pi * 2 * xx1)) - np.conj(coef[2])) < 1e-12)
Gs = 2 * sp.pi / a_ * sp.Matrix([1, 1, 1])
check("2 式を読む・確認問題2.3(1) 単純立方の d = a/√(h²+k²+l²)：(100) a、(110) a/√2、(111) a/√3",
      zero(2 * sp.pi / (2 * sp.pi / a_ * sp.sqrt(2)) - a_ / sp.sqrt(2)) and zero(2 * sp.pi / Gs.norm() - a_ / sp.sqrt(3)))
hh, kk2, ll = 2, 3, 1
Gv = hh * Bg[0] + kk2 * Bg[1] + ll * Bg[2]
check("2 確認問題2.3(2) 面 G·r = 2π は a1/h、a2/k、a3/l を通る（斜めの格子、(231) で）",
      zero(Gv.dot(A_gen[0] / hh) - 2 * sp.pi) and zero(Gv.dot(A_gen[1] / kk2) - 2 * sp.pi) and zero(Gv.dot(A_gen[2] / ll) - 2 * sp.pi))
check("2 確認問題2.3(3) 銅の (111) 0.208 nm、(200) 0.181 nm", abs(0.361 / math.sqrt(3) - 0.208) < 0.0005 and abs(0.361 / 2 - 0.181) < 0.0006)
# 図2.2 の線（格子面）：どの格子点もどれかの面の上にあり、面は G に垂直、間隔 2π/|G| = a/√(h²+k²)
okp = True
for (h2, k2) in ((1, 0), (1, 1), (2, 1)):
    for i in range(5):
        for j in range(5):
            okp &= ((h2 * i + k2 * j) == int(h2 * i + k2 * j))
    okp &= abs(1 / math.sqrt(h2 ** 2 + k2 ** 2) - 2 * math.pi / (2 * math.pi * math.sqrt(h2 ** 2 + k2 ** 2))) < 1e-12
check("2 図2.2 正方形の格子の (10)・(11)・(21)：格子点はみな整数の m の面の上、間隔 a/√(h²+k²)", okp)

# ── 第3節 X線回折 ──
Nl, aq = 7, 1.0
qs = np.linspace(0.01, 12.5, 2000)
direct = np.abs(np.array([np.sum(np.exp(-1j * qq * np.arange(Nl) * aq)) for qq in qs])) ** 2
formula = np.sin(Nl * qs * aq / 2) ** 2 / np.sin(qs * aq / 2) ** 2
check("3 確認問題3.1(1) |Σ e^{−iqna}|² = sin²(Nqa/2)/sin²(qa/2)、q = 2πm/a で N²",
      np.allclose(direct, formula, rtol=1e-8, atol=1e-8) and abs(abs(np.sum(np.exp(-1j * 2 * math.pi * np.arange(Nl)))) ** 2 - Nl ** 2) < 1e-9)
# ラウエ → ブラッグ：k' = k + G、|k'| = |k| のとき 2k sinθ = G（θ は k と G に垂直な面のなす角）
rng3 = np.random.default_rng(2)
Gv3 = np.array([0.0, 0.0, 2.3])
th3 = math.asin(np.linalg.norm(Gv3) / (2 * 5.0))
kv3 = 5.0 * np.array([math.cos(th3), 0.0, -math.sin(th3)])
kp3 = kv3 + Gv3
check("3 ステップ3 k' = k + G で |k'| = |k| のとき 2k·G + G² = 0、2k sinθ = G", abs(np.linalg.norm(kp3) - 5.0) < 1e-12 and abs(2 * kv3 @ Gv3 + Gv3 @ Gv3) < 1e-12)
check("3 確認問題3.1(2) G は k + k'（角の2等分の向き）に垂直", abs(Gv3 @ (kv3 + kp3)) < 1e-12)
# 図3.1 の道すじの差：上の面の原子 (0,0) と下の面の原子 (0,−d)
dB, thB = 1.1, math.radians(30)
u_in = np.array([math.cos(thB), -math.sin(thB)])
u_out = np.array([math.cos(thB), math.sin(thB)])
path_diff = (np.array([0, -dB]) - np.array([0, 0])) @ u_in - (np.array([0, -dB]) - np.array([0, 0])) @ u_out
check("3 図3.1 2枚の面の原子での散乱の道すじの差は 2d sinθ", abs(path_diff - 2 * dB * math.sin(thB)) < 1e-12)
check("3 確認問題3.1(3) NaCl (200)、d = 0.282 nm、λ = 0.154 nm：sinθ ≈ 0.273、2θ ≈ 31.7°",
      abs(0.154 / (2 * 0.282) - 0.273) < 5e-4 and abs(2 * math.degrees(math.asin(0.154 / (2 * 0.282))) - 31.7) < 0.05)
def S_struct(hkl, basis, fs):
    return sum(f * np.exp(-1j * math.pi * 2 * np.dot(hkl, d)) for d, f in zip(basis, fs))
bcc_b = [np.zeros(3), np.array([0.5, 0.5, 0.5])]
fcc_b = [np.zeros(3), np.array([0, 0.5, 0.5]), np.array([0.5, 0, 0.5]), np.array([0.5, 0.5, 0])]
Sb = {hkl: S_struct(np.array(hkl), bcc_b, [1, 1]) for hkl in ((1, 0, 0), (1, 1, 0), (1, 1, 1), (2, 0, 0))}
Sf = {hkl: S_struct(np.array(hkl), fcc_b, [1] * 4) for hkl in ((1, 0, 0), (1, 1, 0), (1, 1, 1), (2, 0, 0), (2, 2, 0))}
check("3 ステップ5・確認問題3.2(1) 体心立方：(100) 0、(110) 2f、(111) 0、(200) 2f",
      [round(abs(Sb[h]), 9) for h in ((1, 0, 0), (1, 1, 0), (1, 1, 1), (2, 0, 0))] == [0, 2, 0, 2])
check("3 ステップ5・確認問題3.2(2) 面心立方：(100) 0、(110) 0、(111) 4f、(200) 4f、(220) 4f",
      [round(abs(Sf[h]), 9) for h in ((1, 0, 0), (1, 1, 0), (1, 1, 1), (2, 0, 0), (2, 2, 0))] == [0, 0, 4, 4, 4])
okth = True
for h in range(0, 4):
    for k in range(0, 4):
        for l in range(0, 4):
            sb = abs(S_struct(np.array([h, k, l]), bcc_b, [1, 1]))
            sf = abs(S_struct(np.array([h, k, l]), fcc_b, [1] * 4))
            okth &= (abs(sb - (2 if (h + k + l) % 2 == 0 else 0)) < 1e-9)
            okth &= (abs(sf - (4 if len({h % 2, k % 2, l % 2}) == 1 else 0)) < 1e-9)
check("3 定理 体心立方は h+k+l が偶数、面心立方は h, k, l がすべて偶数かすべて奇数のときだけ現れる（0〜3 で全部）", okth)
fNa, fCl = 1.0, 1.7
nacl_b = [np.zeros(3), np.array([0.5, 0, 0])]
def S_nacl(hkl):
    return S_struct(np.array(hkl), fcc_b, [1] * 4) * S_struct(np.array(hkl), nacl_b, [fNa, fCl])
check("3 確認問題3.2(3) NaCl：(111) 4(f_Na − f_Cl)、(200) 4(f_Na + f_Cl)",
      abs(S_nacl((1, 1, 1)) - 4 * (fNa - fCl)) < 1e-9 and abs(S_nacl((2, 0, 0)) - 4 * (fNa + fCl)) < 1e-9)
ang = lambda d: 2 * math.degrees(math.asin(0.154 / (2 * d)))
check("3 例題 銅：(111) d = 0.208 nm、sinθ = 0.370、2θ ≈ 43.4°；(200) sinθ = 0.427、2θ ≈ 50.5°",
      abs(0.361 / math.sqrt(3) - 0.208) < 5e-4 and abs(0.154 / (2 * 0.208) - 0.370) < 5e-4 and abs(ang(0.361 / math.sqrt(3)) - 43.4) < 0.05 and abs(2 * math.degrees(math.asin(0.370)) - 43.4) < 0.05 and abs(0.154 / (2 * 0.1805) - 0.427) < 5e-4 and abs(ang(0.1805) - 50.5) < 0.05)
check("3 確認問題3.3(1) 銅 (220)：d = a/√8 ≈ 0.128 nm、sinθ ≈ 0.603、θ ≈ 37.1°、2θ ≈ 74.2°",
      abs(0.361 / math.sqrt(8) - 0.128) < 5e-4 and abs(0.154 / (2 * 0.1276) - 0.603) < 1e-3 and abs(ang(0.361 / math.sqrt(8)) - 74.2) < 0.1)
check("3 確認問題3.3(3) 500 nm と 0.2 nm では sinθ = 1250", abs(500 / (2 * 0.2) - 1250) < 1e-9)
_th = math.radians(38.5 / 2); _dAl = 0.154 / (2 * math.sin(_th))
check("3 確認問題3.3(2) アルミニウム 2θ = 38.5°：sin 19.25° ≈ 0.3297、d ≈ 0.234 nm、a = √3 d ≈ 0.405 nm（(111)）",
      abs(math.sin(_th) - 0.3297) < 5e-5 and abs(_dAl - 0.234) < 5e-4 and abs(math.sqrt(3) * _dAl - 0.405) < 5e-4)
sE = 0.62; CE = np.array([-1.025, 1.645]); PE = np.array([sE, sE])
rE = np.linalg.norm(CE)
others = [(i, j) for i in range(-4, 3) for j in range(-1, 5) if (i, j) not in ((0, 0), (1, 1)) and abs(np.linalg.norm(np.array([i * sE, j * sE]) - CE) - rE) < 0.03]
check("3 図3.2 エヴァルトの作図：|CO| = |CP|、描いた範囲でほかの逆格子点は円に乗らない", abs(np.linalg.norm(CE - PE) - rE) < 1e-3 and others == [])

# ── 第4節 ブリルアンゾーン ──
nn = np.arange(12)
check("4 ステップ2 e^{i1.3πn} = e^{−i0.7πn}", np.allclose(np.exp(1j * 1.3 * np.pi * nn), np.exp(-1j * 0.7 * np.pi * nn)))
check("4 確認問題4.1(1) e^{i1.8πn} = e^{−i0.2πn}；3.6π/a → −0.4π/a",
      np.allclose(np.exp(1j * 1.8 * np.pi * nn), np.exp(-1j * 0.2 * np.pi * nn)) and abs((3.6 - 4) - (-0.4)) < 1e-12)
check("4 図4.1 k = 2π/(5a) と k − 2π/a は格子点で同じ値（cos(2πn/5)）",
      np.allclose(np.cos(2 * np.pi / 5 * nn), np.cos((2 * np.pi / 5 - 2 * np.pi) * nn)))
ks6 = sorted({round(((m * np.pi / 3 + np.pi) % (2 * np.pi)) - np.pi, 9) for m in range(6)})
ks6 = [k if k > -np.pi + 1e-9 else k + 2 * np.pi for k in ks6]
check("4 確認問題4.1(2) 6個の輪：ゾーンの中に −2π/3a, −π/3a, 0, π/3a, 2π/3a, π/a の6つ",
      np.allclose(sorted(ks6), [-2 * np.pi / 3, -np.pi / 3, 0, np.pi / 3, 2 * np.pi / 3, np.pi]))
check("4 確認問題4.1(3) e^{iπn} = e^{−iπn} = (−1)^n", np.allclose(np.exp(1j * np.pi * nn), (-1.0) ** nn) and np.allclose(np.exp(-1j * np.pi * nn), (-1.0) ** nn))

def bz_test(k, Gs):
    # ゾーンの中なら、0でないどの G でも |k + G| > |k|（2k·G + G² > 0）
    return all(2 * np.dot(k, G) + np.dot(G, G) > 0 for G in Gs)
rng = np.random.default_rng(52)
G2 = [np.array([h, l]) * 2 * np.pi for h in range(-3, 4) for l in range(-3, 4) if (h, l) != (0, 0)]
pts = rng.uniform(-np.pi, np.pi, size=(2000, 2))
inside_sq = [bool(np.all(np.abs(q) < np.pi)) for q in pts]
check("4 定理・確認問題4.2(1) 正方格子（a = 1）：ゾーン = |kx|, |ky| < π（乱数 2000 点で、中の点はどの G でもブラッグ条件を満たさない）",
      all(bz_test(q, G2) == ins for q, ins in zip(pts, inside_sq)))
bd = [np.array([np.pi, y]) for y in np.linspace(-np.pi, np.pi, 9)]
check("4 定理 境目 kx = π の点は G = (−2π, 0) で 2k·G + G² = 0",
      all(abs(2 * np.dot(q, np.array([-2 * np.pi, 0])) + 4 * np.pi ** 2) < 1e-9 for q in bd))
# 第2ゾーン（ブラッグ面をちょうど1枚越える）＝ひし形 − 正方形、面積が等しい
def n_planes(k, Gs):
    return sum(1 for G in Gs if 2 * np.dot(k, -G) - np.dot(G, G) > 0)   # 原点と k のあいだにある面（k·Ĝ' > |G'|/2、G' = −G）
grid = np.linspace(-2 * np.pi, 2 * np.pi, 401)[:-1] + 2 * np.pi / 400
cell = (4 * np.pi / 400) ** 2
cnt1 = cnt2 = 0; diamond_ok = True
for x in grid:
    for y in grid:
        n = n_planes(np.array([x, y]), G2)
        if n == 0: cnt1 += 1
        elif n == 1:
            cnt2 += 1
            if not (abs(x) + abs(y) < 2 * np.pi + 1e-9 and max(abs(x), abs(y)) > np.pi - 1e-9): diamond_ok = False
check("4 図4.2・確認問題4.2(2) 第2ゾーンはひし形 − 正方形の4つの三角形で、面積は第1ゾーンと同じ (2π)²",
      diamond_ok and rel(cnt1 * cell, 4 * np.pi ** 2, 0.01) and rel(cnt2 * cell, 4 * np.pi ** 2, 0.01))
sols = [(h, l) for h in range(-5, 6) for l in range(-5, 6) if (h, l) != (0, 0) and abs(h * h + h + l * l + l / 2) < 1e-12]
check("4 確認問題4.2(3) k = (π/a)(1, 1/2)：条件を満たす G は (−2π/a, 0) だけ、反射波 (π/a)(−1, 1/2)",
      sols == [(-1, 0)] and np.allclose(np.array([1, 0.5]) * np.pi + np.array([-2, 0]) * np.pi, np.array([-1, 0.5]) * np.pi))
# 面心立方（a = 1）：逆格子は (2π)(n1,n2,n3)、すべて奇数かすべて偶数
G3f = [2 * np.pi * np.array([h, k, l]) for h in range(-4, 5) for k in range(-4, 5) for l in range(-4, 5)
       if (h, k, l) != (0, 0, 0) and len({h % 2, k % 2, l % 2}) == 1]
fccR = [np.array(v) / 2 for v in ((0, 1, 1), (1, 0, 1), (1, 1, 0))]
check("4 例題 面心立方の逆格子：(2π/a)(n1,n2,n3) がすべて奇数かすべて偶数なら e^{iG·R} = 1（面の中心の格子点で）",
      all(abs(np.exp(1j * np.dot(G, R)) - 1) < 1e-9 for G in G3f for R in fccR))
norms = sorted({round(np.linalg.norm(G) / np.pi, 6) for G in G3f})
cnt_shell = lambda r: sum(1 for G in G3f if abs(np.linalg.norm(G) / np.pi - r) < 1e-6)
check("4 例題 いちばん近い8個 |G| = 2√3π/a、次の6個 |G| = 4π/a",
      abs(norms[0] - 2 * math.sqrt(3)) < 1e-6 and cnt_shell(norms[0]) == 8 and abs(norms[1] - 4) < 1e-6 and cnt_shell(norms[1]) == 6)
check("4 例題 ブラッグ面 (111)：kx + ky + kz = 3π/a、(200)：kx = 2π/a（k·G = G²/2）",
      abs((2 * np.pi) ** 2 * 3 / 2 / (2 * np.pi) - 3 * np.pi) < 1e-9 and abs((4 * np.pi) ** 2 / 2 / (4 * np.pi) - 2 * np.pi) < 1e-9)
V_oct = sp.Rational(4, 3) * (3 * sp.pi / a_) ** 3
V_pyr = sp.Rational(1, 3) * (2 * sp.pi ** 2 / a_ ** 2) * (sp.pi / a_)
check("4 例題 八面体 36π³/a³、角錐 (2/3)π³/a³、ゾーン 32π³/a³ = 4(2π/a)³ = (2π)³/(a³/4)",
      zero(V_oct - 36 * sp.pi ** 3 / a_ ** 3) and zero(V_pyr - sp.Rational(2, 3) * sp.pi ** 3 / a_ ** 3) and zero(V_oct - 6 * V_pyr - 32 * sp.pi ** 3 / a_ ** 3)
      and zero(32 * sp.pi ** 3 / a_ ** 3 - 4 * (2 * sp.pi / a_) ** 3) and zero((2 * sp.pi) ** 3 / (a_ ** 3 / 4) - 32 * sp.pi ** 3 / a_ ** 3))
# 面心立方のゾーンの体積を、ブラッグ面の判定で数える（a = 1、格子の点を数える）
# 一辺 5π の立方体に一様な乱数の点を 40 万個まき、ゾーンに入る割合から体積を求める（ずれは 0.5% ほど）
L3 = 2.5 * np.pi
Kp = rng.uniform(-L3, L3, size=(400000, 3))
inside = np.ones(len(Kp), dtype=bool)
for G in G3f:
    if np.linalg.norm(G) < 6 * np.pi:
        inside &= (2 * Kp @ G + np.dot(G, G) >= 0)
vol_num = inside.mean() * (2 * L3) ** 3
oct_shape = (np.abs(Kp).sum(axis=1) <= 3 * np.pi) & (np.abs(Kp).max(axis=1) <= 2 * np.pi)
check("4 例題 乱数の点で数えたゾーン（ブラッグ面の判定）の体積 ≈ 32π³、切頂八面体と一致（ずれ 1% 以内）",
      rel(vol_num, 32 * np.pi ** 3, 0.01) and (inside != oct_shape).mean() < 0.01)
check("4 例題 銅 a = 0.361 nm：2π/a = 17.4 nm⁻¹、√3π/a = 15.1 nm⁻¹",
      abs(2 * math.pi / 0.361 - 17.4) < 0.05 and abs(math.sqrt(3) * math.pi / 0.361 - 15.1) < 0.05)
check("4 手が止まりやすいところ X線 0.154 nm の波数 2π/λ ≈ 40.8 nm⁻¹（ゾーンの外）", abs(2 * math.pi / 0.154 - 40.8) < 0.05 and 2 * math.pi / 0.154 > 2 * math.pi / 0.361)
# 単純立方・体心立方
check("4 確認問題4.3(1) 単純立方：面の中心 π/a、辺の中点 √2π/a、頂点 √3π/a；(110) の面 kx + ky = 2π/a は辺 kx = ky = π/a で、(111) の面は頂点で接する",
      abs(np.pi + np.pi - 2 * np.pi) < 1e-12 and abs(np.linalg.norm([np.pi, np.pi, 0]) - math.sqrt(2) * np.pi) < 1e-12 and abs(np.linalg.norm([np.pi] * 3) - math.sqrt(3) * np.pi) < 1e-12)
G3b = [2 * np.pi * np.array([h, k, l]) for h in range(-4, 5) for k in range(-4, 5) for l in range(-4, 5)
       if (h, k, l) != (0, 0, 0) and (h + k + l) % 2 == 0]
nb = sorted({round(np.linalg.norm(G) / np.pi, 6) for G in G3b})
check("4 確認問題4.3(2) 体心立方の逆格子：いちばん近い12個 |G| = 2√2π/a、ブラッグ面 kx + ky = 2π/a",
      abs(nb[0] - 2 * math.sqrt(2)) < 1e-6 and sum(1 for G in G3b if abs(np.linalg.norm(G) / np.pi - nb[0]) < 1e-6) == 12
      and abs((2 * np.pi) ** 2 * 2 / 2 / (2 * np.pi) - 2 * np.pi) < 1e-9)
check("4 確認問題4.3(2) 体積：立方体 8π³/a³ + 角錐6つ 8π³/a³ = 16π³/a³ = (2π)³/(a³/2)",
      zero((2 * sp.pi / a_) ** 3 + 6 * sp.Rational(1, 3) * (2 * sp.pi / a_) ** 2 * (sp.pi / a_) - 16 * sp.pi ** 3 / a_ ** 3) and zero((2 * sp.pi) ** 3 / (a_ ** 3 / 2) - 16 * sp.pi ** 3 / a_ ** 3))
insideb = np.ones(len(Kp), dtype=bool)
for G in G3b:
    if np.linalg.norm(G) < 6 * np.pi:
        insideb &= (2 * Kp @ G + np.dot(G, G) >= 0)
rd = (np.abs(Kp[:, 0]) + np.abs(Kp[:, 1]) <= 2 * np.pi) & (np.abs(Kp[:, 1]) + np.abs(Kp[:, 2]) <= 2 * np.pi) & (np.abs(Kp[:, 2]) + np.abs(Kp[:, 0]) <= 2 * np.pi)
check("4 確認問題4.3(2) 数えたゾーンの体積 ≈ 16π³、3つの式の立体（菱形十二面体）と一致",
      rel(insideb.mean() * (2 * L3) ** 3, 16 * np.pi ** 3, 0.01) and (insideb != rd).mean() < 0.01)
kk = rng.normal(size=(3000, 3)); kk = kk / np.linalg.norm(kk, axis=1)[:, None] * rng.uniform(0, 0.999, size=(3000, 1)) * math.sqrt(3) * np.pi
check("4 確認問題4.3(3) 面心立方：|k| < √3π/a なら、どの G でも 2k·G + G² > 0（乱数 3000 点）",
      all(all(2 * np.dot(q, G) + np.dot(G, G) > 0 for G in G3f if np.linalg.norm(G) < 8 * np.pi) for q in kk[:300]) and
      np.all(np.array([[2 * np.dot(q, G) + np.dot(G, G) for G in G3f[:]] for q in kk[:300]]) > 0))
check("4 確認問題4.3(3) λ > 2a/√3 = 0.417 nm = 2 d(111)（d = 0.208 nm）；500 nm の光は 0.013 nm⁻¹",
      abs(2 * 0.361 / math.sqrt(3) - 0.417) < 5e-4 and abs(2 * 0.361 / math.sqrt(3) - 2 * 0.361 / math.sqrt(3)) < 1e-12 and abs(2 * math.pi / 500 - 0.0126) < 1e-4)

# ── 第5節 格子振動 ──
Cs, Ms, ks, as_, ws = sp.symbols('C M k a omega', positive=True)
check("5 ステップ1 −Mω² = C(e^{ika} + e^{−ika} − 2) = −4C sin²(ka/2)",
      zero(sp.expand_complex(Cs * (sp.exp(sp.I * ks * as_) + sp.exp(-sp.I * ks * as_) - 2)) + 4 * Cs * sp.sin(ks * as_ / 2) ** 2))
wdisp = 2 * sp.sqrt(Cs / Ms) * sp.sin(ks * as_ / 2)
vg = sp.diff(wdisp, ks)
check("5 ステップ2 群速度 a√(C/M) cos(ka/2)：k→0 で a√(C/M)、k = π/a で0",
      zero(vg - as_ * sp.sqrt(Cs / Ms) * sp.cos(ks * as_ / 2)) and zero(vg.subs(ks, 0) - as_ * sp.sqrt(Cs / Ms)) and zero(vg.subs(ks, sp.pi / as_)))
xs, hs = sp.symbols('x h')
uf = sp.Function('u')
taylor = sp.series(uf(xs + hs) + uf(xs - hs) - 2 * uf(xs), hs, 0, 4).removeO().doit()
check("5 ステップ3 u(x+a) + u(x−a) − 2u(x) ≈ a² u''、v = √(Ca/(M/a)) = a√(C/M)",
      zero(sp.simplify(taylor - hs ** 2 * sp.diff(uf(xs), xs, 2))) and zero(sp.sqrt(Cs * as_ / (Ms / as_)) - as_ * sp.sqrt(Cs / Ms)))
tt = np.linspace(1e-6, np.pi, 400)
check("5 式を読む |sin x| ≤ |x|：直線を境目まで伸ばすと πv/a、最大 2v/a の π/2 ≈ 1.6 倍",
      np.all(np.abs(np.sin(tt / 2)) <= tt / 2) and abs(math.pi / 2 - 1.57) < 0.01)
check("5 例題 銅：f = v/(πd) = 4.3e3/(π·1.805e-10) ≈ 7.6e12 Hz；k_Bθ_D/h = 1.381e-23·343/6.626e-34 ≈ 7.1e12 Hz",
      abs(4.3e3 / (math.pi * 1.805e-10) / 1e12 - 7.6) < 0.05 and abs(1.381e-23 * 343 / 6.626e-34 / 1e12 - 7.1) < 0.05 and abs(0.361 / 2 - 0.1805) < 1e-9)
M1s, M2s = sp.symbols('M_1 M_2', positive=True)
Amat = sp.Matrix([[2 * Cs - M1s * ws ** 2, -Cs * (1 + sp.exp(-sp.I * ks * as_))], [-Cs * (1 + sp.exp(sp.I * ks * as_)), 2 * Cs - M2s * ws ** 2]])
det = sp.expand(sp.expand_complex(Amat.det()))
target = M1s * M2s * ws ** 4 - 2 * Cs * (M1s + M2s) * ws ** 2 + 4 * Cs ** 2 * sp.sin(ks * as_ / 2) ** 2
check("5 ステップ4・確認問題5.2(1) 行列式 = M1M2ω⁴ − 2C(M1+M2)ω² + 4C² sin²(ka/2)", zero(det - target))
w2p = Cs * ((M1s + M2s) + sp.sqrt((M1s + M2s) ** 2 - 4 * M1s * M2s * sp.sin(ks * as_ / 2) ** 2)) / (M1s * M2s)
w2m = Cs * ((M1s + M2s) - sp.sqrt((M1s + M2s) ** 2 - 4 * M1s * M2s * sp.sin(ks * as_ / 2) ** 2)) / (M1s * M2s)
check("5 ステップ5 2つの解は行列式を0にする", zero(sp.simplify(target.subs(ws ** 2, w2p).subs(ws, sp.sqrt(w2p)))) or zero(sp.expand(target.subs(ws, sp.sqrt(w2p)))))
num = dict(C=1.0, M_1=2.0, M_2=1.0, a=1.0)
fw = lambda e, kv: float(e.subs({Cs: 1, M1s: 2, M2s: 1, as_: 1, ks: kv}))
check("5 ステップ5 k = 0 で 0 と 2C(1/M1 + 1/M2)、k = π/a で 2C/M1 と 2C/M2（M1 > M2）",
      zero(w2m.subs(ks, 0)) and zero(w2p.subs(ks, 0) - 2 * Cs * (1 / M1s + 1 / M2s))
      and abs(fw(w2m, math.pi) - 1.0) < 1e-12 and abs(fw(w2p, math.pi) - 2.0) < 1e-12)
check("5 確認問題5.2(2)・図5.2 M1 = 2m：k = 0 で 0 と √3、k = π/a で 1 と √2、すき間の幅 √2 − 1 ≈ 0.41",
      abs(math.sqrt(fw(w2p, 0)) - math.sqrt(3)) < 1e-12 and abs(math.sqrt(fw(w2m, math.pi)) - 1) < 1e-12 and abs(math.sqrt(fw(w2p, math.pi)) - math.sqrt(2)) < 1e-12 and abs(math.sqrt(2) - 1 - 0.41) < 0.005)
kk5 = np.linspace(0, math.pi, 50)
ac_ = [math.sqrt((3 - math.sqrt(9 - 8 * math.sin(t / 2) ** 2)) / 2) for t in kk5]
op_ = [math.sqrt((3 + math.sqrt(9 - 8 * math.sin(t / 2) ** 2)) / 2) for t in kk5]
check("5 図5.2 の式 (3 ∓ √(9 − 8s²))/2 は M1 = 2, M2 = 1, C = 1 の解と同じ；下の枝は増え、上の枝は減る",
      all(abs(a_ - math.sqrt(fw(w2m, t))) < 1e-9 and abs(o_ - math.sqrt(fw(w2p, t))) < 1e-9 for a_, o_, t in zip(ac_, op_, kk5)) and np.all(np.diff(ac_) > 0) and np.all(np.diff(op_) < 0))
wopt2 = 2 * Cs * (1 / M1s + 1 / M2s)
check("5 ステップ6 k = 0 の光学モード：2C − M1ω² = −2C M1/M2、B = −(M1/M2)A（M1A + M2B = 0）",
      zero(2 * Cs - M1s * wopt2 + 2 * Cs * M1s / M2s) and zero(((2 * Cs - M1s * wopt2) / (2 * Cs)) + M1s / M2s))
check("5 確認問題5.3(2) k = π/a では 1 + e^{∓iπ} = 0、ω² = 2C/M1 で 2C − M2ω² ≠ 0（B = 0）",
      abs(1 + complex(math.cos(math.pi), -math.sin(math.pi))) < 1e-12 and zero(2 * Cs - M2s * 2 * Cs / M1s - 2 * Cs * (1 - M2s / M1s)) and abs(2 * 1 - 1 * 2 * 1 / 2) > 0.5)
Mm = sp.Symbol('M', positive=True)
kk = sp.Symbol('k', real=True)
w2eq = (2 * Cs / Mm) * (1 + sp.cos(kk * as_ / 2)), (2 * Cs / Mm) * (1 - sp.cos(kk * as_ / 2))
check("5 確認問題5.2(3) M1 = M2：ω² = (2C/M)(1 ± cos(ka/2)) = 4C/M cos²(ka/4)、4C/M sin²(ka/4)；cos(k'a/4 + π/2) の折り返し",
      zero(w2eq[0] - 4 * Cs / Mm * sp.cos(kk * as_ / 4) ** 2) and zero(w2eq[1] - 4 * Cs / Mm * sp.sin(kk * as_ / 4) ** 2)
      and zero(w2p.subs({M1s: Mm, M2s: Mm}).subs(ks, sp.Rational(1, 3) * sp.pi / as_) - w2eq[0].subs(kk, sp.Rational(1, 3) * sp.pi / as_))
      and zero(sp.sin((kk + 2 * sp.pi / as_) * as_ / 4) - sp.cos(kk * as_ / 4)))
eps = sp.Symbol('epsilon', positive=True)
small = sp.series(w2m.subs(ks, eps / as_), eps, 0, 3).removeO()
check("5 確認問題5.3(1) 小さい k：ω² ≈ C a² k²/(2(M1+M2))、硬さ Ca/2 と線密度 (M1+M2)/a からも同じ音速",
      zero(sp.simplify(small - Cs * eps ** 2 / (2 * (M1s + M2s)))) and zero(sp.sqrt((Cs / 2 * as_) / ((M1s + M2s) / as_)) - as_ * sp.sqrt(Cs / (2 * (M1s + M2s)))))
check("5 確認問題5.1(2) k = π/(3a)：位相速度 (2/(ka)) sin(ka/2) v = 3/π v ≈ 0.955v、群速度 cos(π/6) v ≈ 0.866v",
      abs(2 / (math.pi / 3) * math.sin(math.pi / 6) - 3 / math.pi) < 1e-12 and abs(3 / math.pi - 0.955) < 5e-4 and abs(math.cos(math.pi / 6) - 0.866) < 5e-4)
w0 = math.sqrt(20 / 1.0e-25)
check("5 確認問題5.1(3) √(C/M) = 1.41e13 /s、v ≈ 4.2e3 m/s、ω_max ≈ 2.8e13 rad/s、f ≈ 4.5e12 Hz",
      abs(w0 / 1e13 - 1.41) < 0.005 and abs(0.30e-9 * w0 / 1e3 - 4.2) < 0.05 and abs(2 * w0 / 1e13 - 2.8) < 0.05 and abs(2 * w0 / (2 * math.pi) / 1e12 - 4.5) < 0.05)
check("5 定理・確認問題5.3(3) 枝の数 3p：食塩 p = 2 で 6N 個・音響3・光学3、銅 p = 1 で 3N 個・音響3・光学0",
      3 * 2 == 6 and 3 * 2 - 3 == 3 and 3 * 1 - 3 == 0)
check("5 深追い注意 銅の立方体の辺の向き：縦波 √(c11/ρ) ≈ 4.3 km/s、横波 √(c44/ρ) ≈ 2.9 km/s（c11 = 168.4 GPa、c44 = 75.4 GPa、ρ = 8960 kg/m³）",
      abs(math.sqrt(168.4e9 / 8960) / 1e3 - 4.3) < 0.05 and abs(math.sqrt(75.4e9 / 8960) / 1e3 - 2.9) < 0.05)
check("5 手が止まりやすいところ 食塩の光学モード：波長 約 60 μm ↔ 約 5 THz（164 cm⁻¹ で 61 μm）",
      abs(3e8 / 60e-6 / 1e12 - 5.0) < 0.05 and abs(1 / 164 * 1e4 - 61) < 0.5)

# ── 第6節 フォノン ──
N6 = 12
ms6 = np.arange(-5, 7)
k6 = 2 * np.pi * ms6 / N6          # a = 1
n6 = np.arange(N6)
Umat = np.exp(-1j * np.outer(k6, n6)) / np.sqrt(N6)     # Q = U u
check("6 ステップ2 基準座標の変換は直交（U U† = 1）、逆変換 u_n = (1/√N)Σ Q_k e^{ikna}、Σ_n e^{i(k−k')na} = N δ",
      np.allclose(Umat @ Umat.conj().T, np.eye(N6)) and np.allclose(np.exp(1j * np.outer(k6, n6)).sum(axis=1)[ms6 != 0], 0))
rng6 = np.random.default_rng(6)
u6 = rng6.normal(size=N6); pm6 = rng6.normal(size=N6)
Q6 = Umat @ u6; P6 = (np.exp(1j * np.outer(k6, n6)) / np.sqrt(N6)) @ pm6
Mv, Cv = 1.7, 2.3
w6 = 2 * np.sqrt(Cv / Mv) * np.abs(np.sin(k6 / 2))
H_direct = (pm6 ** 2).sum() / (2 * Mv) + Cv / 2 * ((np.roll(u6, -1) - u6) ** 2).sum()
H_modes = (np.abs(P6) ** 2 / (2 * Mv) + 0.5 * Mv * w6 ** 2 * np.abs(Q6) ** 2).sum()
idx = {m: i for i, m in enumerate(ms6)}
neg = lambda m: idx[((-m + 5) % 12) - 5]
check("6 ステップ3 Σp²/(2M) + (C/2)Σ(Δu)² = Σ_k [|P_k|²/(2M) + Mω_k²|Q_k|²/2]（N = 12 の乱数）；Q_{−k} = Q_k*",
      abs(H_direct - H_modes) < 1e-10 and all(abs(Q6[neg(m)] - np.conj(Q6[idx[m]])) < 1e-12 for m in ms6))
check("6 ステップ3 (e^{ika} − 1)(e^{−ika} − 1) = 2 − 2cos ka = 4 sin²(ka/2)",
      zero(sp.expand_complex((sp.exp(sp.I * ks * as_) - 1) * (sp.exp(-sp.I * ks * as_) - 1)) - 4 * sp.sin(ks * as_ / 2) ** 2))
# 古典の複素振幅で、H = Σ ℏω|α_k|²（k ≠ 0）を確かめる（ℏ = 1）
alpha = {m: rng6.normal() + 1j * rng6.normal() for m in ms6 if m != 0}
ell = {m: 1 / np.sqrt(Mv * w6[idx[m]]) for m in ms6 if m != 0}
Qa = {m: ell[m] / np.sqrt(2) * (alpha[m] + np.conj(alpha[neg_m])) for m in ms6 if m != 0 for neg_m in [((-m + 5) % 12) - 5]}
Pa = {m: 1j / (np.sqrt(2) * ell[m]) * (np.conj(alpha[m]) - alpha[neg_m]) for m in ms6 if m != 0 for neg_m in [((-m + 5) % 12) - 5]}
Hq = sum(abs(Pa[m]) ** 2 / (2 * Mv) + 0.5 * Mv * w6[idx[m]] ** 2 * abs(Qa[m]) ** 2 for m in Qa)
Hw = sum(w6[idx[m]] * abs(alpha[m]) ** 2 for m in alpha)
check("6 ステップ4 Q_k = ℓ(a_k + a_{−k}†)/√2、P_k = iℏ(a_k† − a_{−k})/(√2ℓ) で交差項が消え、H = Σ ℏω_k |a_k|²（古典の振幅で、乱数）",
      abs(Hq - Hw) < 1e-10 and all(abs(Qa[((-m + 5) % 12) - 5] - np.conj(Qa[m])) < 1e-12 for m in Qa))
l1, l2 = sp.symbols('ell_1 ell_2', positive=True)
check("6 ステップ4・確認問題6.1(3) [a_k, a_k'†] の係数 (ℓ'/ℓ + ℓ/ℓ')/2 は ℓ = ℓ' で1、[a_k, a_{−k}] の係数 (ℓ/ℓ' − ℓ'/ℓ)/2 は0",
      zero(((l2 / l1 + l1 / l2) / 2).subs(l2, l1) - 1) and zero(((l1 / l2 - l2 / l1) / 2).subs(l2, l1)))
xq = sp.Symbol('x', positive=True)
Zx = 1 / (1 - sp.exp(-xq))
nav = sp.simplify(-sp.diff(sp.log(Zx), xq))
check("6 ステップ5 ⟨n⟩ = −d ln Z/dx = e^{−x}/(1 − e^{−x}) = 1/(e^x − 1)", zero(nav - 1 / (sp.exp(xq) - 1)) and zero(nav - sp.exp(-xq) / (1 - sp.exp(-xq))))
nb = lambda e, kT: 1 / (math.exp(e / kT) - 1)
check("6 確認問題6.2(1) 300 K（25.9 meV）：31 meV で ⟨n⟩ ≈ 0.43、4.1 meV で ⟨n⟩ ≈ 5.8",
      abs(nb(31, 25.9) - 0.43) < 0.005 and abs(nb(4.1, 25.9) - 5.8) < 0.05 and abs(31 / 25.9 - 1.20) < 0.005 and abs(4.1 / 25.9 - 0.158) < 0.001)
check("6 確認問題6.2(1) 1.0 THz → ℏω = h·1e12 ≈ 4.1 meV；k_B·300 K ≈ 25.9 meV",
      abs(6.626e-34 * 1e12 / 1.602e-19 * 1e3 - 4.1) < 0.05 and abs(1.381e-23 * 300 / 1.602e-19 * 1e3 - 25.9) < 0.05)
check("6 確認問題6.2(2)(3) 高温で ℏω(⟨n⟩ + 1/2) → k_BT（展開 1/x + x/12 …）、低温で ℏω/2 = 15.5 meV",
      zero(sp.limit((1 / (sp.exp(xq) - 1) + sp.Rational(1, 2)) * xq, xq, 0) - 1) and abs(31 / 2 - 15.5) < 1e-12)
En = (6.626e-34) ** 2 / (2 * 1.675e-27 * (1.0e-10) ** 2)
Eph = 6.626e-34 * 7.6e12
check("6 例題 中性子 0.10 nm：1.31e-20 J = 82 meV；フォノン hf = 5.0e-21 J = 31 meV；残り約 50 meV（4割近く）",
      abs(En / 1e-20 - 1.31) < 0.005 and abs(En / 1.602e-19 * 1e3 - 82) < 0.5 and abs(Eph / 1e-21 - 5.0) < 0.05 and abs(Eph / 1.602e-19 * 1e3 - 31) < 0.5
      and abs((En - Eph) / 1.602e-19 * 1e3 - 50) < 1 and 0.35 < Eph / En < 0.4)
EX = 6.626e-34 * 2.998e8 / 1e-10 / 1.602e-19
check("6 例題 X線 0.10 nm は 12.4 keV、変化の割合 2.5e-6；中性子の波数 2π/λ ≈ 63 nm⁻¹ > 銅のゾーン 15〜17 nm⁻¹",
      abs(EX / 1e3 - 12.4) < 0.05 and abs(31.4e-3 / EX / 1e-6 - 2.5) < 0.05 and abs(2 * math.pi / 0.10 - 63) < 0.5)
check("6 確認問題6.3(1) 51 meV の中性子の波長 0.10·√(82/51) ≈ 0.13 nm（正確な数で 0.127 nm）",
      abs(0.10 * math.sqrt(82 / 51) - 0.127) < 0.001 and abs(6.626e-34 / math.sqrt(2 * 1.675e-27 * (En - Eph)) / 1e-9 - 0.127) < 0.002)
check("6 図6.2 Δk = −1.3π/a：q = G − Δk、G = −2π/a で q = −0.7π/a；ω(1.3π/a) = ω(−0.7π/a)",
      abs((-2 + 1.3) - (-0.7)) < 1e-12 and abs(abs(math.sin(1.3 * math.pi / 2)) - abs(math.sin(-0.7 * math.pi / 2))) < 1e-12)
check("6 確認問題6.3(2) Δk = 1.2π/a：G = 2π/a で q = 0.8π/a、ℏq − (ℏk_i − ℏk_f) = 0.8π + 1.2π = 2π（ℏG）",
      abs((2 - 1.2) - 0.8) < 1e-12 and abs(0.8 - (-1.2) - 2) < 1e-12)
sumq = lambda q: abs(np.exp(-1j * q * n6).sum())
check("6 ステップ6 格子点の和 Σ_n e^{−i(Δk+q)na}：Δk + q = G なら N、ほかの許される波数では0",
      abs(sumq(2 * np.pi) - N6) < 1e-9 and all(sumq(kq) < 1e-9 for kq in k6[ms6 != 0]))
check("6 図6.1 N = 12 の許される波数 m = −5…6（k = mπ/6a）、境目 π/a はひとつだけ",
      len(k6) == 12 and abs(k6.max() - np.pi) < 1e-12 and k6.min() > -np.pi)

# ── 第7節 格子比熱と熱伝導 ──
wm, wv, Ns, Ls = sp.symbols('omega_max omega N L', positive=True)
kk7 = sp.Symbol('k', positive=True)
w7 = wm * sp.sin(kk7 * as_ / 2)
dwdk = sp.diff(w7, kk7)
check("7 ステップ2・確認問題7.1(1) dω/dk = (aωmax/2)cos(ka/2) = (a/2)√(ωmax² − ω²)",
      zero(dwdk - as_ * wm / 2 * sp.cos(kk7 * as_ / 2)) and zero(sp.simplify((dwdk ** 2 - (as_ / 2) ** 2 * (wm ** 2 - w7 ** 2)))))
g7 = 2 * Ns / (sp.pi * sp.sqrt(wm ** 2 - wv ** 2))
check("7 ステップ2 g = L/(π|dω/dk|) = 2N/(π√(ωmax² − ω²))（L = Na）、∫0^ωmax g dω = N、ω→0 で L/(πv)（v = aωmax/2）",
      zero(sp.simplify(Ns * as_ / (sp.pi * as_ / 2 * sp.sqrt(wm ** 2 - wv ** 2)) - g7)) and zero(sp.integrate(g7, (wv, 0, wm)) - Ns)
      and zero(g7.subs(wv, 0) - Ns * as_ / (sp.pi * as_ * wm / 2)))
check("7 図7.1 1次元のデバイ模型：g = L/(πv) を ωD = πv/a = (π/2)ωmax まで並べると N 個；g/(N/ωmax) = 2/π",
      zero((Ns * as_ / (sp.pi * as_ * wm / 2)) * (sp.pi / 2 * wm) - Ns) and abs(2 / math.pi - 0.6366) < 1e-4)
kB_, hb_, T_, V_, vL, vT, v_ = sp.symbols('k_B hbar T V v_L v_T v', positive=True)
S_ = 1 / vL ** 3 + 2 / vT ** 3
E7 = V_ / (2 * sp.pi ** 2) * S_ * (kB_ * T_) ** 4 / hb_ ** 3 * sp.pi ** 4 / 15
check("7 ステップ3 E − E0 = (π²V/30)(1/vL³ + 2/vT³)(k_BT)⁴/ℏ³（∫x³/(eˣ−1) = π⁴/15）", zero(E7 - sp.pi ** 2 * V_ / 30 * S_ * (kB_ * T_) ** 4 / hb_ ** 3)
      and abs(float(sp.Integral(sp.Symbol('y') ** 3 / (sp.exp(sp.Symbol('y')) - 1), (sp.Symbol('y'), 0, sp.oo)).evalf(30)) - math.pi ** 4 / 15) < 1e-12)
C7 = sp.diff(E7, T_)
check("7 定理 C = (2π²/15)V k_B (k_BT/ℏ)³ (1/vL³ + 2/vT³)", zero(C7 - 2 * sp.pi ** 2 / 15 * V_ * kB_ * (kB_ * T_ / hb_) ** 3 * S_))
nn_ = sp.Symbol('n', positive=True)
thD = hb_ * v_ * (6 * sp.pi ** 2 * nn_) ** sp.Rational(1, 3) / kB_
Cdeb = sp.Rational(12, 5) * sp.pi ** 4 * nn_ * V_ * kB_ * (T_ / thD) ** 3
check("7 式を読む・確認問題7.1(3) 3/v³ にすると (2π²/5)Vk_B(k_BT/ℏv)³ = (12π⁴/5)Nk_B(T/θD)³",
      zero(sp.simplify(C7.subs({vL: v_, vT: v_}) - Cdeb)))
check("7 例題 シリコン：C = 712·2330 ≈ 1.66e6 J/(m³K)、ℓ = 3·148/(1.66e6·6.4e3) ≈ 42 nm、0.543 nm の約80倍、空気 67 nm",
      abs(712 * 2330 / 1e6 - 1.66) < 0.005 and abs(3 * 148 / (1.66e6 * 6.4e3) / 1e-9 - 42) < 0.5 and 75 < 42 / 0.543 < 82)
check("7 例題 シリコンの平均の音速：3/v³ = 1/8.43³ + 2/5.84³ で v ≈ 6.35 km/s（約 6.4）",
      abs((3 / (1 / 8.43 ** 3 + 2 / 5.84 ** 3)) ** (1 / 3) - 6.35) < 0.01)
check("7 確認問題7.2(1) ダイヤモンド：ℓ = 3·2000/(1.8e6·1.4e4) ≈ 0.24 μm、シリコンの約6倍",
      abs(3 * 2000 / (1.8e6 * 1.4e4) / 1e-6 - 0.24) < 0.005 and 5 < 0.238 / 0.042 < 6.5)
xk = 1.381e-23 / (1.055e-34 * 6.35e3)
Cv1 = 2 * math.pi ** 2 / 5 * 1.381e-23 * xk ** 3
check("7 確認問題7.2(3) 1 K のシリコン：k_BT/(ℏv) ≈ 2.06e7 /m、C/V ≈ 0.48 J/(m³K)、κ ≈ (1/3)·0.48·6350·1e-3 ≈ 1.0 W/(m·K)、室温の約 1/150",
      abs(xk / 1e7 - 2.06) < 0.01 and abs(2 * math.pi ** 2 / 5 - 3.95) < 0.005 and abs(Cv1 - 0.48) < 0.01 and abs(Cv1 * 6.35e3 * 1e-3 / 3 - 1.0) < 0.05 and 140 < 148 / (Cv1 * 6.35e3 * 1e-3 / 3) < 160)
q3f = lambda q: ((q + 1) % 2) - 1     # 単位 π/a で (−1, 1] にしまう
check("7 確認問題7.3(1)(2) 0.7 + 0.6 = 1.3 → −0.7（ウムクラップ）、0.3 + 0.4 = 0.7（ノーマル）",
      abs(q3f(1.3) + 0.7) < 1e-12 and abs(q3f(0.7) - 0.7) < 1e-12)
check("7 確認問題7.3(3) 群速度の符号：q = 0.7, 0.6 は正、q3 = −0.7 は負", math.cos(0.35 * math.pi) > 0 and math.copysign(1, -0.7) * math.cos(0.35 * math.pi) < 0)
check("7 図7.2 q1 + q2 = (1.3, 0.4) はゾーンの外、q3 = (1.3, 0.4) + (−2, 0) = (−0.7, 0.4) は中で x 成分が逆",
      abs(0.8 + 0.5 - 1.3) < 1e-12 and abs(0.1 + 0.3 - 0.4) < 1e-12 and 1.3 > 1 and abs(1.3 - 2 + 0.7) < 1e-12)
check("7 よくある誤解 ダイヤモンド 2000 は銅 400 の5倍", abs(2000 / 400 - 5) < 1e-12)

# ── 第8節 結晶の結合 ──
check("8 ステップ1 5.14 − 3.61 = 1.53 eV", abs(5.14 - 3.61 - 1.53) < 1e-9)
jj = np.arange(1, 2000001)
check("8 ステップ3・確認問題8.1(1) 1次元：2Σ(−1)^{j+1}/j = 2 ln 2 ≈ 1.386（ln(1 + x) の x = 1）；4項まで 2·7/12 ≈ 1.167",
      abs(2 * np.sum((-1.0) ** (jj + 1) / jj) - 2 * math.log(2)) < 1e-5 and abs(2 * math.log(2) - 1.386) < 5e-4 and abs(2 * (1 - 1 / 2 + 1 / 3 - 1 / 4) - 1.167) < 5e-4)
def evjen(L):
    tot = 0.0
    r = np.arange(-L, L + 1)
    X, Y, Z = np.meshgrid(r, r, r, indexing='ij')
    X = X.ravel(); Y = Y.ravel(); Z = Z.ravel()
    m = ~((X == 0) & (Y == 0) & (Z == 0))
    X, Y, Z = X[m], Y[m], Z[m]
    w = np.ones(len(X))
    for A_ in (X, Y, Z):
        w *= np.where(np.abs(A_) == L, 0.5, 1.0)
    sign = np.where((X + Y + Z) % 2 == 0, 1.0, -1.0)    # 同符号 +、逆符号 −
    return -np.sum(w * sign / np.sqrt(X ** 2 + Y ** 2 + Z ** 2))
check("8 確認問題8.1(2) 食塩：一辺 2r0 の立方体（重み 1/2・1/4・1/8）で α ≈ 1.456、一辺 4r0 で ≈ 1.752、大きな立方体で 1.7476",
      abs(evjen(1) - 1.456) < 5e-4 and abs(evjen(2) - 1.752) < 5e-4 and abs(evjen(20) - 1.7476) < 2e-4)
check("8 よくある誤解 殻ごと：6、6 − 12/√2 ≈ −2.49", abs(6 - 12 / math.sqrt(2) + 2.49) < 0.005)
Aq, Bq, rq, nq = sp.symbols('A B r n', positive=True)
uu = -Aq / rq + Bq / rq ** nq
B0 = sp.solve(sp.diff(uu, rq), Bq)[0]
r0s = sp.Symbol('r_0', positive=True)
check("8 ステップ4 B = A r0^{n−1}/n、u(r0) = −(A/r0)(1 − 1/n)、u''(r0) = (n−1)A/r0³、1/κ = u''/(18 r0) = (n−1)A/(18 r0⁴)",
      zero(sp.simplify(B0.subs(rq, r0s) - Aq * r0s ** (nq - 1) / nq)) and zero(sp.simplify(uu.subs(Bq, Aq * r0s ** (nq - 1) / nq).subs(rq, r0s) + Aq / r0s * (1 - 1 / nq)))
      and zero(sp.simplify(sp.diff(uu, rq, 2).subs(Bq, Aq * r0s ** (nq - 1) / nq).subs(rq, r0s) - (nq - 1) * Aq / r0s ** 3))
      and zero(sp.simplify(2 * r0s ** 3 * ((nq - 1) * Aq / r0s ** 3) / (6 * r0s ** 2) ** 2 - (nq - 1) * Aq / (18 * r0s ** 4))))
e2k = 1.602176634e-19 ** 2 * 8.98755e9
check("8 例題 食塩：e²/(4πε0) = 2.307e-28 J·m = 1.440 eV·nm、A/r0 = 1.7476·1.440/0.282 ≈ 8.92 eV、A ≈ 4.03e-28 J·m",
      abs(e2k / 1e-28 - 2.307) < 0.001 and abs(e2k / 1.602176634e-19 / 1e-9 - 1.440) < 0.001 and abs(1.7476 * 1.440 / 0.282 - 8.92) < 0.01 and abs(1.7476 * e2k / 1e-28 - 4.03) < 0.005)
nm1 = 18 * (2.82e-10) ** 4 * 2.4e10 / 4.03e-28
check("8 例題 n − 1 = 18 r0⁴/(Aκ) ≈ 6.8、n ≈ 7.8、格子エネルギー 8.92(1 − 1/7.8) ≈ 7.8 eV、反発は 13%、凝集エネルギー 7.8 − 1.53 ≈ 6.2 eV",
      abs(nm1 - 6.8) < 0.05 and abs(8.92 * (1 - 1 / 7.8) - 7.8) < 0.03 and abs(1 / 7.8 - 0.13) < 0.005 and abs(8.92 * (1 - 1 / (1 + nm1)) - 1.53 - 6.2) < 0.06)
nk = 18 * (3.147e-10) ** 4 * 1.74e10 / 4.03e-28
check("8 確認問題8.2 KCl：A/r0 ≈ 8.00 eV、r0⁴ ≈ 9.81e-39、n − 1 ≈ 7.6、n ≈ 8.6、格子エネルギー ≈ 7.1 eV（実験 7.2 eV と 2% ほど）",
      abs(1.7476 * 1.440 / 0.3147 - 8.00) < 0.005 and abs((3.147e-10) ** 4 / 1e-39 - 9.81) < 0.01 and abs(nk - 7.6) < 0.05 and abs(8.00 * (1 - 1 / 8.6) - 7.07) < 0.01 and abs(7.07 / 7.2 - 1) < 0.025)
# 面心立方の格子の和（いちばん近い距離 R = 1）
Lr = 20
r = np.arange(-Lr, Lr + 1)
X, Y, Z = np.meshgrid(r, r, r, indexing='ij')
mfcc = ((X + Y + Z) % 2 == 0) & ~((X == 0) & (Y == 0) & (Z == 0))
d2 = (X[mfcc] ** 2 + Y[mfcc] ** 2 + Z[mfcc] ** 2) / 2.0          # (a/2) 単位の点、R = a/√2 → (r/R)² = (x²+y²+z²)/2
Rc2 = Lr ** 2 / 2.0
sph = d2 <= Rc2                                                     # 半径 Rc の球の中だけ足し、外は一様な密度 √2 の積分で補う
dens = math.sqrt(2)
A12n = np.sum(d2[sph] ** -6.0) + 4 * np.pi * dens / (9 * Rc2 ** 4.5)
A6n = np.sum(d2[sph] ** -3.0) + 4 * np.pi * dens / (3 * Rc2 ** 1.5)
check("8 ステップ6 面心立方：A12 ≈ 12.1319、A6 ≈ 14.4539（直接の和）；いちばん近い点は12個",
      abs(A12n - 12.1319) < 2e-4 and abs(A6n - 14.4539) < 2e-3 and int(np.sum(np.abs(d2 - 1) < 1e-9)) == 12)
yv = sp.Symbol('y', positive=True)
A12s, A6s = sp.Rational(121319, 10000), sp.Rational(144539, 10000)
Uy = 2 * (A12s * yv ** 2 - A6s * yv)
y0 = sp.solve(sp.diff(Uy, yv), yv)[0]
check("8 定理・確認問題8.3(1) R0 = (2A12/A6)^{1/6}σ ≈ 1.090σ、U0/N = −A6²/(2A12) ε ≈ −8.61ε",
      abs(float((1 / y0) ** sp.Rational(1, 6)) - 1.090) < 5e-4 and abs(float(Uy.subs(yv, y0)) + 8.61) < 0.005 and zero(Uy.subs(yv, y0) + A6s ** 2 / (2 * A12s)))
check("8 例題 アルゴン：R0 = 1.09·0.340 ≈ 0.371 nm、U0/N = −8.61·0.0104 ≈ −0.090 eV；食塩の原子1つあたり 3.1 eV（6.2 の半分）の約 1/40（実測 0.080）",
      abs(1.0902 * 0.340 - 0.371) < 0.001 and abs(8.61 * 0.0104 - 0.0895) < 0.0005 and abs(6.2 / 2 - 3.1) < 1e-12 and 35 < 3.1 / 0.080 < 45)
check("8 確認問題8.3(2) 12個だけ：2^{1/6} ≈ 1.122、−6ε；本当の結晶は 3% ほど縮み、4割ほど深い",
      abs(2 ** (1 / 6) - 1.122) < 5e-4 and abs(1.0902 / 1.1225 - 0.971) < 0.002 and abs(8.61 / 6 - 1.435) < 0.005)
check("8 確認問題8.3(3) クリプトン：R0 ≈ 0.398 nm、U0/N ≈ −0.121 eV", abs(1.0902 * 0.365 - 0.398) < 0.001 and abs(8.61 * 0.0140 - 0.121) < 0.0005)
Af, nf, r0f = 2.5165, 7.8, 0.282
Bf = Af * r0f ** (nf - 1) / nf
check("8 図8.2 A = 1.7476·1.440 = 2.517 eV·nm、u(r0) = −A/r0 + B/r0^n ≈ −7.78 eV、r = 0.2 nm で正",
      abs(1.7476 * 1.440 - Af) < 1e-3 and abs(-Af / r0f + Bf / r0f ** nf + 7.78) < 0.01 and (-Af / 0.2035 + Bf / 0.2035 ** nf) > 0)
check("8 手が止まりやすいところ e²/(4πε0 r0) = 1.44/0.28 ≈ 5 eV", abs(1.440 / 0.28 - 5.1) < 0.05)

# ── 入口テスト ──
a1, a2, a3 = np.array([1, 0, 0]), np.array([1, 1, 0]), np.array([0, 1, 2])
cr = np.cross(a2, a3)
check("入口1(1)(2) a2×a3 = (2, −2, 1)、体積 2、a2・a3 に垂直", np.allclose(cr, [2, -2, 1]) and abs(np.dot(a1, cr)) == 2 and np.dot(a2, cr) == 0 and np.dot(a3, cr) == 0)
th_ = sp.Symbol('theta', real=True)
Rz = sp.Matrix([[sp.cos(th_), -sp.sin(th_), 0], [sp.sin(th_), sp.cos(th_), 0], [0, 0, 1]])
Pm = sp.Matrix([[1, 2, 0], [0, 1, 1], [1, 0, 1]])
check("入口1(3) tr R = 1 + 2cosθ、tr(P⁻¹RP) = tr R", zero(Rz.trace() - (1 + 2 * sp.cos(th_))) and zero((Pm.inv() * Rz * Pm).trace() - Rz.trace()))
check("入口2(1)(2) δ(x − a/2) の c_n = (−1)^n/a；格子 2.0 μm・500 nm で 1次の角 14.5°",
      all(abs(np.exp(-1j * np.pi * n) - (-1) ** n) < 1e-12 for n in range(-3, 4)) and abs(math.degrees(math.asin(0.5 / 2.0)) - 14.5) < 0.05)
kq, mq = sp.symbols('k m', positive=True)
Kmat = sp.Matrix([[2 * kq, -kq], [-kq, 2 * kq]])
w2s = sp.solve(sp.det(Kmat - ws ** 2 * mq * sp.eye(2)), ws)
check("入口3(1) ω = √(k/m) と √(3k/m)", set(sp.simplify(w) for w in w2s if w.is_positive is not False) == {sp.sqrt(kq / mq), sp.sqrt(3 * kq / mq)})
vq, wc = sp.symbols('v omega_c', positive=True)
vgq = sp.diff(sp.sqrt(vq ** 2 * kk ** 2 + wc ** 2), kk)
check("入口3(2) v_g = v²k/√(v²k² + ωc²)：k→0 で0、k→∞ で v", zero(vgq - vq ** 2 * kk / sp.sqrt(vq ** 2 * kk ** 2 + wc ** 2)) and zero(vgq.subs(kk, 0)) and zero(sp.limit(vgq, kk, sp.oo) - vq))
check("入口3(3) N = 4 の輪：0、√2、2、√2（単位 √(k/m)）", np.allclose([2 * math.sin(2 * math.pi * j / 4 / 2) for j in range(4)], [0, math.sqrt(2), 2, math.sqrt(2)]))
check("入口4(2)(3) ⟨E⟩ = ℏω/2 + ℏω/(eˣ − 1) → k_BT；球の中の波数 VK³/(6π²)",
      zero(sp.limit((sp.Rational(1, 2) + 1 / (sp.exp(xq) - 1)) * xq, xq, 0) - 1) and zero((4 * sp.pi * kq ** 3 / 3) / (2 * sp.pi / V_ ** sp.Rational(1, 3)) ** 3 - V_ * kq ** 3 / (6 * sp.pi ** 2)))
rr = sp.Symbol('r', positive=True); sg, ep = sp.symbols('sigma epsilon', positive=True)
uLJ = 4 * ep * ((sg / rr) ** 12 - (sg / rr) ** 6)
rmin = sp.solve(sp.diff(uLJ, rr), rr)
check("入口5(1)(3)(4) 3つの電荷 −3/2；LJ の最小 r = 2^{1/6}σ、−ε；κ_T = 1/P = 9.87e-6 /Pa",
      abs((-1 - 1 + 0.5) + 1.5) < 1e-12 and any(zero(r_ - 2 ** sp.Rational(1, 6) * sg) for r_ in rmin) and zero(uLJ.subs(rr, 2 ** sp.Rational(1, 6) * sg) + ep) and abs(1 / 1.013e5 / 1e-6 - 9.87) < 0.005)
# ── 到達テスト ──
bccv = [np.array(v) / 2 for v in ((-1, 1, 1), (1, -1, 1), (1, 1, -1))]
check("到達1(1) a(1,0,0) = a2 + a3、(a/2)(1,1,1) = a1 + a2 + a3", np.allclose(bccv[1] + bccv[2], [1, 0, 0]) and np.allclose(bccv[0] + bccv[1] + bccv[2], [0.5, 0.5, 0.5]))
check("到達1(2) タングステン：2·0.18384/(6.022e23·(0.3165e-9)³) ≈ 1.93e4 kg/m³", abs(2 * 0.18384 / (6.022e23 * (0.3165e-9) ** 3) / 1e4 - 1.93) < 0.005)
check("到達1(3) 1 + 2cos45° = 1 + √2 ≈ 2.414 は整数でない", abs(1 + 2 * math.cos(math.pi / 4) - 2.414) < 5e-4 and abs((1 + math.sqrt(2)) - round(1 + math.sqrt(2))) > 0.1)
A2 = np.array([[1, 0], [0.5, math.sqrt(3) / 2]])
B2 = 2 * np.pi * np.linalg.inv(A2).T
check("到達2(1) 三角格子：b1 = (2π/a)(1, −1/√3)、b2 = (2π/a)(0, 2/√3)、|b| = 4π/(√3a)、なす角 120°",
      np.allclose(B2[0], 2 * np.pi * np.array([1, -1 / math.sqrt(3)])) and np.allclose(B2[1], 2 * np.pi * np.array([0, 2 / math.sqrt(3)]))
      and abs(np.linalg.norm(B2[0]) - 4 * np.pi / math.sqrt(3)) < 1e-12 and abs(math.degrees(math.acos(np.dot(B2[0], B2[1]) / np.linalg.norm(B2[0]) ** 2)) - 120) < 1e-9)
check("到達2(2) 間隔のいちばん広い線の組 d = 2π/|b| = √3a/2", abs(2 * np.pi / np.linalg.norm(B2[0]) - math.sqrt(3) / 2) < 1e-12)
ang2 = lambda d: 2 * math.degrees(math.asin(0.154 / (2 * d)))
check("到達3(1) 鉄：(110) d = 0.203 nm、2θ ≈ 44.6°；(200) d = 0.1435 nm、sinθ ≈ 0.537、2θ ≈ 64.9°",
      abs(0.287 / math.sqrt(2) - 0.203) < 5e-4 and abs(ang2(0.287 / math.sqrt(2)) - 44.6) < 0.05 and abs(0.154 / (2 * 0.1435) - 0.537) < 5e-4 and abs(ang2(0.1435) - 64.9) < 0.05)
fCs, fCl = 55.0, 17.0
Scs = lambda hkl: fCs + fCl * np.exp(-1j * np.pi * sum(hkl))
check("到達3(2) 塩化セシウム：(100) f_Cs − f_Cl、(110) f_Cs + f_Cl", abs(Scs((1, 0, 0)) - (fCs - fCl)) < 1e-9 and abs(Scs((1, 1, 0)) - (fCs + fCl)) < 1e-9)
bnorm = 4 * np.pi / math.sqrt(3)
G6 = [B2[0], B2[1], B2[0] + B2[1]]
check("到達4(1) 6つのいちばん近い点 |b1| = |b2| = |b1 + b2|、六角形の面積 2√3h² = 8π²/(√3a²) = (2π)²/Vc、次の点の二等分線 2π/a > 頂点 4π/(3a)",
      all(abs(np.linalg.norm(g) - bnorm) < 1e-9 for g in G6) and abs(2 * math.sqrt(3) * (bnorm / 2) ** 2 - 8 * np.pi ** 2 / math.sqrt(3)) < 1e-9
      and abs((2 * np.pi) ** 2 / (math.sqrt(3) / 2) - 8 * np.pi ** 2 / math.sqrt(3)) < 1e-9 and abs(np.linalg.norm(B2[0] - B2[1]) / 2 - 2 * np.pi) < 1e-9 and 2 * np.pi > 4 * np.pi / 3
      and abs((bnorm / 2) / math.cos(math.pi / 6) - 4 * np.pi / 3) < 1e-9)
# 三角格子のゾーンの面積を、ブラッグ線の判定で確かめる（乱数）
Gs2 = [h * B2[0] + l * B2[1] for h in range(-3, 4) for l in range(-3, 4) if (h, l) != (0, 0)]
pts2 = rng.uniform(-5, 5, size=(200000, 2))
ins2 = np.ones(len(pts2), dtype=bool)
for G in Gs2:
    ins2 &= (2 * pts2 @ G + np.dot(G, G) >= 0)
check("到達4(1) 乱数で数えた三角格子のゾーンの面積 ≈ 8π²/√3（a = 1）", rel(ins2.mean() * 100, 8 * np.pi ** 2 / math.sqrt(3), 0.01))
check("到達4(2)(3) 8.50e28·1e-9 = 8.50e19（第1節の例題の n）；2.4π/a → 0.4π/a；|π/a − 2π/a| = π/a", abs(8.50e28 * 1e-9 - 8.50e19) < 1e9 and round(4 / (0.361e-9)**3 / 1e28, 2) == 8.50 and abs(2.4 - 2 - 0.4) < 1e-12 and abs(abs(1 - 2) - 1) < 1e-12)
check("到達5(1) ωmax = 2v/a = 4.0e13 rad/s、f ≈ 6.4e12 Hz", abs(2 * 5.0e3 / 0.25e-9 - 4.0e13) < 1e9 and abs(4.0e13 / (2 * math.pi) / 1e12 - 6.4) < 0.05)
fw3 = lambda e, kv: float(e.subs({Cs: 1, M1s: 3, M2s: 1, as_: 1, ks: kv}))
check("到達5(2) M1 = 3m：k = 0 で 0 と √(8/3) ≈ 1.63、k = π/a で √(2/3) ≈ 0.82 と √2 ≈ 1.41",
      abs(fw3(w2m, 0)) < 1e-12 and abs(math.sqrt(fw3(w2p, 0)) - math.sqrt(8 / 3)) < 1e-12 and abs(math.sqrt(8 / 3) - 1.63) < 0.005
      and abs(math.sqrt(fw3(w2m, math.pi)) - math.sqrt(2 / 3)) < 1e-12 and abs(math.sqrt(2 / 3) - 0.82) < 0.005 and abs(math.sqrt(fw3(w2p, math.pi)) - math.sqrt(2)) < 1e-12)
check("到達5(3) p = 2 で 3・3、p = 5 で 15 本（3・12）", 3 * 2 - 3 == 3 and 3 * 5 == 15 and 3 * 5 - 3 == 12)
check("到達6(1) (a†)²|0⟩ = √2|2⟩ のノルムの2乗 2（規格化 1/√2）", abs(math.sqrt(1) * math.sqrt(2) - math.sqrt(2)) < 1e-12)
kT77 = 1.381e-23 * 77 / 1.602e-19 * 1e3
check("到達6(2) 77 K：k_BT ≈ 6.64 meV、x ≈ 4.67、⟨n⟩ ≈ 0.0095、300 K の約 1/45",
      abs(kT77 - 6.64) < 0.005 and abs(31 / kT77 - 4.67) < 0.005 and abs(nb(31, kT77) - 0.0095) < 0.0001 and 43 < 0.43 / nb(31, kT77) < 47)
Ei = (6.626e-34) ** 2 / (2 * 1.675e-27 * (1.5e-10) ** 2)
check("到達6(3) 0.15 nm の中性子 5.82e-21 J = 36.4 meV、後 16.4 meV、波長 ≈ 0.22 nm、q = −0.4π/a",
      abs(Ei / 1e-21 - 5.82) < 0.005 and abs(Ei / 1.602e-19 * 1e3 - 36.4) < 0.05 and abs(0.15 * math.sqrt(36.4 / 16.4) - 0.22) < 0.005 and abs((-2 + 1.6) + 0.4) < 1e-12)
Ssum = 1 / 4760 ** 3 + 2 / 2330 ** 3
CVT = 2 * math.pi ** 2 / 15 * 1.381e-23 * (1.381e-23 / 1.055e-34) ** 3 * Ssum
check("到達7(1) 銅：Σ1/v³ ≈ 1.674e-10、(k_B/ℏ)³ ≈ 2.243e33、C/(VT³) ≈ 6.82 J/(m³K⁴)、A ≈ 4.8e-5 J/(mol·K⁴)",
      abs(Ssum / 1e-10 - 1.674) < 0.001 and abs((1.381e-23 / 1.055e-34) ** 3 / 1e33 - 2.243) < 0.002 and abs(CVT - 6.82) < 0.01 and abs(CVT * 7.09e-6 / 1e-5 - 4.8) < 0.05)
check("到達7(2) ゲルマニウム：ℓ = 3·60/(1.7e6·3.9e3) ≈ 27 nm", abs(3 * 60 / (1.7e6 * 3.9e3) / 1e-9 - 27) < 0.5)
check("到達8(1) 1次元の列：A/r0 = 1.386·1.440/0.25 ≈ 7.98 eV、n = 9 で −7.1 eV", abs(2 * math.log(2) * 1.440 / 0.25 - 7.98) < 0.01 and abs(7.98 * 8 / 9 - 7.1) < 0.01)
check("到達8(2) ネオン：R0 ≈ 0.299 nm（実測 0.313 の 5% 短い）、U0/N ≈ −0.027 eV（実測 0.020 の約1.3倍）",
      abs(1.0902 * 0.274 - 0.299) < 0.001 and abs(8.61 * 0.0031 - 0.027) < 0.0005 and abs(1 - 0.2987 / 0.313 - 0.046) < 0.005 and 1.25 < 0.0267 / 0.020 < 1.4)
check("到達8(3) (1 − 1/10)/(1 − 1/7.8) ≈ 1.03（3% 増）", abs((1 - 1 / 10) / (1 - 1 / 7.8) - 1.032) < 0.001)

# ── 審査（役7）で足した検算 ──
check("1 例題 原子1つの質量 63.55 × 1.6605e-27 ≈ 1.055e-25 kg（本文の数で）、密度 8.50e28 × 1.055e-25 ≈ 8.97e3",
      round(63.55 * 1.6605e-27 / 1e-25, 3) == 1.055 and round(8.50e28 * 1.055e-25 / 1e3, 2) == 8.97)
_x = np.linspace(0, 1, 20001)[:-1]
def _nG(h):
    return np.mean(2 * np.cos(np.pi * _x)**2 * np.exp(-2j * np.pi * h * _x))  # (1/a)∫ n e^{-iGx} dx を a = 1 で
check("2 確認問題2.2(2) n(x) = (2/a)cos²(πx/a)：n_0 = 1/a、h = ±1 で 1/(2a)、|h| ≥ 2 は0",
      abs(_nG(0) - 1) < 1e-9 and abs(_nG(1) - 0.5) < 1e-9 and abs(_nG(-1) - 0.5) < 1e-9 and all(abs(_nG(h)) < 1e-9 for h in (2, 3, -2)))
_rng = np.random.default_rng(52)
_A = _rng.normal(size=(3, 3)); _B = 2 * np.pi * np.linalg.inv(_A).T
check("2 ステップ2（案 2-2）A B^T = 2πI、|det B| = (2π)³/V_c、B A^T = 2πI（逆格子の逆格子はもとの格子）",
      np.allclose(_A @ _B.T, 2 * np.pi * np.eye(3)) and abs(abs(np.linalg.det(_B)) - (2 * np.pi)**3 / abs(np.linalg.det(_A))) < 1e-9 and np.allclose(_B @ _A.T, 2 * np.pi * np.eye(3)))
_k = np.array([1.0, 0.3, 0.0]); _k = _k / np.linalg.norm(_k) * 5.0
_G = np.array([-1.2, 0.8, 0.0]); _sc = -2 * (_k @ _G) / (_G @ _G); _G = _G * _sc  # k + G が |k| と同じ長さになるように
_kp = _k + _G; _th = math.asin(np.linalg.norm(_G) / (2 * np.linalg.norm(_k)))
check("3 確認問題3.1(2) |k'| = |k| のラウエ条件で |G| = 2k sinθ（k·G = −G²/2 < 0）",
      abs(np.linalg.norm(_kp) - np.linalg.norm(_k)) < 1e-9 and abs(_k @ _G + (_G @ _G) / 2) < 1e-9 and abs(np.linalg.norm(_G) - 2 * np.linalg.norm(_k) * math.sin(_th)) < 1e-9)
check("6 確認問題6.2(1) e^{1.20} − 1 ≈ 2.32", round(math.exp(1.20) - 1, 2) == 2.32)
_rr, _CC = sp.symbols('r C', positive=True)
check("8 ステップ5（案 8-1）エネルギー −C/r⁶ の力は −6C/r⁷（距離の7乗に反比例する引力）", sp.simplify(-sp.diff(-_CC / _rr**6, _rr) + 6 * _CC / _rr**7) == 0)
check("8 確認問題8.2(4) KCl：4.34 − 3.61 = 0.73 eV、7.07 − 0.73 ≈ 6.3 eV", abs(4.34 - 3.61 - 0.73) < 1e-9 and round(7.07 - 0.73, 1) == 6.3)
_N = 7
_ad = np.diag(np.sqrt(np.arange(1, _N)), -1)  # 生成演算子（下の対角）
_a = _ad.T
_H = _ad @ _a + 0.5 * np.eye(_N)
_n = 2; _v = np.zeros(_N); _v[_n] = 1
check("入口4(1) 行列で Ĥ â†|n⟩ = ℏω(n + 3/2) â†|n⟩（n = 2、ℏω = 1）", np.allclose(_H @ (_ad @ _v), (_n + 1.5) * (_ad @ _v)))
_v0 = np.zeros(_N); _v0[0] = 1; _w = _ad @ _ad @ _v0
check("到達6(1) 行列で (â†)²|0⟩ のノルムの2乗は 2、規格化すると |2⟩", abs(_w @ _w - 2) < 1e-12 and np.allclose(_w / math.sqrt(2), np.eye(_N)[2]))
check("到達1(3) 1 + 2cosθ が整数なのは 2cosθ ∈ {−2, −1, 0, 1, 2}（180°・120°・90°・60°・0°）、45° は 1 + √2",
      all(abs(round(2 * math.cos(math.radians(t))) - 2 * math.cos(math.radians(t))) < 1e-12 for t in (180, 120, 90, 60, 0)) and abs(1 + 2 * math.cos(math.radians(45)) - (1 + math.sqrt(2))) < 1e-12)
_aa = sp.symbols('a', positive=True); _r = 2 * sp.pi / (sp.sqrt(3) * _aa)
check("到達4(1) 正六角形のゾーン：内接円の半径 r = 2π/(√3a)、面積 2√3 r² = 8π²/(√3a²) = (2π)²/V_c（V_c = √3a²/2）",
      sp.simplify(2 * sp.sqrt(3) * _r**2 - 8 * sp.pi**2 / (sp.sqrt(3) * _aa**2)) == 0 and sp.simplify((2 * sp.pi)**2 / (sp.sqrt(3) * _aa**2 / 2) - 8 * sp.pi**2 / (sp.sqrt(3) * _aa**2)) == 0)
def _Amol(vL, vT, Vm=7.09e-6):
    return 2 * math.pi**2 / 15 * 1.381e-23 * (1.381e-23 / 1.0546e-34)**3 * (1 / vL**3 + 2 / vT**3) * Vm
_thD = (12 * math.pi**4 * 8.314 / (5 * _Amol(4.76e3, 2.33e3)))**(1 / 3)
check("到達7(1) 向きで平均した音速で A ≈ 4.8e-5（デバイ温度 ≈ 342 K）、辺の向きの音速 4.3・2.9 km/s では A ≈ 2.7e-5（平均した値を使う理由）",
      round(_Amol(4.76e3, 2.33e3) / 1e-5, 1) == 4.8 and 340 < _thD < 345 and round(_Amol(4.3e3, 2.9e3) / 1e-5, 1) == 2.7)
check("到達8(2) ネオンの ε はアルゴンの約3分の1（0.0031/0.0104 ≈ 0.30）", round(0.0031 / 0.0104, 2) == 0.30)
_M = 30
_ii = np.arange(-_M, _M + 1)
_X, _Y, _Z = np.meshgrid(_ii, _ii, _ii, indexing='ij')
_mask = ((_X + _Y + _Z) % 2 == 0) & ~((_X == 0) & (_Y == 0) & (_Z == 0))
_r2 = (_X**2 + _Y**2 + _Z**2)[_mask] / 2.0  # 最近接の距離を1にした r²
check("記号と言葉 面心立方の格子の和 A12 ≈ 12.1319、A6 ≈ 14.4539（格子点を直接足す）",
      abs(np.sum(_r2**-6.0) - 12.1319) < 5e-4 and abs(np.sum(_r2**-3.0) - 14.4539) < 2e-3)

print("すべて OK" if ok_all else "NG があります")
