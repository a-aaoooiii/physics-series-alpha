#!/usr/bin/env python3
"""読み物 第62巻「量子情報」の検算。本文の式と数値、図の曲線のもとの式と図に書いた数を、行列の計算で確かめる。
図の式は readers/r62/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r62/checks/check_r62.py   （各行が OK なら合格）"""
import itertools
import math
import pathlib
import re
import sys
from fractions import Fraction as Fr

import numpy as np

ng = 0


def check(name, cond):
    global ng
    if not bool(cond):
        ng += 1
    print(("OK  " if cond else "NG  ") + name)


def near(a, b, tol=1e-9):
    return bool(np.all(np.abs(np.asarray(a) - np.asarray(b)) <= tol))


HERE = pathlib.Path(__file__).resolve().parent.parent
SRC = {f.stem: f.read_text() for f in HERE.glob("*.typ")}
I2 = np.eye(2, dtype=complex)
X = np.array([[0, 1], [1, 0]], complex)
Y = np.array([[0, -1j], [1j, 0]], complex)
Z = np.diag([1, -1]).astype(complex)
H = (X + Z) / math.sqrt(2)
k0, k1 = np.array([1, 0], complex), np.array([0, 1], complex)
kp, km = (k0 + k1) / math.sqrt(2), (k0 - k1) / math.sqrt(2)
rng = np.random.default_rng(62)


def kron(*a):
    r = a[0]
    for x in a[1:]:
        r = np.kron(r, x)
    return r


def dm(v):
    return np.outer(v, v.conj())


def rnd():
    v = rng.normal(size=2) + 1j * rng.normal(size=2)
    return v / np.linalg.norm(v)


def bloch(rho):
    return np.array([np.trace(rho @ P).real for P in (X, Y, Z)])


def same(a, b, tol=1e-9):
    """全体の位相を除いて同じ状態"""
    return near(abs(np.vdot(a, b)), np.linalg.norm(a) * np.linalg.norm(b), tol)


def unit():
    v = rng.normal(size=3)
    return v / np.linalg.norm(v)


def dot(n):
    return n[0] * X + n[1] * Y + n[2] * Z


def ptrace(rho, keep, n):
    rho = rho.reshape([2] * (2 * n))
    for cnt, j in enumerate(sorted((j for j in range(n) if j not in keep), reverse=True)):
        rho = np.trace(rho, axis1=j, axis2=j + n - cnt)
    d = 2 ** len(keep)
    return rho.reshape(d, d)


def ent(rho):
    w = np.linalg.eigvalsh(rho)
    return float(-sum(x * math.log(x) for x in w if x > 1e-14))


CN = np.eye(4, dtype=complex)[[0, 1, 3, 2]]
b00, b01, b10, b11 = kron(k0, k0), kron(k0, k1), kron(k1, k0), kron(k1, k1)
r2 = math.sqrt(2)
Phip, Phim, Psip, Psim = (b00 + b11) / r2, (b00 - b11) / r2, (b01 + b10) / r2, (b01 - b10) / r2
BELL = (Phip, Phim, Psip, Psim)
ln2 = math.log(2)

# ── はじめに・おわりに ─────────────────────────────────
tags = sorted(int(n) for n in re.findall(r"tag\(\([^\n]*\),\s*(\d)\)", SRC["figs"]))
chs = sorted(int(m[1]) for m in (re.fullmatch(r"ch(\d+)", s) for s in SRC) if m)
check(f"見取り図：章の番号の丸 {tags} が、章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5, 6])
check("はじめに「本編の11の節」：章の札の節を合わせると 1〜11", sorted(int(s) for c in chs for s in re.findall(r"62-(\d+)", re.search(r'secs: "([^"]+)"', SRC[f"ch{c}"])[1])) == list(range(1, 12)))
check("この巻のことばは21語", len(re.findall(r'"62-\d+"\)', SRC["words"])) == 21)

# ── 第1章 ─────────────────────────────────────────
v = rnd()
check("第1章 |α|² + |β|² = 1（大きさ1の状態）", near(abs(v[0]) ** 2 + abs(v[1]) ** 2, 1))
ok = True
for _ in range(50):  # どの状態も球の表面の1点で、その点から状態が（全体の位相を除いて）戻る
    v = rnd()
    n = bloch(dm(v))
    th, ph = math.acos(np.clip(n[2], -1, 1)), math.atan2(n[1], n[0])
    ok &= near(np.linalg.norm(n), 1) and same(v, np.array([math.cos(th / 2), np.exp(1j * ph) * math.sin(th / 2)]))
check("第1章 どの状態も、ブロッホ球の表面の1点（でたらめな50個）", ok)
check("図1.1 |0⟩ 北極、|1⟩ 南極、|+⟩ +x、|−⟩ −x、|±i⟩ ±y", all(near(bloch(dm(s)), t) for s, t in ((k0, (0, 0, 1)), (k1, (0, 0, -1)), (kp, (1, 0, 0)), (km, (-1, 0, 0)), ((k0 + 1j * k1) / r2, (0, 1, 0)), ((k0 - 1j * k1) / r2, (0, -1, 0)))))
check("図1.1 赤道の状態は 0 と 1 が半々", all(near(abs((k0 + np.exp(1j * a) * k1)[0] / r2) ** 2, .5) for a in np.linspace(0, 6, 7)))
ok = True
for _ in range(50):
    v, m = rnd(), unit()
    Th = math.acos(np.clip(bloch(dm(v)) @ m, -1, 1))
    ok &= near((v.conj() @ ((I2 + dot(m)) / 2) @ v).real, math.cos(Th / 2) ** 2)
check("第1章 P₊ = cos²(Θ/2)（射影の計算と一致。でたらめな50組）", ok)
P12 = lambda t: math.cos(math.radians(t) / 2) ** 2  # noqa: E731
check("図1.2・本文 0°:1、60°:3/4、90°:1/2、120°:1/4、180°:0", near([P12(t) for t in (0, 60, 90, 120, 180)], [1, .75, .5, .25, 0]))
check("第1章 |+⟩ を縦で測ると半々、横で測ると必ず |+⟩", near(abs(kp[0]) ** 2, .5) and near(abs(np.vdot(kp, kp)) ** 2, 1) and near(abs(np.vdot(km, kp)) ** 2, 0))
check("第1章 H：|0⟩→|+⟩、|1⟩→|−⟩、|+⟩→|0⟩、|−⟩→|1⟩", all(near(H @ a, b) for a, b in ((k0, kp), (k1, km), (kp, k0), (km, k1))))
check("第1章 H は縦と横のまん中の軸 (x + z)/√2 のまわりの半回転", near(H, 1j * (math.cos(math.pi / 2) * I2 - 1j * math.sin(math.pi / 2) * dot(np.array([1, 0, 1]) / r2))))
c0, c1 = (1 / r2) * (H @ k0), (1 / r2) * (H @ k1)
check("第1章 2回目の H：|0⟩ の係数 1/2 + 1/2 = 1、|1⟩ の係数 1/2 − 1/2 = 0", near(c0, [.5, .5]) and near(c1, [.5, -.5]) and near(c0 + c1, [1, 0]))
check("図1.3 上：測らなければ 0 が確率1。中：あいだで測ると半々", near(abs((H @ H @ k0)[0]) ** 2, 1) and near(sum(abs((H @ k0)[j]) ** 2 * abs((H @ e)[0]) ** 2 for j, e in ((0, k0), (1, k1))), .5))
M = np.array([[.5, .5], [.5, .5]])
check("図1.3 下：表からも裏からも半々にする混ぜ方は、2回しても半々", near(M @ M @ [1, 0], [.5, .5]))
ok = True
for a in np.linspace(0, 1, 101):  # 表→半々、裏→（表 a、裏 1−a）の混ぜ方。2回目のあとの表の確率 = 1/4 + a/2 ≤ 3/4
    p = (np.array([[.5, a], [.5, 1 - a]]) @ np.array([[.5, a], [.5, 1 - a]]) @ [1, 0])[0]
    ok &= p <= .75 + 1e-12
check("第1章 表を半々にする混ぜ方では、2回で必ず表に戻ることはない（戻っても 3/4 まで）", ok)
check("第1章 Z をはさむと |0⟩→|+⟩→|−⟩→|1⟩ で必ず1。Z は 0・1 の確率を変えない", near(H @ Z @ H @ k0, k1) and near(Z @ kp, km) and near(np.abs(Z @ v) ** 2, np.abs(v) ** 2))
check("第1章 X は 0 と 1 を入れかえる", near(X @ k0, k1) and near(X @ k1, k0))
n11 = np.array([math.sin(.9) * math.cos(-math.pi / 3), math.sin(.9) * math.sin(-math.pi / 3), math.cos(.9)])
view = np.cross([-0.5, 0.866, 0], [-0.296, -0.171, 0.940])
check("図1.1 状態の例の矢印は長さ1で、球の手前の側を向く", near(np.linalg.norm(n11), 1) and n11 @ view > 0)

# ── 第2章 ─────────────────────────────────────────
check("図2.1 CNOT：00→00、01→01、10→11、11→10", all(near(CN @ a, b) for a, b in ((b00, b00), (b01, b01), (b10, b11), (b11, b10))))
s1 = np.kron(H, I2) @ b00
check("図2.1 H のあとは (00 + 10)/√2、CNOT のあとは |Φ⁺⟩", near(s1, (b00 + b10) / r2) and near(CN @ s1, Phip))
check("第2章 ベル状態4つは、たがいに見分けられる（直交）。どれも積の形に書けない", all(near(np.vdot(a, b), 1 if i == j else 0) for i, a in enumerate(BELL) for j, b in enumerate(BELL)) and all(abs(np.linalg.det(b.reshape(2, 2))) > .4 for b in BELL))
prob = lambda rho, u, w: (kron(u, w).conj() @ rho @ kron(u, w)).real  # noqa: E731
box = (dm(b00) + dm(b11)) / 2
zz, pm = (k0, k1), (kp, km)
check("図2.2 上段：ベル状態は 0・1 で (1/2, 0, 0, 1/2)、± で (1/2, 0, 0, 1/2)", near([prob(dm(Phip), a, b) for a in zz for b in zz], [.5, 0, 0, .5]) and near([prob(dm(Phip), a, b) for a in pm for b in pm], [.5, 0, 0, .5]))
check("図2.2 下段：半々の箱は 0・1 で (1/2, 0, 0, 1/2)、± で 1/4 ずつ（そろうのは半分）", near([prob(box, a, b) for a in zz for b in zz], [.5, 0, 0, .5]) and near([prob(box, a, b) for a in pm for b in pm], [.25] * 4))
co = lambda s: [np.vdot(kron(a, b), s) for a in pm for b in pm]  # noqa: E731
check("第2章 |00⟩ の横の係数は (1/2, 1/2, 1/2, 1/2)、|11⟩ は (1/2, −1/2, −1/2, 1/2)", near(co(b00), [.5] * 4) and near(co(b11), [.5, -.5, -.5, .5]))
check("第2章 |0⟩ = (|+⟩ + |−⟩)/√2、|1⟩ = (|+⟩ − |−⟩)/√2", near((kp + km) / r2, k0) and near((kp - km) / r2, k1))
sheets = list(itertools.product((1, -1), repeat=2))
check("第2章 向きが縦と横の2つだけなら、（縦の答え、横の答え）の表4通りを2人に同じだけ持たせればまねできる（必ずそろい、片方は半々、縦と横は無関係）", all(sum(t[j] * t[j] for t in sheets) == 4 and sum(t[j] for t in sheets) == 0 for j in (0, 1)) and sum(t[0] * t[1] for t in sheets) == 0)
A = np.array([[1, 1], [1, 1]]) / 2
D = np.array([[1, 0], [0, 1]]) / 2
check("第2章 ρ：|+⟩ は (1/2)(1 1; 1 1)、|0⟩・|1⟩ の半々は (1/2)(1 0; 0 1)、|−⟩ の右上・左下は −1/2", near(dm(kp), A) and near((dm(k0) + dm(k1)) / 2, D) and near(dm(km), np.array([[1, -1], [-1, 1]]) / 2))
check("第2章 |+⟩・|−⟩ の半々も、同じ表", near((dm(kp) + dm(km)) / 2, D))
ok = True
for _ in range(50):
    a, b, p = rnd(), rnd(), rng.random()
    mix = p * dm(a) + (1 - p) * dm(b)
    ok &= near(bloch(mix), p * bloch(dm(a)) + (1 - p) * bloch(dm(b))) and np.linalg.norm(bloch(mix)) <= 1 + 1e-12
    m = unit()
    ok &= near(np.trace(D @ (I2 + dot(m)) / 2).real, .5)
check("図2.3 混ぜた点は、2点を結ぶ直線の上。まん中では、どの向きで測っても半々", ok)
rA = ptrace(dm(Phip), [0], 2)
check("第2章 ベル状態の片方は (1/2)(1 0; 0 1)。遠くで 0・1 を測ったあとの集まりとも同じ", near(rA, D) and near(ptrace(dm(Phip), [1], 2), D) and near(sum(ptrace(np.kron(I2, dm(e)) @ dm(Phip) @ np.kron(I2, dm(e)), [0], 2) for e in zz), rA))
check("第2章 S：決まっていれば 0、2つが半々なら ln 2。W 通りが同じ割合なら ln W", near(ent(dm(kp)), 0) and near(ent(D), ln2) and near(ent(np.eye(8) / 8), math.log(8)))
check("図2.3・第2章 ベル状態：全体 0、半分 1ビット。半々の箱：全体 1ビット、半分 1ビット", near(ent(dm(Phip)), 0) and near(ent(rA) / ln2, 1) and near(ent(box) / ln2, 1) and near(ent(ptrace(box, [0], 2)) / ln2, 1))
v, w = rnd(), rnd()
check("第2章 もつれていなければ（積の形なら）、半分のわからなさは 0", near(ent(ptrace(dm(kron(v, w)), [0], 2)), 0, 1e-7))
weak = [ent(ptrace(dm(math.cos(a) * b00 + math.sin(a) * b11), [0], 2)) / ln2 for a in np.radians([0, 5, 15, 30, 45])]
check("第2章 もつれの量は 0（積の形）からベル状態の 1ビットまで、あいだの値もとる", near(weak[0], 0) and near(weak[-1], 1) and all(0 < b - a for a, b in zip(weak, weak[1:])))
check("第2章 1量子ビットの S の最大は 1ビット", max(ent(np.diag([p, 1 - p])) for p in np.linspace(.001, .999, 999)) / ln2 <= 1 + 1e-12)

# ── 第3章 ─────────────────────────────────────────
XX, ZZ = np.kron(X, X), np.kron(Z, Z)
pat = {name: (round((b.conj() @ ZZ @ b).real), round((b.conj() @ XX @ b).real)) for name, b in zip(("Φ+", "Φ-", "Ψ+", "Ψ-"), BELL)}
check("第3章 縦・横がそろうか逆かの4通りが、4つのベル状態に1つずつ対応する", pat == {"Φ+": (1, 1), "Φ-": (1, -1), "Ψ+": (-1, 1), "Ψ-": (-1, -1)} and near(XX @ ZZ, ZZ @ XX))


def tele(psi):
    out = []
    tot = kron(psi, Phip)
    for name, b in zip(pat, BELL):
        bob = b.conj() @ tot.reshape(4, 2)
        p = np.linalg.norm(bob) ** 2
        z_, x_ = pat[name]
        fix = (Z if x_ < 0 else I2) @ (X if z_ < 0 else I2)
        out.append((p, bob / math.sqrt(p), fix @ bob / math.sqrt(p)))
    return out


ok = all(near(p, .25) and same(f, psi) for psi in [rnd() for _ in range(50)] for p, _, f in tele(psi))
check("第3章 縦が逆なら X、横が逆なら Z をかけると、どの状態でも戻る。4通りは 1/4 ずつ（でたらめな50個）", ok)
check("第3章 |1⟩ を送る：全体は (|100⟩ + |111⟩)/√2", near(kron(k1, Phip), (kron(k1, k0, k0) + kron(k1, k1, k1)) / r2))
t1 = [b for _, b, _ in tele(k1)]
check("第3章 |1⟩：縦がそろえばボブは |1⟩、逆なら |0⟩（横の答えは全体の符号だけ）", same(t1[0], k1) and same(t1[1], k1) and same(t1[2], k0) and same(t1[3], k0))
tp = [b for _, b, _ in tele(kp)]
check("第3章 |+⟩：横がそろえばボブは |+⟩、逆なら |−⟩、Z で |+⟩ に戻る", same(tp[0], kp) and same(tp[2], kp) and same(tp[1], km) and same(tp[3], km) and near(Z @ km, kp))
check("第3章 ベル状態は横の言葉でも (|++⟩ + |−−⟩)/√2", near((kron(kp, kp) + kron(km, km)) / r2, Phip))
ok = True
for psi in [rnd() for _ in range(20)]:
    ok &= near(sum(bloch(dm(b)) for _, b, _ in tele(psi)), 0) and near(sum(p * dm(b) for p, b, _ in tele(psi)), D)
check("図3.2 知らせが届く前の4つの向きの平均は、球のまん中", ok)
n = np.array([-.22, .47, .86]); n /= np.linalg.norm(n)
vs = np.array([n, [-n[0], -n[1], n[2]], [n[0], -n[1], -n[2]], [-n[0], n[1], -n[2]]])
psi = np.array([math.cos(math.acos(n[2]) / 2), np.exp(1j * math.atan2(n[1], n[0])) * math.sin(math.acos(n[2]) / 2)])
check("図3.2 4本の矢印は、そのまま・Z・X・両方（図の並びと札）", near(vs.sum(0), 0) and all(near(bloch(dm(g @ psi)), t) for g, t in zip((I2, Z, X, X @ Z), vs)))
check("図3.3 CNOT：|0⟩|0⟩→|00⟩、|1⟩|0⟩→|11⟩、|+⟩|0⟩→|Φ⁺⟩ ≠ |+⟩|+⟩", near(CN @ kron(k0, k0), b00) and near(CN @ kron(k1, k0), b11) and near(CN @ kron(kp, k0), Phip) and not same(Phip, kron(kp, kp), 1e-3))
check("第3章 |+⟩|+⟩ なら片方を横で測って必ず +、ベル状態の片方は半々", near(np.trace(ptrace(dm(kron(kp, kp)), [0], 2) @ dm(kp)).real, 1) and near(np.trace(rA @ dm(kp)).real, .5))
a, b = rnd(), rnd()
check("第3章 ⟨ψψ|φφ⟩ = ⟨ψ|φ⟩²。測らない操作は内積を変えない。s = s² は 0 と 1 だけ", near(np.vdot(kron(a, a), kron(b, b)), np.vdot(a, b) ** 2) and near(np.vdot(H @ a, H @ b), np.vdot(a, b)) and near(sorted(np.roots([1, -1, 0])), [0, 1]))
check("第3章 |0⟩ と |+⟩ の重なり具合 1/√2、2乗すると 1/2", near(np.vdot(k0, kp), 1 / r2) and near(np.vdot(k0, kp) ** 2, .5))
bases = {"縦": (k0, k1), "横": (kp, km)}
err = tot_ = 0
for bs in bases.values():
    for s in (0, 1):
        for eb in bases.values():
            for e in eb:
                p = .25 * .5 * abs(np.vdot(e, bs[s])) ** 2
                tot_ += p
                err += p * abs(np.vdot(bs[1 - s], e)) ** 2
check("第3章・図3.4 食いちがう割合は 1/2 × 1/2 = 1/4（4つの状態の全部で平均）", near(tot_, 1) and near(err, .25) and Fr(1, 2) * Fr(1, 2) == Fr(1, 4))
check("第3章 向きがそろい、盗み見がなければ必ず一致", all(near(abs(np.vdot(bs[s], bs[s])) ** 2, 1) for bs in bases.values() for s in (0, 1)))
check("第3章 (3/4)^20 は約 0.3%", abs(.75 ** 20 - .003) < 3e-4)
check("第3章 鍵を2回足すと、もとに戻る（1 + 1 は 0）", all((m ^ k) ^ k == m for m in (0, 1) for k in (0, 1)) and 1 ^ 1 == 0)
vals = {A1 * (B1 - B2) + A2 * (B1 + B2) for A1, A2, B1, B2 in itertools.product((1, -1), repeat=4)}
check("第3章 指示書なら、1回ごとの値は 2 か −2 だけ（16通り）。3つを足して1つを引いた形", vals == {2, -2} and all(A1 * (B1 - B2) + A2 * (B1 + B2) == A1 * B1 - A1 * B2 + A2 * B1 + A2 * B2 for A1, A2, B1, B2 in itertools.product((1, -1), repeat=4)))
d = lambda t: math.sin(math.radians(t)) * X + math.cos(math.radians(t)) * Z  # noqa: E731
E = lambda st, s, t: (st.conj() @ np.kron(d(s), d(t)) @ st).real  # noqa: E731
S = E(Psim, 0, 45) - E(Psim, 0, 135) + E(Psim, 90, 45) + E(Psim, 90, 135)
check("第3章 1重項で向き 0°・90° と 45°・135°：|S| = 2√2 は約 2.83", near(abs(S), 2 * r2) and abs(2 * r2 - 2.83) < .002)
check("第3章 2人とも縦と横だけなら、1重項でも |S| は 2 をこえない", max(abs(E(Psim, a, b) - E(Psim, a, b2) + E(Psim, a2, b) + E(Psim, a2, b2)) for a, a2, b, b2 in itertools.product((0, 90), repeat=4)) <= 2 + 1e-9)
def Smax(st):   # 向きを全部ためしたときの |S| の最大：相関の表 T の特異値から 2√(s1² + s2²)
    s = np.linalg.svd(np.array([[(st.conj() @ np.kron(p, q) @ st).real for q in (X, Y, Z)] for p in (X, Y, Z)]), compute_uv=False)
    return 2 * math.hypot(s[0], s[1])
check("第3章 4つのベル状態は、どれも最大で 2√2。もつれ方が弱い対（cos 5°・sin 5° の重ね方）では 2.03 まで", all(near(Smax(b), 2 * r2) for b in BELL) and abs(Smax(math.cos(math.radians(5)) * b00 + math.sin(math.radians(5)) * b11) - 2.03) < .005)
broken = (dm(b01) + dm(b10)) / 2
Eb = lambda s, t: np.trace(broken @ np.kron(d(s), d(t))).real  # noqa: E731
mx = max(abs(Eb(a, b) - Eb(a, b2) + Eb(a2, b) + Eb(a2, b2)) for a, a2, b, b2 in itertools.product(range(0, 360, 30), repeat=4))
check("第3章 片方を測ってつくり直した対では、どの向きでも |S| ≤ 2", mx <= 2 + 1e-9)

# ── 第4章 ─────────────────────────────────────────
amp = np.full(4, .5)
check("第4章 4つの係数 1/2 の2乗は 1/4、合わせて 1", near(amp ** 2, .25) and near(sum(amp ** 2), 1))
amp[2] *= -1
check("第4章 オラクルのあとも、確率は 1/4 のまま", near(amp ** 2, .25))
mean = amp.mean()
new = 2 * mean - amp
check("図4.1・第4章 平均 (3 × 1/2 − 1/2)/4 = 1/4、折り返すと 外れ 0、当たり 1", near(mean, .25) and near((3 * .5 - .5) / 4, .25) and near(new, [0, 0, 1, 0]))


def grover(N, k):
    a = np.full(N, 1 / math.sqrt(N))
    for _ in range(k):
        a[0] *= -1
        a = 2 * a.mean() - a
    return a


g1 = grover(64, 1)
check("第4章 N = 64：はじめ 1/8、1回で当たりの係数は約 0.37、確率は約 13%", near(grover(64, 0)[0], 1 / 8) and abs(g1[0] - .37) < .005 and abs(g1[0] ** 2 - .13) < .006)
th = math.asin(1 / 8)
check("図4.2 確率は sin²((2k+1)θ)（k = 0〜16 で、係数の計算と一致）", all(near(grover(64, k)[0] ** 2, math.sin((2 * k + 1) * th) ** 2) for k in range(17)))
P42 = [math.sin((2 * k + 1) * th) ** 2 for k in range(17)]
check("図4.2・第4章 6回で約 99.7%（いちばん大きい）、12回でほとんど 0", int(np.argmax(P42)) == 6 and abs(P42[6] - .997) < .0005 and P42[12] < .001)
v64 = lambda k: np.array([math.sqrt(63) * grover(64, k)[1], grover(64, k)[0]])  # noqa: E731
check("図4.2 右：矢印は1回ごとに 2θ ずつ回る", all(near(math.atan2(v64(k)[1], v64(k)[0]), (2 * k + 1) * th) for k in range(7)))
for N in (2 ** 10, 2 ** 20, 2 ** 30):
    t_ = math.asin(1 / math.sqrt(N))
    k = round(math.pi / 4 * math.sqrt(N))
    check(f"第4章 N = 2^{int(math.log2(N))}：約 (π/4)√N = {k} 回で、当たりの確率はほぼ 1", math.sin((2 * k + 1) * t_) ** 2 > .99)
check("第4章 量子ビット30個で 2^30 は約10億。(π/4)√N は約2万6千、1つずつなら平均 約5億回", abs(2 ** 30 / 1e9 - 1) < .08 and abs(math.pi / 4 * math.sqrt(1e9) / 26000 - 1) < .05 and abs(math.pi / 4 * 2 ** 15 / 26000 - 1) < .02 and (1e9 + 1) / 2 / 5e8 < 1.001)
check("第4章 番号順の名簿を半分ずつしぼると、10億個でも 30回ほど", math.ceil(math.log2(1e9)) == 30)

# ── 第5章 ─────────────────────────────────────────
check("第5章 7^x を15で割った余りは 1、7、4、13、1、7、4、13", [pow(7, x, 15) for x in range(8)] == [1, 7, 4, 13] * 2 and (49 % 15, 28 % 15, 91 % 15) == (4, 13, 1) and 4 * 7 == 28 and 13 * 7 == 91)
check("第5章 0〜15 で余りが7になる番号は 1、5、9、13", [x for x in range(16) if pow(7, x, 15) == 7] == [1, 5, 9, 13])
F = np.array([[np.exp(2j * math.pi * x * y / 16) for x in range(16)] for y in range(16)]) / 4
check("第5章 F はユニタリ（ゲートとして使える）", near(F.conj().T @ F, np.eye(16)))
for x0 in range(4):
    u = np.zeros(16); u[[x0 + 4 * j for j in range(4)]] = .5
    check(f"図5.2・第5章 始まりが {x0} でも、出るのは y = 0、4、8、12 が 1/4 ずつ", near(np.abs(F @ u) ** 2, [.25 if y % 4 == 0 else 0 for y in range(16)]))
ph = lambda y: [np.exp(2j * math.pi * x * y / 16) for x in (1, 5, 9, 13)]  # noqa: E731
check("図5.1 y = 4 は4本が同じ向き（上向き）で長さ4、y = 1 は 90° ずつ回って 0", near(ph(4), [1j] * 4) and near(abs(sum(ph(4))), 4) and near(sum(ph(1)), 0) and near([b / a for a, b in zip(ph(1), ph(1)[1:])], [1j] * 3))
check("第5章 4/16 = 1/4、12/16 = 3/4、8/16 = 1/2（長さが2に見えるが、7² の余りは 4 で 1 ではない）", (Fr(4, 16), Fr(12, 16), Fr(8, 16)) == (Fr(1, 4), Fr(3, 4), Fr(1, 2)) and pow(7, 2, 15) != 1 and pow(7, 4, 15) == 1)
N64 = np.zeros(64); N64[[6 * j for j in range(11)]] = 1 / math.sqrt(11)
F64 = np.array([[np.exp(2j * math.pi * x * y / 64) for x in range(64)] for y in range(64)]) / 8
p64 = np.abs(F64 @ N64) ** 2
close = {y for y in range(64) if min(abs(y - 64 * k / 6) for k in range(7)) < 1}
check("第5章 割り切らないとき（64 と 6）も、そろいかける y の近くに 85% 以上が集まる", sum(p64[y] for y in close) > .85)
check("第5章 量子ビット30個：H と制御つきゲート 465 個、入れかえ 15 個で、500 個かからない", 30 * 31 // 2 == 465 and 465 + 15 < 500)
check("第5章 7⁴ − 1 = 2400 = 48 × 50、48 も 50 も 15 で割り切れない、最大公約数 3 と 5", 7 ** 4 - 1 == 48 * 50 == 2400 and 48 % 15 and 50 % 15 and math.gcd(48, 15) == 3 and math.gcd(50, 15) == 5)

# ── 第6章 ─────────────────────────────────────────
c = math.cos(.1)
check("第6章・図6.1 粒子1個 0.995 倍、100個で約 0.61、500個で約 0.08", abs(c - .995) < 5e-5 and abs(c ** 100 - .61) < .005 and abs(c ** 500 - .08) < .003 and abs(.995 ** 100 - .61) < .005 and abs(.995 ** 500 - .08) < .003)
ok = True
for _ in range(20):
    v, e0, e1 = rnd(), rnd(), rnd()
    rho = ptrace(dm(v[0] * kron(k0, e0) + v[1] * kron(k1, e1)), [0], 2)
    ok &= near(rho[0, 1], v[0] * v[1].conjugate() * np.vdot(e1, e0)) and near(np.diag(rho).real, np.abs(v) ** 2)
check("第6章 右上の数は ⟨E₁|E₀⟩ 倍、左上と右下は変わらない（でたらめな20組）", ok)
g = c ** 100
rho = np.array([[.5, g / 2], [g / 2, .5]])
check("第6章 100個のあとに2回目の H：0 の確率 (1 + 0.61)/2 は約8割、1 は約5回に1回", near((H @ rho @ H)[0, 0].real, (1 + g) / 2) and abs((1 + .61) / 2 - .8) < .01)
check("第6章 1/e は約 0.37", abs(1 / math.e - .37) < .003)
check("図6.1 左：印が薄まっても、縦の成分はそのまま、軸からの距離だけが縮む", near(bloch(np.array([[.75, .3 * g * np.exp(1j)], [.3 * g * np.exp(-1j), .25]]))[2], .5) and near(np.linalg.norm(bloch(np.array([[.75, .3 * g], [.3 * g, .25]]))[:2]), .6 * g) and near(.866 ** 2 + .5 ** 2, 1, 1e-4))
C3 = lambda s, t: sum(np.outer(kron(*[(k0, k1)[q] for q in out]), kron(*[(k0, k1)[q] for q in bits])) for bits in itertools.product((0, 1), repeat=3) for out in [tuple(b ^ (bits[s] if j == t else 0) for j, b in enumerate(bits))])  # noqa: E731
v = rnd()
enc = C3(0, 2) @ C3(0, 1) @ kron(v, k0, k0)
check("第6章 CNOT 2回で α|000⟩ + β|111⟩。3つの写しではない", near(enc, v[0] * kron(k0, k0, k0) + v[1] * kron(k1, k1, k1)) and not same(enc, kron(v, v, v), 1e-3))
on = lambda op, j: kron(*[op if i == j else I2 for i in range(3)])  # noqa: E731
Q12, Q23 = on(Z, 0) @ on(Z, 1), on(Z, 1) @ on(Z, 2)
tab = []
ok = True
for e in (None, 0, 1, 2):
    s = enc if e is None else on(X, e) @ enc
    a, b = (s.conj() @ Q12 @ s).real, (s.conj() @ Q23 @ s).real
    ok &= near(abs(a), 1) and near(abs(b), 1) and near(Q12 @ s, a * s) and near(Q23 @ s, b * s)
    tab.append(("同じ" if a > 0 else "違う", "同じ" if b > 0 else "違う"))
check("図6.2 答えの組：なし（同じ・同じ）、1個目（違う・同じ）、2個目（違う・違う）、3個目（同じ・違う）。聞いても状態は変わらない", ok and tab == [("同じ", "同じ"), ("違う", "同じ"), ("違う", "違う"), ("同じ", "違う")])
check("図6.2 裏返りのあとの2つの項：100 と 011、010 と 101、001 と 110", [tuple(int(b) for b in np.binary_repr(int(np.argmax(np.abs(on(X, e) @ kron(*[k] * 3)))), 3)) for e in range(3) for k in (k0, k1)] == [(1, 0, 0), (0, 1, 1), (0, 1, 0), (1, 0, 1), (0, 0, 1), (1, 1, 0)])
s = on(X, 0) @ on(X, 1) @ enc
check("第6章 2個が裏返ると、3個目が裏返ったときと同じ答えになり、まちがった量子ビットを裏返す", near(Q12 @ s, s) and near(Q23 @ s, -s) and not same(on(X, 2) @ s, enc, 1e-3))
p = .01
fail = sum((p ** sum(e)) * ((1 - p) ** (3 - sum(e))) for e in itertools.product((0, 1), repeat=3) if sum(e) >= 2)
check("第6章 失敗 3p²(1−p) + p³ = 3p² − 2p³。1% なら約 0.03%、約34分の1", near(fail, 3 * p * p - 2 * p ** 3, 1e-15) and abs(fail / p ** 2 - 3) < .03 and abs(fail - .0003) < 1e-5 and abs(p / fail - 34) < .5)
t = .3
s = (math.cos(t / 2) * np.eye(8) - 1j * math.sin(t / 2) * on(X, 0)) @ enc
Pd = (np.eye(8) - Q12) / 2 @ (np.eye(8) + Q23) / 2
Ps = (np.eye(8) + Q12) / 2 @ (np.eye(8) + Q23) / 2
check("第6章 少しだけ回った誤り：答えは「裏返っていない」か「裏返った」で、どちらも正確に戻る", same(Ps @ s, enc) and same(on(X, 0) @ Pd @ s, enc) and near(np.linalg.norm(Ps @ s) ** 2 + np.linalg.norm(Pd @ s) ** 2, 1))
check("第6章 符号の逆転 Z は |+⟩ と |−⟩ を入れかえる。縦の質問では見つからない", near(Z @ kp, km) and near(Z @ km, kp) and near(Q12 @ on(Z, 0) @ enc, on(Z, 0) @ enc) and near(Q23 @ on(Z, 0) @ enc, on(Z, 0) @ enc) and not same(on(Z, 0) @ enc, enc, 1e-3))
H3 = kron(H, H, H)
encp = H3 @ enc
XA, XB = on(X, 0) @ on(X, 1), on(X, 1) @ on(X, 2)
sg = [(round((q.conj() @ XA @ q).real), round((q.conj() @ XB @ q).real)) for q in [encp] + [on(Z, j) @ encp for j in range(3)]]
check("第6章 横の向きで広げて横で聞けば、符号の逆転の場所がわかる", sg == [(1, 1), (-1, 1), (-1, -1), (1, -1)])
r = np.array([[.5, .5], [.5, .5]])
check("第6章 印が γ 倍に薄まることは、確率 (1 − γ)/2 の符号の逆転と同じ表", near((1 + g) / 2 * r + (1 - g) / 2 * Z @ r @ Z, rho))
# 9個の広げ方：1個に起きた X・Y・Z が、8つの質問の答えで見つかり、直せる
ket3 = lambda s: (kron(k0, k0, k0) + s * kron(k1, k1, k1)) / r2  # noqa: E731
L0, L1 = kron(ket3(1), ket3(1), ket3(1)), kron(ket3(-1), ket3(-1), ket3(-1))
code = (v[0] * L0 + v[1] * L1).reshape([2] * 9)


def ap(op, j, s):
    return np.moveaxis(np.tensordot(op, s, axes=(1, j)), 0, j)


checks9 = [[(Z, 0), (Z, 1)], [(Z, 1), (Z, 2)], [(Z, 3), (Z, 4)], [(Z, 4), (Z, 5)], [(Z, 6), (Z, 7)], [(Z, 7), (Z, 8)], [(X, j) for j in range(6)], [(X, j) for j in range(3, 9)]]


def syn(s):
    o = []
    for ops in checks9:
        u = s
        for op, j in ops:
            u = ap(op, j, u)
        o.append(round(np.vdot(s, u).real))
    return tuple(o)


errs = [(None, 0)] + [(op, j) for op in (X, Y, Z) for j in range(9)]
table = {}
ok = True
for op, j in errs:
    s = code if op is None else ap(op, j, code)
    sy = syn(s)
    if sy in table:  # 同じ答えの組なら、同じ直し方で戻る（同じ組の中の Z はどれでも同じ）
        fo, fj = table[sy]
        ok &= same(ap(fo, fj, s).ravel(), code.ravel())
    else:
        table[sy] = (op, j)
check("第6章 9個に広げれば、どの1個に X・Y・Z のどれが起きても直せる（27通り）", ok and len(table) == 1 + 9 + 9 + 3)

sys.exit(1 if ng else 0)
