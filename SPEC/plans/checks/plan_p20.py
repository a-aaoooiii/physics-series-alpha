# 第20巻「電磁誘導」 問題集・読み物の目次案の検算
# p20.md のねらいと r20.md の数値を、1つずつ SymPy か数値で確かめる。1つでも合わなければ終了コード1。
import cmath
import math
import sys

import numpy as np
import sympy as sp

ng = 0


def ok(name, cond, note=""):
    global ng
    cond = bool(cond)
    if not cond:
        ng += 1
    print(("OK " if cond else "NG ") + name + (("　" + note) if note else ""))


def near(a, b, rel=0.01):
    return abs(a - b) <= rel * abs(b)


def zero(expr):
    return sp.simplify(expr) == 0


pi = math.pi
mu0 = 4e-7 * pi
g = 9.8


def rk4(f, y, t1, n):
    h = t1 / n
    y = np.array(y, dtype=float)
    out = [y.copy()]
    t = 0.0
    for _ in range(n):
        k1 = f(t, y)
        k2 = f(t + h / 2, y + h / 2 * k1)
        k3 = f(t + h / 2, y + h / 2 * k2)
        k4 = f(t + h, y + h * k3)
        y = y + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        t += h
        out.append(y.copy())
    return np.array(out)


# ───────── 基本1 V字のレール
B, v, t, al, r, x = sp.symbols("B v t alpha r x", positive=True)
bar = 2 * v * t * sp.tan(al)
emf = B * v * bar
Phi = B * (v * t) ** 2 * sp.tan(al)
ok("基本1(1) 起電力 2Bv²t tanα = |dΦ/dt|", zero(emf - sp.diff(Phi, t)) and zero(emf - 2 * B * v**2 * t * sp.tan(al)))
Rtot = r * (bar + 2 * v * t / sp.cos(al))
cur = B * v * sp.sin(al) / (r * (1 + sp.sin(al)))
ok("基本1(2) 電流 Bv sinα/(r(1+sinα)) は一定", abs((emf / Rtot - cur).subs({B: 1.3, v: 0.7, t: 2.1, al: 0.4, r: 0.9}).evalf()) < 1e-12)
ok("基本1(2) α=30° で Bv/(3r)", zero(cur.subs(al, sp.pi / 6) - B * v / (3 * r)))
ok("基本1(2) 0.20 A", near(0.30 * 1.0 / (3 * 0.50), 0.20))
F1 = cur * bar * B
ok("基本1(3) 力の仕事率 = 熱の仕事率", abs((F1 * v - cur**2 * Rtot).subs({B: 1.3, v: 0.7, t: 2.1, al: 0.4, r: 0.9}).evalf()) < 1e-12)
ok("基本1(3) t=1 s で起電力 0.35 V・力 0.069 N", near(0.3 * 2 * math.tan(pi / 6), 0.35, 0.015) and near(0.2 * 0.3 * 2 * math.tan(pi / 6), 0.069, 0.01))

# ───────── 基本2 磁石が輪をくぐる
ok("基本2 Φ最大 3.0e-5 Wb", near(0.5 * 0.020 * 0.30 / 100, 3.0e-5))
ok("基本2 2つめの山 0.40 V", near(2 * 100 * 3.0e-5 / 0.015, 0.40))
zz, vv, bb, mm = 0, 0, 0.02, 1.0


def flux_dip(z, b, m):
    return mu0 * m * b * b / (2 * (b * b + z * z) ** 1.5)


T = np.linspace(0.0, 0.45, 200001)
Z = 0.40 - 0.5 * g * T**2
P = flux_dip(Z, 0.02, 1.0)
E = -np.gradient(P, T)
i0 = int(np.argmax(P))
A1, A2 = np.trapezoid(E[:i0], T[:i0]), np.trapezoid(E[i0:], T[i0:])
ok("基本2 双極子の落下：2つの山の面積は等しく逆符号、あとの山が高い", abs(A1 + A2) < 0.02 * abs(A1) and abs(E[i0:]).max() > abs(E[:i0]).max())
ok("基本2 磁束 3e-5 Wb の大きさは、磁気モーメント 1 A·m²・半径 2 cm でもっともらしい", near(flux_dip(0, 0.02, 1.0), 3.1e-5, 0.02))

# ───────── 基本3 穴の中の電場
X, Y, d, Bd, c0, a0 = sp.symbols("X Y d Bd c0 a0", positive=True)
E1 = sp.Matrix([Y, -X]) * Bd / 2
E2 = -sp.Matrix([Y, -(X - d)]) * Bd / 2
Es = sp.simplify(E1 + E2)
ok("基本3(1) 和は (0, −(d/2)dB/dt)", Es == sp.Matrix([0, -d * Bd / 2]))
ok("基本3 0.20 T/s・3.0 cm で 3.0e-3 V/m", near(0.20 * 0.030 / 2, 3.0e-3))
th = sp.symbols("theta", real=True)
aa, dd, cc = 0.10, 0.03, 0.04
N = 20000
ang = np.linspace(0, 2 * pi, N, endpoint=False)
xs, ys = aa * np.cos(ang), aa * np.sin(ang)
sp2 = (xs - dd) ** 2 + ys**2
Ex = ys / 2 - (cc**2 / 2) * ys / sp2
Ey = -xs / 2 + (cc**2 / 2) * (xs - dd) / sp2
circ = np.sum((-Ex * np.sin(ang) + Ey * np.cos(ang)) * aa) * 2 * pi / N
ok("基本3(3) 大きい円の循環 −π(a²−c²)dB/dt", near(circ, -pi * (aa**2 - cc**2), 1e-6))

# 基本4：双極子どうしのかわりに、軸の上の2つの輪（小さい輪2）で向きを確かめる。輪1が近づくと上向きの磁束が増え、輪2の電流は負（時計回り）、力は輪2を遠ざける向き
z1 = sp.symbols("z1", positive=True)
Bz1 = 1 / (1 + z1**2) ** sp.Rational(3, 2)  # 輪1（半径1）の軸の上の磁場。輪2は z1 だけ下
dBdt_near = -sp.diff(Bz1, z1)  # z1 が減る（近づく）ときの変わる割合の符号
I2sign = sp.sign(-dBdt_near.subs(z1, 1))
Fz2 = I2sign * (-sp.diff(Bz1, z1)).subs(z1, 1)  # F = m dBz/dz（上向き正。上へいくほど磁場は強い）
ok("基本4 近づくとき：輪2の電流は時計回り（負）、力は下向き（反発）", I2sign == -1 and Fz2 < 0)
ok("基本4 遠ざけるとき：輪2の電流は反時計回り（正）、力は上向き（引き合う）", sp.sign(dBdt_near.subs(z1, 1)) == 1 and -Fz2 > 0)

# ───────── 基本5 直列の2つのコイル
ok("基本5 2.0+8.0±2×3.0 = 16、4.0 mH", 2 + 8 + 6 == 16 and 2 + 8 - 6 == 4 and (16 - 4) / 4 == 3 and 3**2 <= 2 * 8)
L1s, L2s = sp.symbols("L1 L2", positive=True)
ok("基本5 L₊ + L₋ = 2(L₁+L₂)、M の上限で L₋ = (√L₁−√L₂)²", zero((L1s + L2s - 2 * sp.sqrt(L1s * L2s)) - (sp.sqrt(L1s) - sp.sqrt(L2s)) ** 2))

# ───────── 基本6 同じ長さの導線
W, l, a, mu, I = sp.symbols("W l a mu I", positive=True)
Nn = W / (2 * sp.pi * a)
Lc = mu * Nn**2 * sp.pi * a**2 / l
ok("基本6(1) L = μ₀W²/(4πℓ)（半径によらない）", zero(Lc - mu * W**2 / (4 * sp.pi * l)))
ok("基本6(1) 2.0e-4 H", near(mu0 * 20**2 / (4 * pi * 0.20), 2.0e-4, 1e-6))
for rad, Bv in ((0.010, 2.0e-3), (0.020, 1.0e-3)):
    n = 20 / (2 * pi * rad) / 0.20
    Bn = mu0 * n * 1.0
    U = Bn**2 / (2 * mu0) * pi * rad**2 * 0.20
    ok(f"基本6(2) 半径 {rad*100:.0f} cm：B = {Bv} T、U = 1.0e-4 J", near(Bn, Bv, 1e-6) and near(U, 1.0e-4, 1e-6))
ok("基本6 巻き数 約 320 と約 160", near(20 / (2 * pi * 0.01), 320, 0.01) and near(20 / (2 * pi * 0.02), 160, 0.01))

# ───────── 基本7 スイッチを切る
E0, rr, LL, Rp = 6.0, 2.0, 0.10, 98.0
I0 = E0 / rr
ok("基本7(1) コイル 3.0 A、抵抗 0.061 A", near(I0, 3.0) and near(E0 / Rp, 0.061, 0.01))
ok("基本7(2) 時定数 1.0 ms、294 V（49 倍）", near(LL / (rr + Rp), 1.0e-3) and near(I0 * Rp, 294) and near(I0 * Rp / E0, Rp / rr))
ok("基本7(3) エネルギー 0.45 J、抵抗の分 0.44 J", near(0.5 * LL * I0**2, 0.45) and near(0.45 * Rp / (rr + Rp), 0.441))
tt = np.linspace(0, 0.03, 300001)
ok("基本7(3) 熱の積分", near(np.trapezoid(Rp * (I0 * np.exp(-tt / 1e-3)) ** 2, tt), 0.441, 1e-4))

# ───────── 基本8 ためた電流をコンデンサーへ
L8, C8, I8 = 40e-3, 1.0e-6, 2.0
w8 = 1 / math.sqrt(L8 * C8)
ok("基本8 ω₀ = 5.0e3 rad/s、最大 400 V、0.31 ms 後、0.080 J", near(w8, 5.0e3) and near(I8 * math.sqrt(L8 / C8), 400) and near(pi / 2 / w8, 3.1e-4, 0.02) and near(0.5 * L8 * I8**2, 0.080) and near(0.5 * C8 * 400**2, 0.080))
sol = rk4(lambda t_, y: np.array([y[1], -y[0] / (L8 * C8)]), [0.0, I8], pi / 2 / w8, 2000)
ok("基本8 数値積分：1/4周期で電荷 4.0e-4 C、電流 0", near(sol[-1, 0], 4.0e-4, 1e-5) and abs(sol[-1, 1]) < 1e-6)

# ───────── 基本9 インピーダンスの矢印


def Zs(w, R, L, C):
    return R - 1j * w * L + 1j / (w * C)


R9, L9, C9 = 45.0, 40e-3, 25e-6
ok("基本9 ω₀ = 1000", near(1 / math.sqrt(L9 * C9), 1000, 1e-9))
ok("基本9 Z(500) = 45+60i、Z(2000) = 45−60i、大きさ 75", abs(Zs(500, R9, L9, C9) - (45 + 60j)) < 1e-9 and abs(Zs(2000, R9, L9, C9) - (45 - 60j)) < 1e-9 and near(abs(45 + 60j), 75, 1e-12))
ok("基本9 電流 0.20 A と 0.33 A、偏角 ±53°", near(15 / 75, 0.20) and near(15 / 45, 0.333, 0.01) and near(math.degrees(math.atan2(60, 45)), 53, 0.01))
ok("基本9 仕事率の平均 0.90 W と 2.5 W", near(0.5 * 0.2**2 * 45, 0.90) and near(0.5 * (1 / 3) ** 2 * 45, 2.5))
w, w0, Lq, Cq = sp.symbols("w w0 L C", positive=True)
fx = lambda ww: ww * Lq - 1 / (ww * Cq)
ok("基本9 ω と ω₀²/ω で虚部の符号だけ変わる", zero((fx(w) + fx(1 / (Lq * Cq * w)))))

# ───────── 標準1 電池で走る棒
E1v, B1, l1, R1, m1 = 1.5, 0.50, 0.20, 0.50, 0.020
vinf = E1v / (B1 * l1)
tau1 = m1 * R1 / (B1 * l1) ** 2
ok("標準1(1) 15 m/s、1.0 s", near(vinf, 15) and near(tau1, 1.0))
s1 = rk4(lambda t_, y: np.array([B1 * l1 * (E1v - B1 * l1 * y[0]) / R1 / m1, E1v * (E1v - B1 * l1 * y[0]) / R1, (E1v - B1 * l1 * y[0]) ** 2 / R1]), [0, 0, 0], 20.0, 20000)
ok("標準1(2) 電池の仕事 mv∞² = 4.5 J、半分が熱（数値積分）", near(s1[-1, 1], 4.5, 1e-4) and near(s1[-1, 2], 2.25, 1e-4) and near(0.5 * m1 * vinf**2, 2.25))
f1 = 0.15
vf = vinf - f1 * R1 / (B1 * l1) ** 2
If = f1 / (B1 * l1)
ok("標準1(3) 荷 0.15 N で 7.5 m/s、1.5 A、出力 1.125 W = ℰ₀²/(4R)、割合 1/2", near(vf, 7.5) and near(If, 1.5) and near(f1 * vf, 1.125) and near(E1v**2 / (4 * R1), 1.125) and near(f1 * vf / (E1v * If), vf / vinf))

# ───────── 標準2 棒につなぐ部品
m2, Bl, C2, L2v = 0.010, 0.10, 1.0, 1.0e-4
ok("標準2(1) 質量が C B²ℓ² = 0.010 kg だけ増えたのと同じ", near(C2 * Bl**2, 0.010))
F, mS, CS, bl, xS = sp.symbols("F m C bl x", positive=True)
aS = F / (mS + CS * bl**2)
v2 = 2 * aS * xS
ok("標準2(1) Fx = mv²/2 + C(Bℓv)²/2", zero(F * xS - (mS * v2 / 2 + CS * bl**2 * v2 / 2)))
w2 = Bl / math.sqrt(m2 * L2v)
ok("標準2(2) 100 rad/s、1.0 cm、10 A", near(w2, 100) and near(1.0 / w2, 0.010) and near(1.0 * math.sqrt(m2 / L2v), 10))
s2 = rk4(lambda t_, y: np.array([y[1], -Bl * y[2] / m2, Bl * y[1] / L2v]), [0, 1.0, 0], pi / 2 / 100, 4000)
ok("標準2(2) 数値積分：1/4周期で x = 1.0 cm、v = 0、I = 10 A、LI = Bℓx", near(s2[-1, 0], 0.010, 1e-5) and abs(s2[-1, 1]) < 1e-6 and near(s2[-1, 2], 10, 1e-5) and near(L2v * s2[-1, 2], Bl * s2[-1, 0], 1e-6))
ok("標準2 ばね定数 B²ℓ²/L = 100 N/m、ωL = 0.010 Ω", near(Bl**2 / L2v, 100) and near(w2 * L2v, 0.010))

# ───────── 標準3 裏返したコイル
Nt, S3, R3 = 200, 1.0e-2, 20.0
ok("標準3(2) 8.0 μC → 4.0e-5 T、6.0 μC → 3.0e-5 T、合わせて 5.0e-5 T、53°", near(8.0e-6 * R3 / (2 * Nt * S3), 4.0e-5) and near(6.0e-6 * R3 / (2 * Nt * S3), 3.0e-5) and near(math.hypot(4, 3), 5) and near(math.degrees(math.atan2(4, 3)), 53, 0.01))
L3 = 0.5
Tm = 0.20
s3 = rk4(lambda t_, y: np.array([((Nt * S3 * 4e-5 * (pi / Tm) * math.sin(pi * t_ / Tm) if t_ < Tm else 0.0) - R3 * y[0]) / L3, y[0]]), [0, 0], 1.0, 50000)
ok("標準3(1) 自己インダクタンス 0.5 H を入れても電荷は 8.0 μC（数値積分）", near(s3[-1, 1], 8.0e-6, 1e-3))
ok("標準3(3) 起電力の最大 1.3e-3 V", near(Nt * S3 * 4e-5 * pi / 0.20, 1.3e-3, 0.04))

# ───────── 標準4 遠ざかる輪と増える電流
xt = sp.Function("x")(t)
It = sp.Function("I")(t)
b4, a4 = sp.symbols("b4 a4", positive=True)
k4 = mu / (2 * sp.pi)
Phi4 = -k4 * It * a4 * sp.log((xt + b4) / xt)
emf4 = -sp.diff(Phi4, t)
vx = sp.diff(xt, t)
mot = -k4 * It * a4 * vx * b4 / (xt * (xt + b4))
ind = k4 * a4 * sp.log((xt + b4) / xt) * sp.diff(It, t)
ok("標準4(1) 起電力 = 動く分 + 電流の変わる分", zero(sp.expand_log(emf4 - mot - ind, force=True)))
# 直接の線積分：反時計回り。近い辺（x）は −y 向き、遠い辺（x+b）は +y 向き。v×B = vB e_y（B は −z 向き）、E_y = −∂A_y/∂t、A_y = −(μ0 I/2π) ln x
vB = lambda X_: vx * k4 * It / X_
Ey_ = lambda X_: k4 * sp.diff(It, t) * sp.log(X_)
ok("標準4(1) 線積分で直接求めても同じ", zero(sp.expand_log(a4 * (vB(xt + b4) - vB(xt)) - mot, force=True)) and zero(sp.expand_log(a4 * (Ey_(xt + b4) - Ey_(xt)) - ind, force=True)))
ok("標準4(2) x₀ = b から 3b へ：I は 2.4 倍（ln2/ln(4/3)）、小さい輪の式では 3 倍", near(math.log(2) / math.log(4 / 3), 2.4, 0.01))
bs = sp.symbols("bs", positive=True)
ok("標準4(2) b が小さいと ln((x+b)/x) → b/x、I ∝ x", sp.limit(sp.log(1 + bs / x) * x / bs, bs, 0) == 1)

# ───────── 標準5 帯電した輪
n5, I5, a5, q5, b5, mr = 2.0e3, 5.0, 0.020, 1.0e-7, 0.050, 1.0e-3
Phi5 = mu0 * n5 * I5 * pi * a5**2
Lz = q5 * Phi5 / (2 * pi)
ok("標準5(2) 角運動量 qΦ/(2π) = μ₀nI₀qa²/2 = 2.5e-13", near(Lz, mu0 * n5 * I5 * q5 * a5**2 / 2, 1e-12) and near(Lz, 2.5e-13, 0.01))
w5 = Lz / (mr * b5**2)
ok("標準5(3) 1.0e-7 rad/s、1周に約 2 年", near(w5, 1.0e-7, 0.01) and near(2 * pi / w5 / 3.156e7, 2.0, 0.02))
ve = 1.602e-19 * Phi5 / (2 * pi * b5 * 9.109e-31)
ok("標準5(4) 電子なら 8.8e6 m/s（光の速さの約 3%）", near(ve, 8.8e6, 0.01) and near(ve / 3.0e8, 0.03, 0.03))
ok("標準5 磁束 1.6e-5 Wb", near(Phi5, 1.6e-5, 0.02))

# ───────── 標準6 変わる磁束の輪
z = sp.symbols("z", real=True)
Pd, ar = sp.symbols("Pd a", positive=True)
Ez = -Pd / 2 * ar**2 / (ar**2 + z**2) ** sp.Rational(3, 2)
ok("標準6(2) 軸全体の線積分 = −dΦ/dt", zero(sp.integrate(Ez, (z, -sp.oo, sp.oo)) + Pd))
M6 = mu0 * 1000 * 1.0e-4 / (2 * pi * 0.050)
ok("標準6(3) M = μ₀NS/(2πa) = 4.0e-7 H", near(M6, 4.0e-7, 1e-9))
ok("標準6(1) dI/dt = 1.0e4 A/s：dΦ/dt = 4.0e-3 V、中心の電場 4.0e-2 V/m", near(M6 * 1e4, 4.0e-3) and near(M6 * 1e4 / (2 * 0.050), 4.0e-2))
ok("標準6(3) 10 A・50 Hz で 1.3 mV", near(M6 * 2 * pi * 50 * 10, 1.3e-3, 0.04))

# ───────── 標準7 金属の筒
sg, bt, ht = 6.0e7, 0.050, 1.0e-3
tau7 = mu0 * sg * bt * ht / 2
ok("標準7 時定数 1.9e-3 s", near(tau7, 1.9e-3, 0.01))
el = 1.0
Ls, Rs = mu0 * pi * bt**2 / el, 2 * pi * bt / (sg * ht * el)
ok("標準7(4) L/R = μ₀σbh/2", near(Ls / Rs, tau7, 1e-12))
B0 = 0.10
tt = np.linspace(0, 30 * tau7, 400001)
Bin = B0 * (1 - np.exp(-tt / tau7))
K7 = (Bin - B0) / mu0
Q7 = np.trapezoid(K7**2 / (sg * ht) * 2 * pi * bt, tt)
ok("標準7(3) 1 m あたりの熱 πb²B₀²/(2μ₀) = 31 J（数値積分）", near(Q7, pi * bt**2 * B0**2 / (2 * mu0), 1e-4) and near(Q7, 31, 0.01))
ok("標準7 厚さの中で電流がならされる時間 μ₀σh² = 7.5e-5 s は時定数より十分短い", near(mu0 * sg * ht**2, 7.5e-5, 0.01) and mu0 * sg * ht**2 < 0.05 * tau7)

ok("標準7 μ₀σh² は時定数の 2h/b = 1/25", near(mu0 * sg * ht**2 / tau7, 1 / 25, 1e-9))

# ───────── 標準8 ブレーキの見積もり
s8, rho8, bd, h8, a8, B8, r8 = 3.5e7, 2.7e3, 0.10, 1.0e-3, 0.020, 0.30, 0.080
kf = s8 * h8 * a8**2 * B8**2 / 2
J8 = 0.5 * rho8 * pi * bd**2 * h8 * bd**2
ok("標準8(1) F/v = σha²B²/2 = 0.63 kg/s", near(kf, 0.63))
ok("標準8(2) 時間の目安 πρb⁴/(σa²B²r₀²) = 0.11 s（厚さによらない）", near(J8 / (kf * r8**2), pi * rho8 * bd**4 / (s8 * a8**2 * B8**2 * r8**2), 1e-12) and near(J8 / (kf * r8**2), 0.105, 0.005))
ok("標準8(2) 毎秒 5 回転から約 0.5 回転で止まる", near(5 * J8 / (kf * r8**2), 0.5, 0.06))
ok("標準8(3) μ₀σhv = 0.11（1より小さい）、v = 2.5 m/s", near(2 * pi * 5 * r8, 2.5, 0.01) and near(mu0 * s8 * h8 * 2 * pi * 5 * r8, 0.11, 0.01))

# 円板のかわりに、起電力 Bva の電池・内部の抵抗 1/(σh)・外の抵抗 1/(σh) の回路として、力を直接計算
v88 = 2.5
ok("標準8(1) 回路の見立てから直接計算しても同じ", near((B8 * v88 * a8 / (2 / (s8 * h8))) * a8 * B8, kf * v88, 1e-12))

# ───────── 標準9 コイルは縮み、ふくらもうとする
Ph, Nc = sp.symbols("Ph Nc", positive=True)
L9s = mu * Nc**2 * sp.pi * a**2 / l
U9 = Ph**2 / (2 * L9s)
B9 = Ph / (Nc * sp.pi * a**2)
Fl = -sp.diff(U9, l)
pr = -sp.diff(U9, a) / (2 * sp.pi * a * l)
ok("標準9(1) 長さの向き −(B²/2μ₀)πa²、側面は外向き B²/2μ₀", zero(Fl + B9**2 / (2 * mu) * sp.pi * a**2) and zero(pr - B9**2 / (2 * mu)))
UI = L9s * I**2 / 2
ok("標準9(2) 電流を一定にすると F = +∂U/∂ℓ で同じ", zero((sp.diff(UI, l) - Fl.subs(Ph, L9s * I))) and zero((sp.diff(UI, a) + sp.diff(U9, a).subs(Ph, L9s * I))))
K9 = sp.symbols("K9", positive=True)
ok("標準9(3) 面電流が受ける力 K×(中と外の平均の磁場) = B²/2μ₀", zero(K9 * (mu * K9) / 2 - (mu * K9) ** 2 / (2 * mu)))
ok("標準9(3) 10 T で 4.0e7 Pa（約 400 気圧）", near(100 / (2 * mu0), 4.0e7, 0.01) and near(100 / (2 * mu0) / 1.013e5, 400, 0.02))

# ───────── 標準10 並列の共鳴
La, Ca, ra = 2.0e-3, 0.20e-6, 5.0
wa = math.sqrt(1 / (La * Ca) - (ra / La) ** 2)
Zp = 1 / (1 / (ra - 1j * wa * La) + (-1j * wa * Ca))
ok("標準10(2) 位相がそろう角振動数で Z = L/(rC) = 2000 Ω（実数）", abs(Zp.imag) < 1e-6 and near(Zp.real, 2000, 1e-9))
ok("標準10 ω₀ = 5.0e4、√(L/C) = 100 Ω、Q = 20、ずれは約 0.1%", near(1 / math.sqrt(La * Ca), 5.0e4) and near(math.sqrt(La / Ca), 100) and near(5e4 * La / ra, 20) and near(1 - wa / 5e4, 0.00125, 0.01))
IL = 1 / (ra - 1j * wa * La)
IC = -1j * wa * Ca
ok("標準10(3) 電源 0.50 mA、コイルの枝 10 mA、コンデンサーの枝 9.99 mA（逆向きに近い）", near(abs(IL + IC), 0.50e-3, 1e-6) and near(abs(IL), 10e-3, 1e-6) and near(abs(IC), 9.99e-3, 1e-3) and near(abs(IL) ** 2, abs(IC) ** 2 + abs(IL + IC) ** 2, 1e-6))
ok("標準10(4) 直列 5.0 Ω × 並列 2000 Ω = L/C", near(ra * La / (ra * Ca), La / Ca, 1e-12))

# ───────── 発展1 自分で磁場を育てる発電機
Md, Rd, Ld = 1.0e-4, 1.0e-3, 2.0e-2
wc = 2 * pi * Rd / Md
ok("発展1(1) 境目 2πR/M = 63 rad/s（毎秒 10 回転）、L/R = 20 s", near(wc, 63, 0.01) and near(wc / (2 * pi), 10) and near(Ld / Rd, 20))
ok("発展1(2) 1 mA → 100 A に約 230 s（ω = 2ω_c）", near(20 * math.log(1e5), 230, 0.005))
Td, Jd = 1.0, 10.0
Is = math.sqrt(2 * pi * Td / Md)
ok("発展1(3) 定常の電流 √(2πT/M) = 250 A、Tω_c = RI₀² = 63 W", near(Is, 250, 0.01) and near(Td * wc, Rd * Is**2, 1e-12) and near(Td * wc, 63, 0.01))
wosc = math.sqrt(Md * Td / (pi * Ld * Jd))
ok("発展1(3) ゆれの角振動数 √(MT/(πLJ)) = 0.0126 rad/s、周期 約 500 s", near(wosc, 0.0126, 0.01) and near(2 * pi / wosc, 500, 0.01))
fd = lambda t_, y: np.array([(Md * y[1] / (2 * pi) - Rd) * y[0] / Ld, (Td - Md * y[0] ** 2 / (2 * pi)) / Jd])
s = rk4(fd, [Is * 1.01, wc], 2 * pi / wosc, 20000)
ok("発展1(3) もとの方程式の数値積分で、1周期後にほぼもとの値", near(s[-1, 0], Is * 1.01, 1e-3) and near(s[-1, 1], wc, 1e-3) and s[10000, 0] < Is)
yy = sp.Function("y")(t)
Ms, Ts, Ls_, Js, Rs_ = sp.symbols("Ms Ts Ls_ Js Rs_", positive=True)
Iy = sp.sqrt(2 * sp.pi * Ts / Ms) * sp.exp(yy)
omy = 2 * sp.pi * Rs_ / Ms + 2 * sp.pi * Ls_ / Ms * sp.diff(yy, t)  # 回路の式から
eq = Js * sp.diff(omy, t) - (Ts - Ms * Iy**2 / (2 * sp.pi))
ok("発展1 y = ln(I/I₀) で y″ = (MT/(2πLJ))(1−e^{2y})", zero(eq.subs(sp.diff(yy, t, 2), Ms * Ts / (2 * sp.pi * Ls_ * Js) * (1 - sp.exp(2 * yy)))))
sb = rk4(fd, [Is * 3.0, wc], 3000.0, 60000)
Hb = 0.5 * ((Md * sb[:, 1] / (2 * pi) - Rd) / Ld) ** 2 + wosc**2 / 2 * ((sb[:, 0] / Is) ** 2 / 2 - np.log(sb[:, 0] / Is))
ok("発展1 大きなずれ（電流 3 倍）でもゆれは弱まらない（保存する量が一定）", np.ptp(Hb) < 1e-5 * Hb[0] and sb[len(sb) // 2 :, 0].max() > 2.9 * Is)
ok("発展1 M² < L×（円板の縁の輪の自己インダクタンス 約1e-6 H）", Md**2 < Ld * 1e-6)

# ───────── 発展2 銅の管を落ちる磁石
u = sp.symbols("u", real=True)
Iz = sp.integrate(sp.sin(u) ** 2 * sp.cos(u) ** 6, (u, -sp.pi / 2, sp.pi / 2))
ok("発展2(2) ∫sin²θcos⁶θdθ = 5π/128", zero(Iz - 5 * sp.pi / 128))
b2, h2, s22, mmag, m_g = 1.0e-2, 1.0e-3, 6.0e7, 1.0, 8.0e-3
zz = np.linspace(-0.5, 0.5, 400001)
v0 = 1.0
em = 1.5 * mu0 * mmag * b2**2 * zz * v0 / (b2**2 + zz**2) ** 2.5
dPnum = np.gradient(flux_dip(zz, b2, mmag), zz) * v0
ok("発展2(1) 起電力 (3/2)μ₀mb²zv/(b²+z²)^{5/2}", np.max(np.abs(np.abs(em) - np.abs(dPnum))) < 1e-4 * np.max(np.abs(em)))
Pw = np.trapezoid(em**2 * s22 * h2 / (2 * pi * b2), zz)
kd = 45 * mu0**2 * mmag**2 * s22 * h2 / (1024 * b2**4)
ok("発展2(2) F = kv、k = 45μ₀²m²σh/(1024b⁴) = 0.42 kg/s（数値積分）", near(Pw, kd, 1e-5) and near(kd, 0.42, 0.01))
# 力のつり合いから直接：磁石が受ける力 = Σ I dΦ/dz
dPhi = np.gradient(flux_dip(zz, b2, mmag), zz)
Fdir = np.trapezoid((dPhi * v0) * s22 * h2 / (2 * pi * b2) * dPhi, zz)
ok("発展2(2) 輪ごとの力の和でも同じ", near(Fdir, kd, 1e-4))
vt = m_g * g / kd
ok("発展2(3) 終端速度 0.19 m/s、1.0 m に約 5.3 s（自由落下は 0.45 s）、目安の時間 0.019 s", near(vt, 0.19, 0.01) and near(1 / vt, 5.3, 0.01) and near(math.sqrt(2 / g), 0.45, 0.01) and near(m_g / kd, 0.019, 0.02))
ok("発展2(3) μ₀σhv = 0.014（1よりずっと小さい）", near(mu0 * s22 * h2 * vt, 0.014, 0.02))

vscale = lambda q: 1024 * (m_g * q**3) * g * (b2 * q) ** 4 / (45 * mu0**2 * (mmag * q**3) ** 2 * s22 * h2 * q)
ok("発展2(3) 磁石も管も2倍の大きさにしても終端速度は同じ", near(vscale(2.0), vscale(1.0), 1e-12) and near(vscale(1.0), vt, 1e-12))

# ───────── 発展3 交流の電磁石に浮く輪
Rr, wL, Ph0, hh, mg = 4.0e-5, 2.0e-5, 2.0e-4, 0.050, 0.064 * g
w3 = 2 * pi * 50
Lr = wL / w3


def Fav(z_, R_):
    p = Ph0 * math.exp(-z_ / hh)
    dp = -p / hh
    return -0.5 * p * dp * w3**2 * Lr / (R_**2 + (w3 * Lr) ** 2)


# 時間で直接平均
p0, dp0 = Ph0, -Ph0 / hh
tt = np.linspace(0, 1 / 50, 20001)
It3 = np.real(1j * w3 * p0 / (Rr - 1j * wL) * np.exp(-1j * w3 * tt))
# 電流が回路の式を満たすことも確かめる
res = Rr * It3 + Lr * np.gradient(It3, tt) - w3 * p0 * np.sin(w3 * tt)
ok("発展3(1) 電流の複素振幅 iωΦ₀/(R−iωL)", np.max(np.abs(res[5:-5])) < 1e-3 * w3 * p0)
Fnum = np.trapezoid(It3 * dp0 * np.cos(w3 * tt), tt) * 50
ok("発展3(1) 平均の力 −Φ₀Φ₀′ω²L/(2(R²+ω²L²))（時間平均の数値）", near(Fnum, Fav(0, Rr), 1e-4))
I3n = w3 * p0 * np.sin(w3 * tt) / Rr
ok("発展3(2) L = 0 なら平均の力は 0", abs(np.trapezoid(I3n * dp0 * np.cos(w3 * tt), tt) * 50) < 1e-9)
ok("発展3(3) z = 0 で 1.3 N、重さ 0.63 N（約2倍）", near(Fav(0, Rr), 1.26, 0.01) and near(mg, 0.63, 0.01) and near(Fav(0, Rr) / mg, 2.0, 0.01))
ok("発展3(3) 浮く高さ (h/2)ln2 = 1.7 cm、冷やして R を 1/4 にすると (h/2)ln8 = 5.2 cm", near(hh / 2 * math.log(2), 0.017, 0.02) and near(Fav(hh / 2 * math.log(2), Rr), mg, 0.01) and near(hh / 2 * math.log(8), 0.052, 0.01) and near(Fav(hh / 2 * math.log(8), Rr / 4), mg, 0.01))
Pz = sp.Function("P")(z)
Lx = sp.symbols("Lx", positive=True)
ok("発展3(2) ωL ≫ R の極限は −d/dz(Φ₀²/(4L))、磁場のエネルギーの平均 Φ₀²/(4L) と一致", zero(-Pz * sp.diff(Pz, z) / (2 * Lx) + sp.diff(Pz**2 / (4 * Lx), z)) and zero(Lx / 4 * (Pz / Lx) ** 2 - Pz**2 / (4 * Lx)))

# ───────── 発展4 置くだけの充電
xx, U2 = sp.symbols("xx U2", positive=True)
eta = U2 * xx / ((1 + xx) * (1 + xx + U2))
xo = sp.sqrt(1 + U2)
ok("発展4(2) 最大は x = √(1+U²)、割合 (√(1+U²)−1)/(√(1+U²)+1)", zero(sp.diff(eta, xx).subs(xx, xo)) and zero(sp.simplify(eta.subs(xx, xo) - (xo - 1) / (xo + 1))))


ok("発展4(2) 割合の逆数 = (1+1/x)(1+(1+x)/U²)", zero(1 / eta - (1 + 1 / xx) * (1 + (1 + xx) / U2)))


def etanum(k, Q1, Q2, X_, tuned=True):
    # r1 = r2 = 1、ω = 1 とおき、回路の式を直接解く
    w_ = 1.0
    l_1, l_2 = Q1, Q2
    M_ = k * math.sqrt(l_1 * l_2)
    A = np.array([[1.0 + 0j, -1j * w_ * M_], [-1j * w_ * M_, 1.0 + X_ + (0 if tuned else -1j * w_ * l_2)]])
    i1, i2 = np.linalg.solve(A, np.array([1.0, 0.0]))
    return (0.5 * abs(i2) ** 2 * X_) / (0.5 * (1.0 * np.conj(i1)).real)


ok("発展4(3) k = 0.10、Q₁ = 100、Q₂ = 80：U² = 80、R = 9r₂ で 0.80（回路の式を直接解く）", near(0.10**2 * 100 * 80, 80) and near(etanum(0.10, 100, 80, 9.0), 0.80, 1e-9))
best = max(etanum(0.010, 100, 80, q) for q in np.linspace(0.5, 4, 3501))
ok("発展4(3) k = 0.010 では最大 0.15", near(best, 0.146, 0.005) and near((math.sqrt(1.8) - 1) / (math.sqrt(1.8) + 1), 0.146, 0.005))
bestn = max(etanum(0.10, 100, 80, q, False) for q in np.linspace(5, 300, 2951))
ok("発展4(3) 受ける側のコンデンサーがないと最大 0.33", near(bestn, 0.33, 0.01))

# ───────── 発展5 コイルとコンデンサーのはしご
L5, Cc = 10e-3, 1.0e-6


def Zinf(w_):
    disc = L5 / Cc - (w_ * L5 / 2) ** 2
    if disc >= 0:
        return -1j * w_ * L5 / 2 + math.sqrt(disc)
    return -1j * (w_ * L5 / 2 + math.sqrt(-disc))


ok("発展5 √(L/C) = 100 Ω、2/√(LC) = 2.0e4 rad/s、1段 1.0e-4 s", near(math.sqrt(L5 / Cc), 100) and near(2 / math.sqrt(L5 * Cc), 2.0e4) and near(math.sqrt(L5 * Cc), 1.0e-4))
Za = Zinf(1.2e4)
ok("発展5(1) ω = 1.2e4 で Z = 80 − 60i、1段足しても同じ", abs(Za - (80 - 60j)) < 1e-9 and abs(-1j * 1.2e4 * L5 + 1 / (1 / Za - 1j * 1.2e4 * Cc) - Za) < 1e-9)
ra5 = (Za + 1j * 1.2e4 * L5) / Za
ok("発展5(2) となりの電流との比は大きさ1、sin(θ/2) = ω√(LC)/2 = 0.60、θ = 74°", near(abs(ra5), 1, 1e-12) and near(math.sin(cmath.phase(ra5) / 2), 0.60, 1e-9) and near(math.degrees(cmath.phase(ra5)), 74, 0.01))
ok("発展5(2) 起電力の振幅 10 V で電流 0.10 A、仕事率の平均 0.40 W", near(10 / abs(Za), 0.10) and near(0.5 * (10 / abs(Za)) ** 2 * Za.real, 0.40))
Zb = Zinf(2.5e4)
rb = (Zb + 1j * 2.5e4 * L5) / Zb
ok("発展5(2) ω = 2.5e4 で Z = −200i、1段ごとに −1/4 倍", abs(Zb + 200j) < 1e-9 and abs(rb + 0.25) < 1e-12)


def Zend(w_, R_, n_=100):
    q = complex(R_)
    for _ in range(n_):
        q = -1j * w_ * L5 + 1 / (1 / q - 1j * w_ * Cc)
    return q


vals = [abs(Zend(q, 100.0)) for q in np.linspace(50, 1000, 400)]
vals2 = [abs(Zend(q, 1000.0)) for q in np.linspace(50, 1000, 400)]
ok("発展5(3) 100段の端を 100 Ω で閉じると、ω ≤ 1.0e3 で入口の |Z| は 100 Ω から 6% 以内", max(vals) < 106 and min(vals) > 94, f"{min(vals):.0f}〜{max(vals):.0f} Ω")
ok("発展5(3) 端を 1000 Ω で閉じると、|Z| は振動数で 10倍近く上下する", max(vals2) > 900 and min(vals2) < 15, f"{min(vals2):.0f}〜{max(vals2):.0f} Ω")
Rz = sp.sqrt(Lq / Cq)
ok("発展5(3) 1段足しても √(L/C) は1次まで変わらない", zero(sp.series(-sp.I * w * Lq + Rz / (1 - sp.I * w * Cq * Rz), w, 0, 2).removeO() - Rz))
ok("発展5(3) ω = 1.0e3 で θ ≈ 0.10 rad、100段を 1.0e-2 s で伝わる", near(2 * math.asin(0.05), 0.10, 0.001) and near(100 * 1.0e-4, 1.0e-2))
i5 = sp.symbols("i5", positive=True)
ok("発展5(3) 低い振動数で、1段のエネルギー L|I|²/2 ×（1/√(LC)）= √(L/C)|I|²/2", zero(Lq * i5**2 / 2 / sp.sqrt(Lq * Cq) - sp.sqrt(Lq / Cq) * i5**2 / 2))
# 100段のはしごを時間で追う（端は 100 Ω）：入れた起電力の立ち上がりが約 1.0e-2 s で端に届く
nseg = 100
cur_, chg = np.zeros(nseg), np.zeros(nseg)
dt = 2.0e-6
arr = None
for st in range(8000):
    V = chg / Cc
    left = np.concatenate(([1.0 * min(1.0, st * dt / 1e-3)], V[:-1]))
    cur_ += dt * (left - V) / L5
    out = np.concatenate((cur_[1:], [chg[-1] / Cc / 100.0]))
    chg += dt * (cur_ - out)
    if arr is None and chg[-1] / Cc > 0.5:
        arr = st * dt
ok("発展5(3) 時間で追う計算：立ち上がり（1 ms で 1 V）の半分が 1.0e-2 s 遅れて届く", near(arr - 0.5e-3, 1.0e-2, 0.03), f"{arr:.4f} s")

# ───────── 総合1 スピーカー
Bs, ms, ks, bm, Rs1, Ls1 = 5.0, 0.010, 1.6e3, 1.0, 5.0, 0.40e-3
wm = math.sqrt(ks / ms)
ok("総合1 ω_m = 400 rad/s（64 Hz）", near(wm, 400) and near(wm / (2 * pi), 64, 0.01))
ok("総合1(3) Q 4.0 → 0.67、減る時間 20 ms → 3.3 ms", near(ms * wm / bm, 4.0) and near(ms * wm / (bm + Bs**2 / Rs1), 0.667, 0.001) and near(2 * ms / bm, 0.020) and near(2 * ms / 6, 3.3e-3, 0.02))
ok("総合1(4) 時定数 0.080 ms、10 V で 2.0 A、磁場 8.0e-4 J、ずれ 6.3 mm、ばね 3.1e-2 J", near(Ls1 / Rs1, 8.0e-5) and near(0.5 * Ls1 * 4, 8.0e-4) and near(Bs * 2 / ks, 6.25e-3) and near(0.5 * ks * (Bs * 2 / ks) ** 2, 3.125e-2))


def Zsp(w_):
    return Rs1 - 1j * w_ * Ls1 + Bs**2 / (bm - 1j * w_ * ms + 1j * ks / w_)


# 2つの方程式を連立して直接解いた値と比べる
w_ = 700.0
A = np.array([[Rs1 - 1j * w_ * Ls1, Bs], [-Bs, bm - 1j * w_ * ms + 1j * ks / w_]])
sol = np.linalg.solve(A, np.array([1.0, 0.0]))
ok("総合1(5) Z = R − iωL + B²ℓ²/(b − iωm + ik/ω)", abs(1 / sol[0] - Zsp(w_)) < 1e-9)
ok("総合1(6) ω_m で |Z| = 30 Ω、力学の側に 25/30 = 83%", near(abs(Zsp(400)), 30, 0.001) and near(25 / 30, 0.83, 0.005))
Cm, Lm, Rm = ms / Bs**2, Bs**2 / ks, Bs**2 / bm
ok("総合1(7) 並列の C = 4.0e-4 F、L = 1.6e-2 H、R = 25 Ω、1/√(LC) = 400", near(Cm, 4.0e-4) and near(Lm, 1.5625e-2) and near(Rm, 25) and near(1 / math.sqrt(Lm * Cm), 400, 1e-9) and abs(1 / (1 / Rm - 1j * w_ * Cm + 1j / (w_ * Lm)) - (Zsp(w_) - Rs1 + 1j * w_ * Ls1)) < 1e-9)
we = Bs / math.sqrt(ms * Ls1)
ok("総合1(8) ω_e = Bℓ/√(mL) = 2500 rad/s で虚部がほぼ打ち消し合い、|Z| ≈ R = 5.0 Ω", near(we, 2500) and abs(Zsp(we).imag) < 0.03 and near(abs(Zsp(we)), 5.0, 0.01))
ok("総合1(6)(8) 作図の点：100 で 5.4、300 で 13、500 で 15、800 で 6.8、1.0e4 で 6.3 Ω", near(abs(Zsp(100)), 5.4, 0.01) and near(abs(Zsp(300)), 13, 0.02) and near(abs(Zsp(500)), 15, 0.01) and near(abs(Zsp(800)), 6.8, 0.01) and near(abs(Zsp(1.0e4)), 6.3, 0.01))
xm = sp.symbols("xm", real=True)
mv, Lv, Blv = sp.symbols("mv Lv Blv", positive=True)
ok("総合1(8) ω_e では L|I|²/2 と m|v|²/2 が等しい（b・k を無視）", zero((mv / 2 * (Blv / (mv * w)) ** 2 - Lv / 2).subs(w, Blv / sp.sqrt(mv * Lv))))

# ───────── 総合2 金属探知器
Nc2, bc, at = 100, 0.10, 0.010
Mz = lambda b_, z_: mu0 * pi * Nc2 * at**2 * b_**2 / (2 * (b_**2 + z_**2) ** 1.5)
zd = math.sqrt(3) * bc
M2 = Mz(bc, zd)
ok("総合2(1) z = √3 b（17 cm）で M = μ₀πNa²/(16b) = 2.5e-8 H", near(M2, mu0 * pi * Nc2 * at**2 / (16 * bc), 1e-12) and near(M2, 2.5e-8, 0.02))
ok("総合2(1) dI₁/dt = 1.0e4 A/s で起電力 2.5e-4 V、輪の上の電場 3.9e-3 V/m", near(M2 * 1e4, 2.5e-4, 0.02) and near(M2 * 1e4 / (2 * pi * at), 3.9e-3, 0.01))
Lt, Rt = 2.5e-8, 1.0e-4
tau2 = Lt / Rt
ok("総合2(3) I₂(0) = MI₁/L₂ = 0.99 A、時定数 2.5e-4 s", near(M2 / Lt, 0.99, 0.01) and near(tau2, 2.5e-4))
Tq = 1.0e-6
s4 = rk4(lambda t_, y: np.array([((M2 / Tq if t_ < Tq else 0) - Rt * y[0]) / Lt]), [0.0], Tq, 2000)
ok("総合2(3) 1 μs で切る場合の数値積分", near(s4[-1, 0], M2 / Lt, 0.005))
sig = M2**2 / (Lt * tau2)
ok("総合2(4) 信号のはじめの大きさ M²I₁/(L₂τ₂) = 9.7e-5 V", near(sig, 9.7e-5, 0.01))
ok("総合2(5) 遠くで深さ2倍なら 1/64、M が最大の半径 b = √2 z", near(2.0**-6, 1 / 64, 1e-12))
bz, zp = sp.symbols("bz zp", positive=True)
ok("総合2(5) b = √2 z、そのとき M = μ₀πNa²/(3√3 z)", zero(sp.diff(bz**2 / (bz**2 + zp**2) ** sp.Rational(3, 2), bz).subs(bz, sp.sqrt(2) * zp)) and zero((bz**2 / (2 * (bz**2 + zp**2) ** sp.Rational(3, 2))).subs(bz, sp.sqrt(2) * zp) - 1 / (3 * sp.sqrt(3) * zp)))
tf = 5.0e-8 / 1.0e-2
ok("総合2(6) 薄い輪の時定数 5.0e-6 s、50 μs 後に太い輪 0.82 倍・薄い輪 4.5e-5 倍", near(tf, 5.0e-6) and near(math.exp(-50e-6 / tau2), 0.82, 0.005) and near(math.exp(-50e-6 / tf), 4.5e-5, 0.01))
L1c = 4.0e-3
k2 = M2**2 / (L1c * Lt)
ok("総合2(7) 熱 M²I₁²/(2L₂) = 1.2e-8 J、もとの 2.0e-3 J の 6.1e-6 倍 = M²/(L₁L₂)", near(M2**2 / (2 * Lt), 1.2e-8, 0.02) and near(0.5 * L1c, 2.0e-3) and near(k2, 6.1e-6, 0.01) and near(M2**2 / (2 * Lt) / 2.0e-3, k2, 1e-9))
wbig = 2 * pi * 1.0e5
zref = wbig**2 * M2**2 / (Rt - 1j * wbig * Lt)
ok("総合2(8) ωτ₂ ≫ 1 で L₁ が M²/L₂ だけ減る（100 kHz で確かめ）、100 kHz のずれ 約 0.3 Hz", near(zref.imag / wbig, M2**2 / Lt, 0.001) and wbig * tau2 > 100 and near(1.0e5 * k2 / 2, 0.30, 0.02))
wsm = 2 * pi * 5.0
zref2 = wsm**2 * M2**2 / (Rt - 1j * wsm * Lt)
ok("総合2(8) ωτ₂ ≪ 1 で抵抗 ω²M²/R₂ が増える", near(zref2.real, wsm**2 * M2**2 / Rt, 0.001) and wsm * tau2 < 0.01)

# ───────── 読み物
ok("読み物 第1章 0.30 V、0.50 A、0.050 N、0.15 W（手の仕事率 = 熱）", near(3.0 * 0.20 * 0.50, 0.30) and near(0.30 / 0.60, 0.50) and near(0.50 * 0.50 * 0.20, 0.050) and near(0.050 * 3.0, 0.15) and near(0.5**2 * 0.60, 0.15))
ok("読み物 第2章 0.50 mV、半径 5 cm で 1.6e-3 V/m、10 cm で半分", near(5.0e-4 / (2 * pi * 0.05), 1.6e-3, 0.01) and near(5.0e-4 / (2 * pi * 0.10), 0.8e-3, 0.01))
ok("読み物 第3章 10枚に分けると発熱 1/100", near(1 / 10**2, 0.01))
ok("読み物 第4章 時定数 0.10 s、2.0 A で 1.0 J", near(0.50 / 5.0, 0.10) and near(0.5 * 0.50 * 4, 1.0))
ok("読み物 第4章 1 T で 4.0e5 J/m³、強い電場 3e6 V/m の 40 J/m³ の約1万倍", near(1 / (2 * mu0), 4.0e5, 0.01) and near(8.854e-12 * 9e12 / 2, 40, 0.01) and near((1 / (2 * mu0)) / 40, 1e4, 0.01))
ok("読み物 第5章 0.10 H と 10 μF で 1000 rad/s（160 Hz）", near(1 / math.sqrt(0.10 * 10e-6), 1000) and near(1000 / (2 * pi), 160, 0.01))
ok("読み物 第5章 図5.3：Q = 10 の幅は ω₀/10、Q = 3 の幅は ω₀/3", near(math.sqrt(1 / 400 + 1) + 1 / 20 - (math.sqrt(1 / 400 + 1) - 1 / 20), 0.1, 1e-9))

ok("読み物 図4.1 時刻 τ で 63% まで増え、37% まで減る", near(1 - math.exp(-1), 0.63, 0.005) and near(math.exp(-1), 0.37, 0.006))
ok("読み物 図3.2 運動エネルギーと出た熱の合計は一定（e^{-2t/τ} と 1−e^{-2t/τ}）", all(near(math.exp(-2 * q) + 2 * np.trapezoid(np.exp(-2 * np.linspace(0, q, 20001)), np.linspace(0, q, 20001)), 1.0, 1e-6) for q in (0.5, 1.0, 2.0)))
Eph = lambda q: -q / 2 if q <= 1 else -1 / (2 * q)  # a = 1、dB/dt = 1
rotE = lambda q: ((q + 1e-5) * Eph(q + 1e-5) - (q - 1e-5) * Eph(q - 1e-5)) / (2e-5 * q)
ok("読み物 図2.3 電場は中で s に比例、外で 1/s：回転は中で −dB/dt、外で 0、s = a でつながる", near(rotE(0.4), -1, 1e-6) and abs(rotE(2.0)) < 1e-6 and near(Eph(1.0), Eph(1.0 + 1e-9), 1e-6))
Lx5, Cx5 = 0.10, 10e-6
t5 = np.linspace(0, 2 * pi / 1000, 1001)
q5t = 1e-4 * np.cos(1000 * t5)
i5t = -1e-4 * 1000 * np.sin(1000 * t5)
et = q5t**2 / (2 * Cx5) + 0.5 * Lx5 * i5t**2
ok("読み物 図5.2 電場と磁場のエネルギーの合計は一定（抵抗なし）", np.ptp(et) < 1e-9 * et[0])

print(f"── NG {ng} 件")
sys.exit(1 if ng else 0)
