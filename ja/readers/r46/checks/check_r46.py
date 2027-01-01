#!/usr/bin/env python3
"""読み物 第46巻「群と表現」の検算。本文と図に出した式と数値を、本文とは独立に計算し直す。
図の数（角の並び、かけ算の表、係数、矢印、席）は figs.typ から読みとって、計算と照らす。
使い方: python3 -B ja/readers/r46/checks/check_r46.py   （各行が OK なら合格）"""
import itertools
import math
import pathlib
import re
import sys

import numpy as np
import sympy as sp

HERE = pathlib.Path(__file__).resolve().parent.parent
FIGS = (HERE / "figs.typ").read_text()
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(a, b, tol=1e-9):
    return np.allclose(np.asarray(a, complex), np.asarray(b, complex), atol=tol, rtol=0)


def about(a, b, tol):
    return abs(a - b) <= tol


# ── 見取り図 ─────────────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", FIGS))
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])

# ── 第1章：動きを「場所の行き先」で表す（0,1,2 ＝ 場所1,2,3）─────────
e, r = (0, 1, 2), (1, 2, 0)                      # r は 場所1→2→3→1
s1, s2, s3 = (0, 2, 1), (2, 1, 0), (1, 0, 2)     # s_k は場所 k を残す


def mul(a, b):
    """a b：b を先に、a をあとに"""
    return tuple(a[b[i]] for i in range(3))


r2 = mul(r, r)
G = {"e": e, "r": r, "r2": r2, "s1": s1, "s2": s2, "s3": s3}
inv = {v: k for k, v in G.items()}
N = list(G)


def corners(g):
    """g のあと、場所1,2,3 にある角（はじめは a,b,c）"""
    out = [None] * 3
    for i in range(3):
        out[g[i]] = "abc"[i]
    return "".join(out)


check("第1章 動かし方は 3 × 2 = 6 通りで全部（場所の並べかえ全部と一致）", set(G.values()) == set(itertools.permutations(range(3))) and len(G) == 3 * 2 == 6)
check("第1章 s1 のあと (a, c, b)、続けて r で (b, a, c) ＝ s3", corners(s1) == "acb" and corners(mul(r, s1)) == "bac" and mul(r, s1) == s3)
check("第1章 r のあと (c, a, b)、続けて s1 で (c, b, a) ＝ s2", corners(r) == "cab" and corners(mul(s1, r)) == "cba" and mul(s1, r) == s2)
check("第1章 r s1 ≠ s1 r", mul(r, s1) != mul(s1, r))
fig_after = {k: "".join(re.findall(r'"([abc])"', v)) for k, v in re.findall(r"(\w+): (\(\"[abc]\", \"[abc]\", \"[abc]\"\))", FIGS)}
check("図1.1・1.2 6つの動きのあとの角の並び", fig_after == {k: corners(g) for k, g in G.items()})
fig_mult = {k: re.findall(r'"(\w+)"', v) for k, v in re.findall(r"^  (\w+): (\((?:\"\w+\", ){5}\"\w+\"\)),$", FIGS, re.M)}
check("図1.3 かけ算の表 36 ます（行があと、列が先）", fig_mult == {a: [inv[mul(G[a], G[b])] for b in N] for a in N})
check("第1章 6 × 6 = 36 通り", 6 * 6 == 36)
check("第1章 どの行にも e がちょうど1回、どの行・列にも6つが1回ずつ", all(sorted(row) == sorted(N) for row in fig_mult.values()) and all(sorted(fig_mult[a][j] for a in N) == sorted(N) for j in range(6)))
check("第1章 r を戻すのは r²、s_k を戻すのは s_k 自身", mul(r, r2) == e and all(mul(s, s) == e for s in (s1, s2, s3)))
check("第1章 結合法則（6³ 通り）", all(mul(mul(a, b), c) == mul(a, mul(b, c)) for a in G.values() for b in G.values() for c in G.values()))
rot = {e, r, r2}
check("図1.3右 回転×回転＝回転、回転×裏返し＝裏返し、裏返し×裏返し＝回転", all((mul(a, b) in rot) == ((a in rot) == (b in rot)) for a in G.values() for b in G.values()))
subs = [set(c) for n in range(1, 7) for c in itertools.combinations(G.values(), n) if e in c and all(mul(a, b) in c for a in c for b in c)]
check("第1章 部分群の大きさは 1, 2, 2, 2, 3, 6 で、どれも6を割り切る。4つの部分群はない", sorted(len(s) for s in subs) == [1, 2, 2, 2, 3, 6] and all(6 % len(s) == 0 for s in subs))
check("第1章 回転の3つ組のあとに s1：s1, s2, s3（6 = 3 + 3）", [inv[mul(s1, h)] for h in (e, r, r2)] == ["s1", "s2", "s3"])
co = {frozenset(mul(g, h) for h in (e, s1)) for g in G.values()}
check("第1章 {e, s1} の写しは3つで、重ならずに全体を埋める（6 = 2 + 2 + 2）", len(co) == 3 and set().union(*co) == set(G.values()) and sum(map(len, co)) == 6)
# 粒の入れかえ：番号のつけかえの群と同じ表（s は2つの入れかえ、r は3つを順に送る）
check("第1章 3つの粒：裏返しは2つの入れかえ、回転 r・r² は3つを順に送る", all(sum(g[i] != i for i in range(3)) == 2 for g in (s1, s2, s3)) and all(sum(g[i] != i for i in range(3)) == 3 for g in (r, r2)))

# ── 第2章：3つの原子 ─────────────────────────────────
H = -np.ones((3, 3)) + np.eye(3)      # t = 1：となりの和に −1 をかける


def P(g):
    M = np.zeros((3, 3))
    for i in range(3):
        M[g[i], i] = 1
    return M


for v, E in (((1, 1, 1), -2), ((0, -1, 1), 1), ((2, -1, -1), 1), ((1, 0, -1), 1), ((-1, 1, 0), 1)):
    check(f"第2章 {v} のエネルギーは {E}t", near(H @ np.array(v), E * np.array(v)))
check("第2章 r で (0,−1,1) → (1,0,−1) → (−1,1,0)", near(P(r) @ [0, -1, 1], [1, 0, -1]) and near(P(r) @ [1, 0, -1], [-1, 1, 0]))
check("図2.2 3つを場所ごとに足すと 0、3つ目は−（1つ目＋2つ目）", near(np.sum([[0, -1, 1], [1, 0, -1], [-1, 1, 0]], axis=0), [0, 0, 0]))
check("第2章 (2,−1,−1) = (0,−1,1) + 2 × (1,0,−1)", near(np.array([0, -1, 1]) + 2 * np.array([1, 0, -1]), [2, -1, -1]))
check("第2章 (1,1,1) は6つの動きで変わらない。どの動きも H と順番を入れかえられる", all(near(P(g) @ np.ones(3), np.ones(3)) and near(P(g) @ H, H @ P(g)) for g in G.values()))
trios = [tuple(map(int, t)) for t in re.findall(r"trio\([^()]*, \((-?\d), (-?\d), (-?\d)\)\)", FIGS)]
check("図2.1 丸の中の数 (1,1,1)、(0,−1,1)、(2,−1,−1)", trios == [(1, 1, 1), (0, -1, 1), (2, -1, -1)])
check("図2.2 上の段の数", "((0, -1, 1), (1, 0, -1), (-1, 1, 0))" in FIGS)
ang = np.radians([90, 210, 330])
pos = np.stack([np.cos(ang), np.sin(ang)], axis=1)


def D(g):
    """平面の行列：場所 i の点を場所 g(i) の点へ移す"""
    return np.linalg.lstsq(pos, pos[list(g)], rcond=None)[0].T


arrow = [np.array([math.cos(a), math.sin(a)]) for a in np.radians([0, 120, 240])]
check("図2.2 矢印（0°、120°、240°）と数の組が対応する（係数 ∝ 位置と矢印の内積）", all(near(pos @ a * 2 / math.sqrt(3), v) for a, v in zip(arrow, [(0, -1, 1), (1, 0, -1), (-1, 1, 0)])))
check("図2.2 120° ずつの3本の矢印を足すと 0", near(sum(arrow), [0, 0]))
check("第2章 裏返しても矢印と同じ：s1 で (0,−1,1) は符号が逆、横の矢印も逆", near(P(s1) @ [0, -1, 1], [0, 1, -1]) and near(D(s1) @ [1, 0], [-1, 0]))
check("第2章 D(g1 g2) = D(g1) D(g2)（2行2列、3行3列とも、36 通り）", all(near(D(mul(a, b)), D(a) @ D(b)) and near(P(mul(a, b)), P(a) @ P(b)) for a in G.values() for b in G.values()))
check("第2章 回転に 1、裏返しに −1：(−1)×(−1) = 1 で表をまねる", all((1 if mul(a, b) in rot else -1) == (1 if a in rot else -1) * (1 if b in rot else -1) for a in G.values() for b in G.values()))
check("第2章 実の矢印は 120° 回すと何倍にもならない（D(r) の固有値は実数でない）", all(abs(z.imag) > 0.5 for z in np.linalg.eigvals(D(r))))
w, V = np.linalg.eig(D(r))
check("第2章 複素数を許すと、回すだけなら何倍かで済むが、裏返すと別のもの（もう片方）に移る", all(abs(np.linalg.det(np.stack([D(s1) @ V[:, k], V[:, k]]))) > 0.5 for k in (0, 1)) and abs(np.linalg.det(np.stack([D(s1) @ V[:, 0], V[:, 1]]))) < 1e-9)
Hb = np.array([[0, -.9, -.9], [-.9, 0, -1], [-.9, -1, 0]])
wb = np.linalg.eigvalsh(Hb)
check("第2章 移りやすさを 0.9t に減らすと、上の2つは t と 0.87t にほどける", near(wb[2], 1) and about(wb[1], 0.87, 0.005))
check("第2章 t が負なら上下が逆（2つ組が下）", near(np.linalg.eigvalsh(-H), [-1, -1, 2]))

# ── 第3章：指標 ─────────────────────────────────────
chi3 = [round(np.trace(P(G[k]))) for k in N]
chG = {1: [1] * 6, 2: [1 if G[k] in rot else -1 for k in N], 3: [round(np.trace(D(G[k])).real) for k in N]}
check("図3.1 動かない原子の数 3、0、1（対角の和）", chi3 == [3, 0, 0, 1, 1, 1] and all(chi3[i] == sum(G[k][j] == j for j in range(3)) for i, k in enumerate(N)))
check("第3章 2つ組の指標 2、−1、−1、0、0、0（2 cos 120° = −1）", chG[3] == [2, -1, -1, 0, 0, 0] and about(2 * math.cos(math.radians(120)), -1, 1e-12))
check("第3章 足すと 2+1 = 3、−1+1 = 0、0+1 = 1", [a + b for a, b in zip(chG[1], chG[3])] == chi3)
check("第3章 r と r² は同じ類（s1 r s1 = r²）、s1・s2・s3 も同じ類（r s1 r⁻¹ = s2 など）", mul(mul(s1, r), s1) == r2 and mul(mul(r, s1), r2) == s2 and mul(mul(r, s2), r2) == s3)
dot = lambda a, b: sum(x * y for x, y in zip(a, b))  # noqa: E731
check("第3章 違う部品：Γ1Γ2 = 0、Γ1Γ3 = 0、Γ2Γ3 = 0。同じ部品：どれも 6", all(dot(chG[i], chG[j]) == (6 if i == j else 0) for i in chG for j in chG))


def count(chi):
    return [sp.Rational(dot(chG[j], chi), 6) for j in (1, 2, 3)]


check("第3章 3つの原子：(3+1+1+1)/6 = 1、(3−1−1−1)/6 = 0、3×2/6 = 1", count(chi3) == [1, 0, 1])
bars = [tuple(map(int, t.split(", "))) for t in re.findall(r"c\.\w+, \(((?:-?\d, ){5}-?\d)\), (?:none|\d)\)", FIGS)]
check("図3.2 棒の高さが指標と同じ、右の数が個数と同じ", bars == [tuple(chi3), tuple(chG[1]), tuple(chG[2]), tuple(chG[3])] and re.findall(r"c\.\w+, \((?:-?\d, ){5}-?\d\), (\d)\)", FIGS) == ["1", "0", "1"])
# シューア：平均した行列
rng = np.random.default_rng(0)
X = rng.normal(size=(2, 2))
A = sum(D(g) @ X @ np.linalg.inv(D(g)) for g in G.values()) / 6
B = sum(D(g) @ X[:, :1] * chG[2][N.index(inv[g])] for g in G.values()) / 6
check("第3章 シューアの補題：同じ部品どうしの平均は「ただの数倍」、違う部品のあいだは 0", near(A, A[0, 0] * np.eye(2)) and near(B, 0 * B))
reps = {1: {k: np.eye(1) for k in N}, 2: {k: np.array([[float(chG[2][i])]]) for i, k in enumerate(N)}, 3: {k: D(G[k]) for k in N}}


def hom(i, j):
    """A D_j(g) = D_i(g) A をすべての g で満たす行列 A（複素数）の、独立なものの数"""
    a, b = len(reps[i]["e"]), len(reps[j]["e"])
    M = np.vstack([np.kron(np.eye(a), reps[j][k].T) - np.kron(reps[i][k], np.eye(b)) for k in N])
    return a * b - np.linalg.matrix_rank(M, tol=1e-9)


check("第3章 シューアの補題の2つの事実：順番を入れかえられる行列は、同じ組なら1種類（ただの数倍）、違う組のあいだは 0", all(hom(i, j) == (1 if i == j else 0) for i in reps for j in reps))
check("第3章 平均した行列は、どの動きとも順番を入れかえられる", all(near(D(g) @ A, A @ D(g)) for g in G.values()))
q2 = np.stack([np.array([0, -1, 1]) / math.sqrt(2), np.array([2, -1, -1]) / math.sqrt(6)], axis=1)
check("第3章 2つ組の中で、ハミルトニアンはただの t 倍", near(q2.T @ H @ q2, np.eye(2)))
# 分子の振動
V6 = [np.kron(P(g), D(g)) for g in G.values()]
chi6 = [round(np.trace(M).real) for M in V6]
check("第3章 分子の面の中の動き：指標 6, 0, 0, 0, 0, 0 で、1・1・2 個（6 = 1+1+2+2）", chi6 == [6, 0, 0, 0, 0, 0] and count(chi6) == [1, 1, 2])


def proj(j, d):
    return sum(chG[j][i] * V6[i] for i in range(6)) * d / 6


u = lambda f: np.array([[math.cos(f(a)), math.sin(f(a))] for a in ang]).ravel()  # noqa: E731
hp = math.pi / 2
shift, spin_, breathe = np.array([1, 0] * 3, float), u(lambda a: a + hp), u(lambda a: a)
d1, d2 = u(lambda a: -a), u(lambda a: hp - a)
check("図3.3 平行移動は Γ3、全体の回転は Γ2、広がる振動は Γ1、2つ組の振動は Γ3", near(proj(3, 2) @ shift, shift) and near(proj(2, 1) @ spin_, spin_) and near(proj(1, 1) @ breathe, breathe) and near(proj(3, 2) @ d1, d1) and near(proj(3, 2) @ d2, d2))
shift2 = np.array([0, 1] * 3, float)
allv = [shift, shift2, spin_, breathe, d1, d2]
check("図3.3 6つの動きはたがいに直交する", all(abs(a @ b) < 1e-9 for a, b in itertools.combinations(allv, 2)))
K = np.zeros((6, 6))
for i, j in ((0, 1), (1, 2), (0, 2)):
    n = (pos[i] - pos[j]) / np.linalg.norm(pos[i] - pos[j])
    b = np.zeros(6)
    b[2 * i:2 * i + 2], b[2 * j:2 * j + 2] = n, -n
    K += np.outer(b, b)
wk = np.linalg.eigvalsh(K)
check("第3章 ばねでつなぐと、0 が3つ、振動は2種類（2つ組はそろう）", near(wk[:3], 0) and near(wk[3], wk[4]) and wk[5] - wk[4] > 0.1)
check("図3.3 描いた2つ組は、ばねの行列の固有ベクトルで、同じ固有値", near(K @ d1, wk[3] * d1) and near(K @ d2, wk[3] * d2) and near(K @ breathe, wk[5] * breathe))

# ── 第4章：小さな回転 ─────────────────────────────────
G2 = np.array([[0, -1], [1, 0]], float)


def spiral(n):
    p = np.array([1.0, 0.0])
    for _ in range(n):
        p = p + math.pi / 2 / n * (G2 @ p)
    return p


for n, L in ((3, 1.44), (10, 1.13), (100, 1.01)):
    check(f"図4.1 90° を {n} 回に分けると長さ {L} 倍", about(np.linalg.norm(spiral(n)), L, 0.005))
check("図4.1 限りなく細かくすると 90° の回転（(0, 1) に近づく）", near(spiral(200000), [0, 1], 1e-4))
ser = lambda a: sum(np.linalg.matrix_power(a * G2, n) / math.factorial(n) for n in range(40))  # noqa: E731
check("第4章 e^{θG}（級数）は角 θ の回転行列", all(near(ser(a), [[math.cos(a), -math.sin(a)], [math.sin(a), math.cos(a)]]) for a in (0.3, math.pi / 2, 4.0)))
Jx = np.array([[0, 0, 0], [0, 0, -1], [0, 1, 0]], float)
Jy = np.array([[0, 0, 1], [0, 0, 0], [-1, 0, 0]], float)
Jz = np.array([[0, -1, 0], [1, 0, 0], [0, 0, 0]], float)
com = lambda a, b: a @ b - b @ a  # noqa: E731
check("第4章 [Jx, Jy] = Jz、[Jy, Jz] = Jx、[Jz, Jx] = Jy", near(com(Jx, Jy), Jz) and near(com(Jy, Jz), Jx) and near(com(Jz, Jx), Jy))


def Rot(J, a):
    return np.eye(3) + math.sin(a) * J + (1 - math.cos(a)) * J @ J


ep = math.radians(10)
Atip = 100 * Rot(Jx, ep) @ Rot(Jy, ep) @ [1, 0, 0]
Btip = 100 * Rot(Jy, ep) @ Rot(Jx, ep) @ [1, 0, 0]
check(f"図4.2 y 軸が先：先は (y, z) = ({Atip[1]:.1f}, {Atip[2]:.1f}) cm。17 cm 下がり、右へ 3 cm", about(Atip[1], 3.0, 0.05) and about(Atip[2], -17.1, 0.05))
check(f"図4.2 x 軸が先：1回目は動かず、(y, z) = ({Btip[1]:.1f}, {Btip[2]:.1f}) cm", near(Rot(Jx, ep) @ [1, 0, 0], [1, 0, 0]) and near(Btip[1], 0) and about(Btip[2], -17.4, 0.05))
check("図4.2 図の式 (100 sin²10°, −100 sin10° cos10°)、(0, −100 sin10°) と同じ", near(Atip[1:], [100 * math.sin(ep) ** 2, -100 * math.sin(ep) * math.cos(ep)]) and near(Btip[1:], [0, -100 * math.sin(ep)]))
check("第4章 10° は約 0.17 ラジアン。1 m 先の 3 cm は約 1.7°", about(ep, 0.17, 0.005) and about(math.degrees(3 / 100), 1.7, 0.05))
W = Rot(Jx, ep) @ Rot(Jy, ep) @ Rot(Jx, -ep) @ Rot(Jy, -ep)
left = math.degrees(math.acos((np.trace(W) - 1) / 2))
check(f"第4章 行って戻ると残る角 {left:.2f}°（第41巻の約 1.7°）、軸はほぼ z", about(left, 1.74, 0.01) and (W[1, 0] - W[0, 1]) / 2 / math.sin(math.radians(left)) > 0.99)
sm = 1e-3
check("第4章 ほかの向きの棒でも、食いちがいは ε² の z 軸のまわりの回転（ε → 0）", near((Rot(Jx, sm) @ Rot(Jy, sm) - Rot(Jy, sm) @ Rot(Jx, sm)) / sm**2, Jz, 2e-3))
sx, sy, sz = np.array([[0, 1], [1, 0]], complex), np.array([[0, -1j], [1j, 0]]), np.diag([1, -1]).astype(complex)
# l = 1 の L（ħ = 1）で、−iL が J と同じ規則、すなわち [Lx, Ly] = iLz
for name, (Lx, Ly, Lz) in {"スピン1/2": (sx / 2, sy / 2, sz / 2), "空間の回転 L = iJ": (1j * Jx, 1j * Jy, 1j * Jz)}.items():
    check(f"第4章 {name}：[Lx, Ly] = iLz は、−iL が [Jx, Jy] = Jz を満たすことと同じ", near(com(Lx, Ly), 1j * Lz) and near(com(-1j * Lx, -1j * Ly), -1j * Lz))


def U(n, a):
    s = n[0] * sx + n[1] * sy + n[2] * sz
    return math.cos(a / 2) * np.eye(2) - 1j * math.sin(a / 2) * s


yy = (0, 1, 0)
check("第4章 上向きを θ 傾けると係数は cos(θ/2)、sin(θ/2)", all(near(U(yy, a) @ [1, 0], [math.cos(a / 2), math.sin(a / 2)]) for a in np.linspace(0, 13, 14)))
check("第4章 360° で −1、720° で +1（cos 180° = −1、下は 0）", near(U(yy, 2 * math.pi) @ [1, 0], [-1, 0]) and near(U(yy, 4 * math.pi), np.eye(2)))
nn = np.array([1, 2, 2]) / 3
rv = np.array([0.3, -0.7, 0.5])
sig = lambda v: v[0] * sx + v[1] * sy + v[2] * sz  # noqa: E731
Rn = Rot(nn[0] * Jx + nn[1] * Jy + nn[2] * Jz, 1.1)
check("第4章 U (r·σ) U† = (R r)·σ。−U でも同じ R", all(near(M @ sig(rv) @ M.conj().T, sig(Rn @ rv)) for M in (U(nn, 1.1), -U(nn, 1.1))))
check("第4章 重ねた波の強さ |1 + cos(α/2) …|² は 720° ごとに元に戻り、360° では戻らない", near(abs(1 + np.exp(-1j * 2 * math.pi)) ** 2, abs(1 + 1) ** 2) and abs(1 + np.exp(-1j * math.pi)) < 1e-12)

# ── 第5章：回転群の指標 ─────────────────────────────────
chi = lambda j2, a: sum(np.exp(-1j * (-j2 / 2 + k) * a) for k in range(j2 + 1))  # noqa: E731
a120, a180 = 2 * math.pi / 3, math.pi
check("第5章 l = 2：1 + 2cosα + 2cos2α で、5、−1、1", all(near(chi(4, a), 1 + 2 * math.cos(a) + 2 * math.cos(2 * a)) and near(chi(4, a), v) for a, v in ((0, 5), (a120, -1), (a180, 1))))
c5 = [5, -1, -1, 1, 1, 1]
check("第5章 (5−2+3)/6 = 1、(5−2−3)/6 = 0、(10+2)/6 = 2。5 = 1 + 2 + 2", count(c5) == [1, 0, 2] and (5 - 2 + 3, 5 - 2 - 3, 10 + 2) == (6, 0, 12))


def spinJ(j):
    m = [j - k for k in range(int(2 * j + 1))]
    Pp = np.zeros((len(m), len(m)), complex)
    for k in range(1, len(m)):
        Pp[k - 1, k] = math.sqrt((j - m[k]) * (j + m[k] + 1))
    return (Pp + Pp.conj().T) / 2, (Pp - Pp.conj().T) / 2j, np.diag(m).astype(complex)


def expmH(Hm, a):
    w_, v_ = np.linalg.eigh(Hm)
    return v_ @ np.diag(np.exp(-1j * a * w_)) @ v_.conj().T


L2 = spinJ(2)
check("第5章 軸が違っても、角が同じなら指標は同じ（z 軸、x 軸、斜めの軸）", all(near(np.trace(expmH(n[0] * L2[0] + n[1] * L2[1] + n[2] * L2[2], a120)), -1) for n in ((0, 0, 1), (1, 0, 0), nn)))
tris = [L2[2], *(math.cos(a) * L2[0] + math.sin(a) * L2[1] for a in ang)]
g6 = [np.eye(5), expmH(L2[2], a120), expmH(L2[2], 2 * a120), *(expmH(tris[k], a180) for k in (1, 2, 3))]
check("第5章 5行5列の行列から直接：指標は 5, −1, −1, 1, 1, 1", near([np.trace(M) for M in g6], c5))
rng = np.random.default_rng(1)
Y = rng.normal(size=(5, 5)) + 1j * rng.normal(size=(5, 5))
Y = Y + Y.conj().T
Hav = sum(M @ Y @ M.conj().T for M in g6) / 6
wv = np.linalg.eigvalsh(Hav)
gaps = [i for i in range(4) if wv[i + 1] - wv[i] > 1e-6]
sizes = sorted(np.diff([-1, *gaps, 4]))
check("図5.1 正三角形の対称性をもつでたらめなハミルトニアンの準位は 1・2・2 重の3つ", sizes == [1, 2, 2])
cg = lambda q: sp.physics.quantum.cg.CG(sp.S(1) / 2, sp.S(1) / 2, 1, q, sp.S(3) / 2, sp.S(1) / 2 + q).doit() ** 2  # noqa: E731
import sympy.physics.quantum.cg  # noqa: E402
vals = [sp.nsimplify(cg(q)) for q in (1, 0, -1)]
check("第5章 換算表の割合（係数の2乗）は 1、2/3、1/3。比は 3 : 2 : 1", vals == [1, sp.Rational(2, 3), sp.Rational(1, 3)])
cg3 = lambda q, m: sp.nsimplify(sp.physics.quantum.cg.CG(1, q, sp.S(1) / 2, m, sp.S(3) / 2, q + m).doit() ** 2)  # noqa: E731
up, dn = sp.S(1) / 2, -sp.S(1) / 2
check("第5章 第42巻の表（1 と 1/2 の順）：m' = 1/2 は「0と上」2/3・「1と下」1/3、上下を逆にした m' = −1/2 は「0と下」2/3・「−1と上」1/3", [cg3(0, up), cg3(1, dn), cg3(0, dn), cg3(-1, up)] == [sp.Rational(2, 3), sp.Rational(1, 3)] * 2)
check("図5.2 太さと数字 3、2、1 が、行き先 3/2、1/2、−1/2 に対応", re.search(r"\(\(3, 3, [\d.]+, [-\d.]+\), \(2, 2, [\d.]+, [-\d.]+\), \(1, 1, [\d.]+, [-\d.]+\)\)", FIGS))
adds = lambda a, b: [abs(a - b) + k for k in range(int(a + b - abs(a - b)) + 1)]  # noqa: E731
check("第5章 1/2 に 2 を足すと 3/2 か 5/2（1/2 は入らない）、1 に 2 を足すと 1 が入る", adds(0.5, 2) == [1.5, 2.5] and 1 in adds(1, 2))
check("第5章 光（k = 1）：j' は j−1、j、j+1。0 と 1 では 1 だけ", adds(2, 1) == [1, 2, 3] and adds(0, 1) == [1])
Sx, Sy, Sz = spinJ(0.5)
Q0 = 3 * Sz @ Sz - (Sx @ Sx + Sy @ Sy + Sz @ Sz)
check("第5章 スピン 1/2 では細長さ（3Jz² − J²）が 0、スピン 1 では 0 でない", near(Q0, 0 * Q0) and abs(np.trace((lambda s: 3 * s[2] @ s[2] - sum(x @ x for x in s))(spinJ(1)) @ np.diag([1, 0, 0]))) > 0.5)

# ── 第6章：SU(3) ─────────────────────────────────────
F = sp.Rational
Q = {"u": (F(1, 2), F(1, 3)), "d": (F(-1, 2), F(1, 3)), "s": (F(0), F(-2, 3))}
charge = lambda w: w[0] + w[1] / 2  # noqa: E731
check("第6章 電荷 I3 + Y/2：u は 2/3、d と s は −1/3", [charge(Q[k]) for k in "uds"] == [F(2, 3), F(-1, 3), F(-1, 3)])
check("第6章 生成子の数 N² − 1：SU(2) は 3、SU(3) は 8", (2**2 - 1, 3**2 - 1) == (3, 8))
seats = {}
for a in "uds":
    for b in "uds":
        seats.setdefault((Q[a][0] - Q[b][0], Q[a][1] - Q[b][1]), []).append(a + b)
check("図6.1 9つの席は、角の6つと、まん中の3つ", sorted(len(v) for v in seats.values()) == [1] * 6 + [3] and seats[(0, 0)] == ["uu", "dd", "ss"])
check("図6.1 図の席の数 (1/2, 1/3)、(−1/2, 1/3)、(0, −2/3)", "((0.5, 1 / 3), (-0.5, 1 / 3), (0, -2 / 3))" in FIGS)
rd = [math.hypot(float(k[0]), float(k[1]) * math.sqrt(3) / 2) for k in seats if k != (0, 0)]
check("図6.1 6つの角は、正六角形（中心からの距離がそろう）", max(rd) - min(rd) < 1e-12)
M3 = rng.normal(size=(3, 3)) + 1j * rng.normal(size=(3, 3))
U3, _ = np.linalg.qr(M3)
U3 = U3 / np.linalg.det(U3) ** (1 / 3)
one = np.eye(3).ravel()
check("第6章 uū + dd̄ + ss̄ は、どう混ぜても変わらない", near(np.kron(U3, U3.conj()) @ one, one) and near(np.linalg.det(U3), 1))
check("第6章 9 = 8 + 1、27 = 10 + 8 + 8 + 1、9 = 6 + 3、3×3×3 = 27、4 = 3 + 1", 9 == 8 + 1 and 27 == 10 + 8 + 8 + 1 == 3**3 and 9 == 6 + 3 and 4 == 3 + 1)
tr = lambda M, k: np.trace(np.linalg.matrix_power(M, k))  # noqa: E731
t1, t2, t3 = tr(U3, 1), tr(U3, 2), tr(U3, 3)
c10, c8, c1 = (t1**3 + 3 * t1 * t2 + 2 * t3) / 6, abs(t1) ** 2 - 1, 1
check("第6章 指標で確かめる：χ3³ = χ10 + 2χ8 + 1、χ3χ3̄ = χ8 + 1", near(t1**3, c10 + 2 * c8 + c1, 1e-8) and near(t1 * t1.conjugate(), c8 + 1, 1e-8))
ten = list(itertools.combinations_with_replacement("uds", 3))
by = [sum(1 for x in ten if x.count("s") == n) for n in range(4)]
check("第6章 重複を許して3つ選ぶ選び方は 10。s の数ごとに 4、3、2、1", len(ten) == 10 and by == [4, 3, 2, 1])
fig_seats = re.findall(r"\((-?[\d.]+), (-?\d), \"([uds]{3})\"\)", FIGS)
check("図6.2 10の席の場所（I3、Y）が中身のクォークの足し算と同じ", len(fig_seats) == 10 and all(sp.nsimplify(i) == sum(Q[q][0] for q in t) and int(y) == sum(Q[q][1] for q in t) for i, y, t in fig_seats))
check("第6章 1 − Y は s の数", all(1 - sum(Q[q][1] for q in x) == x.count("s") for x in ten))
check("第6章 sss の電荷は −1", 3 * charge(Q["s"]) == -1)
m = (1232, 1385, 1533)
avg = (m[2] - m[0]) / 2
check(f"図6.2 差 153、148。平均 {avg} は約 150。1533 + 150 は約 1680", (m[1] - m[0], m[2] - m[1]) == (153, 148) and about(avg, 150, 1) and about(m[2] + avg, 1680, 5) and about(1533 + 150, 1680, 5))
check("はじめに・第6章 予想 1680 と 1672 の違いは 1% より小さい", abs(1680 - 1672) / 1672 < 0.01)
anti = np.zeros(27)
for p in itertools.permutations(range(3)):
    anti[9 * p[0] + 3 * p[1] + p[2]] = np.linalg.det(np.eye(3)[list(p)])
check("第6章 色の「1」：入れかえると符号が逆で、どう混ぜても変わらない", near(np.kron(np.kron(U3, U3), U3) @ anti, anti, 1e-8) and near(anti.reshape(3, 3, 3).transpose(1, 0, 2).ravel(), -anti) and near(anti.reshape(3, 3, 3).transpose(0, 2, 1).ravel(), -anti))

print("すべて OK" if ok_all else "NG があります")
sys.exit(0 if ok_all else 1)
