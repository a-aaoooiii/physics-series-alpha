#!/usr/bin/env python3
"""読み物第24巻「電磁波Ⅱ」の検算。本文と図に出した数と式を、本文とは別に計算し直す。
図の式は readers/r24/figs.typ と同じものをここに書き写している（図を直したら、ここも直す）。
使い方: python3 -B ja/readers/r24/checks/check_r24.py   （各行が OK なら合格）"""
import cmath
import math
import pathlib
import re

ok_all = True
HERE = pathlib.Path(__file__).resolve().parent.parent
FIGS = (HERE / "figs.typ").read_text()
DEG = 180 / math.pi
C = 2.998e8
MU0 = 4e-7 * math.pi
Z0 = 377.0


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def near(a, b, rel=1e-9):
    return abs(a - b) <= rel * max(abs(a), abs(b), 1e-300)


def rs(n1, n2, t):
    """s 偏光の電場の反射の比（全反射でも複素数のまま使える）"""
    a, b = n1 * math.cos(t), cmath.sqrt(n2**2 - (n1 * math.sin(t)) ** 2)
    return (a - b) / (a + b)


def rp(n1, n2, t):
    c2 = cmath.sqrt(1 - (n1 / n2 * math.sin(t)) ** 2)
    return (n2 * math.cos(t) - n1 * c2) / (n2 * math.cos(t) + n1 * c2)


nw = 4 / 3
t53, t37 = math.asin(0.8), math.asin(0.6)

# ── 見取り図 ─────────────────────────────────────────
seg = FIGS[FIGS.index("let tag(p, n)"):FIGS.index("#let figmap =")]
tags = sorted({int(n) for n in re.findall(r"tag\(\([^)]*\),\s*(\d)\)", seg)})
chs = sorted(int(f.stem[2:]) for f in HERE.glob("ch[0-9].typ"))
check(f"見取り図：章の番号の丸 {tags} が章のファイル {chs} と同じ", tags == chs == [1, 2, 3, 4, 5])
check("図の数：本文の図は 17", len(set(re.findall(r"#let (fig\d\d) =", FIGS))) == 17)
for f in sorted(HERE.glob("ch[0-9].typ")):
    t = f.read_text()
    nos = re.findall(r"#zu\(\[(\d\.\d)\], (fig\d\d)", t)
    check(f"{f.name}：図の番号と中身の名前が合い、本文で触れている", all(a.replace(".", "") == b[3:] for a, b in nos) and all(("図" + a) in t for a, _ in nos))

# ── 第1章 ─────────────────────────────────────────
check("第1章 600 ÷ (4/3) = 450 nm", near(600 / nw, 450))
check("第1章 sinθ1 = 600/750 = 0.8、sinθ2 = 450/750 = 0.6", near(600 / 750, 0.8) and near(450 / 750, 0.6))
check("第1章角は 53° と 37°", round(t53 * DEG) == 53 and round(t37 * DEG) == 37)
check("第1章スネルの法則：1 × 0.8 = (4/3) × 0.6 = 0.8", near(nw * 0.6, 0.8))
check("第1章境目の上の間隔 λ/sinθ が両側で同じ（750 nm）", near(600 / 0.8, 450 / 0.6) and near(600 / 0.8, 750))
check("第1章垂直に当たる光（0°）は曲がらない", math.asin(math.sin(0.0) / nw) == 0)
t60 = math.asin(math.sin(60 / DEG) / nw) * DEG
check("第1章・図1.3 60° → 40.5°、比例なら 45°", round(t60, 1) == 40.5 and near(60 / nw, 45))
check("第1章・図1.3 90° → 48.6°（行き止まり）", round(math.asin(1 / nw) * DEG, 1) == 48.6)
check("第1章見かけの深さ：真上近くで 40 cm → 30 cm", near(40 * math.tan(math.asin(math.sin(1e-4) / nw)) / math.tan(1e-4), 30, 1e-6))
check("図1.3 小さい角ではほぼ重なる（20° で差 0.3° 以下）、大きい角では離れる（80° で 12° 以上）",
      abs(math.asin(math.sin(20 / DEG) / nw) * DEG - 15) < 0.3 and 60 - math.asin(math.sin(80 / DEG) / nw) * DEG > 12)
# 図1.1
a1, a2, h = 22 / DEG, 28 / DEG, 2.0
b1, b2 = math.asin(nw * math.sin(a1)), math.asin(nw * math.sin(a2))
x1, x2 = h * math.tan(a1), h * math.tan(a2)
ya = (x1 - x2) / (math.tan(b2) - math.tan(b1))
xa = x1 + ya * math.tan(b1)
check(f"図1.1 さかのぼった2本は ({xa:.2f}, {ya:.2f}) で交わり、本当の先（深さ 2）より浅い", near(xa, x2 + ya * math.tan(b2), 1e-9) and -h < ya < 0)
# 図1.2(b)：直角三角形の頂点
k = 2.4 / 0.75
F1 = (-0.6 * k * 0.6, 2.4 - 0.6 * k * 0.8)
F2 = (0.45 * k * 0.8, 0.45 * k * 0.6)
check("図1.2(b) 直角の頂点は、P・Q を通る山の面の上（左は P、右は Q の山）",
      near(F1[0] * 0.6 + F1[1] * 0.8, 0, 1) and abs(F1[0] * 0.6 + F1[1] * 0.8) < 1e-9 and abs(F2[0] * 0.8 + (F2[1] - 2.4) * 0.6) < 1e-9)
check("図1.2(b) 600 nm・450 nm の矢印の長さの比は、750 nm = 2.4 cm と同じ縮尺",
      near(math.hypot(F1[0], F1[1] - 2.4) / 2.4, 600 / 750) and near(math.hypot(*F2) / 2.4, 450 / 750))

# ── 第2章 ─────────────────────────────────────────
r, t = -0.2, 0.8
check("第2章 E = vB で、速さが 1.5 分の1なら、電場1あたりの磁場は 1.5 倍", near((1 / (C / 1.5)) / (1 / C), 1.5))
check("第2章つながりの式 1 + r = t、1 − r = 1.5 t の答えは t = 0.8、r = −0.2", near(1 + r, t) and near(1 - r, 1.5 * t) and near(2 / 2.5, t))
check("図2.1 高さ：電場 1 − 0.2 = 0.8、磁場 1 + 0.2 = 1.2（ガラスの側の 1.5 × 0.8 と同じ）", near(1 + r, 0.8) and near(1 - r, 1.2) and near(1.5 * 0.8, 1.2))
check("第2章エネルギー：0.2 × 0.2 = 0.04、0.8 × 1.2 = 0.96、和は 1", near(0.04 + 0.8 * 1.2, 1) and near(1.5 * t, 1.2) and near(0.8**2, 0.64))
check("第2章 (Z2 − Z1)/(Z1 + Z2)（Z = Z0/n）は、空気 → ガラスで −0.2", near((1 / 1.5 - 1) / (1 / 1.5 + 1), -0.2))
check("第2章窓は2面で約 8%（くり返しの反射も入れて 7.7%）", abs(2 * 0.04 / 1.04 - 0.08) < 0.004)
check("第2章外が 100 倍明るい昼：100 × 0.92 = 92、映るのは 1 × 0.08 = 0.08", near(100 * 0.92, 92))
check("第2章・図2.2 水面に垂直なら 2%", abs(abs(rs(1, nw, 0)) ** 2 - 0.0204) < 1e-4)
R85 = (abs(rs(1, nw, 85 / DEG)) ** 2 + abs(rp(1, nw, 85 / DEG)) ** 2) / 2
check(f"第2章水面と 5° の角で、ならして約60%（{R85:.2f}）", 0.55 < R85 < 0.62)
check("第2章すれすれ（89.9°）では、どちらの偏光も 95% 以上", abs(rs(1, nw, 89.9 / DEG)) ** 2 > 0.95 and abs(rp(1, nw, 89.9 / DEG)) ** 2 > 0.95)
check("第2章すれすれの波では、境目にそった磁場（s）も電場（p）も cosθ1 倍で 0 に近づく", math.cos(89 / DEG) < 0.02)
check("第2章ブルースター角 tanθB = 4/3 は 53.1°（sin = 0.8、cos = 0.6）", near(math.tan(t53), nw) and near(math.cos(t53), 0.6) and near(math.cos(t37), 0.8))
check("第2章その角で p の反射は 0、はね返る光と進む光は直角（53.1° + 36.9° = 90°）", abs(rp(1, nw, t53)) < 1e-12 and near(t53 + t37, math.pi / 2))
check("第2章 p のつながり：電場 1 × 0.6 = 0.75 × 0.8、磁場 1 = 0.75 × 4/3", near(0.75 * 0.8, 0.6) and near(0.75 * nw, 1))
check("第2章 s は約 8% 反射（電場をそろえると、磁場は 0.6 と 1.07 でそろわない）", round(abs(rs(1, nw, t53)) ** 2 * 100) == 8 and abs(nw * 0.8 - 0.6) > 0.4)
check("第2章臨界角 sinθc = 3/4 → 約 49°", round(math.asin(0.75) * DEG) == 49)
check("第2章深さ 2 m の底から、半径 2.3 m の丸", round(2 * math.tan(math.asin(0.75)), 1) == 2.3)
sp = 450 / 0.8
check("第2章境目の上の間隔 450 ÷ 0.8 = 562.5 nm（約 560 nm）は、空気の 600 nm より短い", near(sp, 562.5) and sp < 600)
check("第2章水の中 53° の反射率は 1（s も p も）", near(abs(rs(nw, 1, t53)), 1, 1e-12) and near(abs(rp(nw, 1, t53)), 1, 1e-12))
check("第2章 9 μm に、空気 15 個、境目にそって 16 個。15² − 16² = −31", near(9000 / 600, 15) and near(9000 / 562.5, 16) and 15**2 - 16**2 == -31)
check("第2章 e^{ikz} に k = iκ を入れると e^{−κz}", abs(cmath.exp(1j * (1j * 0.7) * 1.3) - math.exp(-0.7 * 1.3)) < 1e-12)
kap = 2 * math.pi * math.sqrt(31) / 9000   # 1/nm
kap2 = 2 * math.pi / 600 * math.sqrt((nw * 0.8) ** 2 - 1)
check(f"第2章・図2.4 1/κ = {1 / kap:.0f} nm（約 260 nm。本編の式 κ = k0 √(n1² sin²θ1 − n2²) とも同じ）", near(kap, kap2, 1e-12) and abs(1 / kap - 260) < 5)
check("第2章 1 μm 離れると約 2%", abs(math.exp(-1000 * kap) - 0.02) < 0.002)
ks = float(re.search(r"#let ks = ([\d.]+)", FIGS)[1])
check("図2.4 ks = (1/κ) ÷ 562.5 nm", near(ks, 1 / kap / 562.5, 1e-4))
check("第2章 1/e ≈ 0.37", round(1 / math.e, 2) == 0.37)

# ── 第3章 ─────────────────────────────────────────
check("第3章・図3.1 明るさ：ずれ 0 → 4、4分の1波長 → 2、半波長 → 0", all(abs(abs(1 + cmath.exp(1j * p)) ** 2 - v) < 1e-12 for p, v in ((0, 4), (math.pi / 2, 2), (math.pi, 0))))
check("第3章 |a + a e^{iφ}|² = 2a²(1 + cosφ) = 4a² cos²(φ/2)", all(near(abs(1.7 + 1.7 * cmath.exp(1j * p)) ** 2, 2 * 1.7**2 * (1 + math.cos(p)), 1e-9) and near(2 * (1 + math.cos(p)), 4 * math.cos(p / 2) ** 2, 1e-9) for p in (0.3, 1.1, 2.4, 4.0)))
check("第3章明るさの違う2つの光でも、重ねた明るさは I1 + I2 から 2√(I1 I2) cosφ だけずれる", all(near(abs(1.3 + 0.7 * cmath.exp(1j * p)) ** 2, 1.69 + 0.49 + 2 * math.sqrt(1.69 * 0.49) * math.cos(p), 1e-9) for p in (0.3, 1.1, 2.4)))
check("第3章ならすと 2（1つ分の2倍）", abs(sum(2 * (1 + math.cos(2 * math.pi * i / 360)) for i in range(360)) / 360 - 2) < 1e-9)
check("第3章 2本のすき間：4 mm ÷ 2 m = 0.002、0.3 mm × 0.002 = 600 nm", near(4e-3 / 2, 0.002) and near(0.3e-3 * 0.002, 600e-9))
df = C / 400e-9 - C / 700e-9
check(f"第3章白い光（400〜700 nm）の振動数の幅 {df:.2e} Hz（約 3×10^14）、波の列約 1 μm", abs(df / 3e14 - 1) < 0.1 and abs(C / df - 1e-6) < 0.1e-6)
check("第3章 1 MHz のレーザーで約 300 m", abs(C / 1e6 - 300) < 1)
check("第3章 1 μm が通りすぎる時間は約 3×10^(−15) 秒", abs(1e-6 / C / 3e-15 - 1) < 0.12)
check("第3章膜 225 nm：600 nm の光は膜の中で 450 nm、往復 450 nm でちょうど1波長", near(2 * 225, 600 / nw))
check("第3章 400 nm の光は膜の中で 300 nm、往復は 1.5 波長", near(400 / nw, 300) and near(450 / 300, 1.5))


def film_R(n0, n, ns, d, lam):
    """薄い膜の反射率（垂直、くり返しの反射も全部足したもの）"""
    a, b = (n0 - n) / (n0 + n), (n - ns) / (n + ns)
    p = cmath.exp(2j * 2 * math.pi * n * d / lam)
    return abs((a + b * p) / (1 + a * b * p)) ** 2


R = {w: film_R(1, nw, 1, 225, w) for w in (400, 450, 500, 550, 600, 650, 700)}
check("第3章この膜は 600 nm を反射せず、400 nm をいちばんよく反射する（約 7.8%）", R[600] < 1e-9 and max(R, key=R.get) == 400 and 0.07 < R[400] < 0.08)
check("第3章青紫に見える：400・450 nm の反射が、550〜700 nm のどれよりも大きい", min(R[400], R[450]) > 2 * max(R[550], R[600], R[650], R[700]))
check("第3章とても薄い膜（5 nm）は、どの色もほとんど反射しない（黒い膜）", all(film_R(1, nw, 1, 5, w) < 0.003 for w in R))
check("第3章反射防止膜：550/1.38 ≈ 400 nm、その4分の1は約 100 nm", abs(550 / 1.38 - 400) < 2 and abs(550 / 1.38 / 4 - 100) < 1)
check("第3章反射は約 4% から約 1.4% に減る", near(((1 - 1.5) / 2.5) ** 2, 0.04) and round(film_R(1, 1.38, 1.5, 550 / 1.38 / 4, 550) * 100, 1) == 1.4)

# ── 第4章 ─────────────────────────────────────────
lam, a = 600e-9, 0.10e-3
check("第4章・図4.1 0.10 mm → 2 m 先の中心から 12 mm、帯は 24 mm", near(lam / a * 2, 12e-3) and near(2 * lam / a * 2, 24e-3))
check("第4章・図4.1 0.05 mm → 中心から 24 mm、帯は 48 mm", near(lam / (a / 2) * 2, 24e-3))
check("第4章 12 mm ÷ 2 m = 0.006、0.10 mm × 0.006 = 600 nm", near(12e-3 / 2, 0.006) and near(0.10e-3 * 0.006, 600e-9))
N = 12


def chain(P):
    return abs(sum(cmath.exp(-1j * P * (j + 0.5) / N) for j in range(N))) / N


check(f"図4.2 12本の矢印の和：正面 1、半波長で {chain(math.pi):.2f}（明るさ {chain(math.pi) ** 2:.2f}）、1波長で 0", near(chain(0), 1) and round(chain(math.pi), 2) == 0.64 and round(chain(math.pi) ** 2, 2) == 0.41 and chain(2 * math.pi) < 1e-12)
check("図4.2 続いた矢印（積分）でも 2/π = 0.64、明るさ 0.41", round(2 / math.pi, 2) == 0.64 and round(4 / math.pi**2, 2) == 0.41)
check("第4章幅 1 mm の光は、1 km 先で中心から 0.6 m", near(lam / 1e-3 * 1000, 0.6))
check("第4章 a²/λ は約 1.7 cm で、2 m よりずっと短い", round(a * a / lam * 100, 1) == 1.7)
W8 = 7 * 3 * a + a
check("第4章幅 0.10 mm を 0.30 mm おきに8つ：全体 2.2 mm、W²/λ は約 8 m で、2 m より長い", near(W8, 2.2e-3) and round(W8 * W8 / lam) == 8)
M = 4000
FT = abs(sum(cmath.exp(-1j * 2 * math.pi * 0.7 * ((i + 0.5) / M - 0.5)) for i in range(M)) / M)
check("第4章すき間の形のフーリエ変換は sin(πu)/(πu)（u = a sinθ/λ）", near(FT, math.sin(0.7 * math.pi) / (0.7 * math.pi), 1e-5))


def gN(u, n):
    s = math.sin(math.pi * u)
    return 1.0 if abs(s) < 1e-9 else (math.sin(n * math.pi * u) / (n * s)) ** 2


def sinc2(u):
    return 1.0 if abs(u) < 1e-9 else (math.sin(math.pi * u) / (math.pi * u)) ** 2


def slits(u, n):
    s = sum(cmath.exp(-2j * math.pi * u * 3 * j) for j in range(n)) / n
    return abs(s) ** 2 * sinc2(u)


check("第4章・図4.1 帯の外のいちばん明るい山は、正面の 5% ほど（4.7%）", abs(max(sinc2(1 + i / 1000) for i in range(1, 3000)) - 0.047) < 0.001)
check("図4.3 2つ・8つ（間隔 3a）の曲線は、各すき間の波を足したものと同じ", all(near(slits(u, n), sinc2(u) * gN(3 * u, n), 1e-6) for u in (0.1, 0.27, 0.52, 1.2) for n in (2, 8)))
check("図4.3 3番目の線（u = ±1）は、1つのすき間の明るさが 0 なので欠ける", sinc2(1) < 1e-12 and near(gN(3, 8), 1))
# 図4.3下段：溝の間隔を光線上に射影した長さが1波長になる。
grooves = FIGS.split("// 下段は垂直入射")[1].split("})")[0]
pitch = float(re.search(r"let d = ([\d.]+)", grooves)[1])
nm_pitch = float(re.search(r"\[([\d.]+) μm\]", grooves)[1]) * 1000
check("図4.3 溝の間隔 1.6 μm は 1600 nm", nm_pitch == 1600 and "calc.asin(nm / 1600)" in grooves)
for nm, deg in ((450, 16), (650, 24)):
    theta = math.asin(nm / nm_pitch)
    ux, uy = math.cos(theta), math.sin(theta)
    length = pitch * uy
    check(f"図4.3 {nm} nm の1次の角度は約 {deg} 度。青い線の長さは1波長",
          round(theta * DEG) == deg and near(length / pitch * nm_pitch, nm)
          and f", {nm}," in grooves and "let extra = d * calc.sin(a)" in grooves)
    check(f"図4.3 {nm} nm の破線と光線は垂直",
          abs(length * ux**2 + (length * uy - pitch) * uy) < 1e-12
          and "line(top, point(extra, 0)" in grooves)
check("第4章ナトリウムの2本の線に必要な分解能は約980", round(589.3 / 0.6, -1) == 980)

check("第4章 CD（1.6 μm）：450 nm は約 16°、650 nm は約 24°", round(math.asin(0.45 / 1.6) * DEG) == 16 and round(math.asin(0.65 / 1.6) * DEG) == 24)
check("第4章 1000 本で、となりとの差が 1/1000 波長ずれると和は 0。2本ならほぼ変わらない", gN(1 + 1 / 1000, 1000) < 1e-12 and gN(1 + 1 / 1000, 2) > 0.9999)
check("第4章波長が 1/(mN) 違う光は、相手の線の最初の 0 に来る（m = 1、2）", all(gN(m * (1 + 1 / (m * 1000)), 1000) < 1e-12 for m in (1, 2)))
check("第4章ナトリウム：0.6/589 は約 1000 分の1。1 mm に 500 本 × 2 mm = 1000 本で足りる", 950 < 589.3 / 0.6 < 1000 and 500 * 2 == 1000)
check("第4章 mN は、格子の幅 ÷ 波長をこえない（m ≤ d/λ）", all(math.floor(d / 600) * (2e6 / d) <= 2e6 / 600 + 1e-9 for d in (700, 1000, 1600, 2500, 5000)))


def J1(x, n=2000):
    return sum(math.cos((i + 0.5) * math.pi / n - x * math.sin((i + 0.5) * math.pi / n)) for i in range(n)) / n


check("第4章 1.22 は、円い穴の最初の 0（3.8317/π）", abs(J1(3.8317)) < 1e-4 and round(3.8317 / math.pi, 2) == 1.22)
ang = 1.22 * 550e-9 / 3e-3
check("第4章目（3 mm、550 nm）：2.2×10^(−4) ラジアン、10 m 先で 2.2 mm", round(ang * 1e4, 1) == 2.2 and round(ang * 10 * 1000, 1) == 2.2)
check("第4章口 10 cm の望遠鏡は 30 倍以上細かい", 100 / 3 > 30)


def airy(u):
    x = 3.8317 * abs(u)
    return 1.0 if x < 1e-6 else (2 * J1(x, 400) / x) ** 2


mid, pk = 2 * airy(0.5), airy(0) + airy(1)
check(f"図4.4 ぎりぎりのとき、まん中は山の {mid / pk:.2f} 倍にへこむ", 0.70 < mid / pk < 0.77)
check("図4.4 角の差が半分だと、まん中がいちばん明るい（1つに見える）", all(2 * airy(0.25) >= airy(u - 0.25) + airy(u + 0.25) - 1e-9 for u in (0.05, 0.1, 0.2, 0.3)))

# ── 第5章 ─────────────────────────────────────────


def skin(f, s=6.0e7):
    return math.sqrt(2 / (MU0 * s * 2 * math.pi * f))


check("第5章銅の δ：50 Hz で 9.2 mm、1 MHz で 65 μm、1 GHz で 2.1 μm", round(skin(50) * 1e3, 1) == 9.2 and round(skin(1e6) * 1e6) == 65 and round(skin(1e9) * 1e6, 1) == 2.1)
check("第5章振動数が 100 倍で、深さは 10 分の1", near(skin(1e8) * 10, skin(1e6)))
kk = cmath.sqrt(1j * MU0 * 6e7 * 2 * math.pi * 1e9)
check("第5章金属の中の波数は (1 + i)/δ", abs(kk - (1 + 1j) / skin(1e9)) < 1e-6 * abs(kk))
check("第5章・図5.1 1波長（2πδ）で約 500 分の1", abs(math.exp(2 * math.pi) - 500) < 40)
Zm = (1 - 1j) * MU0 * 2 * math.pi * 1e9 * skin(1e9) / 2
check(f"第5章銅の 1 GHz のインピーダンスの大きさ {abs(Zm):.4f} Ω（約 0.011）、空気のおよそ3万分の1", round(abs(Zm), 3) == 0.011 and 3.0e4 < Z0 / abs(Zm) < 3.5e4)
dl = skin(1e9)
Kc = sum(6.0e7 * cmath.exp(1j * kk * (i + 0.5) * dl / 500) * dl / 500 for i in range(10000))
check("第5章電場1あたり、銅の皮を流れる電流の合計（表面の磁場の強さと同じ）は 1/|Z| で、空気の波の磁場の強さの約3万倍", abs(abs(Kc) * abs(Zm) - 1) < 1e-3 and 3.0e4 < abs(Kc) * Z0 < 3.5e4)
tt = 2 / 30001
check("第5章 t = 2/30001 ≈ 0.00007、r はほとんど −1", round(tt, 5) == 0.00007 and abs(tt - 1 + 1) < 1e-4)
rr = (Zm - Z0) / (Zm + Z0)
check(f"第5章はね返る割合 {abs(rr) ** 2 * 100:.3f}%（約 99.99%）", round(abs(rr) ** 2 * 100, 2) == 99.99)
check("第5章磁場は電場より 45°（8分の1周期）遅れる", near(-cmath.phase(Zm) * DEG, 45))
c3 = 3.0e8
check("第5章幅 1.5 cm の遮断振動数は 10 GHz。横向きの波長 3.0 cm、12 cm に4個", near(c3 / (2 * 0.015), 10e9) and near(12 / 3.0, 4))
check("第5章 12.5 GHz：波長 2.4 cm、12 cm に5個。5² − 4² = 3²、管の中では 4.0 cm おき", near(c3 / 12.5e9, 0.024) and near(12 / 2.4, 5) and 25 - 16 == 9 and near(12 / 3, 4))
check("第5章 10 GHz は4個で残り 0、7.5 GHz は波長 4.0 cm で3個、3² − 4² = −7", near(c3 / 10e9, 0.03) and near(c3 / 7.5e9, 0.04) and 9 - 16 == -7)
kz2 = (2 * math.pi * 12.5e9 / c3) ** 2 - (math.pi / 0.015) ** 2
check("第5章 k_z² = ω²/c² − (π/a)² から、管の中の波長 4.0 cm", near(2 * math.pi / math.sqrt(kz2), 0.04, 1e-9))
for q, ang_, vg in ((2, 30, 0.87), (1.25, 53, 0.60), (1.02, 79, 0.20)):
    th = math.asin(1 / q)
    check(f"図5.2 遮断の {q} 倍（{10 * q:g} GHz）：角 {ang_}°、進む速さは光の {vg:.2f} 倍", round(th * DEG) == ang_ and round(math.cos(th), 2) == vg)
f0, dfq = 12.5e9, 1e4


def kz(f):
    return math.sqrt((2 * math.pi * f / c3) ** 2 - (math.pi / 0.015) ** 2)


vgn = 2 * math.pi * 2 * dfq / (kz(f0 + dfq) - kz(f0 - dfq))
check("第5章 12.5 GHz：エネルギーの速さ（群速度）0.6 c、山の速さ 1.7 倍", near(vgn / c3, 0.6, 1e-5) and round(2 * math.pi * f0 / kz(f0) / c3, 1) == 1.7)
check("図5.2 断面の電場は sin(πx/a)：壁で 0、まん中で最大", abs(math.sin(math.pi)) < 1e-12 and near(math.sin(math.pi / 2), 1))
check("図5.3(a) 水の中で 37°：縦 12、全体 15、前へ 9。53°：縦 16 は 15 より長い", near(9000 / (450 / 0.6), 12) and 12**2 + 9**2 == 15**2 and near(9000 / (450 / 0.8), 16))
check("第5章電子レンジの網：幅 2 mm の遮断振動数 75 GHz、2.45 GHz はその約 30 分の1", near(c3 / 0.004, 75e9) and abs(75 / 2.45 - 30) < 1)
check("第5章 2.45 GHz の波長は約 12 cm、穴 2 mm はその約 60 分の1", abs(c3 / 2.45e9 / 2e-3 - 60) < 2)
check("第5章見える光の振動数は約 5×10^14 Hz", 4e14 < c3 / 600e-9 <= 5.01e14)

raise SystemExit(0 if ok_all else 1)
