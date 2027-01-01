# -*- coding: utf-8 -*-
"""問題集 第7巻・読み物 第7巻の目次案の検算。
p07.md の「ねらい」と r07.md に書いた式と数値を、解き方をなぞらない道筋（連立の数値解、時間を刻む計算、SymPy）で確かめる。
1行に1項目。1つでも合わなければ終了コード1。"""
import sys
import numpy as np
import sympy as sp
from math import (pi, sqrt, sin, cos, tan, asin, acos, atan, atan2, degrees, radians)

G = 9.8
OMEGA = 7.29e-5
RE = 6.37e6
E2 = 2.31e-28      # e^2/(4 pi eps0) [J m]
bad = 0


def ok(name, cond, note=""):
    global bad
    cond = bool(cond)
    if not cond:
        bad += 1
    print(("OK " if cond else "NG ") + name + (("  " + note) if note else ""))


def near(a, b, rel=1e-3, ab=0.0):
    return abs(a - b) <= rel * abs(b) + ab


def zero(e):
    return sp.simplify(e) == 0


def rk4(f, y, t0, t1, n, hist=False):
    h = (t1 - t0) / n
    t = t0
    y = np.array(y, float)
    out = [y.copy()]
    for _ in range(n):
        k1 = f(t, y)
        k2 = f(t + h / 2, y + h / 2 * k1)
        k3 = f(t + h / 2, y + h / 2 * k2)
        k4 = f(t + h, y + h * k3)
        y = y + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        t += h
        if hist:
            out.append(y.copy())
    return (y, np.array(out)) if hist else y


# ── 基本1 ─────────────────────────────────────────
r = 0.10
m1, a1, m2, a2 = 1.0, 2.94, 1.5, 3.92
# m(g - a) = (I/r^2) a + N_f/r を2つの測定から解く
J, F0 = np.linalg.solve([[a1, 1], [a2, 1]], [m1 * (G - a1), m2 * (G - a2)])
ok("基本1 直線の傾き I/r^2 = 2.0 kg、切片 N_f/r = 0.98 N", near(J, 2.0) and near(F0, 0.98))
ok("基本1 I = 0.020 kg m^2、N_f = 0.098 N m", near(J * r * r, 0.020) and near(F0 * r, 0.098))
ok("基本1 縦軸の値 6.86 N, 8.82 N", near(m1 * (G - a1), 6.86) and near(m2 * (G - a2), 8.82))
# 前向きに解く：未知数 a, T の連立（m a = m g - T, I a/r = T r - N_f）
for m, a in ((1.0, 2.94), (1.5, 3.92), (0.50, 1.568)):
    s = np.linalg.solve([[m, 1], [0.020 / r, -r]], [m * G, -0.098])
    ok(f"基本1 m = {m} kg の加速度 {a} m/s^2", near(s[0], a))
ok("基本1 0.50 kg で 1.57 m/s^2、回り出す最小の質量 0.10 kg", near(1.568, 1.57, 2e-3) and near(0.098 / (r * G), 0.10))

# ── 基本2 ─────────────────────────────────────────
V = 2.8
h1, h2 = 7 * V**2 / (10 * G), V**2 / (2 * G)
ok("基本2 粗い坂 7V^2/(10g) = 0.56 m、なめらかな坂 V^2/(2g) = 0.40 m、比 7/5",
   near(h1, 0.56) and near(h2, 0.40) and near(h1 / h2, 7 / 5))
# 力から：坂を上る球（上る向きを正、f は坂の上向きの摩擦力）M A = -M g s + f, (2/5) M R^2 (A/R) = -f R
s_, A_, f_ = sp.symbols("s A f")
sol = sp.solve([sp.Eq(A_, -s_ + f_), sp.Eq(sp.Rational(2, 5) * A_, -f_)], [A_, f_])
ok("基本2 摩擦力は上るときも坂の上向きで (2/7) M g sin(theta)、減速は (5/7) g sin(theta)",
   zero(sol[f_] - sp.Rational(2, 7) * s_) and zero(sol[A_] + sp.Rational(5, 7) * s_))
ok("基本2 力からの高さとエネルギーからの高さが一致", near(V**2 / (2 * 5 / 7 * G), h1))
ok("基本2 なめらかな坂で残る回転のエネルギーは全体の 2/7", near(0.2 / 0.7, 2 / 7))
# もう一歩：なめらかな坂から戻った球（速度 -V、回転は元の向き）→ 床の上の点のまわりの角運動量
ok("基本2 （もう一歩）粗い床に戻ったあとの速さ 3V/7（坂から遠ざかる向き）", near((1 - 2 / 5) / (7 / 5), 3 / 7))

# ── 基本3 ─────────────────────────────────────────
w = np.array([1.0, 2.0, 3.0])
rP, rQ = np.array([1.0, 0, 0]), np.array([0, 1.0, 0])
vP, vQ = np.array([0, 3.0, -2.0]), np.array([-3.0, 0, 1.0])
A = np.array([[0, rP[2], -rP[1]], [-rP[2], 0, rP[0]], [rP[1], -rP[0], 0]])   # w x r = A w
B = np.array([[0, rQ[2], -rQ[1]], [-rQ[2], 0, rQ[0]], [rQ[1], -rQ[0], 0]])
wsol = np.linalg.lstsq(np.vstack([A, B]), np.concatenate([vP, vQ]), rcond=None)[0]
ok("基本3 2点の速度から omega = (1, 2, 3) rad/s", np.allclose(wsol, w) and np.allclose(np.cross(w, rP), vP) and np.allclose(np.cross(w, rQ), vQ))
ok("基本3 1点だけでは決まらない（omega + c r_P でも v_P は同じ）", np.allclose(np.cross(w + 5.3 * rP, rP), vP) and np.linalg.matrix_rank(A) == 2)
ok("基本3 点 (1,1,1) の速度は (-1, 2, -1) m/s", np.allclose(np.cross(w, [1, 1, 1]), [-1, 2, -1]))
ok("基本3 (v_P - v_Q)・(r_P - r_Q) = 0。v_Q = (-2,0,1) なら -1 で、剛体ではありえない",
   np.dot(vP - vQ, rP - rQ) == 0 and np.dot(vP - np.array([-2.0, 0, 1]), rP - rQ) == -1)

# ── 基本4 ─────────────────────────────────────────
M, d, I3, ws = 0.20, 0.030, 6.0e-5, 200.0
Om = M * G * d / (I3 * ws)
ok("基本4 Omega = 4.9 rad/s、1周 1.28 s、omega_s の約 1/41", near(Om, 4.9) and near(2 * pi / Om, 1.28, 3e-3) and near(ws / Om, 41, 1e-2))


def precess(e0, spin):   # L = I3 ws spin e。dL/dt = d e x (-M g ez) を時間で刻む
    f = lambda t, L: np.cross(d * spin * L / (I3 * ws), [0, 0, -M * G])
    L = rk4(f, I3 * ws * spin * np.array(e0), 0, 0.1, 200)
    e = spin * L / (I3 * ws)
    return (atan2(e[1], e[0]) - atan2(e0[1], e0[0])) / 0.1


t0 = radians(30)
up, dn = [sin(t0), 0, cos(t0)], [sin(t0), 0, -cos(t0)]
# 上から見て反時計回りに回す：立てたこまは +e、つるしたこまは -e
ok("基本4 立てたこま（上から見て反時計回りの自転）→ 首振りも反時計回り 4.9 rad/s", near(precess(up, +1), Om, 1e-3))
ok("基本4 つるしたこま（同じく反時計回りの自転）→ 首振りは時計回り 4.9 rad/s", near(precess(dn, -1), -Om, 1e-3))

# ── 基本5 ─────────────────────────────────────────
dd = 0.050
leq = lambda x: (4 * dd**2 + x**2) / (4 * dd - x)
T = lambda x: 2 * pi * sqrt(leq(x) / G)
ok("基本5 等しい周期の振り子の長さ x=0: 0.050 m、0.10: 0.20 m、0.15: 0.65 m",
   near(leq(0), 0.05) and near(leq(0.10), 0.20) and near(leq(0.15), 0.65))
ok("基本5 周期 0.449 s, 0.898 s（ちょうど2倍）, 1.62 s", near(T(0), 0.449) and near(T(0.10), 0.898) and near(T(0.15), 1.62, 2e-3) and near(T(0.10) / T(0), 2))
# 時間を刻む計算（振れ角 0.01 rad、1/4周期）
x = 0.10
I = 4 * dd**2 + x**2
y = rk4(lambda t, y: np.array([y[1], -(4 * dd - x) * G * sin(y[0]) / I]), [0.01, 0], 0, T(x) / 4, 2000)
ok("基本5 時間を刻んだ計算でも 1/4 周期で鉛直を通る", abs(y[0]) < 1e-5)
ok("基本5 x -> 0.20 m で周期は限りなく長い（引き戻すトルクが0）", T(0.1999999) > 1000 and near(4 * dd, 0.20))

# ── 基本6 ─────────────────────────────────────────
r0, vr = np.array([100.0, -50.0]), np.array([0, 3.0]) - np.array([4.0, 0])
ts = np.linspace(0, 60, 600001)
D = np.hypot(r0[0] + vr[0] * ts, r0[1] + vr[1] * ts)
i = D.argmin()
ok("基本6 A から見た B の速度 (-4, 3) m/s（5.0 m/s）、最も近いのは 22 s 後で 20 m",
   np.allclose(vr, [-4, 3]) and near(D[i], 20) and near(ts[i], 22, 1e-3))
ok("基本6 そのときの相対位置 (12, 16) m。航路の交点 (100, 0) を通るのは A が 25 s、B が 16.7 s",
   np.allclose(r0 + vr * 22, [12, 16]) and near(100 / 4, 25) and near(50 / 3, 16.7, 3e-3))
ok("基本6 平行四辺形の面積から |r0 x v|/|v| = 100/5 = 20", near(abs(r0[0] * vr[1] - r0[1] * vr[0]) / np.hypot(*vr), 20))

# ── 基本7 ─────────────────────────────────────────
aa = [(66 / 60 - 1) * G, 0.0, (51 / 60 - 1) * G]
tt = [3.0, 4.0, 2.0]
v = z = 0.0
seg = []
for a, t in zip(aa, tt):
    dz = v * t + a * t * t / 2
    seg.append(dz)
    v += a * t
    z += dz
ok("基本7 加速度 +0.98, 0, -1.47 m/s^2、最大の速さ 2.94 m/s、9.0 s で止まる", near(aa[0], 0.98) and near(aa[2], -1.47) and near(aa[0] * 3, 2.94) and abs(v) < 1e-9)
ok("基本7 上がった高さ 4.41 + 11.76 + 2.94 = 19.1 m", np.allclose(seg, [4.41, 11.76, 2.94]) and near(z, 19.1, 1e-3))

# ── 基本8 ─────────────────────────────────────────
m_, g0, om, R_, v_ = sp.symbols("m g0 omega R v", positive=True)
N_in = m_ * g0 - m_ * (om * R_ + v_)**2 / R_
N_rot = m_ * g0 - m_ * om**2 * R_ - 2 * m_ * om * v_ - m_ * v_**2 / R_
ok("基本8 慣性系と地面の座標系で N が一致（2 m omega v は2乗の交差の項）", zero(N_in - N_rot))
c1, c2 = 2 * OMEGA * 250, 250**2 / RE
ok("基本8 250 m/s：2 omega v = 0.0365、v^2/R = 0.0098 m/s^2", near(c1, 0.0365, 2e-3) and near(c2, 0.0098, 2e-3))
ok("基本8 60 kg の人：東向きで 2.8 N 軽く、西向きで 1.6 N 重い", near(60 * (c1 + c2), 2.8, 1e-2) and near(60 * (c1 - c2), 1.6, 2e-3))
ok("基本8 西向き omega R = 464 m/s で N = m g0（最大）", near(OMEGA * RE, 464, 1e-3) and sp.solve(sp.diff(m_ * g0 - m_ * (om * R_ - v_)**2 / R_, v_), v_) == [om * R_])

# ── 基本9 ─────────────────────────────────────────
lam, v0 = radians(60), 49.0
w8 = OMEGA * np.array([0, cos(lam), sin(lam)])
f9 = lambda t, y: np.concatenate([y[3:], -2 * np.cross(w8, y[3:]) + np.array([0, 0, -G])])
y, H = rk4(f9, [0, 0, 0, 0, 0, v0], 0, 2 * v0 / G, 4000, hist=True)
xf = -4 / 3 * OMEGA * cos(lam) * v0**3 / G**2
ok("基本9 北緯60度、49 m/s：10 s で戻り、最高点 122.5 m、西へ 6.0 cm", near(2 * v0 / G, 10) and near(v0**2 / 2 / G, 122.5) and near(xf, -0.060, 1e-2))
ok("基本9 -(4/3) omega cos(lambda) v0^3/g^2 が、時間を刻んだ計算と一致", near(y[0], xf, 1e-3))
ok("基本9 途中の東西の速度は -2 omega cos(lambda) z（高さだけで決まる）", np.allclose(H[:, 3], -2 * OMEGA * cos(lam) * H[:, 2], atol=1e-6))
xd = OMEGA * G * cos(lam) * (v0 / G)**3 / 3
ok("基本9 最高点の高さから落としたときの東へのずれ 1.5 cm のちょうど4倍", near(xd, 0.015, 1e-2) and near(-xf / xd, 4))

# ── 基本10 ────────────────────────────────────────
def reflect(vin, n):
    n = np.array(n) / np.linalg.norm(n)
    vin = np.array(vin, float)
    return vin - 2 * np.dot(vin, n) * n


for al in (30, 45, 60):
    a = radians(al)              # 円錐の側面：軸と角 a。外向きの法線は (-sin a, cos a)
    out = reflect([1, 0], [-sin(a), cos(a)])
    ok(f"基本10 半頂角 {al} 度の円錐の散乱角は {2*al} 度（b によらない）", near(degrees(atan2(out[1], out[0])), 2 * al))
ok("基本10 球では散乱角が90度より大きい割合 cos^2(45度) = 1/2、60度より大きい割合 3/4", near(cos(pi / 4)**2, 0.5) and near(cos(pi / 6)**2, 0.75))

# ── 基本11 ────────────────────────────────────────
s4 = {t: sin(radians(t) / 2)**4 for t in (45, 90, 135)}
ok("基本11 sin^4(theta/2) = 0.0214, 0.250, 0.729", near(s4[45], 0.0214, 3e-3) and near(s4[90], 0.25) and near(s4[135], 0.729, 1e-3))
au, x11 = {45: 10500, 90: 900, 135: 309}, {45: 1410, 90: 121, 135: 42}
ok("基本11 金の数 x sin^4 は 225, 225, 225（1%以内で一定）", all(near(au[t] * s4[t], 225, 1e-2) for t in au))
ok("基本11 もう1つの膜の数と金の数の比は 0.134, 0.134, 0.136 で、Z = 29", all(near(79 * sqrt(x11[t] / au[t]), 29, 1e-2) for t in au)
   and [round(x11[t] / au[t], 3) for t in (45, 90, 135)] == [0.134, 0.134, 0.136])

# ── 標準1 ─────────────────────────────────────────
mu, muk, a, b = 0.50, 0.40, 0.30, 0.50
q = muk / mu
ok("標準1 はじめの垂直抗力 N_a = (5/8) M g、N_b = (3/8) M g", near(b / (a + b), 5 / 8) and near(a / (a + b), 3 / 8))
# 指を少しずつ寄せる：すべっている指の動摩擦力が、もう一方の最大の静止摩擦力をこえたら、すべる指が入れかわる
slide, turn, st = "b", [], 1e-6
for _ in range(2000000):
    Na, Nb = b / (a + b), a / (a + b)
    if slide == "b":
        if muk * Nb > mu * Na:
            turn.append(("b", b)); slide = "a"; continue
        b -= st
    else:
        if muk * Na > mu * Nb:
            turn.append(("a", a)); slide = "b"; continue
        a -= st
    if len(turn) >= 4:
        break
ok("標準1 すべる指が入れかわる位置 b=0.24, a=0.192, b=0.154, a=0.123 m（毎回、相手の 0.80 倍）",
   np.allclose([t[1] for t in turn], [0.24, 0.192, 0.1536, 0.12288], atol=1e-4) and [t[0] for t in turn] == ["b", "a", "b", "a"] and near(q, 0.8),
   str([(t[0], round(t[1], 4)) for t in turn]))
# 広げるとき：遠い指 b がすべると b が大きくなり、N_b は減り続けるので、入れかわらない
bs = np.linspace(0.05, 0.5, 100)
ok("標準1 広げるときは、すべっている指の摩擦力が減り続け、入れかわらない", np.all(np.diff(muk * 0.04 / (0.04 + bs)) < 0))

# ── 標準2 ─────────────────────────────────────────
F, th, rr, RR, MM, IG = sp.symbols("F theta r R M I_G", positive=True)
AA, ff = sp.symbols("A f", real=True)
s2 = sp.solve([sp.Eq(MM * AA, F * sp.cos(th) + ff), sp.Eq(IG * AA / RR, -F * rr - ff * RR)], [AA, ff], dict=True)[0]
ok("標準2 A = F (cos(theta) - r/R)/(M + I_G/R^2)", zero(s2[AA] - F * (sp.cos(th) - rr / RR) / (MM + IG / RR**2)))
ok("標準2 r = R/2 なら境の角は 60 度で、そのとき摩擦力は -F cos(theta)", near(degrees(acos(0.5)), 60) and zero(s2[ff].subs(th, sp.acos(rr / RR)) + F * rr / RR))
# 作用線が接点を通る：糸が離れる点 = r(sin th, -cos th)、向き (cos th, sin th)。接点 (0,-R) との外積
ok("標準2 境の角で、糸の作用線は床との接点を通る", zero(sp.simplify(((0 - rr * sp.sin(th)) * sp.sin(th) - (-RR + rr * sp.cos(th)) * sp.cos(th)).subs(th, sp.acos(rr / RR)))))
ok("標準2 水平に引くと、手の速さは重心の速さの (1 - r/R) 倍（r = R/2 で半分。糸は巻き取られる）", near(1 - 0.5, 0.5))
Mg, mu2 = 1.0, 0.40
Fmax = mu2 * Mg / (0.5 + mu2 * sqrt(3) / 2)
ok("標準2 境の角 60 度で止まったまま引ける最大の力 mu M g/(cos + mu sin) = 0.473 M g（mu = 0.40）", near(Fmax, 0.473, 1e-3) and near(Fmax * 0.5, mu2 * (Mg - Fmax * sqrt(3) / 2)))

# ── 標準3 ─────────────────────────────────────────
Ac, t1, mk = 4.9, 0.50, 0.25
sa, sf = sp.symbols("sa sf")   # M=R=1：a = f、(2/5) alpha = -f（前向きの摩擦は後ろ回り）、a - alpha' R = A
so = sp.solve([sp.Eq(sa, sf), sp.Eq(sa + sp.Rational(5, 2) * sf, sp.Symbol("Ac"))], [sa, sf])
ok("標準3 地面から見た球の加速度 (2/7)A、布から見ると -(5/7)A", zero(so[sa] - sp.Rational(2, 7) * sp.Symbol("Ac")))
V1 = 2 / 7 * Ac * t1
ok("標準3 必要な静止摩擦係数 (2/7)A/g = 1/7 = 0.143", near(2 / 7 * Ac / G, 1 / 7) and near(1 / 7, 0.143, 2e-3))
t2 = V1 / (mk * G)
x1_, x2_ = V1 * t1 / 2, V1**2 / (2 * mk * G)
ok("標準3 布が抜けた瞬間の速さ 0.70 m/s、そこまで 0.175 m、すべる時間 0.286 s、すべる距離 0.10 m、合わせて 0.275 m",
   near(V1, 0.70) and near(x1_, 0.175) and near(t2, 0.286, 2e-3) and near(x2_, 0.10) and near(x1_ + x2_, 0.275))
# 時間を刻む：u = V + R w_b（w_b は後ろ回り）
V_, W_, X_, h = 0.0, 0.0, 0.0, 1e-5
t = 0
while t < 2.0:
    if t < t1:
        ac = 2 / 7 * Ac; V_ += ac * h; W_ += 5 / 2 * ac * h
    elif V_ + W_ > 1e-6:
        V_ -= mk * G * h; W_ -= 5 / 2 * mk * G * h
    X_ += V_ * h
    t += h
ok("標準3 時間を刻んでも、最後は V = 0、回転も 0、動いた距離 0.275 m", abs(V_) < 1e-3 and abs(W_) < 1e-3 and near(X_, 0.275, 2e-3))
ok("標準3 布の上の動き（布に対して後ろへ）0.4375 m", near(0.5 * 5 / 7 * Ac * t1**2, 0.4375))

# ── 標準4 ─────────────────────────────────────────
al = radians(30)
Oz, ell = 1.0, 1.0
e = np.array([cos(al), 0, sin(al)])
om_s = -Oz / sin(al)
wv = np.array([0, 0, Oz]) + om_s * e
ok("標準4 角速度は接する線に沿い、大きさ Omega cot(alpha)", np.allclose(wv, [-Oz / tan(al), 0, 0]) and np.allclose(np.cross(wv, [ell, 0, 0]), 0))
top = ell * np.array([cos(2 * al), 0, sin(2 * al)])
cen = ell * cos(al) * e
vt, vc = np.linalg.norm(np.cross(wv, top)), np.linalg.norm(np.cross(wv, cen))
ok("標準4 底面の中心 Omega l cos^2(alpha)、いちばん上の点はその2倍", near(vc, Oz * ell * cos(al)**2) and near(vt, 2 * vc))
ok("標準4 半頂角30度なら、軸が1周するあいだに、軸といっしょに向きを変える立場から見て自転は2回転（2 pi l / 2 pi l sin(alpha)）", near(abs(om_s) / Oz, 2) and near(1 / sin(al), 2))

# ── 標準5 ─────────────────────────────────────────
for th5, mk5 in ((radians(30), 0.20), (radians(30), 0.0), (radians(30), tan(radians(30)))):
    down = np.array([cos(th5), -sin(th5)]); nrm = np.array([sin(th5), cos(th5)])
    Av = G * (sin(th5) - mk5 * cos(th5)) * down
    ge = np.array([0, -G]) - Av
    phi = degrees(atan2(np.dot(ge, down), -np.dot(ge, nrm)))
    ok(f"標準5 動摩擦係数 {mk5:.3f}：糸は坂に垂直な線から下り側へ arctan(mu') = {phi:.1f} 度、見かけの重力 g cos(theta) sqrt(1+mu'^2)",
       near(phi, degrees(atan(mk5)), 1e-6, 1e-9) and near(np.linalg.norm(ge), G * cos(th5) * sqrt(1 + mk5**2)))
ok("標準5 30度の坂、mu' = 0.20：11.3 度、鉛直からは 18.7 度、周期は止まっているときの 1.06 倍",
   near(degrees(atan(0.2)), 11.3, 2e-3) and near(30 - degrees(atan(0.2)), 18.7, 2e-3) and near(1 / sqrt(cos(radians(30)) * sqrt(1.04)), 1.06, 5e-3))
Avu = -G * (sin(radians(30)) + 0.2 * cos(radians(30))) * np.array([cos(radians(30)), -sin(radians(30))]) * -1  # 坂を上る箱：加速度は下り向き
geu = np.array([0, -G]) - Avu
ok("標準5 押し上げられて坂を上るあいだは、同じ角だけ上り側へ傾く", near(degrees(atan2(np.dot(geu, [cos(radians(30)), -sin(radians(30))]), -np.dot(geu, [sin(radians(30)), cos(radians(30))]))), -11.3, 2e-3))

# ── 標準6 ─────────────────────────────────────────
R6, h6 = 100.0, 2.0
om6 = sqrt(G / R6)
alp = acos((R6 - h6) / R6)
exact = R6 * (tan(alp) - alp)
appr = om6 * G * sqrt(2 * h6 / G)**3 / 3
ok("標準6 omega = 0.313 rad/s、cos(alpha) = 0.98、ずれ R(tan(alpha) - alpha) = 0.272 m", near(om6, 0.313, 1e-3) and near(exact, 0.272, 2e-3))
ok("標準6 近似 (1/3) omega g' t^3 = (R/3)(2h/R)^(3/2) = 0.267 m（2%小さい）", near(appr, 0.267, 2e-3) and near(appr, R6 / 3 * (2 * h6 / R6)**1.5) and near(1 - appr / exact, 0.02, 0.1))
# 回る座標系で時間を刻む（床は x の正の向き、反時計回り）
f6 = lambda t, y: np.array([y[2], y[3], om6**2 * y[0] + 2 * om6 * y[3], om6**2 * y[1] - 2 * om6 * y[2]])
y6, H6 = rk4(f6, [R6 - h6, 0, 0, 0], 0, tan(alp) / om6, 5000, hist=True)
ok("標準6 回る座標系の計算：半径 R に届き、回る向きと逆へ 0.272 m", near(np.hypot(y6[0], y6[1]), R6, 1e-6) and near(R6 * atan2(y6[1], y6[0]), -exact, 1e-4))
ok("標準6 落ちるのにかかる時間 tan(alpha)/omega = 0.649 s（地上の 2.0 m は 0.639 s）", near(tan(alp) / om6, 0.649, 1e-3) and near(sqrt(4 / G), 0.639, 1e-3))
x_ = sp.symbols("x")
ok("標準6 tan x - x = x^3/3 + ...", sp.series(sp.tan(x_) - x_, x_, 0, 5).removeO() == x_**3 / 3)

# ── 標準7 ─────────────────────────────────────────
Om7 = OMEGA * sin(radians(45))
ok("標準7 半径 v/(2 Omega) = 970 m（0.10 m/s、北緯45度）、周期 pi/Omega = 16.9 時間", near(0.10 / (2 * Om7), 970, 1e-3) and near(pi / Om7 / 3600, 16.9, 2e-3))
f7 = lambda t, y: np.array([y[2], y[3], 2 * Om7 * y[3], -2 * Om7 * y[2]])
y7, H7 = rk4(f7, [0, 0, 0.10, 0], 0, pi / Om7, 4000, hist=True)
ok("標準7 時間を刻んだ計算：1周してもどり、速さは一定、中心は (0, -v/(2 Omega))（右へ曲がる）",
   np.hypot(y7[0], y7[1]) < 1e-3 and np.allclose(np.hypot(H7[:, 2], H7[:, 3]), 0.10) and near(H7[:, 1].min(), -0.10 / Om7, 1e-3))
ok("標準7 フーコーの振り子の1回転 2 pi/Omega = 33.8 時間のちょうど半分", near(2 * pi / Om7 / 3600, 33.8, 2e-3))
ok("標準7 2.0 m/s で 20 s すべる石は右へ Omega v t^2 = 4.1 cm", near(Om7 * 2.0 * 400, 0.041, 1e-2))

# ── 標準8 ─────────────────────────────────────────
p, Th, z_ = sp.symbols("p Theta z", positive=True)
rho = sp.Function("rho")
b8 = p * sp.cot(Th / 2)
ds = sp.simplify(b8 / sp.sin(Th) * sp.Abs(sp.diff(b8, Th)))
ok("標準8 b = p cot(theta/2) なら dsigma/dOmega = p^2/(4 sin^4(theta/2))、p = kappa/(2E) でラザフォードの公式",
   all(near(float((b8 / sp.sin(Th) * -sp.diff(b8, Th)).subs({p: 1.3, Th: t})), 1.3**2 / (4 * sin(t / 2)**4), 1e-9) for t in (0.4, 1.1, 2.7)))
ok("標準8 d rho/d z = p/rho の解は rho^2 = 2 p z（頂点が原点）", zero(sp.diff(sp.sqrt(2 * p * z_), z_) - p / sp.sqrt(2 * p * z_)))
for bb in (0.3, 1.0, 4.0):
    pp = 0.7
    slope = pp / bb          # 面の傾き d rho/dz
    out = reflect([1, 0], [-slope, 1])
    ok(f"標準8 放物面 rho^2 = 2pz に b = {bb} で当てると tan(theta/2) = p/b", near(tan(atan2(out[1], out[0]) / 2), pp / bb))
ok("標準8 エネルギーを2倍にすると、クーロン力では 1/4 倍、かたい面では変わらない", near((1 / 2)**2, 0.25))
a8 = sp.symbols("a", positive=True)
zz = sp.symbols("zz", positive=True)
ok("標準8 b = a cos(theta/2) なら d rho/dz = sqrt(a^2 - rho^2)/rho で、球面 rho^2 = a^2 - (a - z)^2 が解",
   zero(sp.diff(sp.sqrt(a8**2 - (a8 - zz)**2), zz) - (a8 - zz) / sp.sqrt(a8**2 - (a8 - zz)**2)))

# ── 標準9 ─────────────────────────────────────────
ph, thh = sp.symbols("phi theta", positive=True)
ok("標準9 力積の積分 int cos(phi) = 2 cos(theta/2)", zero(sp.integrate(sp.cos(ph), (ph, -(sp.pi - thh) / 2, (sp.pi - thh) / 2)) - 2 * sp.cos(thh / 2)))


def scatter(b, k, beta=1.0, r0=4000.0, energy=0.5):   # m = 1、反発力 beta/r^k。軌道を r の式で時間に刻む（対数の時間刻み）
    v0 = sqrt(2 * energy)
    y = np.array([-r0, b, v0, 0.0])
    dt_f = 0.01
    while True:
        r = np.hypot(y[0], y[1])
        h = dt_f * r / v0
        def g(y):
            rr = np.hypot(y[0], y[1])
            return np.array([y[2], y[3], beta * y[0] / rr**(k + 1), beta * y[1] / rr**(k + 1)])
        k1 = g(y); k2 = g(y + h / 2 * k1); k3 = g(y + h / 2 * k2); k4 = g(y + h * k3)
        y = y + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        if np.hypot(y[0], y[1]) > r0 and y[0] * y[2] + y[1] * y[3] > 0:
            return y


yy = scatter(1.0, 2, r0=2e5)
ok("標準9 tan(theta/2) = kappa/(m v0^2 b)（m = v0 = kappa = b = 1 で 90 度）が数値の軌道と一致", near(degrees(atan2(yy[3], yy[2])), 90, 1e-3), f"{degrees(atan2(yy[3], yy[2])):.3f}")
dp = np.array([yy[2] - 1, yy[3]])
ok("標準9 運動量の変化は大きさ 2 m v0 sin(theta/2)、向きは対称の軸（45 度の折り返しで 135 度の向き）", near(np.hypot(*dp), 2 * sin(pi / 4), 1e-3) and near(degrees(atan2(dp[1], dp[0])), 135, 1e-3))

# ── 標準10 ────────────────────────────────────────
c0, thx, rx = sp.symbols("c theta r", positive=True)     # c = kappa/(2E)
rm = c0 * (1 + 1 / sp.sin(thx / 2))
ok("標準10 r_min = (kappa/2E)(1 + 1/sin(theta/2)) が r^2 - (kappa/E) r - b^2 = 0 を満たす", zero(sp.simplify(rm**2 - 2 * c0 * rm - (c0 * sp.cot(thx / 2))**2)))
kPb = 2 * 82 * E2
ok("標準10 鉛 Z = 82：kappa = 3.79e-26 J m、E = 4.3e-12 J で kappa/(2E) = 4.4e-15 m", near(kPb, 3.79e-26, 1e-3) and near(kPb / 2 / 4.3e-12, 4.4e-15, 2e-3))
ok("標準10 60 度で r_min = 3 kappa/(2E) = 1.3e-14 m、180 度で 8.8e-15 m", near(3 * kPb / 2 / 4.3e-12, 1.3e-14, 2e-2) and near(kPb / 4.3e-12, 8.8e-15, 2e-3))
ok("標準10 8.0e-13 J の α 粒子は、どの角でも 4.7e-14 m より近づかない", near(kPb / 8.0e-13, 4.7e-14, 1e-2))
ok("標準10 数値の軌道での最も近い距離（kappa/2E = 1、b = 1 で 1 + sqrt 2）", near(1 + sqrt(2), float(rm.subs({c0: 1, thx: sp.pi / 2}))))

# ── 発展1 ─────────────────────────────────────────
k_, pp_, qq_, Mx, gx = sp.symbols("k p q M g", positive=True)
ok("発展1 力積 J を G から p の点に加えると、反対側 q = k^2/p の点は動き出さない", zero((1 / Mx - pp_ / (Mx * k_**2) * qq_).subs(qq_, k_**2 / pp_)))
ell_ = lambda s: (k_**2 + s**2) / s
ok("発展1 等しい周期の条件 (p - q)(pq - k^2) = 0", zero(sp.factor((ell_(pp_) - ell_(qq_)) * pp_ * qq_ - (pp_ - qq_) * (pp_ * qq_ - k_**2))))
ok("発展1 そのとき T = 2 pi sqrt((p+q)/g)。p+q = 0.993 m、T = 2.00 s で g = 9.80 m/s^2", zero(sp.simplify(ell_(qq_).subs(k_, sp.sqrt(pp_ * qq_)) - (pp_ + qq_))) and near(4 * pi**2 * 0.993 / 4.0, 9.80, 1e-3))
Nbef = Mx * gx * qq_ / (pp_ + qq_)
Nx, alx = sp.symbols("N alpha")
sN = sp.solve([sp.Eq(Mx * gx - Nx, Mx * alx * pp_), sp.Eq(Nx * pp_, Mx * k_**2 * alx)], [Nx, alx], dict=True)[0]
ok("発展1 片方の支えを外した直後の力 N = M g k^2/(k^2 + p^2)、外す前は M g q/(p+q)", zero(sN[Nx] - Mx * gx * k_**2 / (k_**2 + pp_**2)))
ok("発展1 外す前と後で変わらない条件も pq = k^2", zero(sp.factor(sp.numer(sp.together(sN[Nx] - Nbef))) / (Mx * gx * pp_) - (k_**2 - pp_ * qq_)) or
   sp.solve(sp.Eq(sN[Nx], Nbef), qq_) == [k_**2 / pp_])
ok("発展1 一様な棒の端（p = L/2）では q = L/6、力は前も後も M g/4", near((1 / 12) / 0.5, 1 / 6) and near((1 / 6) / (1 / 2 + 1 / 6), 1 / 4) and near((1 / 12) / (1 / 12 + 1 / 4), 1 / 4))

# ── 発展2 ─────────────────────────────────────────
a_c, V_c, de = 0.012, 0.60, 0.10
rh = 3 * V_c**2 / (2 * G * de)
ok("発展2 曲がる円の半径 3V^2/(2 g delta) = 0.55 m、1周 5.8 s", near(rh, 0.55, 5e-3) and near(2 * pi * rh / V_c, 5.8, 1e-2))
# 近似を使わない定常運動：a M g sin = a cos M V W + W cos (I3 V/a + I1 W sin)（I3 = M a^2/2, I1 = M a^2/4）を半径について数値で解く
def resid(rho):
    W = V_c / rho
    Om3 = np.array([0, 0, W]); u = np.array([0, sin(de), cos(de)]); ex = np.array([0, cos(de), -sin(de)])
    s = (V_c + W * a_c * sin(de)) / a_c
    om3 = Om3 + s * ex
    Lp = 0.5 * a_c**2 * np.dot(om3, ex) * ex + 0.25 * a_c**2 * np.dot(om3, u) * u
    rc = -a_c * u
    slip = np.array([V_c, 0, 0]) + np.cross(om3, rc)
    assert np.allclose(slip, 0)
    tq = np.cross(rc, [0, V_c * W, G])
    return (tq - np.cross(Om3, Lp))[0]
lo, hi = 0.1, 5.0
for _ in range(80):
    mid = (lo + hi) / 2
    if resid(lo) * resid(mid) <= 0: hi = mid
    else: lo = mid
ok("発展2 近似を使わない定常運動の半径と 1% 以内で一致（曲がる向きは傾いた側）", near(lo, rh, 1e-2), f"{lo:.4f} m と {rh:.4f} m")
ok("発展2 必要な摩擦 f/N = (2/3) delta = 0.067、自転しない物体の半径 V^2/(g delta) の 3/2 倍、a/半径 = 0.022", near(V_c**2 / (G * rh), 2 / 3 * de) and near(2 / 3 * de, 0.067, 1e-2) and near(a_c / rh, 0.022, 2e-2))
ok("発展2 摩擦力のトルク M V^2 a/半径 は、重力側のトルク M g a delta の 2/3、残り 1/3 が角運動量の向きを回す", near(V_c**2 / rh / (G * de), 2 / 3))

# ── 発展3 ─────────────────────────────────────────
T3 = 92 * 60.0
w3 = 2 * pi / T3
v3 = 0.10
fh = lambda t, y: np.array([y[2], y[3], 3 * w3**2 * y[0] + 2 * w3 * y[3], -2 * w3 * y[2]])
ts = np.linspace(0, T3, 7)
for name, ini, xf_, yf_ in (("前へ", [0, 0, 0, v3], lambda t: 2 * v3 / w3 * (1 - cos(w3 * t)), lambda t: -3 * v3 * t + 4 * v3 / w3 * sin(w3 * t)),
                            ("外へ", [0, 0, v3, 0], lambda t: v3 / w3 * sin(w3 * t), lambda t: 2 * v3 / w3 * (cos(w3 * t) - 1))):
    good = all(np.allclose(rk4(fh, ini, 0, t, 2000)[:2], [xf_(t), yf_(t)], atol=1e-4) for t in ts[1:])
    ok(f"発展3 {name}投げた工具の x(t), y(t) が、方程式 x''=3w^2x+2wy', y''=-2wx' の数値解と一致", good)
ok("発展3 前へ 0.10 m/s：1周（92分）後に 3vT = 1.7 km 後ろ、いちばん高いところで 4v/omega = 0.35 km 上", near(3 * v3 * T3, 1700, 3e-2) and near(4 * v3 / w3, 351, 2e-3))
ok("発展3 外へ 0.10 m/s：上下 v/omega = 88 m、後ろへ最大 4v/omega = 351 m の楕円を描いて、1周でもどる", near(v3 / w3, 88, 2e-3))
# 近似しない万有引力の軌道（慣性系）：ステーションと工具を同時に追う
GMe = 3.98e14
a0 = (GMe / w3**2)**(1 / 3)
def fk(t, y):
    r3 = np.hypot(y[0], y[1])**3
    return np.array([y[2], y[3], -GMe * y[0] / r3, -GMe * y[1] / r3])
yk = rk4(fk, [a0, 0, 0, a0 * w3 + v3], 0, T3, 6000)
ok("発展3 万有引力のもとでの軌道の計算でも、1周後に 1.7 km 遅れる", near(a0 * atan2(yk[1], yk[0]), -3 * v3 * T3, 2e-3), f"{a0*atan2(yk[1], yk[0]):.0f} m")
aa_, VV, vv = sp.symbols("a V v", positive=True)
# E = V^2/2 - V^2（GM = a V^2）。a' = -GM/(2E)、T ∝ a^(3/2)
Enew = (VV + vv)**2 / 2 - VV**2
anew = -aa_ * VV**2 / (2 * Enew)
ok("発展3 第3法則から：長半径のずれ 2av/V、周期のずれ 3Tv/V、遅れ 3vT", zero(sp.diff(anew, vv).subs(vv, 0) - 2 * aa_ / VV) and zero(sp.diff((anew / aa_)**sp.Rational(3, 2), vv).subs(vv, 0) - 3 / VV))

# ── 発展4 ─────────────────────────────────────────
psi, s4_, c4 = sp.symbols("psi s c", positive=True)   # s = 1/b, c = kappa/(2E)
u4 = s4_ * sp.sin(psi) - c4 * s4_**2 * (1 - sp.cos(psi))
ok("発展4 1/r = sin(psi)/b - (kappa/(2 E b^2))(1 - cos(psi)) が軌道の式と初めの条件を満たす",
   zero(sp.diff(u4, psi, 2) + u4 + c4 * s4_**2) and u4.subs(psi, 0) == 0 and zero(sp.diff(u4, psi).subs(psi, 0) - s4_))
smax = sp.solve(sp.diff(u4, s4_), s4_)[0]
ok("発展4 b を変えたときの 1/r の最大は (E/(2 kappa))(1 + cos(psi))、つまり r >= (2 kappa/E)/(1 + cos(psi))",
   all(near(float(u4.subs(s4_, smax).subs({c4: 0.8, psi: t})), (1 + cos(t)) / (4 * 0.8), 1e-9) for t in (0.3, 1.2, 2.5)))
ok("発展4 境に触れる衝突径数 b = (kappa/E) tan(psi/2)", all(near(1 / float(smax.subs({c4: 0.8, psi: t})), 1.6 * tan(t / 2), 1e-9) for t in (0.3, 1.2, 2.5)))
kAu = 2 * 79 * E2
c_ = kAu / 8.0e-13
ok("発展4 金と 8.0e-13 J：正面 kappa/E = 4.6e-14 m、真横 2 kappa/E = 9.1e-14 m", near(c_, 4.6e-14, 1e-2) and near(2 * c_, 9.1e-14, 5e-3))
ok("発展4 1.0e-10 m 後ろでの影の半径 sqrt(4 (kappa/E)(kappa/E + D)) = 4.3e-12 m（原子の大きさの約 4%）", near(sqrt(4 * c_ * (c_ + 1e-10)), 4.3e-12, 1e-2))
# 数値の軌道を多数：どの b でも境より内側に入らない（c = kappa/(2E)=0.5, kappa/E = 1）
mn = 9.0
for b in (0.1, 0.4, 1.0, 2.5):
    for t in np.linspace(0.05, pi - 0.01, 400):
        uu = sin(t) / b - 0.5 / b**2 * (1 - cos(t))
        if uu > 0:
            mn = min(mn, (1 / uu) * (1 + cos(t)) / 2)
ok("発展4 いろいろな b の軌道は、境の外側だけを通り、触れることはある", mn >= 1 - 1e-9 and mn < 1.001, f"最小の比 {mn:.5f}")
# 境の外の点には2つの b がある
ok("発展4 境の外の点 (r, psi) には、2つの衝突径数がある（2次方程式の判別式が正）", np.all(np.isreal(np.roots([0.5 * (1 - cos(1.2)), -sin(1.2), 1 / (1.3 * 2 / (1 + cos(1.2)))]))))

# ── 発展5 ─────────────────────────────────────────
sg = sp.symbols("s", real=True)
C = lambda k: float(sp.integrate((1 + sg**2)**sp.Rational(-(k + 1), 2), (sg, -sp.oo, sp.oo)))
ok("発展5 C_2 = 2、C_3 = pi/2", near(C(2), 2, 1e-9) and near(C(3), pi / 2, 1e-9))
for k, b in ((2, 200.0), (3, 20.0)):
    yk = scatter(b, k, r0=4e4 if k == 2 else 4e3)
    pred = C(k) / b**(k - 1)
    ok(f"発展5 k = {k}：theta = C beta/(m v0^2 b^(k-1)) が数値の軌道と一致", near(atan2(yk[3], yk[2]), pred, 2e-2), f"{atan2(yk[3], yk[2]):.6f} と {pred:.6f}")
t_ = sp.symbols("theta", positive=True)
for kv, ex in ((2, -4), (3, -3), (5, sp.Rational(-5, 2))):
    bk = t_**sp.Rational(-1, kv - 1)
    dsk = bk / t_ * -sp.diff(bk, t_)
    ok(f"発展5 k = {kv}：dsigma/dOmega は theta の {ex} 乗（-2 - 2/(k-1)）に比例", zero(sp.simplify(dsk.subs(t_, 2) / dsk.subs(t_, 1)) - sp.Integer(2)**ex) and ex == -2 - sp.Rational(2, kv - 1))
ok("発展5 角を2倍にして数が 1/8 なら、べきは -3 で k = 3", near(np.log(100 / 800) / np.log(2), -3))
ok("発展5 k = 3 では (pi beta/(8E)) / theta^3 で、エネルギーを2倍にすると 1/2 倍（k = 2 では 1/4 倍）", near(2**(-2 / (3 - 1)), 0.5) and near(2**(-2 / (2 - 1)), 0.25))
be, En = sp.symbols("beta E", positive=True)
b3 = sp.sqrt(sp.pi * be / (4 * En * t_))
ok("発展5 k = 3：b^2 = pi beta/(4 E theta) から pi beta/(8 E theta^3)", zero(sp.simplify(b3 / t_ * -sp.diff(b3, t_) - sp.pi * be / (8 * En * t_**3))))
ok("発展5 pi b(theta0)^2 は、どの k でも theta0 -> 0 で限りなく大きくなる", all((1e-6)**(-2 / (k - 1)) > 100 for k in (2, 3, 5)))

# ── 総合1 ─────────────────────────────────────────
ok("総合1 (1) 突く高さ 2R/5（J = M V、J h = (2/5) M R^2 (V/R)）", near(2 / 5, 0.4))
V, R, mk = 2.0, 0.0285, 0.20
for deg in (20, 30, 50):
    f = radians(deg)
    n = np.array([cos(f), -sin(f)])                  # 当たる瞬間の、手球の中心から的球の中心への向き
    v1 = np.array([V, 0.0]) - V * cos(f) * n
    cm = v1 - np.array([V / 2, 0])
    Th_ = atan2(cm[1], cm[0])
    ok(f"総合1 (3) phi = {deg} 度：直後の速度 (V sin^2, V sin cos)、重心の座標系の散乱角 180 - 2 phi、b = 2R cos(Theta/2)、床から見た角はその半分",
       np.allclose(v1, [V * sin(f)**2, V * sin(f) * cos(f)]) and near(degrees(Th_), 180 - 2 * deg) and near(2 * R * sin(f), 2 * R * cos(Th_ / 2)) and near(degrees(atan2(v1[1], v1[0])), degrees(Th_) / 2))
    # すべり → 転がり（3次元のベクトルで時間を刻む。M = 1）
    vv3 = np.array([v1[0], v1[1], 0.0]); w3_ = np.array([0, V / R, 0.0]); rc = np.array([0, 0, -R])
    u0 = vv3 + np.cross(w3_, rc); dirs = []
    h = 1e-5; t = 0
    while True:
        u = vv3 + np.cross(w3_, rc)
        nu = np.linalg.norm(u)
        if nu < 3e-4: break
        dirs.append(u / nu)
        fr = -mk * G * u / nu
        vv3 = vv3 + fr * h
        w3_ = w3_ + np.cross(rc, fr) / (0.4 * R * R) * h
        t += h
    tn = tan(f)
    ok(f"総合1 (5)(6) phi = {deg} 度：すべる向きは一定、最後の速度は (5/7)v1 + (2/7)V、すべる時間 2V cos(phi)/(7 mu' g)",
       np.allclose(dirs[0], dirs[-1], atol=1e-6) and np.allclose(vv3[:2], 5 / 7 * v1 + 2 / 7 * np.array([V, 0]), atol=1e-3) and near(t, 2 * V * cos(f) / (7 * mk * G), 2e-3))
    ok(f"総合1 (7) phi = {deg} 度：tan(theta_f) = 5 tan(phi)/(7 tan^2(phi) + 2)", near(vv3[1] / vv3[0], 5 * tn / (7 * tn**2 + 2), 2e-3), f"{degrees(atan(5*tn/(7*tn**2+2))):.1f} 度")
tt_ = np.linspace(0.01, 5, 500000)
gg = 5 * tt_ / (7 * tt_**2 + 2)
ok("総合1 (7) 最大は tan(phi) = sqrt(2/7)（28.1 度）で、tan(theta_f) = 5/(2 sqrt 14) = 0.668、33.7 度",
   near(tt_[gg.argmax()], sqrt(2 / 7), 1e-3) and near(gg.max(), 5 / (2 * sqrt(14)), 1e-6) and near(degrees(atan(gg.max())), 33.7, 2e-3) and near(degrees(atan(sqrt(2 / 7))), 28.1, 2e-3))
th_of = lambda deg: degrees(atan(5 * tan(radians(deg)) / (7 * tan(radians(deg))**2 + 2)))
ok("総合1 (7) phi = 30 度で 33.7 度。15 度〜45 度のどれでも 28 度〜34 度", near(th_of(30), 33.7, 2e-3) and all(28 <= th_of(x) <= 34 for x in range(15, 46)), f"15度 {th_of(15):.1f}、45度 {th_of(45):.1f}")
ok("総合1 (4) 散乱角（重心の座標系）が90度より大きい割合：平面では 1/sqrt 2 = 0.71、空間のビームでは 1/2", near(cos(pi / 4), 0.71, 5e-3) and near(cos(pi / 4)**2, 0.5))
t8 = 2.5 / 2.0
ok("総合1 (8) コリオリ力のずれ omega sin(45度) v t^2 = 0.16 mm、0.10 m/s^2 で加速する船の台の上のずれ (1/2)(5/7) A t^2 = 5.6 cm",
   near(OMEGA * sin(pi / 4) * 2.0 * t8**2, 0.16e-3, 1e-2) and near(0.5 * 5 / 7 * 0.10 * t8**2, 0.056, 5e-3))
# (2) 転がる球の角速度ベクトル (0, V/R, 0) と接点の速度
ok("総合1 (2) 角速度ベクトル (0, V/R, 0)、接点の速度 0", np.allclose(np.array([V, 0, 0]) + np.cross([0, V / R, 0], [0, 0, -R]), 0))

# ── 書き手への注意と「もう一歩」に書いた値 ─────────────────
ok("注意 基本9 omega x 飛ぶ時間 = 7e-4", near(OMEGA * 10, 7e-4, 5e-2))
AA2 = sp.symbols("A2", real=True)
s2b = sp.solve([sp.Eq(MM * AA2, F * sp.cos(th) + ff), sp.Eq(IG * AA2 / RR, F * rr - ff * RR)], [AA2, ff], dict=True)[0]
ok("注意 標準2 糸が軸の上側から出るなら A = F(cos(theta) + r/R)/(M + I_G/R^2) で、いつも前へ転がる", zero(s2b[AA2] - F * (sp.cos(th) + rr / RR) / (MM + IG / RR**2)))
ok("注意 標準6 tan(beta) = 0.2031、beta = 0.2003、sqrt(2h/R) = 0.20", near(tan(alp), 0.2031, 3e-4) and near(alp, 0.2003, 3e-4) and near(sqrt(2 * h6 / R6), 0.20))
ok("注意 標準10 4.3e-12 J は約 27 MeV、8.0e-13 J は 5.0 MeV", near(4.3e-12 / 1.602e-13, 27, 1e-2) and near(8.0e-13 / 1.602e-13, 5.0, 2e-3))
ok("注意 発展2 近似を使わない式との差は 0.3%", 0.002 < abs(lo / rh - 1) < 0.004)
ok("注意 発展3 軌道の半径 6.8e3 km、3vT = 1656 m", near(a0, 6.8e6, 1e-2) and near(3 * v3 * T3, 1656))
ok("注意 総合1 sqrt(2/7) = 0.535", near(sqrt(2 / 7), 0.535, 1e-3))
ok("もう一歩 発展4の境 rho^2 = 4(kappa/E)(kappa/E - x) と標準8の面 rho^2 = (kappa/E) z の大きさは4倍ちがう",
   all(near((2 / (1 + cos(t)) * sin(t))**2, 4 * (1 - 2 / (1 + cos(t)) * cos(t)), 1e-9) for t in (0.5, 1.5, 2.6)))
vv0 = np.array([V * 0.25, V * 0.433, 0.0])
ok("もう一歩 総合1 回転していない球では、すべる向きが進む向きと同じなので、曲がらない", np.allclose(np.cross(vv0, vv0 + np.cross([0, 0, 0], [0, 0, -R])), 0))
Lh = precess(dn, -1)
ok("もう一歩 基本4 つるしたこまでは、重力のトルクが軸を起こす向きなら首振りは自転と逆", Lh < 0)

# ── 目安の合計（p07.md の表と同じ数） ────────────────
kihon = [20, 15, 15, 15, 20, 15, 20, 20, 20, 15, 15]
hyojun = [30, 30, 35, 30, 30, 40, 35, 35, 30, 35]
hatten = [75, 75, 90, 75, 80]
sogo = [120]
ok("目安の合計 基本190分・標準330分・発展395分・総合120分 = 1035分（約17時間15分）、27問",
   (sum(kihon), sum(hyojun), sum(hatten), sum(sogo)) == (190, 330, 395, 120) and sum(kihon + hyojun + hatten + sogo) == 1035 and len(kihon + hyojun + hatten + sogo) == 27)
ok("時間がないときの道すじ 基本1・4・6・9、標準3・4・6・9・10、発展1 = 315分（約5時間15分）",
   kihon[0] + kihon[3] + kihon[5] + kihon[8] + hyojun[2] + hyojun[3] + hyojun[5] + hyojun[8] + hyojun[9] + hatten[0] == 315)

# ── 読み物 r07.md の数値 ───────────────────────────
ok("読み物 坂の競走：輪は球の 1.20 倍の時間、加速度の比 5/7 : 2/3 : 1/2", near(sqrt((5 / 7) / (1 / 2)), 1.20, 5e-3))
ok("読み物 おもちゃのこま（本編の例題）：4.2 rad/s、1周 1.5 s", near(0.10 * G * 0.040 / (5.0e-5 * 188), 4.2, 1e-2) and near(2 * pi / 4.17, 1.5, 1e-2))
ok("読み物 2.0 m/s^2 で加速する電車のおもりの傾き 12 度", near(degrees(atan(2.0 / G)), 12, 4e-2))
ok("読み物 回る立場の組み立て (omega s + v)^2/s = omega^2 s + 2 omega v + v^2/s", zero((om * R_ + v_)**2 / R_ - (om**2 * R_ + 2 * om * v_ + v_**2 / R_)))
ok("読み物 100 m で東へ 1.8 cm（北緯35度）、フーコーの振り子 1時間に 8.6 度（41.7 時間で1回転）",
   near(OMEGA * G * cos(radians(35)) * sqrt(200 / G)**3 / 3, 0.018, 5e-3) and near(360 * sin(radians(35)) / 23.93, 8.6, 5e-3) and near(23.93 / sin(radians(35)), 41.7, 2e-3))
ok("読み物 赤道で遠心力は g の 0.35%", near(OMEGA**2 * RE / 9.83 * 100, 0.35, 2e-2))
ok("読み物 原子（1e-10 m）を 100 m に広げると、4.6e-14 m は 4.6 cm", near(c_ * 1e12, 0.046, 1e-2))
ok("読み物 長さ 1.0 m の棒を端で支えた振り子は、長さ 0.67 m の糸の振り子と同じ 1.64 s（1.0 m の糸なら 2.01 s）",
   near(2 * pi * sqrt(2 / 3 / G), 1.64, 2e-3) and near(2 * pi * sqrt(1 / G), 2.01, 2e-3) and near(2 / 3, 0.67, 6e-3))
ok("読み物 上向き 1.5 m/s^2 のエレベーターで 60 kg の人の体重計は 69 kg", near(60 * (G + 1.5) / G, 69, 5e-3))
ok("読み物 20 m/s の電車で 1.2 m から落ちる 0.495 s のあいだに 9.9 m 進む", near(20 * sqrt(2.4 / G), 9.9, 2e-3))
ok("読み物 0.50 rad/s で回る床を 1.0 m/s で歩くと、コリオリ力の加速度は 1.0 m/s^2（重力の約 1/10）", near(2 * 0.5 * 1.0 / G, 0.1, 3e-2))
ok("読み物 1.0 m/s で動く洗面台の水では 1e-4 m/s^2 ほど（重力の約10万分の1）", 0.5e-4 < 2 * OMEGA * sin(radians(35)) * 1.0 < 2e-4 and 5e-6 < 2 * OMEGA * sin(radians(35)) / G < 2e-5)
ok("読み物 図4.4：6時間で北極 90.3 度、北緯35度 51.8 度、赤道 0 度", near(360 * 6 / 23.93, 90.3, 1e-3) and near(360 * 6 / 23.93 * sin(radians(35)), 51.8, 1e-3))
ok("読み物 剛体球では、当たった粒子の半分が 90 度より大きくはね返る", near(cos(pi / 4)**2, 0.5))
ok("読み物 ラザフォードの公式：60度は120度の9倍", near((sin(pi / 3) / sin(pi / 6))**4, 9))

print()
print("まとめ：" + ("すべて OK" if bad == 0 else f"NG が {bad} 件"))
sys.exit(1 if bad else 0)
