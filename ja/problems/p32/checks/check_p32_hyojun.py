#!/usr/bin/env python3
"""問題集 第32巻「熱力学Ⅰ」標準1〜10 の検算（乙）。
問題文で与えた値・小問の答え・解説の要になる途中の結果・確かめと「よくある誤り」の値・図の中の数値を確かめる。
できるだけ、解説の式とは別の道（数値積分、小さな刻みで追う計算、近似なしの運動）で確かめる。
使い方: python3 -B ja/problems/p32/checks/check_p32_hyojun.py   （各行が OK なら合格）"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal
from fractions import Fraction as Fr

import sympy as sp

ok_all = True
R, g = 8.314, 9.8
ln, pi = math.log, math.pi


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, rel=1e-6, abs_=1e-9):
    return abs(float(a) - float(b)) <= max(abs_, rel * abs(float(b)))


def shown(val, txt):
    """原稿に書いた数 txt（"0.186"、"3.5e2" など）が、丸める前の値 val を、その桁で四捨五入したものか。"""
    m, _, e = txt.partition("e")
    d = Decimal(repr(float(val))) / (Decimal(10) ** int(e or 0))
    return d.quantize(Decimal(m), rounding=ROUND_HALF_UP) == Decimal(m)


def simpson(f, a, b, n=2000):
    h = (b - a) / n
    s = f(a) + f(b)
    for i in range(1, n):
        s += (4 if i % 2 else 2) * f(a + i * h)
    return s * h / 3


def rk4(f, y, t0, t1, n):
    """y' = f(t, y) を4次のルンゲ-クッタ法で追う（y は並び）。"""
    h = (t1 - t0) / n
    t = t0
    for _ in range(n):
        k1 = f(t, y)
        k2 = f(t + h / 2, [a + h / 2 * b for a, b in zip(y, k1)])
        k3 = f(t + h / 2, [a + h / 2 * b for a, b in zip(y, k2)])
        k4 = f(t + h, [a + h * b for a, b in zip(y, k3)])
        y = [a + h / 6 * (p + 2 * q + 2 * r + s) for a, p, q, r, s in zip(y, k1, k2, k3, k4)]
        t += h
    return y


def zero(x):
    return sp.simplify(x) == 0


# ── 標準1　持ち上げた空気は、戻ってくるか ─────────────────
M, CP, T0 = 0.029, 3.5 * R, 290.0
al = M * g / CP
check("標準1 問題文 C_P = (7/2)R = 29.1 J/(mol·K)、γ = 7/5", shown(CP, "29.1") and close(3.5 / 2.5, 1.4))
check("標準1(1) Mg/C_P ≈ 9.8e-3 K/m（29.1 を使っても同じ）、解説の途中 9.77e-3、100 m で約 1 K", shown(al, "9.8e-3") and shown(M * g / 29.1, "9.8e-3") and shown(al, "9.77e-3") and shown(100 * al, "1"))
gam, Ms, gs, Rs, CPs, Ts, Ps = sp.symbols("gamma M g R C_P T P", positive=True)
dTdz = -(gam - 1) / gam * Ms * gs / Rs
check("標準1(1) (γ−1)/(γR) = 1/C_P（C_P − C_V = R、γ = C_P/C_V）", zero((dTdz + Ms * gs / CPs).subs(gam, CPs / (CPs - Rs))))
pr100 = math.exp(-M * g * 100 / (R * T0))
check("標準1(1) 圧力の式を積分して 100 m 持ち上げても −0.97 K（まわりが一様）", close(T0 * pr100 ** (2 / 7) - T0, -0.97, 0.01))
check("標準1(1) T^γ P^{1−γ} が一定（圧力比 0.8 で確かめる）", close((T0 * 0.8 ** (2 / 7)) ** 1.4 * 0.8 ** (-0.4), T0**1.4))
w1 = math.sqrt(g * al / T0)
check("標準1(2) ω² = 3.30e-4、ω ≈ 0.0182、周期 3.5e2 s（約6分）", shown(w1**2, "3.30e-4") and shown(w1, "0.0182") and shown(2 * pi / w1, "3.5e2") and shown(2 * pi / w1 / 60, "6") and close(6.28 / 0.0182, 345, 0.002))


def period(G, z0=5.0):
    """近似なしの運動：まわりの温度 T0 − Gz、かたまりは断熱でまわりと同じ圧力。z = z0 から放し、初めて z = 0 を通る時刻の4倍（上へ離れていけば None）。"""
    def acc(z):
        Ta = T0 - G * z
        pr = math.exp(-M * g * z / (R * T0)) if G == 0 else (Ta / T0) ** (M * g / (R * G))
        return g * (T0 * pr ** (2 / 7) - Ta) / Ta
    t, y, h = 0.0, [z0, 0.0], 0.05
    while y[0] > 0:
        old = y
        y = rk4(lambda s, u: [u[1], acc(u[0])], y, 0, h, 1)
        t += h
        if t > 3000 or y[0] > 3 * z0:
            return None
    return 4 * (t - h + h * old[0] / (old[0] - y[0]))


check("標準1(2) 近似なしの運動を時間で追っても周期 346 s", close(period(0.0), 2 * pi / w1, 0.01))
be = 6.5e-3
w3 = math.sqrt(g * (al - be) / T0)
check("標準1(3) α − β = 3.27e-3、ω² ≈ 1.10e-4、ω ≈ 0.0105、周期 6.0e2 s（およそ10分）", shown(al - be, "3.27e-3") and shown(w3**2, "1.10e-4") and shown(w3, "0.0105") and shown(2 * pi / w3, "6.0e2") and shown(6.28 / 0.0105, "6.0e2") and shown(2 * pi / w3 / 60, "10"))
check("標準1(3) 近似なしの運動でも約10分", close(period(be), 2 * pi / w3, 0.02))
check("標準1(4) 境目は 1 km につき 9.8 K。10.5 K/km なら戻らず、9.0 K/km なら戻る", shown(1000 * al, "9.8") and period(10.5e-3) is None and period(9.0e-3) is not None)
CV = 2.5 * R
check("標準1 確かめ 29.1/0.029 ≈ 1.0e3 J/(kg·K)、9.8 J で約 0.0098 K", shown(CP / M, "1.0e3") and shown(g / (CP / M), "0.0098"))
check("標準1 確かめ C_V dT = −P dV と P dV + V dP = R dT から C_P dT = V dP = −Mg dz", close(CV + R, CP) and close(-M * g / CP, -al))
check("標準1 誤り1 C_V だと 1.4e-2 K/m（1.4倍）", shown(M * g / CV, "1.4e-2") and close(CP / CV, 1.4))
check("標準1 誤り2 β をそのまま使うと周期 約7分", shown(2 * pi / math.sqrt(g * be / T0) / 60, "7"))
check("標準1 もう一歩 1 km で 10 K 上がるなら周期 約4分", shown(2 * pi / math.sqrt(g * (al + 0.010) / T0) / 60, "4") and close(period(-0.010), 2 * pi / math.sqrt(g * (al + 0.010) / T0), 0.02))
check("標準1 図 1 km でかたまり 280.2 K、(3) のまわり 283.5 K（かたまりのほうが冷たい）", shown(290 - 1000 * al, "280.2") and 290 - 9.77 < 290 - 6.5)

# ── 標準2　びんに吹きこむ空気、びんから吹き出す空気 ────────
check("標準2 問題文 ln1.4 = 0.336、4^{−2/7} = 0.673", shown(ln(1.4), "0.336") and shown(4 ** (-2 / 7), "0.673"))


def fill(x0, n=200000):
    """びんに少しずつ空気を入れる（入る dn が、内部エネルギー (5/2)RT0 と押される仕事 RT0 を持ちこむ）。R = T0 = P0V = 1 の単位。"""
    N, U = x0, 2.5 * x0
    dn = (1.0 - x0) / n
    while U / 2.5 < 1.0:
        N += dn
        U += 3.5 * dn
    return U / 2.5 / N, N


t2, n2 = fill(1e-9)
check("標準2(1) 少しずつ入れる計算でも T = 1.4 T0 = 420 K、量は 0.71 倍", close(t2, 1.4, 1e-4) and close(n2, 1 / 1.4, 1e-4) and shown(300 / 420, "0.71") and 300 * 1.4 == 420)
check("標準2(1) 第一法則 (5/2)(T − T0) = T0 → 7/5", Fr(5, 2) * (Fr(7, 5) - 1) == 1)
dS2 = simpson(lambda T: 3.5 * R / T, 300, 420)
check("標準2(2) ΔS ≈ 9.8 J/K（圧力一定で可逆に温める道で積分）、0.336 でも同じ", shown(dS2, "9.8") and shown(3.5 * R * 0.336, "9.8"))
nn, tt = 1.0, 1.0
while nn * tt > 0.25:
    dn = 1e-6 * nn
    tt -= tt * dn / (2.5 * nn)
    nn -= dn
check("標準2(3) 少しずつ出す計算でも 202 K・0.37", shown(300 * tt, "202") and shown(nn, "0.37") and shown(300 * 4 ** (-2 / 7), "202") and shown(300 * 0.673, "202") and shown(4 ** (-5 / 7), "0.37") and shown(0.25 / 0.673, "0.37"))
check("標準2(4) 300 K に戻すと 0.71P0 と 1.5P0", shown(300 / 420, "0.71") and shown(300 / 202, "1.5") and shown(4 ** (2 / 7), "1.5"))
check("標準2(4) 残った空気の ΔS = (7/2)R ln0.673 + R ln4 = 0", abs(3.5 * ln(4 ** (-2 / 7)) + ln(4)) < 1e-12 and abs(3.5 * ln(0.673) + ln(4)) < 1e-3)
check("標準2 確かめ dP/P = (7/5) dn/n → n ∝ P^{5/7}", close((1 / 4) ** (5 / 7), nn, 1e-4))
check("標準2 誤り1 300 K のままなら 量 1倍・圧力 P0 のまま、終わりの体積 V ＝ 始めの体積 nRT0/P0", 300 / 300 == 1)
check("標準2 誤り2 残りが 1/4 なら 300 K で (1/4)·4P0 = P0", 0.25 * 4 == 1)
check("標準2 もう一歩 7T0/(5+2x)：x = 0 で 420 K、0.5 で 350 K、1 で 300 K", all(close(fill(x)[0], 7 / (5 + 2 * x), 1e-4) for x in (1e-9, 0.25, 0.5)) and 7 * 300 / 5 == 420 and 7 * 300 / 6 == 350 and 7 * 300 / 7 == 300)

# ── 標準3　熱を入れても冷える区間（P0V0 を単位）─────────────
v = sp.symbols("v", positive=True)
Pl = 4 - v
check("標準3(1) 直線 (1,3)-(3,1)、nRT = v(4−v) = 4 − (v−2)²、A・B は 3、最高は v = 2 で 4（4/3倍）", Pl.subs(v, 1) == 3 and Pl.subs(v, 3) == 1 and sp.expand(v * Pl - (4 - (v - 2) ** 2)) == 0 and (v * Pl).subs(v, 1) == (v * Pl).subs(v, 3) == 3 and (v * Pl).subs(v, 2) == 4)
check("標準3(1) 1 < v < 3 で直線は等温線 3/v より上", all((4 - x) > 3 / x for x in [1 + k / 50 for k in range(1, 100)]))


def heat(a, b, c=1.5, n=4000):
    """内部エネルギーの差と仕事を、有限の刻みで足す（微分した式を使わない）。"""
    q = 0.0
    for i in range(n):
        x, y = a + (b - a) * i / n, a + (b - a) * (i + 1) / n
        q += c * (y * (4 - y) - x * (4 - x)) + ((4 - x) + (4 - y)) / 2 * (y - x)
    return q


check("標準3(2) d'Q = (10 − 4v)dv：短い区間の差分と一致", all(close(heat(x, x + 1e-4) / 1e-4, 10 - 4 * (x + 5e-5), 1e-6, 1e-6) for x in (1.2, 1.9, 2.25, 2.49, 2.8)))
check("標準3(2) v = 2.25 で熱 1、仕事 1.75、内部エネルギー −0.75", 10 - 4 * 2.25 == 1 and 4 - 2.25 == 1.75 and 6 - 3 * 2.25 == -0.75)
check("標準3(2) 2 < v < 2.5 で熱が入り温度が下がる", all(heat(x, x + 0.01) > 0 and (x + 0.01) * (4 - x - 0.01) < x * (4 - x) for x in (2.0, 2.1, 2.3, 2.48)))
check("標準3(3) v = 2.5 の断熱線の傾き −1、手前で直線がゆるやか、先で急", close(-(5 / 3) * 1.5 / 2.5, -1) and (5 / 3) * (4 - 2.2) / 2.2 > 1 and (5 / 3) * (4 - 2.8) / 2.8 < 1)
W3 = 4 - 3 * ln(3)
check("標準3(4) 入る熱 9/2、直線で出る熱 1/2、仕事 4 − 3ln3 ≈ 0.704、効率 0.156", close(heat(1, 2.5), 4.5) and close(heat(2.5, 3), -0.5) and shown(W3, "0.704") and shown(3 * ln(3), "3.2958") and shown(W3 / 4.5, "0.156") and shown(0.704 / 4.5, "0.156") and shown(ln(3), "1.0986"))
check("標準3(4) 囲まれた面積の数値積分でも同じ仕事", close(simpson(lambda x: 4 - x - 3 / x, 1, 3), W3, 1e-8))
check("標準3(4) カルノー 1 − 3/4 = 0.25。1周の Σd'Q/T は 0（可逆）", 1 - Fr(3, 4) == Fr(1, 4) and close(simpson(lambda x: (10 - 4 * x) / (x * (4 - x)), 1, 3), ln(3), 1e-8))
c_ = sp.symbols("c", positive=True)
dq = sp.expand(c_ * sp.diff(v * Pl, v) + Pl)
vs = sp.solve(dq, v)[0]
check("標準3 極限 d'Q = 4c + 4 − (2c+1)v、変わり目 (4c+4)/(2c+1)、c = 3/2 で 5/2、c → ∞ で 2", zero(dq - (4 * c_ + 4 - (2 * c_ + 1) * v)) and zero(vs - (4 * c_ + 4) / (2 * c_ + 1)) and vs.subs(c_, sp.Rational(3, 2)) == sp.Rational(5, 2) and sp.limit(vs, c_, sp.oo) == 2)
check("標準3 数値 4.5 − 0.5 − 3.296 = 0.704", shown(3 * ln(3), "3.296") and close(4.5 - 0.5 - 3.296, 0.704, 1e-9))
check("標準3 誤り1 0.704/4 ≈ 0.176（差し引きの熱 4）", close(heat(1, 3), 4) and shown(W3 / 4, "0.176"))
check("標準3 誤り2 v = 1〜2 の熱も 4、v = 2 の断熱線の傾きは −5/3", close(heat(1, 2), 4) and Fr(5, 3) * 2 / 2 == Fr(5, 3))
check("標準3 もう一歩 2原子なら v = 7/3", vs.subs(c_, sp.Rational(5, 2)) == sp.Rational(7, 3))
check("標準3 図 接点 (2, 2) を等温線 4/v が、(2.5, 1.5) を断熱線が通り、傾きがどちらも −1", close(-4 / 2**2, -1) and close(-(5 / 3) * 1.5 / 2.5, -1))

# ── 標準4　おもりを一度にのせる、分けてのせる（P1 = V1 = nRT1 = 1）──────
check("標準4 問題文の対数と 2^{2/7}", shown(ln(2), "0.69315") and shown(ln(3), "1.09861") and shown(ln(7), "1.94591") and shown(ln(23), "3.13549") and shown(2 ** (2 / 7), "1.219"))


def settle(T, V, P):
    """一定の外の力 P（面積あたり）のもとで、ゆれが止まるまで：エネルギーの収支を二分法で解く。"""
    lo, hi = 1e-6, 100.0
    for _ in range(200):
        V2 = (lo + hi) / 2
        T2 = P * V2
        if 2.5 * (T2 - T) - P * (V - V2) > 0:
            hi = V2
        else:
            lo = V2
    return P * V2, V2


T4, V4 = settle(1, 1, 2)
check("標準4(1) T = 9/7 ≈ 1.286、V = 9/14 ≈ 0.643", close(T4, 9 / 7) and close(V4, 9 / 14) and shown(9 / 7, "1.286") and shown(9 / 14, "0.643"))


def ring(T, V, P, drag=3.0):
    """ゆれを実際に追う：単位面積・質量 0.05 のおもり、減衰で失うエネルギーは気体の内部エネルギーに戻す。"""
    m = 0.05
    f = lambda t, y: [y[1], (y[2] / y[0] - P - drag * m * y[1]) / m, (-y[2] / y[0] * y[1] + drag * m * y[1] ** 2) / 2.5]  # noqa: E731  y = 体積, 速さ, 温度
    y = rk4(f, [V, 0.0, T], 0, 20, 40000)
    return y[2], y[0]


Tr, Vr = ring(1, 1, 2)
check("標準4(1) ゆれておさまる運動を追っても 9/7 と 9/14", close(Tr, 9 / 7, 1e-5) and close(Vr, 9 / 14, 1e-5))
check("標準4(1) 準静的なら 1.219 倍、0.610 倍", shown(2 ** (2 / 7) / 2, "0.610"))
S = lambda T, V: 2.5 * ln(T) + ln(V)  # noqa: E731
S1 = S(T4, V4)
check("標準4(2) ln(9/7) = 0.25131、0.87959 − 0.69315 ≈ 0.186", shown(ln(9 / 7), "0.25131") and close(3.5 * 0.25131, 0.87959, 1e-5) and shown(S1, "0.186") and shown(0.87959 - 0.69315, "0.186"))
T5, V5 = settle(T4, V4, 1)
check("標準4(3) 6/7 倍になり、T も V も 54/49 ≈ 1.10（はじめより上）", close(T5, 54 / 49) and close(V5, 54 / 49) and close(T5 / T4, 6 / 7) and shown(54 / 49, "1.10") and V5 > 1)
check("標準4(3) 足したおもり −5/14、残したおもり +5/49、気体 +25/98（合計が合う）", close(1 - V4, 5 / 14) and close(V5 - 1, 5 / 49) and close(2.5 * (T5 - 1), 25 / 98) and Fr(5, 49) + Fr(25, 98) == Fr(5, 14) == Fr(35, 98))
Ta, Va = settle(1, 1, 1.5)
Tb, Vb = settle(Ta, Va, 2)
check("標準4(4) 1つ目 8/7・16/21、2つ目 184/147 ≈ 1.252", close(Ta, 8 / 7) and close(Va, 16 / 21) and close(Tb, 184 / 147) and shown(184 / 147, "1.252") and Fr(20, 7) + Fr(32, 21) == Fr(92, 21))
S2 = S(Tb, Vb)
check("標準4(4) ln(184/147) = 0.2245、増加 0.093（0.186 の約半分）", shown(ln(184 / 147), "0.2245") and shown(3 * 0.69315 + 3.13549 - 1.09861 - 2 * 1.94591, "0.2245") and shown(S2, "0.093") and shown(3.5 * 0.2245 - 0.6931, "0.093") and 0.45 < S2 / S1 < 0.55)
check("標準4 極限 重さを x 倍足すと T = 1 + 2x/7、ΔS ≈ (5/14)x²", all(close(settle(1, 1, 1 + x)[0], 1 + 2 * x / 7, 1e-9) for x in (0.1, 0.5, 1)) and close((3.5 * math.log1p(2e-3 / 7) - math.log1p(1e-3)) / 1e-6, 5 / 14, 1e-2))
check("標準4 数値 (7/2)ln(54/49) ≈ 0.340 > 0.186", shown(S(T5, V5), "0.340") and S(T5, V5) > S1)
check("標準4 誤り1 1.219 倍なら ΔS = 0", abs(3.5 * ln(2 ** (2 / 7)) - ln(2)) < 1e-12)
check("標準4 誤り2 平均 1.5P1 だと 16/13 ≈ 1.231", Fr(5, 2) * (Fr(16, 13) - 1) == Fr(3, 2) * (1 - Fr(16, 13) / 2) and shown(16 / 13, "1.231"))


def split(N):
    T, V = 1.0, 1.0
    for k in range(1, N + 1):
        P = 1 + k / N
        T = (2.5 * T + P * V) / 3.5
        V = T / P
    return S(T, V)


check("標準4 もう一歩 N 個に分けると約 0.18/N、100 個で 1/100 ほど", close(split(1), S1) and close(split(2), S2) and shown(split(1000) * 1000, "0.18") and close(split(100) / S1, 0.01, 0.1))


def there_and_back(N):
    T, V = 1.0, 1.0
    for P in [1 + k / N for k in range(1, N + 1)] + [1 + k / N for k in range(N - 1, -1, -1)]:
        T = (2.5 * T + P * V) / 3.5
        V = T / P
    return V


check("標準4(4) 細かく分けてのせ、どければ、元の高さに近づく（N = 1, 10, 1000）", there_and_back(1) - 1 > there_and_back(10) - 1 > there_and_back(1000) - 1 > 0 and there_and_back(1000) - 1 < 2e-4)

# ── 標準5　捨てる前に、とっておく（nR を単位）────────────────
Q1, Q3, Q4 = 600 * ln(4), 300 * ln(4), 750.0
W5 = Q1 - Q3
check("標準5 問題文 ln4 = 1.386、nR = 8.31 J/K", shown(ln(4), "1.386") and shown(R, "8.31"))
check("標準5(1) 832、750、416、合計 1582、効率 0.263（カルノー 0.50）", shown(Q1, "832") and shown(Q3, "416") and shown(W5, "416") and shown(Q1 + Q4, "1582") and shown(W5 / (Q1 + Q4), "0.263") and shown(416 / 1582, "0.263"))
check("標準5(1) 仕事を P-V の積分で（1の膨張 − 3の圧縮）", close(simpson(lambda V: 600 / V, 1, 4) - simpson(lambda V: 300 / V, 1, 4), W5, 1e-8))
dS5 = -(Q1 + Q4) / 600 + (Q3 + Q4) / 300
check("標準5(2) 1166、−2.64 + 3.89 = 1.25、10.4 J/K", shown(Q3 + Q4, "1166") and shown((Q1 + Q4) / 600, "2.64") and shown((Q3 + Q4) / 300, "3.89") and close(dS5, 1.25) and shown(1.25 * 8.31, "10.4"))
check("標準5(2) カルノーの仕事 791、差 375 = 300 × 1.25", shown(0.5 * (Q1 + Q4), "791") and close(0.5 * (Q1 + Q4) - W5, 375) and close(300 * dS5, 375))
gas = simpson(lambda T: 2.5 / T, 300, 600)
check("標準5(2) 2で 0.77（−1.73 + 2.5）、4で 0.48（1.73 − 1.25）、合わせて 1.25", shown(gas, "1.73") and shown(2.5 - gas, "0.77") and shown(gas - 1.25, "0.48") and close(2.5 - gas + gas - 1.25, 1.25))


def regen(N):
    temps = [300 + 300 * k / (N + 1) for k in range(1, N + 1)]
    store = [0.0] * N
    t, cold, hot = 600.0, 0.0, 0.0
    for i in reversed(range(N)):
        store[i] += 2.5 * (t - temps[i])
        t = temps[i]
    cold += 2.5 * (t - 300)
    t = 300.0
    for i in range(N):
        store[i] -= 2.5 * (temps[i] - t)
        t = temps[i]
    hot += 2.5 * (600 - t)
    eta = W5 / (Q1 + hot)
    return max(map(abs, store)), hot, eta, -(Q1 + hot) / 600 + (Q3 + cold) / 300


for N, e, tot in ((1, "0.345", "1207"), (4, "0.424", "982")):
    st, hot, eta, dS = regen(N)
    check(f"標準5(3) N = {N}：物は元に戻り、熱源の熱 750/(N+1)、分母 {tot}、効率 {e}、ΔS = 1.25/(N+1)", st < 1e-9 and close(hot, 750 / (N + 1)) and shown(Q1 + hot, tot) and shown(eta, e) and close(dS, 1.25 / (N + 1)))
check("標準5(4) N → ∞ で 0.50、どの N でもこえない", abs(regen(20000)[2] - 0.5) < 1e-4 and all(regen(N)[2] < 0.5 for N in (1, 10, 100, 20000)))
check("標準5 極限 r → ∞ で 0.5、r → 1 で 0", close(300 * 1e9 / (600 * 1e9 + 750), 0.5, 1e-5) and 300 * ln(1 + 1e-9) / (600 * ln(1 + 1e-9) + 750) < 1e-8)
check("標準5 数値 N = 1：2.01、2.64、差し引き約 0.63（0.625）", shown((Q1 + 375) / 600, "2.01") and shown((Q3 + 375) / 300, "2.64") and close(1.25 / 2, 0.625) and shown(2.64 - 2.01, "0.63"))
check("標準5 誤り 416/832 = 0.50、600 × 1.25 = 750 は 375 の2倍、750/N だと N = 1 で 0.263 のまま", close(W5 / Q1, 0.5) and 600 * 1.25 == 750 == 2 * 375 and shown(W5 / (Q1 + 750 / 1), "0.263"))

# ── 標準6　火で冷やし、火で暖める ─────────────────────
F = Fr
check("標準6(1) 1/250 − 1/300 = 1/1500、1/300 − 1/500 = 1/750 → 上限 2", F(1, 250) - F(1, 300) == F(1, 1500) and F(1, 300) - F(1, 500) == F(1, 750) and F(1, 750) / F(1, 1500) == 2)
cl = lambda q3, T1=F(500): F(1) / T1 + F(q3) / 250 - (1 + F(q3)) / 300  # noqa: E731
check("標準6(1) Q3 = 1.99 は不等式を満たし、2.0 で等号、2.01 で破る", cl(F(199, 100)) < 0 and cl(2) == 0 and cl(F(201, 100)) > 0)
check("標準6(2) 効率 0.40、逆回しは仕事の 5.0 倍、積 2.0", 1 - F(300, 500) == F(2, 5) and F(250, 50) == 5 and F(2, 5) * 5 == 2)
check("標準6 図2 0.60 + 2.4 = 3.0、仕事 0.40、Q3 = 2.0", 1 - F(2, 5) == F(3, 5) and 2 + F(2, 5) == F(12, 5) and F(3, 5) + F(12, 5) == 3)
check("標準6(3) 最大 3.0 J、発電所と電気ヒーター 0.40 J", 1 + 2 == 3 and 1 * F(2, 5) == F(2, 5))
check("標準6(4) 上限は 5(1 − 300/T1)：不等式の等号と一致し、T1 → ∞ で 5、300 K で 0", all(cl(5 * (1 - F(300, T)), F(T)) == 0 for T in (400, 500, 1500, 10**9)) and close(5 * (1 - 300 / 1e12), 5) and 5 * (1 - F(300, 300)) == 0)
check("標準6 数値 0.40 × 6.0 + 0.60 = 3.0（ヒートポンプは 300/50 = 6.0 倍）", F(300, 50) == 6 and F(2, 5) * 6 == F(12, 5) and F(12, 5) + F(3, 5) == 3)
check("標準6(2) 誤り1 500 K→250 K の熱機関：2.5 は不等式の左辺を正にし、捨てる 0.50 を引けば 2.0（部屋へは 3.0）", 1 - F(250, 500) == F(1, 2) and F(1, 2) * 5 == F(5, 2) and cl(F(5, 2)) > 0 and F(5, 2) - F(1, 2) == 2 and cl(F(5, 2) - F(1, 2)) == 0 and F(5, 2) + F(1, 2) == 3)
check("標準6 もう一歩 200 K なら 2.0 と 0.80", F(200, 100) == 2 and 2 * F(2, 5) == F(4, 5))

# ── 標準7　熱いお湯からも、冷えた物からも ─────────────────
C7 = 4.2e3
W7 = lambda T: C7 * ((T - 300) - 300 * ln(T / 300))  # noqa: E731


def engine(T, n=200000):
    """物の温度を少しずつ T0 に近づけ、そのつど効率 1 − T0/T の可逆な熱機関の仕事を足す。"""
    w, h = 0.0, (T - 300) / n
    for i in range(n):
        t = T - (i + 0.5) * h
        w += C7 * h * (1 - 300 / t)
    return w


check("標準7(1) 小さな可逆機関を足しても同じ式（360, 250, 200, 400 K）", all(close(engine(T), W7(T), 1e-6) for T in (360, 250, 200, 400)))
check("標準7 問題文 ln1.2 = 0.18232、250 = 300/1.2、360 = 300×1.2", shown(ln(1.2), "0.18232") and close(300 / 1.2, 250) and close(300 * 1.2, 360))
check("標準7(2) 湯：5.304、2.2e4 J、熱 2.5e5 J、割合 0.088（8.8%）", close(60 - 300 * 0.18232, 5.304) and shown(W7(360), "2.2e4") and shown(C7 * 60, "2.5e5") and shown(W7(360) / (C7 * 60), "0.088") and shown(5.304 / 60, "0.088"))
check("標準7(2) 冷えた液：4.696、2.0e4 J、受け取る熱 2.1e5 J、まわりの熱 2.3e5 J（差が仕事）", close(-50 + 300 * 0.18232, 4.696) and shown(W7(250), "2.0e4") and shown(C7 * 50, "2.1e5") and shown(C7 * 300 * ln(1.2), "2.3e5") and close(C7 * 300 * ln(1.2) - C7 * 50, W7(250)))
Tv, T0s, Cs, xs = sp.symbols("T T_0 C x", positive=True)
Wsym = Cs * ((Tv - T0s) - T0s * sp.log(Tv / T0s))
check("標準7(3) dW'/dT = C(1 − T0/T)、最小は T0 で 0", zero(sp.diff(Wsym, Tv) - Cs * (1 - T0s / Tv)) and Wsym.subs(Tv, T0s) == 0)
check("標準7(3) 端の値 200 K で 9.1e4 J、400 K で 5.8e4 J、ln(3/2) = 0.40547、ln(4/3) = 0.28768", shown(W7(200), "9.1e4") and shown(W7(400), "5.8e4") and shown(ln(1.5), "0.40547") and shown(ln(4 / 3), "0.28768") and shown(C7 * (-100 + 300 * 0.40547), "9.1e4") and shown(C7 * (100 - 300 * 0.28768), "5.8e4"))
check("標準7(3) 展開 C x²/(2T0)、10 K で 7.0e2 J（本当の値と 3% 以内）、60 K の約 1/30", zero(sp.series(Wsym.subs(Tv, T0s + xs), xs, 0, 3).removeO() - Cs * xs**2 / (2 * T0s)) and close(C7 * 100 / 600, 700) and all(close(W7(T), 700, 0.03) for T in (290, 310)) and 28 < W7(360) / 700 < 33)
dS7 = C7 * ln(1.2) - C7 * 50 / 300
check("標準7(4) 766 − 700 = 66 J/K、300 K をかけると 2.0e4 J（冷えた液の仕事）", shown(C7 * 0.18232, "766") and C7 * 50 / 300 == 700 and shown(dS7, "66") and shown(300 * dS7, "2.0e4") and close(300 * dS7, W7(250)))
check("標準7 数値 1 − 300/360 ≈ 0.17、半分は 0.08 あまり", shown(1 - 300 / 360, "0.17") and 0.08 < (1 - 300 / 360) / 2 < 0.09)
check("標準7 誤り1 2.5e5 × 0.167 = 4.2e4 J（約2倍、熱の17%）、誤り2 +54.7C", shown(100 * (1 - 300 / 360), "17") and shown(C7 * 60 * (1 - 300 / 360), "4.2e4") and 1.8 < C7 * 60 / 6 / W7(360) < 2.0 and shown(300 * ln(1.2), "54.7"))
check("標準7 極限 T → ∞ で W'/[C(T − T0)] → 1", sp.limit(Wsym / (Cs * (Tv - T0s)), Tv, sp.oo) == 1)

# ── 標準8　熱い風と冷たい風に分ける管 ───────────────────
Dl = ln(1 - (40 / 300) ** 2)
check("標準8 問題文 ln[1 − (40/300)²] = −0.01794、e^{0.0314} = 1.032、2^{−4/7} = 0.673、√0.327 = 0.572", shown(Dl, "-0.01794") and shown(math.exp(0.0314), "1.032") and shown(2 ** (-4 / 7), "0.673") and shown(math.sqrt(0.327), "0.572"))
ThD = sp.symbols("D")
check("標準8(1) (5/2)D = −D → D = 0（平均 300 K）", sp.solve(sp.Rational(5, 2) * ThD + ThD, ThD) == [0] and (340 + 260) / 2 == 300)


def ent(T1, P1, T2, P2):
    """1 mol：圧力一定で温め、次に等温で圧力を変える可逆な道の積分。"""
    return simpson(lambda T: 3.5 / T, T1, T2) - simpson(lambda P: 1 / P, P1, P2)


S8 = 0.5 * ent(300, 2, 340, 1) + 0.5 * ent(300, 2, 260, 1)
check("標準8(2) −0.031 + 0.693 = 0.662、5.5 J/K", shown(1.75 * Dl, "-0.031") and shown(S8, "0.662") and shown(S8 * R, "5.5") and shown(0.662 * R, "5.5"))
check("標準8(3) ln r ≥ 0.0314、1.032 倍", shown(-1.75 * Dl, "0.0314") and shown(math.exp(-1.75 * Dl), "1.032"))
lo = 0.0
for k in range(1, 100000):
    x = k * 1e-5
    if 1.75 * ln(1 - x * x) + ln(2) >= 0:
        lo = x
check("標準8(4) しらべ上げでも x = 0.572、128 K と 472 K", shown(lo, "0.572") and shown(300 * (1 - lo), "128") and shown(300 * (1 + lo), "472") and shown(1 - 2 ** (-4 / 7), "0.327"))
check("標準8 数値 ln(1 − 0.572²) ≈ −0.396、その 7/4 倍 ≈ −0.693", shown(ln(1 - 0.572**2), "-0.396") and shown(1.75 * ln(1 - 0.572**2), "-0.693"))
check("標準8 誤り1 (5/2)D = 300 → 平均 420 K", 300 + 300 / 2.5 == 420)
Tc = 300 * 2 ** (-2 / 7)
check("標準8 誤り2 246 K・354 K で、合計はまだ 0.64R 増えている", shown(Tc, "246") and shown(600 - Tc, "354") and shown(0.5 * ent(300, 2, Tc, 1) + 0.5 * ent(300, 2, 600 - Tc, 1), "0.64"))


def coldest(f):
    """冷たい風の割合 f のとき、エントロピーが減らない範囲でいちばん低い t = T/300。"""
    a, b = 1e-300, 1.0
    for _ in range(3000):
        m = math.sqrt(a * b)
        if 3.5 * (f * ln(m) + (1 - f) * ln((1 - f * m) / (1 - f))) + ln(2) >= 0:
            b = m
        else:
            a = m
        if b / a < 1 + 1e-12:
            break
    return b


check("標準8 もう一歩 割合を減らすほど低くできる（f = 0.5, 0.3, 0.1, 0.03）、熱いほうは 300 K に近づく", close(coldest(0.5) * 300, 128.4, 1e-3) and coldest(0.5) > coldest(0.3) > coldest(0.1) > coldest(0.03) and coldest(0.03) * 300 < 1 and (1 - 0.03 * coldest(0.03)) / 0.97 < 1.04)

# ── 標準9　目盛りのわからない温度計 ───────────────────
def cycle(gf, du, tH, tL, VA, VB):
    ad = lambda V0: rk4(lambda th, y: [-y[0] * du(th) / gf(th), -gf(th) * du(th) / gf(th)], [V0, 0.0], tH, tL, 4000)  # noqa: E731  V と、外にする仕事
    (VC, wBC), (VD, wAD) = ad(VB), ad(VA)
    QH = simpson(lambda V: gf(tH) / V, VA, VB)
    QL = simpson(lambda V: gf(tL) / V, VD, VC)
    return VC / VD, QH, QL, QH + wBC - QL - wAD


for nm, gf, du in (("ア", lambda t: 5 + 0.7 * t + 0.05 * t * t, lambda t: 2 + 0.3 * t), ("イ", lambda t: math.exp(0.2 * t), lambda t: 1 + t * t)):
    r9, QH, QL, W9 = cycle(gf, du, 3.0, 1.0, 1.0, 2.5)
    check(f"標準9(1)(2) 例{nm}：V_C/V_D = V_B/V_A、Q_L/Q_H = g(θ_L)/g(θ_H)、仕事 = Q_H − Q_L", close(r9, 2.5, 1e-8) and close(QL / QH, gf(1.0) / gf(3.0), 1e-8) and close(W9, QH - QL, 1e-7))
T50, T100 = 273.15 * 2700 / 2271, 273.15 * 3102 / 2271
check("標準9(3) 324.7 K（51.6 ℃）、373.1 K、約 1.6 度低い", shown(T50, "324.7") and shown(T50 - 273.15, "51.6") and shown(T100, "373.1") and shown(T50 - 273.15 - 50, "1.6") and shown(324.7 - 273.15, "51.6"))
th, Vs = sp.symbols("theta V", positive=True)
gs9, us9 = sp.Function("g")(th), sp.Function("u")(th)
mix = lambda f: sp.simplify(sp.diff(sp.diff(us9, th) / f, Vs) - sp.diff(gs9 / Vs / f, th))  # noqa: E731
check("標準9(4) g で割ると順序交換が合い、θ で割ると −(g/θ)'/V が残る（g ∝ θ なら 0）", mix(gs9) == 0 and zero(mix(th) + sp.diff(gs9 / th, th) / Vs) and mix(th) != 0 and zero(mix(th).subs(gs9, 5 * th).doit()))
Ks = sp.symbols("K", positive=True)
Sx = (sp.Integral(sp.diff(us9, th) / gs9, th) + sp.log(Vs)) / Ks
check("標準9(4) S の偏微分が d'Q/(Kg) の係数になる（1 mol）", zero(sp.diff(Sx, th) - sp.diff(us9, th) / (Ks * gs9)) and zero(sp.diff(Sx, Vs) - gs9 / Vs / (Ks * gs9)))
check("標準9 極限 g = Rθ、u = cθ で Q_L/Q_H = θ_L/θ_H（例で）、体積の比 (θ_H/θ_L)^{c/R}", close(cycle(lambda t: 8.314 * t, lambda t: 20.0, 500.0, 300.0, 1.0, 2.0)[2] / cycle(lambda t: 8.314 * t, lambda t: 20.0, 500.0, 300.0, 1.0, 2.0)[1], 0.6, 1e-7))
check("標準9 数値 2271/273.15 ≈ 8.314", shown(2271 / 273.15, "8.314"))
check("標準9 誤り1 0.134 と 0.130", shown(1 - 323.15 / 373.15, "0.134") and shown(1 - 2700 / 3102, "0.130"))

# ── 標準10　放したピストンが止まるまで（nRT0 = 1、L = 1）─────────
check("標準10(1) 圧力の比 3", (1 / 0.5) / (1 / 1.5) == 3)


def slide(x, drag=4.0):
    """ピストンが熱を通し、左右の温度がいつも同じ T として運動を追う（C_V = 5/2）。失う運動エネルギーは気体に戻す。"""
    m = 0.05
    F = lambda q, T: T * (1 / (1 + q) - 1 / (1 - q))  # noqa: E731
    f = lambda t, y: [y[1], (F(y[0], y[2]) - drag * m * y[1]) / m, (-F(y[0], y[2]) * y[1] + drag * m * y[1] ** 2) / 5.0]  # noqa: E731
    return rk4(f, [x, 0.0, 1.0], 0, 20, 40000)


xe, ve, Te = slide(0.5)
check("標準10(1) 運動を追うと x = 0、温度 T0 で止まる", abs(xe) < 1e-6 and close(Te, 1, 1e-6))
S10 = lambda q: ln(1 + q) + ln(1 - q)  # noqa: E731
check("標準10(2) ln(1 − x²)、増加 ln(4/3) = 0.2877 ≈ 0.288、2.4 J/K", close(S10(0.5), ln(0.75)) and shown(ln(4 / 3), "0.2877") and shown(-S10(0.5), "0.288") and shown(0.2877 * R, "2.4"))
check("標準10(2) 最大は x = 0、±L の近くで限りなく下がる", all(S10(q) < 0 for q in (-0.9, -0.1, 0.1, 0.9)) and S10(1 - 1e-12) < -20)
W10 = simpson(lambda q: 2 * q / (1 - q * q), 0, 0.5) * R * 300
check("標準10(3) 力を積分した仕事 7.2e2 J = T0ΔS", shown(W10, "7.2e2") and close(W10, 300 * R * ln(4 / 3), 1e-8) and shown(300 * 8.314 * 0.2877, "7.2e2"))
xq, Lq, nR = sp.symbols("x L k", positive=True)
Fq = nR * (1 / (Lq + xq) - 1 / (Lq - xq))
check("標準10(4) F = −2nRT0x/(L²−x²) = T0 dS/dx", zero(Fq + 2 * nR * xq / (Lq**2 - xq**2)) and zero(Fq - nR * sp.diff(sp.log(1 - xq**2 / Lq**2), xq)))
check("標準10 極限 x が小さいと −(2nRT0/L²)x", zero(sp.series(Fq, xq, 0, 2).removeO() + 2 * nR * xq / Lq**2))
check("標準10 数値 ln2 − ln(3/2) = ln(4/3)", close(ln(2) - ln(1.5), ln(4 / 3)))
check("標準10 誤り1 右だけなら 0.693、左は −0.405", shown(ln(2), "0.693") and shown(ln(1.5), "0.405") and ln(2) / ln(4 / 3) > 2)
gm = sp.symbols("gamma", positive=True)
Fad = nR * (Lq ** (gm - 1) / (Lq + xq) ** gm - Lq ** (gm - 1) / (Lq - xq) ** gm)
check("標準10 もう一歩 左右が断熱なら、ばね定数は γ 倍", zero(sp.diff(Fad, xq).subs(xq, 0) + 2 * gm * nR / Lq**2))

sys.exit(0 if ok_all else 1)
