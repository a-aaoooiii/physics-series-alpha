#!/usr/bin/env python3
"""読み物 第32巻「熱力学Ⅰ」の検算。本文の式と数値、たとえの中の数、図の曲線のもとの式と図に書いた数を、
本文とは独立に、数値と SymPy で確かめる。
図の式は readers/r32/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r32/checks/check_r32.py   （各行が OK なら合格）"""
import math
import pathlib
import re
import sys

import sympy as sp

HERE = pathlib.Path(__file__).resolve().parent.parent
FIGS = (HERE / "figs.typ").read_text()
R = 8.314  # J/(mol·K)
ln = math.log
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def rel(a, b, tol=0.005):
    """b は本文に書いた丸めた値。相対のずれが tol 以下なら合っている"""
    return abs(a - b) <= tol * abs(b)


def close(a, b, tol=1e-9):
    return abs(a - b) <= tol * max(1.0, abs(a), abs(b))


def text(name):
    return (HERE / name).read_text()


def integrate(f, a, b, n=20000):
    """中点の公式"""
    h = (b - a) / n
    return sum(f(a + (k + 0.5) * h) for k in range(n)) * h


# ── はじめに・おわりに ─────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", FIGS))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])
check("おわりに：カルノーサイクルの1周で、機械に入るエントロピーと出るエントロピーが等しい（1000/800 = 375/300）", close(1000 / 800, 375 / 300))

# ── 第1章 ─────────────────────────────────────────
check("第1章 273.16 K × 1.183 = 323.1 K（約 323 K、50 ℃）", rel(273.16 * 1.183, 323, 0.001) and abs(273.16 * 1.183 - 273.15 - 50) < 0.1)
check("第1章 20 ℃ = 293 K、40 ℃ = 313 K、比は 1.07", round(20 + 273.15) == 293 and round(40 + 273.15) == 313 and round(313.15 / 293.15, 2) == 1.07)
a, b = 3.908e-3, -5.775e-7  # 白金の抵抗 R = R0(1 + aθ + bθ²)（本編 第32巻 確認問題1.3 と同じ係数）
Rpt = lambda th: 1 + a * th + b * th * th
thR = 100 * (Rpt(50) - Rpt(0)) / (Rpt(100) - Rpt(0))
check(f"第1章 気体温度計で 50.0 のとき、白金の抵抗の温度計は {thR:.2f}（50.4）", round(thR, 1) == 50.4)
P12 = lambda T, v: R * T / (v * 1e-3) / 1e5
check("図1.2 X（10 L）と Y（25 L）は 500 K の線の上で、P V が同じ", close(P12(500, 10) * 10, P12(500, 25) * 25))
check("図1.2 X は 4.16、Y は 1.66（×10⁵ Pa）で、圧力も体積も違う", rel(P12(500, 10), 4.157, 0.001) and rel(P12(500, 25), 1.663, 0.001))
check("図1.2 曲線の始まりは P = 6.2（v = P12(T, 6.2)：P と V の役を入れかえても同じ式）", all(close(P12(T, P12(T, 6.2)), 6.2) for T in (300, 500, 800)))
check("図1.2 同じ体積なら、温度が高いほど圧力が高い（800 K が外、300 K が内）", P12(800, 20) > P12(500, 20) > P12(300, 20))
check("図1.2 500 K の札（34, 1.61）は、800 K と 500 K の線のあいだ", P12(500, 34) < 1.61 - 0.27 and 1.61 + 0.27 < P12(800, 34))

# ── 第2章 ─────────────────────────────────────────
W1 = 10 * 9.8 * 2.0
check("第2章 おもり1回の仕事 10 × 9.8 × 2.0 = 196 J", close(W1, 196))
check("第2章 20回で約 3.9 kJ、水 1.0 kg の温度は 0.93 K 上がる（1 K に 4.2 kJ）", rel(20 * W1, 3.9e3, 0.01) and round(20 * W1 / 4.2e3, 2) == 0.93)
check("第2章 図2.1 の数（10 kg、2.0 m、3.9 kJ、0.93 K、1.0 kg）が本文と同じ", all(s in FIGS for s in ("[10 kg]", "[2.0 m を20回]", "[仕事 3.9 kJ]", "[熱 3.9 kJ]", "（0.93 K）", "水 1.0 kg")))
check("第2章 熱量の保存：2つの物が熱だけをやりとりし、合わせた内部エネルギーが変わらないなら、失う熱＝得る熱（353 K と 293 K の水 1 kg ずつなら 323 K、126 kJ）", close(4.2 * (353 - 323), 126) and close(4.2 * (323 - 293), 126))
w1, w2 = 2.0e5 * 1.0e-2, 1.0e5 * 1.0e-2
check("第2章 道1が外にする仕事 2.0 kJ、道2は 1.0 kJ、差は 1.0 kJ", close(w1, 2.0e3) and close(w2, 1.0e3) and close(w1 - w2, 1.0e3))
check("第2章 10 L = 0.010 m³、2.0×10⁵ × 0.010 = 2000 J。B は圧力が半分、体積が2倍", close(10e-3, 0.010) and close(2.0e5 * 0.010, 2000) and close(1.0e5 / 2.0e5, 0.5) and close(20 / 10, 2))
check("第2章 A と B は P V が同じ（2.0 kJ）なので、理想気体なら同じ温度", close(2.0e5 * 10e-3, 1.0e5 * 20e-3))
check("第2章 圧力 × 増えた体積 = 力 × 動いた距離（P A × Δx = P ΔV）", close(2.0e5 * 0.01 * 0.5, 2.0e5 * (0.01 * 0.5)))
QV, QP = 2.5 * R * 10, 3.5 * R * 10
check("第2章 空気 1 mol を 10 K：体積一定 208 J、圧力一定 291 J、差 83 J", round(QV) == 208 and round(QP) == 291 and round(QP - QV) == 83)
check("第2章 C_V = 20.8 J/K、C_P = 29.1 J/K（1 mol）、γ = 1.4", round(2.5 * R, 1) == 20.8 and round(3.5 * R, 1) == 29.1 and close(3.5 / 2.5, 1.4))
check("第2章 差の 83 J は、ふくらんで外にした仕事 P ΔV = n R ΔT", round(R * 10) == 83)
check("第2章 空気 1 mol は、300 K・1.0×10⁵ Pa で約 25 L", rel(R * 300 / 1.0e5 * 1e3, 25, 0.01))
check("第2章 20^0.4 は約 3.3、300 K × 20^0.4 は約 990 K", round(20**0.4, 1) == 3.3 and rel(300 * 20**0.4, 990, 0.005))
check("第2章・図2.4 体積を半分にすると 396 K（123 ℃）", round(300 * 2**0.4) == 396 and round(300 * 2**0.4 - 273.15) == 123)
T_, V_, g_, n_, R_ = sp.symbols("T V gamma n R", positive=True)
Tad = sp.Symbol("K", positive=True) * V_ ** (1 - g_)  # T V^(γ−1) = K
CV = n_ * R_ / (g_ - 1)
check("第2章 T V^(γ−1) = 一定 は、C_V dT = −P dV（P = nRT/V、C_V = nR/(γ−1)）を満たす", sp.simplify(CV * sp.diff(Tad, V_) + n_ * R_ * Tad / V_) == 0)
check("図2.4 体積が半分のとき、圧力は等温で2倍、断熱で 2.64 倍（figs.typ の 2.639）", round(2**1.4, 3) == 2.639 and "2.639" in FIGS)
check("図2.4 (1, 1) より左では断熱の圧力が高く、右では低い（断熱の線のほうが急）", all((v**-1.4 > 1 / v) == (v < 1) for v in (0.4, 0.6, 0.9, 1.1, 1.4, 1.7)))
check("図2.4 左端：等温 0.232 で 4.31、断熱 0.352 で 4.31（軸の高さ 4.4 より下）", 1 / 0.232 < 4.4 and 0.352**-1.4 < 4.4)

# ── 第3章 ─────────────────────────────────────────
TH, TL, QH = 800, 300, 1000
QL = QH * TL / TH
check("第3章 800 K と 300 K：捨てる熱 375 J、仕事 625 J、効率 0.625", close(QL, 375) and close(QH - QL, 625) and close(1 - TL / TH, 0.625))
# カルノーサイクルを、P dV の積分で数値的に回す（n = 1 mol、γ = 5/3。①の倍率 x は熱が 1000 J になるように決める）
for gam in (5 / 3, 1.4):
    x = math.exp(QH / (R * TH))
    VA = 1e-3
    VB = VA * x
    k = (TH / TL) ** (1 / (gam - 1))
    VC, VD = VB * k, VA * k
    iso = lambda T: (lambda v: R * T / v)
    ad = lambda T0, V0: (lambda v: R * T0 * V0 ** (gam - 1) / v**gam)
    s1, s2 = integrate(iso(TH), VA, VB), integrate(ad(TH, VB), VB, VC)
    s3, s4 = integrate(iso(TL), VC, VD), integrate(ad(TL, VD), VD, VA)
    check(f"第3章 γ = {gam:.2f}：①の仕事 1000 J、③でされる仕事 375 J、②と④は打ち消す（±{s2:.0f} J）、合計 625 J",
          rel(s1, 1000, 1e-5) and rel(-s3, 375, 1e-5) and abs(s2 + s4) < 0.02 and rel(s1 + s2 + s3 + s4, 625, 1e-4))
    check(f"第3章 γ = {gam:.2f}：①でふくらむ倍率と③で縮む倍率が同じ、②と④の倍率も同じ", close(VB / VA, VC / VD) and close(VC / VB, VD / VA))
    check(f"第3章 γ = {gam:.2f}：②の仕事は、800 K と 300 K の内部エネルギーの差 C_V × 500 K", rel(s2, R / (gam - 1) * 500, 1e-4))
check("図3.1 体積をそろえて 300 K で押し戻すと、仕事は 800 K のときの 300/800（375 J）", close(R * 300 * ln(1.5) / (R * 800 * ln(1.5)) * 1000, 375))
# 図3.2：T_H = 8/3、T_L = 1、γ = 5/3、V_A = 1、V_B = 2
r32 = (8 / 3) ** 1.5
up, lo = (lambda v: 8 / 3 / v), (lambda v: 1 / v)
adB = lambda v: 8 / 3 * 2 ** (2 / 3) / v ** (5 / 3)
adA = lambda v: r32 ** (2 / 3) / v ** (5 / 3)
check("図3.2 断熱の線は、等温の線の端どうしを結ぶ（V = 1、2、8.71、4.35）", close(adB(2), up(2)) and close(adB(2 * r32), lo(2 * r32)) and close(adA(1), up(1)) and close(adA(r32), lo(r32)) and round(2 * r32, 2) == 8.71 and round(r32, 2) == 4.35)
check("図3.2 囲まれた面積 ÷ 上の等温線の仕事 = 0.625", rel((integrate(up, 1, 2) + integrate(adB, 2, 2 * r32) - integrate(lo, r32, 2 * r32) - integrate(adA, 1, r32)) / integrate(up, 1, 2), 0.625, 1e-4))
check("図3.2 面積を指す点 (2.35, 0.9) は、囲まれた中にある", adA(2.35) < 0.9 < adB(2.35))
check("図3.3 高温の熱源：−1000 + 375 = −625、低温の熱源：+375 − 375 = 0、仕事 625", -1000 + 375 == -625 and 375 - 375 == 0 and 1000 - 375 == 625)
check("第3章 トムソンの原理を破る機械（625 J の熱 → 625 J の仕事）で逆に回すと、375 J が低温から高温へ移るだけ", -625 + 1000 == 375)

# ── 第4章 ─────────────────────────────────────────
check("図4.1 E：1000 = 700 + 300、R（逆回し）：375 + 625 = 1000", 1000 == 700 + 300 and 375 + 625 == 1000)
check("図4.1 高温の熱源は差し引き0、低温の熱源は 75 J を失い、残る仕事も 75 J", -1000 + 1000 == 0 and 300 - 375 == -75 and 700 - 625 == 75)
q2 = 600 * 400 / 600
q3 = q2 * 300 / 400
check("図4.2 熱は 600 → 400 → 300 J、仕事は 200 + 100 = 300 J", close(q2, 400) and close(q3, 300) and close(600 - q2, 200) and close(q2 - q3, 100))
check("図4.2 1台で 600 K → 300 K：600 J を受け取り、300 J を捨てる", close(600 * 300 / 600, 300))
check("第4章 600 K と 300 K では、熱の比がちょうど2倍", close(600 / 300, 2))
check("第4章 40 ℃ と 20 ℃ では、熱の比は約 1.07 倍", round(313.15 / 293.15, 2) == 1.07)

# ── 第5章 ─────────────────────────────────────────
check("第5章・図5.1 1000 ÷ 800 = 375 ÷ 300 = 1.25 J/K", close(1000 / 800, 1.25) and close(375 / 300, 1.25))
# 第2章の2つの道で「熱 ÷ 温度」を足す。A・B は 300 K、n R = P V/T
nR = 2.0e3 / 300
for cv in (1.5, 2.5):
    path = {}
    # 道1：圧力一定で 300 → 600 K、体積一定で 600 → 300 K。道2：体積一定で 300 → 150 K、圧力一定で 150 → 300 K
    for name, legs in (("道1", ((cv + 1, 300, 600), (cv, 600, 300))), ("道2", ((cv, 300, 150), (cv + 1, 150, 300)))):
        heat = sum(cc * nR * (t2 - t1) for cc, t1, t2 in legs)
        ent = sum(integrate(lambda T, cc=cc: cc * nR / T, t1, t2) for cc, t1, t2 in legs)
        path[name] = (heat, ent)
    check(f"第5章 C_V = {cv} nR：入る熱は道1で 2.0 kJ、道2で 1.0 kJ", rel(path["道1"][0], 2.0e3, 1e-9) and rel(path["道2"][0], 1.0e3, 1e-9))
    check(f"第5章 C_V = {cv} nR：「熱 ÷ 温度」の合計は、どちらの道でも 4.6 J/K", close(path["道1"][1], path["道2"][1], 1e-6) and round(path["道1"][1], 1) == 4.6)
check("第5章・図5.3 1000 J が 400 K → 300 K：−2.5 + 3.33 = +0.83 J/K、逆向きは −0.83 J/K", close(1000 / 400, 2.5) and round(1000 / 300, 2) == 3.33 and round(1000 / 300 - 1000 / 400, 2) == 0.83)
check("図5.3 帯の太さの比 2.5 : 3.33 は、figs.typ の k = 0.6 で 1.5 cm と 2.0 cm", close(2.5 * 0.6, 1.5) and close(1000 / 300 * 0.6, 2.0))
check("第5章 コーヒー（353 K）から部屋（293 K）へ 100 J：−0.283 + 0.341 = +0.058 J/K", round(100 / 353, 3) == 0.283 and round(100 / 293, 3) == 0.341 and round(100 / 293 - 100 / 353, 3) == 0.058)
check("第5章 真空への広がり（1 mol、300 K、体積2倍）：熱 1.73 kJ ÷ 300 K = 5.8 J/K", round(R * 300 * ln(2) / 1e3, 2) == 1.73 and round(R * ln(2), 1) == 5.8 and round(1730 / 300, 1) == 5.8)
C = 4.2e3
hot, cold = C * ln(323 / 353), C * ln(323 / 293)
check("第5章 お湯と水：−373 J/K、+409 J/K、合計 +36 J/K", round(hot) == -373 and round(cold) == 409 and round(hot + cold) == 36)
dS = lambda x: 4200 * (ln((353 - x / 4.2) / 353) + ln((293 + x / 4.2) / 293))
xs = [k / 10 for k in range(0, 2521)]
xm = max(xs, key=dS)
check(f"図5.4 てっぺんは移った熱 {xm:.0f} kJ（126 kJ）で、どちらも 323 K（50 ℃）", abs(xm - 126) < 0.2 and close(353 - 126 / 4.2, 323) and close(293 + 126 / 4.2, 323) and round(323 - 273.15) == 50)
check("図5.4 126 kJ までは増え続け、その先は減り続け、252 kJ で0に戻る", all(dS(p) < dS(q) for p, q in zip(xs[:1260], xs[1:1261])) and all(dS(p) > dS(q) for p, q in zip(xs[1260:-1], xs[1261:])) and abs(dS(252)) < 1e-9)
check("図5.4 増え方は、だんだんゆるやかになる（上にふくらんだ曲線）", all(dS(x - 1) + dS(x + 1) < 2 * dS(x) for x in range(1, 252)))
check("第5章 可逆な機械なら 1 − 300/400 = 0.25、1000 J から 250 J", close(1 - 300 / 400, 0.25) and close(1000 * 0.25, 250))
check("第5章 増えたエントロピー × 300 K = 250 J（取れたはずの仕事）", close((1000 / 300 - 1000 / 400) * 300, 250))

# ── 第6章 ─────────────────────────────────────────
TdS = R * 300 * ln(1.01)
PdV = R * 300 * 0.01
check(f"第6章 1 mol、300 K、体積 1% の広がり：T dS = {TdS:.1f} J、P dV = {PdV:.1f} J（どちらも約 25 J）", round(TdS) == 25 and round(PdV) == 25)
check("第6章 広がりを小さくするほど、T dS と P dV の比は1に近づく", abs(ln(1 + 1e-4) / 1e-4 - 1) < 1e-4 < abs(ln(1.01) / 0.01 - 1))
S_, S0, U0 = sp.symbols("S S0 U0", positive=True)
Cv = sp.Symbol("C_V", positive=True)
U = Cv * sp.Symbol("T0", positive=True) * (sp.Symbol("V0", positive=True) / V_) ** (n_ * R_ / Cv) * sp.exp((S_ - S0) / Cv)
check("第6章 理想気体の U(S, V) で、(∂U/∂S)_V = U/C_V = T、−(∂U/∂V)_S = nRT/V = P", sp.simplify(sp.diff(U, S_) - U / Cv) == 0 and sp.simplify(-sp.diff(U, V_) - n_ * R_ * (U / Cv) / V_) == 0)
check("図6.1 u = e^s の傾きは u に等しく、s = ln 2 で s = 0 の2倍（300 K と 600 K）", close(math.exp(ln(2)) / math.exp(0), 2) and close(600 / 300, 2))
check("第6章 300 K でエントロピーを 1 J/K 増やすのに 300 J、600 K なら 600 J（dU = T dS）", 300 * 1 == 300 and 600 * 1 == 600)
check("第6章・図6.2 1/300 − 1/400 = 1/1200 J/K", sp.Rational(1, 300) - sp.Rational(1, 400) == sp.Rational(1, 1200))
check("図6.2 横の長さ 960/400 = 2.4 cm、960/300 = 3.2 cm（比は 400 K の坂が 4/3 倍急）", close(960 / 400, 2.4) and close(960 / 300, 3.2) and close((1.35 / 2.4) / (1.35 / 3.2), 400 / 300))

# ── 本文にその数が書いてあること（書きかえたときの見落としを防ぐ） ─────
for f, words in {
    "ch1.typ": ("50.4", "273.16 times 1.183", "323 K", "1.07 倍", "8.314"),
    "ch2.typ": ("196", "3.9 kJ", "0.93 K", "2.0 kJ", "1.0 kJ", "208 J", "291 J", "83 J", "20.8 J/K", "29.1 J/K", "990 K", "396 K（123 ℃）", "25 L"),
    "ch3.typ": ("1000 J", "375 J", "625 J", "0.625"),
    "ch4.typ": ("700 J", "75 J", "375 J", "600 J", "1.07 倍"),
    "ch5.typ": ("1.25 J/K", "4.6 J/K", "0.83 J/K", "0.058 J/K", "1.73 kJ", "5.8 J/K", "373 J/K", "409 J/K", "36 J/K", "126 kJ", "250 J"),
    "ch6.typ": ("25 J", "1 \\/ 1200"),
}.items():
    miss = [w for w in words if w not in text(f)]
    check(f"{f}：検算した数が本文にある（{len(words)} 個）" + (f" ない：{miss}" if miss else ""), not miss)

# 熱と仕事は系に入る向きが正。図5.2の帰りは等温圧縮。
q_fixed, q_moving = round(2.5 * R * 10), round(3.5 * R * 10)
w_moving = -round(R * 10)
check("図2.3 体積一定と圧力一定で内部エネルギーはともに208 J増える",
      q_fixed == q_moving + w_moving == 208 and w_moving == -83
      and "291 - 83 = 208" in text("ch2.typ"))
kinetic = 1 * 2**2 / 2
check("図3.4 箱が失う運動エネルギーは箱と床の内部エネルギーの増加に等しい",
      kinetic == 2 and "合わせて 2 J" in text("ch3.typ") and "箱と床が温まる" in FIGS)
return_entropy = nR * ln(10 / 20)
check("図5.2 帰りは約−4.6 J/K、どちらの可逆な1周でも和は0",
      round(return_entropy, 1) == -4.6
      and all(abs(value[1] + return_entropy) < 1e-6 for value in path.values()))

sys.exit(0 if ok_all else 1)
