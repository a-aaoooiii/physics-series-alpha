#!/usr/bin/env python3
"""読み物第25巻「複素関数論」の検算。本文の式と数値、図の曲線のもとの式と図に書いた数を、SymPy と数値で確かめる。
図の式は readers/r25/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r25/checks/check_r25.py   （各行が OK なら合格）"""
import cmath
import math
import pathlib
import re

import sympy as sp

HERE = pathlib.Path(__file__).resolve().parent.parent
FIGS = (HERE / "figs.typ").read_text()
PI = math.pi
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, tol=1e-9):
    return abs(complex(a) - complex(b)) < tol


def loop(f, path, n=4000):
    """閉じた道 path(t)（0 ≦ t < 2π）にそった ∮ f dz（中点での値 × 1歩）。"""
    s = 0
    for k in range(n):
        a, b, m = (path(2 * PI * (k + d) / n) for d in (0, 1, 0.5))
        s += f(m) * (b - a)
    return s


def circ(z0, r):
    return lambda t: z0 + r * cmath.exp(1j * t)


def text(*names):
    return "\n".join((HERE / n).read_text() for n in names)


# ── はじめに・おわりに ─────────────────────────────────
tags = sorted({int(n) for n in re.findall(r"tag\(\([^\n]*\),\s*(\d)\)", FIGS)})
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])

# ── 第1章 ─────────────────────────────────────────
w = 1 + 1j
check("第1章 (2+i)(1+i) = 1+3i、2(1+i) = 2+2i、i(1+i) = −1+i", (2 + 1j) * w == 1 + 3j and 2 * w == 2 + 2j and 1j * w == -1 + 1j)
check("第1章・図1.1 1+i の長さは √2、偏角は 45°", close(abs(w), math.sqrt(2)) and close(math.degrees(cmath.phase(w)), 45))
check("図1.1 写真の中のどの点（山・太陽）も 45° 回って √2 倍", all(close(p * w, p * math.sqrt(2) * cmath.exp(1j * PI / 4)) for p in (0.15 + 0.12j, 0.65 + 0.72j, 1.62 + 0.7j)))
r1, r2, t1, t2 = 1.3, 0.7, 0.9, 2.1
check("第1章 z1 z2 = r1 r2 e^{i(θ1+θ2)}", close(r1 * cmath.exp(1j * t1) * r2 * cmath.exp(1j * t2), r1 * r2 * cmath.exp(1j * (t1 + t2))))
check("第1章 3 と 4i を足した長さは 5（7 ではない）", abs(3 + 4j) == 5)
check("第1章 e^{−iωt} は長さ1で、偏角 −ωt（時計回り）", close(abs(cmath.exp(-1j * 0.7)), 1) and close(cmath.phase(cmath.exp(-1j * 0.7)), -0.7))
check("第1章・図1.2 (1+i)² = 2i", w**2 == 2j)
x, y, a, b = sp.symbols("x y a b", real=True)
Z = x + sp.I * y
check("図1.2 z² の実部 x² − y²、虚部 2xy", sp.expand(Z**2 - (x**2 - y**2 + 2 * sp.I * x * y)) == 0)
check("図1.2 y = b の像は右に、x = a の像は左に開いた放物線", sp.simplify((x**2 - b**2) - ((2 * b * x) ** 2 / (4 * b**2) - b**2)) == 0 and sp.simplify((a**2 - y**2) - (a**2 - (2 * a * y) ** 2 / (4 * a**2))) == 0)
check("図1.2 像の接線どうしは直角（(2x, 2y)・(−2y, 2x) = 0）で、原点では長さ0", sp.expand(2 * x * (-2 * y) + 2 * y * 2 * x) == 0)
check("第1章原点では、偏角 0° と 90° の向きが 0° と 180° に開く", close(cmath.phase(1**2), 0) and close(abs(cmath.phase((1j) ** 2)), PI))
check("第1章 e^z：右へ1進むと約 2.7 倍、上へ 2π 進むと同じ値", round(math.e, 1) == 2.7 and close(cmath.exp(0.3 + 0.4j + 2j * PI), cmath.exp(0.3 + 0.4j)))
check("第1章 e^z の長さは e^x、偏角は y", close(abs(cmath.exp(0.3 + 0.4j)), math.exp(0.3)) and close(cmath.phase(cmath.exp(0.3 + 0.4j)), 0.4))


def sqrt_follow(turns):
    """z = 4 から円をまわるあいだ、とばさずに追いかけた √z。"""
    val = 2 + 0j
    for k in range(1, 401):
        z = 4 * cmath.exp(2j * PI * turns * k / 400)
        s = cmath.sqrt(z)
        val = s if abs(s - val) < abs(-s - val) else -s
    return val


check("図1.3 とばさず追うと √z は 2 → √2(1+i) → 2i → √2(−1+i) → −2 → …→ 2", all(close(sqrt_follow(q), v, 1e-9) for q, v in ((0.25, math.sqrt(2) * (1 + 1j)), (0.5, 2j), (0.75, math.sqrt(2) * (-1 + 1j)), (1, -2), (2, 2))))


def sqrt_follow_circle(c0, r):
    z = c0 + r
    val0 = val = cmath.sqrt(z)
    for k in range(1, 401):
        s = cmath.sqrt(c0 + r * cmath.exp(2j * PI * k / 400))
        val = s if abs(s - val) < abs(-s - val) else -s
    return val0, val


check("第1章原点を囲まない円（中心 −2、半径1）なら、√z はもとに戻る", close(*sqrt_follow_circle(-2, 1)))
check("第1章 z = −1 では z² = 1 の平方根 1 は z と違う", cmath.sqrt((-1) ** 2) == 1)

# ── 第2章 ─────────────────────────────────────────
z0 = 1 + 1j
for h, val in ((0.1, 2.1 + 2j), (0.1j, 2 + 2.1j)):
    check(f"第2章 z² の割合：h = {h} で {val}", close(((z0 + h) ** 2 - z0**2) / h, val))
check("第2章 (1.1+i)² = 0.21+2.2i、(1+1.1i)² = −0.21+2.2i、変化は ±0.21+0.2i", close((1.1 + 1j) ** 2, 0.21 + 2.2j) and close((1 + 1.1j) ** 2, -0.21 + 2.2j) and close((1.1 + 1j) ** 2 - 2j, 0.21 + 0.2j) and close((1 + 1.1j) ** 2 - 2j, -0.21 + 0.2j))
zz, hh = sp.symbols("z h")
check("第2章大きさの 0.1 で割ると、右は 2.1+2i、上は −2.1+2i で、そろわない", close(((z0 + 0.1) ** 2 - z0**2) / 0.1, 2.1 + 2j) and close(((z0 + 0.1j) ** 2 - z0**2) / 0.1, -2.1 + 2j))
check("第2章 z² の割合は 2z + h、行き先 2z", sp.simplify(((zz + hh) ** 2 - zz**2) / hh - (2 * zz + hh)) == 0)
check("第2章折り返しの割合は、右へ 1、上へ −1", close(((z0 + 0.1).conjugate() - z0.conjugate()) / 0.1, 1) and close(((z0 + 0.1j).conjugate() - z0.conjugate()) / 0.1j, -1))
check("第2章・図2.1 2+2i は長さ約 2.8、偏角 45°", round(abs(2 * z0), 1) == 2.8 and close(math.degrees(cmath.phase(2 * z0)), 45))
tips = [(z0 + 0.1 * cmath.exp(1j * k * PI / 4)) ** 2 - z0**2 for k in range(8)]
check("図2.1 8本とも、長さ 0.1 の 2.7〜3.0 倍、回る角は 45° ± 3°", all(0.27 < abs(t) < 0.30 for t in tips) and all(abs(math.degrees(cmath.phase(t / cmath.exp(1j * k * PI / 4))) - 45) < 3 for k, t in enumerate(tips)))
check("図2.1 拡大して 6.2 倍しても枠（半分 1.95 cm）の中", max(max(abs(t.real), abs(t.imag)) for t in tips) * 6.2 < 1.95)
U, V = x**2 - y**2, 2 * x * y
at = {x: 1, y: 1}
check("第2章 z² の関係式：1+i で 2 = 2、−2 = −2", sp.diff(U, x).subs(at) == sp.diff(V, y).subs(at) == 2 and sp.diff(U, y).subs(at) == -sp.diff(V, x).subs(at) == -2)
check("第2章折り返しは1つ目が 1 = −1 で破れる", sp.diff(x, x) == 1 and sp.diff(-y, y) == -1)
p, q = sp.symbols("p q", real=True)
check("第2章 90° 回す：i(p + iq) = −q + ip", sp.expand(sp.I * (p + sp.I * q) - (-q + sp.I * p)) == 0)
Fx, Fy = sp.Function("Fx")(x, y), sp.Function("Fy")(x, y)
check("第2章 u = Fx、v = −Fy なら、関係式の1つ目は発散0、2つ目は回転0", sp.simplify((sp.diff(Fx, x) - sp.diff(-Fy, y)) - (sp.diff(Fx, x) + sp.diff(Fy, y))) == 0 and sp.simplify(-(sp.diff(Fx, y) + sp.diff(-Fy, x)) - (sp.diff(Fy, x) - sp.diff(Fx, y))) == 0)
check("第2章 (x, y) の発散は 2、(x, −y) は発散も回転も0", sp.diff(x, x) + sp.diff(y, y) == 2 and sp.diff(x, x) + sp.diff(-y, y) == 0 and sp.diff(-y, x) - sp.diff(x, y) == 0)
check("第2章 z² の実部と虚部は調和関数", all(sp.diff(g, x, 2) + sp.diff(g, y, 2) == 0 for g in (U, V)))
m0, z1 = 3.0, 1.2 - 0.7j
F = (m0 / (2 * PI * z1)).conjugate()
check("第2章湧き出し m/(2πz)：外向きで強さ m/(2πr)、円周をかけると m", close(F / abs(F), z1 / abs(z1)) and close(abs(F) * 2 * PI * abs(z1), m0))
G0 = (-1j * m0 / (2 * PI * z1)).conjugate()
check("第2章 −i をかけると、矢印が 90° 左を向く（反時計回りの渦）", close(G0, 1j * F))
R22 = [0.45 * 1.75**k for k in range(3)]
check("図2.3 円の半径は等比で、φ（ln r）の刻みが等しい。枠 1.8 の中", close(math.log(R22[1] / R22[0]), math.log(R22[2] / R22[1])) and R22[2] < 1.65)

# ── 第3章 ─────────────────────────────────────────
S = lambda X, N: sum((-1) ** n * X ** (2 * n) for n in range(N + 1))
check("第3章 x = 0.5：1、0.75、0.8125、…→ 0.8", [S(0.5, n) for n in range(3)] == [1, 0.75, 0.8125] and close(S(0.5, 40), 0.8) and close(1 / 1.25, 0.8))
check("第3章 x = 2：1、−3、13、−51。正しい値は 0.2", [S(2, n) for n in range(4)] == [1, -3, 13, -51] and 1 / (1 + 4) == 0.2)
check("第3章 1 + z² = 0 は z = ±i、原点からの距離1", 1 + 1j**2 == 0 and 1 + (-1j) ** 2 == 0 and abs(1j) == 1)
check("図3.1 曲線の端：x⁸ まで足したものは x = 1.0971 で 1.6、x¹⁰ まで足したものは x = 1.0523 で −0.4", close(S(1.0971, 4), 1.6, 1e-2) and close(S(1.0523, 5), -0.4, 1e-2) and "1.0971" in FIGS and "1.0523" in FIGS)
check("図3.1 x = ±1 で、もとの関数は 0.5（何も起きていない）", 1 / (1 + 1) == 0.5)
check("第3章 cos i = (e + 1/e)/2 ≈ 1.54", round((math.e + 1 / math.e) / 2, 2) == 1.54 and close(cmath.cos(1j), (math.e + 1 / math.e) / 2))
zc = 2 * cmath.exp(0.5j)
check("第3章 e^{ln r + iθ} = z", close(cmath.exp(math.log(2) + 0.5j), zc))
check("第3章主値：Log(−1) = πi、足すと 2πi、Log 1 = 0", close(cmath.log(-1), 1j * PI) and close(2 * cmath.log(-1), 2j * PI) and cmath.log(1) == 0)
check("第3章 (log z)' = 1/z", sp.diff(sp.log(zz), zz) == 1 / zz)
check("図3.2 1段 15°、24段で1周（1階）、48段で2周", 24 * 15 == 360 and "for k in range(48)" in FIGS and "H * k / 24" in FIGS)
check("第3章半径2、角 0.1 の1歩は 0.2i（z = 2）と −0.2（z = 2i）", close(1j * 2 * 0.1, 0.2j) and close(1j * 2j * 0.1, -0.2))
check("第3章 1/z をかけると、どちらも 0.1i", close(0.2j / 2, 0.1j) and close(-0.2 / 2j, 0.1j))
check("第3章 z をかけると 0.4i と −0.4i", close(2 * 0.2j, 0.4j) and close(2j * -0.2, -0.4j))
check("第3章 ∮ dz/z = 2πi（半径2、半径10）", all(close(loop(lambda z: 1 / z, circ(0, r)), 2j * PI, 1e-5) for r in (2, 10)))
check("第3章 ∮ z dz = 0（原始関数 z²/2）", close(loop(lambda z: z, circ(0, 2)), 0, 1e-9) and sp.diff(zz**2 / 2, zz) == zz)
dx, dy, fx, fy = sp.symbols("dx dy fx fy", real=True)
prod = sp.expand((fx - sp.I * fy) * (dx + sp.I * dy))
check("第3章 f dz の実部は Fx dx + Fy dy（循環）、虚部は Fx dy − Fy dx（右へ出る流束）", sp.simplify(sp.re(prod) - (fx * dx + fy * dy)) == 0 and sp.simplify(sp.im(prod) - (fx * dy - fy * dx)) == 0)
check("第3章 1/z：流束 (1/r)·2πr = 2π、循環0", close(loop(lambda z: 1 / z, circ(0, 1)).real, 0, 1e-9))
W = lambda t: (0.95 + 0.12 * math.cos(3 * t) + 0.08 * math.sin(2 * t)) * cmath.exp(1j * t)
mB = 1.72 * cmath.exp(1j * math.radians(326.25))
check("図3.4 窓A（原点を囲む、ゆがんだ形）は 2πi、窓B（囲まない円）は0", close(loop(lambda z: 1 / z, W), 2j * PI, 1e-5) and abs(mB) > 0.42 and close(loop(lambda z: 1 / z, circ(mB, 0.42)), 0, 1e-9))
check("図3.4 (b) の外の道（1.95 倍）と小さな円（0.36）の合計は同じ", close(loop(lambda z: 1 / z, lambda t: 1.95 * W(t)), loop(lambda z: 1 / z, circ(0, 0.36)), 1e-5))

# ── 第4章 ─────────────────────────────────────────
pts = [2, 1 + 1j, 0, 1 - 1j]
check("第4章・図4.1 縁の4点の値 4、2i、0、−2i、平均1 = 中心の値", [v**2 for v in pts] == [4, 2j, 0, -2j] and sum(v**2 for v in pts) / 4 == 1 == 1**2)
check("第4章縁の全部の点の平均も1", close(sum((1 + cmath.exp(2j * PI * k / 500)) ** 2 for k in range(500)) / 500, 1))
us = [(1 + r * cmath.exp(1j * t / 50)) ** 2 for r in (0.25, 0.5, 0.75, 1) for t in range(315)]
check("図4.1 実部の範囲は −0.5〜4（濃さの目盛り）", close(min(v.real for v in us), -0.5, 1e-3) and close(max(v.real for v in us), 4, 1e-9))
zi = 1.3 + 0.2j
check("第4章積分公式：∮ z²/(z−z0) dz / 2πi = z0²（中心でない点）", close(loop(lambda z: z**2 / (z - zi), circ(1, 1)) / (2j * PI), zi**2, 1e-4))
check("第4章何回でも：∮ z³/(z−z0)² dz / 2πi = 3 z0²", close(loop(lambda z: z**3 / (z - zi) ** 2, circ(1, 1)) / (2j * PI), 3 * zi**2, 1e-4))
xr = sp.symbols("xr", real=True)
check("第4章限りなく大きくならない特異点では止まらない：sin z / z を点1で展開し、原点（距離1）を越えた z = −1.5 で sin 1.5 / 1.5", close(sum(loop(lambda z, k=k: cmath.sin(z) / z / (z - 1) ** (k + 1), circ(1, 4)) / (2j * PI) * (-2.5) ** k for k in range(40)), math.sin(1.5) / 1.5, 1e-4))
check("第4章 x|x| の微分は 2|x|（原点で角：左右の傾き −2 と 2）", all(close(((X + 1e-6) * abs(X + 1e-6) - (X - 1e-6) * abs(X - 1e-6)) / 2e-6, 2 * abs(X), 1e-5) for X in (-1.5, -0.3, 0, 0.8)))
check("第4章変化の割合 M/R：100/1000 = 0.1、100/10⁶ = 0.0001", 100 / 1000 == 0.1 and 100 / 10**6 == 0.0001)
check("第4章 cos z は虚軸の上でいくらでも大きい（cos 10i > 10⁴）", abs(cmath.cos(10j)) > 1e4)
check("第4章 cos z：実軸から遠ければどこでも大きいが、少し離れただけでは1を超えない点がある（π/2 + 0.1i）", all(abs(cmath.cos(X / 10 + 10j)) > 1e4 for X in range(32)) and abs(cmath.cos(PI / 2 + 0.1j)) < 0.11)
f = lambda z: 1 / (z * (1 - z))
check("第4章 z = 0.1：1/0.09 = 11.11…= 10 + 1 + 0.1 + 0.01 + …", close(f(0.1), 1 / 0.09) and round(1 / 0.09, 2) == 11.11 and close(sum(0.1 ** (n - 1) for n in range(30)), 1 / 0.09))
check("第4章展開 1/z + 1 + z + z² + …", sp.series(1 / (zz * (1 - zz)), zz, 0, 4).removeO() == 1 / zz + 1 + zz + zz**2 + zz**3)
check("第4章 |z| > 1 では別の展開（−1/z² − 1/z³ − …）", close(-sum(3.0 ** (-n) for n in range(2, 60)), f(3.0)))
for n in (0, -1, -2):
    s8 = sum(cmath.exp(1j * ((n + 1) * k * PI / 4 + PI / 2)) for k in range(8))
    check(f"図4.2 z^{n} dz の8本の矢印の合計は {'8i（残る）' if n == -1 else '0'}", close(s8, 8j if n == -1 else 0))
    check(f"図4.2 矢印の向き (n+1)θ + 90° は z^n dz の向き（n = {n}）", all(close(cmath.phase((cmath.exp(1j * t)) ** n * 1j * cmath.exp(1j * t) / cmath.exp(1j * ((n + 1) * t + PI / 2))), 0) for t in (0.3, 1.1, 2.9)))
check("第4章 1/z² の留数は0", sp.residue(1 / zz**2, zz, 0) == 0)
fs = 1 / (zz * (1 - zz))
check("第4章 f = 1/z − 1/(z−1)、留数は 0 で 1、1 で −1", sp.simplify(fs - (1 / zz - 1 / (zz - 1))) == 0 and sp.residue(fs, zz, 0) == 1 and sp.residue(fs, zz, 1) == -1)
check("第4章・図4.3 半径 1/2 の窓は 2πi、半径2の窓は0", close(loop(f, circ(0, 0.5)), 2j * PI, 1e-5) and close(loop(f, circ(0, 2)), 0, 1e-6))
arc_ok = True
for al in (30, 60, 90, 120, 150):
    A = math.radians(al)
    k0, rr = 0.5 / math.tan(A), 0.5 / math.sin(A)
    for tt in (0.4, 0.5, 0.6):
        pz = complex(0.5, k0) + rr * cmath.exp(1j * PI * tt)
        arc_ok &= close((cmath.phase(pz - 1) - cmath.phase(pz)) % (2 * PI), A, 1e-9)
    arc_ok &= close(abs(complex(0.5, k0)), rr)
check("図4.3 円弧の上で arg(z−1) − arg z が一定（流線）、0 と 1 を通る", arc_ok)
check("図4.3 描いた円弧は、大きな窓（半径2）の中におさまる", max(abs(complex(0.5, 0.5 / math.tan(math.radians(30))) + 0.5 / math.sin(math.radians(30)) * cmath.exp(1j * t / 100)) for t in range(629)) < 2.0001)
check("第4章留数の実部 × 2π が流束、虚部があると循環", close(loop(lambda z: (0.7 + 0.4j) / z, circ(0, 1)), 2j * PI * 0.7 - 2 * PI * 0.4, 1e-5))

# ── 第5章 ─────────────────────────────────────────
check("第5章面積：−10〜10 で 2.94、−100〜100 で 3.12", round(2 * math.atan(10), 2) == 2.94 and round(2 * math.atan(100), 2) == 3.12)
check("第5章 1 + z² = (z−i)(z+i)、i での留数 1/(2i)", sp.expand((zz - sp.I) * (zz + sp.I)) == zz**2 + 1 and sp.simplify(sp.residue(1 / (1 + zz**2), zz, sp.I) - 1 / (2 * sp.I)) == 0)
check("第5章半円の分の上限 πR/(R²−1) は R = 100 で約 0.03", round(PI * 100 / (100**2 - 1), 2) == 0.03)
half = sum(1 / (1 + (100 * cmath.exp(1j * PI * (k + 0.5) / 4000)) ** 2) * (100 * cmath.exp(1j * PI * (k + 1) / 4000) - 100 * cmath.exp(1j * PI * k / 4000)) for k in range(4000))
check("第5章 R = 100：実軸の分 + 半円の分 = π", close(2 * math.atan(100) + half, PI, 1e-6) and abs(half) < 0.0315)
check("第5章 ∫ dx/(1+x²) = 2πi·1/(2i) = π", sp.integrate(1 / (1 + xr**2), (xr, -sp.oo, sp.oo)) == sp.pi and close(2j * PI / 2j, PI))
check("第5章 |e^{ikz}|：k > 0 は上で、k < 0 は下で小さい", abs(cmath.exp(1j * 2 * 3j)) < 1 < abs(cmath.exp(1j * 2 * -3j)) and abs(cmath.exp(1j * -2 * -3j)) < 1)
pole = 6 - 0.5j
g, w02 = 1.0, 36.25
chi = lambda om: 1 / (w02 - om**2 - 1j * g * om)
check("第5章極 ±6 − 0.5i は、減衰 γ = 1、ω0² = 36.25 の振動子の分母の零点", all(close(w02 - o**2 - 1j * g * o, 0) for o in (pole, -6 - 0.5j)))
check("第5章 e^{−iωt} に極を入れると e^{−0.5t}e^{−6it}", close(cmath.exp(-1j * pole * 1.3), math.exp(-0.65) * cmath.exp(-7.8j)))
check("第5章・図5.2 2秒で 1/e ≈ 0.37 倍", close(math.exp(-0.5 * 2), 1 / math.e) and round(1 / math.e, 2) == 0.37)
check("第5章 t < 0 では e^{−iωt} は上ほど小さく、t > 0 では下ほど小さい", abs(cmath.exp(-1j * 3j * -1)) < 1 and abs(cmath.exp(-1j * -3j * 1)) < 1)


import numpy as np  # noqa: E402
om = np.linspace(-4000, 4000, 4000001)
GG = lambda t: np.trapezoid(chi(om) * np.exp(-1j * om * t), om) / (2 * PI) if hasattr(np, "trapezoid") else np.trapz(chi(om) * np.exp(-1j * om * t), om) / (2 * PI)
check("第5章足し戻した G(t) は t < 0 で0（−0.3 s、−1 s）", all(abs(GG(t)) < 1e-4 for t in (-0.3, -1.0)))
check("第5章・図5.2 t > 0 では e^{−0.5t} sin 6t / 6（0.25 s、1 s、2 s）", all(abs(GG(t) - math.exp(-0.5 * t) * math.sin(6 * t) / 6) < 1e-4 for t in (0.25, 1.0, 2.0)))
rs = [cmath.exp(-1j * o * 0.7) * -1 / (2 * 6) * s for o, s in ((pole, 1), (-6 - 0.5j, -1))]
check("第5章下で閉じて −2πi × 留数の和 / 2π = G(t)", close(-1j * sum(rs), math.exp(-0.35) * math.sin(4.2) / 6))
up = [6 + 0.5j, -6 + 0.5j]
gu = lambda t: 1j * sum(cmath.exp(-1j * o * t) * -1 / (12) * s for o, s in zip(up, (1, -1)))
check("第5章もし極が上（±6 + 0.5i）なら、t < 0 に留数が残って動いている", abs(gu(-0.3)) > 0.05)

# ── 第6章 ─────────────────────────────────────────
Uu = sp.symbols("U", positive=True)
Phi = Uu * zz**2
check("第6章 U z² の微分 2Uz、場は 2U(x, −y)", sp.diff(Phi, zz) == 2 * Uu * zz and sp.expand(2 * Uu * Z - (2 * Uu * x - sp.I * (-2 * Uu * y))) == 0)
check("第6章 U = 1：距離1で速さ2、0.1 で 0.2、隅で0", 2 * 1 == 2 and close(2 * 0.1, 0.2) and 2 * 0 == 0)
check("第6章・図6.1 流れ関数 2Uxy は2つの壁（x = 0、y = 0）で0", V.subs(x, 0) == 0 and V.subs(y, 0) == 0)
check("図6.1 流線 2xy = k と等ポテンシャル線 x² − y² = k は、右と左で同じ値", "for k in (1.0, 2.0)" in FIGS and "let ks = (0.5, 1.0, 1.5, 2.0)" in FIGS)
check("第6章 √z の微分 1/(2√z)", sp.simplify(sp.diff(sp.sqrt(zz), zz) - 1 / (2 * sp.sqrt(zz))) == 0)
E_ = lambda r: 1 / (2 * math.sqrt(r))
check("第6章距離が 1/4 で電場は2倍（1 mm → 0.25 mm）、0.01 mm で10倍", close(E_(0.25) / E_(1), 2) and close(E_(0.01) / E_(1), 10))
check("第6章 √z は、板だけを除いた 360° を右半分の 180° へ", close(math.degrees(cmath.phase(cmath.sqrt(cmath.exp(1j * PI * 0.999999)))), 90, 1e-3) and close(math.degrees(cmath.phase(cmath.sqrt(cmath.exp(-1j * PI * 0.999999)))), -90, 1e-3))
ok62 = all(close(cmath.sqrt(complex(c0**2 - t * t, 2 * c0 * t)).real, c0) for c0 in (0.4, 0.8, 1.2) for t in (-1, -0.2, 0.5, 1.4)) and all(close(cmath.sqrt(complex(s * s - d * d, 2 * s * d)).imag, d) for d in (0.4, -0.8, 1.2) for s in (0.1, 0.7, 1.3))
check("図6.2 放物線は √z の実部（等ポテンシャル線）・虚部（電気力線）が一定の線", ok62)
gap = [c1**2 - c0**2 for c0, c1 in ((0, 0.4), (0.4, 0.8), (0.8, 1.2))]
check("図6.2 縁の正面で、等ポテンシャル線の間隔は縁に近いほどせまい", gap[0] < gap[1] < gap[2])
Usp = sp.symbols("k", positive=True)
check("第6章流れの速さを k 倍しても、壁の上の流れ関数は0のまま", (Usp * V).subs(x, 0) == 0 and (Usp * V).subs(y, 0) == 0)

# ── 本文に書いた数が、原稿にあるか（直したときの取り残しを見つける） ───────────
T = text("ch1.typ", "ch2.typ", "ch3.typ", "ch4.typ", "ch5.typ", "ch6.typ")
for s in ("約 2.7 倍", "$2.1 + 2 ii$", "$2 + 2.1 ii$", "約 2.8 倍", "0.8125", "$-51$", "約 1.54", "$0.1 ii$", "2.94", "3.12", "約 0.03", "約 0.37 倍", "$6 - 0.5 ii$", "0.25 mm では2倍", "0.01 mm では10倍"):
    check(f"原稿に「{s}」がある", s in T)


# 図2.2　微分で変換した直交する2方向
derivative = 2 * (1 + 1j)
images = [derivative * h for h in (1, 1j)]
check("図2.2 像の倍率と直角", all(close(abs(z), math.sqrt(8)) for z in images)
      and close(images[1] / images[0], 1j) and "cmul((2, 2), (0, h))" in FIGS)
# 図3.3　半径2の円弧を0.1ラジアンずつ進む
arc_points = [2 * cmath.exp(0.1j * j) for j in range(6)]
increments = [1j * z * 0.1 / z for z in arc_points[:-1]]
check("図3.3 5区間の接線の和", all(close(d, .1j) for d in increments) and close(sum(increments), .5j))
check("図3.3 円弧の長さと角度", close(abs(arc_points[0]) * .5, 1)
      and close(cmath.phase(arc_points[-1] / arc_points[0]), .5) and "let step = 0.1" in FIGS)

print("すべて OK" if ok_all else "NG があります")
raise SystemExit(0 if ok_all else 1)
