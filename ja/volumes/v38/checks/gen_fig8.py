#!/usr/bin/env python3
"""第38巻 図8.2 の点を作る。無限井戸（幅 L = 1）の中のガウス型の波束を、固有関数で展開して時間発展させる。
単位は L = 1、ℏ = 1、m = 1/2（E_n = n²π²、再生の時間 T_rev = 2πℏ/E₁ = 2/π）。
初めの波動関数 ψ₀ = N exp(−(x − 0.3)²/(4σ²) + i k₀ x)、σ = 0.06、k₀ = 50（速さ v = ℏk₀/m = 100）。
固有関数 120 個で展開し、係数の2乗の和が1になるようにそろえる（そろえる前の和は 1 − 1e-6 ほど。壁での ψ₀ の値は 0.2% ほど）。
描く時刻は t = 0、0.002（0.2 進む）、T_rev/4、T_rev/2。
出力：各時刻の |ψ|²（x = 0〜1 を 0.005 きざみ、201 点）。"""
import numpy as np

NM = 120
SIG, K0, X0 = 0.06, 50.0, 0.3
XS = np.linspace(0, 1, 4001)
DX = XS[1] - XS[0]


def psi0(x):
    return np.exp(-(x - X0)**2 / (4 * SIG**2) + 1j * K0 * x)


norm = np.sqrt(np.trapezoid(np.abs(psi0(XS))**2, XS))
NS = np.arange(1, NM + 1)
PHI = np.sqrt(2) * np.sin(np.outer(NS, XS) * np.pi)  # (NM, len(XS))
C = np.array([np.trapezoid(PHI[i] * psi0(XS) / norm, XS) for i in range(NM)])
C0SUM = np.sum(np.abs(C)**2)
C = C / np.sqrt(C0SUM)
EN = (NS * np.pi)**2
TREV = 2 / np.pi
TIMES = (0.0, 0.002, TREV / 4, TREV / 2)
XP = np.linspace(0, 1, 201)
PHIP = np.sqrt(2) * np.sin(np.outer(NS, XP) * np.pi)


def dens(t, phi=PHIP):
    psi = (C * np.exp(-1j * EN * t)) @ phi
    return np.abs(psi)**2


def psi_t(t, phi=PHIP):
    return (C * np.exp(-1j * EN * t)) @ phi


if __name__ == "__main__":
    for name, t in zip(("pk0", "pk1", "pk2", "pk3"), TIMES):
        d = dens(t)
        vals = [f"{v:.3f}" for v in d]
        lines = ["  " + ", ".join(vals[i:i + 16]) + "," for i in range(0, len(vals), 16)]
        print(f"#let {name} = (\n" + "\n".join(lines) + "\n)")
