#!/usr/bin/env python3
"""第63巻 第11節 図11.1・11.2 のデータ：2次元イジング模型（正方格子、周期的な境界、h = 0、J = 1、k_B = 1）のメトロポリス法。
格子を市松模様の2組に分け、組ごとに全部の点で同時に「1つの向きを反転する案を min(1, e^{−βΔE}) で受け入れる」をくり返す
（同じ組の点はたがいにとなりでないので、1つずつ順に行うのと同じ規則になる）。2組をひととおりで1スイープ。
図11.1：L = 16 と 32 で、k_BT = 1.5〜3.5（0.1 きざみ）を低い温度から順に、前の温度の最後の状態から始め、
1000 スイープを捨てて 4000 スイープの |m| を平均する（乱数の種 11）。出力：volumes/v63/ising_mag.json。
図11.2：L = 64、k_BT = 2.0、2.27、3.0 で、全部上向きから 2000 スイープ進めた状態（乱数の種 12）。
上向きを c.blue（#1f5fa8）、下向きを c.blue-l（#eaf1fa）で塗り、1つの点を 8×8 画素にして3枚を 32 画素あけて並べる。
出力：volumes/v63/ising_snap.png（横 1600 × 縦 512 画素）。使い方：python3 -B ja/volumes/v63/checks/fig_ising.py"""
import json
import math
import pathlib

import numpy as np

D = pathlib.Path(__file__).resolve().parent.parent
TS = [round(1.5 + 0.1 * k, 2) for k in range(21)]


def run(L, T, n_eq, n_meas, rng, s=None):
    if s is None:
        s = np.ones((L, L), dtype=np.int8)
    ii, jj = np.indices((L, L))
    masks = [((ii + jj) % 2 == c) for c in (0, 1)]
    beta = 1.0 / T
    acc = {4: math.exp(-4 * beta), 8: math.exp(-8 * beta)}
    ms = []
    for sweep in range(n_eq + n_meas):
        for mk in masks:
            nb = np.roll(s, 1, 0) + np.roll(s, -1, 0) + np.roll(s, 1, 1) + np.roll(s, -1, 1)
            dE = 2 * s * nb
            prob = np.where(dE <= 0, 1.0, np.where(dE == 4, acc[4], acc[8]))
            flip = (rng.random((L, L)) < prob) & mk
            s = np.where(flip, -s, s).astype(np.int8)
        if sweep >= n_eq:
            ms.append(abs(float(s.mean())))
    return np.array(ms), s


def magnetization():
    rng = np.random.default_rng(11)
    out = {}
    for L in (16, 32):
        s = None
        res = []
        for T in TS:
            ms, s = run(L, T, 1000, 4000, rng, s)
            res.append([T, round(float(ms.mean()), 4)])
        out[str(L)] = res
    return out


def snapshots():
    rng = np.random.default_rng(12)
    snaps = []
    for T in (2.0, 2.27, 3.0):
        _, s = run(64, T, 2000, 0, rng)
        snaps.append(s)
    return snaps


if __name__ == "__main__":
    from PIL import Image
    json.dump(magnetization(), open(D / "ising_mag.json", "w"))
    snaps = snapshots()
    up = np.array([0x1f, 0x5f, 0xa8], dtype=np.uint8)
    dn = np.array([0xea, 0xf1, 0xfa], dtype=np.uint8)
    img = np.full((512, 1600, 3), 255, dtype=np.uint8)
    for k, s in enumerate(snaps):
        px = np.where((s > 0)[..., None], up, dn).repeat(8, axis=0).repeat(8, axis=1)
        img[:, k * 544:k * 544 + 512] = px
    Image.fromarray(img).save(D / "ising_snap.png")
    print("ok", [round(float(s.mean()), 3) for s in snaps])
