#!/usr/bin/env python3
"""第61巻 第2節 図2.3 のデータ：摩擦のある振り子 θ' = ω、ω' = −sin θ − bω（b = 0.3）の相空間の軌道。
ふつうの軌道（青）、鞍点 (±π, 0) に入ってくる軌道（赤。時間を逆に進めて求める）、鞍点から出ていく軌道（橙）。
窓 θ ∈ [−1.25π, 1.25π]、ω ∈ [−2.6, 2.6] の外に出た部分は切る。
出力：volumes/v61/dpend.json。使い方：python3 -B ja/volumes/v61/checks/fig_dpend.py"""
import json
import math
import pathlib

B = 0.3
X0, X1, Y0, Y1 = -1.25 * math.pi, 1.25 * math.pi, -2.6, 2.6
OUT = pathlib.Path(__file__).resolve().parent.parent / "dpend.json"


def rhs(s, sign=1.0):
    th, om = s
    return (sign * om, sign * (-math.sin(th) - B * om))


def rk4(s, dt, sign=1.0):
    k1 = rhs(s, sign)
    k2 = rhs((s[0] + dt / 2 * k1[0], s[1] + dt / 2 * k1[1]), sign)
    k3 = rhs((s[0] + dt / 2 * k2[0], s[1] + dt / 2 * k2[1]), sign)
    k4 = rhs((s[0] + dt * k3[0], s[1] + dt * k3[1]), sign)
    return (s[0] + dt / 6 * (k1[0] + 2 * k2[0] + 2 * k3[0] + k4[0]),
            s[1] + dt / 6 * (k1[1] + 2 * k2[1] + 2 * k3[1] + k4[1]))


def inside(s, pad=0.0):
    return X0 - pad <= s[0] <= X1 + pad and Y0 - pad <= s[1] <= Y1 + pad


def orbit(s, tmax, sign=1.0, dt=0.005, every=6, stop_r=None):
    """窓の中の部分を、切れ目ごとの折れ線のリストで返す。"""
    segs, cur = [], []
    n = int(tmax / dt)
    for k in range(n + 1):
        if inside(s):
            if k % every == 0:
                cur.append([round(s[0], 4), round(s[1], 4)])
        else:
            if len(cur) > 1:
                segs.append(cur)
            cur = []
            if not inside(s, pad=6.0):
                break
        if stop_r is not None and math.hypot(s[0] - stop_r[0], s[1] - stop_r[1]) < stop_r[2]:
            cur.append([round(s[0], 4), round(s[1], 4)])
            break
        s = rk4(s, dt, sign)
    if len(cur) > 1:
        segs.append(cur)
    return segs


# 鞍点 (π, 0) のヤコビ行列 [[0, 1], [1, −b]] の固有値と固有ベクトル (1, λ)
lu = (-B + math.sqrt(B * B + 4)) / 2
ls = (-B - math.sqrt(B * B + 4)) / 2
eps = 1e-4
stable, unstable = [], []
for xs in (-math.pi, math.pi):
    for sg in (1, -1):
        n = math.hypot(1, ls)
        stable += orbit((xs + sg * eps / n, sg * eps * ls / n), 40, sign=-1.0)
        n = math.hypot(1, lu)
        unstable += orbit((xs + sg * eps / n, sg * eps * lu / n), 60, stop_r=(0.0, 0.0, 0.04))
# ふつうの軌道：上下の端から出発。原点から 1.05 の内側に入ったら止める（中のうずは橙の軌道に任せる）
starts = [(-0.5, 2.6), (1.6, 2.6), (0.5, -2.6), (-1.6, -2.6)]
orbits = []
arrows = []


def arrow_at_len(seg, L, rev=False):
    """折れ線の始めから弧の長さ L の所に、進む向きの矢印を置く（rev なら逆向き）。"""
    tot = sum(math.hypot(seg[i][0] - seg[i - 1][0], seg[i][1] - seg[i - 1][1]) for i in range(1, len(seg)))
    L = min(L, tot / 2)
    s = 0.0
    for i in range(1, len(seg)):
        a, b2 = seg[i - 1], seg[i]
        s += math.hypot(b2[0] - a[0], b2[1] - a[1])
        if s >= L:
            break
    if rev:
        a, b2 = b2, a
    return [a[0], a[1], b2[0] - a[0], b2[1] - a[1]]


for st in starts:
    segs = orbit(st, 30, stop_r=(0.0, 0.0, 1.05))
    orbits += segs
    arrows.append(arrow_at_len(segs[0], 1.4))
# 鞍点に入ってくる軌道は時間を逆に求めたので、矢印は向きを逆にする（鞍点に向かう向き）
for seg in stable:
    arrows.append(arrow_at_len(seg, 1.1, rev=True))
for seg in unstable:
    arrows.append(arrow_at_len(seg, 1.1))
OUT.write_text(json.dumps({"b": B, "win": [X0, X1, Y0, Y1], "orbits": orbits, "stable": stable,
                           "unstable": unstable, "arrows": arrows, "lu": lu, "ls": ls}, separators=(",", ":")))
print(OUT, sum(len(s) for s in orbits + stable + unstable), "点")
