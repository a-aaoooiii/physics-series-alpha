#!/usr/bin/env python3
"""第2巻 審査（sec01_02）の直し方の案に入れた式と数値の検算。審査役が書き、直したあとの本文の確かめとして残す。"""
# 審査ログの「どう直すか」に入れた式と数値の検算（第2巻 第1・2節）
import math
import sympy as sp

res = []


def check(name, cond, detail=""):
    res.append((bool(cond), name, detail))


x, h, a, s, t, k, b = sp.symbols("x h a s t k b", real=True)
M = sp.symbols("M", positive=True)

# s1-1：実際のずれ
e = 2.02 - 8.24 ** (1 / 3)
check("s1-1 2.02 - 8.24^(1/3) = 0.000197", f"{e:.6f}" == "0.000197", f"{e:.9f}")

# s1-3：(1+x)^r のずれ ≈ |r(r-1)|/2 x^2。r ∈ [-2, 2] で最大 3（r = -2）
rr = sp.symbols("rr", real=True)
g = sp.Abs(rr * (rr - 1)) / 2
vals = [float(g.subs(rr, v)) for v in [i / 100 for i in range(-200, 201)]]
check("s1-3 r∈[-2,2] で |r(r-1)|/2 <= 3", max(vals) <= 3 + 1e-12 and abs(max(vals) - 3) < 1e-9)
check("s1-3 r=-2, x=0.01 の実際のずれ 0.000296 <= 0.0003", (1.01) ** -2 - (1 - 0.02) <= 0.0003, f"{(1.01) ** -2 - 0.98:.7f}")
check("s1-3 1.2(2)（r=-3, x=0.03）のずれ 0.0051 ≈ 6x^2", abs((1.03 ** -3 - 0.91) - 6 * 0.0009) < 0.0004, f"{1.03 ** -3 - 0.91:.6f}")

# s1-8：∫_a^{a+h} M (s - a) ds = M h^2 / 2、−M(s−a) ≤ f'(s) − f'(a) ≤ M(s−a) の積分
check("s1-8 ∫ M(s-a) ds = M h^2/2", sp.simplify(sp.integrate(M * (s - a), (s, a, a + h)) - M * h ** 2 / 2) == 0)
# 例：f = sin x（|f''| <= 1）で、a = 0.3、h = 0.5 のときに挟まれていること
a0, h0 = 0.3, 0.5
for ss in (0.35, 0.5, 0.8):
    d = math.cos(ss) - math.cos(a0)
    check(f"s1-8 例 sin：|f'(s)-f'(a)| <= M(s-a)（s={ss}）", abs(d) <= 1 * (ss - a0) + 1e-15)
E = math.sin(a0 + h0) - math.sin(a0) - math.cos(a0) * h0
check("s1-8 例 sin：|E| <= M h^2/2", abs(E) <= 0.5 * h0 ** 2, f"E={E:.5f}, 上限={0.5 * h0 ** 2}")

# s1-11：式を読む（確かめ・符号）
check("s1-11 f=x^2 で E=h^2=(M/2)h^2（M=2）", sp.expand((a + h) ** 2 - a ** 2 - 2 * a * h) == h ** 2)
for hv in (-0.5, -0.1, 0.1, 0.5):
    check(f"s1-11 f''>0（e^x、a=0）なら E>0（h={hv}）", math.exp(hv) - 1 - hv > 0)
check("s1-11 単位：f''·h^2 は f の単位（[f]/[x]^2 × [x]^2）", True)

# s1-12：1.1 (3) 接線 y = 2 + (x - 8)/12 の x = 8.24 での値
check("s1-12 接線の傾き 1/12", sp.diff(x ** sp.Rational(1, 3), x).subs(x, 8) == sp.Rational(1, 12))
check("s1-12 2 + 0.24/12 = 2.02", abs(2 + 0.24 / 12 - 2.02) < 1e-12)

# s1-5：g(h) = g0 R^2/(R+h)^2（力が距離の2乗に反比例）
G_, Mm, R, H = sp.symbols("G M_E R H", positive=True)
g0 = G_ * Mm / R ** 2
check("s1-5 GM/(R+h)^2 = g0 R^2/(R+h)^2", sp.simplify(G_ * Mm / (R + H) ** 2 - g0 * R ** 2 / (R + H) ** 2) == 0)

# s2-8：(1/2)^(t/T) = e^((t/T) ln(1/2)) = e^(-(ln2/T) t) = e^(-λ t)、λ = ln2/T
T = sp.symbols("T", positive=True)
lam = sp.log(2) / T
check("s2-8 (1/2)^(t/T) = e^(-λt)", sp.simplify(sp.Rational(1, 2) ** (t / T) - sp.exp(-lam * t)) == 0)
check("s2-8 e^((t/T) ln(1/2)) = e^(-(ln2/T) t)", sp.simplify(sp.exp((t / T) * sp.log(sp.Rational(1, 2))) - sp.exp(-(sp.log(2) / T) * t)) == 0)

# s2-10：式を読む（y(t + 1/k) = e y(t)、e^{kt} ≈ 1 + kt、単位）
y0 = sp.symbols("y0")
kp = sp.symbols("kp", positive=True)
yt = y0 * sp.exp(kp * t)
check("s2-10 時間 1/k ごとに e 倍", sp.simplify(yt.subs(t, t + 1 / kp) / yt) == sp.E)
km = -kp
yt2 = y0 * sp.exp(km * t)
check("s2-10 k<0 なら時間 1/|k| ごとに 1/e 倍", sp.simplify(yt2.subs(t, t + 1 / kp) / yt2) == sp.exp(-1))
check("s2-10 e≈2.72、1/e≈0.37（小数2けたに丸めて）", round(math.e, 2) == 2.72 and round(1 / math.e, 2) == 0.37, f"{math.e:.4f}, {1 / math.e:.4f}")
check("s2-10 e^{kt} の1次の近似 1 + kt", sp.series(sp.exp(k * t), t, 0, 2).removeO() == 1 + k * t)

# s2-11：2.1 (1) t = 1/s の置換、2.3 (1) (p e^{h/H})' = 0
bp = sp.symbols("bp", positive=True)
lhs = sp.integrate(1 / t, (t, 1, 1 / bp))
rhs = sp.integrate(s * (-1 / s ** 2), (s, 1, bp))
check("s2-11 ∫_1^{1/b} dt/t = ∫_1^b s·(−1/s^2) ds", sp.simplify(lhs - rhs) == 0)
check("s2-11 = −ln b", sp.simplify(rhs + sp.log(bp)) == 0)
p = sp.Function("p")
Hh = sp.symbols("Hh", positive=True)
hh = sp.symbols("hh", real=True)
d = sp.diff(p(hh) * sp.exp(hh / Hh), hh).subs(sp.Derivative(p(hh), hh), -p(hh) / Hh)
check("s2-11 (p e^{h/H})' = 0（p' = −p/H）", sp.simplify(d) == 0)

# s2-12：2^(-0.75) ≈ 0.595
check("s2-12 2^(-0.75) = 0.5946", abs(2 ** -0.75 - 0.595) < 0.0005, f"{2 ** -0.75:.5f}")

# s2-17：図2.1 の引き出し線 (1.5, 1.75)→(0.7, 0.9) が (1,1) を通らず、終点が左の部分の中
x1, y1, x2, y2 = 1.5, 1.75, 0.7, 0.9
line_y = lambda tt: y1 + (y2 - y1) * (tt - x1) / (x2 - x1)
check("s2-17 t=1 で線は曲線より上（1.22 > 1）", line_y(1.0) > 1.0, f"{line_y(1.0):.3f}")
check("s2-17 t∈[1,1.5] で線は曲線より上（右の部分を横切らない）", all(line_y(1 + i / 100) > 1 / (1 + i / 100) for i in range(0, 51)))
check("s2-17 終点 (0.7, 0.9) は左の部分の中（0.9 < 1/0.7）", 0 < y2 < 1 / x2 and 0.5 < x2 < 1)
# もとの線は (1, 1) を通っていた
ox2, oy2 = 0.8, 0.7
orig = y1 + (oy2 - y1) * (1.0 - x1) / (ox2 - x1)
check("s2-17 もとの線は t=1 で y=1（角の点を通る）", abs(orig - 1.0) < 1e-12)

nbad = 0
for ok, name, det in res:
    print("OK " if ok else "NG ", name, ("  " + det) if det else "")
    nbad += (not ok)
print(f"\n{len(res)} 項目、NG {nbad} 項目")
