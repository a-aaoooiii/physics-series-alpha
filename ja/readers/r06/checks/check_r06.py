#!/usr/bin/env python3
"""読み物 第6巻「惑星の軌道」の検算。本文の式と数値、たとえの中の数値、図の曲線のもとの式と図に書いた数を、
本文とは独立に SymPy と数値で確かめる（球殻の足し算と、軌道・周期・近点の移動は、公式を使わずに数値で追う）。
図の式は readers/r06/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r06/checks/check_r06.py   （各行が OK なら合格。NG があれば終了コード1）"""
import math
import pathlib
import re
import sys

import sympy as sp

ok_all = True
pi = math.pi


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(a, b, rel=0.01):
    return abs(float(a) - float(b)) <= rel * abs(float(b)) + 1e-15


def eq(a, b):
    return sp.simplify(a - b) == 0


HERE = pathlib.Path(__file__).resolve().parent.parent
FIGS = (HERE / "figs.typ").read_text()

# 定数（本編 第6巻と同じ値）
G = 6.67e-11
RE = 6.37e6
gE = 9.8
Ms, Me, Mm = 2.0e30, 5.97e24, 7.35e22
rm, Tm = 3.84e8, 2.36e6
AU, YR = 1.50e11, 3.16e7

# ── はじめに・おわりに ─────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\(.*\),\s*(\d)\)\n", FIGS))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} に、章のファイル {chs} が全部出る", sorted(set(tags)) == chs == [1, 2, 3, 4, 5, 6])
check("はじめに 位置は3つの数、天体2つで6つ。6 → 3 → 2 → 1", 3 * 2 == 6 and 6 - 3 == 3 and 3 - 1 == 2 and 2 - 1 == 1)

# ── 第1章 ─────────────────────────────────────────
check("第1章 月までの距離は地球の半径の約60倍", near(rm / RE, 60, 0.01))
check("第1章 60² = 3600、9.8 ÷ 3600 ≈ 0.0027 m/s²", 60**2 == 3600 and round(9.8 / 3600, 4) == 0.0027)
vm = 2 * pi * rm / Tm
check("第1章 月は1秒に約 1020 m 進む（周期 2.36×10⁶ s）", near(vm, 1020, 0.005))
check("第1章 1020² ÷ (3.84×10⁸) ≈ 0.0027 m/s²（周期から直接でも同じ）", round(1020**2 / 3.84e8, 4) == 0.0027 and round(rm * (2 * pi / Tm) ** 2, 4) == 0.0027)
check("第1章 距離が2倍で 1/4、3倍で 1/9", sp.Rational(1, 2) ** 2 == sp.Rational(1, 4) and sp.Rational(1, 3) ** 2 == sp.Rational(1, 9))
check("第1章 60 kg の2人が 1 m 離れて引き合う力 ≈ 2.4×10⁻⁷ N", near(G * 60 * 60 / 1**2, 2.4e-7, 0.005))
check("第1章 地球の裏側まで約 13000 km（直径）", round(2 * RE / 1e6) == 13)
check("第1章 円すい：広さ 1:9、強さ 1:1/9 で、かけると同じ", 1 * 1 == 9 * sp.Rational(1, 9))


def shell_force(r, a=1.0, n=2.0, N=4000, sel=lambda ell: True):
    """半径 a・質量1の殻が、中心から r の点を中心向きに引く力（GMm = 1、力は距離の n 乗に反比例）。角で輪に分けて足す"""
    s = 0.0
    for i in range(N):
        th = pi * (i + 0.5) / N
        dm = 0.5 * math.sin(th) * pi / N
        ell = math.sqrt(r * r + a * a - 2 * a * r * math.cos(th))
        if sel(ell):
            s += dm * (r - a * math.cos(th)) / ell / ell**n
    return s


check("第1章 殻の外（中心から半径の2倍）では、全質量が中心にあるときと同じ 1/4", near(shell_force(2.0), 0.25, 1e-5))
check("第1章 殻の外の別の点（1.3倍、5倍）でも 1/r²", near(shell_force(1.3), 1 / 1.69, 1e-4) and near(shell_force(5.0), 1 / 25, 1e-5))
check("第1章 殻の中ではどこでも0（中心から 0.25、0.5、0.9）", all(abs(shell_force(q)) < 2e-5 for q in (0.25, 0.5, 0.9)))
check("第1章 逆2乗でなければ合わない（3乗に反比例：中は0でなく、外は 1/r³ と違う）", abs(shell_force(0.5, n=3)) > 0.1 and not near(shell_force(2.0, n=3), 1 / 8, 0.05))
tan2 = math.sqrt(3)  # P(r = 2) から殻への接線の長さ（見える部分と隠れた部分の境）
check("第1章 見える部分と隠れた部分は、ちょうど半分ずつ引く", near(shell_force(2.0, N=40000, sel=lambda e: e < tan2), 0.125, 1e-3) and near(shell_force(2.0, N=40000, sel=lambda e: e >= tan2), 0.125, 1e-3))
check("第1章 中心にあるときに比べて、見える 1/4 は2倍、隠れた 3/4 は 2/3 倍。1/4 × 2 + 3/4 × 2/3 = 1", near(shell_force(2.0, N=40000, sel=lambda e: e < tan2) / (0.25 / 4), 2, 1e-3) and near(shell_force(2.0, N=40000, sel=lambda e: e >= tan2) / (0.75 / 4), 2 / 3, 1e-3) and sp.Rational(1, 4) * 2 + sp.Rational(3, 4) * sp.Rational(2, 3) == 1)
check("第1章 見える部分は、殻の質量の 1/4（中心から見て ±60°）", near((1 - math.cos(math.radians(60))) / 2, 0.25, 1e-12) and near(math.acos(1 / 2), math.radians(60), 1e-12))
check("第1章 半分の深さ：質量 1/8、近い分 4倍で、引力は 1/2", sp.Rational(1, 2) ** 3 * 4 == sp.Rational(1, 2) and 2**3 == 8)
# 図1.1〜1.3
check("図1.2 左：P は中心から a/2 で、近い壁 a/2、遠い壁 3a/2（1 : 3）", (1 + 0.5) / (1 - 0.5) == 3)
check("図1.2 右：P は中心から 2a で、手前の壁 a、奥の壁 3a（1 : 3）", (2 + 1) / (2 - 1) == 3)


def hit(px, t, sgn, a=1.55):
    return -px * math.cos(t) + sgn * math.sqrt(a * a - (px * math.sin(t)) ** 2)


t9 = math.radians(171)
check("図1.2 円すいのふち（±9°）が殻と2回交わる（左右とも根号の中が正）", 1.55**2 - (3.1 * math.sin(t9)) ** 2 > 0 and hit(3.1, t9, -1) > 0 and hit(0.775, math.radians(9), 1) > 0)
check("図1.3 表面で1、半分で 1/2、2倍で 1/4、3倍で 1/9", 0.5 * 1 == 0.5 and 1 / 2**2 == 0.25 and near(1 / 3**2, 1 / 9))

# ── 第2章 ─────────────────────────────────────────
r, m, M, Gs, L, k = sp.symbols("r m M G L k", positive=True)
U = -Gs * M * m / r
check("第2章 U = −GMm/r の坂の急さ dU/dr = GMm/r²（引力の大きさ）", eq(sp.diff(U, r), Gs * M * m / r**2))
R, h = sp.symbols("R h", positive=True)
check("第2章 地表のまわりでは U の差が mgh（g = GM/R²。1次の項）", eq(sp.diff(U.subs(r, R + h) - U.subs(r, R), h).subs(h, 0), m * Gs * M / R**2))
check("第2章 谷の深さ100は、1 kg なら約 6.2×10⁷ J", near(gE * RE, 6.2e7, 0.01))
K = lambda v: v**2 / 2 / (gE * RE) * 100  # noqa: E731  地表での谷の深さを100とした運動エネルギー
check("第2章 5.0 km/s の運動エネルギーは約20、7.9 km/s は約50", near(K(5.0e3), 20, 0.002) and near(K(7.9e3), 50, 0.002))
check("第2章 −100 + 20 = −80、100 ÷ 80 = 1.25 倍、高さは半径の 0.25 倍 ≈ 1600 km", -100 + 20 == -80 and 100 / 80 == 1.25 and round(0.25 * RE / 1e3, -2) == 1600)
check("第2章 正確に計算しても 1600 km（本編の例題）", near(RE / (1 - 25e6 / (2 * gE * RE)) - RE, 1.6e6, 0.005))
check("第2章 mgh の式では 0.2R ≈ 1300 km（v²/2g でも同じ）", round(0.2 * RE / 1e3, -2) == 1300 and round(25e6 / (2 * gE) / 1e3, -2) == 1300)
check("第2章 深さは距離の2倍で50、4倍で25。K = 50 なら E = −50 で2倍まで", 100 / 2 == 50 and 100 / 4 == 25 and 100 / 50 == 2)
vesc = math.sqrt(2 * gE * RE)
check("第2章 5.0 × √5 ≈ 11 km/s は、式 √(2GM/R) = √(2gR) と同じ", round(5 * math.sqrt(5)) == 11 and round(vesc / 1e3) == 11 and near(5e3 * math.sqrt(5), vesc, 0.002) and 100 / 20 == 5)
check("第2章 12 km/s なら全エネルギーは正（K ≈ 115）", near(K(12e3), 115, 0.003))
check("第2章 脱出速度は打ち上げる物体の質量によらない", eq(sp.solve(sp.Eq(m * sp.Symbol("v", positive=True) ** 2 / 2, Gs * M * m / R), sp.Symbol("v", positive=True))[0], sp.sqrt(2 * Gs * M / R)))
U21 = lambda x: -100 / x  # noqa: E731
check("図2.1 U(1.25) = −80、U(2) = −50、地表で −100", U21(1.25) == -80 and U21(2) == -50 and U21(1) == -100)
check("図2.2 E = −80 と交わる高さ：直線 0.2R ≈ 1274 km、曲線 0.25R ≈ 1592 km", near(-100 + 100 * 0.2, -80, 1e-12) and near(-100 / 1.25, -80, 1e-12) and near(0.2 * 6370, 1274, 1e-9) and near(0.25 * 6370, 1592.5, 1e-9))
check("図2.2 直線は曲線の地表での接線で、上ではいつも曲線より高い", all(-100 + 100 * q > -100 / (1 + q) for q in (0.05, 0.1, 0.2, 0.33)))

# ── 第3章 ─────────────────────────────────────────
check("第3章 質量 1:3 なら、重心からの距離は 3:1（重心の条件 m1 r1 = m2 r2）", 1 * 3 == 3 * 1)
check("図3.1 引き合う力の2本の矢印は同じ長さ", re.search(r"arr\(P1, \(P1\.at\(0\) - ([\d.]+) \* u", FIGS)[1] == re.search(r"arr\(P2, \(P2\.at\(0\) \+ ([\d.]+) \* u", FIGS)[1])
check("第3章 月の質量は地球の約 1/81", near(Me / Mm, 81, 0.005))
rc = Mm / (Me + Mm) * rm
check("第3章 地球と月の重心は、地球の中心から約 4700 km（地球の中）", round(rc / 1e3, -2) == 4700 and rc < RE)
check("第3章 太陽と地球の重心は、太陽の中心から約 450 km。太陽の半径は約700000 km", near(6.0e24 / (Ms + 6.0e24) * AU / 1e3, 450, 0.01) and near(6.96e8 / 1e3, 7e5, 0.01))
F = sp.Symbol("F", positive=True)
check("第3章 相対加速度 F + F/3 = 4F/3 = F ÷ (3/4)", eq(F + F / 3, 4 * F / 3) and eq(F / sp.Rational(3, 4), 4 * F / 3))
m1, m2 = sp.symbols("m1 m2", positive=True)
mu = m1 * m2 / (m1 + m2)
check("第3章 μ = m1 m2/(m1 + m2)：1 と 3 で 3/4、1/μ = 1/m1 + 1/m2", mu.subs({m1: 1, m2: 3}) == sp.Rational(3, 4) and eq(1 / mu, 1 / m1 + 1 / m2))
check("第3章 太陽は地球の約330000倍、換算質量のずれは1000000分の3", near(1.99e30 / 5.97e24, 3.3e5, 0.02) and round((1 - 1 / (1 + 5.97e24 / 1.99e30)) * 1e6) == 3)
check("第3章 mr²φ′ 一定：r が半分なら φ′ は4倍", 1 / 0.5**2 == 4)
check("第3章 半径 2 m、3 rad/s：2 × 3² = 18、速さ 6、6² ÷ 2 = 18", 2 * 3**2 == 18 and 2 * 3 == 6 and 6**2 / 2 == 18)
t = sp.Symbol("t")
rr, ph = sp.Function("r")(t), sp.Function("phi")(t)
x, y = rr * sp.cos(ph), rr * sp.sin(ph)
ar = sp.simplify(sp.diff(x, t, 2) * sp.cos(ph) + sp.diff(y, t, 2) * sp.sin(ph))
check("第3章 中心から遠ざかる向きの加速度は r″ − rφ′²", eq(ar, sp.diff(rr, t, 2) - rr * sp.diff(ph, t) ** 2))
check("図3.1 速度の矢印 1.65 : 0.55 = 3 : 1、半径 2.1 : 0.7 = 3 : 1", near(1.65 / 0.55, 3, 1e-9) and near(2.1 / 0.7, 3, 1e-9))

# ── 第4章 ─────────────────────────────────────────
check("第4章 1秒に 9.8 × 1² ÷ 2 = 4.9 m 落ちる", near(9.8 * 1**2 / 2, 4.9, 1e-12))
check("第4章 7.9 km 先の地面は 4.9 m 低い（√(R² + d²) − R）", round(math.sqrt(RE**2 + 7900**2) - RE, 1) == 4.9)
check("第4章 円軌道の速さ √(gR) ≈ 7.9 km/s、運動エネルギーは谷の深さの半分（どの距離でも）", near(math.sqrt(gE * RE), 7.9e3, 0.002) and eq(m * (Gs * M / r) / 2, -U / 2))
spin = lambda q: 50 / q**2  # noqa: E731  回る分（円軌道の距離を1、谷の深さを100とする）
well = lambda q: 100 / q  # noqa: E731  谷の深さ
Ue = lambda q: spin(q) - well(q)  # noqa: E731
check("第4章 1 kg なら、引力の加速度 GM/r² = 谷の深さ ÷ 距離。v²/r と等しいので v² = 谷の深さ", eq((-U / m) / r, Gs * M / r**2) and eq(sp.solve(sp.Eq(k / r, Gs * M / r**2), k)[0], -U / m))
check("第4章 半分の距離：角速度4倍、回る速さ2倍、回る分4倍", 1 / 0.5**2 == 4 and 0.5 * 4 == 2 and spin(0.5) / spin(1) == 4)
check("第4章 半分の距離：谷から +100、回る分 50 → 200（+150）、差し引き 50 足りない", well(0.5) - well(1) == 100 and spin(0.5) == 200 and spin(0.5) - spin(1) == 150 and 150 - 100 == 50)
check("第4章 4分の1の距離：谷 400、回る分 50 × 16 = 800", well(0.25) == 400 and spin(0.25) == 800)
rp, phd = sp.symbols("rp phid")
E1 = m * rp**2 / 2 + m * r**2 * phd**2 / 2 + U
check("第4章 φ′ = L/(mr²) を入れると、回る分は L²/(2mr²)", eq(E1.subs(phd, L / (m * r**2)), m * rp**2 / 2 + U + L**2 / (2 * m * r**2)))
check("第4章 U_eff：距離1で −50、半分で 0、2倍で −37.5（−50 + 12.5）", Ue(1) == -50 and Ue(0.5) == 0 and Ue(2) == -37.5 and spin(2) == 12.5)
q = sp.Symbol("q", positive=True)
Ueq = -100 / q + 50 / q**2
check("図4.3 谷の底は距離1（微分が0、2階微分が正）", sp.solve(sp.diff(Ueq, q), q) == [1] and sp.diff(Ueq, q, 2).subs(q, 1) > 0)
check("図4.3 E = −37.5 の折り返しは 2/3 と 2", set(sp.solve(sp.Eq(Ueq, sp.Rational(-75, 2)), q)) == {sp.Rational(2, 3), sp.Integer(2)})
check("図4.3 E = 62.5 の折り返しは 0.4 だけ", sp.solve(sp.Eq(Ueq, sp.Rational(125, 2)), q) == [sp.Rational(2, 5)])
check("図4.3 E = 0 の折り返しは 1/2 だけ（E ≥ 0 なら内側の1つだけ）", sp.solve(sp.Eq(Ueq, 0), q) == [sp.Rational(1, 2)])
check("第4章 角運動量0なら壁がない（U_eff = U で、どこまでも下がる）", (-100 / q).subs(q, sp.Rational(1, 100)) < -5000)


# ── 第5章：軌道を、運動方程式から小さな時間の刻みで追う（GMm の単位は、谷の深さ100 → GM = 100、m = 1、L² = 100） ──
def orbit(E, n=2.0, dt=2e-5, turns=1.0, r_start=None, tmax=50.0):
    """平面の運動を x, y のまま4次のルンゲ・クッタで追い、(角, 距離, 時刻, 掃いた面積) の列を返す。引力は 100/r^n、L = 10、近点から出発"""
    # 近点：E = −100/r + 50/r² の小さいほうの解（n = 2 のとき）
    r0 = r_start
    st = [r0, 0.0, 0.0, 10.0 / r0]

    def f(s):
        d = math.hypot(s[0], s[1])
        a = -100.0 / d ** (n + 1)
        return [s[2], s[3], a * s[0], a * s[1]]

    out = [(0.0, r0, 0.0, 0.0)]
    ang, area, tt = 0.0, 0.0, 0.0
    while ang < 2 * pi * turns and tt < tmax:
        k1 = f(st)
        k2 = f([st[i] + dt / 2 * k1[i] for i in range(4)])
        k3 = f([st[i] + dt / 2 * k2[i] for i in range(4)])
        k4 = f([st[i] + dt * k3[i] for i in range(4)])
        new = [st[i] + dt / 6 * (k1[i] + 2 * k2[i] + 2 * k3[i] + k4[i]) for i in range(4)]
        cr = st[0] * new[1] - st[1] * new[0]
        ang += math.atan2(cr, st[0] * new[0] + st[1] * new[1])
        area += cr / 2
        tt += dt
        st = new
        out.append((ang, math.hypot(st[0], st[1]), tt, area))
    return out


orb = orbit(-37.5, r_start=2 / 3)
at = lambda deg: min(orb, key=lambda s: abs(s[0] - math.radians(deg)))  # noqa: E731
check("第5章 運動方程式を追った軌道：0、90、180、270、360度で距離 2/3、1、2、1、2/3", all(near(at(d)[1], v, 1e-3) for d, v in ((0, 2 / 3), (90, 1), (180, 2), (270, 1), (360, 2 / 3))))
check("第5章 途中もすべて r = 1/(1 + 0.5 cos φ) の上", all(near(s[1], 1 / (1 + 0.5 * math.cos(s[0])), 1e-3) for s in orb[::500]))
check("第5章 逆数は 1.5、1、0.5、1、1.5（まん中1、振れ幅 0.5）", [1 + 0.5 * c for c in (1, 0, -1, 0, 1)] == [1.5, 1, 0.5, 1, 1.5])
u, phi, p, e = sp.symbols("u phi p e", positive=True)
usol = (1 + e * sp.cos(phi)) / p
check("第5章 1/r = (1 + e cos φ)/p は、単振動の式 u″ + u = 一定（角振動数1）を満たす", eq(sp.diff(usol, phi, 2) + usol, 1 / p))
check("第5章 p は真横（90°）の距離", eq((p / (1 + e * sp.cos(phi))).subs(phi, sp.pi / 2), p))
# 離心率とエネルギー：E = (GMm/2p)(e² − 1)。GMm = 100、p = 1
check("図5.2 e = 0、0.5、1、1.5 で E = −50、−37.5、0、62.5（図4.3 の線と同じ）", [50 * (ee**2 - 1) for ee in (0, 0.5, 1, 1.5)] == [-50, -37.5, 0, 62.5])
check("図5.2 e = 1.5 の近点は 1/(1 + 1.5) = 0.4", near(1 / 2.5, 0.4, 1e-12))
check("第5章 e = 1 は反対の向き（180°）で 1/r = 0、e = 1.5 はその手前（約132°）で0", 1 + math.cos(pi) == 0 and 90 < math.degrees(math.acos(-1 / 1.5)) < 180)
check("第5章 長い軸 2 + 2/3 = 8/3、長半径 4/3、太陽のずれ 4/3 − 2/3 = 2/3 = ae", sp.Rational(2, 3) + 2 == sp.Rational(8, 3) and sp.Rational(4, 3) - sp.Rational(2, 3) == sp.Rational(1, 2) * sp.Rational(4, 3))
C5, F2 = (-2 / 3, 0), (-4 / 3, 0)
pts = [(1 / (1 + 0.5 * math.cos(a)) * math.cos(a), 1 / (1 + 0.5 * math.cos(a)) * math.sin(a)) for a in [0.1 * i for i in range(63)]]
check("第5章 楕円の上のどの点でも、2つの焦点からの距離の和は 2a = 8/3", all(near(math.hypot(*P) + math.hypot(P[0] - F2[0], P[1]), 8 / 3, 1e-9) for P in pts))
check("第5章 地球 e ≈ 0.017（近点 1.47、遠点 1.52×10¹¹ m）で、ずれは長半径の約 1.7%", near((1.52 - 1.47) / (1.52 + 1.47), 0.017, 0.02))
check("第5章 地球の軌道の短半径は長半径の 0.9999 倍（形はほとんど円）", round(math.sqrt(1 - 0.017**2), 4) == 0.9999)
T = orb[-1][2]
check("第5章 面積速度はずっと同じ（L/2m = 5）", all(near((orb[i + 500][3] - orb[i][3]) / (orb[i + 500][2] - orb[i][2]), 5, 1e-3) for i in range(0, len(orb) - 501, 2000)))
v_near, v_far = 10 / (2 / 3), 10 / 2
check("第5章 近点と遠点の速さは 3 対 1（赤い線の惑星）", near(v_near / v_far, 3, 1e-12))
check("第5章 地球は約3%、ハレー彗星（e = 0.967）は約60倍", 3 <= (1.017 / 0.983 - 1) * 100 < 3.5 and round(1.967 / 0.033, -1) == 60)


def true_anomaly(Ma, ec):
    Ek = Ma
    for _ in range(60):
        Ek -= (Ek - ec * math.sin(Ek) - Ma) / (1 - ec * math.cos(Ek))
    return 2 * math.atan2(math.sqrt(1 + ec) * math.sin(Ek / 2), math.sqrt(1 - ec) * math.cos(Ek / 2))


f1 = math.degrees(true_anomaly(2 * pi / 16, 0.5))
f2 = 180 - math.degrees(true_anomaly(pi - 2 * pi / 16, 0.5))
check("図5.3 周期の 1/8 に掃く扇形：近点 ±66.51°、遠点 ±8.73°（ケプラー方程式）", abs(f1 - 66.51) < 0.01 and abs(f2 - 8.73) < 0.01)
near_t = min(orb, key=lambda s: abs(s[0] - math.radians(66.51)))[2]
check("図5.3 軌道を追っても、近点から 66.51° までに周期の 1/16", near(near_t / T, 1 / 16, 2e-3))
check("第5章 e = 0.6 なら短半径 0.8 倍。面積も角運動量も 0.8 倍", near(math.sqrt(1 - 0.36), 0.8, 1e-12))
check("第5章 T² = 4π²a³/(GM)：追った周期と同じ（a = 4/3、GM = 100）", near(T, 2 * pi * math.sqrt((4 / 3) ** 3 / 100), 1e-3))
a = sp.Symbol("a", positive=True)
Ls = m * sp.sqrt(Gs * M * a * (1 - e**2))
Tsym = sp.pi * a * a * sp.sqrt(1 - e**2) / (Ls / (2 * m))
check("第5章 面積 ÷ 面積速度から第3法則（e も m も消える）", sp.simplify(sp.powsimp(Tsym**2 - 4 * sp.pi**2 * a**3 / (Gs * M), force=True)) == 0)
check("第5章 4³ = 64 = 8²、火星 √(1.52³) ≈ 1.9 年", 4**3 == 64 == 8**2 and round(math.sqrt(1.52**3), 1) == 1.9)
check("第5章 太陽の質量 ≈ 2.0×10³⁰ kg（1年と 1 au から）", near(4 * pi**2 * AU**3 / (G * YR**2), 2.0e30, 0.005))

# ── 第6章 ─────────────────────────────────────────
x6 = sp.Symbol("x", positive=True)
ua = -2 / x6 + 1 / x6**2
ub = -1 / (3 * x6**3) + 1 / (2 * x6**2)
check("図6.1 左：x = 1 は谷の底（1階0、2階は正）、最小値 −1", sp.diff(ua, x6).subs(x6, 1) == 0 and sp.diff(ua, x6, 2).subs(x6, 1) > 0 and ua.subs(x6, 1) == -1)
check("図6.1 右：x = 1 は山の頂上（1階0、2階は負）。外側はずっと下り坂", sp.diff(ub, x6).subs(x6, 1) == 0 and sp.diff(ub, x6, 2).subs(x6, 1) < 0 and all(sp.diff(ub, x6).subs(x6, w) < 0 for w in (2, 5, 50)))
s08 = math.sqrt(0.2)
check("図6.1 左の赤い線（E = −0.8）の両端は、曲線の上", all(near(-2 / w + 1 / w**2, -0.8, 1e-9) for w in (1 / (1 + s08), 1 / (1 - s08))))
n, c0, r0 = sp.symbols("n c r0", positive=True)
fr = -c0 / r**n
L2 = c0 * m * r0 ** (3 - n)  # 円軌道の条件 c/r0ⁿ = L²/(m r0³)
Upp = -sp.diff(fr, r) + 3 * L2 / (m * r**4)
wphi2 = L2 / (m**2 * r0**4)
check("第6章 歩調の比 ω_r/ω_φ = √(3 − n)、n < 3 で安定", sp.simplify(Upp.subs(r, r0) / m / wphi2 - (3 - n)) == 0)
check("第6章 壁は、外向きに L²/(mr³)（距離の3乗に反比例）", eq(-sp.diff(L**2 / (2 * m * r**2), r), L**2 / (m * r**3)))
check("第6章 360 ÷ 0.88 ≈ 409 度、1周より約 49° 先", round(360 / 0.88) == 409 and round(360 * (1 / 0.88 - 1)) == 49)
check("図6.2 近点は φ = 2πk/ν（r = r0(1 − 0.3 cos νφ) が最小）", all(near(1 - 0.3 * math.cos(0.88 * 2 * pi * k_ / 0.88), 0.7, 1e-9) for k_ in range(4)))
d201 = 360 * (1 / math.sqrt(3 - 2.01) - 1)
check("第6章 n = 2.01 なら1周に約 1.8°、100周で約 180°（反対側）", round(d201, 1) == 1.8 and near(100 * d201, 180, 0.01))


def apsis(nn, r_s=0.999, dt=1e-4):
    """引力 100/r^nn（r = 1 で円軌道、L = 10）で、r = r_s の近点から次の近点までに回る角を追う"""
    st = [r_s, 0.0, 0.0, 10.0 / r_s]

    def f(s):
        d = math.hypot(s[0], s[1])
        g = -100.0 / d ** (nn + 1)
        return [s[2], s[3], g * s[0], g * s[1]]

    ang, prev, phase = 0.0, 0.0, 0
    while True:
        k1 = f(st); k2 = f([st[i] + dt / 2 * k1[i] for i in range(4)]); k3 = f([st[i] + dt / 2 * k2[i] for i in range(4)]); k4 = f([st[i] + dt * k3[i] for i in range(4)])
        new = [st[i] + dt / 6 * (k1[i] + 2 * k2[i] + 2 * k3[i] + k4[i]) for i in range(4)]
        dang = math.atan2(st[0] * new[1] - st[1] * new[0], st[0] * new[0] + st[1] * new[1])
        rv = new[0] * new[2] + new[1] * new[3]
        if phase == 0 and rv < 0:
            phase = 1
        elif phase == 1 and rv >= 0:
            return ang + dang * (-prev) / (rv - prev)
        ang += dang
        prev = rv
        st = new


check("第6章 運動を追っても、n = 2 ではちょうど1周、n = 2.01 では 1.8° 進む", near(math.degrees(apsis(2.0)), 360, 1e-4) and abs(math.degrees(apsis(2.01)) - 360 - 1.8) < 0.05)
check("第6章 水星：574 − 43 = 531 秒角がほかの惑星の分（「ほとんど」）、574秒角 ≈ 0.16 度、43秒角は1度の約 1/80", (574 - 43) / 574 > 0.9 and round(574 / 3600, 2) == 0.16 and 80 <= 3600 / 43 < 85)
check("第6章 水星は100年に約415周（「何周も」）", 400 < 36525 / 88.0 < 420)

# 図3.2　扇形の境界角を離心近点角に直し、経過時間を別々に求める。
import math
for center, half in [(0, 66.51), (180, 8.73)]:
    angle = math.radians(center - half)
    anomaly = 2 * math.atan2(math.sin(angle / 2), math.sqrt(3) * math.cos(angle / 2))
    elapsed = (math.radians(center) - anomaly + math.sin(anomaly) / 2) / math.pi
    check(f"図3.2 中心角の基準 {center} 度で公転周期の1/8", abs(elapsed - 1/8) < 0.0001)
for radius, u, rot, total in [(1, -100, 50, -50), (0.5, -200, 200, 0)]:
    check(f"図4.2 距離 {radius} の内訳", -100/radius == u and 50/radius**2 == rot and u + rot == total)

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
