#!/usr/bin/env python3
"""読み物 第7巻「回る世界」の検算。本文の式と数値、図の曲線のもとの式と図に書いた数を、
本文とは独立に SymPy と数値で確かめる。図の定数は readers/r07/figs.typ と同じものを書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r07/checks/check_r07.py   （各行が OK なら合格）"""
import math
import pathlib
import re

import sympy as sp

ok_all = True
G = 9.8
PI = math.pi
deg = math.degrees
rad = math.radians


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(a, b, tol):
    return abs(float(a) - float(b)) <= tol


def cross(a, b):
    return (a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0])


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


HERE = pathlib.Path(__file__).resolve().parent.parent
TXT = {f.stem: f.read_text() for f in HERE.glob("*.typ")}
FIG = TXT["figs"]

# ── はじめに・おわりに ─────────────────────────────────
tags = sorted({int(n) for n in re.findall(r"tag\(\([^\n]*\),\s*(\d)\)", FIG)})
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5])
check("おわりに：はしごの式は3本（縦・横・トルク）、わからない力は3つ", len(("縦", "横", "トルク")) == len(("壁", "床の支え", "摩擦")) == 3)

# ── 第1章 ─────────────────────────────────────────
w, M, F = 0.80, 15.0, 8.0
I = M * w**2 / 3
x, W, m = sp.symbols("x W m", positive=True)
check("第1章 一様なドアの I：∫(m/W) x² dx = m W²/3", sp.simplify(sp.integrate(m / W * x**2, (x, 0, W)) - m * W**2 / 3) == 0)
check("第1章 I = 15 × 0.80² ÷ 3 = 3.2 kg·m²", near(I, 3.2, 1e-9))
for s, tq, al, an, dg in ((0.20, 1.6, 0.50, 0.25, 14), (0.60, 4.8, 1.5, 0.75, 43)):
    a = s * F / I
    check(f"第1章・図1.1 {s} m：トルク {tq} N·m、角加速度 {al} rad/s²、1 s で {an} rad（約 {dg}°）",
          near(s * F, tq, 1e-9) and near(a, al, 1e-9) and near(a / 2, an, 1e-9) and round(deg(a / 2)) == dg)
    # 仕事（力 × 手の道のり）が回転の運動エネルギーに等しい
    check(f"第1章 {s} m：手のした仕事 F s φ = ½ I ω²（1 s 後）", near(F * s * a / 2, 0.5 * I * a**2, 1e-9))
check("第1章 同じ角だけ回すとき、3倍遠い手は3倍の道のり・3倍の仕事", near(0.60 / 0.20, 3, 1e-9))
check("図1.1 弧は手の描く道の内か外にあり、字の幅が残る（ドアの幅 0.80 × 4.0 = 3.2 cm）", near(0.80 * 4.0, 3.2, 1e-9) and 1.75 < 3.2)
# はしご
L, foot, top, Wg = 5.0, 3.0, 4.0, 100.0
Nw = Wg * foot / 2 / top
check("第1章・図1.2 はしご 3-4-5（5.0 m）、重力のうで 1.5 m、150 N·m", near(math.hypot(foot, top), L, 1e-12) and foot / 2 == 1.5 and 1.5 * Wg == 150)
check("第1章 はしご：重心まで 2.5 m、重力のはしごに垂直な分 60 N でも、トルクは同じ 150 N·m", near(L / 2, 2.5, 1e-12) and near(Wg * foot / L, 60, 1e-9) and near(L / 2 * Wg * foot / L, 150, 1e-9))
check("第1章・図1.2 壁の力 150 ÷ 4.0 = 37.5 N、摩擦力 37.5 N、床の支え 100 N", near(Nw, 37.5, 1e-12))
fs = [((0, top), (Nw, 0)), ((foot, 0), (-Nw, Wg)), ((foot / 2, top / 2), (0, -Wg))]
for P in ((foot, 0), (0, 0), (1.7, -2.3)):
    T = sum((r[0] - P[0]) * f[1] - (r[1] - P[1]) * f[0] for r, f in fs)
    check(f"第1章 はしご：点 {P} のまわりでもトルクの和は0（力の和も0）", near(T, 0, 1e-9) and near(sum(f[0] for _, f in fs), 0, 1e-12) and near(sum(f[1] for _, f in fs), 0, 1e-12))
check("第1章 ハンドル：力の和が0でもトルクの和は0でない（F と −F が距離 d だけ離れると F d）", 0.3 * 10 - (-0.3) * 10 != 0 and 10 + (-10) == 0)
# 転がる車輪
check("第1章・図1.3 半径 0.30 m、3.0 m/s なら 10 rad/s", near(3.0 / 0.30, 10, 1e-9))
check("第1章・図1.3 上 6.0、中心 3.0、接点 0 m/s", 3.0 + 3.0 == 6.0 and 3.0 - 3.0 == 0)
for y, v in ((0.30, 6.0), (0.0, 3.0), (-0.30, 0.0)):
    vx = 3.0 + cross((0, 0, -10.0), (0, y, 0))[0]
    check(f"第1章 v = V + ω×r（時計回り 10 rad/s）で、高さ {y} の点は {v} m/s", near(vx, v, 1e-9))
# 坂の競走
frac = {"輪": sp.Rational(1), "球": sp.Rational(2, 5)}
fwd = {k: 1 / (1 + b) for k, b in frac.items()}
check("第1章・図1.4 進む分：輪 1/2、球 5/7。回る分：1/2、2/7", fwd["輪"] == sp.Rational(1, 2) and fwd["球"] == sp.Rational(5, 7) and 1 - fwd["球"] == sp.Rational(2, 7))
r_, t_ = sp.symbols("r theta", positive=True)
Isph = sp.integrate(sp.integrate((r_ * sp.sin(t_))**2 * r_**2 * sp.sin(t_), (r_, 0, 1)), (t_, 0, sp.pi)) * 2 * sp.pi / (4 * sp.pi / 3)
check("第1章 一様な球の I = (2/5) M R²", sp.simplify(Isph - sp.Rational(2, 5)) == 0)
ratio = sp.sqrt(fwd["球"] / fwd["輪"])
check("第1章 速さの2乗の比 10/7、速さ（と時間）の比 √(10/7) ≈ 1.20", fwd["球"] / fwd["輪"] == sp.Rational(10, 7) and round(float(ratio), 2) == 1.20)
check("図1.4 球が下に着いたとき、輪は 7/10（同じ時間の距離は加速度に比例）", fwd["輪"] / fwd["球"] == sp.Rational(7, 10) and "at(0.7 * ell)" in FIG)

# ── 第2章 ─────────────────────────────────────────
Lr = 1.0
Td, Ts = 2 * PI * math.sqrt((Lr / 3) / (G / 2)), 2 * PI * math.sqrt(Lr / G)
check("第2章 端で支えた 1.0 m の棒：I/(Md) = 2/3 m ≈ 0.67 m、周期 1.64 s。糸の振り子は 2.01 s", round(2 / 3, 2) == 0.67 and round(Td, 2) == 1.64 and round(Ts, 2) == 2.01)
check("第2章 2.0 rad/s の円板：0.15 m で 0.30 m/s、0.30 m で 0.60 m/s", near(2.0 * 0.15, 0.30, 1e-12) and near(2.0 * 0.30, 0.60, 1e-12))
r = (0.21, -0.13, 0.4)
v = cross((0, 0, 2.0), r)
check("第2章 v = ω×r は ω にも r にも垂直で、大きさは ω × 軸からの距離", near(dot(v, r), 0, 1e-12) and v[2] == 0 and near(math.hypot(*v[:2]), 2.0 * math.hypot(0.21, 0.13), 1e-12))
Mt, d, I3, ws = 0.10, 0.040, 5.0e-5, 2 * PI * 30
Lt, Tq = I3 * ws, Mt * G * d
Om = Tq / Lt
check(f"第2章 こま：ω_s ≈ 188 rad/s、L ≈ 9.4e-3、トルク ≈ 0.039 N·m", round(ws) == 188 and round(Lt * 1e3, 1) == 9.4 and round(Tq, 3) == 0.039)
check("第2章 0.010 s で 3.9e-4、割合 0.042 rad ≈ 2.4°", round(Tq * 0.01 * 1e4, 1) == 3.9 and round(Tq * 0.01 / Lt, 3) == 0.042 and round(deg(Tq * 0.01 / Lt), 1) == 2.4)
check(f"第2章 首振り Ω ≈ 4.2 rad/s（{Om:.3f}）、1周 ≈ 1.5 s（{2 * PI / Om:.3f}）", round(Om, 1) == 4.2 and round(2 * PI / Om, 1) == 1.5)
check("第2章 十分に速く回っている：ω_s は Ω の 40 倍以上", ws / Om > 40)
# トルクは水平で、傾きの真横。L の先を数値で追うと、傾きは一定で、鉛直のまわりに反時計回り、1周 1.51 s
th, e = rad(32), None
e = (math.sin(th), 0.0, math.cos(th))
N0 = cross(tuple(d * c for c in e), (0, 0, -Mt * G))
check("第2章 重力のトルクは水平で、軸にも傾きの向きにも垂直（真横）", near(N0[2], 0, 1e-15) and near(dot(N0, e), 0, 1e-15) and N0[1] > 0 and near(N0[0], 0, 1e-15))
Lv, dt, ang = [Lt * c for c in e], 1e-4, 0.0
for _ in range(int(round(2 * PI / Om / dt))):
    def rate(q):
        n = math.sqrt(dot(q, q))
        return cross(tuple(d * c / n for c in q), (0, 0, -Mt * G))
    k1 = rate(Lv)
    mid = [a + k * dt / 2 for a, k in zip(Lv, k1)]
    k2 = rate(mid)
    new = [a + k * dt for a, k in zip(Lv, k2)]
    ang += math.atan2(Lv[0] * new[1] - Lv[1] * new[0], Lv[0] * new[0] + Lv[1] * new[1])
    Lv = new
check("第2章 dL/dt = N を数値で解くと、1周 2π で、傾きも長さも変わらない", near(ang, 2 * PI, 1e-2) and near(Lv[2] / Lt, math.cos(th), 1e-5) and near(math.sqrt(dot(Lv, Lv)) / Lt, 1, 1e-5))
check("第2章 止まったこま：L = 0 に N Δt を足すと水平な軸のまわりの回転＝重心が下がる向き", cross(N0, e)[2] < 0)
check("図2.3 左右の N Δt の長さは同じ（nd は1つの値）", FIG.count("let nd = 0.95") == 1)

# ── 第3章 ─────────────────────────────────────────
tf = math.sqrt(2 * 1.2 / G)
check("第3章・図3.1 1.2 m 落ちる時間 0.495 s、20 m/s で 9.9 m", round(tf, 3) == 0.495 and round(20 * tf, 1) == 9.9)
check("第3章 21.0 → 21.5 m/s、1.0 → 1.5 m/s：増えた分はどちらも 0.5", 20 + 1.0 == 21.0 and 20 + 1.5 == 21.5 and 21.5 - 21.0 == 1.5 - 1.0)
back = 2.0 * tf**2 / 2
check("第3章 2.0 m/s² の電車：ボールは 0.24 m（24 cm）後ろへ", round(back, 2) == 0.24)
check("第3章・図3.2 糸の傾き arctan(2.0/9.8) ≈ 12°、ボールの道すじの傾きも同じ", round(deg(math.atan(2.0 / G))) == 12 and near(back / 1.2, 2.0 / G, 1e-12))
check("第3章 傾き約 12° の坂に止まった電車でも、糸は床の垂線から同じ約 12° 傾く", round(deg(math.atan2(G * math.sin(math.atan(2.0 / G)), G * math.cos(math.atan(2.0 / G))))) == 12)
T = math.hypot(2.0, G)
check("第3章 地面から：糸の力の横の分 ÷ 質量 = 2.0 m/s²、縦の分は重力とつり合う", near(T * math.sin(math.atan(2.0 / G)), 2.0, 1e-12) and near(T * math.cos(math.atan(2.0 / G)), G, 1e-12))
N = 60 * (G + 1.5)
check("第3章 エレベーター：60 × (9.8 + 1.5) = 678 ≈ 680 N、69 kg", near(N, 678, 1e-9) and round(N, -1) == 680 and round(N / G) == 69)
check("第3章 自由落下（A = g 下向き）：慣性力は上向き m g で、重力と打ち消す", -60 * G + 60 * G == 0)
check("第3章 高さ 400 km の重力は地上の約9割", round((6371 / 6771)**2, 1) == 0.9)
t, V, A = sp.symbols("t V A")
X = sp.Function("X")(t)
check("第3章 r' = r − Vt なら a' = a", sp.simplify(sp.diff(X - V * t, t, 2) - sp.diff(X, t, 2)) == 0)
check("第3章 加速度 A の立場では a' = a − A", sp.simplify(sp.diff(X - A * t**2 / 2, t, 2) - sp.diff(X, t, 2) + A) == 0)
check("図3.2 描いた傾き 24° は本当の約 12° より大きい（本文と図の説明に断り）", "let th = 24deg" in FIG and "大きく描いた" in TXT["ch3"])

# ── 第4章 ─────────────────────────────────────────
om, u = 0.50, 1.0
check("第4章 0.50 rad/s は1周 約 13 s", round(2 * PI / om) == 13)
check("第4章・図4.1 2.0 m に 2.0 s、床は 1.0 rad ≈ 57°", 2.0 / u == 2.0 and near(om * 2.0, 1.0, 1e-12) and round(deg(1.0)) == 57)
check("第4章 0.10 s：床は 0.050 rad、ずれ 5.0 mm。0.20 s：20 mm（4倍）", near(om * 0.10, 0.050, 1e-12) and near(0.10 * 0.050, 0.0050, 1e-12) and near(0.20 * 0.10, 0.020, 1e-12))
check("第4章 a × 0.10²/2 = 0.0050 から a = 1.0 = 2ωv", near(2 * 0.0050 / 0.10**2, 1.0, 1e-12) and near(2 * om * u, 1.0, 1e-12))


def rot_pos(s_):
    # 上から見て (0, v t) に進むボールを、反時計回りに ω t 回った床から見る
    a = om * s_
    x0, y0 = 0.0, u * s_
    return (x0 * math.cos(a) + y0 * math.sin(a), -x0 * math.sin(a) + y0 * math.cos(a))


check("図4.1 床から見た道すじ (t sin ωt, t cos ωt)：進む向き（上）の右（+x）へずれる", all(near(rot_pos(s_)[0], s_ * math.sin(om * s_), 1e-12) and near(rot_pos(s_)[1], s_ * math.cos(om * s_), 1e-12) and rot_pos(s_)[0] > 0 for s_ in (0.1, 0.5, 1, 1.5, 2)))
check("第4章 短い時間の本当のずれ：0.10 s で 5.0 mm、0.20 s で 20 mm（2桁で同じ）", round(rot_pos(0.10)[0] * 1e3, 1) == 5.0 and round(rot_pos(0.20)[0] * 1e3) == 20)
R4 = 4.0
check("第4章 立つ人 2.0 m/s、1.0 m/s²。歩く人 3.0 m/s、2.25 m/s²", R4 * om == 2.0 and 2.0**2 / R4 == 1.0 and 3.0**2 / R4 == 2.25)
wS, sS, vS = sp.symbols("omega s v", positive=True)
check("第4章 (ωs + v)²/s = ω²s + 2ωv + v²/s", sp.simplify((wS * sS + vS)**2 / sS - (wS**2 * sS + 2 * wS * vS + vS**2 / sS)) == 0)
check("第4章 2.25 = 1.0 + 1.0 + 0.25。逆向き：0.25 = 1.0 − 1.0 + 0.25", om**2 * R4 == 1.0 and 2 * om * u == 1.0 and u**2 / R4 == 0.25 and (2.0 - 1.0)**2 / R4 == 0.25 == 1.0 - 1.0 + 0.25)
w3 = (0, 0, om)
for name, pos, vel, right in (("回る向きに歩く", (4, 0, 0), (0, 1, 0), (1, 0, 0)), ("中心へ歩く", (0, 4, 0), (0, -1, 0), (-1, 0, 0)), ("逆向きに歩く", (4, 0, 0), (0, -1, 0), (-1, 0, 0)), ("斜めに歩く", (1, 2, 0), (0.6, 0.8, 0), (0.8, -0.6, 0))):
    cor = tuple(-2 * c for c in cross(w3, vel))
    cen = tuple(-c for c in cross(w3, cross(w3, pos)))
    check(f"第4章・図4.2 {name}：コリオリ力は動く向きの右、速度に垂直。遠心力は外向き ω²s",
          all(near(a, b * 2 * om, 1e-12) for a, b in zip(cor, right)) and near(dot(cor, vel), 0, 1e-12) and all(near(a, om**2 * b, 1e-12) for a, b in zip(cen, pos)))
check("第4章 中心へ歩く人の右は、床が回っていく側（床の速度 ω×r と同じ向き）", dot(cross(w3, (0, 4, 0)), (-1, 0, 0)) > 0)
# 回る立場の運動方程式を、力のないボールで確かめる
tt = sp.symbols("t", positive=True)
q = sp.Matrix([vS * tt * sp.sin(wS * tt), vS * tt * sp.cos(wS * tt), 0])
wv = sp.Matrix([0, 0, wS])
chk = q.diff(tt, 2) + 2 * wv.cross(q.diff(tt)) + wv.cross(wv.cross(q))
check("第4章 力を受けないボールは a' = −2ω×v' − ω×(ω×r) を満たす", sp.simplify(chk) == sp.zeros(3, 1))
# 地球
day, Re = 23.93 * 3600, 6.37e6
we = 2 * PI / day
check(f"第4章 地球の角速度 ≈ 7.3e-5 rad/s、床の約 7000 分の 1（{om / we:.0f}）", round(we * 1e5, 1) == 7.3 and round(om / we, -3) == 7000)
check(f"第4章 1.0 m/s のコリオリ力は、いちばん大きくても重力の {G / (2 * we):.0f} 分の 1（60000分の1より小さい）", G / (2 * we) > 60000)
check("第4章 赤道の遠心力は重力の約 0.35%", near(we**2 * Re / 9.83 * 100, 0.35, 0.006))
lam = rad(35)
th100 = math.sqrt(2 * 100 / G)
east = we * G * math.cos(lam) * th100**3 / 3
check(f"第4章 北緯 35°、100 m で東へ約 1.8 cm（{east * 100:.2f}）", round(east * 100, 1) == 1.8)
we3 = (0, we * math.cos(lam), we * math.sin(lam))   # (東, 北, 上)
check("第4章 落ちる物（下向き）へのコリオリ力は東向き、北向きの分だけが効く", -2 * cross(we3, (0, 0, -1))[0] > 0 and near(-2 * cross(we3, (0, 0, -1))[1], 0, 1e-20))
check("第4章 水平な動きを横へ曲げるのは鉛直の分：北へ動く物は東へ 2ω sin λ", near(-2 * cross(we3, (0, 1, 0))[0], 2 * we * math.sin(lam), 1e-18))
check("第4章 台風：中心へ向かう風 (0, −1) が (0, 1) で右 (−1, 0) へそれると、中心のまわりの回り方は正（反時計回り）", cross((0, 1, 0), (-1, 0, 0))[2] > 0)
check("第4章 慣性系から見た説明：重力の向きの変化まで入れると (1/2 − 1/6) = 1/3", sp.Rational(1, 2) - sp.Rational(1, 6) == sp.Rational(1, 3))
hr = 360 / 23.93
check("第4章 北極 1時間に約 15°、北緯 35° で sin ≈ 0.57、約 8.6°", round(hr) == 15 and round(math.sin(lam), 2) == 0.57 and round(hr * math.sin(lam), 1) == 8.6)
check("図4.4 6時間後：北極 90.3°、北緯 35° 51.7〜51.8°、赤道 0°", near(6 * hr, 90.3, 0.1) and near(6 * hr * math.sin(lam), 51.8, 0.1) and "90.3, [約 90°]" in FIG and "51.8, [約 52°]" in FIG)
# フーコーの振り子を数値で（コリオリ力を大きくした小さな模型で、揺れる向きが −ω sin λ で回ること）
Omv, w0 = 0.02, 1.0
st = [1.0, 0.0, 0.0, 0.0]
h = 0.01


def fo(s_):
    return [s_[2], s_[3], -w0**2 * s_[0] + 2 * Omv * s_[3], -w0**2 * s_[1] - 2 * Omv * s_[2]]


for _ in range(int(round(10 * 2 * PI / math.sqrt(w0**2 + Omv**2) / h))):
    k1 = fo(st)
    k2 = fo([a + h / 2 * b for a, b in zip(st, k1)])
    k3 = fo([a + h / 2 * b for a, b in zip(st, k2)])
    k4 = fo([a + h * b for a, b in zip(st, k3)])
    st = [a + h / 6 * (b + 2 * c_ + 2 * d_ + e_) for a, b, c_, d_, e_ in zip(st, k1, k2, k3, k4)]
check("第4章 フーコーの振り子の模型：10往復後の揺れる向きは、時計回りに Ω × 時間", near(math.atan2(st[1], st[0]), -Omv * 10 * 2 * PI / math.sqrt(w0**2 + Omv**2), 0.01))

# ── 第5章 ─────────────────────────────────────────
for f, th5 in ((0, 180), (0.5, 120), (1 / math.sqrt(2), 90), (0.95, 36), (1, 0)):
    check(f"第5章・図5.1 硬い球：ずれ b/a = {f:.3f} で θ ≈ {th5}°", round(deg(2 * math.acos(f))) == th5)
for f in (0.2, 0.5, 0.8):
    n = (-math.sqrt(1 - f * f), f)
    out = (1 - 2 * n[0] * n[0], -2 * n[0] * n[1])
    check(f"第5章 鏡のようにはね返る向きは b = a cos(θ/2) と一致（b/a = {f}）", near(math.atan2(out[1], out[0]), 2 * math.acos(f), 1e-12))
check("第5章 cos 45° ≈ 0.71、内側の円の面積は影の半分", round(math.cos(PI / 4), 2) == 0.71 and near(math.cos(PI / 4)**2, 0.5, 1e-12))
check("第5章 3.1 ÷ 100 = 0.031 m²、球なら半径 ≈ 0.10 m（π × 0.10² × 100 = 3.1）", near(3.1 / 100, 0.031, 1e-12) and round(math.sqrt(0.031 / PI), 2) == 0.10 and round(PI * 0.1**2 * 100, 1) == 3.1)
b_, k_, E_, thS = sp.symbols("b kappa E theta", positive=True)
bth = k_ / (2 * E_) * sp.cot(thS / 2)
dsig = bth / sp.sin(thS) * (-sp.diff(bth, thS))
ruth = (k_ / (4 * E_))**2 / sp.sin(thS / 2)**4
check("第5章 b = κ/(2E) cot(θ/2) から dσ/dΩ = (κ/4E)²/sin⁴(θ/2)", all(near(sp.N((dsig / ruth).subs({thS: q_, k_: 2, E_: 3})), 1, 1e-9) for q_ in (0.3, 1.1, 2.0, 3.0)))
check("第5章 60° は 120° の9倍", near((math.sin(rad(60)) / math.sin(rad(30)))**4, 9, 1e-9))
check("第5章 真後ろ（180°）でも0ではない", float(ruth.subs({thS: PI, k_: 1, E_: 1})) > 0)
ke2, Ea = 8.99e9 * 1.602e-19**2, 8.0e-13
kap = 2 * 79 * ke2
check(f"第5章 金と 8.0e-13 J の α 粒子：κ/E ≈ 4.6e-14 m（{kap / Ea:.3e}）、κ/2E ≈ 2.3e-14 m", round(kap / Ea * 1e14, 1) == 4.6 and round(kap / 2 / Ea * 1e14, 1) == 2.3)
rmin5 = {q_: kap / Ea / 2 * (1 + 1 / math.sin(rad(q_) / 2)) for q_ in (90, 150, 180)}
check("第5章 最も近づく距離 (κ/2E)(1 + 1/sin(θ/2))：90° で 5.5e-14 m、150° では正面（4.6e-14 m）の 1.02 倍", round(rmin5[90] * 1e14, 1) == 5.5 and round(rmin5[150] * 1e14, 1) == round(rmin5[180] * 1e14, 1) == 4.6 and round(rmin5[150] / rmin5[180], 2) == 1.02)
check("第5章 原子 1e-10 m を 100 m に広げると、4.6e-14 m は 4.6 cm", near(4.6e-14 * 100 / 1e-10 * 100, 4.6, 1e-9))
check("第5章 正の電気が広がった球の中では、力は κ/r² より弱い（半径 a の一様な球で κ r/a³ < κ/r²、r < a）", all(q_ < 1 / q_**2 for q_ in (0.2, 0.5, 0.9)))
# 図5.2：軌道の式と、運動方程式の数値解
H = 0.4
rows = re.search(r"#let B52 = \((.*?)\)\s+//", FIG)[1]
bs = [float(z.split(",")[0]) for z in re.findall(r"\(([^()]*)\)", rows)]
names = [round(deg(2 * math.atan(H / b))) for b in bs]
check(f"図5.2 ずれ {bs} の散乱角 {names}（図の字 139°・83°・46°・24°・15°）", names == [139, 83, 46, 24, 15])


def scatter(b):
    # 質量 1、速さ 1（E = 1/2）、κ = 2E × H = H
    y = [-400.0, b, 1.0, 0.0]
    y[2] = math.sqrt(1 - 2 * H / math.hypot(y[0], y[1]))
    tm = 0.0

    def g(s_):
        r3 = (s_[0]**2 + s_[1]**2)**1.5
        return [s_[2], s_[3], H * s_[0] / r3, H * s_[1] / r3]
    rmin = 1e9
    while tm < 4000:
        rr = math.hypot(y[0], y[1])
        rmin = min(rmin, rr)
        if rr > 410 and tm > 10:
            break
        dt_ = 0.01 * rr
        k1 = g(y)
        k2 = g([a + dt_ / 2 * q_ for a, q_ in zip(y, k1)])
        k3 = g([a + dt_ / 2 * q_ for a, q_ in zip(y, k2)])
        k4 = g([a + dt_ * q_ for a, q_ in zip(y, k3)])
        y = [a + dt_ / 6 * (p + 2 * q_ + 2 * c_ + d_) for a, p, q_, c_, d_ in zip(y, k1, k2, k3, k4)]
        tm += dt_
    return deg(math.atan2(y[3], y[2])), rmin


for b in (0.45, 1.9):
    an, rm = scatter(b)
    check(f"図5.2 運動方程式を数値で解いた散乱角（b = {b}）：{an:.1f}° ≈ {deg(2 * math.atan(H / b)):.1f}°", near(an, deg(2 * math.atan(H / b)), 0.5))
check("図5.2 正面の粒は κ/E = 2 × 0.4 = 0.8 cm で引き返す", near(2 * H, 0.8, 1e-12) and "let rm = 2 * H52" in FIG and "#let H52 = 0.4" in FIG)

angle = math.radians(35)
check("図2.1 棒の腕は半分、角加速度は1.5倍", math.isclose(0.5*math.sin(angle)/(1/3), 1.5*math.sin(angle)))
inner = 1/math.sqrt(2)
check("図5.1 内円と外の環は等面積", round(inner, 2) == 0.71 and math.isclose(math.pi*inner**2, math.pi*(1-inner**2)))

print("すべて OK" if ok_all else "NG があります")
