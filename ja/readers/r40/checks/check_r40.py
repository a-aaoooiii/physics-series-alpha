#!/usr/bin/env python3
"""読み物 第40巻「量子力学Ⅲ」の検算。本文の式と数値、図の曲線のもとの式と図に書いた数を、
行列・積分・時間発展の計算（NumPy・SymPy・SciPy）で、本文の言い方とは別の道から確かめる。
図の式は readers/r40/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r40/checks/check_r40.py   （各行が OK なら合格）"""
import math
import pathlib
import re
import sys

import numpy as np
import sympy as sp
from scipy.integrate import quad
from scipy.linalg import expm

pi = math.pi
hbar = 1.054571817e-34
h = 2 * pi * hbar
eV = 1.602176634e-19
c0 = 2.99792458e8
bad = 0


def check(name, cond):
    global bad
    good = bool(cond)
    bad += not good
    print(("OK  " if good else "NG  ") + name)


def near(a, b, tol=1e-9):
    return float(np.max(np.abs(np.asarray(a) - np.asarray(b)))) <= tol


def rel(a, b, tol):
    return abs(a - b) <= tol * abs(b)


HERE = pathlib.Path(__file__).resolve().parent.parent
figs = (HERE / "figs.typ").read_text()
# ── 見取り図 ─────────────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\(.*\),\s*(\d)\)", figs))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5])

# ── 第1章：0.6φ₁ + 0.8φ₂（幅1の箱、E₁ を単位）──────────────────
phi = lambda n, x: math.sqrt(2) * math.sin(n * pi * x)  # noqa: E731
psi = lambda x: 0.6 * phi(1, x) + 0.8 * phi(2, x)  # noqa: E731
cs = [quad(lambda x, n=n: phi(n, x) * psi(x), 0, 1)[0] for n in range(1, 6)]
check("1章 係数を内積（積分）で取り出すと 0.6, 0.8, 0, 0, 0（図2.1 右の棒）", near(cs, [0.6, 0.8, 0, 0, 0], 1e-9))
P = [a * a for a in cs]
check("1章 確率 0.36 と 0.64、足すと1", near(P[:2], [0.36, 0.64]) and near(sum(P), 1))
dpsi2 = quad(lambda x: (0.6 * math.sqrt(2) * pi * math.cos(pi * x) + 0.8 * math.sqrt(2) * 2 * pi * math.cos(2 * pi * x)) ** 2, 0, 1)[0]
check("1章 平均 2.92 E₁（∫|ψ'|²dx / π² を直接積分）", near(dpsi2 / pi**2, 2.92, 1e-9))
check("1章 エネルギーは E₁, 4E₁, 9E₁（n²）", [n * n for n in (1, 2, 3)] == [1, 4, 9])
check("図1.1 つり合い：2.92 のまわりのモーメントが0", near(0.36 * (1 - 2.92) + 0.64 * (4 - 2.92), 0))
rng = np.random.default_rng(40)
draw = rng.choice([1, 4], size=400000, p=[0.36, 0.64])
check("1章 くり返し測ると平均が 2.92 に近づく（乱数 40 万回）", abs(draw.mean() - 2.92) < 0.01)
k, x, th = sp.symbols("k x theta", real=True)
hb = sp.symbols("hbar", positive=True)
w = sp.exp(sp.I * k * x)
check("1章 e^{ikx} を微分すると ik 倍、−iħ をかけると ħk 倍", sp.simplify(sp.diff(w, x) / w - sp.I * k) == 0 and sp.simplify(-sp.I * hb * sp.diff(w, x) / w - hb * k) == 0)
M = rng.normal(size=(5, 5)) + 1j * rng.normal(size=(5, 5))
Hm = M + M.conj().T
vs = [rng.normal(size=5) + 1j * rng.normal(size=5) for _ in range(20)]
check("1章 エルミートなら、どの状態でも期待値が実数。そうでない行列では虚数が出る", max(abs(np.vdot(v, Hm @ v).imag) for v in vs) < 1e-10 and max(abs(np.vdot(v, M @ v).imag) for v in vs) > 0.1)
# 輪：e^{iθ} をパリティで分ける
ip = lambda f, g: sp.integrate(sp.conjugate(f) * g, (th, -sp.pi, sp.pi))  # noqa: E731
run = lambda n: sp.exp(sp.I * n * th) / sp.sqrt(2 * sp.pi)  # noqa: E731
even, odd = sp.cos(th) / sp.sqrt(sp.pi), sp.sin(th) / sp.sqrt(sp.pi)
amp = lambda f, g: sp.simplify(sp.Abs(ip(f, g)) ** 2)  # noqa: E731
half = sp.Rational(1, 2)
check("1章・図1.3 運動量 p₁ の状態でパリティ ±1 は 1/2 ずつ", amp(even, run(1)) == half and amp(odd, run(1)) == half)
check("1章・図1.3 そのあとの運動量は、どちらの枝でも ±p₁ が 1/2 ずつ", all(amp(run(n), f) == half for n in (1, -1) for f in (even, odd)))
check("1章 cosθ = (e^{iθ} + e^{−iθ})/2、輪の上で ±p₁ の運動エネルギーは同じ", sp.simplify(sp.cos(th).rewrite(sp.exp) - (sp.exp(sp.I * th) + sp.exp(-sp.I * th)) / 2) == 0 and 1**2 == (-1) ** 2)

# ── 第2章：矢印 (0.6, 0.8) と2組の軸 ─────────────────────────
v = np.array([0.6, 0.8])
plus, minus = np.array([1, 1]) / math.sqrt(2), np.array([1, -1]) / math.sqrt(2)
ap, am = plus @ v, minus @ v
check("2章・図2.2 成分 0.99 と −0.14、2乗 0.98 と 0.02、和は1", round(ap, 2) == 0.99 and round(am, 2) == -0.14 and near([ap**2, am**2], [0.98, 0.02]) and near(ap**2 + am**2, 1))
R = np.array([[math.cos(pi / 4), -math.sin(pi / 4)], [math.sin(pi / 4), math.cos(pi / 4)]])
check("2章 足した向き・引いた向きは、左右の軸を 45° 回したもの（引いた向きは逆向き＝同じ状態）", near(R @ [1, 0], plus) and near(R @ [0, 1], -minus))
check("2章 展開 Σ|n⟩⟨n|ψ⟩ で元に戻る", near(plus * ap + minus * am, v))
H = np.array([[5.0, -1], [-1, 5]])
check("2章 表 5,−1：(1,0)→(5,−1)、(1,1)→(4,4)、(1,−1)→(6,−6)", near(H @ [1, 0], [5, -1]) and near(H @ [1, 1], [4, 4]) and near(H @ [1, -1], [6, -6]))
check("2章 固有値 4, 6（E₀ ∓ Δ、E₀ = 5、Δ = 1）", near(np.linalg.eigvalsh(H), [4, 6]))
E0s, Ds = sp.symbols("E0 Delta", positive=True)
ev = sp.Matrix([[E0s, -Ds], [-Ds, E0s]]).eigenvals()
check("2章 一般の表の固有値は E₀ ∓ Δ、足した状態が低いほう", set(map(sp.simplify, ev)) == {E0s - Ds, E0s + Ds} and near(H @ plus, 4 * plus))
U = np.column_stack([plus, minus])
check("2章 45° 回した軸で書くと、4 と 6 が斜めに並び、残りは0", near(U.T @ H @ U, np.diag([4, 6]), 1e-12))
check("2章 観測量の表は、行と列を入れかえて共役をとっても同じ", near(H, H.conj().T))
check("2章 壁が厚い（Δ = 0）と、どの状態もエネルギーは E₀ に決まっている（表が何倍かの操作になる）", near(np.array([[5.0, 0], [0, 5]]) @ v, 5 * v))
lam = h * c0 / (9.8e-5 * eV)
check(f"2章 アンモニア 2Δ = 9.8e-5 eV → 波長 {lam * 100:.2f} cm ≈ 1.3 cm", round(lam * 100, 1) == 1.3)
check("図2.1 曲線 0.6 sin πt + 0.8 sin 2πt（√(2/L) が単位）が軸の範囲 −0.65〜1.5 に入る", all(-0.65 < psi(t / 200) / math.sqrt(2) < 1.5 for t in range(201)))


# 図2.3：井戸（外の壁 ±1.5、まんなかの壁 |x| < 0.25、高さ 40、ħ²/(2m) = 1）
def pe(q):
    a = abs(q)
    return 0.833709 * (math.sin(2.200920 * (1.5 - a)) if a >= 0.25 else 0.164397 * math.cosh(5.929245 * q))


def po(q):
    if q <= -0.25:
        return 0.845138 * math.sin(2.249056 * (1.5 + q))
    if q >= 0.25:
        return -0.845138 * math.sin(2.249056 * (1.5 - q))
    return -0.845138 * 0.156098 * math.sinh(5.911154 * q)


n = 3000
xs = np.linspace(-1.5, 1.5, n + 1)[1:-1]
dx = xs[1] - xs[0]
V = np.where(np.abs(xs) < 0.25, 40.0, 0.0)
from scipy.linalg import eigh_tridiagonal  # noqa: E402

E, Y = eigh_tridiagonal(2 / dx**2 + V, -np.ones(len(xs) - 1) / dx**2, select="i", select_range=(0, 1))
fe, fo = np.array([pe(q) for q in xs]), np.array([po(q) for q in xs])
check("図2.3 φ+、φ− が、差分法で解いた1番目・2番目の状態と重なる（重なり > 0.9999）", abs(fe @ Y[:, 0]) * math.sqrt(dx) > 0.9999 and abs(fo @ Y[:, 1]) * math.sqrt(dx) > 0.9999)
check("図2.3 足した状態（節なし）のほうがエネルギーが低い", E[0] < E[1] and min(fe) > -1e-9)
left = (fe + fo) / math.sqrt(2)
right = (fe - fo) / math.sqrt(2)
check("図2.3 左の状態は x < 0 に 99% 以上、右の状態は x > 0 に 99% 以上（図は片側だけ描いてよい）", (left[xs < 0] ** 2).sum() * dx > 0.99 and (right[xs > 0] ** 2).sum() * dx > 0.99)

tail = lambda q: pe(0) / math.sqrt(2) * math.exp(-5.92 * (q + 0.32))  # noqa: E731
check("図2.3 左の図（井戸を 0.32 ずつ離したもの）：左の状態は壁の中でつながったまま減り、まんなかで山の2%以下", near(tail(-0.32), (pe(0) + po(0)) / math.sqrt(2), 1e-12) and tail(0) < 0.02 * max(left))

# ── 第3章：影 ─────────────────────────────────────────
Pp, Pm = np.outer(plus, plus), np.outer(minus, minus)
PL, PR = np.diag([1.0, 0]), np.diag([0, 1.0])
check("3章・図3.1 影 (0.6,0) と (0,0.8)、(0.7,0.7) と (−0.1,0.1)", near(PL @ v, [0.6, 0]) and near(PR @ v, [0, 0.8]) and near(Pp @ v, [0.7, 0.7]) and near(Pm @ v, [-0.1, 0.1]))
check("3章 影の影は同じ影、全部の影を足すと何もしない操作", near(Pp @ Pp, Pp) and near(Pm @ Pm, Pm) and near(Pp + Pm, np.eye(2)) and near(PL + PR, np.eye(2)))
check("3章 4×影 + 6×影 = (2.8,2.8) + (−0.6,0.6) = (2.2, 3.4) = 表をかけた答え", near(4 * Pp @ v, [2.8, 2.8]) and near(6 * Pm @ v, [-0.6, 0.6]) and near(H @ v, [2.2, 3.4]) and near(4 * Pp + 6 * Pm, H))
s = Pp @ v
check("3章 影の長さの2乗 0.49 + 0.49 = 0.98。長さを1に戻すと、足した向き", near(s @ s, 0.98) and near(s / np.linalg.norm(s), plus))
a3 = np.array([math.sqrt(0.5), 0.5, 0.5])  # (p₁, −p₁, 0)
pl = a3 * [1, 1, 0]
check("3章・図3.2 平面への影：確率 3/4、長さを1に戻すと 2/3 と 1/3（2対1のまま）", near(a3 @ a3, 1) and near(pl @ pl, 0.75) and near((pl / np.linalg.norm(pl)) ** 2, [2 / 3, 1 / 3, 0]))
for nb in (8, 32):
    comp = np.array([psi((i + 0.5) / nb) * math.sqrt(1 / nb) for i in range(nb)])
    exact = np.array([quad(lambda q: psi(q) ** 2, i / nb, (i + 1) / nb)[0] for i in range(nb)])
    check(f"3章・図3.3 {nb}区間：成分の2乗の和が1、区間の確率とのずれは最大 {max(abs(comp**2 - exact)):.4f}", near(comp @ comp, 1, 1e-12) and max(abs(comp**2 - exact)) < (0.02 if nb == 8 else 0.001))

big = [max(psi((i + 0.5) / nb) * math.sqrt(1 / nb) for i in range(nb)) for nb in (8, 32, 2048)]
check("3章 区間を細くすると成分は0へ近づき、幅の平方根で割ると ψ の高さにそろう", big[0] > big[1] > big[2] and big[2] < 0.05 and near(big[2] * math.sqrt(2048), max(psi(i / 9999) for i in range(10000)), 1e-4))

# ── 第4章：順番 ────────────────────────────────────────
f0 = x**2
check("4章 x×(x²)' = 2x²、(x·x²)' = 3x²、差 −x²、−iħ をかけて iħx²", sp.expand(x * sp.diff(f0, x)) == 2 * x**2 and sp.expand(sp.diff(x * f0, x)) == 3 * x**2 and sp.expand(-sp.I * hb * (x * sp.diff(f0, x) - sp.diff(x * f0, x))) == sp.I * hb * x**2)
F = sp.Function("f")(x)
p_ = lambda g: -sp.I * hb * sp.diff(g, x)  # noqa: E731
check("4章 どの関数でも (x̂p̂ − p̂x̂)f = iħf", sp.simplify(x * p_(F) - p_(x * F) - sp.I * hb * F) == 0)
check("4章 x̂p̂² − p̂²x̂ = 2iħp̂（2m で割り iħ で割ると p̂/m）", sp.simplify(x * p_(p_(F)) - p_(p_(x * F)) - 2 * sp.I * hb * p_(F)) == 0)
Vx = sp.Function("V")(x)
check("4章 (p̂V − Vp̂)f/(iħ) = −V'f（運動量の変わる割合＝力）", sp.simplify((p_(Vx * F) - Vx * p_(F)) / (sp.I * hb) + sp.diff(Vx, x) * F) == 0)
# 輪の上（基底 n = −3..3）：p = n、P は n → −n、H = n²
ns = np.arange(-3, 4)
pn, Hn, Pn = np.diag(ns.astype(float)), np.diag(ns.astype(float) ** 2), np.fliplr(np.eye(7))
check("4章 輪の上：H は p ともパリティとも交換、p とパリティは交換しない", near(Hn @ pn, pn @ Hn) and near(Hn @ Pn, Pn @ Hn) and not near(pn @ Pn, Pn @ pn))
check("4章 左右を入れかえると運動量の符号が逆（PpP = −p）", near(Pn @ pn @ Pn, -pn))
flat = np.eye(7)[3]
check("4章 輪の上の平らな波は、交換しない p とパリティの両方が決まった状態（0 と +1）", near(pn @ flat, 0 * flat) and near(Pn @ flat, flat))
check("4章 左の軸の矢印は、エネルギーの軸で半々", near([(plus @ [1, 0]) ** 2, (minus @ [1, 0]) ** 2], [0.5, 0.5]))


def unc(A, B, q):
    mean = lambda O: np.vdot(q, O @ q)  # noqa: E731
    sd = lambda O: math.sqrt(max((mean(O @ O) - mean(O) ** 2).real, 0))  # noqa: E731
    return sd(A) * sd(B) - 0.5 * abs(mean(A @ B - B @ A))


okk = True
for _ in range(300):
    A = rng.normal(size=(4, 4)) + 1j * rng.normal(size=(4, 4))
    B = rng.normal(size=(4, 4)) + 1j * rng.normal(size=(4, 4))
    q = rng.normal(size=4) + 1j * rng.normal(size=4)
    okk &= unc(A + A.conj().T, B + B.conj().T, q / np.linalg.norm(q)) > -1e-9
check("4章 一般の不確定性関係（でたらめな観測量と状態 300 組）", okk)
D2 = np.diag([-1.0, 1.0])
check("4章 交換しない量でも、右辺が0になる状態がある（左右の量と H、成分が実数の状態）", not near(D2 @ H, H @ D2) and abs(v @ (D2 @ H - H @ D2) @ v) < 1e-12)
# 時間発展（ħ = 1）
Ut = lambda t: expm(-1j * H * t)  # noqa: E731
check("4章 エネルギーの確率は待っても変わらない（0.98 と 0.02 のまま）", all(near([abs(plus @ Ut(t) @ v) ** 2, abs(minus @ Ut(t) @ v) ** 2], [0.98, 0.02], 1e-10) for t in (0.3, 1.0, 2.7)))
check("4章 位相の差（2Δt/ħ）が半回転で右に移りきり、1回転で左に戻る", near(abs(Ut(pi / 2) @ [1, 0]) ** 2, [0, 1], 1e-10) and near(abs(Ut(pi) @ [1, 0]) ** 2, [1, 0], 1e-10))
check("図4.3 左 cos²(πu)、右 sin²(πu)（u は位相の差÷1回転）", all(near(abs(Ut(pi * u) @ [1, 0]) ** 2, [math.cos(pi * u) ** 2, math.sin(pi * u) ** 2], 1e-10) for u in np.linspace(0, 2, 17)))
check("4章 低い状態から高い状態を引くと、右の状態", near((plus - minus) / math.sqrt(2), [0, 1]))
tm = pi * hbar / (9.8e-5 * eV)
check(f"4章 アンモニアが移りきる時間 {tm:.2e} s ≈ 2e-11 s", rel(tm, 2e-11, 0.07))
A = np.array([[1.0, 2 - 1j], [2 + 1j, -1.0]])
t, dt = 0.7, 1e-6
AH = lambda t: Ut(t).conj().T @ A @ Ut(t)  # noqa: E731
check("4章 変化の割合 ＝ H との交換子÷(iħ)。2つの描像で期待値が同じ", near((AH(t + dt) - AH(t - dt)) / (2 * dt), (AH(t) @ H - H @ AH(t)) / 1j, 1e-6) and near(np.vdot(Ut(t) @ v, A @ Ut(t) @ v), np.vdot(v, AH(t) @ v), 1e-12))
check("図4.4 矢印と軸の角：20° − 0° ＝ 50° − 30°", 20 - 0 == 50 - 30)
# 図4.1：本の向き。回す (x,y,z)→(z,y,−x)、倒す (x,y,z)→(x,z,−y)
turn, fall = (lambda q: (q[2], q[1], -q[0])), (lambda q: (q[0], q[2], -q[1]))
cover, spine = (0, 0, 1), (-1, 0, 0)
check("図4.1 回して倒すと表紙は右・背は上、倒して回すと表紙は上・背は手前", fall(turn(cover)) == (1, 0, 0) and fall(turn(spine)) == (0, 1, 0) and turn(fall(cover)) == (0, 1, 0) and turn(fall(spine)) == (0, 0, 1))
rot = lambda g: np.array([g(e) for e in ((1, 0, 0), (0, 1, 0), (0, 0, 1))]).T  # noqa: E731
check("図4.1 どちらも本当の回転（行列式1、90° を4回で元に戻る）", all(near(np.linalg.det(rot(g)), 1) and near(np.linalg.matrix_power(rot(g), 4), np.eye(3)) for g in (turn, fall)))

# ── 第5章：はしごとコヒーレント状態（ℓ = ħ = ω = 1）────────────────
N = 80
a = np.diag(np.sqrt(np.arange(1, N)), 1).astype(complex)
ad = a.conj().T
X, Pq = (a + ad) / math.sqrt(2), 1j * (ad - a) / math.sqrt(2)
cut = slice(0, N - 5)
eqc = lambda A, B: near(A[cut, cut], B[cut, cut], 1e-9)  # noqa: E731
I = np.eye(N)
check("5章 3² + 4² = (3 − 4i)(3 + 4i) = 25", 3**2 + 4**2 == 25 == (3 - 4j) * (3 + 4j))
check("5章 [X̂, P̂] = i、(X̂ − iP̂)(X̂ + iP̂) = X̂² + P̂² − 1", eqc(X @ Pq - Pq @ X, 1j * I) and eqc((X - 1j * Pq) @ (X + 1j * Pq), X @ X + Pq @ Pq - I))
q1 = sp.symbols("y", real=True)
G = sp.Function("g")(q1)
Xa = lambda g: q1 * g  # noqa: E731
Pa = lambda g: -sp.I * sp.diff(g, q1)  # noqa: E731
lhs = Xa(Xa(G) + sp.I * Pa(G)) - sp.I * Pa(Xa(G) + sp.I * Pa(G))
check("5章 同じ式を、微分の演算子でも確かめる", sp.simplify(lhs - (q1**2 * G + Pa(Pa(G)) - G)) == 0)
mm, ww, yy = sp.symbols("m omega x", positive=True)
ell = sp.sqrt(hb / (mm * ww))
check("5章 (ħω/2)(X̂² + P̂²) の係数：ħ²/(mℓ²) = ħω、mω²ℓ² = ħω", sp.simplify(hb**2 / (mm * ell**2) - hb * ww) == 0 and sp.simplify(mm * ww**2 * ell**2 - hb * ww) == 0)
Hh = (X @ X + Pq @ Pq) / 2
Nn = ad @ a
check("5章 H = a†a + 1/2、固有値 0.5, 1.5, 2.5, …", eqc(Hh, Nn + I / 2) and near(np.linalg.eigvalsh(Hh[: N - 1, : N - 1])[:5], [0.5, 1.5, 2.5, 3.5, 4.5], 1e-9))
check("5章 a と N の食いちがいは a の1つ分", eqc(a @ Nn - Nn @ a, a))
e = lambda j: I[:, j].astype(complex)  # noqa: E731
check("5章 3段目に a をほどこすと √3 × 2段目、0段目では長さ0、a† で1段上がる", near(a @ e(3), math.sqrt(3) * e(2)) and near(a @ e(0), 0 * e(0)) and near(ad @ e(2), math.sqrt(3) * e(3)))
check("5章 2.5 段目から下がると −0.5（負）、2段目からは 0 で止まる", [2.5 - j for j in range(4)] == [2.5, 1.5, 0.5, -0.5] and [2 - j for j in range(3)] == [2, 1, 0])
check("図5.1 準位の端 y = √(2n+1) で y²/2 = n + 1/2", all(near((2 * j + 1) / 2, j + 0.5) for j in range(5)))
g0 = lambda y: math.exp(-y * y / 2) / pi**0.25  # noqa: E731
g1 = lambda y: math.sqrt(2) * y * g0(y)  # noqa: E731
rho01 = lambda y, ct: (1 + 2 * y * y + 2 * math.sqrt(2) * y * ct) * math.exp(-y * y) / (2 * math.sqrt(pi))  # noqa: E731
okk = True
for wt in (0, pi / 2, pi, 1.1):
    for y in np.linspace(-3, 3, 13):
        okk &= abs(abs((g0(y) * np.exp(-0.5j * wt) + g1(y) * np.exp(-1.5j * wt)) / math.sqrt(2)) ** 2 - rho01(y, math.cos(wt))) < 1e-12
check("図5.2 重ね合わせの確率密度の式（ωt = 0, π/2, π ほか）", okk)
check("図5.2 面積はどれも1、山ははじめ右、半周期後は左", all(near(quad(lambda y: rho01(y, ct), -9, 9)[0], 1, 1e-9) for ct in (1, 0, -1)) and near([quad(lambda y: y * rho01(y, ct), -9, 9)[0] for ct in (1, -1)], [math.sqrt(0.5), -math.sqrt(0.5)], 1e-9))
wid = [math.sqrt(quad(lambda y: y * y * rho01(y, ct), -9, 9)[0] - ct * ct / 2) for ct in (1, 0)]
check(f"5章 重ね合わせの揺れの幅 0.71ℓ は、山の広がり {wid[0]:.2f}ℓ〜{wid[1]:.2f}ℓ と同じくらい。広がりは時間で変わる", 0.6 < wid[0] < 0.8 and 0.9 < wid[1] < 1.1)
check("5章 1段目だけの状態でも運動エネルギーの期待値は0でない", np.vdot(e(1), Pq @ Pq @ e(1)).real / 2 > 0.7 and np.vdot(e(0), Pq @ Pq @ e(0)).real / 2 > 0.2)


def coh(al):
    q = np.zeros(N, complex)
    q[0] = 1
    for j in range(1, N):
        q[j] = q[j - 1] * al / math.sqrt(j)
    return q * math.exp(-abs(al) ** 2 / 2)


al = 3 / math.sqrt(2)
psi0 = coh(al)
check("5章 コヒーレント状態：a|α⟩ = α|α⟩、長さ1", near((a @ psi0)[: N - 1], (al * psi0)[: N - 1], 1e-9) and near(np.vdot(psi0, psi0).real, 1, 1e-12))
En = np.arange(N) + 0.5
okk = okk2 = True
for wt in np.linspace(0, 2 * pi, 13):
    q = np.exp(-1j * En * wt) * psi0
    mx = np.vdot(q, X @ q).real
    sx = math.sqrt(np.vdot(q, X @ X @ q).real - mx**2)
    okk &= near([mx, sx], [3 * math.cos(wt), 1 / math.sqrt(2)], 1e-8)
    okk2 &= near(a @ q, al * np.exp(-1j * wt) * q, 1e-6)
check("5章 ⟨x⟩ = A cos ωt（A = 3ℓ）、広がりはいつも ℓ/√2", okk)
check("5章 時間がたっても a の固有状態のまま（倍率の位相が ωt だけ回る）", okk2)
herm = [g0, g1]


def phin(j, y):
    p0, p1 = g0(y), g1(y)
    if j == 0:
        return p0
    for m in range(1, j):
        p0, p1 = p1, math.sqrt(2 / (m + 1)) * y * p1 - math.sqrt(m / (m + 1)) * p0
    return p1


okk = True
for wt in (0, pi / 6, pi / 2, pi):
    q = np.exp(-1j * En * wt) * psi0
    for y in np.linspace(-4, 4, 9):
        dens = abs(sum(q[j] * phin(j, y) for j in range(50))) ** 2
        okk &= abs(dens - math.exp(-((y - 3 * math.cos(wt)) ** 2)) / math.sqrt(pi)) < 1e-9
check("図5.3 左：確率密度 ∝ exp(−(y − 3cos ωt)²)（段の波動関数を足し合わせて確かめる）", okk)
check("図5.3 右：帯の半分の太さ÷振幅 = 0.236（3ℓ）、0.0236（30ℓ）", round(1 / (3 * math.sqrt(2)), 3) == 0.236 and round(1 / (30 * math.sqrt(2)), 4) == 0.0236)
m, om, Amp = 1.0e-3, 2 * pi * 1.0, 1.0e-2
sig = math.sqrt(hbar / (m * om)) / math.sqrt(2)
nbar = m * om**2 * Amp**2 / 2 / (hbar * om)
check(f"5章 1.0 g・1.0 Hz・1.0 cm：広がり {sig:.2e} m ≈ 9e-17 m、番号の平均 {nbar:.2e} ≈ 3e27", rel(sig, 9e-17, 0.03) and rel(nbar, 3e27, 0.02))
check(f"5章 ばらつき÷平均 = 1/√n = {1 / math.sqrt(nbar):.1e} ≈ 2e-14", rel(1 / math.sqrt(nbar), 2e-14, 0.1))
check("5章 広がり 9e-17 m は、いちばん小さい原子核（陽子の半径 8.4e-16 m）より小さい", sig < 8.4e-16)
prob = abs(coh(2.0)) ** 2
check("5章 段の番号はポアソン分布で、ばらつきは平均の平方根", near(prob[:20], [math.exp(-4) * 4**j / math.factorial(j) for j in range(20)], 1e-12) and near(math.sqrt((np.arange(N) ** 2 @ prob) - (np.arange(N) @ prob) ** 2), 2, 1e-9))
check("5章 箱のエネルギー E₁, 4E₁, 9E₁ は、間隔が 3, 5 と広がる", (4 - 1, 9 - 4) == (3, 5))

u42 = sp.Symbol("x")
upper42 = u42 * sp.diff(u42**2, u42)
lower42 = sp.diff(u42 * u42**2, u42)
check("図4.2 微分と掛け算の順を替えた差", upper42 == 2*u42**2 and lower42 == 3*u42**2 and upper42 - lower42 == -u42**2)

sys.exit(1 if bad else 0)
