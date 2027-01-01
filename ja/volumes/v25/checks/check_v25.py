#!/usr/bin/env python3
"""第25巻の式と解答の検算（審査役1の道具）。本文・確認問題・テストに出てくる計算を、SymPy と mpmath で確かめる。
使い方: python3 -B ja/volumes/v25/checks/check_v25.py   （すべて OK なら終了コード 0）

周回積分と実数の積分は、留数で出した値を、パラメータ表示した数値積分（mpmath）で突き合わせる。"""
import mpmath as mp
import sympy as sp

mp.mp.dps = 30
x, y = sp.symbols("x y", real=True)
z = sp.symbols("z")
w = sp.symbols("w")
th = sp.symbols("theta", real=True)
ok = True
I, pi, E = sp.I, sp.pi, sp.E


def check(name, cond):
    global ok
    if isinstance(cond, (bool,)):
        res = cond
    else:
        res = bool(sp.simplify(cond))
    print(("OK  " if res else "NG  ") + name)
    ok &= res


def close(name, a, b, tol=1e-12):
    global ok
    res = abs(complex(a) - complex(b)) < tol * max(1, abs(complex(b)))
    print(("OK  " if res else "NG  ") + f"{name}  （{complex(a):.10g} と {complex(b):.10g}）")
    ok &= res


def eq(a, b):
    d = sp.simplify(sp.expand(sp.sympify(a) - sp.sympify(b)))
    if d == 0:
        return True
    # 文字を含まない式は、SymPy が 0 と言い切れなくても、30桁の数値で確かめる
    if not d.free_symbols:
        return abs(complex(sp.N(d, 30))) < 1e-25
    return False


def contour(f, center=0, radius=1, orient=1):
    """円 |z - center| = radius に沿った周回積分の数値（orient=1 で反時計回り）。"""
    g = sp.lambdify(z, f, "mpmath")
    c0, R0 = complex(center), float(radius)

    def integrand(t):
        zz = c0 + R0 * mp.e ** (1j * t)
        return g(zz) * 1j * R0 * mp.e ** (1j * t)

    val = mp.quad(integrand, [0, mp.pi / 2, mp.pi, 3 * mp.pi / 2, 2 * mp.pi])
    return orient * val


def path(f, pts):
    """折れ線 pts（複素数の並び）に沿った積分の数値。"""
    g = sp.lambdify(z, f, "mpmath")
    tot = 0
    for p, q in zip(pts, pts[1:]):
        tot += mp.quad(lambda s: g(p + (q - p) * s) * (q - p), [0, 1])
    return tot


def u_v(f):
    e = sp.expand(sp.sympify(f).subs(z, x + I * y), complex=True)
    return sp.re(e), sp.im(e)


def cr(f):
    u, v = u_v(f)
    return sp.simplify(sp.diff(u, x) - sp.diff(v, y)), sp.simplify(sp.diff(u, y) + sp.diff(v, x))


# ── 第1節 ──────────────────────────────────────
z1, z2 = 1 + I, sp.sqrt(3) - I
check("1.1 z1 の極形式 √2 e^{iπ/4}", eq(sp.sqrt(2) * sp.exp(I * pi / 4), z1))
check("1.1 z2 の極形式 2 e^{-iπ/6}", eq(2 * sp.exp(-I * pi / 6), z2))
check("1.1 積 = 2√2 e^{iπ/12} = (√3+1)+(√3−1)i", eq(sp.expand(z1 * z2), (sp.sqrt(3) + 1) + (sp.sqrt(3) - 1) * I)
      and eq(sp.expand_complex(2 * sp.sqrt(2) * sp.exp(I * pi / 12)), (sp.sqrt(3) + 1) + (sp.sqrt(3) - 1) * I))
check("1.1 商 = e^{5iπ/12}/√2 = ((√3−1)+(√3+1)i)/4", eq(sp.radsimp(z1 / z2), ((sp.sqrt(3) - 1) + (sp.sqrt(3) + 1) * I) / 4)
      and eq(sp.expand_complex(sp.exp(5 * I * pi / 12) / sp.sqrt(2)), ((sp.sqrt(3) - 1) + (sp.sqrt(3) + 1) * I) / 4))
check("1.1(3) z1z2 は z1 を時計回りに 30° 回して 2 倍", eq(sp.arg(z1 * z2) - sp.arg(z1), -pi / 6) and eq(sp.Abs(z1 * z2) / sp.Abs(z1), 2))
check("1.1(3) z1 − z2 = (1−√3) + 2i", eq(z1 - z2, (1 - sp.sqrt(3)) + 2 * I))
roots6 = [sp.exp(pi * I * k / 3) for k in range(6)]
listed = [1, sp.Rational(1, 2) + sp.sqrt(3) / 2 * I, -sp.Rational(1, 2) + sp.sqrt(3) / 2 * I, -1, -sp.Rational(1, 2) - sp.sqrt(3) / 2 * I, sp.Rational(1, 2) - sp.sqrt(3) / 2 * I]
check("1.2(1) z⁶ = 1 の6つの根（別冊の並び）", all(eq(sp.expand_complex(r_), l_) and eq(sp.expand(l_**6), 1) for r_, l_ in zip(roots6, listed)))
check("1.2(2) 6つの根の和 = 0", eq(sp.expand_complex(sum(roots6)), 0))
tt, om = sp.symbols("t omega", positive=True)
A = 3 + 4 * I
check("1.3 Re[(3+4i)e^{-iωt}] = 3cos ωt + 4 sin ωt", eq(sp.re(sp.expand_complex(A * sp.exp(-I * om * tt))), 3 * sp.cos(om * tt) + 4 * sp.sin(om * tt)))
check("1.3 振幅 5", sp.Abs(A) == 5)
check("1.3 −iωA の実部 = 微分", eq(sp.re(sp.expand_complex(-I * om * A * sp.exp(-I * om * tt))), sp.diff(3 * sp.cos(om * tt) + 4 * sp.sin(om * tt), tt)))
B3 = sp.expand(-2 * I * A)
check("1.3(3) ω = 2 で −iωA = 8 − 6i、長さ 10、A と直交", eq(B3, 8 - 6 * I) and sp.Abs(B3) == 10 and eq(sp.re(A) * sp.re(B3) + sp.im(A) * sp.im(B3), 0))

# ── 第2節 ──────────────────────────────────────
u, v = u_v(z**2)
yy = sp.symbols("yy", real=True)
check("2.1(1) x=1 の像 u = 1 − v²/4", eq(u.subs(x, 1), 1 - v.subs(x, 1) ** 2 / 4))
check("2.1(2) |z|=2 の像は |w|=4", eq(sp.Abs(sp.expand_complex((2 * sp.exp(I * th)) ** 2)), 4))
wv = sp.expand_complex(1 / (1 + I * y))
check("2.2 Re z=1 の 1/z の像は |w − 1/2| = 1/2", eq((sp.re(wv) - sp.Rational(1, 2)) ** 2 + sp.im(wv) ** 2, sp.Rational(1, 4)))
for n in range(-2, 3):
    check(f"2.3(2) e^z = −1 の解 (2n+1)πi（n = {n}）", eq(sp.exp((2 * n + 1) * pi * I), -1))
check("本文 e^{z+2πi} = e^z", eq(sp.exp(z + 2 * pi * I), sp.exp(z)))

# ── 第3節 ──────────────────────────────────────
check("3.1 z³ のコーシー-リーマン", cr(z**3) == (0, 0))
u, v = u_v(z**3)
check("3.1 f' = u_x + i v_x = 3z²", eq(sp.diff(u, x) + I * sp.diff(v, x), 3 * (x + I * y) ** 2))
check("本文 e^z のコーシー-リーマン", cr(sp.exp(z)) == (0, 0))
check("本文 z² のコーシー-リーマン", cr(z**2) == (0, 0))
fx2 = x + 2 * I * y
check("3.2(1) x+2iy は u_x ≠ v_y（1 ≠ 2）", sp.diff(x, x) != sp.diff(2 * y, y))
u, v = u_v(1 / z)
check("3.2(2) 1/z のコーシー-リーマン（原点以外）", (sp.simplify(sp.diff(u, x) - sp.diff(v, y)), sp.simplify(sp.diff(u, y) + sp.diff(v, x))) == (0, 0))
check("3.2(2) (1/z)' = −1/z²", eq(sp.simplify(sp.diff(u, x) + I * sp.diff(v, x) + 1 / (x + I * y) ** 2), 0))
check("本文 |z|² は原点だけで関係式（2x = 0, 2y = 0）", sp.solve([2 * x, 2 * y], [x, y]) == {x: 0, y: 0})
check("本文 iz（90° 回転）は u_y = −1, v_x = 1", u_v(I * z) == (-y, x))

# ── 第4節 ──────────────────────────────────────
u = x * y
v41 = (y**2 - x**2) / 2
check("4.1(1) xy は調和", eq(sp.diff(u, x, 2) + sp.diff(u, y, 2), 0))
check("4.1(2) 共役調和関数 (y²−x²)/2 が関係式を満たし、u+iv = −(i/2)z²", eq(sp.diff(u, x) - sp.diff(v41, y), 0) and eq(sp.diff(u, y) + sp.diff(v41, x), 0)
      and eq(sp.expand(u + I * v41 - (-I / 2) * (x + I * y) ** 2), 0))
check("4.1(3) ∇u·∇v = 0", eq(sp.diff(u, x) * sp.diff(v41, x) + sp.diff(u, y) * sp.diff(v41, y), 0))
check("4.1(4) (u,−v) は発散0・回転0、(u,v) は発散 2y・回転 −2x",
      eq(sp.diff(u, x) + sp.diff(-v41, y), 0) and eq(sp.diff(-v41, x) - sp.diff(u, y), 0)
      and eq(sp.diff(u, x) + sp.diff(v41, y), 2 * y) and eq(sp.diff(v41, x) - sp.diff(u, y), -2 * x))
Uu, aa = sp.symbols("U a", positive=True)
Phi = Uu * (z + aa**2 / z)
uu, vv = u_v(Phi)
check("4.2(1) ψ = U y (1 − a²/r²)", eq(sp.simplify(vv - Uu * y * (1 - aa**2 / (x**2 + y**2))), 0))
check("4.2(3) z = ia で dΦ/dz = 2U", eq(sp.diff(Phi, z).subs(z, I * aa), 2 * Uu))
check("4.2(3) z = a で dΦ/dz = 0（よどみ点）", eq(sp.diff(Phi, z).subs(z, aa), 0))
check("4.2(3) x = 2a で dΦ/dz = 3U/4 > 0（z = a から右へ離れる）", eq(sp.diff(Phi, z).subs(z, 2 * aa), 3 * Uu / 4))
Gm = sp.symbols("Gamma", positive=True)
PhiG = Phi - I * Gm / (2 * pi) * sp.log(z)
check("4.2(4) z = ±ia で dΦ/dz = 2U ∓ Γ/(2πa)", eq(sp.diff(PhiG, z).subs(z, I * aa), 2 * Uu - Gm / (2 * pi * aa)) and eq(sp.diff(PhiG, z).subs(z, -I * aa), 2 * Uu + Gm / (2 * pi * aa)))
th4 = sp.symbols("theta4", real=True)
psiG = sp.im(sp.expand_complex(Uu * (aa * sp.exp(I * th4) + aa * sp.exp(-I * th4)))) - Gm / (2 * pi) * sp.log(aa)
check("4.2(4) 円 |z| = a の上で ψ は一定（−(Γ/2π) ln a）", eq(sp.simplify(psiG + Gm / (2 * pi) * sp.log(aa)), 0))
lam, e0, d = sp.symbols("lambda epsilon_0 d", positive=True)
PhiL = -lam / (2 * pi * e0) * (sp.log(z - d) - sp.log(z + d))
Eorig = sp.simplify(-sp.diff(PhiL, z).subs(z, 0))
check("4.3(3) 原点で E_x − iE_y = −λ/(π ε0 d)", eq(Eorig, -lam / (pi * e0 * d)))
check("4.3(2) 虚軸の上で |iy+d| = |iy−d|", eq(sp.Abs(I * y + d) ** 2 - sp.Abs(I * y - d) ** 2, 0))
m_ = sp.symbols("m", positive=True)
Fs = sp.expand_complex(m_ / (2 * pi * (x + I * y)))      # = F_x − i F_y（湧き出し）
check("本文 湧き出し F = m(x,y)/(2πr²)", eq(sp.re(Fs), m_ * x / (2 * pi * (x**2 + y**2))) and eq(-sp.im(Fs), m_ * y / (2 * pi * (x**2 + y**2))))
G_ = sp.symbols("Gamma", positive=True)
Fv = sp.expand_complex(-I * G_ / (2 * pi * (x + I * y)))
check("本文 渦 F = Γ(−y,x)/(2πr²)", eq(sp.re(Fv), -G_ * y / (2 * pi * (x**2 + y**2))) and eq(-sp.im(Fv), G_ * x / (2 * pi * (x**2 + y**2))))

# ── 第5節 ──────────────────────────────────────
n = sp.symbols("n", positive=True, integer=True)
check("5.1(1) 収束半径 2", sp.limit((1 / 2**n) / (1 / 2 ** (n + 1)), n, sp.oo) == 2)
check("5.1(2) 収束半径 1", sp.limit(n / (n + 1), n, sp.oo) == 1)
check("5.1(3) 収束半径 ∞", sp.limit(sp.factorial(n + 1) / sp.factorial(n), n, sp.oo) == sp.oo)
check("5.2(1) e^{iπ/2} = i", eq(sp.exp(I * pi / 2), I))
check("5.2(2) e^{1+iπ} = −e", eq(sp.exp(1 + I * pi), -E))
check("5.2(3) cos i = (e + 1/e)/2", eq(sp.expand_complex(sp.cos(I)), (E + 1 / E) / 2))
check("5.2(4) sin(π/2 + i) = (e + 1/e)/2", eq(sp.expand_complex(sp.expand_trig(sp.sin(pi / 2 + I))), (E + 1 / E) / 2))
check("本文 cos(iy) = cosh y", eq(sp.expand_complex(sp.cos(I * y)).rewrite(sp.exp), sp.cosh(y).rewrite(sp.exp)))
check("5.3(1) Log(−1) = πi", sp.log(-1) == I * pi)
check("5.3(2) Log(−1+i) = (ln 2)/2 + 3πi/4", eq(sp.expand_complex(sp.log(-1 + I)), sp.log(2) / 2 + 3 * pi * I / 4))
close("5.3(3) Log(−1+iε) の虚部は π に近い", mp.im(mp.log(-1 + 1e-12j)), mp.pi, 1e-9)
close("5.3(3) Log(−1−iε) の虚部は −π に近い", mp.im(mp.log(-1 - 1e-12j)), -mp.pi, 1e-9)
check("本文 i^i の主値 e^{−π/2}", eq(sp.exp(I * sp.log(I)), sp.exp(-pi / 2)))
check("本文 Log((−1)(−1)) ≠ Log(−1) + Log(−1)", sp.log(1) != sp.log(-1) + sp.log(-1))
ser = sp.series(1 / (1 + z**2), z, 0, 8).removeO()
check("本文 1/(1+z²) = 1 − z² + z⁴ − …", eq(ser, 1 - z**2 + z**4 - z**6))

# ── 第6節 ──────────────────────────────────────
close("本文 ∫z dz（経路A：直線）= i", path(z, [0, 1 + 1j]), 1j)
close("本文 ∫z dz（経路B：L字）= i", path(z, [0, 1, 1 + 1j]), 1j)
close("本文 ∫z̄ dz（経路A）= 1", path(sp.conjugate(z), [0, 1 + 1j]), 1)
close("本文 ∫z̄ dz（経路B）= 1+i", path(sp.conjugate(z), [0, 1, 1 + 1j]), 1 + 1j)
for k in range(-3, 3):
    close(f"本文 ∮_(|z|=2) z^{k} dz", contour(z**k, 0, 2), 2j * mp.pi if k == -1 else 0)
close("6.1(1) 虚軸に沿って ∫z² dz = −8i/3", path(z**2, [0, 2j]), -8j / 3)
g2 = sp.lambdify(z, z**2, "mpmath")
quarter = mp.quad(lambda t: g2(2 * mp.e ** (1j * t)) * 2j * mp.e ** (1j * t), [0, mp.pi / 2])
close("6.1(2) 実軸＋円 |z|=2 で −8i/3", path(z**2, [0, 2]) + quarter, -8j / 3)
close("6.2(1) ∮(1/z + 3z + 1/z²)dz = 2πi", contour(1 / z + 3 * z + 1 / z**2, 0, 1), 2j * mp.pi)
close("6.2(2) |z−1|=2 時計回りの ∮dz/(z−1) = −2πi", contour(1 / (z - 1), 1, 2, orient=-1), -2j * mp.pi)
Rv = 10.0
half = mp.quad(lambda t: (mp.e ** (1j * Rv * mp.e ** (1j * t)) / ((Rv * mp.e ** (1j * t)) ** 2 + 1)) * 1j * Rv * mp.e ** (1j * t), [0, mp.pi])
check("6.3 半円の上の |∫e^{iz}/(z²+1)| ≤ πR/(R²−1)（R=10）", abs(half) <= mp.pi * Rv / (Rv**2 - 1))

# ── 第7節 ──────────────────────────────────────
close("7.1(1) ∮e^z dz = 0", contour(sp.exp(z), 0, 1), 0)
close("7.1(2) ∮ y dz = −π（y は z の虚部）", contour((z - sp.conjugate(z)) / (2 * I), 0, 1), -mp.pi)
close("7.2(1) |z−1|=3 の ∮dz/z = 2πi", contour(1 / z, 1, 3), 2j * mp.pi)
close("7.2(2) |z−3|=1 の ∮dz/z = 0", contour(1 / z, 3, 1), 0)
a_, b_ = 0.7, -1.3
close("7.3 ∮(a+ib)/z dz = −2πb + 2πa i", contour((a_ + b_ * I) / z, 0, 1.5), -2 * mp.pi * b_ + 2j * mp.pi * a_)

# ── 第8節 ──────────────────────────────────────
close("本文 例題 ∮_(|z|=2) z²/(z−i) dz = −2πi", contour(z**2 / (z - I), 0, 2), -2j * mp.pi)
close("8.1(1) ∮_(|z|=2) e^z/(z−1) dz = 2πie", contour(sp.exp(z) / (z - 1), 0, 2), 2j * mp.pi * mp.e)
close("8.1(2) ∮_(|z|=1) cos z/z³ dz = −πi", contour(sp.cos(z) / z**3, 0, 1), -1j * mp.pi)
avg = mp.quad(lambda t: (1 + mp.e ** (1j * t)) ** 2 + 1, [0, 2 * mp.pi]) / (2 * mp.pi)
close("8.2(1) 円 |z−1|=1 の上の z²+1 の平均 = f(1) = 2", avg, 2)
check("8.2(2) 1/(z²+4) の z=1 のまわりの収束半径 √5", eq(sp.Abs(1 - 2 * I), sp.sqrt(5)))
check("本文 x|x| の導関数 2|x|", eq(sp.diff(x * sp.Abs(x), x).rewrite(sp.Piecewise).subs(x, 2), 4) and eq(sp.diff(x * sp.Abs(x), x).subs(x, -2), 4))

# ── 第9節 ──────────────────────────────────────
check("本文 1/(z(1−z)) の 0<|z|<1 の展開 1/z + 1 + z + …", eq(sp.series(1 / (z * (1 - z)), z, 0, 3).removeO(), 1 / z + 1 + z + z**2))
s_out = sp.series(1 / (w * (1 - w)).subs(w, 1 / z), z, 0, 5).removeO()   # z = 1/w で |w| > 1 を見る
check("本文 |z|>1 の展開 −1/z² − 1/z³ − …（w=1/z で確かめる）", eq(sp.expand(s_out), -z**2 - z**3 - z**4))
check("9.1 e^z/z² = 1/z² + 1/z + 1/2 + z/6 + …", eq(sp.series(sp.exp(z) / z**2, z, 0, 2).removeO(), 1 / z**2 + 1 / z + sp.Rational(1, 2) + z / 6))
close("9.1(2) ∮_(|z|=1) e^z/z² dz = 2πi", contour(sp.exp(z) / z**2, 0, 1), 2j * mp.pi)
f92 = 1 / ((z - 1) * (z - 2))
check("9.2 部分分数 1/(z−2) − 1/(z−1)", eq(sp.apart(f92, z), 1 / (z - 2) - 1 / (z - 1)))
check("9.2(1) |z|<1 の係数 1 − 1/2^{n+1}", all(eq(sp.series(f92, z, 0, 6).removeO().coeff(z, k), 1 - sp.Rational(1, 2 ** (k + 1))) for k in range(5)))
c2 = [mp.quad(lambda t: complex(f92.subs(z, 1.5 * sp.exp(I * t)).evalf()) * (1.5 * mp.e ** (1j * t)) ** (-kk) , [0, 2 * mp.pi]) / (2 * mp.pi) for kk in (-2, -1, 0, 1)]
close("9.2(2) 1<|z|<2 の z^{-2} の係数 −1", c2[0], -1, 1e-10)
close("9.2(2) 1<|z|<2 の z^{-1} の係数 −1", c2[1], -1, 1e-10)
close("9.2(2) 1<|z|<2 の z^0 の係数 −1/2", c2[2], -0.5, 1e-10)
close("9.2(2) 1<|z|<2 の z^1 の係数 −1/4", c2[3], -0.25, 1e-10)
c3 = [mp.quad(lambda t: complex(f92.subs(z, 4 * sp.exp(I * t)).evalf()) * (4 * mp.e ** (1j * t)) ** (-kk), [0, 2 * mp.pi]) / (2 * mp.pi) for kk in (-1, -2, -3, -4)]
close("9.2(3) |z|>2 の z^{-1} の係数 0", c3[0], 0, 1e-10)
close("9.2(3) |z|>2 の z^{-2} の係数 1", c3[1], 1, 1e-10)
close("9.2(3) |z|>2 の z^{-3} の係数 3", c3[2], 3, 1e-10)
close("9.2(3) |z|>2 の z^{-4} の係数 7", c3[3], 7, 1e-10)
check("9.3(1) (1−cos z)/z² は除去可能（→1/2）", sp.limit((1 - sp.cos(z)) / z**2, z, 0) == sp.Rational(1, 2))
check("本文 1−cos z = z²/2 − z⁴/24 + …（2位の零点）", eq(sp.series(1 - sp.cos(z), z, 0, 6).removeO(), z**2 / 2 - z**4 / 24))

# ── 第10節 ─────────────────────────────────────
check("本文 Res(1/(z²+1), i) = −i/2", eq(sp.residue(1 / (z**2 + 1), z, I), -I / 2))
check("本文 Res(1/(z²+1), −i) = i/2", eq(sp.residue(1 / (z**2 + 1), z, -I), I / 2))
check("本文 Res(e^z/z², 0) = 1", sp.residue(sp.exp(z) / z**2, z, 0) == 1)
check("10.1(1) Res = −1, 1", sp.residue(1 / (z**2 - 3 * z + 2), z, 1) == -1 and sp.residue(1 / (z**2 - 3 * z + 2), z, 2) == 1)
check("10.1(2) Res(e^{iz}/(z²+4), 2i) = −i e^{−2}/4", eq(sp.residue(sp.exp(I * z) / (z**2 + 4), z, 2 * I), -I * sp.exp(-2) / 4))
check("10.1(3) Res(cos z/z³, 0) = −1/2", sp.residue(sp.cos(z) / z**3, z, 0) == -sp.Rational(1, 2))
close("本文 ∮_(|z|=2) dz/(z²+1) = 0", contour(1 / (z**2 + 1), 0, 2), 0)
close("本文 ∮_(|z−i|=1) dz/(z²+1) = π", contour(1 / (z**2 + 1), I, 1), mp.pi)
close("10.2(1) ∮_(|z|=3) = 0", contour(1 / (z**2 - 3 * z + 2), 0, 3), 0)
close("10.2(2) ∮_(|z|=3/2) = −2πi", contour(1 / (z**2 - 3 * z + 2), 0, 1.5), -2j * mp.pi)
f103 = (z**2 + 1) / (z * (z - 1) ** 2)
check("10.3 留数 1 と 0", sp.residue(f103, z, 0) == 1 and sp.residue(f103, z, 1) == 0)
close("10.3 ∮_(|z|=2) = 2πi", contour(f103, 0, 2), 2j * mp.pi)
check("10.3 f − 1/z = 2/(z−1)²", eq(sp.simplify(f103 - 1 / z - 2 / (z - 1) ** 2), 0))

# ── 第11節 ─────────────────────────────────────
close("本文 ∫dx/(1+x²) = π", mp.quad(lambda t: 1 / (1 + t * t), [-mp.inf, mp.inf]), mp.pi)
close("本文 ∫dx/(x⁴+1) = π/√2", mp.quad(lambda t: 1 / (t**4 + 1), [-mp.inf, mp.inf]), mp.pi / mp.sqrt(2))
check("本文 x⁴+1 の上半分の留数の和 = −√2 i/4", eq(sp.residue(1 / (z**4 + 1), z, sp.exp(I * pi / 4)) + sp.residue(1 / (z**4 + 1), z, sp.exp(3 * I * pi / 4)), -sp.sqrt(2) * I / 4))
close("本文 ∫dθ/(2+cos θ) = 2π/√3", mp.quad(lambda t: 1 / (2 + mp.cos(t)), [0, 2 * mp.pi]), 2 * mp.pi / mp.sqrt(3))
kk, av = 1.7, 0.6
close("本文 ∫cos kx/(x²+a²) dx = (π/a) e^{−ka}", mp.quadosc(lambda t: mp.cos(kk * t) / (t * t + av * av), [0, mp.inf], omega=kk) * 2, mp.pi / av * mp.e ** (-kk * av), 1e-10)
close("11.1(1) ∫dx/(x²+4) = π/2", mp.quad(lambda t: 1 / (t * t + 4), [-mp.inf, mp.inf]), mp.pi / 2)
close("11.1(2) ∫dx/(x²+2x+2) = π", mp.quad(lambda t: 1 / (t * t + 2 * t + 2), [-mp.inf, mp.inf]), mp.pi)
close("11.2 ∫dθ/(5+3cos θ) = π/2", mp.quad(lambda t: 1 / (5 + 3 * mp.cos(t)), [0, 2 * mp.pi]), mp.pi / 2)
close("11.3(1) ∫cos x/(x²+1) = π/e", 2 * mp.quadosc(lambda t: mp.cos(t) / (t * t + 1), [0, mp.inf], omega=1), mp.pi / mp.e, 1e-10)
close("11.3(2) ∫x sin x/(x²+1) = π/e", 2 * mp.quadosc(lambda t: t * mp.sin(t) / (t * t + 1), [0, mp.inf], omega=1), mp.pi / mp.e, 1e-8)

# ── 第12節 ─────────────────────────────────────
m0, g0, w0 = 1.3, 0.4, 2.0
w1 = mp.sqrt(w0**2 - g0**2 / 4)
chi = lambda om: 1 / (m0 * (w0**2 - om**2 - 1j * g0 * om))  # noqa: E731
for tv in (-1.5, -0.4, 0.7, 2.3):
    num = mp.quadosc(lambda om: chi(om) * mp.e ** (-1j * om * tv), [-mp.inf, mp.inf], omega=abs(tv)) / (2 * mp.pi)
    exact = 0 if tv < 0 else mp.e ** (-g0 * tv / 2) * mp.sin(w1 * tv) / (m0 * w1)
    close(f"本文 G(t) を数値のフーリエ積分で（t = {tv}）", num, exact, 1e-8)
tS, gS, w0S, mS = sp.symbols("t gamma omega_0 m", positive=True)
w1S = sp.sqrt(w0S**2 - gS**2 / 4)
GS = sp.exp(-gS * tS / 2) * sp.sin(w1S * tS) / (mS * w1S)
check("12.2(1) G は G'' + γG' + ω0² G = 0 を満たす", eq(sp.simplify(sp.diff(GS, tS, 2) + gS * sp.diff(GS, tS) + w0S**2 * GS), 0))
check("12.2(2) G(0) = 0, G'(0) = 1/m", GS.subs(tS, 0) == 0 and eq(sp.diff(GS, tS).subs(tS, 0), 1 / mS))
om = sp.symbols("omega")
check("本文 極 ±ω1 − iγ/2", all(eq((w0S**2 - r_**2 - I * gS * r_), 0) for r_ in (w1S - I * gS / 2, -w1S - I * gS / 2)))
check("12.3(1) e^{+iωt} の約束なら極は ±ω1 + iγ/2（上半分）", all(eq((w0S**2 - r_**2 + I * gS * r_), 0) for r_ in (w1S + I * gS / 2, -w1S + I * gS / 2)))
for tv in (-0.8, 0.9):
    num = mp.quadosc(lambda om_: mp.e ** (-1j * om_ * tv) / (g0 - 1j * om_), [-mp.inf, mp.inf], omega=abs(tv)) / (2 * mp.pi)
    close(f"12.1(2) G = θ(t) e^{{−γt}}（t = {tv}）", num, 0 if tv < 0 else mp.e ** (-g0 * tv), 1e-7)

# ── 第13節 ─────────────────────────────────────
fp = 2 * (1 + I)
check("13.1(1) 写したあとの一歩が直交", eq(sp.re(sp.expand(fp * I) * sp.conjugate(sp.expand(fp * 1))), 0))
check("13.1(2) arg z = π/4 の像は arg = π/2", eq(sp.arg(sp.exp(I * pi / 4) ** 2), pi / 2))
r_, U_, n_ = sp.symbols("r U n", positive=True)
psi_n = U_ * r_**n_ * sp.sin(n_ * th)
check("13.2(1) ψ = U rⁿ sin nθ は θ = 0, π/n で 0", psi_n.subs(th, 0) == 0 and sp.simplify(psi_n.subs(th, pi / n_)) == 0)
check("本文 U z² の流れ関数 2Uxy", eq(sp.im(sp.expand_complex(U_ * (x + I * y) ** 2)), 2 * U_ * x * y))
A_ = sp.symbols("A", positive=True)
Vplate = lambda t_: -A_ * sp.sqrt(r_) * sp.cos(t_ / 2)  # noqa: E731
check("13.3(1) 板の上下（θ = ±π）で V = 0", Vplate(pi) == 0 and Vplate(-pi) == 0)
zz = 0.3 * mp.e ** (0.9j)
close("本文 |dΦ/dz| = A/(2√r)（A=1, r=0.3）", abs(mp.diff(lambda q: -mp.sqrt(q), zz)), 1 / (2 * mp.sqrt(0.3)))
check("13.3(2) r が 1/4 で電場は2倍", eq((1 / sp.sqrt(r_ / 4)) / (1 / sp.sqrt(r_)), 2))

# ── 入口テスト ─────────────────────────────────
check("入口1(1) (1+2i)(3−i) = 5+5i", eq(sp.expand((1 + 2 * I) * (3 - I)), 5 + 5 * I))
check("入口1(1) (1+i)/(1−i) = i", eq(sp.radsimp((1 + I) / (1 - I)), I))
check("入口1(2) −1+√3 i = 2 e^{2πi/3}", eq(sp.expand_complex(2 * sp.exp(2 * pi * I / 3)), -1 + sp.sqrt(3) * I))
fxy = x**3 * y - y**2
lin = fxy.subs({x: 1, y: 1}) + sp.diff(fxy, x).subs({x: 1, y: 1}) * sp.Rational(1, 10) + sp.diff(fxy, y).subs({x: 1, y: 1}) * (-sp.Rational(1, 10))
check("入口3(2) 1次の近似 0.4（本当の値 0.3879）", lin == sp.Rational(2, 5) and fxy.subs({x: sp.Rational(11, 10), y: sp.Rational(9, 10)}) == sp.Rational(3879, 10000))
check("入口4 ∮(−y dx + x dy) = 2π", eq(sp.integrate(sp.sin(th) ** 2 + sp.cos(th) ** 2, (th, 0, 2 * pi)), 2 * pi))
F0, mm, gg, ww, w00 = sp.symbols("F_0 m gamma omega omega_0", positive=True)
Aamp = (F0 / mm) / (w00**2 - ww**2 - I * gg * ww)
check("入口5(2) 複素振幅 A", eq((-ww**2 - I * gg * ww + w00**2) * Aamp, F0 / mm))

# ── 到達テスト ─────────────────────────────────
check("到達1(1) (1+i)^8 = 16", sp.expand((1 + I) ** 8) == 16)
check("到達1(2) e^{2z} のコーシー-リーマン", cr(sp.exp(2 * z)) == (0, 0))
check("到達2(1) x³−3xy² の共役調和関数 3x²y − y³", eq(x**3 - 3 * x * y**2 + I * (3 * x**2 * y - y**3), (x + I * y) ** 3))
check("到達3(1) 収束半径 √2", eq(sp.Abs(1 + I), sp.sqrt(2)) and set(sp.solve(z**2 - 2 * z + 2, z)) == {1 + I, 1 - I})
check("到達3(2) Log(1+i) = (ln 2)/2 + iπ/4", eq(sp.expand_complex(sp.log(1 + I)), sp.log(2) / 2 + I * pi / 4))
check("到達3(3) sin(iy) = i sinh y", eq(sp.expand_complex(sp.sin(I * y)).rewrite(sp.exp), (I * sp.sinh(y)).rewrite(sp.exp)))
close("到達4(1) ∫_0^{1+i} z² dz = (−2+2i)/3", path(z**2, [0, 1 + 1j]), (-2 + 2j) / 3)
close("到達4(2) ∮z̄² dz = 0", contour(sp.conjugate(z) ** 2, 0, 1), 0)
close("到達5(1) ∮e^z/(z−1)² dz = 2πie", contour(sp.exp(z) / (z - 1) ** 2, 0, 2), 2j * mp.pi * mp.e)
check("到達5(2) 1/(z(z−2)) = −1/(2z) − 1/4 − z/8 − …", eq(sp.series(1 / (z * (z - 2)), z, 0, 2).removeO(), -1 / (2 * z) - sp.Rational(1, 4) - z / 8))
close("到達5(3) ∮_(|z|=3) z/((z−1)(z−2)) dz = 2πi", contour(z / ((z - 1) * (z - 2)), 0, 3), 2j * mp.pi)
close("到達6(1) ∫dx/(x²+1)² = π/2", mp.quad(lambda t: 1 / (t * t + 1) ** 2, [-mp.inf, mp.inf]), mp.pi / 2)
check("到達6(1) Res(1/(z²+1)², i) = 1/(4i)", eq(sp.residue(1 / (z**2 + 1) ** 2, z, I), 1 / (4 * I)))
close("到達6(2) ∫cos 2x/(x²+9) = (π/3)e^{−6}", 2 * mp.quadosc(lambda t: mp.cos(2 * t) / (t * t + 9), [0, mp.inf], omega=2), mp.pi / 3 * mp.e ** (-6), 1e-10)
psi8 = U_ * r_ ** sp.Rational(2, 3) * sp.sin(2 * th / 3)
check("到達8(2) ψ は θ = 0, 3π/2 で 0", psi8.subs(th, 0) == 0 and sp.simplify(psi8.subs(th, 3 * pi / 2)) == 0)
check("到達8(3) 速さ (2/3)U r^{−1/3}", eq(sp.diff(U_ * r_ ** sp.Rational(2, 3), r_), sp.Rational(2, 3) * U_ * r_ ** (-sp.Rational(1, 3))))

print("すべて OK" if ok else "NG があります")
raise SystemExit(0 if ok else 1)
