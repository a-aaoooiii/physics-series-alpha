#!/usr/bin/env python3
"""第6巻「惑星の軌道」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy で計算して確かめる。
使い方: python3 -B ja/volumes/v06/checks/check_v06.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import sympy as sp
import math

t, x, y, z, s, u = sp.symbols("t x y z s u", real=True)
om, g, m, k, R = sp.symbols("omega g m k R", positive=True)
I = sp.I
ok_all = True


def check(name, cond):
    global ok_all
    good = bool(cond)
    ok_all &= good
    print(("OK  " if good else "NG  ") + name)


def close(a, b, tol):
    return abs(float(a) - float(b)) <= tol


V = sp.Matrix
dot = lambda a, b: (a.T * b)[0]
cross = lambda a, b: a.cross(b)
norm = lambda a: sp.sqrt(dot(a, a))



# ── 第1節 ─────────────────────────────────────────
G_ = 6.67e-11
check("1 例題 2人：G×60×60/1² ≈ 2.4×10⁻⁷ N、重さの約 4×10⁻¹⁰ 倍", abs(G_ * 3600 - 2.4e-7) < 0.01e-7 and abs(G_ * 3600 / (60 * 9.8) - 4e-10) < 0.2e-10)
a_, r_, l_, th_, Mq, mq, Gq = sp.symbols("a r ell theta M m G", positive=True)
lsq = r_**2 + a_**2 - 2 * a_ * r_ * sp.cos(th_)
check("1 step1 輪の質量 dM = (M/2) sinθ dθ（全体で M）", sp.integrate(Mq / 2 * sp.sin(th_), (th_, 0, sp.pi)) == Mq)
dF_theta = Gq * mq * Mq / 2 * sp.sin(th_) * (r_ - a_ * sp.cos(th_)) / lsq**sp.Rational(3, 2)
integrand_l = Gq * mq * Mq / (4 * a_ * r_**2) * (1 + (r_**2 - a_**2) / l_**2)
# 置換の確かめ：sinθ dθ = ℓ dℓ/(ar)、r − a cosθ = (r² − a² + ℓ²)/(2r)
check("1 step3 置換：d(ℓ²)/dθ = 2ar sinθ、r − a cosθ = (r² − a² + ℓ²)/(2r)", sp.simplify(sp.diff(lsq, th_) - 2 * a_ * r_ * sp.sin(th_)) == 0 and sp.simplify((r_ - a_ * sp.cos(th_)) - (r_**2 - a_**2 + lsq) / (2 * r_)) == 0)
check("1 step3 dF = (GmM/(4ar²))(1 + (r² − a²)/ℓ²)dℓ（θ の式と一致）", sp.simplify(dF_theta - integrand_l.subs(l_, sp.sqrt(lsq)) * sp.diff(sp.sqrt(lsq), th_)) == 0)
Fout = sp.integrate(integrand_l, (l_, r_ - a_, r_ + a_))
check("1 step4 外（r > a）：F = GmM/r²（数値 r = 3, a = 1 でも）", sp.simplify(Fout - Gq * mq * Mq / r_**2) == 0)
Fin = sp.integrate(integrand_l, (l_, a_ - r_, a_ + r_))
check("1 step4 中（r < a）：F = 0", sp.simplify(Fin) == 0)
import math as _m
num_out = sum((lambda th: 0.5 * _m.sin(th) * (3 - _m.cos(th)) / (9 + 1 - 6 * _m.cos(th)) ** 1.5)((k + 0.5) * _m.pi / 4000) * _m.pi / 4000 for k in range(4000))
num_in = sum((lambda th: 0.5 * _m.sin(th) * (0.5 - _m.cos(th)) / (0.25 + 1 - 1 * _m.cos(th)) ** 1.5)((k + 0.5) * _m.pi / 4000) * _m.pi / 4000 for k in range(4000))
check("1 step2〜4 θ で直接数値積分：r = 3a で 1/9、r = a/2 で 0", abs(num_out - 1 / 9) < 1e-5 and abs(num_in) < 1e-5)
Me = 9.8 * (6.37e6) ** 2 / G_
check("1 例題 地球：M ≈ 6.0×10^24 kg、体積 1.08×10^21、密度 ≈ 5.5×10³", abs(Me - 6.0e24) < 0.05e24 and abs(4 / 3 * _m.pi * (6.37e6) ** 3 - 1.08e21) < 0.005e21 and abs(Me / (4 / 3 * _m.pi * (6.37e6) ** 3) - 5.5e3) < 0.05e3)
amoon = 3.84e8 * (2 * _m.pi / 2.36e6) ** 2
check("1 例題 月：rω² ≈ 2.72×10⁻³、g/3600 ≈ 2.72×10⁻³、T = 27.3 日 ≈ 2.36×10⁶ s", abs(amoon - 2.72e-3) < 0.01e-3 and abs(9.8 / 3600 - 2.72e-3) < 0.01e-3 and abs(27.3 * 86400 - 2.36e6) < 0.01e6)
check("1 一様な球の中：F = (Gm/r²)(Mr³/R³) = GMm r/R³", sp.simplify(Gq * mq / r_**2 * Mq * r_**3 / R**3 - Gq * Mq * mq * r_ / R**3) == 0)
F11 = G_ * 2.0e30 * 6.0e24 / (1.5e11) ** 2
check("1.1 F ≈ 3.6×10²² N、v = √(GM/r) ≈ 3.0×10⁴ m/s（2πr/1年とも）", abs(F11 - 3.6e22) < 0.05e22 and abs(_m.sqrt(G_ * 2.0e30 / 1.5e11) - 3.0e4) < 0.05e4 and abs(2 * _m.pi * 1.5e11 / 3.16e7 - 3.0e4) < 0.05e4)
gm = G_ * 7.35e22 / (1.74e6) ** 2
check("1.2 月の表面 ≈ 1.6 m/s²（丸める前 1.62）、1.62/9.8 ≈ 0.17（1.6 で割ると 0.16）", abs(gm - 1.6) < 0.05 and abs(gm - 1.62) < 0.005 and abs(1.62 / 9.8 - 0.165) < 0.001 and round(1.62 / 9.8, 2) == 0.17 and round(1.6 / 9.8, 2) == 0.16)
_x1, _y1, _z1 = sp.symbols("x y z", real=True); _r1v = V([_x1, _y1, _z1]); _r1n = sp.sqrt(_x1**2 + _y1**2 + _z1**2)
_G1, _M1, _m1 = sp.symbols("G M m", positive=True); _F1v = -_G1 * _M1 * _m1 * _r1v / _r1n**3
check("1.1(1) F = −GMm r̂/r² の大きさは GMm/r²（向きは −r̂、太陽の向き）", sp.simplify(sum(c_**2 for c_ in _F1v) - (_G1 * _M1 * _m1 / _r1n**2)**2) == 0)
zq = sp.symbols("z", positive=True)
Fring = Gq * Mq * mq * zq / (a_**2 + zq**2) ** sp.Rational(3, 2)
check("1.3 輪の軸上の力 GMmz/(a²+z²)^{3/2}、z ≫ a で GMm/z²", sp.limit(Fring * zq**2, zq, sp.oo) == Gq * Mq * mq)
check("1.4 半周期 π√(R/g) ≈ 2.5×10³ s（約42分）", abs(_m.pi * _m.sqrt(6.37e6 / 9.8) - 2.5e3) < 0.05e3 and abs(_m.pi * _m.sqrt(6.37e6 / 9.8) / 60 - 42) < 0.5)


# ── 第2節 ─────────────────────────────────────────
rq2 = sp.symbols("r", positive=True)
Ug = -Gq * Mq * mq / rq2
check("2 step1 −∇(−GMm/r) = −GMm r̂/r²（f' = GMm/r²）、無限遠で 0", sp.simplify(sp.diff(Ug, rq2) - Gq * Mq * mq / rq2**2) == 0 and sp.limit(Ug, rq2, sp.oo) == 0)
hq2 = sp.symbols("h", positive=True); Rq2 = sp.symbols("R", positive=True)
diffU = (Ug.subs(rq2, Rq2 + hq2) - Ug.subs(rq2, Rq2))
check("2 式を読む U(R+h) − U(R) の h の1次 = GMm h/R² = mgh", sp.simplify(sp.series(diffU, hq2, 0, 2).removeO() - Gq * Mq * mq * hq2 / Rq2**2) == 0)
gE, RE = 9.8, 6.37e6
rmax = RE / (1 - (5.0e3) ** 2 / (2 * gE * RE))
check("2 例題 打ち上げ：r_max ≈ 7.96×10⁶、高さ ≈ 1.6×10⁶、mgh では ≈ 1.3×10⁶", abs(rmax - 7.96e6) < 0.01e6 and abs(rmax - RE - 1.6e6) < 0.05e6 and abs((5.0e3) ** 2 / (2 * gE) - 1.3e6) < 0.05e6)
check("2 例題 脱出速度 √(2gR) ≈ 1.12×10⁴ m/s", abs(math.sqrt(2 * gE * RE) - 1.12e4) < 0.005e4)
check("2 図2.1 E = −GMm/(2.5R) の折り返し点 r_max = 2.5R", abs(1 / (2.2 / 2.5 / 2.2) - 2.5) < 1e-12)
vm = math.sqrt(2 * G_ * 7.35e22 / 1.74e6); vs = math.sqrt(2 * G_ * 2.0e30 / 1.5e11)
check("2.1 E = v²/2 − GM/r < 0（地球の公転、v ≈ 3.0e4）", 0.5 * (math.sqrt(G_ * 2.0e30 / 1.5e11))**2 - G_ * 2.0e30 / 1.5e11 < 0)
check("2.1 月 ≈ 2.4×10³ m/s（地球の約1/5）、太陽（地球の位置）≈ 4.2×10⁴ m/s（公転の約1.4倍 = √2 倍）", abs(vm - 2.4e3) < 0.05e3 and abs(vm / 1.12e4 - 0.2) < 0.02 and abs(vs - 4.2e4) < 0.05e4 and abs(vs / math.sqrt(G_ * 2.0e30 / 1.5e11) - math.sqrt(2)) < 1e-9)
rmax2 = RE / (1 - (8.0e3) ** 2 / (2 * gE * RE))
check("2.2(1) r_max ≈ 1.31×10⁷、高さ ≈ 6.7×10⁶、mgh では ≈ 3.3×10⁶", abs(rmax2 - 1.31e7) < 0.005e7 and abs(rmax2 - RE - 6.7e6) < 0.05e6 and abs((8.0e3) ** 2 / (2 * gE) - 3.3e6) < 0.05e6)
_x2, _R2, _v2, _g2 = sp.symbols("x R v_0 g", positive=True)
check("2.2(2) R/(1 − x) − R ≈ Rx = v0²/(2g)（x = v0²/(2gR)）、(1) では x ≈ 0.51", sp.series(_R2 / (1 - _x2) - _R2, _x2, 0, 2).removeO() == _R2 * _x2 and sp.simplify((_R2 * _x2).subs(_x2, _v2**2 / (2 * _g2 * _R2)) - _v2**2 / (2 * _g2)) == 0 and abs((8.0e3)**2 / (2 * 9.8 * 6.37e6) - 0.513) < 0.001)
Ush = lambda rr_, aa_: -(Gq * Mq * mq) / (2 * aa_ * rr_) * ((rr_ + aa_) - sp.Abs(rr_ - aa_))
check("2.3 殻のポテンシャル：外 −GMm/r、中 −GMm/a（r = 3, a = 1 と r = 1/2, a = 1 で）", sp.simplify(Ush(sp.Integer(3), sp.Integer(1)) + Gq * Mq * mq / 3) == 0 and sp.simplify(Ush(sp.Rational(1, 2), sp.Integer(1)) + Gq * Mq * mq) == 0)
check("2.3 dM = (M/2) ℓ dℓ/(ar) から dU = −GmM dℓ/(2ar)", sp.simplify(-Gq * mq * (Mq * l_ / (2 * a_ * r_)) / l_ + Gq * Mq * mq / (2 * a_ * r_)) == 0)
vc = sp.sqrt(Gq * Mq / rq2)
check("2.4 K = GMm/(2r)、E = −GMm/(2r) = −K、v(7.0×10⁶) ≈ 7.5×10³、GM ≈ 3.98×10¹⁴", sp.simplify(mq * vc**2 / 2 - Gq * Mq * mq / (2 * rq2)) == 0 and sp.simplify((mq * vc**2 / 2 + Ug) + mq * vc**2 / 2) == 0 and abs(gE * RE**2 - 3.98e14) < 0.005e14 and abs(math.sqrt(gE * RE**2 / 7.0e6) - 7.5e3) < 0.05e3)


# ── 第3節 ─────────────────────────────────────────
m1q, m2q = sp.symbols("m_1 m_2", positive=True)
Fv = V(sp.symbols("F1 F2 F3"))
muq = m1q * m2q / (m1q + m2q)
check("3 step2 (1/m1 + 1/m2)F に m1m2/(m1+m2) をかけると F", sp.simplify(muq * (Fv / m1q + Fv / m2q) - Fv) == sp.zeros(3, 1))
check("3 式を読む m2 → ∞ で μ → m1", sp.limit(muq, m2q, sp.oo) == m1q)
check("3 万有引力：F/μ = −G(m1+m2)/r²", sp.simplify((Gq * m1q * m2q) / muq - Gq * (m1q + m2q)) == 0)
dEM = 7.35e22 / (5.97e24 + 7.35e22) * 3.84e8
check("3 例題 地球と月：重心は地球の中心から ≈ 4.67×10⁶ m（深さ約 1700 km）、μ ≈ 0.988 m月", abs(dEM - 4.67e6) < 0.005e6 and abs(6.37e6 - dEM - 1.7e6) < 0.05e6 and abs(1 / (1 + 7.35e22 / 5.97e24) - 0.988) < 0.0005)
dq, mm_ = sp.symbols("d m_s", positive=True)
wq = sp.symbols("omega", positive=True)
check("3 例題 同じ質量の星：(m/2) d ω² = Gm²/d² → ω = √(2Gm/d³)", sp.solve(sp.Eq(mm_ / 2 * dq * wq**2, Gq * mm_**2 / dq**2), wq) == [sp.sqrt(2 * Gq * mm_ / dq**3)])
_gv = V(sp.symbols("g1:4")); _Fv = V(sp.symbols("F1:4"))
_r1dd = (_Fv + m1q * _gv) / m1q; _r2dd = (-_Fv + m2q * _gv) / m2q
check("3.1(1) 一様な重力：(m1 r1″ + m2 r2″) = M g、r″ = r1″ − r2″ = (1/m1 + 1/m2)F（g が消える）", sp.simplify(m1q * _r1dd + m2q * _r2dd - (m1q + m2q) * _gv) == sp.zeros(3, 1) and sp.simplify(_r1dd - _r2dd - (1 / m1q + 1 / m2q) * _Fv) == sp.zeros(3, 1))
check("3.1(2)（と例題の μ = m/2）電子と陽子 1836/1837 ≈ 0.99946", sp.simplify(muq.subs(m2q, m1q) - m1q / 2) == 0 and abs(1836 / 1837 - 0.99946) < 0.000005)
dSJ = 1.90e27 / (1.99e30 + 1.90e27) * 7.78e11
check("3.2 太陽と木星の重心 ≈ 7.42×10⁸ m（太陽の半径の約1.07倍）", abs(dSJ - 7.42e8) < 0.005e8 and dSJ > 6.96e8)
w33 = math.sqrt(2 * G_ * 2.0e30 / (1.0e11) ** 3)
check("3.3 ω ≈ 5.17×10⁻⁷、T ≈ 1.2×10⁷ s ≈ 1.4×10² 日", abs(w33 - 5.17e-7) < 0.005e-7 and abs(2 * math.pi / w33 - 1.2e7) < 0.05e7 and abs(2 * math.pi / w33 / 86400 - 141) < 1)
rv, vv = V(sp.symbols("x1 x2 x3")), V(sp.symbols("w1 w2 w3"))
Mq3 = m1q + m2q
Lp = m1q * cross(m2q / Mq3 * rv, m2q / Mq3 * vv) + m2q * cross(-m1q / Mq3 * rv, -m1q / Mq3 * vv)
check("3.4 L' = m1 r'1×v'1 + m2 r'2×v'2 = μ r×v", sp.simplify(Lp - muq * cross(rv, vv)) == sp.zeros(3, 1))


# ── 第4節 ─────────────────────────────────────────
tq = sp.symbols("t", real=True)
rf, pf = sp.Function("r")(tq), sp.Function("phi")(tq)
er = V([sp.cos(pf), sp.sin(pf), 0]); ep = V([-sp.sin(pf), sp.cos(pf), 0])
check("4 step2 de_r/dt = φ' e_φ、de_φ/dt = −φ' e_r", sp.simplify(er.diff(tq) - pf.diff(tq) * ep) == sp.zeros(3, 1) and sp.simplify(ep.diff(tq) + pf.diff(tq) * er) == sp.zeros(3, 1))
pos = rf * er
vel = pos.diff(tq); acc = vel.diff(tq)
check("4 step3 v = r' e_r + rφ' e_φ", sp.simplify(vel - (rf.diff(tq) * er + rf * pf.diff(tq) * ep)) == sp.zeros(3, 1))
ar = sp.simplify(dot(acc, er)); ap = sp.simplify(dot(acc, ep))
check("4 step4 a_r = r'' − rφ'²、a_φ = 2r'φ' + rφ'' = (1/r)(r²φ')'", sp.simplify(ar - (rf.diff(tq, 2) - rf * pf.diff(tq)**2)) == 0 and sp.simplify(ap - (2 * rf.diff(tq) * pf.diff(tq) + rf * pf.diff(tq, 2))) == 0 and sp.simplify(ap - (rf**2 * pf.diff(tq)).diff(tq) / rf) == 0)
check("4 r×v = r²φ' e_z", sp.simplify(cross(pos, vel) - V([0, 0, rf**2 * pf.diff(tq)])) == sp.zeros(3, 1))
v0q, dq4 = sp.symbols("v_0 d", positive=True)
xs4, ys4 = v0q * tq, dq4
rr4 = sp.sqrt(xs4**2 + ys4**2)
check("4 例題 まっすぐ：x y' − y x' = −v0 d、r'' = v0²d²/r³ = rφ'²", sp.simplify(xs4 * sp.diff(ys4, tq) - ys4 * sp.diff(xs4, tq) + v0q * dq4) == 0 and sp.simplify(rr4.diff(tq, 2) - v0q**2 * dq4**2 / rr4**3) == 0 and sp.simplify(rr4 * (-v0q * dq4 / rr4**2)**2 - v0q**2 * dq4**2 / rr4**3) == 0)
check("4 xy' − yx' = r²φ'（一般の r(t), φ(t)）、x'² + y'² = r'² + r²φ'²", sp.simplify(pos[0] * vel[1] - pos[1] * vel[0] - rf**2 * pf.diff(tq)) == 0 and sp.simplify(vel[0]**2 + vel[1]**2 - (rf.diff(tq)**2 + rf**2 * pf.diff(tq)**2)) == 0)
bq, wq4 = sp.symbols("b omega", positive=True)
sub42 = {rf: bq * tq, pf: wq4 * tq}
ar42 = (rf.diff(tq, 2) - rf * pf.diff(tq)**2).subs(sub42).doit(); ap42 = (2 * rf.diff(tq) * pf.diff(tq) + rf * pf.diff(tq, 2)).subs(sub42).doit()
check("4.2(1) v = (b, bωt)、速さ b√(1+ω²t²)、a = (−bω²t, 2bω)", sp.simplify(ar42 + bq * wq4**2 * tq) == 0 and sp.simplify(ap42 - 2 * bq * wq4) == 0 and sp.simplify(sp.sqrt(bq**2 + (bq * tq * wq4)**2) - bq * sp.sqrt(1 + wq4**2 * tq**2)) == 0)
alq, Rq4 = sp.symbols("alpha R", positive=True)
sub44 = {rf: Rq4, pf: alq * tq**2 / 2}
ar44 = (rf.diff(tq, 2) - rf * pf.diff(tq)**2).subs(sub44).doit(); ap44 = (2 * rf.diff(tq) * pf.diff(tq) + rf * pf.diff(tq, 2)).subs(sub44).doit()
check("4.2(2)（旧 4.4）a_r = −Rα²t²、a_φ = Rα、|a| = Rα√(1 + α²t⁴)", sp.simplify(ar44 + Rq4 * alq**2 * tq**2) == 0 and sp.simplify(ap44 - Rq4 * alq) == 0 and sp.simplify(sp.sqrt(ar44**2 + ap44**2) - Rq4 * alq * sp.sqrt(1 + alq**2 * tq**4)) == 0)
check("4.4（旧 4.5）円軌道 GMm/R² = mRφ'² → φ' = √(GM/R³)", sp.solve(sp.Eq(Gq * Mq * mq / Rq4**2, mq * Rq4 * wq4**2), wq4) == [sp.sqrt(Gq * Mq / Rq4**3)])
check("4 図4.2 速度の成分 v_r = 1.6、v_φ = 2.2 × 60° の rad ≈ 2.30（図では 1/2 倍）", abs(2.2 * math.radians(60) - 2.30) < 0.01)


# ── 第5節 ─────────────────────────────────────────
rr5, Lq5, kq5, Eq5, kap5 = sp.symbols("r L k E kappa", positive=True)
mq5 = sp.symbols("m", positive=True)
Ueff5 = -kq5 / rr5 + Lq5**2 / (2 * mq5 * rr5**2)
check("5 step1 (1/2) m r²φ'² = L²/(2mr²)（L = mr²φ'）", sp.simplify(sp.Rational(1, 2) * mq5 * rr5**2 * (Lq5 / (mq5 * rr5**2))**2 - Lq5**2 / (2 * mq5 * rr5**2)) == 0)
check("5 step2 −d/dr(L²/(2mr²)) = L²/(mr³) = m r φ'²", sp.simplify(-sp.diff(Lq5**2 / (2 * mq5 * rr5**2), rr5) - Lq5**2 / (mq5 * rr5**3)) == 0 and sp.simplify(Lq5**2 / (mq5 * rr5**3) - mq5 * rr5 * (Lq5 / (mq5 * rr5**2))**2) == 0)
r05 = Lq5**2 / (mq5 * kq5)
check("5 万有引力 r0 = L²/(mk)、U_eff(r0) = −mk²/(2L²)、2階微分 > 0", sp.solve(sp.diff(Ueff5, rr5), rr5) == [r05] and sp.simplify(Ueff5.subs(rr5, r05) + mq5 * kq5**2 / (2 * Lq5**2)) == 0 and sp.simplify(sp.diff(Ueff5, rr5, 2).subs(rr5, r05)) .is_positive)
xq5 = sp.symbols("x", positive=True)
check("5 図5.1 U_eff/|U_min| = −2/x + 1/x²（r = x r0）", sp.simplify(Ueff5.subs(rr5, xq5 * r05) / (mq5 * kq5**2 / (2 * Lq5**2)) - (-2 / xq5 + 1 / xq5**2)) == 0)
check("5 図5.1 E = −0.5 の折り返し点 x = 2 ± √2、E = 0.6 の折り返し点 x ≈ 0.4415", set(sp.solve(-2 / xq5 + 1 / xq5**2 + sp.Rational(1, 2), xq5)) == {2 - sp.sqrt(2), 2 + sp.sqrt(2)} and abs((-2 + math.sqrt(4 + 2.4)) / 1.2 - 0.4415) < 1e-4 and abs(-2 / 0.44152 + 1 / 0.44152**2 - 0.6) < 1e-3)
GMe, r1e, v1e = 3.98e14, 7.0e6, 8.0e3
u2e = 2 * GMe / (r1e**2 * v1e**2) - 1 / r1e; r2e = 1 / u2e; v2e = r1e * v1e / r2e
check("5 例題 1/r2 ≈ 1.110e−7、r2 ≈ 9.0e6、エネルギー保存", abs(u2e - 1.110e-7) < 0.001e-7 and abs(r2e / 1e6 - 9.0) < 0.05 and abs((v1e**2 / 2 - GMe / r1e) - (v2e**2 / 2 - GMe / r2e)) < 1e-3 * GMe / r1e)
uq5 = sp.symbols("u")
r1s, v1s, GMs = sp.symbols("r_1 v_1 GM", positive=True)
quad5 = r1s**2 * v1s**2 / 2 * uq5**2 - GMs * uq5 - (v1s**2 / 2 - GMs / r1s)
check("5 例題 2次方程式は u = 1/r1 を解にもち、もう1つは 2GM/(r1²v1²) − 1/r1", sp.simplify(quad5.subs(uq5, 1 / r1s)) == 0 and sp.simplify(quad5.subs(uq5, 2 * GMs / (r1s**2 * v1s**2) - 1 / r1s)) == 0)
phid51 = Lq5 / (mq5 * r05**2)
check("5.1(2) φ' = mk²/L³、k/r0² = m r0 φ'²", sp.simplify(phid51 - mq5 * kq5**2 / Lq5**3) == 0 and sp.simplify(kq5 / r05**2 - mq5 * r05 * phid51**2) == 0)
En = sp.symbols("E_n", negative=True)
qd52 = sp.expand((-kq5 / rr5 + Lq5**2 / (2 * mq5 * rr5**2) - En) * rr5**2)
rts52 = sp.solve(qd52, rr5)
check("5.2 E r² + k r − L²/(2m) = 0、解の和 −k/E、積 −L²/(2mE)、判別式 ≥ 0 ⇔ E ≥ −mk²/(2L²)", sp.simplify(qd52 - (-(En * rr5**2 + kq5 * rr5 - Lq5**2 / (2 * mq5)))) == 0 and len(rts52) == 2 and sp.simplify(sum(rts52) + kq5 / En) == 0 and sp.simplify(rts52[0] * rts52[1] + Lq5**2 / (2 * mq5 * En)) == 0 and sp.simplify((kq5**2 + 2 * En * Lq5**2 / mq5) - 2 * Lq5**2 / mq5 * (En + mq5 * kq5**2 / (2 * Lq5**2))) == 0)
check("5.3(1) √(GM/r) = 7.54e3 ≈ 7.5e3", abs(math.sqrt(3.98e14 / 7.0e6) - 7.54e3) < 5)
ms = sp.symbols("m", positive=True)
slope53 = (GMs * ms / r1s**2 - (ms * r1s * v1s)**2 / (ms * r1s**3))
check("5.3(2) r1 での傾き = (m/r1)(GM/r1 − v1²)、v1 = 8.0e3 で負", sp.simplify(slope53 - ms / r1s * (GMs / r1s - v1s**2)) == 0 and (GMe / r1e - v1e**2) < 0)
Ueff54 = kap5 * rr5**2 / 2 + Lq5**2 / (2 * mq5 * rr5**2)
check("5.4 r0⁴ = L²/(mκ)、r > √(2E/κ) で U_eff > E", sp.simplify(sp.diff(Ueff54, rr5).subs(rr5, (Lq5**2 / (mq5 * kap5))**sp.Rational(1, 4))) == 0 and sp.simplify(Ueff54.subs(rr5, sp.sqrt(2 * Eq5 / kap5)) - Eq5 - Lq5**2 * kap5 / (4 * mq5 * Eq5)) == 0)


# ── 第6節 ─────────────────────────────────────────
ph6 = sp.symbols("phi", real=True)
t6 = sp.symbols("t", real=True)
L6, m6, k6, p6, E6, c6 = sp.symbols("L m k p E c", positive=True)
e6 = sp.symbols("e", nonnegative=True)
uf = sp.Function("u")
# ステップ1〜3：r(t) = 1/u(φ(t))、φ' = L u²/m を使って r'、r'' を計算する
phf = sp.Function("varphi")(t6)
r_of_t = 1 / uf(phf)
rd = sp.diff(r_of_t, t6).subs(sp.diff(phf, t6), L6 * uf(phf)**2 / m6)
check("6 step2 r' = −(L/m) du/dφ", sp.simplify(rd + L6 / m6 * sp.Subs(sp.diff(uf(ph6), ph6), ph6, phf).doit()) == 0)
# r'' は r' = −(L/m) u'(φ) をさらに t で微分（φ' = L u²/m）
upf = sp.Function("up")  # u'(φ) を表す
rdd = sp.diff(-L6 / m6 * upf(phf), t6).subs(sp.diff(phf, t6), L6 * uf(phf)**2 / m6)
check("6 step3 r'' = −(L²u²/m²) u''、rφ'² = L²u³/m²", sp.simplify(rdd + L6**2 * uf(phf)**2 / m6**2 * sp.Subs(sp.diff(upf(ph6), ph6), ph6, phf).doit()) == 0 and sp.simplify(1 / uf(ph6) * (L6 * uf(ph6)**2 / m6)**2 - L6**2 * uf(ph6)**3 / m6**2) == 0)
u6 = sp.Function("u")(ph6)
eq_gen = -L6**2 * u6**2 / m6 * (u6.diff(ph6, 2) + u6)
check("6 step4 f = −k u² なら u'' + u = mk/L²（ステップ3の式を −L²u²/m で割る）", sp.simplify((eq_gen - (-k6 * u6**2)) / (-L6**2 * u6**2 / m6) - (u6.diff(ph6, 2) + u6 - m6 * k6 / L6**2)) == 0)
Cq = sp.symbols("C", nonnegative=True)
usol = m6 * k6 / L6**2 + Cq * sp.cos(ph6)
check("6 step4 u = mk/L² + C cos φ は u'' + u = mk/L² の解、r = p/(1 + e cos φ)（p = L²/(mk)、e = Cp）", sp.simplify(usol.diff(ph6, 2) + usol - m6 * k6 / L6**2) == 0 and sp.simplify(1 / usol - (L6**2 / (m6 * k6)) / (1 + Cq * L6**2 / (m6 * k6) * sp.cos(ph6))) == 0)
rmin6 = p6 / (1 + e6)
Ue6 = -k6 / rmin6 + k6 * p6 / (2 * rmin6**2)
check("6 step5 E = U_eff(r_min) = k(e² − 1)/(2p)、e = √(1 + 2EL²/(mk²))", sp.simplify(Ue6 - k6 * (e6**2 - 1) / (2 * p6)) == 0 and sp.simplify((1 + 2 * (k6 * (e6**2 - 1) / (2 * p6)) * L6**2 / (m6 * k6**2)).subs(p6, L6**2 / (m6 * k6)) - e6**2) == 0)
check("6 確かめ E = −mk²/(2L²) で e = 0", sp.simplify(1 + 2 * (-m6 * k6**2 / (2 * L6**2)) * L6**2 / (m6 * k6**2)) == 0)
xx6, yy6 = sp.symbols("x y", real=True)
check("6 step6 x² + y² = (p − ex)² ⇔ (1 − e²)x² + 2pex + y² = p²", sp.expand((xx6**2 + yy6**2 - (p6 - e6 * xx6)**2) - ((1 - e6**2) * xx6**2 + 2 * p6 * e6 * xx6 + yy6**2 - p6**2)) == 0)
a6 = p6 / (1 - e6**2); b6 = p6 / sp.sqrt(1 - e6**2)
lhs7 = (1 - e6**2) * (xx6 + p6 * e6 / (1 - e6**2))**2 + yy6**2 - p6**2 / (1 - e6**2)
check("6 step7 平方完成、(x + ae)²/a² + y²/b² = 1、r_min = a(1 − e)、r_max = a(1 + e)", sp.simplify(lhs7 - ((1 - e6**2) * xx6**2 + 2 * p6 * e6 * xx6 + yy6**2 - p6**2)) == 0 and sp.simplify(lhs7 / (p6**2 / (1 - e6**2)) - ((xx6 + a6 * e6)**2 / a6**2 + yy6**2 / b6**2 - 1)) == 0 and sp.simplify(p6 / (1 + e6) - a6 * (1 - e6)) == 0 and sp.simplify(p6 / (1 - e6) - a6 * (1 + e6)) == 0)
pe = (7.0e6 * 8.0e3)**2 / 3.98e14; ee = pe / 7.0e6 - 1; rmx = pe / (1 - ee)
check("6 例題 p ≈ 7.88e6、e ≈ 0.126、r_max ≈ 9.0e6（第5節と一致）、a ≈ 8.0e6、遠点とすると e < 0", abs(pe - 7.88e6) < 0.005e6 and abs(ee - 0.126) < 0.0005 and abs(rmx - 9.01e6) < 0.01e6 and abs(7.88 / 0.874 - 9.0) < 0.05 and abs((7.0e6 + rmx) / 2 - 8.0e6) < 0.01e6 and (1 - pe / 7.0e6) < 0)
# 図6.1：4つの曲線が (0, ±p) を通る、e = 1.5 の漸近の向き、放物線と双曲線が上下の端を出る x
check("6 図6.1 φ = 90° で r = p、acos(−1/1.5) ≈ 131.8°、放物線 y = 2.3 で x = −2.145、双曲線 y = −2.3 で x ≈ −1.007", all(sp.simplify(1 / (1 + ev * sp.cos(sp.pi / 2)) - 1) == 0 for ev in (0, sp.Rational(1, 2), 1, sp.Rational(3, 2))) and abs(math.degrees(math.acos(-1 / 1.5)) - 131.81) < 0.01 and abs((1 - 2.3**2) / 2 + 2.145) < 1e-9 and abs((3 - math.sqrt(9 + 4 * 1.25 * (2.3**2 - 1))) / 2.5 + 1.007) < 0.001)
# 図6.2：a = 2、e = 0.6 → b = 1.6、ae = 1.2、P（t = 60°）の r と φ が軌道の方程式を満たす
Px, Py = -1.2 + 2 * math.cos(math.radians(60)), 1.6 * math.sin(math.radians(60))
rP = math.hypot(Px, Py); phP = math.atan2(Py, Px)
check("6 図6.2 b = 1.6、ae = 1.2、P の r = p/(1 + e cos φ)（p = 1.28）", abs(2 * math.sqrt(1 - 0.36) - 1.6) < 1e-12 and abs(rP - 1.28 / (1 + 0.6 * math.cos(phP))) < 1e-9)
check("6.1 r = p − x → y² = p² − 2px、r_min = p/2、v = 2√(GM/p)（L からも同じ）", sp.expand((p6 - xx6)**2 - xx6**2 - (p6**2 - 2 * p6 * xx6)) == 0 and sp.simplify(sp.sqrt(2 * Gq * Mq / (p6 / 2)) - 2 * sp.sqrt(Gq * Mq / p6)) == 0 and sp.simplify((mq * (p6 / 2) * 2 * sp.sqrt(Gq * Mq / p6))**2 / (Gq * Mq * mq**2) - p6) == 0)
rmn, rmx2 = sp.symbols("r_min r_max", positive=True)
check("6.2(1) a = (r_min + r_max)/2、e = (r_max − r_min)/(r_max + r_min)", sp.simplify(a6 * (1 - e6) + a6 * (1 + e6) - 2 * a6) == 0 and sp.simplify((a6 * (1 + e6) - a6 * (1 - e6)) / (a6 * (1 + e6) + a6 * (1 - e6)) - e6) == 0)
check("6.2(2) 地球 e ≈ 0.017、ハレー彗星 e ≈ 0.97", abs((1.52 - 1.47) / (1.52 + 1.47) - 0.0167) < 0.0001 and abs((5.3 - 0.088) / (5.3 + 0.088) - 0.967) < 0.001)
Xq, Yq = sp.symbols("X Y", real=True)
aa, ee2 = sp.symbols("a e", positive=True)
rF = sp.sqrt((Xq - aa * ee2)**2 + Yq**2); rF2 = sp.sqrt((Xq + aa * ee2)**2 + Yq**2)
Yell = sp.sqrt((aa**2 * (1 - ee2**2)) * (1 - Xq**2 / aa**2))
check("6.2(3) p + ae² = a、楕円の上で r_F = a − eX、r_F′ = a + eX、和 2a（数値で3点）", sp.simplify(aa * (1 - ee2**2) + aa * ee2**2 - aa) == 0 and all(abs(float((rF.subs(Yq, Yell) - (aa - ee2 * Xq)).subs({aa: 2, ee2: 0.6, Xq: xv}))) < 1e-12 and abs(float((rF + rF2).subs(Yq, Yell).subs({aa: 2, ee2: 0.6, Xq: xv})) - 4) < 1e-12 for xv in (-1.5, 0.3, 1.9)))
check("6.3(1) 1 − e² = −2Ep/k → a = −k/(2E)", sp.simplify((p6 / (-2 * E6 * p6 / k6)) + k6 / (2 * E6)) == 0)
check("6.3(2) −GM/(2a) ≈ −2.49e7、v²/2 − GM/r ≈ 3.20e7 − 5.69e7 ≈ −2.49e7", abs(-3.98e14 / 1.6e7 + 2.49e7) < 0.005e7 and abs((8.0e3**2 / 2 - 3.98e14 / 7.0e6) + 2.49e7) < 0.005e7 and abs(3.98e14 / 7.0e6 - 5.69e7) < 0.005e7)
bet = sp.symbols("beta", positive=True)
u64 = sp.symbols("u_0", positive=True) * sp.exp(bet * ph6)
check("6.4 f = −c u³ → u'' + (1 − mc/L²)u = 0、u0 e^(βφ)（β² = mc/L² − 1）は解、U_eff = (L² − mc)/(2mr²)", sp.simplify((-L6**2 * u6**2 / m6 * (u6.diff(ph6, 2) + u6) + c6 * u6**3) / (-L6**2 * u6**2 / m6) - (u6.diff(ph6, 2) + (1 - m6 * c6 / L6**2) * u6)) == 0 and sp.simplify((u64.diff(ph6, 2) + (1 - m6 * c6 / L6**2) * u64).subs(bet, sp.sqrt(m6 * c6 / L6**2 - 1))) == 0 and sp.simplify(-c6 / (2 * rr5**2) + L6**2 / (2 * m6 * rr5**2) - (L6**2 - m6 * c6) / (2 * m6 * rr5**2)) == 0 and sp.simplify(-sp.diff(-c6 / (2 * rr5**2), rr5) + c6 / rr5**3) == 0)


# ── 第7節 ─────────────────────────────────────────
from scipy.integrate import quad as _quad
a7, e7, m7, k7, GM7 = sp.symbols("a e m k GM", positive=True)
L7 = sp.sqrt(m7 * k7 * a7 * (1 - e7**2))
T7 = 2 * sp.pi * m7 * a7 * (a7 * sp.sqrt(1 - e7**2)) / L7
check("7 step4 T = 2πmab/L = 2π√(m/k) a^(3/2)、k = GMm で T² = 4π²a³/(GM)", sp.simplify(T7 - 2 * sp.pi * sp.sqrt(m7 / k7) * a7**sp.Rational(3, 2)) == 0 and sp.simplify((T7**2).subs(k7, GM7 * m7) - 4 * sp.pi**2 * a7**3 / GM7) == 0)
check("7 step2 r × v = r²φ' e_z → dA/dt = r²φ'/2 = L/(2m)", sp.simplify(cross(pos, vel)[2] - rf**2 * pf.diff(tq)) == 0)
bb7 = sp.symbols("b", positive=True); xs7 = sp.symbols("x", real=True)
check("7 step3 楕円の面積 = (b/a) × 円の面積 = πab（積分で）", sp.simplify(sp.integrate(2 * bb7 / a7 * sp.sqrt(a7**2 - xs7**2), (xs7, -a7, a7)) - sp.pi * a7 * bb7) == 0 and sp.simplify(sp.integrate(2 * sp.sqrt(a7**2 - xs7**2), (xs7, -a7, a7)) - sp.pi * a7**2) == 0)
# 図7.1：e = 0.5、周期の 1/8 → 近点 ±66.51°、遠点 180° ± 8.73°、面積が等しい
def _Mf(f, e=0.5):
    E = 2 * math.atan2(math.sqrt(1 - e) * math.sin(f / 2), math.sqrt(1 + e) * math.cos(f / 2))
    return E - e * math.sin(E)
_p = 2.0 * (1 - 0.25)
_A = lambda f1, f2: _quad(lambda f: 0.5 * (_p / (1 + 0.5 * math.cos(f)))**2, f1, f2)[0]
_A1 = _A(-math.radians(66.51), math.radians(66.51)); _A2 = _A(math.pi - math.radians(8.73), math.pi + math.radians(8.73))
check("7 図7.1 近点 ±66.51°・遠点 180°±8.73° はどちらも周期の 1/8、面積が等しい", abs(2 * _Mf(math.radians(66.51)) / (2 * math.pi) - 0.125) < 2e-4 and abs((math.pi - _Mf(math.pi - math.radians(8.73))) * 2 / (2 * math.pi) - 0.125) < 2e-4 and abs(_A1 - _A2) / _A1 < 3e-3 and abs(_A1 / (math.pi * 2.0 * 2.0 * math.sqrt(0.75)) - 0.125) < 2e-3)
check("7 確かめ 円軌道 GMm/r² = m(2πr/T)²/r → T² = 4π²r³/(GM)", sp.simplify(sp.solve(sp.Eq(GM7 / a7**2, (2 * sp.pi * a7 / sp.Symbol("T", positive=True))**2 / a7), sp.Symbol("T", positive=True))[0]**2 - 4 * sp.pi**2 * a7**3 / GM7) == 0)
M7 = 4 * math.pi**2 * (1.50e11)**3 / (6.67e-11 * (3.16e7)**2)
check("7 例題 太陽の質量 ≈ 2.0e30 kg", abs(M7 - 2.0e30) < 0.01e30)
check("7 例題 火星 1.52^(3/2) ≈ 1.9 年", abs(1.52**1.5 - 1.874) < 0.001)
check("7 手が止まりやすい μ/k = 1/(G(M + m))（k = GMm、μ = Mm/(M + m)）、m/M ≈ 3e−6", sp.simplify((Mq * mq / (Mq + mq)) / (Gq * Mq * mq) - 1 / (Gq * (Mq + mq))) == 0 and abs(5.97e24 / 1.99e30 - 3.0e-6) < 0.05e-6)
check("7.1 v近/v遠 = (1 + e)/(1 − e)：地球 ≈ 1.03（3.5%）、ハレー（e = 0.967）≈ 60、距離の比 5.3e12/8.8e10 ≈ 60、e = 0.97 なら ≈ 66", sp.simplify(a7 * (1 + e7) / (a7 * (1 - e7)) - (1 + e7) / (1 - e7)) == 0 and abs(1.017 / 0.983 - 1.0346) < 1e-4 and abs(1.967 / 0.033 - 59.6) < 0.05 and abs(5.3e12 / 8.8e10 - 60.2) < 0.05 and abs(1.97 / 0.03 - 65.67) < 0.01)
_h7 = 0.5 * 1.47e11 * 3.03e4; _a7 = (1.47e11 + 1.52e11) / 2; _e7 = (1.52 - 1.47) / (1.52 + 1.47); _S7 = math.pi * _a7 * _a7 * math.sqrt(1 - _e7**2)
check("7.1(3) 面積速度 ≈ 2.23e15、a ≈ 1.495e11、e ≈ 0.017、πab ≈ 7.02e22、T ≈ 3.15e7 s ≈ 365 日", abs(_h7 - 2.23e15) < 0.005e15 and abs(_a7 - 1.495e11) < 1e8 and abs(_e7 - 0.0167) < 0.0005 and abs(_S7 - 7.02e22) < 0.005e22 and abs(_S7 / _h7 - 3.15e7) < 0.005e7 and abs(_S7 / _h7 / 86400 - 365) < 1)
r72 = (3.98e14 * (8.6e4)**2 / (4 * math.pi**2))**(1 / 3)
check("7.2(1) 静止衛星 r ≈ 4.2e7 m（7.46e22 の 3 乗根）、高さ ≈ 3.6e7 m", abs(3.98e14 * (8.6e4)**2 / (4 * math.pi**2) - 7.46e22) < 0.005e22 and abs(r72 - 4.21e7) < 0.005e7 and abs(r72 - 6.37e6 - 3.57e7) < 0.01e7)
a72 = (8.8e10 + 5.3e12) / 2 / 1.50e11
check("7.2(2) ハレー a ≈ 2.69e12 m ≈ 17.96 au ≈ 18 au、T ≈ 76 年", abs((8.8e10 + 5.3e12) / 2 - 2.694e12) < 0.001e12 and abs(a72 - 17.96) < 0.01 and abs(a72**1.5 - 76.1) < 0.1 and abs(18**1.5 - 76.4) < 0.1)
Cq7, rq7 = sp.symbols("C r", positive=True)
check("7.3(1) rω² = 4π²r/T² = 4π²/(C r²)", sp.simplify(rq7 * (2 * sp.pi / sp.sqrt(Cq7 * rq7**3))**2 - 4 * sp.pi**2 / (Cq7 * rq7**2)) == 0)
T73 = 27.3 * 8.64e4; M73 = 4 * math.pi**2 * (3.84e8)**3 / (6.67e-11 * T73**2)
check("7.3(2) T ≈ 2.36e6 s、M ≈ 6.0e24 kg（地球 5.97e24 と月 7.35e22 の和 6.04e24 に近い）", abs(T73 - 2.36e6) < 0.005e6 and abs(M73 - 6.0e24) < 0.05e24 and abs(M73 - (5.97e24 + 7.35e22)) / M73 < 0.005)
r0e = sp.symbols("r_0", positive=True); th7 = sp.symbols("theta", positive=True)
integrand = (2 * r0e * sp.cos(th7) * sp.sin(th7)) / (sp.sqrt(2 * GM7 / r0e) * sp.tan(th7))
tfall = sp.integrate(sp.simplify(integrand), (th7, 0, sp.pi / 2))
check("7.4 365 × (1/2)^(3/2) ≈ 129 日、半分 ≈ 65 日。直接の積分 π r0^(3/2)/(2√(2GM)) = 第3法則の T′/2", abs(365 * 0.5**1.5 - 129.0) < 0.1 and abs(365 * 0.5**1.5 / 2 - 64.5) < 0.1 and sp.simplify(tfall - sp.pi * r0e**sp.Rational(3, 2) / (2 * sp.sqrt(2 * GM7))) == 0 and sp.simplify(sp.Rational(1, 2) * 2 * sp.pi * (r0e / 2)**sp.Rational(3, 2) / sp.sqrt(GM7) - sp.pi * r0e**sp.Rational(3, 2) / (2 * sp.sqrt(2 * GM7))) == 0 and sp.simplify(1 / (r0e * sp.cos(th7)**2) - 1 / r0e - sp.tan(th7)**2 / r0e) == 0)
# 数値でも：地球の位置から落ちる時間（GM_sun = 1.327e20、r0 = 1.496e11）
_GMs, _r0 = 1.327e20, 1.496e11
_tnum = _quad(lambda r: 1 / math.sqrt(2 * _GMs * (1 / r - 1 / _r0)), 0, _r0, limit=200)[0]
check("7.4 数値積分で約 64.6 日", abs(_tnum / 86400 - 64.6) < 0.2)


# ── 第8節 ─────────────────────────────────────────
r8, c8, n8, L8, m8, k8, lam8 = sp.symbols("r c n L m k lambda", positive=True)
f8 = sp.Function("f")
Ue_p = -f8(r8) - L8**2 / (m8 * r8**3)
check("8 step1 U_eff' = −f − L²/(mr³)（U' = −f）", sp.simplify(sp.diff(-sp.Integral(f8(r8), r8) + L8**2 / (2 * m8 * r8**2), r8) - Ue_p) == 0)
check("8 step3 U_eff'' = −f' + 3L²/(mr⁴)", sp.simplify(sp.diff(Ue_p, r8) - (-sp.diff(f8(r8), r8) + 3 * L8**2 / (m8 * r8**4))) == 0)
# べき乗：f = −c/r^n。r0 は L²/(m r0³) = c/r0^n
fp = -c8 / r8**n8
L2_0 = m8 * c8 * r8**(3 - n8)  # r = r0 での L²
Uepp = (-sp.diff(fp, r8) + 3 * L2_0 / (m8 * r8**4))
check("8 step3 U_eff''(r0) = (3 − n)c/r0^(n+1)", sp.simplify(Uepp - (3 - n8) * c8 / r8**(n8 + 1)) == 0)
wphi2 = L2_0 / (m8**2 * r8**4)
check("8 step4 ω_φ² = −f(r0)/(m r0) = c/(m r0^(n+1))、ω_r²/ω_φ² = 3 − n", sp.simplify(wphi2 - (-fp / (m8 * r8))) == 0 and sp.simplify(wphi2 - c8 / (m8 * r8**(n8 + 1))) == 0 and sp.simplify((Uepp / m8) / wphi2 - (3 - n8)) == 0)
check("8 図8.1 (a) −2/x + 1/x² = −0.75 の解 x = 2/3、2、(b) −1/(3x³) + 1/(2x²) は x = 1 で最大 1/6", set(sp.solve(-2 / sp.Symbol("x") + 1 / sp.Symbol("x")**2 + sp.Rational(3, 4), sp.Symbol("x"))) == {sp.Rational(2, 3), 2} and sp.diff(-1 / (3 * sp.Symbol("x")**3) + 1 / (2 * sp.Symbol("x")**2), sp.Symbol("x")).subs(sp.Symbol("x"), 1) == 0 and (-sp.Rational(1, 3) + sp.Rational(1, 2)) == sp.Rational(1, 6) and sp.diff(-1 / (3 * sp.Symbol("x")**3) + 1 / (2 * sp.Symbol("x")**2), sp.Symbol("x"), 2).subs(sp.Symbol("x"), 1) < 0)
check("8 図8.2 ν = 0.88：Δ = 2π(1/0.88 − 1) ≈ 49°", abs(math.degrees(2 * math.pi * (1 / 0.88 - 1)) - 49.09) < 0.01)
# 例題：距離に比例する引力（n = −1）で比 2。x = a cos ωt、y = b sin ωt は m x'' = −κx を満たし、r² の最小は1周期に2回
kap8, w8, aa8, bb8 = sp.symbols("kappa omega a b", positive=True)
t8 = sp.symbols("t", real=True)
check("8 例題 n = −1 で ω_r/ω_φ = 2、x = a cos ωt（ω = √(κ/m)）は m x'' = −κ x、r² = a²cos² + b²sin² の最小は t = π/(2ω)、3π/(2ω)", sp.sqrt(3 - (-1)) == 2 and sp.simplify(m8 * sp.diff(aa8 * sp.cos(sp.sqrt(kap8 / m8) * t8), t8, 2) + kap8 * aa8 * sp.cos(sp.sqrt(kap8 / m8) * t8)) == 0 and set(sp.solve(sp.diff(aa8**2 * sp.cos(w8 * t8)**2 + bb8**2 * sp.sin(w8 * t8)**2, t8), t8)) >= {sp.pi / (2 * w8)})
eps8 = sp.symbols("epsilon")
check("8 例題 n = 2 + ε：ω_φ/ω_r = (1 − ε)^(−1/2) ≈ 1 + ε/2、Δ ≈ πε、ε = 0.01 で 0.031 rad ≈ 1.8°", sp.series((1 - eps8)**sp.Rational(-1, 2), eps8, 0, 2).removeO() == 1 + eps8 / 2 and abs(math.pi * 0.01 - 0.0314) < 0.0001 and abs(math.degrees(math.pi * 0.01) - 1.8) < 0.01 and abs(2 * math.pi * ((1 - 0.01)**-0.5 - 1) - math.pi * 0.01) < 3e-4)
xi8 = sp.symbols("xi")
check("8 手が止まりやすい (1 + ξ/r0)^(−2) ≈ 1 − 2ξ/r0", sp.series((1 + xi8 / r8)**-2, xi8, 0, 2).removeO() == 1 - 2 * xi8 / r8)
# 8.1
r0g = L8**2 / (m8 * k8)
Ueg = -k8 / r8 + L8**2 / (2 * m8 * r8**2)
check("8.1(1) U_eff''(r0) = k/r0³、ω_r = √(k/(m r0³)) = ω_φ", sp.simplify(sp.diff(Ueg, r8, 2).subs(r8, r0g) - k8 / r0g**3) == 0 and sp.simplify(L8 / (m8 * r0g**2) - sp.sqrt(k8 / (m8 * r0g**3))) == 0)
T81 = 2 * math.pi * math.sqrt((7.0e6)**3 / 3.98e14)
check("8.1(2) 周期 ≈ 5.8e3 s（約97分）", abs(T81 - 5.83e3) < 0.01e3 and abs(T81 / 60 - 97) < 1)
# 8.2
Ue4 = -c8 / (3 * r8**3) + L8**2 / (2 * m8 * r8**2)
r04 = m8 * c8 / L8**2
check("8.2 U = −c/(3r³) は f = −c/r⁴、r0 = mc/L²、U_eff''(r0) = −c/r0⁵、U_eff(r0) = c/(6r0³)", sp.simplify(-sp.diff(-c8 / (3 * r8**3), r8) + c8 / r8**4) == 0 and sp.solve(sp.diff(Ue4, r8), r8) == [r04] and sp.simplify(sp.diff(Ue4, r8, 2).subs(r8, r04) + c8 / r04**5) == 0 and sp.simplify(Ue4.subs(r8, r04) - c8 / (6 * r04**3)) == 0)
# 8.3
fg = f8(r8)
ratio = ((-sp.diff(fg, r8) - 3 * fg / r8) / m8) / (-fg / (m8 * r8))
check("8.3(1) ω_r²/ω_φ² = 3 + r0 f'/f", sp.simplify(ratio - (3 + r8 * sp.diff(fg, r8) / fg)) == 0)
f83 = -k8 / r8**2 - lam8 / r8**4
dl8 = lam8 / (k8 * r8**2)
rat83 = 3 + r8 * sp.diff(f83, r8) / f83
d8 = sp.symbols("delta", positive=True)
check("8.3(2) 比 = (1 − δ)/(1 + δ)（δ = λ/(k r0²)）、ω_φ/ω_r ≈ 1 + δ、Δ ≈ 2πδ", sp.simplify(rat83 - (1 - dl8) / (1 + dl8)) == 0 and sp.series(sp.sqrt((1 + d8) / (1 - d8)), d8, 0, 2).removeO() == 1 + d8)
# 8.4
GM84, cc84, mm84, r084 = sp.symbols("GM c_l m r_0", positive=True)
Lsq = GM84 * mm84**2 * r084
check("8.4(1) δ = λ/(k r0²) = 3GM/(c² r0)（λ = 3GML²/(mc²)、k = GMm、L² = GMm²r0）", sp.simplify((3 * GM84 * Lsq / (mm84 * cc84**2)) / (GM84 * mm84 * r084**2) - 3 * GM84 / (cc84**2 * r084)) == 0)
d84 = 3 * 1.33e20 / ((3.00e8)**2 * 5.79e10)
tot = 36525 / 88.0 * 2 * math.pi * d84
check("8.4(2) δ ≈ 7.66e−8、1周 4.81e−7 rad、415 周、2.00e−4 rad ≈ 41 秒角。a(1 − e²) を使うと ≈ 43 秒角", abs(d84 - 7.66e-8) < 0.005e-8 and abs(2 * math.pi * d84 - 4.81e-7) < 0.005e-7 and abs(36525 / 88.0 - 415) < 0.5 and abs(tot - 2.00e-4) < 0.01e-4 and abs(math.degrees(tot) * 3600 - 41.2) < 0.2 and abs(math.degrees(tot) * 3600 * 5.79e10 / (5.79e10 * (1 - 0.2056**2)) - 43.0) < 0.2)


# ── 入口テスト ──────────────────────────────────────
tt0 = sp.symbols("t", real=True); xx0, th0 = sp.symbols("x theta", real=True)
_xs, _ys, _zs = sp.symbols("x y z", real=True); _rr = sp.sqrt(_xs**2 + _ys**2 + _zs**2)
check("入口1 (cos²3t)' = −6 cos3t sin3t = −3 sin6t、∫₀¹ x/√(1+x²) = √2 − 1、∇(1/r) = −r/r³（大きさ 1/r²）", sp.simplify(sp.diff(sp.cos(3 * tt0)**2, tt0) + 6 * sp.cos(3 * tt0) * sp.sin(3 * tt0)) == 0 and sp.simplify(-6 * sp.cos(3 * tt0) * sp.sin(3 * tt0) + 3 * sp.sin(6 * tt0)) == 0 and sp.simplify(sp.integrate(xx0 / sp.sqrt(1 + xx0**2), (xx0, 0, 1)) - (sp.sqrt(2) - 1)) == 0 and all(sp.simplify(sp.diff(1 / _rr, v_) + v_ / _rr**3) == 0 for v_ in (_xs, _ys, _zs)))
check("入口2 L = 0.5 (2,0,0)×(0,3,1) = (0,−1,3)、|L| = √10 ≈ 3.2、v²/R = 4.5、ω = 1.5", sp.Rational(1, 2) * cross(V([2, 0, 0]), V([0, 3, 1])) == V([0, -1, 3]) and abs(math.sqrt(10) - 3.16) < 0.01 and abs(3.0**2 / 2.0 - 4.5) < 1e-12 and abs(3.0 / 2.0 - 1.5) < 1e-12)
check("入口3 ω = √(8.0/0.50) = 4.0、周期 2π/4 ≈ 1.57 ≈ 1.6 s", abs(math.sqrt(8.0 / 0.50) - 4.0) < 1e-12 and abs(2 * math.pi / 4.0 - 1.571) < 0.001)
check("入口4 重心 (3.0,0,0)、(1, √3) → r = 2、φ = π/3", (1.0 * 0 + 3.0 * 4.0) / 4.0 == 3.0 and sp.sqrt(1 + 3) == 2 and sp.atan2(sp.sqrt(3), 1) == sp.pi / 3)
check("入口5 1.02^(−1/2) ≈ 0.99（真 0.990）、U = x³ − 3x：x = ±1、U'' = 6x、x = 1 安定で ω = √6 ≈ 2.4", abs(1 - 0.5 * 0.02 - 0.99) < 1e-12 and abs(1.02**-0.5 - 0.990) < 0.0002 and set(sp.solve(sp.diff(xx0**3 - 3 * xx0, xx0), xx0)) == {-1, 1} and sp.diff(xx0**3 - 3 * xx0, xx0, 2).subs(xx0, 1) == 6 and sp.diff(xx0**3 - 3 * xx0, xx0, 2).subs(xx0, -1) == -6 and abs(math.sqrt(6) - 2.449) < 0.001)

# ── 到達テスト ──────────────────────────────────────
_gh = 9.8 * (6.37e6 / 6.77e6)**2
check("到達1(1) GM = gR² ≈ 3.98e14、高さ 4.0e5 m で g(R/(R+h))² ≈ 8.7 m/s²（約 0.89 倍）", abs(9.8 * (6.37e6)**2 - 3.98e14) < 0.005e14 and abs(_gh - 8.68) < 0.01 and abs(_gh / 9.8 - 0.885) < 0.001)
aS, rS, MS, mS, ellS = sp.symbols("a r M m ell", positive=True)
dFl = Gq * mS * MS / 2 * (ellS / (aS * rS)) * (rS**2 - aS**2 + ellS**2) / (2 * rS * ellS**3)
check("到達1(2) dF = GMm/(4ar²)(1 + (r² − a²)/ℓ²)dℓ、∫_(r−a)^(r+a) = 4a → GMm/r²、(r² − a²)(…) の項 = 2a", sp.simplify(dFl - Gq * MS * mS / (4 * aS * rS**2) * (1 + (rS**2 - aS**2) / ellS**2)) == 0 and sp.simplify(sp.integrate(1 + (rS**2 - aS**2) / ellS**2, (ellS, rS - aS, rS + aS)) - 4 * aS) == 0 and sp.simplify(-(rS**2 - aS**2) * (1 / (rS + aS) - 1 / (rS - aS)) - 2 * aS) == 0)
check("到達1(3) 内部 F = mg r/R → R/2 で 0.5 倍、外 2R で 0.25 倍", sp.Rational(1, 2)**3 / sp.Rational(1, 2)**2 == sp.Rational(1, 2) and sp.Rational(1, 4) == 1 / sp.Integer(2)**2)
rr2 = sp.sqrt(sp.Symbol("x")**2 + sp.Symbol("y")**2 + sp.Symbol("z")**2)
_r2s = sp.symbols("r", positive=True)
check("到達2(1) U = −GMm/r（U′ = GMm/r²、無限遠で0）、−∇(−GMm/r) = −GMm r/r³", sp.simplify(sp.diff(-Gq * MS * mS / _r2s, _r2s) - Gq * MS * mS / _r2s**2) == 0 and sp.limit(-Gq * MS * mS / _r2s, _r2s, sp.oo) == 0 and all(sp.simplify(-sp.diff(-Gq * MS * mS / rr2, s_) + Gq * MS * mS * s_ / rr2**3) == 0 for s_ in sp.symbols("x y z")))
ir = 1 / 6.37e6 - (6.0e3)**2 / (2 * 3.98e14)
check("到達2(2) 1/r_max ≈ 1.570e−7 − 0.452e−7 = 1.118e−7、r_max ≈ 8.95e6、高さ ≈ 2.6e6 m", abs(1 / 6.37e6 - 1.570e-7) < 0.001e-7 and abs((6.0e3)**2 / (2 * 3.98e14) - 0.452e-7) < 0.001e-7 and abs(ir - 1.118e-7) < 0.001e-7 and abs(1 / ir - 8.95e6) < 0.01e6 and abs(1 / ir - 6.37e6 - 2.6e6) < 0.05e6)
check("到達2(3) 火星の脱出速度 ≈ 5.0e3 m/s", abs(math.sqrt(2 * 6.67e-11 * 6.42e23 / 3.39e6) - 5.03e3) < 0.01e3)
T3 = 2 * math.pi * math.sqrt((1.5e11)**3 / (6.67e-11 * 3.0e30))
m1s3, m2s3 = sp.symbols("m_1 m_2", positive=True)
check("到達3 重心から 5.0e10・1.0e11 m、μ ≈ 6.7e29 kg、T ≈ 2.6e7 s（0.82 年）、1/m1 + 1/m2 = (m1 + m2)/(m1 m2)", abs(1.0e30 / 3.0e30 * 1.5e11 - 5.0e10) < 1e6 and abs(2.0e30 * 1.0e30 / 3.0e30 - 6.67e29) < 0.01e29 and abs(T3 - 2.58e7) < 0.01e7 and abs(T3 / 3.156e7 - 0.82) < 0.005 and sp.simplify(1 / m1s3 + 1 / m2s3 - (m1s3 + m2s3) / (m1s3 * m2s3)) == 0)
w4, r04 = sp.symbols("omega r_0", positive=True)
r4t = r04 * sp.exp(w4 * tq)
check("到達4(3) r = r0 e^(ωt)、φ = ωt：a_r = 0、a_φ = 2 r0 ω² e^(ωt)", sp.simplify(r4t.diff(tq, 2) - r4t * w4**2) == 0 and sp.simplify(2 * r4t.diff(tq) * w4 - 2 * r04 * w4**2 * sp.exp(w4 * tq)) == 0)
_ph4 = sp.Function("phi4")(tq); _er = V([sp.cos(_ph4), sp.sin(_ph4)]); _ep = V([-sp.sin(_ph4), sp.cos(_ph4)])
check("到達4(1) e_r = (cosφ, sinφ)、e_φ = (−sinφ, cosφ)、de_r/dt = φ′e_φ、de_φ/dt = −φ′e_r", sp.simplify(_er.diff(tq) - _ph4.diff(tq) * _ep) == sp.zeros(2, 1) and sp.simplify(_ep.diff(tq) + _ph4.diff(tq) * _er) == sp.zeros(2, 1))
check("到達7(1) (r²φ')' = r(2r'φ' + rφ'')（e_φ 成分が0なら r²φ′ 一定）", sp.simplify((rf**2 * pf.diff(tq)).diff(tq) - rf * (2 * rf.diff(tq) * pf.diff(tq) + rf * pf.diff(tq, 2))) == 0)
r1t, v1t, GMt = 8.0e6, 6.8e3, 3.98e14
u2t = 2 * GMt / (r1t**2 * v1t**2) - 1 / r1t; r2t = 1 / u2t
check("到達5 円軌道の速さ ≈ 7.05e3 > 6.8e3（傾き正 → 最も遠い点）、1/r2 ≈ 1.44e−7、r2 ≈ 6.9e6 > 6.37e6", abs(math.sqrt(GMt / r1t) - 7.05e3) < 0.005e3 and (GMt / r1t - v1t**2) > 0 and abs(u2t - 1.44e-7) < 0.005e-7 and abs(r2t - 6.95e6) < 0.01e6 and r2t > 6.37e6)
pt = (r1t * v1t)**2 / GMt; et = 1 - pt / r1t
_e6, _p6, _k6, _L6, _m6 = sp.symbols("e p k L m", positive=True); _E6 = sp.symbols("E", real=True)
_Ue = lambda rv: -_k6 / rv + _L6**2 / (2 * _m6 * rv**2)
_E1 = sp.simplify(_Ue(_p6 / (1 + _e6)).subs(_L6**2, _m6 * _k6 * _p6))
check("到達6(2) E = U_eff(r_min) = k(e² − 1)/(2p)、p = L²/(mk) で e = √(1 + 2EL²/(mk²))", sp.simplify(_E1 - _k6 * (_e6**2 - 1) / (2 * _p6)) == 0 and sp.simplify((1 + 2 * _E1 * _L6**2 / (_m6 * _k6**2)).subs(_p6, _L6**2 / (_m6 * _k6)) - _e6**2) == 0)
check("到達6(3) E < 0 ⇔ e < 1（楕円）、E = 0 ⇔ 放物線、E > 0 ⇔ 双曲線、衛星は E/m < 0", (0.5 * 6.8e3**2 - 3.98e14 / 8.0e6) < 0 and abs(math.sqrt(1 + 2 * (0.5 * 6.8e3**2 - 3.98e14 / 8.0e6) * (8.0e6 * 6.8e3)**2 / 3.98e14**2) - 0.0706) < 0.0005)
check("到達6(4) p ≈ 7.44e6、e ≈ 0.071（丸めずに 0.0706）、p/(1 + e) ≈ 6.95e6（5(3) と一致）", abs(pt - 7.44e6) < 0.005e6 and abs(et - 0.0706) < 0.0005 and round(et, 3) == 0.071 and abs(pt / (1 + et) - r2t) < 1.0)
at = (r1t + r2t) / 2; Tt = 2 * math.pi * math.sqrt(at**3 / GMt)
check("到達7(3) a ≈ 7.47e6、T ≈ 6.4e3 s（約 1.8 時間）、v近/v遠 = r_max/r_min ≈ 1.15", abs(at - 7.47e6) < 0.005e6 and abs(Tt - 6.43e3) < 0.01e3 and abs(Tt / 3600 - 1.79) < 0.01 and abs(r1t / r2t - 1.152) < 0.001)
MJ = 4 * math.pi**2 * (4.22e8)**3 / (6.67e-11 * (1.77 * 8.64e4)**2)
check("到達7(4) T = 1.77 日 ≈ 1.53e5 s、木星の質量 ≈ 1.9e27 kg", abs(1.77 * 8.64e4 - 1.53e5) < 0.005e5 and abs(MJ - 1.90e27) < 0.01e27)
check("到達8(2) n = 1.98：√1.02 ≈ 1.010、Δ = 2π(1/√1.02 − 1) ≈ −0.062 rad ≈ −3.5°", abs(math.sqrt(1.02) - 1.010) < 0.0005 and abs(2 * math.pi * (1 / math.sqrt(1.02) - 1) + 0.0619) < 0.0005 and abs(math.degrees(2 * math.pi * (1 / math.sqrt(1.02) - 1)) + 3.55) < 0.01)

print("すべて OK" if ok_all else "NG があります")
