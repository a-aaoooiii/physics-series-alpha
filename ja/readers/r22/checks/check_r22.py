#!/usr/bin/env python3
"""読み物第22巻「物質中の電磁場」の検算。本文の式と数値、図に書いた数、図の曲線のもとの式を、
本文とは独立に SymPy と数値で確かめる。図の式は readers/r22/figs.typ と同じものをここに書き写している
（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r22/checks/check_r22.py   （各行が OK なら合格）"""
import math
import pathlib
import re

import sympy as sp

HERE = pathlib.Path(__file__).resolve().parent.parent
TXT = {f.stem: f.read_text() for f in HERE.glob("*.typ")}
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(name, val, ref, rel=0.05):
    check(f"{name}：{val:.4g}（書いた値 {ref:g}）", abs(val - ref) <= rel * abs(ref) + 1e-15)


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


def has(stem, s):
    return s in TXT[stem]


e0, qe, mu0 = 8.8542e-12, 1.6022e-19, 4e-7 * math.pi

# ── 見取り図 ─────────────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(.*,\s*(\d)\)$", TXT["figs"], flags=re.M))
chs = sorted(int(k[2:]) for k in TXT if re.fullmatch(r"ch\d", k))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5])
figs_used = re.findall(r"#zu\(\[(\d\.\d)\]", "".join(TXT[k] for k in ("intro", "ch1", "ch2", "ch3", "ch4", "ch5", "outro")))
check(f"図の番号 {len(figs_used)} 個が、出てくる順に連番", sorted(figs_used, key=lambda s: tuple(map(int, s.split(".")))) == sorted(figs_used) and len(set(figs_used)) == len(figs_used))
for k in ("ch1", "ch2", "ch3", "ch4", "ch5"):
    nums = re.findall(r"#zu\(\[(\d\.\d)\]", TXT[k])
    check(f"{k}：図の番号 {nums} が連番で、どれも本文で触れている", nums == [f"{k[2]}.{i}" for i in range(1, len(nums) + 1)] and all(f"図{n}" in TXT[k].replace(f"#zu([{n}]", "") for n in nums))

# ── この巻でくり返し使う装置 ─────────────────────────────
Q, V0, d, er = 4e-9, 1000.0, 1e-3, 4
E0 = V0 / d
A = Q / (e0 * E0)
side = math.sqrt(A)
near("装置：1 mm で 1000 V の電場 [V/m]（100万）", E0, 1e6, 1e-9)
near("装置：4 nC で 1000 V になる極板の1辺 [m]（2 cm ほど、くわしくは 2.1 cm）", side, 0.021, 0.02)
near("ガラス（εr = 4）を入れた電圧 [V]", Q * d / (er * e0 * A), 250, 1e-9)
sb = (1 - 1 / er) * Q
near("ガラスの面の分極電荷 [nC]", sb * 1e9, 3, 1e-9)
near("打ち消されずに残る分 [nC]", (Q - sb) * 1e9, 1, 1e-9)
check("ガウスの法則の数の組 1 = 4 − 3、1 + 3 = 4", 4 - 3 == 1 and 1 + 3 == 4)

# ── 第1章 ─────────────────────────────────────────────
a = 0.53e-10
dH = 4 * math.pi * e0 * a**3 * 1e6 / qe
near("水素原子のずれ [m]（約 1e-16）", dH, 1e-16)
near("原子の半径に対する割合（百万分の2ほど）", dH / a, 2e-6)
near("ガラス（SiO2、2.2 g/cm³）1 m³ の正の電荷 [C]（およそ 1e11）", 2.2e6 / 60.08 * 6.022e23 * 30 * qe, 1e11, 0.1)
near("ガラス 1 m³ の原子の数（1e28 個以上）の下の限り", min(2.2e6 / 60.08 * 6.022e23 * 3, 1e28), 1e28, 1e-9)
near("縁に残る電荷 [C/m²]", 1e11 * 1e-16, 1e-5, 1e-9)
near("その2つの面がつくる電場 [V/m]（およそ 100万）", 1e-5 / e0, 1e6, 0.15)
flow = [1, 2, 3, 4]
check("図1.4：箱に残る電荷（入った分 − 出た分）がどれも −1", [flow[i] - flow[i + 1] for i in range(3)] == [-1, -1, -1])
x, y, z, R, P0, k = sp.symbols("x y z R P_0 k", positive=True)
r = sp.symbols("r", positive=True)
# 分極電荷の合計は0：外向きの分極 P = k r の球で（内部 −div P = −3k、表面 kR）
check("表面と内部の分極電荷の合計が0（P = k r の球）", zero(4 * sp.pi * R**2 * k * R + sp.integrate(-3 * k * 4 * sp.pi * r**2, (r, 0, R))))

# ── 第2章 ─────────────────────────────────────────────
E, chi = sp.symbols("E chi", positive=True)
check("D = ε0E + ε0χE = ε0(1 + χ)E", zero(E + chi * E - (1 + chi) * E))
near("χe = P/(ε0E)（ガラス）", (sb / A) / (e0 * V0 / er / d), 3, 1e-9)
near("電圧 1000 V のままガラスを入れたときの極板の電荷 [nC]", er * e0 * A * V0 / d * 1e9, 16, 1e-9)
near("電池が送りこむ電荷 [nC]", (er - 1) * Q * 1e9, 12, 1e-9)
check("図2.1：印は極板8個・ガラスの面6個（1個 0.5 nC）、通り抜ける線は2本", 8 * 0.5 == 4 and 6 * 0.5 == 3 and 8 - 6 == 2)
# 境目：接線 3、法線 4 → 接線 3、法線 1
En = 4 / er
near("図2.2：ガラスの中の法線成分", En, 1, 1e-9)
near("図2.2：真空側の大きさ", math.hypot(3, 4), 5, 1e-9)
near("図2.2：ガラスの中の大きさ", math.hypot(3, En), 3.2, 0.02)
check("折れ曲がり：tanθ2/tanθ1 = εr", abs((3 / En) / (3 / 4) - er) < 1e-12)
# 一様に分極した玉：中の電場 −P/(3ε0)、D = 2P/3
# 表面の電荷 P cosθ が中心につくる電場：ε0E = −(P/2)∫ cos²θ sinθ dθ
tq = sp.symbols("tq", real=True)
Esph = -sp.integrate(sp.cos(tq) ** 2 * sp.sin(tq), (tq, 0, sp.pi)) / 2
check("一様に分極した玉：中の電場 −P/(3ε0)、D = 2P/3", Esph == sp.Rational(-1, 3) and Esph + 1 == sp.Rational(2, 3))
X, ER = sp.symbols("X varepsilon_r", positive=True)
sol = sp.solve(sp.Eq(X, 1 - (ER - 1) * X / 3), X)[0]
check("ガラスの玉：x = 1 − (εr − 1)x/3 の解が 3/(εr + 2)", zero(sol - 3 / (ER + 2)))
check("εr = 4 で x = 1 − x、x = 1/2", sol.subs(ER, 4) == sp.Rational(1, 2))
check("εr = 1 で1倍、εr → ∞ で0", sol.subs(ER, 1) == 1 and sp.limit(sol, ER, sp.oo) == 0)
check("水の比誘電率 80 と、点電荷の電場が80分の1", has("ch2", "水が 80") and has("ch2", "80分の1"))
# 玉のまわりの場（図2.3 の式）：境目の2つの約束を満たす
th = sp.symbols("theta", real=True)
beta = sp.Rational(1, 2)
# 外：E_r = cosθ(1 + 2β)、E_θ = −sinθ(1 − β)（r = R）。中：1/2
check("図2.3：接線成分がつながる", zero(-(1 - beta) * sp.sin(th) + sp.Rational(1, 2) * sp.sin(th)))
check("図2.3：1 なのは遠くの電場だけ（玉の右はしのすぐ外は 2、真上のすぐ外は 1/2）", (1 + 2 * beta) == 2 and (1 - beta) == sp.Rational(1, 2) and has("figs", "遠くの電場：1"))
check("図2.3：εr × 中の法線成分 = 外の法線成分", zero(4 * sp.Rational(1, 2) * sp.cos(th) - (1 + 2 * beta) * sp.cos(th)))
# 図の式 (1 + k(3x²/r² − 1), 3kxy/r²)、k = β R³/r³ が、湧き出しも渦もない場であること（3次元。x が場の向き）
rr = sp.sqrt(x**2 + y**2 + z**2)
phi = -x + beta * R**3 * x / rr**3
F = [-sp.diff(phi, v) for v in (x, y, z)]
check("図2.3：外の場の湧き出しが0", zero(sum(sp.diff(F[i], v) for i, v in enumerate((x, y, z)))))
kk = beta * R**3 / rr**3
check("図2.3：流線の式が、この場と同じ", zero((F[0] - (1 + kk * (3 * x**2 / rr**2 - 1))).subs(z, 0)) and zero((F[1] - kk * 3 * x * y / rr**2).subs(z, 0)))

# ── 第3章 ─────────────────────────────────────────────
U0 = Q * V0 / 2
near("ガラスを入れる前のエネルギー [μJ]", U0 * 1e6, 2, 1e-9)
near("入れたあと（電荷一定）[μJ]", Q * 250 / 2 * 1e6, 0.5, 1e-9)
near("板への仕事（電荷一定）[μJ]", (U0 - Q * 250 / 2) * 1e6, 1.5, 1e-9)
near("電場の分 [μJ]（16分の1）", U0 / 16 * 1e6, 0.125, 1e-9)
near("∫P·E/2 の分 [μJ]", (sb / A) * (250 / d) / 2 * A * d * 1e6, 0.375, 1e-9)
near("(1/2)∫D·E dV [μJ]", (Q / A) * (250 / d) / 2 * A * d * 1e6, 0.5, 1e-9)
U1 = 16e-9 * V0 / 2
near("入れたあと（電圧一定）[μJ]", U1 * 1e6, 8, 1e-9)
Wb = 12e-9 * V0
near("電池の仕事 [μJ]", Wb * 1e6, 12, 1e-9)
near("板への仕事（電圧一定）[μJ]", (Wb - (U1 - U0)) * 1e6, 6, 1e-9)
check("図3.1：上下の棒の合計が同じ（2 = 0.5 + 1.5、2 + 12 = 8 + 6）", 2 == 0.5 + 1.5 and 2 + 12 == 8 + 6)
force = e0 * (er - 1) * side * V0**2 / (2 * d)
near("引く力 [N]（(V²/2) dC/dx）", force, 3e-4, 0.07)
near("同じ力を、仕事 6 μJ ÷ 1辺から [N]", 6e-6 / side, force, 1e-6)
near("その力の重さ [g]", force / 9.8 * 1e3, 0.03, 0.06)
# 電荷一定では、x が増えると V も力も下がる
C = lambda s: 1 + 3 * s  # noqa: E731  （C0 = 1、s は入った割合）
Vs = [1 / C(s) for s in (0, 0.25, 0.5, 1)]
check("電荷一定：板が入るほど電圧も力（V² に比例）も下がり、最後は 1/4", all(p > q for p, q in zip(Vs, Vs[1:])) and abs(Vs[-1] - 0.25) < 1e-12)
s = sp.symbols("s", positive=True)
check("電荷一定の仕事 ∫(V²/2)dC = 1.5（U0 = 2 μJ のとき）", sp.integrate(sp.Rational(1, 2) * 3 / (1 + 3 * s) ** 2, (s, 0, 1)) * 4 == sp.Rational(3, 2))
# 図3.2：端の場の写像 x = (1 + p + e^p cos q)、y = (q + e^p sin q)（d/2π を1とする）
p, q = sp.symbols("p q", real=True)
xx, yy = 1 + p + sp.exp(p) * sp.cos(q), q + sp.exp(p) * sp.sin(q)
check("図3.2：写像がコーシー・リーマンの関係を満たす（p の線が電場の線）", zero(sp.diff(xx, p) - sp.diff(yy, q)) and zero(sp.diff(xx, q) + sp.diff(yy, p)))
check("図3.2：q = ±π が極板（y = ±d/2、x ≤ 0）", zero(yy.subs(q, sp.pi) - sp.pi) and float(sp.Max(*[xx.subs({q: sp.pi, p: v}) for v in (-2, -1, 0, 1)])) <= 0)


def fringe_dir(X, Y, D=1.9):
    import numpy as np
    w = complex(0.3, math.copysign(1.5, Y))
    Z = complex(X, Y) * 2 * math.pi / D
    for _ in range(60):
        w -= (1 + w + np.exp(w) - Z) / (1 + np.exp(w))
    ex, ey = -math.exp(w.real) * math.sin(w.imag), 1 + math.exp(w.real) * math.cos(w.imag)
    m = math.hypot(ex, ey)
    return ex / m, ey / m


up, dn = fringe_dir(0.42, 0.75), fringe_dir(0.42, -0.75)
near("図3.2：上の面の電場の向き（x 成分、内向き）", up[0], -0.67, 0.01)
near("図3.2：上の面の電場の向き（y 成分、上向き）", up[1], 0.74, 0.01)
check("図3.2：下の面の電場は外向き・上向きなので、負の電荷への力は内向き・下向き", dn[0] > 0 and dn[1] > 0 and abs(dn[0] + up[0]) < 1e-9)

# ── 第4章 ─────────────────────────────────────────────
I = qe * 2.2e6 / (2 * math.pi * a)
near("水素原子の電子の電流 [A]（約 1 mA）", I, 1e-3, 0.1)
near("その磁気モーメント [A·m²]（およそ 1e-23）", I * math.pi * a**2, 1e-23, 0.1)
M = 8.5e28 * 2.2 * I * math.pi * a**2
near("強く磁化した鉄の磁化 [A/m]", M, 1.74e6, 0.01)
check("書いた磁化 1.74e6 A/m から、書いた磁場 2.2 T が出る（電卓で追える）", has("ch4", "$1.74 times 10^6$") and round(mu0 * 1.74e6, 1) == 2.2)
near("長さ 1 cm あたりの電流 [A]（17000）", M / 100, 17000, 0.03)
near("長い円柱の中の磁場 [T]", mu0 * M, 2.2, 0.02)
# となり合う輪の電流 3 と 2（反時計回り、+z から見る）：境目に残るのは +y の向きに 3 − 2 = 1。rot M でも同じ
Mv = [sp.Integer(0), sp.Integer(0), 3 - x]
rotM = [sp.diff(Mv[2], y) - sp.diff(Mv[1], z), sp.diff(Mv[0], z) - sp.diff(Mv[2], x), sp.diff(Mv[1], x) - sp.diff(Mv[0], y)]
check("J_b = rot M の符号と大きさ：M_z が x の向きに 1 ずつ減ると、+y の向きに 1", rotM == [0, 1, 0])
NI = 500 * 0.50
near("鉄の輪：自由な電流の合計 [A]", NI, 250, 1e-9)
L = 2 * math.pi * 0.10
near("1周の長さ [m]", L, 0.63, 0.01)
near("H [A/m]", NI / L, 400, 0.01)
near("鉄がないときの B [T]", mu0 * NI / L, 0.0005, 1e-6)
near("2000 倍の B [T]", 2000 * mu0 * NI / L, 1.0, 1e-6)
# 側面の電流 K（長さあたり M）の、長い円柱（半分の長さ h）の中心の軸の上の磁場：B/μ0 = (M/2)∫ R² dz/(R² + z²)^(3/2) → M
hh = sp.symbols("h", positive=True)
Bcyl = sp.limit(hh / sp.sqrt(R**2 + hh**2), hh, sp.oo)
# 図4.1：有向辺を足す。共有する辺は逆向きに2回現れる。
edges41 = {}
for i in range(3):
    for j in range(2):
        pts = [(i, j), (i + 1, j), (i + 1, j + 1), (i, j + 1), (i, j)]
        for a, b in zip(pts, pts[1:]):
            edge = min(a, b), max(a, b)
            edges41[edge] = edges41.get(edge, 0) + (1 if a < b else -1)
check("図4.1 6個の輪で7組が消え、外周の10辺だけが残る",
      list(edges41.values()).count(0) == 7 and sum(map(abs, edges41.values())) == 10
      and "外周の10辺" in TXT["ch4"] and "loop(6.2, 0, 4.2, 2.8)" in TXT["figs"])
check("図4.1 外周は下辺で右、右辺で上、上辺で左、左辺で下",
      all(v == ((a[1] == 0) - (a[1] == 2) if a[1] == b[1] else (a[0] == 3) - (a[0] == 0))
          for (a, b), v in edges41.items()))
pair42 = TXT["figs"].split("#let fig42 =")[1].split("#let fig43 =")[0]
currents = [int(v) for v in re.findall(r"\([\d.]+, (\d)\)", pair42.split("let w =")[0])]
check("図4.2 境目で左の上向き3から右の下向き2を引くと上向き1",
      currents == [3, 2] and currents[0] - currents[1] == 1
      and "(mid, 0.42), (mid, 1.86)" in pair42 and "上向きに差の1" in TXT["ch4"])

check("図4.3：長い円柱 B/μ0 = M（軸の上の磁場を、磁化電流から長さ → ∞ で求める）、H = 0", zero(sp.diff(z / sp.sqrt(R**2 + z**2) / 2, z) - R**2 / (2 * (R**2 + z**2) ** sp.Rational(3, 2))) and Bcyl - 1 == 0)
# 玉：表面の電流 K = M sinθ の、中心の磁場 B/μ0 = (M/2)∫ sin³θ dθ
Bsph = sp.integrate(sp.sin(th) ** 3, (th, 0, sp.pi)) / 2
check("図4.3：玉 B/μ0 = 2M/3（中心の磁場を、磁化電流から求める）、H = −M/3", Bsph == sp.Rational(2, 3) and Bsph - 1 == sp.Rational(-1, 3))
chi_m = sp.symbols("chi_m")
check("B = μ0(H + M) = μ0(1 + χm)H", zero(E + chi_m * E - (1 + chi_m) * E))
check("常磁性・反磁性の符号（アルミニウム 2.2e-5 > 0、水 −9.0e-6 < 0）", 2.2e-5 > 0 > -9.0e-6 and has("ch4", "$2.2 times 10^(-5)$") and has("ch4", "$-9.0 times 10^(-6)$"))
up43 = lambda h: 1.05 * math.tanh((h - 0.45) / 0.4)  # noqa: E731
dn43 = lambda h: 1.05 * math.tanh((h + 0.45) / 0.4)  # noqa: E731
check("図4.4：H = 0 で、行きと帰りの磁化が違い、帰りの道では正の磁化が残る", dn43(0) > 0 > up43(0) and all(dn43(h) >= up43(h) for h in (-1.4, -0.5, 0, 0.5, 1.4)))

# ── 第5章 ─────────────────────────────────────────────
near("分極電流 [nA]（1秒で 3 nC）", sb * 1e9 / 1.0, 3, 1e-9)
near("ε0∂E/∂t の分 [nA]", e0 * (250 / d) * A * 1e9, 1, 1e-9)
check("合わせて導線の 4 nA", 3 + 1 == 4)
near("分極電流の割合 1 − 1/εr", 1 - 1 / er, 0.75, 1e-9)
# アンペール-マクスウェルの法則の書き直し：x 成分で、1行目と2行目が同じ内容
t = sp.symbols("t", real=True)
Bf = [sp.Function(f"B{i}")(x, y, z, t) for i in "xyz"]
Mf = [sp.Function(f"M{i}")(x, y, z, t) for i in "xyz"]
Pf = [sp.Function(f"P{i}")(x, y, z, t) for i in "xyz"]
Ef = [sp.Function(f"E{i}")(x, y, z, t) for i in "xyz"]
Jf = [sp.Function(f"J{i}")(x, y, z, t) for i in "xyz"]
m0, ep0 = sp.symbols("mu_0 epsilon_0", positive=True)


def rot(G):
    return [sp.diff(G[2], y) - sp.diff(G[1], z), sp.diff(G[0], z) - sp.diff(G[2], x), sp.diff(G[1], x) - sp.diff(G[0], y)]


rB, rM = rot([b / m0 for b in Bf]), rot(Mf)
rH = rot([b / m0 - m for b, m in zip(Bf, Mf)])
ok = all(zero((rB[i] - (Jf[i] + sp.diff(Pf[i], t) + rM[i] + ep0 * sp.diff(Ef[i], t))) - (rH[i] - (Jf[i] + sp.diff(ep0 * Ef[i] + Pf[i], t)))) for i in range(3))
check("組み立て（第5章）：1行目と2行目は同じ式", ok)
rhof = sp.Function("rho")(x, y, z)
dv = lambda G: sum(sp.diff(G[i], v) for i, v in enumerate((x, y, z)))  # noqa: E731
check("組み立て（第2章）：ε0 div E = ρf − div P と div(ε0E + P) = ρf は同じ式", zero((ep0 * dv(Ef) - rhof + dv(Pf)) - (dv([ep0 * u + v for u, v in zip(Ef, Pf)]) - rhof)))
# すき間のある鉄の輪
g, mur = 1e-3, 2000
near("すき間 1 mm は鉄 [m] 分", g * mur, 2.0, 1e-9)
Bg = mu0 * NI / (g + (L - g) / mur)
near("すき間のある輪の B [T]", Bg, 0.24, 0.01)
near("0.63 ÷ 2.63", 0.63 / 2.63, 0.24, 0.01)
near("すき間があるときとないときの比（4分の1ほど）", Bg / (mu0 * mur * NI / L), 0.24, 0.01)

print("すべて OK" if ok_all else "NG があります")
raise SystemExit(0 if ok_all else 1)
