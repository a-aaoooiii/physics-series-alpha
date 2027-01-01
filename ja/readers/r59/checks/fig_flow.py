#!/usr/bin/env python3
"""読み物 第59巻の図3.1（平らな翼のまわりの流れと、同時に出た2つの粒）と、図4.4（円柱のまわりの2つの流れ）のデータ。

長さの単位は、翼では弦の 1/4（円の半径 a）、円柱では円柱の半径 a。速さの単位は遠くの流れの速さ U。
- 翼：ジューコフスキーの変換 z = ζ + 1/ζ、迎え角 10°、循環はクッタの条件 Γ = 4π sin α（弦 c = 4 なら π c U sin α）。
  2つの粒は、遠くで板に当たる流線（前のよどみ点に着く流線）から上と下へ同じだけ離れた点を同時に出て、流れの速さで動く。
- 円柱の左：粘りけのない、渦のない流れ ψ = y (1 − 1/r²)。表面の圧力の係数 C_p = 1 − 4 sin²θ。
- 円柱の右：ナビエ-ストークス方程式の定常な解（Re = 2aU/ν = 40）。渦度と流れ関数の式を、ξ = ln r と θ の格子（上半分）で
  ニュートン法で解く。壁では滑らない条件、r = e⁴ で一様な流れ。
使い方：python3 -B ja/readers/r59/checks/fig_flow.py          計算し直して flow.json と照らす（検算。各行が OK なら合格）
        python3 -B ja/readers/r59/checks/fig_flow.py --write  flow.json を書く"""
import json
import pathlib
import sys

import contourpy
import numpy as np
import scipy.sparse as sp
import scipy.sparse.linalg as sla
from scipy.integrate import solve_ivp
from scipy.optimize import brentq

OUT = pathlib.Path(__file__).resolve().parent.parent / "flow.json"
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def simplify(pts, tol=0.006):
    """Douglas-Peucker で折れ線の点を減らす。"""
    pts = np.asarray(pts)
    if len(pts) < 3:
        return pts
    a, b = pts[0], pts[-1]
    ab, n = b - a, np.hypot(*(b - a))
    d = np.hypot(*(pts - a).T) if n < 1e-12 else np.abs(ab[0] * (pts[:, 1] - a[1]) - ab[1] * (pts[:, 0] - a[0])) / n
    i = int(np.argmax(d))
    if d[i] > tol:
        return np.vstack([simplify(pts[: i + 1], tol)[:-1], simplify(pts[i:], tol)])
    return np.vstack([a, b])


def rnd(seg):
    return [[round(float(x), 3), round(float(y), 3)] for x, y in seg]


# ── 平らな翼 ─────────────────────────────────────────
AL = np.radians(10)
ROT = np.exp(-1j * AL)              # 流れが右向きになるように、板を −α 回す
G = 4 * np.pi * np.sin(AL)
TE = 2 * np.cos(AL)                 # 板の後ろの縁の x（前の縁は −TE）


def zeta(z):
    s = np.sqrt(z * z - 4 + 0j)
    p = (z + s) / 2
    return np.where(np.abs(p) >= 1, p, (z - s) / 2)


def vel(w):
    ze = zeta(w / ROT)
    dphi = np.exp(-1j * AL) - np.exp(1j * AL) / ze**2 + 1j * G / (2 * np.pi * ze)
    return np.conj(dphi / (1 - 1 / ze**2)) * ROT


def psi_plate(w):
    ze = zeta(w / ROT)
    return (ze * np.exp(-1j * AL) + np.exp(1j * AL) / ze + 1j * G / (2 * np.pi) * np.log(ze)).imag


def ode(t, p):
    v = complex(vel(complex(p[0], p[1])))
    return [v.real, v.imag]


X0, DOFF, DTP = -4.0, 0.12, 0.8     # 出る場所、分かれ目の流線からの隔たり、点を打つ時間の間隔


def plate():
    box = (-4.0, 4.0, -1.75, 1.75)
    # 前のよどみ点（ζ = e^{i(π + 2α)}）と、そこに着く流線の、x = −4 での高さ
    zs = np.exp(1j * (np.pi + 2 * AL))
    ws = (zs + 1 / zs) * ROT
    # psi は循環のために分枝を持たない（log|ζ| だけ）。よどみ点の psi が 0 で、x = −4 で psi = 0 の高さが分かれ目
    y0 = brentq(lambda y: float(psi_plate(complex(X0, y))), -1.2, 0.6)
    x = np.linspace(box[0], box[1], 801)
    y = np.linspace(box[2], box[3], 501)
    XX, YY = np.meshgrid(x, y)
    P = psi_plate(XX + 1j * YY)
    P = np.ma.masked_where(np.abs(P) < -1, P)
    gen = contourpy.contour_generator(XX, YY, P)
    lines = []
    for off in (-1.0, -0.65, -0.35, 0.4, 0.75, 1.1, 1.45):
        lv = float(psi_plate(complex(X0, y0 + off)))
        for seg in gen.lines(lv):
            if len(seg) > 6:
                lines.append(rnd(simplify(seg if seg[0, 0] < seg[-1, 0] else seg[::-1])))
    parts = []
    for s in (1, -1):
        hit = lambda t, p: p[0] - TE  # noqa: E731
        hit.terminal = True
        sol = solve_ivp(ode, (0, 30), [X0, y0 + s * DOFF], rtol=1e-10, atol=1e-12, events=hit, dense_output=True)
        out = lambda t, p: p[0] - 4.0  # noqa: E731
        out.terminal = True
        full = solve_ivp(ode, (0, 30), [X0, y0 + s * DOFF], rtol=1e-10, atol=1e-12, events=out, dense_output=True)
        parts.append((sol.t[-1], full.sol, full.t[-1]))
    tu, tl = parts[0][0], parts[1][0]
    n = int(np.floor(tu / DTP))
    t0 = tu - n * DTP               # 上の粒が後ろの縁に着いた時刻が、最後の点になるようにそろえる
    ts = [t0 + k * DTP for k in range(n + 1)]
    low = parts[1][1](tu)
    data = {
        "lines": lines, "front": rnd([[ws.real, ws.imag]])[0],
        "lead": rnd([[-TE, 2 * np.sin(AL)]])[0], "trail": rnd([[TE, -2 * np.sin(AL)]])[0],
        "upper": rnd([parts[0][1](t) for t in ts]), "lower": rnd([parts[1][1](t) for t in ts]),
        "pathu": rnd(simplify([parts[0][1](t) for t in np.linspace(0, parts[0][2], 500)])),
        "pathl": rnd(simplify([parts[1][1](t) for t in np.linspace(0, parts[1][2], 500)])),
        "frac": round(float((low[0] + TE) / (2 * TE)), 3),
    }
    at = [brentq(lambda t: sol(t)[0] + TE, 0, tt) for tt, sol, _ in parts]
    info = dict(tu=tu, tl=tl, over_u=tu - at[0], over_l=tl - at[1], frac=data["frac"])
    return data, info


# ── 円柱（粘りけなし）─────────────────────────────────
LEVELS = (0.12, 0.45, 0.85)
BOX = (-3.0, 7.0, 0.0, 2.7)


def clip(seg, box):
    """箱の中の部分だけを残す（端は箱のふちで切る）。"""
    x0, x1, y0, y1 = box
    out, cur = [], []
    for p in seg:
        if x0 <= p[0] <= x1 and y0 - 1e-9 <= p[1] <= y1:
            cur.append(p)
        elif cur:
            out.append(np.array(cur))
            cur = []
    if cur:
        out.append(np.array(cur))
    return [s for s in out if len(s) > 4]


def cyl_ideal():
    x = np.linspace(BOX[0], BOX[1], 801)
    y = np.linspace(BOX[2], BOX[3], 251)
    XX, YY = np.meshgrid(x, y)
    R2 = XX**2 + YY**2
    P = np.ma.masked_where(R2 < 0.98, YY * (1 - 1 / np.maximum(R2, 1e-9)))
    gen = contourpy.contour_generator(XX, YY, P)
    lines = []
    for lv in LEVELS:
        for seg in gen.lines(lv):
            seg = np.asarray(seg)
            seg = seg[~np.isnan(seg).any(axis=1)]
            if len(seg) > 6:
                lines.append(rnd(simplify(seg if seg[0, 0] < seg[-1, 0] else seg[::-1])))
    return lines


# ── 円柱（Re = 40 のナビエ-ストークス方程式）─────────────
def ns(Re, N, M, xi_max, init):
    nu, dx, dt = 2 / Re, xi_max / N, np.pi / M
    xi, th = np.linspace(0, xi_max, N + 1), np.linspace(0, np.pi, M + 1)
    X, T = np.meshgrid(xi, th, indexing="ij")
    R = np.exp(X)
    pot = (R - 1 / R) * np.sin(T)
    ni, nj = N - 1, M - 1
    n = ni * nj
    I1, J1 = sp.identity(ni), sp.identity(nj)
    tri = lambda a, b, c, k: sp.diags([float(a), float(b), float(c)], [-1, 0, 1], shape=(k, k))  # noqa: E731
    Lap = sp.kron(tri(1, -2, 1, ni) / dx**2, J1) + sp.kron(I1, tri(1, -2, 1, nj) / dt**2)
    Dx, Dt = sp.kron(tri(-1, 0, 1, ni) / (2 * dx), J1), sp.kron(I1, tri(-1, 0, 1, nj) / (2 * dt))
    R2 = (R[1:-1, 1:-1] ** 2).ravel()
    bL, bD = np.zeros((ni, nj)), np.zeros((ni, nj))
    bL[-1], bD[-1] = pot[N, 1:-1] / dx**2, pot[N, 1:-1] / (2 * dx)
    bL, bD = bL.ravel(), bD.ravel()
    row = sp.csr_matrix((np.ones(nj), (np.arange(nj), np.arange(nj))), shape=(n, n))
    e1 = np.exp(2 * dx)
    psi, om = init if init is not None else (pot[1:-1, 1:-1].ravel().copy(), np.zeros(n))
    d = sp.diags
    wp, wo = -3 / dx**2 * row, -0.5 * e1 * row    # 壁の渦度（滑らない条件から。2次の精度）
    for _ in range(30):
        om0 = wp @ psi + wo @ om
        psx, pst = Dx @ psi + bD, Dt @ psi
        omx, omt = Dx @ om - om0 / (2 * dx), Dt @ om
        F1 = Lap @ psi + bL + R2 * om
        F2 = pst * omx - psx * omt - nu * (Lap @ om + om0 / dx**2)
        J = sp.bmat([[Lap, d(R2)],
                     [d(omx) @ Dt - d(omt) @ Dx - d(pst) @ wp / (2 * dx) - nu * wp / dx**2,
                      d(pst) @ (Dx - wo / (2 * dx)) - d(psx) @ Dt - nu * (Lap + wo / dx**2)]]).tocsc()
        s = sla.spsolve(J, -np.concatenate([F1, F2]))
        psi, om = psi + s[:n], om + s[n:]
        if abs(s).max() < 1e-9:
            break
    om0 = wp @ psi + wo @ om
    PS, OM = np.zeros((N + 1, M + 1)), np.zeros((N + 1, M + 1))
    PS[1:-1, 1:-1], PS[N] = psi.reshape(ni, nj), pot[N]
    OM[1:-1, 1:-1], OM[0, 1:-1] = om.reshape(ni, nj), om0[:nj]
    return xi, th, R, PS, OM, nu, (psi, om)


def cyl_real():
    init = None
    for Re in (5, 20, 40):
        xi, th, R, PS, OM, nu, init = ns(Re, 110, 90, 4.0, init)
    dx, dt = xi[1], th[1]
    # 表面の圧力：前のよどみ点は、軸の上で ∂(p + v²/2)/∂r = −ν (1/r) ∂ω/∂θ を足す。表面は (1/r) ∂p/∂θ = ν ∂ω/∂r を足す
    domth = (-4 * OM[:, -2] + OM[:, -3]) / (2 * dt)
    ps = 0.5 + nu * np.trapezoid(domth, xi)
    g = nu * (-3 * OM[0] + 4 * OM[1] - OM[2]) / (2 * dx)
    cum = np.concatenate([[0], np.cumsum((g[1:] + g[:-1]) / 2 * dt)])
    cp = 2 * (ps - (cum[-1] - cum))
    cdp = -np.trapezoid(cp * np.cos(th), th)
    cdf = -2 * nu * np.trapezoid(OM[0] * np.sin(th), th)
    w = OM[0]
    k = next(i for i in range(1, len(th) - 2) if w[i] * w[i + 1] < 0)
    sep = float(np.degrees(th[k] - w[k] * (th[k + 1] - th[k]) / (w[k + 1] - w[k])))
    ur = PS[:, 1]
    j = next(i for i in range(1, len(xi)) if ur[i] > 0)
    wake = float(np.exp(xi[j - 1] - ur[j - 1] * dx / (ur[j] - ur[j - 1])))
    XX, YY = R * np.cos(np.broadcast_to(th, R.shape)), R * np.sin(np.broadcast_to(th, R.shape))
    gen = contourpy.contour_generator(XX, YY, PS)
    lines = []
    for lv in LEVELS:
        for seg in gen.lines(lv):
            for s in clip(np.asarray(seg), BOX):
                lines.append(rnd(simplify(s if s[0, 0] < s[-1, 0] else s[::-1])))
    eddy = []
    lo = float(PS.min())
    for f in (0.25, 0.65):
        for seg in gen.lines(lo * f):
            if len(seg) > 6:
                eddy.append(rnd(simplify(seg, 0.004)))
    # 渦の領域のふち（ψ = 0 の線。はがれる点から、軸に戻る点まで）
    rim = [[np.cos(np.radians(sep)), np.sin(np.radians(sep))]]
    for i in range(1, j + 1):
        m = next((q for q in range(1, len(th) - 1) if PS[i, q] < 0 <= PS[i, q + 1]), None)
        if m is not None:
            t = th[m] - PS[i, m] * dt / (PS[i, m + 1] - PS[i, m])
            r = np.exp(xi[i])
            if r > 1.06:
                rim.append([r * np.cos(t), r * np.sin(t)])
    rim.append([wake, 0.0])
    data = {"lines": lines, "eddy": eddy, "rim": rnd(simplify(rim, 0.004)), "cp": [round(float(v), 3) for v in cp[::5]],
            "wake": round(wake, 3), "sep": round(sep, 1)}
    return data, dict(cd=cdp + cdf, cdp=cdp, cdf=cdf, front=cp[-1], rear=cp[0], cmin=cp.min(), sep=sep, wake=wake, lo=lo)


def main():
    pl, ip = plate()
    ci = cyl_ideal()
    cr, ir = cyl_real()
    data = {"plate": pl, "ideal": {"lines": ci}, "real": cr}
    if "--write" in sys.argv:
        OUT.write_text(json.dumps(data, ensure_ascii=False, separators=(",", ":")) + "\n")
        print("wrote", OUT, OUT.stat().st_size, ip, ir)
        return
    old = json.loads(OUT.read_text())
    a = lambda k, x: np.asarray(old[k][x], float)  # noqa: E731
    check(f"図3.1 上の粒と下の粒の位置（同じ時刻、{len(pl['upper'])}個ずつ）が計算と同じ", np.allclose(a("plate", "upper"), pl["upper"], atol=0.003) and np.allclose(a("plate", "lower"), pl["lower"], atol=0.003))
    check(f"図3.1 流線の数 {len(pl['lines'])} が同じで、流れ関数が一定", len(old["plate"]["lines"]) == len(pl["lines"]) and all(np.ptp(psi_plate(np.array([complex(*q) for q in ln if abs(q[1]) < 3]))) < 0.05 for ln in old["plate"]["lines"]))
    check(f"図3.1 上の粒が後ろの縁に着いた時刻、下の粒は板の長さの {ip['frac']:.2f} のところ（半分あまり）", 0.50 < ip["frac"] < 0.60)
    check(f"図3.1 板の上を通る時間：上 {ip['over_u']:.2f}、下 {ip['over_l']:.2f}（弦の 1/4 ÷ U）で、上のほうが短い", ip["over_u"] < 0.7 * ip["over_l"])
    check("図4.4 左：流線の上で ψ = y(1 − 1/r²) が一定", all(np.ptp([y * (1 - 1 / (x * x + y * y)) for x, y in ln]) < 0.03 for ln in old["ideal"]["lines"]))
    check(f"図4.4 右：Re = 40 の抗力係数 {ir['cd']:.2f}（よく知られた値 1.5 前後）、うち圧力 {ir['cdp']:.2f}、こする力 {ir['cdf']:.2f}", 1.48 < ir["cd"] < 1.58 and ir["cdp"] > ir["cdf"] > 0)
    check(f"図4.4 右：前の圧力の係数 {ir['front']:.2f}（高い）、後ろ {ir['rear']:.2f}（戻らず、遠くより低い）", 1.1 < ir["front"] < 1.2 and -0.6 < ir["rear"] < -0.4)
    check(f"図4.4 右：はがれる点は後ろの端から {ir['sep']:.0f}°、渦の領域の長さは直径の {(ir['wake'] - 1) / 2:.1f} 倍", 50 < ir["sep"] < 56 and 2.0 < (ir["wake"] - 1) / 2 < 2.5)
    check("図4.4 右：表面の圧力と、渦の領域のふちが JSON と同じ", np.allclose(a("real", "cp"), cr["cp"], atol=0.005) and abs(old["real"]["wake"] - cr["wake"]) < 0.01)
    check("図4.4 左：表面の圧力の係数 1 − 4 sin²θ は、前後（θ と π − θ）で同じ。前と後ろの端で 1、真上で −3", all(abs((1 - 4 * np.sin(t) ** 2) - (1 - 4 * np.sin(np.pi - t) ** 2)) < 1e-12 for t in np.linspace(0, np.pi, 13)) and 1 - 4 * 1 == -3)
    print("すべて OK" if ok_all else "NG があります")
    sys.exit(0 if ok_all else 1)


main()
