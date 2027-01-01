# 問題集・読み物 第46巻の目次案の検算。各行 OK / NG。NG が1つでもあれば終了コード1。
import sys, itertools, math, cmath
import numpy as np, sympy as sp
from fractions import Fraction as F
ng = 0; cnt = 0
def ck(name, ok):
    global ng, cnt
    cnt += 1
    ok = bool(ok); ng += (not ok)
    print(("OK " if ok else "NG ") + name)
def near(a, b, tol=1e-9): return np.allclose(a, b, atol=tol, rtol=0)
def rel(a, b, r): return abs(a - b) <= r * abs(b)
d2r = math.pi / 180
def expm(A):
    A = np.array(A, dtype=complex); w = max(1, int(np.ceil(np.linalg.norm(A)))) ; k = 2 ** int(np.ceil(np.log2(w)) + 6)
    B = A / k; T = np.eye(len(A), dtype=complex); S = T.copy()
    for n in range(1, 16): T = T @ B / n; S = S + T
    while k > 1: S = S @ S; k //= 2
    return S
I2 = np.eye(2, dtype=complex)
sx = np.array([[0, 1], [1, 0]], complex); sy = np.array([[0, -1j], [1j, 0]]); sz = np.diag([1, -1]).astype(complex)
Jx = np.array([[0, 0, 0], [0, 0, -1], [0, 1, 0]], float); Jy = np.array([[0, 0, 1], [0, 0, 0], [-1, 0, 0]], float); Jz = np.array([[0, -1, 0], [1, 0, 0], [0, 0, 0]], float)
def com(a, b): return a @ b - b @ a
def spin(j):
    d = int(round(2 * j + 1)); m = [j - k for k in range(d)]
    Z = np.diag(m).astype(complex); P = np.zeros((d, d), complex)
    for k in range(1, d): P[k - 1, k] = math.sqrt((j - m[k]) * (j + m[k] + 1))
    return (P + P.conj().T) / 2, (P - P.conj().T) / 2j, Z, P
def chi(j, a): return sum(math.cos((-j + k) * a) for k in range(int(round(2 * j + 1))))
def Rot(n, a): n = np.array(n, float); return expm(a * (n[0] * Jx + n[1] * Jy + n[2] * Jz)).real
def SU(n, a): return math.cos(a / 2) * I2 - 1j * math.sin(a / 2) * (n[0] * sx + n[1] * sy + n[2] * sz)

# ---- 基本1 万華鏡
def M(ph): return np.array([[math.cos(2 * ph), math.sin(2 * ph)], [math.sin(2 * ph), -math.cos(2 * ph)]])
def R2(a): return np.array([[math.cos(a), -math.sin(a)], [math.sin(a), math.cos(a)]])
def gen(gs, lim=200):
    E = [np.eye(len(gs[0]), dtype=gs[0].dtype)]; fr = list(E)
    while fr:
        nf = []
        for x in fr:
            for g in gs:
                y = g @ x
                if not any(np.allclose(y, z, atol=1e-7) for z in E): E.append(y); nf.append(y)
        fr = nf
        if len(E) > lim: return E
    return E
ck("基本1 折り返し2回 M(φ)M(0) = R(2φ)", near(M(0.7) @ M(0), R2(1.4)))
ck("基本1 φ=60° は6個、45° は8個、72° は10個、50° は36個", [len(gen([M(0), M(a * d2r)])) for a in (60, 45, 72, 50)] == [6, 8, 10, 36])
ck("基本1 φ=50° の回転は100° で、18回でもどる", min(k for k in range(1, 100) if 100 * k % 360 == 0) == 18 and F(50, 180) == F(5, 18))
imgs = sorted(round(math.degrees(math.atan2(*(g @ [math.cos(20 * d2r), math.sin(20 * d2r)])[::-1])) % 360) for g in gen([M(0), M(60 * d2r)]))
ck("基本1 20° のしるしの6つの像は 20,100,140,220,260,340°", imgs == [20, 100, 140, 220, 260, 340])
ck("基本1 m1 m2 m1 は 120° の線の折り返し", near(M(0) @ M(60 * d2r) @ M(0), M(120 * d2r)))

# ---- 基本2 回るだけの3原子
Dr = np.array([[0, 0, 1], [1, 0, 0], [0, 1, 0]], complex); Ds1 = np.array([[1, 0, 0], [0, 0, 1], [0, 1, 0]], complex)
def H3(th): return -(cmath.exp(-1j * th) * Dr + cmath.exp(1j * th) * Dr @ Dr)
w = cmath.exp(2j * math.pi / 3); okk = True
for th in (0.0, 0.3, 0.9):
    for n in (0, 1, -1):
        v = np.array([w ** (-n * k) for k in (1, 2, 3)]) / math.sqrt(3)
        okk &= near(Dr @ v, w ** n * v) and near(H3(th) @ v, -2 * math.cos(2 * math.pi * n / 3 - th) * v)
ck("基本2 E_n = −2t cos(120°n − θ)、D(r) の固有値 ω^n", okk)
th = 0.4; Ep = -2 * math.cos(2 * math.pi / 3 - th); Em = -2 * math.cos(2 * math.pi / 3 + th)
ck("基本2 E_{±1} = t cosθ ∓ √3 t sinθ、差 2√3 t sinθ、和は0", near([Ep, Em], [math.cos(th) - math.sqrt(3) * math.sin(th), math.cos(th) + math.sqrt(3) * math.sin(th)]) and near(Em - Ep, 2 * math.sqrt(3) * math.sin(th)) and near(Ep + Em - 2 * math.cos(th), 0))
ck("基本2 r と交換、s1 は θ→−θ", near(com(H3(th), Dr), 0) and near(Ds1 @ H3(th) @ Ds1, H3(-th)))
ck("基本2 0<θ<60° で3つとも違い、60° で n=0 と n=1 が重なる", min(abs(a - b) for t in np.linspace(0.01, 1.04, 200) for a, b in itertools.combinations([-2 * math.cos(2 * math.pi * n / 3 - t) for n in (0, 1, -1)], 2)) > 1e-3 and near(-2 * math.cos(math.pi / 3), -2 * math.cos(math.pi / 3 * 2 - math.pi / 3)))
ck("基本2 θ=0 で −2t, t, t。60° では −t, −t, 2t", near(sorted(np.linalg.eigvalsh(H3(0))), [-2, 1, 1]) and near(sorted(np.linalg.eigvalsh(H3(math.pi / 3))), [-1, -1, 2]))

# ---- 基本3 平均
G3 = gen([Dr, Ds1]); P = sum(G3) / 6
ck("基本3 P²=P、D(h)P=P、3原子で tr P = 1（成分はすべて1/3）", len(G3) == 6 and near(P @ P, P) and all(near(g @ P, P) for g in G3) and near(np.trace(P), 1) and near(P, np.ones((3, 3)) / 3))
P2 = sum(np.kron(g, g) for g in G3) / 6
v1 = np.eye(3).reshape(9) / math.sqrt(3); v2 = (np.ones((3, 3)) - np.eye(3)).reshape(9) / math.sqrt(6)
ck("基本3 電子2つの9状態：(9+0+3)/6 = 2、変わらない2つの状態", near(np.trace(P2), 2) and near(P2 @ v1, v1) and near(P2 @ v2, v2) and near(np.linalg.norm(v1), 1) and near(np.linalg.norm(v2), 1))
T2d = gen([R2(120 * d2r), np.diag([-1.0, 1.0])])
A = np.diag([1.0, 0.0]); Aavg = sum(g @ A @ g.T for g in T2d) / 6
ck("基本3 diag(1,0) の平均は I/2（正三角形）", len(T2d) == 6 and near(Aavg, np.eye(2) / 2))
ck("基本3 長方形の群の平均は diag(1,0) のまま", near(sum(g @ A @ g.T for g in (np.eye(2), -np.eye(2), np.diag([1., -1]), np.diag([-1., 1]))) / 4, A))

# ---- 基本4 車いす
G = np.zeros((3, 3)); G[0, 1] = -1; G[1, 0] = 1
Px = np.zeros((3, 3)); Px[0, 2] = 1; Py = np.zeros((3, 3)); Py[1, 2] = 1
ck("基本4 [G,Px]=Py、[G,Py]=−Px、[Px,Py]=0", near(com(G, Px), Py) and near(com(G, Py), -Px) and near(com(Px, Py), 0))
def four(a, t): return (expm(a * Px) @ expm(t * G) @ expm(-a * Px) @ expm(-t * G)).real
a, t = 1.0, math.pi / 6; g1 = four(a, t)
ck("基本4 4つの動きの行き先 (a(1−cosθ), −a sinθ)、向きは元どおり", near(g1[:2, 2], [a * (1 - math.cos(t)), -a * math.sin(t)]) and near(g1[:2, :2], np.eye(2)))
ck("基本4 a=1.0 m、30°：前へ0.13 m、右へ0.50 m。交換子の見積もり0.52 m", rel(g1[0, 2], 0.134, .01) and near(g1[1, 2], -0.5) and rel(a * t, 0.52, .01))
g2 = g1 @ four(-a, -t)
ck("基本4 符号を変えてもう1組：まっすぐ右へ 2a sinθ = 1.0 m", near(g2[:2, 2], [0, -1.0]) and near(g2[:2, :2], np.eye(2)))
# 途中の点（図のため）
path = [np.eye(3)]; 
for m in (expm(a * Px), expm(t * G), expm(-a * Px), expm(-t * G)): path.append(path[-1] @ m)
ck("基本4 途中の点 (0,0)→(1,0)→(1,0)→(0.134,−0.5)", near([p[:2, 2].real for p in path], [[0, 0], [1, 0], [1, 0], [1 - math.cos(t), -.5], [1 - math.cos(t), -.5]]))

# ---- 基本5 行列から角と軸
A_ = np.array([[0, 0, 1], [1, 0, 0], [0, 1, 0]], float); B_ = np.array([[2, -1, 2], [2, 2, -1], [-1, 2, 2]]) / 3
n111 = np.ones(3) / math.sqrt(3)
ck("基本5 tr R = 1+2cosα、反対称の部分 = sinα n·J", all(near(np.trace(Rot(n, al)), 1 + 2 * math.cos(al)) and near((Rot(n, al) - Rot(n, al).T) / 2, math.sin(al) * (n[0] * Jx + n[1] * Jy + n[2] * Jz)) for n, al in (((0.6, 0, 0.8), 1.1), (n111, 2.5))))
ck("基本5 A は (1,1,1) のまわりの120°、B は60°、B²=A", near(A_, Rot(n111, 2 * math.pi / 3)) and near(B_, Rot(n111, math.pi / 3)) and near(B_ @ B_, A_) and near(np.trace(B_), 2))
UA = SU(n111, 2 * math.pi / 3); UB = SU(n111, math.pi / 3)
ck("基本5 U_A = ½(I − i(σx+σy+σz))、U_B = (√3/2)I − (i/(2√3))(σx+σy+σz)、U_B²=U_A", near(UA, (I2 - 1j * (sx + sy + sz)) / 2) and near(UB, math.sqrt(3) / 2 * I2 - 1j / (2 * math.sqrt(3)) * (sx + sy + sz)) and near(UB @ UB, UA))
ck("基本5 (tr U)² = 1 + tr R（A で1、B で3）", near(np.trace(UA) ** 2, 1 + np.trace(A_)) and near(np.trace(UA) ** 2, 1) and near(np.trace(UB) ** 2, 3) and near(1 + np.trace(B_), 3))
ck("基本5 180° では反対称の部分が0、n と −n の U は符号だけ違う", near(Rot(n111, math.pi), Rot(n111, math.pi).T) and near(SU(n111, math.pi), -SU(-n111, math.pi)))

# ---- 基本6 大きな l
tab = {"1": (1, 1, 1), "2": (1, 1, -1), "3": (2, -1, 0)}; nC = (1, 2, 3)
def dec(ch): return [F(sum(n * a * b for n, a, b in zip(nC, tab[k], ch)), 6) for k in "123"]
def chl(l): return (2 * l + 1, round(chi(l, 2 * math.pi / 3)), round(chi(l, math.pi)))
ck("基本6 χ_l(120°) は l を3で割った余り 0,1,2 で 1,0,−1、χ_l(180°)=(−1)^l", all(chl(l)[1] == (1, 0, -1)[l % 3] and chl(l)[2] == (-1) ** l for l in range(40)))
ck("基本6 ずれの上限 5/6, 5/6, 1/3", all(abs(dec(chl(l))[0] - F(2 * l + 1, 6)) <= F(5, 6) and abs(dec(chl(l))[1] - F(2 * l + 1, 6)) <= F(5, 6) and abs(dec(chl(l))[2] - F(2 * (2 * l + 1), 6)) <= F(1, 3) for l in range(60)))
ck("基本6 上限 5/6 に本当に届く l がある（Γ1：l=6、Γ2：l=9）", abs(dec(chl(6))[0] - F(13, 6)) == F(5, 6) and max(abs(dec(chl(l))[1] - F(2 * l + 1, 6)) for l in range(12)) == F(5, 6))
ck("基本6 l=20：7, 6, 14、準位27個、41=7+6+28。見積もり 6.8, 6.8, 13.7、27.3個", dec(chl(20)) == [7, 6, 14] and 7 + 6 + 28 == 41 and rel(41 / 6, 6.8, .01) and rel(82 / 6, 13.7, .01) and rel(41 * 4 / 6, 27.3, .01))
ck("基本6 l≥3 では3種類とも1つ以上（l=3：1,2,2）、l=2 では Γ2 がない", all(min(dec(chl(l))) >= 1 for l in range(3, 60)) and dec(chl(3)) == [1, 2, 2] and dec(chl(2)) == [1, 0, 2])

# ---- 基本7 3m²−j(j+1)
def tens2(j):
    X, Y, Z, Pp = spin(j); Mm = Pp.conj().T; J2 = X @ X + Y @ Y + Z @ Z
    return X, Y, Z, Pp, Mm, J2
okk = True
for j in (1, 1.5, 2, 2.5):
    X, Y, Z, Pp, Mm, J2 = tens2(j); T0 = 3 * Z @ Z - J2
    T1 = com(Pp, T0) / math.sqrt(6); T2 = com(Pp, T1) / 2
    okk &= near(com(Z, T0), 0) and near(com(Z, T1), T1) and near(com(Z, T2), 2 * T2) and near(com(Pp, T2), 0) and near(com(Mm, T1), math.sqrt(6) * T0)
ck("基本7 3Jz²−J² は k=2, q=0 の既約テンソル演算子", okk)
shift = lambda j: [F(3) * F(m2, 2) ** 2 - F(int(2 * j), 2) * (F(int(2 * j), 2) + 1) for m2 in range(int(2 * j), -int(2 * j) - 1, -2)]
ck("基本7 表 j=1/2:0,0／1:1,−2,1／3/2:3,−3,−3,3／2:6,−3,−6,−3,6／5/2:10,−2,−8,…", shift(.5) == [0, 0] and shift(1) == [1, -2, 1] and shift(1.5) == [3, -3, -3, 3] and shift(2) == [6, -3, -6, -3, 6] and shift(2.5) == [10, -2, -8, -8, -2, 10])
ck("基本7 どの j でも和は0", all(sum(shift(j / 2)) == 0 for j in range(1, 12)))
from sympy.physics.quantum.cg import CG
def cg(a, b, c_, d, e, f): return sp.nsimplify(CG(*[sp.Rational(x) for x in (a, b, c_, d, e, f)]).doit())
r0 = [cg(2, m, 2, 0, 2, m) for m in (2, 1, 0)]
ck("基本7 クレブシュ-ゴルダン係数 ⟨2m 20|2m⟩ の比も 6:−3:−6", sp.simplify(r0[0] / r0[1] + 2) == 0 and sp.simplify(r0[0] / r0[2] + 1) == 0)

# ---- 基本8 3つの向きの階段
lam = [None] + [np.zeros((3, 3), complex) for _ in range(8)]
lam[1][0, 1] = lam[1][1, 0] = 1; lam[2][0, 1] = -1j; lam[2][1, 0] = 1j; lam[3][:] = np.diag([1, -1, 0]); lam[4][0, 2] = lam[4][2, 0] = 1
lam[5][0, 2] = -1j; lam[5][2, 0] = 1j; lam[6][1, 2] = lam[6][2, 1] = 1; lam[7][1, 2] = -1j; lam[7][2, 1] = 1j; lam[8][:] = np.diag([1, 1, -2]) / math.sqrt(3)
T = [None] + [l / 2 for l in lam[1:]]
Q = np.diag([F(2, 3), F(-1, 3), F(-1, 3)]).astype(float)
ck("基本8 Q は T6±iT7 と交換、T1±iT2 とは交換しない", near(com(Q, T[6] + 1j * T[7]), 0) and not near(com(Q, T[1] + 1j * T[2]), 0))
up = T[6] + 1j * T[7]
ck("基本8 T6+iT7 は s を d に移す（ウェイトは (−1/2, 1) 動く）", near(up @ [0, 0, 1], [0, 1, 0]) and (F(-1, 2) - 0, F(1, 3) + F(2, 3)) == (F(-1, 2), 1))
qs = {'u': (F(1, 2), F(1, 3)), 'd': (F(-1, 2), F(1, 3)), 's': (F(0), F(-2, 3))}
from collections import Counter
c10 = Counter(); 
for t3 in itertools.combinations_with_replacement('uds', 3):
    i3 = sum(qs[q][0] for q in t3); y = sum(qs[q][1] for q in t3); c10[i3 + y / 2] += 1
ck("基本8 10重項を電荷で分けると −1:4、0:3、+1:2、+2:1", c10 == Counter({F(-1): 4, F(0): 3, F(1): 2, F(2): 1}))
c8 = Counter()
for q, qb in itertools.product('uds', 'uds'):
    if (q, qb) != ('s', 's'): c8[(qs[q][0] - qs[qb][0]) + (qs[q][1] - qs[qb][1]) / 2] += 1
ck("基本8 8重項は電荷 −1:2、0:4（3＋1）、+1:2 で 8=3+2+2+1、10=4+3+2+1", c8 == Counter({F(-1): 2, F(0): 4, F(1): 2}))

# ---- 標準1 ベンゼン
def hexops():
    ops = []
    for k in range(6): ops.append(tuple((i + k) % 6 for i in range(6)))
    for k in range(6): ops.append(tuple((k - i) % 6 for i in range(6)))
    return ops
ops = hexops(); cols = list(itertools.product((0, 1), repeat=6))
def act(p, c): 
    r = [0] * 6
    for i in range(6): r[p[i]] = c[i]
    return tuple(r)
fix = [sum(act(p, c) == c for c in cols) for p in ops]
orb = {}
for c in cols: orb.setdefault(min(act(p, c) for p in ops), set()).add(c)
ck("標準1 動かない並び：e 64、±60° 2、±120° 4、180° 8、裏返し 16×3 と 8×3、合計156、156/12=13", fix[0] == 64 and fix[1] == fix[5] == 2 and fix[2] == fix[4] == 4 and fix[3] == 8 and sorted(fix[6:]) == [8] * 3 + [16] * 3 and sum(fix) == 156 and len(orb) == 13 and len(set(ops)) == 12)
bn = Counter(sum(k) for k in orb)
ck("標準1 D の数ごとに 1,1,3,3,3,1,1", [bn[i] for i in range(7)] == [1, 1, 3, 3, 3, 1, 1])
ck("標準1 D が3つの20通りは 12+6+2（変えない操作の数 1, 2, 6）", sorted(len(v) for k, v in orb.items() if sum(k) == 3) == [2, 6, 12] and math.comb(6, 3) == 20)
ck("標準1 並びの種類の大きさ × 変えない操作の数 = 12", all(len(v) * sum(act(p, k) == k for p in ops) == 12 for k, v in orb.items()))

# ---- 標準2 四角い分子
pos = np.array([[1, 1], [-1, 1], [-1, -1], [1, -1]]) / 1.0
def Kmat(k, kd):
    K = np.zeros((8, 8))
    for i, j, kk in [(0, 1, k), (1, 2, k), (2, 3, k), (3, 0, k), (0, 2, kd), (1, 3, kd)]:
        n = pos[j] - pos[i]; n = n / np.linalg.norm(n); b = np.zeros(8); b[2 * j:2 * j + 2] = n; b[2 * i:2 * i + 2] = -n; K += kk * np.outer(b, b)
    return K
ck("標準2 辺のばねだけ：ω² は 0が4つ、2k/m が4つ、トレース 8k/m", near(np.linalg.eigvalsh(Kmat(1, 0)), [0, 0, 0, 0, 2, 2, 2, 2]) and near(np.trace(Kmat(1, 0)), 8))
ck("標準2 対角線のばねも：2k'/m（Γ3）、2k/m（3つ）、2(k+k')/m（Γ1）", near(np.linalg.eigvalsh(Kmat(1, .3)), [0, 0, 0, .6, 2, 2, 2, 2.6]))
D4 = gen([R2(math.pi / 2), np.diag([1., -1.])]); D4tab = {}
def rep8(g):
    M8 = np.zeros((8, 8))
    for i in range(4):
        j = [k for k in range(4) if np.allclose(pos[k], g @ pos[i])][0]; M8[2 * j:2 * j + 2, 2 * i:2 * i + 2] = g
    return M8
def cls(g):
    if np.linalg.det(g) > 0: return {2: 0, -2: 1, 0: 2}[round(np.trace(g))]
    return 3 if abs(g[0, 0]) < .5 else 4      # 3: 対角線の裏返し, 4: 辺の中点
T4 = [(1, 1, 1, 1, 1), (1, 1, 1, -1, -1), (1, 1, -1, 1, -1), (1, 1, -1, -1, 1), (2, -2, 0, 0, 0)]
mult = [sum(T4[i][cls(g)] * np.trace(rep8(g)) for g in D4) / 8 for i in range(5)]
ck("標準2 動きの表現（8次元）は Γ1+Γ2+Γ3+Γ4+2Γ5", len(D4) == 8 and near(mult, [1, 1, 1, 1, 2]))
rhom = (pos * np.array([1, -1, 1, -1])[:, None]).reshape(8); rect = (pos @ np.diag([1, -1])).reshape(8); brea = pos.reshape(8)
trap = np.array([[1, 0], [-1, 0], [1, 0], [-1, 0]], float).reshape(8)
def isrep(v, i): return near(sum(T4[i][cls(g)] * rep8(g) @ v for g in D4) * T4[i][0] / 8, v)
ck("標準2 広がる=Γ1、ひし形=Γ3、長方形=Γ4、台形=Γ5", isrep(brea, 0) and isrep(rhom, 2) and isrep(rect, 3) and isrep(trap, 4))
Kd = Kmat(1, .3)
ck("標準2 形ごとの ω²：広がる 2(k+k')、ひし形 2k'、長方形 2k、台形 2k", near(Kd @ brea, 2.6 * brea) and near(Kd @ rhom, .6 * rhom) and near(Kd @ rect, 2 * rect) and near(Kd @ trap, 2 * trap))
def angs(u, e=1e-6):
    p = pos + e * u.reshape(4, 2); r = []
    for i in range(4):
        a1 = p[(i + 1) % 4] - p[i]; a2 = p[(i - 1) % 4] - p[i]; r.append((math.acos(a1 @ a2 / np.linalg.norm(a1) / np.linalg.norm(a2)) - math.pi / 2) / e)
    return np.array(r)
ck("標準2 角の変化：長方形の形では0、台形とひし形では0でない", near(angs(rect), 0, 1e-4) and np.min(abs(angs(trap))) > .5 and np.min(abs(angs(rhom))) > .5)

# ---- 標準3 輪の上の電子
N = 25; ms = np.arange(-N, N + 1)
def ring(V3=0, V6=0, V4=0): 
    H = np.diag(ms.astype(float) ** 2)
    for n, V in ((3, V3), (6, V6), (4, V4)): H += V / 2 * (np.eye(2 * N + 1, k=n) + np.eye(2 * N + 1, k=-n))
    return np.linalg.eigvalsh(H)
ck("標準3 指標 2cos(120°m)：m が3の倍数で (2,2,0)=Γ1+Γ2、ほかは (2,−1,0)=Γ3", dec((2, 2, 0)) == [1, 1, 0] and dec((2, -1, 0)) == [0, 0, 1] and all(near(2 * math.cos(2 * math.pi * m / 3), 2 if m % 3 == 0 else -1) for m in range(1, 9)))
v = .02; e = ring(V3=v)
ck("標準3 2次の摂動：m=0 は −V²/18ε、m=1 は −V²/10ε（2つとも）", near(e[0] / v ** 2, -1 / 18, 1e-3) and near((e[1:3] - 1) / v ** 2, [-.1, -.1], 1e-3))
ck("標準3 m=3：sin は −V²/108ε、cos は +5V²/108ε、差 V²/18ε", near((e[5:7] - 9) / v ** 2, [-1 / 108, 5 / 108], 1e-3) and F(5, 108) + F(1, 108) == F(1, 18))
e = ring(V3=6.0)
ck("標準3 V0=6ε と強くても m=1,2 の組は重なったまま、m=3 の組は分かれる", near(e[1], e[2], 1e-8) and abs(e[5] - e[6]) > .1 and near(e[3], e[4], 1e-8))
e = ring(V6=.001)
ck("標準3 cos6φ では m=3 が1次で ±V1/2 に分かれる", near((e[5:7] - 9) / .001, [-.5, .5], 1e-3) and near(e[1], e[2], 1e-9))
e = ring(V4=.01)
ck("標準3 cos4φ（正方形）では m=2 が1次で分かれ、m=1, 3 は分かれない", near((e[3:5] - 4) / .01, [-.5, .5], 1e-2) and near(e[1], e[2], 1e-9) and near(e[5], e[6], 1e-9))

# ---- 標準4 相空間を1周
al, be = sp.symbols('alpha beta', real=True)
X3 = sp.Matrix([[0, 1, 0], [0, 0, 0], [0, 0, 0]]); Y3 = sp.Matrix([[0, 0, 0], [0, 0, 1], [0, 0, 0]]); C3 = X3 * Y3 - Y3 * X3
ex = lambda M_: sp.eye(3) + M_ + M_ * M_ / 2
ck("標準4 [A,B] が両方と交換すれば e^A e^B e^{−A} e^{−B} = e^{[A,B]}（3行3列の例）", sp.simplify(ex(al * X3) * ex(be * Y3) * ex(-al * X3) * ex(-be * Y3) - ex(al * be * C3)) == sp.zeros(3))
x, aa, qq, hb, kk = sp.symbols('x a q hbar k', real=True, positive=True); f = sp.Function('f')
Tt = lambda g, s: g.subs(x, x - s * aa); Kk = lambda g, s: sp.exp(sp.I * s * qq * x / hb) * g
res = Kk(Tt(Kk(Tt(f(x), -1), -1), 1), 1)
ck("標準4 K(q)T(a)K(−q)T(−a) = e^{iaq/ℏ}（関数にほどこして）", sp.simplify(res / f(x) - sp.exp(sp.I * aa * qq / hb)) == 0)
ck("標準4 a = 10 nm なら q = h/a = 6.6e−26 kg·m/s", rel(6.626e-34 / 1e-8, 6.6e-26, .01))

# ---- 標準5 ずれた磁場
def stay(U): return abs(U[0, 0]) ** 2
ex_, ey_ = (1, 0, 0), (0, 1, 0); okk = True
for ep in (0, .1, .2, -.13):
    a1 = math.pi / 2 * (1 + ep); UB_ = SU(ex_, a1) @ SU(ey_, 2 * a1) @ SU(ex_, a1)
    okk &= near(UB_, math.cos(a1) * (math.cos(a1) * I2 - 1j * math.sin(a1) * sx) - 1j * math.sin(a1) * sy) and near(stay(SU(ex_, 2 * a1)), math.sin(math.pi * ep / 2) ** 2) and near(stay(UB_), math.sin(math.pi * ep / 2) ** 4)
ck("標準5 3回の回転の積と、残る確率 sin²(πε/2) と sin⁴(πε/2)", okk)
ck("標準5 10%：2.4% と 0.060%、20%：9.5% と 0.91%", rel(math.sin(9 * d2r) ** 2, .0245, .01) and rel(math.sin(9 * d2r) ** 4, .00060, .01) and rel(math.sin(18 * d2r) ** 2, .0955, .01) and rel(math.sin(18 * d2r) ** 4, .0091, .01))
ck("標準5 残りを1%以下にできるずれ：1回なら6.4%、3回なら20%（sin 18.4° = 0.316）", rel(2 / math.pi * math.asin(.1), .064, .01) and rel(2 / math.pi * math.asin(math.sqrt(.1)), .205, .01) and rel(math.degrees(math.asin(math.sqrt(.1))), 18.4, .01))
ck("標準5 ずれがなければ3回の積は −iσy（y 軸のまわりの180°）", near(SU(ex_, math.pi / 2) @ SU(ey_, math.pi) @ SU(ex_, math.pi / 2), -1j * sy))
dl = .15; v0 = Rot(ex_, math.pi / 2 - dl) @ [0, 0, 1]; v1_ = Rot(ey_, math.pi) @ v0; v2_ = Rot(ex_, math.pi / 2 - dl) @ v1_
ck("標準5 図：90°−δ → 折り返して 90°+δ → 180°（まん中が正確に180°のとき）", near(math.acos(v0[2]), math.pi / 2 - dl) and near(math.acos(v1_[2]), math.pi / 2 + dl) and near(v2_, [0, 0, -1]))

# ---- 標準6 同じ粒子
okk = True
for j2 in range(1, 8):
    j = j2 / 2
    for a_ in (.3, 1.7, 2.9):
        S = sum(chi(J, a_) for J in range(j2, -1, -2)); An = sum(chi(J, a_) for J in range(j2 - 1, -1, -2))
        okk &= near((chi(j, a_) ** 2 + chi(j, 2 * a_)) / 2, S) and near((chi(j, a_) ** 2 - chi(j, 2 * a_)) / 2, An)
ck("標準6 ½[χ_j(α)² ± χ_j(2α)]：対称は J=2j,2j−2,…、反対称は 2j−1,2j−3,…（j=1/2〜7/2）", okk)
rng = np.random.default_rng(1); D_ = rng.normal(size=(4, 4)) + 1j * rng.normal(size=(4, 4)); W_ = np.zeros((16, 16))
for a_, b_ in itertools.product(range(4), repeat=2): W_[4 * b_ + a_, 4 * a_ + b_] = 1
ck("標準6 tr[Ŵ(D⊗D)] = tr(D²)", near(np.trace(W_ @ np.kron(D_, D_)), np.trace(D_ @ D_)))
ck("標準6 j=3/2 の同じフェルミ粒子2つ：J=0,2 で 1+5=6=C(4,2)", 1 + 5 == 6 == math.comb(4, 2))
ck("標準6 2p の電子2つ：(L=2,0;S=0) と (L=1;S=1) で 5+1+9=15=C(6,2)", 5 + 1 + 9 == 15 == math.comb(6, 2))

# ---- 標準7 1重項の数
sing = lambda n: math.comb(n, n // 2) - math.comb(n, n // 2 + 1)
ck("標準7 1重項の数 1, 2, 5, 14（N=2,4,6,8）= C(N,N/2)/(N/2+1)", [sing(n) for n in (2, 4, 6, 8)] == [1, 2, 5, 14] and all(sing(n) == math.comb(n, n // 2) // (n // 2 + 1) for n in range(2, 20, 2)))
def tot(n):
    X, Y, Z, _ = spin(.5); d = 2 ** n; S2 = np.zeros((d, d), complex)
    for O in (X, Y, Z):
        A_t = sum(np.kron(np.kron(np.eye(2 ** i), O), np.eye(2 ** (n - 1 - i))) for i in range(n)); S2 += A_t @ A_t
    return np.linalg.eigvalsh(S2)
ck("標準7 4つ・6つのスピンの全スピン0の数を行列で数えて 2, 5", sum(abs(tot(4)) < 1e-8) == 2 and sum(abs(tot(6)) < 1e-8) == 5)
al_ = sp.symbols('al', real=True)
ort = lambda i, j: sp.integrate(sp.sin((2 * i + 1) * al_ / 2) * sp.sin((2 * j + 1) * al_ / 2), (al_, 0, 2 * sp.pi)) / sp.pi
ck("標準7 (1/π)∫₀^{2π} χ_iχ_j sin²(α/2)dα = δ_ij（整数どうし）", ort(0, 0) == 1 and ort(1, 1) == 1 and ort(0, 1) == 0 and ort(1, 2) == 0 and ort(2, 2) == 1)
ck("標準7 N=4：(1/π)∫16cos⁴ sin² = 2、N=6：5", sp.integrate(sp.expand_trig(16 * sp.cos(al_) ** 4 * sp.sin(al_) ** 2) * 2, (al_, 0, sp.pi)) / sp.pi == 2 and sp.integrate(64 * sp.cos(al_) ** 6 * sp.sin(al_) ** 2 * 2, (al_, 0, sp.pi)) / sp.pi == 5)
ck("標準7 重みの合計 (1/π)∫₀^{2π} sin²(α/2)dα = 1", ort(0, 0) == 1)
ck("標準7 J が現れる回数 N=4：J=0,1,2 が 2,3,1 で 2+9+5=16", [math.comb(4, 2 + J) - math.comb(4, 3 + J) for J in (0, 1, 2)] == [2, 3, 1] and 2 + 9 + 5 == 16)

# ---- 標準8 円偏光
ck("標準8 ⟨½m 1q|½½⟩²：m=½,q=0 で1/3、m=−½,q=+1 で2/3", cg('1/2', '1/2', 1, 0, '1/2', '1/2') ** 2 == sp.Rational(1, 3) and cg('1/2', '-1/2', 1, 1, '1/2', '1/2') ** 2 == sp.Rational(2, 3))
ck("標準8 ⟨½m 1q|3/2 ½⟩²：m=½,q=0 で2/3、m=−½,q=+1 で1/3", cg('1/2', '1/2', 1, 0, '3/2', '1/2') ** 2 == sp.Rational(2, 3) and cg('1/2', '-1/2', 1, 1, '3/2', '1/2') ** 2 == sp.Rational(1, 3))
ck("標準8 (2/3)^11=0.0116、(2/3)^12=0.0077（12回で1%以下）", rel((2 / 3) ** 11, .0116, .01) and rel((2 / 3) ** 12, .0077, .01))
nn = sp.symbols('n', integer=True, positive=True)
ck("標準8 平均3回（j'=1/2）、平均1.5回（j'=3/2 で +1/2 へ移るまで）", sp.summation(nn * sp.Rational(1, 3) * sp.Rational(2, 3) ** (nn - 1), (nn, 1, sp.oo)) == 3 and sp.summation(nn * sp.Rational(2, 3) * sp.Rational(1, 3) ** (nn - 1), (nn, 1, sp.oo)) == sp.Rational(3, 2))
ck("標準8 角運動量の収支：吸う3ℏ = 原子に残る1ℏ + 出る2ℏ（出る3個のうち平均2個が q=+1）", 3 * cg('1/2', '-1/2', 1, 1, '1/2', '1/2') ** 2 == 2 and 3 - 2 == sp.Rational(1, 2) - sp.Rational(-1, 2))
ck("標準8 はじめ半々なら平均1.5個", F(1, 2) * 3 == F(3, 2))

# ---- 標準9 g因子
gJ = lambda L, S, J, g1=F(1), g2=F(2): (g1 + g2) / 2 + (g1 - g2) / 2 * (L * (L + 1) - S * (S + 1)) / (J * (J + 1))
h_ = F(1, 2)
ck("標準9 本編の式と同じ", all(gJ(F(L), F(S2, 2), F(J2, 2)) == 1 + (F(J2, 2) * (F(J2, 2) + 1) + F(S2, 2) * (F(S2, 2) + 1) - L * (L + 1)) / (2 * F(J2, 2) * (F(J2, 2) + 1)) for L in range(4) for S2 in range(4) for J2 in range(abs(2 * L - S2), 2 * L + S2 + 1, 2) if J2))
ck("標準9 L=S なら J によらず 3/2", all(gJ(F(L), F(L), F(J)) == F(3, 2) for L in range(1, 5) for J in range(1, 2 * L + 1)))
ck("標準9 L=1,S=3/2,J=1/2：8/3、L=3,S=5/2,J=1/2：−2/3", gJ(F(1), F(3, 2), h_) == F(8, 3) and gJ(F(3), F(5, 2), h_) == F(-2, 3))
ck("標準9 J=1/2：L=S+1/2 で 1−2S/3、L=S−1/2 で (5+2S)/3", all(gJ(S + h_, S, h_) == 1 - 2 * S / 3 and gJ(S - h_, S, h_) == (5 + 2 * S) / 3 for S in (F(1, 2), F(3, 2), F(5, 2), F(7, 2))))
okk = True
for L2, S2 in itertools.product(range(0, 9, 2), range(0, 8)):
    for J2 in range(abs(L2 - S2), L2 + S2 + 1, 2):
        if J2 == 0: continue
        L, S, J = F(L2, 2), F(S2, 2), F(J2, 2); q_ = lambda z: z * (z + 1); g_ = gJ(L, S, J)
        okk &= ((g_ > 2) == (q_(S) > q_(L) + q_(J))) and ((g_ < 1) == (q_(L) > q_(S) + q_(J))) and ((g_ < 0) == (q_(L) > q_(S) + 3 * q_(J)))
ck("標準9 g>2 ⇔ S²>L²+J²、g<1 ⇔ L²>S²+J²、g<0 ⇔ L²>S²+3J²（2乗は x(x+1)）", okk)

# ---- 標準10 電荷は整数
ck("標準10 ωI は SU(3)（ω³=1）、−I は SU(2)。電荷 ≡ −1/3", near(np.linalg.det(w * np.eye(3)), 1) and F(2, 3) - 1 == F(-1, 3))
okk = all((n - m) % 3 or (sum(c) - sum(d)).denominator == 1 for n in range(5) for m in range(4) for c in itertools.combinations_with_replacement((F(2, 3), F(-1, 3)), n) for d in itertools.combinations_with_replacement((F(2, 3), F(-1, 3)), m) if n + m)
ck("標準10 n−m が3の倍数なら電荷はいつも整数", okk)
def inv_dim(nq, nqb):   # SU(3) の1重項の数：全生成子の2乗和の0固有値
    d = 3 ** (nq + nqb); S = np.zeros((d, d), complex)
    for a_ in range(1, 9):
        tt = np.zeros((d, d), complex)
        for i in range(nq + nqb):
            g_ = T[a_] if i < nq else -T[a_].conj(); tt += np.kron(np.kron(np.eye(3 ** i), g_), np.eye(3 ** (nq + nqb - 1 - i)))
        S += tt @ tt
    ev = np.linalg.eigvalsh(S); return ev
sg = {k: int(sum(abs(inv_dim(*k)) < 1e-8)) for k in ((1, 1), (2, 0), (3, 0), (2, 2), (2, 1), (4, 1))}
ck("標準10 1重項の数：qq̄ 1、qq 0、qqq 1、qqq̄ 0、qqq̄q̄ 2、qqqqq̄ 3", sg == {(1, 1): 1, (2, 0): 0, (3, 0): 1, (2, 2): 2, (2, 1): 0, (4, 1): 3})

# ---- 発展1 立方体
cub = gen([np.round(Rot((0, 0, 1), math.pi / 2)), np.round(Rot((1, 0, 0), math.pi / 2))])
def ccls(g):
    t_ = round(np.trace(g))
    if t_ == 3: return 'e'
    if t_ == 1: return '90'
    if t_ == 0: return '120'
    return '180a' if np.count_nonzero(np.abs(np.diag(g)) > .5) == 3 else '180b'
cc = Counter(ccls(g) for g in cub); order = ['e', '90', '180a', '120', '180b']; nc = [1, 6, 3, 8, 6]
ck("発展1 24個、類 1, 6, 3, 8, 6", len(cub) == 24 and [cc[k] for k in order] == nc)
O = {'1': (1, 1, 1, 1, 1), "1'": (1, -1, 1, 1, -1), '2': (2, 0, 2, -1, 0), '3': (3, 1, -1, 0, -1), "3'": (3, -1, -1, 0, 1)}
ck("発展1 指標の表の直交性、1+1+4+9+9=24", all(sum(n * a_ * b_ for n, a_, b_ in zip(nc, O[i], O[j])) == (24 if i == j else 0) for i in O for j in O) and 1 + 1 + 4 + 9 + 9 == 24)
diag = [np.array(v_) for v_ in ((1, 1, 1), (-1, 1, 1), (1, -1, 1), (1, 1, -1))]
def sgn(g):
    p = [[k for k in range(4) if np.allclose(np.cross(g @ d_, diag[k]), 0)][0] for d_ in diag]
    return round(np.linalg.det(np.eye(4)[p]))
ck("発展1 4本の対角線の入れかえの符号が 1'、向きのベクトルが 3、積が 3'", all(sgn(g) == O["1'"][order.index(ccls(g))] and round(np.trace(g)) == O['3'][order.index(ccls(g))] and sgn(g) * round(np.trace(g)) == O["3'"][order.index(ccls(g))] for g in cub))
angc = [0, math.pi / 2, math.pi, 2 * math.pi / 3, math.pi]
def Odec(l): 
    c_ = [chi(l, a_) for a_ in angc]; return {k: round(sum(n * a_ * b_ for n, a_, b_ in zip(nc, O[k], c_)) / 24) for k in O}
ck("発展1 l=1→3、l=2→2+3'、l=3→1'+3+3'、l=4→1+2+3+3'", Odec(1) == {'1': 0, "1'": 0, '2': 0, '3': 1, "3'": 0} and Odec(2) == {'1': 0, "1'": 0, '2': 1, '3': 0, "3'": 1} and Odec(3) == {'1': 0, "1'": 1, '2': 0, '3': 1, "3'": 1} and Odec(4) == {'1': 1, "1'": 0, '2': 1, '3': 1, "3'": 1})
xx, yy, zz = sp.symbols('x y z'); p4 = xx**4 + yy**4 + zz**4 - sp.Rational(3, 5) * (xx**2 + yy**2 + zz**2)**2
ck("発展1 x⁴+y⁴+z⁴−(3/5)r⁴ はラプラス方程式を満たす（l=4）", sp.expand(sum(sp.diff(p4, s_, 2) for s_ in (xx, yy, zz))) == 0)
# d 軌道 5 状態の表現行列（実の2次形式の基底）
S5 = [np.array(m_, float) for m_ in ([[1, 0, 0], [0, -1, 0], [0, 0, 0]], [[-1, 0, 0], [0, -1, 0], [0, 0, 2]], [[0, 1, 0], [1, 0, 0], [0, 0, 0]], [[0, 0, 0], [0, 0, 1], [0, 1, 0]], [[0, 0, 1], [0, 0, 0], [1, 0, 0]])]
S5 = [s_ / np.linalg.norm(s_) for s_ in S5]
def D5(g): return np.array([[np.sum(a_ * (g @ b_ @ g.T)) for b_ in S5] for a_ in S5])
def levels(grp):   # 群で平均した一般のハミルトニアンの縮退の数
    r_ = np.random.default_rng(7).normal(size=(5, 5)); r_ = r_ + r_.T; H = sum(D5(g) @ r_ @ D5(g).T for g in grp) / len(grp)
    ev = np.linalg.eigvalsh(H); out = [1]
    for i in range(1, 5): 
        if abs(ev[i] - ev[i - 1]) < 1e-9: out[-1] += 1
        else: out.append(1)
    return sorted(out), H
D3c = gen([A_, -np.array([[0, 1, 0], [1, 0, 0], [0, 0, 1]], float)]); D4c = gen([np.round(Rot((0, 0, 1), math.pi / 2)), np.diag([1., -1, -1])])
ck("発展1 d の準位：立方体 2+3、辺の向きに伸ばす 1,1,1,2（4つ）、対角線の向き 1,2,2（3つ）", levels(cub)[0] == [2, 3] and levels(D4c)[0] == [1, 1, 1, 2] and levels(D3c)[0] == [1, 2, 2] and len(D3c) == 6 and len(D4c) == 8)
Hc = levels(cub)[1]; ck("発展1 x²−y² と 3z²−r² が2次元、xy, yz, zx が3次元", near(Hc[:2, 2:], 0) and near(Hc[0, 0], Hc[1, 1]) and near(Hc[2, 2], Hc[4, 4]))
def d3cls(g): return {3: 0, 0: 1, -1: 2}[round(np.trace(g))]
ck("発展1 対角線の向き：2→Γ3、3'→Γ1+Γ3、合わせて Γ1+2Γ3（本編の答え）", near([sum(tab[k][d3cls(g)] * np.trace(D5(g)[:2, :2]) for g in D3c) / 6 for k in "123"], [0, 0, 1]) and near([sum(tab[k][d3cls(g)] * np.trace(D5(g)[2:, 2:]) for g in D3c) / 6 for k in "123"], [1, 0, 1]))
xyz4 = lambda p: p[0]**4 + p[1]**4 + p[2]**4 - .6 * (p @ p)**2
# 球面の求積（多項式次数8まで正確）でのずれの比
gz, gw = np.polynomial.legendre.leggauss(8); ph = np.arange(16) * 2 * math.pi / 16
pts = [(np.array([math.sqrt(1 - z_**2) * math.cos(p_), math.sqrt(1 - z_**2) * math.sin(p_), z_]), w_ / 32) for z_, w_ in zip(gz, gw) for p_ in ph]
sh = [sum(w_ * (p_ @ s_ @ p_)**2 * xyz4(p_) for p_, w_ in pts) / sum(w_ * (p_ @ s_ @ p_)**2 for p_, w_ in pts) for s_ in S5]
ck("発展1 平均からのずれの比 2次元:3次元 = 3:(−2)", near(sh[0], sh[1]) and near(sh[2], sh[3]) and near(sh[0] / sh[2], -1.5) and near(2 * sh[0] + 3 * sh[2], 0))

# ---- 発展2 振動子とSU(3)
Nmax = 4
def level(N_): return [(i, j, N_ - i - j) for i in range(N_, -1, -1) for j in range(N_ - i, -1, -1)]
def Fop(A_m, N_):
    st = level(N_); idx = {s: i for i, s in enumerate(st)}; M_ = np.zeros((len(st),) * 2, complex)
    for s in st:
        for i, j in itertools.product(range(3), repeat=2):
            if A_m[i, j] == 0 or s[j] == 0: continue
            c_ = math.sqrt(s[j]); u_ = list(s); u_[j] -= 1; c_ *= math.sqrt(u_[i] + 1); u_[i] += 1
            M_[idx[tuple(u_)], idx[s]] += A_m[i, j] * c_
    return M_
ck("発展2 [F_A,F_B]=F_[A,B]（N=1〜4、ゲルマン行列の全部の組）", all(near(com(Fop(T[a_], n_), Fop(T[b_], n_)), Fop(com(T[a_], T[b_]), n_)) for n_ in (1, 2, 3, 4) for a_ in range(1, 9) for b_ in range(a_ + 1, 9)))
C2 = lambda n_: sum(Fop(T[a_], n_) @ Fop(T[a_], n_) for a_ in range(1, 9))
ck("発展2 縮退 1,3,6,10。N 番目の準位は既約（交換する行列は単位行列の定数倍だけ）", [len(level(n_)) for n_ in range(4)] == [1, 3, 6, 10] and all(sum(np.linalg.svd(np.vstack([np.kron(np.eye(len(level(n_))), Fop(T[a_], n_)) - np.kron(Fop(T[a_], n_).T, np.eye(len(level(n_)))) for a_ in range(1, 9)]))[1] < 1e-9) == 1 for n_ in (1, 2)))
def wt(s): return tuple(sum(s[i] * qs['uds'[i]][k] for i in range(3)) for k in (0, 1))
ck("発展2 N=2 のウェイトは uu, ud+du, … の6つと同じ、N=3 は10重項と同じ", sorted(wt(s) for s in level(2)) == sorted(tuple(sum(qs[q][k] for q in c_) for k in (0, 1)) for c_ in itertools.combinations_with_replacement('uds', 2)) and sorted(wt(s) for s in level(3)) == sorted(tuple(sum(qs[q][k] for q in c_) for k in (0, 1)) for c_ in itertools.combinations_with_replacement('uds', 3)))
Lz = Fop(lam[2], 1); Lx_ = Fop(lam[7], 1); Ly_ = -Fop(lam[5], 1)
ck("発展2 L_z=ℏF(λ2)、L_x=ℏF(λ7)、L_y=−ℏF(λ5) は角運動量の交換関係", near(com(Lx_, Ly_), 1j * Lz) and near(com(Ly_, Lz), 1j * Lx_) and near(Lz, 1j * Jz) and near(Lx_, 1j * Jx) and near(Ly_, 1j * Jy))
def Lsq(n_): return sum(Fop(m_, n_) @ Fop(m_, n_) for m_ in (lam[7], -lam[5], lam[2]))
ck("発展2 L²：N=2 は l=2（5つ）と l=0（1つ）、N=3 は l=3 と l=1", near(sorted(np.linalg.eigvalsh(Lsq(2))), [0] + [6] * 5) and near(sorted(np.linalg.eigvalsh(Lsq(3))), [2] * 3 + [12] * 7))
Ladj = lambda O_: sum(com(m_, com(m_, O_)) for m_ in (lam[7], -lam[5], lam[2]))
ck("発展2 残りの5つ（λ1,λ3,λ4,λ6,λ8）は回転で k=2 として変わる（k(k+1)=6）", all(near(Ladj(lam[k_]), 6 * lam[k_]) for k_ in (1, 3, 4, 6, 8)) and all(near(Ladj(lam[k_]), 2 * lam[k_]) for k_ in (2, 5, 7)))
ck("発展2 χ1² − χ0 = χ1 + χ2（8 = 3 + 5）", all(near(chi(1, a_)**2 - 1, chi(1, a_) + chi(2, a_)) for a_ in (.4, 1.9)))
Ig = lambda n_: sp.gamma(n_ + sp.Rational(1, 2)) / 2
r4_2 = Ig(5) / Ig(3); r4_0 = (4 * Ig(5) - 12 * Ig(4) + 9 * Ig(3)) / (4 * Ig(3) - 12 * Ig(2) + 9 * Ig(1))
ck("発展2 ⟨ρ⁴⟩：N=2 の l=2 で 63/4、l=0 で 75/4、差 3（l=0 が 3gℓ⁴ 高い）", sp.simplify(r4_2) == sp.Rational(63, 4) and sp.simplify(r4_0) == sp.Rational(75, 4))
tt_, w0 = sp.symbols('t omega', positive=True); X0 = sp.symbols('X1:4', real=True); V0_ = sp.symbols('V1:4', real=True)
xs = [X0[i] * sp.cos(w0 * tt_) + V0_[i] / w0 * sp.sin(w0 * tt_) for i in range(3)]; ps = [sp.diff(s_, tt_) for s_ in xs]
ck("発展2 古典の A_ij = p_ip_j/2m + mω²x_ix_j/2 は時間によらない", sp.simplify(ps[0] * ps[1] / 2 + w0**2 * xs[0] * xs[1] / 2 - (V0_[0] * V0_[1] / 2 + w0**2 * X0[0] * X0[1] / 2)) == 0 and sp.simplify(ps[0]**2 / 2 + w0**2 * xs[0]**2 / 2 - (V0_[0]**2 / 2 + w0**2 * X0[0]**2 / 2)) == 0)

# ---- 発展3 2つの光
def pols(k): 
    k = np.array(k, float) / np.linalg.norm(k); h0 = np.array([0, 1., 0]) if abs(k[1]) < .9 else np.array([1., 0, 0]); e1 = np.cross(k, h0); e1 /= np.linalg.norm(e1); return e1, np.cross(k, e1)
def Wth(th_): return sum(abs(e1 @ e2)**2 for e1 in pols((0, 0, 1)) for e2 in pols((math.sin(th_), 0, math.cos(th_))))
ck("発展3 偏りについて足すと 1+cos²θ、180° と 90° で 2:1", all(near(Wth(t_), 1 + math.cos(t_)**2) for t_ in (0, .5, 1.2, math.pi / 2, 2.6, math.pi)) and near(Wth(math.pi) / Wth(math.pi / 2), 2))
ck("発展3 平均は 4/3、W/平均 = 1 + ½P2", all(near(.75 * (1 + math.cos(t_)**2), 1 + .5 * (3 * math.cos(t_)**2 - 1) / 2) for t_ in (.3, 1.4)) and sp.integrate(1 + x**2, (x, -1, 1)) / 2 == sp.Rational(4, 3))
# 球成分で m の和をとる道
def sph(m_): return {1: np.array([-1, -1j, 0]) / math.sqrt(2), 0: np.array([0, 0, 1.]), -1: np.array([1, -1j, 0]) / math.sqrt(2)}[m_]
th_ = .8; pw = {m_: sum(abs(np.vdot(sph(m_), e_))**2 for e_ in pols((0, 0, 1))) for m_ in (1, 0, -1)}
em = {m_: sum(abs(np.vdot(e_, sph(m_)))**2 for e_ in pols((math.sin(th_), 0, math.cos(th_)))) for m_ in (1, 0, -1)}
ck("発展3 別の道：光1が z へ出ると m=±1 だけ、m=±1 からの光は (1+cos²θ)/2、m=0 からは sin²θ", near([pw[1], pw[0], pw[-1]], [1, 0, 1]) and near([em[1], em[0], em[-1]], [(1 + math.cos(th_)**2) / 2, math.sin(th_)**2, (1 + math.cos(th_)**2) / 2]))
ck("発展3 磁場（y の向き）で角 ωt 回ると W ∝ 1+cos²(θ−ωt)", near(sum(abs(e2 @ (Rot((0, 1, 0), .37) @ e1))**2 for e1 in pols((0, 0, 1)) for e2 in pols((math.sin(1.1), 0, math.cos(1.1)))), 1 + math.cos(1.1 - .37)**2))
tau, om, th0 = 1.0, .8, .6; ts = np.linspace(0, 40, 400001); yv = np.exp(-ts) * (1 + np.cos(th0 - om * ts)**2)
num = np.sum((yv[1:] + yv[:-1]) / 2) * (ts[1] - ts[0]); u2 = 2 * om * tau
ck("発展3 寿命で平均すると 3/2 + ½(cos2θ + 2ωτ sin2θ)/(1+(2ωτ)²)", near(num, 1.5 + .5 * (math.cos(2 * th0) + u2 * math.sin(2 * th0)) / (1 + u2**2), 1e-6))
# 中間が j=1/2：½→½→½
def cgf(a, b, c_, d, e, f): return float(cg(a, b, c_, d, e, f))
def dip(jf, ji):   # ⟨jf mf| r_q |ji mi⟩ → 成分 (x,y,z) の行列3つ
    df, di = int(2 * jf + 1), int(2 * ji + 1); q_ = {q: np.zeros((df, di)) for q in (1, 0, -1)}
    for a_ in range(df):
        for b_ in range(di):
            for q in (1, 0, -1):
                mf, mi = sp.Rational(int(2 * jf), 2) - a_, sp.Rational(int(2 * ji), 2) - b_
                if mf == mi + q: q_[q][a_, b_] = cgf(sp.Rational(int(2 * ji), 2), mi, 1, q, sp.Rational(int(2 * jf), 2), mf)
    return [(q_[-1] - q_[1]) / math.sqrt(2), 1j * (q_[-1] + q_[1]) / math.sqrt(2), q_[0]]
def casc(j0, j1, j2, t_):
    A1, A2 = dip(j1, j0), dip(j2, j1); s = 0
    for e1 in pols((0, 0, 1)):
        for e2 in pols((math.sin(t_), 0, math.cos(t_))):
            M_ = sum(e2[i] * A2[i] for i in range(3)) @ sum(e1[i] * A1[i] for i in range(3)); s += np.sum(abs(M_)**2)
    return s
v_ = [casc(.5, .5, .5, t_) for t_ in (0, .7, math.pi / 2, 2.2)]
ck("発展3 中間が j=1/2 なら角度によらない（½→½→½、3/2→½→½）", near(v_, v_[0]) and near([casc(1.5, .5, .5, t_) for t_ in (0, .7, 1.5)], casc(1.5, .5, .5, 0)))
ck("発展3 0→1→0 を同じ計算で：1+cos²θ に比例", near(casc(0, 1, 0, .7) / casc(0, 1, 0, math.pi / 2), 1 + math.cos(.7)**2))

# ---- 発展4 半整数のスピン
okk = True
for j2 in range(1, 7):
    X, Y, Z, _ = spin(j2 / 2); Rx, Ry = expm(-1j * math.pi * X), expm(-1j * math.pi * Y)
    okk &= near(Rx @ Ry, (-1)**j2 * Ry @ Rx, 1e-8)
ck("発展4 R_x(π)R_y(π) = (−1)^{2j} R_y(π)R_x(π)（j=1/2〜3）", okk)
Q8 = gen([-1j * sx, -1j * sy])
def conj(g): return {i for i, h in enumerate(Q8) for k in Q8 if np.allclose(k @ g @ k.conj().T, h)}
ck("発展4 8個の元、類は5つ（I、−I、±iσ が3組）、1+1+1+1+4=8", len(Q8) == 8 and len({frozenset(conj(g)) for g in Q8}) == 5 and sorted(len(s) for s in {frozenset(conj(g)) for g in Q8}) == [1, 1, 2, 2, 2])
def q8dec(j):   # 指標 (I, −I, x, y, z)
    c_ = [2 * j + 1, (-1)**int(2 * j) * (2 * j + 1)] + [chi(j, math.pi)] * 3; n_ = [1, 1, 2, 2, 2]
    TT = [(1, 1, 1, 1, 1), (1, 1, 1, -1, -1), (1, 1, -1, 1, -1), (1, 1, -1, -1, 1), (2, -2, 0, 0, 0)]
    return [round(sum(a_ * b_ * n__ for a_, b_, n__ in zip(c_, r_, n_)) / 8, 9) for r_ in TT]
ck("発展4 整数 j：1次元だけ（偶数 j：j/2+1 と j/2 が3種、奇数 j：(j−1)/2 と (j+1)/2 が3種）", all(q8dec(j) == ([j / 2 + 1] + [j / 2] * 3 + [0] if j % 2 == 0 else [(j - 1) / 2] + [(j + 1) / 2] * 3 + [0]) for j in range(0, 7)))
ck("発展4 半整数 j：2次元の表現が (2j+1)/2 個だけ", all(q8dec(j2 / 2) == [0, 0, 0, 0, (j2 + 1) / 2] for j2 in (1, 3, 5, 7)))
Dd, Ee = 1.0, .3
def HS(s): X, Y, Z, _ = spin(s); return Dd * Z @ Z + Ee * (X @ X - Y @ Y), Z
ev = np.linalg.eigvalsh(HS(1)[0]); dl_ = math.sqrt(Dd**2 + 3 * Ee**2); ev3, vec3 = np.linalg.eigh(HS(1.5)[0])
ck("発展4 S=1：0, D−E, D+E。S=3/2：(5/4)D ± √(D²+3E²) が2つずつ", near(ev, sorted([0, Dd - Ee, Dd + Ee])) and near(ev3, [1.25 * Dd - dl_] * 2 + [1.25 * Dd + dl_] * 2))
H15, Z15 = HS(1.5); b = 1e-5; evb = np.linalg.eigvalsh(H15 + b * Z15); xq = Dd / dl_
ck("発展4 磁場（z）での1次の分かれ：上の組 ±(½+x)、下の組 ±(½−x)、x=D/√(D²+3E²)", near(evb[2:] - ev3[2:], [-(0.5 + xq) * b, (0.5 + xq) * b], 1e-8) and near(evb[:2] - ev3[:2], [-abs(.5 - xq) * b, abs(.5 - xq) * b], 1e-8))
H1, Z1 = HS(1); evb = np.linalg.eigvalsh(H1 + b * Z1)
ck("発展4 S=1 では1次のずれなし（E≠0）", near(evb, ev, 1e-8))

# ---- 発展5 色の力
W3 = np.zeros((9, 9)); 
for a_, b_ in itertools.product(range(3), repeat=2): W3[3 * b_ + a_, 3 * a_ + b_] = 1
TT_ = sum(np.kron(T[a_], T[a_]) for a_ in range(1, 9)); TTb = sum(np.kron(T[a_], -T[a_].conj()) for a_ in range(1, 9))
ck("発展5 ΣT_a⊗T_a = ½(Ŵ − 1/3)", near(TT_, (W3 - np.eye(9) / 3) / 2))
ck("発展5 qq：6 で +1/3（6つ）、3̄ で −2/3（3つ）", near(np.linalg.eigvalsh(TT_), [-2 / 3] * 3 + [1 / 3] * 6))
ck("発展5 qq̄：1重項 −4/3、8重項 +1/6（8つ）、和は0", near(np.linalg.eigvalsh(TTb), [-4 / 3] + [1 / 6] * 8) and near(np.trace(TTb), 0))
e3 = (inv_dim(3, 0) - 4) / 2
ck("発展5 qqq：1で −2、8で −1/2（16個）、10で +1（10個）、和は0", near(e3, [-2] + [-.5] * 16 + [1] * 10) and near(sum(e3), 0))
ck("発展5 C(R)：1で0、3で4/3、6で10/3、8で3、10で6", near(sorted(set(np.round(inv_dim(3, 0), 6))), [0, 3, 6]) and near(sorted(set(np.round(inv_dim(2, 0), 6))), [4 / 3, 10 / 3], 1e-5) and near(sum(t_ @ t_ for t_ in T[1:]), 4 / 3 * np.eye(3)))
ck("発展5 1つのクォークと、3̄ に組んだ2つ：−2 − (−2/3) = −4/3（反クォークと同じ）", F(-2) - F(-2, 3) == F(-4, 3))
sg1 = np.eye(3).reshape(9) / math.sqrt(3)
ck("発展5 1重項に生成子の和をかけると0（だから1重項どうしの力は0）", all(near((np.kron(T[a_], np.eye(3)) + np.kron(np.eye(3), -T[a_].conj())) @ sg1, 0) for a_ in range(1, 9)))

# ---- 総合1 陽子
ck("総合1 k 種類の3つ組：(k³,k,k²) → k(k+1)(k+2)/6、k(k−1)(k−2)/6、k(k²−1)/3", all(dec((k**3, k, k**2)) == [F(k * (k + 1) * (k + 2), 6), F(k * (k - 1) * (k - 2), 6), F(k * (k * k - 1), 3)] for k in range(1, 8)))
ck("総合1 k=3 で 10,1,8、k=2 で 4,0,2、27=10+1+16、8=4+4", dec((27, 3, 9)) == [10, 1, 8] and dec((8, 2, 4)) == [4, 0, 2] and 10 + 1 + 16 == 27)
prod = lambda i, j: dec(tuple(a_ * b_ for a_, b_ in zip(tab[i], tab[j])))
ck("総合1 Γi×Γj に Γ1 が1回入るのは i=j のときだけ。Γ2 が入る組は (1,2),(2,1),(3,3)", all(prod(i, j)[0] == (1 if i == j else 0) for i in "123" for j in "123") and {(i, j) for i in "123" for j in "123" if prod(i, j)[1]} == {('1', '2'), ('2', '1'), ('3', '3')})
ck("総合1 種類×スピンの対称な状態 40+16=56 = 6種類の3つ組 6·7·8/6", 10 * 4 + 8 * 2 == 56 == 6 * 7 * 8 // 6)
ck("総合1 色がないとき 8×2+1×4=20 = 6·5·4/6", 8 * 2 + 1 * 4 == 20 == 6 * 5 * 4 // 6)
ck("総合1 スピン1とスピン½から ½：√(2/3)|1,1⟩|↓⟩ − √(1/3)|1,0⟩|↑⟩", cg(1, 1, '1/2', '-1/2', '1/2', '1/2')**2 == sp.Rational(2, 3) and cg(1, 0, '1/2', '1/2', '1/2', '1/2')**2 == sp.Rational(1, 3) and cg(1, 1, '1/2', '-1/2', '1/2', '1/2') > 0 > cg(1, 0, '1/2', '1/2', '1/2', '1/2'))
mu, md = sp.symbols('mu_u mu_d'); mp = sp.Rational(2, 3) * (2 * mu - md) + sp.Rational(1, 3) * md; mn = mp.subs({mu: md, md: mu}, simultaneous=True)
ck("総合1 μ_p=(4μ_u−μ_d)/3、μ_n=(4μ_d−μ_u)/3、μ_u=−2μ_d で −3μ_d, 2μ_d、比 −2/3", sp.simplify(mp - (4 * mu - md) / 3) == 0 and sp.simplify(mp.subs(mu, -2 * md) + 3 * md) == 0 and sp.simplify(mn.subs(mu, -2 * md) - 2 * md) == 0)
# 射影定理でも：⟨σ_z(uu)⟩=4/3、⟨σ_z(d)⟩=−1/3
S1, S2_, Jt = 2, F(3, 4), F(3, 4)
ck("総合1 射影定理：⟨S_uu·J⟩=1、⟨S_d·J⟩=−1/4 → ⟨σ_z⟩ は uu で 4/3、d で −1/3、和1", (Jt + S1 - S2_) / 2 == 1 and (Jt + S2_ - S1) / 2 == F(-1, 4) and 2 * F(1) / Jt * h_ == F(4, 3) and 2 * F(-1, 4) / Jt * h_ == F(-1, 3))
ck("総合1 実測 −1.913/2.793 = −0.685（模型 −0.667、ちがい3%）", rel(-1.913 / 2.793, -.685, .001) and abs(-.685 / -(2 / 3) - 1) < .03)
ck("総合1 色がないと μ_p=μ_d、μ_n=μ_u で比 −2、Δ⁺⁺（スピン3/2）は 3μ_u = 2μ_p", sp.simplify(3 * mu - 2 * mp).subs(mu, -2 * md).simplify() == 0)
# 直接：spin×種類の対称化で陽子を作って確かめる（6種類=種類2×スピン2 に限る）
def sym3(anti=False):
    b_ = 4; vecs = []
    def idx(a, c_, d): return a * b_ * b_ + c_ * b_ + d
    P_ = np.zeros((b_**3,) * 2)
    for p in itertools.permutations(range(3)):
        s = round(np.linalg.det(np.eye(3)[list(p)])) if anti else 1
        for t3 in itertools.product(range(b_), repeat=3): P_[idx(*[t3[p[i]] for i in range(3)]), idx(*t3)] += s / 6
    return P_
def moment(anti):
    # 1粒子の基底: 0 u↑,1 u↓,2 d↑,3 d↓
    one = {'Sz': np.diag([.5, -.5, .5, -.5]), 'nu': np.diag([1., 1, 0, 0])}; X, Y, Z, _ = spin(.5)
    ss = [np.kron(np.eye(2), O_) for O_ in (X, Y, Z)]
    def tot_(O_): return sum(np.kron(np.kron(np.eye(4**i), O_), np.eye(4**(2 - i))) for i in range(3))
    P_ = sym3(anti); S2t = sum(tot_(s_) @ tot_(s_) for s_ in ss); H_ = P_ * 0 + 100 * (np.eye(64) - P_) + 10 * (tot_(one['nu']) - 2 * np.eye(64)) @ (tot_(one['nu']) - 2 * np.eye(64)) + (S2t - .75 * np.eye(64)) @ (S2t - .75 * np.eye(64)) + 3 * (tot_(one['Sz']) - .5 * np.eye(64)) @ (tot_(one['Sz']) - .5 * np.eye(64))
    ev_, U_ = np.linalg.eigh(H_); g_ = U_[:, 0]; assert abs(ev_[0]) < 1e-8 and ev_[1] > 1e-3
    mm = tot_(np.kron(np.diag([1., 0]), np.diag([1., -1]))); dd = tot_(np.kron(np.diag([0., 1]), np.diag([1., -1])))
    return [float(np.real(g_.conj() @ M_ @ g_)) for M_ in (mm, dd)]
ck("総合1 対称な uud 状態を行列で作って ⟨σ_z⟩：u 4/3、d −1/3", near(moment(False), [4 / 3, -1 / 3], 1e-7))
ck("総合1 反対称（色がない場合）の uud 状態：u 0、d 1", near(moment(True), [0, 1], 1e-7))

# ---- 追加（誤りの例、注意に書いた数）
ck("基本2 θ と −θ で準位の組は同じ（s1 が2つを入れかえる）", near(np.linalg.eigvalsh(H3(.4)), np.linalg.eigvalsh(H3(-.4))))
ck("基本4 (2) の誤り：右ではなく左と読む符号違い、向きは変わらない", near(g1[1, 2], -math.sin(t)) and near(com(Px, G), -Py))
ck("標準1 よくある誤り：64/12 = 5.33 は整数でない。回転だけ（6個）で数えると 84/6 = 14", F(64, 12).denominator != 1 and sum(fix[:6]) == 84 and 84 / 6 == 14)
ck("標準6 よくある誤り：j=3/2 の2つを区別すると16、J=0〜3 で 1+3+5+7=16", 1 + 3 + 5 + 7 == 16)
ck("標準5 3回の順番 x90 y180 x90 と、3回とも x の 90+180+90=360° は別物", near(SU(ex_, math.pi / 2) @ SU(ex_, math.pi) @ SU(ex_, math.pi / 2), -I2))
ck("標準8 j'=3/2 では m=+1/2 からも q=+1 で上がれる（係数の2乗1）", cg('1/2', '1/2', 1, 1, '3/2', '3/2') ** 2 == 1 and cg('1/2', '1/2', 1, 0, '3/2', '3/2') == 0)
ck("発展5 色の1重項2つ（中間子2つ）と、クォーク3つでは −8/3 と −2", 2 * F(-4, 3) == F(-8, 3))
ck("発展5 n 個の組の合計 ½[C(R) − 4n/3]：1重項なら n=2 で −4/3、n=3 で −2", F(1, 2) * (0 - F(8, 3)) == F(-4, 3) and F(1, 2) * (0 - 4) == -2)
ck("発展1 半整数を入れない確かめ：2l+1 = 次元の和（l=0〜4）", all(sum({'1': 1, "1'": 1, '2': 2, '3': 3, "3'": 3}[k] * v for k, v in Odec(l).items()) == 2 * l + 1 for l in range(5)))
ck("総合1 陽子の表：μ_u=(2/3)μ、μ_d=−(1/3)μ で μ_p=μ、μ_n=−(2/3)μ", mp.subs({mu: sp.Rational(2, 3), md: sp.Rational(-1, 3)}) == 1 and mn.subs({mu: sp.Rational(2, 3), md: sp.Rational(-1, 3)}) == sp.Rational(-2, 3))
ck("総合1 2つの既約表現の積の指標 Γ3×Γ3 = (4,1,0) → Γ1+Γ2+Γ3", dec((4, 1, 0)) == [1, 1, 1])

# ---- 読み物
ck("読み物 2回の順番：r s1 = s3、s1 r = s2（角の並び）", (lambda s1, r: (r(s1('abc')), s1(r('abc'))))(lambda s: s[0] + s[2] + s[1], lambda s: s[2] + s[0] + s[1]) == ('bac', 'cba'))
ck("読み物 3原子：指標 (3,0,1) → 1, 0, 1", dec((3, 0, 1)) == [1, 0, 1])
ck("読み物 l=2 の (5,−1,1) → 1, 0, 2 で準位3つ", dec((5, -1, 1)) == [1, 0, 2])
eps = 10 * d2r; Rr = Rot((1, 0, 0), eps) @ Rot((0, 1, 0), eps) @ Rot((1, 0, 0), -eps) @ Rot((0, 1, 0), -eps); ang = math.degrees(math.acos((np.trace(Rr) - 1) / 2))
ck("読み物 10°ずつの4つの回転で残る回転 1.74°（ε² の見積もり 1.75°）", rel(ang, 1.74, .005) and rel(math.degrees(eps**2), 1.75, .005))
ck("読み物 スピン½：360° で −1、720° で +1", near(SU((0, 0, 1), 2 * math.pi), -I2) and near(SU((0, 0, 1), 4 * math.pi), I2))
ck("読み物 強さの比 3:2:1（|CG|²=1, 2/3, 1/3）", [cg('1/2', '1/2', 1, q, '3/2', sp.Rational(1, 2) + q)**2 for q in (1, 0, -1)] == [1, sp.Rational(2, 3), sp.Rational(1, 3)])
ck("読み物 9=8+1、27=10+8+8+1、質量の差 153, 148, 予想 1533+150.5≈1684（実測1672）", 8 + 1 == 9 and 10 + 8 + 8 + 1 == 27 and 1385 - 1232 == 153 and 1533 - 1385 == 148 and rel(1533 + (1533 - 1232) / 2, 1684, .001))
ck("読み物 本を2回倒す：x軸90°→z軸90° と逆順で向きが違う", not near(Rot((0, 0, 1), math.pi / 2) @ Rot((1, 0, 0), math.pi / 2), Rot((1, 0, 0), math.pi / 2) @ Rot((0, 0, 1), math.pi / 2)))
ck("読み物 10° = 0.1745 ラジアン、2乗 0.0305", rel(eps, .1745, .001) and rel(eps**2, .0305, .002))
ck("読み物 Ω の予想 約1680 と 1672 の差は1%より小さい、下がる段の幅の平均は約150", (1680 - 1672) / 1672 < .01 and rel((1533 - 1232) / 2, 150, .01))
ck("基本7 Σm² = j(j+1)(2j+1)/3", all(sum(F(m2, 2) ** 2 for m2 in range(-j2, j2 + 1, 2)) == F(j2, 2) * (F(j2, 2) + 1) * (j2 + 1) / 3 for j2 in range(1, 12)))
ck("標準9 L と J のなす角：g>2 の例では L·J<0、g<0 の例では S·J<0", F(3, 4) + 2 - F(15, 4) < 0 and F(3, 4) + F(35, 4) - 12 < 0)
print(f"--- {cnt} 項目、NG {ng}")
sys.exit(1 if ng else 0)
