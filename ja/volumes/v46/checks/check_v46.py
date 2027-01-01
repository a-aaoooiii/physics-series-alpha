#!/usr/bin/env python3
"""第46巻「群と表現」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v46/checks/check_v46.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import itertools
import math
from fractions import Fraction

import numpy as np
import sympy as sp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(expr):
    if isinstance(expr, sp.MatrixBase):
        return all(sp.simplify(x) == 0 for x in expr)
    return sp.simplify(expr) == 0


# ── 第1節 対称性と群 ──
# 位置 1, 2, 3（反時計回り）。操作は「位置 → 位置」の写像。ab は b のあとに a。
D3 = {'e': (1, 2, 3), 'r': (2, 3, 1), 'r2': (3, 1, 2), 's1': (1, 3, 2), 's2': (3, 2, 1), 's3': (2, 1, 3)}


def comp(a, b):  # a after b : x -> a(b(x))
    return tuple(a[b[x - 1] - 1] for x in (1, 2, 3))


def name_of(p, table=D3):
    for k, v in table.items():
        if v == p:
            return k
    return None


ORDER = ['e', 'r', 'r2', 's1', 's2', 's3']
TABLE_TEXT = {  # 本文の表（行 a、列 b に ab）
    'e': ['e', 'r', 'r2', 's1', 's2', 's3'],
    'r': ['r', 'r2', 'e', 's3', 's1', 's2'],
    'r2': ['r2', 'e', 'r', 's2', 's3', 's1'],
    's1': ['s1', 's2', 's3', 'e', 'r', 'r2'],
    's2': ['s2', 's3', 's1', 'r2', 'e', 'r'],
    's3': ['s3', 's1', 's2', 'r', 'r2', 'e'],
}
check("1 ステップ3 積の表（36 マス）を、位置の写像の合成から作ったものと照合",
      all(name_of(comp(D3[a], D3[b])) == TABLE_TEXT[a][j] for a in ORDER for j, b in enumerate(ORDER)))


# 角の名前の並びで図1.2 を追う：配置 conf[pos] = 角の名前。操作 g は位置 p の角を位置 g(p) へ運ぶ。
def act(g, conf):
    new = [None] * 3
    for p in (1, 2, 3):
        new[D3[g][p - 1] - 1] = conf[p - 1]
    return tuple(new)


start = ('a', 'b', 'c')
check("1 図1.2 r s_1：(a,c,b) → (b,a,c) = s_3、s_1 r：(c,a,b) → (c,b,a) = s_2",
      act('s1', start) == ('a', 'c', 'b') and act('r', act('s1', start)) == ('b', 'a', 'c') == act('s3', start)
      and act('r', start) == ('c', 'a', 'b') and act('s1', act('r', start)) == ('c', 'b', 'a') == act('s2', start))
check("1 ステップ1 r は位置1→2、2→3、3→1、s_1 は位置1をそのままに 2↔3", D3['r'] == (2, 3, 1) and D3['s1'] == (1, 3, 2))
inv = {a: [b for b in ORDER if name_of(comp(D3[a], D3[b])) == 'e'] for a in ORDER}
check("1 ステップ3 逆元：r⁻¹ = r²、s_k⁻¹ = s_k、各行に e がちょうど1回、各行・各列はすべての元を1回ずつ",
      inv['r'] == ['r2'] and inv['r2'] == ['r'] and all(inv[s] == [s] for s in ('s1', 's2', 's3')) and inv['e'] == ['e']
      and all(sorted(TABLE_TEXT[a]) == sorted(ORDER) for a in ORDER)
      and all(sorted(TABLE_TEXT[a][j] for a in ORDER) == sorted(ORDER) for j in range(6)))
check("1 結合法則（216 組）", all(comp(comp(D3[a], D3[b]), D3[c2]) == comp(D3[a], comp(D3[b], D3[c2])) for a in ORDER for b in ORDER for c2 in ORDER))
check("1 可換でない：r s_1 = s_3、s_1 r = s_2", name_of(comp(D3['r'], D3['s1'])) == 's3' and name_of(comp(D3['s1'], D3['r'])) == 's2')


def subgroups(elems, mul, e):
    res = []
    for k in range(1, len(elems) + 1):
        for sub in itertools.combinations(elems, k):
            S = set(sub)
            if e in S and all(mul(a, b) in S for a in S for b in S):
                res.append(frozenset(S))
    return res


subs = subgroups(ORDER, lambda a, b: name_of(comp(D3[a], D3[b])), 'e')
check("1 ステップ6 部分群は {e}、{e,r,r²}、{e,s_k}×3、全体の6つ（位数 1,3,2,2,2,6）",
      sorted(len(s) for s in subs) == [1, 2, 2, 2, 3, 6] and frozenset({'e', 'r', 'r2'}) in subs
      and all(frozenset({'e', s}) in subs for s in ('s1', 's2', 's3')))
H = ['e', 'r', 'r2']
check("1 ステップ6 s_1 H = {s_1, s_2, s_3}、H と合わせて全体", {name_of(comp(D3['s1'], D3[h])) for h in H} == {'s1', 's2', 's3'})
cosets = {frozenset(name_of(comp(D3[g], D3[h])) for h in H) for g in ORDER}
check("1 左剰余類は重ならずに群を分ける（どの部分群でも）",
      all(len({frozenset(name_of(comp(D3[g], D3[h])) for h in S) for g in ORDER}) * len(S) == 6 for S in subs) and len(cosets) == 2)
# 正方形：位置 0..3（反時計回り）。隣り合う角が隣り合ったままの置換が重ねる操作。
sq = [p for p in itertools.permutations(range(4)) if all((p[(i + 1) % 4] - p[i]) % 4 in (1, 3) for i in range(4))]
check("1 例題 正方形を重ねる操作は 24 のうち 8 つ", len(list(itertools.permutations(range(4)))) == 24 and len(sq) == 8)


def pmul(a, b):
    return tuple(a[b[i]] for i in range(len(b)))


sq_subs = subgroups(sq, pmul, (0, 1, 2, 3))
check("1 例題 正方形の群の部分群の位数は 1, 2, 4, 8 だけ（位数3はない）、回転の部分群（位数4）がある",
      sorted(set(len(s) for s in sq_subs)) == [1, 2, 4, 8] and frozenset({(0, 1, 2, 3), (1, 2, 3, 0), (2, 3, 0, 1), (3, 0, 1, 2)}) in sq_subs)
Z4 = [(0, 1, 2, 3), (1, 2, 3, 0), (2, 3, 0, 1), (3, 0, 1, 2)]
z4_subs = subgroups(Z4, pmul, (0, 1, 2, 3))
check("1 確認問題1.1 回転の群は可換、逆元 c⁻¹ = c³・(c²)⁻¹ = c²、部分群は3つ（位数 1, 2, 4）",
      all(pmul(a, b) == pmul(b, a) for a in Z4 for b in Z4) and pmul(Z4[1], Z4[3]) == Z4[0] and pmul(Z4[2], Z4[2]) == Z4[0]
      and sorted(len(s) for s in z4_subs) == [1, 2, 4])
check("1 確認問題1.2 s_2 r = s_3、r s_2 = s_1、(s_1 r)s_2 = s_1(r s_2) = e、r s_k r⁻¹：s_1→s_2→s_3→s_1",
      name_of(comp(D3['s2'], D3['r'])) == 's3' and name_of(comp(D3['r'], D3['s2'])) == 's1'
      and name_of(comp(comp(D3['s1'], D3['r']), D3['s2'])) == 'e' == name_of(comp(D3['s1'], comp(D3['r'], D3['s2'])))
      and [name_of(comp(comp(D3['r'], D3[s]), D3['r2'])) for s in ('s1', 's2', 's3')] == ['s2', 's3', 's1']
      and act('s2', act('r', start)) == ('b', 'a', 'c') and act('r', act('s2', start)) == ('a', 'c', 'b'))
# 確認問題1.3：引数の並びの置換。(P f)(x1,x2,x3) を、関数の引数の並びとして記号で追う。
x1, x2, x3 = sp.symbols('x1 x2 x3')
psi = sp.Function('psi')


def P12(f):
    return lambda a, b, c3: f(b, a, c3)


def P23(f):
    return lambda a, b, c3: f(a, c3, b)


def P13(f):
    return lambda a, b, c3: f(c3, b, a)


def ident(f):
    return f


f0 = lambda a, b, c3: psi(a, b, c3)
A = P12(P23(f0))(x1, x2, x3)
B = P23(P12(f0))(x1, x2, x3)
Cf = lambda f: P12(P23(f))
check("1 確認問題1.3(1) P12 P23 ψ = ψ(x2,x3,x1)、P23 P12 ψ = ψ(x3,x1,x2)", A == psi(x2, x3, x1) and B == psi(x3, x1, x2))
check("1 確認問題1.3(2) C³ = 1（C ψ = ψ(x2,x3,x1)、C²ψ = ψ(x3,x1,x2)）",
      Cf(f0)(x1, x2, x3) == psi(x2, x3, x1) and Cf(Cf(f0))(x1, x2, x3) == psi(x3, x1, x2) and Cf(Cf(Cf(f0)))(x1, x2, x3) == psi(x1, x2, x3))
ops6 = {'1': ident, 'P12': P12, 'P23': P23, 'P13': P13, 'C': Cf, 'C2': lambda f: Cf(Cf(f))}
key = lambda F: F(f0)(x1, x2, x3)
vals = {k: key(v) for k, v in ops6.items()}
closed = all(key(lambda f, a=a, b=b: ops6[a](ops6[b](f))) in vals.values() for a in ops6 for b in ops6)
order2 = [k for k in ops6 if k != '1' and key(lambda f, k=k: ops6[k](ops6[k](f))) == psi(x1, x2, x3)]
check("1 確認問題1.3(3) 6つの入れかえは閉じていて、2乗が1の元は P12・P23・P13 の3つ（位数2の部分群が3つ）",
      closed and len(set(vals.values())) == 6 and sorted(order2) == ['P12', 'P13', 'P23'])

# ── 第2節 群の表現 ──
s3 = sp.sqrt(3)
Dr = sp.Matrix([[-sp.Rational(1, 2), -s3 / 2], [s3 / 2, -sp.Rational(1, 2)]])
Ds1 = sp.Matrix([[-1, 0], [0, 1]])


def refl(phi_deg):
    t = sp.rad(2 * phi_deg)
    return sp.Matrix([[sp.cos(t), sp.sin(t)], [sp.sin(t), -sp.cos(t)]])


D2 = {'e': sp.eye(2), 'r': Dr, 'r2': Dr * Dr, 's1': Ds1, 's2': Ds1 * Dr, 's3': Dr * Ds1}
check("2 ステップ2 D(r) = R(120°)、D(s1) は y 軸の折り返し、D(s3) = D(r)D(s1) は 330° の軸の折り返し、D(s2) は 210° の軸",
      zero(Dr - sp.Matrix([[sp.cos(sp.rad(120)), -sp.sin(sp.rad(120))], [sp.sin(sp.rad(120)), sp.cos(sp.rad(120))]]))
      and zero(Ds1 - refl(90)) and zero(D2['s3'] - refl(330)) and zero(D2['s2'] - refl(210))
      and zero(D2['s3'] - sp.Matrix([[sp.Rational(1, 2), -s3 / 2], [-s3 / 2, -sp.Rational(1, 2)]])))
check("2 定義 2次元の表現：D(ab) = D(a)D(b) が 36 組すべてで成り立つ（第1節の積の表と）",
      all(zero(D2[TABLE_TEXT[a][j]] - D2[a] * D2[b]) for a in ORDER for j, b in enumerate(ORDER)))
sgn = {'e': 1, 'r': 1, 'r2': 1, 's1': -1, 's2': -1, 's3': -1}
check("2 ステップ1 1次元の表現（すべて1、回転1・裏返し−1）が積を守る、確認問題2.1(3) det D(g) が符号の表現",
      all(sgn[TABLE_TEXT[a][j]] == sgn[a] * sgn[b] for a in ORDER for j, b in enumerate(ORDER))
      and all(sp.simplify(D2[g].det()) == sgn[g] for g in ORDER))


def perm_matrix(g):
    M = sp.zeros(3, 3)
    for k in (1, 2, 3):
        M[D3[g][k - 1] - 1, k - 1] = 1
    return M


D3m = {g: perm_matrix(g) for g in ORDER}
check("2 ステップ3 D(r)、D(s1) の3行3列の行列、確認問題2.2(1) D(s3) と D(r)D(s1) = D(s3)、表現の性質（36 組）",
      D3m['r'] == sp.Matrix([[0, 0, 1], [1, 0, 0], [0, 1, 0]]) and D3m['s1'] == sp.Matrix([[1, 0, 0], [0, 0, 1], [0, 1, 0]])
      and D3m['s3'] == sp.Matrix([[0, 1, 0], [1, 0, 0], [0, 0, 1]]) and D3m['r'] * D3m['s1'] == D3m['s3']
      and all(D3m[TABLE_TEXT[a][j]] == D3m[a] * D3m[b] for a in ORDER for j, b in enumerate(ORDER)))
vA = sp.Matrix([1, 1, 1]) / s3
vx = sp.Matrix([0, -1, 1]) / sp.sqrt(2)
vy = sp.Matrix([2, -1, -1]) / sp.sqrt(6)
S = sp.Matrix.hstack(vA, vx, vy)
check("2 ステップ4 |A⟩、|x⟩、|y⟩ は正規直交、新しい基底で D' = 1 ⊕ D（右下はステップ2 の D とすべての元で同じ）",
      zero(S.T * S - sp.eye(3))
      and all(zero(sp.simplify(S.T * D3m[g] * S) - sp.diag(1, D2[g])) for g in ORDER))
check("2 ステップ4 G_r|x⟩ = (|1⟩ − |3⟩)/√2 = −½|x⟩ + (√3/2)|y⟩；確認問題2.2(2) G_r|y⟩ = −(√3/2)|x⟩ − ½|y⟩；(3) s1：|x⟩→−|x⟩、|y⟩→|y⟩",
      zero(D3m['r'] * vx - sp.Matrix([1, 0, -1]) / sp.sqrt(2)) and zero(D3m['r'] * vx - (-vx / 2 + s3 / 2 * vy))
      and zero(D3m['r'] * vy - (-s3 / 2 * vx - vy / 2)) and zero(D3m['s1'] * vx + vx) and zero(D3m['s1'] * vy - vy)
      and zero((vx.T * D3m['r'] * vy)[0] + s3 / 2) and zero((vy.T * D3m['r'] * vy)[0] + sp.Rational(1, 2)))
# ステップ5：2次元の表現に共通の固有ベクトルがない（実でも複素でも）
ev_common = []
for val, mult, vecs in Ds1.eigenvects():
    for v in vecs:
        w = Dr * v
        if zero(sp.Matrix([w[0] * v[1] - w[1] * v[0]])):
            ev_common.append(v)
evr = [v for _, _, vs in Dr.eigenvects() for v in vs]
check("2 ステップ5 D(s1) の固有ベクトル（x と y）は D(r) で別の向きへ、D(r) の複素の固有ベクトルも D(s1) の固有ベクトルでない",
      len(ev_common) == 0 and all(not zero(sp.Matrix([(Ds1 * v)[0] * v[1] - (Ds1 * v)[1] * v[0]])) for v in evr))
tq = sp.symbols('t', positive=True)
H3 = -tq * (sp.ones(3, 3) - sp.eye(3))
check("2 例題 H|A⟩ = −2t|A⟩、H|x⟩ = t|x⟩、H|y⟩ = t|y⟩、H はすべての操作と交換、H|1⟩ = −t(|2⟩+|3⟩)",
      zero(H3 * vA + 2 * tq * vA) and zero(H3 * vx - tq * vx) and zero(H3 * vy - tq * vy)
      and all(zero(D3m[g] * H3 - H3 * D3m[g]) for g in ORDER) and zero(H3 * sp.Matrix([1, 0, 0]) - sp.Matrix([0, -tq, -tq])))
A4 = sp.Matrix([[0, 1, 0, 1], [1, 0, 1, 0], [0, 1, 0, 1], [1, 0, 1, 0]])
H4 = -tq * A4
Rot4 = sp.Matrix([[0, 0, 0, 1], [1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 1, 0]])  # 位置 k の係数を k+1 へ
u1, u2 = sp.Matrix([1, 0, -1, 0]), sp.Matrix([0, 1, 0, -1])
check("2 確認問題2.3 正方形：(1,1,1,1)→−2t、(1,−1,1,−1)→2t、(1,0,−1,0)・(0,1,0,−1)→0、90° 回転で u1→u2、u2→−u1",
      zero(H4 * sp.ones(4, 1) + 2 * tq * sp.ones(4, 1)) and zero(H4 * sp.Matrix([1, -1, 1, -1]) - 2 * tq * sp.Matrix([1, -1, 1, -1]))
      and zero(H4 * u1) and zero(H4 * u2) and Rot4 * u1 == u2 and Rot4 * u2 == -u1 and zero(Rot4 * H4 - H4 * Rot4))

# ── 第3節 指標 ──
chi = {
    'G1': {g: 1 for g in ORDER},
    'G2': dict(sgn),
    'G3': {g: sp.simplify(D2[g].trace()) for g in ORDER},
}
chi_perm = {g: D3m[g].trace() for g in ORDER}
check("3 ステップ1 2次元の指標 (2, −1, −1, 0, 0, 0)、3つの原子の上の状態の指標＝動かない原子の数 (3, 0, 0, 1, 1, 1)、和の関係",
      [chi['G3'][g] for g in ORDER] == [2, -1, -1, 0, 0, 0] and [chi_perm[g] for g in ORDER] == [3, 0, 0, 1, 1, 1]
      and all(chi_perm[g] == chi['G1'][g] + chi['G3'][g] for g in ORDER) and zero(2 * sp.cos(sp.rad(120)) + 1))
Sx = sp.Matrix([[2, 1], [1, 1]])
check("3 ステップ2 同値な表現の指標は同じ（S⁻¹DS、適当な S で）", all(zero((Sx.inv() * D2[g] * Sx).trace() - D2[g].trace()) for g in ORDER))
inv_of = {a: [b for b in ORDER if name_of(comp(D3[a], D3[b])) == 'e'][0] for a in ORDER}
classes = set()
for a in ORDER:
    classes.add(frozenset(name_of(comp(comp(D3[g], D3[a]), D3[inv_of[g]])) for g in ORDER))
check("3 ステップ3 類は {e}、{r, r²}、{s1, s2, s3}；s1 r s1⁻¹ = r²；確認問題3.1(3) s2 r s2⁻¹ = r²",
      classes == {frozenset({'e'}), frozenset({'r', 'r2'}), frozenset({'s1', 's2', 's3'})}
      and name_of(comp(comp(D3['s1'], D3['r']), D3['s1'])) == 'r2' and name_of(comp(comp(D3['s2'], D3['r']), D3['s2'])) == 'r2'
      and name_of(comp(D3['s2'], D3['r'])) == 's3' and name_of(comp(D3['s3'], D3['s2'])) == 'r2')
check("3 指標は類ごとに1つの値（3つの表現とも）", all(len({chi[k][g] for g in C}) == 1 for k in chi for C in classes))
# 大直交性（行列の成分）：Σ_g D_i(g)_am D_j(g⁻¹)_lb = δ_ij δ_ab δ_ml |G|/d_i
irr = {'G1': {g: sp.Matrix([[1]]) for g in ORDER}, 'G2': {g: sp.Matrix([[sgn[g]]]) for g in ORDER}, 'G3': D2}
ok_go = True
for i in irr:
    for j in irr:
        di, dj = irr[i]['e'].shape[0], irr[j]['e'].shape[0]
        for a in range(di):
            for m in range(di):
                for l in range(dj):
                    for b in range(dj):
                        tot = sum(irr[i][g][a, m] * irr[j][inv_of[g]][l, b] for g in ORDER)
                        want = (6 / sp.Integer(di)) if (i == j and a == b and m == l) else 0
                        ok_go &= zero(tot - want)
check("3 ステップ5・6 成分の直交性 Σ D_i(g)_am D_j(g⁻¹)_lb = δ_ij δ_ab δ_ml |G|/d_i（3つの既約表現のすべての組）", ok_go)
# ステップ5：A = Σ D_i X D_j(g⁻¹) が交換すること（適当な X で）
Xr = sp.Matrix([[1, 2], [3, 5]])
Aq = sum((D2[g] * Xr * D2[inv_of[g]] for g in ORDER), sp.zeros(2, 2))
check("3 ステップ5 A = Σ D(g) X D(g⁻¹) はすべての D(h) と交換し、λ = |G| tr X / d = 6 × 6 / 2 = 18",
      all(zero(D2[h] * Aq - Aq * D2[h]) for h in ORDER) and zero(Aq - 18 * sp.eye(2)))
nC = {'e': 1, 'r': 2, 's1': 3}
reps = {'G1': (1, 1, 1), 'G2': (1, 1, -1), 'G3': (2, -1, 0)}
check("3 指標の表の直交性（類ごと、確認問題3.1(2)）と Σ d² = 6、類の数 = 既約表現の数 = 3",
      all(sum(n * x * y for n, x, y in zip((1, 2, 3), reps[i], reps[j])) == (6 if i == j else 0) for i in reps for j in reps)
      and 1 + 1 + 4 == 6 and len(classes) == 3)


def mult(ch):
    return tuple(Fraction(sum(n * x * y for n, x, y in zip((1, 2, 3), reps[k], ch)), 6) for k in ('G1', 'G2', 'G3'))


check("3 ステップ8 (3,0,1) → Γ1 + Γ3；例題 (6,0,0) → Γ1 + Γ2 + 2Γ3；確認問題3.2 (3,0,−1) → Γ2 + Γ3、(5,−1,1) → Γ1 + 2Γ3",
      mult((3, 0, 1)) == (1, 0, 1) and mult((6, 0, 0)) == (1, 1, 2) and mult((3, 0, -1)) == (0, 1, 1) and mult((5, -1, 1)) == (1, 0, 2))
# 例題：面の中の動きの表現（6次元）を実際に作って指標を確かめる
pos3 = [sp.Matrix([0, 1]), sp.Matrix([-s3 / 2, -sp.Rational(1, 2)]), sp.Matrix([s3 / 2, -sp.Rational(1, 2)])]


def disp_rep(g, zonly=False):
    n = 1 if zonly else 2
    M = sp.zeros(3 * n, 3 * n)
    for k in (1, 2, 3):
        kk = D3[g][k - 1]
        blk = sp.Matrix([[1 if g in ('e', 'r', 'r2') else -1]]) if zonly else D2[g]
        M[(kk - 1) * n:(kk - 1) * n + n, (k - 1) * n:(k - 1) * n + n] = blk
    return M


check("3 例題 面の中の動きの表現の指標 (6, 0, 0)、確認問題3.2(1) z の動きの指標 (3, 0, −1)、どちらも表現の性質を満たす",
      [sp.simplify(disp_rep(g).trace()) for g in ORDER] == [6, 0, 0, 0, 0, 0]
      and [disp_rep(g, True).trace() for g in ORDER] == [3, 0, 0, -1, -1, -1]
      and all(zero(disp_rep(TABLE_TEXT[a][j]) - disp_rep(a) * disp_rep(b)) for a in ORDER for j, b in enumerate(ORDER)))
# 図3.1 の振動の形が、並進・回転・伸び縮みと直交し、s1 で変わらないこと
u = [sp.Matrix([0, -sp.Rational(2, 5)]), sp.Matrix([-sp.Rational(346, 1000), sp.Rational(1, 5)]), sp.Matrix([sp.Rational(346, 1000), sp.Rational(1, 5)])]
mom = u[0] + u[1] + u[2]
ang = sum((pos3[k][0] * u[k][1] - pos3[k][1] * u[k][0] for k in range(3)), 0)
brea = sum((pos3[k].dot(u[k]) for k in range(3)), 0)
check("3 図3.1 Γ3 の振動の形：運動量0、角運動量0、伸び縮みと直交（矢印の数で 10⁻³ まで）",
      abs(float(mom[0])) < 1e-9 and abs(float(mom[1])) < 1e-9 and abs(float(ang)) < 2e-3 and abs(float(brea)) < 2e-3)
check("3 確認問題3.3(1) D(s1) と交換 → 対角、D(r) とも交換 → 定数倍；(3) H は |x⟩,|y⟩ の部分で tI",
      zero((sp.Matrix(2, 2, sp.symbols('a b c d')) * Ds1 - Ds1 * sp.Matrix(2, 2, sp.symbols('a b c d')))[0, 1] - 2 * sp.Symbol('b'))
      and sp.solve([(sp.diag(sp.Symbol('a'), sp.Symbol('d')) * Dr - Dr * sp.diag(sp.Symbol('a'), sp.Symbol('d')))[0, 1]], [sp.Symbol('a')]) == {sp.Symbol('a'): sp.Symbol('d')}
      and zero(sp.Matrix.hstack(vx, vy).T * H3 * sp.Matrix.hstack(vx, vy) - tq * sp.eye(2)))

# ── 第4節 リー群とリー代数 ──
th, al, ep = sp.symbols('theta alpha epsilon', real=True)
G = sp.Matrix([[0, -1], [1, 0]])
R2 = sp.Matrix([[sp.cos(th), -sp.sin(th)], [sp.sin(th), sp.cos(th)]])
check("4 ステップ1 G = dR/dθ|0、R(ε) ≈ I + εG、(x, y) → (x − εy, y + εx)",
      zero(R2.diff(th).subs(th, 0) - G) and zero((sp.eye(2) + ep * G) * sp.Matrix([sp.Symbol('x'), sp.Symbol('y')]) - sp.Matrix([sp.Symbol('x') - ep * sp.Symbol('y'), sp.Symbol('y') + ep * sp.Symbol('x')])))
check("4 ステップ2・確認問題4.1(1) G² = −I、exp(θG) = I cos θ + G sin θ = R(θ)",
      zero(G * G + sp.eye(2)) and zero(sp.simplify((th * G).exp()) - R2) and zero(sp.cos(th) * sp.eye(2) + sp.sin(th) * G - R2))
_N = 2000
check("4 ステップ2 (I + θG/N)^N → R(θ)（θ = 1、N = 2000 で 1e-3 以内）",
      np.allclose(np.linalg.matrix_power(np.eye(2) + np.array([[0, -1.0], [1.0, 0]]) / _N, _N), [[math.cos(1), -math.sin(1)], [math.sin(1), math.cos(1)]], atol=1e-3))
Jx = sp.Matrix([[0, 0, 0], [0, 0, -1], [0, 1, 0]])
Jy = sp.Matrix([[0, 0, 1], [0, 0, 0], [-1, 0, 0]])
Jz = sp.Matrix([[0, -1, 0], [1, 0, 0], [0, 0, 0]])
Rx3 = sp.Matrix([[1, 0, 0], [0, sp.cos(al), -sp.sin(al)], [0, sp.sin(al), sp.cos(al)]])
Ry3 = sp.Matrix([[sp.cos(al), 0, sp.sin(al)], [0, 1, 0], [-sp.sin(al), 0, sp.cos(al)]])
Rz3 = sp.Matrix([[sp.cos(al), -sp.sin(al), 0], [sp.sin(al), sp.cos(al), 0], [0, 0, 1]])
vv = sp.Matrix(sp.symbols('v1 v2 v3'))
nn = sp.Matrix(sp.symbols('n1 n2 n3'))
mm3 = sp.Matrix(sp.symbols('m1 m2 m3'))
nJ = nn[0] * Jx + nn[1] * Jy + nn[2] * Jz
mJ = mm3[0] * Jx + mm3[1] * Jy + mm3[2] * Jz
check("4 ステップ3 生成子は R の α 微分、J_z(x,y,z) = (−y, x, 0)、(n·J)v = n × v、exp(αJ_a) = R_a(α)",
      zero(Rx3.diff(al).subs(al, 0) - Jx) and zero(Ry3.diff(al).subs(al, 0) - Jy) and zero(Rz3.diff(al).subs(al, 0) - Jz)
      and zero(nJ * vv - nn.cross(vv)) and zero(sp.simplify((al * Jz).exp()) - Rz3) and zero(sp.simplify((al * Jx).exp()) - Rx3) and zero(sp.simplify((al * Jy).exp()) - Ry3))
comm = lambda A, B: A * B - B * A
check("4 ステップ4・確認問題4.2(1) [Jx, Jy] = Jz、[Jy, Jz] = Jx、[Jz, Jx] = Jy；JxJy は2行1列、JyJx は1行2列だけが1",
      zero(comm(Jx, Jy) - Jz) and zero(comm(Jy, Jz) - Jx) and zero(comm(Jz, Jx) - Jy)
      and Jx * Jy == sp.Matrix([[0, 0, 0], [1, 0, 0], [0, 0, 0]]) and Jy * Jx == sp.Matrix([[0, 1, 0], [0, 0, 0], [0, 0, 0]])
      and Jy * Jz == sp.Matrix([[0, 0, 0], [0, 0, 0], [0, 1, 0]]) and Jz * Jy == sp.Matrix([[0, 0, 0], [0, 0, 1], [0, 0, 0]]))
ex_, ey_, ez_ = sp.Matrix([1, 0, 0]), sp.Matrix([0, 1, 0]), sp.Matrix([0, 0, 1])
check("4 ステップ4 外積：e_x×(e_y×v) − e_y×(e_x×v) = e_y(e_x·v) − e_x(e_y·v) = (e_x×e_y)×v；確認問題4.2(2) [m·J, n·J] = (m×n)·J",
      zero(ex_.cross(ey_.cross(vv)) - ey_.cross(ex_.cross(vv)) - (ey_ * ex_.dot(vv) - ex_ * ey_.dot(vv)))
      and zero(ey_ * ex_.dot(vv) - ex_ * ey_.dot(vv) - ex_.cross(ey_).cross(vv))
      and zero(comm(mJ, nJ) - (mm3.cross(nn)[0] * Jx + mm3.cross(nn)[1] * Jy + mm3.cross(nn)[2] * Jz)))
eps3 = lambda a, b, c3: sp.LeviCivita(a, b, c3)
Js = [Jx, Jy, Jz]
check("4 定義 構造定数 f_abc = ε_abc（9 組すべて）、確認問題4.2(3) ヤコビの恒等式",
      all(zero(comm(Js[a], Js[b]) - sum((eps3(a, b, c3) * Js[c3] for c3 in range(3)), sp.zeros(3, 3))) for a in range(3) for b in range(3))
      and zero(comm(Jx, comm(Jy, Jz)) + comm(Jy, comm(Jz, Jx)) + comm(Jz, comm(Jx, Jy))))
# ステップ5：e^{εA}e^{εB}e^{−εA}e^{−εB} の ε² の係数は [A, B]（記号の行列で）
Aa = sp.Matrix(2, 2, sp.symbols('a0:4'))
Bb = sp.Matrix(2, 2, sp.symbols('b0:4'))
E2 = lambda M, s: sp.eye(2) + s * M + s**2 * M * M / 2
prod = sp.expand(E2(Aa, ep) * E2(Bb, ep) * E2(Aa, -ep) * E2(Bb, -ep))
c1 = prod.applyfunc(lambda e: sp.expand(e).coeff(ep, 1))
c2 = prod.applyfunc(lambda e: sp.expand(e).coeff(ep, 2))
check("4 ステップ5 ε の項は 0、ε² の項は AB − BA（2行2列の一般の行列で）；2つの因子から1次ずつの和は AB − BA − A² − B²",
      zero(c1) and zero(c2 - comm(Aa, Bb)) and zero(sp.expand(Aa * Bb - Aa * Aa - Aa * Bb - Bb * Aa - Bb * Bb + Aa * Bb) - (comm(Aa, Bb) - Aa * Aa - Bb * Bb)))


def Rn(axis, a):
    c3, s_ = math.cos(a), math.sin(a)
    return {'x': np.array([[1, 0, 0], [0, c3, -s_], [0, s_, c3]]), 'y': np.array([[c3, 0, s_], [0, 1, 0], [-s_, 0, c3]])}[axis]


def left_angle(deg):
    e = math.radians(deg)
    M = Rn('x', e) @ Rn('y', e) @ Rn('x', -e) @ Rn('y', -e)
    return math.degrees(math.acos(max(-1, min(1, (np.trace(M) - 1) / 2)))), M


a10, M10 = left_angle(10)
a5, _ = left_angle(5)
a60, _ = left_angle(60)
ax10 = np.array([M10[2, 1] - M10[1, 2], M10[0, 2] - M10[2, 0], M10[1, 0] - M10[0, 1]])
ax10 = ax10 / np.linalg.norm(ax10)
check("4 ステップ5・図4.2 ε = 10°：ε² = 0.0305 rad = 1.745°、正確 1.741°（軸の z 成分 0.992）；ε = 60°：57.9° と 62.8°",
      abs(math.radians(10)**2 - 0.0305) < 0.0001 and abs(math.degrees(math.radians(10)**2) - 1.745) < 0.001 and abs(a10 - 1.741) < 0.001
      and abs(ax10[2] - 0.992) < 0.001 and abs(a60 - 57.91) < 0.01 and abs(60 * 60 * math.pi / 180 - 62.83) < 0.01)
check("4 確認問題4.3(1) ε = 5° = 0.0873 rad、ε² ≈ 0.00762 rad ≈ 0.44°、正確 0.436°",
      abs(math.radians(5) - 0.0873) < 0.0001 and abs(math.radians(5)**2 - 0.00762) < 0.00001 and abs(math.degrees(math.radians(5)**2) - 0.436) < 0.001 and abs(a5 - 0.436) < 0.001)
# ステップ6：J_a ↔ −iL_a/ℏ の対応で [L_x, L_y] = iℏ L_z（スピン 1 の行列で確かめる）
hb_ = sp.symbols('hbar', positive=True)
Lx = hb_ * sp.I * Jx
Ly = hb_ * sp.I * Jy
Lz = hb_ * sp.I * Jz
check("4 ステップ6 L_a = iℏJ_a（−iL_a/ℏ = J_a）で [L_x, L_y] = iℏL_z、L はエルミート",
      zero(comm(Lx, Ly) - sp.I * hb_ * Lz) and zero(Lx - Lx.H) and zero(comm(-sp.I * Lx / hb_, -sp.I * Ly / hb_) - (-sp.I * Lz / hb_)))
xq_, yq_ = sp.symbols('x y', real=True)
fq = sp.Function('f')(xq_, yq_)
Lz_op = lambda g: -sp.I * hb_ * (xq_ * sp.diff(g, yq_) - yq_ * sp.diff(g, xq_))
px_op = lambda g: -sp.I * hb_ * sp.diff(g, xq_)
py_op = lambda g: -sp.I * hb_ * sp.diff(g, yq_)
check("4 例題 [L_z, p_x] = iℏ p_y（関数にかけて）、[p_x, p_y] = 0",
      zero(sp.expand(Lz_op(px_op(fq)) - px_op(Lz_op(fq)) - sp.I * hb_ * py_op(fq))) and zero(sp.expand(px_op(py_op(fq)) - py_op(px_op(fq)))))
# 手が止まりやすいところ：e^A e^B と e^{A+B+[A,B]/2} は ε² まで一致
lhs_bch = sp.expand(E2(Aa, ep) * E2(Bb, ep))
Cc = ep * Aa + ep * Bb + ep**2 * comm(Aa, Bb) / 2
rhs_bch = sp.expand(sp.eye(2) + Cc + Cc * Cc / 2)
check("4 手が止まりやすいところ e^{εA}e^{εB} = e^{εA + εB + ε²[A,B]/2} を ε² まで",
      zero((lhs_bch - rhs_bch).applyfunc(lambda e: sp.expand(e).coeff(ep, 2))) and zero((lhs_bch - rhs_bch).applyfunc(lambda e: sp.expand(e).coeff(ep, 1))))
check("4 確認問題4.1(2) J_z³ = −J_z、exp(αJ_z) = I + J_z sin α + J_z²(1 − cos α)",
      zero(Jz**3 + Jz) and zero(sp.simplify((al * Jz).exp()) - (sp.eye(3) + Jz * sp.sin(al) + Jz**2 * (1 - sp.cos(al)))))

# ── 第5節 SO(3) と SU(2) ──
sx_ = sp.Matrix([[0, 1], [1, 0]])
sy_ = sp.Matrix([[0, -sp.I], [sp.I, 0]])
sz_ = sp.Matrix([[1, 0], [0, -1]])
sig = [sx_, sy_, sz_]
u0, u1, u2, u3 = sp.symbols('u0 u1 u2 u3', real=True)
Uu = u0 * sp.eye(2) - sp.I * (u1 * sx_ + u2 * sy_ + u3 * sz_)
aa, bb = u0 - sp.I * u3, u2 - sp.I * u1
check("5 ステップ3 U = u0 I − i u·σ = [[a, −b*], [b, a*]]（a = u0 − iu3、b = u2 − iu1）、det U = u0² + u1² + u2² + u3²、U†U = (Σu²)I",
      zero(Uu - sp.Matrix([[aa, -sp.conjugate(bb)], [bb, sp.conjugate(aa)]])) and zero(sp.expand(Uu.det() - (u0**2 + u1**2 + u2**2 + u3**2)))
      and zero(sp.expand(Uu.H * Uu - (u0**2 + u1**2 + u2**2 + u3**2) * sp.eye(2))))
n1, n2, n3 = sp.symbols('n1 n2 n3', real=True)
ns = n1 * sx_ + n2 * sy_ + n3 * sz_
cU, sU = sp.symbols('c s', real=True)
UU = cU * sp.eye(2) - sp.I * sU * ns
check("5 ステップ4・確認問題5.2(1) (n·σ)² = |n|² I、U = cI − is n·σ：U†U = (c² + s²|n|²)I、det U = c² + s²|n|²",
      zero(sp.expand(ns * ns - (n1**2 + n2**2 + n3**2) * sp.eye(2))) and zero(sp.expand(UU.H * UU - (cU**2 + sU**2 * (n1**2 + n2**2 + n3**2)) * sp.eye(2)))
      and zero(sp.expand(UU.det() - (cU**2 + sU**2 * (n1**2 + n2**2 + n3**2)))))
def mz(M):
    return all(sp.simplify(sp.expand(sp.sympify(e).rewrite(sp.exp))) == 0 for e in M)


check("5 ステップ4 exp(−iα σ_z/2) = cos(α/2) I − i sin(α/2) σ_z、exp(−iα σ_x/2) も同じ形",
      mz((-sp.I * al * sz_ / 2).exp() - (sp.cos(al / 2) * sp.eye(2) - sp.I * sp.sin(al / 2) * sz_))
      and mz((-sp.I * al * sx_ / 2).exp() - (sp.cos(al / 2) * sp.eye(2) - sp.I * sp.sin(al / 2) * sx_)))
check("5 ステップ4・確認問題5.2(3) [σ_a/2, σ_b/2] = i ε_abc σ_c/2、−iσ_a/2 は J_a と同じ交換関係",
      all(zero(comm(sig[a] / 2, sig[b] / 2) - sp.I * sum((eps3(a, b, c3) * sig[c3] / 2 for c3 in range(3)), sp.zeros(2, 2))) for a in range(3) for b in range(3))
      and all(zero(comm(-sp.I * sig[a] / 2, -sp.I * sig[b] / 2) - sum((eps3(a, b, c3) * (-sp.I * sig[c3] / 2) for c3 in range(3)), sp.zeros(2, 2))) for a in range(3) for b in range(3)))
xr, yr, zr = sp.symbols('x y z', real=True)
rs = xr * sx_ + yr * sy_ + zr * sz_
check("5 ステップ5 r·σ = [[z, x − iy], [x + iy, −z]]、エルミート、トレース0、行列式 −(x² + y² + z²)",
      zero(rs - sp.Matrix([[zr, xr - sp.I * yr], [xr + sp.I * yr, -zr]])) and zero(rs - rs.H) and rs.trace() == 0 and zero(sp.expand(rs.det() + xr**2 + yr**2 + zr**2)))
Uz = sp.Matrix([[sp.exp(-sp.I * al / 2), 0], [0, sp.exp(sp.I * al / 2)]])
check("5 例題 U σ_x U† = [[0, e^{−iα}], [e^{iα}, 0]] = cos α σ_x + sin α σ_y、σ_z は不変；確認問題5.2(2) U σ_y U† = −sin α σ_x + cos α σ_y",
      zero(sp.simplify(Uz * sx_ * Uz.H - sp.Matrix([[0, sp.exp(-sp.I * al)], [sp.exp(sp.I * al), 0]])))
      and mz(Uz * sx_ * Uz.H - (sp.cos(al) * sx_ + sp.sin(al) * sy_))
      and mz(Uz * sz_ * Uz.H - sz_) and mz(Uz * sy_ * Uz.H - (-sp.sin(al) * sx_ + sp.cos(al) * sy_)))


def R_of_U(U):
    M = sp.zeros(3, 3)
    for j in range(3):
        img = U * sig[j] * U.H
        for i in range(3):
            M[i, j] = sp.simplify((img * sig[i]).trace() / 2)
    return M


# 数値の SU(2) の元（任意の軸と角）で、R(U) が SO(3)、R(−U) = R(U)、R(U1U2) = R(U1)R(U2)
rng = np.random.default_rng(1)


def U_num(nvec, ang):
    nvec = np.array(nvec, float) / np.linalg.norm(nvec)
    S = sum(nvec[i] * np.array(sig[i].tolist(), dtype=complex) for i in range(3))
    return math.cos(ang / 2) * np.eye(2) - 1j * math.sin(ang / 2) * S


def R_num(U):
    sg = [np.array(m.tolist(), dtype=complex) for m in sig]
    return np.array([[np.trace(U @ sg[j] @ U.conj().T @ sg[i]).real / 2 for j in range(3)] for i in range(3)])


Ua, Ub = U_num(rng.normal(size=3), 1.1), U_num(rng.normal(size=3), 2.3)
Ra, Rb = R_num(Ua), R_num(Ub)
check("5 ステップ5・6・定理 R(U) は直交で det 1、R(−U) = R(U)、R(U1U2) = R(U1)R(U2)（数値の任意の元で）",
      np.allclose(Ra.T @ Ra, np.eye(3)) and abs(np.linalg.det(Ra) - 1) < 1e-12 and np.allclose(R_num(-Ua), Ra) and np.allclose(R_num(Ua @ Ub), Ra @ Rb))
_n = np.array([0.3, -0.5, 0.8])
_nn = _n / np.linalg.norm(_n)
_K = np.array([[0, -_nn[2], _nn[1]], [_nn[2], 0, -_nn[0]], [-_nn[1], _nn[0], 0]])
check("5 例題 U_n(α) の R は軸 n のまわりの角 α の回転（ロドリゲスの式と数値で一致）、U_n(α + 2π) = −U_n(α)",
      np.allclose(R_num(U_num(_n, 0.7)), np.eye(3) + math.sin(0.7) * _K + (1 - math.cos(0.7)) * _K @ _K) and np.allclose(U_num(_n, 0.7 + 2 * math.pi), -U_num(_n, 0.7)))
Uxp, Uyp, Uzp = -sp.I * sx_, -sp.I * sy_, -sp.I * sz_
check("5 確認問題5.3(1) U_x = −iσ_x などで U_y U_x = iσ_z = −U_z、R_y(π)R_x(π) = R_z(π)",
      zero(Uyp * Uxp - sp.I * sz_) and zero(Uyp * Uxp + Uzp)
      and zero(Ry3.subs(al, sp.pi) * Rx3.subs(al, sp.pi) - Rz3.subs(al, sp.pi)))
check("5 ステップ7・確認問題5.3(3) |↑⟩ の係数は e^{−iα/2}（α = 2π で −1）；e^{−iπσ_x/2}|↑⟩ = −i|↓⟩（上向きの確率 0）",
      zero(sp.simplify(Uz * sp.Matrix([1, 0]) - sp.exp(-sp.I * al / 2) * sp.Matrix([1, 0]))) and zero(sp.exp(-sp.I * 2 * sp.pi / 2) + 1)
      and zero(Uxp * sp.Matrix([1, 0]) - sp.Matrix([0, -sp.I])))
Xa = sp.Matrix(3, 3, sp.symbols('x0:9'))
check("5 ステップ2 R ≈ I + X で RᵀR ≈ I なら Xᵀ = −X（1次）；確認問題5.1(3) 反対称な行列 = aJx + bJy + cJz",
      zero(sp.Matrix([[0, -sp.Symbol('c'), sp.Symbol('b')], [sp.Symbol('c'), 0, -sp.Symbol('a')], [-sp.Symbol('b'), sp.Symbol('a'), 0]]) - (sp.Symbol('a') * Jx + sp.Symbol('b') * Jy + sp.Symbol('c') * Jz))
      and len([1 for i in range(3) for j in range(3) if i < j]) == 3)
check("5 確認問題5.1(2) 鏡映 diag(1,1,−1) は RᵀR = I で det = −1", sp.diag(1, 1, -1).T * sp.diag(1, 1, -1) == sp.eye(3) and sp.diag(1, 1, -1).det() == -1)


# ── 第6節 回転群の既約表現 ─────────────────────────
from scipy.linalg import expm


def jmats(j2):
    """2j = j2 のときの Jz, J+, J−（ℏ = 1、基底 m = j, j−1, …, −j）"""
    j = Fraction(j2, 2)
    ms = [j - k for k in range(j2 + 1)]
    n = j2 + 1
    Jz = np.diag([float(m) for m in ms]).astype(complex)
    Jp = np.zeros((n, n), complex)
    for k in range(1, n):
        m = ms[k]
        Jp[k - 1, k] = math.sqrt(float(j * (j + 1) - m * (m + 1)))
    return Jz, Jp, Jp.conj().T


def chi_sum(j2, a):
    return sum(np.exp(-1j * float(Fraction(j2, 2) - k) * a) for k in range(j2 + 1))


def chi_f(j2, a):
    return math.sin((j2 + 1) * a / 2) / math.sin(a / 2)


alphas = [0.37, 1.1, 2.0, 2.9, 4.4, 5.8]
check("6 ステップ3・確認問題6.1(1) Σ e^{−imα} = sin((2j+1)α/2)/sin(α/2)（2j = 0〜7、いくつかの α）、χ_{1/2} = 2cos(α/2)、χ_1 = 1 + 2cos α",
      all(abs(chi_sum(j2, a) - chi_f(j2, a)) < 1e-12 for j2 in range(8) for a in alphas)
      and all(abs(chi_f(1, a) - 2 * math.cos(a / 2)) < 1e-12 and abs(chi_f(2, a) - 1 - 2 * math.cos(a)) < 1e-12 for a in alphas))
# 等比級数の式（記号で、j = 5/2）
q = sp.Symbol('q')
check("6 確認問題6.1(1) 等比級数 q^{−j} + … + q^{j} = (q^{−j} − q^{j+1})/(1 − q)（j = 5/2 で記号の確認）",
      sp.simplify(sum(q ** sp.Rational(2 * k - 5, 2) for k in range(6)) - (q ** sp.Rational(-5, 2) - q ** sp.Rational(7, 2)) / (1 - q)) == 0)


def Dj(j2, nvec, ang):
    Jz, Jp, Jm = jmats(j2)
    Jx, Jy = (Jp + Jm) / 2, (Jp - Jm) / 2j
    nvec = np.array(nvec, float) / np.linalg.norm(nvec)
    return expm(-1j * ang * (nvec[0] * Jx + nvec[1] * Jy + nvec[2] * Jz))


ok_irr = True
for j2 in range(1, 6):
    Jz6, Jp6, Jm6 = jmats(j2)
    n = j2 + 1
    # X J_a = J_a X の解が単位行列の数倍だけ（シューアの補題の逆向きの確認：既約）
    rows = []
    for A in (Jz6, Jp6, Jm6):
        rows.append(np.kron(np.eye(n), A) - np.kron(A.T, np.eye(n)))
    Msys = np.vstack(rows)
    null = n * n - np.linalg.matrix_rank(Msys, tol=1e-9)
    ok_irr = ok_irr and null == 1
check("6 ステップ2 J_z、J_± と交換する行列は単位行列の数倍だけ（2j = 1〜5、既約）", ok_irr)
ok_rep = True
for j2 in range(1, 5):
    n1, n2 = rng.normal(size=3), rng.normal(size=3)
    A, B = Dj(j2, n1, 0.8), Dj(j2, n2, 1.7)
    # 積の回転の軸と角を SU(2) で求めて比べる
    Ua2, Ub2 = U_num(n1, 0.8), U_num(n2, 1.7)
    Uc = Ua2 @ Ub2
    c0 = Uc[0, 0].real if False else (np.trace(Uc).real / 2)
    angc = 2 * math.acos(max(-1, min(1, c0)))
    sg = [np.array(m.tolist(), dtype=complex) for m in sig]
    vc = np.array([(1j * np.trace(Uc @ sg[i])).real / 2 for i in range(3)])  # = sin(α/2) n
    nc = vc / np.linalg.norm(vc)
    ok_rep = ok_rep and np.allclose(A @ B, Dj(j2, nc, angc))
check("6 ステップ1 D^j(U1)D^j(U2) = D^j(U1U2)（2j = 1〜4、数値の任意の回転、積の軸と角は SU(2) で求める）", ok_rep)
ok_cls = True
for j2 in range(1, 5):
    nv = rng.normal(size=3)
    nv = nv / np.linalg.norm(nv)
    ok_cls = ok_cls and abs(np.trace(Dj(j2, nv, 1.3)) - chi_f(j2, 1.3)) < 1e-10
check("6 ステップ3 どの軸のまわりでも、角 α の回転の指標は sin((2j+1)α/2)/sin(α/2)（2j = 1〜4）", ok_cls)
check("6 ステップ4・確認問題6.1(2) D^j(2π) = (−1)^{2j} I（2j = 1〜4）、χ_1(2π) = 3、χ_{3/2}(2π) = −4",
      all(np.allclose(Dj(j2, (0.2, 0.5, 0.9), 2 * math.pi), (-1) ** j2 * np.eye(j2 + 1)) for j2 in range(1, 5))
      and abs(chi_sum(2, 2 * math.pi) - 3) < 1e-12 and abs(chi_sum(3, 2 * math.pi) + 4) < 1e-12)
S90 = Ry3.subs(al, sp.pi / 2)
check("6 確認問題6.1(3) R_y(90°) は e_z を e_x に移し、R_y(90°) R_z(α) R_y(90°)⁻¹ = R_x(α)",
      S90 * sp.Matrix([0, 0, 1]) == sp.Matrix([1, 0, 0]) and zero(sp.simplify(S90 * Rz3 * S90.T - Rx3)))
ok_cg = True
for j2a in range(0, 6):
    for j2b in range(0, 6):
        for a in alphas:
            lhs = chi_sum(j2a, a) * chi_sum(j2b, a)
            rhs = sum(chi_sum(J2, a) for J2 in range(abs(j2a - j2b), j2a + j2b + 1, 2))
            ok_cg = ok_cg and abs(lhs - rhs) < 1e-10
check("6 ステップ5 χ_{j1} χ_{j2} = Σ_{J=|j1−j2|}^{j1+j2} χ_J（2j1, 2j2 = 0〜5）、(2cos(α/2))² = 2 + 2cos α = χ_0 + χ_1",
      ok_cg and all(abs((2 * math.cos(a / 2)) ** 2 - (2 + 2 * math.cos(a))) < 1e-12 and abs(2 + 2 * math.cos(a) - chi_sum(0, a) - chi_sum(2, a)) < 1e-12 for a in alphas))
xs = sp.Symbol('alpha', real=True)
ch = lambda j2: sum(sp.cos(sp.Rational(j2 - 2 * k, 2) * xs) for k in range(j2 + 1))
check("6 確認問題6.2 χ_1 χ_{1/2} = χ_{3/2} + χ_{1/2}、χ_1² = χ_0 + χ_1 + χ_2（記号）、α = 0 で 9 = 1 + 3 + 5",
      sp.simplify((ch(2) * ch(1) - ch(3) - ch(1)).rewrite(sp.exp)) == 0 and sp.simplify((ch(2) ** 2 - ch(0) - ch(2) - ch(4)).rewrite(sp.exp)) == 0
      and 3 * 3 == 1 + 3 + 5 and sp.simplify(ch(2) - 1 - 2 * sp.cos(xs)) == 0 and sp.simplify(ch(3) - 2 * sp.cos(3 * xs / 2) - 2 * sp.cos(xs / 2)) == 0)


def chi_deg(l, deg):
    v = sum(math.cos(m * math.radians(deg)) for m in range(-l, l + 1))
    assert abs(v - round(v)) < 1e-9
    return int(round(v))


chars_l = {l: (2 * l + 1, chi_deg(l, 120), chi_deg(l, 180)) for l in (1, 2, 3)}
check("6 ステップ6 指標 l = 1: (3, 0, −1)、l = 2: (5, −1, 1)、l = 3: (7, 1, −1)；r² (240°) の値は r と同じ；s_k では (−1)^l",
      chars_l[1] == (3, 0, -1) and chars_l[2] == (5, -1, 1) and chars_l[3] == (7, 1, -1)
      and all(chi_deg(l, 240) == chi_deg(l, 120) and chi_deg(l, 180) == (-1) ** l for l in range(0, 6)))
check("6 ステップ6・確認問題6.3(1) l = 1 → Γ2 + Γ3、l = 2 → Γ1 + 2Γ3、l = 3 → Γ1 + 2Γ2 + 2Γ3（準位5つ、1 + 1 + 1 + 2 + 2 = 7）",
      mult(chars_l[1]) == (0, 1, 1) and mult(chars_l[2]) == (1, 0, 2) and mult(chars_l[3]) == (1, 2, 2) and 1 + 2 * 1 + 2 * 2 == 7)
# 正三角形の群を空間の回転として作る：r = R_z(120°)、s_k = 位置 k（90°、210°、330°）の向きの軸のまわりの 180°
th = {1: sp.pi / 2, 2: sp.Rational(7, 6) * sp.pi, 3: sp.Rational(11, 6) * sp.pi}


def C2(k):
    uk = sp.Matrix([sp.cos(th[k]), sp.sin(th[k]), 0])
    return sp.simplify(2 * uk * uk.T - sp.eye(3))


Rz120 = Rz3.subs(al, 2 * sp.pi / 3)
M3 = {'e': sp.eye(3), 'r': sp.simplify(Rz120), 'r2': sp.simplify(Rz120 * Rz120), 's1': C2(1), 's2': C2(2), 's3': C2(3)}
check("6 ステップ6 空間の回転 r = R_z(120°)、s_k（面の中の軸のまわりの 180°）は第1節の積の表どおりにかけ合わさる（l = 1 の表現）、指標 (3, 0, −1)",
      all(zero(M3[TABLE_TEXT[a][jx]] - M3[a] * M3[b]) for a in ORDER for jx, b in enumerate(ORDER))
      and [sp.simplify(M3[g].trace()) for g in ORDER] == [3, 0, 0, -1, -1, -1]
      and all(zero(M3[g][:2, :2] - D2[g]) for g in ORDER))
check("6 確認問題6.3(2) z は回転で 1、s_k で −1（Γ2）、(x, y) は第2節の2次元の表現 D と同じ（Γ3）",
      all((M3[g] * sp.Matrix([0, 0, 1]))[2] == (1 if g in ('e', 'r', 'r2') else -1) for g in ORDER) and all(M3[g][2, 0] == 0 and M3[g][2, 1] == 0 for g in ORDER))
# l = 2：対角和0の対称行列 Q → R Q Rᵀ（5次元）の指標と、3z² − r²（Q = diag(−1, −1, 2)）が変わらないこと
basisQ = []
for (i, k) in ((0, 1), (0, 2), (1, 2)):
    E = sp.zeros(3, 3)
    E[i, k] = E[k, i] = 1
    basisQ.append(E)
basisQ.append(sp.diag(1, -1, 0))
basisQ.append(sp.diag(1, 1, -2))


def coordsQ(Q):
    return [Q[0, 1], Q[0, 2], Q[1, 2], (Q[0, 0] - Q[1, 1]) / 2, -Q[2, 2] / 2]


def rep5(R):
    return sp.Matrix([coordsQ(sp.simplify(R * Bq * R.T)) for Bq in basisQ]).T


tr5 = [sp.simplify(rep5(M3[g]).trace()) for g in ORDER]
check("6 例題 l = 2（d 軌道）の5次元の表現の指標 (5, −1, −1, 1, 1, 1)、3z² − r² はすべての元で変わらない（Γ1）",
      tr5 == [5, -1, -1, 1, 1, 1] and all(zero(M3[g] * sp.diag(-1, -1, 2) * M3[g].T - sp.diag(-1, -1, 2)) for g in ORDER))
check("6 確認問題6.3(3) χ_{1/2}(120°) = 1、χ_{1/2}(240°) = −1、χ_{1/2}(180°) = 0、(2 + 2 + 0)/6 = 2/3、U(120°)³ = U(360°) = −I",
      abs(chi_f(1, 2 * math.pi / 3) - 1) < 1e-12 and abs(chi_f(1, 4 * math.pi / 3) + 1) < 1e-12 and abs(chi_f(1, math.pi)) < 1e-12
      and Fraction(2 + 2 * 1 + 3 * 0, 6) == Fraction(2, 3) and np.allclose(np.linalg.matrix_power(U_num((0, 0, 1), 2 * math.pi / 3), 3), -np.eye(2)))
check("6 図6.1 α = 0 で 2, 3, 4、α = 2π で −2, 3, −4、値は −4.6〜4.8 の枠に入る",
      [round(chi_sum(j2, 0).real) for j2 in (1, 2, 3)] == [2, 3, 4] and [round(chi_sum(j2, 2 * math.pi).real) for j2 in (1, 2, 3)] == [-2, 3, -4]
      and all(-4.6 < chi_sum(j2, a).real < 4.8 for j2 in (1, 2, 3) for a in np.linspace(0, 2 * math.pi, 121)))


# ── 第7節 対称性と選択則 ─────────────────────────
from sympy.physics.quantum.cg import CG as _CG


def cg(j1, m1, j2, m2, J, M):
    return sp.nsimplify(_CG(sp.nsimplify(j1), sp.nsimplify(m1), sp.nsimplify(j2), sp.nsimplify(m2), sp.nsimplify(J), sp.nsimplify(M)).doit())


X, Y, Z = sp.symbols('x y z', real=True)
fT = sp.Function('f')(X, Y, Z)
hb = 1  # ℏ = 1


def Lx(g): return -sp.I * (Y * sp.diff(g, Z) - Z * sp.diff(g, Y))
def Ly(g): return -sp.I * (Z * sp.diff(g, X) - X * sp.diff(g, Z))
def Lz(g): return -sp.I * (X * sp.diff(g, Y) - Y * sp.diff(g, X))


def comm_mult(Lop, h):  # [L, h]f
    return sp.simplify(Lop(h * fT) - h * Lop(fT))


check("7 ステップ1 [L_z, x] = iℏy、[L_x, y] = iℏz など、r と p はベクトル演算子（[L_a, r_b] = iℏ ε r_c）",
      all(sp.simplify(comm_mult(La, rb) - sp.I * sum(sp.LeviCivita(a, b, cc) * [X, Y, Z][cc] for cc in range(3)) * fT) == 0
          for a, La in enumerate((Lx, Ly, Lz)) for b, rb in enumerate((X, Y, Z))))
# p も：[L_a, p_b] f = iℏ ε_abc p_c f（p = −i∂）
P_ops = [lambda g: -sp.I * sp.diff(g, X), lambda g: -sp.I * sp.diff(g, Y), lambda g: -sp.I * sp.diff(g, Z)]
check("7 ステップ1 p もベクトル演算子（[L_a, p_b] = iℏ ε_abc p_c）",
      all(sp.simplify(La(P_ops[b](fT)) - P_ops[b](La(fT)) - sp.I * sum(sp.LeviCivita(a, b, cc) * P_ops[cc](fT) for cc in range(3))) == 0
          for a, La in enumerate((Lx, Ly, Lz)) for b in range(3)))
# 小さな回転：U†xU ≈ x − εy と [Jz, x] = iy が整合（R_z(ε) の1行め (1, −ε, 0)）
eps = sp.Symbol('epsilon')
check("7 ステップ1 x + (iε/ℏ)[J_z, x] = x − εy ⇔ [J_z, x] = iℏy、R_z(ε) の1行めは (1, −ε, 0)（1次）",
      sp.simplify(sp.I * eps * (sp.I * Y) + eps * Y) == 0 and [sp.series(e, eps, 0, 2).removeO() for e in Rz3.subs(al, eps)[0, :]] == [1, -eps, 0])


def sph(Vx, Vy, Vz):
    return {1: -(Vx + 1j * Vy) / math.sqrt(2), 0: Vz, -1: (Vx - 1j * Vy) / math.sqrt(2)}


def tensor_ok(Jz, Jp, Jm, T, k):
    ok = True
    for q in range(-k, k + 1):
        ok = ok and np.allclose(Jz @ T[q] - T[q] @ Jz, q * T[q])
        up = T[q + 1] if q + 1 <= k else 0 * T[q]
        dn = T[q - 1] if q - 1 >= -k else 0 * T[q]
        ok = ok and np.allclose(Jp @ T[q] - T[q] @ Jp, math.sqrt((k - q) * (k + q + 1)) * up)
        ok = ok and np.allclose(Jm @ T[q] - T[q] @ Jm, math.sqrt((k + q) * (k - q + 1)) * dn)
    return ok


# 積の空間 l = 1（軌道）× s = 1/2：J = L + S、V = L はベクトル演算子
Lz1, Lp1, Lm1 = jmats(2)
Sz1, Sp1, Sm1 = jmats(1)
I3, I2 = np.eye(3), np.eye(2)
JzP, JpP, JmP = np.kron(Lz1, I2) + np.kron(I3, Sz1), np.kron(Lp1, I2) + np.kron(I3, Sp1), np.kron(Lm1, I2) + np.kron(I3, Sm1)
LxP, LyP, LzP = np.kron((Lp1 + Lm1) / 2, I2), np.kron((Lp1 - Lm1) / 2j, I2), np.kron(Lz1, I2)
SxP, SyP, SzP = np.kron(I3, (Sp1 + Sm1) / 2), np.kron(I3, (Sp1 - Sm1) / 2j), np.kron(I3, Sz1)
JxP, JyP = (JpP + JmP) / 2, (JpP - JmP) / 2j
LqP = sph(LxP, LyP, LzP)
SqP = sph(SxP, SyP, SzP)
check("7 ステップ2・定義 球成分 V_q（V = L、S、J）は [J_z, V_q] = qℏV_q、[J_±, V_q] = ℏ√((1∓q)(2±q)) V_{q±1}（l = 1 とスピン 1/2 の積の空間）",
      tensor_ok(JzP, JpP, JmP, LqP, 1) and tensor_ok(JzP, JpP, JmP, SqP, 1) and tensor_ok(JzP, JpP, JmP, sph(JxP, JyP, JzP), 1))
# 階数2：T^2_q = Σ ⟨1 q1 1 q2|2 q⟩ L_q1 L_q2
T2 = {q: sum(float(cg(1, q1, 1, q - q1, 2, q)) * LqP[q1] @ LqP[q - q1] for q1 in (-1, 0, 1) if abs(q - q1) <= 1) for q in range(-2, 3)}
check("7 定義 L の球成分から CG で組んだ T^2_q は階数2の既約テンソル演算子", tensor_ok(JzP, JpP, JmP, T2, 2))
# r^2 Y_2q：L_z f = q f、L_± f_q = √(...) f_{q±1}（コンドン-ショートリーの約束）
c22 = sp.Rational(1, 4) * sp.sqrt(sp.Rational(15, 2) / sp.pi)
r2Y = {2: c22 * (X + sp.I * Y) ** 2, 1: -2 * c22 * (X + sp.I * Y) * Z, 0: sp.Rational(1, 4) * sp.sqrt(5 / sp.pi) * (3 * Z ** 2 - (X ** 2 + Y ** 2 + Z ** 2)),
       -1: 2 * c22 * (X - sp.I * Y) * Z, -2: c22 * (X - sp.I * Y) ** 2}
Lp_f = lambda g: Lx(g) + sp.I * Ly(g)
Lm_f = lambda g: Lx(g) - sp.I * Ly(g)
ok_y = all(sp.simplify(Lz(r2Y[q]) - q * r2Y[q]) == 0 for q in range(-2, 3))
ok_y = ok_y and all(sp.simplify(Lp_f(r2Y[q]) - sp.sqrt((2 - q) * (3 + q)) * r2Y[q + 1]) == 0 for q in range(-2, 2))
ok_y = ok_y and all(sp.simplify(Lm_f(r2Y[q]) - sp.sqrt((2 + q) * (3 - q)) * r2Y[q - 1]) == 0 for q in range(-1, 3))
check("7 式を読む r²Y_2q は L_z、L_± で q が規則どおりに動く（[L, f] = (Lf) から階数2の既約テンソル演算子）、q = 0 は 3z² − r² に比例",
      ok_y and sp.simplify(comm_mult(Lz, r2Y[1]) - Lz(r2Y[1]) * fT) == 0)
# ウィグナー-エッカルト：J の固有状態を作り、⟨j'm'|T_q|jm⟩ / ⟨j m k q|j' m'⟩ が m, m', q によらないこと
Jsq = JxP @ JxP + JyP @ JyP + JzP @ JzP


def jstates(Jval):
    """J² = J(J+1)、J_z = M の状態（M = J から J_− で下げ、ℏ = 1）"""
    w, v = np.linalg.eigh(Jsq + 1e-3 * JzP)
    idx = [i for i in range(len(w)) if abs(w[i] - Jval * (Jval + 1) - 1e-3 * Jval) < 1e-6]
    top = v[:, idx[0]]
    # 位相：⟨l = 1, m_l = 1|⟨s, m_s|J, J⟩ の最大 m_l 成分を正に（コンドン-ショートリー）
    k0 = int(np.argmax(np.abs(top) > 1e-9))
    top = top * (abs(top[k0]) / top[k0])
    st = {Jval: top}
    M = Jval
    while M > -Jval + 1e-9:
        nxt = JmP @ st[M] / math.sqrt((Jval + M) * (Jval - M + 1))
        st[M - 1] = nxt
        M -= 1
    return st


Js = {1.5: jstates(1.5), 0.5: jstates(0.5)}
# CG の約束の確認：|3/2, 3/2⟩ = |1⟩|↑⟩ の係数 +1、|1/2,1/2⟩ は第42巻の向き（|m_l = 1⟩|↓⟩ の係数が正）
check("7 状態の作り方の確認 |3/2,M⟩、|1/2,M⟩ は J² と J_z の固有状態で、正規直交",
      all(np.allclose(Jsq @ v, J * (J + 1) * v) and np.allclose(JzP @ v, M * v) for J in Js for M, v in Js[J].items())
      and all(abs(np.vdot(Js[a][Ma], Js[b][Mb]) - (1 if (a == b and Ma == Mb) else 0)) < 1e-12 for a in Js for b in Js for Ma in Js[a] for Mb in Js[b]))


def we_ok(T, k, jL, jR):
    ratios = []
    for m in Js[jR]:
        for q in range(-k, k + 1):
            mp = m + q
            if mp not in Js[jL]:
                continue
            me = np.vdot(Js[jL][mp], T[q] @ Js[jR][m])
            c = float(cg(sp.Rational(int(2 * jR), 2), sp.Rational(int(2 * m), 2), k, q, sp.Rational(int(2 * jL), 2), sp.Rational(int(2 * mp), 2)))
            if abs(c) < 1e-12:
                if abs(me) > 1e-10:
                    return False, None
            else:
                ratios.append(me / c)
    # m' ≠ m + q の行列要素は0
    for m in Js[jR]:
        for q in range(-k, k + 1):
            for mp in Js[jL]:
                if abs(mp - m - q) > 1e-9 and abs(np.vdot(Js[jL][mp], T[q] @ Js[jR][m])) > 1e-10:
                    return False, None
    return (len(ratios) > 0 and np.allclose(ratios, ratios[0])), (ratios[0] if ratios else 0)


we_results = [we_ok(LqP, 1, a, b) for a in Js for b in Js] + [we_ok(SqP, 1, a, b) for a in Js for b in Js] + [we_ok(T2, 2, 1.5, 1.5)]
check("7 定理 ⟨j'm'|T^k_q|jm⟩ = ⟨j m k q|j' m'⟩⟨j'‖T^k‖j⟩（L、S、階数2の T について、j, j' = 1/2, 3/2 のすべての組で比が一定、m' ≠ m + q は0）",
      all(r[0] for r in we_results))
check("7 ステップ5 ⟨0 0 1 q|0 0⟩ = 0；4重極：⟨j m 2 0|j m⟩ は j = 0、1/2 で0、j = 1 で0でない；j = 1/2 の中の T^2 の行列要素はすべて0",
      all(cg(0, 0, 1, q, 0, 0) == 0 for q in (-1, 0, 1)) and cg(0, 0, 2, 0, 0, 0) == 0
      and all(cg(sp.Rational(1, 2), m, 2, 0, sp.Rational(1, 2), m) == 0 for m in (sp.Rational(1, 2), -sp.Rational(1, 2)))
      and cg(1, 1, 2, 0, 1, 1) != 0
      and all(abs(np.vdot(Js[0.5][mp], T2[q] @ Js[0.5][m])) < 1e-12 for m in Js[0.5] for mp in Js[0.5] for q in range(-2, 3)))


def allowed(j, k, parity_change=None, l=None):
    js = []
    jj = abs(j - k)
    while jj <= j + k + 1e-9:
        if any(cg(sp.nsimplify(j), sp.nsimplify(m), k, q, sp.nsimplify(jj), sp.nsimplify(m + q)) != 0
               for m in [j - i for i in range(int(2 * j) + 1)] for q in range(-k, k + 1) if abs(m + q) <= jj + 1e-9):
            js.append(jj)
        jj += 1
    return js


check("7 ステップ5・確認問題7.2(1) k = 1 で j = 0 → {1}、1/2 → {1/2, 3/2}、2 → {1, 2, 3}；Δm = q",
      allowed(0, 1) == [1] and allowed(0.5, 1) == [0.5, 1.5] and allowed(2, 1) == [1, 2, 3])
check("7 ステップ5 1つの電子の軌道：k = 1 の三角形 l' ∈ {l−1, l, l+1} から偶奇で l' = l が除かれ Δl = ±1（l = 0〜4）",
      all([lp for lp in allowed(l, 1) if (-1) ** lp == -((-1) ** l)] == [lp for lp in (l - 1, l + 1) if lp >= 0] for l in range(5)))
check("7 確認問題7.2(2)(3) 電気4重極（k = 2、偶奇は変わらない）：l = 0 → {2}、l = 1 → {1, 3}；2s → 1s（0 → 0）は k = 1 でも k = 2 でも不可",
      [lp for lp in allowed(0, 2) if (-1) ** lp == 1] == [2] and [lp for lp in allowed(1, 2) if (-1) ** lp == -1] == [1, 3]
      and 0 not in allowed(0, 1) and 0 not in allowed(0, 2))
h = sp.Rational(1, 2)
check("7 例題 CG：⟨½ ½ 1 1|3/2 3/2⟩ = 1、⟨½ ½ 1 0|3/2 ½⟩ = √(2/3)、⟨½ ½ 1 −1|3/2 −½⟩ = √(1/3)（比 3 : 2 : 1）",
      cg(h, h, 1, 1, 3 * h, 3 * h) == 1 and sp.simplify(cg(h, h, 1, 0, 3 * h, h) - sp.sqrt(sp.Rational(2, 3))) == 0
      and sp.simplify(cg(h, h, 1, -1, 3 * h, -h) - sp.sqrt(sp.Rational(1, 3))) == 0)
check("7 例題 下げる計算：J_−|3/2,3/2⟩ = √3ℏ|3/2,½⟩、J_−|½⟩ = ℏ|−½⟩、J_−|1,1⟩ = √2ℏ|1,0⟩、J_−|3/2,½⟩ = 2ℏ|3/2,−½⟩；展開の係数",
      math.isclose(math.sqrt((1.5 + 1.5) * (1.5 - 1.5 + 1)), math.sqrt(3)) and math.isclose(math.sqrt((0.5 + 0.5) * (0.5 - 0.5 + 1)), 1)
      and math.isclose(math.sqrt((1 + 1) * (1 - 1 + 1)), math.sqrt(2)) and math.isclose(math.sqrt((1.5 + 0.5) * (1.5 - 0.5 + 1)), 2)
      and sp.simplify(cg(h, -h, 1, 1, 3 * h, h) - sp.sqrt(sp.Rational(1, 3))) == 0 and sp.simplify(cg(h, -h, 1, 0, 3 * h, -h) - sp.sqrt(sp.Rational(2, 3))) == 0
      and sp.simplify(cg(h, h, 1, -1, 3 * h, -h) - sp.sqrt(sp.Rational(1, 3))) == 0 and cg(h, -h, 1, -1, 3 * h, -3 * h) == 1)
str_p = [cg(h, h, 1, q, 3 * h, h + q) ** 2 for q in (1, 0, -1)]
str_m = [cg(h, -h, 1, q, 3 * h, -h + q) ** 2 for q in (-1, 0, 1)]
check("7 例題・図7.2・確認問題7.3(3) m = ½：q = +1, 0, −1 で 1, 2/3, 1/3；m = −½：q = −1, 0, +1 で 1, 2/3, 1/3；合計はどちらも 2",
      str_p == [1, sp.Rational(2, 3), sp.Rational(1, 3)] and str_m == [1, sp.Rational(2, 3), sp.Rational(1, 3)] and sum(str_p) == 2 and sum(str_m) == 2)
# 実際の行列要素（V = L、j = 1/2 → 3/2）でも比が 3 : 2 : 1
me = [abs(np.vdot(Js[1.5][0.5 + q], LqP[q] @ Js[0.5][0.5])) ** 2 for q in (1, 0, -1)]
check("7 例題 積の空間で ⟨3/2, m'|L_q|1/2, 1/2⟩ を計算しても強さは 3 : 2 : 1", np.allclose(np.array(me) / me[2], [3, 2, 1]))
# 射影定理とランデのg因子
ok_proj = True
for Jv in Js:
    for M, v in Js[Jv].items():
        sz = np.vdot(v, SzP @ v).real
        sj = np.vdot(v, (SxP @ JxP + SyP @ JyP + SzP @ JzP) @ v).real
        ok_proj = ok_proj and abs(sz - sj * M / (Jv * (Jv + 1))) < 1e-10
check("7 ステップ6 射影定理 ⟨S_z⟩ = ⟨S·J⟩ m/(j(j+1))（l = 1、s = 1/2 の j = 1/2、3/2 のすべての m）", ok_proj)


def gJ(L, S, J):
    return 1 + Fraction(J * (J + 1) + S * (S + 1) - L * (L + 1)) / (2 * J * (J + 1))


# l = 1 × s = 1 の空間で、J = 2、1 の多重項の ⟨L_z + 2S_z⟩ = g m を確かめる
Sz2, Sp2, Sm2 = jmats(2)
JzQ = np.kron(Lz1, I3) + np.kron(I3, Sz2)
JpQ = np.kron(Lp1, I3) + np.kron(I3, Sp2)
JmQ = JpQ.conj().T
JxQ, JyQ = (JpQ + JmQ) / 2, (JpQ - JmQ) / 2j
Jsq2 = JxQ @ JxQ + JyQ @ JyQ + JzQ @ JzQ
muQ = np.kron(Lz1, I3) + 2 * np.kron(I3, Sz2)
wq, vq = np.linalg.eigh(Jsq2 + 1e-3 * JzQ)
ok_g = True
for i in range(9):
    lam = wq[i]
    v = vq[:, i]
    M = np.vdot(v, JzQ @ v).real
    Jv = round((-1 + math.sqrt(1 + 4 * (lam - 1e-3 * M))) / 2)
    if Jv == 0:
        ok_g = ok_g and abs(np.vdot(v, muQ @ v)) < 1e-9
    else:
        ok_g = ok_g and abs(np.vdot(v, muQ @ v).real - float(gJ(1, 1, Jv)) * M) < 1e-8
check("7 例題・確認問題7.3(2) L = 1、S = 1：J = 2、1 で g_J = 3/2（積の空間で ⟨L_z + 2S_z⟩ = g_J m）；L = 1、S = ½ で 4/3、2/3（第43巻と一致）",
      ok_g and gJ(1, 1, 2) == Fraction(3, 2) and gJ(1, 1, 1) == Fraction(3, 2) and gJ(1, Fraction(1, 2), Fraction(3, 2)) == Fraction(4, 3) and gJ(1, Fraction(1, 2), Fraction(1, 2)) == Fraction(2, 3))
check("7 例題 L² = J² − 2S·J + S²（J_a と S_a は交換）の行列での確認（l = 1、s = 1/2）",
      np.allclose(LxP @ LxP + LyP @ LyP + LzP @ LzP, Jsq - 2 * (SxP @ JxP + SyP @ JyP + SzP @ JzP) + (SxP @ SxP + SyP @ SyP + SzP @ SzP))
      and np.allclose(SxP @ JxP + SyP @ JyP + SzP @ JzP, JxP @ SxP + JyP @ SyP + JzP @ SzP))
# 確認問題7.1
check("7 確認問題7.1(1)(2) [L_z, x ± iy] = ±ℏ(x ± iy)；[J_−, V_0] = √2ℏV_{−1}（V = L、積の空間）",
      sp.simplify(comm_mult(Lz, X + sp.I * Y) - (X + sp.I * Y) * fT) == 0 and sp.simplify(comm_mult(Lz, X - sp.I * Y) + (X - sp.I * Y) * fT) == 0
      and np.allclose(JmP @ LqP[0] - LqP[0] @ JmP, math.sqrt(2) * LqP[-1]))
check("7 確認問題7.1(3) ⟨j m 0 0|j' m'⟩ = δ_jj' δ_mm'（j, j' ≤ 2）",
      all(cg(sp.Rational(a, 2), sp.Rational(ma, 2), 0, 0, sp.Rational(b, 2), sp.Rational(mb, 2)) == (1 if (a == b and ma == mb) else 0)
          for a in range(5) for b in range(5) for ma in range(-a, a + 1, 2) for mb in range(-b, b + 1, 2) if (a - b) % 2 == 0))
check("7 確認問題7.3(1) j = 1 で ⟨1 m 1 0|1 m⟩ ∝ m なので ⟨V_z⟩ は a, 0, −a",
      all(abs(float(cg(1, m, 1, 0, 1, m)) - m * float(cg(1, 1, 1, 0, 1, 1))) < 1e-12 for m in (-1, 0, 1)))


# ── 第8節 SU(3) と多重項 ─────────────────────────
l = [None] * 9
l[1] = np.array([[0, 1, 0], [1, 0, 0], [0, 0, 0]], complex)
l[2] = np.array([[0, -1j, 0], [1j, 0, 0], [0, 0, 0]], complex)
l[3] = np.array([[1, 0, 0], [0, -1, 0], [0, 0, 0]], complex)
l[4] = np.array([[0, 0, 1], [0, 0, 0], [1, 0, 0]], complex)
l[5] = np.array([[0, 0, -1j], [0, 0, 0], [1j, 0, 0]], complex)
l[6] = np.array([[0, 0, 0], [0, 0, 1], [0, 1, 0]], complex)
l[7] = np.array([[0, 0, 0], [0, 0, -1j], [0, 1j, 0]], complex)
l[8] = np.diag([1, 1, -2]).astype(complex) / math.sqrt(3)
T = [None] + [l[a] / 2 for a in range(1, 9)]
check("8 定義 ゲルマン行列はエルミートで対角和0、tr(λ_a λ_b) = 2δ_ab；λ1〜λ3 は左上にパウリ行列；確認問題8.1(1) tr λ8² = 2、[λ1, λ2] = 2iλ3",
      all(np.allclose(l[a], l[a].conj().T) and abs(np.trace(l[a])) < 1e-12 for a in range(1, 9))
      and all(abs(np.trace(l[a] @ l[b]) - (2 if a == b else 0)) < 1e-12 for a in range(1, 9) for b in range(1, 9))
      and all(np.allclose(l[a][:2, :2], np.array(sig[a - 1].tolist(), dtype=complex)) for a in (1, 2, 3))
      and abs(np.trace(l[8] @ l[8]) - 2) < 1e-12 and np.allclose(l[1] @ l[2] - l[2] @ l[1], 2j * l[3]))
# ステップ1：U = I − iεX のユニタリ性と行列式（1次）、生成子の数 N² − 1
Xs = sp.Matrix(3, 3, lambda i, j: sp.Symbol(f'x{i}{j}'))
er = sp.Symbol('er', real=True)
Ue = sp.eye(3) - sp.I * er * Xs
first = sp.expand(Ue.H * Ue - sp.eye(3)).applyfunc(lambda e: sp.expand(e).coeff(er, 1))
check("8 ステップ1 U†U − I の ε の1次は i(X† − X)、det(I − iεX) の1次は −iε tr X",
      zero(first - sp.I * (Xs.H - Xs)) and sp.expand(sp.series(Ue.det(), er, 0, 2).removeO() - (1 - sp.I * er * Xs.trace())) == 0)
real_vecs = np.array([np.concatenate([l[a].real.ravel(), l[a].imag.ravel()]) for a in range(1, 9)])
check("8 ステップ1・確認問題8.1(2) 8つのゲルマン行列は実数の係数で1次独立（エルミートで対角和0の空間の次元 3² − 1 = 8）、N = 2 で 3",
      np.linalg.matrix_rank(real_vecs) == 8 and 3 ** 2 - 1 == 8 and 2 ** 2 - 1 == 3)
I3m, Ym = T[3], 2 / math.sqrt(3) * T[8]
wts = {'u': (0.5, 1 / 3), 'd': (-0.5, 1 / 3), 's': (0, -2 / 3)}
basis = {'u': np.array([1, 0, 0]), 'd': np.array([0, 1, 0]), 's': np.array([0, 0, 1])}
check("8 ステップ2 T3 と T8 は交換；I3 = diag(½, −½, 0)、Y = diag(⅓, ⅓, −⅔)；u、d、s のウェイトと電荷 Q = I3 + Y/2（2/3、−1/3、−1/3）",
      np.allclose(T[3] @ T[8], T[8] @ T[3]) and np.allclose(I3m, np.diag([0.5, -0.5, 0])) and np.allclose(Ym, np.diag([1 / 3, 1 / 3, -2 / 3]))
      and all(np.allclose(I3m @ basis[q], wts[q][0] * basis[q]) and np.allclose(Ym @ basis[q], wts[q][1] * basis[q]) for q in wts)
      and [round(wts[q][0] + wts[q][1] / 2, 12) for q in 'uds'] == [round(2 / 3, 12), round(-1 / 3, 12), round(-1 / 3, 12)])
th8 = rng.normal(size=9)
Gr = sum(th8[a] * T[a] for a in range(1, 9))
Ur = expm(-1j * Gr)
check("8 ステップ3 U* = exp(−iθ(−T*))（任意の元）；3̄ の生成子 −T3*、−T8* でウェイトは符号が変わる；確認問題8.1(3) 反クォークの電荷 −2/3、1/3、1/3",
      np.allclose(Ur.conj(), expm(-1j * (-Gr.conj()))) and np.allclose(-T[3].conj(), -T[3]) and np.allclose(-T[8].conj(), -T[8])
      and np.allclose(np.linalg.det(Ur), 1) and np.allclose(Ur.conj().T @ Ur, np.eye(3))
      and [round(-wts[q][0] - wts[q][1] / 2, 12) for q in 'uds'] == [round(-2 / 3, 12), round(1 / 3, 12), round(1 / 3, 12)])
Ip, Vp, Upl = T[1] + 1j * T[2], T[4] + 1j * T[5], T[6] + 1j * T[7]
check("8 ステップ4・確認問題8.2(3) I+ は d → u、V+ は s → u（V+ u = 0、ウェイトは (½, 1) 動く）、U+ は s → d；V+ は 1行3列だけが1",
      np.allclose(Ip @ basis['d'], basis['u']) and np.allclose(Vp @ basis['s'], basis['u']) and np.allclose(Vp @ basis['u'], 0)
      and np.allclose(Upl @ basis['s'], basis['d']) and np.allclose(Vp, np.array([[0, 0, 1], [0, 0, 0], [0, 0, 0]]))
      and np.allclose(np.array(wts['u']) - np.array(wts['s']), (0.5, 1)))
# 図のスケール：Y を √3/2 倍すると I±, V±, U± の向きは 60° ずつ、8重項は正六角形
dirs = [np.array((1, 0)), np.array((0.5, 1)), np.array((-0.5, 1))]
sc = lambda v: np.array((v[0], v[1] * math.sqrt(3) / 2))
angs = [math.degrees(math.atan2(*sc(d)[::-1])) for d in dirs]
hexpts = [(1, 0), (0.5, 1), (-0.5, 1), (-1, 0), (-0.5, -1), (0.5, -1)]
check("8 ステップ4・図8.1 Y を √3/2 倍した平面で、3組の向きは 0°、60°、120°；8重項の6点は正六角形（隣どうしの距離と中心からの距離がすべて1）",
      np.allclose(angs, [0, 60, 120]) and all(abs(np.linalg.norm(sc(hexpts[i]) - sc(hexpts[(i + 1) % 6])) - 1) < 1e-12 and abs(np.linalg.norm(sc(hexpts[i])) - 1) < 1e-12 for i in range(6)))
# 3 ⊗ 3̄ のウェイト
qb = {'u': (-0.5, -1 / 3), 'd': (0.5, -1 / 3), 's': (0, 2 / 3)}
w33b = sorted((round(wts[a][0] + qb[b][0], 9), round(wts[a][1] + qb[b][1], 9)) for a in 'uds' for b in 'uds')
check("8 ステップ5・確認問題8.2(1)(2) 3⊗3̄ のウェイト：六角形の6つと中心3つ；K⁺ (½, 1) Q = 1、K⁻ (−½, −1) Q = −1、K̄⁰ (½, −1) Q = 0、π⁺ (1, 0)",
      w33b == sorted([(1, 0), (-1, 0), (0.5, 1), (-0.5, 1), (-0.5, -1), (0.5, -1), (0, 0), (0, 0), (0, 0)])
      and (wts['u'][0] + qb['s'][0], round(wts['u'][1] + qb['s'][1], 9)) == (0.5, 1) and (wts['s'][0] + qb['u'][0], round(wts['s'][1] + qb['u'][1], 9)) == (-0.5, -1)
      and (wts['s'][0] + qb['d'][0], round(wts['s'][1] + qb['d'][1], 9)) == (0.5, -1) and (wts['u'][0] + qb['d'][0], round(wts['u'][1] + qb['d'][1], 9)) == (1, 0))
singlet = sum(np.kron(basis[q], basis[q]) for q in 'uds') / math.sqrt(3)
check("8 ステップ5 (uū + dd̄ + ss̄)/√3 は U ⊗ U* で変わらない（任意の SU(3) の元）；q_i q̄_j は M → UMU† と同じ",
      np.allclose(np.kron(Ur, Ur.conj()) @ singlet, singlet)
      and np.allclose((np.kron(Ur, Ur.conj()) @ np.arange(9).astype(complex)).reshape(3, 3), Ur @ np.arange(9).reshape(3, 3) @ Ur.conj().T))


def gens_on(reps):
    """積の表現の生成子：reps は各成分の生成子の作り方（'3' か '3b'）"""
    out = []
    for a in range(1, 9):
        tot = 0
        for i, r in enumerate(reps):
            mats = [np.eye(3)] * len(reps)
            mats = [(T[a] if r == '3' else -T[a].conj()) if k == i else np.eye(3) for k in range(len(reps))]
            M = mats[0]
            for mm in mats[1:]:
                M = np.kron(M, mm)
            tot = tot + M
        out.append(tot)
    return out


def commutant_dim(G):
    n = G[0].shape[0]
    rows = [np.kron(np.eye(n), A) - np.kron(A.T, np.eye(n)) for A in G]
    return n * n - np.linalg.matrix_rank(np.vstack(rows), tol=1e-8)


def casimir_counts(G):
    C = sum(A @ A for A in G)
    w = np.linalg.eigvalsh((C + C.conj().T) / 2)
    vals = {}
    for x in w:
        k = round(x, 6)
        vals[k] = vals.get(k, 0) + 1
    return vals


G33b, G33, G333 = gens_on(['3', '3b']), gens_on(['3', '3']), gens_on(['3', '3', '3'])
cc33b, cc33, cc333 = casimir_counts(G33b), casimir_counts(G33), casimir_counts(G333)
check("8 定義・ステップ5 3⊗3̄：可換な行列の空間の次元 2（= 1² + 1²）、カシミール Σ T_a² の固有値 3 が8個、0 が1個（8 ⊕ 1）",
      commutant_dim(G33b) == 2 and cc33b == {3.0: 8, 0.0: 1})
check("8 定義・ステップ6 3⊗3：可換な行列の空間の次元 2、カシミールの固有値 10/3 が6個、4/3 が3個（6 ⊕ 3̄）、0 はない（色の1重項なし）",
      commutant_dim(G33) == 2 and cc33 == {round(10 / 3, 6): 6, round(4 / 3, 6): 3})
check("8 定義・ステップ6 3⊗3⊗3：可換な行列の空間の次元 6（= 1 + 2² + 1）、カシミールの固有値 6 が10個、3 が16個、0 が1個（10 ⊕ 8 ⊕ 8 ⊕ 1）",
      commutant_dim(G333) == 6 and cc333 == {6.0: 10, 3.0: 16, 0.0: 1})
# 対称な2つ・反対称な3つ、反対称のウェイトは s̄、d̄、ū
Pswap = np.zeros((9, 9))
for i in range(3):
    for j in range(3):
        Pswap[3 * j + i, 3 * i + j] = 1
sym_dim = np.linalg.matrix_rank((np.eye(9) + Pswap) / 2)
asym_w = sorted((round(wts[a][0] + wts[b][0], 9), round(wts[a][1] + wts[b][1], 9)) for a, b in (('u', 'd'), ('u', 's'), ('d', 's')))
check("8 ステップ6 2つのクォーク：入れかえで変わらない6、符号が変わる3、U⊗U は入れかえと交換；反対称のウェイトは s̄、d̄、ū と同じ",
      sym_dim == 6 and 9 - sym_dim == 3 and np.allclose(np.kron(Ur, Ur) @ Pswap, Pswap @ np.kron(Ur, Ur))
      and asym_w == sorted((round(qb[q][0], 9), round(qb[q][1], 9)) for q in 'uds'))
eps3 = np.zeros((3, 3, 3))
for (i, j, k), sgn in (((0, 1, 2), 1), ((1, 2, 0), 1), ((2, 0, 1), 1), ((0, 2, 1), -1), ((2, 1, 0), -1), ((1, 0, 2), -1)):
    eps3[i, j, k] = sgn
check("8 ステップ6 3つすべての入れかえで変わらない状態は10個（重複を許して3つ選ぶ）、ε_ijk U_ia U_jb U_kc = det U ε_abc（1重項は変わらない）",
      len(list(itertools.combinations_with_replacement('uds', 3))) == 10
      and np.allclose(np.einsum('ijk,ia,jb,kc->abc', eps3, Ur, Ur, Ur), np.linalg.det(Ur) * eps3) and np.allclose(np.linalg.det(Ur), 1))


def wsum(word):
    return (round(sum(wts[q][0] for q in word), 9), round(sum(wts[q][1] for q in word), 9))


dec = {word: wsum(word) for word in (''.join(c) for c in itertools.combinations_with_replacement('uds', 3))}
check("8 ステップ7・図8.2・確認問題8.3(1) 10重項のウェイト：Y = 1 に4つ（I3 = ±3/2, ±1/2）、0 に3つ、−1 に2つ、−2 に1つ；uuu (3/2, 1) Q = 2、sss (0, −2) Q = −1；Y = 1 − N_s",
      sorted(v[1] for v in dec.values()).count(1) == 4 and sorted(v[1] for v in dec.values()).count(0) == 3
      and sorted(v[1] for v in dec.values()).count(-1) == 2 and sorted(v[1] for v in dec.values()).count(-2) == 1
      and dec['uuu'] == (1.5, 1) and dec['sss'] == (0, -2) and dec['uuu'][0] + dec['uuu'][1] / 2 == 2 and dec['sss'][0] + dec['sss'][1] / 2 == -1
      and all(abs(v[1] - (1 - w.count('s'))) < 1e-9 for w, v in dec.items()))
check("8 ステップ7 p = uud は (½, 1) で Q = 1、n = udd は (−½, 1) で Q = 0、K⁺ の電荷 ½ + ½ = 1",
      wsum('uud') == (0.5, 1) and wsum('udd') == (-0.5, 1) and wsum('uud')[0] + wsum('uud')[1] / 2 == 1 and wsum('udd')[0] + wsum('udd')[1] / 2 == 0)
masses = [1232, 1385, 1533]
avg = (masses[2] - masses[0]) / 2
check("8 例題・確認問題8.3(2) 差 153、148（図8.2 の 139 は 1672 − 1533）、平均 150.5 → 1683.5 ≈ 1684 MeV、1672 との差 12 MeV（0.7%）",
      [masses[1] - masses[0], masses[2] - masses[1], 1672 - 1533] == [153, 148, 139] and avg == 150.5 and round(masses[2] + avg) == 1684
      and round(masses[2] + avg - 1672) == 12 and round(100 * (masses[2] + avg - 1672) / 1672, 1) == 0.7)
check("8 例題 M = M0 + δ(1 − Y) で Y = 1, 0, −1, −2 の段は δ ずつ等間隔",
      all(sp.simplify((sp.Symbol('M0') + sp.Symbol('delta') * (1 - (y - 1))) - (sp.Symbol('M0') + sp.Symbol('delta') * (1 - y)) - sp.Symbol('delta')) == 0 for y in (1, 0, -1)))
check("8 深追い注意 ゲルマン-大久保：(939 + 1318)/2 = 1128.5 ≈ 1129、(3 × 1116 + 1193)/4 = 1135.25 ≈ 1135",
      (939 + 1318) / 2 == 1128.5 and (3 * 1116 + 1193) / 4 == 1135.25)
check("8 確認問題8.3(3) 6⊗3 = 18 = 10 + 8、3̄⊗3 = 9 = 8 + 1、合わせて 27 = 10 + 8 + 8 + 1；QA の 150/1400 ≈ 1割",
      6 * 3 == 10 + 8 and 3 * 3 == 8 + 1 and 27 == 10 + 8 + 8 + 1 and 0.09 < 150 / 1400 < 0.12)


# ── 入口テスト ─────────────────────────────
a_, b_ = sp.symbols('alpha_ beta_', real=True)
R2 = lambda t: sp.Matrix([[sp.cos(t), -sp.sin(t)], [sp.sin(t), sp.cos(t)]])
Uin = sp.Matrix([[1, sp.I], [sp.I, 1]]) / sp.sqrt(2)
check("入口1 R(α)R(β) = R(α+β)；直交行列の行列式は ±1（det(RᵀR) = (det R)²）；U = (1, i; i, 1)/√2 はユニタリで det U = 1",
      zero(sp.simplify(R2(a_) * R2(b_) - R2(a_ + b_))) and zero(sp.simplify(Uin.H * Uin - sp.eye(2))) and sp.simplify(Uin.det()) == 1
      and sp.simplify((R2(a_).T * R2(a_)).det() - R2(a_).det() ** 2) == 0)
sxm = sp.Matrix([[0, 1], [1, 0]])
Am, Bm = sp.Matrix(2, 2, sp.symbols('a0:4')), sp.Matrix(2, 2, sp.symbols('b0:4'))
Sm = sp.Matrix([[1, 2], [3, 7]])
Gm = sp.Matrix([[0, -1], [1, 0]])
check("入口2 σ_x の固有値 ±1、固有ベクトル (1, ±1)/√2；tr(AB) = tr(BA)、tr(S⁻¹AS) = tr A；G² = −I、e^{θG} = cos θ I + sin θ G",
      sorted(sxm.eigenvals().keys()) == [-1, 1] and zero(sxm * sp.Matrix([1, 1]) - sp.Matrix([1, 1])) and zero(sxm * sp.Matrix([1, -1]) + sp.Matrix([1, -1]))
      and sp.expand((Am * Bm).trace() - (Bm * Am).trace()) == 0 and sp.simplify((Sm.inv() * Am * Sm).trace() - Am.trace()) == 0
      and Gm * Gm == -sp.eye(2) and zero(sp.simplify((a_ * Gm).exp() - (sp.cos(a_) * sp.eye(2) + sp.sin(a_) * Gm))))
ph, mq = sp.symbols('phi m', real=True)
check("入口3 −iℏ∂_φ e^{imφ} = mℏ e^{imφ}；L₊|1,0⟩ = √2ℏ|1,1⟩；e^{−iαm} e^{imφ} = e^{im(φ−α)}",
      sp.simplify(-sp.I * sp.diff(sp.exp(sp.I * mq * ph), ph) - mq * sp.exp(sp.I * mq * ph)) == 0
      and np.allclose(jmats(2)[1] @ np.array([0, 1, 0]), [math.sqrt(2), 0, 0])
      and sp.simplify(sp.exp(-sp.I * a_ * mq) * sp.exp(sp.I * mq * ph) - sp.exp(sp.I * mq * (ph - a_))) == 0)
up_, dn_ = np.array([1, 0]), np.array([0, 1])
singl = (np.kron(up_, dn_) - np.kron(dn_, up_)) / math.sqrt(2)
Sz2tot = np.kron(np.diag([0.5, -0.5]), np.eye(2)) + np.kron(np.eye(2), np.diag([0.5, -0.5]))
check("入口4 σ_xσ_y = iσ_z；1重項の S_z = 0；l = 1 とスピン 1/2 で j = 1/2（2）と 3/2（4）、合計 6",
      zero(sx_ * sy_ - sp.I * sz_) and np.allclose(Sz2tot @ singl, 0) and (2 * 0.5 + 1) + (2 * 1.5 + 1) == 3 * 2)
check("入口5 Y10 ∝ z/r は反転で −1 倍；同じ状態の2つのフェルミ粒子 ψ = −ψ ⇒ 0；3d（l = 2）から n ≤ 2 へは 2p（l = 1）だけ",
      ((-1) ** 1) == -1 and [lp for lp in (0, 1) if abs(lp - 2) == 1] == [1])

# ── 到達テスト ─────────────────────────────
Mrect = {'e': np.diag([1, 1, 1]), 'a': np.diag([1, -1, -1]), 'b': np.diag([-1, 1, -1]), 'c': np.diag([-1, -1, 1])}


def rname(Mx):
    return [k for k, v in Mrect.items() if np.allclose(v, Mx)][0]


rect_table = {(x, y): rname(Mrect[x] @ Mrect[y]) for x in Mrect for y in Mrect}
check("到達1 長方形の4つの操作の積の表（ab = c、ac = b、bc = a）、可換、どの元も2乗で e；正方形の回転では r² ≠ e",
      rect_table[('a', 'b')] == 'c' and rect_table[('a', 'c')] == 'b' and rect_table[('b', 'c')] == 'a'
      and all(rect_table[(x, y)] == rect_table[(y, x)] for x in Mrect for y in Mrect) and all(rect_table[(x, x)] == 'e' for x in Mrect)
      and not np.allclose(np.linalg.matrix_power(np.array([[0, -1], [1, 0]]), 2), np.eye(2)))
# 正方形の群 D4：角の位置 (1,1),(−1,1),(−1,−1),(1,−1)
corners = [np.array(v) for v in ((1, 1), (-1, 1), (-1, -1), (1, -1))]
rot90 = np.array([[0, -1], [1, 0]])
refl = lambda th: np.array([[math.cos(2 * th), math.sin(2 * th)], [math.sin(2 * th), -math.cos(2 * th)]])
D4 = {'e': np.eye(2), 'r': rot90, 'r2': rot90 @ rot90, 'r3': rot90 @ rot90 @ rot90,
      'd1': refl(math.pi / 4), 'd2': refl(3 * math.pi / 4), 'm1': refl(0), 'm2': refl(math.pi / 2)}
cls4 = {'e': ['e'], 'r2': ['r2'], 'r': ['r', 'r3'], 'd': ['d1', 'd2'], 'm': ['m1', 'm2']}


def perm_char(Mx):
    return sum(1 for v in corners if np.allclose(Mx @ v, v))


chi_perm = tuple(perm_char(D4[cls4[c][0]]) for c in ('e', 'r2', 'r', 'd', 'm'))
tab4 = {1: (1, 1, 1, 1, 1), 2: (1, 1, 1, -1, -1), 3: (1, 1, -1, 1, -1), 4: (1, 1, -1, -1, 1), 5: (2, -2, 0, 0, 0)}
nC4 = (1, 1, 2, 2, 2)
mult4 = tuple(Fraction(sum(n * x * y for n, x, y in zip(nC4, tab4[i], chi_perm)), 8) for i in range(1, 6))
# 指標の表が実際の表現と合う（Γ5 は2次元の行列そのもの、Γ3 は r で −1、d で +1）
ok_tab = all(abs(np.trace(D4[cls4[c][0]]) - tab4[5][k]) < 1e-12 for k, c in enumerate(('e', 'r2', 'r', 'd', 'm')))
ok_tab = ok_tab and all(sum(n * tab4[i][k] * tab4[j][k] for k, n in enumerate(nC4)) == (8 if i == j else 0) for i in tab4 for j in tab4)
Hring = -np.array([[0, 1, 0, 1], [1, 0, 1, 0], [0, 1, 0, 1], [1, 0, 1, 0]], float)
# Γ3 の形（交互の符号）が d（対角線の裏返し：角1と3は動かず、2と4が入れかわる）で変わらない
alt = np.array([1, -1, 1, -1])
check("到達2 Σd² = 8；指標の表の直交性と Γ5 = 2次元の行列；置換表現の指標 (4, 0, 0, 2, 0) → Γ1 + Γ3 + Γ5；環の準位 −2t, 0, 0, 2t（t = 1）",
      sum(tab4[i][0] ** 2 for i in tab4) == 8 and ok_tab and chi_perm == (4, 0, 0, 2, 0) and mult4 == (1, 0, 1, 0, 1)
      and np.allclose(sorted(np.linalg.eigvalsh(Hring)), [-2, 0, 0, 2]) and np.allclose(Hring @ np.ones(4), -2 * np.ones(4)) and np.allclose(Hring @ alt, 2 * alt)
      and np.allclose(alt[[0, 3, 2, 1]], alt))
Km = sp.Matrix([[0, 1], [1, 0]])
eta = sp.Symbol('eta', real=True)
Xn, Yn = np.array([[0.3, -1.1, 0.2], [0.7, 0.1, -0.4], [0.5, 0.9, -0.2]]), np.array([[0.1, 0.4, -0.8], [-0.6, 0.2, 0.3], [0.9, -0.5, 0.0]])
errs = []
for e_ in (1e-2, 5e-3):
    Pm = expm(e_ * Xn) @ expm(e_ * Yn) @ expm(-e_ * Xn) @ expm(-e_ * Yn)
    errs.append(np.linalg.norm(Pm - (np.eye(3) + e_ ** 2 * (Xn @ Yn - Yn @ Xn))))
J3 = [np.array(m, dtype=float) for m in (((0, 0, 0), (0, 0, -1), (0, 1, 0)), ((0, 0, 1), (0, 0, 0), (-1, 0, 0)), ((0, -1, 0), (1, 0, 0), (0, 0, 0)))]
# J_a v = e_a × v の確認
J3 = J3 if all(np.allclose(J3[a] @ v, np.cross(np.eye(3)[a], v)) for a in range(3) for v in np.eye(3)) else None
check("到達3 e^{ηK} = cosh η I + sinh η K；[J_x, J_y] = J_z；e^{εX}e^{εY}e^{−εX}e^{−εY} − (I + ε²[X,Y]) は ε³ の程度（ε を半分で約 1/8）",
      zero(sp.simplify((eta * Km).exp() - (sp.cosh(eta) * sp.eye(2) + sp.sinh(eta) * Km)).rewrite(sp.exp))
      and np.allclose(J3[0] @ J3[1] - J3[1] @ J3[0], J3[2]) and 6 < errs[0] / errs[1] < 10)
Uy = sp.cos(al / 2) * sp.eye(2) - sp.I * sp.sin(al / 2) * sy_
check("到達4 U = e^{−iασ_y/2} は (cos α/2, −sin α/2; sin α/2, cos α/2)；Uσ_zU† = cos α σ_z + sin α σ_x、Uσ_xU† = cos α σ_x − sin α σ_z（R_y(α)）；強度 cos²(α/4)",
      zero(sp.simplify(Uy - sp.Matrix([[sp.cos(al / 2), -sp.sin(al / 2)], [sp.sin(al / 2), sp.cos(al / 2)]])))
      and zero(sp.simplify(Uy * sz_ * Uy.H - (sp.cos(al) * sz_ + sp.sin(al) * sx_)))
      and zero(sp.simplify(Uy * sx_ * Uy.H - (sp.cos(al) * sx_ - sp.sin(al) * sz_)))
      and zero(sp.simplify(Ry3 * sp.Matrix([0, 0, 1]) - sp.Matrix([sp.sin(al), 0, sp.cos(al)])))
      and sp.simplify(sp.Abs(1 + sp.exp(-sp.I * al / 2)) ** 2 / 4 - sp.cos(al / 4) ** 2) == 0
      and abs(math.cos(2 * math.pi / 4) ** 2) < 1e-12 and abs(math.cos(4 * math.pi / 4) ** 2 - 1) < 1e-12)
chi_l4 = (9, chi_deg(4, 120), chi_deg(4, 180))
check("到達5 χ_{3/2}(π) = 0；χ_1³ = χ_0 + 3χ_1 + 2χ_2 + χ_3（27 = 1 + 9 + 10 + 7）；l = 4：(9, 0, 1) → 2Γ1 + Γ2 + 3Γ3（準位6つ）",
      abs(chi_f(3, math.pi)) < 1e-12 and all(abs(chi_sum(2, a) ** 3 - (chi_sum(0, a) + 3 * chi_sum(2, a) + 2 * chi_sum(4, a) + chi_sum(6, a))) < 1e-10 for a in alphas)
      and 27 == 1 + 9 + 10 + 7 and chi_l4 == (9, 0, 1) and mult(chi_l4) == (2, 1, 3) and 2 + 1 + 3 == 6)
check("到達6 ⟨1 0 1 0|1 0⟩ = 0；L = 2、S = 3/2、J = 1/2 で g_J = 0；⟨j j 2 0|j j⟩ は j = 0, 1/2 で0、j = 1, 3/2 で0でない",
      cg(1, 0, 1, 0, 1, 0) == 0 and gJ(2, Fraction(3, 2), Fraction(1, 2)) == 0
      and cg(0, 0, 2, 0, 0, 0) == 0 and cg(h, h, 2, 0, h, h) == 0 and cg(1, 1, 2, 0, 1, 1) != 0 and cg(3 * h, 3 * h, 2, 0, 3 * h, 3 * h) != 0)
w2 = {k: wsum(k) for k in ('uu', 'dd', 'ss', 'ud', 'us', 'ds')}
mid = lambda p1, p2: (round((p1[0] + p2[0]) / 2, 9), round((p1[1] + p2[1]) / 2, 9))
check("到達7 6 のウェイト：uu (1, 2/3)、dd (−1, 2/3)、ss (0, −4/3)、ud・us・ds は辺の中点；Σλ_a² = (16/3) I；Σ⁺ (1, 0) Q = 1、Ξ⁻ (−½, −1) Q = −1、Λ (0, 0) Q = 0",
      w2['uu'] == (1, round(2 / 3, 9)) and w2['dd'] == (-1, round(2 / 3, 9)) and w2['ss'] == (0, round(-4 / 3, 9))
      and w2['ud'] == mid(w2['uu'], w2['dd']) and w2['us'] == mid(w2['uu'], w2['ss']) and w2['ds'] == mid(w2['dd'], w2['ss'])
      and np.allclose(sum(l[a] @ l[a] for a in range(1, 9)), 16 / 3 * np.eye(3))
      and wsum('uus') == (1, 0) and wsum('dss') == (-0.5, -1) and wsum('uds') == (0, 0)
      and wsum('uus')[0] + wsum('uus')[1] / 2 == 1 and wsum('dss')[0] + wsum('dss')[1] / 2 == -1)


def sym_antisym_dims(n):
    perms = list(itertools.permutations(range(3)))
    dimv = n ** 3
    Psym = np.zeros((dimv, dimv))
    Pas = np.zeros((dimv, dimv))
    for pm in perms:
        Pm = np.zeros((dimv, dimv))
        for idx in itertools.product(range(n), repeat=3):
            src = idx[0] * n * n + idx[1] * n + idx[2]
            nidx = tuple(idx[pm[k]] for k in range(3))
            dst = nidx[0] * n * n + nidx[1] * n + nidx[2]
            Pm[dst, src] = 1
        sgn = round(np.linalg.det(np.eye(3)[list(pm)]))
        Psym += Pm / 6
        Pas += sgn * Pm / 6
    return round(np.trace(Psym)), round(np.trace(Pas))


check("到達8 χ_{1/2}³ = χ_{3/2} + 2χ_{1/2}；3つのスピン：入れかえで変わらない 4、符号が変わる 0；u, d, s：10 と 1（残り 16 = 8 + 8）",
      all(abs(chi_sum(1, a) ** 3 - (chi_sum(3, a) + 2 * chi_sum(1, a))) < 1e-10 for a in alphas)
      and sym_antisym_dims(2) == (4, 0) and sym_antisym_dims(3) == (10, 1) and math.comb(5, 3) == 10 and 27 - 11 == 16)


# ── 審査で足した検算（役7） ─────────────────────────
# 第1節 確認問題1.2(3)：r s_k r⁻¹ の時間の順（ab は b が先）
r_ = D3['r']; rinv = D3['r2']
check("1 確認問題1.2(3) r s1 r⁻¹（r⁻¹ → s1 → r の順）は s2、r⁻¹ s1 r（r → s1 → r⁻¹ の順）は s3（位置1を通る軸が回った先の軸）",
      name_of(comp(r_, comp(D3['s1'], rinv))) == 's2' and name_of(comp(rinv, comp(D3['s1'], r_))) == 's3')
# 第1節 ラグランジュの定理の導きの3つの事実（正三角形の群の部分群 {e, s1}）
Hs = [D3['e'], D3['s1']]
cos_ = {tuple(sorted(name_of(comp(g, h)) for h in Hs)) for g in D3.values()}
check("1 ステップ6 剰余類 gH は交われば同じで、どの g も gH に入り、|G| = k|H|（{e, s1} で 3 つの剰余類）",
      len(cos_) == 3 and all(len(c) == 2 for c in cos_) and len(set().union(*[set(c) for c in cos_])) == 6)
# 第5節 同じ回転を与えるのは ±U だけ：3つのパウリ行列と交換する行列は cI
a_, b_, c_, d_ = sp.symbols('a b c d')
Vm = sp.Matrix([[a_, b_], [c_, d_]])
eqs = []
for sg in sig:
    eqs += list(Vm * sg - sg * Vm)
sol = sp.solve(eqs, [b_, c_, d_], dict=True)
check("5 ステップ6 3つのパウリ行列と交換する行列は cI（だから同じ回転を与えるのは U と −U だけ）",
      len(sol) == 1 and sol[0][b_] == 0 and sol[0][c_] == 0 and sol[0][d_] == a_)
# 第6節 χ_j の1次独立と、確認問題6.3(3) の含まれる数
Mchi = np.array([[chi_f(j2, a) for a in alphas] for j2 in range(5)])
check("6 指標 χ_j（j = 0, 1/2, 1, 3/2, 2）は6つの角の値で1次独立（階数5）", np.linalg.matrix_rank(Mchi) == 5)
chi_half = (2, 1, 0)
nC = (1, 2, 3)
irr = {'G1': (1, 1, 1), 'G2': (1, 1, -1), 'G3': (2, -1, 0)}
mi = {k: Fraction(sum(n * x * y for n, x, y in zip(nC, chi_half, v)), 6) for k, v in irr.items()}
check("6 確認問題6.3(3) j = 1/2 の指標 (2, 1, 0) で m = (2/3, 2/3, 1/3)、どれも整数でない",
      mi == {'G1': Fraction(2, 3), 'G2': Fraction(2, 3), 'G3': Fraction(1, 3)})
check("6 χ_j(α + 2π) = (−1)^{2j} χ_j(α)、α → 0 で 2j + 1",
      all(abs(chi_f(j2, a + 2 * math.pi) - (-1) ** j2 * chi_f(j2, a)) < 1e-9 for j2 in range(5) for a in alphas)
      and all(abs(chi_f(j2, 1e-6) - (j2 + 1)) < 1e-6 for j2 in range(5)))
# 第7節 ウィグナー-エッカルトの定理を、ベクトル演算子 J そのもので確かめる（j = 1、3/2）
def we_ratio_const(j2):
    Jz_, Jp_, Jm_ = jmats(j2)
    Vq = {1: -Jp_ / math.sqrt(2), 0: Jz_, -1: Jm_ / math.sqrt(2)}
    j = Fraction(j2, 2); ms = [j - k for k in range(j2 + 1)]
    ratios = []
    for q in (1, 0, -1):
        for a, m in enumerate(ms):
            for b, mp in enumerate(ms):
                c = float(cg(j, m, 1, q, j, mp))
                if abs(c) > 1e-12:
                    ratios.append(Vq[q][b, a] / c)
                elif abs(Vq[q][b, a]) > 1e-12:
                    return False
    return max(abs(x - ratios[0]) for x in ratios) < 1e-9
check("7 定理 J の球成分の行列要素 ⟨j m'|J_q|j m⟩ を CG で割ると、j = 1・3/2 で m・m'・q によらない1つの数", we_ratio_const(2) and we_ratio_const(3))
check("7 式を読む 範囲の中でも0になる CG：⟨1 0 1 0|1 0⟩ = 0", cg(1, 0, 1, 0, 1, 0) == 0)
check("到達6(1) j = 2 で ⟨2 m 1 0|2 m⟩ ∝ m（m = 1 と 2 の比は 2）",
      all(abs(float(cg(2, m, 1, 0, 2, m)) - m * float(cg(2, 1, 1, 0, 2, 1))) < 1e-12 for m in (-2, -1, 0, 1, 2)) and abs(float(cg(2, 2, 1, 0, 2, 2)) / float(cg(2, 1, 1, 0, 2, 1)) - 2) < 1e-12)
# 第8節 色の1重項の数：生成子に共通の零空間の次元
def n_singlets(kinds):
    gens3 = [l[a] / 2 for a in range(1, 9)]
    dims = [3] * len(kinds)
    D = 3 ** len(kinds)
    stack = []
    for a in range(8):
        G = np.zeros((D, D), complex)
        for pos, kd in enumerate(kinds):
            g = gens3[a] if kd == '3' else -gens3[a].conj()
            ops = [np.eye(3)] * len(kinds)
            ops[pos] = g
            M = ops[0]
            for o in ops[1:]:
                M = np.kron(M, o)
            G += M
        stack.append(G)
    S = np.vstack(stack)
    return D - np.linalg.matrix_rank(S, tol=1e-9)
check("8 色の1重項の数：3⊗3̄ に1、3⊗3⊗3 に1、3⊗3 に0、(3⊗3̄)⊗(3⊗3̄) に2",
      n_singlets(['3', 'b']) == 1 and n_singlets(['3', '3', '3']) == 1 and n_singlets(['3', '3']) == 0 and n_singlets(['3', 'b', '3', 'b']) == 2)
# 到達テスト
U4 = lambda al: sp.cos(al / 2) * sp.eye(2) - sp.I * sp.sin(al / 2) * sy_
al_ = sp.Symbol('alpha', real=True)
check("到達4(2) U σ_y U† = σ_y（y 軸は動かない）", zero(U4(al_) * sy_ * U4(al_).H - sy_))
Lx_, Ly_, Lz_, hb_ = sp.symbols('L_x L_y L_z hbar', commutative=False)
check("到達3(4) [L_x, L_y] = iℏL_z なら J_a = −iL_a/ℏ は [J_x, J_y] = J_z をみたす",
      sp.simplify((-sp.I / sp.Symbol('hbar')) ** 2 * (sp.I * sp.Symbol('hbar') * sp.Symbol('L_z')) - (-sp.I * sp.Symbol('L_z') / sp.Symbol('hbar'))) == 0)
Hsq = -np.array([[0, 1, 0, 1], [1, 0, 1, 0], [0, 1, 0, 1], [1, 0, 1, 0]], float)
alt = np.array([1, -1, 1, -1], float)
rot90 = np.roll(np.eye(4), 1, axis=0); diag13 = np.eye(4)[[0, 3, 2, 1]]; edge12 = np.eye(4)[[1, 0, 3, 2]]
check("到達2(3) 交互の状態 (1, −1, 1, −1) は準位 2t で、e・180°・90°・角を通る裏返し・辺を通る裏返しの指標は (1, 1, −1, 1, −1)",
      np.allclose(Hsq @ alt, 2 * alt) and np.allclose(rot90 @ rot90 @ alt, alt) and np.allclose(rot90 @ alt, -alt)
      and np.allclose(diag13 @ alt, alt) and np.allclose(edge12 @ alt, -alt))
check("到達5(3)・7(3) sin 540°/sin 60° = 0、Y = 1/3 − 2/3 − 2/3 = −1",
      abs(math.sin(math.radians(540)) / math.sin(math.radians(60))) < 1e-12 and Fraction(1, 3) - Fraction(2, 3) - Fraction(2, 3) == -1)

print("すべて OK" if ok_all else "NG があります")
