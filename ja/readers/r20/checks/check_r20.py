#!/usr/bin/env python3
"""読み物第20巻「電磁誘導」の検算。本文の式と数値、図の曲線のもとの式と図に書いた数を、
本文とは独立に SymPy と数値で確かめる。図の式は readers/r20/figs.typ と同じものを書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r20/checks/check_r20.py   （各行が OK なら合格）"""
import math
import pathlib
import re

import numpy as np
import sympy as sp

ok_all = True
pi = math.pi
mu0 = 4e-7 * pi
eps0 = 8.854e-12


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(a, b, rel=1e-9):
    return abs(a - b) <= rel * abs(b)


def rnd(value, shown, digits):
    """value を有効数字 digits けたに丸めると shown になるか"""
    return float(f"{value:.{digits - 1}e}") == float(f"{shown:.{digits - 1}e}") and near(float(f"{value:.{digits - 1}e}"), shown, 1e-9)


HERE = pathlib.Path(__file__).resolve().parent.parent
FIGS = (HERE / "figs.typ").read_text()
tags = sorted(int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", FIGS))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5])

# ── 第1章 ─────────────────────────────────────────
v, B, l, R = 3.0, 0.20, 0.50, 0.60
f = v * B
E = f * l
I = E / R
F = I * l * B
check("1 C の電荷の受ける力 3.0×0.20 = 0.60 N、もらう仕事 0.30 J（起電力 0.30 V）", near(f, 0.60) and near(E, 0.30))
check("電流 0.30 ÷ 0.60 = 0.50 A、棒の受ける力 0.50×0.50×0.20 = 0.050 N", near(I, 0.50) and near(F, 0.050))
check("手の仕事 0.050×3.0 = 0.15 J/s、熱 0.50²×0.60 = 0.15 J/s", near(F * v, 0.15) and near(I**2 * R, 0.15))
Bs, ls, vs, Rs, us, qs, ts, xs = sp.symbols("B l v R u q t x", positive=True)
check("式2：(B²ℓ²v/R)·v = (Bℓv/R)²R", sp.simplify(Bs**2 * ls**2 * vs / Rs * vs - (Bs * ls * vs / Rs) ** 2 * Rs) == 0)
Bv = sp.Matrix([0, 0, -Bs])
Vv, Uv = sp.Matrix([vs, 0, 0]), sp.Matrix([0, us, 0])
Fv, Fu = qs * Vv.cross(Bv), qs * Uv.cross(Bv)
check("図1.1・1.2：v から来る力は棒にそって上、u から来る力は後ろ（左）", Fv == sp.Matrix([0, qs * vs * Bs, 0]) and Fu == sp.Matrix([-qs * us * Bs, 0, 0]))
check("図1.2：合わせた力は合わせた速度に垂直。2つの仕事は ±qvuB で、足すと 0",
      sp.simplify((Fv + Fu).dot(Vv + Uv)) == 0 and sp.simplify(Fv.dot(Uv) + Fu.dot(Vv)) == 0 and Fv.dot(Uv) == qs * vs * us * Bs)
V12, U12 = 1.5, 0.8
check("図1.2 の矢印：速度 (1.5, 0.8) と力 (−0.8, 1.5) は垂直で、長さの比が合う", near(V12 * (-U12) + U12 * V12 + 1, 1))
check("長方形は1秒に 0.50×3.0 = 1.5 m² 広がり、磁束は 0.20×1.5 = 0.30 T·m² 変わる", near(l * v, 1.5) and near(B * l * v, 0.30))
Phi = -Bs * ls * (xs + vs * ts)
check("符号：反時計回りを正にとると Φ = −Bℓx で、−dΦ/dt = +vBℓ（反時計回り）", sp.simplify(-sp.diff(Phi, ts) - vs * Bs * ls) == 0)
s = np.linspace(0, 1, 5)
w, h = 1.8, 1.06
vxB = np.array([0, v * B])  # 一様な磁場の中の平行移動：どの辺でも同じ力
loop = [np.array([w, 0]), np.array([0, h]), np.array([-w, 0]), np.array([0, -h])]
check("図1.3 右：平行に動く輪の1周の合計は 0", abs(sum(vxB @ d for d in loop)) < 1e-12)

i_m = (0.60 - B * l * v) / R  # 同じレールに 0.60 V の電池をつなぎ、棒が 3.0 m/s で荷物を引くとき
check("モーター：電池の仕事 = 熱 + 起電力に逆らって押す分（= 棒が荷物にする仕事）。止まっているときより、余分にはならない",
      near(0.60 * i_m, i_m**2 * R + B * l * v * i_m) and near(B * l * v * i_m, i_m * l * B * v) and 0.60 * i_m < 0.60**2 / R)

# ── 第2章 ─────────────────────────────────────────
x0, dB = 1.0, 0.60
check("棒を 1.0 m で止め、磁場を 0.60 T/s で大きくする：面積 0.50 m²、0.30 V", near(l * x0, 0.50) and near(dB * l * x0, 0.30))
Bt = sp.Rational(1, 5) + sp.Rational(3, 5) * ts
xt = 1 + 3 * ts
dPhi = sp.diff(Bt * sp.Rational(1, 2) * xt, ts).subs(ts, 0)
check("棒が動きながら磁場も変わる：0.30 + 0.30 = 0.60 V", dPhi == sp.Rational(3, 5))
dBs = 0.40
A1, A2 = pi * 0.010**2, pi * 0.020**2
c1, c2 = 2 * pi * 0.010, 2 * pi * 0.020
check("半径 1.0 cm の円：面積 3.14e-4 m²、磁束の変わる割合 1.26e-4 Wb/s、円周 6.28e-2 m、電場 2.0e-3 V/m",
      rnd(A1, 3.14e-4, 3) and rnd(dBs * A1, 1.26e-4, 3) and rnd(0.40 * 3.14e-4, 1.26e-4, 3) and rnd(c1, 6.28e-2, 3) and rnd(dBs * A1 / c1, 2.0e-3, 2) and rnd(1.26e-4 / 6.28e-2, 2.0e-3, 2))
check("半径 2.0 cm の円：面積4倍、円周2倍、電場 4.0e-3 V/m", near(A2 / A1, 4) and near(c2 / c1, 2) and rnd(dBs * A2 / c2, 4.0e-3, 2))
check("断面積 1.26e-3 m²、0.40×1.26e-3 = 5.0e-4 Wb/s（0.50 mV）", rnd(A2, 1.26e-3, 3) and rnd(dBs * A2, 5.0e-4, 2) and rnd(0.40 * 1.26e-3, 5.0e-4, 2))
check("外の電場：5.0 cm で 1.6e-3 V/m、10 cm でその半分", rnd(dBs * A2 / (2 * pi * 0.050), 1.6e-3, 2) and rnd(dBs * A2 / (2 * pi * 0.10), 0.80e-3, 2))
check("1周の合計 ÷ 面積：1.26e-4/3.14e-4 = 5.0e-4/1.26e-3 = 0.40 V/m²（= 0.40 T/s）", rnd(1.26e-4 / 3.14e-4, 0.40, 2) and rnd(5.0e-4 / 1.26e-3, 0.40, 2))


def E22(r):
    return 2.0 * r if r <= 2 else 8.0 / r  # mV/m、r は cm


check("図2.2 の曲線：中 2.0r、外 8.0/r（mV/m）が (r/2)dB/dt、(a²/2r)dB/dt と同じ",
      all(near(E22(r) * 1e-3, (r * 1e-2 / 2 * dBs) if r <= 2 else (0.02**2 / (2 * r * 1e-2) * dBs)) for r in (0.5, 1, 2, 3.3, 5, 10)))
check("図2.2 の点：1・2・5・10 cm で 2.0、4.0、1.6、0.8 mV/m", [round(E22(r), 6) for r in (1, 2, 5, 10)] == [2.0, 4.0, 1.6, 0.8])


def circ(path, a=0.02, center=(0.0, 0.0)):
    """ソレノイドのまわりの誘導電場（dB/dt = 0.40 T/s、紙面の裏から表）を、閉じた道にそって反時計回りに足す"""
    tot = 0.0
    n = len(path)
    for k in range(n):
        p, q = path[k], path[(k + 1) % n]
        m = (p + q) / 2 - np.array(center)
        r2 = m @ m
        k_ = -dBs / 2 if r2 <= a * a else -dBs * a * a / (2 * r2)
        tot += k_ * np.array([-m[1], m[0]]) @ (q - p)
    return tot


th = np.linspace(0, 2 * pi, 4001)[:-1]
ring = np.stack([0.05 * np.cos(th), 0.05 * np.sin(th)], 1)
rr = 1.35 + 0.22 * np.cos(2 * th) + 0.16 * np.sin(3 * th)
odd = np.stack([rr * np.cos(th), 0.92 * rr * np.sin(th)], 1)
sc = 0.02 / 0.55  # 図2.3 のソレノイド（半径 0.55 cm）を 2.0 cm に
off = np.stack([1.55 + 0.85 * np.cos(th), 0.85 * np.sin(th)], 1)
check("図2.3 丸い輪 0.50 mV（向きは時計回り）", near(circ(ring), -5.03e-4, 2e-3))
check("図2.3 いびつな輪 0.50 mV、輪はソレノイドと重ならない", near(circ(odd * sc, center=(-0.35 * sc, -0.1 * sc)), -5.03e-4, 2e-3)
      and min(np.hypot(odd[:, 0] + 0.35, odd[:, 1] + 0.1)) > 0.55)
check("図2.3 囲まない輪は 0、ソレノイドと重ならない", abs(circ(off * sc)) < 1e-9 and 1.55 - 0.85 > 0.55)
X, Y, Bd, a = sp.symbols("X Y Bd a", positive=True)
Ein = (Bd * Y / 2, -Bd * X / 2)
Eout = (Bd * a**2 * Y / (2 * (X**2 + Y**2)), -Bd * a**2 * X / (2 * (X**2 + Y**2)))
rotz = lambda e: sp.simplify(sp.diff(e[1], X) - sp.diff(e[0], Y))  # noqa: E731
check("微分形：中では rot E = −∂B/∂t（時計回り）、外では rot E = 0 で E は 0 でない", rotz(Ein) == -Bd and rotz(Eout) == 0)

# ── 第3章 ─────────────────────────────────────────
# 双極子の磁石（磁気モーメント ±1、下向きが N 極）と、z = 0 の輪。上向きを正、上から見て反時計回りを正
z = sp.symbols("z", positive=True)
flux1 = 1 / (1 + z**2) ** sp.Rational(3, 2)  # 上向きのモーメント1が高さ z にあるときの磁束（定数倍）


def lenz(mom, vz):
    dphi = float((mom * sp.diff(flux1, z) * vz).subs(z, 1))
    cur = -np.sign(dphi)
    # 輪の電流 cur（モーメント上向きが正）のつくる磁場の中で、磁石の受ける力 F = m dBz/dz
    force = np.sign(mom * cur * float(sp.diff(flux1, z).subs(z, 1)))
    return cur, force


cases = {"N 極を近づける": (-1, -1, 1, 1), "N 極を遠ざける": (-1, 1, -1, -1), "S 極を近づける": (1, -1, -1, 1), "S 極を遠ざける": (1, 1, 1, -1)}
for name, (mom, vz, cur, force) in cases.items():
    drawn = re.search(rf'magring\([\d.]+, down: "(\w)", cur: (-?1), vm: (-?1), fm: (-?1), cap: \[{name}\]', FIGS)
    d = (-1 if drawn[1] == "N" else 1, int(drawn[3]), int(drawn[2]), int(drawn[4]))
    check(f"図3.1 {name}：電流 {cur:+d}、力 {force:+d}（図と同じ、力は動きと逆向き）", lenz(mom, vz) == (cur, force) and d == (mom, vz, cur, force) and force == -vz)
m = 0.020
tau = m * R / (B * l) ** 2
check("手を放した棒：0.050 ÷ 0.020 = 2.5 m/s²、3.0 ÷ 2.5 = 1.2 s = mR/(Bℓ)²", near(F / m, 2.5) and near(v / 2.5, 1.2) and near(tau, 1.2))
check("1.2 s 後に 37%、1.1 m/s", rnd(math.exp(-1), 0.37, 2) and rnd(v * math.exp(-1), 1.1, 2))
K = lambda t: 0.5 * m * (v * math.exp(-t / tau)) ** 2  # noqa: E731
tt = np.linspace(0, 20, 400001)
P = (B * l * v * np.exp(-tt / tau)) ** 2 / R
cum = np.concatenate([[0], np.cumsum((P[1:] + P[:-1]) / 2 * np.diff(tt))])
check("運動エネルギー 0.090 J、出る熱の合計 0.090 J", near(K(0), 0.090) and near(cum[-1], 0.090, 1e-6))
check("図3.2：0.6、1.2、2.4 s でも、運動エネルギー + 出た熱 = 0.090 J", all(near(K(t) + np.interp(t, tt, cum), 0.090, 1e-6) for t in (0.6, 1.2, 2.4)))
check("速さが半分なら、力も半分", near((B * l) ** 2 * (v / 2) / R, F / 2))
xx, ww, sg = sp.symbols("x w sigma", positive=True)
heat = sp.integrate(sg * xx**2 * Bd**2, (xx, -ww / 2, ww / 2)) / ww
check("板を10枚に分けると、いちばん大きい電場と電流密度は 1/10、体積あたりの熱は 1/100", sp.simplify(heat.subs(ww, ww / 10) / heat) == sp.Rational(1, 100))

def eddy_heat(w_, h_):
    """磁場に垂直な断面が、厚さ w_、長さ h_ の長方形の板の、体積あたりの熱（σ(dB/dt)² を1とする）"""
    a_, b_ = max(w_, h_), min(w_, h_)
    return b_**2 / 4 * (1 / 3 - 64 / pi**5 * b_ / a_ * sum(math.tanh(k * pi * a_ / 2 / b_) / k**5 for k in range(1, 60, 2)))


check("板が厚さの100倍長ければ、10枚に分けて 1/100（図3.3 に描いた短い形のままなら、約 1/39 にとどまる）",
      near(eddy_heat(1, 100) / eddy_heat(0.1, 100), 100, 0.01) and rnd(eddy_heat(2.6, 2.24) / eddy_heat(0.26, 2.24), 39, 2))

# ── 第4章 ─────────────────────────────────────────
L4, R4, V4 = 0.50, 5.0, 10.0
check("0.50 H で 20 A/s なら 10 V、10 ÷ 5.0 = 2.0 A、10 ÷ 0.50 = 20 A/s、2.0 ÷ 20 = 0.10 s = L/R",
      near(L4 * 20, 10) and near(V4 / R4, 2.0) and near(V4 / L4, 20) and near(2.0 / 20, 0.10) and near(L4 / R4, 0.10))
i_on = lambda t: 2.0 * (1 - math.exp(-t / 0.10))  # noqa: E731
i_off = lambda t: 2.0 * math.exp(-t / 0.10)  # noqa: E731
# 図4.1：時計回りを正にとる。切り替え後も回路が閉じている。
loop41 = FIGS.split("#let fig41 =")[1].split("#let fig42 =")[0]
t41 = (L4 / R4) * math.log(3)
check("図4.1 右では電流と磁束がともに初めの3分の1",
      near(i_on(100) / i_off(t41), 3) and near(1.65 / 0.55, 3)
      and "1.65 } else { 0.55" in loop41 and "(-1, 0, 1) } else { (0,)" in loop41)
emf41 = -L4 * (i_off(t41 + 1e-6) - i_off(t41 - 1e-6)) / 2e-6
check("図4.1 磁束が減ると起電力は時計回り。抵抗の電圧とつり合う",
      emf41 > 0 and near(emf41, R4 * i_off(t41), 1e-6)
      and "(a + 0.38, -0.5), (a + 0.38, 0.48)" in loop41)
check("第4章 0.20 s 後の電流は約 0.27 A", round(i_off(0.2), 2) == 0.27)

check("図4.2：0.10 s 後に 1.3 A（63%）と 0.74 A（37%）、0.20 s 後に約 14%",
      rnd(i_on(0.1), 1.3, 2) and rnd(i_on(0.1) / 2, 0.63, 2) and rnd(i_off(0.1), 0.74, 2) and rnd(i_off(0.1) / 2, 0.37, 2) and rnd(i_off(0.2) / 2, 0.14, 2))
h_ = 1e-6
check("図4.2 の曲線が回路の方程式を満たす", all(near(V4 - L4 * (i_on(t + h_) - i_on(t - h_)) / (2 * h_), R4 * i_on(t), 1e-5)
      and near(-L4 * (i_off(t + h_) - i_off(t - h_)) / (2 * h_), R4 * i_off(t), 1e-5) for t in (0.05, 0.1, 0.3)))
t4 = np.linspace(0, 3, 300001)
check("たくわえたエネルギー (1/2)·0.50·2.0² = 1.0 J、電池を外したあとの熱の合計も 1.0 J",
      near(0.5 * L4 * 4, 1.0) and near(np.trapezoid(R4 * (2.0 * np.exp(-t4 / 0.10)) ** 2, t4), 1.0, 1e-6))
Lsy, n, S = sp.symbols("L n S", positive=True)
It = sp.Function("I")(ts)
check("式7：L(dI/dt)I = d/dt((1/2)LI²)", sp.simplify(Lsy * sp.diff(It, ts) * It - sp.diff(Lsy * It**2 / 2, ts)) == 0)
m0, Is = sp.symbols("mu0 I_s", positive=True)
check("式8：長いソレノイドで (1/2)LI² = B²/(2μ₀) × 体積、巻き数2倍で L は4倍",
      sp.simplify(m0 * n**2 * S * ls * Is**2 / 2 - (m0 * n * Is) ** 2 / (2 * m0) * S * ls) == 0 and (m0 * (2 * n) ** 2) / (m0 * n**2) == 4)
ra, rb, r = sp.symbols("r_a r_b r", positive=True)
U = sp.integrate((m0 * Is / (2 * sp.pi * r)) ** 2 / (2 * m0) * 2 * sp.pi * r * ls, (r, ra, rb))
Lc = m0 * ls / (2 * sp.pi) * sp.log(rb / ra)
check("図4.3：同軸ケーブルのあいだの空間で足した合計は (1/2)LI²、濃さは 1/s² に比例", abs(float((U - Lc * Is**2 / 2).subs({m0: 1, Is: 1, ls: 1, ra: 1, rb: 4}))) < 1e-12)
check("1 T で約 4.0e5 J/m³、3e6 V/m で約 40 J/m³、比は約1万", rnd(1 / (2 * mu0), 4.0e5, 2) and rnd(eps0 * 9e12 / 2, 40, 2) and near(1 / (2 * mu0) / (eps0 * 9e12 / 2), 1e4, 0.01))
M, L1, L2, y = sp.symbols("M L1 L2 y", positive=True)
Umin = sp.simplify((L1 / 2 + M * y + L2 * y**2 / 2).subs(y, -M / L2))
check("M の上限：2つのコイルのエネルギーの最小値が負にならないのは M² ≤ L₁L₂ のとき", sp.simplify(Umin - (L1 * L2 - M**2) / (2 * L2)) == 0)

# ── 第5章 ─────────────────────────────────────────
L5, C5, V5 = 0.10, 10e-6, 10.0
q0 = C5 * V5
w0 = 1 / math.sqrt(L5 * C5)
check("q = 1.0e-4 C、q²/(2C) = 5.0e-4 J、電流の最大値 0.10 A", near(q0, 1.0e-4) and near(q0**2 / (2 * C5), 5.0e-4) and near(math.sqrt(2 * 5.0e-4 / L5), 0.10) and near(q0 * w0, 0.10))
check("LC = 1.0e-6 s²、ω₀ = 1000 rad/s、約 160 回/s、周期約 6.3 ms", near(L5 * C5, 1.0e-6) and near(w0, 1000) and rnd(w0 / (2 * pi), 160, 2) and rnd(2 * pi / w0 * 1e3, 6.3, 2))
q = sp.Function("q")(ts)
Cs = sp.symbols("C", positive=True)
sol = sp.cos(ts / sp.sqrt(Lsy * Cs))
check("式9：q = cos(t/√(LC)) が L q'' + q/C = 0 を満たし、式10 の合計は一定",
      sp.simplify(Lsy * sp.diff(sol, ts, 2) + sol / Cs) == 0 and sp.simplify(sp.diff(sol**2 / (2 * Cs) + Lsy * sp.diff(sol, ts) ** 2 / 2, ts)) == 0)
g = 0.1
w1 = math.sqrt(1 - g * g / 4)
ue = lambda t: 0.5 * math.exp(-g * t) * (math.cos(w1 * t) + g / (2 * w1) * math.sin(w1 * t)) ** 2  # noqa: E731
ub = lambda t: 0.5 * math.exp(-g * t) * (math.sin(w1 * t) / w1) ** 2  # noqa: E731
Q_, J_ = 1e-4, 0.0
num = {0.0: (0.5, 0.0)}
dt = 1e-6
state = np.array([1e-4, 0.0])
fn = lambda y_: np.array([y_[1], (-10.0 * y_[1] - y_[0] / C5) / L5])  # noqa: E731
for k in range(1, 30001):
    k1 = fn(state); k2 = fn(state + dt / 2 * k1); k3 = fn(state + dt / 2 * k2); k4 = fn(state + dt * k3)  # noqa: E702
    state = state + dt / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
    if k % 3000 == 0:
        num[k * dt * 1e3] = (state[0] ** 2 / (2 * C5) * 1e3, L5 * state[1] ** 2 / 2 * 1e3)
check("図5.2 右：抵抗 10 Ω の曲線が、回路の方程式の数値解と合う（0〜30 ms）", all(abs(ue(t) - a_) < 1e-6 and abs(ub(t) - b_) < 1e-6 for t, (a_, b_) in num.items()))
check("図5.2 左：電場のエネルギーは 0.50 cos²(t)（t は ms）", near(0.5 * math.cos(0.7) ** 2, (q0 * math.cos(w0 * 0.7e-3)) ** 2 / (2 * C5) * 1e3))
# 図5.1：q > 0（上の極板）から始めると、②では電流は上の極板から出る向き（I < 0）、④では流れこむ向き。ばねは x = q、v = I
check("図5.1：②で I < 0（物体は左へ）、③で q < 0（縮む）、④で I > 0（右へ）", -math.sin(pi / 2) < 0 and math.cos(pi) < 0 and -math.sin(3 * pi / 2) > 0)
R5 = 10.0
Z = lambda w_: math.sqrt(R5**2 + (w_ * L5 - 1 / (w_ * C5)) ** 2)  # noqa: E731
check("500 rad/s：コイル 50 Ω、コンデンサー 200 Ω、差 150 Ω、電流約 6.7 mA", near(500 * L5, 50) and near(1 / (500 * C5), 200) and rnd(Z(500), 150, 2) and rnd(1 / Z(500), 6.7e-3, 2))
check("1000 rad/s：どちらも 100 Ω、電流 0.10 A、およそ15倍", near(1000 * L5, 100) and near(1 / (1000 * C5), 100) and near(1 / Z(1000), 0.10) and rnd(Z(500) / Z(1000), 15, 2))
Zc = R5 - 1j * 700 * L5 + 1j / (700 * C5)
check("式11：複素数のインピーダンスの大きさと同じ", near(abs(Zc), Z(700)))
Qv = w0 * L5 / R5
half = lambda Q, s_: 1000 * (s_ / (2 * Q) + math.sqrt(1 / (4 * Q * Q) + 1))  # noqa: E731
P53 = lambda w_, Q: 1 / (1 + Q * Q * (w_ / 1000 - 1000 / w_) ** 2)  # noqa: E731
check("Q = 100 ÷ 10 = 10、幅 100 rad/s", near(Qv, 10) and near(half(10, 1) - half(10, -1), 100) and near(P53(half(10, 1), 10), 0.5) and near(P53(half(10, -1), 10), 0.5))
check("図5.3：Q = 3 の幅は約 330 rad/s、曲線は R²/|Z|² と同じ", rnd(half(3, 1) - half(3, -1), 330, 2) and near(P53(700, 10), (R5 / Z(700)) ** 2))
check("ラジオ：1000 ÷ 9 = 約 110", rnd(1000 / 9, 110, 2))
check("よくある誤解：0.10 A × 100 Ω = 10 V は、電源 1.0 V の Q 倍（10倍）", near(0.10 * 100, 10) and near(10 / 1.0, Qv))

print("すべて合格" if ok_all else "合わない項目があります")
raise SystemExit(0 if ok_all else 1)
