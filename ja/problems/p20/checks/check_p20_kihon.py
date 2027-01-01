#!/usr/bin/env python3
"""問題集 第20巻「電磁誘導」基本1〜9 の検算（甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の中の式と数値を、解説の式をなぞらない道筋
（回路や場を座標から数値で組み立てる、時間を刻んで追う、ノイマンの式の数値積分、SymPy）で確かめる。
書式は第1巻と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p20/checks/check_p20_kihon.py"""
import cmath
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp

ok_all = True
G = 9.8
pi = math.pi
mu0 = 4e-7 * pi


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, tol=1e-6):
    return abs(a - b) <= tol * max(1e-300, abs(b))


def shown(exact, text):
    """本文に書いた丸めた値 text（"3.1e-4" の形も可）が、丸める前の値 exact を同じけた数で四捨五入したものか"""
    m, _, e = text.partition("e")
    v = Decimal(repr(float(exact))).scaleb(-int(e or 0))
    return v.quantize(Decimal(m), rounding=ROUND_HALF_UP) == Decimal(m)


def zero(expr):
    return sp.simplify(expr) == 0


def trap(y, x):
    y, x = np.asarray(y, float), np.asarray(x, float)
    return float(np.sum((y[1:] + y[:-1]) * np.diff(x)) / 2)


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


# ── 基本1　V字のレールの上を走る棒 ───────────────────────
def tri(t, v, al):
    """時刻 t の回路の3つの頂点（反時計回り）"""
    x = v * t
    return np.array([[0, 0], [x, -x * math.tan(al)], [x, x * math.tan(al)]])


def area(P):
    x, y = P[:, 0], P[:, 1]
    return 0.5 * float(np.sum(x * np.roll(y, -1) - np.roll(x, -1) * y))


def perim(P):
    return float(np.sum(np.hypot(*(np.roll(P, -1, axis=0) - P).T)))


B1, v1, r1, al = 0.30, 1.0, 0.50, pi / 6
Is = []
for t in (0.3, 1.0, 2.7):
    h = 1e-5
    # 磁束（B は −z、反時計回り＝+z を正）
    emf_flux = -(-B1) * (area(tri(t + h, v1, al)) - area(tri(t - h, v1, al))) / (2 * h)
    # v × B の線積分（棒の下の端から上の端へ）
    P = tri(t, v1, al)
    vxB = np.cross([v1, 0, 0], [0, 0, -B1])
    emf_line = float(np.dot(vxB[:2], P[2] - P[1]))
    form = 2 * B1 * v1**2 * t * math.tan(al)
    check(f"基本1(1) t = {t} s：磁束の差分・線積分・2Bv²t tanα が一致し、反時計回りが正", close(emf_flux, form, 1e-8) and close(emf_line, form, 1e-12) and emf_line > 0)
    Is.append(emf_line / (r1 * perim(P)))
check("基本1(2) I = Bv sinα/(r(1+sinα)) = 0.20 A で時刻によらない", all(close(i, B1 * v1 * math.sin(al) / (r1 * (1 + math.sin(al))), 1e-12) and close(i, 0.20, 1e-12) for i in Is))
P = tri(1.0, v1, al)
bar = P[2, 1] - P[1, 1]
R1 = r1 * perim(P)
F = np.cross([0, 0.20 * bar, 0], [0, 0, -B1])
check("基本1(3) 磁場の力は左向き、大きさ 0.069 N（1/√3 = 0.577）", F[0] < 0 and shown(-F[0], "0.069") and shown(1 / math.sqrt(3), "0.577") and close(-F[0], 2 * 0.20 * B1 * v1 * math.tan(al), 1e-12))
check("基本1(3) Fv = Iℰ = I²R（別の時刻・別の角でも）", all(close((lambda Q, i: i * B1 * (Q[2, 1] - Q[1, 1]) * v1 - i * i * r1 * perim(Q) + 1)(tri(t, v1, a), B1 * v1 * math.sin(a) / (r1 * (1 + math.sin(a)))), 1, 1e-12) for t in (0.5, 2.0) for a in (0.3, 1.1)))
check("基本1(3) 1 m あたりの熱 I²r は一定で、熱の合計は t に比例", close(0.2**2 * r1 * perim(tri(2.0, v1, al)), 2 * 0.2**2 * R1, 1e-12))
check("基本1 確かめ 棒 1.15 m、レール 2.31 m、合わせて 3.46 m、1.73 Ω、0.35 V、0.069 W", shown(bar, "1.15") and shown(perim(P) - bar, "2.31") and shown(perim(P), "3.46") and shown(R1, "1.73") and shown(B1 * bar, "0.35") and shown(0.2**2 * R1, "0.069"))
sa = sp.symbols("a", positive=True)
cur = sp.sin(sa) / (1 + sp.sin(sa))
check("基本1 確かめ（極限）α → 0 で 0、α → 90° で Bv/(2r)、棒とレールの長さの比は sinα", sp.limit(cur, sa, 0) == 0 and sp.limit(cur, sa, sp.pi / 2) == sp.Rational(1, 2) and close(bar / (perim(P) - bar), math.sin(al), 1e-12))
check("基本1 誤り 面積の 1/2 忘れは 2 倍（4Bv²t tanα）", close(B1 * 4 * v1**2 * math.tan(al), 2 * B1 * bar * v1, 1e-12))
Iw = B1 * bar * v1 / (r1 * (perim(P) - bar))
check("基本1 誤り 棒の抵抗を忘れると 0.30 A、押す仕事率 0.10 W、回路の熱 0.16 W", shown(Iw, "0.30") and shown(Iw * B1 * bar * v1, "0.10") and shown(Iw**2 * R1, "0.16"))
check("基本1 誤り x 軸より上の半分（棒の半分とレール1本）だけだと、電流は 0.20 A のまま、力は 0.035 N", close((B1 * bar / 2) / (r1 * (bar / 2 + v1 * 1.0 / math.cos(al))), 0.20, 1e-12) and shown(0.2 * B1 * bar / 2, "0.035"))
ra, rb = 0.7, 0.2
check("基本1 もう一歩 レール r₁・棒 r₂ で I = Bv sinα/(r₁ + r₂ sinα)、時刻によらない", all(close(B1 * v1 * 2 * t * math.tan(0.8) / (ra * 2 * t / math.cos(0.8) + rb * 2 * t * math.tan(0.8)), B1 * v1 * math.sin(0.8) / (ra + rb * math.sin(0.8)), 1e-12) for t in (0.4, 3.0)))

# ── 基本2　磁石が輪をくぐるときの、2つの山 ─────────────────
A2 = 0.5 * 0.060 * 0.10
check("基本2(2) 面積 3.0e-3 V·s、Φ最大 = 3.0e-5 Wb、2つめの高さ 0.12 V", close(A2, 3.0e-3, 1e-12) and close(A2 / 100, 3.0e-5, 1e-12) and close(2 * A2 / 0.050, 0.12, 1e-12))
S2 = pi * 0.030**2
check("基本2 確かめ 輪の面積 2.8e-3 m²、平均の磁場 0.011 T、誤りだと 1.1 T", shown(S2, "2.8e-3") and shown(3.0e-5 / S2, "0.011") and shown(3.0e-3 / S2, "1.1"))
v2 = math.sqrt(2 * G * 0.080)
check("基本2 確かめ 8 cm 落ちた速さ 1.3 m/s、60 ms 前は 0.6 m/s 遅く、平均 1.0 m/s、落ちるのは 6 cm ほど", shown(v2, "1.3") and shown(G * 0.060, "0.6") and shown(v2 - G * 0.030, "1.0") and shown((v2 * 0.060 - G * 0.060**2 / 2) * 100, "6"))
check("基本2 誤り 底辺×高さなら 6.0e-5 Wb、2つめの高さは 0.12 V のまま", close(0.060 * 0.10 / 100, 6.0e-5, 1e-12) and close(0.060 * 0.10 / 0.050, 0.12, 1e-12))


def drop(h0, b=0.030, pm=3.0e-5, t1=0.45, n=450001):
    """双極子とみなした磁石が、輪（半径 b）の h0 上から自由落下。Φ は輪の中の円板で B_z を足した値と同じ形"""
    t = np.linspace(0, t1, n)
    z = h0 - G * t**2 / 2
    phi = pm * (1 + (z / b) ** 2) ** -1.5
    return t, z, phi, -100 * np.gradient(phi, t)


# 磁束の形を、双極子の B_z の面積分から確かめる
def disk_flux(z, b, m=1.0, n=4000):
    s = (np.arange(n) + 0.5) * b / n
    r = np.hypot(s, z)
    bz = mu0 * m / (4 * pi) * (3 * z**2 / r**5 - 1 / r**3)
    return float(np.sum(bz * 2 * pi * s) * b / n)


m0f = 2 * 0.030 * 3.0e-5 / mu0
check("基本2 図2 の Φ の形（双極子の磁場を輪の中で足した値と一致）。磁気モーメントは 1.4 A·m²", all(close(disk_flux(z, 0.030, m0f), 3.0e-5 * (1 + (z / 0.030) ** 2) ** -1.5, 2e-3) for z in (0.02, 0.05, 0.08)) and shown(m0f, "1.4"))
check("基本2(1) 磁石が輪に近い（1.0 cm）と、輪の内側の面積の8割近くで磁場は上向き。それでも差し引きの磁束は下向きで、離れているときより大きい", 0.7 < 1 - 2 * (0.010 / 0.030) ** 2 < 0.8 and disk_flux(0.010, 0.030, m0f) > disk_flux(0.030, 0.030, m0f) > disk_flux(0.080, 0.030, m0f) > 0)
t2, z2, p2, e2 = drop(0.080)
i0 = int(np.argmax(p2))
a1, a2 = -trap(e2[: i0 + 1], t2[: i0 + 1]), trap(e2[i0:], t2[i0:])
check("基本2(1) t₀ の前は負、後は正、t₀ で 0", e2[100:i0 - 5].max() < 0 and e2[i0 + 5:].min() > 0 and abs(e2[i0]) < 1e-4)
check("基本2(2) 2つの山の面積は（はじめの Φ の分を除いて）等しく 100Φ最大", close(a1 + 100 * p2[0], a2 + 100 * p2[-1], 1e-4) and close(a2 + 100 * p2[-1], 3.0e-3, 1e-4))
h1, h2 = -e2.min(), e2.max()
check("基本2 問題の数は現実の落下と合う：高さ 0.10 V・0.12 V、底辺 59 ms・51 ms（問題は 60・50）", shown(h1, "0.10") and shown(h2, "0.12") and abs(2 * a1 / h1 - 0.060) < 0.0015 and abs(2 * a2 / h2 - 0.050) < 0.0015)
check("基本2 放したときの Φ は最大の 5% より小さい", p2[0] / p2.max() < 0.05)
t3, z3, p3, e3 = drop(0.30)
check("基本2(3) 高いところ（30 cm）から：高さは2つとも増え、面積は 100Φ最大 のまま", -e3.min() > h1 and e3.max() > h2 and close(trap(e3[int(np.argmax(p3)):], t3[int(np.argmax(p3)):]) + 100 * p3[-1], 3.0e-3, 1e-3))
vpk = lambda i: G * t2[i]
check("基本2 もう一歩 高さの比 1.2 は、頂上での速さの比とおよそ同じ", abs(h2 / h1 - vpk(int(np.argmax(e2))) / vpk(int(np.argmin(e2)))) < 0.02 and shown(h2 / h1, "1.2"))

# 図2 の曲線（Typst の式）が、上の落下と同じこと
u_ = lambda t: (0.080 - 4.9 * t * t) / 0.030
figemf = lambda t: -100 * 3.0e-5 * (-3 * u_(t)) * (1 + u_(t) ** 2) ** -2.5 * (-9.8 * t) / 0.030
check("基本2 図2 の式と落下の計算が一致、t₀ = 127.8 ms", all(abs(figemf(t2[i]) - e2[i]) < 1e-5 for i in range(1000, 240000, 7000)) and shown(t2[i0] * 1000, "127.8"))

# ── 基本3　磁場のない穴の中の、そろった電場 ───────────────
def esol(x, y, x0, rad, bd):
    """軸が (x0, 0)、半径 rad のソレノイドの誘導電場（中の dB/dt = bd）"""
    X, Y = x - x0, y
    s2 = X * X + Y * Y
    k = np.where(s2 <= rad * rad, 0.5, 0.5 * rad * rad / np.maximum(s2, 1e-300))
    return bd * k * Y, -bd * k * X


a3, c3, d3, bd3 = 0.10, 0.040, 0.030, 0.20


def e3tot(x, y):
    p, q = esol(x, y, 0.0, a3, bd3), esol(x, y, d3, c3, -bd3)
    return p[0] + q[0], p[1] + q[1]


rng = np.random.default_rng(20)
rr, th = c3 * np.sqrt(rng.random(200)), 2 * pi * rng.random(200)
ex, ey = e3tot(d3 + rr * np.cos(th), rr * np.sin(th))
check("基本3(1) 穴の中の 200 点で E = (0, −(d/2)dB/dt)、大きさ 3.0e-3 V/m", np.abs(ex).max() < 1e-15 and np.abs(ey + 3.0e-3).max() < 1e-12)


def circ(x0, rad, n=200000):
    an = (np.arange(n) + 0.5) * 2 * pi / n
    ux, uy = e3tot(x0 + rad * np.cos(an), rad * np.sin(an))
    return float(np.sum(-ux * np.sin(an) + uy * np.cos(an)) * rad * 2 * pi / n)


check("基本3(2) 穴の中の円の循環は 0", abs(circ(d3, 0.03)) < 1e-15 and abs(circ(d3 + 0.01, 0.02)) < 1e-15)
check("基本3(3) 半径 a の円の循環は −π(a² − c²)dB/dt", close(circ(0.0, a3 * (1 - 1e-9)), -pi * (a3**2 - c3**2) * bd3, 1e-6))
hh = 1e-6


def rot(x, y):
    return float((e3tot(x + hh, y)[1] - e3tot(x - hh, y)[1] - e3tot(x, y + hh)[0] + e3tot(x, y - hh)[0]) / (2 * hh))


check("基本3(3) rot E は穴の中で 0、はさまれた部分で −dB/dt", abs(rot(d3 + 0.01, 0.01)) < 1e-9 and close(rot(-0.05, 0.02), -bd3, 1e-6))
check("基本3 図2 はさまれた部分の矢印は時計回り（円にそった成分が負）", all((lambda x, y: (lambda u: -u[0] * y + u[1] * x)(e3tot(x, y)))(s * math.cos(p), s * math.sin(p)) < 0 for s in (0.085, 0.095) for p in np.linspace(0, 6, 25)))
# 図2 の座標（a = 2.1、d = 0.85、c = 0.75）の式も同じ形
q = 0.75**2 / ((-1.0 - 0.85) ** 2 + 0.4**2)
fx = (0.5 * (0.4 - q * 0.4), 0.5 * (1.0 + q * (-1.0 - 0.85)))
gx = (lambda p, r: (p[0] + r[0], p[1] + r[1]))(esol(-1.0, 0.4, 0.0, 2.1, 1.0), esol(-1.0, 0.4, 0.85, 0.75, -1.0))
check("基本3 図2 の矢印の式", abs(fx[0] - gx[0]) < 1e-12 and abs(fx[1] - gx[1]) < 1e-12 and 0.85 + 0.75 < 2.1)
check("基本3 確かめ d = 0 なら穴の中は 0、細いほうの軸の上では大きいほうだけが残る", abs(esol(0.01, 0.0, 0.0, a3, bd3)[1] + esol(0.01, 0.0, 0.0, c3, -bd3)[1]) < 1e-15 and esol(d3, 0.0, d3, c3, -bd3)[1] == 0 and close(float(esol(d3, 0.0, 0.0, a3, bd3)[1]), -3.0e-3, 1e-12))
X, Y, D, Bd = sp.symbols("X Y D Bd")
wrong = (sp.Matrix([Y, -X]) - sp.Matrix([Y, -(X + D)])) * Bd / 2
check("基本3 誤り x + d だと +(d/2)dB/dt（大きさは同じ）。磁束を πa² とすると c = a/2 で 4/3 倍", zero(wrong[0]) and zero(wrong[1] - D * Bd / 2) and close(1 / (1 - 0.25), 4 / 3, 1e-12))
J, m_ = sp.symbols("J mu")
Bw = m_ * J / 2 * (sp.Matrix([-Y, X]) - sp.Matrix([-Y, X - D]))
check("基本3 もう一歩 穴のある導線：穴の中の磁場は μ₀J(0, d)/2 で一様", zero(Bw[0]) and zero(Bw[1] - m_ * J * D / 2))

# ── 基本4　2つの輪 ───────────────────────────────────
def neumann(ra_, rb_, z, n=4000):
    """同じ軸の2つの輪の相互インダクタンス（ノイマンの式。片方の角は対称性で 0 に固定）"""
    p = (np.arange(n) + 0.5) * 2 * pi / n
    return mu0 / 2 * ra_ * rb_ * float(np.sum(np.cos(p) / np.sqrt(ra_**2 + rb_**2 + z**2 - 2 * ra_ * rb_ * np.cos(p)))) * 2 * pi / n


ra4, z4, I1, R4 = 0.05, 0.06, 5.0, 1e-3
dM = (neumann(ra4, ra4, z4 + 1e-5) - neumann(ra4, ra4, z4 - 1e-5)) / 2e-5  # z は2つの輪の距離
check("基本4 M > 0（上向きの磁束）で、近づくほど増える", neumann(ra4, ra4, z4) > 0 and dM < 0)
for name, dz, dI in (("(1) 近づける", -0.1, 0.0), ("(2)(a) 遠ざける", 0.1, 0.0), ("(2)(b) I₁ を減らす", 0.0, -2.0)):
    emf = -(I1 * dM * dz + neumann(ra4, ra4, z4) * dI)  # 反時計回りを正
    I2 = emf / R4
    f = I1 * I2 * dM  # 距離を増やす向きの力（正なら反発）
    if "近づける" in name:
        check(f"基本4{name}：輪2の電流は時計回り、反発", I2 < 0 and f > 0)
        check("基本4(3) 手が力に逆らう仕事率 = 輪2の熱の仕事率", close(-f * dz, I2**2 * R4, 1e-9))
        check("基本4(3) 切った輪：正の電荷は時計回り（P → Q）に押され、Q が高い", emf < 0)
    else:
        check(f"基本4{name}：輪2の電流は反時計回り、引き合う", I2 > 0 and f < 0)
check("基本4 確かめ 動かさず I₁ も一定なら起電力 0", -(I1 * dM * 0 + neumann(ra4, ra4, z4) * 0) == 0)
# 小さなすき間にたまる電荷の電流が小さいこと：すき間の静電容量を 1 pF、起電力を 1 mV とすると電荷は 1e-15 C
check("基本4 誤り (2) で時計回りだと、遠ざける輪1を押しやる（反発）", I1 * (-1.0) * dM > 0)

# ── 基本5　直列につないだ2つのコイル ─────────────────────
L1, L2, M, I = sp.symbols("L1 L2 M I", positive=True)
Lm = sp.Matrix([[L1, M], [M, L2]])
for s, name in ((1, "A"), (-1, "B")):
    e = sp.Matrix([1, s])  # コイル1・2 の電流の向き。全体の磁束は e·(L e I)
    tot = sp.expand((e.T * Lm * e)[0] * I)
    check(f"基本5(1) つなぎ方 {name}：磁束の合計 (L₁ + L₂ {'+' if s > 0 else '−'} 2M)I、エネルギーからも同じ", zero(tot - (L1 + L2 + 2 * s * M) * I) and zero(sp.Rational(1, 2) * (e.T * Lm * e)[0] * I**2 - (L1 + L2 + 2 * s * M) * I**2 / 2))
check("基本5(2) M = (16 − 4)/4 = 3.0 mH、2.0 + 8.0 ± 6.0 = 16・4.0、M² = 9.0 ≤ 16", (16 - 4) / 4 == 3 and 2 + 8 + 6 == 16 and 2 + 8 - 6 == 4 and 9 <= 16)
check("基本5(3) L₁ = L₂ = M なら 4L₁ と 0", zero((L1 + L2 + 2 * M).subs({L2: L1, M: L1}) - 4 * L1) and zero((L1 + L2 - 2 * M).subs({L2: L1, M: L1})))
# 2つ折りの巻き方：半径 1 cm、40 巻きを 0.2 mm ずらした組で並べ、軸の上の磁場を比べる
zs = np.linspace(-0.04, 0.04, 40)
bz = lambda z0: mu0 * 0.01**2 / (2 * (0.01**2 + z0**2) ** 1.5)
same = float(np.sum(bz(zs) + bz(zs + 2e-4)))
opp = float(np.sum(bz(zs) - bz(zs + 2e-4)))
check("基本5(3) 逆向きに重ねて巻くと、軸の上の磁場は同じ向きの 1% より小さい", abs(opp) < 0.01 * same)
check("基本5 確かめ M → 0 で L₁ + L₂、M = √(L₁L₂) で L_B = (√L₁ − √L₂)² ≥ 0", zero((L1 + L2 - 2 * sp.sqrt(L1 * L2)) - (sp.sqrt(L1) - sp.sqrt(L2)) ** 2))
check("基本5 誤り M を1回だけなら 6.0 mH、36 > 16。片方だけ符号を変えると 10 mH", (16 - 4) / 2 == 6 and 36 > 16 and 2 + 8 + 3 - 3 == 10)

# ── 基本6　同じ長さの導線 ────────────────────────────
W, ell = 20.0, 0.20
vals = {}
for rad in (0.010, 0.020):
    N = W / (2 * pi * rad)
    n = N / ell
    S = pi * rad**2
    Bn = mu0 * n * 1.0
    vals[rad] = (N, mu0 * N**2 * S / ell, Bn, Bn**2 / (2 * mu0), S * ell, Bn**2 / (2 * mu0) * S * ell)
va, vb = vals[0.010], vals[0.020]
check("基本6(1) L = μ₀W²/(4πℓ) = 2.0e-4 H（半径によらない）", all(close(v[1], mu0 * W**2 / (4 * pi * ell), 1e-12) and close(v[1], 2.0e-4, 1e-9) for v in (va, vb)))
check("基本6(2) 磁場 2.0e-3 T と 1.0e-3 T、L I²/2 = 1.0e-4 J", close(va[2], 2.0e-3, 1e-9) and close(vb[2], 1.0e-3, 1e-9) and close(va[1] / 2, 1.0e-4, 1e-9))
check("基本6(2) 表：磁場 1/2 倍、エネルギー密度 1/4 倍、体積 4 倍、エネルギー 1 倍（どちらも L I²/2 に等しい）", close(vb[2] / va[2], 0.5, 1e-12) and close(vb[3] / va[3], 0.25, 1e-12) and close(vb[4] / va[4], 4, 1e-12) and close(vb[5], va[5], 1e-12) and close(va[5], va[1] / 2, 1e-12))
check("基本6 μ₀/(4π) = 1.0e-7、μ₀/(2π) = 2.0e-7", close(mu0 / (4 * pi), 1e-7, 1e-12) and close(mu0 / (2 * pi), 2e-7, 1e-12))
check("基本6 確かめ 巻き数 約320、円周 0.063 m、320 を直接入れて 2.0e-4 H、間隔 約0.6 mm", abs(va[0] - 320) < 5 and shown(2 * 3.14 * 0.010, "0.063") and shown(1.26e-6 * 320**2 * 3.14e-4 / 0.20, "2.0e-4") and shown(ell / 320 * 1000, "0.6"))
check("基本6 誤り 巻き数を同じにすると L は 4 倍の 8.0e-4 H", close(mu0 * va[0] ** 2 * pi * 0.020**2 / ell, 8.0e-4, 1e-9))
Nw = W / (pi * 0.010)
Lw, Bw_ = mu0 * Nw**2 * pi * 0.010**2 / ell, mu0 * Nw / ell
check("基本6 誤り 1周を πa とすると L は 4 倍の 8.0e-4 H、磁場は 4.0e-3 T と 2.0e-3 T で、「何倍か」は変わらない", close(Lw, 8.0e-4, 1e-9) and close(Bw_, 4.0e-3, 1e-9) and close(mu0 * W / (pi * 0.020) / ell, 2.0e-3, 1e-9))


def ellip(k2):
    """完全楕円積分 K、E（数値積分）"""
    p = (np.arange(200000) + 0.5) * (pi / 2) / 200000
    w = np.sqrt(1 - k2 * np.sin(p) ** 2)
    return float(np.mean(1 / w)) * pi / 2, float(np.mean(w)) * pi / 2


def nagaoka(rad, length):
    k2 = 4 * rad**2 / (4 * rad**2 + length**2)
    k, kp2 = math.sqrt(k2), 1 - k2
    K, E = ellip(k2)
    return 4 / (3 * pi * math.sqrt(kp2)) * (kp2 / k2 * (K - E) + E - k)


check("基本6 もう一歩 端の影響で、半径 1.0 cm は約 4%、2.0 cm は約 8% 小さい", shown(100 * (1 - nagaoka(0.010, ell)), "4") and shown(100 * (1 - nagaoka(0.020, ell)), "8"))
check("基本6(3) ℓ を縮めると、実際の L は 1/ℓ ほどには増えない（ℓ = a で式の 6 割より小さい）", nagaoka(0.02, 0.02) < 0.6 and nagaoka(0.02, 0.02) / 0.02 > nagaoka(0.02, 0.2) / 0.2)

# ── 基本7　スイッチを切ると ──────────────────────────
E0, r7, L7, Rp = 6.0, 2.0, 0.10, 98.0
check("基本7(1) 3.0 A と 0.061 A", close(E0 / r7, 3.0) and shown(E0 / Rp, "0.061"))
on = rk4(lambda t, y: np.array([(E0 - r7 * y[0]) / L7]), [0.0], 1.0, 20000)
check("基本7(1) スイッチを入れてから追っても、コイルの電流は 3.0 A に落ち着く", close(on[-1, 0], 3.0, 1e-6))
off = rk4(lambda t, y: np.array([-(r7 + Rp) * y[0] / L7, Rp * y[0] ** 2, r7 * y[0] ** 2]), [3.0, 0, 0], 0.020, 20000)
check("基本7(2) 時定数 1.0 ms（1 ms 後に 3.0/e）", close(L7 / (r7 + Rp), 1.0e-3, 1e-12) and close(off[1000, 0], 3.0 / math.e, 1e-9))
check("基本7(2) 294 V、49 倍 = R'/r", close(Rp * 3.0, 294) and close(294 / 6.0, 49) and Rp / r7 == 49)
check("基本7(3) コイル 0.45 J、R' の熱 0.44 J（時間で足し合わせた値）、残りは r", close(0.5 * L7 * 9, 0.45) and shown(off[-1, 1], "0.44") and close(off[-1, 1], 0.45 * 98 / 100, 1e-6) and close(off[-1, 1] + off[-1, 2], 0.45, 1e-6))
check("基本7 確かめ 98 × 9.0 × 0.50e-3 = 0.44 J、R' = r なら 6.0 V", shown(98 * 9.0 * 0.5e-3, "0.44") and r7 * 3.0 == 6.0)
check("基本7 誤り L/r = 50 ms、R' の熱 22 J > 0.45 J", close(L7 / r7, 0.050) and shown(98 * 9.0 * 0.025, "22"))
check("基本7 もう一歩 980 Ω で 2940 V、0.10 ms", close(980 * 3.0, 2940) and shown(L7 / 982 * 1000, "0.10"))

# ── 基本8　コイルの電流を、コンデンサーに移す ─────────────
L8, C8, I8 = 0.040, 1.0e-6, 2.0
w8 = 1 / math.sqrt(L8 * C8)
T8 = 2 * pi / w8
run = rk4(lambda t, y: np.array([y[1], -y[0] / (L8 * C8)]), [0.0, I8], T8, 8000)
tt = np.linspace(0, T8, 8001)
check("基本8(1) 時間を追った q が I₀√(LC) sin ω₀t と一致、ω₀ = 5.0e3 rad/s", close(w8, 5.0e3, 1e-9) and np.abs(run[:, 0] - I8 * math.sqrt(L8 * C8) * np.sin(w8 * tt)).max() < 1e-12)
im = int(np.argmax(run[:, 0]))
check("基本8(2) 最大 400 V、0.31 ms、エネルギー 0.080 J から 400 V", close(run[im, 0] / C8, 400, 1e-6) and shown(tt[im] * 1000, "0.31") and shown(3.14 / 1e4 * 1e4, "3.1") and close(0.5 * L8 * I8**2, 0.080, 1e-12) and close(math.sqrt(2 * 0.080 / C8), 400, 1e-12))
EL, EC = 0.5 * L8 * run[:, 1] ** 2, run[:, 0] ** 2 / (2 * C8)
check("基本8(3) 周期 1.3 ms、全部コイルは 0・T/2・T、全部コンデンサーは T/4・3T/4", shown(T8 * 1000, "1.3") and all(EC[i] < 1e-9 for i in (0, 4000, 8000)) and all(EL[i] < 1e-9 for i in (2000, 6000)) and np.abs(EL + EC - 0.080).max() < 1e-9)
check("基本8(3) 差が 2 V なら 2e-6 J", close(0.5 * C8 * 4, 2e-6, 1e-12))
check("基本8 確かめ q最大 4.0e-4 C、q²/(2C) = 1.6e-7/2.0e-6 = 0.080 J、√(L/C) = 200 Ω、C を4倍で 200 V", close(run[im, 0], 4.0e-4, 1e-6) and close(1.6e-7 / 2.0e-6, 0.080, 1e-12) and close(math.sqrt(L8 / C8), 200, 1e-12) and close(I8 * math.sqrt(L8 / (4 * C8)), 200, 1e-12))
check("基本8 誤り I₀L/C = 8.0e4", close(I8 * L8 / C8, 8.0e4, 1e-9))

# ── 基本9　インピーダンスを矢印で描く ─────────────────────
R9, L9, C9, E9 = 45.0, 0.040, 25e-6, 15.0


def Z(w):
    return R9 - 1j * w * L9 + 1j / (w * C9)


check("基本9(1) 表と Z = 45 + 60i、45、45 − 60i", all(close(500 * k * L9, a) and close(1 / (500 * k * C9), b) and abs(Z(500 * k) - (45 + 1j * (b - a))) < 1e-9 for k, a, b in ((1, 20, 80), (2, 40, 40), (4, 80, 20))))
ws = np.geomspace(1, 1e5, 2000)
check("基本9(1) ω を増やすと虚部は減る一方、実部はいつも 45", np.all(np.diff(Z(ws).imag) < 0) and np.allclose(Z(ws).real, 45))


def steady(w, periods=40, n=400):
    """L q'' + R q' + q/C = ℰ₀ cos ωt を時間で追い、最後の1周期の I・ℰ を返す"""
    T = 2 * pi / w
    y = rk4(lambda t, y: np.array([y[1], (E9 * math.cos(w * t) - R9 * y[1] - y[0] / C9) / L9]), [0.0, 0.0], periods * T, periods * n)
    t = np.linspace(0, periods * T, periods * n + 1)
    return t[-n - 1:], y[-n - 1:, 1], E9 * np.cos(w * t[-n - 1:])


for w, amp, pw, lead in ((500, "0.20", "0.90", 1), (1000, "0.33", "2.5", 0), (2000, "0.20", "0.90", -1)):
    t9, i9, e9 = steady(w)
    T = 2 * pi / w
    c_ = 2 / T * trap(i9 * np.cos(w * t9), t9)
    s_ = 2 / T * trap(i9 * np.sin(w * t9), t9)
    phase = math.atan2(-s_, c_)  # I = A cos(ωt + phase)。正なら早い
    A = math.hypot(c_, s_)
    check(f"基本9(2) ω = {w}：時間で追った電流の振幅 {amp} A、仕事率の平均 {pw} W、位相", shown(round(A, 9), amp) and shown(round(trap(i9 * e9, t9) / T, 6), pw) and (abs(phase) < 1e-3 if lead == 0 else abs(math.degrees(phase) - lead * 53.13) < 0.1))
check("基本9(2) |Z| = 75 Ω、√5625、tan θ = 4/3 の角は 53°、時間のずれ 1.9 ms", close(abs(Z(500)), 75, 1e-12) and 75**2 == 5625 and shown(math.degrees(math.atan2(60, 45)), "53") and shown(math.atan2(60, 45) / 500 * 1000, "1.9"))
w, L_, C_ = sp.symbols("w L C", positive=True)
Xw = lambda q_: 1 / (q_ * C_) - q_ * L_
check("基本9(3) X(ω₀²/ω) = −X(ω)、|Z| が等しい。1000²/500 = 2000", zero(Xw(1 / (L_ * C_ * w)) + Xw(w)) and close(abs(Z(700)), abs(Z(1e6 / 700)), 1e-12) and 1000**2 / 500 == 2000)
check("基本9 確かめ (1/2)·15·0.20·0.60 = 0.90 W、cos θ = 0.60", close(0.5 * 15 * 0.20 * 0.60, 0.90, 1e-12) and close(45 / 75, 0.60, 1e-12))
check("基本9 確かめ（極限）ω → 0、∞ で電流は 0 に近づく", E9 / abs(Z(1e-3)) < 1e-5 and E9 / abs(Z(1e8)) < 1e-5)
check("基本9 誤り 105 Ω だと 0.14 A・0.46 W、振幅の積の半分は 1.5 W、1000 rad/s では 2.5 W で同じ", 45 + 60 == 105 and shown(15 / 105, "0.14") and shown(0.5 * (15 / 105) ** 2 * 45, "0.46") and close(0.5 * 15 * 0.20, 1.5, 1e-12) and close(0.5 * 15 * (1 / 3), 2.5, 1e-12))
check("基本9 もう一歩 ℰ₀/Z の先は、中心 ℰ₀/(2R)・半径 ℰ₀/(2R) の円の上", all(close(abs(E9 / Z(x) - E9 / (2 * R9)), E9 / (2 * R9), 1e-12) for x in (10, 300, 1000, 1500, 9000)))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
