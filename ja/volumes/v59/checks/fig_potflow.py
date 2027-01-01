"""第59巻 第6節の図（円柱のまわりの流れと、平らな翼のまわりの流れの流線）のデータをつくる。

長さの単位は円柱の半径 a、速さの単位は遠くの流れの速さ U（a = U = 1）。
- 円柱（循環なし）：Φ = z + 1/z、ψ = y (1 − 1/r²)
- 円柱（時計回りの循環 Γ = 2π a U）：Φ = z + 1/z + i (Γ/2π) log z、ψ = y (1 − 1/r²) + (Γ/2π) ln r
- 平らな翼（ジューコフスキーの変換 z = ζ + 1/ζ、弦 4a、迎え角 α）：
  ζ 平面で Φ = ζ e^{−iα} + e^{iα}/ζ + i (Γ/2π) log ζ、クッタの条件から Γ = 4π a U sin α。
  図は、流れが右向きになるよう全体を −α 回して描く（w = z e^{−iα}）。
一般の流線は ψ の等高線、よどみ点から出る流線（ψ = 0 の枝）は、よどみ点から速度に沿ってたどる。
出力：volumes/v59/potflow.json（図の座標の折れ線、矢印、よどみ点）。
使い方：python3 -B ja/volumes/v59/checks/fig_potflow.py
"""
import json
import pathlib

import contourpy
import numpy as np
from scipy.integrate import solve_ivp

OUT = pathlib.Path(__file__).resolve().parent.parent / "potflow.json"


def simplify(pts, tol):
    """Douglas-Peucker で折れ線の点を減らす。"""
    pts = np.asarray(pts)
    if len(pts) < 3:
        return pts
    a, b = pts[0], pts[-1]
    ab = b - a
    n = np.hypot(*ab)
    if n < 1e-12:
        d = np.hypot(*(pts - a).T)
    else:
        d = np.abs(ab[0] * (pts[:, 1] - a[1]) - ab[1] * (pts[:, 0] - a[0])) / n
    i = int(np.argmax(d))
    if d[i] > tol:
        left = simplify(pts[: i + 1], tol)
        right = simplify(pts[i:], tol)
        return np.vstack([left[:-1], right])
    return np.vstack([a, b])


def rnd(seg):
    return [[round(float(x), 3), round(float(y), 3)] for x, y in seg]


def lines_of(X, Y, P, levels, xa, tol=0.004):
    """等高線の折れ線（点を減らしたもの）と、x = xa のあたりの矢印。"""
    gen = contourpy.contour_generator(X, Y, P)
    lines, arrows = [], []
    for lv in levels:
        for seg in gen.lines(lv):
            seg = np.asarray(seg)
            seg = seg[~np.isnan(seg).any(axis=1)]
            if len(seg) < 6:
                continue
            # 左から右へ向くようにそろえる（流れの向き）
            if seg[0, 0] > seg[-1, 0]:
                seg = seg[::-1]
            lines.append(rnd(simplify(seg, tol)))
            ar = arrow_on(seg, xa)
            if ar is not None:
                arrows.append(ar)
    return lines, arrows


def arrow_on(seg, xa, length=0.32):
    """折れ線の x = xa のあたりに、右向きの矢印（始点・終点）を置く。そこを通らない線には置かない。"""
    seg = np.asarray(seg)
    i = int(np.argmin(np.abs(seg[:, 0] - xa)))
    if abs(seg[i, 0] - xa) > 0.05:
        return None
    i = min(max(i, 1), len(seg) - 2)
    t = seg[i + 1] - seg[i - 1]
    t = t / np.hypot(*t)
    p = seg[i]
    q = p + length * t
    return [round(float(p[0]), 3), round(float(p[1]), 3), round(float(q[0]), 3), round(float(q[1]), 3)]


def trace(vel, start, sign, box, smax=12.0):
    """よどみ点のそばから、速度の向き（sign = −1 なら逆向き）に流線をたどる。"""
    x0, x1, y0, y1 = box

    def f(s, p):
        vx, vy = vel(p[0], p[1])
        n = np.hypot(vx, vy) + 1e-15
        return [sign * vx / n, sign * vy / n]

    def leave(s, p):
        return min(p[0] - x0, x1 - p[0], p[1] - y0, y1 - p[1])

    leave.terminal = True
    sol = solve_ivp(f, (0, smax), start, events=leave, max_step=0.02, rtol=1e-9, atol=1e-11)
    return sol.y.T


# ── 円柱 ─────────────────────────────────────────────
BOX_C = (-3.0, 3.0, -2.1, 2.1)
# 流線が図の左の縁を通る高さ。循環があると、流れは円柱の手前で持ち上がり（上の流線は
# 円柱の真上で図からはみ出しやすい）、多くが円柱の上を通るので、高さを選び直す。
HEIGHTS_C = {0.0: [-1.75, -1.35, -0.95, -0.55, -0.22, 0.22, 0.55, 0.95, 1.35, 1.75],
             1.0: [-2.0, -1.65, -1.0, -0.6, -0.2, 0.2, 0.6, 0.95, 1.25]}


def cylinder(g):
    """g = Γ/(2π a U)（時計回り）。"""
    x = np.linspace(BOX_C[0], BOX_C[1], 1201)
    y = np.linspace(BOX_C[2], BOX_C[3], 841)
    X, Y = np.meshgrid(x, y)
    R2 = X**2 + Y**2
    with np.errstate(divide="ignore", invalid="ignore"):
        P = Y * (1 - 1 / R2) + g * 0.5 * np.log(R2)
    P = np.ma.masked_where(R2 < 1.0, P)
    xl = BOX_C[0]
    levels = [h * (1 - 1 / (xl**2 + h**2)) + g * 0.5 * np.log(xl**2 + h**2) for h in HEIGHTS_C[g]]
    lines, arrows = lines_of(X, Y, P, levels, -2.35)
    data = {"lines": lines, "arrows": arrows}

    def vel(px, py):
        z = complex(px, py)
        w = 1 - 1 / z**2 + 1j * g / z  # v_x − i v_y
        return w.real, -w.imag

    # よどみ点：円の上で、時計回りの速さ 2 sinθ + g = 0
    s = -g / 2
    th = [np.arcsin(s), np.pi - np.arcsin(s)]
    stag = [[round(float(np.cos(t)), 3), round(float(np.sin(t)), 3)] for t in th]
    div = []
    for t in th:
        p0 = [1.01 * np.cos(t), 1.01 * np.sin(t)]
        # 前のよどみ点（x < 0）へは上流から流れこむので逆向きにたどる
        sign = -1 if np.cos(t) < 0 else 1
        tr = trace(vel, p0, sign, BOX_C)
        tr = np.vstack([[np.cos(t), np.sin(t)], tr])
        if sign < 0:
            tr = tr[::-1]
        div.append(rnd(simplify(tr, 0.003)))
    data["dividing"] = div
    data["stag"] = stag
    return data


# ── 平らな翼 ───────────────────────────────────────────
ALPHA = np.deg2rad(10.0)
BOX_P = (-3.4, 3.4, -1.75, 1.75)
# よどみ点へ流れこむ流線は、図の左の縁を y ≈ −0.29 で通るので、それをはさんで等しい間隔に並べる
HEIGHTS_P = [-1.43, -1.05, -0.67, 0.09, 0.47, 0.85, 1.2, 1.52]


def zeta_of(z):
    """ジューコフスキーの変換 z = ζ + 1/ζ の逆で、|ζ| ≥ 1 の枝（切れ目は板の上）。"""
    s = np.sqrt(z - 2 + 0j) * np.sqrt(z + 2 + 0j)
    return (z + s) / 2


def plate():
    a = ALPHA
    g = 2 * np.sin(a)  # Γ/(2π) = 2 a U sin α
    rot = np.exp(1j * a)  # 図の座標 w から板の座標 z へ：z = w e^{iα}
    x = np.linspace(BOX_P[0], BOX_P[1], 1361)
    y = np.linspace(BOX_P[2], BOX_P[3], 701)
    X, Y = np.meshgrid(x, y)
    Z = (X + 1j * Y) * rot
    ZE = zeta_of(Z)
    Phi = ZE * np.exp(-1j * a) + np.exp(1j * a) / ZE + 1j * g * np.log(ZE)
    P = Phi.imag

    def psi_at(px, py):
        ze = zeta_of(np.array([complex(px, py) * rot]))[0]
        return (ze * np.exp(-1j * a) + np.exp(1j * a) / ze + 1j * g * np.log(ze)).imag

    levels = [psi_at(BOX_P[0], h) for h in HEIGHTS_P]
    lines, arrows = lines_of(X, Y, P, levels, -2.75)
    data = {"lines": lines, "arrows": arrows}

    def vel(px, py):
        # ζ 平面の速度から、z 平面、図の座標へ
        z = complex(px, py) * rot
        ze = complex(zeta_of(np.array([z]))[0])
        dphi = np.exp(-1j * a) - np.exp(1j * a) / ze**2 + 1j * g / ze
        dz = 1 - 1 / ze**2
        wz = dphi / dz  # 板の座標での v_x − i v_y
        vz = np.conj(wz) / rot  # 図の座標での v_x + i v_y
        return vz.real, vz.imag

    # よどみ点：ζ = 1（後ろの縁）と ζ = e^{i(π + 2α)}（下の面）
    lead = complex(-2, 0) / rot
    trail = complex(2, 0) / rot
    zf = 2 * np.cos(np.pi + 2 * a)  # 板の座標（実軸の上）
    front = complex(zf, 0) / rot
    div = []
    # 後ろの縁から流れ去る流線：板の向きに少し離れた点からたどる
    p0 = trail + 0.01 * np.exp(-1j * a)
    tr = trace(vel, [p0.real, p0.imag], 1, BOX_P)
    tr = np.vstack([[trail.real, trail.imag], tr])
    div.append(rnd(simplify(tr, 0.003)))
    # 前のよどみ点へ流れこむ流線：下の面から板に垂直に少し離れた点から、逆向きにたどる
    nrm = -1j * np.exp(-1j * a)  # 板の下の面から外へ向く単位法線（図の座標）
    p0 = front + 0.01 * nrm
    tr = trace(vel, [p0.real, p0.imag], -1, BOX_P)
    tr = np.vstack([[front.real, front.imag], tr])[::-1]
    div.append(rnd(simplify(tr, 0.003)))
    data["dividing"] = div
    data["lead"] = [round(lead.real, 3), round(lead.imag, 3)]
    data["trail"] = [round(trail.real, 3), round(trail.imag, 3)]
    data["front"] = [round(front.real, 3), round(front.imag, 3)]
    return data


def main():
    out = {"cyl0": cylinder(0.0), "cyl1": cylinder(1.0), "plate": plate()}
    OUT.write_text(json.dumps(out, ensure_ascii=False, separators=(",", ":")))
    n = sum(len(l) for k in out for l in out[k]["lines"])
    print(f"wrote {OUT}（点の数 {n}）")


if __name__ == "__main__":
    main()
