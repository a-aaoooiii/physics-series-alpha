#!/usr/bin/env python3
"""第62巻「量子情報」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と NumPy で確かめる。
使い方: python3 -B ja/volumes/v62/checks/check_v62.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math

import numpy as np
import sympy as sp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, tol=1e-12):
    return np.allclose(np.asarray(a, dtype=complex), np.asarray(b, dtype=complex), atol=tol)


# 共通の道具（数値）
I2 = np.eye(2, dtype=complex)
X = np.array([[0, 1], [1, 0]], dtype=complex)
Y = np.array([[0, -1j], [1j, 0]], dtype=complex)
Z = np.array([[1, 0], [0, -1]], dtype=complex)
k0 = np.array([1, 0], dtype=complex)
k1 = np.array([0, 1], dtype=complex)
kp = (k0 + k1) / math.sqrt(2)
km = (k0 - k1) / math.sqrt(2)


def bloch(psi):
    psi = np.asarray(psi, dtype=complex)
    psi = psi / np.linalg.norm(psi)
    return np.real([psi.conj() @ X @ psi, psi.conj() @ Y @ psi, psi.conj() @ Z @ psi])


# 共通の道具（記号）
th, ph = sp.symbols('theta phi', real=True)
sX = sp.Matrix([[0, 1], [1, 0]])
sY = sp.Matrix([[0, -sp.I], [sp.I, 0]])
sZ = sp.Matrix([[1, 0], [0, -1]])


def s_expect(v, M):
    return sp.simplify((v.H * M * v)[0])


# ── 第1節　量子ビット ─────────────────────────────────
psi_n = sp.Matrix([sp.cos(th / 2), sp.exp(sp.I * ph) * sp.sin(th / 2)])
nvec = [sp.sin(th) * sp.cos(ph), sp.sin(th) * sp.sin(ph), sp.cos(th)]
check("1 定義：cos(θ/2)|0⟩ + e^{iφ} sin(θ/2)|1⟩ で ⟨σ⟩ = (sinθcosφ, sinθsinφ, cosθ)",
      all(sp.simplify(sp.expand_complex(s_expect(psi_n, M)) - nv) == 0 for M, nv in zip((sX, sY, sZ), nvec)))
check("1 ステップ2：⟨+|−⟩ = 0、どちらも 0 と 1 が 1/2 ずつ",
      abs(kp.conj() @ km) < 1e-15 and abs(abs(kp[0])**2 - 0.5) < 1e-15 and abs(abs(km[1])**2 - 0.5) < 1e-15)
# 反対の向きの状態は直交する
psi_anti = psi_n.subs({th: sp.pi - th, ph: ph + sp.pi})
check("1 式を読む：球の上で反対の向きの状態は直交する（内積 0）",
      sp.simplify(sp.expand_complex((psi_n.H * psi_anti)[0])) == 0)
check("1 図1.1(b)：|+⟩=(1,0,0)、|−⟩=(−1,0,0)、|±i⟩=(0,±1,0)、|0⟩=(0,0,1)、|1⟩=(0,0,−1)",
      close(bloch(kp), [1, 0, 0]) and close(bloch(km), [-1, 0, 0]) and close(bloch(k0 + 1j * k1), [0, 1, 0])
      and close(bloch(k0 - 1j * k1), [0, -1, 0]) and close(bloch(k0), [0, 0, 1]) and close(bloch(k1), [0, 0, -1]))
ex = np.array([math.sqrt(3) / 2, 1 / 2])
check("1 例題：(√3|0⟩+|1⟩)/2 は θ = 60°、n = (√3/2, 0, 1/2)、0 が 3/4",
      close(bloch(ex), [math.sqrt(3) / 2, 0, 0.5]) and abs(math.acos(0.5) - math.pi / 3) < 1e-15 and abs(ex[0]**2 - 0.75) < 1e-15)
# ステップ4：射影 (I + m·σ)/2 で P = (1 + m·n)/2
mt, mp = sp.symbols('mt mp', real=True)
mvec = [sp.sin(mt) * sp.cos(mp), sp.sin(mt) * sp.sin(mp), sp.cos(mt)]
Pm = (sp.eye(2) + mvec[0] * sX + mvec[1] * sY + mvec[2] * sZ) / 2
psi_m = sp.Matrix([sp.cos(mt / 2), sp.exp(sp.I * mp) * sp.sin(mt / 2)])
check("1 ステップ4：(I + m·σ)/2 は |ψ_m⟩⟨ψ_m| で、P_+ = (1 + m·n)/2",
      sp.simplify(sp.expand_complex(Pm - psi_m * psi_m.H)) == sp.zeros(2, 2)
      and sp.simplify(sp.expand_complex(s_expect(psi_n, Pm) - (1 + sum(a * b for a, b in zip(mvec, nvec))) / 2)) == 0)
check("1 ステップ4：(1 + cos Θ)/2 = cos²(Θ/2)", sp.simplify((1 + sp.cos(th)) / 2 - sp.cos(th / 2)**2) == 0)
check("1 ステップ6：2^300 ≈ 2 × 10^90", abs(2**300 / 1e90 - 2.04) < 0.01)
# 確認問題1.1
s1 = np.array([1, -1j]) / math.sqrt(2)
s2 = np.array([math.sqrt(3), -1]) / 2
s3 = np.array([1j, 1]) / math.sqrt(2)
check("1.1(1) (i) n=(0,−1,0)、(ii) θ=π/3, φ=π, n=(−√3/2, 0, 1/2)、(iii) は (i) と同じ点",
      close(bloch(s1), [0, -1, 0]) and close(bloch(s2), [-math.sqrt(3) / 2, 0, 0.5]) and close(bloch(s3), [0, -1, 0])
      and close(-1j * s3, s1))
a_, b_ = math.sqrt(3) / 2, -0.5
check("1.1(2) ⟨σx⟩ = 2 Re(α*β) = −√3/2、⟨σy⟩ = 0、⟨σz⟩ = 1/2",
      abs(2 * a_ * b_ + math.sqrt(3) / 2) < 1e-15 and abs((s2.conj() @ Y @ s2)) < 1e-15 and abs((s2.conj() @ Z @ s2).real - 0.5) < 1e-15)
s12 = np.array([math.cos(math.pi / 8), math.sin(math.pi / 8)])
check("1.2 P(0) = cos²(π/8) ≈ 0.854、P(+) = |⟨+|ψ⟩|² = (1 + sin(π/4))/2 ≈ 0.854 = (1 + n_x)/2",
      abs(s12[0]**2 - 0.8536) < 5e-5 and abs(abs(kp.conj() @ s12)**2 - (1 + math.sin(math.pi / 4)) / 2) < 1e-15
      and abs((1 + bloch(s12)[0]) / 2 - 0.8536) < 5e-5 and abs(bloch(s12)[0] - bloch(s12)[2]) < 1e-15)
s13 = np.array([3, 1]) / math.sqrt(10)
check("1.3 割合 0.9・0.8・0.5 から n = (0.6, 0, 0.8)、|n| = 1、(3|0⟩+|1⟩)/√10 が同じ n をもつ",
      close([2 * 240 / 300 - 1, 2 * 150 / 300 - 1, 2 * 270 / 300 - 1], [0.6, 0, 0.8]) and close(bloch(s13), [0.6, 0, 0.8])
      and abs(math.degrees(math.acos(0.8)) - 36.87) < 0.01)
check("1.3(3) ゆらぎ √(0.9·0.1/300) ≈ 0.017、n_z では 2 倍の ≈ 0.035",
      abs(math.sqrt(0.09 / 300) - 0.0173) < 5e-5 and abs(2 * math.sqrt(0.09 / 300) - 0.035) < 0.0005)


# ── 第2節　量子ゲート ─────────────────────────────────
from scipy.linalg import expm

H_ = (X + Z) / math.sqrt(2)
S_ = np.diag([1, 1j])
T_ = np.diag([1, np.exp(1j * math.pi / 4)])


def Rn(n, a):
    n = np.asarray(n, dtype=float)
    return expm(-1j * a / 2 * (n[0] * X + n[1] * Y + n[2] * Z))


def rodrigues(v, n, a):
    v = np.asarray(v, dtype=float)
    n = np.asarray(n, dtype=float) / np.linalg.norm(n)
    return v * math.cos(a) + np.cross(n, v) * math.sin(a) + n * (n @ v) * (1 - math.cos(a))


check("2 ステップ2：X, Y, Z はユニタリ、X|0⟩=|1⟩、Z|1⟩=−|1⟩、Z|+⟩=|−⟩、Y=iXZ、Y|0⟩=i|1⟩、Y|1⟩=−i|0⟩",
      all(close(M.conj().T @ M, I2) for M in (X, Y, Z)) and close(X @ k0, k1) and close(Z @ k1, -k1)
      and close(Z @ kp, km) and close(Y, 1j * X @ Z) and close(Y @ k0, 1j * k1) and close(Y @ k1, -1j * k0))
check("2 ステップ3：H = (X+Z)/√2、H|0⟩=|+⟩、H|1⟩=|−⟩、H² = I、HXH = Z、HZH = X",
      close(H_, np.array([[1, 1], [1, -1]]) / math.sqrt(2)) and close(H_ @ k0, kp) and close(H_ @ k1, km)
      and close(H_ @ H_, I2) and close(H_ @ X @ H_, Z) and close(H_ @ Z @ H_, X))
kpi = (k0 + 1j * k1) / math.sqrt(2)
check("2 ステップ4：T² = S、S² = Z、S|+⟩ = |+i⟩、位相のゲートで φ が δ だけ増える",
      close(T_ @ T_, S_) and close(S_ @ S_, Z) and close(S_ @ kp, kpi)
      and close(bloch(np.diag([1, np.exp(0.7j)]) @ np.array([math.cos(0.4), np.exp(0.3j) * math.sin(0.4)])),
                [math.sin(0.8) * math.cos(1.0), math.sin(0.8) * math.sin(1.0), math.cos(0.8)]))
rng = np.random.default_rng(62)
ok_series = True
ok_rot = True
for _ in range(20):
    n = rng.normal(size=3)
    n /= np.linalg.norm(n)
    a = rng.uniform(-6, 6)
    nsig = n[0] * X + n[1] * Y + n[2] * Z
    ok_series &= close(nsig @ nsig, I2) and close(Rn(n, a), math.cos(a / 2) * I2 - 1j * math.sin(a / 2) * nsig)
    psi = rng.normal(size=2) + 1j * rng.normal(size=2)
    psi /= np.linalg.norm(psi)
    ok_rot &= close(bloch(Rn(n, a) @ psi), rodrigues(bloch(psi), n, a), 1e-10)
check("2 ステップ5：(n·σ)² = I、e^{−i(α/2)n·σ} = cos(α/2) I − i sin(α/2) n·σ（20 組の乱数）", ok_series)
check("2 定理：R_n(α) はブロッホベクトルを軸 n のまわりに α だけ右ねじに回す（20 組の乱数）", ok_rot)
check("2 ステップ5：R_z(α) = e^{−iα/2} diag(1, e^{iα})",
      close(Rn([0, 0, 1], 0.9), np.exp(-0.45j) * np.diag([1, np.exp(0.9j)])))
U = expm(1j * np.array([[0.3, 0.2 - 0.5j], [0.2 + 0.5j, -1.1]]))
w, V = np.linalg.eig(U)
lam = np.angle(w)
nU = bloch(V[:, 0])
check("2 深追い：ユニタリ行列は e^{i(λ1+λ2)/2} R_n(λ2 − λ1)（n は固有値 e^{iλ1} の固有ベクトルの向き）",
      close(U, np.exp(1j * (lam[0] + lam[1]) / 2) * Rn(nU, lam[1] - lam[0]), 1e-10))
check("2 例題：HZH = X、H Z H |0⟩ = |1⟩", close(H_ @ Z @ H_, X) and close(H_ @ Z @ H_ @ k0, k1))
ok6 = True
for _ in range(10):
    psi = rng.normal(size=2) + 1j * rng.normal(size=2)
    psi /= np.linalg.norm(psi)
    ok6 &= abs(abs((H_ @ psi)[0])**2 - abs(kp.conj() @ psi)**2) < 1e-12
check("2 ステップ6：|⟨0|H|ψ⟩|² = |⟨+|ψ⟩|²（10 個の乱数の状態）", ok6)
kmi = (k0 - 1j * k1) / math.sqrt(2)
check("2 ステップ7：R_x(π) = −iX、R_x(π/2)|0⟩ = |−i⟩（1 が確率 1/2）、R_x(ωt)|0⟩ の |1⟩ 成分の 2 乗 = sin²(ωt/2)",
      close(Rn([1, 0, 0], math.pi), -1j * X) and close(Rn([1, 0, 0], math.pi / 2) @ k0, kmi)
      and abs(abs((Rn([1, 0, 0], 1.3) @ k0)[1])**2 - math.sin(0.65)**2) < 1e-12)
check("2.1(1) HYH = −Y、(2) XZ = −ZX", close(H_ @ Y @ H_, -Y) and close(X @ Z, -(Z @ X)))
check("2.1(3) S|+⟩ = |+i⟩、S|+i⟩ = |−⟩（φ: 0 → π/2 → π）", close(S_ @ kp, kpi) and close(S_ @ kpi, km))
check("2.2(1) R_x(π/2)|0⟩ = |−i⟩ で向き (0, −1, 0)（z を x 軸のまわりに右ねじに 90° 回した向き）",
      close(bloch(Rn([1, 0, 0], math.pi / 2) @ k0), [0, -1, 0]) and close(rodrigues([0, 0, 1], [1, 0, 0], math.pi / 2), [0, -1, 0]))
check("2.2(2)(3) R_y(π) = −iY、H = i R_n(π)（n = (1,0,1)/√2）",
      close(Rn([0, 1, 0], math.pi), -1j * Y) and close(H_, 1j * Rn([1 / math.sqrt(2), 0, 1 / math.sqrt(2)], math.pi)))
out = H_ @ T_ @ H_ @ k0
ok23 = True
for _ in range(10):
    psi = rng.normal(size=2) + 1j * rng.normal(size=2)
    b0 = bloch(psi)
    ok23 &= close(bloch(H_ @ psi), [b0[2], -b0[1], b0[0]], 1e-10)
check("2.3(1) HTH|0⟩ で 0 が (1 + cos(π/4))/2 ≈ 0.854、H は (nx, ny, nz) → (nz, −ny, nx)",
      abs(abs(out[0])**2 - (1 + math.cos(math.pi / 4)) / 2) < 1e-12 and abs(abs(out[0])**2 - 0.854) < 5e-4 and ok23)
check("2.3(2) ω1 = 2π × 5.0 MHz：π パルス 100 ns、π/2 パルス 50 ns",
      abs(math.pi / (2 * math.pi * 5.0e6) - 100e-9) < 1e-15 and abs(math.pi / 2 / (2 * math.pi * 5.0e6) - 50e-9) < 1e-15)
check("2.3(3) R_x(π/2)² = R_x(π) = −iX", close(Rn([1, 0, 0], math.pi / 2) @ Rn([1, 0, 0], math.pi / 2), -1j * X))


# ── 第3節　もつれと2量子ビット ─────────────────────────────────
def kets(s):
    v = np.array([1], dtype=complex)
    m = {'0': k0, '1': k1, '+': kp, '-': km}
    for ch in s:
        v = np.kron(v, m[ch])
    return v


CNOT = np.array([[1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1], [0, 0, 1, 0]], dtype=complex)
I4 = np.eye(4, dtype=complex)
Pp = (kets('00') + kets('11')) / math.sqrt(2)
Pm = (kets('00') - kets('11')) / math.sqrt(2)
Sp = (kets('01') + kets('10')) / math.sqrt(2)
Sm = (kets('01') - kets('10')) / math.sqrt(2)
bells = [Pp, Sp, Pm, Sm]
check("3 ステップ2：(H⊗I)|00⟩ = (|00⟩+|10⟩)/√2、A⊗B は A の成分ごとに B を並べた行列",
      close(np.kron(H_, I2) @ kets('00'), (kets('00') + kets('10')) / math.sqrt(2))
      and close(np.kron(X, Z)[0:2, 2:4], Z))
check("3 定義：CNOT はユニタリで CNOT² = I、CNOT = |0⟩⟨0|⊗I + |1⟩⟨1|⊗X、|10⟩ → |11⟩",
      close(CNOT.conj().T @ CNOT, I4) and close(CNOT @ CNOT, I4)
      and close(CNOT, np.kron(np.outer(k0, k0), I2) + np.kron(np.outer(k1, k1), X)) and close(CNOT @ kets('10'), kets('11')))
circ = CNOT @ np.kron(H_, I2)
check("3 定義：CNOT(H⊗I) が |00⟩,|01⟩,|10⟩,|11⟩ を Φ+, Ψ+, Φ−, Ψ− に移す",
      all(close(circ @ kets(s), b) for s, b in zip(('00', '01', '10', '11'), bells)))
G = np.array([[np.vdot(a, b) for b in bells] for a in bells])
check("3 式を読む：4つのベル状態は正規直交", close(G, I4))
check("3 ステップ4：Φ+ の c00 c11 − c01 c10 = 1/2", abs(Pp[0] * Pp[3] - Pp[1] * Pp[2] - 0.5) < 1e-15)
check("3 式を読む：Ψ− は1重項 (|↑↓⟩−|↓↑⟩)/√2、Ψ+ は3重項の (|↑↓⟩+|↓↑⟩)/√2", close(Sm, (kets('01') - kets('10')) / math.sqrt(2)))
check("3 ステップ5：Φ+ = (|++⟩ + |−−⟩)/√2", close(Pp, (kets('++') + kets('--')) / math.sqrt(2)))


def probs(state, basis1, basis2):
    out = {}
    for a, la in zip(basis1, ('a', 'b')):
        for b, lb in zip(basis2, ('a', 'b')):
            out[la + lb] = abs(np.vdot(np.kron(a, b), state))**2
    return out


ZB = (k0, k1)
XB = (kp, km)
pz = probs(Pp, ZB, ZB)
px = probs(Pp, XB, XB)
pzx = probs(Pp, ZB, XB)
check("3 図3.2：Φ+ は ZZ で 00・11 が 1/2、XX で ++・−− が 1/2、ZX で 4 通り 1/4",
      close([pz['aa'], pz['ab'], pz['ba'], pz['bb']], [0.5, 0, 0, 0.5]) and close([px['aa'], px['ab'], px['ba'], px['bb']], [0.5, 0, 0, 0.5])
      and close(list(pzx.values()), [0.25] * 4))
ZZ = np.kron(Z, Z)
XX = np.kron(X, X)
check("3 式を読む：ZZ と XX の相関 Φ+ (+1,+1)、Φ− (+1,−1)、Ψ+ (−1,+1)、Ψ− (−1,−1)",
      close([np.vdot(b, ZZ @ b).real for b in bells], [1, -1, 1, -1]) and close([np.vdot(b, XX @ b).real for b in bells], [1, 1, -1, -1]))
check("3 例題：CNOT |+⟩|−⟩ = |−⟩|−⟩", close(CNOT @ kets('+-'), kets('--')))
check("3 ステップ6：(X⊗I)Φ+ = Ψ+、(Z⊗I)Φ+ = Φ−、(ZX⊗I)Φ+ = Ψ−",
      close(np.kron(X, I2) @ Pp, Sp) and close(np.kron(Z, I2) @ Pp, Pm) and close(np.kron(Z @ X, I2) @ Pp, Sm))
inv = np.kron(H_, I2) @ CNOT
check("3 ステップ7：(H⊗I) CNOT がベル状態を |ab⟩ に戻す",
      all(close(inv @ b, kets(s)) for s, b in zip(('00', '01', '10', '11'), bells)))
check("3.1(1) X⊗I|01⟩ = |11⟩、I⊗X|01⟩ = |00⟩", close(np.kron(X, I2) @ kets('01'), kets('11')) and close(np.kron(I2, X) @ kets('01'), kets('00')))
check("3.1(3) |11⟩ → (|01⟩−|11⟩)/√2 → Ψ−、c00c11 − c01c10 = 1/2",
      close(np.kron(H_, I2) @ kets('11'), (kets('01') - kets('11')) / math.sqrt(2)) and close(circ @ kets('11'), Sm)
      and abs(Sm[0] * Sm[3] - Sm[1] * Sm[2] - 0.5) < 1e-15)


def rho_A(state):
    m = state.reshape(2, 2)
    return m @ m.conj().T


ops = [I2, X, Z, Z @ X]
encoded = [np.kron(o, I2) @ Pp for o in ops]
check("3.2 I, X, Z, ZX で Φ+, Ψ+, Φ−, Ψ−、どれもアリスの量子ビットだけなら I/2（どの向きでも半分ずつ）",
      all(close(e, b) for e, b in zip(encoded, bells)) and all(close(rho_A(e), I2 / 2) for e in encoded))
check("3.3(1)(2) Ψ− = (|−+⟩ − |+−⟩)/√2、ZX で 4 通り 1/4",
      close(Sm, (kets('-+') - kets('+-')) / math.sqrt(2)) and close(list(probs(Sm, ZB, XB).values()), [0.25] * 4))


# ── 第4節　密度行列 ─────────────────────────────────
def dm(states, ps):
    return sum(p * np.outer(s, s.conj()) for s, p in zip(states, ps))


def rvec(rho):
    return np.real([np.trace(rho @ X), np.trace(rho @ Y), np.trace(rho @ Z)])


ok_tr = True
for _ in range(10):
    A = rng.normal(size=(2, 2)) + 1j * rng.normal(size=(2, 2))
    A = A + A.conj().T
    psi = rng.normal(size=2) + 1j * rng.normal(size=2)
    psi /= np.linalg.norm(psi)
    ok_tr &= abs(np.trace(A @ np.outer(psi, psi.conj())) - psi.conj() @ A @ psi) < 1e-12
check("4 ステップ2：tr(A|ψ⟩⟨ψ|) = ⟨ψ|A|ψ⟩（10 組の乱数）", ok_tr)
sts = [v / np.linalg.norm(v) for v in (rng.normal(size=(3, 2)) + 1j * rng.normal(size=(3, 2)))]
rho_r = dm(sts, [0.5, 0.3, 0.2])
ev = np.linalg.eigvalsh(rho_r)
check("4 式を読む：ρ はエルミート、tr ρ = 1、固有値は 0 以上、tr ρ² < 1（3 つの状態を混ぜた例）",
      close(rho_r, rho_r.conj().T) and abs(np.trace(rho_r) - 1) < 1e-12 and ev.min() > -1e-12
      and np.real(np.trace(rho_r @ rho_r)) < 1 and abs(np.real(np.trace(rho_r @ rho_r)) - np.sum(ev**2)) < 1e-12)
rho1 = dm([k0, k1], [0.5, 0.5])
rho2 = np.outer(kp, kp.conj())
check("4 例題：ρ1 = I/2、ρ2 = |+⟩⟨+|、⟨+|ρ|+⟩ は 1/2 と 1、tr ρ² は 1/2 と 1",
      close(rho1, I2 / 2) and close(rho2, np.ones((2, 2)) / 2) and abs(kp.conj() @ rho1 @ kp - 0.5) < 1e-12
      and abs(kp.conj() @ rho2 @ kp - 1) < 1e-12 and abs(np.trace(rho1 @ rho1) - 0.5) < 1e-12 and abs(np.trace(rho2 @ rho2) - 1) < 1e-12)
check("4 ステップ4：|+⟩・|−⟩ の半々も I/2（|0⟩・|1⟩ の半々と同じ）", close(dm([kp, km], [0.5, 0.5]), I2 / 2))
r_ = rvec(rho_r)
ev2 = np.sort(np.linalg.eigvalsh(rho_r))
nr = np.linalg.norm(r_)
check("4 ステップ5：ρ = (I + r·σ)/2（r = tr(ρσ)）、固有値 (1 ± |r|)/2、tr ρ² = (1 + |r|²)/2",
      close(rho_r, (I2 + r_[0] * X + r_[1] * Y + r_[2] * Z) / 2) and close(ev2, [(1 - nr) / 2, (1 + nr) / 2])
      and abs(np.real(np.trace(rho_r @ rho_r)) - (1 + nr**2) / 2) < 1e-12)
n1, n2 = bloch(k0), bloch(kp)
check("4 式を読む：|0⟩ と |+⟩ を 3/4・1/4 で混ぜると r = (1/4, 0, 3/4)（弦の上の点）",
      close(rvec(dm([k0, kp], [0.75, 0.25])), 0.75 * n1 + 0.25 * n2) and close(0.75 * n1 + 0.25 * n2, [0.25, 0, 0.75]))
P0, P1 = np.outer(k0, k0), np.outer(k1, k1)
meas = P0 @ rho_r @ P0 + P1 @ rho_r @ P1
check("4 ステップ6：記録しない 0・1 の測定で対角でない成分が 0、r → (0, 0, r_z)", close(rvec(meas), [0, 0, r_[2]]) and abs(meas[0, 1]) < 1e-15)
rho41 = dm([k0, kp], [0.75, 0.25])
w41, v41 = np.linalg.eigh(rho41)
check("4.1(1)(2) ρ = [[7/8, 1/8], [1/8, 1/8]]、tr ρ² = 13/16、r = (1/4, 0, 3/4)、P(+) = 5/8",
      close(rho41, [[7 / 8, 1 / 8], [1 / 8, 1 / 8]]) and abs(np.trace(rho41 @ rho41) - 13 / 16) < 1e-12
      and close(rvec(rho41), [0.25, 0, 0.75]) and abs(kp.conj() @ rho41 @ kp - 5 / 8) < 1e-12)
check("4.1(3) 固有値 (1 ± √10/4)/2 ≈ 0.895・0.105、固有ベクトルの向きは ±(1,0,3)/√10",
      close(np.sort(w41), [(1 - math.sqrt(10) / 4) / 2, (1 + math.sqrt(10) / 4) / 2]) and abs(w41.max() - 0.895) < 5e-4
      and close(bloch(v41[:, np.argmax(w41)]), np.array([1, 0, 3]) / math.sqrt(10), 1e-10))
rH = rvec(H_ @ rho_r @ H_)
ok_pur = True
for _ in range(10):
    Ar = rng.normal(size=(2, 2)) + 1j * rng.normal(size=(2, 2))
    Uq, _r = np.linalg.qr(Ar)
    rr = Uq @ rho_r @ Uq.conj().T
    ok_pur &= abs(np.trace(rr @ rr) - np.trace(rho_r @ rho_r)) < 1e-12
check("4.2 |+⟩⟨+| を記録せず測ると I/2、HρH の r は (r_z, −r_y, r_x)、ゲートで tr ρ² は変わらない",
      close(P0 @ rho2 @ P0 + P1 @ rho2 @ P1, I2 / 2) and close(rH, [r_[2], -r_[1], r_[0]]) and ok_pur)
r1 = np.outer(Pp, Pp.conj())
r2 = dm([kets('00'), kets('11')], [0.5, 0.5])
same = lambda rho: np.real(kets('++').conj() @ rho @ kets('++') + kets('--').conj() @ rho @ kets('--'))
check("4.3 Φ+ と 00・11 の半々：XX でそろう確率 1 と 1/2、tr ρ² は 1 と 1/2",
      abs(same(r1) - 1) < 1e-12 and abs(same(r2) - 0.5) < 1e-12 and abs(np.trace(r1 @ r1) - 1) < 1e-12 and abs(np.trace(r2 @ r2) - 0.5) < 1e-12)


# ── 第5節　部分系の状態とエントロピー ─────────────────────────────────
def ptrace_B(rho, dA=2, dB=2):
    return np.einsum('ijkj->ik', rho.reshape(dA, dB, dA, dB))


def ptrace_A(rho, dA=2, dB=2):
    return np.einsum('ijil->jl', rho.reshape(dA, dB, dA, dB))


def S_vn(rho):
    w = np.linalg.eigvalsh(rho)
    w = w[w > 1e-15]
    return float(-np.sum(w * np.log(w)))


ok_pt = True
for _ in range(10):
    M = rng.normal(size=(4, 4)) + 1j * rng.normal(size=(4, 4))
    rho = M @ M.conj().T
    rho /= np.trace(rho)
    O = rng.normal(size=(2, 2)) + 1j * rng.normal(size=(2, 2))
    ok_pt &= abs(np.trace(ptrace_B(rho) @ O) - np.trace(rho @ np.kron(O, I2))) < 1e-12
check("5 ステップ1・2：tr(ρ_A O) = tr(ρ (O⊗I))（(ρ_A)_ik = Σ_j ρ_ij,kj、10 組の乱数）", ok_pt)
ra = dm([k0, kp], [0.3, 0.7])
rb = dm([k1, km], [0.6, 0.4])
check("5 式を読む：積の形 ρ1⊗ρ2 なら ρ_A = ρ1", close(ptrace_B(np.kron(ra, rb)), ra))
ok_cc = True
ok_det = True
ok_eq = True
for _ in range(10):
    psi = rng.normal(size=4) + 1j * rng.normal(size=4)
    psi /= np.linalg.norm(psi)
    C = psi.reshape(2, 2)
    rA = ptrace_B(np.outer(psi, psi.conj()))
    rB = ptrace_A(np.outer(psi, psi.conj()))
    ok_cc &= close(rA, C @ C.conj().T)
    d = abs(np.linalg.det(C))
    ok_det &= abs(np.trace(rA @ rA) - (1 - 2 * d**2)) < 1e-12 and close(np.sort(np.linalg.eigvalsh(rA)), [(1 - math.sqrt(1 - 4 * d**2)) / 2, (1 + math.sqrt(1 - 4 * d**2)) / 2])
    ok_eq &= abs(S_vn(rA) - S_vn(rB)) < 1e-10
check("5 式を読む：純粋な状態では ρ_A = C C†（10 個の乱数の状態）", ok_cc)
check("5 ステップ4：tr ρ_A² = 1 − 2|det C|²、固有値 (1 ± √(1 − 4|det C|²))/2（10 個）", ok_det)
check("5 ステップ6：全体が純粋なら S(ρ_A) = S(ρ_B)（10 個）", ok_eq)
check("5 ステップ3：Φ+ の ρ_A = I/2、|a⟩|b⟩ の ρ_A = |a⟩⟨a|",
      close(ptrace_B(np.outer(Pp, Pp.conj())), I2 / 2) and close(ptrace_B(np.outer(kets('+1'), kets('+1').conj())), np.outer(kp, kp.conj())))
check("5 式を読む：S(純粋) = 0、S(I/d) = ln d（d = 2, 4, 8）",
      abs(S_vn(np.outer(kp, kp.conj()))) < 1e-12 and all(abs(S_vn(np.eye(d) / d) - math.log(d)) < 1e-12 for d in (2, 4, 8)))
ok_al = True
for a in np.linspace(0.05, 1.5, 9):
    psi = math.cos(a) * kets('00') + math.sin(a) * kets('11')
    rA = ptrace_B(np.outer(psi, psi.conj()))
    c2, s2 = math.cos(a)**2, math.sin(a)**2
    ok_al &= abs(S_vn(rA) - (-c2 * math.log(c2) - s2 * math.log(s2))) < 1e-12 and close(rvec(rA), [0, 0, math.cos(2 * a)])
psi = (kets('00') + kets('11')) / math.sqrt(2)
check("5 ステップ6・図5.1：cos α|00⟩ + sin α|11⟩ で S = −c² ln c² − s² ln s²、ρ_A の点 (0, 0, cos 2α)、α = π/4 で ln 2",
      ok_al and abs(S_vn(ptrace_B(np.outer(psi, psi.conj()))) - math.log(2)) < 1e-12)
psi51 = (kets('00') + kets('01') + kets('10')) / math.sqrt(3)
r51A = ptrace_B(np.outer(psi51, psi51.conj()))
r51B = ptrace_A(np.outer(psi51, psi51.conj()))
w51 = np.sort(np.linalg.eigvalsh(r51A))
check("5.1(1) A を ± で測って + が出る確率 ⟨+|ρ_A|+⟩ = (2+1+1+1)/6 = 5/6", abs((2 + 1 + 1 + 1) / 6 - 5 / 6) < 1e-15 and abs(np.real(np.vdot(np.array([1, 1]) / math.sqrt(2), (np.array([[2, 1], [1, 1]]) / 3) @ (np.array([1, 1]) / math.sqrt(2)))) - 5 / 6) < 1e-12)
check("5.1 ρ_A = ρ_B = [[2,1],[1,1]]/3、tr ρ_A² = 7/9、固有値 ≈ 0.873・0.127、S ≈ 0.381（≈ 0.55 ビット）",
      close(r51A, np.array([[2, 1], [1, 1]]) / 3) and close(r51B, r51A) and abs(np.trace(r51A @ r51A) - 7 / 9) < 1e-12
      and close(w51, [(1 - math.sqrt(5) / 3) / 2, (1 + math.sqrt(5) / 3) / 2]) and abs(w51[1] - 0.873) < 5e-4
      and abs(S_vn(r51A) - 0.381) < 5e-4 and abs(S_vn(r51A) / math.log(2) - 0.55) < 0.005)
r2 = dm([kets('00'), kets('11')], [0.5, 0.5])
check("5.2 Ψ− の ρ_A = I/2（S = ln 2）、|+⟩|0⟩ の ρ_A = |+⟩⟨+|・ρ_B = |0⟩⟨0|、00・11 の半々は ρ_A = I/2 で S(ρ) = ln 2",
      close(ptrace_B(np.outer(Sm, Sm.conj())), I2 / 2) and abs(S_vn(ptrace_B(np.outer(Sm, Sm.conj()))) - math.log(2)) < 1e-12
      and close(ptrace_B(np.outer(kets('+0'), kets('+0').conj())), np.outer(kp, kp.conj()))
      and close(ptrace_A(np.outer(kets('+0'), kets('+0').conj())), np.outer(k0, k0))
      and close(ptrace_B(r2), I2 / 2) and abs(S_vn(r2) - math.log(2)) < 1e-12)
s53 = -(0.9 * math.log(0.9) + 0.1 * math.log(0.1))
check("5.3 固有値 0.9・0.1 で S ≈ 0.325（≈ 0.47 ビット）、I/2^n で n ln 2、10^23 個で k_B S ≈ 0.96 J/K",
      abs(s53 - 0.325) < 5e-4 and abs(s53 / math.log(2) - 0.47) < 0.005 and abs(S_vn(np.eye(8) / 8) - 3 * math.log(2)) < 1e-12
      and abs(1e23 * 1.380649e-23 * math.log(2) - 0.96) < 0.005)


# ── 第6節　量子テレポーテーション ─────────────────────────────────
def same_up_to_phase(a, b, tol=1e-10):
    a = np.asarray(a, dtype=complex)
    b = np.asarray(b, dtype=complex)
    return abs(abs(np.vdot(a, b)) - np.linalg.norm(a) * np.linalg.norm(b)) < tol


check("6 ステップ2：|00⟩ = (Φ+ + Φ−)/√2、|11⟩ = (Φ+ − Φ−)/√2、|01⟩ = (Ψ+ + Ψ−)/√2、|10⟩ = (Ψ+ − Ψ−)/√2",
      close(kets('00'), (Pp + Pm) / math.sqrt(2)) and close(kets('11'), (Pp - Pm) / math.sqrt(2))
      and close(kets('01'), (Sp + Sm) / math.sqrt(2)) and close(kets('10'), (Sp - Sm) / math.sqrt(2)))
ok_dec = True
ok_circ = True
ok_avg = True
for _ in range(10):
    psi = rng.normal(size=2) + 1j * rng.normal(size=2)
    psi /= np.linalg.norm(psi)
    total = np.kron(psi, Pp)
    rhs = 0.5 * (np.kron(Pp, psi) + np.kron(Pm, Z @ psi) + np.kron(Sp, X @ psi) + np.kron(Sm, X @ Z @ psi))
    ok_dec &= close(total, rhs)
    st = np.kron(np.kron(H_, I2), I2) @ np.kron(CNOT, I2) @ total
    bob_avg = np.zeros((2, 2), dtype=complex)
    for m1 in (0, 1):
        for m2 in (0, 1):
            proj = np.kron(kets(str(m1) + str(m2)).conj(), I2)
            bob = proj @ st
            pr = np.vdot(bob, bob).real
            ok_circ &= abs(pr - 0.25) < 1e-12
            bob = bob / math.sqrt(pr)
            bob_avg += 0.25 * np.outer(bob, bob.conj())
            fixed = np.linalg.matrix_power(Z, m1) @ np.linalg.matrix_power(X, m2) @ bob
            ok_circ &= same_up_to_phase(fixed, psi)
    ok_avg &= close(bob_avg, I2 / 2)
check("6 ステップ2：|ψ⟩|Φ+⟩ = ½[Φ+ ψ + Φ− Zψ + Ψ+ Xψ + Ψ− XZψ]（10 個の乱数の状態）", ok_dec)
check("6 ステップ3・4：回路（CNOT・H・測定）で各結果の確率 1/4、Z^{m1} X^{m2} でボブが |ψ⟩（10 個）", ok_circ)
check("6 ステップ5：2ビットが届く前のボブは I/2（10 個）", ok_avg)
r6 = np.array([0.3, -0.5, 0.81])
check("6 図6.2：r、(−rx,−ry,rz)、(rx,−ry,−rz)、(−rx,ry,−rz) の平均は 0、それぞれ Z・X・XZ の向き",
      close((r6 + r6 * [-1, -1, 1] + r6 * [1, -1, -1] + r6 * [-1, 1, -1]) / 4, [0, 0, 0])
      and close(bloch(Z @ np.array([0.6, 0.8j])), bloch(np.array([0.6, 0.8j])) * [-1, -1, 1])
      and close(bloch(X @ Z @ np.array([0.6, 0.8j])), bloch(np.array([0.6, 0.8j])) * [-1, 1, -1]))
psi1 = k1
bobs = [psi1, Z @ psi1, X @ psi1, X @ Z @ psi1]
check("6 例題：|ψ⟩ = |1⟩ でボブは |1⟩、−|1⟩、|0⟩、−|0⟩、補正で |1⟩",
      close(bobs[0], k1) and close(bobs[1], -k1) and close(bobs[2], k0) and close(bobs[3], -k0)
      and close(Z @ X @ bobs[3], k1))
bp = [kp, Z @ kp, X @ kp, X @ Z @ kp]
fixes = [I2, Z, X, Z @ X]
check("6.1(2) |ψ⟩ = |+⟩：ボブは |+⟩、|−⟩、|+⟩、−|−⟩ で、補正のあと |+⟩",
      close(bp[1], km) and close(bp[2], kp) and close(bp[3], -km) and all(close(f @ b, kp) for f, b in zip(fixes, bp)))
ok62 = True
for _ in range(5):
    psi = rng.normal(size=2) + 1j * rng.normal(size=2)
    psi /= np.linalg.norm(psi)
    total = np.kron(psi, Sm)
    rhs = 0.5 * (np.kron(Pp, X @ Z @ psi) + np.kron(Pm, X @ psi) + np.kron(Sp, -(Z @ psi)) + np.kron(Sm, -psi))
    ok62 &= close(total, rhs)
check("6.2 Ψ− を分け合うと：Φ+ → XZψ（X のあと Z で直す）、Φ− → Xψ、Ψ+ → −Zψ、Ψ− → −ψ（5 個）", ok62)
st4 = np.kron(Pp, Pp)
proj23 = np.kron(np.kron(I2, Pp.conj()), I2)
psi14 = proj23 @ st4
check("6.3 ボブが 2・3 で Φ+ を出すと 1・4 は Φ+（確率 1/4）",
      abs(np.vdot(psi14, psi14).real - 0.25) < 1e-12 and close(psi14 / 0.5, Pp))


# ── 第7節　複製不可能定理と量子鍵配送 ─────────────────────────────────
import itertools
out71 = CNOT @ kets('+0')
check("7 ステップ1・7.1(1)：CNOT|+⟩|0⟩ = Φ+、|+⟩|+⟩ との内積は 1/√2", close(out71, Pp) and abs(np.vdot(kets('++'), out71) - 1 / math.sqrt(2)) < 1e-12)
check("7.1(2) ⟨0|+⟩ = 1/√2 ≠ (1/√2)² = 1/2", abs(np.vdot(k0, kp) - 1 / math.sqrt(2)) < 1e-12 and abs(np.vdot(k0, kp)**2 - 0.5) < 1e-12)
alice = [1, 0, 0, 1, 1, 0, 1, 0]
abase = 'ZXXZXZXZ'
bbase = 'ZZXXXXZZ'
key = [a for a, x, y in zip(alice, abase, bbase) if x == y]
alice2 = [1, 1, 0, 1, 0, 0, 1, 1, 0, 1]
abase2 = 'ZZXXZXZXXZ'
bbase2 = 'ZXXZZXXXZZ'
key2 = [a for a, x, y in zip(alice2, abase2, bbase2) if x == y]
pos2 = [i + 1 for i, (x, y) in enumerate(zip(abase2, bbase2)) if x == y]
check("7 ステップ4の表：鍵は 1, 0, 1, 0（位置 1・3・5・8）、7.2(1)：位置 1・3・5・6・8・10 で鍵は 1, 0, 0, 0, 1, 1",
      key == [1, 0, 1, 0] and key2 == [1, 0, 0, 0, 1, 1] and pos2 == [1, 3, 5, 6, 8, 10])
basis = {'Z': (k0, k1), 'X': (kp, km)}
err = 0.0
for ab, bit, eb in itertools.product('ZX', (0, 1), 'ZX'):
    sent = basis[ab][bit]
    for eo in (0, 1):
        pe = abs(np.vdot(basis[eb][eo], sent))**2
        resent = basis[eb][eo]
        pb_wrong = abs(np.vdot(basis[ab][1 - bit], resent))**2
        err += 0.5 * 0.5 * 0.5 * pe * pb_wrong
check("7 ステップ5：イブがでたらめな基底で測ってつくり直すと、鍵の誤りの割合は 1/4（すべての場合を数える）", abs(err - 0.25) < 1e-12)
check("7 ステップ5・7.2(3)：(3/4)^50 ≈ 6×10⁻⁷、(3/4)^30 ≈ 1.8×10⁻⁴",
      abs(0.75**50 / 1e-7 - 5.66) < 0.01 and abs(0.75**30 / 1e-4 - 1.78) < 0.01)
vals = {a * (b - bp) + ap * (b + bp) for a, ap, b, bp in itertools.product((1, -1), repeat=4)}
check("7 ステップ7・7.3(1)：A(B − B′) + A′(B + B′) は ±2 だけ", vals == {2, -2})


def nsig(th_deg):
    th = math.radians(th_deg)
    return math.cos(th) * Z + math.sin(th) * X


def Ecorr(rho, ta, tb):
    return np.real(np.trace(rho @ np.kron(nsig(ta), nsig(tb))))


rho_s = np.outer(Sm, Sm.conj())
ok_e = all(abs(Ecorr(rho_s, ta, tb) + math.cos(math.radians(ta - tb))) < 1e-12 for ta, tb in [(0, 45), (90, 135), (30, 200)])
S_s = Ecorr(rho_s, 0, 45) - Ecorr(rho_s, 0, 135) + Ecorr(rho_s, 90, 45) + Ecorr(rho_s, 90, 135)
rho_e = dm([kets('01'), kets('10')], [0.5, 0.5])
ok_e2 = all(abs(Ecorr(rho_e, ta, tb) + math.cos(math.radians(ta)) * math.cos(math.radians(tb))) < 1e-12 for ta, tb in [(0, 45), (90, 135), (30, 200)])
S_e = Ecorr(rho_e, 0, 45) - Ecorr(rho_e, 0, 135) + Ecorr(rho_e, 90, 45) + Ecorr(rho_e, 90, 135)
check("7 式を読む・7.3(2)：1重項で E = −cos(θa − θb)、S = −2√2 ≈ −2.83（状態から計算）",
      ok_e and abs(S_s + 2 * math.sqrt(2)) < 1e-12)
Sth = lambda tb: Ecorr(rho_s, 0, tb) - Ecorr(rho_s, 0, tb + 90) + Ecorr(rho_s, 90, tb) + Ecorr(rho_s, 90, tb + 90)
check("7.3(2) a = 0°、a′ = 90°、b′ = θ_b + 90° で S = −2√2 sin(θ_b + 45°)、|S| の最大 2√2 は θ_b = 45°",
      all(abs(Sth(tb) + 2 * math.sqrt(2) * math.sin(math.radians(tb + 45))) < 1e-12 for tb in (0, 20, 45, 100, 250))
      and max(range(0, 180), key=lambda tb: abs(Sth(tb))) == 45)
check("7.3(3) |01⟩・|10⟩ の半々で E = −cos θa cos θb、S = −√2 ≈ −1.41（|S| ≤ 2）",
      ok_e2 and abs(S_e + math.sqrt(2)) < 1e-12)


# ── 第8節　量子アルゴリズム ─────────────────────────────────
def Hn(n):
    M = np.array([[1.0 + 0j]])
    for _ in range(n):
        M = np.kron(M, H_)
    return M


def basis_vec(x, N):
    v = np.zeros(N, dtype=complex)
    v[x] = 1
    return v


def U_oracle(f, n):
    N = 2**n
    U = np.zeros((2 * N, 2 * N), dtype=complex)
    for x in range(N):
        for y in (0, 1):
            U[2 * x + (y ^ f(x)), 2 * x + y] = 1
    return U


ok_s = all(close(Hn(n) @ basis_vec(0, 2**n), np.ones(2**n) / math.sqrt(2**n)) for n in (1, 2, 3, 4))
check("8 ステップ1：H^{⊗n}|0…0⟩ = (1/√N) Σ|x⟩（n = 1〜4）", ok_s)
rng8 = np.random.default_rng(8)
ftab = rng8.integers(0, 2, 8)
f_r = lambda x: int(ftab[x])
U3 = U_oracle(f_r, 3)
ok_kick = all(close(U3 @ np.kron(basis_vec(x, 8), km), (-1)**f_r(x) * np.kron(basis_vec(x, 8), km)) for x in range(8))
check("8 ステップ2・8.1(2)：U_f はユニタリで、U_f|x⟩|−⟩ = (−1)^{f(x)}|x⟩|−⟩（でたらめな f、n = 3）",
      close(U3.conj().T @ U3, np.eye(16)) and ok_kick)
res = []
for f0, f1 in [(0, 0), (0, 1), (1, 0), (1, 1)]:
    Of = np.diag([(-1)**f0, (-1)**f1]).astype(complex)
    res.append(H_ @ Of @ H_ @ k0)
check("8 ステップ3・8.1(1)：HO_fH|0⟩ は |0⟩、|1⟩、−|1⟩、−|0⟩（定数で 0、つり合いで 1）",
      close(res[0], k0) and close(res[1], k1) and close(res[2], -k1) and close(res[3], -k0))
U1 = U_oracle(lambda x: x, 1)
ok_dz = all(close(U1 @ np.kron(v, km), np.kron(Z @ v, km)) for v in (k0, k1))
check("8 式を読む：f(x) = x で O_f = Z、HZH = X", ok_dz and close(H_ @ Z @ H_, X))
n3, N8 = 3, 8
s8 = np.ones(N8) / math.sqrt(N8)
D8 = 2 * np.outer(s8, s8) - np.eye(N8)
P0 = 2 * np.outer(basis_vec(0, N8), basis_vec(0, N8)) - np.eye(N8)
check("8 ステップ4：D = H^{⊗n}(2|0…0⟩⟨0…0| − I)H^{⊗n} = 2|s⟩⟨s| − I（n = 3）", close(Hn(n3) @ P0 @ Hn(n3), D8))
a_r = rng8.normal(size=N8) + 1j * rng8.normal(size=N8)
check("8 ステップ5：D は係数を a_x → 2ā − a_x に変える（でたらめな係数）", close(D8 @ a_r, 2 * a_r.mean() - a_r))


def grover_run(N, ws, k):
    s = np.ones(N, dtype=complex) / math.sqrt(N)
    Ow = np.eye(N, dtype=complex)
    for w in ws:
        Ow[w, w] = -1
    D = 2 * np.outer(s, s.conj()) - np.eye(N)
    v = s.copy()
    for _ in range(k):
        v = D @ (Ow @ v)
    return v


ok_rot = True
for N, w in [(8, 5), (64, 17), (16, 0)]:
    th8 = math.asin(1 / math.sqrt(N))
    sprime = np.array([0 if x == w else 1 for x in range(N)], dtype=complex) / math.sqrt(N - 1)
    for k in range(0, 12):
        target = math.sin((2 * k + 1) * th8) * basis_vec(w, N) + math.cos((2 * k + 1) * th8) * sprime
        ok_rot &= close(grover_run(N, [w], k), target, 1e-10)
check("8 ステップ6・定理：G^k|s⟩ = sin((2k+1)θ)|w⟩ + cos((2k+1)θ)|s′⟩（N = 8, 16, 64、k = 0〜11）", ok_rot)
v_ow = s8.copy()
v_ow[5] *= -1
v_d = D8 @ v_ow
check("8 図8.1 (b)：N = 8 で 0.354 → O_w のあと平均 0.265 → D のあと 0.884 と 0.177",
      abs(s8[0] - 0.354) < 5e-4 and abs(v_ow.mean().real - 0.265) < 5e-4
      and abs(v_d[5].real - 0.884) < 5e-4 and abs(v_d[0].real - 0.177) < 5e-4)
v4 = grover_run(4, [1], 1)
check("8 例題：N = 4 で θ = 30°、1回で目印の係数が 1（O_w のあとの平均 1/4）",
      abs(math.degrees(math.asin(0.5)) - 30) < 1e-12 and close(v4, basis_vec(1, 4))
      and abs(np.mean([0.5, -0.5, 0.5, 0.5]) - 0.25) < 1e-15)
th64 = math.asin(1 / 8)
P64 = [abs(grover_run(64, [17], k)[17])**2 for k in range(17)]
check("8 ステップ7・図8.2：N = 64 で θ ≈ 0.1253、π/(4θ) − 1/2 ≈ 5.77、k = 6 で確率 ≈ 0.997（最大）、k = 12 でほぼ 0",
      abs(th64 - 0.1253) < 5e-5 and abs(math.pi / (4 * th64) - 0.5 - 5.77) < 0.005
      and int(np.argmax(P64)) == 6 and abs(P64[6] - 0.997) < 5e-4 and P64[12] < 1e-3)
check("8 ステップ8：N = 2^30 ≈ 10^9 で (π/4)·2^15 ≈ 2.6×10⁴、ふつうは平均 N/2 ≈ 5×10⁸",
      round(math.pi / 4 * 2**15, -3) == 26000 and abs(2**30 / 2 / 5e8 - 1) < 0.08)
# 確認問題 8.2
v1 = grover_run(4, [2], 1)
D4 = 2 * np.full((4, 4), 0.25) - np.eye(4)
D4_text = 0.5 * np.array([[-1, 1, 1, 1], [1, -1, 1, 1], [1, 1, -1, 1], [1, 1, 1, -1]])
v2 = grover_run(4, [2], 2)
check("8.2 (1)(2)：w = 2 で O_w のあと (1/2, 1/2, −1/2, 1/2)、平均 1/4、D のあと |10⟩。D は対角 −1/2・ほか 1/2",
      close(v1, basis_vec(2, 4)) and close(D4, D4_text) and close(D4_text @ np.array([0.5, 0.5, -0.5, 0.5]), basis_vec(2, 4)))
check("8.2 (3)：もう1回で目印 1/2・ほか −1/2、確率 1/4 = sin²150°",
      close(v2, np.array([-0.5, -0.5, 0.5, -0.5])) and abs(abs(v2[2])**2 - 0.25) < 1e-12
      and abs(math.sin(math.radians(150))**2 - 0.25) < 1e-12)
# 確認問題 8.3
thM = math.asin(1 / 1024)
kbest = round(math.pi / (4 * thM) - 0.5)
Pk = lambda k: math.sin((2 * k + 1) * thM)**2
dev = (2 * kbest + 1) * thM - math.pi / 2
check("8.3 (1)：θ ≈ 9.77×10⁻⁴、π/(4θ) − 1/2 ≈ 803.7、k = 804（803・805 より大きい）、1609θ ≈ 1.5713、ずれ ≈ 4.9×10⁻⁴、確率 ≈ 1 − 2.4×10⁻⁷",
      abs(thM / 9.77e-4 - 1) < 1e-3 and abs(math.pi / (4 * thM) - 0.5 - 803.7) < 0.05 and kbest == 804
      and Pk(804) > Pk(803) and Pk(804) > Pk(805) and abs(1609 * thM - 1.5713) < 5e-5
      and abs(dev / 4.9e-4 - 1) < 0.02 and abs((1 - Pk(804)) / 2.4e-7 - 1) < 0.03)
thM4 = math.asin(1 / 512)
P_m4 = [sum(abs(grover_run(64, [3, 20, 41, 60], k)[w])**2 for w in (3, 20, 41, 60)) for k in range(8)]
ok_m4 = all(abs(P_m4[k] - math.sin((2 * k + 1) * math.asin(1 / 4))**2) < 1e-10 for k in range(8))
check("8.3 (2)：目印 M 個で sin θ = √(M/N)（N = 64、M = 4 で計算して確かめる）、N = 2^20・M = 4 で (π/4)·512 − 1/2 ≈ 401.6",
      ok_m4 and abs(math.sqrt(4 / 2**20) - 1 / 512) < 1e-15 and abs(math.pi / 4 * 512 - 0.5 - 401.6) < 0.05
      and round(math.pi / (4 * thM4) - 0.5) == 402)
check("8.3 (3)：平均 (N+1)/2 ≈ 5.2×10⁵、804 回の約 650 倍",
      abs((2**20 + 1) / 2 / 5.2e5 - 1) < 0.01 and abs((2**20 + 1) / 2 / 804 / 650 - 1) < 0.01)


# ── 第9節　量子フーリエ変換 ─────────────────────────────────
from fractions import Fraction


def QFT(N):
    return np.array([[np.exp(2j * math.pi * x * y / N) for x in range(N)] for y in range(N)]) / math.sqrt(N)


def Rk(k):
    return np.diag([1, np.exp(2j * math.pi / 2**k)])


def op_on(n, q, U):
    # n 量子ビットの q 番目（0 から数える。左がいちばん上の桁）に U をかける
    M = np.array([[1.0 + 0j]])
    for i in range(n):
        M = np.kron(M, U if i == q else I2)
    return M


def ctrl_phase(n, c, tq, k):
    N = 2**n
    D = np.ones(N, dtype=complex)
    for x in range(N):
        bits = [(x >> (n - 1 - i)) & 1 for i in range(n)]
        if bits[c] and bits[tq]:
            D[x] = np.exp(2j * math.pi / 2**k)
    return np.diag(D)


def swap_q(n, a, b):
    N = 2**n
    P = np.zeros((N, N), dtype=complex)
    for x in range(N):
        bits = [(x >> (n - 1 - i)) & 1 for i in range(n)]
        bits[a], bits[b] = bits[b], bits[a]
        y = sum(bt << (n - 1 - i) for i, bt in enumerate(bits))
        P[y, x] = 1
    return P


def qft_circuit(n):
    U = np.eye(2**n, dtype=complex)
    for q in range(n):
        U = op_on(n, q, H_) @ U
        for c in range(q + 1, n):
            U = ctrl_phase(n, c, q, c - q + 1) @ U
    for q in range(n // 2):
        U = swap_q(n, q, n - 1 - q) @ U
    return U


ok_geo = all(abs(sum(np.exp(2j * math.pi * (l - j) * n_ / 8) for n_ in range(8)) - (8 if j == l else 0)) < 1e-12
             for j in range(8) for l in range(8))
check("9 思い出そう：Σ_n e^{2πi(l−j)n/N} は j = l で N、ほかで 0（N = 8）", ok_geo)
check("9 ステップ2：F はユニタリ（N = 2, 4, 8, 16）、N = 2 で F = H、F† は指数の符号が −",
      all(close(QFT(N).conj().T @ QFT(N), np.eye(N)) for N in (2, 4, 8, 16)) and close(QFT(2), H_)
      and close(QFT(8).conj().T, np.array([[np.exp(-2j * math.pi * x * y / 8) for y in range(8)] for x in range(8)]) / math.sqrt(8)))
F4_text = 0.5 * np.array([[1, 1, 1, 1], [1, 1j, -1, -1j], [1, -1, 1, -1], [1, -1j, -1, 1j]])
check("9 例題（量子ビット2個）：F の成分 i^{xy}/2、F|1⟩ = (1, i, −1, −i)/2、確率は 1/4 ずつ",
      close(QFT(4), F4_text) and close(QFT(4)[:, 1], np.array([1, 1j, -1, -1j]) / 2)
      and np.allclose(abs(QFT(4))**2, 0.25))


def binfrac(bits):
    return sum(b / 2**(i + 1) for i, b in enumerate(bits))


def qft_product(bits):
    n = len(bits)
    v = np.array([1.0 + 0j])
    for l in range(1, n + 1):
        ph = binfrac(bits[n - l:])
        v = np.kron(v, np.array([1, np.exp(2j * math.pi * ph)]) / math.sqrt(2))
    return v


ok_prod = True
for n in (1, 2, 3, 4):
    N = 2**n
    for x in range(N):
        bits = [(x >> (n - 1 - i)) & 1 for i in range(n)]
        ok_prod &= close(QFT(N) @ basis_vec(x, N), qft_product(bits))
check("9 ステップ3・定理：F|x₁…xₙ⟩ = ⊗_l (|0⟩ + e^{2πi(0.x_{n−l+1}…x_n)}|1⟩)/√2（n = 1〜4 のすべての x）", ok_prod)
check("9 式を読む：n = 2、x = 1 で (|0⟩ − |1⟩)(|0⟩ + i|1⟩)/2 = (1, i, −1, −i)/2",
      close(np.kron(np.array([1, -1]), np.array([1, 1j])) / 2, np.array([1, 1j, -1, -1j]) / 2))
check("9 ステップ4・図9.1：R₁ = Z、R₂ = S、R₃ = T、H と制御つき R と SWAP の回路が F に一致（n = 2, 3, 4）",
      close(Rk(1), Z) and close(Rk(2), np.diag([1, 1j])) and close(Rk(3), np.diag([1, np.exp(1j * math.pi / 4)]))
      and all(close(qft_circuit(n), QFT(2**n)) for n in (2, 3, 4)))
check("9 ステップ5・9.2(3)：n(n+1)/2 は n = 3 で 6、n = 10 で 55、n = 20 で 210、n = 30 で 465。N log₂N は 10240、≈ 2.1×10⁷、≈ 3.2×10¹⁰",
      [n * (n + 1) // 2 for n in (3, 10, 20, 30)] == [6, 55, 210, 465] and 1024 * 10 == 10240 and round(2**20 * 20 / 1e7, 1) == 2.1
      and abs(2**30 * 30 / 3.2e10 - 1) < 0.01)


def periodic_state(N, r, x0):
    v = np.zeros(N, dtype=complex)
    for x in range(x0, N, r):
        v[x] = 1
    return v / np.linalg.norm(v)


ok_per = True
for N, r in [(16, 4), (16, 2), (32, 8), (64, 16)]:
    for x0 in range(r):
        P = abs(QFT(N) @ periodic_state(N, r, x0))**2
        expect = np.array([1 / r if y % (N // r) == 0 else 0 for y in range(N)])
        ok_per &= np.allclose(P, expect, atol=1e-12)
check("9 ステップ6：r が N を割り切ると、y = kN/r だけが確率 1/r で出る（ずらし x₀ によらない）", ok_per)
u16 = QFT(16) @ periodic_state(16, 4, 1)
check("9 例題（周期4）：y = 0, 4, 8, 12 の確率振幅は (1/8)e^{2πiy/16}×4、確率 1/4 ずつ、y/16 = 1/4、3/4、1/2",
      all(abs(u16[y] - 0.5 * np.exp(2j * math.pi * y / 16)) < 1e-12 for y in (0, 4, 8, 12))
      and Fraction(4, 16) == Fraction(1, 4) and Fraction(12, 16) == Fraction(3, 4) and Fraction(8, 16) == Fraction(1, 2))
fx = [pow(7, x, 15) for x in range(16)]
vals = sorted(set(fx))
ok_meas = all(abs(fx.count(c) / 16 - 0.25) < 1e-12 for c in vals) and [x for x in range(16) if fx[x] == 7] == [1, 5, 9, 13]
check("9 ステップ7・例題（15）：7^x mod 15 の値 1, 7, 4, 13 は 1/4 ずつ、7 が出ると x = 1, 5, 9, 13 が残る", ok_meas and vals == [1, 4, 7, 13])
check("9 例題（15）：周期 4（7⁴ = 2401 = 160×15 + 1）、gcd(48, 15) = 3、gcd(50, 15) = 5",
      fx[:5] == [1, 7, 4, 13, 1] and 7**4 == 160 * 15 + 1 and math.gcd(48, 15) == 3 and math.gcd(50, 15) == 5 and 49 % 15 == 4)
P64c = abs(QFT(64) @ periodic_state(64, 6, 0))**2
p64_fig = [0.1719, 0.0002, 0.0002, 0.0002, 0.0002, 0.0003, 0.0005, 0.0007, 0.0014, 0.0038, 0.0258, 0.1150, 0.0083, 0.0032, 0.0020, 0.0015, 0.0014, 0.0015, 0.0020, 0.0032, 0.0083, 0.1150, 0.0258, 0.0038, 0.0014, 0.0007, 0.0005, 0.0003, 0.0002, 0.0002, 0.0002, 0.0002, 0.1719, 0.0002, 0.0002, 0.0002, 0.0002, 0.0003, 0.0005, 0.0007, 0.0014, 0.0038, 0.0258, 0.1150, 0.0083, 0.0032, 0.0020, 0.0015, 0.0014, 0.0015, 0.0020, 0.0032, 0.0083, 0.1150, 0.0258, 0.0038, 0.0014, 0.0007, 0.0005, 0.0003, 0.0002, 0.0002, 0.0002, 0.0002]
peaks = sorted(int(i) for i in np.argsort(-P64c)[:6])
check("9 ステップ9・図9.2 (c)：N = 64、r = 6（11項）で、確率の大きい y は 0, 11, 21, 32, 43, 53（N/r ≈ 10.67 の整数倍の近く）。図の値と一致",
      peaks == [0, 11, 21, 32, 43, 53] and np.allclose(P64c, p64_fig, atol=6e-5) and len(range(0, 64, 6)) == 11)
# N ≥ M²（M = 21 → N = 512）で、出やすい y から分母 21 未満の近い分数で r の約数が出る
P512 = abs(QFT(512) @ periodic_state(512, 6, 0))**2
ok_cf = True
for k in range(6):
    y = round(k * 512 / 6)
    fr = Fraction(y, 512).limit_denominator(20)
    ok_cf &= (fr == Fraction(k, 6)) and abs(y / 512 - k / 6) <= 1 / (2 * 512) and P512[y] > 4 / (math.pi**2 * 6)
    # 分母が 21 より小さく、y/N との差が 1/(2N) 以下の分数は k/6 だけ
    near = {Fraction(a_, b_) for b_ in range(1, 21) for a_ in range(0, b_ + 1) if abs(y / 512 - a_ / b_) <= 1 / 1024}
    ok_cf &= near == {Fraction(k, 6)}
check("9 ステップ9：N = 512 ≥ 21²、r = 6 で、kN/r にいちばん近い y は |y/N − k/6| ≤ 1/(2N) を満たし（確率 > 4/(π²r)）、その範囲で分母 21 未満の分数は k/6 だけ", ok_cf)
# 確認問題 9.1
F4 = QFT(4)
check("9.1 (1)(2)：F|0⟩ = (1,1,1,1)/2、F|2⟩ = (1,−1,1,−1)/2（180° ずつ）、x = 1 と x = 3 の列は直交で大きさ 1",
      close(F4 @ basis_vec(0, 4), np.ones(4) / 2) and close(F4 @ basis_vec(2, 4), np.array([1, -1, 1, -1]) / 2)
      and abs(np.vdot(F4[:, 1], F4[:, 3])) < 1e-12 and abs(np.linalg.norm(F4[:, 1]) - 1) < 1e-12)
check("9.1 (3)：F|11⟩ = (|0⟩ − |1⟩)(|0⟩ − i|1⟩)/2 = (1, −i, −1, i)/2",
      close(qft_product([1, 1]), np.kron(np.array([1, -1]), np.array([1, -1j])) / 2) and close(F4[:, 3], np.array([1, -1j, -1, 1j]) / 2))
st = swap_q(2, 0, 1) @ op_on(2, 1, H_) @ ctrl_phase(2, 1, 0, 2) @ op_on(2, 0, H_) @ basis_vec(2, 4)
check("9.2 (1)：n = 2 の回路を |10⟩ にかけると (1, −1, 1, −1)/2 = F|10⟩", close(st, np.array([1, -1, 1, -1]) / 2) and close(st, F4[:, 2]))
ok_sym = all(close(ctrl_phase(2, 0, 1, k), np.diag([1, 1, 1, np.exp(2j * math.pi / 2**k)])) and close(ctrl_phase(2, 0, 1, k), ctrl_phase(2, 1, 0, k))
             for k in (1, 2, 3, 4))
CR_ctrl_first = np.zeros((4, 4), dtype=complex)
for a_ in (0, 1):
    for b_ in (0, 1):
        tgt = Rk(3) @ np.eye(2)[b_] if a_ == 1 else np.eye(2)[b_]
        CR_ctrl_first[:, 2 * a_ + b_] = np.kron(np.eye(2)[a_], tgt)
check("9.2 (2)：制御つき R_k は diag(1, 1, 1, e^{2πi/2^k})で、制御と標的を入れかえても同じ（k = 1〜4、定義から組み立てても一致）",
      ok_sym and close(CR_ctrl_first, ctrl_phase(2, 0, 1, 3)))
# 確認問題 9.3
o1 = QFT(8) @ periodic_state(8, 2, 0)
o2 = QFT(8) @ periodic_state(8, 2, 1)
check("9.3 (1)：(|0⟩+|2⟩+|4⟩+|6⟩)/2 → (|0⟩ + |4⟩)/√2、(|1⟩+|3⟩+|5⟩+|7⟩)/2 → (|0⟩ − |4⟩)/√2",
      close(o1, (basis_vec(0, 8) + basis_vec(4, 8)) / math.sqrt(2)) and close(o2, (basis_vec(0, 8) - basis_vec(4, 8)) / math.sqrt(2)))


def order(a_, M_):
    r_, v = 1, a_ % M_
    while v != 1:
        v = v * a_ % M_
        r_ += 1
    return r_


check("9.3 (2)：2^x mod 21 は 1, 2, 4, 8, 16, 11, 1 で r = 6、gcd(7, 21) = 7、gcd(9, 21) = 3",
      [pow(2, x, 21) for x in range(7)] == [1, 2, 4, 8, 16, 11, 1] and order(2, 21) == 6 and 2**6 == 3 * 21 + 1
      and math.gcd(7, 21) == 7 and math.gcd(9, 21) == 3)
check("9.3 (3)：14² = 196 = 13×15 + 1 で r = 2、14 + 1 = 15、gcd(13, 15) = 1、gcd(15, 15) = 15",
      order(14, 15) == 2 and 14**2 == 13 * 15 + 1 and math.gcd(13, 15) == 1 and math.gcd(15, 15) == 15)


# ── 第10節　デコヒーレンス ─────────────────────────────────
def rhoA_of(state, dA, dB):
    C = state.reshape(dA, dB)
    return C @ C.conj().T


rng10 = np.random.default_rng(10)
al, be = rng10.normal(size=2) + 1j * rng10.normal(size=2)
nrm = math.sqrt(abs(al)**2 + abs(be)**2)
al, be = al / nrm, be / nrm
psiA = np.array([al, be])
st1 = CNOT @ np.kron(psiA, k0)
check("10 ステップ1：CNOT で (α|0⟩ + β|1⟩)|0⟩ → α|00⟩ + β|11⟩、ρ_A = diag(|α|², |β|²)",
      close(st1, al * kets('00') + be * kets('11')) and close(rhoA_of(st1, 2, 2), np.diag([abs(al)**2, abs(be)**2])))
E0 = rng10.normal(size=4) + 1j * rng10.normal(size=4)
E1 = rng10.normal(size=4) + 1j * rng10.normal(size=4)
E0, E1 = E0 / np.linalg.norm(E0), E1 / np.linalg.norm(E1)
st2 = al * np.kron(k0, E0) + be * np.kron(k1, E1)
ov = np.vdot(E1, E0)
rho_th = np.array([[abs(al)**2, al * be.conjugate() * ov], [al.conjugate() * be * ov.conjugate(), abs(be)**2]])
check("10 ステップ2・定理：α|0⟩|E₀⟩ + β|1⟩|E₁⟩ の ρ_A は対角 |α|²、|β|²、非対角 αβ*⟨E₁|E₀⟩（でたらめな 4 次元の環境）",
      close(rhoA_of(st2, 2, 4), rho_th))
r0 = rvec(np.outer(psiA, psiA.conj()))
r1 = rvec(rho_th)
check("10 式を読む：r_z は変わらず、r_x − i r_y が ⟨E₁|E₀⟩ 倍になる",
      abs(r1[2] - r0[2]) < 1e-12 and abs((r1[0] - 1j * r1[1]) - ov * (r0[0] - 1j * r0[1])) < 1e-12)
eps = 0.2
e1 = np.array([math.cos(eps), math.sin(eps)])
check("10 ステップ3：⟨E₁|E₀⟩ = cos ε", abs(np.dot(e1, [1, 0]) - math.cos(eps)) < 1e-15)
# N 個の環境の粒子を、1個ずつ「A が |1⟩ なら角 ε 回す」でつないで、全体の状態から ρ_A を計算する
Nenv = 5
Ry = np.array([[math.cos(eps), -math.sin(eps)], [math.sin(eps), math.cos(eps)]])
state = np.kron(psiA, np.eye(2**Nenv)[0])
for j in range(Nenv):
    U = np.kron(np.diag([1, 0]), np.eye(2**Nenv)) + np.kron(np.diag([0, 1]), op_on(Nenv, j, Ry))
    state = U @ state
rhoN = rhoA_of(state, 2, 2**Nenv)
check("10 ステップ4：5 個の粒子と次々にもつれると、非対角成分は cos⁵ε 倍（全体の状態から計算）",
      abs(rhoN[0, 1] - al * be.conjugate() * math.cos(eps)**Nenv) < 1e-12 and abs(rhoN[0, 0] - abs(al)**2) < 1e-12)
check("10 図10.1 (a)：ε = 0.2、N ≤ 150 で cos^N ε と e^{−Nε²/2} の差は 0.005 以下",
      max(abs(math.cos(0.2)**N - math.exp(-0.02 * N)) for N in range(151)) < 0.005)
Gam, ttt = 3.7e5, 2.0e-5
check("10 ステップ4：N = Γt のとき e^{−Nε²/2} = e^{−t/T₂}、1/T₂ = Γε²/2",
      abs(math.exp(-Gam * ttt * eps**2 / 2) - math.exp(-ttt / (2 / (Gam * eps**2)))) < 1e-15)
gam = math.exp(-0.5)
rho_g = np.array([[0.5, gam / 2], [gam / 2, 0.5]])
P0 = np.real(kp.conj() @ rho_g @ kp)
check("10 例題：γ = e^{−50/100} ≈ 0.61、⟨+|ρ|+⟩ = (1 + γ)/2 ≈ 0.80",
      abs(gam - 0.61) < 0.005 and abs(P0 - (1 + gam) / 2) < 1e-15 and abs(P0 - 0.80) < 0.005)
dl, Nph = 0.3, 6
avg = np.mean([np.exp(-1j * sum(s)) for s in itertools.product((dl, -dl), repeat=Nph)])
phi2 = np.mean([sum(s)**2 for s in itertools.product((dl, -dl), repeat=Nph)])
check("10 ステップ5：±δ が N 回独立に重なると ⟨e^{−iφ}⟩ = cos^N δ、⟨φ²⟩ = Nδ²（N = 6 のすべての場合を数える）",
      abs(avg - math.cos(dl)**Nph) < 1e-12 and abs(phi2 - Nph * dl**2) < 1e-12)
pp = 0.37
st6 = al * kets('00') + be * (math.sqrt(1 - pp) * kets('10') + math.sqrt(pp) * kets('01'))
rho6 = np.array([[abs(al)**2 + pp * abs(be)**2, al * be.conjugate() * math.sqrt(1 - pp)],
                 [al.conjugate() * be * math.sqrt(1 - pp), (1 - pp) * abs(be)**2]])
check("10 ステップ6：エネルギーを失う変化で ρ_A は (|α|² + p|β|², αβ*√(1−p); …, (1−p)|β|²)、√(1−e^{−t/T₁}) の補数で e^{−t/(2T₁)}",
      close(rhoA_of(st6, 2, 2), rho6) and abs(math.sqrt(1 - (1 - math.exp(-0.8))) - math.exp(-0.4)) < 1e-15)
phg = np.diag([1, np.exp(1j * 0.77)])
echo = X @ phg @ X @ phg
check("10 手が止まりやすいところ：位相 φ、X、位相 φ、X で、全体の位相を除いてもとに戻る（スピンエコー）",
      same_up_to_phase(echo @ psiA, psiA))
# 確認問題 10.1
st11 = CNOT @ np.kron(psiA, kp)
check("10.1 (1)：B が |+⟩ なら CNOT のあとも積の状態で、ρ_A は変わらない",
      close(st11, np.kron(psiA, kp)) and close(rhoA_of(st11, 2, 2), np.outer(psiA, psiA.conj())))
chi = 0.4
B0 = math.cos(chi) * k0 + math.sin(chi) * k1
check("10.1 (2)：B が cos χ|0⟩ + sin χ|1⟩ なら ⟨E₁|E₀⟩ = sin 2χ", abs(np.vdot(X @ B0, B0) - math.sin(2 * chi)) < 1e-15)
gg = 0.45
rg = np.array([[0.5, gg / 2], [gg / 2, 0.5]])
check("10.1 (3)：tr ρ² = (1 + γ²)/2、r = (γ, 0, 0)",
      abs(np.trace(rg @ rg).real - (1 + gg**2) / 2) < 1e-15 and close(rvec(rg), [gg, 0, 0]))
# 確認問題 10.2
check("10.2 (1)：ε = 0.01 で N = 2/ε² = 2×10⁴", abs(2 / 0.01**2 - 2e4) < 1e-6 and abs(math.exp(-2e4 * 1e-4 / 2) - math.exp(-1)) < 1e-15)
ratio = math.cos(0.1)**100 / math.exp(-100 * 0.01 / 2)
check("10.2 (2)：ln cos ε = −ε²/2 − ε⁴/12 − …、ε = 0.1、N = 100 で比 ≈ e^{−Nε⁴/12} ≈ 1 − 8.3×10⁻⁴ ≈ 0.9992",
      abs(math.log(math.cos(0.1)) - (-0.005 - 1e-4 / 12)) < 1e-7 and abs(ratio - math.exp(-100 * 1e-4 / 12)) < 5e-6 and abs(ratio - 0.9992) < 5e-5)
avg3 = np.mean([np.exp(-1j * sum(s)) for s in itertools.product((dl, 0, 0, -dl), repeat=4)])
phi23 = np.mean([sum(s)**2 for s in itertools.product((dl, 0, 0, -dl), repeat=4)])
check("10.2 (3)：+δ, 0, −δ（1/4, 1/2, 1/4）で 1回の平均 (1 + cos δ)/2、⟨φ²⟩ = Nδ²/2、倍率 ≈ e^{−Nδ²/4}",
      abs(avg3 - ((1 + math.cos(dl)) / 2)**4) < 1e-12 and abs(phi23 - 4 * dl**2 / 2) < 1e-12
      and abs(((1 + math.cos(0.01)) / 2)**1000 / math.exp(-1000 * 1e-4 / 4) - 1) < 1e-3)
# 確認問題 10.3
T1 = 100e-6
pt = lambda tt: 1 - math.exp(-tt / T1)
st_long = kets('10')
rho_inf = rhoA_of(math.sqrt(1 - pt(50 * T1)) * kets('10') + math.sqrt(pt(50 * T1)) * kets('01'), 2, 2)
check("10.3 (1)：|1⟩ の確率 e^{−t/T₁}、十分たつと ρ_A = |0⟩⟨0|（tr ρ² = 1）",
      abs(1 - pt(T1) - math.exp(-1)) < 1e-15 and close(rho_inf, np.diag([1, 0]), 1e-12) and abs(np.trace(rho_inf @ rho_inf).real - 1) < 1e-12)
tt = 37e-6
pq = pt(tt)
rho_p = rhoA_of((kets('00') + math.sqrt(1 - pq) * kets('10') + math.sqrt(pq) * kets('01')) / math.sqrt(2), 2, 2)
rp = rvec(rho_p)
check("10.3 (2)：|+⟩ から r_x = e^{−t/(2T₁)}、r_z = 1 − e^{−t/T₁}",
      abs(rp[0] - math.exp(-tt / (2 * T1))) < 1e-12 and abs(rp[2] - (1 - math.exp(-tt / T1))) < 1e-12)
check("10.3 (3)：2T₁ = 200 μs、200 μs / 50 ns = 4000 回", abs(2 * T1 / 50e-9 - 4000) < 1e-6)


# ── 第11節　量子誤り訂正 ─────────────────────────────────
def cnot_n(n, c, tq):
    N = 2**n
    P = np.zeros((N, N), dtype=complex)
    for x in range(N):
        bits = [(x >> (n - 1 - i)) & 1 for i in range(n)]
        if bits[c]:
            bits[tq] ^= 1
        y = sum(bt << (n - 1 - i) for i, bt in enumerate(bits))
        P[y, x] = 1
    return P


def zz_val(state, n, i, j):
    M = op_on(n, i, Z) @ op_on(n, j, Z)
    return np.real(np.vdot(state, M @ state))


rng11 = np.random.default_rng(11)
a11, b11 = rng11.normal(size=2) + 1j * rng11.normal(size=2)
nn = math.sqrt(abs(a11)**2 + abs(b11)**2)
a11, b11 = a11 / nn, b11 / nn
psi11 = np.array([a11, b11])
enc = cnot_n(3, 0, 2) @ cnot_n(3, 0, 1) @ np.kron(psi11, np.kron(k0, k0))
logical = a11 * kets('000') + b11 * kets('111')
check("11 ステップ1：CNOT 2回で (α|0⟩ + β|1⟩)|00⟩ → α|000⟩ + β|111⟩（写し |ψ⟩|ψ⟩|ψ⟩ とはちがう）",
      close(enc, logical) and not close(enc, np.kron(psi11, np.kron(psi11, psi11))))
table = {None: (1, 1), 0: (-1, 1), 1: (-1, -1), 2: (1, -1)}
ok_tab = True
for err, syn in table.items():
    s = logical if err is None else op_on(3, err, X) @ logical
    v12, v23 = zz_val(s, 3, 0, 1), zz_val(s, 3, 1, 2)
    # 測る前後で状態が変わらない（固有状態）
    eig = close(op_on(3, 0, Z) @ op_on(3, 1, Z) @ s, syn[0] * s) and close(op_on(3, 1, Z) @ op_on(3, 2, Z) @ s, syn[1] * s)
    fixed = s if err is None else op_on(3, err, X) @ s
    ok_tab &= abs(v12 - syn[0]) < 1e-12 and abs(v23 - syn[1]) < 1e-12 and eig and close(fixed, logical)
check("11 ステップ2の表：誤りなし (+1,+1)、X₁ (−1,+1)、X₂ (−1,−1)、X₃ (+1,−1)。どれも固有状態で、表の操作で戻る", ok_tab)
# 補助の量子ビット2個（4・5番目）に b1⊕b2、b2⊕b3 を書き込む
anc = lambda s3: cnot_n(5, 2, 4) @ cnot_n(5, 1, 4) @ cnot_n(5, 1, 3) @ cnot_n(5, 0, 3) @ np.kron(s3, kets('00'))
ok_anc = True
for err, syn in table.items():
    s = logical if err is None else op_on(3, err, X) @ logical
    out = anc(s)
    bits = ((1 - syn[0]) // 2, (1 - syn[1]) // 2)
    ok_anc &= close(out, np.kron(s, kets(f'{bits[0]}{bits[1]}')))
check("11 ステップ3・図11.1：補助の量子ビットに (b₁⊕b₂, b₂⊕b₃) が積の形で書き込まれ、符号化した状態は変わらない", ok_anc)
s12 = op_on(3, 1, X) @ op_on(3, 0, X) @ logical
check("11 ステップ4：X₁X₂ は X₃ と同じシンドロームで、X₃ をかけると β|000⟩ + α|111⟩",
      abs(zz_val(s12, 3, 0, 1) - 1) < 1e-12 and abs(zz_val(s12, 3, 1, 2) + 1) < 1e-12
      and close(op_on(3, 2, X) @ s12, b11 * kets('000') + a11 * kets('111')))
pf = lambda p_: 3 * p_**2 - 2 * p_**3
# 8通りの誤りの起き方を数えて、失敗する確率を出す
def fail_prob(p_):
    tot = 0
    for errs in itertools.product((0, 1), repeat=3):
        k = sum(errs)
        tot += (p_**k) * ((1 - p_)**(3 - k)) * (1 if k >= 2 else 0)
    return tot


check("11 ステップ4：失敗する確率 3p²(1−p) + p³ = 3p² − 2p³、p = 0.01 で 2.98×10⁻⁴、p < 1/2 で p より小さい",
      all(abs(fail_prob(q) - pf(q)) < 1e-15 for q in (0.01, 0.1, 0.3, 0.7)) and abs(pf(0.01) - 2.98e-4) < 1e-9
      and all(pf(q) < q for q in np.linspace(0.001, 0.499, 50)) and all(pf(q) > q for q in np.linspace(0.501, 0.999, 50))
      and abs(pf(0.5) - 0.5) < 1e-15)
H3 = np.kron(H_, np.kron(H_, H_))
plog = H3 @ logical
kpm = {'+': kp, '-': km}
k3 = lambda s: np.kron(kpm[s[0]], np.kron(kpm[s[1]], kpm[s[2]]))
ok_pf = close(plog, a11 * k3('+++') + b11 * k3('---'))
for q in range(3):
    s = op_on(3, q, Z) @ plog
    x12 = np.real(np.vdot(s, op_on(3, 0, X) @ op_on(3, 1, X) @ s))
    x23 = np.real(np.vdot(s, op_on(3, 1, X) @ op_on(3, 2, X) @ s))
    exp_ = {0: (-1, 1), 1: (-1, -1), 2: (1, -1)}[q]
    ok_pf &= abs(x12 - exp_[0]) < 1e-12 and abs(x23 - exp_[1]) < 1e-12 and close(op_on(3, q, Z) @ s, plog)
check("11 ステップ5・11.2(1)(2)：H を3個かけて α|+++⟩ + β|−−−⟩。Z_q の位置が X₁X₂・X₂X₃ でわかり、Z で戻る", ok_pf)
# ショアの9量子ビットの符号
blk_p = (kets('000') + kets('111')) / math.sqrt(2)
blk_m = (kets('000') - kets('111')) / math.sqrt(2)
L0 = np.kron(blk_p, np.kron(blk_p, blk_p))
L1 = np.kron(blk_m, np.kron(blk_m, blk_m))
shor = a11 * L0 + b11 * L1


def op9(ops):
    M = np.array([[1.0 + 0j]])
    for i in range(9):
        M = np.kron(M, ops.get(i, I2))
    return M


def recover9(s):
    # ビット反転：各組の Z Z で、位相反転：組どうしの X⁶ で見つけて直す
    for b in range(3):
        i0 = 3 * b
        v1 = np.real(np.vdot(s, op9({i0: Z, i0 + 1: Z}) @ s))
        v2 = np.real(np.vdot(s, op9({i0 + 1: Z, i0 + 2: Z}) @ s))
        pos = {(-1, 1): i0, (-1, -1): i0 + 1, (1, -1): i0 + 2}.get((round(v1), round(v2)))
        if pos is not None:
            s = op9({pos: X}) @ s
    xa = np.real(np.vdot(s, op9({i: X for i in range(6)}) @ s))
    xb = np.real(np.vdot(s, op9({i: X for i in range(3, 9)}) @ s))
    blk = {(-1, 1): 0, (-1, -1): 1, (1, -1): 2}.get((round(xa), round(xb)))
    if blk is not None:
        s = op9({3 * blk: Z}) @ s
    return s


ok9 = abs(np.vdot(L0, L1)) < 1e-12
for q in range(9):
    for P_ in (X, Z):
        ok9 &= close(recover9(op9({q: P_}) @ shor), shor)
    ok9 &= same_up_to_phase(recover9(op9({q: Y}) @ shor), shor)
check("11 ステップ6：ショアの符号で |0_L⟩ ⊥ |1_L⟩、9個のどれに X・Z がかかっても ZZ と X⁶ の値で見つけて直せ、Y（= iXZ）も全体の位相を除いて直せる", ok9)
check("11 ステップ7・11.3(1)：I, X, Y, Z で任意の 2×2 行列が e₀ = (a+d)/2、e₁ = (b+c)/2、e₂ = i(b−c)/2、e₃ = (a−d)/2 で書ける",
      all(close((m[0, 0] + m[1, 1]) / 2 * I2 + (m[0, 1] + m[1, 0]) / 2 * X + 1j * (m[0, 1] - m[1, 0]) / 2 * Y + (m[0, 0] - m[1, 1]) / 2 * Z, m)
          for m in [rng11.normal(size=(2, 2)) + 1j * rng11.normal(size=(2, 2)) for _ in range(3)]))
# 誤りの離散化：でたらめな 1量子ビットの誤り E（ユニタリでなくてもよい）を、9量子ビットの符号で測って直す
ok_disc = True
for q in (0, 4, 8):
    E = rng11.normal(size=(2, 2)) + 1j * rng11.normal(size=(2, 2))
    s = op9({q: E}) @ shor
    comps = []
    for P_ in (I2, X, Y, Z):
        # E = Σ e_k P_k の各成分を取り出して、それぞれの成分ごとに直すと、どれも shor に比例する
        coef = np.trace(P_.conj().T @ E) / 2
        comps.append(coef * (op9({q: P_}) @ shor))
    ok_disc &= close(sum(comps), s)
    for c_ in comps:
        if np.linalg.norm(c_) > 1e-12:
            r_ = recover9(c_ / np.linalg.norm(c_))
            ok_disc &= same_up_to_phase(r_, shor)
check("11 定理：でたらめな誤り E は I・X・Y・Z の成分の和で、シンドロームで分かれたどの成分も、直すと同じ状態に戻る（9量子ビットの符号）", ok_disc)
thx = 0.3
s_rot = math.cos(thx / 2) * logical - 1j * math.sin(thx / 2) * (op_on(3, 0, X) @ logical)
P_pp = np.real(np.vdot(s_rot, (np.eye(8) + op_on(3, 0, Z) @ op_on(3, 1, Z)) / 2 @ (np.eye(8) + op_on(3, 1, Z) @ op_on(3, 2, Z)) / 2 @ s_rot))
proj_mp = (np.eye(8) - op_on(3, 0, Z) @ op_on(3, 1, Z)) / 2 @ (np.eye(8) + op_on(3, 1, Z) @ op_on(3, 2, Z)) / 2
after_mp = proj_mp @ s_rot
after_mp = after_mp / np.linalg.norm(after_mp)
check("11 例題：x 軸のまわりの小さな回転で、(+1,+1) が確率 cos²(θ/2)、(−1,+1) が sin²(θ/2)。後者は X₁ で戻る（全体の位相 −i を除く）",
      abs(P_pp - math.cos(thx / 2)**2) < 1e-12 and close(op_on(3, 0, X) @ after_mp, -1j * logical))
# 確認問題 11.1
s3 = op_on(3, 2, X) @ logical
check("11.1 (1)：X₃ のとき、補助の量子ビットは確実に 0, 1 で、全体は積の状態", close(anc(s3), np.kron(s3, kets('01'))))
s13 = op_on(3, 2, X) @ op_on(3, 0, X) @ logical
check("11.1 (2)：X₁X₃ でシンドローム (−1,−1)、X₂ をかけると α|111⟩ + β|000⟩",
      abs(zz_val(s13, 3, 0, 1) + 1) < 1e-12 and abs(zz_val(s13, 3, 1, 2) + 1) < 1e-12
      and close(op_on(3, 1, X) @ s13, a11 * kets('111') + b11 * kets('000')))
pp11 = sp.Symbol('p', positive=True)
root11 = min(sp.solve(sp.Eq(2 * pp11**2 - 3 * pp11 + sp.Rational(1, 10), 0), pp11), key=lambda r: float(r))
check("11.1 (3)：反転2個は 3p²(1−p)、3個は p³ で 3p² − 2p³。これが p/10 以下になるのは 2p² − 3p + 1/10 ≥ 0、小さい根 (3 − √8.2)/4 ≈ 0.034",
      sp.expand(3 * pp11**2 * (1 - pp11) + pp11**3 - (3 * pp11**2 - 2 * pp11**3)) == 0
      and sp.simplify((3 * pp11**2 - 2 * pp11**3 - pp11 / 10) / (-pp11) - (2 * pp11**2 - 3 * pp11 + sp.Rational(1, 10))) == 0
      and round(float(root11), 3) == 0.034 and abs(float(root11) - (3 - math.sqrt(8.2)) / 4) < 1e-12)
check("11.1 (3)（もとの数）：p = 0.001 で 3p² − 2p³ ≈ 3.0×10⁻⁶（10⁻³ の約 1/330）",
      abs(pf(0.001) - 2.998e-6) < 1e-12 and abs(1e-3 / pf(0.001) - 333.6) < 0.5)
sx1 = op_on(3, 0, X) @ plog
check("11.2 (3)：X₁ で α|+++⟩ − β|−−−⟩、シンドロームは (+1,+1) で直せない",
      close(sx1, a11 * k3('+++') - b11 * k3('---'))
      and abs(np.real(np.vdot(sx1, op_on(3, 0, X) @ op_on(3, 1, X) @ sx1)) - 1) < 1e-12
      and abs(np.real(np.vdot(sx1, op_on(3, 1, X) @ op_on(3, 2, X) @ sx1)) - 1) < 1e-12)
s_zr = math.cos(thx / 2) * logical - 1j * math.sin(thx / 2) * (op_on(3, 0, Z) @ logical)
check("11.3 (2)：z 軸のまわりの回転では α e^{−iθ/2}|000⟩ + β e^{iθ/2}|111⟩、シンドロームは (+1,+1) で直せない",
      close(s_zr, a11 * np.exp(-1j * thx / 2) * kets('000') + b11 * np.exp(1j * thx / 2) * kets('111'))
      and abs(zz_val(s_zr, 3, 0, 1) - 1) < 1e-12 and abs(zz_val(s_zr, 3, 1, 2) - 1) < 1e-12)
s5 = op9({4: Z}) @ shor
xa5 = np.real(np.vdot(s5, op9({i: X for i in range(6)}) @ s5))
xb5 = np.real(np.vdot(s5, op9({i: X for i in range(3, 9)}) @ s5))
th5 = 0.7
s5r = math.cos(th5 / 2) * shor - 1j * math.sin(th5 / 2) * s5
check("11.3 (3)：5個目の z 回転で、確率 cos²(θ/2) でシンドローム (+1,+1)（そのまま）、sin²(θ/2) で (−1,−1)（Z₅ がかかった状態）",
      abs(np.vdot(shor, s5)) < 1e-12 and abs(abs(np.vdot(shor, s5r))**2 - math.cos(th5 / 2)**2) < 1e-12
      and abs(abs(np.vdot(s5, s5r))**2 - math.sin(th5 / 2)**2) < 1e-12)
check("11.3 (3)：5個目に Z で、1〜6個目と4〜9個目の X の積はどちらも −1、4〜6個目のどれかに Z で戻る",
      abs(xa5 + 1) < 1e-12 and abs(xb5 + 1) < 1e-12 and all(close(op9({j: Z}) @ s5, shor) for j in (3, 4, 5)))


# ── 入口テスト ─────────────────────────────────
Ue = np.array([[1, 1], [1j, -1j]]) / math.sqrt(2)
Ae = np.array([[1, 1 - 1j], [1 + 1j, 0]])
ev = sorted(np.linalg.eigvalsh(Ae))
check("入口1：U はユニタリ、A はエルミートで固有値 −1 と 2、和はトレース 1",
      close(Ue.conj().T @ Ue, I2) and close(Ae.conj().T, Ae) and abs(ev[0] + 1) < 1e-12 and abs(ev[1] - 2) < 1e-12
      and abs(sum(ev) - np.trace(Ae).real) < 1e-12)
psi_e = np.array([1, math.sqrt(2) * 1j]) / math.sqrt(3)
Aop = np.diag([1, -1])
P1 = np.outer([1, 0], [1, 0])
E1e, E2e, te = 0.7, 2.3, 1.9
psi_t = np.array([np.exp(-1j * E1e * te), np.exp(-1j * E2e * te)]) * psi_e
check("入口2：確率 1/3・2/3、⟨A⟩ = −1/3、P̂₁² = P̂₁、+1 のあと |u₁⟩、時間がたっても確率は同じ",
      abs(abs(psi_e[0])**2 - 1 / 3) < 1e-12 and abs(np.vdot(psi_e, Aop @ psi_e) + 1 / 3) < 1e-12 and close(P1 @ P1, P1)
      and close(P1 @ psi_e / np.linalg.norm(P1 @ psi_e), [1, 0]) and np.allclose(abs(psi_t)**2, abs(psi_e)**2))
om, tt3 = 1.3, 0.8
st3 = np.array([np.exp(-1j * om * tt3 / 2), np.exp(1j * om * tt3 / 2)]) / math.sqrt(2)
check("入口3：σxσy = iσz、(|↑⟩+|↓⟩)/√2 で ⟨σx⟩ = 1・⟨σz⟩ = 0、H = (ℏω/2)σz で ⟨σx⟩ = cos ωt",
      close(X @ Y, 1j * Z) and abs(np.vdot(kp, X @ kp) - 1) < 1e-12 and abs(np.vdot(kp, Z @ kp)) < 1e-12
      and abs(np.vdot(st3, X @ st3) - math.cos(om * tt3)) < 1e-12
      and close(expm(-1j * (om / 2) * Z * tt3) @ kp, st3))
sing = (kets('01') - kets('10')) / math.sqrt(2)
c_ = sing.reshape(2, 2)
th4 = 0.9
corr = np.vdot(sing, np.kron(Z, math.cos(th4) * Z + math.sin(th4) * X) @ sing)
check("入口4：1重項は c↑↑c↓↓ − c↑↓c↓↑ = 1/2 ≠ 0、スピン1が上なら2は下、相関 −cos θ",
      abs(c_[0, 0] * c_[1, 1] - c_[0, 1] * c_[1, 0] - 0.5) < 1e-12 and close(sing.reshape(2, 2)[0] / np.linalg.norm(sing.reshape(2, 2)[0]), k1)
      and abs(corr + math.cos(th4)) < 1e-12)
ue = np.array([1, 0, 1, 0])
Ud = np.array([sum(ue[n_] * np.exp(-2j * math.pi * j * n_ / 4) for n_ in range(4)) for j in range(4)])
u1back = sum(Ud[j] * np.exp(2j * math.pi * j * 1 / 4) for j in range(4)) / 4
check("入口5：(1, 0, 1, 0) の離散フーリエ変換は (2, 0, 2, 0)、戻すと u₁ = 0。S = Nk_B ln 2、上向き1個なら k_B ln 3",
      close(Ud, [2, 0, 2, 0]) and abs(u1back) < 1e-12 and abs(math.log(2**5) - 5 * math.log(2)) < 1e-12
      and len([s for s in itertools.product((0, 1), repeat=3) if sum(s) == 1]) == 3)

# ── 到達テスト ─────────────────────────────────
s1 = np.array([math.cos(math.pi / 8), 1j * math.sin(math.pi / 8)])
h1 = H_ @ s1
target1 = np.exp(1j * math.pi / 8) * np.array([1, np.exp(-1j * math.pi / 4)]) / math.sqrt(2)
check("到達1：ブロッホベクトル (0, 1/√2, 1/√2)、0 の確率 ≈ 0.854、+ の確率 1/2、H で e^{iπ/8}(|0⟩ + e^{−iπ/4}|1⟩)/√2 = (0.71, −0.71, 0)",
      close(bloch(s1), [0, 1 / math.sqrt(2), 1 / math.sqrt(2)]) and abs(abs(s1[0])**2 - 0.854) < 5e-4
      and abs(abs(np.vdot(kp, s1))**2 - 0.5) < 1e-12 and close(h1, target1)
      and close(bloch(h1), [1 / math.sqrt(2), -1 / math.sqrt(2), 0]))
Sg = np.diag([1, 1j])
check("到達1(3)：S H |0⟩ = (|0⟩ + i|1⟩)/√2、R_x(−π/2)|0⟩ も同じ",
      close(Sg @ H_ @ k0, kpi) and close(Rn([1, 0, 0], -math.pi / 2) @ k0, kpi))
s2 = (kets('00') + kets('01') + kets('10') - kets('11')) / 2
c2 = s2.reshape(2, 2)
out2 = np.kron(I2, H_) @ CNOT @ s2
phim = (kets('00') - kets('11')) / math.sqrt(2)
Psame = sum(abs(np.vdot(np.kron(a_, a_), phim))**2 for a_ in (kp, km))
rho2 = 0.5 * np.outer(k0, k0) + 0.5 * np.outer(kp, kp)
check("到達2：c₀₀c₁₁ − c₀₁c₁₀ = −1/2、CNOT と H で |Φ⁻⟩、± で同じになる確率 0、ρ の tr ρ² = 3/4、r = (1/2, 0, 1/2)、0 の確率 3/4",
      abs(c2[0, 0] * c2[1, 1] - c2[0, 1] * c2[1, 0] + 0.5) < 1e-12 and close(out2, phim) and Psame < 1e-12
      and close(rho2, [[0.75, 0.25], [0.25, 0.25]]) and abs(np.trace(rho2 @ rho2) - 0.75) < 1e-12
      and close(rvec(rho2), [0.5, 0, 0.5]) and abs(rho2[0, 0] - 0.75) < 1e-12)
s3t = (3 * kets('00') + kets('01') + kets('10') + 3 * kets('11')) / math.sqrt(20)
rA3 = ptrace_B(np.outer(s3t, s3t.conj()))
rB3 = ptrace_A(np.outer(s3t, s3t.conj()))
lam3 = sorted(np.linalg.eigvalsh(rA3))
S3 = S_vn(rA3)
check("到達3：(3|00⟩+|01⟩+|10⟩+3|11⟩)/√20 で ρ_A = (1/2, 3/10; 3/10, 1/2)、固有値 0.8・0.2、tr ρ_A² = 0.68、S ≈ 0.500（≈ 0.72 ビット）、ρ_B も同じ",
      close(rA3, np.array([[0.5, 0.3], [0.3, 0.5]])) and abs(lam3[1] - 0.8) < 1e-12 and abs(lam3[0] - 0.2) < 1e-12
      and abs(np.trace(rA3 @ rA3).real - 0.68) < 1e-12 and abs(S3 - 0.5004) < 5e-4 and abs(S3 / math.log(2) - 0.72) < 5e-3
      and close(rB3, rA3))
# 到達4：|Ψ⁺⟩ を分け合うテレポーテーション
a4, b4 = 0.6, 0.8j
psi4 = np.array([a4, b4])
full4 = np.kron(psi4, Sp)
bell = {'Φ+': Pp, 'Φ-': Pm, 'Ψ+': Sp, 'Ψ-': Sm}
fix = {'Φ+': X, 'Φ-': Z @ X, 'Ψ+': I2, 'Ψ-': Z}
ok4 = True
rho_bob = np.zeros((2, 2), dtype=complex)
for name, bv in bell.items():
    bob = np.kron(bv.conj(), I2) @ full4  # 量子ビット1・2を bv に射影したあとのボブの部分（係数 1/2 つき）
    ok4 &= abs(np.linalg.norm(bob) - 0.5) < 1e-12
    bobn = bob / np.linalg.norm(bob)
    ok4 &= same_up_to_phase(fix[name] @ bobn, psi4)
    rho_bob += 0.25 * np.outer(bobn, bobn.conj())
check("到達4：|Ψ⁺⟩ のとき Φ⁺→X、Φ⁻→X のあと Z、Ψ⁺→何もしない、Ψ⁻→Z で戻り、届く前のボブは I/2", ok4 and close(rho_bob, I2 / 2))
n5 = math.ceil(math.log(0.001) / math.log(0.75))
check("到達5(1)：(3/4)²⁴ ≈ 0.00100（0.001 より大）、(3/4)²⁵ < 0.001 で n ≥ 25",
      n5 == 25 and 0.75**24 > 0.001 and 0.75**25 < 0.001 and abs(0.75**24 - 0.00100) < 5e-6)
S5 = Ecorr(rho_s, 0, 30) - Ecorr(rho_s, 0, 90) + Ecorr(rho_s, 60, 30) + Ecorr(rho_s, 60, 90)
check("到達5(2)：a = 0°, a′ = 60°, b = 30°, b′ = 90° で S = −3√3/2 ≈ −2.60（|S| > 2）",
      abs(S5 + 3 * math.sqrt(3) / 2) < 1e-12 and abs(S5 + 2.60) < 5e-3)
P8 = [abs(grover_run(8, [3], k)[3])**2 for k in (1, 2, 3)]
th8 = math.asin(1 / math.sqrt(8))
check("到達6(1)：N = 8 で 25/32、121/128、169/512、いちばんよいのは k = 2（π/(4θ) − 1/2 ≈ 1.67）",
      abs(P8[0] - 25 / 32) < 1e-12 and abs(P8[1] - 121 / 128) < 1e-12 and abs(P8[2] - 169 / 512) < 1e-12
      and abs(th8 - 0.361) < 5e-4 and abs(math.pi / (4 * th8) - 0.5 - 1.67) < 5e-3)
HH = np.kron(H_, H_)
Of0 = np.eye(4)
Ofx = np.diag([(-1)**(((x >> 1) & 1) ^ (x & 1)) for x in range(4)])
check("到達6(2)：f = 0 なら 00、f = x₁⊕x₂ なら O_f H⊗H|00⟩ = |−⟩|−⟩ で、結果は 11",
      close(HH @ Of0 @ HH @ kets('00'), kets('00')) and close(Ofx @ HH @ kets('00'), np.kron(km, km))
      and close(HH @ Ofx @ HH @ kets('00'), kets('11')))
Ow8 = np.eye(8)
Ow8[3, 3] = -1
check("到達6(3)：O_w² = I で、O_w は確率を変えない", close(Ow8 @ Ow8, np.eye(8)) and np.allclose(abs(Ow8 @ s8)**2, abs(s8)**2))
amp_def = QFT(8)[3, 5]
amp_prod = qft_product([1, 0, 1])[3]
check("到達7(1)：F|101⟩ の |011⟩ の確率振幅は e^{−iπ/4}/√8（定義と積の形が一致）",
      abs(amp_def - np.exp(-1j * math.pi / 4) / math.sqrt(8)) < 1e-12 and abs(amp_prod - amp_def) < 1e-12)
check("到達7(2)：4^x mod 35 は 1, 4, 16, 29, 11, 9, 1 で r = 6、gcd(63, 35) = 7、gcd(65, 35) = 5",
      [pow(4, x, 35) for x in range(7)] == [1, 4, 16, 29, 11, 9, 1] and order(4, 35) == 6
      and math.gcd(63, 35) == 7 and math.gcd(65, 35) == 5 and (64 + 1) % 35 != 0)
near7 = {Fraction(a_, b_) for b_ in range(1, 35) for a_ in range(0, b_ + 1) if abs(1365 / 2048 - a_ / b_) <= 1 / (2 * 2048)}
check("到達7(3)：1365/2048 ≈ 0.66650、2/3 との差 ≈ 1.6×10⁻⁴ < 1/(2N) ≈ 2.4×10⁻⁴、分母 35 未満では 2/3 だけ、4³ mod 35 = 29、4⁶ mod 35 = 1、1365 は 4·2048/6 にいちばん近い",
      abs(1365 / 2048 - 0.66650) < 5e-6 and abs(abs(1365 / 2048 - 2 / 3) - 1.6e-4) < 5e-6 and abs(1 / 4096 - 2.4e-4) < 5e-6
      and near7 == {Fraction(2, 3)} and pow(4, 3, 35) == 29 and pow(4, 6, 35) == 1 and 29**2 == 841 and round(4 * 2048 / 6) == 1365)
check("到達8(1)(2)：ε = 0.05 で N = 2 ln 2/ε² ≈ 555（cos^N ε = 1/2 を解くと 554.3）、1/T₂ = 1/(2T₁) + 1/T_φ から T_φ = 96 μs",
      abs(2 * math.log(2) / 0.05**2 - 554.5) < 0.1 and round(math.log(0.5) / math.log(math.cos(0.05)), 1) == 554.3 and abs(1 / (1 / 60 - 1 / 160) - 96) < 1e-9)
check("到達8(3)：p = 0.05 で 3p² − 2p³ = 7.25×10⁻³（0.05 の約 1/7）",
      abs(pf(0.05) - 7.25e-3) < 1e-12 and abs(0.05 / pf(0.05) - 6.9) < 0.05)
sY7 = op9({6: Y}) @ shor
vals7 = (np.real(np.vdot(sY7, op9({6: Z, 7: Z}) @ sY7)), np.real(np.vdot(sY7, op9({7: Z, 8: Z}) @ sY7)),
         np.real(np.vdot(sY7, op9({i: X for i in range(6)}) @ sY7)), np.real(np.vdot(sY7, op9({i: X for i in range(3, 9)}) @ sY7)))
check("到達8(4)：Y₇ で Z₇Z₈ = −1、Z₈Z₉ = +1、X₁…X₆ = +1、X₄…X₉ = −1。7個目に X、7〜9個目のどれかに Z で戻る",
      np.allclose(vals7, [-1, 1, 1, -1]) and same_up_to_phase(op9({6: Z}) @ op9({6: X}) @ sY7, shor)
      and same_up_to_phase(op9({8: Z}) @ op9({6: X}) @ sY7, shor))

print("すべて OK" if ok_all else "NG があります")
