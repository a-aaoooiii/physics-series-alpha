#!/usr/bin/env python3
"""第61巻 第3節 図3.2・図3.3 のデータ：ファン・デル・ポール振動子 ẍ − μ(1 − x²)ẋ + x = 0。
図3.2：μ = 1 の相空間 (x, v = ẋ)。リミットサイクル（長く積分して1周を取り出す）と、内側・外側から出発した軌道。
図3.2(b)・図3.3(a)：μ = 0.2 と μ = 5 の x(t)（x(0) = 0.5、v(0) = 0）。図3.3(b)：μ = 5 のリミットサイクルを (x, y = v/μ + x³/3 − x) で。
あわせて、周期と振幅（μ = 0.2, 1, 5, 10, 20）を求め、本文・検算で使う。
出力：volumes/v61/vdp.json。使い方：python3 -B ja/volumes/v61/checks/fig_vdp.py"""
import json
import math
import pathlib

OUT = pathlib.Path(__file__).resolve().parent.parent / "vdp.json"


def rk4(s, dt, mu):
    def f(x, v):
        return v, mu * (1 - x * x) * v - x
    x, v = s
    k1 = f(x, v)
    k2 = f(x + dt / 2 * k1[0], v + dt / 2 * k1[1])
    k3 = f(x + dt / 2 * k2[0], v + dt / 2 * k2[1])
    k4 = f(x + dt * k3[0], v + dt * k3[1])
    return (x + dt / 6 * (k1[0] + 2 * k2[0] + 2 * k3[0] + k4[0]), v + dt / 6 * (k1[1] + 2 * k2[1] + 2 * k3[1] + k4[1]))


def run(s, mu, tmax, dt=0.001, every=10):
    pts = [[round(s[0], 4), round(s[1], 4)]]
    n = int(round(tmax / dt))
    for k in range(1, n + 1):
        s = rk4(s, dt, mu)
        if k % every == 0:
            pts.append([round(s[0], 4), round(s[1], 4)])
    return pts, s


def cycle(mu, dt=0.0005):
    """十分長く積分してから、v が負から正に変わる（x < 0 で）点を2回つかまえ、その間を1周とする。周期と x の最大値も返す。"""
    s = (2.0, 0.0)
    for _ in range(int(200 / dt)):
        s = rk4(s, dt, mu)
    t, crossings, pts, xmax = 0.0, [], [], 0.0
    prev = s
    while len(crossings) < 3:
        s = rk4(prev, dt, mu)
        t += dt
        if prev[1] < 0 <= s[1] and s[0] < 0:
            frac = -prev[1] / (s[1] - prev[1])
            crossings.append(t - dt + frac * dt)
        if len(crossings) >= 1 and len(crossings) < 3:
            xmax = max(xmax, abs(s[0]))
        if len(crossings) == 1 and int(round(t / dt)) % 8 == 0:
            pts.append([round(s[0], 4), round(s[1], 4)])
        prev = s
    period = (crossings[2] - crossings[0]) / 2
    return period, xmax, pts


periods = {}
for mu in (0.2, 1.0, 5.0, 10.0, 20.0):
    T, A, pts = cycle(mu)
    periods[str(mu)] = {"T": round(T, 4), "xmax": round(A, 4)}
    if mu == 1.0:
        lc = pts + [pts[0]]
    if mu == 5.0:
        # 図3.3(b)：y = v/μ + F(x)、F(x) = x³/3 − x の平面でのリミットサイクル
        lie = [[p[0], round(p[1] / mu + p[0] ** 3 / 3 - p[0], 4)] for p in pts]
        lie.append(lie[0])
# 図3.2：μ = 1 の軌道（内側から1本、外側から2本）
traj = []
for s0, tm in (((0.1, 0.0), 14.0), ((0.0, 3.6), 5.0), ((0.0, -3.6), 5.0)):
    pts, _ = run(s0, 1.0, tm)
    traj.append(pts)
# 図3.3：x(t)
ts = {}
for mu in (0.2, 5.0):
    pts, _ = run((0.5, 0.0), mu, 40.0, every=20)
    ts[str(mu)] = [[round(0.02 * i, 3), p[0]] for i, p in enumerate(pts)]
OUT.write_text(json.dumps({"limit": lc, "traj": traj, "ts": ts, "lienard5": lie, "periods": periods}, separators=(",", ":")))
print(OUT, periods)
