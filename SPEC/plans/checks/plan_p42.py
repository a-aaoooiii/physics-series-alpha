"""問題集 第42巻（/tmp/plans/p42.md）と読み物 第42巻（/tmp/plans/r42.md）の目次案に書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。式はなるべく、ねらいの道すじとは別の方法（行列を数値で作って時間発展させる、
球面の積分を数値でする、すべての場合を数える）で確かめる。"""
import itertools
import math
import sys

import numpy as np
import sympy as sp
from scipy.linalg import expm
from scipy.optimize import brentq

pi = math.pi
hbar = 1.055e-34
h = 6.63e-34
kB = 1.381e-23
muB = 9.27e-24
e = 1.60e-19
me = 9.11e-31
gp = 2.675e8  # 陽子の磁気回転比（本編 第3節）
ng = 0
rng = np.random.default_rng(42)


def check(name, cond):
    global ng
    ok = bool(cond)
    print(("OK " if ok else "NG ") + name)
    if not ok:
        ng += 1


def rel(a, b, tol=0.01):
    return abs(a - b) <= tol * abs(b)


def near(a, b, tol=1e-9):
    return np.max(np.abs(np.asarray(a) - np.asarray(b))) < tol


# ── 道具
I2 = np.eye(2, dtype=complex)
sx = np.array([[0, 1], [1, 0]], complex)
sy = np.array([[0, -1j], [1j, 0]], complex)
sz = np.array([[1, 0], [0, -1]], complex)
S3 = [sx, sy, sz]
up = np.array([1, 0], complex)
dn = np.array([0, 1], complex)


def dot(n):
    return sum(x * s for x, s in zip(n, S3))


def unit(v):
    v = np.asarray(v, float)
    return v / np.linalg.norm(v)


def chi(n):
    n = unit(n)
    th = math.acos(max(-1, min(1, n[2])))
    ph = math.atan2(n[1], n[0])
    return np.array([math.cos(th / 2), np.exp(1j * ph) * math.sin(th / 2)])


def ev(psi, op):
    return (psi.conj() @ op @ psi).real


def vec(psi):  # 1つのスピンの向き
    return np.array([ev(psi, s) for s in S3])


def rot(n, a):  # スピンの回転演算子
    return expm(-0.5j * a * dot(unit(n)))


def rotm(axis, a):
    k = unit(axis)
    K = np.array([[0, -k[2], k[1]], [k[2], 0, -k[0]], [-k[1], k[0], 0]])
    return np.eye(3) + math.sin(a) * K + (1 - math.cos(a)) * K @ K


def kr(*ops):
    out = np.array([[1]], complex)
    for o in ops:
        out = np.kron(out, o)
    return out


def kv(*vs):
    out = np.array([1], complex)
    for v in vs:
        out = np.kron(out, v)
    return out


def rnd():
    return unit(rng.normal(size=3))


sing = (kv(up, dn) - kv(dn, up)) / math.sqrt(2)
trip0 = (kv(up, dn) + kv(dn, up)) / math.sqrt(2)
SS = sum(kr(s, s) for s in S3) / 4  # S1・S2（ℏ² を単位）


def angmom(j):
    ms = np.arange(j, -j - 1, -1)
    n = len(ms)
    jp = np.zeros((n, n), complex)
    for k in range(n - 1):
        m = ms[k + 1]
        jp[k, k + 1] = math.sqrt((j - m) * (j + m + 1))
    jm = jp.conj().T
    return (jp + jm) / 2, (jp - jm) / 2j, np.diag(ms).astype(complex)


# ───────── 基本1：帯は、点の集まりだった
m, j = sp.symbols("m j")
check("基本1 Σm² = j(j+1)(2j+1)/3（j = 1/2〜5）、平均は j(j+1)/3",
      all(sum(sp.Rational(2 * k - a, 2)**2 for k in range(a + 1)) == sp.Rational(a, 2) * (sp.Rational(a, 2) + 1) * (a + 1) / 3 for a in range(1, 11)))
check("基本1 j = 1/2, 1, 3/2 の平均は 1/4, 2/3, 5/4",
      [sp.Rational(a, 2) * (sp.Rational(a, 2) + 1) / 3 for a in (1, 2, 3)] == [sp.Rational(1, 4), sp.Rational(2, 3), sp.Rational(5, 4)])
u = sp.symbols("u", real=True)
check("基本1 古典の一様な帯の2乗平均は μ²/3", sp.integrate(u**2 / 2, (u, -1, 1)) == sp.Rational(1, 3))
check("基本1 いちばん端は μ の √(j/(j+1)) 倍：1/2 で 0.577、10 で 0.953、限りなく大きいと 1",
      rel(math.sqrt(1 / 3), 0.577, 1e-3) and rel(math.sqrt(10 / 11), 0.953, 1e-3) and sp.limit(sp.sqrt(j / (j + 1)), j, sp.oo) == 1)
ok = True
for jj in (0.5, 1, 1.5, 2):
    X, Y, Z = angmom(jj)
    n = rnd()
    W = n[0] * X + n[1] * Y + n[2] * Z
    ok &= near(np.sort(np.linalg.eigvalsh(W)), np.sort(np.diag(Z).real))
    ok &= abs(np.trace(W @ W).real / len(W) - jj * (jj + 1) / 3) < 1e-9
check("基本1 磁石をどの向きに回しても、点の数も間隔も2乗平均も同じ", ok)

# ───────── 基本2：行列を見たら、矢印を読む
Hm = np.array([[5, 2 - 2j], [2 + 2j, 3]])
Am = np.array([[0, 4 - 4j], [4 + 4j, -4]])
Bm = np.array([[-4, 1 - 1j], [1 + 1j, 4]])
check("基本2 H = 4I + (2,2,1)・σ、固有値 7 と 1、トレース 8、行列式 7",
      near(Hm, 4 * I2 + dot((2, 2, 1))) and near(np.linalg.eigvalsh(Hm), (1, 7)) and rel(np.linalg.det(Hm).real, 7, 1e-9))
w7 = np.linalg.eigh(Hm)[1][:, 1]
check("基本2 7 の固有状態は向き (2,2,1)/3、↑ の確率 2/3", near(vec(w7), np.array([2, 2, 1]) / 3) and rel(abs(w7[0])**2, 2 / 3, 1e-9))
a, b = rnd(), rnd()
check("基本2 [a・σ, b・σ] = 2i(a×b)・σ、{a・σ, b・σ} = 2(a・b)I",
      near(dot(a) @ dot(b) - dot(b) @ dot(a), 2j * dot(np.cross(a, b))) and near(dot(a) @ dot(b) + dot(b) @ dot(a), 2 * (a @ b) * I2))
check("基本2 1つめは −2I + (4,4,2)・σ で H と交換、2つめは (1,1,−4)・σ で直角（反交換）。H = 7 の状態で測ると半々",
      near(Am, -2 * I2 + dot((4, 4, 2))) and near(Hm @ Am, Am @ Hm) and near(Bm, dot((1, 1, -4))) and not near(Hm @ Bm, Bm @ Hm)
      and near((Hm - 4 * I2) @ Bm + Bm @ (Hm - 4 * I2), 0) and abs(ev(w7, Bm)) < 1e-12)

# ───────── 基本3：MRI が見ている、わずかな差
B, T = 1.5, 310.0
x = gp * hbar * B / (2 * kB * T)
check("基本3 差の割合 tanh(γℏB/2k_BT) ≈ γℏB/2k_BT = 4.9×10⁻⁶", rel(math.tanh(x), x, 1e-6) and rel(x, 4.9e-6))
nH = 1.0e-6 / 0.018 * 6.02e23 * 2  # 水 1 mm³ = 1.0×10⁻⁶ kg、1 mol = 18 g
check("基本3 水 1 mm³ の陽子 6.7×10¹⁹ 個、差は 3.3×10¹⁴ 個", rel(nH, 6.7e19) and rel(nH * x, 3.3e14, 0.015))
check("基本3 そろった磁気モーメントの合計 4.7×10⁻¹² J/T", rel(3.3e14 * gp * hbar / 2, 4.7e-12))
half = rot((1, 0, 0), pi / 2)
v1 = vec(half @ up)
v2 = vec(half @ dn)
check("基本3 90° 倒すと、↑も↓も xy 面へ（向きは逆）。S_z の確率はどちらも半々", near(v1, (0, -1, 0)) and near(v2, (0, 1, 0)))
check("基本3 +y 向きの状態と ↑↓ 半々の集まり：S_z は同じ半々、S_y の平均は 1 と 0",
      abs(ev(chi((0, 1, 0)), sz)) < 1e-12 and rel(ev(chi((0, 1, 0)), sy), 1) and abs((ev(up, sy) + ev(dn, sy)) / 2) < 1e-12)

# ───────── 基本4：共鳴からずれたスピンの道すじ
ok = True
for D, amax, ang in ((0, 1, 90), (1 / math.sqrt(3), 0.75, 60), (1, 0.5, 45)):
    Om = math.hypot(D, 1)
    ts = np.linspace(0, 2 * pi / Om, 2001)
    pd = []
    for t in ts:
        ps = expm(-0.5j * t * (D * sz + sx)) @ up
        pd.append(abs(ps[1])**2)
    k = int(np.argmax(pd))
    v = vec(expm(-0.5j * (pi / Om) * (D * sz + sx)) @ up)
    al = math.radians(ang)
    ok &= abs(max(pd) - amax) < 1e-6 and abs(math.atan2(1, D) - al) < 1e-12 and near(v, (math.sin(2 * al), 0, math.cos(2 * al)))
    ok &= abs(math.sin(al)**2 - amax) < 1e-12
check("基本4 Δ = 0, ω₁/√3, ω₁：軸の角 90°, 60°, 45°、最大の確率 sin²α = 1, 3/4, 1/2、半周で (sin2α, 0, cos2α)", ok)
check("基本4 Δ = ω₁ の半周で、ちょうど +x 軸（回る座標系）", near(vec(expm(-0.5j * (pi / math.sqrt(2)) * (sz + sx)) @ up), (1, 0, 0)))
t = 0.01
check("基本4 はじめは Δ によらず (ω₁t/2)²",
      all(rel(abs((expm(-0.5j * t * (D * sz + sx)) @ up)[1])**2, (t / 2)**2, 1e-3) for D in (0, 1 / math.sqrt(3), 1)))

# ───────── 基本5：片方ずつ回しても、もつれは変わらない
C = rng.normal(size=(2, 2)) + 1j * rng.normal(size=(2, 2))
C /= np.linalg.norm(C)
A2 = rot(rnd(), 1.3)
B2 = rot(rnd(), -2.1)
new = (kr(A2, B2) @ C.reshape(4)).reshape(2, 2)
check("基本5 (A⊗B) で係数の表は A C B^T、|det| は変わらない", near(new, A2 @ C @ B2.T) and abs(abs(np.linalg.det(new)) - abs(np.linalg.det(C))) < 1e-12)
check("基本5 1重項の |det| = 1/2、|1,0⟩ も 1/2、|↑↓⟩ は 0",
      all(abs(abs(np.linalg.det(v.reshape(2, 2))) - d) < 1e-12 for v, d in ((sing, 0.5), (trip0, 0.5), (kv(up, dn), 0))))
check("基本5 粒子1だけを z 軸まわりに 180° 回すと、1重項は |1,0⟩（位相を除く）", abs(abs(trip0.conj() @ kr(rot((0, 0, 1), pi), I2) @ sing) - 1) < 1e-12)

# ───────── 基本6：1重項である確率
Ps = np.outer(sing, sing.conj())
check("基本6 1/4 − S1・S2/ℏ² = 1重項への射影", near(np.eye(4) / 4 - SS, Ps))
ok = True
for _ in range(20):
    a, b = rnd(), rnd()
    ok &= abs(ev(kv(chi(a), chi(b)), Ps) - (1 - a @ b) / 4) < 1e-12
check("基本6 χ_a⊗χ_b の 1重項の確率 (1 − a・b)/4（同じ向き 0、直角 1/4、反対 1/2）", ok)
th = sp.symbols("theta")
check("基本6 でたらめな向きの平均 1/4", sp.integrate((1 - sp.cos(th)) / 4 * sp.sin(th) / 2, (th, 0, sp.pi)) == sp.Rational(1, 4))

# ───────── 基本7：どこでも同じ濃さ、向きは2倍の角
def Y1(mm, t, p):
    if mm == 0:
        return math.sqrt(3 / (4 * pi)) * math.cos(t)
    return -mm * math.sqrt(3 / (8 * pi)) * math.sin(t) * np.exp(1j * mm * p)


ok = True
for _ in range(20):
    t, p = math.acos(rng.uniform(-1, 1)), rng.uniform(0, 2 * pi)
    s = np.array([-math.sqrt(1 / 3) * Y1(0, t, p), math.sqrt(2 / 3) * Y1(1, t, p)])
    ok &= near(s, -np.array([math.cos(t), math.sin(t) * np.exp(1j * p)]) / math.sqrt(4 * pi))
    d = (abs(s)**2).sum()
    ok &= abs(d - 1 / (4 * pi)) < 1e-12
    r = np.array([math.sin(t) * math.cos(p), math.sin(t) * math.sin(p), math.cos(t)])
    v = vec(s / math.sqrt(d))
    ok &= near(v, (math.sin(2 * t) * math.cos(p), math.sin(2 * t) * math.sin(p), math.cos(2 * t))) and near(v, 2 * r[2] * r - np.array([0, 0, 1]))
check("基本7 |1/2,1/2⟩ の位置 (θ,φ) の状態は −(cosθ↑+e^{iφ}sinθ↓)/√4π、向きは角 2θ（= z 軸を r のまわりに 180° 回した向き）", ok)
check("基本7 向きの平均 ⟨cos2θ⟩ = −1/3（↑ 1/3、↓ 2/3 と同じ）", sp.integrate(sp.cos(2 * th) * sp.sin(th) / 2, (th, 0, sp.pi)) == -sp.Rational(1, 3) and sp.Rational(1, 3) - sp.Rational(2, 3) == -sp.Rational(1, 3))
check("基本7 xz 面の θ = 0, 45, 90, 135, 180° の向き：上、外、下、内、上",
      near([(math.sin(2 * a), math.cos(2 * a)) for a in np.radians([0, 45, 90, 135, 180])], [(0, 1), (1, 0), (0, -1), (-1, 0), (0, 1)]))

# ───────── 基本8：起こらないはずのことが、12回に1回
H3 = (kv(up, up) + kv(up, dn) + kv(dn, up)) / math.sqrt(3)
pl, mi = (up + dn) / math.sqrt(2), (up - dn) / math.sqrt(2)
pr = lambda a, b, s: abs(kv(a, b).conj() @ s)**2
check("基本8 z と z で ↓↓ は 0、x で − のとき相手の z は必ず ↓（− と ↑ の組の確率 0、− の確率 1/6）",
      pr(dn, dn, H3) < 1e-15 and pr(mi, up, H3) < 1e-15 and pr(up, mi, H3) < 1e-15 and rel(pr(mi, up, H3) + pr(mi, dn, H3), 1 / 6, 1e-9))
check("基本8 x と x で (−,−) の確率は 1/12", rel(pr(mi, mi, H3), 1 / 12, 1e-9))
cnt = [w for w in itertools.product((1, -1), repeat=4)  # (z1, x1, z2, x2)
       if not (w[0] == -1 and w[2] == -1) and not (w[1] == -1 and w[2] == 1) and not (w[3] == -1 and w[0] == 1)]
check("基本8 3つの「確率0」を守る指示書に、x1 = x2 = − のものはない（許される指示書は 5 通り）", all(not (w[1] == -1 and w[3] == -1) for w in cnt) and len(cnt) == 5)

# ───────── 標準1：電子のビーム
X, Y, Z, B0s, Bp, v = sp.symbols("x y z B_0 B' v", real=True)
Bf = sp.Matrix([-Bp * X, 0, B0s + Bp * Z])
F = sp.Matrix([0, v, 0]).cross(Bf)
check("標準1 B = (−B'x, 0, B₀+B'z) は発散 0。電子の力 −e v×B の z 成分は −e v B' x、x 成分は −e v B_z",
      sum(sp.diff(Bf[k], q) for k, q in enumerate((X, Y, Z))) == 0 and sp.simplify(-F[2] + v * Bp * X) == 0 and sp.simplify(-F[0] + v * Bf[2]) == 0)
ve = 5.9e6
x0 = muB / (e * ve)
check("標準1 x₀ = μ_B/(ev) = ℏ/(2m_e v) = λ/(4π) = 9.8 pm（100 eV、v = 5.9×10⁶ m/s、λ = 0.12 nm）",
      rel(x0, hbar / (2 * me * ve), 0.01) and rel(h / (me * ve) / (4 * pi), x0, 0.01) and rel(x0, 9.8e-12) and rel(h / (me * ve), 0.12e-9, 0.03)
      and rel(math.sqrt(2 * 100 * e / me), ve, 0.01))
check("標準1 幅 x₀ なら運動量のばらつき ℏ/(2x₀) = m_e v（進む運動量と同じ）", rel(hbar / (2 * x0), me * ve, 0.01))
x0i = muB / (e * 500)
Mi = 1.79e-25
check("標準1 同じ電荷のイオン（v = 500 m/s）では x₀ = 0.12 µm、ばらつきは進む運動量の m_e/M = 5.1×10⁻⁶ 倍",
      rel(x0i, 0.12e-6, 0.04) and rel(hbar / (2 * x0i) / (Mi * 500), me / Mi, 0.01) and rel(me / Mi, 5.1e-6))

check("標準1 x₀ = 9.8 pm は原子の大きさ（0.1 nm の程度）の約 1/10", rel(1e-10 / x0, 10, 0.05))

# ───────── 標準2：90° を2回続けると、何度の回転か
ok = True
for _ in range(20):
    a, b, al, be = rnd(), rnd(), rng.uniform(0, 3), rng.uniform(0, 3)
    U = rot(b, be) @ rot(a, al)
    c0 = math.cos(al / 2) * math.cos(be / 2) - math.sin(al / 2) * math.sin(be / 2) * (a @ b)
    c1 = math.sin(al / 2) * math.cos(be / 2) * a + math.cos(al / 2) * math.sin(be / 2) * b + math.sin(al / 2) * math.sin(be / 2) * np.cross(b, a)
    ok &= near(U, c0 * I2 - 1j * dot(c1)) and abs(c0**2 + c1 @ c1 - 1) < 1e-12
check("標準2 2回の回転をまとめる式（cos(γ/2) と sin(γ/2) n）", ok)
ex_, ey_, ez_ = np.eye(3)
Uxy = rot(ey_, pi / 2) @ rot(ex_, pi / 2)
Uyx = rot(ex_, pi / 2) @ rot(ey_, pi / 2)
check("標準2 x→y の順は (1,1,−1)/√3 のまわりに 120°、y→x の順は (1,1,1)/√3 のまわりに 120°",
      near(Uxy, rot((1, 1, -1), 2 * pi / 3)) and near(Uyx, rot((1, 1, 1), 2 * pi / 3)))
check("標準2 +z の行き先は −y と +x（ベクトルの回転でも同じ）",
      near(vec(Uxy @ up), (0, -1, 0)) and near(vec(Uyx @ up), (1, 0, 0)) and near(rotm(ey_, pi / 2) @ rotm(ex_, pi / 2), rotm((1, 1, -1), 2 * pi / 3))
      and near(rotm((1, 1, -1), 2 * pi / 3) @ ez_, (0, -1, 0)))
check("標準2 3回くり返すと矢印は元に戻り、状態は −1 倍。6回で +1", near(np.linalg.matrix_power(Uxy, 3), -I2) and near(np.linalg.matrix_power(Uxy, 6), I2)
      and near(np.linalg.matrix_power(rotm((1, 1, -1), 2 * pi / 3), 3), np.eye(3)))

# ───────── 標準3：2つの井戸（↑ = 左、↓ = 右。H = E₀ + εσz − Δσx、Δ = 1、ℏ = 1）
ok = True
for eps in (0, 1, math.sqrt(3)):
    H = eps * sz - sx
    W = math.hypot(eps, 1)
    for t in np.linspace(0, 5, 23):
        ps = expm(-1j * H * t) @ up
        PR = abs(ps[1])**2
        ok &= abs(PR - math.sin(W * t)**2 / W**2) < 1e-10
        dP = (abs((expm(-1j * H * (t + 1e-5)) @ up)[1])**2 - abs((expm(-1j * H * (t - 1e-5)) @ up)[1])**2) / 2e-5
        ok &= abs(dP - ev(ps, sy)) < 1e-6
        ok &= abs(eps * ev(ps, sz) - ev(ps, sx) - eps) < 1e-10
check("標準3 P_R = Δ²/(Δ²+ε²) sin²(√(Δ²+ε²)t/ℏ)、dP_R/dt = (Δ/ℏ)⟨σ_y⟩、ε⟨σz⟩ − Δ⟨σx⟩ = ε（エネルギーの保存）", ok)
check("標準3 最大は ε = Δ で 1/2、√3Δ で 1/4。いちばん低い状態の P_R は ε = Δ で 0.85", 1 / (1 + 1) == 0.5 and rel(1 / (1 + 3), 0.25) and rel((1 + 1 / math.sqrt(2)) / 2, 0.85, 0.005)
      and rel(abs(np.linalg.eigh(sz - sx)[1][1, 0])**2, 0.854, 1e-3))

# ───────── 標準4：散らばった向きを、もう一度そろえる（ω₁ ≫ |δ| の短いパルス）
sig, TT = 1.0, 4.0
ds = rng.normal(size=400000) * sig


v0 = rotm((1, 0, 0), pi / 2) @ np.array([0, 0, 1.0])
check("標準4 はじめの 90° パルスで −y 向き。t のあと (sinδt, −cosδt, 0)",
      near(v0, (0, -1, 0)) and near(rotm((0, 0, 1), 0.7) @ v0, (math.sin(0.7), -math.cos(0.7), 0)))
d = 0.37
seq = rotm((0, 0, 1), d * TT) @ rotm((1, 0, 0), pi) @ rotm((0, 0, 1), d * TT) @ v0
check("標準4 T で x 軸まわりに 180°、さらに T で、δ によらず +y にそろう", near(seq, (0, 1, 0)))
check("標準4 δ がガウス分布なら ⟨σ_y⟩ = −e^{−σ²t²/2}（t = 1 と 2 で数値と一致）",
      all(abs(np.mean(-np.cos(ds * t)) + math.exp(-t * t / 2)) < 5e-3 for t in (1.0, 2.0)))
t2 = 1.3
check("標準4 パルスのあとの平均は e^{−σ²(t−2T)²/2}", abs(np.mean(np.cos(ds * TT - ds * (2 * TT - t2 - TT))) - math.exp(-t2**2 / 2)) < 5e-3)
sr = 2 * pi * 42.58e6 * 1.5 * 1.0e-6
check("標準4 1.5 T で 100万分の1のばらつき：σ = 4.0×10² rad/s、1/σ = 2.5 ms、T = 10 ms で e^{−8} = 3.4×10⁻⁴",
      rel(sr, 4.0e2) and rel(1 / sr, 2.5e-3) and rel(math.exp(-(4.0e2 * 10e-3)**2 / 2), 3.4e-4, 0.02))

# ───────── 標準5：1回転したスピンは、元に戻っていない
ok = True
for _ in range(20):
    s, n, al, be = rnd(), rnd(), rng.uniform(0, 12), rng.uniform(0, 6)
    U = rot(n, al)
    full = kv(np.array([1, 0]), chi(s)) / math.sqrt(2) + np.exp(1j * be) * kv(np.array([0, 1]), U @ chi(s)) / math.sqrt(2)
    outp = kr(np.outer(pl, pl.conj()), I2) @ full
    PP = np.linalg.norm(outp)**2
    w = chi(s).conj() @ U @ chi(s)
    ok &= abs(w - (math.cos(al / 2) - 1j * math.sin(al / 2) * (n @ s))) < 1e-12
    ok &= abs(PP - 0.5 * (1 + (np.exp(1j * be) * w).real)) < 1e-12
    detC = np.linalg.det(full.reshape(2, 2))
    ok &= abs(4 * abs(detC)**2 - (1 - abs(w)**2)) < 1e-12
check("標準5 P = (1 + Re(e^{iβ}⟨U⟩))/2、⟨U⟩ = cos(α/2) − i sin(α/2) n・s", ok)
check("標準5 β = 0 なら P = cos²(α/4)：α = 2π で 0、4π で 1（くり返しは 4π）", abs(math.cos(2 * pi / 4)) < 1e-12 and math.cos(pi)**2 == 1 and abs(0.5 * (1 + math.cos(1.1 / 2)) - math.cos(1.1 / 4)**2) < 1e-12)
Pout = lambda s, n, al, be: 0.5 * (1 + (np.exp(1j * be) * (chi(s).conj() @ rot(n, al) @ chi(s))).real)
detp = lambda s, n, al: abs(np.linalg.det(np.array([chi(s), rot(n, al) @ chi(s)]) / math.sqrt(2)))
check("標準5 α = π で n ⊥ s なら、β によらず 1/2（縞が消え、積の形に書けない：|det| = 1/2）。n ∥ s なら (1 + sinβ)/2 で縞は残る（|det| = 0）",
      all(abs(Pout((1, 0, 0), (0, 0, 1), pi, be) - 0.5) < 1e-12 and abs(Pout((0, 0, 1), (0, 0, 1), pi, be) - (1 + math.sin(be)) / 2) < 1e-12 for be in (0, 0.7, 2.0))
      and abs(detp((1, 0, 0), (0, 0, 1), pi) - 0.5) < 1e-12 and detp((0, 0, 1), (0, 0, 1), pi) < 1e-12)
gn = 1.83e8
Bn = 2 * pi * 2000 / (gn * 0.020)
check("標準5 速さ 2000 m/s の中性子を長さ 2.0 cm で1回転させる磁場 3.4 mT", rel(Bn, 3.4e-3, 0.015))

# ───────── 標準6：もつれは、分け方で決まる（m = ω = ℏ = 1、k = 4）
x1, x2, y1, y2 = sp.symbols("x1 x2 y1 y2", real=True)
w, w2, k_, M_ = sp.symbols("omega omega2 k m", positive=True)
Xc, Yc = (x1 + x2) / sp.sqrt(2), (x1 - x2) / sp.sqrt(2)
check("標準6 ω² (x1²+x2²)/2 + k(x1−x2)²/2（m = 1）= ω²X²/2 + (ω²+2k)Y²/2",
      sp.expand(w**2 * (x1**2 + x2**2) / 2 + k_ * (x1 - x2)**2 / 2 - w**2 * Xc**2 / 2 - (w**2 + 2 * k_) * Yc**2 / 2) == 0)
expo = lambda a, b: -(w * ((a + b)**2 / 2) + w2 * ((a - b)**2 / 2)) / 2
cross = sp.simplify(expo(x1, x2) + expo(y1, y2) - expo(x1, y2) - expo(y1, x2))
check("標準6 積の形の条件 ψ(a,b)ψ(a',b') = ψ(a,b')ψ(a',b) は、ω' = ω（k = 0）のときだけ成り立つ",
      sp.simplify(cross - (w2 - w) * (x1 - y1) * (x2 - y2) / 2) == 0)
q = sp.expand(2 * expo(x1, x2).subs(w2, 3 * w))
check("標準6 ω' = 3ω（k = 4mω²）：|ψ|² の指数は −2ω(x1 − x2/2)² + …、中心 b/2、ばらつきの2乗 ℏ/(4mω)",
      sp.simplify(sp.diff(q + 2 * w * (x1 - x2 / 2)**2, x1)) == 0)
var0 = sp.Rational(1, 2) * (sp.Rational(1, 2) + sp.Rational(1, 6))
cov = sp.Rational(1, 2) * (sp.Rational(1, 2) - sp.Rational(1, 6))
check("標準6 測る前のばらつきの2乗 ℏ/(3mω)、相関係数 1/2、1 − r² = 3/4 = (1/4)/(1/3)",
      var0 == sp.Rational(1, 3) and cov / var0 == sp.Rational(1, 2) and 1 - (cov / var0)**2 == sp.Rational(1, 4) / var0)

# ───────── 標準7：環に結んだスピン


def SSn(n, i, jx):
    tot = 0
    for s in S3:
        ops = [I2] * n
        ops[i] = s
        ops[jx] = s
        tot = tot + kr(*ops) / 4
    return tot


H3r = SSn(3, 0, 1) + SSn(3, 1, 2) + SSn(3, 2, 0)
check("標準7 3つの環：−3/4 が4つ、+3/4 が4つ（Aℏ² を単位）", near(np.linalg.eigvalsh(H3r), [-0.75] * 4 + [0.75] * 4))


def pair(n, i, jx, rest):  # (i,j) が1重項、残りは rest の向き
    out = np.zeros(2**n, complex)
    for (a, b, s) in ((0, 1, 1), (1, 0, -1)):
        bits = [None] * n
        bits[i], bits[jx] = a, b
        for kk, r in rest.items():
            bits[kk] = r
        out[int("".join(map(str, bits)), 2)] += s / math.sqrt(2)
    return out


a, b, c = pair(3, 0, 1, {2: 0}), pair(3, 1, 2, {0: 0}), pair(3, 2, 0, {1: 0})
check("標準7 どの2つを1重項にしても −3/4 の固有状態で、3つの組の和は0（独立なのは2つ）",
      all(near(H3r @ s, -0.75 * s) for s in (a, b, c)) and near(a + b + c, 0) and np.linalg.matrix_rank(np.array([a, b, c]), tol=1e-9) == 2)
check("標準7 3つの矢印（長さの2乗 3/4）の和が0のときの古典の値 −9/8 には届かない。となりどうしは平均 −1/4 ずつ", -9 / 8 < -3 / 4 and -0.75 / 3 == -0.25)
H4 = SSn(4, 0, 1) + SSn(4, 1, 2) + SSn(4, 2, 3) + SSn(4, 3, 0)
s4 = np.kron(sing, sing)
check("標準7 4つの環：いちばん低いのは −2（1つだけ）。1重項の組を2つ並べた状態の平均は −3/2 で、固有状態ではない",
      abs(np.linalg.eigvalsh(H4)[0] + 2) < 1e-9 and np.linalg.eigvalsh(H4)[1] > -1.01 and abs(ev(s4, H4) + 1.5) < 1e-12 and not near(H4 @ s4, -1.5 * s4)
      and near(np.linalg.eigvalsh(H4), sorted([(S * (S + 1) - p * (p + 1) - r * (r + 1)) / 2 for p in (0, 1) for r in (0, 1) for S in range(abs(p - r), p + r + 1) for _ in range(2 * S + 1)])))

check("標準7 E = (S² − 9/4)/2：S² = 0 なら −9/8、許される最小の S² = 3/4 で −3/4。2つなら S² = 0 が作れて −3/4",
      (0 - 9 / 4) / 2 == -9 / 8 and (3 / 4 - 9 / 4) / 2 == -3 / 4 and (0 - 6 / 4) / 2 == -3 / 4)

# ───────── 標準8：l がいくつでも、一度に求める
ok = True
for l in (1, 2, 3, 5):
    Lx, Ly, Lz = angmom(l)
    Jz = kr(Lz, I2) + kr(np.eye(2 * l + 1), sz / 2)
    LS = sum(np.kron(L, s / 2) for L, s in zip((Lx, Ly, Lz), S3))
    for M in np.arange(-l + 0.5, l, 1):
        iu = int(round(l - (M - 0.5))) * 2  # |M−1/2⟩↑
        idn = int(round(l - (M + 0.5))) * 2 + 1  # |M+1/2⟩↓
        blk = LS[np.ix_([iu, idn], [iu, idn])]
        ct = M / (l + 0.5)
        st = math.sqrt(1 - ct**2)
        ok &= near(blk, -0.25 * I2 + 0.5 * (l + 0.5) * np.array([[ct, st], [st, -ct]]))
        vp = np.array([math.sqrt((1 + ct) / 2), math.sqrt((1 - ct) / 2)])
        vm = np.array([-vp[1], vp[0]])
        ok &= near(blk @ vp, 0.5 * l * vp) and near(blk @ vm, -0.5 * (l + 1) * vm)
        ok &= abs(vp[0]**2 - (l + 0.5 + M) / (2 * l + 1)) < 1e-12
        ok &= abs((vp[0]**2 - vp[1]**2) / 2 - M / (2 * l + 1)) < 1e-12
check("標準8 M のブロックは −ℏ²/4 + (ℏ²/2)(l+1/2)(c・σ)、cosθ = M/(l+1/2)。固有値 lℏ²/2、−(l+1)ℏ²/2、係数は cos(θ/2)、sin(θ/2)、⟨S_z⟩ = ±Mℏ/(2l+1)", ok)
check("標準8 l = 1、M = 1/2：cosθ = 1/3、cos²(θ/2) = 2/3（図6.1 の √(2/3)）。l = 2、M = 1/2：3/5 と 2/5", rel((1 + 1 / 3) / 2, 2 / 3, 1e-12) and rel((2.5 + 0.5) / 5, 3 / 5, 1e-12))

check("標準8 l が大きい極限で、L と同じ向きのスピンの cos²(θ/2)（cosθ = M/l）に近づく（l = 200、M = 100.5）", rel((1 + 100.5 / 200.5) / 2, math.cos(math.acos(100.5 / 200) / 2)**2, 2e-3))

# ───────── 標準9：3つのスピンなら、たった1回で決着がつく
G = (kv(up, up, up) - kv(dn, dn, dn)) / math.sqrt(2)
check("標準9 σxσyσy、σyσxσy、σyσyσx の値は +1、σxσxσx は −1",
      near(kr(sx, sy, sy) @ G, G) and near(kr(sy, sx, sy) @ G, G) and near(kr(sy, sy, sx) @ G, G) and near(kr(sx, sx, sx) @ G, -G))
check("標準9 演算子では (xyy)(yxy)(yyx) = −xxx", near(kr(sx, sy, sy) @ kr(sy, sx, sy) @ kr(sy, sy, sx), -kr(sx, sx, sx)))
check("標準9 指示書 64 通りのうち、はじめの3つを守るものは 8 通りで、すべて x の積が +1",
      [w[0] * w[1] * w[2] for w in itertools.product((1, -1), repeat=6) if w[0] * w[4] * w[5] == 1 and w[3] * w[1] * w[5] == 1 and w[3] * w[4] * w[2] == 1] == [1] * 8)
check("標準9 2つだけでは相関 0（xx、xy、yy）。z では必ずそろう。x で1つ測ると残りは (↑↑ ∓ ↓↓)/√2 で |det| = 1/2",
      all(abs(ev(G, kr(p_, q_, I2))) < 1e-12 for p_ in (sx, sy) for q_ in (sx, sy)) and abs(ev(G, kr(sz, sz, I2)) - 1) < 1e-12
      and near((pl.conj() @ G.reshape(2, 4)) * math.sqrt(2), (kv(up, up) - kv(dn, dn)) / math.sqrt(2))
      and near((mi.conj() @ G.reshape(2, 4)) * math.sqrt(2), (kv(up, up) + kv(dn, dn)) / math.sqrt(2)))

# ───────── 発展1：離れた2か所で回す
Rx = rot((1, 0, 0), pi / 2)
check("発展1 2か所：P_↓ = cos²(ΔT/2)。位相を β 進めると cos²((ΔT − β)/2)、β = 90° で (1 + sinΔT)/2",
      all(abs(abs((rot((math.cos(be), math.sin(be), 0), pi / 2) @ rot((0, 0, 1), f) @ Rx @ up)[1])**2 - math.cos((f - be) / 2)**2) < 1e-12 for f in (0.3, 1.7, 4.0) for be in (0, pi / 2, 0.8))
      and abs(math.cos((0.3 - pi / 2) / 2)**2 - (1 + math.sin(0.3)) / 2) < 1e-12)
one = lambda y: pi**2 / (pi**2 + y * y) * math.sin(math.sqrt(pi**2 + y * y) / 2)**2
check("発展1 1か所で同じ時間 T（ω₁T = π）：最初に0になるのは ΔT = √3π、2か所では π",
      abs(one(math.sqrt(3) * pi)) < 1e-12 and min(one(y) for y in np.linspace(0, 5.4, 500)) > 1e-5 and abs(math.cos(pi / 2)) < 1e-12)
check("発展1 半分になる幅は 2.51 と 1.57 で、比 1.6", rel(brentq(lambda y: one(y) - 0.5, 1, 4), 2.51, 2e-3) and rel(2.51 / (pi / 2), 1.6, 0.01))
Tn = 1 + 0.1 * rng.normal(size=400000)
check("発展1 T のばらつき 10%：平均は (1 + e^{−(sΔT₀)²/2}cosΔT₀)/2。1、2、3本めの山で e の値は 0.82、0.45、0.17",
      all(abs(np.mean(np.cos(2 * pi * n * Tn)) - math.exp(-(0.1 * 2 * pi * n)**2 / 2)) < 5e-3 for n in (1, 2, 3))
      and [round(math.exp(-(0.1 * 2 * pi * n)**2 / 2), 2) for n in (1, 2, 3)] == [0.82, 0.45, 0.17])

# ───────── 発展2：となりの陽子がつくる磁場（K = 1、ℏ = 1）


def Hd(r):
    r = unit(r)
    s1r, s2r = kr(dot(r), I2) / 2, kr(I2, dot(r)) / 2
    return -(3 * s1r @ s2r - SS)


Sz = (kr(sz, I2) + kr(I2, sz)) / 2
S2 = 1.5 * np.eye(4) + 2 * SS
check("発展2 軸の向きが z：3S1zS2z − S1・S2 = (3S_z² − S²)/2。値は |1,±1⟩ で 1/2、|1,0⟩ で −1、1重項で 0",
      near(-Hd((0, 0, 1)), (3 * Sz @ Sz - S2) / 2) and abs(ev(kv(up, up), -Hd((0, 0, 1))) - 0.5) < 1e-12
      and abs(ev(trip0, -Hd((0, 0, 1))) + 1) < 1e-12 and abs(ev(sing, -Hd((0, 0, 1)))) < 1e-12)
w0 = -100.0  # 陽子は ω₀ < 0
Hh = w0 * Sz + Hd((0, 0, 1))
E1, E0, Em = ev(kv(up, up), Hh), ev(trip0, Hh), ev(kv(dn, dn), Hh)
check("発展2 共鳴は |ω₀| ± 3Kℏ/2 の2本、間隔 3Kℏ", sorted([abs(E1 - E0), abs(E0 - Em)]) == [98.5, 101.5])
check("発展2 共通の磁場 S1x + S2x は1重項を0にする（どこにも移さない）", near((kr(sx, I2) + kr(I2, sx)) @ sing, 0) and near(Hd(rnd()) @ sing, 0))
r = 1.58e-10
KK = 1e-7 * gp**2 * hbar / r**3  # Kℏ（rad/s）
check("発展2 r = 0.158 nm：間隔 3Kℏ/2π = 91 kHz、磁場に直すと 2.1 mT（1.58³ = 3.94）", rel(3 * KK / (2 * pi), 91e3) and rel(3 * KK / gp, 2.1e-3, 0.025) and rel(1.58**3, 3.94, 2e-3))
check("発展2 Kℏ/2π は 30 kHz で、1.5 T の 64 MHz よりずっと小さい", rel(KK / (2 * pi), 30e3, 0.02) and rel(42.58 * 1.5, 64))
th0 = 0.9
avg = sum(Hd((math.sin(th0) * math.cos(p), math.sin(th0) * math.sin(p), math.cos(th0))) for p in np.linspace(0, 2 * pi, 60, endpoint=False)) / 60
check("発展2 軸が θ 傾くと、z まわりの平均で (3cos²θ−1)/2 倍", near(avg, (3 * math.cos(th0)**2 - 1) / 2 * Hd((0, 0, 1))))
ex = np.linalg.eigvalsh(-2000 * Sz + Hd((math.sin(th0), 0, math.cos(th0))))
f = (3 * math.cos(th0)**2 - 1) / 2
check("発展2 強い磁場では厳密な準位とも合う（間隔 3Kℏ|3cos²θ−1|/2）", abs((ex[0] - 2 * ev(trip0, f * Hd((0, 0, 1))) + ex[3]) - (-3 * f)) < 2e-3)
check("発展2 cos²θ = 1/3（約 54.7°）で消え、すべての向きの平均は 0", rel(math.degrees(math.acos(1 / math.sqrt(3))), 54.7, 1e-3) and sp.integrate((3 * u**2 - 1) / 2, (u, -1, 1)) == 0)

# ───────── 発展3：結びつきは、もつれを作って、ほどく
SW = np.eye(4)[[0, 2, 1, 3]]
check("発展3 S1・S2 = (ℏ²/4)(2P − 1)（P は入れかえ）", near(SS, (2 * SW - np.eye(4)) / 4))
ok = True
for _ in range(20):
    a, b, tau = rnd(), rnd(), rng.uniform(0, 7)
    U = expm(-1j * tau * SS)
    ok &= near(U, np.exp(0.25j * tau) * (math.cos(tau / 2) * np.eye(4) - 1j * math.sin(tau / 2) * SW))
    ps = U @ kv(chi(a), chi(b))
    r1 = np.array([ev(ps, kr(s, I2)) for s in S3])
    ok &= near(r1, math.cos(tau / 2)**2 * a + math.sin(tau / 2)**2 * b + 0.5 * math.sin(tau) * np.cross(b, a))
    dt = abs(np.linalg.det(ps.reshape(2, 2)))
    ok &= abs(r1 @ r1 - (1 - 4 * dt**2)) < 1e-12
    ok &= abs(2 * dt - abs(math.sin(tau)) * (1 - a @ b) / 2) < 1e-12
check("発展3 時間発展は位相 ×(cos(τ/2) − i sin(τ/2)P)、⟨σ₁⟩ = cos²(τ/2) a + sin²(τ/2) b + (sinτ/2) b×a（τ = Aℏt）", ok)
check("発展3 |⟨σ₁⟩|² + 4|detC|² = 1、2|detC| = |sinτ|(1−a・b)/2 = 2p_s|sinτ|", ok)
ps = np.random.default_rng(1).normal(size=4) + 1j * np.random.default_rng(2).normal(size=4)
ps /= np.linalg.norm(ps)
r1 = np.array([ev(ps, kr(s, I2)) for s in S3])
check("発展3 |⟨σ₁⟩|² + 4|detC|² = 1 は、どの2つのスピンの状態でも成り立つ", abs(r1 @ r1 + 4 * abs(np.linalg.det(ps.reshape(2, 2)))**2 - 1) < 1e-12)
Up = expm(-1j * pi * SS)
a, b = rnd(), rnd()
check("発展3 τ = π で2つの向きがまるごと入れかわる。反対向きなら τ = π/2 で ⟨σ₁⟩ = 0、|detC| = 1/2",
      abs(abs(kv(chi(b), chi(a)).conj() @ Up @ kv(chi(a), chi(b))) - 1) < 1e-12
      and near([ev(expm(-0.5j * pi * SS) @ kv(up, dn), kr(s, I2)) for s in S3], 0))
z_, xx_ = np.array([0, 0, 1.0]), np.array([1.0, 0, 0])
check("発展3 直角（a = z、b = x）では τ = π/2 で ⟨σ₁⟩ = (1/2, −1/2, 1/2)、長さ √3/2",
      near(0.5 * z_ + 0.5 * xx_ + 0.5 * np.cross(xx_, z_), (0.5, -0.5, 0.5)) and rel(math.sqrt(1 - 0.25), math.sqrt(3) / 2, 1e-12))

# ───────── 発展4：2つの角運動量から、3つの形


def cg11(J):  # l1 = l2 = 1 の |J, M⟩ を、下げる演算子と約束の符号で数値で作る
    Lx, Ly, Lz = angmom(1)
    e3 = np.eye(3)
    ops = [np.kron(L, e3) + np.kron(e3, L) for L in (Lx, Ly, Lz)]
    J2 = sum(o @ o for o in ops)
    Pj = np.eye(9, dtype=complex)
    for Jp in (0, 1, 2):
        if Jp != J:
            Pj = Pj @ (J2 - Jp * (Jp + 1) * np.eye(9)) / (J * (J + 1) - Jp * (Jp + 1))
    out = []
    for M in range(J, -J - 1, -1):
        w_, v_ = np.linalg.eigh(Pj @ (9 * np.eye(9) - (ops[2] - M * np.eye(9)) @ (ops[2] - M * np.eye(9))) @ Pj)
        out.append(v_[:, -1])
    return out


st00 = cg11(0)[0]
want = np.zeros(9)
want[2], want[4], want[6] = 1, -1, 1
check("発展4 |0,0⟩ = (|1⟩|−1⟩ − |0⟩|0⟩ + |−1⟩|1⟩)/√3", abs(abs(st00.conj() @ want) / math.sqrt(3) - 1) < 1e-9)
ok = ok2 = ok3 = True
for _ in range(30):
    (t1, p1), (t2, p2) = [(math.acos(rng.uniform(-1, 1)), rng.uniform(0, 2 * pi)) for _ in range(2)]
    n1, n2 = [np.array([math.sin(t) * math.cos(p), math.sin(t) * math.sin(p), math.cos(t)]) for t, p in ((t1, p1), (t2, p2))]
    base = np.kron([Y1(k, t1, p1) for k in (1, 0, -1)], [Y1(k, t2, p2) for k in (1, 0, -1)])
    cg = n1 @ n2
    ok &= abs(want @ base / math.sqrt(3) + math.sqrt(3) / (4 * pi) * cg) < 1e-12
    v10 = np.zeros(9)
    v10[2], v10[6] = 1 / math.sqrt(2), -1 / math.sqrt(2)
    ok &= abs(v10 @ base - 3j / (4 * math.sqrt(2) * pi) * np.cross(n1, n2)[2]) < 1e-12
    dens = [sum(abs(s @ base)**2 for s in cg11(J)) for J in (0, 1, 2)]
    ok2 &= near(dens, (3 * cg**2 / (16 * pi**2), 9 * (1 - cg**2) / (32 * pi**2), (9 + 3 * cg**2) / (32 * pi**2)))
    ok3 &= abs(sum(dens) - (3 / (4 * pi))**2) < 1e-12
check("発展4 Ψ₀₀ = −(√3/4π) n₁・n₂、Ψ₁₀ = (3i/4√2π)(n₁×n₂)_z", ok)
check("発展4 M について足した密度：J = 0 は 3cos²γ/16π²、1 は 9sin²γ/32π²、2 は (9+3cos²γ)/32π²。合計は (3/4π)²", ok2 and ok3)
P2 = (3 * u**2 - 1) / 2
av = [sp.integrate(P2 * fz, (u, -1, 1)) / sp.integrate(fz, (u, -1, 1)) for fz in (u**2, 1 - u**2, 3 + u**2)]
check("発展4 ⟨P₂(cosγ)⟩ = 2/5、−1/5、1/25、重み 1、3、5 の和は 0", av == [sp.Rational(2, 5), -sp.Rational(1, 5), sp.Rational(1, 25)] and av[0] + 3 * av[1] + 5 * av[2] == 0)
check("発展4 間隔の比 (E₀−E₂) : (E₂−E₁) = 3 : 2。⟨cosγ⟩ はどれも 0", (av[0] - av[2]) / (av[2] - av[1]) == sp.Rational(3, 2) and all(sp.integrate(u * fz, (u, -1, 1)) == 0 for fz in (u**2, 1 - u**2, 3 + u**2)))

# ───────── 発展5：小さな角でくらべる
mx = -9
for _ in range(20000):
    a, b, c = rnd(), rnd(), rnd()
    mx = max(mx, abs(-a @ b + a @ c) - (1 - b @ c))
check("発展5 どの3つの向きでも、破れ |E(a,b)−E(a,c)| − 1 − E(b,c) は 1/2 以下。b と c が 60°、a = c − b で 1/2",
      mx <= 0.5 + 1e-12 and mx > 0.45 and abs(np.linalg.norm(np.array([0, 1]) - np.array([math.sin(pi / 3), math.cos(pi / 3)])) - 1) < 1e-12
      and abs(max(2 * s - 2 * s * s for s in np.linspace(0, 1, 1001)) - 0.5) < 1e-12)
check("発展5 局所的な模型では 1 + E(90°/n) ≥ 1/n。1重項は 1 − cos(90°/n)：n = 2, 3, 4 で 0.293, 0.134, 0.076",
      [round(1 - math.cos(pi / (2 * n)), 3) for n in (2, 3, 4)] == [0.293, 0.134, 0.076] and all(1 - math.cos(pi / (2 * n)) < 1 / n for n in range(2, 200)))
check("発展5 直線の模型は、ちょうど下限 1/n になる", all(abs(1 + (-1 + (90 / n) / 90) - 1 / n) < 1e-12 for n in range(1, 10)))
check("発展5 n が大きいと 1重項は (π²/8)/n² = 1.23/n²", rel((1 - math.cos(pi / 200)) * 100**2, pi**2 / 8, 1e-3) and rel(pi**2 / 8, 1.23, 5e-3))
N = 100
tab = []
for n in (2, 3, 4):
    pm, pq = 1 / (2 * n), (1 - math.cos(pi / (2 * n))) / 2
    tab.append((N * pm, N * pq, math.sqrt(N * pm * (1 - pm)), (N * pm - N * pq) / math.sqrt(N * pm * (1 - pm))))
check("発展5 100対で「同じ結果」の数：模型は 25、16.7、12.5 以上、1重項は 14.6、6.7、3.8。差は標準偏差（4.3、3.7、3.3）の 2.4、2.7、2.6 倍",
      near([r[0] for r in tab], (25, 16.7, 12.5), 0.05) and near([r[1] for r in tab], (14.6, 6.7, 3.8), 0.06) and near([r[2] for r in tab], (4.3, 3.7, 3.3), 0.05) and near([r[3] for r in tab], (2.4, 2.7, 2.6), 0.05))

p3, q3 = 1 / 6, (1 - math.cos(pi / 6)) / 2
nn = 100 * p3 * (1 - p3) / (p3 - q3)**2
check("発展5 差を標準偏差の 10 倍にする対の数は、30° で約 1400（45° の 1750、22.5° の 1450 より少ない）",
      rel(nn, 1400) and all(100 * (1 / (2 * n)) * (1 - 1 / (2 * n)) / (1 / (2 * n) - (1 - math.cos(pi / (2 * n))) / 2)**2 > nn for n in (2, 4, 5, 6)))

# ───────── 総合1：ビームで共鳴を測る
MM, vv, el, Dd, Gr = 1.79e-25, 500.0, 0.050, 0.20, 1.0e3
acc = muB * Gr / MM
zz = acc * (el / vv**2) * (el / 2 + Dd)
check("総合1 すき間の位置で ±2.3 mm（↑ は磁場の弱いほうへ）", rel(zz, 2.3e-3, 0.015) and rel(acc, 5.2e4))
f0 = 2 * muB * 1.0e-3 / h
TT1 = 0.10 / vv
om1 = pi / TT1
B1 = om1 * hbar / (2 * muB)
check("総合1 B₀ = 1.0 mT の共鳴は 28 MHz、通る時間 2.0×10⁻⁴ s、ω₁ = 1.6×10⁴ rad/s、B₁ = 8.9×10⁻⁸ T",
      rel(f0, 28e6) and rel(TT1, 2.0e-4) and rel(om1, 1.6e4, 0.02) and rel(B1, 8.9e-8))
df = math.sqrt(3) / (2 * TT1)
check("総合1 最初に0になるずれ Δ = √3ω₁ は振動数で 4.3 kHz、共鳴の 1.5×10⁻⁴ 倍", rel(df, 4.3e3) and rel(df / f0, 1.5e-4, 0.04) and rel(math.sqrt(3) * om1 / (2 * pi), df, 1e-9))
check("総合1 速さが 10% 遅い原子 0.97、10% 速い原子 0.98 がひっくり返る", rel(math.sin(pi / 2 / 0.9)**2, 0.97, 0.002) and rel(math.sin(pi / 2 / 1.1)**2, 0.98, 0.002))
ok = True
for jj in (1, 1.5):
    Xj, Yj, Zj = angmom(jj)
    be = 1.1
    st = expm(-1j * be * Xj)[:, 0]
    n = int(2 * jj)
    ok &= near(abs(st)**2, [math.comb(n, k) * math.cos(be / 2)**(2 * (n - k)) * math.sin(be / 2)**(2 * k) for k in range(n + 1)])
check("総合1 j = 1 を角 β 回すと cos⁴(β/2)、2cos²sin²、sin⁴(β/2)。一般に、そろった 2j 個のスピン1/2 の二項分布", ok)
check("総合1 β = 90°：j = 1 で 1/4、1/2、1/4、j = 3/2 で 1/8、3/8、3/8、1/8", [math.comb(2, k) / 4 for k in range(3)] == [0.25, 0.5, 0.25] and [math.comb(3, k) / 8 for k in range(4)] == [0.125, 0.375, 0.375, 0.125])
check("総合1 90° を2回続けると必ず ↓。↑と↓が半々の集まりに 90° を1回かけても半々", abs(abs((Rx @ Rx @ up)[1])**2 - 1) < 1e-12 and abs((abs((Rx @ up)[1])**2 + abs((Rx @ dn)[1])**2) / 2 - 0.5) < 1e-12)

# ───────── 総合2：1重項を運んで、確かめる
kT = 8.62e-5 * 0.10
check("総合2 Aℏ² = 1.0×10⁻⁴ eV、0.10 K：e^{−11.6} = 9.2×10⁻⁶、3重項の割合 2.8×10⁻⁵", rel(1.0e-4 / kT, 11.6) and rel(math.exp(-11.6), 9.2e-6, 0.01) and rel(3 * 9.2e-6, 2.8e-5, 0.02))
wa, wb, Ac = 1.7, 0.4, 0.9
H = wa * kr(sz, I2) / 2 + wb * kr(I2, sz) / 2 + Ac * SS
bas = np.array([trip0, sing]).T
dl = wa - wb
check("総合2 |1,0⟩、|0,0⟩ のブロックは [[Aℏ²/4, ℏδ/2], [ℏδ/2, −3Aℏ²/4]]、|1,±1⟩ とは混ざらない",
      near(bas.conj().T @ H @ bas, [[Ac / 4, dl / 2], [dl / 2, -3 * Ac / 4]]) and near(kv(up, up).conj() @ H @ bas, 0) and near(kv(dn, dn).conj() @ H @ bas, 0))
ok = True
for t in np.linspace(0, 9, 19):
    ps = expm(-1j * H * t) @ sing
    ok &= abs(1 - abs(sing.conj() @ ps)**2 - dl**2 / (dl**2 + Ac**2) * math.sin(math.hypot(dl, Ac) * t / 2)**2) < 1e-12
check("総合2 3重項に見つかる確率 δ²/(δ²+A²ℏ²) sin²(√(δ²+A²ℏ²)t/2)。Aℏ ≥ 10δ なら 1% 以下", ok and 1 / 101 <= 0.01)
dB = 1.0e-3
dw = 2 * muB * dB / hbar
check("総合2 磁場の差 1.0 mT：δ = 1.8×10⁸ rad/s、18 ns で |1,0⟩", rel(dw, 1.8e8, 0.025) and rel(pi / dw, 18e-9, 0.01))
H0 = wa * kr(sz, I2) / 2 + wb * kr(I2, sz) / 2
ok = True
for t in (0.4, 1.9, 5.0):
    ps = expm(-1j * H0 * t) @ sing
    ap = dl * t
    a, b = rnd(), rnd()
    ar = rotm((0, 0, 1), -ap) @ a
    ok &= abs(ev(ps, kr(dot(a), dot(b))) + ar @ b) < 1e-12
    ok &= abs(ev(ps, kr(sx, sx)) + math.cos(ap)) < 1e-12 and abs(ev(ps, kr(sz, sz)) + 1) < 1e-12
    ok &= abs(abs(np.linalg.det(ps.reshape(2, 2))) - 0.5) < 1e-12
    ok &= abs(ev(ps, kr(dot(a), I2))) < 1e-12 and abs(ev(ps, kr(I2, dot(b)))) < 1e-12
check("総合2 離れたあとの相関 E(a,b) = −a'・b（a' は a を z 軸まわりに −δt 回した向き）。x では −cosδt、z では −1、|det| = 1/2 のまま、片方だけでは半々", ok)
t = (pi / 2) / dl
ps = expm(-1j * H0 * t) @ sing
dirs = [np.array([math.sin(q), 0, math.cos(q)]) for q in (0, pi / 3, 2 * pi / 3)]
R = rotm((0, 0, 1), pi / 2)
Eab = lambda i, k: ev(ps, kr(dot(R @ dirs[i]), dot(dirs[k])))
check("総合2 δt = 90° のとき、粒子1の装置を z まわりに 90° 回しておくと、0°・60°・120° で 1 > 1/2 と破れる",
      abs(abs(Eab(0, 1) - Eab(0, 2)) - 1) < 1e-12 and abs(1 + Eab(1, 2) - 0.5) < 1e-12 and abs(Eab(0, 0) + 1) < 1e-12)
Ez = lambda i, k: ev(ps, kr(dot(dirs[i]), dot(dirs[k])))
check("総合2 装置を回さないと E(b,b) = −1/4 のように、同じ向きでの完全な逆が消え、不等式の仮定が使えない", abs(Ez(1, 1) + 0.25) < 1e-12)
check("総合2 δ のばらつき（標準偏差 σ）で x の相関は −e^{−σ²t²/2}、0.10 mT なら 57 ns で e^{−1/2} = 0.61",
      rel(1 / (2 * muB * 1.0e-4 / hbar), 57e-9, 0.01) and rel(math.exp(-0.5), 0.61, 0.01))
mix = [(kv(up, dn), 0.5), (kv(dn, up), 0.5)]
a, b = rnd(), rnd()
check("総合2 ばらつきのあとの相関 −a_z b_z は、↑↓ と ↓↑ を半分ずつ混ぜたものと同じ", abs(sum(p * ev(s, kr(dot(a), dot(b))) for s, p in mix) + a[2] * b[2]) < 1e-12)

# ───────── 目安の合計
KI, HY, HA, SO = [15, 15, 20, 20, 15, 20, 20, 20], [30, 35, 35, 35, 35, 35, 35, 35, 35], [75, 80, 75, 75, 70], [90, 95]
check("目安 基本 145、標準 310、発展 375、総合 185、合計 1015 分（16時間55分）、24問",
      [sum(q) for q in (KI, HY, HA, SO)] == [145, 310, 375, 185] and sum(KI + HY + HA + SO) == 1015 and len(KI + HY + HA + SO) == 24)
check("目安 時間がないときの道すじ 335 分", sum(KI[i - 1] for i in (1, 2, 4, 5, 7, 8)) + sum(HY[i - 1] for i in (1, 5, 7, 8)) + SO[1] == 335)

# ───────── 読み物
check("読み物 第1章 本数 2l+1：0, 1/2, 1, 3/2, 2 で 1〜5 本", [int(2 * l + 1) for l in (0, 0.5, 1, 1.5, 2)] == [1, 2, 3, 4, 5])
check("読み物 第2章 cos²(Θ/2)：0, 60, 90, 120, 180° で 1, 3/4, 1/2, 1/4, 0", near([math.cos(math.radians(q) / 2)**2 for q in (0, 60, 90, 120, 180)], (1, .75, .5, .25, 0)))
check("読み物 第3章 1 T の電子は1秒に約 280 億回（28 GHz）、1.5 T の陽子は約 6400 万回、B₁ = 1.0×10⁻⁵ T なら 1.2 ms でひっくり返る（その間に約 7万5千回まわる）",
      rel(2 * muB / h, 2.8e10) and rel(42.58e6 * 1.5, 6.4e7) and rel(pi / (gp * 1e-5), 1.2e-3, 0.025) and rel(42.58e6 * 1.5 * pi / (gp * 1e-5), 7.5e4) and rel(1.5 / 1e-5, 1.5e5))
check("読み物 第3章 Δ = 2ω₁ では最大 1/5", 1 / (4 + 1) == 0.2)
check("読み物 第4章 スピン10個：組なら 20 個の数、状態は 1024 個の数", 2**10 == 1024)
check("読み物 第5章 4 = 3 + 1、6 = 4 + 2、M の数え上げ 1, 2, 1", 2 * 1 + 1 + 1 == 4 and 4 + 2 == 6)
check("読み物 第5章 |3/2,1/2⟩ の混ざり方 2/3 と 1/3、21 cm", abs(2 / 3 + 1 / 3 - 1) < 1e-12 and rel(1240 / 5.87e-6 * 1e-7, 21.1, 2e-3))
frac = []
for s in itertools.product((1, -1), repeat=3):  # 粒子1の指示書。粒子2は全部逆
    frac.append(sum(1 for i in range(3) for k in range(3) if s[i] * (-s[k]) == -1) / 9)
check("読み物 第6章 指示書 8 通り：逆の割合は 9/9（2通り）か 5/9（6通り）。1重項は 1/3 + 2/3×1/4 = 1/2 < 5/9",
      sorted(frac) == sorted([1.0] * 2 + [5 / 9] * 6) and abs(1 / 3 + 2 / 3 * math.cos(math.radians(60))**2 - 0.5) < 1e-12 and 0.5 < 5 / 9)
lam = rng.normal(size=(400000, 3))
lam /= np.linalg.norm(lam, axis=1)[:, None]
n_, m_ = rnd(), rnd()
check("読み物 第6章 1つのスピンなら、n にでたらめな矢印 λ を足した和が装置の向き側か、で決める指示書でも (1+m・n)/2 が出る",
      abs(np.mean((lam + n_) @ m_ > 0) - (1 + n_ @ m_) / 2) < 4e-3)

sys.exit(1 if ng else 0)
