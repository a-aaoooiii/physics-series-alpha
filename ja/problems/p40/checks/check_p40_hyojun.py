#!/usr/bin/env python3
"""問題集 第40巻「量子力学Ⅲ」標準1〜9 の検算（乙）。
問題文の答え・解説の要になる途中の結果・「よくある誤り」の値・確かめとヒントの中の数値・図の数値を、
解説の式をなぞらずに確かめる。式は SymPy、値は数値（数値積分、行列での時間発展、乱数で作った状態）で確かめる。
使い方: python3 -B ja/problems/p40/checks/check_p40_hyojun.py   （各行が OK なら合格）"""
import math
import sys
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy.integrate import quad
from scipy.linalg import expm

pi = math.pi
HB, EV = 1.055e-34, 1.60e-19
ok_all = True
rng = np.random.default_rng(4040)


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def shown(val, txt):
    """原稿に書いた小数 txt が、丸める前の値 val をその桁で四捨五入したものになっているか（指数の形も可）。"""
    v = float(val)
    if "e" in txt:
        man, ex = txt.split("e")
        v, txt = v / 10.0 ** int(ex), man
    return Decimal(repr(v)).quantize(Decimal(txt), rounding=ROUND_HALF_UP) == Decimal(txt)


def near(a, b, tol=1e-9):
    return np.max(np.abs(np.asarray(a) - np.asarray(b))) <= tol


def zero(e):
    return sp.simplify(e) == 0


# ── 共通：調和振動子の行列（ℓ = ħ = ω = m = 1）
D = 140
A = np.diag(np.sqrt(np.arange(1, D)), 1).astype(complex)
Ad = A.conj().T
X, P = (A + Ad) / math.sqrt(2), 1j * (Ad - A) / math.sqrt(2)
En = np.arange(D) + 0.5


def ev(v, M):
    return (v.conj() @ M @ v).real


def basis(n):
    v = np.zeros(D, complex)
    v[n] = 1
    return v


def coh(al):
    v = np.zeros(D, complex)
    v[0] = 1
    for n in range(1, D):
        v[n] = v[n - 1] * al / math.sqrt(n)
    return v * math.exp(-abs(al) ** 2 / 2)


box = lambda n, s: math.sqrt(2) * math.sin(n * pi * s)  # 無限井戸（L = 1）

# ── 標準1　左半分にいるとわかった粒子のエネルギー（L = 1、エネルギーは E1 が単位） ─────────
psi1 = lambda s: math.sqrt(2) * box(1, s) if s < 0.5 else 0.0
check("標準1(1) 「左」の確率 1/2、直後の波動関数 √2 φ1 は規格化されている", near(quad(lambda s: box(1, s) ** 2, 0, 0.5)[0], 0.5) and near(quad(lambda s: psi1(s) ** 2, 0, 0.5)[0], 1))
cn = [quad(lambda s: psi1(s) * box(n, s), 0, 0.5, limit=200)[0] for n in range(1, 13)]
pn = lambda n: 8 * n * n / (pi**2 * (n * n - 1) ** 2)
check("標準1(2) E1 が 1/2、3以上の奇数は 0、偶数は 8n²/[π²(n²−1)²]", near(cn[0] ** 2, 0.5) and all(abs(cn[n - 1]) < 1e-9 for n in (3, 5, 7, 9, 11)) and all(near(cn[n - 1] ** 2, pn(n)) for n in range(2, 13, 2)))
check("標準1(2) E2：32/(9π²) = 0.360、E4：128/(225π²) = 0.058", near(pn(2), 32 / (9 * pi**2)) and near(pn(4), 128 / (225 * pi**2)) and shown(cn[1] ** 2, "0.360") and shown(cn[3] ** 2, "0.058"))
u_ = sp.symbols("u")
check("標準1(2) ∫ sin u sin nu du（0〜π/2）= s n/(n²−1)、s = sin((n−1)π/2)", all(zero(sp.integrate(sp.sin(u_) * sp.sin(n * u_), (u_, 0, sp.pi / 2)) - sp.sin((n - 1) * sp.pi / 2) * sp.Rational(n, n * n - 1)) for n in (2, 4, 6, 8)) and zero(sp.integrate(sp.sin(u_) ** 2, (u_, 0, sp.pi / 2)) - sp.pi / 4))
term = lambda n: n * n * pn(n)
check("標準1(3) 偶数の項はどれも 8E1/π² = 0.81E1 より大きく、減りながら近づく", all(term(n) > 8 / pi**2 for n in range(2, 2000, 2)) and shown(8 / pi**2, "0.81") and all(term(n) > term(n + 2) for n in range(2, 400, 2)))
check("標準1(3) 0.81E1 を下回らない（切り捨てても 8/π² > 0.81）", 8 / pi**2 > 0.81)
check("標準1(3) とびの高さ √2 φ1(L/2) = 2/√L", near(math.sqrt(2) * box(1, 0.5), 2))
rg1 = np.random.default_rng(1)  # 直後の粒子を K 個用意して1回ずつ測り、平均をとる（400 組の中央値。E1 が単位）
ne = np.arange(2, 2000001, 2, dtype=float)
cu, va = np.cumsum(np.r_[0.5, pn(ne)]), np.r_[1.0, ne**2]
md = [np.median([va[np.minimum(np.searchsorted(cu, rg1.random(K)), len(va) - 1)].mean() for _ in range(400)]) for K in (10, 100, 1000)]
check("標準1(3) 粒子の数を 10、100、1000 と増やすと、平均は落ち着かずに大きくなる", md[1] > 3 * md[0] and md[2] > 3 * md[1])
ramp = 4 / pi**2 * 100
check("標準1(4) 坂の分 (4/π²)(L/δ)E1：δ = L/100 で 400/π² ≈ 41、「約 40」", shown(ramp, "41") and abs(ramp - 40) < 1)


def e_ramp(dl):
    """境目を幅 dl の1次関数で 0 まで下げた波動関数の、規格化したエネルギー（E1 単位）"""
    b, k = 0.5 + dl / 2, 0.5 - dl / 2
    g = lambda s: 1.0 if s < k else (b - s) / dl
    f = lambda s: math.sqrt(2) * box(1, s) * g(s)
    df = lambda s: math.sqrt(2) * (math.sqrt(2) * pi * math.cos(pi * s) * g(s) - (0 if s < k else box(1, s) / dl))
    nn = quad(lambda s: f(s) ** 2, 0, k)[0] + quad(lambda s: f(s) ** 2, k, b)[0]
    return (quad(lambda s: df(s) ** 2, 0, k)[0] + quad(lambda s: df(s) ** 2, k, b)[0]) / nn / pi**2


check("標準1(4) 数値積分した全体のエネルギーは見積もり＋E1 くらい（41〜43 E1）で、δ を半分にするとほぼ2倍", 41 < e_ramp(0.01) < 43 and abs(e_ramp(0.005) / e_ramp(0.01) - 2) < 0.05)
s100 = 0.5 + sum(term(n) for n in range(2, 101, 2))
check("標準1 確かめ (3) の和を n = 100 までで止めると約 42E1", shown(s100, "42"))
check("標準1 確かめ 偶数の n の確率の和は 1/2", abs(sum(pn(n) for n in range(2, 400001, 2)) - 0.5) < 1e-5)
check("標準1 誤り1 規格化を忘れると E1 の確率 1/4、和は 1/2", near((cn[0] / math.sqrt(2)) ** 2, 0.25) and near(quad(lambda s: box(1, s) ** 2, 0, 0.5)[0], 0.5))
check("標準1 誤り3 3項で止めると 2.9E1。項は 1.44、0.92、0.86", shown(0.5 + term(2) + term(4), "2.9") and shown(term(2), "1.44") and shown(term(4), "0.92") and shown(term(6), "0.86"))
cr = [quad(lambda s: math.sqrt(2) * box(1, s) * box(n, s), 0.5, 1)[0] for n in range(1, 9)]
check("標準1 もう一歩 「右」が出ても確率は同じ", near(np.square(cr), np.square(cn[:8])))

# ── 標準2　1回の測定で、どちらの状態かを当てる ─────────────────────────
th, b_ = sp.symbols("theta beta", real=True)
Pw = (sp.cos(b_) ** 2 + sp.sin(th + b_) ** 2) / 2
check("標準2(2) P = [1 + sinθ sin(θ+2β)]/2", zero(sp.expand((Pw - (1 + sp.sin(th) * sp.sin(th + 2 * b_)) / 2).rewrite(sp.exp))))
okk = True
bs = np.linspace(-pi / 2, pi / 2, 100001)
for q in (0.2, pi / 6, 1.0, 1.4):
    pr = (np.cos(bs) ** 2 + np.sin(q + bs) ** 2) / 2
    okk &= abs(pr.max() - (1 + math.sin(q)) / 2) < 1e-8 and abs(bs[np.argmax(pr)] - (pi / 2 - q) / 2) < 1e-3
check("標準2(2) 最大は β = (90° − θ)/2 で (1 + sinθ)/2（β を総当たり）", okk)
okk = True
for _ in range(20000):  # 係数が複素数の基底も試し、最大をこえないことを見る
    v = rng.normal(size=2) + 1j * rng.normal(size=2)
    v /= np.linalg.norm(v)
    q = pi / 6
    a1, a2 = abs(v[0]) ** 2, abs(v.conj() @ np.array([math.cos(q), math.sin(q)])) ** 2
    okk &= (a1 + 1 - a2) / 2 <= 0.75 + 1e-12
check("標準2 もう一歩 係数が複素数の基底でも (1 + sinθ)/2 をこえない（θ = 30°、乱数 20000 組）", okk)
check("標準2(2) θ = 30° で β = 30°：u −30°、ψ1 0°、ψ2 30°、v 60° が 30° おき。当たる確率はどちらも 3/4", near(math.cos(pi / 6) ** 2, 0.75) and near(math.sin(pi / 3) ** 2, 0.75) and near((90 - 30) / 2, 30))
check("標準2(3) 最良 3/4、β = 0 で 5/8、言い切れる割合 1/8、最良のときのまちがい 1/4", near((1 + math.sin(pi / 6)) / 2, 0.75) and near((1 + math.sin(pi / 6) ** 2) / 2, 5 / 8) and near(math.sin(pi / 6) ** 2 / 2, 1 / 8))
ov = np.vdot(coh(1), coh(-1)).real
check("標準2(4) 重なり e^-2 = 0.135、sinθ = 0.991、当たる確率 0.995、まちがい約 0.5%", near(ov, math.exp(-2)) and shown(ov, "0.135") and shown(math.sqrt(1 - ov**2), "0.991") and shown((1 + math.sqrt(1 - ov**2)) / 2, "0.995") and shown(100 * (1 - math.sqrt(1 - ov**2)) / 2, "0.5"))
tail = 0.5 * math.erfc(2 / math.sqrt(2))
check("標準2(4) ガウス分布の片側 2σ の外は 0.023、位置で判定すると 0.977。まちがいは約5倍", shown(tail, "0.023") and shown(1 - tail, "0.977") and shown(1 - 0.023, "0.977") and shown(tail / ((1 - math.sqrt(1 - ov**2)) / 2), "5"))
check("標準2(4) 位置の分布の中心と標準偏差：⟨x⟩ = √2 ℓ、σx = ℓ/√2（α = 1）、比は 2", near(ev(coh(1), X), math.sqrt(2)) and near(math.sqrt(ev(coh(1), X @ X) - ev(coh(1), X) ** 2), 1 / math.sqrt(2)))
check("標準2 誤り1 θ = 30° では cos²θ も 3/4 で同じ値。θ → 0 では 1 になる", near(math.cos(pi / 6) ** 2, 0.75) and near(math.cos(1e-6) ** 2, 1))
check("標準2 誤り2 β = 0 で ψ2 を当てる確率 1/4、平均 5/8", near((1 + math.sin(pi / 6) ** 2) / 2, 0.625) and near(math.sin(pi / 6) ** 2, 0.25))
# (1) を行列で：重なり≠0 の2つを必ず分ける射影はない（3次元、階数 1・2 の射影を乱数で）
okk = True
p1, p2 = np.array([1, 0, 0]), np.array([math.cos(1.2), math.sin(1.2), 0])
for _ in range(5000):
    Q_, _r = np.linalg.qr(rng.normal(size=(3, 3)) + 1j * rng.normal(size=(3, 3)))
    for r in (1, 2):
        Pr = Q_[:, :r] @ Q_[:, :r].conj().T
        okk &= ((p1 @ Pr @ p1).real + 1 - (p2 @ Pr @ p2).real) / 2 <= (1 + math.sin(1.2)) / 2 + 1e-12
check("標準2(1) 重なりが 0 でなければ、どの射影演算子でも当たる確率は 1 より小さい（3次元、乱数）", okk and (1 + math.sin(1.2)) / 2 < 1)

# ── 標準3　何度も見張られる粒子（E0 = 0） ─────────────────────────────
H2 = np.array([[0, -1], [-1, 0]], complex)


def watched(phi, n):
    """位置を毎回測る：状態を左右の確率に分け、時間発展の行列から次の確率を作る"""
    T = np.abs(expm(-1j * H2 * phi)) ** 2
    p = np.array([1.0, 0.0])
    for _ in range(n):
        p = T @ p
    return p[0]


surv = lambda n: (abs(expm(-1j * H2 * pi / (2 * n))[0, 0]) ** 2) ** n
check("標準3(1) N = 1、2、4、10 で 0、0.25、0.53、0.78（0.854⁴、0.9755¹⁰）", abs(surv(1)) < 1e-12 and near(surv(2), 0.25) and shown(surv(4), "0.53") and shown(surv(10), "0.78") and shown(math.cos(pi / 8) ** 2, "0.854") and shown(math.cos(pi / 20) ** 2, "0.9755"))
check("標準3(1) 大きい N で 1 − π²/(4N)（N = 1000 で差 1e-5 以下）", abs(surv(1000) - (1 - pi**2 / 4000)) < 1e-5)
check("標準3(2) P_N = [1 + cos^N 2φ]/2（行列の計算と一致）", all(near(watched(q, n), (1 + math.cos(2 * q) ** n) / 2) for q in (0.1, 0.5, pi / 4, 1.2) for n in (1, 2, 5, 9)))
q = 0.37
check("標準3(2) 2区間：測らなければ cos²2φ、測れば cos⁴φ + sin⁴φ", near(abs(np.linalg.matrix_power(expm(-1j * H2 * q), 2)[0, 0]) ** 2, math.cos(2 * q) ** 2) and near(watched(q, 2), math.cos(q) ** 4 + math.sin(q) ** 4))
Dl, ta = 4.9e-5 * EV, 1.0e-13
fi = Dl * ta / HB
tc, t0 = HB**2 / (2 * Dl**2 * ta), pi * HB / (2 * Dl)
check("標準3(3) Δ = 7.84e-24 J、φ = 7.4e-3、時間 9.1e-10 s、測らないとき 2.1e-11 s、約43倍", shown(Dl, "7.84e-24") and shown(fi, "7.4e-3") and shown(tc, "9.1e-10") and shown(t0, "2.1e-11") and shown(tc / t0, "43"))
check("標準3(3) その回数だけ測ると P − 1/2 が 1/e 倍（数値）", abs(watched(fi, round(tc / ta)) - 0.5 - 0.5 / math.e) < 1e-4)
check("標準3(4) 間隔を半分にすると、同じ時間に移る確率がほぼ半分", abs((1 - watched(0.005, 20)) / (1 - watched(0.01, 10)) - 0.5) < 0.01)
check("標準3 確かめ N = 2、φ = 45° で 1/2 = 1/4 + 1/4、誤り1 の cos²2φ は 0", near(watched(pi / 4, 2), 0.5) and near(math.cos(pi / 2) ** 2, 0))
check("標準3 誤り2 N = 10 で (1) 0.78、(2) 0.80", shown(surv(10), "0.78") and shown(watched(pi / 20, 10), "0.80") and all(watched(pi / (2 * n), n) >= surv(n) - 1e-12 for n in range(1, 60)))
check("標準3 図1 φ = 9° で点は 0〜30 回目まで 1 から減り、1/2 より上", all(0.5 < watched(pi / 20, n + 1) < watched(pi / 20, n) for n in range(30)))

# ── 標準4　輪になった4つの井戸（Δ = 1） ────────────────────────────────
S4 = np.roll(np.eye(4), 1, axis=0)
M4 = np.zeros((4, 4))
for n in range(4):
    M4[(-n) % 4, n] = 1
H4 = np.zeros((4, 4))
for n in range(4):
    H4[(n + 1) % 4, n] = H4[(n - 1) % 4, n] = -1
check("標準4(2) S も M も H と交換する。S M|0> = |1>、M S|0> = |3> で交換しない", near(H4 @ S4, S4 @ H4) and near(H4 @ M4, M4 @ H4) and near((S4 @ M4)[:, 0], [0, 1, 0, 0]) and near((M4 @ S4)[:, 0], [0, 0, 0, 1]))
chi = lambda s: np.array([s ** (-n) for n in range(4)], complex) / 2
check("標準4(3) |χ_s> は S の固有値 s、H の固有値 −(s + 1/s) の固有ケット。S⁴ = 1、H = −(S + S⁻¹)", all(near(S4 @ chi(s), s * chi(s)) and near(H4 @ chi(s), -(s + 1 / s) * chi(s)) for s in (1, 1j, -1, -1j)) and near(np.linalg.matrix_power(S4, 4), np.eye(4)) and near(H4, -(S4 + S4.T)))
check("標準4(3) エネルギーは −2、0、0、2（対角化）。和は 0", near(np.linalg.eigvalsh(H4), [-2, 0, 0, 2]))
check("標準4(3) M は χ_i と χ_-i を入れかえ、χ_±1 を変えない", near(M4 @ chi(1j), chi(-1j)) and near(M4 @ chi(-1j), chi(1j)) and near(M4 @ chi(1), chi(1)) and near(M4 @ chi(-1), chi(-1)))
check("標準4(3) 表：2倍した係数は s = ±i で 1、∓i、−1、±i", near(2 * chi(1j), [1, -1j, -1, 1j]) and near(2 * chi(-1j), [1, 1j, -1, -1j]) and near(2 * chi(-1), [1, -1, 1, -1]))
okk = True
for q in (0.2, 0.9, pi / 4, pi / 2, 2.2):
    a = expm(-1j * H4 * q)[:, 0]
    okk &= near(a, [math.cos(q) ** 2, 1j * math.sin(q) * math.cos(q), -math.sin(q) ** 2, 1j * math.sin(q) * math.cos(q)])
check("標準4(4) 係数 cos²φ、i sinφ cosφ、−sin²φ、i sinφ cosφ（行列の指数関数と一致）", okk)
check("標準4(4) 2倍した係数の並びを4つ足すと 4、0、0、0。だから |0> は |χ_s> の和の 1/2", near(sum(2 * chi(s) for s in (1, 1j, -1, -1j)), [4, 0, 0, 0]) and near(sum(chi(s) for s in (1, 1j, -1, -1j)) / 2, [1, 0, 0, 0]))
check("標準4(4) φ = π/2 で井戸2に確率1。φ = π/4 で4つとも 1/4", near(abs(expm(-1j * H4 * pi / 2)[2, 0]) ** 2, 1) and near(np.abs(expm(-1j * H4 * pi / 4)[:, 0]) ** 2, [0.25] * 4) and max(abs(expm(-1j * H4 * q)[2, 0]) ** 2 for q in np.linspace(0, 1.5, 200)) < 0.999)
q = 0.02
a = np.abs(expm(-1j * H4 * q)[:, 0]) ** 2
check("標準4 確かめ 小さい φ で 1 − 2φ²、φ²、φ⁴", abs(a[0] - (1 - 2 * q * q)) < 1e-6 and abs(a[1] - q * q) < 1e-6 and abs(a[2] - q**4) < 1e-9)
bad = np.array([1j**n for n in range(4)]) / 2
check("標準4 誤り1 c_n = i^n/2 に S をかけると −i 倍で、エネルギーは同じ 0", near(S4 @ bad, -1j * bad) and near(H4 @ bad, 0))
w = np.array([1, 0, -1, 0]) / math.sqrt(2)
check("標準4 誤り2 (|0> − |2>)/√2 は H で 0、S で (|1> − |3>)/√2", near(H4 @ w, 0) and near(S4 @ w, np.array([0, 1, 0, -1]) / math.sqrt(2)))
check("標準4 誤り3 4 × (1/4)² = 1/4", near(4 * (1 / 4) ** 2, 0.25))
H22 = np.kron(H2, np.eye(2)) + np.kron(np.eye(2), H2)  # 正方形の頂点：横と縦の独立な行き来
check("標準4 もう一歩 横と縦の独立な2つの井戸の行き来で cos⁴φ、sin⁴φ（準位も −2、0、0、2）", near(np.abs(expm(-1j * H22 * 0.7)[:, 0]) ** 2, [math.cos(0.7) ** 4, (math.sin(0.7) * math.cos(0.7)) ** 2, (math.sin(0.7) * math.cos(0.7)) ** 2, math.sin(0.7) ** 4]) and near(np.linalg.eigvalsh(H22), [-2, 0, 0, 2]))
# (1) 縮退がなければ、H と交換する2つは必ず交換する（H の固有基底で対角になる）
Hd = np.diag([0.3, 1.1, 2.4, 3.9])
R1 = rng.normal(size=(4, 4))
com = Hd @ R1 - R1 @ Hd
check("標準4(1) 縮退のない H の固有基底では、[H, A] の (m, n) 成分は (E_m − E_n)A_mn。0 なら A は対角", near(com, (np.diag(Hd)[:, None] - np.diag(Hd)[None, :]) * R1))

# ── 標準5　時計になる観測量は、作れるか ───────────────────────────────
x, p, t = sp.symbols("x p t", real=True)
hs, m, F, eps, w0, ll = sp.symbols("hbar m F epsilon omega ell", positive=True)
g = sp.Function("g")
ph = lambda f: -sp.I * hs * sp.diff(f, x)
HF = lambda f: -(hs**2) / (2 * m) * sp.diff(f, x, 2) - F * x * f
check("標準5(3) [p/F, H] = iħ（一様な力）", zero(sp.expand(ph(HF(g(x))) / F - HF(ph(g(x))) / F - sp.I * hs * g(x))))
test = sp.exp(-((x - 1) ** 2)) * (1 + x)
aa = sp.Rational(1, 10)
ser = sum(aa**k / sp.factorial(k) * sp.diff(test, x, k) for k in range(12))
check("標準5(3) e^{a d/dx}ψ の級数は ψ(x + a)（12項、a = 0.1）", abs(sp.N((ser - test.subs(x, x + aa)).subs(x, 0.4))) < 1e-10)
sh = g(x + eps / F)
lhs = HF(sh)
rhs = (-(hs**2) / (2 * m) * sp.diff(g(x), x, 2) - F * x * g(x)).subs(x, x + eps / F).doit() + eps * sh
check("標準5(3) H をずらした関数にかけると、もとの H の結果 + ε：エネルギーが ε 上がる", zero(sp.expand((lhs - rhs).doit())))
# (2) [T, H] = iħ と同じ形の組 T = x、H = p（ħ = 1）で、[W, H] = −εW と期待値の変化を見る
e0 = 0.4
Wm = expm(1j * e0 * X)
v = np.zeros(D, complex)
v[:6] = rng.normal(size=6) + 1j * rng.normal(size=6)
v /= np.linalg.norm(v)
check("標準5(2) [W, H] = −εW（同じ交換関係の組 x、p の行列で、端から離れた所を見る）", near((Wm @ P - P @ Wm + e0 * Wm)[:40, :40], 0, 1e-8))
check("標準5(2) W をかけると期待値が +ε、W はユニタリ。ε < 0 なら下がる", near(ev(Wm @ v, P) - ev(v, P), e0, 1e-8) and near((Wm.conj().T @ Wm), np.eye(D), 1e-9) and near(ev(Wm.conj().T @ v, P) - ev(v, P), -e0, 1e-8))
check("標準5(2) [T², H] = 2iħT（積の規則）", near((X @ X @ P - P @ X @ X - 2j * X)[:80, :80], 0, 1e-9))
check("標準5(4) σ_A σ_E ≥ (ħ/2)|d⟨A⟩/dt| が乱数の状態で成り立つ（振動子、A = x）", all((lambda v: math.sqrt(ev(v, X @ X) - ev(v, X) ** 2) * math.sqrt(ev(v, np.diag(En**2).astype(complex)) - ev(v, np.diag(En).astype(complex)) ** 2) >= abs(ev(v, P)) / 2 - 1e-12)((lambda u: u / np.linalg.norm(u))(np.concatenate([rng.normal(size=8) + 1j * rng.normal(size=8), np.zeros(D - 8)]))) for _ in range(500)))
check("標準5 確かめ 1.0e3 V/m で F = 1.6e-16 N、1 eV で 1.0e-3 m、電位の差 1 V", shown(EV * 1.0e3, "1.6e-16") and shown(EV / (EV * 1.0e3), "1.0e-3") and near(1.0e3 * 1.0e-3, 1.0))
check("標準5 誤り1 右へずらすと −Fx は ε 下がる", zero(-F * (x + eps / F) - (-F * x) + eps))
T_ = lambda f: m * x / sp.Symbol("p0", positive=True) * f
H0 = lambda f: -(hs**2) / (2 * m) * sp.diff(f, x, 2)
check("標準5 もう一歩 [m x/p0, p²/2m] = iħ p/p0", zero(sp.expand(T_(H0(g(x))) - H0(T_(g(x))) - sp.I * hs * ph(g(x)) / sp.Symbol("p0", positive=True))))
check("標準5 図1 V の高さの差：0.42 × 2.4 = ずれ 2.4 に対する傾きどおり", near((1.45 - 0.42 * -1.1) - (1.45 - 0.42 * 1.3), 0.42 * 2.4))

# ── 標準6　行き来のしやすさを、全部足す（ħ = m = L = 1） ─────────────────────
V = sp.Function("V")
HV = lambda f: -(hs**2) / (2 * m) * sp.diff(f, x, 2) + V(x) * f
c1 = lambda f: x * HV(f) - HV(x * f)
check("標準6(1) [x, H] = iħp/m、[[x, H], x] = ħ²/m（V は任意の関数）", zero(sp.expand(c1(g(x)) - sp.I * hs / m * ph(g(x)))) and zero(sp.expand(c1(x * g(x)) - x * c1(g(x)) - hs**2 / m * g(x))))
Ha = np.diag(En).astype(complex)
check("標準6(2) [[x, H], x] = 2xHx − Hx² − x²H", near(((X @ Ha - Ha @ X) @ X - X @ (X @ Ha - Ha @ X)), 2 * X @ Ha @ X - Ha @ X @ X - X @ X @ Ha, 1e-6))
check("標準6(2) 調和振動子：n = 0、1、5、20 で和は 1/2。x_{n+1,n} = √((n+1)/2)", all(near(sum((En[j] - En[n]) * abs(X[j, n]) ** 2 for j in range(60)), 0.5) for n in (0, 1, 5, 20)) and near(X[6, 5], math.sqrt(3)) and near(X[4, 5], math.sqrt(2.5)))
# V を変えても同じ：x⁴ のポテンシャルを差分で解く
Ng = 900
gx = np.linspace(-6, 6, Ng)
dx = gx[1] - gx[0]
Hq = np.diag(1 / dx**2 + gx**4) - np.diag(np.full(Ng - 1, 0.5 / dx**2), 1) - np.diag(np.full(Ng - 1, 0.5 / dx**2), -1)
eq, vq = np.linalg.eigh(Hq)
xm = vq.T @ (gx[:, None] * vq)
check("標準6(2) V = x⁴ でも、n = 0、1、3 からの和は 1/2（差分法）", all(abs(np.sum((eq - eq[n]) * xm[:, n] ** 2) - 0.5) < 1e-3 for n in (0, 1, 3)))
xk = lambda k, n: quad(lambda s: box(k, s) * s * box(n, s), 0, 1, limit=300)[0]
Ek = lambda k: k * k * pi**2 / 2
fr = lambda k: 64 * k * k / (pi**2 * (k * k - 1) ** 3)
check("標準6(3) x_k1 = −(8L/π²)k/(k²−1)²（偶数）、奇数は 0。割合 f_k の式", all(near(xk(k, 1), -8 * k / (pi**2 * (k * k - 1) ** 2)) and near(2 * (Ek(k) - Ek(1)) * xk(k, 1) ** 2, fr(k), 1e-7) for k in (2, 4, 6)) and near([xk(3, 1), xk(5, 1)], 0))
check("標準6(3) f_2 = 256/(27π²) = 0.961（約96%）、f_4 = 1024/(3375π²) = 0.031、f_6 = 0.005、3つの和 0.997、全部で 1", near(fr(2), 256 / (27 * pi**2)) and near(fr(4), 1024 / (3375 * pi**2)) and shown(fr(2), "0.961") and shown(fr(4), "0.031") and shown(fr(6), "0.005") and shown(fr(2) + fr(4) + fr(6), "0.997") and shown(100 * fr(2), "96") and abs(sum(fr(k) for k in range(2, 4001, 2)) - 1) < 1e-9)
n2 = [2 * (Ek(k) - Ek(2)) * xk(k, 2) ** 2 for k in range(1, 40)]
check("標準6 確かめ n = 2 から：E1 への項は −0.961、和は 1", shown(n2[0], "-0.961") and abs(sum(n2) - 1) < 1e-3)
vx = quad(lambda s: box(1, s) ** 2 * (s - 0.5) ** 2, 0, 1)[0]
check("標準6(4) σx² = 1/12 − 1/(2π²) = 0.03267、上限 15.3、本当の値 3π²/2 = 14.8、比 0.97", near(vx, 1 / 12 - 1 / (2 * pi**2)) and shown(vx, "0.03267") and shown(1 / (2 * vx), "15.3") and shown(1.5 * pi**2, "14.8") and shown(1.5 * pi**2 * 2 * vx, "0.97") and shown(14.8 / 15.3, "0.97"))
check("標準6(4) Σ_{k≥2}|x_k1|² = σx²", abs(sum(xk(k, 1) ** 2 for k in range(2, 30)) - vx) < 1e-8)
check("標準6(4) 調和振動子では上限 ħ²/(mℓ²) = ħω で等号。x⁴ でも不等式が成り立つ", near(1 / (2 * 0.5), 1) and eq[1] - eq[0] <= 1 / (2 * xm[0] @ xm[0] - 2 * xm[0, 0] ** 2))
check("標準6 誤り1 符号を落とすと (2n+1)/2：n = 0 では同じ、n = 1 で 3 倍", near([sum(abs(En[j] - En[n]) * abs(X[j, n]) ** 2 for j in range(60)) for n in (0, 1)], [0.5, 1.5]))
x2w = quad(lambda s: box(1, s) ** 2 * s * s, 0, 1)[0]
check("標準6 誤り2 ⟨x²⟩ = 0.283、上限のはずの値が 1.8 で 14.8 より小さい", shown(x2w, "0.283") and shown(1 / (2 * x2w), "1.8"))

# ── 標準7　一様な力を、運動量で見る ──────────────────────────────
Th = (p**3 - (p - F * t) ** 3) / (6 * m * hs * F)
sol = g(p - F * t) * sp.exp(-sp.I * Th)
eq7 = sp.I * hs * sp.diff(sol, t) - (p**2 / (2 * m) * sol - sp.I * hs * F * sp.diff(sol, p))
check("標準7(1)(2) 解が iħφ_t = p²φ/2m − iħFφ_p を満たす。t = 0 で φ(p, 0)", zero(sp.expand(eq7.doit() * sp.exp(sp.I * Th))) and zero(Th.subs(t, 0)))
qq, ss = sp.symbols("q s", real=True)
check("標準7(2) ∫(q+Fs)²/2m ds = [(q+Ft)³ − q³]/(6mF)", zero(sp.integrate((qq + F * ss) ** 2 / (2 * m), (ss, 0, t)) - ((qq + F * t) ** 3 - qq**3) / (6 * m * F)))
check("標準7(2) 展開 3p²Ft − 3pF²t² + F³t³、F → 0 で位相 p²t/(2mħ)", zero(p**3 - (p - F * t) ** 3 - (3 * p**2 * F * t - 3 * p * F**2 * t**2 + F**3 * t**3)) and zero(sp.limit(Th, F, 0) - p**2 * t / (2 * m * hs)))
# 位置の格子で時間発展させ、運動量の分布が形を変えずにずれることを見る（ħ = m = F = σ = 1、分割法）
Ngx, Lx = 4096, 160.0
xs = (np.arange(Ngx) - Ngx / 2) * Lx / Ngx
ks = 2 * pi * np.fft.fftfreq(Ngx, Lx / Ngx)
ps = (2 * pi) ** -0.25 * np.exp(-xs**2 / 4) * (1 + 0.3 * xs)
ps = (ps / np.sqrt(np.sum(np.abs(ps) ** 2) * Lx / Ngx)).astype(complex)
f0 = np.abs(np.fft.fft(ps)) ** 2
dt = 0.002
cur = ps.copy()
kin, pot = np.exp(-1j * ks**2 / 2 * dt), np.exp(1j * xs * dt / 2)
for _ in range(1000):
    cur = pot * np.fft.ifft(kin * np.fft.fft(pot * cur))
f1 = np.abs(np.fft.fft(cur)) ** 2
order = np.argsort(ks)
shifted = np.interp(ks[order] - 2.0, ks[order], f0[order])
check("標準7(2) 位置の格子で t = 2 まで進めると、運動量の分布が形を変えずに Ft = 2 だけ動く", np.max(np.abs(f1[order] - shifted)) < 3e-3 * f0.max())
def sp_t(v, ph):
    w = np.exp(-1j * En * ph) * v
    return math.sqrt(ev(w, P @ P) - ev(w, P) ** 2)


sq = np.zeros(D, complex)  # 幅が2倍のガウス型（ばねの基底状態と幅が違う波束）を、振動子の固有ケットで展開
sq[0] = 1
for n in range(2, D, 2):
    sq[n] = sq[n - 2] * 0.6 * math.sqrt((n - 1) / n)
sq /= np.linalg.norm(sq)
check("標準7(3) ばねでは、幅の違う波束の σp が変わり（4分の1周期で4倍）、コヒーレント状態の σp は変わらない", near(sp_t(sq, pi / 2) / sp_t(sq, 0), 4, 1e-6) and near([sp_t(coh(1.5), q) for q in (0, 0.8, pi / 2)], [1 / math.sqrt(2)] * 3, 1e-9))
check("標準7(3) 図1 位置の幅 √(1 + (t/2)²)：t = 2、4 で √2、√5。中心 t²/2 = 2、8", near([math.sqrt(1 + (q / 2) ** 2) for q in (2, 4)], [math.sqrt(2), math.sqrt(5)]) and near([q * q / 2 for q in (2, 4)], [2, 8]))
E, E2 = sp.symbols("E E2", real=True)
uE = sp.exp(sp.I / (hs * F) * (E * p - p**3 / (6 * m))) / sp.sqrt(2 * sp.pi * hs * F)
check("標準7(4) u_E は p²u/2m − iħF u' = E u を満たす。|u_E|² = 1/(2πħF)", zero(sp.simplify((p**2 / (2 * m) * uE - sp.I * hs * F * sp.diff(uE, p) - E * uE) / uE)) and zero(sp.simplify(uE * sp.conjugate(uE)) - 1 / (2 * sp.pi * hs * F)))
Kc = 400.0
eg = np.linspace(-1, 1, 20001)
sinc = np.where(np.abs(eg) < 1e-12, 2 * Kc, 2 * np.sin(Kc * eg) / np.where(np.abs(eg) < 1e-12, 1, eg)) / (2 * pi)
check("標準7(4) ⟨E|E'⟩ はデルタ関数（範囲 ±400 で切った重なりに e^{-8E²} をかけて積分すると 1）", abs(np.sum(sinc * np.exp(-8 * eg**2)) * (eg[1] - eg[0]) - 1) < 2e-3)
xx = sp.simplify(hs * sp.diff(Th, p))
check("標準7 確かめ ħ∂Θ/∂p = [p² − (p−Ft)²]/(2mF) = pt/m − Ft²/2m、⟨p⟩ = Ft で Ft²/2m", zero(xx - (p**2 - (p - F * t) ** 2) / (2 * m * F)) and zero(xx - (p * t / m - F * t**2 / (2 * m))) and zero(xx.subs(p, F * t) - F * t**2 / (2 * m)))
check("標準7 確かめ 格子の計算でも ⟨x⟩ の増え方が Ft²/2m = 2（t = 2）", abs(np.sum(xs * (np.abs(cur) ** 2 - np.abs(ps) ** 2)) * Lx / Ngx - 2.0) < 1e-3)
check("標準7 誤り1 x = −iħ∂/∂p とすると、g(p + Ft) が方程式の微分の項を満たす（左へ動く）", zero(sp.expand((sp.I * hs * sp.diff(g(p + F * t), t) - sp.I * hs * F * sp.diff(g(p + F * t), p)).doit())))
check("標準7 誤り2 p = Ft で本当の位相 F²t³/(6mħ)、誤りは3倍", zero(Th.subs(p, F * t) - F**2 * t**3 / (6 * m * hs)) and zero((p**2 * t / (2 * m * hs)).subs(p, F * t) / Th.subs(p, F * t) - 3))

# ── 標準8　押して、放す（ℓ = ħ = ω = m = 1） ─────────────────────────────
okk = okk2 = True
for cc in (0.6, 1.0):
    Hp = np.diag(En).astype(complex) - math.sqrt(2) * cc * X  # −F x、F = √2 c
    B = A - cc * np.eye(D)
    okk2 &= near((B.conj().T @ B + np.eye(D) / 2 - cc**2 * np.eye(D) - Hp)[:120, :120], 0, 1e-9)
    ew, vw = np.linalg.eigh(Hp)
    for tau in (0.3, pi / 2, pi, 4.4, 2 * pi):
        st = vw @ (np.exp(-1j * ew * tau) * vw.conj().T[:, 0])
        al = cc * (1 - np.exp(-1j * tau))
        okk &= near(A @ st, al * st, 1e-8) and near(abs(al), 2 * cc * abs(math.sin(tau / 2)))
        okk &= near(abs(st[0]) ** 2, math.exp(-4 * cc**2 * math.sin(tau / 2) ** 2)) and near(ev(st, np.diag(En).astype(complex)) - 0.5, 4 * cc**2 * math.sin(tau / 2) ** 2, 1e-8)
check("標準8 与えた H' の書き直し（c = Fℓ/(√2ħω)）が正しい", okk2)
check("標準8(1)(2)(4) τ のあとは a の固有状態 α = c(1 − e^{−iωτ})、P0 = exp(−4c² sin²)、もらうエネルギー 4ħωc² sin²", okk)
check("標準8(2) T/4 で c(1 + i)（半径 √2 c）、T/2 で 2c、T で 0。はじめは虚部が正", near([1 - np.exp(-1j * q) for q in (pi / 2, pi, 2 * pi)], [1 + 1j, 2, 0]) and (1 - np.exp(-0.01j)).imag > 0)
l_ = sp.sqrt(hs / (m * w0))
cs = F * l_ / (sp.sqrt(2) * hs * w0)
check("標準8(3) ħω·4c² = 2F²/(mω²)、√2ℓ·2c = 2F/(mω²)", zero(hs * w0 * 4 * cs**2 - 2 * F**2 / (m * w0**2)) and zero(sp.sqrt(2) * l_ * 2 * cs - 2 * F / (m * w0**2)))
check("標準8(4) c = 1：T/2 で e^-4 = 0.018、T で 1", shown(math.exp(-4), "0.018") and near(math.exp(-4 * math.sin(pi) ** 2), 1))
# 古典のおもり（m = ω = F = 1）を小さな刻みで追う
xc, vc, hstep, W = 0.0, 0.0, 1e-4, 0.0
rec = {}
for i in range(1, int(round(2 * pi / hstep)) + 1):
    ac = 1 - xc
    xn = xc + vc * hstep + ac * hstep**2 / 2
    vc += (ac + 1 - xn) / 2 * hstep
    W += xn - xc
    xc = xn
    if i == int(round(pi / hstep)):
        rec["half"] = (xc, vc, W)
rec["full"] = (xc, vc, W)
check("標準8(4) 古典のおもり：T/2 で x = 2F/(mω²)、速さ 0、仕事 2F²/(mω²)。T で x = 0、速さ 0、仕事 0", near(rec["half"], [2, 0, 2], 2e-4) and near(rec["full"], [0, 0, 0], 2e-4))
tt = sp.Symbol("tau", positive=True)
check("標準8 確かめ τ → 0 で α ≈ icωτ、⟨p⟩ = (√2ħ/ℓ)cωτ = Fτ", zero(sp.limit(cs * (1 - sp.exp(-sp.I * w0 * tt)) / tt, tt, 0) - sp.I * cs * w0) and zero(sp.sqrt(2) * hs / l_ * cs * w0 - F))
check("標準8 誤り2 α = c とすると P0 = e^-1 = 0.37（τ によらない）", shown(math.exp(-1), "0.37"))
check("標準8 誤り1 中心 c の円なら ⟨x⟩ は 0 と 2√2ℓc のあいだ", near([math.sqrt(2) * (1 - 1), math.sqrt(2) * (1 + 1)], [0, 2 * math.sqrt(2)]))
check("標準8 誤り3 時計回りと反時計回りで |α| は同じ、はじめの虚部は負", near(abs(1 - np.exp(1j * 0.7)), abs(1 - np.exp(-1j * 0.7))) and (1 - np.exp(0.01j)).imag < 0)
check("標準8 もう一歩 c ≪ 1 で 1 − P0 ≈ 4c² sin²(ωτ/2)", abs((1 - math.exp(-4 * 0.01**2 * math.sin(0.6) ** 2)) / (4 * 0.01**2 * math.sin(0.6) ** 2) - 1) < 1e-3)

# ── 標準9　ばねを急に硬くして、また戻す（ω' = 4ω、ℓ' = ℓ/2） ─────────────────────
B9 = (X / 0.5 + 1j * 0.5 * P) / math.sqrt(2)
check("標準9(1) b = (5/4)a + (3/4)a†、25/16 − 9/16 = 1、a = (5/4)b − (3/4)b†", near(B9, 1.25 * A + 0.75 * Ad) and near(25 / 16 - 9 / 16, 1) and near(1.25 * B9 - 0.75 * B9.conj().T, A))
H9 = (P @ P + 16 * X @ X) / 2
g0 = basis(0)
check("標準9(2) ⟨b†b⟩ = 9/16、E = 17/4 ħω。運動 1/4、ポテンシャル 1/4 → 4", near(ev(g0, B9.conj().T @ B9), 9 / 16) and near(ev(g0, H9), 17 / 4) and near(ev(g0, P @ P / 2), 0.25) and near(ev(g0, 8 * X @ X), 4))
check("標準9(2) E/ω は 1/2 から 17/16（17/8 倍）。ゆっくりなら E = 4 × 1/2 = 2", near(17 / 4 / 4, 17 / 16) and near((17 / 16) / (1 / 2), 17 / 8) and near(4 * 0.5, 2))
# ゆっくり変えた古典の振動子（E/ω が保たれる）を数値で：ω を 1 から 4 へ、周期の約 100 倍かけて
xc, vc, Tn = 1.0, 0.3, 600.0
hstep = 2e-3
om = lambda s: 1 + 3 * (s / Tn) ** 2 * (3 - 2 * s / Tn)
e_in = (vc**2 + xc**2) / 2
for i in range(int(Tn / hstep)):
    vc -= om(i * hstep) ** 2 * xc * hstep / 2
    xc += vc * hstep
    vc -= om((i + 1) * hstep) ** 2 * xc * hstep / 2
check("標準9(2) 古典の振動子をゆっくり硬くすると E/ω が変わらない（1% 以内）", abs((vc**2 + 16 * xc**2) / 2 / 4 / e_in - 1) < 0.01)
y = sp.symbols("y", real=True)


def hovl(n):
    """もとの基底状態と、硬いばねの n 番目の固有関数の重なり（波動関数の数値積分）"""
    H_n = sp.lambdify(y, sp.hermite(n, 2 * y), "math")
    nrm = 1 / math.sqrt(2.0**n * math.factorial(n) * math.sqrt(pi) * 0.5)
    return quad(lambda s: pi**-0.25 * math.exp(-s * s / 2) * nrm * float(H_n(s)) * math.exp(-2 * s * s), -9, 9, limit=300)[0]


c9 = [hovl(n) for n in range(9)]
check("標準9(3) 確率 0.8、0、0.144、0、0.039（重なりの積分）。奇数は 0", near(c9[0] ** 2, 0.8, 1e-8) and near(c9[2] ** 2, 0.144, 1e-8) and shown(c9[4] ** 2, "0.039") and all(abs(c9[n]) < 1e-9 for n in (1, 3, 5, 7)))
check("標準9(3) 漸化式 c_{n+1} = (3/5)√(n/(n+1)) c_{n−1}（符号も）", all(near(c9[n + 1], 0.6 * math.sqrt(n / (n + 1)) * c9[n - 1], 1e-8) for n in (1, 3, 5, 7)))
check("標準9 確かめ 0.8 + 0.144 + 0.039 = 0.983、残りは 6 番目から", shown(c9[0] ** 2 + c9[2] ** 2 + c9[4] ** 2, "0.983"))
om1, om2 = sp.symbols("omega1 omega2", positive=True)
a1, a2 = m * om1 / hs, m * om2 / hs
gauss = sp.integrate((a1 * a2 / sp.pi**2) ** sp.Rational(1, 4) * sp.exp(-(a1 + a2) * y**2 / 2), (y, -sp.oo, sp.oo))
check("標準9 与えた重なりの式 2√(ω1ω2)/(ω1+ω2)。4 倍で 4/5、16 倍で 8/17", zero(gauss**2 - 2 * sp.sqrt(om1 * om2) / (om1 + om2)) and near(2 * 2 / 5, 0.8) and near(2 * 4 / 17, 8 / 17))
e9, v9 = np.linalg.eigh(H9)
hold = lambda q: v9 @ (np.exp(-1j * e9 * q) * (v9.conj().T @ g0))
hf, qr, ful = hold(pi / 4), hold(pi / 8), hold(pi / 2)
Nd = np.diag(np.arange(D)).astype(complex)
check("標準9(4) T'/2 で |0> に確率1。T'/4 で 8/17 = 0.47、⟨a†a⟩ = 225/64 = 3.5", near(abs(hf[0]) ** 2, 1, 1e-6) and near(abs(qr[0]) ** 2, 8 / 17, 1e-5) and shown(8 / 17, "0.47") and near(ev(qr, Nd), 225 / 64, 2e-3) and shown(225 / 64, "3.5"))
sx = lambda v: math.sqrt(ev(v, X @ X))
sp_ = lambda v: math.sqrt(ev(v, P @ P))
check("標準9(4) T'/4 で位置の広がり 1/4 倍、運動量の広がり 4 倍、積は ħ/2", near(sx(qr) / sx(g0), 0.25, 1e-3) and near(sp_(qr) / sp_(g0), 4, 1e-3) and near(sx(qr) * sp_(qr), 0.5, 1e-3))
check("標準9 確かめ (r + 1/r)/2、(r − 1/r)/2：r = 2 で 5/4、3/4、r = 1 で 1、0。17/4 − (1/4 − 1/64) = 257/64", near([(2 + 0.5) / 2, (2 - 0.5) / 2], [1.25, 0.75]) and near(17 / 4 - (1 / 4 - 1 / 64), 257 / 64) and near(257 / 64 - 0.5, 225 / 64) and near(ev(qr, 8 * X @ X), 0.25, 1e-3))
check("標準9 誤り1 ポテンシャルだけで 4ħω > 2ħω", ev(g0, 8 * X @ X) > 2)
wrong = 1.25 * B9 + 0.75 * B9.conj().T
check("標準9 誤り2 符号をまちがえると a にもどらない（a† が残る）。確率は同じ", not near(wrong, A, 0.1) and near((-0.6 * math.sqrt(0.5)) ** 2, (0.6 * math.sqrt(0.5)) ** 2))
check("標準9 誤り3 もとの周期の 1/4 は T' と等しく、|0> に確率1", near((2 * pi) / 4, 2 * pi / 4.0) and near(abs(ful[0]) ** 2, 1, 1e-6))
check("標準9 図1 幅 1/4、高さ 4 倍（面積は同じ）", near(1 / 0.25, 4) and near(0.25 * 4, 1))

sys.exit(0 if ok_all else 1)
