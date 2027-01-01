# 問題集 第27巻「偏微分方程式Ⅱ」の目次案（p27.md）と読み物 第27巻の目次案（r27.md）の検算。
# 各行が「OK 題」か「NG 題」で始まる。1つでも NG なら終了コード1。
import sys, math
import numpy as np
import sympy as sp
from scipy import integrate, special, optimize

NG = 0
def ok(name, cond, info=""):
    global NG
    if not bool(cond):
        NG += 1
    print(("OK " if cond else "NG ") + name + (("  [" + str(info) + "]") if info != "" else ""))
def near(a, b, tol=1e-8):
    return abs(a - b) <= tol * max(1.0, abs(b))
def quad(f, a, b, **k):
    k.setdefault("limit", 400)
    return integrate.quad(f, a, b, **k)[0]
pi = math.pi

# ── 球面調和関数（本編 第1節の定義） ──
def Y(l, m, t, p):
    if m < 0:
        return (-1) ** (-m) * np.conj(Y(l, -m, t, p))
    x = sp.symbols('x')
    P = sp.diff(sp.legendre(l, x), x, m)
    Pv = float(P.subs(x, math.cos(t))) * math.sin(t) ** m
    N = math.sqrt((2 * l + 1) / (4 * pi) * math.factorial(l - m) / math.factorial(l + m))
    return (-1) ** m * N * Pv * np.exp(1j * m * p)
def P2(c): return (3 * c * c - 1) / 2

# ================= 基本 =================
# 基本1：立方体の対角線を軸にした P_2
x, y, z, r = sp.symbols('x y z r', positive=True)
R2 = x**2 + y**2 + z**2
ok("基本1 (1) P_2(cosγ) = (xy+yz+zx)/r^2", sp.simplify((3*((x+y+z)/sp.sqrt(3))**2/R2 - 1)/2 - (x*y+y*z+z*x)/R2) == 0)
tp, pp = math.acos(1/math.sqrt(3)), pi/4
c = {m: math.sqrt(4*pi/5)*np.conj(Y(2, m, tp, pp)) for m in range(-2, 3)}
ok("基本1 (2) c_0 = 0", abs(c[0]) < 1e-12)
ok("基本1 (2) |c_±1|^2 = 1/3, |c_±2|^2 = 1/6", all(near(abs(c[m])**2, 1/3) for m in (1, -1)) and all(near(abs(c[m])**2, 1/6) for m in (2, -2)))
ok("基本1 (2) 2乗の和 = 1", near(sum(abs(v)**2 for v in c.values()), 1))
ok("基本1 (2) c_1 = -e^{-iπ/4}/√3, c_-1 = e^{iπ/4}/√3, c_2 = -i/√6, c_-2 = i/√6",
   abs(c[1] + np.exp(-1j*pi/4)/math.sqrt(3)) < 1e-12 and abs(c[-1] - np.exp(1j*pi/4)/math.sqrt(3)) < 1e-12
   and abs(c[2] + 1j/math.sqrt(6)) < 1e-12 and abs(c[-2] - 1j/math.sqrt(6)) < 1e-12)
for (t, p) in ((0.7, 1.9), (2.1, 4.4)):
    v = np.array([math.sin(t)*math.cos(p), math.sin(t)*math.sin(p), math.cos(t)])
    F = math.sqrt(5/(4*pi))*(v[0]*v[1]+v[1]*v[2]+v[2]*v[0])
    ok("基本1 (2) 和がもとの関数に戻る", abs(sum(c[m]*Y(2, m, t, p) for m in c) - F) < 1e-12)
ok("基本1 (3) xy+yz+zx は調和", sp.simplify(sum(sp.diff(x*y+y*z+z*x, s, 2) for s in (x, y, z))) == 0)

# 基本2：ひねった周期の条件
L, al, n, xx = sp.symbols('L alpha n x', real=True)
k2 = (2*sp.pi*n + al)/L
f1 = lambda X, kk: sp.exp(sp.I*kk*X)
N_ = sp.symbols('N', integer=True)
kk = (2*sp.pi*N_ + al)/L
ok("基本2 (2) e^{ikx} が2つの条件を満たす", sp.simplify(sp.exp(sp.I*kk*L) - sp.exp(sp.I*al)) == 0)
def end_term(fL, dfL, gL, dgL, f0, df0, g0, dg0):
    return (np.conj(fL)*dgL - np.conj(dfL)*gL) - (np.conj(f0)*dg0 - np.conj(df0)*g0)
rng = np.random.default_rng(1)
v = rng.normal(size=8); f0, df0, g0, dg0 = v[0]+1j*v[1], v[2]+1j*v[3], v[4]+1j*v[5], v[6]+1j*v[7]
ph = np.exp(0.83j)
ok("基本2 (1) 端の項が0（位相をひねった条件）", abs(end_term(ph*f0, ph*df0, ph*g0, ph*dg0, f0, df0, g0, dg0)) < 1e-12)
ok("基本2 (3) 2倍の条件では端の項が残る", abs(end_term(2*f0, 2*df0, 2*g0, 2*dg0, f0, df0, g0, dg0)) > 1e-3)
k21 = (2*pi - 1j*math.log(2)); 
ok("基本2 (3) kL = 2πn − i ln2 は e^{ikL} = 2 を満たし、k^2 L^2 = 4π²n² − (ln2)² − 4πi n ln2（n=1）",
   abs(np.exp(1j*k21) - 2) < 1e-12 and abs(k21**2 - (4*pi**2 - math.log(2)**2 - 4j*pi*math.log(2))) < 1e-10)
kc1, kc2 = 0-1j*math.log(2), 2*pi-1j*math.log(2)
ov = quad(lambda q: (np.conj(np.exp(1j*kc1*q))*np.exp(1j*kc2*q)).real, 0, 1)+1j*quad(lambda q: (np.conj(np.exp(1j*kc1*q))*np.exp(1j*kc2*q)).imag, 0, 1)
ok("基本2 (3) 2倍の条件では、固有関数も直交しない", abs(ov) > 0.1, ov)
ok("基本2 (2) α=π で n=0 と n=-1 が同じ固有値", near(pi**2, (-2*pi+pi)**2))

# 基本3：零点は互いちがい
z0 = special.jn_zeros(0, 4); z1 = special.jn_zeros(1, 4)
ok("基本3 (1)(2) α01<α11<α02<α12<α03", all(z0[i] < z1[i] < z0[i+1] for i in range(3)), [round(float(q), 3) for q in (z0[0], z1[0], z0[1], z1[1], z0[2])])
ok("基本3 (3) 節 r/a = 2.405/5.520 = 0.436、谷 r/a = 3.832/5.520 = 0.694", near(round(2.405/5.520, 3), 0.436) and near(round(3.832/5.520, 3), 0.694))
ok("基本3 (3) J_0(3.832) = -0.403", abs(special.j0(3.832) + 0.403) < 5e-4, float(special.j0(3.832)))

# 基本4：ψ_2 の図と、零点の範囲
X = sp.symbols('X', real=True)
psi2 = (4*X**2-2)*sp.exp(-X**2/2)
ok("基本4 (1) ψ_2'' = (x²−5)ψ_2", sp.simplify(sp.diff(psi2, X, 2) - (X**2-5)*psi2) == 0)
ok("基本4 (2) 極値は x = 0, ±√(5/2)", sp.simplify(sp.diff(psi2, X) - 2*X*(5-2*X**2)*sp.exp(-X**2/2)) == 0)
ok("基本4 (2) ψ_2(0) = −2、ψ_2(√2.5) = 8e^{−5/4} ≈ 2.29", psi2.subs(X, 0) == -2 and near(float(psi2.subs(X, sp.sqrt(sp.Rational(5, 2)))), 8*math.exp(-1.25), 1e-12) and abs(8*math.exp(-1.25)-2.29) < 0.005, 8*math.exp(-1.25))
d2 = sp.diff(psi2, X, 2)
ok("基本4 (2) 曲がり方が変わる点 ±1/√2（零点）と ±√5", all(sp.simplify(d2.subs(X, q)) == 0 for q in (1/sp.sqrt(2), -1/sp.sqrt(2), sp.sqrt(5), -sp.sqrt(5))) and sp.simplify(psi2.subs(X, 1/sp.sqrt(2))) == 0 and d2.subs(X, 1) < 0 and d2.subs(X, 3) > 0)
ok("基本4 (2) ψ_2(√5) = 18e^{−5/2} ≈ 1.48", sp.simplify(psi2.subs(X, sp.sqrt(5))-18*sp.exp(-sp.Rational(5, 2))) == 0 and abs(18*math.exp(-2.5)-1.48) < 5e-3)
ps = sp.Function('ps')
ep = sp.symbols('epsilon')
ok("基本4 (2) 与える値 e^{−5/4} = 0.2865、8倍して 2.29", abs(math.exp(-1.25)-0.2865) < 5e-5 and round(8*0.2865, 2) == 2.29)
ok("基本4 (3) (ψψ')' = ψ'² + (x²−ε)ψ²", sp.simplify(sp.diff(ps(X)*sp.diff(ps(X), X), X).subs(sp.diff(ps(X), X, 2), (X**2-ep)*ps(X)) - sp.diff(ps(X), X)**2 - (X**2-ep)*ps(X)**2) == 0)
for nn in (1, 2, 5, 9):
    rts = np.polynomial.hermite.hermroots([0]*nn+[1])
    ok(f"基本4 (3) H_{nn} の零点は √(2n+1) の内側", max(abs(rts)) < math.sqrt(2*nn+1), float(max(abs(rts))))

# 基本5：玉をつけた糸
K = sp.Matrix([[2, -1, 0], [-1, 2, -1], [0, -1, 2]])
Kinv = sp.Matrix([[3, 2, 1], [2, 4, 2], [1, 2, 3]])/4
ok("基本5 (2) 逆行列 (1/4)[[3,2,1],[2,4,2],[1,2,3]]", K*Kinv == sp.eye(3))
Gs = lambda a, b: min(a, b)*(1-max(a, b))        # 単位 L/T
ok("基本5 (3) 逆行列 = 弦の G（L=4a、単位 a/T）", all(Kinv[i, j] == 4*Gs(sp.Rational(i+1, 4), sp.Rational(j+1, 4)) for i in range(3) for j in range(3)))
ok("基本5 (3) 3つとも力 F なら u = (3/2, 2, 3/2)Fa/T", list(Kinv*sp.Matrix([1, 1, 1])) == [sp.Rational(3, 2), 2, sp.Rational(3, 2)])

# 基本6：像の正体は、面に並んだ電荷（q=1、4πε0=1）
for (d6, z6) in ((1.3, 0.7), (0.5, 2.0)):
    ok("基本6 (2) ∫_0^∞ s ds/((s²+d²)^{3/2}√(s²+z²)) = 1/(d(d+z))", near(quad(lambda s: s/((s*s+d6**2)**1.5*math.sqrt(s*s+z6**2)), 0, np.inf), 1/(d6*(d6+z6)), 1e-8))
    sg6 = lambda s: -d6/(2*pi*(s*s+d6**2)**1.5)
    ok("基本6 (2) 面の電荷だけのポテンシャル（軸の上）= −q/(d+|z|)、上でも下でも同じ", near(quad(lambda s: sg6(s)*2*pi*s/math.sqrt(s*s+z6**2), 0, np.inf), -1/(d6+z6), 1e-8))
def phis6(xq, zq, d6=1.0):   # 軸から外れた点
    f = lambda p, s: -d6*s/(2*pi*(s*s+d6**2)**1.5)/math.sqrt(s*s+xq*xq-2*s*xq*math.cos(p)+zq*zq)
    return 2*integrate.dblquad(f, 0, 60, 0, pi, epsabs=1e-7)[0]
ok("基本6 (1) 軸の外でも：下の点 (0.8, −0.6) で、面の電荷 + 源 = 0", abs(phis6(0.8, -0.6)+1/math.hypot(0.8, -0.6-1.0)) < 5e-4, phis6(0.8, -0.6)+1/math.hypot(0.8, 1.6))
ok("基本6 (1) 上の点 (0.8, 0.6) で、面の電荷 = 折り返した点の −q", abs(phis6(0.8, 0.6)+1/math.hypot(0.8, 1.6)) < 5e-4)
ok("基本6 (3) 面の電荷の合計は −q", near(quad(lambda s: -2*pi*s/(2*pi*(s*s+1)**1.5), 0, np.inf), -1, 1e-8))

# 基本7：雷鳴
cs = 0.34
ok("基本7 (1) 距離 2.4 km・高さ 3.2 km：最も遠い点 4.0 km、7.1 s と 11.8 s、続く時間 4.7 s", near(math.hypot(2.4, 3.2), 4.0) and round(2.4/cs, 1) == 7.1 and round(4.0/cs, 1) == 11.8 and round(1.6/cs, 1) == 4.7)
ok("基本7 (3) 6.0 s 後に鳴り始め 4.0 s 続く → 高さ 0.34×8 = 2.7 km、距離 2.0 km", near(math.sqrt(10.0**2-6.0**2), 8.0) and abs(cs*8-2.72) < 1e-9 and abs(cs*6-2.04) < 1e-9)
# (2) ψ(t) = c/(4π√(c²t²−s²)) （片側の線。長さあたり1の源）
c0, s0, tt = 1.0, 1.0, 1.7
eps = 1e-5
z_of = lambda t: math.sqrt((c0*t)**2 - s0**2)
flux = (z_of(tt+eps)-z_of(tt-eps))/(2*eps)/(4*pi*c0*tt)
ok("基本7 (2) ψ = (dz/dt)/(4πct) = c/(4π√(c²t²−s²))", near(flux, c0/(4*pi*z_of(tt)), 1e-7))
ok("基本7 (2) 終わりの大きさ：聞こえてくる高さが2倍になると大きさは半分", near((c0/(4*pi*2.0))/(c0/(4*pi*1.0)), 0.5))

# 基本8：ちょうど共鳴する力
A = sp.symbols('A')
U8 = -X*sp.sin(X)/2 + A*sp.sin(X)
ok("基本8 (2) U = −x sin x/2 + A sin x は U''+U = −cos x、両端0", sp.simplify(sp.diff(U8, X, 2)+U8+sp.cos(X)) == 0 and U8.subs(X, 0) == 0 and sp.simplify(U8.subs(X, sp.pi)) == 0)
U8b = (sp.pi/4-X/2)*sp.sin(X)
ok("基本8 (2) A=π/4 なら U = (π/4 − x/2) sin x で、まん中について力と同じ対称、sin x と直交", sp.simplify(U8b.subs(X, sp.pi-X)+U8b) == 0 and sp.integrate(U8b*sp.sin(X), (X, 0, sp.pi)) == 0)
ok("基本8 (1) ∫sin x dx = 2 ≠ 0、∫cos x sin x dx = 0", sp.integrate(sp.sin(X), (X, 0, sp.pi)) == 2 and sp.integrate(sp.sin(X)*sp.cos(X), (X, 0, sp.pi)) == 0)
T_ = sp.symbols('t')
q8 = 2/sp.pi*T_*sp.sin(T_)
ok("基本8 (3) q''+q = (4/π)cos t の、止まった状態からの解 (2/π) t sin t", sp.simplify(sp.diff(q8, T_, 2)+q8-4/sp.pi*sp.cos(T_)) == 0 and q8.subs(T_, 0) == 0 and sp.diff(q8, T_).subs(T_, 0) == 0)
ok("基本8 (3) F=1 の sin x 成分は 4/π", sp.simplify(2/sp.pi*sp.integrate(sp.sin(X), (X, 0, sp.pi)) - 4/sp.pi) == 0)

# ================= 標準 =================
# 標準1：傾けた輪を回す
for (b, t) in ((0.9, 1.2), (1.3, 0.4)):
    for l in (2, 3, 4):
        av = quad(lambda ph: float(special.eval_legendre(l, math.cos(b)*math.cos(t)+math.sin(b)*math.sin(t)*math.cos(ph))), 0, 2*pi)/(2*pi)
        ok(f"標準1 (1) ⟨P_{l}(cosγ)⟩ = P_{l}(cosβ)P_{l}(cosθ)", near(av, special.eval_legendre(l, math.cos(b))*special.eval_legendre(l, math.cos(t)), 1e-8))
b = 0.77
rp = lambda ch: math.sin(b)*math.cos(ch)      # 輪の上の点の z/a
ok("標準1 (2) 輪の上の ⟨P_2(cosθ')⟩ = 3sin²β/4 − 1/2 = P_2(0)P_2(cosβ)", near(quad(lambda ch: P2(rp(ch)), 0, 2*pi)/(2*pi), 0.75*math.sin(b)**2-0.5) and near(0.75*math.sin(b)**2-0.5, -0.5*P2(math.cos(b))))
ok("標準1 (2) q_20 = −(Qa²/2)√(5/4π) P_2(cosβ)", near(quad(lambda ch: Y(2, 0, math.acos(rp(ch)), 0).real, 0, 2*pi)/(2*pi), -0.5*math.sqrt(5/(4*pi))*P2(math.cos(b)), 1e-7))
def ringpot(rr, t, p0):   # 軸が (sinβ,0,cosβ) の輪（a=1,Q=1,4πε0=1）。z 軸のまわりに回して平均
    e1 = np.array([math.cos(b), 0, -math.sin(b)]); e2 = np.array([0, 1, 0])
    ch = np.linspace(0, 2*pi, 64, endpoint=False); ph = np.linspace(0, 2*pi, 64, endpoint=False)
    s = 0
    for q in ph:
        P = rr*np.array([math.sin(t)*math.cos(q), math.sin(t)*math.sin(q), math.cos(t)])
        pts = np.outer(np.cos(ch), e1)+np.outer(np.sin(ch), e2)
        s += np.mean(1/np.linalg.norm(P-pts, axis=1))
    return s/len(ph)
rr, t = 30.0, 0.6
ex = ringpot(rr, t, 0)
ap = (1/rr)*(1 - P2(math.cos(b))*P2(math.cos(t))/(2*rr*rr))
ok("標準1 (2) 平均のポテンシャル (Q/4πε0 r)[1 − (a²/2r²)P_2(cosβ)P_2(cosθ)]", abs(ex-ap) < 2*(1/rr)*rr**-4, (ex*rr-1, ap*rr-1))
ok("標準1 (3) cosβ = 1/√3 で消える（β ≈ 54.7°）", abs(P2(1/math.sqrt(3))) < 1e-12 and abs(math.degrees(math.acos(1/math.sqrt(3)))-54.7) < 0.05)
ok("標準1 (3) β を球面で一様に平均すると0", abs(quad(lambda q: P2(math.cos(q))*math.sin(q)/2, 0, pi)) < 1e-12)

# 標準2：弦の先のおもり（μ = M/(ρL)、y = kL）
def ym(mu, m):   # y tan y = 1/μ の m 番目の正の解（(m−1)π < y < (m−1/2)π）
    g = lambda q: mu*q*math.sin(q)-math.cos(q)
    return optimize.brentq(g, (m-1)*pi+1e-9, (m-0.5)*pi)
for mu in (0.3, 1.0, 4.0):
    y1, y2 = ym(mu, 1), ym(mu, 2)
    I12 = quad(lambda q: math.sin(y1*q)*math.sin(y2*q), 0, 1)
    ok(f"標準2 (2) ρ∫X_1X_2dx + M X_1(L)X_2(L) = 0（μ={mu}）、ふつうの内積は0でない", abs(I12+mu*math.sin(y1)*math.sin(y2)) < 1e-10 and abs(I12) > 1e-3, I12)
    ok(f"標準2 (1) 端の条件 TX'(L) = ω²M X(L)（μ={mu}）", abs(y1*math.cos(y1)-mu*y1**2*math.sin(y1)) < 1e-10)
ok("標準2 (3) μ→0 で (n−1/2)π、μ→∞ で 0 と (n−1)π", abs(ym(1e-6, 1)-pi/2) < 1e-4 and ym(1e6, 1) < 2e-3 and abs(ym(1e6, 2)-pi) < 1e-4)
ok("標準2 (4) μ=1：y_1 = 0.860、近似 √(1/(1+1/3)) = 0.866", abs(ym(1, 1)-0.860) < 5e-4 and abs(math.sqrt(0.75)-0.866) < 5e-4, ym(1, 1))
ok("標準2 (4) μ=1 の近似のずれは 1% 以内", 0 < math.sqrt(0.75)/ym(1, 1)-1 < 0.01, math.sqrt(0.75)/ym(1, 1)-1)
ok("標準2 (4) μ=5 では近似のずれ 0.1% 以内", abs(math.sqrt(1/(5+1/3))/ym(5, 1)-1) < 1e-3)
yq = sp.symbols('y', positive=True)
ok("標準2 (4) y tan y = y² + y⁴/3 + …、三角の形の弦の ∫(x/L)²ρdx = m/3", sp.series(yq*sp.tan(yq), yq, 0, 6).removeO().coeff(yq, 4) == sp.Rational(1, 3) and sp.integrate(X**2, (X, 0, 1)) == sp.Rational(1, 3))
def roots(eta, m):   # tan x = −x/η の m 番目の正の解（標準9で使う）
    g = lambda q: q*math.cos(q)+eta*math.sin(q)
    return optimize.brentq(g, (m-0.5)*pi, m*pi)

# 標準3：つり下げた鎖
s_ = sp.symbols('s', positive=True); w_, g_ = sp.symbols('omega g', positive=True)
xs = sp.symbols('x', positive=True)
Xc = sp.besselj(0, 2*w_*sp.sqrt(xs/g_))
val = (sp.diff(xs*sp.diff(Xc, xs), xs) + w_**2/g_*Xc).subs({w_: sp.Rational(13, 10), g_: 2, xs: sp.Rational(7, 5)})
ok("標準3 (1) X = J_0(2ω√(x/g)) が (xX')' + (ω²/g)X = 0 を満たす", abs(complex(val.evalf(25))) < 1e-15)
ok("標準3 (2) ω_1 = (2.405/2)√(g/L) = 1.20√(g/L)", abs(2.405/2-1.2025) < 1e-9)
w1 = 2.405/2*math.sqrt(9.8/1.0)
ok("標準3 (2) L=1.0 m：周期 1.67 s、糸の振り子 2.01 s、棒 1.64 s", abs(2*pi/w1-1.67) < 5e-3 and abs(2*pi/math.sqrt(9.8)-2.01) < 5e-3 and abs(2*pi/math.sqrt(1.5*9.8)-1.64) < 5e-3, (2*pi/w1, 2*pi/math.sqrt(9.8), 2*pi/math.sqrt(1.5*9.8)))
ok("標準3 (3) n=2 の動かない点 x/L = (2.405/5.520)² = 0.190", abs((2.405/5.520)**2-0.190) < 5e-4)
ok("標準3 (3) ω_2/ω_1 = 5.520/2.405 = 2.30", abs(5.520/2.405-2.30) < 5e-3)
ch_ = [float(special.j0(2.405*math.sqrt(q))) for q in (0, 0.25, 0.5, 0.75, 1)]
ok("標準3 (3) 図の値：x/L=0, 1/4, 1/2, 3/4, 1 で 1, 0.67, 0.40, 0.18, 0", all(abs(p-q) < 6e-3 for p, q in zip(ch_, (1, 0.67, 0.40, 0.18, 0))), ch_)
ch2_ = [float(special.j0(5.520*math.sqrt(q))) for q in (0, 0.19, 0.25, 0.48, 0.75, 1)]
ok("標準3 (3) n=2 の図の値：x/L=1/4 で −0.17、谷は x/L=(3.832/5.520)²=0.48 で −0.40", abs(ch2_[2]+0.17) < 6e-3 and abs((3.832/5.520)**2-0.48) < 3e-3 and abs(ch2_[3]+0.403) < 1e-3, ch2_)
jj = lambda q: special.j0(z0[0]*q)*special.j0(z0[2]*q)
ok("標準3 (4) x/L = s² とおくと、重み1の x の積分が重み s の積分に変わる（部分区間 0〜0.6 で比べる）", near(quad(lambda q: jj(math.sqrt(q)), 0, 0.36), 2*quad(lambda q: jj(q)*q, 0, 0.6), 1e-9))
ok("標準3 (2) 棒との角振動数の比 1.2025/√1.5 = 0.98", abs(1.2025/math.sqrt(1.5)-0.98) < 5e-3, 1.2025/math.sqrt(1.5))
ok("標準3 (4) 重み1（x）で直交", abs(quad(lambda q: special.j0(z0[0]*math.sqrt(q))*special.j0(z0[1]*math.sqrt(q)), 0, 1)) < 1e-9)

# 標準4：全方向から来る波
for q in (0.8, 5.0, 12.0):
    ok("標準4 (1) (1/2π)∫e^{ix cosφ}dφ = J_0(x)", near(quad(lambda p: math.cos(q*math.cos(p)), 0, 2*pi)/(2*pi), special.j0(q), 1e-8))
    ok("標準4 (2) 球面の平均 = sin x/x", near(quad(lambda u: math.cos(q*u), -1, 1)/2, math.sin(q)/q, 1e-9))
for kq in (1, 2, 5):
    ok("標準4 (1) (1/2π)∫cos^{2k}φ dφ = (2k)!/(4^k (k!)²)", near(quad(lambda p: math.cos(p)**(2*kq), 0, 2*pi)/(2*pi), math.factorial(2*kq)/(4**kq*math.factorial(kq)**2), 1e-10))
ok("標準4 (3) 円：割合 (2/π)√(2/x) = 0.90/√x、振れ幅 √(2/πx) = 0.80/√x", abs(2/pi*math.sqrt(2)-0.90) < 5e-3 and abs(math.sqrt(2/pi)-0.80) < 5e-3)
ok("標準4 (3) 球：2つのふたの割合 = 1/x（cosα > 1 − 1/x）", near(2*(2*pi*(1/7.0))/(4*pi), 1/7.0))

# 標準5：零点で測ると、積分がぴったり合う
def Hn(nn, q): return special.eval_hermite(nn, q)
sP = sp.sqrt(sp.pi); xn = sp.sqrt(sp.Rational(3, 2))
ok("標準5 (2) H_3 の零点 0, ±√(3/2)", sp.expand(sp.hermite(3, X)).subs(X, xn) == 0 and sp.hermite(3, X).subs(X, 0) == 0)
gh = lambda f: sP*(sp.Rational(2, 3)*f.subs(X, 0)+sp.Rational(1, 6)*(f.subs(X, xn)+f.subs(X, -xn)))
exa = lambda f: sp.integrate(f*sp.exp(-X**2), (X, -sp.oo, sp.oo))
ok("標準5 (2) 重み (2/3)√π と √π/6 で、5次までの多項式はぴったり", all(sp.simplify(gh(sp.Integer(1)*X**nn if nn else sp.Integer(1)+0*X)-exa(X**nn)) == 0 for nn in range(0, 6)))
ok("標準5 (3) ∫x⁴e^{−x²} = (3/4)√π、6次では 9/8√π と 15/8√π で合わない", sp.simplify(gh(X**4)-sp.Rational(3, 4)*sP) == 0 and sp.simplify(gh(X**6)-sp.Rational(9, 8)*sP) == 0 and sp.simplify(exa(X**6)-sp.Rational(15, 8)*sP) == 0)
g5 = 2/3+math.cos(math.sqrt(1.5))/3
ok("標準5 (4) cos(1.2247) = 0.339、3点の値 0.7797√π、正しい値 e^{−1/4}√π = 0.7788√π（ずれ 0.12%）", abs(math.cos(math.sqrt(1.5))-0.339) < 5e-4 and abs(g5-0.7797) < 1e-4 and abs(math.exp(-0.25)-0.7788) < 5e-5 and abs(g5/math.exp(-.25)-1.0012) < 1e-4, (math.cos(math.sqrt(1.5)), g5))
ok("標準5 (4) 0.339 を使った手計算 (2+0.339)/3 = 0.7797", round((2+0.339)/3, 4) == 0.7797)

# 標準6：場所で性質が変わる棒
xa, xb = sp.symbols('xa xb')
kap = lambda s: 1.0 if s < 0.5 else 3.0
Pf = lambda s: s if s < 0.5 else 0.5+(s-0.5)/3
PL = Pf(1.0)
ok("標準6 (2) P(L) = 2L/(3κ)", near(PL, 2/3))
ok("標準6 (2) まん中で発熱：左へ 1/4、右へ 3/4、温度 QL/(8κ)", near((PL-Pf(.5))/PL, 1/4) and near(Pf(.5)*(PL-Pf(.5))/PL, 1/8))
xm = optimize.minimize_scalar(lambda s: -Pf(s)*(PL-Pf(s))/PL, bounds=(0.01, 0.99), method='bounded', options={'xatol': 1e-10})
ok("標準6 (3) いちばん熱くなる場所 x'=L/3、温度 QL/(6κ)", abs(xm.x-1/3) < 1e-6 and near(-xm.fun, 1/6))
def G6(a, b_): 
    lo, hi = min(a, b_), max(a, b_)
    return Pf(lo)*(PL-Pf(hi))/PL
h = 1e-6; xp = 0.7
ok("標準6 (1) κG' の飛びが −1（x'=0.7）", abs(kap(xp)*((G6(xp+2*h, xp)-G6(xp+h, xp))-(G6(xp-h, xp)-G6(xp-2*h, xp)))/h+1) < 1e-6)
xq = 0.5
ok("標準6 (1) 継ぎ目では κG' がつながる（x'=0.7、x=L/2）", abs(3*(G6(xq+2*h, xp)-G6(xq+h, xp))/h-1*(G6(xq-h, xp)-G6(xq-2*h, xp))/h) < 1e-6)

# 標準7：壁の性質と像の符号（κ=Q=1）
aa, bb = 0.3, 0.5
def corner(P, sx, sz):   # 源 (a,0,b)。x=0 の像の符号 sx、z=0 の像の符号 sz
    s = 0
    for (cx, qx) in ((aa, 1), (-aa, sx)):
        for (cz, qz) in ((bb, 1), (-bb, sz)):
            s += qx*qz/(4*pi*math.dist(P, (cx, 0, cz)))
    return s
Pz0 = (1.1, 0.4, 0.0); Px0 = (0.0, 0.4, 0.9)
ok("標準7 (1) z=0 で u=0（像の符号 −）", abs(corner(Pz0, 1, -1)) < 1e-15)
ok("標準7 (1) x=0 で ∂u/∂x=0（像の符号 +）", abs((corner((h, .4, .9), 1, -1)-corner((-h, .4, .9), 1, -1))/(2*h)) < 1e-9)
Rf = 300.0; nrm = math.sqrt(3); P = (Rf/nrm, Rf/nrm, Rf/nrm); r_ = Rf
ok("標準7 (2) 断熱と断熱：Q/(πκr)", near(corner(P, 1, 1), 1/(pi*r_), 1e-4))
ok("標準7 (2) 断熱と0 ℃：Qbz/(πκr³)", near(corner(P, 1, -1)*1e6, bb*P[2]/(pi*r_**3)*1e6, 1e-3))
big = sp.Rational
def cornerS(P, sx, sz):
    P = [sp.nsimplify(p) for p in P]; s = 0
    for (cx, qx) in ((big(3, 10), 1), (-big(3, 10), sx)):
        for (cz, qz) in ((big(1, 2), 1), (-big(1, 2), sz)):
            s += qx*qz/(4*sp.pi*sp.sqrt((P[0]-cx)**2+P[1]**2+(P[2]-cz)**2))
    return s
v3 = float(sp.N(cornerS((200, 100, 200), -1, -1), 40))
ok("標準7 (2) 0 ℃ と 0 ℃：3Qab xz/(πκr⁵)", near(v3/(3*.3*.5*200*200/(pi*300**5)), 1, 1e-3))
# 数値：四半球面を通る熱は、断熱・断熱なら Q、断熱・0℃なら 1/r で減る
def flux_quarter(sx, sz, R0):
    f = lambda ph, th: -(corner(((R0+h)*math.sin(th)*math.cos(ph), (R0+h)*math.sin(th)*math.sin(ph), (R0+h)*math.cos(th)), sx, sz)-corner(((R0-h)*math.sin(th)*math.cos(ph), (R0-h)*math.sin(th)*math.sin(ph), (R0-h)*math.cos(th)), sx, sz))/(2*h)*R0**2*math.sin(th)
    ths, wt = np.polynomial.legendre.leggauss(24); ths = (ths+1)*pi/4; wt = wt*pi/4
    phs, wp = np.polynomial.legendre.leggauss(24); phs = phs*pi/2; wp = wp*pi/2
    return sum(wt[i]*wp[j]*f(phs[j], ths[i]) for i in range(24) for j in range(24))
ok("標準7 (3) 断熱と断熱：r=3 の四半球面を出る熱 = Q", abs(flux_quarter(1, 1, 3.0)-1) < 1e-6, flux_quarter(1, 1, 3.0))
ok("標準7 (3) 断熱と0 ℃：遠くの四半分の球面を出る熱は Qb/r（残りは 0 ℃ の壁へ）", abs(flux_quarter(1, -1, 40.0)*40/bb-1) < 2e-2, flux_quarter(1, -1, 40.0)*40/bb)

# 標準8：鳴っているのに、外には聞こえない球（面積あたり1の源）
as8, ks8, rs8 = sp.symbols('a k r', positive=True)
in8 = as8*sp.exp(sp.I*ks8*as8)*sp.sin(ks8*rs8)/(ks8*rs8); out8 = as8*sp.sin(ks8*as8)/ks8*sp.exp(sp.I*ks8*rs8)/rs8
ok("標準8 (1) r=a でつながり、傾きが −1 だけ飛ぶ", sp.simplify((in8-out8).subs(rs8, as8)) == 0 and sp.simplify(sp.expand((sp.diff(out8, rs8)-sp.diff(in8, rs8)).subs(rs8, as8).rewrite(sp.exp))+1) == 0)
for (kv, rv) in ((2.0, 1.7), (2.0, 0.4), (pi, 2.5)):
    f = lambda u: np.exp(1j*kv*math.sqrt(1+rv*rv-2*rv*u))/(4*pi*math.sqrt(1+rv*rv-2*rv*u))*2*pi
    num = quad(lambda u: f(u).real, -1, 1)+1j*quad(lambda u: f(u).imag, -1, 1)
    thy = math.sin(kv)/kv*np.exp(1j*kv*rv)/rv if rv > 1 else np.exp(1j*kv)*math.sin(kv*rv)/(kv*rv)
    ok(f"標準8 (2) 重ね合わせの積分と一致（ka={kv:.3g}, r/a={rv}）", abs(num-thy) < 1e-9, abs(num))
ok("標準8 (3) ka→0 で外は a²/r（強さ 4πa² の点の源）", sp.limit(as8*sp.sin(ks8*as8)/ks8, ks8, 0) == as8**2)
ok("標準8 (3) a=0.17 m、c=340 m/s：c/(2a) = 1000 Hz", near(340/(2*0.17), 1000))

# 標準9：固有値の逆数の和
ok("標準9 (1) 行列：tr K^{-1} = 5/2 = Σ1/κ_j、固有値 2−√2, 2, 2+√2", Kinv.trace() == sp.Rational(5, 2) and sp.simplify(1/(2-sp.sqrt(2))+sp.Rational(1, 2)+1/(2+sp.sqrt(2))) == sp.Rational(5, 2) and sorted(K.eigenvals().keys(), key=lambda q: float(q)) == [2-sp.sqrt(2), 2, 2+sp.sqrt(2)])
ok("標準9 (2) 両端固定：∫x(L−x)/(TL)dx = L²/(6T) → Σ1/n² = π²/6", sp.integrate(X*(1-X), (X, 0, 1)) == sp.Rational(1, 6))
eta = sp.symbols('eta', positive=True)
Gd = X*(1-eta*X/(1+eta))     # 端のばね η=KL/T、単位 L/T
I9 = sp.simplify(sp.integrate(Gd, (X, 0, 1)))
ok("標準9 (3) ばねの端：∫G(x,x)dx = (3+η)/(6(1+η)) L²/T、η=1 で 1/3", sp.simplify(I9-(3+eta)/(6*(1+eta))) == 0 and I9.subs(eta, 1) == sp.Rational(1, 3))
ok("標準9 (3) η→0 で 1/2 = Σ1/((n−1/2)π)²、η→∞ で 1/6 = Σ1/(nπ)²", sp.limit(I9, eta, 0) == sp.Rational(1, 2) and sp.limit(I9, eta, sp.oo) == sp.Rational(1, 6) and sp.simplify(sp.summation(1/((2*N_-1)*sp.pi/2)**2, (N_, 1, sp.oo))-sp.Rational(1, 2)) == 0)
su = sum(1/roots(1.0, m)**2 for m in range(1, 4001)); tail = 1/(pi**2*4000.0)
ok("標準9 (3) tan x = −x の正の解：Σ1/x_n² = 1/3（数値の和）", abs(su+tail-1/3) < 1e-6, su+tail)
ok("標準9 (4) x_1 > √3 = 1.73、実際は 2.029", roots(1, 1) > math.sqrt(3) and abs(roots(1, 1)-2.029) < 5e-4, roots(1, 1))
# G（ばねの端、一般の x, x'）が条件を満たす：x<x' で x(1−ηx'/(1+η))、x>x' で x'(1−ηx/(1+η))
G9 = lambda a_, b9: min(a_, b9)*(1-max(a_, b9)/2)      # η=1、単位 L/T
ok("標準9 (3) G(x,x) = (x/T)(1 − x/(2L))：飛びが −1、右端で LG' = −G", near((G9(0.6+1e-6, 0.6)-G9(0.6, 0.6))/1e-6-(G9(0.6, 0.6)-G9(0.6-1e-6, 0.6))/1e-6, -1, 1e-6) and near((G9(1.0, 0.6)-G9(1-1e-6, 0.6))/1e-6, -G9(1.0, 0.6), 1e-6))
ok("標準9 (3) 右端の条件 G' = −ηG/L", sp.simplify((-eta/(1+eta)) + eta*(1-eta/(1+eta))) == 0)

# ================= 発展 =================
# 発展1：線密度が x に比例する弦（Λ = ω²ρ1L²/T）
al13 = optimize.brentq(lambda q: special.jv(1/3, q), 2.5, 3.3); al13b = optimize.brentq(lambda q: special.jv(1/3, q), 5.6, 6.4)
ok("発展1 (1) J_{1/3} の最初の零点 2.903、Λ_1 = (9/4)α² = 18.96", abs(al13-2.903) < 5e-4 and abs(2.25*al13**2-18.96) < 5e-3, (al13, 2.25*al13**2))
Lam = 7.0; kp = math.sqrt(Lam)
Xf = lambda q: math.sqrt(q)*special.jv(1/3, 2/3*kp*q**1.5)
hh = 1e-3; q0 = 0.6
ok("発展1 (1) X = √x J_{1/3}((2/3)κx^{3/2}) が X'' + κ²xX = 0 を満たす", abs((Xf(q0+hh)-2*Xf(q0)+Xf(q0-hh))/hh**2+Lam*q0*Xf(q0)) < 1e-4)
ok("発展1 (1) x→0 で X ∝ x", abs(Xf(1e-4)/Xf(5e-5)-2) < 1e-6)
S1 = sp.integrate(X*(1-X)*X, (X, 0, 1))
yy = sp.symbols('y')
S2 = 2*sp.integrate(sp.integrate(X**2*X, (X, 0, yy))*(1-yy)**2*yy, (yy, 0, 1))
ok("発展1 (2) S_1 = 1/12、S_2 = 1/336", S1 == sp.Rational(1, 12) and S2 == sp.Rational(1, 336), (S1, S2))
zs = []
g13 = lambda q: special.jv(1/3, q)
for m in range(1, 3001):
    c_ = (m-1/12)*pi   # おおよその位置 (m + ν/2 − 1/4)π
    zs.append(optimize.brentq(g13, c_-0.6, c_+0.6))
zs = np.array(zs)
ok("発展1 (2) 零点から直接足した Σ1/Λ_n = 1/12、Σ1/Λ_n² = 1/336", abs(np.sum(1/(2.25*zs**2))+1/(2.25*pi**2*3000)-1/12) < 1e-6 and abs(np.sum(1/(2.25*zs**2)**2)-1/336) < 1e-9)
ok("発展1 (3) √336 = 18.33 < Λ_1 = 18.96 < 336/12 = 28", math.sqrt(336) < 2.25*al13**2 < 28 and abs(math.sqrt(336)-18.33) < 5e-3)
ok("発展1 (3) √18.33 = 4.28、√18.96 = 4.35（下限のずれ 2%以内）", abs(336**0.25-4.28) < 5e-3 and abs(math.sqrt(18.96)-4.35) < 5e-3 and 1-336**0.25/math.sqrt(2.25*al13**2) < 0.02, 1-336**0.25/math.sqrt(2.25*al13**2))
ok("発展1 (3) 同じ全質量の一様な弦 Λ = 2π² = 19.74", abs(2*pi**2-19.74) < 5e-3)
ok("発展1 (3) 下限が良い理由：(Λ_1/Λ_2)² ≈ 0.054", abs((al13/al13b)**4-0.054) < 1e-3, (al13/al13b)**4)

# 発展2：引き戻される拡散
D, a_, x0, tm, xv = sp.symbols('D alpha x0 t x', positive=True)
us = sp.sqrt(a_/(2*sp.pi*D))*sp.exp(-a_*xv**2/(2*D))
op = lambda u: D*sp.diff(u, xv, 2)+a_*sp.diff(xv*u, xv)
ok("発展2 (1) 時刻によらない分布 √(α/2πD) e^{−αx²/2D}", sp.simplify(op(us)) == 0 and sp.simplify(sp.integrate(us, (xv, -sp.oo, sp.oo))) == 1)
for nn in (1, 2, 3):
    xi = xv*sp.sqrt(a_/(2*D))
    un = sp.exp(-xi**2)*sp.hermite(nn, xi)
    ok(f"発展2 (1) e^{{−ξ²}}H_{nn}(ξ) は減る速さ {nn}α", sp.simplify(sp.expand((op(un)+nn*a_*un)*sp.exp(xi**2))) == 0)
u2 = us.subs(xv, xv-x0*sp.exp(-a_*tm))
ok("発展2 (2) 山は形を変えずに中心 x0e^{−αt} へ", sp.simplify((sp.diff(u2, tm)-op(u2))/u2) == 0)
V = D/a_*(1-sp.exp(-2*a_*tm))
u3 = sp.exp(-(xv-x0*sp.exp(-a_*tm))**2/(2*V))/sp.sqrt(2*sp.pi*V)
ok("発展2 (3) 1点から：中心 x0e^{−αt}、幅の2乗 (D/α)(1−e^{−2αt}) の山が解", sp.simplify((sp.diff(u3, tm)-op(u3))/u3) == 0)
ok("発展2 (3) 短い時間で 2Dt、長い時間で D/α", sp.limit(V/tm, tm, 0) == 2*D and sp.limit(V, tm, sp.oo) == D/a_)
xi0 = 0.8; 
for tv in (0.2, 0.9):
    c0_, c2_ = 1/math.sqrt(pi), Hn(2, xi0)/(8*math.sqrt(pi))
    m2 = c0_*math.sqrt(pi)/2+c2_*0.25*8*math.sqrt(pi)*math.exp(-2*tv)
    ok("発展2 (3) 係数 c_0, c_2 だけから出した ⟨ξ²⟩ = 1/2 + (ξ0²−1/2)e^{−2αt}", near(m2, 0.5+(xi0**2-0.5)*math.exp(-2*tv)))

# 発展3：2枚の接地した板のあいだの線電荷（d=1、λ/ε0=1）
z0_ = 0.3
ser = lambda xq, zq: sum(math.sin(m*pi*z0_)*math.sin(m*pi*zq)*math.exp(-m*pi*abs(xq))/(m*pi) for m in range(1, 400))
clo = lambda xq, zq: 1/(4*pi)*math.log((math.cosh(pi*xq)-math.cos(pi*(zq+z0_)))/(math.cosh(pi*xq)-math.cos(pi*(zq-z0_))))
for (xq, zq) in ((0.2, 0.6), (0.7, 0.25), (-0.4, 0.9)):
    ok("発展3 (1)(2) 級数 = 閉じた形", near(ser(xq, zq), clo(xq, zq), 1e-9))
imgs = lambda xq, zq, M=4000: -1/(4*pi)*sum(math.log(((xq**2+(zq-z0_-2*j)**2)/(xq**2+(zq+z0_-2*j)**2))) for j in range(-M, M+1))
ok("発展3 (2) 像の無限の列とも一致", abs(imgs(0.35, 0.55)-clo(0.35, 0.55)) < 1e-3, (imgs(0.35, 0.55), clo(0.35, 0.55)))
e_ = 1e-4
ok("発展3 (2) 線の近く −(1/2π)ln s ＋ 定数 (1/2π)ln((2d/π) sin(πz0/d))", abs(clo(e_, z0_)+math.log(e_)/(2*pi)-math.log(2/pi*math.sin(pi*z0_))/(2*pi)) < 1e-4)
ok("発展3 (2) 遠く (λ/πε0) sin sin e^{−πx/d}", near(clo(3.0, 0.45)/(math.sin(pi*z0_)*math.sin(pi*.45)*math.exp(-3*pi)/pi), 1, 1e-3))
sig = lambda xq: -(clo(xq, e_)-clo(xq, 0.0))/e_
ok("発展3 (3) 下の板の電荷の合計 −λ(1−z0/d)", abs(quad(sig, -8, 8)+(1-z0_)) < 1e-3, quad(sig, -8, 8))
ok("発展3 (3) Σ sin(nθ)/n = (π−θ)/2（θ = πz0/d）", abs(sum(math.sin(m*pi*z0_)/m for m in range(1, 200001))-(pi-pi*z0_)/2) < 1e-4)

# 発展4：点・線・面のせん光（c=1）
ct, sL = 2.3, 1.1
th4 = lambda ct, s: 1/(2*pi*math.sqrt(ct*ct-s*s))
w = 1e-3   # 幅 w の短い時間の源で近似：ψ = (1/w)∫dz/(4πR)（ct−w<R<ct）
band = lambda s: 2*(math.sqrt(ct**2-s*s)-math.sqrt((ct-w)**2-s*s))
ok("発展4 (1) 線：ψ = c/(2π√(c²t²−s²))", near(band(sL)/(4*pi*(ct-w/2))/w, th4(ct-w/2, sL), 1e-5))
ok("発展4 (1) 面：ψ = c/2（殻の面積 2πR dR ÷ 4πR）", near((pi*(ct**2-sL**2)-pi*((ct-w)**2-sL**2))/(4*pi*(ct-w/2))/w, 0.5, 1e-9))
cc, zz4, w0 = sp.symbols('c z w0', positive=True)
gau = sp.exp(-(X/w0)**2)/(w0*sp.sqrt(sp.pi))       # δ(z) を細い山でならす
dal = sp.integrate(cc**2*gau, (X, zz4-cc*T_, zz4+cc*T_))/(2*cc)
ok("発展4 (1) 面：はじめの速度 c²δ(z) のダランベールの解も c/2", abs(float(dal.subs({cc: 2, w0: 0.01, zz4: 0.5, T_: 1}))-1.0) < 1e-9 and abs(float(dal.subs({cc: 2, w0: 0.01, zz4: 2.5, T_: 1}))) < 1e-9)
ok("発展4 (2) 線：∫ψ dS = c²t", near(quad(lambda s: 2*pi*s*th4(ct, s), 0, ct), ct, 1e-6))
ok("発展4 (2) 面：∫ψ dz = c²t", near(quad(lambda q: 0.5 if abs(q) < ct else 0.0, -5, 5, points=[-ct, ct]), ct, 1e-8))
gs_ = lambda q: math.exp(-(q/0.05)**2/2)/(0.05*math.sqrt(2*pi))
ok("発展4 (2) 点：∫G dV = c²t（細い山でならした殻）", near(quad(lambda q: 4*pi*q*q*gs_(ct-q)/(4*pi*q), 0, 5, points=[ct]), ct, 1e-8))
ok("発展4 (2) 線の尾：t ≫ s/c で 1/(2πt)", near(th4(100, 1.0), 1/(2*pi*100), 1e-3))
ok("発展4 (2) t=2s/c では、t=1.25s/c のときの √(0.5625/3) = 0.43 倍", near(th4(2, 1)/th4(1.25, 1), math.sqrt(0.5625/3)) and abs(math.sqrt(0.5625/3)-0.43) < 5e-3)
# (3) ∫_0^∞ J_0(ks) sin(kct) dk = 1/√(c²t²−s²)（t>s/c）、0（t<s/c）：弱い減衰 e^{−δk} をかけて確かめる
def JS(s, tq, dl):
    return quad(lambda q: special.j0(q*s)*math.sin(q*tq)*math.exp(-dl*q), 0, 25/dl, limit=4000)
v1 = JS(1.1, 2.3, 0.02); v2 = JS(1.1, 0.6, 0.02)
ok("発展4 (3) ∫_0^∞J_0(ks)sin(ckt)dk = 1/√(c²t²−s²)（ct>s）、0（ct<s）", abs(v1-1/math.sqrt(2.3**2-1.1**2)) < 5e-3 and abs(v2) < 2e-2, (v1, v2))
cl = lambda s, tq, dl: complex(1/np.sqrt(s*s+(dl-1j*tq)**2)).imag     # ∫J_0(ks)e^{−(δ−it)k}dk の虚部
ok("発展4 (3) δ→0 の極限（閉じた形）でも同じ", abs(cl(1.1, 2.3, 1e-9)-1/math.sqrt(2.3**2-1.1**2)) < 1e-6 and abs(cl(1.1, 0.6, 1e-9)) < 1e-6)

# 発展5：球の中心で一瞬鳴らす（a=1、c=1）
k5 = sp.symbols('k', positive=True); r5 = sp.symbols('r', positive=True); a5 = sp.symbols('a', positive=True)
Gk = sp.sin(k5*(a5-r5))/(4*sp.pi*r5*sp.sin(k5*a5))
ok("発展5 (1) G_k = sin k(a−r)/(4πr sin ka) が r>0 の式を満たし、r=a で0", sp.simplify(sp.diff(r5*Gk, r5, 2)+k5**2*r5*Gk) == 0 and Gk.subs(r5, a5) == 0)
ok("発展5 (1) k→0 で (1/4π)(1/r − 1/a)、r→0 で 1/(4πr)", sp.simplify(sp.limit(Gk, k5, 0)-(1/r5-1/a5)/(4*sp.pi)) == 0 and sp.limit(r5*Gk, r5, 0) == 1/(4*sp.pi))
ok("発展5 (2) a=0.34 m、c=340 m/s：こだまの間隔 2a/c = 2.0 ms、いちばん低い振動数 c/(2a) = 500 Hz", near(2*0.34/340, 2.0e-3) and near(340/(2*0.34), 500))
kc = 2.7+0.4j; rq = 0.35
Gc = np.sin(kc*(1-rq))/(4*pi*rq*np.sin(kc))
ec = 1/(4*pi*rq)*sum(np.exp(1j*kc*(rq+2*j))-np.exp(1j*kc*(2*(j+1)-rq)) for j in range(200))
ok("発展5 (2) こだまの和 (1/4πr)Σ[e^{ik(r+2ja)} − e^{ik(2(j+1)a−r)}]", abs(Gc-ec) < 1e-12)
kq = 2.0
sm = sum(m*math.sin(m*pi*rq)/((m*pi)**2-kq**2)*1.0 for m in range(1, 200001))/(2*rq)
# 条件収束なので、k=0 の既知の和 Σ sin(mπr)/(m) = π(1−r)/2 を引いて確かめる
sm2 = (sum(m*math.sin(m*pi*rq)*(1/((m*pi)**2-kq**2)-1/(m*pi)**2) for m in range(1, 20001))+pi*(1-rq)/2/pi**2)/(2*rq)
ok("発展5 (3) 固有関数の和 Σ n sin(nπr/a)/(2a²r(k_n²−k²))", near(sm2, math.sin(kq*(1-rq))/(4*pi*rq*math.sin(kq)), 1e-7))
ok("発展5 (3) N_n = 2πa（φ_n = sin(nπr/a)/r）、φ_n(0) = nπ/a", near(4*pi*quad(lambda s: math.sin(2*pi*s)**2, 0, 1), 2*pi, 1e-9))
# 時間の形：(c/2πar)Σ sin(nπr/a) sin(nπct/a) を、なめらかな山でならした値で、こだまと比べる
sg = 0.03
def pulse(tq):
    g = lambda u: math.exp(-u*u/(2*sg*sg))/(sg*math.sqrt(2*pi))
    return 1/(4*pi*rq)*sum(g(tq-(rq+2*j))-g(tq-(2*(j+1)-rq)) for j in range(0, 4))
def modes(tq):
    return 1/(2*pi*rq)*sum(math.sin(m*pi*rq)*math.sin(m*pi*tq)*math.exp(-(m*pi*sg)**2/2) for m in range(1, 200))
ok("発展5 (3) モードの和 = こだま（t=0.36, 1.66, 2.34, 3.63）", all(abs(pulse(tq)-modes(tq)) < 1e-9 for tq in (0.36, 1.66, 2.34, 3.63)))

# ================= 総合 =================
# 総合1：球形の部屋は、どの音に響くか（かたい壁：r=a で ∂ψ/∂r=0）
def jl(l, q, d=False): return special.spherical_jn(l, q, d)
def jp(l, lo, hi): return optimize.brentq(lambda q: jl(l, q, True), lo, hi)
x1, x2, x0_, x3 = jp(1, 1.5, 2.5), jp(2, 3, 3.6), jp(0, 4, 5), jp(3, 4.2, 5)
ok("総合1 (2) 2.082（l=1）< 3.342（l=2）< 4.493（l=0）", x1 < x2 < x0_ < x3 and abs(x1-2.082) < 6e-4 and abs(x2-3.342) < 5e-4 and abs(x0_-4.493) < 5e-4, (x1, x2, x0_, x3))
ok("総合1 (2) l≥3 の最初の解は 4.5 より大きい（4.514, 5.647, …）", x3 > 4.5 and all(all(jl(l, q, True) > 0 for q in np.linspace(0.05, 4.5, 200)) for l in range(3, 9)))
ok("総合1 (2) l=0 は tan x = x、l=1 は tan x = 2x/(2−x²)", abs(math.tan(x0_)-x0_) < 1e-8 and abs(math.tan(x1)-2*x1/(2-x1*x1)) < 1e-9)
ok("総合1 (2) a=0.50 m、c=340 m/s：225、362、486 Hz", [round(340*q/(2*pi*0.5)) for q in (2.082, 3.342, 4.493)] == [225, 362, 486], [340*q/(2*pi*0.5) for q in (x1, x2, x0_)])
ok("総合1 (1) 重み r² で直交（l=0 の一様な形と 4.493）", abs(quad(lambda s: jl(0, x0_*s)*s*s, 0, 1)) < 1e-12)
ok("総合1 (2) c/(2πa) = 108.2 Hz", abs(340/(2*pi*0.5)-108.2) < 0.05)
ok("総合1 (4) 一様な形の項 (1/4π)/((a³/3)(0−k²)) = −1/(k²V)", near((1/(4*pi))/((1/3)*(0-1.7**2)), -1/(1.7**2*4*pi/3)))
# (4)(6) 中心の源：閉じた形と、固有関数の和（k=0 の一様な形を含む）
kv, rv = 1.3, 0.45
Bv = (math.cos(kv)+kv*math.sin(kv))/(kv*math.cos(kv)-math.sin(kv))
Gv = lambda q: (math.cos(kv*q)+Bv*math.sin(kv*q))/(4*pi*q)
ok("総合1 (4) 中心の源の閉じた形は r=a で傾き0", abs((Gv(1+1e-5)-Gv(1-1e-5))/2e-5) < 1e-6)
xs0 = [optimize.brentq(lambda q: math.tan(q)-q, (m+0.5)*pi-0.35, (m+0.5)*pi-1e-6) for m in range(1, 1500)]
def modesum(q):
    s = -3/(4*pi*kv**2)
    for w in xs0:
        N = 4*pi*0.5*(1-math.sin(2*w)/(2*w))/w**2          # ∫j_0² dV
        s += math.sin(w*q)/(w*q)*math.exp(-(w*1.5e-3)**2)/(N*(w*w-kv*kv))
    return s
ok("総合1 (4) 固有関数の和（−1/(Vk²) を含む）と一致", abs(modesum(rv)-Gv(rv)) < 2e-3, (modesum(rv), Gv(rv)))
ok("総合1 (6) k²∫ψ dV = −1（どの振動数でも）", near(kv**2*quad(lambda q: 4*pi*q*q*Gv(q), 0, 1), -1, 1e-8))
ks_ = 0.05; Bs = (math.cos(ks_)+ks_*math.sin(ks_))/(ks_*math.cos(ks_)-math.sin(ks_))
ok("総合1 (6) 低い振動数で ψ ≈ −1/(k²V)", abs((math.cos(ks_*0.8)+Bs*math.sin(ks_*0.8))/(4*pi*0.8)/(-3/(4*pi*ks_**2))-1) < 5e-3)
ok("総合1 (5) j_1(kr) は壁で最大（0〜a で増え続ける）", all(jl(1, x1*q, True) > 0 for q in np.linspace(0.01, 0.99, 60)))
ok("総合1 (7) 同じ体積の立方体：1辺 1.61a、c/(2×1.61a) = 0.310c/a、球 0.331c/a（7%以内）", abs((4*pi/3)**(1/3)-1.61) < 5e-3 and abs(1/(2*(4*pi/3)**(1/3))-0.310) < 5e-4 and abs(2.082/(2*pi)-0.331) < 5e-4 and 1-0.310/0.331 < 0.07)
ok("総合1 (7) 30 m³ の部屋：球なら a=1.93 m で 58 Hz、立方体なら 3.11 m で 55 Hz", abs((90/(4*pi))**(1/3)-1.93) < 5e-3 and round(0.3314*340/(90/(4*pi))**(1/3)) == 58 and abs(30**(1/3)-3.11) < 5e-3 and round(340/(2*30**(1/3))) == 55)

for l in (1, 2, 3):
    q1, q2 = (0.8, 0.5), (1.9, 3.7)
    cg = math.cos(q1[0])*math.cos(q2[0])+math.sin(q1[0])*math.sin(q2[0])*math.cos(q1[1]-q2[1])
    ok(f"総合1 (4) 加法定理 Σ_m Y*Y = (2l+1)/(4π) P_l(cosγ)（l={l}）", abs(sum(np.conj(Y(l, m, *q2))*Y(l, m, *q1) for m in range(-l, l+1))-(2*l+1)/(4*pi)*special.eval_legendre(l, cg)) < 1e-12)
ok("総合1 (3) r Y_{1m} は x, y, z の1次式：好きな向き n の n·r も l=1", near(1.0, sum(v*v for v in (0.6, 0.0, 0.8))) and sp.simplify(sum(sp.diff(0.6*x+0.8*z, q, 2) for q in (x, y, z))) == 0)

# 総合2：太鼓を押す・はなす・たたく（a=1）
as_, rs = sp.symbols('a r', positive=True)
J1 = [special.j1(q) for q in z0]
ok("総合2 与える値 J_1(2.405)=0.5191、J_1(5.520)=−0.3403", abs(J1[0]-0.5191) < 1e-4 and abs(J1[1]+0.3403) < 1e-4, (float(J1[0]), float(J1[1])))
ser2 = lambda rq: sum(2*special.j0(q*rq)/(q*q*special.j1(q)**2) for q in special.jn_zeros(0, 4000))
ok("総合2 (3) Σ 2J_0(α_n r/a)/(α_n²J_1(α_n)²) = ln(a/r)", abs(ser2(0.4)-math.log(1/0.4)) < 1e-3 and abs(ser2(0.75)-math.log(1/0.75)) < 1e-3, (ser2(0.4), math.log(2.5)))
Fs, Ss, bs = sp.symbols('F S b', positive=True)
uin = Fs/(2*sp.pi*Ss)*(sp.log(as_/bs)+sp.Rational(1, 2)-rs**2/(2*bs**2)); uout = Fs/(2*sp.pi*Ss)*sp.log(as_/rs)
ok("総合2 (2) 半径 b の円板で押す：中心のへこみ (F/2πS)(ln(a/b)+1/2)", sp.simplify(Ss/rs*sp.diff(rs*sp.diff(uin, rs), rs)+Fs/(sp.pi*bs**2)) == 0 and sp.simplify((uin-uout).subs(rs, bs)) == 0 and sp.simplify(sp.diff(uin-uout, rs).subs(rs, bs)) == 0)
C21 = (2.405*0.5191/(5.520*0.3403))**2; B21 = 2.405/5.520*(0.5191/0.3403)**2
ok("総合2 (5) N_n = πa²J_1(α_n)²（2πr の重みで）", all(near(quad(lambda s: 2*pi*s*special.j0(z0[i]*s)**2, 0, 1), pi*special.j1(z0[i])**2, 1e-9) for i in range(3)))
ok("総合2 (6) J_m(0) = 0（m≥1）", all(special.jv(m, 0.0) == 0 for m in range(1, 6)))
ok("総合2 (4) はなす：C_2/C_1 = 0.44", abs(C21-0.44) < 5e-3, C21)
ok("総合2 (5) たたく：B_2/B_1 = 1.01", abs(B21-1.01) < 5e-3, B21)
ok("総合2 (5) B_2/B_1 ÷ C_2/C_1 = α_2/α_1 = 2.30", abs(B21/C21-5.520/2.405) < 1e-9)
ok("総合2 (6) r0 = 0.436a で J_0(α_2 r0/a) = 0", abs(special.j0(5.520*2.405/5.520)) < 1e-3)
bq = 0.1
fac = lambda al: 2*special.j1(al*bq)/(al*bq)
ok("総合2 (7) ばちの面で平均した J_0 は 2J_1(αb/a)/(αb/a)", near(quad(lambda s: special.j0(z0[1]*s)*s, 0, bq)*2/bq**2, fac(z0[1]), 1e-9))
ok("総合2 (7) b=0.1a：α ≈ 38 で初めて0、n ≈ 12", abs(3.832/0.1-38.3) < 0.1 and special.jn_zeros(0, 13)[11] < 38.32 < special.jn_zeros(0, 13)[12], [float(q) for q in special.jn_zeros(0, 13)[10:13]])
ok("総合2 (7) 1/J_1(α_n)² は n とともに増える（はじめの2つは 3.71 と 8.64）", abs(1/0.5191**2-3.71) < 5e-3 and abs(1/0.3403**2-8.64) < 6e-3)

ok("総合2 (7) 点でたたいたときのエネルギーの比 E_2/E_1 = (0.5191/0.3403)² = 2.33", abs((0.5191/0.3403)**2-2.33) < 5e-3, (0.5191/0.3403)**2)

# ================= 読み物 r27 =================
ok("読み物 第1章：r=2R で l=1, 2, 5 の模様は 1/4, 1/8, 1/64", [2**(l+1) for l in (1, 2, 5)] == [4, 8, 64])
ok("読み物 第2章：∫_0^π sin x sin 2x dx = 0、重みなしの ∫(2x²−1)dx（−1〜1）= −2/3", sp.integrate(sp.sin(X)*sp.sin(2*X), (X, 0, sp.pi)) == 0 and sp.integrate(2*X**2-1, (X, -1, 1)) == sp.Rational(-2, 3))
ok("読み物 第3章：太鼓の比 1.59, 2.14, 2.30, 2.92", all(abs(p-q) < 6e-3 for p, q in zip((z1[0]/z0[0], special.jn_zeros(2, 1)[0]/z0[0], z0[1]/z0[0], z1[1]/z0[0]), (1.59, 2.14, 2.30, 2.92))))
def shoot(ep_):   # ψ(0)=0, ψ'(0)=1 から −ψ''+x²ψ=εψ を x=4 まで
    so = integrate.solve_ivp(lambda q, y_: [y_[1], (q*q-ep_)*y_[0]], (0, 4), [0, 1], rtol=1e-10, atol=1e-12)
    return so.y[0, -1]
ok("読み物 第3章 図：ε=2.9 は上へ、3.1 は下へ外れ、3 は0に近づく", shoot(2.9) > 1 and shoot(3.1) < -1 and abs(shoot(3.0)) < 0.01, (shoot(2.9), shoot(3.0), shoot(3.1)))
ok("読み物 第4章：まん中を押す G=L/(4T)、一様な力 f0 で f0L²/(8T)", Gs(sp.Rational(1, 2), sp.Rational(1, 2)) == sp.Rational(1, 4) and sp.integrate(X/2, (X, 0, sp.Rational(1, 2)))*2 == sp.Rational(1, 8))
ok("読み物 第4章 図：点の力 9個（間隔 L/10）で足した形の中央は 0.125", near(sum(float(Gs(j/10, 0.5))*0.1 for j in range(1, 10)), 0.125, 1e-12), sum(float(Gs(j/10, 0.5))*0.1 for j in range(1, 10)))
ok("読み物 第5章：340 m/s の音は 34 m 先に 0.10 s 後、1 ms の音の殻は 0.34 m", near(34/340, 0.10) and near(340e-3, 0.34))
ok("読み物 第6章：頂点の高さは1項で8割、2項で9割", abs(4*2/pi**2-0.8) < 0.02 and abs(4*2/pi**2*(1+1/9)-0.9) < 0.005)
ok("読み物 第6章：1項で 2/π² = 0.203、2項で 0.225、3項で 0.233（もとは 0.25）", abs(2/pi**2-0.203) < 5e-4 and abs(2/pi**2*(1+1/9)-0.225) < 5e-4 and abs(2/pi**2*(1+1/9+1/25)-0.233) < 5e-4)

# ================= 目安の合計 =================
km = [20, 20, 15, 20, 15, 20, 15, 15]; hm = [30, 35, 35, 35, 35, 30, 35, 35, 35]; tm_ = [80, 75, 85, 70, 85]; sm_ = [120, 110]
ok("目安の合計：基本 140、標準 305、発展 395、総合 230、合わせて 1070 分", (sum(km), sum(hm), sum(tm_), sum(sm_), sum(km+hm+tm_+sm_)) == (140, 305, 395, 230, 1070))
# 本編 確認問題2.3 の解答の数値（−0.18L²）の確かめ
bl = math.log(2)
ok("本編 2.3 の −0.18", abs(quad(lambda u: math.exp(2*u)*math.sin(pi*u/bl)*math.sin(2*pi*u/bl), 0, bl)+0.18) < 5e-3, quad(lambda u: math.exp(2*u)*math.sin(pi*u/bl)*math.sin(2*pi*u/bl), 0, bl))

print("NG の数:", NG)
sys.exit(1 if NG else 0)
