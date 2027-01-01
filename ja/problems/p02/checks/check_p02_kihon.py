#!/usr/bin/env python3
"""問題集 第2巻「近似の技術」基本1〜9 の検算（甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の式と数値を、解説の式をなぞらずに、SymPy（式）と
数値（三平方の定理・1回ずつの計算・数値積分・乱数での抜き取り）で確かめる。書式は problems/p01/checks と同じ。
使い方: python3 -B ja/problems/p02/checks/check_p02_kihon.py"""
import cmath
import math
import random
from decimal import ROUND_HALF_UP, Decimal
from fractions import Fraction as Fr

import sympy as sp
from scipy.integrate import quad

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def eq(a, b):
    return sp.simplify(sp.expand(a - b)) == 0


def close(a, b, tol=1e-9):
    return abs(a - b) <= tol * max(1.0, abs(b))


def shown(exact, text):
    """解説に書いた丸めた値 text が、丸める前の値 exact を同じけた数で四捨五入したものか"""
    v = Decimal(str(sp.N(sp.sympify(exact), 30)))
    return v.quantize(Decimal(text), rounding=ROUND_HALF_UP) == Decimal(text)


x, t = sp.symbols("x t", real=True)
pos = lambda n: sp.Symbol(n, positive=True)
rnd = random.Random(2)

# ── 基本1　少しのゆるみが、大きな高さになる ─────────────────
a, dl = 50.0, 0.010
h_ex = math.sqrt((a + dl / 2) ** 2 - a**2)
h1 = math.sqrt(a * dl)
check("基本1(1) h ≈ √(aδ) = √0.50 ≈ 0.71 m（三平方の定理の値 0.70712 m とも一致）", shown(sp.sqrt(sp.Rational(1, 2)), "0.71") and shown(h_ex, "0.71") and close(a * dl, 0.5))
A1, H1 = pos("a"), pos("h")
check("基本1(1) √(a²+h²) = a + h²/(2a) − …（h の2次まで）、2倍して a を引くと δ = h²/a", eq(sp.series(sp.sqrt(A1**2 + H1**2), H1, 0, 4).removeO(), A1 + H1**2 / (2 * A1)))
f1 = sp.sqrt(1 + x)
check("基本1(2) f' = (1/2)(1+x)^(−1/2)、f'' = −(1/4)(1+x)^(−3/2)、|f''| <= 1/4（x >= 0）", eq(sp.diff(f1, x), (1 + x) ** sp.Rational(-1, 2) / 2) and eq(sp.diff(f1, x, 2), -(1 + x) ** sp.Rational(-3, 2) / 4) and all(abs(-(1 + q) ** -1.5 / 4) <= 0.25 for q in (0, 1e-4, 0.3, 5)))
x1 = 0.5 / 2500
r1 = abs(sp.N(sp.sqrt(1 + sp.Rational(1, 5000)), 40) - 1 - sp.Rational(1, 10000)) / sp.Rational(1, 10000)
check("基本1(2) x = 2.0×10⁻⁴、ずれの割合の上限 x/4 = 5.0×10⁻⁵（本当の割合はこれより小さく、99%以上）", close(x1, 2e-4) and close(x1 / 4, 5e-5) and 0.99 * 5e-5 < float(r1) < 5e-5)
check("基本1(3) ゆるみ 2.0 cm で h = 1.0 m（√2 倍）。三平方の定理でも 1.0 m", close(math.sqrt(50 * 0.020), 1.0) and shown(math.sqrt(50.01**2 - 50**2), "1.0") and close(1.0 / h1, math.sqrt(2)))
check("基本1(3) 横に 10 cm：のび 0.10²/50 = 0.20 mm（三平方の定理の値でも）", close(0.1**2 / 50 * 1e3, 0.20) and shown(2 * (sp.sqrt(sp.Integer(2500) + sp.Rational(1, 100)) - 50) * 1000, "0.20"))
check("基本1 確かめ 50.005² − 50² = 100.005 × 0.005 = 0.500025", Fr(50005, 1000) ** 2 - 2500 == Fr(100005, 1000) * Fr(5, 1000) == Fr(500025, 10**6))
check("基本1 確かめ h/δ = √(a/δ) ≈ 71 倍", shown(math.sqrt(a / dl), "71") and shown(h_ex / dl, "71"))
check("基本1 誤り 片側を a+δ とすると √(2aδ) = 1.0 m、戻すとゆるみ 2.0 cm", close(math.sqrt(2 * a * dl), 1.0) and close(1.0**2 / a, 0.020) and shown(math.sqrt((a + dl) ** 2 - a**2), "1.0"))
check("基本1 誤り 高さ2倍（1.4 m）のゆるみは4倍の 4.0 cm", shown(2 * sp.sqrt(sp.Rational(1, 2)), "1.4") and close((2 * h1) ** 2 / a, 0.040))
F1, h01 = 10.0, 0.10
check("基本1 もう一歩 のびないロープのゆるみ 0.20 mm で h = 0.10 m、2T·h/√(a²+h²) = F から T ≈ 2500 N（F の 250 倍）", shown(math.sqrt((a + 0.0001) ** 2 - a**2), "0.10") and close(F1 * math.hypot(a, h01) / (2 * h01), 2500, 1e-4) and 2500 / F1 == 250)

# ── 基本2　指数関数かどうかを、グラフで見分ける ───────────────
T2 = [0, 10, 20, 30, 40]
yA, lA = ["80", "48", "28.8", "17.3", "10.4"], ["4.38", "3.87", "3.36", "2.85", "2.34"]
yB, lB = ["80", "40", "26.7", "20", "16"], ["4.38", "3.69", "3.28", "3.00", "2.77"]
check("基本2 表の A = 80·0.6^(t/10)、B = 80/(1+t/10) を丸めた値", all(shown(80 * sp.Rational(3, 5) ** (k // 10), s) for k, s in zip(T2, yA)) and all(shown(sp.Rational(80, 1 + k // 10), s) for k, s in zip(T2, yB)))
check("基本2 表の ln y は、表の y の自然対数を丸めた値", all(shown(math.log(float(y)), s) for y, s in zip(yA + yB, lA + lB)))
dA = [Decimal(lA[i]) - Decimal(lA[i + 1]) for i in range(4)]
dB = [Decimal(lB[i]) - Decimal(lB[i + 1]) for i in range(4)]
check("基本2(1) A の ln y は 0.51 ずつ、B は 0.69、0.41、0.28、0.23 ずつ減る", dA == [Decimal("0.51")] * 4 and dB == [Decimal(s) for s in ("0.69", "0.41", "0.28", "0.23")])
check("基本2(2) k = (4.38 − 2.34)/40 = 0.051、0.693/0.051 ≈ 13.6 s", Fr(438 - 234, 100) / 40 == Fr(51, 1000) and shown(0.693 / 0.051, "13.6") and shown(10 * math.log(2) / -math.log(0.6), "13.6"))
check("基本2(2) A の 60 s：10.4 × 0.6 × 0.6 ≈ 3.7（80·0.6⁶ でも 3.7）", shown(10.4 * 0.36, "3.7") and shown(80 * 0.6**6, "3.7"))
check("基本2(2) 10 s ごとの倍率 48/80、28.8/48、17.3/28.8、10.4/17.3 はどれも 0.60", all(shown(float(yA[i + 1]) / float(yA[i]), "0.60") for i in range(4)))
yy = 80 / (1 + t / 10)
check("基本2(3) dy/dt = −8/(1+t/10)² = −y²/800、(ln y)' = −y/800", eq(sp.diff(yy, t), -8 / (1 + t / 10) ** 2) and eq(sp.diff(yy, t), -(yy**2) / 800) and eq(sp.diff(sp.log(yy), t), -yy / 800))
check("基本2(3) B の 60 s：80/7 ≈ 11.4、減る割合 80 mm で 10%、16 mm で 2%、A は 5.1%", shown(sp.Rational(80, 7), "11.4") and Fr(80, 800) == Fr(1, 10) and Fr(16, 800) == Fr(2, 100) and close(0.051 * 100, 5.1))
check("基本2 はじめは B のほうが A より速く減る（10% > 5.1%）", 0.1 > 0.051)
check("基本2(3) y'/y は A・B とも負で、大きさは A が一定、B が y に比例。減る量は A が y に、B が y² に比例", all(sp.simplify(sp.diff(q, t) / q).subs(t, 7) < 0 for q in (yy, 80 * sp.exp(-sp.Rational(51, 1000) * t))) and eq(-sp.diff(yy, t) / yy / yy, sp.Rational(1, 800)) and eq(-sp.diff(yy, t) / yy**2, sp.Rational(1, 800)))
check("基本2 確かめ B の 10 s ごとの倍率 (1+t/10)/(2+t/10) → 1、0.50、0.67、0.75、0.80", eq(yy.subs(t, t + 10) / yy, (1 + t / 10) / (2 + t / 10)) and sp.limit((1 + t / 10) / (2 + t / 10), t, sp.oo) == 1 and [shown(sp.Rational(k + 1, k + 2), s) for k, s in enumerate(("0.50", "0.67", "0.75", "0.80"))] == [True] * 4)
check("基本2 確かめ B が半分になる時間 80→40 は 10 s、40→20 は 20 s", yy.subs(t, 10) == 40 and yy.subs(t, 30) == 20)
check("基本2 誤り 1/10 を忘れると t = 0 で −80 mm/s、正しくは −8 mm/s", sp.diff(yy, t).subs(t, 0) == -8 and (-80 / (1 + t / 10) ** 2).subs(t, 0) == -80)
check("基本2 もう一歩 1/y = 1/80 + t/800", eq(1 / yy, sp.Rational(1, 80) + t / 800))

# ── 基本3　同じ水で、何回に分けてすすぐか ───────────────────


def rinse(n, total=12, keep=1):
    """1回ずつ、水を加えて薄め、keep だけ残す計算を n 回くり返す。残る汚れの割合"""
    d = Fr(1)
    for _ in range(n):
        d = d * Fr(keep) / (Fr(keep) + Fr(total, n))
    return d


check("基本3(1) 1回ずつの計算で n = 1, 2, 4, 12 → 1/13, 1/49, 1/256, 1/4096", [rinse(n) for n in (1, 2, 4, 12)] == [Fr(1, 13), Fr(1, 49), Fr(1, 256), Fr(1, 4096)])
check("基本3(1) 1/(1+12/n)^n と一致（n = 1〜40）", all(rinse(n) == 1 / (1 + Fr(12, n)) ** n for n in range(1, 41)))
xp = pos("x")
check("基本3(2) (1+x/2)² = 1+x+x²/4、比 = 1 + x²/(4(1+x))", eq((1 + xp / 2) ** 2, 1 + xp + xp**2 / 4) and eq((1 + xp / 2) ** 2 / (1 + xp), 1 + xp**2 / (4 * (1 + xp))))
ex = xp**2 / (4 * (1 + xp))
check("基本3(2) x²/(4(1+x)) は x とともに増え、小さい x で x²/4、大きい x で x/4", all(float(sp.diff(ex, xp).subs(xp, q)) > 0 for q in (0.01, 0.5, 3, 50)) and sp.limit(ex / (xp**2 / 4), xp, 0) == 1 and sp.limit(ex / (xp / 4), xp, sp.oo) == 1)
check("基本3(2) x = 12 で 13/49 ≈ 0.27 倍、x = 1 で 2/2.25 ≈ 0.89 倍", shown(sp.Rational(13, 49), "0.27") and Fr(13, 49) == Fr(13) / (1 + Fr(6)) ** 2 and shown(2 / sp.Rational(9, 4), "0.89"))
check("基本3(3) ln(1+x) < x（面積を数値積分で。x = 0.001〜100）", all(quad(lambda s: 1 / s, 1, 1 + q)[0] < q for q in (0.001, 0.1, 1.6, 12, 100)))
check("基本3(3) どの n でも残る割合 > e^(−12)（n = 1〜3000）", all(n * math.log1p(12 / n) < 12 for n in range(1, 3001)))
check("基本3(3) 20.1² ≈ 404、404² ≈ 1.6×10⁵、e^12 も 1.6×10⁵、e³ ≈ 20.1", shown(20.1**2, "404") and shown(404**2 / 1e5, "1.6") and shown(math.exp(12) / 1e5, "1.6") and shown(math.exp(3), "20.1"))
check("基本3(3) 12回では1回のときの約 300 分の1（4096/13 = 315）", 290 < 4096 / 13 < 320)
nn = pos("n")
check("基本3 確かめ（極限）n ln(1+12/n) → 12", sp.limit(nn * sp.log(1 + 12 / nn), nn, sp.oo) == 12)
check("基本3 確かめ 1/4096 は限度のおよそ 40 倍", shown(math.exp(12) / 4096, "40"))
check("基本3 誤り v を忘れると (n/12)^n：n = 1 で 1/12、n = 12 で1", Fr(1, 12) ** 1 == Fr(1, 12) and Fr(12, 12) ** 12 == 1)
check("基本3 誤り 1/13 は e^(−12) よりずっと大きい", 1 / 13 > 1000 * math.exp(-12))
check("基本3 もう一歩 残る水 v/2 なら1回で 1/25、限度は e^(−24)", rinse(1, 12, Fr(1, 2)) == Fr(1, 25) and sp.limit(nn * sp.log(1 + 24 / nn), nn, sp.oo) == 24)

# ── 基本4　走る車を追うカメラの、向きの変わる速さ ───────────────
va, aa = pos("v"), pos("a")
ph = sp.atan(va * t / aa)
check("基本4(1) dφ/dt = va/(a²+v²t²)", eq(sp.diff(ph, t), va * aa / (aa**2 + va**2 * t**2)))
phn = lambda s: math.atan2(24 * s, 12)
rate = lambda s: 2 / (1 + 4 * s * s)
check("基本4(2) φ = arctan 2t、dφ/dt = 2/(1+4t²)（差分商と一致）", all(close((phn(s + 1e-5) - phn(s - 1e-5)) / 2e-5, rate(s), 1e-7) for s in (-2, -0.7, 0, 0.5, 1.3)))
check("基本4(2) いちばん大きいのは t = 0 の 2 rad/s、±0.5 s で 1 rad/s、φ = ±π/4", max(rate(-2 + 0.01 * k) for k in range(401)) == rate(0) == 2 and rate(0.5) == rate(-0.5) == 1 and close(phn(0.5), math.pi / 4) and close(phn(-0.5), -math.pi / 4))
check("基本4(2) グラフの両端 t = ±2 s で 2/17 ≈ 0.12 rad/s", close(rate(2), 2 / 17) and rate(2) == rate(-2) and shown(sp.Rational(2, 17), "0.12"))
check("基本4(3) va/L²、cos φ = a/L（乱数の時刻で、車の位置から計算）", all(close(24 * 12 / (12**2 + (24 * s) ** 2), 24 * math.cos(phn(s)) / math.hypot(12, 24 * s)) and close(math.cos(phn(s)), 12 / math.hypot(12, 24 * s)) for s in [rnd.uniform(-3, 3) for _ in range(50)]))


def split(s):
    """速度 (24, 0) を、見ている線に沿った分と直角な分に分ける（矢印の計算）"""
    px, py = 24 * s, 12.0
    L = math.hypot(px, py)
    return 24 * px / L, 24 * py / L, L


check("基本4(3) 直角な分 = v·a/L、沿った分 = dL/dt（距離だけを変える）", all(close(split(s)[1], 24 * 12 / split(s)[2]) and close(split(s)[0], (split(s + 1e-5)[2] - split(s - 1e-5)[2]) / 2e-5, 1e-6) for s in (-1.1, 0.3, 0.5, 2)))
check("基本4 確かめ −0.5〜0.5 s の平均 π/2 ≈ 1.57 rad/s は 1 と 2 のあいだ", shown(sp.pi / 2, "1.57") and close(quad(rate, -0.5, 0.5)[0], math.pi / 2) and 1 < math.pi / 2 < 2)
check("基本4 確かめ 全部の時刻で積分すると π", close(quad(rate, -math.inf, math.inf)[0], math.pi, 1e-8))
check("基本4 誤り v/a を忘れると t = 0 で1、正しくは2", 1 / (1 + 0) == 1 and rate(0) == 2)
check("基本4 誤り v/L は t = 0 で2（同じ）、t = 0.5 s で L = 12√2 m、約 1.41 rad/s", 24 / 12 == 2 and close(math.hypot(12, 12), 12 * math.sqrt(2)) and shown(sp.sqrt(2), "1.41") and close(24 / math.hypot(12, 12), math.sqrt(2)))
check("基本4 もう一歩 a = 6 m でいちばん大きい値 4 rad/s", 24 / 6 == 4)

# ── 基本5　近い側と遠い側で、引く力はどれだけ違うか ───────────────
e = sp.symbols("e")
f5 = (1 - e) ** -2
ser = lambda g, n: sp.expand(sp.series(g, e, 0, n + 1).removeO())
check("基本5(1) f(ε) ≈ 1+2ε+3ε²、f(−ε) ≈ 1−2ε+3ε²", ser(f5, 2) == 1 + 2 * e + 3 * e**2 and ser((1 + e) ** -2, 2) == 1 - 2 * e + 3 * e**2)
ep = sp.Rational(1, 60)
near5, far5 = 1 + 2 * ep + 3 * ep**2, 1 - 2 * ep + 3 * ep**2
exN, exF = sp.Rational(3600, 3481), sp.Rational(3600, 3721)
check("基本5(1) 1.0342 と 0.9675。正確な値 1.03418…、0.96748… も四捨五入で同じ", shown(near5, "1.0342") and shown(far5, "0.9675") and shown(exN, "1.0342") and shown(exF, "0.9675") and str(sp.N(exN, 12)).startswith("1.03418") and str(sp.N(exF, 12)).startswith("0.96748"))
check("基本5(1) 2ε = 0.03333…、3ε² = 0.00083…", str(sp.N(2 * ep, 10)).startswith("0.03333") and str(sp.N(3 * ep**2, 10)).startswith("0.00083"))
check("基本5(2) 近い側 +3.4%、遠い側 −3.3%（正確な値でも）、1次 3.33%、2次 0.08%", all(shown(100 * (q - 1), "3.4") for q in (near5, exN)) and all(shown(100 * (1 - q), "3.3") for q in (far5, exF)) and shown(200 * ep, "3.33") and shown(300 * ep**2, "0.08"))
check("基本5(3) 係数は 1, 2, 3, 4、(−2)(−3)(−4)/6 = −4", [ser(f5, 3).coeff(e, k) for k in range(4)] == [1, 2, 3, 4] and Fr(-2 * -3 * -4, 6) == -4)
Dd, Ss = f5 - f5.subs(e, -e), f5 + f5.subs(e, -e)
check("基本5(3) D は奇数次だけ、S は偶数次だけ（9次まで）、D ≈ 4ε+8ε³、S ≈ 2+6ε²", all(ser(Dd, 9).coeff(e, k) == 0 for k in range(0, 10, 2)) and all(ser(Ss, 9).coeff(e, k) == 0 for k in range(1, 10, 2)) and ser(Dd, 3) == 4 * e + 8 * e**3 and ser(Ss, 3) == 2 + 6 * e**2)
check("基本5(3) ずれ 2ε² = 2/3600 ≈ 0.00056（約 0.06%）、正確なずれでも 0.06%", shown(2 * ep**2, "0.00056") and shown(200 * ep**2, "0.06") and shown(100 * ((exN - exF) / (4 * ep) - 1), "0.06"))
check("基本5 確かめ 1.0341856 − 0.9674819 = 0.0667037、4ε = 0.0666667、差 0.000037 = 8ε³", shown(exN, "1.0341856") and shown(exF, "0.9674819") and shown(exN - exF, "0.0667037") and shown(4 * ep, "0.0666667") and shown(exN - exF - 4 * ep, "0.000037") and shown(8 * ep**3, "0.000037"))
check("基本5 確かめ D = 4ε/(1−ε²)²、ε → 0 で D → 0、S → 2", eq(Dd, 4 * e / (1 - e**2) ** 2) and sp.limit(Dd, e, 0) == 0 and sp.limit(Ss, e, 0) == 2)
check("基本5 誤り 2次の係数を1とすると 1.0336 と 0.9669", shown(1 + 2 * ep + ep**2, "1.0336") and shown(1 - 2 * ep + ep**2, "0.9669"))

# ── 基本6　くり返し足される量は、どこで落ち着くか ───────────────


def dose(every, add, n):
    """every 時間ごとに add を加える。n 回目の直後と、その次の直前の量を、1回ずつ追う（半分になる時間は8時間）"""
    y = 0.0
    for _ in range(n):
        y += add
        after = y
        y *= math.exp(-math.log(2) / 8 * every)
    return after, y


check("基本6(1) 1回ずつの計算で直後 1, 1.5, 1.75, 1.875, 1.9375（単位 D）、直前はその半分", all(close(dose(8, 1, n)[0], v) and close(dose(8, 1, n)[1], v / 2) for n, v in enumerate((1, 1.5, 1.75, 1.875, 1.9375), 1)))
check("基本6(1) P_n = 2D(1 − 1/2^n)、行き先は 2D と D", all(close(dose(8, 1, n)[0], 2 * (1 - 0.5**n)) for n in range(1, 20)) and close(dose(8, 1, 60)[0], 2) and close(dose(8, 1, 60)[1], 1))
check("基本6(2) 90%をはじめてこえるのは4回目（t = 24 時間、93.75% ≈ 94%）", next(n for n in range(1, 50) if dose(8, 1, n)[0] > 1.8) == 4 and 3 * 8 == 24 and shown(sp.Rational(9375, 100), "94"))
Pk = (2 + sp.sqrt(2)) / 2
check("基本6(3) 4時間ごとに D/2：直後 (2+√2)/2 ≈ 1.71、直前 (1+√2)/2 ≈ 1.21（1回ずつの計算と一致）", close(dose(4, 0.5, 100)[0], float(Pk)) and close(dose(4, 0.5, 100)[1], (1 + math.sqrt(2)) / 2) and shown(Pk, "1.71") and shown((1 + sp.sqrt(2)) / 2, "1.21"))
check("基本6(3) √2 = 1.414 で計算しても 1.71 と 1.21", shown((2 + 1.414) / 2, "1.71") and shown((1 + 1.414) / 2, "1.21"))
check("基本6(3) 直後と直前の差は D/2 と D で、1/2 倍", close(dose(4, 0.5, 100)[0] - dose(4, 0.5, 100)[1], 0.5) and close(dose(8, 1, 100)[0] - dose(8, 1, 100)[1], 1))
Ps = sp.symbols("P")
check("基本6(4) つり合いの式の解 2D と (2+√2)D/2", sp.solve(sp.Eq(Ps / 2, 1), Ps) == [2] and eq(sp.solve(sp.Eq(Ps * (1 - 1 / sp.sqrt(2)), sp.Rational(1, 2)), Ps)[0], Pk))
check("基本6 確かめ 1.707/1.414 ≈ 1.207", shown(Pk, "1.707") and shown(1.707 / 1.414, "1.207") and shown(Pk / sp.sqrt(2), "1.207"))
check("基本6 確かめ（極限）間隔を長くすると直後は1回に加える量に近づく", close(dose(400, 1, 30)[0], 1))
check("基本6 誤り 2D(1−1/2^(n+1)) は n = 1 で 1.5D、90%は3回目", 2 * (1 - 0.25) == 1.5 and next(n for n in range(1, 9) if 1 - 0.5 ** (n + 1) > 0.9) == 3)
check("基本6 誤り 4時間で 0.75 倍なら8時間で 0.5625 倍、直後は 2D になる", 0.75**2 == 0.5625 and close(0.5 / (1 - 0.75), 2))
check("基本6 もう一歩 細かくした行き先 D/ln 2 ≈ 1.44 D（1/1000 に分けた計算と一致）、1.21 と 1.71 のあいだ", shown(1 / math.log(2), "1.44") and close(dose(8 / 1000, 1 / 1000, 40000)[0], 1 / math.log(2), 1e-3) and 1.21 < 1.44 < 1.71)

# ── 基本7　回してから、また回す ──────────────────────────
rot = lambda z, c0, deg: c0 + cmath.exp(1j * math.radians(deg)) * (z - c0)
zs = [complex(rnd.uniform(-5, 5), rnd.uniform(-5, 5)) for _ in range(30)]
near = lambda p, q: abs(p - q) < 1e-9
check("基本7(1) 0 のまわり 90° → 2 のまわり 90° = −z+2−2i = 点 1−i のまわりの 180°", all(near(rot(rot(z, 0, 90), 2, 90), -z + 2 - 2j) and near(-z + 2 - 2j, rot(z, 1 - 1j, 180)) for z in zs))
check("基本7(1) 三角形 1, 3, 3+i → i, 3i, −1+3i → 1−2i, −1−2i, −1−3i", [complex(round((1j * z).real), round((1j * z).imag)) for z in (1, 3, 3 + 1j)] == [1j, 3j, -1 + 3j] and all(near(rot(rot(z, 0, 90), 2, 90), w) for z, w in zip((1, 3, 3 + 1j), (1 - 2j, -1 - 2j, -1 - 3j))))
check("基本7(2) 逆の順番 = −z+2+2i = 点 1+i のまわりの 180°", all(near(rot(rot(z, 2, 90), 0, 90), -z + 2 + 2j) and near(-z + 2 + 2j, rot(z, 1 + 1j, 180)) for z in zs))
check("基本7(3) 2回目 −90° = z+2+2i", all(near(rot(rot(z, 0, 90), 2, -90), z + 2 + 2j) for z in zs))


def general(c1, a1, c2, a2):
    b = rot(rot(0, c1, a1), c2, a2)
    W = rot(rot(1, c1, a1), c2, a2) - b
    if abs(W - 1) < 1e-9:
        return all(near(rot(rot(z, c1, a1), c2, a2), z + b) for z in zs)
    c0 = b / (1 - W)
    return near(W, cmath.exp(1j * math.radians(a1 + a2))) and all(near(rot(rot(z, c1, a1), c2, a2), rot(z, c0, a1 + a2)) for z in zs)


cases = [(zs[k], rnd.uniform(-180, 180), zs[k + 1], rnd.uniform(-180, 180)) for k in range(20)] + [(zs[k], 70 * k, zs[k + 1], -70 * k) for k in range(5)] + [(zs[k], 200, zs[k + 1], 160) for k in range(3)]
check("基本7(3) 一般の場合（乱数の中心と角、和が 0 と 2π の場合も）", all(general(*q) for q in cases))
check("基本7 確かめ 点 0 は 2−2i へ動き、1−i はそのまん中", near(rot(rot(0, 0, 90), 2, 90), 2 - 2j) and near((0 + 2 - 2j) / 2, 1 - 1j))
check("基本7 確かめ（極限）中心 2 を 0 に近づけると −z", all(abs(rot(rot(z, 0, 90), 1e-9, 90) + z) < 1e-8 for z in zs))
check("基本7 誤り ii z + 2 は z = 2 を 2+2i に動かす、i(iz)+2 = −z+2", 1j * 2 + 2 == 2 + 2j and all(near(1j * (1j * z) + 2, -z + 2) for z in zs))

# ── 基本8　部分積分2回か、割り算1回か ─────────────────────
a8, b8 = pos("a"), pos("b")
Iex, Jex = a8 / (a8**2 + b8**2), b8 / (a8**2 + b8**2)


def num8(a0, b0, g):
    return quad(lambda s: math.exp(-a0 * s) * g(b0 * s), 0, 60 / a0, limit=2000)[0]


cs8 = [(1, 1), (0.7, 2), (2, 0.3), (1, 0.2), (1, 10)]
check("基本8(1)(2) I = a/(a²+b²)、J = b/(a²+b²)（数値積分と一致）", all(close(num8(p, q, math.cos), p / (p * p + q * q), 1e-7) and close(num8(p, q, math.sin), q / (p * p + q * q), 1e-7) for p, q in cs8))
check("基本8(1) I = 1/a − (b/a)J、J = (b/a)I", eq(Iex, 1 / a8 - b8 / a8 * Jex) and eq(Jex, b8 / a8 * Iex))
check("基本8(1) 部分積分の途中の式（X = 1.7、数値積分で）", all(close(quad(lambda s: math.exp(-p * s) * math.cos(q * s), 0, 1.7)[0], 1 / p - math.exp(-p * 1.7) * math.cos(q * 1.7) / p - q / p * quad(lambda s: math.exp(-p * s) * math.sin(q * s), 0, 1.7)[0], 1e-9) and close(quad(lambda s: math.exp(-p * s) * math.sin(q * s), 0, 1.7)[0], -math.exp(-p * 1.7) * math.sin(q * 1.7) / p + q / p * quad(lambda s: math.exp(-p * s) * math.cos(q * s), 0, 1.7)[0], 1e-9) for p, q in cs8))
lam = -0.7 + 2j
check("基本8(2) ∫₀^X e^(λt)dt = (e^(λX) − 1)/λ（X = 1.7）、|e^(λX)| = e^(−aX)", abs(quad(lambda s: (cmath.exp(lam * s)).real, 0, 1.7)[0] + 1j * quad(lambda s: (cmath.exp(lam * s)).imag, 0, 1.7)[0] - (cmath.exp(lam * 1.7) - 1) / lam) < 1e-10 and close(abs(cmath.exp(lam * 1.7)), math.exp(-0.7 * 1.7)))
check("基本8(2) 1/(a−ib) = a/(a²+b²) + ib/(a²+b²)", sp.simplify(1 / (a8 - sp.I * b8) - Iex - sp.I * Jex) == 0)
check("基本8(3) b → 0 で 1/a、b → ∞ で 0", eq(sp.limit(Iex, b8, 0), 1 / a8) and sp.limit(Iex, b8, sp.oo) == 0)
check("基本8 図1 a = 1、b = 0.2 で約 0.96、b = 10 で約 0.01", shown(1 / 1.04, "0.96") and shown(sp.Rational(1, 101), "0.01"))
check("基本8 確かめ a = b = 1 で I = J = 1/2、1 − 1/2 = 1/2。|I| <= 1/a", Iex.subs({a8: 1, b8: 1}) == Jex.subs({a8: 1, b8: 1}) == sp.Rational(1, 2) and all(p / (p * p + q * q) < 1 / p for p, q in cs8))
per8 = lambda q, g: quad(lambda s: g(math.exp(-s) * math.cos(q * s)), 0, 2 * math.pi / q, limit=400, points=[math.pi / 2 / q, 3 * math.pi / 2 / q])[0]
rat8 = [abs(per8(q, lambda u: u)) / per8(q, abs) for q in (10, 100, 1000)]
check("基本8(3) はじめの1周期で、正負の残りは絶対値の面積の 2% 以下（b = 10）、b を大きくすると 0 に近づく", rat8[0] < 0.02 and rat8[1] < rat8[0] / 5 and rat8[2] < rat8[1] / 5)
Iw = sp.symbols("Iw")
check("基本8 誤り I = 1/a + (b/a)J なら a/(a²−b²)", eq(sp.solve(sp.Eq(Iw, 1 / a8 + b8 / a8 * (b8 / a8) * Iw), Iw)[0], a8 / (a8**2 - b8**2)))
check("基本8 もう一歩 ∫ t e^(−at) cos bt dt = (a²−b²)/(a²+b²)²（数値積分と一致）、1/λ² の実部", all(close(quad(lambda s: s * math.exp(-p * s) * math.cos(q * s), 0, 60 / p, limit=2000)[0], (p * p - q * q) / (p * p + q * q) ** 2, 1e-7) and close((1 / complex(-p, q) ** 2).real, (p * p - q * q) / (p * p + q * q) ** 2) for p, q in cs8))

# ── 基本9　小さな模型で、大きな動きを撮る ─────────────────────
g9 = 9.8
fall = lambda L: math.sqrt(2 * L / g9)
check("基本9(1) √(40/9.8) = 2.02、2.02 s と 0.404 s（比 1/5）、20/25 = 0.80 m", shown(math.sqrt(40 / 9.8), "2.02") and shown(fall(0.80), "0.404") and close(fall(0.8) / fall(20), 0.2) and Fr(20, 25) == Fr(4, 5))
p9, q9 = sp.symbols("p q")
check("基本9(2) 次元：p + q = 1、−2q = −1 → p = q = 1/2", sp.solve([p9 + q9 - 1, -2 * q9 + 1], [p9, q9]) == {p9: sp.Rational(1, 2), q9: sp.Rational(1, 2)})


def path(L, s):
    """高さ L から静かに離れたかけらの、時刻 s での高さ（着いたら0）"""
    return max(L - g9 * s * s / 2, 0.0)


check("基本9(2) 模型の動きを5倍にのばし、25倍に見ると本物と一致（落ちるかけらの高さで）", all(close(25 * path(0.8, s / 5), path(20, s)) for s in [0.1 * k for k in range(25)]))
check("基本9(2) 映像の中の速さ 1/5 × 1/5 = 1/25", Fr(1, 5) * Fr(1, 5) == Fr(1, 25))
check("基本9(3) 抵抗 (1/25)²(1/5)² = 1/25³、重さ 1/25³ で割合は同じ", Fr(1, 25) ** 2 * Fr(1, 5) ** 2 == Fr(1, 25) ** 3)


def drag_fall(L, k, n=20000):
    """抵抗つきで高さ L から落ちる時間。加速度 g − k v²（k は長さに反比例）。細かい刻みで追う"""
    v = y = s = 0.0
    dt = fall(L) / n
    while y < L:
        vm = v + (g9 - k * v * v) * dt / 2
        y += vm * dt
        v += (g9 - k * vm * vm) * dt
        s += dt
    return s


check("基本9(3) 抵抗つきで落ちる運動を追っても、時間の比は 1/5（抵抗が重さの半分ほどになる場合）", close(drag_fall(0.8, 0.02 * 25) / drag_fall(20, 0.02), 0.2, 1e-3))
check("基本9(3) 数 mm（3〜6 mm）のしずくは、25倍で 7.5〜15 cm（10 cm ほど）", close(3 * 25 / 10, 7.5) and close(6 * 25 / 10, 15) and close(4 * 25 / 10, 10))
check("基本9 確かめ 着く速さ 9.8 × 2.02 ≈ 19.8、9.8 × 0.404 ≈ 3.96、√(2gL) とも一致", shown(9.8 * 2.02, "19.8") and shown(9.8 * 0.404, "3.96") and shown(math.sqrt(2 * g9 * 20), "19.8") and shown(math.sqrt(2 * g9 * 0.8), "3.96"))
check("基本9 誤り 2.02/25 ≈ 0.081 s では約 0.03 m しか落ちない", shown(2.02 / 25, "0.081") and shown(0.5 * 9.8 * 0.081**2, "0.03"))
check("基本9 誤り v を数え忘れると割合が 25 倍", Fr(1, 25) ** 2 / Fr(1, 25) ** 3 == 25)
check("基本9 もう一歩 月では √6 ≈ 2.45 倍", shown(sp.sqrt(6), "2.45") and close(math.sqrt(2 * 0.8 / (g9 / 6)) / fall(0.8), math.sqrt(6)))

if not ok_all:
    raise SystemExit(1)
