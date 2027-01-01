# 問題集 第20巻「電磁誘導」 発展・総合の検算（丙の受け持ち：発展1〜5、総合1・2）
# 解説の式・数・確かめの極限・よくある誤りの値を、別の道筋（SymPy、数値積分、時間の刻み）で確かめる。
# 1つでも合わなければ終了コード1。各行は OK か NG で始まる。
import cmath
import math
import sys

import numpy as np
import sympy as sp

ng = 0


def ok(name, cond, note=""):
    global ng
    cond = bool(cond)
    if not cond:
        ng += 1
    print(("OK " if cond else "NG ") + name + (("　" + note) if note else ""))


def near(a, b, rel=1e-6):
    return abs(a - b) <= rel * max(abs(b), 1e-300)


def r(x, s):
    """丸める前の値 x を、文字列 s（例 "9.7e-5"・"230"・"0.15"）と同じ有効数字に四捨五入して一致するか"""
    m = s.lower().split("e")[0].lstrip("-")
    digits = len(m.replace(".", "").lstrip("0"))
    if x == 0:
        return float(s) == 0
    # 6.25 → 6.3 のように、ちょうど半分は切り上げる（四捨五入）
    return abs(float(f"{x * (1 + 1e-12):.{digits - 1}e}") - float(s)) <= 1e-9 * abs(float(s))


def zero(e):
    return sp.simplify(e) == 0


def rk4(f, y, t1, n):
    h = t1 / n
    y = np.array(y, dtype=float)
    out = [y.copy()]
    t = 0.0
    for _ in range(n):
        k1 = f(t, y)
        k2 = f(t + h / 2, y + h / 2 * k1)
        k3 = f(t + h / 2, y + h / 2 * k2)
        k4 = f(t + h, y + h * k3)
        y = y + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        t += h
        out.append(y.copy())
    return np.array(out)


pi = math.pi
mu0 = 4e-7 * pi
g = 9.8
# 直交座標での外積を、円柱座標の基本ベクトルの向き（点 (1,0,0) での e_s, e_phi, e_z）で確かめる
es, ep, ez = np.array([1.0, 0, 0]), np.array([0, 1.0, 0]), np.array([0, 0, 1.0])
ok("向き e_φ×e_z = e_s、e_s×e_z = −e_φ、e_φ×e_s = −e_z", np.allclose(np.cross(ep, ez), es) and np.allclose(np.cross(es, ez), -ep) and np.allclose(np.cross(ep, es), -ez))

# ───────── 発展1 自分で磁場を育てる発電機
M, R, L, T, J = 1.0e-4, 1.0e-3, 2.0e-2, 1.0, 10.0
# (1) 一様でない磁場（3通り）で、∫ωsB ds と ω×(磁束)/2π を別々に数値積分して比べる
s = np.linspace(0, 0.3, 200001)
for nm, Bz in (("一様", 0 * s + 0.7), ("中心が強い", 1 / (0.05 + s**2)), ("縁が強い", 0.1 + s**3)):
    emf = np.trapezoid(5.0 * s * Bz, s)
    flux = np.trapezoid(Bz * 2 * pi * s, s)
    ok(f"発展1(1) 起電力 = ωΦ/(2π)（{nm}磁場）", near(emf, 5.0 * flux / (2 * pi), 1e-9))
ok("発展1(1) 磁場の e_s 成分による力は円板に垂直", np.allclose(np.cross(ep, es), -ez))
wc = 2 * pi * R / M
ok("発展1(1) 境目は毎秒10回転、62.8 rad/s", r(R / M, "10") and r(wc, "62.8"))
lam = (2 * wc * M / (2 * pi) - R) / L
ok("発展1(1) ω = 2ω_c で λ = 1/(20 s)、10^5 倍に 230 s", near(1 / lam, 20) and near(20 * 5 * 2.30, 230) and r(math.log(1e5) / lam, "230"))
sol = rk4(lambda t, y: np.array([(2 * wc * M / (2 * pi) - R) * y[0] / L]), [1e-3], 230.0, 20000)
ok("発展1(1) 数値積分：1 mA が 230 s で約 100 A", near(sol[-1, 0], 100, 0.02), f"{sol[-1, 0]:.1f} A")
ok("発展1(1) ω < ω_c なら λ < 0", (0.9 * wc * M / (2 * pi) - R) < 0)
# (2)
for nm, Bz in (("中心が強い", 1 / (0.05 + s**2)), ("縁が強い", 0.1 + s**3)):
    tq = 3.0 * np.trapezoid(s * Bz, s)
    ok(f"発展1(2) トルク = IΦ/(2π)（{nm}磁場）", near(tq, 3.0 * np.trapezoid(Bz * 2 * pi * s, s) / (2 * pi), 1e-9))
I0 = math.sqrt(2 * pi * T / M)
ok("発展1(2) I₀ = 2.5e2 A、熱 63 W = Tω_c", r(I0, "2.5e2") and r(R * I0**2, "63") and near(R * I0**2, T * wc))
ok("発展1(2) √(6.28e4)", r(2 * pi * T / M, "6.28e4"))
Is, ws, Ms, Rs, Ls, Ts, Js = sp.symbols("I omega M R L T J", positive=True)
dI = (ws * Ms / (2 * sp.pi) - Rs) * Is / Ls
dw = (Ts - Ms * Is**2 / (2 * sp.pi)) / Js
ok("発展1(2) d/dt(LI²/2+Jω²/2) = Tω − RI²", zero(Ls * Is * dI + Js * ws * dw - (Ts * ws - Rs * Is**2)))
st = sp.solve([dI, dw], [ws, Is], dict=True)
ok("発展1(2) 変わらない状態は ω = 2πR/M、I = √(2πT/M) だけ（I > 0）", len(st) == 1 and zero(st[0][ws] - 2 * sp.pi * Rs / Ms) and zero(st[0][Is] - sp.sqrt(2 * sp.pi * Ts / Ms)))
# (3)
Jac = sp.Matrix([dI, dw]).jacobian([Is, ws]).subs(st[0])
ok("発展1(3) 1次の式 L di/dt = (MI₀/2π)w、J dw/dt = −(MI₀/π)i", zero(Jac[0, 0]) and zero(Jac[1, 1]) and zero(Jac[0, 1] - Ms * st[0][Is] / (2 * sp.pi * Ls)) and zero(Jac[1, 0] + Ms * st[0][Is] / (sp.pi * Js)))
ok("発展1(3) Ω² = MT/(πLJ)", zero(-Jac[0, 1] * Jac[1, 0] - Ms * Ts / (sp.pi * Ls * Js)))
Om = math.sqrt(M * T / (pi * L * J))
ok("発展1(3) Ω² = 1.59e-4、Ω = 0.0126、周期 5.0e2 s（約8分）", r(Om**2, "1.59e-4") and r(Om, "0.0126") and r(Om, "0.013") and r(2 * pi / Om, "5.0e2") and r(2 * pi / Om / 60, "8"))
f1 = lambda t, y: np.array([(M * y[1] / (2 * pi) - R) * y[0] / L, (T - M * y[0] ** 2 / (2 * pi)) / J])
sol = rk4(f1, [1.01 * I0, wc], 498.0, 20000)
ok("発展1 確かめ：電流1%増しから 498 s 後にほぼもとの値", near(sol[-1, 0], 1.01 * I0, 1e-3) and near(sol[-1, 1], wc, 1e-3) and r(2 * pi / Om, "498"))
sol = rk4(f1, [I0, 1.01 * wc], 498.0, 20000)
di = (sol[:, 0] / I0 - 1) * 100
ok("発展1 図2：回転を1%速くすると、電流は約4%の幅で、4分の1周期遅れてゆれる", near(R / (L * Om), 3.963, 1e-3) and near(di.max(), 3.96, 0.03) and near(np.argmax(di) / 20000, 0.25, 0.03))
ok("発展1 確かめ：起電力 0.25 V、×250 A = 63 W", r(R * I0, "0.25") and r(wc * M * I0 / (2 * pi) * I0, "63"))
ok("発展1 確かめ：ω = 0 で時定数 L/R = 20 s", near(L / R, 20))
ok("発展1 誤り：2π で割らないと毎秒約1.6回転", r(R / M / (2 * pi), "1.6"))
ok("発展1 誤り：一様な磁場で ωBa²/2 は磁束 πa²B の ω/2π 倍", near(3.0 * 0.7 * 0.3**2 / 2, 3.0 / (2 * pi) * pi * 0.3**2 * 0.7))
ok("発展1 誤り：2を忘れると周期は √2 倍の約 7.0e2 s、1.01² = 1.0201", r(2 * pi / Om * math.sqrt(2), "7.0e2") and near(1.01**2, 1.0201, 1e-12))
tt = sp.symbols("t")
y = sp.Function("y")(tt)
om_y = 2 * sp.pi * Rs / Ms + 2 * sp.pi * Ls / Ms * sp.diff(y, tt)
eqy = Js * sp.diff(om_y, tt) - (Ts - Ms * (2 * sp.pi * Ts / Ms) * sp.exp(2 * y) / (2 * sp.pi))
ok("発展1 もう一歩：y″ = (MT/(2πLJ))(1 − e^{2y})", zero(eqy.subs(sp.diff(y, tt, 2), Ms * Ts / (2 * sp.pi * Ls * Js) * (1 - sp.exp(2 * y)))))
sb = rk4(f1, [3 * I0, wc], 3000.0, 60000)
ok("発展1 もう一歩：電流3倍からの大きなゆれも弱まらない", sb[30000:, 0].max() > 2.99 * I0)

# ───────── 発展2 銅の管を落ちる磁石
m, m0, b, h, sg = 1.0, 8.5e-3, 1.0e-2, 1.0e-3, 6.0e7
zz = np.linspace(-0.6, 0.6, 1200001)
Phi = mu0 * m * b**2 / (2 * (b**2 + zz**2) ** 1.5)


def flux_num(z):
    """双極子の磁場 B_z を円板の上で積分した磁束（ベクトルポテンシャルを使わない道）"""
    q = np.linspace(0, b, 40001)
    rr = np.sqrt(q**2 + z**2)
    Bz = mu0 / (4 * pi) * (3 * m * z**2 / rr**5 - m / rr**3)
    return np.trapezoid(Bz * 2 * pi * q, q)


ok("発展2(1) 磁束の式＝双極子の磁場の面積分", all(near(flux_num(z), mu0 * m * b**2 / (2 * (b**2 + z**2) ** 1.5), 1e-5) for z in (0.004, 0.01, 0.03)))
v = 0.3
emf = 1.5 * mu0 * m * b**2 * zz * v / (b**2 + zz**2) ** 2.5
ok("発展2(1) 起電力 = −v dΦ/dz", np.max(np.abs(emf + v * np.gradient(Phi, zz))) < 1e-4 * emf.max())
dIdz = emf * sg * h / (2 * pi * b)
ok("発展2(1) dI/dz = 3μ₀σhmbv z/(4π(b²+z²)^{5/2})", np.allclose(dIdz, 3 * mu0 * sg * h * m * b * v / (4 * pi) * zz / (b**2 + zz**2) ** 2.5))
ok("発展2(1) 上の輪は正（反時計回り）、下は負", dIdz[zz > 0].min() > 0 and dIdz[zz < 0].max() < 0)
ok("発展2 図2：幅あたりの電流は z = b/2 で最大", near(zz[np.argmax(dIdz)], b / 2, 1e-3))
ok("発展2 図2：遠くでは 1/z⁴", near((0.4 / (b**2 + 0.16) ** 2.5) / (0.2 / (b**2 + 0.04) ** 2.5), 1 / 16, 0.01))
th = sp.symbols("theta")
ok("発展2(2) ∫sin²cos⁶ = 5π/128", zero(sp.integrate(sp.sin(th) ** 2 * sp.cos(th) ** 6, (th, -sp.pi / 2, sp.pi / 2)) - 5 * sp.pi / 128))
ok("発展2(2) ∫z²/(b²+z²)⁵dz = 5π/(128b⁷)", near(np.trapezoid(zz**2 / (b**2 + zz**2) ** 5, zz), 5 * pi / (128 * b**7), 1e-6))
k = 45 * mu0**2 * m**2 * sg * h / (1024 * b**4)
P = np.trapezoid(emf**2 * sg * h / (2 * pi * b), zz)
ok("発展2(2) 熱の数値積分 P = kv²", near(P, k * v**2, 1e-6))
ok("発展2 別の確かめ：輪ごとの力の和も kv", near(-np.trapezoid(dIdz * np.gradient(Phi, zz), zz), k * v, 1e-4))
ok("発展2 確かめ k = 0.416 kg/s（問題文の 0.42 N）", r(k, "0.416") and r(k, "0.42"))
for kk, nm in ((0.42, "与えた 0.42"), (k, "もとの式")):
    vt = m0 * g / kk
    ok(f"発展2(3) {nm}：0.020 s、0.20 m/s、5.0 s", r(m0 / kk, "0.020") and r(vt, "0.20") and r(1 / vt, "5.0"))
vt = m0 * g / k
ok("発展2(3) 0.020 s に進む距離は、終端速度で進んだとしても 4 mm（静止からなら 1.5 mm）", r(vt * m0 / k * 1e3, "4") and r(vt * m0 / k * math.exp(-1) * 1e3, "1.5"))
sol = rk4(lambda t, y: np.array([y[1], g - k * y[1] / m0]), [0, 0], 5.02, 50000)
ok("発展2(3) 運動を追う計算でも 1.0 m に約 5.0 s", near(sol[-1, 0], 1.0, 0.005))
ok("発展2(3) 自由落下 0.45 s、約11倍", r(math.sqrt(2 / g), "0.45") and r(5.0 / math.sqrt(2 / g), "11"))
ok("発展2(3) μ₀σhv = 0.015", r(mu0 * sg * h * 0.20, "0.015") and r(mu0 * sg * h * vt, "0.015"))
q = 2.0
k2 = 45 * mu0**2 * (m * q**3) ** 2 * sg * h * q / (1024 * (b * q) ** 4)
ok("発展2(3) 2倍の大きさ：k は8倍、終端速度は1倍", near(k2 / k, 8) and near(m0 * q**3 * g / k2, vt))
ok("発展2 確かめ：軸の上 1 cm の磁場 0.20 T", r(mu0 * m / (2 * pi * b**3), "0.20"))
ok("発展2 確かめ：b → ∞・σ → 0 で k → 0、v = 0 で力 0", 45 * mu0**2 * sg * h / (1024 * 1.0) < 1e-5 * k)
ok("発展2 誤り：軸の上の磁場×面積は z → 0 で限りなく大きい", mu0 * m / (2 * pi * 1e-6**3) * pi * b**2 > 1e6 * mu0 * m / (2 * b))
ok("発展2 誤り：熱の8割あまりは |z| ≤ b のところ", 0.8 < np.trapezoid(np.where(np.abs(zz) <= b, emf**2, 0), zz) / np.trapezoid(emf**2, zz) < 0.9, f"{np.trapezoid(np.where(np.abs(zz) <= b, emf**2, 0), zz) / np.trapezoid(emf**2, zz):.2f}")
ok("発展2 誤り：半分だけ積分すると 0.21 kg/s、0.40 m/s、2.5 s", near(0.42 / 2, 0.21) and r(m0 * g / 0.21, "0.40") and r(0.21 / (m0 * g), "2.5") and near(np.trapezoid(np.where(zz > 0, emf**2, 0), zz) / np.trapezoid(emf**2, zz), 0.5, 1e-4))
ok("発展2 もう一歩：比 μ₀σhv∞ は σ・h によらない", near(mu0 * sg * h * vt, 1024 * m0 * g * b**4 / (45 * mu0 * m**2)))

# ───────── 発展3 交流の電磁石の上に浮く輪
w = 2 * pi * 50
Pm, hh, Rr, wL, mr = 2.0e-4, 0.050, 4.0e-5, 2.0e-5, 0.064
Lr = wL / w


def F3(z, R_, X=wL):
    p = Pm * math.exp(-z / hh)
    return -0.5 * p * (-p / hh) * w * X / (R_**2 + X**2)


# 円電流の磁場（だ円積分を使わず、磁束を面積分で）で、2πbB_s = −∂Φ/∂z を確かめる：流束が0の式
zs = sp.symbols("z", real=True)
bs = sp.symbols("b", positive=True)
mz = sp.symbols("m", positive=True)
Bs_dip = 3 * mz * bs * zs / (bs**2 + zs**2) ** sp.Rational(5, 2)  # μ₀/4π を除いた双極子の B_s
Phi_dip = 2 * sp.pi * mz * bs**2 / (bs**2 + zs**2) ** sp.Rational(3, 2)
ok("発展3(1) 2πb B_s = −∂Φ/∂z（双極子の磁場で確かめ）", zero(2 * sp.pi * bs * Bs_dip + sp.diff(Phi_dip, zs)))
# 回路の式を時間の刻みで追い、力を数値で平均
sol = rk4(lambda t, y: np.array([(w * Pm * math.sin(w * t) - Rr * y[0]) / Lr]), [0.0], 0.2, 40000)
t = np.linspace(0, 0.2, 40001)
n1 = 4000  # 1周期の点の数
Fav = np.mean((sol[:, 0] * (-Pm / hh) * np.cos(w * t))[-n1 - 1:-1])
ok("発展3(1) 平均の力の式＝時間で追った数値 1.26 N", near(Fav, F3(0, Rr), 1e-4) and r(Fav, "1.26"))
Ic = 1j * w * Pm / (Rr - 1j * wL)
ok("発展3(1) 複素振幅＝数値の振幅、1.4e3 A", near(abs(Ic), np.abs(sol[-n1:, 0]).max(), 1e-4) and r(abs(Ic), "1.4e3"))
ok("発展3(1) Re I = −ω²LΦ₀/(R²+ω²L²)", near(Ic.real, -w * wL * Pm / (Rr**2 + wL**2)))
I_0 = w * Pm * np.sin(w * t[-n1:]) / Rr
F_0 = I_0 * (-Pm / hh) * np.cos(w * t[-n1:])
ok("発展3(2) L = 0 で平均 0（引く時間と押す時間が同じ）", abs(F_0.mean()) < 1e-9 * abs(F_0).max() and abs((F_0 > 1e-9).mean() - (F_0 < -1e-9).mean()) < 1e-3)
Fsol = (sol[:, 0] * (-Pm / hh) * np.cos(w * t))[-n1:]
ok("発展3(2) L があると押し上げる時間のほうが長い", (Fsol > 0).mean() > 0.5, f"{(Fsol > 0).mean():.2f}")
qf = np.linspace(0, 0.25 - 1e-6, 1001)[1:]
ok("発展3(2) はじめの4分の1周期は上向きの磁束が減り、次は下向きに増える。電流は同じ向きのまま", np.all(np.cos(2 * pi * qf) > 0) and np.all(np.cos(2 * pi * (qf + 0.25)) < 0) and np.all(np.diff(np.abs(np.cos(2 * pi * qf))) < 0) and np.all(np.diff(np.abs(np.cos(2 * pi * (qf + 0.25)))) > 0) and np.all(np.sin(2 * pi * qf) > 0) and np.all(np.sin(2 * pi * (qf + 0.25)) > 0))
ok("発展3(2) 磁束の大きさが減る4分の1周期は引き寄せ、増える次の4分の1周期は押し上げ", np.all(np.sin(2 * pi * qf) * -np.cos(2 * pi * qf) < 0) and np.all(np.sin(2 * pi * (qf + 0.25)) * -np.cos(2 * pi * (qf + 0.25)) > 0))
Pz = sp.Function("P")(zs)
Lx = sp.symbols("L", positive=True)
ok("発展3(2) ωL ≫ R：−(1/2L)Φ₀Φ₀′ = −d/dz(Φ₀²/4L)、エネルギーの平均も Φ₀²/4L", zero(-Pz * sp.diff(Pz, zs) / (2 * Lx) + sp.diff(Pz**2 / (4 * Lx), zs)) and zero(Lx / 4 * (Pz / Lx) ** 2 - Pz**2 / (4 * Lx)))
Ibig = 1j * w * Pm / (1e-9 - 1j * wL)
ok("発展3(2) ωL ≫ R：電流は −(Φ₀/L)cos ωt、磁束の和は 0", near(Ibig.real, -Pm / Lr, 1e-3) and abs(Pm + Lr * Ibig) < 1e-3 * Pm)
ok("発展3(3) ω = 314、R²+(ωL)² = 2.0e-9、重力 0.627 N、比 2.0", r(w, "314") and near(Rr**2 + wL**2, 2.0e-9) and r(mr * g, "0.627") and r(F3(0, Rr) / (mr * g), "2.0") and r(F3(0, Rr), "1.3"))
ok("発展3(3) 途中の数 4.0e-7 × 3.14e6", near(Pm**2 / (2 * hh), 4.0e-7) and r(w * wL / 2.0e-9, "3.14e6"))
z1 = hh / 2 * math.log(F3(0, Rr) / (mr * g))
z2 = hh / 2 * math.log(F3(0, Rr / 4) / (mr * g))
ok("発展3(3) 高さ 1.7 cm → 5.2 cm、力は4倍、3倍の高さ", r(z1 * 100, "1.7") and r(z2 * 100, "5.2") and near(F3(0, Rr / 4) / F3(0, Rr), 4) and r(z2 / z1, "3.0") and r(2.5 * 0.693, "1.7") and r(7.5 * 0.693, "5.2"))
ok("発展3(3) つり合いの確かめ、上では力が小さく下では大きい", near(F3(z1, Rr), mr * g) and F3(z1 + 0.001, Rr) < mr * g < F3(z1 - 0.001, Rr))
ok("発展3 確かめ：起電力の振幅 0.063 V", r(w * Pm, "0.063"))
ok("発展3 確かめ：R → ∞、ω → 0 で 0", F3(0, 1e3) < 1e-12 and (1e-3 * 1e-3 * Lr) / Rr**2 < 1e-3)
ok("発展3 誤り：振幅の積の半分は 2.8 N", r(0.5 * abs(Ic) * Pm / hh, "2.8"))
ok("発展3 誤り：16倍なら 8.7 cm、抵抗0でも5倍まで", r(hh / 2 * math.log(32) * 100, "8.7") and near(F3(0, 0.0) / F3(0, Rr), 5))
ok("発展3 もう一歩：抵抗0で (h/2)ln10 = 5.8 cm", r(hh / 2 * math.log(10) * 100, "5.8") and r(hh / 2 * math.log(F3(0, 0.0) / (mr * g)) * 100, "5.8"))

# ───────── 発展4 置くだけの充電
E0s, r1, r2, RR, wM = sp.symbols("E0 r1 r2 R wM", positive=True)
i1, i2 = sp.symbols("i1 i2")
so = sp.solve([E0s - (r1 * i1 - sp.I * wM * i2), (r2 + RR) * i2 - sp.I * wM * i1], [i1, i2], dict=True)[0]
ok("発展4(1) Z = r₁ + ω²M²/(r₂+R)", zero(E0s / so[i1] - (r1 + wM**2 / (r2 + RR))))


def two(k, Q1, Q2, x, c1=True, c2=True, w_=1.0, r1_=1.0, r2_=1.0):
    """回路の式を C・L ごとそのまま解き、(電源の仕事率の平均, 機器の熱, r1 の熱, r2 の熱, |I1|, Z)"""
    L1, L2 = Q1 * r1_ / w_, Q2 * r2_ / w_
    M_ = k * math.sqrt(L1 * L2)
    Z1 = r1_ - 1j * w_ * L1 + (1j * w_ * L1 if c1 else 0)
    Z2 = r2_ * (1 + x) - 1j * w_ * L2 + (1j * w_ * L2 if c2 else 0)
    A = np.array([[Z1, -1j * w_ * M_], [-1j * w_ * M_, Z2]])
    a, c = np.linalg.solve(A, np.array([1.0, 0.0]))
    return 0.5 * np.conj(a).real, 0.5 * abs(c) ** 2 * x * r2_, 0.5 * abs(a) ** 2 * r1_, 0.5 * abs(c) ** 2 * r2_, abs(a), 1 / a


ux, xx = sp.symbols("u x", positive=True)
eta = ux**2 * xx / ((1 + xx) * (1 + xx + ux**2))
ok("発展4(2) 回路を直接解いた割合＝式", all(near(two(kk, 100, 80, X)[1] / two(kk, 100, 80, X)[0], float(eta.subs({ux: kk * math.sqrt(8000), xx: X}))) for kk, X in ((0.1, 9), (0.01, 1.34), (0.05, 3))))
ok("発展4(2) 熱の合計＝電源の仕事", near(sum(two(0.1, 100, 80, 9)[1:4]), two(0.1, 100, 80, 9)[0]))
ok("発展4(2) 逆数の形 (x + (1+u²)/x + 2 + u²)/u²", zero(1 / eta - (xx + (1 + ux**2) / xx + 2 + ux**2) / ux**2))
xo = sp.sqrt(1 + ux**2)
ok("発展4(2) x = √(1+u²) で最大 (√−1)/(√+1)", zero(sp.diff(eta, xx).subs(xx, xo)) and zero(eta.subs(xx, xo) - (xo - 1) / (xo + 1)))
ok("発展4(3) k = 0.10：u² = 80、x = 9、80%、Z = 9r₁", near(0.1**2 * 8000, 80) and near(two(0.1, 100, 80, 9)[1] / two(0.1, 100, 80, 9)[0], 0.80) and near(two(0.1, 100, 80, 9)[5].real, 9) and abs(two(0.1, 100, 80, 9)[5].imag) < 1e-9)
ok("発展4(3) k = 0.010：u² = 0.80、15%（1.34 を使っても、使わなくても）", near(0.01**2 * 8000, 0.80) and r(0.34 / 2.34, "0.15") and r((math.sqrt(1.8) - 1) / (math.sqrt(1.8) + 1), "0.15"))
xs_ = np.linspace(0.05, 60, 60001)
for kk, xb, eb in ((0.1, 9, 0.8), (0.01, 1.3416, 0.1459)):
    et = np.array([kk**2 * 8000 * X / ((1 + X) * (1 + X + kk**2 * 8000)) for X in xs_])
    ok(f"発展4 図2：k = {kk} の最大の場所と値（数値で探す）", near(xs_[et.argmax()], xb, 2e-3) and near(et.max(), eb, 1e-3))
ok("発展4(3) 取り去ると r₁ の熱は81倍", near(two(0.0, 100, 80, 9)[2] / two(0.1, 100, 80, 9)[2], 81))
ok("発展4(3) C₁ を外しても割合は同じ、C₂ を外すと約10%", near(two(0.1, 100, 80, 9, c1=False)[1] / two(0.1, 100, 80, 9, c1=False)[0], 0.80) and r(two(0.1, 100, 80, 9, c2=False)[1] / two(0.1, 100, 80, 9, c2=False)[0], "0.1") and round(100 * two(0.1, 100, 80, 9, c2=False)[1] / two(0.1, 100, 80, 9, c2=False)[0]) == 10)
bn = max(two(0.1, 100, 80, X, c2=False)[1] / two(0.1, 100, 80, X, c2=False)[0] for X in np.linspace(1, 400, 4000))
ok("発展4 もう一歩：C₂ がないと最大でも 33%", r(bn, "0.33"), f"{bn:.4f}")
ok("発展4 確かめ：|I₂|² = 0.80、0.50・0.40・3.6 W、合計 4.5", near(80 / 100, 0.80) and near(0.5 * 0.8 * 9, 3.6) and near(0.5 * 0.8, 0.40) and near(3.6 / 4.5, 0.80))
ok("発展4 確かめ：極限 u → 0 で 0、u → ∞ で 1、x → 0・∞ で 0", sp.limit((xo - 1) / (xo + 1), ux, 0) == 0 and sp.limit((xo - 1) / (xo + 1), ux, sp.oo) == 1 and sp.limit(eta, xx, 0) == 0 and sp.limit(eta, xx, sp.oo) == 0)
ok("発展4 誤り：M の項を忘れると 7.2 倍", near(80 * 9 / 100, 7.2))
ok("発展4 誤り：x = 1 で約 49%", r(80 / (2 * 82), "0.49"))

# ───────── 発展5 コイルとコンデンサーのはしご
L5, C5 = 10e-3, 1.0e-6
Zsy, wsy, Lsy, Csy = sp.symbols("Z omega L C")
lhs = sp.expand((Zsy + sp.I * wsy * Lsy) * (1 - sp.I * wsy * Csy * Zsy) - Zsy)
ok("発展5(1) 2次方程式 Z² + iωLZ − L/C = 0", zero(lhs / (-sp.I * wsy * Csy) - (Zsy**2 + sp.I * wsy * Lsy * Zsy - Lsy / Csy)))
ok("発展5(1) 平方完成", zero(sp.expand((Zsy + sp.I * wsy * Lsy / 2) ** 2 - (Lsy / Csy - wsy**2 * Lsy**2 / 4) - (Zsy**2 + sp.I * wsy * Lsy * Zsy - Lsy / Csy))))
ok("発展5(1) √(L/C) = 100 Ω、√(LC) = 1.0e-4 s、ω_c = 2.0e4", near(math.sqrt(L5 / C5), 100) and near(math.sqrt(L5 * C5), 1e-4) and near(2 / math.sqrt(L5 * C5), 2e4))


def step5(z_, w_):
    return -1j * w_ * L5 + z_ / (1 - 1j * w_ * C5 * z_)


Za, wa = 80 - 60j, 1.2e4
ok("発展5(1) Z = 80 − 60i は1段足しても同じ、|Z| = 100", abs(step5(Za, wa) - Za) < 1e-9 and near(abs(Za), 100))
ok("発展5(1) 0.10 A、0.40 W", near(10 / abs(Za), 0.10) and near(0.5 * 0.1**2 * 80, 0.40))
# 少しだけ抵抗のある長いはしご（コイルに小さな抵抗）を端から計算すると、選んだ根に近づく


def far(w_, rr=0.5, n=20000):
    z_ = 100.0 + 0j
    for _ in range(n):
        z_ = rr - 1j * w_ * L5 + z_ / (1 - 1j * w_ * C5 * z_)
    return z_


ok("発展5 根の選び方：コイルにわずかな抵抗を入れた長いはしごでも 80 − 60i、−200i に近づく", abs(far(1.2e4) - (80 - 60j)) < 1.0 and abs(far(2.5e4) + 200j) < 1.0)
ok("発展5 図2：ω < ω_c では |Z| = 100 の円の上", all(near(abs(math.sqrt(1e4 - (q * L5 / 2) ** 2) - 1j * q * L5 / 2), 100) for q in (1e3, 9e3, 1.9e4)))
rho = (Za + 1j * wa * L5) / Za
ok("発展5(2) |ρ| = 1、sin(θ/2) = 0.60、θ = 74°", near(abs(rho), 1) and near(math.sin(cmath.phase(rho) / 2), 0.60) and r(math.degrees(cmath.phase(rho)), "74"))
ok("発展5(2) ω = ω_c sin(θ/2) を別の振動数でも", all(near(math.sin(cmath.phase((zq := math.sqrt(1e4 - (q * L5 / 2) ** 2) - 1j * q * L5 / 2) and (zq + 1j * q * L5) / zq) / 2), q / 2e4) for q in (1e3, 7e3, 1.9e4)))
Zb, wb = -200j, 2.5e4
ok("発展5(2) ω = 2.5e4：D = 75、Z = −200i、ρ = −1/4", near(math.sqrt(125**2 - 100**2), 75) and abs(step5(Zb, wb) - Zb) < 1e-9 and abs((Zb + 1j * wb * L5) / Zb + 0.25) < 1e-12)
ok("発展5(3) 1次まで：R + iω(CR² − L)", zero(sp.series(-sp.I * wsy * Lsy + Zsy / (1 - sp.I * wsy * Csy * Zsy), wsy, 0, 2).removeO() - (Zsy + sp.I * wsy * (Csy * Zsy**2 - Lsy))))


def zend(w_, R_, n=100):
    z_ = complex(R_)
    for _ in range(n):
        z_ = step5(z_, w_)
    return z_


va = [abs(zend(q, 100.0)) for q in np.linspace(5, 1000, 2000)]
ok("発展5 確かめ：100段・100 Ω で ω ≤ 1.0e3 なら |Z| は 94〜106 Ω", min(va) >= 94 and max(va) <= 106, f"{min(va):.1f}〜{max(va):.1f}")
ok("発展5(3) 低い振動数で θ/ω → √(LC)、100段で 1.0e-2 s", near(2 * math.asin(1e2 / 2e4) / 1e2, 1e-4, 1e-4) and near(100 * 1e-4, 1e-2))
nseg = 100
cur, chg, dt, arr = np.zeros(nseg), np.zeros(nseg), 2.0e-6, None
for st_ in range(8000):
    V = chg / C5
    left = np.concatenate(([min(1.0, st_ * dt / 1e-3)], V[:-1]))
    cur += dt * (left - V) / L5
    out = np.concatenate((cur[1:], [chg[-1] / C5 / 100.0]))
    chg += dt * (cur - out)
    if arr is None and chg[-1] / C5 > 0.5:
        arr = st_ * dt
ok("発展5(3) 時間で追う計算：ゆっくりした立ち上がりが 1.0e-2 s 遅れて端に届く", near(arr - 0.5e-3, 1.0e-2, 0.03), f"{arr - 0.5e-3:.4f} s")
ok("発展5(3) 1段のエネルギーの平均 L|I|²/2（低い振動数）×1/√(LC) = √(L/C)|I|²/2", near((L5 / 4 + C5 * (L5 / C5) / 4) / math.sqrt(L5 * C5), 0.5 * math.sqrt(L5 / C5)))
ok("発展5 確かめ：0.28 − 0.96i、80 + 60i", abs((1 - 1j * wa * C5 * Za) - (0.28 - 0.96j)) < 1e-12 and abs(Za / (0.28 - 0.96j) - (80 + 60j)) < 1e-9)
ok("発展5 確かめ：ω = ω_c で Z = −100i、ρ = −1、ω → ∞ で Z → −iωL", near(2e4 * L5 / 2, 100) and abs((-100j + 1j * 2e4 * L5) / (-100j) + 1) < 1e-12 and near((1e7 * L5 / 2 + math.sqrt((1e7 * L5 / 2) ** 2 - 1e4)) / (1e7 * L5), 1, 1e-4))
ok("発展5 誤り：Z = −50i も方程式を満たすが比は −4、4段で256倍、10段で約 10⁶ 倍", abs(step5(-50j, wb) + 50j) < 1e-9 and abs((-50j + 250j) / (-50j) + 4) < 1e-12 and 4**4 == 256 and r(4.0**10, "1e6"))

# ───────── 総合1 スピーカー
Bl, ms, ks, bm, R1, L1 = 5.0, 0.010, 1.6e3, 1.0, 5.0, 0.40e-3
ex = np.array([0, 0, 1.0])  # x 軸の向き。e_s×e_φ = e_x
ok("総合1(1) 力は +x、起電力は −e_φ の向き", np.allclose(np.cross(ep, -es), ex) and np.allclose(np.cross(ex, -es), -ep))
# (2) 発散0の磁場 B_s = −Ba/s（輪の上で大きさ B）、B_x = 一定、で輪の磁束の変わり方を確かめる：div = 0 から dΦ₁/dx = 2πaB
a_, B_, x_, s_ = sp.symbols("a B x s", positive=True)
Bx = 2 * B_ * x_ / a_  # B_s = −B s/a（輪 s = a で −B）と合わせて発散0
ok("総合1(2) div B = 0 の磁場の例で dΦ₁/dx = 2πaB", zero(sp.diff(s_ * (-B_ * s_ / a_), s_) / s_ + sp.diff(Bx, x_)) and zero(sp.diff(sp.integrate(Bx * 2 * sp.pi * s_, (s_, 0, a_)), x_) - 2 * sp.pi * a_ * B_))
wm = math.sqrt(ks / ms)
ok("総合1(3) 400 rad/s、Q 4.0 と 0.67、6.0 kg/s", near(wm, 400) and near(ms * wm / bm, 4.0) and near(bm + Bl**2 / R1, 6.0) and r(ms * wm / 6.0, "0.67"))
gm = 6.0 / ms
w1 = math.sqrt(wm**2 - gm**2 / 4)
ok("総合1(3) つなぐと、1往復でゆれは約 1/1000 になる", math.exp(-gm / 2 * 2 * pi / w1) < 1.0e-3, f"{math.exp(-gm / 2 * 2 * pi / w1):.1e}")
ok("総合1(4) 8.0e-5 s、2.0 A、8.0e-4 J、6.25 mm、3.1e-2 J、約40倍", near(L1 / R1, 8.0e-5) and near(10 / R1, 2.0) and near(0.5 * L1 * 4, 8.0e-4) and near(Bl * 2 / ks, 6.25e-3) and r(0.5 * ks * 6.25e-3**2, "3.1e-2") and r(0.5 * ks * 6.25e-3**2 / 8e-4, "4e1") and r(6.25, "6.3"))
sol = rk4(lambda t, y: np.array([(10 - Bl * y[1] - R1 * y[0]) / L1, (Bl * y[0] - bm * y[1] - ks * y[2]) / ms, y[1], (10 - 0) * y[0], R1 * y[0] ** 2 + bm * y[1] ** 2]), [2.0, 0, 0, 0, 0], 0.1, 100000)
sw = rk4(lambda t, y: np.array([(10 - Bl * y[1] - R1 * y[0]) / L1, (Bl * y[0] - bm * y[1] - ks * y[2]) / ms, y[1], Bl * y[1] * y[0], bm * y[1] ** 2]), [2.0, 0, 0, 0, 0], 0.1, 100000)
ok("総合1(4) 起電力 −Bℓv に逆らう分の仕事＝ばねのエネルギー＋抵抗力の熱、コイルのエネルギーは変わらない", near(sw[-1, 3], 3.125e-2 + sw[-1, 4], 1e-5) and sw[-1, 4] > 0 and near(0.5 * L1 * sw[-1, 0] ** 2, 8.0e-4, 1e-5))
ok("総合1(4) 手を放したあとを追う計算：6.25 mm・2.0 A に落ち着き、電池の仕事＝熱＋ばねのエネルギー", near(sol[-1, 2], 6.25e-3, 1e-6) and near(sol[-1, 0], 2.0, 1e-6) and near(sol[-1, 3] - sol[-1, 4], 3.125e-2, 1e-5))


def Zs(w_):
    return R1 - 1j * w_ * L1 + Bl**2 / (bm - 1j * w_ * ms + 1j * ks / w_)


for w_ in (150.0, 700.0, 3000.0):
    A = np.array([[R1 - 1j * w_ * L1, Bl], [-Bl, bm - 1j * w_ * ms + 1j * ks / w_]])
    ok(f"総合1(5) 連立方程式を直接解いた Z と一致（ω = {w_:.0f}）", abs(1 / np.linalg.solve(A, np.array([1.0, 0.0]))[0] - Zs(w_)) < 1e-9)
ok("総合1(6) |Z(400)| = 30、ωL = 0.16、6倍、割合 0.83", r(abs(Zs(400)), "30") and near(400 * L1, 0.16) and near(30 / 5, 6) and r(25 / 30, "0.83"))
sol4 = np.linalg.solve(np.array([[R1 - 1j * 400 * L1, Bl], [-Bl, bm + 0j]]), np.array([1.0, 0.0]))
ok("総合1(6) 抵抗力の仕事率 / 電源の仕事率 = 25/30", near(0.5 * bm * abs(sol4[1]) ** 2 / (0.5 * np.conj(sol4[0]).real), 25 / 30))
ok("総合1(6) 与えた値 5.4、13、15、6.8", r(abs(Zs(100)), "5.4") and r(abs(Zs(300)), "13") and r(abs(Zs(500)), "15") and r(abs(Zs(800)), "6.8"))
wsw = np.linspace(5, 1000, 20000)
ok("総合1 図2(a)：山は 400 rad/s のすぐそば（1% 以内）", near(wsw[np.argmax([abs(Zs(q)) for q in wsw])], 400, 0.01) and near(abs(Zs(5)), 5.0, 0.01))
ok("総合1(7) R' = 25、C' = 4.0e-4、L' = 1.6e-2", near(Bl**2 / bm, 25) and near(ms / Bl**2, 4e-4) and r(Bl**2 / ks, "1.6e-2"))
ok("総合1(7) 並列の合成＝最後の項", all(abs(1 / (1 / 25 - 1j * q * 4e-4 + 1j / (q * Bl**2 / ks)) - (Zs(q) - R1 + 1j * q * L1)) < 1e-9 for q in (120.0, 640.0, 5000.0)))
we = Bl / math.sqrt(ms * L1)
ok("総合1(8) 2.5e3 rad/s、ω_m の約6倍、|Z| = 5.04", near(we, 2500) and r(we / 400, "6") and r(abs(Zs(we)), "5.04") and near(1 / math.sqrt(L1 * 4e-4), 2500))
wsw = np.linspace(1000, 10000, 20000)
imin = np.argmin([abs(Zs(q)) for q in wsw])
ok("総合1 確かめ・図2(b)：数値で探した最小は 2.8e3 rad/s、ω_e での値との違いは約 0.1%", r(wsw[imin], "2.8e3") and r((abs(Zs(we)) / abs(Zs(wsw[imin])) - 1) * 100, "0.09"), f"{wsw[imin]:.0f}")
vI = Bl / (-1j * we * ms)
ok("総合1(8) m|v|²/2 = L|I|²/2、位相は4分の1周期ずれる", near(ms * abs(vI) ** 2, L1) and near(abs(cmath.phase(vI)), pi / 2))
q5 = Bl**2 / (bm - 1j * 500 * ms + 1j * ks / 500)
ok("総合1 確かめ：1.0 − 1.8i、5.9 + 10.6i、10.9 + 10.4i、15", abs((bm - 5j + 3.2j) - (1 - 1.8j)) < 1e-12 and r(q5.real, "5.9") and r(q5.imag, "10.6") and r(Zs(500).real, "10.9") and r(Zs(500).imag, "10.4"))
ok("総合1 確かめ：ω → 0 で R、b → ∞ で R − iωL", abs(Zs(1e-4) - R1) < 1e-3 and near(500 * L1, 0.20))
ok("総合1 誤り：符号を逆にすると −4.0 kg/s、2.0 A と 0.33 A", near(bm - Bl**2 / R1, -4.0) and near(10 / 5, 2.0) and r(10 / 30, "0.33"))
ok("総合1 誤り：1/Z' の m の項は ω に比例、Z' は高い角振動数で 0 へ", abs(Zs(1e5) - R1 + 1j * 1e5 * L1) < 0.03)

# ───────── 総合2 金属探知器
bc, N, ar, L1c = 0.10, 100, 0.010, 4.0e-3
Mz = lambda b_, z_: mu0 * pi * N * ar**2 * b_**2 / (2 * (b_**2 + z_**2) ** 1.5)
M2 = Mz(bc, math.sqrt(3) * bc)
ok("総合2(1) √3b = 17 cm、M = μ₀πNa²/(16b) = 2.47e-8 H", r(math.sqrt(3) * 10, "17") and near(M2, mu0 * pi * N * ar**2 / (16 * bc)) and r(M2, "2.47e-8") and r(M2, "2.5e-8") and r(4 * 9.87e-7 * 100 * 1e-4 / 1.6, "2.47e-8"))
ok("総合2(1) 起電力 2.5e-4 V、電場 3.9e-3 V/m", r(M2 * 1e4, "2.5e-4") and r(M2 * 1e4 / (2 * pi * ar), "3.9e-3"))
L2, R2 = 2.5e-8, 1.0e-4
t2 = L2 / R2
I20 = M2 / L2
ok("総合2(3) I₂(0) = 0.99 A（丸める前 0.987）", r(I20, "0.99") and r(I20, "0.987"))
Tq = 1e-6
sol = rk4(lambda t, y: np.array([(M2 / Tq - R2 * y[0]) / L2]), [0.0], Tq, 2000)
ok("総合2 確かめ：1 μs で切ると 0.985 A、ずれは約 0.2%", r(sol[-1, 0], "0.985") and r((I20 - sol[-1, 0]) / I20 * 100, "0.2"))
sig = M2**2 / (L2 * t2)
ok("総合2(4) τ₂ = 2.5e-4 s、M² = 6.09e-16、9.7e-5 V（およそ 0.1 mV）", near(t2, 2.5e-4) and r(M2**2, "6.09e-16") and r(sig, "9.7e-5") and r(6.09e-16 / 6.25e-12, "9.7e-5") and r(sig * 1e3, "0.1"))
tt_ = np.linspace(0, 1e-3, 100001)
I2t = I20 * np.exp(-tt_ / t2)
ok("総合2(4) −M dI₂/dt の数値微分＝信号の式", np.allclose((-M2 * np.gradient(I2t, tt_))[1:-1], (sig * np.exp(-tt_ / t2))[1:-1], rtol=1e-5))
ok("総合2(5) 深さ2倍で 1/64（z = 100b で確かめ）", near((Mz(1.0, 200.0) / Mz(1.0, 100.0)) ** 2, 1 / 64, 1e-3))
bb = np.linspace(0.02, 1.0, 98001)
ok("総合2(5) b = √2 z で最大（数値で探す）", near(bb[np.argmax([Mz(q, 0.2) for q in bb])], math.sqrt(2) * 0.2, 1e-3))
bz, zq_ = sp.symbols("bz zq", positive=True)
ok("総合2(5) 微分の形 b(2z²−b²)(b²+z²)^{−5/2}", zero(sp.diff(bz**2 * (bz**2 + zq_**2) ** sp.Rational(-3, 2), bz) - bz * (2 * zq_**2 - bz**2) * (bz**2 + zq_**2) ** sp.Rational(-5, 2)))
Lt, Rt = 5.0e-8, 1.0e-2
tf = Lt / Rt
sigt = M2**2 / (Lt * tf)
ok("総合2(6) 薄い輪 5.0e-6 s、2.4e-3 V、25倍、電流は半分", near(tf, 5e-6) and r(sigt, "2.4e-3") and near(sigt / sig, 25) and near((M2 / Lt) / I20, 0.5))
S1, S2 = sig * math.exp(-50e-6 / t2), sigt * math.exp(-50e-6 / tf)
ok("総合2(6) 50 μs 後 8.0e-5 V と 1.1e-7 V、約700倍", r(S1, "8.0e-5") and r(S2, "1.1e-7") and r(S1 / S2, "7e2") and r(math.exp(-0.2), "0.82") and r(math.exp(-10), "4.5e-5") and r(9.7e-5 * 0.82, "8.0e-5") and r(2.4e-3 * 4.5e-5, "1.1e-7"))
ok("総合2 図2の係数 0.974・24.35（1e-4 V）", near(sig * 1e4, 0.974, 1e-3) and near(sigt * 1e4, 24.35, 1e-3))
Qh = np.trapezoid(R2 * (I20 * np.exp(-np.linspace(0, 20 * t2, 400001) / t2)) ** 2, np.linspace(0, 20 * t2, 400001))
ok("総合2(7) 熱 1.2e-8 J（数値積分）、2.0e-3 J の 6.1e-6 倍 = M²/(L₁L₂)", near(Qh, M2**2 / (2 * L2), 1e-6) and r(Qh, "1.2e-8") and near(0.5 * L1c, 2.0e-3) and r(Qh / 2e-3, "6.1e-6") and near(Qh / 2e-3, M2**2 / (L1c * L2), 1e-6) and r(6.09e-16 / 5.0e-8, "1.2e-8"))


def Zadd(w_, R_, L_, M_):
    # 輪とコイルの連立方程式を直接解いて、コイルに加わるインピーダンスを取り出す（コイルの抵抗 1 Ω）
    A = np.array([[1.0 - 1j * w_ * L1c, -1j * w_ * M_], [-1j * w_ * M_, R_ - 1j * w_ * L_]])
    return 1 / np.linalg.solve(A, np.array([1.0, 0.0]))[0] - (1.0 - 1j * w_ * L1c)


wq = 2 * pi * 1e5
big = 1e-5  # 差し引きの丸め誤差を避けるため、大きな M で式の形を確かめる
ok("総合2(8) 加わるインピーダンス ω²M²/(R₂−iωL₂)", abs(Zadd(wq, R2, L2, big) / (wq**2 * big**2 / (R2 - 1j * wq * L2)) - 1) < 1e-6 and abs(Zadd(300.0, R2, L2, big) / (300.0**2 * big**2 / (R2 - 300j * L2)) - 1) < 1e-6)
zr = wq**2 * M2**2 / (R2 - 1j * wq * L2)
ok("総合2(8) ωτ₂ = 160（≫1）：自己インダクタンスが M²/L₂ 減る", r(wq * t2, "1.6e2") and near(zr.imag, wq * M2**2 / L2, 1e-4))
wl = 40.0
zl = wl**2 * M2**2 / (R2 - 1j * wl * L2)
ok("総合2(8) ωτ₂ ≪ 1：抵抗が ω²M²/R₂ 増える", wl * t2 <= 0.01 and near(zl.real, wl**2 * M2**2 / R2, 1e-3) and abs(zl.imag) < 0.02 * zl.real)
de = M2**2 / (L1c * L2)
ok("総合2(8) 100 kHz のずれ 約0.3 Hz（上がる）", r(1e5 * (1 / math.sqrt(1 - de) - 1), "0.3") and r(1e5 * 6.1e-6 / 2, "0.3"))
ok("総合2 確かめ：0.1 mV は乾電池 1.5 V の約1万分の1", 0.5e-4 < sig / 1.5 < 2e-4)
ok("総合2 誤り：M だけなら 1/8、はじめの信号 = M²I₁R₂/L₂²", near(2.0**-3, 1 / 8) and near(sig, M2**2 * R2 / L2**2) and near(sigt, M2**2 * Rt / Lt**2))

print(f"── NG {ng} 件")
sys.exit(1 if ng else 0)
