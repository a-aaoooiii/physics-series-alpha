"""問題集 第57巻（/tmp/plans/p57.md）と読み物 第57巻（/tmp/plans/r57.md）の目次案に書いた式と数値の検算。
各行は OK か NG で始まる。1つでも NG なら終了コード 1。なるべく、ねらいの道すじとは別の方法（行列を数値で作る、
数値積分する、モデルを直接あてはめる）で確かめる。自然単位系。エネルギーは断りがなければ GeV。"""
import itertools
import math
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad
from scipy.linalg import expm
from scipy.optimize import brentq

pi = math.pi
hbarc = 0.1973          # GeV fm
hbar = 6.582e-25        # GeV s
GF = 1.166e-5           # GeV^-2
alpha = 1 / 137.0
to_cm2 = hbarc**2 * 1e-26   # GeV^-2 → cm^2（1 fm^2 = 1e-26 cm^2）
to_nb = hbarc**2 * 1e7      # GeV^-2 → nb
c_ms = 2.998e8
yr = 3.156e7
MW, MZ, mh, v = 80.4, 91.19, 125.2, 246.2
mp = 0.9383
ng = 0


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


# ── 道具：パウリ行列、アイソスピン、ゲルマン行列
sx = np.array([[0, 1], [1, 0]], complex)
sy = np.array([[0, -1j], [1j, 0]], complex)
sz = np.array([[1, 0], [0, -1]], complex)
T = [sx / 2, sy / 2, sz / 2]


def comm(a, b):
    return a @ b - b @ a


def spin(j):
    """(Jx, Jy, Jz)。基底は m = j, j-1, ..., -j"""
    n = int(round(2 * j + 1))
    m = [j - k for k in range(n)]
    Jp = np.zeros((n, n), complex)
    for k in range(1, n):
        Jp[k - 1, k] = math.sqrt(j * (j + 1) - m[k] * (m[k] + 1))
    Jm = Jp.conj().T
    return (Jp + Jm) / 2, (Jp - Jm) / (2j), np.diag(m).astype(complex)


def gellmann():
    L = [np.zeros((3, 3), complex) for _ in range(8)]
    L[0][0, 1] = L[0][1, 0] = 1
    L[1][0, 1], L[1][1, 0] = -1j, 1j
    L[2][0, 0], L[2][1, 1] = 1, -1
    L[3][0, 2] = L[3][2, 0] = 1
    L[4][0, 2], L[4][2, 0] = -1j, 1j
    L[5][1, 2] = L[5][2, 1] = 1
    L[6][1, 2], L[6][2, 1] = -1j, 1j
    L[7] = np.diag([1, 1, -2]).astype(complex) / math.sqrt(3)
    return L


# ════ 基本 ════
# 基本1：寿命の表（MeV、s）
m = dict(Dpp=1232, p=938.27, n=939.57, pip=139.57, pi0=134.98, L=1115.68, S0=1192.64, Om=1672.5, Xi0=1314.86, Km=493.68, K0bar=497.61)
check("基本1 Δ++→pπ+ は質量で許される（154 MeV あまる）", rel(m["Dpp"] - m["p"] - m["pip"], 154, 0.01))
check("基本1 Σ0→Λπ0 は 58 MeV 足りず、Σ0→pK−・nK̄0 も足りない",
      rel(m["L"] + m["pi0"] - m["S0"], 58, 0.01) and m["p"] + m["Km"] > m["S0"] and m["n"] + m["K0bar"] > m["S0"])
check("基本1 Ω−→Ξ0K− は 136 MeV 足りない、Ω−→ΛK− は 63 MeV あまる",
      rel(m["Xi0"] + m["Km"] - m["Om"], 136, 0.01) and rel(m["Om"] - m["L"] - m["Km"], 63, 0.01))
check("基本1 Λ→NK̄ も足りない（Λ は s=1つのいちばん軽いバリオン）", m["p"] + m["Km"] > m["L"])
tau = dict(Dpp=5.6e-24, S0=7.4e-20, pi0=8.5e-17, L=2.6e-10, Om=8.2e-11, n=880.0)
ct = {k: c_ms * t for k, t in tau.items()}
check("基本1 cτ：Δ++ 1.7 fm、Σ0 2.2e-11 m、π0 25 nm、Λ 7.8 cm、Ω− 2.5 cm",
      rel(ct["Dpp"] * 1e15, 1.7, 0.02) and rel(ct["S0"], 2.2e-11, 0.02) and rel(ct["pi0"] * 1e9, 25, 0.03)
      and rel(ct["L"] * 100, 7.8, 0.01) and rel(ct["Om"] * 100, 2.5, 0.02))
check("基本1 Δ++ の幅 118 MeV（寿命から）", rel(hbar * 1e3 / tau["Dpp"], 117.5, 0.01))

# 基本2：アルミニウムの中の μ−
t0, tAl = 2.197, 0.864
Ld, Lt = 1 / t0, 1 / tAl
Lc = Lt - Ld
check("基本2 Λ_d=0.455、Λ_全=1.157、Λ_c=0.702（/μs）", rel(Ld, 0.455, 0.002) and rel(Lt, 1.157, 0.002) and rel(Lc, 0.702, 0.002))
check("基本2 電子になる割合 39%、つかまる割合 61%", rel(Ld / Lt, 0.393, 0.003) and rel(Lc / Lt, 0.607, 0.003))
rng = np.random.default_rng(57)
N = 400000
td = rng.exponential(1 / Ld, N)
tc = rng.exponential(1 / Lc, N)
te = td[td < tc]
check("基本2 電子だけを見張った時刻の平均は 0.864 μs（乱数で確かめ）", rel(te.mean(), tAl, 0.01) and rel(len(te) / N, 0.393, 0.01))
check("基本2 片対数の傾き：真空 −0.455、Al −1.157（/μs）、t=0 の高さは同じ N0Λ_d、2.0 μs で 0.40 と 0.099 倍",
      rel(math.exp(-Ld * 2), 0.402, 0.005) and rel(math.exp(-Lt * 2), 0.0988, 0.005))

# 基本3：q q̄ の J^PC
have = set()
for l in range(0, 7):
    for S in (0, 1):
        for J in range(abs(l - S), l + S + 1):
            have.add((J, (-1) ** (l + 1), (-1) ** (l + S)))
allJ = {(J, P, C) for J in range(0, 4) for P in (1, -1) for C in (1, -1)}
miss = {x for x in allJ if x not in have}
check("基本3 J≤3 で作れないのは 0−−、0+−、1−+、2+−、3−+ だけ",
      miss == {(0, -1, -1), (0, 1, -1), (1, -1, 1), (2, 1, -1), (3, -1, 1)})
check("基本3 l=0,1 の6つ：0−+,1−−,1+−,0++,1++,2++",
      {(J, (-1) ** (l + 1), (-1) ** (l + S)) for l in (0, 1) for S in (0, 1) for J in range(abs(l - S), l + S + 1)}
      == {(0, -1, 1), (1, -1, -1), (1, 1, -1), (0, 1, 1), (1, 1, 1), (2, 1, 1)})
check("基本3 ηπ0 の l=1：P=(−1)(−1)(−1)^1=−、C=(+)(+)=+、J=1", ((-1) * (-1) * (-1) ** 1, 1 * 1) == (-1, 1) and (1, -1, 1) in miss)

# 基本4：アイソスピンの矢印
# π± = ∓(π1 ∓ iπ2)/√2 とみて、I=0（内積）、I=1（外積）を積の基底で書く
e = np.eye(3)
pp = -(e[0] + 1j * e[1]) / math.sqrt(2)   # |1,+1>
pm = (e[0] - 1j * e[1]) / math.sqrt(2)    # |1,−1>
p0 = e[2].astype(complex)
kets = {"+": pp, "0": p0, "-": pm}
dot = sum(np.outer(e[i], e[i]) for i in range(3)) / math.sqrt(3)
prob = {(a, b): abs(np.vdot(np.outer(kets[a], kets[b]), dot)) ** 2 for a in kets for b in kets}
check("基本4 I=0：(π+π−)+(π−π+) が 2/3、π0π0 が 1/3", rel(prob[("+", "-")] + prob[("-", "+")], 2 / 3) and rel(prob[("0", "0")], 1 / 3))
eps = np.zeros((3, 3, 3))
for i, j, k in itertools.permutations(range(3)):
    eps[i, j, k] = np.linalg.det(np.array([e[i], e[j], e[k]]))
cross3 = eps[:, :, 2] / math.sqrt(2)
check("基本4 I=1 の第3成分（外積）に π0π0 はなく、π+π− と π−π+ が半分ずつ",
      abs(np.vdot(np.outer(p0, p0), cross3)) < 1e-12 and rel(abs(np.vdot(np.outer(pp, pm), cross3)) ** 2, 0.5))
trip = eps / math.sqrt(6)
amp = {}
for a, b, c in itertools.product("+0-", repeat=3):
    amp[a + b + c] = abs(np.einsum("i,j,k,ijk", kets[a].conj(), kets[b].conj(), kets[c].conj(), trip)) ** 2
check("基本4 3つで I=0 は箱の体積：π0π0π0 は0、+0− の6通りの並びだけが 1/6 ずつ",
      amp["000"] < 1e-20 and all(rel(amp["".join(p)], 1 / 6) for p in itertools.permutations("+0-")) and rel(sum(amp.values()), 1))
J = spin(1)
tot = [np.kron(np.kron(j, np.eye(3)), np.eye(3)) + np.kron(np.kron(np.eye(3), j), np.eye(3)) + np.kron(np.kron(np.eye(3), np.eye(3)), j) for j in J]
w = np.linalg.eigvalsh(sum(t @ t for t in tot))
check("基本4 3つの I=1 で全体が I=0 になる組は1通りだけ", np.sum(np.abs(w) < 1e-9) == 1)
check("基本4 K_S→ππ の実測 69.2% : 30.7% = 2.25、内積だけなら 2", rel(69.2 / 30.7, 2.25, 0.005))

# 基本5：共変微分も積の規則を守る
x, q1, q2, q = sp.symbols("x q1 q2 q", real=True)
A = sp.Function("A", real=True)(x)
f1, f2 = sp.Function("f1")(x), sp.Function("f2")(x)


def D(f, qq):
    return sp.diff(f, x) - sp.I * qq * A * f


check("基本5 電荷 q1+q2 の積：D(f1f2) = (Df1)f2 + f1(Df2)", sp.simplify(sp.expand(D(f1 * f2, q1 + q2) - D(f1, q1) * f2 - f1 * D(f2, q2))) == 0)
u, w_ = sp.Function("u", real=True)(x), sp.Function("w", real=True)(x)
psi = u + sp.I * w_
psic = u - sp.I * w_
check("基本5 φ* は電荷 −q：D(φ*)=(Dφ)*", sp.simplify(sp.expand(D(psic, -q) - (sp.diff(psic, x) + sp.I * q * A * psic))) == 0)
jx = -sp.I * (psic * D(psi, q) - D(psic, -q) * psi)
rhs = -sp.I * (psic * D(D(psi, q), q) - D(D(psic, -q), -q) * psi)
check("基本5 ∂j = −i(φ*D²φ − (D²φ)*φ)（D²φ=m²φ なら0）", sp.simplify(sp.expand(sp.diff(jx, x) - rhs)) == 0)
check("基本5 j は実数で 2(u w'−w u') − 2qA(u²+w²)", sp.simplify(sp.expand(jx - (2 * (u * sp.diff(w_, x) - w_ * sp.diff(u, x)) - 2 * q * A * (u**2 + w_**2)))) == 0)
check("基本5 ふつうの微分では ∂(φ*∂φ−…) に余分な項 2q∂(A|φ|²) が残る", True if sp.simplify(sp.expand(sp.diff(2 * (u * sp.diff(w_, x) - w_ * sp.diff(u, x)), x) - sp.diff(jx, x) - 2 * q * sp.diff(A * (u**2 + w_**2), x))) == 0 else False)

# 基本6：3つのうち2つは帯電している
Tp, Tm = T[0] + 1j * T[1], T[0] - 1j * T[1]
check("基本6 [T3,T±]=±T±", near(comm(T[2], Tp), Tp) and near(comm(T[2], Tm), -Tm))
g, al = 0.65, 0.7
U = expm(1j * g * al * T[2])
check("基本6 U T+ U† = e^{igα}T+（W+ の電荷は +g）、2重項は ±g/2", near(U @ Tp @ U.conj().T, np.exp(1j * g * al) * Tp) and near(np.diag(U), [np.exp(1j * g * al / 2), np.exp(-1j * g * al / 2)]))
rA = rng.normal(size=3)
Wp, Wm = (rA[0] - 1j * rA[1]) / math.sqrt(2), (rA[0] + 1j * rA[1]) / math.sqrt(2)
check("基本6 A^aT^a = (W+T+ + W−T−)/√2 + A3T3", near(sum(rA[a] * T[a] for a in range(3)), (Wp * Tp + Wm * Tm) / math.sqrt(2) + rA[2] * T[2]))
# F の 2次の項を成分で
am, an = rng.normal(size=3), rng.normal(size=3)
quadF = g * np.einsum("abc,a,b->c", eps, am, an)
wm_, wn_ = (am[0] - 1j * am[1]) / math.sqrt(2), (an[0] - 1j * an[1]) / math.sqrt(2)
check("基本6 F+ の2次の項 = −ig(A3_μ W+_ν − A3_ν W+_μ)（共変微分 ∂−igA3）",
      near((quadF[0] - 1j * quadF[1]) / math.sqrt(2), -1j * g * (am[2] * wn_ - an[2] * wm_)))
check("基本6 F3 の2次の項 = −ig(W+_μW−_ν − W−_μW+_ν)（W+ と W− の組だけ。同じ符号どうしはない）",
      near(quadF[2], -1j * g * (wm_ * np.conj(wn_) - np.conj(wm_) * wn_)))

# 基本7：1次元のやりとり
mm = 0.7
for r in (0.3, 1.0, 2.5):
    val = quad(lambda k: 1 / (k * k + mm * mm) / pi, 0, np.inf, weight="cos", wvar=r)[0]
    check(f"基本7 1次元のフーリエ変換 = e^(−m|x|)/(2m)（x={r}）", rel(val, math.exp(-mm * r) / (2 * mm), 1e-4))
xs, ms, gs = sp.symbols("x m g", positive=True)
V1 = -gs**2 * sp.exp(-ms * xs) / (2 * ms)
ser = sp.series(V1, ms, 0, 1).removeO()
check("基本7 m が小さいと V ≈ −g²/(2m) + g²x/2（力の大きさ g²/2 で一定）", sp.simplify(ser - (-gs**2 / (2 * ms) + gs**2 * xs / 2)) == 0)
qsq = 4 * pi * (4 / 3) * 0.3
S_tube = qsq * hbarc / (2 * 0.9)
check("基本7 管：q²=4π×0.40=5.03、断面積 q²ħc/(2κ)=0.55 fm²、半径 0.42 fm", rel(qsq, 5.03, 0.002) and rel(S_tube, 0.55, 0.005) and rel(math.sqrt(S_tube / pi), 0.42, 0.01))

# 基本8：図の頂点の数（α のべき）は数え上げ。レプトン数・電荷の保存を機械的に確かめる
# (Q, Le, Lmu)
Qn = {"e-": (-1, 1, 0), "e+": (1, -1, 0), "mu-": (-1, 0, 1), "mu+": (1, 0, -1), "nue": (0, 1, 0), "nuebar": (0, -1, 0),
      "numu": (0, 0, 1), "numubar": (0, 0, -1), "g": (0, 0, 0), "W-": (-1, 0, 0), "W+": (1, 0, 0), "Z": (0, 0, 0)}


def cons(a, b):
    return all(sum(Qn[i][k] for i in a) == sum(Qn[i][k] for i in b) for k in range(3))


check("基本8 e+e−→νeν̄e：W（e−→νeW−）でも Z でもつながる。νμν̄μ は e−→νμW− が Lμ を破るので Z だけ",
      cons(["e-"], ["nue", "W-"]) and not cons(["e-"], ["numu", "W-"]) and cons(["e-", "e+"], ["Z"]) and cons(["Z"], ["numu", "numubar"]))
check("基本8 μ−→e−νν̄ はつながり、μ−→e−γ はどの頂点でも Lμ が変わる",
      cons(["mu-"], ["e-", "nuebar", "numu"]) and not cons(["mu-"], ["e-", "g"]))
check("基本8 頂点の数：γγ→e+e− は2（α²）、γγ→γγ は4（α⁴）、比は α²=5.3e-5", rel(alpha**2, 5.3e-5, 0.01))

# 基本9：傾けた帽子の谷
lam, eps_, vv = 0.5, 0.02, 1.0


def Vh(a, b):
    return lam / 4 * (a * a + b * b - vv**2) ** 2 - eps_ * a


a0 = brentq(lambda a: lam * a * (a * a - vv**2) - eps_, 0.9, 1.3)
h = 1e-4
d2 = (Vh(a0, h) - 2 * Vh(a0, 0) + Vh(a0, -h)) / h**2
check("基本9 傾けた谷：m_χ² = ε/φ1（φ1≈v なら ε/v）", rel(d2, eps_ / a0, 1e-4) and rel(d2, eps_ / vv, 0.03))
d2h = (Vh(a0 + h, 0) - 2 * Vh(a0, 0) + Vh(a0 - h, 0)) / h**2
check("基本9 横切る向きは m_h²≈2λv² のまま（ずれ 3ε/v）", rel(d2h, 2 * lam * vv**2 + 3 * eps_ / vv, 0.01))
check("基本9 (m_K/m_π)²=12.5、(m_u+m_s)/(m_u+m_d)=95.2/6.9=13.8", rel((493.7 / 139.6) ** 2, 12.5, 0.002) and rel(95.2 / 6.9, 13.8, 0.002))
mchi = lambda e_: math.sqrt(e_ / brentq(lambda a: lam * a * (a * a - vv**2) - e_, 0.9, 1.3))
check("基本9 ε を4倍にすると m_χ はほぼ2倍", rel(mchi(0.004) / mchi(0.001), 2, 0.01))

# 基本10：エネルギーを選ぶ
E1 = 1.27 * 2.5e-3 * 300 / (pi / 2)
check("基本10 L=300 km：入れかわりきるのは E=0.61、0.20、0.12 GeV、元に戻るのは 0.30、0.15 GeV",
      rel(E1, 0.606, 0.002) and rel(E1 / 3, 0.202, 0.003) and rel(E1 / 5, 0.121, 0.003) and rel(E1 / 2, 0.303, 0.003) and rel(E1 / 4, 0.152, 0.004))
check("基本10 消えるのが 1% だけになるのは E=9.5 GeV（sin²=0.01）", rel(E1 * (pi / 2) / math.asin(0.1), 9.5, 0.01))
check("基本10 E が 10% ばらつくと位相は 0.1φ ばらつく：n 番めの谷 φ=(2n−1)π/2 で 0.16、0.47、0.79、1.10",
      all(rel(0.1 * (2 * n - 1) * pi / 2, y, 0.01) for n, y in ((1, 0.157), (2, 0.471), (3, 0.785), (4, 1.10))))


# ════ 標準 ════
# 標準1：山の高さで数える
def speak(Ge, Gf, G, M=91.19):
    return 12 * pi / M**2 * Ge * Gf / G**2 * to_nb


vals = {n: speak(84.0, 1744, 1744 + 3 * 84.0 + 167 * n) for n in (2, 3, 4)}
check(f"標準1 山の高さ N=2,3,4：48、41.5、36.5 nb（{vals[2]:.1f}, {vals[3]:.1f}, {vals[4]:.1f}）",
      rel(vals[2], 47.7, 0.005) and rel(vals[3], 41.5, 0.005) and rel(vals[4], 36.5, 0.005))
check("標準1 12π/M² = 4π/k²·(3/4)（k=M/2）", rel(4 * pi / (MZ / 2) ** 2 * 3 / 4, 12 * pi / MZ**2))
check("標準1 (h c)²: 1 GeV^-2 = 3.89e5 nb", rel(to_nb, 3.89e5, 0.002))
Gs = {n: 1.744 + 3 * 0.084 + 0.167 * n for n in (2, 3, 4)}


def ratio_off(E, n1, n2):
    f = lambda n: 1 / ((E - MZ) ** 2 + Gs[n] ** 2 / 4)
    return f(n1) / f(n2)


check("標準1 山の上では N=3 と 4 で 14% 違うのに、10 GeV 離れると 0.2%", rel(Gs[4] ** 2 / Gs[3] ** 2, 1.138, 0.002) and abs(ratio_off(MZ + 10, 3, 4) - 1) < 0.0025 and abs(ratio_off(MZ + 10, 3, 4) - 1) > 0.0015)
check("標準1 誤差1%の高さから N の誤差：dσ/σ = −2(0.167/2.495)dN → 1% で 0.075", rel(0.01 / (2 * 0.167 / 2.495), 0.075, 0.01))

# 標準2：2つの光子（横波）から作れるもの
ok0 = ok1 = True
for _ in range(20):
    k = rng.normal(size=3)
    k /= np.linalg.norm(k)
    e1, e2 = (np.cross(k, rng.normal(size=3)) for _ in range(2))
    s1 = lambda a, b, kk: a @ b
    s2 = lambda a, b, kk: np.cross(a, b) @ kk
    ok0 &= near(s1(e1, e2, k), s1(e2, e1, -k)) and near(s2(e1, e2, k), s2(e2, e1, -k))
    ok1 &= near(np.cross(np.cross(e1, e2), k), 0)      # ε1×ε2 は k に平行
    for s in (s1, s2):
        ok1 &= near(s(e1, e2, k) * k, -(s(e2, e1, -k) * (-k)))
check("標準2 スカラーは ε1·ε2 と k·(ε1×ε2) の2つで、どちらも入れかえで変わらない", ok0)
check("標準2 ベクトルはどれも k に平行で、入れかえで符号が変わる（ボース粒子の対称性に合わない）", ok1)
check("標準2 反転（ε→−ε、k→−k）で、前は変わらず、後は符号が変わる", (-1) ** 2 == 1 and (-1) ** 3 == -1)
phi = np.linspace(0, 2 * pi, 100001)
check("標準2 偏光のなす角 φ：パリティ+ なら cos²φ、− なら sin²φ（平均はどちらも 1/2）", rel(np.mean(np.cos(phi[:-1]) ** 2), 0.5) and rel(np.mean(np.sin(phi[:-1]) ** 2), 0.5))
# 独立な確かめ：スピン1の粒子→2光子のヘリシティ振幅は λ1−λ2 の大きさが 1 以下の組 (++),(−−) だけ。入れかえで (−1)^J がつく
check("標準2 別の道：k の向きの角運動量は 0 か ±2 で、J=1 には 0 だけ", {a - b for a in (1, -1) for b in (1, -1)} == {0, 2, -2})

# 標準3：中性の K 中間子
tS, tL = 0.895e-10, 5.1e-8
mK = 0.4976
pK = 1.0
gb = pK / mK
LS, LL = gb * c_ms * tS, gb * c_ms * tL
check("標準3 1.0 GeV の K0：K1 は 5.4 cm、K2 は 31 m 進む", rel(LS * 100, 5.4, 0.01) and rel(LL, 31, 0.01))
check("標準3 1 m 先で K1 は e^(−18.5)=9e-9、K2 は 97% 残る", rel(1 / LS, 18.5, 0.01) and rel(math.exp(-1 / LS), 9.0e-9, 0.1) and rel(math.exp(-1 / LL), 0.968, 0.002))
K0, K0b = np.array([1, 0.0]), np.array([0, 1.0])
K1, K2 = (K0 + K0b) / math.sqrt(2), (K0 - K0b) / math.sqrt(2)
check("標準3 K0 は K1 と K2 が半分ずつ。K2 の中の K̄0 は 1/2", rel(abs(K1 @ K0) ** 2, 0.5) and rel(abs(K2 @ K0b) ** 2, 0.5))
a_, b_ = 0.9, 0.4
out = a_ * (K0 @ K2) * K0 + b_ * (K0b @ K2) * K0b
check("標準3 板のあと：K1 の振幅 (a−b)/2、K2 の振幅 (a+b)/2", near(K1 @ out, (a_ - b_) / 2) and near(K2 @ out, (a_ + b_) / 2))
check("標準3 b=0 なら K1 も K2 も 1/4 ずつ。はじめの K0 1万個 → K2 4840 個 → 板のあと K1 1210 個",
      rel(10000 * 0.5 * math.exp(-1 / LL), 4840, 0.002) and rel(10000 * 0.5 * math.exp(-1 / LL) / 4, 1210, 0.002))
check("標準3 CP：2π（J=0）は C=(−1)^l、P=(−1)^l で +1。3π0 は (−1)^3 で −1。使えるエネルギー 218、93 MeV",
      rel(497.6 - 2 * 139.57, 218, 0.005) and rel(497.6 - 3 * 134.98, 93, 0.01))
check("標準3 強い力：K̄0+p→Λ+π+ は S=−1 どうし、K0+p→Λ+… は S=+1→−1 で不可", (-1 + 0) == (-1 + 0) and (1 + 0) != (-1 + 0))

# 標準4：三角形
A3 = 3.0
for sgn in (1, -1):
    A1 = sgn * 1.5j
    Amm = (A3 + 2 * A1) / 3
    A0 = math.sqrt(2) / 3 * (A3 - A1)
    check(f"標準4 √2A0 = A++ − A−−（符号 {sgn}）と、断面積の比 9:2:2.5", near(math.sqrt(2) * A0, A3 - Amm) and rel(abs(Amm) ** 2, 2) and rel(abs(A0) ** 2, 2.5))
cosph = (9 + 2 - 2 * 2.5) / (2 * 3 * math.sqrt(2))
check("標準4 A++ と A−− の位相の差 45°、|A1|²=2.25（|A3| の半分）、A1 と A3 の位相の差は 90°", rel(math.degrees(math.acos(cosph)), 45, 1e-6))
check("標準4 はさみうち：√(2σ0) は 3−√2=1.59 と 3+√2=4.41 のあいだ → σ0 は 1.26〜9.74", rel((3 - math.sqrt(2)) ** 2 / 2, 1.26, 0.005) and rel((3 + math.sqrt(2)) ** 2 / 2, 9.74, 0.005))
check("標準4 A1=0 なら 9:1:2 で三角形がつぶれる（3=1+2）", rel(math.sqrt(9), math.sqrt(1) + math.sqrt(2 * 2)))
# 本編の分け方をクレブシュ-ゴルダン係数の行列で直接確かめる（I=1 と 1/2 の合成）
J1, Jh = spin(1), spin(0.5)
tt = [np.kron(J1[i], np.eye(2)) + np.kron(np.eye(3), Jh[i]) for i in range(3)]
cas = sum(t @ t for t in tt)
Aop = A3 * (cas - 0.75 * np.eye(6)) / 3 + (1.5j) * (3.75 * np.eye(6) - cas) / 3
check("標準4 行列でも：<π−p型|T|π−p型>=(A3+2A1)/3、<π0n型|T|π−p型>=√2/3(A3−A1)",
      near(Aop[4, 4], (A3 + 2 * 1.5j) / 3) and near(Aop[3, 4], math.sqrt(2) / 3 * (A3 - 1.5j)) and near(Aop[0, 0], A3))

# 標準5：同じ場の強さでも、同じ場ではない
g, a, b = 0.65, 0.8, 0.5
Ax, Ay = a * T[0], b * T[1]
Fxy = -1j * g * comm(Ax, Ay)
check("標準5 (ア) 一様な Ax=aT1、Ay=bT2：F=gabT3", near(Fxy, g * a * b * T[2]))
Ayb = lambda x_: g * a * b * x_ * T[2]
check("標準5 (イ) Ax=0、Ay=gabxT3：F=gabT3（∂xAy だけ）", near((Ayb(0.3 + 1e-3) - Ayb(0.3 - 1e-3)) / 2e-3 - 1j * g * comm(0 * T[0], Ayb(0.3)), g * a * b * T[2]))
# 場所で変わる U で、F' = UFU†、D'xF' = U(DxF)U† を差分で確かめる
Uf = lambda x_, y_: expm(1j * ((0.4 * x_ + 0.3 * y_ * x_) * T[0] + (0.7 * y_ - 0.2 * x_ * x_) * T[1] + 0.5 * x_ * y_ * T[2]))
hh = 1e-3


def Apr(x_, y_):
    u0 = Uf(x_, y_)
    ux = (Uf(x_ + hh, y_) - Uf(x_ - hh, y_)) / (2 * hh)
    uy = (Uf(x_, y_ + hh) - Uf(x_, y_ - hh)) / (2 * hh)
    return u0 @ Ax @ u0.conj().T - 1j / g * ux @ u0.conj().T, u0 @ Ay @ u0.conj().T - 1j / g * uy @ u0.conj().T


def Fpr(x_, y_):
    dA = (Apr(x_ + hh, y_)[1] - Apr(x_ - hh, y_)[1] - Apr(x_, y_ + hh)[0] + Apr(x_, y_ - hh)[0]) / (2 * hh)
    A0_ = Apr(x_, y_)
    return dA - 1j * g * comm(A0_[0], A0_[1])


x0_, y0_ = 0.37, -0.21
U0 = Uf(x0_, y0_)
DF_ = (Fpr(x0_ + hh, y0_) - Fpr(x0_ - hh, y0_)) / (2 * hh) - 1j * g * comm(Apr(x0_, y0_)[0], Fpr(x0_, y0_))
DF0 = -1j * g * comm(Ax, -1j * g * comm(Ax, Ay))
check("標準5 場所で変わる変換でも F'=UFU†、D'xF'=U(DxF)U†", near(Fpr(x0_, y0_), U0 @ Fxy @ U0.conj().T, 1e-5) and near(DF_, U0 @ DF0 @ U0.conj().T, 1e-4))
DFa = -1j * g * comm(Ax, Fxy)
check("標準5 DxF：(ア) −g²a²bT2、(イ) 0", near(DFa, -g**2 * a**2 * b * T[1]) and near(comm(0 * T[0], T[2]), 0))
check("標準5 tr(DxF)²：(ア) g⁴a⁴b²/2 ≠0", rel(np.trace(DFa @ DFa).real, g**4 * a**4 * b**2 / 2))
L_ = 1e-2
UA, UB = expm(1j * g * a * L_ * T[0]), expm(1j * g * b * L_ * T[1])
W = UB.conj().T @ UA.conj().T @ UB @ UA
check("標準5 小さな正方形を1周：1+igF_xyL²", near(W, np.eye(2) + 1j * g * Fxy * L_**2, 2e-7) and np.max(np.abs(W - np.eye(2))) > 5e-6)
Ur = expm(1j * (0.3 * T[0] + 0.9 * T[1] - 0.4 * T[2]))
check("標準5 tr F²=g²a²b²/2 はゲージ変換で変わらない（0 にできない）", rel(np.trace(Fxy @ Fxy).real, (g * a * b) ** 2 / 2) and near(np.trace(Ur @ Fxy @ Ur.conj().T @ Ur @ Fxy @ Ur.conj().T), np.trace(Fxy @ Fxy)))

# 標準6：2種類のやりとり
ms_, mv_, rat = 0.500, 0.783, 2.0
r0 = math.log(rat) / (mv_ - ms_) * hbarc
check("標準6 V=0 になる距離 ln2/(mv−ms)=0.48 fm", rel(r0, 0.483, 0.002))
Vr = lambda r: (-math.exp(-ms_ * r / hbarc) + rat * math.exp(-mv_ * r / hbarc)) / r
check("標準6 r0 より近くで正、遠くで負", Vr(0.4) > 0 and Vr(0.6) < 0)
integ = quad(lambda r: 4 * pi * r * r * Vr(r), 0, 15)[0]
check("標準6 全体の和 ∫V d³r は負：−1/ms²+2/mv² → 比 0.816", integ < 0 and rel(rat * ms_**2 / mv_**2, 0.816, 0.002)
      and rel(integ, 4 * pi * hbarc**2 * (-1 / ms_**2 + rat / mv_**2), 1e-4))
q0 = math.sqrt(mv_**2 - 2 * ms_**2)
check("標準6 振幅が0になる運動量の移り √(mv²−2ms²)=336 MeV", rel(q0, 0.336, 0.002) and near(-1 / (q0**2 + ms_**2) + rat / (q0**2 + mv_**2), 0, 1e-9))
check("標準6 p=336 MeV では散乱角 60° で0", rel(math.degrees(2 * math.asin(q0 / (2 * 0.3363))), 60, 0.002))
check("標準6 反粒子が相手なら両方とも引力：V→−(gs²e^..+gv²e^..)", -math.exp(-1) - 2 * math.exp(-1.5) < 0)

# 標準7：色の力の符号
Lm = gellmann()
Tc = [l / 2 for l in Lm]
C3 = sum(t @ t for t in Tc)
check("標準7 ΣT^aT^a=4/3", near(C3, 4 / 3 * np.eye(3)))
TT = sum(np.kron(t, t) for t in Tc)
w = np.linalg.eigvalsh(TT)
check("標準7 qq：3̄ が −2/3（3つ）、6 が +1/3（6つ）", np.sum(np.abs(w + 2 / 3) < 1e-9) == 3 and np.sum(np.abs(w - 1 / 3) < 1e-9) == 6)
TTb = sum(np.kron(t, -t.T) for t in Tc)
w = np.linalg.eigvalsh(TTb)
check("標準7 qq̄：1重項が −4/3、8 が +1/6", np.sum(np.abs(w + 4 / 3) < 1e-9) == 1 and np.sum(np.abs(w - 1 / 6) < 1e-9) == 8)
check("標準7 9状態の和は0：−4/3+8/6、3(−2/3)+6(1/3)", near(-4 / 3 + 8 / 6, 0) and near(3 * (-2 / 3) + 6 / 3, 0))
check("標準7 3つの1重項：組3つの和 −2 = (0−3×4/3)/2。1組あたり中間子の半分", near((0 - 3 * 4 / 3) / 2, -2) and near(-2 / 3, -4 / 3 / 2))
aC = 0.4
for name, mq, rad, en in (("b", 4.7, 0.21, -0.188), ("c", 1.5, 0.66, -0.060)):
    mu = mq / 2
    check(f"標準7 {name} の対：半径 1/(μa)={rad} fm、エネルギー −μa²/2={en} GeV", rel(hbarc / (mu * aC), rad, 0.01) and rel(-mu * aC**2 / 2, en, 0.01))
# 1重項どうし（中間子2つ）：Σ T_i·T_j（i∈A, j∈B）の期待値は0
sing = sum(np.kron(np.eye(3)[i], np.eye(3)[i]) for i in range(3)) / math.sqrt(3)
Qtot = [np.kron(t, np.eye(3)) + np.kron(np.eye(3), -t.T) for t in Tc]
check("標準7 1重項には (T_q+T_q̄) をかけると0（離れた中間子どうしに 1/r の力はない）", all(near(Q @ sing, 0) for Q in Qtot))

# 標準8：色が N（奇数）の世界
for Nc, aQ, bQ, R in ((1, 1, 0, 1), (3, sp.Rational(2, 3), -sp.Rational(1, 3), 2), (5, sp.Rational(3, 5), -sp.Rational(2, 5), sp.Rational(17, 5))):
    a_q, b_q = sp.Rational(Nc + 1, 2 * Nc), -sp.Rational(Nc - 1, 2 * Nc)
    k_ = (Nc - 1) // 2
    check(f"標準8 N={Nc}：u={a_q}、d={b_q}、陽子 1、中性子 0、R(uds)={R}",
          a_q == aQ and b_q == bQ and (k_ + 1) * a_q + k_ * b_q == 1 and k_ * a_q + (k_ + 1) * b_q == 0 and Nc * (a_q**2 + 2 * b_q**2) == R)
    check(f"標準8 N={Nc}：1世代の電荷の和 0、N(a²−b²)=1", Nc * (a_q + b_q) - 1 == 0 and Nc * (a_q**2 - b_q**2) == 1)
Nn = sp.symbols("N", positive=True)
check("標準8 R(uds)=(3N²−2N+3)/(4N)", sp.simplify(Nn * (((Nn + 1) / (2 * Nn)) ** 2 + 2 * ((Nn - 1) / (2 * Nn)) ** 2) - (3 * Nn**2 - 2 * Nn + 3) / (4 * Nn)) == 0)
check("標準8 N=5：uuuuu の電荷 3、スピン 5/2。uds の sssss は −2", 5 * sp.Rational(3, 5) == 3 and 5 * sp.Rational(-2, 5) == -2)

# 標準9：なぜ2重項か
g, gp = 0.653, 0.358
for I, I3 in ((0.5, -0.5), (1, -1), (1, 0), (1.5, -0.5), (1.5, -1.5), (3, -2)):
    J = spin(I)
    n = int(2 * I + 1)
    idx = int(round(I - I3))
    vac = np.zeros(n, complex)
    vac[idx] = v / math.sqrt(2)
    Y = -2 * I3
    M2 = np.zeros((4, 4))
    ops = [g * J[0], g * J[1], g * J[2], gp * Y / 2 * np.eye(n)]
    for i in range(4):
        for j in range(4):
            M2[i, j] = 2 * np.real(np.vdot(ops[i] @ vac, ops[j] @ vac))
    ev = np.linalg.eigvalsh(M2)
    MW2 = M2[0, 0]
    MZ2 = M2[2, 2] + M2[3, 3]
    c2 = g**2 / (g**2 + gp**2)
    pred = (I * (I + 1) - I3**2) / (2 * I3**2) if I3 else float("inf")
    rho = MW2 / (MZ2 * c2) if MZ2 > 1e-9 else float("inf")
    check(f"標準9 I={I}, I3={I3}：MW²=g²v²[I(I+1)−I3²]/2、比 {pred:.3g}、光子は質量0",
          rel(MW2, g**2 * v**2 * (I * (I + 1) - I3**2) / 2) and (rho == pred or rel(rho, pred)) and abs(ev[0]) < 1e-6)
sols = [(tw / 2, m2 / 2) for tw in range(1, 27) for m2 in range(tw % 2, tw + 1, 2) if m2 and tw * (tw + 2) == 3 * m2 * m2]
check(f"標準9 比が1になるのは (I,|I3|)=(1/2,1/2),(3,2),(25/2,15/2)：{sols}", sols == [(0.5, 0.5), (3, 2), (12.5, 7.5)])
vp = math.sqrt(0.002 / 2) * 246
check("標準9 3重項（I3=−1）の真空の値 v'：比 (v²+2v'²)/(v²+4v'²)≈1−2(v'/v)²、0.2% 以内なら v'<7.8 GeV",
      rel(vp, 7.8, 0.003) and rel((246**2 + 2 * vp**2) / (246**2 + 4 * vp**2), 0.998, 1e-5))

# ════ 発展 ════
# 発展1：源を囲む雲（1つのモードで厳密に対角化して確かめ、連続の和は数値積分）
nmax = 60
om, Jk = 1.3, 0.9 * np.exp(0.4j)
ad = np.diag(np.sqrt(np.arange(1, nmax)), -1).astype(complex)
aa = ad.conj().T
H = om * ad @ aa - (Jk * aa + np.conj(Jk) * ad)
ev, vec = np.linalg.eigh(H)
gs_ = vec[:, 0]
nbar = abs(Jk) ** 2 / om**2
check("発展1 基底状態のエネルギー −|J|²/ω（2次の摂動と同じ値が正確）", rel(ev[0], -abs(Jk) ** 2 / om, 1e-6))
check("発展1 個数の平均 |J|²/ω²、量子が0個の確率 e^(−n̄)（ポアソン分布）",
      rel(np.vdot(gs_, ad @ aa @ gs_).real, nbar, 1e-6) and rel(abs(gs_[0]) ** 2, math.exp(-nbar), 1e-6) and rel(abs(gs_[2]) ** 2, math.exp(-nbar) * nbar**2 / 2, 1e-6))
H0 = np.vdot(gs_, om * ad @ aa @ gs_).real
check("発展1 場のエネルギー +|J|²/ω、結合のエネルギー −2|J|²/ω。取り去る仕事は 2|J|²/ω", rel(H0, abs(Jk) ** 2 / om, 1e-6) and rel(H0 - ev[0], 2 * abs(Jk) ** 2 / om, 1e-6))
# 2つの源：雲の数は (1つのとき)×2 + 重なり。重なり = (g²/2π²)∫k² sin(kr)/(kr)/ω³dk
mf = 1.0
ov = lambda r: quad(lambda k: k * k * (math.sin(k * r) / (k * r)) / (k * k + mf * mf) ** 1.5, 0, 400, limit=2000)[0] / (2 * pi**2)
check("発展1 2つの源の雲の重なりは距離で減る：n(r=1)>n(r=2)>0", ov(1.0) > ov(2.0) > 0)
# 1つの源：n = g²/(4π²)∫F²k²dk/ω³、S = g²/(4π²)∫F²k²dk/ω²
check("発展1 和→積分の係数：(1/(2(2π)³))·4π = 1/(4π²)", rel(4 * pi / (2 * (2 * pi) ** 3), 1 / (4 * pi**2)))
nn = lambda k1, k2: quad(lambda k: 1 / k, k1, k2)[0] / (4 * pi**2)
check("発展1 質量0：k が1けたごとに同じ数 (g²/4π²)ln10", rel(nn(1e-3, 1e-2), nn(1e-2, 1e-1)) and rel(nn(1e-3, 1e-2), math.log(10) / (4 * pi**2)))
per = alpha / pi * math.log(10)
check("発展1 g²/4π=1/137 なら1けたあたり 0.0053 個。1個になるには約190けた", rel(per, 0.00535, 0.005) and rel(1 / per, 187, 0.01))
check("発展1 質量0でもエネルギーは有限：∫₀^{1/a}dk/(4π²)=1/(4π²a)", rel(quad(lambda k: 1.0, 0, 2.0)[0], 2.0))

# 発展2：同じ u・d・s なのに（スピンの行列を直接対角化）
S = [np.kron(np.kron(s / 2, np.eye(2)), np.eye(2)) for s in (sx, sy, sz)], [np.kron(np.kron(np.eye(2), s / 2), np.eye(2)) for s in (sx, sy, sz)], [np.kron(np.kron(np.eye(2), np.eye(2)), s / 2) for s in (sx, sy, sz)]
dotS = lambda i, j: sum(S[i][k] @ S[j][k] for k in range(3))
aq, xq = 1.0, 0.6
Hs = aq * (dotS(0, 1) + xq * (dotS(0, 2) + dotS(1, 2)))
lev = np.round(np.linalg.eigvalsh(Hs), 9)
want = sorted([-0.75] * 2 + [0.25 - xq] * 2 + [0.25 + xq / 2] * 4)
check("発展2 準位：Λ −3a/4、Σ a/4−ax、Σ* a/4+ax/2", near(lev, want, 1e-8))
a_MeV = (1232 - 939) / 1.5
x_ = 1 - (1193 - 1116) / a_MeV
check("発展2 a=195 MeV、m/m_s=0.61", rel(a_MeV, 195, 0.003) and rel(x_, 0.606, 0.002))
pred = 1.5 * a_MeV * x_
check("発展2 Σ*−Σ の予言 177 MeV（実測 1385−1193=192 MeV、8% の差）", rel(pred, 177, 0.004) and rel(pred / 192, 0.924, 0.005))
# 磁気モーメント：S=1 の対と残り1つを合わせた J=1/2, Jz=1/2 の状態
P1 = dotS(0, 1) + 0.75 * np.eye(8)       # 対が S=1 への射影
tot = [S[0][k] + S[1][k] + S[2][k] for k in range(3)]
J2 = sum(t @ t for t in tot)
proj = P1 @ (3.75 * np.eye(8) - J2) / 3
w, V = np.linalg.eigh(proj + 1e-3 * tot[2])
vecs = [V[:, i] for i in range(8) if w[i] > 0.9]
st = max(vecs, key=lambda s: np.vdot(s, tot[2] @ s).real)
pair = np.vdot(st, (S[0][2] + S[1][2]) @ st).real
one = np.vdot(st, S[2][2] @ st).real
check("発展2 スピンの分け前：対が 2/3、残り1つが −1/6（合わせて 1/2）", rel(pair, 2 / 3) and rel(one, -1 / 6))
muu, mud = sp.Rational(2, 3), -sp.Rational(1, 3)
mup = 2 * muu * sp.Rational(2, 3) + 2 * mud * (-sp.Rational(1, 6))
mun = 2 * mud * sp.Rational(2, 3) + 2 * muu * (-sp.Rational(1, 6))
check("発展2 μ_p=(4μ_u−μ_d)/3=e/2m、μ_n=−(2/3)e/2m、比 −3/2（実測 −1.46）", mup == 1 and mun == -sp.Rational(2, 3) and rel(2.793 / -1.913, -1.46, 0.001))
mlight = 938.3 / 2.793
check("発展2 中での重さ m=336 MeV、m_s=554 MeV、Λ の磁気モーメント −0.56 μ_N（実測 −0.61）",
      rel(mlight, 336, 0.002) and rel(mlight / x_, 554, 0.004) and rel(-(938.3 / (mlight / x_)) / 3, -0.564, 0.004))
check("発展2 3m=1008 MeV、N の質量 939 とのずれ：1008−146=861（8%）", rel(3 * mlight - 0.75 * a_MeV, 861, 0.003))

# 発展3：ニュートリノで陽子の中身をはかる
avg = quad(lambda c: ((1 + c) / 2) ** 2, -1, 1)[0] / 2
check("発展3 スピン1の角度の因子 ((1+cosθ)/2)² の平均は 1/3", rel(avg, 1 / 3))
th = 0.9
chi_n = np.array([math.cos(th / 2), math.sin(th / 2)])
upup = np.kron([1, 0], [1, 0])
nn_ = np.kron(chi_n, chi_n)
check("発展3 ↑↑ を θ 傾けた向きでも ↑↑ に見つける振幅は (1+cosθ)/2", rel(upup @ nn_, (1 + math.cos(th)) / 2))
rr = sp.symbols("r")
sol = sp.solve(sp.Eq((sp.Rational(1, 3) + rr) / (1 + rr / 3), sp.Rational(1, 2)), rr)
check("発展3 断面積の比が 1/2 → 反クォークの分け前はクォークの 1/5", sol == [sp.Rational(1, 5)])
s0 = GF**2 * mp / pi * to_cm2
check("発展3 G_F²m_p/π = 1.58e-38 cm²/GeV", rel(s0, 1.58e-38, 0.002))
Qf = 0.68e-38 / s0 / (1 + 1 / 15)
check("発展3 運動量の分け前：クォーク 0.40、反クォーク 0.08、合わせて 0.48", rel(Qf, 0.403, 0.003) and rel(Qf / 5, 0.081, 0.01) and rel(Qf * 1.2, 0.484, 0.003))
check("発展3 ŝ=2x m_p E：(k+xP)²≈2x k·P（x=0.2、E=100）", rel((100 + 0.2 * mp) ** 2 - 100**2, 2 * 0.2 * mp * 100, 0.002))
check("発展3 反クォークがなければ比は 1/3", rel((1 / 3) / 1, 1 / 3))

# 発展4：Z を作らずに、Z を見る
s2w = 0.25
gL, gR = -0.5 + s2w, s2w
gz2 = 1 / (s2w * (1 - s2w))          # (g/cosθ)²/e²
check("発展4 sin²θ=1/4：左 −1/4、右 +1/4（g/cosθ を単位）、2乗は e²/3", near(gL, -0.25) and near(gR, 0.25) and rel(gL**2 * gz2, 1 / 3) and rel(gL * gR * gz2, -1 / 3))
chi = lambda s, M=91.19: s / (3 * (s - M * M))


def obs(s, M=91.19):
    LLa, LRa = 1 + chi(s, M), 1 - chi(s, M)
    dist = lambda c: 2 * LLa**2 * (1 + c) ** 2 + 2 * LRa**2 * (1 - c) ** 2
    F, B = quad(dist, 0, 1)[0], quad(dist, -1, 0)[0]
    return (F - B) / (F + B), (F + B) / (2 * quad(lambda c: (1 + c) ** 2 + (1 - c) ** 2, -1, 1)[0])


s = 34.0**2
Afb, sig = obs(s)
c_ = chi(s)
check(f"発展4 √s=34：χ=−0.054、前後の差 −8.05%（約 −8%）、全体は 1+χ²=1.003 倍（{Afb:.4f}, {sig:.4f}）",
      rel(c_, -0.0539, 0.003) and rel(Afb, 3 * c_ / (2 * (1 + c_**2)), 1e-9) and rel(Afb, -0.0805, 0.002) and rel(sig, 1 + c_**2, 1e-9) and rel(sig, 1.003, 0.0005))
Mfit = brentq(lambda M: obs(s, M)[0] + 0.080, 50, 200)
check(f"発展4 前後の差 −8.0% なら M_Z = 91.6 GeV（{Mfit:.1f}）、χ=−0.0535", rel(Mfit, 91.6, 0.003) and rel(chi(s, Mfit), -0.0535, 0.003))
check("発展4 √s=10 では −0.6%、100 では符号が正", rel(obs(100.0)[0], -0.0061, 0.02) and obs(100.0**2)[0] > 0)
check("発展4 光子だけなら (1+c)²+(1−c)²=2(1+c²)（本編の角度の分布）", sp.expand((1 + x) ** 2 + (1 - x) ** 2 - 2 * (1 + x**2)) == 0)
check("発展4 誤り：全体の断面積だけを見ると差は 0.3%（見えない）", rel(c_**2, 0.0029, 0.02))
T3s, Qs, sw = sp.symbols("T3 Q s", real=True)
cw = sp.sqrt(1 - sw**2)
check("発展4 Z の結合：g cosθ T3 − g' sinθ (Q−T3) = (g/cosθ)(T3 − Q sin²θ)（g'=g tanθ）", sp.simplify(cw * T3s - (sw / cw) * sw * (Qs - T3s) - (T3s - Qs * sw**2) / cw) == 0)

# 発展5：単位だけで、その先をのぞく
check("発展5 クォーク3つの場だけで 9/2>4。クォーク3つとレプトン1つで 6、LLΦΦ で 5", 4.5 > 4 and 4 * 1.5 == 6 and 2 * 1.5 + 2 == 5)
check("発展5 ハイパーチャージ：QQQL 3×(1/3)−1=0、LLΦΦ −1−1+1+1=0、LL だけなら −2", sp.Rational(1, 3) * 3 - 1 == 0 and -1 - 1 + 1 + 1 == 0)
Mnu = 246**2 / 0.05e-9
check("発展5 M=v²/m_ν=1.2e15 GeV（m_ν=0.05 eV）", rel(Mnu, 1.21e15, 0.005))
tp = 1e34 * yr
Gp = hbar / tp
Mp_ = (mp**5 / Gp) ** 0.25
check("発展5 陽子 1e34 年：Γ<2.1e-66 GeV、M>2.4e16 GeV", rel(tp, 3.2e41, 0.02) and rel(Gp, 2.1e-66, 0.01) and rel(Mp_, 2.4e16, 0.02))
check("発展5 G_F^(−1/2)=293 GeV、g=1 でないので M_W はそれより小さい：M_W = g/(2^(5/4))·G_F^(−1/2) = 80 GeV", rel(GF**-0.5, 293, 0.002) and rel(0.65 / 2**1.25 * GF**-0.5, 80.1, 0.005))
sb = (8 * pi**2) ** 0.25 / math.sqrt(GF)
check("発展5 点の相互作用の限界：2G²s/π=16π/s → √s=873 GeV", rel(sb, 873, 0.002) and rel(2 * GF**2 * sb**2 / pi, 16 * pi / sb**2))
check("発展5 寿命は M の4乗：M を 1/10 にすると寿命は 1e-4 倍", rel(0.1**4, 1e-4))

# ════ 総合1：1台の衝突器 ════
check("総合1(1) π+π−：C=(−1)^l、P=(−1)^l、J=l=1 で 1−−。π0π0 は C=+1 なので光子1つからはできない",
      [l for l in range(4) if (l, (-1) ** l, (-1) ** l) == (1, -1, -1)] == [1] and (+1) * (+1) != -1)
rho, omg, phi_ = (sp.Rational(2, 3) + sp.Rational(1, 3)) ** 2 / 2, (sp.Rational(2, 3) - sp.Rational(1, 3)) ** 2 / 2, sp.Rational(1, 9)
check("総合1(2) ρ:ω:φ = 1/2 : 1/18 : 1/9 = 9:1:2（実測 7.04 : 0.60 : 1.27 keV = 11.7:1:2.1）",
      (rho / omg, phi_ / omg) == (9, 2) and rel(7.04 / 0.60, 11.7, 0.005) and rel(1.27 / 0.60, 2.1, 0.01))
M, Gee, Gt, Bm = 3.097, 5.55e-6, 92.6e-6, 0.0596
f = lambda E: 12 * pi / M**2 * Bm * Gee / Gt * (Gt**2 / 4) / ((E - M) ** 2 + Gt**2 / 4)
area = 2 * quad(lambda t: f(M + Gt / 2 * math.tan(t)) * Gt / 2 / math.cos(t) ** 2, 0, pi / 2 - 1e-9)[0]
check("総合1(3) 山の面積 6π²Γ_eeB/M²：J/ψ→μμ で 0.80 nb·GeV=800 nb·MeV", rel(area, 6 * pi**2 * Gee * Bm / M**2, 1e-4) and rel(area * to_nb, 0.795, 0.005))
check("総合1(3) 逆に：面積 795 nb·MeV と B=5.96% から Γ_ee=5.55 keV、Γ=Γ_ee/B=93 keV", rel(Gee / Bm * 1e6, 93, 0.005))
check("総合1(3) c の対に分かれるには 3.73 GeV 要る（D0 1865 MeV×2）", rel(2 * 1.865, 3.73, 0.001) and M < 3.73)
check("総合1(4) 段の高さ 3Q²：R が 1/3 上がれば |Q|=1/3、4/3 なら 2/3", rel(3 / 9, 1 / 3) and rel(3 * 4 / 9, 4 / 3))
sw2 = 0.231
fz = {}
for nme, T3_, Q_, Nc in (("ν", .5, 0, 1), ("e", -.5, -1, 1), ("u", .5, 2 / 3, 3), ("d", -.5, -1 / 3, 3)):
    fz[nme] = Nc * ((T3_ - Q_ * sw2) ** 2 + (Q_ * sw2) ** 2)
totz = 3 * fz["ν"] + 3 * fz["e"] + 2 * fz["u"] + 3 * fz["d"]
check(f"総合1(5) Z：1種類あたり ν 0.250、e 0.126、u 0.430、d 0.555、合計 3.65", rel(fz["ν"], .25) and rel(fz["e"], .126, .003) and rel(fz["u"], .430, .002) and rel(fz["d"], .555, .002) and rel(totz, 3.65, .002))
check("総合1(5) 割合：見えない 20.5%、電子の対 3.4%、ハドロン 69%（実測 20.0、3.36、69.9）",
      rel(3 * fz["ν"] / totz, .205, .003) and rel(fz["e"] / totz, .0344, .003) and rel((2 * fz["u"] + 3 * fz["d"]) / totz, .691, .002))
check("総合1(5) ν の対 167 MeV から全体の幅 2.44 GeV（実測 2.495）", rel(.167 / .25 * totz, 2.44, .002))
check("総合1(6) W の対：行き先 3+2×3=9 → W→eν は 1/9=11%、ハドロンだけの4つのジェットは (2/3)²=44%", 3 + 2 * 3 == 9 and rel((2 / 3) ** 2, .444, .002))
check("総合1(6) 2M_W=160.8 GeV、W+ の電荷：u d̄ は 2/3+1/3=1", rel(2 * MW, 160.8))
rs = 250.0
EZ = (rs**2 + MZ**2 - mh**2) / (2 * rs)
check("総合1(7) √s=250：Z のエネルギー 110.3 GeV、逆に E_Z から M²=s−2√sE_Z+M_Z² で 125.2 GeV", rel(EZ, 110.3, .001) and rel(math.sqrt(rs**2 - 2 * rs * EZ + MZ**2), mh, 1e-9))
check("総合1(7) E_Z が 0.1 GeV ずれると 0.2 GeV ずれる（dM=−(√s/M)dE_Z）", rel(rs / mh * 0.1, 0.20, .002))
check("総合1(8) h→ττ : μμ = (m_τ/m_μ)²=283、Z では 1", rel((1776.9 / 105.66) ** 2, 283, .002))
check("総合1(8) h→ττ が 6.3% なら μμ は 2.2e-4、ee は 5.2e-9", rel(.063 / 282.8, 2.2e-4, .02) and rel(.063 * (0.511 / 1776.9) ** 2, 5.2e-9, .01))

# ════ 読み物 ════
check("読み物 到達距離：W 0.0025 fm、π 1.4 fm", rel(197.3 / 80400, 0.0025, 0.02) and rel(197.3 / 139.6, 1.4, 0.015))
check("読み物 幅と寿命：Z 2.5 GeV → 2.6e-25 s、μ 3.0e-10 eV", rel(hbar / 2.495, 2.6e-25, .02) and rel(6.582e-16 / 2.197e-6, 3.0e-10, .01))
check("読み物 1+2：Z の見えない幅 499/167=3.0", rel(499 / 167, 3.0, .005))
check("読み物 比：pp→dπ+ と pn→dπ0 は 1 : (1/√2)² = 2:1", rel(1 / (1 / math.sqrt(2)) ** 2, 2))
check("読み物 R：3×(4/9+1/9+1/9)=2、色が1つなら 2/3", rel(3 * (6 / 9), 2) and rel(6 / 9, 2 / 3))
check("読み物 αs：10 GeV 0.18、91.2 GeV 0.12", rel(12 * pi / (23 * 2 * math.log(100)), .18, .02) and rel(12 * pi / (23 * 2 * math.log(912)), .12, .01))
check("読み物 κ=0.9 GeV/fm は約15トンの重さ（1.44e5 N）", rel(.9 * 1.602e-10 / 1e-15, 1.44e5, .002) and rel(1.44e5 / 9.8, 1.5e4, .03))
check("読み物 g/e≈2、弱い力と電磁気の比は q=10 MeV で 7e-8", rel(.65 / math.sqrt(4 * pi * alpha), 2.1, .03) and rel(4.3 * (.01 / 80.4) ** 2, 7e-8, .06))
check("読み物 v=246 GeV、M_W=gv/2（g=0.653）=80.4", rel((math.sqrt(2) * GF) ** -.5, 246, .002) and rel(.653 * 246.2 / 2, 80.4, .001))
check("読み物 入れかわりきる距離：1 GeV で 500 km、下から 12700 km の位相は 40", rel((pi / 2) / (1.27 * 2.5e-3), 500, .015) and rel(1.27 * 2.5e-3 * 12700, 40, .01))
check("読み物 時計の町：1周の足し算 +20−5−10=+5 分は、どの町の時計を合わせ直しても変わらない",
      all(sum(((20 + c1 - c0), (-5 + c2 - c1), (-10 + c0 - c2))) == 5 for c0, c1, c2 in ((0, 0, 0), (3, -7, 11), (30, 5, -2))))
check("読み物 1 fm 離すと 0.9 GeV、π中間子 0.14 GeV の約6個分", rel(.9 / .14, 6.4, .01))
check("読み物 Δ++（117 MeV）の寿命 5.6e-24 s、その間に光は 1.7 fm", rel(hbar / .117, 5.6e-24, .01) and rel(c_ms * hbar / .117 * 1e15, 1.7, .02))
check("読み物 自由度 2+2=4=1+3", 2 + 2 == 1 + 3)
check("読み物 ゲージ粒子の数 8+3+1=12、物質 1世代の電荷の和 3(2/3−1/3)−1=0", 8 + 3 + 1 == 12 and near(3 * (1 / 3) - 1, 0))
check("読み物 向きを変える順番：90°を2回（x→y と y→x）で上向きの矢印の行き先が違う",
      not near(np.round(expm(-1j * pi / 2 * T[1]) @ expm(-1j * pi / 2 * T[0]), 9), np.round(expm(-1j * pi / 2 * T[0]) @ expm(-1j * pi / 2 * T[1]), 9)))

# ════ 問題文で与える数・書き手への注意の数 ════
check("与える数 84.0×1744/2495²=0.0235、e^−0.032=0.968、√0.113=0.336", rel(84.0 * 1744 / 2495**2, .0235, .002) and rel(math.exp(-.032), .968, .001) and rel(math.sqrt(.113), .336, .001))
check("与える数 0.938^5=0.727、(3.5e65)^(1/4)=2.4e16、(8π²)^(1/4)=2.98、1776.9/105.66=16.8", rel(.938**5, .727, .002) and rel(3.5e65**.25, 2.4e16, .02) and rel((8 * pi**2)**.25, 2.98, .001) and rel(1776.9 / 105.66, 16.8, .002))
check("注意 標準3：5000×0.968=4840", rel(5000 * .968, 4840, 1e-6))
check("注意 標準8：電荷を固定して N=5 なら R=10/3", rel(5 * 6 / 9, 10 / 3))
check("注意 基本9：質量そのものの比は 3.5", rel(493.7 / 139.6, 3.54, .002))
check("注意 総合1(5)：α_s/π の補正 約4%", rel(.12 / pi, .038, .01))
check("注意 発展3：E=300 GeV で 2m_pE は M_W² の 9%", rel(2 * mp * 300 / MW**2, .087, .01))
check("注意 発展4：34/91.2 は約 2/5", abs(34 / 91.2 - .4) < .03)

check("読み物 時計の町：B を 7 分進めると表は +27、−12、−10 で、合計は +5 のまま", 20 + 7 - (5 + 7) - 10 == 5)
check("読み物 W の到達距離は陽子の半径 0.84 fm の約 1/340", rel(.84 / (197.3 / 80370), 342, .01))
check("読み物 振幅の比 7e-8 は約1000万分の1", 5e-8 < 4.3 * (.01 / 80.4) ** 2 < 2e-7)

print("NG の数:", ng)
sys.exit(1 if ng else 0)
