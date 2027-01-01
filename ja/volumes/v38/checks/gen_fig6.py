#!/usr/bin/env python3
"""第38巻 図6.1・6.2 の点を作る。
図6.1：重力の中で床（x = 0）の上にいる中性子の、下から6番目の定常状態 φ = Ai(x/ℓ − ε₆)（ε₆ = 9.0227、エアリー関数の6番目の零点）。
       x は 0〜12ℓ を 0.05ℓ きざみ。値は区間での最大値 0.5357 で割る。
図6.2：V = (1/2)mω²x²（ℏ = m = ω = 1 の単位）で、φ'' = (x² − 2E)φ を左（x = −7）で0に近づく解から右へ解いたもの。
       E = 0.45、0.50、0.55。x は −4〜4 を 0.05 きざみ、x = 0 の値で割る。|φ| > 1.7 の点は描かない（null）。"""
import numpy as np
from scipy.special import airy, ai_zeros
from scipy.integrate import solve_ivp

EPS6 = -ai_zeros(6)[0][5]
X61 = np.round(np.arange(0, 12.0001, 0.05), 2)
AI = airy(X61 - EPS6)[0]
AMAX = np.abs(AI).max()
F61 = AI / AMAX


def shoot(E, x0=-7.0, x1=4.0):
    def f(x, y):
        return [y[1], (x * x - 2 * E) * y[0]]
    return solve_ivp(f, [x0, x1], [1e-10, -x0 * 1e-10], max_step=0.005, rtol=1e-10, atol=1e-22, dense_output=True)


X62 = np.round(np.arange(-4, 4.0001, 0.05), 2)
F62 = {}
for E in (0.45, 0.50, 0.55):
    s = shoot(E)
    v = s.sol(X62)[0] / s.sol(0.0)[0]
    F62[E] = v


def typ_arr(name, vals, clip=None):
    out = []
    for v in vals:
        if clip is not None and abs(v) > clip:
            out.append("none")
        else:
            out.append(f"{v:.4f}")
    lines = []
    for i in range(0, len(out), 16):
        lines.append("  " + ", ".join(out[i:i + 16]) + ",")
    return f"#let {name} = (\n" + "\n".join(lines) + "\n)"


if __name__ == "__main__":
    print(typ_arr("airy6", F61))
    print(typ_arr("shootA", F62[0.45], clip=1.7))
    print(typ_arr("shootB", F62[0.50], clip=1.7))
    print(typ_arr("shootC", F62[0.55], clip=1.7))
