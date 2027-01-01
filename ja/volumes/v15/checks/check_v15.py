#!/usr/bin/env python3
"""第15巻の式と解答の検算（審査役1の道具）。本文と別冊に出てくる計算を、SymPy で確かめる。
使い方: python3 -B ja/volumes/v15/checks/check_v15.py   （すべて OK なら終了コード 0）"""
import sympy as sp

x, y, z, t = sp.symbols("x y z t", real=True)
a, b, c, h, k, D, v, A0, T0, Amp = sp.symbols("a b c h k D v A_0 T_0 A", positive=True)
R, eps, s, u = sp.symbols("R epsilon s u", positive=True)
th, ph = sp.symbols("theta phi", real=True)
r = sp.sqrt(x**2 + y**2 + z**2)
ok = True


def check(name, cond):
    global ok
    res = bool(sp.simplify(cond)) if not isinstance(cond, bool) else cond
    print(("OK  " if res else "NG  ") + name)
    ok &= res


def div(F):
    return sp.diff(F[0], x) + sp.diff(F[1], y) + sp.diff(F[2], z)


def grad(f):
    return [sp.diff(f, q) for q in (x, y, z)]


def lap(f):
    return sum(sp.diff(f, q, 2) for q in (x, y, z))


def flux_box(F, lo, hi):
    """直方体 [lo,hi]^3 の表面から出ていく正味の流束（面ごとの重積分の和）"""
    tot = 0
    for i, q in enumerate((x, y, z)):
        others = [w for w in (x, y, z) if w != q]
        for val, sgn in ((hi, 1), (lo, -1)):
            tot += sgn * sp.integrate(sp.sympify(F[i]).subs(q, val), (others[0], lo, hi), (others[1], lo, hi))
    return sp.simplify(tot)


# 第1節
check("1: grad(1/r) = -r/r^3", all(sp.simplify(g + q / r**3) == 0 for g, q in zip(grad(1 / r), (x, y, z))))
check("1: 回る場の流線は円（接線 = 場）", sp.simplify(sp.diff(R * sp.cos(s), s) + R * sp.sin(s)) == 0)
check("1.1: A=(x,-y) は xy の等高線に接する", sp.simplify(x * y - y * x) == 0)
check("1.2: grad(x^2-y^2) = 2(x,-y)", grad(x**2 - y**2) == [2 * x, -2 * y, 0])
check("1.3: F = -grad(k r^2/2) = -k r", [sp.simplify(-g) for g in grad(k * (x**2 + y**2 + z**2) / 2)] == [-k * x, -k * y, -k * z])

# 第2節
check("2: 例題 ∬ c x = c a^3/2", sp.integrate(c * x, (x, 0, a), (y, 0, a)) == c * a**3 / 2)
Aun = sp.Matrix([2, 0, 1])
check("2.1(1)(2)(3): 流束 18, 9, 27/√2", (Aun.dot(sp.Matrix([1, 0, 0])) * 9, Aun.dot(sp.Matrix([0, 0, 1])) * 9, sp.simplify(Aun.dot(sp.Matrix([1, 0, 1]) / sp.sqrt(2)) * 9)) == (18, 9, 27 / sp.sqrt(2)))
check("2.1(5): 法線を逆にすると -18", Aun.dot(sp.Matrix([-1, 0, 0])) * 9 == -18)
check("2.2: (0,0,A0+bz) の立方体の正味 = b a^3、体積で割ると b", flux_box([0, 0, A0 + b * z], 0, a) == b * a**3)
check("2.3: (cy,0,0) の正味 = 0", flux_box([c * y, 0, 0], 0, a) == 0)
check("2: (cx,0,0) の正味 = c a^3", flux_box([c * x, 0, 0], 0, a) == c * a**3)

# 第3節
check("3.1: div a(x,y,z) = 3a", div([a * x, a * y, a * z]) == 3 * a)
check("3.1: div a(-y,x,0) = 0", div([-a * y, a * x, 0]) == 0)
check("3.2: div b(x^2,0,0) = 2bx", div([b * x**2, 0, 0]) == 2 * b * x)
dx, dy, dz = sp.symbols("Delta_x Delta_y Delta_z", positive=True)
Phi = b * ((1 + dx / 2)**2 - (1 - dx / 2)**2) * dy * dz
check("3.2: 箱の流束 = 2b ΔV（ちょうど）", sp.expand(Phi - 2 * b * dx * dy * dz) == 0)

# 第4節
F = [x * y, y * z, z * x]
check("4 例題1: 立方体で両辺 3/2", flux_box(F, 0, 1) == sp.Rational(3, 2) and sp.integrate(div(F), (x, 0, 1), (y, 0, 1), (z, 0, 1)) == sp.Rational(3, 2))
check("4 例題2: 球で 4πR^3", sp.simplify(R * 4 * sp.pi * R**2 - 3 * sp.Rational(4, 3) * sp.pi * R**3) == 0)
F = [2 * x, -y, 3 * z]
check("4.1: div = 4、立方体 [0,2]^3 の流束 = 32", div(F) == 4 and flux_box(F, 0, 2) == 32)
check("4.1(4): 単位球 16π/3", 4 * sp.Rational(4, 3) * sp.pi == 16 * sp.pi / 3)
rr = sp.symbols("r", positive=True)
check("4.2: ∫3r^2 dV = 12πR^5/5", sp.integrate(3 * rr**2 * 4 * sp.pi * rr**2, (rr, 0, R)) == 12 * sp.pi * R**5 / 5)
check("4.3: (x^2,0,0) の [-1,1]^3 の流束 = 0", flux_box([x**2, 0, 0], -1, 1) == 0)

# 第5節
P = sp.Matrix([R * sp.sin(th) * sp.cos(ph), R * sp.sin(th) * sp.sin(ph), R * sp.cos(th)])
N = P.diff(th).cross(P.diff(ph))
check("5: r_θ × r_φ = R^2 sinθ r̂", sp.simplify(N - R**2 * sp.sin(th) * P / R) == sp.zeros(3, 1))
check("5: 球の表面積 4πR^2", sp.integrate(R**2 * sp.sin(th), (th, 0, sp.pi), (ph, 0, 2 * sp.pi)) == 4 * sp.pi * R**2)
flux = sp.integrate((P[2] * N[2]), (th, 0, sp.pi), (ph, 0, 2 * sp.pi))
check("5 例題: (0,0,z) の球面の流束 = 4πR^3/3", sp.simplify(flux - 4 * sp.pi * R**3 / 3) == 0)
Q = sp.Matrix([s * sp.cos(ph), s * sp.sin(ph), 0])
check("5.1: r_s × r_φ = (0,0,s)、円の面積 πa^2", sp.simplify(Q.diff(s).cross(Q.diff(ph)) - sp.Matrix([0, 0, s])) == sp.zeros(3, 1)
      and sp.integrate(s, (s, 0, a), (ph, 0, 2 * sp.pi)) == sp.pi * a**2)
C = sp.Matrix([a * sp.cos(ph), a * sp.sin(ph), z])
Nc = C.diff(ph).cross(C.diff(z))
check("5.2: 円筒側面の流束 2πa^2 h", sp.simplify(sp.integrate(sp.Matrix([C[0], C[1], 0]).dot(Nc), (ph, 0, 2 * sp.pi), (z, 0, h)) - 2 * sp.pi * a**2 * h) == 0)
check("5.3: 上半球の流束 πR^2 A0", sp.simplify(sp.integrate(A0 * N[2], (th, 0, sp.pi / 2), (ph, 0, 2 * sp.pi)) - sp.pi * R**2 * A0) == 0)

# 第6節
for n in (1, -2, 3, sp.Rational(1, 2)):
    f = r**n
    cart = sp.simplify(div([f * x / r, f * y / r, f * z / r]))
    check(f"6: 球対称 r^{n} の発散が (n+2) r^(n-1)", sp.simplify(cart - (n + 2) * r**(n - 1)) == 0)
sxy = sp.sqrt(x**2 + y**2)
for m in (1, -1, 2):
    g = sxy**m
    cart = sp.simplify(div([g * x / sxy, g * y / sxy, 0]))
    check(f"6: 軸対称 s^{m} の発散が (m+1) s^(m-1)", sp.simplify(cart - (m + 1) * sxy**(m - 1)) == 0)
check("6.2: 半径2Rの流束 4πR^3", sp.simplify(R**3 / (2 * R)**2 * 4 * sp.pi * (2 * R)**2 - 3 * sp.Rational(4, 3) * sp.pi * R**3) == 0)

# 第7節
Ae = [q / (r**2 + eps**2)**sp.Rational(3, 2) for q in (x, y, z)]
check("7: div A_ε = 3ε^2/(r^2+ε^2)^(5/2)", sp.simplify(div(Ae) - 3 * eps**2 / (r**2 + eps**2)**sp.Rational(5, 2)) == 0)
check("7: ∫ div A_ε dV = 4π", sp.simplify(sp.integrate(3 * eps**2 / (rr**2 + eps**2)**sp.Rational(5, 2) * 4 * sp.pi * rr**2, (rr, 0, sp.oo)) - 4 * sp.pi) == 0)
check("7: d/du u^3/(u^2+1)^(3/2) = 3u^2/(u^2+1)^(5/2)", sp.simplify(sp.diff(u**3 / (u**2 + 1)**sp.Rational(3, 2), u) - 3 * u**2 / (u**2 + 1)**sp.Rational(5, 2)) == 0)
# 立方体の1面の立体角（数値）
import math
from scipy import integrate as si
val, _ = si.dblquad(lambda Y, Z: 1.0 / (1 + Y * Y + Z * Z)**1.5, -1, 1, -1, 1)
check("7.1(3): 立方体の1面の立体角 = 2π/3（数値）", abs(val - 2 * math.pi / 3) < 1e-8)

# 第8節
check("8.1: ∇²(x²y) = 2y", lap(x**2 * y) == 2 * y)
check("8.1: ∇²(e^x cos y) = 0", sp.simplify(lap(sp.exp(x) * sp.cos(y))) == 0)
check("8.1: ∇²(xyz) = 0、∇²(r²) = 6", lap(x * y * z) == 0 and lap(x**2 + y**2 + z**2) == 6)
check("8.2: ∂²(1/r)/∂x² = (3x²-r²)/r⁵", sp.simplify(sp.diff(1 / r, x, 2) - (3 * x**2 - r**2) / r**5) == 0)
check("8.2: ∇²(1/r) = 0 (r>0)", sp.simplify(lap(1 / r)) == 0)
check("8.3: x^3 の差分 = 6x", sp.expand(((x + h)**3 + (x - h)**3 - 2 * x**3) / h**2) == 6 * x)
check("8.3: x^4 の差分 = 12x² + 2h²", sp.expand(((x + h)**4 + (x - h)**4 - 2 * x**4) / h**2) == 12 * x**2 + 2 * h**2)

# 第9節
rh = A0 * sp.exp(-(x - v * t)**2 / a**2)
check("9.1: 動くガウス分布が連続の式を満たす", sp.simplify(sp.diff(rh, t) + sp.diff(rh * v, x)) == 0)
T = T0 + Amp * sp.exp(-D * k**2 * t) * sp.sin(k * x)
check("9: 解の例 T0 + A e^(-Dk²t) sin kx は拡散方程式の解", sp.simplify(sp.diff(T, t) - D * sp.diff(T, x, 2)) == 0)
check("9.3(1): 波長を半分にすると 1/(Dk²) は 1/4 倍", sp.simplify((1 / (D * (2 * k)**2)) / (1 / (D * k**2))) == sp.Rational(1, 4))
check("9: 水 1 cm の時間 ≈ 7×10^2 s", 650 < 1e-4 / 1.4e-7 < 750)
check("9.3(2): 鉄 5 cm の時間 ≈ 1×10^2 s", 100 <= 0.05**2 / 2e-5 <= 130)
check("9.3(2): 木 5 cm の時間 = 2.5×10^4 s、鉄との比 200", abs(0.05**2 / 1e-7 - 2.5e4) < 1e-6 and abs((0.05**2 / 1e-7) / (0.05**2 / 2e-5) - 200) < 1e-9)

# 到達テスト（足した問い）
kap, C = sp.symbols("kappa C", positive=True)
Tf = sp.Function("T")(x, y, z, t)
jv = [-kap * g for g in grad(Tf)]
check("到達7(2): C ∂T/∂t + div(-κ∇T) = 0 から ∂T/∂t = (κ/C)∇²T", sp.simplify(-div(jv) / C - (kap / C) * lap(Tf)) == 0)
T2 = T0 + Amp * sp.exp(-D * k**2 * t) * sp.sin(k * x) + b * sp.exp(-9 * D * k**2 * t) * sp.sin(3 * k * x)
check("到達7(3): 2つの凹凸の和も解、3k の凹凸は 9 倍速く消える", sp.simplify(sp.diff(T2, t) - D * sp.diff(T2, x, 2)) == 0)
f6 = x**2 * y - z**3
check("到達6(3): ∇²f = 2y - 6z、(1,1,1) で -4", sp.expand(lap(f6) - (2 * y - 6 * z)) == 0 and lap(f6).subs({x: 1, y: 1, z: 1}) == -4)
nb = [f6.subs({x: 1 + e1, y: 1 + e2, z: 1 + e3}) for e1, e2, e3 in ((h, 0, 0), (-h, 0, 0), (0, h, 0), (0, -h, 0), (0, 0, h), (0, 0, -h))]
check("到達6(3): 6つのとなりの平均 - f(1,1,1) = -2h²/3 = (h²/6)(-4)", sp.expand(sum(nb) / 6 - f6.subs({x: 1, y: 1, z: 1}) + sp.Rational(2, 3) * h**2) == 0)
check("到達5(2): r = R で f がつながる（kR²）", sp.simplify(k * R**2 - k * R**4 / R**2) == 0)

print("すべて OK" if ok else "NG があります")
raise SystemExit(0 if ok else 1)
