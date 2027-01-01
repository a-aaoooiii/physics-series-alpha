#!/usr/bin/env python3
"""問題集 第32巻「熱力学Ⅰ」基本1〜9 の検算（甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の中の式と数値を、解説の式をなぞらずに、SymPy（式）と数値
（少しずつ足し合わせる計算、数値積分、熱機関を1台ずつたどる計算、乱数での抜き取り）で確かめる。
書式は本編 volumes/v01/checks/check_v01.py と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p32/checks/check_p32_kihon.py"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal
from fractions import Fraction as Fr

import numpy as np
import sympy as sp
from scipy.integrate import quad, solve_ivp
from scipy.optimize import brentq

ok_all = True
R = 8.314
ln = math.log


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, tol=1e-9):
    return abs(float(a) - float(b)) <= tol * max(1.0, abs(float(b)))


def rel(a, b, tol=1e-9):
    return abs(float(a) - float(b)) <= tol * abs(float(b))


def zero(x):
    return sp.simplify(x) == 0


def shown(exact, text):
    """解説に書いた丸めた値 text（文字列）が、丸める前の値 exact を同じけた数で四捨五入したものか（"1.7e-3" も可）"""
    v = Decimal(repr(float(exact)))
    t = Decimal(text)
    return v.quantize(Decimal((0, (1,), t.as_tuple().exponent)), rounding=ROUND_HALF_UP) == t


# ── 基本1　温度が決まるのは、あたりまえではない ─────────────────
PA, VA, PC, VC, L, L0, a, b, c = sp.symbols("P_A V_A P_C V_C L L_0 a b c", positive=True)
fB = a * PC * VC * (L - L0)
elim = fB.subs(PC, sp.solve(sp.Eq(PA * (VA - b), PC * VC), PC)[0])
check("基本1(1) C を消すと f = a P_A (V_A − b)(L − L0)。P_C と V_C は同時に消える", zero(elim - a * PA * (VA - b) * (L - L0)) and not sp.simplify(elim).has(VC, PC))
check("基本1(2) θ_B = f/(a(L − L0)) は、C と熱平衡なら P_C V_C に等しい", zero(fB / (a * (L - L0)) - PC * VC))
th = sp.symbols("theta", positive=True)
fl = a * th * (L - L0)
check("基本1(2) 等温線は L0 から出る直線で、傾き aθ", fl.subs(L, L0) == 0 and zero(sp.diff(fl, L) - a * th) and sp.diff(fl, L, 2) == 0)
check("基本1(2) 図1の2本の線は、傾きの比が θ2/θ1 = 2（0.45 と 0.90）", close(0.9 / 0.45, 2))
rng = np.random.default_rng(32)
t1, t2 = rng.uniform(0.1, 9, 2000), rng.uniform(0.1, 9, 2000)
check("基本1(2) θ > 0 なら θ² でも大小と等しさが同じ", np.all(np.sign(t1 - t2) == np.sign(t1**2 - t2**2)))
A_, I_ = (1.0e5, 2.0e-3), (2.0e5, 1.0e-3)
cc = 1.0e-3
check("基本1(3) アとイの P_C V_C はどちらも 200 J", close(A_[0] * A_[1], 200) and close(I_[0] * I_[1], 200))
check("基本1(3) P_C(V_C + c) はア 300 J、イ 400 J、f の比 4/3", close(A_[0] * (A_[1] + cc), 300) and close(I_[0] * (I_[1] + cc), 400) and close(400 / 300, 4 / 3))
check("基本1(3) c → 0 で、アとイのどちらも 200 J に近づく", close(A_[0] * (A_[1] + 1e-15), 200) and close(I_[0] * (I_[1] + 1e-15), 200))
# この世界の熱平衡の関係を、そのまま関係として作り、第0法則（第3の系と熱平衡どうし → 互いに熱平衡）が破れる組があるか調べる
la = 0.05  # a(L − L0) の値の例（1/m）
eqBC = lambda f_, C_, c_: rel(f_, la * C_[0] * (C_[1] + c_))
fA, fI = la * 300, la * 400
check("基本1(3) アと熱平衡のひもは、イとは熱平衡にない（第0法則が破れる）", eqBC(fA, A_, cc) and not eqBC(fA, I_, cc) and eqBC(fI, I_, cc))
check("基本1(1) もとの条件（c = 0）なら、アと熱平衡のひもは、イとも熱平衡", eqBC(la * 200, A_, 0) and eqBC(la * 200, I_, 0))
uN, um = sp.symbols("N m", positive=True)
check("基本1 確かめ 単位：a = 1/m² なら f = a(P V)(L − L0) は N、θ_B = f/(a(L − L0)) は N·m", zero(um**-2 * (uN / um**2 * um**3) * um - uN) and zero(uN / (um**-2 * um) - uN * um))

# ── 基本2　2つの測定から、状態方程式を組み立てる ─────────────────
T, P, n, Rs, e = sp.symbols("T P n R e", positive=True)
aa, bb = sp.symbols("a b", positive=True)
g1 = n * Rs / P + n * aa / T**2
g2 = -n * Rs * T / P**2
g3 = g2 - n * e * T
check("基本2(1) 1班を P で、2班を T で微分すると、どちらも −nR/P²", zero(sp.diff(g1, P) + n * Rs / P**2) and zero(sp.diff(g2, T) + n * Rs / P**2))
check("基本2(1) 3班は −nR/P² − ne で、ne だけ小さい", zero(sp.diff(g3, T) - sp.diff(g1, P) + n * e))
phi = sp.Function("phi")(P)
Vgen = sp.integrate(g1, T) + phi
sol = sp.dsolve(sp.Eq(sp.diff(Vgen, P), g2), phi)
check("基本2(2) T で積分して 2班と比べると φ(P) は定数", sol.rhs.free_symbols - {P, T, n, Rs, aa} != set() and not sol.rhs.has(P))
Vs = n * Rs * T / P - n * aa / T + n * bb
check("基本2(2) V = nRT/P − na/T + nb は、1班と2班の両方に戻る（b は微分に現れない）", zero(sp.diff(Vs, T) - g1) and zero(sp.diff(Vs, P) - g2) and not sp.diff(Vs, T).has(bb) and not sp.diff(Vs, P).has(bb))
av = Fr(165, 10000)
bv = av / 330
check("基本2(3) b = 5.0e-5 m³/mol、a/220 = 7.5e-5、ずれ −2.5e-5 m³", bv == Fr(5, 100000) and av / 220 == Fr(75, 1000000) and bv - av / 220 == Fr(-25, 1000000))
V0 = 1.0 * R * 220 / 1.0e5
check("基本2(3) nRT/P = 1.83e-2 m³、割合 1.4e-3 = 0.14%", shown(V0, "1.83e-2") and shown(2.5e-5 / V0, "1.4e-3") and shown(100 * 2.5e-5 / V0, "0.14"))
Vnum = lambda P_, T_: R * T_ / P_ - float(av) / T_ + float(bv)
check("基本2(4) 圧力を 1/10 にしても、ずれは同じ −2.5e-5 m³、割合は 0.014%", abs(Vnum(1e4, 220) - R * 220 / 1e4 + 2.5e-5) < 1e-15 and shown(100 * 2.5e-5 / (R * 220 / 1e4), "0.014"))
check("基本2(4) 圧力を 1/10 にすると体積は約10倍、比 PV/(nRT) は1に近づく", abs(Vnum(1e4, 220) / Vnum(1e5, 220) - 10) < 0.02 and abs(1e2 * Vnum(1e2, 220) / (R * 220) - 1) < 2e-6)
check("基本2(3) 330 K では、どの圧力でもずれは0", all(abs(Vnum(p_, 330) - R * 330 / p_) < 1e-15 for p_ in (1e3, 1e4, 1e5)))
check("基本2 確かめ 330 K より上でずれは正、下で負。T → ∞ で nb", Vnum(1e5, 340) > R * 340 / 1e5 and Vnum(1e5, 320) < R * 320 / 1e5 and sp.limit(Vs - n * Rs * T / P, T, sp.oo) == n * bb)
bw = -av / 330
check("基本2 誤り +na/T とすると b = −5.0e-5、220 K のずれは +2.5e-5", bw == Fr(-5, 100000) and bw + av / 220 == Fr(25, 1000000))

# ── 基本3　暖めた熱は、どこへ行ったか ─────────────────────────
PV, Ta, Tb = 1.0e5 * 50, 280.0, 300.0
check("基本3(1) 残るのは 14/15、出ていくのは 1/15 = 6.7%", Fr(280, 300) == Fr(14, 15) and shown(100 / 15, "6.7"))
# 少しずつ：いま部屋にある空気だけを圧力一定で dT 温め、はみ出した分を捨てる（解説の積分を使わない）
N = 200000
nn, tt, Qs, Uout, Wout = PV / (R * Ta), Ta, 0.0, 0.0, 0.0
dT = (Tb - Ta) / N
for _ in range(N):
    tm = tt + dT / 2
    Qs += 2.5 * nn * R * dT + nn * R * dT      # ΔU ＋ ふくらんで外にする仕事 PΔV = nRΔT
    out = nn - PV / (R * (tt + dT))
    Uout += out * 2.5 * R * tm
    Wout += out * R * tm
    nn -= out
    tt += dT
check("基本3(2) 少しずつ足した Q は (7/2)PV ln(15/14) と一致し、1.2e6 J（3けたで 1.21e6）", rel(Qs, 3.5 * PV * ln(15 / 14), 1e-6) and shown(Qs, "1.2e6") and shown(Qs, "1.21e6"))
check("基本3(2) 与えた ln(15/14) = 0.0690 でも 1.2e6 J", shown(ln(15 / 14), "0.0690") and shown(3.5 * 5.0e6 * 0.0690, "1.2e6"))
check("基本3(1) 少しずつ出したあとに残る割合も 14/15", rel(nn / (PV / (R * Ta)), 14 / 15, 1e-9))
Qc = 2.5 * PV / Ta * 20
check("基本3(3) 閉めきった部屋 8.9e5 J、すき間のある部屋より少ない", shown(Qc, "8.9e5") and Qc < Qs)
check("基本3(4) 部屋の空気の U = 1.25e7 J は、前も後も同じ", close(2.5 * PV, 1.25e7) and rel(2.5 * nn * R * Tb, 1.25e7, 1e-9))
check("基本3(4) 持ち出した内部エネルギー ＋ 外を押す仕事 ＝ Q、割合 5/7 と 2/7", rel(Uout + Wout, Qs, 1e-6) and rel(Uout / Qs, 5 / 7, 1e-6) and rel(Wout / Qs, 2 / 7, 1e-6))
Ts, PVs = sp.symbols("T PV", positive=True)
check("基本3(4) 式：−(dn/dT)·(7/2)RT = (7/2)PV/T", zero(-sp.diff(PVs / (Rs * Ts), Ts) * sp.Rational(7, 2) * Rs * Ts - sp.Rational(7, 2) * PVs / Ts))
check("基本3 確かめ はじめの量のまま 1.25e6 J、終わりの量のまま 1.17e6 J。Q はそのあいだ", close(3.5 * PV * 20 / 280, 1.25e6) and shown(3.5 * PV * 20 / 300, "1.17e6") and 3.5 * PV * 20 / 300 < Qs < 3.5 * PV * 20 / 280)
check("基本3 誤り C_V を使うと 8.9e5 J、減る量で足しても 8.6e5 J。残る空気だけを圧力一定で温める 1.17e6 J に足りない", Qc < 3.5 * PV * 20 / 300 and 2.5 * PV * ln(15 / 14) < 3.5 * PV * 20 / 300 and shown(Qc, "8.9e5") and shown(2.5 * PV * ln(15 / 14), "8.6e5"))
check("基本3 誤り 1 mol あたりの U は 15/14 倍", Fr(300, 280) == Fr(15, 14))
u0 = 777.0  # 1 mol あたりの U の基準を u0 だけずらす
dU_room = (PV / (R * Tb) - PV / (R * Ta)) * u0
dU_out = (PV / (R * Ta) - PV / (R * Tb)) * u0
check("基本3 もう一歩 基準をずらすと部屋の U も持ち出す分も変わるが、合計（Q）は変わらない", abs(dU_room) > 1 and abs(dU_room + dU_out) < 1e-9)

# ── 基本4　同じ体積まで広がる、4つの道 ─────────────────────────
g = 5 / 3
check("基本4 与える値 ln2 = 0.693、2^(2/3) = 1.587、2^(5/3) = 3.174", shown(ln(2), "0.693") and shown(2 ** (2 / 3), "1.587") and close(2 * 1.587, 3.174))
pw = brentq(lambda p_: ln(p_) + g * ln(2), 0.01, 1)
check("基本4(1) 終わりの圧力 (イ) 0.500P0、(ウ) 0.315P0", shown(pw, "0.315") and shown(1 / 3.174, "0.315") and close(1 / 2, 0.500))
# (ウ) は、少しずつ断熱でふくらませて（C_V dT = −P dV）確かめる
sw = solve_ivp(lambda v, y: [-(y[0] / v) / 1.5, y[0] / v], (1, 2), [1.0, 0.0], rtol=1e-11, atol=1e-13)
Tw, Ww = sw.y[0][-1], sw.y[1][-1]
check("基本4(2) (ウ) T = 0.630T0、W' = 0.555nRT0 = −ΔU、ΔS = 0", shown(Tw, "0.630") and shown(Ww, "0.555") and rel(Ww, 1.5 * (1 - Tw), 1e-8) and shown(1.5 * (1 - 0.630), "0.555") and abs(1.5 * ln(Tw) + ln(2)) < 1e-8)
check("基本4(2) (ア) W' = 1、ΔU = 1.5、Q = 2.5、T = 2T0、ΔS = 1.73nR", close(1 + 1.5, 2.5) and shown(quad(lambda t: 2.5 / t, 1, 2)[0], "1.73") and shown(2.5 * 0.693, "1.73"))
check("基本4(2) (イ) W' = Q = 0.693、ΔS = 0.693nR。(エ) の ΔS も終わりが同じなので 0.693nR", shown(quad(lambda v: 1 / v, 1, 2)[0], "0.693"))
check("基本4(2) 仕事の順 (ア) > (イ) > (ウ) > (エ)", 1 > ln(2) > Ww > 0)
dSgas = {"イ": 1.5 * ln(1) + ln(2), "ウ": 1.5 * ln(Tw) + ln(2), "エ": 1.5 * ln(1) + ln(2)}
Qsrc = {"イ": quad(lambda v: 1 / v, 1, 2)[0], "ウ": 0.0, "エ": 0.0}  # 熱源（T0 = 1）が渡した熱
tot = {k: dSgas[k] - Qsrc[k] / 1.0 for k in dSgas}
check("基本4(3) 気体と外界の合計：(イ) 0、(ウ) 0、(エ) 0.693nR", abs(tot["イ"]) < 1e-9 and abs(tot["ウ"]) < 1e-8 and shown(tot["エ"], "0.693"))
x = 1e-4
ws = [x, ln(1 + x), 1.5 * (1 - (1 + x) ** (-2 / 3))]
check("基本4 確かめ（極限）わずかな膨張では3つの仕事がどれも nRT0 x", all(rel(w_, x, 2e-4) for w_ in ws))
check("基本4 確かめ (ウ) の面積 (P0V0 − PV)/(γ − 1) = (1 − 0.630)/(2/3) = 0.555", shown((1 - 2 * pw) / (g - 1), "0.555") and close(0.315 * 2, 0.630))
check("基本4 もう一歩 押し縮めて戻す仕事 nRT0 ln2 ＝ T0 × nR ln2", rel(-quad(lambda v: 1 / v, 2, 1)[0], ln(2)))

# ── 基本5　T と S の平面に、サイクルを描く ───────────────────────


def ts_cycle(pts):
    """(S, T) の頂点を結ぶサイクルの、受け取る熱と出す熱（大きさ）を、細かい刻みで数える"""
    qin = qout = 0.0
    for (s0, T0), (s1, T1) in zip(pts, pts[1:] + pts[:1]):
        m = 2000
        ds = (s1 - s0) / m
        for i in range(m):
            q = (T0 + (T1 - T0) * (i + 0.5) / m) * ds
            if q > 0:
                qin += q
            else:
                qout -= q
    return qin, qout


for nm, pts, want in (("(1) カルノー", [(0, 300), (0, 600), (1, 600), (1, 300)], (600, 300, 300, Fr(1, 2))),
                      ("(2)(あ)", [(0, 300), (1, 600), (1, 300)], (450, 300, 150, Fr(1, 3))),
                      ("(2)(い)", [(0, 300), (0, 600), (1, 600)], (600, 450, 150, Fr(1, 4)))):
    qi, qo = ts_cycle(pts)
    check(f"基本5{nm} Q_H = {want[0]}、Q_L = {want[1]}、W' = {want[2]} J、η = {want[3]}", rel(qi, want[0], 1e-9) and rel(qo, want[1], 1e-9) and rel(qi - qo, want[2], 1e-9) and rel(1 - qo / qi, float(want[3]), 1e-9))
check("基本5(2) 捨てる熱の割合 300/450 = 2/3、450/600 = 3/4", Fr(300, 450) == Fr(2, 3) and Fr(450, 600) == Fr(3, 4))
worst = -1.0
for _ in range(4000):
    k = 40
    Tlo, Thi = sorted(rng.uniform(100, 900, 2))
    up, lo = np.sort(rng.uniform(Tlo, Thi, (2, k)), axis=0)[::-1]
    w = rng.uniform(0.1, 1, k)
    eta = 1 - (lo * w).sum() / (up * w).sum()
    worst = max(worst, eta - (1 - min(lo.min(), up.min()) / max(up.max(), lo.max())))
check("基本5(3) でたらめな形 4000 個でも η ≤ 1 − T_min/T_max", worst <= 1e-12)
q300 = [ts_cycle([(0, 300), (1, 300 + d), (1, 300)]) for d in (1e-3, 1e-6)]
check("基本5 確かめ（極限）(あ) の高い温度を 300 K に近づけると η → 0", 1 - q300[0][1] / q300[0][0] < 2e-6 and 1 - q300[1][1] / q300[1][0] < 2e-9)
check("基本5 誤り 仕事の比 1/2 × 効率 1/2 = 1/4 は、(い) では合い、(あ) の 1/3 とは合わない", Fr(1, 2) * Fr(1, 2) == Fr(1, 4) and Fr(1, 4) != Fr(1, 3))
check("基本5 もう一歩 左回りの長方形：仕事 300 J、取り出す熱 300 J、出す熱 600 J", 300 + 300 == 600)
upf = lambda s: 2.1 + 1.05 * math.sin((s - 1) / 3.6 * math.pi) + 0.12 * (s - 1) / 3.6
lof = lambda s: 2.1 - 1.1 * math.sin((s - 1) / 3.6 * math.pi) + 0.12 * (s - 1) / 3.6
ss = np.linspace(1, 4.6, 400)
check("基本5 図2 行きの線は T_max（3.4）より下、帰りの線は T_min（0.85）より上", max(map(upf, ss)) <= 3.4 and min(map(lof, ss)) >= 0.85)

# ── 基本6　閉めきった部屋の、ヒーターと扇風機と冷蔵庫 ───────────────
W6 = 100 * 3600
check("基本6(1) W = 100 J/s × 3600 s = 3.6e5 J", W6 == 360000)
n6 = 1.0e5 * 50 / (R * 290)
Cv6 = 2.5 * n6 * R
check("基本6(2) C_V = 4.31e4 J/K、上がりは 8.4 K", shown(Cv6, "4.31e4") and shown(W6 / Cv6, "8.4") and shown(3.6e5 / 4.31e4, "8.4"))
# 冷蔵庫を部屋の中で少しずつ動かす：庫内側から q を受け取り、背中から q + w を出す（q は大きさによらず、部屋に残るのは w）
U6 = 0.0
for w_ in np.full(1000, W6 / 1000):
    q_ = rng.uniform(0, 6) * w_
    U6 += -q_ + (q_ + w_)
check("基本6(1)(4) (ウ) の部屋の ΔU は、運ぶ熱の量によらず W", rel(U6, W6, 1e-9))
check("基本6(4) 背中を外に出すと、部屋 −Q_L、外 +(Q_L + W)、合計 +W", (-500 + (500 + 100)) == 100)
check("基本6(2) 壁や家具の熱容量が加わると上がりは小さい（0 で 8.4 K、∞ で 0）", W6 / (Cv6 + 1e5) < W6 / Cv6 and W6 / (Cv6 + 1e12) < 1e-6)
check("基本6 確かめ n = 2.1e3 mol、1 mol あたり 1.7e2 J、(5/2)R = 20.8、約 8 K", shown(n6, "2.1e3") and shown(3.6e5 / 2.1e3, "1.7e2") and shown(2.5 * R, "20.8") and shown(1.7e2 / 20.8, "8"))
check("基本6 誤り 系がヒーターのほかの中身すべてなら Q = 3.6e5 J。空気だけなら、壁や家具へ移る分だけ小さい", all(close((Cv6 + cw) * (W6 / (Cv6 + cw)), W6) and Cv6 * (W6 / (Cv6 + cw)) < W6 for cw in (1e4, 1e5, 1e6)))
check("基本6 誤り C_P を使うと 6.0 K", shown(W6 / (3.5 * n6 * R), "6.0"))

# ── 基本7　等しい仕事の目盛り、等しい効率の目盛り ───────────────────
TH, TL = 373.15, 273.15


def chain(Tlist, Q0=1.0):
    """可逆な熱機関を1台ずつたどり、各台の仕事と効率を返す"""
    q, wk, et = Q0, [], []
    for t0, t1 in zip(Tlist, Tlist[1:]):
        w_ = q * (1 - t1 / t0)
        wk.append(w_)
        et.append(w_ / q)
        q -= w_
    return np.array(wk), np.array(et), q


# (1) 仕事が等しいという条件だけから、つなぎ目の温度を順に解く
wtot = 1 - TL / TH
Tq = [TH]
q = 1.0
for _ in range(100):
    t1 = Tq[-1] * (1 - (wtot / 100) / q)
    q -= wtot / 100
    Tq.append(t1)
dif = -np.diff(Tq)
check("基本7(1) 仕事を等しくすると、温度の差はどこでも 1.0 K", np.allclose(dif, 1.0, atol=1e-9) and rel(Tq[-1], TL, 1e-12))
check("基本7(1) その刻みで1台ずつたどっても、仕事はすべて等しい", np.ptp(chain(Tq)[0]) < 1e-12)
check("基本7 与える ln(373.15/273.15) = 0.3120", shown(ln(TH / TL), "0.3120"))
r = (TL / TH) ** 0.01
Tr = [TH * r**i for i in range(101)]
wk, et, qlast = chain(Tr)
check("基本7(2) 比を等しくすると効率はどれも等しく 0.0031（0.31%）", np.ptp(et) < 1e-12 and shown(et[0], "0.0031") and shown(1 - math.exp(-0.003120), "0.0031") and rel(Tr[-1], TL, 1e-12))
check("基本7(2) ln r = −0.003120", shown(ln(r), "-0.003120"))
Th = lambda t: 100 * ln(t / TL) / ln(TH / TL)
check("基本7(3) Θ(氷) = 0、Θ(沸いている水) = 100、上から50台目の温度が Θ = 50", close(Th(TL), 0) and close(Th(TH), 100) and rel(Th(Tr[50]), 50, 1e-9))
check("基本7(3) Θ = 50 は √(273.15×373.15) = 319.3 K、46.1 ℃", rel(Tr[50], math.sqrt(TH * TL), 1e-12) and shown(Tr[50], "319.3") and shown(Tr[50] - 273.15, "46.1"))
ap = 323.15 - 50**2 / (2 * 323.15)
check("基本7(3) 手計算の近似：50²/(2×323.15) = 3.87 K、319.3 K、46.1 ℃", shown(50**2 / (2 * 323.15), "3.87") and shown(ap, "319.3") and shown(ap - 273.15, "46.1") and close((323.15 - 50) * (323.15 + 50), 323.15**2 - 2500, 1e-12))
check("基本7(3) 1度の幅は、低い側 0.85 K、高い側 1.16 K", shown(Tr[99] - Tr[100], "0.85") and shown(Tr[0] - Tr[1], "1.16"))
check("基本7(4) 全体の効率はどちらの刻みでも 0.268", shown(1 - TL / TH, "0.268") and shown(1 - math.exp(-0.3120), "0.268") and rel(1 - chain(Tq)[2], 1 - TL / TH, 1e-9) and rel(1 - qlast, 1 - TL / TH, 1e-9))
T20, T40 = (TL * math.exp(0.003120 * k) for k in (20, 40))
check("基本7(4) Θ が 20 度と 40 度では、通る熱（T に比例）は2倍にならない", T40 / T20 < 1.07)
tt_ = rng.uniform(1, 2000, 5000)
o = np.argsort(tt_)
check("基本7(4) Θ は T とともに増える。T → 0 で Θ → −∞", np.all(np.diff([Th(v) for v in tt_[o]]) > 0) and Th(1e-300) < -1e5)
check("基本7 確かめ 1台の効率を100倍した 0.31 は、全体の 0.268 と違う", shown(100 * et[0], "0.31") and abs(0.31 - 0.268) > 0.04)
check("基本7 確かめ（極限）差が小さいと ln(T/T') ≈ (T − T')/T'", rel(ln(300.001 / 300), 0.001 / 300, 1e-5))
check("基本7 誤り 1.0/373.15 = 0.27%、1.0/274.15 = 0.36%", shown(100 / 373.15, "0.27") and shown(100 / 274.15, "0.36"))
check("基本7 誤り 323.15 K までの比 1.18、そこから先 1.15", shown(323.15 / 273.15, "1.18") and shown(373.15 / 323.15, "1.15"))
check("基本7 誤り Θ = −100 は 200 K", shown(TL**2 / TH, "2.00e2") and rel(Th(TL**2 / TH), -100, 1e-9))
check("基本7 もう一歩 効率は 1 − e^(−0.003120 ΔΘ)", rel(1 - Tr[70] / Tr[30], 1 - math.exp(-ln(TH / TL) / 100 * 40), 1e-9))

# ── 基本8　温度を下げてから使うと、仕事が減る ─────────────────────
W1 = Fr(1000) * (1 - Fr(300, 600))
W2 = Fr(1000) * (1 - Fr(300, 400))
check("基本8(1) 500 J と 500 J、(2) 250 J と 750 J", W1 == 500 and 1000 - W1 == 500 and W2 == 250 and 1000 - W2 == 750)
dS = -Fr(1000, 600) + Fr(1000, 400) - Fr(1000, 400) + Fr(750, 300)
wall = -Fr(1000, 600) + Fr(1000, 400)
eng = -Fr(1000, 400) + Fr(750, 300)
check("基本8(3) ΔS = 5/6 = 0.833 J/K。壁で 0.833、熱機関で 0", dS == Fr(5, 6) and shown(dS, "0.833") and wall == dS and eng == 0)
check("基本8(3) −1000/600 = −1.667、750/300 = 2.500", shown(-1000 / 600, "-1.667") and Fr(750, 300) == Fr(5, 2))
check("基本8(3) 300 K × ΔS = 250 J ＝ 仕事の差", 300 * dS == 250 == W1 - W2)
QH, THs, TLs, Wp = sp.symbols("Q_H T_H T_L W", positive=True)
S8 = -QH / THs + (QH - Wp) / TLs
check("基本8(4) W' = Q_H(1 − T_L/T_H) − T_L ΔS、Q_L = Q_H T_L/T_H + T_L ΔS", zero(QH * (1 - TLs / THs) - TLs * S8 - Wp) and zero(QH * TLs / THs + TLs * S8 - (QH - Wp)))
check("基本8(4) (2) の全体を1台の熱機関と見ても合う", 1000 * (1 - Fr(300, 600)) - 300 * (-Fr(1000, 600) + Fr(750, 300)) == 250)


def via(TM, T1=600.0, T2=300.0, Q=1000.0):
    return Q * (1 - T2 / TM), Q * (1 / TM - 1 / T1)


check("基本8 確かめ（極限）途中が 600 K なら 500 J・ΔS 0、300 K なら 0 J・ΔS 1.667 J/K・失う 500 J", close(via(600)[0], 500) and close(via(600)[1], 0) and close(via(300)[0], 0) and shown(via(300)[1], "1.667") and close(300 * via(300)[1], 500))
check("基本8 誤り 600 K をかけると 500 J、400 K なら 333 J", 600 * dS == 500 and shown(400 * dS, "333"))
bad = -Fr(1000, 600) + Fr(1000, 400) + Fr(750, 300)
check("基本8 誤り 400 K の熱源から出た熱を忘れると 3.33 J/K、300 K をかけて 1000 J", shown(bad, "3.33") and 300 * bad == 1000)
check("基本8 もう一歩 800 K から 600 K へ落とすと 125 J 失う", close(1000 * (1 - 300 / 800) - 1000 * (1 - 300 / 600), 125) and close(300 * 1000 * (1 / 600 - 1 / 800), 125))

# ── 基本9　U と S のグラフで見る、2つの終わり方 ────────────────────
b9 = 0.010
U_ = lambda t: quad(lambda s: b9 * s, 0, t)[0]
S_ = lambda t: quad(lambda s: b9, 0, t)[0]
check("基本9(1) S = bT、U = bT²/2 = S²/(2b)、傾き dU/dS = T", all(rel(S_(t), b9 * t) and rel(U_(t), S_(t) ** 2 / (2 * b9)) and rel((U_(t + 1e-4) - U_(t - 1e-4)) / (S_(t + 1e-4) - S_(t - 1e-4)), t, 1e-7) for t in (1.0, 4.0, 7.0)))
check("基本9(2) 7.0 K：0.070 J/K・0.245 J、1.0 K：0.010 J/K・0.005 J、M (0.040, 0.125)", close(S_(7), 0.070) and close(U_(7), 0.245) and close(S_(1), 0.010) and close(U_(1), 0.005) and close((U_(7) + U_(1)) / 2, 0.125) and close((S_(7) + S_(1)) / 2, 0.040))
# 触れ合わせる：熱を少しずつ移す
Ta9, Tb9, S9, dq = 7.0, 1.0, 0.0, 1e-6
while Ta9 > Tb9:
    S9 += dq / Tb9 - dq / Ta9
    Ta9 = math.sqrt(Ta9**2 - 2 * dq / b9)
    Tb9 = math.sqrt(Tb9**2 + 2 * dq / b9)
check("基本9(2) 熱を少しずつ移す計算でも 5.0 K、ΔS = 0.020 J/K（M から右へ 0.010）", abs(Ta9 - 5) < 1e-3 and abs(S9 - 0.020) < 1e-5 and close(S_(5) - 0.040, 0.010))
# 可逆な熱機関を少しずつ動かす（b Th dTh = −q_H、q_L = q_H Tc/Th）
yy = solve_ivp(lambda s, y: [-1.0, 1.0, (y[0] - y[1])], (0, 3), [7.0, 1.0, 0.0], rtol=1e-11, atol=1e-13).y[:, -1]
check("基本9(3) 熱機関を少しずつ動かす計算でも 4.0 K、仕事 0.090 J", close(yy[0], 4) and close(yy[1], 4) and close(b9 * yy[2], 0.090, 1e-8))
check("基本9(3) M から真下：U = 0.080 J、1つあたり 0.045 J、合計 0.090 J", close(0.040**2 / 0.020, 0.080) and close(0.125 - 0.080, 0.045) and close(U_(7) + U_(1) - 2 * U_(4), 0.090))
check("基本9 確かめ 出す熱 0.165 J、受け取る熱 0.075 J、差 0.090 J", close(U_(7) - U_(4), 0.165) and close(U_(4) - U_(1), 0.075) and close(0.165 - 0.075, 0.090))
good = True
for f in (lambda t: 0.3 + math.sin(t) ** 2, lambda t: 0.01 * t**3 + 0.001, lambda t: 2 / (1 + t), lambda t: 0.5, lambda t: 0.1 + 3 * math.exp(-((t - 4) ** 2) * 5)):
    uf = lambda t: quad(f, 0.5, t, limit=200)[0]
    sf = lambda t: quad(lambda s: f(s) / s, 0.5, t, limit=200)[0]
    for t1_, t2_ in ((1.0, 7.0), (2.0, 3.0), (3.5, 6.0)):
        um, sm = (uf(t1_) + uf(t2_)) / 2, (sf(t1_) + sf(t2_)) / 2
        tc = brentq(lambda t: uf(t) - um, t1_, t2_)
        tw = brentq(lambda t: sf(t) - sm, t1_, t2_)
        good &= sf(tc) > sm and uf(tw) < um and tw < tc
check("基本9(4) 正の熱容量5種類×3組で、触れ合わせると S が増え、可逆な熱機関で正の仕事", good)
check("基本9 確かめ（極限）はじめの差が0に近いと、ΔS も仕事も0に近い", 2 * b9 * (math.sqrt(4**2 + 1e-8) - 4) < 1e-10 and b9 * 1e-8 < 1e-9)
check("基本9 誤り 触れ合わせて 4.0 K なら U の合計 0.160 J ≠ 0.250 J", close(2 * U_(4), 0.160) and close(U_(7) + U_(1), 0.250))
check("基本9 誤り √7 = 2.65 K なら S の合計 0.053 J/K < 0.080", shown(math.sqrt(7), "2.65") and shown(2 * b9 * 2.65, "0.053") and shown(2 * b9 * math.sqrt(7), "0.053") and close(S_(7) + S_(1), 0.080))
Cc, s_ = sp.symbols("C S", positive=True)
check("基本9 もう一歩 熱容量が一定なら U = C T0 e^(S/C)（傾きが T）", zero(sp.diff(Cc * sp.exp(s_ / Cc), s_) - sp.exp(s_ / Cc)))

sys.exit(0 if ok_all else 1)
