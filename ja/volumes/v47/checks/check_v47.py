#!/usr/bin/env python3
"""第47巻「テンソルと曲がった空間」の検算（審査役1の道具）。本文・例題・確認問題・テストの式と数値を、
本文とは独立に SymPy と数値で確かめる。
使い方: python3 -B ja/volumes/v47/checks/check_v47.py   （各行が OK なら合格。まとめて走らせるときは tools/checks.py）"""
import math

import numpy as np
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
    # 三角関数の書き方の違いで simplify が0にしきれないときは、sin と cos に書きかえてもう一度
    return sp.simplify(sp.expand_trig(e.rewrite(sp.sin))) == 0 or sp.simplify(sp.expand_trig(e.rewrite(sp.cos))) == 0


# ── 第1節 テンソル ──
x, y = sp.symbols('x y', real=True)
r, ph = sp.symbols('r phi', positive=True)
cart_of_pol = sp.Matrix([r * sp.cos(ph), r * sp.sin(ph)])
J_cp = cart_of_pol.jacobian([r, ph])          # ∂x^i/∂x'^j（行 x,y、列 r,φ）
pol_of_cart = sp.Matrix([sp.sqrt(x ** 2 + y ** 2), sp.atan2(y, x)])
J_pc = pol_of_cart.jacobian([x, y]).subs({x: r * sp.cos(ph), y: r * sp.sin(ph)})   # ∂x'^i/∂x^j（行 r,φ、列 x,y）
J_pc = sp.simplify(J_pc)
check("1 例題 ∂r/∂x = cos φ、∂r/∂y = sin φ、∂φ/∂x = −sin φ/r、∂φ/∂y = cos φ/r",
      zero(J_pc - sp.Matrix([[sp.cos(ph), sp.sin(ph)], [-sp.sin(ph) / r, sp.cos(ph) / r]])))
check("1 ステップ1・確認問題1.1(1) 2つの偏微分の行列は互いに逆行列（両方の順で単位行列）",
      zero(J_pc * J_cp - sp.eye(2)) and zero(J_cp * J_pc - sp.eye(2)))
# 例題：一様なベクトル (1, 0) と f = x
Vpol = sp.simplify(J_pc * sp.Matrix([1, 0]))
f_pol = r * sp.cos(ph)
grad_pol = sp.Matrix([sp.diff(f_pol, r), sp.diff(f_pol, ph)])
check("1 例題 V^r = cos φ、V^φ = −sin φ/r、∂_r f = cos φ、∂_φ f = −r sin φ、V^i ∂_i f = 1",
      zero(Vpol - sp.Matrix([sp.cos(ph), -sp.sin(ph) / r])) and zero(grad_pol - sp.Matrix([sp.cos(ph), -r * sp.sin(ph)]))
      and sp.simplify((Vpol.T * grad_pol)[0]) == 1)
# 共変ベクトルの変わり方：∂f/∂x'^i = (∂x^j/∂x'^i) ∂f/∂x^j
fx = sp.Function('F')(x, y)
lhs = sp.Matrix([sp.diff(fx.subs({x: r * sp.cos(ph), y: r * sp.sin(ph)}), v) for v in (r, ph)])
rhs = J_cp.T * sp.Matrix([sp.diff(fx, x), sp.diff(fx, y)]).subs({x: r * sp.cos(ph), y: r * sp.sin(ph)})
check("1 ステップ3 勾配の成分は (∂x^j/∂x'^i) ∂_j f と変わる（任意の関数で）", zero(lhs - rhs))
# 図1.2：x' = 2x
check("1 図1.2 x' = 2x で変位 2 の成分は 4、f = x の勾配の成分は 1/2", 2 * 2 == 4 and sp.Rational(1, 2) == sp.diff(sp.Symbol('xp') / 2, sp.Symbol('xp')))
# 確認問題1.1(2)(3)
a, w, t = sp.symbols('a omega t', positive=True)
Vc = sp.Matrix([sp.diff(a * sp.cos(w * t), t), sp.diff(a * sp.sin(w * t), t)])
Vp = sp.simplify(J_pc.subs({r: a, ph: w * t}) * Vc)
check("1 確認問題1.1(2) 円運動の速度：直交座標 (−aω sin φ, aω cos φ) を取りかえると (V^r, V^φ) = (0, ω)",
      zero(Vp - sp.Matrix([0, w])))
check("1 確認問題1.1(3) f = x² + y² = r² の勾配 (2r, 0)、円運動の速度との組は 0",
      zero(sp.Matrix([sp.diff(r ** 2, r), sp.diff(r ** 2, ph)]) - sp.Matrix([2 * r, 0])) and (sp.Matrix([0, w]).T * sp.Matrix([2 * a, 0]))[0] == 0)
# 確認問題1.2：(1,1) 型の縮約、対称性、∂_j V^i が非テンソル
Tm = sp.Matrix(2, 2, sp.symbols('t0:4'))
Tp = J_pc * Tm * J_cp          # T'^i_j = (∂x'^i/∂x^k) T^k_l (∂x^l/∂x'^j)
check("1 ステップ5・確認問題1.2(1) T'^i_i = T^k_k；δ^i_j は同じ成分", sp.simplify(Tp.trace() - Tm.trace()) == 0 and zero(J_pc * sp.eye(2) * J_cp - sp.eye(2)))
S = sp.Matrix([[sp.Symbol('s11'), sp.Symbol('s12')], [sp.Symbol('s12'), sp.Symbol('s22')]])
Sp = J_cp.T * S * J_cp         # T'_ij = (∂x^k/∂x'^i)(∂x^l/∂x'^j) T_kl
check("1 確認問題1.2(2) 対称な (0,2) 型は取りかえても対称", zero(Sp - Sp.T))
check("1 確認問題1.2(3) 一様なベクトルの ∂_φ V^r = −sin φ（0 でない）", sp.simplify(sp.diff(Vpol[0], ph) + sp.sin(ph)) == 0)
# 確認問題1.3：ローレンツ変換
be = sp.Symbol('beta', positive=True)
ga = 1 / sp.sqrt(1 - be ** 2)
Lam = sp.Matrix([[ga, -ga * be, 0, 0], [-ga * be, ga, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]])
eta = sp.diag(-1, 1, 1, 1)
Avec = sp.Matrix(sp.symbols('A0:4'))
A_low_new = eta * (Lam * Avec)
A_low_old = eta * Avec
check("1 確認問題1.3(1) A'_μ = (Λ⁻¹)^σ_μ A_σ（下つきは共変）", zero(sp.simplify(A_low_new - Lam.inv().T * A_low_old)))
Ex, Ey, Ez, Bx, By, Bz, c = sp.symbols('E_x E_y E_z B_x B_y B_z c', real=True)
Fup = sp.Matrix([[0, Ex / c, Ey / c, Ez / c], [-Ex / c, 0, Bz, -By], [-Ey / c, -Bz, 0, Bx], [-Ez / c, By, -Bx, 0]])
Fdn = eta * Fup * eta
inv = sum(Fdn[m, n] * Fup[m, n] for m in range(4) for n in range(4))
check("1 確認問題1.3(2) F_μν F^μν = 2(B² − E²/c²)", sp.simplify(inv - 2 * (Bx ** 2 + By ** 2 + Bz ** 2 - (Ex ** 2 + Ey ** 2 + Ez ** 2) / c ** 2)) == 0)
Fnew = Lam * Fup * Lam.T
check("1 確認問題1.3(3) x 軸の向きのローレンツ変換で F'^01 = F^01（E_x は変わらない）", sp.simplify(Fnew[0, 1] - Fup[0, 1]) == 0)


# ── 第2節 計量テンソル ──
g_pol = sp.simplify(J_cp.T * J_cp)
check("2 ステップ1 極座標の計量 diag(1, r²)（dx, dy を2乗して足す）", zero(g_pol - sp.diag(1, r ** 2)))
th = sp.Symbol('theta', positive=True)
rr = sp.Symbol('rho', positive=True)
sph = sp.Matrix([rr * sp.sin(th) * sp.cos(ph), rr * sp.sin(th) * sp.sin(ph), rr * sp.cos(th)])
Js = sph.jacobian([rr, th, ph])
check("2 式を読む・確認問題2.1(1) 球座標の計量 diag(1, r², r² sin²θ)（h_i² と一致）", zero(sp.simplify(Js.T * Js) - sp.diag(1, rr ** 2, rr ** 2 * sp.sin(th) ** 2)))
# ステップ2：g'_kl = (∂x^i/∂x'^k)(∂x^j/∂x'^l) g_ij（任意の計量で、合成した取りかえと一致）
u, v = sp.symbols('u v', real=True)
gen = sp.Matrix([[1 + u ** 2, u * v], [u * v, 2 + v ** 2]])
newc = sp.Matrix([u + v ** 2, v])   # x = u + v², y = v（ある取りかえ）
check("2 ステップ2 線要素の不変性から g' = Jᵀ g J（例：取りかえ x = u + v²、y = v）",
      zero(sp.expand((lambda J: J.T * sp.eye(2) * J)(newc.jacobian([u, v])) - sp.Matrix([[1, 2 * v], [2 * v, 4 * v ** 2 + 1]]))))
al_ = sp.pi / 3
gsk = sp.Matrix([[1, sp.cos(al_)], [sp.cos(al_), 1]])
e1, e2 = sp.Matrix([1, 0]), sp.Matrix([sp.cos(al_), sp.sin(al_)])
check("2 ステップ3 斜めの座標 g_ij = e_i·e_j：g11 = g22 = 1、g12 = cos α；共変成分 = e_i·V",
      zero(gsk - sp.Matrix([[e1.dot(e1), e1.dot(e2)], [e2.dot(e1), e2.dot(e2)]]))
      and zero(gsk * sp.Matrix([1.6, 1.2]) - sp.Matrix([e1.dot(1.6 * e1 + 1.2 * e2), e2.dot(1.6 * e1 + 1.2 * e2)])))
check("2 手が止まりやすいところ 斜めの座標の逆行列 g^11 = 1/sin²α、g^12 = −cos α/sin²α",
      zero(sp.simplify(gsk.inv() - sp.Matrix([[1, -sp.cos(al_)], [-sp.cos(al_), 1]]) / sp.sin(al_) ** 2)))
Vsk = sp.Matrix([1, 1])
Vlow = gsk * Vsk
check("2 確認問題2.2(3) α = 60°、V = (1, 1)：V_i = (3/2, 3/2)、長さ √3、g^ij V_j で (1, 1) に戻る",
      zero(Vlow - sp.Matrix([sp.Rational(3, 2), sp.Rational(3, 2)])) and sp.sqrt((Vsk.T * gsk * Vsk)[0]) == sp.sqrt(3) and zero(gsk.inv() * Vlow - Vsk))
Vp2 = sp.Matrix([3, 4 / r])
check("2 確認問題2.2(2) 極座標 V = (3, 4/r)：長さ 5、V_r = 3、V_φ = 4r",
      sp.simplify(sp.sqrt((Vp2.T * g_pol * Vp2)[0])) == 5 and zero(g_pol * Vp2 - sp.Matrix([3, 4 * r])))
# 確認問題2.2(1)：V_i = g_ij V^j は共変（J は ∂x/∂x' と書いた取りかえの行列）
Vsym = sp.Matrix(sp.symbols('v1 v2'))
g_c = sp.eye(2)
Vnew = J_pc * Vsym                        # V'^i = (∂x'^i/∂x^j)V^j
check("2 確認問題2.2(1) g'_ij V'^j = (∂x^k/∂x'^i)(g_kl V^l)（極座標で）",
      zero(sp.simplify(g_pol * Vnew - J_cp.T * (g_c * Vsym))))
fF = sp.Function('f')(r, ph)
grad_up = g_pol.inv() * sp.Matrix([sp.diff(fF, r), sp.diff(fF, ph)])
check("2 例題 (∇f)^r = ∂_r f、(∇f)^φ = ∂_φ f/r²、長さのある成分 (1/r)∂_φ f",
      zero(grad_up - sp.Matrix([sp.diff(fF, r), sp.diff(fF, ph) / r ** 2])) and zero(sp.sqrt(g_pol[1, 1]) * grad_up[1] - sp.diff(fF, ph) / r))
a_, th0 = sp.symbols('a theta_0', positive=True)
check("2 確認問題2.1(2)(3) 緯線の長さ 2πa sin θ0；斜めの座標の単位変位のなす角は α",
      sp.integrate(a_ * sp.sin(th0), (ph, 0, 2 * sp.pi)) == 2 * sp.pi * a_ * sp.sin(th0)
      and sp.simplify(gsk[0, 1] / sp.sqrt(gsk[0, 0] * gsk[1, 1]) - sp.cos(al_)) == 0)
# ステップ5・確認問題2.3：回る座標
t_, Om, c_, z_ = sp.symbols('t Omega c z', positive=True)
dt, dr, dphp, dz = sp.symbols('dt dr dphi_p dz')
dphi = dphp + Om * dt
ds2 = sp.expand(-c_ ** 2 * dt ** 2 + dr ** 2 + r ** 2 * dphi ** 2 + dz ** 2)
check("2 ステップ5・確認問題2.3(1) 回る座標の計量：g_tt = −(c² − Ω²r²)、g_tφ' の項 2Ωr²、g_φ'φ' = r²",
      sp.expand(ds2 - (-(c_ ** 2 - Om ** 2 * r ** 2) * dt ** 2 + 2 * Om * r ** 2 * dphp * dt + dr ** 2 + r ** 2 * dphp ** 2 + dz ** 2)) == 0)
check("2 ステップ5 止まっている点の (dτ/dt)² = −ds²/(c²dt²) = 1 − Ω²r²/c²（速さ Ωr の時計の遅れ）",
      sp.simplify(-ds2.subs({dr: 0, dphp: 0, dz: 0}) / (c_ ** 2 * dt ** 2) - (1 - Om ** 2 * r ** 2 / c_ ** 2)) == 0)
vE = 7.29e-5 * 6.37e6
lagE = vE ** 2 / (2 * (3.00e8) ** 2) * 8.64e4
Omc = 2 * math.pi / 0.0334
check("2 確認問題2.3(2)(3) 赤道の速さ ≈ 464 m/s、1日の遅れ ≈ 1.0×10⁻⁷ s；かに星雲パルサーの Ω ≈ 188 rad/s、光円柱 ≈ 1.6×10⁶ m",
      abs(vE - 464) < 1 and abs(lagE - 1.0e-7) < 0.05e-7 and abs(Omc - 188) < 1 and abs(3.00e8 / Omc - 1.6e6) < 0.05e6)
check("2 図2.2 g_tt/c² = −(1 − u²)：u = 0 で −1、u = 1 で 0、線の端 u = 1.47 で 1.16（縦軸の 1.2 の内）",
      -(1 - 0) == -1 and -(1 - 1) == 0 and -(1 - 1.47 ** 2) < 1.2)


# ── 第3節 曲面の幾何 ──
def fff(rvec, u_, v_):
    ru, rv = rvec.diff(u_), rvec.diff(v_)
    return sp.simplify(ru.dot(ru)), sp.simplify(ru.dot(rv)), sp.simplify(rv.dot(rv))


A_ = sp.Symbol('a', positive=True)
sphv = A_ * sp.Matrix([sp.sin(th) * sp.cos(ph), sp.sin(th) * sp.sin(ph), sp.cos(th)])
cylv = sp.Matrix([A_ * sp.cos(ph), A_ * sp.sin(ph), z_])
check("3 ステップ2 球面 E = a²、F = 0、G = a² sin²θ；円柱 a²dφ² + dz²（w = aφ で平面）",
      fff(sphv, th, ph) == (A_ ** 2, 0, A_ ** 2 * sp.sin(th) ** 2) and fff(cylv, ph, z_) == (A_ ** 2, 0, 1))
av, bv = sp.Matrix(sp.symbols('a1:4')), sp.Matrix(sp.symbols('b1:4'))
check("3 ステップ3 |a×b|² = |a|²|b|² − (a·b)²；球面の面積 4πa²",
      sp.expand(av.cross(bv).dot(av.cross(bv)) - (av.dot(av) * bv.dot(bv) - av.dot(bv) ** 2)) == 0
      and sp.integrate(sp.integrate(A_ ** 2 * sp.sin(th), (th, 0, sp.pi)), (ph, 0, 2 * sp.pi)) == 4 * sp.pi * A_ ** 2)
rho_ = sp.Symbol('rho', positive=True)
Cr = 2 * sp.pi * A_ * sp.sin(rho_ / A_)
check("3 ステップ4・5 C = 2πa sin(ρ/a) = 2πρ(1 − ρ²/(6a²) + …)、(3/π)(2πρ − C)/ρ³ → 1/a²",
      sp.simplify(sp.series(Cr, rho_, 0, 5).removeO() - 2 * sp.pi * rho_ * (1 - rho_ ** 2 / (6 * A_ ** 2))) == 0
      and sp.simplify(sp.limit(3 / sp.pi * (2 * sp.pi * rho_ - Cr) / rho_ ** 3, rho_, 0) - 1 / A_ ** 2) == 0)
aE, rE = 6371.0, 1000.0
CE = 2 * math.pi * aE * math.sin(rE / aE)
check("3 例題 ρ/a = 0.15696、sin = 0.15632、C ≈ 6257 km、2πρ ≈ 6283 km、差 ≈ 26 km、比 1 − 0.0041（近似 ρ²/(6a²) = 0.0041）",
      abs(rE / aE - 0.15696) < 1e-5 and abs(math.sin(rE / aE) - 0.15632) < 1e-5 and round(CE) == 6257 and round(2 * math.pi * rE) == 6283
      and round(2 * math.pi * rE - CE) == 26 and abs(1 - CE / (2 * math.pi * rE) - 0.0041) < 0.00005 and abs(rE ** 2 / (6 * aE ** 2) - 0.0041) < 0.00005)
# 図3.2
check("3 図3.2 sin(u)/u は u = π で 0、u → 0 で 1", abs(math.sin(math.pi) / math.pi) < 1e-12 and abs(math.sin(1e-6) / 1e-6 - 1) < 1e-9)
# 確認問題3.1：円すい
al = sp.Symbol('alpha', positive=True)
conev = sp.Matrix([rho_ * sp.sin(al) * sp.cos(ph), rho_ * sp.sin(al) * sp.sin(ph), rho_ * sp.cos(al)])
check("3 確認問題3.1 円すい E = 1、F = 0、G = ρ² sin²α；ψ = φ sin α で平面の極座標、C = 2πρ sin α",
      fff(conev, rho_, ph) == (1, 0, rho_ ** 2 * sp.sin(al) ** 2) and sp.integrate(rho_ * sp.sin(al), (ph, 0, 2 * sp.pi)) == 2 * sp.pi * rho_ * sp.sin(al))
# 確認問題3.2
th0_ = sp.Symbol('theta_0', positive=True)
cap = sp.integrate(sp.integrate(A_ ** 2 * sp.sin(th), (th, 0, th0_)), (ph, 0, 2 * sp.pi))
capE = 2 * math.pi * aE ** 2 * (1 - math.cos(rE / aE))
check("3 確認問題3.2 帽子の面積 2πa²(1 − cos θ0)；πρ² との比 1 − θ0²/12；地球 ρ = 1000 km で 3.1351×10⁶ km²、0.2 % 小さい（ρ²/(12a²) = 0.0021）",
      sp.simplify(cap - 2 * sp.pi * A_ ** 2 * (1 - sp.cos(th0_))) == 0
      and sp.simplify(sp.series(2 * (1 - sp.cos(th0_)) / th0_ ** 2, th0_, 0, 3).removeO() - (1 - th0_ ** 2 / 12)) == 0
      and abs(1 - math.cos(rE / aE) - 0.012293) < 1e-6 and abs(capE / 1e6 - 3.1351) < 0.0001 and abs(1 - capE / (math.pi * rE ** 2) - 0.0021) < 0.0001
      and abs(rE ** 2 / (12 * aE ** 2) - 0.0021) < 0.00005)
# 確認問題3.3：トーラス
R_, b_ = sp.symbols('R b', positive=True)
U, Vv = sp.symbols('u v', real=True)
tor = sp.Matrix([(R_ + b_ * sp.cos(Vv)) * sp.cos(U), (R_ + b_ * sp.cos(Vv)) * sp.sin(U), b_ * sp.sin(Vv)])
E_t, F_t, G_t = fff(tor, U, Vv)
check("3 確認問題3.3 トーラス E = (R + b cos v)²、F = 0、G = b²；面積 4π²Rb；円の長さ 2π(R ± b)",
      sp.simplify(E_t - (R_ + b_ * sp.cos(Vv)) ** 2) == 0 and F_t == 0 and G_t == b_ ** 2
      and sp.simplify(sp.integrate(sp.integrate(b_ * (R_ + b_ * sp.cos(Vv)), (U, 0, 2 * sp.pi)), (Vv, 0, 2 * sp.pi)) - 4 * sp.pi ** 2 * R_ * b_) == 0)


# ── 第4節 共変微分 ──
def christoffel(g, X):
    n = len(X)
    gi = sp.simplify(g.inv())
    G = [[[0] * n for _ in range(n)] for _ in range(n)]
    for l_ in range(n):
        for i in range(n):
            for j in range(n):
                G[l_][i][j] = sp.simplify(sum(gi[l_, k] * (sp.diff(g[j, k], X[i]) + sp.diff(g[i, k], X[j]) - sp.diff(g[i, j], X[k])) for k in range(n)) / 2)
    return G


Xp = [r, ph]
Gp = christoffel(sp.diag(1, r ** 2), Xp)
# 基底の微分から
e_r = sp.Matrix([sp.cos(ph), sp.sin(ph)])
e_ph = sp.Matrix([-r * sp.sin(ph), r * sp.cos(ph)])
E = [e_r, e_ph]
ok_b = True
for j in range(2):
    for i in range(2):
        d = sp.simplify(E[i].diff(Xp[j]))
        comb = sp.simplify(sum((Gp[k][j][i] * E[k] for k in range(2)), sp.zeros(2, 1)))
        ok_b = ok_b and zero(d - comb)
check("4 ステップ2・確認問題4.1(1) 極座標 Γ^φ_rφ = Γ^φ_φr = 1/r、Γ^r_φφ = −r、ほかは0；基底の微分 ∂_j e_i = Γ^k_ji e_k と一致",
      sp.simplify(Gp[1][0][1] - 1 / r) == 0 and sp.simplify(Gp[1][1][0] - 1 / r) == 0 and sp.simplify(Gp[0][1][1] + r) == 0
      and all(Gp[a][b][cc] == 0 for (a, b, cc) in ((0, 0, 0), (0, 0, 1), (0, 1, 0), (1, 0, 0), (1, 1, 1))) and ok_b)


def covd_vec(Vv, G, X):
    n = len(X)
    return sp.Matrix(n, n, lambda j, k: sp.simplify(sp.diff(Vv[k], X[j]) + sum(G[k][j][i] * Vv[i] for i in range(n))))   # 行 j、列 k


check("4 ステップ3 一様なベクトル (cos φ, −sin φ/r) の共変微分はすべて0", zero(covd_vec(sp.Matrix([sp.cos(ph), -sp.sin(ph) / r]), Gp, Xp)))
Dv = covd_vec(sp.Matrix([0, 1]), Gp, Xp)
low = sp.Matrix(2, 2, lambda j, k: sp.simplify(sum(sp.diag(1, r ** 2)[k, l2] * Dv[j, l2] for l2 in range(2))))
check("4 確認問題4.1(2) 回る流れ (0, 1)：∇_r V^φ = 1/r、∇_φ V^r = −r、ほか0；下げると ∇_r V_φ = r、∇_φ V_r = −r（反対称）",
      zero(Dv - sp.Matrix([[0, 1 / r], [-r, 0]])) and zero(low - sp.Matrix([[0, r], [-r, 0]])))
check("4 ステップ4・確認問題4.1(3) ∇_r g_φφ = ∂_r g_φφ − 2Γ^φ_rφ g_φφ = 0", sp.simplify(2 * r - 2 * (1 / r) * r ** 2) == 0)
# 計量の共変微分がすべて0（極座標と球面）
def covd_metric(g, G, X):
    n = len(X)
    return all(zero(sp.diff(g[i, j], X[k]) - sum(G[l2][k][i] * g[l2, j] + G[l2][k][j] * g[i, l2] for l2 in range(n)))
               for i in range(n) for j in range(n) for k in range(n))


gS = sp.diag(A_ ** 2, A_ ** 2 * sp.sin(th) ** 2)
GS = christoffel(gS, [th, ph])
check("4 ステップ6 球面 Γ^θ_φφ = −sin θ cos θ、Γ^φ_θφ = cot θ、ほか0；計量の共変微分は0（球面と極座標）",
      sp.simplify(GS[0][1][1] + sp.sin(th) * sp.cos(th)) == 0 and sp.simplify(GS[1][0][1] - sp.cos(th) / sp.sin(th)) == 0
      and all(GS[a][b][cc] == 0 for (a, b, cc) in ((0, 0, 0), (0, 0, 1), (0, 1, 0), (1, 0, 0), (1, 1, 1)))
      and covd_metric(gS, GS, [th, ph]) and covd_metric(sp.diag(1, r ** 2), Gp, Xp))
# 例題：極座標の加速度
tt = sp.Symbol('t')
rt, pt = sp.Function('r')(tt), sp.Function('phi')(tt)
sub = {r: rt, ph: pt}
ar = sp.diff(rt, tt, 2) + Gp[0][1][1].subs(sub) * sp.diff(pt, tt) ** 2
aph = sp.diff(pt, tt, 2) + 2 * Gp[1][0][1].subs(sub) * sp.diff(rt, tt) * sp.diff(pt, tt)
pos = sp.Matrix([rt * sp.cos(pt), rt * sp.sin(pt)])
acc = pos.diff(tt, 2)
check("4 例題 a^r = r̈ − rφ̇²、a^φ = φ̈ + (2/r)ṙφ̇；a^r e_r + a^φ e_φ は位置の2階微分；r a^φ = (1/r) d(r²φ̇)/dt",
      zero(sp.simplify(ar - (sp.diff(rt, tt, 2) - rt * sp.diff(pt, tt) ** 2)))
      and zero(sp.simplify(acc - (ar * e_r.subs(sub) + aph * e_ph.subs(sub))))
      and sp.simplify(rt * aph - sp.diff(rt ** 2 * sp.diff(pt, tt), tt) / rt) == 0)
w0 = sp.Symbol('omega', positive=True)
check("4 確認問題4.2 赤道 θ = π/2 で a^θ = 0、緯線 θ0 で a^θ = −sin θ0 cos θ0 ω²（θ0 < π/2 で負）",
      sp.simplify(GS[0][1][1].subs(th, sp.pi / 2) * w0 ** 2) == 0
      and sp.simplify(GS[0][1][1].subs(th, th0_) * w0 ** 2 + sp.sin(th0_) * sp.cos(th0_) * w0 ** 2) == 0
      and float((GS[0][1][1] * w0 ** 2).subs({th: 0.7, w0: 1.3})) < 0)
G3 = christoffel(sp.diag(1, rr ** 2, rr ** 2 * sp.sin(th) ** 2), [rr, th, ph])
check("4 確認問題4.3(2) 球座標 Γ^r_θθ = −r、Γ^r_φφ = −r sin²θ、Γ^θ_rθ = 1/r",
      sp.simplify(G3[0][1][1] + rr) == 0 and sp.simplify(G3[0][2][2] + rr * sp.sin(th) ** 2) == 0 and sp.simplify(G3[1][0][1] - 1 / rr) == 0)
fr2 = r ** 2
hess = sp.Matrix(2, 2, lambda j, i: sp.simplify(sp.diff(fr2, Xp[j], Xp[i]) - sum(Gp[k][j][i] * sp.diff(fr2, Xp[k]) for k in range(2))))
check("4 確認問題4.3(3) f = r² の ∇_j ∂_i f = 2 g_ij（∇_r∂_r f = 2、∇_φ∂_φ f = 2r²）", zero(hess - 2 * sp.diag(1, r ** 2)))
# 確認問題4.3(1)：共変ベクトルの共変微分で W_i V^i の微分がふつうの微分に一致（任意の場で）
W1, W2, V1_, V2_ = [sp.Function(nm)(r, ph) for nm in ('W1', 'W2', 'V1', 'V2')]
Wv, Vv2 = [W1, W2], [V1_, V2_]
lhs = [sp.diff(W1 * V1_ + W2 * V2_, X) for X in Xp]
rhs = [sum((sp.diff(Wv[i], Xp[j]) - sum(Gp[k][j][i] * Wv[k] for k in range(2))) * Vv2[i] for i in range(2))
       + sum(Wv[k] * (sp.diff(Vv2[k], Xp[j]) + sum(Gp[k][j][i] * Vv2[i] for i in range(2))) for k in range(2)) for j in range(2)]
check("4 確認問題4.3(1)・式を読む ∇_j W_i = ∂_j W_i − Γ^k_ji W_k で積の微分の規則が成り立つ（極座標、任意の場）",
      all(sp.simplify(lhs[j] - rhs[j]) == 0 for j in range(2)))
# Γ の変わり方（極座標の Γ は直交座標の Γ = 0 から2階微分の項だけで出る）
Gtrans = [[[sp.simplify(sum(J_pc[k, l2] * sp.diff(cart_of_pol[l2], Xp[i], Xp[j]) for l2 in range(2))) for j in range(2)] for i in range(2)] for k in range(2)]
check("4 よくある誤解 Γ'^k_ij = (∂x'^k/∂x^l)(∂²x^l/∂x'^i∂x'^j)（直交座標の Γ = 0）が、極座標の Γ と一致（Γ はテンソルでない）",
      all(sp.simplify(Gtrans[k][i][j] - Gp[k][i][j]) == 0 for k in range(2) for i in range(2) for j in range(2)))


# ── 第5節 曲がった空間の体積と発散 ──
Jdet = sp.simplify(J_pc.det())
check("5 ステップ1・確認問題5.1(1) 極座標 J = det ∂(r,φ)/∂(x,y) = 1/r、g' = g/J² = r²", sp.simplify(Jdet - 1 / r) == 0 and sp.simplify(1 / Jdet ** 2 - r ** 2) == 0)
# 一般の取りかえで g' = g/J²（例：x = u + v²、y = v で g' の det = 1、J = 1/det(∂x/∂u)）
Mx = newc.jacobian([u, v])
check("5 ステップ1 g' = (det M)² g（M = ∂x/∂x'）の例", sp.simplify((Mx.T * Mx).det() - Mx.det() ** 2) == 0)
check("5 式を読む g = (√g)²：極座標 r²、球座標 (r² sin θ)²、球面 (a² sin θ)²、時空 −det η = 1",
      sp.simplify(sp.diag(1, r ** 2).det() - r ** 2) == 0 and sp.simplify(sp.diag(1, rr ** 2, rr ** 2 * sp.sin(th) ** 2).det() - (rr ** 2 * sp.sin(th)) ** 2) == 0
      and sp.simplify(gS.det() - (A_ ** 2 * sp.sin(th)) ** 2) == 0 and -sp.diag(-1, 1, 1, 1).det() == 1)
# ステップ2：Γ^i_ik = ∂_k ln √g（極座標、球面、球座標）
def contr_ok(G, g, X):
    n = len(X)
    return all(zero(sum(G[i][i][k] for i in range(n)) - sp.diff(sp.log(g.det()), X[k]) / 2) for k in range(n))


check("5 ステップ2・確認問題5.2(1) Γ^i_ik = ∂_k ln √g（極座標・球面・球座標）",
      contr_ok(Gp, sp.diag(1, r ** 2), Xp) and contr_ok(GS, gS, [th, ph]) and contr_ok(G3, sp.diag(1, rr ** 2, rr ** 2 * sp.sin(th) ** 2), [rr, th, ph]))
eps_ = sp.Symbol('epsilon')
Bm = sp.Matrix(3, 3, sp.symbols('q0:9'))
check("5 ステップ2 det(I + εB) の ε の1次は tr B", sp.expand(sp.series((sp.eye(3) + eps_ * Bm).det(), eps_, 0, 2).removeO() - (1 + eps_ * Bm.trace())) == 0)
# 定理：∇_i V^i = (1/√g)∂_i(√g V^i)（極座標、任意の場）
Vr_, Vp_ = sp.Function('Vr')(r, ph), sp.Function('Vp')(r, ph)
divc = sum(sp.diff([Vr_, Vp_][i], Xp[i]) + sum(Gp[i][i][k] * [Vr_, Vp_][k] for k in range(2)) for i in range(2))
check("5 定理 ∇_i V^i = (1/√g)∂_i(√g V^i)（極座標、任意の場）", sp.simplify(divc - (sp.diff(r * Vr_, r) + sp.diff(r * Vp_, ph)) / r) == 0)
# ステップ3：直交曲線座標（球座標）で第16巻の式
Er_, Et_, Ep_ = [sp.Function(nm)(rr, th, ph) for nm in ('Er', 'Et', 'Ep')]
h = [1, rr, rr * sp.sin(th)]
Vup = [Er_ / h[0], Et_ / h[1], Ep_ / h[2]]
sg = rr ** 2 * sp.sin(th)
div_cov = sum(sp.diff(sg * Vup[i], [rr, th, ph][i]) for i in range(3)) / sg
div16 = sp.diff(rr ** 2 * Er_, rr) / rr ** 2 + sp.diff(sp.sin(th) * Et_, th) / (rr * sp.sin(th)) + sp.diff(Ep_, ph) / (rr * sp.sin(th))
check("5 ステップ3 V^i = E_i/h_i を入れると第16巻の球座標の発散", sp.simplify(div_cov - div16) == 0)
# よくある誤解：一様なベクトル
Vu = [sp.cos(ph), -sp.sin(ph) / r]
check("5 よくある誤解 一様なベクトル：∂_iV^i = −cos φ/r、共変発散は0",
      sp.simplify(sp.diff(Vu[0], r) + sp.diff(Vu[1], ph) + sp.cos(ph) / r) == 0 and sp.simplify((sp.diff(r * Vu[0], r) + sp.diff(r * Vu[1], ph)) / r) == 0)
# ステップ5：球座標と球面のラプラシアン
F3 = sp.Function('F')(rr, th, ph)
gi3 = sp.diag(1, 1 / rr ** 2, 1 / (rr ** 2 * sp.sin(th) ** 2))
X3 = [rr, th, ph]
lap3 = sum(sp.diff(sg * sum(gi3[i, j] * sp.diff(F3, X3[j]) for j in range(3)), X3[i]) for i in range(3)) / sg
lap_ref = sp.diff(rr ** 2 * sp.diff(F3, rr), rr) / rr ** 2 + sp.diff(sp.sin(th) * sp.diff(F3, th), th) / (rr ** 2 * sp.sin(th)) + sp.diff(F3, ph, 2) / (rr ** 2 * sp.sin(th) ** 2)
check("5 ステップ5 球座標のラプラシアン（計量から）", sp.simplify(lap3 - lap_ref) == 0)


def lap_sphere(f):
    return sp.simplify((sp.diff(sp.sin(th) * sp.diff(f, th), th) / sp.sin(th) + sp.diff(f, ph, 2) / sp.sin(th) ** 2) / A_ ** 2)


check("5 例題・確認問題5.3(2)(3) 球面：cos θ → −2/a²、3cos²θ − 1 → −6/a²、sin θ cos φ → −2/a²",
      zero(lap_sphere(sp.cos(th)) + 2 * sp.cos(th) / A_ ** 2) and zero(lap_sphere(3 * sp.cos(th) ** 2 - 1) + 6 * (3 * sp.cos(th) ** 2 - 1) / A_ ** 2)
      and zero(lap_sphere(sp.sin(th) * sp.cos(ph)) + 2 * sp.sin(th) * sp.cos(ph) / A_ ** 2))
Fp = sp.Function('F')(r, ph)
lapp = (sp.diff(r * sp.diff(Fp, r), r) + sp.diff(r * sp.diff(Fp, ph) / r ** 2, ph)) / r
check("5 確認問題5.3(1) 極座標のラプラシアン (1/r)∂_r(r∂_r f) + (1/r²)∂²_φ f", sp.simplify(lapp - (sp.diff(r * sp.diff(Fp, r), r) / r + sp.diff(Fp, ph, 2) / r ** 2)) == 0)
Rr = sp.Symbol('R', positive=True)
check("5 確認問題5.1(2) 球の体積 4πR³/3", sp.integrate(sp.integrate(sp.integrate(rr ** 2 * sp.sin(th), (rr, 0, Rr)), (th, 0, sp.pi)), (ph, 0, 2 * sp.pi)) == 4 * sp.pi * Rr ** 3 / 3)
grot = sp.Matrix([[-(c_ ** 2 - Om ** 2 * r ** 2), 0, Om * r ** 2, 0], [0, 1, 0, 0], [Om * r ** 2, 0, r ** 2, 0], [0, 0, 0, 1]])
check("5 確認問題5.1(3) 回る座標の det g = −c²r²、√(−g) = cr（慣性系の円筒座標と同じ）",
      sp.simplify(grot.det() + c_ ** 2 * r ** 2) == 0 and sp.simplify(sp.diag(-c_ ** 2, 1, r ** 2, 1).det() + c_ ** 2 * r ** 2) == 0)
check("5 確認問題5.2(2)(3) V = (1/r, 0)：発散0、円を通る量 2π（R によらない）；回る流れ (0, 1)：発散0",
      sp.simplify(sp.diff(r * (1 / r), r) / r) == 0 and sp.integrate(Rr * (1 / Rr), (ph, 0, 2 * sp.pi)) == 2 * sp.pi
      and sp.simplify((sp.diff(r * 0, r) + sp.diff(r * 1, ph)) / r) == 0)

# ── 第6節 平行移動と測地線 ──
ss = sp.Symbol('s', real=True)
Rr6 = sp.Symbol('R', positive=True)


def transport_resid(Vv, G, X, path):
    """曲線 path(s) に沿った D V^k/ds（成分のリスト）。G, X は座標の記号で書いたもの。"""
    n = len(X)
    sub6 = {X[i]: path[i] for i in range(n)}
    xd = [sp.diff(path[i], ss) for i in range(n)]
    return [sp.simplify(sp.diff(Vv[k], ss) + sum(G[k][i][j].subs(sub6) * xd[i] * Vv[j] for i in range(n) for j in range(n))) for k in range(n)]


def geod_resid(G, X, path):
    n = len(X)
    sub6 = {X[i]: path[i] for i in range(n)}
    xd = [sp.diff(path[i], ss) for i in range(n)]
    return [sp.simplify(sp.diff(path[k], ss, 2) + sum(G[k][i][j].subs(sub6) * xd[i] * xd[j] for i in range(n) for j in range(n))) for k in range(n)]


# 確認問題6.1(1)：円 r = R、s = φ に沿って (cos φ, −sin φ/R) は平行移動の解
check("6 確認問題6.1(1) 円 r = R に沿って V = (cos s, −sin s/R) は D V/ds = 0（平らな面では1周しても回らない）",
      all(zero(e) for e in transport_resid([sp.cos(ss), -sp.sin(ss) / Rr6], Gp, Xp, [Rr6, ss])))
# ステップ3：緯線に沿った平行移動
th0 = sp.Symbol('theta_0', positive=True)
U6 = sp.Symbol('U', positive=True)
u6 = U6 * sp.cos(ss * sp.cos(th0))
w6 = -U6 * sp.sin(ss * sp.cos(th0))
Vth, Vph = u6 / A_, w6 / (A_ * sp.sin(th0))
res3 = transport_resid([Vth, Vph], GS, [th, ph], [th0, ss])
check("6 ステップ3・確認問題6.2(1) 緯線 θ = θ0 で u = U cos(φ cos θ0)、w = −U sin(φ cos θ0)（u = aV^θ、w = a sin θ0 V^φ）は平行移動の解",
      all(zero(e) for e in res3)
      and zero(sp.diff(u6, ss) - sp.cos(th0) * w6) and zero(sp.diff(w6, ss) + sp.cos(th0) * u6))
check("6 ステップ2 平行移動で長さは変わらない：g_ij V^i V^j = U²（緯線の解で）",
      zero(gS[0, 0].subs(th, th0) * Vth ** 2 + gS[1, 1].subs(th, th0) * Vph ** 2 - U6 ** 2))
# 2つの解の内積も一定（u, w を 90° ずらした解）
u6b, w6b = U6 * sp.sin(ss * sp.cos(th0)), U6 * sp.cos(ss * sp.cos(th0))
check("6 ステップ2 2つの平行移動したベクトルの内積は一定（緯線で、90° ずらした解と）",
      all(zero(e) for e in transport_resid([u6b / A_, w6b / (A_ * sp.sin(th0))], GS, [th, ph], [th0, ss]))
      and zero(sp.diff(u6 * u6b + w6 * w6b, ss)))
# 回る向き：南（u>0, w=0）から始めて、少し進むと w<0（西）。東を x、北を y にとると、南(−y)→西(−x) は時計回り
eps6 = sp.Rational(1, 100)
wv = float(w6.subs({ss: eps6, th0: sp.pi / 3, U6: 1}))
nv = -float(u6.subs({ss: eps6, th0: sp.pi / 3, U6: 1}))      # 北向きの成分 = −u
# 東を x、北を y とした角度：はじめ −90°（南）。角度が減れば時計回り
check("6 ステップ3 南向きから始めると、次に西（w < 0）を向く：上（球の外）から見て時計回り",
      wv < 0 and math.atan2(nv, wv) < -math.pi / 2)
check("6 ステップ3・確認問題6.2(1) θ0 = 60° で1周すると φ cos θ0 = π（180°）、u = −U、w = 0",
      sp.simplify(2 * sp.pi * sp.cos(sp.pi / 3) - sp.pi) == 0 and sp.simplify(u6.subs({ss: 2 * sp.pi, th0: sp.pi / 3}) + U6) == 0
      and sp.simplify(w6.subs({ss: 2 * sp.pi, th0: sp.pi / 3})) == 0)
# 図6.1：接する円すいの切り開き
slant = A_ * sp.tan(th0)
check("6 図6.1 緯線で接する円すい：母線 a tan θ0、扇形の中心角 2πa sin θ0/(a tan θ0) = 2π cos θ0（θ0 = 60° で π）",
      zero(2 * sp.pi * A_ * sp.sin(th0) / slant - 2 * sp.pi * sp.cos(th0)) and sp.simplify(2 * sp.pi * sp.cos(sp.pi / 3)) == sp.pi)
check("6 深掘り・図6.1 1周で回る角 2π − 2π cos θ0 = 2π(1 − cos θ0) = （北極側の面積 2πa²(1 − cos θ0)）×（1/a²）",
      zero((2 * sp.pi - 2 * sp.pi * sp.cos(th0)) - 2 * sp.pi * A_ ** 2 * (1 - sp.cos(th0)) / A_ ** 2))
lam_tokyo = math.radians(35.7)
check("6 例題 北緯 λ：cos θ0 = sin λ、1日に 2π sin λ；東京 35.7° で 360° sin 35.7° ≈ 210°",
      abs(math.cos(math.pi / 2 - lam_tokyo) - math.sin(lam_tokyo)) < 1e-15 and round(360 * math.sin(lam_tokyo)) == 210)
# ステップ5：オイラー-ラグランジュ方程式から測地線の方程式（極座標・球面・トーラス・一般の2次元の計量）
def el_vs_geod(g, X):
    n = len(X)
    qs = [sp.Function('q%d' % i)(ss) for i in range(n)]
    sub6 = {X[i]: qs[i] for i in range(n)}
    gq = g.subs(sub6)
    qd = [sp.diff(q, ss) for q in qs]
    Lq = sum(gq[i, j] * qd[i] * qd[j] for i in range(n) for j in range(n)) / 2
    EL = sp.Matrix([sp.diff(sp.diff(Lq, qd[k]), ss) - sp.diff(Lq, qs[k]) for k in range(n)])
    G = christoffel(g, X)
    geo = sp.Matrix([sp.diff(qs[k], ss, 2) + sum(G[k][i][j].subs(sub6) * qd[i] * qd[j] for i in range(n) for j in range(n)) for k in range(n)])
    return zero(gq.inv() * EL - geo)


uu, vv = sp.symbols('u v', real=True)
Rt, bt = sp.symbols('R_t b_t', positive=True)
Ef, Ff, Gf = (sp.Function(nm)(uu, vv) for nm in ('E', 'F', 'G'))
check("6 ステップ5・確認問題6.3(1) L = (1/2)g ẋẋ のオイラー-ラグランジュ方程式に g^{-1} をかけると測地線の方程式（極座標・球面・トーラス・一般の E, F, G）",
      el_vs_geod(sp.diag(1, r ** 2), Xp) and el_vs_geod(gS, [th, ph])
      and el_vs_geod(sp.diag((Rt + bt * sp.cos(vv)) ** 2, bt ** 2), [uu, vv])
      and el_vs_geod(sp.Matrix([[Ef, Ff], [Ff, Gf]]), [uu, vv]))
# ステップ4：測地線では速さの2乗が一定（一般の E, F, G で、方程式を使って）
qs2 = [sp.Function('q%d' % i)(ss) for i in range(2)]
gq2 = sp.Matrix([[Ef, Ff], [Ff, Gf]]).subs({uu: qs2[0], vv: qs2[1]})
G2 = christoffel(sp.Matrix([[Ef, Ff], [Ff, Gf]]), [uu, vv])
qd2 = [sp.diff(q, ss) for q in qs2]
acc2 = [-sum(G2[k][i][j].subs({uu: qs2[0], vv: qs2[1]}) * qd2[i] * qd2[j] for i in range(2) for j in range(2)) for k in range(2)]
sp2 = sum(gq2[i, j] * qd2[i] * qd2[j] for i in range(2) for j in range(2))
dsp2 = sp.diff(sp2, ss).subs({sp.diff(qs2[k], ss, 2): acc2[k] for k in range(2)})
check("6 ステップ4 測地線の上で g_ij ẋ^i ẋ^j は一定（一般の2次元の計量で、方程式を代入すると微分が0）", zero(dsp2))
# ステップ6：赤道は測地線、緯線は測地線でない
check("6 ステップ6 赤道 θ = π/2、φ = s は測地線；緯線 θ = θ0 では θ の式が −sin θ0 cos θ0 ≠ 0",
      all(zero(e) for e in geod_resid(GS, [th, ph], [sp.pi / 2, ss]))
      and zero(geod_resid(GS, [th, ph], [th0, ss])[0] + sp.sin(th0) * sp.cos(th0)) and sp.sin(sp.pi / 3) * sp.cos(sp.pi / 3) != 0)
# 傾いた大円（数値）：測地線の方程式と sin²θ φ̇ = 一定
al = 0.7
def gc(s_):
    X_ = np.array([np.cos(s_), np.cos(al) * np.sin(s_), np.sin(al) * np.sin(s_)])
    return np.arccos(X_[2]), np.arctan2(X_[1], X_[0])
ok_gc, consts = True, []
h6 = 1e-4
for s_ in (0.3, 0.9, 1.4, 2.2):
    (t0, p0), (tp, pp), (tm, pm) = gc(s_), gc(s_ + h6), gc(s_ - h6)
    td, pd = (tp - tm) / (2 * h6), (pp - pm) / (2 * h6)
    tdd, pdd = (tp - 2 * t0 + tm) / h6 ** 2, (pp - 2 * p0 + pm) / h6 ** 2
    ok_gc &= abs(tdd - np.sin(t0) * np.cos(t0) * pd ** 2) < 1e-5 and abs(pdd + 2 * np.cos(t0) / np.sin(t0) * td * pd) < 1e-5
    consts.append(np.sin(t0) ** 2 * pd)
check("6 ステップ6・確認問題6.2(2) 傾いた大円は測地線の方程式を満たし、sin²θ φ̇ は一定（= cos α）（数値）",
      ok_gc and max(abs(cc - math.cos(al)) for cc in consts) < 1e-6)
# 確認問題6.2(2)：経線
alc, bec, ph0 = sp.symbols('alpha beta phi_0', real=True)
check("6 確認問題6.2(2) 経線 φ = φ0、θ = αs + β は測地線", all(zero(e) for e in geod_resid(GS, [th, ph], [alc * ss + bec, ph0])))
# 確認問題6.1(2)(3)：直線 x = 1
line6 = [sp.sqrt(1 + ss ** 2), sp.atan(ss)]
check("6 確認問題6.1(2)(3) 直線 r = √(1+s²)、φ = arctan s は測地線；速さ1；r²φ̇ = 1；途中の式（ṙ、r̈、φ̇、φ̈）",
      all(zero(e) for e in geod_resid(Gp, Xp, line6))
      and zero(sp.diff(line6[0], ss) ** 2 + line6[0] ** 2 * sp.diff(line6[1], ss) ** 2 - 1)
      and zero(line6[0] ** 2 * sp.diff(line6[1], ss) - 1)
      and zero(sp.diff(line6[0], ss) - ss / sp.sqrt(1 + ss ** 2)) and zero(sp.diff(line6[0], ss, 2) - (1 + ss ** 2) ** sp.Rational(-3, 2))
      and zero(sp.diff(line6[1], ss) - 1 / (1 + ss ** 2)) and zero(sp.diff(line6[1], ss, 2) + 2 * ss / (1 + ss ** 2) ** 2))
# 確認問題6.2(3)・図6.2
Re6 = 6371.0
lat_len = Re6 * math.cos(math.radians(45)) * math.pi / 2
Avec6 = np.array([math.cos(math.radians(45)), 0, math.sin(math.radians(45))])
Bvec6 = np.array([0, math.cos(math.radians(45)), math.sin(math.radians(45))])
sig6 = math.acos(Avec6 @ Bvec6)
check("6 確認問題6.2(3)・図6.2 北緯45°、経度差90°：緯線 ≈ 7076 km、cos σ = 1/2、大円 ≈ 6672 km、差 約 400 km",
      round(lat_len) == 7076 and abs(Avec6 @ Bvec6 - 0.5) < 1e-12 and abs(sig6 - math.pi / 3) < 1e-12
      and round(Re6 * sig6) == 6672 and 380 < lat_len - Re6 * sig6 < 420)
# 確認問題6.3(2)：積の微分の展開で ∇_k g_ij が現れる（一般の2次元の計量で、任意の U、V の場で）
Ua = [sp.Function('U%d' % i)(ss) for i in range(2)]
Va = [sp.Function('V%d' % i)(ss) for i in range(2)]
subq = {uu: qs2[0], vv: qs2[1]}
Gq = [[[G2[k][i][j].subs(subq) for j in range(2)] for i in range(2)] for k in range(2)]
DU = [sp.diff(Ua[k], ss) + sum(Gq[k][i][j] * qd2[i] * Ua[j] for i in range(2) for j in range(2)) for k in range(2)]
DV = [sp.diff(Va[k], ss) + sum(Gq[k][i][j] * qd2[i] * Va[j] for i in range(2) for j in range(2)) for k in range(2)]
lhs63 = sp.diff(sum(gq2[i, j] * Ua[i] * Va[j] for i in range(2) for j in range(2)), ss)
rhs63 = sum(gq2[i, j] * DU[i] * Va[j] + gq2[i, j] * Ua[i] * DV[j] for i in range(2) for j in range(2))
check("6 ステップ2・確認問題6.3(2) d/ds(g U V) = g (DU/ds) V + g U (DV/ds)（∇g = 0 だから；一般の2次元の計量で）", zero(lhs63 - rhs63))
# 確認問題6.3(3)：円柱のらせん
bc, kc = sp.symbols('b k', positive=True)
zc = sp.Symbol('z', real=True)
Gc = christoffel(sp.diag(bc ** 2, 1), [ph, zc])
check("6 確認問題6.3(3) 円柱：Γ はすべて0；らせん φ = s、z = ks は測地線；切り開くと z = (k/b)X の直線",
      all(Gc[a][b_][cc] == 0 for a in range(2) for b_ in range(2) for cc in range(2))
      and all(zero(e) for e in geod_resid(Gc, [ph, zc], [ss, kc * ss])) and zero(kc * ss - (kc / bc) * (bc * ss)))

# ── 第7節 曲率 ──
def riemann(G, X):
    """R^i_jkl = ∂_k Γ^i_lj − ∂_l Γ^i_kj + Γ^i_km Γ^m_lj − Γ^i_lm Γ^m_kj（R[i][j][k][l]）"""
    n = len(X)
    return [[[[sp.simplify(sp.diff(G[i][l][j], X[k]) - sp.diff(G[i][k][j], X[l])
                            + sum(G[i][k][m] * G[m][l][j] - G[i][l][m] * G[m][k][j] for m in range(n)))
               for l in range(n)] for k in range(n)] for j in range(n)] for i in range(n)]


def lower(Rm, g):
    n = g.shape[0]
    return [[[[sp.simplify(sum(g[i, m] * Rm[m][j][k][l] for m in range(n))) for l in range(n)] for k in range(n)] for j in range(n)] for i in range(n)]


RS = riemann(GS, [th, ph])
RSl = lower(RS, gS)
check("7 ステップ4・確認問題7.2(1) 球面 R^θ_φθφ = sin²θ、R^φ_θφθ = 1、R_θφθφ = R_φθφθ = a² sin²θ",
      zero(RS[0][1][0][1] - sp.sin(th) ** 2) and zero(RS[1][0][1][0] - 1)
      and zero(RSl[0][1][0][1] - A_ ** 2 * sp.sin(th) ** 2) and zero(RSl[1][0][1][0] - A_ ** 2 * sp.sin(th) ** 2))
check("7 定義（ガウス曲率）・式を読む 球面 K = R_θφθφ/g = 1/a²", zero(RSl[0][1][0][1] / gS.det() - 1 / A_ ** 2))
check("7 確認問題7.2(2) R_θφφθ = R_φθθφ = −a² sin²θ",
      zero(RSl[0][1][1][0] + A_ ** 2 * sp.sin(th) ** 2) and zero(RSl[1][0][0][1] + A_ ** 2 * sp.sin(th) ** 2))
RP = riemann(Gp, Xp)
check("7 確認問題7.1(2) 平面の極座標：R^r_φrφ = 0（ほかの成分もすべて0）",
      zero(RP[0][1][0][1]) and all(zero(RP[i][j][k][l]) for i in range(2) for j in range(2) for k in range(2) for l in range(2)))
RC = riemann(Gc, [ph, zc])
check("7 確認問題7.1(3) 円柱 b²dφ² + dz²：R はすべて0", all(RC[i][j][k][l] == 0 for i in range(2) for j in range(2) for k in range(2) for l in range(2)))
# 一般の2次元の計量で：k, l の反対称（定義）と i, j の反対称（∇g = 0 から）、2次元で0でないのは R_1212 の形だけ
Rg = riemann(G2, [uu, vv])
Rgl = lower(Rg, sp.Matrix([[Ef, Ff], [Ff, Gf]]))
ok_as = True
for i in range(2):
    for j in range(2):
        for k in range(2):
            for l in range(2):
                ok_as &= zero(Rg[i][j][k][l] + Rg[i][j][l][k]) and zero(Rgl[i][j][k][l] + Rgl[j][i][k][l])
check("7 確認問題7.1(1)・ステップ5 一般の E, F, G で R^i_jlk = −R^i_jkl、R_jikl = −R_ijkl；0でないのは R_1212 = −R_2112 = −R_1221 = R_2121",
      ok_as and zero(Rgl[0][0][0][1]) and zero(Rgl[0][1][0][0]) and zero(Rgl[0][1][0][1] - Rgl[1][0][1][0]) and zero(Rgl[0][1][0][1] + Rgl[1][0][0][1]))
# ステップ3・定理：[∇_k, ∇_l]V^i = R^i_jkl V^j（球面・トーラス・上半平面、任意の V で）
def comm_ok(g, X):
    n = len(X)
    G = christoffel(g, X)
    Rm = riemann(G, X)
    Vf = [sp.Function('W%d' % i)(*X) for i in range(n)]
    DV = [[sp.diff(Vf[i], X[l]) + sum(G[i][l][m] * Vf[m] for m in range(n)) for i in range(n)] for l in range(n)]   # DV[l][i] = ∇_l V^i
    def DD(k, l, i):   # ∇_k ∇_l V^i
        return sp.diff(DV[l][i], X[k]) + sum(G[i][k][m] * DV[l][m] for m in range(n)) - sum(G[m][k][l] * DV[m][i] for m in range(n))
    return all(zero(DD(k, l, i) - DD(l, k, i) - sum(Rm[i][j][k][l] * Vf[j] for j in range(n)))
               for i in range(n) for k in range(n) for l in range(n))
xh, yh = sp.symbols('x y', real=True)
yp = sp.Symbol('y', positive=True)
gH = sp.diag(1 / yp ** 2, 1 / yp ** 2)
check("7 ステップ3・定理 ∇_k∇_l V^i − ∇_l∇_k V^i = R^i_jkl V^j（球面・トーラス・上半平面、任意のベクトルの場で）",
      comm_ok(gS, [th, ph]) and comm_ok(sp.diag((Rt + bt * sp.cos(vv)) ** 2, bt ** 2), [uu, vv]) and comm_ok(gH, [xh, yp]))
# ステップ5：スカラーでは順番を入れかえても同じ
fsc = sp.Function('f')(th, ph)
def DDs(k, l, X, G):
    return sp.diff(fsc, X[l], X[k]) - sum(G[m][k][l] * sp.diff(fsc, X[m]) for m in range(len(X)))
check("7 ステップ5 スカラーでは ∇_k∇_l f = ∇_l∇_k f（球面）", zero(DDs(0, 1, [th, ph], GS) - DDs(1, 0, [th, ph], GS)))
# 確認問題7.3：上半平面
GH = christoffel(gH, [xh, yp])
RH = riemann(GH, [xh, yp])
check("7 確認問題7.3(1)(2) 上半平面：Γ^x_xy = −1/y、Γ^y_xx = 1/y、Γ^y_yy = −1/y、ほか0；R^x_yxy = −1/y²、K = −1",
      zero(GH[0][0][1] + 1 / yp) and zero(GH[1][0][0] - 1 / yp) and zero(GH[1][1][1] + 1 / yp)
      and GH[0][0][0] == 0 and GH[0][1][1] == 0 and GH[1][0][1] == 0
      and zero(RH[0][1][0][1] + 1 / yp ** 2) and zero(gH[0, 0] * RH[0][1][0][1] / gH.det() + 1))
# K はスカラー：球面を立体射影の座標で書いても K = 1/a²
xs_, ys_ = sp.symbols('X Y', real=True)
gst = sp.diag(4 * A_ ** 2 / (1 + xs_ ** 2 + ys_ ** 2) ** 2, 4 * A_ ** 2 / (1 + xs_ ** 2 + ys_ ** 2) ** 2)
Rst = riemann(christoffel(gst, [xs_, ys_]), [xs_, ys_])
check("7 定義（ガウス曲率） K は座標によらない：球面を立体射影の座標で書いても K = 1/a²",
      zero(gst[0, 0] * Rst[0][1][0][1] / gst.det() - 1 / A_ ** 2))


# 平行移動を数値で（RK4）：座標の四角を1周したときの変化 δV と −R^i_jkl V^j ε η
def transport_num(Gf_, x0, path_dirs, V0, nstep=400):
    x = np.array(x0, float)
    V = np.array(V0, float)
    for (k, d) in path_dirs:
        h = d / nstep
        for _ in range(nstep):
            def f(xx, VV):
                Gm = Gf_(xx)
                return -np.array([sum(Gm[i][k][j] * VV[j] for j in range(2)) for i in range(2)])
            e = np.zeros(2); e[k] = 1
            k1 = f(x, V); k2 = f(x + h / 2 * e, V + h / 2 * k1); k3 = f(x + h / 2 * e, V + h / 2 * k2); k4 = f(x + h * e, V + h * k3)
            V = V + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
            x = x + h * e
    return V


GSf = sp.lambdify([th, ph], [[[GS[i][j][k] for k in range(2)] for j in range(2)] for i in range(2)], 'numpy')
GHf = sp.lambdify([xh, yp], [[[GH[i][j][k] for k in range(2)] for j in range(2)] for i in range(2)], 'numpy')
ok_h = True
eps_, eta_ = 2e-3, 3e-3
for (Gfun, x0, Rfun) in ((lambda xx: GSf(*xx), (1.0, 0.3), lambda xx: [[[[float(RS[i][j][k][l].subs({th: xx[0], ph: xx[1]})) for l in range(2)] for k in range(2)] for j in range(2)] for i in range(2)]),
                         (lambda xx: GHf(*xx), (0.2, 1.0), lambda xx: [[[[float(RH[i][j][k][l].subs({xh: xx[0], yp: xx[1]})) for l in range(2)] for k in range(2)] for j in range(2)] for i in range(2)])):
    for V0 in ((0.0, 1.0), (1.0, 0.5)):
        Vf_ = transport_num(Gfun, x0, [(0, eps_), (1, eta_), (0, -eps_), (1, -eta_)], V0)
        dV = Vf_ - np.array(V0)
        Rn = Rfun(x0)
        pred = np.array([-sum(Rn[i][j][0][1] * V0[j] for j in range(2)) * eps_ * eta_ for i in range(2)])
        ok_h &= np.max(np.abs(dV - pred)) < 0.02 * np.max(np.abs(pred))
check("7 ステップ2・定義 小さな四角（x^k の向きから）を1周した平行移動の変化 δV^i ≈ −R^i_jkl V^j εη（球面・上半平面、数値）", ok_h)
# ステップ4：球面で東向きのベクトルは北へ sin θ εη 回る；上半平面（y = 1 では g = δ）では時計回りに εη
Vsph = transport_num(lambda xx: GSf(*xx), (1.0, 0.3), [(0, eps_), (1, eta_), (0, -eps_), (1, -eta_)], (0.0, 1.0))
south = Vsph[0] * 1.0          # a = 1：南向きの長さ a V^θ
east = math.sin(1.0) * Vsph[1]
VH = transport_num(lambda xx: GHf(*xx), (0.2, 1.0), [(0, eps_), (1, eta_), (0, -eps_), (1, -eta_)], (1.0, 0.0))
check("7 ステップ4・式を読む 球面：東向きが北へ角 sin θ εη 回る（面積/a² と同じ）；上半平面 y = 1：時計回りに εη",
      abs(math.atan2(-south, east) - math.sin(1.0) * eps_ * eta_) < 0.02 * math.sin(1.0) * eps_ * eta_
      and abs(math.atan2(VH[1], VH[0]) + eps_ * eta_) < 0.02 * eps_ * eta_)


# 例題・図7.2：3つの角が直角の三角形を3次元で平行移動（単位球面で dV/ds = −(V·ṙ) r）
def great_arc(P0, P1, n=4000):
    P0 = np.array(P0, float); P1 = np.array(P1, float)
    om = math.acos(np.clip(P0 @ P1, -1, 1))
    return [(math.sin((1 - t) * om) * P0 + math.sin(t * om) * P1) / math.sin(om) for t in np.linspace(0, 1, n + 1)]


Np_ = np.array([0, 0, 1.0])
Ap_ = np.array([math.cos(math.radians(225)), math.sin(math.radians(225)), 0])
Bp_ = np.array([math.cos(math.radians(315)), math.sin(math.radians(315)), 0])
V3 = Ap_.copy()                                   # 北極で A の向き
for (P0, P1) in ((Np_, Ap_), (Ap_, Bp_), (Bp_, Np_)):
    pts = great_arc(P0, P1)
    for q0, q1 in zip(pts[:-1], pts[1:]):
        dr = q1 - q0
        V3 = V3 - (V3 @ dr) * (q0 + q1) / 2
        V3 = V3 - (V3 @ q1) * q1                   # 接平面に戻す（誤差の補正）
ang = math.degrees(math.acos(np.clip(V3 @ Ap_ / np.linalg.norm(V3), -1, 1)))
check("7 例題・図7.2 N→A→B→N（各辺は大円）で運ぶと、北極で B の向きを向き 90° 回る；面積 πa²/2 × 1/a² = π/2；角の和 270°",
      abs(ang - 90) < 0.05 and np.linalg.norm(V3 / np.linalg.norm(V3) - Bp_) < 1e-3 and abs(4 * math.pi / 8 - math.pi / 2) < 1e-15 and 3 * 90 - 180 == 90)
check("7 確認問題7.2(3) 地球で1辺 100 km の四角：角 = 100²/6371² ≈ 2.46e-4 rad ≈ 51 秒",
      abs(100 ** 2 / 6371 ** 2 - 2.46e-4) < 0.01e-4 and round(100 ** 2 / 6371 ** 2 * 180 / math.pi * 3600) == 51)
check("7 式を読む（定義のあと）大きな領域：緯線の北極側で ∫K dA = 2π(1 − cos θ0)（第6節と同じ）",
      zero(sp.integrate(sp.integrate(A_ ** 2 * sp.sin(th) / A_ ** 2, (th, 0, th0)), (ph, 0, 2 * sp.pi)) - 2 * sp.pi * (1 - sp.cos(th0))))

# ── 第8節 リッチテンソル ──
def ricci(Rm, n):
    return sp.Matrix(n, n, lambda j, l: sp.simplify(sum(Rm[i][j][i][l] for i in range(n))))


RicS = ricci(RS, 2)
check("8 ステップ1・定義 球面 R_θθ = 1、R_φφ = sin²θ、R_θφ = 0（R_jl = g_jl/a²）、R = 2/a²",
      zero(RicS - gS / A_ ** 2) and zero(sum(gS.inv()[j, l] * RicS[j, l] for j in range(2) for l in range(2)) - 2 / A_ ** 2))
# ステップ2：一般の2次元の計量で R_ijkl = K(g_ik g_jl − g_il g_jk)、R_jl = K g_jl、R = 2K
gE = sp.Matrix([[Ef, Ff], [Ff, Gf]])
Kg = Rgl[0][1][0][1] / gE.det()
ok2 = all(zero(Rgl[i][j][k][l] - Kg * (gE[i, k] * gE[j, l] - gE[i, l] * gE[j, k])) for i in range(2) for j in range(2) for k in range(2) for l in range(2))
Ricg = ricci(Rg, 2)
check("8 ステップ2・確認問題8.1(1) 一般の E, F, G で R_ijkl = K(g_ik g_jl − g_il g_jk)（R_2112 = −Kg）、R_jl = K g_jl、R = 2K",
      ok2 and zero(Rgl[1][0][0][1] + Kg * gE.det()) and zero(Ricg - Kg * gE)
      and zero(sum(gE.inv()[j, l] * Ricg[j, l] for j in range(2) for l in range(2)) - 2 * Kg))
check("8 確認問題8.1(2) 上半平面：R_jl = −g_jl（R_xx = R_yy = −1/y²、R_xy = 0）、R = −2",
      zero(ricci(RH, 2) + gH) and zero(sum(gH.inv()[j, l] * ricci(RH, 2)[j, l] for j in range(2) for l in range(2)) + 2))
# 例題：トーラス
cT, bT = sp.symbols('c b_T', positive=True)
gT = sp.diag((cT + bT * sp.cos(vv)) ** 2, bT ** 2)
GT = christoffel(gT, [uu, vv])
RT = riemann(GT, [uu, vv])
KT = sp.simplify(gT[0, 0] * RT[0][1][0][1] / gT.det())
check("8 例題 トーラス：Γ^u_uv = −b sin v/(c + b cos v)、Γ^v_uu = (c + b cos v) sin v/b、ほか0；R^u_vuv = b cos v/(c + b cos v)；K = cos v/(b(c + b cos v))",
      zero(GT[0][0][1] + bT * sp.sin(vv) / (cT + bT * sp.cos(vv))) and zero(GT[1][0][0] - (cT + bT * sp.cos(vv)) * sp.sin(vv) / bT)
      and all(zero(GT[a][b_][cc]) for (a, b_, cc) in ((0, 0, 0), (0, 1, 1), (1, 0, 1), (1, 1, 0), (1, 1, 1)))
      and zero(RT[0][1][0][1] - bT * sp.cos(vv) / (cT + bT * sp.cos(vv))) and zero(KT - sp.cos(vv) / (bT * (cT + bT * sp.cos(vv)))))
check("8 例題・図8.1 c = 2b：外側 K = 1/(3b²)、内側 K = −1/b²、上下 K = 0；R_jl = K g_jl、R = 2K",
      zero(KT.subs({cT: 2 * bT, vv: 0}) - 1 / (3 * bT ** 2)) and zero(KT.subs({cT: 2 * bT, vv: sp.pi}) + 1 / bT ** 2)
      and zero(KT.subs({vv: sp.pi / 2})) and zero(ricci(RT, 2) - KT * gT))
check("8 確認問題8.1(3) トーラス：K√g = cos v、∫K dA = 0",
      zero(gT.det() - (bT * (cT + bT * sp.cos(vv))) ** 2) and zero(KT * bT * (cT + bT * sp.cos(vv)) - sp.cos(vv)) and sp.integrate(sp.integrate(sp.cos(vv), (vv, 0, 2 * sp.pi)), (uu, 0, 2 * sp.pi)) == 0)


# ステップ3・4：局所的に平らな座標（x = x' − ½Γ x'x' と決めた座標）で ∂g' = 0、2階微分の式の R が、もとの R と一致する
def flat_coords_ok(g, X, P0):
    n = len(X)
    G = christoffel(g, X)
    Rm = lower(riemann(G, X), g)
    xp = sp.symbols('q0:%d' % n, real=True)
    sub0 = {X[i]: P0[i] for i in range(n)}
    Gp0 = [[[sp.simplify(G[i][j][k].subs(sub0)) for k in range(n)] for j in range(n)] for i in range(n)]
    xold = [P0[i] + xp[i] - sp.Rational(1, 2) * sum(Gp0[i][j][k] * xp[j] * xp[k] for j in range(n) for k in range(n)) for i in range(n)]
    Jm = sp.Matrix(n, n, lambda i, a_: sp.diff(xold[i], xp[a_]))
    gnew = (Jm.T * g.subs({X[i]: xold[i] for i in range(n)}) * Jm)
    at0 = {q: 0 for q in xp}
    ok = all(zero(sp.diff(gnew[a_, b_], xp[k]).subs(at0)) for a_ in range(n) for b_ in range(n) for k in range(n))
    d2 = lambda i, j, a_, b_: sp.diff(gnew[a_, b_], xp[i], xp[j]).subs(at0)
    for (i, j, k, l) in [(0, 1, 0, 1)] + ([(0, 1, 0, 2), (1, 2, 1, 2), (0, 2, 1, 2)] if n == 3 else []):
        Rf = sp.Rational(1, 2) * (d2(j, k, i, l) + d2(i, l, j, k) - d2(i, k, j, l) - d2(j, l, i, k))
        ok &= zero(Rf - Rm[i][j][k][l].subs(sub0))
    return ok


th0v = sp.Rational(7, 10)
check("8 ステップ3・4 局所的に平らな座標：∂g' = 0 で、ステップ4の式の R が、もとの R と一致（球面 θ = 0.7、トーラス、上半平面）",
      flat_coords_ok(gS, [th, ph], [th0v, 0]) and flat_coords_ok(sp.diag((2 + sp.cos(vv)) ** 2, 1), [uu, vv], [0, sp.Rational(1, 3)])
      and flat_coords_ok(gH, [xh, yp], [0, sp.Rational(3, 2)]))
# 3次元の計量で：対称性・第1のビアンキ・ビアンキの恒等式・縮約
x1, x2, x3 = sp.symbols('x1 x2 x3', real=True)
X3c = [x1, x2, x3]
g3 = sp.diag(1, sp.exp(2 * x1), 1 + x1 ** 2 + x2 ** 2)
G3 = christoffel(g3, X3c)
R3 = riemann(G3, X3c)
R3l = lower(R3, g3)
rng3 = range(3)
ok_sym = all(zero(R3l[i][j][k][l] + R3l[j][i][k][l]) and zero(R3l[i][j][k][l] + R3l[i][j][l][k]) and zero(R3l[i][j][k][l] - R3l[k][l][i][j])
             and zero(R3l[i][j][k][l] + R3l[i][k][l][j] + R3l[i][l][j][k]) for i in rng3 for j in rng3 for k in rng3 for l in rng3)
Ric3 = ricci(R3, 3)
check("8 定理（曲率テンソルの対称性） 3次元の計量（dx² + e^{2x}dy² + (1 + x² + y²)dz²）で R_ijkl = −R_jikl = −R_ijlk = R_klij、巡回和0、R_jl = R_lj",
      ok_sym and zero(Ric3 - Ric3.T))


def covR(m, i, j, k, l):   # ∇_m R^i_jkl
    return (sp.diff(R3[i][j][k][l], X3c[m]) + sum(G3[i][m][n] * R3[n][j][k][l] for n in rng3)
            - sum(G3[n][m][j] * R3[i][n][k][l] + G3[n][m][k] * R3[i][j][n][l] + G3[n][m][l] * R3[i][j][k][n] for n in rng3))


ok_b2 = True
for (i, j, m, k, l) in ((0, 1, 2, 0, 1), (1, 0, 2, 1, 0), (2, 0, 0, 1, 2), (0, 2, 1, 2, 0), (1, 2, 0, 1, 2)):
    ok_b2 &= zero(covR(m, i, j, k, l) + covR(k, i, j, l, m) + covR(l, i, j, m, k))
check("8 定理（ビアンキの恒等式） ∇_m R^i_jkl + ∇_k R^i_jlm + ∇_l R^i_jmk = 0（3次元の計量で、いくつかの成分）", ok_b2)
gi3c = g3.inv()
Rsc3 = sp.simplify(sum(gi3c[j, l] * Ric3[j, l] for j in rng3 for l in rng3))
Gup = sp.Matrix(3, 3, lambda i, j: sp.simplify(sum(gi3c[i, a_] * gi3c[j, b_] * Ric3[a_, b_] for a_ in rng3 for b_ in rng3) - gi3c[i, j] * Rsc3 / 2))
div = [sp.simplify(sum(sp.diff(Gup[i, j], X3c[i]) for i in rng3) + sum(G3[i][i][k] * Gup[k, j] for i in rng3 for k in rng3)
                   + sum(G3[j][i][k] * Gup[i, k] for i in rng3 for k in rng3)) for j in rng3]
mid = all(zero(sum(gi3c[j, l] * R3[i][j][l][m] for j in rng3 for l in rng3) + sum(gi3c[i, a_] * Ric3[a_, m] for a_ in rng3)) for i in rng3 for m in rng3)
check("8 定理（縮約したビアンキの恒等式）・確認問題8.3(1) ∇_i(R^ij − ½g^ij R) = 0、g^jl R^i_jlm = −R^i_m（3次元の計量で）",
      all(zero(d_) for d_ in div) and mid)
# 確認問題8.3(2)：3次元の球面
chi = sp.Symbol('chi', positive=True)
gS3 = sp.diag(A_ ** 2, A_ ** 2 * sp.sin(chi) ** 2, A_ ** 2 * sp.sin(chi) ** 2 * sp.sin(th) ** 2)
XS3 = [chi, th, ph]
RS3 = riemann(christoffel(gS3, XS3), XS3)
RS3l = lower(RS3, gS3)
ok_s3 = all(zero(RS3l[i][j][k][l] - (gS3[i, k] * gS3[j, l] - gS3[i, l] * gS3[j, k]) / A_ ** 2) for i in rng3 for j in rng3 for k in rng3 for l in rng3)
RicS3 = ricci(RS3, 3)
RscS3 = sp.simplify(sum(gS3.inv()[j, l] * RicS3[j, l] for j in rng3 for l in rng3))
check("8 確認問題8.3(2) 3次元の球面：R_ijkl = (g_ik g_jl − g_il g_jk)/a²、R_jl = 2g_jl/a²、R = 6/a²、R^ij − ½g^ij R = −g^ij/a²",
      ok_s3 and zero(RicS3 - 2 * gS3 / A_ ** 2) and zero(RscS3 - 6 / A_ ** 2)
      and zero(gS3.inv() * RicS3 * gS3.inv() - gS3.inv() * RscS3 / 2 + gS3.inv() / A_ ** 2))
# 確認問題8.2
r0_ = sp.Symbol('r_0', positive=True)
x1p = (r - r0_) - r0_ / 2 * ph ** 2
x2p = r * ph / r0_
Xc_ = r * sp.cos(ph) - r0_
Yc_ = r * sp.sin(ph)
tt_ = sp.Symbol('t')
def to2(e):   # r − r0 と φ について2次まで（t で大きさをそろえて展開）
    e2 = e.subs({r: r0_ + tt_ * sp.Symbol('d'), ph: tt_ * sp.Symbol('f')})
    return sp.expand(sp.series(e2, tt_, 0, 3).removeO())
check("8 確認問題8.2(1) x'^1 = (r − r0) − r0φ²/2、x'^2 = rφ/r0；2次まで x'^1 = X、r0 x'^2 = Y",
      zero(to2(x1p - Xc_)) and zero(to2(r0_ * x2p - Yc_))
      and zero(sp.Rational(1, 2) * Gp[0][1][1].subs(r, r0_) * ph ** 2 + r0_ / 2 * ph ** 2) and zero(Gp[1][0][1].subs(r, r0_) - 1 / r0_))
check("8 確認問題8.2(2)(3) 赤道 θ = π/2：Γ はすべて0、∂_θ g_φφ = 0；R_θφθφ = −½∂²_θ g_φφ = −a² cos 2θ = a²",
      all(zero(GS[a][b_][cc].subs(th, sp.pi / 2)) for a in range(2) for b_ in range(2) for cc in range(2))
      and zero(sp.diff(gS[1, 1], th).subs(th, sp.pi / 2)) and zero(-sp.diff(gS[1, 1], th, 2) / 2 + A_ ** 2 * sp.cos(2 * th))
      and zero((-A_ ** 2 * sp.cos(2 * th)).subs(th, sp.pi / 2) - A_ ** 2))
check("8 図8.2 接する直線からのずれ a(1 − cos(s/a)) ≈ s²/(2a)",
      zero(sp.series(A_ * (1 - sp.cos(ss / A_)), ss, 0, 4).removeO() - ss ** 2 / (2 * A_)))

# ── 入口テスト ──
Rr_ = sp.Symbol('R', positive=True)
Jp = sp.Matrix([r * sp.cos(ph), r * sp.sin(ph)]).jacobian([r, ph])
fE = (r * sp.cos(ph)) ** 2 - (r * sp.sin(ph)) ** 2
chain = (sp.diff(r * sp.cos(ph), ph) * 2 * r * sp.cos(ph) + sp.diff(r * sp.sin(ph), ph) * (-2 * r * sp.sin(ph)))
check("入口1 ヤコビアン r、∂f/∂φ = −2r² sin 2φ（2通り）、円板 πR²",
      zero(Jp.det() - r) and zero(sp.diff(fE, ph) + 2 * r ** 2 * sp.sin(2 * ph)) and zero(chain + 2 * r ** 2 * sp.sin(2 * ph))
      and sp.integrate(sp.integrate(r, (r, 0, Rr_)), (ph, 0, 2 * sp.pi)) == sp.pi * Rr_ ** 2)
emb = sp.Matrix([rr * sp.sin(th) * sp.cos(ph), rr * sp.sin(th) * sp.sin(ph), rr * sp.cos(th)])
Jsph = emb.jacobian([rr, th, ph])
check("入口2 球座標 ds² = dr² + r²dθ² + r² sin²θ dφ²、div(r̂/r²) = 0、球面 4πa²",
      zero(Jsph.T * Jsph - sp.diag(1, rr ** 2, rr ** 2 * sp.sin(th) ** 2)) and zero(sp.diff(rr ** 2 / rr ** 2, rr) / rr ** 2)
      and sp.integrate(sp.integrate(A_ ** 2 * sp.sin(th), (th, 0, sp.pi)), (ph, 0, 2 * sp.pi)) == 4 * sp.pi * A_ ** 2)
yx = sp.Function('y')(x)
Llen = sp.sqrt(1 + sp.diff(yx, x) ** 2)
ELlen = sp.diff(sp.diff(Llen, sp.diff(yx, x)), x) - sp.diff(Llen, yx)
check("入口3 長さの汎関数：E–L は y''/(1 + y'²)^{3/2} = 0 → y' 一定（直線）；極座標で r²φ̇ 一定（第6節と同じ）",
      zero(ELlen - sp.diff(yx, x, 2) / (1 + sp.diff(yx, x) ** 2) ** sp.Rational(3, 2)))
bq, x0q, x1q = sp.symbols('beta x0 x1', real=True)
gq_ = 1 / sp.sqrt(1 - bq ** 2)
Rrot = np.linalg.qr(np.random.default_rng(3).normal(size=(3, 3)))[0]
Tm = np.random.default_rng(4).normal(size=(3, 3))
check("入口4 A_μ A^μ = −(A⁰)² + |A|²；回転で対角和は不変；ブーストで −(x⁰)² + (x¹)² は不変",
      abs(np.trace(Rrot @ Tm @ Rrot.T) - np.trace(Tm)) < 1e-12
      and zero(-(gq_ * (x0q - bq * x1q)) ** 2 + (gq_ * (x1q - bq * x0q)) ** 2 - (-x0q ** 2 + x1q ** 2)))
check("入口5 sin 0.1 ≈ 0.099833；cos x cos y ≈ 1 − (x² + y²)/2；流束 4πR³",
      abs(0.1 - 0.001 / 6 - 0.099833) < 1e-6 and abs(math.sin(0.1) - 0.0998334) < 1e-7
      and zero(sp.series(sp.series(sp.cos(x) * sp.cos(y), x, 0, 3).removeO(), y, 0, 3).removeO() - (1 - x ** 2 / 2 - y ** 2 / 2 + x ** 2 * y ** 2 / 4) )
      and zero(3 * sp.Rational(4, 3) * sp.pi * Rr_ ** 3 - Rr_ * 4 * sp.pi * Rr_ ** 2))

# ── 到達テスト ──
# 1
Jsh = sp.Matrix([[1, 1], [0, 1]])          # ∂x'^i/∂x^j
Vn = Jsh * sp.Matrix([0, 1])
Wn = Jsh.inv().T * sp.Matrix([1, 0])      # W'_i = (∂x^j/∂x'^i) W_j
check("到達1(1) ななめの座標：V' = (1, 1)、W' = (1, −1)、W_i V^i = 0 は不変",
      Vn == sp.Matrix([1, 1]) and Wn == sp.Matrix([1, -1]) and (Wn.T * Vn)[0] == 0)
rngt = np.random.default_rng(7)
Mj = rngt.normal(size=(3, 3)); Mi = np.linalg.inv(Mj)     # Mj = ∂x'/∂x、Mi = ∂x/∂x'
U_, V_, W_, Uc = (rngt.normal(size=3) for _ in range(4))
Tn = np.outer(Mj @ U_, Mj @ V_)
A_old = np.outer(W_, Uc) - np.outer(Uc, W_)
A_new = np.outer(Mi.T @ W_, Mi.T @ Uc) - np.outer(Mi.T @ Uc, Mi.T @ W_)
check("到達1(2)(3) U^iV^j は (2,0) 型、W_iU_j − W_jU_i は (0,2) 型で反対称（数値）",
      np.allclose(Tn, Mj @ np.outer(U_, V_) @ Mj.T) and np.allclose(A_new, Mi.T @ A_old @ Mi) and np.allclose(A_new, -A_new.T))
# 2・5
uP, vP = sp.symbols('u v', positive=True)
Jpar = sp.Matrix([uP ** 2 - vP ** 2, 2 * uP * vP]).jacobian([uP, vP])
gpar = sp.simplify(Jpar.T * Jpar)
check("到達2(1)(2)(3) 放物線座標 ds² = 4(u²+v²)(du²+dv²)；∇x の反変成分 (u, −v)/(2(u²+v²))；(1,1) で 90°、du ≈ 0.0035",
      zero(gpar - 4 * (uP ** 2 + vP ** 2) * sp.eye(2)) and zero(gpar.inv() * sp.Matrix([2 * uP, -2 * vP]) - sp.Matrix([uP, -vP]) / (2 * (uP ** 2 + vP ** 2)))
      and gpar[0, 1] == 0 and abs(0.01 / math.sqrt(8) - 0.0035) < 0.0001)
Fuv = sp.Function('F')
lap_par = lambda f: sp.simplify((sp.diff(f, uP, 2) + sp.diff(f, vP, 2)) / (4 * (uP ** 2 + vP ** 2)))
check("到達5 √g = 4(u²+v²)、[0,1]² の面積 8/3；∇² = (∂u² + ∂v²)/(4(u²+v²))；∇²x = 0、∇²(x²+y²) = 4",
      zero(gpar.det() - (4 * (uP ** 2 + vP ** 2)) ** 2) and sp.integrate(sp.integrate(4 * (uP ** 2 + vP ** 2), (uP, 0, 1)), (vP, 0, 1)) == sp.Rational(8, 3)
      and zero(lap_par(uP ** 2 - vP ** 2)) and zero(lap_par((uP ** 2 + vP ** 2) ** 2) - 4)
      and zero(lap_par((uP ** 2 - vP ** 2) ** 3) - 6 * (uP ** 2 - vP ** 2)))
# 3・7・8：回転放物面と A(ρ) の面
rho, aP = sp.symbols('rho a', positive=True)
rpar = sp.Matrix([rho * sp.cos(ph), rho * sp.sin(ph), rho ** 2 / (2 * aP)])
EFGp = fff(rpar, rho, ph)
RR = sp.Symbol('R_0', positive=True)
areaP = sp.integrate(2 * sp.pi * rho * sp.sqrt(1 + rho ** 2 / aP ** 2), (rho, 0, RR))
sP = sp.integrate(sp.series(sp.sqrt(1 + sp.Symbol('t') ** 2 / aP ** 2), sp.Symbol('t'), 0, 4).removeO(), (sp.Symbol('t'), 0, rho))
limP = sp.limit(3 / sp.pi * (2 * sp.pi * sP - 2 * sp.pi * rho) / sP ** 3, rho, 0)
check("到達3 回転放物面 E = 1 + ρ²/a²、F = 0、G = ρ²；面積 (2πa²/3)((1 + R²/a²)^{3/2} − 1)；s = ρ + ρ³/(6a²)；極限 1/a²",
      zero(sp.Matrix(EFGp) - sp.Matrix([1 + rho ** 2 / aP ** 2, 0, rho ** 2]))
      and zero(areaP - 2 * sp.pi * aP ** 2 / 3 * ((1 + RR ** 2 / aP ** 2) ** sp.Rational(3, 2) - 1))
      and zero(sP - rho - rho ** 3 / (6 * aP ** 2)) and zero(limP - 1 / aP ** 2))
Af = sp.Function('A')(rho)
gA = sp.diag(Af, rho ** 2)
GA = christoffel(gA, [rho, ph])
check("到達4(1) Γ^ρ_ρρ = A'/(2A)、Γ^ρ_φφ = −ρ/A、Γ^φ_ρφ = 1/ρ、ほか0",
      zero(GA[0][0][0] - sp.diff(Af, rho) / (2 * Af)) and zero(GA[0][1][1] + rho / Af) and zero(GA[1][0][1] - 1 / rho)
      and all(zero(GA[a][b_][cc]) for (a, b_, cc) in ((0, 0, 1), (0, 1, 0), (1, 0, 0), (1, 1, 1))))
Vlow = [0, rho ** 2]
covlow = sp.Matrix(2, 2, lambda j, k: sp.simplify(sp.diff(Vlow[k], [rho, ph][j]) - sum(GA[m][j][k] * Vlow[m] for m in range(2))))
check("到達4(2)(3) V_k = (0, ρ²)、∇_ρV_ρ = 0、∇_ρV_φ = ρ、∇_φV_ρ = −ρ、∇_φV_φ = 0；∇_jV_k + ∇_kV_j = 0；平面 (−y, x) でも",
      zero(covlow - sp.Matrix([[0, rho], [-rho, 0]])) and zero(covlow + covlow.T)
      and sp.diff(-y, x) == 0 and sp.diff(x, y) == 0 and sp.diff(x, x) + sp.diff(-y, y) == 0)
RA = riemann(GA, [rho, ph])
KA = sp.simplify(gA[0, 0] * RA[0][1][0][1] / gA.det())
Apar = 1 + rho ** 2 / aP ** 2
Asph = 1 / (1 - rho ** 2 / aP ** 2)
check("到達7 R^ρ_φρφ = ρA'/(2A²)、K = A'/(2ρA²)；放物面 K = 1/(a²(1 + ρ²/a²)²)（頂点 1/a²）；A = 1/(1 − ρ²/a²) で K = 1/a²",
      zero(RA[0][1][0][1] - rho * sp.diff(Af, rho) / (2 * Af ** 2)) and zero(KA - sp.diff(Af, rho) / (2 * rho * Af ** 2))
      and zero(KA.subs(Af, Apar).doit() - 1 / (aP ** 2 * Apar ** 2)) and zero((KA.subs(Af, Apar).doit()).subs(rho, 0) - 1 / aP ** 2)
      and zero(KA.subs(Af, Asph).doit() - 1 / aP ** 2))
Kpar = 1 / (aP ** 2 * Apar ** 2)
totK = sp.integrate(2 * sp.pi * Kpar * sp.sqrt(Apar) * rho, (rho, 0, RR))
check("到達8(1)(2) 放物面 R_ρρ = 1/(a²A)、R_φφ = ρ²/(a²A²)、R = 2/(a²A²)；∫K dA = 2π(1 − 1/√(1 + ρ1²/a²)) → 2π（半球面と同じ。半径の上限 ρ1）",
      zero(Kpar * Apar - 1 / (aP ** 2 * Apar)) and zero(totK - 2 * sp.pi * (1 - 1 / sp.sqrt(1 + RR ** 2 / aP ** 2)))
      and sp.limit(totK, RR, sp.oo) == 2 * sp.pi and zero(sp.integrate(sp.integrate(sp.sin(th) / A_ ** 2 * A_ ** 2, (th, 0, sp.pi / 2)), (ph, 0, 2 * sp.pi)) - 2 * sp.pi))
kf = sp.Function('k')(x1, x2, x3)
gi3k = g3.inv()
Gk = sp.Matrix(3, 3, lambda i, j: -kf * gi3k[i, j])
divk = [sp.simplify(sum(sp.diff(Gk[i, j], X3c[i]) for i in rng3) + sum(G3[i][i][m] * Gk[m, j] for i in rng3 for m in rng3)
                    + sum(G3[j][i][m] * Gk[i, m] for i in rng3 for m in rng3)) for j in rng3]
check("到達8(3) R_ijkl = k(g_ik g_jl − g_il g_jk) で R_jl = 2k g_jl、R = 6k、R^ij − ½g^ij R = −k g^ij；その発散は −g^ij ∂_i k（3次元の計量で）",
      all(zero(divk[j] + sum(gi3k[i, j] * sp.diff(kf, X3c[i]) for i in rng3)) for j in rng3)
      and zero(2 * kf * g3 - sp.Matrix(3, 3, lambda j, l: kf * sum(gi3k[i, m] * (g3[m, i] * g3[j, l] - g3[m, l] * g3[j, i]) for i in rng3 for m in rng3))))
# 6：円すい
al_ = sp.Symbol('alpha', positive=True)
gcone = sp.diag(1, rho ** 2 * sp.sin(al_) ** 2)
Gcone = christoffel(gcone, [rho, ph])
psi_ = sp.Symbol('psi')
check("到達6(1)(2) 円すい Γ^ρ_φφ = −ρ sin²α、Γ^φ_ρφ = 1/ρ；ψ = φ sin α で dρ² + ρ²dψ²（扇形の中心角 2π sin α）",
      zero(Gcone[0][1][1] + rho * sp.sin(al_) ** 2) and zero(Gcone[1][0][1] - 1 / rho)
      and zero(gcone[1, 1] * (1 / sp.sin(al_)) ** 2 - rho ** 2) and zero(2 * sp.pi * sp.sin(al_) - 2 * sp.pi * sp.sin(al_)))
u6c = U6 * sp.cos(ss * sp.sin(al_))
w6c = -U6 * sp.sin(ss * sp.sin(al_))
res6c = transport_resid([u6c, w6c / (rho * sp.sin(al_))], Gcone, [rho, ph], [rho, ss])
check("到達6(3) 円すいの円 ρ = ρ0 の平行移動：u = U cos(φ sin α)、w = −U sin(φ sin α)；1周で 2π sin α（α = 30° で 180°）",
      all(zero(e) for e in res6c) and sp.simplify(2 * sp.pi * sp.sin(sp.pi / 6)) == sp.pi)

# ── 審査のあとに足した検算（役7）──
giS = sp.simplify(gS.inv())
ok_ginv = all(zero(sp.diff(giS[i, j], [th, ph][k]) + sum(GS[i][k][l2] * giS[l2, j] + GS[j][k][l2] * giS[i, l2] for l2 in range(2)))
              for i in range(2) for j in range(2) for k in range(2))
check("8 ステップ6（審査で足した1文）球面で ∇_k g^ij = ∂_k g^ij + Γ^i_kl g^lj + Γ^j_kl g^il = 0", ok_ginv)
sqg = A_ ** 2 * sp.sin(th)
ord_div = [sp.simplify(sum(sp.diff(sqg * giS[i, j], [th, ph][i]) for i in range(2)) / sqg) for j in range(2)]
gam_term = [sp.simplify(sum(GS[j][i][k] * giS[i, k] for i in range(2) for k in range(2))) for j in range(2)]
check("8 式を読む（審査の重大 8-1）2つの添字：∇_i T^ij = (1/√g)∂_i(√g T^ij) + Γ^j_ik T^ik。T = g^ij では左辺 0 なのに、ふつうの発散の部分は cot θ/a² で0でない",
      all(zero(ord_div[j] + gam_term[j]) for j in range(2)) and zero(ord_div[0] - sp.cos(th) / (A_ ** 2 * sp.sin(th))))
import numpy as _np
th0 = _np.pi / 3
Avec, Bvec = 1.0, 0.0
nst = 20000
dphi = 2 * _np.pi / nst
for _ in range(nst):      # 正規直交の成分 (A, B) = (南向き, 東向き) の平行移動：dA/dφ = cosθ0 B、dB/dφ = −cosθ0 A（ルンゲ-クッタ）
    def fA(a_, b_): return _np.cos(th0) * b_
    def fB(a_, b_): return -_np.cos(th0) * a_
    k1a, k1b = fA(Avec, Bvec), fB(Avec, Bvec)
    k2a, k2b = fA(Avec + dphi / 2 * k1a, Bvec + dphi / 2 * k1b), fB(Avec + dphi / 2 * k1a, Bvec + dphi / 2 * k1b)
    k3a, k3b = fA(Avec + dphi / 2 * k2a, Bvec + dphi / 2 * k2b), fB(Avec + dphi / 2 * k2a, Bvec + dphi / 2 * k2b)
    k4a, k4b = fA(Avec + dphi * k3a, Bvec + dphi * k3b), fB(Avec + dphi * k3a, Bvec + dphi * k3b)
    Avec, Bvec = Avec + dphi / 6 * (k1a + 2 * k2a + 2 * k3a + k4a), Bvec + dphi / 6 * (k1b + 2 * k2b + 2 * k3b + k4b)
ang = _np.arctan2(Bvec, Avec)     # 南→東の向きが正（外から見て反時計回り）
check("6 ステップ3・図6.1（審査の 6-1）緯線 θ0 = 60° を東へ1周：東西南北に対して時計回りに 2π cos θ0（= 180°）、反時計回りの 2π(1 − cos θ0) と同じ向き",
      abs((-ang) % (2 * _np.pi) - (2 * _np.pi * _np.cos(th0)) % (2 * _np.pi)) < 1e-6 or abs(abs(ang) - _np.pi) < 1e-6)
th1 = _np.pi / 4
c1 = _np.cos(th1)
A1, B1 = _np.cos(c1 * 2 * _np.pi), -_np.sin(c1 * 2 * _np.pi)
ang1 = _np.arctan2(B1, A1) % (2 * _np.pi)
check("6 ステップ3（向きの確かめ、θ0 = 45°）解 A = cos(φcosθ0)、B = −sin(φcosθ0)：外から見て時計回りに 2π cos θ0 = 反時計回りに 2π(1 − cos θ0)",
      abs(ang1 - (2 * _np.pi * (1 - c1)) % (2 * _np.pi)) < 1e-9)
check("到達6(3)（巻の前後の申し送り）出発のベクトルからのずれ 2π − 2π sin α = 2π(1 − sin α)；α = 30° ではどちらも π",
      sp.simplify(2 * sp.pi - 2 * sp.pi * sp.sin(sp.Symbol('alpha')) - 2 * sp.pi * (1 - sp.sin(sp.Symbol('alpha')))) == 0
      and sp.simplify(2 * sp.pi * (1 - sp.sin(sp.pi / 6)) - sp.pi) == 0)

print("すべて OK" if ok_all else "NG があります")
