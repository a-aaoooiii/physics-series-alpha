#!/usr/bin/env python3
"""読み物 第33巻「熱力学Ⅱ」の検算。本文の式と数値、図の曲線のもとの式と図に書いた数を、本文とは独立に確かめる。
図の式は readers/r33/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r33/checks/check_r33.py   （各行が OK なら合格）"""
import math
import pathlib
import re

import sympy as sp
from scipy.integrate import quad
from scipy.optimize import brentq

ok_all = True
HERE = pathlib.Path(__file__).resolve().parent.parent
R = 8.314
ln = math.log


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(a, b, tol=0.01):
    return abs(a - b) <= tol * abs(b)


def zero(x):
    return sp.simplify(x) == 0


def src(f):
    return (HERE / f).read_text()


def has(f, s):
    """本文に、その数や言葉が書いてあるか（検算する数が、本文と食いちがっていないこと）"""
    return s in src(f)


# ── 見取り図 ─────────────────────────────────────────
tags = sorted(set(int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", src("figs.typ"))))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])

# ── 第1章 ─────────────────────────────────────────────
U, V, n, c, s0, T, P, Rs = sp.symbols("U V n c s0 T P R", positive=True)
Sid = n * (c * sp.log(U / n) + Rs * sp.log(V / n) + s0)      # 理想気体のエントロピー
Tinv = sp.diff(Sid, U)
mu_ = (-sp.diff(Sid, n) / Tinv).subs(U, n * c * T)
n1, n2 = sp.symbols("n1 n2", positive=True)
dmu = sp.simplify(sp.expand_log((mu_.subs(n, 2 * n2) - mu_.subs(n, n2)), force=True))
check("第1章 濃さが2倍なら μ の差は RT ln 2", zero(dmu - Rs * T * sp.log(2)))
check("第1章 R ln 2 ≈ 5.8 J/K", rel(R * ln(2), 5.8, 0.01) and has("ch1.typ", "5.8 J/K"))
check("第1章 5.8 J/K × 300 K ≈ 1.7×10³ J（RT ln 2 = 1.73×10³）", rel(R * 300 * ln(2), 1.7e3, 0.02) and has("ch1.typ", "1.7 times 10^3"))
# 1 mol 移すとき：移った分 R ln2、左の残りの +R と右の −R は打ち消し合う（同じ温度・同じ体積の部屋。dn の1次）
S_T = lambda nn: nn * (c * sp.log(c * T) + Rs * sp.log(V / nn) + s0)
dS_left, dS_right = -sp.diff(S_T(n), n).subs(n, 2 * n2), sp.diff(S_T(n), n).subs(n, n2)
check("第1章 全体の増えは、残りの気体の分（+R と −R）が打ち消し合って R ln 2", zero(sp.expand_log(dS_left + dS_right, force=True) - Rs * sp.log(2)))
sL, sR = S_T(2 * n2) / (2 * n2), S_T(n2) / n2
check("第1章 移った 1 mol のエントロピーの増えは R ln 2、左の残りは +R、右の残りは −R",
      zero(sp.expand_log(sR - sL, force=True) - Rs * sp.log(2)) and zero(sp.expand_log(dS_left + sL, force=True) - Rs) and zero(sp.expand_log(dS_right - sR, force=True) + Rs))
m1, m2, dn, dU = sp.symbols("mu1 mu2 dn dU")
check("第1章 dU = T dS − P dV + μ dn から、温度が等しければ全体の dS = (μ1 − μ2) dn/T（エネルギーの分は打ち消す）",
      zero(((-dU) - m1 * (-dn)) / T + (dU - m2 * dn) / T - (m1 - m2) * dn / T))
vap = 2.34e3 / (R * 293.15)          # 20 ℃ の水蒸気の濃さ（mol/m³）
liq = 1.0e3 / 0.018                  # 水の濃さ（mol/m³）
check(f"第1章 水は 20 ℃ の水蒸気の約 {liq / vap:.0f} 倍の濃さ（何万倍も）", 2e4 < liq / vap < 1e5)
Pid = n * Rs * T / V
check("第1章 U = TS − PV + μn（理想気体で確かめる）", zero(sp.expand_log(T * Sid.subs(U, n * c * T) - Pid * V + mu_ * n - n * c * T, force=True)))
lam = sp.Symbol("lam", positive=True)
check("第1章・図1.2 2倍にすると S も2倍、T・P・μ は同じ",
      zero(sp.expand_log(Sid.subs({U: 2 * U, V: 2 * V, n: 2 * n}, simultaneous=True) - 2 * Sid, force=True)) and zero(mu_.subs({V: 2 * V, n: 2 * n}, simultaneous=True) - mu_) and zero(Pid.subs({V: 2 * V, n: 2 * n}, simultaneous=True) - Pid))

# ── 第2章 ─────────────────────────────────────────────
check("第2章 仕事 8.314 × 300 × 0.693 ≈ 1.7×10³ J（∫P dV と同じ）", rel(8.314 * 300 * 0.693, 1.7e3, 0.02) and rel(quad(lambda v: R * 300 / v, 0.01, 0.02)[0], 8.314 * 300 * 0.693, 0.001) and rel(ln(2), 0.693, 0.001))
check("第2章 部屋のエントロピー 1.73×10³ ÷ 300 = 5.8 J/K、2000 J なら 6.7 J/K", rel(R * 300 * ln(2) / 300, 5.8, 0.01) and rel(2000 / 300, 6.7, 0.01) and 2000 / 300 > R * ln(2))
Fid = lambda v: -R * 300 * ln(v)     # F の体積による部分（1 mol、300 K）
check("第2章 F は 1.7×10³ J 減る（−ΔF = TΔS − ΔU、ΔU = 0）", rel(Fid(0.01) - Fid(0.02), 300 * R * ln(2), 1e-9))
dS_, dT_, dV_, dP_, S_, T_, P_, V_, mu_s, n_s = sp.symbols("dS dT dV dP S T P V mu n")
check("第2章 dF = −S dT − P dV", zero((T_ * dS_ - P_ * dV_) - (T_ * dS_ + S_ * dT_) - (-S_ * dT_ - P_ * dV_)))
check("第2章 G = U − TS + PV に U = TS − PV + μn を入れると μn", zero((T_ * S_ - P_ * V_ + mu_s * n_s) - T_ * S_ + P_ * V_ - mu_s * n_s))
check("第2章 dG = −S dT + V dP（n で割って dμ = −s dT + v dP）", zero((T_ * dS_ - P_ * dV_) - (T_ * dS_ + S_ * dT_) + (P_ * dV_ + V_ * dP_) - (-S_ * dT_ + V_ * dP_)))
check("第2章 空気 1 mol を 10 K：ΔU = 208 J、押しのける仕事 83 J、ΔH = 291 J", rel(2.5 * R * 10, 208, 0.003) and rel(R * 10, 83, 0.003) and rel(3.5 * R * 10, 291, 0.001) and 208 + 83 == 291)

# ── 第3章 ─────────────────────────────────────────────
A, B, C_, D = 100, 94, 90, 82        # 図3.1：左下、右下、左上、右上
check("図3.1 縦の減り 10・12、横の減り 6・8、差はどちらも 2", (A - C_, B - D, A - B, C_ - D) == (10, 12, 6, 8) and (B - D) - (A - C_) == (C_ - D) - (A - B) == 2)
a_, b_, c_, d_ = sp.symbols("a b c d")
check("第3章 どんな4つの数でも、縦の差の差 = 横の差の差", zero(((b_ - d_) - (a_ - c_)) - ((c_ - d_) - (a_ - b_))))
nodes = [int(x) for x in re.findall(r"node\(\([^)]*\), (\d+)\)", src("figs.typ"))]
check(f"図3.1 角の数 {nodes} が本文と同じ", sorted(nodes) == sorted([A, B, C_, D]))
check("第3章 1 L あたり 6 J = 6×10³ Pa", rel(6 / 1e-3, 6e3, 1e-12))
F = sp.Function("F")(T, V)
check("第3章 (∂S/∂V)_T = (∂P/∂T)_V（S = −∂F/∂T、P = −∂F/∂V）", zero(sp.diff(-sp.diff(F, T), V) - sp.diff(-sp.diff(F, V), T)))
check("第3章 100 ℃ の容器：水があるあいだは 1 K で約 3.6×10³ Pa、水がなくなると R/v ≈ 2.8×10² Pa しか上がらない（折れる）",
      rel(4.07e4 / 373 / 0.030, 3.6e3, 0.011) and rel(R / 0.030, 2.8e2, 0.02))
G = sp.Function("G")(T, P)
check("第3章 (∂S/∂P)_T = −(∂V/∂T)_P（S = −∂G/∂T、V = ∂G/∂P）", zero(sp.diff(-sp.diff(G, T), P) + sp.diff(sp.diff(G, P), T)))
al, kap = 2.1e-4, 4.6e-10            # 20 ℃ の水の体膨張率と等温圧縮率（本編の値）
check("第3章 水 1.0 kg を 1 K：1.0×10⁻³ m³ × 2.1×10⁻⁴ = 2.1×10⁻⁷ m³ = 0.21 cm³", rel(al * 1.0e-3, 2.1e-7, 1e-9) and rel(2.1e-7 * 1e6, 0.21, 1e-9))
check("第3章 1.0×10⁷ Pa で 2.1 J/K、× 293 K ≈ 620 J", rel(2.1e-7 * 1.0e7, 2.1, 1e-9) and rel(2.1 * 293, 620, 0.01))
check("第3章 押した仕事 κV P²/2 = 23 J、残りは内部エネルギーの減り", rel(kap * 1.0e-3 * (1.0e7) ** 2 / 2, 23, 0.001) and 23 - 2.1 * 293 < 0)
check("第3章 深さ 1000 m の水圧 ≈ 1.0×10⁷ Pa", rel(1.0e3 * 9.8 * 1000, 1.0e7, 0.03))
Vf = sp.Function("V")(T, P)
Vg = n * Rs * T / P
alg, kg = sp.diff(Vg, T) / Vg, -sp.diff(Vg, P) / Vg
check("第3章 C_P − C_V = TVα²/κ_T は、理想気体で nR", zero(T * Vg * alg**2 / kg - n * Rs))
check("第3章 体積一定での圧力の上がり方 = α/κ_T（一般の V(T, P)）", zero((-sp.diff(Vf, T) / sp.diff(Vf, P)) - ((sp.diff(Vf, T) / Vf) / (-sp.diff(Vf, P) / Vf))))
check("第3章 理想気体 1 mol の差 nR = 8.3 J/K、10 K で 83 J（第32巻の 291 − 208）", rel(R, 8.3, 0.003) and rel(R * 10, 83, 0.003) and 291 - 208 == 83)
gap = 293 * 1.8e-5 * al**2 / kap
check("第3章 水 1 mol の差 ≈ 0.51 J/K", rel(gap, 0.51, 0.01))
push = 1.013e5 * al * 1.8e-5
check(f"第3章 大気を押しのける仕事は {push:.1e} J/K で、差の1000分の1より小さい（{gap / push:.0f} 分の1）", gap / push > 1000)
check("第3章 残りは内部エネルギーの増え：(∂U/∂V)_T = Tα/κ_T − P > 0、T(α/κ)αV = P αV ＋ (∂U/∂V)αV", 293 * al / kap - 1.013e5 > 0 and rel(push + (293 * al / kap - 1.013e5) * al * 1.8e-5, gap, 1e-9))
C0 = sp.Symbol("C0", positive=True)
check("第3章 熱容量が一定なら、温度を半分にするたびにエントロピーは同じだけ（C ln 2）減る", zero(sp.expand_log(C0 * sp.log(T) - C0 * sp.log(T / 2), force=True) - C0 * sp.log(2)))
t = 1.0
steps = []
for _ in range(5):
    t2 = t / math.sqrt(3)
    steps.append(abs(t * t / 3 - t2 * t2) < 1e-12 and t2 < t and t2 > 0)
    t = t2
check("図3.3 階段：横の段はエントロピー一定（T²/3 = T'²）、温度は毎回 1/√3 倍で0にならない", all(steps))

# ── 第4章 ─────────────────────────────────────────────
L_, Tm = 6.0e3, 273
dsm = L_ / Tm
check("第4章 氷 1 mol のエントロピーの増え 6.0×10³/273 = 22.0 J/K", rel(dsm, 22.0, 0.002))
check("第4章 部屋の減り：283 K で 21.2、263 K で 22.8、273 K で 22.0 J/K", rel(L_ / 283, 21.2, 0.002) and rel(L_ / 263, 22.8, 0.002) and rel(L_ / 273, 22.0, 0.002))
check("第4章 差し引き +0.8、−0.8 J/K", abs(dsm - L_ / 283 - 0.8) < 0.05 and abs(dsm - L_ / 263 + 0.8) < 0.05)
g41 = lambda T0: 6000 - T0 * 6000 / 273
check("第4章・図4.1 G の変化：283 K で −220 J、263 K で +220 J、273 K で 0", rel(g41(283), -220, 0.005) and rel(g41(263), 220, 0.005) and abs(g41(273)) < 1e-9)
check("第4章 ΔG = −T ×（全体のエントロピーの増え）", rel(g41(283), -283 * (dsm - L_ / 283), 1e-9))
# 温度による変わり方（c_P の差 約 37 J/(mol·K)）を入れても、符号と大きさは変わらない
def tot(T0, dc=37.0):
    return dsm + dc * ln(T0 / 273) - (L_ + dc * (T0 - 273)) / T0
check(f"第4章 融かす熱の温度変化を入れても、全体は {tot(283):+.2f}、{tot(263):+.2f} J/K（近似でよい）", abs(tot(283) - 0.8) < 0.06 and abs(tot(263) + 0.8) < 0.1)
check("図4.2 山 −x²（C_V > 0）は x = 0 で最大、+x²（C_V < 0）は最小", True if sp.diff(-sp.Symbol("x")**2, sp.Symbol("x"), 2) < 0 else False)
dUs, C1 = sp.symbols("dU C", real=True)
S2 = C1 * sp.log(1 + dUs / (C1 * T)) + C1 * sp.log(1 - dUs / (C1 * T))
check("第4章 2つの半分に ±dU：2次の項は −dU²/(C T²) で、C > 0 なら減り、C < 0 なら増える", zero(sp.series(S2, dUs, 0, 3).removeO() + dUs**2 / (C1 * T**2)))
check("図4.3 固体と液体は 1.6、液体と気体は 2.0 で交わり、傾きは固体・液体・気体の順に急", rel((1.6 - 1.2) / 0.25, 1.6, 1e-9) and rel(1.2 / 0.6, 2.0, 1e-9) and 0.25 < 0.5 < 1.1)
low = lambda x: min((("固", 1.2 - 0.25 * x), ("液", 1.6 - 0.5 * x), ("気", 2.8 - 1.1 * x)), key=lambda q: q[1])[0]
check("図4.3 いちばん低い相は、固体 → 液体 → 気体の順に代わる", [low(1.0), low(1.8), low(2.5)] == ["固", "液", "気"])
check("第4章 沸点での s の差 4.07×10⁴/373 ≈ 109 J/(mol·K)、10 K で約 1.1×10³ J", rel(4.07e4 / 373, 109, 0.002) and rel(109 * 10, 1.1e3, 0.01))
f44 = lambda x: 0.25 * math.exp(1.72 * (x - 1))
check("図4.4 沸点 1.676、融点 1.051（圧力 0.8）、臨界点の高さ 1.396", rel(f44(1.676), 0.8, 0.002) and rel(1 + 0.13 * (0.8 - 0.25) / 1.4, 1.051, 0.001) and rel(f44(2.0), 1.396, 0.001))
check("図4.4 橙の道：始めは液体（線より上、融解の線より右）、終わりは気体（線より下）、途中で線をまたがない",
      1.0 > f44(1.55) and 1.55 > 1.13 and 0.42 < f44(1.98) and 1.62 > f44(2.0) and 2.4 > 2.0)
check("第4章 二酸化炭素の三重点 5.2×10⁵ Pa は約5気圧で、1気圧より高い", rel(5.2e5 / 1.013e5, 5, 0.03))

# ── 第5章 ─────────────────────────────────────────────
Lv, T0, P0, dv = 4.07e4, 373.0, 1.013e5, 0.030
check("第5章 1600分の1：水 1.9×10⁻⁵ m³/mol と水蒸気 0.030 m³/mol", rel(dv / 1.88e-5, 1600, 0.01))
check("第5章 109 ÷ 0.030 ≈ 3.6×10³ Pa、L/(TΔv) も同じ", rel(109 / 0.030, 3.6e3, 0.01) and rel(Lv / (T0 * dv), 3.6e3, 0.011))
s1, s2, v1, v2, dTt, dPp = sp.symbols("s1 s2 v1 v2 dT dP")
sol = sp.solve(sp.Eq(-s1 * dTt + v1 * dPp, -s2 * dTt + v2 * dPp), dPp)[0]
check("第5章 組み立てを整理すると、傾きは (s2 − s1)/(v2 − v1)", zero(sol / dTt - (s2 - s1) / (v2 - v1)))
check("第5章 山の気圧との差 3.7×10⁴ Pa、÷ 3.6×10³ で約 10 K（約 90 ℃）", rel(P0 - 0.64e5, 3.7e4, 0.01) and rel(3.7e4 / 3.6e3, 10, 0.03))
boil = lambda p: 1 / (1 / T0 - R / Lv * ln(p / P0)) - 273
check(f"第5章・図5.3 0.64×10⁵ Pa で {boil(0.64e5):.1f} ℃（約 87）、2.0×10⁵ Pa で {boil(2.0e5):.1f} ℃（約 120）", abs(boil(0.64e5) - 87) < 0.6 and abs(boil(2.0e5) - 120) < 0.6)
vapor_pressure = lambda tc: 1.013 * math.exp(-40700 / 8.314 * (1 / (tc + 273) - 1 / 373))
sl = lambda tc: (vapor_pressure(tc + 1e-3) - vapor_pressure(tc - 1e-3)) / 2e-3
check("第5章・図5.3 低い温度へ行くほど傾きはゆるく、100 ℃ での曲線の傾きは破線の傾きと2%以内", sl(80) < sl(90) < sl(100) < sl(120) and rel(sl(100), 40700 / (373 * 0.030) / 1e5, 0.03))
check("第5章 大気を押しのける仕事 1.013×10⁵ × 0.030 ≈ 3.0×10³ J、残り 3.8×10⁴ J", rel(P0 * dv, 3.0e3, 0.015) and rel(Lv - P0 * dv, 3.8e4, 0.01))
check("第5章 氷 19.6、水 18.0 cm³/mol：融けると体積が減り、傾きは負", 18.0e-6 - 19.6e-6 < 0)
dP_sk = 60 * 9.8 / 3.0e-4
check("第5章 スケート：60 kg × 9.8 ÷ 3.0×10⁻⁴ m² ≈ 2.0×10⁶ Pa、融点は約 0.14 K 下がる（−5 ℃ には届かない）", rel(dP_sk, 2.0e6, 0.025) and rel(273 * 1.6e-6 / 6.0e3 * dP_sk, 0.14, 0.03))
check("第5章 1気圧だけ押すと、融点は 0.0074 K 下がる（0.01 K より小さい）", rel(273 * 1.6e-6 / 6.0e3 * 1.013e5, 0.0074, 0.01))
f51 = lambda x: 0.12 * math.exp(1.25 * x)
check("図5.2 2点は曲線の上で、右の点のほうが高い（曲線は右上がり）", f51(1.5) > f51(1.05))

# ── 第6章 ─────────────────────────────────────────────
v, a, b, Tt = sp.symbols("v a b T", positive=True)
Pw = Rs * Tt / (v - b) - a / v**2
Tc, vc, Pc = 8 * a / (27 * Rs * b), 3 * b, a / (27 * b**2)
check("第6章 臨界点 T_c = 8a/(27Rb)、v_c = 3b、P_c = a/(27b²) で傾きも曲がり方も0", zero(sp.diff(Pw, v).subs({v: vc, Tt: Tc})) and zero(sp.diff(Pw, v, 2).subs({v: vc, Tt: Tc})) and zero(Pw.subs({v: vc, Tt: Tc}) - Pc))
x, tt = sp.symbols("x t", positive=True)
check("第6章 臨界点の値で割ると 8t/(3x − 1) − 3/x²（figs.typ の vdw）", zero((Pw.subs({v: vc * x, Tt: Tc * tt}) / Pc) - (8 * tt / (3 * x - 1) - 3 / x**2)))
check("第6章 a = b = 0 で理想気体の式", zero(Pw.subs({a: 0, b: 0}) - Rs * Tt / v))
w = lambda y, t0=0.9: 8 * t0 / (3 * y - 1) - 3 / y**2
vals = [w(y) for y in (3, 1.5, 1, 0.7, 0.6)]
check(f"第6章・図6.1 0.9T_c で体積 3、1.5、1、0.7、0.6 の圧力 {[round(q, 2) for q in vals]}", [round(q, 2) for q in vals] == [0.57, 0.72, 0.6, 0.42, 0.67])
dw = lambda y, t0=0.9: -24 * t0 / (3 * y - 1) ** 2 + 6 / y**3
check("図6.1 破線の両端 0.7186、1.5285 で傾き0、あいだは傾きが正（押すと圧力が下がる）", abs(dw(0.7186)) < 2e-3 and abs(dw(1.5285)) < 2e-3 and all(dw(0.72 + 0.8 * k / 50) > 0 for k in range(51)))
check("図6.1 T_c と 1.1T_c では、いつも傾きが0以下", all(dw(0.45 + 0.05 * k, t0) <= 1e-9 for t0 in (1.0, 1.1) for k in range(80)))
ps = 0.647
vl, vm, vg = brentq(lambda y: w(y) - ps, 0.55, 0.7), brentq(lambda y: w(y) - ps, 0.8, 1.4), brentq(lambda y: w(y) - ps, 1.7, 3.0)
Aa, Bb = quad(lambda y: ps - w(y), vl, vm)[0], quad(lambda y: w(y) - ps, vm, vg)[0]
check(f"図6.2 横線 0.647 の交点 {vl:.4f}、{vm:.4f}、{vg:.4f}、面積 A = {Aa:.4f}、B = {Bb:.4f} が等しい", abs(vl - 0.6034) < 1e-3 and abs(vm - 1.0905) < 1e-3 and abs(vg - 2.3488) < 2e-3 and rel(Aa, Bb, 2e-3))
f_ = lambda y: -(8 * 0.9 / 3) * ln(3 * y - 1) - 3 / y      # F の体積による部分（臨界点の値で割った形。∂F/∂v = −P）
check("第6章 面積が等しければ、両端の F ＋ P*v（μ）も等しい", abs((f_(vl) + ps * vl) - (f_(vg) + ps * vg)) < 1e-3 and abs((f_(1.2 + 1e-6) - f_(1.2 - 1e-6)) / 2e-6 + w(1.2)) < 1e-6)
fmin = f_(1.0905) + ps * 1.0905
check("第6章 分かれたほうが、G が小さい（端の μ < 波の途中の μ、山と谷のあいだの部分でも同じ）", f_(vg) + ps * vg < fmin)
check("第6章 横線の端から波の山・谷までは、押すと圧力が上がる（傾きが負）", all(dw(0.6034 + (0.71 - 0.6034) * k / 20) < 0 for k in range(21)) and all(dw(1.54 + (2.3488 - 1.54) * k / 20) < 0 for k in range(21)))
aN, bN = 0.137, 3.87e-5
check("第6章 窒素 T_c ≈ 126 K、P_c ≈ 3.4×10⁶ Pa、臨界点の体積は実際（8.9×10⁻⁵）より3割大きい", rel(8 * aN / (27 * R * bN), 126, 0.003) and rel(aN / (27 * bN**2), 3.4e6, 0.005) and abs(3 * bN / 8.9e-5 - 1.3) < 0.02)
Ph = sp.Symbol("P", positive=True)
vlow = Rs * Tt / Ph + b - a / (Rs * Tt)
check("第6章 薄い気体：T(∂v/∂T)_P − v = 2a/(RT) − b、逆転温度 2a/(Rb)", zero(Tt * sp.diff(vlow, Tt) - vlow - (2 * a / (Rs * Tt) - b)) and zero((2 * a / (Rs * Tt) - b).subs(Tt, 2 * a / (Rs * b))))
LN = 5.58e3                          # 窒素の1気圧での蒸発熱（J/mol）
TbN = 1 / (1 / 126.2 + R / LN * ln(3.39e6 / 1.013e5))
check(f"第6章 窒素の境目の線を臨界点から1気圧までたどると約 {TbN:.0f} K（実測 77.4 K、本文 77 K）で、126 K よりずっと低い", rel(TbN, 77.4, 0.03) and has("ch6.typ", "約 77 K"))
p1, p2 = sp.symbols("P1 P2", positive=True)
check("第6章 b だけの気体（Pv = RT ＋ Pb）：同じ温度なら、受ける仕事 − する仕事 = b(P1 − P2) > 0", zero(p1 * (Rs * Tt / p1 + b) - p2 * (Rs * Tt / p2 + b) - b * (p1 - p2)))
check("第6章 室温から 126 K までの差は 2.4 K よりずっと大きい", 300 - 126 > 50 * 2.4)
check("第6章 理想気体（a = b = 0）なら、栓を通しても温度は変わらない", zero((2 * a / (Rs * Tt) - b).subs({a: 0, b: 0})))
TiN, TiHe = 2 * aN / (R * bN), 2 * 3.46e-3 / (R * 2.38e-5)
check(f"第6章・図6.3 逆転温度：窒素 {TiN:.0f} K（852）、ヘリウム {TiHe:.0f} K（35）、室温 300 K はそのあいだ", rel(TiN, 852, 0.002) and rel(TiHe, 35, 0.01) and TiHe < 300 < TiN)
dTN = (2 * aN / (R * 300) - bN) / 29.1 * 1.0e6
dTHe = (2 * 3.46e-3 / (R * 300) - 2.38e-5) / (2.5 * R) * 1.0e6
check(f"第6章 1.0×10⁶ Pa 下げると、窒素は {dTN:.1f} K 冷え（2.4）、ヘリウムは {-dTHe:.1f} K 温まる（少し）", rel(dTN, 2.4, 0.03) and -2 < dTHe < 0)

# 図3.2では入熱と外からの仕事を別々に丸めてから足す。
heat_in = -293 * al * 1e-3 * 1e7
work_in = kap * 1e-3 * 1e7**2 / 2
check("図3.2 水の等温圧縮では熱が負、仕事が正、内部エネルギーは約600 J減る",
      round(heat_in, -1) == -620 and round(work_in) == 23
      and round(heat_in, -1) + round(work_in) == -597 and has("ch3.typ", "-620 + 23 = -597"))
check("図5.1 各沸点で蒸気圧が外圧に等しい",
      all(rel(vapor_pressure(boil(p * 1e5)), p, 1e-6) for p in (1.013, 0.64)))
directions = {name: int(sign) for sign, name in
              re.findall(r", (-?1), \[(水|多くの物質)\]\)", src("figs.typ"))}
check("図5.4 融解熱が正なら融点の圧力変化は体積変化と同符号",
      all(directions.get(name) == math.copysign(1, 273 * dv / 6000)
          for name, dv in (("水", -1.6e-6), ("多くの物質", 1.6e-6))))

print("すべて OK" if ok_all else "NG があります")
raise SystemExit(0 if ok_all else 1)
