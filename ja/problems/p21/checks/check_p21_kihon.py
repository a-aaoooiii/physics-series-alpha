#!/usr/bin/env python3
"""問題集 第21巻「マクスウェル方程式の完成」基本1〜9 の検算（甲）。
問題文・解説・確かめ・よくある誤り・もう一歩・図の中の式と数値を、解説の式をなぞらない道筋
（SymPy の成分計算、乱数のベクトル、格子の上で場を進める計算、数値積分）で確かめる。
書式は第1巻と同じ（各行が OK か NG で始まる）。
使い方: python3 -B ja/problems/p21/checks/check_p21_kihon.py"""
import math
import random
from decimal import ROUND_HALF_UP, Decimal

import numpy as np
import sympy as sp
from scipy import integrate

random.seed(21)
rng = np.random.default_rng(21)
ok_all = True

# 問題文で与えた定数
MU0, EPS0, ME = 1.26e-6, 8.85e-12, 1.11e-17
# 実際の値（問題文の値で丸めが変わらないかを見る）
MU0x, EPS0x = 1.25663706e-6, 8.8541878e-12
Cx = 1 / math.sqrt(MU0x * EPS0x)


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, tol=1e-9):
    return abs(float(a) - float(b)) <= tol * max(abs(float(b)), 1e-300)


def shown(exact, text):
    """本文に書いた丸めた値 text が、丸める前の値 exact を同じけた数で四捨五入したものか"""
    v = Decimal(repr(float(exact)))
    return v.quantize(Decimal(text), rounding=ROUND_HALF_UP) == Decimal(text)


def zero(e):
    return sp.simplify(sp.expand(e)) == 0


def vzero(v):
    return all(zero(e) for e in v)


x, y, z, t = sp.symbols("x y z t", real=True)
X = (x, y, z)
q, Q, eps0, mu0, c, d, w, V, I = sp.symbols("q Q epsilon0 mu0 c d w V I", positive=True)


def grad(f):
    return sp.Matrix([sp.diff(f, u) for u in X])


def div(F):
    return sum(sp.diff(F[i], X[i]) for i in range(3))


def rot(F):
    return sp.Matrix([sp.diff(F[2], y) - sp.diff(F[1], z), sp.diff(F[0], z) - sp.diff(F[2], x), sp.diff(F[1], x) - sp.diff(F[0], y)])


def lap(f):
    return sum(sp.diff(f, u, 2) for u in X)


rv = sp.Matrix([x, y, z])
rr = sp.sqrt(x**2 + y**2 + z**2)

# ── 基本1　導線の途中にある金属球 ───────────────────────────
check("基本1(1) S3 を通る電流 5.0 − 5.0 + 5.0 = 5.0 mA", 5.0 - 5.0 + 5.0 == 5.0)
check("基本1(1) 右辺 S1・S3 は 6.3e-9 T·m、S2 は 2.5e-9 T·m（実際の μ0 でも同じ丸め）",
      all(shown(m * 5.0e-3, "6.3e-9") and shown(m * 2.0e-3, "2.5e-9") for m in (MU0, MU0x)))
check("基本1(2) 球の電荷は毎秒 5.0 − 2.0 = 3.0 mC 増える", close(5.0 - 2.0, 3.0))
# 点電荷の電場を仮定し、球を包む面を「C を縁とする円板 S1」と「残り S2」に分けて、立体角の数値積分で変位電流を出す
cosal = 0.8  # 円板が全体の 1/10 を占める：(1 − cosα)/2 = 0.1
frac = (1 - cosal) / 2
h1 = 1.0
R1 = h1 * math.tan(math.acos(cosal))
fl_disc = integrate.quad(lambda s_: h1 / (4 * math.pi * (s_**2 + h1**2) ** 1.5) * 2 * math.pi * s_, 0, R1)[0]
X1 = -3.0 * fl_disc
X2 = 3.0 * (1 - fl_disc)
check("基本1 確かめ S1 が全体の 1/10 なら X = −0.30 mA、S2 は 2.7 mA、差は 3.0 mA（円板の流束を数値積分）",
      close(fl_disc, frac, 1e-8) and shown(X1, "-0.30") and shown(X2, "2.7") and close(X2 - X1, 3.0))
check("基本1(3) 電流と変位電流の和 5.0 + X は、S1・S2・S3 で等しい", close(5.0 + X1, 2.0 + X2) and close(5.0 + X1, (5 - 5 + 5) + X1))
check("基本1 極限 右も 5.0 mA なら差は0、右が0なら S2 の電流は0で変位電流の差は 5.0 mA", 5.0 - 5.0 == 0 and 5.0 - 0 == 5.0)
check("基本1 誤り 3 × 5.0 = 15 mA なら右辺 1.9e-8 T·m（S1 の 6.3e-9 と違う）", shown(MU0 * 15e-3, "1.9e-8") and not close(15.0, 5.0))
check("基本1 誤り X = 0 と置いても、和が等しいという結論は変わらない", close(5.0 + 0, 2.0 + (0 + 3.0)) and abs(X1) > 0.1)
check("基本1 もう一歩 3.0 mA × 1.0 ms = 3.0 μC、半径 10 cm の球の電位 2.7e5 V",
      close(3.0e-3 * 1.0e-3, 3.0e-6) and shown(3.0e-6 / (4 * math.pi * EPS0 * 0.10), "2.7e5"))
# 図2 の S3：hobby 曲線の通る点で、導線（y = 0）を3回横切り、球（左端 x = 0.95）の手前にある
s3 = [(-1.9, 0.8), (-1.5, 0.35), (-1.35, 0), (-1.12, -0.32), (-0.9, 0), (-0.62, 0.38), (-0.32, 0), (-0.7, -0.62), (-1.9, -0.8)]
ys = [p[1] for p in s3 if p[1] != 0]
check("基本1 図2 S3 は導線を3回横切り、上から・下から・上からの順（右・左・右の向き）、球の手前にある",
      sum(1 for a_, b_ in zip(ys, ys[1:]) if a_ * b_ < 0) == 3 and ys[0] > 0 and max(p[0] for p in s3) < 0.95)

# ── 基本2　ふくらむ帯電球 ──────────────────────────────
a_t = sp.Function("a", positive=True)(t)
ad = sp.diff(a_t, t)
rho2 = Q / (sp.Rational(4, 3) * sp.pi * a_t**3)
vel = ad / a_t * rv
J2 = rho2 * vel
check("基本2(1) ρ = 3Q/(4πa³)、J = (3Q/(4πa⁴))(da/dt) r", zero(rho2 - 3 * Q / (4 * sp.pi * a_t**3)) and vzero(J2 - 3 * Q / (4 * sp.pi * a_t**4) * ad * rv))
check("基本2(1) ∂ρ/∂t = −(9Q/(4πa⁴)) da/dt、div J = +同じ量、div r = 3、和は0",
      zero(sp.diff(rho2, t) + 9 * Q / (4 * sp.pi * a_t**4) * ad) and zero(div(J2) - 9 * Q / (4 * sp.pi * a_t**4) * ad)
      and div(rv) == 3 and zero(sp.diff(rho2, t) + div(J2)))
E2in = Q * rv / (4 * sp.pi * eps0 * a_t**3)
check("基本2(2) 中の電場は div E = ρ/ε0、rot E = 0 を満たす", zero(div(E2in) - rho2 / eps0) and vzero(rot(E2in)))
check("基本2(2) ε0∂E/∂t = −J（右辺は0、B = 0 と合う）", vzero(eps0 * sp.diff(E2in, t) + J2))
check("基本2(2) J が0になるのは中心だけ（da/dt ≠ 0 のとき、|J| は r に比例）", zero((J2.T * J2)[0] - (3 * Q * ad / (4 * sp.pi * a_t**4)) ** 2 * (x**2 + y**2 + z**2)))
E2out = Q * rv / (4 * sp.pi * eps0 * rr**3)
check("基本2(3) 外の電場は a によらず時間で変わらない。div E = 0、rot E = 0", vzero(sp.diff(E2out, t)) and zero(div(E2out)) and vzero(rot(E2out)))
check("基本2(3) 表面 r = a で中と外の電場がつながる", zero((Q * a_t / (4 * sp.pi * eps0 * a_t**3)) - Q / (4 * sp.pi * eps0 * a_t**2)))
rs = sp.symbols("r_s", positive=True)
check("基本2 確かめ 半径 r の球面を出る電流 4πr²J = 中の電荷 Qr³/a³ の減る割合 (3Qr³/a⁴) da/dt",
      zero(4 * sp.pi * rs**2 * 3 * Q * rs * ad / (4 * sp.pi * a_t**4) + sp.diff(Q * rs**3 / a_t**3, t))
      and zero(3 * Q * rs**3 / a_t**4 * ad + sp.diff(Q * rs**3 / a_t**3, t)))
rm = sp.Function("r_m", positive=True)(t)
wr = (eps0 * sp.diff(Q * rm / (4 * sp.pi * eps0 * a_t**3), t)).subs(sp.diff(rm, t), rm * ad / a_t)
check("基本2 誤り r も動くとして微分すると、変位電流は J の −2/3 倍", zero(wr + sp.Rational(2, 3) * 3 * Q * ad * rm / (4 * sp.pi * a_t**4)))
E2sq = (E2in.T * E2in)[0]
check("基本2 もう一歩 S = 0 で、∂u/∂t = −J·E（減った分は、その場で電荷を押す仕事）", zero(sp.diff(eps0 * E2sq / 2, t) + (J2.T * E2in)[0]))
check("基本2 図1 半径 1.6 倍：中は r/1.6³、外は 1/r²、r = 1.6 で両方 1/1.6² = 0.39、r = 0.72 で 0.72 から 0.18 へ下がる",
      close(1.6 / 1.6**3, 1 / 1.6**2) and shown(1 / 1.6**2, "0.39") and 0.72 / 1.6**3 < 0.24 < 0.66 < 0.72)

# ── 基本3　変位電流の磁場をコイルでつかまえる ─────────────────
N3, Ac, E3, a3, s3_ = 100, 1.0e-4, 1.0e5, 0.10, 0.050
wS, tt, sS, me, E0s = sp.symbols("omega t_ s mu_eps E_0", positive=True)
Bsym = sp.simplify(me * sp.diff(sp.pi * sS**2 * E0s * sp.cos(wS * tt), tt) / (2 * sp.pi * sS))
check("基本3(1) B = −(1/2) μ0ε0 ω E0 s sin ωt", zero(Bsym + me * wS * E0s * sS / 2 * sp.sin(wS * tt)))
check("基本3(1) 電場がいちばん強い瞬間（ωt = 0、π）は B = 0、電場が0の瞬間（ωt = π/2）は |B| = μ0ε0ωE0s/2 で、これが B の最大", zero(Bsym.subs(tt, 0)) and zero(Bsym.subs(tt, sp.pi / wS)) and zero(sp.Abs(Bsym.subs(tt, sp.pi / (2 * wS))) - me * wS * E0s * sS / 2))
xs3, ys3 = sp.symbols("x_ y_", real=True)
Bc = sp.Matrix([-ys3, xs3, 0]) * (-me * wS * E0s / 2 * sp.sin(wS * tt))
curlz = sp.diff(Bc[1], xs3) - sp.diff(Bc[0], ys3)
check("基本3(1) 微分形でも確かめる：rot B の軸の成分 = μ0ε0 ∂E/∂t", zero(curlz - me * sp.diff(E0s * sp.cos(wS * tt), tt)))
check("基本3(2) 起電力 −N A dB/dt = N A μ0ε0 ω² E0 s/2 cos ωt", zero(-sp.diff(Bsym, tt) - me * wS**2 * E0s * sS / 2 * sp.cos(wS * tt)))
# 向き：法線が e_φ と角 θ のとき磁束は cosθ 倍。θ = 0（面が軸を含む）で最大、法線が軸の向きなら0
nn = rng.normal(size=(2000, 3))
nn /= np.linalg.norm(nn, axis=1)[:, None]
check("基本3(2) 法線の向きを乱数で変えても、磁束は法線 = e_φ のときより大きくならない。法線が軸の向きなら0",
      np.max(nn @ np.array([0, 1, 0])) <= 1 and np.dot([0, 0, 1], [0, 1, 0]) == 0)
sw = 0.02
avg = integrate.quad(lambda u: u, s3_ - sw / 2, s3_ + sw / 2)[0] / sw
check("基本3 仮定 B は s に比例するので、中心に対称なコイルの平均は中心の値と同じ", close(avg, s3_))
o6 = 2 * math.pi * 1.0e6
o50 = 2 * math.pi * 50
Id3 = EPS0 * o6 * E3 * math.pi * a3**2
B3 = ME * o6 * E3 * s3_ / 2
emf = lambda o, m=ME: N3 * Ac * m * o**2 * E3 * s3_ / 2  # noqa: E731
check("基本3(3) ω = 6.28e6 rad/s、πa² = 3.14e-2 m²、NA = 1.0e-2 m²", shown(o6, "6.28e6") and shown(math.pi * a3**2, "3.14e-2") and close(N3 * Ac, 1.0e-2))
check("基本3(3) 変位電流 0.17 A、磁場 1.7e-7 T（1.74e-7）、起電力 1.1e-2 V = 11 mV", shown(Id3, "0.17") and shown(B3, "1.7e-7") and shown(B3, "1.74e-7") and shown(emf(o6), "1.1e-2"))
check("基本3(3) 書いた途中の値で計算しても同じ：1.0e-2×6.28e6×1.74e-7 → 1.1e-2", shown(1.0e-2 * 6.28e6 * 1.74e-7, "1.1e-2"))
check("基本3(3) 50 Hz：ω = 314 rad/s、起電力 2.7e-11 V（314 を入れても、実際の定数でも同じ）",
      shown(o50, "314") and shown(emf(o50), "2.7e-11") and shown(emf(314), "2.7e-11") and shown(emf(o50, MU0x * EPS0x), "2.7e-11"))
check("基本3(3) ω の比 2.0e4、起電力の比 4.0e8", close(o6 / o50, 2.0e4) and close(emf(o6) / emf(o50), 4.0e8))
check("基本3 確かめ 2.0e-7×0.17×0.050/(0.10)² = 1.7e-7 T。μ0/(2π) = 2.0e-7", shown(2.0e-7 * 0.17 * 0.050 / 0.10**2, "1.7e-7") and shown(MU0x / (2 * math.pi), "2.0e-7") and shown(MU0x * Id3 * s3_ / (2 * math.pi * a3**2), "1.7e-7"))
Ez = sp.Function("E")(sS)
dE = sp.integrate(sp.diff(Bsym, tt), (sS, 0, sp.Symbol("a_", positive=True)))
check("基本3 仮定 電場の軸と縁の差の振幅は E0 の μ0ε0ω²a²/4 倍、1.0 MHz で 1.1e-6",
      zero(sp.Abs(dE.subs(tt, 0)) - me * wS**2 * E0s * sp.Symbol("a_", positive=True) ** 2 / 4) and shown(ME * o6**2 * a3**2 / 4, "1.1e-6"))
wB = MU0x * Id3 / (2 * math.pi * s3_)
check("基本3 誤り μ0I/(2πs) だと約 7e-7 T で、(a/s)² = 4 倍（書いた 0.17 A から計算しても同じ丸め）", shown(wB, "7e-7") and shown(2.0e-7 * 0.17 / 0.050, "7e-7") and close((a3 / s3_) ** 2, 4) and close(wB / (MU0x * Id3 * s3_ / (2 * math.pi * a3**2)), 4))
check("基本3 誤り 起電力を ω に比例とすると 50 Hz で 5.5e-7 V", shown(emf(o6) / 2.0e4, "5.5e-7"))
check("基本3 もう一歩 ωa = 1/√(μ0ε0) となる振動数は約 480 MHz", shown(1 / math.sqrt(ME) / a3 / (2 * math.pi) / 1e6 / 10, "48"))

# ── 基本4　電荷を消して、置き直す ─────────────────────────
Bf = sp.Matrix([sp.Function(k)(x, y, z, t) for k in ("B_x", "B_y", "B_z")])
Jf = sp.Matrix([sp.Function(k)(x, y, z, t) for k in ("J_x", "J_y", "J_z")])
rhof = sp.Function("rho")(x, y, z, t)
dEdt = rot(Bf) / (mu0 * eps0) - Jf / eps0
check("基本4(1) ∂g/∂t = −(1/ε0)(∂ρ/∂t + div J)", zero((div(dEdt) - sp.diff(rhof, t) / eps0 + (sp.diff(rhof, t) + div(Jf)) / eps0).doit()))

# 格子（イーの格子、周期境界）の上で、プログラムそのものを動かす。単位は ε0 = μ0 = 1、格子の幅1
n = 12
P4, Q4 = (3, 6, 6), (9, 6, 6)


def dp(F, ax):
    return np.roll(F, -1, axis=ax) - F


def dm(F, ax):
    return F - np.roll(F, 1, axis=ax)


def curl_E(E):
    return np.array([dp(E[2], 1) - dp(E[1], 2), dp(E[0], 2) - dp(E[2], 0), dp(E[1], 0) - dp(E[0], 1)])


def curl_B(B):
    return np.array([dm(B[2], 1) - dm(B[1], 2), dm(B[0], 2) - dm(B[2], 0), dm(B[1], 0) - dm(B[0], 1)])


def div_E(E):
    return sum(dm(E[k], k) for k in range(3))


def coulomb(pos):
    rho = np.full((n, n, n), -1.0 / n**3)  # 周期境界なので、一様な逆の電荷で合計を0にする
    rho[pos] += 1.0
    k = 2 * np.pi * np.fft.fftfreq(n)
    lam = sum(np.meshgrid(*(2 - 2 * np.cos(k),) * 3, indexing="ij"))
    lam[0, 0, 0] = 1
    ph = np.fft.fftn(rho) / lam
    ph[0, 0, 0] = 0
    ph = np.real(np.fft.ifftn(ph))
    return np.array([-dp(ph, a_) for a_ in range(3)])


def cube_flux(E, pos, m=1):
    sl = tuple(slice(p - m, p + m + 1) for p in pos)
    return div_E(E)[sl].sum() + (2 * m + 1) ** 3 / n**3  # 中の一様な逆の電荷の分をもどす


def run(E, steps, cur):
    E, B, dt = E.copy(), np.zeros_like(E), 0.4
    for s_ in range(steps):
        B -= dt * curl_E(E)
        J = np.zeros_like(E)
        i_ = cur(s_) / dt
        if i_:
            for xx in range(P4[0], Q4[0]):
                J[0][xx, 6, 6] = i_
        E += dt * (curl_B(B) - J)
    return E


Ep = coulomb(P4)
E_no = run(Ep, 200, lambda s_: 0.0)
check("基本4(2) 格子の計算：電流を入れないと、P の面の流束は q/ε0、Q の面は0のまま（%.6f、%.6f）" % (cube_flux(E_no, P4), cube_flux(E_no, Q4)),
      abs(cube_flux(E_no, P4) - 1) < 1e-9 and abs(cube_flux(E_no, Q4)) < 1e-9)
check("基本4(2) 格子の計算：場はまったく変わらず、P に電荷があるときの場のまま", np.max(np.abs(E_no - Ep)) < 1e-10)
E_cu = run(Ep, 200, lambda s_: 1.0 / 40 if s_ < 40 else 0.0)
check("基本4(3) 格子の計算：∫I dt = q の電流を流すと、P は0、Q は q/ε0（%.6f、%.6f）" % (cube_flux(E_cu, P4), cube_flux(E_cu, Q4)),
      abs(cube_flux(E_cu, P4)) < 1e-9 and abs(cube_flux(E_cu, Q4) - 1) < 1e-9)
E_fa = run(Ep, 200, lambda s_: 1.0 / 5 if s_ < 5 else 0.0)
check("基本4(3) 流す速さを変えても、流束は同じ", abs(cube_flux(E_fa, P4)) < 1e-9 and abs(cube_flux(E_fa, Q4) - 1) < 1e-9)
check("基本4 確かめ 1.0 nC で q/ε0 = 1.1e2 V·m、1.0 mA × 1.0 μs = 1.0 nC", shown(1.0e-9 / EPS0, "1.1e2") and close(1.0e-3 * 1.0e-6, 1.0e-9))
E_wr = run(Ep, 200, lambda s_: -1.0 / 40 if s_ < 40 else 0.0)
check("基本4 誤り 電流の符号を逆にして進めると、P の面は 2q/ε0 になる（%.6f）" % cube_flux(E_wr, P4), abs(cube_flux(E_wr, P4) - 2) < 1e-9)
check("基本4 もう一歩 1つめの式の発散：∂(div B)/∂t = 0", zero(div(-rot(sp.Matrix([sp.Function(k)(x, y, z, t) for k in ("E_x", "E_y", "E_z")]))).doit()))

# ── 基本5　箱の外の計器 ──────────────────────────────
dQ5 = EPS0 * (-2.26e8)
check("基本5(1) dQ/dt = −2.0e-3 C/s、2.0 mA が流れ出す", shown(dQ5, "-2.0e-3"))
sum5 = 1.26e-9 / MU0
Id5 = EPS0 * (-6.0e7)
I5 = sum5 - Id5
check("基本5(2) 和 1.0e-3 A、変位電流 −5.3e-4 A、電流 1.53 mA（1.5 mA）", shown(sum5, "1.0e-3") and shown(Id5, "-5.3e-4") and shown(I5 * 1e3, "1.53") and shown(I5 * 1e3, "1.5"))
check("基本5(2) 実際の定数でも、和 1.0 mA、電流 1.5 mA", shown(1.26e-9 / MU0x * 1e3, "1.0") and shown((1.26e-9 / MU0x + EPS0x * 6.0e7) * 1e3, "1.5"))
rest_I, rest_d = -dQ5 - I5, dQ5 - Id5
check("基本5 確かめ 残りの5面：電流 0.47 mA、変位電流 −1.47 mA、和 −1.0 mA。前の面と合わせて0",
      shown(rest_I * 1e3, "0.47") and shown(rest_d * 1e3, "-1.47") and shown((rest_I + rest_d) * 1e3, "-1.0") and abs(rest_I + rest_d + sum5) < 1e-12)
Iw = sum5 + Id5
check("基本5 誤り 符号を落とすと電流 0.47 mA、残りの面は 1.53 mA、和 0.06 mA（前の面の 1.0 mA と打ち消し合わない）",
      shown(Iw * 1e3, "0.47") and shown((-dQ5 - Iw) * 1e3, "1.53") and shown((-dQ5 - Iw + rest_d) * 1e3, "0.06"))


def face_loops(bottom_wrong=False):
    """6つの面の縁を、外から見て反時計回りにたどる辺の並び（各面は、外向きの法線と右手の関係）"""
    out = {}
    for ax in range(3):
        for side in (0, 1):
            o1, o2 = (ax + 1) % 3, (ax + 2) % 3
            sq = [(0, 0), (1, 0), (1, 1), (0, 1)]
            flip = side == 0
            if bottom_wrong and ax == 1 and side == 0:
                flip = False
            sq = sq[::-1] if flip else sq
            pts = []
            for u, v_ in sq:
                p = [0, 0, 0]
                p[ax], p[o1], p[o2] = side, u, v_
                pts.append(tuple(p))
            out[(ax, side)] = [(pts[k], pts[(k + 1) % 4]) for k in range(4)]
    return out


def tally(loops):
    cnt = {}
    for es in loops.values():
        for p_, q_ in es:
            key, sg = ((p_, q_), 1) if p_ < q_ else ((q_, p_), -1)
            cnt.setdefault(key, []).append(sg)
    return cnt


cn = tally(face_loops())
check("基本5(3) 12本の辺が、となり合う2つの面で、逆向きに1回ずつたどられる", len(cn) == 12 and all(sorted(v_) == [-1, 1] for v_ in cn.values()))
normal_ok = True
for (ax, side), es in face_loops().items():
    p0, p1, p2 = np.array(es[0][0]), np.array(es[0][1]), np.array(es[1][1])
    nrm = np.cross(p1 - p0, p2 - p1)
    normal_ok &= nrm[ax] == (1 if side else -1)
check("基本5(3) たどる向きは、どの面でも外向きの法線と右手の関係", normal_ok)
fl = face_loops()
# 図の座標（x：右、y：上、z：手前が正）。前の面 = (z, 1)、上の面 = (y, 1)
top_front = ((0, 1, 1), (1, 1, 1))
check("基本5(3) 図2 前と上に共通の辺：前の面は左へ、上の面は右へたどる", (top_front[1], top_front[0]) in fl[(2, 1)] and top_front in fl[(1, 1)])
cw = tally(face_loops(bottom_wrong=True))
check("基本5 誤り 下の面も真上から見て反時計回りにすると、下の面の4本の辺で打ち消し合わない", sum(1 for v_ in cw.values() if abs(sum(v_)) == 2) == 4)

# ── 基本6　エネルギーの地図 ─────────────────────────────
up, right, out_ = np.array([0, 1, 0]), np.array([1, 0, 0]), np.array([0, 0, 1])
Ed = -up


def sheet_B(cur_dir, side):
    """面電流の片側の磁場の向き。細い直線電流をたくさん並べて足し、向きを出す"""
    tot = np.zeros(3)
    for zw in np.linspace(-50, 50, 2001):
        rvec = side * 0.5 * up - zw * out_
        tot += np.cross(cur_dir, rvec) / (rvec @ rvec)
    return tot / np.linalg.norm(tot)


Bu, Bl = sheet_B(right, -1), sheet_B(-right, +1)
check("基本6(1) 帯のあいだの磁場は、上の帯の分も下の帯の分も紙面の表から裏（直線電流を並べて足した向き）", np.allclose(Bu, -out_) and np.allclose(Bl, -out_))
check("基本6(1) 帯の外（上の帯の上側）では2つが打ち消し合う", np.allclose(sheet_B(right, +1) + sheet_B(-right, +1), 0))
check("基本6(1) E（下）× B（表から裏）は右（抵抗のほう）", np.allclose(np.cross(Ed, -out_), right))
Kk = I / w
Bmid = mu0 * Kk / 2 + mu0 * Kk / 2
S6 = (V / d) * Bmid / mu0
check("基本6(1) B = μ0I/w、S = VI/(wd)、断面 wd をかけると VI", zero(Bmid - mu0 * I / w) and zero(S6 - V * I / (w * d)) and zero(S6 * w * d - V * I))
dl = sp.symbols("delta", positive=True)
JE = I / (w * dl) * V / d * w * d * dl
check("基本6(2) 板の J·E の体積積分の大きさは VI。電池：−VI → 出ていく VI、抵抗：+VI → 出ていく −VI、帯：0", zero(JE - V * I) and np.dot(-up, Ed) > 0 and np.dot(up, Ed) < 0)
check("基本6(3) E と B を両方逆にしても S は同じ", np.allclose(np.cross(-Ed, out_), np.cross(Ed, -out_)))
th = np.linspace(0, 2 * np.pi, 20001)[:-1]
check("基本6(3) 交流：抵抗では V(t)I(t) が負にならない", np.min(np.cos(th) * np.cos(th)) >= 0)
check("基本6 もう一歩 コイル・コンデンサーでは V(t)I(t) が負になる時間があり、1周期の平均は0", np.min(np.cos(th) * np.sin(th)) < 0 and abs(np.mean(np.cos(th) * np.sin(th))) < 1e-12)
E6, B6 = 6.0 / 1.0e-3, MU0 * 0.50 / 0.050
check("基本6 確かめ E = 6.0e3 V/m、B ≈ 1.3e-5 T、S = 6.0e4 W/m²、断面 5.0e-5 m² で 3.0 W",
      close(E6, 6.0e3) and shown(B6, "1.3e-5") and close(E6 * B6 / MU0, 6.0e4) and close(0.050 * 1.0e-3, 5.0e-5) and close(E6 * B6 / MU0 * 5.0e-5, 3.0) and close(6.0 * 0.50, 3.0))
check("基本6 誤り 1枚の磁場だけだと VI/2", zero((V / d) * (mu0 * I / (2 * w)) / mu0 * w * d - V * I / 2))

# ── 基本7　磁場の力の作用反作用 ───────────────────────────


def forces(v1, v2, rh, wrong=False):
    """k = μ0 q1 q2/(4πr²) を1とした、電荷1と2が磁場から受ける力"""
    B1 = np.cross(v1, rh)
    B2 = np.cross(v2, rh if wrong else -rh)
    return np.cross(v1, B2), np.cross(v2, B1)


good = True
for _ in range(300):
    v1, v2, rh = rng.normal(size=3), rng.normal(size=3), rng.normal(size=3)
    rh /= np.linalg.norm(rh)
    f1, f2 = forces(v1, v2, rh)
    good &= np.allclose(f1 + f2, np.cross(rh, np.cross(v1, v2)))
    good &= np.allclose(f2, v1 * (v2 @ rh) - rh * (v1 @ v2)) and np.allclose(f1, -(v2 * (v1 @ rh) - rh * (v1 @ v2)))
check("基本7(1) F1 + F2 = r̂ × (v1 × v2)、途中の展開も（乱数のベクトル300組）", good)
ez_ = np.array([0, 0, 1])
conf = {"a": (right, right, up), "b": (right, up, right), "c": (right, -out_, up), "d": (right, right, right)}
res = {k_: forces(*(np.array(v_, float) for v_ in cf)) for k_, cf in conf.items()}
check("基本7(2) 4つの配置：(b) だけ和が0でない", all(np.allclose(sum(res[k_]), 0) for k_ in "acd") and not np.allclose(sum(res["b"]), 0))
check("基本7(2) (a) は等しく逆向き（1は上へ、2は下へ）、(c) と (d) はそれぞれ0", np.allclose(res["a"][0], up) and np.allclose(res["a"][1], -up) and all(np.allclose(f_, 0) for k_ in "cd" for f_ in res[k_]))
check("基本7(3) (b)：電荷1は下向きに k v1 v2、電荷2は0。和は下向き", np.allclose(res["b"][0], -up) and np.allclose(res["b"][1], 0))
good = True
for _ in range(300):
    v1, v2 = rng.normal(size=3), rng.normal(size=3)
    rh = np.cross(v1, v2)
    rh /= np.linalg.norm(rh)
    good &= np.allclose(sum(forces(v1, v2, rh)), 0) and np.allclose(sum(forces(v1, -2.5 * v1, v2 / np.linalg.norm(v2))), 0)
    rq = rng.normal(size=3)
    rq /= np.linalg.norm(rq)
    good &= np.linalg.norm(sum(forces(v1, v2, rq))) > 1e-6
check("基本7(2) 2つの場合（平行・逆向き／r̂ が両方に垂直）で0、ほかの乱数の配置では0でない", good)
f1, f2 = forces(np.array([1., 1, 0]), np.array([0., 1, 0]), np.array([1., 0, 0]))
check("基本7 確かめ 斜めの場合 F1 = (1,−1,0)、F2 = (−1,0,0)、和 (0,−1,0)", np.allclose(f1, [1, -1, 0]) and np.allclose(f2, [-1, 0, 0]) and np.allclose(np.cross([1, 0, 0], np.cross([1, 1, 0], [0, 1, 0])), [0, -1, 0]))
check("基本7 確かめ クーロン力との比 μ0ε0 v1v2 = v1v2/c²", close(MU0x * EPS0x, 1 / Cx**2))
fw = forces(right.astype(float), right.astype(float), up.astype(float), wrong=True)
check("基本7 誤り B2 の符号を落とすと、(a) で2つの力がどちらも下向き", np.allclose(fw[0], -up) and np.allclose(fw[1], -up))
# 場の運動量（ゆっくり動く2つの電荷。クーロンゲージの A から q1 A2 + q2 A1 = (K/r)[v1 + v2 + r̂(r̂·(v1+v2))]、K = μ0q1q2/(8π)）を、
# 2つの電荷を実際に動かして数値で微分する。k = 2K/r² = 1 となるように K = 1/2、r = 1


def Pf(r1, r2, v1, v2):
    R_ = r2 - r1
    rl = np.linalg.norm(R_)
    rh_ = R_ / rl
    s_ = v1 + v2
    return 0.5 / rl * (s_ + rh_ * (rh_ @ s_))


v1, v2, hh = right * 0.7, up * 1.3, 1e-5
dPf = (Pf(v1 * hh, right + v2 * hh, v1, v2) - Pf(-v1 * hh, right - v2 * hh, v1, v2)) / (2 * hh)
check("基本7(3) 場の運動量は、v2 の向きに k v1 v2 の割合で変わる（場の運動量を数値で微分。結ぶ線に垂直な成分）", close(dPf[1], 0.7 * 1.3, 1e-6))


# もう一歩：一定の速度で動く電荷の正確な電場は、いまの位置からの直線の向きで、大きさがクーロンの (1−β²)/(1−β² sin²θ)^{3/2} 倍
def Efac(b_, sin2):
    return (1 - b_**2) / (1 - b_**2 * sin2) ** 1.5


beta_v = 1e-3
corr2 = right * (Efac(0.7 * beta_v, 0) - 1)      # 電荷1（結ぶ線の向きに動く）が電荷2にする力のずれ
corr1 = -right * (Efac(1.3 * beta_v, 1) - 1)     # 電荷2（垂直に動く）が電荷1にする力のずれ
sumE = (corr1 + corr2) / beta_v**2
check("基本7 もう一歩 電場のずれの力は v²/c² の割合で、結ぶ線の向き。場の運動量の、線の向きの変化もこれと合う",
      abs(sumE[1]) < 1e-12 and close(-sumE[0], dPf[0], 1e-4) and 0.1 < abs(sumE[0]) / (0.7 * 1.3) < 10)

# ── 基本8　止まった電荷を φ = 0 で書く ──────────────────────
E8 = q * rv / (4 * sp.pi * eps0 * rr**3)
A8 = -q * t / (4 * sp.pi * eps0 * rr**3) * rv
check("基本8(1) A = −qt r̂/(4πε0r²)：−∂A/∂t = E、rot A = 0、t = 0 で0", vzero(-sp.diff(A8, t) - E8) and vzero(rot(A8)) and vzero(A8.subs(t, 0)))
check("基本8(1) A = ∇(qt/(4πε0r))、∇(1/r) = −r̂/r²", vzero(grad(q * t / (4 * sp.pi * eps0 * rr)) - A8) and vzero(grad(1 / rr) + rv / rr**3))
chi8, ph8 = q * t / (4 * sp.pi * eps0 * rr), q / (4 * sp.pi * eps0 * rr)
check("基本8(2) χ = qt/(4πε0r) で φ' = 0、A' = A", zero(ph8 - sp.diff(chi8, t)) and vzero(grad(chi8) - A8))


def flux_unit(center, rad, m=4000):
    """r̂/r² の流束を、中心 center・半径 rad の球面で数値積分（ずらした球面）"""
    u_, wu = np.polynomial.legendre.leggauss(200)
    ph_ = np.linspace(0, 2 * np.pi, 400, endpoint=False)
    U, PH = np.meshgrid(u_, ph_, indexing="ij")
    st = np.sqrt(1 - U**2)
    nv = np.stack([st * np.cos(PH), st * np.sin(PH), U])
    pt = np.array(center)[:, None, None] + rad * nv
    r3 = np.sum(pt**2, axis=0) ** 1.5
    return float(np.sum(np.sum(pt * nv, axis=0) / r3 * wu[:, None]) * rad**2 * 2 * np.pi / 400)


check("基本8(3) r̂/r² の流束は、原点を囲む面なら中心をずらしても 4π、囲まない面なら0（A の流束は −qt/ε0 か0）",
      close(flux_unit([0.3, 0.2, 0.4], 1.0), 4 * math.pi, 1e-8) and abs(flux_unit([2.0, 0, 0.5], 1.0)) < 1e-8)
check("基本8(3) 球面での流束 −qt/ε0、変わる割合 −q/ε0", zero(-q * t / (4 * sp.pi * eps0 * rs**2) * 4 * sp.pi * rs**2 + q * t / eps0) and zero(sp.diff(-q * t / eps0, t) + q / eps0))
check("基本8(3) r > 0 では div A = 0", zero(div(A8)))
check("基本8 別の確かめ アンペール-マクスウェルの法則（r > 0）：rot B = 0、∂E/∂t = 0。ポテンシャルの2つめの式も0",
      vzero(sp.diff(E8, t)) and vzero(sp.Matrix([lap(A8[k_]) for k_ in range(3)]) - sp.diff(A8, t, 2) / c**2 - grad(div(A8))))
Aw = grad(-chi8)
check("基本8 誤り χ の符号を逆にすると、φ' = φ + ∂χ/∂t = 0 で A' は外向き、電場は電荷に向かう向き", zero(ph8 + sp.diff(-chi8, t)) and vzero(-sp.diff(Aw, t) + E8))
phg = sp.Function("phi")(x, y, z, t)
chg = sp.Function("chi")(x, y, z, t)
check("基本8 もう一歩 ∂χ/∂t = φ なら φ' = 0", zero((phg - sp.diff(chg, t)).subs(sp.diff(chg, t), phg)))
# 時刻0に磁場がある場の例で：移った A' は、A(0) − ∫E dt。−∫E dt だけだと、磁場が B(0) の分だけ合わない
tau8, ph8g, A8g = sp.symbols("tau", real=True), x * y * t**2 + z * t, sp.Matrix([y * t + z, x * t**2 - z, x * y])
E8g = -grad(ph8g) - sp.diff(A8g, t)
A8n = A8g + grad(sp.integrate(ph8g.subs(t, tau8), (tau8, 0, t)))
mE8 = -E8g.subs(t, tau8).applyfunc(lambda e_: sp.integrate(e_, (tau8, 0, t)))
check("基本8 もう一歩 移った A' = A(0) − ∫E dt。−∫E dt だけの回転は B(t) − B(0) で、磁場が合わない",
      vzero(A8n - A8g.subs(t, 0) - mE8) and vzero(rot(A8n) - rot(A8g)) and vzero(rot(mE8) - rot(A8g) + rot(A8g).subs(t, 0)) and not vzero(rot(mE8) - rot(A8g)))

# ── 基本9　ポテンシャルの名札 ────────────────────────────
E0, kap, bet = sp.symbols("E_0 kappa beta", real=True, nonzero=True)
P9 = {"a": (-E0 * z / 2, -E0 * t / 2), "b": (-E0 * z, bet * z), "c": (-E0 * z + kap * t, -kap * z / c**2), "d": (-E0 * z + kap * t, sp.Integer(0)), "e": (-E0 * z, -E0 * t)}
fld, cou, lor = {}, {}, {}
for k_, (ph, az) in P9.items():
    Av = sp.Matrix([0, 0, az])
    fld[k_] = (-grad(ph) - sp.diff(Av, t), rot(Av))
    cou[k_] = sp.simplify(div(Av))
    lor[k_] = sp.simplify(div(Av) + sp.diff(ph, t) / c**2)
check("基本9(1) (a)〜(d) は E = (0,0,E0)、(e) は 2E0。磁場はすべて0",
      all(vzero(fld[k_][0] - sp.Matrix([0, 0, E0])) for k_ in "abcd") and vzero(fld["e"][0] - sp.Matrix([0, 0, 2 * E0])) and all(vzero(fld[k_][1]) for k_ in "abcde"))
check("基本9(2) div A：0、β、−κ/c²、0", [zero(cou[k_] - v_) for k_, v_ in zip("abcd", (0, bet, -kap / c**2, 0))] == [True] * 4)
check("基本9(2) div A + (1/c²)∂φ/∂t：0、β、0、κ/c²", [zero(lor[k_] - v_) for k_, v_ in zip("abcd", (0, bet, 0, kap / c**2))] == [True] * 4)
chi9 = {"b": E0 * z * t / 2 + bet * z**2 / 2, "c": E0 * z * t / 2 - kap * t**2 / 2 - kap * z**2 / (2 * c**2), "d": E0 * z * t / 2 - kap * t**2 / 2}
check("基本9(3) χ で (a) から (b)・(c)・(d) へ移る", all(zero(P9["a"][0] - sp.diff(ch, t) - P9[k_][0]) and zero(P9["a"][1] + sp.diff(ch, z) - P9[k_][1]) for k_, ch in chi9.items()))
wop = {k_: sp.simplify(lap(ch) - sp.diff(ch, t, 2) / c**2) for k_, ch in chi9.items()}
check("基本9(3) ∇²χ：β、−κ/c²、0。∇²χ − (1/c²)∂²χ/∂t²：β、0、κ/c²。どちらも (2) の表の値と同じ",
      all(zero(lap(chi9[k_]) - cou[k_]) and zero(wop[k_] - lor[k_]) for k_ in "bcd") and zero(wop["c"]) and zero(lap(chi9["d"])))
check("基本9(3) ∂χ/∂z = A'z + E0t/2、∂χ/∂t = −E0z/2 − φ'", all(zero(sp.diff(ch, z) - P9[k_][1] - E0 * t / 2) and zero(sp.diff(ch, t) + E0 * z / 2 + P9[k_][0]) for k_, ch in chi9.items()))
check("基本9 極限 κ → 0、β → 0 で (b)(c)(d) は φ = −E0z、A = 0", all(zero(P9[k_][0].subs(kap, 0) + E0 * z) and zero(sp.sympify(P9[k_][1]).subs({kap: 0, bet: 0})) for k_ in "bcd"))
az_e, ph_e = P9["e"][1], P9["e"][0]
gz, gt = az_e + E0 * t / 2, -E0 * z / 2 - ph_e
check("基本9 別の確かめ (a) から (e)：∂χ/∂z = −E0t/2、∂χ/∂t = E0z/2 で、混合の微分が −E0/2 と E0/2 と食い違う（χ がない）",
      zero(gz + E0 * t / 2) and zero(gt - E0 * z / 2) and zero(sp.diff(gz, t) + E0 / 2) and zero(sp.diff(gt, z) - E0 / 2))
check("基本9 誤り −∇φ だけだと (a) は E0/2、(b)〜(e) は E0", [zero(-sp.diff(P9[k_][0], z) - v_) for k_, v_ in zip("abcde", (E0 / 2, E0, E0, E0, E0))] == [True] * 5)
chw = {k_: chi9[k_] + kap * t**2 / 2 for k_ in "cd"}
check("基本9 誤り −κt²/2 を落とすと φ' = −E0z になる", all(zero(P9["a"][0] - sp.diff(ch, t) + E0 * z) for ch in chw.values()))

print("── すべて OK" if ok_all else "── NG があります")
raise SystemExit(0 if ok_all else 1)
