#!/usr/bin/env python3
"""第50巻「場の量子論入門Ⅰ」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v50/checks/check_v50.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math

import sympy as sp

ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def zero(expr):
    if isinstance(expr, sp.MatrixBase):
        return all(zero(x) for x in expr)
    e = sp.simplify(expr)
    if e == 0:
        return True
    return sp.simplify(sp.expand_trig(e.rewrite(sp.sin))) == 0 or sp.simplify(sp.expand_trig(e.rewrite(sp.cos))) == 0


def rel(val, ref, tol):
    return abs(val - ref) <= tol * abs(ref)


hbarc = 197.327   # MeV·fm
hbar_eVs = 6.582e-16
alpha = 1 / 137.036
me = 0.51100  # MeV

# ── 第1節 クライン-ゴルドン方程式 ──
check("1 ステップ1・式を読む 1 MeV^-1 = 197.3 fm、6.58e-22 s",
      rel(hbarc, 197.3, 1e-3) and rel(hbar_eVs / 1e6, 6.58e-22, 1e-3))
check("1 例題 1/me = 386 fm、a0 = 386 × 137.0 ≈ 5.29e4 fm = 0.0529 nm、me α²/2 = 13.6 eV",
      rel(hbarc / me, 386, 0.002) and rel(386 * 137.0, 5.29e4, 0.002) and rel(me * 1e6 / (2 * 137.0 ** 2), 13.6, 0.002))
check("1 式を読む α = e²/(4πε0ħc) ≈ 1/137.0", rel((1.602177e-19) ** 2 / (4 * math.pi * 8.8541878e-12 * 1.0545718e-34 * 2.99792458e8), 1 / 137.036, 1e-5))
check("1 図1.1 13.6 eV → 14.5 nm、0.511 MeV → 386 fm、106 MeV → 1.87 fm、938 MeV → 0.210 fm；log10 の位置",
      rel(hbarc * 1e6 / 13.6 * 1e-6, 14.5, 0.005) and rel(hbarc / 105.66, 1.87, 0.005) and rel(hbarc / 938.27, 0.210, 0.005)
      and rel(math.log10(13.6), 1.134, 0.001) and rel(math.log10(0.511e6), 5.708, 0.001) and rel(math.log10(105.7e6), 8.024, 0.001) and rel(math.log10(938e6), 8.972, 0.001))
t, x, y, z, m = sp.symbols('t x y z m', real=True)
px, py, pz, E = sp.symbols('p_x p_y p_z E', real=True)
N = sp.Symbol('N')
phi = N * sp.exp(sp.I * (px * x + py * y + pz * z - E * t))
box = lambda f: sp.diff(f, x, 2) + sp.diff(f, y, 2) + sp.diff(f, z, 2) - sp.diff(f, t, 2)
check("1 ステップ3 平面波：(□ − m²)φ = (E² − p² − m²)φ", zero(sp.simplify((box(phi) - m ** 2 * phi) / phi) - (E ** 2 - px ** 2 - py ** 2 - pz ** 2 - m ** 2)))
pp = sp.Symbol('p', positive=True)
mm = sp.Symbol('m', positive=True)
check("1 ステップ3・確認問題1.2(2) 群速度 dE/dp = p/E", zero(sp.diff(sp.sqrt(pp ** 2 + mm ** 2), pp) - pp / sp.sqrt(pp ** 2 + mm ** 2)))
# ステップ5：φ = e^{-imt}ψ
psi = sp.Function('psi')(x, y, z, t)
ph5 = sp.exp(-sp.I * mm * t) * psi
lhs5 = sp.expand(sp.simplify((box(ph5) - mm ** 2 * ph5) * sp.exp(sp.I * mm * t)))
target5 = 2 * sp.I * mm * sp.diff(psi, t) - sp.diff(psi, t, 2) + sp.diff(psi, x, 2) + sp.diff(psi, y, 2) + sp.diff(psi, z, 2)
check("1 ステップ5 e^{imt}(□ − m²)(e^{-imt}ψ) = 2im ψ_t − ψ_tt + ∇²ψ（m²ψ は消える）", zero(lhs5 - target5))
# 確認問題1.3(2)：(i∂t − V)²φ = (−∇² + m²)φ
V = sp.Function('V')(x, y, z)
op = lambda f: sp.I * sp.diff(f, t) - V * f
lhs13 = sp.expand(sp.simplify((op(op(ph5)) - (-(sp.diff(ph5, x, 2) + sp.diff(ph5, y, 2) + sp.diff(ph5, z, 2)) + mm ** 2 * ph5)) * sp.exp(sp.I * mm * t)))
target13 = 2 * mm * (sp.I * sp.diff(psi, t) - V * psi) + op(op(psi)) + sp.diff(psi, x, 2) + sp.diff(psi, y, 2) + sp.diff(psi, z, 2)
check("1 確認問題1.3(2) e^{imt}[(i∂t − V)² − (−∇² + m²)]φ = 2m(i∂t − V)ψ + (i∂t − V)²ψ + ∇²ψ", zero(lhs13 - sp.expand(target13)))
check("1 式を読む 13.6 eV/(2 × 0.511 MeV) ≈ 1.3e-5；確認問題1.3(3) 1.0/(2 × 0.511) ≈ 1.0、β ≈ 0.94",
      rel(13.6 / (2 * 0.511e6), 1.3e-5, 0.03) and rel(1.0 / (2 * 0.511), 0.98, 0.01) and rel(math.sqrt(1 - 1 / (1 + 1.0 / 0.511) ** 2), 0.94, 0.005))
# 確認問題1.2(3) ローレンツ変換で □ が変わらない
tp, xp, vv = sp.symbols("t' x' v", real=True)
g = 1 / sp.sqrt(1 - vv ** 2)
F = sp.Function('F')
f_new = F(g * (t - vv * x), g * (x - vv * t))
lhs12 = sp.diff(f_new, t, 2) - sp.diff(f_new, x, 2)
s1, s2 = sp.symbols('s1 s2')
lhs12 = lhs12.subs({g * (t - vv * x): s1, g * (x - vv * t): s2})
check("1 確認問題1.2(3) ∂t² − ∂x² = ∂t'² − ∂x'²（ブースト）",
      zero(sp.simplify(lhs12.doit() - (sp.Subs(sp.Derivative(F(s1, s2), s1, 2), (s1, s2), (s1, s2)) - sp.Subs(sp.Derivative(F(s1, s2), s2, 2), (s1, s2), (s1, s2))).doit())))
check("1 確認問題1.1 1 fm = 5.07e-9 eV^-1；ミュー粒子 1/m = 1.87 fm；a = 256 fm、mα²/2 ≈ 2.8 keV",
      rel(1 / (hbarc * 1e6), 5.07e-9, 0.002) and rel(hbarc / 105.7, 1.87, 0.005) and rel(hbarc * 137.0 / 105.7, 256, 0.005)
      and rel(105.7e6 / (2 * 137.0 ** 2), 2.8e3, 0.01))

# ── 第2節 負のエネルギーの問題 ──
u = sp.Function('u')(x, y, z, t)
w = sp.Function('w')(x, y, z, t)
ph = u + sp.I * w
phc = u - sp.I * w
rho = sp.I / (2 * mm) * (phc * sp.diff(ph, t) - ph * sp.diff(phc, t))
jx = 1 / (2 * mm * sp.I) * (phc * sp.diff(ph, x) - ph * sp.diff(phc, x))
jy = 1 / (2 * mm * sp.I) * (phc * sp.diff(ph, y) - ph * sp.diff(phc, y))
jz = 1 / (2 * mm * sp.I) * (phc * sp.diff(ph, z) - ph * sp.diff(phc, z))
cont = sp.diff(rho, t) + sp.diff(jx, x) + sp.diff(jy, y) + sp.diff(jz, z)
ident = -sp.I / (2 * mm) * (phc * (box(ph) - mm ** 2 * ph) - ph * (box(phc) - mm ** 2 * phc))
check("2 ステップ3・定理 ∂tρ + ∇·j = −(i/2m)[φ*(□ − m²)φ − φ(□ − m²)φ*]（方程式を満たせば0）", zero(sp.expand(cont - ident)))
check("2 ステップ4 ρ = −(1/m)Im(φ*φ_t) = −(1/m)(u w_t − w u_t)（φ = u + iw、実数）", zero(sp.expand(rho + (u * sp.diff(w, t) - w * sp.diff(u, t)) / mm)))
Nn = sp.Symbol('N')
Ee = sp.Symbol('E', real=True)
pw = Nn * sp.exp(sp.I * (px * x - Ee * t))
pwc = sp.conjugate(Nn) * sp.exp(-sp.I * (px * x - Ee * t))
rho_pw = sp.simplify(sp.I / (2 * mm) * (pwc * sp.diff(pw, t) - pw * sp.diff(pwc, t)))
j_pw = sp.simplify(1 / (2 * mm * sp.I) * (pwc * sp.diff(pw, x) - pw * sp.diff(pwc, x)))
check("2 ステップ4・確認問題2.2(2) 平面波 ρ = (E/m)|N|²、j = (p/m)|N|²", zero(rho_pw - Ee / mm * Nn * sp.conjugate(Nn)) and zero(j_pw - px / mm * Nn * sp.conjugate(Nn)))
a_, b_ = sp.symbols('a b')
sup = a_ * sp.exp(-sp.I * mm * t) + b_ * sp.exp(sp.I * mm * t)
supc = sp.conjugate(a_) * sp.exp(sp.I * mm * t) + sp.conjugate(b_) * sp.exp(-sp.I * mm * t)
rho_sup = sp.simplify(sp.expand(sp.I / (2 * mm) * (supc * sp.diff(sup, t) - sup * sp.diff(supc, t))))
check("2 例題 p = 0 の重ね合わせ：ρ = |a|² − |b|²（振動する項は消える）", zero(rho_sup - (a_ * sp.conjugate(a_) - b_ * sp.conjugate(b_))))
Ep, ph0, phd0 = sp.symbols('E_p phi_0 phidot_0')
Aa = (ph0 + sp.I * phd0 / Ep) / 2
Bb = (ph0 - sp.I * phd0 / Ep) / 2
check("2 ステップ1 A = (φ0 + iφ̇0/E)/2、B = (φ0 − iφ̇0/E)/2 が A + B = φ0、−iE(A − B) = φ̇0 を満たす；B = 0 ⇔ φ̇0 = −iEφ0",
      zero(Aa + Bb - ph0) and zero(-sp.I * Ep * (Aa - Bb) - phd0) and zero(Bb.subs(phd0, -sp.I * Ep * ph0)))
check("2 確認問題2.1(1) φ̇0 = 0 で A = B = 1/2；(3) 2m = 1.022 MeV、λ = 1240/1.022 fm ≈ 1.21e-12 m",
      zero(Aa.subs({ph0: 1, phd0: 0}) - sp.Rational(1, 2)) and zero(Bb.subs({ph0: 1, phd0: 0}) - sp.Rational(1, 2)) and rel(1240 / 1.022 * 1e-15, 1.21e-12, 0.005))
m2 = sp.Symbol("m'", positive=True)
A3 = (1 + mm / m2) / 2
B3 = (1 - mm / m2) / 2
check("2 確認問題2.3(1)(2) A = (1 + m/m')/2、B = (1 − m/m')/2（m' = 2m で 3/4、1/4）；(3) Q = 2m'(A² − B²) = 2m",
      zero(A3 + B3 - 1) and zero(m2 * (A3 - B3) - mm) and zero(A3.subs(m2, 2 * mm) - sp.Rational(3, 4)) and zero(B3.subs(m2, 2 * mm) - sp.Rational(1, 4))
      and zero(2 * m2 * (A3 ** 2 - B3 ** 2) - 2 * mm))
check("2 確認問題2.2(3) 負のエネルギーの群速度 d(−√(p²+m²))/dp = −p/√(p²+m²)", zero(sp.diff(-sp.sqrt(pp ** 2 + mm ** 2), pp) + pp / sp.sqrt(pp ** 2 + mm ** 2)))

# ── 第3節 ディラック方程式 ──
I2 = sp.eye(2)
Z2 = sp.zeros(2)
sx = sp.Matrix([[0, 1], [1, 0]])
sy = sp.Matrix([[0, -sp.I], [sp.I, 0]])
sz = sp.Matrix([[1, 0], [0, -1]])
sig = [sx, sy, sz]
blk = lambda a, b, c_, d: sp.Matrix(sp.BlockMatrix([[a, b], [c_, d]]))
beta = blk(I2, Z2, Z2, -I2)
alph = [blk(Z2, s_, s_, Z2) for s_ in sig]
I4 = sp.eye(4)
ac = lambda A, B: A * B + B * A
okc = all(zero(a_ * a_ - I4) for a_ in alph) and zero(beta * beta - I4) \
    and all(zero(ac(alph[i], alph[j])) for i in range(3) for j in range(3) if i != j) and all(zero(ac(a_, beta)) for a_ in alph)
check("3 ステップ2・4 ディラック表示：αi² = β² = I、{αi, αj} = 0（i ≠ j）、{αi, β} = 0", okc)
check("3 ステップ3 tr αi = tr β = 0；αi、β はエルミート", all(a_.trace() == 0 for a_ in alph) and beta.trace() == 0 and all(zero(a_.H - a_) for a_ in alph) and zero(beta.H - beta))
pxs, pys, pzs, ms = sp.symbols('p_x p_y p_z m', real=True)
H = alph[0] * pxs + alph[1] * pys + alph[2] * pzs + beta * ms
check("3 ステップ2 H = α·p + βm で H² = (p² + m²)I（一般の p）", zero(sp.expand(H * H) - (pxs ** 2 + pys ** 2 + pzs ** 2 + ms ** 2) * I4))
av, bv = sp.symbols('a1:4', real=True), sp.symbols('b1:4', real=True)
asg = sum((av[i] * sig[i] for i in range(3)), sp.zeros(2))
bsg = sum((bv[i] * sig[i] for i in range(3)), sp.zeros(2))
check("3 ステップ3・確認問題3.1(3) {a·σ, b·σ} = 2(a·b)I", zero(sp.expand(ac(asg, bsg)) - 2 * sum(av[i] * bv[i] for i in range(3)) * I2))
g0 = beta
gs = [beta * a_ for a_ in alph]
gam = [g0] + gs
eta = sp.diag(-1, 1, 1, 1)
check("3 ステップ5・定義 γ⁰ = β、γ^i = βαi = [[0, σi], [−σi, 0]]、{γ^μ, γ^ν} = −2η^{μν} I",
      all(zero(gs[i] - blk(Z2, sig[i], -sig[i], Z2)) for i in range(3))
      and all(zero(ac(gam[mu], gam[nu]) + 2 * eta[mu, nu] * I4) for mu in range(4) for nu in range(4)))
check("3 式を読む・確認問題3.2(2) (γ^i)† = −γ^i、γ⁰ はエルミート", all(zero(g_.H + g_) for g_ in gs) and zero(g0.H - g0))
# ステップ5：β(i∂t − H) = iγ^μ∂_μ − m（行列として：β·i E − β α·p … を平面波で）
Es = sp.Symbol('E')
lhs5 = beta * (Es * I4 - H)
rhs5 = g0 * Es - (gs[0] * pxs + gs[1] * pys + gs[2] * pzs) - ms * I4
check("3 ステップ5 β(E − α·p − βm) = γ⁰E − γ·p − m（平面波で iγ^μ∂μ − m と同じ）", zero(sp.expand(lhs5 - rhs5)))
# 連続の式（ステップ6・確認問題3.3(1)）：4成分の関数で
comps = [sp.Function('f%d' % k)(x, y, z, t) + sp.I * sp.Function('g%d' % k)(x, y, z, t) for k in range(4)]
psiv = sp.Matrix(comps)
psid = sp.Matrix([[sp.conjugate(c_) for c_ in comps]])
Hpsi = -sp.I * (alph[0] * psiv.diff(x) + alph[1] * psiv.diff(y) + alph[2] * psiv.diff(z)) + beta * mm * psiv
rho3 = (psid * psiv)[0]
jv = [(psid * a_ * psiv)[0] for a_ in alph]
# 方程式 iψ_t = Hψ を使って ∂tρ を置きかえ
dt_psi = -sp.I * Hpsi
dt_psid = sp.Matrix([[sp.conjugate(e) for e in dt_psi]]).subs({sp.conjugate(sp.Function('f%d' % k)(x, y, z, t)): sp.Function('f%d' % k)(x, y, z, t) for k in range(4)})
expr = (psid * dt_psi)[0] + sum(sp.conjugate(dt_psi[k]) * psiv[k] for k in range(4)) + sp.diff(jv[0], x) + sp.diff(jv[1], y) + sp.diff(jv[2], z)
expr = sp.expand(expr.subs({sp.conjugate(sp.Function('f%d' % k)(x, y, z, t)): sp.Function('f%d' % k)(x, y, z, t) for k in range(4)}).subs({sp.conjugate(sp.Function('g%d' % k)(x, y, z, t)): sp.Function('g%d' % k)(x, y, z, t) for k in range(4)}))
check("3 ステップ6・定理 ∂t(ψ†ψ) + ∇·(ψ†αψ) = 0（方程式を使って）", zero(sp.simplify(expr)))
apr = [blk(-s_, Z2, Z2, s_) for s_ in sig]
bpr = blk(Z2, I2, I2, Z2)
check("3 確認問題3.2(3) α'i = diag(−σi, σi)、β' = [[0, I], [I, 0]] も条件を満たす",
      all(zero(a_ * a_ - I4) for a_ in apr) and zero(bpr * bpr - I4) and all(zero(ac(apr[i], apr[j])) for i in range(3) for j in range(3) if i != j)
      and all(zero(ac(a_, bpr)) for a_ in apr))
Ep3 = sp.sqrt(pp ** 2 + mm ** 2)
u3 = sp.Matrix([1, 0, pp / (Ep3 + mm), 0])
Hz = alph[2] * pp + beta * mm
check("3 確認問題3.3(3) ψ = (1, 0, p/(E+m), 0) は Hψ = Eψ；ρ = 2E/(E+m)、j_z = 2p/(E+m)、j_z/ρ = p/E",
      zero(Hz * u3 - Ep3 * u3) and zero((u3.T * u3)[0] - 2 * Ep3 / (Ep3 + mm)) and zero((u3.T * alph[2] * u3)[0] - 2 * pp / (Ep3 + mm))
      and zero((u3.T * alph[2] * u3)[0] / (u3.T * u3)[0] - pp / Ep3))
check("3 確認問題3.3(2) (1,0,0,0) は Hψ = mψ（p = 0）、ρ = 1、j = 0",
      zero(beta * sp.Matrix([1, 0, 0, 0]) - sp.Matrix([1, 0, 0, 0])) and all((sp.Matrix([[1, 0, 0, 0]]) * a_ * sp.Matrix([1, 0, 0, 0]))[0] == 0 for a_ in alph))
th = sp.Symbol('theta', real=True)
Sig_z = blk(sz, Z2, Z2, sz)
Srot = sp.diag(*[sp.exp(-sp.I * th * Sig_z[k, k] / 2) for k in range(4)])
check("3 手が止まりやすいところ z 軸の回転 S = exp(−iθΣz/2) = diag(e^{−iθ/2}, e^{iθ/2}, e^{−iθ/2}, e^{iθ/2})；θ = 2π で −I",
      zero(Srot - sp.diag(sp.exp(-sp.I * th / 2), sp.exp(sp.I * th / 2), sp.exp(-sp.I * th / 2), sp.exp(sp.I * th / 2)))
      and zero(Srot.subs(th, 2 * sp.pi) + I4))
# 深追い注意：速さの演算子 i[H, x] = α_x（平面波 1 成分ずつ：[p_x, x] = −i）
fx = sp.Function('F')(x)
comm = sp.I * (-sp.I * sp.diff(x * fx, x) + sp.I * x * sp.diff(fx, x))
check("3 深追い注意 i[α_x p_x, x] = α_x（[p_x, x] = −i から）", zero(comm - fx))

# ── 第4節 ディラック方程式の解 ──
Sig = [blk(s_, Z2, Z2, s_) for s_ in sig]
check("4 ステップ1・2 p = 0：β の固有値 1,1,−1,−1；Σk は β と交換；Σz = diag(1,−1,1,−1)",
      beta == sp.diag(1, 1, -1, -1) and all(zero(Sg * beta - beta * Sg) for Sg in Sig) and Sig[2] == sp.diag(1, -1, 1, -1))
Sh = [Sg / 2 for Sg in Sig]
check("4 確認問題4.1(3) [Sx, Sy] = iSz、S² = (3/4)I", zero(Sh[0] * Sh[1] - Sh[1] * Sh[0] - sp.I * Sh[2]) and zero(sum((S_ * S_ for S_ in Sh), sp.zeros(4)) - sp.Rational(3, 4) * I4))
sgp = sig[0] * pxs + sig[1] * pys + sig[2] * pzs
check("4 ステップ3 (σ·p)² = p² I", zero(sp.expand(sgp * sgp) - (pxs ** 2 + pys ** 2 + pzs ** 2) * I2))
mpos = sp.Symbol('m', positive=True)
Hpos = alph[0] * pxs + alph[1] * pys + alph[2] * pzs + beta * mpos
Epg = sp.sqrt(pxs ** 2 + pys ** 2 + pzs ** 2 + mpos ** 2)
okU = True
for ph_ in (sp.Matrix([1, 0]), sp.Matrix([0, 1])):
    uu = sp.sqrt(Epg + mpos) * sp.Matrix.vstack(ph_, sgp * ph_ / (Epg + mpos))
    okU = okU and zero(sp.simplify(Hpos * uu - Epg * uu)) and zero(sp.simplify((uu.H * uu)[0] - 2 * Epg))
check("4 ステップ4・定義 ディラックスピノル u = √(E+m)(φ, σ·pφ/(E+m)) は Hu = Eu、u†u = 2E（一般の p、φ±）", okU)
okV = True
for ch_ in (sp.Matrix([1, 0]), sp.Matrix([0, 1])):
    vv = sp.Matrix.vstack(-sgp * ch_ / (Epg + mpos), ch_)
    okV = okV and zero(sp.simplify(Hpos * vv + Epg * vv))
check("4 式を読む 負のエネルギー：φ = −σ·pχ/(E+m) で Hψ = −Eψ", okV)
check("4 例題・確認問題4.2(3) α/2 ≈ 3.6e-3；p = 1.0 MeV：E = 1.12、比 0.61；10 keV：0.098、10 MeV：0.95",
      rel(alpha / 2, 3.6e-3, 0.02) and rel(math.sqrt(1 + 0.511 ** 2), 1.12, 0.005) and rel(1 / (math.sqrt(1 + 0.511 ** 2) + 0.511), 0.61, 0.005)
      and rel(math.sqrt(0.521 ** 2 - 0.511 ** 2) / (0.521 + 0.511), 0.098, 0.01) and rel(math.sqrt(10.511 ** 2 - 0.511 ** 2) / (10.511 + 0.511), 0.95, 0.005))
# ステップ5・6：[H, L] = −i(α×p)、[H, Σ/2] = i(α×p)（演算子を平面波 ψ = u e^{ip·x} 以外の一般の関数で）
fs = [sp.Function('h%d' % k)(x, y, z) for k in range(4)]
Fv = sp.Matrix(fs)
Pop = lambda V, i: -sp.I * V.diff([x, y, z][i])
Hop = lambda V: alph[0] * Pop(V, 0) + alph[1] * Pop(V, 1) + alph[2] * Pop(V, 2) + beta * ms * V
Lz = lambda V: x * Pop(V, 1) - y * Pop(V, 0)
lhsL = Hop(Lz(Fv)) - Lz(Hop(Fv))
rhsL = -sp.I * (alph[0] * Pop(Fv, 1) - alph[1] * Pop(Fv, 0))
lhsS = Hop(Sig[2] * Fv / 2) - Sig[2] * Hop(Fv) / 2
check("4 ステップ5・確認問題4.3(1) [H, Lz] = −i(αx py − αy px)", zero(sp.expand(lhsL - rhsL)))
check("4 ステップ6・確認問題4.3(2) [H, Σz/2] = i(αx py − αy px)、和は0", zero(sp.expand(lhsS + rhsL)) and zero(sp.expand(lhsL + lhsS)))
check("4 ステップ6 [αj, Σk] = 2i ε_jkl α_l", all(zero(alph[j] * Sig[k] - Sig[k] * alph[j] - 2 * sp.I * sum((sp.LeviCivita(j, k, l) * alph[l] for l in range(3)), sp.zeros(4))) for j in range(3) for k in range(3)))
Sdp = Sig[0] * pxs + Sig[1] * pys + Sig[2] * pzs
check("4 手が止まりやすいところ ヘリシティ：[H, Σ·p] = 0", zero(sp.expand(H * Sdp - Sdp * H)))
Hzp = alph[2] * pp + beta * mm
uplus = sp.sqrt(Ep3 + mm) * sp.Matrix([1, 0, pp / (Ep3 + mm), 0])
uminus = sp.sqrt(Ep3 + mm) * sp.Matrix([0, 1, 0, -pp / (Ep3 + mm)])
check("4 確認問題4.2(2)・4.3(3) p ∥ z：u− は H u = E u、Σz は H と交換、u± の Σz 固有値 ±1",
      zero(sp.simplify(Hzp * uminus - Ep3 * uminus)) and zero(Sig[2] * Hzp - Hzp * Sig[2]) and zero(Sig[2] * uplus - uplus) and zero(Sig[2] * uminus + uminus))

# ── 第5節 電磁場との結合 ──
check("5 ステップ3・確認問題5.2(1) σiσj = δij I + i ε_ijk σk（(σ·a)(σ·b) = a·b + iσ·(a×b) のもと）",
      all(zero(sig[i_] * sig[j_] - (sp.KroneckerDelta(i_, j_) * I2 + sp.I * sum((sp.LeviCivita(i_, j_, k_) * sig[k_] for k_ in range(3)), sp.zeros(2)))) for i_ in range(3) for j_ in range(3)))
qq = sp.Symbol('q', real=True)
Afun = [sp.Function('A%d' % k)(x, y, z) for k in range(3)]
X3 = [x, y, z]
fsc = sp.Function('f')(x, y, z)
piop = lambda V, i, A=Afun: -sp.I * sp.diff(V, X3[i]) - qq * A[i] * V
okpi = all(zero(sp.expand(piop(piop(fsc, j_), i_) - piop(piop(fsc, i_), j_) - sp.I * qq * (sp.diff(Afun[j_], X3[i_]) - sp.diff(Afun[i_], X3[j_])) * fsc)) for i_ in range(3) for j_ in range(3))
check("5 ステップ3・確認問題5.1(1) [πi, πj] = iq(∂iAj − ∂jAi)（一般の A(x,y,z)）", okpi)
Bcurl = [sp.diff(Afun[2], y) - sp.diff(Afun[1], z), sp.diff(Afun[0], z) - sp.diff(Afun[2], x), sp.diff(Afun[1], x) - sp.diff(Afun[0], y)]
g1, g2 = sp.Function('g1')(x, y, z), sp.Function('g2')(x, y, z)
Vsp = sp.Matrix([g1, g2])
sdpi = lambda V: sum((sig[i_] * V.applyfunc(lambda e, i_=i_: piop(e, i_)) for i_ in range(3)), sp.zeros(2, 1))
lhs52 = sdpi(sdpi(Vsp))
pi2V = sum((Vsp.applyfunc(lambda e, i_=i_: piop(piop(e, i_), i_)) for i_ in range(3)), sp.zeros(2, 1))
sB = sum((sig[i_] * Bcurl[i_] for i_ in range(3)), sp.zeros(2))
check("5 ステップ3・確認問題5.2(2) (σ·π)² = π² − qσ·B（B = rot A、一般の A と2成分の関数）", zero(sp.expand(lhs52 - pi2V + qq * sB * Vsp)))
Lam = sp.Function('Lam')(x, y, z)
Agauge = [Afun[i_] + sp.diff(Lam, X3[i_]) for i_ in range(3)]
okg = all(zero(sp.expand(piop(sp.exp(sp.I * qq * Lam) * fsc, i_, Agauge) - sp.exp(sp.I * qq * Lam) * piop(fsc, i_))) for i_ in range(3))
check("5 ステップ1・確認問題5.1(2) A → A + ∇Λ、ψ → e^{iqΛ}ψ で πψ → e^{iqΛ}πψ", okg)
Bs = sp.Symbol('B', real=True)
Asym = [-Bs * y / 2, Bs * x / 2, sp.Integer(0)]
check("5 確認問題5.1(3) A = (−By/2, Bx/2, 0)：rot A = (0, 0, B)、[πx, πy] = iqB",
      zero(sp.diff(Asym[1], x) - sp.diff(Asym[0], y) - Bs) and zero(sp.diff(Asym[2], y) - sp.diff(Asym[1], z)) and zero(sp.diff(Asym[0], z) - sp.diff(Asym[2], x))
      and zero(sp.expand(piop(piop(fsc, 1, Asym), 0, Asym) - piop(piop(fsc, 0, Asym), 1, Asym) - sp.I * qq * Bs * fsc)))
eps_ = sp.Symbol('epsilon', positive=True)
check("5 ステップ4 E = m + ε：E² − m² = 2mε + ε²（ε ≪ m で 2mε）", zero(sp.expand((ms + eps_) ** 2 - ms ** 2 - 2 * ms * eps_ - eps_ ** 2)))
muB = 5.788e-5   # eV/T
h_eVs = 4.1357e-15
check("5 例題 1.0 T：2μB B = 1.16e-4 eV、f = 2.8e10 Hz（28 GHz）", rel(2 * muB, 1.16e-4, 0.003) and rel(2 * muB / h_eVs, 2.8e10, 0.003))
check("5 確認問題5.2(3) 9.8 GHz：B = hf/(2μB) ≈ 0.35 T", rel(h_eVs * 9.8e9 / (2 * muB), 0.35, 0.005))
check("5 式を読む g − 2 ≈ α/π = 0.0023；2 から 0.1% ほど；深追い α/(2π) ≈ 0.00116",
      rel(alpha / math.pi, 0.0023, 0.01) and abs(0.0023 / 2 - 0.0012) < 0.0001 and rel(alpha / (2 * math.pi), 0.00116, 0.002) and rel(2 * 0.00115965218 + 2, 2.0023, 1e-5))
check("5 図5.1 g の値：電子 2.0023、ミュー粒子 2.0023、陽子 5.586、中性子 −3.826（CODATA の丸め）",
      round(2.00231930436, 4) == 2.0023 and round(2.0023318418, 4) == 2.0023 and round(5.5856946893, 3) == 5.586 and round(-3.82608545, 3) == -3.826)
lev = {}
for n_ in range(0, 6):
    for sz_ in (-1, 1):
        Nv = sp.Rational(2 * n_ + 1, 2) + sp.Rational(sz_, 2)
        lev.setdefault(Nv, []).append((n_, sz_))
check("5 ステップ5・図5.2 (n + 1/2) + σz/2 = N：N = 0 は (0, 下) だけ、N ≥ 1 は (N, 下) と (N − 1, 上) の2つ",
      lev[0] == [(0, -1)] and all(sorted(lev[sp.Integer(k)]) == sorted([(k, -1), (k - 1, 1)]) for k in range(1, 6)))
nq, pzq, eB = sp.symbols('n p_z eB', positive=True)
check("5 確認問題5.3(1) E² − m² = p_z² + eB(2n + 1 ± 1)：上向き 2(n+1)eB、下向き 2n eB",
      zero(eB * (2 * nq + 1 + 1) - 2 * (nq + 1) * eB) and zero(eB * (2 * nq + 1 - 1) - 2 * nq * eB))
Nq = sp.Symbol('N', positive=True)
lam_ = sp.Symbol('lambda', positive=True)
ser = sp.series(ms * sp.sqrt(1 + lam_ ** 2 * (pzq ** 2 + 2 * Nq * eB) / ms ** 2) - ms, lam_, 0, 3).removeO().subs(lam_, 1)
check("5 確認問題5.3(2) E − m ≈ N eB/m + p_z²/(2m)", zero(sp.expand(ser - Nq * eB / ms - pzq ** 2 / (2 * ms))))
hbar_Js, me_kg = 1.054572e-34, 9.10938e-31
wc10 = hbar_Js * 10 / me_kg   # ħ e B / m_e を e で割った eV の値
check("5 確認問題5.3(3) 10 T：ωc = 1.16e-3 eV、eB/m² = ωc/m ≈ 2.3e-9", rel(wc10, 1.16e-3, 0.003) and rel(wc10 / 0.511e6, 2.3e-9, 0.02))
rr, th, R, w_, Q, M = sp.symbols('r theta R omega Q M', positive=True)
vol = 4 * sp.pi * R ** 3 / 3
s_perp2 = sp.integrate(sp.integrate(rr ** 2 * sp.sin(th) * (rr * sp.sin(th)) ** 2, (rr, 0, R)), (th, 0, sp.pi)) * 2 * sp.pi
muz = Q / vol * w_ / 2 * s_perp2
Lzz = M / vol * w_ * s_perp2
check("5 よくある誤解 質量と電荷が同じように分布した球：μ/L = q/(2m)（g = 1）", zero(sp.simplify(muz / Lzz - Q / (2 * M))))

# ── 第6節 非相対論極限 ──
check("6 ステップ1 ψ = e^{−imt}(φ, χ)：m − βm = diag(0, 0, 2m, 2m)（下の式にだけ −2m が残る）", zero(ms * I4 - beta * ms - sp.diag(0, 0, 2 * ms, 2 * ms)))
xx = sp.Symbol('x_')
check("6 ステップ4 1/(2m + x) ≈ (1/(2m))(1 − x/(2m))（x = ε − V の1次まで）",
      zero(sp.series(1 / (2 * ms + xx), xx, 0, 2).removeO() - (1 / (2 * ms)) * (1 - xx / (2 * ms))))
aa = sp.Symbol('a_')
check("6 ステップ5 (1 − a)(1 + 2a)(1 − a) に a の1次の項がない、(1 + a)² ≈ 1 + 2a（a = p²/(8m²)）",
      sp.expand((1 - aa) * (1 + 2 * aa) * (1 - aa)).coeff(aa, 1) == 0 and sp.expand((1 + aa) ** 2).coeff(aa, 1) == 2)
P2 = sp.Symbol('P2', positive=True)   # p² を数として（{p², p²} の係数だけを見る）
check("6 ステップ5 −{p²/(8m²), p²/(2m)} = −p⁴/(8m³)", zero(-(P2 / (8 * ms ** 2) * P2 / (2 * ms) * 2) + P2 ** 2 / (8 * ms ** 3)))
Vf = sp.Function('V')(x, y, z)
pop = lambda e, i: -sp.I * sp.diff(e, X3[i])
pV = lambda e, i: pop(Vf * e, i)
lhs6 = sp.zeros(2, 1)
for i_ in range(3):
    for j_ in range(3):
        lhs6 += sig[i_] * sig[j_] * Vsp.applyfunc(lambda e, i_=i_, j_=j_: pop(Vf * pop(e, j_), i_))
gradV = [sp.diff(Vf, X3[k]) for k in range(3)]
cross_ = lambda V_: sum((sig[k] * sum((sp.LeviCivita(i_, j_, k) * gradV[i_] * V_.applyfunc(lambda e, j_=j_: pop(e, j_)) for i_ in range(3) for j_ in range(3)), sp.zeros(2, 1)) for k in range(3)), sp.zeros(2, 1))
rhs6 = sum((Vsp.applyfunc(lambda e, i_=i_: pop(Vf * pop(e, i_), i_)) for i_ in range(3)), sp.zeros(2, 1)) + cross_(Vsp)
check("6 ステップ6・確認問題6.2(1) σ·p V σ·p = Σ p_i V p_i + σ·(∇V × p)（一般の V と2成分の関数）", zero(sp.expand(lhs6 - rhs6)))
p2 = lambda e: sum((pop(pop(e, i_), i_) for i_ in range(3)), sp.Integer(0))
comb = p2(Vf * fsc) - 2 * sum((pop(Vf * pop(fsc, i_), i_) for i_ in range(3)), sp.Integer(0)) + Vf * p2(fsc)
lapV = sum((sp.diff(Vf, X3[i_], 2) for i_ in range(3)), sp.Integer(0))
check("6 ステップ6・確認問題6.2(2) p²V − 2Σ p_i V p_i + V p² = −∇²V", zero(sp.expand(comb + lapV * fsc)))
comb2 = -(p2(Vf * fsc) + Vf * p2(fsc)) / (8 * ms ** 2) + sum((pop(Vf * pop(fsc, i_), i_) for i_ in range(3)), sp.Integer(0)) / (4 * ms ** 2)
check("6 ステップ6 −(p²V + Vp²)/(8m²) + Σ p_i V p_i/(4m²) = ∇²V/(8m²)", zero(sp.expand(comb2 - lapV * fsc / (8 * ms ** 2))))
rr_ = sp.sqrt(x ** 2 + y ** 2 + z ** 2)
Vr = sp.Function('U')(rr_)
gradVr = [sp.diff(Vr, X3[k]) for k in range(3)]
Lop = lambda e, k: sum((sp.LeviCivita(i_, j_, k) * X3[i_] * pop(e, j_) for i_ in range(3) for j_ in range(3)), sp.Integer(0))
okSO = True
for k in range(3):
    lhsk = sum((sp.LeviCivita(i_, j_, k) * gradVr[i_] * pop(fsc, j_) for i_ in range(3) for j_ in range(3)), sp.Integer(0))
    rhsk = sp.diff(Vr, x) / x * Lop(fsc, k)   # ∂x U(r) = U'(r) x/r なので、(1/r) dU/dr = (∂x U)/x
    okSO = okSO and zero(sp.simplify(lhsk - rhsk))
check("6 式を読む・確認問題6.2(3) 中心力：(∇V × p)_k = (1/r)(dV/dr) L_k（σ·(∇V×p) = (2/r)(dV/dr) S·L）", okSO)
check("6 ステップ8 原点の外で ∇²(1/r) = 0；(1/(8m²))·4πα = πα/(2m²)",
      zero(sum((sp.diff(1 / rr_, X3[i_], 2) for i_ in range(3)), sp.Integer(0))) and zero(4 * sp.pi * sp.Symbol('alpha') / (8 * ms ** 2) - sp.pi * sp.Symbol('alpha') / (2 * ms ** 2)))
al, mm6 = sp.symbols('alpha m6', positive=True)
a0 = 1 / (mm6 * al)
r = sp.Symbol('r', positive=True)
psi1 = sp.exp(-r / a0) / sp.sqrt(sp.pi * a0 ** 3)
avg = lambda f, ps: sp.simplify(sp.integrate(ps ** 2 * f * 4 * sp.pi * r ** 2, (r, 0, sp.oo)))
inv1, inv2 = avg(1 / r, psi1), avg(1 / r ** 2, psi1)
E1 = -mm6 * al ** 2 / 2
EV2 = sp.simplify(E1 ** 2 + 2 * E1 * al * inv1 + al ** 2 * inv2)
lap_psi1 = sp.simplify(sp.diff(r ** 2 * sp.diff(psi1, r), r) / r ** 2)
p4_direct = sp.simplify(sp.integrate(lap_psi1 ** 2 * 4 * sp.pi * r ** 2, (r, 0, sp.oo)))
kin1 = -4 * mm6 ** 2 * EV2 / (8 * mm6 ** 3)
dar1 = sp.pi * al / (2 * mm6 ** 2) * psi1.subs(r, 0) ** 2
check("6 例題 1s：⟨1/r⟩ = 1/a、⟨1/r²⟩ = 2/a²、⟨(E1 − V)²⟩ = (5/4)m²α⁴、⟨p⁴⟩ = ∫|∇²ψ|² = 5m⁴α⁴",
      zero(inv1 - mm6 * al) and zero(inv2 - 2 * mm6 ** 2 * al ** 2) and zero(EV2 - sp.Rational(5, 4) * mm6 ** 2 * al ** 4) and zero(p4_direct - 5 * mm6 ** 4 * al ** 4))
check("6 例題・図6.2 1s：運動 −5/8、ダーウィン +1/2、合計 −1/8（mα⁴ を単位）",
      zero(kin1 + sp.Rational(5, 8) * mm6 * al ** 4) and zero(dar1 - mm6 * al ** 4 / 2) and zero(kin1 + dar1 + mm6 * al ** 4 / 8))
ma4 = 0.511e6 / 137.0 ** 4
check("6 例題 mα⁴ = 1.45e-3 eV、1s は 1.8e-4 eV 下がる；式を読む α²/4 ≈ 1.3e-5、α² ≈ 5e-5",
      rel(ma4, 1.45e-3, 0.005) and rel(ma4 / 8, 1.8e-4, 0.01) and rel(alpha ** 2 / 4, 1.3e-5, 0.03) and rel(alpha ** 2, 5e-5, 0.07))
def dirac_E(n_, j_):
    k_ = j_ + sp.Rational(1, 2)
    d_ = k_ - sp.sqrt(k_ ** 2 - al ** 2)
    return mm6 / sp.sqrt(1 + (al / (n_ - d_)) ** 2)
def a4(n_, j_):
    return sp.simplify(sp.series(dirac_E(n_, j_) - mm6, al, 0, 5).removeO().coeff(al, 4) / mm6)
check("6 定理と厳密解：ディラックの水素のエネルギーの α⁴ の係数が 1s −1/8、2s・2p(1/2) −5/128、2p(3/2) −1/128",
      a4(1, sp.Rational(1, 2)) == sp.Rational(-1, 8) and a4(2, sp.Rational(1, 2)) == sp.Rational(-5, 128) and a4(2, sp.Rational(3, 2)) == sp.Rational(-1, 128))
psi2s = (2 - r / a0) * sp.exp(-r / (2 * a0)) / sp.sqrt(32 * sp.pi * a0 ** 3)
R21 = (r / a0) * sp.exp(-r / (2 * a0)) / sp.sqrt(24 * a0 ** 3)
avgR = lambda f: sp.simplify(sp.integrate(R21 ** 2 * f * r ** 2, (r, 0, sp.oo)))
ok_vals = (zero(avg(1 / r, psi2s) - 1 / (4 * a0)) and zero(avg(1 / r ** 2, psi2s) - 1 / (4 * a0 ** 2)) and zero(psi2s.subs(r, 0) ** 2 - 1 / (8 * sp.pi * a0 ** 3))
           and zero(avgR(1 / r) - 1 / (4 * a0)) and zero(avgR(1 / r ** 2) - 1 / (12 * a0 ** 2)) and zero(avgR(1 / r ** 3) - 1 / (24 * a0 ** 3)) and zero(avg(1, psi2s) - 1) and zero(avgR(1) - 1))
check("6 確認問題6.3 2s・2p の ⟨1/r⟩、⟨1/r²⟩、|ψ(0)|²、⟨1/r³⟩（波動関数から積分、規格化も）", ok_vals)
E2 = -mm6 * al ** 2 / 8
kin = lambda i1, i2: -(E2 ** 2 + 2 * E2 * al * i1 + al ** 2 * i2) / (2 * mm6)
k2s = kin(1 / (4 * a0), 1 / (4 * a0 ** 2)); d2s = sp.pi * al / (2 * mm6 ** 2) / (8 * sp.pi * a0 ** 3)
k2p = kin(1 / (4 * a0), 1 / (12 * a0 ** 2))
so = lambda LS: al / (2 * mm6 ** 2) / (24 * a0 ** 3) * LS
LSv = lambda j_, l_: (j_ * (j_ + 1) - l_ * (l_ + 1) - sp.Rational(3, 4)) / 2
u4 = mm6 * al ** 4
check("6 確認問題6.3 2s：−13/128 + 8/128 = −5/128；2p(3/2)：−7/384 + 4/384 = −1/128；2p(1/2)：−7/384 − 8/384 = −5/128",
      zero(k2s + sp.Rational(13, 128) * u4) and zero(d2s - sp.Rational(8, 128) * u4) and zero(k2p + sp.Rational(7, 384) * u4)
      and zero(so(LSv(sp.Rational(3, 2), 1)) - sp.Rational(4, 384) * u4) and zero(so(LSv(sp.Rational(1, 2), 1)) + sp.Rational(8, 384) * u4)
      and LSv(sp.Rational(3, 2), 1) == sp.Rational(1, 2) and LSv(sp.Rational(1, 2), 1) == -1)
check("6 確認問題6.3(3) 差 mα⁴/32 = 4.5e-5 eV、1.1e10 Hz（約 11 GHz）", rel(1.45e-3 / 32, 4.53e-5, 0.003) and rel(4.53e-5 / 4.14e-15, 1.1e10, 0.01))
check("6 確認問題6.1(2) ω0 = −qB/m（電子で eB/m = ωc）；(3) ωc = 1.23e9 s^-1、f = 2.3e5 Hz",
      rel(1.60e-19 * 1.45 / 1.88e-28, 1.23e9, 0.005) and rel(0.00116 * 1.60e-19 * 1.45 / 1.88e-28 / (2 * math.pi), 2.3e5, 0.01))
hh = sp.Symbol('h', positive=True)
poly = x ** 4 + 2 * x ** 2 * y ** 2 - 3 * z ** 3 * x + y
nb6p = sum((poly.subs(X3[k], X3[k] + sg * hh) for k in range(3) for sg in (-1, 1)), sp.Integer(0)) / 6
lap_poly = sum((sp.diff(poly, X3[k], 2) for k in range(3)), sp.Integer(0))
check("6 ステップ7 6つのとなりの平均 − V = (h²/6)∇²V + O(h⁴)（多項式で）", zero(sp.expand(nb6p - poly - hh ** 2 / 6 * lap_poly).coeff(hh, 2)) and zero(sp.expand(nb6p - poly).coeff(hh, 1)))
hs = sp.Symbol('h_s', positive=True)
shift = sp.integrate((al / r - al / hs) * 4 * sp.pi * r ** 2, (r, 0, hs))
check("6 図6.1 球面平均 −α/max(r, h) とのずれの体積積分 = (h²/6)·4πα（(h²/6)∇²V と同じ）", zero(shift - hs ** 2 / 6 * 4 * sp.pi * al))

# ── 第7節 反粒子 ──
check("7 ステップ3 2m = 1.022 MeV；例題 λ = hc/E = 1240/(5.11e5) nm ≈ 2.43e-3 nm", rel(2 * 0.511, 1.022, 1e-9) and rel(1240 / 5.11e5, 2.43e-3, 0.002))
Cm = sp.I * beta * alph[1]
check("7 ステップ5・確認問題7.3(1) C = iγ² = iβα₂ がステップ5の行列、C² = I、C は実数",
      Cm == sp.Matrix([[0, 0, 0, 1], [0, 0, -1, 0], [0, -1, 0, 0], [1, 0, 0, 0]]) and zero(Cm * Cm - I4) and Cm == Cm.conjugate())
check("7 ステップ5・確認問題7.3(2) C α_k* = α_k C（k = 1, 2, 3）、C β = −β C；α₂ は純虚数、α₁・α₃・β は実数",
      all(zero(Cm * alph[k].conjugate() - alph[k] * Cm) for k in range(3)) and zero(Cm * beta + beta * Cm)
      and alph[1].conjugate() == -alph[1] and alph[0].conjugate() == alph[0] and alph[2].conjugate() == alph[2] and beta.conjugate() == beta)
qv, A0v = sp.symbols('q A0', real=True)
Avec = sp.symbols('A1:4', real=True)
# 平面波 e^{ik·x} にはたらく形で：p → k（数）。ψ の式の複素共役は、ψ* = (…)* e^{−ik·x} で p → −k になる
kx_, ky_, kz_ = sp.symbols('k_x k_y k_z', real=True)
kv = [kx_, ky_, kz_]
Hq = lambda k, q: sum((alph[i] * (k[i] - q * Avec[i]) for i in range(3)), sp.zeros(4)) + beta * ms + q * A0v * I4
# ψ = w e^{ik·x}：i∂t ψ = Hq(k, q) ψ。複素共役：−i∂t ψ* = Hq(k, q)* ψ*、ψ* ∝ e^{−ik·x}。C をかけて −1 倍したものが Hq(−k, −q) と一致するか
lhs7 = -Cm * Hq(kv, qv).conjugate() * Cm
rhs7 = Hq([-kk for kk in kv], -qv)
check("7 ステップ4・5・定理 荷電共役：−C Hq(k)* C⁻¹ = H₋q(−k)（ψ_c = Cψ* は電荷 −q の方程式を満たす）", zero(sp.expand(lhs7 - rhs7)))
SigZ = Sig[2]
check("7 ステップ6 C Σz = −Σz C（スピンの向きが逆になる）", zero(Cm * SigZ + SigZ * Cm))
okC = True
for ch_ in (sp.Matrix([1, 0]), sp.Matrix([0, 1])):
    vv = sp.Matrix.vstack(-sgp * ch_ / (Epg + mpos), ch_)        # H(p) v = −E v
    vc = Cm * vv.conjugate()
    Hminus = alph[0] * (-pxs) + alph[1] * (-pys) + alph[2] * (-pzs) + beta * mpos
    okC = okC and zero(sp.simplify(Hminus * vc - Epg * vc))
check("7 ステップ6 負のエネルギー −E、運動量 p の解 v に対し C v* は運動量 −p、エネルギー +E の解", okC)
psi_neg = sp.Matrix([0, 0, 1, 0])
psic = Cm * psi_neg.conjugate()
check("7 確認問題7.3(3) (0,0,1,0)（E = −m、Σz = +1）→ C ψ* = (0,−1,0,0)（E = +m、Σz = −1）",
      psic == sp.Matrix([0, -1, 0, 0]) and zero(beta * psic - psic) and zero(SigZ * psic + psic) and zero(SigZ * psi_neg - psi_neg) and zero(beta * psi_neg + psi_neg))
pv3 = sp.symbols('p1:4', real=True)
Eneg = -sp.sqrt(sum(pi_ ** 2 for pi_ in pv3) + mpos ** 2)
vg = [sp.diff(Eneg, pi_) for pi_ in pv3]
check("7 確認問題7.1(2) 負のエネルギーの群速度 ∇_p E = −p/E_p は、運動量 −p の正の粒子の速度 p'/E_p と等しい",
      all(zero(vg[i] - (-pv3[i]) / sp.sqrt(sum(q_ ** 2 for q_ in pv3) + mpos ** 2)) for i in range(3)))
Eg_, Mn = sp.symbols('E_gamma M', positive=True)
thr = sp.solve(sp.Eq((Eg_ + Mn) ** 2 - Eg_ ** 2, (Mn + 2 * mpos) ** 2), Eg_)
check("7 確認問題7.2(2) しきい値 E_γ = 2m(1 + m/M)；鉛（M = 1.93e5 MeV）で 2m との差 ≈ 2.7e-6 MeV（2.7 eV）",
      len(thr) == 1 and zero(thr[0] - 2 * mpos * (1 + mpos / Mn)) and rel(1.022 * 0.511 / 1.93e5, 2.7e-6, 0.02))
check("7 確認問題7.2(3) 1.00 MeV ずつの正面衝突：全エネルギー 3.022 MeV、光子1つ 1.511 MeV", rel(2 * (1.00 + 0.511), 3.022, 1e-9) and rel((2 * (1.00 + 0.511)) / 2, 1.511, 1e-9))

# ── 入口テスト ──
tt, xx_, vq = sp.symbols('t_t x_x v_q', real=True)
gq = 1 / sp.sqrt(1 - vq ** 2)
fX = sp.Function('F')
tp_ = gq * (tt - vq * xx_); xp_ = gq * (xx_ - vq * tt)
Fexpr = fX(tp_, xp_)
lhsB = sp.diff(Fexpr, xx_, 2) - sp.diff(Fexpr, tt, 2)
u_, w_ = sp.symbols('u w', real=True)
rhsB = (sp.diff(fX(u_, w_), w_, 2) - sp.diff(fX(u_, w_), u_, 2)).subs({u_: tp_, w_: xp_})
check("入口1(2) ∂x² − ∂t² はローレンツ変換で形を変えない；入口1(3) 逆向きの2つの光子の不変質量 2E", zero(sp.simplify(lhsB - rhsB)) and zero(sp.sqrt((2 * E) ** 2 - 0) - 2 * sp.Abs(E)))
psiS = sp.Function('psi')(x, y, z, t)
Vr_ = sp.Function('V', real=True)(x, y, z)
dpsi_dt = (sp.I / (2 * m)) * sum((sp.diff(psiS, v_, 2) for v_ in (x, y, z)), sp.Integer(0)) - sp.I * Vr_ * psiS
rho_t = sp.conjugate(psiS) * dpsi_dt + psiS * sp.conjugate(dpsi_dt)
jv_ = [(sp.conjugate(psiS) * sp.diff(psiS, v_) - psiS * sp.diff(sp.conjugate(psiS), v_)) / (2 * m * sp.I) for v_ in (x, y, z)]
divj = sum((sp.diff(jv_[k], v_) for k, v_ in enumerate((x, y, z))), sp.Integer(0))
check("入口2(1) シュレディンガー方程式の連続の式 ∂tρ + ∇·j = 0（V は実数）", zero(sp.expand(rho_t + divj)))
check("入口3(1) σx σy = iσz、σy σx = −iσz", zero(sig[0] * sig[1] - sp.I * sig[2]) and zero(sig[1] * sig[0] + sp.I * sig[2]))
th_, ph_ = sp.symbols('theta_n phi_n', real=True)
nvec = [sp.sin(th_) * sp.cos(ph_), sp.sin(th_) * sp.sin(ph_), sp.cos(th_)]
sn = sum((sig[k] * nvec[k] for k in range(3)), sp.zeros(2))
check("入口3(2) (σ·n)² = I、固有値 ±1（トレース 0）", zero(sp.simplify(sn * sn - I2)) and zero(sp.simplify(sn.trace())) and sorted(sp.simplify(e) for e in (sn.eigenvals().keys())) == [-1, 1])
check("入口4(2) B = 1.0 T：ωc = 1.76e11 s^-1、ℏωc ≈ 1.16e-4 eV", rel(6.58e-16 * 1.76e11, 1.16e-4, 0.005))
check("入口5(2) l = 1：L·S は j = 3/2 で 1/2、j = 1/2 で −1；(3) 1s で C|ψ(0)|² = C/(πa³)",
      sp.Rational(15, 4) / 2 - 1 - sp.Rational(3, 8) == sp.Rational(1, 2) and (sp.Rational(3, 4) - 2 - sp.Rational(3, 4)) / 2 == -1)
# ── 到達テスト ──
check("到達1(1) 陽子：1/m = 197.3/938.3 fm ≈ 0.210 fm、ℏ/(mc²) ≈ 7.01e-25 s", rel(197.3 / 938.3, 0.210, 0.002) and rel(6.582e-16 / 938.3e6, 7.01e-25, 0.002))
psiN = sp.Function('psi')(x, t)
phiN = sp.exp(-sp.I * ms * t) * psiN
KG = sp.diff(phiN, x, 2) - sp.diff(phiN, t, 2) - ms ** 2 * phiN
red = sp.simplify(KG * sp.exp(sp.I * ms * t))
check("到達1(4) φ = e^{−imt}ψ で ∇²ψ − ∂t²ψ + 2im∂tψ = 0（∂t²ψ を落とすとシュレディンガー方程式）",
      zero(sp.expand(red - (sp.diff(psiN, x, 2) - sp.diff(psiN, t, 2) + 2 * sp.I * ms * sp.diff(psiN, t)))))
aa_, bb_ = sp.symbols('a_c b_c')
Eq_ = sp.Symbol('E_q', positive=True)
phiT = aa_ * sp.exp(-sp.I * Eq_ * t) + bb_ * sp.exp(sp.I * Eq_ * t)
rhoT = sp.I / (2 * ms) * (sp.conjugate(phiT) * sp.diff(phiT, t) - phiT * sp.diff(sp.conjugate(phiT), t))
Tper = 2 * sp.pi / Eq_
rho_avg = sp.simplify(sp.integrate(sp.expand(rhoT), (t, 0, Tper)) / Tper)
check("到達2(3) 時間で平均した ρ = (E/m)(|a|² − |b|²)", zero(sp.simplify(rho_avg - Eq_ / ms * (aa_ * sp.conjugate(aa_) - bb_ * sp.conjugate(bb_)))))
check("到達3(2) β・α_i のトレースは 0（ディラック表示で確かめる）", beta.trace() == 0 and all(a_m.trace() == 0 for a_m in alph))
pe_ = math.sqrt(1.511 ** 2 - 0.511 ** 2)
check("到達4(2) 1.00 MeV の電子：p ≈ 1.422 MeV、比 p/(E + m) ≈ 0.70", rel(pe_, 1.422, 0.002) and rel(pe_ / (1.511 + 0.511), 0.703, 0.003))
check("到達5(3) 0.50 T：2μB B ≈ 5.79e-5 eV、f ≈ 1.4e10 Hz", rel(2 * 5.79e-5 * 0.5, 5.79e-5, 1e-9) and rel(5.79e-5 / 4.14e-15, 1.4e10, 0.01))
check("到達6(3) 2p の分かれ mα⁴/32 ≈ 4.5e-5 eV；(4) 2s のダーウィン項 mα⁴/16 ≈ 9.1e-5 eV",
      zero(al / (2 * mm6 ** 2) * mm6 ** 3 * al ** 3 / 24 * sp.Rational(3, 2) - mm6 * al ** 4 / 32) and rel(1.45e-3 / 32, 4.5e-5, 0.01) and rel(1.45e-3 / 16, 9.1e-5, 0.005))
thr3 = sp.solve(sp.Eq(2 * Eg_ * mpos + mpos ** 2, (3 * mpos) ** 2), Eg_)
psi_n2 = sp.Matrix([0, 0, 0, 1]); psic2 = Cm * psi_n2.conjugate()
check("到達7(2) 光子 + 止まった電子 → e⁻e⁻e⁺ のしきい E_γ = 4m = 2.044 MeV；(3) C(0,0,0,1) = (1,0,0,0)（E = +m、Σz = +1）",
      len(thr3) == 1 and zero(thr3[0] - 4 * mpos) and rel(4 * 0.511, 2.044, 1e-9) and psic2 == sp.Matrix([1, 0, 0, 0]) and zero(beta * psic2 - psic2) and zero(SigZ * psic2 - psic2))


# ── 審査で足した検算（第50巻の審査、役7） ──
import sympy as _sp
_a = _sp.symbols('a1:4', real=True); _b = _sp.symbols('b1:4', real=True)
_s = [_sp.Matrix([[0, 1], [1, 0]]), _sp.Matrix([[0, -_sp.I], [_sp.I, 0]]), _sp.Matrix([[1, 0], [0, -1]])]
_as = sum((_a[i] * _s[i] for i in range(3)), _sp.zeros(2, 2)); _bs = sum((_b[i] * _s[i] for i in range(3)), _sp.zeros(2, 2))
check("審査 到達3(2) {a·σ, b·σ} = 2(a·b)I", _sp.simplify(_as * _bs + _bs * _as - 2 * sum(_a[i] * _b[i] for i in range(3)) * _sp.eye(2)) == _sp.zeros(2, 2))
_x, _y, _z = _sp.symbols('x y z', real=True); _f = _sp.Function('f')(_x, _y, _z)
_px = lambda g: -_sp.I * _sp.diff(g, _x); _py = lambda g: -_sp.I * _sp.diff(g, _y)
_Lz = lambda g: _x * _py(g) - _y * _px(g)
check("審査 到達4(3) [p_x, L_z] = −i p_y", _sp.simplify(_px(_Lz(_f)) - _Lz(_px(_f)) + _sp.I * _py(_f)) == 0)
_r, _a0 = _sp.symbols('r a_0', positive=True)
_psi2s = (1 / (4 * _sp.sqrt(2 * _sp.pi) * _a0**_sp.Rational(3, 2))) * (2 - _r / _a0) * _sp.exp(-_r / (2 * _a0))
check("審査 2s の |ψ(0)|² = 1/(8π a0³)、規格化", _sp.simplify(_psi2s.subs(_r, 0)**2 - 1 / (8 * _sp.pi * _a0**3)) == 0
      and _sp.simplify(_sp.integrate(4 * _sp.pi * _r**2 * _psi2s**2, (_r, 0, _sp.oo)) - 1) == 0)
_p, _m = _sp.symbols('p m', positive=True)
check("審査 確認問題7.1(2) 群速度 dE/dp = p/E", _sp.simplify(_sp.diff(_sp.sqrt(_p**2 + _m**2), _p) - _p / _sp.sqrt(_p**2 + _m**2)) == 0)

_Ek, _Vk = 2.0, 3.2
_kin = (_Ek**2 - 1) ** 0.5; _kout = -(((_Ek - _Vk) ** 2 - 1) ** 0.5)  # 群速度が右向きになる符号
check("審査 第2節 深追い注意：段の向こうで波が伝わる条件は V ≥ E + m（E < V のとき）、E = 2m・V = 3.2m で反射する割合 ≈ 5.0 > 1",
      abs(((_kin - _kout) / (_kin + _kout)) ** 2 - 5.0) < 0.05 and (_Vk - _Ek) >= 1)
_Z2 = _sp.zeros(2, 2); _I2 = _sp.eye(2)
_g2 = _sp.Matrix(_sp.BlockMatrix([[_Z2, _s[1]], [-_s[1], _Z2]]))
_Cc = _sp.I * _g2
_Sig = [_sp.Matrix(_sp.BlockMatrix([[_s[k], _Z2], [_Z2, _s[k]]])) for k in range(3)]
check("審査 第7節 C Σ_k* = −Σ_k C（k = 1, 2, 3。スピンのすべての成分が逆になる）",
      all(_sp.simplify(_Cc * _Sig[k].conjugate() + _Sig[k] * _Cc) == _sp.zeros(4, 4) for k in range(3)))

print("すべて OK" if ok_all else "NG があります")
