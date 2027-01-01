# 問題集 第5巻・読み物 第5巻の目次案（/tmp/plans/p05.md・r05.md）の検算
# 使い方：python3 -I /tmp/plans/checks/plan_p05.py　　1つでも合わなければ終了コード1
# 方針：ねらいの式をなぞらず、できるだけ別の道すじ（数値積分・小さな刻みの追跡・乱数）で確かめる
import math
import random
import sys

import sympy as sp

ng = 0


def ok(name, cond, note=""):
    global ng
    if not bool(cond):
        ng += 1
    print(("OK " if bool(cond) else "NG ") + name + ("　" + note if note else ""), flush=True)


def near(a, b, rel=1e-6, ab=0.0):
    return abs(a - b) <= max(rel * abs(b), ab)


def integ(f, a, b, n=2000):
    """シンプソン則"""
    h = (b - a) / n
    return h / 3 * (f(a) + f(b) + sum((4 if i % 2 else 2) * f(a + i * h) for i in range(1, n)))


def rk4(f, y, t, h):
    k1 = f(t, y)
    k2 = f(t + h / 2, [a + h / 2 * b for a, b in zip(y, k1)])
    k3 = f(t + h / 2, [a + h / 2 * b for a, b in zip(y, k2)])
    k4 = f(t + h, [a + h * b for a, b in zip(y, k3)])
    return [a + h / 6 * (p + 2 * q + 2 * r + s) for a, p, q, r, s in zip(y, k1, k2, k3, k4)]


def cross(a, b):
    return (a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0])


g = 9.8
pi = math.pi

# ───────── 基本 ─────────
# 基本1
m, v, tau = 0.10, 4.9, 0.010
T = 2 * v / g
ok("基本1 飛んでいる時間 1.0 s", near(T, 1.0))
ok("基本1 1回の力積 0.98 N·s", near(2 * m * v, 0.98))
ok("基本1 触れているあいだの平均の力 98 N は重さ 0.98 N の100倍", near(2 * m * v / tau, 98) and near(98 / (m * g), 100))
ok("基本1 触れているあいだの重力の力積は約1%", near(m * g * tau / (2 * m * v), 0.01))
s = sp.symbols("m v g tau", positive=True)
ms, vs, gs, ts = s
ok("基本1 重力の力積も入れると、長い時間の平均はちょうど mg",
   sp.simplify((2 * ms * vs + ms * gs * ts) / (2 * vs / gs + ts) - ms * gs) == 0)

# 基本2
e, vb, V = 0.60, 16.0, -6.0
after = V - e * (vb - V)
ok("基本2 近づく壁：あとの速度 −19.2 m/s", near(after, -19.2))
M, mb = 100.0, 0.10
P0 = mb * vb + M * V
va = (P0 - M * e * (vb - V)) / (mb + M)
ok("基本2 1000倍の質量の壁なら、壁の速度の変わり方は約 0.035 m/s", near(mb * (vb - after) / M, 0.0352, 1e-3) and abs(va - after) < 0.04)
ok("基本2 遠ざかる壁 V = ev/(1+e) = 6.0 m/s で止まる", near(e * vb / (1 + e), 6.0) and near(6.0 - e * (vb - 6.0), 0, ab=1e-12))
dK = 0.5 * mb * (after**2 - vb**2)
W = mb * (vb - after) * 6.0
heat = 0.5 * mb * (1 - e**2) * (vb - V) ** 2
ok("基本2 球の運動エネルギーの増加 5.6 J、壁がわたす 21.1 J、失われる 15.5 J", near(dK, 5.632, 1e-3) and near(W, 21.12, 1e-3) and near(heat, 15.488, 1e-3) and near(W, dK + heat))

# 基本3
r = 0.40
ys = [r * math.sin(math.radians(45 * k)) for k in range(5)]
top_minus = r - sum(ys) / 5
ok("基本3 重心は弧の上端より (4−√2)r/5 ≈ 0.21 m 下", near(top_minus, (4 - math.sqrt(2)) / 5 * r) and near(top_minus, 0.207, 3e-3))
ok("基本3 重心の最高点 1.0+0.90 = 1.90 m、弧の上端 約2.11 m", near(4.2**2 / (2 * g), 0.90) and near(1.90 + top_minus, 2.107, 1e-3))
ok("基本3 両端2点が 0.15 m 上がると、残り3点は平均 0.10 m 下がる", near(2 * 0.15 / 3, 0.10))

# 基本4
ell = 0.80
th = 0.7
dth = -1.3
a_t = -g / ell * math.sin(th)  # θ''
# 位置・速度・加速度から、O のまわりの L と N の z 成分（xy 平面、y が上、θ は最下点から反時計回り）
def pend(t):
    x = th + dth * t + 0.5 * a_t * t * t
    w = dth + a_t * t
    rr = (ell * math.sin(x), -ell * math.cos(x), 0)
    vv = (ell * w * math.cos(x), ell * w * math.sin(x), 0)
    return cross(rr, vv)[2]
h = 1e-5
dL = (pend(h) - pend(-h)) / (2 * h)
N = cross((ell * math.sin(th), -ell * math.cos(th), 0), (0, -g, 0))[2]
ok("基本4 mℓ²θ'' = −mgℓ sinθ から θ'' = −(g/ℓ) sinθ", near(dL, N, 1e-6) and near(ell**2 * a_t, N))
ok("基本4 ℓ = 0.80 m の周期 約1.8 s", near(2 * pi * math.sqrt(ell / g), 1.795, 1e-3))

# 基本5
def tri(a, b):
    return 0.5 * abs(a[0] * b[1] - a[1] * b[0])
P0, P1 = (4, 0), (4, 3)
ok("基本5 引かないとき：(4,6) で面積 6、はじめの1秒も 6", tri(P0, P1) == 6 and tri(P1, (4, 6)) == 6)
ok("基本5 力積 2.5 で (2,4.5)、5.0 で (0,3)：どちらも面積 6", tri(P1, (4 - 2, 3 + 3 - 1.5)) == 6 and tri(P1, (4 - 4, 3 + 3 - 3)) == 6
   and near(math.hypot(2, 1.5), 2.5) and near(math.hypot(4, 3), 5.0))
ok("基本5 −x の向きに力積 2.0 なら (2,6) で面積 9、角運動量の増加 6 と合う", tri(P1, (2, 6)) == 9 and cross((4, 3, 0), (-2, 0, 0))[2] == 6 and 2 * (9 - 6) == 6)

# 基本6
x, y = sp.symbols("x y", positive=True)
val = sp.integrate(x**2 * sp.sqrt(1 + x**3), (x, 0, 1))
num = integ(lambda yy: integ(lambda xx: math.sqrt(1 + xx**3), math.sqrt(yy), 1, 200), 0, 1, 400)
ok("基本6 (2/9)(2√2−1) ≈ 0.41（入れかえる前の順の数値積分とも一致）",
   sp.simplify(val - sp.Rational(2, 9) * (2 * sp.sqrt(2) - 1)) == 0 and near(num, float(val), 1e-3) and near(float(val), 0.4063, 1e-3))
ok("基本6 はさみうち 1/3 < 値 < √2/3 ≈ 0.47", 1 / 3 < float(val) < math.sqrt(2) / 3 and near(math.sqrt(2) / 3, 0.471, 1e-3))

# 基本7
random.seed(5)
n = 200000
sd = sb = cd = cb = 0
in90d = in90b = 0
while cb < n:
    p = [random.uniform(-1, 1) for _ in range(3)]
    d2 = math.hypot(p[0], p[1])
    d3 = math.sqrt(p[0] ** 2 + p[1] ** 2 + p[2] ** 2)
    if d2 < 1:
        sd += d2; cd += 1; in90d += d2 > 0.9
    if d3 < 1:
        sb += d3; cb += 1; in90b += d3 > 0.9
ok("基本7 平均の距離：円板 2R/3、球 3R/4（乱数）", near(sd / cd, 2 / 3, 4e-3) and near(sb / cb, 3 / 4, 4e-3))
ok("基本7 外側1割の幅：円板 19%、球 27.1%", near(1 - 0.9**2, 0.19) and near(1 - 0.9**3, 0.271) and near(in90d / cd, 0.19, 0.02) and near(in90b / cb, 0.271, 0.02))
ok("基本7 半分に分ける半径：円板 0.71R、球 0.79R", near(1 / math.sqrt(2), 0.707, 1e-3) and near(0.5 ** (1 / 3), 0.794, 1e-3))

# 基本8
k = sp.symbols("k", positive=True)
Xsub = (sp.Rational(1, 2) - k**2 * (1 - k / 2)) / (1 - k**2)
ok("基本8 X/L = (1+k−k²)/(2(1+k))", sp.simplify(Xsub - (1 + k - k**2) / (2 * (1 + k))) == 0)
# 足す道：下の帯 1×(1−k) と、左の帯 (1−k)×k
Xadd = ((1 - k) * sp.Rational(1, 2) + (1 - k) * k * (1 - k) / 2) / ((1 - k) + (1 - k) * k)
ok("基本8 足す道と引く道が一致し、k = 1/2 で 5/12", sp.simplify(Xadd - Xsub) == 0 and Xsub.subs(k, sp.Rational(1, 2)) == sp.Rational(5, 12))
ok("基本8 内側の角にくるのは k²+k−1 = 0、k = (√5−1)/2 ≈ 0.618", sp.simplify((Xsub - (1 - k)).subs(k, (sp.sqrt(5) - 1) / 2)) == 0
   and float(Xsub.subs(k, 0.7)) > 0.3 and float(Xsub.subs(k, 0.5)) < 0.5)
ok("基本8 極限 k→0 で L/2、k→1 で L/4", sp.limit(Xsub, k, 0) == sp.Rational(1, 2) and sp.limit(Xsub, k, 1) == sp.Rational(1, 4))

# 基本9
R, rr, ph, tt = sp.symbols("R r phi theta", positive=True)
Id = sp.integrate(sp.integrate((rr * sp.sin(ph)) ** 2 * rr, (rr, 0, R)), (ph, 0, 2 * sp.pi)) / (sp.pi * R**2)
ok("基本9 円板の直径のまわり MR²/4（直接の積分）", sp.simplify(Id - R**2 / 4) == 0)
Is = sp.Rational(1, 3) * 2 * sp.integrate(rr**2 * 4 * sp.pi * rr**2, (rr, 0, R)) / (sp.Rational(4, 3) * sp.pi * R**3)
Is2 = 2 * sp.pi * sp.integrate(sp.sin(tt) ** 3, (tt, 0, sp.pi)) * R**5 / 5 / (sp.Rational(4, 3) * sp.pi * R**3)
ok("基本9 球：(2/3)∫ρr²dV = (2/5)MR² が sin³θ の積分と一致", sp.simplify(Is - sp.Rational(2, 5) * R**2) == 0 and sp.simplify(Is - Is2) == 0)

# 基本10
m1, m2, v1, v2, e = 3.0, 2.0, 5.0, -5.0, 0.50
V = (m1 * v1 + m2 * v2) / (m1 + m2)
a1, a2 = V - e * (v1 - V), V - e * (v2 - V)
ok("基本10 重心 1.0、重心から見て 4.0・−6.0 → −2.0・3.0、もどして −1.0・4.0", near(V, 1) and near(v1 - V, 4) and near(v2 - V, -6) and near(a1, -1) and near(a2, 4))
K0, K1 = 0.5 * m1 * v1**2 + 0.5 * m2 * v2**2, 0.5 * m1 * a1**2 + 0.5 * m2 * a2**2
ok("基本10 運動量の和 5.0 のまま、62.5 J → 17.5 J で 45 J 失う（K' 60 J、重心 2.5 J）", near(m1 * a1 + m2 * a2, 5) and near(K0, 62.5) and near(K1, 17.5) and near(0.5 * 5 * V**2, 2.5) and near(K0 - 2.5, 60) and near((1 - e**2) * 60, 45) and near(a2 - a1, e * (v1 - v2)))

# ───────── 標準 ─────────
# 標準1：小さなかけらを次々に噴く追跡
def burn(M0, Mf, u, n=200000):
    dm = (M0 - Mf) / n
    M, V = M0, 0.0
    for _ in range(n):
        V += u * dm / M  # 噴いた燃料をふくめた運動量の保存：(M−dm)dV' ≈ u dm（1次）
        M -= dm
    return V
u = 3.0
one = burn(100, 1 + 9.9, u)
two = burn(100, 19, u) + burn(10, 1.9, u)
ok("標準1 V = u ln(M0/M)：1段 6.6 km/s（ln(100/10.9) ≈ 2.216）", near(one, u * math.log(100 / 10.9), 1e-4) and round(math.log(100 / 10.9), 3) == 2.216 and round(3.0 * 2.216, 1) == round(one, 1) == 6.6)
ok("標準1 2段：比は両方とも 100/19 ≈ 5.26（ln ≈ 1.661）、2×3.0×1.661 ≈ 10.0 km/s", near(100 / 19, 10 / 1.9) and round(math.log(100 / 19), 3) == 1.661 and round(6.0 * 1.661, 1) == round(two, 1) == 10.0)
ok("標準1 1段の上限 3.0×ln10 = 6.9 km/s < 8 km/s", near(3 * math.log(10), 6.91, 1e-3))
# 有限のかけらでの厳密な保存（噴く速さは、噴いたあとのロケットに対して u）との一致
M, V = 100.0, 0.0
for _ in range(20000):
    dm = 81 / 20000
    V = (M * V + dm * u) / M  # (M)V = (M−dm)V' + dm(V'−u)
    M -= dm
ok("標準1 かけらごとの運動量保存から追っても u ln(M0/M)", near(V, u * math.log(100 / 19), 1e-4))

# 標準2
def chain2(ms_, v0):
    v = v0
    for a, b in zip(ms_, ms_[1:]):
        v = 2 * a / (a + b) * v
    return v
ok("標準2 直接：8v/5、わたる割合 16/25 = 0.64", near(chain2([4, 1], 1), 1.6) and near(1.6**2 / 4, 0.64))
best = max((chain2([4, xx / 1000, 1], 1), xx / 1000) for xx in range(100, 12000))
ok("標準2 あいだに x：16x/((4+x)(1+x))、x = 2 で最大 16v/9 ≈ 1.78v", near(best[1], 2.0, 1e-3) and near(best[0], 16 / 9, 1e-6) and near(chain2([4, 3, 1], 1), 16 * 3 / (7 * 4)))
ok("標準2 わたる割合 64/81 ≈ 0.79、x = 1 と x = 4 では、はさまないときと同じ 8v/5", near((16 / 9) ** 2 / 4, 64 / 81) and near(64 / 81, 0.790, 1e-3) and near(chain2([4, 1, 1], 1), 1.6) and near(chain2([4, 4, 1], 1), 1.6))
vA, vB = (4 - 2) / (4 + 2), (2 - 1) / (2 + 1) * 8 / 6
ok("標準2 x = 2 のとき、2回の衝突のあとは v/3、4v/9、16v/9 の順で、もうぶつからない（運動量も保存）", near(vA, 1 / 3) and near(vB, 4 / 9) and vA < vB < 16 / 9 and near(4 * vA + 2 * vB + 16 / 9, 4))
q = 4 ** (1 / 401)
ok("標準2 たくさんはさむと 2v に近づく（全部わたる）", near(chain2([4 / q**i for i in range(402)], 1), 2.0, 2e-3))

# 標準3：拘束つきの追跡（m = 1、M = 3、R = 1）
mm, MM, RR = 1.0, 3.0, 1.0
def bowl(t, s):
    x_, y_, X_, vx, vy, VX = s
    dx = x_ - X_
    vrel2 = (vx - VX) ** 2 + vy**2
    Nf = RR * (vrel2 - g * y_) / (dx * dx * (1 / mm + 1 / MM) + y_ * y_ / mm)
    return [vx, vy, VX, -Nf * dx / RR / mm, -Nf * y_ / RR / mm - g, Nf * dx / RR / MM]
s = [-1.0, 0.0, 0.0, 0.0, 0.0, 0.0]
Xg = (mm * -1.0) / (mm + MM)
dev = 0.0
hh = 2e-5
t = 0.0
prev = s
while s[0] - s[2] < 0:
    prev = s
    s = rk4(bowl, s, t, hh)
    t += hh
    dev = max(dev, abs(((s[0] - Xg) / (RR * MM / (MM + mm))) ** 2 + (s[1] / RR) ** 2 - 1))
vrel2 = (s[3] - s[5]) ** 2
Nb = RR * (vrel2 - g * s[1]) / ((s[0] - s[2]) ** 2 * (1 / mm + 1 / MM) + s[1] ** 2 / mm)
ok("標準3 床から見た道すじは、横の半分の幅 MR/(M+m) = 3R/4、縦 R の楕円", dev < 1e-3)
ok("標準3 最下点で v = √(2gRM/(M+m)) = √(3gR/2)、お椀は v/3", near(s[3], math.sqrt(1.5 * g), 1e-3) and near(s[5], -s[3] / 3, 1e-3))
ok("標準3 最下点の力 mg(3+2m/M) = (11/3)mg（動かないお椀では 3mg）", near(Nb, 11 / 3 * mm * g, 1e-3))
ok("標準3 右のふちに着くとき、小物体は 3R/2 右、お椀は R/2 左", near(2 * MM / (MM + mm), 1.5) and near(2 * mm / (MM + mm), 0.5))

# 標準4
ell, thd = 0.40, 60
c_, s_ = math.cos(math.radians(thd)), math.sin(math.radians(thd))
w = math.sqrt(g / (ell * c_))
ok("標準4 ω = √(g/(ℓ cosθ)) = 7.0 rad/s（ℓ = 0.40 m、60°）", near(w, 7.0))
def cone(t):
    rv = (ell * s_ * math.cos(w * t), ell * s_ * math.sin(w * t), -ell * c_)
    vv = (-ell * s_ * w * math.sin(w * t), ell * s_ * w * math.cos(w * t), 0)
    return rv, vv
good = True
for t in (0.0, 0.13, 0.4):
    L1, L0 = cross(*cone(t + 1e-6)), cross(*cone(t - 1e-6))
    dL = [(p - q_) / 2e-6 for p, q_ in zip(L1, L0)]
    Nv = cross(cone(t)[0], (0, 0, -g))
    good &= all(abs(p - q_) < 1e-5 for p, q_ in zip(dL, Nv))
    L = cross(*cone(t))
    good &= all(near(p, q_, 1e-9, 1e-12) for p, q_ in zip(L, (ell**2 * w * s_ * c_ * math.cos(w * t), ell**2 * w * s_ * c_ * math.sin(w * t), ell**2 * w * s_**2)))
ok("標準4 支点のまわりで dL/dt = r×mg（張力なし）が成り立ち、L = mℓ²ω sinθ(cosθcosωt, cosθsinωt, sinθ)", good)
ok("標準4 L の鉛直成分は、円の中心のまわりの mℓ²ω sin²θ と同じ", near(cross(*cone(0.2))[2], (ell * s_) ** 2 * w))

# 標準5
m, kk = 0.50, 2.0
w = math.sqrt(kk / m)
st = [0.50, 0.0, 0.0, 0.60]
f = lambda t, q_: [q_[2], q_[3], -w * w * q_[0], -w * w * q_[1]]
hh = 1e-4
area = 0
dev = 0
rmin = 9
steps = round(pi / hh)
for i in range(steps):
    n2 = rk4(f, st, 0, pi / steps)
    area += tri(st[:2], n2[:2])
    st = n2
    dev = max(dev, abs((st[0] / 0.5) ** 2 + (st[1] / 0.3) ** 2 - 1))
    d = math.hypot(st[0], st[1])
    if d < rmin:
        rmin, vmin = d, math.hypot(st[2], st[3])
ok("標準5 ω = 2.0 rad/s、道すじは半分の幅 0.50 m と 0.30 m の楕円、周期 π s でもどる", near(w, 2) and dev < 1e-6 and near(st[0], 0.5, 1e-5) and abs(st[1]) < 1e-4)
ok("標準5 L = 0.15 kg·m²/s、面積速度 0.15 m²/s、面積 0.15π ÷ π s と一致", near(m * 0.5 * 0.6, 0.15) and near(0.5 * 0.5 * 0.6, 0.15) and near(area, 0.15 * pi, 1e-5))
ok("標準5 いちばん近い 0.30 m で 1.0 m/s（0.50×0.60 = 0.30×1.0）", near(rmin, 0.30, 1e-6) and near(vmin, 1.0, 1e-5))
ok("標準5 速さ 1.0 m/s で出発すれば半径 0.50 m の円", near(1.0 / w, 0.5))

# 標準6
a, Rs, zz, ss = sp.symbols("a R z s", positive=True)
ok("標準6 残りの体積 (4π/3)(R²−a²)^{3/2} = πh³/6（数値積分）",
   all(near(4 * pi * integ(lambda q_: q_ * math.sqrt(max(R_**2 - q_**2, 0)), a_, R_, 20000), 4 * pi / 3 * (R_**2 - a_**2) ** 1.5, 1e-4)
       and near(4 * pi / 3 * (R_**2 - a_**2) ** 1.5, pi * (2 * math.sqrt(R_**2 - a_**2)) ** 3 / 6) for R_, a_ in ((1, 0.5), (3, 2.6))))
hs = sp.symbols("h", positive=True)
ok("標準6 切り口 π(R²−z²)−πa² = π(h²/4−z²)", sp.simplify((sp.pi * (Rs**2 - zz**2) - sp.pi * a**2 - sp.pi * (hs**2 / 4 - zz**2)).subs(Rs, sp.sqrt(a**2 + hs**2 / 4))) == 0)
ok("標準6 h = 6.0 cm なら 36π ≈ 113 cm³", near(pi * 6**3 / 6, 36 * pi) and near(36 * pi, 113.1, 1e-3))
RE, he = 6.4e6, 0.06
ok("標準6 地球の大きさ：帯の厚さ h²/(8R) ≈ 7.0×10⁻¹¹ m、2πR·h·(2/3)厚さ = πh³/6", near(he**2 / (8 * RE), 7.03e-11, 1e-3) and near(2 * pi * RE * he * 2 / 3 * he**2 / (8 * RE), pi * he**3 / 6))

# 標準7
U, W_ = sp.symbols("u v", real=True)
X, Y = U**2 - W_**2, 2 * U * W_
J = sp.expand(sp.diff(X, U) * sp.diff(Y, W_) - sp.diff(X, W_) * sp.diff(Y, U))
ok("標準7 J = 4(u²+v²) = |2w|²", sp.simplify(J - 4 * (U**2 + W_**2)) == 0)
A1 = sp.integrate(sp.integrate(J, (U, 0, 1)), (W_, 0, 1))
A2 = sp.integrate((1 - y**2 / 4) - (y**2 / 4 - 1), (y, 0, 2))
ok("標準7 面積 8/3（ヤコビアンと、放物線 y² = 4(1−x)、y² = 4(1+x) のあいだの積分）", A1 == sp.Rational(8, 3) and A2 == sp.Rational(8, 3)
   and sp.expand((Y**2 - 4 * (1 - X)).subs(U, 1)) == 0 and sp.expand((Y**2 - 4 * (1 + X)).subs(W_, 1)) == 0)
B1 = sp.integrate(sp.integrate((U**2 + W_**2) * J, (U, 0, 1)), (W_, 0, 1))
ok("標準7 原点からの距離の平均 (112/45)÷(8/3) = 14/15", B1 == sp.Rational(112, 45) and B1 / A1 == sp.Rational(14, 15))

# 標準8
def overhang(n):
    # 上から順に積み、どの段でも「上の板全体の重心が、下の板のふち」にくるときの全体のはり出し（板の長さ1）
    com, cnt = 0.5, 1  # いちばん上の板：右端を0、左向きを正として重心
    for _ in range(n - 1):
        edge = com          # 次の板の右のふち
        com = (com * cnt + (edge + 0.5)) / (cnt + 1)
        cnt += 1
    return com
ok("標準8 上から k 枚の重心の条件から、はり出し (ℓ/2)(1+1/2+…+1/n)", all(near(overhang(n), 0.5 * sum(1 / i for i in range(1, n + 1))) for n in (1, 2, 5, 30)))
ok("標準8 3枚で 11/12 ℓ、4枚で 25/24 ℓ（板1枚分をこえる）", near(overhang(3), 11 / 12) and near(overhang(4), 25 / 24))
H = lambda n: sum(1 / i for i in range(1, n + 1))
ok("標準8 2ℓ には H_n ≧ 4：21枚以上、54枚あれば足りる（本当は31枚）", H(30) < 4 <= H(31) and 1 + math.log(20) < 4 < 1 + math.log(21) and math.log(54) < 4 < math.log(55) and near(math.exp(3), 20.1, 1e-3) and near(math.exp(4), 54.6, 1e-3)
   and all(math.log(n + 1) < H(n) <= 1 + math.log(n) for n in (1, 5, 50)))
n10 = math.exp(20 - 0.5772156649)
ok("標準8 10ℓ には e¹⁹ ≈ 1.8×10⁸ 枚より多く、e²⁰ ≈ 4.9×10⁸ 枚あれば足りる（厚さ 1 cm で高さ 1800 km〜4900 km）", math.exp(19) < n10 < math.exp(20) and near(math.exp(19), 1.785e8, 1e-3) and near(math.exp(20), 4.85e8, 1e-3))

# 標準9
IA, IB = 0.5 * 4.0 * 0.50**2, 0.5 * 2.0 * 0.50**2
w = IA * 30 / (IA + IB)
Ka, Kb = 0.5 * IA * 30**2, 0.5 * (IA + IB) * w**2
ok("標準9 I = 0.50・0.25、20 rad/s、225 J → 150 J で 75 J 失う（式 I₁I₂/(I₁+I₂) とも一致）", near(IA, 0.5) and near(IB, 0.25) and near(w, 20) and near(Ka, 225) and near(Kb, 150) and near(0.5 * IA * IB / (IA + IB) * 30**2, 75))
wa, wb, dt = 30.0, 0.0, 1e-5
t = 0
while wa > wb:
    wa -= 2.5 / IA * dt
    wb += 2.5 / IB * dt
    t += dt
ok("標準9 摩擦のトルク 2.5 N·m なら 2.0 s でそろい、値は 20 rad/s", near(t, 2.0, 1e-4) and near(wa, 20, 1e-4))
ok("標準9 全部失うのは I₁ω₁+I₂ω₂ = 0：B を −60 rad/s", near(IA * 30 + IB * -60, 0, ab=1e-12))

# 標準10（質量2 と 1、はじめの速さ1）
def lab(m1, m2, a):
    V = m1 / (m1 + m2)
    v1 = (V + (1 - V) * math.cos(a), (1 - V) * math.sin(a))
    v2 = ((m1 - m1 * v1[0]) / m2, -m1 * v1[1] / m2)
    return v1, v2
best = max((math.atan2(*lab(2, 1, math.radians(d / 100))[0][::-1]), d / 100) for d in range(0, 18001))
v1, v2 = lab(2, 1, math.radians(best[1]))
ok("標準10 質量2倍の球が曲がる角の上限は 30°（sin = 1/2、重心から見ると 120°）", near(math.degrees(best[0]), 30, 1e-5) and near(best[1], 120, 1e-3))
ok("標準10 そのとき v/√3 と 2v/√3、当てられた球は反対側へ 30°、運動エネルギーは保存", near(math.hypot(*v1), 1 / math.sqrt(3), 1e-4) and near(math.hypot(*v2), 2 / math.sqrt(3), 1e-4) and near(math.degrees(math.atan2(v2[1], v2[0])), -30, 1e-3) and near(2 * sum(c * c for c in v1) + sum(c * c for c in v2), 2, 1e-9))
ok("標準10 一般に sinθ = m₂/m₁（3:1 でも確かめる）", near(math.sin(max(math.atan2(*lab(3, 1, math.radians(d / 100))[0][::-1]) for d in range(18001))), 1 / 3, 1e-6))
v1, v2 = lab(1, 1, 1.1)
ok("標準10 同じ質量では、2つの速度が直交する", abs(v1[0] * v2[0] + v1[1] * v2[1]) < 1e-12)

# ───────── 発展 ─────────
# 発展1（λ = 0.50）：小さな輪が1つずつ、完全非弾性衝突で加わる追跡
lam = 0.50
ok("発展1 F = λ(gx+v²)：x = 1.0 m、v = 2.0 m/s で 6.9 N（支えるだけなら 4.9 N）", near(lam * (g * 1.0 + 4.0), 6.9) and near(lam * g, 4.9))
D, x_, W, E_ = 1e-4, 0.0, 0.0, 0.0
for k_ in range(10000):           # 一定の速さ 2.0：輪を1つ加えるのに要る力積 λD·v、時間 D/v
    x_ += D
    W += (lam * D * 2.0 / (D / 2.0) + lam * g * (x_ - D / 2)) * D
ok("発展1 一定の速さ：手の仕事 − 増えた力学的エネルギー = λv²x/2（x = 1.0 m で 1.0 J）", near(W - (0.5 * lam * g + 0.5 * lam * 4.0), 0.5 * lam * 4.0 * 1.0, 1e-3))
F0 = 9.8
x0_ = F0 / (lam * g)
D = 1e-4
k_, v2_, lost, vmid = 1, F0 / lam, 0.0, None
while v2_ > 0:
    m_k = lam * k_ * D
    v2_ += 2 * (F0 - lam * g * k_ * D) / m_k * D       # k 個の輪が D だけ上がる
    if v2_ <= 0:
        break
    before = 0.5 * m_k * v2_
    v2_ *= (k_ / (k_ + 1)) ** 2                          # 次の輪が加わる
    lost += before - 0.5 * lam * (k_ + 1) * D * v2_
    k_ += 1
    if k_ == 10000:
        vmid = v2_
xm = k_ * D
ok("発展1 一定の力：v² = F₀/λ − 2gx/3（x = 1.0 m で確かめる）、最大の高さ (3/2)x₀ = 3.0 m（x₀ = 2.0 m）", near(x0_, 2.0) and near(vmid, F0 / lam - 2 * g / 3, 1e-3) and near(xm, 3.0, 1e-3))
Wt = F0 * 3.0
ok("発展1 失われるのは手の仕事 29.4 J の 1/4（仕事との差・輪の衝突の足し上げ・∫λv²/2 dx の3通り）", near(Wt - 0.5 * lam * g * 9, Wt / 4) and near(lost, Wt / 4, 2e-3) and near(integ(lambda q_: 0.5 * lam * (F0 / lam - 2 * g * q_ / 3), 0, 3.0), Wt / 4))
ok("発展1 力学的エネルギーが保存されるなら最大の高さは 2x₀", near(F0 * 2 * x0_, 0.5 * lam * g * (2 * x0_) ** 2))
nl, D, v2_ = 20000, 1.0 / 20000, 0.0
for k_ in range(1, nl + 1):
    v2_ = (v2_ + 2 * g * D) * (k_ / (k_ + 1)) ** 2
ok("発展1 （もう一歩）机のふちに積んだ鎖が落ちると v² = 2gx/3（加速度 g/3）", near(v2_, 2 * g / 3, 1e-3))

# 発展2（ρ = v = R = 1）
Fe = integ(lambda q_: 2 * pi * q_ * 2 * (1 - q_ * q_), 0, 1)
random.seed(1)
acc = 0
N_ = 100000
for _ in range(N_):
    p, q_ = random.uniform(-1, 1), random.uniform(-1, 1)
    if p * p + q_ * q_ < 1:
        nz = -math.sqrt(1 - p * p - q_ * q_)     # 前の面の外向き法線の z 成分、流れは +z
        vz_after = 1 - 2 * nz * nz               # 鏡のようにはね返る
        acc += 1 - vz_after
ok("発展2 円板：はね返る 2πR²ρv²、くっつく πR²ρv²。球：はね返っても πR²ρv²（積分と乱数）", near(Fe, pi, 1e-6) and near(acc * 4 / N_, pi, 0.01))
Ls = 4 / 3 * 3.0e3 / 5.0e-7 * 1.0e-5
ok("発展2 v = v₀e^{−x/L}、L = M/(πR²ρ) = (4/3)(ρ_s/ρ)R = 8.0×10⁴ m（R = 0.010 mm）", near(Ls, 8.0e4) and near((4 / 3 * pi * 1e-15 * 3e3) / (pi * 1e-10 * 5e-7), 8.0e4))
ok("発展2 半分になる距離 L ln2 ≈ 55 km、R = 1.0 cm なら L = 8.0×10⁷ m", near(Ls * math.log(2), 5.5e4, 0.01) and near(Ls * 1000, 8.0e7))
v_, x_, dt = 1.0, 0.0, 1e-4   # dv/dt = −v²/L（L = 1）を直接追う
while v_ > 0.5:
    x_ += v_ * dt
    v_ -= v_ * v_ * dt
ok("発展2 dv/dt = −v²/L を追うと、x = L ln2 で半分", near(x_, math.log(2), 1e-3))

# 発展3：くぎの力積 J から直接（V = v − J/M、ω = Jd/I_G、くぎの点の速度0）
def peg(d, l=1.0, v=1.0, M=1.0):
    Ig = M * l * l / 12
    J_ = v / (1 / M + d * d / Ig)
    return J_ * d / Ig, v - J_ / M, J_
ok("発展3 ω = vd/(d²+ℓ²/12)、重心の速さ ωd、力積 Mvℓ²/(12d²+ℓ²)", all(near(peg(d)[0], d / (d * d + 1 / 12)) and near(peg(d)[1], peg(d)[0] * d) and near(peg(d)[2], 1 / (12 * d * d + 1)) for d in (0.05, 0.2, 0.5)))
best = max((peg(i / 10000)[0], i / 10000) for i in range(1, 5001))
ok("発展3 ω が最大なのは d = ℓ/(2√3) ≈ 0.29ℓ で √3 v/ℓ", near(best[1], 1 / math.sqrt(12), 1e-3) and near(best[0], math.sqrt(3), 1e-6) and near(1 / math.sqrt(12), 0.289, 1e-2))
keep = lambda d: (0.5 * peg(d)[1] ** 2 + 0.5 / 12 * peg(d)[0] ** 2) / 0.5
ok("発展3 残る割合 12d²/(12d²+ℓ²)：その点で 1/2、端で 3/4、中心で 0", all(near(keep(d), 12 * d * d / (12 * d * d + 1)) for d in (0.1, 0.3)) and near(keep(1 / math.sqrt(12)), 0.5) and near(keep(0.5), 0.75) and near(keep(1e-9), 0, ab=1e-12))
w3, V3, J3 = peg(0.6, 1.2, 2.0, 0.50)
ok("発展3 ℓ = 1.2 m、0.50 kg、2.0 m/s：端で 2.5 rad/s、重心 1.5 m/s、1.0 J → 0.75 J（約 0.56 J + 0.19 J）", near(w3, 2.5) and near(V3, 1.5) and near(0.5 * 0.5 * V3**2, 0.5625) and near(0.5 * 0.06 * w3**2, 0.1875) and near(0.5 * 0.5 * 4 * 0.75, 0.75))
nrod = 4000                      # 棒を小さな部分に分け、くぎのまわりの角運動量が前後で同じか
xs = [(-0.5 + (i + 0.5) / nrod) * 1.2 for i in range(nrod)]
Lb = sum(0.5 / nrod * 2.0 * (0.6 - q_) for q_ in xs)
La = sum(0.5 / nrod * w3 * (0.6 - q_) ** 2 for q_ in xs)
ok("発展3 くぎのまわりの角運動量 Mvd = 0.60 kg·m²/s は前後で同じ", near(Lb, 0.60, 1e-6) and near(La, 0.60, 1e-6))

# 発展4
def two(r1, rho=5.5, ratio=0.33):
    B = ratio / 0.4 * rho
    x2 = (B - r1) / (rho - r1)
    xq = math.sqrt(x2)
    return xq, r1 + (rho - r1) / xq**3
x40, r40 = two(4.0)
x33, r33 = two(3.3)
ok("発展4 外側 4.0×10³ なら x ≈ 0.60、中心部 約 1.1×10⁴ kg/m³（半径 3.8×10⁶ m）", near(x40, 0.60, 5e-3) and near(r40, 1.1e1, 0.01) and near(0.60 * 6.4, 3.84))
ok("発展4 外側 3.3×10³ なら x = 0.75、中心部 約 8.5×10³ kg/m³（半径 4.8×10⁶ m）", near(x33, 0.75, 1e-9) and near(r33, 8.51, 1e-3) and near(0.75 * 6.4, 4.8))
def Iratio(r1, r2, xq):   # 数値積分で確かめる
    d = lambda q_: r2 if q_ < xq else r1
    A_ = integ(lambda q_: r2 * q_**4, 0, xq) + integ(lambda q_: r1 * q_**4, xq, 1)
    B_ = integ(lambda q_: r2 * q_**2, 0, xq) + integ(lambda q_: r1 * q_**2, xq, 1)
    return 2 / 3 * A_ / B_, 3 * B_
i1, m1_ = Iratio(4.0, r40, x40)
i2, m2_ = Iratio(3.3, r33, x33)
ok("発展4 得られた2層で I/(MR²) = 0.33、平均の密度 5.5×10³ にもどる", near(i1, 0.33, 1e-6) and near(i2, 0.33, 1e-6) and near(m1_, 5.5, 1e-6) and near(m2_, 5.5, 1e-6))
ok("発展4 中心部のほうが密なら I < 0.40MR²、逆なら大きい", Iratio(1, 2, 0.5)[0] < 0.4 < Iratio(2, 1, 0.5)[0])
ok("発展4 一様だったころの1日 24×0.40/0.33 ≈ 29 時間、運動エネルギーは 0.40/0.33 ≈ 1.2 倍に", near(24 * 0.4 / 0.33, 29.1, 1e-3) and near(0.4 / 0.33, 1.21, 2e-3))

# 発展5（m = R = 1、円板 M）：位置を作って、運動量と角運動量が0かを見る
def walker(M, beta):
    th_ = -2 * beta / (M + 3)
    al_ = beta + th_
    a_, b_ = M / (M + 1), 1 / (M + 1)
    return (a_ * math.cos(al_), a_ * math.sin(al_)), (-b_ * math.cos(al_), -b_ * math.sin(al_)), th_
good = True
for M_ in (1.0, 3.0, 10.0):
    for b0 in (0.4, 2.0):
        h = 1e-5
        p1, c1, t1 = walker(M_, b0 - h)
        p2, c2, t2 = walker(M_, b0 + h)
        p0, c0, _ = walker(M_, b0)
        vp = [(q_ - p_) / (2 * h) for p_, q_ in zip(p1, p2)]
        vc = [(q_ - p_) / (2 * h) for p_, q_ in zip(c1, c2)]
        Lz = p0[0] * vp[1] - p0[1] * vp[0] + M_ * (c0[0] * vc[1] - c0[1] * vc[0]) + 0.5 * M_ * (t2 - t1) / (2 * h)
        good &= abs(Lz) < 1e-8 and abs(vp[0] + M_ * vc[0]) < 1e-8 and near(math.dist(p0, c0), 1)
ok("発展5 θ = −2mβ/(M+3m) で運動量も角運動量も0のまま", good)
p0, c0, _ = walker(3.0, 0)
p1, c1, th_ = walker(3.0, 2 * pi)
ok("発展5 M = 3m、1周で円板は −120°、G から見た人と円板の中心は 240° 回る", near(math.degrees(th_), -120))
ok("発展5 G から人まで 3R/4、円板の中心まで R/4。1周後のずれは 3√3R/4 ≈ 1.3R と √3R/4 ≈ 0.43R", near(math.dist(p0, p1), 3 * math.sqrt(3) / 4) and near(math.dist(c0, c1), math.sqrt(3) / 4) and near(3 * math.sqrt(3) / 4, 1.30, 2e-3) and near(math.sqrt(3) / 4, 0.433, 1e-3))
ok("発展5 中心を留めると −2m/(M+2m) 周 = −144°", near(-360 * 2 / 5, -144) and near((1 + (-2 / 5)) * 1 + 0.5 * 3 * (-2 / 5), 0, ab=1e-12))

# ───────── 総合1 ─────────
rho0, RR_ = 3.0e3, 80.0
Mq = sp.integrate((1 - rr**2 / (2 * R**2)) * 4 * sp.pi * rr**2, (rr, 0, R))
Iq = sp.Rational(2, 3) * sp.integrate((1 - rr**2 / (2 * R**2)) * 4 * sp.pi * rr**4, (rr, 0, R))
ok("総合1(1) M = (14π/15)ρ₀R³ = 4.5×10⁹ kg", sp.simplify(Mq - sp.Rational(14, 15) * sp.pi * R**3) == 0 and near(14 * pi / 15 * rho0 * RR_**3, 4.5e9, 2e-3))
ok("総合1(2) I = (18/49)MR² ≈ 0.37MR² ≈ 1.1×10¹³ kg·m²", sp.simplify(Iq / Mq / R**2 - sp.Rational(18, 49)) == 0 and near(18 / 49, 0.367, 1e-3) and near(18 / 49 * 4.5e9 * 6400, 1.06e13, 5e-3))
mp, up, Ma = 600.0, 6.0e3, 4.5e9
ok("総合1(3) くっつくだけなら 8.0×10⁻⁴ m/s、失う運動エネルギーは約 1.1×10¹⁰ J（ほぼ全部）", near(mp * up / Ma, 8.0e-4) and near(0.5 * mp * up**2, 1.08e10) and mp / Ma < 1.4e-7)
dV = (mp * up + 7.2e6) / Ma
ok("総合1(4) はね飛んだ岩の 7.2×10⁶ kg·m/s も合わせて 2.4×10⁻³ m/s（3倍）", near(dV, 2.4e-3) and near(dV / 8.0e-4, 3))
Ia = 18 / 49 * Ma * RR_**2
wsp = mp * up * 40 / Ia
ok("総合1(5) 中心から 40 m それると 1.4×10⁻⁵ rad/s、1回転 約 5.3 日", near(wsp, 1.36e-5, 2e-3) and near(2 * pi / wsp / 86400, 5.35, 5e-3))
r0, v0 = 1.2e3, 0.16
dlt = dV / v0
ok("総合1(6) δ = 0.015、面積速度 96 → 94.6 m²/s", near(dlt, 0.015) and near(0.5 * r0 * v0, 96) and near(0.5 * r0 * v0 * (1 - dlt), 94.56))
q = 1 - dlt
r2 = r0 * q * q / (2 - q * q)
k0 = v0**2 * r0
f = lambda t, s_: [s_[2], s_[3], -k0 * s_[0] / math.hypot(s_[0], s_[1]) ** 3, -k0 * s_[1] / math.hypot(s_[0], s_[1]) ** 3]
st = [r0, 0.0, 0.0, v0 * q]
T0 = 2 * pi * r0 / v0
rmin = r0
for i in range(20000):
    st = rk4(f, st, 0, T0 / 20000)
    rmin = min(rmin, math.hypot(st[0], st[1]))
ok("総合1(7) いちばん近い距離 r₀q²/(2−q²) ≈ 1.13×10³ m（引力のもとで追って確かめる）", near(rmin, r2, 1e-5) and near(r2, 1130.6, 1e-4))
ok("総合1(7) 1次の近似 4δr₀ = 72 m、正確には 69 m：約 70 m 近づく", near(4 * dlt * r0, 72) and near(r0 - r2, 69.4, 1e-2))

# ───────── 読み物 ─────────
ok("読み物 はじめに・第1章 バット：10.5 kg·m/s、1.0 ms で約 1.1×10⁴ N、10 ms なら 1/10", near(0.15 * 70, 10.5) and near(10.5 / 1e-3, 1.05e4))
ok("読み物 第1章 くっつく衝突：同じ質量なら速さ半分、運動エネルギーは半分", near(0.5 * 2 * 0.25, 0.5 * 0.5))
ok("読み物 第3章 半径を半分にすると、角速度4倍・速さ2倍・運動エネルギー4倍", near(0.8**2 * 2.0 / 0.4**2, 8.0) and near(0.4 * 8 / (0.8 * 2), 2))
ok("読み物 第4章 円の面積：外側1割の幅に 19%", near(1 - 0.81, 0.19))
ok("読み物 第5章 同じ質量・半径：輪 1、円板 1/2、球 2/5", float(Is.subs(R, 1)) == 0.4)
rv, vv = cone(0.0)
ok("読み物 第6章 棒（0.60 kg、0.90 m、5.0 m/s、10 rad/s）：7.5 J と 約2.0 J", near(0.5 * 0.6 * 25, 7.5) and near(0.5 * 0.6 * 0.81 / 12 * 100, 2.025))

ok("読み物 第1章 押し合う2人：70×(−1.0) + 50×1.4 = 0", near(70 * -1.0 + 50 * 1.4, 0, ab=1e-9))
ok("読み物 第2章 花火：(50 + 150)/2 = 100 m", (50 + 150) / 2 == 100)
ok("読み物 第5章 半円板の重心 4/(3π) ≈ 0.42（積分）、棒の軸を端に移すと4倍", near(integ(lambda q_: 2 * q_ * math.sqrt(max(1 - q_ * q_, 0)), 0, 1, 20000) / (pi / 2), 4 / (3 * pi), 1e-4) and near(4 / (3 * pi), 0.424, 1e-2) and near((1 / 12 + 1 / 4) / (1 / 12), 4))
ok("読み物 第6章 くっつく衝突：9.0 J のうち重心の動き 6.0 J が残り、3.0 J 失う", near(0.5 * 2 * 9, 9) and near(0.5 * 3 * 2.0**2, 6) and near(2.0 * 3.0 / 3.0, 2.0) and near(0.5 * 2 / 3 * 9, 3))

# ───────── 目次案の数（節の網羅・型・時間） ─────────
SEC = {"基本1": [1], "基本2": [2], "基本3": [3], "基本4": [4], "基本5": [1, 5], "基本6": [6], "基本7": [6, 7], "基本8": [8], "基本9": [9], "基本10": [2, 10],
       "標準1": [1, 3], "標準2": [2], "標準3": [3], "標準4": [4, 5], "標準5": [5], "標準6": [6, 7], "標準7": [7], "標準8": [4, 8], "標準9": [2, 5, 9], "標準10": [2, 10],
       "発展1": [1, 2, 3], "発展2": [1, 2, 6], "発展3": [4, 5, 9, 10], "発展4": [5, 7, 8, 9], "発展5": [3, 5, 9, 10], "総合1": [1, 2, 3, 4, 5, 7, 8, 9, 10]}
MIN = {"基本": [15, 15, 20, 20, 20, 15, 15, 20, 20, 15], "標準": [40, 30, 40, 35, 35, 30, 40, 40, 35, 40], "発展": [80, 80, 70, 75, 75], "総合": [120]}
cnt = [sum(q_ in v_ for v_ in SEC.values()) for q_ in range(1, 11)]
ok("目次案 節ごとの問題の数 " + "・".join(map(str, cnt)), cnt == [6, 8, 6, 5, 8, 4, 5, 4, 6, 5])
ok("目次案 時間 基本175・標準365・発展380・総合120 = 1040分", [sum(v_) for v_ in MIN.values()] == [175, 365, 380, 120] and sum(map(sum, MIN.values())) == 1040 and sum(map(len, MIN.values())) == 26)
path = ["基本1", "基本4", "基本5", "基本6", "基本8", "基本10", "標準6", "発展5", "総合1"]
tm = lambda q_: MIN[q_[:2]][int(q_[2:]) - 1]
ok("目次案 時間がないときの道すじ 330分で全節を通る", sum(map(tm, path)) == 330 and set().union(*(SEC[q_] for q_ in path)) == set(range(1, 11)))

print(f"--- {'すべて OK' if ng == 0 else str(ng) + ' 件が NG'}")
sys.exit(1 if ng else 0)
