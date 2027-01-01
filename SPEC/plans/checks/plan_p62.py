# 第62巻「量子情報」問題集・読み物の目次案（p62.md・r62.md）の式と数値の検算
# 1行ずつ OK / NG を出す。1つでも NG なら終了コード1。
import itertools as it
import math
import sys
import numpy as np
import sympy as sp

bad = 0
count = 0


def ck(name, cond):
    global bad, count
    count += 1
    if not bool(cond):
        bad += 1
    print(("OK " if cond else "NG ") + name)


def near(a, b, tol=1e-9):
    return abs(a - b) <= tol


def rel(a, b, tol):
    return abs(a / b - 1) <= tol


I2 = np.eye(2, dtype=complex)
X = np.array([[0, 1], [1, 0]], complex)
Y = np.array([[0, -1j], [1j, 0]], complex)
Z = np.diag([1, -1]).astype(complex)
H = (X + Z) / math.sqrt(2)
S = np.diag([1, 1j])
T = np.diag([1, np.exp(1j * math.pi / 4)])
k0 = np.array([1, 0], complex)
k1 = np.array([0, 1], complex)
kp = (k0 + k1) / math.sqrt(2)
km = (k0 - k1) / math.sqrt(2)
P0 = np.outer(k0, k0)
P1 = np.outer(k1, k1)


def kron(*a):
    r = np.array([1], complex) if a[0].ndim == 1 else np.array([[1]], complex)
    for x in a:
        r = np.kron(r, x)
    return r


def dm(v):
    return np.outer(v, v.conj())


def R(n, a):
    n = np.array(n, float)
    n = n / np.linalg.norm(n)
    return math.cos(a / 2) * I2 - 1j * math.sin(a / 2) * (n[0] * X + n[1] * Y + n[2] * Z)


def bloch(rho):
    return np.array([np.trace(rho @ P).real for P in (X, Y, Z)])


def on(op, k, n):
    return kron(*[op if j == k else I2 for j in range(n)])


def cnot(c, t, n):
    return on(P0, c, n) + on(P1, c, n) @ on(X, t, n)


def ptrace(rho, keep, n):
    rho = rho.reshape([2] * (2 * n))
    out = [j for j in range(n) if j not in keep]
    for cnt, j in enumerate(sorted(out, reverse=True)):
        m = n - cnt
        rho = np.trace(rho, axis1=j, axis2=j + m)
    d = 2 ** len(keep)
    return rho.reshape(d, d)


def ent(rho):
    w = np.linalg.eigvalsh(rho)
    return float(-sum(x * math.log(x) for x in w if x > 1e-14))


def same(a, b, tol=1e-10):
    """全体の位相を除いて同じ（ベクトルでも行列でも）"""
    a = np.asarray(a).ravel()
    b = np.asarray(b).ravel()
    return near(abs(np.vdot(a, b)), np.linalg.norm(a) * np.linalg.norm(b), tol) and near(np.linalg.norm(a), np.linalg.norm(b), tol)


rng = np.random.default_rng(62)


def randket():
    v = rng.normal(size=2) + 1j * rng.normal(size=2)
    return v / np.linalg.norm(v)


Phip = (kron(k0, k0) + kron(k1, k1)) / math.sqrt(2)
Phim = (kron(k0, k0) - kron(k1, k1)) / math.sqrt(2)
Psip = (kron(k0, k1) + kron(k1, k0)) / math.sqrt(2)
Psim = (kron(k0, k1) - kron(k1, k0)) / math.sqrt(2)
ln2 = math.log(2)

# ───────── 基本1 3つのうちの1つを、1回で当てる
psi1 = k0
psi2 = (k0 + math.sqrt(3) * k1) / 2
psi3 = (k0 - math.sqrt(3) * k1) / 2
n1, n2, n3 = (bloch(dm(v)) for v in (psi1, psi2, psi3))
ck("基本1(1) 3つの矢印は xz 面で 120° おき、内積の大きさの2乗は 1/4",
   all(near(a @ b, -0.5) for a, b in ((n1, n2), (n2, n3), (n1, n3))) and all(near(abs(np.vdot(a, b)) ** 2, 0.25) for a, b in ((psi1, psi2), (psi2, psi3), (psi1, psi3))))
ck("基本1(2) z で測る：0→1、1→2 と答えて当たる割合 7/12 = 0.583", near((1 + abs(psi2[1]) ** 2) / 3, 7 / 12) and near(7 / 12, 0.583, 5e-4))
px = (2 / 3) * abs(np.vdot(kp, psi2)) ** 2
ck("基本1(2) x で測る：(2+√3)/6 = 0.622", near(px, (2 + math.sqrt(3)) / 6) and near(px, 0.622, 5e-4))
best = max((1 + max(m @ (a - b) for a in (n1, n2, n3) for b in (n1, n2, n3)) / 2) / 3 for m in ((math.sin(t), 0, math.cos(t)) @ np.eye(3) for t in np.linspace(0, 2 * math.pi, 3601)))
ck("基本1(3) xz 面のどの向きでも最大は (2+√3)/6、上限 2/3 より小さい", near(best, (2 + math.sqrt(3)) / 6, 1e-6) and best < 2 / 3)
ck("基本1(3) 矢印の差の長さ √3（面の外へ向きを倒しても得はない）", all(near(np.linalg.norm(a - b), math.sqrt(3)) for a, b in ((n1, n2), (n2, n3), (n1, n3))))
ck("基本1(3) z で 1 が出たら |ψ1> は確実に除ける", near(abs(psi1[1]) ** 2, 0))

# ───────── 基本2 半分だけの NOT
V = np.array([[1 + 1j, 1 - 1j], [1 - 1j, 1 + 1j]]) / 2
ck("基本2(1) V^2 = X、V はユニタリ、V = e^{iπ/4} R_x(π/2)", np.allclose(V @ V, X) and np.allclose(V.conj().T @ V, I2) and np.allclose(V, np.exp(1j * math.pi / 4) * R((1, 0, 0), math.pi / 2)))
ck("基本2(1) V|0>、V|1> は 0・1 が半々", np.allclose(np.abs(V) ** 2, 0.5))
a, b = sp.symbols("a b", real=True)
M = sp.Matrix([[1 - a, b], [a, 1 - b]])
ck("基本2(2) 確率の表 M：det M^2 = (1-a-b)^2 >= 0、NOT は det = -1", sp.simplify((M ** 2).det() - (1 - a - b) ** 2) == 0 and sp.Matrix([[0, 1], [1, 0]]).det() == -1)
ck("基本2(2) V では det V = i、2乗して -1", near(np.linalg.det(V), 1j) and near(np.linalg.det(V) ** 2, -1))
Mc = np.abs(V) ** 2
ck("基本2(3) 途中で測ると、2回のあとも半々", np.allclose(Mc @ Mc, 0.5))
ck("基本2(3) |0> → -y → |1>", np.allclose(bloch(dm(V @ k0)), (0, -1, 0)) and np.allclose(bloch(dm(V @ V @ k0)), (0, 0, -1)))

# ───────── 基本3 CNOT だけで、入れかえる
C12, C21 = cnot(0, 1, 2), cnot(1, 0, 2)
HH = kron(H, H)
SW = np.eye(4)[[0, 2, 1, 3]]
ck("基本3(1) (H⊗H) CNOT12 (H⊗H) = CNOT21", np.allclose(HH @ C12 @ HH, C21))
ck("基本3(1) ± の基底：CNOT12 |s>|t> は t が - のとき s を入れかえる",
   np.allclose(C12 @ kron(kp, km), kron(km, km)) and np.allclose(C12 @ kron(km, km), kron(kp, km)) and np.allclose(C12 @ kron(kp, kp), kron(kp, kp)) and np.allclose(C12 @ kron(km, kp), kron(km, kp)))
ck("基本3(2) CNOT12 CNOT21 CNOT12 = 入れかえ", np.allclose(C12 @ C21 @ C12, SW))
v = randket()
ck("基本3(3) 2個目が |0> なら 2回で |ψ>|0> → |0>|ψ>", np.allclose(C21 @ C12 @ kron(v, k0), kron(k0, v)))
one = C12 @ kron(v, k0)
ck("基本3(3) 1回目のあとは α|00>+β|11>（2個目だけ見ると対角だけ）", np.allclose(one, [v[0], 0, 0, v[1]]) and np.allclose(ptrace(dm(one), [1], 2), np.diag(np.abs(v) ** 2)))

# ───────── 基本4 2台の装置、1つの密度行列
bp = (math.sqrt(3) * k0 + k1) / 2
bm = (math.sqrt(3) * k0 - k1) / 2
rA = 0.75 * P0 + 0.25 * P1
rB = 0.5 * dm(bp) + 0.5 * dm(bm)
ck("基本4(1) どちらも diag(3/4,1/4)、r = (0,0,1/2)", np.allclose(rA, rB) and np.allclose(bloch(rA), (0, 0, 0.5)))
ck("基本4(1) 装置Bの2つの向きは z から ±60°", np.allclose(bloch(dm(bp)), (math.sqrt(3) / 2, 0, 0.5)) and np.allclose(bloch(dm(bm)), (-math.sqrt(3) / 2, 0, 0.5)))
pB = abs(np.vdot(kp, bp)) ** 2
ck("基本4(2) 記録を見た人の |+> の確率：B は 0.933 と 0.067、A は 1/2", near(pB, (2 + math.sqrt(3)) / 4) and near(pB, 0.933, 5e-4) and near(abs(np.vdot(kp, bm)) ** 2, 0.067, 5e-4) and near(abs(np.vdot(kp, k0)) ** 2, 0.5))
ck("基本4(2) 記録を見た人の |0> の確率：A は 1 と 0、B は 3/4 と 3/4", near(abs(bp[0]) ** 2, 0.75) and near(abs(bm[0]) ** 2, 0.75))
ck("基本4(2) 記録を見ない人は、B でも |+> が 1/2", near(0.5 * pB + 0.5 * abs(np.vdot(kp, bm)) ** 2, 0.5))

# ───────── 基本5 1個をなくしても、残るもつれ
W = (kron(k0, k0, k1) + kron(k0, k1, k0) + kron(k1, k0, k0)) / math.sqrt(3)
GH = (kron(k0, k0, k0) + kron(k1, k1, k1)) / math.sqrt(2)
rA1 = ptrace(dm(W), [0], 3)
rBC = ptrace(dm(W), [1, 2], 3)
ck("基本5(1) ρ_A = diag(2/3,1/3)、エントロピー ln3-(2/3)ln2 = 0.637（0.918 ビット）", np.allclose(rA1, np.diag([2 / 3, 1 / 3])) and near(ent(rA1), math.log(3) - 2 / 3 * ln2) and near(ent(rA1), 0.637, 5e-4) and near(ent(rA1) / ln2, 0.918, 5e-4))
ck("基本5(2) ρ_BC = (1/3)|00><00| + (2/3)|Ψ+><Ψ+|、エントロピーは A と同じ", np.allclose(rBC, dm(kron(k0, k0)) / 3 + 2 / 3 * dm(Psip)) and near(ent(rBC), ent(rA1)))
XX, YY, ZZ = kron(X, X), kron(Y, Y), kron(Z, Z)
Wit = XX + YY - ZZ
ck("基本5(3) <XX>=<YY>=2/3、<ZZ>=-1/3、組み合わせ 5/3", near(np.trace(rBC @ XX).real, 2 / 3) and near(np.trace(rBC @ YY).real, 2 / 3) and near(np.trace(rBC @ ZZ).real, -1 / 3) and near(np.trace(rBC @ Wit).real, 5 / 3))
mx = max((lambda u: (u.conj() @ Wit @ u).real)(kron(randket(), randket())) for _ in range(4000))
ck("基本5(3) 積の形の状態では <XX+YY-ZZ> <= 1", 0.9 < mx <= 1 + 1e-12)
gBC = ptrace(dm(GH), [1, 2], 3)
ck("基本5(3) (|000>+|111>)/√2 の残り2個は 00 と 11 の半々の集まりで、組み合わせは -1", np.allclose(gBC, np.diag([0.5, 0, 0, 0.5])) and near(np.trace(gBC @ Wit).real, -1))
ck("基本5(3) 3個のうち1個の割合の和：2/3+1/3 = 1、|00> では XX+YY-ZZ = -1、Ψ+ では 3", near((kron(k0, k0) @ Wit @ kron(k0, k0)).real, -1) and near((Psip @ Wit @ Psip).real, 3))

# ───────── 基本6 少しだけ盗み聞きする
f = 0.1


def bb84_err(frac):
    """基底が同じ位置で、割合 frac を測ってつくり直したときの食いちがいの割合と、イブが確実に知る割合"""
    err = know = 0.0
    for basis in (0, 1):
        for bit in (0, 1):
            st = [[k0, k1], [kp, km]][basis][bit]
            for eb in (0, 1):
                for er in (0, 1):
                    es = [[k0, k1], [kp, km]][eb][er]
                    p = abs(np.vdot(es, st)) ** 2
                    wrong = [[k0, k1], [kp, km]][basis][1 - bit]
                    err += 0.25 * 0.5 * p * abs(np.vdot(wrong, es)) ** 2
                    if eb == basis:
                        know += 0.25 * 0.5 * p
    return frac * err, frac * know


e, k = bb84_err(f)
ck("基本6(1) 食いちがい f/4 = 2.5%、確実に知る割合 f/2 = 5%", near(e, 0.025) and near(k, 0.05))
ck("基本6(2) 100ビットくらべて1つも食いちがわない確率 0.975^100 = 0.080、e^{-2.5} = 0.082", near(0.975 ** 100, 0.080, 6e-4) and near(math.exp(-2.5), 0.082, 2e-4))
ck("基本6(2) 全部盗むと (3/4)^100 = 3.2e-13", rel(0.75 ** 100, 3.2e-13, 0.01))
ck("基本6(3) (1000+100)×2÷0.1 = 2.2e4 個", near((1000 + 100) * 2 / 0.1, 2.2e4))
ck("基本6(3) 同じ鍵：c⊕c' = m⊕m'", all(((m ^ kk) ^ (mm ^ kk)) == (m ^ mm) for m in (0, 1) for mm in (0, 1) for kk in (0, 1)))

# ───────── 基本7 当たりが多すぎると、外れる
q = sp.symbols("q")
th = sp.symbols("theta")
ck("基本7(1) sin^2(3θ) = q(3-4q)^2（q = sin^2θ）", sp.simplify(sp.expand_trig(sp.sin(3 * th)) ** 2 - (sp.sin(th) ** 2 * (3 - 4 * sp.sin(th) ** 2) ** 2)) == 0 or all(near(math.sin(3 * t) ** 2, math.sin(t) ** 2 * (3 - 4 * math.sin(t) ** 2) ** 2) for t in np.linspace(0, 1.5, 50)))


def grover_once(N, Mk):
    a_ = np.ones(N) / math.sqrt(N)
    a_[:Mk] *= -1
    a_ = 2 * a_.mean() - a_
    return float(sum(a_[:Mk] ** 2)), a_


ck("基本7(2) q = 1/4→1、1/2→1/2、3/4→0、1→1", all(near(grover_once(8, m)[0], v_) for m, v_ in ((2, 1), (4, 0.5), (6, 0), (8, 1))))
ck("基本7(2) P = q となるのは q = 0, 1/2, 1", sorted(sp.solve(q * (3 - 4 * q) ** 2 - q, q)) == [0, sp.Rational(1, 2), 1])
ck("基本7(2) 0<q<1/2 で P>q、1/2<q<1 で P<q", all((x * (3 - 4 * x) ** 2 > x) == (x < 0.5) for x in np.linspace(0.01, 0.99, 98)))
p4, a4 = grover_once(4, 3)
ck("基本7(3) N=4、目印3個：平均 -1/4、目印の係数 0、外れの係数 -1", near(p4, 0) and np.allclose(a4, [0, 0, 0, -1]) and near((-0.5 * 3 + 0.5) / 4, -0.25))
ck("基本7(3) q が小さいとき約9倍", rel(1e-4 * (3 - 4e-4) ** 2 / 1e-4, 9, 1e-3))

# ───────── 基本8 分母を合わせて、周期を決める
from fractions import Fraction


def lcmprob(r):
    d = [Fraction(k_, r).denominator for k_ in range(r)]
    one_ = Fraction(sum(x == r for x in d), r)
    two = Fraction(sum(math.lcm(x, y_) == r for x in d for y_ in d), r * r)
    return d, one_, two


d6 = lcmprob(6)
ck("基本8(1) r=6 の分母 1,6,3,2,3,6、1回で 1/3", d6[0] == [1, 6, 3, 2, 3, 6] and d6[1] == Fraction(1, 3))
ck("基本8(2) 2回の最小公倍数で 2/3（36通りのうち24通り）", d6[2] == Fraction(2, 3))
ck("基本8(3) r=8 は 1回 1/2、2回 3/4、r=7 は 6/7", lcmprob(8)[1:] == (Fraction(1, 2), Fraction(3, 4)) and lcmprob(7)[1] == Fraction(6, 7))
ck("基本8(3) 分母はいつも r の約数", all(r % x == 0 for r in range(2, 30) for x in lcmprob(r)[0]))

# ───────── 基本9 測ってよい量、いけない量
al, be = 0.6, 0.8j
code = al * kron(k0, k0, k0) + be * kron(k1, k1, k1)
Z1, Z2, Z3 = (on(Z, j, 3) for j in range(3))
XXX3 = kron(X, X, X)
ck("基本9(1) Z1Z2・Z1Z3 は固有値 +1、Z1・Z1Z2Z3 は β の符号を変える、X1X2X3 は α と β を入れかえる",
   np.allclose(Z1 @ Z2 @ code, code) and np.allclose(Z1 @ Z3 @ code, code) and np.allclose(Z1 @ code, al * kron(k0, k0, k0) - be * kron(k1, k1, k1))
   and np.allclose(Z1 @ Z2 @ Z3 @ code, Z1 @ code) and np.allclose(XXX3 @ code, be * kron(k0, k0, k0) + al * kron(k1, k1, k1)))
ck("基本9(2) Z1 を測ると、0 が |α|^2 で |000>、1 が |β|^2 で |111>", near(np.linalg.norm((np.eye(8) + Z1) / 2 @ code) ** 2, 0.36) and same((np.eye(8) + Z1) / 2 @ code / 0.6, kron(k0, k0, k0)))
ck("基本9(3) (Z1Z2)(Z2Z3) = Z1Z3、X1X2X3 は Z1Z2 と交換し、Z1 と反交換する",
   np.allclose(Z1 @ Z2 @ Z2 @ Z3, Z1 @ Z3) and np.allclose(XXX3 @ Z1 @ Z2, Z1 @ Z2 @ XXX3) and np.allclose(XXX3 @ Z1, -Z1 @ XXX3))

# ───────── 標準1 知らない状態は見分けられなくても、知らないゲートなら
Rz60 = R((0, 0, 1), math.pi / 3)
ov = lambda v_, k_=1: abs(np.vdot(v_, np.linalg.matrix_power(Rz60, k_) @ v_)) ** 2
vth = lambda t_: math.cos(t_ / 2) * k0 + math.sin(t_ / 2) * k1
ck("標準1(1) 入れる状態の極角 θ で、重なりの2乗は 1-sin^2θ/4、|+> で最小の 3/4", all(near(ov(vth(t_)), 1 - math.sin(t_) ** 2 / 4) for t_ in np.linspace(0, math.pi, 13)) and near(ov(kp), 0.75))
ck("標準1(2) |+> を3回通すと |->（重なり0）、2回なら 1/4", near(ov(kp, 3), 0) and same(np.linalg.matrix_power(Rz60, 3) @ kp, km) and near(ov(kp, 2), 0.25))
g3 = (kron(k0, k0, k0) + kron(k1, k1, k1)) / math.sqrt(2)
g3m = (kron(k0, k0, k0) - kron(k1, k1, k1)) / math.sqrt(2)
R3 = kron(Rz60, Rz60, Rz60)
ppp = kron(kp, kp, kp)
ck("標準1(3) もつれた3個を1回ずつ通すと直交、別々の |+> 3個なら重なりの2乗 27/64 = 0.42", near(abs(np.vdot(g3, R3 @ g3)), 0) and same(R3 @ g3, g3m) and near(abs(np.vdot(ppp, R3 @ ppp)) ** 2, 27 / 64) and near(27 / 64, 0.42, 5e-3))
ck("標準1(3) CNOT 2回と H で、直交する2つの状態は1個目の 0・1 に直せる", same(on(H, 0, 3) @ cnot(0, 1, 3) @ cnot(0, 2, 3) @ g3, kron(k0, k0, k0)) and same(on(H, 0, 3) @ cnot(0, 1, 3) @ cnot(0, 2, 3) @ g3m, kron(k1, k0, k0)))
ck("標準1(4) 状態のコピー n 個では (3/4)^n：0 にはならず、16個で 0.010", near(0.75 ** 16, 0.010, 5e-5) and 0.75 ** 200 > 0)

# ───────── 標準2 相手の測り方で、こちらの集まりが変わる
Psi = (math.sqrt(3) * kron(k0, k0) + kron(k1, k1)) / 2
rA2 = ptrace(dm(Psi), [0], 2)
ck("標準2(1) ρ_A = diag(3/4,1/4)、0.562（0.811 ビット）", np.allclose(rA2, np.diag([0.75, 0.25])) and near(ent(rA2), 0.562, 5e-4) and near(ent(rA2) / ln2, 0.811, 5e-4))


def steer(chi):
    b_ = math.cos(chi / 2) * k0 + math.sin(chi / 2) * k1
    v_ = np.kron(I2, b_.conj()) @ Psi
    p_ = np.linalg.norm(v_) ** 2
    return p_, bloch(dm(v_ / math.sqrt(p_)))


okp = okr = okc = True
for chi in np.linspace(0.05, 3.0, 13):
    p1_, r1_ = steer(chi)
    p2_, r2_ = steer(chi + math.pi)
    okp &= near(p1_, (1 + math.cos(chi) / 2) / 2)
    okr &= np.allclose(r1_, np.array([math.sqrt(3) / 2 * math.sin(chi), 0, 0.5 + math.cos(chi)]) / (1 + math.cos(chi) / 2)) and near(np.linalg.norm(r1_), 1)
    okc &= np.allclose(p1_ * r1_ + p2_ * r2_, (0, 0, 0.5))
ck("標準2(3) p± = (1±(1/2)cosχ)/2", okp)
ck("標準2(3) r+ = ((√3/2)sinχ, 0, 1/2+cosχ)/(1+(1/2)cosχ)、長さ1", okr)
ck("標準2(3) p+r+ + p-r- = (0,0,1/2)（弦はいつも同じ点を通る）", okc)
ck("標準2(2) Z なら |0>・|1> が 3/4・1/4、X なら z から ±60° の2つが半々", np.allclose(steer(0)[1], (0, 0, 1)) and near(steer(0)[0], 0.75) and np.allclose(steer(math.pi / 2)[1], (math.sqrt(3) / 2, 0, 0.5)) and near(steer(math.pi / 2)[0], 0.5))

# ───────── 標準3 テレポーテーションを、2つの引っこしに分ける
v = randket()
nv = bloch(dm(v))
st_ = on(H, 0, 2) @ C12 @ kron(v, k0)
ok1 = True
for m in (0, 1):
    out = np.kron([k0, k1][m].conj(), I2) @ st_
    ok1 &= near(np.linalg.norm(out) ** 2, 0.5) and np.allclose(out * math.sqrt(2), np.linalg.matrix_power(Z, m) @ v)
ck("標準3(1) CNOT → H → 測る：残りは Z^m|ψ>（確率 1/2 ずつ）", ok1)
st3 = cnot(0, 1, 3) @ kron(v, Phip)
ok2 = True
for m2 in (0, 1):
    pr = on([P0, P1][m2], 1, 3) @ st3
    pr = np.linalg.matrix_power(on(X, 2, 3), m2) @ pr
    pr = pr / np.linalg.norm(pr)
    ok2 &= np.allclose(pr, v[0] * kron(k0, [k0, k1][m2], k0) + v[1] * kron(k1, [k0, k1][m2], k1))
ck("標準3(2) CNOT12 → 2を測る → X^{m2}：1と3が α|00>+β|11>（遠くへの CNOT）", ok2)
full = on(H, 0, 3) @ cnot(0, 1, 3) @ kron(v, Phip)
ok3 = True
rs = {}
for m1 in (0, 1):
    for m2 in (0, 1):
        out = np.kron(np.kron([k0, k1][m1], [k0, k1][m2]), I2) @ full
        rs[(m1, m2)] = out * 2
        ok3 &= np.allclose(np.linalg.matrix_power(Z, m1) @ np.linalg.matrix_power(X, m2) @ out * 2, v)
ck("標準3(3) 2つをつなぐとテレポーテーション（Z^{m1}X^{m2}）", ok3)
nom1 = sum(dm(np.linalg.matrix_power(X, m2) @ rs[(m1, m2)]) for m1 in (0, 1) for m2 in (0, 1)) / 4
nom2 = sum(dm(np.linalg.matrix_power(Z, m1) @ rs[(m1, m2)]) for m1 in (0, 1) for m2 in (0, 1)) / 4
non = sum(dm(rs[k_]) for k_ in rs) / 4
ck("標準3(4) m1 が届かないと (0,0,n_z)、m2 が届かないと (n_x,0,0)、両方なら 0", np.allclose(bloch(nom1), (0, 0, nv[2])) and np.allclose(bloch(nom2), (nv[0], 0, 0)) and np.allclose(bloch(non), 0))

# ───────── 標準4 合図なしの協力ゲーム
bestc = max(sum(((a0, a1)[x] ^ (b0, b1)[y]) == (x & y) for x in (0, 1) for y in (0, 1)) for a0, a1, b0, b1 in it.product((0, 1), repeat=4)) / 4
ck("標準4(1) 決めておいた答えでは 3/4 まで", near(bestc, 0.75))


def psame(rho, ta, tb):
    s_ = 0
    for sgn in (0, math.pi):
        a_ = math.cos((ta + sgn) / 2) * k0 + math.sin((ta + sgn) / 2) * k1
        b_ = math.cos((tb + sgn) / 2) * k0 + math.sin((tb + sgn) / 2) * k1
        ab = kron(a_, b_)
        s_ += (ab.conj() @ rho @ ab).real
    return s_


ck("標準4(2) Φ+：そろう確率 cos^2((θa-θb)/2)", all(near(psame(dm(Phip), s1, s2), math.cos((s1 - s2) / 2) ** 2) for s1 in (0, 0.4, 1.9) for s2 in (0.3, 2.2)))
A_ = (0, math.pi / 2)
B_ = (math.pi / 4, -math.pi / 4)


def win(rho):
    return [psame(rho, A_[x], B_[y]) if not (x and y) else 1 - psame(rho, A_[x], B_[y]) for x in (0, 1) for y in (0, 1)]


ck("標準4(2) A 0°・90°、B 45°・-45° で4つの場合とも cos^2 22.5° = (2+√2)/4 = 0.854", all(near(w, (2 + math.sqrt(2)) / 4) for w in win(dm(Phip))) and near((2 + math.sqrt(2)) / 4, 0.854, 5e-4))
Es = [2 * psame(dm(Phip), A_[x], B_[y]) - 1 for x in (0, 1) for y in (0, 1)]
ck("標準4(3) 勝つ割合 = 1/2 + (E00+E01+E10-E11)/8、2√2 と 2 が 0.854 と 3/4 に当たる", near(np.mean(win(dm(Phip))), 0.5 + (Es[0] + Es[1] + Es[2] - Es[3]) / 8) and near(0.5 + 2 / 8, 0.75) and near(0.5 + 2 * math.sqrt(2) / 8, (2 + math.sqrt(2)) / 4))
mix = np.diag([0.5, 0, 0, 0.5]).astype(complex)
Wd = lambda d_: 0.5 + (math.cos(d_ / 2) + math.sin(d_ / 2)) / 4
okw = True
for d_ in (0, 0.6, math.pi / 2, 2.4, math.pi):
    # アリスの向き 0 と d_。ボブの2つの向きを 0.25° きざみで総当たり
    tb_ = np.linspace(0, 2 * math.pi, 1441)
    m0 = max(math.cos(t_) + math.cos(t_ - d_) for t_ in tb_)
    m1_ = max(math.cos(t_) - math.cos(t_ - d_) for t_ in tb_)
    okw &= near(0.5 + (m0 + m1_) / 8, Wd(d_), 1e-5)
ck("標準4(3) アリスの2つの向きの角 δ：いちばんよい割合 1/2+(cos(δ/2)+sin(δ/2))/4", okw)
ck("標準4(3) δ = 0・180° で 3/4、90° で最大 0.854、60° で 0.842", near(Wd(0), 0.75) and near(Wd(math.pi), 0.75) and near(Wd(math.pi / 2), 0.854, 5e-4) and near(Wd(math.pi / 3), 0.842, 5e-4) and all(Wd(math.pi / 2) >= Wd(x_) for x_ in np.linspace(0, math.pi, 181)))
ck("標準4(4) 相手がどの向きで測っても、片方の答えは半々", all(near((np.kron(dm(s_), I2) @ dm(Phip)).trace().real, 0.5) for s_ in (k0, kp, randket())))

# ───────── 標準5 計算メモを消さないと、干渉しない
# 量子ビット：0 = 入力 x、1 = メモ、2 = 答え
s0 = kron(kp, k0, km)
a1_ = cnot(1, 2, 3) @ cnot(0, 1, 3) @ s0
ck("標準5(1) f(x)=x：入力とメモは Φ-、答えは |->のまま", same(a1_, kron(Phim, km)))
a0_ = cnot(0, 1, 3) @ s0
ck("標準5(1) f(x)=0 でもメモは残り Φ+", same(a0_, kron(Phip, km)))


def pzero_after_H(state):
    w_ = on(H, 0, 3) @ state
    return np.linalg.norm(on(P0, 0, 3) @ w_) ** 2


ck("標準5(1) どちらも H のあと 0 が 1/2 で、見分けられない", near(pzero_after_H(a1_), 0.5) and near(pzero_after_H(a0_), 0.5))
ck("標準5(2) 入力だけ見ると I/2、エントロピーは 1 ビット", np.allclose(ptrace(dm(a1_), [0], 3), I2 / 2) and near(ent(ptrace(dm(a1_), [0], 3)), ln2))
ck("標準5(3) もう一度 CNOT でメモを消すと、x は確率1で、定数0は 0・x は 1", near(pzero_after_H(cnot(0, 1, 3) @ a1_), 0) and near(pzero_after_H(cnot(0, 1, 3) @ a0_), 1))
N = 4
amp = np.zeros((N, N))
for x in range(N):
    amp[x, x] = 0.5 * (-1 if x == 2 else 1)
Dm = 2 * np.ones((N, N)) / N - np.eye(N)
ck("標準5(4) 4つの中から探すとき、メモが残ると D のあとも目印は 1/4（メモなしなら1）", near(sum((Dm @ amp)[2] ** 2), 0.25) and near((Dm @ np.array([.5, .5, -.5, .5]))[2] ** 2, 1))

# ───────── 標準6 位相を回すだけの足し算
N = 8
w = np.exp(2j * math.pi / N)
F = np.array([[w ** (x * y) for x in range(N)] for y in range(N)]) / math.sqrt(N)
Ta = np.roll(np.eye(N), 3, axis=0)
Da = np.diag([w ** (3 * y) for y in range(N)])
ck("標準6(1) F T_a = D_a F、T_a = F† D_a F（a=3, N=8）", np.allclose(F @ Ta, Da @ F) and np.allclose(F.conj().T @ Da @ F, Ta))
ph = [2 * math.pi * 3 / 2 ** l for l in (1, 2, 3)]
ck("標準6(2) D_3 = Z ⊗ S^3 ⊗ T^3（上の桁から）", np.allclose(kron(Z, S @ S @ S, T @ T @ T), Da) and all(near(np.exp(1j * p_), g[1, 1]) for p_, g in zip(ph, (Z, S @ S @ S, T @ T @ T))))


def prod(x):
    return [(2 * math.pi * x / 2 ** l) % (2 * math.pi) for l in (1, 2, 3)]


ck("標準6(3) F|6> の位相 0, π, 3π/2 → 3 を足して π, π/2, π/4 = F|1>", np.allclose(prod(6), (0, math.pi, 1.5 * math.pi)) and np.allclose(prod(1), (math.pi, math.pi / 2, math.pi / 4)) and np.allclose([(a_ + b_) % (2 * math.pi) for a_, b_ in zip(prod(6), ph)], prod(1)))
ck("標準6(3) F|x> は1量子ビットの状態の積", all(np.allclose(kron(*[(k0 + np.exp(1j * t_) * k1) / math.sqrt(2) for t_ in prod(x)]), F[:, x]) for x in range(8)))
per = np.zeros(8)
per[[1, 5]] = 1 / math.sqrt(2)
ck("標準6(4) 1・5 の重ね合わせに3を足すと 4・0 の重ね合わせ、F のあとの確率は変わらない", np.allclose(np.nonzero(np.abs(F.conj().T @ Da @ F @ per) > 1e-9)[0], [0, 4]) and np.allclose(np.abs(F @ per) ** 2, np.abs(F @ Ta @ per) ** 2))
ck("標準6(4) F†|y> は T_3 の固有ベクトルで、固有値は e^{2πi·3y/8}", all(np.allclose(Ta @ F.conj().T[:, y_], np.exp(2j * math.pi * 3 * y_ / 8) * F.conj().T[:, y_]) for y_ in range(8)))

# ───────── 標準7 ブロッホ球は、どうつぶれるか
u, p, A2 = sp.symbols("u p A2", real=True)
expr = 1 - ((1 - p) * (1 - u ** 2) + (p + (1 - p) * u) ** 2)
ck("標準7(2) 1-|r|^2 = p(1-p)(1-u)^2（u ははじめの n_z）", sp.expand(expr - p * (1 - p) * (1 - u) ** 2) == 0)


def damp(rho, p_):
    K0 = np.diag([1, math.sqrt(1 - p_)]).astype(complex)
    K1 = np.array([[0, math.sqrt(p_)], [0, 0]], complex)
    return K0 @ rho @ K0.conj().T + K1 @ rho @ K1.conj().T


v = randket()
r = bloch(dm(v))
ck("標準7(1) エネルギーを失う変化：(√(1-p) r_x, √(1-p) r_y, (1-p) r_z + p)", np.allclose(bloch(damp(dm(v), 0.36)), (0.8 * r[0], 0.8 * r[1], 0.64 * r[2] + 0.36)))
ck("標準7(1) p=0.36：横の半径 0.8、縦 0.64、中心 0.36、下のはし -0.28", near(math.sqrt(0.64), 0.8) and near(0.36 - 0.64, -0.28))
expr2 = sp.expand(1 - (A2 * (1 - u ** 2) + (p + (1 - p) * u) ** 2))
fac = sp.factor(expr2)
ck("標準7(3) 横の倍率 a：1-|r|^2 = (1-u)[(1-p)(1+p+(1-p)u) - a^2(1+u)]、u→1 で 2(1-p-a^2)",
   sp.expand(expr2 - (1 - u) * ((1 - p) * (1 + p + (1 - p) * u) - A2 * (1 + u))) == 0 and sp.simplify(((1 - p) * (1 + p + (1 - p) * u) - A2 * (1 + u)).subs(u, 1) - 2 * (1 - p - A2)) == 0)
ck("標準7(3) a^2 <= 1-p なら、球からはみ出さない（数値）", all((1 - uu) * ((1 - pp) * (1 + pp + (1 - pp) * uu) - aa2 * (1 + uu)) >= -1e-12 for pp in np.linspace(0, 1, 21) for aa2 in np.linspace(0, 1 - pp, 6) for uu in np.linspace(-1, 1, 41)))
ck("標準7(3) a^2 が 1-p をこえると、北極の近くではみ出す", (1 - 0.99) * ((1 - 0.3) * (1 + 0.3 + 0.7 * 0.99) - 0.75 * 1.99) < 0)
rz1 = lambda t: 1 - 2 * math.exp(-t)
ck("標準7(4) |1> から始めると t = T1 ln2 で球の中心（1ビット）、そのあと 0 へ", near(rz1(ln2), 0) and near(ln2, 0.693, 5e-4) and near(ent(damp(P1, 0.5)), ln2) and ent(damp(P1, 0.999)) < 0.01)

# ───────── 標準8 2つに分けて、乱れをすり抜ける
al, be = 0.6, 0.8
phi = 0.7
Uc = kron(np.diag([1, np.exp(1j * phi)]), np.diag([1, np.exp(1j * phi)]))
c01 = al * kron(k0, k1) + be * kron(k1, k0)
c00 = al * kron(k0, k0) + be * kron(k1, k1)
ck("標準8(1) 同じ位相 φ：|01>・|10> は全体の位相だけ、|00>・|11> は 2φ", same(Uc @ c01, c01) and np.allclose((Uc @ c00)[3] / c00[3], np.exp(2j * phi)))
s2v = 0.4
xs = np.linspace(-12, 12, 4001)
g = np.exp(-xs ** 2 / 2) / math.sqrt(2 * math.pi)
avg = lambda c_: float(np.trapezoid(g * np.cos(c_ * math.sqrt(s2v) * xs), xs)) if hasattr(np, "trapezoid") else float(np.trapz(g * np.cos(c_ * math.sqrt(s2v) * xs), xs))
ck("標準8(1) 倍率 e^{-<φ^2>/2}、2φ なら e^{-2<φ^2>}（指数が4倍）、N 個なら N^2 倍", near(avg(1), math.exp(-s2v / 2), 1e-9) and near(avg(2), math.exp(-2 * s2v), 1e-9) and near(avg(3), math.exp(-9 * s2v / 2), 1e-9))
ck("標準8(2) 独立なら φ1-φ2 で e^{-<φ^2>}（指数が2倍）", near(avg(1) ** 2, math.exp(-s2v)))
pp = 0.2
# 量子ビット1・2、環境1・2
st4 = np.zeros((2, 2, 2, 2), complex)
st4[0, 1, 0, 0] = al * math.sqrt(1 - pp)
st4[0, 0, 0, 1] = al * math.sqrt(pp)
st4[1, 0, 0, 0] = be * math.sqrt(1 - pp)
st4[0, 0, 1, 0] = be * math.sqrt(pp)
rho2 = ptrace(dm(st4.reshape(16)), [0, 1], 4)
ck("標準8(3) (1-p)|ψ><ψ| + p|00><00|", np.allclose(rho2, (1 - pp) * dm(c01) + pp * dm(kron(k0, k0))))
ck("標準8(3) Z1Z2 = -1 が 1-p で出て、状態はもとのまま", near(np.trace((np.eye(4) - ZZ) / 2 @ rho2).real, 1 - pp) and np.allclose((np.eye(4) - ZZ) / 2 @ rho2 @ (np.eye(4) - ZZ) / 2, (1 - pp) * dm(c01)))
ck("標準8(3) T1 = 100 μs、10 μs で p = 0.095", near(1 - math.exp(-0.1), 0.095, 5e-4))
bad11 = np.array([al, be * (1 - pp)])
ck("標準8(4) α|00>+β|11> では、失わなくても β が (1-p) 倍になり割合が変わる", not near(bad11[0] / bad11[1], al / be) and near(bad11[1] / be, 1 - pp))

# ───────── 標準9 消えた干渉は、だれが持っているか
c = 0.6
E0 = k0
E1 = c * k0 + math.sqrt(1 - c * c) * k1
stt = (kron(k0, E0) + kron(k1, E1)) / math.sqrt(2)
ck("標準9(1) c=0.6：固有値 0.8・0.2、0.500（0.722 ビット）、環境のエントロピーも同じ", np.allclose(np.linalg.eigvalsh(ptrace(dm(stt), [0], 2)), (0.2, 0.8)) and near(ent(ptrace(dm(stt), [0], 2)), 0.500, 5e-4) and near(ent(ptrace(dm(stt), [0], 2)) / ln2, 0.722, 5e-4) and near(ent(ptrace(dm(stt), [1], 2)), ent(ptrace(dm(stt), [0], 2))))
bestg = max(0.5 * (abs(math.cos(t) * E0[0] + math.sin(t) * E0[1]) ** 2 + 1 - abs(math.cos(t) * E1[0] + math.sin(t) * E1[1]) ** 2) for t in np.linspace(0, math.pi, 20001))
ck("標準9(2) いちばんよく当たる割合 (1+√(1-c^2))/2 = 0.9、D = 0.8、V^2+D^2 = 1", near(bestg, (1 + math.sqrt(1 - c * c)) / 2, 1e-7) and near(bestg, 0.9, 1e-7) and near(0.8 ** 2 + c ** 2, 1))
ck("標準9(3) Nε^2 = 60：10% を見た人の D = √(1-e^{-6}) = 0.9988、当たる割合 0.9994", near(math.sqrt(1 - math.exp(-6)), 0.9988, 5e-5) and near((1 + math.sqrt(1 - math.exp(-6))) / 2, 0.9994, 5e-5) and near(math.exp(-6), 0.0025, 5e-5))
ck("標準9(3) 10% を取りもどせないだけで干渉は e^{-3} = 0.050 倍、全部なら e^{-30} = 9e-14", near(math.exp(-3), 0.050, 5e-4) and rel(math.exp(-30), 9.4e-14, 0.01))
eps = 0.01
ck("標準9(3) cos^N ε ≈ e^{-Nε^2/2}（ε=0.01、N=6e5 の 10%）", rel(math.cos(eps) ** 60000, math.exp(-3), 1e-3) and near(6e5 * eps ** 2, 60))

# ───────── 発展1 弱いもつれを、束ねて濃くする
qv = 0.2
cv, sv = math.sqrt(1 - qv), math.sqrt(qv)
# 2組：A1 B1 A2 B2 → 並べかえ A1 A2 B1 B2
pair = cv * kron(k0, k0) + sv * kron(k1, k1)
two = kron(pair, pair).reshape([2] * 4).transpose(0, 2, 1, 3).reshape(16)
Pk1 = np.kron(np.diag([0, 1, 1, 0]), np.eye(4))
v1 = Pk1 @ two
ck("発展1(1) n=2 で1が1個の確率 2q(1-q) = 0.32", near(np.linalg.norm(v1) ** 2, 2 * qv * (1 - qv)) and near(2 * qv * (1 - qv), 0.32))
Cc = kron(C12, C12)
o = (Cc @ v1 / np.linalg.norm(v1)).reshape([2] * 4).transpose(0, 2, 1, 3).reshape(16)
ck("発展1(1) 2人が CNOT を1回ずつかけると Φ+ と |11>", np.allclose(o, kron(Phip, kron(k1, k1))))


def sq(x):
    return -x * math.log(x) - (1 - x) * math.log(1 - x)


okn = True
for n in (1, 2, 5, 20, 200):
    Pk = [math.comb(n, k_) * qv ** k_ * (1 - qv) ** (n - k_) for k_ in range(n + 1)]
    mean = sum(P_ * math.log(math.comb(n, k_)) for k_, P_ in enumerate(Pk))
    Hk = -sum(P_ * math.log(P_) for P_ in Pk if P_ > 0)
    okn &= near(mean, n * sq(qv) - Hk, 1e-8) and Hk <= math.log(n + 1) + 1e-12
ck("発展1(2) Σ P_k ln C(n,k) = nS - H、H <= ln(n+1)", okn)
n = 3
st6 = kron(pair, pair, pair).reshape([2] * 6).transpose(0, 2, 4, 1, 3, 5).reshape(8, 8)
proj = np.diag([1 if bin(i).count("1") == 1 else 0 for i in range(8)])
Ck = proj @ st6
ck("発展1(2) n=3、k=1：ρ_A は3つの状態の等しい混ざりで ln 3 = ln C(3,1)", near(ent(Ck @ Ck.conj().T / np.trace(Ck @ Ck.conj().T)), math.log(3)))
ck("発展1(3) q=1/5：S = ln5 - (8/5)ln2 = 0.500（0.722 ビット）", near(sq(0.2), math.log(5) - 1.6 * ln2) and near(sq(0.2), 0.500, 5e-4) and near(sq(0.2) / ln2, 0.722, 5e-4))
lo = (1000 * sq(0.2) - math.log(1001)) / ln2
ck("発展1(3) n=1000：712〜722 本（ln1001/ln2 = 9.97 ビットまでの損）", near(lo, 712, 0.1) and near(1000 * sq(0.2) / ln2, 722, 0.1) and near(math.log(1001) / ln2, 9.97, 5e-3) and near(math.log(1001), 6.91, 5e-3))
ck("発展1(1) n=2 の平均 0.32 ビットは 2S = 1.44 ビットの約 2 割", near(2 * sq(0.2) / ln2, 1.44, 5e-3) and near(0.32 / 1.4439, 0.22, 5e-3))

# ───────── 発展2 どこまで乱れたベル状態なら、まだ役に立つか
I4 = np.eye(4) / 4
bells = [Phip, Phim, Psip, Psim]
ck("発展2 I/4 は4つのベル状態の等しい混ざり", np.allclose(sum(dm(b_) for b_ in bells) / 4, I4))


def teleport(rho23, v_):
    tot = np.zeros((2, 2), complex)
    big = np.kron(dm(v_), rho23)
    U_ = on(H, 0, 3) @ cnot(0, 1, 3)
    big = U_ @ big @ U_.conj().T
    for m1 in (0, 1):
        for m2 in (0, 1):
            K = np.kron(np.kron([k0, k1][m1], [k0, k1][m2]), I2)
            r_ = K @ big @ K.conj().T
            G_ = np.linalg.matrix_power(Z, m1) @ np.linalg.matrix_power(X, m2)
            tot += G_ @ r_ @ G_.conj().T
    return tot


p_ = 0.3
rho_w = (1 - p_) * dm(Phip) + p_ * I4
v = randket()
o_ = teleport(rho_w, v)
ck("発展2(1) 届く矢印は (1-p)n、|ψ> と出る確率 1-p/2", np.allclose(bloch(o_), (1 - p_) * bloch(dm(v))) and near((v.conj() @ o_ @ v).real, 1 - p_ / 2))
nz = sp.symbols("n_z")
ck("発展2(2) z で測って伝えると (1+n_z^2)/2、全方向の平均 2/3", sp.simplify(((1 + nz) / 2) ** 2 + ((1 - nz) / 2) ** 2 - (1 + nz ** 2) / 2) == 0 and sp.integrate((1 + nz ** 2) / 2, (nz, -1, 1)) / 2 == sp.Rational(2, 3))
Wp = XX - YY + ZZ
ck("発展2(3) <XX-YY+ZZ> = 3(1-p)、Φ+ で 3", near(np.trace(rho_w @ Wp).real, 3 * (1 - p_)))
mx = max((lambda u_: (u_.conj() @ Wp @ u_).real)(kron(randket(), randket())) for _ in range(4000))
ck("発展2(3) 積の形の状態では <= 1", 0.9 < mx <= 1 + 1e-12)
six = [k0, k1, kp, km, (k0 + 1j * k1) / math.sqrt(2), (k0 - 1j * k1) / math.sqrt(2)]
sep = sum(dm(kron(s_, s_.conj())) for s_ in six) / 6
ck("発展2(3) 6つの積の形の状態の等しい混ざりが、ちょうど p = 2/3", np.allclose(sep, dm(Phip) / 3 + 2 / 3 * I4))
ck("発展2(3) CHSH：2√2(1-p) > 2 は p < 1-1/√2 = 0.293", near(2 * math.sqrt(2) * (1 / math.sqrt(2)), 2) and near(1 - 1 / math.sqrt(2), 0.293, 5e-4))
ck("発展2 p = 1/2：一致 0.75 > 2/3、|S| = 1.41 < 2", near(1 - 0.25, 0.75) and near(2 * math.sqrt(2) * 0.5, 1.41, 5e-3))

# ───────── 発展3 写しの出来ばえは、どこまで上がるか
Ptr = np.eye(4) - dm(Psim)
v = randket()
rin = np.kron(dm(v), I2 / 2)
rout = Ptr @ rin @ Ptr
pt = np.trace(rout).real
ck("発展3(1) 3重項と出る確率 3/4", near(pt, 0.75))
rout /= pt
ck("発展3(1) どちらの写しも矢印は (2/3)n、一致 5/6（どの向きでも）", np.allclose(bloch(ptrace(rout, [0], 2)), 2 / 3 * bloch(dm(v))) and np.allclose(bloch(ptrace(rout, [1], 2)), 2 / 3 * bloch(dm(v))) and near((v.conj() @ ptrace(rout, [0], 2) @ v).real, 5 / 6))
r0 = Ptr @ np.kron(P0, I2 / 2) @ Ptr / 0.75
ck("発展3(1) |0> を入れると (2/3)|00><00| + (1/3)|Ψ+><Ψ+|", np.allclose(r0, 2 / 3 * dm(kron(k0, k0)) + dm(Psip) / 3))
ck("発展3(2) 測ってつくる 2/3、もとのものとでたらめな1個 3/4、この方法 5/6", 2 / 3 < 0.75 < 5 / 6 and near((1 + 0.5) / 2, 0.75))
ck("発展3(3) ボブの食いちがい 1/6 < 1/4、イブが当てる割合 5/6 > 3/4", near(1 - 5 / 6, 1 / 6) and near(0.5 * 1 + 0.5 * 0.5, 0.75))
pb = np.kron(k0, k0)
ck("発展3(3) 2つの写しが両方とも正しい確率 2/3、両方まちがいは 0", near((pb @ r0 @ pb).real, 2 / 3) and near(r0[3, 3].real, 0))
ck("発展3(3) 100ビットで 1/6 と 1/4 の食いちがい：17 と 25", round(100 / 6) == 17 and 100 / 4 == 25)

# ───────── 発展4 当たりの数を、回る速さから読む
tt = math.pi / 8
Gm = np.array([[math.cos(2 * tt), math.sin(2 * tt)], [-math.sin(2 * tt), math.cos(2 * tt)]])  # 基底 (w, s')
gp = np.array([-1j, 1]) / math.sqrt(2)
gmn = np.array([1j, 1]) / math.sqrt(2)
sv_ = np.array([math.sin(tt), math.cos(tt)])
ck("発展4(1) G の固有値 e^{±2iθ}、|s> は2つを半々の確率でふくむ", np.allclose(Gm @ gp, np.exp(2j * tt) * gp) and np.allclose(Gm @ gmn, np.exp(-2j * tt) * gmn) and near(abs(np.vdot(gp, sv_)) ** 2, 0.5) and near(abs(np.vdot(gmn, sv_)) ** 2, 0.5))
# 直接の模型：N=16, M=? で G が面の中の回転であること
Ng, Mg = 16, 4
sg = np.ones(Ng) / 4
Og = np.eye(Ng)
for j in range(Mg):
    Og[j, j] = -1
Dg = 2 * np.outer(sg, sg) - np.eye(Ng)
thg = math.asin(math.sqrt(Mg / Ng))
stg = sg.copy()
okg = True
for kk in range(6):
    okg &= near(sum(stg[:Mg] ** 2), math.sin((2 * kk + 1) * thg) ** 2)
    stg = Dg @ Og @ stg
ck("発展4 目印 M 個のとき、k 回のあとの確率 sin^2((2k+1)θ)、sin^2θ = M/N", okg)


def county(theta, Tn):
    P_ = np.zeros(Tn)
    ks = np.arange(Tn)
    for sgn in (1, -1):
        a_ = np.exp(2j * sgn * theta * ks) / math.sqrt(Tn)
        am = np.array([np.sum(a_ * np.exp(-2j * math.pi * ks * y_ / Tn)) for y_ in range(Tn)]) / math.sqrt(Tn)
        P_ += 0.5 * np.abs(am) ** 2
    return P_


Py = county(math.pi / 8, 64)
ck("発展4(2) T=64、θ=π/8 なら y = 8 と 56 が半々", near(Py[8], 0.5) and near(Py[56], 0.5))
Pm = county(0.41, 64)
yb = 64 * 0.41 / math.pi
ck("発展4(2) 割り切れないときも、Tθ/π と T-Tθ/π の両どなりに 8/π^2 = 81% 以上", Pm[int(yb)] + Pm[int(yb) + 1] + Pm[64 - int(yb)] + Pm[64 - int(yb) - 1] >= 8 / math.pi ** 2 and near(8 / math.pi ** 2, 0.81, 1e-3))
qh = (2 - math.sqrt(2)) / 4
ck("発展4(3) y = 8：M/N = sin^2(π/8) = (2-√2)/4 = 0.146、N=1024 で 150", near(qh, math.sin(math.pi / 8) ** 2) and near(qh, 0.146, 5e-4) and near(1024 * qh, 150, 0.1))
dth = math.pi / 128
ck("発展4(3) y の ±1/2 は θ の ±π/(2T) = 0.0245、M の ±18", near(dth, 0.0245, 5e-5) and near(1024 * math.sin(math.pi / 4) * dth, 17.8, 0.05))
ck("発展4(3) G の回数 1+2+…+32 = 63、63個の抜き取りなら ±46", sum(2 ** j for j in range(6)) == 63 and near(1024 * math.sqrt(qh * (1 - qh) / 63), 45.6, 0.05) and near(qh * (1 - qh), 0.125))
ck("発展4(3) 精度を10倍：G は10倍（ずれは 1/T）、抜き取りは100倍（ずれは 1/√n）", near((math.pi / 128) / (math.pi / 1280), 10) and near(math.sqrt(0.125 / 63) / math.sqrt(0.125 / 6300), 10))

# ───────── 発展5 直す間隔には、ちょうどよい長さがある
lam = sp.symbols("lambda")
pf = (1 - lam) / 2
ck("発展5(1) 倍率 λ = 1-2p、3個の符号では 1-2P = λ(3-λ^2)/2", sp.expand(1 - 2 * (3 * pf ** 2 - 2 * pf ** 3) - lam * (3 - lam ** 2) / 2) == 0)
r_ = dm(randket())
lm = math.exp(-0.3)
pz = (1 - lm) / 2
ck("発展5(1) 非対角が e^{-τ/T2} 倍 = 確率 p=(1-e^{-τ/T2})/2 で Z", np.allclose((1 - pz) * r_ + pz * Z @ r_ @ Z, r_ * np.array([[1, lm], [lm, 1]])))
# 3個の位相反転の符号を実際に回す
code_p = [kron(kp, kp, kp), kron(km, km, km)]
v = randket()
enc = v[0] * code_p[0] + v[1] * code_p[1]
rho = dm(enc)
for j in range(3):
    Zj = on(Z, j, 3)
    rho = (1 - pz) * rho + pz * Zj @ rho @ Zj
X12 = on(X, 0, 3) @ on(X, 1, 3)
X23 = on(X, 1, 3) @ on(X, 2, 3)
fix = {(1, 1): np.eye(8), (-1, 1): on(Z, 0, 3), (-1, -1): on(Z, 1, 3), (1, -1): on(Z, 2, 3)}
out = np.zeros((8, 8), complex)
for s1 in (1, -1):
    for s2 in (1, -1):
        Q = (np.eye(8) + s1 * X12) / 2 @ (np.eye(8) + s2 * X23) / 2
        out += fix[(s1, s2)] @ Q @ rho @ Q @ fix[(s1, s2)].conj().T
lrho = np.array([[code_p[i].conj() @ out @ code_p[j] for j in range(2)] for i in range(2)])
Pfail = 3 * pz ** 2 - 2 * pz ** 3
rn, ro = bloch(dm(v)), bloch(lrho)
ck("発展5(2) 直したあとは、確率 P=3p^2-2p^3 で2つの項が入れかわる：矢印は (n_x, (1-2P)n_y, (1-2P)n_z)", near(np.trace(lrho).real, 1) and np.allclose(ro, (rn[0], (1 - 2 * Pfail) * rn[1], (1 - 2 * Pfail) * rn[2])))
xq = sp.symbols("x", positive=True)
ser = sp.series(sp.log(sp.exp(-xq) * (3 - sp.exp(-2 * xq)) / 2), xq, 0, 3).removeO()
ck("発展5(2) ln(1-2P) ≈ -(3/2)(τ/T2)^2", sp.simplify(ser + sp.Rational(3, 2) * xq ** 2) == 0)
qe = 1 / 1200
rate = lambda t_: 1.5 * t_ + 2 * qe / t_
ts = math.sqrt(4 * qe / 3)
ck("発展5(3) 速さ (3/2)τ/T2^2 + 2q/τ は τ* = 2T2√(q/3) で最小 2√(3q)/T2", near(rate(ts), 2 * math.sqrt(3 * qe)) and rate(ts * 1.01) > rate(ts) < rate(ts * 0.99) and near(ts, 2 * math.sqrt(qe / 3)))
ck("発展5(3) q=1/1200：τ* = T2/30、寿命 10T2（T2=100μs で 3.3μs、1.0ms）", near(ts, 1 / 30) and near(1 / rate(ts), 10) and near(100 / 30, 3.3, 0.05))
x_ = ts
exact = -(math.log(math.exp(-x_) * (3 - math.exp(-2 * x_)) / 2) + math.log(1 - 2 * qe)) / x_
ck("発展5(3) 近似しない計算でも、寿命は 10T2 から 5% 以内", abs(1 / exact - 10) < 0.5)
ck("発展5(3) 得になるのは q < 1/12 のめやす", near(2 * math.sqrt(3 / 12), 1))
ck("発展5(3) τ を T2/300 に縮めると寿命は約 2.0T2", near(1 / rate(1 / 300), 2.0, 0.03))
xx = 1 / 3
ck("発展5(3) τ=T2/3 では近似が外れ、近似しない値は 2.8T2", near(-xx / (math.log(math.exp(-xx) * (3 - math.exp(-2 * xx)) / 2) + math.log(1 - 2 * qe)), 2.8, 0.05))

# ───────── 総合1 2個の量子ビットの計算機を動かす
UZ = lambda ph_: np.diag(np.exp(-1j * ph_ / 2 * np.array([1, -1, -1, 1])))
CZ = np.diag([1, 1, 1, -1]).astype(complex)
Sd = S.conj().T
ck("総合1(1) g = 2π×5.0 MHz、φ=π/2 まで 50 ns", near((math.pi / 2) / (2 * math.pi * 5e6), 50e-9, 1e-15))
ck("総合1(2) CZ = e^{iπ/4}(S†⊗S†)U(π/2)", np.allclose(np.exp(1j * math.pi / 4) * kron(Sd, Sd) @ UZ(math.pi / 2), CZ))
ck("総合1(3) CNOT = (I⊗H) CZ (I⊗H)、|00> → Φ+", np.allclose(kron(I2, H) @ CZ @ kron(I2, H), C12) and np.allclose(kron(I2, H) @ CZ @ kron(H, H) @ kron(k0, k0), Phip))
okd = True
for ph_ in (0, 0.5, math.pi / 2, 2.2, math.pi):
    st = UZ(ph_) @ kron(kp, kp)
    Cm = st.reshape(2, 2)
    ra = Cm @ Cm.conj().T
    okd &= near(abs(np.linalg.det(Cm)), abs(math.sin(ph_)) / 2) and np.allclose(bloch(ra), (math.cos(ph_), 0, 0))
ck("総合1(4) |++> から：|det C| = |sin φ|/2、ρ_A の矢印 (cos φ,0,0)", okd)
ck("総合1(4) φ=π/2 で1ビット、φ=π で |-->、φ=π/3 で固有値 3/4・1/4（0.811 ビット）", near(ent(ptrace(dm(UZ(math.pi / 2) @ kron(kp, kp)), [0], 2)), ln2) and same(UZ(math.pi) @ kron(kp, kp), kron(km, km)) and near(ent(ptrace(dm(UZ(math.pi / 3) @ kron(kp, kp)), [0], 2)) / ln2, 0.811, 5e-4))
Dq = 2 * np.ones((4, 4)) / 4 - np.eye(4)
XXg = kron(X, X)
ck("総合1(5) D = -(H⊗H)(X⊗X)CZ(X⊗X)(H⊗H)", np.allclose(-HH @ XXg @ CZ @ XXg @ HH, Dq))
ck("総合1(5) |00> → H⊗H → CZ → D → |11> が確率1", near(abs((Dq @ CZ @ HH @ kron(k0, k0))[3]) ** 2, 1))
XI = kron(X, I2)
ck("総合1(6) 目印を 01 にするには、量子ビット1の X で CZ をはさむ", np.allclose(XI @ CZ @ XI, np.diag([1, -1, 1, 1])) and near(abs((Dq @ XI @ CZ @ XI @ HH @ kron(k0, k0))[1]) ** 2, 1))
for gm in (0, 0.3, 0.8, 1):
    r_ = dm(CZ @ HH @ kron(k0, k0))
    for j in range(2):
        Zj = on(Z, j, 2)
        r_ = (1 + gm) / 2 * r_ + (1 - gm) / 2 * Zj @ r_ @ Zj
    r_ = Dq @ r_ @ Dq
    ck(f"総合1(7) γ={gm}：目印が出る確率 ((1+γ)/2)^2", near(r_[3, 3].real, ((1 + gm) / 2) ** 2))
ck("総合1(8) 1回だけ呼ぶふつうの方法は 1/2、得なのは γ > √2-1 = 0.414、t < 0.88T2", near(1 / 4 + 3 / 4 * 1 / 3, 0.5) and near(math.sqrt(2) - 1, 0.414, 5e-4) and near(-math.log(math.sqrt(2) - 1), 0.88, 2e-3))
ck("総合1(8) T2 = 20 μs、200 ns：γ = 0.990、確率 0.990", near(math.exp(-0.01), 0.990, 5e-4) and near(((1 + math.exp(-0.01)) / 2) ** 2, 0.990, 5e-4))

# ───────── 総合2 遠い2人に、質のよいベル状態を届ける
ck("総合2(1) 600 km 直接：10^{-12}、毎秒 10^9 個でも 1000 s に1個、300 km なら 10^{-6}", near(600 / 50, 12) and near(1 / (1e9 * 1e-12), 1000) and near(300 / 50, 6) and near(1e9 * 1e-6, 1000))
rg = lambda g_: (1 + g_) / 2 * dm(Phip) + (1 - g_) / 2 * dm(Phim)
gx = math.exp(-0.37)
r_ = dm(Phip)
for j in range(2):
    Zj = on(Z, j, 2)
    r_ = (1 + gx) / 2 * r_ + (1 - gx) / 2 * Zj @ r_ @ Zj
ck("総合2(2) 2個が t ずつ待つと g = e^{-2t/T2}", np.allclose(r_, rg(gx ** 2)))
ck("総合2(2) 300 km の知らせは 1.5 ms、g = 0.80 以上には T2 > 13 ms", near(300e3 / 2.0e8, 1.5e-3) and near(2 * 1.5 / math.log(1 / 0.8), 13.4, 0.05) and near(math.log(1.25), 0.223, 5e-4))


def swap(ra_, rb_):
    big = np.kron(ra_, rb_)
    U_ = on(H, 1, 4) @ cnot(1, 2, 4)
    big = U_ @ big @ U_.conj().T
    tot = np.zeros((4, 4), complex)
    pr_ = []
    zz_ = []
    for m1 in (0, 1):
        for m2 in (0, 1):
            K = np.kron(np.kron(I2, np.kron([k0, k1][m1], [k0, k1][m2]).reshape(1, 4)), I2)
            q_ = K @ big @ K.conj().T
            pr_.append(np.trace(q_).real)
            zz_.append(np.trace(np.kron(P0, I2) @ q_).real / np.trace(q_).real)
            G_ = np.kron(I2, np.linalg.matrix_power(Z, m1) @ np.linalg.matrix_power(X, m2))
            tot += G_ @ q_ @ G_.conj().T
    return tot, pr_, zz_


sw, prs, zzs = swap(rg(0.8), rg(0.6))
ck("総合2(3) つなぐと g1·g2、中継点の4つの結果は 1/4 ずつ", np.allclose(sw, rg(0.48)) and np.allclose(prs, 0.25))
ck("総合2(8) 中継点の結果を知っても、アリスの 0・1 は半々のまま", np.allclose(zzs, 0.5))
exx = lambda g_: np.trace(rg(g_) @ XX).real
ck("総合2(4) Z どうしの食いちがい 0、X どうし (1-g)/2（g=0.8 で 10%）", near(np.trace(rg(0.8) @ ZZ).real, 1) and near((1 - exx(0.8)) / 2, 0.1))
E = lambda g_, ta, tb: math.cos(ta) * math.cos(tb) + g_ * math.sin(ta) * math.sin(tb)
ck("総合2(5) E = cosθa cosθb + g sinθa sinθb", all(near(2 * psame(rg(g_), s1, s2) - 1, E(g_, s1, s2)) for g_ in (0.3, 0.8) for s1 in (0.4, 1.3) for s2 in (0.2, 2.5)))


def Sc(g_, ch):
    a_, a2, b_, b2 = math.pi / 2, 0, ch, -ch
    return E(g_, a_, b_) - E(g_, a_, b2) + E(g_, a2, b_) + E(g_, a2, b2)


ck("総合2(5) S = 2(cosχ + g sinχ)、最大 2√(1+g^2)、g=0.8 で 2.56（tanχ = g）", near(Sc(0.8, 0.5), 2 * (math.cos(0.5) + 0.8 * math.sin(0.5))) and near(max(Sc(0.8, c_) for c_ in np.linspace(0, 1.5, 15001)), 2 * math.sqrt(1.64), 1e-6) and near(2 * math.sqrt(1.64), 2.56, 2e-3) and near(Sc(0.8, math.atan(0.8)), 2 * math.sqrt(1.64)))


def distill(g_):
    # 組1 = 量子ビット 0(A)・1(B)、組2 = 2(A)・3(B)
    big = np.kron(rg(g_), rg(g_))
    U_ = cnot(0, 2, 4) @ cnot(1, 3, 4)
    big = U_ @ big @ U_.conj().T
    tot = np.zeros((4, 4), complex)
    for s_ in (kp, km):
        K = np.kron(np.kron(s_, s_).conj().reshape(1, 4), np.eye(4))
        tot += K @ big @ K.conj().T
    pr_ = np.trace(tot).real
    return pr_, tot / pr_


pr_, od = distill(0.8)
ck("総合2(6) 残す確率 (1+g^2)/2 = 0.82、g' = 2g/(1+g^2) = 0.976（食いちがい 10% → 1.2%）", near(pr_, 0.82) and np.allclose(od, rg(1.6 / 1.64)) and near(1.6 / 1.64, 0.976, 5e-4) and near((1 - 1.6 / 1.64) / 2, 0.012, 3e-4))
gd = lambda g_: 2 * g_ / (1 + g_ * g_)
ck("総合2(7) g=0.9 を4本：つなぐだけ 0.656、つないでから選ぶ 0.917、選んでからつなぐ 0.978", near(0.9 ** 4, 0.656, 5e-4) and near(gd(0.9 ** 4), 0.917, 5e-4) and near(gd(0.9) ** 4, 0.978, 5e-4))
ck("総合2(7) 残す確率：つないでから 0.715、1本ずつなら 0.905", near((1 + 0.9 ** 8) / 2, 0.715, 5e-4) and near((1 + 0.81) / 2, 0.905))

# ───────── 読み物 第62巻
ck("読み物1 cos^2(Θ/2)：60° 3/4、90° 1/2、120° 1/4", all(near(math.cos(math.radians(t_) / 2) ** 2, v_) for t_, v_ in ((60, .75), (90, .5), (120, .25))))
ck("読み物1 2^300 は約 2e90", rel(2.0 ** 300, 2e90, 0.03))
ck("読み物1 H を2回かけると |0> にもどり、あいだで測ると半々", np.allclose(H @ H @ k0, k0) and near(0.5 * abs((H @ k0)[0]) ** 2 + 0.5 * abs((H @ k1)[0]) ** 2, 0.5))
ck("読み物1 H Z H = X：|0>→|+>→|->→|1>", np.allclose(H @ Z @ H, X))
ck("読み物2 Φ+ は ±で必ずそろい、00・11 の半々は ±で半分だけそろう", near((1 + np.trace(dm(Phip) @ XX).real) / 2, 1) and near((1 + np.trace(mix @ XX).real) / 2, 0.5))
ck("読み物2 S = -Σλlnλ：ベル状態の片方 1 ビット、0.9 と 0.1 なら 0.47 ビット", near(ent(ptrace(dm(Phip), [0], 2)) / ln2, 1) and near(sq(0.1) / ln2, 0.47, 5e-3))
ck("読み物3 テレポーテーション：|ψ>=|1> の4つの結果で、ボブは |1>,|1>,|0>,|0>（符号を除く）", all(same(np.linalg.matrix_power(X, m2) @ np.linalg.matrix_power(Z, m1) @ k1, [k1, k0][m2]) for m1 in (0, 1) for m2 in (0, 1)))
ck("読み物3 (3/4)^20 = 0.3%", near(0.75 ** 20, 0.003, 3e-4))
xs_ = sp.symbols("x_")
ck("読み物3 x = x^2 の解は 0 と 1", set(sp.solve(xs_ ** 2 - xs_, xs_)) == {0, 1})
ck("読み物3 2√2 = 2.83", near(2 * math.sqrt(2), 2.83, 2e-3))
ck("読み物4 N=4：1/2 → 平均 1/4 → 目印 1、ほか 0", np.allclose(grover_once(4, 1)[1], [1, 0, 0, 0]))
ck("読み物4 N=2^30 で 5e8 回と 2.6e4 回", rel(2 ** 29, 5e8, 0.08) and rel(math.pi / 4 * 2 ** 15, 2.6e4, 0.02))
ck("読み物5 7^x mod 15 = 1,7,4,13,1、gcd(48,15)=3、gcd(50,15)=5", [pow(7, k_, 15) for k_ in range(5)] == [1, 7, 4, 13, 1] and math.gcd(48, 15) == 3 and math.gcd(50, 15) == 5)
F16 = np.array([[np.exp(2j * math.pi * x * y_ / 16) for x in range(16)] for y_ in range(16)]) / 4
v16 = np.zeros(16)
v16[[1, 5, 9, 13]] = 0.5
ck("読み物5 1,5,9,13 の重ね合わせ → 0,4,8,12 が 1/4 ずつ", np.allclose(np.abs(F16 @ v16) ** 2, [0.25 if y_ % 4 == 0 else 0 for y_ in range(16)]))
s4 = [sum(1j ** (k_ * d_) for k_ in range(4)) for d_ in range(4)]
ck("読み物5 4つの矢印の和：そろえば 4、90°・180°・270° ずつ回ると 0", np.allclose(s4, [4, 0, 0, 0]))
ck("読み物5 n=30：ゲート 465 個、N log2 N = 3.2e10", 30 * 31 // 2 == 465 and rel(2 ** 30 * 30, 3.2e10, 0.01))
ck("読み物6 cos 0.1 = 0.995、100個で 0.61、500個で 0.082", near(math.cos(0.1), 0.995, 5e-5) and near(math.cos(0.1) ** 100, 0.61, 5e-3) and near(math.cos(0.1) ** 500, 0.082, 5e-4))
ck("読み物6 p=0.01：3p^2-2p^3 = 2.98e-4（約34分の1）", near(3e-4 - 2e-6, 2.98e-4) and near(0.01 / 2.98e-4, 34, 0.5))

print(f"合計 {count} 項目、NG {bad}")
sys.exit(1 if bad else 0)
