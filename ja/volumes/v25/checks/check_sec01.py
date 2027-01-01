#!/usr/bin/env python3
"""第25巻 第1節「複素平面」の検算（審査役1の道具）。本文・図・確認問題・別冊の式と数値を、SymPy で確かめる。
使い方: python3 -B ja/volumes/v25/checks/check_sec01.py   （すべて OK なら終了コード 0）

check_v25.py の第1節は確認問題だけを見ている。ここでは本文の式（積・商・n 乗、1の n 乗根、回る矢印、振動の和、
時間微分）と、図1.1・図1.2 の数値、直したあとの確認問題1.1〜1.3 とその解答を確かめる。"""
import sympy as sp

ok = True
I, pi = sp.I, sp.pi
t, om, r, r1, r2 = sp.symbols("t omega r r1 r2", positive=True)
th, th1, th2, al, a, b = sp.symbols("theta theta1 theta2 alpha a b", real=True)
x1, y1, x2, y2 = sp.symbols("x1 y1 x2 y2", real=True)
z = sp.symbols("z")


def check(name, cond):
    global ok
    res = bool(cond) if isinstance(cond, bool) else bool(sp.simplify(cond))
    print(("OK  " if res else "NG  ") + name)
    ok &= res


def eq(p, q):
    d = sp.simplify(sp.expand(sp.expand_complex(sp.sympify(p) - sp.sympify(q))))
    if d == 0:
        return True
    if not d.free_symbols:
        return abs(complex(sp.N(d, 30))) < 1e-25
    return False


def deg(v):
    return float(sp.N(v * 180 / pi, 20))


# ── 思い出そう・平面の点としての複素数 ──────────────────────
check("思い出そう オイラーの公式 r e^{iθ} = r(cos θ + i sin θ)", eq(r * sp.exp(I * th), r * (sp.cos(th) + I * sp.sin(th))))
check("和 = 実部どうし・虚部どうしの和（矢印の足し算）", eq((x1 + I * y1) + (x2 + I * y2), (x1 + x2) + I * (y1 + y2)))
check("差 z2 + (z1 − z2) = z1", eq((x2 + I * y2) + ((x1 + I * y1) - (x2 + I * y2)), x1 + I * y1))
check("差 |z1 − z2| = 2点の距離", eq(sp.Abs((x1 + I * y1) - (x2 + I * y2)) ** 2, (x1 - x2) ** 2 + (y1 - y2) ** 2))
check("共役 = 実軸で折り返し（虚部の符号だけ変わる）", eq(sp.conjugate(x1 + I * y1), x1 - I * y1))
check("2π の整数倍のずれは同じ点 e^{i(θ+2πk)} = e^{iθ}", all(eq(sp.exp(I * (th + 2 * pi * k)), sp.exp(I * th)) for k in range(-3, 4)))

# ── ステップ1・2、大切な例、式を読む ──────────────────────
w = sp.exp(I * th1) * sp.exp(I * th2)
check("ステップ1 指数法則は加法定理と同じ（実部 cos(θ1+θ2)）", eq(sp.re(sp.expand_complex(w)), sp.cos(th1 + th2)))
check("ステップ1 指数法則は加法定理と同じ（虚部 sin(θ1+θ2)）", eq(sp.im(sp.expand_complex(w)), sp.sin(th1 + th2)))
check("ステップ1 z1 z2 = r1 r2 e^{i(θ1+θ2)}", eq(r1 * sp.exp(I * th1) * r2 * sp.exp(I * th2), r1 * r2 * sp.exp(I * (th1 + th2))))
check("ステップ2 積の長さ |z1 z2| = r1 r2", eq(sp.Abs(r1 * sp.exp(I * th1) * r2 * sp.exp(I * th2)), r1 * r2))
check("大切な例 i = e^{iπ/2}", eq(sp.exp(I * pi / 2), I))
check("大切な例 i² = −1 = e^{iπ}（90° を2回で 180°）", eq(I**2, -1) and eq(sp.exp(I * pi), -1))
check("大切な例 e^{iα} は長さ1", eq(sp.Abs(sp.exp(I * al)), 1))
q = (r1 / r2) * sp.exp(I * (th1 - th2))
check("大切な例 商：(r1/r2)e^{i(θ1−θ2)} に z2 をかけると z1 に戻る", eq(q * r2 * sp.exp(I * th2), r1 * sp.exp(I * th1)))
check("大切な例 n 乗 (r e^{iθ})^n = r^n e^{inθ}（n = 1〜8）",
      all(eq(sp.expand((r * sp.exp(I * th)) ** n), r**n * sp.exp(I * n * th)) for n in range(1, 9)))
check("式を読む 符号：e^{−iα} は e^{iα} の逆回り（e^{−iα}·e^{iα} = 1）", eq(sp.exp(-I * al) * sp.exp(I * al), 1))
check("式を読む 確かめ：z2 = 2 で長さ2倍・向きそのまま", eq(2 * r1 * sp.exp(I * th1), 2 * (r1 * sp.exp(I * th1))))
check("式を読む 確かめ：z2 = −1 = e^{iπ} で 180° 回る", eq(-1 * sp.exp(I * th1), sp.exp(I * (th1 + pi))))

# ── 図1.1 の数値（図の 1 cm を長さ 1 とみる） ──────────────
check("図1.1(a) (1.6, 0.5) + (0.4, 1.3) = (2.0, 1.8)", (sp.Rational(16, 10) + sp.Rational(4, 10), sp.Rational(5, 10) + sp.Rational(13, 10)) == (2, sp.Rational(18, 10)))
check("図1.1(b) 長さ 1.2 × 1.5 = 1.8", sp.Rational(12, 10) * sp.Rational(15, 10) == sp.Rational(18, 10))
check("図1.1(b) 偏角 50° + 20° = 70°", 50 + 20 == 70)
p1 = sp.Rational(12, 10) * sp.exp(I * pi * 50 / 180)
p2 = sp.Rational(15, 10) * sp.exp(I * pi * 20 / 180)
check("図1.1(b) 描いた z1 z2 の先 = 1.8 e^{i·70°}", eq(p1 * p2, sp.Rational(18, 10) * sp.exp(I * pi * 70 / 180)))

# ── 手が止まりやすいところ ──────────────────────────────
check("手が止まりやすいところ 入口テストの −1 + √3 i は、どちらの範囲でも偏角 2π/3",
      eq(2 * sp.exp(I * 2 * pi / 3), -1 + sp.sqrt(3) * I) and 0 <= 2 * pi / 3 < 2 * pi and -pi < 2 * pi / 3 <= pi)

# ── 例題（1の3乗根）と一般の n ──────────────────────────
r3 = [sp.exp(2 * pi * I * k / 3) for k in range(3)]
check("例題 z^3 = r^3 e^{3iθ}", eq((r * sp.exp(I * th)) ** 3, r**3 * sp.exp(3 * I * th)))
check("例題 r^3 = 1 で r ≥ 0 なら r = 1", sp.solve(sp.Eq(r**3, 1), r) == [1])
check("例題 3つの根の値 1、−1/2 ± (√3/2)i",
      eq(r3[0], 1) and eq(r3[1], -sp.Rational(1, 2) + sp.sqrt(3) / 2 * I) and eq(r3[2], -sp.Rational(1, 2) - sp.sqrt(3) / 2 * I))
check("例題 3つとも z^3 = 1 を満たす", all(eq(sp.expand_complex(v**3), 1) for v in r3))
check("例題 SymPy の z^3 − 1 の根と一致", {sp.nsimplify(sp.expand_complex(v)) for v in r3} == set(sp.roots(z**3 - 1, z).keys()))
check("例題 k を3増やすと θ は 2π 増えて同じ点", all(eq(sp.exp(2 * pi * I * (k + 3) / 3), sp.exp(2 * pi * I * k / 3)) for k in range(-4, 4)))
check("例題 負の k も3つのどれか（k = −1 → 4π/3 の点）", eq(sp.exp(2 * pi * I * (-1) / 3), r3[2]))
check("例題 正三角形：3辺の長さはどれも √3", all(eq(sp.Abs(sp.expand_complex(r3[i] - r3[(i + 1) % 3])), sp.sqrt(3)) for i in range(3)))
for n in range(1, 9):
    rn = [sp.exp(2 * pi * I * k / n) for k in range(n)]
    good = all(eq(sp.expand_complex(v**n), 1) for v in rn)
    distinct = len({(round(float(sp.re(sp.N(v))), 9), round(float(sp.im(sp.N(v))), 9)) for v in rn}) == n
    check(f"一般の n：e^(2πik/n)（k = 0〜n−1）は z^n = 1 の異なる {n} 個の解（n = {n}）", good and distinct and sp.degree(z**n - 1, z) == n)
check("一般の n の確かめ：n = 2 なら ±1、n = 4 なら ±1、±i",
      {sp.nsimplify(sp.expand_complex(sp.exp(2 * pi * I * k / 2))) for k in range(2)} == {1, -1}
      and {sp.nsimplify(sp.expand_complex(sp.exp(2 * pi * I * k / 4))) for k in range(4)} == {1, I, -1, -I})
for n in (3, 4, 5, 6):
    rn = [sp.exp(2 * pi * I * k / n) for k in range(n)]
    sides = [sp.Abs(sp.expand_complex(rn[k] - rn[(k + 1) % n])) for k in range(n)]
    check(f"一般の n：となりどうしの距離がすべて等しい（正{n}角形、n = {n}）", all(eq(s, 2 * sp.sin(pi / n)) for s in sides))

# ── よくある誤解 ───────────────────────────────────────
za, zb = 2 * sp.exp(I * pi / 5), 3 * sp.exp(I * pi / 5)
check("よくある誤解 同じ向きなら |z1+z2| = |z1|+|z2|", eq(sp.Abs(sp.expand_complex(za + zb)), 5))
check("よくある誤解 どちらかが 0 でも等号", eq(sp.Abs(0 + za), sp.Abs(0) + sp.Abs(za)))
zc = -3 * sp.exp(I * pi / 5)
check("よくある誤解 反対向きなら和の長さは差 ||z1|−|z2|| = 1", eq(sp.Abs(sp.expand_complex(za + zc)), 1))
zd, ze = 1 + I, sp.sqrt(3) - I
check("よくある誤解 向きが違えば |z1+z2| < |z1|+|z2|（1+i と √3−i）",
      float(sp.N(sp.Abs(zd + ze))) < float(sp.N(sp.Abs(zd) + sp.Abs(ze))))
check("よくある誤解 積はいつでも |z1 z2| = |z1||z2|", eq(sp.Abs((x1 + I * y1) * (x2 + I * y2)) ** 2, (x1**2 + y1**2) * (x2**2 + y2**2)))

# ── 回る矢印と振動 ─────────────────────────────────────
e = sp.exp(-I * om * t)
check("e^{−iωt} = cos ωt − i sin ωt", eq(e, sp.cos(om * t) - I * sp.sin(om * t)))
check("e^{−iωt} の絶対値は 1", eq(sp.Abs(e), 1))
check("e^{−iωt} の偏角 −ωt は、時間とともに減る（変わる速さ −ω）", eq(sp.diff(-om * t, t), -om))
Aabs = sp.symbols("Aabs", positive=True)
A = Aabs * sp.exp(I * al)
check("A e^{−iωt} = |A| e^{i(α − ωt)}", eq(A * e, Aabs * sp.exp(I * (al - om * t))))
check("Re[A e^{−iωt}] = |A| cos(α − ωt) = |A| cos(ωt − α)",
      eq(sp.re(sp.expand_complex(A * e)), Aabs * sp.cos(al - om * t)) and eq(sp.cos(al - om * t), sp.cos(om * t - al)))
check("t = 0 では偏角 α から出発（A e^0 = A）", eq((A * e).subs(t, 0), A))
check("図1.2 偏角 135° の点の影 = 半径 × cos 135°（負）", eq(sp.re(sp.Rational(6, 5) * sp.exp(I * 3 * pi / 4)), sp.Rational(6, 5) * sp.cos(3 * pi / 4)) and float(sp.N(sp.cos(3 * pi / 4))) < 0)

# 振動の和
check("振動の和 Re[a e^{−iωt}] = a cos ωt", eq(sp.re(sp.expand_complex(a * e)), a * sp.cos(om * t)))
check("振動の和 Re[ib e^{−iωt}] = b sin ωt", eq(sp.re(sp.expand_complex(I * b * e)), b * sp.sin(om * t)))
check("振動の和 a e^{−iωt} + ib e^{−iωt} = (a + ib) e^{−iωt}（一緒に回る）", eq(a * e + I * b * e, (a + I * b) * e))
check("振動の和 Re[(a + ib) e^{−iωt}] = a cos ωt + b sin ωt", eq(sp.re(sp.expand_complex((a + I * b) * e)), a * sp.cos(om * t) + b * sp.sin(om * t)))
check("振動の和 振幅 |a + ib| = √(a² + b²)", eq(sp.Abs(a + I * b), sp.sqrt(a**2 + b**2)))
R = sp.sqrt(a**2 + b**2)
check("振動の和 偏角 α（cos α = a/√(a²+b²)、sin α = b/√(a²+b²)）で a cos ωt + b sin ωt = √(a²+b²) cos(ωt − α)",
      eq(sp.expand(sp.expand_trig(R * sp.cos(om * t - al))).subs({sp.cos(al): a / R, sp.sin(al): b / R}), a * sp.cos(om * t) + b * sp.sin(om * t)))

# 時間微分
check("時間微分 d/dt e^{−iωt} = −iω e^{−iωt}", eq(sp.diff(e, t), -I * om * e))
check("時間微分 −iω = ω e^{−iπ/2}（90° 時計回りに回して ω 倍）", eq(om * sp.exp(-I * pi / 2), -I * om))
zt = A * e
vt = sp.diff(zt, t)
check("時間微分 回る点の速度は位置の矢印に垂直（Re[z̄ · dz/dt] = 0）", eq(sp.re(sp.expand_complex(sp.conjugate(zt) * vt)), 0))
check("時間微分 速さ |dz/dt| = ω|A|（角振動数 × 半径）", eq(sp.Abs(vt), om * Aabs))
check("時間微分 Re と d/dt の順序：d/dt Re[A e^{−iωt}] = Re[−iωA e^{−iωt}]",
      eq(sp.diff(sp.re(sp.expand_complex(zt)), t), sp.re(sp.expand_complex(-I * om * A * e))))

# ── 確認問題1.1 ───────────────────────────────────────
Z1, Z2 = 1 + I, sp.sqrt(3) - I
check("1.1(1) z1 = √2 e^{iπ/4}", eq(sp.sqrt(2) * sp.exp(I * pi / 4), Z1))
check("1.1(1) z2 = 2 e^{−iπ/6}（cos θ = √3/2、sin θ = −1/2）", eq(2 * sp.exp(-I * pi / 6), Z2) and eq(sp.cos(-pi / 6), sp.sqrt(3) / 2) and eq(sp.sin(-pi / 6), -sp.Rational(1, 2)))
check("1.1(1) 偏角 π/4、−π/6 は −π < θ ≤ π の中", -pi < pi / 4 <= pi and -pi < -pi / 6 <= pi)
P = sp.expand(Z1 * Z2)
check("1.1(2) 積 (1+i)(√3−i) = (√3+1) + (√3−1)i", eq(P, (sp.sqrt(3) + 1) + (sp.sqrt(3) - 1) * I))
check("1.1(2) 積の極形式 √2·2 e^{i(π/4 − π/6)} = 2√2 e^{iπ/12}", eq(pi / 4 - pi / 6, pi / 12) and eq(2 * sp.sqrt(2) * sp.exp(I * pi / 12), P))
check("1.1(2) 積の絶対値の2乗 (√3+1)² + (√3−1)² = 8", eq((sp.sqrt(3) + 1) ** 2 + (sp.sqrt(3) - 1) ** 2, 8) and eq(sp.expand((sp.sqrt(3) + 1) ** 2), 4 + 2 * sp.sqrt(3)))
Q = sp.radsimp(Z1 / Z2)
check("1.1(2) 商 = ((√3−1) + (√3+1)i)/4（分母の共役 √3 + i をかける。分母 (√3)² + 1 = 4）",
      eq(Q, ((sp.sqrt(3) - 1) + (sp.sqrt(3) + 1) * I) / 4) and eq(sp.expand((1 + I) * (sp.sqrt(3) + I)), (sp.sqrt(3) - 1) + (sp.sqrt(3) + 1) * I))
check("1.1(2) 商の極形式 (√2/2) e^{i(π/4 − (−π/6))} = (1/√2) e^{5πi/12}",
      eq(pi / 4 - (-pi / 6), 5 * pi / 12) and eq(sp.sqrt(2) / 2, 1 / sp.sqrt(2)) and eq(sp.exp(5 * pi * I / 12) / sp.sqrt(2), Q))
check("1.1(2) 商の分子の絶対値の2乗も 8、絶対値は √8/4 = √2/2 = 1/√2",
      eq((sp.sqrt(3) - 1) ** 2 + (sp.sqrt(3) + 1) ** 2, 8) and eq(sp.sqrt(8) / 4, 1 / sp.sqrt(2)) and eq(sp.Abs(Q), 1 / sp.sqrt(2)))
D = sp.expand(Z1 - Z2)
check("1.1(3) z1 − z2 = (1 − √3) + 2i（およそ −0.73 + 2i）", eq(D, (1 - sp.sqrt(3)) + 2 * I) and abs(float(1 - sp.sqrt(3)) + 0.732) < 1e-3)
check("1.1(3) z̄1 = 1 − i", eq(sp.conjugate(Z1), 1 - I))
check("1.1(3) 積の先はおよそ (2.73, 0.73)、長さ 2√2 ≈ 2.83、|z1| = √2 ≈ 1.41",
      abs(float(sp.sqrt(3) + 1) - 2.732) < 1e-3 and abs(float(sp.sqrt(3) - 1) - 0.732) < 1e-3 and abs(float(2 * sp.sqrt(2)) - 2.828) < 1e-3 and abs(float(sp.sqrt(2)) - 1.414) < 1e-3)
check("1.1(3) 偏角は z1 が 45°、z1 z2 が 15°（時計回りに 30°）", abs(deg(sp.arg(Z1)) - 45) < 1e-9 and abs(deg(sp.atan2(sp.sqrt(3) - 1, sp.sqrt(3) + 1)) - 15) < 1e-9)
check("1.1(3) z1 z2 ÷ z1 = z2 = 2 e^{−iπ/6}（時計回りに 30°、2倍）", eq(P / Z1, 2 * sp.exp(-I * pi / 6)) and eq(sp.Abs(P) / sp.Abs(Z1), 2))
check("1.1(3) 矢印 z1 − z2 は、点 z2 から点 z1 への矢印と同じ（z2 + (z1 − z2) = z1）", eq(Z2 + D, Z1))

# ── 確認問題1.2（z^6 = 1） ─────────────────────────────
r6 = [sp.exp(pi * I * k / 3) for k in range(6)]
vals = [1, sp.Rational(1, 2) + sp.sqrt(3) / 2 * I, -sp.Rational(1, 2) + sp.sqrt(3) / 2 * I, -1, -sp.Rational(1, 2) - sp.sqrt(3) / 2 * I, sp.Rational(1, 2) - sp.sqrt(3) / 2 * I]
check("1.2(1) z^6 = r^6 e^{6iθ}、6θ = 2πk から θ = πk/3", eq((r * sp.exp(I * th)) ** 6, r**6 * sp.exp(6 * I * th)) and all(eq(2 * pi * k / 6, pi * k / 3) for k in range(6)))
check("1.2(1) 6つの値 1、1/2 ± (√3/2)i、−1/2 ± (√3/2)i、−1", all(eq(r6[k], vals[k]) for k in range(6)))
check("1.2(1) 6つとも z^6 = 1", all(eq(sp.expand(v**6), 1) for v in vals))
check("1.2(1) SymPy の z^6 − 1 の根と一致", {sp.nsimplify(sp.expand_complex(v)) for v in r6} == set(sp.roots(z**6 - 1, z).keys()))
check("1.2(1) 正六角形：となりどうしの距離はすべて 1", all(eq(sp.Abs(sp.expand(vals[k] - vals[(k + 1) % 6])), 1) for k in range(6)))
check("1.2(2) 和は 0（実部の和 0、虚部の和 0）", eq(sum(vals), 0) and eq(sum(sp.re(v) for v in vals), 0) and eq(sum(sp.im(v) for v in vals), 0))
check("1.2(2) 反対向きの3組：e^{iπk/3} + e^{iπ(k+3)/3} = 0", all(eq(r6[k] + r6[k + 3], 0) for k in range(3)))
check("1.2(2) e^{iπ/3} をかけると、6つの数が入れかわるだけ", {sp.nsimplify(sp.expand_complex(sp.exp(I * pi / 3) * v)) for v in r6} == {sp.nsimplify(sp.expand_complex(v)) for v in r6})
check("1.2(2) e^{iπ/3} ≠ 1 なので (e^{iπ/3} − 1)S = 0 から S = 0", not eq(sp.exp(I * pi / 3), 1))
check("1.2(2) 絶対値の和は 6、和の絶対値は 0", eq(sum(sp.Abs(v) for v in vals), 6) and eq(sp.Abs(sum(vals)), 0))

# ── 確認問題1.3 ───────────────────────────────────────
A3 = 3 + 4 * I
check("1.3(1) (3+4i)(cos ωt − i sin ωt) = 3cos ωt + 4 sin ωt + i(4cos ωt − 3 sin ωt)",
      eq(sp.expand(A3 * (sp.cos(om * t) - I * sp.sin(om * t))), 3 * sp.cos(om * t) + 4 * sp.sin(om * t) + I * (4 * sp.cos(om * t) - 3 * sp.sin(om * t))))
check("1.3(1) Re[(3+4i)e^{−iωt}] = 3 cos ωt + 4 sin ωt", eq(sp.re(sp.expand_complex(A3 * e)), 3 * sp.cos(om * t) + 4 * sp.sin(om * t)))
check("1.3(1) 振幅 |A| = √(9 + 16) = 5", sp.Abs(A3) == 5)
check("1.3(1) cos α = 3/5、sin α = 4/5（α ≈ 53.13°）", eq(sp.cos(sp.arg(A3)), sp.Rational(3, 5)) and eq(sp.sin(sp.arg(A3)), sp.Rational(4, 5)) and abs(deg(sp.arg(A3)) - 53.1301) < 1e-3)
check("1.3(1) 3 cos ωt + 4 sin ωt = 5 cos(ωt − α)", eq(sp.expand(sp.expand_trig(5 * sp.cos(om * t - sp.arg(A3)))), 3 * sp.cos(om * t) + 4 * sp.sin(om * t)))
check("1.3(1) tan だけでは決まらない：−3 − 4i（偏角 ≈ −126.87°）も tan = 4/3", eq(sp.tan(sp.arg(-3 - 4 * I)), sp.Rational(4, 3)) and abs(deg(sp.arg(-3 - 4 * I)) + 126.8699) < 1e-3)
B3 = sp.expand(-I * om * A3)
check("1.3(2) −iωA = 4ω − 3ωi", eq(B3, 4 * om - 3 * om * I))
check("1.3(2) Re[(4ω − 3ωi)e^{−iωt}] = 4ω cos ωt − 3ω sin ωt（本文の式で a = 4ω、b = −3ω）", eq(sp.re(sp.expand_complex(B3 * e)), 4 * om * sp.cos(om * t) - 3 * om * sp.sin(om * t)))
check("1.3(2) ふつうの微分 = −3ω sin ωt + 4ω cos ωt と一致", eq(sp.diff(3 * sp.cos(om * t) + 4 * sp.sin(om * t), t), 4 * om * sp.cos(om * t) - 3 * om * sp.sin(om * t)))
C3 = sp.expand(-2 * I * A3)
check("1.3(3) ω = 2 で −2iA = 8 − 6i、長さ 10 = 2 × 5", eq(C3, 8 - 6 * I) and sp.Abs(C3) == 10)
check("1.3(3) 偏角 ≈ 53.13° から ≈ −36.87° へ、時計回りに 90°", abs(deg(sp.arg(C3)) + 36.8699) < 1e-3 and abs(deg(sp.arg(A3) - sp.arg(C3)) - 90) < 1e-9)
check("1.3(3) 内積 (3, 4)·(8, −6) = 0（垂直）", 3 * 8 + 4 * (-6) == 0)

print("すべて OK" if ok else "NG があります")
raise SystemExit(0 if ok else 1)
