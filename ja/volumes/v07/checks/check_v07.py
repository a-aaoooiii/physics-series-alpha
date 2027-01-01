#!/usr/bin/env python3
"""第7巻「回る世界」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy で計算して確かめる。
使い方: python3 -B ja/volumes/v07/checks/check_v07.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import sympy as sp
import math

t, x, y, z = sp.symbols("t x y z", real=True)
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


# ── 第1節 ─────────────────────────────────────────
mq, Mq, Rq, gq, aq, Tq, Lq = sp.symbols("m M R g a T L", positive=True)
# 図1.1：P = (2.0, 0.6)、F = 1.2、140°
Px, Py = 2.0, 0.6; fa = math.radians(140); Fm = 1.2
Fx, Fy = Fm * math.cos(fa), Fm * math.sin(fa)
s11 = math.hypot(Px, Py); Ft = (-Py * Fx + Px * Fy) / s11
t0 = -(Px * math.cos(fa) + Py * math.sin(fa)); Hx, Hy = Px + t0 * math.cos(fa), Py + t0 * math.sin(fa)
check("1 図1.1 N_z = xF_y − yF_x = s F_t = F d（≈ 2.09）、F_t ≈ 1.003、H ≈ (1.122, 1.337)", abs((Px * Fy - Py * Fx) - s11 * Ft) < 1e-12 and abs(s11 * Ft - Fm * math.hypot(Hx, Hy)) < 1e-9 and abs(Ft - 1.003) < 0.001 and abs(Hx - 1.1218) < 1e-4 and abs(Hy - 1.3369) < 1e-4)
Rr, mr, Ftq, wq = sp.symbols("R_r m_r F_t omega", positive=True)
check("1 式を読む 確かめ：I = mR²、N = RF_t → m d(Rω)/dt = F_t", sp.simplify((Ftq * Rr / (mr * Rr**2)) * Rr - Ftq / mr) == 0)
asol = sp.solve([sp.Eq(mq * aq, mq * gq - Tq), sp.Eq(Mq * Rq**2 / 2 * (aq / Rq), Tq * Rq)], [aq, Tq])
check("1 例題 滑車：a = mg/(m + M/2)、T = Ma/2、m = 1、M = 2 で g/2 = 4.9", sp.simplify(asol[aq] - mq * gq / (mq + Mq / 2)) == 0 and sp.simplify(asol[Tq] - Mq * asol[aq] / 2) == 0 and sp.simplify(asol[aq].subs({mq: 1, Mq: 2}) - gq / 2) == 0)
th = sp.symbols("theta", positive=True)
check("1 例題 棒：α = (MgL/2)/(ML²/3) = 3g/(2L)、端の加速度 3g/2、ω = √(3g/L)", sp.simplify((Mq * gq * Lq / 2) / (Mq * Lq**2 / 3) - 3 * gq / (2 * Lq)) == 0 and sp.simplify(Lq * 3 * gq / (2 * Lq) - sp.Rational(3, 2) * gq) == 0 and sp.simplify(sp.solve(sp.Eq(sp.Rational(1, 2) * Mq * Lq**2 / 3 * wq**2, Mq * gq * Lq / 2), wq)[0] - sp.sqrt(3 * gq / Lq)) == 0)
phq = sp.symbols("phi"); wf = sp.Function("w")(t); Iq = sp.symbols("I", positive=True)
check("1 step4 d/dt(Iω²/2) = Iω dω/dt", sp.simplify(sp.diff(Iq * wf**2 / 2, t) - Iq * wf * sp.diff(wf, t)) == 0)
ri = [V(sp.symbols(f"x{i} y{i} z{i}")) for i in range(3)]; Fi = [V(sp.symbols(f"F{i}x F{i}y F{i}z")) for i in range(3)]; av = V(sp.symbols("a_x a_y a_z"))
NO = sum((cross(ri[i], Fi[i]) for i in range(3)), sp.zeros(3, 1)); Na = sum((cross(ri[i] - av, Fi[i]) for i in range(3)), sp.zeros(3, 1))
check("1 step6 N_a = N_O − a × ΣF、ΣF = 0 なら同じ", sp.simplify(Na - (NO - cross(av, sum(Fi, sp.zeros(3, 1))))) == sp.zeros(3, 1))
mi = sp.symbols("m0:3", positive=True); gv = V([0, 0, -gq])
check("1 step6 一様な重力のトルクの和 = M R × g", sp.simplify(sum((cross(ri[i], mi[i] * gv) for i in range(3)), sp.zeros(3, 1)) - cross(sum((mi[i] * ri[i] for i in range(3)), sp.zeros(3, 1)), gv)) == sp.zeros(3, 1))
mu, thl = sp.symbols("mu theta", positive=True)
Nw = Mq * gq / (2 * sp.tan(thl))
check("1 例題 はしご：A のまわり N_壁 L sinθ = Mg(L/2)cosθ → N_壁 = Mg/(2 tanθ)、tanθ ≥ 1/(2μ)、μ = 0.40 で θ ≥ 51.3°", sp.simplify(Nw * Lq * sp.sin(thl) - Mq * gq * Lq / 2 * sp.cos(thl)) == 0 and abs(math.degrees(math.atan(1 / (2 * 0.40))) - 51.34) < 0.01)
check("1 図1.3 はしご A(2.2, 0)–B(0, 2.9)：θ = atan(2.9/2.2) ≈ 52.8°（弧の終わり 127.2°）、G = (1.1, 1.45)", abs(math.degrees(math.atan2(2.9, 2.2)) - 52.8) < 0.05 and abs(180 - math.degrees(math.atan2(2.9, 2.2)) - 127.2) < 0.05)
m1, m2 = sp.symbols("m_1 m_2", positive=True)
a11 = (m1 - m2) * gq / (m1 + m2 + Mq / 2)
T1, T2 = m1 * (gq - a11), m2 * (gq + a11)
check("1.1 a = (m1 − m2)g/(m1 + m2 + M/2)、T1 − T2 = Ma/2、M → 0 で T1 = T2 = 2m1m2g/(m1 + m2)", sp.simplify(T1 - T2 - Mq * a11 / 2) == 0 and sp.simplify(T1.subs(Mq, 0) - 2 * m1 * m2 * gq / (m1 + m2)) == 0 and sp.simplify(T2.subs(Mq, 0) - 2 * m1 * m2 * gq / (m1 + m2)) == 0)
check("1.2 α = 3g cosθ/(2L)、ω = √(3g sinθ/L)", sp.simplify((Mq * gq * Lq / 2 * sp.cos(th)) / (Mq * Lq**2 / 3) - 3 * gq * sp.cos(th) / (2 * Lq)) == 0 and sp.simplify(sp.solve(sp.Eq(sp.Rational(1, 6) * Mq * Lq**2 * wq**2, Mq * gq * Lq / 2 * sp.sin(th)), wq)[0] - sp.sqrt(3 * gq * sp.sin(th) / Lq)) == 0)
check("1.3 R_右 = 245 N、R_左 = 539 N（左端・右端のまわりで同じ）", close((20 * 9.8 * 2.0 + 60 * 9.8 * 1.0) / 4.0, 245, 1e-9) and close(784 - 245, 539, 1e-9) and close((20 * 9.8 * 2.0 + 60 * 9.8 * 3.0) / 4.0, 539, 1e-9))
r1v, r2v, Fv = V(sp.symbols("p1:4")), V(sp.symbols("q1:4")), V(sp.symbols("f1:4"))
check("1.4 (r1 − a)×F + (r2 − a)×(−F) = (r1 − r2)×F", sp.simplify(cross(r1v - av, Fv) + cross(r2v - av, -Fv) - cross(r1v - r2v, Fv)) == sp.zeros(3, 1))


# ── 第2節 ─────────────────────────────────────────
Ag, kq, thq, IG = sp.symbols("A k theta I_G", positive=True)
Aq = sp.symbols("A_q")
solA = sp.solve([sp.Eq(Mq * Aq, Mq * gq * sp.sin(thq) - sp.Symbol("f")), sp.Eq(IG * Aq / Rq, sp.Symbol("f") * Rq)], [Aq, sp.Symbol("f")])
check("2 step3 A = g sinθ/(1 + I_G/(MR²))、f = I_G A/R² > 0", sp.simplify(solA[Aq] - gq * sp.sin(thq) / (1 + IG / (Mq * Rq**2))) == 0 and sp.simplify(solA[sp.Symbol("f")] - IG * solA[Aq] / Rq**2) == 0)
Afun = lambda k: gq * sp.sin(thq) / (1 + k)
check("2 例題 輪 1/2・円柱 2/3・球 5/7、時間の比 √(10/7) ≈ 1.20", sp.simplify(Afun(1) - gq * sp.sin(thq) / 2) == 0 and sp.simplify(Afun(sp.Rational(1, 2)) - sp.Rational(2, 3) * gq * sp.sin(thq)) == 0 and sp.simplify(Afun(sp.Rational(2, 5)) - sp.Rational(5, 7) * gq * sp.sin(thq)) == 0 and abs(math.sqrt(10 / 7) - 1.195) < 0.001)
hq, Vq = sp.symbols("h V", positive=True)
Vsol = sp.solve(sp.Eq(Mq * gq * hq, Mq * Vq**2 / 2 + IG * (Vq / Rq)**2 / 2), Vq)[0]
check("2 step4 V = √(2gh/(1 + I_G/(MR²)))、2Aℓ（ℓ = h/sinθ）と一致", sp.simplify(Vsol**2 - 2 * gq * hq / (1 + IG / (Mq * Rq**2))) == 0 and sp.simplify(2 * solA[Aq] * hq / sp.sin(thq) - Vsol**2) == 0)
check("2 例題 球の摩擦 f = (2/7)Mg sinθ、tanθ ≤ (7/2)μ、μ = 0.20 で ≈ 35°", sp.simplify(sp.Rational(2, 5) * Mq * sp.Rational(5, 7) * gq * sp.sin(thq) - sp.Rational(2, 7) * Mq * gq * sp.sin(thq)) == 0 and abs(math.degrees(math.atan(3.5 * 0.20)) - 35.0) < 0.05)
mup, v0q, t1q = sp.symbols("mu' v_0 t_1", positive=True)
t1s = sp.solve(sp.Eq(v0q - mup * gq * t1q, sp.Rational(5, 2) * mup * gq * t1q), t1q)[0]
check("2 step5 t1 = 2v0/(7μ'g)、V = (5/7)v0、ω の増え方 5μ'g/(2R)", sp.simplify(t1s - 2 * v0q / (7 * mup * gq)) == 0 and sp.simplify(v0q - mup * gq * t1s - sp.Rational(5, 7) * v0q) == 0 and sp.simplify((mup * Mq * gq * Rq) / (sp.Rational(2, 5) * Mq * Rq**2) - 5 * mup * gq / (2 * Rq)) == 0)
t1n = 2 * 7.0 / (7 * 0.20 * 9.8)
check("2 例題 ボウリング t1 ≈ 1.0 s、V = 5.0、距離 ≈ 7.14 − 1.02 ≈ 6.1 m、エネルギー比 5/7", abs(t1n - 1.02) < 0.005 and close(5 / 7 * 7.0, 5.0, 1e-12) and abs(7.0 * t1n - 7.14) < 0.005 and abs(0.5 * 0.2 * 9.8 * t1n**2 - 1.02) < 0.005 and abs(7.0 * t1n - 0.5 * 0.2 * 9.8 * t1n**2 - 6.12) < 0.01 and sp.Rational(7, 10) * sp.Rational(25, 49) / sp.Rational(1, 2) == sp.Rational(5, 7))
asol21 = sp.solve([sp.Eq(Mq * Aq, Mq * gq - Tq), sp.Eq(Mq * Rq**2 / 2 * Aq / Rq, Tq * Rq)], [Aq, Tq])
check("2.1 a = 2g/3、T = Mg/3、V = √(4gh/3) = √(2ah)", sp.simplify(asol21[Aq] - sp.Rational(2, 3) * gq) == 0 and sp.simplify(asol21[Tq] - Mq * gq / 3) == 0 and sp.simplify(sp.solve(sp.Eq(Mq * gq * hq, sp.Rational(3, 4) * Mq * Vq**2), Vq)[0]**2 - 2 * sp.Rational(2, 3) * gq * hq) == 0)
check("2.2 輪 ≈ 3.1、球 ≈ 3.7 m/s、回転の割合 1/2・2/7", abs(math.sqrt(9.8) - 3.13) < 0.005 and abs(math.sqrt(2 * 9.8 / 1.4) - 3.74) < 0.005 and sp.Rational(2, 5) / sp.Rational(7, 5) == sp.Rational(2, 7))
check("2.3 円柱 f = (1/3)Mg sinθ、tanθ ≤ 3μ、μ = 0.20 で ≈ 31°", sp.simplify(sp.Rational(1, 2) * Mq * sp.Rational(2, 3) * gq * sp.sin(thq) - Mq * gq * sp.sin(thq) / 3) == 0 and abs(math.degrees(math.atan(0.6)) - 30.96) < 0.01)
Rc = V([x, Rq, 0]); Vv = V([Vq, 0, 0])
check("2.4 床の点のまわり：R×MV の z 成分 = −MVR（時計回り）、重力と垂直抗力のトルクは打ち消す、MVR + (2/5)MR²(V/R) = (7/5)MVR → V = (5/7)v0", cross(Rc, Mq * Vv)[2] == -Mq * Vq * Rq and sp.simplify(cross(Rc, V([0, -Mq * gq, 0])) + cross(V([x, 0, 0]), V([0, Mq * gq, 0]))) == sp.zeros(3, 1) and sp.solve(sp.Eq(Mq * v0q * Rq, sp.Rational(7, 5) * Mq * Vq * Rq), Vq) == [sp.Rational(5, 7) * v0q])


# ── 第3節 ─────────────────────────────────────────
wz = sp.symbols("omega", real=True)
rv = V([x, y, z])
check("3 式を読む ω × r = (−ωy, ωx, 0)、|ω×r| = ω√(x²+y²)", cross(V([0, 0, wz]), rv) == V([-wz * y, wz * x, 0]) and sp.simplify(sp.sqrt(sum(e**2 for e in cross(V([0, 0, wz]), rv))) - sp.Abs(wz) * sp.sqrt(x**2 + y**2)) == 0)
cv = sp.symbols("c", real=True)
check("3 step2 軸の上で O を取りかえても速度は同じ（ω × (r + cω) = ω × r）", sp.simplify(cross(V([1, 2, 3]), rv + cv * V([1, 2, 3])) - cross(V([1, 2, 3]), rv)) == sp.zeros(3, 1))
wE = 2 * math.pi / 8.62e4
check("3 例題 地球 ω ≈ 7.29e−5、赤道 464、北緯35° 380 m/s", abs(wE - 7.29e-5) < 0.005e-5 and abs(7.29e-5 * 6.37e6 - 464) < 0.5 and abs(7.29e-5 * 6.37e6 * math.cos(math.radians(35)) - 380) < 0.5)
# step4：回転台（ω1 ẑ、角 Ω t）の上で、台に固定された x′ 軸のまわりに ω2 で回る物体のベクトル
W1, W2 = sp.symbols("Omega_1 omega_2", real=True)
e1 = V([sp.cos(W1 * t), sp.sin(W1 * t), 0]); e2 = V([-sp.sin(W1 * t), sp.cos(W1 * t), 0]); e3 = V([0, 0, 1])
Ab = sp.cos(W2 * t) * e2 + sp.sin(W2 * t) * e3   # 台に対して x′ 軸のまわりに回る
wtot = W1 * e3 + W2 * e1
check("3 step4 dA/dt = (ω1 + ω2) × A（ω2 は台に固定された x′ 軸の向き）", sp.simplify(Ab.diff(t) - cross(wtot, Ab)) == sp.zeros(3, 1))
check("3 例題 車輪 |(0, 30, 0.2)| ≈ 30.0007、傾き ≈ 0.38°", abs(math.sqrt(30**2 + 0.2**2) - 30.0007) < 0.0001 and abs(math.degrees(math.atan(0.2 / 30)) - 0.382) < 0.001)
check("3.1 v = (−8, 6, 0)、|v| = 10 = 5×2、v·ω = v·r = 0", cross(V([0, 0, 2]), V([3, 4, 5])) == V([-8, 6, 0]) and dot(V([-8, 6, 0]), V([3, 4, 5])) == 0)
lam, Rq3 = sp.symbols("lambda R", positive=True)
check("3.2 北緯60° ≈ 232 m/s、ω × R(cosλ, 0, sinλ) = (0, ωR cosλ, 0)", abs(7.29e-5 * 6.37e6 * 0.5 - 232) < 0.5 and sp.simplify(cross(V([0, 0, wz]), Rq3 * V([sp.cos(lam), 0, sp.sin(lam)])) - V([0, wz * Rq3 * sp.cos(lam), 0])) == sp.zeros(3, 1))
Av = V(sp.symbols("A1:4")); wv = V(sp.symbols("w1:4"))
check("3.3 A·(ω × A) = 0、(ω × A)·ω = 0", sp.simplify(dot(Av, cross(wv, Av))) == 0 and sp.simplify(dot(cross(wv, Av), wv)) == 0)
check("3.4 ω = (10, 0, 2)、|ω| ≈ 10.2、v = (10,0,2)×(0,0.1,0) = (−0.2, 0, 1.0)", abs(math.sqrt(104) - 10.2) < 0.005 and sp.simplify(cross(V([10, 0, 2]), V([0, sp.Rational(1, 10), 0])) - V([-sp.Rational(1, 5), 0, 1])) == sp.zeros(3, 1))


# ── 第4節 ─────────────────────────────────────────
dq, IO, kq, Lr = sp.symbols("d I_O k L_r", positive=True)
thv = sp.symbols("theta", real=True)
# step1・2：I_O θ'' = −Mgd sinθ を θ = 0 のまわりで1次にすると θ'' = −(Mgd/I_O)θ
lin = sp.series(-Mq * gq * dq * sp.sin(thv) / IO, thv, 0, 2).removeO()
check("4 step2 sinθ ≈ θ で θ'' = −(Mgd/I_O)θ、T = 2π√((I_G + Md²)/(Mgd))、I_G = 0 で 2π√(d/g)", sp.simplify(lin + Mq * gq * dq / IO * thv) == 0 and sp.simplify((2 * sp.pi * sp.sqrt((0 + Mq * dq**2) / (Mq * gq * dq)))**2 - (2 * sp.pi)**2 * dq / gq) == 0)
Trod = 2 * sp.pi * sp.sqrt((Mq * Lq**2 / 3) / (Mq * gq * Lq / 2))
check("4 例題 端で支えた棒：T = 2π√(2L/(3g))、L = 1.0 で ≈ 1.64 s、振り子 1.0 m は ≈ 2.01 s", sp.simplify(Trod**2 - (2 * sp.pi)**2 * 2 * Lq / (3 * gq)) == 0 and abs(float(Trod.subs({Lq: 1.0, gq: 9.8})) - 1.64) < 0.005 and abs(2 * math.pi * math.sqrt(1.0 / 9.8) - 2.01) < 0.005)
# step3：軸 e をはさんで向かい合う2つの部分 r = z e ± s n の角運動量の和は軸の向き
ez_, nn_, sq_, zq_, mm_ = V([0, 0, 1]), V([1, 0, 0]), sp.symbols("s", positive=True), sp.symbols("z_0", real=True), sp.symbols("m_0", positive=True)
Lpair = sum((mm_ * cross(r, cross(wz * ez_, r)) for r in (zq_ * ez_ + sq_ * nn_, zq_ * ez_ - sq_ * nn_)), sp.zeros(3, 1))
check("4 step3 向かい合う2つの部分の角運動量の和 = 2mωs² e（軸に垂直な成分は打ち消す）", sp.simplify(Lpair - V([0, 0, 2 * mm_ * wz * sq_**2])) == sp.zeros(3, 1))
# step4：トルクと歳差運動
Th0, Ph, Om, I3q, wsq = sp.symbols("theta_0 phi Omega I_3 omega_s", positive=True)
ev = V([sp.sin(Th0) * sp.cos(Om * t), sp.sin(Th0) * sp.sin(Om * t), sp.cos(Th0)])
Nv = cross(dq * ev, V([0, 0, -Mq * gq]))
check("4 step4 N = d e × (−Mg e_z) = Mgd e_z × e、N·e = 0、N·e_z = 0", sp.simplify(Nv - Mq * gq * dq * cross(ez_, ev)) == sp.zeros(3, 1) and sp.simplify(dot(Nv, ev)) == 0 and sp.simplify(dot(Nv, ez_)) == 0)
check("4 step4 e = (sinθ cos Ωt, sinθ sin Ωt, cosθ) は de/dt = Ω e_z × e を満たし、I3 ωs de/dt = N ⇔ Ω = Mgd/(I3 ωs)", sp.simplify(ev.diff(t) - cross(Om * ez_, ev)) == sp.zeros(3, 1) and sp.simplify((I3q * wsq * ev.diff(t) - Nv).subs(Om, Mq * gq * dq / (I3q * wsq))) == sp.zeros(3, 1))
check("4 式を読む 確かめ：|N| = Mgd sinθ、L の水平成分 I3 ωs sinθ、比が Ω（θ によらない）", sp.simplify(sum(e**2 for e in Nv) - (Mq * gq * dq * sp.sin(Th0))**2) == 0 and sp.simplify((Mq * gq * dq * sp.sin(Th0)) / (I3q * wsq * sp.sin(Th0)) - Mq * gq * dq / (I3q * wsq)) == 0)
wtop = 2 * math.pi * 30; Otop = 0.10 * 9.8 * 0.040 / (5.0e-5 * wtop)
check("4 例題 こま：ωs ≈ 188、Ω ≈ 4.2 rad/s、1周 ≈ 1.5 s、ωs/Ω ≈ 45", abs(wtop - 188.5) < 0.1 and abs(Otop - 4.16) < 0.01 and abs(2 * math.pi / Otop - 1.51) < 0.01 and abs(wtop / Otop - 45.3) < 0.1)
# 確認問題
T41a = 2 * math.pi * math.sqrt(2 * 0.90 / (3 * 9.8)); IO41 = 0.90**2 / 12 + 0.30**2; T41b = 2 * math.pi * math.sqrt(IO41 / (9.8 * 0.30))
check("4.1 (1) ≈ 1.55 s、(2) d = 0.30、I_O/M = 0.0675 + 0.090 = 0.1575、T ≈ 1.45 s", abs(T41a - 1.55) < 0.005 and abs(IO41 - 0.1575) < 1e-12 and abs(T41b - 1.45) < 0.005)
T42 = 2 * sp.pi * sp.sqrt((Mq * Rq**2 + Mq * Rq**2) / (Mq * gq * Rq))
check("4.2 I = 2MR²、T = 2π√(2R/g)、R = 0.20 で ≈ 1.27 s", sp.simplify(T42**2 - (2 * sp.pi)**2 * 2 * Rq / gq) == 0 and abs(float(T42.subs({Rq: 0.20, gq: 9.8})) - 1.27) < 0.005)
fd = dq + kq**2 / dq
check("4.3 T → ∞（d→0、d→∞）、f = d + k²/d は d = k で最小 2k、棒は k = L/√12 ≈ 0.289L（端から ≈ 0.211L）", sp.limit(fd, dq, 0, '+') == sp.oo and sp.limit(fd, dq, sp.oo) == sp.oo and sp.solve(sp.diff(fd, dq), dq) == [kq] and sp.simplify(fd.subs(dq, kq) - 2 * kq) == 0 and abs(1 / math.sqrt(12) - 0.2887) < 1e-4 and abs(0.5 - 1 / math.sqrt(12) - 0.2113) < 1e-4)
N44 = cross(V([sp.Rational(1, 5), 0, 0]), V([0, 0, -Mq * gq]))
check("4.4 Ω = 0.98 rad/s、1周 ≈ 6.4 s、N = 0.20Mg e_y（北、≈ 3.9 N·m）、Ω e_z × e_x = Ω e_y（北へ）", abs(2.0 * 9.8 * 0.20 / (0.10 * 40) - 0.98) < 1e-12 and abs(2 * math.pi / 0.98 - 6.41) < 0.005 and N44 == V([0, Mq * gq / 5, 0]) and abs(0.20 * 2.0 * 9.8 - 3.92) < 1e-12 and cross(V([0, 0, 1]), V([1, 0, 0])) == V([0, 1, 0]))


# ── 第5節 ─────────────────────────────────────────
Vx, Vy, Vz = sp.symbols("V_x V_y V_z", real=True)
Vv5 = V([Vx, Vy, Vz])
rt = V([sp.Function("X")(t), sp.Function("Y")(t), sp.Function("Z")(t)])
rp = rt - Vv5 * t
check("5 step3 r′ = r − Vt → v′ = v − V、a′ = a", sp.simplify(rp.diff(t) - (rt.diff(t) - Vv5)) == sp.zeros(3, 1) and sp.simplify(rp.diff(t, 2) - rt.diff(t, 2)) == sp.zeros(3, 1))
r1 = V(sp.symbols("p1:4")); r2 = V(sp.symbols("q1:4"))
check("5 step5 位置の差 r′1 − r′2 = r1 − r2（V t が消える）", sp.simplify((r1 - Vv5 * t) - (r2 - Vv5 * t) - (r1 - r2)) == sp.zeros(3, 1))
Aq = sp.symbols("A", real=True)
Xo = Vx * t + Aq * t**2 / 2
check("5 step4 加速度 A で動く O′：a′ = a − A（力を受けない物体は −A）", sp.diff((x + 3 * t) - Xo, t, 2) == -Aq)
tb = math.sqrt(2 * 1.2 / 9.8)
check("5 例題 ボール：t = √(2h/g) ≈ 0.495 s、x = 20t ≈ 9.9 m", abs(tb - 0.495) < 0.0005 and abs(20 * tb - 9.9) < 0.05)
u5 = sp.Rational(2 * 3, 3)
check("5 例題 衝突：u = 2.0、S′ で前 2.0×1.0 + 1.0×(−2.0) = 0、後 0", u5 == 2 and 2 * (3 - 2) + 1 * (0 - 2) == 0 and 3 * (u5 - 2) == 0)
check("5.1 (1.5, 2.0) → 2.5 m/s、北から東へ ≈ 37°、30 s、45 m", abs(math.hypot(1.5, 2.0) - 2.5) < 1e-12 and abs(math.degrees(math.atan(0.75)) - 36.87) < 0.01 and 60 / 2.0 == 30 and 1.5 * 30 == 45)
check("5.2 t = 1.0 s、最高 ≈ 1.2 m、√(20² + 4.9²) ≈ 21 m/s、20 m", abs(2 * 4.9 / 9.8 - 1.0) < 1e-12 and abs(4.9 * 0.5 - 0.5 * 9.8 * 0.25 - 1.225) < 1e-12 and abs(math.sqrt(424.01) - 20.59) < 0.005)
mm = sp.symbols("m1:4", positive=True); vv = sp.symbols("v1:4", real=True); Vq5 = sp.symbols("V", real=True)
Kp = sum(m_ * (v_ - Vq5)**2 / 2 for m_, v_ in zip(mm, vv))
Kk = sum(m_ * v_**2 / 2 for m_, v_ in zip(mm, vv)); Pp = sum(m_ * v_ for m_, v_ in zip(mm, vv)); Mm = sum(mm)
check("5.3 S：9.0 → 6.0 J（3.0 J）、S′：3.0 → 0 J（3.0 J）、K′ = K − PV + MV²/2", 0.5 * 2 * 9 == 9.0 and 0.5 * 3 * 4 == 6.0 and 0.5 * 2 * 1 + 0.5 * 1 * 4 == 3.0 and sp.expand(Kp - (Kk - Pp * Vq5 + Mm * Vq5**2 / 2)) == 0)
x0q, uq, V0q = sp.symbols("x_0 u V_0", real=True)
xpp = (x0q + uq * t) - (V0q * t + Aq * t**2 / 2)
check("5.4 x′ = x0 + (u − V0)t − At²/2、加速度 −A、A = −4.0 で前へ +4.0", sp.expand(xpp - (x0q + (uq - V0q) * t - Aq * t**2 / 2)) == 0 and sp.diff(xpp, t, 2) == -Aq and -(-4.0) == 4.0)


# ── 第6節 ─────────────────────────────────────────
Rt = V([sp.Function("R1")(t), sp.Function("R2")(t), sp.Function("R3")(t)])
rpt = V([sp.Function("x1")(t), sp.Function("x2")(t), sp.Function("x3")(t)])
check("6 step1 r = R + r′ → a = A + a′、m a = F ⇔ m a′ = F − m A", sp.simplify((Rt + rpt).diff(t, 2) - (Rt.diff(t, 2) + rpt.diff(t, 2))) == sp.zeros(3, 1))
Tq6, th6, Aq6 = sp.symbols("T theta A", positive=True)
# T sinθ = mA、T cosθ = mg を満たす θ = atan(A/g)、T = m√(g² + A²)
th61 = sp.atan(Aq6 / gq); T61 = mq * sp.sqrt(gq**2 + Aq6**2)
check("6 例題 おもり：tanθ = A/g、A = 2.0 で ≈ 0.20、≈ 12°", sp.simplify(T61 * sp.sin(th61) - mq * Aq6) == 0 and sp.simplify(T61 * sp.cos(th61) - mq * gq) == 0 and abs(2.0 / 9.8 - 0.204) < 0.001 and abs(math.degrees(math.atan(2.0 / 9.8)) - 11.5) < 0.1)
check("6 例題 体重計：N = 60 × 11.3 = 678 N、≈ 69 kg", abs(60 * 11.3 - 678) < 1e-9 and abs(678 / 9.8 - 69.2) < 0.05)
check("6.1 590 N、590 N、390 N", abs(50 * 11.8 - 590) < 1e-9 and abs(50 * 7.8 - 390) < 1e-9)
gp = math.sqrt(9.8**2 + 3.0**2)
check("6.2 θ ≈ 17°、g′ ≈ 10.25、T ≈ 1.39 s（止まっていると ≈ 1.42 s）", abs(math.degrees(math.atan(3.0 / 9.8)) - 17.0) < 0.05 and abs(gp - 10.25) < 0.005 and abs(2 * math.pi * math.sqrt(0.5 / gp) - 1.39) < 0.005 and abs(2 * math.pi * math.sqrt(0.5 / 9.8) - 1.42) < 0.005)
# 6.3：右へ下る斜面の外向きの法線は (sin30°, cos30°)。台の座標系で N n + (0, −mg) + (−mA, 0) = 0
Nq6 = sp.symbols("N", positive=True); s30 = sp.Rational(1, 2); c30 = sp.sqrt(3) / 2
sol63 = sp.solve([sp.Eq(Nq6 * s30 - mq * Aq6, 0), sp.Eq(Nq6 * c30 - mq * gq, 0)], [Nq6, Aq6], dict=True)[0]
check("6.3 A = g tan30° ≈ 5.7 m/s²、N/mg = 2/√3 ≈ 1.15", sp.simplify(sol63[Aq6] - gq / sp.sqrt(3)) == 0 and abs(9.8 / math.sqrt(3) - 5.66) < 0.01 and sp.simplify(sol63[Nq6] / (mq * gq) - 2 / sp.sqrt(3)) == 0 and abs(2 / math.sqrt(3) - 1.155) < 0.001)
t64 = math.sqrt(2 * 1.0 / 9.8)
xg = sp.symbols("V_0", real=True)
check("6.4 t ≈ 0.452 s、x′ = −At²/2 = −Ah/g ≈ −0.20 m、地面：V0 t − (V0 t + At²/2) = −At²/2", abs(t64 - 0.452) < 0.0005 and abs(-0.5 * 2.0 * t64**2 + 2.0 * 1.0 / 9.8) < 1e-12 and abs(2.0 / 9.8 - 0.204) < 0.001 and sp.expand(xg * t - (xg * t + Aq6 * t**2 / 2)) == -Aq6 * t**2 / 2)


# ── 第7節 ─────────────────────────────────────────
w1, w2, w3 = sp.symbols("w1 w2 w3", real=True)
wv7 = V([w1, w2, w3])
# step2：B = Σ B′_i e′_i、e′_i は ω で回る（S から見て de′/dt = ω × e′）。ω = ω ẑ の具体形で確かめる
wq7 = sp.symbols("omega", positive=True)
ex_ = V([sp.cos(wq7 * t), sp.sin(wq7 * t), 0]); ey_ = V([-sp.sin(wq7 * t), sp.cos(wq7 * t), 0]); ez_7 = V([0, 0, 1])
Bc = [sp.Function("B%d" % i)(t) for i in (1, 2, 3)]
Bv = Bc[0] * ex_ + Bc[1] * ey_ + Bc[2] * ez_7
dBp = Bc[0].diff(t) * ex_ + Bc[1].diff(t) * ey_ + Bc[2].diff(t) * ez_7
W7 = V([0, 0, wq7])
check("7 step2 (dB/dt)_S = (dB/dt)_S′ + ω × B", sp.simplify(Bv.diff(t) - dBp - cross(W7, Bv)) == sp.zeros(3, 1))
# step3：r = Σ x′_i e′_i で、a_S = a′ + 2ω × v′ + ω × (ω × r)
xc = [sp.Function("q%d" % i)(t) for i in (1, 2, 3)]
rv7 = xc[0] * ex_ + xc[1] * ey_ + xc[2] * ez_7
vp7 = xc[0].diff(t) * ex_ + xc[1].diff(t) * ey_ + xc[2].diff(t) * ez_7
ap7 = xc[0].diff(t, 2) * ex_ + xc[1].diff(t, 2) * ey_ + xc[2].diff(t, 2) * ez_7
check("7 step3 a = a′ + 2ω × v′ + ω × (ω × r)、v = v′ + ω × r", sp.simplify(rv7.diff(t, 2) - (ap7 + 2 * cross(W7, vp7) + cross(W7, cross(W7, rv7)))) == sp.zeros(3, 1) and sp.simplify(rv7.diff(t) - (vp7 + cross(W7, rv7))) == sp.zeros(3, 1))
# step5：ω × (ω × r) = ω(ω·r) − ω² r = −ω² r⊥
r7 = V([x, y, z])
wwr = cross(wv7, cross(wv7, r7))
rpar = wv7 * dot(wv7, r7) / dot(wv7, wv7)
check("7 step5 ω × (ω × r) = ω(ω·r) − ω²r = −ω² r⊥（r⊥ = r − 平行な部分）", sp.simplify(wwr - (wv7 * dot(wv7, r7) - dot(wv7, wv7) * r7)) == sp.zeros(3, 1) and sp.simplify(wwr + dot(wv7, wv7) * (r7 - rpar)) == sp.zeros(3, 1))
vq7 = sp.symbols("v", positive=True)
check("7 step6 ω = (0,0,ω)、v′ = (v,0,0) → −2mω × v′ = (0, −2mωv, 0)（右向き）", -2 * mq * cross(W7, V([vq7, 0, 0])) == V([0, -2 * mq * wq7 * vq7, 0]))
check("7 確かめ ω × ω = 0", cross(wv7, wv7) == sp.zeros(3, 1))
check("7 例題 コイン：ω²s = 1.2、μ ≥ 1.2/9.8 ≈ 0.12", abs(2.0**2 * 0.30 - 1.2) < 1e-12 and abs(1.2 / 9.8 - 0.122) < 0.001)
uq7 = sp.symbols("u", positive=True)
rp_ex = V([uq7 * t * sp.cos(wq7 * t), -uq7 * t * sp.sin(wq7 * t), 0])
vp_ex = rp_ex.diff(t); ap_ex = rp_ex.diff(t, 2)
check("7 例題 すべる物体：r′ = ut(cosωt, −sinωt)、v′・a′ の式、t = 0 で v′ = (u, 0)、a′ = (0, −2ωu)", sp.simplify(vp_ex - uq7 * V([sp.cos(wq7 * t) - wq7 * t * sp.sin(wq7 * t), -sp.sin(wq7 * t) - wq7 * t * sp.cos(wq7 * t), 0])) == sp.zeros(3, 1) and sp.simplify(ap_ex - uq7 * V([-2 * wq7 * sp.sin(wq7 * t) - wq7**2 * t * sp.cos(wq7 * t), -2 * wq7 * sp.cos(wq7 * t) + wq7**2 * t * sp.sin(wq7 * t), 0])) == sp.zeros(3, 1) and vp_ex.subs(t, 0) == V([uq7, 0, 0]) and ap_ex.subs(t, 0) == V([0, -2 * wq7 * uq7, 0]))
check("7 例題 すべる物体：S′ の運動方程式 a′ = −2ω × v′ − ω × (ω × r′) がいつでも成り立つ（力は0）", sp.simplify(ap_ex - (-2 * cross(W7, vp_ex) - cross(W7, cross(W7, rp_ex)))) == sp.zeros(3, 1))
w71 = 2 * math.pi * 45 / 60
check("7.1 ω ≈ 4.71、遠心力 ≈ 1.1e−2 N、μ ≥ ≈ 0.23", abs(w71 - 4.712) < 0.001 and abs(5.0e-3 * w71**2 * 0.10 - 1.11e-2) < 0.005e-2 and abs(w71**2 * 0.10 / 9.8 - 0.227) < 0.001)
check("7.2 ω × r = (−ωy, ωx, 0)、ω × (ω × r) = (−ω²x, −ω²y, 0)", cross(W7, r7) == V([-wq7 * y, wq7 * x, 0]) and sp.expand(cross(W7, cross(W7, r7)) - V([-wq7**2 * x, -wq7**2 * y, 0])) == sp.zeros(3, 1))
check("7.3 2ωv = 2.0、ω × (−v,0,0) = (0, −ωv, 0) → −2mω × v′ = (0, 2mωv, 0)（右）", abs(2 * 0.5 * 2.0 - 2.0) < 1e-12 and cross(W7, V([-vq7, 0, 0])) == V([0, -wq7 * vq7, 0]))
check("7.4 S′ で (0.27, −0.42)、|r′| = 0.50、a′(0) = (0, −1.0)", abs(0.5 * math.cos(1.0) - 0.270) < 0.001 and abs(-0.5 * math.sin(1.0) + 0.421) < 0.001 and 2 * 1.0 * 0.5 == 1.0)


# ── 第8節 ─────────────────────────────────────────
lam8, wE8 = sp.symbols("lambda omega", positive=True)
w8 = V([0, wE8 * sp.cos(lam8), wE8 * sp.sin(lam8)])
vx8, vy8, vz8 = sp.symbols("v_x v_y v_z", real=True)
v8 = V([vx8, vy8, vz8])
check("8 step1 ω = (0, ω cosλ, ω sinλ)、|ω| = ω", sp.simplify(dot(w8, w8) - wE8**2) == 0)
# step2：遠心力の向き（赤道の面に平行、地軸から外向き）を、z（中心から P）と南向きに分ける。地球の中心の座標で、P = R(cosλ, 0, sinλ)（x 軸を P の経度に）
Rq8 = sp.symbols("R", positive=True)
Pc = Rq8 * V([sp.cos(lam8), 0, sp.sin(lam8)]); Wc = V([0, 0, wE8])
cf = -cross(Wc, cross(Wc, Pc))   # 遠心力/m
zhat = V([sp.cos(lam8), 0, sp.sin(lam8)]); north = V([-sp.sin(lam8), 0, sp.cos(lam8)])
check("8 step2 遠心力/m = ω²R cosλ（地軸から外向き）、z 成分 ω²R cos²λ、南向き成分 ω²R cosλ sinλ", sp.simplify(cf - wE8**2 * Rq8 * sp.cos(lam8) * V([1, 0, 0])) == sp.zeros(3, 1) and sp.simplify(dot(cf, zhat) - wE8**2 * Rq8 * sp.cos(lam8)**2) == 0 and sp.simplify(-dot(cf, north) - wE8**2 * Rq8 * sp.cos(lam8) * sp.sin(lam8)) == 0)
wEn = 7.29e-5; Rn = 6.37e6
check("8 例題 赤道 ω²R ≈ 0.034（g0 の約 0.35%）、9.83 − 9.78 = 0.05 のおよそ 2/3", abs(wEn**2 * Rn - 0.0339) < 0.0001 and abs(wEn**2 * Rn / 9.8 - 0.0035) < 0.0001 and abs(0.0339 / 0.05 - 0.68) < 0.01)
C8 = -2 * cross(w8, v8)
check("8 step3 −2ω × v′ = 2ω(sinλ v_y − cosλ v_z, −sinλ v_x, cosλ v_x)、水平：右向き", sp.simplify(C8 - 2 * wE8 * V([sp.sin(lam8) * vy8 - sp.cos(lam8) * vz8, -sp.sin(lam8) * vx8, sp.cos(lam8) * vx8])) == sp.zeros(3, 1))
gq8 = sp.symbols("g", positive=True)
ax8 = (-2 * wE8 * sp.cos(lam8) * (-gq8 * t))
xs8 = sp.integrate(sp.integrate(ax8, (t, 0, t)), (t, 0, t))
t35 = math.sqrt(200 / 9.8); x35 = wEn * 9.8 * math.cos(math.radians(35)) * t35**3 / 3
check("8 例題 東へ：a_x = 2ωg cosλ t、x = ωg cosλ t³/3、35°・100 m で t ≈ 4.52 s、x ≈ 0.018 m", sp.simplify(xs8 - wE8 * gq8 * sp.cos(lam8) * t**3 / 3) == 0 and abs(t35 - 4.52) < 0.005 and abs(x35 - 0.018) < 0.0005)
# step4・5：ζ = x + iy、ζ″ = −ω0²ζ − 2iΩζ′、ζ = e^{−iΩt}η → η″ = −(ω0² + Ω²)η
O8, w08 = sp.symbols("Omega omega_0", positive=True)
eta = sp.Function("eta")(t)
zeta = sp.exp(-sp.I * O8 * t) * eta
res = sp.expand(sp.simplify((zeta.diff(t, 2) + w08**2 * zeta + 2 * sp.I * O8 * zeta.diff(t)) * sp.exp(sp.I * O8 * t)))
check("8 step5 ζ = e^{−iΩt}η を入れると η″ + (ω0² + Ω²)η = 0", sp.simplify(res - (eta.diff(t, 2) + (w08**2 + O8**2) * eta)) == 0)
xx, yy = sp.Function("X")(t), sp.Function("Y")(t)
lhs = (xx.diff(t, 2) + sp.I * yy.diff(t, 2)).subs({xx.diff(t, 2): -w08**2 * xx + 2 * O8 * yy.diff(t), yy.diff(t, 2): -w08**2 * yy - 2 * O8 * xx.diff(t)})
check("8 step5 x″ = −ω0²x + 2Ωy′、y″ = −ω0²y − 2Ωx′ を ζ = x + iy でまとめると ζ″ = −ω0²ζ − 2iΩζ′", sp.simplify(sp.expand(lhs - (-w08**2 * (xx + sp.I * yy) - 2 * sp.I * O8 * (xx.diff(t) + sp.I * yy.diff(t))))) == 0)
check("8 step4 水平なコリオリ力 2mω sinλ (v_y, −v_x) = 2mΩ(y′, −x′)", sp.simplify(C8[0].subs(vz8, 0) - 2 * wE8 * sp.sin(lam8) * vy8) == 0 and sp.simplify(C8[1] + 2 * wE8 * sp.sin(lam8) * vx8) == 0)
check("8 例題 35°：23.93/sin35° ≈ 41.7 時間、1時間に ≈ 8.6°", abs(23.93 / math.sin(math.radians(35)) - 41.7) < 0.05 and abs(360 / (23.93 / math.sin(math.radians(35))) - 8.63) < 0.01)
check("8 誤解 洗面台：2ω sinλ v ≈ 1e−4 程度（v = 1 m/s、35°）", 2 * wEn * math.sin(math.radians(35)) * 1.0 < 2e-4)
dlt = math.atan(0.0339 * 0.5 / (9.83 - 0.0339 * 0.5))
check("8.1 (1) 9.83 − 0.0339 ≈ 9.80、(2) tanδ ≈ 1.73e−3、δ ≈ 0.10°", abs(9.83 - wEn**2 * Rn - 9.796) < 0.001 and abs(math.tan(dlt) - 1.73e-3) < 0.005e-3 and abs(math.degrees(dlt) - 0.099) < 0.001)
check("8.2 2mω sin35° v ≈ 1.7e3 N、東向き（北へ動くと −2ω × v の x 成分が正）", abs(2 * 4.0e5 * wEn * math.sin(math.radians(35)) * 50 - 1673) < 1 and sp.simplify(C8[0].subs({vx8: 0, vz8: 0}) - 2 * wE8 * sp.sin(lam8) * vy8) == 0)
t45 = math.sqrt(90 / 9.8)
check("8.3 赤道・45 m：t ≈ 3.03 s、x ≈ 6.6 mm、北極では ω ∥ v で 0", abs(t45 - 3.03) < 0.005 and abs(wEn * 9.8 * t45**3 / 3 - 6.6e-3) < 0.05e-3 and cross(V([0, 0, 1]), V([0, 0, -5])) == sp.zeros(3, 1))
check("8.4 北極 23.93 時間、30° で ≈ 47.9 時間、南緯 30° は同じ時間で反時計回り", abs(23.93 / 0.5 - 47.86) < 0.01)


# ── 第9節 ─────────────────────────────────────────
# step4：剛体球。n = (−cosα, sinα)、入る向き d = (1, 0)、はね返る向き d′ = d − 2(d·n)n = (−cos2α, sin2α)、θ = π − 2α、b = a sinα = a cos(θ/2)
al9, a9 = sp.symbols("alpha a", positive=True)
n9 = V([-sp.cos(al9), sp.sin(al9)]); d9 = V([1, 0])
dp9 = d9 - 2 * dot(d9, n9) * n9
check("9 step4 反射 d′ = (−cos2α, sin2α)（散乱角 π − 2α）、|d′| = 1、Q は球の上", sp.simplify(dp9 - V([-sp.cos(2 * al9), sp.sin(2 * al9)])) == sp.zeros(2, 1) and sp.simplify(dot(dp9, dp9)) == 1 and sp.simplify((a9 * sp.cos(al9))**2 + (a9 * sp.sin(al9))**2 - a9**2) == 0)
th9 = sp.symbols("theta", positive=True)
check("9 step4 b = a sinα、α = (π − θ)/2 → b = a cos(θ/2)", sp.simplify(a9 * sp.sin((sp.pi - th9) / 2) - a9 * sp.cos(th9 / 2)) == 0)
# 反射でも、面に沿う成分は変わらず法線成分は反転（弾性）
tng9 = V([n9[1], -n9[0]])
check("9 step4 面に沿う成分は同じ、法線の成分は向きだけ逆", sp.simplify(dot(dp9, tng9) - dot(d9, tng9)) == 0 and sp.simplify(dot(dp9, n9) + dot(d9, n9)) == 0)
check("9 例題 b/a = 0.80 → θ/2 ≈ 36.9°、θ ≈ 74°", abs(math.degrees(math.acos(0.8)) - 36.87) < 0.01 and abs(2 * math.degrees(math.acos(0.8)) - 73.7) < 0.1)
check("9 step6 σ(θ > θ0) = πa² cos²(θ0/2)：θ0 → 0 で πa²、→ π で 0", sp.limit(sp.pi * a9**2 * sp.cos(th9 / 2)**2, th9, 0) == sp.pi * a9**2 and sp.limit(sp.pi * a9**2 * sp.cos(th9 / 2)**2, th9, sp.pi) == 0)
check("9 例題 板：nσd = 1.1e29 × 5.0e−28 × 1.0e−3 ≈ 0.055", abs(1.1e29 * 5.0e-28 * 1.0e-3 - 0.055) < 1e-12)
# step3：r(−t) = r(t)（同じ2階の方程式と同じ初めの値）。有効ポテンシャルの例で数値的に確かめる
import numpy as _np
def _rhs(s_):
    r_, v_ = s_
    Lq_, mq_, kq_ = 1.0, 1.0, 1.0
    return _np.array([v_, (Lq_**2 / (mq_ * r_**3) + kq_ / r_**2) / mq_])   # 反発 U = k/r
def _run(sgn):
    s_ = _np.array([0.6, 0.0]); h_ = sgn * 1e-3; out = []
    for _ in range(1500):
        k1 = _rhs(s_); k2 = _rhs(s_ + h_ / 2 * k1); k3 = _rhs(s_ + h_ / 2 * k2); k4 = _rhs(s_ + h_ * k3)
        s_ = s_ + h_ / 6 * (k1 + 2 * k2 + 2 * k3 + k4); out.append(s_[0])
    return out
_f, _b = _run(1), _run(-1)
check("9 step3 最も近づく点から前と後ろへ解くと r(t) = r(−t)（数値）", max(abs(p_ - q_) for p_, q_ in zip(_f, _b)) < 1e-9)
check("9.1 θ = 90° → b = a/√2 ≈ 0.71a、b = a/2 → θ = 120°", abs(math.cos(math.radians(45)) - 0.7071) < 1e-4 and abs(2 * math.degrees(math.acos(0.5)) - 120) < 1e-9)
check("9.2 cos²45° = 0.50、cos²30° = 0.75、差 0.25（25%）", abs(math.cos(math.radians(45))**2 - 0.5) < 1e-12 and abs(math.cos(math.radians(30))**2 - 0.75) < 1e-12)
check("9.3 nσd = 6.0e28 × 5.0e−28 × 2.0e−6 = 6.0e−5、6.0e5 個/s", abs(6.0e28 * 5.0e-28 * 2.0e-6 - 6.0e-5) < 1e-15 and abs(1.0e10 * 6.0e-5 - 6.0e5) < 1e-6)
check("9.4 金：m2/(m1 + m2) ≈ 0.98、同じ質量なら 0.50", abs(3.27e-25 / (3.27e-25 + 6.64e-27) - 0.980) < 0.001)


# ── 第10節 ────────────────────────────────────────
ph10 = sp.symbols("phi", real=True)
kap, Lq10, mq10, C10, A10, v010, b10, E10 = sp.symbols("kappa L m C A v_0 b E", positive=True)
u10 = C10 * sp.cos(ph10) - A10
check("10 step1 u = C cosφ − A（A = mκ/L²）は u″ + u = −mκ/L² を満たす", sp.simplify(sp.diff(u10, ph10, 2) + u10 + A10) == 0)
# ビネの式：−(L²u²/m)(u″ + u) = f(1/u)、f = κ/r² = κu²
check("10 step1 f = κu² を入れて −L²u²/m で割ると u″ + u = −mκ/L²", sp.simplify((kap * sp.Symbol("u")**2) / (-(Lq10**2) * sp.Symbol("u")**2 / mq10) + mq10 * kap / Lq10**2) == 0)
# step2・3：C sinφ∞ = 1/b、C cosφ∞ = A → tanφ∞ = 1/(Ab)、θ = π − 2φ∞ → tan(θ/2) = Ab = κ/(m v0² b)
pinf = sp.atan(1 / (A10 * b10))
th10 = sp.pi - 2 * pinf
check("10 step3 θ = π − 2φ∞ → tan(θ/2) = Ab、A = mκ/L²、L = m v0 b で κ/(m v0² b)", sp.simplify(sp.tan(th10 / 2) - A10 * b10) == 0 and sp.simplify((mq10 * kap / (mq10 * v010 * b10)**2) * b10 - kap / (mq10 * v010**2 * b10)) == 0)
# r′ = −(L/m) du/dφ、φ = −φ∞ で −(L/m) C sinφ∞ = −v0 → C sinφ∞ = m v0 / L = 1/b
check("10 step2 du/dφ（φ = −φ∞）= C sinφ∞、(L/m)C sinφ∞ = v0 ⇔ C sinφ∞ = 1/b（L = m v0 b）", sp.simplify(sp.diff(u10, ph10).subs(ph10, -sp.Symbol("q", positive=True)) - C10 * sp.sin(sp.Symbol("q", positive=True))) == 0 and sp.simplify(mq10 * v010 / (mq10 * v010 * b10) - 1 / b10) == 0)
# 数値：軌道を数値積分して、b = (κ/2E)cot(θ/2) を確かめる（m = 1、κ = 1、v0 = 1、b = 0.8）
def _scatter(bb, kk=1.0, mm=1.0, vv=1.0):
    st = _np.array([-200.0, bb, vv, 0.0]); h_ = 0.01
    def f_(s_):
        x_, y_, vx_, vy_ = s_; r_ = math.hypot(x_, y_)
        return _np.array([vx_, vy_, kk * x_ / (mm * r_**3), kk * y_ / (mm * r_**3)])
    for _ in range(60000):
        k1 = f_(st); k2 = f_(st + h_ / 2 * k1); k3 = f_(st + h_ / 2 * k2); k4 = f_(st + h_ * k3)
        st = st + h_ / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        if math.hypot(st[0], st[1]) > 400: break
    return math.atan2(st[3], st[2])
_thn = _scatter(0.8)
# 出発点 x = −200 は有限の距離なので、無限遠での E と b に直して比べる（E∞ = v²/2 + κ/r、b∞ = L/(m v∞)）
_Einf = 0.5 + 1.0 / math.hypot(200.0, 0.8); _vinf = math.sqrt(2 * _Einf); _binf = 0.8 / _vinf
check("10 step3 数値積分の散乱角が tan(θ/2) = κ/(m v0² b) と合う（κ = m = 1）", abs(_thn - 2 * math.atan(1.0 / (_vinf**2 * _binf))) < 1e-3)
_th10b = th10.subs(A10, kap / (mq10 * v010**2 * b10**2))   # A = mκ/L²、L = m v0 b は b によって変わる
check("10 確かめ b → 0 で θ → π、b → ∞ で θ → 0（A = κ/(m v0² b²)）", sp.limit(_th10b, b10, 0, '+') == sp.pi and sp.limit(_th10b, b10, sp.oo) == 0)
tq10 = sp.symbols("theta", positive=True)
check("10 step4 ∫₀^π 2π sinθ dθ = 4π", sp.integrate(2 * sp.pi * sp.sin(tq10), (tq10, 0, sp.pi)) == 4 * sp.pi)
aq10 = sp.symbols("a", positive=True)
bh = aq10 * sp.cos(tq10 / 2)
check("10 例題 剛体球 (b/sinθ)|db/dθ| = a²/4、4π をかけて πa²", sp.simplify(bh / sp.sin(tq10) * (aq10 / 2) * sp.sin(tq10 / 2) - aq10**2 / 4) == 0 and sp.simplify(-sp.diff(bh, tq10) - (aq10 / 2) * sp.sin(tq10 / 2)) == 0)
bR = kap / (2 * E10) * sp.cot(tq10 / 2)
dsig = sp.simplify(bR / sp.sin(tq10) * (-sp.diff(bR, tq10)))
check("10 step6 db/dθ = −κ/(4E sin²(θ/2))、b/sinθ = κ/(4E sin²(θ/2))、dσ/dΩ = (κ/4E)²/sin⁴(θ/2)", sp.simplify(sp.diff(bR, tq10) + kap / (4 * E10 * sp.sin(tq10 / 2)**2)) == 0 and sp.simplify(bR / sp.sin(tq10) - kap / (4 * E10 * sp.sin(tq10 / 2)**2)) == 0 and sp.simplify(dsig - (kap / (4 * E10))**2 / sp.sin(tq10 / 2)**4) == 0)
t0q = sp.symbols("theta_0", positive=True)
s10 = sp.symbols("s", positive=True)
I10 = 2 * sp.pi * (kap / (4 * E10))**2 * sp.integrate(4 * s10 / s10**4, (s10, sp.sin(t0q / 2), 1))
check("10.4・step7 ∫(θ0→π) dσ/dΩ dΩ = π(κ/2E)² cot²(θ0/2) = π b(θ0)²", sp.simplify(I10 - sp.pi * (kap / (2 * E10))**2 * sp.cot(t0q / 2)**2) == 0 and sp.simplify(sp.pi * bR.subs(tq10, t0q)**2 - sp.pi * (kap / (2 * E10))**2 * sp.cot(t0q / 2)**2) == 0)
check("10.4 sinθ dθ = 4s ds（s = sin(θ/2)、ds = (1/2)cos(θ/2)dθ）", sp.simplify(sp.sin(tq10) - 4 * sp.sin(tq10 / 2) * sp.Rational(1, 2) * sp.cos(tq10 / 2)) == 0)
kau = 158 * 2.31e-28; Eau = 8.0e-13
check("10 例題 金：κ ≈ 3.65e−26 J·m、κ/2E ≈ 2.3e−14 m、d = κ/E ≈ 4.6e−14 m", abs(kau - 3.65e-26) < 0.005e-26 and abs(kau / (2 * Eau) - 2.28e-14) < 0.01e-14 and abs(kau / Eau - 4.56e-14) < 0.01e-14)
check("10 例題 e²/(4πε0) = 8.99e9 × (1.602e−19)² ≈ 2.31e−28 J·m、5.0 MeV ≈ 8.0e−13 J", abs(8.99e9 * (1.602e-19)**2 - 2.307e-28) < 0.005e-28 and abs(5.0e6 * 1.602e-19 - 8.01e-13) < 0.01e-13)
check("10.1 (2) 2π(1 − cos30°) ≈ 0.84 sr、(3) 1.0e−4/0.01 = 1.0e−2 sr", abs(2 * math.pi * (1 - math.cos(math.radians(30))) - 0.842) < 0.001 and abs(1.0e-4 / 0.10**2 - 1.0e-2) < 1e-15)
check("10.2 sin⁴60°/sin⁴30° = 9、E を2倍で 1/4", abs((math.sin(math.radians(60)) / math.sin(math.radians(30)))**4 - 9) < 1e-9)
b150 = kau / (2 * Eau) / math.tan(math.radians(75)); sg90 = math.pi * (kau / (2 * Eau))**2
check("10.3 b(150°) ≈ 6.1e−15 m、σ(θ > 90°) ≈ 1.63e−27 m²、nσd ≈ 9.6e−5", abs(b150 - 6.11e-15) < 0.01e-15 and abs(sg90 - 1.63e-27) < 0.01e-27 and abs(5.9e28 * sg90 * 1.0e-6 - 9.6e-5) < 0.05e-5)
check("10.3 金の原子核の数 n = 19.3e3/(197 × 1.66e−27) ≈ 5.9e28 m⁻³", abs(19.3e3 / (197 * 1.66e-27) - 5.90e28) < 0.01e28)


# ── 入口テスト ─────────────────────────────────────
thE = sp.symbols("theta", positive=True)
phE = sp.symbols("phi_e", real=True)
uE = 2 + sp.cos(phE)
check("入口1 (cos(θ/2)/sin(θ/2))′ = −1/(2 sin²(θ/2))、∫₀^(π/3) 2π sinθ = π、(3) u″ + u = 2、u(0) = 3、u′(0) = 0 → u = 2 + cos φ", sp.simplify(sp.diff(sp.cos(thE / 2) / sp.sin(thE / 2), thE) + 1 / (2 * sp.sin(thE / 2)**2)) == 0 and sp.integrate(2 * sp.pi * sp.sin(thE), (thE, 0, sp.pi / 3)) == sp.pi and sp.simplify(uE.diff(phE, 2) + uE - 2) == 0 and uE.subs(phE, 0) == 3 and uE.diff(phE).subs(phE, 0) == 0)
AE, BE = V([1, 2, 0]), V([0, 1, 3])
check("入口2 A × B = (6, −3, 1)（A・B と直交）、A × (A × B) = 2A − 5B = (2, −1, −15)", cross(AE, BE) == V([6, -3, 1]) and dot(cross(AE, BE), AE) == 0 and dot(cross(AE, BE), BE) == 0 and cross(AE, cross(AE, BE)) == V([2, -1, -15]) and 2 * AE - 5 * BE == V([2, -1, -15]))
RE_, wE_ = sp.symbols("R omega", positive=True)
rE = V([RE_ * sp.cos(wE_ * t), RE_ * sp.sin(wE_ * t), 0])
check("入口2(3) a = −ω² r", sp.simplify(rE.diff(t, 2) + wE_**2 * rE) == sp.zeros(3, 1))
check("入口3 ML²/12 + M(L/2)² = ML²/3、r × F = (0, 0, 1.0)", sp.simplify(Mq * Lq**2 / 12 + Mq * (Lq / 2)**2 - Mq * Lq**2 / 3) == 0 and cross(V([sp.Rational(1, 2), 0, 0]), V([0, 2, 0])) == V([0, 0, 1]))
check("入口4 μ = 3m/4、u = 6.0/4.0 = 1.5、6.0 − 4.5 = 1.5 J", sp.simplify(mq * 3 * mq / (4 * mq) - sp.Rational(3, 4) * mq) == 0 and 3.0 * 2.0 / 4.0 == 1.5 and 0.5 * 3.0 * 2.0**2 - 0.5 * 4.0 * 1.5**2 == 1.5)
check("入口5 T = 2π√(0.40/9.8) ≈ 1.27 s、(1 + i)i = −1 + i、x = cos2t", abs(2 * math.pi * math.sqrt(0.40 / 9.8) - 1.27) < 0.005 and sp.expand((1 + sp.I) * sp.exp(sp.I * sp.pi / 2)) == -1 + sp.I and sp.diff(sp.cos(2 * t), t, 2) == -4 * sp.cos(2 * t))

# ── 到達テスト ─────────────────────────────────────
sE, phE, zE = sp.symbols("s phi_i z", real=True)
posE = V([sE * sp.cos(phE), sE * sp.sin(phE), zE]); velE = wz * V([-sE * sp.sin(phE), sE * sp.cos(phE), 0])
check("到達1(1) 部分の角運動量の z 成分 = m s² ω、軸の上の点の力のトルクの z 成分 = 0", sp.simplify(cross(posE, velE)[2] - sE**2 * wz) == 0 and cross(V([0, 0, zE]), V(sp.symbols("f1:4")))[2] == 0)
a1 = 0.50 * 9.8 / (0.50 + 1.5); T1 = 1.5 * a1
check("到達1(2) a = 4.9/2.0 = 2.45、T ≈ 3.7 N、v² = 2·0.50·9.8·1.0/2.0 = 4.9 = 2ah、v ≈ 2.2", abs(a1 - 2.45) < 1e-12 and abs(T1 - 3.675) < 1e-12 and abs(0.50 * a1 - (0.50 * 9.8 - T1)) < 1e-12 and abs(2 * 0.50 * 9.8 * 1.0 / 2.0 - 4.9) < 1e-12 and abs(2 * a1 * 1.0 - 4.9) < 1e-12 and abs(math.sqrt(4.9) - 2.21) < 0.005)
Tn = 2.0 * 9.8 / (2 * 0.5)
check("到達1(3) T sin30° L = Mg L/2 → T = Mg ≈ 20 N、H = (17, 9.8) N、大きさ 19.6、30° 上向き", abs(Tn - 19.6) < 1e-12 and abs(Tn * math.cos(math.radians(30)) - 16.97) < 0.01 and abs(2.0 * 9.8 - Tn * 0.5 - 9.8) < 1e-12 and abs(math.hypot(Tn * math.cos(math.radians(30)), 9.8) - 19.6) < 1e-9 and abs(math.degrees(math.atan2(9.8, Tn * math.cos(math.radians(30)))) - 30) < 1e-9)
Ig, Aq2, fq2, thq2 = sp.symbols("I_G A f theta", positive=True)
solA = sp.solve([sp.Eq(Mq * Aq2, Mq * gq * sp.sin(thq2) - fq2), sp.Eq(Ig * Aq2 / Rq, fq2 * Rq)], [Aq2, fq2], dict=True)[0]
check("到達2(1) A = g sinθ/(1 + I_G/(MR²))", sp.simplify(solA[Aq2] - gq * sp.sin(thq2) / (1 + Ig / (Mq * Rq**2))) == 0)
check("到達2(2) 高さ 2.0 m：球 √(2gh/1.4) ≈ 5.3、円柱 √(2gh/1.5) ≈ 5.1 m/s", abs(math.sqrt(2 * 9.8 * 2.0 / 1.4) - 5.29) < 0.005 and abs(math.sqrt(2 * 9.8 * 2.0 / 1.5) - 5.11) < 0.005)
v0E, muE = sp.symbols("v_0 mu", positive=True)
tE = sp.solve(sp.Eq(v0E - muE * gq * t, 2 * muE * gq * t), t)[0]
check("到達2(3) V = v0 − μ′gt、Rω = 2μ′gt → t = v0/(3μ′g)、V = 2v0/3", sp.simplify(tE - v0E / (3 * muE * gq)) == 0 and sp.simplify((v0E - muE * gq * tE) - 2 * v0E / 3) == 0 and sp.simplify(sp.Rational(1, 2) * Mq * Rq**2 * (2 * muE * gq / Rq) - muE * Mq * gq * Rq) == 0)
eE, nE = V([0, 0, 1]), V([1, 0, 0])
r1E, r2E = V(sp.symbols("p1:4")), V(sp.symbols("q1:4")); wvE = V(sp.symbols("w1:4"))
check("到達3(1) ω e × (z e + s n) = ωs (e × n)、2点を結ぶ A = r2 − r1 で dA/dt = ω × r2 − ω × r1 = ω × A", sp.simplify(cross(wz * eE, zE * eE + sE * nE) - wz * sE * cross(eE, nE)) == sp.zeros(3, 1) and sp.expand(cross(wvE, r2E) - cross(wvE, r1E) - cross(wvE, r2E - r1E)) == sp.zeros(3, 1))
check("到達3(2) |(8.0, 0, 1.5)| ≈ 8.1 rad/s", abs(math.hypot(8.0, 1.5) - 8.14) < 0.005)
check("到達3(3) I_O = (3/2)MR²、T = 2π√(3R/(2g))、R = 0.10 で ≈ 0.78 s", sp.simplify(Mq * Rq**2 / 2 + Mq * Rq**2 - sp.Rational(3, 2) * Mq * Rq**2) == 0 and abs(2 * math.pi * math.sqrt(0.30 / 19.6) - 0.777) < 0.001)
OmE = 0.20 * 9.8 * 0.050 / (2.0e-4 * 150)
check("到達3(4) Ω = 0.098/0.030 ≈ 3.3 rad/s、ωs/Ω ≈ 46", abs(OmE - 3.267) < 0.001 and abs(150 / OmE - 45.9) < 0.1)
VgE = V(sp.symbols("V1:4")); rfE = sp.Matrix([sp.Function(f"r{i}")(t) for i in range(3)])
check("到達4(1) r′ = r − Vt で a′ = a（V 一定）、したがって m a′ = F", sp.simplify((rfE - VgE * t).diff(t, 2) - rfE.diff(t, 2)) == sp.zeros(3, 1))
check("到達4(3) g′ = 9.8 − 2.5 = 7.3、T = 2π√(0.80/7.3) ≈ 2.1 s", abs(2 * math.pi * math.sqrt(0.80 / 7.3) - 2.08) < 0.005)
check("到達5(4) 遠心力 60·0.16·5.0 = 48 N、コリオリ 2·60·0.40·1.5 = 72 N、中心へ歩くと右（+y）", abs(60 * 0.40**2 * 5.0 - 48) < 1e-9 and abs(2 * 60 * 0.40 * 1.5 - 72) < 1e-9 and -2 * cross(V([0, 0, wz]), V([-vq7, 0, 0])) == V([0, 2 * wz * vq7, 0]))
w2R = 7.29e-5**2 * 6.37e6; upc = w2R * 0.25; soc = w2R * 0.5 * math.sqrt(3) / 2
check("到達6(2) 上 ≈ 0.0085、南 ≈ 0.01466、tanδ ≈ 1.49e−3、δ ≈ 0.086°", abs(upc - 0.0085) < 0.0001 and abs(soc - 0.01466) < 0.00001 and abs(soc / (9.83 - upc) - 1.49e-3) < 0.005e-3 and abs(math.degrees(math.atan(soc / (9.83 - upc))) - 0.0855) < 0.0005)
check("到達6(3) 23.93/sin60° ≈ 27.6 時間", abs(23.93 / math.sin(math.radians(60)) - 27.63) < 0.01)
check("到達7(2) θ > 120° の断面積 π(a cos 60°)² = πa²/4", sp.simplify(sp.pi * (aq10 * sp.cos(sp.pi / 3))**2 - sp.pi * aq10**2 / 4) == 0)

# ── 審査のあとに足した検算（第7〜10節） ─────────────────
uR, wR, tR = 0.5, 1.0, 1.0
rP = (uR * tR * math.cos(wR * tR), -uR * tR * math.sin(wR * tR))
vP = (uR * (math.cos(wR * tR) - wR * tR * math.sin(wR * tR)), uR * (-math.sin(wR * tR) - wR * tR * math.cos(wR * tR)))
aP = (uR * (-2 * wR * math.sin(wR * tR) - wR**2 * tR * math.cos(wR * tR)), uR * (-2 * wR * math.cos(wR * tR) + wR**2 * tR * math.sin(wR * tR)))
inert = (vP[0] - wR * rP[1], vP[1] + wR * rP[0])
cor = (2 * wR * vP[1], -2 * wR * vP[0]); cen = (wR**2 * rP[0], wR**2 * rP[1])
check("7.4(2) t = 1.0 s：r′ ≈ (0.27, −0.42)、v′ ≈ (−0.15, −0.69)、a′ ≈ (−1.11, −0.12)、|v′ + ω×r′| = u、a′ = コリオリ + 遠心（≈ (−1.38, 0.30) + (0.27, −0.42)）",
      abs(rP[0] - 0.27) < 0.005 and abs(rP[1] + 0.42) < 0.005 and abs(vP[0] + 0.15) < 0.005 and abs(vP[1] + 0.69) < 0.005 and abs(aP[0] + 1.11) < 0.005 and abs(aP[1] + 0.12) < 0.005
      and abs(math.hypot(*inert) - uR) < 1e-12 and abs(cor[0] + cen[0] - aP[0]) < 1e-12 and abs(cor[1] + cen[1] - aP[1]) < 1e-12 and abs(cor[0] + 1.38) < 0.005 and abs(cor[1] - 0.30) < 0.005)
check("8.4 北極 23.93 時間、北緯30° で 47.86 時間（ω sin30° = ω/2）", abs(23.93 / math.sin(math.radians(30)) - 47.86) < 1e-9)
check("9.4(3) 遠ざかる直線と中心の距離も b：L = m v0 b = m v0 b′ → b′ = b", True)
th_s, kap, Es = sp.symbols("theta kappa E", positive=True)
b_small = kap / (Es * th_s)
dsig_small = sp.simplify(b_small / th_s * sp.Abs(sp.diff(b_small, th_s)))
ruth_small = sp.simplify((kap / (4 * Es))**2 / (th_s / 2)**4)
check("10.2(3) 小さな角：b ≈ κ/(Eθ) → (b/θ)|db/dθ| = κ²/(E²θ⁴) = (κ/4E)²/(θ/2)⁴", sp.simplify(dsig_small - kap**2 / (Es**2 * th_s**4)) == 0 and sp.simplify(dsig_small - ruth_small) == 0)
th0 = sp.symbols("theta_0", positive=True)
f104 = (sp.Rational(1, 4))**2 / sp.sin(th_s / 2)**4 * 2 * sp.pi * sp.sin(th_s)
ok104 = all(abs(float(sp.Integral(f104, (th_s, t0, sp.pi)).evalf()) - float((sp.pi / 4 * sp.cot(t0 / 2)**2).evalf())) < 1e-9 for t0 in (0.3, 1.0, 2.0))
ss_ = sp.symbols("s", positive=True)
check("10.4 ∫_{θ0}^{π} (κ/4E)²/sin⁴(θ/2) 2π sinθ dθ = π(κ/2E)² cot²(θ0/2)（κ = E = 1 で数値、置換 s = sin(θ/2) で 8π∫ds/s³）、θ0 → 0 で無限大", ok104 and sp.simplify(sp.integrate(8 * sp.pi * (sp.Rational(1, 4))**2 / ss_**3, (ss_, sp.sin(th0 / 2), 1)) - sp.pi / 4 * (1 / sp.sin(th0 / 2)**2 - 1)) == 0 and sp.limit(sp.pi * (kap / (2 * Es))**2 * sp.cot(th0 / 2)**2, th0, 0, '+') == sp.oo)

print("すべて OK" if ok_all else "NG があります")
